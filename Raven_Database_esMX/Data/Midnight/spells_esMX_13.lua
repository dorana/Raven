local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esMX" then return end

local spells = {
["Mejoras de Terremoto"] = {
299454,
},
["Protocolo de replicación"] = {
299455,
},
["Pylon 1"] = {
299456,
},
["Protocolo de desensamblaje"] = {
299457,
301990,
},
["Estatua mogu"] = {
299461,
},
["Capacitadores regenerativos"] = {
299467,
},
["Hojas arcanas"] = {
299468,
299470,
},
["Remolino de las sombras"] = {
299472,
},
["G.U.A.U."] = {
299475,
299477,
299479,
},
["Pylon 2"] = {
299476,
},
["Colocando carne de almeja"] = {
299478,
},
["Ping Green Drakes"] = {
299480,
},
["Carga titánica"] = {
299481,
299493,
299614,
},
["Entrada prohibida"] = {
299482,
},
["Around Front Door (DNT)"] = {
299483,
},
["Around Cooking Area (DNT)"] = {
299486,
},
["Técnica de herboristería: Zin'antida (rango 3)"] = {
299487,
306371,
306372,
},
["Pylon 3"] = {
299488,
},
["Corre y dispara"] = {
299496,
299497,
299500,
},
["Viaje tecnológico"] = {
299498,
},
["Esgrimidor Inowari"] = {
299501,
299896,
},
["Nanorrebanadora"] = {
299502,
},
["[DNT] Ping Stalker"] = {
299505,
325615,
335824,
},
["Explosión de chatarra"] = {
299535,
302178,
},
["Técnica de minería: Depósito de osmenita (rango 3)"] = {
299543,
306361,
306362,
},
["Ping Kalec"] = {
299547,
300213,
},
["Teletransporte: Piso I"] = {
299548,
},
["Mover estatua"] = {
299549,
299553,
},
["Primera posición"] = {
299556,
},
["Segunda posición"] = {
299558,
},
["Tercera posición"] = {
299561,
},
["Granadas de chatarra"] = {
299562,
},
["Furia del comandante"] = {
299563,
299575,
},
["Arcane Beam A to B [DNT]"] = {
299567,
},
["Pergamino de poder rebosante"] = {
299569,
299576,
299577,
299589,
299693,
300366,
300384,
},
["Teletransporte arcano"] = {
299570,
1254582,
1254588,
1254589,
1254590,
1261168,
1261169,
1261175,
1276119,
},
["Arcane Beam B to C [DNT]"] = {
299571,
},
["Arcane Beam C to D [DNT]"] = {
299573,
},
["Arcane Beam D to A [DNT]"] = {
299574,
},
["Acariciar mascota"] = {
299578,
},
["Residuo ancestral"] = {
299585,
301759,
301764,
},
["Rebote de medusa"] = {
299586,
299592,
},
["Niebla necrótica"] = {
299590,
},
["Embozo de miedo"] = {
299591,
299616,
},
["Puerta del temor"] = {
299617,
299708,
299709,
299720,
299721,
299722,
300364,
301426,
301427,
301433,
},
["Crocolisco"] = {
299618,
},
["Invocar criatura horrible en el Reino del Miedo"] = {
299621,
},
["Matar corrupción"] = {
299622,
},
["Revisor de equipamiento Astroengranaje"] = {
299623,
},
["Cosquillas"] = {
299626,
},
["Prismatic Barrier, Cosmetic [DNT]"] = {
299627,
},
["Victoria en la Batalla por Nazjatar"] = {
299631,
299632,
},
["Evento JcJ de Nazjatar - Música introductoria - Alianza"] = {
299645,
},
["Evento JcJ de Nazjatar - Música introductoria - Horda"] = {
299646,
},
["Derrota en la Batalla por Nazjatar"] = {
299647,
299648,
},
["Chorro de aceite"] = {
299650,
},
["Dispara granadas salvajemente"] = {
299654,
299655,
},
["[DNT] Lantern Tracker"] = {
299656,
},
["[DNT] Check Lanterns"] = {
299657,
},
["[DNT] Credit - Objective 03 Complete"] = {
299658,
},
["Técnica de minería: Veta de osmenita (rango 3)"] = {
299659,
306363,
306364,
},
["Nefarian"] = {
299660,
},
["Contrato: Ankoanos"] = {
299661,
299665,
299666,
299667,
},
["Contrato: Los Desencadenados"] = {
299662,
299668,
299669,
299670,
},
["Nutriente acuoso"] = {
299663,
},
["Contrato: Resistencia de Pernoxidado"] = {
299664,
299671,
},
["Contrato: Rajani"] = {
299672,
308188,
},
["Contrato: Acuerdo de Uldum"] = {
299673,
308189,
},
["xxxDummy Visual Spell"] = {
299690,
},
["Propulsor (con llamas + animación)"] = {
299692,
},
["Fingir muerte permanente (Ahogado 0%)"] = {
299700,
},
["Travesía oscura"] = {
299702,
299703,
299705,
299706,
},
["Escoge un portal"] = {
299711,
},
["Ordenar a Jack"] = {
299715,
},
["Favor de Yu'lon"] = {
299725,
299810,
},
["Favor de Xuen"] = {
299727,
299853,
},
["Favor de Niuzao"] = {
299728,
299812,
},
["Animación personalizada"] = {
299729,
},
["Cosmetic - Hold Salute (Gnome)"] = {
299730,
},
["Elección celestial"] = {
299732,
},
["Invocar presa"] = {
299733,
},
["Invocar a Simetría"] = {
299735,
299736,
299737,
},
["Doble corte"] = {
299742,
},
["Cuchilla marina"] = {
299743,
},
["Cántico ankoano"] = {
299744,
},
["Cuchillada profunda"] = {
299750,
},
["Arpón con púas"] = {
299751,
299799,
},
["Trampa de anguilas"] = {
299752,
299802,
304211,
},
["Gran trampa de anguilas"] = {
299753,
299803,
},
["Aura de acechador de profundidades"] = {
299754,
304212,
},
["Vórtice de tifón"] = {
299755,
299804,
304222,
},
["Danza marina"] = {
299756,
299826,
304225,
},
["Cataplasma sanadora"] = {
299757,
},
["Abrazo rejuvenecedor"] = {
299758,
},
["Camuflaje de coral entumecido"] = {
299759,
},
["Escudo protector de Zanj'ir"] = {
299762,
},
["Cristal de las mareas"] = {
299764,
},
["Garra de la suerte de boca de dragón"] = {
299766,
},
["Sentido de la estrategia"] = {
299767,
299872,
},
["Filo y faca"] = {
299768,
449768,
},
["Corte bajo"] = {
299769,
299871,
},
["Aletas de las profundidades"] = {
299770,
},
["Colmillos profundos"] = {
299771,
},
["Tsunami azotador"] = {
299772,
299904,
},
["Golpe de caracola"] = {
299773,
},
["Machaque de caparazón"] = {
299774,
},
["Talismán con percebes"] = {
299776,
},
["Tormenta de las mareas"] = {
299778,
299881,
},
["Lluvia de las mareas"] = {
299779,
299880,
299899,
},
["Gran salpicadura"] = {
299780,
387719,
391091,
391629,
414626,
458166,
},
["Caparazón con piedras"] = {
299783,
},
["Fuerza de alquimista"] = {
299788,
},
["Agilidad de alquimista"] = {
299789,
},
["Intelecto de alquimista"] = {
299790,
},
["Demora secreta"] = {
299793,
},
["Tiene datos"] = {
299794,
299795,
299797,
368221,
},
["Bancos de datos vacíos"] = {
299796,
},
["Favor de Azshara"] = {
299808,
},
["Aliento sedimentario"] = {
299809,
299811,
},
["Transporte de múrloc"] = {
299814,
1287350,
},
["[DNT] Teleport - Halls of Origination"] = {
299816,
306696,
},
["Pylon Final"] = {
299817,
299916,
},
["[DNT] Ping Wolf"] = {
299820,
},
["Colmillos carcomidos"] = {
299821,
},
["Transformar lobo"] = {
299823,
},
["Estallido glacial"] = {
299828,
299844,
1280780,
},
["[DNT] Flag Tracking Quest: Talked to Barry"] = {
299829,
},
["Test (DNT)"] = {
299840,
310966,
374325,
1285448,
},
["Replicador de motoarañas"] = {
299841,
299842,
299847,
301499,
},
["Estandarte de Pernoxidado"] = {
299846,
},
["Claridad celestial"] = {
299849,
},
["Púa congelada"] = {
299850,
},
["[DNT] Credit - Objective Complete"] = {
299851,
313446,
315449,
},
["Invocar a Xuen"] = {
299852,
},
["Imán de jalea"] = {
299858,
},
["Línea de visión"] = {
299860,
299862,
},
["Aumento de aventurero avanzado"] = {
299864,
},
["Trampa mental"] = {
299865,
299866,
299867,
299870,
304342,
304343,
304346,
304350,
},
["Play Exit RTC Alliance [DNT]"] = {
299868,
},
["Portal: Nazjatar"] = {
299873,
300292,
},
["Efecto de portal: Nazjatar"] = {
299874,
300293,
},
["Aterrizaje en puerto"] = {
299877,
},
["Apresurar resguardo de poder"] = {
299886,
},
["Protección de N'Zoth"] = {
299898,
301799,
},
["Aplicar tratamiento"] = {
299902,
344344,
384058,
1283251,
},
["Quemadura de fusión"] = {
299905,
299906,
},
["Fake Rock - Player (Reverse Cast)"] = {
299907,
},
["Escuchar a escondidas"] = {
299908,
},
["Bucle lógico de mantenimiento"] = {
299909,
},
["Sortija de bits reiniciadora"] = {
299910,
301861,
},
["Kill Credit - Mechanized Chest"] = {
299912,
},
["Carga feroz"] = {
299914,
299915,
299917,
300550,
},
["Invocar talaclaros energizado"] = {
299920,
},
["Jugador cerca de la Forja"] = {
299921,
},
["Invocar roboxidado energizado"] = {
299924,
},
["Explosión nulificadora"] = {
299925,
},
["Invocar motoaraña energizada"] = {
299926,
299927,
},
["Alquimia abisal"] = {
299928,
},
["Barrera de buey"] = {
299929,
},
["Cambiar"] = {
299945,
403867,
1255971,
1264545,
1266608,
1293357,
},
["Escombros del rey"] = {
299950,
},
["Aumento de aventurero extraordinario"] = {
299952,
},
["Interacción (Traslado a cubierta de submarino en propulsor)"] = {
299953,
},
["Reverencia a la reina"] = {
299963,
299964,
},
["Explosión salobre"] = {
299965,
},
["Convocar a los sangraleta"] = {
299967,
299972,
299976,
299978,
},
["Tussel Tonks Boss Spawn Conversation"] = {
299969,
},
["Elige un pavor"] = {
299974,
},
["Hoja zumbante"] = {
299979,
299983,
},
["Tussel Tonks Boss Defeated Conversation"] = {
299980,
},
["Vejiga llena de aire"] = {
299997,
303326,
},
["Joyería abisal"] = {
300006,
},
["Encantamiento abisal"] = {
300007,
1262526,
1262527,
},
["Inscripción abisal"] = {
300008,
300014,
},
["Invocar orbe de oleada de poder"] = {
300017,
300059,
},
["Sobrecargar orbe"] = {
300019,
300069,
},
["Mount Construction Tracking Quest 1 (no Phase Shift) (Right Bot Job)"] = {
300021,
},
["Resistencia al ácido"] = {
300025,
304105,
},
["Invocar arpía"] = {
300026,
300035,
300821,
},
["Prince Area Trigger"] = {
300029,
},
["Arpía captura a Brok"] = {
300030,
},
["Pasiva de Krelun"] = {
300033,
},
["Cocina abisal"] = {
300034,
300036,
},
["KUJO Intro Conversation"] = {
300042,
},
["Herrería abisal"] = {
300044,
},
["Conveyor Gauntlet Conversation"] = {
300045,
},
["Capa colorida de Charlatán"] = {
300047,
},
["Peletería abisal"] = {
300048,
},
["Sastrería abisal"] = {
300051,
},
["Ingeniería abisal"] = {
300056,
},
["Quest Boss Hunter Killer - Player Tester"] = {
300060,
300084,
},
["Pesca abisal"] = {
300068,
},
["Herboristería abisal"] = {
300070,
},
["Favor de veta del mundo"] = {
300071,
300843,
300851,
324052,
},
["Desuello abisal"] = {
300072,
},
["Minería abisal"] = {
300073,
},
["Cambio de presión"] = {
300074,
302208,
},
["Fallo catastrófico"] = {
300076,
385572,
},
["Hablando"] = {
300085,
419587,
},
["Al abandonar, aparecen tentáculos"] = {
300090,
},
["Explosión mecánica"] = {
300092,
403636,
},
["Candelabro"] = {
300093,
},
["Cordura temporal"] = {
300100,
},
["Invocación de habilidad: Todos los reinos abiertos"] = {
300103,
300808,
},
["Estandarte de guerra de la Alianza"] = {
300104,
300922,
},
["Apoyo de Kee-La"] = {
300107,
},
["Confalón de guerra de la Alianza"] = {
300108,
300314,
},
["Corriente de ánima"] = {
300112,
300113,
},
["Clarividente Ori"] = {
300116,
},
["Carga: Soplete de amo de la chatarra"] = {
300121,
},
["Soplete de amo de la chatarra"] = {
300122,
},
["Bucle lógico de sinergia"] = {
300123,
},
["Bucle lógico de división"] = {
300124,
},
["Bucle lógico de recursión"] = {
300125,
},
["Sortija de bits revolucionada"] = {
300126,
301886,
},
["Sortija de bits interruptora"] = {
300127,
301887,
},
["Sortija de bits protectora"] = {
300128,
301884,
},
["Protocolo de autodestrucción"] = {
300129,
},
["Casco trogg 4 (gafas)"] = {
300130,
},
["Amo de la basura"] = {
300134,
},
["Piedra de detección"] = {
300135,
300328,
300539,
},
["Explosión de huevo"] = {
300137,
},
["Torreta mecarreptador"] = {
300138,
},
["Aguas de manantial"] = {
300139,
300157,
},
["Deflectores anodizados"] = {
300140,
},
["Confalón de guerra de la Horda"] = {
300141,
300925,
},
["Cubremuñecas de hiperhilo"] = {
300142,
301564,
},
["Superconductores bañados en oro"] = {
300143,
},
["Estandarte de guerra de la Horda"] = {
300144,
300923,
},
["Inducción electroestática"] = {
300145,
},
["Acechalgas boca de dragón"] = {
300146,
},
["Boca de dragón hondocoral"] = {
300147,
},
["Deslizador silencioso"] = {
300149,
},
["Fabius"] = {
300150,
},
["Buscaprofundo tintescamas"] = {
300151,
},
["Semental de las mareas"] = {
300152,
},
["Semental de las mareas carmesí"] = {
300153,
},
["Semental de las mareas plateado"] = {
300154,
},
["[DNT] Chowdown Organizer"] = {
300158,
},
["[DNT] Cosmetic - Flower Base (Medium)"] = {
300164,
},
["Interfaz persona-computadora"] = {
300168,
},
["Buscar tesoro"] = {
300169,
},
["Corazón a cuerda"] = {
300170,
300173,
300174,
300210,
},
["Adivinando"] = {
300172,
1223482,
},
["Carga: Aumento de aventurero experimental"] = {
300176,
},
["Carga: Pack de energía de bestiabot"] = {
300178,
},
["Carga: Puntero láser de mecanogato"] = {
300179,
},
["Riding Macaw - Exit at Start"] = {
300180,
},
["Carga: Terraburón G99.99"] = {
300181,
},
["Carga: Gallina cohete de emergencia"] = {
300182,
},
["Carga: Trampa de chatarra"] = {
300183,
},
["Carga: Insignia de la Resistencia de Pernoxidado"] = {
300184,
},
["Carga: Requisas de Pernoxidado"] = {
300185,
},
["Carga: Refribarril de Pernoxidado"] = {
300186,
},
["Carga: Fonógrafo de Pernoxidado"] = {
300187,
},
["Cañón de chatarra"] = {
300188,
},
["Carga: Dispositivo de transferencia de protocolo"] = {
300189,
},
["Carga: Mecanobocado"] = {
300190,
},
["Carga: Relevo de digitalización holográfica"] = {
300191,
},
["Carga: Equipo de reparación de emergencia"] = {
300192,
},
["Carga: Pack de energía de emergencia"] = {
300193,
},
["Carga: Sardinillas enlatadas"] = {
300194,
},
["Scrap Cannon Cosmetic"] = {
300195,
},
["Carga: DUCAB-371"] = {
300196,
},
["Carga: Caja de batalla"] = {
300197,
},
["Carga: Aumento de aventurero extraordinario"] = {
300198,
},
["Carga: Aumento de aventurero avanzado"] = {
300199,
},
["Bobina de electrochoque"] = {
300207,
},
["Carga: Desplazador temporal personal"] = {
300208,
},
["Carga: Rociabot anaranjado"] = {
300209,
},
["Cerrado con llave"] = {
300212,
},
["Vuelo desbloqueado: Kua'fon"] = {
300214,
},
["Carga: Rociabot verde"] = {
300215,
},
["Carga: Rociabot azul"] = {
300216,
},
["Carga: Mecanogarra de utilidad"] = {
300217,
},
["Carga: Microbot XD"] = {
300218,
},
["Carga: Diferencial perfectamente sincronizado"] = {
300219,
},
["Carga: Mochila antigravedad"] = {
300220,
},
["Carga: Torreta de bolsillo de Pernoxidado"] = {
300221,
},
["Carga: Pandilla de molestrones"] = {
300222,
},
["Muro de cordura"] = {
300223,
300264,
305934,
},
["Carga: Radio del mercado negro encriptada"] = {
300224,
},
["Carga: Tarjeta perforada generada por reprocedimiento"] = {
300225,
},
["Carga: TK32[DNT]"] = {
300226,
},
["Carga: TK33[DNT]"] = {
300227,
},
["Carga: TK34[DNT]"] = {
300228,
},
["Carga: TK35 [DNT]"] = {
300229,
},
["Carga: TK36[DNT]"] = {
300230,
},
["Carga: TK37[DNT]"] = {
300231,
},
["Carga: TK38[DNT]"] = {
300232,
},
["Carga: TK39[DNT]"] = {
300233,
},
["Carga: TK40[DNT]"] = {
300234,
},
["Carga: TK41[DNT]"] = {
300235,
},
["Carga: TK42[DNT]"] = {
300236,
},
["Carga: TK43[DNT]"] = {
300237,
},
["[DNT] Client Scene"] = {
300238,
},
["Carga: TK44[DNT]"] = {
300239,
},
["Escuchar"] = {
300243,
300247,
300248,
300249,
300250,
300252,
300253,
300254,
300255,
300256,
300262,
300263,
363968,
457345,
460991,
473360,
1290502,
},
["Rápidos embravecidos"] = {
300244,
},
["Seguir ruta de transporte"] = {
300246,
},
["Desactivar resguardo ancestral"] = {
300258,
300298,
300299,
300301,
300303,
300304,
300305,
300306,
300311,
300327,
300329,
300330,
300339,
300340,
300341,
300343,
300350,
300891,
},
["Susurrando"] = {
300259,
},
["Desplazador temporal personal"] = {
300265,
},
["Rociabot naranja"] = {
300266,
},
["Rociabot verde"] = {
300267,
},
["Rociabot azul"] = {
300268,
},
["Mecanogarra de utilidad"] = {
300269,
301054,
},
["Microbot XD"] = {
300270,
301055,
},
["Diferencial perfectamente sincronizado"] = {
300271,
},
["Mochila antigravedad"] = {
300272,
302677,
303841,
},
["Torreta de bolsillo de Pernoxidado"] = {
300273,
302841,
302843,
},
["Pandilla de molestrones"] = {
300274,
302882,
302883,
378032,
},
["Huevo de criadero"] = {
300276,
},
["Tarjeta perforada generada por reprocedimiento"] = {
300277,
},
["Oscilador galvánico"] = {
300278,
},
["Bobinas de ignición en cadena"] = {
300279,
},
["TK34[DNT]"] = {
300280,
},
["TK35[DNT]"] = {
300281,
},
["TK36[DNT]"] = {
300282,
},
["TK37[DNT]"] = {
300283,
},
["TK38[DNT]"] = {
300284,
},
["TK39[DNT]"] = {
300285,
},
["TK40[DNT]"] = {
300286,
},
["TK41[DNT]"] = {
300287,
},
["TK42[DNT]"] = {
300288,
},
["TK43[DNT]"] = {
300289,
},
["TK44[DNT]"] = {
300290,
},
["Cajón de R.E.P.U.E.S.T.O."] = {
300291,
},
["[DNT] Chowdown Winner"] = {
300295,
},
["Caída en picada"] = {
300302,
322724,
322725,
324480,
324482,
},
["Ovoxplosión"] = {
300308,
1268802,
1268961,
1270611,
1286972,
1290432,
},
["Rocío de las mareas"] = {
300309,
300373,
},
["Agua flotante"] = {
300313,
},
["Marcar a Alexstrasza"] = {
300315,
300316,
300317,
306353,
306354,
306355,
},
["Shadowy Ghost Pet Visual"] = {
300319,
},
["Ideas - Gazlowe - Horda"] = {
300320,
},
["Ideas - Gazlowe - Alianza"] = {
300321,
},
["Ideas - Príncipe Erazmin"] = {
300322,
},
["Ideas - Sobrechispa - Alianza"] = {
300323,
},
["Ideas - Sobrechispa - Horda"] = {
300324,
},
["Grillo dorado"] = {
300325,
},
["Ideas - Waren Remache"] = {
300326,
},
["Ideas - Christy Engranazo"] = {
300331,
},
["Ideas - Grizzek"] = {
300333,
},
["Ideas - Saffy"] = {
300336,
},
["Ideas - Reciclador Kerchunk"] = {
300338,
},
["Adepto osuno"] = {
300346,
},
["Teletransporte de Cromi"] = {
300347,
343942,
},
["Teletransportación de Merithra"] = {
300348,
},
["Adepto felino"] = {
300349,
},
["Puño ascendente"] = {
300351,
300353,
300354,
300355,
320759,
},
["Ideas - Flip Supercarga"] = {
300356,
},
["Ideas - Pristy Supercarga"] = {
300357,
},
["Ideas - Ricket"] = {
300358,
},
["Ideas - Cork Stuttguard"] = {
300360,
},
["Ideas - Bolten Chispaelástico"] = {
300361,
},
["Final Word Visual"] = {
300362,
},
["Vástago fantasmal"] = {
300367,
},
["Viaje a Tiragarde"] = {
300372,
},
["Limpiar despotenciaciones de batalla"] = {
300376,
},
["Montar Alacielo azur"] = {
300377,
},
["[DNT] Remove Item"] = {
300380,
381600,
381895,
381941,
382462,
414389,
414435,
415966,
440796,
449346,
454946,
1247692,
1278995,
1284595,
1289570,
1289577,
},
["Controlador de afijos"] = {
300383,
},
["Exterminador"] = {
300385,
300388,
300411,
300412,
300426,
332603,
332609,
},
["Minimante"] = {
300387,
},
["[DNT] Cosmetic - Hozen Squid Hat"] = {
300389,
},
["Posterior a Christy Engranazo"] = {
300390,
},
["Finalizador del 10% - Rebelión de Pernoxidado"] = {
300391,
},
["Invocar Izira Juratuercas"] = {
300392,
300393,
},
["Descarga ferviente"] = {
300395,
},
["Ping Dragons"] = {
300397,
},
["Teletransporte de Alexstrasza"] = {
300398,
},
["[DNT] Ping Huxzar 1"] = {
300399,
},
["[DNT] Ping Elryna 1"] = {
300400,
},
["[DNT] Ping Snapdragon 1"] = {
300401,
},
["Escena de ritual"] = {
300402,
},
["Puños atronadores"] = {
300403,
300404,
},
["[DNT] Cosmetic - Hozen Squid Head"] = {
300405,
},
["[DNT] Brew Channel"] = {
300406,
},
["Mole fanática"] = {
300408,
},
["Rejuvenecedor"] = {
300409,
330615,
},
["Cosmético - Ídolo hozen"] = {
300413,
},
["Atando"] = {
300416,
317093,
317243,
317244,
317543,
369899,
369915,
374539,
440761,
1233302,
},
["Efusivo"] = {
300417,
},
["[DNT] Create Complimentary Brewfest Sampler"] = {
300418,
},
["Comandando"] = {
300421,
301064,
},
["[DNT] Brew Omni"] = {
300422,
},
["[DNT] Brew Explosion"] = {
300425,
},
["Encolerizado"] = {
300428,
1235879,
},
["Entrada al palacio"] = {
300430,
305611,
305613,
},
["Teletransporte: Operación: Mecalópolis"] = {
300433,
},
["Maleficio atrapante"] = {
300436,
1246914,
},
["Limpiar el Corazón corrupto"] = {
300437,
},
["Velocidad de movimiento menor+"] = {
300438,
},
["Burbuja reactiva"] = {
300440,
300493,
},
["[DNT] Brewfest Reveler"] = {
300441,
300442,
300443,
300444,
300445,
300446,
300447,
300448,
300449,
300450,
300451,
300452,
300453,
300454,
300455,
300456,
300457,
300458,
300459,
300460,
300461,
300462,
},
["[DNT] Laser Eyes"] = {
300463,
},
["Dispositivo de computación de bolsillo"] = {
300465,
},
["Mostrar todas las recetas"] = {
300467,
},
["[DNT] Kua Kill Credit"] = {
300468,
},
["[DNT] Event Creatures Alive"] = {
300469,
},
["Sudario de determinación"] = {
300470,
317388,
317389,
317407,
317408,
317409,
317410,
317411,
317412,
317413,
317414,
317415,
317416,
317417,
317418,
317419,
318389,
391823,
},
["Damaged Visual FX"] = {
300471,
},
["Invocar panadero"] = {
300475,
},
["Jump Trigger Visual"] = {
300477,
332479,
338297,
},
["Divide y vencerás"] = {
300478,
300480,
305415,
307331,
307332,
384689,
384691,
403516,
403549,
403727,
},
["Teletransporte: Salida de calabozo de Mecalópolis"] = {
300481,
},
["Jefe 01 derrotado"] = {
300482,
305618,
305619,
},
["Provocaciones de la reina Azshara"] = {
300483,
},
["Personaje con misión falso"] = {
300484,
},
["Energizar resguardo de poder"] = {
300490,
303175,
303697,
},
["Tiempo de reutilización de Salto"] = {
300495,
},
["Erupción ferviente"] = {
300500,
301807,
301808,
},
["Advertir a los jugadores sobre Dogma maníaco"] = {
300501,
},
["Maestría arcana"] = {
300502,
385441,
1236712,
1236721,
1241729,
},
["[DNT] Unpowered"] = {
300505,
},
["[DNT] Maintain Summon: Kelya"] = {
300506,
300509,
},
["Idear nuevos inventos"] = {
300507,
},
["Maleficio debilitante"] = {
300508,
},
["Suicidio silencioso (fuego)"] = {
300510,
},
["Ocultar recetas bloqueadas"] = {
300511,
},
["[DNT] Ping Kelya 1"] = {
300513,
},
["[DNT] Power Beam"] = {
300516,
300767,
300776,
300778,
300779,
300780,
300781,
300782,
300783,
1230797,
},
["Criaturas de evento derrotadas"] = {
300517,
},
["Canto de Azshara"] = {
300524,
303706,
303712,
303717,
},
["Arrojar basura"] = {
300525,
300547,
300560,
303221,
316690,
324115,
324127,
324129,
324147,
324150,
472555,
472576,
472578,
},
["Tallamentes"] = {
300526,
300529,
300530,
},
["Disonancia cognitiva"] = {
300527,
},
["Destrucción cognitiva"] = {
300528,
},
["¡Comprando!"] = {
300533,
300534,
300535,
300536,
300537,
300538,
},
["[DNT] Place Blessing"] = {
300540,
},
["Colocar bendición"] = {
300541,
},
["Canción de esperanza"] = {
300543,
300544,
},
["Ruptura poderosa"] = {
300545,
300546,
},
["PvP Supply Drop Open - Horde Wins (Nazjatar)"] = {
300558,
},
["PvP Supply Drop Open - Alliance Wins (Nazjatar)"] = {
300559,
},
["[DNT] Summon Magni"] = {
300564,
300565,
311104,
311105,
},
["Habitación central revelada"] = {
300567,
},
["Aproximación de jefe anguila"] = {
300568,
},
["Sobrecarga de archivos"] = {
300569,
300572,
},
["Primera fuente de poder destruida"] = {
300570,
},
["Estatua de jugador"] = {
300571,
300583,
300589,
},
["Invocar estatua de jugador"] = {
300574,
300588,
},
["Aproximación de jefe de ira"] = {
300578,
300992,
},
["Voluntad de la reina naga"] = {
300579,
},
["Última fuente de poder destruida"] = {
300580,
},
["Una presencia oscura en el palacio"] = {
300581,
},
["Aspafresno traicionada"] = {
300582,
},
["Portal de realidad"] = {
300584,
302198,
302200,
302202,
302219,
303297,
},
["Aspafresno derrotada"] = {
300585,
},
["Aproximación a Criadero"] = {
300586,
},
["Géiser efusivo"] = {
300590,
300593,
300595,
},
["Aproximación al Consejo naga"] = {
300591,
},
["Consejo naga derrotado"] = {
300594,
},
["Aproximación de heraldo de N'zoth"] = {
300597,
},
["Corrupción de archivos"] = {
300598,
},
["Lanza penetrante"] = {
300600,
300601,
300602,
300604,
300607,
302709,
454352,
454357,
},
["[DNT] Summon Alemental Keg"] = {
300603,
302811,
},
["Heraldo de N'zoth derrotado"] = {
300608,
},
["Mordida con colmillos"] = {
300610,
357953,
},
["Atando algas"] = {
300611,
300614,
300653,
300684,
},
["Mejorar sinapsis"] = {
300612,
},
["Comprobación de inicio de sesión de equipo de montura"] = {
300617,
},
["Prospección de osmenita en masa"] = {
300619,
},
["Acceso: Estación de carga"] = {
300623,
300627,
300765,
300794,
},
["Escudo destrozado"] = {
300626,
},
["Remolino del Vacío"] = {
300629,
300630,
},
["Invocar a Shandris Plumaluna"] = {
300632,
301420,
},
["Shandris Plumaluna está cerca"] = {
300633,
301415,
},
["Pesadilla en ciernes"] = {
300635,
300636,
300732,
},
["Cuervo - Mátenme"] = {
300637,
},
["Cancelar + Iniciar conversación"] = {
300639,
},
["La Primera Arcanista Thalyssra está cerca"] = {
300641,
302227,
},
["Forzar el permiso de monturas terrestres"] = {
300644,
},
["[DNT] Conversation - First Pack Death"] = {
300649,
},
["Smog sofocante"] = {
300650,
446328,
446332,
458430,
},
["Finalizador del 20% - Rebelión de Pernoxidado"] = {
300652,
300654,
301803,
},
["Invocar escama"] = {
300655,
300823,
},
["[DNT] Ping - Trap Room RP"] = {
300658,
},
["Baba consumidora"] = {
300659,
},
["Reclutas"] = {
300662,
300666,
300680,
},
["Invocar guardián de Lindie"] = {
300664,
},
["Misil nuclear de prueba"] = {
300669,
},
["[DNT] Ping Direhorn - Near Grass"] = {
300673,
},
["Invocar guardián de Alarian"] = {
300677,
},
["[DNT] Update Phases"] = {
300679,
301744,
359620,
368213,
418843,
440618,
440623,
453079,
1288753,
},
["Crear gloria creciente"] = {
300692,
},
["Alertar"] = {
300694,
},
["Alma resistente"] = {
300695,
316911,
340843,
457427,
},
["Golpemático giratorio"] = {
300696,
300708,
},
["Invocar guardián de Bjorn"] = {
300697,
300700,
},
["Punta de veneno congelado"] = {
300698,
300699,
},
["[DNT] Conversation - First Trap Deactivated"] = {
300703,
},
["[DNT] Conversation - Last Trap Deactivated"] = {
300704,
},
["Mácula séptica"] = {
300705,
},
["Zarcillos tóxicos"] = {
300706,
},
["Teletransporte: Radiancia de Azshara"] = {
300710,
},
["Teletransporte: Behemoth de Aguasnegras"] = {
300711,
},
["Teletransporte: Lady Aspafresno"] = {
300712,
},
["Teletransporte: El Criadero"] = {
300713,
},
["Poción de furia desbocada"] = {
300714,
300717,
300749,
300750,
300751,
},
["Invocar conejito láser"] = {
300716,
315359,
},
["Suelo séptico"] = {
300719,
300962,
},
["Teletransporte: Consejo naga"] = {
300720,
},
["Rayo de golpemático giratorio"] = {
300721,
},
["Teletransporte: Za'qul"] = {
300723,
},
["Teletransporte: Azshara"] = {
300724,
},
["Cancel NRG-100 Auras + Flag Tracking Quest"] = {
300726,
},
["Invocar guardián de Kee-La"] = {
300727,
},
["Puerta de sombras"] = {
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
},
["Guillotina de vitalidad"] = {
300730,
300731,
},
["Guillotina saciada"] = {
300733,
},
["[DNT] Ping - Watcher Boss Defeated"] = {
300737,
},
["Teletransportarse adentro"] = {
300738,
346256,
365276,
1230316,
1278086,
},
["Escalada eléctrica"] = {
300739,
300740,
},
["Poción de alivio salvaje"] = {
300741,
300744,
300752,
300753,
300754,
},
["Insatiable Torment [DNT]"] = {
300742,
},
["Escudo del corruptor"] = {
300746,
},
["Garra celestial"] = {
300747,
},
["Crear sombranoche"] = {
300748,
},
["Explosión de golpemático"] = {
300755,
},
["Ágata salvia transzonal"] = {
300756,
},
["[DNT] Console Visual"] = {
300758,
359941,
},
["[DNT] Powered"] = {
300763,
},
["Limodescarga"] = {
300764,
},
["Sostener pollo"] = {
300766,
},
["Sable del arrancavidas"] = {
300771,
300772,
347976,
347977,
},
["Oleada de limo"] = {
300774,
300777,
300787,
300816,
},
["Teletransporte: Banda de Nazjatar"] = {
300775,
},
["Acceso adquirido"] = {
300790,
},
["[DNT] Cooldown"] = {
300792,
397482,
},
["Toque de lo desconocido"] = {
300796,
300803,
},
["Crear corraíz"] = {
300798,
},
["[DNT] Wayshrine Vehicle"] = {
300799,
},
["Mareas arremolinadas"] = {
300805,
300806,
},
["Baluarte místico"] = {
300813,
300814,
},
["Flujo - Reclamo (JDA)"] = {
300815,
},
["Arpía captura a la Horda"] = {
300819,
},
["Compendio altonato del Gran Cataclismo"] = {
300830,
302188,
},
["Crédito de muerte: Forja del Corazón"] = {
300831,
},
["Presión volcánica"] = {
300832,
},
["Kill Credit: Major Interact"] = {
300833,
},
["[DNT] Summon Dark Iron Cog"] = {
300834,
302812,
},
["Ping Alliance to Summon Harpy (DNT)"] = {
300836,
},
["Pulcribot atrapado"] = {
300838,
},
["Moco ardiente"] = {
300840,
300841,
},
["Prisión líquida"] = {
300842,
},
["Residuo del Vacío"] = {
300847,
329575,
329577,
},
["Liberación controlada"] = {
300848,
},
["Ping Rupert to Summon Harpy (DNT)"] = {
300849,
},
["Consola titánica"] = {
300850,
301632,
},
["Erupción abrasadora"] = {
300852,
300853,
300865,
300868,
300910,
1241114,
1241116,
1241117,
1241118,
1241121,
},
["Cubrir hechizo - Activar explosivos"] = {
300854,
},
["Salva horrorosa"] = {
300855,
304870,
304875,
},
["Mordedura lacerante"] = {
300856,
},
["Pringue viscosa"] = {
300859,
},
["[DNT] Cosmetic - Shield Visual"] = {
300862,
},
["Marcar a Rupert para cancelar la invocación (STM)"] = {
300863,
},
["Esencia de Azeroth"] = {
300866,
301483,
},
["Set Player as Loyalist [DNT]"] = {
300871,
},
["Kill Credit: Minor Interact"] = {
300881,
309491,
},
["Mareo de inversión"] = {
300882,
300883,
300888,
300889,
300957,
},
["Destruir fuente de poder"] = {
300884,
},
["Nova pútrida"] = {
300885,
},
["Temporizador de camino de pulcribot"] = {
300886,
300950,
},
["Cápsula aqir"] = {
300887,
},
["[DNT] Knockback"] = {
300890,
315182,
316366,
397451,
449122,
452330,
1222792,
1231114,
1237239,
1289972,
1308204,
},
["Pulverizador purificador"] = {
300894,
},
["Armadura forjabisal"] = {
300896,
},
["[DNT] Direhorn Transfer"] = {
300897,
},
["Núcleo de alma creciente"] = {
300898,
300908,
300909,
300945,
},
["Centinela alerta"] = {
300905,
300911,
300912,
},
["Activación de escena"] = {
300906,
301870,
},
["Compendio altonato de tormentas"] = {
300913,
300919,
302189,
},
["Orbe de los ahogados"] = {
300914,
300916,
300926,
300931,
},
["Cancelar Reino de la Fantasía"] = {
300915,
},
["Juicio de la tormenta"] = {
300917,
},
["Petrosalmuera"] = {
300918,
},
["Acuófilo"] = {
300921,
},
["Herboristería de Shadowlands"] = {
300932,
},
["Brinquito aventurero"] = {
300934,
},
["Finalizador del 5% - Rebelión de Pernoxidado"] = {
300936,
},
["Invocar robot chatarra"] = {
300937,
},
["Perla de maná verde resplandeciente"] = {
300939,
},
["Perla de maná roja resplandeciente"] = {
300940,
},
["Cosmetic - Ranishu Eat Trash Cube - Breakable"] = {
300941,
},
["¿Qué hay en la caja?"] = {
300942,
},
["Desbloqueo de ranura de Corazón de Azeroth"] = {
300949,
},
["[DNT] Credit - Step 5 Complete"] = {
300951,
},
["Cáustico"] = {
300954,
},
["[DNT] Faceless Whisper"] = {
300958,
},
["[DNT] Conversation - Faceless Boss Defeated"] = {
300959,
},
["[DNT] Void Base"] = {
300964,
},
["Batería de maná ingeniosa"] = {
300969,
300970,
300971,
300989,
307216,
},
["Naga Spawn Visual"] = {
300973,
},
["Perla de maná amarilla resplandeciente"] = {
300974,
},
["Púa terránea"] = {
300975,
},
["Sangre bullente"] = {
300976,
},
["Not Ready For Quest Credit"] = {
300977,
300981,
},
["[DNT] Emerald Dragonscale"] = {
300979,
},
["Residuo bullente"] = {
300982,
300983,
},
["[DNT] Hold Barrel"] = {
300988,
322471,
370110,
370798,
},
["[DNT] Ping - Lift Taken"] = {
300995,
},
["Furia de Azshara"] = {
300997,
303944,
},
["Nova bullente"] = {
301000,
301003,
},
["Icor oscuro"] = {
301008,
301147,
301154,
323461,
323462,
323464,
},
["Hincador zanj'ir"] = {
301015,
},
["Algaleta"] = {
301020,
},
["Caparazón diamantino reluciente"] = {
301021,
},
["Buscanidos garrarena"] = {
301022,
},
["Caparazón titilante perlalescente"] = {
301023,
},
["Caparazón titilante lustroso"] = {
301024,
},
["Caparazón titilante brillante"] = {
301025,
},
["Aguijoneador cantaespín"] = {
301026,
},
["Pesadilla cuevaoscura"] = {
301027,
},
["Devorador cantaespín"] = {
301028,
},
["Emboscador apagado"] = {
301029,
},
["Engendro de Nalaada"] = {
301030,
},
["Ansiasangre demente"] = {
301031,
},
["Frenesí faucedaga"] = {
301032,
},
["Octópodo sin nombre"] = {
301033,
},
["Caparazón blando de amatista"] = {
301034,
},
["Caparazón blando primástico"] = {
301035,
},
["Babosa marina luzúmida"] = {
301036,
},
["Serpentino"] = {
301037,
},
["Furia marina"] = {
301038,
},
["Tormentira"] = {
301039,
},
["Fortaleza de arena"] = {
301040,
},
["Hidra de escamas"] = {
301041,
},
["Murgle"] = {
301042,
},
["Renacuajo necroaleta"] = {
301043,
},
["Algan petrosalmuera"] = {
301044,
},
["Algan en ciernes"] = {
301045,
},
["Azotezno de coral"] = {
301046,
},
["Anguila sigilosa"] = {
301047,
},
["Cría ahogada"] = {
301048,
},
["Snorf dorado"] = {
301049,
},
["Mordisqueador nievesuave"] = {
301050,
},
["Hocicote pelorrancio"] = {
301051,
},
["OOX-35/MG"] = {
301052,
302102,
302148,
},
["Robomano perdida"] = {
301053,
},
["Microbot 8D"] = {
301056,
},
["Extrayendo"] = {
301058,
311512,
311513,
363865,
1219044,
1219046,
1251313,
1251314,
1251315,
1251316,
1299380,
},
["Marcador de Sentencia"] = {
301059,
301071,
},
["Marcar Observador"] = {
301060,
},
["[DNT] Hold Barrel Run"] = {
301066,
},
["[DNT] Credit - Scenario Complete"] = {
301070,
304268,
316230,
},
["Teletransporte: Cámara del Corazón"] = {
301072,
},
["[DNT] Summon Interrogator's Whisper"] = {
301077,
},
["Recolectar botín"] = {
301080,
301085,
301086,
301090,
},
["Actualizar fases - Sombra de alas negras"] = {
301082,
},
["Pesca de tragón de manantial caliente"] = {
301092,
},
["Empalado por una espada"] = {
301093,
},
["Entrando a las catacumbas"] = {
301097,
314429,
},
["Ping Companion"] = {
301103,
301235,
},
["[DNT] Summon Hozen Totem"] = {
301105,
302813,
},
["Arremetida rodante"] = {
301119,
301123,
},
["Mordedura negra"] = {
301121,
301124,
},
["Burbuja del Vacío"] = {
301126,
301247,
1234321,
1256022,
1256043,
1256044,
},
["Masticahuesos"] = {
301136,
},
["Rondabot aracnoide"] = {
301137,
},
["Preparando grifo"] = {
301139,
},
["Seguidor: Capitán"] = {
301140,
},
["Cheat Death - test spell DNT"] = {
301144,
},
["Céfiro de la cima"] = {
301157,
},
["Moquito resonante"] = {
301162,
},
["Desequilibrio"] = {
301163,
301164,
346038,
},
["Gryphon Ride Complete (DNT)"] = {
301165,
},
["Repetir presentación"] = {
301169,
301244,
303126,
304409,
304410,
},
["Líneas de poder"] = {
301171,
301172,
301173,
},
["Elige una habilidad definitiva"] = {
301179,
},
["Muerte de robot"] = {
301181,
},
["Cosmetic - Sleep Zzz - Back Sleeper"] = {
301182,
},
["Cosmetic Crash"] = {
301183,
},
["Examinar heridas"] = {
301186,
},
["Consolar"] = {
301188,
},
["Pacto letal"] = {
301192,
},
["Play Scene - Waterfall Ship"] = {
301198,
},
["Scott Test Vehicle Record"] = {
301201,
},
["Scott Test Interactible Conditions"] = {
301202,
},
["Follow Taxi Path"] = {
301203,
},
["XP - Hunter Akana"] = {
301205,
},
["XP - Farseer Ori"] = {
301206,
},
["XP - Bladesman Inowari"] = {
301207,
},
["Llenar"] = {
301275,
301276,
301277,
},
["Poción de sanación abisal"] = {
301308,
301310,
301311,
301312,
},
["Invocar al Sinaliento"] = {
301309,
304377,
},
["Largocircuito"] = {
301330,
301349,
301381,
301388,
},
["[DNT] Timer Aura"] = {
301334,
395459,
395627,
395628,
395629,
436082,
},
["[DNT] Event Complete"] = {
301339,
},
["General Trigger 1 (AE)"] = {
301348,
},
["Rueda dentada metalcrispy"] = {
301358,
},
["Manta de montura de brisamarina"] = {
301367,
301403,
},
["Nova de babas"] = {
301372,
},
["Manta de montura brisamarina"] = {
301378,
},
["[DNT] All Waves Complete"] = {
301390,
},
["[DNT] Wave Counter"] = {
301391,
301464,
},
["Mecabocados"] = {
301392,
},
["Vejiga de cuero dragada"] = {
301405,
},
["Decreto: Repetir presentación"] = {
301408,
},
["Superengranajes"] = {
301418,
},
["Montones de engranajes"] = {
301423,
301473,
},
["Explosión controlada"] = {
301424,
301425,
305787,
},
["Tussel Tonks Boss Aggro Conversation"] = {
301429,
},
["Invocar muro de agua"] = {
301432,
},
["Campo de fuerza temporal"] = {
301434,
301561,
},
["Rastrear a Nathanos"] = {
301463,
301720,
301746,
301747,
},
["Agresión de jalea"] = {
301465,
},
["Cosmetic - Hold Toolbox"] = {
301466,
},
["To Nazjatar! [DNT]"] = {
301467,
301468,
301469,
301470,
},
["Kill Credit - Ritual Incremented"] = {
301471,
},
["Saliendo de las catacumbas"] = {
301472,
},
["Agua potenciada"] = {
301474,
301481,
},
["Deshabilitar agua"] = {
301475,
301482,
301763,
},
["Canalizar energía"] = {
301476,
301478,
301749,
301752,
1293867,
1303967,
},
["Púa perforadora"] = {
301477,
301492,
301494,
301725,
301929,
301930,
305187,
322735,
322736,
379983,
379986,
},
["Liberar celda de energía"] = {
301479,
},
["Revival Vehicle Record"] = {
301480,
},
["Ritual Complete - Trigger Attack (DNT)"] = {
301485,
},
["Ojos de pollo"] = {
301487,
},
["Circuito de ferocidad"] = {
301490,
},
["Canalización de tormenta"] = {
301493,
},
["Hacha aplastante"] = {
301496,
301498,
301533,
456655,
456656,
456658,
},
["Mejorar capa"] = {
301500,
301579,
301589,
301600,
301601,
301602,
301603,
301604,
301605,
301606,
301608,
301609,
301610,
301613,
319707,
},
["Dentro de la Arena"] = {
301501,
},
["Acoplando válvula de escape"] = {
301505,
301555,
301566,
},
["[DNT] Tier 1 Chest"] = {
301507,
},
["[DNT] Tier 2 Chest"] = {
301508,
},
["[DNT] Tier 7 Chest"] = {
301509,
},
["[DNT] Tier 6 Chest"] = {
301510,
},
["[DNT] Tier 5 Chest"] = {
301511,
},
["[DNT] Tier 4 Chest"] = {
301512,
},
["[DNT] Tier 3 Chest"] = {
301513,
},
["Out of Bounds Tester"] = {
301514,
301515,
},
["Niebla perturbadora"] = {
301516,
},
["Aumento de energía masivo"] = {
301518,
},
["Fuego potenciado"] = {
301519,
301563,
},
["Deshabilitar fuego"] = {
301520,
301568,
},
["Obtener escama cargada"] = {
301522,
301654,
},
["Bioelectrificar"] = {
301524,
304183,
},
["Potenciar escama inactiva"] = {
301527,
},
["Cancelar Potenciar escama inactiva"] = {
301529,
},
["Superconductor"] = {
301531,
},
["Liberar cautivos"] = {
301534,
301538,
301539,
301540,
301541,
},
["Tierra potenciada"] = {
301546,
301571,
},
["Deshabilitar tierra"] = {
301547,
301573,
},
["[DNT] Participation Credit"] = {
301551,
308295,
312842,
313000,
313004,
313027,
313150,
313510,
313544,
313596,
314011,
314098,
314189,
315620,
317379,
},
["Liberando presión"] = {
301552,
301556,
301569,
},
["Maestra de vuelo: Kelya Puestaluna"] = {
301553,
},
["Desvío anodizado"] = {
301554,
},
["Cosmetic - Smoking"] = {
301560,
301565,
301567,
},
["Pulsar el gran botón rojo"] = {
301572,
},
["Escalofrío venenoso"] = {
301576,
301624,
},
["Retirar a Shandris"] = {
301577,
},
["Poción de sanación espiritual"] = {
301578,
307192,
},
["Limpiar charcos cercanos"] = {
301582,
},
["Laceración dirigida"] = {
301583,
},
["La Puerta de los Dobles"] = {
301584,
301593,
301595,
},
["Provocación de Azshara 01"] = {
301585,
},
["Grito de prelanzamiento de Ola tóxica"] = {
301586,
},
["Llevar libros nagas"] = {
301588,
},
["Trampa de máquina - Jugador (Lanzamiento al revés)"] = {
301594,
},
["Imagen de Azshara"] = {
301597,
},
["Statue (DNT)"] = {
301614,
},
["Cliente del bar"] = {
301615,
},
["Propagación"] = {
301616,
},
["Cancelar: Propagación"] = {
301617,
},
["Provocación de Azshara 02"] = {
301618,
},
["[DNT] Mug Offhand"] = {
301619,
},
["Invocar a la pandilla de dobles"] = {
301620,
},
["Descartar robodesechos"] = {
301623,
301872,
},
["Erupción elemental"] = {
301625,
},
["Reliquia del Imperio Negro"] = {
301628,
301699,
},
["[DNT] Flower Patch + Sunshaft"] = {
301630,
},
["Jake Test Interactible Conditions"] = {
301631,
},
["[DNT] Flower Patch"] = {
301635,
},
["Aumentar estado del mundo"] = {
301636,
348834,
348835,
},
["Muerte de doble"] = {
301637,
},
["Quest Invis 6"] = {
301639,
},
["Pila de cadáveres de cantaespín"] = {
301640,
},
["Ecos de Gladiador"] = {
301641,
},
["Poder del Vacío"] = {
301643,
301644,
413106,
432225,
432226,
},
["Walton Conversation"] = {
301645,
},
["Aportar: Valor de recursos (40%)"] = {
301646,
},
["Aportar: Valor de recursos (16%)"] = {
301649,
},
["Aportar: Valor de recursos (80%)"] = {
301650,
},
["Escala de modificación 120%"] = {
301651,
},
["Aportar: Valor de recursos (6%)"] = {
301652,
},
["Destino desolado"] = {
301653,
301665,
},
["[DNT] Scale of the Blue Aspect"] = {
301655,
},
["Colapso mental"] = {
301656,
301771,
301773,
301774,
301795,
316771,
},
["Vínculo esencial"] = {
301657,
301937,
301944,
444665,
444666,
444667,
444670,
444677,
1225859,
1242867,
1242882,
1242883,
1242900,
1243162,
1245948,
1245978,
},
["Cargar a ubicación"] = {
301664,
},
["Explosión de naturaleza"] = {
301666,
301668,
383397,
383401,
},
["Teletransporte de Kalecgos"] = {
301669,
},
["PTR ONLY Set 8.1.5 Loyalist Choice [DNT]"] = {
301672,
},
["PTR ONLY Set 8.1.5 Non-Loyalist Choice [DNT]"] = {
301673,
},
["[DNT] Ellen Shadow State"] = {
301675,
},
["Resguardo contra las sombras"] = {
301676,
},
["Kill Credit: Doppel Gate Event"] = {
301678,
},
["Simulación de Fuego rápido"] = {
301682,
},
["Poción de maná espiritual"] = {
301683,
307193,
},
["Cadenas de almas"] = {
301684,
301710,
342153,
353531,
353532,
354081,
354082,
},
["Control de salud"] = {
301685,
474287,
},
["Drill Rig Tutorial: Send Event"] = {
301688,
},
["Salva de Errante"] = {
301690,
301694,
301721,
},
["Ojo de los Errantes"] = {
301693,
},
["PH Nazjatar Upgrade"] = {
301695,
301696,
301697,
301698,
301700,
301702,
301703,
301704,
301705,
301706,
},
["Mejorar objeto"] = {
301701,
301772,
},
["Seen Horde (DNT)"] = {
301707,
},
["Potenciar objeto"] = {
301708,
},
["Fatalidad infinita"] = {
301709,
301716,
301717,
301729,
301748,
},
["Recuerdo arcano"] = {
301713,
},
["Kill Credit: Threat List"] = {
301718,
302154,
344116,
344119,
344201,
344319,
},
["Llamado del cazador"] = {
301722,
},
["Andanada de Errante"] = {
301723,
},
["Recuerdo del pacto"] = {
301727,
314461,
},
["[DNT] Tankard Main Hand"] = {
301728,
},
["Destrucción infinita"] = {
301730,
},
["Actualización de conversación de Baine"] = {
301731,
},
["Choque neumático"] = {
301734,
},
["Arcanocristal bentónico - Activar"] = {
301736,
301761,
305204,
},
["Arcanocristal bentónico"] = {
301738,
301739,
301758,
301762,
},
["Lleno de desechos"] = {
301740,
},
["Fijarse en Tess"] = {
301750,
},
["Arrojar desechos"] = {
301751,
},
["Relámpago teselado"] = {
301753,
301754,
},
["Arcanocristal piroclástico"] = {
301765,
301900,
},
["Arcanocristal piroclástico - Activar"] = {
301766,
301898,
305205,
},
["Arcanocristal piroclástico - Desactivar"] = {
301767,
301899,
},
["Corazón glauco"] = {
301768,
},
["Tormento oscuro"] = {
301769,
},
["Rastrear a Tess"] = {
301775,
},
["Reproducir escena - Ver el ejército"] = {
301776,
},
["Vacío - Básico"] = {
301777,
},
["Construction - Gears Visual - Reclamation Rig"] = {
301782,
},
["Invocar guerrero humano"] = {
301783,
},
["Ha aportado para la plataforma de reclamación"] = {
301784,
},
["AOE Kill Credit: Reclamation Rig"] = {
301785,
},
["Ping Alliance to Capture Horde (DNT)"] = {
301787,
},
["Holographic Visual"] = {
301789,
301806,
},
["Arcanocristal lítico"] = {
301791,
301859,
},
["[DNT] Check for Toy"] = {
301792,
},
["Arcanocristal lítico - Activar"] = {
301793,
301896,
305207,
},
["Arcanocristal lítico - Desactivar"] = {
301794,
301897,
},
["Invocar luchador"] = {
301796,
},
["Invocar guerrero elfo de la noche"] = {
301797,
},
["Quest Boss Hunter Killer - Add Players to Threat List"] = {
301811,
301812,
301813,
},
["Summon Cosmetic"] = {
301814,
},
["Eructo de lodo"] = {
301816,
302196,
320138,
320159,
320161,
320163,
320367,
320368,
320369,
320373,
320375,
332723,
332725,
332735,
332747,
343667,
343668,
343669,
343670,
343671,
},
["Danza con el Vacío"] = {
301819,
301821,
301835,
301837,
301838,
301839,
301840,
301842,
301847,
301933,
},
["Aportar: Valor de recursos (60%)"] = {
301824,
},
["Toque de Silivaz"] = {
301825,
301828,
},
["Repetir ¡A ellos!"] = {
301827,
},
["Toque de Pashmar"] = {
301829,
301830,
},
["Harto"] = {
301831,
},
["Celo fanático"] = {
301832,
314383,
},
["Temblores venenosos"] = {
301834,
305290,
},
["Erupción potenciada"] = {
301836,
301849,
301851,
301862,
},
["Pistonazo"] = {
301844,
451128,
456611,
},
["Invocar a Norbit"] = {
301845,
301848,
302310,
},
["Mente perdida - Eliminar interacción"] = {
301846,
},
["Summoned Nuke Bot - Abandon Vehicle"] = {
301852,
},
["Salto de robot pirata"] = {
301860,
},
["Reunión de ejército"] = {
301863,
},
["Carrera acuática"] = {
301865,
},
["Megaporrazo"] = {
301866,
},
["Buscar jugador"] = {
301868,
},
["Fonógrafo: Gnomeregan"] = {
301873,
},
["Elección musical: Sin música"] = {
301874,
},
["Elección musical: Gnomeregan"] = {
301878,
},
["Repulsión de AdE"] = {
301880,
316883,
},
["Aguas profundas potenciadas"] = {
301883,
301885,
},
["Descarga terrestre potenciada"] = {
301889,
301890,
},
["Pintabot naranja"] = {
301892,
},
["Pintabot azul"] = {
301893,
},
["Pintabot verde"] = {
301894,
},
["Estado de proyección"] = {
301904,
302327,
},
["Teleport to Capper Boss"] = {
301905,
},
["[DNT] Loot Cooldown"] = {
301906,
},
["Fuego cosmético (estructura)"] = {
301908,
},
["Provocación de Azshara 03"] = {
301909,
},
["Provocación de Azshara 04"] = {
301910,
},
["Ya completada"] = {
301926,
},
["Acepta \"El laboratorio de Mardivas\""] = {
301927,
},
["Invocar a Okani"] = {
301934,
302607,
},
["Listo para el brindis"] = {
301939,
},
["Vínculo de Manapuf: Stratholme"] = {
301941,
},
["Ya bloqueada"] = {
301942,
},
["[DNT] Honey Smash"] = {
301943,
},
["Brindis por la resistencia"] = {
301945,
},
["Tormenta de fuego crepuscular"] = {
301950,
301954,
301961,
302055,
302090,
302099,
302105,
},
["Cosmetic - BarPatronStand and Drink Breakable (Gnome Mug)"] = {
301953,
},
["[DNT] Credit - Eastern Marker Examined"] = {
301955,
},
["[DNT] Credit - Western Marker Examined"] = {
301956,
},
["[DNT] Credit - Southern Marker Examined"] = {
301957,
},
["[DNT] Credit - Accord Formed"] = {
301958,
},
["Reproducir una escena de Azshara"] = {
301959,
},
["Cosmetic - SitChairLow and Drink Breakable (Gnome Mug)"] = {
301960,
},
["[DNT] Conversation - Amathet RP"] = {
301962,
},
["[DNT] Conversation - Aqir RP"] = {
301964,
},
["[DNT] Conversation - N'Zoth RP"] = {
301965,
},
["[DNT] Conversation - Accord RP"] = {
301966,
},
["[DNT] Credit - Threat Complete"] = {
301970,
},
["[DNT] Launch Amathet Threat"] = {
301971,
},
["Prolongador de invocaciones"] = {
301974,
301976,
302619,
302640,
},
["Invocar a Oculeth"] = {
301978,
301983,
},
["Teletransporte a la Cámara del Corazón"] = {
301979,
315926,
},
["Abandonar misión - \"Ellos tomaron una decisión\""] = {
301980,
},
["Poción de claridad mental"] = {
301981,
},
["Vejiga llena de agua"] = {
301984,
301987,
301988,
302635,
},
["Eructador truculento"] = {
301985,
},
["Repulsión de charco de Grasiento"] = {
301989,
},
["Ziggy"] = {
301992,
},
["Maligno de cripta"] = {
301996,
},
["Rellenar"] = {
301997,
301998,
302000,
339799,
},
["Limpieza de Maretista"] = {
302002,
},
["Aullador"] = {
302003,
},
["Cuero dragado"] = {
302007,
302010,
302011,
},
["Técnica de desuello: Cuero dragado (rango 1)"] = {
302008,
},
["Técnica de desuello: Cuero dragado (rango 2)"] = {
302012,
},
["Técnica de desuello: Cuero dragado (rango 3)"] = {
302013,
},
["Petrascamas"] = {
302014,
302015,
302016,
},
["Intento de reconstrucción"] = {
302017,
302018,
},
["Desmantelado"] = {
302019,
313781,
},
["Habla con Janius"] = {
302020,
},
["BUM-TÁSTICO 3000"] = {
302021,
},
["Cohete de Norbit"] = {
302022,
302147,
},
["Neri junto al naufragio"] = {
302024,
},
["Abrumado por los susurros"] = {
302026,
},
["Favor de la reina"] = {
302029,
},
["Desagrado de la reina"] = {
302030,
304757,
304758,
304759,
304760,
304761,
304762,
304763,
304764,
304766,
304768,
304770,
304771,
},
["Escupitajo de monedas"] = {
302038,
302039,
},
["En soledad -Corregir"] = {
302041,
},
["Formar filas: correcto"] = {
302042,
},
["Sentencia suspendida correcta"] = {
302043,
},
["Obedezcan o sufran correcto"] = {
302044,
},
["Repetir presentación - Corregir"] = {
302045,
},
["Ecodivisión"] = {
302046,
302051,
302085,
},
["Disgusto de la reina"] = {
302047,
},
["Escupitajo sombrasangre"] = {
302048,
},
["[DNT] Ping - \"To Ramkahen\" Started"] = {
302050,
},
["Comprobación de logro de La corte de la reina"] = {
302054,
},
["Reproducir RTC: Magni, Wrathion"] = {
302057,
302058,
},
["Recompensa de Combatiente infame"] = {
302061,
302062,
302063,
302064,
302065,
},
["Recompensa de Contendiente infame"] = {
302066,
302067,
302068,
302069,
302070,
},
["Recompensa de Duelista infame"] = {
302071,
302072,
302073,
302074,
302075,
},
["Recompensa de Rival infame"] = {
302076,
302077,
302078,
302079,
302080,
},
["Recompensa de Élite infame"] = {
302081,
},
["Canalizar línea Ley"] = {
302084,
302091,
302095,
},
["Ping: Run to Oglethorpe"] = {
302086,
},
["Ping: Explode"] = {
302092,
},
["Ping: Guardian"] = {
302093,
},
["Ping: Battle Pet"] = {
302094,
},
["Wandering Phantasm Cosmetic"] = {
302097,
},
["Paladin Spawn Cosmetic"] = {
302101,
},
["Bayalgas de Neri"] = {
302108,
},
["[DNT] Teleport"] = {
302109,
302113,
302114,
302899,
304807,
311095,
311598,
314190,
314632,
314645,
314670,
318317,
319583,
319614,
320150,
321238,
321474,
326225,
329983,
335331,
339548,
339762,
342209,
347261,
347271,
351476,
352497,
353526,
353607,
353608,
353610,
353662,
358839,
359404,
359405,
359406,
360057,
360276,
360306,
360307,
365582,
366210,
372609,
376189,
376277,
385463,
404622,
406972,
406997,
422412,
425834,
430100,
430107,
430136,
430515,
431746,
433558,
433976,
438352,
441512,
457309,
466098,
466122,
466129,
466134,
466140,
466161,
467226,
468218,
469739,
469741,
469885,
469887,
470798,
470860,
471189,
472066,
473787,
1225740,
1225811,
1226497,
1227094,
1227433,
1227795,
1227911,
1238221,
1239272,
1239408,
1239464,
1239466,
1239467,
1239468,
1239469,
1239470,
1239471,
1239472,
1239529,
1239858,
1239943,
1239945,
1239946,
1239951,
1239959,
1240057,
1240372,
1240861,
1240866,
1243957,
1246474,
1247373,
1250422,
1257710,
1258119,
1259271,
1260727,
1262039,
1265365,
1265368,
1265791,
1266224,
1269327,
1270578,
1270725,
1271531,
1271532,
1271533,
1272461,
1272466,
1273130,
1273149,
1278024,
1278031,
1278032,
1279625,
1281347,
1285817,
1286096,
1286153,
1286179,
1286261,
1286410,
1286419,
1286547,
1286588,
1286999,
1287054,
1287303,
1287345,
1289907,
1293600,
1294893,
1294907,
1294918,
1295255,
1318852,
1319068,
1319275,
},
["Debajo de la Unidad de opresión aérea HK-8"] = {
302111,
},
["Colmillos del Vacío"] = {
302112,
},
["Music Choice: TBD"] = {
302115,
302116,
302118,
302120,
302122,
},
["Arremetida de Viejo gran colmillo"] = {
302117,
302121,
302124,
302126,
},
["Elección musical: Lista completa"] = {
302123,
},
["Vinilo: Gnomeregan por siempre"] = {
302127,
},
["Blackmane Cosmetic State"] = {
302129,
},
["Cosmético - Cabeza de calamar Marvilis"] = {
302130,
},
["Estado de trampa cerrada"] = {
302132,
},
["Vinilo: Tormenta mental de Mimiron"] = {
302133,
},
["Vinilo: Batalla de Gnomeregan"] = {
302134,
},
["Vinilo: Profundidades de Ulduar"] = {
302136,
},
["Vinilo: Triunfo de Gnomeregan"] = {
302137,
},
["Estado de trampa abierta"] = {
302138,
302142,
302151,
302152,
},
["Alavacío incorrupto"] = {
302143,
},
["Blackmane Supercharged Cosmetic State"] = {
302149,
},
["Mapa del tesoro perdido de Zem'lan"] = {
302150,
302933,
},
["Arrastrado por la corriente"] = {
302155,
302156,
},
["¡Locura de caracoles!"] = {
302163,
302168,
302174,
},
["Vaina de esclavos de Neri"] = {
302164,
},
["Arcanoengendro desatado"] = {
302171,
302176,
302177,
},
["[DNT] Halls of Origination Image"] = {
302172,
},
["Baba extraña"] = {
302179,
302180,
302215,
},
["[DNT] Mogu'shan Vaults Image"] = {
302184,
},
["Para volar"] = {
302186,
},
["Compendio altonato de mareas arremolinadas"] = {
302187,
},
["Compendio altonato del baluarte místico"] = {
302190,
},
["Caos próximo"] = {
302191,
302193,
302203,
302207,
},
["Insertando menudillos"] = {
302194,
},
["Cosmetic - Dance Aura"] = {
302212,
},
["Caparazón energizado"] = {
302213,
},
["Daphne Funky: Reproducir música"] = {
302214,
},
["Paseo en OOX-Bombardero/MG"] = {
302217,
},
["OOX-Bomber/MG - Player (Reverse Cast)"] = {
302218,
},
["Invocar IU de hechizos de Norbit"] = {
302220,
},
["Supercrecimiento"] = {
302222,
328015,
328016,
},
["Raíces succionadoras"] = {
302224,
302226,
302251,
339936,
339937,
339938,
},
["Invocar a la Primera Arcanista Thalyssra"] = {
302228,
},
["Retirar a Thalyssra"] = {
302229,
},
["PTR ONLY Template Character War Campaign fixup [DNT]"] = {
302231,
},
["Cancelar: Haz de cuerda"] = {
302233,
},
["Explosión mucosa"] = {
302237,
302240,
302244,
302248,
302249,
},
["Investigar los rumores"] = {
302238,
302239,
},
["Buscar una llave"] = {
302245,
302246,
},
["Rastrear la veta del mundo"] = {
302247,
},
["Solesa Naksu [DNT] Name"] = {
302257,
},
["Blindaje de mecaciclo recuperado"] = {
302258,
},
["Sirvientes caídos: Elemental del olvido"] = {
302259,
},
["Conocimiento del explorador de visiones"] = {
302260,
},
["Conocimiento del explorador de visiones: +10% de recuerdos purificados"] = {
302261,
},
["Bolsillo de Neri"] = {
302264,
},
["Bolsillo de Poen"] = {
302265,
},
["Cólera arcana"] = {
302270,
},
["Corazón de campeón"] = {
302273,
},
["Electrocución fulminante"] = {
302274,
},
["Imagen inestable"] = {
302280,
},
["Descarga dividida"] = {
302282,
},
["Furia de la reina"] = {
302284,
440188,
},
["Rompespinas"] = {
302288,
},
["Drenaje mental"] = {
302289,
302294,
302304,
},
["Conversación con Usha Ojo de Gubia"] = {
302290,
},
["Unidad de reparación nanobot"] = {
302291,
},
["Norbit: Advertencia de abandono de la zona"] = {
302292,
},
["Garra cortante"] = {
302295,
388745,
},
["Conversación de Grumbol Martillo Siniestro"] = {
302296,
},
["Cosmetic - SitGround and Drink Breakable (Gnome Mug)"] = {
302298,
},
["Tromba crepuscular"] = {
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
["Finalizador del 20% - Salir de Norbit"] = {
302306,
},
["Dispositivo de guía remoto"] = {
302307,
302308,
302311,
302312,
},
["Crédito de muerte: Reunión con Kalecgos"] = {
302313,
},
["Recibir equipo de guerrero"] = {
302316,
},
["[UNUSED]Controlling"] = {
302320,
},
["[UNUSED]Enter Mine-Bot Vehicle [DNT]"] = {
302321,
},
["[UNUSED]Remove Mine"] = {
302328,
},
["The Restless Cabal [DNT]"] = {
302334,
},
["Fragmento crepuscular"] = {
302336,
},
["Moving Mine-Bot 5000 Knockback Effect [DNT]"] = {
302345,
},
["Caja de cambios mejoradora de perfección"] = {
302348,
},
["Caparazón de las profundidades"] = {
302350,
302568,
},
["[UNUSED]Tampering Deterrent Field"] = {
302351,
302355,
},
["Pedal to the Metal VO Dummy"] = {
302353,
},
["Prueba de VO de incendio"] = {
302354,
},
["Resistencia a la escarcha"] = {
302357,
390528,
},
["Cebovil de peces"] = {
302358,
},
["Acrobacias en el fondo marino"] = {
302359,
},
["Navegación interoceánica"] = {
302360,
},
["Garfatormenta de alabastro"] = {
302361,
},
["Alatrueno de alabastro"] = {
302362,
},
["Espiral crepuscular"] = {
302364,
302368,
},
["Fauces del Vórtice"] = {
302365,
302366,
},
["Verificador raro"] = {
302370,
},
["Ánima de vida concentrada"] = {
302372,
308598,
343803,
343804,
343805,
343806,
343807,
343808,
343809,
343810,
343811,
343812,
343813,
343814,
343815,
343816,
},
["Purgado por la locura"] = {
302373,
},
["Carta robada"] = {
302376,
},
["Suministros de comerciante"] = {
302380,
},
["Instintos elementales"] = {
302381,
},
["Daño a aberraciones"] = {
302382,
},
["Corredor del fondo del mar"] = {
302383,
},
["Resucitar salud"] = {
302385,
305670,
},
["Mini Azeroth: Izira Juratuercas"] = {
302389,
302506,
303052,
},
["Mini Azeroth básico"] = {
302391,
},
["Mini Azeroth - Buscar pelea"] = {
302392,
},
["Mini Azeroth - A pelear"] = {
302393,
},
["Cosmetic - ChannelCastOmni Breakable (Priest - Void)"] = {
302397,
},
["Cosmetic - ChannelCastOmni Breakable (Druid - Nature)"] = {
302400,
},
["Explosión de Mini Azeroth"] = {
302401,
303143,
},
["Cosmetic - Using Wrench Breakable"] = {
302403,
},
["Mini Azeroth: Bondo Bloquezote"] = {
302404,
302511,
303058,
},
["Mini Azeroth: Tuercabot"] = {
302405,
303144,
303145,
},
["Visión sin ojos"] = {
302406,
},
["Mini Azeroth: Roadtrogg"] = {
302407,
302551,
303035,
},
["Base de Mini Azeroth: Mecalópolis"] = {
302408,
302445,
},
["Traje de Roadtrogg (mini)"] = {
302409,
},
["Imagen arcana"] = {
302410,
401648,
1228033,
1228034,
1297745,
},
["Imagen del Vacío"] = {
302411,
},
["Imagen acuosa"] = {
302412,
},
["Controlador de energía"] = {
302413,
312019,
312498,
381759,
382827,
385423,
390784,
391094,
401897,
439749,
443357,
464555,
},
["Base de uso de Mini Azeroth"] = {
302414,
},
["Teletransporte: El Palacio Eterno"] = {
302415,
},
["Mini Azeroth: Sobrechispa"] = {
302416,
302557,
303054,
},
["Decreto de la reina: Imparable"] = {
302417,
302418,
},
["Decreto de la reina: Ocultar"] = {
302420,
302421,
},
["Mini Azeroth: Gazlowe"] = {
302422,
302518,
303053,
},
["Mini Azeroth: HK-8"] = {
302423,
302559,
303057,
},
["Mini Azeroth: Rey Mecalo"] = {
302424,
302572,
303055,
},
["Mini Azeroth: Erazmin"] = {
302425,
302519,
303056,
},
["Mini Azeroth: Cork Stuttguard"] = {
302426,
302574,
303060,
},
["Cañón de asesino cazador (mini)"] = {
302427,
},
["Puede sanar a Ebacuerno"] = {
302430,
},
["Nivel de poder"] = {
302432,
302433,
302434,
302435,
302436,
302437,
302438,
302439,
302440,
302441,
302442,
302443,
302573,
},
["Mini Azeroth: Astroengranaje"] = {
302444,
302582,
303062,
},
["Fragmento de escarcha corrupta"] = {
302454,
},
["Fragmento de llama corrupta"] = {
302456,
},
["[DNT] Summon Eye Spy Whisper"] = {
302458,
},
["Piernas de nadador"] = {
302459,
},
["[DNT] Pheromone Trail"] = {
302462,
},
["Mini Azeroth - Muerte instantánea"] = {
302464,
},
["Navegación intraoceánica"] = {
302467,
},
["Laceración fantasma"] = {
302474,
},
["Mordedura fantasmal"] = {
302475,
},
["Escáner cuasi-facético"] = {
302476,
302485,
305256,
},
["Invocar civil"] = {
302479,
},
["Descompuesto"] = {
302480,
311050,
311247,
375048,
443900,
455177,
455182,
466863,
467343,
1214694,
},
["Kill Credit: Scrying Stone used"] = {
302481,
},
["Activate Ward - CustomSpell01"] = {
302482,
},
["Activate Ward - CustomSpell02"] = {
302484,
},
["Invocar mano"] = {
302486,
},
["Descanso arcano"] = {
302490,
},
["Engendración de Thalyssra"] = {
302492,
},
["Expulsión del Vacío"] = {
302494,
423324,
423327,
442162,
442163,
442164,
1233819,
1233822,
1233826,
1255368,
1264531,
1264532,
1264569,
1268670,
1281383,
1282587,
1282625,
1283236,
1287354,
},
["Daphne Funky: Auriculares de DJ"] = {
302495,
},
["Relicario acuoso"] = {
302496,
304540,
304541,
304542,
304543,
304544,
304545,
304609,
304615,
304616,
304651,
304652,
304653,
304654,
304655,
304656,
304657,
304658,
304659,
},
["Sangre aglomerada de los aniquilados"] = {
302498,
},
["Furor de campo de batalla floreciente"] = {
302499,
},
["Renovar Pozo de Luz"] = {
302500,
},
["Segunda oportunidad de Mini Azeroth"] = {
302501,
},
["Ambientalista bentónico"] = {
302502,
},
["Mini Azeroth: Naeno Megaaplaste"] = {
302505,
302576,
303059,
},
["Última picadura"] = {
302507,
305996,
441485,
441489,
443487,
443491,
450697,
450700,
},
["Trogg Defeated Conversation"] = {
302510,
},
["Orbe oscuro"] = {
302512,
302517,
302521,
302524,
302592,
302594,
426825,
426826,
426860,
426865,
426873,
450854,
450855,
450856,
450858,
450859,
450860,
},
["Gunker Defeated Conversation"] = {
302514,
},
["Cuerpo expuesto"] = {
302515,
},
["Junker Gang Defeated Conversation"] = {
302516,
},
["HK enroute to the Heaps Conversation"] = {
302520,
},
["HK en camino a Vertedero de Bondo"] = {
302526,
},
["HK en camino a Guarida Huesuda"] = {
302527,
},
["Soltar lata dragada"] = {
302528,
},
["Pesadez"] = {
302529,
304547,
304586,
},
["HK en camino a Depósito Chatarrawatt"] = {
302532,
},
["Lata dragada"] = {
302533,
},
["Animar fango"] = {
302535,
302649,
312787,
},
["Engendro de moco"] = {
302536,
},
["Mareas enfurecidas"] = {
302538,
302539,
302542,
},
["Barrera resplandeciente"] = {
302543,
},
["El jugador entra a Vertedero de Bondo"] = {
302544,
},
["Javelin of Suramar (DNT)"] = {
302545,
302548,
},
["Fondo marino rajado"] = {
302546,
},
["Introducción de zona JR"] = {
302549,
},
["Inundación creciente"] = {
302550,
302579,
302580,
306146,
},
["Polvo sedante"] = {
302552,
},
["El jugador entra a Guarida Huesuda"] = {
302553,
},
["Rey trogg grita a los jugadores"] = {
302554,
},
["Advertencia de HK"] = {
302556,
},
["Fae Boss 01 - Visibility and Conversation"] = {
302566,
},
["Play Scene - Seeing the Army"] = {
302567,
},
["Naga Channel"] = {
302569,
472459,
},
["Animando"] = {
302570,
302650,
312785,
},
["Bandera de Mini Azeroth:Junkbrat"] = {
302575,
},
["Muda de espinas"] = {
302578,
},
["El jugador entra a El Basural"] = {
302581,
},
["Mini Azeroth: Explositrón"] = {
302584,
302586,
303061,
},
["[DNT] Teleport - Mogu'shan Palace"] = {
302590,
},
["Asalto del Vacío"] = {
302593,
303963,
304635,
313897,
316088,
316383,
1234020,
1269079,
1269081,
},
["Entereza del frente de batalla"] = {
302599,
},
["Burnout VO Dummy"] = {
302600,
},
["Mano de Neptulon"] = {
302602,
},
["Play Scene - Meeting Azshara"] = {
302609,
},
["test knockback"] = {
302613,
},
["Bayalgas de Neri cortas"] = {
302615,
},
["Flecha de Mini Azeroth"] = {
302616,
},
["Shared Aura"] = {
302625,
302627,
302628,
302629,
302630,
302631,
302632,
},
["Neri Flavor 01"] = {
302626,
},
["Neri Flavor 08"] = {
302634,
},
["Centáuride naga teniente presente"] = {
302638,
},
["Poen Pocket Trigger"] = {
302641,
},
["Dádiva de las mareas"] = {
302642,
},
["Base de Mini Azeroth: Nazjatar"] = {
302643,
302644,
},
["Corrupción kypari"] = {
302647,
302741,
},
["Mini Azeroth: Lady Silazsi"] = {
302652,
},
["Mini Azeroth: X- Turg"] = {
302653,
},
["Finished Ralia's Ritual Aura (DNT)"] = {
302654,
},
["Mini Azeroth: X- Ulmath"] = {
302655,
},
["Cosmetic Unlock"] = {
302658,
},
["Neri POI Gate"] = {
302660,
},
["Neri cantaespín"] = {
302661,
},
["Vim POI Gate"] = {
302663,
},
["Vim POI Tidestone"] = {
302665,
},
["Vaso de algas de Neri, lleno"] = {
302666,
},
["Vaso de algas de Neri, corto"] = {
302667,
},
["Empujando"] = {
302668,
302676,
345848,
362165,
},
["Retorcer la realidad"] = {
302669,
302670,
},
["Boca de dragón de Neri"] = {
302672,
},
["[DNT] Statue Visual"] = {
302673,
306901,
},
["Hydraxis"] = {
302675,
},
["Vim POI Zin-Azshari"] = {
302678,
},
["Neri POI Zin-Azshari"] = {
302679,
},
["Summon Wind (DNT)"] = {
302683,
},
["Neri - Romper huevos"] = {
302684,
},
["Anti-Gravity Pack[DNT]"] = {
302685,
},
["Esperar"] = {
302686,
330845,
333028,
1290160,
},
["Poen POI Nar'anan"] = {
302688,
},
["Negociación del Vacío"] = {
302696,
302702,
302960,
303104,
},
["[DNT] Puzzle Solved"] = {
302705,
},
["Neri Flavor 02"] = {
302715,
},
["Neri Flavor 03"] = {
302716,
},
["Neri Flavor 04"] = {
302717,
},
["Neri Flavor 05"] = {
302719,
},
["Neri Flavor 06"] = {
302720,
},
["Aura del sol"] = {
302721,
317445,
},
["Trofeo de la Panzada cervecera de la Fiesta de la Cerveza"] = {
302723,
302750,
362988,
},
["[DNT] Summon Collision"] = {
302725,
},
["Regreso a Hydraxis"] = {
302726,
},
["Neri Flavor 07"] = {
302727,
},
["Neri Flavor 09"] = {
302728,
},
["Neri Flavor 10"] = {
302729,
},
["Campeón de la Panzada cervecera"] = {
302730,
},
["Poen Flavor 01"] = {
302737,
},
["Poen Flavor 02"] = {
302738,
},
["Poen Flavor 03"] = {
302739,
},
["Poen Flavor 04"] = {
302740,
},
["Poen Flavor 05"] = {
302742,
},
["Poen Flavor 06"] = {
302743,
},
["Poen Flavor 07"] = {
302744,
},
["Poen Flavor 08"] = {
302745,
},
["Poen Flavor 09"] = {
302746,
},
["Poen Flavor 10"] = {
302747,
},
["Explosión de araña motomente"] = {
302748,
},
["Carne de anguila de Poen"] = {
302749,
},
["Caparazones de Poen"] = {
302751,
},
["Agua de Poen"] = {
302752,
},
["Collar de Poen"] = {
302753,
},
["Huevos de mantarraya de Poen"] = {
302754,
},
["Carne de mantarraya de Poen"] = {
302755,
},
["Aura - Ground/Swim Interrupt"] = {
302756,
313057,
},
["Pergaminos de Poen"] = {
302757,
},
["Gloria de la Panzada cervecera"] = {
302758,
302759,
304930,
},
["En resguardo"] = {
302761,
302762,
},
["Dentellada de Leviatán"] = {
302763,
302773,
},
["Anti-Gravity Backpack Ride [DNT]"] = {
302764,
},
["Anti-Gravity Backpack - Reverse Cast Ride [DNT]"] = {
302765,
},
["Llevando criaturas indefensas"] = {
302766,
302787,
},
["Cambio de duración de En soledad"] = {
302767,
},
["Mordedura cargada"] = {
302768,
302772,
447921,
},
["Tempestad arcana"] = {
302769,
302774,
304471,
},
["Desafiando la gravedad"] = {
302771,
},
["Algas luminosas"] = {
302775,
302776,
},
["[UNUSED]Remove Mine Success Visual [DNT]"] = {
302777,
},
["Onda expansiva potenciada"] = {
302779,
},
["Formen filas - Cambio de duración"] = {
302781,
},
["Cambio de duración de sentencia suspendida"] = {
302782,
},
["Obedezcan o sufran - Cambiar duración"] = {
302783,
},
["Repetir presentación, cambiar duración"] = {
302784,
},
["[DNT] Long Walk"] = {
302786,
302788,
302789,
},
["Escupitajo conductor"] = {
302792,
302798,
},
["Mantarraya sondeadora espectral presta"] = {
302794,
},
["Magnetón espectral presto"] = {
302795,
},
["Grifo acorazado espectral presto"] = {
302796,
},
["Pterrordáctilo espectral presto"] = {
302797,
},
["Gossip Cooldown [DNT]"] = {
302801,
},
["[DNT] Bee On Wall"] = {
302802,
},
["Soltar criatura indefensa"] = {
302803,
},
["[DNT] Bee On Wall 02"] = {
302804,
},
["[DNT] Bee On Wall 03"] = {
302805,
},
["Hozen de evento derrotado"] = {
302806,
},
["Esquirlas de azerita"] = {
302816,
302819,
},
["8.2 Junkyard Dungeon - Sludge Boss - Achievement Critter - 01 Cosmetics"] = {
302817,
},
["Vim decoración 01"] = {
302821,
},
["Vim decoración 02"] = {
302822,
},
["Vim decoración 03"] = {
302823,
},
["Vim decoración 04"] = {
302824,
},
["Vim decoración 05"] = {
302825,
},
["Vim decoración 06"] = {
302826,
},
["Vim decoración 07"] = {
302827,
},
["Vim decoración 08"] = {
302828,
},
["Vim decoración 09"] = {
302829,
},
["Vim decoración 10"] = {
302830,
},
["Golpe de misión de Vim"] = {
302831,
},
["Misión de disturbios de Vim"] = {
302832,
},
["Misión de hidra de Vim"] = {
302833,
},
["Revelación de misión de Vim"] = {
302834,
},
["¡$gIntruso:Intrusa;!"] = {
302835,
},
["[DNT] Fade Out + Trigger Teleport"] = {
302838,
},
["[DNT] Fade Out"] = {
302839,
312216,
312220,
314007,
388775,
431768,
},
["Muchas picaduras dolorosas"] = {
302842,
},
["Esfera holográfica visual"] = {
302845,
},
["Generar amenaza"] = {
302846,
},
["Digestión bioeléctrica"] = {
302852,
302857,
302862,
304835,
},
["Taoshi está cerca"] = {
302854,
},
["Reina Azshara"] = {
302860,
304752,
304753,
304754,
304755,
304756,
},
["First Pedestal Ping (DNT)"] = {
302871,
},
["Second Pedestal Ping (DNT)"] = {
302872,
},
["Third Pedestal Ping (DNT)"] = {
302873,
},
["Fourth Pedestal Ping (DNT)"] = {
302874,
},
["Ralia Ping (DNT)"] = {
302875,
},
["Comprobación de finalización de encuentro"] = {
302876,
},
["Aura inicial"] = {
302877,
},
["Escudo inagotable"] = {
302878,
302879,
302898,
},
["Mordiburón"] = {
302880,
},
["Teletransporte: Piso J"] = {
302881,
},
["Técnica de desuello: petrascamas (rango 1)"] = {
302886,
},
["Técnica de desuello: petrascamas (rango 2)"] = {
302887,
},
["Técnica de desuello: petrascamas (rango 3)"] = {
302888,
},
["[DNT] Trigger Wall Spears"] = {
302889,
},
["Embudo de esencias"] = {
302890,
1255417,
},
["Mini Azeroth: Saffroneta"] = {
302891,
302894,
303063,
},
["Molesto"] = {
302895,
326761,
335738,
338796,
},
["Registro de energización"] = {
302897,
},
["[DNT] Summon Bee"] = {
302901,
1271106,
1271336,
1275660,
},
["[DNT] Trigger Fade + Execute Teleport Delay"] = {
302902,
},
["[DNT] Arrival Ping"] = {
302903,
},
["Flor seductora"] = {
302906,
},
["Runa vantus: Reina Azshara"] = {
302913,
302914,
},
["Desfasaje de realidad"] = {
302916,
302952,
302953,
302957,
302961,
302962,
302984,
302985,
},
["Invocar zoatroide"] = {
302918,
},
["Trampa de lanzas"] = {
302919,
303743,
303744,
1249670,
1253933,
1278795,
1293592,
1295880,
1295881,
},
["Lady Priscilla Aspafresno"] = {
302920,
},
["Succionar"] = {
302921,
324003,
326159,
},
["Exceso de azerita"] = {
302922,
},
["[DNT] Zoratroid Death"] = {
302925,
},
["Stand Alone Mythic Area Trigger"] = {
302934,
},
["Huevo en tu cara"] = {
302935,
},
["Form Ranks Mythic Area Trigger"] = {
302938,
},
["Pisotón remojador"] = {
302939,
},
["Repeat Performance Mythic Area Trigger"] = {
302941,
},
["Deferred Sentence Mythic Area Trigger"] = {
302942,
},
["Atrapar presa"] = {
302943,
398782,
},
["Obey or Suffer Mythic Area Trigger"] = {
302944,
},
["¡¿ABEJAS?!"] = {
302945,
},
["Venganza de los muertos"] = {
302946,
},
["Carga: Planos de recursos"] = {
302947,
},
["Embate conductor"] = {
302948,
},
["Hechizo de ejecución de decreto"] = {
302959,
},
["Llegada de Azshara"] = {
302974,
},
["Charged Cog Visual"] = {
302975,
},
["Ascensión de Aspafresno"] = {
302976,
},
["Potencia prodigiosa"] = {
302986,
302988,
302995,
303017,
303018,
},
["Regeneración inestable"] = {
302987,
},
["Endless Tincture of Renewed Combat (DNT)"] = {
302996,
},
["Siren's Alchemist Stone (DNT)"] = {
302997,
},
["Figura de acción de Saffroneta Flivvers"] = {
303000,
},
["Activación de efecto"] = {
303001,
},
["Pintura irradiada"] = {
303003,
},
["Brewfest - Alliance - Tapping Of The Keg - Event Starting - SOUND"] = {
303004,
},
["Corazón arcano"] = {
303006,
303209,
303210,
303211,
},
["Leal hasta el final"] = {
303007,
303250,
303365,
},
["Mareas ondulantes"] = {
303008,
303388,
303389,
303390,
303438,
},
["Brewfest - Alliance -InvasionEvent - EventStart - SOUND"] = {
303010,
},
["Acercar"] = {
303011,
320543,
370276,
},
["Brewfest - Alliance - InvasionEvent - EventEnd - SOUND"] = {
303013,
},
["Brewfest - Alliance - Tapping Of The Keg - CountDown Cheers - SOUND"] = {
303014,
},
["Brewfest - Alliance - Tapping Of The Keg - Final Cheer - SOUND"] = {
303015,
},
["Montura subacuática de Nazjatar"] = {
303016,
},
["[DNT] Teleport: Thundetotem"] = {
303019,
},
["Hondocoral florecido"] = {
303020,
},
["Rociabot 0D"] = {
303023,
},
["Declarar edicto"] = {
303028,
},
["Placeholder [DNT]"] = {
303029,
303030,
303031,
303032,
},
["Edictos de los Infieles"] = {
303036,
},
["Edict of the Myrmidon - Controller (DNT)"] = {
303040,
},
["Edicto del mirmidón"] = {
303041,
},
["Edict of the Sea Witch - Controller (DNT)"] = {
303042,
},
["Bajar la barrera protectora"] = {
303043,
305186,
},
["Edicto de la bruja del mar"] = {
303044,
},
["Volver a la protección"] = {
303047,
},
["Summon Cole (DNT)"] = {
303064,
},
["Summon Cole - Combat Training (DNT)"] = {
303065,
306397,
},
["Roped (DNT)"] = {
303067,
},
["Summon Rupert - Combat Training (DNT)"] = {
303068,
},
["Brewfest - Horde - Tapping Of The Keg - Event Starting - SOUND"] = {
303069,
},
["Brewfest - Horde - Tapping Of The Keg - Final Cheer - SOUND"] = {
303070,
},
["Brewfest - Horde - Tapping Of The Keg - CountDown Cheers - SOUND"] = {
303071,
},
["Brewfest - Horde - InvasionEvent - EventEnd - SOUND"] = {
303072,
},
["Brewfest - Horde -InvasionEvent - EventStart - SOUND"] = {
303073,
},
["Multiplier Dummy Aura (DNT)"] = {
303074,
},
["Orbe crepitante"] = {
303077,
303082,
303085,
},
["Crackling Orb Cosmetics"] = {
303079,
},
["Jump Behind (DNT)"] = {
303081,
303110,
312755,
312757,
},
["Cole Aura - Phase 1 (DNT)"] = {
303083,
},
["Aportar celdas de energía (1) - Plataforma de lanzamiento 1"] = {
303086,
},
["Aportar celdas de energía (1) - Plataforma de lanzamiento 2"] = {
303087,
},
["Aportar celdas de energía (1) - Plataforma de lanzamiento 3"] = {
303088,
},
["Aportar celdas de energía (1) - Plataforma de lanzamiento 4"] = {
303090,
},
["Aportar celdas de energía (1) - Plataforma de lanzamiento 5"] = {
303091,
},
["Aportar celdas de energía (1) - Plataforma de lanzamiento 6"] = {
303092,
},
["Aportar celdas de energía (1) - Plataforma de lanzamiento 7"] = {
303093,
},
["Salto estático"] = {
303095,
303096,
},
["Haz Scalar"] = {
303097,
},
["Azeroth Mini - Response Combat Ping"] = {
303098,
},
["jkwon speel t1a"] = {
303099,
},
["jktes2a jkwon"] = {
303100,
},
["jkwon test3aa"] = {
303101,
},
["jkwontest4aa"] = {
303102,
},
["ERROR"] = {
303103,
303105,
303178,
303181,
},
["jkwon test 5a"] = {
303106,
},
["Flecha de cancelación de Mini Azeroth"] = {
303107,
},
["Cole Aura - Phase 2 (DNT)"] = {
303108,
},
["Expandir piezas de repuesto"] = {
303112,
},
["Cole Aura - Phase 3 (DNT)"] = {
303116,
},
["Combat Training Complete (DNT)"] = {
303120,
317091,
},
["Rope Training Complete (DNT)"] = {
303122,
},
["Formen filas"] = {
303123,
303179,
303180,
303182,
303199,
303203,
303227,
303245,
303247,
408811,
408813,
408838,
},
["Corriente purificadora"] = {
303125,
},
["Paquete de energía"] = {
303128,
},
["Reproducir escena - Barco y cascada"] = {
303129,
},
["Mini Azeroth - Batalla - Derrota"] = {
303130,
},
["Mini Azeroth - Batalla - Tu turno"] = {
303131,
},
["Pez globo en explosión"] = {
303133,
305313,
305314,
305315,
305331,
355423,
},
["Cazador de pesadillas"] = {
303134,
305180,
},
["Mini Azeroth - Batalla - Fin de pelea"] = {
303136,
},
["Resource Proc Spell (DNT)"] = {
303137,
},
["Play Scene Meet Other Faction (Alliance)"] = {
303138,
},
["Azeroth Mini - Battle You - AOE SPECIAL Attack"] = {
303139,
},
["Azeroth Mini - Battle You - BEGIN - SPECIAL Attack"] = {
303140,
},
["Supresión aérea"] = {
303151,
},
["Especial de Gazlowe"] = {
303153,
},
["Mini Azeroth - Transformación de ardilla"] = {
303154,
},
["Mecaoriginador"] = {
303155,
},
["Corte profundo"] = {
303158,
398780,
},
["Mini Azeroth - Especial de Sobrechispa"] = {
303159,
},
["Escudo coralino"] = {
303160,
},
["Mini Azeroth: Pascal-R3Y"] = {
303163,
303169,
303170,
},
["Mini Azeroth - Ardilla"] = {
303164,
},
["Azote mareal"] = {
303167,
398796,
},
["Mini Azeroth: Bestiabot"] = {
303171,
303172,
303173,
},
["Mini Azeroth - Limpieza"] = {
303174,
},
["Vínculo de electrochoque"] = {
303184,
303186,
304856,
},
["En formación"] = {
303188,
325073,
325443,
348392,
},
["Bujía"] = {
303194,
},
["Ira abisal"] = {
303197,
303198,
455307,
},
["Widget Aura"] = {
303208,
},
["Omnipotencia"] = {
303212,
},
["¡HAZ LO TUYO!"] = {
303213,
},
["Ping Rupert (DNT)"] = {
303216,
},
["Esclavitud espiritual"] = {
303217,
303219,
},
["Orden de la reina"] = {
303225,
303244,
399071,
399073,
},
["Fijarse en Taoshi"] = {
303229,
},
["Encantamiento esperanzador"] = {
303230,
},
["Random Talk Trigger"] = {
303231,
},
["Eliminar acciones errantes"] = {
303235,
},
["Campo antiintrusos"] = {
303252,
303259,
303264,
},
["Furia del Señor de las Mareas"] = {
303260,
399069,
},
["Flag Flight Point - Alliance"] = {
303261,
},
["Portal fantástico"] = {
303262,
303270,
303273,
},
["Invocar: Warg de la muerte"] = {
303263,
},
["Reino de la Fantasía"] = {
303266,
},
["Flag Flight Point - Horde"] = {
303271,
},
["Visión de muerte"] = {
303277,
303431,
303455,
},
["Purga de fuego"] = {
303281,
},
["Teletransporte a centro de área"] = {
303291,
},
["Flecha remojada en veneno"] = {
303296,
},
["Presa del cazador"] = {
303298,
},
["Furia del océano"] = {
303302,
303303,
303304,
303305,
},
["Esfera de influencia"] = {
303306,
},
["Cancelar Campo antiintrusos"] = {
303307,
},
["Corte de pelo"] = {
303309,
303323,
303435,
},
["Saliendo del área de la misión"] = {
303313,
},
["Saliendo del área de la misión, muerte instantánea"] = {
303314,
},
["Pintar al mecanogato"] = {
303315,
},
["Resonancia entorpecedora"] = {
303316,
303318,
},
["Otorgar recuerdos"] = {
303317,
304950,
304994,
304995,
307687,
},
["Explosión bioeléctrica"] = {
303319,
},
["Llevando pergaminos"] = {
303321,
},
["Vaina ceremonial ankoana"] = {
303325,
},
["¡Plop!"] = {
303327,
449859,
449860,
449862,
471711,
1258150,
1258154,
1266340,
1298878,
},
["Establecer cantidad de moneda"] = {
303329,
303331,
303336,
303337,
303340,
303341,
303354,
303394,
303395,
},
["Colmena"] = {
303330,
},
["Cables cruzados"] = {
303333,
},
["Flor marina vibrante"] = {
303334,
},
["8.2 Nazjatar - Week 1 - Horde - Eel Raid Boss - Spawn SOUND [DNT]"] = {
303335,
},
["[DNT] N'Zoth Whispers"] = {
303338,
303434,
304833,
},
["Espinas paralizantes"] = {
303350,
305191,
},
["Andanada de azerita"] = {
303351,
},
["Fez"] = {
303352,
},
["Carga bioelétrica"] = {
303353,
303580,
303583,
303621,
},
["Tesoro de los mares"] = {
303355,
},
["Frenesí delirante"] = {
303356,
303584,
},
["Mejora de silbato del maestro de vuelo: Nazjatar"] = {
303357,
},
["Saeta venenosa"] = {
303358,
303558,
},
["[DNT] Aviana Wind  Missile"] = {
303359,
},
["[DNT] Aviana Wind Missile"] = {
303360,
},
["Lanza temblorosa"] = {
303361,
303560,
371853,
371855,
371856,
371857,
371862,
376306,
},
["Experiencia de guardianes desencadenados"] = {
303362,
},
["Disparo de espinas"] = {
303364,
1266090,
},
["Salpicadura electrificada"] = {
303368,
303374,
303379,
303443,
303444,
303446,
},
["Visión aguda"] = {
303372,
323554,
353321,
353322,
353323,
353376,
353377,
353399,
353482,
353483,
353484,
353485,
353486,
353488,
353497,
353522,
353524,
353533,
353537,
353538,
355075,
355078,
355083,
355084,
355086,
355088,
355091,
355092,
355093,
362738,
},
["Salva de saetas tóxicas"] = {
303373,
},
["Carga liberada"] = {
303376,
303385,
303387,
},
["Llamar guardián colmilludo"] = {
303377,
},
["Bomba venenosa"] = {
303382,
303384,
},
["Teletransporte al campamento de la Confluencia Mareal"] = {
303383,
},
["8.2 Nazjatar - Week 1 - Horde - Eel Raid Boss - Despawn SOUND [DNT]"] = {
303393,
304863,
},
["Amenaza: Uldum"] = {
303402,
},
["Invocar Elemental de escarcha"] = {
303405,
},
["Activate Power Meter - Stand"] = {
303407,
},
["Llevando azerita sin procesar"] = {
303408,
303423,
},
["Activate Power Meter - Hold"] = {
303410,
},
["Activate Power Meter - Decay"] = {
303411,
},
["Activate Power Meter - CustomSpell01"] = {
303413,
},
["Activate Power Meter - CustomSpell02"] = {
303414,
},
["Activate Power Meter - CustomSpell03"] = {
303415,
},
["Activate Power Meter - Open"] = {
303416,
},
["Activate Power Meter - Opened"] = {
303417,
},
["Activate Power Meter - Close"] = {
303418,
},
["Activate Power Meter - Closed"] = {
303419,
},
["Activate Power Meter - Birth"] = {
303420,
},
["Bret Test Item Create"] = {
303425,
},
["Experiencia de guardianes ankoanos"] = {
303426,
},
["Arrojar azerita sin procesar"] = {
303427,
},
["Ritual Complete - Burst (DNT)"] = {
303429,
},
["Campo EM"] = {
303430,
303433,
303436,
},
["Minabot 5000"] = {
303442,
},
["Invitado de la reina"] = {
303445,
},
["Make NPCs Neutral to Alliance ForceReact [DNT]"] = {
303452,
},
["Maquinaciones titánicas"] = {
303457,
},
["Máscara ignota del temerario"] = {
303459,
313414,
313436,
314714,
},
["[DNT] Shared Health"] = {
303461,
303462,
1232682,
1232683,
1232687,
1282451,
1282452,
},
["Equipar armas de azerita"] = {
303464,
},
["Sabiduría del vuelo"] = {
303466,
},
["Wekemara World Boss - Player Tester"] = {
303477,
303479,
},
["Subyugar bruto"] = {
303478,
303481,
},
["Relámpago guiado"] = {
303482,
303484,
303485,
303495,
},
["Sangre de N'Zoth"] = {
303483,
307559,
},
["Water Lightning Visual"] = {
303486,
},
["Ráfaga de electrochoque"] = {
303488,
303491,
303498,
},
["Parrilla de Junkbrat"] = {
303489,
303490,
303769,
303770,
303785,
},
["Engendrar charco de sangre"] = {
303492,
},
["Water Channel Visual"] = {
303493,
303494,
},
["Aniquilación de rocas"] = {
303497,
},
["Coral sanguinario"] = {
303499,
303505,
303520,
444433,
444434,
444435,
444455,
},
["Machaque desgarrador"] = {
303501,
375937,
442442,
},
["Exit Mine-Bot Vehicle [DNT]"] = {
303507,
},
["[DNT] Caverns of Time Portal Channel"] = {
303508,
},
["Portal a las Cavernas del Tiempo"] = {
303510,
466599,
466601,
},
["Larry Testing 11508"] = {
303512,
},
["Kate's Dummy Spell [DNT]"] = {
303514,
},
["Desenredando"] = {
303515,
428913,
428974,
428977,
428979,
463125,
1266024,
1296386,
1296390,
1296393,
},
["Reconociendo"] = {
303522,
},
["Vesícula oscura"] = {
303523,
303533,
},
["Acechado"] = {
303524,
303526,
431332,
1225784,
1250947,
1293477,
1305858,
1305863,
1306257,
1306258,
1306274,
1306275,
},
["Súper aumento"] = {
303525,
},
["[DNT]Summon: Tier 1 Stalker"] = {
303527,
},
["[DNT] Stealth Gauntlet Clean Up"] = {
303528,
},
["Residuos de pringue"] = {
303529,
},
["Pringoso"] = {
303530,
},
["Destreza de Azshara"] = {
303531,
303534,
},
["Mareas rugidoras"] = {
303532,
303536,
},
["Perfección de Azshara"] = {
303535,
},
["Astucia de Azshara"] = {
303537,
},
["[DNT] Mount Acquisition Cover"] = {
303538,
},
["Crueldad de Azshara"] = {
303539,
},
["Cangrejo ermitaño inusualmente sabio"] = {
303541,
},
["Tracking Quest Complete - Weapon - Last Weapon"] = {
303544,
},
["Corrientes sanadoras"] = {
303545,
303546,
378056,
},
["[DNT] Drone Hatch Scene"] = {
303547,
},
["[DNT] Honey Bee Hatch Scene"] = {
303548,
},
["[DNT] Queen Hatch Scene"] = {
303549,
},
["Salva de saetas de escarcha"] = {
303550,
},
["[DNT] Teleport + Fade In"] = {
303551,
},
["Montar serpiente"] = {
303555,
},
["Comer queso"] = {
303557,
},
["Saeta temblorosa"] = {
303559,
},
["[UNUSED]Remove Impediment Visual [DNT]"] = {
303561,
},
["Lanza venenosa"] = {
303562,
1287628,
1295790,
1295799,
1295800,
},
["Coral afilado"] = {
303564,
303565,
303568,
303570,
303572,
303573,
304877,
},
["Examinando..."] = {
303574,
371783,
429832,
},
["Invocar: Araña siniestra"] = {
303578,
303751,
},
["Residuo sanguino"] = {
303589,
303594,
303597,
303682,
},
["Tablero lógico crítico"] = {
303590,
305340,
306402,
306403,
},
["Tablero lógico rápido"] = {
303592,
305341,
306404,
306405,
},
["Hoja envuelta en sombras"] = {
303593,
303598,
304866,
304867,
},
["Tablero lógico maestro"] = {
303595,
305342,
306406,
306407,
},
["Tablero lógico versátil"] = {
303596,
305343,
306409,
306410,
},
["Cosmetic - Sit + Work on Arm [DNT]"] = {
303599,
},
["Máscara ignota del agonizante"] = {
303600,
313417,
313438,
314717,
},
["Bendición de la luna"] = {
303601,
303860,
1253825,
},
["Ritual de la luna"] = {
303602,
303721,
},
["Adelantar el final"] = {
303604,
},
["Arma de asta potenciada"] = {
303605,
303606,
},
["Elementalezno irradiado"] = {
303608,
},
["Rajadura de alma"] = {
303611,
},
["Alma persistente"] = {
303614,
303913,
1287105,
},
["Caja de cohetes"] = {
303615,
},
["Juego - Activo"] = {
303617,
308616,
},
["Juego - Activo - Cancelar"] = {
303620,
308615,
},
["Aura de sufrimiento"] = {
303623,
303625,
},
["Mejores amigos"] = {
303624,
303746,
},
["Lo mejor de nosotros"] = {
303626,
},
["Resaca oceánica bioluminiscente"] = {
303628,
},
["Cuchillas imbuidas de tormenta"] = {
303677,
303686,
},
["[DNT] Statue Effect"] = {
303683,
},
["Rellenando…"] = {
303688,
452896,
452898,
},
["Tornado crepitante"] = {
303690,
303694,
303729,
},
["[DNT] Awaken"] = {
303691,
},
["Grito inhumano"] = {
303695,
},
["Herbadusa luminosa"] = {
303696,
303698,
303699,
304617,
},
["Aprender Esencia de azerita"] = {
303703,
},
["[DNT] Rep Delay"] = {
303705,
303708,
303710,
},
["Recompensa de dragador atrapado 001"] = {
303715,
},
["Tormenta de la Eterna"] = {
303718,
303722,
303723,
303724,
303725,
303726,
303731,
303732,
303733,
303734,
303735,
},
["Disparo de fuegos artificiales"] = {
303720,
303859,
},
["Aniquilación purificadora"] = {
303727,
303736,
303742,
303755,
303757,
303760,
},
["Vehículo de serpiente"] = {
303730,
},
["Invocar elemental glaciar"] = {
303738,
303739,
314602,
},
["[DNT] Trigger Ceiling Spears"] = {
303740,
},
["Derribo aplastante"] = {
303741,
},
["Centinela congelado"] = {
303752,
},
["Quitar bandera de duelo"] = {
303763,
},
["Participaste"] = {
303764,
},
["Obrera mielomo"] = {
303766,
},
["Madre de la colmena mielomo"] = {
303767,
},
["Robobóveda blindada"] = {
303784,
},
["Catapulta"] = {
303789,
},
["[DNT] Ping Tiles"] = {
303790,
303792,
303806,
},
["[DNT] Air Tile Trigger"] = {
303791,
},
["[DNT] Storm Tile Trigger"] = {
303793,
},
["[DNT] Storm Tile Active"] = {
303796,
},
["Explosión opresiva"] = {
303800,
},
["Ejército de Azshara"] = {
303802,
306176,
306177,
},
["Plaga de llamas"] = {
303803,
303805,
303808,
303811,
},
["[DNT] Fire Tile Trigger"] = {
303807,
},
["Sardinera - Cancelar"] = {
303809,
},
["Campo de opresión"] = {
303810,
},
["[DNT] Fire Tile Active"] = {
303812,
},
["Void Periodic Visual"] = {
303813,
303814,
304331,
304332,
},
["[DNT] Air Tile Active"] = {
303815,
},
["Celos"] = {
303816,
},
["Stage 2 Area Trigger Loc 2 Attack [DNT]"] = {
303817,
},
["Water Periodic Visual"] = {
303821,
303822,
304329,
304330,
},
["Conflicto"] = {
303823,
303892,
303894,
304086,
304088,
304121,
304375,
304720,
304724,
304775,
308986,
},
["Conflicto y discordia"] = {
303824,
303834,
303835,
303836,
303837,
303868,
303891,
303897,
304014,
304015,
304016,
304017,
304018,
304019,
304020,
304021,
304022,
304023,
305350,
305352,
},
["Escudo majestuoso"] = {
303829,
},
["Aguacero arcano"] = {
303833,
303879,
303880,
303881,
388884,
388885,
388886,
388887,
388888,
388889,
388895,
388898,
388899,
},
["Purificadora"] = {
303838,
},
["Despejar purificadora"] = {
303839,
},
["Jarabe de sanación alquímico"] = {
303849,
303851,
},
["Hacia el Vacío"] = {
303852,
},
["Anillo de amante maldito"] = {
303854,
303855,
304922,
304923,
304924,
304925,
304943,
},
["Caracola abisal"] = {
303856,
303857,
},
["[DNT] Tiles Reset"] = {
303861,
},
["Trampa de torbellino"] = {
303862,
303863,
},
["[DNT] Ping Shandris"] = {
303865,
342915,
342916,
},
["Restablecer monedas"] = {
303866,
},
["Odio por su corte"] = {
303872,
303873,
},
["Escarcha abrumadora"] = {
303875,
},
["Toxina abrumadora"] = {
303876,
},
["Kor'lok, el rey ogro"] = {
303877,
},
["Recompensa rara comprada"] = {
303882,
},
["Flag Tracking Quest [DNT]"] = {
303884,
396944,
397059,
453564,
453565,
455046,
455047,
455048,
455049,
455051,
455053,
455457,
455458,
455459,
455460,
455462,
455463,
469629,
470113,
470121,
470134,
473103,
473104,
473105,
473106,
473107,
473108,
473109,
1215176,
1218654,
1218655,
1218656,
1218657,
1218658,
1218659,
1218660,
1218661,
1218662,
1218663,
1218664,
1218665,
1218666,
1218667,
1234082,
1255976,
1305952,
},
["Sin PE/Botín"] = {
303887,
},
["Instrumento del Vacío"] = {
303890,
},
["Carnívoro de las profundidades"] = {
303893,
},
["Arcane Wall [DNT]"] = {
303896,
},
["Invocar: Elemental de manada"] = {
303900,
},
["[DNT] Ping - Secret Stairs Open"] = {
303901,
},
["8.2 Nazjatar - World Boss - Bonus Roll - Ulmath"] = {
303908,
},
["8.2 Nazjatar - World Boss - Bonus Roll - Wekemara"] = {
303910,
},
["8.2 Nazjatar - World Boss - Bonus Roll Prompt"] = {
303912,
303914,
306687,
},
["Muerte de algan"] = {
303918,
},
["Defensas anguilectrificadas"] = {
303919,
303929,
},
["Engrasado"] = {
303924,
},
["Cuchillas de tormenta"] = {
303935,
303961,
},
["Influencia del encantador"] = {
303937,
303943,
},
["Pesadillas fusionadas"] = {
303939,
303942,
303945,
},
["Turbo de mecaperfección"] = {
303947,
},
["Mecanoaraña"] = {
303948,
},
["Electromordido"] = {
303953,
},
["[DNT] Conversation - Statue Moved"] = {
303959,
},
["[DNT] Conversation - Tile Pressed"] = {
303960,
},
["Botín de huevo"] = {
303962,
305329,
},
["Pérdida de cordura"] = {
303964,
314365,
314366,
},
["Incubando zoatroide"] = {
303965,
305322,
305338,
},
["Esto huele a medusa"] = {
303966,
305346,
},
["Volver a la entrada"] = {
303967,
},
["Martillazo Hammer"] = {
303968,
},
["Cosmetic Arcane Wall Visual"] = {
303979,
},
["Cosmetic [Do Not Translate]"] = {
303983,
303984,
304362,
304364,
304366,
304718,
305031,
305035,
},
["Mapa de la última veta del mundo"] = {
303988,
303989,
},
["Una pequeña llave de relojería"] = {
303990,
},
["Pintando el aerodeslizador"] = {
303991,
},
["Iluminando"] = {
303992,
382657,
391586,
},
["Lectura"] = {
303993,
310659,
312393,
317901,
343890,
352486,
353824,
354222,
356203,
356208,
356214,
356215,
356216,
356258,
356373,
356615,
356716,
359657,
359658,
359706,
366983,
371883,
377712,
383901,
383902,
383903,
383904,
383905,
383906,
383907,
383908,
383909,
383910,
383911,
427693,
450934,
450935,
450936,
450937,
450938,
450940,
450942,
450943,
450944,
450945,
450947,
470494,
1228282,
1254495,
1255692,
1259300,
1259301,
1259302,
1259303,
1259305,
1259306,
1259307,
1259308,
1259309,
1259310,
1259313,
1303861,
},
["Libro de los Desencadenados"] = {
303994,
},
["Talismán tallado ankoano"] = {
303995,
},
["Azeroth Mini - Cogstar Visual"] = {
303996,
},
["Tamizando"] = {
303998,
},
["Azeroth Mini - Cogstar Effect"] = {
303999,
},
["Mini Azeroth - Ciencia"] = {
304001,
304003,
304004,
},
["Mini Azeroth - Transformación de ciencia"] = {
304002,
},
["Exit Macaw Check"] = {
304024,
},
["Glifo de profundidades oscuras"] = {
304028,
304029,
304030,
},
["Glifo de furia humeante"] = {
304031,
304032,
304033,
},
["Glifo de olas frías"] = {
304034,
304035,
304036,
},
["Pez descarriado fermentado"] = {
304037,
},
["Glifo de abejas temibles"] = {
304039,
304042,
},
["Abejas temibles"] = {
304041,
},
["Transformación de elemental de agua de las profundidades oscuras"] = {
304044,
},
["Transformación de elemental de agua de vapor"] = {
304045,
},
["Transformación de elemental de agua de ola de destrucción"] = {
304046,
},
["Discordia"] = {
304055,
304056,
304081,
304089,
304123,
304125,
304533,
305148,
305723,
365903,
449319,
},
["Conductor"] = {
304063,
},
["Vincular a los caídos"] = {
304075,
},
["Drenar orgullo"] = {
304087,
},
["Debilitar en masa"] = {
304093,
},
["[DNT] Conversation - Underground Door Opened"] = {
304094,
},
["Actualizar registro de vehículo de Reanimación"] = {
304099,
},
["[DNT] Conversation - First Door Opened"] = {
304100,
},
["Rugido enloquecedor"] = {
304101,
357503,
},
["Vejiga llena de pintura"] = {
304102,
304103,
304104,
},
["Faro de aniquilación"] = {
304106,
},
["Aterrizador automático de Kerchunck"] = {
304107,
},
["Terror del mar"] = {
304108,
304725,
},
["Vigor belicoso"] = {
304109,
},
["Chatarra oxidada"] = {
304110,
304113,
},
["Vitalidad belicosa"] = {
304111,
},
["Chispa de los elementos"] = {
304112,
},
["Esporas gangrenosas"] = {
304114,
},
["Vaporización a músculo"] = {
304115,
},
["Pelear o volar"] = {
304116,
},
["Piedra de afilar envenenada"] = {
304117,
},
["Taladro de minería mejorado"] = {
304118,
},
["Bracero"] = {
304119,
},
["Velocidad líquida"] = {
304120,
},
["Matanza natural"] = {
304122,
},
["Equilibrio natural"] = {
304124,
},
["Medicina de hierbas"] = {
304126,
},
["Naga Centaur/Council Reuseable Spell 01"] = {
304127,
},
["Naga Centaur/Council Reuseable Spell 03"] = {
304130,
},
["Naga Centaur/Council Reuseable Spell 04"] = {
304131,
},
["Naga Centaur/Council Reuseable Spell 05"] = {
304132,
},
["Naga Centaur/Council Reuseable Spell 06"] = {
304133,
},
["Defensor de Pandaria"] = {
304134,
},
["Naga Centaur/Council Reuseable Spell 07"] = {
304135,
},
["Naga Centaur/Council Reuseable Spell 08"] = {
304136,
},
["Comprobación de falla en camino de calabozo de Drustvar"] = {
304138,
},
["Descanso de la naturaleza"] = {
304139,
},
["Naga Centaur/Council Reuseable Spell 11"] = {
304140,
},
["Naga Centaur/Council Reuseable Spell 12"] = {
304141,
},
["Naga Centaur/Council Reuseable Spell 13"] = {
304142,
},
["Naga Centaur/Council Reuseable Spell 14"] = {
304143,
},
["Revendreth Reuseable Spell 01"] = {
304144,
},
["Revendreth Reuseable Spell 02"] = {
304145,
},
["Distintivo del cazador de magos"] = {
304146,
},
["Revendreth Reuseable Spell 03"] = {
304147,
},
["Revendreth Reuseable Spell 04"] = {
304148,
},
["Revendreth Reuseable Spell 05"] = {
304149,
},
["Revendreth Reuseable Spell 06"] = {
304150,
},
["Conversión de hechizos"] = {
304151,
},
["Revendreth Reuseable Spell 07"] = {
304152,
},
["Revendreth Reuseable Spell 08"] = {
304153,
},
["Revendreth Reuseable Spell 09"] = {
304154,
},
["Revendreth Reuseable Spell 10"] = {
304155,
},
["Revendreth Reuseable Spell 11"] = {
304156,
},
["Revendreth Reuseable Spell 13"] = {
304158,
},
["Revendreth Reuseable Spell 14"] = {
304159,
},
["Regurgitación desesperada"] = {
304165,
},
["[DNT] Conversation - Step 05 Complete"] = {
304174,
},
["Marcar a MADRE"] = {
304181,
},
["Coscorrón temible"] = {
304182,
},
["Self Stun - (Visual only)"] = {
304184,
},
["Púa arcana"] = {
304186,
},
["Favor"] = {
304198,
},
["Sacudida de tentáculo"] = {
304205,
304207,
304208,
304232,
304248,
},
["Stormling Spawn Visual"] = {
304210,
},
["See Recap Cutscene [ DNT]"] = {
304220,
305210,
305364,
314460,
},
["Tomando un sorbo..."] = {
304223,
},
["[DNT] Boss Defeat Backup"] = {
304233,
},
["Favor: Nivel 1"] = {
304234,
},
["Recuerdo de las profundidades"] = {
304237,
304238,
304239,
304272,
304336,
304448,
304449,
304450,
304550,
},
["Distorsión de la realidad"] = {
304241,
},
["Lanza tóxica"] = {
304245,
},
["Mente alterada"] = {
304246,
},
["Sujetadura eterna"] = {
304247,
304325,
},
["Ansia profana"] = {
304249,
},
["[DNT] Clear Quest Highlight"] = {
304250,
},
["Púas del Vacío"] = {
304251,
},
["Ojo atento de Colmillosauro"] = {
304252,
},
["Cosmetic Flare"] = {
304257,
432189,
},
["Algas rejuvenecedoras"] = {
304259,
304261,
},
["Acaba con los vivos"] = {
304262,
304270,
304277,
},
["Cosmetic Spirit Chains"] = {
304263,
},
["[DNT] Ping - Engine Activated"] = {
304265,
},
["Susurros tranquilizantes"] = {
304274,
},
["Estampida de corrupción"] = {
304282,
304285,
304334,
},
["Activate Titan Console - Stand"] = {
304283,
},
["Activate Titan Console - Open, Opened"] = {
304284,
},
["Activate Titan Console - Custom1"] = {
304286,
},
["Activate Titan Console - Close, Closed"] = {
304287,
},
["Activate Titan Console - Custom2"] = {
304288,
},
["Activate Titan Console - Custom3"] = {
304289,
},
["[DNT] Ping - HoA Linked"] = {
304290,
},
["Fijación de cautivo"] = {
304291,
304293,
},
["Fijación de Colmillosauro"] = {
304292,
304294,
},
["Crear corona"] = {
304295,
},
["[DNT] Self Screen Shake"] = {
304296,
},
["Moco asqueroso"] = {
304297,
},
["Mostrar bastón"] = {
304299,
},
["Teletransporte al interior del Templo del Dragón de Jade"] = {
304304,
},
["Botas de placas de Combatiente sobrenatural"] = {
304307,
306086,
306087,
},
["Guanteletes de placas de Combatiente sobrenatural"] = {
304308,
306084,
306085,
},
["Teletransporte al exterior del Templo del Dragón de Jade"] = {
304309,
},
["[DNT] Entrance Teleport"] = {
304310,
},
["Intemporal"] = {
304311,
},
["Grebas de placas de Combatiente sobrenatural"] = {
304312,
306082,
306083,
},
["[DNT] Exit Teleport"] = {
304313,
469299,
},
["Escudo de Combatiente sobrenatural"] = {
304314,
306310,
306312,
},
["Guardarrenes de placas de Combatiente sobrenatural"] = {
304315,
306080,
306081,
},
["Guardabrazos de placas de Combatiente sobrenatural"] = {
304317,
306078,
306079,
},
["Alfanje de Combatiente sobrenatural"] = {
304318,
305852,
305853,
},
["Azotacubiertas de Combatiente sobrenatural"] = {
304320,
305850,
305851,
},
["Hoja de hechizo de Combatiente sobrenatural"] = {
304322,
305848,
305849,
},
["Faca de Combatiente sobrenatural"] = {
304323,
305846,
305847,
},
["Arma de asta de Combatiente sobrenatural"] = {
304324,
305844,
305845,
},
["Canalización del Vacío direccionada"] = {
304326,
},
["Chirrido pacificador"] = {
304349,
},
["Emanaciones cáusticas"] = {
304358,
304359,
304360,
},
["Arena cálida"] = {
304369,
},
["Sombrescama"] = {
304370,
},
["Símbolo de Gral"] = {
304372,
},
["Juego de cena del Palacio Eterno"] = {
304373,
},
["Check"] = {
304378,
},
["Separación sombría"] = {
304379,
304382,
304384,
304391,
342133,
342134,
},
["[DNT] Credit - Ambush Defeated"] = {
304381,
},
["Susurrar puntos 0 @ objetivo"] = {
304383,
},
["Compañero autómata"] = {
304385,
304390,
304407,
304408,
304467,
304468,
},
["Baño fluido"] = {
304388,
},
["Placeholder Cutscene Announce [DNT]"] = {
304393,
},
["Propiedad perdida"] = {
304394,
},
["Invocar autómata"] = {
304395,
},
["Prohibido el paso"] = {
304396,
},
["Sharas'dal"] = {
304397,
},
["Escupitajo de magma"] = {
304398,
304401,
304402,
404392,
404396,
},
["Teletransporte: Cerrotajo"] = {
304399,
305209,
},
["HK Cosmetics"] = {
304400,
},
["Tromba glacial"] = {
304403,
304406,
304476,
1239736,
1239743,
1239746,
1241412,
1297730,
},
["León autómata"] = {
304405,
},
["Pretor"] = {
304411,
},
["Botines de cuero de Combatiente sobrenatural"] = {
304412,
304413,
304414,
},
["Guanteletes de cuero de Combatiente sobrenatural"] = {
304415,
304416,
304417,
},
["Leotardos de cuero de Combatiente sobrenatural"] = {
304418,
304419,
304420,
},
["Guardarrenes de cuero de Combatiente sobrenatural"] = {
304421,
304422,
304423,
},
["Guardabrazos de cuero de Combatiente sobrenatural"] = {
304424,
304425,
304426,
},
["Botines de malla de Combatiente sobrenatural"] = {
304427,
304428,
304429,
},
["Guanteletes de malla de Combatiente sobrenatural"] = {
304430,
304431,
304432,
},
["Leotardos de malla de Combatiente sobrenatural"] = {
304433,
304434,
304435,
},
["Guardarrenes de malla de Combatiente sobrenatural"] = {
304436,
304437,
304438,
},
["Guardabrazos de malla de Combatiente sobrenatural"] = {
304439,
304440,
304441,
},
["Arco de Combatiente sobrenatural"] = {
304442,
304443,
304444,
},
["ForceCast - CustomSpell02"] = {
304445,
},
["Forcecast - Activate Ward - CustomSpell01"] = {
304446,
},
["Fauces de hidra"] = {
304451,
304453,
},
["Escupitajo de las sombras"] = {
304454,
304456,
304457,
330435,
1231931,
1261180,
},
["[DNT] Enable The Haunting"] = {
304455,
},
["Escupitajo viscoso"] = {
304459,
304461,
304462,
},
["Incinerado"] = {
304464,
305034,
305037,
412078,
415465,
425483,
1221036,
1226128,
1227622,
},
["Medidor de vida"] = {
304466,
},
["Goliat"] = {
304469,
},
["Torre del Carcelero"] = {
304470,
},
["Caldero hirviente"] = {
304474,
},
["Zarandeo arcano"] = {
304475,
1217556,
},
["Masa de almas"] = {
304477,
304478,
},
["Salpicadura burbujeante"] = {
304479,
},
["Ping [DNT]"] = {
304480,
333076,
333166,
334020,
337358,
339441,
339537,
387537,
388495,
389022,
393613,
393614,
393755,
393920,
393921,
393922,
393923,
393924,
393925,
393926,
393927,
393928,
397743,
398598,
401206,
403277,
405184,
405185,
408825,
409851,
414529,
416875,
419971,
420357,
420583,
420978,
421078,
422802,
437089,
437106,
441241,
443137,
447108,
456301,
458848,
463683,
1223089,
1225148,
1229047,
1237812,
1238019,
1238022,
1243815,
1288035,
},
["Brote de alga"] = {
304481,
446430,
},
["Agotamiento arcano"] = {
304482,
},
["Zarcillo de algas"] = {
304494,
304525,
304531,
304535,
},
["Poderío de obsidiana"] = {
304495,
},
["Transformación de Janius"] = {
304497,
},
["Grifo de montar"] = {
304498,
},
["Quiet Aura [DNT]"] = {
304499,
304742,
},
["Pez saltarín"] = {
304502,
},
["Expositor de armas zanj'ir"] = {
304504,
},
["Señal de advertencia shirakess"] = {
304505,
},
["Waterwall Reaction [DNT]"] = {
304506,
},
["Torrente de escarcha"] = {
304507,
304508,
304509,
304512,
304514,
},
["Pantano del Fin"] = {
304510,
},
["[DNT] Fake Melee"] = {
304513,
304515,
304516,
304517,
},
["Kill Credit: Third Page Found"] = {
304518,
},
["Kill Credit: Second Page Found"] = {
304519,
},
["Kill Credit: First Page Found"] = {
304520,
},
["Cleansing Light Visual 1"] = {
304521,
},
["Garrotero está cerca"] = {
304522,
},
["Invocar a Garrotero"] = {
304524,
305960,
312504,
},
["Invocar al Lord Chambelán"] = {
304527,
},
["Lord Chambelán está cerca"] = {
304528,
},
["[DNT] Building"] = {
304536,
},
["Salpicadura de algas"] = {
304546,
446409,
},
["Fragmento de cordura"] = {
304549,
304551,
304552,
313284,
313285,
313305,
313306,
313307,
313315,
313316,
313322,
317892,
317893,
317895,
317913,
},
["Gunker Player Tester"] = {
304554,
304555,
},
["Restauración de cordura"] = {
304557,
},
["Luz purificadora cercana"] = {
304558,
},
["Guantes de tejido marino perturbadores"] = {
304559,
},
["Guantes de tejido marino enloquecedores"] = {
304560,
},
["Guantes de tejido marino siniestros"] = {
304561,
},
["Calzones de tejido marino perturbadores"] = {
304562,
},
["Calzones de tejido marino enloquecedores"] = {
304563,
},
["Calzones de tejido marino siniestros"] = {
304564,
},
["Capa de satén de Combatiente sobrenatural"] = {
304565,
304566,
304567,
},
["Botas de satén de Combatiente sobrenatural"] = {
304568,
304569,
304570,
},
["Mitones de satén de Combatiente sobrenatural"] = {
304571,
304572,
304573,
},
["Pantalones de satén de Combatiente sobrenatural"] = {
304574,
304575,
304576,
},
["Cinturón de satén de Combatiente sobrenatural"] = {
304577,
304578,
304579,
},
["Brazales de satén de Combatiente sobrenatural"] = {
304580,
304581,
304582,
},
["[DNT] Lightning Strike"] = {
304585,
1266683,
1266685,
1266691,
1266693,
},
["[DNT] Hangin' Out"] = {
304587,
304588,
},
["Montar carruaje de Amparo Umbrío"] = {
304590,
304592,
304977,
304978,
347864,
},
["[DNT] Event - Intro Scene 01"] = {
304593,
},
["[DNT] Event - Intro Scene 02"] = {
304594,
},
["[DNT] Event - Zan-Tien Scene"] = {
304595,
},
["Cambiar botín"] = {
304596,
304597,
304598,
},
["[DNT] Event - Dokani Scene"] = {
304599,
},
["[DNT] Event - Baruk Scene"] = {
304600,
},
["[DNT] Event - Rajani Scene"] = {
304601,
},
["Maldición de las mareas"] = {
304603,
304604,
304605,
304606,
},
["Faro titánico"] = {
304610,
304622,
304670,
305470,
},
["Maldición de las mareas: Descomposición"] = {
304611,
},
["Maldición de las mareas: Presión"] = {
304612,
},
["[Desguazado] Nexo oscuro"] = {
304613,
304625,
},
["Maldición de las mareas: Agua oscura"] = {
304614,
304619,
},
["Lámpara marina sondaluz"] = {
304620,
},
["Repulsión de salvamento"] = {
304626,
},
["Disciplina de la Cuchilla marina"] = {
304627,
304628,
},
["Cazador de profundidades"] = {
304637,
},
["Usar elevador: Piso 05"] = {
304641,
},
["Llave del elevador: Piso 10"] = {
304642,
},
["Llave del elevador: Piso 15"] = {
304643,
},
["Llave del elevador: Piso 20"] = {
304644,
},
["Caparazón brillaspina"] = {
304660,
},
["Cobertura de fango"] = {
304661,
304662,
},
["Baba fangosa"] = {
304663,
},
["Viscosidad de baba"] = {
304664,
},
["Escudo de Scamavolt"] = {
304665,
304666,
},
["Aliento de Scamavolt"] = {
304667,
},
["Guardia de mareas"] = {
304668,
},
["Primera página del diario"] = {
304669,
304674,
},
["[DNT] Ping - Rajani Guards Reset"] = {
304671,
},
["Tótem de mar"] = {
304672,
},
["Tótem de tormenta marina"] = {
304675,
},
["Limpiar páginas del diario"] = {
304677,
304695,
},
["[DNT] Phase Exception - Stormspeaker"] = {
304678,
},
["Swim Down [DNT]"] = {
304679,
},
["[DNT] Event - Spawn Ra-den"] = {
304680,
},
["Swim UP [DNT]"] = {
304681,
},
["Cosmético - Canalizar sangre"] = {
304682,
304683,
},
["Invocar boca de dragón"] = {
304685,
304687,
304688,
304689,
304690,
361078,
},
["Blood Magic Visual"] = {
304686,
},
["Segunda página del diario"] = {
304691,
},
["Glándula secretora de olor de boca de dragón"] = {
304692,
},
["Primera y segunda página del diario"] = {
304694,
},
["Aleta alfa"] = {
304696,
},
["Golpe de caparazón"] = {
304697,
304698,
},
["Perla abisal"] = {
304699,
},
["Conocimiento abisal"] = {
304700,
316286,
376183,
},
["Conchafilada"] = {
304701,
304703,
304705,
304706,
},
["Tercera página del diario"] = {
304702,
},
["Kill Credit: Catacombs Reached"] = {
304704,
},
["Primera, segunda y tercera página del diario"] = {
304707,
},
["[DNT] Clean Up Journal Pages"] = {
304708,
},
["Aletas afiladas"] = {
304711,
304712,
},
["Eliminar picaduras"] = {
304713,
},
["Gota de las mareas"] = {
304715,
304716,
305271,
305286,
},
["Iridiscencia brillante"] = {
304717,
},
["Deslizamiento de dimensión"] = {
304723,
},
["Pie ligero"] = {
304730,
},
["Velocidad de sangrado"] = {
304732,
},
["Entereza espiritual"] = {
304734,
},
["Hoja de matanza"] = {
304736,
},
["Regurgitar presa"] = {
304737,
},
["Sobrecarga mágica"] = {
304738,
},
["Favor del cazador de magos"] = {
304739,
305458,
305460,
310549,
},
["Venganza de Pandaria"] = {
304740,
},
["Veneno de caza ilegal"] = {
304741,
},
["Random 100yd Dummy, 1 Target limit [DNT]"] = {
304743,
},
["Talk [DNT]"] = {
304744,
306804,
352242,
352249,
352251,
397872,
397876,
397910,
397916,
397921,
},
["Ping Anduin to Start RP W/ Genn  [DNT]"] = {
304748,
},
["Orders Credit: Mages [DNT]"] = {
304749,
},
["Orders Credit: Thunder Bluff [DNT]"] = {
304750,
},
["Orders Credit: Rear Gate [DNT]"] = {
304751,
},
["Mugre"] = {
304765,
312630,
312657,
312660,
},
["Junkyard Dungeon Hardmode Tester"] = {
304772,
},
["HK en camino a sección de basura de Cazador-asesino"] = {
304773,
},
["Susurros enloquecedores"] = {
304774,
305408,
305409,
},
["See Gates of Orgrimmar Cutscene [ DNT]"] = {
304776,
305254,
305790,
314401,
},
["Estatuilla de gato cristalina"] = {
304777,
304778,
304779,
304780,
304781,
304782,
304783,
304784,
304785,
304786,
},
["Mordedura voltaica"] = {
304793,
},
["Colisión de piedra marina"] = {
304796,
},
["Chispa arcana"] = {
304808,
304809,
304810,
304811,
1270170,
},
["Envenenamiento por radiación"] = {
304813,
},
["Desfibrilación craneal de emergencia"] = {
304815,
304816,
317864,
317865,
472161,
},
["Red de burbujas"] = {
304817,
304823,
304825,
},
["Icor sangriento"] = {
304819,
314726,
},
["Chatarrear"] = {
304824,
},
["Pegote radioactivo"] = {
304826,
},
["Tridente de escarcha"] = {
304827,
},
["Lanzamiento fisionable"] = {
304830,
304832,
304834,
},
["Kill Credit: Blackwing Descent Reached"] = {
304836,
},
["Reacción de fuerza 2"] = {
304837,
},
["Emisión de neutrones"] = {
304838,
304839,
},
["Tridente aplastante"] = {
304842,
},
["Procedimientos de vivificación"] = {
304844,
},
["Estribos de faucerrata"] = {
304845,
},
["Procedimiento de purificación"] = {
304846,
},
["Participante de la Batalla por Nazjatar"] = {
304851,
307930,
},
["Pericia en saneamiento singular"] = {
304852,
304853,
312544,
312545,
471497,
},
["Investigación de MADRE"] = {
304854,
},
["RTC EXAMPLE (DNT)"] = {
304857,
},
["Talk to me, goose [DNT]"] = {
304862,
},
["Trixie les grita a los jugadores"] = {
304868,
},
["Cierre de Azshara"] = {
304869,
},
["Inversión: Bebedor de sangre"] = {
304873,
},
["Inversión: Ahogo"] = {
304876,
},
["Inversión: Terror"] = {
304878,
},
["Inversión: Temor a morir"] = {
304881,
},
["Inversión: Pies de plomo"] = {
304883,
},
["Inversión: Desincronizado"] = {
304884,
311314,
},
["Inversión: Desconfianza"] = {
304885,
},
["Inversión: Confusión"] = {
304891,
},
["Inversión: Engaño visual"] = {
304893,
},
["Inversión: Avance de la mente débil"] = {
304894,
},
["Radiancia de Azshara"] = {
304895,
},
["Inversión: Expuesto"] = {
304896,
},
["Inversión: Murmullos incontrolables"] = {
304897,
},
["Celda de ánima voraz"] = {
304898,
304899,
},
["Expedición exitosa"] = {
304901,
411552,
},
["Regalo bentónico"] = {
304904,
},
["Arnés de sabueso almamuerta"] = {
304912,
304914,
304917,
343635,
},
["Arnés de rastreador de las Fauces"] = {
304915,
304916,
304918,
},
["Azshara Cosmetic Phase"] = {
304926,
},
["Ecos de Mardivas"] = {
304927,
},
["Último respiro"] = {
304931,
},
["JasonTest BadAuraIteration"] = {
304932,
},
["Clamor de los Altonato"] = {
304933,
},
["Romper escombros"] = {
304935,
},
["Engendro de tormento"] = {
304937,
},
["Susurros de Azshara"] = {
304939,
},
["Fortaleza oscura"] = {
304942,
335944,
337878,
337879,
356825,
356826,
},
["Bebiendo..."] = {
304944,
},
["Hold"] = {
304945,
304947,
},
["Desgarro de las sombras"] = {
304946,
},
["Embate en caída"] = {
304948,
304949,
356814,
358871,
},
["Honor Him Ping [ DNT]"] = {
304955,
},
["Reproducir escena - Encuentro con Azshara"] = {
304957,
},
["¡Haz tu parte!"] = {
304959,
305601,
},
["Puede recibir recompensas"] = {
304966,
},
["Armamentos caídos"] = {
304970,
335945,
337880,
337881,
355695,
355696,
},
["Tañido divino"] = {
304971,
312952,
314594,
326011,
375576,
375609,
440337,
1248644,
1248646,
1248652,
1248655,
1248659,
},
["Reemplazando"] = {
304972,
},
["Gritos del Vacío"] = {
304975,
304976,
319643,
375767,
393919,
},
["Cavernas del Tiempo"] = {
304981,
304982,
304983,
304984,
304985,
304986,
304987,
304988,
304989,
453147,
},
["Lanzar Bienvenido a Revendreth"] = {
304991,
},
["Amarre de quemaduras profundas"] = {
304992,
},
["Quemaduras intensas"] = {
304993,
},
["Escarchadora"] = {
304996,
304997,
305119,
},
["Peridoto ciclotormenta"] = {
304998,
305000,
},
["Llevando una vasija"] = {
305001,
},
["Iris ensombrecido"] = {
305002,
305003,
},
["Palabra de gloria incomprensible"] = {
305004,
},
["Gloria incomprensible"] = {
305005,
},
["Pergamino de Elchaver"] = {
305006,
305007,
},
["Bate de hematomas"] = {
305008,
321928,
},
["Hematoma"] = {
305009,
},
["Bendición de la reina"] = {
305010,
},
["Teletransporte: Nazjatar"] = {
305017,
305019,
1262375,
1285607,
},
["Play Exit IGC Alliance [DNT]"] = {
305018,
},
["Vista arcana"] = {
305022,
},
["Influencia de N'Zoth"] = {
305023,
},
["Portal arcano"] = {
305030,
387427,
387452,
387463,
387465,
387487,
387501,
400934,
},
["Cuernoatroz de la Mano de plata"] = {
305032,
},
["Canal de agua (cosmético)"] = {
305033,
},
["Tesla Coil"] = {
305038,
305040,
305041,
},
["Toque de furia congelada"] = {
305042,
305043,
308194,
},
["Polvareda de relámpagos"] = {
305044,
305045,
308195,
352069,
352070,
447396,
},
["Vientos deslumbrantes"] = {
305046,
},
["Antena de corrupción"] = {
305047,
305049,
308196,
},
["Luciérnaga vigilante"] = {
305050,
305051,
},
["Lente de Elchaver"] = {
305052,
305053,
308193,
352072,
352099,
355698,
355699,
},
["Guante de poder de Yel'Shir"] = {
305054,
305055,
305060,
},
["Visión kyriana"] = {
305056,
},
["Llamado del cuidador"] = {
305057,
},
["Tocar"] = {
305058,
305059,
305062,
305063,
305064,
305065,
320514,
356500,
356502,
356504,
1222210,
},
["Escort Area Trigger"] = {
305061,
},
["Has Data"] = {
305067,
},
["Jabalí gigante de montar"] = {
305068,
321670,
},
["Carga: Transportador ultraseguro: Mecalópolis"] = {
305072,
},
["[DNT] Void Beam"] = {
305076,
},
["Legado de Kezan"] = {
305084,
313605,
},
["Nuevo acabado"] = {
305086,
305088,
},
["[DNT] \"An End to the End\" - Combat Start Area Trigger"] = {
305087,
},
["Descarga bioeléctrica"] = {
305094,
},
["La piedra de pecados"] = {
305096,
},
["[DNT] Generic - Kyrian Channel Directed"] = {
305097,
},
["[DNT] Generic - Kyrian Channel Omni"] = {
305098,
},
["[DNT] Generic - Kyrian Beam Channel"] = {
305099,
},
["[DNT] Generic - Dark Kyrian Channel Omni"] = {
305100,
},
["Curiosidades de Nazjatar"] = {
305101,
},
["[DNT] Generic - Dark Kyrian Channel Directed"] = {
305102,
},
["[DNT] Generic - Dark Kyrian Beam Channel"] = {
305103,
},
["Estatua de Denathrius"] = {
305104,
},
["Volar hacia arriba"] = {
305110,
},
["Estabilizador mental sincronizado"] = {
305111,
305118,
318307,
472166,
},
["Tomar masa"] = {
305114,
305701,
},
["Ven conmigo"] = {
305115,
305703,
},
["Conviértete en mí"] = {
305116,
305452,
317085,
},
["Mejora bentónica"] = {
305120,
305121,
},
["Transmogurador"] = {
305123,
},
["Caparazón endurecido de azerita"] = {
305141,
},
["[DNT] Ping Shadow-Pan Bomb"] = {
305144,
},
["Claridad portátil"] = {
305146,
},
["Municiones shadopan"] = {
305149,
305150,
},
["Orbe de restauración de cordura"] = {
305152,
307870,
308040,
308064,
308088,
314952,
314955,
},
["Soltar municiones"] = {
305154,
1241257,
},
["Copiar"] = {
305156,
305158,
},
["Vueltas y más vueltas"] = {
305157,
305173,
305175,
},
["Carga: Granada de chatarra"] = {
305160,
},
["Perforador"] = {
305162,
},
["Cannon Blast (DNT)"] = {
305163,
305164,
},
["Global - Failure Message - Not In Combat [DNT]"] = {
305165,
},
["Global - Failure Message - Not Right Now [DNT]"] = {
305166,
},
["Bastón intuitivo de Combatiente sobrenatural"] = {
305168,
305170,
305171,
},
["Pericia en proyectos experimentales"] = {
305169,
},
["Speak with Baine Credit [DNT]"] = {
305176,
},
["Honrando a Colmillosauro"] = {
305181,
306700,
},
["Serpiente negra de N'Zoth"] = {
305182,
},
["Locura: Delirar"] = {
305189,
},
["[DNT] Orange Paint Filled Bladder"] = {
305193,
305304,
},
["[DNT] Green Paint Filled Bladder"] = {
305194,
305305,
},
["[DNT] Blue Paint Filled Bladder"] = {
305195,
305303,
},
["Omitir lección amistosa"] = {
305199,
},
["[DNT] Credit - Vil'Thik War Wagon"] = {
305201,
},
["[DNT] Destroyed"] = {
305202,
305257,
309347,
347769,
403951,
},
["[DNT] Light Damage"] = {
305203,
},
["Montar cometa de Chen"] = {
305206,
},
["[DNT] Medium Damage"] = {
305208,
},
["[DNT] Heavy Damage"] = {
305211,
},
["Carga azur"] = {
305213,
},
["Carga escarlata"] = {
305214,
},
["Carga veridiana"] = {
305217,
},
["Carga amatista"] = {
305218,
},
["El Chambelán está cerca"] = {
305223,
305224,
},
["Campana de la humildad"] = {
305228,
305357,
},
["Dracoleón a Orgrimmar"] = {
305234,
},
["[DNT] Credit: Egg Chamber"] = {
305235,
},
["Placeholder Clientscene Announce [DNT]"] = {
305255,
},
["Domo de protección"] = {
305259,
},
["Reproducir RTC: MADRE, Magni y los dragones"] = {
305261,
305262,
},
["Autoridad del celador"] = {
305266,
305309,
},
["[DNT] Egg Chamber Tracker"] = {
305267,
},
["[DNT] Check Egg Chambers"] = {
305268,
},
["Jaula de almas recogida"] = {
305269,
},
["[DNT] Credit: Objective 02"] = {
305272,
},
["Vial de potencial perdido"] = {
305273,
},
["Armamentos oscuros"] = {
305274,
305276,
},
["Muerte bentónica"] = {
305275,
},
["Cenizas apagallamas"] = {
305277,
},
["Prueba de sonido de apertura de bolsa (solo sonido)"] = {
305279,
},
["Encantamiento cristalado"] = {
305282,
305284,
356920,
356921,
},
["Socavador de médulas"] = {
305287,
},
["Guardia esquelético"] = {
305288,
305289,
308198,
},
["Acuerdo de prisionero"] = {
305293,
305295,
},
["Perder el orgullo"] = {
305294,
},
["Regreso a la humildad"] = {
305300,
306368,
},
["Lanzallamas shadopan"] = {
305301,
},
["Bolso del negociante"] = {
305308,
331668,
331669,
331670,
331671,
},
["Teletransporte de bote salvavidas"] = {
305310,
},
["Speed Limit [DNT]"] = {
305317,
},
["NPE - Alliance - General Aura"] = {
305324,
},
["Viaje a Chatarrópolis"] = {
305325,
306977,
},
["Alimentarse"] = {
305332,
321235,
384561,
},
["Mardivas"] = {
305333,
305370,
},
["Engendrar Vacío"] = {
305344,
},
["Tajo marino"] = {
305348,
456302,
},
["Tridente venenoso"] = {
305349,
},
["Open Sea (DNT)"] = {
305351,
327210,
},
["[DNT] Sleeping Bat"] = {
305358,
},
["Tallar piedra"] = {
305363,
},
["[DNT][UNUSED]PH Ping"] = {
305374,
},
["Grito horripilante"] = {
305378,
},
["Desestabilización experimental"] = {
305380,
305381,
305385,
312620,
312621,
472261,
472263,
472264,
1215082,
},
["Quitar blindaje"] = {
305393,
},
["Speak with Eitrigg Credit [DNT]"] = {
305396,
305423,
},
["Speak with Gallywix Credit [DNT]"] = {
305397,
},
["Speak with Overlord G Credit [DNT]"] = {
305398,
},
["Montar caballito de mar"] = {
305400,
305402,
},
["Aún no puede volar"] = {
305407,
},
["Efectos de muerte de Mekkatorque"] = {
305412,
},
["Light Fog + Rain (DNT)"] = {
305416,
},
["Medium Fog + Rain (DNT)"] = {
305418,
305420,
},
["Heavy Fog + Rain (DNT)"] = {
305421,
305422,
},
["Ship Crash (DNT)"] = {
305425,
325131,
344881,
344882,
346797,
346799,
347654,
},
["Eitrigg Defeated Credit [DNT]"] = {
305426,
},
["Boss Emerge [DNT]"] = {
305430,
465367,
},
["Fuego de cañón mogu"] = {
305437,
305440,
305444,
},
["Knocked Down (DNT)"] = {
305445,
344889,
},
["Crashed On Island (DNT)"] = {
305446,
325133,
},
["Creature - Set Mana to 10%"] = {
305448,
},
["Rastrear alma"] = {
305453,
305465,
305514,
305517,
305521,
305526,
305664,
306693,
},
["Generic - Cancel Water Walk Aura"] = {
305454,
},
["Ojos insidiosos"] = {
305457,
305459,
305461,
305495,
},
["Fase cosmética de Azshara"] = {
305462,
},
["Ojo insidioso"] = {
305463,
},
["Ping Chamberlain"] = {
305466,
},
["Resplandor azul de jardín"] = {
305467,
},
["Montando la cometa de Chen"] = {
305468,
},
["Stormwraith Spawn Visual [DNT]"] = {
305474,
},
["Escort - Visibility and Conversation"] = {
305477,
},
["Powerful Foe - Visibility and Conversation"] = {
305479,
},
["Moneda flotante"] = {
305482,
},
["Ping Fire Bunnies"] = {
305486,
},
["Recluta a Varlassen"] = {
305487,
},
["Ocupante del criadero"] = {
305491,
},
["Mantener guardián: La Acechamiedos"] = {
305492,
305493,
},
["Invocar a Eitrigg/Orco capturado"] = {
305502,
},
["Speak with Eitrigg Credit and Defect! [DNT]"] = {
305505,
},
["Totem Destroyed (DNT)"] = {
305507,
},
["Cosmético - Estela de humo + fuego"] = {
305508,
},
["Investigando..."] = {
305512,
305516,
305667,
310140,
463465,
},
["Necrotic Ritual (DNT)"] = {
305513,
319128,
319136,
},
["Liberar yak"] = {
305519,
},
["Riding Scout O Matic 500 (DNT)"] = {
305522,
305523,
},
["Dejar de rastrear alma"] = {
305527,
},
["Cosmético - Arrodillarse y canalizar"] = {
305529,
},
["Speak with Genn Credit [DNT]"] = {
305530,
},
["Switch to Seat 2, Trigger Event (DNT)"] = {
305532,
},
["Cambiar a asiento 1"] = {
305533,
},
["Recoger barriles de Cerveza de trueno"] = {
305535,
306544,
},
["Kill Credit - End Personal Phase"] = {
305540,
},
["Recoger barrica"] = {
305542,
},
["Despawn Phase"] = {
305545,
},
["Controlar ubicación"] = {
305546,
305552,
305553,
305814,
305816,
305864,
306261,
306263,
306266,
306269,
307473,
345291,
354170,
421005,
421007,
421050,
421051,
421053,
},
["Invocar yak - Cerveza de trueno"] = {
305547,
},
["Desinvocar Rastromático"] = {
305548,
},
["Efectos de Azshara"] = {
305550,
},
["Conversación de aparición de jefe en Tonqueluchas."] = {
305551,
},
["Perdiendo el control"] = {
305554,
305780,
350191,
350193,
350197,
421039,
421040,
},
["Defensa de balista"] = {
305555,
},
["Ping Vehicle (DNT)"] = {
305559,
352183,
376665,
},
["Control Location - Attacker Ping"] = {
305560,
},
["Dummy 1"] = {
305563,
},
["Dummy 2"] = {
305564,
},
["Barriles sobre yak"] = {
305565,
305581,
305582,
305583,
305593,
305594,
305595,
305767,
},
["Placeholder RTC"] = {
305566,
306388,
},
["Iniciar portal del Vacío"] = {
305569,
},
["Misil necrótico"] = {
305573,
},
["Invocar a Myskia"] = {
305574,
},
["Campo ritual"] = {
305575,
314297,
1307919,
},
["Experiencia en combate"] = {
305576,
424743,
1268871,
},
["Elegir portal de orbe"] = {
305577,
},
["Invocar orbe del Vacío"] = {
305579,
312603,
},
["Crear viudalia"] = {
305580,
},
["[DNT] Training Lightblade Tracker"] = {
305585,
},
["Recoger barriles de Cerveza Errante"] = {
305586,
306551,
},
["[DNT] Check Training Lightblades"] = {
305587,
},
["Recoger barriles de Brisa Dorada"] = {
305588,
306639,
},
["Invocar yak - Pócima errante"] = {
305590,
},
["Invocar yak - Brisa Dorada"] = {
305591,
},
["Mecazancudo de Mecalópolis"] = {
305592,
},
["Viaje a Costa Salvaje"] = {
305598,
},
["Elegir portal de meta"] = {
305605,
},
["¡¡¡Gooooooooooooooooool!!!"] = {
305607,
},
["Dispersión necrótica"] = {
305622,
},
["Levitación de semilla"] = {
305623,
},
["Manifestación oscura"] = {
305625,
308903,
308904,
308908,
312111,
312117,
312125,
},
["Alas negras"] = {
305663,
},
["Desinvocación de almirante Garrick"] = {
305666,
},
["Artillería explosiva"] = {
305672,
305674,
305708,
305717,
305718,
312119,
312121,
312260,
},
["Advertencia de Tarragrue A"] = {
305673,
},
["Égida oscura"] = {
305675,
},
["Advertencia de Tarragrue B"] = {
305677,
},
["Advertencia de Tarragrue C"] = {
305678,
},
["Corriente de escarcha"] = {
305680,
},
["Conversación de introducción de KUJO"] = {
305684,
},
["Trigger Chatty Citizens [ DNT]"] = {
305685,
310030,
310040,
},
["Kill Credit: Bolt of Cloth Found"] = {
305688,
},
["Kill Credit: Old Gods Book Found"] = {
305689,
},
["Honorary Brewmaster Keg"] = {
305690,
},
["Flecha hacia arriba"] = {
305691,
},
["Shock Link"] = {
305692,
305693,
},
["Tour de las piedras de pecados 001"] = {
305695,
},
["Tour de las piedras de pecados - Limpieza"] = {
305696,
305704,
},
["Tour de las piedras de pecados 002"] = {
305700,
},
["Trigger Eitrigg go stand captive [ DNT]"] = {
305702,
},
["Tour de las piedras de pecados 003"] = {
305705,
},
["Tour de las piedras de pecados 004"] = {
305707,
},
["Cancel Tied up Aura [ DNT]"] = {
305709,
},
["Ping Nathanos for Rp exit  [DNT]"] = {
305711,
},
["General Draven"] = {
305713,
305714,
305715,
},
["Redimensionamiento"] = {
305716,
313269,
325345,
325346,
},
["Resizer Hit"] = {
305721,
305724,
305742,
},
["Desolación obsidiana"] = {
305722,
314909,
314911,
315098,
},
["[INTERNAL, DNT] Mana Plus"] = {
305725,
},
["[INTERNAL, DNT] Mana Minus"] = {
305726,
},
["Activar corriente de escarcha"] = {
305728,
},
["Activar ventilación de llamas"] = {
305733,
},
["Orientación"] = {
305745,
305746,
305748,
},
["Summon Lindie Springstock Guardian (DNT)"] = {
305750,
},
["Jabalina de la justicia"] = {
305752,
},
["Llevando jabalina"] = {
305753,
324308,
},
["Ping Lindie (DNT)"] = {
305754,
},
["Lindie Desummon (DNT)"] = {
305756,
},
["Sin piedad"] = {
305759,
350223,
442612,
442613,
444771,
472660,
},
["Ojo del Carcelero"] = {
305760,
336355,
347216,
348254,
348782,
348783,
351068,
},
["Crear antorcha de la vigilia"] = {
305761,
},
["Loyalist Override Aura [DNT]"] = {
305763,
},
["Crear estrella mortal"] = {
305764,
},
["Cerca del borde del puente"] = {
305770,
},
["Ambición"] = {
305772,
},
["Summon Darkmaul Plains Questgivers (DNT)"] = {
305776,
305777,
305778,
305779,
},
["Test Sound Frostbolt [DNT]"] = {
305783,
},
["Botas de cuero dragado enloquecedoras"] = {
305795,
},
["Botas de cuero dragado perturbadoras"] = {
305796,
},
["Leotardos de cuero dragado enloquecedores"] = {
305798,
},
["Leotardos de cuero dragado siniestros"] = {
305799,
},
["Grebas de petrascamas perturbadoras"] = {
305800,
},
["Botas de petrascamas siniestras"] = {
305801,
},
["Botas de petrascamas enloquecedoras"] = {
305802,
},
["Botas de petrascamas perturbadoras"] = {
305803,
},
["Leotardos de cuero dragado perturbadores"] = {
305804,
},
["Botas de cuero dragado siniestras"] = {
305805,
},
["Grebas de petrascamas enloquecedoras"] = {
305806,
},
["Grebas de petrascamas siniestras"] = {
305807,
},
["Al sur"] = {
305808,
305811,
},
["Al norte"] = {
305809,
},
["Viaje al sur"] = {
305812,
},
["Lanzamiento al revés al sur"] = {
305813,
},
["Boar Charge Convo (DNT)"] = {
305815,
},
["Yak de montar"] = {
305819,
305927,
},
["Cancelar yak de montar"] = {
305821,
305906,
305929,
306173,
},
["Resguardo de la muerte necrótico"] = {
305824,
305825,
305828,
305829,
305854,
306200,
},
["Cancel All Skeletal Army Spells (DNT)"] = {
305830,
},
["Echelon's Watchful Gaze [DNT]"] = {
305831,
},
["[DNT] Solar Beam"] = {
305834,
305878,
315386,
},
["Faja de osmenita siniestra"] = {
305838,
},
["Faja de osmenita enloquecedora"] = {
305839,
},
["Faja de osmenita perturbadora"] = {
305840,
},
["Musleras de osmenita siniestras"] = {
305841,
},
["Musleras de osmenita enloquecedoras"] = {
305842,
},
["Musleras de osmenita perturbadoras"] = {
305843,
},
["Destructor de aceromenta de Combatiente sobrenatural"] = {
305858,
305859,
305860,
},
["Descombobulador de Combatiente sobrenatural"] = {
305861,
305862,
305863,
},
["[DNT] Floating Journal"] = {
305865,
},
["Flagelo de panal"] = {
305867,
},
["[DNT] Solar Rays"] = {
305868,
},
["[DNT] Empowered"] = {
305869,
1240049,
1240050,
},
["Visual de estatua"] = {
305871,
316415,
},
["Fluido visceral"] = {
305872,
305875,
305892,
},
["[DNT] Ping Mirror Controller"] = {
305874,
},
["Control Location - Slow Remove"] = {
305876,
},
["Pelaje meloso"] = {
305877,
},
["[DNT] In Trigger"] = {
305879,
},
["[DNT] Lens Tracker"] = {
305883,
},
["[DNT] Objective Credit"] = {
305884,
306180,
306201,
307356,
307544,
307958,
308039,
308301,
312844,
312999,
313022,
313029,
313156,
313225,
313243,
313466,
313520,
313540,
314015,
314034,
314072,
314094,
314192,
315456,
315461,
315464,
315625,
315665,
315728,
316946,
317318,
317371,
317470,
317520,
317560,
317689,
321158,
},
["Cerrojo arcano"] = {
305885,
370678,
1293530,
},
["Reunion (DNT)"] = {
305893,
326678,
},
["Lanzamiento inverso de silla de montar 7"] = {
305895,
319663,
},
["[DNT] Credit - Statue Pushed"] = {
305896,
306903,
},
["Invocar a Drog"] = {
305899,
},
["Dragadores cerca"] = {
305903,
},
["Arrancando suturas"] = {
305904,
},
["Pisotón de Isquelión"] = {
305914,
},
["[DNT] Buried"] = {
305923,
305965,
305967,
305986,
315349,
},
["Piedra de pecados"] = {
305924,
},
["Lanzamiento inverso: Aura de montar"] = {
305925,
},
["[DNT] Summon Amathet Healer"] = {
305931,
},
["[DNT] Summon Amathet Melee"] = {
305932,
},
["[DNT] Summon Amathet Paladin"] = {
305933,
},
["Destrucción eficiente de alta temperatura"] = {
305935,
},
["Cetro de hechicería de Combatiente sobrenatural"] = {
305936,
305937,
305938,
},
["[DNT] Death Effect"] = {
305939,
},
["Gafas girapiñones primordiales"] = {
305940,
},
["Gafas girapiñones superiores"] = {
305941,
},
["Gafas girapiñones A-N0M-A-L1A"] = {
305942,
},
["Anteojos sintéticos primordiales"] = {
305943,
},
["Anteojos sintéticos superiores"] = {
305944,
},
["Anteojos sintéticos A-N0M-A-L1A"] = {
305945,
},
["Ópticas ortogonales primordiales"] = {
305946,
},
["Ópticas ortogonales superiores"] = {
305947,
},
["Ópticas ortogonales A-N0M-A-L1A"] = {
305948,
},
["Bifocales biónicos primordiales"] = {
305949,
},
["Bifocales biónicos superiores"] = {
305950,
},
["Bifocales biónicos A-N0M-A-L1A"] = {
305951,
},
["Vasija grabada de Combatiente sobrenatural"] = {
305952,
305953,
305954,
},
["Ping Chen to Ride Yak"] = {
305955,
},
["Ping Li Li to Ride Yak"] = {
305956,
},
["Ordenar a las invocaciones que monten"] = {
305957,
},
["Invocar a Rendle"] = {
305962,
318642,
},
["Arrojar cerveza"] = {
305963,
469694,
469695,
1238359,
},
["Romper cerveza"] = {
305964,
306599,
},
["Espacio aéreo protegido"] = {
305969,
},
["Autorización de vuelo"] = {
305970,
},
["Espiar Reflejo exacto objetivo"] = {
305972,
305998,
305999,
},
["¡Vergüenza! ¡Vergüenza! ¡Vergüenza!"] = {
305973,
},
["Toxina paralizante"] = {
305974,
},
["Vignette Triggered Conversation"] = {
305976,
305984,
305985,
306003,
306073,
},
["Dredgers are Near Clean Up"] = {
305979,
},
["Aro de ojo de leviatán incomparable"] = {
305980,
},
["Aro de ojo de leviatán activado"] = {
305981,
},
["Aro de ojo de leviatán desatado"] = {
305982,
},
["Marcar dragadores"] = {
305983,
},
["Reprimenda de la Acusadora"] = {
305987,
305988,
},
["Ping Dredgers 02"] = {
305989,
},
["Eavesdrop Target Visual"] = {
305990,
},
["Piedra de alquimista incomparable"] = {
305992,
},
["Piedra de alquimista activada"] = {
305993,
},
["Piedra de alquimista desatada"] = {
305994,
},
["Trap Visuals"] = {
306002,
},
["Marcar: Acechamiedos honrados"] = {
306006,
},
["Muñeco AdE"] = {
306007,
306072,
},
["[DNT] Ping Gems"] = {
306024,
},
["[DNT] Activated"] = {
306025,
},
["Lazo de alma"] = {
306026,
314102,
319770,
337466,
337601,
1252776,
1252777,
1252787,
1287685,
1287687,
1304032,
1304034,
1307130,
},
["[DNT] Gem Visual"] = {
306027,
},
["Escupir miel"] = {
306028,
},
["Leyendo piedra de pecados"] = {
306069,
306246,
306248,
306250,
306251,
310270,
310276,
310282,
310287,
310294,
310301,
310307,
319046,
319050,
},
["Sirvientes caídos: Inquisidor Gnshal"] = {
306075,
},
["Sirvientes caídos: Rexxar"] = {
306076,
},
["Deuda sin pagar"] = {
306077,
},
["NPC Hide (DNT)"] = {
306088,
306122,
},
["NPC Cancel Hide (DNT)"] = {
306089,
306123,
306155,
},
["Materiales de destrucción"] = {
306091,
},
["Llamar Vita"] = {
306092,
},
["Torment Visuals"] = {
306093,
},
["[DNT] Launch Quest"] = {
306094,
442338,
442351,
442354,
443365,
443367,
443368,
469570,
469571,
470001,
470002,
470003,
1228253,
1228255,
1228256,
1228257,
1228258,
1228259,
1228385,
1228387,
1228388,
1228389,
1228390,
1228391,
1228392,
1228393,
1228394,
1228395,
1228396,
1228397,
1228398,
1228399,
1228400,
1228401,
1228402,
1228403,
1228404,
1228405,
1228406,
1228407,
1228408,
1228409,
1228410,
1228411,
1228412,
1228413,
1228414,
1228415,
1228416,
1228417,
1228418,
1228419,
1228420,
1228421,
1228422,
1228423,
1228424,
1228425,
1228426,
1228427,
1228428,
1229085,
1229086,
1229087,
1229088,
1229089,
1229090,
1229091,
1229092,
1229093,
1229094,
1229095,
1229096,
1229097,
1229098,
1229099,
1229100,
1229101,
1229102,
1229103,
1229104,
1229105,
1229106,
1229107,
1229108,
1229109,
1229110,
1229111,
1229112,
1229113,
1229250,
1229251,
1229252,
1229253,
1229254,
1229257,
1229273,
1229277,
1229349,
1229351,
1229356,
1229357,
1229358,
1229359,
1229360,
1229361,
1235856,
1242651,
1242652,
1242653,
1242655,
1242656,
1242657,
1242658,
1242659,
1242660,
1242661,
1242663,
1252969,
1252970,
1252971,
1252972,
1301556,
1301557,
1301558,
1310048,
1310049,
1310050,
1310057,
1310063,
1310066,
1310067,
1310068,
1310069,
1318528,
1318530,
1318531,
1318533,
1318534,
1326877,
},
["Receive Necrotic Gems (DNT)"] = {
306096,
},
["Visual de Luz purificadora 2"] = {
306098,
},
["Visual de Luz purificadora 3"] = {
306099,
},
["Zephyr State (DNT)"] = {
306102,
},
["Atracción inevitable"] = {
306106,
},
["Ride Austin Huxworth (DNT)"] = {
306112,
},
["Riding Austin Huxworth (DNT)"] = {
306113,
},
["Cancel Austin Huxworth Vehicle (DNT)"] = {
306116,
},
["Mutación infecciosa"] = {
306121,
306775,
},
["Efecto de correr al cadáver"] = {
306124,
},
["Escoltar aspirante"] = {
306130,
},
["Armadura de personal X-52"] = {
306131,
307174,
313293,
313300,
313421,
313633,
313728,
},
["Kill Credit: Mogu Armies Surveyed"] = {
306134,
},
["Summon Meredy Huntswell (DNT)"] = {
306143,
},
["[DNT] Hauling"] = {
306144,
},
["Summon Austin Huxworth (DNT)"] = {
306145,
},
["[DNT] Check Gems"] = {
306147,
},
["[DNT] Scout Assignment"] = {
306148,
},
["Dracoleón a Cerrotajo"] = {
306151,
},
["Activar prueba D"] = {
306157,
},
["Encontrarse con Denathrius"] = {
306159,
315617,
},
["Luz resurrectora"] = {
306161,
},
["Rayo de reanimación"] = {
306162,
},
["Ghoul Attack (DNT)"] = {
306166,
},
["Remove Weapons (DNT)"] = {
306167,
},
["Extraer Vacío"] = {
306168,
},
["Llamar Vacío"] = {
306169,
429553,
},
["Volver a la puerta"] = {
306170,
306182,
306185,
},
["Invocar a Magni"] = {
306171,
306172,
},
["Ver conversación"] = {
306174,
306607,
},
["Tengo un jinete"] = {
306178,
},
["[DNT] Crystal Tracker"] = {
306179,
},
["Aura de presión"] = {
306181,
},
["Vacío desatado"] = {
306184,
426458,
426461,
426463,
426466,
447019,
1231933,
1231934,
},
["Portador de mente perdida"] = {
306186,
},
["[DNT] Credit - Power Crystal"] = {
306189,
},
["Aullido de dolor"] = {
306199,
},
["Azote de los orgullosos"] = {
306210,
306213,
307352,
},
["Teletransporte de cofre extra"] = {
306212,
306215,
306221,
306239,
},
["Viajando"] = {
306217,
413832,
418261,
418264,
424382,
1250026,
},
["Regreso a la vida"] = {
306218,
306232,
306237,
306244,
341279,
},
["Locura: Fallo crítico"] = {
306220,
},
["Error crítico"] = {
306222,
},
["Pase a las Tierras de las Sombras"] = {
306223,
306233,
306238,
306245,
341278,
},
["Conversación de introducción de Wrathion"] = {
306227,
},
["[DNT] Ping Prisoner"] = {
306235,
316382,
316933,
},
["Locura: Pies agostados"] = {
306241,
},
["Cerca del Inquisidor Sorin"] = {
306252,
},
["Cerca del Inquisidor Petre"] = {
306253,
},
["Cerca de la Inquisidora Otilia"] = {
306254,
},
["Pies agostados"] = {
306255,
306275,
313963,
315385,
},
["El Chambelán corre hacia la catedral"] = {
306262,
},
["[DNT] Barking"] = {
306264,
306265,
},
["Lord Chambelán vuela rápido"] = {
306267,
},
["[DNT] Prisoner Tracker"] = {
306270,
},
["[DNT] Spawn Boss"] = {
306271,
306558,
336120,
336130,
336131,
345707,
345708,
346457,
},
["Control Location - Boss Spawn"] = {
306274,
},
["[DNT] Kill Credit: Anima Collector 2"] = {
306276,
},
["Sacudirse el polen"] = {
306277,
306278,
},
["Exposición a la inestabilidad"] = {
306279,
},
["Red persistente"] = {
306280,
},
["Lightning Bolt (DNT)"] = {
306285,
},
["Teletransporte a Acusadora volando en la catedral"] = {
306286,
},
["Ritual prohibido"] = {
306290,
440306,
440324,
440326,
440606,
440679,
440680,
440754,
440913,
440914,
442238,
442239,
442253,
454778,
1282570,
1291717,
1291719,
1291720,
1291776,
1291866,
1291902,
1291903,
1292868,
1292871,
},
["[DNT] Kill Credit: Anima Collector 3"] = {
306291,
},
["[DNT] Kill Credit: Anima Collector 1"] = {
306292,
347626,
},
["Maná prohibido"] = {
306293,
306295,
306296,
306301,
310611,
312367,
315305,
315306,
},
["Borrar evacuación"] = {
306297,
},
["Cancelar Cambio de fase"] = {
306302,
},
["Ritual de la Acusadora"] = {
306303,
},
["Cosméticos de criatura de alma voraz"] = {
306307,
},
["Soul Flay Invisiblity Cosmetic"] = {
306309,
312233,
},
["Orbe de animateria"] = {
306316,
306318,
320582,
},
["Marcar: Maestro de la Caza Puñorruina"] = {
306320,
},
["Veneno de ctenízido"] = {
306321,
},
["Visual de haz"] = {
306326,
306331,
306332,
306333,
},
["Escoltando a la Acusadora"] = {
306329,
306330,
},
["Accuser Trap Visuals [DNT]"] = {
306335,
},
["See Sylvanas RTC Cutscene [ DNT]"] = {
306343,
},
["Summon Area Trigger"] = {
306345,
307889,
340777,
375272,
},
["Extracción de ánima"] = {
306346,
321250,
321254,
},
["Knockback Hint (DNT)"] = {
306357,
377541,
},
["Clamor del vacío"] = {
306365,
1239412,
1239413,
1239415,
1244497,
1244498,
1244500,
},
["Cancel: Escorting the Accuser"] = {
306367,
},
["Invocar animado descerebrado"] = {
306369,
},
["Locura: Cansancio visual"] = {
306370,
},
["Infusión de animateria"] = {
306373,
306416,
306490,
306492,
},
["Cansancio visual"] = {
306375,
309895,
309896,
309897,
309898,
},
["Acusadora entregada"] = {
306376,
},
["Cancel: Accuser Trap Visuals"] = {
306379,
},
["Final de animateria"] = {
306382,
},
["Ambient Pedestal Ping"] = {
306385,
},
["Magia consumida"] = {
306386,
306387,
},
["Generic - Eject All Player Passengers"] = {
306390,
},
["Invocar animado enfurecido"] = {
306401,
},
["OLD AURA [DNT]"] = {
306411,
},
["Locura: Desincronizado"] = {
306413,
},
["Razor Hill Army Client Scene Aura"] = {
306414,
},
["Nombrado y deshonrado"] = {
306415,
306428,
306429,
306430,
310367,
310368,
310369,
310370,
310371,
310372,
310373,
319045,
319048,
319051,
},
["Bound (DNT)"] = {
306417,
319104,
319171,
},
["Abierta"] = {
306420,
},
["Gruñidor Lobo Gélido"] = {
306421,
},
["Invocar animado desorientado"] = {
306422,
306518,
306561,
},
["Hiena de caravana"] = {
306423,
},
["[DNT] Start Conversation"] = {
306425,
331128,
331135,
331137,
331139,
332190,
347358,
362031,
363071,
369321,
372698,
374901,
382642,
391879,
398263,
401995,
407109,
408409,
420595,
422647,
422825,
431071,
431072,
431073,
431074,
431355,
432435,
433120,
433866,
433924,
434468,
434775,
439176,
446076,
448538,
448540,
450350,
450368,
470496,
473082,
1214527,
1223025,
1223102,
1226580,
1226699,
1226713,
1226716,
1226726,
1226826,
1227647,
1234268,
1235296,
1235759,
1237367,
1237657,
1238934,
1239246,
1239253,
1240139,
1242451,
1244545,
1245753,
1245754,
1248846,
1258487,
1285710,
1285761,
1285771,
1285782,
1285789,
1285796,
1285814,
1285831,
1285832,
1285841,
1285843,
1285848,
1291489,
1294013,
1295005,
1316380,
1317522,
1317523,
1317524,
1317525,
1317526,
1317527,
1317529,
1317530,
1317531,
1317532,
1317533,
1317534,
1317535,
1317536,
1317537,
1317538,
1317539,
1317571,
1317573,
1317575,
1317576,
1317577,
},
["Dulce etéreo"] = {
306426,
},
["Nuevo nombre de animateria"] = {
306437,
},
["Guía de los perdidos"] = {
306439,
306460,
306461,
306462,
},
["Meet with Sylvanas Credit [DNT]"] = {
306444,
},
["Lanzamiento de colmena"] = {
306445,
},
["Manto umbrío"] = {
306447,
306448,
},
["Miembro de Pacto de Bastión"] = {
306451,
},
["¡ABEEEEJAAAAS!"] = {
306459,
306463,
306467,
309571,
},
["Elixir de Miko Kakador"] = {
306464,
306468,
306472,
},
["Portador del mazo bendito"] = {
306469,
},
["Runa vantus: Wrathion, el Emperador negro"] = {
306475,
306498,
},
["Runa vantus: El profeta Skitra"] = {
306476,
306504,
},
["Runa vantus: Inquisidora oscura Xanesh"] = {
306477,
306503,
},
["Runa vantus: Mente de la colmena"] = {
306478,
306502,
},
["Runa vantus: Vexiona"] = {
306479,
306499,
},
["Runa vantus: Maut"] = {
306480,
306505,
},
["Runa vantus: Ny'alotha, la Ciudad Despierta"] = {
306481,
306482,
306483,
306506,
},
["Runa vantus: Shad'har el Insaciable"] = {
306484,
306501,
},
["Runa vantus: Drest'agath"] = {
306485,
306500,
},
["Restricción de acceso de Obelisco ritual"] = {
306493,
},
["Invocar obelisco ritual"] = {
306495,
},
["Cosmético - Abrir portal del Vacío"] = {
306510,
},
["Golpe pegajoso"] = {
306511,
306512,
306514,
},
["Aullido desamparado"] = {
306523,
},
["Suelas ardientes"] = {
306524,
},
["Llamada del alfa"] = {
306527,
},
["Liberar a Mobi"] = {
306528,
},
["Locura: Sombras acechadoras"] = {
306531,
},
["Sombras acechadoras"] = {
306532,
306545,
310173,
1279355,
},
["Arremetida espectral"] = {
306533,
306536,
306538,
},
["Descarga sombría"] = {
306534,
306537,
},
["Marcar a Mobi"] = {
306540,
306549,
306554,
},
["Doug Test - Enter Jailers Tower At Level X"] = {
306543,
},
["[DNT] Web Spinning"] = {
306547,
},
["Frenesí espumoso"] = {
306548,
},
["[DNT] Spider Tracker"] = {
306557,
},
["Speak with Lenara Credit [DNT]"] = {
306560,
},
["Bendición kyriana"] = {
306563,
306565,
346311,
351992,
},
["Purgando"] = {
306566,
},
["Retribución maldraxxi"] = {
306571,
306572,
},
["Dádiva de Ardenweald"] = {
306573,
306574,
},
["Gratitud de los Venthyr"] = {
306575,
306577,
},
["Cancelar invocación de yak"] = {
306580,
},
["Haz de portal del Vacío"] = {
306582,
},
["Una espada menos encima"] = {
306590,
},
["Cartera sangrienta"] = {
306591,
},
["Bolsa de botín de la naturaleza"] = {
306592,
},
["Monedero venthyriano"] = {
306593,
},
["Ofrenda de almas"] = {
306594,
342027,
},
["Desaparición de alma"] = {
306595,
309696,
},
["Armonizado"] = {
306596,
362426,
372195,
459158,
459924,
},
["Vacío inestable"] = {
306597,
306603,
306605,
306626,
306628,
306634,
306641,
316012,
316084,
316085,
316248,
1215163,
},
["[DNT] Remove Attunement"] = {
306598,
},
["Botas de Bellaton"] = {
306604,
},
["Llevando moco miscible"] = {
306606,
},
["Gancho de destripador"] = {
306609,
306610,
306611,
},
["Raíces del Árbol onírico"] = {
306615,
306623,
},
["Anillo de caos"] = {
306617,
306618,
306646,
},
["[DNT] Dark Sermon Cover"] = {
306619,
},
["[DNT] Dark Sermon 01"] = {
306620,
},
["[DNT] Dark Sermon 02"] = {
306621,
},
["[DNT] Dark Sermon 03"] = {
306622,
},
["[DNT] Talk to Aspirants: Neutral Response"] = {
306624,
},
["Cilicio de Denathrius"] = {
306625,
},
["Llevando pegote mefítico"] = {
306630,
},
["Escudo de serenidad"] = {
306633,
},
["Ira acumulada"] = {
306635,
},
["Llevando aceite viscoso"] = {
306636,
},
["Ráfaga de Vacío inestable"] = {
306637,
},
["Estanque mezclador"] = {
306640,
306664,
306665,
306666,
306728,
306737,
306741,
306742,
306744,
306781,
306782,
306783,
},
["Zambullida furiosa"] = {
306642,
306644,
},
["Charco del Vacío"] = {
306643,
1235206,
},
["Arrojar pegote mefítico"] = {
306648,
},
["Pantera agazapada"] = {
306652,
306672,
},
["Arrojar pegote miscible"] = {
306657,
},
["Arrojar aceite viscoso"] = {
306659,
},
["Emanación de alma"] = {
306660,
306662,
306670,
319811,
319812,
319813,
324109,
348131,
358189,
358190,
358191,
358192,
},
["Interacción con Orbe del Vacío"] = {
306663,
},
["Reflejo propio - Futuro"] = {
306675,
},
["Reflejo propio - Pasado"] = {
306676,
},
["Boxeo de sombra"] = {
306680,
},
["[DNT] Positive Ping"] = {
306681,
387749,
},
["[DNT] Neutral Ping"] = {
306683,
},
["Sirvientes caídos: Vez'okk el Despojado de Luz"] = {
306685,
},
["Reflejo propio - Imagen"] = {
306686,
306698,
307565,
},
["[UNUSED]Crush!"] = {
306689,
},
["¡Cargado!"] = {
306690,
401444,
},
["Miasma viviente"] = {
306692,
},
["Valle de la pureza"] = {
306701,
307065,
307066,
307081,
307609,
307740,
},
["Moco miscible"] = {
306713,
},
["Pegote mefítico"] = {
306719,
},
["[DNT] Digging Assignment"] = {
306720,
},
["[DNT] Guard Assignment"] = {
306721,
},
["Aceite viscoso"] = {
306722,
},
["[DNT] Armory Assignment"] = {
306723,
},
["[DNT] Medic Assignment"] = {
306724,
},
["Ebacuerno sanado"] = {
306725,
},
["Cancelar Ebacuerno sanado"] = {
306727,
},
["Potenciamiento de Vita"] = {
306732,
},
["Golpe terminal"] = {
306734,
315206,
},
["Cataclismo ardiente"] = {
306735,
306751,
306948,
306949,
306956,
},
["Aliento de lodo"] = {
306736,
},
["[DNT] Smash Door"] = {
306743,
},
["Montar la araña"] = {
306745,
},
["Exterminado"] = {
306746,
309860,
365423,
},
["Abandonar la araña"] = {
306747,
313121,
},
["Resplandor de borde"] = {
306753,
306754,
306755,
306757,
306759,
306760,
306761,
323806,
328196,
343487,
1264173,
},
["Crear mazo"] = {
306762,
},
["Aliento de la forja"] = {
306770,
},
["Guadaña descomunal"] = {
306772,
},
["Corrupción putrefacta"] = {
306776,
323171,
339262,
383599,
383602,
383603,
383766,
383768,
},
["De las llamas"] = {
306778,
},
["Temporary Teleport: Cathedral Interior [DNT]"] = {
306784,
},
["Aura de combate"] = {
306787,
306839,
},
["Temporary Teleport: Accuser's Chamber [DNT]"] = {
306790,
},
["Resultados inesperados"] = {
306791,
},
["Temporary Teleport: Cathedral Exterior [DNT]"] = {
306792,
},
["Inicio de combate"] = {
306793,
},
["Incitar corrupción"] = {
306796,
306855,
308090,
},
["Consumo vil"] = {
306802,
},
["T.Z.Z."] = {
306808,
},
["[DNT] Anima Collector Defender Aura"] = {
306809,
},
["Caldero esquelético"] = {
306810,
},
["Llevar vial"] = {
306812,
},
["Jared's Script Test Spell"] = {
306815,
},
["[UNUSED]Zapper Disintegration"] = {
306816,
},
["Ataque anulador"] = {
306819,
},
["Conversación con la Acusadora"] = {
306826,
},
["Decreto elíseo"] = {
306830,
307046,
312941,
327839,
339893,
339894,
394985,
440341,
},
["Lanzamiento de enjambre"] = {
306831,
306838,
},
["Cancel: Accuser Conversation"] = {
306832,
},
["Inicio de evento de combate"] = {
306835,
},
["Agresión temeraria"] = {
306844,
},
["[DNT] Pacify - Silence"] = {
306846,
},
["Concentrated Flame Cooldown (DNT)"] = {
306848,
},
["Llamar acechador chisporroteante"] = {
306865,
},
["Llamar al Cazador del Vacío"] = {
306866,
},
["Credit [DNT]"] = {
306868,
306869,
306871,
374759,
404502,
404969,
429905,
452774,
452782,
452784,
452938,
456892,
468293,
470326,
472388,
473271,
473273,
473275,
1215766,
1216054,
1220841,
1231817,
1252034,
1252035,
1252036,
1252037,
1252038,
1252039,
1252040,
1252041,
1252042,
1252043,
1252044,
1259068,
1296042,
1296071,
1296083,
1296084,
},
["Golpe de capacitancia"] = {
306870,
},
["Explosión electrostática"] = {
306875,
308864,
},
["Don del Vacío"] = {
306878,
306981,
306983,
306996,
307715,
307723,
310833,
1272847,
},
["Slug Jump"] = {
306879,
},
["Mantener ritual de invocación"] = {
306880,
},
["Recolector de ánima"] = {
306882,
324034,
327012,
332864,
336816,
},
["[DNT] Anima Collector"] = {
306885,
},
["Orgrimmar Army Client Scene Aura"] = {
306887,
},
["Locura: No mires"] = {
306888,
306889,
},
["No mires"] = {
306890,
},
["Cegado"] = {
306891,
},
["Drenar ánima"] = {
306892,
310984,
319572,
319573,
319574,
319728,
327658,
335856,
335859,
340701,
353988,
354230,
},
["[DNT][UNUSED] Area Trigger"] = {
306897,
},
["An Abyssal Opportunity - Quest Aura (DNT)"] = {
306906,
},
["[DNT] Condition Aura"] = {
306918,
324696,
324697,
},
["Sombras almamuertas"] = {
306919,
},
["[DNT] 8.2 Hotfix Fixing pacing mission tracking quest not being flagged in 8.1.5 Bug WOW8-107336"] = {
306925,
},
["Aliento umbrío"] = {
306928,
312528,
455838,
},
["Aliento burbujeante"] = {
306929,
312529,
},
["Aliento entrópico"] = {
306930,
312530,
},
["Manto nocivo"] = {
306931,
306932,
},
["Manto entrópico"] = {
306933,
306934,
},
["Anular color de barra de energía (Umbrío)"] = {
306943,
},
["Anular color de barra de energía (Burbujeo)"] = {
306944,
},
["Anular color de barra de energía (Entrópico)"] = {
306945,
},
["Escupitajo debilitante"] = {
306946,
306952,
306953,
307350,
307351,
307358,
307408,
450505,
472128,
},
["Phase B End"] = {
306947,
},
["Locura: Delirios oscuros"] = {
306954,
306955,
306960,
319653,
},
["Recién corrompido"] = {
306968,
},
["Don del Vacío (Registro de vehículo de jugador)"] = {
306970,
},
["Bomba de locura"] = {
306971,
306973,
306978,
316197,
417691,
417706,
},
["Don del Vacío (Mantener registros de vehículo de jugador)"] = {
306980,
},
["Bomba de demencia"] = {
306984,
306985,
306986,
307564,
316224,
},
["Membrana adaptable"] = {
306988,
306990,
307052,
316847,
316848,
},
["Fase B de recarga de energía"] = {
306998,
},
["Mirada escudriñadora"] = {
307001,
352172,
},
["Infiltrar"] = {
307002,
457883,
461166,
},
["Mantener adoración"] = {
307004,
},
["Arena Inbounds Marker"] = {
307005,
},
["Engendrar locura"] = {
307008,
307010,
307011,
307012,
},
["Estatua de warg de la muerte"] = {
307009,
},
["Locura ardiente"] = {
307013,
307056,
307085,
307086,
309733,
},
["Flujo piroclástico"] = {
307017,
},
["Corrupción del Vacío"] = {
307019,
313283,
316821,
316822,
427329,
427433,
427461,
430511,
449292,
464919,
471002,
471024,
1237906,
1239052,
1256268,
1262937,
},
["[DNT] Player Count Aura"] = {
307021,
307022,
307025,
370147,
370149,
370154,
410803,
410804,
410805,
414228,
414230,
414234,
415517,
415518,
415519,
415543,
415544,
415545,
},
["Potenciar Ashjra'kamas"] = {
307026,
},
["[DNT] Controller Periodic"] = {
307027,
410891,
415531,
415535,
432302,
},
["Configurar potencia al 100%"] = {
307028,
},
["Puerta oscura"] = {
307029,
307043,
307057,
},
["Charcos de lava"] = {
307031,
307053,
},
["Canyon Army Client Scene Aura"] = {
307032,
},
["Invocar cultista fanático"] = {
307034,
},
["Canyon Army Client Scene Aura Cancel"] = {
307036,
},
["Invocar cultista siniestro"] = {
307038,
},
["Invocar cultista hechizado"] = {
307039,
},
["Invocar cultista de voluntad férrea"] = {
307040,
},
["Antígeno adaptable"] = {
307042,
},
["Anticuerpo de pesadilla"] = {
307044,
},
["GGO - Test Beam Channel"] = {
307054,
},
["Masa regenerativa"] = {
307058,
},
["Crecimiento micelial"] = {
307059,
307060,
307061,
307062,
417725,
417731,
},
["Génesis quística"] = {
307063,
307064,
307826,
313118,
313119,
},
["GGO - Test - Spatial Rift"] = {
307067,
},
["GGO - Test - Spatial Rift - Cast"] = {
307068,
},
["Invocar acechador pétreo"] = {
307069,
},
["Síntesis"] = {
307071,
307079,
307080,
311018,
317423,
},
["GGO - Test - Void Blink"] = {
307072,
},
["Bolso de botín"] = {
307073,
},
["Poder de los elegidos"] = {
307075,
307116,
307141,
316009,
316745,
},
["Boya"] = {
307078,
},
["Mutilador siniestro"] = {
307082,
307084,
},
["Caldero eterno"] = {
307087,
307150,
307151,
307153,
307154,
307157,
},
["9.0 Professions - REUSE"] = {
307088,
307090,
307091,
},
["Explosión occipital"] = {
307089,
307092,
315878,
315891,
},
["Poción de agilidad espectral"] = {
307093,
307159,
},
["Poción de sombras endurecidas"] = {
307094,
307160,
},
["Poción de claridad espiritual"] = {
307095,
307161,
},
["Poción de intelecto espectral"] = {
307096,
307162,
},
["Poción de aguante espectral"] = {
307097,
307163,
},
["Poción de fuerza espectral"] = {
307098,
307164,
},
["Despertar de acechador pétreo"] = {
307099,
307226,
},
["Contraveneno espiritual"] = {
307100,
307165,
},
["Frasco de poder espectral"] = {
307101,
307185,
},
["Frasco de aguante espectral"] = {
307103,
},
["Faltriquera de alquimista"] = {
307105,
},
["9.0 Alchemy - Modified Crafting Reagent 02"] = {
307106,
},
["9.0 Alchemy - Modified Crafting Reagent 03"] = {
307107,
},
["9.0 Alchemy - Modified Crafting Reagent 04"] = {
307108,
},
["Acechador pétreo controlado"] = {
307113,
},
["Aceite de núcleo sombrío"] = {
307118,
320798,
321382,
},
["Aceite de embalsamador"] = {
307119,
321389,
321393,
321442,
321444,
},
["Estrella mortal molida"] = {
307120,
},
["Antorcha de la vigilia molida"] = {
307121,
},
["Viudalia molida"] = {
307122,
},
["Corraíz molida"] = {
307123,
},
["Gloria creciente molida"] = {
307124,
},
["Sombranoche molida"] = {
307125,
},
["Tentáculo cubierto de tumores"] = {
307130,
307131,
307178,
307228,
307259,
313130,
313131,
313418,
313419,
313564,
313618,
313619,
317344,
317348,
317356,
317484,
},
["Aprendiendo los secretos de N'Zoth"] = {
307132,
315104,
},
["Secretos de herrería de N'Zoth"] = {
307133,
},
["Secretos de ingeniería de N'Zoth"] = {
307134,
},
["Secretos de alquimia de N'Zoth"] = {
307135,
},
["Secretos de joyería de N'Zoth"] = {
307136,
},
["Secretos de peletería de N'Zoth"] = {
307137,
},
["Secretos de sastrería de N'Zoth"] = {
307138,
},
["General Draven Trigger 001"] = {
307139,
},
["Lingote de sombra fantasmal"] = {
307142,
307611,
},
["Piedra sombría"] = {
307143,
},
["Piedras a mena"] = {
307144,
},
["9.0 - Transmutar: 04"] = {
307145,
},
["9.0 - Transmutar: 05"] = {
307146,
},
["9.0 - Transmutar: 06"] = {
307147,
},
["9.0 - Transmutar: 07"] = {
307148,
},
["9.0 - Transmutar: 08"] = {
307149,
},
["Frasco eterno"] = {
307166,
},
["Jaula mental"] = {
307169,
},
["Aparición de reflejo exacto"] = {
307170,
},
["Enfoque del Vacío"] = {
307172,
307175,
307176,
307219,
307220,
307221,
},
["Sombrero elegante"] = {
307179,
},
["Tentáculo aterrador"] = {
307180,
},
["[DNT] Automaton Caravan"] = {
307182,
},
["Torre del Carcelero: Teletransporte al nivel 5"] = {
307184,
},
["Frasco espectral de aguante"] = {
307187,
},
["Torre del Carcelero: Teletransporte al nivel 10"] = {
307188,
},
["Torre del Carcelero: Teletransporte al nivel 15"] = {
307190,
},
["Torre del Carcelero: Teletransporte al nivel 20"] = {
307191,
},
["Poción de visión de las sombras"] = {
307196,
},
["Piedra de alquimia espiritual"] = {
307200,
},
["Control de mente de la colmena de Ka'zir"] = {
307201,
315889,
},
["Activar fallo de Mente de la colmena"] = {
307204,
},
["Exterminador crepuscular"] = {
307206,
307212,
307218,
307250,
310225,
310237,
310238,
315762,
},
["Falló la cancelación de dispersión de jefes"] = {
307210,
},
["Control de mente de la colmena de Tek'ris"] = {
307213,
315884,
},
["Stack Bosses Failure Prevention Dummy"] = {
307215,
},
["Resonancia psiónica"] = {
307217,
},
["General Draven Trigger 002"] = {
307229,
},
["General Draven Trigger 003"] = {
307230,
},
["Vacío resonante"] = {
307232,
307236,
317014,
317020,
317022,
317029,
318280,
318485,
318486,
1225878,
1225879,
1225880,
1225883,
1225886,
1225887,
1225889,
},
["Eco del Vacío"] = {
307233,
1239409,
1242996,
1243024,
1243026,
1245975,
},
["Aparición de sombra letal"] = {
307238,
316559,
},
["Despedida completa"] = {
307239,
},
["Arrebato de lodo"] = {
307240,
311849,
},
["Desertor de Nazjatar"] = {
307241,
},
["Desertor de Nazjatar - Rastreador de fragmentos"] = {
307242,
},
["Nazjatar Deserter"] = {
307243,
},
["World State Tracker"] = {
307244,
309017,
},
["Barril de éter"] = {
307252,
},
["Drenaje de cordura"] = {
307255,
},
["Saltajunglas de expedicionario"] = {
307256,
449833,
},
["Locura: Sanguinario"] = {
307257,
311344,
},
["Temor a la oscuridad"] = {
307261,
430823,
1266682,
},
["Surcadunas de expedicionario"] = {
307263,
},
["Rikki"] = {
307264,
},
["Hemorragia horrorosa"] = {
307270,
307290,
307293,
307299,
307306,
316866,
},
["Tirando"] = {
307271,
307840,
345892,
345964,
462615,
464746,
468294,
468295,
},
["Alma torturada encadenada"] = {
307272,
},
["Ojo inquieto"] = {
307273,
},
["Ojo acechador"] = {
307276,
307301,
},
["[DNT] Encroaching Shadows (Recently Targeted)"] = {
307280,
},
["Controlando el minabot 5000"] = {
307286,
},
["Reverse Cast Dummy Spell (Current Target)"] = {
307288,
},
["Establishing Connection"] = {
307294,
},
["Stonehead Pickup + Throw Outside (Reverse Cast)"] = {
307295,
},
["Stonehead Pickup + Throw Outside"] = {
307296,
},
["Calia visible"] = {
307298,
},
["Extracción de globo ocular terminada"] = {
307300,
},
["Evento de forestales"] = {
307302,
},
["Descarga de capacitancia"] = {
307303,
310121,
},
["Permanent Feign Death [DNT]"] = {
307309,
},
["Recorrido de la red"] = {
307310,
308356,
343935,
343936,
343938,
343939,
343940,
343941,
343945,
343946,
},
["Stonehead Pickup (Reverse Cast)"] = {
307321,
},
["Stonehead Pickup + Throw Inside (Reverse Cast)"] = {
307322,
307341,
},
["Stonehead Pickup + Throw Inside"] = {
307323,
307346,
},
["Stonehead Pickup + Hold (Reverse Cast)"] = {
307324,
},
["Stonehead Pickup + Hold"] = {
307325,
},
["Potenciado con ánima"] = {
307326,
},
["Expulsar ánima"] = {
307327,
307329,
308003,
324248,
324249,
},
["[DNT] Shadowy Dome State"] = {
307336,
},
["Lazo de alma: Nadjia, la Hojaniebla"] = {
307337,
345653,
},
["Interconectividad"] = {
307340,
312810,
},
["[DNT] Mending Amber"] = {
307342,
},
["Residuo sombrío"] = {
307343,
},
["Enloquecer"] = {
307345,
},
["Release Me (Outside)"] = {
307347,
307348,
343293,
},
["Conversación: Respuesta de capataz"] = {
307353,
307360,
},
["Tono enloquecedor"] = {
307354,
},
["[DNT] Credit - Mending Amber"] = {
307355,
},
["Cancel Conversation: Welcome"] = {
307362,
},
["Nadjia, la Hojaniebla, está cerca"] = {
307363,
},
["Invocar a Nadjia, la Hojaniebla"] = {
307364,
360338,
},
["Ping Messengers"] = {
307366,
},
["Lesser Aqir Dummy"] = {
307369,
},
["Tótem magnificador"] = {
307378,
},
["Cosmetic - ChannelCastOmni Breakable (Anima Orb)"] = {
307379,
},
["Absorción de insecto doble"] = {
307380,
},
["Poción de exorcismos potenciados"] = {
307381,
307494,
},
["Poción de fuego fantasma"] = {
307382,
307495,
},
["Poción de despertar divino"] = {
307383,
307496,
},
["Poción de fijación letal"] = {
307384,
307497,
},
["[DNT] Hive Tracker"] = {
307385,
},
["Forjando carta de condenación"] = {
307386,
},
["[DNT] Spawn Queen"] = {
307387,
},
["Magnificado"] = {
307391,
314785,
},
["Magnificación"] = {
307392,
},
["Release Me (Inside)"] = {
307394,
},
["Asalto malicioso"] = {
307396,
310298,
310311,
310315,
311267,
311268,
311269,
},
["9.0 Hearthstone Test"] = {
307397,
},
["¡Pierdes señal!"] = {
307398,
},
["Heridas de las sombras"] = {
307399,
310455,
314905,
314906,
315882,
},
["[DNT] TEMP: Elevator Skip - UP"] = {
307404,
},
["[DNT] TEMP: Elevator Skip - DOWN"] = {
307406,
},
["Expulsión emocional"] = {
307407,
307409,
},
["[DNT] Small Emotion Spawn"] = {
307412,
},
["[DNT] Big Emotion Spawn"] = {
307413,
},
["LUIS TEST - Enchant"] = {
307414,
},
["Prueba visual - Encantamiento - LIA"] = {
307418,
},
["Vuelo con Draka"] = {
307422,
332742,
},
["Poción de lucidez temporal"] = {
307423,
},
["Ensamblar mazo tonal"] = {
307426,
},
["[DNT] Kill Credit: Bell 01"] = {
307428,
},
["[DNT] Kill Credit: Bell 02"] = {
307429,
},
["[DNT] Kill Credit: Bell 03"] = {
307430,
},
["Fleshbeast Spawn In"] = {
307431,
},
["Tocando"] = {
307434,
308244,
316947,
317238,
327357,
327358,
327361,
345528,
},
["Invocar a Meerah"] = {
307437,
},
["Meerah está cerca"] = {
307439,
},
["Chispa radiante"] = {
307443,
307747,
312950,
314450,
376103,
376105,
440336,
},
["Proyección ilusoria"] = {
307445,
307725,
307861,
313349,
},
["Attach to Player [DNT]"] = {
307449,
364880,
365564,
365566,
},
["Invocación de habilidad Incineración 01"] = {
307450,
},
["Invocación de habilidad Incineración 02"] = {
307451,
},
["El Vacío desatado"] = {
307453,
307491,
307492,
},
["Vulnerabilidad a Chispa radiante"] = {
307454,
376104,
},
["Invocación de habilidad Cataclismo ardiente 01"] = {
307455,
},
["Invocación de habilidad Cataclismo ardiente 02"] = {
307456,
},
["Invocación de habilidad Fin de fase B"] = {
307457,
},
["Invocación de habilidad Inicio de fase B"] = {
307458,
},
["Carriage Ride Conversation"] = {
307459,
},
["Mata al jugador 01"] = {
307460,
},
["Consumir marca"] = {
307461,
},
["Mata al jugador 02"] = {
307462,
},
["Mata al jugador"] = {
307463,
329868,
329869,
329870,
331419,
331420,
331421,
333414,
333415,
333416,
},
["Kill Credit: Mark of the Amalgamated"] = {
307466,
},
["[DNT] Dark Beer Bubbles"] = {
307468,
},
["Aplastar y disolver cubierta"] = {
307469,
},
["Dragando"] = {
307474,
307934,
324206,
324216,
329902,
337703,
337872,
337906,
337908,
},
["Chismes de logros"] = {
307475,
},
["Sostener vehículo de dragador"] = {
307477,
},
["Sosteniendo dragador"] = {
307479,
307926,
},
["Arrojar dragador"] = {
307480,
},
["Arrojar botón"] = {
307481,
},
["Alterac Valley Mob Scaling Aura"] = {
307483,
},
["[DNT] Decal + Spawn"] = {
307484,
},
["Limpiar campanilla"] = {
307486,
},
["Aura de Carnada viva"] = {
307487,
},
["Aumento periódico de velocidad de Carnada viva"] = {
307489,
},
["El séquito de Theotar"] = {
307508,
309026,
},
["Sanity Lost [DNT]"] = {
307509,
},
["Vulnerable a la Luz"] = {
307511,
324682,
},
["Un velo de oscuridad"] = {
307512,
382507,
},
["Abrumado por la Luz"] = {
307513,
},
["Aprovechamiento de materiales"] = {
307515,
},
["Maestría en mesura"] = {
307517,
},
["Cazador de visión"] = {
307518,
312562,
312583,
312585,
},
["Vista clara"] = {
307519,
312628,
312629,
472238,
472246,
472248,
},
["Cartografía de la visión"] = {
307520,
},
["Reorganización de visión"] = {
307525,
},
["Manual de operación de orbes"] = {
307527,
470990,
},
["[DNT] Self Periodic Stun"] = {
307534,
319744,
},
["Canalización de ánima"] = {
307535,
},
["[DNT] Noodle Cart"] = {
307536,
},
["[DNT] Broken Cart"] = {
307538,
},
["Conversation Blocker: Dark Start [DNT]"] = {
307539,
344777,
376628,
},
["Conversation Blocker: Dark End [DNT]"] = {
307541,
},
["Conversation Blocker: Light Start [DNT]"] = {
307542,
},
["Conversation Blocker: Light End [DNT]"] = {
307543,
},
["Invocación: Atiborrador devorador"] = {
307548,
},
["Invocación: Amenazas de dragadores [Venthyr]"] = {
307549,
},
["Remove All Sanity Aura Stacks [DNT]"] = {
307550,
},
["Seleccionar visión"] = {
307551,
},
["Status: 75% Sanity [DNT]"] = {
307554,
},
["Status: 50% Sanity [DNT]"] = {
307555,
},
["Status: 25% Sanity [DNT]"] = {
307556,
},
["Status: 0% Sanity [DNT]"] = {
307557,
},
["Carne de N'Zoth"] = {
307558,
},
["Sangre ácida"] = {
307560,
307561,
313671,
313676,
},
["Presencia de N'Zoth"] = {
307562,
307563,
},
["Atacar enemigos más cercanos"] = {
307568,
},
["Abrir puerta con cerradura"] = {
307570,
},
["Permanent Feign Death (SitGround Anim Kit)"] = {
307573,
},
["Invocación: Vándalo de charco de fango"] = {
307578,
337460,
},
["Absorción de don de jefe"] = {
307579,
},
["Dismiss Pronk [DNT]"] = {
307580,
},
["[DNT] Generic - Kyrian Beam"] = {
307584,
},
["[DNT] Reverse Missile"] = {
307585,
342685,
356396,
1266046,
1266047,
},
["Abismo devorado"] = {
307586,
307839,
309853,
310028,
310117,
315291,
},
["[DNT] Energize Taplist: Minus Mob"] = {
307590,
},
["Botín de la arboleda"] = {
307595,
},
["Jardín tupido"] = {
307597,
},
["Arboleda calada de sol"] = {
307598,
307602,
},
["Llamar enjambre de escarabajos"] = {
307599,
},
["[DNT] Ping Dredger"] = {
307600,
},
["Llamar enjambre volador - Grupo 1"] = {
307601,
},
["Catch - Hold"] = {
307604,
378806,
},
["Follaje oscurecedor"] = {
307605,
307612,
},
["Catch - Wait"] = {
307606,
378802,
},
["Inside Carapace (P2-P3)"] = {
307607,
},
["Catch - Search"] = {
307614,
378817,
},
["Inside Carapace (P4)"] = {
307617,
},
["Modificador de velocidad de montura: Montura voladora legendaria"] = {
307619,
},
["Modificador de velocidad de montura: Montura voladora épica"] = {
307620,
},
["Modificador de velocidad de montura: Montura voladora estándar"] = {
307621,
},
["Modificador de velocidad de montura: Montura terrestre épica"] = {
307622,
},
["Modificador de velocidad de montura: Montura terrestre estándar"] = {
307623,
},
["[DNT] Ping Dredgers Objective Complete"] = {
307624,
307924,
},
["Ascensión fanática"] = {
307625,
307729,
310826,
},
["Invocar escolta venthyriano"] = {
307626,
307627,
},
["Catch - Throwing"] = {
307628,
378822,
},
["Invocar escolta feérico"] = {
307629,
307630,
},
["Invocar escolta de necroseñor"] = {
307633,
307634,
},
["Evolución acelerada"] = {
307635,
307636,
307637,
308227,
},
["Corazón de las Tinieblas"] = {
307639,
307645,
316101,
317137,
},
["Quest - Self Stun (2 sec, Hidden)"] = {
307640,
},
["Catch - Impact"] = {
307643,
378823,
},
["Sabiduría y furia"] = {
307647,
307652,
},
["Engaste de eletio"] = {
307648,
},
["9.0 Blacksmithing - Crafted Reagent 03"] = {
307649,
},
["9.0 Blacksmithing - Crafted Reagent 04"] = {
307650,
},
["Sylbranquias"] = {
307654,
},
["Aletanduin"] = {
307655,
},
["Abrazo de la sabiduría"] = {
307660,
},
["Árbol generoso"] = {
307661,
307662,
},
["Coraza ceremoniosa"] = {
307663,
},
["Escarpes ceremoniosos"] = {
307664,
},
["Guanteletes ceremoniosos"] = {
307665,
},
["Yelmo ceremonioso"] = {
307666,
},
["Grebas ceremoniosas"] = {
307667,
},
["Espaldares ceremoniosos"] = {
307668,
},
["Guardarrenes ceremonioso"] = {
307669,
},
["Guardabrazos ceremoniosos"] = {
307670,
},
["Escudo ceremonioso"] = {
307671,
},
["Hacha ceremoniosa"] = {
307672,
},
["Furia abrumadora"] = {
307673,
374037,
382767,
},
["Maza ceremoniosa"] = {
307674,
},
["Estoque ceremonioso"] = {
307675,
},
["Segadora ceremoniosa"] = {
307676,
},
["Machacador ceremonioso"] = {
307677,
},
["Mandoble ceremonioso"] = {
307678,
},
["Hoja ceremoniosa"] = {
307679,
},
["Faca ceremoniosa"] = {
307680,
},
["Lanza ceremoniosa"] = {
307681,
},
["Guja de guerra ceremoniosa"] = {
307682,
},
["[DNT] Inactive"] = {
307693,
},
["Guardabrazos de sombra fantasmal"] = {
307705,
332006,
332041,
338976,
},
["Guardarrenes de sombra fantasmal"] = {
307706,
332007,
332042,
338975,
},
["Espaldares de sombra fantasmal"] = {
307707,
332008,
332043,
338974,
},
["Grebas de sombra fantasmal"] = {
307708,
332009,
332044,
338972,
},
["Yelmo de sombra fantasmal"] = {
307709,
332010,
332045,
338971,
},
["Guanteletes de sombra fantasmal"] = {
307710,
332011,
332046,
338970,
},
["Escarpes de sombra fantasmal"] = {
307711,
332012,
332047,
338969,
},
["Coraza de sombra fantasmal"] = {
307712,
332013,
332048,
338968,
},
["Ilusión del profeta"] = {
307713,
307714,
307788,
},
["Piedra de afilar porosa"] = {
307717,
},
["Piedra de afilar sombreada"] = {
307718,
},
["Contrapeso poroso"] = {
307719,
},
["Contrapeso sombreado"] = {
307720,
},
["Llave maestra de lestrita"] = {
307721,
346245,
},
["Ayuda de la banda"] = {
307726,
},
["Champimante"] = {
307727,
343009,
},
["[DNT] Summon Amber-Mender"] = {
307728,
},
["Barrera de mareas"] = {
307731,
307748,
},
["Start Conversation [DNT]"] = {
307734,
374187,
374240,
374279,
375003,
375290,
375780,
376407,
376689,
382943,
398579,
399991,
403004,
418797,
419394,
419439,
419550,
422406,
433479,
433480,
436083,
439080,
439140,
439145,
453353,
453851,
454217,
},
["Force Cast: Max Sanity Lost Auras [DNT]"] = {
307735,
},
["Max Sanity Lost Auras [DNT]"] = {
307736,
},
["Vientos de Bastión"] = {
307738,
},
["[DNT] Summon Warrior"] = {
307739,
},
["Ordenar a la arboleda"] = {
307741,
},
["Alivio de ámbar"] = {
307742,
},
["Teleport Behind Target [DNT]"] = {
307745,
390557,
396357,
},
["Nadjia, la Hojaniebla"] = {
307749,
307755,
},
["[DNT] Transition to Top Temple"] = {
307750,
307751,
307752,
307754,
},
["Mantenimiento de la red"] = {
307753,
},
["Fijarse en Tanque"] = {
307756,
},
["Haz de raíz de champiñón"] = {
307757,
},
["Kill Credit: Black Obelisk"] = {
307758,
},
["[DNT] Force Cast: Ping Location"] = {
307762,
},
["Purificación abrasadora"] = {
307763,
},
["Recuerdos presentes"] = {
307764,
},
["[DNT] Ping Cosmetic Spawns"] = {
307766,
},
["Foco de la multitud"] = {
307767,
307782,
},
["Marca de Saffy"] = {
307768,
},
["Con desconcierto"] = {
307769,
},
["Focos del escenario"] = {
307770,
},
["Aniquilación estigia"] = {
307773,
308044,
347224,
},
["[DNT] Purity Area Trigger"] = {
307774,
},
["Play RTC: Fairy Theft"] = {
307777,
307778,
320758,
},
["[DNT] Ping All Cosmetic Spawns"] = {
307779,
},
["Ahora duerme"] = {
307780,
307781,
},
["Cadáver recuperable"] = {
307787,
307789,
327021,
},
["Porrazo espiritual"] = {
307790,
},
["Anulación de nombre: Salón del Duque demente"] = {
307791,
},
["Introducción de logros"] = {
307792,
},
["Marcar defensores"] = {
307794,
},
["Buscar jugadores con vida"] = {
307796,
320187,
337075,
},
["Fragmento de Arconte"] = {
307797,
307804,
307824,
307830,
308015,
},
["Display"] = {
307798,
},
["Espíritu drenado"] = {
307800,
},
["Fragmento de Arconte - Arrastrar polvo"] = {
307801,
},
["Teletransporte: Cima del Trueno"] = {
307802,
},
["Immune Silence/Pacify/No Actions [DNT]"] = {
307813,
},
["Esfera oscurecedora"] = {
307814,
},
["Cancel Chamber Conversations"] = {
307815,
},
["Fragmento de Arconte - Aportar"] = {
307816,
307825,
},
["Maw Cosmetic Aura"] = {
307823,
},
["Fragmento de Arconte - Salto"] = {
307827,
},
["Corrupción del Vacío potenciada"] = {
307828,
},
["Fragmento de Arconte - Explosión"] = {
307829,
345647,
},
["Sirviente de N'Zoth"] = {
307832,
308996,
313172,
316577,
316587,
},
["Sin bailar"] = {
307833,
},
["EotJ: Add Points (100)"] = {
307834,
},
["EotJ: Add Points (200)"] = {
307836,
},
["EotJ: Add Points (300)"] = {
307838,
},
["Outside Carapace (P1)"] = {
307857,
321631,
321632,
},
["Devorar espíritu"] = {
307859,
387821,
387823,
388449,
},
["Marcar anfitriones"] = {
307862,
},
["Terremoto mental"] = {
307864,
},
["Lanza de Bastión"] = {
307865,
307871,
307954,
307961,
307963,
312957,
324497,
324499,
324500,
440331,
},
["Ayuda temporal"] = {
307886,
},
["Herido de gravedad"] = {
307887,
431918,
},
["Kill Credit: Spirit Drinker"] = {
307888,
},
["[DNT] Ping Pandaren"] = {
307891,
312436,
},
["Hearthstone - Ethereal - TEST"] = {
307896,
},
["Mazo usado"] = {
307898,
},
["Cosmetic Phase"] = {
307899,
326167,
},
["Summon Tubbins [DNT]"] = {
307901,
309011,
309034,
324584,
},
["Gubín y Tubín"] = {
307902,
309009,
309033,
},
["Kill Credit: Threat Objective"] = {
307903,
},
["Cadenas opresivas"] = {
307909,
},
["Mine-Bot 5000 Self Destruct 02 - Explosion Visual [DNT]"] = {
307910,
},
["Cuerno de alarma"] = {
307912,
},
["Throw Frond [DNT]"] = {
307913,
344771,
404508,
},
["Kill Credit: Arrived at Dying Tree"] = {
307915,
},
["Play RTC: Dying Tree Arrival"] = {
307916,
307917,
},
["Llevando fronda fragante a la fuerza"] = {
307920,
},
["Cancel Hivemind Area Triggers"] = {
307925,
},
["Visectus - Buscar enemigos"] = {
307928,
},
["Fragmento de Arconte - Engendrar enemigos"] = {
307929,
},
["Permavermis embrujado"] = {
307932,
},
["Dragador estático"] = {
307933,
},
["Kill Credit: Fronds"] = {
307935,
},
["Trituración de psiquis"] = {
307937,
307950,
307952,
307955,
308063,
308065,
308066,
309680,
313276,
418238,
418240,
418241,
},
["Kill Credit: Gravel"] = {
307938,
},
["Kill Credit: Shroom"] = {
307939,
},
["Kill Credit: Root"] = {
307940,
},
["Kill Credit: Thorn"] = {
307941,
},
["Erupción umbría"] = {
307943,
307944,
307945,
308157,
446404,
1215842,
1269668,
1269677,
1269679,
1272130,
},
["Enviar evento periódico"] = {
307946,
},
["Llevando gravilla de tumba"] = {
307947,
},
["Throw Gravel [DNT]"] = {
307948,
344772,
},
["Llevando un lobo"] = {
307949,
},
["Activar faro"] = {
307953,
},
["Lago de las alucinaciones"] = {
307957,
},
["Invocar aprisionador cosido con carne"] = {
307960,
},
["Reconectado"] = {
307965,
324869,
},
["Explosión anuladora"] = {
307966,
307968,
},
["[DNT] Credit - Object Broken"] = {
307973,
},
["Throw Shroom [DNT]"] = {
307975,
344774,
},
["Llevando hongostado picante"] = {
307976,
},
["Invocar horror con suturas metálicas"] = {
307979,
},
["Throw Root [DNT]"] = {
307980,
344773,
},
["Llevando raíz de lumiluz"] = {
307981,
},
["Throw Thorn [DNT]"] = {
307982,
344775,
},
["Llevando matorral complicado"] = {
307983,
},
["Restaurar ánima"] = {
308004,
308019,
},
["Conjunto: Equipo de batalla de valor"] = {
308006,
},
["Conjunto: Vestiduras Calígine"] = {
308007,
},
["Conjunto: Los elementos"] = {
308008,
},
["Conjunto: Armadura de arte sombrío"] = {
308009,
},
["Conjunto: Vestimentas del devoto"] = {
308010,
},
["Conjunto: Armadura Forjaluz"] = {
308011,
},
["Conjunto: Atavío de magister"] = {
308012,
},
["Conjunto: Armadura de acechabestias"] = {
308013,
},
["Conjunto: Vestiduras de Corazón Salvaje"] = {
308014,
},
["Anomalía de ánima"] = {
308016,
308041,
},
["[DNT] Encased"] = {
308017,
},
["Caparazón agrietado"] = {
308018,
308028,
1279516,
1280275,
},
["Documentos capturados"] = {
308022,
},
["Localizador de resonancia"] = {
308023,
},
["Derrame burbujeante"] = {
308025,
308149,
314735,
314736,
315885,
315886,
315888,
},
["[DNT] Klaxxi Mind Meld"] = {
308031,
},
["[DNT] Klaxxi Mind Meld Sonic Missile"] = {
308032,
},
["[DNT] Klaxxi Mind Meld Periodic"] = {
308033,
},
["Fragmento de Arconte - Misil brillante"] = {
308034,
},
["Esencia de Vita"] = {
308035,
},
["Reformar huesos"] = {
308037,
308057,
},
["Cosmetic - Beer Beam Channel (Dredger Formation)"] = {
308045,
},
["Invocar a Corl"] = {
308047,
308048,
},
["Llevando tetera"] = {
308049,
},
["Calmar a Corl"] = {
308050,
},
["Maldraxxus - Build an Abom - Tracking Progress Aura"] = {
308051,
},
["Brutín"] = {
308052,
308053,
308054,
},
["Infestación aqir"] = {
308056,
308058,
},
["Llamar maestro"] = {
308060,
},
["Visual de Lanza de Bastión"] = {
308062,
},
["Vermizo de ánima"] = {
308067,
},
["Ataque del maestro"] = {
308068,
308084,
},
["Invocar a Hanrax Hug'oth"] = {
308069,
308070,
},
["Esparcimiento de esporas"] = {
308071,
},
["Flagelo severo"] = {
308073,
},
["Ruiditos, la chillona"] = {
308078,
},
["Sombras infusoras"] = {
308080,
309785,
},
["Aplicar disfraz"] = {
308081,
},
["Pelota de playa"] = {
308082,
308102,
},
["Infusión sombría"] = {
308083,
440626,
1277554,
1293968,
1298490,
},
["Cancel: Gubbins and Tubbins"] = {
308085,
},
["Cancel All Tea Auras"] = {
308086,
},
["Yun, el Suertudo"] = {
308087,
},
["Obelisco negro"] = {
308091,
},
["Evento de oleada"] = {
308092,
},
["Calor abrasador"] = {
308094,
315497,
318359,
326332,
390416,
390417,
391251,
391257,
408639,
408640,
408839,
408851,
410676,
411400,
451898,
},
["Infierno aplastante"] = {
308095,
308096,
308097,
308098,
},
["Pelota de la sabiduría"] = {
308109,
},
["¡Brutín bebe!"] = {
308113,
},
["Beber mugre"] = {
308114,
308117,
},
["En el charco de dragador"] = {
308115,
},
["Alma kyriana"] = {
308116,
},
["Calavera en la cabeza"] = {
308119,
},
["Patear pelota de la sabiduría"] = {
308120,
},
["Invocar salvador - Lobo fantasmal"] = {
308121,
308122,
},
["Arrastrando una vaina"] = {
308125,
},
["Destruir champiñones"] = {
308126,
},
["Invocar salvador - Fauno"] = {
308127,
308128,
},
["Llevando vaina"] = {
308129,
309758,
309764,
309765,
327928,
352988,
353381,
},
["Agregar cartílago reforzado"] = {
308133,
308344,
},
["Añadir suturas entumecedoras de acero"] = {
308134,
308345,
},
["Agregar hueso inscrito con runas"] = {
308135,
308347,
},
["Invocación de Retrospectro"] = {
308144,
308145,
},
["Vínculo con la Luz"] = {
308165,
},
["Acumulación entrópica"] = {
308167,
308169,
308173,
308177,
},
["Mask Vendor Quest Complete"] = {
308180,
},
["Añublo corrupto"] = {
308181,
308265,
},
["Meditate Cosmetic"] = {
308191,
},
["Piropiedra perdida"] = {
308197,
},
["Harapos sombriformes"] = {
308202,
},
["15.º aniversario de WoW"] = {
308212,
},
["Ender Visual"] = {
308213,
},
["Globos de aniversario rojos"] = {
308217,
},
["Globos de aniversario azules"] = {
308218,
},
["Broche afilado"] = {
308219,
},
["El rescate comienza"] = {
308220,
},
["Cartílago reforzado - Visual"] = {
308223,
},
["Activar Quitar cartílago reforzado"] = {
308224,
},
["Activar Quitar suturas entumecedoras de acero"] = {
308225,
},
["Activar Quitar hueso inscrito con runas"] = {
308226,
},
["Visual de suturas entumecedoras de acero"] = {
308230,
},
["Hueso inscrito con runas - Visual"] = {
308231,
},
["Arrojar cartílago reforzado"] = {
308232,
},
["Arrojar suturas entumecedoras de acero"] = {
308233,
},
["Arrojar hueso inscrito con runas"] = {
308234,
},
["Observando recuerdos..."] = {
308235,
},
["Capa del Pacto"] = {
308237,
308238,
},
["Contemplar el pasado"] = {
308239,
308243,
320547,
345527,
},
["Vaciar carreta de vainas"] = {
308240,
},
["GOOOOOOOOOOOOLLLLLLLLLLLLLLLLL"] = {
308241,
},
["Teletransporte: Fuerte Elíseo"] = {
308242,
},
["Rebeldes en el camino - Aceptar misión"] = {
308246,
313219,
},
["Invocar al Tarragrue"] = {
308251,
308252,
},
["Autocorrección"] = {
308253,
},
["Maldraxxus - Event - Hanarx - Comment Aura"] = {
308257,
},
["Carreta de vainas llena"] = {
308261,
},
["Invocar a Messana"] = {
308263,
308264,
},
["Erupción de añublo"] = {
308266,
308271,
308275,
308305,
},
["Destruir clavija"] = {
308267,
},
["Envuelto en sombras"] = {
308268,
308351,
1308499,
},
["Capa de Ve'nari"] = {
308270,
345014,
345015,
350923,
},
["Hojarruna antigua"] = {
308272,
308273,
},
["Cuchillo de runas antiguo"] = {
308274,
308276,
336552,
},
["Esporas enredadoras"] = {
308277,
325094,
},
["Cielo oscurecido"] = {
308278,
308286,
308287,
308288,
458416,
458417,
458418,
458419,
1234044,
1234047,
1234049,
1234050,
1234051,
1234052,
1236294,
1244354,
},
["Agregar piel de abominación"] = {
308281,
308331,
},
["Cápsula vital"] = {
308282,
},
["Bastón de runas antiguo"] = {
308283,
308285,
},
["Lanzamiento de pelota de playa (otro, lento)"] = {
308291,
},
["Conversación - Descubrimiento de Xem'altan"] = {
308292,
},
["Activar Recoger piel"] = {
308293,
},
["Abomination Skin - Visual"] = {
308294,
},
["[DNT] Wait 2 Seconds then Phase Shift"] = {
308297,
308298,
},
["Volea"] = {
308299,
},
["[DNT] Knockback Trigger"] = {
308300,
334185,
334186,
},
["[DNT] Running a Muck Clean Up"] = {
308302,
},
["[DNT] Destroy Visual"] = {
308304,
},
["Summon Imps (Summon)"] = {
308309,
},
["Invocar demonios"] = {
308310,
},
["Práctica de desafío contrarreloj"] = {
308312,
},
["Cuero reforzado con acero elegido"] = {
308314,
},
["Disolución de fuego"] = {
308318,
},
["Agregar cabeza de abominación"] = {
308326,
308330,
},
["Alma intrépida elegida"] = {
308327,
},
["Activar Recoger cabeza"] = {
308328,
},
["Elegir cartílago reforzado"] = {
308332,
},
["Elegir suturas entumecedoras de acero"] = {
308333,
},
["Elegir hueso inscrito con runas"] = {
308334,
},
["Aliento ionizado"] = {
308335,
308336,
},
["Restauración - Hechizo de refugio"] = {
308338,
},
["Captura de pelota de playa"] = {
308343,
},
["Forja de esencias"] = {
308348,
308362,
308364,
308379,
308382,
308383,
308384,
},
["Vara de éter"] = {
308350,
308999,
},
["Ráfaga cargada"] = {
308352,
313930,
377765,
},
["Evento - Abominación"] = {
308353,
},
["Ímpetu de crecimiento"] = {
308358,
319366,
347526,
347527,
350692,
408303,
},
["Tormento agonizante"] = {
308366,
},
["Aqir Drone Spawn Visuals"] = {
308367,
},
["Invocar ratas"] = {
308368,
308371,
308376,
},
["Margarita"] = {
308369,
311796,
},
["Abandonar la red"] = {
308372,
343937,
},
["Regeneración aberrante"] = {
308373,
308456,
},
["Conversación de vuelo"] = {
308374,
},
["Icor imbuido por el Vacío"] = {
308377,
310670,
310964,
310968,
317989,
317990,
},
["Telaraña abisal"] = {
308385,
308592,
},
["Romper grilletes"] = {
308386,
308387,
},
["Ráfaga de ánima"] = {
308388,
319457,
337210,
339450,
346377,
},
["Eliminar una acumulación de Maldraxxus - Crear una abominación - Seguimiento de progreso"] = {
308389,
},
["Agregar suturas tirantes"] = {
308391,
308572,
},
["Costura terminada"] = {
308392,
},
["Práctica de desafíos contrarreloj"] = {
308393,
},
["Pulling Stitches Beam"] = {
308394,
},
["Compilando recuerdo..."] = {
308396,
},
["Costillas marinadas con azúcar y mantequilla"] = {
308397,
},
["Prueba de Luis - Encantamiento - Visual de base"] = {
308398,
},
["Suflé espinoso con papas fritas"] = {
308400,
},
["Salto entrópico"] = {
308401,
308406,
308408,
},
["Festín sorprendentemente sabroso"] = {
308402,
308458,
},
["Festín de hedonismo glotón"] = {
308403,
308462,
},
["Estofado de macabí y canela"] = {
308404,
},
["Gelatina de corona de costillas tenebrosas asadas"] = {
308405,
},
["Galletas con caviar"] = {
308410,
},
["Pastelitos de seriola acaramelada"] = {
308411,
},
["Pastelillos de manzana carnosos"] = {
308412,
},
["Ravioles iridiscentes con salsa de manzana."] = {
308413,
},
["Batido de carne al escabeche"] = {
308414,
},
["Pudín de banana y ternera"] = {
308415,
},
["Sabuesos silenciosos"] = {
308416,
},
["Tiras de serafín"] = {
308417,
},
["Pata braseada"] = {
308419,
},
["Macabí frito"] = {
308420,
},
["Salchichas de branquiplateado dulces"] = {
308425,
},
["Filete à la mode"] = {
308426,
},
["Espadas corruptas por el Vacío"] = {
308432,
308438,
},
["Cruce a Los Tallos"] = {
308436,
},
["Cruce a El Anillo"] = {
308437,
},
["[DNT] Credit: Objective 15"] = {
308441,
},
["Teleport To Target Unit[DNT]"] = {
308447,
},
["Golpe de falla"] = {
308448,
308449,
308481,
308484,
308497,
308508,
},
["Protocolo de restauración"] = {
308451,
308453,
308485,
393430,
393561,
},
["Elegir los brazos"] = {
308461,
},
["Activar Recoger brazo"] = {
308464,
},
["Templando"] = {
308468,
},
["Estallido entrópico"] = {
308470,
},
["Ascuas de fogón"] = {
308471,
308483,
},
["Esparciendo..."] = {
308472,
},
["Agregar brazos de abominación"] = {
308473,
308477,
},
["Llamas vigorizantes"] = {
308478,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead01)"] = {
308479,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead02)"] = {
308480,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead03)"] = {
308482,
},
["Lluvia de sombras"] = {
308490,
1252555,
1252715,
1252886,
1252887,
},
["Flecha resonante"] = {
308491,
308495,
308498,
312947,
314559,
},
["Sentry In Range [DNT]"] = {
308492,
},
["Sombras inestables"] = {
308499,
308502,
308527,
422732,
},
["Explosión potenciada"] = {
308500,
},
["Reverse Cast: Missile Shot [DNT]"] = {
308501,
},
["Absorción de daño oculta"] = {
308503,
},
["Piel de pollo"] = {
308528,
},
["Kill Credit: Fragment Collected"] = {
308551,
319846,
319847,
},
["Scene (DNT)"] = {
308560,
374268,
374337,
374354,
374359,
375019,
377274,
377528,
385836,
392476,
392925,
457958,
467578,
468054,
473156,
},
["Desuello de Shadowlands"] = {
308570,
},
["Spawn Aura"] = {
308571,
},
["Activar Quitar sacar los puntos ajustados"] = {
308573,
},
["Sigilo de cultista"] = {
308576,
308577,
308578,
},
["Kneeling (DNT)"] = {
308580,
308586,
308587,
308588,
308589,
},
["Visibility (DNT)"] = {
308581,
308583,
308584,
308585,
},
["Invocar abominación"] = {
308590,
308591,
308764,
308765,
308766,
308767,
308813,
308820,
312083,
314036,
315108,
318917,
319017,
319020,
338380,
339224,
339242,
339253,
339256,
339361,
340320,
340336,
340877,
342617,
342626,
342637,
342958,
342971,
342972,
342973,
342986,
343136,
343228,
343233,
343253,
343351,
343436,
343917,
344954,
344958,
344976,
344977,
344978,
344979,
344981,
344982,
344983,
344985,
344989,
345063,
345937,
346840,
347165,
347166,
347211,
347212,
347260,
347263,
347599,
385988,
},
["Ilusión: Arenas punzantes"] = {
308594,
},
["Ilusión: Arena punzante"] = {
308595,
},
["[DNT] Generic - Void Beam Channel"] = {
308597,
415115,
},
["Slab (DNT)"] = {
308600,
},
["Haz de medusa"] = {
308601,
308602,
},
["The Anathema's Fate Kill Credit"] = {
308603,
},
["Rastros bellozzz"] = {
308609,
},
["Teletransporte a necrópolis"] = {
308619,
311805,
315789,
345893,
},
["Controlador de vendedora de cronoviajes"] = {
308620,
},
["Cola para cronoviaje: Tierras de Fuego"] = {
308623,
},
["Campo de pulsor magnético"] = {
308625,
},
["Staff Cosmetic"] = {
308626,
},
["Kill Credit: Executor of N'Zoth"] = {
308628,
},
["Abomination - DPS V1"] = {
308631,
310728,
},
["Abomination - Sniff V1"] = {
308634,
310723,
},
["Abomination - Ride V1"] = {
308635,
},
["Abomination - Tank V1"] = {
308636,
310733,
},
["Chained (DNT)"] = {
308642,
308644,
308647,
324228,
324229,
358155,
},
["Cohetes mecánicos"] = {
308643,
402744,
},
["Eructo hediondo"] = {
308646,
},
["Rayo de pulsor magnético"] = {
308649,
},
["Soltar bastón"] = {
308650,
},
["Lodo volátil - Visual"] = {
308652,
309724,
},
["Escudar a Chichón"] = {
308654,
},
["Tirando de la espada"] = {
308655,
308663,
308666,
333095,
333236,
333237,
333246,
333247,
333248,
333249,
334462,
},
["Reparar juguete"] = {
308664,
},
["Infusión de ánima"] = {
308671,
309768,
310771,
311637,
313830,
315744,
317160,
317754,
318009,
318340,
318341,
319849,
319882,
320761,
320860,
328197,
330763,
330781,
331918,
332406,
332538,
333074,
334709,
341271,
343386,
343531,
344750,
346706,
},
["Retazo de demencia"] = {
308674,
308675,
308686,
308711,
308784,
308809,
},
["Filamento de pulsor magnético"] = {
308678,
},
["Escamas de Wrathion"] = {
308679,
308680,
308682,
308797,
},
["Invocar Ojo de caos"] = {
308681,
308704,
},
["Tirando del brazo"] = {
308683,
308684,
334455,
334457,
},
["Montar carruaje"] = {
308685,
},
["Unidad principal de magnetocondensador"] = {
308691,
308693,
},
["[DNT] Kill Credit: Food or Drink"] = {
308692,
},
["Teleport Outside"] = {
308695,
311199,
},
["Invocar activador de área"] = {
308696,
308697,
308698,
308699,
308700,
308701,
},
["Desfasaje cromático"] = {
308702,
},
["Ilusión: Escalofrío de ánima"] = {
308706,
308725,
},
["Introducción de Classic"] = {
308710,
},
["Introducción de BC"] = {
308712,
},
["Introducción de Wrath"] = {
308713,
},
["Activar ancla de almas"] = {
308714,
308740,
},
["Introducción de Cataclysm"] = {
308715,
},
["Introducción de Mists"] = {
308718,
},
["Introducción de Warlords"] = {
308719,
},
["Introducción de Legion"] = {
308720,
},
["Introducción de BfA"] = {
308721,
},
["Ping Anathema - Death"] = {
308722,
},
["Ping Anathema - Relinquish"] = {
308723,
},
["Recuerdo de la Puerta de Cólera"] = {
308724,
},
["Recuerdo del huargen"] = {
308727,
},
["Recuerdo de los goblins"] = {
308732,
},
["Recuerdo de la caída del Rey Exánime"] = {
308736,
},
["Alma de Dragón - Primer acto"] = {
308737,
},
["Alma de Dragón - Segundo acto"] = {
308738,
},
["Alma de Dragón - Tercer acto"] = {
308739,
},
["Alma de Dragón - Cuarto acto"] = {
308741,
},
["Piedra de hogar del viajero eterno"] = {
308742,
},
["Recuerdo del Asedio de Orgrimmar"] = {
308743,
308744,
308745,
},
["Visual de barón señor de la guerra"] = {
308746,
},
["Pelota babeada de Kala"] = {
308747,
},
["Recuerdo de la derrota de Archimonde"] = {
308749,
},
["Slobber Ball Visual"] = {
308750,
},
["[DNT] Extra Action Button"] = {
308753,
311241,
314752,
327026,
334696,
343905,
454627,
},
["Purificación ritual"] = {
308754,
},
["[DNT] Kill Credit: Bathe in Pool"] = {
308755,
},
["[DNT] Kill Credit: Record Your Arrival"] = {
308758,
},
["Consumir Retazo de demencia"] = {
308761,
308781,
},
["Buscando escachatrenes de cuerda"] = {
308763,
},
["Sacudemundos"] = {
308768,
308812,
339353,
},
["Paso estelar"] = {
308769,
308789,
308791,
336397,
},
["¡A mí!"] = {
308770,
308772,
308777,
},
["Indicador de arena"] = {
308775,
},
["Kill Credit: Ritual Focus"] = {
308778,
},
["Liberar dragador"] = {
308782,
},
["Arrojar pelota babeada"] = {
308783,
337218,
},
["Cancel Conversation [DNT]"] = {
308785,
312153,
384176,
417142,
440309,
442735,
442750,
1227971,
1276280,
},
["Transferencia adquirida"] = {
308788,
308795,
},
["[DNT] Summon Kyrian Guardian"] = {
308792,
308793,
},
["Controlador de facción"] = {
308794,
325164,
},
["Esfuerzo monstruoso"] = {
308798,
327000,
327020,
},
["Ocultar enfoque de creación"] = {
308800,
},
["[PH] Maldraxxus Covenant Power"] = {
308802,
},
["Golpes descerebrados"] = {
308803,
315082,
326999,
330618,
},
["Estatua de obsidiana"] = {
308805,
},
["[DNT] Player Has Looted A Chest"] = {
308806,
},
["IU de abominación"] = {
308808,
},
["Omnividente de Ny'alotha"] = {
308814,
},
["Invocar al príncipe Renathal"] = {
308815,
309378,
},
["Mantener invocación: Príncipe Renathal"] = {
308816,
309379,
},
["Abeja en una botella"] = {
308817,
308818,
},
["Thanthaldis - Shadowy Ghost Visual 01 (DNT)"] = {
308822,
},
["Thanthaldis - Shadowy Ghost Visual 02 (DNT)"] = {
308823,
},
["Thanthaldis - Shadowy Ghost Visual 03 (DNT)"] = {
308824,
},
["Thanthaldis  - Shadowy Ghost Visual 04 (DNT)"] = {
308825,
},
["Alzar el arma"] = {
308826,
308829,
},
["Destello del pasado"] = {
308827,
308835,
},
["Tregua temporal"] = {
308828,
},
["Abomination - Visual - Prop - Safe Fall Pack"] = {
308830,
},
["Jorek Ironside - Shadowy Ghost Visual 01 (DNT)"] = {
308831,
},
["Jorek Ironside - Shadowy Ghost Visual 02 (DNT)"] = {
308832,
},
["Jorek Ironside - Shadowy Ghost Visual 03 (DNT)"] = {
308833,
},
["Jorek Ironside - Shadowy Ghost Visual 04 (DNT)"] = {
308834,
},
["Visual de prototipo"] = {
308836,
},
["[DNT] Void Rain"] = {
308837,
},
["Abomination - Visual - Prop - Happiness Bird"] = {
308839,
},
["Piedra de hogar a Tranquillien"] = {
308841,
},
["En fase mental"] = {
308842,
},
["En fase física"] = {
308843,
},
["Agregar afijo de piedra angular: Cautivador"] = {
308844,
},
["Emisión inmunda"] = {
308850,
308851,
},
["Abomination - Visual - Prop - Holiday Hat"] = {
308852,
},
["Periódico de mascota de duelo"] = {
308853,
312625,
346589,
1224593,
},
["Invocar guardián quilen"] = {
308857,
},
["Ánima"] = {
308858,
318062,
318070,
318085,
345126,
347718,
347719,
347748,
},
["[DNT] Player Has Participated"] = {
308860,
},
["Erupción inestable"] = {
308862,
314386,
359689,
360730,
360734,
360737,
365631,
367108,
367109,
367151,
},
["Patada de vientos crecientes"] = {
308863,
},
["Invocaciones retorcidas"] = {
308865,
308866,
308867,
308868,
308869,
308878,
},
["Granada electrostática"] = {
308870,
308871,
},
["Esencia fugaz"] = {
308876,
},
["Salva de rayo de piedras"] = {
308877,
},
["Ensamblaje en construcción"] = {
308879,
309651,
},
["Listo para templar arma"] = {
308881,
},
["Generic - Spawn Alpha (90%)"] = {
308882,
},
["Void Touched State with Alpha"] = {
308883,
},
["Agarre del litoseñor"] = {
308886,
},
["Cubierto de ánima"] = {
308889,
},
["Navajazo dentado"] = {
308891,
},
["Crear púas de lava"] = {
308894,
308905,
},
["Cuero desolado"] = {
308895,
},
["Cuero calloso"] = {
308896,
},
["Cuero calloso pesado"] = {
308897,
},
["Cuero desolado pesado"] = {
308899,
},
["Caught [DNT]"] = {
308901,
353243,
1251412,
1252153,
},
["[DNT]"] = {
308902,
311808,
462788,
463520,
463522,
464267,
464268,
464269,
464270,
464282,
464306,
464307,
465748,
467614,
468084,
472290,
472904,
472928,
472930,
1224591,
1227720,
1227722,
1234567,
1249747,
1249749,
1253794,
1259649,
1259650,
1259792,
1260494,
1261764,
1261821,
1261923,
1261943,
1261983,
1262016,
1262024,
1262723,
1262724,
1263068,
1263089,
1263090,
1263096,
1263612,
1264574,
1264888,
1266169,
1266179,
1266204,
1266303,
1267114,
1269196,
1269975,
1269987,
1270014,
1270069,
1270152,
1270202,
1270332,
1270334,
1270339,
1270493,
1270657,
1270961,
1271334,
1271445,
1271534,
1271535,
1276605,
1277652,
1280053,
1281069,
1281976,
1282229,
1282579,
1282878,
1284479,
1284481,
1285203,
1285436,
1285438,
1285439,
1285440,
1288370,
1289308,
1298308,
1298383,
1298435,
1298436,
1302244,
1302288,
1302557,
1303156,
1303976,
1304013,
1306451,
1306487,
1310159,
1314979,
1314984,
1315026,
1321372,
1321685,
1321693,
1321982,
1328397,
1328398,
1328421,
1328528,
},
["Crear pilares de lava"] = {
308906,
},
["Fragmento crepitante"] = {
308907,
},
["Invocar a Heirmir"] = {
308909,
308910,
352584,
},
["Toque de Therazane"] = {
308911,
},
["Toque del Señor del Hielo"] = {
308912,
},
["Arcana ígnea"] = {
308913,
},
["Toque arcano"] = {
308915,
1248435,
1248447,
},
["Devorar manifestación"] = {
308916,
309315,
309316,
},
["Lei del Vivificador"] = {
308917,
},
["¡Pelota!"] = {
308919,
},
["Coloso naval chocón"] = {
308921,
},
["Acorazado chocón"] = {
308922,
},
["Acebo silvestre"] = {
308923,
308929,
},
["Kill Credit: Escaped Dying Tree"] = {
308924,
309646,
},
["Play RTC: Dying Tree Exit"] = {
308925,
308926,
},
["Reno salvaje"] = {
308930,
},
["Cosmético de aparición de tentáculo"] = {
308933,
},
["Marcar hada"] = {
308934,
309464,
},
["Prueba de jugador"] = {
308935,
},
["Locura atrapante"] = {
308940,
308943,
308950,
},
["Agonía profunda"] = {
308941,
308947,
},
["[DNT] Well 1"] = {
308942,
},
["Bolsa de serpientes"] = {
308944,
308946,
},
["Explosión errante"] = {
308953,
308957,
315388,
315400,
315401,
318901,
1231443,
1231446,
1231478,
1231496,
},
["Colapso visceral"] = {
308956,
},
["Parasol casero"] = {
308963,
340430,
},
["Patear polvo"] = {
308966,
330405,
},
["Palizas continuas"] = {
308967,
308970,
1231046,
},
["Polvareda"] = {
308969,
330406,
1263871,
},
["Campo de proyección mental"] = {
308973,
},
["Llevando parasol"] = {
308974,
},
["Crecimiento corruptor"] = {
308976,
308980,
},
["[DNT] Absorb Well 1"] = {
308977,
},
["Cargamonturas"] = {
308981,
},
["Transportador de montar"] = {
308982,
},
["Erupción sangrienta"] = {
308983,
},
["Cancel Riding Carrier"] = {
308988,
310156,
},
["Carrying Teapot [DNT]"] = {
308989,
},
["Acceso"] = {
308990,
},
["[DNT] Blood Shield"] = {
308991,
},
["Inyección de moral"] = {
308998,
309000,
1231047,
1231048,
},
["[DNT] Well 2"] = {
309002,
},
["Agente oculto"] = {
309007,
},
["Fairy Magic (Cosmetic)"] = {
309012,
},
["Invocar proles"] = {
309014,
309409,
},
["Atrapar insectilicioso"] = {
309016,
},
["A todo vapor"] = {
309018,
},
["Atizando"] = {
309019,
},
["Cañón de cubierta"] = {
309020,
},
["Marcar RP"] = {
309022,
},
["Oleada del olvido"] = {
309023,
445457,
445537,
},
["Summon: Theotar [DNT]"] = {
309025,
},
["Kill Credit: Get to the Waning Grove"] = {
309027,
},
["Kill Credit: Followed Faun to Cave"] = {
309028,
},
["Canalización sangrienta"] = {
309029,
309058,
},
["Misiles entrópicos"] = {
309035,
309373,
448940,
1228136,
1228142,
1272158,
},
["Llevando un martillo"] = {
309036,
},
["Peletería de Shadowlands"] = {
309038,
309039,
},
["Summon Gubbins [DNT]"] = {
309040,
324768,
324772,
},
["Abeja voladora"] = {
309041,
},
["Vacío reverberante"] = {
309043,
309044,
},
["Sondamentes"] = {
309046,
312127,
316463,
316467,
},
["Favor del Vivificador"] = {
309047,
},
["Cancel Guardian Aura"] = {
309048,
309542,
},
["Kill Credit: Small Treasure"] = {
309052,
312364,
312899,
},
["Kill Credit: Large Treasure"] = {
309053,
312363,
316381,
},
["Corte temible"] = {
309061,
309062,
309063,
},
["Pilón estelar"] = {
309065,
},
["Potenciación estelar"] = {
309118,
},
["Tambores de ferocidad mortal"] = {
309173,
309658,
},
["Botines de cuero desolado"] = {
309174,
},
["Jubón de cuero desolado"] = {
309175,
},
["Guanteletes de cuero desolado"] = {
309176,
},
["Yelmo de cuero desolado"] = {
309177,
},
["Leotardos de cuero desolado"] = {
309178,
},
["Espaldares de cuero desolado"] = {
309179,
},
["Guardarrenes de cuero desolado"] = {
309180,
},
["Guardabrazos de cuero desolado"] = {
309181,
},
["Botines de escamas desolados"] = {
309182,
},
["Jubón de escamas desolado"] = {
309183,
},
["Guanteletes de escamas desolados"] = {
309184,
},
["Yelmo de escamas desolado"] = {
309185,
},
["Grebas de escamas desoladas"] = {
309186,
},
["Espaldares de escamas desolados"] = {
309187,
},
["Guardarrenes de escamas desolado"] = {
309188,
},
["Guardabrazos de escamas desolados"] = {
309189,
},
["Nudillos de atadura ósea"] = {
309190,
},
["Cestus de cuero desolado"] = {
309191,
},
["Arco compuesto"] = {
309192,
},
["Ballesta compuesta"] = {
309193,
},
["Botines de cuero umbrío"] = {
309198,
332014,
332049,
338980,
},
["Jubón de cuero umbrío"] = {
309199,
332015,
332050,
338979,
},
["Guanteletes de cuero umbrío"] = {
309200,
332016,
332051,
338981,
},
["Yelmo de cuero umbrío"] = {
309201,
332017,
332052,
338982,
},
["Leotardos de cuero umbrío"] = {
309202,
332018,
332053,
338983,
},
["Espaldares de cuero umbrío"] = {
309203,
332019,
332054,
338984,
},
["Guardarrenes de cuero umbrío"] = {
309204,
332020,
332055,
338985,
},
["Guardabrazos de cuero umbrío"] = {
309205,
332021,
332056,
338986,
},
["Botines de triturahuesos"] = {
309206,
332022,
332057,
338988,
},
["Jubón de triturahuesos"] = {
309207,
332023,
332058,
338987,
},
["Guanteletes de triturahuesos"] = {
309208,
332024,
332059,
338989,
},
["Yelmo de triturahuesos"] = {
309209,
332025,
332060,
338990,
},
["Grebas de triturahuesos"] = {
309210,
332026,
332061,
338991,
},
["Espaldares de triturahuesos"] = {
309211,
332027,
332062,
338992,
},
["Guardarrenes de triturahuesos"] = {
309212,
332028,
332063,
338993,
},
["Guardabrazos de triturahuesos"] = {
309213,
332029,
332064,
338994,
},
["Cuero inseélico"] = {
309214,
},
["Cuero pecaminoso"] = {
309215,
},
["Cuero necrótico"] = {
309216,
},
["Cuero purificado"] = {
309217,
},
["Cinturón flojo"] = {
309222,
},
["Botines de sombra vinculada"] = {
309230,
},
["Jubón de sombra vinculada"] = {
309231,
},
["Guanteletes de sombra vinculada"] = {
309232,
},
["Yelmo de sombra vinculada"] = {
309233,
},
["Leotardos de sombra vinculada"] = {
309234,
},
["Espaldares de sombra vinculada"] = {
309235,
},
["Guardarrenes de sombra vinculada"] = {
309236,
},
["Guardabrazos de sombra vinculada"] = {
309237,
},
["Botines sombriescamas"] = {
309238,
},
["Jubón sombriescamas"] = {
309239,
},
["Guanteletes sombriescamas"] = {
309240,
},
["Yelmo sombriescamas"] = {
309241,
},
["Leotardos sombriescamas"] = {
309242,
},
["Espaldares sombriescamas"] = {
309243,
},
["Guardarrenes sombriescamas"] = {
309244,
},
["Guardabrazos sombriescamas"] = {
309245,
},
["Conciencia cercenada"] = {
309296,
309297,
309299,
315149,
315163,
315222,
315224,
315263,
},
["Miel brotemareal"] = {
309298,
},
["Erupción solar"] = {
309305,
309308,
309310,
309311,
},
["Summon: Sybille [DNT]"] = {
309306,
},
["Restaurar conciencia"] = {
309307,
},
["Cancel Mind Phase"] = {
309309,
},
["Llevar cajón de botellas abierto"] = {
309313,
328844,
341255,
341303,
356178,
},
["[DNT] Ping Chaise Left"] = {
309314,
},
["[DNT] Ping Chaise Right"] = {
309319,
},
["[DNT] Aura 1"] = {
309320,
},
["[DNT] Aura 2"] = {
309321,
},
["Reubicación"] = {
309322,
317259,
351057,
463022,
463053,
},
["Al árbol"] = {
309323,
},
["Cancel To the Tree"] = {
309324,
309334,
},
["[DNT] Well Barrier"] = {
309325,
},
["Inhibir pozo"] = {
309327,
},
["Ver al príncipe en el pozo 1 (JRC)"] = {
309330,
},
["Príncipe en el pozo 1 (JRC)"] = {
309331,
},
["[DNT] Test Aura"] = {
309332,
345719,
1298580,
},
["Previously (DNT)"] = {
309333,
310962,
},
["Shift Phase, Reset and Despawn [DNT]"] = {
309337,
},
["Trigger Event: Well 1 End"] = {
309339,
309340,
},
["Aplicando arcilla"] = {
309343,
},
["Visual de Draka"] = {
309351,
309518,
},
["[DNT] Holding Bucket"] = {
309358,
313233,
313465,
},
["Llevando un jabalí"] = {
309361,
},
["Ambush 1 [DNT]"] = {
309374,
},
["[DNT] Scroll of Remembrance"] = {
309375,
309380,
},
["Ver al príncipe en el pozo 2 (JRC)"] = {
309381,
},
["Vorpalia"] = {
309383,
},
["Directo a las fauces"] = {
309386,
},
["Crear fortaleza"] = {
309391,
316229,
322277,
},
["Invocación de Orbe guía"] = {
309393,
},
["Lanzamiento forzado de teletransportación a ubicación"] = {
309394,
309791,
312131,
312133,
324212,
324213,
334209,
360776,
},
["Teletransporte a Sitio de exploración de la necrópolis"] = {
309395,
309792,
},
["Descarga solar"] = {
309396,
1254669,
1261573,
},
["Consolando"] = {
309397,
315060,
1232538,
},
["Emisión estelar"] = {
309399,
1234569,
1234570,
},
["Tormenta congelada"] = {
309400,
309451,
309572,
309573,
},
["Olas luchadoras de Tirna Rowen"] = {
309401,
},
["Ping: Animate Warg [DNT]"] = {
309405,
},
["Trigger Event: Well 2 End"] = {
309406,
309407,
},
["Cancel Tirna Rowen Fighting Waves"] = {
309408,
},
["Maintain Summon: Blisterback [DNT]"] = {
309412,
},
["Summon Blisterback [DNT]"] = {
309413,
},
["Ver al príncipe al final (JRC)"] = {
309414,
},
["Inspiración del cosechador"] = {
309417,
},
["Force Cast: Summon [DNT]"] = {
309419,
309486,
313725,
},
["Mod Phase: Personal - Tithelord"] = {
309421,
},
["Ping: Talk + Ambush [DNT]"] = {
309422,
},
["Lapislázuli inestable"] = {
309423,
309425,
309427,
},
["Templo de la Pureza elegido"] = {
309424,
},
["Daily Bang Visual"] = {
309426,
},
["Marcar a Krelnor"] = {
309428,
},
["Dedos pegajosos"] = {
309429,
},
["Ambush 2 [DNT]"] = {
309430,
309521,
},
["Nova de odio"] = {
309435,
309446,
},
["Glifo de porciones generosas"] = {
309440,
309443,
},
["Porciones generosas"] = {
309441,
},
["[DNT] Brazier"] = {
309448,
},
["[DNT] Quest Complete: Tap List"] = {
309450,
},
["Conjunto: Vestimentas del viajero eterno"] = {
309452,
},
["Buscador ciego"] = {
309453,
},
["Agrandecido"] = {
309455,
},
["Alma noble: Agotada"] = {
309457,
},
["Alma noble"] = {
309458,
309459,
},
["El profeta Skitra"] = {
309461,
},
["Guarida de Costel"] = {
309462,
},
["Summon Felstalker and Imp (Summon)"] = {
309468,
},
["Summon Felstalkers (Summon)"] = {
309469,
},
["Summon: Ashgul Loc 1 [DNT]"] = {
309474,
},
["Summon: Ashgul Loc 2 [DNT]"] = {
309475,
},
["Summon Fel Lord and Imps (Summon)"] = {
309478,
},
["Summon Fel Lords (Summon)"] = {
309481,
},
["Summon Pit Lord (Summon)"] = {
309482,
},
["Invocar guardián de Vorpalia"] = {
309483,
},
["Vorpalia está cerca"] = {
309484,
},
["Summon: Boss Loc 1 [DNT]"] = {
309485,
},
["Ping: Enter Camp [DNT]"] = {
309488,
383029,
},
["[DNT] Messana Ping"] = {
309490,
312385,
},
["Invocar guardián de Renathal"] = {
309494,
},
["Renathal está cerca"] = {
309496,
},
["Holding Chisel + Gem Work"] = {
309502,
},
["Force Cast: Maintain Summon [DNT]"] = {
309505,
},
["Maintain Summons: Vulca + Wicklick [DNT]"] = {
309506,
},
["Ken's Test Spell"] = {
309507,
362050,
},
["Summon Vulca [DNT]"] = {
309508,
324579,
},
["Teletransporte: Caída del Pecado"] = {
309509,
309970,
325467,
325758,
325897,
325898,
325900,
325901,
},
["Summon Wicklick [DNT]"] = {
309510,
},
["Popi"] = {
309516,
},
["Aleteadora soldorada"] = {
309519,
},
["Ambush 3 [DNT]"] = {
309520,
},
["Hespérido carmesí"] = {
309522,
},
["Técnica: Glifo de porciones generosas"] = {
309523,
},
["Recolección de Shadowlands"] = {
309524,
323316,
},
["Fuerza eterna"] = {
309526,
},
["Velocidad fortificada"] = {
309528,
},
["Evasión fortificada"] = {
309530,
},
["Robo de vida fortificado"] = {
309531,
},
["Caminante de almas ágil"] = {
309532,
},
["Furia del primogénito"] = {
309533,
309536,
},
["Agilidad eterna"] = {
309534,
},
["Baluarte eterno"] = {
309535,
},
["Entrar al campamento"] = {
309538,
},
["[DNT] Ride Theonara"] = {
309540,
},
["Group Conversation: Ambush Exit [DNT]"] = {
309541,
348417,
348419,
348421,
},
["Haz de luz de Caída del Pecado"] = {
309543,
},
["Invocar ánima del Vacío"] = {
309544,
},
["Controlador"] = {
309549,
350893,
366523,
368997,
368998,
370238,
372551,
372763,
372764,
373019,
373021,
374555,
374558,
374587,
374637,
374643,
374644,
374647,
383776,
388411,
388412,
388413,
388467,
388468,
388469,
388471,
388492,
1215880,
1242020,
1255297,
},
["Lanza agthiana"] = {
309554,
309555,
},
["Drenaje de ánima"] = {
309556,
309560,
315698,
315699,
316086,
325421,
335334,
335681,
341331,
341335,
341342,
},
["Caída del Pecado desbloqueada"] = {
309558,
},
["Cardenal negro"] = {
309563,
},
["[DNT] Placeholder Broadcast"] = {
309564,
},
["Sintonía con el Vacío"] = {
309569,
312406,
},
["Kill Credit: Follow the Fairy"] = {
309570,
},
["Kill Credit: Fairy Caught Up To"] = {
309574,
},
["Poder evolutivo"] = {
309592,
314893,
},
["Kill Credit: Backup Got to Waning Grove"] = {
309601,
},
["Mostrar anulación de color"] = {
309605,
310178,
323466,
331569,
382054,
404575,
408412,
408444,
440590,
1217175,
1224574,
1225230,
1235414,
1236166,
1247531,
1251590,
1289861,
1289862,
},
["Intelecto eterno"] = {
309609,
},
["Regreso velado"] = {
309610,
323929,
},
["Principio de golpe crítico"] = {
309616,
},
["Principio de celeridad"] = {
309617,
},
["Principio de maestría"] = {
309618,
},
["Principio de versatilidad"] = {
309619,
},
["Fuerza lóbrega"] = {
309620,
323932,
324183,
324184,
},
["Gracia eterna"] = {
309621,
324200,
324202,
},
["Vigor ascendido"] = {
309622,
324224,
324226,
383892,
},
["Revelación pecadora"] = {
309623,
324260,
},
["Winter Veil Regalia"] = {
309626,
309692,
309693,
309694,
},
["Guía celestial"] = {
309627,
324748,
},
["Barra de eletio encantado"] = {
309636,
},
["Cuero calloso pesado encantado"] = {
309637,
},
["Seda lóbrega encantada"] = {
309638,
},
["Fragmento sagrado"] = {
309644,
},
["Cristal eterno"] = {
309645,
},
["Steph Test"] = {
309647,
},
["Polimorfia contaminada"] = {
309648,
312346,
},
["Descarga ilusoria"] = {
309652,
373932,
433029,
},
["Gólem de ánima"] = {
309653,
319865,
},
["Agravio"] = {
309654,
},
["Encapsulado"] = {
309660,
311222,
},
["Aliento de la forja potenciado"] = {
309661,
309665,
309671,
},
["Habilitar elección adicional"] = {
309670,
},
["Ofrenda de tormentas"] = {
309673,
309676,
309820,
},
["Tocando flautas"] = {
309678,
},
["Psiquis triturada"] = {
309681,
316019,
},
["Mente ilustrada"] = {
309683,
309684,
309685,
309686,
},
["Arrebato psíquico"] = {
309687,
},
["Templo de la Sabiduría elegido"] = {
309689,
},
["Mente ilustrada: Apesadumbrado"] = {
309690,
},
["Any Choice Made Ping"] = {
309695,
321967,
},
["Rayo ardiente"] = {
309701,
},
["Cobertura cáustica"] = {
309704,
309707,
},
["Dádiva de cúlex"] = {
309710,
},
["Invocar miliciano"] = {
309715,
},
["Al frente del ataque"] = {
309716,
},
["Estatua de hombre alaoscura"] = {
309722,
},
["Visual de Lodo burbujeante"] = {
309725,
},
["Visual de Lodo entrópico"] = {
309730,
},
["_JKL - Mod Healing Test"] = {
309734,
},
["[DNT] Cosmetic - Heart State (Lower Visual)"] = {
309737,
},
["Marcar fauno"] = {
309738,
313380,
313383,
313940,
},
["Marcar lobo fantasmal"] = {
309739,
},
["[DNT] Etherwyrm Anima Suck Channel"] = {
309740,
},
["[DNT] Anima Missile Reverse"] = {
309741,
310987,
},
["Machaque furioso"] = {
309744,
385005,
387670,
},
["A la gruta"] = {
309750,
},
["Cancel To the Grotto"] = {
309751,
309753,
},
["Territorio peligroso"] = {
309754,
},
["Por tierra"] = {
309759,
},
["Cancel Carrying Pod"] = {
309761,
},
["Start Battle RTC [DNT]"] = {
309769,
309770,
},
["Mira de exploración"] = {
309772,
1283791,
},
["Atar con insectos"] = {
309773,
},
["Goteo vil"] = {
309775,
},
["Deshonra del Vacío"] = {
309777,
},
["Atraer descomponedor"] = {
309778,
348365,
},
["Cebo de gormulinos"] = {
309779,
329210,
},
["_JKL - Instant Cast"] = {
309787,
},
["Carry Barrel [Duplicate of 306708]"] = {
309789,
},
["Kill Credit: Void Tear"] = {
309793,
},
["[DNT] Rejuvenate Pod"] = {
309795,
309796,
},
["[DNT] Cancel All \"Balance of Nature\" Auras"] = {
309798,
},
["Fingir muerte permanente (Flotando)"] = {
309800,
},
["Inscripción de Shadowlands"] = {
309804,
309805,
},
["Gormulinos atraídos"] = {
309806,
},
["Escupitajo de jade"] = {
309807,
},
["Órdenes de la reina"] = {
309808,
},
["Ráfaga de jade"] = {
309809,
309811,
309813,
},
["Perder descomponedor"] = {
309814,
},
["Kill Credit: Primal Alkorn Saved"] = {
309815,
},
["Start Conversation / Flag Tracking Quest"] = {
309816,
},
["Alquimia de Shadowlands"] = {
309822,
309823,
},
["Herrería de Shadowlands"] = {
309827,
309828,
},
["Cocina de Shadowlands"] = {
309830,
309831,
},
["Encantamiento de Shadowlands"] = {
309832,
309833,
},
["Impulsor aéreo"] = {
309840,
309841,
309842,
315626,
315637,
388569,
415041,
441257,
1254359,
1285641,
1285779,
},
["Salto de lobo"] = {
309844,
309845,
},
["[DNT] Ping: Level 01"] = {
309846,
},
["[DNT] Ping: Level 02"] = {
309847,
},
["[DNT] Ping: Level 03"] = {
309848,
},
["[DNT] Decay"] = {
309851,
},
["[DNT] Energize"] = {
309855,
457542,
},
["[DNT] Praetor Self Heal Periodic"] = {
309856,
},
["[DNT] Communicator"] = {
309862,
},
["Objetivo de descomponedor de domador"] = {
309864,
309884,
309885,
},
["Kill Credit: Elder Dunmira Saved"] = {
309867,
},
["Bebiendo leche"] = {
309868,
},
["Eclosión temprana"] = {
309870,
},
["Medicina de combate"] = {
309871,
},
["[DNT] Test Convo"] = {
309872,
},
["Entregar descomponedor"] = {
309873,
309878,
309879,
},
["[DNT] Dunmira Saved"] = {
309874,
},
["[DNT] Alkorn Saved"] = {
309875,
},
["Revisión de salud periódica"] = {
309876,
},
["Erupción tumultuosa"] = {
309877,
},
["Eclosión de Dunmira"] = {
309880,
309881,
},
["Agarre de N'Zoth"] = {
309886,
309889,
},
["Megahertz"] = {
309887,
},
["[DNT] \"Balance of Nature\" Completed"] = {
309888,
},
["Ordena mis circuitos - BULL-E"] = {
309891,
},
["Contendiente de Goliat"] = {
309892,
},
["[DNT] Aura Ping Periodic"] = {
309900,
},
["[DNT] Apply Instakill Aura to Taplist"] = {
309902,
},
["[DNT] Kill Me Sequence"] = {
309903,
},
["[DNT] Ping Goliath"] = {
309904,
335157,
},
["Efecto de portal: Torghast"] = {
309907,
},
["Ánima sobrecogedora"] = {
309908,
328010,
348195,
},
["Avizor de relámpagos"] = {
309938,
309962,
309964,
309966,
},
["[DNT] Kill Credit + Sanctuary"] = {
309950,
},
["Ojo de N'Zoth"] = {
309961,
311454,
},
["Puerta de escape"] = {
309963,
321335,
},
["Lanzamiento forzado de dispositivo de órdenes"] = {
309967,
},
["Curar ánima"] = {
309968,
},
["Humo y fuego"] = {
309969,
},
["Cancel Stealth"] = {
309972,
},
["Invocar a la Curadora"] = {
309973,
},
["Invocar a Devahia"] = {
309974,
},
["Invocar a Tenaval"] = {
309975,
},
["Rescate venthyriano"] = {
309976,
},
["Eclosión de Alkorn"] = {
309979,
309981,
},
["Hoja de danza de las sombras"] = {
309982,
309986,
309987,
309992,
},
["Fagocitar energía"] = {
309985,
309995,
309996,
316336,
},
["Velo de angustia"] = {
309988,
309990,
312602,
},
["Tripulación de Pistón"] = {
309989,
},
["Light Cannon Test"] = {
309998,
310002,
},
["Corona de Vacío"] = {
309999,
310000,
310001,
312077,
312482,
314561,
314636,
314927,
314931,
314933,
314936,
314938,
},
["Máscara ignota sin retorno"] = {
310007,
313413,
313435,
314713,
},
["Máscara ignota de la noche larga"] = {
310008,
313416,
313437,
314716,
},
["Máscara ignota de la imaginación oscura"] = {
310010,
313415,
313433,
314715,
},
["Canalización de cañón de luz"] = {
310013,
},
["Walkup Conversation"] = {
310014,
311770,
},
["Vínculos cargados"] = {
310018,
310019,
310021,
310022,
},
["Ajuste de Vínculos cargados"] = {
310020,
},
["Transformación resplandeciente"] = {
310026,
310037,
310039,
310041,
329418,
342082,
342830,
},
["Descenso de cápsula"] = {
310029,
},
["Amanecer"] = {
310031,
414170,
414176,
},
["Embate colérico"] = {
310032,
310033,
310103,
310104,
361204,
361208,
361209,
361288,
361327,
},
["Living Chow Controller"] = {
310035,
},
["Jinete de araña"] = {
310038,
},
["Ráfaga tumultuosa"] = {
310042,
},
["Invoca una mano"] = {
310048,
},
["Invocar a Pistón"] = {
310050,
},
["Manipulación de madera"] = {
310052,
},
["[DNT] Destroy Construct"] = {
310054,
},
["Invocar guardián del Vacío"] = {
310055,
},
["Ordenar a ensamblaje"] = {
310056,
},
["Llevando vaina agotada"] = {
310058,
},
["Cancel Carrying Depleted Pod"] = {
310059,
},
["[DNT] Trigger Wave Event"] = {
310061,
310350,
},
["Llevando a Cazavientos"] = {
310067,
},
["Demora de castigo de no tanqueado"] = {
310070,
},
["Objetos exóticos"] = {
310071,
},
["Intrusión mental"] = {
310073,
311392,
312209,
314372,
315772,
315788,
315834,
315876,
316025,
316027,
316180,
317295,
},
["Cancelar AdE de Sintonía con el Vacío"] = {
310074,
},
["Restricción de aura de Sintonía con el Vacío"] = {
310075,
},
["Kill Credit: Composter Herded"] = {
310076,
},
["Marcar descomponedor dócil"] = {
310077,
},
["Erupción de espinas"] = {
310078,
310079,
310080,
310081,
310082,
310083,
310090,
313113,
456973,
},
["Sacar una ganancia: más 10"] = {
310084,
},
["Sacar una ganancia: más 5"] = {
310086,
},
["Sacar una ganancia: más 20"] = {
310087,
},
["Sacar una ganancia: más 30"] = {
310088,
},
["Sacar una ganancia: más 200"] = {
310089,
},
["Shadowy Ghost Visual (Green)"] = {
310091,
},
["[DNT] Kill Credit to Everyone In Phase"] = {
310094,
},
["Limpieza de Cazavientos"] = {
310096,
},
["Perro se marchó"] = {
310097,
},
["Invocar morfo"] = {
310098,
310100,
310101,
310102,
310111,
},
["Cosmético de N'Zoth en cambio de fase"] = {
310099,
},
["Vara domagorms"] = {
310105,
311721,
333840,
},
["Bomba de portal"] = {
310106,
},
["Mantener a la Pandilla Marchaveloz"] = {
310108,
},
["Vacío - Salir de fase alfa"] = {
310122,
},
["Invocar cápsula"] = {
310123,
},
["Abandonando área de cápsula"] = {
310125,
},
["Caparazón psíquico"] = {
310126,
314585,
314621,
},
["Desprecio eterno"] = {
310128,
310130,
310131,
},
["Descarga de cápsula"] = {
310132,
},
["Warmode Shift - Saurfang and Alliance [DNT]"] = {
310133,
},
["Locura manifiesta"] = {
310134,
310135,
},
["Barra de energía de Ritual del Vacío"] = {
310136,
310137,
},
["Aura de Perro se marchó"] = {
310139,
},
["Forma de alma"] = {
310143,
321080,
321081,
321119,
321123,
321203,
321204,
326151,
326152,
326153,
326154,
326157,
326158,
326161,
326162,
326165,
326166,
326168,
326169,
326173,
326174,
326178,
326179,
326181,
326182,
326184,
326185,
326186,
326187,
326191,
326192,
326195,
326196,
326197,
326198,
326200,
326201,
326202,
326203,
326204,
326205,
326207,
326208,
326209,
326210,
326212,
326213,
326215,
326216,
333206,
333207,
336693,
344402,
349209,
349210,
349212,
349213,
349214,
349215,
349216,
349217,
349218,
349219,
349220,
349221,
349222,
349223,
349225,
349226,
349366,
349573,
349575,
349577,
349580,
349581,
349585,
349586,
349589,
349601,
349602,
349603,
349604,
349605,
349606,
349607,
359903,
359969,
359970,
359971,
359972,
360020,
360021,
360470,
360471,
360475,
360476,
360478,
360479,
360480,
360481,
360483,
360484,
360485,
360486,
360489,
360490,
360491,
360492,
360493,
360494,
360495,
360497,
360499,
360500,
360501,
360502,
360503,
360504,
360505,
360506,
360628,
360629,
360632,
366133,
366134,
366499,
366500,
366501,
366503,
366504,
366505,
366506,
366507,
366508,
366509,
366510,
366511,
366512,
366513,
366516,
366517,
366519,
366520,
366525,
366526,
366528,
366529,
366530,
366531,
366532,
366533,
366534,
366535,
366536,
366537,
367285,
367286,
441759,
441764,
441765,
},
["\"To Tirna Vaal\" - On Arrival Conversation"] = {
310144,
},
["Parejas de runas - Fácil"] = {
310145,
},
["Parejas de runas - Normal"] = {
310147,
},
["Parejas de runas - Difícil"] = {
310148,
},
["Parejas de runas - Extremo"] = {
310149,
},
["Parejas de runas - Extremísimo"] = {
310150,
},
["Parejas de runas - Victoria"] = {
310151,
310152,
310153,
310154,
310155,
310166,
},
["Marcar jinetes"] = {
310158,
},
["Enfoque abisal"] = {
310160,
},
["Detección de limo"] = {
310161,
313054,
},
["Summon: Crypt Reward 1 [DNT]"] = {
310162,
},
["Summon: Crypt Reward 2 [DNT]"] = {
310164,
},
["Summon: Crypt Reward 3 [DNT]"] = {
310165,
},
["Summon: Crypt Reward 4 [DNT]"] = {
310167,
},
["Summon: Crypt Reward 5 [DNT]"] = {
310168,
},
["Summon: Crypt Reward 6 [DNT]"] = {
310169,
},
["Summon: Crypt Reward 7 [DNT]"] = {
310170,
},
["Summon: Crypt Reward 8 [DNT]"] = {
310171,
},
["Summon: Crypt Reward 9 [DNT]"] = {
310172,
},
["Summon: Crypt Reward 10 [DNT]"] = {
310176,
},
["Manifestación del miedo"] = {
310180,
},
["Angustia espeluznante"] = {
310184,
313224,
},
["Flag Tracking Quest: Dunmira Saved"] = {
310187,
},
["Flag Tracking Quest: Alkorn Saved"] = {
310188,
},
["Fuerza humilde"] = {
310193,
},
["Investigando escombros"] = {
310194,
},
["Transporte de cápsula"] = {
310199,
},
["Teletransportación espejo: Criptas de la Catedral (Casa)"] = {
310200,
},
["Hora de barricas"] = {
310201,
},
["Cavando túnel de escape"] = {
310202,
1214187,
},
["Barricas de diversión"] = {
310209,
},
["Memoriatrix"] = {
310210,
},
["Matriz totémica"] = {
310212,
310218,
310219,
310220,
310221,
310222,
},
["Kill Credit - Codex Looted"] = {
310223,
},
["Flor de aguas profundas"] = {
310226,
310227,
310228,
310230,
310232,
},
["Invocar a Xennir"] = {
310229,
337183,
337184,
},
["Multiplicadores de combate"] = {
310233,
},
["Conclusión"] = {
310234,
},
["Mordedura putrefacta"] = {
310236,
},
["Jadeo de terror"] = {
310239,
},
["Cazando al Inquisidor Sorin"] = {
310240,
},
["Summon Temel: Inquisitor 1 [DNT]"] = {
310241,
},
["Sacar una ganancia: más 100"] = {
310242,
},
["Sacar una ganancia: más 50"] = {
310243,
},
["Maintain Summon Temel: Inquisitor 1 [DNT]"] = {
310244,
},
["Agarre del Vacío"] = {
310246,
310247,
313280,
313291,
1233794,
1233797,
1250054,
1250055,
},
["Lee Piedra de pecados del Inquisidor Sorin"] = {
310248,
},
["Cosechar ánima"] = {
310249,
},
["Exterior"] = {
310250,
},
["Susurro Xennir"] = {
310252,
},
["Sacar una ganancia: mercancía vil recolectada"] = {
310253,
},
["Cazando al Inquisidor Petre"] = {
310256,
},
["Maintain Summon Temel: Inquisitor 2 [DNT]"] = {
310257,
},
["Summon Temel: Inquisitor 2 [DNT]"] = {
310258,
},
["Lee Piedra de pecados del Inquisidor Petre"] = {
310259,
},
["Cazando a la Inquisidora Otilia"] = {
310261,
},
["Maintain Summon Temel: Inquisitor 3 [DNT]"] = {
310262,
},
["Summon Temel: Inquisitor 3 [DNT]"] = {
310263,
},
["Lee Piedra de pecados de la Inquisidora Otilia"] = {
310264,
},
["Cazando al Inquisidor Traian"] = {
310266,
},
["Maintain Summon Temel: Inquisitor 4 [DNT]"] = {
310267,
},
["Summon Temel: Inquisitor 4 [DNT]"] = {
310268,
},
["Lee Piedra de pecados del Inquisidor Traian"] = {
310269,
},
["Mirada desconcertante"] = {
310271,
},
["Cazando a la Alta inquisidora Gabi"] = {
310272,
},
["Maintain Summon Temel: Inquisitor 5 [DNT]"] = {
310273,
},
["Summon Temel: Inquisitor 5 [DNT]"] = {
310274,
},
["Lee Piedra de pecados de la Alta inquisidora Gabi"] = {
310275,
},
["Semilla volátil"] = {
310277,
},
["Cazando a la Alta inquisidora Radu"] = {
310278,
},
["Maintain Summon Temel: Inquisitor 6 [DNT]"] = {
310279,
},
["Summon Temel: Inquisitor 6 [DNT]"] = {
310280,
},
["Lee Piedra de pecados de la Alta inquisidora Radu"] = {
310281,
},
["Cazando a la Alta inquisidora Magda"] = {
310283,
},
["Maintain Summon Temel: Inquisitor 7 [DNT]"] = {
310284,
},
["Summon Temel: Inquisitor 7 [DNT]"] = {
310285,
},
["Lee Piedra de pecados de la Alta inquisidora Magda"] = {
310286,
},
["Corrupción concéntrica"] = {
310289,
310308,
310310,
310418,
310779,
310781,
310786,
310806,
310809,
},
["Cazando al Alto inquisidor Dacian"] = {
310290,
},
["Maintain Summon Temel: Inquisitor 8 [DNT]"] = {
310291,
},
["Summon Temel: Inquisitor 8 [DNT]"] = {
310292,
},
["Lee Piedra de pecados del Alto inquisidor Dacian"] = {
310293,
},
["Cazando al Gran inquisidor Nicu"] = {
310295,
},
["[DNT] Soul Ping"] = {
310296,
},
["Maintain Summon Temel: Inquisitor 9 [DNT]"] = {
310297,
},
["Summon Temel: Inquisitor 9 [DNT]"] = {
310299,
},
["Lee Piedra de pecados del Gran inquisidor Nicu"] = {
310300,
},
["Cazando a la Gran inquisidora Aurica"] = {
310303,
},
["Maintain Summon Temel: Inquisitor 10 [DNT]"] = {
310304,
},
["Summon Temel: Inquisitor 10 [DNT]"] = {
310305,
},
["Lee Piedra de pecados de la Gran inquisidora Aurica"] = {
310306,
},
["Vulnerabilidad volátil"] = {
310309,
},
["Arrastrar alma"] = {
310312,
},
["Conversación - Lentes decodificadores"] = {
310313,
},
["Conversation - Make Connections"] = {
310316,
},
["Traspaso de amenaza de Wekemara"] = {
310317,
},
["Conversation - Get Notcied"] = {
310318,
},
["Mirada de corruptor"] = {
310319,
310320,
310321,
310334,
310433,
},
["Ciénaga de corrupción"] = {
310322,
320515,
320516,
},
["Security Bypassed Visual"] = {
310328,
},
["Choque entrópico"] = {
310329,
310348,
},
["Contemplación del Vacío"] = {
310331,
310332,
310333,
310540,
},
["Disfraz D'yet"] = {
310336,
310338,
310339,
},
["Repleto de cabezas"] = {
310337,
},
["Engendrar aqir ácido"] = {
310340,
313441,
},
["Aqir ácido"] = {
310343,
310346,
310349,
312662,
313420,
316756,
},
["[DNT] Conversation - First Pack RP"] = {
310344,
},
["Rumores de demencia"] = {
310351,
310352,
310358,
310359,
310380,
310381,
},
["Demencia desatada"] = {
310361,
},
["Inmunidad de inquisidor"] = {
310364,
},
["Vistazo del Vacío"] = {
310390,
310393,
310396,
310404,
310406,
1223666,
1223667,
1223671,
1223715,
},
["Sacrificio a N'Zoth"] = {
310397,
},
["Listo para el sacrificio"] = {
310400,
},
["[DNT] Ping - Beam Puzzle Backup"] = {
310401,
},
["Frenesí devorador"] = {
310402,
310403,
313720,
315194,
1264670,
1264678,
1264755,
},
["Solidificación"] = {
310405,
},
["Diezmo de ánima"] = {
310408,
319038,
319059,
348597,
},
["Abominación - Elegir"] = {
310429,
},
["Inversión: Cansancio visual"] = {
310450,
},
["Inversión: No mires"] = {
310451,
},
["Armas de orden"] = {
310454,
311054,
311075,
311123,
312106,
312951,
314473,
387179,
387181,
387184,
387185,
440345,
},
["[DNT] Create Bearer Scroll"] = {
310456,
},
["[DNT] Create Watcher Scroll"] = {
310457,
},
["[DNT] Create Collector Scroll"] = {
310458,
},
["[DNT] Clean Up Soul Drag"] = {
310459,
},
["Inversión: Pies agostados"] = {
310462,
},
["[DNT] Soul Ping End"] = {
310465,
},
["Tamaño de feeris"] = {
310466,
},
["Tamaño de feeris - Cancelar"] = {
310467,
},
["Cancel Aura: Hunting Inquisitor 01 [DNT]"] = {
310473,
},
["Miasma de Vacío"] = {
310478,
310499,
},
["Vigilia de salvación"] = {
310479,
},
["Granada cascanueces"] = {
310484,
321269,
321271,
},
["Mina terrestre de las sombras"] = {
310485,
321278,
321283,
321346,
},
["Lanzador de bómbola"] = {
310486,
},
["Botas de redistribución de velocidad"] = {
310490,
322227,
322231,
330914,
},
["Cañón de interferencia gravimétrica"] = {
310492,
321635,
341717,
},
["TR4MP4-D3-4LM4"] = {
310493,
330338,
330609,
343987,
},
["Mutador dimensional"] = {
310495,
321405,
321422,
},
["Electrosalto"] = {
310496,
321419,
321425,
},
["Vindicador de daños"] = {
310497,
321473,
321476,
321503,
},
["Cancel Aura: Hunting Inquisitor 02 [DNT]"] = {
310498,
},
["Anteojos ectoplásmicos flexibles"] = {
310501,
},
["Cancel Aura: Hunting Inquisitor 03 [DNT]"] = {
310503,
},
["Anteojos ectoplásmicos con descarga a tierra"] = {
310504,
},
["Cancel Aura: Hunting Inquisitor 04 [DNT]"] = {
310505,
},
["Cancel Aura: Hunting Inquisitor 05 [DNT]"] = {
310506,
},
["Anteojos ectoplásmicos articulados"] = {
310507,
},
["Cancel Aura: Hunting Inquisitor 06 [DNT]"] = {
310508,
},
["Anteojos ectoplásmicos reforzados"] = {
310509,
},
["Cancel Aura: Hunting Inquisitor 07 [DNT]"] = {
310510,
},
["Cancel Aura: Hunting Inquisitor 08 [DNT]"] = {
310511,
},
["Cancel Aura: Hunting Inquisitor 09 [DNT]"] = {
310512,
},
["Microcapacitador necroestático"] = {
310513,
332979,
332992,
339564,
},
["Cancel Aura: Hunting Inquisitor 10 [DNT]"] = {
310514,
},
["Aceleradores hidrodinámicos"] = {
310515,
},
["9.0 Engineering - Modified Crafting Reagent 03"] = {
310516,
},
["9.0 Engineering - Modified Crafting Reagent 04"] = {
310517,
},
["Puñado de tornillos de lestrita"] = {
310522,
},
["9.0 Professions - REUSE ME"] = {
310523,
},
["Abrasivo de pulido poroso"] = {
310524,
},
["Resorte de espiral mortal"] = {
310525,
},
["Engranajes alimentados con gusanos"] = {
310526,
},
["9.0 Engineering - Reagent 06"] = {
310528,
},
["9.0 Engineering - Reagent 07"] = {
310529,
},
["9.0 Engineering - Reagent 08"] = {
310532,
},
["Agrandecedor de objetivo óptico"] = {
310533,
321533,
321536,
330038,
},
["Mira réflex infraverde"] = {
310534,
321532,
321535,
329666,
},
["Generador de agujeros de gusano: Tierras de las Sombras"] = {
310535,
},
["Inversor de fuerza de vida preciso"] = {
310536,
},
["Ingeniería de Shadowlands"] = {
310539,
310542,
},
["Acumulaciones del primigenio Alkorn"] = {
310551,
},
["Iniciar acumulaciones de Equilibrio de la Naturaleza"] = {
310553,
310558,
310569,
},
["Beam Visual"] = {
310554,
356005,
},
["Dañar a Dunmira"] = {
310559,
},
["Deterioro de Alkorn"] = {
310560,
312863,
},
["Rumores de traición"] = {
310561,
310563,
},
["Radiancia de Azeroth"] = {
310564,
310565,
314819,
316271,
318741,
318744,
318761,
318762,
318763,
318764,
319258,
},
["Acumulaciones de anciana Dunmira"] = {
310566,
},
["Llevar bandeja de aspirante"] = {
310568,
328840,
338429,
358517,
358539,
},
["[DNT] Heal Dunmira"] = {
310570,
},
["[DNT] Damage Alkorn"] = {
310571,
},
["Cancel All \"Balance of Nature\" Auras"] = {
310572,
312822,
},
["Cancel All Deterioration Auras"] = {
310575,
},
["[DNT] Cancel In Pod Choice Vehicle"] = {
310577,
},
["[DNT] Kill Credit: Prepare the Forge"] = {
310585,
324946,
},
["Cosmetic Cloak"] = {
310587,
},
["Summon Soul [DNT]"] = {
310589,
310628,
311777,
311788,
311878,
},
["Cosmetic - Ardenweald Druid State [DNT]"] = {
310590,
},
["Protector vigilante"] = {
310592,
310595,
310597,
310599,
310600,
310601,
310602,
},
["[DNT] Raw Material Visual"] = {
310598,
},
["[DNT] Commune with Tirna Vaal"] = {
310612,
},
["Disfraz de Rechazado"] = {
310616,
},
["Ping Soul Guardians [DNT]"] = {
310618,
},
["Piso tóxico"] = {
310619,
},
["Reverse Cast: Ritual Beam [DNT]"] = {
310621,
311995,
},
["En comunión con Tirna Vaal"] = {
310622,
},
["Absolviendo"] = {
310623,
312036,
313783,
321719,
325040,
325560,
329336,
346080,
},
["Comulgar con Tirna Vaal"] = {
310624,
},
["Cancel: Soul Ward [DNT]"] = {
310625,
},
["Reverse Cast: Summon Soul [DNT]"] = {
310626,
},
["Llevar pieza de ensamblaje"] = {
310630,
312488,
312589,
319398,
319399,
},
["Llevar bandeja de aspirante con carrete"] = {
310632,
},
["Llevar tela"] = {
310634,
},
["[DNT] Stack Test"] = {
310636,
},
["[DNT] Kill Credit: Aura Stacks"] = {
310637,
},
["Calor de la forja"] = {
310638,
},
["Oleada de ánima"] = {
310639,
323373,
331997,
},
["[DNT] Low Heat Warning"] = {
310641,
},
["[DNT] High Heat Warning"] = {
310642,
},
["[DNT] Anima Surge"] = {
310645,
},
["Agregar combustible"] = {
310646,
},
["Abrir ventilación"] = {
310647,
},
["[DNT] All Dialogue Cooldown"] = {
310650,
},
["[DNT] Forge Heat Area Restriction"] = {
310651,
},
["Bound Soul [DNT]"] = {
310652,
316770,
317279,
317280,
318404,
319576,
329361,
344901,
346745,
350912,
351354,
},
["Invocar escarabajos"] = {
310654,
},
["Animar primigenio Alkorn"] = {
310655,
},
["Backup Credit"] = {
310657,
342424,
1242169,
},
["Animar a anciana Dunmira"] = {
310658,
},
["Soul Ritual: Soul to Well [DNT]"] = {
310661,
316885,
325557,
},
["Carnada para lenguado perdido"] = {
310663,
331688,
},
["Carnada para seriola iridiscente"] = {
310664,
331692,
},
["Carnada para lucio branquiplateado"] = {
310665,
331690,
},
["Carnada para macabí moteado"] = {
310666,
331695,
},
["Carnada para piraña espinosa"] = {
310667,
331699,
},
["Carnada para bagre elíseo"] = {
310668,
331698,
},
["Caña de pescar adornada"] = {
310669,
},
["[DNT] Just Right Warning"] = {
310673,
},
["Caña de pescar de los negociantes - Aura de cebo"] = {
310674,
},
["Pesca de Shadowlands"] = {
310675,
310676,
},
["Espolvorear polvo de feeris"] = {
310677,
},
["[DNT] Cosmetic - Periodic Explosion"] = {
310678,
},
["Faja de calaveras"] = {
310679,
},
["[DNT] Armor Piece Cosmetic"] = {
310683,
},
["[DNT] Event Interrupt"] = {
310684,
},
["[DNT] Kill Credit: Assist Forgelite"] = {
310685,
},
["Transform [DNT]"] = {
310686,
400593,
431566,
465540,
467096,
},
["Mantenerse firme"] = {
310687,
},
["Inversión depravada"] = {
310688,
310691,
310692,
310693,
310694,
310695,
310696,
310697,
310698,
310699,
310703,
},
["Llamas segadoras"] = {
310690,
310705,
310710,
310711,
311194,
311195,
311202,
311947,
311959,
311964,
392953,
392955,
},
["Llevar bandeja de aspirante con orbe de ánima"] = {
310702,
},
["Summon Abomination - Visual"] = {
310707,
},
["Carry Me Away [DNT]"] = {
310716,
},
["Abomination - Ride V2"] = {
310717,
},
["Abomination - Ride V3"] = {
310718,
},
["Abomination - Ride V4"] = {
310719,
},
["Exterminación de élite"] = {
310720,
312456,
472241,
1215782,
1215783,
},
["Bendición humilde"] = {
310722,
},
["Despojar ánima"] = {
310724,
},
["Abomination - Sniff V2"] = {
310725,
},
["Abomination - Sniff V3"] = {
310726,
},
["Abomination - Sniff V4"] = {
310727,
},
["Trapped Soul [DNT]"] = {
310729,
},
["Abomination - DPS V2"] = {
310730,
},
["Abomination - DPS V3"] = {
310731,
},
["Abomination - DPS V4"] = {
310732,
},
["Abomination - Tank V2"] = {
310734,
},
["Abomination - Tank V3"] = {
310735,
},
["Abomination - Tank V4"] = {
310736,
},
["Tumor"] = {
310739,
},
["Summon Abomination - Reset"] = {
310742,
},
["Observando recuerdo"] = {
310743,
315330,
},
["El amo de las mentiras"] = {
310747,
},
["Mercancía vil"] = {
310751,
310759,
},
["Teletransporte: Durotar"] = {
310752,
},
["Llevar pergaminos en bandeja"] = {
310757,
},
["[DNT] Challenge Aspirant 01"] = {
310760,
},
["[DNT] Challenge Aspirant 02"] = {
310761,
},
["Vial de baba cáustica"] = {
310763,
},
["Cosecha depravada"] = {
310765,
327016,
},
["Llamada de las profundidades"] = {
310766,
},
["Summon Ancient Artifact"] = {
310767,
},
["Disfraz disponible"] = {
310774,
},
["Stoneborn Can Wake [DNT]"] = {
310778,
},
["Estatua de petronato"] = {
310782,
310978,
319098,
329351,
},
["Bombeo de sangre"] = {
310788,
310793,
319005,
319006,
},
["Abomination - Visual - Extra - Crown"] = {
310789,
},
["Generic Ride Aura Seat 1 with Flight"] = {
310791,
},
["Abomination - Visual - Extra - Gas"] = {
310802,
},
["La paciencia de Andira"] = {
310805,
328074,
},
["Abomination - Visual - Extra - Arrows"] = {
310810,
},
["Abomination - Visual - Prop - Green Doll"] = {
310811,
},
["La partida ha comenzado"] = {
310812,
},
["¡Qué aburrido eres!"] = {
310813,
},
["Abomination - Visual - Extra - Bugs"] = {
310815,
},
["Keeping Conversation"] = {
310816,
},
["Respuesta apropiada"] = {
310820,
},
["Abomination - Visual - Prop - Skull Protector"] = {
310824,
},
["Reactor de chispa"] = {
310827,
},
["Abomination - Visual - Extra - Impaled Skull"] = {
310828,
},
["Golpe desorientador"] = {
310830,
},
["Abomination - Visual - Extra - Papers"] = {
310831,
},
["Daga oscurecida"] = {
310834,
},
["Armas cargadas"] = {
310835,
},
["Abanico de cuchillos sombríos"] = {
310836,
},
["Void Trap Ping"] = {
310837,
},
["Flagelo lóbrego"] = {
310838,
},
["Réquiem de las profundidades"] = {
310839,
310840,
},
["Sanación de las sombras"] = {
310842,
},
["Punición oscura"] = {
310845,
},
["Anillo de nubes vertical"] = {
310850,
},
["[DNT] Feign Death - Azerite Shards"] = {
310853,
},
["Invocar fauno"] = {
310854,
310867,
313367,
313368,
},
["Transporte de bobinas"] = {
310857,
},
["[DNT] Kill Credit: First Cleansing Completed"] = {
310858,
},
["[DNT] Magni Teleport Out"] = {
310859,
},
["[DNT] Kill Credit: Vesper of Clarity"] = {
310860,
},
["[DNT] Kill Credit: Reflect on Life"] = {
310861,
},
["[DNT] Kill Credit: Don the Vestments"] = {
310862,
},
["Vestimentas de ritual kyrianas"] = {
310863,
314669,
},
["Campaneo"] = {
310864,
},
["Abomination - Visual - Extra - Collector Dash"] = {
310865,
},
["Sandalias de tela velada"] = {
310869,
},
["Toga de tela velada"] = {
310870,
},
["Esclavina de tela velada"] = {
310871,
},
["Mitones de tela velada"] = {
310872,
},
["Caperuza de tela velada"] = {
310873,
},
["Pantalones de tela velada"] = {
310874,
},
["Bufas de tela velada"] = {
310875,
},
["Cinturón de tela velada"] = {
310876,
},
["Brazales de tela velada"] = {
310877,
},
["Sandalias de velo lúgubre"] = {
310878,
332030,
332065,
338997,
350378,
},
["Toga de velo lúgubre"] = {
310879,
332031,
332066,
338996,
},
["Esclavina de velo lúgubre"] = {
310880,
332032,
332067,
338995,
},
["Mitones de velo lúgubre"] = {
310881,
332033,
332068,
338998,
},
["Caperuza de velo lúgubre"] = {
310882,
332034,
332069,
339000,
},
["Pantalones de velo lúgubre"] = {
310883,
332035,
332070,
339001,
},
["Bufas de velo lúgubre"] = {
310884,
332036,
332071,
339002,
},
["Cinturón de velo lúgubre"] = {
310885,
332037,
332072,
339003,
},
["Brazales de velo lúgubre"] = {
310886,
332038,
332073,
339004,
},
["Borceguíes sombralazo"] = {
310896,
},
["Túnica sombralazo"] = {
310897,
},
["Capa sombralazo"] = {
310898,
},
["Manijas sombralazo"] = {
310899,
},
["Capucha sombralazo"] = {
310900,
},
["Calzas sombralazo"] = {
310901,
},
["Manto sombralazo"] = {
310902,
},
["Cordón sombralazo"] = {
310903,
},
["Puños sombralazo"] = {
310904,
},
["Venda de tela velada gruesa"] = {
310923,
},
["Venda de tela velada"] = {
310924,
},
["Faltriquera de artesano"] = {
310933,
332684,
},
["Encantamiento de hilo de hechizo 01"] = {
310941,
310946,
},
["Encantamiento de hilo de hechizo 02"] = {
310942,
310947,
},
["Encantamiento de hilo de hechizo 03"] = {
310943,
310948,
},
["Sastrería de Shadowlands"] = {
310949,
310950,
},
["Embate cargado"] = {
310951,
310952,
310954,
311071,
311072,
368465,
368466,
368712,
368714,
382768,
382780,
382783,
},
["Mariposa amistosa"] = {
310953,
},
["Fingir muerte permanente (Ligado, sentado)"] = {
310955,
},
["Anulación - Mostrar poder"] = {
310957,
310958,
317552,
324062,
324185,
327013,
391554,
394104,
407698,
},
["Vistazo a la locura"] = {
310960,
},
["Periodic: Cast Missile [DNT]"] = {
310970,
312025,
354470,
},
["Missile: Summon Manifestation [DNT]"] = {
310972,
312026,
354471,
},
["Estela de éter"] = {
310974,
310975,
},
["Summon Manifestation [DNT]"] = {
310977,
312027,
354472,
},
["Vomitivo"] = {
310979,
},
["Material aleatorio de Fauces"] = {
310981,
310982,
},
["Alas de Twigin"] = {
310988,
310989,
310993,
337699,
337700,
341685,
347904,
},
["Pararse aquí"] = {
310990,
1269335,
},
["Cosmetic - ChannelCastOmni Breakable (Revendreth Anima)"] = {
310991,
},
["Planeo de Twigin"] = {
310994,
310997,
343514,
},
["Llevar silla"] = {
310995,
},
["Aterrizaje de Twigin"] = {
310996,
},
["Trampa de cesta activada"] = {
310998,
311771,
},
["Invocar a Wig'nit"] = {
310999,
311006,
323307,
323308,
},
["Llevar reliquias de rodillas"] = {
311001,
},
["Llevar tetera"] = {
311008,
},
["Cosmetic - Hold Candelabra (Dredger)"] = {
311009,
},
["Discussion Credit"] = {
311011,
311012,
},
["Erupción monstruosa"] = {
311014,
311015,
311016,
},
["Invocar espíritu de ardilla"] = {
311022,
311024,
328233,
},
["Machaque siniestro"] = {
311023,
314883,
},
["[DNT] Unused"] = {
311026,
321983,
375702,
},
["Médico de la peste"] = {
311033,
},
["Gratitud tácita"] = {
311035,
},
["[DNT] Summon Malfunctioning Gatamatos"] = {
311038,
},
["Viaje a la locura"] = {
311041,
},
["[DNT] Force Cast Meditation"] = {
311044,
},
["Invocar espíritu de nutria"] = {
311047,
311048,
},
["Bañándose"] = {
311049,
},
["Defensa firme"] = {
311052,
311073,
},
["Llegar"] = {
311053,
},
["Invocar espíritu de felino"] = {
311055,
311056,
},
["Maw Cosmetic"] = {
311057,
313045,
326326,
347433,
},
["Cubierto de polvo resplandeciente"] = {
311058,
},
["Invocar espíritu de búho"] = {
311059,
311060,
},
["Inspeccionar cesta"] = {
311062,
},
["[DNT] Soul Mirror Cover"] = {
311063,
},
["[DNT] Trigger 01"] = {
311064,
},
["[DNT] Credit Ping"] = {
311067,
},
["Introspección profunda"] = {
311068,
311077,
311079,
},
["Enterrar"] = {
311069,
1306828,
},
["[DNT] Summon Wave 01 Creature"] = {
311070,
},
["Carga enloquecida"] = {
311074,
311081,
311084,
},
["[DNT] Summon Wave 02 Creature"] = {
311076,
},
["[DNT] Trigger 02"] = {
311078,
},
["[DNT] Trigger 03"] = {
311082,
},
["Kyrian"] = {
311083,
321076,
341774,
},
["Claridad abrumadora"] = {
311085,
},
["Cancel and Cleanup conversations [DNT]"] = {
311087,
},
["Enterrar gorm"] = {
311088,
},
["Controlador de domo"] = {
311089,
318797,
318800,
},
["Condensación del Vacío"] = {
311091,
311097,
311098,
},
["Ping Squirrel"] = {
311092,
326677,
},
["Agarre a la pared"] = {
311096,
312354,
},
["Cancel Bury Gorm"] = {
311100,
},
["Cancel All Spirit Summons"] = {
311101,
},
["[DNT] Magni Teleport In"] = {
311102,
},
["Aliento a menta"] = {
311103,
},
["Cordones de gasa"] = {
311107,
},
["Ammi Conversation"] = {
311108,
},
["Sostener manzana"] = {
311114,
},
["Sacudida de alas de Twigin"] = {
311115,
},
["Espíritu de nutria recién rescatado"] = {
311118,
},
["Espíritu de felino recién rescatado"] = {
311119,
},
["Espíritu de búho recién rescatado"] = {
311120,
},
["Caparazón serrado"] = {
311121,
},
["Jurarruna"] = {
311125,
},
["Corte del Invierno"] = {
311126,
},
["Caída del pecado"] = {
311127,
},
["[DNT] Ping - Sanctuary RP"] = {
311128,
},
["Energía tranquilizante"] = {
311129,
},
["Descarga de ánima"] = {
311133,
318221,
318223,
319296,
319297,
323538,
324526,
327014,
328601,
336768,
343622,
358603,
358604,
358606,
362383,
364236,
364241,
},
["Cosmetic - Pouring Liquid"] = {
311134,
316196,
},
["Gatamados está cerca"] = {
311135,
311157,
347859,
},
["Inspeccionar atrapasueños"] = {
311136,
},
["Potenciación de ánima"] = {
311137,
},
["Regeneración de ánima"] = {
311138,
326540,
330775,
330937,
345563,
},
["Tocar arpa"] = {
311139,
346012,
371097,
386734,
},
["Kill Credit: Dreamcatcher Filled"] = {
311140,
},
["Periodic - Credit for filling Dreamcatcher"] = {
311141,
},
["[DNT] Dismiss Gatamatos"] = {
311142,
},
["Cadence Conversation"] = {
311146,
},
["Conversación, grupo 1"] = {
311147,
},
["Aullido de tormenta"] = {
311148,
311149,
311155,
436420,
436421,
},
["Conversación, grupo 2"] = {
311150,
},
["Conversación, grupo 3"] = {
311151,
},
["Conversación, grupo 4"] = {
311152,
},
["Conversación, grupo 5"] = {
311153,
},
["Eliminar todas las elecciones"] = {
311154,
},
["[DNT] Summon Gatamatos"] = {
311156,
347860,
},
["Regeneración de pesadilla"] = {
311161,
},
["Madre de serpientes"] = {
311164,
311165,
311169,
311170,
311171,
},
["Silla ornamentada"] = {
311174,
311175,
},
["Vistazo al infinito"] = {
311176,
314118,
314125,
},
["Ánima insuflada"] = {
311179,
},
["Defensor de Torghast"] = {
311180,
},
["Teletransportación espejo: Torre Redelav"] = {
311183,
},
["Aliento de los moribundos"] = {
311185,
311186,
311187,
311188,
},
["Alimentación"] = {
311190,
312451,
312461,
317008,
359936,
367764,
377990,
382067,
382069,
382072,
382073,
383139,
},
["Cosmetic - ChannelCastOmni Breakable (Venthyr - Sinstone + Anima)"] = {
311191,
},
["Poderío elíseo"] = {
311193,
357996,
364930,
},
["Llevar piedra de pecados 1"] = {
311196,
},
["Llévame hacia Ciudad de Mecalópolis"] = {
311204,
},
["Granada goblin de propulsión a cohete"] = {
311205,
},
["¡Larga vida al rey!"] = {
311208,
},
["Fuerza unificada"] = {
311210,
311211,
311212,
311213,
311304,
311306,
313643,
},
["Chispa de inspiración"] = {
311214,
311215,
311216,
311217,
},
["Teletransporte: Banda de N'Zoth"] = {
311219,
},
["Puerto de máquina topo al Tragapenas (Portal)"] = {
311220,
},
["Marcar invocaciones"] = {
311221,
312444,
314499,
364093,
386929,
386932,
},
["Anillo de limpieza"] = {
311224,
311226,
},
["Teletransporte: Wrathion"] = {
311227,
},
["Teletransporte: Maut"] = {
311228,
},
["Confiscando..."] = {
311229,
},
["Teletransporte: Profeta Skitra"] = {
311230,
},
["Orbe guía"] = {
311231,
},
["Teletransporte: Ka'zir y Zek'tix"] = {
311232,
},
["Teletransporte: Inquisidora oscura Xanesh"] = {
311233,
},
["Teletransporte: Vexiona"] = {
311234,
},
["Teletransporte: Shad'har, el insaciable"] = {
311235,
},
["Teletransporte: Il'gynoth, Corrupción renacida"] = {
311236,
},
["Teletransporte: Ra-Den, el Despojado"] = {
311237,
},
["Teletransporte: Drest'agath"] = {
311238,
},
["Teletransporte: Caparazón de N'Zoth"] = {
311239,
},
["Teletransporte: Mente de N'Zoth"] = {
311240,
},
["Huevos vivaces"] = {
311242,
},
["[DNT] Cosmetic Area Trigger"] = {
311243,
},
["Desaparición de invocaciones de Orbe guía"] = {
311244,
},
["Gracia de Kalisthene"] = {
311245,
},
["[DNT] Placeholder RP Ping"] = {
311246,
},
["Vial de autopreservación"] = {
311248,
},
["Placeholder: Covenent Ability"] = {
311251,
},
["Ánima drenada"] = {
311253,
311298,
319895,
},
["Coilhead Kill"] = {
311254,
},
["Kill Credit: Dreamcatcher Reached"] = {
311263,
},
["Invocación desde las profundidades"] = {
311266,
},
["Certificado de expedicionario"] = {
311270,
},
["Lanzar poder"] = {
311271,
},
["Recolectar energía"] = {
311274,
},
["Cadáver infestado"] = {
311275,
},
["Misiva traicionera"] = {
311276,
},
["Regeneración de éter"] = {
311277,
},
["Llevando un barril de ánima"] = {
311278,
311286,
},
["Extrayendo ánima"] = {
311281,
311282,
311283,
311284,
313090,
323368,
},
["Ágatha"] = {
311289,
},
["Abominación de Bastión"] = {
311290,
343929,
},
["Tótem de carillón"] = {
311293,
312955,
324386,
324519,
324520,
324522,
324549,
356790,
356791,
375956,
375961,
375962,
375963,
375964,
375973,
},
["[DNT] Broken Effect"] = {
311294,
},
["Cola para Costa Oscura (Heroico)"] = {
311301,
},
["[DNT] Broken Floor"] = {
311307,
},
["Fuerza del celador"] = {
311308,
311309,
311310,
311311,
},
["Inversión: Persecución de las sombras"] = {
311312,
},
["[DNT] Summon Tentacle"] = {
311313,
},
["Conversación: Sentado"] = {
311319,
},
["Golpes rematadores"] = {
311320,
311321,
},
["Cuchilla maldita"] = {
311323,
},
["Clic"] = {
311324,
},
["Patrones de tormento"] = {
311330,
311334,
311335,
311336,
311395,
},
["Cola para la Batalla de Costa Oscura (Heroico)"] = {
311337,
},
["Cola para la Batalla de Costa Oscura heroica"] = {
311341,
},
["Transformación del can del averno"] = {
311346,
311347,
311350,
311352,
311356,
311357,
},
["[DNT] Tentacle Death"] = {
311351,
311353,
},
["Corona de flores de Gunn"] = {
311354,
},
["Void Realm Phase In"] = {
311358,
},
["Conseguir la montura de abeja"] = {
311359,
},
["Ordenando"] = {
311360,
},
["Kill Credit: Eat the Grand Feast"] = {
311365,
},
["Toque del corruptor"] = {
311367,
311401,
},
["Alineación paralela"] = {
311371,
311372,
},
["[DNT] Generic - Flying Kyrian Beam Channel"] = {
311374,
336607,
},
["[DNT] Generic - Flying Kyrian Channel Omni"] = {
311375,
},
["[DNT] Generic - Flying Kyrian Channel Directed"] = {
311376,
},
["[DNT] Collapsing"] = {
311377,
311379,
},
["Emanaciones crepusculares"] = {
311378,
311380,
},
["Kill Credit: Calibrated Mawstone Used"] = {
311381,
},
["Disección del Vacío"] = {
311382,
1266715,
1266718,
},
["Sincronizando..."] = {
311384,
},
["Lanzar polvo suavepétalo"] = {
311385,
},
["Colapsando"] = {
311387,
311565,
311620,
420207,
465547,
},
["Locura: Entomofobia"] = {
311389,
311390,
311521,
311524,
311525,
311526,
311527,
},
["[DNT] Channel Anima"] = {
311391,
311393,
},
["Efusión"] = {
311394,
},
["Haz de cable estático"] = {
311396,
},
["[DNT] Shock"] = {
311397,
},
["Blandir hoja"] = {
311399,
311400,
},
["Sangre acelerada"] = {
311402,
},
["Tinta umbría"] = {
311405,
},
["Tinta luminosa"] = {
311406,
},
["Códice de los recién fallecidos"] = {
311408,
},
["Contrato: Los Ascendidos"] = {
311409,
311458,
},
["Contrato: Los Cazadores salvajes"] = {
311410,
311459,
},
["Contrato: El Ejército Inmortal"] = {
311411,
311460,
},
["Contrato: Corte de Cosechadores"] = {
311412,
311457,
},
["Molienda de flores de muerte en masa"] = {
311413,
},
["Molienda de antorchas de la vigilia"] = {
311414,
},
["Molienda de viudalias en masa"] = {
311415,
},
["Molienda de corraíces en masa"] = {
311416,
},
["Molienda de gloria creciente en masa"] = {
311417,
},
["Molienda de sombranoche en masa"] = {
311418,
},
["Escrito del asalto de tumbas"] = {
311423,
311649,
311650,
},
["Códice de la mente serena"] = {
311424,
324028,
324029,
},
["Tomo de la mente serena"] = {
311425,
321923,
},
["Naipe de la Luna Negra de muerte"] = {
311441,
},
["[DNT] [REUSE ME] [MTMM]"] = {
311443,
},
["Mazo indómito"] = {
311444,
},
["Runa vantus: Alachillona"] = {
311445,
311500,
},
["Runa vantus: Destructor hambriento"] = {
311446,
311501,
},
["Runa vantus: Artificiero Xy'mox"] = {
311447,
311502,
367123,
367124,
},
["Runa vantus: Salvación del Rey Sol"] = {
311448,
311503,
},
["Runa vantus: Lady Inerva Venanegra"] = {
311449,
311504,
},
["Runa vantus: El Concilio de Sangre"] = {
311450,
311505,
},
["Runa vantus: Fangopuño"] = {
311451,
311506,
},
["Runa vantus: Generales de la Legión Pétrea"] = {
311452,
311507,
},
["Runa vantus: Castillo Nathria"] = {
311453,
311685,
},
["CM cosméticos de criatura de Despellejar alma"] = {
311455,
},
["Estallido ensordecedor"] = {
311456,
},
["Escrito de entereza sobrenatural"] = {
311461,
},
["Escrito de gritos de batalla sobrenaturales"] = {
311462,
},
["Escrito de intelecto sobrenatural"] = {
311463,
},
["As de podredumbre"] = {
311464,
},
["Dos de podredumbre"] = {
311465,
},
["Tres de podredumbre"] = {
311466,
},
["Cuatro de podredumbre"] = {
311467,
},
["Cinco de podredumbre"] = {
311468,
},
["Seis de podredumbre"] = {
311469,
},
["Siete de podredumbre"] = {
311470,
},
["Ocho de podredumbre"] = {
311471,
},
["As de reposo"] = {
311474,
},
["Dos de reposo"] = {
311475,
},
["Tres de reposo"] = {
311476,
},
["Cuatro de reposo"] = {
311477,
},
["Cinco de reposo"] = {
311478,
},
["Seis de reposo"] = {
311479,
},
["Siete de reposo"] = {
311480,
},
["Ocho de reposo"] = {
311481,
},
["As de voracidad"] = {
311483,
},
["Dos de voracidad"] = {
311484,
},
["Tres de voracidad"] = {
311485,
},
["Cuatro de voracidad"] = {
311486,
},
["Cinco de voracidad"] = {
311487,
},
["Seis de voracidad"] = {
311488,
},
["Siete de voracidad"] = {
311489,
},
["Ocho de voracidad"] = {
311490,
},
["Celeridad voraz"] = {
311491,
},
["As de indómito"] = {
311492,
},
["Dos de indómito"] = {
311493,
},
["Tres de indómito"] = {
311494,
},
["Cuatro de indómito"] = {
311495,
},
["Cinco de indómito"] = {
311496,
},
["Seis de indómito"] = {
311497,
},
["Siete de indómito"] = {
311498,
},
["Ocho de indómito"] = {
311499,
},
["Coágulo de sangre"] = {
311508,
434242,
439209,
439210,
},
["Explosión de sangre coagulada"] = {
311509,
},
["Invocar fantasmas"] = {
311511,
311515,
},
["[DNT] Germinating Spore"] = {
311514,
},
["¡Activa el interruptor!"] = {
311519,
},
["Invocar a MekkaT"] = {
311542,
},
["Cosméticos de criatura de alma despellejada"] = {
311543,
},
["Blandir hacha"] = {
311549,
343592,
343596,
343598,
343600,
343602,
},
["Miedo al Vacío"] = {
311550,
311552,
},
["Marca de combate"] = {
311553,
311554,
431854,
436276,
459361,
},
["[DNT] Origination Protocol Image"] = {
311555,
},
["Locura: Resolución volátil"] = {
311557,
311560,
},
["Resolución volátil"] = {
311558,
311631,
311638,
},
["[DNT] Summon Minos Mobs"] = {
311559,
},
["[DNT] Summon Nikolon"] = {
311566,
351247,
},
["[DNT] Dummy Ping - Leave Area Trigger"] = {
311567,
},
["[DNT] Dummy Ping - Enter Area Trigger"] = {
311569,
},
["Despertando a Mekkatorque"] = {
311573,
},
["Hendidura monstruosa"] = {
311574,
},
["Órgano dañado"] = {
311577,
},
["Invitado"] = {
311578,
},
["[DNT] Personal Phase"] = {
311580,
315286,
321154,
350822,
},
["[DNT] Instantly Despawn Personal Phase"] = {
311582,
},
["[DNT] Force Nearby Players to Send Event"] = {
311585,
311588,
311590,
},
["[DNT] Send Event 02"] = {
311586,
},
["[DNT] Send Event 03"] = {
311587,
},
["[DNT] Send Event 04"] = {
311589,
},
["Void Orb Stalker Visual"] = {
311591,
},
["Rayo de Orbe del Vacío"] = {
311592,
},
["[DNT] Attack of the Dark Kyrian RTC - FTB"] = {
311593,
},
["Recipiente de visiones horribles"] = {
311594,
311597,
311599,
313708,
313710,
},
["[DNT] Attack of the Dark Kyrian RTC"] = {
311595,
},
["Visiones coalescentes"] = {
311600,
},
["[DNT] Formation Selection"] = {
311601,
311604,
311605,
},
["Kill Credit -Latchpick Looted"] = {
311607,
},
["Kill Credit - Lens Looted"] = {
311608,
},
["Aparición de Psychus"] = {
311609,
},
["Transformación de acechador de Ojo de la Mente"] = {
311610,
},
["Mostrar la necrópolis"] = {
311611,
323907,
},
["Abomination - Visual - Extra - Flies"] = {
311612,
},
["Abomination - Visual - Prop - Pirate Flag"] = {
311613,
},
["Abomination - Visual - Prop - Top Hat"] = {
311614,
},
["Abomination - Visual - Prop - Dash's Pack"] = {
311615,
},
["Elección de expansión - Alianza"] = {
311616,
},
["Lentes decodificadores"] = {
311617,
311618,
311640,
},
["Teletransporte de Ojo de la Mente"] = {
311621,
},
["Torrente ardiente"] = {
311623,
311624,
311627,
},
["Mazo de reposo"] = {
311625,
333812,
},
["Crear mazo indómito"] = {
311626,
},
["Crear mazo de voracidad"] = {
311628,
},
["Mazo de podredumbre"] = {
311629,
},
["Arrojar saco de monedas pesado"] = {
311630,
311635,
},
["Saco de monedas pesado"] = {
311633,
311644,
},
["Ojo misterioso"] = {
311636,
321044,
},
["Viento siniestro"] = {
311639,
1258174,
1260720,
},
["Kill Credit: All Gorm Burrows Collapsed"] = {
311642,
},
["Piedra de hogar a Tumba de Faol"] = {
311643,
},
["Insignia rajani"] = {
311646,
},
["Insignia del Acuerdo de Uldum"] = {
311647,
},
["Neblina pululante"] = {
311648,
311730,
312546,
337043,
},
["Piedra de purificación"] = {
311651,
},
["Enfoque de reparación"] = {
311653,
},
["Invocar matriarca gorm"] = {
311658,
312446,
},
["Devorado por completo"] = {
311659,
},
["Llegada de la matriarca gorm"] = {
311662,
},
["Cosmetic - Hold Lantern - Breakable (Venthyr)"] = {
311665,
},
["Cancel Shortcut Summon (DNT)"] = {
311669,
344030,
397930,
},
["Invocar vuelo de dragón"] = {
311670,
397925,
},
["Shortcut Summon (DNT)"] = {
311671,
311779,
311874,
344033,
397926,
},
["Cancel Vehicle Shortcut (DNT)"] = {
311673,
344031,
397929,
},
["Babosa pestenato"] = {
311675,
311676,
312833,
},
["Ayuda de dragón"] = {
311677,
397924,
},
["Pergamino de teletransporte al Nexo"] = {
311678,
},
["Cultist Boss - Arena Visuals"] = {
311679,
},
["Pergamino de campamento de Tirisfal"] = {
311681,
},
["Orden de búsqueda"] = {
311682,
311735,
311739,
323388,
323419,
340772,
340809,
340810,
340820,
340821,
},
["Guardián rúnico"] = {
311683,
311693,
},
["Rune Visual Zap"] = {
311684,
},
["Columna de guardián de almas"] = {
311688,
},
["Aguja de guardián de almas"] = {
311689,
},
["Salto celestial a los Claros de Tirisfal"] = {
311694,
311695,
},
["Instalando dispositivo"] = {
311702,
},
["Pergamino de Castel Darrow"] = {
311703,
},
["Pergamino de Bosque del Ocaso"] = {
311704,
311709,
},
["Piedra de hogar a Bahía del Botín"] = {
311705,
},
["Instruyendo..."] = {
311710,
},
["Pergamino de las Tierras Devastadas"] = {
311711,
311800,
},
["Pergamino del Bosque de Elwynn"] = {
311712,
},
["Plaga modificada"] = {
311713,
},
["Kill Credit - 1st Portal"] = {
311717,
321816,
},
["Tomar la ciudad"] = {
311718,
},
["Escolta fallida"] = {
311719,
},
["Abomination - Visual - Prop - Tea Table"] = {
311720,
},
["Desechos de plaga"] = {
311723,
},
["Mención de batalla"] = {
311724,
},
["Otorgar elixir"] = {
311725,
},
["Fly to Shield Hill (DNT)"] = {
311728,
311729,
},
["Furia del Manto de Oso"] = {
311736,
},
["Shield Hill Teleport (DNT)"] = {
311737,
},
["Ride Hippogryph (DNT)"] = {
311740,
311741,
311742,
311751,
},
["Piedra de hogar a Tumba de Uther"] = {
311749,
},
["Empowered Flying [DNT]"] = {
311752,
},
["Empowered Flying - Moving Fast [DNT]"] = {
311753,
},
["Rastreo desactivado"] = {
311754,
311968,
},
["Rastreo activado"] = {
311755,
311971,
},
["Acercándose"] = {
311756,
},
["Advertencia: Temblores"] = {
311757,
},
["Trap Self [DNT]"] = {
311762,
317352,
319710,
319929,
},
["Casa Espantazarza"] = {
311768,
},
["Obtención de cordura"] = {
311776,
},
["Invocar elemental de aire"] = {
311778,
311780,
},
["Casa Prímula"] = {
311781,
},
["Casa Venanegra"] = {
311782,
},
["Casa Vinorrancio"] = {
311783,
},
["Casa Pantanoscuro"] = {
311784,
},
["Casa Colmillo Pecador"] = {
311785,
},
["Arrojando cresas"] = {
311786,
},
["Entrada de vehículo uno de Twigin"] = {
311787,
},
["Contracción y resurgimiento (1 segundo)"] = {
311790,
},
["Aura de movimiento de Margarita"] = {
311793,
},
["Twigin's Ride Aura"] = {
311795,
},
["La Acusadora abandona la cripta"] = {
311797,
},
["Pergamino de Karazhan"] = {
311798,
},
["Invocar cresa"] = {
311799,
},
["Consejo útil"] = {
311801,
311802,
311803,
},
["[DNT] Summon Andira"] = {
311804,
312096,
},
["Interruptor"] = {
311809,
},
["Escucha el anuncio"] = {
311817,
},
["Matriarca gorm alejada"] = {
311821,
312654,
312673,
},
["Recompensa de Contendiente corrupto"] = {
311822,
311823,
311824,
311825,
311826,
},
["Rastrear a la matriarca gorm"] = {
311827,
311965,
},
["Pesadilla recurrente"] = {
312486,
},
["Agonía periódica - Tirón del estado del mundo"] = {
311828,
},
["80% de salud"] = {
311833,
},
["70% de salud"] = {
311834,
},
["60% de salud"] = {
311835,
},
["Recompensa de Combatiente corrupto"] = {
311838,
311839,
311840,
311841,
311842,
},
["FX Test Spell"] = {
311843,
},
["Recompensa de Rival corrupto"] = {
311844,
313403,
313405,
313407,
313411,
},
["Andira está cerca"] = {
311846,
312097,
},
["Que no se apaguen las velas"] = {
311847,
},
["Jarra de pureza"] = {
311850,
311851,
},
["Invocar a Erazmin"] = {
311854,
},
["Tripulación de la banda de la ciudad"] = {
311855,
},
["Jarra del granero"] = {
311857,
311858,
},
["Cúmulo de joyas versátil"] = {
311859,
},
["Recompensa de Élite corrupto"] = {
311860,
},
["Jarra de jade"] = {
311861,
311862,
},
["Cúmulo de joyas mortal"] = {
311863,
},
["Cúmulo de joyas magistral"] = {
311864,
},
["Cúmulo de joyas veloz"] = {
311865,
},
["Jubón de joyas versátil"] = {
311866,
},
["Jubón de joyas abarcador"] = {
311867,
},
["Jubón de joyas mortal"] = {
311868,
},
["Jubón de joyas magistral"] = {
311869,
},
["Jubón de joyas revitalizante"] = {
311870,
325492,
},
["Jubón de joyas veloz"] = {
311871,
},
["Invocar cometa de Li-Li"] = {
311873,
},
["9.x Jewelcrafting - Cut Prim Stat Gem - STR"] = {
311875,
},
["9.x Jewelcrafting - Cut Prim Stat Gem - AGI"] = {
311876,
},
["9.x Jewelcrafting - Cut Prim Stat Gem - INT"] = {
311879,
},
["Sortija de lestrita mortal"] = {
311880,
},
["Sortija de lestrita veloz"] = {
311881,
},
["Sortija de lestrita magistral"] = {
311882,
},
["Sortija de lestrita versátil"] = {
311883,
},
["Anillo de sinvyr mortal"] = {
311884,
},
["Anillo de oxxina veloz"] = {
311885,
},
["Anillo de fedrum magistral"] = {
311886,
},
["Anillo de solenio versátil"] = {
311887,
},
["Lanzamiento de disco"] = {
311889,
311922,
},
["Flexionando"] = {
311890,
},
["Prepararse"] = {
311891,
460020,
1281377,
},
["[DNT] Demi Lich Minigame Tracking Aura"] = {
311892,
},
["Marcado por el Vacío"] = {
311893,
311912,
311986,
401179,
401180,
1280015,
1280016,
1280023,
1280024,
1282399,
},
["Remove a Stack of Demi Lich Minigame Tracking Aura"] = {
311894,
},
["Set Dressing 1"] = {
311895,
},
["Trigger Remove Candle"] = {
311896,
},
["Piedra de hogar a Claro de la Luna"] = {
311897,
},
["Encender vela"] = {
311899,
1266697,
},
["Kill Credit: Gorm Matriarch Final Found"] = {
311900,
},
["Favor de Gunn"] = {
311901,
},
["Gargantilla de lestrita mortal"] = {
311902,
},
["Gargantilla de lestrita veloz"] = {
311903,
},
["Gargantilla de lestrita magistral"] = {
311904,
},
["Gargantilla de lestrita versátil"] = {
311905,
},
["Collar de sinvyr mortal"] = {
311906,
},
["Collar de oxxina veloz"] = {
311907,
},
["Collar de fedrum magistral"] = {
311908,
},
["Collar de solenio versátil"] = {
311909,
},
["Set Dressing 2"] = {
311910,
},
["Set Dressing 3"] = {
311911,
},
["Hacer desaparecer todas las almas"] = {
311913,
},
["Escuchando"] = {
311915,
374669,
374953,
375008,
},
["Fly to Mistmantle (DNT)"] = {
311917,
311918,
},
["¡Aplaudir!"] = {
311927,
},
["Prospección en masa de lestrita"] = {
311948,
},
["Prospección en masa de solenio"] = {
311949,
},
["Prospección en masa de oxxina"] = {
311950,
},
["Prospección en masa de fedrum"] = {
311951,
},
["Prospección en masa de sinvyr"] = {
311952,
},
["Prospección en masa de eletio"] = {
311953,
},
["[DNT] Track Gorm Matriarch"] = {
311955,
},
["Fly to Lea Stonepaw (DNT)"] = {
311956,
311958,
},
["[DNT] Tracking Off"] = {
311961,
},
["[DNT] Tracking On"] = {
311962,
},
["Joyería de Shadowlands"] = {
311967,
311969,
},
["Cancel All Tracking"] = {
311974,
},
["Bound Soul: Kael'thas [DNT]"] = {
311978,
},
["Anclaje de cordura"] = {
311980,
311983,
311987,
},
["Teleport To Current Target [DNT]"] = {
311982,
400070,
1314439,
1314443,
},
["Learn Zen Pilgrimage (DNT)"] = {
311988,
},
["Abrir Visión"] = {
311992,
311996,
},
["Kill Credit: Foreman Magrok confronted"] = {
311994,
},
["Elección de expansión - Horda"] = {
311997,
343923,
},
["Espina en pata"] = {
311999,
312006,
312011,
},
["Ritual Crew [DNT]"] = {
312000,
},
["Summon: The Accuser [DNT]"] = {
312002,
312074,
},
["Summon: Ritualist 1 [DNT]"] = {
312004,
},
["Summon: Ritualist 2 [DNT]"] = {
312005,
},
["Maintain Summon: Soul 3 [DNT]"] = {
312009,
},
["Summon Soul 2 [DNT]"] = {
312012,
},
["Summon Soul 3 [DNT]"] = {
312013,
},
["[DNT] Trigger Larion"] = {
312016,
},
["Quitando espina"] = {
312018,
},
["Maintain Summon: Soul 2 [DNT]"] = {
312020,
},
["Summon Soul 1 [DNT]"] = {
312021,
},
["Summon Soul 4 [DNT]"] = {
312022,
},
["Maintain Summon: Soul 4 [DNT]"] = {
312023,
},
["Sapo marcado por el Vacío"] = {
312029,
},
["Cachorro marcado por el Vacío"] = {
312030,
},
["Portal a Islas Errantes"] = {
312037,
},
["Llevando una roca"] = {
312038,
344408,
},
["Leal a Sylvanas"] = {
312041,
},
["Apoyo a Colmillosauro"] = {
312042,
},
["Una Horda"] = {
312043,
},
["Participating in Rituals [DNT]"] = {
312045,
},
["Q04 Complete [DNT]"] = {
312046,
},
["Mano sobre piedra"] = {
312047,
},
["Summon: Ritualist 3 [DNT]"] = {
312048,
},
["Cosecha de Nomi"] = {
312049,
312055,
},
["Entregar poder"] = {
312052,
},
["Clear Mekka Wake"] = {
312059,
},
["Activa a Genny"] = {
312060,
},
["Disfraz de ritualista venthyriano"] = {
312061,
312062,
312064,
},
["Castigo de feeris"] = {
312063,
},
["Venthyr Ritualist Disguise [DNT]"] = {
312065,
},
["Identidad enmascarada"] = {
312066,
},
["Judgment Ritual Crew [DNT]"] = {
312067,
},
["Summon: Soul [DNT]"] = {
312068,
},
["Summon: Inquisitor Traian [DNT]"] = {
312069,
},
["Summon: Judge 1 [DNT]"] = {
312070,
},
["Summon: Judge 2 [DNT]"] = {
312071,
},
["Summon: Judge 3 [DNT]"] = {
312072,
},
["Summon: Judge 4 [DNT]"] = {
312073,
},
["Q05 Complete [DNT]"] = {
312076,
},
["Abomination - Visual - Extra - Back Hooks"] = {
312081,
},
["Cargamento óseo"] = {
312082,
},
["[DNT] Dismiss Andira"] = {
312092,
},
["Visuales de grilletes de Azshara"] = {
312094,
},
["Bocadillo delicioso"] = {
312099,
312311,
312316,
458068,
1256111,
},
["Colisión de Azshara"] = {
312100,
312103,
},
["Prisión de Vacío"] = {
312110,
417212,
1232632,
1232633,
1247564,
},
["Taxi Nodes (DNT)"] = {
312112,
395968,
},
["Cancel Take City"] = {
312115,
},
["Condenando"] = {
312122,
},
["Intercesión"] = {
312123,
391054,
428227,
461622,
1270818,
1270841,
},
["La barrera eterna"] = {
312129,
312137,
312138,
312139,
312140,
312141,
312143,
312144,
312145,
312146,
312147,
312148,
},
["Teletransporte a Techo de la necrópolis"] = {
312132,
},
["Teletransporte a Sala de mando de la necrópolis"] = {
312134,
},
["Marcar clones"] = {
312135,
367420,
369420,
369425,
369426,
369428,
369429,
},
["Destrozados"] = {
312142,
},
["Sosteniendo púa ósea"] = {
312150,
},
["Discurso escuchado"] = {
312151,
},
["Aura de fase de combate dos"] = {
312152,
},
["Transformación prohibida"] = {
312154,
},
["Ego destrozado"] = {
312155,
315664,
315672,
315675,
319015,
},
["Cosmetic - Possessed Fae State"] = {
312156,
320814,
},
["Ashjra'kamas, sudario de determinación"] = {
312157,
312158,
312227,
312231,
312232,
312234,
317428,
},
["Afirmando"] = {
312159,
},
["Invocar a Ismini"] = {
312161,
313482,
},
["Montar bombardero"] = {
312163,
},
["Cancelar bombardero"] = {
312164,
},
["Cancel Aura [DNT]"] = {
312167,
317759,
334038,
335739,
336817,
337941,
343992,
347100,
354515,
368153,
381892,
384635,
392829,
400567,
400828,
406568,
408020,
409543,
412763,
413362,
418470,
421185,
430701,
433994,
446653,
448081,
450159,
453360,
454716,
454858,
463692,
465542,
467126,
467871,
468404,
472577,
1214497,
1215179,
1224272,
1224292,
1224358,
1228191,
1228269,
1228270,
1228271,
1232339,
1235673,
1237161,
1240307,
1240496,
1240548,
1240752,
1241645,
1246741,
1250070,
1288971,
},
["Mecanismo Alterno"] = {
312169,
},
["Say Goodbye [DNT]"] = {
312170,
},
["Imagen de las Cámaras de los Orígenes"] = {
312171,
316265,
},
["Opened Crypt For Quest [DNT]"] = {
312172,
},
["Criptas de expiación"] = {
312173,
},
["Latido oscuro"] = {
312174,
312183,
},
["[INTERNAL, DNT] Mana Full"] = {
312177,
},
["[INTERNAL, DNT] Mana None"] = {
312179,
},
["Check For Key [DNT]"] = {
312180,
312181,
},
["Twigin - Ping"] = {
312184,
},
["Destroy All Atonement Crypt Keys [DNT]"] = {
312185,
},
["Corazón oscurecido"] = {
312186,
},
["Entrada de vehículo dos de Twigin"] = {
312187,
},
["Summon: Crypt Reward Quest [DNT]"] = {
312188,
},
["Cosmético de impacto de orbe del Vacío"] = {
312191,
},
["Montar a Twigin"] = {
312192,
312195,
312238,
323349,
334617,
353176,
},
["Ritual del temerario"] = {
312193,
},
["[DNT] Flyover/Crowd Client Scene"] = {
312197,
},
["Resistencia al fuego"] = {
312198,
},
["Cadenas para los indignos"] = {
312202,
312940,
},
["Ciénaga de Il'gynoth"] = {
312203,
312204,
},
["Wrathion Defeated Teleport"] = {
312206,
312245,
312259,
},
["Miedo aleatorio"] = {
312207,
},
["Tirolesa de ánima"] = {
312208,
312219,
312247,
312254,
312255,
312256,
325926,
325931,
327505,
327506,
334231,
334241,
334244,
334250,
334313,
334317,
334351,
334354,
334357,
334358,
334362,
334363,
334405,
334420,
334421,
334422,
334423,
335018,
335022,
344448,
344461,
344463,
344493,
346169,
},
["Llamada de N'Zoth"] = {
312210,
},
["Olfato para el peligro"] = {
312215,
409035,
},
["[DNT] Fade In"] = {
312217,
319584,
1281759,
},
["Contemplar"] = {
312218,
313036,
313037,
},
["Guard Defeated Credit"] = {
312221,
},
["[DNT] Leave Area Trigger"] = {
312223,
},
["Sirvientes caídos: Therum Forjahonda"] = {
312226,
},
["Sirvientes caídos: Maestro de esclavos Ul'rok"] = {
312228,
},
["Sirvientes caídos: Señor supremo Shaw"] = {
312229,
},
["Sirvientes caídos: Magíster Umbric"] = {
312230,
},
["Send Event: Build Temel [DNT]"] = {
312235,
},
["Invocar gusanos"] = {
312236,
312240,
313134,
},
["Complete: Cast Other Spells [DNT]"] = {
312239,
},
["Wig'nit"] = {
312241,
},
["La niebla"] = {
312242,
},
["Revestimiento de ámbar"] = {
312243,
},
["Hibernación de ámbar"] = {
312248,
312249,
},
["Inside Carapace (P2-P3 Right Side)"] = {
312250,
},
["Inside Carapace (P2-P3 Left Side)"] = {
312251,
},
["Velo de humo"] = {
312266,
},
["Ahogado por el humo"] = {
312267,
},
["Inspeccionar cadáver"] = {
312269,
},
["Activando espejo"] = {
312270,
},
["Kill Credit - Necropolis Activated"] = {
312309,
},
["Inside Carapace (P2-P3 Center)"] = {
312312,
},
["Passive Zone Aura"] = {
312313,
},
["Control Location - Reset 1"] = {
312314,
},
["Invocar mascota: Grenich"] = {
312317,
},
["Criatura sombría"] = {
312318,
},
["Invocar mascota: Grond"] = {
312319,
},
["Corte de cría"] = {
312320,
},
["Diezmo arrasador"] = {
312321,
312379,
312397,
312420,
312956,
314462,
},
["Fusión de ánima"] = {
312324,
312608,
312609,
312612,
},
["Portal del Vacío meta"] = {
312326,
},
["Voracidad incontrolable"] = {
312329,
},
["Teletransportación espejo: Casa"] = {
312330,
},
["Residuo limoso"] = {
312332,
},
["Locura creciente"] = {
312333,
},
["Cadena de mando"] = {
312334,
312335,
},
["South Voidwoken Soak"] = {
312337,
},
["Cebo de esencia de sombras"] = {
312340,
312341,
},
["Colgante gemebundo"] = {
312342,
312343,
},
["Shared: Mirror Visuals [DNT]"] = {
312344,
},
["Teletransportación espejo: Torre"] = {
312345,
},
["Cartucho explosivo"] = {
312347,
312349,
312350,
},
["Discurso del rey"] = {
312348,
},
["Voidwoken Soak Visual Area Trigger"] = {
312351,
},
["Voidwoken Soak Visuals"] = {
312352,
},
["Almatrapado"] = {
312353,
312357,
},
["Espíritu de oso"] = {
312355,
},
["Al borde de la muerte"] = {
312356,
1250012,
1253905,
},
["Absorciones de Sintonía con el Vacío"] = {
312358,
},
["Absorción de Sintonía con el Vacío occidental"] = {
312359,
},
["Sintonía con el Vacío este"] = {
312361,
},
["Trap Visuals [DNT]"] = {
312362,
315506,
},
["Teletransportación espejo: Foso"] = {
312366,
},
["Teletransportación espejo: Casa (desde Foso)"] = {
312369,
},
["Monta campamento"] = {
312370,
},
["Aura maligna"] = {
312371,
},
["Invocar mascota: Engullidor"] = {
312373,
},
["Cancel Stun"] = {
312375,
},
["Chained (Devourer) [DNT]"] = {
312377,
},
["Ping Escort"] = {
312387,
},
["Crear asesinos"] = {
312389,
312391,
316929,
},
["Agarre al techo"] = {
312395,
},
["[DNT] Ping Summon"] = {
312396,
363312,
415786,
444809,
444814,
1249103,
1249150,
1249275,
1249289,
},
["Voidwoken Soak Missile Effect"] = {
312399,
},
["Battle Pet - Generic - Jump Charge Forward [DNT]"] = {
312405,
},
["Núcleo de ánimas"] = {
312412,
},
["Cancel Soaked Voidwoken"] = {
312416,
},
["Aullido devoraalmas"] = {
312419,
},
["Conversación grupal: Ritual 1"] = {
312421,
},
["Conversación grupal: Ritual 2"] = {
312422,
},
["Hurga en tu bolsa"] = {
312425,
},
["Rituales venthyrianos"] = {
312427,
},
["Rugido de poder"] = {
312428,
},
["Test Blindness"] = {
312429,
},
["[DNT] Fog FX"] = {
312432,
},
["Cancel: Venthyr Ritualist Disguise [DNT]"] = {
312433,
},
["Teletransportación espejo: Criptas de la Catedral (Criptas)"] = {
312435,
},
["Invocar a Kota"] = {
312437,
312439,
},
["Mirada de inquisidor"] = {
312438,
386344,
386401,
386402,
386448,
386454,
388067,
388068,
},
["Invocar a Sha'lor"] = {
312440,
312441,
},
["[DNT] Override Anims"] = {
312442,
},
["[DNT] Yellow Aura"] = {
312445,
},
["[DNT] Friendly Shader + Threat Increase"] = {
312449,
359209,
},
["[DNT] Hostile Shader"] = {
312450,
},
["Cancel Swallowed Whole"] = {
312452,
312453,
},
["Transformación maléfica"] = {
312455,
},
["Arma feroz"] = {
312457,
},
["Mejorando"] = {
312458,
377439,
377647,
377649,
377651,
377652,
388386,
391005,
391013,
391015,
401423,
402993,
403239,
403240,
403241,
403279,
403325,
403753,
406250,
417931,
422028,
422034,
422060,
422064,
422065,
422106,
430161,
430163,
430165,
430166,
430167,
430169,
430566,
430735,
430736,
430741,
430810,
430858,
431792,
433679,
440567,
442451,
443227,
443228,
443229,
443230,
445891,
452016,
460277,
464036,
464123,
464228,
464230,
464234,
464236,
1224384,
1224599,
1224605,
1224640,
1225288,
1225290,
1233514,
1269527,
1269528,
1269529,
1269530,
1269531,
1298569,
1306138,
1306139,
1306140,
1306141,
1311021,
},
["Reclamar"] = {
312459,
},
["Agarre al arbusto"] = {
312460,
},
["[DNT] Praetor Transform"] = {
312462,
},
["Escape (DNT)"] = {
312463,
325531,
},
["Piedra de nivel 2"] = {
312465,
},
["Cosmetic Zap Test"] = {
312471,
},
["Tentáculo ocular"] = {
312474,
},
["Sangre de Ny'alotha"] = {
312485,
},
["[DNT] Goliath Transform"] = {
312487,
},
["Como ellas mismas"] = {
312489,
},
["Ampolla abrasadora"] = {
312490,
312541,
312698,
313959,
},
["[DNT] Mirror Image Spawn + Shader"] = {
312495,
},
["[DNT] Piing Tol'Vir"] = {
312501,
},
["Garrotero capturado"] = {
312503,
},
["Invocar ácaro voraz"] = {
312505,
},
["Conversation Music [DNT]"] = {
312506,
},
["Huida de Garrotero"] = {
312507,
},
["[DNT] Pheromone Trail Engaged"] = {
312509,
},
["[DNT] Covered in Pheromones"] = {
312510,
},
["Ataque sónico"] = {
312511,
312512,
312513,
},
["Cubierto de feromonas"] = {
312514,
312579,
312581,
312663,
312664,
312665,
312667,
312668,
312669,
384066,
},
["Veneno impregnado de ámbar"] = {
312516,
312517,
},
["N'Zoth"] = {
312521,
316763,
},
["Marcar - Liendre"] = {
312525,
},
["Ataque de línea del Vacío"] = {
312527,
},
["Carne infundida"] = {
312532,
312598,
},
["Grabados rúnicos"] = {
312533,
312536,
},
["Ánima voraz"] = {
312535,
312538,
312539,
},
["[DNT] Void Channel Omni"] = {
312540,
},
["[DNT] Void Channel Directed"] = {
312543,
},
["Esencia simbiótica"] = {
312547,
312610,
},
["Bolsa de la cacería"] = {
312549,
312604,
312606,
313068,
313069,
348041,
348042,
357815,
357816,
359122,
},
["Garras antinaturales"] = {
312552,
312601,
313012,
},
["Ceremonia blasfema"] = {
312560,
312619,
},
["Veneno concentrado"] = {
312568,
312584,
312587,
},
["Escamas de ánima"] = {
312586,
},
["Mano mordida"] = {
312590,
},
["Aliento del Vacío"] = {
312591,
},
["Buen perro"] = {
312592,
},
["Polvo en Ventormenta"] = {
312593,
},
["Maestría en visiones"] = {
312594,
},
["Cambiar etapa de gesta"] = {
312599,
},
["Ambience (DNT)"] = {
312605,
},
["Engendrar Fingir muerte"] = {
312607,
337684,
},
["Invocar orbe"] = {
312611,
312613,
313025,
1217016,
},
["Energías del Vacío"] = {
312614,
1245067,
},
["Orbe del Vacío invocado"] = {
312615,
},
["Cancel All Pheromone Stacks"] = {
312618,
},
["En la Sala de Bestias"] = {
312623,
},
["Charco de mugre"] = {
312627,
312634,
312635,
312636,
338870,
},
["Llevando un autómata"] = {
312639,
},
["Comienza el acto 1, Xavius"] = {
312641,
},
["Regocijo en la violencia"] = {
312643,
312647,
},
["Enjambre voraz"] = {
312645,
427028,
443507,
443509,
444301,
1234826,
1234827,
1234833,
1250079,
},
["Comienza el acto 2, Gul'dan"] = {
312651,
},
["[DNT] Ping Slime"] = {
312652,
},
["[DNT] Hungering"] = {
312653,
},
["Brincar hacia abajo"] = {
312655,
},
["[DNT] Standing Army"] = {
312656,
},
["[DNT] Emberward Lightbeam"] = {
312659,
},
["Destrucción de alma"] = {
312666,
},
["Provisiones estigias"] = {
312670,
312671,
312672,
},
["Descarga necrótica"] = {
312674,
318243,
318822,
320170,
320171,
320462,
323724,
325386,
327188,
327532,
329041,
330784,
332650,
333544,
337647,
340365,
348017,
433053,
1216475,
1216476,
1217138,
1250666,
1250668,
1250672,
1250676,
1260738,
1261326,
},
["Comienza el acto 3, Kil'jaeden"] = {
312675,
},
["Ventisca aullante"] = {
312676,
354198,
354206,
354208,
354212,
354529,
359397,
362494,
362495,
362499,
362893,
362898,
},
["Descarga horripilante"] = {
312680,
},
["In Between Travel (old, do not use)"] = {
312689,
},
["Bendición de N'Zoth"] = {
312693,
},
["Ánima inquebrantable"] = {
312695,
312709,
},
["Cancel Ghost Wolf Summon"] = {
312704,
},
["Cancel Faun Summon"] = {
312705,
},
["Visual de Disipar ilusión"] = {
312708,
},
["Llamar enjambre volador"] = {
312710,
},
["Llamar enjambre volador - Grupo 2"] = {
312711,
},
["[DNT] Ping Captive"] = {
312713,
1223335,
},
["Cosmetic - Wear Blindfold"] = {
312719,
},
["Reverberaciones psíquicas"] = {
312721,
312741,
},
["Réplica de conocimiento"] = {
312725,
312764,
312768,
312770,
313046,
313921,
313922,
},
["[DNT] Generic Life Burden Shader"] = {
312726,
},
["[DNT] Create Conversation: Speak to Fotima"] = {
312728,
},
["Invocar tentáculo del Vacío"] = {
312729,
312730,
},
["Discharge (DNT)"] = {
312731,
},
["El Vacío amorfo"] = {
312734,
312793,
312794,
312795,
312796,
},
["Comienza el acto 4, Argus"] = {
312736,
},
["Invitación del amo"] = {
312740,
},
["Forge Letter [DNT]"] = {
312746,
},
["Llamar pesadilla"] = {
312747,
},
["Ánima residual"] = {
312748,
},
["Aligerar"] = {
312749,
314342,
321046,
321052,
321054,
333724,
333751,
333756,
333757,
348559,
},
["Extraer pesadilla"] = {
312750,
},
["Yugo de Ha-Li"] = {
312751,
},
["Gargon aplastaesperanzas"] = {
312753,
},
["Gargon de batalla Vrednic"] = {
312754,
},
["PH Phalynx"] = {
312756,
},
["PH Epic Phalynx"] = {
312758,
},
["Venado rúnico luz onírica"] = {
312759,
},
["[DNT] Kill Credit: Assist Helene"] = {
312760,
},
["Venado rúnico luz onírica encantado"] = {
312761,
},
["Cazador de almas jurafauces"] = {
312762,
},
["Durazón madriscura"] = {
312763,
},
["Helios"] = {
312765,
},
["Pezuñumbra presto"] = {
312767,
},
["Presencia simbiótica"] = {
312771,
312773,
312774,
312775,
312915,
313917,
313918,
313919,
313920,
319943,
},
["Merodeador dorado"] = {
312772,
342334,
},
["Animácaro estridente"] = {
312776,
},
["Alatemible colargenta"] = {
312777,
},
["Histeria colectiva"] = {
312778,
},
["[DNT] Ring Bell Large"] = {
312780,
},
["Cancel Feign Death"] = {
312781,
},
["Convergencia"] = {
312782,
312784,
},
["Fuente para servir"] = {
312783,
317289,
317830,
318386,
318435,
321977,
323470,
323621,
323634,
333084,
333834,
337506,
466054,
},
["Cosmetic - Levitate Books - Breakable (Venthyr)"] = {
312786,
},
["Sosteniendo plato"] = {
312791,
},
["Lanzamiento de fango"] = {
312792,
312819,
312821,
312850,
},
["[DNT] Ring Bell Medium"] = {
312797,
},
["[DNT] Ring Bell Small"] = {
312798,
},
["Dispersando"] = {
312799,
440874,
},
["[DNT] Despawn Clones"] = {
312800,
403354,
418822,
},
["[DNT] Maw Teleport"] = {
312801,
312802,
},
["¡Lanza el misil!"] = {
312803,
},
["Fragmentación"] = {
312808,
312809,
312818,
336398,
377628,
377634,
401152,
},
["Desconectarse de Tirna Vaal"] = {
312812,
},
["Sacrificio abnegado"] = {
312813,
},
["Correo aéreo"] = {
312817,
},
["[DNT] Eject"] = {
312823,
312825,
343542,
},
["[DNT] Mograine Ping"] = {
312829,
},
["Correo"] = {
312830,
313111,
346288,
346289,
346291,
346292,
346381,
346382,
},
["[DNT] Chuain Ping"] = {
312834,
},
["Botín revisado"] = {
312835,
312837,
312838,
},
["Recuerdos anamnésicos"] = {
312840,
312841,
312847,
312851,
312852,
312853,
},
["[DNT] Life Burden Channel"] = {
312846,
},
["Cosmetic - UseStanding Breakable (Anima)"] = {
312848,
},
["Reverberaciones concéntricas"] = {
312854,
312856,
312857,
312858,
312860,
},
["Investigando buzón"] = {
312859,
312881,
},
["[DNT] Generic Life Burden Shader (Large Creatures)"] = {
312861,
},
["Dunmira se deteriora"] = {
312864,
312865,
},
["Llamas cataclísmicas"] = {
312866,
312873,
313789,
},
["Llamas de demencia"] = {
312867,
313793,
319353,
},
["Invocación periódica de obreros"] = {
312868,
},
["Invocar obreros"] = {
312869,
1285810,
},
["[DNT] Out of Combat"] = {
312870,
},
["[DNT] In Combat"] = {
312871,
312938,
},
["Lodo burbujeante"] = {
312874,
},
["Kill Credit: Portal Summons"] = {
312876,
},
["Disipar efectos"] = {
312877,
},
["Lodo burbujeante - Marcar"] = {
312878,
},
["Mantener invocaciones: Taxi"] = {
312880,
},
["Meñique maestro"] = {
312890,
},
["Activar a uno y babosa pestenato"] = {
312892,
},
["[DNT] Observer Base"] = {
312894,
},
["Maestro de oficios"] = {
312896,
},
["Augurio volátil"] = {
312897,
312901,
312902,
},
["[DNT] Abandon Spell"] = {
312898,
319586,
},
["[DNT] Void Channel Epic"] = {
312903,
},
["[DNT] Send Event: Stop 01"] = {
312904,
},
["[DNT] Send Event: Stop 02"] = {
312905,
},
["[DNT] Send Event: Stop 03"] = {
312906,
},
["Trabajo en curso"] = {
312907,
},
["Mecanismo de emergencia"] = {
312916,
313010,
396112,
396114,
},
["Escoltar auxiliar"] = {
312918,
},
["Conversación - Alleria y Arator - Jugador entra a la Catedral"] = {
312921,
},
["Análisis de combate"] = {
312923,
313424,
},
["Habilidad originadora de luz orgánica"] = {
312924,
313514,
313531,
313535,
317121,
317730,
351978,
351985,
},
["Fake Xavius Credit [DNT]"] = {
312925,
},
["¡Acto 1, empiecen!"] = {
312929,
},
["Act 1 ongoing [DNT]"] = {
312935,
},
["Cancel Xavius Exclusion Aura [DNT]"] = {
312937,
},
["Aparición de tentáculo"] = {
312939,
},
["Act 2 ongoing [DNT]"] = {
312943,
},
["Vehicle Aura [DNT]"] = {
312944,
},
["¡Acto 2, empiecen!"] = {
312945,
},
["Espíritus afines"] = {
312946,
326434,
326967,
327097,
},
["Fake Gul'dan Credit [DNT]"] = {
312948,
},
["Cancel Gul'dan Exclusion Aura [DNT]"] = {
312949,
},
["Favor de los ascendidos"] = {
312953,
325013,
},
["Reprimenda resonante"] = {
312954,
323547,
323558,
323559,
323560,
354835,
354838,
375912,
375913,
375914,
375915,
375916,
385616,
394136,
394138,
394140,
440333,
470669,
470671,
470672,
},
["Revelación de los perdidos"] = {
312958,
},
["Act 3 ongoing [DNT]"] = {
312959,
},
["¡Acto 3, empiecen!"] = {
312960,
},
["Cancel Kil'jaeden Exclusion Aura [DNT]"] = {
312961,
},
["Fake Kil'jaeden Credit [DNT]"] = {
312962,
},
["Un regalo"] = {
312963,
},
["Baba absorbente"] = {
312967,
312968,
312971,
},
["¡Acto 4, empiecen!"] = {
312969,
},
["Act 4 ongoing [DNT]"] = {
312970,
},
["Cancel Argus Exclusion Aura [DNT]"] = {
312972,
},
["Poder del Sol"] = {
312973,
},
["Fake Argus Credit [DNT]"] = {
312974,
},
["Alma extinguida"] = {
312975,
},
["Mi isla"] = {
312976,
},
["Haciendo una reverencia"] = {
312977,
},
["Alma liberada"] = {
312980,
323862,
326285,
326289,
326290,
326291,
},
["¡Haz una reverencia!"] = {
312981,
},
["Summon: Mite [DNT]"] = {
312982,
},
["Carro de prisionero"] = {
312984,
},
["Collar de dientes"] = {
312985,
312986,
},
["Respaldo de Ojo de la mente"] = {
312989,
},
["Llevando escritos prohibidos"] = {
312993,
},
["[DNT] Add Covenant Ability"] = {
312994,
},
["Interact Forbidden Books [DNT]"] = {
312995,
},
["Pesadilla potenciada"] = {
312996,
},
["Soltar escritos prohibidos"] = {
312997,
},
["Pesadilla inestable"] = {
313002,
313003,
313077,
313109,
313133,
316035,
},
["Ping Self - At Library [DNT]"] = {
313005,
},
["[DNT] Grant Covenant Ability"] = {
313006,
},
["Crisálida nacida colocada"] = {
313013,
},
["Pico ígneo"] = {
313014,
},
["Fracaso reciente"] = {
313015,
},
["Orbe solar invocado"] = {
313018,
},
["Invocar orbe solar"] = {
313023,
313028,
},
["Colmillos fugaces"] = {
313026,
},
["Escupir ánima"] = {
313031,
},
["En deterioro"] = {
313032,
313038,
},
["Desaparición de portal del Vacío"] = {
313034,
412726,
},
["Oscuridad infinita"] = {
313039,
313040,
313041,
},
["Contemplado"] = {
313043,
},
["[DNT] Ritual"] = {
313044,
313969,
382269,
},
["Invocar a Prímula"] = {
313047,
313313,
347735,
},
["Mantener invocación: Prímula"] = {
313048,
},
["Brazier Anima Visual [DNT]"] = {
313049,
},
["Machaque de mundo"] = {
313050,
313051,
},
["Recolectar"] = {
313052,
332129,
358165,
360115,
360965,
361580,
362052,
364966,
365970,
365973,
365974,
368334,
368684,
368691,
368692,
457914,
457919,
1241888,
1241889,
1265623,
},
["Bendición de feeris"] = {
313053,
},
["Ubicación del campamento"] = {
313055,
},
["Alas de feeris"] = {
313056,
331311,
331325,
},
["Atracción de ánima"] = {
313058,
313816,
},
["Anima Lure: Set World State [DNT]"] = {
313059,
},
["Llevando remanente de luz"] = {
313064,
},
["Empalamiento luminoso"] = {
313065,
},
["Elya habla"] = {
313070,
},
["Idee habla"] = {
313071,
},
["Pegi habla"] = {
313072,
},
["Quimby habla"] = {
313073,
},
["Flouresce habla"] = {
313074,
},
["Habla Stuard"] = {
313075,
},
["Invocar al rey Pozamédula"] = {
313076,
},
["Mantener cápsula"] = {
313078,
},
["Inicio de cápsula"] = {
313080,
},
["Retribución solar"] = {
313081,
},
["Ráfaga solar"] = {
313082,
},
["Zone Yell [DNT]"] = {
313083,
},
["Ataque de enjambre"] = {
313084,
313086,
},
["Tormento en un jarrón"] = {
313087,
},
["Agonía desatada"] = {
313088,
},
["Explosión de agonía"] = {
313089,
},
["Llevando púa"] = {
313098,
},
["[DNT] Periodic Ping Self"] = {
313099,
313100,
},
["Comenzar el evento"] = {
313103,
323514,
343000,
414211,
},
["Vial de sanación"] = {
313110,
317821,
},
["Llevar bandeja de aspirante con pila de frutas pequeña"] = {
313115,
328847,
},
["[DNT] Carry Crate Dynamic"] = {
313120,
},
["Lucha contra la máscara"] = {
313122,
},
["Llevar lata de ánima"] = {
313123,
323986,
},
["Control Point Flags"] = {
313126,
},
["Abomination - Visual - Extra - Maps"] = {
313127,
},
["Descerebrados"] = {
313129,
313935,
},
["Engendrar martillo"] = {
313138,
},
["Forjallama"] = {
313140,
313141,
313146,
},
["Golpe cacofónico"] = {
313143,
313144,
313145,
},
["\"Todo puede mejorar\" - Conversación al llegar"] = {
313147,
},
["Garra de obsidiana"] = {
313148,
313162,
313194,
318476,
},
["Rayos sanadores"] = {
313151,
313152,
313153,
313154,
},
["Llevar hongo"] = {
313155,
},
["Caracola abisal reluciente"] = {
313157,
313158,
},
["Costo de energía de golpe de tanque"] = {
313159,
},
["Llevar bandeja de aspirante con abrazadera"] = {
313163,
},
["Desactivar modo difícil"] = {
313164,
},
["Correr (reemplazo de animación)"] = {
313165,
},
["Furia espontánea"] = {
313168,
313171,
313188,
},
["Núcleo endurecido"] = {
313175,
},
["Invocar duda"] = {
313177,
329435,
},
["Conversation: Escort Start [DNT]"] = {
313178,
376645,
},
["[DNT] Skybox"] = {
313179,
328755,
},
["Conversation: Animate Warg [DNT]"] = {
313180,
},
["\"El centro de atención\" - Aceptar conversación"] = {
313181,
},
["Descarga sináptica"] = {
313182,
313184,
319309,
},
["Conversation: View Asylum [DNT]"] = {
313183,
},
["Conversation: Enter Camp [DNT]"] = {
313185,
},
["En fase de emboscada"] = {
313192,
313214,
},
["Sinapsis resistentes"] = {
313195,
318193,
},
["Cancel All Maw Ambush Auras"] = {
313196,
},
["Orbe de exánimus"] = {
313197,
313202,
313205,
},
["Arrebato histérico"] = {
313199,
},
["Ilusión intangible"] = {
313208,
},
["Imágenes impetuosas"] = {
313210,
313215,
},
["Masoquismo"] = {
313211,
313212,
},
["Confianza excesiva"] = {
313216,
313217,
},
["Rebeldes en el camino"] = {
313218,
},
["[DNT] Clear Buff Bot Buffs"] = {
313221,
},
["Group Warning: Theotar Disappears [DNT]"] = {
313223,
},
["Herida putrefacta"] = {
313227,
},
["Force Target's Party to Cast Spell Points 0 [DNT]"] = {
313234,
344778,
},
["Cloak Rank [DNT]"] = {
313236,
313237,
313238,
1216620,
1216622,
},
["Imágenes de Absolución"] = {
313239,
},
["Último toque"] = {
313246,
313272,
},
["Imaginación oscura"] = {
313247,
315971,
315975,
315976,
315979,
},
["Demencia al acecho"] = {
313250,
313253,
314413,
314414,
},
["Ride to Covenant Hall [DNT]"] = {
313256,
},
["Instalación de pechera"] = {
313257,
},
["Toque sepulcral"] = {
313259,
},
["Energía aterradora"] = {
313262,
},
["Perdido en una pesadilla"] = {
313263,
313266,
313268,
},
["Quilboar Sleep (DNT)"] = {
313265,
},
["Dolor del pasado"] = {
313277,
313278,
},
["Vacío arrojado"] = {
313281,
313282,
},
["Carga colocada"] = {
313289,
329601,
329602,
},
["Sin retorno"] = {
313292,
313294,
313303,
},
["Invocar a Christy"] = {
313295,
313357,
},
["Llamas de Fauces"] = {
313296,
},
["Invocar zapador"] = {
313297,
313302,
},
["Invocar a Mevix"] = {
313298,
313304,
},
["Bombardeo kyriano"] = {
313299,
323021,
323493,
323494,
323518,
323519,
334908,
334910,
352093,
352111,
353231,
},
["Cosa del más allá"] = {
313301,
313321,
313333,
373277,
},
["Llevar bomba de peste"] = {
313308,
},
["Puñetazo tramposo"] = {
313311,
},
["Sapper Zap A"] = {
313314,
},
["Rechazo de barrera"] = {
313318,
},
["\"El centro de atención\" - Conversación al llegar"] = {
313323,
},
["Freed Expedition Member (DNT)"] = {
313324,
325524,
},
["Heredar mente"] = {
313326,
},
["Cosa del más allá - Invisibilidad"] = {
313327,
},
["Jabalina de ánima"] = {
313329,
313338,
352116,
352117,
},
["Gracia del Príncipe Negro"] = {
313330,
},
["Enseñanzas de Bastión"] = {
313335,
326532,
340757,
340835,
341085,
341168,
},
["Golpe del más allá"] = {
313336,
},
["Misil goblin"] = {
313337,
313339,
313342,
313355,
},
["Llevar piedra de pecados"] = {
313341,
313351,
340629,
},
["Llevar piedra de pecados 02"] = {
313346,
},
["Habilidad de Pacto"] = {
313347,
},
["Acechador de pergaminos"] = {
313350,
},
["Sapper Zap C"] = {
313354,
},
["Trigger Remove Synch"] = {
313356,
},
["Sapper Zap B"] = {
313358,
},
["Sincronizar"] = {
313360,
},
["Descomposición mental"] = {
313362,
313364,
313391,
313610,
313611,
375994,
},
["FX Test Beam"] = {
313366,
},
["Sapper Zap END"] = {
313371,
},
["Prueba de calor extrema"] = {
313372,
313393,
313394,
},
["Old Wounds (DNT)"] = {
313373,
},
["Flower Path [DNT]"] = {
313374,
},
["Destruir escombros"] = {
313375,
451786,
},
["Enfrentar la verdad"] = {
313377,
313379,
},
["Haciendo un juramento"] = {
313378,
},
["Cancel Summon Faun"] = {
313384,
313385,
},
["Pergamino tétrico - Aura de aparición"] = {
313390,
},
["Vita sin dueño"] = {
313395,
315972,
},
["Prueba de explosivos"] = {
313396,
313401,
},
["Jarabe purificador"] = {
313397,
},
["Vacío sin dueño"] = {
313398,
315974,
},
["Pesadilla sin dueño"] = {
313399,
},
["Recompensa de Duelista corrupto"] = {
313412,
},
["Reactor AQUÍ"] = {
313422,
},
["Descarga de exánimus"] = {
313423,
},
["Ráfaga aérea"] = {
313425,
313430,
},
["Marcar a Prímula"] = {
313426,
313546,
313547,
313548,
313772,
},
["Enfrentar la verdad - Aura de cobertura de Verdad sin enfrentar"] = {
313427,
},
["Máscara ignota"] = {
313428,
},
["Verdad sin enfrentar"] = {
313429,
313431,
},
["Kill Credit: Talk to Theotar If Have Guardian [DNT]"] = {
313432,
},
["Force Demon Creator's Party to Cast Conversation [DNT]"] = {
313434,
328616,
348418,
348420,
348422,
},
["Agotamiento de ánima"] = {
313439,
335158,
335159,
335160,
335161,
344421,
344422,
},
["Escudo indomable"] = {
313440,
315090,
335574,
},
["Invocar Corruptor divisible"] = {
313442,
},
["Realidad"] = {
313443,
},
["Summon Acidic Aqir Cosmetics"] = {
313444,
},
["Incursión a Ny'alotha"] = {
313445,
},
["Setting Stage [DNT]"] = {
313447,
},
["Verdad revelada"] = {
313448,
},
["Peso del mundo"] = {
313449,
},
["Especial sin mecha"] = {
313450,
313451,
},
["Sincronizando"] = {
313452,
1226993,
1226996,
1227037,
},
["Definir pacto: Kyrian"] = {
313455,
},
["Preparar escenario"] = {
313457,
},
["Hacer el papel de Sargeras"] = {
313458,
},
["Carrying Huge Sword [DNT]"] = {
313459,
},
["Explosión sin mecha"] = {
313462,
},
["Obrero de mina terrestre goblin"] = {
313467,
},
["Máscaras ignotas"] = {
313471,
1233529,
1234356,
},
["BUG - MaintainAura on Debuff - B"] = {
313472,
},
["BUG - MaintainAura on Debuff - A"] = {
313473,
},
["Inmunidad a Triza de Escarcha"] = {
313475,
317426,
},
["Porra de goblin"] = {
313476,
},
["Cancel: Sargeras Costume [ DNT]"] = {
313479,
},
["Campanada"] = {
313480,
},
["[DNT] Parachute Delay"] = {
313481,
400498,
},
["Lumnipolvo"] = {
313483,
},
["[DNT] Generic - Dark Kyrian Beam Channel on Stalkers"] = {
313485,
},
["Piedra de las fauces calibrada usada"] = {
313486,
},
["Void Hivemind Cosmetics"] = {
313488,
},
["[DNT] Unlock Assaults"] = {
313489,
313490,
},
["Poison Hivemind Cosmetics"] = {
313491,
},
["Golpe de tanque mítico"] = {
313493,
},
["Ride Gryphon (DNT)"] = {
313495,
313496,
327263,
},
["¡MachaAaque!"] = {
313497,
},
["Incertidumbre creciente"] = {
313498,
313499,
},
["Campo de electrocución"] = {
313500,
},
["[DNT] Stoneshaper Ritual"] = {
313501,
},
["Whisper Test (DNT)"] = {
313502,
},
["Campanilla de celeridad"] = {
313506,
},
["Orbe cargado"] = {
313507,
313508,
313509,
384651,
},
["Pre-Finale Conversation"] = {
313511,
},
["Cadenas de arrepentimiento"] = {
313512,
},
["[DNT] Break"] = {
313513,
315689,
},
["Cadenas de soledad"] = {
313518,
},
["Salto de ánima"] = {
313524,
313539,
},
["Disparo de seguimiento"] = {
313526,
313527,
313528,
317173,
317176,
317387,
},
["Hipnotizante"] = {
313532,
313534,
313542,
},
["Apuñalar el mundo"] = {
313536,
313538,
},
["Arcane Burst (DNT)"] = {
313541,
},
["Cancel: Huge Sword [ DNT]"] = {
313543,
345711,
},
["Hechizo completo"] = {
313545,
316667,
},
["Runa vantus: Ra-Den el Despojado"] = {
313549,
313550,
},
["Runa vantus: Il'gynoth, Corrupción Renacida"] = {
313551,
313552,
},
["Runa vantus: Caparazón de N'Zoth"] = {
313553,
313554,
},
["Runa vantus: N'Zoth, el Corruptor"] = {
313555,
313556,
},
["Hacer el papel de Nathanos"] = {
313557,
},
["Teldrassil en llamas"] = {
313558,
313559,
},
["Ara'lon en movimiento"] = {
313560,
},
["Cancel Ara'lon on the Move"] = {
313561,
313563,
},
["Montura siniestra"] = {
313565,
},
["Núcleo de odio"] = {
313566,
313582,
},
["Visión penetrante de Corraph"] = {
313567,
313570,
},
["Vuelo de dragón - Cobertura"] = {
313568,
},
["Vuelo de dragón"] = {
313571,
},
["Zapatos almidonados"] = {
313572,
313573,
},
["Propósito de piedra de las fauces encontrado (alerta de la banda)"] = {
313574,
},
["Iniciar \"Piedra de las fauces enigmática\""] = {
313575,
},
["Bomba de ánima activada al morir"] = {
313576,
313578,
},
["Salir de Rey Pozamédula"] = {
313577,
313617,
},
["Robustez elísea"] = {
313579,
314226,
},
["Fervor del aspirante"] = {
313580,
314222,
},
["Viento de cola efímero"] = {
313581,
},
["Transformación en ogro"] = {
313583,
},
["Event Trigger"] = {
313584,
313585,
313586,
},
["Vaciar escudos"] = {
313587,
},
["Engendrar manifestación"] = {
313588,
313589,
},
["Cancel: Nathanos Costume [ DNT]"] = {
313590,
},
["Peatón ecuestre"] = {
313591,
},
["Engendrar jefe"] = {
313592,
313593,
},
["Potenciado por Azeroth(R)"] = {
313595,
},
["Atrapado por la nigromancia"] = {
313597,
},
["Ogre Transformation (DNT)"] = {
313598,
},
["Misión ofrecida"] = {
313602,
},
["Perdido en un libro"] = {
313603,
},
["Abandonar Ny'alotha"] = {
313613,
},
["Ráfaga regenerativa"] = {
313615,
},
["[DNT] Spire State VFX"] = {
313624,
},
["Necrorritual"] = {
313626,
},
["Psiquis triturada - Aura"] = {
313627,
},
["Salva de Descarga de ámbar"] = {
313632,
313936,
314321,
},
["Fuente de ámbar"] = {
313634,
313637,
313638,
},
["[DNT] Revendreth Anima Beam"] = {
313635,
328512,
},
["Triturador de psiquis"] = {
313640,
313663,
},
["Marco agresivamente veloz elegido"] = {
313644,
},
["Esqueleto resistente para el viaje seleccionado"] = {
313645,
},
["Cuero especializado elegido"] = {
313646,
},
["Fijarse en Ismini"] = {
313647,
},
["Nova aplacamentes"] = {
313652,
},
["[DNT] Summon Brutal LT"] = {
313653,
},
["Pellejo indomable elegido"] = {
313654,
},
["Piel magnífica elegida"] = {
313655,
},
["Marco regenerativo elegido"] = {
313656,
},
["Absorber azerita"] = {
313657,
},
["Carne trascendida elegida"] = {
313658,
},
["Devorador de almas"] = {
313659,
313661,
340348,
363324,
363331,
368566,
415010,
454949,
454950,
},
["Garrick Ping (DNT)"] = {
313664,
},
["Descarga de metralla"] = {
313665,
313666,
474310,
},
["[DNT] Dark Gateway"] = {
313668,
},
["[DNT] Dissolve In"] = {
313677,
1227552,
},
["Cancel: Horse Head Costume [ DNT]"] = {
313678,
},
["Equino sublime"] = {
313679,
},
["Alaria Injured (DNT)"] = {
313682,
},
["[DNT] Stop Ping"] = {
313683,
},
["Atrayendo"] = {
313684,
389153,
394239,
},
["Invocar fragmento de ámbar"] = {
313685,
},
["[DNT] Resume Ping"] = {
313686,
},
["[DNT] Summon: Watcher Emil"] = {
313687,
313758,
},
["Eco entrópico"] = {
313688,
313689,
313692,
},
["[DNT] Despawn Units"] = {
313690,
319786,
358893,
},
["Palma de tentáculo anuladora"] = {
313691,
},
["Alma duradera elegida"] = {
313693,
},
["Alma ambiciosa elegida"] = {
313694,
},
["Elegir abominación construida"] = {
313695,
},
["Energía entrópica"] = {
313696,
},
["Pilar de arenisca"] = {
313699,
},
["Machaque de arenisca"] = {
313702,
},
["Alma inusual elegida"] = {
313705,
},
["Kill Monitor"] = {
313706,
},
["Stage Hand Magic [DNT]"] = {
313709,
},
["Salir de Torghast"] = {
313711,
324063,
329266,
330346,
340120,
340121,
342838,
344451,
344452,
344453,
344454,
344455,
344456,
344457,
344497,
344644,
348349,
359600,
},
["Polvo alintio esparcido"] = {
313712,
},
["Luchando con \"Anduin\""] = {
313713,
},
["Summon: Anduin [ DNT]"] = {
313714,
},
["Un corcel noble"] = {
313715,
},
["Sin minas"] = {
313717,
},
["Armadura de personal X-52: sobrecarga"] = {
313719,
},
["Invocar terror de pesadilla"] = {
313721,
},
["Sombras arremolinadas"] = {
313723,
},
["Summon Sinstone [DNT]"] = {
313724,
},
["Barra de energía de Mente de la colmena"] = {
313726,
},
["One Time Alliance Faction Swap Cleanup"] = {
313727,
},
["Gestión de energía de Mente de la colmena"] = {
313732,
},
["Abomination - Visual"] = {
313735,
},
["Devastación abisal"] = {
313737,
313738,
313739,
313740,
313741,
313742,
313743,
},
["[DNT] Dummy"] = {
313745,
398407,
413932,
463475,
464205,
464522,
464574,
464576,
464577,
464910,
474677,
1222217,
1223547,
1223548,
1223580,
1233919,
1241049,
1242839,
1245847,
1256678,
1256799,
1264031,
},
["Destrucción abisal"] = {
313748,
},
["Baluarte de héroes"] = {
313749,
},
["Lanzar arenisca"] = {
313752,
313754,
},
["Arrojar auxiliares"] = {
313757,
313769,
},
["Event - Player Starts Over"] = {
313761,
313780,
},
["Legado del clarividente"] = {
313766,
},
["Mekkaclonador"] = {
313767,
},
["Fuerza del herrero"] = {
313770,
},
["Saurfang from pre-7.0 Should not be visible phase update"] = {
313771,
},
["Cambiando"] = {
313774,
},
["Clear Skies (DNT)"] = {
313775,
},
["[DNT] Credit - Rare Kill"] = {
313776,
313785,
},
["[DNT] Credit - Elite Kill"] = {
313777,
},
["Puños de delirio"] = {
313784,
313786,
313794,
},
["Devastación de Vacío"] = {
313787,
},
["Mano dura"] = {
313790,
339927,
},
["1.ª vuelta"] = {
313791,
},
["2.ª vuelta"] = {
313792,
},
["[DNT] Cloned LT"] = {
313796,
},
["Rajadura segadora"] = {
313798,
},
["Clave de destripador"] = {
313817,
},
["Regalo del destripador"] = {
313818,
},
["Lección del destripador"] = {
313819,
},
["Invocación del destripador"] = {
313820,
},
["Mythos del destripador"] = {
313822,
},
["Ultimátum del destripador"] = {
313823,
},
["Clave del archidruida"] = {
313824,
},
["Regalo del archidruida"] = {
313825,
},
["Lección del archidruida"] = {
313826,
},
["Invocación del archidruida"] = {
313827,
},
["Legado del archidruida"] = {
313828,
},
["Mythos del archidruida"] = {
313829,
},
["Ultimátum del archidruida"] = {
313831,
},
["Clave de hoja de las sombras"] = {
313832,
},
["Regalo de la Hoja de las sombras"] = {
313833,
},
["Lección de la Hoja de las sombras"] = {
313834,
},
["Invocación de la Hoja de las sombras"] = {
313835,
},
["Mythos de la Hoja de las sombras"] = {
313837,
},
["Ultimátum de la Hoja de las sombras"] = {
313838,
},
["Clave del alto señor"] = {
313839,
},
["Dádiva del alto señor"] = {
313840,
},
["Lección del alto señor"] = {
313841,
},
["Invocación del alto señor"] = {
313842,
},
["Mythos del alto señor"] = {
313844,
},
["Ultimátum del alto señor"] = {
313845,
},
["Clave del señor de la muerte"] = {
313846,
},
["Regalo del señor de la muerte"] = {
313847,
},
["Lección del señor de la muerte"] = {
313848,
},
["Invocación del señor de la muerte"] = {
313849,
},
["Mythos del señor de la muerte"] = {
313851,
},
["Ultimátum del señor de la muerte"] = {
313852,
},
["Clave del señor de la batalla"] = {
313853,
},
["Regalo del señor de la batalla"] = {
313854,
},
["Lección del señor de la batalla"] = {
313855,
},
["Invocación del señor de la batalla"] = {
313856,
},
["Mythos del señor de la batalla"] = {
313858,
},
["Ultimátum del señor de la batalla"] = {
313859,
},
["Clave del gran maestro"] = {
313860,
},
["Dádiva del gran maestro"] = {
313861,
},
["Lección del gran maestro"] = {
313862,
},
["Invocación del gran maestro"] = {
313863,
},
["Legado del gran maestro"] = {
313864,
},
["Mythos del gran maestro"] = {
313865,
},
["Ultimátum del gran maestro"] = {
313866,
},
["Clave del archimago"] = {
313867,
},
["Regalo del archimago"] = {
313868,
},
["Lección del archimago"] = {
313869,
},
["Invocación del archimago"] = {
313870,
},
["Legado del archimago"] = {
313871,
},
["Mythos del archimago"] = {
313872,
},
["Ultimátum del archimago"] = {
313873,
},
["Clave del señor abisal"] = {
313874,
},
["Don del Señor abisal"] = {
313875,
},
["Lección del Señor abisal"] = {
313876,
},
["Invocación del Señor abisal"] = {
313877,
},
["Legado del Señor abisal"] = {
313878,
},
["Mythos del Señor abisal"] = {
313879,
},
["Ultimátum del Señor abisal"] = {
313880,
},
["Clave del maestro de caza"] = {
313881,
},
["Dádiva del maestro de caza"] = {
313882,
},
["Lección del maestro de caza"] = {
313883,
},
["Invocación del maestro de caza"] = {
313884,
},
["Legado del maestro de caza"] = {
313885,
},
["Mythos del maestro de caza"] = {
313886,
},
["Ultimátum del maestro de caza"] = {
313887,
},
["Clave del sumo sacerdote"] = {
313888,
},
["Dádiva del sumo sacerdote"] = {
313889,
},
["Lección del sumo sacerdote"] = {
313890,
},
["Invocación del sumo sacerdote"] = {
313891,
},
["Mythos del sumo sacerdote"] = {
313893,
},
["Ultimátum del sumo sacerdote"] = {
313894,
},
["Ojo tres veces calcinado"] = {
313900,
},
["Cronograma del ejecutor"] = {
313902,
},
["Transfigurado"] = {
313904,
313906,
313907,
313908,
313909,
313911,
313913,
313914,
313915,
},
["[DNT] Spire Destroyed"] = {
313910,
},
["[DNT] Goliath Vehicle"] = {
313912,
320084,
338720,
338721,
},
["Realizando inquisición"] = {
313916,
},
["Entrar a La Falla"] = {
313923,
},
["[DNT] Ny'alothan Rift VFX"] = {
313924,
},
["Encender la chispa"] = {
313925,
},
["Ataque dirigido"] = {
313926,
},
["Atacar omni"] = {
313927,
},
["Haz de ánima"] = {
313931,
315801,
324587,
473467,
},
["Liberación de ámbar"] = {
313932,
},
["Escudo pegajoso"] = {
313934,
},
["Void Priest Visuals"] = {
313937,
},
["Tromba incendiaria"] = {
313939,
},
["Salva negra"] = {
313941,
313942,
313955,
313960,
318437,
318438,
},
["Bastón necrótico"] = {
313943,
313944,
},
["Frenesí psiónico"] = {
313945,
},
["Manifiesto de la locura: Capítulo uno"] = {
313948,
},
["Portal de Ny'alotha"] = {
313949,
315071,
315080,
315214,
323391,
326057,
},
["Destrozando…"] = {
313950,
},
["Herida segadora"] = {
313951,
},
["Tótem del Jefe ancestral"] = {
313952,
},
["Obrero inestable"] = {
313953,
313956,
},
["Estanque mezclador de pociones"] = {
313954,
},
["Esencia etérea"] = {
313961,
},
["Marea tumultuosa"] = {
313962,
},
["Detector de almas"] = {
313965,
},
["Mordedura circular"] = {
313966,
},
["¡Rompe!"] = {
313972,
},
["Ny'alotha"] = {
313975,
314778,
314860,
314886,
314910,
314925,
314954,
315126,
315796,
315895,
315901,
315902,
315964,
317819,
317827,
317855,
317856,
317858,
317998,
318003,
318005,
318568,
319268,
319271,
320347,
320612,
},
["Maldición del Vacío"] = {
313977,
1255701,
},
["[DNT] Summon Cursed LT"] = {
313979,
},
["Cortadura devastadora"] = {
313980,
},
["[DNT] Summon Entropic LT"] = {
313981,
},
["[DNT] Summon Defiled LT"] = {
313982,
},
["Niya en movimiento"] = {
313983,
},
["Cancel Niya on the Move"] = {
313984,
313987,
},
["Montar a Sombralúgubre"] = {
313986,
346268,
},
["Crypt Trap [DNT]"] = {
313990,
313992,
313995,
},
["Reverence Credit"] = {
313993,
},
["Limpiar - Pociones de estanque mezclador"] = {
313997,
},
["Maintain Summon: Kael'thas [DNT]"] = {
313998,
314417,
314420,
314423,
314425,
315473,
333189,
},
["Guiando a Kael'thas Caminante del Sol"] = {
313999,
314419,
314421,
314422,
314424,
315475,
333190,
},
["Iniciar \"Intenta no explotar\""] = {
314001,
},
["Colocando piedra de las fauces"] = {
314004,
},
["Siege Engine Area trigger Aura [ DNT]"] = {
314005,
},
["Siege Engine Area trigger Aura Cancel [ DNT]"] = {
314006,
},
["Order Kael'thas [DNT]"] = {
314010,
314029,
314038,
},
["Summon Jrokgar (DNT)"] = {
314012,
},
["Acumulaciones de piedra de las fauces"] = {
314014,
},
["Vaciar acumulaciones de piedra de las fauces"] = {
314016,
},
["Ride Jrokgar (DNT)"] = {
314017,
},
["Acumulaciones de piedra de las fauces al máximo"] = {
314019,
},
["Drenando"] = {
314021,
325737,
326971,
326975,
332253,
333584,
336180,
336181,
336192,
336193,
337276,
337371,
352909,
360930,
365614,
},
["Sacrificio de ánima"] = {
314023,
314030,
314039,
},
["¡Lanzado!"] = {
314024,
383954,
441275,
463860,
},
["Con máscara"] = {
314025,
},
["[DNT] Completion Effect"] = {
314027,
},
["Abomination - Starter"] = {
314031,
},
["Olfato de la suerte"] = {
314037,
},
["Manifiesto de la locura: Capítulo dos"] = {
314040,
},
["Manifiesto de la locura"] = {
314042,
},
["Ping Threat List [DNT]"] = {
314049,
314821,
315575,
},
["Ping Simona [DNT]"] = {
314052,
},
["Cancel Everything On Abandon [DNT]"] = {
314056,
},
["PvP Rune Berserking Visual"] = {
314057,
},
["Anima Interrupt - With Knockdown [DNT]"] = {
314060,
},
["[DNT] Challenge Aspirant 03"] = {
314061,
},
["Send Event [DNT]"] = {
314062,
319187,
333528,
333615,
356132,
357486,
365978,
371881,
374526,
375220,
376604,
383043,
387430,
390874,
398093,
398094,
398095,
398097,
398112,
400083,
400084,
400316,
400318,
401226,
403036,
408532,
410278,
410308,
410309,
419201,
425842,
429941,
439337,
439463,
449359,
453063,
453092,
453095,
453097,
453102,
458608,
459083,
459561,
1224471,
1224586,
1236508,
1236827,
1238061,
1238062,
1249124,
1253832,
1255659,
1277937,
1277958,
1277959,
1277960,
1277961,
1277962,
1277963,
1284776,
},
["Ping Simona: Despawn [DNT]"] = {
314063,
},
["Reverse Cast: Trapped Soul [DNT]"] = {
314064,
},
["Legado de los mecagnomos"] = {
314068,
},
["Legado de los vulperas"] = {
314069,
},
["Coágulo purulento"] = {
314070,
314071,
314073,
},
["Orbe coagulado"] = {
314074,
},
["Transferencia de ánima"] = {
314076,
324418,
},
["Plagar la tierra"] = {
314078,
314082,
314088,
},
["Destrozar filacteria"] = {
314080,
},
["Bandera de desarme"] = {
314081,
314155,
},
["Patada de noche cerrada"] = {
314083,
},
["Conocimiento de nombres"] = {
314084,
314086,
},
["Dark Ritualist Death Cosmetic"] = {
314085,
},
["Enriquecido"] = {
314087,
},
["Campana del recuerdo"] = {
314089,
315988,
315989,
315990,
},
["Partes útiles"] = {
314090,
314091,
314093,
314096,
},
["Tierra plagada"] = {
314092,
},
["Do Not Offer Q03c [DNT]"] = {
314095,
},
["Estoque del temerario"] = {
314099,
314101,
},
["Piezas sin valor"] = {
314100,
},
["Hojas embebidas en veneno"] = {
314106,
314111,
},
["Transición a fase mental"] = {
314108,
315096,
315103,
315106,
315185,
316986,
317774,
},
["Enfoque del Vacío potenciado"] = {
314109,
},
["Enfoque del Vacío espantoso"] = {
314110,
},
["Monedas de sobra"] = {
314112,
},
["La Acusadora vuela a la estatua"] = {
314114,
},
["Extraer energía"] = {
314115,
},
["Enzimas de acción retardada"] = {
314117,
},
["Orbes de demencia"] = {
314119,
314122,
314133,
314138,
},
["Enzimas de acción rápida"] = {
314121,
},
["[DNT] Create Turtles"] = {
314124,
402785,
},
["Achievement Trigger Horde"] = {
314126,
},
["Achievement Trigger Alliance"] = {
314127,
},
["Mind Phase Skybox"] = {
314128,
},
["Ping Self - Prison Break [DNT]"] = {
314131,
},
["Consumir pensamientos"] = {
314135,
},
["Ogre Credit (DNT)"] = {
314136,
},
["AOE Kill Credit: Prisoner Released [DNT]"] = {
314137,
},
["Cancel: Be Reverence Auras [ DNT]"] = {
314140,
},
["Cancel: Anduin Auras [ DNT]"] = {
314141,
},
["Fregar piso (con cepillo y burbujas)"] = {
314143,
},
["Ritual necrótico"] = {
314144,
316979,
319131,
325406,
325408,
326249,
360295,
360333,
360591,
360625,
364949,
366847,
},
["\"Try Not to Explode\" - Full Conversation"] = {
314145,
},
["Propósito de piedra de las fauces descubierto"] = {
314146,
314362,
321824,
},
["Almohazar caballo"] = {
314148,
},
["Punzada penetrante"] = {
314153,
314158,
314160,
},
["Arma imbuida con el Vacío"] = {
314156,
},
["Activador de área de mina antisabotaje"] = {
314157,
},
["[DNT] Teleport to Under Archivam"] = {
314159,
},
["Polvo de loto de la muerte"] = {
314163,
314360,
315150,
},
["Invocar deconstructor"] = {
314164,
314200,
320021,
},
["Activador de potenciación de área de mina"] = {
314166,
},
["Caldero"] = {
314167,
},
["¡Espejo maldito!"] = {
314168,
314169,
315219,
315220,
},
["Desarme de bandera"] = {
314170,
},
["[DNT] Cover"] = {
314171,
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
["Piedra de las fauces Ara'lon"] = {
314172,
},
["Piedra de las fauces Niya"] = {
314173,
},
["Cancel Mawstone Ara'lon"] = {
314174,
314175,
},
["Cancel Mawstone Niya"] = {
314176,
314177,
},
["\"Intenta no explotar\" - Abandonada"] = {
314178,
},
["Latigazo de pecados"] = {
314182,
332860,
},
["Muro del pecado"] = {
314183,
343842,
344825,
},
["Llevando piedra de pecados"] = {
314185,
},
["Heal Wounds Credit"] = {
314201,
},
["Baluarte restituido"] = {
314203,
},
["Cosmetic - Work With Hammer (Dredger)"] = {
314207,
},
["Deconstrucción de ensamblaje"] = {
314208,
},
["Cosmetic - Open Jar (Dredger)"] = {
314209,
},
["[DNT] Hold Mawstone"] = {
314210,
},
["Cosmetic - Carrying Crate (Dredger)"] = {
314211,
},
["Despawn Ritual Object"] = {
314212,
},
["Cosmetic - Holding Platter (Dredger)"] = {
314213,
},
["Brillo diamantino"] = {
314214,
},
["Vínculo de Manapuf: Profundidades de Roca Negra"] = {
314215,
},
["Missile: Send Event 1 [DNT]"] = {
314220,
},
["Send Event - Small Manifestation 1 [DNT]"] = {
314221,
},
["Prop Tentacle [DNT]"] = {
314223,
},
["Suelas de fuego luminoso"] = {
314225,
},
["Aceleración de ascendiente"] = {
314227,
},
["Campana del meditador antiguo"] = {
314228,
},
["Oda a la humildad"] = {
314229,
},
["Ojos del incesante"] = {
314230,
},
["Esposas reforzadas"] = {
314231,
},
["Yelmo oscuro de Nuren"] = {
314232,
314691,
},
["Cilicio forjado con odio"] = {
314233,
},
["Gargantilla infernal retorcida"] = {
314234,
314702,
},
["Cadenas del opresor"] = {
314235,
},
["Mayal de Merkur"] = {
314236,
},
["Máscara del Dominador alado"] = {
314237,
314725,
},
["Estigma de muerte abrasador"] = {
314238,
},
["Zarpazo del comealmas"] = {
314239,
},
["Ceniza de alma sacrificial"] = {
314240,
314732,
},
["Harapos abrasivos de Torghast"] = {
314241,
},
["Cable mortal"] = {
314242,
},
["Aspecto de almamuerta"] = {
314243,
},
["Cuarcita endurecida por el infierno"] = {
314244,
},
["Supermira de alma"] = {
314245,
},
["Tiradora de lo desconocido"] = {
314246,
335537,
335541,
335546,
},
["Pacto de los acechadores de almas"] = {
314247,
356262,
356263,
364739,
},
["Topacio moteado de ánima"] = {
314248,
},
["Pergamino del meditador arcano"] = {
314249,
},
["Curiosidad alada"] = {
314250,
},
["Palabras siempre prohibidas"] = {
314251,
},
["Finalidad de Urael"] = {
314252,
},
["Plegaria de hechicero"] = {
314253,
335752,
},
["Suspiro en el refugio"] = {
314254,
},
["Aceite para armas con ánima"] = {
314255,
},
["Zapatillas oscuras de Las Fauces"] = {
314256,
},
["Armadura de orden olvidada"] = {
314257,
},
["Báculo del equilibrio"] = {
314258,
},
["Brasa del carillón"] = {
314260,
},
["Cinturón del vengador jurafauces"] = {
314262,
},
["Gran badajo"] = {
314264,
314590,
},
["Piedra de fe"] = {
314266,
327370,
},
["Juramento inquebrantable"] = {
314267,
327469,
},
["Segundo coro"] = {
314268,
327468,
},
["Marca de fe cegadora"] = {
314269,
},
["Plegaria atendida"] = {
314270,
},
["Embozo ennegrecido"] = {
314271,
},
["Anillo tramposo elíseo"] = {
314272,
},
["Empuñadura de hoja de luz"] = {
314273,
},
["Sello vociferante"] = {
314274,
},
["Plumaafilada"] = {
314275,
},
["Trato del cantante sombrío"] = {
314276,
},
["Cuerda de harpa afilada"] = {
314277,
},
["Ataduras de fervor incontrolable"] = {
314278,
},
["Generosidad del vidente alado"] = {
314279,
333264,
},
["Espíritu liviano"] = {
314280,
},
["Pieza de carillón de viento"] = {
314281,
333262,
},
["Broche del espíritu del valle"] = {
314282,
},
["Carillón diamantino"] = {
314283,
333261,
},
["Tomo de robo"] = {
314284,
},
["Plato de diezmo"] = {
314285,
},
["Esquirla de Slath'gerrar"] = {
314286,
},
["Palabra endeudadora"] = {
314287,
},
["Detritus de alma languideciente"] = {
314288,
332873,
332876,
356254,
356255,
356641,
360953,
364937,
},
["Cenizas y ánima"] = {
314289,
},
["Yelmo de guerra kyriano"] = {
314290,
},
["Jineta elísea"] = {
314291,
},
["Sello perforapiedras"] = {
314292,
},
["Prolegómeno antiguo"] = {
314293,
},
["Juramento tallado en el alma"] = {
314294,
},
["Cabezas de lanza de Eternidad"] = {
314295,
314654,
},
["Calamidad inminente"] = {
314298,
314299,
},
["Llevando un espécimen"] = {
314303,
315035,
315036,
},
["Invocar guardaenjambre"] = {
314307,
},
["Destrucción espiritual"] = {
314308,
417569,
417577,
417582,
417590,
1250010,
},
["Cancel Hivemind Area Triggers on Tek'ris"] = {
314313,
},
["Cancel Hivemind Area Triggers on Ka'zir"] = {
314314,
},
["Horde Achievement Trigger Spell"] = {
314318,
},
["Alliance Achievement Trigger Spell"] = {
314319,
},
["Investigando piedra de las fauces"] = {
314320,
},
["Mudar caparazón"] = {
314322,
},
["Send Event - Small Manifestation 2 [DNT]"] = {
314327,
},
["Missile: Send Event 2 [DNT]"] = {
314328,
},
["Enjambre chirriante"] = {
314331,
314335,
443982,
445052,
445053,
445054,
449598,
449610,
457281,
},
["Missile: Send Event 3 [DNT]"] = {
314334,
},
["Send Event - Big Manifestation  [DNT]"] = {
314336,
},
["Aura de logro de Drest'agath"] = {
314338,
},
["Manifestación salvaje"] = {
314339,
},
["Gravitas"] = {
314341,
},
["Anima Destruction - With Explosion [DNT]"] = {
314343,
},
["Glóbulo vil"] = {
314346,
314348,
},
["Asfixia nociva"] = {
314347,
},
["Espíritu constructor"] = {
314350,
314351,
},
["Iniciar eventos de piedra de las fauces"] = {
314352,
},
["Iniciar acumulaciones de piedra de las fauces"] = {
314353,
},
["Cancel all \"Try Not to Explode\" Mechanics"] = {
314354,
},
["Cortar conexión"] = {
314355,
},
["Play RTC: [PPV] Paragon of Purity Vignette"] = {
314358,
},
["Protección de la avaricia"] = {
314359,
},
["Liturgia blasfema"] = {
314367,
314369,
},
["Reducir energía"] = {
314368,
314391,
},
["Ubicar exánime"] = {
314370,
},
["Emboscada oscura"] = {
314373,
},
["Limo entrópico"] = {
314374,
314375,
},
["Aumentar energía"] = {
314376,
314388,
},
["Silencio masivo"] = {
314377,
314380,
314381,
314382,
},
["Piedra de pecados de Kael'thas"] = {
314379,
},
["[DNT] Cleanup"] = {
314389,
350678,
430651,
430886,
431323,
433545,
433692,
469181,
},
["Masa inestable"] = {
314395,
314398,
314403,
351626,
351629,
351630,
},
["Ejércitos de N'Zoth"] = {
314397,
},
["Sangre explosiva"] = {
314400,
},
["[DNT] Summon Malicious Growth"] = {
314402,
},
["Velo de humo eliminado"] = {
314404,
},
["Pestilencia espeluznante"] = {
314406,
},
["Cancel Scene Auras"] = {
314407,
},
["¡Que comience el final!"] = {
314408,
},
["Azshara ongoing [DNT]"] = {
314409,
},
["OLD DO NOT USE Act 5, Begin!"] = {
314410,
},
["Dudas persistentes"] = {
314411,
322816,
322817,
},
["Comienza el acto 6, N'Zoth"] = {
314412,
},
["N'Zoth Ongoing [DNT]"] = {
314415,
},
["Ruptura volátil"] = {
314426,
314463,
314467,
},
["Increment Terrapin"] = {
314427,
},
["Decrement Terrapin"] = {
314428,
},
["Sangre persistente"] = {
314430,
},
["Fuente sanguínea"] = {
314433,
314443,
314449,
},
["Selección de hechizo de Shek'zara"] = {
314434,
},
["Increment Cloudstrider"] = {
314435,
},
["Decrement Cloudstrider"] = {
314436,
},
["Increment Vulpin"] = {
314438,
},
["Invocar a Ara'lon"] = {
314439,
314441,
},
["Decrement Vulpin rtle"] = {
314440,
},
["Increment Larion"] = {
314444,
},
["Start Fallen Tree Summons"] = {
314445,
},
["Decrement Larion"] = {
314446,
},
["Invocar a Niya"] = {
314447,
314448,
},
["Pulverizador carmesí"] = {
314452,
314457,
1318731,
},
["Visual de tortuga de agua dulce"] = {
314453,
},
["Embestida azotadora"] = {
314454,
},
["En fase de convergencia"] = {
314456,
},
["Guía de Draka"] = {
314465,
314641,
},
["[INTERNAL, DNT] Encounter Cleanup"] = {
314468,
},
["Terror torrencial"] = {
314477,
314478,
314483,
},
["Golpe de ánima"] = {
314479,
319617,
323161,
323341,
},
["Cancel Azshara Exclusion Aura [DNT]"] = {
314480,
},
["Fake Azshara Credit [DNT]"] = {
314482,
},
["Invocar terror nocturno"] = {
314484,
},
["Tank Joins (DNT)"] = {
314485,
},
["Fake N'Zoth Credit [DNT]"] = {
314490,
},
["[DNT] Fearbreaker"] = {
314495,
},
["Hueso delicioso"] = {
314497,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Mogu"] = {
314500,
314501,
},
["Fin de maldición"] = {
314502,
},
["Inspiración maliciosa"] = {
314503,
314504,
},
["Cancel Summon Ara'lon"] = {
314505,
314506,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Grand Empress"] = {
314507,
314512,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Sun King"] = {
314508,
314513,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Aqir"] = {
314509,
314514,
},
["Cancel Summon Niya"] = {
314510,
314511,
},
["[DNT] Scene"] = {
314515,
314548,
314712,
314788,
314830,
314832,
315114,
315115,
315159,
319354,
319355,
339134,
416814,
434471,
470916,
1223646,
1223953,
1233374,
1248174,
},
["Arremetida salvaje"] = {
314516,
317665,
381416,
381419,
381444,
381461,
},
["Fuga al Vacío"] = {
314517,
315344,
320685,
},
["Machaque de negación"] = {
314518,
},
["Enter Dungeon (DNT)"] = {
314521,
},
["N'Zoth Defeated [DNT]"] = {
314523,
},
["Tasty Bone Location Ping location"] = {
314525,
},
["Pensamientos invasivos"] = {
314526,
},
["Temblor ondulante"] = {
314527,
},
["Carrying Suspicious Crate [DNT]"] = {
314528,
},
["Drop Crate [DNT]"] = {
314529,
},
["Leave (DNT)"] = {
314532,
1236773,
},
["Colisión en Bosque de Jade de MOP"] = {
314534,
},
["Summon Crate [DNT]"] = {
314535,
},
["Corona de las sombras"] = {
314536,
314569,
314579,
456295,
456297,
456309,
},
["Introducción de Horda de MOP"] = {
314537,
},
["Introducción de Alianza de MOP"] = {
314538,
},
["Explosión de bote tortuga de MOP"] = {
314539,
},
["[DNT] Summon Ravenous Fleshfiend"] = {
314541,
},
["Destrucción de estatua de jade de MOP"] = {
314542,
},
["Viaje en globo de MOP - Repetir"] = {
314543,
},
["Aterrizaje de nave de la Alianza en MOP - Repetir"] = {
314544,
},
["Aterrizaje de nave de la Horda en MOP - Repetir"] = {
314545,
},
["Confrontación en la Sala del Trono de Lordaeron - Alianza"] = {
314547,
},
["Confrontación en la Sala del Trono de Lordaeron - Horda"] = {
314549,
},
["El asedio de Lordaeron: Cambio de rumbo"] = {
314550,
},
["Llegada a Zandalar – Horda"] = {
314551,
},
["Trato de Rastakhan con Bwonsamdi"] = {
314552,
},
["Perro comegusanos"] = {
314553,
},
["Llegada a Kul Tiras"] = {
314554,
},
["Invocar a la Acusadora"] = {
314555,
314638,
358160,
},
["Reino de tormento"] = {
314556,
},
["Terror de Costa Oscura"] = {
314557,
},
["Una reunión inesperada"] = {
314560,
},
["Introducción de Ascenso de Azshara – Alianza"] = {
314562,
},
["Introducción de Ascenso de Azshara - Horda"] = {
314563,
},
["Final de Palacio Eterno de Azshara"] = {
314564,
},
["Priest Join (DNT)"] = {
314567,
},
["DPS 1 Joins (DNT)"] = {
314570,
},
["DPS 2 Joins (DNT)"] = {
314571,
},
["Brecha de gladiador"] = {
314572,
314576,
},
["Vulnerabilidad al Vacío"] = {
314573,
},
["Dog Ping Sinew Chewers"] = {
314580,
},
["Nexo sombrío"] = {
314581,
1270801,
1270806,
1270807,
1276086,
1276092,
},
["[DNT] Summon Mindrend Tentacle"] = {
314588,
},
["Toxina aplacamentes"] = {
314593,
},
["Send Event: Fly Away [DNT]"] = {
314595,
},
["Desaparición de Kael'thas"] = {
314596,
},
["Bloqueador: Sin aura de Kael'thas"] = {
314603,
},
["Salva corruptora"] = {
314604,
},
["Provocar brillaveloz"] = {
314605,
},
["Corrupción en aumento"] = {
314608,
},
["Convicción de Kael'thas"] = {
314613,
314637,
},
["Temor al Vacío"] = {
314614,
},
["[DNT] All Phases"] = {
314615,
},
["Muerte en la oscuridad"] = {
314616,
},
["Garras aplastantes"] = {
314618,
316598,
455543,
},
["Ritual del Vacío ny'alothiano"] = {
314624,
314626,
314627,
314631,
},
["Set Health (Random 1%-5%)"] = {
314629,
},
["CJBall"] = {
314633,
},
["Cólera del sol"] = {
314635,
},
["[DNT] Whispers of N'Zoth"] = {
314639,
},
["Abandonar Acusadora"] = {
314640,
},
["El Cruce"] = {
314642,
},
["Ride the Carriage [DNT]"] = {
314651,
},
["Visible Ride Aura TBD Seat 7"] = {
314652,
347762,
},
["Visible Ride Aura TBD Seat 8"] = {
314653,
347763,
},
["Arenas retorcidas"] = {
314659,
314680,
},
["Carriage Interact [DNT]"] = {
314661,
},
["Summon Manifestations 1 [DNT]"] = {
314666,
314672,
314673,
},
["Chispa de fuerza inquebrantable"] = {
314671,
314678,
314679,
},
["[DNT] Credit - 10% Defended"] = {
314674,
},
["Necrotic Weather Effect (DNT)"] = {
314675,
},
["Cambio de montura"] = {
315356,
315357,
},
["Ping Guardians: Kael'thas Hop On Carriage [DNT]"] = {
314677,
},
["Invocar Bestia de Bastión"] = {
314683,
},
["Aliento de espíritu eterno"] = {
314685,
314686,
314689,
},
["Desbloquear consola de juegos"] = {
314688,
314692,
},
["[DNT] Eternal Forge Located"] = {
314690,
},
["Fruta puriana fermentada"] = {
314693,
},
["Healbot AI Mk I"] = {
314694,
314695,
},
["Punzada abisal"] = {
314696,
},
["RP Scene Convo"] = {
314697,
332453,
332483,
332486,
332490,
332502,
},
["Espinas afiladas"] = {
314698,
314727,
316679,
316680,
},
["Teleport Cosmetic"] = {
314699,
315460,
},
["[DNT] Kyrian FX 01"] = {
314700,
},
["Engendro del Vacío"] = {
314703,
1227381,
1250138,
},
["[DNT] Kyrian FX 02"] = {
314704,
},
["Teletransporte de Xanesh"] = {
314707,
},
["Luz solar concentrada"] = {
314709,
314711,
314718,
314719,
},
["Increment Fruit Score"] = {
314710,
},
["Campanillas armoniosas"] = {
314737,
},
["[DNT] Kyrian FX 03"] = {
314738,
},
["[DNT] Kyrian Missile - Base to Chest"] = {
314739,
},
["\"Al corazón\" - Abandonada"] = {
314740,
},
["Revelar sifón"] = {
314741,
314747,
314753,
},
["Play RTC: Fallen Tree Swarmed"] = {
314743,
314744,
},
["[DNT] FlyFly"] = {
314746,
},
["Lata de ánima"] = {
314749,
314783,
323931,
},
["[DNT] Anima Beam"] = {
314750,
},
["[DNT] Empowered Area Aura (0.5 Scale)"] = {
314751,
},
["Bañarse"] = {
314756,
},
["En área de misión"] = {
314757,
343949,
369377,
},
["Cosmetic Dust Base"] = {
314760,
},
["Cosmetic - Drust Spectral Form"] = {
314761,
},
["Escupir cofre"] = {
314762,
},
["Hambre incontrolable"] = {
314764,
},
["Bomba de feeris"] = {
314765,
314766,
335706,
335707,
},
["La guía de Theotar"] = {
314767,
314768,
332321,
},
["Don de Lady Baya Lunar"] = {
314772,
332435,
335686,
335914,
335916,
344131,
},
["Cancel Faerie Wings"] = {
314773,
},
["Kill Credit: Normal Interact"] = {
314775,
},
["Kill Credit: Small Interact"] = {
314776,
},
["Marcar a Rastreadora Samara"] = {
314779,
314780,
},
["Sostener antorcha espeluznante"] = {
314786,
333397,
},
["Enigmático"] = {
314787,
316646,
},
["Poder cambiante"] = {
314791,
325130,
337435,
382440,
382445,
440344,
},
["Espejos de tormento"] = {
314793,
337048,
345417,
345977,
347436,
},
["Aura de victoria"] = {
314795,
},
["Resguardar alma"] = {
314797,
},
["Activar brasero de guardián de alma"] = {
314799,
},
["Vagayermos infestado"] = {
314800,
},
["Aire fino"] = {
314805,
314919,
},
["Sosteniendo antorcha de guardián de alma"] = {
314809,
},
["[DNT] Enable Threat Zones"] = {
314811,
344134,
},
["Salpicadura viscosa"] = {
314812,
314813,
},
["Arco quiebraalmas"] = {
314814,
314815,
},
["Flecha quiebraalmas"] = {
314817,
},
["[DNT] Red Anima State"] = {
314818,
},
["Tentáculo glotón"] = {
314820,
314824,
},
["Ping Lady Dana'triss [DNT]"] = {
314822,
},
["Estallido de poder"] = {
314823,
},
["Piroexplosión vengativa"] = {
314825,
317643,
},
["Ataque extra"] = {
314827,
},
["Especialista en armas de dos manos"] = {
314829,
},
["[DNT] Zone Ambience"] = {
314831,
},
["Bombardeo completado"] = {
314833,
335712,
350255,
366460,
399676,
400501,
},
["Cosmetic Orb Channel"] = {
314837,
},
["Provocación de Krator Gol"] = {
314839,
},
["Llevar necrocristal"] = {
314841,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead04)"] = {
314842,
},
["Don del Corruptor"] = {
314843,
},
["Arco destrozaalmas"] = {
314845,
314848,
},
["Ánima infusora"] = {
314846,
319782,
319783,
},
["Absolución de ánima"] = {
314849,
},
["Oscuridad en expansión"] = {
314850,
314851,
},
["Ataque de fragor de sombra"] = {
314853,
314854,
314855,
},
["Quemadura de escarcha"] = {
314856,
},
["Colmillos impregnados por el Vacío"] = {
314861,
314862,
},
["Protoplasma oscurecido"] = {
314863,
},
["Pacto de las sombras"] = {
314867,
322105,
},
["Grito del abismo"] = {
314868,
},
["Torrente venenoso"] = {
314872,
314876,
1290034,
1290179,
1290183,
},
["Invocación de Congelado"] = {
314873,
},
["Portal a la locura"] = {
314875,
314877,
314879,
},
["Ola de histeria"] = {
314880,
},
["Ping Guardians"] = {
314887,
},
["Anima-bound Wraps - Turn-in"] = {
314888,
},
["Sondear mente"] = {
314889,
314891,
314892,
},
["Tentáculo explosivo"] = {
314894,
314895,
314896,
314897,
315578,
315579,
315580,
315582,
315600,
315601,
},
["Visectus"] = {
314898,
331833,
},
["Cosmetic - Goo Puddle"] = {
314899,
},
["Guarida de la matriarca gorm ubicada"] = {
314900,
},
["Emoción de Cueva de la matriarca 1"] = {
314901,
314902,
},
["Oleada de almas"] = {
314912,
314926,
326970,
326972,
326979,
327008,
327009,
348134,
434711,
435802,
439851,
442664,
443404,
455804,
455857,
},
["Summon Manifestations 2 [DNT]"] = {
314913,
314914,
314915,
},
["Summon Manifestations 3 [DNT]"] = {
314918,
},
["Halo fragmentado"] = {
314920,
314922,
314930,
314956,
314958,
},
["Forma de águila"] = {
314921,
},
["Drenar núcleo de ánima"] = {
314923,
314924,
},
["Buzzer Beater Achievement Tester"] = {
314928,
},
["Ojo del Carcelero: Oleada de almas"] = {
314932,
},
["Avizor necrótico"] = {
314934,
},
["Estallido lumínico"] = {
314935,
},
["Ataque de la forja"] = {
314937,
},
["Armonizando corazón"] = {
314940,
315005,
315007,
},
["Botón de zona de runas 1"] = {
314941,
},
["\"Restless Dreamer\" First Conversation"] = {
314945,
},
["Todo dicho"] = {
314946,
},
["Test Summon Void Orb"] = {
314947,
},
["Dome Cosmetic"] = {
314948,
315089,
},
["Ojo del Carcelero: Cazado"] = {
314949,
},
["FX de niebla"] = {
314950,
},
["[DNT] LT Ghost VFX"] = {
314951,
},
["Vacialetas al horno"] = {
314959,
},
["K'bab"] = {
314960,
},
["Delicia dudosa"] = {
314961,
},
["Estofado espeluznante"] = {
314962,
},
["Rechinador grillado"] = {
314963,
},
["Cancel and Cleanup Quest 01 [DNT]"] = {
314964,
},
["Cancel and Cleanup Quest 04 [DNT]"] = {
314965,
},
["Scene 1A - Jealousy [DNT]"] = {
314968,
},
["Scene 1B - Arrogance [DNT]"] = {
314971,
},
["Scene 1C - Greed [DNT]"] = {
314972,
},
["Scene 2A - Lich King [DNT]"] = {
314976,
},
["Scene 2B - Void Lords [DNT]"] = {
314977,
},
["Scene 2C - Burning Legion [DNT]"] = {
314978,
},
["Scene 3 - All of Them [DNT]"] = {
314979,
},
["Start Inquisition [DNT]"] = {
314981,
},
["Force Cast: Determine Which Step I'm On [DNT]"] = {
314982,
},
["Send Event: Sins 1 [DNT]"] = {
314983,
},
["Send Event: Sins 2 [DNT]"] = {
314984,
},
["Send Event: Sins 3 [DNT]"] = {
314985,
},
["Eco de eones"] = {
314988,
},
["Haciendo el papel de Xavius"] = {
314989,
344486,
},
["Limpiar PNJ"] = {
314990,
},
["Hacer el papel de Illidan"] = {
314991,
},
["Recoger maná"] = {
314997,
315204,
315236,
},
["Cincel de las sombras"] = {
315000,
1260707,
},
["Marcador rúnico"] = {
315001,
},
["Botón de zona de runas 2"] = {
315004,
},
["Botón de zona de runas 3"] = {
315006,
},
["\"La soñadora inquieta\" - Abandonada"] = {
315008,
},
["Tunelador aqir"] = {
315360,
},
["\"La soñadora inquieta\" - Completada"] = {
315009,
},
["Sombras en ráfaga"] = {
315011,
315012,
315013,
},
["Dragón nimbo de marfil"] = {
315014,
},
["Missile: Expelled Anima (Kael'thas Visions) [DNT]"] = {
315015,
},
["Crisálida de la Soñadora vinculada"] = {
315016,
},
["Visuales de cierre de portal"] = {
315017,
},
["Rastreador del centinela"] = {
315020,
},
["Missile: Absorb Anima [DNT]"] = {
315021,
},
["Vara del centinela"] = {
315022,
315023,
427826,
},
["Sentry Ping (DNT)"] = {
315024,
315028,
315030,
315031,
315032,
315033,
},
["[DNT] Teleport - Chamber of Heart"] = {
315034,
},
["Vacío profundo"] = {
315039,
315041,
},
["Despawn All Clones [DNT]"] = {
315044,
376453,
397522,
397546,
407050,
1280216,
},
["Invocar espécimen evolucionado"] = {
315045,
315047,
315048,
315049,
315050,
315051,
},
["Forma de visión"] = {
315052,
315053,
315110,
456478,
},
["Calabozo de duelo de mascotas: Profundidades de Roca Negra"] = {
315054,
},
["Arrodillamiento cosmético"] = {
315055,
},
["Centinela visible"] = {
315057,
},
["Hechizo de logro de dúo de insectos A"] = {
315058,
},
["Contenedor de ánima"] = {
315061,
},
["Sins Credit"] = {
315068,
315069,
},
["Ping Self and Summons On Lich Death [DNT]"] = {
315078,
},
["Llamas de furia"] = {
315084,
389694,
395001,
},
["Sombras siniestras"] = {
315085,
},
["Anulación de ataque automático de nigromante"] = {
315086,
},
["Dientes de dragón"] = {
315087,
},
["Ilusión venthyriana"] = {
315091,
},
["Cámara viva"] = {
315097,
},
["[DNT]Clear Dialogue And Flag Quests"] = {
315105,
},
["A por todo"] = {
315107,
342952,
342955,
},
["Invocar fuego fatuo de ánima"] = {
315109,
},
["Invocar reflejos exactos"] = {
315111,
},
["Hechizo de logro de dúo de insectos B"] = {
315117,
},
["Activando portal"] = {
315118,
315119,
},
["Hechizo de logro de dúo de insectos C"] = {
315120,
},
["Invocar reflejo exacto"] = {
315121,
315122,
315123,
315124,
315125,
},
["Refugio de logro de dúo de insectos"] = {
315128,
},
["Caída de confianza"] = {
315130,
},
["Grrloc colosal"] = {
315132,
},
["Entrar a las visiones"] = {
315136,
},
["El Tarragrue está cerca"] = {
315137,
},
["Transformación inicial de Wrathion"] = {
315140,
320348,
},
["Desactivando tanque de plaga"] = {
315141,
},
["Deshacer transformación de Wrathion"] = {
315142,
},
["Sigue el rastro"] = {
315143,
},
["Potenciando sigilo de Mortacruel"] = {
315144,
315170,
315172,
315173,
},
["Abandonar las visiones"] = {
315147,
},
["Cosmetic - Runes"] = {
315148,
315167,
315171,
315174,
},
["Infundir la Llama eterna"] = {
315151,
315152,
},
["Marcar a Huln"] = {
315153,
315239,
315824,
315835,
315836,
315837,
},
["Ojo de corrupción"] = {
315154,
315161,
315169,
315270,
},
["Entrar a El fin del sueño"] = {
315155,
315223,
337455,
},
["Defensas de la biblioteca"] = {
315156,
315157,
315158,
315164,
315166,
},
["Abandonar El fin del sueño"] = {
315160,
337450,
},
["[DNT] Convo - Pre-Attack"] = {
315162,
},
["Construcción de espejo"] = {
315165,
},
["Abomination - Visual - Prop - Weapon Pack"] = {
315177,
},
["Chat Whisper Points 0 @ Target"] = {
315181,
},
["Draining Anima [DNT]"] = {
315183,
},
["Grandes delirios"] = {
315184,
315186,
315197,
318392,
318393,
319694,
319695,
319701,
},
["Archivist Visual"] = {
315188,
},
["Escena de la conversación de RP"] = {
315190,
315196,
315199,
315201,
315247,
315250,
315405,
315406,
315407,
315426,
315428,
315429,
315431,
315452,
315485,
315490,
315492,
315522,
315650,
315651,
},
["[DNT] Black Empire Image"] = {
315191,
},
["Libro salvaje"] = {
315192,
315193,
},
["[COSMETIC, DNT] Intro 2"] = {
315200,
},
["Recogiendo maná"] = {
315205,
},
["La llama eterna"] = {
315209,
},
["[DNT] Countess Mirror Teleport"] = {
315210,
315213,
},
["Zonas en llamas"] = {
315212,
315238,
},
["Ofrecer maná"] = {
315216,
315227,
315228,
},
["Invocar a Huln"] = {
315217,
323389,
},
["Mantener invocación: Huln"] = {
315218,
},
["Muar"] = {
315221,
},
["Anubisath marcado por el Vacío"] = {
315225,
},
["Crecimiento óseo"] = {
315226,
315234,
315245,
315435,
315436,
320428,
320429,
320430,
320431,
323022,
323052,
323055,
},
["Engendro de la colmena aqir"] = {
315229,
},
["Brillaveloces"] = {
315230,
321436,
322245,
322264,
322265,
322266,
},
["Ra'kim"] = {
315231,
},
["Cosmetic - Obelisk"] = {
315232,
},
["Himno de pureza"] = {
315233,
338911,
},
["Asesino"] = {
315237,
},
["Llamado del ser de las profundidades"] = {
315243,
315244,
315246,
},
["Cabeza humeante"] = {
315248,
},
["Marcar Acusadora, Kael'thas y Draka"] = {
315249,
},
["Fase 3: El profeta"] = {
315253,
},
["Discípulos ilusorios"] = {
315255,
315256,
},
["Seguridad descontrolada"] = {
315260,
315262,
},
["[DNT] Countess Mirror Teleport Back"] = {
315264,
},
["Portal de Vita"] = {
315265,
},
["Antorcha alarrauda"] = {
315266,
},
["Conocimiento siniestro"] = {
315267,
315272,
},
["Corona de los cosechadores"] = {
315268,
315570,
315684,
332853,
354219,
},
["Determinación de los Renegados"] = {
315273,
315310,
},
["[DNT] Summon Dellorah"] = {
315274,
315275,
319459,
},
["Toque de demencia"] = {
315276,
315278,
315279,
},
["Teletransportación espejo: A Maldraxxus"] = {
315280,
},
["Teletransportación espejo: Desde Maldraxxus"] = {
315283,
},
["[DNT] Wave Event 01"] = {
315284,
},
["Viscosidad"] = {
315285,
419957,
420000,
420005,
420006,
420007,
1256181,
1256182,
1256183,
1256184,
1256185,
},
["Agregar afijo de piedra angular: Despierto"] = {
315287,
},
["Varita de congelación"] = {
315288,
315289,
315293,
337194,
},
["C'thufar"] = {
315290,
},
["Color de barra de energía"] = {
315294,
348742,
},
["Liebre marcada por el Vacío"] = {
315297,
},
["Gato marcado por el Vacío"] = {
315298,
},
["Coraza de corazón gélida"] = {
315300,
315312,
315313,
},
["Rata marcada por el Vacío"] = {
315301,
},
["Anomalus"] = {
315302,
},
["Alfazaque marcado por el Vacío"] = {
315303,
},
["Iluminar acechadores"] = {
315307,
},
["Apaga Acechadores"] = {
315308,
},
["Brida espectral"] = {
315314,
315315,
},
["Espinas subterráneas"] = {
315316,
},
["Introducción del señor del diezmo"] = {
315318,
},
["Avena espectral"] = {
315319,
347978,
},
["Manipulación del cristal de mando"] = {
315320,
},
["Burbuja de ánima"] = {
315321,
},
["Campamento"] = {
315322,
315327,
},
["Ysera"] = {
315323,
315332,
},
["[DNT] Send Event - Stage 1 Done"] = {
315324,
},
["The Tithelord Intro - Mihaela"] = {
315325,
},
["The Tithelord Intro 03 - Clean Up"] = {
315328,
},
["The Tithelord Intro 04 - Clean Up Mihaela Only"] = {
315329,
},
["Tienda"] = {
315331,
},
["[DNT] Mirror to Countess"] = {
315333,
},
["[DNT] Wave Event 02"] = {
315337,
},
["[DNT] Wave Event 03"] = {
315338,
},
["Aku'rrucón"] = {
315339,
},
["Entre los ojos"] = {
315341,
},
["Inicio de atrapasueños A"] = {
315343,
},
["Atacar el templo"] = {
315345,
},
["[DNT] Sand Pile"] = {
315346,
},
["Los petronato - Limpieza"] = {
315347,
},
["Ping Ysera"] = {
315348,
335999,
},
["Ysera asesinada"] = {
315351,
315500,
},
["Tentáculo corrupto"] = {
315353,
},
["Halitosis"] = {
315355,
},
["Observación de lerión"] = {
315361,
},
["Maldad de Gladiador"] = {
315362,
315364,
315391,
315392,
316008,
},
["Camello pigmeo"] = {
315363,
},
["El yugo de la Condesa"] = {
315365,
337148,
},
["Miradunas maldito"] = {
315367,
},
["Caravana"] = {
315368,
},
["Acechador malicioso"] = {
315370,
},
["Defensor de jade"] = {
315371,
},
["Cría de Pluma de Viento"] = {
315372,
},
["Guja de sufrimiento"] = {
315373,
},
["Comprobar distancia"] = {
315374,
315375,
315376,
},
["Inicio de atrapasueños B"] = {
315377,
},
["Inicio de atrapasueños C"] = {
315378,
},
["Mantener invocaciones: Shandris"] = {
315380,
},
["Invocar: Shandris"] = {
315381,
},
["Mantener invocaciones: Qadarin"] = {
315382,
},
["Invocar: Qadarin"] = {
315384,
},
["Portal Eye Cosmetic"] = {
315389,
},
["Chat Whisper Points 0 @ Self"] = {
315390,
},
["Fin de atrapasueños"] = {
315397,
},
["Dreamcatcher A Credit"] = {
315398,
},
["Tomo de transporte"] = {
315399,
},
["Teletransporte: Necrópolis"] = {
315402,
320594,
334637,
353033,
},
["Susurro de Il'gynoth"] = {
315403,
315404,
315478,
315479,
315483,
315486,
315487,
},
["Cancel Flying"] = {
315408,
315409,
},
["[DNT] Stomp"] = {
315412,
},
["[DNT] Emerging"] = {
315420,
},
["Terminar El fin del sueño"] = {
315421,
315422,
},
["Dreamcatcher B Credit"] = {
315423,
},
["Dreamcatcher C Credit"] = {
315424,
},
["[DNT] Mikanikos Holding Bubble of Crown Materials"] = {
315425,
},
["Dragón bélico rajani"] = {
315427,
},
["Hechizo de transporte"] = {
315430,
317839,
318015,
320466,
320754,
326613,
327061,
328607,
328614,
328636,
328637,
334622,
334624,
341485,
359056,
},
["Tomo de delicias inimaginables"] = {
315434,
316389,
},
["[DNT] Metals"] = {
315438,
},
["[DNT] Splat"] = {
315439,
},
["Avance alado"] = {
315441,
316845,
},
["Hora de la muerte"] = {
315442,
324128,
324164,
324165,
337430,
341340,
},
["Extremidad de abominación"] = {
315443,
323710,
323798,
323950,
335486,
335933,
340735,
383312,
383315,
431048,
440346,
1263566,
1263568,
1263569,
},
["La salud de Ysera disminuye"] = {
315444,
315447,
},
["Almacenar cubierta"] = {
315445,
},
["Desempacar cubierta"] = {
315446,
},
["Death Credit"] = {
315448,
},
["Cast Guardians [DNT]"] = {
315450,
},
["Clear Guardians [DNT]"] = {
315451,
345747,
345748,
},
["Infundiendo"] = {
315453,
326968,
326983,
329328,
329331,
329334,
329337,
332921,
359575,
359708,
373798,
1234208,
1246956,
1256227,
1256228,
1264909,
1269187,
},
["Descarga valiente"] = {
315454,
342168,
348019,
},
["Push Mount to Bars"] = {
315462,
315488,
315489,
},
["Cosmetic Hang Upside Down"] = {
315463,
},
["Engendrar cuchillo"] = {
315467,
315602,
},
["[DNT] Bell Cosmetic 1"] = {
315469,
},
["Knife Cosmetic"] = {
315470,
},
["Cancel Condition Aura"] = {
315472,
},
["[DNT] Bell Cosmetic 2"] = {
315474,
},
["Incrustando"] = {
315476,
},
["[DNT] Bell Cosmetic 3"] = {
315477,
},
["Draven vuela hacia el espejo"] = {
315482,
},
["[DNT] Obsidian"] = {
315484,
},
["Cosmetic - Offhand Book"] = {
315493,
},
["Restricción de acceso de Obelisco ritual grande"] = {
315494,
},
["[INTERNAL, DNT] Kill Trash"] = {
315498,
330494,
},
["[DNT] Eternal Flame"] = {
315499,
},
["Visuales"] = {
315501,
315503,
315693,
},
["[DNT] Trigger Summons"] = {
315504,
},
["Válido"] = {
315509,
},
["Ping Skeletons [DNT]"] = {
315510,
339439,
},
["Trampa de amarre óseo"] = {
315511,
339440,
},
["[DNT] Mikanikos Work on Forge"] = {
315518,
315519,
},
["Inanimate Skeleton [DNT]"] = {
315523,
},
["El ojo del Carcelero"] = {
315525,
},
["[DNT] Summon Alwin"] = {
315528,
},
["Maestro experto"] = {
315529,
315530,
315531,
320253,
},
["Voluntad de hierro"] = {
315532,
},
["Cosmetic Stoneform"] = {
315536,
330971,
335592,
345968,
},
["[DNT] Emissary Tracker: Amathet"] = {
315538,
315539,
},
["Book Tornado Visuals [DNT]"] = {
315540,
},
["[DNT] Emissary Tracker: Aqir"] = {
315541,
315542,
},
["Expeditivo"] = {
315544,
315545,
315546,
320257,
},
["[DNT] Emissary Tracker: Mantid"] = {
315547,
315548,
},
["Versátil"] = {
315549,
315552,
315553,
320259,
},
["[DNT] Emissary Tracker: Mogu"] = {
315550,
315551,
},
["Severidad"] = {
315554,
315557,
315558,
320261,
},
["[DNT] Emissary Tracker: N'Zoth (Uldum)"] = {
315555,
315556,
},
["[DNT] Emissary Tracker: N'Zoth (Vale)"] = {
315559,
315560,
},
["Activar anclaje"] = {
315562,
315893,
},
["Tyrande llega"] = {
315566,
315568,
},
["Fase de Voras"] = {
315567,
},
["Atisbo de claridad"] = {
315573,
315574,
318239,
},
["Ping Necromancer [DNT]"] = {
315577,
},
["En el templo"] = {
315581,
},
["Maldición de los cosechadores"] = {
315583,
315612,
},
["Cargado de Vita"] = {
315586,
315787,
316522,
},
["Succionador"] = {
315590,
315591,
315592,
},
["Autoridad de Revendreth"] = {
315593,
329350,
329887,
329896,
340716,
341092,
341093,
341174,
},
["Habilidad venthyriana"] = {
315594,
},
["Inmunidad al miasma"] = {
315596,
},
["Invocar a Emeni"] = {
315598,
315599,
315934,
315935,
322731,
322732,
359896,
359897,
},
["Incorporando"] = {
315610,
},
["Lágrima de Azeroth"] = {
315613,
315629,
},
["Alwin está cerca"] = {
315614,
},
["Bunny Shouter [DNT]"] = {
315615,
},
["Joyas voldunai ornamentadas"] = {
315616,
},
["[DNT] Cancel Alwin Aura"] = {
315619,
},
["Zanahoria con condimentos exóticos"] = {
315623,
},
["Mente extenuada"] = {
315624,
},
["Medalla de guerra de los Valientes"] = {
315627,
},
["Tomo del hablamarea"] = {
315628,
},
["Invocar a Daelos"] = {
315630,
315631,
},
["Tirando del conducto de enzimas"] = {
315634,
},
["Haz de conducto de ánima"] = {
315635,
315670,
},
["Conversation to Threat List [DNT]"] = {
315636,
315646,
315652,
315653,
315654,
315655,
},
["Insignia del soldado caído"] = {
315638,
315649,
},
["Ping Self - If Demon Creator Fails Condition"] = {
315639,
},
["[DNT] Maintain Aura: Crown of the Harvesters 01"] = {
315641,
},
["[DNT] Credit - Void Conduit"] = {
315644,
315726,
},
["Kill Credit to Threat List [DNT]"] = {
315657,
},
["Adjuntar conducto de ánima"] = {
315661,
315662,
},
["Figurilla de Jani"] = {
315663,
},
["Tirando del conducto de bilis"] = {
315666,
},
["Kill Credit: Interrogation Complete [DNT]"] = {
315669,
},
["Fragmento resplandeciente"] = {
315671,
315674,
315685,
315690,
315691,
315848,
315894,
442136,
},
["Tentáculo vapuleador"] = {
315673,
315820,
315862,
},
["Cancelación de conducto de ánima"] = {
315676,
},
["Favor de N'Zoth"] = {
315678,
315679,
},
["Emeni"] = {
315680,
325188,
},
["Colinas glaucas de Parrahogo"] = {
315682,
},
["[DNT] Maintain Aura: Crown of the Harvesters 02"] = {
315686,
},
["Instilar vida"] = {
315687,
},
["Combinando..."] = {
315688,
},
["Invocando malignos de Caída del Pecado"] = {
315692,
},
["Summon Crystal [DNT]"] = {
315694,
},
["Cambio de secuencia"] = {
315695,
},
["Pasos cautos"] = {
315700,
315702,
315709,
},
["Summon Gargoyle [DNT]"] = {
315701,
},
["Desprecio"] = {
315710,
315715,
315718,
},
["Agonía de desmembramiento"] = {
315712,
315713,
315714,
},
["Permanent Feign Death (Crit Wound Anim Kit + Stun) (No Movement)"] = {
315719,
},
["Agresión"] = {
315720,
324425,
324429,
396718,
397474,
441245,
},
["[DNT] Ping Fans"] = {
315721,
},
["Alma migrante"] = {
315729,
},
["Pureza del alma del mundo"] = {
315730,
316922,
},
["Ping Speaker"] = {
315731,
},
["[DNT] Ping Questgivers"] = {
315735,
315861,
327047,
327081,
},
["Cargado de Vacío"] = {
315736,
1227475,
},
["Ensamblaje"] = {
315738,
},
["Cargar el cadáver"] = {
315739,
339358,
339429,
},
["Conducto de ánima energizado"] = {
315741,
315743,
},
["Golpe infundido con ánima"] = {
315745,
},
["Agonía periódica - Actualizador del estado del mundo"] = {
315754,
},
["Autoridad otorgada"] = {
315755,
},
["Transmutar cristal"] = {
315756,
},
["Mordedura de sabueso sombrío"] = {
315757,
},
["Velo del Vacío"] = {
315763,
315774,
1227516,
1237586,
1237588,
1237594,
1237595,
},
["Transmutar piedra"] = {
315764,
},
["Interact (Summon General Draven) [DNT]"] = {
315768,
},
["Reverse Cast: Ride [DNT]"] = {
315770,
319947,
356476,
362604,
},
["Ride Gargoyle [DNT]"] = {
315771,
315798,
315799,
315800,
315812,
315813,
362602,
366774,
},
["Conversación posintroducción"] = {
315773,
317424,
317671,
318334,
318432,
},
["Anim Test - Cast to Channel"] = {
315775,
},
["Anim Test - Submerge to Submerged to Emerge"] = {
315776,
},
["[DNT] Ping Plague Deviser"] = {
315777,
},
["[DNT] Ping Plague Deviser - Cauldron Last"] = {
315778,
},
["[DNT] Ping Plague Deviser - Venom Last"] = {
315779,
},
["[DNT] Ping Plague Deviser - Spores Last"] = {
315781,
},
["Cubierto de barro"] = {
315786,
},
["Initial Rp Credit [DNT]"] = {
315792,
},
["Daelos"] = {
315794,
},
["[DNT] Force Cast - Ping"] = {
315795,
},
["[DNT] Cancel - Instill Life"] = {
315797,
},
["Lisiador"] = {
315802,
315803,
315804,
315805,
315806,
},
["Geoda de azerita luminosa"] = {
315809,
},
["Resguardo de luminosidad inimaginable"] = {
315810,
},
["Insignia del celador resplandeciente"] = {
315811,
},
["Mezcla fermentada"] = {
315814,
},
["[DNT] Spell Haste Scaling w/ Group Size"] = {
315815,
},
["Poción picante"] = {
315817,
},
["Aliento picante"] = {
315819,
},
["Juicio final"] = {
315822,
315825,
315828,
343721,
343723,
},
["Encapuchado"] = {
315831,
},
["[DNT] Bell of Transport"] = {
315833,
},
["Romper los sellos"] = {
315838,
315844,
315846,
},
["Nacimiento de babosa"] = {
315839,
},
["Poción de la pereza"] = {
315845,
316100,
},
["Draco de los Cuatro Vientos"] = {
315847,
},
["Poción nauseabunda"] = {
315849,
},
["[DNT] Piing Prisoner"] = {
315852,
},
["Shift Phase [DNT]"] = {
315855,
329411,
331351,
342289,
352240,
354181,
422421,
},
["Cancel Shift Phase and Despawn [DNT]"] = {
315856,
343914,
343915,
348399,
},
["Desastre torrencial"] = {
315857,
},
["Base de datos de investigación de archivo"] = {
315863,
},
["Portal tenebroso"] = {
315864,
},
["Arrojar contenedor de ánima"] = {
315869,
346242,
},
["Invocar: Maximus"] = {
315870,
},
["Invocar: Floki"] = {
315871,
},
["Anim Test - ReadySpellOmni -> SpellCastOmni -> ChannelCast"] = {
315873,
},
["Anim Test - ReadyOmni to CustomSpell01"] = {
315874,
},
["Furia de N'Zoth"] = {
315875,
316198,
},
["Reliquia sagrada"] = {
315879,
317829,
1245872,
},
["Alma de Emeni elegida"] = {
315883,
},
["Vacío de silencio"] = {
315887,
315890,
315892,
},
["Cancel Shift Phase [DNT]"] = {
315896,
331352,
354187,
},
["[DNT] IN Redelav Hall"] = {
315898,
},
["Muerte sináptica"] = {
315899,
},
["Desaparición de aqir ácido"] = {
315905,
},
["Borde de tentáculo"] = {
315908,
315909,
315917,
315922,
315923,
},
["[DNT] Start 8.3 Main Line"] = {
315911,
315912,
315914,
315915,
},
["Persecución incansable"] = {
315918,
315945,
389819,
394828,
394829,
444776,
446040,
446044,
1262514,
1262516,
1262517,
},
["Carve Devourer Cleanup"] = {
315920,
},
["Crédito: Restos de dragones"] = {
315925,
},
["Misiones post-Emeni"] = {
315929,
},
["Energía de Ra-den"] = {
315950,
},
["Aparición de Velo de angustia"] = {
315953,
},
["Cicatriz negra"] = {
315954,
},
["Vara de reclamación"] = {
315956,
},
["Pacificar gorm"] = {
315957,
},
["Teletransporte a Ciudad de Mecalópolis"] = {
315958,
319451,
},
["Brote de pánico"] = {
315963,
},
["[DNT] Condemn Soul"] = {
315977,
},
["[DNT] Relinquish Soul"] = {
315981,
},
["Neurona corrupta"] = {
315982,
318896,
},
["[DNT] Create Loot"] = {
315986,
},
["Comecorreo"] = {
315987,
},
["Mirada malévola"] = {
315991,
316020,
},
["Valentía resuelta"] = {
315993,
},
["Soledad acechadora"] = {
315999,
},
["[DNT] Spawn Adds"] = {
316000,
316001,
},
["Comer lodo volátil"] = {
316002,
},
["Temple de aspecto"] = {
316006,
},
["Tomar objeto coleccionable"] = {
316010,
},
["Tormenta del Vacío"] = {
316011,
316013,
316014,
316016,
1225336,
1226380,
1227729,
1259263,
1259408,
1263532,
1263767,
1265030,
},
["Jalea real"] = {
316026,
},
["Comer cadáver nocivo"] = {
316030,
},
["Comer cadáver entrópico"] = {
316031,
},
["Enter Garden ping [DNT]"] = {
316032,
},
["Movimiento de Emeni"] = {
316033,
},
["Decirle a Comida que monte"] = {
316039,
},
["Salpicadura coagulada"] = {
316040,
},
["Invocar espíritu fragmentado"] = {
316041,
},
["Enter Garden credit [DNT]"] = {
316048,
},
["Establecer mapa de piedra angular Operación: Mecalópolis - Chatarrería"] = {
316052,
},
["Establecer mapa de piedra angular Operación: Mecalópolis - Taller"] = {
316053,
},
["Gárgola - Reemplazos de ánima de montura"] = {
316055,
},
["Tirando de las cadenas"] = {
316057,
316059,
},
["Cadena de la compuerta - Tirar"] = {
316058,
},
["Suelo explosivo"] = {
316061,
316069,
316070,
316071,
429839,
},
["Motor de ánimas"] = {
316064,
316083,
},
["Existencia corrupta"] = {
316065,
317276,
},
["[DNT] Shadow of Vexiona VFX"] = {
316067,
},
["Arrojar mugre"] = {
316072,
319208,
331906,
335244,
335259,
348018,
},
["Pantano de lodo"] = {
316075,
316078,
316497,
316498,
},
["Escena, pequeña"] = {
316076,
},
["Cristal roto"] = {
316079,
},
["Grilletes espirituales"] = {
316082,
323962,
324021,
},
["[DNT] Candle Ping"] = {
316091,
},
["Chillido aterrador"] = {
316093,
350653,
},
["Sostener hueso"] = {
316095,
},
["Devorar ánima"] = {
316096,
316419,
316423,
320307,
350503,
350597,
365268,
},
["Sanación de aqir"] = {
316097,
},
["[DNT] Enter Phase First Time Cooldown Aura"] = {
316098,
},
["Aguijón vil"] = {
316102,
316103,
316105,
316106,
},
["Rapto maléfico"] = {
316107,
324536,
324540,
324557,
417875,
418015,
1253939,
1254057,
},
["[DNT] Failsafe Teleport"] = {
316114,
},
["Golpeador mortal"] = {
316141,
},
["Espinas de aqir"] = {
316181,
},
["Start Event [DNT]"] = {
316190,
356074,
356376,
375060,
391908,
407587,
},
["[DNT] Candle Ping 2"] = {
316195,
},
["Terror despierto"] = {
316200,
316223,
1313762,
1313763,
1314096,
1314097,
1314100,
1314101,
},
["Mythic Add Creature Cosmetics"] = {
316210,
},
["Ola de terror"] = {
316211,
},
["Escupir mugre"] = {
316212,
316213,
316214,
},
["Mirada de Visectus"] = {
316221,
331824,
337568,
},
["Pulverizador nocivo"] = {
316222,
421904,
421908,
421915,
421916,
1294934,
1294958,
},
["[DNT] Hide Players - Exit Vehicle Cancels"] = {
316228,
},
["Perdido"] = {
316233,
1298796,
},
["Golpes rajadores"] = {
316235,
},
["¡Maldito!"] = {
316238,
318329,
1245472,
},
["Placeholder Event Announce: Self [DNT]"] = {
316240,
},
["Obelisco siniestro"] = {
316241,
},
["Animar guijarro"] = {
316244,
},
["Danza esquelética"] = {
316245,
},
["Piel de piedra menor"] = {
316250,
},
["Cancelar Sombralúgubre"] = {
316251,
},
["Pergamino de teletransportación"] = {
316255,
},
["Invocar a Ta'eran"] = {
316268,
316277,
},
["Charco de relámpagos - Activador de objetivos"] = {
316269,
},
["Charco de relámpagos - Activador de objetivos - Aura"] = {
316270,
},
["Ropajes de Dundae"] = {
316272,
},
["Anulación de cuerpo a cuerpo de jefe cultista"] = {
316273,
},
["Toque de dolor"] = {
316274,
},
["Merodeador de residuos"] = {
316275,
},
["Aterracielos vagayermos"] = {
316276,
},
["Placeholder Event Announce: Dest [DNT]"] = {
316280,
},
["Infestación"] = {
316285,
336782,
336783,
336788,
433740,
1290652,
1294443,
},
["Conocimiento del segador"] = {
316287,
},
["Test [DNT]"] = {
316288,
332441,
341806,
383890,
401185,
407126,
434971,
452083,
1233427,
1279440,
1279578,
},
["Defend Qadarin credit [DNT]"] = {
316291,
},
["Conocimiento del Vacío"] = {
316292,
},
["Cosmetic Boss Submerge"] = {
316299,
316300,
317288,
},
["Pinzas"] = {
316311,
317528,
},
["Bubbling Overflow Cosmetic Missile"] = {
316312,
316313,
},
["Montón de suciedad"] = {
316314,
316315,
317531,
317532,
317533,
},
["[DNT] Sinstone Golem Chest"] = {
316316,
},
["Colgar mordisqueador jugoso"] = {
316317,
},
["Tentáculos de Cámara de Corazón"] = {
316324,
},
["Esencia escudada"] = {
316325,
},
["[DNT] Unstable Memory"] = {
316328,
316365,
},
["Lee pecados"] = {
316329,
},
["[DNT] Well Fed"] = {
316330,
316335,
316342,
},
["Obrero malévolo"] = {
316337,
},
["Mordaza forjabisal"] = {
316338,
},
["Obrero puasombra"] = {
316339,
},
["Enjambrista siniestra"] = {
316340,
},
["Velocidad de pezuñas"] = {
316341,
325938,
},
["Parásito ondulante"] = {
316343,
},
["Golpe de cuerno"] = {
316344,
},
["[DNT] Treasure Chest Spawn"] = {
316345,
316346,
},
["Enfurecimiento voraz"] = {
316354,
},
["Winged Feather Fall Starting Knockback"] = {
316356,
},
["Alas vestigiales"] = {
316357,
342417,
},
["Esencia persistente de los alados"] = {
316359,
},
["Advertencia de Baya Lunar"] = {
316363,
},
["Reflejo astral"] = {
316367,
},
["Domador de sombras"] = {
316368,
},
["Kill Credit: Korayn Found"] = {
316369,
},
["Marcar a Korayn"] = {
316370,
330559,
},
["Vórtice de Ardenweald"] = {
316379,
316380,
},
["Domador del Vacío"] = {
316384,
},
["Reflejo de llamas y sombras"] = {
316386,
},
["Marcar - Grumo sangriento"] = {
316388,
},
["Llevar cojín"] = {
316394,
},
["Shandris Depart ping [DNT]"] = {
316395,
345117,
345118,
},
["Llevar planta"] = {
316396,
},
["La mirada del amo"] = {
316397,
317941,
},
["[INTERNAL, DNT] Phase Control - A"] = {
316398,
},
["[INTERNAL, DNT] Phase Control - B"] = {
316399,
},
["Maintain Summons: Thiernax Ride [DNT]"] = {
316400,
},
["Summon: Thiernax Ride [DNT]"] = {
316401,
},
["Ejecutar mejorado"] = {
316402,
316405,
397569,
397708,
1292024,
},
["[DNT] Ping Vashj to Read"] = {
316407,
},
["Barrer con planta"] = {
316408,
},
["Telecóptero"] = {
316410,
},
["[DNT] Generic - Devourer Gorger Beam"] = {
316416,
354217,
},
["Cargar cápsula de escape"] = {
316417,
},
["Cancel Maintain Summons: Thiernax Ride [DNT]"] = {
316418,
},
["Cazadores salvajes en camino"] = {
316420,
343887,
343888,
},
["Transportando cápsula"] = {
316426,
},
["[DNT] Anima Missile Transform"] = {
316429,
},
["Marcar - Dundae"] = {
316436,
},
["Proeza guerrera"] = {
316440,
1273062,
},
["[DNT] Ping Followers to Despawn"] = {
316446,
},
["Rama reparadora adquirida"] = {
316447,
},
["Recógelas"] = {
316448,
},
["[DNT] Ny'alotha Trinket Aura"] = {
316455,
},
["Dientóseo aturdido"] = {
316456,
316495,
343754,
343757,
},
["[DNT] Ny'alotha Trinket Aura CANCEL"] = {
316457,
},
["Risa ilusoria"] = {
316458,
},
["Dientóseo en bolsa"] = {
316462,
},
["Cosmetic - Confused State (Head)"] = {
316465,
1246086,
},
["Dientóseo neonato"] = {
316466,
316554,
316555,
344814,
},
["[DNT] Ride Vehicle"] = {
316471,
316472,
322787,
344320,
348004,
359445,
381667,
414281,
430586,
446893,
453074,
462799,
465410,
465413,
1225031,
1228484,
1233795,
1281731,
1290647,
1293882,
1296129,
},
["Teletransporte a la corte"] = {
316475,
},
["Defense Repaired Credit"] = {
316476,
},
["Corriente del Vacío"] = {
316477,
},
["[DNT] Eject Passenger"] = {
316478,
},
["Garrapata cadavérica"] = {
316480,
326757,
326758,
326759,
326760,
336794,
},
["Veneno de trozacorazones"] = {
316483,
316496,
316506,
316513,
316521,
316524,
},
["[DNT] Aspirant Ritual"] = {
316487,
316488,
316489,
317909,
317921,
317933,
},
["Bomba de fuego mántide"] = {
316492,
316500,
316501,
316512,
316516,
},
["Pezuñaraz elusiva"] = {
316493,
},
["Consumido por N'Zoth"] = {
316526,
},
["Velocidad de los Cuatro Vientos"] = {
316530,
},
["Transformación hórrida"] = {
316532,
316581,
316603,
},
["Baba cáustica"] = {
316533,
},
["Llevando cojín"] = {
316535,
},
["Arrebato oscuro"] = {
316538,
},
["Invocar: Thiernax"] = {
316539,
319103,
319172,
},
["Maintain Summons: Thiernax (Guardian) [DNT]"] = {
316540,
319105,
319173,
},
["Locura: Personalidad múltiple"] = {
316557,
},
["Explosión de carne"] = {
316558,
},
["Cosmetic Noxious Meat Pile"] = {
316570,
},
["Cosmetic Entropic Meat Pile"] = {
316576,
},
["Feromonas pinzambarina"] = {
316579,
316586,
316592,
},
["Arrojar escombros"] = {
316580,
322734,
323058,
369831,
},
["Surcavelos"] = {
316596,
316654,
347285,
365766,
365879,
},
["[DNT] Kill Credit - Rescue Stewards"] = {
316597,
},
["Shazam!"] = {
316601,
316602,
316613,
},
["Cancel Maintain Summons: Thiernax (Guardian) [DNT]"] = {
316604,
319106,
319174,
},
["Loot"] = {
316606,
316611,
390903,
390905,
390906,
390991,
},
["Explosión nociva"] = {
316607,
316608,
1270859,
1284452,
},
["Rompecalaveras"] = {
316609,
},
["Idioma vulpera"] = {
316614,
},
["Devorar vitalidad"] = {
316615,
316617,
318294,
365400,
365401,
365420,
},
["Transfusión de runa mejorada"] = {
316616,
},
["Toxina enfurecedora"] = {
316618,
316633,
316636,
},
["Barrera de las sombras"] = {
316622,
403049,
414523,
420875,
434740,
434909,
1262524,
},
["Detonación psíquica"] = {
316623,
316626,
},
["Clear Dissolve"] = {
316624,
},
["Azotador quejumbroso"] = {
316627,
},
["Zarpita"] = {
316628,
},
["Experimento 13"] = {
316629,
},
["Vínculo del Vacío"] = {
316635,
1243863,
1243881,
1246349,
1246350,
},
["Taladramentes despierto"] = {
316637,
},
["[DNT] Ping Stewards"] = {
316638,
},
["[DNT] Benchflip"] = {
316639,
},
["[DNT] Tableflip"] = {
316640,
},
["[DNT] Throw Fencepost"] = {
316641,
},
["Dirigiendo a Thiernax"] = {
316649,
},
["Dirigir a Thiernax"] = {
316650,
},
["¡Revive!"] = {
316653,
},
["Invocar a Willow"] = {
316655,
317240,
321781,
},
["Sauce está cerca"] = {
316656,
317239,
},
["Cancel Revive Override Button Aura [DNT]"] = {
316659,
},
["Destrucción obsidiana"] = {
316661,
317420,
},
["Al Vacío"] = {
316662,
},
["Enjambre oscuro"] = {
316663,
316674,
455357,
1298798,
},
["[DNT] Redridge Farmer Vehicle"] = {
316665,
},
["Entropía del Vacío"] = {
316666,
316675,
318017,
318025,
318026,
318088,
},
["Cambiado"] = {
316668,
316729,
},
["Esencia del Vacío inestable"] = {
316672,
1215067,
1215076,
1215087,
1215093,
1215099,
1215101,
1215121,
1215157,
1243586,
1243588,
1243602,
1243605,
1243613,
1243615,
1243616,
1250675,
},
["ReviveCredit [DNT]"] = {
316673,
},
["Parásito germinador"] = {
316677,
316678,
},
["Cancel Maintain Summons & Override: Eventide Orchard [DNT]"] = {
316685,
},
["Tol'verradicación"] = {
316687,
316692,
},
["Escopeta confiable"] = {
316689,
},
["Queso irresistible"] = {
316693,
343087,
},
["Limonada de Millie"] = {
316696,
},
["Lluvia de libros"] = {
316697,
316700,
},
["Infusión micelial"] = {
316701,
},
["Núcleo de fusión colapsado"] = {
316706,
},
["Locura: Poder prometido"] = {
316707,
},
["[DNT] Generic - Devourer Mite Beam"] = {
316708,
},
["Núcleo de fusión cargado"] = {
316709,
},
["Reproducir escena: Crisis en El Hachazo"] = {
316715,
},
["Destello de sabiduría"] = {
316717,
316744,
318299,
},
["Efecto de guion Reproducir escena"] = {
316719,
319080,
},
["[DNT] Start Mogu Assault"] = {
316720,
316721,
},
["Sabueso inquebrantable de Ren"] = {
316722,
},
["Xinlao"] = {
316723,
},
["[DNT] Credit - Tolbliteration"] = {
316726,
},
["Teleport to Silithus"] = {
316727,
321713,
321714,
},
["Destruir fetiche oscuro"] = {
316731,
},
["[INTERNAL, DNT ]Override Display Power (Bastion Anima)"] = {
316735,
},
["R'frsco"] = {
316736,
316738,
316739,
316740,
316741,
},
["Marcar - Combinación de baba"] = {
316742,
},
["Wrathion"] = {
316743,
316747,
316748,
370505,
412562,
},
["Arrojar poción misteriosa"] = {
316749,
316750,
316757,
316758,
316894,
317480,
},
["Quiste quemado"] = {
316751,
},
["Sangre en fusión"] = {
316752,
},
["Vórtice del Vacío"] = {
316754,
316755,
},
["Poder prometido"] = {
316759,
316762,
316767,
316772,
},
["Llegada sangrienta"] = {
316765,
},
["Poder denegado"] = {
316768,
},
["Pozo de vida"] = {
316773,
316774,
356794,
},
["Fin temprano de fase B"] = {
316775,
316812,
},
["Visual de capa oculta, suprime revestimiento de hombros"] = {
316776,
},
["Verdades susurradas"] = {
316780,
316782,
},
["Sifón de ánima"] = {
316787,
334848,
334870,
334924,
334925,
334930,
339325,
348285,
348290,
},
["Cadenas de agonía"] = {
316788,
316789,
},
["Anima Siphon: +40 [DNT]"] = {
316793,
},
["Fin temprano de fase B (Mítico)"] = {
316796,
},
["Regreso a Catedral"] = {
316797,
},
["Sifón de ánima cargado"] = {
316798,
},
["Verdad inefable"] = {
316799,
316801,
318303,
318484,
},
["Alpaca brincadora"] = {
316802,
},
["Derrame rúnico"] = {
316803,
440097,
},
["Anima Siphon: Check % [DNT]"] = {
316804,
},
["Dummy Vehicle Ping"] = {
316805,
},
["Otorgar poder"] = {
316807,
316808,
316888,
},
["Remove a Stack of Bestow Power [DNT]"] = {
316810,
},
["Anima Siphon: +10 [DNT]"] = {
316811,
},
["Pulso maldito"] = {
316813,
},
["Extremidad retorcida"] = {
316815,
316818,
318481,
318482,
318483,
1227295,
1227296,
1227297,
1227300,
1227301,
1303681,
1303682,
1303683,
1303684,
1303685,
},
["Huevo humeante"] = {
316816,
1253424,
},
["Cosmetic Empowerment Channel"] = {
316817,
},
["El final se acerca"] = {
316823,
1227316,
},
["[DNT] Cancel - Anima Siphon"] = {
316824,
},
["Tierra fracturada"] = {
316837,
1240233,
},
["Helada blanca mejorada"] = {
316838,
},
["Fingir muerte permanente (Aturdir, solo animación)"] = {
316839,
},
["Tutorial - Health (DNT)"] = {
316840,
316841,
},
["Extraer ánima en masa"] = {
316846,
},
["Cebo de phantasma inestable"] = {
316850,
},
["Maintain Summon: Soul 1 [DNT]"] = {
316851,
},
["Resguardo de obsidiana"] = {
316852,
401279,
},
["Chained to Reliquary [DNT]"] = {
316854,
325556,
},
["Ira de los petronato"] = {
316856,
},
["Ping Creature"] = {
316860,
},
["Miasma polvopétreo"] = {
316861,
316862,
},
["Golpe purulento mejorado"] = {
316867,
},
["Tirando del hilo"] = {
316868,
},
["Espíritu viajero"] = {
316872,
449383,
},
["Invocación nigromántica"] = {
316874,
},
["Jurar lealtad"] = {
316884,
316907,
},
["Tromba de ánima"] = {
316886,
316887,
321914,
321915,
321916,
321917,
321922,
322819,
323317,
323318,
323320,
325939,
325940,
325941,
325943,
325948,
337717,
337970,
339025,
339027,
339030,
346632,
346748,
},
["[DNT] Channel Amber Omni"] = {
316889,
},
["[DNT] Cancel - Bestow Power"] = {
316891,
},
["Visiones horribles - Objetivo difícil 2"] = {
316895,
},
["Visiones horribles - Objetivo difícil 1"] = {
316897,
},
["Visiones horribles - Objetivo medio 1"] = {
316899,
},
["Visiones horribles - Objetivo medio 2"] = {
316900,
},
["Ojos del bosque"] = {
316904,
316909,
},
["Espía cerca"] = {
316905,
},
["Orbes de cordura disponibles"] = {
316910,
},
["Cosmetic - Ritual Component"] = {
316912,
},
["Toca el cuerno"] = {
316914,
351894,
},
["Golpes tajantes"] = {
316916,
384510,
384512,
440231,
1229313,
},
["Pisotear comida"] = {
316919,
316921,
316924,
},
["Fluidos gástricos"] = {
316923,
316925,
317149,
},
["Activador general 2"] = {
316926,
},
["Mordida envenenada"] = {
316927,
},
["Thiernax Depart ping [DNT]"] = {
316928,
},
["Cast guardian ping spell [DNT]"] = {
316931,
},
["Moldeador mental tumultuoso"] = {
316932,
316937,
},
["Un pequeño sombrero invernal"] = {
316934,
},
["Tutorial - LFD (DNT)"] = {
316938,
},
["Atestiguar alma"] = {
316939,
325109,
},
["Aparición de asesino"] = {
316940,
},
["[DNT] Scene Transition"] = {
316943,
},
["Descenso dracónico"] = {
316944,
},
["TEST SPELL"] = {
316945,
},
["Blade Area Denial Visual"] = {
316948,
},
["Arremetida voraz"] = {
316951,
316952,
},
["[DNT] Cancel Redridge Farmer Vehicle"] = {
316953,
},
["Marcar controlador"] = {
316956,
400124,
408769,
437008,
},
["Speak to Herne Credit"] = {
316957,
},
["Santificación cinérea"] = {
316958,
317221,
317223,
330382,
337050,
367918,
},
["Ácido devorador"] = {
316959,
},
["Ojo cercenado de N'Zoth"] = {
316964,
316985,
316988,
316989,
},
["Llamado de las espadas"] = {
316968,
},
["8.3 Raid - Ny'alotha - Push Loot - Boss 12"] = {
316969,
},
["Portal: Corona de Hielo"] = {
316980,
336360,
336365,
},
["Ping Garrick (DNT)"] = {
316982,
},
["\"Defender of Azeroth\": Speak with Highlord Darion Mograine [DNT]"] = {
316983,
},
["Ping Garrick to ride Boar (DNT)"] = {
316984,
},
["Obelisco del Sol"] = {
316991,
},
["Rastro de cenizas"] = {
316993,
322723,
357856,
1249280,
1326683,
1326688,
1326721,
},
["Sosteniendo el corazón de Ánimus"] = {
316998,
},
["Aversión umbría"] = {
317001,
},
["Aura de MAV"] = {
317002,
317732,
},
["Marcar muerto"] = {
317005,
},
["Marca pecaminosa"] = {
317009,
317075,
317076,
337044,
},
["Marcar a Vashj"] = {
317011,
},
["Llevar barril de frutas"] = {
317012,
},
["[DNT] Ping Vashj to Eat Animus core"] = {
317015,
},
["Absorción necrótica"] = {
317017,
},
["Flecha potenciada"] = {
317018,
317971,
352666,
},
["Cólera del Vacío"] = {
317019,
},
["Misil de ánima"] = {
317024,
317026,
321267,
325547,
326043,
326048,
326056,
326066,
326067,
328093,
328095,
328100,
328101,
328104,
328105,
328106,
328107,
328108,
328109,
328110,
328111,
328236,
328243,
328911,
332826,
},
["Enseñanzas de Xavian"] = {
317031,
},
["Event Reset"] = {
317056,
},
["Reclutar lanceros ramkahen veteranos"] = {
317057,
},
["Reclutar clamachispas rajani veteranos"] = {
317059,
},
["Tutor demoníaco"] = {
317062,
317284,
},
["8.3 Misiones - Acuerdo de Uldum - Tropas desbloqueadas"] = {
317063,
},
["8.3 Misiones - Rajani - Tropas desbloqueadas"] = {
317064,
},
["Cosechar pensamientos"] = {
317066,
317166,
322684,
456044,
},
["Provisiones de vayagermos"] = {
317067,
},
["Aparición de jefe"] = {
317068,
},
["Cosmetic Anguish"] = {
317069,
},
["Visuales de celda de contención"] = {
317070,
317095,
317096,
317105,
317145,
324119,
},
["Entrar a la batalla por Tirna Glayn"] = {
317071,
},
["Aprender Ejecutar"] = {
317072,
},
["Hjalmar the Undying (DNT)"] = {
317074,
317283,
},
["Tutorial - Begin Class Quest (DNT)"] = {
317078,
},
["Teletransportación espejo: Mansión Colina Espinosa"] = {
317079,
},
["[DNT] Ping Vashj to Torture Prisoner"] = {
317080,
},
["Alma orgullosa"] = {
317082,
},
["Imperecedero"] = {
317083,
358679,
},
["[DNT] Maintain Aura: Summon Prideful Soul"] = {
317084,
},
["Interrogatorio potenciado"] = {
317086,
},
["Play RTC: End of the Road"] = {
317087,
317089,
317098,
},
["Kill Credit: Corruption Tumor"] = {
317097,
317162,
},
["Aprender Veneno instantáneo"] = {
317100,
},
["Invocar: Terrorciélago"] = {
317101,
},
["Evocar angustia"] = {
317102,
317107,
317112,
317113,
317114,
319347,
319348,
},
["Feasting Soul Eater Area Trigger"] = {
317108,
319421,
319422,
},
["Compañero de manada"] = {
317109,
},
["Play RTC: [???] Centurions Move Out"] = {
317111,
},
["Alertar acechador de almas"] = {
317115,
},
["Invitación"] = {
317116,
},
["Transición a la fase 2"] = {
317123,
317132,
317134,
317144,
317146,
},
["[DNT] Credit - Tutorial Rare Kill"] = {
317124,
},
["Draining Channel [DNT]"] = {
317126,
},
["Humildad de Kairus"] = {
317128,
},
["Aprender Escudo divino"] = {
317130,
},
["Sangre vampírica mejorada"] = {
317133,
},
["Sala de Portales"] = {
317135,
},
["Ordenar a alma"] = {
317139,
317182,
317183,
},
["Anim Replacement - Mistress Dyrax"] = {
317140,
},
["Paladin Dissolve Out (STM)"] = {
317142,
},
["Devastación crepuscular"] = {
317147,
317155,
317159,
318276,
318477,
318478,
1225038,
1225039,
1225040,
1225042,
1225043,
1225045,
},
["Terrenos --> Base de templo"] = {
317150,
},
["Rajadura descomunal"] = {
317151,
317188,
320729,
},
["Transferir Vita"] = {
317152,
},
["Base del templo -> Alrededores"] = {
317153,
},
["Anular: Preludio Siniestro"] = {
317154,
},
["Transferir Vacío"] = {
317156,
},
["Ira destructora"] = {
317157,
},
["Sabiduría de Thenios"] = {
317161,
},
["Masa reactiva"] = {
317163,
317164,
},
["Expulsión regenerativa"] = {
317165,
},
["Nigromante encadenado"] = {
317167,
},
["[DNT] Ping Mephiles"] = {
317168,
},
["Poderío necrótico"] = {
317170,
325829,
325832,
355948,
355959,
},
["Testimonio de la droman Aliothe"] = {
317171,
},
["Transferir pesadilla"] = {
317174,
},
["Ronroneante buscasol"] = {
317177,
},
["[DNT] Ping Vashj to Start Ritual"] = {
317178,
},
["Pureza de Vesífone"] = {
317180,
},
["Valor de Xandria"] = {
317181,
},
["Marcar - Adversarios de jefe de escalera"] = {
317184,
317187,
},
["Testimonio de la droman Tashmur"] = {
317185,
},
["Bloqueador: Fase de permanecer en combate"] = {
317186,
},
["Hombros fuertes"] = {
317192,
},
["Invocar a Temelios"] = {
317195,
},
["Quest Invisibility 1 (DNT)"] = {
317196,
},
["Golpes rúnicos"] = {
317198,
},
["Invocar a Stilios"] = {
317199,
},
["Invocar a Koryfis"] = {
317201,
},
["Visión de engaño"] = {
317203,
},
["Kit de afeitado al ras de Ricitos"] = {
317204,
},
["Corte al ras"] = {
317205,
},
["Gutgruk (DNT)"] = {
317207,
},
["Gutgruk the Tough (DNT)"] = {
317208,
},
["Calavera tocada por el Vacío"] = {
317210,
317211,
318407,
},
["Manos tocadas por el Vacío"] = {
317212,
},
["Parca de escarcha"] = {
317214,
1230301,
1230306,
1233351,
1233609,
1233619,
1233621,
},
["[DNT] Eating"] = {
317215,
362744,
1277477,
},
["Elixir de Pantanoscuro"] = {
317216,
},
["Tótem de recuerdo tocado por el Vacío"] = {
317217,
317218,
317925,
317938,
},
["Correa de mascota de tentáculo del Vacío"] = {
317219,
},
["Necrotic Field (DNT)"] = {
317220,
},
["Anteojos del Vacío de sensibilidad extrema"] = {
317222,
},
["[DNT] Ping Vashj and Mephiles to End Ritual"] = {
317235,
},
["Invocar: Aterrafín"] = {
317236,
317248,
},
["AI Cast - Ringing"] = {
317241,
},
["Cosmetic - Venthyr Bell"] = {
317246,
},
["Obstrucción necrótica"] = {
317254,
331032,
334794,
},
["Estrellas infinitas"] = {
317257,
317260,
317262,
317265,
318274,
318487,
318488,
318489,
318490,
1227210,
1227211,
1227212,
1227215,
1227216,
1227217,
1227218,
},
["[DNT] Infesting"] = {
317261,
},
["Acumulaciones de MAV"] = {
317263,
},
["Testimonio de Korayn"] = {
317264,
},
["[DNT] Corruiption Effect Debug"] = {
317267,
317441,
317446,
317447,
317448,
317449,
317451,
317452,
317454,
317455,
317456,
317457,
317461,
317462,
317463,
317469,
317471,
317472,
317476,
317477,
317479,
317482,
},
["Artilugio de MAV Mejor gato"] = {
317268,
},
["Marcar a Stilios"] = {
317269,
317572,
},
["Marcar a Koryfis"] = {
317270,
317271,
},
["Ilusión: Filo del Vacío"] = {
317273,
},
["Failure Credit (DNT)"] = {
317281,
},
["Marcar a Themelios"] = {
317282,
317573,
},
["Paisaje mental en derrumbe"] = {
317292,
},
["Fase mental"] = {
317296,
},
["[DNT] Ping Body"] = {
317298,
},
["[DNT] Burning"] = {
317299,
317305,
353675,
1306219,
1306237,
},
["Soltar cadáver"] = {
317302,
317303,
339359,
},
["Poder de Maldraxxus"] = {
317304,
317685,
320050,
325863,
334387,
334388,
339446,
341090,
341091,
341170,
356699,
362180,
362181,
},
["[DNT] Kill Credit - Crystal 1"] = {
317306,
},
["Comenzar pelea"] = {
317307,
317319,
},
["[DNT] Despawn Bodies"] = {
317308,
},
["\"Defender of Azeroth\": 01 Death Gate Master [DNT]"] = {
317309,
},
["Canalización de rayo kyriano"] = {
317310,
317746,
321534,
331309,
},
["[DNT] Kill Credit - Crystal 2"] = {
317312,
},
["[DNT] Kill Credit - Crystal 3"] = {
317313,
},
["[DNT] Kill Credit - Crystal 4"] = {
317314,
},
["[DNT] Place Here"] = {
317317,
},
["Condenar"] = {
317320,
317349,
317483,
317485,
317488,
317497,
326679,
326680,
330325,
330334,
331550,
334017,
337056,
339521,
1290151,
1290155,
1290156,
1290157,
},
["[DNT] Toss Scroll"] = {
317322,
},
["[DNT] Toss Thing"] = {
317323,
},
["Bandeja de pergaminos"] = {
317325,
},
["[DNT] Checkpoint 1"] = {
317332,
},
["[DNT] Checkpoint 2"] = {
317333,
},
["[DNT] Checkpoint 3"] = {
317334,
},
["Testimonio de Lady Baya Lunar"] = {
317335,
},
["[DNT] Checkpoint 4"] = {
317336,
},
["Cancel All Conversations"] = {
317338,
332208,
347754,
},
["Play IGC: Reborn"] = {
317340,
317342,
},
["Alma reticente"] = {
317341,
338646,
},
["Arrepentido"] = {
317343,
},
["Paralizado de miedo"] = {
317345,
317347,
},
["Considerando errores pasados"] = {
317346,
},
["Invocar a Lindie"] = {
317351,
322525,
},
["Lindie Resortín"] = {
317353,
343532,
},
["Avanzando"] = {
317354,
},
["Disrupción del Vacío"] = {
317357,
317363,
451751,
},
["Guardaalmas"] = {
317361,
317984,
318346,
318424,
321415,
324466,
324467,
324470,
327192,
330521,
335791,
335792,
339505,
339506,
343511,
343640,
343977,
343978,
344832,
350136,
},
["Zarpazo nefasto"] = {
317362,
},
["Misiles exánimes"] = {
317365,
317366,
317368,
317369,
317393,
317399,
},
["Avanzar el ataque"] = {
317373,
317376,
317592,
},
["Alma testaruda"] = {
317381,
},
["[DNT] Cosmetic Death Spawn State"] = {
317384,
},
["Tapiando"] = {
317390,
325380,
325407,
325417,
},
["Misiles exánimes - Jugador - Muñeco de fijación de objetivo"] = {
317396,
},
["Resguardo (Burbuja)"] = {
317400,
317402,
},
["Resguardar piedra de pecados de la Acusadora"] = {
317403,
},
["Martillo y cincel"] = {
317406,
1219534,
},
["[DNT] Cosmetic Cannibalize Spawn State"] = {
317421,
},
["Escena del guion de Cámara del Corazón JR"] = {
317425,
},
["Aprender Resurrección"] = {
317429,
},
["Arrastrando a Mefiles"] = {
317431,
320169,
320178,
},
["Arrastrado"] = {
317436,
350006,
350009,
352684,
353255,
},
["[DNT] Cancel - Dragging Mephiles"] = {
317437,
},
["Doug Test - Cackle"] = {
317438,
},
["Esencia de Chi-Ji"] = {
317439,
317444,
},
["[DNT] Bat Event Over"] = {
317450,
},
["Pegote goteante"] = {
317453,
317466,
},
["Flag Quest - Convo Seen (DNT)"] = {
317481,
},
["[DNT] Trap Placed"] = {
317486,
317600,
317604,
317606,
317607,
317608,
317609,
317611,
317613,
},
["[DNT] Spear of Courage"] = {
317487,
},
["Condenar mano izquierda"] = {
317489,
},
["[DNT] Cosmetic ChannelOmni Spawn State"] = {
317492,
},
["Postergar aturdimiento"] = {
317498,
},
["Atadura corruptora"] = {
317503,
},
["Llevar escombros"] = {
317508,
},
["Tirando de la pierna"] = {
317509,
},
["Pulling Leg Beam"] = {
317510,
},
["Misil de gorm"] = {
317514,
317525,
},
["Terminar invocación"] = {
317524,
},
["Equipar sierra"] = {
317526,
},
["Ayudando a Marileth"] = {
317534,
},
["Invocando abisario"] = {
317536,
},
["Marcar a Marileth"] = {
317540,
},
["Lanzar poción"] = {
317541,
333213,
1227502,
},
["[DNT] Ping NPC"] = {
317542,
1217722,
},
["Pata de ácaro excavador"] = {
317544,
},
["Lanzallamas vagayermos"] = {
317550,
},
["Voidwalker Missile Left (DNT)"] = {
317556,
},
["Embestida en picada"] = {
317559,
317561,
},
["[DNT] Arcane Bolt"] = {
317562,
},
["Pisotón del Vacío"] = {
317563,
317587,
448910,
456243,
},
["Voidwalker Missile Right (DNT)"] = {
317564,
},
["Dispersión del Vacío"] = {
317565,
317612,
423197,
423221,
423230,
1276884,
},
["Llevar orbe de ejercicio"] = {
317568,
},
["Alma aterrada"] = {
317569,
317577,
},
["Llevar muchos cajones"] = {
317570,
},
["Cosmetic - Slime Lab"] = {
317574,
},
["Strong Shoulders Cleanup"] = {
317575,
},
["Terrified Soul Area Trigger"] = {
317576,
319423,
319424,
},
["Cubierta de ojo de Cámara de Corazón"] = {
317578,
},
["[DNT] Mage Armor"] = {
317580,
},
["Contragolpe atormentador"] = {
317589,
342375,
},
["Killing Blow 1H"] = {
317590,
},
["Dueling Warlord Cosmetic Fighting"] = {
317593,
},
["[DNT] Spinning"] = {
317594,
317603,
},
["Destrucción de recipiente de ámbar"] = {
317596,
},
["[DNT] Trap Triggered"] = {
317599,
1327938,
},
["Deleite sangriento"] = {
317610,
317614,
},
["Cuerpos en llamas"] = {
317615,
},
["Aprisionamiento gravitatorio"] = {
317618,
317640,
},
["[DNT] Scourge Attack"] = {
317619,
317629,
},
["General Kaal derrotada"] = {
317620,
},
["Veneno de las Fauces"] = {
317622,
317623,
317624,
317626,
317655,
317657,
},
["Vacío sin fin"] = {
317627,
317630,
317631,
317634,
317699,
},
["Cosmetic - Ardenweald Kate tests Stuff Spell [DNT]"] = {
317632,
},
["[DNT] Ping Egg"] = {
317633,
},
["[DNT] Cancel Scourge Attack"] = {
317636,
},
["Poder trascendente"] = {
317639,
},
["Purificación titánica"] = {
317647,
},
["[DNT] Cocoon"] = {
317651,
317690,
},
["Marcar controlador de invocación"] = {
317654,
},
["Veneno insidioso"] = {
317661,
323636,
357532,
1302568,
1302621,
1302624,
1302625,
1302662,
1303478,
},
["Ira del Corruptor"] = {
317669,
},
["Shackled Soul Area Trigger"] = {
317674,
319425,
319426,
},
["[DNT] Throw Bottle Vehicle"] = {
317677,
},
["Nube de ánima"] = {
317678,
},
["Catapulta de Arden"] = {
317679,
},
["Misiles de campana"] = {
317680,
317681,
},
["Trampa preparada"] = {
317683,
},
["[DNT] Hold Bottle"] = {
317684,
},
["[DNT] Explode"] = {
317686,
433552,
436715,
1295169,
},
["Comenzar asalto"] = {
317687,
},
["[DNT] Cancel - Carriage Ride"] = {
317688,
},
["Cadenas necróticas"] = {
317691,
317709,
317712,
317737,
317738,
321270,
335687,
},
["Aprender habilidad/profesión"] = {
317692,
},
["Invocar alma vengativa"] = {
317694,
},
["Ráfaga de Vacío"] = {
317695,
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
["Sonido de herido"] = {
317696,
},
["Aprender Invocar abisario"] = {
317697,
},
["Visual de huesopúa"] = {
317698,
},
["Invocar a Tormir"] = {
317701,
},
["[DNT] Throw Javelin"] = {
317702,
317739,
},
["Sin daño de PNJ debajo de puntos de anulación%"] = {
317703,
318002,
369446,
},
["Aprender Lobo fantasmal"] = {
317704,
},
["Vides vinculantes"] = {
317705,
},
["Misiles de sanación kyrianos"] = {
317714,
317715,
},
["Trampa activada"] = {
317716,
317718,
317721,
317724,
317726,
317728,
441771,
},
["Sonido de herido en vuelo"] = {
317717,
},
["Visión velada"] = {
317719,
},
["Marcar evento"] = {
317720,
},
["Aplicación de fase"] = {
317722,
317725,
},
["Liberar ser feérico"] = {
317734,
332884,
},
["Sanación de tejesueños"] = {
317735,
},
["Calma floral"] = {
317741,
},
["Jugoasaz madura"] = {
317742,
},
["Lanzamiento de cajón"] = {
317747,
321404,
},
["Tirando de las vides"] = {
317758,
},
["Corruption Death (DNT)"] = {
317762,
},
["Unido"] = {
317763,
327797,
},
["Reputación adquirida"] = {
317766,
},
["Salto de jabalina"] = {
317770,
317771,
317815,
317820,
},
["Aparición de Dechado"] = {
317772,
},
["[DNT] Anima State Chest"] = {
317777,
317914,
},
["Erupción estigia"] = {
317779,
317781,
1295025,
1295078,
1295261,
1295563,
},
["Erupción de las sombras"] = {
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
["Marcar bestia de guerra"] = {
317784,
},
["Alforjas de alpaca"] = {
317795,
},
["Pozo espiritual (aura periódica)"] = {
317803,
},
["Cosmetic - Bastion Hostile Memory State"] = {
317804,
},
["Pluma mágica (prohibido hablar)"] = {
317809,
},
["Soul Hole Area Trigger"] = {
317810,
319427,
319428,
},
["Enredaderas de los hozpina"] = {
317811,
},
["Eliminar enredaderas de los hozpina"] = {
317812,
317813,
},
["Disparador de Moat"] = {
317814,
},
["Extrayendo historias"] = {
317817,
},
["Abom Explosion Credit"] = {
317822,
},
["Escena de explosión de abominación"] = {
317823,
},
["[DNT] Visions Food Buff"] = {
317828,
},
["[DNT] Credit - Elite Objective Complete"] = {
317831,
317832,
317833,
},
["Kill Credit: Elite Objective"] = {
317834,
},
["Instrucciones de Niya"] = {
317837,
},
["Estoque en lobo"] = {
317842,
},
["Hoja radiante"] = {
317853,
317857,
317862,
317863,
1253359,
1266012,
},
["Poderío dracónico"] = {
317859,
317860,
},
["Sangre robada"] = {
317861,
},
["Warm Up Maldraxxus Finale Scenario"] = {
317867,
},
["Mirada estupefaciente"] = {
317873,
317874,
318975,
318976,
318977,
},
["Espíritu energizado"] = {
317878,
319444,
351078,
},
["Tutorial - Mounts (DNT)"] = {
317879,
},
["Hollín entorpecedor"] = {
317880,
317882,
317883,
317884,
},
["Tutorial - Specs (DNT)"] = {
317881,
},
["Bendición del Vacío"] = {
317885,
},
["Jump To Dest, Set Anchor"] = {
317886,
},
["[DNT] Credit - War Wagon"] = {
317887,
},
["[DNT] Credit - War Wagon Objective Complete"] = {
317888,
},
["[DNT] Ping Vashj to Run Off to Ritual Site"] = {
317889,
},
["Tocar flauta"] = {
317891,
346059,
},
["Esquirla de cordura"] = {
317896,
},
["Daga de fragmento de piedra"] = {
317899,
},
["Bebiendo vial misterioso"] = {
317910,
},
["Estallido hemorrágico"] = {
317915,
},
["Cortadora"] = {
317916,
},
["Extracción de recuerdo en fase"] = {
317917,
},
["Colocando araña"] = {
317919,
317922,
317924,
},
["Carga estigia"] = {
317923,
},
["[DNT] Enrage Ready"] = {
317930,
},
["Doctrina de los Rechazados"] = {
317936,
331213,
},
["[DNT] Activate Stalkers"] = {
317937,
},
["[DNT] Generic - Kyrian Cast Omni"] = {
317945,
},
["[DNT] Deactivate Stalkers"] = {
317946,
},
["Pegote de gorm"] = {
317948,
317950,
317952,
317954,
317955,
317960,
},
["[DNT] Ping Vashj to Fight Mor'Bitan"] = {
317949,
},
["Escena de conversación de JR"] = {
317951,
317979,
317983,
},
["Interact (Send Event) [DNT]"] = {
317953,
319580,
319928,
351855,
359771,
362591,
362989,
397361,
},
["Arrojahechizos"] = {
317957,
},
["Paso de traslación"] = {
317958,
322292,
327811,
329013,
329749,
329750,
337780,
338837,
339913,
342005,
357199,
},
["Latigazo oscuro"] = {
317959,
338917,
358836,
365708,
},
["Tormenta natopolvo"] = {
317962,
317972,
1283123,
},
["Carga de conocimiento"] = {
317963,
},
["[DNT] Ping Vashj to Shoot Mor'Bitan"] = {
317964,
},
["[DNT] Spear Visual"] = {
317977,
387029,
},
["Clave de liberación"] = {
317978,
},
["Infundir ánima"] = {
317982,
346735,
},
["Cosmetic - Bastion Friendly Memory State"] = {
317987,
},
["Not USed"] = {
317988,
},
["En fase normal"] = {
317992,
},
["Tutorial - Holy Power (DNT)"] = {
317993,
317994,
},
["Guardián inerte"] = {
317995,
},
["Invocar a Almidosa"] = {
317996,
},
["Invocar a Kevin"] = {
317997,
350680,
350681,
},
["Mirada del más allá"] = {
317999,
},
["Quest Launch [DNT]"] = {
318004,
416710,
},
["Desafío del señor de la guerra"] = {
318006,
},
["Duel Strike"] = {
318007,
318012,
318023,
},
["Entrar a El camino a la totalidad"] = {
318008,
},
["Alma asolada"] = {
318010,
318011,
},
["Duel Soak Visual Area Trigger"] = {
318018,
},
["Duel Soak Visuals"] = {
318019,
318020,
},
["Lanza necrótica"] = {
318022,
},
["Recolectar huevo"] = {
318027,
318033,
318042,
318047,
318048,
318050,
318054,
},
["Recoger huevo"] = {
318029,
},
["Duel Fixate"] = {
318030,
},
["[DNT] Summon Stingers"] = {
318034,
318035,
},
["Invocar taumaturgo"] = {
318036,
},
["Duel Cover"] = {
318037,
},
["[DNT] Warning Bell"] = {
318041,
318043,
},
["Depósitos de ánima"] = {
318046,
321927,
},
["Polibrilla sedosa"] = {
318051,
},
["Alaflagelada de libramorte"] = {
318052,
},
["Summon: Quest Crypt 1 [DNT]"] = {
318053,
},
["Poder de las hojas"] = {
318055,
318057,
},
["Summon: Quest Crypt 2 [DNT]"] = {
318056,
},
["Determinación humilde"] = {
318058,
},
["Inmunidad a Fijación"] = {
318060,
},
["[DNT] Aqir Egg"] = {
318061,
},
["Anima-Filled [DNT]"] = {
318064,
},
["Llevar corazón"] = {
318066,
},
["Summon: Quest Crypt 3 [DNT]"] = {
318067,
},
["Desequilibrado"] = {
318071,
},
["Summon: Quest Crypt 4 [DNT]"] = {
318072,
},
["Cabecear"] = {
318073,
318074,
318075,
},
["Hacha profana"] = {
318080,
318081,
},
["Corazón de Emeni"] = {
318082,
},
["Stone Fiend on Arm [DNT]"] = {
318083,
},
["Arrojar corazón"] = {
318084,
},
["Maintain Summon Temel [DNT]"] = {
318089,
},
["Abrasado"] = {
318090,
323044,
402052,
402053,
417518,
1262026,
1262045,
},
["Atravesar dimensiones"] = {
318092,
318093,
319314,
319341,
},
["[DNT] Gyrocopter Rope"] = {
318099,
},
["[DNT] Carry Incubator"] = {
318100,
},
["[DNT] Marked"] = {
318101,
},
["Golpe rematador"] = {
318102,
},
["Summon Temel: QUEST [DNT]"] = {
318103,
},
["Marcar - Marileth"] = {
318104,
},
["Carillón de Velohuida"] = {
318105,
318107,
},
["[DNT] Summon Parts"] = {
318106,
},
["Favor del Príncipe Negro"] = {
318108,
},
["Anillo de nigromancia"] = {
318119,
},
["Escabullida sombría"] = {
318121,
318126,
},
["Consumido por el Vacío"] = {
318123,
318129,
1236610,
},
["[DNT] Dark Sermon 04"] = {
318130,
},
["[DNT] Dark Sermon 05"] = {
318131,
},
["[DNT] Dark Sermon 06"] = {
318132,
},
["Bendición de los malditos"] = {
318133,
},
["Marcar a Mograine"] = {
318136,
368016,
},
["[DNT] Advance Stage"] = {
318138,
},
["[DNT] Credit - Egg Hatched"] = {
318139,
},
["Visual de sombra en terreno"] = {
318140,
},
["Cosmetic Unstable Afterimage"] = {
318142,
},
["Imagen persistente inestable"] = {
318143,
},
["Cosmetic - Moonbeam State"] = {
318144,
},
["Colmillo de terrorciélago ahuecado"] = {
318145,
},
["Cosmetic - Frozen Memory State"] = {
318150,
},
["Aura del cuerno"] = {
318153,
},
["[DNT] Credit - Yu'gaz Picked"] = {
318155,
},
["Liberar recuerdo"] = {
318156,
318167,
318175,
318176,
318177,
318353,
},
["[DNT] Credit - Bitey Picked"] = {
318157,
},
["[DNT] Credit - Reginald Picked"] = {
318160,
},
["[DNT] Credit - Spike Picked"] = {
318161,
},
["Disolvente de insectos"] = {
318164,
318172,
319189,
331009,
331015,
},
["Visual de ala ósea"] = {
318166,
},
["[DNT] Place Meat"] = {
318168,
},
["[DNT] Ping - Beast Meat"] = {
318169,
},
["[DNT] Credit - Chunk of Meat"] = {
318170,
},
["[DNT] Ping - Bug Meat"] = {
318171,
},
["[DNT] Credit - Bug Meat"] = {
318173,
},
["[DNT] Credit - Void Meat"] = {
318180,
},
["Escupitajo de ánima"] = {
318181,
},
["[DNT] Ping - Void Meat"] = {
318182,
},
["Cosmetic - Night Warrior State"] = {
318183,
},
["El Cazador astado"] = {
318186,
321057,
},
["La guerrera nocturna"] = {
318188,
},
["[DNT] Hop"] = {
318191,
},
["Horizonte de eventos"] = {
318196,
319261,
362206,
363735,
411164,
425422,
425423,
425433,
425436,
1233968,
1234898,
1234899,
1234900,
1234901,
1235291,
1252819,
1257711,
1257713,
1257916,
1257921,
1257922,
1257923,
1260359,
},
["Peso del infinito"] = {
318197,
},
["[DNT] Necro Orb"] = {
318199,
},
["[DNT] Ping - Void Meat (Daily)"] = {
318200,
},
["Ráfaga sagrada"] = {
318201,
318205,
318206,
318208,
1246213,
},
["[DNT] Ping - Amathet Toys"] = {
318203,
},
["[DNT] Ping - Sandstone Hatchling"] = {
318209,
},
["Vitalidad impetuosa"] = {
318211,
318212,
318270,
318495,
318499,
},
["Mente aguda"] = {
318214,
318216,
318269,
318494,
318498,
},
["Misil de fragmento de alma"] = {
318215,
},
["Protección de Willow"] = {
318217,
},
["Ímpetu mortal"] = {
318218,
318219,
318268,
318493,
318497,
1250271,
1250272,
},
["Aceleración de pulso"] = {
318220,
318227,
318266,
318492,
318496,
},
["[DNT] Ping - Mogu Anima"] = {
318228,
},
["Tirolesa de Ardenweald"] = {
318235,
318261,
},
["Invocar elemental de cenizas"] = {
318236,
319419,
},
["Poder del señor de la guerra"] = {
318238,
},
["Death (DNT)"] = {
318240,
},
["Invocar alavelo"] = {
318241,
},
["[DNT] Ping - Royal Jelly"] = {
318244,
},
["[DNT] Credit - Royal Jelly"] = {
318249,
},
["Vigía de daños inestable"] = {
318253,
},
["Descarga cinérea"] = {
318255,
347153,
},
["Sobrecarga de ánima"] = {
318259,
324307,
324317,
325599,
325600,
338291,
338293,
},
["Begin Conversation"] = {
318288,
318290,
318291,
318292,
},
["Bendición de la Arconte"] = {
318295,
345499,
},
["Anulando"] = {
318296,
1224291,
},
["Marcar obrero"] = {
318297,
},
["Escáner de calor"] = {
318298,
},
["Cría puasombra"] = {
318300,
318320,
318321,
318328,
318330,
318333,
},
["Veneno de babosa"] = {
318306,
},
["Salva de baba"] = {
318309,
318311,
318315,
},
["[DNT] Change Name - Bitey"] = {
318310,
},
["[DNT] Play RTC: Kleia's Ascension"] = {
318313,
},
["Alertar a Zelek"] = {
318314,
},
["Awaken (DNT)"] = {
318318,
},
["[DNT] Minus Kill"] = {
318322,
},
["[DNT] Normal  Kill"] = {
318323,
},
["[DNT] Elite Kill"] = {
318324,
},
["[DNT] Rare Kill"] = {
318325,
},
["[DNT] Rare Elite Kill"] = {
318326,
},
["Listen to Moonberry Credit [DNT]"] = {
318331,
},
["[DNT] Credit - Training Complete"] = {
318332,
},
["[DNT] Level Up"] = {
318338,
},
["Avatar de las Tierras de las Sombras"] = {
318339,
318342,
318344,
},
["[DNT] Generic - Kyrian Ready Omni"] = {
318343,
},
["Sunset (DNT)"] = {
318347,
},
["[DNT] Kill"] = {
318348,
},
["Corriente de almas"] = {
318350,
318366,
},
["Visuals"] = {
318354,
327438,
338943,
1250483,
},
["Limpieza de la guerrera nocturna"] = {
318355,
},
["[DNT] Change Name - Yu'gaz"] = {
318356,
},
["[DNT] Change Name - Reginald"] = {
318357,
},
["[DNT] Change Name - Spike"] = {
318358,
},
["Liberando ánima"] = {
318362,
319923,
},
["[DNT] Hatchling Dance"] = {
318372,
},
["Rastreador de logro bien hinchado"] = {
318373,
},
["Missile: Summon Manifestation (Flavor) [DNT]"] = {
318374,
},
["Periodic: Cast Missile (Flavor) [DNT]"] = {
318375,
},
["Summon Manifestation (Flavor) [DNT]"] = {
318376,
},
["Objetivo de Descarga de ámbar"] = {
318377,
},
["Determinación imperturbable"] = {
318378,
},
["Consejo de experto - Emeni"] = {
318379,
},
["Efecto de borde de Cámara de Corazón"] = {
318380,
},
["Absorbiendo carga"] = {
318382,
318383,
318395,
},
["Consejo de experto - Marileth"] = {
318390,
},
["Hedor infecto del gran gusano"] = {
318391,
318619,
},
["Aliento del más allá"] = {
318394,
},
["Sangre reconstituida"] = {
318396,
},
["[DNT] Flag Daily Tracker"] = {
318398,
},
["Play Scene - Cosmetic Flavor"] = {
318399,
},
["Consejo de experto - Ara'lon"] = {
318400,
},
["Cosmetic - Stoneskin - Gargoyle"] = {
318401,
},
["Vendaval cinéreo"] = {
318402,
},
["Empujar carretilla"] = {
318403,
352558,
1255304,
},
["Machaque suavizante"] = {
318406,
},
["Susurros discordantes"] = {
318409,
318491,
},
["Tormenta cinérea"] = {
318418,
318420,
318605,
},
["Poción verde"] = {
318425,
409636,
},
["Guardián de guiso"] = {
318426,
318987,
},
["Reclutar tropa cuerpo a cuerpo veterana"] = {
318427,
},
["Reclutar tropa de largo alcance veterana"] = {
318428,
},
["Reclutar tropa montada veterana"] = {
318429,
},
["Reclutar tropa acuática veterana"] = {
318430,
},
["Vision of N'Zoth"] = {
318448,
},
["Rodeado"] = {
318452,
457742,
},
["Grupo de huevos aqir"] = {
318453,
},
["Poder purificador"] = {
318465,
},
["[DNT] Corruption Effect Debug"] = {
318500,
318501,
318502,
318503,
318504,
318505,
318506,
318507,
318508,
318509,
318510,
318511,
318512,
318513,
318514,
318515,
318516,
318517,
318518,
318519,
318520,
318521,
318522,
318523,
318524,
318526,
318527,
318528,
318529,
318530,
318531,
},
["[DNT] Gateway to Beyond"] = {
318533,
318536,
},
["[DNT] Portal Cast Enabled"] = {
318535,
},
["Ansia de Vacío"] = {
318537,
},
["[DNT] Jump Out"] = {
318545,
},
["Función privada"] = {
318546,
318593,
},
["Abandonar incubadora"] = {
318549,
},
["Mutación vil'thik"] = {
318550,
},
["Lanza de ánima"] = {
318563,
318577,
318578,
318599,
318703,
318885,
318903,
318914,
319345,
},
["Carne abrasada"] = {
318565,
},
["Ojos que todo lo ven"] = {
318571,
},
["Caza de zorros"] = {
318582,
},
["El plan"] = {
318591,
},
["Proclama vil"] = {
318623,
318656,
318673,
318705,
326417,
326418,
},
["Piso 6"] = {
318624,
},
["Piso 11"] = {
318627,
},
["Piso 16"] = {
318628,
},
["Invocar a Paranomos"] = {
318633,
},
["¡Esbirros!"] = {
318634,
318936,
348772,
},
["Invocar a Racklesnatz"] = {
318637,
},
["Invocar al Bobo"] = {
318639,
},
["Piso 1"] = {
318648,
352894,
},
["Vísceras corruptas"] = {
318657,
318678,
318688,
318708,
318714,
},
["Pequeñín resbaladizo"] = {
318679,
},
["¡A correr!"] = {
318680,
442414,
442415,
1281715,
},
["Recogiendo…"] = {
318682,
409680,
1302187,
},
["Tropezado"] = {
318685,
},
["Atrapar a Renny"] = {
318692,
318693,
},
["[DNT] Curling"] = {
318695,
},
["[DNT] Immune To Bolster"] = {
318696,
},
["Odio voraz"] = {
318706,
318795,
318811,
318816,
318837,
318845,
319057,
319115,
319476,
},
["Da la señal a Paranomos"] = {
318709,
318719,
},
["Poderío de ánima"] = {
318718,
},
["¡Atrapa a ese zorro!"] = {
318722,
318726,
318733,
318802,
318803,
318882,
318883,
},
["Dar señal a Racklesnatz"] = {
318731,
318732,
318749,
318750,
},
["Temporizador de escape"] = {
318735,
},
["Cancel Fox Hunting"] = {
318752,
},
["Perseguir ratón"] = {
318753,
},
["Dar la señal al Bobo"] = {
318756,
318757,
},
["Aparición de psicófago"] = {
318766,
318767,
},
["Estallido psíquico"] = {
318768,
319013,
},
["Sinapsis potenciada"] = {
318769,
},
["Anomalía psicófaga"] = {
318770,
318969,
},
["Recolectar ánima"] = {
318776,
318778,
322476,
},
["Ghostly Cosmetic (Hover, Allow While Dead)"] = {
318781,
},
["Invocar mago"] = {
318782,
318783,
},
["Pacto de la muerte"] = {
318787,
318789,
443609,
},
["Fuego fatuo de ánima"] = {
318792,
},
["Cancel All Maintain Summons/Despawn Personal Phase [DNT]"] = {
318794,
},
["Corte de hojas"] = {
318796,
},
["Resucitar espectros"] = {
318798,
330788,
},
["Catch Renny: Ardenweald Credit"] = {
318805,
},
["Catch Renny: Bastion Credit"] = {
318806,
},
["Filo cortante"] = {
318807,
},
["Portal al paraíso"] = {
318820,
},
["Muerte atrapante"] = {
318825,
318830,
},
["Hondonada Abisal"] = {
318826,
},
["Aturdimiento de repulsión"] = {
318834,
464209,
464765,
1213820,
1226807,
1264166,
1276838,
1277454,
},
["Golpes en erupción"] = {
318835,
318841,
318857,
},
["Saeta de pecados"] = {
318844,
319447,
341133,
344946,
},
["Cosmetic Summon In Gargoyle Male"] = {
318858,
324237,
344872,
},
["Escudo voraz"] = {
318860,
},
["Moscas persistentes"] = {
318862,
},
["Hedor infecto del más allá"] = {
318872,
},
["Catch Renny: Maldraxxus Credit"] = {
318874,
},
["Renny"] = {
318876,
},
["Pasiva oculta de Renny"] = {
318886,
},
["Traslación de Renny"] = {
318887,
},
["Eres interesante"] = {
318902,
318904,
},
["Espádaran"] = {
318911,
318979,
318992,
},
["Cancel maintain summons"] = {
318912,
347828,
347832,
347834,
347835,
},
["Espíritu enredador"] = {
318920,
318924,
318925,
},
["Teletransportación Espíritu enredador"] = {
318928,
},
["Travesuras vulpinas"] = {
318939,
},
["Hoja de pecados"] = {
318946,
319009,
},
["Eructo purulento"] = {
318949,
334927,
},
["¡Próximo reino!"] = {
318953,
},
["Selector de habilidad"] = {
318954,
},
["Mansión de esbirros"] = {
318959,
},
["Puño de Krengaath"] = {
318988,
318996,
318997,
319077,
319087,
319088,
319092,
319093,
319094,
319095,
319096,
},
["Aura de prueba de Puño de Krengaath"] = {
318989,
},
["Armadura garra letal"] = {
318998,
},
["Voz del Carcelero"] = {
319000,
},
["Explosión estremecedora"] = {
319001,
},
["Zambullida voraz"] = {
319002,
319014,
1245404,
1245406,
1245839,
1248151,
1248153,
1257693,
1259403,
1259824,
},
["¡Suelten a los perros!"] = {
319003,
319007,
},
["Frenesí desesperado"] = {
319011,
},
["Paso neblinoso"] = {
319012,
337887,
},
["[DNT] Burrow"] = {
319018,
319024,
319025,
},
["Muda regenerativa"] = {
319021,
319022,
347539,
},
["Ráfaga oscurecida"] = {
319026,
},
["Llamar psicófagos"] = {
319028,
},
["Puyazo mejorado"] = {
319032,
},
["Golpear árbol"] = {
319034,
},
["Crea un pergamino sellado de podredumbre de alma."] = {
319035,
},
["[DNT] Mustered Wagon"] = {
319036,
},
["[DNT] Mustering"] = {
319037,
},
["Despistado"] = {
319039,
},
["Pesas de eletio"] = {
319041,
347968,
},
["Lee Piedra de pecados de la Inquisidora Stelia"] = {
319043,
},
["Gorgoa"] = {
319044,
326951,
},
["Lee Piedra de pecados del Inquisidor Vilhelm"] = {
319049,
},
["Invocar alma desterrada"] = {
319052,
},
["Teletransporte a comienzo de gesta"] = {
319055,
},
["Velo de eletio"] = {
319056,
356954,
},
["Piso 21"] = {
319060,
},
["Piso 26"] = {
319061,
},
["[DNT] Credit Check"] = {
319062,
319072,
},
["Veneno hiriente mejorado"] = {
319066,
},
["[DNT] Willowblossom Gossip Convo 1"] = {
319067,
},
["[DNT] Willowblossom Gossip Convo 2"] = {
319068,
},
["[DNT] Willowblossom Gossip Convo 3"] = {
319069,
},
["Mugre corrosiva"] = {
319070,
328531,
338889,
340210,
340211,
340219,
1215412,
1215413,
},
["Arremetida de alma"] = {
319071,
319078,
},
["[DNT] Willowblossom Combat Convo 1"] = {
319073,
},
["[DNT] Willowblossom Combat Convo 2"] = {
319074,
},
["[DNT] Create Tonal Mallet"] = {
319075,
},
["Reproducir escena: Dinero fácil"] = {
319081,
347682,
},
["Rebelde alaoscura"] = {
319083,
321933,
321941,
328220,
},
["Señuelo de neblinas"] = {
319085,
319086,
319089,
},
["Pedestal Used (DNT)"] = {
319102,
},
["Lightspawn Freed (DNT)"] = {
319108,
},
["Combinando"] = {
319109,
1242050,
1254539,
1255825,
1255826,
1255827,
1255828,
},
["Speak with Alexstrasza Credit"] = {
319114,
},
["[DNT] Ping - Watcher Doors Closing"] = {
319116,
},
["Cosmetic Stalker Siphon"] = {
319117,
},
["Ejecutor petronato inerte"] = {
319118,
},
["Construction Window: Stoneborn Executor [DNT]"] = {
319119,
},
["Dummy [DNT]"] = {
319121,
321423,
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
["Contribute Anima [DNT]"] = {
319122,
},
["Ping Alexstrasza for RP"] = {
319123,
},
["Fizzle"] = {
319125,
319717,
},
["[DNT] Wielding Fearbreaker"] = {
319130,
},
["Cancel Stew Ward"] = {
319133,
},
["Light Ritual (DNT)"] = {
319137,
},
["Aplastamiento silvano"] = {
319138,
319140,
},
["Esfera purificadora"] = {
319139,
319141,
319142,
412089,
412090,
412093,
412095,
},
["Override: Inquisitor Stelia [DNT]"] = {
319143,
},
["Ácaro con alma"] = {
319144,
},
["Teletransporte a ácaro"] = {
319146,
},
["Fist of Krengaath Unlurk FX"] = {
319148,
},
["Marcar a Varlassen 1"] = {
319154,
},
["Explosión de ánima"] = {
319155,
319156,
340061,
353592,
364194,
368731,
},
["Ask for Secret Credit"] = {
319159,
},
["[DNT] Cancel Convo - Uldir Diagnostic"] = {
319161,
},
["[DNT] Cancel Convo - Network Diagnostics"] = {
319162,
},
["[DNT] Cancel Convo - Uldaman Diagnostics"] = {
319163,
},
["[DNT] Cancel Convo - Ulduar Diagnostics"] = {
319164,
},
["[DNT] Cancel Convo - Chamber Intro"] = {
319165,
},
["Return with Book Credit"] = {
319166,
},
["Cancelar activador de rechazo"] = {
319169,
},
["[DNT] Titan Channel"] = {
319170,
},
["Countercurse Channel Done credit"] = {
319176,
},
["Lanzar contramaldición"] = {
319177,
345021,
345227,
},
["Cosmetic Glow"] = {
319179,
},
["¡Realizar una contramaldición!"] = {
319181,
},
["[DNT] Generic - Dark Kyrian Drain Beam Channel on Stalkers"] = {
319182,
},
["Rugido petrificante"] = {
319186,
334852,
334889,
334919,
},
["Campo de flores"] = {
319191,
320101,
342761,
342774,
342781,
},
["Devorar haz"] = {
319193,
319436,
},
["Kill Credit: Destroy Statue [DNT]"] = {
319195,
388737,
},
["Kill Credit: Dig Dirt [DNT]"] = {
319196,
},
["Kill Credit: Destroy Planks 2 [DNT]"] = {
319198,
},
["Kill Credit: Destroy Planks 3 [DNT]"] = {
319200,
},
["Kill Credit: Open Shutters [DNT]"] = {
319201,
319396,
},
["Conversación de Acábalos a mi manera"] = {
319202,
},
["Kill Credit: Light Candle 1 [DNT]"] = {
319203,
},
["Kill Credit: Light Candle 2 [DNT]"] = {
319204,
},
["Kill Credit: Light Candle 3 [DNT]"] = {
319205,
},
["Difusor de eletio"] = {
319206,
319209,
347969,
347970,
356851,
356852,
},
["Cenizas petrificantes"] = {
319207,
},
["Mariposa social"] = {
319210,
320127,
320130,
320209,
320212,
},
["Voz tranquilizadora"] = {
319211,
320267,
},
["Crisálida potenciada"] = {
319213,
320009,
},
["Polvo de feeris"] = {
319214,
319970,
320067,
323695,
332913,
},
["Sonámbulo"] = {
319216,
320235,
},
["Cápsula rejuvenecedora"] = {
319217,
320221,
320224,
320225,
320226,
348121,
350041,
},
["Tutorial -  Remind Use Item"] = {
319220,
},
["Explosión de brillantina"] = {
319224,
319400,
},
["Misil de seguimiento de rugido petrificante"] = {
319225,
},
["Colmillos corruptos"] = {
319226,
319228,
},
["Aplastamiento animístico"] = {
319227,
},
["Invocación iracunda"] = {
319229,
},
["Pacto profano"] = {
319230,
319232,
319233,
319236,
319238,
319240,
319243,
319245,
319248,
319249,
319255,
},
["[DNT] Scene - Restart Forge"] = {
319242,
319888,
320205,
320206,
},
["Succionar a los malvados"] = {
319250,
319253,
},
["Succionar ira"] = {
319251,
319490,
},
["Kill Credit: Light Candle 4 [DNT]"] = {
319252,
},
["Haz de atracción"] = {
319254,
},
["Ping Bunny + Update Phase [DNT]"] = {
319256,
},
["Desarmar contramedida"] = {
319257,
},
["[DNT] Cancel - Webbed"] = {
319263,
},
["[DNT] Magni Exclusion"] = {
319264,
319265,
},
["Evento de repulsión de cebo"] = {
319267,
},
["Summon Ash Elemental Add Unlurk FX"] = {
319272,
},
["Bozal de eletio"] = {
319276,
},
["Ráfaga sombría"] = {
319277,
319282,
},
["Veterano de la Cuarta Guerra"] = {
319278,
},
["Alambique de eletio"] = {
319279,
},
["Faro de eletio"] = {
319280,
},
["Vasija vital de eletio"] = {
319281,
},
["Generic Dust Poof Visual - Charge or Leap arrival Visual"] = {
319283,
},
["Lágrima de eletio"] = {
319285,
},
["Farol de eletio"] = {
319287,
},
["Incensario de eletio"] = {
319288,
},
["Absorción animística"] = {
319291,
},
["[DNT] Scene - Uldum Intro"] = {
319299,
319302,
319303,
},
["Marcar a Varlassen 2"] = {
319300,
},
["Revisador de anillo de champiñones"] = {
319301,
},
["Invocar a Macabro"] = {
319306,
},
["Summon Ash Elemental Broadcast Local Push Data"] = {
319307,
},
["Polinización brillosa"] = {
319308,
},
["Kill Credit: End of the Road"] = {
319312,
319313,
},
["Rosa de medianoche"] = {
319315,
},
["Energía animística"] = {
319316,
},
["[DNT] Credit - Zan-Tien Lore"] = {
319317,
},
["[DNT] Credit - Dokani Lore"] = {
319318,
},
["[DNT] Credit - Baruk Lore"] = {
319319,
},
["[DNT] Credit - Rajani Lore"] = {
319320,
},
["[DNT] Event - Serpent Masters Read"] = {
319321,
319329,
},
["[DNT] Event - Will of Stone Read"] = {
319322,
319331,
},
["[DNT] Event - Power Through Blood Read"] = {
319323,
319330,
},
["[DNT] Event - Origins Read"] = {
319324,
319332,
},
["Matriarca aparece"] = {
319333,
319378,
319379,
},
["Cancel Matriarch"] = {
319337,
},
["[DNT] Blood Casting"] = {
319338,
},
["[DNT] Blood Channel"] = {
319339,
},
["[DNT] Channel Lightning"] = {
319340,
},
["[DNT] Subjugation"] = {
319342,
},
["Trueno sísmico"] = {
319343,
},
["El precio del infinito"] = {
319346,
321428,
},
["Reencarnación mejorada"] = {
319352,
},
["[DNT] Phalynx Transform"] = {
319358,
},
["Kill Credit: Find Fragment [DNT]"] = {
319359,
359612,
},
["Test  AOE Sinstone Golem Spell"] = {
319360,
319362,
},
["Invocar a Dezz'komunal"] = {
319361,
},
["Plantando champiñón"] = {
319368,
},
["Escape espantoso"] = {
319375,
},
["[DNT] Mirror Bunny Ping"] = {
319377,
},
["[DNT] Teleport - Back to Palace"] = {
319381,
},
["[DNT] Generic - Dark Kyrian Beam Channel Omni on Stalkers"] = {
319382,
},
["Caos pavoroso"] = {
319383,
319384,
319385,
319404,
},
["Saliendo..."] = {
319387,
},
["Fórmula desecadora"] = {
319388,
319418,
},
["Ping Tizo"] = {
319389,
},
["Necropotenciado"] = {
319392,
},
["Kill Credit: Destroy Planks 1 [DNT]"] = {
319393,
},
["Destrucción del Vacío"] = {
319401,
319402,
319944,
1215161,
},
["[DNT] Scene - Restart Engine"] = {
319405,
319410,
319413,
},
["Pecado fusionado"] = {
319406,
319409,
},
["Rakheo Area Trigger"] = {
319407,
},
["Festus, génesis de eones"] = {
319408,
319590,
319901,
320241,
334043,
348164,
},
["Piso 31"] = {
319412,
},
["[DNT] Javelin Throw"] = {
319415,
},
["Reptadores espeluznantes"] = {
319417,
319440,
319443,
329238,
329239,
345414,
346862,
346863,
},
["Mordidas revoloteantes"] = {
319429,
319536,
},
["[DNT] POI Prereq"] = {
319430,
},
["Copy Appearance"] = {
319431,
319542,
},
["Transformación cosmética: Estatuas de Revendreth"] = {
319433,
},
["Cosmetic Cancel All Stoneborn Transforms"] = {
319434,
},
["Restos desalmados"] = {
319435,
},
["Invisibilidad - Acechador"] = {
319437,
319461,
},
["Invocar a Retorcemortis"] = {
319438,
},
["[DNT] Ping - Reset Gossip"] = {
319448,
},
["Temporizador del controlador de púas"] = {
319450,
319464,
319468,
319577,
319833,
331555,
331559,
331563,
},
["Púa"] = {
319452,
319455,
319469,
319837,
},
["[DNT] Suppress Gossip"] = {
319453,
},
["Llamado del druida anciano"] = {
319454,
426784,
426790,
},
["Tirando del zarcillo"] = {
319456,
},
["[DNT] Ping - Questline Complete"] = {
319458,
},
["Comment Ping Emeni"] = {
319462,
},
["Dionae - Pulso de combate"] = {
319463,
319467,
319471,
},
["Iniciar gesta final de Maldraxxus"] = {
319466,
},
["[DNT] Reset Names"] = {
319472,
},
["[DNT] Ping - Mount Up"] = {
319474,
},
["Clemencia de los Rechazados"] = {
319475,
},
["Infundir"] = {
319481,
320467,
323924,
344528,
387618,
387619,
454691,
1264047,
},
["Aparición de jefe - Solo sonido"] = {
319486,
},
["Ping Dredgers [DNT]"] = {
319491,
},
["Uprooting Creature - Uprooting [DNT]"] = {
319492,
},
["Ojo del Carcelero: Nivel actual 00"] = {
319493,
},
["Ojo del Carcelero: Nivel actual 01"] = {
319494,
},
["Ojo del Carcelero: Nivel actual 02"] = {
319495,
},
["Ojo del Carcelero: Nivel actual 03"] = {
319496,
},
["Uprooting Creature - Cleanup [DNT]"] = {
319498,
},
["Dummy Bat Hanging Anim"] = {
319499,
},
["Cosmetic - Slime Cauldron"] = {
319502,
},
["Ojo del Carcelero: Nivel actual 04"] = {
319503,
},
["Grilletes angustiantes"] = {
319505,
319509,
},
["Arrebato de odio"] = {
319506,
},
["Desollando con cuidado"] = {
319508,
},
["Desuello cuidadoso"] = {
319511,
322727,
322776,
322792,
},
["Muerte de la Matriarca"] = {
319512,
},
["Anomalía desconocida"] = {
319513,
319520,
},
["Succionar odio"] = {
319514,
319529,
319532,
319533,
},
["[DNT] Reuse Me [MTMM]"] = {
319515,
},
["[DNT] See Mikanikos Hammer"] = {
319516,
},
["Uprooting Creature - Complete [DNT]"] = {
319518,
},
["Abandonar batalla"] = {
319523,
},
["Lanzar martillo kyriano"] = {
319525,
},
["Invocación periódica de atacantes"] = {
319527,
319530,
336765,
336766,
},
["[DNT] Summon Kyrian"] = {
319528,
321429,
321430,
321431,
325592,
325598,
330787,
331002,
335065,
335066,
339462,
},
["Sombrío (nigromántico)"] = {
319540,
},
["Cáliz rebosante"] = {
319544,
336839,
357747,
},
["[DNT] Kill Credit: Vesper"] = {
319550,
},
["Clima de tormenta de polvo"] = {
319554,
},
["Construir barricada improvisada"] = {
319556,
},
["En barricada"] = {
319557,
},
["Manos atrapantes"] = {
319558,
319567,
319585,
319589,
319639,
333710,
333712,
333713,
333714,
342691,
},
["Martillo del dragador"] = {
319565,
},
["Hostigar"] = {
319566,
},
["Override: Inquisitor Vilhelm [DNT]"] = {
319570,
},
["Communing channel done credit"] = {
319578,
},
["Búsqueda de presa de ánima"] = {
319579,
319582,
},
["[DNT] Countdown"] = {
319581,
344064,
416721,
},
["[DNT] Grant Supplies"] = {
319587,
319596,
},
["Eject All Players [DNT]"] = {
319588,
},
["Salto destrozapiedras"] = {
319592,
319941,
319962,
},
["[DNT] Talking Heads 01"] = {
319593,
},
["[DNT] Talking Heads 02"] = {
319594,
327153,
},
["[DNT] Talking Heads 03"] = {
319595,
327157,
},
["Sacrificado en nombre de N'Zoth"] = {
319601,
},
["Desbloquear atajo"] = {
319605,
319649,
},
["Shortcut - Floor 11"] = {
319607,
},
["Crédito de muerte: Tesoro pequeño"] = {
319608,
},
["[DNT] Fade to White"] = {
319612,
342205,
351497,
},
["[DNT] Fade From White"] = {
319613,
325536,
},
["[DNT] Completion Dummy Ping"] = {
319615,
},
["Energía de Isquelión"] = {
319616,
},
["Preparar Golpe de ánima"] = {
319618,
},
["Trampa de desplazamiento"] = {
319619,
319627,
319634,
319636,
320155,
320183,
320834,
334199,
345518,
},
["[DNT] Paralytic Toxin"] = {
319621,
},
["Realineación de objetivo de maldraquita"] = {
319622,
},
["Remolino de ánima"] = {
319623,
},
["Piso más alto"] = {
319624,
},
["Parásito fantasmal"] = {
319626,
319765,
473577,
},
["Hide Death Knights (DNT)"] = {
319630,
},
["Summon Shandris (DNT)"] = {
319631,
319635,
320110,
320111,
320119,
323677,
323678,
},
["Muerte instantánea en AdE"] = {
319638,
332910,
},
["[DNT] Anima Ward Ping"] = {
319640,
},
["Teleport to Ledge [DNT]"] = {
319641,
356135,
},
["Door of Shadows Teleport Visuals [DNT]"] = {
319642,
},
["Reflejos empíreos"] = {
319644,
},
["[DNT] Gauntlet Right"] = {
319647,
},
["Pacto del negociante"] = {
319648,
},
["Cabezazo feroz"] = {
319650,
},
["Drenaje hambriento"] = {
319654,
319655,
},
["Carry Sinstone Medium 3 [DNT]"] = {
319656,
},
["Oleada de esencia"] = {
319657,
320862,
},
["[DNT] Gauntlet Left"] = {
319658,
},
["[DNT] Breastplate"] = {
319659,
},
["[DNT] Neckplate"] = {
319660,
},
["Anular color de barra de energía (azul)"] = {
319662,
346322,
},
["[DNT] Credit - Minus Kill"] = {
319665,
},
["[DNT] Transition to Boss Phase"] = {
319667,
319670,
327424,
},
["[DNT] Transition To Boss Phase"] = {
319668,
},
["Alcance espectral"] = {
319669,
},
["Descarga de poder sobrecogedor"] = {
319673,
332357,
},
["AICast: Despawn Personal Phase [DNT]"] = {
319675,
340697,
353003,
},
["Aturdido y derribado"] = {
319680,
},
["Bloqueador: Sin aura de fase"] = {
319681,
},
["8.3 N'Zoth Raid - Obsidian Destroyer - Boss - [INTERNAL] Damage Add - 01 Damage - TJS"] = {
319683,
},
["Esencia viviente"] = {
319684,
330470,
},
["Machaque cercenante"] = {
319685,
},
["Absorción de esencia"] = {
319687,
319688,
330468,
404157,
404219,
404221,
},
["Enter Torghast (DNT)"] = {
319692,
},
["Moviendo"] = {
319693,
330076,
330078,
},
["[DNT] Fearstalker Slain By Accuser"] = {
319700,
},
["Torrente de sangre"] = {
319702,
319703,
326389,
1303230,
1303235,
},
["[DNT] Place Crystal"] = {
319704,
},
["[DNT] Red Shadowy Effect"] = {
319705,
},
["[DNT] Sabotage Obelisk"] = {
319708,
},
["Salto tenaz"] = {
319711,
319714,
},
["Carga descomunal"] = {
319713,
319715,
319718,
},
["Ráfaga de la guerrera nocturna"] = {
319716,
320052,
320053,
320059,
320065,
349950,
349952,
349953,
349955,
355272,
355274,
355275,
355281,
},
["Colisión brutal"] = {
319719,
},
["Las Fauces: Salto a Cocyrus"] = {
319721,
319722,
328867,
328941,
348311,
350000,
350001,
350004,
},
["Proyección maculada"] = {
319723,
},
["[DNT] Generic - Kyrian Impact"] = {
319725,
},
["[DNT] Eridia Conversation"] = {
319726,
},
["Rugido empíreo"] = {
319727,
},
["Reverse Cast: Drain Anima [DNT]"] = {
319730,
},
["[DNT] HoO Interior"] = {
319731,
},
["Carne de baba viviente"] = {
319732,
324366,
324377,
},
["Llamado pétreo"] = {
319733,
319734,
327145,
},
["[DNT] Activate Obelisk"] = {
319736,
},
["Invocar al domador de gorms Tizo"] = {
319740,
},
["Luz reflejada"] = {
319742,
319771,
319772,
321411,
321493,
},
["Sigilo de vinculación"] = {
319743,
},
["[DNT] Rendle Work on Gargon"] = {
319747,
319748,
},
["CH03 Personal Phase"] = {
319750,
},
["Las Fauces: Salto a Campos de Tormento"] = {
319751,
319752,
},
["Las Fauces: Salto a Crisol de los Malditos"] = {
319754,
319756,
},
["Throughput Conduit Entry"] = {
319755,
},
["Survival Conduit Entry"] = {
319757,
},
["Utility Conduit Entry"] = {
319758,
},
["[DNT] Cancel Conversation"] = {
319759,
319768,
338602,
345190,
361131,
361862,
363803,
364056,
364260,
365079,
366481,
366482,
366483,
366485,
366487,
366502,
366568,
366569,
366570,
366572,
366761,
366772,
366783,
368752,
368834,
369228,
369441,
369449,
370116,
371474,
371481,
373697,
373719,
373847,
374078,
374435,
374464,
374843,
383324,
383360,
383966,
392857,
392975,
394360,
394374,
394510,
394511,
396837,
397345,
397944,
399955,
400560,
403055,
403343,
403572,
403581,
404081,
408240,
426100,
435099,
435346,
435530,
435562,
436301,
440690,
440692,
440693,
463400,
464254,
1221546,
1221547,
1221548,
1221669,
1224336,
1224361,
1224687,
1235103,
1236672,
1236673,
1308969,
},
["Controlador de merodeo de mascota"] = {
319762,
},
["ForceCast: Conversation 1 [DNT]"] = {
319763,
},
["Conversation 1 [DNT]"] = {
319764,
},
["Ojo del Carcelero: Agregar puntos"] = {
319766,
319769,
335346,
335348,
335350,
335352,
335353,
340449,
343018,
345040,
345049,
345603,
347464,
347465,
347466,
347467,
347468,
347469,
347470,
347471,
347472,
347473,
347474,
347475,
347476,
347477,
347478,
347479,
348182,
348183,
348594,
354832,
},
["Start Private Conversation [DNT]"] = {
319767,
},
["Atraer babas"] = {
319776,
319777,
324459,
324490,
326247,
326248,
326273,
327062,
327063,
327064,
327067,
327068,
327224,
327228,
327229,
327230,
327232,
327581,
327584,
327585,
327586,
327587,
327597,
327598,
327599,
327600,
327603,
327604,
327605,
327608,
327609,
327612,
327613,
327614,
328663,
333417,
333418,
333419,
335514,
335517,
335524,
335525,
339209,
339210,
339211,
339217,
339218,
339219,
},
["Converger"] = {
319779,
},
["Consumir baba"] = {
319780,
},
["[DNT] Sin'dane Ping"] = {
319784,
},
["Night Warrior Charge (DNT)"] = {
319785,
},
["Empowered Visuals Only [DNT]"] = {
319810,
},
["Nombrada y deshonrada"] = {
319816,
},
["En la grieta"] = {
319818,
},
["Mordedura regia"] = {
319821,
},
["Protección de Lord Chambelán"] = {
319823,
},
["[DNT] Play RTC: Workshop Move Out"] = {
319824,
},
["Púa metálica"] = {
319834,
319838,
331554,
331558,
331562,
},
["[DNT] Credit - Banner Interact"] = {
319839,
},
["[DNT] Credit - Zara'thik War Banner"] = {
319841,
},
["Ping Breach Controller"] = {
319842,
},
["Tierra de los muertos"] = {
319874,
319887,
319897,
319900,
319902,
319909,
321226,
333626,
333627,
},
["Ping Breach Members"] = {
319885,
},
["Repulsión de alma"] = {
319886,
},
["Carne putrefacta"] = {
319889,
319890,
},
["Cristal de ánima fracturado"] = {
319892,
},
["Tainted Anima Crystal Ping"] = {
319893,
},
["Misil de sifón de ánima maculado"] = {
319896,
},
["Reemplazo de ataque automático"] = {
319905,
320578,
320590,
},
["Aliento de ánima"] = {
319910,
319917,
},
["Visión de pecados"] = {
319911,
},
["Horror excretor"] = {
319916,
},
["Abominación exhaladora"] = {
319920,
319921,
320075,
320391,
320392,
320393,
320406,
321959,
},
["Teletransportación espejo: Santuario de los Dementes"] = {
319932,
},
["Transformación de cristal de ánima maculado"] = {
319933,
},
["[DNT] Teleport: Dredhaven"] = {
319934,
},
["Proyección de ánima"] = {
319937,
323728,
},
["Hacer el papel de Gul'dan"] = {
319945,
},
["Test Jump Up"] = {
319946,
},
["Grashaal Ride [DNT]"] = {
319948,
},
["Teleport to Balcony [DNT]"] = {
319950,
},
["Tormenta de shurikens mejorada"] = {
319951,
},
["Void Control <NYI>"] = {
319953,
},
["Lanzamiento inverso de Montar vehículo, asiento 2"] = {
319954,
},
["Lanzamiento inverso de silla de montar 2"] = {
319955,
320318,
364983,
},
["Colapso de carne"] = {
319956,
},
["[DNT] Diffuse Flower"] = {
319961,
},
["Mirror Teleport: The Shrouded Asylum - 1b"] = {
319963,
},
["Entrar en la gesta"] = {
319964,
341823,
434492,
},
["Destrucción pétrea"] = {
319965,
},
["Frenesí desbocado"] = {
319966,
363027,
363028,
},
["[DNT] Collect Rune of Adroit Ingenuity"] = {
319967,
},
["Controlador de tesoro"] = {
319968,
},
["[DNT] Ping Plague Deviser to Say Goodbye (First Location)"] = {
319971,
},
["Flor desvaneciente"] = {
319972,
},
["Creado para la guerra"] = {
319973,
332841,
332842,
},
["Penumbra persistente"] = {
319978,
321012,
},
["Movimiento conjunto"] = {
319982,
333104,
},
["Buenos modales del páramo"] = {
319983,
333218,
333221,
333251,
},
["Vísceras de almas"] = {
319984,
},
["Anulación por distancia"] = {
319985,
},
["Mordedura fétida"] = {
319994,
323885,
},
["Ánima crepitante"] = {
319995,
320006,
},
["Drum Cosmetic"] = {
319999,
},
["Rajadura siniestra"] = {
320002,
},
["Pacto sacrificial"] = {
320004,
320005,
327574,
327611,
327965,
},
["Embate pútrido"] = {
320018,
},
["Skeletal Archer Cosmetics"] = {
320024,
},
["[DNT] Cosmetic Boss Channel"] = {
320025,
},
["Reanimado"] = {
320026,
},
["Death's Door (DNT)"] = {
320027,
338598,
},
["Exit Torghast (DNT)"] = {
320030,
},
["Treasure Key Placeholder"] = {
320031,
320032,
},
["Llama del conocimiento"] = {
320033,
},
["Contragolpe agonizante"] = {
320035,
},
["Barrera nigromántica"] = {
320036,
},
["Carroña apestada"] = {
320040,
},
["Ilusión resplandeciente"] = {
320041,
320071,
320077,
320078,
320098,
320134,
320773,
320776,
},
["[DNT] Anima Barrier"] = {
320042,
},
["[DNT] Barrier Periodic"] = {
320044,
},
["Incorporación de ánima"] = {
320046,
},
["[DNT] Anima Missile"] = {
320047,
357133,
357134,
},
["Poder de la guerrera nocturna"] = {
320049,
349949,
355270,
355442,
},
["Monitor"] = {
320054,
398048,
1218374,
1220409,
1237368,
1245208,
1249168,
},
["Filtración tóxica"] = {
320062,
320066,
320068,
329603,
},
["Sanación de la guerrera nocturna"] = {
320064,
349951,
355273,
},
["Return [DNT]"] = {
320073,
338859,
339077,
339078,
339082,
339083,
339084,
339085,
339086,
339087,
339088,
339089,
1241968,
},
["Oribos: Portal entre los pisos: Arriba: Norte"] = {
320074,
},
["Portal: Pisos de Oribos"] = {
320076,
},
["Observación mordaz"] = {
320081,
},
["Portal: Oribos Floors - Down"] = {
320082,
},
["Oribos: Portal entre los pisos: Abajo: Norte"] = {
320083,
},
["Shandris Joins (DNT)"] = {
320086,
},
["Tyrande Joins (DNT)"] = {
320087,
},
["[DNT] Paragon Shield Channel"] = {
320088,
},
["Teletransportación: Área A"] = {
320089,
},
["Vórtice metálico"] = {
320091,
320094,
320095,
324082,
},
["Gran cuerno del venado rúnico"] = {
320092,
320096,
},
["Sangre y gloria"] = {
320102,
320112,
320114,
320287,
},
["Guía de almas"] = {
320108,
320118,
},
["Recoger llave"] = {
320109,
355288,
355290,
355293,
},
["Forma de neblina"] = {
320116,
324599,
329413,
},
["Mover jugadores a la arena"] = {
320117,
320315,
320316,
320330,
},
["Inyectado con baba"] = {
320121,
320128,
320129,
332581,
},
["Magia por doquier"] = {
320122,
},
["Invocar aliados neblinosos"] = {
320123,
320131,
},
["[DNT] Spell Visual - Necro Casting"] = {
320124,
},
["[DNT] Has Spear"] = {
320126,
},
["Eructo de limo"] = {
320135,
333921,
458610,
},
["¡Fatalidad diabólicaaaaaaaa!"] = {
320141,
320142,
},
["Atrapar lanza"] = {
320146,
},
["Talismán de feeris"] = {
320148,
},
["PvP Mechanic Dueling Ring Area Trigger"] = {
320149,
},
["[DNT] Flavor Area Trigger"] = {
320151,
},
["In the Dueling Pit"] = {
320153,
},
["Portal: Oribos"] = {
320160,
344597,
344598,
359102,
359473,
},
["Glorificado"] = {
320165,
},
["Portal: Sagrario de Ardenweald"] = {
320166,
},
["Arrojar sierra circular"] = {
320168,
326523,
326536,
},
["Summon Garrick - Combat Training (DNT)"] = {
320175,
},
["Ojo del Carcelero: Invocar sabueso sombrío maléfico"] = {
320176,
},
["Ojo del Carcelero: Invocar centinela jurafauces"] = {
320181,
},
["Descenso resplandeciente"] = {
320185,
320188,
320234,
},
["Ojo del Carcelero: Invocar acechador jurafauces"] = {
320189,
},
["Ojo del Carcelero: Invocar tejealmas jurafauces"] = {
320190,
},
["Ojo del Carcelero: Invocar guardia jurafauces"] = {
320191,
},
["Ojo del Carcelero: Invocar inquisidor jurafauces"] = {
320192,
},
["Ojo del Carcelero: Invocar aprisionador jurafauces"] = {
320193,
},
["[DNT] Cosmetic Kyrian Melee Periodic"] = {
320194,
},
["Ojo del Carcelero: Invocar guardanegro jurafauces"] = {
320195,
},
["[DNT] Cosmetic Kyrian Melee Faked Attack"] = {
320198,
},
["[DNT] Cosmetic Kyrian Melee Faked Combo"] = {
320199,
},
["Aguja de coser"] = {
320200,
334487,
},
["Ojo del Carcelero: Invocar a mortífero Ankoros"] = {
320201,
},
["Ojo del Carcelero: Invocar a Grallox"] = {
320202,
},
["Ojo del Carcelero: Invocar a interceptor Blieforn"] = {
320203,
},
["Summon Garrick - (STM)"] = {
320211,
},
["Necrodescarga"] = {
320214,
339223,
342358,
1254433,
},
["Gormulino explosivo"] = {
320215,
},
["Checking Main Ability Used (DNT)"] = {
320220,
},
["Tutorial - Revisar recurso"] = {
320222,
},
["Tutorial - Player Has Enough Points (DNT)"] = {
320223,
},
["Caparazón agotado"] = {
320227,
1288859,
1288861,
},
["Disolución de vaina"] = {
320228,
320231,
},
["Ardid explosivo"] = {
320230,
320232,
},
["Aggro Ping [DNT]"] = {
320233,
},
["Manifestación de devorador"] = {
320236,
320237,
331258,
368559,
},
["Stacking Test 1"] = {
320238,
},
["[DNT] Kill Mor'Bitan -- AOE"] = {
320239,
},
["Stacking Test 2"] = {
320240,
},
["[DNT] Remove Phaestus"] = {
320242,
},
["Baba supurante"] = {
320243,
320255,
320256,
320263,
320282,
320283,
320290,
320312,
320778,
343918,
},
["El último golpe"] = {
320245,
347594,
},
["Combat Pt 2 Base Tutorial - Point System Start"] = {
320246,
},
["Combat Tutorial Pt 2 - Ability Reminder"] = {
320247,
},
["Combat Tutorial Pt 2 - Clear Tutorials"] = {
320250,
},
["Combat Tutorial Pt 2 - Point Usage Reminder"] = {
320251,
},
["Combat Tutorial Pt 2 - Tutorial Finished"] = {
320260,
},
["Purga de los perjuicios de mecánica de JcJ"] = {
320265,
},
["Comment Ping Vashj"] = {
320270,
},
["Displacement Trap DEBUG"] = {
320271,
320275,
},
["Transferencia espectral"] = {
320272,
320277,
320278,
333222,
345701,
},
["Paul's Test Spell"] = {
320273,
},
["Check Player Class, Change Trigger (DNT)"] = {
320274,
},
["Barra de energía de Sangre gloria"] = {
320276,
},
["Blood and Glory Energize (Cooldown)"] = {
320279,
},
["Transferencia en masa"] = {
320281,
},
["Tutorial - Check Combo Points"] = {
320284,
},
["Pisoteo de babosa"] = {
320285,
343673,
},
["Aplastar babosa"] = {
320286,
320777,
343674,
344002,
},
["Sostener farol de ánima"] = {
320288,
329000,
333398,
},
["Rogue - Eviscerate Proc (DNT)"] = {
320289,
},
["Uno con la muerte"] = {
320293,
320294,
342360,
},
["Engendrar runas"] = {
320295,
376722,
},
["Rencor persistente"] = {
320297,
356975,
},
["Huesos goteantes"] = {
320298,
320304,
320308,
320309,
},
["Descarga nigromántica"] = {
320300,
},
["Campo de sueños"] = {
320302,
370062,
},
["Lanza de Calíope"] = {
320311,
},
["Cólera devorada"] = {
320313,
},
["Moco revitalizante"] = {
320319,
},
["Polvo de la suerte"] = {
320322,
320401,
},
["Comment Ping Helpers"] = {
320323,
},
["Garrick Charge to Dest (DNT)"] = {
320324,
},
["Charge Check (DNT)"] = {
320325,
320595,
320597,
},
["Ola explosiva desplazada"] = {
320326,
320327,
320329,
320723,
320727,
320730,
324090,
},
["Marcar - Aproximación a Ardenweald"] = {
320339,
},
["Warrior - Charge Proc (DNT)"] = {
320340,
320344,
},
["Extracción en masa"] = {
320341,
},
["Despertar creación"] = {
320358,
334612,
348371,
},
["Interrumpir mejorado"] = {
320361,
},
["Icor embalsamante"] = {
320363,
320365,
320366,
327664,
334476,
},
["[DNT] Upstairs"] = {
320371,
355555,
},
["[DNT] Downstairs"] = {
320372,
355556,
},
["Improved Warding (NYI)"] = {
320383,
},
["Combat Tutorial Pt 2 - Rage (DNT)"] = {
320385,
},
["Gujas rebotadoras"] = {
320386,
},
["Guja perfectamente equilibrada"] = {
320387,
},
["Combat Tutorial Pt 2 - Rage Reminder"] = {
320388,
},
["[DNT] Stewards Riding Bron"] = {
320389,
320395,
320396,
320399,
},
["Slam Check (DNT)"] = {
320394,
},
["Cubierto con baba"] = {
320400,
},
["[DNT] Right Chains"] = {
320403,
},
["Ping Passenger 2"] = {
320404,
},
["[DNT] Left Chains"] = {
320410,
},
["[DNT] Chain Ping"] = {
320411,
320414,
},
["Miradas que matan"] = {
320415,
1268713,
},
["Camino ardiente"] = {
320416,
},
["Sigilo de la miseria mejorado"] = {
320418,
},
["Aceleración caótica"] = {
320421,
},
["Marcar - Susurro Vyn"] = {
320423,
},
["Limpiar escombros"] = {
320425,
320426,
437612,
},
["Rastro resplandeciente"] = {
320427,
},
["Ping - Bone Growth"] = {
320432,
},
["Usando catalizador"] = {
320433,
},
["Ping - Angier"] = {
320434,
},
["Ping - Xennir"] = {
320435,
},
["Ping - Wig'nit"] = {
320436,
},
["Rune Visual"] = {
320438,
320440,
320441,
320442,
376897,
376902,
376903,
376904,
},
["Ping - Guard Talk"] = {
320454,
320855,
},
["Hachar tendón"] = {
320463,
323793,
},
["Pozo sombrío"] = {
320464,
320571,
320573,
320574,
345931,
},
["_JKL - Spell Visual Scene Script Test"] = {
320469,
},
["Engendrar palancas"] = {
320471,
376655,
1283771,
},
["Palanca"] = {
320475,
320477,
324356,
324373,
418471,
418472,
418473,
1283775,
1283776,
},
["Demorado"] = {
320480,
409599,
410699,
},
["Garras corroídas"] = {
320512,
},
["Espinas puntiagudas"] = {
320517,
320518,
320519,
338959,
338960,
338963,
345754,
345755,
},
["Planeo"] = {
320521,
},
["Peste degenerativa"] = {
320529,
320542,
},
["[DNT] Hold Broom"] = {
320533,
},
["¡Enroque!"] = {
320559,
},
["AICast: Hollow Rock Disguise [DNT]"] = {
320565,
},
["Skip Engine of Nalak'sha Scenario [DNT]"] = {
320570,
},
["Skip Halls of Origination Scenario [DNT]"] = {
320572,
},
["[DNT] Summon Trigger"] = {
320575,
},
["Moco asolador"] = {
320576,
328762,
},
["Beneficios de mejor colega con Cefalopétreo"] = {
320577,
},
["Release Me (Drop Down)"] = {
320579,
339199,
},
["Create Light Snack [DNT]"] = {
320581,
},
["Charge Knockback (DNT)"] = {
320583,
320585,
320605,
320767,
},
["[DNT] Spell Visual - Necromancer Channeling"] = {
320584,
336780,
},
["Plumas de lerión"] = {
320588,
},
["Arrojar carne"] = {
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
["Enjambre de enemigos"] = {
320592,
427024,
},
["Arcada vomitiva"] = {
320596,
320697,
320699,
320700,
441097,
441116,
441126,
441130,
},
["Hacer el papel de Kil'jaeden"] = {
320599,
},
["Bramido enfurecedor"] = {
320602,
},
["Hacer el papel de Argus, el Asolador"] = {
320603,
},
["Combat Pt 2 DOT Tutorial (DNT)"] = {
320604,
},
["Aggro Radius Check (DNT)"] = {
320606,
320649,
320705,
320741,
320766,
328550,
},
["Proper Attack Check (DNT)"] = {
320607,
},
["Ranged - Root (DNT)"] = {
320608,
},
["Check Corruption DoT (DNT)"] = {
320609,
},
["Vuelta azotadora"] = {
320611,
320617,
},
["Decrepitud"] = {
320613,
320615,
},
["Engullir sangre"] = {
320614,
320630,
},
["Sifón de baba"] = {
320616,
320618,
320619,
320620,
320627,
341080,
},
["Combat Pt 2 DoT Tutorial"] = {
320622,
320625,
320626,
320629,
},
["[DNT] Messana Ping 2"] = {
320623,
},
["[DNT] Messana Ping 3"] = {
320624,
},
["Erupción de carroña"] = {
320631,
},
["Necroláser"] = {
320632,
},
["Sifón de baba: Engendrar nódulos"] = {
320633,
},
["Invocar plaga fragmentada"] = {
320634,
},
["Vínculos vengativos"] = {
320635,
},
["Gas fétido"] = {
320637,
320646,
328146,
},
["Catarata cinérea"] = {
320638,
320648,
320650,
},
["¡Desconcertar!"] = {
320640,
},
["¡Revela!"] = {
320641,
441796,
441932,
448309,
},
["Combo brutal"] = {
320644,
},
["Check Shadow Word: Pain DoT (DNT)"] = {
320652,
},
["Invocar a Reldorn"] = {
320653,
},
["Siempre en movimiento"] = {
320658,
321467,
},
["Herramientas de Niya: Torno"] = {
320659,
},
["Herramientas de Niya: Veneno"] = {
320660,
},
["Herramientas de Niya: Hierbas"] = {
320662,
},
["Agitar con vigor"] = {
320669,
},
["Cosecha en cadena"] = {
320674,
320748,
320749,
320751,
320752,
320762,
337054,
368583,
376034,
376036,
376037,
376038,
376039,
376045,
376047,
376048,
376055,
},
["Decal Test - LIA - DO NOT USE"] = {
320675,
},
["Convicción de Xandria"] = {
320677,
320680,
},
["Ping Reldorn"] = {
320681,
320682,
320683,
321055,
321288,
},
["Portal Down Visual"] = {
320684,
},
["Cruce extenuante"] = {
320686,
},
["Patrulla célere"] = {
320687,
321527,
},
["Harvest Thoughts"] = {
320689,
320690,
},
["Bird Cave Personal Phase SHift"] = {
320691,
},
["Iniciar conversación y pelea"] = {
320694,
},
["Xav"] = {
320695,
},
["Garra ósea"] = {
320696,
},
["Teletransportador de biblioteca"] = {
320698,
325099,
},
["Recurso de ánima"] = {
320704,
320712,
},
["Estandarte de guerra sañoso"] = {
320707,
320709,
320716,
332736,
347629,
347630,
},
["Set Clear Skies DEBUG (DNT)"] = {
320713,
},
["Set Medium Fog DEBUG (DNT)"] = {
320714,
},
["Shaman - Melee Checker (DNT)"] = {
320719,
},
["Muerte por chispas"] = {
320721,
},
["[DNT] Void Chest Effect"] = {
320725,
},
["Exhumación colosal"] = {
320726,
},
["Saludo en movimiento"] = {
320731,
320808,
321180,
},
["Cancel Greeters on the Move"] = {
320733,
320809,
321181,
321182,
},
["Knockback (DNT)"] = {
320735,
},
["Ping Greeters"] = {
320736,
320738,
345185,
},
["Suelo sagrado"] = {
320737,
345059,
345062,
433390,
433391,
433408,
434713,
434714,
434715,
435191,
435192,
435197,
435198,
435200,
435201,
},
["Play RTC: Big Bad Drust Arrives"] = {
320742,
320743,
},
["Ping Garrick Check Finish (DNT)"] = {
320757,
},
["Marea de maná"] = {
320763,
1217525,
},
["Quest Interact Visual"] = {
320764,
},
["Check Moonfire DoT (DNT)"] = {
320769,
},
["Furia incontenible"] = {
320770,
343006,
368734,
},
["Fragmento gélido"] = {
320771,
},
["[DNT] Ritual Tower Personal Phase"] = {
320781,
},
["Invocar cristal de poder"] = {
320787,
326899,
},
["Constricción helada"] = {
320788,
320790,
323730,
357298,
397385,
},
["Ardilla bomba mecánica"] = {
320793,
320825,
320830,
},
["Llevar barril de Maldraxxus 9.0"] = {
320796,
},
["Escort Spawn Safety"] = {
320797,
},
["Llevar escombros."] = {
320799,
},
["Morabordes"] = {
320800,
320820,
},
["Zarpazo hambriento"] = {
320803,
},
["Bomba ardilla experimental"] = {
320804,
320811,
320823,
},
["Golpe creciente"] = {
320805,
},
["Invocar escombros"] = {
320807,
},
["Rastreador de misiones Gallath"] = {
320810,
},
["[DNT] Broker Channel on Cage"] = {
320812,
},
["Resguardo de fuego"] = {
320813,
},
["Burning Cataclysm"] = {
320817,
},
["Último trato"] = {
320822,
},
["Mano del Vacío"] = {
320824,
320826,
},
["Rastreador de misiones Renavyth"] = {
320828,
},
["Check Pet (DNT)"] = {
320833,
},
["Ánima potenciadora"] = {
320838,
},
["Equip Saw + Mace"] = {
320841,
},
["Tromba de Gallina Cohete Aérea"] = {
320844,
321011,
321061,
},
["Rastreador de misiones Phantoriax"] = {
320845,
},
["Aprender Puerta de sombras"] = {
320846,
},
["Rastreador de misiones Indri"] = {
320850,
},
["Aprender Domesticar bestia"] = {
320852,
},
["Golpe dirigido"] = {
320854,
},
["Pila de cadáveres"] = {
320857,
321108,
334119,
334182,
335007,
335008,
1287896,
},
["Aprender habilidades de Cazador"] = {
320858,
},
["Embate profano"] = {
320859,
},
["Don't See Kee-La (DNT)"] = {
320867,
},
["Diccionario horripilante"] = {
320868,
320964,
},
["Desechos teñidos de luz"] = {
320869,
},
["Enfoque de eco de relámpago"] = {
320870,
321008,
},
["Celo del vándalo"] = {
320871,
321152,
},
["Acumulación de relámpago"] = {
320872,
321153,
},
["Farol abrasador"] = {
320873,
},
["Bendición del sacerdote caído"] = {
320874,
350068,
},
["Abstención de consumo"] = {
320875,
},
["Corriente de fuego sagrado"] = {
320876,
},
["Marca de protección justa"] = {
320877,
321168,
},
["Piedra infernal sagrada"] = {
320878,
321171,
},
["Comeideas"] = {
320879,
},
["Ciclo doloroso"] = {
320880,
},
["Regodearita"] = {
320881,
321179,
},
["Hurgamentes al rojo vivo"] = {
320882,
},
["Bolsa para cadáveres de ratas"] = {
320883,
},
["Impulsor"] = {
320884,
},
["Impulsor modificado"] = {
320885,
},
["Varakármica"] = {
320886,
321197,
},
["Salmo doloroso"] = {
320887,
336165,
336167,
351631,
391316,
391318,
391320,
},
["Explotamentes"] = {
320888,
},
["Diario de pensamientos necróticos"] = {
320889,
},
["Hurto psíquico"] = {
320890,
},
["Mandamiento de contagio"] = {
320891,
},
["Hilos del marionetista"] = {
320892,
},
["Incensario de crueldad"] = {
320893,
},
["Sujeción de ánima"] = {
320894,
},
["Fajín de arpillera grueso"] = {
320895,
},
["Sudario encantado"] = {
320896,
},
["Manta cálida"] = {
320897,
321286,
},
["Pergamino del buscador"] = {
320898,
321629,
},
["Grasa para varita"] = {
320899,
},
["Lentes del Pandemonio"] = {
320900,
},
["Sombrero de hechicero"] = {
320901,
321634,
},
["Grabado del bombardero"] = {
320902,
},
["Invitación al caos"] = {
320903,
321661,
321665,
321667,
},
["Escamaná"] = {
320904,
},
["Prisma de zafiro"] = {
320905,
},
["Pergamino de explosionabilidad"] = {
320906,
321594,
},
["Espejo de mano impoluto"] = {
320907,
},
["Alma gélida de hechicero"] = {
320908,
},
["Enseñanzas tétricas"] = {
320909,
},
["Escudo de constelaciones"] = {
320910,
321417,
},
["Medallón resuelto"] = {
320911,
},
["Ampolla de tundra"] = {
320912,
},
["Calcetines siemprecálidos"] = {
320913,
},
["Reloj de arena de cronomántico"] = {
320914,
},
["Carámbano macabro"] = {
320915,
333393,
348007,
},
["Resguardo de trinidad"] = {
320916,
333373,
},
["Teseracto embotellado"] = {
320917,
},
["Ecos de Elisande"] = {
320919,
},
["Paradoja del rompetiempo"] = {
320920,
356346,
},
["Envolturas de paño rúnico"] = {
320921,
},
["Garabatos del hechicero demente"] = {
320922,
},
["Detector de pulso arcánico"] = {
320923,
},
["Hilo del tejedor espacial"] = {
320924,
},
["Hoja dimensional"] = {
320925,
321706,
330766,
},
["Arte del mago en traslación"] = {
320926,
},
["Diamante impuro"] = {
320927,
},
["Efigie caótica"] = {
320928,
322214,
},
["Piedra de la muerte"] = {
320929,
},
["Sello de Negro Rumor"] = {
320930,
},
["Aspecto de glotón"] = {
320931,
},
["Marca del poder prestado"] = {
320932,
342824,
},
["Salpicascudo"] = {
320933,
},
["Insignia de rey"] = {
320934,
},
["Corazón de Endereth"] = {
320935,
322326,
322335,
},
["Plato de almas"] = {
320936,
322247,
322249,
},
["Antorcha de detonación"] = {
320937,
},
["Pinchos infernales"] = {
320938,
},
["Vial de disolución"] = {
320939,
322136,
},
["Ojo de Endereth"] = {
320940,
},
["Bolsa almavacío"] = {
320941,
322157,
},
["Cadenas asfixiantes"] = {
320942,
},
["Pacto de robustez"] = {
320943,
322360,
},
["Pacto de fuego infernal"] = {
320944,
},
["Pacto de intimidad infernal"] = {
320945,
322421,
},
["Beso de temeridad"] = {
320946,
},
["Cenizas malditas"] = {
320947,
},
["Cadena sedienta"] = {
320948,
},
["Susurros del Carcelero"] = {
320949,
},
["Alimaña de sacrificio"] = {
320950,
},
["Zarpa de Endereth"] = {
320951,
337038,
},
["Semblante de letalidad"] = {
320952,
350958,
},
["Hoja corta sombreada"] = {
320953,
},
["Resolución de Zovaal"] = {
320954,
},
["Arte del traspaso de sangre"] = {
320955,
322168,
},
["Lengua incorpórea"] = {
320956,
322454,
322455,
},
["Pacto del brujo"] = {
320957,
},
["Correa de cadenas"] = {
320968,
320969,
320970,
355583,
},
["[DNT] Ping Krexus to do RP"] = {
320971,
},
["Presencia esperanzadora"] = {
320972,
320979,
},
["[DNT] Relocation"] = {
320977,
},
["[DNT] Ping Vashj and Draka to Leave Necropolis"] = {
320978,
},
["Forjado en la conquista"] = {
320982,
321243,
321245,
321248,
341266,
341268,
347578,
354495,
354501,
354503,
354506,
354508,
354512,
354513,
354611,
354618,
354621,
354622,
354623,
354624,
354627,
372882,
372883,
372884,
372885,
372886,
372887,
372888,
},
["Vertex Color Orange"] = {
320983,
},
["Summon Kee-La (DNT)"] = {
320984,
321015,
321016,
},
["[DNT] Hand of Courage"] = {
320987,
},
["[DNT] Summon Hand of Courage"] = {
320988,
},
["Tajo raudo"] = {
320989,
321001,
323786,
},
["Fade to Black (DNT)"] = {
320990,
321004,
406497,
},
["Impulso resonante"] = {
320991,
320999,
},
["[DNT] Found All"] = {
320992,
},
["Meditating (DNT)"] = {
320996,
},
["Summon Master Hight (DNT)"] = {
320997,
},
["Reflejo exacto de bailarín de la niebla"] = {
320998,
331591,
},
["Baluarte profano"] = {
321000,
},
["Knowledge! (DNT)"] = {
321007,
},
["Nieblas santificadas"] = {
321019,
321020,
334673,
334676,
},
["Curar centurión"] = {
321024,
321025,
322142,
348192,
356522,
},
["Pinchos demoníacos"] = {
321028,
391159,
},
["Tinta serena"] = {
321029,
383788,
},
["[DNT] Reclaim Anima Ping"] = {
321031,
},
["Annihilate [DNT]"] = {
321032,
},
["Estallido asqueroso"] = {
321039,
321041,
},
["Enlace"] = {
321040,
},
["Recolectando corazón"] = {
321042,
},
["Corte vital"] = {
321043,
},
["Estandarte de guerra sanguinario"] = {
321045,
321050,
321053,
},
["Abandonar \"La última resistencia\""] = {
321058,
},
["Cancel Fighting waves"] = {
321059,
},
["Visual de Gancho colgante"] = {
321060,
},
["Pecado sin peso"] = {
321063,
321070,
},
["Hacer el papel de Azshara"] = {
321064,
},
["Estandarte de guerra leal"] = {
321065,
321066,
321071,
},
["AI Cast - Empowering"] = {
321074,
},
["Noctifeéricos"] = {
321077,
341779,
},
["Necroseñor"] = {
321078,
},
["Venthyr"] = {
321079,
341778,
},
["[DNT] Play Scene Placeholder"] = {
321082,
321083,
321084,
321093,
321097,
321098,
},
["Druid Ritual (DNT)"] = {
321089,
321091,
},
["Teletransportación espejo: Caída del Pecado - Nivel superior"] = {
321092,
},
["Teletransportación espejo: Caída del Pecado - Nivel inferior"] = {
321094,
},
["Arrojar papel"] = {
321095,
},
["Garfas perforadoras"] = {
321099,
},
["Extraer sangrevida"] = {
321105,
},
["Recibir primera habilidad"] = {
321109,
321110,
},
["Esencias cruzadas"] = {
321111,
321112,
321115,
},
["Conversation Area"] = {
321118,
},
["OLD DO NOT USE [DNT]"] = {
321121,
},
["¡Acto 7, empiecen!"] = {
321122,
322676,
},
["¡Que comience la final!"] = {
321125,
},
["Senthii clear out Ping [DNT]"] = {
321128,
},
["Matar a G'huun"] = {
321129,
},
["Lanzar órganos"] = {
321130,
321131,
},
["Ember Court - Scenario - Group Queue [DNT]"] = {
321137,
},
["Ember Court - Scenario - Teleport Out [DNT]"] = {
321138,
},
["Golpe obstructor"] = {
321141,
},
["Kill Credit - Wig'nit Location"] = {
321142,
},
["¡Acto 6, empiecen!"] = {
321143,
321145,
},
["G'huun Fight ongoing [DNT]"] = {
321144,
},
["DNT - TEST PvP UPGRADE SPELL"] = {
321146,
},
["Summon Meredy + Cole (DNT)"] = {
321147,
321148,
321149,
},
["Luminosidad abrasadora"] = {
321155,
321156,
},
["Kill Credit - Command Lattice"] = {
321157,
},
["Receive Ice Mote - (DNT)"] = {
321160,
},
["Grilla láser"] = {
321161,
323201,
},
["Arte de la sanación phantasmal"] = {
321162,
},
["Freezing Trap Override (DNT)"] = {
321163,
},
["Embate arrasador"] = {
321166,
},
["Habilitar taxi 01"] = {
321169,
},
["Freezing Trap Ping (DNT)"] = {
321170,
},
["Summon Ralia + Stalker (DNT)"] = {
321174,
321175,
321176,
},
["Cancel Summon Aura (DNT)"] = {
321187,
},
["Faucerrata muerta"] = {
321189,
362524,
362554,
362555,
},
["[DNT] Dummy Reverse Missile"] = {
321190,
},
["[DNT] Event Placeholder"] = {
321191,
},
["Enceguecido"] = {
321192,
},
["Mantener invocación: Reldorn"] = {
321193,
},
["Transporte de abominación"] = {
321194,
},
["Expulsión de baba"] = {
321195,
321209,
321210,
},
["Valor por proximidad"] = {
321198,
},
["Despojado"] = {
321199,
},
["Cancel G'huun Exclusion Aura [DNT]"] = {
321202,
},
["Update Happiness [DNT]"] = {
321205,
},
["[DNT] Curator Vehicle"] = {
321211,
322005,
},
["Ilusión de marcado"] = {
321212,
},
["[DNT] Name Override"] = {
321214,
},
["Despertar la oscuridad"] = {
321215,
321216,
321229,
321231,
},
["Contagio rápido"] = {
321217,
321224,
321228,
344566,
},
["Dissolve Aura"] = {
321219,
},
["[DNT] Summon Pelagos"] = {
321221,
321222,
326276,
326531,
326905,
355095,
355096,
362013,
362015,
363664,
},
["Llevando ánima de Tirna Vaal"] = {
321223,
},
["Moco coagulante"] = {
321230,
321246,
321447,
323130,
333743,
333747,
},
["Ganchos colgantes"] = {
321232,
321903,
},
["Separarse"] = {
321233,
},
["Carry Barrel, Orange Goo, With Kneeling"] = {
321236,
},
["Carry Barrel, Orange Goo, Pour"] = {
321237,
},
["[DNT] Summon Dredger"] = {
321239,
321252,
},
["Carry Barrel, Empty, With Kneeling End"] = {
321241,
},
["Fundido a blanco"] = {
321242,
470538,
1215146,
1227753,
1246614,
1279402,
1287304,
},
["Cosecha final"] = {
321247,
321253,
321258,
327241,
327242,
327243,
333635,
333768,
333770,
},
["Campo de ánima"] = {
321256,
321336,
323791,
323792,
324388,
324392,
328135,
333153,
345535,
345536,
345589,
348473,
},
["Hacer el papel de M.A.D.R.E."] = {
321261,
},
["Crecimiento hiriente"] = {
321263,
321300,
321301,
321302,
321303,
321304,
321305,
321306,
321307,
321308,
321515,
},
["Invocar aceite viscoso"] = {
321265,
},
["Disolución necrótica"] = {
321266,
344898,
1285693,
},
["Contagio coagulado"] = {
321268,
328175,
333737,
340271,
340273,
},
["Víctimas abrumadas por la plaga"] = {
321272,
},
["[DNT] Ping Flying Captive"] = {
321273,
},
["Infección rápida"] = {
321275,
321976,
331966,
331967,
340225,
340227,
340355,
340356,
340357,
340358,
},
["Bilis coagulada"] = {
321279,
321521,
},
["Expulsión coagulada"] = {
321280,
321282,
322369,
},
["Fuego rápido mejorado"] = {
321281,
},
["Embate coagulado"] = {
321285,
},
["Práctica de puntería"] = {
321287,
376456,
376457,
},
["Palabra de poder: mimo"] = {
321289,
},
["Bomba de fuego salvaje mejorada"] = {
321290,
},
["Muerte y locura"] = {
321291,
321973,
322098,
390628,
},
["Bómbola"] = {
321294,
321295,
321375,
330555,
},
["Esfera de luz"] = {
321296,
},
["Ojos de la bestia"] = {
321297,
},
["Chain Harvest"] = {
321310,
321311,
},
["Crecimiento anormal"] = {
321313,
},
["Negro"] = {
321314,
},
["Confirmación: Baronesa Vashj"] = {
321317,
321546,
},
["Inyección de baba"] = {
321318,
321319,
321320,
329110,
333531,
333532,
333534,
335641,
341108,
341109,
341110,
358234,
358235,
358236,
},
["Embate de pestilencia"] = {
321321,
},
["Discover: Honor 1 [DNT]"] = {
321322,
},
["[DNT] Play RTC"] = {
321323,
353985,
420674,
420688,
431832,
},
["Tallo de crecimiento anormal"] = {
321325,
},
["Select: Honor 1 [DNT]"] = {
321327,
},
["Unselect: Honor 1 [DNT]"] = {
321328,
},
["Anillo de escarcha"] = {
321329,
},
["Teletransporte a Caída del Pecado"] = {
321332,
338221,
},
["Update Spawns (Choices) [DNT]"] = {
321333,
},
["Úlcera de ensamblaje"] = {
321339,
423851,
},
["Scout-o-Matic Ping (DNT)"] = {
321340,
},
["Gor'groth Scene (DNT)"] = {
321342,
326626,
},
["Viento incisivo"] = {
321344,
},
["Poder del cosechador"] = {
321345,
321347,
321348,
},
["Confusión absorbente"] = {
321349,
321723,
321724,
},
["Disfraz imitador"] = {
321350,
321359,
361096,
361102,
361103,
361104,
361105,
361106,
361107,
361108,
361111,
361112,
361113,
361114,
361115,
361116,
361117,
365624,
365634,
365662,
},
["I am the Prince of Parties [DNT]"] = {
321351,
},
["Clear: Party Leader Aura [DNT]"] = {
321353,
},
["Make Me: Party Leader [DNT]"] = {
321354,
},
["Celda de ánima"] = {
321357,
348100,
354267,
355590,
355678,
355680,
355681,
356051,
356052,
356053,
357921,
359510,
359511,
359512,
},
["Enfocar magia"] = {
321358,
321363,
334180,
},
["Orbes de la muerte"] = {
321360,
},
["Orbe necrótico"] = {
321362,
321372,
321373,
321399,
},
["Tromba carmesí"] = {
321364,
321365,
321366,
},
["Recargar ánima"] = {
321367,
324046,
327280,
327416,
},
["Égida ligada al hielo"] = {
321368,
321370,
321754,
321755,
},
["¡Escape!"] = {
321371,
323420,
332128,
},
["Misión iniciada"] = {
321376,
},
["Círculo de oración"] = {
321377,
321379,
},
["Invocar gancho colgante"] = {
321400,
},
["Explosión glotona"] = {
321401,
},
["Atiborrarse"] = {
321402,
334653,
457359,
457388,
1217381,
1217383,
1220890,
1220891,
},
["Renacimiento profano"] = {
321403,
},
["Explosión virulenta"] = {
321406,
329200,
329855,
329952,
},
["[DNT] Conversation 01"] = {
321407,
321408,
},
["[DNT] Force Conversation"] = {
321409,
},
["Segadera"] = {
321410,
330485,
330490,
330492,
330493,
330497,
330518,
},
["[DNT]Abom Visual"] = {
321412,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Bastion Anima)"] = {
321414,
},
["Lanzamiento libre mejorado"] = {
321420,
},
["Player Choice Window: Guests of Honor [DNT]"] = {
321421,
},
["Send Invitation: Honor 1 [DNT]"] = {
321424,
},
["Ingeniería perfecta"] = {
321427,
},
["Intuición del hechicero demente"] = {
321433,
},
["Lanzamiento de Larvín"] = {
321434,
},
["More Wings: Area Trigger Dummy"] = {
321437,
},
["Nova de ánima"] = {
321438,
346251,
},
["[DNT] Collect Lucent Heart"] = {
321440,
},
["Resguardo carmesí"] = {
321441,
},
["Libro de planificación de fiestas de Temel"] = {
321443,
},
["Intelecto del hechicero demente"] = {
321445,
},
["9.0 Bastion - Steward Workshop - More Wings Dummy Aura"] = {
321449,
},
["Player Choice Window: Guests [DNT]"] = {
321451,
343884,
},
["Player Choice Window: Amenities [DNT]"] = {
321452,
},
["Player Choice Window: Decorations [DNT]"] = {
321454,
},
["Player Choice Window: Entertainment [DNT]"] = {
321455,
},
["Player Choice Window: Refreshments [DNT]"] = {
321456,
},
["Player Choice Window: Security [DNT]"] = {
321457,
},
["¡Algo salió mal!"] = {
321458,
330695,
},
["Ingeniería defectuosa"] = {
321459,
},
["Send Invitation: Honor 2 [DNT]"] = {
321462,
},
["Send Invitation: Honor 3 [DNT]"] = {
321463,
},
["Send Invitation: Honor 4 [DNT]"] = {
321464,
},
["Send Invitation: Honor 5 [DNT]"] = {
321465,
},
["Send Invitation: Honor 6 [DNT]"] = {
321466,
},
["Grilletes vinculantes"] = {
321468,
321469,
},
["Falla de mutador dimensional"] = {
321470,
},
["Juego de adivinanzas"] = {
321471,
336499,
},
["[DNT] Dummy Ping Kleia"] = {
321472,
},
["[TEMP] Teleport to Maldraxxus"] = {
321475,
334190,
},
["Pelagos está cerca"] = {
321477,
},
["Invocar a Pelagos"] = {
321478,
321782,
363242,
363243,
363678,
363679,
363680,
},
["Discover: Honor 2 [DNT]"] = {
321479,
},
["Discover: Honor 3 [DNT]"] = {
321480,
},
["Discover: Honor 4 [DNT]"] = {
321481,
},
["Discover: Honor 5 [DNT]"] = {
321482,
},
["Discover: Honor 6 [DNT]"] = {
321483,
},
["Confirmación: Lady Baya Lunar"] = {
321484,
321551,
},
["Confirmación: La condesa"] = {
321485,
321584,
},
["Confirmación: Mikanikos"] = {
321486,
321555,
},
["Confirmación: Honor 5"] = {
321487,
},
["Confirmación: Honor 6"] = {
321488,
},
["Select: Honor 2 [DNT]"] = {
321490,
},
["Select: Honor 3 [DNT]"] = {
321491,
},
["Select: Honor 4 [DNT]"] = {
321492,
},
["Select: Honor 5 [DNT]"] = {
321494,
},
["Select: Honor 6 [DNT]"] = {
321495,
},
["Unselect: Honor 2 [DNT]"] = {
321496,
},
["Unselect: Honor 3 [DNT]"] = {
321497,
},
["Unselect: Honor 4 [DNT]"] = {
321498,
},
["Unselect: Honor 5 [DNT]"] = {
321499,
},
["Unselect: Honor 6 [DNT]"] = {
321500,
},
["Mochila de Pelagos"] = {
321501,
},
["Phantasma"] = {
321504,
321506,
321517,
332153,
332155,
},
["Demora de gancho colgante"] = {
321509,
},
["Hierbas vigorizantes"] = {
321510,
},
["Pertrechos interreinos"] = {
321512,
},
["Bomba de larva"] = {
321514,
335865,
335866,
335867,
335869,
335877,
336417,
344005,
},
["Semillas azotallamas"] = {
321516,
322177,
322202,
},
["Invocación de oseína"] = {
321520,
333618,
337986,
},
["Contagio ardiente"] = {
321522,
322099,
322100,
},
["Grilletes espectrales"] = {
321525,
},
["Adepto de maná"] = {
321526,
},
["Derramamiento de sangre"] = {
321530,
321538,
1272099,
},
["Burning Escape (DNT)"] = {
321537,
322355,
},
["Discover: VIP 1 [DNT]"] = {
321545,
},
["Select: VIP 1 [DNT]"] = {
321548,
},
["Unselect: VIP 1 [DNT]"] = {
321549,
},
["Discover: VIP 2 [DNT]"] = {
321550,
},
["Select: VIP 2 [DNT]"] = {
321552,
},
["Unselect: VIP 2 [DNT]"] = {
321553,
},
["Discover: VIP 3 [DNT]"] = {
321554,
},
["Select: VIP 3 [DNT]"] = {
321556,
},
["Unselect: VIP 3 [DNT]"] = {
321557,
},
["Kou y Koa"] = {
321559,
},
["Slime Pool Cosmetic"] = {
321560,
333915,
},
["Recarga de energía roja"] = {
321561,
},
["Recarga de energía azul"] = {
321562,
},
["Brote supurante"] = {
321563,
333808,
334528,
},
["Invocar alafúrica"] = {
321566,
321567,
},
["Alafúrica"] = {
321568,
},
["Summon Ragewing, Reset"] = {
321569,
},
["Ataque de lanza de Heirmir"] = {
321571,
},
["Ping - Draka"] = {
321573,
},
["Visión del portal"] = {
321574,
},
["Esbirros imperecederos"] = {
321575,
},
["Aura imperecedera"] = {
321576,
328575,
328686,
},
["Gancho colgante"] = {
321577,
},
["Visión de tramposo"] = {
321578,
},
["Descarga de feeris"] = {
321579,
337406,
},
["Aguja de la tejedora de tiempo"] = {
321580,
330743,
330745,
},
["Esperar el juicio de la reina"] = {
321581,
},
["Esperando el juicio de la reina"] = {
321582,
321587,
},
["Discover: VIP 4 [DNT]"] = {
321583,
},
["Discover: VIP 5 [DNT]"] = {
321585,
},
["Confirmación: Alexandros Mograine"] = {
321586,
},
["Discover: VIP 6 [DNT]"] = {
321588,
},
["Confirmación: Capitana de los Cazadores Korayn"] = {
321589,
},
["Discover: VIP 7 [DNT]"] = {
321590,
},
["Confirmación: Polemarca Adrestes"] = {
321591,
},
["Discover: VIP 8 [DNT]"] = {
321592,
},
["Confirmación: Rendle y Garrotero"] = {
321593,
},
["Discover: VIP 9 [DNT]"] = {
321596,
},
["Confirmación: Chufa"] = {
321597,
},
["Discover: VIP 10 [DNT]"] = {
321598,
},
["Confirmación: Guardián de criptas Kassir"] = {
321599,
},
["Discover: VIP 11 [DNT]"] = {
321600,
},
["Confirmación: Droman Aliothe"] = {
321601,
},
["Discover: VIP 12 [DNT]"] = {
321602,
},
["Confirmación: Gran maestro Vole"] = {
321603,
},
["Discover: VIP 13 [DNT]"] = {
321604,
},
["Confirmación: Kleia y Pelagos"] = {
321605,
},
["Discover: VIP 14 [DNT]"] = {
321606,
},
["Confirmación: Maestro de plagas Marileth"] = {
321607,
},
["Discover: VIP 15 [DNT]"] = {
321608,
},
["Confirmación: Sika"] = {
321609,
},
["Discover: Decoration 1 [DNT]"] = {
321610,
},
["Contrato: Decoraciones tradicionales"] = {
321611,
},
["Discover: Decoration 2 [DNT]"] = {
321612,
},
["Contrato: Espejos misteriosos"] = {
321613,
},
["Discover: Decoration 3 [DNT]"] = {
321614,
},
["Contrato: Recordatorios mortales"] = {
321615,
},
["Discover: Decoration 4 [DNT]"] = {
321616,
},
["Contrato: Decoración 4"] = {
321617,
},
["Discover: Entertainment 1 [DNT]"] = {
321618,
},
["Contrato: Rituales expiatorios"] = {
321619,
},
["Discover: Entertainment 2 [DNT]"] = {
321620,
},
["Contrato: Maravillas de la naturaleza"] = {
321621,
},
["Discover: Entertainment 3 [DNT]"] = {
321622,
},
["[DNT] First Letter"] = {
321623,
},
["[DNT] Second Letter"] = {
321624,
},
["[DNT] Third Letter"] = {
321625,
},
["[DNT] Fourth Letter"] = {
321626,
},
["Trampa de agujero negro"] = {
321636,
},
["Contrato: Banda del Cáliz Perdido"] = {
321637,
},
["Discover: Entertainment 4 [DNT]"] = {
321638,
},
["Contrato: Entretenimiento 4"] = {
321639,
},
["Discover: Refreshment 1 [DNT]"] = {
321640,
},
["Contrato: Fiesta del té de Tubín"] = {
321641,
},
["Discover: Refreshment 2 [DNT]"] = {
321642,
},
["Contrato: Postres divinos"] = {
321643,
},
["Discover: Refreshment 3 [DNT]"] = {
321644,
},
["Contrato: ¡Sorpresa de champiñones!"] = {
321645,
},
["Discover: Refreshment 4 [DNT]"] = {
321646,
},
["Contrato: Refrigerio 4"] = {
321647,
},
["Discover: Security 1 [DNT]"] = {
321648,
},
["Contrato: Voluntarios venthyrianos"] = {
321649,
},
["Discover: Security 2 [DNT]"] = {
321650,
},
["Contrato: Reservas de los petronato"] = {
321651,
},
["Púas óseas"] = {
321652,
321757,
331237,
331240,
331242,
331243,
341815,
341816,
1292614,
1305702,
1305706,
1305766,
1305770,
},
["Flecha blanca"] = {
321653,
},
["Discover: Security 3 [DNT]"] = {
321655,
},
["Contrato: Ejército maldraxxi"] = {
321656,
},
["Discover: Security 4 [DNT]"] = {
321657,
},
["Contrato: Seguridad 4"] = {
321658,
},
["Raíces con pinchos"] = {
321659,
321660,
321931,
333526,
},
["Scenario Start [DNT]"] = {
321663,
},
["Ráfaga castigadora"] = {
321669,
},
["Definir pacto: Maldraxxus"] = {
321679,
335949,
},
["Escoger charco"] = {
321680,
},
["Pacto de Maldraxxus"] = {
321681,
},
["Forjacarne"] = {
321687,
324631,
324867,
331180,
346969,
350228,
350229,
},
["Ritual Scene - Main Beam (DNT)"] = {
321690,
},
["Ritual Scene - Harpy Beam (DNT)"] = {
321691,
},
["Ritual Scene - Hrun Beam (DNT)"] = {
321692,
},
["Ritual Scene - Ogre Citadel (DNT)"] = {
321693,
},
["[DNT] Anima Channel"] = {
321694,
},
["Lanzamiento de baba"] = {
321698,
321784,
329178,
},
["Fuerza de muchos"] = {
321700,
345749,
},
["Venas heladas mejoradas"] = {
321702,
},
["Escupitajo purificador"] = {
321703,
321705,
339389,
339390,
},
["Barrera flameante mejorada"] = {
321708,
},
["Left Hand Is Full [DNT]"] = {
321716,
},
["[DNT] Spawn Manifestation"] = {
321718,
},
["[DNT] Summon Manifestaton Small"] = {
321721,
},
["[DNT] Summon Steward"] = {
321722,
328688,
328689,
328690,
328691,
328692,
328693,
335943,
},
["Amenaza creciente"] = {
321725,
},
["[DNT] Ping Steward: Enter Combat"] = {
321726,
321731,
},
["[DNT] Leave Combat"] = {
321727,
321728,
321732,
1242120,
1242121,
},
["Abalanzarse mortal"] = {
321729,
321734,
321744,
},
["[DNT] Summon Pride Boss"] = {
321735,
321736,
},
["Right Hand Is Full [DNT]"] = {
321737,
},
["[DNT] Summon Manifestation"] = {
321741,
},
["Barrera prismática mejorada"] = {
321745,
},
["Reverberar ánima"] = {
321746,
321801,
},
["Play RTC: Maw Ambush"] = {
321750,
321751,
},
["Succionada"] = {
321753,
},
["Persecución del portador"] = {
321759,
329779,
},
["[DNT] Warm Up Lich Assault Scenario"] = {
321760,
},
["Cancel Hunted"] = {
321761,
},
["Invocar a Kleia"] = {
321762,
353770,
353772,
363229,
363230,
},
["Armadura de corteza"] = {
321764,
},
["Alzar la hojarruna"] = {
321765,
321767,
321800,
335925,
},
["Reverse Cast Ride Hanging Hook - Vehicle Seat 1"] = {
321766,
},
["Holding Chalice[DNT]"] = {
321773,
},
["Ánima arremolinada"] = {
321776,
321777,
},
["Desaparición de neblina"] = {
321779,
},
["Animar la muerte"] = {
321780,
},
["Sombras vivientes"] = {
321785,
321789,
},
["Ping Huln"] = {
321788,
},
["Catástrofe inminente"] = {
321792,
322167,
322170,
337055,
},
["Kill Credit - Stand"] = {
321794,
},
["Reverse Cast: Shadow Infusion [DNT]"] = {
321795,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Bastion Anima, WASit01/Stun)"] = {
321796,
},
["[DNT] Spawn: Endlurker"] = {
321797,
},
["Marca de nigromante"] = {
321802,
},
["Ping - Sword Raisers"] = {
321803,
},
["Levantar espada"] = {
321804,
},
["Llevar barril (Nigromante)"] = {
321805,
},
["Tormenta necrótica (Cosmético 01)"] = {
321806,
},
["Ajustar estado del mundo: Limpieza (JDA)"] = {
321808,
},
["Ajustar estado del mundo: Peligro (JDA)"] = {
321809,
},
["Ajustar estado del mundo: Decadencia (JDA)"] = {
321810,
},
["Ajustar estado del mundo: Emoción (JDA)"] = {
321811,
},
["Ajustar estado del mundo: Formalidad (JDA)"] = {
321812,
},
["[DNT] Ping - Walk In"] = {
321817,
},
["Tripas repulsivas"] = {
321821,
335164,
},
["Tripas volátiles"] = {
321822,
},
["Investigación de piedra de las fauces"] = {
321825,
321835,
},
["Estaca de ánima"] = {
321827,
326980,
},
["Pastelito"] = {
321828,
321830,
},
["Limpiando"] = {
321829,
328014,
336662,
337923,
357147,
404056,
419747,
},
["Ups"] = {
321837,
},
["Update Spawns (Upgrade) [DNT]"] = {
321838,
},
["Enseñar vuelo"] = {
321839,
},
["Ping Self: Start Work (+Attribute) [DNT]"] = {
321840,
},
["Ping Self: Stop Work [DNT]"] = {
321841,
},
["Lanza de entrenamiento"] = {
321842,
},
["[DNT] Training Sequence"] = {
321848,
},
["[DNT] Expecting Strike"] = {
321849,
},
["[DNT] Block Cover"] = {
321850,
},
["[DNT] Attack Cover"] = {
321851,
},
["[DNT] Expecting Sweep"] = {
321852,
},
["[DNT] Parry Cover"] = {
321853,
355860,
},
["[DNT] Kill Credit: Hit"] = {
321854,
355848,
},
["[DNT] Cancel Auras"] = {
321855,
355345,
361970,
365429,
390385,
414175,
427227,
428437,
428925,
429155,
430650,
443420,
457933,
1217799,
1220420,
1265753,
1288892,
1318397,
1318448,
1318453,
1318565,
1318578,
1326880,
},
["[DNT] Kill Credit: Streak"] = {
321858,
355844,
},
["[DNT] Small Empowered Area"] = {
321860,
355674,
},
["Client Scene Fae Audience [DNT]"] = {
321867,
},
["Invocar a Mikanikos"] = {
321870,
},
["Marca congeladora"] = {
321873,
321886,
326180,
326183,
326194,
341709,
},
["[DNT] Abandon \"Through Glass\" Cleanup"] = {
321876,
},
["[DNT] Ornate Chair"] = {
321880,
321882,
},
["Dar un capón"] = {
321881,
},
["Dragon's Flight - Feather Fall (DNT)"] = {
321883,
},
["Exilio oscuro"] = {
321887,
321889,
321892,
321894,
321895,
321898,
323198,
323199,
327531,
432525,
},
["Invocar ala añublo"] = {
321888,
},
["Fijación de Marca congeladora"] = {
321891,
326223,
},
["QA Debug - SpellGetStartCooldownCategory success debugger"] = {
321896,
},
["Update All Spawns [DNT]"] = {
321897,
},
["Poción de esencia oscurecedora"] = {
321899,
},
["Plataforma superior"] = {
321900,
},
["Plataforma baja"] = {
321901,
},
["Demora de gancho colgante de abominación"] = {
321902,
},
["Necrotic Storm (Cosmetic 02)"] = {
321904,
},
["Caparazón ardiente"] = {
321905,
321909,
},
["Asiento del Primus"] = {
321906,
},
["Evaporación de ánima"] = {
321907,
},
["Campo necrótico"] = {
321912,
330104,
},
["[DNT] Conditional Quest Glow"] = {
321918,
1218329,
1219524,
},
["Play Socialize Anims [DNT]"] = {
321919,
},
["Play Flatter Anims [DNT]"] = {
321921,
},
["Poder de clase"] = {
321924,
},
["Give Credit for My Work [DNT]"] = {
321932,
},
["Retirar enemigo embelesado"] = {
321934,
},
["Mugre fulminante"] = {
321935,
322410,
337002,
},
["Artillería empírea"] = {
321936,
323313,
323319,
323372,
323375,
324427,
324444,
345539,
345540,
345542,
345543,
},
["Fuego espectral"] = {
321937,
},
["Pasajero fugaz"] = {
321939,
},
["Estatua de petronato mujer"] = {
321940,
340483,
},
["Ardid explosivo localizado"] = {
321948,
342961,
342962,
},
["Caricia de la Luz"] = {
321950,
322103,
},
["Bat Wings"] = {
321957,
},
["Despertar divino"] = {
321958,
},
["Duel Me [DNT]"] = {
321960,
},
["Cargar balista"] = {
321962,
},
["Duel Me (Target) [DNT]"] = {
321963,
},
["Espíritu destruido"] = {
321966,
1272143,
},
["Polen desconcertante"] = {
321968,
323137,
343128,
357499,
358219,
},
["Duel Attacks [DNT]"] = {
321969,
},
["Municiones balísticas"] = {
321970,
},
["Holding Fae Chalice [DNT]"] = {
321972,
},
["Pegote viral"] = {
321975,
321999,
},
["Canalizar ánima"] = {
321980,
342262,
},
["[DNT] Back Up - Start Assault Scenario"] = {
321982,
},
["[DNT] Mograine: Barrier"] = {
321984,
},
["Humo cegador"] = {
321985,
321986,
321987,
},
["Llevar envase lleno de cristales, arrodillado"] = {
321988,
},
["Clean Up (DNT)"] = {
321989,
343753,
},
["Llevar vela"] = {
321990,
333472,
344880,
},
["[DNT] Channel Anima (Shield)"] = {
321991,
},
["Presencia hipotérmica"] = {
321995,
},
["Magic Show [DNT]"] = {
321996,
},
["Magic Show: Visuals [DNT]"] = {
321998,
},
["Sombras resucitadas"] = {
322000,
322002,
322004,
322014,
322063,
329080,
},
["Disfraz: Faucerrata"] = {
322006,
},
["[DNT] Crystal Amplify Tracking Aura"] = {
322007,
},
["[DNT] Remove a Stack of Crystal Amplifier Tracking Aura"] = {
322008,
},
["[DNT] Crystal Amplifier Ping"] = {
322009,
},
["[DNT] Generic - Flying Kyrian Channel Omni With Area"] = {
322011,
},
["[DNT] Kill Summoners"] = {
322012,
},
["Frenesí fugaz"] = {
322013,
},
["Exorcismos potenciados"] = {
322015,
},
["[DNT] Kel'Thuzad Summon Bone Guard"] = {
322016,
},
["[DNT] Bat Vehicle"] = {
322017,
},
["Cancel Storm (DNT)"] = {
322018,
},
["Blue Slime Pool Cosmetic Visual"] = {
322019,
},
["Red Slime Pool Cosmetic Visual"] = {
322020,
},
["Té de Tubín"] = {
322021,
},
["Decreto del adalid"] = {
322023,
322054,
},
["Diente de sabueso sombrío"] = {
322024,
},
["Borde del odio"] = {
322025,
},
["Baluarte con filo"] = {
322026,
},
["Estandarte de guerra de Zovaal"] = {
322027,
},
["Hoja propulsora"] = {
322028,
},
["Fan de las tizonas"] = {
322029,
},
["Corazón de huracán"] = {
322030,
329122,
},
["Suelas salpicadas"] = {
322031,
322081,
},
["Inercia humeante"] = {
322032,
329316,
},
["Saltamontes desecado"] = {
322033,
},
["Piedra de la Ciudadela Imperturbable"] = {
322034,
},
["Orden de la codicia"] = {
322035,
329165,
},
["Piedra de afilar ensangrentada"] = {
322036,
},
["Victor's Braggadocio"] = {
322037,
},
["Carpaccio suculento"] = {
322038,
},
["Cuchillo rayado"] = {
322039,
322084,
},
["Cáliz de caminante lejano"] = {
322040,
},
["Trenza de corredor"] = {
322041,
},
["Visor impulso del viento"] = {
322042,
},
["Sortijas de garganta resonantes"] = {
322043,
322091,
},
["Cuerno de guerra del gigante"] = {
322044,
},
["Mirada atemorizante"] = {
322045,
},
["Iramota"] = {
322046,
},
["Nudillos de latón del camorrista"] = {
322047,
},
["Sello de furia sin fin"] = {
322048,
},
["Amuleto de furia"] = {
322049,
},
["Marca de masoquismo"] = {
322050,
},
["Determinación del señor de la guerra"] = {
322051,
},
["Intimidador del Señor de las Espadas"] = {
322052,
},
["Rebanador de tendones"] = {
322053,
},
["Tetera de Tubín"] = {
322057,
},
["Ofrecer té"] = {
322061,
322733,
336677,
336680,
336688,
},
["Living Shadows (Permanent) [DNT]"] = {
322066,
},
["No Free Hands [DNT]"] = {
322067,
},
["Placeholder Scene"] = {
322068,
333164,
377239,
},
["Restaurar"] = {
322074,
322076,
322078,
325143,
399324,
403301,
403302,
409326,
409331,
409346,
409348,
1217907,
},
["[DNT] Countess to Crypt Teleport"] = {
322083,
},
["Restablecer auras"] = {
322085,
},
["Color de la barra de poder"] = {
322086,
383684,
406308,
442460,
442461,
442462,
442463,
},
["Escalofrío del más allá"] = {
322087,
322088,
},
["[DNT] Pelagos Vehicle"] = {
322089,
329048,
345562,
},
["[DNT] Grubby Vehicle"] = {
322090,
},
["Invocar a Thales"] = {
322094,
},
["Asistiendo a Thales"] = {
322095,
},
["Interpretando a N'Zoth"] = {
322096,
},
["Toque de la muerte mejorado"] = {
322113,
},
["Promesa de la Luz"] = {
322115,
},
["Invocar a Yu'lon, la Dragona de jade"] = {
322118,
331644,
},
["Camino"] = {
322121,
322122,
},
["Sosteniendo red de alma"] = {
322123,
},
["Entregar misiva"] = {
322124,
},
["Misiva robada"] = {
322125,
},
["[DNT] Flight Test"] = {
322126,
},
["Manipular ánima"] = {
322130,
322132,
},
["Enloquecido por el ánima"] = {
322135,
},
["Pinzas aplastantes"] = {
322139,
},
["Enfrentamiento problemático"] = {
322141,
},
["Hoja de ánima"] = {
322146,
},
["Digestores gormulinos"] = {
322148,
322322,
},
["Kill Credit: Stolen Missives delivered"] = {
322152,
},
["Descarga de varakármica"] = {
322154,
},
["Caminos de ánima"] = {
322155,
322182,
322183,
322187,
322242,
322243,
322244,
322246,
322248,
322258,
322260,
322261,
322263,
322267,
322268,
322269,
322270,
322275,
322276,
322286,
322287,
322288,
322289,
322293,
322294,
322297,
322298,
322303,
322305,
322307,
322308,
322309,
322316,
322317,
322318,
322319,
322327,
322328,
322329,
322330,
322333,
322336,
322338,
322339,
322341,
},
["Desconfianza creciente"] = {
322169,
322207,
322212,
342480,
342481,
},
["Envolver"] = {
322174,
},
["Select: VIP 4 [DNT]"] = {
322180,
},
["Unselect: VIP 4 [DNT]"] = {
322181,
},
["Unselect: VIP 5 [DNT]"] = {
322184,
},
["Select: VIP 5 [DNT]"] = {
322185,
},
["Unselect: VIP 6 [DNT]"] = {
322186,
},
["Select: VIP 6 [DNT]"] = {
322188,
},
["Unselect: VIP 7 [DNT]"] = {
322189,
},
["Select: VIP 7 [DNT]"] = {
322190,
},
["Unselect: VIP 8 [DNT]"] = {
322191,
},
["Select: VIP 8 [DNT]"] = {
322192,
},
["Jabalina cargada"] = {
322193,
325359,
327135,
337484,
338352,
342969,
342970,
},
["Unselect: VIP 9 [DNT]"] = {
322194,
},
["Select: VIP 9 [DNT]"] = {
322195,
},
["Unselect: VIP 10 [DNT]"] = {
322196,
},
["Select: VIP 10 [DNT]"] = {
322197,
},
["Select: VIP 11 [DNT]"] = {
322198,
},
["Unselect: VIP 11 [DNT]"] = {
322199,
},
["Select: VIP 12 [DNT]"] = {
322200,
},
["Unselect: VIP 12 [DNT]"] = {
322201,
},
["Select: VIP 13 [DNT]"] = {
322203,
},
["Unselect: VIP 13 [DNT]"] = {
322204,
},
["Select: VIP 14 [DNT]"] = {
322205,
},
["Unselect: VIP 14 [DNT]"] = {
322206,
},
["Select: VIP 15 [DNT]"] = {
322208,
},
["Unselect: VIP 15 [DNT]"] = {
322209,
},
["Lanza de valor"] = {
322215,
327501,
327504,
327527,
},
["Llevar armadura de Maldraxxus 9.0"] = {
322217,
333395,
},
["Arrojar armadura"] = {
322221,
322235,
},
["Sentarse en el piso/Usar canal para pararse"] = {
322222,
},
["Brújula de ánima"] = {
322225,
},
["Empujar carretilla vacía"] = {
322226,
},
["[REUSE ME] [MTMM]"] = {
322228,
},
["¡A la cabeza!"] = {
322229,
},
["Dictate to Floating Scroll [DNT]"] = {
322230,
},
["Lluvia infecciosa"] = {
322232,
331399,
},
["Carry Bundle of Letters [DNT]"] = {
322234,
326993,
},
["Toque de baba"] = {
322236,
322239,
322240,
322311,
322313,
331460,
},
["Seguido por el dúo de auxiliares"] = {
322238,
},
["Fijación de objetivo de Orbe de desconfianza"] = {
322250,
},
["Comienzo de carrera"] = {
322251,
},
["Fijación letal"] = {
322253,
},
["Crecimiento fibroso"] = {
322254,
322272,
322290,
331531,
},
["Erupción letal"] = {
322256,
},
["Haz de crecimiento fibroso"] = {
322257,
},
["Controlar Ensamblaje"] = {
322259,
322273,
322440,
},
["Rasguño desesperado"] = {
322271,
},
["Ataque valiente"] = {
322281,
},
["¡En carrera!"] = {
322291,
},
["Sosteniendo el corazón de árbol"] = {
322295,
332408,
344488,
},
["Muy bien descansado"] = {
322296,
},
["Cosmetic - Kyrian Gurney"] = {
322300,
},
["Poción de ánima sacrificial"] = {
322301,
322302,
},
["Renathal y la Curadora"] = {
322310,
},
["Pintado de negro"] = {
322314,
},
["Ping Summons 01"] = {
322315,
},
["Rastreador de cadáver"] = {
322320,
333871,
},
["Randomize Guests [DNT]"] = {
322321,
},
["Ping Summons 02"] = {
322323,
},
["Ánima de sacrificio"] = {
322324,
},
["Colocando de flor de ánima"] = {
322325,
},
["Cosmetic - Anima Bloom"] = {
322342,
},
["Liberar ánima"] = {
322343,
},
["[DNT] Ping Herculon"] = {
322344,
},
["[DNT] Area Kill Credit"] = {
322345,
325645,
1330704,
},
["Carrera de carretilla"] = {
322347,
337338,
},
["[DNT] Ping Kleia"] = {
322348,
331776,
},
["[DNT] Periodic Dummy Ping + Threat Mod"] = {
322349,
353080,
},
["[DNT] AOE Taunt"] = {
322351,
353085,
1226154,
},
["FX Test Enchant - High"] = {
322354,
},
["Bilis rancia"] = {
322356,
342026,
342088,
342093,
342103,
},
["Cepa ardiente"] = {
322358,
},
["Apoyo aéreo"] = {
322363,
322426,
322428,
322430,
322435,
322452,
335843,
337985,
},
["Disparo de catapulta"] = {
322367,
},
["Golpe devoto"] = {
322370,
},
["Select: Decoration 1 [DNT]"] = {
322377,
},
["Unselect: Decoration 1 [DNT]"] = {
322378,
},
["Select: Decoration 2 [DNT]"] = {
322379,
},
["Unselect: Decoration 2 [DNT]"] = {
322380,
},
["Unselect: Decoration 3 [DNT]"] = {
322381,
},
["Select: Decoration 3 [DNT]"] = {
322382,
},
["Unselect: Decoration 4 [DNT]"] = {
322383,
},
["Select: Decoration 4 [DNT]"] = {
322384,
},
["Select: Entertainment 1 [DNT]"] = {
322385,
},
["Unselect: Entertainment 1 [DNT]"] = {
322386,
},
["Select: Entertainment 2 [DNT]"] = {
322387,
},
["Unselect: Entertainment 2 [DNT]"] = {
322388,
},
["Select: Entertainment 3 [DNT]"] = {
322389,
},
["Unselect: Entertainment 3 [DNT]"] = {
322390,
},
["Unselect: Entertainment 4 [DNT]"] = {
322391,
},
["Select: Entertainment 4 [DNT]"] = {
322392,
},
["Select: Refreshment 1 [DNT]"] = {
322393,
},
["Unselect: Refreshment 1 [DNT]"] = {
322394,
},
["Select: Refreshment 2 [DNT]"] = {
322395,
},
["Unselect: Refreshment 2 [DNT]"] = {
322396,
},
["Select: Refreshment 3 [DNT]"] = {
322397,
},
["Unselect: Refreshment 3 [DNT]"] = {
322398,
},
["Select: Refreshment 4 [DNT]"] = {
322399,
},
["Unselect: Refreshment 4 [DNT]"] = {
322400,
},
["Select: Security 1 [DNT]"] = {
322401,
},
["Unselect: Security 1 [DNT]"] = {
322402,
},
["Select: Security 2 [DNT]"] = {
322403,
},
["Unselect: Security 2 [DNT]"] = {
322404,
},
["Select: Security 3 [DNT]"] = {
322405,
},
["Unselect: Security 3 [DNT]"] = {
322407,
},
["Select: Security 4 [DNT]"] = {
322408,
},
["Unselect: Security 4 [DNT]"] = {
322409,
},
["Carrera completada"] = {
322412,
},
["Verificar posición"] = {
322413,
},
["Fractura escarpada"] = {
322416,
322417,
322418,
328170,
},
["Captured Glimmerfly - Maintain Cosmetic Visuals"] = {
322419,
},
["Invocar devoto"] = {
322424,
322466,
322467,
},
["Nivel de ánima"] = {
322425,
327058,
327065,
},
["Tajo cercenante"] = {
322429,
375919,
},
["Cuenta regresiva"] = {
322436,
338309,
342689,
342891,
363644,
382003,
394884,
417579,
439894,
},
["Expulsión de ánima"] = {
322465,
},
["Hervores repentinos"] = {
322468,
322469,
},
["[DNT] Display Color Override"] = {
322472,
},
["Erupción pestilente"] = {
322473,
322474,
322475,
322479,
322480,
322481,
322482,
322483,
322484,
322485,
331289,
331290,
333941,
339195,
},
["Start Plague Crash Phase"] = {
322477,
},
["Surgimiento de charco de baba"] = {
322489,
},
["Floor Scene"] = {
322498,
322528,
322529,
322531,
322532,
322533,
322534,
322536,
324414,
328783,
},
["¡Infecta!"] = {
322500,
333394,
},
["Falla de ánima"] = {
322504,
322511,
322520,
322543,
322549,
322575,
322707,
322742,
322935,
341988,
341991,
341995,
347723,
349972,
350232,
350738,
350754,
351287,
352362,
352363,
352406,
352409,
352410,
352480,
352481,
352482,
354185,
354285,
},
["Pecado concentrado"] = {
322506,
},
["Brebaje celestial"] = {
322507,
425965,
},
["A la izquierda"] = {
322508,
},
["A la derecha"] = {
322509,
},
["Brebaje celestial mejorado"] = {
322510,
},
["Aura de bombardeo"] = {
322513,
},
["Fuga de ánima"] = {
322526,
326263,
326278,
326281,
},
["Escudo atiborrado"] = {
322527,
},
["Haz de luz reflejada"] = {
322530,
},
["Aura de interrupción de Consumo"] = {
322535,
},
["Queen's Audience Chamber Taxi Up"] = {
322539,
322586,
},
["Extrayendo poder"] = {
322541,
},
["Queen's Audience Chamber Taxi Down"] = {
322542,
322666,
},
["Incubación acelerada"] = {
322550,
322551,
449578,
},
["Alinear espejo"] = {
322553,
},
["Limpieza de cebo de gormulinos"] = {
322556,
343975,
345614,
},
["[DNT] General Trigger 77"] = {
322559,
},
["Marcar la presa"] = {
322561,
322565,
322570,
},
["Mano de Thros"] = {
322569,
322576,
},
["Fijación de Marcar la presa"] = {
322572,
},
["Fusionar manifestación"] = {
322573,
322574,
},
["Efectos de luces"] = {
322582,
},
["Repliegue elíseo"] = {
322584,
},
["Coraza sombracero"] = {
322587,
},
["Escarpes sombracero"] = {
322588,
},
["Guanteletes sombracero"] = {
322589,
},
["Yelmo sombracero"] = {
322590,
},
["Grebas sombracero"] = {
322591,
},
["Espaldares sombracero"] = {
322593,
},
["Guardarrenes sombracero"] = {
322594,
},
["Guardabrazos sombracero"] = {
322595,
},
["Amarre mental"] = {
322614,
322648,
322649,
331172,
331432,
},
["Ecos de odio"] = {
322650,
322661,
322760,
},
["Expulsión de ácido"] = {
322651,
322654,
322655,
322658,
322706,
322709,
},
["Restablecimiento de variable de daño con el tiempo"] = {
322656,
},
["Lanzamiento valeroso"] = {
322659,
},
["[DNT] Placeholder RTC: Sin'dane Confrontation"] = {
322660,
},
["Poder unido"] = {
322664,
326122,
},
["Efecto conjurado"] = {
322667,
},
["[DNT] Kel'Thuzad Ping"] = {
322668,
},
["Interpretando a Jaina"] = {
322669,
},
["[DNT] Player Too Close"] = {
322671,
},
["[DNT] Extreme Anima Removal"] = {
322672,
},
["[DNT] Placeholder RTC: Sin'dane Moment"] = {
322673,
333614,
},
["Interpretando al Capitán zandalari"] = {
322674,
},
["Jaina ongoing [DNT]"] = {
322677,
},
["Fake Jaina Credit [DNT]"] = {
322678,
},
["Cancel Jaina Exclusion Aura [DNT]"] = {
322679,
},
["Stun [DNT]"] = {
322680,
},
["Cancel Blizzard [DNT]"] = {
322687,
},
["Invocar punto láser"] = {
322688,
},
["Choque de ánima"] = {
322689,
322690,
},
["Quest Aura Removal"] = {
322691,
378401,
},
["Cancel Chained (DNT)"] = {
322699,
},
["[DNT] Maw Trip: Raid Warning"] = {
322701,
},
["Hombre de la bolsa espectral"] = {
322702,
},
["Justicia de Mograine"] = {
322704,
322705,
},
["Spectral Bogeyman CANCEL"] = {
322710,
},
["Luz pecadora reflejada"] = {
322711,
322913,
322918,
323006,
324044,
337929,
},
["Tormento al acecho"] = {
322713,
},
["Vuelo con Xandria"] = {
322714,
325221,
334761,
351962,
352198,
},
["Aplastando cosas"] = {
322715,
},
["Santuario armonizado"] = {
322717,
},
["Sosteniendo una piedra"] = {
322718,
},
["Vigorización de la arboleda"] = {
322721,
342937,
},
["Ajustar estado del mundo: Bonificación de felicidad (JDA)"] = {
322728,
},
["Confundido"] = {
322737,
364863,
401905,
403202,
405869,
1271277,
1271299,
1302282,
1306667,
1317497,
},
["Portal de Zolramus"] = {
322738,
322741,
334907,
},
["Acometida onírica"] = {
322745,
322752,
322765,
322769,
322770,
338800,
345462,
},
["Sígueme"] = {
322755,
431848,
},
["Cólera de Zolramus"] = {
322756,
322757,
323344,
},
["Piedra de pecados inferior"] = {
322764,
322970,
},
["Tromba fervorosa"] = {
322768,
322772,
322780,
},
["¡A los tropezones!"] = {
322779,
342745,
},
["Lanzar roca hacia arriba"] = {
322782,
},
["Escala de modificación 90-100%"] = {
322791,
345408,
372691,
},
["Unlock Ember Court [DNT]"] = {
322794,
},
["Ganchos para carne"] = {
322795,
},
["Tajo maligno"] = {
322796,
327814,
331415,
339163,
},
["Pedido de bombardeo"] = {
322798,
},
["+10 de desuello"] = {
322799,
},
["Anular color de barra de energía (rojo)"] = {
322800,
335561,
},
["Explosión psíquica"] = {
322802,
341367,
358468,
},
["Atar gancho colgante"] = {
322804,
},
["Erupción pútrida"] = {
322805,
},
["Dreaming Charge - Knockback Self"] = {
322807,
},
["Velas encendidas"] = {
322809,
},
["Aura de ajuste de Shadowlands"] = {
322810,
},
["Semilla del abismo"] = {
322814,
322815,
335817,
},
["Summon Fire Elemental [DNT]"] = {
322820,
333628,
},
["Constricción aérea"] = {
322821,
},
["Ira del buscador"] = {
322822,
322987,
},
["Colgante vilnato"] = {
322824,
326467,
},
["Antorcha vilnata"] = {
322825,
},
["Escudo vilnato"] = {
322826,
},
["Hojas de huesos bien afiladas"] = {
322827,
},
["Curiosidad de vidrio demoníaco"] = {
322828,
},
["Envolturas de furia"] = {
322829,
323076,
},
["Jarabe de acechador oscuro"] = {
322830,
323115,
},
["Iris phantasmal"] = {
322831,
323153,
},
["Medallón de mirada oscura"] = {
322832,
},
["Escudo de furia sin fin"] = {
322833,
323220,
352138,
352139,
},
["Pezuñira"] = {
322834,
},
["Marca del ogro"] = {
322835,
326486,
},
["Sello metamórfico"] = {
322836,
},
["Ojo cadavérico"] = {
322837,
326502,
},
["Ala frenética"] = {
322838,
348338,
},
["Alaveloz"] = {
322839,
324917,
},
["Alas propulsoras"] = {
322840,
},
["Alafuria"] = {
322841,
324919,
},
["Cadenas espeluznantes"] = {
322842,
},
["Nudo con pinchos de atormentador"] = {
322843,
},
["Venda de enfoque"] = {
322844,
326510,
},
["Espina perforacorazones"] = {
322845,
326553,
},
["Faucecolmillo resonante"] = {
322846,
326558,
},
["Yesca siniestra"] = {
322847,
},
["Flujo de inmolación"] = {
322848,
},
["Delantal del consumidor de maná"] = {
322849,
326559,
},
["Piedra de vuelo"] = {
322850,
},
["Rajaalmas de Zovaal"] = {
322851,
326581,
},
["Cuero cinéreo"] = {
322852,
322997,
},
["Faltriquera del montero"] = {
322853,
},
["Fajín del montero"] = {
322854,
},
["Fetiche phantasmal"] = {
322855,
},
["Arte del ataque infinito"] = {
322856,
},
["Sello del acechabestias"] = {
322857,
331186,
},
["Envolturas del acechabestias"] = {
322858,
},
["Mocasines de ascenso"] = {
322859,
},
["Anillo de esquirlas odioso"] = {
322860,
331357,
331362,
331363,
},
["Flauta de Skoldus"] = {
322861,
},
["Cecina de devorador de almas"] = {
322862,
},
["Collar de huesos"] = {
322863,
},
["Flauta prístina de Skoldus"] = {
322864,
},
["Cartera de Mortojo"] = {
322865,
331365,
331366,
350350,
},
["Raciones de acróbata"] = {
322866,
331179,
},
["Visión de acróbata"] = {
322867,
},
["Pisadas cadavéricas"] = {
322868,
331187,
331188,
348662,
},
["Cuchilla de acróbata"] = {
322869,
331369,
},
["Fémur de felino"] = {
322870,
331193,
},
["Vientos lúgubres"] = {
322872,
},
["Sigilo de escudos"] = {
322873,
},
["Blasón quelónido"] = {
322874,
331300,
},
["Emblema de euforia"] = {
322875,
331190,
},
["Vendas de cuero silvestre"] = {
322876,
},
["Púas de permaescarcha"] = {
322877,
},
["Agallas del cazador"] = {
322878,
331283,
331284,
},
["Salsa apetitosa"] = {
322880,
},
["Estratagema cobarde"] = {
322881,
331355,
331356,
336747,
336748,
364469,
},
["Carne en descomposición"] = {
322883,
322884,
322886,
322887,
323309,
323311,
323312,
},
["[DNT] Teleport Player"] = {
322885,
325269,
328057,
},
["Descarnar"] = {
322888,
},
["Lleva agua infundida con ánima."] = {
322889,
},
["[DNT] Summon Captive"] = {
322894,
},
["Borrasca penumbrosa"] = {
322895,
322898,
322903,
322969,
322976,
323891,
324103,
324104,
},
["Teletransportación espejo: Exterior de Caída del Pecado"] = {
322896,
},
["Teletransportación espejo: Caída del Pecado"] = {
322897,
323738,
},
["Autolevel (DNT)"] = {
322899,
},
["Invocar larva de gormulino"] = {
322905,
322909,
},
["La \"ayuda\""] = {
322906,
},
["Contracorriente"] = {
322908,
377014,
465910,
467249,
},
["[DNT] Lich Name Randomization"] = {
322911,
},
["[DNT] Kill Barriers"] = {
322912,
},
["Fijarse en Kaal"] = {
322914,
},
["Oculto detrás de la ruptura"] = {
322916,
322919,
322957,
},
["Desaparición de polvo"] = {
322920,
},
["Lanza de la Arconte"] = {
322921,
322923,
322924,
322958,
322959,
322962,
322966,
328417,
330480,
330483,
333773,
333774,
333775,
351488,
352719,
352720,
},
["Ember Court - Scenario - Tutorial: Queue Solo [DNT]"] = {
322925,
},
["Embate desmoronador"] = {
322936,
1235214,
1245784,
1245788,
1245789,
},
["Regresar al carruaje"] = {
322937,
},
["Cosechar esencia"] = {
322938,
322939,
},
["Runa de ánima"] = {
322940,
323002,
323050,
338803,
340731,
340732,
340740,
345463,
},
["Empujar escombros"] = {
322943,
322945,
322974,
323432,
346036,
},
["Invitado de honor"] = {
322955,
399316,
},
["Que se haga la luz"] = {
322956,
},
["Brebaje reconstituyente: Determinación"] = {
322960,
},
["Sombrero de la fiesta del té"] = {
322964,
322971,
322973,
},
["Countdown to Gust of Wind [DNT]"] = {
322975,
},
["Visiones de luz pecadora"] = {
322977,
322982,
339237,
},
["[DNT] Summon Bell"] = {
322979,
},
["Escupitajo ácido"] = {
322980,
347273,
362480,
445830,
},
["[DNT] Area Trigger Aura on Summon"] = {
322981,
},
["Campanilla de pureza"] = {
322983,
323054,
},
["[DNT] Ping Chime: Minus Mob"] = {
322986,
},
["Haz de kyrian jurafauces"] = {
322988,
},
["Serenidad perseguida"] = {
322989,
},
["[DNT] Ping Chime: Normal Mob"] = {
322990,
},
["[DNT] Ping Chime: Lt. Mob"] = {
322992,
},
["[DNT] Ping Chime: Elite Mob"] = {
322994,
},
["Piedra de pecados emergente"] = {
322998,
},
["Esquirlas de vidrio"] = {
323001,
},
["Absorto en pensamientos"] = {
323004,
325010,
468122,
1293351,
},
["Discutir sabores de té"] = {
323005,
325015,
},
["Disfrutar el aroma"] = {
323007,
325016,
},
["Unido al Vacío"] = {
323008,
1225745,
1225786,
},
["Desatar ánima"] = {
323010,
337490,
},
["Escudo de ánima"] = {
323013,
333874,
},
["Agostamiento sagrado"] = {
323017,
323018,
},
["[DNT] On Mob Death"] = {
323027,
},
["Poder del Carcelero"] = {
323028,
323032,
323045,
323324,
323331,
},
["Hold Candles [DNT]"] = {
323030,
},
["Veneno debilitador vehemente"] = {
323033,
},
["Invocar maligno formal"] = {
323034,
345856,
},
["Maligno formal mayordomo"] = {
323035,
345857,
},
["Alas con filo"] = {
323037,
},
["Add Advert to Boot the Beaut [DNT]"] = {
323039,
323040,
323041,
323042,
},
["[DNT] Painted Light Red"] = {
323047,
},
["Update Spawns (Random) [DNT]"] = {
323049,
},
["Impact: EmoteTalk [DNT]"] = {
323053,
},
["Lanza aniquiladora"] = {
323056,
},
["Cólera de droman"] = {
323059,
},
["La Arconte"] = {
323061,
},
["Luz fusionada"] = {
323062,
},
["Hanging Hook Leash Prevention Aura"] = {
323063,
},
["Cancel Hanging Hook Leash Prevention Aura"] = {
323065,
},
["Dispositivo de órdenes activado"] = {
323066,
},
["Luz consagradora"] = {
323070,
},
["Lista de invitados"] = {
323073,
},
["Solvente volátil"] = {
323074,
336093,
},
["Resonancia maléfica"] = {
323075,
323092,
323096,
323112,
323113,
},
["[DNT] Painted Light Green"] = {
323077,
},
["[DNT] Painted Light Purple"] = {
323078,
},
["Llavero de Kevin"] = {
323079,
323427,
},
["Ánima en bruto"] = {
323080,
330683,
336562,
},
["Babosa purificante pestenato"] = {
323081,
323476,
323478,
},
["Summon Maldracite Laser - Aura"] = {
323087,
},
["Fragmento de vida"] = {
323088,
323100,
323958,
345496,
345505,
},
["Viajar con Limo"] = {
323089,
},
["Ataque preventivo de Plagoso"] = {
323090,
323416,
},
["Coraza antifricción de Ooz"] = {
323091,
323385,
323536,
},
["Invocar cristal de maldraquita"] = {
323093,
},
["[DNT] Missile"] = {
323094,
323099,
342221,
420489,
421585,
421586,
421588,
},
["Forma definitiva"] = {
323095,
323524,
},
["Relevar rocas"] = {
323101,
},
["Summon Maldracite Laser - Aura - Cancel"] = {
323102,
},
["Vuelo con Xandria a necrópolis"] = {
323103,
},
["Amparo de la Arconte"] = {
323104,
},
["Colisión telequinética"] = {
323116,
323124,
323126,
323222,
323223,
1252635,
},
["Vuelo oscuro"] = {
323117,
323227,
323260,
323337,
324755,
324757,
338627,
338930,
338944,
338951,
339011,
339020,
339798,
339805,
339994,
340114,
340122,
340434,
343494,
343495,
353151,
},
["[DNT] Zone Aura: Unempowered Bell"] = {
323119,
},
["[DNT] Zone Aura: Empowered Bell"] = {
323120,
},
["Campanilla de pureza potenciada"] = {
323121,
},
["Barra de energía de Golpe de odio"] = {
323122,
},
["Tormenta estelar de ánima"] = {
323123,
323133,
323136,
323576,
345493,
345498,
345503,
345504,
},
["Barra de energía del jefe abominación"] = {
323125,
},
["Tono puro"] = {
323127,
323128,
323132,
},
["Repulsión telequinética"] = {
323129,
323134,
323135,
},
["Cumplimiento forzoso"] = {
323138,
},
["Bewildering Pollen (Lockout Aura)"] = {
323145,
},
["Velo letal"] = {
323146,
},
["[DNT] Ping Alexandros and Xandria to Fight Antolyte"] = {
323147,
},
["Abrazar la oscuridad"] = {
323149,
325697,
},
["Colocar estandarte"] = {
323154,
},
["Cornada de ánima"] = {
323155,
323157,
},
["Sabotaje implacable"] = {
323159,
323207,
},
["Acusada"] = {
323162,
},
["Acusando"] = {
323164,
331299,
},
["Lighting Kit 1"] = {
323165,
},
["Infundir catalizador"] = {
323169,
324624,
},
["Juicio: Orgullo"] = {
323170,
},
["Right Answer [DNT]"] = {
323172,
},
["Energía láser de maldraquita"] = {
323175,
},
["[DNT] General Trigger 6 - Distract"] = {
323176,
},
["Lágrimas del bosque"] = {
323177,
323187,
323197,
323202,
323203,
323263,
},
["Juicio: Abusiva"] = {
323179,
},
["Juicio: Cobarde"] = {
323181,
},
["Juicio: Codicia"] = {
323183,
},
["Juicio: Hipocresía"] = {
323185,
},
["Cancel: Accused Aura [DNT]"] = {
323196,
},
["[DNT] Crystal Ping"] = {
323200,
},
["Do Not Give Attribute Credit [DNT]"] = {
323204,
},
["Wrong Answer [DNT]"] = {
323205,
},
["Parasol - Venthyr Female [DNT]"] = {
323206,
},
["Ventaja: Agua infundida con ánima"] = {
323208,
},
["Aura Cast Unit Test"] = {
323214,
323219,
},
["Renovación de ánima"] = {
323229,
323394,
323395,
323400,
338802,
},
["Sufrimiento desatado"] = {
323230,
323232,
323236,
354114,
1236954,
1236955,
1236956,
1237687,
},
["Periodic: Cast Missile (Ember Court) [DNT]"] = {
323233,
},
["Missile: Summon Manifestation (Ember Court) [DNT]"] = {
323234,
},
["Summon Manifestation (Ember Court) [DNT]"] = {
323235,
},
["Charco de ánima"] = {
323250,
},
["Ventaja: Corona del honor"] = {
323289,
},
["Ventaja: Guardarropas embrujado"] = {
323290,
},
["Ventaja: Seta saltarina"] = {
323291,
},
["Ventaja: Campanilla convocadora"] = {
323293,
},
["Ventaja: Tetera de la suerte de Tubín"] = {
323294,
},
["Ventaja: Hueso de Huesos"] = {
323295,
},
["Ventaja: Fiesta de la poza de dragadores"] = {
323296,
},
["Ventaja: Ventaja 9"] = {
323297,
},
["Ventaja: Permiso de carreras"] = {
323298,
},
["Ventaja: Ventaja 11"] = {
323299,
},
["Ventaja: Ventaja 14"] = {
323300,
},
["Ventaja: Ventaja 13"] = {
323301,
},
["Ventaja: Ventaja 12"] = {
323302,
},
["Ventaja: Ventaja 15"] = {
323303,
},
["Vuelo con Xandria al Templo del Valor"] = {
323306,
},
["Upgrade Catalyst To Rare (temp name)"] = {
323310,
},
["[DNT] Necro Ping"] = {
323314,
329816,
},
["[DNT] General Trigger 7 - Get Brush"] = {
323321,
},
["FX Test Enchant - Low"] = {
323326,
},
["Gancho para carne de Machaque suavizante"] = {
323327,
332629,
},
["Sostener roca"] = {
323335,
},
["[DNT] Spider Ping"] = {
323338,
328119,
},
["¡Temel!"] = {
323339,
323340,
},
["Twigin"] = {
323350,
334619,
353178,
},
["Sentencia de Xandria"] = {
323366,
323403,
},
["Cólera de Xandria"] = {
323367,
},
["Prueba de Torghast"] = {
323369,
323817,
323818,
324132,
},
["Ghost Shadowy Visual"] = {
323370,
},
["[DNT] Ping Questgiver"] = {
323371,
325135,
},
["Parasol \"totalmente seguro\" de Theotar"] = {
323374,
323408,
323472,
},
["[DNT] Near Training Gem"] = {
323377,
},
["[DNT] Summon Area Trigger"] = {
323379,
324962,
325576,
335369,
},
["Liberar pecado"] = {
323380,
323381,
328341,
},
["Entregar mensaje"] = {
323382,
},
["[DNT] Anima Pick Up Visual"] = {
323383,
},
["Impacto de recolección de ánima"] = {
323384,
},
["[DNT] Clean Up"] = {
323386,
338645,
422309,
422311,
1285468,
},
["Ritual de aflicción"] = {
323392,
323393,
323398,
323401,
323412,
323414,
328791,
328861,
328872,
328893,
335338,
335345,
343986,
},
["Espíritu viajero de Limo"] = {
323396,
323399,
327186,
},
["Heal Monitor"] = {
323397,
},
["Reflejo de culpa"] = {
323402,
},
["Mensaje importante"] = {
323404,
},
["Piedra de pecados devastadora"] = {
323405,
},
["Descarga de aflicción"] = {
323409,
},
["Step: Start Refreshments (JDA)"] = {
323417,
},
["Marca del cruzado inferior"] = {
323421,
},
["Marca del cruzado"] = {
323422,
334208,
},
["Marca del cruzado superior"] = {
323423,
},
["Vamos a volar un parasol"] = {
323424,
},
["Aterrizaje de baba"] = {
323426,
},
["Disolución de Bastión"] = {
323429,
325635,
},
["Ubicación final"] = {
323430,
},
["Devorar mundo"] = {
323433,
323873,
},
["Estigma de orgullo"] = {
323437,
338903,
},
["Exit Vignette"] = {
323439,
},
["Vignette Area Trigger"] = {
323440,
},
["Perjuicio de orgullo oculto"] = {
323441,
},
["Ataque cáustico"] = {
323444,
},
["Toxina de ánima"] = {
323446,
},
["Encantamiento de Reldorn"] = {
323447,
323448,
},
["Handmade Parasol (Permanent) [DNT]"] = {
323449,
},
["Canalizar contraefecto"] = {
323451,
323452,
323512,
323513,
345159,
345160,
},
["[DNT] Moonberry Dye"] = {
323453,
},
["Visual [DNT]"] = {
323454,
324282,
396939,
404787,
405163,
405889,
406715,
409193,
409393,
409731,
409737,
409753,
409781,
409823,
409827,
410302,
410304,
410348,
410350,
411619,
411951,
411953,
412404,
412511,
413952,
416239,
422249,
422640,
433864,
433868,
454499,
463995,
464229,
470568,
471868,
472381,
472623,
474706,
474708,
1219669,
1223043,
1224016,
1224529,
1224530,
1224549,
1224648,
1226644,
1227354,
1227364,
1227374,
1231321,
1231647,
1232744,
1235124,
1243647,
1256886,
1257050,
1263162,
1265049,
1270642,
1270854,
1270878,
1270891,
1270892,
1285021,
1285023,
1287952,
},
["Jake Test Spell [DNT]"] = {
323460,
},
["Infundido"] = {
323463,
332535,
373805,
376128,
384264,
463944,
},
["Holding Chalice [DNT]"] = {
323465,
},
["Caída de dragador"] = {
323467,
},
["[DNT] Anima Impact"] = {
323469,
},
["Lanzar cuchilla"] = {
323471,
323489,
323496,
327389,
},
["Invocar al general Draven"] = {
323475,
},
["Ritual de resistencia"] = {
323479,
},
["¡Rescatar!"] = {
323484,
323487,
},
["I'm Busy [DNT]"] = {
323490,
},
["Solvente volátil: Humanoide"] = {
323491,
},
["Efecto mítico de bomba de ánima"] = {
323495,
},
["Solvente volátil: Aberración"] = {
323497,
},
["Solvente volátil: Bestia"] = {
323498,
},
["Solvente volátil: Demonio"] = {
323500,
},
["Solvente volátil: Dragonante"] = {
323502,
},
["Solvente volátil: Elemental"] = {
323504,
},
["Solvente volátil: Gigante"] = {
323506,
},
["Solvente volátil: Mecánico"] = {
323507,
},
["Solvente volátil: No-muerto"] = {
323509,
323510,
},
["[DNT] Fake Combat"] = {
323522,
323532,
1263298,
1318896,
},
["[DNT] Fake Attack"] = {
323525,
323530,
323533,
323534,
1263299,
1263300,
},
["Step: Start Closing Ceremony (JDA)"] = {
323527,
},
["Entra a Torghast"] = {
323528,
328145,
328160,
},
["Step: Start Tribute (JDA)"] = {
323529,
323776,
},
["Desvitalizar"] = {
323531,
},
["Heraldo de la fiesta"] = {
323535,
336909,
},
["[DNT] Channel Anima (Ritual Crystals)"] = {
323539,
},
["Susurro de feeris"] = {
323541,
},
["Supurante"] = {
323542,
323543,
},
["Estatua de bruto petronato"] = {
323550,
},
["Salva de poder"] = {
323552,
},
["Credit - Sinstone A Examined [DNT]"] = {
323555,
},
["¡Guerra de comida!"] = {
323562,
323574,
},
["Arrojar gelatina"] = {
323563,
327880,
},
["Ensamblar"] = {
323564,
471342,
1213755,
1213756,
1214328,
1214329,
1272083,
1272104,
},
["Desastre"] = {
323565,
323571,
},
["Pulverizador violeta"] = {
323566,
},
["Esencia derramada"] = {
323567,
323569,
332332,
332334,
},
["Rocío verde"] = {
323568,
1216108,
},
["Plaga rodadora"] = {
323572,
328031,
330098,
331922,
},
["Arremetida ensangrentada"] = {
323575,
328032,
},
["Escena de la Corte"] = {
323577,
323578,
323579,
342829,
},
["Free Hands [DNT]"] = {
323580,
},
["Espejo de Nathria"] = {
323581,
323582,
345767,
},
["Dessert Destruction [DNT]"] = {
323584,
},
["Portal de necrópolis"] = {
323585,
338899,
338900,
},
["Verificando"] = {
323586,
384104,
388416,
416077,
},
["Bendición visual"] = {
323591,
},
["Veneno de viuda"] = {
323592,
},
["Holding Cake [DNT]"] = {
323595,
344322,
},
["Llave del piso 6"] = {
323596,
},
["Procesión espectral"] = {
323597,
323743,
},
["Llave del piso 11"] = {
323598,
},
["Llave del piso 16"] = {
323600,
},
["Llave del piso 21"] = {
323601,
},
["Limpieza de manos"] = {
323602,
},
["Ambrosía de brote de miel"] = {
323603,
},
["Brote de miel"] = {
323604,
},
["Obsesión fantasmal"] = {
323605,
323650,
323656,
},
["Devastación oscura"] = {
323608,
323681,
324170,
1304925,
1304929,
1304930,
1304945,
1304946,
1304947,
1316062,
},
["Botines de alma"] = {
323609,
323612,
},
["Sacrificio inquebrantable"] = {
323610,
},
["Carga de pecados"] = {
323611,
},
["Pecado rebosante"] = {
323613,
323635,
},
["Pulso creciente de vaina de jardín"] = {
323616,
},
["Infundir espíritu"] = {
323617,
347873,
347875,
347876,
347877,
347878,
347879,
347880,
347881,
347882,
347883,
347884,
347885,
},
["Hurto"] = {
323622,
323691,
323698,
},
["Jardín de Ardenweald: poco común"] = {
323628,
},
["Jardín de Ardenweald: inusual"] = {
323630,
},
["[DNT] Consume Souls"] = {
323631,
},
["Jardín de Ardenweald: épico"] = {
323632,
},
["[DNT] Eating Souls"] = {
323633,
333869,
},
["La cacería"] = {
323639,
323802,
323996,
333762,
333883,
337431,
345335,
345396,
345422,
345423,
348302,
362220,
362221,
362222,
362224,
370965,
370966,
370967,
370968,
370969,
370970,
370971,
370973,
440340,
1227669,
1227809,
1227811,
1227823,
1227838,
1227846,
1227847,
1237067,
1245835,
1246167,
1246168,
1246169,
1252509,
1252535,
1301674,
1305801,
1305802,
1305805,
1305808,
},
["Escupitajo de las Fauces"] = {
323642,
323643,
323644,
323645,
},
["Holding Mushroom 1 [DNT]"] = {
323653,
},
["Flagelación"] = {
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
["Liberación gaseosa"] = {
323655,
323661,
323664,
341694,
341695,
341696,
},
["Veneno de matanza"] = {
323658,
323659,
323660,
323662,
},
["Hechizos kyrianos"] = {
323663,
},
["Corrupción pútrida"] = {
323670,
},
["Credit - Sinstone B Examined [DNT]"] = {
323671,
},
["Credit - Sinstone C Examined [DNT]"] = {
323672,
},
["Golpes devastadores"] = {
323675,
323676,
},
["Carne pútrida"] = {
323680,
},
["Falla de compresión"] = {
323683,
323685,
323825,
},
["Cosméticos de criatura de falla de compresión"] = {
323686,
},
["Relámpagos arcanos"] = {
323687,
323688,
323690,
323722,
323732,
1225006,
1227794,
},
["Heridas podridas"] = {
323689,
323726,
},
["Carne maculada"] = {
323694,
},
["Orbe de comunicación"] = {
323697,
},
["Dar tiempo libre"] = {
323699,
},
["Ping Self: Start Work (-Attribute) [DNT]"] = {
323700,
},
["Exanimación"] = {
323702,
323709,
},
["Tubbins's Tea (Permanent) [DNT]"] = {
323704,
},
["Baluarte necrótico"] = {
323713,
349868,
},
["Zambullida kyriana"] = {
323715,
323717,
332689,
332690,
332870,
332872,
},
["Polvo para trucos"] = {
323723,
},
["Hojas temporales"] = {
323725,
},
["Disfraz de luna"] = {
323729,
},
["Anim Replacement - Hover"] = {
323731,
},
["Impacto residual"] = {
323739,
},
["Semblante efímero"] = {
323741,
},
["Teletransportación espejo: Cámara Olvidada"] = {
323742,
},
["Gráfico de círculo punteado"] = {
323745,
323747,
},
["Llamada a Bastión"] = {
323746,
323751,
},
["Pisotear carne"] = {
323748,
},
["Receptáculo de contrición"] = {
323749,
323848,
335365,
335368,
},
["Selección del jugador 1"] = {
323754,
},
["Vitalidad de alma"] = {
323755,
},
["Initial Spawns [DNT]"] = {
323756,
337266,
},
["Retirada estratégica"] = {
323757,
323758,
},
["Carne residual"] = {
323759,
},
["Refriega eterna"] = {
323760,
323879,
323889,
},
["Límites eternos"] = {
323761,
323923,
},
["Estadísticas sagradas"] = {
323762,
},
["Teletransportación espejo: Distrito de Brasas"] = {
323763,
},
["Convocar los espíritus"] = {
323764,
337433,
391528,
440335,
},
["Marcador de matanza"] = {
323765,
},
["Desafío de Emeni"] = {
323766,
},
["Lanzamiento de IA - Reparando"] = {
323767,
},
["Crédito de muerte: Abrir cofre maltrecho"] = {
323774,
},
["Furia dominante"] = {
323778,
},
["Visuales de gas asfixiante"] = {
323784,
},
["Flor nocturna silvestre"] = {
323787,
},
["Manifestación de la envidia"] = {
323788,
323789,
},
["Guion de escena"] = {
323795,
},
["Combinar polvo de alma"] = {
323796,
},
["Combinar fragmento sagrado"] = {
323797,
},
["Tap Ping"] = {
323803,
},
["Buscador oscuro"] = {
323804,
},
["Stand Var 0"] = {
323805,
},
["Copias perforadoras"] = {
323810,
323821,
335915,
},
["Bilis pulsante"] = {
323811,
},
["Explosive Contrivance Charge Bar"] = {
323812,
},
["Piercing Blur Cosmetic Shadowy Visual"] = {
323814,
},
["Explosive Contrivance Energy Bar"] = {
323815,
},
["Vengadora Rechazada"] = {
323816,
},
["Baluarte eterno - Parte superior"] = {
323820,
},
["Baba voraz"] = {
323826,
323843,
348448,
},
["Infused - TESTING VISUALS"] = {
323830,
},
["Agarre de la muerte"] = {
323831,
1263756,
1263763,
1263764,
1263766,
},
["Reanimación maldita"] = {
323835,
323837,
},
["Propagación de polvo"] = {
323836,
},
["Revivir cadáver"] = {
323838,
324000,
324009,
324016,
324023,
324025,
324066,
325009,
328974,
},
["Abrir puerta brumosa"] = {
323839,
323844,
},
["Acometida maligna"] = {
323845,
323846,
323880,
},
["Neutralizar catalizador"] = {
323847,
},
["Soul Cosmetics"] = {
323850,
},
["Pulso del más allá"] = {
323852,
323853,
},
["Palabra de Nathria"] = {
323858,
323859,
},
["Excavación virulenta"] = {
323860,
323861,
},
["Bolsón de plaga de Marileth"] = {
323866,
323870,
},
["Aura de forja"] = {
323868,
},
["Spotlight Cosmetic"] = {
323869,
},
["Play Scene (DNT)"] = {
323872,
324492,
344999,
346561,
346600,
406718,
456357,
},
["Credit - Ingredient A Mixed [DNT]"] = {
323874,
},
["Credit - Compelled Venthyr Resolved [DNT]"] = {
323875,
},
["Envenenar botella"] = {
323876,
},
["Láser extremo de dedo eco"] = {
323877,
323895,
323900,
323903,
323992,
324011,
324047,
},
["Drenada"] = {
323878,
},
["Asolar alma"] = {
323882,
323890,
323994,
325114,
325115,
325116,
},
["Recortar los setos"] = {
323883,
323886,
325465,
},
["Mojo sublime de Bwonsamdi"] = {
323884,
},
["Credit - Poison Ready [DNT]"] = {
323887,
},
["Alma de Las Fauces"] = {
323906,
346798,
},
["Hueso inscrito con runas"] = {
323911,
324358,
},
["Teletransporte: Trono del Primus"] = {
323912,
324272,
338624,
345729,
},
["Carne reverberante"] = {
323913,
},
["Hilotajo"] = {
323914,
},
["Estabilidad de los evaluados"] = {
323915,
},
["Emisión sulfúrica"] = {
323916,
324263,
347684,
},
["La lista"] = {
323917,
},
["Dedos cartilaginosos"] = {
323918,
324463,
},
["Mordisqueadores rechinantes"] = {
323919,
324242,
},
["Aviso anticipado"] = {
323920,
},
["Piel magnífica de Emeni"] = {
323921,
328210,
},
["Stoneborn Holding Anima Canister"] = {
323922,
},
["Jabalina perforaalas"] = {
323925,
},
["Teletransporte a Jardín de Ardenweald"] = {
323933,
324002,
},
["Comenzar conversación"] = {
323934,
325198,
325199,
325200,
},
["Rastreador de misiones Índigo"] = {
323939,
},
["Rastreador de misiones Calix"] = {
323942,
},
["Rastreador de misiones Sawn"] = {
323948,
},
["Rastreador de misiones Moriaz"] = {
323949,
},
["Animar muerte"] = {
323954,
323957,
324022,
324024,
324026,
324027,
},
["Cortar cabeza"] = {
323959,
323963,
344247,
344249,
345574,
345575,
345576,
},
["Desaparición de Dechado"] = {
323960,
},
["Resistir control"] = {
323966,
},
["Interrumpir control"] = {
323968,
},
["Hogar de la muerte"] = {
323970,
},
["Revivir aquí"] = {
323974,
},
["[DNT] Kill Credit: Colossus"] = {
323975,
},
["[DNT] Kill Credit: Goliath 02"] = {
323976,
},
["In Between Tunnel/Weather"] = {
323977,
343644,
},
["[DNT] Kill Credit: Goliath 01"] = {
323979,
},
["Conexión vital"] = {
323981,
323983,
323984,
},
["[DNT] Cancel Barrel Aura"] = {
323985,
},
["Corriente vigorizante"] = {
323987,
325025,
},
["Presencia tensa"] = {
323989,
323990,
},
["Muerte de un progenitor"] = {
323995,
},
["Relámpagos de tigre potenciado"] = {
323999,
335913,
360829,
},
["Asignador de pista"] = {
324005,
},
["Tratante G'exa - Prueba de jugador"] = {
324006,
324007,
},
["Ping: Combat Stage Started (JDA)"] = {
324013,
},
["Ping: Entertainment Stage Started (JDA)"] = {
324014,
},
["Portal de Ardenweald"] = {
324015,
},
["Necroesfera"] = {
324018,
324032,
},
["Aterrizaje aplastante"] = {
324019,
},
["No Combat Credit [DNT]"] = {
324020,
362698,
},
["Naipe de la Luna Negra de voracidad"] = {
324035,
},
["Naipe de la Luna Negra de reposo"] = {
324036,
},
["Naipe de la Luna Negra de podredumbre"] = {
324037,
},
["Frasco de buenos amigos"] = {
324038,
},
["Naipe de la Luna Negra de lo indómito"] = {
324039,
},
["Salpicadura de buenos amigos"] = {
324040,
},
["Cosmetic - Cursed Ardenweald Druid State"] = {
324042,
},
["AI Cast - Ingredient Mixed [DNT]"] = {
324055,
},
["Lanzar rompehuesos"] = {
324061,
},
["Desarmar arma"] = {
324067,
},
["Duelo del destino"] = {
324069,
324121,
338833,
},
["Púa ósea serrada"] = {
324073,
324074,
325333,
328547,
328548,
328549,
335940,
341277,
343217,
385424,
394036,
394038,
455366,
},
["Impulsor de la Misión de mundo \"Por el honor\""] = {
324075,
},
["Duel of Fate Trigger"] = {
324076,
},
["Kill Credit: For Honor"] = {
324077,
324078,
},
["Summon Vol'jin (DNT)"] = {
324080,
324081,
},
["Tinte"] = {
324084,
353614,
},
["Radiancia resplandeciente"] = {
324086,
324092,
325742,
325747,
325752,
327107,
337778,
372986,
},
["Refuerzo para armadura desolada"] = {
324087,
},
["Refuerzo para armadura desolada pesado"] = {
324088,
},
["Esencia de Z'rali"] = {
324089,
},
["Trascender la carne"] = {
324091,
},
["Clue 01  (DNT)"] = {
324093,
},
["Clue 02  (DNT)"] = {
324095,
},
["Todos contra todos"] = {
324099,
},
["Teletransporte: Toxxulanar"] = {
324100,
},
["[DNT] Greeter Image Spawn"] = {
324101,
},
["[DNT] Armor Rack Credit"] = {
324107,
},
["Marca del inquisidor"] = {
324110,
},
["Cajón de negociante - Activar"] = {
324111,
},
["Descarga maligna"] = {
324112,
326829,
338003,
},
["[DNT] Spawn Slime"] = {
324116,
324120,
},
["Interacción de hechizo de refugio"] = {
324117,
324124,
324302,
330056,
330058,
},
["¡A tu salud!"] = {
324126,
},
["Conjurar cofre de recuerdos"] = {
324130,
},
["[DNT] Spawn Caster"] = {
324133,
324134,
},
["[DNT] Spawn Melee"] = {
324135,
324136,
324137,
},
["[DNT] Summon Kleia"] = {
324138,
325731,
326904,
331177,
331792,
331793,
},
["[DNT] Spawn Void Lord"] = {
324139,
324140,
},
["Estandarte del conquistador"] = {
324143,
325788,
325862,
335931,
343714,
},
["[DNT] Ping Kleia 02"] = {
324144,
},
["Tranco oscuro"] = {
324146,
324148,
324154,
},
["Tiro despellejador"] = {
324149,
337046,
},
["[DNT] Spawn Voidcaller"] = {
324151,
324152,
},
["Marca del despellejador"] = {
324156,
},
["Estado de vórtice"] = {
324158,
},
["Llevando bellota de ánima"] = {
324159,
},
["Trauma resuelto"] = {
324161,
},
["[DNT]UseStanding: Fungus"] = {
324162,
},
["AI Cast - Propose Toast [DNT]"] = {
324166,
},
["Drenando ánima"] = {
324167,
},
["Arrojar bellota de ánima"] = {
324168,
},
["Kill Credit: Seed Hunting"] = {
324169,
},
["[DNT] Bench Kicker"] = {
324173,
324174,
},
["Proyectil de Acometida maligna"] = {
324175,
324176,
324177,
},
["Empujar carretilla de hongos"] = {
324178,
},
["Llave del piso 26"] = {
324179,
},
["Llave del piso 31"] = {
324180,
},
["Llave del piso 36"] = {
324181,
},
["Llave del piso 41"] = {
324182,
},
["Bestia de ciénaga"] = {
324187,
},
["Invocar Dechada de la pureza"] = {
324188,
},
["Gracia purificadora"] = {
324189,
324191,
},
["Inmundo"] = {
324190,
},
["Summon Ashamane (DNT)"] = {
324192,
},
["Summon Ashamane  (DNT)"] = {
324193,
},
["Misiva de versatilidad"] = {
324195,
},
["Misiva de maestría"] = {
324196,
},
["Misiva de golpe crítico"] = {
324197,
},
["Misiva de celeridad"] = {
324198,
},
["Sigilo de Ashamane"] = {
324203,
324207,
},
["Arremetida de cazasombras"] = {
324204,
},
["Destello enceguecedor"] = {
324205,
364905,
},
["Carga de Vol'jin"] = {
324208,
},
["Colapso gaseoso"] = {
324209,
324211,
324217,
324218,
},
["Teletransporte a Sitio de exploración de los negociantes"] = {
324214,
324219,
334210,
},
["Ashamane's Stealth (DNT)"] = {
324215,
},
["Nacido de la muerte"] = {
324220,
335936,
},
["Descanso al acecho"] = {
324222,
324238,
324241,
324245,
324257,
324264,
},
["Ritual kyriano"] = {
324223,
},
["Forma de la muerte"] = {
324227,
324233,
},
["Hoja con serrucho"] = {
324230,
324232,
},
["Catacombs Dungeon Venthyr Dissolve Out"] = {
324234,
},
["Door of Shadows Cosmetic Dissolve In"] = {
324235,
},
["Cubrir retirada de la general Kaal"] = {
324244,
},
["Trabajo de reconstrucción"] = {
324246,
},
["Sinful Revelation - Passive (DNT)"] = {
324250,
},
["Summon Hir'eek (DNT)"] = {
324255,
324261,
},
["Rejuvenecimiento glauco"] = {
324262,
428715,
428716,
428721,
428730,
},
["Puerta de sombras (Llegada)"] = {
324265,
336934,
},
["Summon Shadra (DNT)"] = {
324267,
324268,
},
["Puerta de sombras (Partida)"] = {
324269,
},
["Semilla de ánima madura"] = {
324273,
324274,
},
["[DNT] Crown and Seed Cosmetic"] = {
324275,
},
["[DNT] Vyraz Spawns Ping"] = {
324276,
},
["[DNT] Mining Maldraxxian Living Ore - Effects"] = {
324277,
},
["[DNT] Purify Armor Pieces"] = {
324278,
},
["[DNT] Marileth Ping"] = {
324279,
},
["Recoge la llama eterna"] = {
324280,
},
["Celda de contención"] = {
324281,
345763,
345764,
345765,
345990,
348006,
348031,
348032,
},
["Huesos infundidos de baba"] = {
324284,
},
["Llevar estandarte"] = {
324286,
},
["Constelación de deidades"] = {
324287,
324337,
324339,
324340,
342065,
345609,
},
["Lanza de vid"] = {
324289,
324336,
324341,
},
["Semblante sombrío"] = {
324291,
},
["Forjalmando"] = {
324292,
},
["Grito retumbante"] = {
324293,
},
["Show Attributes Sidebar [DNT]"] = {
324294,
},
["Ambush Test"] = {
324296,
324299,
},
["Barra de energía de escudo de baba"] = {
324300,
},
["Tomo de ritual"] = {
324303,
},
["Barra de energía de baba"] = {
324304,
},
["[DNT] Heirmir Ping"] = {
324313,
},
["Bastón renegado"] = {
324316,
324319,
},
["Ember Court: Owner Aura (Periodic) [DNT]"] = {
324318,
},
["Kill Credit [DNT]"] = {
324320,
334029,
334395,
338355,
338725,
338830,
339138,
345283,
345284,
347099,
350409,
350779,
350820,
351647,
351751,
351802,
351803,
351804,
351817,
352004,
370755,
371173,
371658,
372928,
372984,
373066,
374404,
377916,
378265,
379042,
382198,
382202,
382208,
382209,
382653,
382655,
382881,
382910,
383053,
383054,
383056,
383711,
383720,
383721,
384199,
385430,
385437,
385439,
385445,
385447,
385526,
386261,
387530,
388494,
390390,
398169,
398425,
398554,
398972,
399068,
399083,
400118,
400167,
400170,
400178,
400194,
400257,
400551,
400552,
400553,
400558,
401143,
401499,
404253,
404863,
404886,
406567,
406930,
407455,
407588,
407634,
408312,
410767,
413055,
414037,
414292,
416079,
416838,
417024,
418169,
418195,
418494,
418495,
418496,
418761,
419122,
419142,
420506,
420957,
421995,
423446,
423528,
424480,
424485,
424486,
427131,
430943,
431069,
432413,
433278,
434280,
435418,
435419,
435430,
435431,
435432,
435462,
435495,
436183,
438858,
439423,
440304,
441401,
441847,
441862,
441873,
442724,
442738,
446263,
446366,
446375,
447095,
448214,
450161,
450398,
450655,
450656,
450657,
451534,
451544,
451545,
451566,
453108,
458398,
458435,
459046,
459758,
460632,
461271,
461620,
461899,
462380,
462484,
462485,
462652,
463141,
463341,
464049,
464050,
464051,
464052,
464153,
464154,
464155,
464156,
464715,
464831,
466704,
466887,
470957,
471879,
472258,
472974,
472975,
474371,
1214868,
1215151,
1215723,
1215772,
1215939,
1215954,
1215976,
1216117,
1216184,
1216452,
1216707,
1217118,
1218449,
1218455,
1218460,
1219200,
1219300,
1220630,
1222962,
1222971,
1224017,
1224440,
1224910,
1225153,
1225376,
1225538,
1226519,
1226762,
1226764,
1226765,
1227003,
1227326,
1227504,
1227506,
1227522,
1228517,
1231451,
1231474,
1235607,
1236529,
1236885,
1237190,
1237582,
1237912,
1237994,
1238081,
1238313,
1238688,
1244236,
1244338,
1248961,
1248968,
1251768,
1252422,
1254243,
1254327,
1256258,
1260491,
1270789,
1276486,
1277010,
1278048,
1279527,
1279781,
1282460,
1282476,
1284743,
1284744,
1284745,
1284746,
1284747,
1284748,
1286181,
1286182,
1286866,
1288138,
1288353,
1288445,
1288448,
1288468,
1296493,
1296494,
1319904,
},
["Máscara de Bwonsamdi"] = {
324322,
324324,
},
["Trabalenguas"] = {
324325,
324338,
324379,
},
["Maldición de fatalidad mejorada"] = {
324326,
},
["Escaramuzar"] = {
324327,
328198,
334325,
},
["Maw Bestiary Test"] = {
324328,
},
["Force Cast: Play Socialize Anims [DNT]"] = {
324342,
},
["[DNT] Combat Blocker"] = {
324344,
},
["[DNT] Swirl Cosmetic"] = {
324347,
},
["Descanso crepuscular"] = {
324355,
},
["Persuadir"] = {
324359,
324364,
1234073,
1246748,
},
["Vientos segadores"] = {
324362,
324372,
},
["Persecución crepuscular"] = {
324367,
},
["Tromba atenuada"] = {
324368,
324369,
324370,
342654,
},
["Espiral de cuerda"] = {
324371,
406461,
},
["Longevidad alquímica"] = {
324375,
},
["Longevidad culinaria"] = {
324376,
},
["Guadaña escalofriante"] = {
324381,
},
["Púas frígidas"] = {
324387,
324391,
},
["[DNT] Test Sound Anima Bastion Bolt"] = {
324389,
},
["Púas sepulcrales"] = {
324390,
},
["Estoque equipado"] = {
324404,
},
["Tajo de sable"] = {
324405,
324406,
},
["Energía prohibida"] = {
324409,
},
["[DNT] Eat Me"] = {
324410,
},
["Draining Essence (DNT)"] = {
324411,
324412,
335387,
335388,
335391,
335392,
},
["Comer vaina"] = {
324413,
},
["[DNT] Ping Alexandros and Xandria to Chat about Bastion"] = {
324415,
},
["Invocar pegote mefítico"] = {
324416,
},
["Ánima de Vol'jin"] = {
324419,
},
["[DNT] Test Sound Anima Bastion Nova"] = {
324420,
},
["Misil de bombardeo temible"] = {
324421,
324423,
},
["A: Grupo 1"] = {
324422,
},
["A: Ubicación inicial"] = {
324426,
340135,
340136,
340137,
340138,
},
["Gauntlet Controller Aura"] = {
324430,
},
["End Touched"] = {
324433,
337930,
},
["Flag Quest: WQ13a (Theotar) [DNT]"] = {
324434,
},
["Flag Quest: WQ13b (Vulca) [DNT]"] = {
324435,
},
["Flag Quest: WQ13c (Gubbins and Tubbins) [DNT]"] = {
324436,
},
["Flag Quest: WQ13d (Lost Sybille) [DNT]"] = {
324437,
},
["Piernas cartilaginosas"] = {
324440,
324523,
},
["Calculín Renal"] = {
324441,
324547,
},
["[DNT] Test Sound Anima Bastion Channel Beam"] = {
324446,
},
["Desgarro fulminante"] = {
324447,
},
["Muerte manifiesta"] = {
324449,
324514,
},
["Gualdrapa de cuero desolado"] = {
324454,
324456,
},
["Llamado a Zolramus"] = {
324455,
325850,
},
["Invocación de baba viviente"] = {
324460,
},
["[DNT] Sha'lor Gormling Reactions"] = {
324461,
324462,
},
["[DNT] Cancel Sha'lor Gormling Reactions"] = {
324468,
},
["A: Camino sin salida 1"] = {
324472,
},
["Prelanzamiento"] = {
324474,
326029,
},
["A: Grupo 2"] = {
324476,
},
["Lanza cargada de ánima"] = {
324483,
},
["[DNT] Test Sound Anima Bastion Channel Omni"] = {
324486,
},
["A: Camino sin salida 2"] = {
324487,
},
["A: Grupo 3"] = {
324489,
},
["Ping Summons [DNT]"] = {
324495,
},
["Comenzar General Kaal en combate"] = {
324496,
},
["A: Camino sin salida 3"] = {
324502,
},
["Ola de baba"] = {
324506,
324511,
324513,
324667,
324740,
326242,
326243,
332865,
333420,
333421,
333422,
342771,
342772,
448506,
448570,
448613,
450132,
453036,
453037,
453068,
453069,
},
["[DNT] Summon: Famu the Infinite"] = {
324507,
324508,
},
["Marcha prensil"] = {
324509,
324510,
324512,
324517,
},
["Potenciación de hueso inscrito con runas"] = {
324516,
},
["Té de sombras vivientes"] = {
324521,
},
["Pisotón de plaga"] = {
324527,
331236,
333424,
333425,
333426,
446477,
459022,
459024,
},
["Ping Scout"] = {
324529,
},
["A: Grupo 4"] = {
324530,
},
["[DNT] Brazier Visual 01"] = {
324531,
},
["A: Grupo 5"] = {
324532,
},
["[DNT] Brazier Visual 02"] = {
324533,
},
["Death Elemental Cosmetics"] = {
324534,
},
["Penitencia a la hora del té"] = {
324535,
340612,
346526,
346527,
346584,
346802,
},
["Brillaveloces en hilos"] = {
324537,
324551,
330812,
343958,
359105,
},
["A: Camino sin salida 4"] = {
324538,
},
["En un reto"] = {
324539,
},
["Flechas de ánima"] = {
324541,
},
["[DNT] Beam"] = {
324543,
},
["Interact (Fade to Black and Summon) [DNT]"] = {
324544,
324570,
324580,
324585,
333407,
},
["Vincular Calculín Renal"] = {
324545,
324559,
},
["Cancelar brillaveloces"] = {
324546,
},
["Investigando área"] = {
324548,
324633,
},
["Summon Lost Sybille [DNT]"] = {
324550,
},
["A: Camino sin salida 5"] = {
324552,
},
["A: Fin"] = {
324553,
},
["Historia de Sybille, la perdida"] = {
324554,
},
["Reverse Cast: Lost Sybille Ride [DNT]"] = {
324555,
},
["Credit - Dredger 1 (Cob)  Questioned Credit  [DNT]"] = {
324556,
},
["Teleport to Mad Duke's Parlor [DNT]"] = {
324558,
},
["Credit - Dredger 2 (Dob)  Questioned Credit  [DNT]"] = {
324560,
},
["Credit - Dredger 3 (Slob)  Questioned Credit  [DNT]"] = {
324561,
},
["Ánima en cascada"] = {
324563,
324564,
324565,
324566,
324643,
324646,
324647,
324648,
},
["Summon Theotar [DNT]"] = {
324571,
},
["Reverse Cast: Theotar Ride [DNT]"] = {
324572,
},
["Historia de Theotar"] = {
324573,
},
["Historia de Vulca"] = {
324576,
},
["Reverse Cast: Vulca Ride [DNT]"] = {
324577,
},
["Hechizo de principiante"] = {
324578,
},
["La historia de Gubín y Tubín"] = {
324582,
347809,
},
["Reverse Cast: Tubbins Ride [DNT]"] = {
324583,
},
["Comprobación de objetivo de reto"] = {
324588,
},
["Conversación - Iniciar introducción de calabozo"] = {
324590,
},
["Desempolvando la tetera de la suerte"] = {
324591,
},
["AICast: Find Teapot [DNT]"] = {
324592,
},
["A Oribos"] = {
324594,
351237,
},
["Sosteniendo cincel + Joyería (Sentado)"] = {
324597,
},
["Estado cinéreo"] = {
324598,
},
["Drinking Tea With Parasol (Sitting) [DNT]"] = {
324602,
},
["Vientos cinéreos"] = {
324603,
},
["Drinking Two Teas (Sitting) [DNT]"] = {
324606,
},
["Resguardo abrasador"] = {
324607,
},
["Pisotón cargado"] = {
324608,
425149,
},
["Animar arma"] = {
324609,
},
["Ánima infundida"] = {
324623,
346390,
},
["Plantar semilla de alma"] = {
324625,
},
["Liberando espíritu restaurado"] = {
324626,
},
["Check: Skip to Start 2 Location [DNT]"] = {
324628,
347702,
},
["[DNT] Kill Credit: Activate Extractor"] = {
324630,
},
["Llamado vigorizante"] = {
324634,
324636,
324638,
},
["Obligado a servir"] = {
324639,
},
["Sacar parasol"] = {
324640,
},
["AICast: Find Parasol [DNT]"] = {
324641,
},
["Has Tools [DNT]"] = {
324642,
},
["[DNT] Expel Anima"] = {
324644,
},
["[DNT] Broker Chain on Cage"] = {
324645,
},
["Levantar parasol"] = {
324651,
},
["Plaga debilitadora"] = {
324652,
331238,
446475,
},
["Invocar Dechado de la humildad"] = {
324653,
},
["[DNT] Test Sound Anima Bastion Bolt Heavy"] = {
324654,
},
["[DNT] Kneel Stun"] = {
324655,
},
["Descarga de locura"] = {
324657,
},
["[DNT] Ruiner Smash"] = {
324658,
},
["Flecha de ánima"] = {
324661,
324664,
},
["Plasma ionizado"] = {
324662,
},
["El descenso del duque"] = {
324666,
},
["[DNT] Combat Tracker"] = {
324668,
376809,
},
["Taza de té"] = {
324669,
},
["Explosión arcóntica"] = {
324670,
324671,
324705,
},
["Salir del escenario"] = {
324672,
},
["Ping Ghost"] = {
324673,
},
["Parasol - Venthyr Male [DNT]"] = {
324676,
},
["Summon: Venthyr Loc 1 [DNT]"] = {
324677,
},
["Summon: Venthyr Loc 2 [DNT]"] = {
324678,
},
["Force Cast: Ambushers [DNT]"] = {
324679,
324828,
},
["Corrupción - Ímpetu mortal 1"] = {
324680,
},
["Llevar bellota de ánima"] = {
324681,
},
["Sed de semillas"] = {
324684,
},
["Invocar bellota de ánima"] = {
324685,
},
["Marcar petronato"] = {
324686,
},
["Portamorta"] = {
324690,
324698,
324702,
324729,
326960,
334644,
334944,
},
["Torrente de cenizas"] = {
324691,
324692,
358625,
},
["Prueba de sortija de ánima"] = {
324700,
},
["Parpadeo"] = {
324701,
345339,
441762,
1255530,
1255531,
1255533,
1255550,
1255556,
1269039,
1269222,
1271951,
1272852,
1291873,
},
["Esencia de Zrali - Disolver"] = {
324703,
},
["Puerta de celda"] = {
324704,
324769,
324820,
329469,
},
["Zrali Cosmetic Dissolve"] = {
324707,
},
["Hold Tea - Venthyr [DNT]"] = {
324710,
325899,
},
["AICast: Find Toolkit [DNT]"] = {
324715,
},
["Inspeccionando herramientas de cristalero"] = {
324716,
},
["Bendición de resto de alma"] = {
324717,
},
["Disparador del salvador de almas"] = {
324720,
},
["Trituración de fragmentos"] = {
324722,
},
["Revelador de pista"] = {
324723,
331482,
331517,
},
["Nova profana"] = {
324724,
337069,
344467,
344481,
344482,
344483,
344484,
344485,
347788,
},
["Ardenweald - Garden - Tutorial - Abandon"] = {
324726,
},
["Base de pista"] = {
324727,
},
["Aura del defensor"] = {
324736,
},
["Invocar auxiliar"] = {
324739,
328519,
329312,
332574,
341232,
341233,
341297,
341299,
345837,
},
["Teletransporte de la Arconte"] = {
324741,
},
["Activador de Enfurecer"] = {
324742,
},
["Entregar ampolla"] = {
324743,
324792,
325806,
325809,
325838,
325841,
},
["Sombras oscuras"] = {
324745,
},
["Celestial Guidance - Proc (DNT)"] = {
324747,
},
["Carry Tray [DNT]"] = {
324749,
},
["Invocar a Huesucho"] = {
324751,
324752,
},
["Mentecatos"] = {
324754,
},
["Cofre del tesoro"] = {
324756,
},
["Golpe tajante"] = {
324758,
325163,
},
["Transferir ánima"] = {
324759,
324760,
328858,
350762,
},
["Manifestación de la avaricia"] = {
324761,
324763,
},
["Informe de campo de Bosque del Ocaso"] = {
324764,
},
["Informe de campo de Crestagrana"] = {
324765,
},
["Informe de campo de Elwynn"] = {
324766,
},
["Transformación en bellota"] = {
324767,
344527,
358856,
},
["Faro fúngico"] = {
324770,
},
["Soltar cofre del tesoro"] = {
324771,
324774,
},
["Estadísticas eternas"] = {
324773,
},
["Apesadumbrado por la Luz"] = {
324775,
},
["Revestimiento de cardón"] = {
324776,
},
["Potenciado por las sombras"] = {
324777,
},
["Jabalí comiendo"] = {
324778,
},
["Ardenweald - Jardín - Tutorial - Abandonar fase 3"] = {
324780,
},
["Llevar vaina"] = {
324782,
},
["Ardenweald - Jardín - Tutorial - Abandonar fase 4"] = {
324783,
},
["Ardenweald - Jardín - Tutorial - Abandonar fase 5"] = {
324784,
},
["Discurso inspiracional"] = {
324785,
351979,
},
["Arrojar cajón"] = {
324786,
430535,
430537,
430542,
430543,
},
["Hermanos azotadores"] = {
324790,
324794,
351989,
351991,
},
["Carry Bottle [DNT]"] = {
324791,
},
["Match Target's Facing [DNT]"] = {
324793,
337591,
337596,
},
["Pistola de pegote"] = {
324796,
},
["Sifón necrótico"] = {
324797,
},
["Time Lost [DNT]"] = {
324801,
},
["Tracking Spell [DNT]"] = {
324802,
324805,
325008,
325102,
342493,
342530,
342653,
},
["Vendor Access [DNT]"] = {
324803,
},
["Ritual de expiación"] = {
324804,
},
["Mission Access [DNT]"] = {
324806,
},
["Dismiss [DNT]"] = {
324807,
325422,
358931,
358933,
},
["Status: 0% Time [DNT]"] = {
324808,
},
["Status: 25% Time [DNT]"] = {
324809,
},
["Status: 50% Time [DNT]"] = {
324810,
},
["Status: 75% Time [DNT]"] = {
324811,
},
["[DNT] Ping Kyrian to follow Alexandros"] = {
324815,
},
["Punch Repeatedly [DNT]"] = {
324817,
351990,
},
["Cancel: Punch Repeatedly [DNT]"] = {
324818,
},
["Sacude el candado"] = {
324819,
},
["Flecha del aspirante"] = {
324821,
326099,
},
["Arco del aspirante"] = {
324822,
},
["[DNT] Flag: Bridge Crossed"] = {
324823,
},
["[DNT] Summon Darion"] = {
324826,
324827,
325479,
327516,
333606,
333657,
},
["Summon: Ghoul Loc 1 [DNT]"] = {
324829,
},
["Summon: Ghoul Loc 2 [DNT]"] = {
324830,
},
["Deformado por la Luz"] = {
324832,
},
["Caminata de huesos"] = {
324833,
},
["Quemado por la Luz"] = {
324834,
},
["Corrupción - Ímpetu mortal 2"] = {
324837,
},
["[DNT] Ping Xandria and Draka to Chat"] = {
324838,
},
["Corrupción - Ímpetu mortal 3"] = {
324839,
},
["Descomposición necrótica"] = {
324840,
324841,
395937,
395938,
},
["[DNT] Body Backpack"] = {
324843,
},
["Salpicón monstruoso"] = {
324844,
},
["Corrupción - Vacío resonante 3"] = {
324845,
},
["Corrupción - Vacío resonante 2"] = {
324848,
},
["Corrupción - Vacío resonante 1"] = {
324850,
},
["Corrupción - Expeditivo 3"] = {
324851,
},
["Corrupción - Expeditivo 2"] = {
324852,
},
["Corrupción - Expeditivo 1"] = {
324853,
},
["Corrupción - Atravesar 3"] = {
324854,
},
["Alma vulnerable"] = {
324855,
324971,
},
["Corrupción - Atravesar 2"] = {
324856,
},
["Corrupción - Atravesar 1"] = {
324857,
},
["Corrupción - Maestro experto 3"] = {
324858,
},
["Enredo de cardón"] = {
324859,
},
["Corrupción - Maestro experto 2"] = {
324860,
},
["Corrupción - Maestro experto 1"] = {
324861,
},
["Corrupción - Versátil 1"] = {
324862,
},
["Visión del futuro"] = {
324863,
324876,
347818,
347820,
},
["Corrupción - Versátil 2"] = {
324864,
},
["Corrupción - Versátil 3"] = {
324865,
},
["Corrupción - Severidad 1"] = {
324866,
},
["Corrupción - Severidad 2"] = {
324868,
},
["Corrupción - Severidad 3"] = {
324870,
},
["Contención de ánima"] = {
324871,
},
["Activador de la general"] = {
324873,
},
["Corrupción - Evasivo 3"] = {
324874,
},
["Corrupción - Evasivo 2"] = {
324875,
},
["Corrupción - Succionador 1"] = {
324877,
},
["Eliminar acumulación"] = {
324878,
398387,
},
["Corrupción - Succionador 2"] = {
324879,
},
["Corrupción - Succionador 3"] = {
324880,
},
["Corrupción - Atisbo de claridad"] = {
324881,
},
["Corrupción - Ritual del Vacío 1"] = {
324882,
},
["Corrupción - Ritual del Vacío 2"] = {
324884,
},
["Corrupción - Ritual del Vacío 3"] = {
324885,
},
["Corrupción - Extremidad retorcida 1"] = {
324886,
},
["Corrupción - Extremidad retorcida 2"] = {
324887,
},
["Corrupción - Extremidad retorcida 3"] = {
324888,
},
["Corrupción - Estrellas infinitas 1"] = {
324889,
},
["Corrupción - Estrellas infinitas 2"] = {
324890,
},
["Corrupción - Estrellas infinitas 3"] = {
324891,
},
["Corrupción - Vitalidad impetuosa 1"] = {
324892,
},
["Corrupción - Vitalidad impetuosa 2"] = {
324893,
},
["Corrupción - Vitalidad impetuosa 3"] = {
324894,
},
["Corrupción - Evasivo 1"] = {
324895,
},
["Corrupción - Aceleración de pulso 1"] = {
324896,
},
["Corrupción - Aceleración de pulso 2"] = {
324897,
},
["Corrupción - Aceleración de pulso 3"] = {
324898,
},
["Corrupción - Mente aguda 1"] = {
324899,
},
["Corrupción - Mente aguda 2"] = {
324900,
},
["Corrupción - Mente aguda 3"] = {
324901,
},
["Corrupción - Herida sangrante"] = {
324902,
},
["Corrupción - Verdad inefable 1"] = {
324903,
},
["Corrupción - Verdad inefable 2"] = {
324904,
},
["Corrupción - Devastación crepuscular 1"] = {
324905,
},
["Corrupción - Devastación crepuscular 2"] = {
324906,
},
["Corrupción - Devastación crepuscular 3"] = {
324907,
},
["Arremetida de estampida"] = {
324908,
324910,
324911,
324912,
324913,
331909,
332798,
386656,
386657,
386658,
400428,
419409,
419410,
419411,
419412,
420935,
420938,
448942,
448944,
448946,
448949,
1321951,
1321956,
1321962,
},
["Vapuleo furioso"] = {
324909,
324922,
337683,
340818,
340819,
},
["Nutrir el bosque"] = {
324914,
},
["Enviar evento - Ta'eran"] = {
324916,
},
["Arrojar pegote"] = {
324920,
453129,
453130,
473918,
473921,
473923,
473933,
},
["Ráfaga de zarzas"] = {
324923,
325006,
325027,
341895,
341896,
341898,
426587,
1234743,
},
["[DNT] Summon Spell Focus"] = {
324925,
324942,
},
["Crédito por muerte solo para jugador"] = {
324926,
343077,
344507,
344510,
346810,
346814,
},
["Reproducir RTC: Lazo de alma con Mikanikos"] = {
324927,
},
["Voluntad de Lysonia"] = {
324929,
},
["Llevar materias primas"] = {
324930,
},
["Comenzar conversación privada"] = {
324931,
324934,
324935,
324936,
324938,
324939,
324940,
324941,
324943,
324944,
324945,
324949,
324950,
324951,
324952,
324953,
348184,
348185,
348188,
},
["[DNT] Kill Credit: Raw Materials"] = {
324932,
},
["[DNT] Cancel Carry Aura"] = {
324933,
},
["Desempolvando"] = {
324937,
},
["[DNT] Summon Alluvium"] = {
324947,
},
["Extracción de médula ósea maldraxxi"] = {
324948,
},
["Breakable BarSweepStand"] = {
324954,
},
["Reflexionar"] = {
324955,
324956,
324959,
324960,
324963,
324964,
},
["[DNT] Sika Read Scroll"] = {
324957,
},
["[DNT] Mod Phase Shift : Cave Forge with Heirmir"] = {
324958,
},
["[DNT] Sophone Holds the Flame"] = {
324961,
},
["[DNT] Kill Credit: Creatures"] = {
324965,
324967,
324969,
},
["El estandarte del Primus."] = {
324966,
324968,
324970,
},
["Clon de sombras"] = {
324979,
325169,
325444,
325928,
326199,
326698,
331820,
332281,
347280,
},
["Buscar un catalizador"] = {
324981,
324985,
},
["Mordedura de Veloniebla"] = {
324986,
324987,
},
["Disparo adelantado: Cabeza"] = {
324992,
325033,
},
["Disparo adelantado: Brazo"] = {
324993,
325034,
},
["Disparo adelantado: Pierna"] = {
324994,
325036,
},
["Torghast"] = {
324995,
324996,
324999,
325007,
325044,
325045,
325047,
325049,
325050,
325051,
325053,
325054,
325055,
325623,
325625,
},
["Cuchillas de muchos ojos"] = {
325001,
325002,
},
["Drinking Tea (Sitting) [DNT]"] = {
325003,
450327,
},
["Depleted Essence"] = {
325011,
},
["Tiempo de reflexión"] = {
325012,
},
["Talent Access [DNT]"] = {
325014,
},
["Ardenweald - Garden - Tutorial - Phase 6 abandon"] = {
325017,
},
["Sitting [DNT]"] = {
325018,
},
["Minería de Shadowlands"] = {
325019,
},
["Nova ascendida"] = {
325020,
325041,
},
["Desgarro de Veloniebla"] = {
325021,
},
["Mandíbulas de piedra"] = {
325024,
329324,
},
["State FX"] = {
325026,
},
["Chakram de la muerte"] = {
325028,
325037,
325507,
325553,
335932,
361756,
440343,
},
["De la carne"] = {
325029,
},
["Ilusión débil"] = {
325035,
},
["Catalizador identificador"] = {
325039,
},
["Has elegido Rasganorte"] = {
325042,
},
["Salva de cuchillas"] = {
325056,
325057,
325058,
325074,
325082,
329103,
},
["Extraer pecados"] = {
325063,
326542,
},
["Pecados y sufrimiento"] = {
325064,
339615,
342288,
},
["Arremetida de los Cazadores salvajes"] = {
325065,
325296,
325303,
325304,
325305,
325321,
},
["Tácticas de los Cazadores salvajes"] = {
325066,
343594,
},
["Cuerno de los Cazadores salvajes"] = {
325067,
325268,
325270,
},
["Enfrenta a tus enemigos"] = {
325068,
325437,
372126,
372127,
},
["Técnicas de afilado vorkai"] = {
325072,
325485,
325486,
},
["Summon Warlord Grimaxe (DNT)"] = {
325075,
325076,
},
["Campeón en alza"] = {
325077,
334704,
},
["Luchando en la arena"] = {
325078,
},
["[DNT] Test Sound Anima Bastion Nova Heavy"] = {
325079,
},
["Marcar puntos de vuelo"] = {
325083,
325086,
},
["Ping Guardians: Go Away [DNT]"] = {
325088,
},
["Maintain Summon: Chitchat [DNT]"] = {
325089,
},
["Summon Chitchat [DNT]"] = {
325090,
},
["Chi purificado"] = {
325092,
},
["Abandonar bombardeo con Xandria"] = {
325096,
},
["Visual de la puerta ilusoria"] = {
325097,
},
["[DNT] Empower Pauldrons"] = {
325098,
},
["[DNT] Empower Pauldrons Visual"] = {
325100,
},
["Halagado"] = {
325101,
},
["Flattery Access [DNT]"] = {
325103,
},
["Hacer un cumplido"] = {
325104,
405857,
},
["Barra de energía de Hojaveneno"] = {
325105,
},
["[DNT] Gorger Stomp"] = {
325106,
},
["Summon Throg (DNT)"] = {
325107,
},
["Summon Throg - Combat Training (DNT)"] = {
325108,
},
["[DNT] Despawn Kleia"] = {
325110,
},
["Interact (Send Event) - Witherfall Ruins [DNT]"] = {
325111,
},
["Parasol robado"] = {
325112,
},
["[DNT] Abandon Quest"] = {
325113,
361681,
468976,
470481,
1223584,
1224559,
1224571,
1260509,
1260510,
},
["Emisión de ánima"] = {
325117,
339073,
339100,
},
["Transfusión profana"] = {
325118,
325203,
},
["Llama valiente"] = {
325119,
327131,
342543,
},
["Kill Credit: Find Parasol [DNT]"] = {
325120,
},
["[DNT] Ping: Crucible Complete"] = {
325123,
},
["AICast: Place Parasol [DNT]"] = {
325124,
},
["Horde Introduction (DNT)"] = {
325125,
},
["Staging Parasol Scene"] = {
325126,
},
["Invocar devorador de almas"] = {
325127,
325176,
347222,
},
["Halago"] = {
325129,
},
["En busca de un juego de herramientas"] = {
325132,
},
["AICast: Loot Crate [DNT]"] = {
325134,
},
["Mission Disabled [DNT]"] = {
325138,
},
["Restos de los kyrian"] = {
325141,
325152,
},
["Campanilla de unción"] = {
325142,
},
["Talent Visual [DNT]"] = {
325144,
325146,
},
["Abrir contenedor de ánima"] = {
325145,
},
["AICast: Place Toolkit [DNT]"] = {
325148,
},
["Colocando la caja de herramientas de Vulca"] = {
325149,
},
["Partes desentrañadas"] = {
325151,
},
["Lanzaseda"] = {
325154,
325155,
325637,
},
["AICast: Loot Teapot [DNT]"] = {
325156,
},
["Recolectando tetera abandonada"] = {
325157,
},
["Contener Goliath"] = {
325158,
},
["Reclutar dragador"] = {
325160,
},
["AICast: Place Teapot [DNT]"] = {
325161,
},
["Colocando la tetera de Tubín"] = {
325162,
},
["[DNT] Anima Barrier - Parallel to Ground"] = {
325167,
},
["Teleport to Finale Scenario [DNT]"] = {
325168,
},
["Asesino de colonia"] = {
325170,
332314,
},
["Escudo valiente"] = {
325171,
},
["Check: Skip to Start 3 Location [DNT]"] = {
325172,
},
["Check: Skip to Start 4 Location [DNT]"] = {
325173,
},
["Visual sombría de fantasma"] = {
325175,
},
["Llamas celestiales"] = {
325177,
325190,
1248716,
1263353,
1263641,
1263661,
1263667,
1316481,
1316482,
1316483,
1316484,
1316485,
},
["[DNT] Dummy - Nothing Happens"] = {
325178,
351618,
},
["Animar aterraciélago"] = {
325179,
325185,
325187,
},
["Summon Grimaxe - Combat Training (DNT)"] = {
325180,
325181,
},
["Golpe contusionador"] = {
325183,
},
["Ánima suelta"] = {
325184,
325186,
341130,
341136,
341183,
341230,
341249,
341285,
344136,
344137,
344138,
},
["Escudo desechado"] = {
325189,
325191,
328050,
328051,
328397,
},
["Invocar negociante"] = {
325192,
325193,
},
["Kill Credit - Freed Soul"] = {
325195,
},
["Invocar a Chi-Ji, la Grulla Roja"] = {
325197,
325211,
343818,
343820,
343821,
344035,
358522,
},
["Corteza"] = {
325204,
},
["Screen Effect: Bright Light [DNT]"] = {
325206,
},
["Screen Effect: Dark Spot [DNT]"] = {
325207,
},
["Brebaje de polvo de hueso"] = {
325216,
325217,
325218,
328296,
335937,
386274,
386275,
386276,
},
["Glifo de destrucción"] = {
325219,
325236,
325324,
325331,
325361,
},
["Clave caótica"] = {
325220,
},
["Curando heridas"] = {
325222,
342600,
},
["Inyección de ánima"] = {
325223,
325224,
},
["Ruptura de contenedor"] = {
325225,
327101,
327102,
},
["Detonación de ánima"] = {
325226,
349999,
},
["Salva de hojavenenos"] = {
325230,
},
["[DNT] Vision"] = {
325231,
358840,
},
["Disparo de ánima"] = {
325233,
},
["Tral'ruthen"] = {
325235,
},
["WAScrubbing 01 - Frágil (solo superior)"] = {
325237,
},
["Sosteniendo lápida"] = {
325239,
},
["Llevar montón de cajones (2)"] = {
325242,
},
["Llevar montón de cajones (3)"] = {
325244,
},
["Emboscada de las sombras"] = {
325245,
331818,
333353,
333442,
333443,
333444,
1272283,
},
["Llevando espora"] = {
325247,
},
["Prospección de Shadowlands"] = {
325248,
},
["Impacto terrestre"] = {
325250,
},
["Pecado de soberbia"] = {
325251,
},
["Faro de soberbia"] = {
325252,
},
["Ping Emeni Stitchyard"] = {
325253,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
