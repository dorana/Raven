local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esES" then return end

local spells = {
["Encapsulado"] = {
309660,
311222,
},
["Aliento de forja potenciado"] = {
309661,
309665,
309671,
},
["Activar opción adicional"] = {
309670,
},
["Regalo de las tormentas"] = {
309673,
309676,
309820,
},
["Tocar la flauta"] = {
309678,
317891,
333270,
338397,
339737,
345815,
},
["Psique desgarrada"] = {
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
["Mente ilustrada: Carga"] = {
309690,
},
["Marcar cualquier decisión tomada"] = {
309695,
321967,
},
["Rayo abrasador"] = {
309701,
},
["Revestimiento cáustico"] = {
309704,
309707,
},
["Ofrenda de madera de cilex"] = {
309710,
},
["Invocar a miliciano"] = {
309715,
},
["Liderar la carga"] = {
309716,
469780,
},
["Estatua de un Alaoscura"] = {
309722,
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
["Machaque furioso"] = {
309744,
385005,
387670,
},
["A la gruta"] = {
309750,
},
["Cancelar A la gruta"] = {
309751,
309753,
},
["Territorio peligroso"] = {
309754,
},
["¡En tierra!"] = {
309759,
},
["Cancelar Llevar vaina"] = {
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
["Vincularse al bicho"] = {
309773,
},
["Babeo vil"] = {
309775,
},
["Atraer a compostador"] = {
309778,
348365,
},
["Tótem de cebo para gormitos"] = {
309779,
329210,
},
["_JKL - Instant Cast"] = {
309787,
},
["Llevar barrica [duplicado de 306708]"] = {
309789,
},
["Fingir muerte permanente (flotando)"] = {
309800,
},
["Inscripción de Shadowlands"] = {
309804,
309805,
},
["Gormitos atraídos"] = {
309806,
},
["Flema de jade"] = {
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
["Perder a compostador"] = {
309814,
},
["Iniciar conversación / Marcar misión de rastreo"] = {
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
["Acometida de lobo"] = {
309844,
309845,
},
["Carga de salto de 5 m para ponerse delante/alejarse del objetivo"] = {
309863,
321003,
},
["Objetivo de retador de compostadores"] = {
309864,
309884,
309885,
},
["Beber leche"] = {
309868,
},
["Eclosión temprana"] = {
309870,
},
["Medicina de combate"] = {
309871,
},
["Entregar compostador"] = {
309873,
309878,
309879,
},
["Comprobación de salud periódica"] = {
309876,
},
["Erupción tumultuosa"] = {
309877,
},
["Dunmira recién nacida"] = {
309880,
309881,
},
["Agarre de N'Zoth"] = {
309886,
309889,
},
["Megahercio"] = {
309887,
},
["Ay mis circuitos: BULL-E"] = {
309891,
},
["Contendiente goliat"] = {
309892,
},
["Efecto de portal: Torghast"] = {
309907,
},
["Ánima sobrecogedora"] = {
309908,
328010,
341142,
341209,
341262,
348195,
},
["Avizor de relámpagos"] = {
309938,
309962,
309964,
309966,
},
["Ojo de N'Zoth"] = {
309961,
311454,
},
["Puerta de escape"] = {
309963,
321335,
},
["Forzar cristal de mando"] = {
309967,
},
["Alivio de ánima"] = {
309968,
346240,
346241,
},
["Humo y fuego"] = {
309969,
},
["Cancelar sigilo"] = {
309972,
},
["Invocar a la conservadora"] = {
309973,
},
["Invocar a Devahia"] = {
309974,
},
["Invocar a Tenaval"] = {
309975,
},
["Rescate de venthyr"] = {
309976,
},
["Alkorn recién nacido"] = {
309979,
309981,
},
["Hoja de Danza de las Sombras"] = {
309982,
309986,
309987,
309992,
},
["Engullir energía"] = {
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
["Aureola del Vacío"] = {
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
["Máscara ignota del puente quemado"] = {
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
["Conversación de acercamiento"] = {
310014,
311770,
},
["Vínculos cargados"] = {
310018,
310019,
310021,
310022,
},
["Escala de vínculos cargados"] = {
310020,
},
["Transformación fulgurante"] = {
310026,
310037,
310039,
310041,
329418,
342082,
342830,
},
["Recogida de cápsula"] = {
310029,
},
["Amanecer"] = {
310031,
414170,
414176,
},
["Embate furioso"] = {
310032,
310033,
310103,
310104,
361204,
361208,
361209,
361288,
361327,
456714,
},
["Controlador de condumio viviente"] = {
310035,
},
["Jinete de arañas"] = {
310038,
},
["Estallido tumultuoso"] = {
310042,
},
["Invocar a Pistón"] = {
310050,
},
["Tejer madera"] = {
310052,
},
["Invocar guardián del Vacío"] = {
310055,
},
["Controlar ensamblaje"] = {
310056,
322259,
322273,
322440,
},
["Llevar vaina vacía"] = {
310058,
},
["Cancelar Llevar vaina vacía"] = {
310059,
},
["Toquecito"] = {
310063,
310072,
395021,
417930,
422595,
422668,
422669,
},
["Llevar a Cazavientos"] = {
310067,
},
["Retraso de castigo sin tanques"] = {
310070,
},
["Objetos exóticos"] = {
310071,
},
["Agarre mental"] = {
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
["Cancelar área de efecto de Despertado por el Vacío"] = {
310074,
},
["Aura de bloqueo de despertado por el Vacío"] = {
310075,
},
["Marcar compostador dócil"] = {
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
["Obtener beneficio: más 10"] = {
310084,
},
["Obtener beneficio: más 5"] = {
310086,
},
["Obtener beneficio: más 20"] = {
310087,
},
["Obtener beneficio: más 30"] = {
310088,
},
["Obtener beneficio: más 200"] = {
310089,
},
["Limpieza de Cazavientos"] = {
310096,
},
["Perro ausente"] = {
310097,
},
["Invocar cambiante"] = {
310098,
310100,
310101,
310102,
310111,
},
["Rama gorm"] = {
310105,
311721,
333840,
},
["Bomba de portal"] = {
310106,
},
["Mantener banda Aceleracubos"] = {
310108,
},
["Salir de fase del Vacío alfa"] = {
310122,
},
["Invocar cápsula"] = {
310123,
},
["Abandonar área de cápsula"] = {
310125,
},
["Caparazón psíquico"] = {
310126,
314585,
314621,
},
["Odio eterno"] = {
310128,
310130,
310131,
},
["Zona de descarga de cápsula"] = {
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
["Aura de perro ausente"] = {
310139,
},
["Forma de alma"] = {
310143,
367286,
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
441759,
441764,
441765,
},
["\"Hacia Tirna Vaal\" - Conversación al llegar"] = {
310144,
},
["Combinar runas: Fácil"] = {
310145,
},
["Combinar runas: Normal"] = {
310147,
},
["Combinar runas: Difícil"] = {
310148,
},
["Combinar runas: Más difícil"] = {
310149,
},
["Combinar runas: Dificilísimo"] = {
310150,
},
["Combinar runas: Victoria"] = {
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
["Detección de baba"] = {
310161,
313054,
},
["Manifestación del miedo"] = {
310180,
},
["Angustia espeluznante"] = {
310184,
313224,
},
["Marcar misión de rastreo: Dunmira salvada"] = {
310187,
},
["Marcar misión de rastreo: Alkorn salvado"] = {
310188,
},
["Fuerza humilde"] = {
310193,
},
["Buscar en los escombros"] = {
310194,
},
["Transporte de cápsula"] = {
310199,
},
["Teletransporte reflejado a: Criptas de la catedral (a la casa)"] = {
310200,
},
["Tiempo de barril"] = {
310201,
},
["Cavar túnel de escape"] = {
310202,
},
["Barril de la diversión"] = {
310209,
},
["Memorama"] = {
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
["Nivel 01: Victoria"] = {
310213,
},
["Nivel 02: Victoria"] = {
310214,
},
["Nivel 03: Victoria"] = {
310215,
},
["Nivel 04: Victoria"] = {
310216,
},
["Nivel 05: Victoria"] = {
310217,
},
["Flor Aguahonda"] = {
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
["Bocanada de terror"] = {
310239,
},
["Cazar al inquisidor Sorin"] = {
310240,
},
["Obtener beneficio: más 100"] = {
310242,
},
["Obtener beneficio: más 50"] = {
310243,
},
["Agarre de vacío"] = {
310246,
310247,
313280,
313291,
},
["Leer piedra del pecado del inquisidor Sorin"] = {
310248,
},
["Recolectar ánima"] = {
310249,
},
["Exterior"] = {
310250,
},
["Susurrar a Xennir"] = {
310252,
},
["Obtener beneficio: mercancías viles recogidas"] = {
310253,
},
["Cazar al inquisidor Petre"] = {
310256,
},
["Leer piedra del pecado del inquisidor Petre"] = {
310259,
},
["Cazar a la inquisidora Otilia"] = {
310261,
},
["Leer piedra del pecado de la inquisidora Otilia"] = {
310264,
},
["Cazar al inquisidor Traian"] = {
310266,
},
["Leer piedra del pecado del inquisidor Traian"] = {
310269,
},
["Mirada desconcertante"] = {
310271,
},
["Cazar a la alta inquisidora Gabi"] = {
310272,
},
["Leer piedra del pecado de la alta inquisidora Gabi"] = {
310275,
},
["Semilla volátil"] = {
310277,
},
["Cazar a la alta inquisidora Radu"] = {
310278,
},
["Leer piedra del pecado de la alta inquisidora Radu"] = {
310281,
},
["Cazar a la alta inquisidora Magda"] = {
310283,
},
["Leer piedra del pecado de la alta inquisidora Magda"] = {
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
["Cazar al alto inquisidor Dacian"] = {
310290,
},
["Leer piedra del pecado del alto inquisidor Dacian"] = {
310293,
},
["Cazar al gran inquisidor Nicu"] = {
310295,
},
["Leer piedra del pecado del gran inquisidor Nicu"] = {
310300,
},
["Cazar a la gran inquisidora Aurica"] = {
310303,
},
["Leer piedra del pecado de la gran inquisidora Aurica"] = {
310306,
},
["Vulnerabilidad volátil"] = {
310309,
},
["Arrastrar alma"] = {
310312,
},
["Conversación - Lente de descifrado"] = {
310313,
},
["Conversación - Trampilla con runas"] = {
310316,
},
["Amenaza de paso de Wekemara"] = {
310317,
},
["Conversación - Códice de imposibilidades"] = {
310318,
},
["Mirada del Corruptor"] = {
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
["Visual de seguridad sorteada"] = {
310328,
},
["Colisión entrópica"] = {
310329,
310348,
},
["Mirada del Vacío"] = {
310331,
310332,
310333,
310540,
},
["Disfraz de D'yet"] = {
310336,
310338,
310339,
},
["Hasta arriba de cabezas"] = {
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
["Murmullos de demencia"] = {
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
["Inmunidad del inquisidor"] = {
310364,
},
["Pulverización de ácido"] = {
310385,
325782,
330647,
1227495,
1307485,
1307496,
1307497,
1307500,
1307503,
1307504,
1307506,
1307507,
},
["Sacrificio a N'Zoth"] = {
310397,
},
["Listo para el sacrificio"] = {
310400,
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
["Solidificar"] = {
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
["Inversión: Corto de vista"] = {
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
["Inversión: Pies agostados"] = {
310462,
},
["Tamaño de hada"] = {
310466,
},
["Tamaño de hada - Cancelar"] = {
310467,
},
["Miasma del Vacío"] = {
310478,
310499,
},
["Vigilia salvadora"] = {
310479,
},
["Granada cascanueces"] = {
310484,
321269,
321271,
},
["Mina terrestre de las Sombras"] = {
310485,
321278,
321283,
321346,
},
["Lanzador de boleadoras bomba"] = {
310486,
},
["Botas de redistribución de inercia"] = {
310490,
322227,
322231,
330914,
},
["Cañón codificador gravimétrico"] = {
310492,
321635,
341717,
},
["7R4MP4 D3 4LM45"] = {
310493,
330338,
330609,
343987,
},
["Cambio dimensional"] = {
310495,
321405,
321422,
},
["Electrosalto"] = {
310496,
321419,
321425,
},
["Represalias de daño"] = {
310497,
321473,
321476,
321503,
},
["Lentes ectoplásmicas flexibles"] = {
310501,
},
["Lentes ectoplásmicas con toma de tierra"] = {
310504,
},
["Lentes ectoplásmicas articuladas"] = {
310507,
},
["Lentes ectoplásmicas reforzadas"] = {
310509,
},
["Microcondensador necrostático"] = {
310513,
332979,
332992,
339564,
},
["Aceleradores hidrodinámicos"] = {
310515,
},
["Puñado de tornillos de laestrita"] = {
310522,
},
["Abrasivo de pulido poroso"] = {
310524,
},
["Muelle de espiral mortal"] = {
310525,
},
["Ensamblaje de engranaje sin fin"] = {
310526,
},
["Agrandador de objetivos óptico"] = {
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
["Generador de agujeros de gusano: Tierras Sombrías"] = {
310535,
},
["Inversor de fuerza vital de precisión"] = {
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
["Visión de haz"] = {
310554,
},
["Dañar a Dunmira"] = {
310559,
},
["Alkorn empeora"] = {
310560,
312863,
},
["Murmullos de traición"] = {
310561,
310563,
},
["Fulgor de Azeroth"] = {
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
["Acumulaciones de la anciana Dunmira"] = {
310566,
},
["Traicionado"] = {
310567,
},
["Llevar bandeja de aspirante"] = {
310568,
328840,
338429,
358517,
358539,
},
["Cancelar todas las auras de \"Equilibrio de la Naturaleza\""] = {
310572,
312822,
},
["Cancelar todas las auras de deterioro"] = {
310575,
},
["Subyugando"] = {
310586,
311775,
311848,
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
["Disfraz de abjurante"] = {
310616,
},
["Suelo tóxico"] = {
310619,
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
["Entra en comunión con Tirna Vaal"] = {
310624,
},
["Llevar pieza de ensamblaje"] = {
310630,
312488,
312589,
319398,
319399,
},
["Llevar bandeja de aspirante con bobina"] = {
310632,
},
["Llevar tela"] = {
310634,
},
["Calor de la forja"] = {
310638,
},
["Oleada de ánima"] = {
310639,
323373,
331997,
},
["Añadir combustible"] = {
310646,
},
["Abrir respiradero"] = {
310647,
},
["Aireando"] = {
310648,
},
["Airear"] = {
310649,
},
["Invocar escarabajos"] = {
310654,
},
["Animar al primigenio Alkorn"] = {
310655,
},
["Animar a la anciana Dunmira"] = {
310658,
},
["Cebo de lenguado perdido"] = {
310663,
331688,
},
["Cebo de serviola iridiscente"] = {
310664,
331692,
},
["Cebo de lucio platabranquia"] = {
310665,
331690,
},
["Cebo de macabijo marcado"] = {
310666,
331695,
},
["Cebo de piraña espinosa"] = {
310667,
331699,
},
["Cebo de thade elisio"] = {
310668,
331698,
},
["Caña de pescar aureolada"] = {
310669,
},
["Caña de especulador - aura de cebo"] = {
310674,
},
["Pesca de Shadowlands"] = {
310675,
310676,
},
["Espolvorear polvo de hada"] = {
310677,
},
["Faja de cráneos"] = {
310679,
},
["Mantenerse inmóvil"] = {
310687,
},
["Reversión depravada"] = {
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
},
["Llevar bandeja de aspirante con orbe de ánima"] = {
310702,
},
["Exterminio de élite"] = {
310720,
312456,
472241,
1215782,
1215783,
},
["Bendición humilde"] = {
310722,
},
["Arrebatar ánima"] = {
310724,
},
["Ver recuerdo"] = {
310743,
315330,
},
["El maestro de las mentiras"] = {
310747,
},
["Mercancías viles"] = {
310751,
310759,
},
["Teletransporte a: Durotar"] = {
310752,
},
["Llevar pergaminos en bandeja"] = {
310757,
},
["Vial de baba cáustica"] = {
310763,
},
["Cosecha depravada"] = {
310765,
327016,
},
["Llamada a las profundidades"] = {
310766,
},
["Invocar artefacto antiguo"] = {
310767,
},
["Disfraz disponible"] = {
310774,
},
["Prototipo"] = {
310776,
317127,
317251,
319084,
319097,
319335,
332149,
333718,
348550,
348670,
348671,
},
["Estatua de un natopiedra"] = {
310782,
310978,
319098,
329351,
},
["Estado fantasmal V2 (azul con alfa)"] = {
310785,
},
["Aura de reflejo exacto"] = {
310787,
},
["Sangre bombeante"] = {
310788,
310793,
319005,
319006,
},
["Paciencia de Andira"] = {
310805,
328074,
},
["El juego ha comenzado"] = {
310812,
},
["¡No me divierto contigo!"] = {
310813,
},
["Dar conversación"] = {
310816,
},
["Respuesta adecuada"] = {
310820,
},
["Reactor de chispa"] = {
310827,
},
["Golpe desorientador"] = {
310830,
},
["Daga oscurecida"] = {
310834,
},
["Armas cargadas"] = {
310835,
},
["Abanico de cuchillos de las Sombras"] = {
310836,
},
["Marcar trampa de Vacío"] = {
310837,
},
["Réquiem de las profundidades"] = {
310839,
310840,
},
["Punición oscura"] = {
310845,
},
["Aro de nubes vertical"] = {
310850,
},
["Invocar fauno"] = {
310854,
310867,
313367,
313368,
},
["Invocar lobo fantasmal"] = {
310855,
310868,
},
["Transporte de bobina"] = {
310857,
},
["Vestimentas rituales kyrianas"] = {
310863,
314669,
},
["Campana tocada"] = {
310864,
},
["Sandalias de tela velada"] = {
310869,
},
["Toga de tela velada"] = {
310870,
},
["Manteo de tela velada"] = {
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
["Manteo de velo lúgubre"] = {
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
["Borceguíes de encaje sombrío"] = {
310896,
},
["Guerrera de encaje sombrío"] = {
310897,
},
["Capa de encaje sombrío"] = {
310898,
},
["Manijas de encaje sombrío"] = {
310899,
},
["Capucha de encaje sombrío"] = {
310900,
},
["Calzas de encaje sombrío"] = {
310901,
},
["Manto de encaje sombrío"] = {
310902,
},
["Cordón de encaje sombrío"] = {
310903,
},
["Puños de encaje sombrío"] = {
310904,
},
["Venda de tela velada pesada"] = {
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
["Fingir muerte permanente (atado, sentado)"] = {
310955,
},
["Anular mostrar energía"] = {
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
["Atisbo de locura"] = {
310960,
},
["Despertar con éter"] = {
310974,
310975,
},
["Vomitivo"] = {
310979,
},
["Cosas aleatorias de Las Fauces"] = {
310981,
310982,
},
["Invocar conejo centinela"] = {
310983,
311297,
},
["Haz rastreador"] = {
310985,
311299,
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
["Quedarte aquí"] = {
310990,
1269335,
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
["Trampa con cesta activada"] = {
310998,
311771,
},
["Invocar a Wig'nit"] = {
310999,
311006,
323307,
323308,
},
["Llevar reliquias y arrodillarse"] = {
311001,
},
["Llevar tetera"] = {
311008,
},
["Llevar blandón (con prelanzamiento de trabajo)"] = {
311009,
},
["Erupción monstruosa"] = {
311014,
311015,
311016,
},
["Invocar ardilla espiritual"] = {
311022,
311024,
328233,
},
["Ataque de D'yet"] = {
311026,
},
["Doctor de peste"] = {
311033,
},
["Gratitud tácita"] = {
311035,
},
["Efectos de punto de victorias de la Horda"] = {
311040,
},
["Llevar a la locura"] = {
311041,
},
["Invocar espíritu de nutria"] = {
311047,
311048,
},
["Baño"] = {
311049,
314756,
},
["Avería"] = {
311050,
311247,
375048,
443900,
455177,
455182,
456612,
456614,
466863,
467343,
1214694,
},
["Efectos de punto de victorias de la Alianza"] = {
311051,
},
["Defensa firme"] = {
311052,
311073,
},
["Llegar"] = {
311053,
},
["Invocar espíritu felino"] = {
311055,
311056,
},
["Cubierto de polvo de centella"] = {
311058,
},
["Invocar espíritu de búho"] = {
311059,
311060,
},
["Inspeccionar cesta"] = {
311062,
},
["Introspección profunda"] = {
311068,
311077,
311079,
},
["Carga enloquecida"] = {
311074,
311081,
311084,
},
["Enterrado"] = {
311080,
464851,
1213885,
1285935,
},
["Kyriano"] = {
311083,
321076,
341774,
},
["Claridad sobrecogedora"] = {
311085,
},
["Cancel and Cleanup conversations [DNT]"] = {
311087,
},
["Enterrar gorm"] = {
311088,
},
["Controlador de cúpula"] = {
311089,
318797,
318800,
},
["Vacío en condensación"] = {
311091,
311097,
311098,
},
["Adhesión a la pared"] = {
311096,
312354,
},
["Cancelar Enterrar gorm"] = {
311100,
},
["Cancelar todas las invocaciones de espíritus"] = {
311101,
},
["Encajes delicados"] = {
311107,
},
["Conversación con Ammi"] = {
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
["Espíritu felino recién rescatado"] = {
311119,
},
["Espíritu de búho recién rescatado"] = {
311120,
},
["Jurarruna"] = {
311125,
},
["Corte del Invierno"] = {
311126,
},
["Salto del Pecado"] = {
311127,
},
["Energía calmante"] = {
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
362383,
364236,
364241,
},
["Gatamatos está cerca"] = {
311135,
311157,
347859,
},
["Inspeccionar atrapasueños"] = {
311136,
},
["Beneficio de ánima"] = {
311137,
},
["Regeneración de ánima"] = {
311138,
326540,
330775,
330937,
345563,
},
["Conversación de Cadence"] = {
311146,
},
["Conversación de grupo 1"] = {
311147,
},
["Aullido de tormenta"] = {
311148,
311149,
311155,
436420,
436421,
},
["Conversación de grupo 2"] = {
311150,
},
["Conversación de grupo 3"] = {
311151,
},
["Conversación de grupo 4"] = {
311152,
},
["Conversación de grupo 5"] = {
311153,
},
["Borrar elecciones"] = {
311154,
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
["Atisbo de infinidad"] = {
311176,
314118,
314125,
},
["Defensor de Torghast"] = {
311180,
},
["Teletransporte reflejado a: Torre de Redelav"] = {
311183,
},
["Aliento del moribundo"] = {
311185,
311186,
311187,
311188,
},
["Poderío elisio"] = {
311193,
357996,
364930,
},
["Llevar piedra del pecado 1"] = {
311196,
},
["Llévame a la Ciudad de Mecandria"] = {
311204,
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
["Teletransporte a: Banda de N'Zoth"] = {
311219,
},
["Teletransporte de máquina topo a Tragapenas (portal)"] = {
311220,
},
["Marcar invocaciones"] = {
311221,
312444,
314499,
322241,
364093,
386929,
386932,
},
["Anillo de purificación"] = {
311224,
311226,
},
["Teletransporte a: Wrathion"] = {
311227,
},
["Teletransporte a: Maut"] = {
311228,
},
["Confiscando..."] = {
311229,
},
["Teletransporte a: Profeta Skitra"] = {
311230,
},
["Orbe guía"] = {
311231,
},
["Teletransporte a: Ka'zir y Zek'tix"] = {
311232,
},
["Teletransporte a: Inquisidora oscura Xanesh"] = {
311233,
},
["Teletransporte a: Vexiona"] = {
311234,
},
["Teletransporte a: Shad'har el Insaciable"] = {
311235,
},
["Teletransporte a: Il'gynoth, Corrupción Renacida"] = {
311236,
},
["Teletransporte a: Ra Den el Arrasado"] = {
311237,
},
["Teletransporte a: Drest'agath"] = {
311238,
},
["Teletransporte a: Caparazón de N'Zoth"] = {
311239,
},
["Teletransporte a: Mente de N'Zoth"] = {
311240,
},
["Huevos vivaces"] = {
311242,
},
["Desaparición de invocaciones de Orbe guía"] = {
311244,
},
["Gracia de Kalisthene"] = {
311245,
},
["Vial de autopreservación"] = {
311248,
},
["Placeholder: Facultad de pacto"] = {
311251,
},
["Ánima drenada"] = {
311253,
311298,
319895,
},
["Muerte de Cabezabobina"] = {
311254,
},
["Eclosionar huevos"] = {
311255,
1289206,
},
["Invocación de las profundidades"] = {
311266,
},
["Certificado de explorador"] = {
311270,
},
["Lanzar poder"] = {
311271,
},
["Recoger poder"] = {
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
["Llevar barrica de ánima"] = {
311278,
311286,
},
["Desempolvar ánima"] = {
311281,
311282,
311283,
311284,
313090,
},
["Jenafur"] = {
311289,
},
["Abominación de Bastión"] = {
311290,
343929,
},
["Tótem de campana de vísperas"] = {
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
["Cola para Costa Oscura (heroica)"] = {
311301,
},
["Fuerza del celador"] = {
311308,
311309,
311310,
311311,
},
["Inversión: Perseguido por las Sombras"] = {
311312,
},
["Conversación: Sentándose"] = {
311319,
},
["Golpes finales"] = {
311320,
311321,
},
["Cuchilla maldita"] = {
311323,
},
["Patrones de tormento"] = {
311330,
311334,
311335,
311336,
311395,
},
["Cola para la Batalla de Costa Oscura heroica"] = {
311337,
311341,
},
["Visual cosmética"] = {
311345,
1225828,
},
["Transformación de can del averno"] = {
311346,
311347,
311350,
311352,
311356,
311357,
},
["Corona de flores de Gunn"] = {
311354,
},
["Entrar en fase del reino del Vacío"] = {
311358,
},
["Obteniendo la montura abeja"] = {
311359,
},
["Dar órdenes"] = {
311360,
},
["Toque del Corruptor"] = {
311367,
311401,
},
["Alineación paralela"] = {
311371,
311372,
},
["Emanaciones Crepusculares"] = {
311378,
311380,
},
["Vacío cortante"] = {
311382,
1266715,
1266718,
},
["Sincronizando..."] = {
311384,
},
["Lanzar polvo de nubepétalo"] = {
311385,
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
["Vertido"] = {
311394,
},
["Cable estático"] = {
311396,
},
["Floritura de hojas"] = {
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
["Códice del recién fallecido"] = {
311408,
},
["Contrato: Los Ascendidos"] = {
311409,
311458,
},
["Contrato: Cacería Salvaje"] = {
311410,
311459,
},
["Contrato: Ejército Inmortal"] = {
311411,
311460,
},
["Contrato: Corte de los Cosechadores"] = {
311412,
311457,
},
["Moler muertenflor a granel"] = {
311413,
},
["Moler antorcha de vigilia a granel"] = {
311414,
},
["Moler flor de viuda a granel"] = {
311415,
},
["Moler raizmédula a granel"] = {
311416,
},
["Moler gloria creciente a granel"] = {
311417,
},
["Moler sombranoche a granel"] = {
311418,
},
["Pliego de profanación de tumbas"] = {
311423,
311649,
311650,
},
["Naipe de la Luna Negra de Muerte"] = {
311441,
},
["Colección de Indómito"] = {
311444,
},
["Runa vantus: Alachilla"] = {
311445,
311500,
},
["Runa vantus: Destructor hambriento"] = {
311446,
311501,
},
["Runa vantus: Artificiero Xy'Mox"] = {
311447,
311502,
367123,
367124,
},
["Runa vantus: Salvación del Rey del Sol"] = {
311448,
311503,
},
["Runa vantus: Lady Inerva Venaoscura"] = {
311449,
311504,
},
["Runa vantus: El Consejo de Sangre"] = {
311450,
311505,
},
["Runa vantus: Puñolodo"] = {
311451,
311506,
},
["Runa vantus: Generales de la Legión Pétrea"] = {
311452,
311507,
},
["Runa vantus: Castillo de Nathria"] = {
311453,
311685,
},
["Explosión rugidora"] = {
311456,
},
["Pliego de fortaleza sobrenatural"] = {
311461,
},
["Pliego de gritos de batalla sobrenaturales"] = {
311462,
},
["Pliego de intelecto sobrenatural"] = {
311463,
},
["As de Putrescencia"] = {
311464,
},
["Dos de Putrescencia"] = {
311465,
},
["Tres de Putrescencia"] = {
311466,
},
["Cuatro de Putrescencia"] = {
311467,
},
["Cinco de Putrescencia"] = {
311468,
},
["Seis de Putrescencia"] = {
311469,
},
["Siete de Putrescencia"] = {
311470,
},
["Ocho de Putrescencia"] = {
311471,
},
["As de Reposo"] = {
311474,
},
["Dos de Reposo"] = {
311475,
},
["Tres de Reposo"] = {
311476,
},
["Cuatro de Reposo"] = {
311477,
},
["Cinco de Reposo"] = {
311478,
},
["Seis de Reposo"] = {
311479,
},
["Siete de Reposo"] = {
311480,
},
["Ocho de Reposo"] = {
311481,
},
["As de Voracidad"] = {
311483,
},
["Dos de Voracidad"] = {
311484,
},
["Tres de Voracidad"] = {
311485,
},
["Cuatro de Voracidad"] = {
311486,
},
["Cinco de Voracidad"] = {
311487,
},
["Seis de Voracidad"] = {
311488,
},
["Siete de Voracidad"] = {
311489,
},
["Ocho de Voracidad"] = {
311490,
},
["Celeridad voraz"] = {
311491,
},
["As de Indómito"] = {
311492,
},
["Dos de Indómito"] = {
311493,
},
["Tres de Indómito"] = {
311494,
},
["Cuatro de Indómito"] = {
311495,
},
["Cinco de Indómito"] = {
311496,
},
["Seis de Indómito"] = {
311497,
},
["Siete de Indómito"] = {
311498,
},
["Ocho de Indómito"] = {
311499,
},
["Ráfaga de sangre coagulada"] = {
311509,
},
["Invocar fantasmas"] = {
311511,
311515,
},
["Resucitación"] = {
311518,
},
["¡Dale al interruptor!"] = {
311519,
},
["Mirada de pesadilla"] = {
311520,
311522,
311523,
},
["Invocar MekkaT"] = {
311542,
},
["Blandir hacha"] = {
311549,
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
["Locura: Intención volátil"] = {
311557,
311560,
},
["Intención volátil"] = {
311558,
311631,
311638,
},
["Despertar a Mekkatorque"] = {
311573,
},
["Tajo monstruoso"] = {
311574,
},
["Órgano dañado"] = {
311577,
},
["Invitado"] = {
311578,
333385,
},
["Visual de acechador de orbe del Vacío"] = {
311591,
},
["Haz de orbe del Vacío"] = {
311592,
},
["Receptáculo de visiones horripilantes"] = {
311594,
311597,
311599,
313708,
313710,
},
["Visiones aglomeradas"] = {
311600,
},
["Engendro de Psychus"] = {
311609,
},
["Transformación de acechador del ojo de la mente"] = {
311610,
},
["Mostrar la necrópolis"] = {
311611,
323907,
},
["Elección de expansión - Alianza"] = {
311616,
},
["Lente de descifrado"] = {
311617,
311618,
311640,
},
["Teletransporte de ojo de la mente"] = {
311621,
},
["Torrente ardiente"] = {
311623,
311624,
311627,
},
["Colección de Reposo"] = {
311625,
333812,
},
["Crear colección de Indómito"] = {
311626,
},
["Crear colección de Voracidad"] = {
311628,
},
["Colección de Putrescencia"] = {
311629,
},
["Lanzar saco de monedas pesado"] = {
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
["Viento aterrador"] = {
311639,
1258174,
1260720,
},
["Piedra de hogar a la Tumba de Faol"] = {
311643,
},
["Insignia rajani"] = {
311646,
},
["Insignia del Acuerdo de Uldum"] = {
311647,
},
["Niebla enjambradora"] = {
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
["Tragado entero"] = {
311659,
},
["Llegada de matriarca gorm"] = {
311662,
},
["Invocar vuelo de dragón"] = {
311670,
397925,
},
["Babosa nacida de la plaga"] = {
311675,
311676,
312833,
},
["Ayuda de dragón"] = {
311677,
397924,
},
["Pergamino de teletransporte a El Nexo"] = {
311678,
},
["Jefe cultor - Acechador de arena"] = {
311679,
},
["Pergamino del Campamento de Tirisfal"] = {
311681,
},
["Ordenar búsqueda"] = {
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
["Guardián de runas"] = {
311683,
311693,
},
["Columna del guardián del alma"] = {
311688,
},
["Aguja del guardián del alma"] = {
311689,
},
["Catapultarse a los Claros de Tirisfal"] = {
311694,
311695,
},
["Instalar cristal de mando"] = {
311702,
},
["Pergamino de Castel Darrow"] = {
311703,
},
["Pergamino del Bosque del Ocaso"] = {
311704,
311709,
},
["Piedra de hogar a Bahía del Botín"] = {
311705,
},
["Instruyendo..."] = {
311710,
},
["Pergamino de Las Tierras Devastadas"] = {
311711,
311800,
},
["Pergamino del Bosque de Elwynn"] = {
311712,
},
["Peste modificada"] = {
311713,
},
["Tomar la ciudad"] = {
311718,
},
["Escolta fallida"] = {
311719,
},
["Residuos de peste"] = {
311723,
},
["Mención de honor del campo de batalla"] = {
311724,
},
["Otorgar elixir"] = {
311725,
},
["Piedra de hogar a la Tumba de Uther"] = {
311749,
},
["Sin rastreo"] = {
311754,
311961,
311968,
},
["Con rastreo"] = {
311755,
311962,
311971,
},
["Aproximación"] = {
311756,
},
["Advertencia: Estruendo"] = {
311757,
},
["Casa Aterrabrezo"] = {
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
["Casa Venaoscura"] = {
311782,
},
["Casa Vinoamargo"] = {
311783,
},
["Casa Lodocaso"] = {
311784,
},
["Casa Sangrepérfida"] = {
311785,
},
["Tirar cresas"] = {
311786,
},
["Subir a vehículo uno de Twigin"] = {
311787,
},
["Encogerse y volver a crecer (1 s)"] = {
311790,
},
["Aura de movimiento de Margarita"] = {
311793,
},
["Aura de montura Wig'nit"] = {
311795,
},
["La acusadora abandona la cripta"] = {
311797,
},
["Pergamino de Karazhan"] = {
311798,
},
["Invocar cresa"] = {
311799,
},
["Consejos útiles"] = {
311801,
311802,
311803,
},
["Socializar: Venthyr"] = {
311808,
},
["Escuchar el anuncio"] = {
311817,
},
["La matriarca gorm retrocede"] = {
311821,
312654,
312673,
},
["Botín de contendiente corrupto"] = {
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
["Tirador de estado del mundo de agonía periódica"] = {
311828,
},
["80% de salud"] = {
311833,
472911,
},
["70% de salud"] = {
311834,
},
["60% de salud"] = {
311835,
},
["Botín de Combatiente corrupto"] = {
311838,
311839,
311840,
311841,
311842,
},
["Botín de rival corrupto"] = {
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
["Mantener las velas encendidas"] = {
311847,
},
["Jarra de pureza"] = {
311850,
311851,
},
["Invocar a Erazmin"] = {
311854,
},
["Tripulación del asalto a la ciudad"] = {
311855,
},
["Jarra de granero"] = {
311857,
311858,
},
["Cúmulo de joyas versátiles"] = {
311859,
},
["Botín de élite corrupto"] = {
311860,
},
["Jarra de jade"] = {
311861,
311862,
},
["Cúmulo de joyas letales"] = {
311863,
},
["Cúmulo de joyas magistrales"] = {
311864,
},
["Cúmulo de joyas rápidas"] = {
311865,
},
["Doblete de joyas versátiles"] = {
311866,
},
["Doblete de joyas de expansión"] = {
311867,
},
["Doblete de joyas letales"] = {
311868,
},
["Doblete de joyas magistrales"] = {
311869,
},
["Doblete de joyas revitalizadoras"] = {
311870,
325492,
},
["Doblete de joyas rápidas"] = {
311871,
},
["Invocar cometa de Li Li"] = {
311873,
},
["Joyería 9.x - Tallar gema de estadística principal - FUE"] = {
311875,
},
["Joyería 9.x - Tallar gema de estadística principal - AGI"] = {
311876,
},
["Joyería 9.x - Tallar gema de estadística principal - INT"] = {
311879,
},
["Banda de laestrita letal"] = {
311880,
},
["Banda de laestrita rápida"] = {
311881,
},
["Banda de laestrita magistral"] = {
311882,
},
["Banda de laestrita versátil"] = {
311883,
},
["Anillo de sinvyr letal"] = {
311884,
},
["Anillo de oxxeína rápida"] = {
311885,
},
["Anillo de faedro magistral"] = {
311886,
},
["Anillo de solenio versátil"] = {
311887,
},
["Lanzamiento de disco"] = {
311889,
311922,
},
["Sacando músculo"] = {
311890,
},
["Cicatrices del Vacío"] = {
311893,
311912,
311986,
337901,
337902,
337903,
},
["Ambientación 1"] = {
311895,
},
["Piedra de hogar a Claro de la Luna"] = {
311897,
},
["Encender vela"] = {
311899,
424724,
424755,
424756,
424767,
424770,
424775,
424777,
424779,
424781,
424783,
1266697,
},
["Favor de Gunn"] = {
311901,
},
["Gargantilla de laestrita letal"] = {
311902,
},
["Gargantilla de laestrita rápida"] = {
311903,
},
["Gargantilla de laestrita magistral"] = {
311904,
},
["Gargantilla de laestrita versátil"] = {
311905,
},
["Collar de sinvyr letal"] = {
311906,
},
["Collar de oxxeína rápida"] = {
311907,
},
["Collar de faedro magistral"] = {
311908,
},
["Collar de solenio versátil"] = {
311909,
},
["Ambientación 2"] = {
311910,
},
["Ambientación 3"] = {
311911,
},
["Desaparición de todas las almas"] = {
311913,
},
["¡Aplaude!"] = {
311927,
},
["Prospección en masa de laestrita"] = {
311948,
},
["Prospección en masa de solenio"] = {
311949,
},
["Prospección en masa de oxxeína"] = {
311950,
},
["Prospección en masa de faedro"] = {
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
["Joyería de Shadowlands"] = {
311967,
311969,
},
["Cancelar todos los rastreos"] = {
311974,
},
["Ancla de cordura"] = {
311980,
311983,
311987,
},
["Visión abierta"] = {
311992,
311996,
},
["Elección de expansión - Horda"] = {
311997,
343923,
},
["Espina en la zarpa"] = {
311999,
312006,
312011,
},
["Quitar espina"] = {
312018,
},
["Sapo marcado por el Vacío"] = {
312029,
},
["Cachorro marcado por el Vacío"] = {
312030,
},
["Portal a las Islas Errantes"] = {
312037,
},
["Llevando una roca"] = {
312038,
344408,
},
["Leal a Sylvanas"] = {
312041,
},
["Del lado de Colmillosaurio"] = {
312042,
},
["Una Horda"] = {
312043,
},
["Entregar roca"] = {
312047,
},
["Cosecha de Nomi"] = {
312049,
312055,
},
["Entregar poder"] = {
312052,
},
["Cancelar estela de Mekka"] = {
312059,
},
["Activar a Genny"] = {
312060,
},
["Disfraz de ritualista venthyr"] = {
312061,
312062,
312064,
},
["Castigo de hada"] = {
312063,
},
["Ocultar identidad"] = {
312066,
},
["Abominación - Visual - Extra - Ganchos traseros"] = {
312081,
},
["Cargamento de huesos"] = {
312082,
},
["Visual de grillete de Azshara"] = {
312094,
},
["Bocado sabroso"] = {
312099,
312311,
312316,
458068,
},
["Colisión de Azshara"] = {
312100,
312103,
},
["Cancelar la toma de la ciudad"] = {
312115,
},
["Condenar"] = {
312122,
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
["Teletransporte al tejado de la necrópolis"] = {
312132,
},
["Teletransporte al mando de la necrópolis"] = {
312134,
},
["En desuso"] = {
312142,
},
["Sostener púa ósea"] = {
312150,
},
["Discurso escuchado"] = {
312151,
},
["Aura dos de fase de combate"] = {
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
["Ashjra'kamas, Velo de Resolución"] = {
312157,
312158,
312227,
312231,
312232,
312234,
317428,
},
["Afirmar"] = {
312159,
},
["Invocar a Ismini"] = {
312161,
313482,
},
["Montar en bombardero"] = {
312163,
},
["Cancelar bombardero"] = {
312164,
},
["Generador unificado"] = {
312169,
},
["Imagen de Cámaras de los Orígenes"] = {
312171,
316265,
},
["Criptas de Expiación"] = {
312173,
},
["Latido oscuro"] = {
312174,
312183,
},
["Wig'nit - Marcar"] = {
312184,
},
["Corazón oscurecido"] = {
312186,
},
["Subir a vehículo dos de Twigin"] = {
312187,
},
["Cosmético de impacto de orbe del Vacío"] = {
312191,
},
["Transporte de Twigin"] = {
312192,
312195,
312238,
323349,
328070,
334617,
353176,
},
["Ritual del intrépido"] = {
312193,
},
["Encadenar a los indignos"] = {
312202,
312940,
},
["Ciénaga de Il'gynoth"] = {
312203,
312204,
},
["Marca de atacante de ring de batalla"] = {
312205,
420519,
442634,
467623,
1227591,
},
["Teletransporte de Wrathion derrotado"] = {
312206,
312245,
312259,
},
["Miedo aleatorio"] = {
312207,
},
["Tirolina de ánima"] = {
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
["Olfato para los problemas"] = {
312215,
},
["Presenciar"] = {
312218,
313036,
313037,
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
["Sirvientes caídos: Magister Umbric"] = {
312230,
},
["Cosmético de invisibilidad de Despellejar alma"] = {
312233,
},
["Invocar cresas"] = {
312236,
312240,
313134,
},
["Twigin"] = {
312241,
323350,
334619,
353178,
},
["La niebla"] = {
312242,
},
["Revestimiento de ámbar"] = {
312243,
},
["Hibernación en ámbar"] = {
312248,
312249,
},
["Dentro del caparazón (P2-P3 lado derecho)"] = {
312250,
},
["Dentro del caparazón (P2-P3 lado izquierdo)"] = {
312251,
},
["Velo de humo"] = {
312266,
},
["Asfixiado por el humo"] = {
312267,
},
["Registrar cadáver"] = {
312269,
346768,
},
["Activar espejo"] = {
312270,
},
["Dentro del caparazón (P2-P3 centro)"] = {
312312,
},
["Controlar ubicación - Reinicio 1"] = {
312314,
},
["Invocar mascota: Grenich"] = {
312317,
},
["Criatura de las Sombras"] = {
312318,
},
["Invocar mascota: Grond"] = {
312319,
},
["Tajo de prole"] = {
312320,
},
["Diezmo asolador"] = {
312321,
312379,
312397,
312420,
312956,
314462,
},
["Fusionar ánima"] = {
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
["Teletransporte reflejado a: Casa"] = {
312330,
},
["Residuo baboso"] = {
312332,
359779,
},
["Locura creciente"] = {
312333,
},
["Cadena de mando"] = {
312334,
312335,
},
["Empapado despertado por el Vacío del sur"] = {
312337,
},
["Cebo de esencia de sombra"] = {
312340,
312341,
},
["Colgante gemebundo"] = {
312342,
312343,
},
["Teletransporte reflejado a: Torre"] = {
312345,
},
["Cartucho explosivo"] = {
312347,
312349,
312350,
470925,
470930,
470953,
470954,
},
["Discurso del rey"] = {
312348,
},
["Activador de área visual de empapado despertado por el Vacío"] = {
312351,
},
["Visuales de empapado despertado por el Vacío"] = {
312352,
},
["Atrapado por el alma"] = {
312353,
312357,
},
["Espíritu de oso"] = {
312355,
},
["Empapados despertados por el Vacío"] = {
312358,
},
["Empapado despertado por el Vacío del oeste"] = {
312359,
},
["Empapado despertado por el Vacío del este"] = {
312361,
},
["Teletransporte reflejado a: Foso"] = {
312366,
},
["Teletransporte reflejado a: Casa (desde el foso)"] = {
312369,
},
["Acampar"] = {
312370,
},
["Aura maligna"] = {
312371,
},
["Invocar mascota: Engullidor"] = {
312373,
},
["Cancelar Aturdir"] = {
312375,
},
["Marcar escolta"] = {
312387,
},
["Crear asesinos"] = {
312389,
312391,
316929,
},
["Adhesión al techo"] = {
312395,
},
["Efecto de misil empapado despertado por el Vacío"] = {
312399,
},
["Battle Pet - Generic - Jump Charge Forward [DNT]"] = {
312405,
},
["Magullar con salto"] = {
312407,
312410,
1258460,
1258461,
1258462,
1258463,
1258464,
},
["Bolsa de trucos"] = {
312411,
318128,
},
["Núcleo de ánima"] = {
312412,
},
["Cancelar empapado despertado por el Vacío"] = {
312416,
},
["Aullido devoraalmas"] = {
312419,
},
["Conversación de grupo: Ritual 1"] = {
312421,
},
["Conversación de grupo: Ritual 2"] = {
312422,
},
["Hurgar en la bolsa"] = {
312425,
},
["Rituales venthyr"] = {
312427,
},
["Teletransporte reflejado a: Criptas de la catedral (a las criptas)"] = {
312435,
},
["Invocar a Kota"] = {
312437,
312439,
},
["Mirada del inquisidor"] = {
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
["Cancelar Tragado entero"] = {
312452,
312453,
},
["Transformación maléfica"] = {
312455,
},
["Arma sañosa"] = {
312457,
},
["Adhesión a arbusto"] = {
312460,
},
["Piedra nivel 2"] = {
312465,
},
["Tentáculo ocular"] = {
312474,
},
["Sangre de Ny'alotha"] = {
312485,
},
["Pesadilla recurrente"] = {
312486,
},
["Como ellos mismos"] = {
312489,
},
["Ampolla abrasadora"] = {
312490,
312541,
312698,
313959,
},
["Caragarrote capturado"] = {
312503,
},
["Invocar ácaro voraz"] = {
312505,
},
["Aventura de Caragarrote"] = {
312507,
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
["Veneno mezclado con ámbar"] = {
312516,
312517,
},
["Marcar cautivo"] = {
312519,
312713,
320264,
},
["N'Zoth"] = {
312521,
316763,
},
["Marcar - Liendre"] = {
312525,
},
["Ataque en línea de Vacío"] = {
312527,
},
["Carne imbuida"] = {
312532,
312598,
},
["Grabados rúnicos"] = {
312533,
312536,
},
["Ánima hambrienta"] = {
312535,
312538,
312539,
},
["Esencia simbiótica"] = {
312547,
312610,
},
["Bolsa de la caza"] = {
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
["Buen perro"] = {
312592,
},
["Polvo en Ventormenta"] = {
312593,
},
["Maestría en visiones"] = {
312594,
},
["Cambiar paso de gesta"] = {
312599,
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
["Cancelar todas las acumulaciones de feromonas"] = {
312618,
},
["En la Sala de las Bestias"] = {
312623,
},
["Charco de mugre"] = {
312627,
312634,
312635,
312636,
},
["Mugre"] = {
312630,
312657,
312660,
330479,
},
["Llevando un autómata"] = {
312639,
},
["Empieza el primer acto, Xavius"] = {
312641,
},
["Deleitarse con la violencia"] = {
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
["Empieza el segundo acto, Gul'dan"] = {
312651,
},
["Apearse"] = {
312655,
},
["Romper alma"] = {
312666,
},
["Provisiones estigias"] = {
312670,
312671,
312672,
},
["Empieza el tercer acto, Kil'jaeden"] = {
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
["Entre viajes (viejo, no usar)"] = {
312689,
},
["Bendición de N'Zoth"] = {
312693,
},
["Ánima incondicional"] = {
312695,
312709,
},
["Cancelar invocación de lobo fantasmal"] = {
312704,
},
["Cancelar invocación de fauno"] = {
312705,
},
["Visual de Disipar ilusión"] = {
312708,
},
["Llamar enjambre volador"] = {
312710,
},
["Llamar enjambre volador grupo 2"] = {
312711,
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
["El Vacío informe"] = {
312734,
312793,
312794,
312795,
312796,
},
["Empieza el cuarto acto, Argus"] = {
312736,
},
["Invitación del Maestro"] = {
312740,
},
["Llamar pesadilla"] = {
312747,
},
["Ánima residual"] = {
312748,
},
["Ligereza"] = {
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
["Cría de Ha-Li"] = {
312751,
},
["Gargon Machacaesperanzas"] = {
312753,
},
["Gargon de batalla Vrednic"] = {
312754,
},
["Venado rúnico luzonírico"] = {
312759,
},
["Venado rúnico luzonírico encantado"] = {
312761,
},
["Depredador de almas jurafauces"] = {
312762,
},
["Caparacero nidoscuro"] = {
312763,
},
["Bailasol"] = {
312765,
},
["Pezuñasombría presto"] = {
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
["Animácaro chasqueante"] = {
312776,
},
["Alatemible de punta plateada"] = {
312777,
},
["Histeria en masa"] = {
312778,
},
["Cancelar Fingir muerte"] = {
312781,
},
["Convergencia"] = {
312782,
312784,
},
["Sosteniendo fuente"] = {
312791,
},
["Lanzamiento de fango"] = {
312792,
312819,
312821,
312850,
},
["¡Lanzad el misil!"] = {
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
["Desconectar de Tirna Vaal"] = {
312812,
},
["Sacrificio altruista"] = {
312813,
},
["Correo aéreo"] = {
312817,
},
["Botín cribado"] = {
312835,
312837,
312838,
},
["Recuerdos anamnésticos"] = {
312840,
312841,
312847,
312851,
312852,
312853,
},
["Reverberaciones concéntricas"] = {
312854,
312856,
312857,
312858,
312860,
},
["Buscar en el buzón"] = {
312859,
312881,
},
["Dunmira empeora"] = {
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
["Invocar zánganos periódico"] = {
312868,
},
["Invocar zánganos"] = {
312869,
431960,
449072,
458271,
1285810,
},
["Fango burbujeante"] = {
312874,
},
["Efectos de Disipar"] = {
312877,
},
["Fango burbujeante - Marcar"] = {
312878,
},
["Mantener invocación: taxi"] = {
312880,
},
["Invocar: taxi"] = {
312882,
},
["Meñique esquelético"] = {
312890,
},
["Activar a sí mismo y a babosa nacida de la plaga"] = {
312892,
},
["Maestría total"] = {
312896,
},
["Augurio volátil"] = {
312897,
312901,
312902,
},
["Protección de emergencia"] = {
312916,
313010,
396112,
396114,
},
["Escoltar a administrador"] = {
312918,
},
["Conversación - Alleria y Arator - El jugador entra en la catedral"] = {
312921,
},
["Análisis de combate"] = {
312923,
313424,
},
["Haz originador de luz orgánica"] = {
312924,
313514,
313531,
313535,
317121,
317730,
351978,
351985,
},
["¡Primer acto, adelante!"] = {
312929,
},
["Engendrar tentáculo"] = {
312939,
},
["¡Segundo acto, adelante!"] = {
312945,
},
["Bendición de los Ascendidos"] = {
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
["¡Tercer acto, adelante!"] = {
312960,
},
["Un regalo"] = {
312963,
},
["Baba absorbente"] = {
312967,
312968,
312971,
},
["¡Cuarto acto, adelante!"] = {
312969,
},
["Poderío del Sol"] = {
312973,
},
["Alma extinta"] = {
312975,
},
["Mi isla"] = {
312976,
},
["Salir a saludar"] = {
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
["¡Sal a saludar!"] = {
312981,
},
["Carro de prisioneros"] = {
312984,
},
["Collar de dientes"] = {
312985,
312986,
},
["Retroceso del ojo de la mente"] = {
312989,
},
["Llevando escritos prohibidos"] = {
312993,
},
["Potenciado con pesadilla"] = {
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
["Crisálida abierta colocada"] = {
313013,
},
["Pico ígneo"] = {
313014,
},
["Fallo reciente"] = {
313015,
},
["Orbe solar invocado"] = {
313018,
},
["Deflagración solar"] = {
313021,
},
["Invocar orbe solar"] = {
313023,
313028,
},
["Colmillos súbitos"] = {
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
["Presenciado"] = {
313043,
},
["Invocar a Prímula"] = {
313047,
313313,
347735,
},
["Mantener invocación: Prímula"] = {
313048,
},
["Machaque de mundo"] = {
313050,
313051,
},
["Recolectar"] = {
313052,
332129,
360115,
360965,
361580,
362052,
364966,
1241888,
1241889,
1265623,
},
["Bendición de hada"] = {
313053,
},
["Ubicación del campamento"] = {
313055,
},
["Alas de hada"] = {
313056,
331311,
331325,
},
["Aura - Interrupción de tierra/nado"] = {
313057,
},
["Cebo de ánima"] = {
313058,
},
["Llevando remanente de la Luz"] = {
313064,
},
["Empalamiento de la Luz"] = {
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
["Stuard habla"] = {
313075,
},
["Invocar al rey cavamédula"] = {
313076,
},
["Mantener cápsula"] = {
313078,
},
["Devolver cápsula"] = {
313080,
},
["Reprensión solar"] = {
313081,
},
["Ráfaga solar"] = {
313082,
},
["Ataque de enjambre"] = {
313084,
313086,
},
["Tormento en un tarro"] = {
313087,
},
["Agonía liberada"] = {
313088,
},
["Explosión de agonía"] = {
313089,
},
["Llevando púa"] = {
313098,
},
["Vial de sanación"] = {
313110,
317821,
1220625,
},
["Correo"] = {
313111,
},
["Llevar bandeja de aspirante con montón de fruta diminuta"] = {
313115,
328847,
},
["Contra la máscara"] = {
313122,
},
["Llevar bote de ánima"] = {
313123,
323986,
},
["Banderas de punto de control"] = {
313126,
},
["Abominación - Visual - Extra - Mapas"] = {
313127,
},
["Descerebrado"] = {
313129,
313935,
},
["Aparición de martillo"] = {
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
["\"Siempre hay margen para la mejora\" - Conversación al llegar"] = {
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
["Caracola abisal reluciente"] = {
313157,
313158,
},
["Coste de energía del golpe de tanque"] = {
313159,
},
["Llevar bandeja de aspirante con cepos"] = {
313163,
},
["Desactivar modo difícil"] = {
313164,
},
["Correr (sustitución de animación)"] = {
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
["Invocar la duda"] = {
313177,
329435,
},
["\"Te observan\" Aceptar conversación"] = {
313181,
},
["Choque sináptico"] = {
313182,
313184,
319309,
},
["En fase de emboscada"] = {
313192,
313214,
},
["Sinapsis resistentes"] = {
313195,
318193,
},
["Cancelar todas las auras de emboscada de Las Fauces"] = {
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
["Imágenes emergentes"] = {
313210,
313215,
},
["Masoquista"] = {
313211,
313212,
},
["Rebeldes en el camino"] = {
313218,
},
["Herida putrefacta"] = {
313227,
},
["Imágenes de absolución"] = {
313239,
},
["Último agarre"] = {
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
["Locura insidiosa"] = {
313250,
313253,
314413,
314414,
},
["Instalación torácica"] = {
313257,
},
["Toque sepulcral"] = {
313259,
},
["Energizar terror"] = {
313262,
},
["Perdido en una pesadilla"] = {
313263,
313266,
313268,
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
["Puente quemado"] = {
313292,
313294,
313303,
},
["Invocar a Christy"] = {
313295,
313357,
},
["Llamas de Las Fauces"] = {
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
353231,
},
["Criatura del más allá"] = {
313301,
313321,
313333,
373277,
},
["Puñetazo furtivo"] = {
313311,
},
["Descarga de zapador A"] = {
313314,
},
["Repulsión de barrera"] = {
313318,
},
["\"Te observan\" - Conversación al llegar"] = {
313323,
},
["Heredar mente"] = {
313326,
},
["Criatura del más allá - Invisibilidad"] = {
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
["Llevar piedra del pecado"] = {
313341,
313351,
340629,
},
["Llevar piedra del pecado 02"] = {
313346,
},
["Facultad de curia"] = {
313347,
},
["Acechador de pergamino"] = {
313350,
},
["Descarga de zapador C"] = {
313354,
},
["Activar eliminar sincronización"] = {
313356,
},
["Descarga de zapador B"] = {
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
["Descarga de zapador FIN"] = {
313371,
},
["Prueba de fuego X-trema"] = {
313372,
313393,
313394,
},
["Romper escombros"] = {
313375,
},
["Prestar tu juramento"] = {
313376,
},
["Afrontar la verdad"] = {
313377,
313379,
},
["Prestar juramento"] = {
313378,
335923,
},
["Cancelar Invocar fauno"] = {
313384,
313385,
},
["Pergamino sobrenatural - Aura de engendro"] = {
313390,
},
["Vita sin reclamar"] = {
313395,
315972,
},
["Prueba de X-plosivos"] = {
313396,
313401,
},
["Brebaje purificante"] = {
313397,
},
["Vacío sin reclamar"] = {
313398,
315974,
},
["Pesadilla sin reclamar"] = {
313399,
},
["Botín de duelista corrupto"] = {
313412,
},
["Reactor AQUÍ"] = {
313422,
},
["Descarga de exánimus"] = {
313423,
},
["Marcar a Prímula"] = {
313426,
313546,
313547,
313548,
313772,
},
["Afrontar la verdad: Aura de refugio de verdad no afrontada"] = {
313427,
},
["Máscara ignota"] = {
313428,
},
["Verdad no afrontada"] = {
313429,
313431,
},
["Escape de ánima"] = {
313439,
335158,
335159,
335160,
335161,
344421,
344422,
},
["Escudo indómito"] = {
313440,
315090,
335574,
},
["Invocar corruptor divisible"] = {
313442,
},
["Realidad"] = {
313443,
},
["Cosméticos de invocar aqir ácido"] = {
313444,
},
["Incursión en Ny'alotha"] = {
313445,
},
["Verdad comprendida"] = {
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
["Establecer curia: kyrianos"] = {
313455,
},
["Montar escenario"] = {
313457,
},
["Interpretar a Sargeras"] = {
313458,
},
["Anulación"] = {
313460,
1279657,
},
["Deflagración sin mecha"] = {
313462,
},
["Zángano de mina terrestre goblin"] = {
313467,
},
["Máscaras ignotas"] = {
313471,
1233529,
1234356,
},
["Inmunidad a la triza de Escarcha"] = {
313475,
317426,
},
["Porra goblin"] = {
313476,
},
["Campana"] = {
313480,
},
["Polvodestello"] = {
313483,
},
["Piedrafauces calibrada usada"] = {
313486,
},
["Cosméticos de mente colmena del Vacío"] = {
313488,
},
["Cosméticos de mente colmena de veneno"] = {
313491,
},
["Golpe de tanque mítico"] = {
313493,
},
["¡AplastaAar!"] = {
313497,
},
["Incertidumbre creciente"] = {
313498,
313499,
},
["Campo electrizante"] = {
313500,
},
["Campana de celeridad"] = {
313506,
},
["Orbe cargado"] = {
313507,
313508,
313509,
384651,
},
["Conversación previa al final"] = {
313511,
},
["Cadenas de pesar"] = {
313512,
},
["Cadenas de soledad"] = {
313518,
},
["Salto de ánima"] = {
313524,
313539,
},
["Disparo de rastreo"] = {
313526,
313527,
313528,
317173,
317176,
317387,
},
["Apuñalar al mundo"] = {
313536,
313538,
},
["Completar hechizo"] = {
313545,
316667,
},
["Runa vantus: Ra Den el Arrasado"] = {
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
["Interpretar a Nathanos"] = {
313557,
},
["Teldrassil en llamas"] = {
313558,
313559,
},
["Ara'lon avanza"] = {
313560,
},
["Cancelar Ara'lon avanza"] = {
313561,
313563,
},
["Silla de montar aterradora"] = {
313565,
},
["Núcleo del odio"] = {
313566,
313582,
},
["Visión perforadora de Corraph"] = {
313567,
313570,
},
["Vuelo del dragón: Refugio"] = {
313568,
},
["Vuelo del dragón"] = {
313571,
},
["Zapatos con suela suave"] = {
313572,
313573,
},
["Propósito de la piedrafauces hallado (alerta de banda)"] = {
313574,
},
["Iniciar \"Que no quede piedrafauces sin mover\""] = {
313575,
},
["Bomba de ánima activada con la muerte"] = {
313576,
313578,
},
["Salida del rey cavamédula"] = {
313577,
313617,
},
["Robustez elisia"] = {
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
["Activador de evento"] = {
313584,
313585,
313586,
},
["Mermar escudos"] = {
313587,
},
["Engendrar manifestación"] = {
313588,
313589,
},
["Ecuestre pedestre"] = {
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
["Misión ofrecida"] = {
313602,
},
["Perdido en un libro"] = {
313603,
},
["Aguijón tóxico"] = {
313607,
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
["Ritual de nigromancia"] = {
313626,
},
["Psique desgarrada: Aura"] = {
313627,
},
["Salva de descarga de ámbar"] = {
313632,
313936,
314321,
},
["Fuente de ámbar"] = {
313634,
313637,
313638,
},
["Desgarrador de psiques"] = {
313640,
313663,
},
["Armazón rápido y agresivo elegido"] = {
313644,
},
["Esqueleto de viaje duradero elegido"] = {
313645,
},
["Pellejo especializado elegido"] = {
313646,
},
["Fijar en Ismini"] = {
313647,
},
["Nova de aturdimiento mental"] = {
313652,
},
["[DNT] Summon Brutal LT"] = {
313653,
},
["Pellejo indómito elegido"] = {
313654,
},
["Piel magnífica elegida"] = {
313655,
},
["Armazón regenerativo elegido"] = {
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
},
["Disparo de metralla"] = {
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
["Equino sublime"] = {
313679,
},
["Invocar fragmento de ámbar"] = {
313685,
},
["Eco entrópico"] = {
313688,
313689,
313692,
},
["Palma de tentáculo del abismo"] = {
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
["Matar monitor"] = {
313706,
},
["Salida de Torghast"] = {
313711,
},
["Esparcir polvo de alinth"] = {
313712,
},
["Luchar con \"Anduin\""] = {
313713,
},
["Un corcel noble"] = {
313715,
},
["Sin minas"] = {
313717,
},
["Armadura personal X-52: Sobrecarga"] = {
313719,
},
["Llamar a terror de pesadilla"] = {
313721,
},
["Sombras arremolinadas"] = {
313723,
},
["Barra de energía de la mente colmena"] = {
313726,
},
["Gestión de energía de la mente colmena"] = {
313732,
},
["Abominación - Visual"] = {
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
["Destrucción abisal"] = {
313748,
},
["Baluarte de los héroes"] = {
313749,
},
["Lanzar arenisca"] = {
313752,
313754,
},
["Lanzar administradores"] = {
313757,
313769,
},
["Evento: El jugador vuelve a empezar"] = {
313761,
313780,
},
["Legado del clarividente"] = {
313766,
},
["Mekkaclonador"] = {
313767,
},
["Chaparrón de piedras"] = {
313768,
},
["Fuerza del herrero"] = {
313770,
},
["Colmillosauro de antes del 7.0 no debería ser visible en fase de actualización"] = {
313771,
},
["Intercambiando"] = {
313774,
},
["Desmantelado"] = {
313781,
},
["Puños de delirio"] = {
313784,
313786,
313794,
},
["Ofensiva"] = {
313790,
339927,
},
["Saltar 1"] = {
313791,
},
["Saltar 2"] = {
313792,
},
["Tajo segador"] = {
313798,
396674,
404907,
},
["Clave del destripador"] = {
313817,
},
["Don del destripador"] = {
313818,
},
["Lección del destripador"] = {
313819,
},
["Invocación del destripador"] = {
313820,
},
["Mito del destripador"] = {
313822,
},
["Ultimátum del destripador"] = {
313823,
},
["Clave del archidruida"] = {
313824,
},
["Don del archidruida"] = {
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
["Mito del archidruida"] = {
313829,
},
["Ultimátum del archidruida"] = {
313831,
},
["Clave de la hoja de las Sombras"] = {
313832,
},
["Don de la hoja de las Sombras"] = {
313833,
},
["Lección de la hoja de las Sombras"] = {
313834,
},
["Invocación de la hoja de las Sombras"] = {
313835,
},
["Mito de la hoja de las Sombras"] = {
313837,
},
["Ultimátum de la hoja de las Sombras"] = {
313838,
},
["Clave del alto señor"] = {
313839,
},
["Don del alto señor"] = {
313840,
},
["Lección del alto señor"] = {
313841,
},
["Invocación del alto señor"] = {
313842,
},
["Mito del alto señor"] = {
313844,
},
["Ultimátum del alto señor"] = {
313845,
},
["Clave del señor de la Muerte"] = {
313846,
},
["Don del señor de la Muerte"] = {
313847,
},
["Lección del señor de la Muerte"] = {
313848,
},
["Invocación del señor de la Muerte"] = {
313849,
},
["Mito del señor de la Muerte"] = {
313851,
},
["Ultimátum del señor de la Muerte"] = {
313852,
},
["Clave del señor de la batalla"] = {
313853,
},
["Don del señor de la batalla"] = {
313854,
},
["Lección del señor de la batalla"] = {
313855,
},
["Invocación del señor de la batalla"] = {
313856,
},
["Mito del señor de la batalla"] = {
313858,
},
["Ultimátum del señor de la batalla"] = {
313859,
},
["Clave del gran maestro"] = {
313860,
},
["Don del gran maestro"] = {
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
["Mito del gran maestro"] = {
313865,
},
["Ultimátum del gran maestro"] = {
313866,
},
["Clave del archimago"] = {
313867,
},
["Don del archimago"] = {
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
["Mito del archimago"] = {
313872,
},
["Ultimátum del archimago"] = {
313873,
},
["Clave del señor abisal"] = {
313874,
},
["Don del señor abisal"] = {
313875,
},
["Lección del señor abisal"] = {
313876,
},
["Invocación del señor abisal"] = {
313877,
},
["Legado del señor abisal"] = {
313878,
},
["Mito del señor abisal"] = {
313879,
},
["Ultimátum del señor abisal"] = {
313880,
},
["Clave del maestro de caza"] = {
313881,
},
["Don del maestro de caza"] = {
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
["Mito del maestro de caza"] = {
313886,
},
["Ultimátum del maestro de caza"] = {
313887,
},
["Clave del sumo sacerdote"] = {
313888,
},
["Don del sumo sacerdote"] = {
313889,
},
["Lección del sumo sacerdote"] = {
313890,
},
["Invocación del sumo sacerdote"] = {
313891,
},
["Mito del sumo sacerdote"] = {
313893,
},
["Ultimátum del sumo sacerdote"] = {
313894,
},
["Ojo chamuscado tres veces"] = {
313900,
},
["Convocatoria del ejecutor"] = {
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
["Inquisitorio"] = {
313916,
},
["Entrar en la falla"] = {
313923,
},
["[DNT] Ny'alothan Rift VFX"] = {
313924,
},
["Encender la chispa"] = {
313925,
},
["Omniataque"] = {
313927,
},
["Haz de ánima"] = {
313931,
315801,
324587,
473467,
},
["Liberar ámbar"] = {
313932,
},
["Escudo pegajoso"] = {
313934,
},
["Visuales de sacerdotisa del Vacío"] = {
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
["Manifiesto de locura: Capítulo uno"] = {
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
["Haciendo pedazos..."] = {
313950,
},
["Herida segadora"] = {
313951,
},
["Tótem de jefe ancestral"] = {
313952,
},
["Zángano inestable"] = {
313953,
313956,
},
["Pociones de poza de mezclado"] = {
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
["Mordisco circular"] = {
313966,
},
["¡Acaba con él!"] = {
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
["Destrozar puerta"] = {
313978,
314003,
},
["Tajo apabullante"] = {
313980,
},
["Niya en marcha"] = {
313983,
},
["Cancelar Niya en marcha"] = {
313984,
313987,
},
["Montar en Sombralúgubre"] = {
313986,
346268,
},
["Eliminar - Pociones de poza de mezclado"] = {
313997,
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
["Iniciar \"Procura no explotar\""] = {
314001,
},
["Colocar piedrafauces"] = {
314004,
},
["Acumulaciones de piedrafauces"] = {
314014,
},
["Acumulaciones de piedrafauces vacías"] = {
314016,
},
["Acumulaciones de piedrafauces llenas"] = {
314019,
},
["Sacrificar ánima"] = {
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
["Enmascarada"] = {
314025,
},
["Aura de bloqueador"] = {
314028,
314986,
},
["Abominación - Iniciador"] = {
314031,
},
["Nariz afortunada"] = {
314037,
},
["Manifiesto de locura: Capítulo dos"] = {
314040,
},
["Manifiesto de locura"] = {
314042,
},
["Machaque gravitacional"] = {
314054,
315576,
},
["Visual de Rabiar de runa JcJ"] = {
314057,
},
["Legado de los mecagnomos"] = {
314068,
},
["Legado de los vulperas"] = {
314069,
},
["Coágulo rezumante"] = {
314070,
314071,
314073,
},
["[DNT] Crédito de objetivo"] = {
314072,
314094,
314192,
},
["Orbe coagulado"] = {
314074,
},
["Transferencia de ánima"] = {
314076,
324418,
},
["Plaga de la tierra"] = {
314078,
314082,
314088,
},
["Destrozar filacteria"] = {
314080,
},
["Marca de desensamblaje"] = {
314081,
314155,
},
["Patada de la noche sin luna"] = {
314083,
},
["Conocimiento sobre nombres"] = {
314084,
314086,
},
["Cosmético de muerte de ritualista oscuro"] = {
314085,
},
["Enriquecido"] = {
314087,
},
["Campana de los recuerdos"] = {
314089,
315988,
315989,
315990,
},
["Piezas útiles"] = {
314090,
314091,
314093,
314096,
},
["Tierra de plaga"] = {
314092,
},
["[DNT] Crédito de participación"] = {
314098,
314189,
},
["Estoque del intrépido"] = {
314099,
314101,
},
["Piezas despreciables"] = {
314100,
},
["Hojas bañadas en veneno"] = {
314106,
314111,
},
["Transición de fase mental"] = {
314108,
},
["Enfoque del Vacío potenciado"] = {
314109,
},
["Enfoque del Vacío infame"] = {
314110,
},
["Calderilla"] = {
314112,
},
["La Acusadora vuela a la estatua"] = {
314114,
},
["Enzimas de acción lenta"] = {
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
["Activador de logro Horda"] = {
314126,
},
["Activador de logro Alianza"] = {
314127,
},
["Fase mental: Caja celeste"] = {
314128,
},
["Consumir pensamientos"] = {
314135,
},
["Fregar suelo (con cepillo y burbujas)"] = {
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
["\"Procura no explotar\" - Conversación íntegra"] = {
314145,
},
["Propósito de la piedrafauces descubierto"] = {
314146,
314362,
321824,
},
["Cepillar caballo"] = {
314148,
},
["Lanza penetrante"] = {
314153,
314158,
314160,
},
["Arma imbuida de Vacío"] = {
314156,
1281517,
1281760,
},
["Activador de área de mina antisabotaje"] = {
314157,
},
["Polvo de loto mortal"] = {
314163,
314360,
315150,
},
["Invocar desensamblador"] = {
314164,
314200,
320021,
},
["Activador de área de mina de beneficio"] = {
314166,
},
["Caldera"] = {
314167,
},
["¡Espejo maldito!"] = {
314168,
314169,
315219,
315220,
},
["Marcar desensamblaje"] = {
314170,
},
["Piedrafauces Ara'lon"] = {
314172,
},
["Piedrafauces Niya"] = {
314173,
},
["Cancelar Piedrafauces Ara'lon"] = {
314174,
314175,
},
["Cancelar Piedrafauces Niya"] = {
314176,
314177,
},
["\"Procura no explotar\" abandonada"] = {
314178,
},
["Latigazo del pecado"] = {
314182,
332860,
},
["Muro del pecado"] = {
314183,
343842,
344825,
},
["Llevando piedra del pecado"] = {
314185,
},
["Baluarte retribuido"] = {
314203,
},
["Desmontar ensamblaje"] = {
314208,
},
["Desaparición de objeto ritual"] = {
314212,
},
["Brillo de diamantes"] = {
314214,
},
["Vínculo de la nubecilla de maná: Profundidades de Roca Negra"] = {
314215,
},
["Suelas Fuegoluz"] = {
314225,
},
["Accelerando de ascendiente"] = {
314227,
},
["Campana de meditador antigua"] = {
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
["Cascoscuro de Nuren"] = {
314232,
314691,
},
["Cilicio odioforjado"] = {
314233,
},
["Gargantilla infernal retorcida"] = {
314234,
314702,
},
["Cadena del opresor"] = {
314235,
},
["Mayal de Merkur"] = {
314236,
},
["Máscara del dominador alado"] = {
314237,
314725,
},
["Marcaletal abrasadora"] = {
314238,
},
["Zarpa del Devoraalmas"] = {
314239,
},
["Cenizas de almas de sacrificio"] = {
314240,
314732,
},
["Harapos de rastreo de Torghast"] = {
314241,
},
["Cable mortal"] = {
314242,
},
["Aspecto de almamuerta"] = {
314243,
},
["Cuarcita de dureza infernal"] = {
314244,
},
["Supermira de almas"] = {
314245,
},
["Honda de lo oculto"] = {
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
["Pergamino del meditador Arcano"] = {
314249,
},
["Bibelot alado"] = {
314250,
},
["Palabras largo tiempo prohibidas"] = {
314251,
},
["Irrevocabilidad de Urael"] = {
314252,
},
["Oración de zahorí"] = {
314253,
335752,
},
["Aliento de refugio"] = {
314254,
},
["Aceite para armas teñido de ánima"] = {
314255,
},
["Zapatillas oscurecidas por Las Fauces"] = {
314256,
},
["Armadura de orden olvidada"] = {
314257,
},
["Báculo de equilibrio"] = {
314258,
},
["Ascua del carillón"] = {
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
["Promesa solemne"] = {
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
["Plegaria respondida"] = {
314270,
},
["Embozo ennegrecido"] = {
314271,
},
["Anillo de tramposo elisio"] = {
314272,
},
["Empuñadura de hoja de luz"] = {
314273,
},
["Sello ululante"] = {
314274,
},
["Plumafilada"] = {
314275,
},
["Trato de cantor de la sombra"] = {
314276,
},
["Cuerda de arpa afilada"] = {
314277,
},
["Envoltura de fanatismo salvaje"] = {
314278,
},
["Generosidad del vidente alado"] = {
314279,
333264,
},
["Espíritu liviano"] = {
314280,
},
["Pedazo de viento de vísperas"] = {
314281,
333262,
},
["Broche del espíritu del valle"] = {
314282,
},
["Campana de vísperas diamantina"] = {
314283,
333261,
},
["Escrito de adquisición"] = {
314284,
},
["Plato de diezmo"] = {
314285,
},
["Fragmento de Slath'gerrar"] = {
314286,
},
["Palabra endeudadora"] = {
314287,
},
["Detritus del alma languideciente"] = {
314288,
332873,
332876,
356254,
356255,
356641,
360953,
364937,
},
["Ceniza y ánima"] = {
314289,
},
["Yelmo de guerra kyriano"] = {
314290,
},
["Jineta elisia"] = {
314291,
},
["Sello perforapiedra"] = {
314292,
},
["Prolegómenos antiguos"] = {
314293,
},
["Promesa grabada en el alma"] = {
314294,
},
["Puntas de lanza de la eternidad"] = {
314295,
314654,
},
["Llevando un espécimen"] = {
314303,
315035,
315036,
},
["Canción de la emperatriz"] = {
314304,
314305,
314306,
},
["Invocar guardaenjambre"] = {
314307,
},
["Rompeespíritus"] = {
314308,
417569,
417577,
417582,
417590,
1250010,
},
["Activadores de área de cancelación de la mente colmena en Tek'ris"] = {
314313,
},
["[DNT] Crédito - Uldir comprobado"] = {
314674,
},
["Activadores de área de cancelación de la mente colmena en Ka'zir"] = {
314314,
},
["Activar hechizo: Logro de la Horda"] = {
314318,
},
["Activar hechizo: Logro de la Alianza"] = {
314319,
},
["Investigando piedrafauces"] = {
314320,
},
["Mudar caparazón"] = {
314322,
},
["Enjambre chasqueador"] = {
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
["Aura de logro de Drest'agath"] = {
314338,
},
["Manifestación salvaje"] = {
314339,
},
["Glóbulo vil"] = {
314346,
314348,
},
["Asfixia nociva"] = {
314347,
},
["Construir espíritu"] = {
314350,
314351,
},
["Iniciar eventos de piedrafauces"] = {
314352,
},
["Iniciar acumulaciones de piedrafauces"] = {
314353,
},
["Cancelar todas las mecánicas de \"Procura no explotar\""] = {
314354,
},
["Interrumpir conexión"] = {
314355,
},
["Reproducir escena: [ADP] Aventura del dechado de la pureza"] = {
314358,
},
["Protección de la avaricia"] = {
314359,
},
["Pasos abyectos"] = {
314361,
314363,
314364,
},
["Liturgia blasfema"] = {
314367,
314369,
},
["Reducir energía"] = {
314368,
314391,
},
["Localizar exánime"] = {
314370,
},
["Emboscada oscura"] = {
314373,
},
["Baba entrópica"] = {
314374,
314375,
},
["Aumentar energía"] = {
314376,
314388,
},
["Silenciar a las masas"] = {
314377,
314380,
314381,
314382,
},
["Piedra del pecado de Kael'thas"] = {
314379,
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
["Sangre emergente"] = {
314400,
},
["Ver la escena intermedia de Puertas de Orgrimmar [DNT]"] = {
314401,
},
["[DNT] Invocar crecimiento malicioso"] = {
314402,
},
["Velo de humo eliminado"] = {
314404,
},
["Pestilencia entorpecedora"] = {
314406,
},
["Cancelar auras de escena"] = {
314407,
},
["¡Empieza, final!"] = {
314408,
321125,
},
["OLD DO NOT USE ¡Quinto acto, adelante!"] = {
314410,
},
["Empieza el sexto acto, N'Zoth"] = {
314412,
},
["Ruptura volátil"] = {
314426,
314463,
314467,
},
["Aumento de tortuga de agua dulce"] = {
314427,
},
["Disminución de tortuga de agua dulce"] = {
314428,
},
["Sangre persistente"] = {
314430,
},
["Fuente sanguina"] = {
314433,
314443,
314449,
},
["Selector de hechizo de Shek'zara"] = {
314434,
},
["Aumento de zancanubes"] = {
314435,
},
["Disminución de zancanubes"] = {
314436,
},
["Aumento de vulpino"] = {
314438,
},
["Invocar a Ara'lon"] = {
314439,
314441,
},
["Disminución de vulpino"] = {
314440,
},
["Aumento de larión"] = {
314444,
},
["Iniciar invocaciones de árbol caído"] = {
314445,
},
["Disminución de larión"] = {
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
["Embestida destrozadora"] = {
314454,
},
["En fase de convergencia"] = {
314456,
},
["Ver escena intermedia de resumen [DNT]"] = {
314460,
},
["Consejo de Draka"] = {
314465,
314641,
},
["[INTERNAL, DNT] Limpieza de encuentros"] = {
314468,
},
["Terror torrencial"] = {
314477,
314478,
314483,
442248,
442269,
442270,
442271,
},
["Ataque de ánima"] = {
314479,
319617,
323161,
323341,
},
["Llamar a terror nocturno"] = {
314484,
},
["[DNT] Domamiedo"] = {
314495,
},
["Hueso sabroso"] = {
314497,
},
["8.3 Amenazas de N'Zoth - Jefe de mundo - Entrada de bonificación - Mogu"] = {
314500,
314501,
},
["Ruptura de maldición"] = {
314502,
},
["Inspiración maliciosa"] = {
314503,
314504,
},
["Cancelar Invocar a Ara'lon"] = {
314505,
314506,
},
["8.3 Amenazas de N'Zoth - Jefe de mundo - Entrada de bonificación - Gran Emperatriz"] = {
314507,
314512,
},
["8.3 Amenazas de N'Zoth - Jefe de mundo - Entrada de bonificación - Rey del sol"] = {
314508,
314513,
},
["8.3 Amenazas de N'Zoth - Jefe de mundo - Entrada de bonificación - Aqir"] = {
314509,
314514,
},
["Cancelar Invocar a Niya"] = {
314510,
314511,
},
["[DNT] Escena"] = {
314515,
314548,
},
["Carga indómita"] = {
314516,
317665,
381416,
381419,
381444,
381461,
},
["Escapada al Vacío"] = {
314517,
315344,
320685,
},
["Machaque de negación"] = {
314518,
},
["Marcar ubicación de hueso sabroso"] = {
314525,
},
["Pensamientos invasivos"] = {
314526,
},
["Ola de temblores"] = {
314527,
},
["Accidente en El Bosque de Jade, Mists of Pandaria"] = {
314534,
},
["Intro de la Horda, Mists of Pandaria"] = {
314537,
},
["Intro de la Alianza, Mists of Pandaria"] = {
314538,
},
["Explosión de barco tortuga, Mists of Pandaria"] = {
314539,
},
["[DNT] Invocar maligno de carne voraz"] = {
314541,
},
["Destrucción de la estatua de jade, Mists of Pandaria"] = {
314542,
},
["Viaje en globo, Mists of Pandaria: Repetición"] = {
314543,
},
["Desembarco de la Alianza, Mists of Pandaria: Repetición"] = {
314544,
},
["Desembarco de la Horda, Mists of Pandaria: Repetición"] = {
314545,
},
["Enfrentamiento en el salón del trono de Lordaeron: Alianza"] = {
314547,
},
["Enfrentamiento en el salón del trono de Lordaeron: Horda"] = {
314549,
},
["El asedio de Lordaeron: Se giran las tornas"] = {
314550,
},
["Llegada a Zandalar: Horda"] = {
314551,
},
["El trato de Rastakhan con Bwonsamdi"] = {
314552,
},
["Perro come gusanos"] = {
314553,
},
["Llegada a Kul Tiras"] = {
314554,
},
["Invocar a la Acusadora"] = {
314555,
314638,
},
["El reino del tormento"] = {
314556,
},
["Una reunión inesperada"] = {
314560,
},
["Intro de El Resurgir de Azshara: Alianza"] = {
314562,
},
["Intro de El Resurgir de Azshara: Horda"] = {
314563,
},
["Final del Palacio Eterno de Azshara"] = {
314564,
},
["Brecha de Gladiador"] = {
314572,
314576,
},
["Vulnerabilidad al Vacío"] = {
314573,
},
["Marcar perro mascatendones"] = {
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
["[DNT] Invocar tentáculo de desgarro mental"] = {
314588,
},
["Toxina de aturdimiento mental"] = {
314593,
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
["Enfadar a clariposa"] = {
314605,
},
["Corrupción acumulada"] = {
314608,
},
["Convicción de Kael'thas"] = {
314613,
314637,
},
["Temor al Vacío"] = {
314614,
},
["[DNT] Todas las fases"] = {
314615,
},
["Muerte por oscuridad"] = {
314616,
},
["Zarpas aplastantes"] = {
314618,
316598,
455543,
},
["Ritual del Vacío de Ny'alotha"] = {
314624,
314626,
314627,
314631,
},
["Ajustar salud (Aleatoria 1% - 5%)"] = {
314629,
},
["[DNT] Teletransporte"] = {
314632,
},
["Bola CJ"] = {
314633,
},
["Cólera del Sol"] = {
314635,
},
["Dejar a la Acusadora"] = {
314640,
},
["El Cruce"] = {
314642,
},
["Arenas aviesas"] = {
314659,
314680,
},
["Chispa de fuerza inquebrantable"] = {
314671,
314678,
314679,
},
["Invocar bestia de Bastión"] = {
314683,
},
["Aliento de espíritu eterno"] = {
314685,
314686,
314689,
},
["Desbloquear consola de galería"] = {
314688,
314692,
},
["Fruta puriana fermentada"] = {
314693,
},
["Lanza abisal"] = {
314696,
1267207,
1268598,
1268646,
1268647,
},
["Conversación de escena JR"] = {
314697,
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
317951,
317979,
317983,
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
["Canal oscuro"] = {
314701,
317744,
317778,
317806,
317807,
317868,
317869,
317870,
317871,
},
["Engendro del Vacío"] = {
314703,
1227381,
1250138,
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
["Incrementar puntuación de fruta"] = {
314710,
},
["Carillón armonioso"] = {
314737,
},
["\"Apunta al corazón\" abandonada"] = {
314740,
},
["Revelar succión"] = {
314741,
314747,
314753,
},
["Reproducir escena: árbol caído rodeado"] = {
314743,
314744,
},
["Bote de ánima"] = {
314749,
314783,
323931,
340657,
},
["En la zona de misión"] = {
314757,
343949,
369377,
},
["Cofre de pepitas"] = {
314762,
},
["Hambre descontrolada"] = {
314764,
},
["Bomba de hada"] = {
314765,
314766,
335706,
335707,
},
["Consejo de Theotar"] = {
314767,
314768,
332321,
},
["Regalo de lady Bayalunar"] = {
314772,
332435,
335686,
335914,
335916,
344131,
},
["Cancelar Alas de hada"] = {
314773,
335494,
335716,
335717,
},
["Marcar a rastreadora Samara"] = {
314779,
314780,
},
["Sujetar antorcha espeluznante"] = {
314786,
333397,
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
["Activar blandón de guarda de almas"] = {
314799,
},
["Vagayermos infestado"] = {
314800,
},
["Aire enrarecido"] = {
314805,
314919,
},
["Sujetando antorcha de guarda de almas"] = {
314809,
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
["Palpo glotón"] = {
314820,
314824,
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
["Bombardeo completado"] = {
314833,
335712,
350255,
366460,
399676,
400501,
},
["Provocación de Krator Gol"] = {
314839,
},
["Llevar necrocristal"] = {
314841,
},
["Fingir muerte permanente (aturdir, imposible de rastrear, inmune, WADead04)"] = {
314842,
},
["Don del Corruptor"] = {
314843,
},
["Arco trizaalmas"] = {
314845,
314848,
},
["Infundiendo ánima"] = {
314846,
},
["Absolución de ánima"] = {
314849,
},
["Oscuridad en expansión"] = {
314850,
314851,
},
["Ataque relámpago de Fragor de las Sombras"] = {
314853,
314854,
314855,
},
["Colmillos teñidos de Vacío"] = {
314861,
314862,
},
["Protoplasma oscurecido"] = {
314863,
},
["Alarido desde el abismo"] = {
314868,
},
["Torrente de veneno"] = {
314872,
314876,
1307170,
},
["Invocar Completamente congelado"] = {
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
["Ánima - Entrega de moneda 100"] = {
314888,
},
["Explorar mente"] = {
314889,
314891,
314892,
},
["Tentáculo emergente"] = {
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
["Guarida de matriarca gorm localizada"] = {
314900,
},
["Emoción de cueva de matriarca 1"] = {
314901,
314902,
},
["Oleada de almas"] = {
314912,
314926,
348134,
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
["Mirada del Carcelero: Oleada de almas"] = {
314932,
},
["Centinela necrótico"] = {
314934,
},
["Ráfaga brillante"] = {
314935,
},
["Ataque de forja"] = {
314937,
},
["Corazón armonizador"] = {
314940,
315005,
315007,
},
["Botón de zona de runa 1"] = {
314941,
},
["Conversación de \"El soñador inquieto\""] = {
314945,
},
["Cansado de hablar"] = {
314946,
},
["Mirada del Carcelero: Perseguido"] = {
314949,
},
["Efectos de niebla"] = {
314950,
},
["Aletavacío al horno"] = {
314959,
},
["K'Bab"] = {
314960,
},
["Delicia sospechosa"] = {
314961,
},
["Estofado espantoso"] = {
314962,
},
["Rechinador a la parrilla"] = {
314963,
},
["Eco de eones"] = {
314988,
},
["Interpretar a Xavius"] = {
314989,
344486,
},
["PNJ de limpieza"] = {
314990,
},
["Interpretar a Illidan"] = {
314991,
},
["Reunir maná"] = {
314997,
315204,
315236,
},
["Cincel de las Sombras"] = {
315000,
1260707,
},
["Marcador de runas"] = {
315001,
},
["Botón de zona de runa 2"] = {
315004,
},
["Botón de zona de runa 3"] = {
315006,
},
["\"El soñador inquieto\" abandonada"] = {
315008,
},
["\"El soñador inquieto\" completada"] = {
315009,
},
["Sombras detonantes"] = {
315011,
315012,
315013,
},
["Dragón nimbo de marfil"] = {
315014,
},
["Crisálida de la Soñadora vinculada"] = {
315016,
},
["Visuales de cierre de portal"] = {
315017,
},
["Rastreador de centinela"] = {
315020,
},
["Señalador de centinela"] = {
315022,
315023,
427826,
},
["Vacío profundo"] = {
315039,
315041,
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
["Mazmorra de duelo de mascotas: Profundidades de Roca Negra"] = {
315054,
},
["Centinela visible"] = {
315057,
},
["Logro de hechizo de dúo de bichos A"] = {
315058,
},
["Contenedor de ánima"] = {
315061,
},
["Llamas de furia"] = {
315084,
389694,
395001,
},
["Sombras siniestras"] = {
315085,
},
["Ignorar ataque automático de nigromante"] = {
315086,
},
["Dientes de dragón"] = {
315087,
},
["Ilusión venthyr"] = {
315091,
},
["Embate férreo"] = {
315095,
},
["Transición de entrada en fase mental"] = {
315096,
315103,
315106,
315185,
316986,
317774,
},
["Cámara viviente"] = {
315097,
},
["[DNT]Clear Dialogue And Flag Quests"] = {
315105,
},
["Búscalo"] = {
315107,
342952,
342955,
},
["Invocar fuego fatuo de ánima"] = {
315109,
},
["Recuerdo"] = {
315116,
335957,
335967,
336285,
340425,
340429,
434318,
442980,
443034,
443060,
457305,
457321,
457876,
1255183,
1255184,
1304189,
},
["Logro de hechizo de dúo de bichos B"] = {
315117,
},
["Logro de hechizo de dúo de bichos C"] = {
315120,
},
["Refugio de hechizo de dúo de bichos"] = {
315128,
},
["Pérdida de confianza"] = {
315130,
},
["Grrloc gigantesco"] = {
315132,
},
["Adentrarse en las visiones"] = {
315136,
},
["El Tarragrue está cerca"] = {
315137,
},
["Transformación inicial de Wrathion"] = {
315140,
320348,
},
["Desactivar cuba de peste"] = {
315141,
},
["Eliminar transformación de Wrathion"] = {
315142,
},
["Seguir el rastro"] = {
315143,
},
["Potenciar sigilo de Mortecrúor"] = {
315144,
315170,
315172,
315173,
},
["Abandonar las visiones"] = {
315147,
},
["Infundiendo llama eterna"] = {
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
321788,
},
["Ojo de corrupción"] = {
315154,
315161,
315169,
315270,
},
["Entrar en El fin del sueño"] = {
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
["Salir de El fin del sueño"] = {
315160,
337450,
},
["Construcción de espejo"] = {
315165,
},
["Abominación - Visual - Atrezo - Talega de armas"] = {
315177,
},
["Visual de archivista"] = {
315188,
},
["Libro salvaje"] = {
315192,
315193,
},
["Reuniendo maná"] = {
315205,
},
["La llama eterna"] = {
315209,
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
["Engendro de colmena aqir"] = {
315229,
},
["Clariposas"] = {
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
["Himno de pureza"] = {
315233,
338911,
},
["Asesino"] = {
315237,
},
["Llamada del Profundo"] = {
315243,
315244,
315246,
},
["Cabeza humeante"] = {
315248,
},
["Marcar a la Acusadora, a Kael'thas y a Draka"] = {
315249,
},
["Fase 3: Profeta"] = {
315253,
},
["Discípulos ilusorios"] = {
315255,
315256,
},
["Descontrol de seguridad"] = {
315260,
315262,
},
["Portal de vita"] = {
315265,
},
["Antorcha de alaveloz"] = {
315266,
},
["Conocimiento sobrenatural"] = {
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
["Resolución renegada"] = {
315273,
315310,
},
["Toque de demencia"] = {
315276,
315278,
315279,
},
["Teletransporte reflejado a: Maldraxxus"] = {
315280,
},
["Teletransporte reflejado a: desde Maldraxxus"] = {
315283,
},
["Añadir afijo de piedra angular: Despierta"] = {
315287,
},
["Varita de congelamiento"] = {
315288,
315289,
315293,
337194,
},
["C'Thuffer"] = {
315290,
},
["Color de barra de energía"] = {
315294,
321560,
348742,
},
["Liebre marcada por el Vacío"] = {
315297,
},
["Gato marcado por el Vacío"] = {
315298,
},
["Cardiocorteza helada"] = {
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
["Hediondo"] = {
315304,
},
["Iluminar acechadores"] = {
315307,
},
["Oscurecer acechadores"] = {
315308,
},
["Brida espectral"] = {
315314,
315315,
},
["Espinas subterráneas"] = {
315316,
},
["Intro del señor del diezmo"] = {
315318,
},
["Avena espectral"] = {
315319,
347978,
},
["Manipulando el cristal de mando"] = {
315320,
},
["Burbuja de ánima"] = {
315321,
},
["Acampada"] = {
315322,
315327,
},
["Ysera"] = {
315323,
315332,
},
["Intro del gran administrador - Mihaela"] = {
315325,
},
["Intro del gran administrador 03 - Limpieza"] = {
315328,
},
["Intro del gran administrador 04 - Limpieza solo de Mihaela"] = {
315329,
},
["Tienda"] = {
315331,
},
["Hoguera"] = {
315334,
315335,
398818,
},
["K'ariñitos"] = {
315339,
},
["Entre ceja y ceja"] = {
315341,
},
["Inicio de atrapasueños A"] = {
315343,
},
["Atacar el templo"] = {
315345,
},
["Los natopiedra - Limpieza"] = {
315347,
},
["Ysera asesinada"] = {
315351,
315500,
},
["Tentáculo corrupto"] = {
315353,
},
["Alientopútrido"] = {
315355,
},
["Cambio de montura"] = {
315356,
315357,
},
["Invocar conejo láser"] = {
315359,
},
["Tunelador aqir"] = {
315360,
},
["Observación de larión"] = {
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
["Agarre de la condesa"] = {
315365,
},
["Vigía de dunas maldito"] = {
315367,
},
["Caravana"] = {
315368,
},
["Deflagración sagrada"] = {
315369,
},
["Rondador perverso"] = {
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
["Mantener invocación: Shandris"] = {
315380,
},
["Invocar: Shandris"] = {
315381,
},
["Mantener invocación: Qadarin"] = {
315382,
},
["Invocar: Qadarin"] = {
315384,
},
["Fin de atrapasueños"] = {
315397,
},
["Escrito sobre transporte"] = {
315399,
},
["Teletransporte a: necrópolis"] = {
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
["Cancelar vuelo"] = {
315408,
315409,
},
["Pisoteando"] = {
315413,
466865,
1237659,
},
["Terminar El fin del sueño"] = {
315421,
315422,
},
["Sierpe de guerra rajani"] = {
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
["Escrito sobre delicias indescriptibles"] = {
315434,
316389,
},
["Avance alado"] = {
315441,
316845,
},
["Cuota de la muerte"] = {
315442,
324128,
324164,
324165,
337430,
341340,
},
["Extremidad abominable"] = {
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
["La salud de Ysera empeora"] = {
315444,
315447,
},
["Dosel de tienda"] = {
315445,
},
["Desembalar dosel"] = {
315446,
},
["Descarga valerosa"] = {
315454,
342168,
348019,
},
["Llevar montura a barras"] = {
315462,
315488,
315489,
},
["Generar cuchillo"] = {
315467,
315602,
},
["Cancelar aura condicional"] = {
315472,
},
["Incrustación"] = {
315476,
},
["Draven se lanza contra el espejo"] = {
315482,
},
["Restricción de zona de obelisco ritual grande"] = {
315494,
},
["Calor abrasador"] = {
315497,
318359,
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
},
["Visuales"] = {
315501,
315503,
315693,
318354,
327438,
338943,
},
["Válido"] = {
315509,
},
["Trampa de amarre óseo"] = {
315511,
339440,
},
["Magistral"] = {
315529,
315530,
315531,
320253,
},
["Expeditivo"] = {
315544,
315545,
315546,
320257,
},
["Versátil"] = {
315549,
315552,
315553,
320259,
},
["Severo"] = {
315554,
315557,
315558,
320261,
},
["Activar anclaje"] = {
315562,
315893,
},
["Llegada de Tyrande"] = {
315566,
315568,
},
["Voras en fase"] = {
315567,
},
["Atisbo de claridad"] = {
315573,
315574,
318239,
},
["En el templo"] = {
315581,
},
["Maldición de los Cosechadores"] = {
315583,
315612,
},
["Cargado de vita"] = {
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
["Facultad venthyr"] = {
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
["Evasivo"] = {
315607,
315608,
315609,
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
["Joyería ornamentada de los Voldunai"] = {
315616,
},
["Zanahoria con especias exóticas"] = {
315623,
},
["Mente aprisionada"] = {
315624,
},
["Moneda de guerra de los Valiente"] = {
315627,
},
["Escrito del hablamareas"] = {
315628,
},
["Invocar a Daelos"] = {
315630,
315631,
},
["Tirar de conducto de enzimas"] = {
315634,
},
["Haz de conducto de ánima"] = {
315635,
315670,
},
["Insignia de soldado caído"] = {
315638,
315649,
},
["Acoplar conducto de ánima"] = {
315661,
315662,
},
["Figurilla de Jani"] = {
315663,
},
["Tirar de conducto de bilis"] = {
315666,
},
["Tentáculo destrozador"] = {
315673,
315820,
315862,
},
["Cancelar conducto de ánima"] = {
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
["Colinas frondosas de Parrahogo"] = {
315682,
},
["Insuflar vida"] = {
315687,
},
["Combinando..."] = {
315688,
},
["Invocando malignos del Salto del Pecado"] = {
315692,
},
["Volver a secuenciar"] = {
315695,
},
["Andar con cuidado"] = {
315700,
315702,
315709,
},
["Dolores de desmembramiento"] = {
315712,
315713,
315714,
},
["Fingir muerte permanente (Kit de animaciones de gravemente herido + aturdimiento) (sin movimiento)"] = {
315719,
},
["Irrupción"] = {
315720,
324425,
324429,
396718,
397474,
441245,
},
["Saltador de almas"] = {
315729,
},
["Pureza del Alma del Mundo"] = {
315730,
316922,
},
["Cargado de Vacío"] = {
315736,
1227475,
},
["Ensamblaje"] = {
315738,
323564,
},
["Transportando un cuerpo"] = {
315739,
339358,
339429,
},
["Conducto de ánima energizado"] = {
315741,
315743,
},
["Golpe imbuido de ánima"] = {
315745,
334660,
},
["Actualizador de estado del mundo de agonía periódica"] = {
315754,
},
["Autoridad otorgada"] = {
315755,
},
["Transmutar cristal"] = {
315756,
},
["Mordisco de can de sombras"] = {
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
["Conversación tras la introducción"] = {
315773,
317424,
317671,
318334,
318432,
},
["Cubierto de barro"] = {
315786,
},
["Daelos"] = {
315794,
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
["Distintivo de celador resplandeciente"] = {
315811,
},
["Mezcla fermentada"] = {
315814,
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
374386,
374391,
374400,
375054,
},
["Encapuchado"] = {
315831,
},
["Nacimiento baboso"] = {
315839,
},
["Poción de pereza"] = {
315845,
316100,
},
["Draco de los Cuatro Vientos"] = {
315847,
},
["Poción nauseabunda"] = {
315849,
},
["Desastre torrencial"] = {
315857,
},
["Base de datos de investigación archivística"] = {
315863,
},
["Portal tenebroso"] = {
315864,
},
["Lanzar contenedor de ánima"] = {
315869,
346242,
},
["Invocar: Maximus"] = {
315870,
},
["Invocar: Floki"] = {
315871,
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
["Muerte de sinapsis"] = {
315899,
},
["Desaparición de aqir ácido"] = {
315905,
},
["Cerco de tentáculo"] = {
315908,
315909,
315917,
315922,
315923,
},
["Persecución incesante"] = {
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
["Limpieza de trinchado de devorador"] = {
315920,
},
["Misiones posteriores a Emeni"] = {
315929,
},
["Ra Den energizado"] = {
315950,
},
["Aparición de velo de angustia"] = {
315953,
},
["Cicatriz negra"] = {
315954,
},
["Vara de reclamo"] = {
315956,
},
["Pacificar gorm"] = {
315957,
},
["Teletransporte a Ciudad de Mecandria"] = {
315958,
319451,
},
["Presa del pánico"] = {
315963,
},
["Neurona corrupta"] = {
315982,
318896,
},
["Zampacorreos"] = {
315987,
},
["Mirada malévola"] = {
315991,
316020,
},
["Coraje resuelto"] = {
315993,
},
["Soledad inquietante"] = {
315999,
},
["Comer pasta volátil"] = {
316002,
},
["Temple de Aspecto"] = {
316006,
},
["Coger coleccionable"] = {
316010,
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
["Movimiento de Emeni"] = {
316033,
},
["Invocar comida"] = {
316038,
},
["Decir a la comida que monte"] = {
316039,
},
["Salpicadura coagulada"] = {
316040,
},
["Invocar espíritu fragmentado"] = {
316041,
},
["Establecer mapa de piedra angular: Operación: Mecandria - Desguace"] = {
316052,
},
["Establecer mapa de piedra angular: Operación: Mecandria - Taller"] = {
316053,
},
["Gárgola - Sustituciones de animación de montura"] = {
316055,
},
["Tirón de cadena de rastrillo"] = {
316058,
},
["Suelo explosivo"] = {
316061,
316069,
316070,
316071,
429839,
},
["Motor de ánima"] = {
316064,
316083,
},
["Existencia corrupta"] = {
316065,
317276,
},
["Extracción"] = {
316066,
318222,
368994,
461278,
1286789,
},
["Lanzar mugre"] = {
316072,
319208,
348018,
},
["Ciénaga de barro"] = {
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
["Grilletes de espíritu"] = {
316082,
323962,
324021,
},
["Chillido terrorífico"] = {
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
341681,
341683,
341711,
350503,
350597,
365268,
},
["Alivio de aqir"] = {
316097,
},
["Aguijón vil"] = {
316102,
316103,
316105,
316106,
},
["Éxtasis maléfico"] = {
316107,
324536,
324540,
324557,
417875,
418015,
1253939,
1254057,
},
["Golpeador mortal"] = {
316141,
},
["Espinas de aqir"] = {
316181,
},
["Terror despierto"] = {
316200,
316223,
386546,
386549,
1313762,
1313763,
1314096,
1314097,
1314100,
1314101,
},
["Escupir inmundicia"] = {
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
["Perdido"] = {
316233,
1298796,
},
["Golpes acuchillantes"] = {
316235,
316916,
384510,
384512,
440231,
1229313,
},
["¡Maldito!"] = {
316238,
318329,
1245472,
1308503,
},
["Obelisco aterrador"] = {
316241,
},
["Animar guijarro"] = {
316244,
},
["Baile de esqueletos"] = {
316245,
},
["Piel de piedra inferior"] = {
316250,
},
["Cancelar Sombralúgubre"] = {
316251,
},
["Pergamino de teletransporte"] = {
316255,
},
["Invocar a Ta'eran"] = {
316268,
316277,
},
["Objetivo de Charco de relámpagos"] = {
316269,
},
["Aura de objetivo de Charco de relámpagos"] = {
316270,
},
["Atuendo de Dundae"] = {
316272,
},
["Desactivar cuerpo a cuerpo de jefe cultor"] = {
316273,
},
["Toque del dolor"] = {
316274,
},
["Merodeador del desierto"] = {
316275,
},
["Aterracielos Vagayermos"] = {
316276,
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
["Conocimiento de segador"] = {
316287,
},
["Conocimiento del Vacío"] = {
316292,
},
["Tenazas"] = {
316311,
317528,
},
["Terrón"] = {
316314,
316315,
317531,
317532,
317533,
},
["Agitar mordisqueador jugoso"] = {
316317,
},
["Tentáculos de la Cámara del Corazón"] = {
316324,
},
["Esencia protegida"] = {
316325,
},
["Leer pecados"] = {
316329,
},
["Zángano malévolo"] = {
316337,
},
["Bozal Forjabisal"] = {
316338,
},
["Zángano puasombría"] = {
316339,
},
["Enjambrista perverso"] = {
316340,
},
["Velocidad de pezuña"] = {
316341,
325938,
},
["Parásito sinuoso"] = {
316343,
},
["Golpe con cuernos"] = {
316344,
},
["Enfurecimiento voraz"] = {
316354,
},
["Repulsión inicial de caída de pluma alada"] = {
316356,
},
["Alas vestigiales"] = {
316357,
342417,
},
["Esencia persistente del alado"] = {
316359,
},
["Alerta de Bayalunar"] = {
316363,
},
["Reflejo astral"] = {
316367,
},
["Portador de las Sombras"] = {
316368,
},
["Marcar a Korayn"] = {
316370,
},
["Vórtice de Ardenweald"] = {
316379,
316380,
},
["Portador del Vacío"] = {
316384,
},
["Reflejo de Pirosombra"] = {
316386,
},
["Marcar - Bulto ensangrentado"] = {
316388,
},
["Llevar cojín"] = {
316394,
},
["Llevar planta"] = {
316396,
},
["La mirada del maestro"] = {
316397,
317941,
},
["Ejecutar mejorado"] = {
316402,
316405,
397569,
397708,
1292024,
},
["Barrer con planta"] = {
316408,
},
["Cóptero buscador"] = {
316410,
},
["Visión de estatua"] = {
316415,
},
["Cargar la cápsula de escape"] = {
316417,
},
["Cacería Salvaje en marcha"] = {
316420,
343887,
343888,
},
["Llevando cápsula"] = {
316426,
},
["Marcar - Dundae"] = {
316436,
},
["Destreza marcial"] = {
316440,
1273062,
},
["Palo de reparación adquirido"] = {
316447,
},
["Píllalos"] = {
316448,
},
["[DNT] Ny'alotha Trinket Aura"] = {
316455,
},
["Dienteóseo aturdido"] = {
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
["Dienteóseo embolsado"] = {
316462,
},
["Dienteóseo neonato"] = {
316466,
316554,
316555,
344814,
},
["Teletransporte a la corte"] = {
316475,
},
["Corriente del Vacío"] = {
316477,
},
["Hormigueadora de cadáveres"] = {
316480,
326757,
326758,
326759,
326760,
336794,
},
["Veneno perforacorazones"] = {
316483,
316496,
316506,
316513,
316521,
316524,
},
["Bomba de fuego mántide"] = {
316492,
316500,
316501,
316512,
316516,
},
["Pezuñapresta esquiva"] = {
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
["Locura: Doble personalidad"] = {
316557,
},
["Deflagración carnosa"] = {
316558,
},
["Feromonas de quelaámbar"] = {
316579,
316586,
316592,
},
["Lanzar escombros"] = {
316580,
322734,
323058,
369831,
},
["Caminar por el velo"] = {
316596,
316654,
347285,
365766,
365879,
},
["¡Shazam!"] = {
316601,
316602,
316613,
},
["Explosión nociva"] = {
316607,
316608,
1270859,
1284452,
},
["Destructor de cráneos"] = {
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
["Detonación psíquica"] = {
316623,
316626,
},
["Eliminar Disolver"] = {
316624,
},
["Azotador gemebundo"] = {
316627,
},
["Pequezarpa"] = {
316628,
},
["Experimento 13"] = {
316629,
},
["Vínculo del Vacío"] = {
316635,
1246349,
1246350,
},
["Perforamentes despierto"] = {
316637,
},
["Dirigir a Thiernax"] = {
316649,
316650,
},
["¡Revivid!"] = {
316653,
},
["Invocar a Sauceflor"] = {
316655,
317240,
321781,
},
["Sauceflor está cerca"] = {
316656,
317239,
},
["Destrucción de obsidiana"] = {
316661,
317420,
},
["Enjambre tétrico"] = {
316663,
316674,
455357,
1298798,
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
["Parásito germinante"] = {
316677,
316678,
},
["Tolbliteración"] = {
316687,
316692,
},
["Escopeta fiable"] = {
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
["Núcleo de fusión cargado"] = {
316709,
},
["Reproducir escena: Crisis en el Hachazo"] = {
316715,
},
["Destello de perspicacia"] = {
316717,
316744,
318299,
},
["Reproducir escena efecto de script"] = {
316719,
319080,
},
["Can leal de Ren"] = {
316722,
},
["Xinlao"] = {
316723,
},
["Destruir fetiche oscuro"] = {
316731,
},
["R'Frgrio"] = {
316736,
316738,
316739,
316740,
316741,
},
["Marcar - Combinación babosa"] = {
316742,
1246962,
},
["Wrathion"] = {
316743,
316747,
316748,
370505,
412562,
},
["Lanzar poción misteriosa"] = {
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
["Sangre fusionada"] = {
316752,
},
["Poder prometido"] = {
316759,
316762,
316767,
316772,
},
["Activador general 1"] = {
316761,
},
["Llegada sangrienta"] = {
316765,
},
["Poder denegado"] = {
316768,
},
["Suprimir resurrección"] = {
316769,
},
["Pozo de vida"] = {
316773,
316774,
356794,
},
["Fin anticipado de la fase B"] = {
316775,
316812,
},
["Verdades susurradas"] = {
316780,
316782,
},
["Succionador de ánima"] = {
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
["Fin anticipado de la fase B (mítica)"] = {
316796,
},
["Volver a la catedral"] = {
316797,
},
["Succionador de ánima cargado"] = {
316798,
},
["Verdad indescriptible"] = {
316799,
316801,
318303,
318484,
},
["Alpaca de pelaje primaveral"] = {
316802,
},
["Desbordamiento rúnico"] = {
316803,
440097,
},
["Marcar vehículo de prueba"] = {
316805,
},
["Otorgar poder"] = {
316807,
316808,
316888,
},
["Pulso maldito"] = {
316813,
},
["Apéndice retorcido"] = {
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
["Se acerca el final"] = {
316823,
1227316,
},
["Cancelar conversación"] = {
316827,
318202,
320642,
335397,
337177,
339271,
339496,
345174,
348222,
349051,
349205,
353941,
367242,
411291,
411295,
414472,
419702,
428462,
428463,
428602,
464608,
466104,
1241469,
1246842,
1265379,
},
["Tierra fracturada"] = {
316837,
},
["Helada blanca mejorada"] = {
316838,
},
["Fingir muerte permanente (aturdimiento, solo animación)"] = {
316839,
},
["Sacar ánima en masa"] = {
316846,
},
["Cebo de fantasmagorías inestable"] = {
316850,
},
["Resguardo de obsidiana"] = {
316852,
401279,
},
["Ira de los natopiedra"] = {
316856,
},
["Marcar criatura"] = {
316860,
354062,
354063,
354111,
368260,
},
["Miasma de polvo pétreo"] = {
316861,
316862,
},
["Golpe purulento mejorado"] = {
316867,
},
["Tirar del hilo"] = {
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
["Objetivo difícil de las visiones horripilantes 2"] = {
316895,
},
["Objetivo difícil de las visiones horripilantes 1"] = {
316897,
},
["Objetivo medio de las visiones horripilantes 1"] = {
316899,
},
["Objetivo medio de las visiones horripilantes 2"] = {
316900,
},
["Ojos del bosque"] = {
316904,
316909,
},
["Espía cercano"] = {
316905,
},
["Orbes de cordura disponibles"] = {
316910,
},
["Toque de cuerno"] = {
316914,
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
["Mordedura envenenada"] = {
316927,
},
["Fusionador de mentes del caos"] = {
316932,
316937,
},
["Pequeño sombrero de invierno"] = {
316934,
},
["Mirar al alma"] = {
316939,
325109,
},
["Engendro de asesino"] = {
316940,
},
["Descenso dracónico"] = {
316944,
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
["Ojo de N'Zoth arrancado"] = {
316964,
316985,
316988,
316989,
},
["Llamada de las hojas"] = {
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
["Obelisco del Sol"] = {
316991,
},
["Sostener núcleo de Animus"] = {
316998,
},
["Aversión umbría"] = {
317001,
},
["Aura de MAA"] = {
317002,
317732,
},
["Marcar muertos"] = {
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
["Llevar barrica de fruta"] = {
317012,
},
["Absorción necrótica"] = {
317017,
},
["Flecha potenciada"] = {
317018,
317971,
352666,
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
["Reiniciar evento"] = {
317056,
},
["Reclutar lanceros Ramkahen veteranos"] = {
317057,
},
["Reclutar clamachispas rajani veteranos"] = {
317059,
},
["Tutora demoníaca"] = {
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
320689,
320690,
322684,
456044,
},
["Provisiones de Vagayermos"] = {
317067,
},
["Aparición de jefe"] = {
317068,
},
["Visuales de celda de contención"] = {
317070,
317095,
317096,
317105,
317145,
324119,
332458,
340472,
343473,
},
["Participar en la batalla por Tirna Glayn"] = {
317071,
},
["Aprender Ejecutar"] = {
317072,
},
["Teletransporte reflejado a: Mansión Colinaspino"] = {
317079,
},
["Alma orgullosa"] = {
317082,
},
["Inmortal"] = {
317083,
358679,
},
["Interrogatorio potenciado"] = {
317086,
},
["Reproducir escena: El fin del camino"] = {
317087,
317089,
317098,
},
["Amarrando"] = {
317093,
317243,
317244,
317543,
},
["Aprender Veneno instantáneo"] = {
317100,
},
["Invocar: murciélago aterrador"] = {
317101,
},
["Provocar angustia"] = {
317102,
317107,
317112,
317113,
317114,
319347,
319348,
},
["Reproducir escena: [???] Los centuriones se van"] = {
317111,
},
["Acechador de almas alerta"] = {
317115,
},
["Invitación"] = {
317116,
},
["Transición de fase 2"] = {
317123,
317132,
317134,
317144,
317146,
},
["Humildad de Chyrus"] = {
317128,
},
["Engendrar cosechador"] = {
317129,
},
["Aprender Escudo divino"] = {
317130,
},
["Sangre vampírica mejorada"] = {
317133,
},
["Sala de portales"] = {
317135,
},
["Controlar alma"] = {
317139,
317182,
317183,
},
["Sustitución de animación: señora Dyrax"] = {
317140,
},
["Fin de Disolver de paladín (STM)"] = {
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
["Terrenos -> Base del templo"] = {
317150,
},
["Tajo enorme"] = {
317151,
317188,
320729,
},
["Transferir vita"] = {
317152,
},
["Base del templo -> Terrenos"] = {
317153,
},
["Anular: Preludio del Terror"] = {
317154,
},
["Transferir Vacío"] = {
317156,
},
["Ira destructiva"] = {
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
["Potenciación necrótica"] = {
317170,
355948,
355959,
},
["Testimonio de la droman Aliothe"] = {
317171,
},
["Transferir pesadilla"] = {
317174,
},
["Micifuz calentado por el sol"] = {
317177,
},
["Pureza de Vesífone"] = {
317180,
},
["Coraje de Xandria"] = {
317181,
},
["Marcar - Oponentes jefes de escala"] = {
317184,
317187,
},
["Testimonio del droman Tashmur"] = {
317185,
},
["Bloqueador: Permanecer en fase de combate"] = {
317186,
},
["Hombros fuertes"] = {
317192,
},
["Invocar a Themelios"] = {
317195,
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
["Visión del engaño"] = {
317203,
},
["Equipo de afeitado de Ricitos"] = {
317204,
},
["Rapado"] = {
317205,
},
["Calavera tocada por el Vacío"] = {
317210,
317211,
318407,
},
["Manos tocadas por el Vacío"] = {
317212,
},
["Segadora de Escarcha"] = {
317214,
1230301,
1230306,
1233351,
1233609,
1233619,
1233621,
},
["Elixir de Lodocaso"] = {
317216,
},
["Tótem de recuerdo tocado por el Vacío"] = {
317217,
317218,
317925,
317938,
},
["Correa tentacular del Vacío para mascotas"] = {
317219,
},
["Anteojos del Vacío demasiado sensibles"] = {
317222,
},
["Invocar: Azotemor"] = {
317236,
317248,
},
["Barrera necrótica"] = {
317254,
331032,
334794,
},
["Estrellas del infinito"] = {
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
["Acumulaciones de MAA"] = {
317263,
},
["Testimonio de Korayn"] = {
317264,
},
["Mejor categoría de cachivache MAA"] = {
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
["Marcar a Themelios"] = {
317282,
317573,
},
["Entorno mental en colapso"] = {
317292,
},
["Fase mental"] = {
317296,
},
["Poderío de Maldraxxus"] = {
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
["Comenzar enfrentamiento"] = {
317307,
317319,
},
["\"Defender of Azeroth\": 01 Death Gate Master [DNT]"] = {
317309,
},
["Canalización de haz kyriano"] = {
317310,
317746,
321534,
331309,
},
["Bandeja de pergaminos"] = {
317325,
},
["Testimonio de lady Bayalunar"] = {
317335,
},
["Cancelar todas las conversaciones"] = {
317338,
332208,
347754,
},
["Reproducir cinemática: Renacido"] = {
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
["Atemorizado"] = {
317345,
317347,
},
["Pensando en los errores del pasado"] = {
317346,
},
["Invocar a Lindie"] = {
317351,
322525,
},
["Lindie Sobramuelle"] = {
317353,
343532,
},
["Empujando"] = {
317354,
362165,
372998,
373002,
},
["Disrupción del Vacío"] = {
317357,
317363,
},
["Zarpa hedionda"] = {
317362,
},
["Misiles de exánime"] = {
317365,
317366,
317368,
317369,
317393,
317399,
},
["Lanzar el ataque"] = {
317373,
317376,
317592,
},
["Alma obcecada"] = {
317381,
},
["Prototipo de fijación de objetivo de jugador para misiles de exánime"] = {
317396,
},
["Resguardo (burbuja)"] = {
317400,
317402,
},
["Piedra del pecado de la Acusadora de resguardo"] = {
317403,
},
["Martillo y cincel"] = {
317406,
1219534,
},
["Script de escena JR de la Cámara del Corazón"] = {
317425,
},
["Aprender Resurrección"] = {
317429,
},
["Arrastrar a Mephiles"] = {
317431,
320169,
320178,
},
["Esencia de Chi-Ji"] = {
317439,
317444,
},
["Baba goteante"] = {
317453,
317466,
},
["Condenar con mano izquierda"] = {
317489,
},
["Retrasar aturdimiento"] = {
317498,
},
["Vínculo corruptor"] = {
317503,
},
["Llevar escombros"] = {
317508,
320799,
},
["Alargar pata"] = {
317509,
},
["Haz de Alargar pata"] = {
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
["Ayudar a Marileth"] = {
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
398419,
1227502,
},
["Pata de ácaro cavador"] = {
317544,
},
["Lanzallamas Vagayermos"] = {
317550,
},
["Embestida en picado"] = {
317559,
317561,
},
["Pisotón del Vacío"] = {
317563,
317587,
448910,
456243,
},
["Diseminación del Vacío"] = {
317565,
317612,
},
["Llevar orbe de práctica"] = {
317568,
},
["Alma aterrorizada"] = {
317569,
317577,
},
["Llevar muchos cajones"] = {
317570,
},
["Limpieza de hombros fuertes"] = {
317575,
},
["Cubierta de ojo de la Cámara del Corazón"] = {
317578,
},
["Contragolpe atormentador"] = {
317589,
342375,
},
["Destrucción del receptáculo de ámbar"] = {
317596,
},
["Disfrutar de la sangre"] = {
317610,
317614,
},
["Cadáveres ardiendo"] = {
317615,
},
["Trampa gravídica"] = {
317618,
317640,
},
["General Kaal derrotada"] = {
317620,
},
["Veneno alterado por Las Fauces"] = {
317622,
317623,
317624,
317626,
317655,
317657,
},
["Poder trascendental"] = {
317639,
},
["Purificación titánica"] = {
317647,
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
["Iniciar asalto"] = {
317687,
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
["Aprender facultad/habilidad"] = {
317692,
},
["Invocar alma vengativa"] = {
317694,
},
["Efectos de herido"] = {
317696,
},
["Aprender Invocar abisario"] = {
317697,
},
["Visual de Huesopúa"] = {
317698,
},
["Invocar a Tormir"] = {
317701,
},
["Sin daño de PNJ por debajo de anulación de Points%"] = {
317703,
318002,
352930,
369446,
},
["Aprender Lobo fantasmal"] = {
317704,
},
["Ataduras de parras"] = {
317705,
},
["Misiles de sanación kyrianos"] = {
317714,
317715,
},
["Efectos de herido en vuelo"] = {
317717,
},
["Vista velada"] = {
317719,
},
["Marcar evento"] = {
317720,
},
["Aplicación de fase"] = {
317722,
317725,
},
["Liberar sílfide"] = {
317734,
332884,
},
["Sanación de Tejesueños"] = {
317735,
},
["Flor de la tranquilidad"] = {
317741,
},
["Jugoasaz madura"] = {
317742,
},
["Lanzamiento de cajón"] = {
317747,
321404,
},
["Tirando de vides"] = {
317758,
},
["Reputación obtenida"] = {
317766,
},
["Salto con jabalina"] = {
317770,
317771,
317815,
317820,
},
["Aparición de dechado"] = {
317772,
},
["Erupción de estigia"] = {
317779,
317781,
},
["Marcar bestia de guerra"] = {
317784,
},
["Alforjas de alpaca"] = {
317795,
},
["Alivio espiritual"] = {
317796,
327571,
},
["Agujero de alma periódico"] = {
317803,
},
["Pluma mágica (sin hablar)"] = {
317809,
},
["Vides espinahoz"] = {
317811,
},
["Quitar vides espinahoz"] = {
317812,
317813,
},
["Activador de foso"] = {
317814,
},
["Extraer historias"] = {
317817,
},
["Escena de explosión de abominación"] = {
317823,
},
["Instrucciones de Niya"] = {
317837,
},
["Estoque de lobo"] = {
317842,
},
["Hoja radiante"] = {
317853,
317857,
317862,
317863,
},
["Potenciación dracónica"] = {
317859,
317860,
},
["Sangre robada"] = {
317861,
},
["Previa a la gesta final de Maldraxxus"] = {
317867,
},
["Mirada atontadora"] = {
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
["Hollín entorpecedor"] = {
317880,
317882,
317883,
317884,
},
["Bendición del Vacío"] = {
317885,
},
["Saltar a destino, fijar ancla"] = {
317886,
},
["Esquirla de cordura"] = {
317896,
},
["Daga Esquirla Pétrea"] = {
317899,
},
["Bebiendo vial misterioso"] = {
317910,
},
["Ráfaga hemorrágica"] = {
317915,
},
["Corte punzante"] = {
317916,
},
["Extracción de recuerdos en fase"] = {
317917,
},
["Colocar araña"] = {
317919,
317922,
317924,
},
["Carga estigia"] = {
317923,
},
["Credo abjurante"] = {
317936,
331213,
},
["Pegamento de gorm"] = {
317948,
317950,
317952,
317954,
317955,
317960,
},
["Lanzador de hechizos"] = {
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
["Tormenta polvorienta"] = {
317962,
317972,
1283123,
},
["Carga de conocimiento"] = {
317963,
},
["Clave de desciframiento"] = {
317978,
},
["Imbuir de ánima"] = {
317982,
319782,
319783,
346735,
},
["Not USed"] = {
317988,
},
["En fase normal"] = {
317992,
},
["Guardián inerte"] = {
317995,
},
["Invocar a Almidón"] = {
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
["Desafío del señor de la guerra"] = {
318006,
},
["Golpe de duelo"] = {
318007,
318012,
318023,
},
["Entrar en el camino de la totalidad"] = {
318008,
},
["Alma asolada"] = {
318010,
318011,
},
["Activador de área visual de empapado de duelo"] = {
318018,
},
["Visuales de empapado de duelo"] = {
318019,
318020,
},
["Lanza necrótica"] = {
318022,
},
["Recoger huevecillo"] = {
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
["Fijación de duelo"] = {
318030,
},
["Refugio en duelo"] = {
318037,
},
["Provisiones de ánima"] = {
318046,
321927,
},
["Polilla brillante sedosa"] = {
318051,
},
["Alacortada del Libramorte"] = {
318052,
},
["Poderío de espadas"] = {
318055,
318057,
},
["Resolución humilde"] = {
318058,
},
["Llevar corazón"] = {
318066,
},
["Adormecimiento"] = {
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
["Lanzar corazón"] = {
318084,
},
["Atravesar dimensiones"] = {
318092,
318093,
319314,
319341,
},
["Marcar - Marileth"] = {
318104,
},
["Cuerno de vísperas del Vuelo del Velo"] = {
318105,
318107,
},
["Favor del Príncipe Negro"] = {
318108,
},
["Anillo de nigromancia"] = {
318119,
},
["Evasión de las Sombras"] = {
318121,
318126,
},
["Consumido por el Vacío"] = {
318123,
318129,
},
["Bendición del condenado"] = {
318133,
},
["Marcar a Mograine"] = {
318136,
368016,
},
["Visión de suelo sombrío"] = {
318140,
},
["Imagen persistente inestable"] = {
318143,
},
["Colmillo de murciélago aterrador hueco"] = {
318145,
},
["Aura de cuerno"] = {
318153,
},
["Liberar recuerdo"] = {
318156,
318167,
318175,
318176,
318177,
318353,
},
["Disolvente de bichos"] = {
318164,
318172,
319189,
331009,
331015,
},
["Visual de ala de hueso"] = {
318166,
},
["Flema de ánima"] = {
318181,
},
["El Cazador Astado"] = {
318186,
321057,
},
["La Guerrera Nocturna"] = {
318188,
},
["Horizonte de sucesos"] = {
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
["Peso de infinidad"] = {
318197,
},
["Ráfaga Sagrada"] = {
318201,
318205,
318206,
318208,
1246213,
},
["Vitalidad emergente"] = {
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
["Misil de fragmentos de alma"] = {
318215,
},
["Protección de Sauceflor"] = {
318217,
},
["Inercia mortal"] = {
318218,
318219,
318268,
318493,
318497,
1250271,
1250272,
},
["Tirolina de Ardenweald"] = {
318235,
318261,
},
["Poderío del señor de la guerra"] = {
318238,
},
["Invocar alavelo"] = {
318241,
},
["Invocar espectro"] = {
318246,
318247,
330789,
330790,
},
["Vigía de daño inestable"] = {
318253,
},
["Descarga cinérea"] = {
318255,
347153,
},
["Sobrecarga de ánima"] = {
318259,
325599,
325600,
338291,
338293,
},
["Invocar eyector de peste - Aura - Cancelar"] = {
318283,
},
["Aprobación de la Arconte"] = {
318295,
345499,
},
["Marcar zángano"] = {
318297,
},
["Escáner de calor"] = {
318298,
},
["Cría puasombría"] = {
318300,
318320,
318321,
318328,
318330,
318333,
},
["Veneno de baba"] = {
318306,
},
["Salva de baba"] = {
318309,
318311,
318315,
},
["Alertar zelek"] = {
318314,
},
["Avatar de las Tierras Sombrías"] = {
318339,
318342,
318344,
},
["Corriente de alma"] = {
318350,
318366,
},
["Limpieza de Guerrera Nocturna"] = {
318355,
},
["Liberar ánima"] = {
318362,
319923,
322343,
328858,
},
["Banquetazo en el cañón: rastreador de logros"] = {
318373,
},
["Selección de objetivo de descarga de ámbar"] = {
318377,
},
["Consejo experto de Emeni"] = {
318379,
},
["Efecto de borde de la Cámara del Corazón"] = {
318380,
},
["Absorbiendo carga"] = {
318382,
318383,
318395,
},
["Consejo experto de Marileth"] = {
318390,
},
["Hedor espantoso del gran gusano"] = {
318391,
318619,
},
["Aliento del más allá"] = {
318394,
},
["Sangre reconstituida"] = {
318396,
},
["Consejo experto de Are'lon"] = {
318400,
},
["Vendaval cinéreo"] = {
318402,
},
["Empujar carretilla"] = {
318403,
337498,
344651,
348014,
352558,
1255304,
},
["Machaque reblandecedor"] = {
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
["Resguardo de estofado"] = {
318426,
318987,
},
["Reclutar tropa de veteranos cuerpo a cuerpo"] = {
318427,
},
["Reclutar tropa de veteranos a distancia"] = {
318428,
},
["Reclutar tropa de veteranos montados"] = {
318429,
},
["Reclutar tropa de veteranos acuáticos"] = {
318430,
},
["Enjambrado"] = {
318452,
457742,
},
["Pila de huevos aqir"] = {
318453,
},
["Poder purificador"] = {
318465,
},
["Portal al más allá"] = {
318534,
},
["Hambre de Vacío"] = {
318537,
},
["Función privada"] = {
318546,
318593,
},
["Abandonar incubadora"] = {
318549,
},
["Mutación Vil'thik"] = {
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
["Ojos que todo lo ven"] = {
318571,
},
["Caza del zorro"] = {
318582,
},
["El plan"] = {
318591,
},
["Proclamación vil"] = {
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
["Invocar al Pardillo"] = {
318639,
},
["Piso 1"] = {
318648,
},
["Vísceras corruptas"] = {
318657,
318678,
318688,
318708,
318714,
},
["Pequeñajo resbaladizo"] = {
318679,
},
["¡Corre, corre!"] = {
318680,
},
["Atrapar a Renny"] = {
318692,
318693,
},
["Hacer bíceps"] = {
318695,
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
["Dar pie a Paranomos"] = {
318709,
318719,
},
["Potenciación de ánima"] = {
318718,
},
["¡A por el zorro!"] = {
318722,
318726,
318733,
318802,
318803,
318882,
318883,
},
["Dar pie a Racklesnatz"] = {
318731,
318732,
318749,
318750,
},
["Temporizador de escape"] = {
318735,
},
["Cancelar Caza del zorro"] = {
318752,
},
["Perseguir ratón"] = {
318753,
},
["Dar pie al Pardillo"] = {
318756,
318757,
},
["Engendro psicófago"] = {
318766,
318767,
},
["Ráfaga psíquica"] = {
318768,
319013,
},
["Sinapsis potenciadas"] = {
318769,
},
["Anomalía psicófaga"] = {
318770,
318969,
},
["Recoger ánima"] = {
318776,
318778,
322476,
},
["Invocar mago"] = {
318782,
318783,
},
["Pacto de muerte"] = {
318787,
318789,
443609,
},
["Fuego fatuo de ánima"] = {
318792,
},
["Cancelar todos los mantenimientos de invocación"] = {
318794,
},
["Tajo afilado"] = {
318796,
},
["Resucitar espectros"] = {
318798,
330788,
},
["Filo fulminante"] = {
318807,
},
["Portal al Paraíso"] = {
318820,
},
["Muerte oprimente"] = {
318825,
318830,
},
["Cuenca Abisal"] = {
318826,
},
["Golpes en erupción"] = {
318835,
318841,
318857,
},
["Descarga de pecado"] = {
318844,
319447,
341133,
344946,
},
["Escudo voraz"] = {
318860,
},
["Moscas persistentes"] = {
318862,
},
["Hedor espantoso del más allá"] = {
318872,
},
["Renny"] = {
318876,
},
["Pasivo oculto de Renny"] = {
318886,
},
["Traslación de Renny"] = {
318887,
},
["Eres interesante"] = {
318902,
318904,
},
["Hojabumerán"] = {
318911,
318979,
318992,
},
["Espíritu enredador"] = {
318920,
318924,
318925,
},
["Teletransporte propio de espíritu enredador"] = {
318928,
},
["Travesuras vulpinas"] = {
318939,
},
["Hoja del pecado"] = {
318946,
319009,
},
["Eructo purulento"] = {
318949,
334927,
},
["¡Siguiente reino!"] = {
318953,
},
["Selector de facultades"] = {
318954,
},
["Mansión de Esbirros"] = {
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
["Prototipo de aura de Puño de Krengaath"] = {
318989,
},
["Armadura de garra letal"] = {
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
},
["Frenesí desesperado"] = {
319011,
},
["Paso nublado"] = {
319012,
337887,
},
["Muda regenerativa"] = {
319021,
319022,
347539,
},
["Soplo oscurecido"] = {
319026,
},
["Llamar a psicófagos"] = {
319028,
},
["Puyazo mejorado"] = {
319032,
},
["Golpear árbol"] = {
319034,
},
["Crear pergamino sellado de putrefacción de alma"] = {
319035,
},
["Carro reclutado"] = {
319036,
},
["Reclutamiento"] = {
319037,
},
["Pesos de eletio"] = {
319041,
347968,
},
["Leer piedra del pecado de la inquisidora Stelia"] = {
319043,
},
["Gorgoa"] = {
319044,
326951,
},
["Leer piedra del pecado del inquisidor Vilhelm"] = {
319049,
},
["Invocar alma derrotada"] = {
319052,
},
["Teletransporte a inicio de gesta"] = {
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
["Veneno hiriente mejorado"] = {
319066,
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
["Reproducir escena: Dinero fácil"] = {
319081,
347682,
},
["Rebelde Alaoscura"] = {
319083,
321933,
321941,
328220,
},
["Señuelo de niebla"] = {
319085,
319086,
319089,
},
["Combinando"] = {
319109,
420286,
463482,
1242050,
1254539,
1255825,
1255826,
1255827,
1255828,
},
["[DNT] Ping - Watcher Doors Closing"] = {
319116,
},
["Ejecutor natopiedra durmiente"] = {
319118,
},
["Marcar Alexstrasza para JR"] = {
319123,
},
["Siseo"] = {
319125,
},
["[DNT] Wielding Fearbreaker"] = {
319130,
},
["Cancelar Resguardo de estofado"] = {
319133,
},
["Colisión nemorosa"] = {
319138,
319140,
},
["Esfera purificadora"] = {
319139,
319141,
319142,
},
["Alma con ácaro"] = {
319144,
},
["Teletransporte a ácaro"] = {
319146,
},
["Efectos de no acechar Puño de Krengaath"] = {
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
["Bendición de luz"] = {
319160,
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
["Cancelar activador de repulsión"] = {
319169,
},
["[DNT] Titan Channel"] = {
319170,
},
["Lanzar Contrarresto de maldición"] = {
319177,
},
["¡Contrarresta la maldición!"] = {
319181,
},
["Rugido petrificador"] = {
319186,
},
["Campo de flores"] = {
319191,
320101,
342761,
342774,
342781,
},
["Haz de devorador"] = {
319193,
319436,
},
["Conversación de Liquidación a mi manera"] = {
319202,
},
["Difusor de eletio"] = {
319206,
319209,
347969,
347970,
356851,
356852,
},
["Ceniza petrificadora"] = {
319207,
},
["Gregario"] = {
319210,
},
["Voz reconfortante"] = {
319211,
320267,
},
["Crisálida potenciada"] = {
319213,
320009,
},
["Polvo de hada"] = {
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
["Cuidador de vainas"] = {
319217,
320221,
320224,
320225,
320226,
348121,
350041,
},
["Ráfaga centelleante"] = {
319224,
319400,
},
["Seguimiento de misil de grito petrificador"] = {
319225,
},
["Colmillos corruptos"] = {
319226,
319228,
},
["Aplastamiento animaico"] = {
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
["Succionar a los perversos"] = {
319250,
319253,
},
["Succionar ira"] = {
319251,
319490,
},
["Haz de cebo"] = {
319254,
},
["Desarmar contramedida"] = {
319257,
},
["Evento de repeler cebo"] = {
319267,
},
["Añadir efectos de no acechar a invocación de elemental de ceniza"] = {
319272,
},
["Bozal de eletio"] = {
319276,
},
["Soplo de las Sombras"] = {
319277,
319282,
},
["Veterano de la Cuarta Guerra"] = {
319278,
},
["Alambique de eletio"] = {
319279,
},
["Baliza de eletio"] = {
319280,
},
["Calabacino salvador de eletio"] = {
319281,
},
["Visual de mota de polvo genérica - Visual de llegada de carga o salto"] = {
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
["Absorción animaica"] = {
319291,
},
["Marcar a Varlassen 2"] = {
319300,
},
["Comprobador de anillo de champiñón"] = {
319301,
},
["Invocar a Macabro"] = {
319306,
},
["Datos de emisión local de invocación de elemental de ceniza"] = {
319307,
},
["Polinización titilante"] = {
319308,
},
["Rosa de medianoche"] = {
319315,
},
["Energía animaica"] = {
319316,
},
["La matriarca aparece"] = {
319333,
319378,
319379,
},
["Cancelar matriarca"] = {
319337,
},
["Trueno sísmico"] = {
319343,
},
["Estrago del infinito"] = {
319346,
321428,
},
["Reencarnación mejorada"] = {
319352,
},
["Invocar a Coloss'ahl"] = {
319361,
},
["Plantar champiñón"] = {
319368,
390237,
},
["Escape espantoso"] = {
319375,
},
["Caos aterrador"] = {
319383,
319384,
319385,
319404,
},
["Saliendo..."] = {
319387,
},
["Fórmula deshidratante"] = {
319388,
319418,
},
["Potenciado necrótico"] = {
319392,
},
["Destrucción del Vacío"] = {
319401,
319402,
319944,
1215161,
},
["Pecado fusionado"] = {
319406,
319409,
},
["Phaestus, Génesis de Eones"] = {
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
["Mordeduras revoltosas"] = {
319429,
319536,
},
["Transformación cosmética: estatuas de Revendreth"] = {
319433,
},
["Caparazón desalmado"] = {
319435,
},
["Invisibilidad y acechar"] = {
319437,
319461,
},
["Invocar a Retuercemortis"] = {
319438,
},
["Temporizador de controlador de pinchos"] = {
319450,
319464,
319468,
319577,
},
["Pincho"] = {
319452,
319455,
319469,
319837,
},
["Llamada del druida anciano"] = {
319454,
426784,
426790,
},
["Tirar del zarcillo"] = {
319456,
},
["Pulso de combate de Dionae"] = {
319463,
319467,
319471,
},
["Iniciar gesta final de Maldraxxus"] = {
319466,
},
["Clemencia abjurante"] = {
319475,
},
["Aparición de jefe - Solo sonido"] = {
319486,
344970,
},
["Uprooting Creature - Uprooting [DNT]"] = {
319492,
},
["Mirada del Carcelero: nivel actual 00"] = {
319493,
},
["Mirada del Carcelero: nivel actual 01"] = {
319494,
},
["Mirada del Carcelero: nivel actual 02"] = {
319495,
},
["Mirada del Carcelero: nivel actual 03"] = {
319496,
},
["Uprooting Creature - Cleanup [DNT]"] = {
319498,
},
["Mirada del Carcelero: nivel actual 04"] = {
319503,
},
["Grilletes de carga"] = {
319505,
319509,
},
["Arrebato odioso"] = {
319506,
},
["Desollar con cuidado"] = {
319508,
},
["Desuello cuidadoso"] = {
319511,
322727,
322776,
322792,
},
["Muerte de matriarca"] = {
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
["Uprooting Creature - Complete [DNT]"] = {
319518,
},
["Abandonar la batalla"] = {
319523,
},
["Lanzar martillo kyriano"] = {
319525,
},
["Invocar atacantes periódicamente"] = {
319527,
319530,
336765,
336766,
},
["Sombrío (nigromántico)"] = {
319540,
},
["Soplo de alas"] = {
319541,
319559,
319569,
374797,
},
["Cáliz rebosante"] = {
319544,
336839,
357747,
},
["Tiempo de tormentas de polvo"] = {
319554,
},
["Construir barricada apresurada"] = {
319556,
},
["Tras una barricada"] = {
319557,
},
["Martillo de dragador"] = {
319565,
},
["Hostigar"] = {
319566,
334287,
366545,
366558,
},
["Override: Inquisitor Vilhelm [DNT]"] = {
319570,
},
["Bound Soul [DNT]"] = {
319576,
350912,
351354,
},
["Crédito de canal de comunión hecho"] = {
319578,
},
["Búsqueda de presa de ánima"] = {
319579,
319582,
},
["[DNT] Countdown"] = {
319581,
416721,
},
["[DNT] Fade In"] = {
319584,
1281759,
},
["[DNT] Abandon Spell"] = {
319586,
},
["Eject All Players [DNT]"] = {
319588,
},
["Salto destructor de piedras"] = {
319592,
319941,
319962,
},
["[DNT] Talking Heads 01"] = {
319593,
},
["[DNT] Talking Heads 02"] = {
319594,
},
["[DNT] Talking Heads 03"] = {
319595,
},
["Sacrificado a N'Zoth"] = {
319601,
},
["Abrir atajo"] = {
319605,
319649,
},
["Atajo - Piso 11"] = {
319607,
},
["[DNT] Fade to White"] = {
319612,
351497,
},
["[DNT] Fade From White"] = {
319613,
},
["Energizar a Echelon"] = {
319616,
},
["Preparar ataque de ánima"] = {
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
["Realineamiento de selección de objetivos de maldracita"] = {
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
},
["Alma reclamada"] = {
319637,
},
["Muerte instantánea de AdE"] = {
319638,
332910,
},
["Teleport to Ledge [DNT]"] = {
319641,
356135,
},
["Reflejos empíreos"] = {
319644,
},
["[DNT] Gauntlet Right"] = {
319647,
},
["Trato de los Especuladores"] = {
319648,
},
["Cabezazo sañoso"] = {
319650,
},
["Drenaje hambriento"] = {
319654,
319655,
},
["Oleada de esencia"] = {
319657,
320862,
},
["Anular color de barra de energía (azul)"] = {
319662,
346322,
},
["Alcance espectral"] = {
319669,
},
["Descarga de poder sobrecogedor"] = {
319673,
332357,
},
["Aturdido y derribado"] = {
319680,
},
["Bloqueador: Sin aura de fase"] = {
319681,
},
["Esencia viva"] = {
319684,
330470,
},
["Machaque mutilador"] = {
319685,
},
["Movimiento"] = {
319693,
330076,
330078,
334371,
1256196,
},
["Torrente de sangre"] = {
319702,
319703,
326389,
1303230,
1303235,
},
["Abalanzamiento de escaramuza"] = {
319711,
319714,
},
["Carga de gigante"] = {
319713,
319715,
319718,
},
["Ráfaga de la Guerrera Nocturna"] = {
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
["Chisporrotear"] = {
319717,
352780,
390302,
411568,
411569,
},
["Colisión brutal"] = {
319719,
},
["Salto de Las Fauces a Cocyrus"] = {
319721,
319722,
328867,
328941,
348311,
350000,
350001,
350004,
},
["Proyección contaminada"] = {
319723,
},
["Rugido empíreo"] = {
319727,
},
["Carne de baba viviente"] = {
319732,
324366,
324377,
},
["Llamamiento pétreo"] = {
319733,
319734,
},
["Invocar al domador de gorms Tizo"] = {
319740,
},
["CH03 Fase personal"] = {
319750,
},
["Salto de Las Fauces a los Llanos del Tormento"] = {
319751,
319752,
},
["Salto de Las Fauces al Crisol de los Malditos"] = {
319754,
319756,
},
["Entrada de conducto de producción"] = {
319755,
},
["Entrada de conducto de supervivencia"] = {
319757,
},
["Entrada de conducto de utilidad"] = {
319758,
},
["Controlador de mascotas deambulantes"] = {
319762,
},
["Atraer baba"] = {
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
["En la brecha"] = {
319818,
},
["Mordedura regia"] = {
319821,
},
["Protección del lord chambelán"] = {
319823,
},
["Temporizador de controlador de púas"] = {
319833,
331555,
331559,
331563,
},
["Púa de metal"] = {
319834,
319838,
331554,
331558,
331562,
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
["Estado de la barrera de alma"] = {
319884,
},
["Repulsión de alma"] = {
319886,
},
["Carne descompuesta"] = {
319889,
319890,
},
["Cristal de ánima fracturado"] = {
319892,
},
["Misil de succión de ánima corrupto"] = {
319896,
},
["Sustitución de ataques automáticos"] = {
319905,
320578,
320590,
},
["Aliento de ánima"] = {
319910,
319917,
},
["Visión de pecado"] = {
319911,
},
["Horror desentrañado"] = {
319916,
},
["Abominación desentrañada"] = {
319920,
319921,
320075,
320391,
320392,
320393,
320406,
321959,
},
["Teletransporte reflejado a: Santuario de los Locos"] = {
319932,
},
["Transformación de cristal de ánima corrupto"] = {
319933,
},
["Salto exterminador"] = {
319936,
319939,
},
["Proyección de ánima"] = {
319937,
323728,
},
["Interpretar a Gul'dan"] = {
319945,
},
["Tormenta de shuriken mejorada"] = {
319951,
},
["Lanzamiento inverso de montar en vehículo, asiento 2"] = {
319954,
},
["Lanzamiento inverso de montar en asiento 2"] = {
319955,
320318,
},
["Colapso de carne"] = {
319956,
},
["Boss Spawn - Sound Only"] = {
319958,
319959,
319960,
},
["Entrar en gesta"] = {
319964,
434492,
},
["Frenesí desatado"] = {
319966,
363027,
363028,
},
["Controlador de tesoros"] = {
319968,
},
["Flor difusa"] = {
319972,
},
["Construido para la guerra"] = {
319973,
332841,
332842,
},
["Penumbra persistente"] = {
319978,
321012,
},
["Como uno solo"] = {
319982,
333104,
},
["Decoro del páramo"] = {
319983,
333218,
333221,
333251,
},
["Vísceras de alma"] = {
319984,
},
["Anulación a distancia"] = {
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
["Cuchillada siniestra"] = {
320002,
},
["Embate pútrido"] = {
320018,
},
["Reanimado"] = {
320026,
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
["Ilusión de luz trémula"] = {
320041,
320071,
320077,
320078,
320098,
320134,
320773,
320776,
},
["Incorporación de ánima"] = {
320046,
},
["Poder de la Guerrera Nocturna"] = {
320049,
349949,
355270,
355442,
},
["Cerrada"] = {
320051,
320172,
320173,
320457,
320458,
320459,
320460,
320482,
352837,
352884,
},
["Monitor"] = {
320054,
},
["Filtración tóxica"] = {
320062,
320066,
320068,
329603,
},
["Sanación de la Guerrera Nocturna"] = {
320064,
349951,
355273,
},
["Oribos - Portal entre plantas - Arriba - Norte"] = {
320074,
},
["Portal: Plantas de Oribos"] = {
320076,
},
["Púa extravagante"] = {
320081,
},
["Oribos - Portal entre plantas - Abajo - Norte"] = {
320083,
},
["Teletransporte a: Área A"] = {
320089,
},
["Vórtice de acero"] = {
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
["Mover a los jugadores a la arena"] = {
320117,
320315,
320316,
320330,
},
["Baba inyectada"] = {
320121,
320128,
320129,
332581,
},
["Magia por todas partes"] = {
320122,
},
["Llamar a aliados brumosos"] = {
320123,
320131,
},
["Sociable"] = {
320127,
320130,
320209,
320212,
},
["Regurgitar baba"] = {
320135,
333921,
458610,
},
["Regurgitar fango"] = {
320138,
320159,
320161,
320163,
320367,
320368,
320369,
320373,
320375,
343667,
343668,
343669,
343670,
343671,
},
["¡Condenación diabólicaaaaaaa!"] = {
320141,
320142,
},
["Atrapar lanza"] = {
320146,
},
["Sangrado"] = {
320147,
361410,
374862,
375416,
464181,
},
["Talismán de hada"] = {
320148,
},
["En el foso de duelos"] = {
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
["Lanzar sierra circular"] = {
320168,
326523,
326536,
},
["Summon Garrick - Combat Training (DNT)"] = {
320175,
},
["Mirada del Carcelero: invocar can de sombras maléfico"] = {
320176,
},
["Mirada del Carcelero: invocar centinela jurafauces"] = {
320181,
},
["Atenuar brillo"] = {
320185,
320188,
320234,
},
["Mirada del Carcelero: Invocar acechador jurafauces"] = {
320189,
},
["Mirada del Carcelero: invocar tejealmas jurafauces"] = {
320190,
},
["Mirada del Carcelero: invocar guardia jurafauces"] = {
320191,
},
["Mirada del Carcelero: Invocar inquisidor jurafauces"] = {
320192,
},
["Mirada del Carcelero: invocar encadenador jurafauces"] = {
320193,
},
["Mirada del Carcelero: Invocar guardanegro jurafauces"] = {
320195,
},
["Coseaguja"] = {
320200,
334487,
},
["Mirada del Carcelero: invocar al mortífero Ankoros"] = {
320201,
},
["Mirada del Carcelero: invocar a Grallox"] = {
320202,
},
["Mirada del Carcelero: invocar al interceptor Blieforn"] = {
320203,
},
["[DNT] Scene - Restart Forge"] = {
320205,
320206,
},
["Necrodescarga"] = {
320214,
339223,
342358,
1254433,
},
["Gormito explosivo"] = {
320215,
},
["Tutorial - Comprobar recurso"] = {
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
["Inicio de disolver vaina"] = {
320228,
320231,
},
["Artilugio explosivo"] = {
320230,
320232,
},
["Aggro Ping [DNT]"] = {
320233,
},
["Engendro de devorador"] = {
320236,
320237,
331258,
},
["Baba rezumante"] = {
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
["Eliminación de efectos negativos mecánicos JcJ"] = {
320265,
},
["Trampa de desplazamiento DEPURAR"] = {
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
["Barra de energía de Sangre y gloria"] = {
320276,
},
["Energizar Sangre y gloria (tiempo de reutilización)"] = {
320279,
},
["Transferencia en masa"] = {
320281,
},
["Aplastamiento de baba"] = {
320285,
343673,
},
["Aplastar baba"] = {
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
["Unión con la muerte"] = {
320293,
320294,
342360,
},
["Engendrar runas"] = {
320295,
376722,
},
["Maldad persistente"] = {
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
["Ira tragada"] = {
320313,
},
["Moco revitalizador"] = {
320319,
},
["Polvo de la suerte"] = {
320322,
320401,
},
["Onda expansiva desplazada"] = {
320326,
320327,
320329,
320723,
320727,
320730,
324090,
},
["Charco rancio"] = {
320335,
},
["Marcar - Aproximación a Ardenweald"] = {
320339,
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
["Resguardo mejorado (NYI)"] = {
320383,
},
["Gujas rebotadoras"] = {
320386,
},
["Guja perfectamente equilibrada"] = {
320387,
},
["Tutorial de combate parte 2 - Recordatorio de ira"] = {
320388,
},
["Cubierto de baba"] = {
320400,
325460,
328662,
346524,
378423,
379011,
410190,
410193,
462249,
},
["Fragmentos del caos"] = {
320412,
},
["Miradas que matan"] = {
320415,
},
["Camino llameante"] = {
320416,
},
["Sigilo de desgracia mejorado"] = {
320418,
},
["Avalancha de caos"] = {
320421,
},
["Marcar - Susurro Vyn"] = {
320423,
},
["Rastro resplandeciente"] = {
320427,
},
["Usando catalizador"] = {
320433,
},
["Sajar tendón"] = {
320463,
323793,
},
["Pozo de las Sombras"] = {
320464,
320571,
320573,
320574,
345931,
},
["Engendrar palancas"] = {
320471,
376655,
1283771,
},
["Perplejo"] = {
320480,
409599,
410699,
},
["Garras corroídas"] = {
320512,
},
["Anillo"] = {
320514,
426965,
},
["Espinas serradas"] = {
320517,
320518,
320519,
338959,
338960,
338963,
345754,
345755,
},
["Lanzamiento"] = {
320520,
},
["Añublo extenuante"] = {
320529,
320542,
},
["Quedarse de piedra"] = {
320559,
},
["Saltarte la gesta del Motor de Nalak'sha."] = {
320570,
320572,
},
["Moco aniquilador"] = {
320576,
328762,
},
["Beneficios de mejor colega de Cabeza Pétrea"] = {
320577,
},
["Libérame (caer)"] = {
320579,
339199,
},
["Plumas de larión"] = {
320588,
},
["Enjambre de enemigos"] = {
320592,
427024,
},
["Arcadas fulminantes"] = {
320596,
320697,
320699,
320700,
441097,
441116,
441126,
441130,
},
["Interpretar a Kil'jaeden"] = {
320599,
},
["Bramido enfurecedor"] = {
320602,
},
["Interpretar a Argus el Aniquilador"] = {
320603,
},
["Giro vapuleador"] = {
320611,
320617,
},
["Decrepitud"] = {
320613,
320615,
},
["Atracón de sangre"] = {
320614,
320630,
},
["Succionador de babas"] = {
320616,
320618,
320619,
320620,
320627,
},
["Tutorial de combate de daño en el tiempo parte 2"] = {
320622,
320625,
320626,
320629,
},
["Erupción de carroñero"] = {
320631,
},
["Necroláser"] = {
320632,
},
["Succionador de babas - Engendrar nódulos"] = {
320633,
},
["Invocar peste fragmentada"] = {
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
["Cascada cinérea"] = {
320638,
320648,
320650,
},
["¡Desconcertar!"] = {
320640,
},
["¡Revelar!"] = {
320641,
441796,
441932,
448309,
},
["Combo brutal"] = {
320644,
},
["Invocar a Reldorn"] = {
320653,
},
["Seguir en marcha"] = {
320658,
321467,
},
["Herramientas de Niya: erizos"] = {
320659,
},
["Herramientas de Niya: veneno"] = {
320660,
},
["Herramientas de Niya: hierbas"] = {
320662,
},
["Agitar vigorosamente"] = {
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
["Determinación de Xandria"] = {
320677,
320680,
},
["Brecha agotada"] = {
320686,
},
["Patrulla rápida"] = {
320687,
321527,
},
["Luchar en la primera cueva"] = {
320691,
},
["Iniciar conversación y luchar"] = {
320694,
},
["Xav"] = {
320695,
},
["Garra ósea"] = {
320696,
},
["Teletransportador de la Biblioteca"] = {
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
["Muerte por chispas"] = {
320721,
},
["Ignorar ataques automáticos"] = {
320724,
320732,
},
["Exhumación colosal"] = {
320726,
},
["Representantes en movimiento"] = {
320731,
320808,
321180,
},
["Cancelar Representantes en movimiento"] = {
320733,
320809,
321181,
321182,
},
["Reproducir escena: Llega un Drust muy malo"] = {
320742,
320743,
},
["Aluvión de tierra"] = {
320746,
320747,
320756,
344478,
},
["Marea de maná"] = {
320763,
1217525,
},
["Visual de interacción de misión"] = {
320764,
},
["Furia desenfrenada"] = {
320770,
343006,
},
["Fragmento helado"] = {
320771,
},
["Invocar cristal de poder"] = {
320787,
326899,
},
["Ataduras congeladas"] = {
320788,
320790,
323730,
357298,
397385,
},
["9.0 Transportar barrica de Maldraxxus"] = {
320796,
},
["Rondador de los límites"] = {
320800,
320820,
},
["Garra hambrienta"] = {
320803,
},
["Bomba de ardillas experimental"] = {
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
["Seguimiento de misiones de Gallath"] = {
320810,
},
["Trato final"] = {
320822,
},
["Mano del Vacío"] = {
320824,
320826,
},
["Seguimiento de misiones de Renavyth"] = {
320828,
},
["Hiperarmonizar ánima"] = {
320838,
},
["Tromba de gallina cohete aérea"] = {
320844,
321011,
321061,
},
["Seguimiento de misiones de Phantoriax"] = {
320845,
},
["Aprender Puerta de las Sombras"] = {
320846,
},
["Seguimiento de misiones de Indri"] = {
320850,
},
["Aprendiendo Domesticar bestia"] = {
320852,
},
["Golpe dirigido"] = {
320854,
},
["Aprender facultades de cazador"] = {
320858,
},
["Embate profano"] = {
320859,
1294824,
1294827,
1294834,
1294854,
},
["Diccionario horripilante"] = {
320868,
320964,
},
["Restos con matices de Luz"] = {
320869,
},
["Enfoque de ecos de relámpago"] = {
320870,
321008,
},
["Fervor de vándalo"] = {
320871,
321152,
},
["Caja de relámpagos"] = {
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
["Cantinela acuciante"] = {
320875,
},
["Jarabe de Fuego Sagrado"] = {
320876,
},
["Marca de protección honrada"] = {
320877,
321168,
},
["Piedra infernal Sagrada"] = {
320878,
321171,
},
["Devorador de ideas"] = {
320879,
},
["Rueda dolorosa"] = {
320880,
},
["Fluorita schauden"] = {
320881,
321179,
},
["Atizadores mentales al rojo vivo"] = {
320882,
},
["Saco de cadáveres de rata"] = {
320883,
},
["Impulsor"] = {
320884,
},
["Impulsor modificado"] = {
320885,
},
["Estacarsis"] = {
320886,
321197,
},
["Salmo rompedolor"] = {
320887,
336165,
336167,
351631,
391316,
391318,
391320,
},
["Detonador de mente"] = {
320888,
},
["Diario de pensamientos necróticos"] = {
320889,
},
["Cartera psíquica"] = {
320890,
},
["Mandato de contagio"] = {
320891,
},
["Hilos del titiritero"] = {
320892,
444294,
452778,
},
["Incensario de crueldad"] = {
320893,
},
["Agarres de ánima"] = {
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
["Pergamino de buscador"] = {
320898,
321629,
},
["Grasa de varita"] = {
320899,
},
["Lentes de Pandemonio"] = {
320900,
},
["Sombrero de zahorí veloz"] = {
320901,
321634,
},
["Inscripción de bombardero"] = {
320902,
},
["Invitación al caos"] = {
320903,
321661,
321665,
321667,
},
["Auge de maná"] = {
320904,
},
["Prisma de zafiro"] = {
320905,
},
["Pergamino de explosición"] = {
320906,
321594,
},
["Espejo de mano muy pulido"] = {
320907,
},
["Alma gélida de hechicero"] = {
320908,
},
["Enseñanzas tétricas"] = {
320909,
},
["Escudo de constelación"] = {
320910,
321417,
},
["Medallón determinado"] = {
320911,
},
["Ampolla de tundra"] = {
320912,
},
["Calcetines siempre cálidos"] = {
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
["Resguardo Triune"] = {
320916,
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
["Garabatos de zahorí loco"] = {
320922,
},
["Detector de pulso arcano"] = {
320923,
},
["Hilo del tejespacio"] = {
320924,
},
["Hoja dimensional"] = {
320925,
321706,
330766,
},
["Arte de traslimago"] = {
320926,
},
["Diamante nublado"] = {
320927,
},
["Efigie caótica"] = {
320928,
322214,
},
["Piedra de la Muerte"] = {
320929,
},
["Sello de Negro Rumor"] = {
320930,
},
["Disfraz de glotón"] = {
320931,
},
["Marca de poder prestado"] = {
320932,
342824,
},
["Salpicaescudo"] = {
320933,
},
["Insignia de señor del reino"] = {
320934,
},
["Corazón de Endereth"] = {
320935,
322326,
322335,
},
["Bandeja de almas"] = {
320936,
322247,
322249,
},
["Antorcha de detonación"] = {
320937,
},
["Pinchos de inferno"] = {
320938,
},
["Vial disolvente"] = {
320939,
322136,
},
["Ojo de Endereth"] = {
320940,
},
["Bolsa de vacío de alma"] = {
320941,
322157,
},
["Cadenas asfixiantes"] = {
320942,
},
["Pacto de grosor"] = {
320943,
322360,
},
["Pacto de llamas infernales"] = {
320944,
},
["Pacto de intimidad infernal"] = {
320945,
322421,
},
["Beso de temeridad"] = {
320946,
},
["Cenizas detestables"] = {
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
["Garra de Endereth"] = {
320951,
337038,
},
["Semblante de letalidad"] = {
320952,
350958,
},
["Hoja corta ensombrecida"] = {
320953,
},
["Resolución de Zovaal"] = {
320954,
},
["Arte del pasaje de sangre"] = {
320955,
322168,
},
["Lengua incorpórea"] = {
320956,
322454,
322455,
},
["Trato de brujo"] = {
320957,
},
["Correa de cadenas"] = {
320968,
320969,
320970,
355583,
},
["Presencia esperanzadora"] = {
320972,
320979,
},
["Forjado en la conquista"] = {
320982,
321146,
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
["Color de vértice naranja"] = {
320983,
},
["Tajo presto"] = {
320989,
321001,
323786,
},
["Estocada resonante"] = {
320991,
320999,
},
["Reflejo exacto de bailarín de la niebla regio"] = {
320998,
331591,
},
["Baluarte profano"] = {
321000,
},
["Carga de salto de 5 m para alejarse del objetivo"] = {
321002,
},
["Nieblas santificadas"] = {
321019,
321020,
334673,
334676,
},
["Aliviar a centurión"] = {
321024,
321025,
322142,
348192,
356522,
},
["Tinta tranquila"] = {
321029,
},
["Retener"] = {
321037,
348003,
},
["Ráfaga desagradable"] = {
321039,
321041,
},
["Recogiendo corazón"] = {
321042,
},
["Tajo vital"] = {
321043,
},
["Estandarte de guerra sanguinario"] = {
321045,
321050,
321053,
},
["Abandonar \"Nuestra resistencia final\""] = {
321058,
},
["Cancelar Contra las oleadas"] = {
321059,
},
["Ganchos colgantes"] = {
321060,
321232,
321903,
},
["Pecado aligerado"] = {
321063,
321070,
},
["Interpretar a Azshara"] = {
321064,
},
["Estandarte de guerra incondicional"] = {
321065,
321066,
321071,
},
["Sílfide nocturna"] = {
321077,
341779,
},
["Necroseñor"] = {
321078,
341782,
},
["Venthyr"] = {
321079,
341778,
},
["Teletransporte reflejado a: Salto del Pecado - Nivel superior"] = {
321092,
},
["Teletransporte reflejado a: Salto del Pecado - Nivel inferior"] = {
321094,
},
["Tirar papel"] = {
321095,
},
["Garfas penetrantes"] = {
321099,
},
["Soplar polvo al moverse"] = {
321100,
},
["Efecto de soplar polvo al moverse"] = {
321101,
},
["Absorber sangre vital"] = {
321105,
},
["Recibe la primera facultad"] = {
321109,
321110,
},
["Fuego cruzado de esencia"] = {
321111,
321112,
321115,
},
["¡Séptimo acto, adelante!"] = {
321122,
322676,
},
["Matar a G'huun"] = {
321129,
},
["Lanzar órganos"] = {
321130,
321131,
},
["Golpe obstaculizador"] = {
321141,
330940,
},
["¡Sexto acto, adelante!"] = {
321143,
321145,
},
["Luminosidad abrasadora"] = {
321155,
321156,
},
["Red láser"] = {
321161,
323201,
},
["Arte de sanación fantasmal"] = {
321162,
},
["Embate impetuoso"] = {
321166,
},
["Activar taxi 01"] = {
321169,
},
["Rata de Las Fauces muerta"] = {
321189,
362524,
362554,
362555,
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
["Fingir muerte permanente (moscas)"] = {
321196,
},
["Coraje por poderes"] = {
321198,
},
["Despojado"] = {
321199,
},
["Marcar ilusión"] = {
321212,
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
["Transportando ánima de Tirna Vaal"] = {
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
["Desplegarse"] = {
321233,
},
["Llevar barrica, baba naranja, de rodillas"] = {
321236,
},
["Llevar barrica, baba naranja, verter"] = {
321237,
},
["Fin de llevar barrica, vacía, de rodillas"] = {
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
["Última cosecha"] = {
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
["Interpretando a MADRE"] = {
321261,
},
["Flor espinosa"] = {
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
["Fin de disolver necro"] = {
321266,
},
["Contagio coagulado"] = {
321268,
328175,
333737,
340271,
340273,
},
["Víctimas bajapestadas"] = {
321272,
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
["Prácticas de tiro"] = {
321287,
376456,
376457,
},
["Palabra de poder: acurrucarse"] = {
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
["Boleadora bomba"] = {
321294,
321295,
321375,
330555,
},
["Bola de luz"] = {
321296,
},
["Ojos de la bestia"] = {
321297,
},
["Crecimiento raro"] = {
321313,
},
["Negro"] = {
321314,
},
["Confirmación de asistencia: baronesa Vashj"] = {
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
["Haz de crecimiento raro"] = {
321325,
},
["Lanzamiento de cadáver"] = {
321331,
321863,
324443,
},
["Teletransporte al Salto del Pecado"] = {
321332,
338221,
},
["Cancro de ensamblaje"] = {
321339,
423851,
},
["Viento incisivo"] = {
321344,
},
["Poderío del cosechador"] = {
321345,
321347,
321348,
},
["Neblina absorbente"] = {
321349,
321723,
321724,
},
["Disfraz de imitación"] = {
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
["Orbes de muerte"] = {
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
["¡Huida!"] = {
321371,
323420,
332128,
336171,
350180,
},
["Misión iniciada"] = {
321376,
},
["Círculo de rezo"] = {
321377,
321379,
},
["Invocar gancho colgante"] = {
321400,
},
["Ráfaga glotona"] = {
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
["Renacer profano"] = {
321403,
},
["Deflagración virulenta"] = {
321406,
329200,
329855,
329952,
},
["Gancho de cosecha"] = {
321410,
330485,
330490,
330492,
330493,
330497,
330518,
},
["Vinculación"] = {
321413,
},
["Fingir muerte permanente (aturdimiento, imposible de rastrear, inmune, ánima de Bastión)"] = {
321414,
},
["Lanzamiento libre mejorado"] = {
321420,
},
["Ingeniería perfecta"] = {
321427,
},
["Invocar kyriano"] = {
321429,
321430,
321431,
339171,
358877,
},
["Intuición de zahorí loco"] = {
321433,
},
["Lanzamiento de Gusanito"] = {
321434,
},
["Nova de ánima"] = {
321438,
346251,
},
["Resguardo carmesí"] = {
321441,
},
["Libro de planificación de la fiesta de Temel"] = {
321443,
},
["Intelecto de zahorí loco"] = {
321445,
},
["Captura"] = {
321450,
334690,
334940,
334950,
335011,
336121,
336122,
336187,
},
["Ingeniería defectuosa"] = {
321459,
},
["Tiro certero"] = {
321460,
},
["Grilletes vinculantes"] = {
321468,
321469,
},
["Percance de cambio dimensional"] = {
321470,
},
["Acertijo"] = {
321471,
336499,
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
["Confirmación de asistencia: lady Bayalunar"] = {
321484,
321551,
},
["Confirmación de asistencia: la condesa"] = {
321485,
321584,
},
["Confirmación de asistencia: Mikanikos"] = {
321486,
321555,
},
["Confirmación de asistencia: honor 5"] = {
321487,
},
["Confirmación de asistencia: honor 6"] = {
321488,
},
["Mochila de Pelagos"] = {
321501,
},
["Fantasmagoría"] = {
321504,
321506,
321517,
332153,
332155,
},
["Retraso de gancho colgante"] = {
321509,
},
["Hierbas vigorizadoras"] = {
321510,
},
["Objetos interreinos"] = {
321512,
},
["Bomba de larva"] = {
321514,
},
["Semillas de azotallamas"] = {
321516,
322177,
322202,
},
["Invocación de colágeno"] = {
321520,
333618,
337986,
},
["Contagio ardiente"] = {
321522,
322099,
322100,
},
["Grillete espectral"] = {
321525,
},
["Adepto del maná"] = {
321526,
},
["Derramamiento de sangre"] = {
321530,
321538,
},
["Kou y Koa"] = {
321559,
},
["Recarga de energía roja"] = {
321561,
},
["Recarga de energía azul"] = {
321562,
},
["Brote rezumante"] = {
321563,
333808,
334528,
},
["Invocar a Alaíra"] = {
321566,
321567,
},
["Alaíra"] = {
321568,
},
["Invocar a Alaíra, restablecer"] = {
321569,
},
["Golpe de lanza de Heirmir"] = {
321571,
},
["Esbirros imperecederos"] = {
321575,
},
["Aura inmortal"] = {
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
["Descarga de hada"] = {
321579,
337406,
},
["Aguja de tejetiempo"] = {
321580,
330743,
330745,
},
["Aguardar el juicio de la reina"] = {
321581,
},
["Aguardando el juicio de la reina"] = {
321582,
321587,
},
["Confirmación de asistencia: Alexandros Mograine"] = {
321586,
},
["Confirmación de asistencia: capitana de caza Korayn"] = {
321589,
},
["Confirmación de asistencia: polemarca Adrestes"] = {
321591,
},
["Confirmación de asistencia: Rendle y Caragarrote"] = {
321593,
},
["Confirmación de asistencia: Choofa"] = {
321597,
},
["Confirmación de asistencia: guardacriptas Kassir"] = {
321599,
},
["Confirmación de asistencia: droman Aliothe"] = {
321601,
},
["Confirmación de asistencia: gran maestro Vole"] = {
321603,
},
["Confirmación de asistencia: Kleia y Pelagos"] = {
321605,
},
["Confirmación de asistencia: inventor de pestes Marileth"] = {
321607,
},
["Confirmación de asistencia: Sika"] = {
321609,
},
["Contrato: Decoración tradicional"] = {
321611,
},
["Contrato: Espejos de misterio"] = {
321613,
},
["Contrato: Recordatorios mortales"] = {
321615,
},
["Contrato: Decoración 4"] = {
321617,
},
["Contrato: Rituales expiatorios"] = {
321619,
},
["Contrato: Atisbo de lo salvaje"] = {
321621,
},
["Frenado de agujero negro"] = {
321636,
},
["Contrato: Banda del Cáliz Perdido"] = {
321637,
},
["Contrato: Entretenimiento 4"] = {
321639,
},
["Contrato: Té de Moche"] = {
321641,
},
["Contrato: Postres divinos"] = {
321643,
},
["Contrato: Sorpresa de champiñones"] = {
321645,
},
["Contrato: Refrigerio 4"] = {
321647,
},
["Contrato: Voluntarios venthyr"] = {
321649,
},
["Contrato: Reservas natopiedra"] = {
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
["Contrato: Ejército maldraxxi"] = {
321656,
},
["Contrato: Seguridad 4"] = {
321658,
},
["Erizos con púas"] = {
321659,
321660,
321931,
333526,
},
["Ráfaga penalizadora"] = {
321669,
},
["Controlar"] = {
321675,
},
["Establecer curia: Maldraxxus"] = {
321679,
335949,
},
["Selector de charco"] = {
321680,
},
["Curia de Maldraxxus"] = {
321681,
},
["Modelar carne"] = {
321687,
324631,
324867,
331180,
346969,
350228,
350229,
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
["Vómito purificador"] = {
321703,
321705,
339389,
339390,
},
["Barrera llameante mejorada"] = {
321708,
},
["Amenaza creciente"] = {
321725,
},
["Acometida letal"] = {
321729,
321734,
321744,
1233459,
1270557,
1270560,
},
["Barrera prismática mejorada"] = {
321745,
},
["Resonar ánima"] = {
321746,
},
["Reproducir escena: Emboscada de Las Fauces"] = {
321750,
321751,
},
["Parasitado"] = {
321753,
327624,
327960,
},
["Persecución del portador"] = {
321759,
329779,
},
["[DNT] Warm Up Lich Assault Scenario"] = {
321760,
},
["Cancelar perseguido"] = {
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
["Levantar la hojarruna"] = {
321765,
321767,
321800,
335925,
},
["Ánima giratoria"] = {
321776,
321777,
},
["Desaparición brumosa"] = {
321779,
},
["Animar a los muertos"] = {
321780,
323954,
323957,
324022,
324024,
324026,
324027,
},
["Sombras vivientes"] = {
321785,
321789,
},
["Catástrofe inminente"] = {
321792,
322167,
322170,
337055,
},
["Fingir muerte permanente (aturdimiento, imposible rastrear, inmune, ánima de Bastión, WASit01/Stun)"] = {
321796,
},
["Resonancia de ánima"] = {
321801,
},
["Marca de nigromante"] = {
321802,
},
["Alzar espada"] = {
321804,
},
["Llevar barrica (nigromante)"] = {
321805,
},
["Deshuesar"] = {
321807,
},
["Ajustar estado del mundo: Limpieza (JDA)"] = {
321808,
},
["Ajustar estado del mundo: Peligro (JDA)"] = {
321809,
},
["Ajustar estado del mundo: Suntuosidad (JDA)"] = {
321810,
},
["Ajustar estado del mundo: Entusiasmo (JDA)"] = {
321811,
},
["Ajustar estado del mundo: Formalidad (JDA)"] = {
321812,
},
["Tripas asquerosas"] = {
321821,
335164,
},
["Tripas volátiles"] = {
321822,
},
["Investigar la piedrafauces"] = {
321825,
321835,
},
["Poste de ánima"] = {
321827,
326980,
},
["Palmas palmitas"] = {
321828,
321830,
},
["Balón prisionero"] = {
321832,
321833,
321834,
321836,
336752,
336755,
336759,
336762,
336813,
386662,
},
["Ups"] = {
321837,
},
["Enseñar vuelo"] = {
321839,
},
["Lanza de entrenamiento"] = {
321842,
},
["Afectado"] = {
321859,
408800,
409406,
410498,
1246651,
},
["Invocar a Mikanikos"] = {
321870,
},
["Marca de congelación"] = {
321873,
321886,
326180,
326183,
326194,
341709,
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
["Invocar a Alañublo"] = {
321888,
},
["Fijación de marca de congelación"] = {
321891,
326223,
},
["QA Debug - SpellGetStartCooldownCategory success debugger"] = {
321896,
},
["Poción de esencia oscurecedora"] = {
321899,
},
["Plataforma superior"] = {
321900,
},
["Plataforma inferior"] = {
321901,
},
["Retraso de gancho colgante de abominación pequeña"] = {
321902,
},
["Caparazón ardiente"] = {
321905,
321909,
},
["Trono del Prelado"] = {
321906,
},
["Evaporación de ánima"] = {
321907,
},
["Campo necrótico"] = {
321912,
330104,
},
["Vincular"] = {
321920,
326568,
328903,
335729,
335731,
335795,
335796,
335844,
335847,
335981,
336858,
337304,
337305,
343059,
343070,
343076,
348587,
348588,
348595,
348596,
350400,
363983,
367575,
367576,
367577,
367578,
377710,
377711,
377713,
1222095,
1222096,
1226697,
1231053,
1231156,
1242400,
1242422,
1242431,
},
["Poder de clase"] = {
321924,
},
["Retirar enemigo embelesado"] = {
321934,
},
["Escoria marchita"] = {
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
["Fuego fantasmal"] = {
321937,
},
["Arrojar pasajero"] = {
321939,
},
["Estatua de una natopiedra"] = {
321940,
340483,
},
["Artilugio explosivo localizado"] = {
321948,
342961,
342962,
},
["Caricia de la Luz"] = {
321950,
322103,
},
["Despertar divino"] = {
321958,
},
["Cargar balista"] = {
321962,
},
["Espíritu quebrado"] = {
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
["Munición balística"] = {
321970,
},
["Pegotes virales"] = {
321975,
321999,
},
["Canalizar ánima"] = {
321980,
342262,
},
["Humo cegador"] = {
321985,
321986,
321987,
},
["Llevar jarrón, lleno de cristales, arrodillado"] = {
321988,
},
["Llevar vela"] = {
321990,
333472,
344880,
},
["Canalizar ánima (huesos de ritual)"] = {
321991,
},
["Presencia hipotérmica"] = {
321995,
},
["Sombras resucitadas"] = {
322000,
322002,
322004,
322014,
322063,
329080,
},
["Disfraz: rata de Las Fauces"] = {
322006,
},
["Aura de seguimiento de invocadores"] = {
322007,
},
["Eliminar acumulación de aura de seguimiento de invocadores"] = {
322008,
},
["Frenesí fugaz"] = {
322013,
},
["Exorcismos potenciados"] = {
322015,
},
["Té de Moche"] = {
322021,
},
["Decreto de adalid"] = {
322023,
322054,
},
["Diente de can de sombras"] = {
322024,
},
["Filo de odio"] = {
322025,
},
["Baluarte afilado"] = {
322026,
},
["Estandarte de guerra de Zovaal"] = {
322027,
},
["Hoja de hélice"] = {
322028,
},
["Abanico de tizonas"] = {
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
["Piedra de la ciudadela impasible"] = {
322034,
},
["Comando de pleonexia"] = {
322035,
329165,
},
["Piedra de afilar manchada de sangre"] = {
322036,
},
["Jactancia del vencedor"] = {
322037,
},
["Carpacho suculento"] = {
322038,
},
["Cuchillo arañado"] = {
322039,
322084,
},
["Cáliz de caminante lejano"] = {
322040,
},
["Trenza de esprínter"] = {
322041,
},
["Visera barrida por el viento"] = {
322042,
},
["Garganta resonante"] = {
322043,
322091,
},
["Cuerno de guerra de gigante"] = {
322044,
},
["Mirada amedrentadora"] = {
322045,
},
["Mota de ira"] = {
322046,
},
["Nudillos de latón de camorrista"] = {
322047,
},
["Sello de furia sin fin"] = {
322048,
},
["Talismán de furor"] = {
322049,
},
["Marca de masoquismo"] = {
322050,
},
["Resolución del señor de la guerra"] = {
322051,
},
["Intimidación del señor de las espadas"] = {
322052,
},
["Cercenador de tendones"] = {
322053,
},
["Tetera de Moche"] = {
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
["Restaurar"] = {
322074,
322076,
322078,
325143,
1217907,
},
["Restablecer auras"] = {
322085,
},
["Color de barra de poder"] = {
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
["Invocar a Thales"] = {
322094,
},
["Ayudar a Thales"] = {
322095,
},
["Interpretar a N'Zoth"] = {
322096,
},
["Toque de la muerte mejorado"] = {
322113,
},
["Promesa de la Luz"] = {
322115,
},
["Invocar a Yu'lon, el Dragón de Jade"] = {
322118,
331644,
358521,
},
["Ruta"] = {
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
["Tejer ánima"] = {
322130,
322132,
},
["Enloquecido por el ánima"] = {
322135,
},
["Punzadores aplastantes"] = {
322139,
},
["Colisión oprimente"] = {
322141,
},
["Hoja de ánima"] = {
322146,
},
["Digestores de gormito"] = {
322148,
322322,
},
["Borrar objetos"] = {
322153,
323770,
},
["Descarga de estacarsis"] = {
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
["Jabalina cargada"] = {
322193,
325359,
327135,
337484,
338352,
342969,
342970,
},
["Lanza de coraje"] = {
322215,
327501,
327504,
327527,
},
["Transportar armadura de Maldraxxus 9.0"] = {
322217,
333395,
},
["Lanzamiento de armadura"] = {
322221,
322235,
},
["Sentarse en el suelo/Usar canalización de pie"] = {
322222,
},
["Brújula de ánima"] = {
322225,
},
["Empujar carretilla vacía"] = {
322226,
},
["Unidad de teletransporte de corto alcance"] = {
322228,
},
["¡En cabeza!"] = {
322229,
},
["Lluvia infecciosa"] = {
322232,
331399,
},
["Toque de baba"] = {
322236,
322239,
322240,
322311,
322313,
331460,
},
["Seguido por el dúo de administradores"] = {
322238,
330563,
},
["Selección de objetivo de orbe de desconfianza"] = {
322250,
},
["Inicio de la carrera"] = {
322251,
},
["Fijación mortífera"] = {
322253,
},
["Crecimiento de hebras"] = {
322254,
322272,
322290,
331531,
},
["Erupción mortífera"] = {
322256,
},
["Haz de crecimiento de hebras"] = {
322257,
},
["Arañazo desesperado"] = {
322271,
},
["Golpe valeroso"] = {
322281,
},
["Invocar pesadilla"] = {
322283,
322284,
322285,
344437,
344441,
},
["¡En carrera!"] = {
322291,
},
["Sosteniendo corazón de árbol"] = {
322295,
332408,
344488,
},
["Sobradamente descansado"] = {
322296,
},
["Alimentarse"] = {
322299,
384561,
},
["Cosmético - Camilla kyriana"] = {
322300,
},
["Poción de sacrificio de ánima"] = {
322301,
322302,
},
["Renathal y la conservadora"] = {
322310,
},
["Pintado de negro"] = {
322314,
},
["Marcar invocaciones 01"] = {
322315,
},
["Rastreador de cadáveres"] = {
322320,
333871,
},
["Marcar invocaciones 02"] = {
322323,
},
["Sacrificio de ánima"] = {
322324,
},
["Colocar flor de ánima"] = {
322325,
},
["Carrera de carretillas"] = {
322347,
337338,
},
["Bilis rancia"] = {
322356,
342026,
342088,
342093,
342103,
},
["Tensión ardiente"] = {
322358,
},
["Fragmentación de cristal"] = {
322362,
},
["Fuego de catapulta"] = {
322367,
},
["Golpe devoto"] = {
322370,
},
["Carrera completada"] = {
322412,
},
["Comprobar posición"] = {
322413,
},
["Fractura rocosa"] = {
322416,
322417,
322418,
328170,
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
["Tajo mutilador"] = {
322429,
375919,
},
["Rechazo de ánima"] = {
322465,
},
["Ampollas emergentes"] = {
322468,
322469,
},
["Colisión de peste"] = {
322473,
322474,
322475,
322477,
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
["Aparición de charco de baba"] = {
322489,
},
["¡Infección!"] = {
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
["Vertido de ánima"] = {
322526,
326263,
326278,
326281,
},
["Escudo engullidor"] = {
322527,
},
["Rayo de luz reflejado"] = {
322530,
},
["Aura de interrupción de consumo"] = {
322535,
},
["Taxi hasta la cámara de la audiencia con la reina arriba"] = {
322539,
322586,
},
["Taxi hasta la cámara de la audiencia con la reina abajo"] = {
322542,
322666,
},
["Incubación acelerada"] = {
322550,
322551,
},
["Alinear espejo"] = {
322553,
},
["Limpieza de cebo para gormitos"] = {
322556,
343975,
345614,
},
["Babas ácidas"] = {
322558,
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
["Fijación de marcar la presa"] = {
322572,
},
["Fusionar manifestación"] = {
322573,
322574,
},
["Efectos de luz"] = {
322582,
},
["Regreso elisio"] = {
322584,
},
["Coraza de acero sombrío"] = {
322587,
},
["Escarpes de acero sombrío"] = {
322588,
},
["Guanteletes de acero sombrío"] = {
322589,
},
["Yelmo de acero sombrío"] = {
322590,
},
["Grebas de acero sombrío"] = {
322591,
},
["Espaldares de acero sombrío"] = {
322593,
},
["Guardarrenes de acero sombrío"] = {
322594,
},
["Guardabrazos de acero sombrío"] = {
322595,
},
["Vínculo mental"] = {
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
["Expulsión ácida"] = {
322651,
322654,
322655,
322658,
322706,
322709,
},
["Reiniciar variable de punto"] = {
322656,
},
["Lanzamiento valeroso"] = {
322659,
},
["Poder vinculado"] = {
322664,
326122,
},
["Efecto conjurado"] = {
322667,
},
["Interpretar a Jaina"] = {
322669,
},
["Interpretar a la capitana Zandalari"] = {
322674,
},
["Invocar puntero láser"] = {
322688,
},
["Choque de ánima"] = {
322689,
322690,
},
["Secuencia cinemática final"] = {
322692,
322693,
},
["Hombre del saco espectral"] = {
322702,
},
["Justicia de Mograine"] = {
322704,
322705,
},
["CANCELAR hombre del saco espectral"] = {
322710,
},
["Luz de pecado refractada"] = {
322711,
322913,
322918,
323006,
324044,
337929,
},
["Poseer en la espalda"] = {
322713,
},
["Volar con Xandria"] = {
322714,
325221,
334761,
351962,
352198,
},
["Machacar cosas"] = {
322715,
},
["Santuario armonizado"] = {
322717,
},
["Vigorización de arboleda"] = {
322721,
342937,
},
["GLOBAL - Hide Players (DNT)"] = {
322722,
},
["Ajustar estado del mundo: Bonus de felicidad (JDA)"] = {
322728,
},
["Confundido"] = {
322737,
405869,
1271277,
1302282,
1306667,
1317497,
},
["Portal de Zolramus"] = {
322738,
322741,
334907,
},
["Carga soñadora"] = {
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
["Equilibrar arma"] = {
322761,
322763,
},
["Piedra del pecado inferior"] = {
322764,
322970,
},
["Tromba ferviente"] = {
322768,
322772,
322780,
},
["Lanzar roca hacia arriba"] = {
322782,
},
["Modificación de escala 90-100%"] = {
322791,
345408,
372691,
},
["Ganchos de carnicero"] = {
322795,
},
["Cuchillada perversa"] = {
322796,
327814,
331415,
339163,
},
["Pedir bombardeo"] = {
322798,
},
["+10 en desuello"] = {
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
["Gancho colgante con correa"] = {
322804,
},
["Erupción pútrida"] = {
322805,
},
["Encender velas"] = {
322809,
},
["Aura de escalado de Shadowlands"] = {
322810,
},
["Semilla del abismo"] = {
322814,
322815,
335817,
347648,
},
["Constricción aérea"] = {
322821,
},
["Rabia de buscador"] = {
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
["Hojas óseas bien afiladas"] = {
322827,
},
["Bibelot de cristal demoníaco"] = {
322828,
},
["Envolturas de furia"] = {
322829,
323076,
},
["Jarabe del acechador oscuro"] = {
322830,
323115,
},
["Iris fantasmal"] = {
322831,
323153,
},
["Medallón de miradaoscura"] = {
322832,
},
["Escudo de furia sin fin"] = {
322833,
323220,
352138,
352139,
},
["Pezuña furiosa"] = {
322834,
},
["Marca del ogro"] = {
322835,
326486,
},
["Sello cambiante"] = {
322836,
},
["Ojo de cadáver"] = {
322837,
326502,
},
["Alafrenesí"] = {
322838,
348338,
},
["Alaveloz"] = {
322839,
324917,
},
["Alafuerte"] = {
322840,
},
["Alafuria"] = {
322841,
324919,
},
["Cadenas espantosas"] = {
322842,
},
["Lazo con pinchos del torturador"] = {
322843,
},
["Venda de enfoque"] = {
322844,
326510,
},
["Espina desgarradora"] = {
322845,
326553,
},
["Diente de Las Fauces resonante"] = {
322846,
326558,
},
["Yesca siniestra"] = {
322847,
},
["Flujo de inmolación"] = {
322848,
},
["Pechera de devoramaná"] = {
322849,
326559,
},
["Rasapiedra"] = {
322850,
},
["Desgarrador de almas de Zovaal"] = {
322851,
326581,
},
["Piel cinérea"] = {
322852,
322997,
},
["Faltriquera de montero"] = {
322853,
},
["Fajín de montero"] = {
322854,
},
["Fetiche fantasmal"] = {
322855,
},
["Arte de la cabalgata interminable"] = {
322856,
},
["Sello de acechabestias"] = {
322857,
331186,
},
["Envolturas de acechabestias"] = {
322858,
},
["Mocasines de ascenso"] = {
322859,
},
["Anillo de fragmento de odio"] = {
322860,
331357,
331362,
331363,
},
["Flauta de Skoldus"] = {
322861,
},
["Cecina de comealmas"] = {
322862,
},
["Collar óseo"] = {
322863,
},
["Flauta de Skoldus prístina"] = {
322864,
},
["Bolsa de tirador certero"] = {
322865,
331365,
331366,
350350,
},
["Raciones del acróbata"] = {
322866,
331179,
},
["Visión del acróbata"] = {
322867,
},
["Tacos de cadáver"] = {
322868,
331187,
331188,
348662,
},
["Cuchilla del acróbata"] = {
322869,
331369,
},
["Fémur felino"] = {
322870,
331193,
},
["Vientos grabados"] = {
322872,
},
["Sigilo de escudos"] = {
322873,
},
["Cresta quelonia"] = {
322874,
331300,
},
["Emblema de euforia"] = {
322875,
331190,
},
["Vendas de envoltura salvaje"] = {
322876,
},
["Púas de escarcha permanente"] = {
322877,
},
["Agallas de trampero"] = {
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
["Carne desentrañada"] = {
322883,
322884,
322886,
322887,
323309,
323311,
323312,
},
["Desentrañar carne"] = {
322888,
},
["Llevando agua imbuida de ánima"] = {
322889,
},
["Ráfaga tenebrosa"] = {
322895,
322898,
322903,
322969,
322976,
323891,
324103,
324104,
},
["Teletransporte reflejado a: Exterior de Salto del Pecado"] = {
322896,
},
["Teletransporte reflejado a: Interior de Salto del Pecado"] = {
322897,
},
["Llamar larva de gormito"] = {
322905,
322909,
},
["\"Ayudante\""] = {
322906,
},
["Fijarse en Kaal"] = {
322914,
},
["Ocultarse tras una ruptura"] = {
322916,
322919,
322957,
},
["Sumersión de polvo"] = {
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
["Volver al carruaje"] = {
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
["Arrojar escombros"] = {
322943,
322945,
322974,
323432,
346036,
378017,
378030,
378043,
},
["Invitado de honor"] = {
322955,
399316,
},
["Que se haga la luz"] = {
322956,
},
["Brebaje reconstituyente: determinación"] = {
322960,
},
["Sombrero de copa para el té"] = {
322964,
322971,
322973,
},
["Visiones de luz de pecado"] = {
322977,
322982,
339237,
},
["[DNT] Summon Bell"] = {
322979,
},
["Flema acídula"] = {
322980,
362480,
445830,
},
["Campana de pureza"] = {
322983,
323054,
},
["Haz de kyriano jurafauces"] = {
322988,
},
["Búsqueda de la serenidad"] = {
322989,
},
["Piedra del pecado emergente"] = {
322998,
},
["Perderse en sus pensamientos"] = {
323004,
325010,
},
["Debatir sobre sabores del té"] = {
323005,
325015,
},
["Disfrutar del aroma"] = {
323007,
325016,
},
["Ligado al Vacío"] = {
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
["Calcinación sagrada"] = {
323017,
323018,
},
["Poder del Carcelero"] = {
323028,
323032,
323045,
323324,
323331,
},
["Sujetar velas"] = {
323030,
},
["Veneno debilitador vehemente"] = {
323033,
},
["Invocar maligno formal"] = {
323034,
345856,
},
["Mayordomo maligno formal"] = {
323035,
345857,
},
["Puntas de ala cortantes"] = {
323037,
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
["Aura de prevención de correa de gancho colgante"] = {
323063,
},
["Cancelar aura de prevención de correa de gancho colgante"] = {
323065,
},
["Cristal de mando activado"] = {
323066,
},
["Luz bendecida"] = {
323070,
},
["Lista de invitados"] = {
323073,
},
["Disolvente volátil"] = {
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
["Llavero de Kevin"] = {
323079,
323427,
},
["Ánima pura"] = {
323080,
330683,
336562,
},
["Baba purificadora nacida de la plaga"] = {
323081,
323476,
323478,
},
["Fragmento de vida"] = {
323088,
323100,
323958,
345496,
345505,
},
["Viajar con Blop"] = {
323089,
},
["Ataque preventivo de Apestín"] = {
323090,
323416,
},
["Revestimiento sin fricción de Flemín"] = {
323091,
323385,
323536,
},
["Invocar cristal de maldracita"] = {
323093,
},
["Forma definitiva"] = {
323095,
323524,
},
["Rocas de repetidor"] = {
323101,
},
["Volar con Xandria a la necrópolis"] = {
323103,
},
["Bendición de la Arconte"] = {
323104,
345474,
345484,
345485,
345502,
345537,
345538,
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
["Campana de pureza potenciada"] = {
323121,
},
["Barra de energía de golpe de odio"] = {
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
["Barra de energía de jefe abominación"] = {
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
["Ritual de sufrimiento"] = {
323145,
},
["Entregarse a la oscuridad"] = {
323149,
325697,
},
["Cornada de ánima"] = {
323155,
323157,
},
["Sabotaje amargo"] = {
323159,
323207,
},
["Acusado"] = {
323162,
},
["Acusando"] = {
323164,
},
["Imbuir catalizador"] = {
323169,
324624,
},
["Sentencia: orgullo"] = {
323170,
},
["Corrupción putrefacta"] = {
323171,
339262,
383599,
383602,
383603,
383766,
383768,
},
["Energía láser de maldracita"] = {
323175,
},
["Lágrimas del bosque"] = {
323177,
323187,
323197,
323202,
323203,
323263,
},
["Sentencia: agresión"] = {
323179,
},
["Sentencia: cobardía"] = {
323181,
},
["Sentencia: avaricia"] = {
323183,
},
["Sentencia: hipocresía"] = {
323185,
},
["Ventaja: Agua imbuida de ánima"] = {
323208,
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
["Charco de ánima"] = {
323250,
},
["Ventaja: Corona de honor"] = {
323289,
},
["Ventaja: Ropero aojado"] = {
323290,
},
["Ventaja: Champiñones elásticos"] = {
323291,
},
["Ventaja: Campana de convocación"] = {
323293,
},
["Ventaja: Tetera de la suerte de Moche"] = {
323294,
},
["Ventaja: Hueso de Huesudo"] = {
323295,
},
["Ventaja: Fiesta de poza de dragadores"] = {
323296,
},
["Ventaja: ventaja 9"] = {
323297,
},
["Ventaja: Permiso de carreras"] = {
323298,
},
["Ventaja: ventaja 11"] = {
323299,
},
["Ventaja: ventaja 14"] = {
323300,
},
["Ventaja: ventaja 13"] = {
323301,
},
["Ventaja: ventaja 12"] = {
323302,
},
["Ventaja: ventaja 15"] = {
323303,
},
["Volar con Xandria al Templo del Coraje"] = {
323306,
},
["Gancho de carnicero de machaque reblandecedor"] = {
323327,
332629,
},
["Sostener roca"] = {
323335,
},
["¡Temel!"] = {
323339,
323340,
},
["Oscuridad aferradora"] = {
323347,
323365,
323378,
419670,
419671,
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
["Parasol \"totalmente seguro\" de Theotar"] = {
323374,
323408,
323472,
},
["Liberar pecado"] = {
323380,
323381,
328341,
},
["Impacto de recogida de ánima"] = {
323384,
},
["Impulso"] = {
323390,
325240,
359933,
384262,
427640,
427641,
1215159,
},
["Ritual de tragedia"] = {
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
["Espíritu viajero de Blop"] = {
323396,
323399,
327186,
},
["Monitor de sanación"] = {
323397,
},
["Reflejo de culpa"] = {
323402,
},
["Mensaje importante"] = {
323404,
},
["Piedra del pecado devastadora"] = {
323405,
},
["Cuchillada dentada"] = {
323406,
},
["Descarga de tragedia"] = {
323409,
},
["Vulnerabilidad de ánima"] = {
323410,
},
["Paso: Iniciar refrigerios (JDA)"] = {
323417,
},
["Marca de la cruzada inferior"] = {
323421,
},
["Marca de la cruzada"] = {
323422,
334208,
},
["Marca de la cruzada superior"] = {
323423,
},
["Vamos a volar un parasol"] = {
323424,
},
["Aterrizaje de baba"] = {
323426,
},
["Inicio de disolver Bastión"] = {
323429,
325635,
},
["Ubicación final"] = {
323430,
},
["Comerse el mundo"] = {
323433,
323873,
},
["Estigma de orgullo"] = {
323437,
338903,
},
["Perjuicio de orgullo oculto"] = {
323441,
},
["Asalto cáustico"] = {
323444,
},
["Toxina de ánima"] = {
323446,
},
["Ensalmo de Reldorn"] = {
323447,
323448,
},
["Parasol hecho a mano"] = {
323449,
},
["Canalizar Contrarrestar"] = {
323451,
323452,
323512,
323513,
345159,
345160,
},
["Caída lenta + Caída segura"] = {
323459,
342286,
348053,
1285736,
},
["Caída de dragador"] = {
323467,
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
["Ritual de desafío"] = {
323479,
},
["¡Rescate!"] = {
323484,
323487,
},
["Disolvente volátil: humanoide"] = {
323491,
},
["Efecto mítico de Bomba de ánima"] = {
323495,
},
["Disolvente volátil: aberración"] = {
323497,
},
["Disolvente volátil: bestia"] = {
323498,
},
["Disolvente volátil: demonio"] = {
323500,
},
["Disolvente volátil: dragonante"] = {
323502,
},
["Disolvente volátil: elemental"] = {
323504,
},
["Disolvente volátil: gigante"] = {
323506,
},
["Disolvente volátil: mecánico"] = {
323507,
},
["Disolvente volátil: no-muerto"] = {
323509,
323510,
},
["Paso: Iniciar Ceremonia de clausura (JDA)"] = {
323527,
},
["Entrar en Torghast"] = {
323528,
328145,
328160,
334551,
338288,
339269,
339304,
342935,
344389,
344642,
},
["Paso: Iniciar Tributo (JDA)"] = {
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
["Canalizar ánima (cristales de ritual)"] = {
323539,
},
["Susurro de hada"] = {
323541,
},
["Rezumando"] = {
323542,
323543,
462327,
462332,
468485,
},
["Frenesí voraz"] = {
323546,
323557,
337045,
355315,
},
["Estatua de bruto natopiedra"] = {
323550,
},
["Salva de poder"] = {
323552,
},
["¡Guerra de comida!"] = {
323562,
323574,
},
["Lanzar gelatina"] = {
323563,
327880,
},
["Caótico"] = {
323565,
323571,
327339,
327446,
385511,
386116,
},
["Pulverizador morado"] = {
323566,
1216110,
},
["Esencia derramada"] = {
323567,
323569,
332332,
332334,
},
["Pulverizador verde"] = {
323568,
1216108,
},
["Peste rodante"] = {
323572,
328031,
330098,
331922,
},
["Carga ensangrentada"] = {
323575,
328032,
},
["La escena de la corte"] = {
323577,
323578,
323579,
342829,
},
["Espejo de Nathria"] = {
323581,
323582,
345767,
},
["Portal de necrópolis"] = {
323585,
338899,
338900,
},
["Comprobando"] = {
323586,
384104,
388416,
},
["Bendición de los ojos"] = {
323591,
},
["Veneno de viuda"] = {
323592,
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
["Limpiar manos"] = {
323602,
},
["Ambrosía de miel de lúpulo"] = {
323603,
},
["Miel de lúpulo"] = {
323604,
},
["Fijación inquietante"] = {
323605,
323650,
323656,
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
["Carga de pecado"] = {
323611,
},
["Pecado rebosante"] = {
323613,
323635,
},
["Pulso creciente de vaina de jardín"] = {
323616,
},
["Introducir espíritu"] = {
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
["Jardín de Ardenweald raro"] = {
323628,
},
["Jardín de Ardenweald poco común"] = {
323630,
},
["Jardín de Ardenweald épico"] = {
323632,
},
["La caza"] = {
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
["Babas alteradas por Las Fauces"] = {
323642,
323643,
323644,
323645,
},
["Arrebato gaseoso"] = {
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
["Golpes devastadores"] = {
323675,
323676,
467274,
},
["Carne pútrida"] = {
323680,
},
["Falla enredadora"] = {
323683,
323685,
323825,
},
["Heridas podridas"] = {
323689,
323726,
},
["Orbe de comunicación"] = {
323697,
},
["Dar tiempo libre"] = {
323699,
},
["Exanimación"] = {
323702,
323709,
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
["Teletransporte reflejado a: Salto del Pecado"] = {
323738,
},
["Impacto residual"] = {
323739,
},
["Semblante efímero"] = {
323741,
},
["Teletransporte reflejado a: Cámara Abandonada"] = {
323742,
},
["Llamar a Bastión"] = {
323746,
323751,
},
["Pisotear carne"] = {
323748,
},
["Receptáculo de expiación"] = {
323749,
323848,
335365,
335368,
},
["Elección del jugador 1"] = {
323754,
},
["Vitalidad de alma"] = {
323755,
},
["Retirada estratégica"] = {
323757,
323758,
},
["Carne residual"] = {
323759,
},
["Escaramuza eterna"] = {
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
["Teletransporte reflejado a: Distrito de las Ascuas"] = {
323763,
},
["Convocar a los espíritus"] = {
323764,
337433,
391528,
440335,
},
["Marca de matanza"] = {
323765,
},
["Desafío de Emeni"] = {
323766,
},
["Lanzamiento de la IA - Reparación"] = {
323767,
338877,
338888,
338890,
338891,
338892,
338893,
338894,
338895,
338896,
338897,
338898,
},
["Cólera dominante"] = {
323778,
},
["Flor nocturna silvestre"] = {
323787,
},
["Manifestación de la envidia"] = {
323788,
323789,
},
["Script de escena"] = {
323795,
},
["Combinar polvo de alma"] = {
323796,
},
["Combinar fragmento sagrado"] = {
323797,
},
["Tocar marca"] = {
323803,
},
["Buscador oscuro"] = {
323804,
},
["Stand Var 0"] = {
323805,
},
["Disipación perforadora"] = {
323810,
323821,
335915,
},
["Bilis palpitante"] = {
323811,
},
["Barra de carga de artilugio explosivo"] = {
323812,
},
["Visual sombrío cosmético de Disipación perforadora"] = {
323814,
},
["Barra de energía de artilugio explosivo"] = {
323815,
},
["Vengador abjurante"] = {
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
["Agarre de la muerte"] = {
323831,
},
["Renacimiento maldito"] = {
323835,
323837,
},
["Esparcir polvo"] = {
323836,
},
["Reanimar cadáver"] = {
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
["Carga perversa"] = {
323845,
323846,
323880,
},
["Neutralizar catalizador"] = {
323847,
},
["Pulso del más allá"] = {
323852,
323853,
},
["Palabra de Nathria"] = {
323858,
323859,
},
["Enterramiento virulento"] = {
323860,
323861,
},
["Bolsa de pestes de Marileth"] = {
323866,
323870,
},
["Aura de forja"] = {
323868,
},
["Envenenar botella"] = {
323876,
},
["Láser de dedo eco X-tremo"] = {
323877,
323895,
323900,
323903,
323992,
324011,
324047,
},
["Envoltura de niebla"] = {
323881,
323888,
},
["Asolar alma"] = {
323882,
323890,
323994,
325114,
325115,
325116,
},
["Podar los setos"] = {
323883,
323886,
325465,
},
["Mojo sublime de Bwonsamdi"] = {
323884,
},
["Alma de Las Fauces"] = {
323906,
346798,
},
["Hueso inscrito con runas"] = {
323911,
324358,
},
["Teletransporte a: Trono del Prelado"] = {
323912,
324272,
338624,
345729,
},
["Carne tensada"] = {
323913,
},
["Hiloafilado"] = {
323914,
},
["Firmeza de los probados"] = {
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
["Dedos de cartílago"] = {
323918,
324463,
},
["Masticadores rechinantes"] = {
323919,
324242,
},
["Preaviso."] = {
323920,
},
["Piel magnífica de Emeni"] = {
323921,
328210,
},
["Natopiedra sosteniendo bote de ánima"] = {
323922,
},
["Jabalina perforaalas"] = {
323925,
},
["Remolino de sombras"] = {
323927,
323928,
324072,
324108,
348749,
},
["Teletransporte al Jardín de Ardenweald"] = {
323933,
324002,
},
["Rebuscar arma"] = {
323937,
323955,
323956,
},
["Seguimiento de misiones de Índigo"] = {
323939,
},
["Seguimiento de misiones de Calix"] = {
323942,
},
["Seguimiento de misiones de Sawn"] = {
323948,
},
["Seguimiento de misiones de Moriaz"] = {
323949,
},
["Arrancar cabeza"] = {
323959,
323963,
344247,
344249,
345574,
345575,
345576,
},
["Desaparición de dechado"] = {
323960,
},
["Resistir el control"] = {
323966,
},
["Romper el control"] = {
323968,
},
["Hogar de la muerte"] = {
323970,
},
["Revivir aquí"] = {
323974,
},
["Entre túnel/clima"] = {
323977,
343644,
},
["Conexión vital"] = {
323981,
323983,
323984,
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
["Relámpago del tigre potenciado"] = {
323999,
335913,
360829,
},
["Dador de pistas"] = {
324005,
},
["Tratante G'exa - Probador de jugador"] = {
324006,
324007,
},
["Desgarrar almas"] = {
324012,
336749,
1259677,
1259682,
1259683,
1259684,
},
["Marcar: Fase de combate iniciada (JDA)"] = {
324013,
},
["Marcar: Fase de entretenimiento iniciada (JDA)"] = {
324014,
},
["Portal de Ardenweald"] = {
324015,
},
["Necrosfera"] = {
324018,
324032,
},
["Aterrizaje aplastante"] = {
324019,
},
["Naipe de la Luna Negra de Voracidad"] = {
324035,
},
["Naipe de la Luna Negra de Reposo"] = {
324036,
},
["Naipe de la Luna Negra de Putrescencia"] = {
324037,
},
["Frasco de espíritu de equipo"] = {
324038,
},
["Naipe de la Luna Negra de Indómito"] = {
324039,
},
["Salpicadura de espíritu de equipo"] = {
324040,
},
["Lanzar rompehuesos"] = {
324061,
},
["Salir de Torghast"] = {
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
["Desarmar arma"] = {
324067,
},
["Duelo del destino"] = {
324069,
324121,
338833,
},
["Púa ósea dentada"] = {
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
["Conductor de misión del mundo ¡Por el honor!"] = {
324075,
},
["Tintar"] = {
324084,
353614,
},
["Radiancia brillante"] = {
324086,
324092,
325742,
325747,
325752,
327107,
337778,
372986,
},
["Refuerzo para armadura desolado"] = {
324087,
},
["Refuerzo para armadura desolado pesado"] = {
324088,
},
["Esencia de Z'rali"] = {
324089,
},
["Trascender la carne"] = {
324091,
},
["Todos contra todos"] = {
324099,
},
["Teletransporte a: Toxxulanar"] = {
324100,
},
["Marca del inquisidor"] = {
324110,
},
["Activar cajón de los Especuladores"] = {
324111,
},
["Descarga perversa"] = {
324112,
326829,
338003,
},
["Arrojar basura"] = {
324115,
},
["Interactuar con hechizo de cobertura"] = {
324117,
324124,
324302,
330056,
330058,
},
["Veneno bebido"] = {
324125,
},
["¡A tu salud!"] = {
324126,
},
["Conjurar cofre de recuerdo"] = {
324130,
},
["Estandarte de conquistador"] = {
324143,
325788,
325862,
335931,
343714,
},
["Zancada oscura"] = {
324146,
324148,
324154,
1256005,
1256006,
1256042,
1256132,
1286327,
},
["Disparo despellejador"] = {
324149,
337046,
},
["Cincelar"] = {
324155,
324157,
338716,
},
["Marca del despellejador"] = {
324156,
},
["Estado del vórtice"] = {
324158,
},
["Llevar bellotas de ánima"] = {
324159,
},
["Trauma resuelto"] = {
324161,
},
["Lanzar bellota de ánima"] = {
324168,
},
["Misil de carga perversa"] = {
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
["Invocar dechado de la pureza"] = {
324188,
},
["Gracia purificadora"] = {
324189,
324191,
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
["Sigilo de Crinceniza"] = {
324203,
324207,
},
["Carga de cazador de las Sombras"] = {
324204,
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
["Teletransporte a lugar de exploración de los Especuladores"] = {
324214,
324219,
334210,
},
["Llevado por la muerte"] = {
324220,
335936,
},
["Tregua acechante"] = {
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
["Forma de muerte"] = {
324227,
324233,
},
["Hoja serradora"] = {
324230,
324232,
},
["Fin de disolver venthyr de mazmorra de las Catacumbas"] = {
324234,
},
["Retirada de cobertura de la general Kaal"] = {
324244,
},
["Remiendo reconstructivo"] = {
324246,
},
["Rejuvenecimiento verdeante"] = {
324262,
428715,
428716,
428721,
428730,
},
["Puerta de las Sombras (llegada)"] = {
324265,
336934,
},
["Puerta de las Sombras (partida)"] = {
324269,
},
["Semilla de ánima madura"] = {
324273,
324274,
},
["Extrayendo mena viviente maldraxxi"] = {
324277,
},
["Recoger llama eterna"] = {
324280,
},
["Huesos imbuidos de baba"] = {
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
["Rostro sombrío"] = {
324291,
},
["Forjar almas"] = {
324292,
357623,
},
["Chillido estridente"] = {
324293,
},
["Barra de energía del escudo de baba"] = {
324300,
},
["Escrito de ritual"] = {
324303,
},
["Barra de energía de baba"] = {
324304,
},
["Sobrecargar ánima"] = {
324307,
324317,
},
["Llevar jabalina"] = {
324308,
},
["Bastón de renegado"] = {
324316,
324319,
},
["Máscara de Bwonsamdi"] = {
324322,
324324,
},
["Malas lenguas"] = {
324325,
324338,
324379,
},
["Maldición de fatalidad mejorada"] = {
324326,
},
["Refriega"] = {
324327,
328198,
334325,
},
["[DNT] Swirl Cosmetic"] = {
324347,
},
["Alivio Crepuscular"] = {
324355,
},
["Engatusar"] = {
324359,
324364,
},
["Vientos segadores"] = {
324362,
324372,
373526,
376802,
384095,
384099,
385484,
385644,
386872,
389266,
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
["Bobina de cuerda"] = {
324371,
},
["Longevidad alquímica"] = {
324375,
},
["Longevidad culinaria"] = {
324376,
},
["Guadaña gélida"] = {
324381,
},
["Pinchos gélidos"] = {
324387,
324391,
},
["Pinchos de tumba"] = {
324390,
},
["Estoque equipado"] = {
324404,
},
["Energía prohibida"] = {
324409,
},
["Comer vaina"] = {
324413,
},
["Invocar baba mefítica"] = {
324416,
},
["Ánima de Vol'jin"] = {
324419,
},
["Misil relámpago temible"] = {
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
["Aura de controlador de desafío de la general Kaal"] = {
324430,
},
["Tocado por el fin"] = {
324433,
337930,
},
["Piernas cartilaginosas"] = {
324440,
324523,
},
["Cálculo de hogar"] = {
324441,
324547,
},
["Desgarro fulminante"] = {
324447,
},
["Muerte manifiesta"] = {
324449,
324514,
},
["Barda de cuero desolado"] = {
324454,
324456,
},
["Llamada a Zolramus"] = {
324455,
325850,
},
["Invocación de baba viviente"] = {
324460,
},
["A: Callejón sin salida 1"] = {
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
["A: Callejón sin salida 2"] = {
324487,
},
["A: Grupo 3"] = {
324489,
},
["Iniciar combate de la general Kaal"] = {
324496,
},
["A: Callejón sin salida 3"] = {
324502,
},
["Inicio de Disolver sangre"] = {
324504,
},
["Onda de baba"] = {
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
["Pisotón de peste"] = {
324527,
331236,
333424,
333425,
333426,
446477,
459022,
459024,
},
["A: Grupo 4"] = {
324530,
},
["A: Grupo 5"] = {
324532,
},
["Acto indecoroso"] = {
324535,
340612,
346526,
346527,
346584,
346802,
},
["Clariposas en cuerdas"] = {
324537,
324551,
330812,
343958,
359105,
},
["A: Callejón sin salida 4"] = {
324538,
},
["En el desafío"] = {
324539,
},
["Flechas de ánima"] = {
324541,
},
["Armonizar cálculo de hogar"] = {
324545,
324559,
},
["Cancelar clariposas"] = {
324546,
},
["Buscando por la zona"] = {
324548,
324633,
},
["A: Callejón sin salida 5"] = {
324552,
},
["A: Fin"] = {
324553,
},
["Historia de Sibila Perdida"] = {
324554,
},
["Ánima torrencial"] = {
324563,
324564,
324565,
324566,
324643,
324646,
324647,
324648,
},
["Historia de Theotar"] = {
324573,
},
["Historia de Vulca"] = {
324576,
},
["Hechizo de principiantes"] = {
324578,
},
["Historia de Troche y Moche"] = {
324582,
347809,
},
["Comprobar selección de desafío"] = {
324588,
},
["Conversación de introducción a mazmorra"] = {
324590,
},
["Sacudiendo el polvo de la tetera de la suerte"] = {
324591,
},
["A Oribos"] = {
324594,
351237,
},
["Sujetando cincel + Tallar gema (sentado)"] = {
324597,
},
["Estado de cenizas"] = {
324598,
},
["Vientos cinéreos"] = {
324603,
},
["Resguardo humeante"] = {
324607,
},
["Pisotón cargado"] = {
324608,
425149,
},
["Animar arma"] = {
324609,
},
["Ánima imbuida"] = {
324623,
346390,
},
["Plantar semilla de alma"] = {
324625,
},
["Liberando espíritu restaurado"] = {
324626,
},
["Llamada estimulante"] = {
324634,
324636,
324638,
},
["Forzado a servir"] = {
324639,
},
["Sacar parasol"] = {
324640,
},
["Levantar parasol"] = {
324651,
},
["Peste debilitadora"] = {
324652,
331238,
337884,
446475,
},
["Invocar dechado de la humildad"] = {
324653,
},
["Descarga de locura"] = {
324657,
},
["Flecha de ánima"] = {
324661,
324664,
},
["Plasma ionizado"] = {
324662,
},
["Descenso del duque"] = {
324666,
},
["Taza de té"] = {
324669,
},
["Explosión arcónica"] = {
324670,
324671,
324705,
},
["Salir de la gesta"] = {
324672,
},
["Marcar fantasma"] = {
324673,
},
["Corrupción - Inercia mortal 1"] = {
324680,
},
["Llevar bellota de ánima"] = {
324681,
},
["Golpe a traición"] = {
324683,
},
["Deseo de semillas"] = {
324684,
},
["Invocar bellota de ánima"] = {
324685,
},
["Puerta de la muerte"] = {
324690,
324698,
324702,
324729,
},
["Torrente de ceniza"] = {
324691,
324692,
358625,
},
["Inicio de disolver esencia de Zrali"] = {
324703,
},
["Puerta de la celda"] = {
324704,
324769,
324820,
325354,
328353,
328369,
329469,
},
["Inspeccionando herramientas de vidriero"] = {
324716,
},
["Bendición de remanente de alma"] = {
324717,
},
["Proc de salvador de almas"] = {
324720,
},
["Triturar con fragmentos"] = {
324722,
},
["Revelador de pistas"] = {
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
["Inquebrantable"] = {
324725,
324728,
324734,
335303,
352954,
352955,
352956,
352957,
352958,
457529,
},
["Base de pista"] = {
324727,
},
["Aura del defensor"] = {
324736,
},
["Invocar al administrador"] = {
324739,
328519,
329312,
332574,
},
["Teletransporte de la Arconte"] = {
324741,
},
["Activador de enfurecer"] = {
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
["Invocar buscahuesos"] = {
324751,
324752,
},
["Ingenuo"] = {
324754,
},
["Arqueta"] = {
324756,
},
["Golpe acuchillante"] = {
324758,
325163,
},
["Transferir ánima"] = {
324759,
324760,
350762,
},
["Manifestación de la codicia"] = {
324761,
324763,
},
["Informe de campo del Bosque del Ocaso"] = {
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
["Señal fúngica"] = {
324770,
},
["Soltar arqueta"] = {
324771,
324774,
},
["Estadísticas eternas"] = {
324773,
},
["Cargando con el peso de la Luz"] = {
324775,
},
["Abrigo gujaespino"] = {
324776,
},
["Potenciado por las Sombras"] = {
324777,
},
["Jabalí comiendo"] = {
324778,
},
["Transportar vaina"] = {
324782,
},
["Discurso inspirador"] = {
324785,
351979,
},
["Hermanos matones"] = {
324790,
324794,
351989,
351991,
},
["Descarga de baba"] = {
324795,
408719,
412483,
412485,
412549,
},
["Pistola de baba"] = {
324796,
},
["Succionador necrótico"] = {
324797,
},
["Ritual aliviador"] = {
324804,
},
["Menear el cerrojo"] = {
324819,
},
["Flecha de aspirante"] = {
324821,
326099,
},
["Arco de aspirante"] = {
324822,
},
["Deformado por la Luz"] = {
324832,
},
["Paso óseo"] = {
324833,
},
["Quemado por la Luz"] = {
324834,
},
["Corrupción - Inercia mortal 2"] = {
324837,
},
["Corrupción - Inercia mortal 3"] = {
324839,
},
["Descomposición necrótica"] = {
324840,
324841,
395937,
395938,
},
["Salpicadura monstruosa"] = {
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
["Corrupción - Golpe penetrante 3"] = {
324854,
},
["Alma vulnerable"] = {
324855,
324971,
},
["Corrupción - Golpe penetrante 2"] = {
324856,
},
["Corrupción - Golpe penetrante 1"] = {
324857,
},
["Corrupción - Magistral 3"] = {
324858,
},
["Enredo gujaespino"] = {
324859,
},
["Corrupción - Magistral 2"] = {
324860,
},
["Corrupción - Magistral 1"] = {
324861,
},
["Corrupción - Versátil 1"] = {
324862,
},
["Visión futura"] = {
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
["Corrupción - Severo 1"] = {
324866,
},
["Corrupción - Severo 2"] = {
324868,
},
["Reconectado"] = {
324869,
},
["Corrupción - Severo 3"] = {
324870,
},
["Contención de ánima"] = {
324871,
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
["Quitar acumulación"] = {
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
["Corrupción - Apéndice retorcido 1"] = {
324886,
},
["Corrupción - Apéndice retorcido 2"] = {
324887,
},
["Corrupción - Apéndice retorcido 3"] = {
324888,
},
["Corrupción - Estrellas del infinito 1"] = {
324889,
},
["Corrupción - Estrellas del infinito 2"] = {
324890,
},
["Corrupción - Estrellas del infinito 3"] = {
324891,
},
["Corrupción - Vitalidad emergente 1"] = {
324892,
},
["Corrupción - Vitalidad emergente 2"] = {
324893,
},
["Corrupción - Vitalidad emergente 3"] = {
324894,
},
["Corrupción - Evasivo 1"] = {
324895,
},
["Corrupción - Pulso acelerado 1"] = {
324896,
},
["Corrupción - Pulso acelerado 2"] = {
324897,
},
["Corrupción - Pulso acelerado 3"] = {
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
["Corrupción - Verdad indescriptible 1"] = {
324903,
},
["Corrupción - Verdad indescriptible 2"] = {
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
["Carga en estampida"] = {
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
["Paliza furiosa"] = {
324909,
324922,
337683,
340818,
340819,
},
["Nutrir al bosque"] = {
324914,
},
["Lanzamiento de pegote"] = {
324920,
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
["Reproducir escena: nexo de almas con Mikanikos"] = {
324927,
},
["Voluntad de Lysonia"] = {
324929,
},
["Llevar materias primas"] = {
324930,
},
["Desempolvando"] = {
324937,
384855,
},
["Extrayendo médula ósea maldraxxi"] = {
324948,
},
["Telón de fondo de bar rompible"] = {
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
["El estandarte del Prelado"] = {
324966,
324968,
324970,
},
["Clon umbrío"] = {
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
["Buscar el catalizador"] = {
324981,
324985,
},
["Mordedura de Velo de Niebla"] = {
324986,
324987,
},
["Disparo anunciado: cabeza"] = {
324992,
325033,
},
["Disparo anunciado: brazo"] = {
324993,
325034,
},
["Disparo anunciado: pierna"] = {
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
["Hojas de muchos ojos"] = {
325001,
325002,
},
["Esencia agotada"] = {
325011,
372422,
372427,
372428,
},
["Tiempo para reflexionar"] = {
325012,
},
["Minería de Shadowlands"] = {
325019,
},
["Nova ascendida"] = {
325020,
325041,
},
["Desgarro de Velo de Niebla"] = {
325021,
},
["Barrido serrado"] = {
325022,
329321,
342250,
344993,
358224,
},
["Depredadores de niebla"] = {
325023,
},
["Mandíbulas de piedra"] = {
325024,
329324,
},
["Chakram de muerte"] = {
325028,
325037,
325507,
325553,
335932,
361756,
440343,
},
["De carne"] = {
325029,
},
["Ilusión débil"] = {
325035,
},
["Identificando catalizador"] = {
325039,
},
["Rasganorte seleccionado"] = {
325042,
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
["Carga de la Cacería Salvaje"] = {
325065,
325296,
325303,
325304,
325305,
325321,
},
["Tácticas de la Cacería Salvaje"] = {
325066,
343594,
},
["Cuerno de la Cacería Salvaje"] = {
325067,
325268,
325270,
},
["Enfréntate a tus enemigos"] = {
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
["Ponerse en formación"] = {
325073,
325443,
348392,
},
["Campeón aspirante"] = {
325077,
334704,
},
["Luchando en el círculo"] = {
325078,
},
["Marcar puntos de vuelo"] = {
325083,
325086,
328167,
328194,
328200,
328202,
328207,
328223,
328226,
328227,
328238,
328246,
328247,
328249,
328255,
328267,
328356,
328358,
328359,
328361,
328364,
328366,
328371,
328373,
328375,
328376,
328379,
328381,
328384,
328385,
328386,
328387,
328388,
328419,
328420,
328426,
328428,
328449,
328455,
328459,
328460,
328469,
328478,
344387,
344390,
},
["Chi purificado"] = {
325092,
},
["Salir del bombardeo con Xandria"] = {
325096,
},
["Visión de puerta ilusoria"] = {
325097,
},
["Halagado"] = {
325101,
},
["Hacer un cumplido"] = {
325104,
},
["Barra de energía de hojaveneno"] = {
325105,
},
["Parasol robado"] = {
325112,
},
["Liberación de ánima"] = {
325117,
339073,
339100,
},
["Transfusión profana"] = {
325118,
325203,
},
["Llama valerosa"] = {
325119,
327131,
342543,
},
["Escena de punto de escala de parasol"] = {
325126,
},
["Invocar comealmas"] = {
325127,
325176,
347222,
},
["Halago"] = {
325129,
},
["Buscando juego de herramientas"] = {
325132,
},
["Restos kyrianos"] = {
325141,
325152,
},
["Campana de unción"] = {
325142,
},
["Abrir contenedor de ánima"] = {
325145,
},
["Colocando juego de herramientas de Vulca"] = {
325149,
},
["Piezas descosidas"] = {
325151,
},
["Disparador de seda"] = {
325154,
325155,
325637,
},
["Recogiendo tetera caída"] = {
325157,
},
["Contener goliat"] = {
325158,
},
["Reclutar dragador"] = {
325160,
},
["Colocando tetera de Moche"] = {
325162,
},
["Asesino de linaje"] = {
325170,
332314,
},
["Escudo valiente"] = {
325171,
},
["Visión sombría de fantasma"] = {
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
["Animar murciélago aterrador"] = {
325179,
325185,
325187,
},
["Golpe doloroso"] = {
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
["Invocar especulador"] = {
325192,
325193,
},
["Invocar a Chi-Ji, la Grulla Roja"] = {
325197,
325211,
331645,
343818,
343820,
343821,
344035,
358522,
},
["Corteza"] = {
325204,
},
["Aliento envolvente"] = {
325209,
358560,
},
["Brebaje de polvohueso"] = {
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
["Inyección de ánima"] = {
325223,
325224,
},
["Brecha en el contenedor"] = {
325225,
327101,
327102,
},
["Detonación de ánima"] = {
325226,
349999,
},
["Abanico de hojavenenos"] = {
325230,
},
["Disparo de ánima"] = {
325233,
},
["Tral'ruthen"] = {
325235,
},
["WAPurificación 01 rompible (solo superior)"] = {
325237,
},
["Sujetando lápida"] = {
325239,
},
["Llevar montón de cajones (2)"] = {
325242,
},
["Llevar montón de cajones (3)"] = {
325244,
},
["Transportando espora"] = {
325247,
},
["Prospección de Shadowlands"] = {
325248,
},
["Impacto de la excavación"] = {
325250,
},
["Pecado de orgullo"] = {
325251,
},
["Señal de orgullo"] = {
325252,
},
["Marcar a Emeni Patio de Remiendos"] = {
325253,
},
["Pinchos de hierro"] = {
325254,
325257,
325260,
325261,
325262,
351867,
351872,
},
["Rejuvenecimiento orgulloso"] = {
325255,
},
["Explosión frenadora"] = {
325256,
},
["Maestro de la muerte"] = {
325258,
325274,
325279,
325281,
325288,
334913,
345676,
408375,
},
["Deseo ardiente"] = {
325263,
325265,
},
["Carpe diem"] = {
325264,
394745,
},
["¡Que ruja!"] = {
325266,
},
["Cólera devota"] = {
325272,
},
["250 estigias"] = {
325275,
},
["Poderío sedentario"] = {
325276,
},
["Celeridad perezosa"] = {
325282,
},
["Explosión ascendida"] = {
325283,
325315,
},
["Cuerpo de ensamblaje: \"Chordy\""] = {
325284,
},
["Barra de poder"] = {
325285,
},
["Energizar misil"] = {
325286,
325340,
},
["Descarga exterminadora"] = {
325289,
325299,
327059,
327070,
327072,
335942,
386696,
386698,
386699,
386704,
386705,
},
["Devoción ferviente"] = {
325291,
},
["Energizar medio"] = {
325292,
325339,
},
["Crédito de muerte: Zona de Alexandros asegurada"] = {
325295,
},
["Selección de Las Fauces"] = {
325310,
},
["Disparo de amarre"] = {
325312,
325336,
325362,
325369,
325425,
327806,
345045,
},
["Activar runa de élite"] = {
325313,
325317,
},
["Movimiento apresurado"] = {
325316,
},
["3 almas liberadas"] = {
325318,
},
["Pecado de envidia"] = {
325320,
},
["Miasma envidioso"] = {
325322,
},
["Erupción ascendida"] = {
325326,
347625,
},
["Sanación codiciosa"] = {
325327,
},
["Anillos de sílfides"] = {
325330,
},
["Cerrar contenedor de ánima"] = {
325332,
},
["Inicio de disolver Maldraxxus"] = {
325334,
},
["Impacto de aparición"] = {
325337,
1221950,
},
["Energizar Forzar lanzamiento"] = {
325342,
},
["Cambiatamaños sobrecargado"] = {
325347,
325348,
},
["Envidia hambrienta"] = {
325349,
},
["Fragmentos destructivos"] = {
325350,
325351,
325357,
},
["Inmunidad a balas de glifo de destrucción"] = {
325353,
},
["Lanza jurafauces"] = {
325355,
325423,
325604,
331241,
335027,
335063,
335064,
352195,
353406,
},
["Rito de supremacía"] = {
325360,
325371,
325390,
325723,
325724,
325791,
327440,
},
["Explosión de cambiatamaños"] = {
325364,
},
["Puntos de combo"] = {
325367,
},
["Transporte de Mograine"] = {
325370,
326631,
},
["Velocidad de regeneración de energía"] = {
325372,
},
["Consumir punto de combo"] = {
325376,
},
["Gracia restauradora"] = {
325378,
},
["Exponer deseos"] = {
325379,
325914,
325915,
326256,
331911,
331968,
331969,
331970,
339529,
341621,
},
["Deseos deformados"] = {
325382,
339528,
},
["Selección"] = {
325383,
325409,
325410,
422092,
422101,
},
["Corazón mudable"] = {
325384,
340452,
340569,
},
["Carga de ira"] = {
325385,
},
["Cubierto de spriggans"] = {
325388,
},
["Cancelar 1 acumulación de Cubierto de spriggans"] = {
325389,
},
["Botón de acción extra"] = {
325391,
336664,
},
["No más spriggans sobre mí"] = {
325392,
},
["Tejer clones umbríos"] = {
325396,
},
["Ralentización acumulable de Disparo de amarre"] = {
325397,
},
["Chispa de hiperluz"] = {
325399,
350796,
355922,
},
["Terrallende seleccionada"] = {
325400,
},
["Hojarruna cargada"] = {
325404,
335589,
352724,
352725,
},
["Golpe drenador"] = {
325419,
},
["Vacío de ánima"] = {
325420,
},
["Reabsorber ánima"] = {
325424,
325433,
344840,
},
["Invocar a Hacha Macabra"] = {
325428,
325429,
},
["Volar con Kynthia"] = {
325431,
},
["Lanzar premio"] = {
325438,
},
["Golpe vencedor"] = {
325440,
},
["Vencido"] = {
325442,
},
["Incubación completada"] = {
325445,
},
["Guerrero inicial"] = {
325446,
},
["Cuerpo de ensamblaje: \"Tumorrosa\""] = {
325451,
},
["Cuerpo de ensamblaje: \"Marz\""] = {
325452,
},
["Cuerpo de ensamblaje: \"Atrapamoscas\""] = {
325453,
},
["Cuerpo de ensamblaje: \"Atticus\""] = {
325454,
},
["Invocar a mano del coraje"] = {
325455,
},
["Cuerpo de ensamblaje: \"Miru\""] = {
325458,
},
["Teletransporte a: Aldea de la Caída"] = {
325462,
},
["Clones kyrianos"] = {
325463,
},
["Arma nuclear"] = {
325468,
},
["Engullendo"] = {
325470,
},
["Baluarte de guardapiedra"] = {
325474,
},
["Crisol de Almas"] = {
325487,
},
["Invocar: ácaro devorador"] = {
325488,
325603,
345885,
345951,
},
["Desatar cargas"] = {
325498,
325504,
325516,
336572,
},
["Machaque de conmoción"] = {
325506,
341308,
341471,
341472,
427382,
464876,
474223,
},
["Ánima de Halkias"] = {
325509,
},
["Impulso mortal"] = {
325523,
},
["Portador de peste"] = {
325527,
325548,
1313767,
},
["Carga conjunta"] = {
325528,
},
["Pandaria seleccionada"] = {
325530,
},
["Draenor seleccionado"] = {
325534,
},
["Cataclysm seleccionado"] = {
325537,
},
["Visiones retorcidas"] = {
325538,
},
["Legion seleccionado"] = {
325539,
},
["Embozo de ánima"] = {
325541,
325542,
343948,
348736,
350924,
350926,
350932,
},
["Desatar carga"] = {
325544,
327133,
},
["Baluarte sedaumbría"] = {
325545,
},
["Hojavenenos"] = {
325550,
325551,
331742,
},
["Tajo citotóxico"] = {
325552,
333434,
333437,
333438,
},
["Transportar munición de balista 9.0"] = {
325562,
326019,
},
["Voluntad inmortal"] = {
325563,
325564,
325565,
325568,
325569,
325570,
325572,
326744,
},
["Bendición de la Reina del Invierno"] = {
325582,
326599,
},
["Aguardar la bendición de la reina"] = {
325583,
},
["Recibiendo una bendición"] = {
325584,
},
["Bendecido por la Reina del Invierno"] = {
325585,
},
["Furia de Bwonsamdi"] = {
325587,
327891,
330101,
334663,
},
["Invocar: amenazas de dragador"] = {
325588,
345906,
345954,
},
["¡A talar!"] = {
325589,
},
["Explosión desdeñosa"] = {
325590,
},
["Jabalinas fieles"] = {
325591,
327132,
},
["Fragmentos de sombra"] = {
325593,
325596,
325611,
327125,
335307,
},
["Quemadura de ánima"] = {
325595,
},
["Travesía al Corazón del Bosque"] = {
325602,
},
["Travesía a la Cresta Desmoronada"] = {
325607,
},
["Extraer recuerdo"] = {
325609,
329017,
329019,
329021,
334021,
336568,
336571,
336678,
336679,
337132,
337138,
337365,
337366,
337487,
337489,
339387,
339388,
339568,
339569,
339817,
339821,
340372,
340373,
340386,
340387,
},
["Travesía a Clarosereno"] = {
325614,
345302,
},
["Travesía a las Orillas de la Vida"] = {
325616,
},
["Travesía a la Arboleda del Manto Nocturno"] = {
325617,
},
["Travesía a la Colmena Gorm"] = {
325618,
},
["Travesía a Tirna Scithe"] = {
325619,
},
["Travesía a Retiro del Ancestro"] = {
325620,
},
["Travesía a la Linde del Bosque"] = {
325621,
},
["Clave de traslado"] = {
325624,
325848,
334775,
},
["Travesía a lo desconocido"] = {
325626,
325627,
325628,
325629,
325657,
325658,
325660,
325663,
336475,
336480,
343559,
343573,
},
["Prisionero"] = {
325639,
325699,
325704,
},
["Dentro de El Anillo"] = {
325641,
325668,
325669,
325670,
325671,
325672,
325674,
325675,
325676,
325677,
325678,
325679,
325680,
325681,
325682,
325683,
325685,
325686,
325688,
355203,
},
["Colapso cósmico"] = {
325647,
325691,
},
["Resonador arcóntico"] = {
325651,
325653,
325656,
},
["Invocar inyectora"] = {
325655,
},
["Alma partida"] = {
325661,
},
["Telarañas de seda"] = {
325692,
},
["Shadowlands"] = {
325693,
},
["Llamamiento al caos"] = {
325696,
325698,
325706,
403382,
408487,
},
["Recoger pecados"] = {
325700,
},
["Recoger disparador de seda"] = {
325707,
},
["Absorber pecado"] = {
325708,
325715,
},
["Ánima persistente"] = {
325713,
325718,
332669,
339553,
339554,
342281,
},
["Mal incontrolado"] = {
325717,
325750,
325754,
},
["Añadir punto de combo"] = {
325720,
},
["Calmar zancaseda"] = {
325722,
326008,
},
["Artificio cósmico"] = {
325725,
},
["Confluencia de ánima"] = {
325726,
337263,
},
["Enjambre adaptable"] = {
325727,
325733,
325748,
335935,
391888,
391889,
391891,
440342,
446701,
},
["Granada de fragmentos de hueso"] = {
325728,
},
["Todos los cristales drenados"] = {
325729,
},
["Parche de Herne"] = {
325734,
},
["Barrera de ánima"] = {
325735,
331021,
},
["Vaina de semilla silvestre activa"] = {
325739,
},
["Semilla de Maldraxxus"] = {
325743,
},
["Dar seda"] = {
325744,
326098,
},
["Llevar bandeja"] = {
325745,
325824,
325825,
},
["Parámetros de luz: Sala de Skoldus"] = {
325755,
},
["Teletransporte a: Bancal Eterno"] = {
325756,
},
["Parámetros de luz: Cámaras de Fracturas"] = {
325759,
},
["Parámetros de luz: Forjas de Almas"] = {
325760,
},
["Parámetros de luz: Cruce Corazongélido"] = {
325761,
},
["Parámetros de luz: Mort'regar"] = {
325762,
},
["Parámetros de luz: La Parte Alta"] = {
325766,
},
["Ánima embotellada"] = {
325768,
325769,
325774,
325917,
326257,
329620,
331975,
331976,
331977,
331980,
339075,
339555,
339556,
339557,
342280,
},
["Iniciar misiones de introducción de Oribos"] = {
325773,
},
["Lanzar misión de introducción de Oribos"] = {
325775,
},
["Insignia del Ejército de la Oscuridad"] = {
325776,
},
["Teletransporte a: Salas de la Expiación"] = {
325777,
348534,
},
["Teletransporte a: Bosque de la Desgracia"] = {
325778,
},
["Misiles de cristal"] = {
325779,
},
["Teletransporte a: Fortaleza de la Dominancia"] = {
325780,
},
["Teletransporte a: Matorral de los Alimentadores"] = {
325781,
},
["Dejar ofrenda"] = {
325786,
},
["Gloria"] = {
325787,
326068,
353577,
364934,
},
["Duda emergente"] = {
325790,
},
["Forjado en el honor"] = {
325792,
325794,
325795,
325796,
341517,
341518,
347579,
349965,
349966,
349967,
349968,
349969,
349970,
349971,
354537,
354595,
354596,
354599,
354604,
354606,
354608,
372875,
372876,
372877,
372878,
372879,
372880,
372881,
},
["Ampolla de Luz"] = {
325800,
},
["Ampolla de dolor"] = {
325801,
},
["Cosmos desatado"] = {
325807,
},
["Nube tóxica"] = {
325811,
455885,
455891,
},
["Cosecha de seda"] = {
325813,
325843,
},
["Zancaseda giratorio"] = {
325822,
},
["Creador de listas"] = {
325828,
},
["Poderío necrótico"] = {
325829,
325832,
},
["Cáliz sin fondo"] = {
325830,
325865,
},
["En la lista"] = {
325837,
},
["Descarga disolvente"] = {
325844,
},
["Semilla de Revendreth"] = {
325845,
},
["Pecados agravantes"] = {
325846,
},
["Peso del pecado"] = {
325851,
},
["Marca de marcador de lista"] = {
325853,
},
["Tornado de huesos"] = {
325854,
},
["Orbe cáustico"] = {
325855,
325858,
325921,
325927,
325960,
},
["Color de poder"] = {
325856,
},
["Ánima replicada"] = {
325859,
342282,
},
["Enviar evento de rumor"] = {
325864,
326300,
336505,
},
["Consumir pecado"] = {
325866,
326838,
326840,
},
["Piedra del parlamento"] = {
325867,
325870,
},
["Maldición de desintegración"] = {
325872,
325879,
},
["Tirar de cadena tractora"] = {
325874,
329129,
},
["Marca de desintegración"] = {
325876,
},
["Drenar cadáver"] = {
325880,
},
["Llantos angustiados"] = {
325881,
325885,
326038,
326042,
},
["Thanikos se va volando"] = {
325884,
},
["Réplica ancestral"] = {
325886,
326062,
326076,
326083,
337446,
343607,
343626,
},
["Estrigidio"] = {
325887,
},
["Poderío maldraxxi"] = {
325888,
325889,
},
["Orbes de visión oscura"] = {
325890,
},
["Pecado consumido"] = {
325891,
},
["Cognición compartida"] = {
325908,
325936,
},
["Insensibilizado"] = {
325910,
},
["Mograine está cerca"] = {
325911,
},
["Ánima concentrada"] = {
325922,
325923,
326258,
331588,
331589,
331590,
332664,
332665,
332674,
332675,
332676,
342321,
},
["Pecados del pasado"] = {
325924,
325925,
326036,
326040,
326259,
332494,
332495,
332496,
339609,
339610,
342308,
},
["Invocar vehículo de coloso"] = {
325930,
},
["Soberbia rotunda"] = {
325932,
331935,
},
["Cuenta atrás para los spriggans"] = {
325944,
325951,
},
["Lanzar baba"] = {
325946,
325947,
},
["Teletransporte a la arena"] = {
325949,
325950,
334133,
334134,
351893,
357627,
},
["Recoger recuerdo"] = {
325955,
},
["Forzar abandonar vehículo"] = {
325957,
},
["Explorador ensombrecido"] = {
325958,
},
["Invocar a Thanikos"] = {
325962,
},
["Ritual de Dimitri"] = {
325963,
},
["Salto de Las Fauces a Ve'nari"] = {
325968,
325969,
},
["Envenenadores"] = {
325975,
325977,
},
["Muerte ritual"] = {
325982,
},
["Teletransporte a la Sala de la Enjuiciadora"] = {
325986,
},
["Transportando a Gertie Jr."] = {
325989,
325996,
},
["Cancelar Transportando a Gertie Jr."] = {
325990,
325997,
},
["Preparar justa"] = {
325992,
330687,
330689,
},
["Ánima recibida"] = {
325995,
},
["Marcha del penitente"] = {
325999,
328117,
328122,
328222,
328264,
328274,
328276,
328277,
},
["Discreción"] = {
326002,
},
["Haz de cadáver"] = {
326004,
326006,
326025,
},
["Indignación"] = {
326005,
332724,
332734,
332746,
332749,
384049,
},
["Yelmo de madera"] = {
326007,
},
["Tejer seda"] = {
326009,
},
["Charco de descomposición"] = {
326016,
326308,
337182,
},
["Ácido de descomposición"] = {
326017,
326309,
},
["Lleno de ácido"] = {
326018,
},
["Ampolla de sanación"] = {
326024,
},
["Ampolla de maestría"] = {
326027,
},
["Llamas atormentadoras"] = {
326031,
357232,
357234,
357236,
},
["Alimentación implacable"] = {
326032,
326047,
326050,
},
["Plaga"] = {
326041,
},
["Estimular resistencia"] = {
326046,
},
["Destilar esencia"] = {
326052,
},
["Oleada primigenia"] = {
326059,
327161,
327162,
327163,
327164,
335941,
375982,
375984,
375985,
375986,
398809,
428332,
440347,
1272154,
},
["Teletransporte desde la Sala de la Enjuiciadora"] = {
326060,
},
["Teletransporte a: Casa de los Ojos"] = {
326061,
},
["Teletransporte a: Casa de los Rituales"] = {
326063,
},
["Piedra de hogar de Ardenweald"] = {
326064,
},
["Teletransporte a: Casa de las Plagas"] = {
326065,
},
["Teletransporte a: Reclusa de Seisvueltas"] = {
326071,
},
["Orbe de inyectora"] = {
326073,
326075,
335173,
},
["Bendición de inyectora"] = {
326078,
},
["Eliminar misiones de rastreo"] = {
326081,
},
["Teletransporte al contenedor"] = {
326084,
326086,
},
["Asalto punzante"] = {
326090,
},
["Estandarte de muchos ojos"] = {
326091,
},
["Red de ánima"] = {
326094,
326138,
326139,
326538,
339612,
339613,
339614,
},
["Suicidio instantáneo"] = {
326096,
455323,
1253906,
1255709,
},
["Invocar: Mortecolmillo"] = {
326097,
326111,
},
["Esencia de Lysonia"] = {
326102,
},
["Mueh'zala"] = {
326104,
326107,
326108,
326148,
326150,
326211,
327429,
327442,
327443,
327444,
327554,
330612,
331575,
334565,
334578,
334740,
334807,
334813,
},
["Invocar a Apolon"] = {
326109,
},
["Apolon en posición"] = {
326112,
},
["Artemede en posición"] = {
326113,
},
["Invocar a Artemede"] = {
326114,
},
["Teletransporte a: Agujero en la Pared"] = {
326115,
},
["Dentro de los límites"] = {
326118,
332961,
},
["Recuerdos destrozados"] = {
326123,
326124,
},
["Golpe de necrofuego"] = {
326125,
326126,
},
["Transportando baba"] = {
326128,
},
["Sufrimiento continuado"] = {
326134,
339605,
},
["Colocando yelmo"] = {
326140,
326141,
},
["Jaula de humildad"] = {
326144,
326145,
},
["Recuerdo hiriente"] = {
326146,
329437,
362154,
},
["¡Embiste!"] = {
326156,
326163,
},
["Destrozar realidad"] = {
326171,
326221,
327147,
334192,
},
["Invocar taxi larión"] = {
326172,
326716,
326717,
},
["Dar forma a ánima"] = {
326206,
},
["Ansiedades insidiosas"] = {
326227,
326261,
326262,
326264,
329436,
329439,
329440,
},
["Sabiduría natural"] = {
326228,
},
["Invocar a la señora de la guerra Breka"] = {
326232,
},
["Summon Wrathion (DNT)"] = {
326235,
},
["Tocando el cuerno"] = {
326236,
326237,
},
["Invocar: Niya"] = {
326239,
},
["Invocar: Tejesueños"] = {
326240,
},
["Invocar: Korayn"] = {
326241,
},
["Tocar el laúd"] = {
326244,
},
["Lanzar pringue"] = {
326245,
},
["Efectos tácticos"] = {
326246,
},
["Iniciar misión 4"] = {
326250,
},
["Aprehender almas"] = {
326265,
},
["Apagarse"] = {
326282,
},
["Destrozando puerta"] = {
326288,
326292,
},
["Golpes incomparables"] = {
326293,
},
["Teletransporte propio de trampa de estasis"] = {
326305,
},
["Montar en dracoleón"] = {
326310,
},
["Cuerno de guerra de barón"] = {
326314,
326315,
},
["Golpe monumental"] = {
326316,
},
["Ritual de ánima"] = {
326321,
326327,
326331,
},
["Cuerpo de ensamblaje: \"Niina\""] = {
326379,
},
["Cuerpo de ensamblaje: \"Bolsa de Gas\""] = {
326380,
},
["Teletransporte a detrás de Kael'thas"] = {
326383,
326384,
},
["Incinerador escamavapor"] = {
326390,
},
["Salva de jabalinas fieles"] = {
326392,
326393,
},
["Cubertura de chispa caótica"] = {
326395,
},
["16.º aniversario de WoW"] = {
326396,
},
["Casco terrorífico"] = {
326400,
},
["Cuerpo de ensamblaje: \"Profesor\""] = {
326406,
},
["Cuerpo de ensamblaje: \"Mondadientes\""] = {
326407,
},
["Cuerpo de ensamblaje: \"Mamá Tomalin\""] = {
326408,
},
["Tarta sorpresa cosida"] = {
326411,
326448,
},
["Alas kyrianas"] = {
326415,
},
["Vientos de sabiduría"] = {
326419,
369687,
},
["Ascuas persistentes"] = {
326430,
461145,
},
["Teletransporte a la sala de transporte"] = {
326435,
},
["Temblor de pecado"] = {
326438,
326440,
326441,
},
["Retirando con cuidado"] = {
326445,
},
["Potenciar vínculo"] = {
326446,
326462,
326647,
},
["Trozo animado"] = {
326447,
},
["Coger trozo"] = {
326449,
},
["Bestias leales"] = {
326450,
},
["Animar pecado"] = {
326451,
326452,
},
["Vestigios ardientes"] = {
326456,
},
["Lanzar corona"] = {
326457,
326458,
},
["Singularidad oscurecida"] = {
326461,
326465,
326472,
326473,
},
["Impacto cavador"] = {
326463,
326530,
},
["Pincho cavador"] = {
326464,
326575,
},
["Tormento: Calor de las Forjas de Almas"] = {
326469,
},
["Invocar objeto aprovechable"] = {
326481,
},
["Recoger objeto aprovechable"] = {
326485,
326487,
},
["Orbe extraño"] = {
326494,
326496,
326497,
329252,
},
["Objeto aprovechable"] = {
326495,
},
["Teletransporte a Oribos"] = {
326498,
326524,
329260,
329263,
329264,
329911,
339944,
347650,
347652,
347657,
347661,
359602,
},
["Llave aplicada"] = {
326499,
326500,
326501,
329245,
329247,
329253,
},
["Atadura incompleta"] = {
326503,
},
["Bufas dentadas"] = {
326504,
326939,
},
["Modelado de carne ingenioso"] = {
326507,
326866,
},
["Arsenal de Heirmir: colgante voraz"] = {
326509,
326946,
},
["Arsenal de Heirmir: apisonadoras sangrientas"] = {
326511,
327158,
327159,
},
["Espuelas forjadas con runas"] = {
326512,
327852,
},
["Bolsa de herrero óseo"] = {
326513,
},
["Ensueños de forjanato"] = {
326514,
327140,
327654,
327676,
327677,
328225,
347831,
348272,
348303,
348304,
},
["Pinchos"] = {
326516,
326520,
326705,
326710,
},
["Llamar a Chordy"] = {
326517,
326525,
},
["Facultad distintiva"] = {
326526,
},
["Volar al Templo del Coraje"] = {
326551,
},
["Tono reconfortante"] = {
326552,
326555,
},
["Invocar al cuidador de huevos Leh'go"] = {
326554,
},
["Fatalidad ardiente"] = {
326563,
326580,
},
["Reproducir escena: Ataque a Maldraxxus"] = {
326566,
326567,
},
["Armamento ligado al alma"] = {
326570,
},
["Teletransporte a la plataforma superior"] = {
326571,
326587,
},
["Arsenal de Heirmir: gema de tuétano"] = {
326572,
347690,
},
["Liberar sombra inmortal"] = {
326576,
326577,
},
["Embajador de Torghast"] = {
326579,
},
["Aluvión carmesí"] = {
326583,
326584,
326586,
341473,
341474,
341475,
},
["Tormenta gélida"] = {
326588,
326589,
372851,
372961,
383925,
383984,
384001,
384002,
384097,
385518,
385621,
395186,
397076,
397077,
401848,
1307308,
1311543,
1312761,
},
["Reparando señal"] = {
326594,
},
["Mirada del Carcelero:|CFFff2020 +1000 |R"] = {
326596,
},
["Activación de señal"] = {
326598,
326600,
326612,
},
["Prueba |CFF1eff00Estigia |R"] = {
326601,
},
["Dardos de caparazón"] = {
326602,
326606,
326610,
},
["Misil de ataques rápidos"] = {
326603,
326621,
326622,
},
["Convertir en piedra"] = {
326607,
326617,
1235270,
1235271,
1235762,
},
["Espada de guerra"] = {
326609,
},
["Robar recuerdos"] = {
326619,
326633,
},
["Golpe segador"] = {
326623,
1258438,
},
["Venas pétreas"] = {
326632,
326636,
},
["Tirar guja"] = {
326637,
326638,
327386,
},
["Acometida evisceradora"] = {
326641,
326642,
326644,
},
["Desactivación de agro > 60 m"] = {
326652,
326653,
},
["Ánima reclamada"] = {
326655,
},
["Arrullo de Indri"] = {
326656,
326662,
},
["Arrebato piadoso"] = {
326657,
},
["Piedad"] = {
326658,
443126,
1246802,
},
["Barrera espantosa"] = {
326661,
},
["Potenciación kyriana"] = {
326663,
},
["Salpicadura verde"] = {
326671,
},
["Grito de gran maestro"] = {
326682,
},
["Forzar evento genial del juego"] = {
326685,
},
["Pica Sagrada"] = {
326686,
},
["Carga del pecado"] = {
326693,
326699,
326700,
338569,
361607,
361608,
361609,
365318,
365320,
},
["Cortes y cuchilladas"] = {
326694,
},
["Potenciación de envidia"] = {
326706,
326708,
326709,
326714,
326715,
326719,
342472,
},
["Dolor purificador"] = {
326707,
326797,
326798,
327040,
337785,
},
["Portador de orbe"] = {
326711,
},
["Tromba envidiosa"] = {
326721,
326722,
326723,
326781,
},
["Teletransporte de sueño"] = {
326728,
},
["Esparciendo polen"] = {
326729,
},
["Manos sanadoras"] = {
326734,
},
["Favor de ritualista"] = {
326735,
},
["Favor de la multitud"] = {
326736,
326738,
326740,
},
["Favor de juraespadas"] = {
326737,
},
["Favor de ensamblaje"] = {
326739,
},
["Hojarruna de Kein"] = {
326741,
},
["Bolsa de sabandijas espeluznantes"] = {
326750,
326751,
326752,
326753,
326754,
326755,
326762,
},
["Baba espeluznante"] = {
326763,
},
["Rastreador de muerte de misión del mundo de JcJ"] = {
326767,
},
["Vigía de piedra"] = {
326771,
1235808,
1235809,
1237660,
1237670,
},
["Espíritus druidas en marcha"] = {
326772,
},
["Cancelar Espíritus druidas en marcha"] = {
326773,
},
["Fogata"] = {
326774,
327922,
},
["Calidez persistente"] = {
326786,
},
["Recarga radiante"] = {
326790,
},
["Disparar arco al objetivo"] = {
326800,
},
["Runa de desangramiento"] = {
326801,
326805,
326808,
333114,
},
["Eco del pecado"] = {
326807,
326810,
},
["Armamento kyriano"] = {
326813,
},
["Armamento maldraxxi"] = {
326814,
},
["Armamento de sílfide"] = {
326815,
},
["Armamento venthyr"] = {
326816,
},
["Tejefronda de sílfide intrincada"] = {
326818,
},
["Defensor kyriano venerable"] = {
326819,
},
["Huesoja maldraxxi historiada"] = {
326820,
},
["Reliquia venthyr antigua"] = {
326821,
},
["Presencia autoritaria"] = {
326825,
326826,
448843,
},
["Ataduras aterradoras"] = {
326827,
326831,
346537,
346538,
},
["Endurecimiento de caparazón"] = {
326830,
},
["Sucumbir a la duda"] = {
326834,
328441,
334039,
},
["Corte cruel"] = {
326835,
},
["Maldición de supresión"] = {
326836,
},
["Soltar llave"] = {
326839,
326841,
326842,
326843,
326844,
326845,
329250,
329251,
},
["Dispersar pecado"] = {
326846,
326847,
},
["Linaje incapacitador"] = {
326848,
},
["Pecado dispersado"] = {
326849,
},
["Precio de sangre"] = {
326851,
326857,
326858,
326988,
326994,
327373,
327436,
328527,
328842,
339188,
339196,
},
["Baluarte ruinoso"] = {
326853,
326863,
},
["Runa de resguardo contra hechizos"] = {
326855,
326864,
326867,
333115,
356337,
},
["Invocar: transporte del Salto del Pecado"] = {
326856,
},
["Mantener invocación: transporte del Salto del Pecado"] = {
326859,
},
["Orden caída"] = {
326860,
327001,
327004,
327005,
327006,
328284,
329434,
330905,
335684,
339482,
347826,
},
["Sin escapatoria: monta en el vehículo del maestro Forteski"] = {
326870,
},
["Perturbación orgánica repentina"] = {
326871,
},
["Tentáculo de baba"] = {
326872,
326873,
329667,
329673,
},
["Mordiscos en el tobillo"] = {
326874,
326875,
326878,
326879,
326922,
},
["Tobillos desgarrados"] = {
326876,
},
["Kirin pezuñaclara"] = {
326877,
},
["Montura kirin pezuñaclara"] = {
326880,
},
["Montura acechador vulpino"] = {
326882,
},
["Montura larión"] = {
326883,
},
["Acechador vulpino"] = {
326884,
},
["Larión"] = {
326885,
},
["Sprint esquivo"] = {
326886,
},
["Vuelo salvaje"] = {
326887,
},
["Haz morado de Corona de Hielo"] = {
326893,
},
["Influencia del Carcelero"] = {
326894,
328048,
347790,
},
["Absorber venthyr muerto"] = {
326895,
},
["Ilusión de niebla gloriosa"] = {
326898,
},
["Agarrotar brazo"] = {
326900,
},
["Brazo agarrotado"] = {
326901,
},
["Envolturas imbuidas de ánima"] = {
326903,
},
["Runa de histeria"] = {
326911,
326913,
326918,
333113,
},
["Selección de objetivos restrictiva"] = {
326912,
345720,
353530,
355426,
},
["Absorber guardias venthyr"] = {
326916,
},
["Chains [DNT]"] = {
326936,
},
["Golpe de tres hojas"] = {
326941,
326947,
326949,
326954,
326978,
326981,
327025,
327038,
327054,
327156,
327212,
},
["Sortilegio ígneo"] = {
326952,
},
["Invocar gladiador arrasador"] = {
326963,
},
["Atadura necrótica"] = {
326965,
},
["Runa de sed infinita"] = {
326977,
326984,
},
["Absolución de Keltesh"] = {
326990,
},
["Bucle espinoso"] = {
326991,
},
["Invocar moco miscible"] = {
326996,
},
["Llamar a Atrapamoscas"] = {
327002,
327003,
},
["Flecha de ayudante de Torghast"] = {
327017,
},
["Potenciación gemela"] = {
327022,
327139,
338411,
338525,
344991,
},
["Aluvión picoteador"] = {
327023,
327024,
},
["Bamboleo"] = {
327029,
},
["Motivación repentina"] = {
327030,
},
["Protección gemela"] = {
327037,
},
["Confluencia de ánima despojada"] = {
327048,
},
["Mecer larva de zancaseda"] = {
327049,
},
["Blindaje de la eternidad despojado"] = {
327050,
},
["Resonador arcóntico despojado"] = {
327051,
},
["Mecer gormito"] = {
327060,
},
["Cargando gema de tuétano"] = {
327066,
},
["Mejora de gema de tuétano"] = {
327069,
},
["Enfoque gemelo"] = {
327071,
327148,
327149,
},
["Gema mate"] = {
327073,
},
["Bocado baboso"] = {
327076,
327077,
327305,
327311,
327589,
327590,
327591,
327593,
327594,
327595,
339213,
339214,
339215,
339216,
345681,
345689,
346107,
},
["Runa del Apocalipsis"] = {
327082,
327087,
333116,
},
["El sueño de la sombra"] = {
327083,
},
["Adiós al sueño"] = {
327084,
},
["Restaurar ensamblaje"] = {
327090,
329065,
329066,
},
["Apoyo abominable"] = {
327091,
},
["Bwonsamdi"] = {
327103,
327117,
327742,
327743,
327744,
327745,
327747,
327756,
327862,
329919,
329938,
331583,
334097,
334101,
334552,
334628,
334635,
334744,
},
["Pisotón de silfelino"] = {
327104,
327195,
327257,
327264,
327276,
329481,
329578,
329604,
331840,
337436,
345727,
347480,
440169,
440196,
},
["Repeler a Kaal parte 1"] = {
327106,
},
["Repeler a Kaal parte 2"] = {
327109,
},
["Repeler a Kaal parte 0"] = {
327111,
},
["Templado por el fuego"] = {
327112,
},
["En el sueño"] = {
327113,
},
["Manifestación embotellada"] = {
327114,
327120,
328087,
},
["[DEBUG] Añadir acumulación de pecado"] = {
327124,
},
["[DEBUG] Eliminar acumulación de pecado"] = {
327126,
},
["Reparar carne"] = {
327127,
327130,
327134,
327884,
},
["Sabriel Rajahuesos"] = {
327136,
},
["Llamada pétrea"] = {
327145,
},
["Capa base de fauces"] = {
327150,
},
["Apisonadoras sangrientas satisfechas"] = {
327160,
},
["Atrapando sueños"] = {
327166,
},
["Primer enemigo asesinado"] = {
327167,
},
["Volar hasta el jefe 1"] = {
327176,
345725,
},
["Reparación de espejo"] = {
327180,
},
["Volar hasta el inicio"] = {
327181,
},
["Amenaza de espora putrefacta"] = {
327182,
327254,
},
["Volar hasta el jefe 3"] = {
327183,
327184,
},
["Monstruoso"] = {
327187,
},
["Tótem"] = {
327191,
},
["Llamar a Atticus"] = {
327203,
327204,
},
["Ambiente: caótico"] = {
327214,
},
["Ambiente: limpio"] = {
327215,
},
["Ambiente: seguro"] = {
327216,
},
["Ambiente: peligroso"] = {
327217,
},
["Ambiente: humilde"] = {
327218,
},
["Ambiente: decadente"] = {
327219,
},
["Ambiente: emocionante"] = {
327220,
},
["Ambiente: relajante"] = {
327221,
},
["Ambiente: informal"] = {
327222,
},
["Ambiente: formal"] = {
327223,
},
["Orden: Despedazar"] = {
327227,
},
["Eructar peste"] = {
327233,
327234,
327235,
327236,
327237,
327238,
327239,
327272,
},
["Machacar columna"] = {
327240,
},
["Enlace"] = {
327245,
},
["Carga de ánima"] = {
327246,
327247,
327248,
327249,
327251,
327252,
327253,
339806,
347658,
350636,
350913,
},
["Volar hasta el jefe 4"] = {
327250,
327265,
327266,
327268,
327269,
327281,
327283,
},
["Marca de la penitencia"] = {
327255,
},
["Soltar ánima"] = {
327256,
},
["Lanzar gormito"] = {
327259,
327291,
339634,
346010,
},
["Gormito de impacto"] = {
327260,
339635,
},
["Explosión de ánima cargada"] = {
327262,
},
["Trampa de ánima"] = {
327271,
327287,
327295,
327322,
327621,
327622,
},
["Redirección elemental"] = {
327273,
327277,
327282,
},
["Haz de cultor verde"] = {
327279,
},
["Frente frío"] = {
327284,
327327,
327330,
382110,
382113,
382114,
413275,
413292,
436573,
436574,
436575,
436577,
451989,
1316445,
1316446,
1316447,
},
["Salto a la derecha"] = {
327285,
327286,
327288,
327290,
327292,
327293,
},
["1500 estigias"] = {
327289,
},
["Confirmación de asistencia: Cabeza Pétrea"] = {
327299,
},
["Confirmación de asistencia: VIP 17"] = {
327303,
},
["Confirmación de asistencia: VIP 18"] = {
327308,
},
["Confirmación de asistencia: VIP 19"] = {
327313,
},
["Confirmación de asistencia: VIP 20"] = {
327318,
},
["Calado de ánima"] = {
327329,
},
["Arma imbuida"] = {
327331,
},
["Puedes recoger al gormito"] = {
327335,
},
["Invocar gormito de retorno"] = {
327337,
339636,
346011,
},
["Limpio"] = {
327340,
327447,
336512,
1301963,
},
["Seguro"] = {
327341,
327448,
336268,
},
["Peligroso"] = {
327342,
327449,
},
["Humilde"] = {
327343,
327450,
333163,
},
["Decadente"] = {
327344,
327451,
},
["Emocionante"] = {
327346,
327452,
333322,
},
["Relajante"] = {
327347,
327453,
336502,
},
["Informal"] = {
327348,
327454,
},
["Formal"] = {
327349,
327455,
335870,
},
["Distorsión momentánea"] = {
327351,
327355,
386539,
386540,
390627,
},
["Lirón Aicila"] = {
327352,
423852,
},
["Agarre primigenio"] = {
327353,
327359,
327418,
327555,
335033,
344378,
344380,
344397,
344399,
344416,
},
["Invocar can cadáver"] = {
327360,
333524,
},
["Antorcha de la humildad"] = {
327363,
},
["Orden disciplinaria"] = {
327365,
327371,
},
["Seta roja comestible"] = {
327367,
},
["Emanación ternaria"] = {
327372,
},
["Perseguir al sol"] = {
327376,
},
["Estrella oscura"] = {
327377,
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
["Figura etérea"] = {
327379,
},
["Crecimiento personal"] = {
327380,
},
["Maestro de las formas"] = {
327381,
},
["Estampida continua"] = {
327382,
},
["Afinidad controlada"] = {
327383,
},
["Vientos de peste"] = {
327391,
327392,
327394,
327395,
327398,
327431,
327543,
329964,
329966,
},
["Agonía compartida"] = {
327399,
327400,
327401,
327402,
328763,
1259825,
1272038,
1273338,
},
["Garramatanza colosal"] = {
327405,
},
["Infusión de mojo"] = {
327406,
335032,
},
["Araña de guerra sañosa"] = {
327407,
327408,
},
["Caminante de distorsión"] = {
327412,
},
["Puño rebelde"] = {
327413,
},
["Purificar duda"] = {
327417,
},
["Te avisé..."] = {
327421,
},
["Gracia melancólica"] = {
327425,
},
["Dominio destrozado"] = {
327426,
327427,
},
["Viajar a Ardenweald"] = {
327428,
},
["Toque de Las Fauces"] = {
327430,
327433,
},
["Las hojas caen"] = {
327435,
328768,
},
["Salpicadura de baba"] = {
327459,
342386,
},
["Ánima turbulenta"] = {
327462,
327464,
},
["Estado de peste"] = {
327466,
},
["Chorro de ánima"] = {
327476,
},
["Colección de runas"] = {
327486,
},
["Canalización de peste"] = {
327487,
},
["Potencial aumentado"] = {
327489,
327495,
},
["Fragmentos glaciales"] = {
327492,
327498,
},
["Embestida evasiva"] = {
327497,
327503,
327610,
},
["Hacia la noche"] = {
327507,
327530,
327533,
},
["Grilletes emplumados"] = {
327513,
},
["Tras el rastro"] = {
327514,
},
["Aguijón de pantano"] = {
327515,
},
["Portal a Bastión"] = {
327523,
462556,
},
["Inmunidad al daño"] = {
327526,
1297619,
},
["Burbuja de jaula de los Especuladores"] = {
327529,
},
["Invocar polilla"] = {
327534,
},
["Rezo glorioso"] = {
327536,
327562,
327563,
},
["Leña etérea"] = {
327541,
},
["Peligrosamente suspicaz"] = {
327542,
},
["Llamar a Marz"] = {
327556,
327557,
},
["Bayalunar en marcha"] = {
327558,
},
["Cancelar Bayalunar en marcha"] = {
327559,
},
["Bayalunar seguida"] = {
327560,
},
["Haz de mano izquierda"] = {
327572,
},
["Haz de jaula de los Especuladores"] = {
327573,
},
["Haz de mano derecha"] = {
327579,
},
["Llamar a Tumorrosa"] = {
327580,
331279,
351967,
},
["Invocar: dolor"] = {
327588,
},
["Eliminar lirio de la noche"] = {
327592,
},
["Experimentación"] = {
327596,
},
["Modificar escala +25%"] = {
327601,
},
["Vals de sangre"] = {
327615,
327616,
327619,
327721,
327722,
327723,
327724,
327725,
327726,
327727,
327728,
342848,
342852,
342853,
345431,
345432,
345436,
345439,
345442,
345443,
345444,
346800,
346824,
346833,
346836,
},
["Silbando"] = {
327618,
},
["Aplastaalmas"] = {
327646,
},
["Conflicto interno"] = {
327647,
327648,
},
["Alma aplastada"] = {
327649,
},
["Lanzar barril de peste"] = {
327650,
327739,
},
["Bienvenidos a Ardenweald"] = {
327652,
},
["Arma infundida"] = {
327653,
},
["Infundir arma"] = {
327655,
327660,
327662,
},
["Sílfides guardianas"] = {
327661,
337439,
},
["Andanada oscura"] = {
327675,
327683,
327692,
327693,
328033,
},
["Hada guardiana"] = {
327694,
},
["Invocar spriggan"] = {
327696,
328425,
},
["Hada colérica"] = {
327703,
342132,
},
["Hada benévola"] = {
327710,
},
["Demasiado diezmo"] = {
327713,
},
["Montar en carruaje de Refugioscuro - Limpieza"] = {
327720,
},
["Icono"] = {
327735,
327736,
327737,
327738,
},
["Mezcla experimental"] = {
327740,
327741,
},
["Trampa de rompealmas"] = {
327753,
327754,
327755,
336575,
336579,
},
["Armamento de rompeesperanzas"] = {
327758,
327759,
},
["Pozo de negación"] = {
327761,
327762,
327765,
348040,
356922,
361254,
},
["Decreto: Favor de la baronesa Vashj"] = {
327766,
},
["Decreto: Estima de la baronesa Vashj"] = {
327767,
},
["Canción del fin"] = {
327768,
},
["Decreto: Bendición de la baronesa Vashj"] = {
327769,
},
["Rasgadura"] = {
327770,
391356,
468622,
},
["Campanas disonantes"] = {
327775,
327794,
327801,
327802,
327805,
},
["Esfera de vínculo"] = {
327778,
},
["Cazador de la noche"] = {
327779,
327796,
327804,
327810,
327813,
327815,
327849,
332213,
334873,
361742,
361743,
361744,
361745,
361746,
361783,
361785,
366161,
366162,
366163,
366164,
366174,
378766,
},
["Himno de destrucción"] = {
327780,
},
["Determinación inquebrantable"] = {
327782,
327783,
327785,
329570,
1273148,
},
["Protección inquebrantable"] = {
327787,
327788,
327828,
334842,
},
["Réquiem de ruina"] = {
327793,
},
["Animaciones de urna"] = {
327798,
},
["Urna potenciada"] = {
327803,
},
["Invocar a Cork"] = {
327807,
327964,
},
["Enlace enigmático"] = {
327809,
327816,
327817,
367321,
},
["Brote de antárbol"] = {
327824,
},
["Descomposición de pimienta mortal"] = {
327825,
327829,
},
["Rama rejuvenecedora"] = {
327831,
343656,
343657,
},
["Toque de la noche"] = {
327842,
361784,
},
["Favor de la baronesa Vashj"] = {
327847,
},
["Desechar chatarra"] = {
327848,
469258,
},
["Estima de la baronesa Vashj"] = {
327850,
},
["Bendición de la baronesa Vashj"] = {
327856,
},
["Cartera de saronita"] = {
327857,
330001,
},
["Tallando círculo ritual"] = {
327859,
},
["Buscar entre los escombros"] = {
327867,
},
["Cork Sisexplota"] = {
327873,
343534,
},
["Picoañublo"] = {
327878,
327882,
328029,
369254,
},
["Tormento emergente"] = {
327885,
1236962,
1236964,
1236965,
1236973,
},
["Cristal de fantasmagorías"] = {
327887,
328133,
328171,
},
["Fervor de Bwonsamdi"] = {
327893,
331547,
},
["Machaque de saronita"] = {
327897,
},
["Registro completado"] = {
327898,
},
["Espíritus fugaces"] = {
327899,
340756,
340758,
},
["Pose dramática"] = {
327900,
},
["Invocar espíritu fugaz"] = {
327901,
},
["Vandalizar"] = {
327907,
327909,
352300,
352301,
400218,
414764,
414766,
},
["Semilla de Ardenweald"] = {
327910,
342202,
347694,
347758,
347759,
},
["Anillo de terror sombrío"] = {
327920,
332039,
332074,
338978,
},
["Collar de terror sombrío"] = {
327921,
332040,
332075,
338977,
},
["Enredar a Mephiles"] = {
327923,
},
["Semilla de Bastión"] = {
327924,
},
["Necrófago de ceniza"] = {
327936,
},
["Drenar coloso"] = {
327950,
327951,
},
["Guadaña"] = {
327953,
343616,
343617,
343619,
343620,
343621,
},
["Vial de ánima condensada"] = {
327955,
327956,
327957,
327958,
327961,
},
["Bendición purificada de gracia"] = {
327974,
},
["Bendición purificada de poder"] = {
327975,
},
["Bendición purificada de entereza"] = {
327976,
},
["Piel de corteza mejorada"] = {
327993,
},
["Elevador resonante"] = {
327994,
},
["Recuerdos incoherentes"] = {
327996,
},
["Modificación de velocidad -20%"] = {
327998,
},
["Modificación de velocidad 50%"] = {
327999,
},
["Lanzar esporas"] = {
328002,
342897,
},
["Transportar basura"] = {
328006,
},
["Hongo de vínculo"] = {
328012,
329917,
340635,
340636,
340637,
340639,
},
["Hongo estancado"] = {
328013,
329918,
},
["Eclosión de pantano"] = {
328017,
},
["Carga de piojo de sangre"] = {
328018,
},
["Perforación de peste"] = {
328019,
329001,
329240,
},
["Base de perforapeste"] = {
328020,
},
["Fuego lunar mejorado"] = {
328023,
},
["Crecimiento salvaje mejorado"] = {
328025,
},
["Llevar barrica, baba azul, verter"] = {
328026,
},
["Llevar barrica, baba azul, de rodillas"] = {
328027,
},
["Bajapestado devorado"] = {
328028,
},
["Arrojar ánima"] = {
328034,
},
["Bombardeo de saronita"] = {
328038,
328039,
328040,
328043,
},
["Machacar alma"] = {
328046,
},
["Vainas en el carro"] = {
328049,
},
["Terreno abrasador"] = {
328054,
328055,
328056,
},
["Canalizar arma"] = {
328058,
328415,
},
["Furia emplumada"] = {
328062,
},
["Trincar armadura"] = {
328069,
},
["Mordisco engullidor"] = {
328072,
328084,
},
["Cancelar mantener vehículo"] = {
328073,
},
["Caída de los (in)dignos"] = {
328079,
328086,
328089,
328090,
328091,
328103,
329864,
329866,
346432,
346436,
},
["Disparo aniquilador"] = {
328080,
},
["Deflagración de muerte de alma"] = {
328092,
328822,
},
["Descarga de pestilencia"] = {
328094,
},
["Caída de los indignos"] = {
328096,
328098,
334015,
},
["Choofa"] = {
328097,
332649,
334756,
},
["Forjamartillo olvidado"] = {
328099,
328126,
328128,
328130,
328131,
345608,
},
["Hojarruna terminada"] = {
328115,
},
["Lanzamiento inverso de montar en asiento 8"] = {
328121,
},
["Bendición de verano"] = {
328123,
328620,
337438,
388007,
388009,
448227,
},
["Piedra inmortal"] = {
328124,
},
["Transformación volátil"] = {
328125,
},
["Pasto de las llamas"] = {
328127,
328606,
329554,
329621,
329622,
329625,
329626,
329627,
329633,
330846,
330874,
330910,
333483,
335934,
336862,
342357,
350570,
350631,
350644,
391429,
391430,
},
["Devolver cristal de fantasmagorías"] = {
328134,
},
["Influencia impresionante"] = {
328136,
},
["Visión invidente"] = {
328141,
328230,
},
["Lanzamiento inverso de montar en asiento 1"] = {
328162,
330655,
},
["Mantener las distancias"] = {
328165,
328168,
328182,
},
["Tormenta de hongos"] = {
328176,
328177,
330422,
330423,
340480,
340481,
340492,
340633,
340634,
461446,
461447,
},
["Frío gélido"] = {
328179,
328181,
},
["Infección atenazante"] = {
328180,
},
["Estado de contorno"] = {
328183,
328184,
328185,
328186,
328187,
328188,
328189,
},
["Sargento Krashj"] = {
328191,
},
["Cuerno de murciélago aterrador hueco"] = {
328192,
},
["Cancelar Choofa"] = {
328199,
},
["Presencia amenazante"] = {
328203,
328205,
441181,
441201,
},
["Martillo del vencedor"] = {
328204,
335939,
375884,
},
["Hielo acerado"] = {
328211,
328212,
},
["Corneta de Ébano"] = {
328215,
328216,
328218,
328221,
328224,
},
["Espíritus salvajes"] = {
328231,
328757,
328837,
337434,
},
["Herramientas de dragador"] = {
328241,
},
["Rubí devastador"] = {
328254,
335540,
},
["Romper con el pasado"] = {
328257,
},
["Siempre adelante"] = {
328258,
328925,
328926,
},
["Mantra de enfoque"] = {
328261,
328738,
},
["Vestimentas purificadas"] = {
328263,
},
["Vínculo de amistad"] = {
328265,
458791,
},
["Meditación de combate"] = {
328266,
328908,
328913,
328917,
345861,
},
["Marca salvaje"] = {
328275,
},
["Bendición de las estaciones"] = {
328278,
329720,
329722,
388014,
388015,
388017,
395355,
440338,
},
["Bendición de invierno"] = {
328281,
328506,
388011,
388012,
432602,
},
["Bendición de primavera"] = {
328282,
388013,
},
["Evasión ágil"] = {
328286,
},
["Bendecir arma"] = {
328288,
328292,
328293,
},
["Arma bendita"] = {
328289,
328290,
},
["Abominación kyriana"] = {
328294,
},
["Aliviar superior"] = {
328295,
},
["Restauración sagrada"] = {
328301,
},
["Herir"] = {
328302,
},
["Sepsis"] = {
328305,
328306,
337440,
347037,
385408,
394026,
440332,
1269128,
},
["Invocar agujero de gusano A"] = {
328308,
},
["Invocar gormito"] = {
328311,
},
["Invocar agujero de gusano B"] = {
328312,
},
["Teletransporte de agujero de gusano A a B"] = {
328313,
},
["Teletransporte de agujero de gusano B a A"] = {
328315,
},
["Golpe furioso"] = {
328318,
456278,
},
["Núcleo de goliat sobrecargado"] = {
328321,
},
["Descarga infame"] = {
328322,
},
["Torrente de alma"] = {
328323,
328377,
328378,
},
["Recombobulación"] = {
328324,
362730,
362732,
},
["Jabalina sangrienta"] = {
328325,
328351,
328392,
328393,
328396,
},
["Araña pegajosa"] = {
328326,
},
["Ánima vigorizante"] = {
328328,
},
["Fregar muro (con cepillo y burbujas)"] = {
328329,
},
["Confesión forzosa"] = {
328330,
328331,
},
["Secretos oscuros"] = {
328332,
328336,
},
["Teletransporte de sombra a la arena"] = {
328333,
},
["Entrada abrasadora"] = {
328337,
345775,
},
["Invocar colmillo de veneno"] = {
328338,
328651,
},
["Colmillo de veneno"] = {
328339,
402124,
1282281,
1282283,
1282287,
1291718,
1306635,
1306906,
},
["Colmillos de veneno"] = {
328342,
328343,
},
["Círculo ritual"] = {
328346,
344211,
346453,
401445,
428052,
1259801,
},
["Coro de sádico"] = {
328348,
},
["Invocar: Triturador"] = {
328349,
},
["Mantener guardián: Triturador"] = {
328350,
},
["Invocación completada"] = {
328355,
},
["Hora de partir"] = {
328357,
348445,
1218046,
},
["Invocar horror"] = {
328368,
},
["Perforador venenoso"] = {
328380,
328394,
328395,
334900,
},
["Caparazón solidificado"] = {
328383,
},
["Se intensifica la invocación"] = {
328389,
},
["Ánima descargada"] = {
328398,
328399,
328404,
328406,
},
["Sigilitas"] = {
328400,
328401,
328402,
},
["Sigilita"] = {
328403,
},
["Telarañas envolventes"] = {
328409,
328475,
},
["Carga pesarosa"] = {
328413,
},
["Cobertura de teletransporte de agujero de gusano de A a B"] = {
328422,
},
["Cobertura de teletransporte de agujero de gusano de B a A"] = {
328423,
},
["Ánima tocada por el pecado"] = {
328424,
328494,
},
["Forjado de hojarruna"] = {
328427,
},
["Explosión de Bayalunar"] = {
328430,
},
["Invocar: tejemiedos"] = {
328433,
},
["Aura de intimidación"] = {
328435,
},
["Aturdimiento/muerte permanente"] = {
328436,
},
["Rasgadura dimensional"] = {
328437,
328448,
328468,
328545,
342310,
362612,
362613,
362614,
362615,
362721,
364670,
},
["Ahogado/colgado permanente"] = {
328443,
},
["Crescendo creciente"] = {
328450,
328451,
},
["Diminuendo"] = {
328452,
328458,
334811,
336420,
351733,
},
["Opresión"] = {
328453,
328454,
362617,
},
["Levantar cadenas"] = {
328456,
},
["Ahogado/empalado permanente"] = {
328457,
334963,
334965,
343650,
343651,
},
["Empalado/aturdido permanente"] = {
328464,
},
["Picado empíreo"] = {
328474,
328488,
},
["[DNT] Teleport LFG Dungeon: Path of Ascension"] = {
328476,
333914,
},
["Ojos en el objetivo"] = {
328477,
328479,
},
["Danza macabra"] = {
328480,
328485,
328495,
328497,
328500,
330959,
331006,
344181,
347215,
347217,
382528,
393969,
1217068,
1221039,
1221040,
1318836,
1318837,
1318838,
1318840,
1318841,
1318844,
1318960,
1320875,
1320876,
1320877,
1327885,
1327886,
1327887,
1327896,
1327914,
1327928,
1327977,
1328561,
1328562,
1328563,
1328564,
1328566,
1328571,
1328941,
1328942,
1328943,
},
["Vapores vigorizantes"] = {
328490,
},
["Pomander de hada"] = {
328491,
328499,
},
["Palabra sagrada superior: santuario"] = {
328492,
328493,
},
["Recuerdos robados"] = {
328504,
},
["Festín de ánima"] = {
328505,
},
["Bendición del Hablaoscuro"] = {
328507,
},
["Pinturas de guerra vorkai"] = {
328508,
},
["Duermerred"] = {
328511,
328513,
},
["Susurrador de gorms"] = {
328515,
},
["Invocar guardacoraza"] = {
328516,
},
["Gracia de la Arconte"] = {
328521,
331963,
331965,
332422,
332463,
332645,
347460,
},
["Charla resplandeciente"] = {
328522,
},
["Ofrecer piedra del pecado"] = {
328524,
},
["Ascensión divina"] = {
328530,
329541,
329543,
387560,
},
["Proyectil aterrador"] = {
328543,
328558,
341864,
},
["Colisión con estatua"] = {
328551,
1237645,
},
["Invocar a la cruzada Renn"] = {
328552,
328554,
},
["Fuerzas de Mueh'zala"] = {
328560,
328594,
333057,
},
["Teletransporte a: Fortaleza del Maestro"] = {
328562,
},
["Teletransporte a: Exterior de Salto del Pecado"] = {
328563,
},
["PRUEBA"] = {
328566,
329994,
1221437,
},
["Oleada llameante"] = {
328573,
328574,
329509,
329515,
329518,
345215,
394775,
394785,
},
["Restos humeantes"] = {
328578,
328579,
328600,
328658,
},
["Limpieza de activadores/beneficios de área"] = {
328581,
},
["Gloria kyriana"] = {
328582,
328587,
328588,
},
["Canalización de brownie"] = {
328589,
},
["Hacia abajo"] = {
328592,
333836,
343933,
},
["Paso"] = {
328595,
333837,
341581,
343931,
},
["Meneo"] = {
328596,
333838,
343934,
},
["Restaurar poder"] = {
328602,
},
["Parasitación del Cenagal del Fin"] = {
328603,
},
["Aprender Invocar al administrador"] = {
328604,
},
["Conflicto imparable"] = {
328605,
},
["Bendición de otoño"] = {
328622,
388010,
},
["Verter poción"] = {
328640,
328641,
},
["Invocar a Adrestes"] = {
328647,
},
["Fijación ardiente"] = {
328654,
328655,
},
["Plumaje humeante"] = {
328659,
329470,
341254,
},
["Baba chorreante"] = {
328660,
328661,
472679,
},
["Rodar mejorado"] = {
328669,
},
["Provocación apresurada"] = {
328670,
},
["Empezar a escalar"] = {
328700,
},
["Transportar bomba de Maldraxxus 9.0"] = {
328701,
},
["Escalera de enredadera"] = {
328703,
328710,
},
["Escriba"] = {
328706,
328707,
328709,
1318577,
1331606,
},
["Traslación devastadora"] = {
328711,
328714,
328715,
328727,
328750,
},
["Reproducir escena: Audiencia con la reina"] = {
328713,
328716,
},
["Cúpula de sombra ancestral"] = {
328718,
},
["Danza mortal"] = {
328725,
356608,
},
["Loto oscuro"] = {
328726,
328728,
328729,
328740,
},
["Medallón de camino"] = {
328730,
},
["Ascuas de fénix"] = {
328731,
},
["Ritual aéreo"] = {
328734,
},
["Fragmento de radiancia"] = {
328735,
328737,
328753,
328754,
},
["Invocar un fénix"] = {
328739,
},
["Colección de la Luna Negra: Indomable"] = {
328741,
},
["Sorber lentamente"] = {
328743,
},
["Reproducir escena: nexo de almas con Nadjia"] = {
328744,
},
["Rostro repugnante"] = {
328756,
},
["Nivel de energía de bellota de ánima"] = {
328765,
},
["Absorción de ánima"] = {
328766,
328793,
},
["Instintos de supervivencia mejorados"] = {
328767,
},
["Emboscada devoradora"] = {
328773,
},
["Amplificar maldición"] = {
328774,
},
["Sostener cuerda"] = {
328775,
},
["Canción de tejerred"] = {
328777,
328778,
328779,
328780,
328781,
328782,
},
["Llevar alma"] = {
328787,
330043,
},
["Lanzar alma"] = {
328788,
},
["Fuerza de movimiento rompemundos"] = {
328798,
},
["Fuerza de movimiento de Filo de aniquilación"] = {
328801,
},
["Danza del segador"] = {
328831,
328833,
},
["Presencia imponente"] = {
328839,
330545,
330546,
355228,
355231,
1305007,
1305008,
},
["Furia de muerte"] = {
328846,
1258903,
},
["Atado con hierro"] = {
328852,
},
["Mordisco desangrador"] = {
328857,
328887,
328912,
328914,
328915,
},
["Despertar a Zayhad"] = {
328862,
328881,
331633,
},
["Cancelar Bayalunar"] = {
328863,
},
["Abandonar el pasado"] = {
328868,
328900,
},
["Salva de descarga oscura"] = {
328869,
329401,
339911,
341390,
342160,
},
["Pecados insidiosos"] = {
328873,
328875,
328879,
328884,
},
["Escarmiento superior"] = {
328885,
328889,
328890,
328894,
332871,
},
["Teletransporte a: Sin Fauces"] = {
328886,
},
["Una perspectiva dorada"] = {
328891,
},
["Remornia"] = {
328895,
330871,
378018,
},
["Ambición floreciente"] = {
328902,
},
["Destruir maldracita"] = {
328905,
},
["Reflejo envidioso"] = {
328906,
328981,
},
["[DEPURAR] Teletransporte al piso de abajo"] = {
328907,
},
["Espada animada"] = {
328916,
},
["Velo de sangre"] = {
328921,
340036,
343995,
},
["Transfusión de sílfide"] = {
328923,
328928,
328930,
328933,
337441,
},
["Desechar"] = {
328931,
1218638,
1280594,
1280599,
1280623,
1280653,
1280654,
},
["A por su objetivo"] = {
328932,
329099,
},
["Invocar magia oscura"] = {
328938,
},
["Invocar flor de spriggan 02"] = {
328939,
},
["Colisión de ánima"] = {
328946,
328947,
},
["Zona de descomposición"] = {
328948,
328958,
},
["Empacho de sangre"] = {
328961,
420079,
},
["Devolver mazo rompemundos"] = {
328972,
329775,
},
["Velocidad animada"] = {
328978,
},
["Ferviente"] = {
328983,
328987,
425517,
},
["Ritual de agonía"] = {
328985,
},
["Detonación violenta"] = {
328986,
},
["Invocar can de terror"] = {
328988,
},
["Cancelar Reunir sombras"] = {
328999,
},
["Sónar resonante"] = {
329002,
329005,
329362,
343022,
},
["General Alver"] = {
329003,
333642,
},
["Señal para atacar"] = {
329006,
},
["Maestro"] = {
329009,
},
["Ordenar la retirada"] = {
329011,
},
["Pecados orgullosos"] = {
329012,
},
["Anhelo de vida orgullosa"] = {
329014,
},
["Anhelo de maná orgulloso"] = {
329015,
},
["Telarañas superpegajosas"] = {
329023,
},
["Seguimiento de misiones de Albóndiga"] = {
329025,
335483,
},
["Resistencia Sagrada limitada"] = {
329028,
},
["Alzar cáliz - Dragadores"] = {
329034,
},
["Letargo Esmeralda"] = {
329042,
},
["Pluma lujosa"] = {
329049,
},
["Pata de conejo sombría"] = {
329058,
},
["Esporas reductoras"] = {
329059,
},
["Esporas de aguante"] = {
329060,
},
["Esporas fortalecedoras"] = {
329062,
},
["Invocar: Bayalunar"] = {
329067,
},
["Destripamiento de hidra"] = {
329074,
329075,
},
["Confuso"] = {
329086,
},
["Brebaje de confusión"] = {
329087,
},
["Semilla de extinción"] = {
329090,
},
["Invocar: sylvar asustado"] = {
329091,
},
["Mantener: sylvar asustado"] = {
329092,
},
["Cancelar sylvar asustado"] = {
329093,
},
["Cancelar todo al abandonar"] = {
329094,
329403,
},
["Orbe de recogida de conservador especulador"] = {
329095,
},
["Teletransporte reflejado"] = {
329097,
329203,
329306,
329346,
329456,
332561,
336062,
338073,
338074,
},
["Especulador ha recogido orbe de registro de vehículo de jugador"] = {
329101,
},
["Cuerno de batalla"] = {
329102,
},
["Acometida telequinética"] = {
329109,
329113,
329168,
329170,
329171,
329172,
329258,
1237642,
},
["Placeholder de jefe de tesoro"] = {
329119,
},
["Teletransporte a: Distrito del Cáliz"] = {
329125,
},
["Huido"] = {
329126,
},
["Picadura parasitante"] = {
329127,
},
["Portal a Ardenweald"] = {
329128,
462480,
},
["Portal a Revendreth"] = {
329130,
1251565,
},
["Expulsión de ánima"] = {
329131,
335721,
339768,
344489,
},
["Portal a Oribos"] = {
329132,
329135,
332557,
359412,
361238,
},
["Soltar semilla de extinción"] = {
329134,
},
["Orbe de freno recogido"] = {
329137,
},
["Llave de cosecha"] = {
329140,
},
["Mantener: Persiguiendo spriggans"] = {
329141,
329148,
329150,
329152,
},
["Invocar: Persiguiendo spriggans"] = {
329143,
329149,
329153,
329154,
},
["Cancelar Persiguiendo spriggans"] = {
329144,
},
["Tachuelas de alma forjada"] = {
329146,
},
["Animar guardián"] = {
329151,
},
["Mantener cobertura: Persiguiendo spriggans"] = {
329155,
},
["Cobertura de teletransporte"] = {
329157,
},
["Lluvia de esencia"] = {
329162,
329164,
329166,
},
["Acelerador hidrodinámico"] = {
329169,
},
["Te lo advertí..."] = {
329174,
},
["¡Sufre las consecuencias!"] = {
329175,
},
["Sufrir las consecuencias"] = {
329176,
},
["Llevar fragmento"] = {
329185,
329254,
329255,
329257,
361730,
361813,
361822,
361825,
},
["Resonancia torva"] = {
329204,
329205,
329206,
329221,
329231,
},
["Entereza desatada"] = {
329207,
},
["Atraer gormito"] = {
329209,
},
["Hoja diezmante voraz"] = {
329213,
329214,
},
["Embestida de baba"] = {
329215,
329216,
329217,
330026,
},
["Dar órdenes a Vorpalia"] = {
329235,
},
["Dando órdenes a Vorpalia"] = {
329236,
},
["Máscara de terror puro"] = {
329237,
},
["Fantasma volátil"] = {
329241,
329242,
329281,
},
["Raíz de extinción"] = {
329243,
329769,
329770,
329773,
329832,
329982,
},
["Bayalunar se marca a sí misma"] = {
329259,
},
["Portal entre plantas"] = {
329265,
347653,
347656,
},
["Espejo deforme"] = {
329268,
335253,
},
["Detonación fantasmagórica"] = {
329274,
},
["Cántaro aullante"] = {
329275,
329277,
329278,
347335,
},
["Remate alfa de Revendreth"] = {
329282,
},
["Trompetilla umbría"] = {
329283,
},
["Música de Bastión"] = {
329289,
344873,
344893,
344894,
344895,
344896,
344897,
344912,
},
["Arpa kyriana"] = {
329290,
},
["Instrumentos kyrianos: gong benévolo"] = {
329291,
},
["Hojas vorpales"] = {
329292,
329297,
329311,
},
["Herida vorpal"] = {
329293,
},
["Prueba - Solo pacífico"] = {
329294,
},
["Miasma glotón"] = {
329295,
329298,
329314,
330287,
330537,
330578,
330590,
332137,
332142,
332900,
339889,
1221190,
1221191,
},
["Cólera aterradora"] = {
329296,
},
["Bucle de Pandemonio"] = {
329300,
},
["Salva de ánima"] = {
329301,
329304,
},
["Cubierta de hoja vorpal"] = {
329303,
},
["Haz necrótico"] = {
329308,
1318847,
},
["Hoja vorpal"] = {
329315,
},
["Fingir muerte (sentado)"] = {
329320,
},
["Ánima destrozada"] = {
329323,
},
["Fundamentos para enmugrecer dragadores"] = {
329329,
},
["Calavera balbuceante"] = {
329335,
},
["Furia del Carcelero"] = {
329338,
329339,
},
["Sello de reyes atormentados"] = {
329345,
335266,
347829,
382949,
382950,
},
["Arpa armoniosa"] = {
329348,
329354,
329472,
},
["Falange indomable"] = {
329352,
},
["Trampa de acechador"] = {
329392,
329393,
329394,
},
["Secretos más oscuros"] = {
329396,
},
["Vincular esencia"] = {
329397,
350482,
350483,
350486,
},
["Pandemonio"] = {
329398,
387509,
},
["Liberación umbría"] = {
329402,
},
["Lluvia negra"] = {
329404,
329407,
329409,
329410,
339905,
339906,
339907,
339908,
341353,
341460,
341478,
341479,
},
["Mantener: sylvar disgustado"] = {
329405,
},
["Invocar: sylvar disgustado"] = {
329406,
},
["Cancelar sylvar disgustado"] = {
329408,
},
["Cosechador de muerte"] = {
329416,
329417,
359117,
},
["El arte perdido de los espejos"] = {
329427,
},
["Balanza de trauma"] = {
329428,
329429,
329457,
},
["Colección de la Luna Negra: Voracidad"] = {
329446,
},
["Letargo voraz"] = {
329449,
},
["Puño de Ogundimu"] = {
329452,
329454,
},
["Apertura de falla"] = {
329461,
329462,
329463,
329464,
345031,
348402,
},
["Juego de té de Theotar"] = {
329473,
},
["Sujetando la bandeja de té de Theotar"] = {
329474,
},
["Llevando platos"] = {
329477,
},
["Piedras cantarinas de batalla"] = {
329482,
},
["Piedras cantarinas de coraje"] = {
329483,
},
["Piedras cantarinas de intimidación"] = {
329484,
},
["Piedras cantarinas de valentía"] = {
329485,
},
["Piedras cantarinas de terror"] = {
329486,
},
["Facultad de curia de Ardenweald"] = {
329487,
},
["Piedras cantarinas de inquietud"] = {
329488,
},
["Piedras cantarinas"] = {
329489,
},
["Sortija de bosquesueño"] = {
329490,
329491,
329492,
},
["Estertores catastróficos"] = {
329494,
329496,
},
["Barrera vital"] = {
329510,
},
["Corte presto"] = {
329516,
},
["Tierra mortecina"] = {
329534,
},
["Proc"] = {
329535,
329546,
},
["Brote pudrezarza"] = {
329536,
329540,
329548,
},
["Esencia de los ancestros"] = {
329537,
},
["Baluarte astral"] = {
329538,
377933,
},
["Reserva agrietada"] = {
329539,
},
["Desbordamiento de esencia"] = {
329561,
},
["¡Te he engañado!"] = {
329562,
},
["Barrido sangriento"] = {
329563,
},
["Invocar fuente de esencia"] = {
329565,
},
["Taza de brindis de Theotar"] = {
329568,
},
["Llamas de la caldera"] = {
329572,
378266,
},
["Vial de aguas reconfortantes"] = {
329573,
},
["Reliquia de tsunami"] = {
329576,
329579,
330988,
},
["Botella de vorágine espiral"] = {
329580,
350121,
350122,
},
["Brindar por el invitado"] = {
329581,
},
["Lanzar fragmento"] = {
329582,
},
["Crear pretzel de la Fiesta de la Cerveza"] = {
329583,
},
["Cuenco de pretzels de la Fiesta de la Cerveza"] = {
329585,
},
["Fragmentos de oscuridad"] = {
329588,
},
["Disonancia bidimensional"] = {
329589,
},
["Núcleo elemental"] = {
329590,
329591,
329592,
},
["Pretzel de la Fiesta de la Cerveza"] = {
329593,
},
["Enviar intercambio de evento 2"] = {
329594,
},
["Nenúfar parasitante"] = {
329595,
329596,
330512,
},
["Carga detonada"] = {
329600,
},
["Agitado"] = {
329610,
364439,
},
["Canalización fungárica"] = {
329611,
329818,
},
["Volatilidad desatada"] = {
329618,
339552,
},
["Directriz del Carcelero"] = {
329628,
},
["Asesina Alaoscura"] = {
329630,
330340,
330341,
330342,
},
["Transformación: asesina Alaoscura"] = {
329631,
},
["Huevo imbuido de luz"] = {
329632,
},
["Combinar motas"] = {
329634,
},
["Garfas de caza"] = {
329635,
329642,
},
["Forma de piedra endurecida"] = {
329636,
329808,
},
["Zapador de almas"] = {
329645,
},
["Conducción de vehículo 1"] = {
329653,
},
["Mordedura teñida de ánima"] = {
329672,
},
["Chirrido del más allá"] = {
329679,
},
["Rostro gemebundo"] = {
329689,
},
["Cuerno de batalla de Draka"] = {
329690,
350532,
350536,
350537,
350539,
350540,
350546,
355358,
},
["Codificador gravimétrico"] = {
329692,
330742,
330744,
339672,
341765,
},
["Espíritu férreo"] = {
329693,
},
["Comenzar el coro"] = {
329697,
},
["Barrido pesado"] = {
329698,
},
["Orbe aterrador"] = {
329703,
329704,
329705,
},
["Zarcillos trepadores"] = {
329707,
329709,
329710,
},
["Coro carmesí"] = {
329711,
329785,
329807,
329810,
344803,
344806,
344820,
},
["Selección de objetivo de orbe aterrador"] = {
329712,
},
["Liberar ensamblaje esclavizado"] = {
329714,
},
["Agresor Alaoscura"] = {
329716,
342300,
342303,
342304,
},
["Transformación: agresor Alaoscura"] = {
329717,
342302,
342305,
342306,
},
["Ánima redirigida"] = {
329724,
342802,
342814,
},
["Sangre escarchada"] = {
329726,
329728,
},
["Labrar piedras"] = {
329727,
},
["Aguas incorruptibles"] = {
329732,
329767,
},
["Líquido cáustico"] = {
329737,
329756,
},
["Cadenas de mano izquierda"] = {
329760,
},
["Cadenas de mano derecha"] = {
329761,
},
["Interrumpir falla"] = {
329763,
},
["Reconstrucción parcial"] = {
329766,
},
["Cadenas devastadoras"] = {
329768,
329771,
329772,
336735,
336736,
336737,
},
["Ampolla de ascendiente"] = {
329776,
},
["Ampolla de paciencia"] = {
329777,
330749,
},
["Coraje incisivo"] = {
329778,
330511,
335171,
335172,
},
["Acolada resonante"] = {
329781,
330859,
},
["Falla de devorador"] = {
329782,
356017,
356018,
356019,
356020,
},
["Ritos purificadores"] = {
329784,
330921,
330927,
},
["Camino de pruebas"] = {
329786,
330896,
},
["Látigo de vidente de la muerte"] = {
329789,
347646,
},
["Teletransporte histérico"] = {
329790,
329871,
},
["Golpes valerosos"] = {
329791,
330942,
330943,
330944,
330945,
331449,
347664,
},
["Mochila cohete activada"] = {
329792,
},
["Ratas de Las Fauces sobre hielo"] = {
329793,
329794,
},
["Covenant Empower (DNT)"] = {
329795,
329876,
},
["Ristra de colmillos y garfas"] = {
329796,
},
["Engendrar defensores"] = {
329797,
},
["Piedra de temblor profundo"] = {
329798,
336739,
},
["Aro de hierbas"] = {
329799,
},
["Losa de leñacero"] = {
329800,
},
["Esencia de espíritu lunar"] = {
329802,
},
["Pellejo endurecido por la peste"] = {
329803,
},
["Deriva ventosa"] = {
329804,
},
["Escudo de espíritus"] = {
329805,
329806,
},
["Púa del guardián de hielo"] = {
329811,
329814,
},
["[DNT] Kill Credit: Abby"] = {
329813,
},
["Piedras de afinidad"] = {
329815,
334586,
334596,
334597,
334598,
},
["Corrientes fluidas"] = {
329817,
},
["Cosmético de alas"] = {
329819,
},
["Activador de reacción de Arena de Bastión JcJ"] = {
329820,
},
["Campana de la muerte de Arena de Bastión JcJ (solo sonido)"] = {
329821,
},
["Animar ballesta"] = {
329825,
},
["[DNT] Summon Jaina Tornado"] = {
329826,
},
["Semillas de extinción"] = {
329834,
340787,
340788,
},
["Falla aniquiladora"] = {
329835,
332375,
},
["Arrancar ánima"] = {
329837,
},
["Poste"] = {
329842,
329881,
329882,
329884,
},
["Seguridad de detección"] = {
329854,
},
["Bolsa de vidente de la muerte"] = {
329857,
},
["Depresión sobrecogedora"] = {
329867,
},
["Tótem de agarre sombrío"] = {
329872,
329878,
331523,
331532,
331537,
},
["Torbellino Arcano"] = {
329874,
},
["Liberar cadena"] = {
329880,
},
["Roca ennegrecida"] = {
329883,
329886,
},
["[DNT] Jaina Precast"] = {
329892,
},
["[DNT] Arcane Explosion"] = {
329893,
329894,
1300430,
1300447,
1302724,
1302725,
},
["Titlo"] = {
329900,
},
["Teletransporte a Bastión"] = {
329932,
},
["Teletransporte a Maldraxxus"] = {
329935,
},
["Gargantilla de vidente de la muerte"] = {
329937,
329941,
},
["Teletransporte a Ardenweald"] = {
329942,
370341,
},
["Teletransporte a Revendreth"] = {
329945,
},
["Rasgadura dimensional: despejar portales activos"] = {
329947,
},
["Teletransporte a Las Fauces"] = {
329948,
332274,
353627,
},
["Sangre de héroes"] = {
329949,
329950,
},
["Entrenamiento completado"] = {
329954,
},
["Cancelar Forma de basalto"] = {
329956,
},
["Cancelar Forma de granito"] = {
329957,
},
["Anillo de Petrus"] = {
329959,
},
["Trato de Lycara"] = {
329960,
329961,
},
["Espíritus furiosos"] = {
329962,
},
["Riendas de vidente de la muerte"] = {
329963,
},
["Juramento de los druidas"] = {
329968,
},
["Amuleto silvático"] = {
329969,
},
["Rompeórbitas"] = {
329970,
383197,
1303480,
},
["Zarpa de roca"] = {
329985,
},
["Mena de saronita"] = {
329988,
},
["Barrido rocoso"] = {
329990,
},
["Adivinación profunda"] = {
329991,
329992,
},
["Hojas vorpales de jefe periódico"] = {
329993,
},
["Comprobación de enemigos vivos"] = {
329995,
},
["+20 p. de ingeniería de Shadowlands"] = {
329998,
},
["Sirviente dragador"] = {
330002,
330107,
330139,
330294,
},
["Ardid histérico"] = {
330003,
},
["Pelota de las Sombras"] = {
330004,
},
["Mate satisfactorio"] = {
330009,
},
["Lamento gorgoano"] = {
330029,
330030,
341261,
347168,
},
["Llave de plata del administrador"] = {
330032,
},
["Ordenar: Masacre"] = {
330041,
330042,
},
["Blandones de guarda de almas"] = {
330046,
},
["Peste concentrada"] = {
330065,
330069,
330085,
330133,
},
["Ocarina de Clamaneblina"] = {
330067,
332299,
332300,
332301,
332304,
332305,
332306,
332307,
},
["Flechas con punta apestada"] = {
330071,
330079,
330082,
330095,
331253,
},
["Rastreador de armas"] = {
330075,
},
["Cambiante desatado"] = {
330080,
330131,
330729,
330730,
330733,
330734,
330747,
330748,
330761,
330762,
330764,
330765,
330768,
},
["Solicitar servicio"] = {
330084,
},
["Necesita comida"] = {
330086,
},
["Necesita bebida"] = {
330087,
},
["Bajapestado"] = {
330092,
},
["Reducir felicidad"] = {
330093,
},
["Permitir embate"] = {
330094,
},
["Fuente de pestilencia"] = {
330100,
330135,
},
["Transformación: Sirviente dragador"] = {
330110,
},
["Servir comida"] = {
330113,
},
["Sacudiéndote"] = {
330117,
},
["Adquirir gema izquierda"] = {
330119,
},
["Servir bebida"] = {
330123,
1228185,
1240300,
},
["Adquirir gema derecha"] = {
330125,
},
["Ojo izquierdo"] = {
330127,
},
["Ojo derecho"] = {
330128,
},
["Pastel de arroz lunar"] = {
330129,
},
["Aria de Clamaneblina"] = {
330132,
},
["Reliquia del pasado I"] = {
330134,
330144,
330149,
330154,
330159,
330164,
330169,
330174,
330180,
330186,
330191,
330196,
330201,
330206,
330211,
330216,
330222,
330227,
330232,
330237,
330242,
330247,
330252,
330257,
},
["Reliquia del pasado II"] = {
330140,
330145,
330150,
330155,
330160,
330165,
330170,
330175,
330181,
330187,
330192,
330197,
330202,
330207,
330212,
330218,
330223,
330228,
330233,
330238,
330243,
330248,
330253,
330258,
},
["Reliquia del pasado III"] = {
330141,
330146,
330151,
330156,
330161,
330166,
330171,
330176,
330183,
330188,
330193,
330198,
330203,
330208,
330213,
330219,
330224,
330229,
330234,
330239,
330244,
330249,
330254,
330259,
},
["Reliquia del pasado IV"] = {
330142,
330147,
330152,
330157,
330162,
330167,
330172,
330177,
330184,
330189,
330194,
330199,
330204,
330209,
330214,
330220,
330225,
330230,
330235,
330240,
330245,
330250,
330255,
330260,
},
["Reliquia del pasado V"] = {
330143,
330148,
330153,
330158,
330163,
330168,
330173,
330178,
330185,
330190,
330195,
330200,
330205,
330210,
330215,
330221,
330226,
330231,
330236,
330241,
330246,
330251,
330256,
330261,
},
["Corazón del vidente de la muerte"] = {
330179,
330374,
},
["Rata mugrienta"] = {
330270,
},
["Percibir rata mugrienta"] = {
330273,
},
["Fajín de Lycara"] = {
330274,
},
["Mirada del quebrantador"] = {
330285,
330289,
},
["Desaparición de unidades invocadas"] = {
330288,
},
["Aporreado"] = {
330290,
},
["Poder inquebrantable"] = {
330292,
},
["Remanente de Escarcha"] = {
330296,
},
["Recorrido de ánima"] = {
330297,
},
["Arrodillarse y doblegarse"] = {
330303,
},
["Rebotado"] = {
330305,
330309,
},
["Tierra astillada"] = {
330316,
330317,
330318,
330319,
},
["¡Deprisa!"] = {
330320,
},
["Dispositivo cuántico inescrutable"] = {
330323,
330363,
330364,
330366,
330367,
330368,
330372,
330373,
330376,
330380,
347940,
347941,
348098,
},
["Soplo torrencial"] = {
330324,
},
["Entrar en combate"] = {
330336,
},
["Transformarse: Asesina Alaoscura"] = {
330343,
330344,
330345,
},
["Sentir almas"] = {
330375,
},
["Cayada del guardián"] = {
330383,
346052,
381819,
},
["Consumo vampírico"] = {
330390,
338358,
},
["Aura lúgubre"] = {
330395,
330396,
},
["Barrido sangrante"] = {
330400,
},
["Ceniza cegadora"] = {
330402,
},
["Explosión salvaje"] = {
330409,
},
["Correa desgarracarnes"] = {
330414,
},
["Crecimiento de seta de calamidad"] = {
330425,
},
["Prueba de vuelo"] = {
330431,
},
["Retener alma"] = {
330436,
},
["Disolver mano derecha"] = {
330439,
},
["Berrido silenciador"] = {
330440,
},
["Golpe destripador"] = {
330457,
},
["Grieta en el suelo física"] = {
330459,
},
["Aura de puerta"] = {
330463,
339627,
},
["Profecía de muerte"] = {
330471,
330473,
330474,
330477,
},
["Espinas retorcidas"] = {
330475,
},
["\"Repeler\" de Carga de salto"] = {
330476,
},
["Misil devorador de muerte instantánea"] = {
330486,
330488,
},
["Zona de muerte instantánea"] = {
330489,
},
["Agarre de gárgola"] = {
330491,
},
["En las sombras"] = {
330495,
},
["[DNT] Death Plane P2"] = {
330498,
},
["Invocar a Korayn"] = {
330505,
330506,
330979,
},
["Bicho del amor"] = {
330509,
},
["Flema devoradora"] = {
330510,
},
["Rescatar alma"] = {
330515,
330517,
331581,
331627,
341826,
342615,
363049,
363066,
},
["Aterrizaje de gancho de cosecha"] = {
330516,
},
["Blindaje acorazado"] = {
330526,
357295,
},
["Disparar cubierta de misil devorador"] = {
330527,
},
["Comer venthyr"] = {
330528,
},
["Jabalina kyriana"] = {
330529,
330530,
342762,
},
["Cancelar invocación de Korayn"] = {
330531,
},
["Virote dentado"] = {
330532,
},
["Misión validada completada"] = {
330538,
},
["Piedra nivel 3"] = {
330541,
},
["Colocar ecualizador de ánima"] = {
330548,
},
["Transportar escudo kyriano de Maldraxxus 9.0"] = {
330550,
},
["Mojo de tejehechizos"] = {
330551,
330556,
330558,
330560,
},
["Fragmento gélido"] = {
330553,
376885,
},
["Kou"] = {
330564,
},
["Koa"] = {
330567,
},
["Punción lumbar"] = {
330568,
330582,
330587,
},
["Falla de descarga de muerte"] = {
330569,
330571,
330574,
347854,
347855,
},
["Recompensa del bosque"] = {
330573,
},
["Seguido por Hipokos"] = {
330575,
},
["Hipokos"] = {
330576,
},
["Ojos entrenados"] = {
330577,
},
["Malabarista de fuego"] = {
330579,
330584,
},
["Vinculación de sangre"] = {
330580,
330581,
465190,
},
["Corteza aleatoria de alma de río"] = {
330589,
},
["Máscara de dios de la muerte"] = {
330596,
},
["Tempestad de muerte"] = {
330597,
330605,
330606,
342939,
342941,
342949,
347858,
360707,
360708,
360709,
},
["Veneno siniestro"] = {
330604,
330969,
440372,
452119,
},
["¡7R4MP4 D3 4LM45!"] = {
330607,
},
["Plaga de ébano"] = {
330611,
},
["Mano de destrucción"] = {
330613,
330622,
330625,
330627,
330649,
333932,
337854,
337855,
337857,
361786,
361787,
361788,
361789,
361791,
},
["Sin camilla"] = {
330620,
},
["Colmillos ardientes"] = {
330624,
404400,
},
["Prelanzamiento frontal de Erupción vil"] = {
330626,
},
["Invocar gigante"] = {
330628,
330629,
330645,
},
["Dínamo de gravedad"] = {
330630,
350234,
},
["Golpe del cazador"] = {
330633,
330679,
330680,
330684,
345313,
435085,
435091,
},
["Oricorcho"] = {
330634,
},
["Prelanzamiento trasero de ambos lados"] = {
330637,
},
["Queso atrayente"] = {
330638,
},
["Raíces teletransportadoras"] = {
330639,
330644,
},
["Explosión envenenada"] = {
330640,
330641,
330642,
330643,
},
["Jugos empalagosos"] = {
330646,
},
["Convocación del dolor"] = {
330648,
330650,
330686,
330861,
330862,
330863,
330864,
330869,
330870,
330872,
344850,
},
["Botella de licor casero"] = {
330652,
},
["Capa de espinas"] = {
330653,
330656,
},
["Escritos de Lycara"] = {
330657,
330658,
330661,
330662,
330663,
},
["Ramita de Lycara"] = {
330666,
330668,
},
["Zarza curiosa"] = {
330670,
},
["Detonador de ovejas a distancia"] = {
330671,
330674,
},
["Dientes teñidos de sangre"] = {
330672,
330673,
},
["Detonación de oveja"] = {
330675,
},
["Disparar cubierta de misil venthyr"] = {
330690,
},
["Añublo putrefacto"] = {
330700,
},
["Miedo creciente"] = {
330701,
330704,
330727,
},
["Escoria putrefacta"] = {
330703,
},
["Soltar presa"] = {
330710,
330719,
330731,
330791,
331113,
331919,
1252809,
},
["Chillido ensordecedor"] = {
330711,
330712,
330713,
336005,
345936,
},
["Aprender ilusión de transfiguración"] = {
330714,
},
["Cobertura de comer venthyr"] = {
330715,
},
["Robar lanza"] = {
330717,
},
["Ampolla ascendiente"] = {
330752,
},
["Repuestos de animación"] = {
330756,
},
["Inmortalidad"] = {
330770,
},
["Filacteria de exánime"] = {
330772,
330782,
330952,
},
["Conflicto interior"] = {
330776,
330777,
330778,
330779,
330799,
330879,
348411,
},
["Cadáver rezumante"] = {
330785,
330786,
340702,
341022,
},
["Ataques aéreos"] = {
330793,
330795,
330808,
330811,
330813,
},
["Indumentaria: armadura de tela de aspirante aterrador"] = {
330794,
330798,
},
["Indumentaria: armadura de cuero de aspirante aterrador"] = {
330801,
330802,
},
["Indumentaria: armadura de malla de aspirante aterrador"] = {
330803,
330805,
},
["Indumentaria: armadura de placas de aspirante aterrador"] = {
330806,
330807,
},
["Paso fantasmal"] = {
330814,
330816,
330817,
330895,
1221474,
1221475,
1238129,
},
["Teletransporte a: Cámara Abandonada"] = {
330818,
},
["Teletransporte a: Asilo Velado"] = {
330819,
},
["Ecualizador de ánima invoca enemigos"] = {
330820,
330834,
},
["Indumentaria: armadura de placas de aspirante siniestro"] = {
330823,
330824,
},
["Indumentaria: armadura de malla de aspirante siniestro"] = {
330825,
330826,
},
["Indumentaria: armadura de cuero de aspirante siniestro"] = {
330827,
330828,
},
["Indumentaria: armadura de tela de aspirante siniestro"] = {
330829,
330830,
},
["Invocar a Skoldus"] = {
330832,
},
["Gracia kyriana"] = {
330833,
},
["Indumentaria: armadura de placas de aspirante déspota"] = {
330835,
330836,
},
["Indumentaria: armadura de malla de aspirante déspota"] = {
330837,
330838,
},
["Indumentaria: armadura de cuero de aspirante déspota"] = {
330839,
330840,
},
["Indumentaria: armadura de tela de aspirante déspota"] = {
330841,
330842,
},
["Invocar entrada"] = {
330844,
},
["Conductos sobrecargados"] = {
330847,
330849,
},
["Pasos incorrectos"] = {
330848,
347218,
347219,
},
["Congelación insidiosa"] = {
330855,
330858,
330860,
330888,
},
["Trucos de la Cacería Salvaje"] = {
330856,
},
["Invocar murciélago de escape"] = {
330857,
},
["Salir de la mazmorra"] = {
330865,
330866,
345721,
345723,
},
["Salva de descarga necrótica"] = {
330868,
},
["Escarcha de espíritu"] = {
330875,
},
["Rasgar alma"] = {
330880,
},
["Transición P3 de Remornia"] = {
330881,
330882,
330885,
},
["Aparición de Ekphoras"] = {
330886,
},
["Invocar imagen de Kaal"] = {
330892,
},
["Disipación perforadora falsa"] = {
330893,
},
["Teletransporte a la cima"] = {
330902,
343197,
},
["Escarabajo enraizador"] = {
330904,
330906,
},
["Jarabe de llamas de medianoche"] = {
330915,
330916,
},
["Enviar mensajes de muerte a voladores"] = {
330917,
},
["Invocar bruto"] = {
330918,
},
["Máscara enfurecida"] = {
330919,
333790,
342869,
342870,
342871,
},
["Ráfaga de magia corrupta"] = {
330922,
},
["Activar guardián de almas"] = {
330929,
},
["Indumentaria: Armadura de placas de Gladiador corrupto"] = {
330932,
},
["Indumentaria: Armadura de malla de Gladiador corrupto"] = {
330933,
},
["Indumentaria: Armadura de cuero de Gladiador corrupto"] = {
330934,
},
["Indumentaria: Armadura de tela de Gladiador corrupto"] = {
330935,
},
["Falla helada"] = {
330953,
330954,
330956,
341854,
},
["Fragmento de escarcha de alma"] = {
330958,
},
["Pasos acompasados"] = {
330960,
},
["Locos del baile"] = {
330964,
346826,
346827,
346830,
346846,
346856,
},
["Cohorte de castellano"] = {
330965,
346788,
346795,
346796,
},
["Saltar del pedestal"] = {
330974,
},
["Champiñón elástico"] = {
330975,
331028,
331029,
331030,
331031,
336328,
336332,
336334,
342083,
344442,
},
["Esporas elásticas"] = {
330976,
336326,
},
["Sirvientes dragadores"] = {
330978,
},
["Purgar orgullo"] = {
330980,
},
["Carga de salto JR pequeña de abominación del Teatro del Dolor"] = {
330981,
},
["Set Myskia Taplist"] = {
330983,
},
["Transporte de semillas silvestres"] = {
330984,
},
["Salvar"] = {
330987,
},
["Fase suave"] = {
330990,
},
["Invocar pretora recuperada"] = {
330994,
330995,
},
["F4L-INC3"] = {
330997,
331007,
},
["Volver a la pista"] = {
331004,
},
["Muy pegajoso"] = {
331008,
331123,
331125,
},
["Tempesplaga"] = {
331011,
},
["Plaga burbujeante"] = {
331016,
},
["Pavor manifiesto"] = {
331017,
331018,
331019,
},
["Lady Inerva Venaoscura"] = {
331022,
},
["Atraer pecador"] = {
331023,
331391,
},
["Pretora recuperada"] = {
331024,
331099,
},
["Resurrección de Ángel de la Resurrección"] = {
331035,
},
["Destruir todos los libros (JDA)"] = {
331041,
},
["Emoción de siseo"] = {
331043,
},
["Tifón de plumas"] = {
331063,
331064,
},
["Plumaje explosivo"] = {
331066,
},
["Arrojar pringue"] = {
331067,
331068,
331069,
331245,
331246,
331248,
331270,
331271,
331274,
331292,
331293,
331305,
331481,
340313,
340314,
340315,
},
["Aliento de la muerte"] = {
331084,
331085,
332839,
414540,
414543,
},
["Invocar al maestro del acero Mevix"] = {
331101,
},
["Invocar al secutor Mevix"] = {
331102,
},
["Ensamblaje de almas fundidas"] = {
331105,
331106,
331107,
331208,
332280,
},
["Capa babosa"] = {
331108,
331479,
446483,
452133,
1233890,
},
["Cancelar red de alma"] = {
331112,
},
["Esencia de Ardenweald"] = {
331114,
331117,
331119,
331120,
341086,
341089,
341166,
},
["Informe de Cerrotajo"] = {
331118,
},
["Informe de El Bloqueo Dranosh'ar"] = {
331121,
},
["Pegajosísimo"] = {
331126,
331127,
},
["Cólera manifiesta"] = {
331129,
331130,
331131,
},
["Truco con vid"] = {
331132,
331142,
331723,
},
["Modificación de escala 180%"] = {
331136,
},
["Derribar barreras"] = {
331138,
334135,
},
["Rocío de aceite"] = {
331140,
331143,
331158,
331159,
},
["Has matado a un boggart"] = {
331147,
},
["Tormento: Ojo de Skoldus"] = {
331148,
331226,
331228,
331229,
},
["Tormento: Fuerzas fracturadoras"] = {
331149,
331175,
331176,
331219,
},
["Bomba de raíces"] = {
331150,
331257,
},
["Tormento: Aliento de Corazongélido"] = {
331151,
},
["Reprensión torrencial"] = {
331152,
331157,
331234,
},
["Tormento: Ecos de Mort'regar"] = {
331153,
},
["Tormento: Poder de La Parte Alta"] = {
331154,
},
["Fuerza tenebrosa"] = {
331155,
331156,
},
["Poder traumático"] = {
331160,
},
["Gran puño azul"] = {
331161,
331163,
339391,
339392,
},
["Informe de la Avanzada del Puente"] = {
331171,
},
["Mira penetrante"] = {
331183,
342707,
},
["Espinas óseas"] = {
331185,
},
["Ver sigilo"] = {
331189,
424301,
},
["Rata asustadiza"] = {
331194,
331195,
331196,
},
["Ascuas de las Forjas de Almas"] = {
331197,
331269,
336745,
336746,
},
["|CFF34ccebCaótico|R"] = {
331198,
332259,
},
["|CFF34ccebLimpio|R"] = {
331199,
332260,
},
["|CFFdb453dSeguro|R"] = {
331200,
332261,
},
["|CFFdb453dPeligroso|R"] = {
331201,
332262,
},
["|CFF1b8729Humilde|R"] = {
331202,
332263,
},
["|CFF1b8729Decadente|R"] = {
331203,
332264,
},
["|CFFfbdd52Relajante|R"] = {
331204,
332266,
},
["|CFFfbdd52Emocionante|R"] = {
331205,
332267,
},
["|CFFfb95ffInformal|R"] = {
331206,
332268,
},
["|CFFfb95ffFormal|R"] = {
331207,
332269,
},
["Carga temeraria"] = {
331212,
339067,
339068,
339069,
1217300,
1217301,
1217302,
1217303,
},
["Dolor compartido"] = {
331217,
},
["Ajustar estado del mundo: Temporizador (JDA)"] = {
331221,
},
["Sepultado"] = {
331225,
395798,
},
["Resolución demoníaca"] = {
331227,
},
["Avería..."] = {
331239,
331244,
331247,
331250,
331326,
469575,
},
["Conexión profunda"] = {
331249,
331251,
342079,
},
["Selector de hechizo de Eco de matanza"] = {
331252,
},
["Perspectiva de Kleia"] = {
331259,
},
["Rastreador de malignos de piedra"] = {
331263,
},
["Baliza de ánima"] = {
331266,
},
["Final de Nathanos"] = {
331268,
},
["Guardia inquebrantable"] = {
331275,
},
["Brea rebosante"] = {
331287,
},
["Extracción del pozo de almas"] = {
331291,
},
["Pluma de abjurante"] = {
331296,
331297,
},
["Almádena estigia"] = {
331312,
},
["[DNT] tjs test"] = {
331313,
},
["Impacto destructivo"] = {
331314,
332969,
},
["Aluvión salvaje"] = {
331316,
331319,
331320,
},
["Korayn en marcha"] = {
331317,
},
["Cancelar Korayn en marcha"] = {
331318,
},
["Babas de la muerte"] = {
331332,
331333,
331336,
},
["Comida para mascotas petrificada"] = {
331338,
331339,
331350,
},
["Barrido de peste"] = {
331340,
},
["Engendrar alma encarcelada"] = {
331342,
},
["Almas generosas"] = {
331345,
},
["Frenesí imparable"] = {
331347,
},
["Engendrar alma sepultada"] = {
331348,
},
["Reserva de embajador"] = {
331354,
},
["Crédito: Entregar mensaje"] = {
331364,
},
["Sigilo de Skoldus"] = {
331367,
331368,
},
["Engranaje de almacero"] = {
331370,
331430,
},
["Espíritu revitalizador"] = {
331375,
},
["Salva de descarga espectral"] = {
331377,
},
["Kyrestia, la Primogénita"] = {
331378,
},
["Lubricar"] = {
331379,
},
["Nivel de limpieza"] = {
331380,
336477,
},
["Resbalón"] = {
331381,
338762,
391295,
},
["Nivel de peligro"] = {
331382,
},
["Nivel de suntuosidad"] = {
331383,
},
["Nivel de emoción"] = {
331384,
},
["Nivel de formalidad"] = {
331385,
336486,
},
["Poder de monje"] = {
331386,
},
["Carga lateral"] = {
331387,
331388,
366223,
366224,
366279,
375319,
375689,
375690,
375691,
375768,
376609,
398944,
398945,
399044,
399045,
411732,
411733,
419181,
419182,
},
["Respaldo abominable"] = {
331389,
},
["Plumas de cien bandadas"] = {
331390,
},
["[DNT] Scene: Sylvanas and Anduin"] = {
331392,
331393,
},
["Condensador volátil"] = {
331396,
331398,
},
["Manto evasivo"] = {
331401,
},
["Pequeño Eddie"] = {
331403,
331427,
331437,
331438,
},
["Disfraz de ensamblaje"] = {
331404,
331630,
},
["[DNT] Ice Figure"] = {
331406,
},
["Prueba de jugador de Sangre y gloria"] = {
331408,
},
["Carne cosmética"] = {
331411,
},
["Compasión, hoja de la humildad"] = {
331413,
331423,
331707,
334831,
},
["Bomba de ensamblaje"] = {
331414,
339009,
},
["Crédito: JR final"] = {
331417,
},
["Salpicadura de aceite"] = {
331422,
473910,
},
["Monitor de zona segura"] = {
331425,
},
["Técnica del tigre impetuoso"] = {
331426,
},
["Brote saltarín"] = {
331428,
333748,
},
["Patear al Pequeño Eddie"] = {
331429,
331435,
},
["Avalancha de golpes del tigre"] = {
331431,
},
["Recoger estigia fundida"] = {
331434,
},
["Perneras reforzadas"] = {
331439,
},
["Dinastía celestial"] = {
331442,
331446,
},
["Llamar al Pequeño Eddie"] = {
331444,
},
["Hojarruna resplandeciente"] = {
331445,
331795,
},
["Sesgo demoníaco"] = {
331447,
},
["Reclamar runa"] = {
331450,
331567,
},
["Engendrar mota de la muerte"] = {
331451,
},
["Espejo amplificador"] = {
331455,
331461,
},
["Destruir contenedor de ánima"] = {
331456,
},
["Tiempo para el paso de baile"] = {
331458,
343903,
},
["Engendrar estigia fundida"] = {
331459,
331468,
331867,
},
["Cristal empañado"] = {
331463,
331464,
},
["Bolsa de ojos de ratas de Las Fauces"] = {
331476,
331477,
},
["Aliento extraño"] = {
331478,
},
["Desfiguración elegante"] = {
331480,
331683,
},
["Nube malsana"] = {
331483,
331484,
331485,
331502,
},
["Tiempo de oscuridad"] = {
331492,
331493,
331497,
337539,
},
["Carga valerosa"] = {
331494,
331495,
331496,
331498,
},
["Sigilo de claridad"] = {
331499,
331500,
331501,
331551,
331553,
},
["Devos"] = {
331505,
},
["Quitar cuna de espíritus"] = {
331509,
},
["Técnica de los 36 puntos de presión"] = {
331511,
},
["Botines de boxeo de sombra"] = {
331512,
387638,
392982,
},
["Piedra rodante"] = {
331514,
},
["Mejorar guardián de almas"] = {
331516,
331571,
},
["La llamada de los jinetes"] = {
331519,
},
["Indemnización"] = {
331527,
345811,
373049,
},
["Dosis corrosiva"] = {
331528,
331535,
331536,
},
["Patada merecida"] = {
331529,
},
["Hojaveneno"] = {
331530,
},
["Salir rana"] = {
331533,
},
["Bote supercargado"] = {
331538,
331540,
331541,
331544,
},
["¡EXPLOTA!"] = {
331543,
},
["Llave de jaula"] = {
331545,
},
["Ensamblaje de ánima"] = {
331549,
},
["Culpa desmesurada"] = {
331573,
},
["Dispersar niebla"] = {
331574,
331578,
},
["Agente del caos"] = {
331576,
331866,
338836,
},
["Juego de pies molón"] = {
331577,
331868,
346035,
},
["Amigos en los bajos fondos"] = {
331579,
},
["Preparación concienzuda"] = {
331580,
},
["Apuros familiares"] = {
331582,
},
["Duelista intrépido"] = {
331584,
382904,
384305,
},
["Concentrar ánima"] = {
331585,
339522,
339525,
339527,
},
["Amante de la adrenalina"] = {
331586,
331939,
},
["Abrasar almas"] = {
331592,
331604,
},
["Pisar larva"] = {
331594,
},
["Estandarte opresivo"] = {
331603,
331606,
331613,
331618,
},
["Filtro de forjador"] = {
331609,
332328,
333882,
333940,
},
["Aditivo cargado"] = {
331610,
332336,
},
["Cepo de almacero"] = {
331611,
332505,
332506,
332507,
},
["Núcleo de orbe errante chispeante"] = {
331612,
332423,
},
["Plan de golpe"] = {
331620,
331622,
383696,
},
["Hambre infinita"] = {
331624,
444947,
445017,
445270,
},
["hechizo de cadena rota"] = {
331628,
},
["Larvas ardientes"] = {
331629,
331631,
331632,
},
["Recital oscuro"] = {
331634,
331636,
331637,
331638,
331639,
334741,
334742,
334743,
334824,
347425,
},
["Comentario"] = {
331640,
},
["Mapa celeste de constelaciones"] = {
331641,
},
["Brebaje de toquemuerte"] = {
331647,
331649,
},
["Volteretas de chi fluidas"] = {
331650,
331652,
347703,
},
["Muestras amplificadas"] = {
331654,
},
["Toque de elegancia"] = {
331655,
},
["Llevar cesta (Drust) de rodillas"] = {
331658,
},
["Mal karma"] = {
331660,
},
["Conocimiento robado"] = {
331661,
331664,
331666,
331678,
364900,
},
["Tigres rodantes"] = {
331663,
331665,
},
["Figurillas del tigre y de la grulla"] = {
331667,
346004,
},
["Estilo del tigre"] = {
331672,
443575,
},
["Estilo de la grulla"] = {
331673,
443572,
446260,
446264,
},
["Destruir núcleo forjado con almas"] = {
331674,
331732,
},
["Convocar refuerzos"] = {
331675,
331701,
},
["Guillotina de vuelo letal"] = {
331679,
394923,
},
["Eliminar abjurantes restantes"] = {
331685,
},
["Mantener: Plumaligera"] = {
331686,
},
["Invocar: Plumaligera"] = {
331687,
},
["Letra escarlata"] = {
331702,
331704,
331705,
331706,
331708,
},
["Cancelar Mantener Plumaligera"] = {
331715,
},
["Disparo perturbador"] = {
331717,
331719,
},
["Inevitable (reiniciar provocación)"] = {
331722,
},
["Plumaje resistente"] = {
331725,
337697,
338019,
},
["Materiales regenerativos"] = {
331726,
332744,
332766,
},
["Disparar al traidor"] = {
331730,
},
["Gran revelación"] = {
331737,
366518,
366565,
},
["Desenfreno corcoveante"] = {
331743,
331745,
},
["Regalo puriano"] = {
331760,
},
["Escudo necrótico"] = {
331762,
339291,
347064,
1280264,
},
["Grilletes de celador"] = {
331763,
},
["Crear llave"] = {
331769,
341952,
},
["Marcar misión de desviador de ánima"] = {
331770,
331771,
},
["Montar en pretora izquierda"] = {
331774,
},
["Montar en pretora derecha"] = {
331775,
},
["Jugador llega al jefe"] = {
331777,
},
["Asalto compasivo"] = {
331778,
331779,
331781,
},
["Montar en alacortada"] = {
331780,
},
["Convocación de la pérdida"] = {
331782,
331783,
331784,
331785,
331786,
331787,
331788,
331789,
331790,
331791,
345001,
},
["Carga del ejecutor"] = {
331796,
331799,
331802,
},
["Convocación del sufrimiento"] = {
331800,
331801,
331803,
331804,
331805,
331806,
331807,
331808,
331809,
331810,
345000,
},
["Explosión luminosa"] = {
331812,
},
["Irrupción divina"] = {
331813,
331814,
331815,
331817,
},
["Llega el príncipe"] = {
331816,
},
["Gema de tormenta giratoria"] = {
331823,
331825,
},
["Katafauci"] = {
331826,
331828,
331829,
},
["Perseguir a Draven"] = {
331827,
},
["Golpe de patada misil"] = {
331830,
331831,
},
["Equilibrio del buey"] = {
331834,
331835,
},
["Llevando una espora"] = {
331837,
},
["Arrojar espora"] = {
331838,
},
["Soltar cesta"] = {
331839,
},
["Lanzamiento de veneno"] = {
331842,
1305066,
1305067,
1305068,
1307347,
1307364,
1307365,
},
["Enfocar ánima"] = {
331844,
331870,
331872,
331873,
332834,
332846,
332848,
332941,
332942,
332943,
343749,
343750,
343751,
344366,
},
["Ráfaga radiante"] = {
331845,
},
["6U4U"] = {
331846,
331847,
},
["Canción reconfortante"] = {
331852,
331904,
331905,
345812,
346013,
},
["Primer juguete encontrado"] = {
331857,
},
["Segundo juguete encontrado"] = {
331858,
},
["Tercer juguete encontrado"] = {
331859,
},
["Cuarto juguete encontrado"] = {
331860,
},
["Quinto juguete encontrado"] = {
331861,
},
["Sexto juguete encontrado"] = {
331862,
},
["Calavera floreciente"] = {
331865,
},
["Insignia de las sílfides nocturnas"] = {
331869,
},
["Toque de peste"] = {
331871,
331874,
},
["Paisaje aterrador"] = {
331895,
331925,
},
["Arrojar mugre"] = {
331906,
},
["Gancho letal"] = {
331916,
331917,
350557,
},
["Escrito sobre el manejo de la espada"] = {
331921,
},
["Ajustar estado del mundo: Bonus de puntuación (JDA)"] = {
331924,
},
["Supercepa"] = {
331931,
331959,
334974,
390283,
1242078,
1282554,
},
["Adversario"] = {
331934,
},
["Amalgama de pecado"] = {
331936,
331938,
331940,
331941,
331943,
331944,
331945,
331946,
331947,
331948,
331949,
331950,
331951,
331952,
331953,
331954,
331955,
331956,
331957,
331958,
332085,
332086,
332087,
332088,
332089,
332090,
332091,
332092,
332093,
332094,
332095,
332096,
332097,
332098,
332099,
332100,
332101,
332102,
332103,
332104,
332105,
332106,
332107,
332108,
332109,
332110,
332111,
332112,
332113,
332114,
332115,
332116,
332117,
332118,
332119,
332120,
332122,
332123,
},
["Ambición elevada"] = {
331960,
332265,
},
["Cólera de Aliothe"] = {
331961,
331964,
},
["Deseo"] = {
331972,
},
["DNT WIP"] = {
331973,
},
["Poción de sanación de almas"] = {
331974,
},
["Poción de maná de almas"] = {
331978,
},
["Lesión debilitadora"] = {
331982,
},
["Vomitador de bilis"] = {
331984,
331995,
},
["Cadenas de supresión"] = {
331986,
339274,
339288,
339289,
339305,
339306,
339307,
},
["Bombardeo de racimo"] = {
331992,
332150,
336231,
340051,
},
["Brebaje monstruoso"] = {
332001,
332004,
},
["Devorar fantasmagorías"] = {
332002,
333527,
},
["Réquiem de Clamaneblina"] = {
332077,
},
["Marcha de Clamaneblina"] = {
332078,
},
["Balada de Clamaneblina"] = {
332079,
},
["Bilis disolvente"] = {
332082,
},
["Ciclo de autolimpieza"] = {
332084,
},
["Bloqueo Sagrado"] = {
332121,
},
["Piedra del pecado desmoronada"] = {
332134,
},
["Comienzo del encuentro"] = {
332151,
},
["Encuentro fallido"] = {
332152,
},
["Rotación"] = {
332156,
332157,
332170,
},
["Hilos adicionales"] = {
332158,
},
["Hambre de fantasmagorías"] = {
332159,
},
["Piedra de hambruna"] = {
332163,
348768,
},
["Catalizador de ánima"] = {
332173,
332174,
},
["Carga lanzada"] = {
332180,
332254,
332289,
332293,
332399,
332442,
},
["Devorar en masa"] = {
332181,
332273,
332292,
},
["Colapso estructural"] = {
332184,
332810,
332811,
332812,
332814,
332815,
332817,
},
["Daga machada de sangre"] = {
332185,
332192,
},
["Saco que croa"] = {
332186,
332611,
},
["Muerte de jugador"] = {
332187,
332188,
332189,
332193,
363091,
},
["Equipo del Confín del Exilio"] = {
332194,
},
["Colapso de cimientos"] = {
332197,
332241,
},
["Terrormonas"] = {
332199,
335177,
},
["Cristal de desplazamiento perpetuo"] = {
332200,
},
["Fragmento de teletransporte humeante"] = {
332201,
332205,
348403,
},
["Canto y baile"] = {
332204,
},
["Vial de sangre corrupta"] = {
332206,
332207,
},
["Graznavalles presumido"] = {
332210,
},
["Cadena de gargon oxidada"] = {
332211,
},
["Emisor oculto"] = {
332212,
},
["Crema facial de luminosidad"] = {
332214,
},
["Graznavalles pomposo"] = {
332218,
},
["Cancelar: Todo"] = {
332221,
},
["Eliminar a Z'rali"] = {
332226,
},
["Sobrescribir nombre"] = {
332229,
423767,
423769,
423776,
},
["Tras teletransporte a Tajasangre"] = {
332230,
},
["Ofensiva aérea"] = {
332231,
332233,
332237,
332238,
332249,
332279,
},
["Aceites esenciales"] = {
332232,
332234,
},
["¡Iiiiic!"] = {
332235,
395179,
},
["Agarre de fango"] = {
332236,
},
["Invocar sylvar"] = {
332240,
335579,
},
["Venado rúnico Sombrahoja"] = {
332243,
},
["Venado rúnico del heraldo"] = {
332244,
},
["Venado rúnico Natinvernal"] = {
332245,
},
["Venado rúnico Sombrahoja encantado"] = {
332246,
},
["Venado rúnico del heraldo encantado"] = {
332247,
},
["Venado rúnico Natinvernal encantado"] = {
332248,
},
["Corredor Nieblabrillante"] = {
332252,
},
["Polilla de Arden aleteoscuro"] = {
332256,
},
["Activador de salto"] = {
332270,
},
["Desaparición (con retardo)"] = {
332271,
},
["Evaluar debilidad"] = {
332272,
},
["|CFFfbdd52Bonus de felicidad|R"] = {
332276,
},
["|CFF34ccebBonus de tiempo|R"] = {
332277,
},
["Telaraña de linaje"] = {
332282,
},
["Esencia devorada"] = {
332291,
1262534,
},
["Ataques hambrientos"] = {
332294,
332296,
},
["Hambre creciente"] = {
332295,
367110,
1229674,
},
["Planeador zancudo volador"] = {
332308,
342503,
},
["Bendición del cabalgasol"] = {
332309,
},
["Proximidad abrasadora"] = {
332311,
341599,
341600,
},
["Asesinos de linaje"] = {
332313,
333439,
333440,
333441,
},
["Recoger mota de la muerte"] = {
332315,
},
["Cosechador de huesos"] = {
332316,
},
["Pisotón destructivo"] = {
332318,
332358,
332845,
347761,
},
["Cosecha de huesos"] = {
332320,
332337,
332346,
},
["Entre parámetros de luz (Oribos a Bastión)"] = {
332323,
},
["Ver tormento de Thrall"] = {
332324,
},
["Sacrificio devoto"] = {
332329,
332699,
},
["Pavonearse"] = {
332338,
472693,
},
["Pavoneándose"] = {
332339,
},
["Llamada de apareamiento"] = {
332341,
},
["La Cacería Salvaje"] = {
332344,
332345,
},
["Cacofonía atronadora"] = {
332354,
},
["Aliento de draco antiguo"] = {
332365,
332366,
332531,
332773,
},
["Dragón de hielo fantasmal"] = {
332367,
},
["Fijador de objetivos sigiloso"] = {
332369,
},
["Daño sigiloso"] = {
332370,
},
["Extraer mojo"] = {
332371,
},
["Detectar ánima"] = {
332377,
332383,
332392,
346205,
},
["Repeler fuera de la arena"] = {
332378,
345665,
},
["Alerta de facultad: Engendro maligno"] = {
332380,
332381,
332382,
},
["Alerta de facultad: Colisión de peste"] = {
332384,
332385,
332386,
},
["Alerta de facultad: Embestida de baba"] = {
332389,
332391,
332395,
},
["Orbe de ánima"] = {
332390,
332393,
332402,
338938,
338952,
342651,
},
["Telaraña de embozo"] = {
332397,
},
["Guantelete destrozado"] = {
332398,
},
["Comealmas de Gladiador pecaminoso"] = {
332400,
},
["Vestigio de esperanza"] = {
332401,
},
["Abalorios de oración profanados"] = {
332407,
},
["Medallón alado"] = {
332409,
},
["Repeler fuera de la pasarela de introducción"] = {
332411,
},
["Detonación de ánima volátil"] = {
332412,
},
["Intercambio ferviente"] = {
332427,
},
["Montura radiante"] = {
332428,
},
["Aniquilación enfocada"] = {
332430,
348757,
},
["Alas de Bayalunar"] = {
332434,
},
["Entre parámetros de luz (Bastión a Oribos)"] = {
332438,
},
["Cimiento desmoronado"] = {
332443,
332444,
345987,
345988,
},
["Entre parámetros de luz (Oribos a Revendreth)"] = {
332445,
},
["Entre parámetros de luz (Revendreth a Oribos)"] = {
332447,
},
["Tauralus criado para la guerra"] = {
332455,
},
["Tauralus de podredumbre de peste"] = {
332456,
},
["Tauralus Cascohueso"] = {
332457,
},
["Furibundo"] = {
332459,
332472,
354077,
354083,
354085,
354086,
363220,
363222,
363223,
},
["Tauralus de los Elegidos"] = {
332460,
},
["Eco de Dresaelus"] = {
332461,
348957,
},
["Tauralus criado para la guerra acorazado"] = {
332462,
},
["Tauralus de podredumbre de peste acorazado"] = {
332464,
},
["Tauralus Cascohueso acorazado"] = {
332466,
},
["Tauralus de los Elegidos acorazado"] = {
332467,
},
["Tajos de barrido"] = {
332473,
332499,
332503,
332752,
332768,
332771,
},
["Energía contagiada"] = {
332474,
},
["Teletransporte de Oribos a Orgrimmar"] = {
332475,
1282337,
},
["Sangrecolmillo Lomomórbido"] = {
332478,
},
["Puasangre"] = {
332480,
},
["Rebote de nube"] = {
332481,
338298,
},
["Jabacráneo de Rajahuesos"] = {
332482,
},
["Sangrecolmillo escabroso"] = {
332484,
},
["Teletransporte de Oribos a Ventormenta"] = {
332487,
},
["Llamar a la Cacería Salvaje"] = {
332492,
337361,
345119,
347742,
},
["Hambre de ánima"] = {
332497,
},
["Consumir ánima"] = {
332498,
},
["Bofetada de aleta"] = {
332500,
},
["Mutado"] = {
332508,
},
["Calibrando..."] = {
332509,
},
["Ver invisibilidad en misión 5"] = {
332512,
},
["Invisibilidad en misión 5"] = {
332513,
},
["Llamada a la acción de Bron"] = {
332514,
333950,
333961,
334048,
358136,
359384,
},
["Armadura de ánima de centurión"] = {
332516,
},
["Terreno mortífero"] = {
332517,
332523,
335180,
348761,
},
["Gran rebote de nube"] = {
332522,
338301,
},
["Recolectar artefactos"] = {
332524,
},
["Cañón de ánima"] = {
332525,
356100,
},
["Descarga vitalizadora"] = {
332526,
},
["Embolsar rana"] = {
332530,
},
["Entereza sin límites"] = {
332532,
},
["Incensario forjado con almas"] = {
332534,
332536,
},
["Riendas tocadas por almas"] = {
332539,
},
["Antiguo pliego de orden"] = {
332540,
},
["Esencia radiante"] = {
332541,
},
["Pasador de almacero"] = {
332542,
},
["Charco entrópico"] = {
332543,
350242,
},
["Anillo de alivio"] = {
332545,
},
["Animar armamento"] = {
332546,
332547,
},
["Bilis nigromántica"] = {
332548,
},
["Emotexto de jefe mecánico JcJ"] = {
332549,
},
["Caída de escombros"] = {
332551,
332552,
332572,
332660,
332679,
335110,
341103,
341190,
341192,
341193,
347766,
347767,
347768,
},
["Desmontar y actualizar interacciones"] = {
332556,
},
["Infligir agonía"] = {
332560,
},
["Piedras del pecado"] = {
332563,
},
["Lanza entorpecedora"] = {
332568,
332569,
},
["Toga de exánime"] = {
332573,
},
["Cofre manipulado"] = {
332575,
332577,
437334,
437338,
437391,
437392,
437421,
437501,
437542,
437593,
},
["Jugo de crecimiento óseo"] = {
332578,
332580,
},
["Hoja insaciable"] = {
332584,
377637,
},
["Ritual estigio"] = {
332591,
353760,
},
["Teoría de Justicia"] = {
332592,
},
["Transformación en polilla de Arden"] = {
332595,
332596,
},
["Brisa rejuvenecedora"] = {
332599,
},
["Exterminador"] = {
332603,
332609,
},
["Perspicacia penetrante"] = {
332610,
},
["Nube de alérgenos"] = {
332613,
},
["Oleada de pestilencia"] = {
332614,
332615,
332616,
332617,
348159,
},
["Dolor devastador"] = {
332619,
332620,
332621,
332626,
333223,
339148,
},
["Estrago letal"] = {
332627,
},
["Honda de acechador"] = {
332628,
},
["Golpe de gracia con una mano"] = {
332631,
},
["Salvamascotas de montar en gancho de carnicero"] = {
332633,
},
["Montar en gancho de carnicero"] = {
332634,
},
["Abandonar gancho de carnicero"] = {
332637,
},
["Carga de salto de abandonar gancho de carnicero"] = {
332638,
},
["Luz de gancho de carnicero"] = {
332641,
},
["Polvo onírico"] = {
332642,
},
["Tentación en masa"] = {
332643,
337587,
},
["Aliento contagiado"] = {
332646,
},
["Sortilegios de Pirofrío"] = {
332651,
},
["Sortilegio de Escarcha"] = {
332652,
332653,
},
["Sortilegio de llamas"] = {
332654,
332655,
},
["Babas de quimera"] = {
332657,
332658,
332659,
338933,
},
["Eliminar selección de objetivo de Explosión de ascuas"] = {
332663,
},
["Abandonar salvamascotas de cancelar gancho de carnicero"] = {
332667,
},
["Combate glorioso"] = {
332670,
},
["Acercamiento de jefe"] = {
332680,
},
["Ráfaga devastadora"] = {
332683,
332963,
332989,
359856,
359868,
359869,
364138,
404496,
},
["Portapeste"] = {
332685,
332688,
352135,
352136,
390175,
390178,
},
["Carga de penitencia"] = {
332686,
},
["Venda de camarada caído"] = {
332691,
},
["Fuerza de movimiento"] = {
332716,
},
["Tajo de abjurante"] = {
332717,
},
["Explosión maléfica"] = {
332720,
332727,
332729,
332745,
332750,
},
["Golpear barrera"] = {
332722,
},
["[DNT] Absorb Power"] = {
332730,
},
["Escoria debilitadora"] = {
332731,
},
["Invocar malignos"] = {
332732,
},
["Avivar venganza"] = {
332733,
332738,
332741,
332765,
},
["Lente de Atracaoscuro"] = {
332739,
},
["¡Infectado!"] = {
332748,
344401,
},
["Interact (Summon Wicklick) [DNT]"] = {
332751,
},
["Tácticas superiores"] = {
332753,
332922,
332926,
},
["Cuerpo irrompible"] = {
332755,
},
["Líder de la expedición"] = {
332756,
332862,
},
["Reverse Cast Ride: Waiter [DNT]"] = {
332759,
},
["Explosión exterminadora"] = {
332761,
332763,
332774,
},
["Talismán grabado por el Vacío"] = {
332762,
332764,
},
["Teleport: Waiter Vehicle [DNT]"] = {
332767,
},
["Armonía Arcana"] = {
332769,
332777,
384455,
1244328,
},
["Limpieza en profundidad"] = {
332770,
342989,
342990,
343578,
},
["Sombra embotellada"] = {
332775,
332784,
},
["Ride Stag (DNT)"] = {
332776,
},
["Teleport Cheat (DNT)"] = {
332779,
},
["Teletransporte inicial"] = {
332780,
332781,
},
["Servir pastel"] = {
332783,
},
["Demostración de pureza"] = {
332785,
},
["Trigger NPCs (DNT)"] = {
332786,
},
["Carga de Ojo Muerto"] = {
332788,
},
["Sediento"] = {
332789,
441408,
1287967,
},
["Holding Bastion Bottle [DNT]"] = {
332791,
},
["Sutileza letal"] = {
332793,
332794,
332795,
332796,
332797,
},
["Baliza de sangre"] = {
332799,
332802,
},
["Visor de Pendraco"] = {
332800,
332801,
},
["Mazo de sentencia auténtica"] = {
332803,
},
["Juzgado: indigno"] = {
332804,
},
["Juzgado: digno"] = {
332805,
},
["Distintivo del dechado demente"] = {
332806,
},
["Pluma Corazongélido"] = {
332807,
333107,
},
["Égida destrozada de Pendraco"] = {
332808,
},
["Escort (DNT)"] = {
332809,
},
["Kill Credit (DNT)"] = {
332813,
1288339,
356617,
356768,
356780,
356858,
356882,
356903,
357395,
361456,
363281,
374266,
375409,
376602,
377275,
377424,
377529,
381898,
382011,
386217,
389187,
390559,
390731,
390735,
390739,
390743,
394755,
396389,
396398,
398146,
398429,
398457,
399737,
403837,
406114,
432811,
468759,
1225313,
1225314,
1226358,
1226409,
1226603,
1226701,
1226722,
1226735,
1226771,
1226775,
1226791,
1226912,
1226959,
1226965,
1227070,
1227392,
1227752,
1227765,
1228089,
1228090,
1228112,
1228118,
1228121,
1228122,
1228123,
1228232,
1228275,
1228276,
1228277,
1228309,
1228310,
1228311,
1228312,
1228346,
1228434,
1228730,
1229022,
1229023,
1229025,
1229027,
1229068,
1229069,
1229070,
1229180,
1229182,
1229184,
1229259,
1229350,
1229355,
1229707,
1229738,
1230191,
1230303,
1230337,
1230348,
1230559,
1230614,
1230991,
1231205,
1231302,
1231419,
1231421,
1231422,
1231423,
1231512,
1231562,
1231563,
1231564,
1231565,
1231666,
1231728,
1231781,
1231905,
1231957,
1231958,
1231960,
1231961,
1231963,
1231973,
1231977,
1231998,
1232381,
1232583,
1232594,
1232595,
1232642,
1232805,
1232827,
1232889,
1233063,
1233068,
1233089,
1233161,
1233180,
1233279,
1233510,
1233658,
1233810,
1233811,
1233812,
1233889,
1233914,
1233961,
1234007,
1234008,
1234081,
1234198,
1234203,
1234711,
1235084,
1235085,
1235086,
1235087,
1235304,
1235697,
1235699,
1235700,
1235702,
1235800,
1235980,
1235981,
1235982,
1235983,
1235991,
1237005,
1237229,
1237243,
1237248,
1237249,
1237250,
1237296,
1237705,
1237733,
1237820,
1237841,
1237946,
1238003,
1238011,
1238148,
1238357,
1238448,
1238464,
1238690,
1238864,
1238992,
1238993,
1239055,
1239056,
1239060,
1239061,
1239064,
1239102,
1239104,
1239105,
1239165,
1239453,
1239561,
1239566,
1239624,
1239636,
1239637,
1239687,
1239690,
1239692,
1239695,
1239698,
1239808,
1240007,
1240230,
1240572,
1240825,
1241055,
1241062,
1241063,
1241071,
1241072,
1241074,
1241081,
1241258,
1241608,
1242360,
1242511,
1242516,
1242538,
1242748,
1243098,
1243099,
1243100,
1243101,
1243269,
1243645,
1243754,
1243869,
1243907,
1243954,
1244044,
1244488,
1244522,
1244938,
1245106,
1245107,
1245108,
1245109,
1245172,
1245185,
1245374,
1245451,
1245488,
1245491,
1245494,
1245512,
1245718,
1245737,
1245738,
1245739,
1245740,
1245799,
1245800,
1245801,
1245804,
1245805,
1245806,
1245807,
1245808,
1245809,
1245810,
1245811,
1245812,
1245813,
1245814,
1245815,
1245816,
1245817,
1245818,
1245819,
1245820,
1245821,
1245822,
1246063,
1246064,
1246339,
1246356,
1246533,
1246534,
1246535,
1246547,
1246624,
1246658,
1246872,
1246994,
1246995,
1246996,
1247023,
1247024,
1247277,
1247541,
1247543,
1247567,
1247680,
1248017,
1248632,
1248767,
1248779,
1248838,
1249532,
1249904,
1250022,
1250474,
1250488,
1250641,
1250643,
1250645,
1250647,
1250863,
1250946,
1251076,
1251078,
1251404,
1251648,
1251810,
1251994,
1252014,
1252015,
1252536,
1252537,
1252562,
1252563,
1252568,
1252569,
1252571,
1252573,
1252583,
1252792,
1253077,
1253955,
1253956,
1254001,
1254003,
1254005,
1254006,
1254009,
1254011,
1254012,
1254014,
1254027,
1254028,
1254029,
1254031,
1254033,
1254267,
1254862,
1254866,
1254868,
1255181,
1255458,
1255561,
1256084,
1256088,
1256094,
1256114,
1256297,
1256377,
1256513,
1256514,
1256515,
1256633,
1256634,
1256662,
1256663,
1256668,
1256670,
1256721,
1257277,
1257331,
1257568,
1257787,
1257805,
1257881,
1257899,
1258000,
1258002,
1258029,
1258059,
1258094,
1258111,
1258187,
1258249,
1258250,
1258259,
1258262,
1258387,
1258388,
1258390,
1258399,
1258477,
1258628,
1258779,
1258785,
1258791,
1258793,
1258795,
1258796,
1258855,
1258943,
1258982,
1258985,
1258999,
1259267,
1259268,
1259269,
1259385,
1259401,
1259414,
1259435,
1259473,
1259506,
1259759,
1260002,
1260014,
1260053,
1260065,
1260240,
1260391,
1260392,
1260433,
1260437,
1260438,
1260468,
1260721,
1260802,
1261054,
1261277,
1261580,
1261581,
1261646,
1261955,
1261964,
1262153,
1262259,
1262874,
1263312,
1263402,
1263418,
1263437,
1263503,
1263596,
1263609,
1264667,
1264672,
1264793,
1264907,
1265373,
1265410,
1266092,
1266114,
1266463,
1266477,
1266550,
1266552,
1266629,
1266812,
1266824,
1266990,
1268719,
1268777,
1268778,
1268779,
1268780,
1269003,
1269296,
1270183,
1270434,
1270785,
1270861,
1270971,
1271200,
1271219,
1271330,
1271345,
1271403,
1271404,
1271591,
1271845,
1272066,
1272303,
1272313,
1272619,
1272654,
1272656,
1272657,
1272659,
1272836,
1272861,
1272954,
1272964,
1273304,
1276194,
1276245,
1276251,
1276254,
1276255,
1277023,
1277435,
1277791,
1277792,
1277850,
1277977,
1278085,
1278120,
1278804,
1278900,
1279061,
1279135,
1279727,
1279733,
1279735,
1279787,
1280100,
1280635,
1281436,
1281898,
1282627,
1282657,
1282867,
1282949,
1283050,
1283784,
1284953,
1284985,
1285011,
1285047,
1285426,
1285654,
1285672,
1285674,
1285679,
1285721,
1285797,
1285806,
1285852,
1285953,
1285959,
1285960,
1285963,
1285967,
1286063,
1286067,
1286101,
1286116,
1286117,
1286157,
1286162,
1286163,
1286230,
1286256,
1286296,
1286300,
1286311,
1286346,
1286376,
1286379,
1286380,
1286382,
1286393,
1286418,
1286494,
1286507,
1286508,
1286548,
1286552,
1286558,
1286575,
1286659,
1286673,
1286692,
1286710,
1286910,
1286975,
1286977,
1287033,
1287039,
1287089,
1287103,
1287307,
1287309,
1287310,
1287341,
1287356,
1287394,
1287417,
1287418,
1287419,
1287699,
1287744,
1287748,
1287777,
1288644,
1288645,
1288650,
1288663,
1289301,
1290164,
1290455,
1290483,
1290484,
1290487,
1290948,
1290951,
1291264,
1291325,
1291422,
1291479,
1291586,
1291666,
1292284,
1292346,
1292462,
1292491,
1293283,
1293621,
1293785,
1293935,
1294045,
1294075,
1294421,
1294538,
1294758,
1295054,
1295375,
1295376,
1295733,
1297669,
1298114,
1298702,
1298703,
1298704,
1298705,
1298706,
1298708,
1298709,
1298710,
1298711,
1298712,
1299978,
1300060,
1300179,
1300182,
1300183,
1300184,
1300203,
1300315,
1300319,
1300368,
1300370,
1300632,
1300688,
1300693,
1300731,
1300758,
1300832,
1300887,
1301985,
1302386,
1303212,
1307879,
1308088,
1308098,
1308099,
1308120,
1310364,
1310368,
1310370,
1313550,
1314944,
1316979,
1316980,
1317220,
1318904,
1318906,
1320859,
1320958,
1320968,
1320988,
1327717,
1288831,
1291625,
1291626,
1291627,
1291628,
1293453,
1293625,
1301251,
1301262,
1301305,
1301321,
1301409,
1301419,
1301542,
1301545,
1301569,
1302021,
1302050,
1302164,
1302168,
1302240,
1308934,
1309753,
1310202,
},
["[DNT] Visual State"] = {
332816,
},
["Servir bebidas"] = {
332818,
345368,
345370,
},
["¡Paso, que mancho!"] = {
332820,
},
["Entrega urgente"] = {
332821,
},
["[DNT] Event Incrementer"] = {
332822,
},
["Aura de la habitación de la margravina"] = {
332823,
},
["Absorción de impurezas"] = {
332824,
},
["Rejuvenecimiento de la Cacería Salvaje"] = {
332825,
},
["Golpes implacables"] = {
332833,
332835,
1265787,
1265794,
1265795,
},
["Conversation: Stew [DNT]"] = {
332837,
},
["Interrogating [DNT]"] = {
332840,
},
["Conversation: Boxty [DNT]"] = {
332843,
},
["Reflejo: Despedazar"] = {
332849,
333210,
},
["Prototipo de hechizo"] = {
332850,
},
["Invocar bocados babosos"] = {
332854,
332858,
339212,
339220,
},
["En la arena de Tajasangre"] = {
332859,
},
["Resguardo de Atracaoscuro"] = {
332861,
},
["Cosechado"] = {
332867,
343187,
},
["Falla de trampilla"] = {
332868,
332875,
332878,
332893,
},
["Artefacto brillante"] = {
332874,
},
["Tomaideas"] = {
332877,
},
["Bolsa de polvo de alma"] = {
332880,
},
["Alatemible horrible"] = {
332882,
},
["Eliminar selección de objetivo de Escarmiento superior"] = {
332885,
},
["Montón de ceniza humeante"] = {
332887,
332896,
},
["Furia de cosechador"] = {
332888,
332890,
332891,
},
["Receptor de almas agotadas"] = {
332897,
},
["Espejo"] = {
332898,
338414,
338443,
338497,
338585,
338586,
420179,
},
["Estridador de muralla"] = {
332903,
},
["Alatemible de cosechador"] = {
332904,
},
["Volador del Cenagal del Fin"] = {
332905,
},
["Manojo de raíces marchitas"] = {
332907,
},
["Pica de ánima"] = {
332918,
332980,
332988,
},
["Gargon de inquisición"] = {
332923,
},
["Atizador teñido de sangre"] = {
332924,
},
["Gargon del Salto del Pecado"] = {
332927,
},
["Tormenta succionadora"] = {
332928,
332929,
332934,
384187,
384265,
384267,
},
["Gargon de la cripta"] = {
332932,
},
["Mazazo de conquista"] = {
332939,
332940,
},
["Terminar teletransporte"] = {
332945,
},
["Broche de Pendraco"] = {
332947,
332948,
},
["Gargon de batalla de deseo"] = {
332949,
},
["Fire Proc (DNT)"] = {
332950,
},
["Mordedura de Faucetuétano"] = {
332955,
},
["Electrocutor de cuerpo"] = {
332958,
},
["Electrocución de cuerpo"] = {
332960,
332983,
},
["¡Jinetes, atacad!"] = {
332962,
332971,
332972,
},
["Fragmentos devastadores"] = {
332965,
},
["Fuera de zona"] = {
332967,
339747,
377868,
431390,
442297,
460058,
1226971,
1226974,
1235107,
1235109,
1240191,
1240196,
1277739,
1278913,
},
["Falla de trampilla sin acciones"] = {
332970,
},
["Has matado a un Drust"] = {
332974,
},
["Lanza de amarre"] = {
332981,
332985,
332990,
337770,
338336,
},
["Peste paralizadora"] = {
332984,
},
["Polvo disolvente"] = {
332993,
},
["Disolución de aspirante"] = {
333001,
},
["Marca vulgar"] = {
333002,
},
["Bandera de facción"] = {
333004,
342843,
},
["Veneno somnífero"] = {
333009,
},
["Veneno salvaje"] = {
333010,
409651,
},
["Runa del Guardián de la Espada"] = {
333011,
333192,
333240,
},
["Liberar veneno"] = {
333015,
},
["Aura de Stradama"] = {
333016,
},
["Gargon de batalla de lápida"] = {
333021,
},
["Encarcelamiento de Jaina"] = {
333022,
},
["Gargon de batalla Silessa"] = {
333023,
},
["Ídolo de las almas perdidas"] = {
333024,
},
["Engullidor leal"] = {
333027,
},
["Manijas malditas"] = {
333029,
333037,
},
["Conjuro febril"] = {
333030,
333049,
383810,
383811,
},
["Esporas de sanación"] = {
333032,
1246010,
1256523,
},
["Ojo de cristal de perfección"] = {
333038,
},
["Grilletes irrompibles"] = {
333041,
},
["Explosión perpetua contenida"] = {
333042,
356259,
364938,
},
["Sostener bote de ánima"] = {
333044,
},
["Demostración de humildad"] = {
333045,
},
["Caída segura de falla de trampilla"] = {
333046,
},
["Alcance de Xandria"] = {
333059,
333062,
333065,
333092,
},
["Demostración de coraje"] = {
333063,
},
["Teletransportar cadáver de guerrero jefe"] = {
333064,
},
["Cazador de runas"] = {
333067,
},
["Demostración de sabiduría"] = {
333068,
},
["Demostración de lealtad"] = {
333070,
334070,
},
["Asalto Corazongélido"] = {
333071,
333072,
333088,
},
["Teletransportar cadáver de brujo jefe"] = {
333073,
},
["Teletransportar cadáver de mago jefe"] = {
333075,
},
["Aura de amarre"] = {
333077,
},
["Encantamiento de arma de runas"] = {
333080,
},
["Lanza de oscuridad"] = {
333090,
333091,
},
["Cristal de contención inestable"] = {
333093,
},
["Ceremonia de medallón"] = {
333094,
333205,
333749,
334384,
},
["De alba y ocaso"] = {
333121,
337746,
385125,
409436,
409439,
409441,
},
["Bendición del ocaso"] = {
333123,
337757,
385126,
443482,
458879,
470592,
1241945,
},
["Piedra de añublo"] = {
333124,
},
["Escena de jaula"] = {
333125,
333126,
333127,
333128,
333129,
333130,
333131,
333132,
333133,
333134,
333135,
},
["Teletransportar jugadores a zona central"] = {
333139,
},
["Crear esencia"] = {
333144,
333147,
333149,
},
["Eliminar selección de objetivo de Ataques rápidos"] = {
333150,
},
["Sustancia volátil"] = {
333157,
333162,
333173,
},
["Hundecielos fundido"] = {
333167,
333170,
333182,
},
["Prueba de la pureza"] = {
333168,
},
["Revestimiento volátil"] = {
333178,
333252,
343627,
},
["Parámetros de luz: Vestíbulo"] = {
333183,
},
["Embozo de sílfide"] = {
333184,
333487,
344012,
},
["Probar aura"] = {
333187,
423784,
},
["Sujetar tarro"] = {
333191,
},
["Aura de interfaz + temporizador"] = {
333193,
},
["Agitación necrótica"] = {
333199,
333216,
1306112,
1306114,
1306115,
1306117,
1306205,
},
["Champicante"] = {
333203,
333204,
},
["Escarpines del heraldo"] = {
333209,
333780,
333907,
333916,
335836,
345406,
},
["Confrontar recuerdos"] = {
333211,
333274,
333275,
333277,
333278,
333279,
333280,
333282,
333283,
},
["Arrojar poción"] = {
333213,
},
["Talismán de entereza"] = {
333220,
333226,
337260,
},
["Limpiar impurezas"] = {
333224,
},
["Rabia inmortal"] = {
333227,
355297,
356490,
356492,
},
["Tridente de eco profundo"] = {
333230,
336818,
337204,
345409,
},
["Muerte abrasadora"] = {
333231,
333292,
},
["Activar ataduras"] = {
333232,
},
["Carga de cuerno"] = {
333234,
333235,
342589,
342590,
},
["Residuo emocional"] = {
333239,
},
["Rabieta enfurecida"] = {
333241,
333242,
449339,
1225210,
},
["Atracador"] = {
333243,
333250,
333641,
333643,
333673,
333680,
},
["Tromba de ascendiente"] = {
333244,
333307,
333318,
361276,
},
["Hacha arrojadiza maldraxxi"] = {
333259,
333260,
333272,
333273,
},
["Aprender plano"] = {
333263,
333378,
333380,
333383,
335616,
335623,
},
["Fabricación: Tridente de eco profundo"] = {
333265,
},
["Fabricación: Talismán de entereza"] = {
333266,
},
["Carrera enloquecida"] = {
333276,
},
["Recuerdo acorazado"] = {
333284,
344953,
},
["Recuerdo veloz"] = {
333285,
},
["Recuerdo profético"] = {
333286,
343181,
},
["Vientos de la muerte"] = {
333294,
333297,
},
["Maldición de desolación"] = {
333299,
333300,
333301,
},
["Sentidos agudos"] = {
333302,
434734,
440798,
441951,
},
["Vial de sustancia volátil"] = {
333311,
333379,
},
["Bendición del Rey del Sol"] = {
333313,
333314,
333315,
383882,
383886,
},
["Ruta de transporte 1 a 2 derecha"] = {
333317,
},
["Llama de Agthia"] = {
333320,
333363,
333364,
333365,
},
["Albura corrupta"] = {
333327,
},
["Fragmentos de hueso fosilizado"] = {
333334,
333337,
},
["Vara elemental astillada"] = {
333339,
333340,
},
["Cofre resonante"] = {
333341,
333342,
333343,
333345,
333346,
333347,
333650,
333651,
333652,
333653,
333654,
},
["Reloj de arena de polvo de alma"] = {
333344,
},
["Hoja cristalina"] = {
333348,
},
["Tallo de espinas ensangrentadas"] = {
333349,
},
["Dar la patada"] = {
333350,
},
["Espíritu valiente"] = {
333351,
},
["Semillas de crecimiento desenfrenado"] = {
333352,
356218,
358945,
364735,
},
["Guantelete manchado de sangre"] = {
333355,
},
["Conducto elemental"] = {
333357,
356250,
364734,
390388,
390393,
1262845,
},
["Sometimiento oscuro"] = {
333358,
},
["Vial de escarcha de exánime"] = {
333362,
344618,
345411,
},
["Corazón de elemental cristalizado"] = {
333366,
333371,
333375,
},
["Disfraz de la casa Inquina"] = {
333367,
333369,
333370,
},
["Canalización Drust"] = {
333368,
},
["Ampolla de serenidad"] = {
333372,
344884,
344918,
345413,
},
["Resguardo triple"] = {
333373,
},
["Égida forjada con espíritus"] = {
333374,
343950,
343972,
343984,
344013,
345410,
},
["Marca maligna"] = {
333377,
},
["¡Prohibido el paso!"] = {
333384,
334050,
},
["Acumulador tóxico"] = {
333388,
},
["Doble de Zena"] = {
333405,
},
["Prácticas de baile"] = {
333410,
},
["Ráfaga arrogante"] = {
333427,
},
["Pagar el precio"] = {
333435,
333436,
},
["Matar al jugador"] = {
333446,
333447,
333448,
},
["Ruta de transporte 1 a 2 izquierda"] = {
333454,
},
["Corona de enterrador"] = {
333471,
},
["Examinar cuerpo"] = {
333473,
333474,
333475,
},
["Rebanar tripas"] = {
333477,
333478,
},
["Escupir enfermedad"] = {
333479,
},
["Contrato carbonizado vil"] = {
333480,
},
["Alertar sentidos"] = {
333490,
},
["Ara'lon"] = {
333491,
334451,
},
["Icor necrótico"] = {
333492,
},
["Interactuar (invocar tauralus listo para el combate)"] = {
333494,
},
["Ignitor vil"] = {
333496,
333497,
},
["Polen de rosas aterradoras"] = {
333498,
333542,
333597,
},
["Invocar a Ta'lani"] = {
333499,
},
["Poder de pícaro"] = {
333500,
},
["Faltriquera de cenizas de almas"] = {
333501,
},
["Espiral de psiquis resbaladiza"] = {
333502,
},
["Primeros pasos"] = {
333503,
333504,
},
["Pincho de ruptura"] = {
333505,
},
["Enlace de cadenas incesante"] = {
333506,
333507,
},
["El último filo"] = {
333508,
},
["Pergamino de prevención"] = {
333509,
},
["Grasa de pies de plomo"] = {
333510,
},
["Polvo de sombras vigorizante"] = {
333511,
340080,
382523,
},
["Geodas de ónice inquietas"] = {
333512,
},
["Generador I"] = {
333513,
333514,
},
["Guiar a Iven"] = {
333519,
},
["Alentar a Iven"] = {
333520,
},
["Instruir a Iven"] = {
333521,
},
["Tomar la iniciativa"] = {
333522,
388108,
391215,
1261044,
1261108,
},
["Canalización de monstruo Drust"] = {
333525,
},
["Aceite ungidor"] = {
333530,
},
["Jabalina perforacorazones"] = {
333533,
339375,
339378,
339510,
},
["Fuente de rejuvenecimiento"] = {
333535,
},
["Golpes oportunos"] = {
333537,
333540,
333541,
342055,
},
["Catalizador de creación"] = {
333545,
359534,
368843,
368966,
368967,
368968,
},
["Baliza de resonancia de pretora"] = {
333546,
},
["Cristal buscador de almas"] = {
333547,
},
["Llave cenizacaída"] = {
333548,
},
["Guardia de la Humildad"] = {
333549,
336663,
},
["Cebo 10"] = {
333550,
},
["Aliento de Corazongélido"] = {
333553,
},
["Pluma de dragón"] = {
333554,
},
["Camino de avaricia"] = {
333560,
333563,
333564,
347319,
},
["Zarcillos de pesadilla"] = {
333561,
333608,
},
["Solete"] = {
333570,
420164,
1256770,
},
["Ecos de Mort'regar"] = {
333575,
},
["Poder de La Parte Alta"] = {
333579,
},
["¡Carrera pecaminosa!"] = {
333580,
},
["Lazo avieso"] = {
333585,
},
["Yunque de rompeorgullos"] = {
333598,
333599,
},
["Ritual de hueso"] = {
333604,
333613,
},
["Acariciar"] = {
333610,
333902,
337459,
340628,
346145,
358343,
358349,
358354,
358355,
358646,
359138,
366286,
366812,
366979,
367319,
386060,
405390,
438995,
1223682,
},
["Destilación de pecado"] = {
333620,
333621,
},
["Disfraz de poseído"] = {
333625,
339295,
},
["Rajar huesos"] = {
333630,
},
["Ecos torturados"] = {
333631,
333632,
333633,
333634,
333637,
},
["Furia de Theotar"] = {
333666,
},
["Animaciones: Volar -> Nadar (natopiedra)"] = {
333667,
},
["Sospechas crecientes"] = {
333668,
},
["Salto de Las Fauces a cuesta de Revendreth"] = {
333674,
333675,
},
["No hay dos sin tres"] = {
333683,
333685,
333686,
},
["Baba de gorm"] = {
333684,
},
["Arreglo"] = {
333690,
},
["Retirar montón"] = {
333691,
333884,
},
["Burbuja endeble"] = {
333692,
},
["Herida debilitadora"] = {
333703,
333709,
},
["Mordedura decrépita"] = {
333711,
},
["Explosión maligna"] = {
333716,
},
["Colección de la Luna Negra: Reposo"] = {
333721,
},
["Espíritu enaltecido"] = {
333723,
},
["Arreglar"] = {
333725,
407304,
446784,
},
["Golpe de hueso"] = {
333728,
},
["Guardatrol"] = {
333729,
},
["Teletransporte a Tirna Vaal"] = {
333730,
},
["Reposo suave"] = {
333732,
},
["Telaraña de reposo"] = {
333734,
},
["Animación de aturdimiento"] = {
333741,
},
["Delantal de cuero"] = {
333759,
333760,
},
["Boleadora de caza"] = {
333761,
},
["Vial de veneno oculto"] = {
333763,
333764,
345373,
},
["Cargas de distracción"] = {
333765,
333766,
333767,
348267,
},
["Bibelot macabro"] = {
333771,
333772,
},
["Mirada humilde"] = {
333779,
},
["Borlas cosidas con tendones"] = {
333786,
},
["Arañita ruborizada"] = {
333794,
},
["Colerín"] = {
333795,
},
["Engendro de luz vinculado"] = {
333796,
346419,
},
["Tomo animado"] = {
333797,
},
["Tiempo de reutilización de Tensión ardiente/Inyección de baba"] = {
333798,
},
["Bogono primordial"] = {
333799,
},
["Alma cargada"] = {
333800,
},
["Emoción en estado puro"] = {
333802,
},
["Maligno de piedra atrapado"] = {
333803,
},
["Mensajero de la corte"] = {
333804,
},
["¡Quítatelo de encima!"] = {
333810,
},
["Polen aterrador"] = {
333811,
343889,
},
["Dal"] = {
333819,
},
["Tomo antiguo"] = {
333821,
},
["Montar en Balthazar"] = {
333824,
},
["Ping Delivery Trigger Bunny (DNT)"] = {
333825,
},
["Invocar fungarete"] = {
333828,
},
["Fungarete"] = {
333829,
},
["Furor fúngico"] = {
333831,
},
["Aliado fungarete"] = {
333833,
},
["Golpes ágiles"] = {
333839,
383459,
},
["Cosecha generosa"] = {
333842,
333844,
},
["Arremetida desequilibrante"] = {
333845,
},
["Tinta roja"] = {
333846,
333847,
},
["Produciendo ámbar de gorm"] = {
333848,
},
["Cardoso"] = {
333851,
333853,
},
["Recolectar polen"] = {
333852,
417845,
},
["Crecimiento de agarre"] = {
333854,
347313,
},
["Desbloquear límite de mascota"] = {
333855,
},
["Grímpola repulsiva"] = {
333858,
333860,
350605,
},
["[DNT] Drag Soul"] = {
333859,
},
["[DNT] Carry Treasure"] = {
333862,
},
["Cría de alatemible fusca"] = {
333863,
},
["Cría de alatemible carmesí"] = {
333865,
},
["Acceso remoto a la red de teletransporte"] = {
333866,
},
["Hechizo de rastreo de la red de teletransporte"] = {
333867,
},
["Cría de alatemible violeta"] = {
333868,
},
["[DNT] Eating Souls"] = {
333869,
},
["Red de teletransporte remota"] = {
333873,
333886,
},
["Baliza elisia"] = {
333876,
333877,
},
["[DNT] Summon Chest"] = {
333880,
366725,
411166,
411704,
411728,
},
["[DNT] Flag Quest: Tap List"] = {
333881,
},
["Colección de la Luna Negra: Putrescencia"] = {
333885,
},
["Area Trigger [DNT]"] = {
333888,
399280,
1223714,
1237254,
1248102,
},
["Red vorkai"] = {
333890,
351876,
},
["Fetiche de odio"] = {
333891,
333892,
},
["Elixir de sílfide potenciado"] = {
333893,
},
["Investigar cuerpo"] = {
333894,
444751,
},
["Nivel 1 de red de teletransporte"] = {
333896,
},
["Secreción inmunda"] = {
333897,
},
["Nivel 2 de red de teletransporte"] = {
333898,
},
["Nivel 3 de red de teletransporte"] = {
333899,
},
["Alma desentrañada"] = {
333903,
333905,
333906,
333928,
334915,
},
["Prueba de lealtad"] = {
333909,
},
["Hierro para marcar"] = {
333911,
},
["Llama de devoción"] = {
333912,
333959,
},
["Laceración maligna"] = {
333913,
},
["Esencia sombría"] = {
333917,
333926,
},
["Bendición de lealtad"] = {
333918,
333922,
333924,
},
["Farol de hada"] = {
333923,
},
["Catalizador de sobrecrecimiento"] = {
333927,
},
["Dentellada elemental"] = {
333931,
},
["Flopping [DNT]"] = {
333933,
},
["Martillo de génesis"] = {
333935,
333943,
347685,
},
["Empuñadura de madera viva"] = {
333937,
},
["Acumulación de ánima"] = {
333942,
},
["Distorsión necrótica"] = {
333944,
333962,
},
["Filtración de ánima"] = {
333945,
},
["Desplegar proveedor"] = {
333947,
333960,
356463,
356464,
},
["Semilla silvestre petrificada"] = {
333949,
333953,
},
["Ping Self - In Water [DNT]"] = {
333954,
},
["Vigía de Bron"] = {
333963,
},
["Enseñar punto de vuelo de Oribos"] = {
333965,
},
["Interact (Summon Niya) [DNT]"] = {
333967,
},
["Diving Plank [DNT]"] = {
333970,
},
["Teleport: Cleaner Vehicle [DNT]"] = {
333971,
},
["ForceCast: Pick Me Up [DNT]"] = {
333972,
333991,
},
["ReverseCast: Pick Me Up [DNT]"] = {
333973,
},
["Tajo de gladiador"] = {
333975,
347645,
},
["Reflejo: Masacre"] = {
333978,
333980,
},
["Absorption Aura (DNT)"] = {
333981,
},
["Soul Absorb (DNT)"] = {
333982,
},
["UI: Carrying Grouper [DNT]"] = {
333983,
},
["Cancel: UI: Carrying Grouper [DNT]"] = {
333984,
},
["Golpe diezmador"] = {
333985,
},
["Brinco apresurado"] = {
333986,
333988,
},
["ReverseCast: Collecting [DNT]"] = {
333990,
},
["Llevando gormito"] = {
333992,
},
["UI: Carrying Gormling [DNT]"] = {
333993,
},
["Cancel: UI: Carrying Gormling [DNT]"] = {
333994,
},
["Ping Self - In Crate [DNT]"] = {
333995,
},
["Registro incriminatorio"] = {
333996,
},
["Cabezazo aplastante"] = {
333997,
445581,
},
["Tunneling [DNT]"] = {
333998,
},
["Actualizar marca"] = {
334001,
},
["Barrera del Templo de la Lealtad"] = {
334003,
},
["Salto resonante"] = {
334004,
334009,
334093,
334094,
334106,
334110,
334129,
337644,
339164,
339165,
342566,
344310,
},
["Piedra del pecado perpetua"] = {
334005,
},
["Estandarte de guerra de la gladiadora"] = {
334006,
334007,
340404,
},
["Delivering Supplies [DNT]"] = {
334013,
},
["[DNT] Maw Dissolve In"] = {
334018,
},
["Ping [DNT]"] = {
334020,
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
["Arremetida sanguinaria"] = {
334023,
334025,
385832,
385833,
385834,
397099,
},
["Drop Target [DNT]"] = {
334026,
},
["Colocar conducto de estigia"] = {
334027,
},
["Kill Credit [DNT]"] = {
334029,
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
["Ataduras de aspirante"] = {
334030,
334040,
},
["Visibilidad de portal"] = {
334031,
334032,
334258,
334259,
334260,
},
["Ataque fundido"] = {
334033,
},
["Ensamblaje inestable"] = {
334034,
},
["Comprobación Z periódica de Z'rali"] = {
334035,
},
["Ping Vehicle [DNT]"] = {
334037,
1245741,
1245861,
},
["Cancel Aura [DNT]"] = {
334038,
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
["Invocar agonía fusionada"] = {
334041,
},
["[DNT] Summon Weapon"] = {
334042,
},
["Emoción de cueva de matriarca 2"] = {
334044,
334045,
},
["Knockback [DNT]"] = {
334047,
454715,
464679,
465455,
471995,
},
["Presagios ominosos"] = {
334049,
},
["Reproducir conversación"] = {
334052,
349551,
352734,
353141,
353285,
353939,
353940,
},
["Ráfaga pútrida"] = {
334058,
347047,
472355,
1245593,
},
["Embudo de la muerte"] = {
334061,
},
["Engendro zombi"] = {
334062,
},
["Desenterrar alma"] = {
334063,
},
["Eyección volátil"] = {
334064,
334191,
334228,
334266,
336408,
336413,
336467,
338614,
338619,
338621,
339257,
1226110,
1226111,
1226165,
},
["Tutelaje"] = {
334066,
334067,
334068,
334069,
},
["Núcleo sombrío"] = {
334076,
},
["Una canción oscura"] = {
334080,
334081,
335814,
335822,
},
["Absorción"] = {
334083,
414076,
},
["Toxina rebosante"] = {
334089,
334090,
},
["Niebla cáustica"] = {
334091,
334092,
},
["Poder JcJ 9.0"] = {
334108,
},
["Inquina espantosa"] = {
334128,
},
["Erupción resonante"] = {
334130,
344495,
344496,
344500,
344682,
344685,
344710,
344718,
344719,
},
["Runa vantus: Sire Denathrius"] = {
334131,
334136,
},
["Runa vantus: Altimor el Cazador"] = {
334132,
334137,
},
["Ave zancuda tranquila"] = {
334138,
},
["Garza Alaperla"] = {
334139,
},
["Animácaro devorador"] = {
334141,
},
["Hostigador gorm"] = {
334142,
},
["Aguijoneador gorm"] = {
334143,
},
["Raizpúa gorm"] = {
334144,
},
["Gusanito"] = {
334145,
},
["Mucoso como G'huun"] = {
334146,
},
["Excavador hambriento"] = {
334149,
},
["Brisauce"] = {
334150,
},
["Potrillo onírico estrellado"] = {
334151,
},
["Polilla brillante afelpada"] = {
334153,
},
["Aleteaesporas polvorienta"] = {
334154,
},
["Alafulgor de ámbar"] = {
334155,
},
["Peloofa"] = {
334156,
},
["Volantón plumanube"] = {
334157,
},
["Graznavalles gorjeador"] = {
334158,
},
["Rocky"] = {
334159,
},
["Esquives"] = {
334160,
},
["Fallas de descarga de muerte"] = {
334162,
334163,
334167,
336911,
336922,
336924,
342931,
342933,
342934,
},
["Jugos turbulentos"] = {
334170,
334171,
334172,
},
["Construir atrapasueños de sílfide"] = {
334176,
},
["Legado de la muerte"] = {
334177,
},
["Teletransporte de Jaina"] = {
334184,
343882,
344947,
},
["Ola de oscuridad"] = {
334187,
334243,
},
["Entre parámetros de luz (Oribos a Ardenweald)"] = {
334193,
},
["Entre parámetros de luz (Ardenweald a Oribos)"] = {
334197,
334370,
},
["Engendrar clon de Kah-Delen"] = {
334198,
},
["Peste en un tarro"] = {
334200,
},
["Colección de la Luna Negra: Indomable en tiempo de reutilización"] = {
334206,
},
["El Otro Lado"] = {
334211,
334218,
334220,
334222,
334224,
334227,
},
["Colección de la Luna Negra: Putrescencia en tiempo de reutilización"] = {
334229,
},
["Colisión enérgica"] = {
334239,
},
["Colección de la Luna Negra: Reposo en tiempo de reutilización"] = {
334249,
},
["¡Zum!"] = {
334251,
334253,
},
["Colección de la Luna Negra: Voracidad en tiempo de reutilización"] = {
334255,
},
["Atrapado en Luz"] = {
334257,
},
["Extraer agonía"] = {
334263,
},
["Puerta"] = {
334270,
339417,
341339,
344641,
1227727,
1227890,
1227899,
1230367,
1230806,
1230808,
1233319,
1233363,
1233373,
1234803,
1239568,
1239573,
1239576,
1239580,
1239638,
1239639,
1240107,
1240149,
1240589,
1241130,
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
1300340,
1301301,
1301630,
1301632,
},
["Icor cristalizado"] = {
334271,
},
["Misil llave"] = {
334273,
339457,
341338,
344639,
},
["Desfallecido"] = {
334274,
},
["Icor entumecedor"] = {
334284,
334285,
},
["Control de espejo"] = {
334286,
},
["Don de la paciencia"] = {
334289,
},
["Don del conocimiento"] = {
334291,
},
["Luzmarchita"] = {
334292,
},
["Don de la perspicacia"] = {
334296,
},
["Runa de rituales"] = {
334300,
334327,
334328,
},
["Polimorfia imperfecta"] = {
334307,
},
["Tormentas encadenadas"] = {
334308,
},
["Don del juicio"] = {
334310,
},
["Aflicción más infame"] = {
334311,
334339,
},
["Jarabe de calma de mediodía"] = {
334314,
},
["Putrefacción purulenta"] = {
334321,
334322,
338470,
348170,
445594,
445597,
},
["Paliza motivadora"] = {
334323,
334324,
},
["Porrazo aporreador"] = {
334326,
},
["Runa de ensamblajes"] = {
334330,
334331,
334332,
},
["Coger caja"] = {
334333,
},
["Botas descomunales"] = {
334337,
},
["¡Grrmpfff!"] = {
334340,
},
["Destreza marcial limitada"] = {
334343,
},
["Inspiración en el campo de batalla"] = {
334344,
},
["Destreza marcial extensa"] = {
334345,
},
["Valor en el campo de batalla"] = {
334346,
},
["Bellota de peck"] = {
334348,
334350,
},
["Lectura de diario"] = {
334349,
336076,
336077,
336078,
336079,
336080,
336082,
336083,
336084,
336085,
336086,
336087,
336088,
},
["Cuna de semillas silvestres"] = {
334352,
},
["Vista lunar"] = {
334353,
334414,
},
["Muerdeclaros faucespina"] = {
334364,
},
["Fauceácida pálido"] = {
334365,
},
["Merodeador pieltitilo salvaje"] = {
334366,
},
["Atrás"] = {
334369,
334375,
},
["Vitela explosiva"] = {
334377,
334378,
},
["Liberar espécimen"] = {
334381,
},
["Falince de lealtad"] = {
334382,
},
["Falince de humildad"] = {
334386,
},
["Destrozar prisión"] = {
334389,
},
["Facultad de curia de Maldraxxus"] = {
334390,
},
["Falince de coraje"] = {
334391,
},
["Jarabe de crepúsculo menguante"] = {
334393,
334400,
},
["Fragmentos empaladores"] = {
334394,
334489,
435144,
},
["[DNT]"] = {
334395,
339696,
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
["Combinar herramientas"] = {
334397,
},
["Falince de pureza"] = {
334398,
},
["Entre parámetros de luz (Maldraxxus a Oribos)"] = {
334401,
},
["Entre parámetros de luz (Oribos a Maldraxxus)"] = {
334402,
},
["Falince de pureza eterno"] = {
334403,
},
["Tiro de dispersión"] = {
334404,
335230,
},
["Falince de coraje eterno"] = {
334406,
},
["Porte noble"] = {
334407,
},
["Falince de lealtad eterno"] = {
334408,
},
["Falince de humildad eterno"] = {
334409,
},
["Semilla de maderaférrea conservada"] = {
334412,
},
["Vela de cocorota roja"] = {
334413,
},
["Explosión congelada"] = {
334418,
334419,
},
["Barrera de guardián"] = {
334428,
},
["Ilusión de sílfide"] = {
334430,
},
["Barrera de centinela"] = {
334431,
},
["Esquirla de alma"] = {
334432,
},
["Larión de Brisa de Plata"] = {
334433,
},
["Poción de fuerza inusual"] = {
334436,
},
["Piedra de alma \"prestada\""] = {
334438,
},
["\"Piedra de alma prestada\""] = {
334439,
},
["Residuo de ánima"] = {
334443,
},
["Acaratractivo"] = {
334444,
},
["Ungüento del Cenagal del Fin"] = {
334448,
},
["Chillido desenfrenado"] = {
334452,
},
["Arreglo de campo"] = {
334453,
},
["Espejos misteriosos"] = {
334454,
},
["Ascuas de bolsillo"] = {
334458,
},
["Espíritu silencioso"] = {
334459,
334460,
},
["Baba de huevo de gorm"] = {
334477,
},
["Clonar baba"] = {
334478,
},
["On Spawn Slime Perimeter (DNT)"] = {
334479,
},
["Miedo de baba"] = {
334480,
},
["Caminamuerte de restauración"] = {
334482,
},
["Colocar fetiche"] = {
334483,
},
["Sajar carne"] = {
334488,
},
["Comprobación de absorción de daño de la general Kaal"] = {
334492,
},
["Polvo de centella soporífero"] = {
334493,
334496,
339777,
},
["Explosión de Las Fauces"] = {
334497,
362804,
362807,
363486,
363519,
365901,
},
["Sombrero de fiesta rosa"] = {
334499,
355383,
},
["Poderío de Bryndaor"] = {
334501,
334502,
},
["Vínculo de cazador"] = {
334504,
334671,
334685,
335118,
344384,
344388,
344394,
344400,
},
["Sueño de polvo de centella"] = {
334505,
339769,
},
["Embate del señor de la guerra"] = {
334509,
},
["Teletransporte al Teatro del Dolor"] = {
334510,
},
["Glotón"] = {
334511,
},
["Órgano consuntivo baboso"] = {
334512,
345687,
},
["A1/S1"] = {
334514,
},
["A1/S2"] = {
334515,
},
["A2/S1"] = {
334516,
},
["A2/S2"] = {
334517,
},
["A2/S3"] = {
334518,
},
["A3/S1"] = {
334519,
},
["A4/S1"] = {
334520,
},
["A5/S1"] = {
334521,
},
["Piezas de repuesto"] = {
334524,
334550,
334611,
340751,
},
["Arma de runas carmesí"] = {
334525,
334526,
},
["Cornada frenadora"] = {
334529,
334530,
},
["Escudo de Laguas"] = {
334532,
},
["Lanzar investigación"] = {
334534,
},
["Corte de pico"] = {
334535,
},
["Cólera de tirnenn"] = {
334536,
334669,
334679,
},
["Máscara festiva de sílfide"] = {
334537,
},
["Mitigar magia"] = {
334538,
},
["Carga vorkai"] = {
334539,
334699,
334700,
334702,
334715,
},
["Argucias de tramposo"] = {
334540,
},
["Maldición de petrificación"] = {
334541,
1231867,
},
["Cajón de repuesto"] = {
334545,
},
["Corona del honrado"] = {
334548,
},
["Corazón de la cresta: Misión completada"] = {
334557,
},
["Credit - Rury Agrees [DNT]"] = {
334560,
},
["Disparo aterrador"] = {
334567,
336605,
},
["Credit - Awool Agrees [DNT]"] = {
334569,
},
["Relámpago elemental"] = {
334570,
},
["Golpear respiradero izquierdo"] = {
334572,
334574,
},
["Logro de Fingir muerte"] = {
334573,
},
["Aplastamiento terráneo"] = {
334575,
407590,
407591,
407596,
407597,
407599,
407601,
},
["Golpear respiradero derecho"] = {
334576,
334577,
},
["Dominación de Sanguino"] = {
334580,
350914,
},
["Favor de Koltira"] = {
334583,
334584,
},
["Tirano ligado al alma"] = {
334585,
},
["Trampa de Ta'saran"] = {
334587,
334588,
},
["Carga de oso - Impacto"] = {
334590,
},
["Agarre de alma"] = {
334592,
352140,
1293213,
1295090,
1295091,
1295093,
},
["Carga de oso - Carga"] = {
334593,
},
["Corrupción Drust"] = {
334595,
},
["Justicia del Cártel Ta"] = {
334603,
334648,
},
["Hoja sobre el agua"] = {
334604,
},
["Invocar piezas de repuesto"] = {
334607,
334608,
},
["Fijación descerebrada"] = {
334609,
},
["Detonación abismal"] = {
334625,
334626,
343481,
1236343,
},
["Alijo de hada esquiva"] = {
334627,
},
["Conductos destrozados"] = {
334630,
334718,
},
["Lanzar regalo"] = {
334631,
},
["En las cloacas"] = {
334638,
},
["En el anfiteatro"] = {
334639,
},
["Aperitivo"] = {
334640,
1250723,
},
["Near Cliff [DNT]"] = {
334642,
},
["Lanza del deber"] = {
334643,
334649,
334652,
334659,
334684,
},
["Nube de cenizas"] = {
334645,
334647,
},
["Area Trigger: Yellow Arrow [DNT]"] = {
334650,
378416,
378419,
378421,
378422,
1225620,
},
["Totalmente seco"] = {
334654,
},
["Quemar flores"] = {
334655,
},
["Comida para picar"] = {
334656,
334657,
},
["LANZArse con \"devosión\""] = {
334658,
},
["Gritos aterrorizados"] = {
334664,
},
["Cancel: Dragging Thief [DNT]"] = {
334665,
},
["Examinar regalo"] = {
334666,
},
["Cenizas de ocultamiento"] = {
334667,
},
["Trigger: Cancel [DNT]"] = {
334668,
},
["Lanzar trampa de acechador de almas"] = {
334670,
347412,
},
["Freno de alma"] = {
334672,
},
["Crónicas ciclónicas"] = {
334677,
334680,
},
["Estandarte de sílfide"] = {
334694,
},
["Dentro de la falla"] = {
334710,
},
["Selección de objetivo dañada"] = {
334721,
},
["Atracción de lo eterno"] = {
334722,
334724,
},
["Guardapelo de Pendraco"] = {
334730,
334731,
},
["Explosión desesperada"] = {
334733,
},
["Portentos oscuros"] = {
334735,
},
["Invocar sombra de alma"] = {
334736,
},
["Inicio de disolver Reina del Invierno"] = {
334738,
},
["Inicio de disolver Ardenweald"] = {
334739,
},
["Acceso a Torghast"] = {
334746,
},
["Frente unido"] = {
334752,
334753,
1297644,
1297645,
1297646,
1300175,
},
["Sorber esencia"] = {
334755,
462263,
462264,
462266,
},
["Sombras de Bargast"] = {
334757,
334758,
334759,
334785,
335301,
},
["Desgarrar corazón"] = {
334765,
},
["Alimentarse de venthyr muerto"] = {
334766,
},
["Bendición de Tejesueños"] = {
334767,
},
["Escrito sobre poder"] = {
334768,
386859,
400657,
},
["Hemorragia cardíaca"] = {
334771,
},
["Magia oscura"] = {
334773,
},
["Cohesión de ala"] = {
334776,
},
["Llevar botellas en bandeja"] = {
334777,
},
["Desde aquí se ve mi casa"] = {
334782,
},
["Cráneo"] = {
334788,
334822,
},
["Plumanube dorado"] = {
334789,
},
["Barrera de no-muerte"] = {
334791,
},
["Dar órdenes a Bargast"] = {
334792,
},
["Invocar garráptero plateado"] = {
334793,
},
["Energía de sangre"] = {
334795,
1284727,
},
["Sable"] = {
334796,
},
["Cría de escamas brillantes"] = {
334798,
},
["Presencia de alainspirada"] = {
334802,
334804,
},
["Conocimiento espiritual"] = {
334809,
},
["Loa cautivo"] = {
334810,
},
["Invocar cráneo"] = {
334815,
},
["Eliminar perjuicios de jugador"] = {
334817,
},
["Estandarte Drust"] = {
334818,
},
["Bola de fuego de rata de Las Fauces"] = {
334823,
},
["Pezuña ágil"] = {
334829,
354268,
},
["Bendición de Niya"] = {
334832,
},
["Fibra enriquecida"] = {
334833,
},
["Fetiche imbuido"] = {
334835,
},
["Arrastrapiés reanimado"] = {
334836,
},
["Invocar horror desgarbado reanimado"] = {
334837,
},
["Anular hechizo"] = {
334838,
334839,
334861,
334892,
},
["Flor brillante"] = {
334840,
},
["Invocación necrótica"] = {
334844,
334846,
},
["Pies helados"] = {
334845,
334849,
334866,
396713,
407581,
407582,
407648,
},
["Adiestramiento de gargones"] = {
334850,
},
["Necroexplosión"] = {
334851,
},
["Aullido petrificador"] = {
334852,
334889,
334919,
},
["Tocar arpa de sílfide"] = {
334853,
},
["Mugre cáustica"] = {
334863,
334864,
357203,
},
["Eficiencia del cazador"] = {
334865,
},
["Invocar a Mortecolmillo"] = {
334867,
},
["Bendición de Korayn"] = {
334869,
},
["Tocar tambor de sílfide"] = {
334871,
},
["Soltar caja fuerte"] = {
334876,
334877,
},
["Mugre pegajosa"] = {
334878,
334882,
347411,
},
["Carga victoriosa"] = {
334879,
},
["Llamada de guerra"] = {
334885,
},
["Reflejo desesperante"] = {
334886,
},
["Desesperación persistente"] = {
334887,
},
["Monstruosidad frenética"] = {
334888,
334895,
334896,
},
["Astrocolrola azur"] = {
334891,
},
["Fragmentos de piedra"] = {
334893,
385657,
388817,
397217,
},
["Setasueño moteada"] = {
334894,
},
["Tormento de alma"] = {
334897,
343129,
343130,
1216298,
1253700,
1253703,
},
["Certeza de la Muerte"] = {
334898,
},
["Bola de babas"] = {
334902,
334903,
},
["Golpe de Xandria"] = {
334904,
334905,
},
["Ambiente opresivo"] = {
334909,
334952,
334955,
},
["Engendrar estado muerto (sin animación)"] = {
334911,
},
["Colisión umbría"] = {
334917,
334918,
334921,
},
["Arma de asta"] = {
334922,
},
["Flema desdichada"] = {
334926,
334928,
},
["Barrido dentado"] = {
334929,
},
["Rebosante de cólera"] = {
334935,
334937,
},
["Fuego de rectitud"] = {
334936,
335481,
338556,
},
["Embestida sañosa"] = {
334939,
334942,
334945,
334953,
389055,
},
["Engendro gigantesco"] = {
334947,
},
["Cambio espacial"] = {
334951,
},
["Invocar al vigía Ryleth"] = {
334954,
},
["Resonancia armónica"] = {
334959,
},
["Llamas de coraje"] = {
334962,
335117,
335987,
335998,
345337,
},
["Carne destrozada"] = {
334964,
},
["Goliat: desactivado"] = {
334966,
},
["Graznido encolerizador"] = {
334967,
},
["Fusionándose"] = {
334970,
334984,
},
["Cambio de esencia"] = {
334972,
335457,
336614,
338563,
342639,
342644,
342645,
346280,
},
["Temporizador 1"] = {
334978,
},
["Temporizador 2"] = {
334979,
},
["Temporizador 3"] = {
334981,
},
["Invocar clariposa azul"] = {
334982,
},
["Invocar vermis de éter azul"] = {
334985,
},
["Clariposa servicial"] = {
334987,
},
["Aniquilación de peste"] = {
334988,
342751,
},
["Invocar clariposa rosa"] = {
334989,
},
["Invocar tortuga dragón oliva"] = {
334991,
},
["Hilo de cuentas"] = {
334992,
},
["Lanza ósea"] = {
334995,
335296,
342675,
},
["Poder JcJ de duelo de mascotas"] = {
334997,
},
["Nube estelar"] = {
334999,
335000,
335001,
335002,
335003,
},
["Sierrahuesos"] = {
335009,
345105,
345172,
345175,
},
["Vitalidad brutal"] = {
335010,
384036,
},
["Polvo de brillo"] = {
335012,
},
["Ego desorbitado"] = {
335019,
},
["Espectáculo arrogante"] = {
335020,
},
["Ánima volátil"] = {
335021,
341215,
349989,
},
["Alertar a celadores"] = {
335023,
},
["Voluntad de Thros"] = {
335025,
},
["Lanzamiento de trozo de madera"] = {
335026,
335166,
},
["Iniciar conversación de elección de curia"] = {
335029,
},
["Orgullo tóxico"] = {
335030,
335031,
},
["Buscapecados"] = {
335038,
335114,
335115,
335116,
335304,
},
["Impacto de trozo de madera"] = {
335039,
},
["Carne ártica"] = {
335040,
},
["Maldracita preparada"] = {
335041,
},
["Control de esqueleto"] = {
335042,
335089,
350240,
},
["Baluarte de goliat"] = {
335047,
338639,
},
["Invocar sacudidor conchaplata"] = {
335050,
},
["Esencia de fuego mortal"] = {
335051,
},
["Aflicciones rampantes"] = {
335052,
},
["Cachorro zarpadorada"] = {
335053,
},
["Ascua con resplandor tenue"] = {
335054,
335057,
},
["Tañer campana"] = {
335055,
335200,
346845,
346874,
346883,
346884,
346885,
346886,
346887,
346888,
346889,
346890,
},
["Invocar vulpino naranja"] = {
335060,
},
["Invocar vulpino rojo"] = {
335062,
},
["Ánima cristalizante"] = {
335068,
335074,
},
["Ficha de energía negativa"] = {
335069,
345693,
},
["¡Poder sobrecogedor!"] = {
335072,
381691,
},
["Forjar marra de cristal"] = {
335073,
},
["Ave zancuda dorada"] = {
335076,
},
["Revestimiento de maldracita"] = {
335079,
},
["Invocar grulla plateada"] = {
335080,
},
["Maldracita en recarga"] = {
335081,
},
["Ave zancuda devorada"] = {
335083,
},
["Cadenas del Carcelero"] = {
335084,
335086,
338906,
},
["Índigo"] = {
335085,
},
["Potrillo celestial vivaz"] = {
335087,
},
["Pincho liso y pequeño"] = {
335088,
},
["Fragmento de vidrio opalino"] = {
335095,
},
["Engullidor impresionable"] = {
335102,
},
["Hora de cenar"] = {
335105,
347399,
},
["Soltando escombros"] = {
335109,
},
["Controlar a Sangremal"] = {
335119,
335120,
},
["Invocar babosa bebé"] = {
335121,
345983,
354829,
354859,
358997,
358998,
},
["Babosa reclamada"] = {
335124,
},
["Controlar a Bargast"] = {
335126,
},
["Controlar a Hecutis"] = {
335127,
335129,
},
["Acumulador de material acuoso"] = {
335130,
335708,
},
["Crear mochila"] = {
335131,
347701,
},
["Lanzamiento de mugre"] = {
335139,
},
["Cubierto de mugre"] = {
335140,
335245,
335246,
344109,
346510,
},
["Alivio de huesos"] = {
335143,
},
["Señal de El Vacío Abisal"] = {
335148,
},
["Señal de la Plaga"] = {
335149,
},
["Señal del Destructor"] = {
335150,
},
["Señal de la niebla"] = {
335151,
},
["Señal del hierro"] = {
335152,
},
["Cargando amuleto"] = {
335167,
},
["Transformación en oculto"] = {
335176,
},
["Reproducir escena: Semilla silvestre dañada"] = {
335179,
},
["Misiles de niebla"] = {
335182,
335183,
},
["Cadenas de la derecha para Kael'thas"] = {
335185,
},
["Cadenas de la izquierda para Kael'thas"] = {
335186,
},
["Embate glotón"] = {
335187,
335193,
1216009,
1216013,
},
["Debilitar voluntad"] = {
335190,
},
["Modelar carne mejorado"] = {
335199,
},
["Saltador"] = {
335214,
},
["Gancho de montar"] = {
335216,
335248,
},
["Doncella de hierro"] = {
335225,
335226,
348465,
348680,
348681,
},
["Señor del Trueno"] = {
335229,
385840,
},
["Gigante cinéreo"] = {
335232,
335234,
392536,
392537,
},
["Machaque engullidor"] = {
335233,
1216012,
1221152,
1221170,
1221174,
},
["Conjunto de espejos móviles"] = {
335238,
335265,
},
["El muro"] = {
335239,
},
["Sed de ánima"] = {
335240,
335432,
335434,
},
["Urna cinérea"] = {
335241,
335446,
},
["Aplastar la muralla"] = {
335242,
},
["Tirar mugre"] = {
335244,
335259,
},
["Invocar a Ve'nari"] = {
335249,
358144,
},
["Recuerdos constrictores"] = {
335251,
},
["La Corte de Ascuas"] = {
335252,
},
["La condesa"] = {
335254,
},
["Mikanikos"] = {
335256,
},
["Pliego de presentación"] = {
335258,
},
["Crujehuesos despiadado"] = {
335260,
346574,
383316,
383317,
},
["Descarga de abjurante"] = {
335268,
},
["Lanzamiento inverso de montar en asiento 1 (CREADOR DE DEMONIOS)"] = {
335273,
335879,
},
["Señor de la batalla"] = {
335274,
346369,
346370,
386630,
386631,
386632,
},
["Recaudador del diezmo"] = {
335276,
},
["Roc cosido para la batalla"] = {
335280,
335288,
335701,
},
["Trastornado"] = {
335282,
386628,
},
["Domar roc"] = {
335283,
},
["Buscador de objetivos trastornados"] = {
335285,
386627,
},
["Perspicacia aguda"] = {
335289,
335290,
335917,
335921,
346548,
},
["Carne aterrada"] = {
335291,
},
["Enlace de cadenas"] = {
335293,
335294,
335300,
335468,
335779,
340551,
342430,
},
["Cadena destrozada"] = {
335295,
},
["Puños gigantes"] = {
335297,
335298,
},
["Energía de sombras de Bargast"] = {
335302,
},
["Grilletes con púas"] = {
335305,
335306,
342080,
},
["Protección de objetivo de Aullido petrificador"] = {
335310,
},
["Égida de celador"] = {
335313,
},
["Fauces de Thros"] = {
335316,
},
["Deseo oculto"] = {
335322,
335324,
335375,
335377,
335396,
},
["Rompeesperanzas"] = {
335344,
357727,
361815,
361816,
361817,
361818,
364237,
},
["Erupción hambrienta"] = {
335351,
335445,
335447,
},
["Embate de cadenas"] = {
335354,
335470,
335471,
335472,
335473,
339190,
341716,
346269,
347515,
},
["Piedremoto"] = {
335361,
335371,
341101,
348698,
},
["Ánima devorada"] = {
335370,
350010,
},
["Velocidad de movimiento de alma arrancada"] = {
335379,
335381,
},
["Emoción ante el éxito del jugador"] = {
335382,
335394,
},
["Carne debilitada"] = {
335390,
},
["Tirar cristal"] = {
335398,
},
["Colisión necrótica"] = {
335399,
},
["Invocar cuidador de huevos"] = {
335407,
},
["Holograma + Nombre"] = {
335408,
},
["Golpe cambiante"] = {
335412,
},
["Golpe con desplazamiento"] = {
335413,
},
["Mirada del Carcelero: Baliza de almas"] = {
335417,
},
["Seguidora: Thela Absorbealmas"] = {
335423,
},
["Espuelas tocadas por almas"] = {
335424,
},
["Seguidor: Dug Cavatumba"] = {
335425,
},
["Seguidor: Nerith Alaoscura"] = {
335426,
},
["Seguidor: Molepiedra"] = {
335427,
},
["Seguidora: Kaletar la Ensalmadora"] = {
335429,
},
["Seguidor: Ayeleth el Necesitado"] = {
335430,
},
["Bendiciones de la Arconte"] = {
335435,
},
["Lira eonia"] = {
335437,
},
["Pluma dorada"] = {
335441,
},
["Lord Herne toma posiciones"] = {
335442,
},
["Hambre cinérea"] = {
335448,
335449,
},
["Reptador cinéreo"] = {
335450,
},
["Explotador"] = {
335451,
335452,
},
["Arremetida duradera"] = {
335458,
},
["Cadena de contención"] = {
335465,
335476,
},
["Alma cansada"] = {
335474,
335737,
},
["Mirada del Carcelero: nivel actual 05"] = {
335478,
},
["Battle for Azeroth seleccionado"] = {
335482,
420122,
420123,
},
["Rostro de murciélago"] = {
335484,
},
["Rugido mutilador"] = {
335495,
335518,
335519,
335521,
},
["Golpe potente"] = {
335497,
335523,
335553,
335556,
},
["Oscureciendo"] = {
335500,
},
["Alcance Oscuro"] = {
335501,
},
["Mirada del Carcelero: Orden de matar"] = {
335503,
},
["Seguimiento de misiones de Molepiedra"] = {
335504,
},
["Espejo trampa"] = {
335516,
335527,
350494,
350495,
350497,
350499,
},
["Juramento de los cosechadores"] = {
335533,
335539,
},
["Seguimiento de misiones de Thela"] = {
335534,
},
["Ánima restante"] = {
335552,
},
["Seguimiento de misiones de Kaletar"] = {
335554,
},
["Cadencia de Fujieda"] = {
335555,
335558,
383918,
383919,
},
["Péndulo de fatalidad inminente"] = {
335557,
},
["Lanzadores de chakrams"] = {
335562,
},
["Bolsa de munición"] = {
335566,
356264,
364741,
},
["Hacedor de muerte"] = {
335567,
},
["Desaparición de sylvar"] = {
335573,
},
["Estrella polar de ascendiente"] = {
335576,
},
["Custodia del sabio"] = {
335577,
335704,
335839,
335842,
347580,
347581,
},
["Campana de vísperas de claridad"] = {
335578,
335812,
347628,
356503,
},
["Seguimiento de misiones de Ayeleth"] = {
335580,
335585,
},
["Llevando fuente de esencia"] = {
335581,
},
["Exterminio inmediato"] = {
335586,
346446,
348969,
348974,
353591,
359383,
},
["Fabricación: Talismán de prontitud"] = {
335591,
},
["Talismán de prontitud"] = {
335593,
335596,
338127,
},
["Voluntad del rabioso"] = {
335594,
335597,
},
["Presente elegido"] = {
335595,
335807,
},
["Ola de choque fulminante"] = {
335599,
335604,
335637,
335669,
335670,
335676,
335682,
},
["Bolsa de polen resplandeciente"] = {
335600,
},
["Fragmento de cristal plateado"] = {
335601,
},
["Talismán de perseverancia"] = {
335602,
335603,
338075,
},
["Fabricación: Talismán de perseverancia"] = {
335605,
},
["Marcado para la recolección"] = {
335606,
},
["Mota de sed de sangre"] = {
335607,
},
["Fragmento de cornamenta majestuosa"] = {
335608,
},
["Ánima recogida"] = {
335610,
},
["Cápsula de luz de luna pura"] = {
335611,
335614,
},
["Talismán de beneficio 4"] = {
335618,
},
["Talismán de discordia"] = {
335619,
338128,
338129,
338130,
},
["Punta de flecha dentada"] = {
335620,
},
["Talismán de beneficio 5"] = {
335624,
},
["Talismán de enfoque"] = {
335626,
335845,
345032,
345034,
345035,
345036,
},
["Cuerda de arco empapada de sangre"] = {
335630,
},
["Mira de mortífero"] = {
335632,
},
["Sangre seca de la bestia"] = {
335643,
},
["Mota de polen blanco"] = {
335644,
},
["Insecto perfectamente preservado"] = {
335645,
},
["Golpe potenciado"] = {
335646,
},
["Activar atajo hacia delante"] = {
335663,
},
["Pergamino de teletransporte: Teatro del Dolor"] = {
335671,
},
["Escena de batalla aérea"] = {
335673,
},
["Desencadenar"] = {
335683,
},
["Pétalo de flor seca"] = {
335689,
},
["La otra mitad"] = {
335691,
},
["Lanzamiento inverso de La otra mitad (CREADOR DE DEMONIOS)"] = {
335692,
},
["Tonificado"] = {
335693,
},
["Oleada de dolor"] = {
335694,
},
["Fabricación: Kit de herrero kyriano"] = {
335696,
},
["Carga protegida"] = {
335697,
335808,
335815,
335819,
},
["Brazo de Oonar"] = {
335698,
},
["Sigilo de recuerdos inolvidables"] = {
335700,
335705,
},
["Travesía al Invernadero de la Reina"] = {
335702,
},
["Invernadero de la Reina"] = {
335703,
335787,
344292,
344304,
},
["Invocar condenado"] = {
335709,
335732,
335835,
},
["Orden del Carcelero"] = {
335710,
},
["Desesperación lúgubre"] = {
335713,
},
["Convergencia armónica"] = {
335714,
},
["Seguidor: Kythekios"] = {
335715,
},
["Desaparición de invocador ausente"] = {
335728,
},
["Empacho de ánima"] = {
335730,
},
["Lanzamiento potenciado"] = {
335735,
335736,
},
["Anillo de amistad gemela"] = {
335741,
},
["Seguidora: Teliah"] = {
335742,
},
["Seguidor: Telethakas"] = {
335743,
},
["Carga masiva"] = {
335744,
335748,
335756,
335761,
396600,
396601,
},
["Invocación de alma"] = {
335746,
},
["Esquirla de corteza endurecida"] = {
335747,
},
["Colmihueso corpulento"] = {
335753,
},
["Bobina de alambre"] = {
335754,
335757,
},
["Colmihueso pernicioso"] = {
335755,
},
["Reverberación sísmica"] = {
335758,
335759,
335760,
382956,
424889,
},
["Tejerred luminosa"] = {
335762,
},
["Tocando una melodía"] = {
335763,
},
["Cría de tejehuesos"] = {
335764,
},
["Escupeveneno escurridiza"] = {
335765,
},
["Gota de espíritu fusionado"] = {
335766,
},
["Atracción inexorable"] = {
335767,
},
["Fracturar alma"] = {
335768,
335794,
335801,
336856,
350022,
350023,
350028,
350030,
350033,
350035,
353986,
353987,
353991,
353993,
},
["Cristal de enfoque de energía"] = {
335771,
},
["Stand Here [DNT]"] = {
335772,
},
["Venthyr danzante"] = {
335773,
},
["Escudo inquebrantable"] = {
335774,
335775,
335776,
335777,
335778,
346693,
346694,
},
["Batalla"] = {
335780,
336014,
336015,
336016,
},
["Busca a Darion"] = {
335785,
},
["Travesía desde el Invernadero de la Reina"] = {
335786,
},
["Seguimiento de misiones de Kythekios"] = {
335788,
},
["Seguimiento de misiones de Teliah"] = {
335799,
335818,
335830,
335841,
},
["Tirar lanza salvaje"] = {
335802,
},
["Llevando lanza salvaje"] = {
335803,
},
["Tropas de Mograine"] = {
335804,
},
["Bastión de la Arconte"] = {
335805,
335806,
335809,
335816,
},
["Ataque kyriano"] = {
335813,
},
["Tono claro"] = {
335820,
335821,
335826,
},
["Embelesar bestia"] = {
335825,
},
["Liberar a Mograine"] = {
335829,
},
["Usar equipo"] = {
335832,
},
["Cementerio"] = {
335838,
383269,
383313,
1242218,
1263602,
},
["Aterrapenas"] = {
335840,
335851,
},
["Interrupción de ilusión"] = {
335848,
335850,
},
["Talismán de energía"] = {
335849,
},
["Talismán de beneficio 7"] = {
335852,
335854,
},
["Teletransporte de los Especuladores"] = {
335855,
},
["Aceite de fuerza etérea"] = {
335861,
},
["Destruir piedra del pecado"] = {
335862,
},
["Bomba de larvas"] = {
335865,
335866,
335867,
335869,
335877,
336417,
344005,
},
["Machaque de piedra del pecado"] = {
335868,
},
["Elegía del ocaso"] = {
335875,
},
["Espolear roc"] = {
335876,
},
["Infestación aferradora"] = {
335881,
335882,
340648,
340649,
},
["¡Aletear!"] = {
335883,
},
["Regreso de Temel"] = {
335884,
},
["Armonía terránea"] = {
335886,
382020,
},
["Post Darkreach [DNT]"] = {
335887,
},
["Núcleo de marea primigenia"] = {
335889,
382045,
},
["Vuelo desde Alcance Oscuro"] = {
335890,
},
["Tótem de mareas de caminaespíritus"] = {
335891,
335892,
404522,
404523,
},
["Enfoque natural de Jonat"] = {
335893,
335894,
347815,
},
["Accionadores de lava primigenia"] = {
335895,
335896,
},
["Huesos de lobo de médico brujo"] = {
335897,
},
["Devoramensajeros"] = {
335898,
},
["Legado de la bruja de Escarcha"] = {
335899,
335901,
},
["Cancelar Atracción inexorable"] = {
335906,
},
["Plato principal"] = {
335908,
},
["Postre"] = {
335909,
},
["Remolino necrótico"] = {
335918,
},
["Moldearredes"] = {
335919,
},
["Reparar red de alma"] = {
335920,
},
["Vínculo de baba"] = {
335926,
},
["Pollo espiritual en la cabeza"] = {
335929,
},
["Sentencia afinada"] = {
335930,
},
["Pulso congelante"] = {
335938,
335955,
335956,
},
["Miembros congelados"] = {
335946,
},
["Expulsión devoradora"] = {
335954,
335968,
},
["Poder del Prelado"] = {
335958,
335959,
335961,
361409,
361667,
},
["Cancelar Alcance Oscuro"] = {
335964,
},
["Pústula burbujeante"] = {
335966,
},
["Melvin el Tímido"] = {
335969,
},
["Larva de piojo de peste"] = {
335972,
},
["Invocar Colisión de barricada"] = {
335973,
},
["Larva de piojo de cadáver"] = {
335974,
},
["Señal de coraje"] = {
335975,
},
["Larva hambrienta"] = {
335977,
},
["Espinazo avieso"] = {
335979,
},
["Espinazo"] = {
335980,
338057,
},
["Fiebre de peste"] = {
335982,
},
["Invocación de comevidas"] = {
335985,
},
["Encantar red de alma"] = {
335993,
},
["Champiocaso elástico"] = {
335994,
335995,
},
["Champimental brumoso"] = {
335996,
},
["Ira humeante"] = {
335997,
336000,
336004,
336007,
336008,
},
["Cólera de la Reina"] = {
336003,
336006,
},
["El penitente"] = {
336009,
336011,
},
["Eliminar batalla"] = {
336017,
},
["Micromante"] = {
336020,
},
["Aceite de invertebrado"] = {
336021,
},
["Palpo de fango"] = {
336022,
},
["Jefe 01 JR Cargar al punto de destino"] = {
336023,
},
["Uña"] = {
336024,
},
["Jefe 01 JR Derribar"] = {
336025,
},
["Champifiltro con pliegues"] = {
336026,
},
["Champisalvaje nervudo"] = {
336027,
},
["Champicardio pesado"] = {
336028,
},
["Mu'dud"] = {
336030,
338058,
},
["Zumbón alafétida"] = {
336031,
},
["Vómito descontrolado"] = {
336033,
},
["Seguimiento de misiones de Ispiron"] = {
336035,
},
["Colmimédula"] = {
336036,
},
["Alacortada inmaduro"] = {
336038,
},
["Alacortada truculento"] = {
336039,
1263383,
},
["Hinchazón por champicardio"] = {
336040,
},
["Carnerroc huesocosido"] = {
336041,
338052,
},
["Roc mortífero descomunal"] = {
336042,
},
["Vértigo por champimental"] = {
336043,
},
["Empacho de champisalvaje"] = {
336044,
},
["Carnerroc depredador"] = {
336045,
},
["Expulsión virulenta"] = {
336051,
336052,
336056,
},
["Destruir barricada"] = {
336053,
336634,
},
["Acechador del bosque"] = {
336054,
},
["Técnicas de supervivencia"] = {
336055,
},
["Poza virulenta"] = {
336057,
336134,
345630,
},
["Recuerdos arraigados"] = {
336059,
344931,
344932,
},
["Carga de babas"] = {
336061,
336090,
336105,
},
["Resurgimiento de lava de hablavientos"] = {
336063,
336065,
378268,
378269,
},
["Correocaso intrépido"] = {
336064,
},
["Claridad mental"] = {
336067,
},
["Nube reflectante"] = {
336069,
},
["A la bolsa"] = {
336073,
336260,
338472,
339618,
339680,
339746,
},
["Tener gormito en una bolsa"] = {
336092,
336109,
339620,
339621,
},
["Enséñame la pasta"] = {
336095,
336113,
336198,
},
["Emanaciones aturdidoras"] = {
336096,
},
["Bruma fatua capturada"] = {
336097,
},
["Matar abominación"] = {
336099,
336106,
},
["Marca de barricada"] = {
336100,
},
["Vaina de ánima inestable"] = {
336108,
},
["Embate de Alaoscura"] = {
336114,
336115,
},
["Ataque de polvo"] = {
336116,
},
["Potenciación ritual"] = {
336117,
336119,
1289191,
1289234,
1307171,
},
["Llevar glándula de gorm"] = {
336118,
},
["Gormonas"] = {
336123,
},
["Añadir"] = {
336124,
},
["He tenido un sueño: escena de cliente"] = {
336138,
},
["¡Ojo con los zapatos!"] = {
336140,
},
["Prisma de Pirosombra"] = {
336142,
336143,
},
["Pirosombra"] = {
336144,
384069,
},
["Paso tranquilo"] = {
336147,
343296,
},
["Estilo impecable"] = {
336150,
},
["MM activa"] = {
336152,
},
["Meter rana en mochila"] = {
336156,
},
["Reservas de Draka"] = {
336157,
},
["Transportador presto"] = {
336159,
},
["Servicio acelerado"] = {
336160,
},
["Niebla profunda"] = {
336177,
},
["Togas de colaborador"] = {
336178,
342094,
},
["Ráfaga de desesperación"] = {
336183,
},
["Ingredientes exquisitos"] = {
336184,
},
["¡Ñam, ñam, ñam!"] = {
336185,
},
["Presa solitaria"] = {
336190,
336258,
},
["Victoria imborrable"] = {
336191,
336642,
},
["Maestría de alma: artesanos"] = {
336194,
},
["Maestría de alma: arquitectos"] = {
336195,
},
["Maestría de alma: tejedores de ánima"] = {
336196,
},
["Maestría de alma: todos"] = {
336197,
},
["Erupción de basalto"] = {
336206,
},
["Trampa de los Especuladores"] = {
336208,
336209,
},
["Juramento de soldado"] = {
336210,
336212,
},
["Forma de duelo"] = {
336219,
336236,
},
["Seguidor: Aladichosa"] = {
336220,
},
["Seguidora: Hojanoche"] = {
336221,
},
["Golpe de duelista"] = {
336222,
},
["Seguidora: Karynmwylyann"] = {
336223,
},
["Seguidor: Chalkyth"] = {
336224,
},
["Seguidor: Lloth'wellyn"] = {
336226,
},
["Seguidora: Yira'lya"] = {
336227,
},
["Desesperación resonante"] = {
336228,
},
["Emanación"] = {
336230,
336240,
336244,
459015,
459016,
},
["Disparo de duelista"] = {
336234,
},
["Difundir chismorreos"] = {
336238,
},
["Sombra reconfortante"] = {
336239,
336808,
336885,
},
["Paladar refinado"] = {
336243,
},
["Muestra de aprecio"] = {
336245,
337470,
337471,
},
["Pisotón baboso"] = {
336246,
},
["El alma de la fiesta"] = {
336247,
},
["Seguimiento de misiones de Aladichosa"] = {
336248,
},
["Babas pegajosas"] = {
336252,
},
["Arrojar baba"] = {
336253,
468725,
},
["Expulsión de mugre"] = {
336255,
},
["Seguimiento de misiones de Hojanoche"] = {
336259,
},
["Seguimiento de misiones de Karynmwylyann"] = {
336261,
},
["Seguimiento de misiones de Chalkyth"] = {
336263,
},
["Seguimiento de misiones de Lloth'wellyn"] = {
336265,
},
["Concentración relámpago"] = {
336266,
336267,
336269,
373474,
373475,
},
["Ira desbordante"] = {
336270,
},
["Invocar orbe de teletransporte"] = {
336275,
},
["Inquina explosiva"] = {
336277,
336279,
},
["Recuperar recuerdos"] = {
336278,
},
["Colocar yelmo"] = {
336284,
},
["Señal de avance"] = {
336293,
350204,
},
["Grano de raíz de semilla silvestre"] = {
336307,
},
["Arañita sanguinaria"] = {
336311,
},
["Aparato armonioso"] = {
336314,
},
["Tormenta congelante"] = {
336316,
336318,
336319,
336321,
336380,
},
["Arañitas recién nacidas"] = {
336320,
},
["Tetera de la suerte de Moche"] = {
336325,
},
["Depositar ánima"] = {
336327,
336456,
336767,
345706,
347555,
360537,
360634,
},
["Succionar almas"] = {
336347,
336348,
418617,
},
["Energía de Fuego"] = {
336358,
374031,
},
["Invocar baba"] = {
336359,
373063,
383069,
384834,
437994,
438000,
},
["Invocar babas"] = {
336361,
405589,
405590,
},
["Regalo generoso"] = {
336362,
336378,
},
["Estimulante inestable"] = {
336369,
},
["Sombras cauterizantes"] = {
336370,
336373,
459990,
459992,
},
["Resistencia crítica"] = {
336371,
336372,
},
["Pegote ardiente"] = {
336374,
},
["Dar regalo generoso"] = {
336376,
},
["Negación del daño"] = {
336379,
},
["Estigia inestable"] = {
336383,
},
["Esfera de esencia sellada"] = {
336387,
},
["Peso de contrición"] = {
336388,
336404,
},
["Propagar chismes"] = {
336391,
336457,
},
["Invocar: carretilla"] = {
336403,
},
["Premonición de muerte"] = {
336409,
},
["Calidad"] = {
336411,
1264994,
1264995,
1265651,
1265652,
1265653,
1265654,
1265655,
1265656,
1265657,
1265658,
1265710,
1265711,
1265712,
},
["Chispa de la muerte"] = {
336412,
},
["La antorcha del desafío"] = {
336414,
},
["Encender la llama del desafío"] = {
336442,
},
["Cristalizar en masa"] = {
336448,
},
["Baluarte de Maldraxxus"] = {
336449,
336450,
336451,
357426,
357427,
357428,
},
["Furia interior"] = {
336452,
},
["Frío implacable"] = {
336460,
},
["Explosión de aceite de núcleo sombrío"] = {
336463,
},
["Escudo de luz palpitante"] = {
336465,
336850,
},
["Conversación de Garra helada"] = {
336468,
},
["Salto de los cielos"] = {
336470,
},
["Núcleo escalofriante"] = {
336472,
},
["Ambiente de la corte"] = {
336483,
336484,
},
["Ceniza de hueso de no-muerto"] = {
336485,
},
["Vela santificada"] = {
336489,
},
["Humor y tributo de los invitados"] = {
336490,
},
["Puntuación total"] = {
336491,
},
["Brote de Fuego seco"] = {
336492,
},
["Hoja caída prístina"] = {
336493,
},
["Destinos unidos"] = {
336496,
},
["Reflejo cristalino"] = {
336507,
336509,
},
["Crear botella"] = {
336511,
},
["Maleficio menor"] = {
336514,
336519,
},
["Tajo despiadado"] = {
336515,
},
["Hacha rúnica maldraxxi"] = {
336516,
},
["Prueba de aumento del 50% del daño/sanación críticos"] = {
336518,
},
["10% shadow bolt crit damage % modifier"] = {
336521,
},
["Propulsión helada"] = {
336522,
378433,
},
["Cancelar Maleficio menor"] = {
336525,
},
["Golpes calculados"] = {
336526,
},
["Ventaja: Espejo"] = {
336527,
},
["Ventaja: Muñecos de entrenamiento"] = {
336528,
},
["Ventaja: ventaja 18"] = {
336529,
},
["Ventaja: ventaja 19"] = {
336530,
},
["Ventaja: Resbaloso"] = {
336531,
},
["Ventaja: ventaja 21"] = {
336532,
},
["Visiones del sire Denathrius"] = {
336533,
},
["Ventaja: Sombrero de fiesta del heraldo de la fiesta"] = {
336534,
},
["Ventaja: ventaja 24"] = {
336535,
},
["Ventaja: ventaja 25"] = {
336536,
},
["Ventaja: ventaja 26"] = {
336537,
},
["Ventaja: ventaja 27"] = {
336538,
},
["Ventaja: ventaja 28"] = {
336539,
},
["Ventaja: ventaja 29"] = {
336540,
},
["Ventaja: ventaja 30"] = {
336541,
},
["Abrazo de las profundidades"] = {
336543,
},
["Traslado cronomágico"] = {
336545,
},
["Bastón rúnico maldraxxi"] = {
336546,
346551,
},
["Cristaplata santificada"] = {
336549,
},
["Hojarruna maldraxxi"] = {
336550,
},
["Conducto de ánima"] = {
336551,
336555,
},
["Mirada purificadora"] = {
336559,
336561,
},
["Chorro devorador"] = {
336560,
336599,
336631,
337492,
337494,
337495,
358116,
358117,
358118,
},
["Ánima abrasadora"] = {
336563,
},
["Martillo de purificación"] = {
336566,
},
["Aullido discordante"] = {
336567,
},
["Mordedura de hielo"] = {
336569,
},
["Inquina virtuosa"] = {
336578,
},
["Fragmentizo sotomarchito"] = {
336586,
336587,
},
["Fronda del heraldo"] = {
336588,
},
["Vigilia de la Guardia de la Reina"] = {
336592,
336595,
336791,
},
["Ofensiva coordinada"] = {
336598,
336602,
},
["Gritos perturbadores"] = {
336601,
},
["Desbloquear conducto"] = {
336604,
},
["Raíz ciernealmas"] = {
336606,
336608,
336609,
336610,
},
["Ballesta aterradora"] = {
336611,
},
["Correa de cuero desgastada"] = {
336612,
},
["Protección del invierno"] = {
336613,
382424,
},
["Ascua oscurecida"] = {
336615,
336619,
},
["Vínculo de Xuen"] = {
336616,
345690,
392986,
393058,
},
["Temporizador de la Corte de Ascuas"] = {
336617,
336620,
336622,
336623,
},
["Baluarte de lealtad"] = {
336618,
336621,
},
["Transportar bobina de hilo de Maldraxxus 9.0"] = {
336624,
},
["Escrito del vencido"] = {
336625,
},
["Tubería de baba"] = {
336626,
347552,
},
["Invocar bobina de hiloafilado"] = {
336627,
},
["Arma de asta eterna"] = {
336628,
336629,
},
["Aliento derribador"] = {
336632,
336637,
336638,
342330,
},
["Falla devoradora"] = {
336641,
336833,
336835,
336837,
337493,
337497,
358085,
358086,
358091,
358093,
358105,
440311,
440313,
440314,
440315,
440316,
440317,
454783,
},
["Sextante calibrado"] = {
336643,
},
["Invocar colisión de baluarte de esqueletos"] = {
336645,
},
["Nova de falla"] = {
336646,
336648,
336653,
336654,
},
["Sobresaltado"] = {
336649,
},
["Temor a la pérdida"] = {
336652,
},
["Prueba: Mortimer el Loco"] = {
336655,
},
["Salida de fénix renacido"] = {
336658,
},
["Orden: Desenfreno"] = {
336659,
},
["Un nuevo amigo"] = {
336665,
},
["Pisotón potente"] = {
336666,
336667,
336668,
336669,
},
["Prueba: Athanos"] = {
336675,
},
["Tetera formal"] = {
336676,
336689,
},
["Té formal de Stefan"] = {
336681,
},
["Aprender Forma de alma"] = {
336692,
},
["Estandarte de desafío"] = {
336694,
},
["Adiestrado"] = {
336695,
340344,
},
["ReverseCast: Challenge (JDA)"] = {
336696,
336698,
340347,
},
["Duelo informal"] = {
336697,
},
["Invocar reptadores"] = {
336709,
},
["Residuo repugnante"] = {
336710,
336712,
336713,
336715,
341242,
},
["Alijo de ánima peligrosa"] = {
336711,
},
["Poción de fortificación"] = {
336714,
},
["Placa ósea llameante"] = {
336716,
},
["Libro de rituales"] = {
336717,
336718,
336719,
},
["Ritual de debilidad"] = {
336720,
},
["Ritual de descomposición"] = {
336721,
376474,
422538,
423198,
436844,
},
["Ritual del destino"] = {
336722,
},
["Flecha imbuida"] = {
336728,
336729,
},
["Equilibrio elemental"] = {
336730,
336731,
336732,
336733,
347348,
347349,
378271,
378272,
378273,
378274,
378275,
378277,
},
["Perdición ígnea del Rompecielos"] = {
336734,
378310,
},
["Elementos muy arraigados"] = {
336738,
378270,
},
["Recordatorio ancestral"] = {
336741,
},
["Aparato atrapador de Nesingwary"] = {
336743,
336744,
378759,
378761,
},
["Campana elisia silenciosa"] = {
336750,
},
["Cosmético fantasmal"] = {
336751,
425486,
431487,
1263251,
},
["Lanza salvaje"] = {
336753,
336754,
},
["Vincular manifestación"] = {
336756,
},
["Restauración enfurecida"] = {
336757,
},
["Caparazón desestabilizado"] = {
336758,
337258,
},
["Bastón zarzal"] = {
336760,
},
["Toque de angustia"] = {
336763,
},
["Vínculo de jade"] = {
336773,
388031,
},
["Oleada derribadora"] = {
336777,
},
["Llave de portavoz de la muerte"] = {
336784,
},
["Lanzamiento de hormigueadora de cadáveres al jugador"] = {
336790,
},
["Quitarla"] = {
336795,
},
["Corriente inmovilizadora"] = {
336796,
336797,
336799,
},
["Taxi a la cima"] = {
336800,
342640,
},
["Falla infestadora"] = {
336801,
},
["Mordedura hueca"] = {
336803,
355214,
},
["Eyección inestable"] = {
336804,
1236932,
1236933,
1237072,
1237074,
1243618,
},
["Garras andrajosas"] = {
336810,
},
["Embate atiborrado"] = {
336811,
},
["Niebla rutilante"] = {
336812,
388020,
},
["Equipo dañado"] = {
336814,
},
["Orden temible"] = {
336819,
378743,
},
["Liberar almas"] = {
336820,
348836,
348837,
348838,
348839,
348840,
348841,
348842,
348843,
348844,
348845,
348846,
348847,
348848,
357219,
357220,
357221,
1271067,
1271075,
},
["Cascada infernal"] = {
336821,
336832,
},
["Picadura de cobra de despiertallamas"] = {
336822,
336826,
},
["Machaque debilitador"] = {
336834,
1236957,
},
["Hambre letal"] = {
336838,
},
["Llama de batalla"] = {
336841,
346746,
},
["Fisuras viles"] = {
336842,
336843,
344858,
344860,
344861,
344863,
},
["Colmillos penetrantes de acecharrylaks"] = {
336844,
336845,
},
["Imagen conjurada"] = {
336846,
},
["Poder de arqueología 9.0"] = {
336848,
},
["Enfoque auténtico de Garra de Águila"] = {
336849,
336851,
389449,
389450,
},
["Llama maestra"] = {
336852,
},
["Ingredientes reconstituyentes"] = {
336853,
336874,
},
["Colapso devorador"] = {
336854,
337496,
345636,
},
["Armamento vil"] = {
336857,
336859,
1263935,
1263938,
},
["Espía poseído"] = {
336860,
},
["Núcleo de abominación palpitante"] = {
336864,
336865,
336871,
},
["Enfoque de ascuas"] = {
336866,
},
["Artimaña de acechador de serpientes"] = {
336870,
378888,
},
["Prodigio Arcano"] = {
336873,
},
["Secretos de la vigilia insomne"] = {
336878,
336892,
},
["Entumecimiento persistente"] = {
336884,
336887,
},
["Precisión abisal"] = {
336886,
336889,
383782,
383783,
},
["Conjuro de quiebravoluntades"] = {
336888,
},
["Giro mareante"] = {
336890,
336891,
},
["Caos aterrorizador"] = {
336893,
},
["Gemelos de la sacerdotisa del sol"] = {
336897,
373466,
},
["Marca del francotirador"] = {
336898,
},
["Ataques desconcertantes de acecharrylaks"] = {
336901,
},
["Inyectores de veneno latente"] = {
336902,
336903,
336904,
},
["Chelra Muro de Hojas"] = {
336905,
336906,
},
["Fragmentos de hueso de carnicero"] = {
336907,
336908,
347827,
},
["Edificio: poza de dragadores"] = {
336912,
},
["Edificio: caseta de vigilancia"] = {
336913,
347294,
},
["Personal: decoradores dragadores"] = {
336914,
},
["Personal: tramoyistas"] = {
336916,
},
["Personal: embajador"] = {
336918,
336937,
339146,
339147,
},
["Personal: camareros"] = {
336925,
},
["Personal: porteros"] = {
336932,
},
["Volcán activo"] = {
336955,
336956,
337156,
337188,
337196,
337198,
337199,
338289,
},
["Volcanes inactivos"] = {
336957,
},
["Volcán inactivo"] = {
336958,
},
["Flema de ascuas"] = {
336964,
},
["Místico de ánima"] = {
336966,
336968,
337009,
337013,
337269,
341643,
345655,
345656,
345658,
345659,
345660,
345661,
},
["Desde las cenizas"] = {
336967,
336969,
342344,
369897,
369898,
369901,
377927,
377928,
377929,
377930,
377931,
377932,
410740,
410743,
1249722,
1249723,
1249724,
},
["Trampa cegadora"] = {
336971,
336975,
336991,
},
["Chirridos sobrenaturales"] = {
336972,
346652,
},
["Suelos de hielo"] = {
336973,
},
["Locura estridente"] = {
336974,
},
["Ventaja: recibidores"] = {
336980,
},
["Ventaja: aperitivos"] = {
336981,
},
["Ventaja: Cata de ánima"] = {
336982,
},
["Ventaja: sillas cómodas"] = {
336983,
},
["Provocar dolor"] = {
336984,
},
["Mejora: lista de invitados"] = {
336986,
336987,
336988,
},
["Ánima expuesta"] = {
336990,
},
["Disciplina de la arboleda"] = {
336992,
},
["Obsequio del exánime"] = {
336999,
},
["Agarre de poder"] = {
337006,
337679,
337711,
341713,
},
["Letargo de la Soñadora"] = {
337014,
},
["Semilla de ánima"] = {
337015,
337024,
337175,
344447,
},
["Subir a vehículo Twigin"] = {
337019,
},
["Lluvia oscura"] = {
337021,
337026,
337027,
337028,
337029,
},
["Corpecado"] = {
337031,
},
["Vórtice de ánima"] = {
337036,
337115,
337118,
341649,
344443,
},
["Obtener conocimiento"] = {
337039,
},
["Conocimiento de ritualista"] = {
337041,
},
["Transformación de espinas"] = {
337042,
},
["Reliquia de sinergia demoníaca"] = {
337057,
337060,
},
["Ira de los Ascendidos"] = {
337058,
},
["Facultad de clase venthyr"] = {
337059,
},
["Bloqueo de acceso al área"] = {
337062,
},
["Salva de descarga cinérea"] = {
337063,
},
["Voz olvidada"] = {
337064,
},
["Extirpación"] = {
337071,
},
["Salva de sombramuerte"] = {
337072,
},
["Buscar jugadores vivos"] = {
337075,
},
["Favor de Mikanikos"] = {
337076,
},
["Estima de Mikanikos"] = {
337077,
},
["Transferencia presta"] = {
337078,
337079,
},
["Bendición de Mikanikos"] = {
337080,
},
["Resonancia envolvente"] = {
337082,
},
["Técnica de voltereta"] = {
337084,
},
["Decreto: Bendición de Mikanikos"] = {
337086,
},
["Malicia succionada"] = {
337087,
337090,
},
["Decreto: Estima de Mikanikos"] = {
337088,
},
["Decreto: Favor de Mikanikos"] = {
337089,
},
["Favor de Bayalunar"] = {
337091,
},
["Estima de Bayalunar"] = {
337092,
},
["Color"] = {
337093,
},
["Bendición de Bayalunar"] = {
337095,
},
["Reanimación del sol naciente"] = {
337099,
337101,
},
["Réquiem sobrecogedor"] = {
337102,
337109,
337112,
337121,
},
["Decreto: Bendición de Bayalunar"] = {
337103,
},
["Decreto: Estima de Bayalunar"] = {
337104,
},
["Decreto: Favor de Bayalunar"] = {
337105,
},
["Agonía perpetua de Azj'Aqir"] = {
337106,
},
["Salva de descarga aterradora"] = {
337110,
},
["Tormenta de ánima"] = {
337116,
337117,
362132,
362135,
364868,
365180,
365181,
365191,
366232,
366233,
366234,
},
["Brebaje escaldante"] = {
337119,
383698,
},
["Cólera maléfica"] = {
337122,
337125,
387013,
387014,
},
["Criocongelación"] = {
337123,
382292,
},
["Crear nota"] = {
337127,
},
["Nuevo recluta"] = {
337129,
342978,
343512,
343515,
},
["Sombramuertes"] = {
337131,
},
["Prueba: Echthra"] = {
337133,
},
["Efervescencia celestial"] = {
337134,
},
["Potencial implosivo"] = {
337135,
337139,
},
["Energía desviada"] = {
337136,
337137,
382270,
382272,
},
["Llamada aterradora de inquisidor macabro"] = {
337141,
337142,
342997,
},
["Amuleto de Eurydea"] = {
337143,
337150,
},
["Favor de la condesa"] = {
337145,
},
["Fuerzas de la Pesadilla astada"] = {
337146,
},
["Estima de la condesa"] = {
337147,
},
["Bendición de la condesa"] = {
337148,
},
["Daga en la oscuridad"] = {
337149,
},
["Decreto: Bendición de la condesa"] = {
337151,
},
["Decreto: Estima de la condesa"] = {
337152,
},
["Decreto: Favor de la condesa"] = {
337153,
},
["Enfoque desconcertante"] = {
337154,
337155,
384042,
384043,
},
["Canción pesarosa"] = {
337157,
},
["Núcleo llameante de araña corpulenta"] = {
337159,
337161,
},
["Profundidades de demencia"] = {
337162,
383922,
},
["Invocar mesa de costurero"] = {
337165,
},
["Cenizas de Azj'Aqir"] = {
337166,
},
["Locura de Azj'Aqir"] = {
337169,
337170,
387400,
387409,
387413,
387414,
},
["Contenedor de voluntad oscura"] = {
337173,
},
["Soy un pájaro"] = {
337179,
1231331,
},
["Cancelar Soy un pájaro"] = {
337181,
},
["Facultad de clase kyriana"] = {
337187,
},
["Dolor interminable"] = {
337189,
},
["Facultad de clase de necroseñor"] = {
337190,
},
["Facultad de clase de sílfide nocturna"] = {
337191,
},
["Marca de los magi"] = {
337192,
},
["Leyenda de la grulla"] = {
337201,
},
["Brote Arcano"] = {
337202,
},
["Lanza de destierro"] = {
337207,
},
["Acometida de magma"] = {
337211,
337277,
},
["Pacificación parasitaria"] = {
337220,
337235,
},
["Invocar alma semienterrada"] = {
337222,
},
["Acrecentamiento de llamas"] = {
337224,
},
["Susurro de Yu'lon"] = {
337225,
337267,
337268,
388038,
388040,
388044,
},
["Agonía retorcida"] = {
337227,
},
["Cercenar vitalidad"] = {
337238,
},
["Artificio del archimago"] = {
337240,
337244,
},
["Chi fortalecedor"] = {
337241,
337242,
387765,
387766,
},
["Bloqueador de hielo"] = {
337248,
342056,
},
["Incapacidad parasitaria"] = {
337249,
337251,
},
["Zancada evasiva"] = {
337250,
343764,
},
["Dominio parasitario"] = {
337253,
337255,
},
["Estatua de la Legión Pétrea (masculina)"] = {
337256,
},
["Tempestad del Iluminado"] = {
337257,
383396,
383427,
423591,
},
["Caminar con el buey"] = {
337264,
387219,
},
["Ascuas de las vestiduras diabólicas"] = {
337272,
},
["Conjuro de presteza"] = {
337275,
337278,
382293,
382294,
},
["Añadir comprobación"] = {
337283,
},
["Golpear con claridad"] = {
337286,
},
["Último barril de Cerveza de Trueno"] = {
337288,
383707,
},
["Vertido poderoso"] = {
337290,
337994,
},
["Condensador del último emperador"] = {
337292,
392989,
1248213,
},
["Barrera de tempestad"] = {
337293,
337299,
382289,
382290,
},
["Lúpulo de médula"] = {
337295,
392987,
},
["Toque letal"] = {
337296,
394123,
450832,
},
["Deleite del invocador"] = {
337298,
338321,
},
["Reflejos imbuidos"] = {
337301,
},
["Desprecio sañoso"] = {
337302,
383885,
},
["Senda de las sílfides"] = {
337303,
},
["Añublo necrótico"] = {
337307,
337308,
337309,
337311,
337312,
337316,
337318,
337321,
},
["Ráfaga de proteínas de gorm"] = {
337317,
},
["Bandeja de quiche de gorm"] = {
337319,
},
["Tácticas magistrales"] = {
337322,
337323,
337324,
},
["Fluorescencia"] = {
337327,
},
["Baba irradiada"] = {
337328,
},
["Baba hiperreactiva"] = {
337329,
343566,
343567,
343572,
343576,
},
["Efecto de círculo"] = {
337330,
338839,
},
["Cancelar Efecto de círculo"] = {
337331,
},
["Palma del tigre impetuosa"] = {
337332,
393049,
},
["Ira entrópica"] = {
337333,
},
["Trecho Celestial de Keefer"] = {
337334,
337340,
344021,
358759,
},
["Agotamiento del Trecho Celestial"] = {
337341,
},
["Deflagración de chi"] = {
337342,
393056,
},
["Enfoque confuso"] = {
337343,
337476,
},
["Descarga de místico"] = {
337344,
},
["Vapuleo triple"] = {
337349,
},
["Red hexagonal"] = {
337355,
},
["Aborrecimiento"] = {
337357,
},
["Prueba: Kalisthene"] = {
337360,
},
["Astilla de muerte"] = {
337362,
337364,
337369,
337480,
339350,
339352,
339354,
339355,
342665,
},
["Docilidad"] = {
337363,
348242,
},
["Núcleo de centurión inerte"] = {
337367,
},
["Faedro fundido"] = {
337374,
},
["Cargar unidad"] = {
337376,
},
["Hada intensa"] = {
337378,
},
["Hada marchita"] = {
337379,
},
["Aprender Modelar carne"] = {
337388,
},
["Ver usurpadora Simona en Torre Muroscuro"] = {
337390,
},
["Fisuras de almas"] = {
337397,
344781,
344856,
},
["Vida"] = {
337402,
},
["Abrazo de florecimiento Drust"] = {
337405,
},
["Aliento de exterminador"] = {
337414,
},
["Rabia rajasombras"] = {
337419,
},
["Guía reclutado"] = {
337421,
},
["Azote rajasombras"] = {
337422,
},
["Evaluar red"] = {
337425,
337572,
337573,
337574,
340865,
},
["Puntas de flecha sin pulir"] = {
337426,
},
["Fardo de puntas de flecha de acechador"] = {
337427,
},
["Rescatar a cautivos"] = {
337442,
},
["Jefe atrapado"] = {
337443,
},
["Devorar flor"] = {
337457,
},
["Invocar: recolector de charco mugroso"] = {
337461,
},
["Efecto de materialización"] = {
337464,
},
["Conversación de Lanza destrozadora 01"] = {
337468,
},
["Conversación de Lanza destrozadora 02"] = {
337469,
},
["Lágrima de la mañana"] = {
337473,
337992,
337993,
387991,
387994,
387995,
},
["Erupción de granito"] = {
337474,
428703,
428706,
428709,
},
["X'anshi, retorno del arzobispo Benedictus"] = {
337477,
},
["Brotes astillosos"] = {
337478,
337479,
339349,
},
["Equipo de batalla de Xuen"] = {
337481,
392993,
},
["Ignición de jade"] = {
337483,
392979,
},
["Réquiem de Orofea"] = {
337485,
337486,
},
["Prueba: Azaruux"] = {
337488,
},
["Embate aniquilador"] = {
337491,
},
["Solicitar parada"] = {
337499,
},
["Palo en la rueda"] = {
337500,
},
["Angustia colectiva"] = {
337504,
390152,
},
["Cata de granos"] = {
337505,
352295,
},
["Provisión de ánima explosiva"] = {
337508,
},
["Pinchazo sanguino"] = {
337510,
},
["Destello de luz de ascuas"] = {
337511,
},
["Farol de luz de ascuas"] = {
337512,
},
["Tormenta de papiros"] = {
337513,
337530,
337531,
},
["Fuego perpetuo"] = {
337516,
},
["Farol de llama perpetua"] = {
337517,
435473,
},
["Grito de vigía"] = {
337520,
},
["Potenciación de semigigante"] = {
337532,
345871,
},
["Favor de miradaoscura"] = {
337534,
389708,
391345,
},
["Sombrero de copa elegante"] = {
337535,
},
["Bandera de forajido"] = {
337540,
},
["Fortificación de llama vil"] = {
337545,
337546,
389705,
393009,
},
["Muñeco de confianza"] = {
337554,
},
["Muñeco rosa"] = {
337555,
},
["Ira fundida"] = {
337557,
},
["Génesisazotador"] = {
337559,
337560,
337562,
344784,
},
["Hojas caóticas"] = {
337567,
408122,
},
["Poderío de Shaohao"] = {
337570,
},
["Energía chi"] = {
337571,
393057,
},
["Hada nueva"] = {
337575,
342612,
342613,
345434,
345685,
},
["Custodia de hadas"] = {
337582,
},
["El resguardo de piedra"] = {
337585,
337590,
347962,
347963,
357524,
357525,
},
["El dechado demente"] = {
337594,
},
["Lamento de pesadilla"] = {
337598,
337635,
337640,
339367,
},
["Devoción de Uther"] = {
337600,
},
["Bomba de Ansid"] = {
337604,
},
["Explosivo de Ansid"] = {
337605,
},
["Carga armada"] = {
337606,
},
["Aficionado al ánima"] = {
337607,
},
["Carga de demolición"] = {
337610,
},
["Consecuencias ineludibles"] = {
337612,
337816,
1234963,
},
["Aullador errático"] = {
337613,
348027,
356914,
},
["Aullido errático"] = {
337614,
348029,
356915,
},
["Cópiame"] = {
337615,
345348,
345386,
},
["Filacteria del dolor"] = {
337618,
},
["Escudo kyriano pulido"] = {
337619,
},
["Forma inestable"] = {
337620,
337622,
347980,
347981,
378965,
1277301,
},
["Escudo kyriano deslustrado"] = {
337621,
},
["Escudo kyriano reforjado"] = {
337626,
},
["Poder: dolor"] = {
337627,
337692,
},
["Filacteria del sufrimiento"] = {
337628,
},
["Poder: sufrimiento"] = {
337630,
337693,
},
["Filacteria de la muerte"] = {
337632,
},
["Poder: muerte"] = {
337634,
337695,
},
["Filacteria de la destrucción"] = {
337636,
},
["Poder: destrucción"] = {
337637,
337696,
},
["Ímpetu de vanguardia"] = {
337638,
345046,
383314,
403081,
416869,
},
["Suerte de Finnan"] = {
337639,
},
["Apoyo inestable"] = {
337643,
344502,
},
["Polvo de hueso frágil"] = {
337645,
337646,
},
["Penumbra sobrecogedora"] = {
337648,
},
["Descarga necrótica superior"] = {
337649,
342867,
},
["Palabra de sufrimiento"] = {
337650,
},
["Generación de energía"] = {
337652,
},
["Temple de tirnenn"] = {
337654,
},
["La quinta calavera"] = {
337657,
337658,
352065,
352067,
357839,
357840,
357841,
},
["¡Tormenta de huesos!"] = {
337659,
},
["Imagen traslúcida"] = {
337661,
337662,
373446,
373447,
},
["Destrucción terminal"] = {
337664,
},
["Expuesto al peligro"] = {
337666,
344742,
},
["Ejecución inevitable"] = {
337677,
},
["Moverse con gracia"] = {
337678,
343988,
390620,
},
["Sentencia del magistrado"] = {
337681,
337682,
},
["Núcleo vil errático"] = {
337685,
},
["Rebote fragmentado"] = {
337686,
},
["Teletransporte: nivel superior"] = {
337688,
},
["Teletransporte: nivel inferior"] = {
337689,
},
["Subyugar presa"] = {
337690,
337691,
},
["Contrato de mayordomo"] = {
337694,
},
["Temple helado"] = {
337704,
},
["Diálogo de Yero"] = {
337706,
},
["Alma caritativa"] = {
337715,
337716,
373452,
373453,
},
["Colmillo buscacorazones"] = {
337719,
337720,
337721,
348048,
348049,
348050,
},
["Expulsión cargada"] = {
337726,
359313,
},
["Amuleto de laceración de Kerim"] = {
337728,
},
["Laceración de Kerim"] = {
337729,
},
["Orbe ionizado"] = {
337730,
},
["Abanico de desolación"] = {
337734,
337735,
337758,
337769,
337776,
337975,
341868,
341869,
341870,
341901,
342142,
346723,
346724,
346725,
},
["Cólera pétrea"] = {
337738,
},
["Combo de rompepiedra"] = {
337739,
339645,
},
["Subir a vehículo de Twigin"] = {
337740,
337895,
},
["Inundación vil"] = {
337742,
337743,
337744,
1286461,
1286464,
1290893,
},
["Azufre ígneo"] = {
337745,
337753,
337755,
337756,
337760,
337761,
345154,
},
["Inspiración de la Luz"] = {
337748,
337749,
373450,
},
["Cebo de fantasmagorías fracturado"] = {
337750,
},
["Domesticar al alacortada"] = {
337752,
},
["Poder para el prójimo"] = {
337762,
},
["Caparazón reforzado"] = {
337764,
},
["Revestimiento de cebo reforzado"] = {
337765,
},
["Talismán de presura"] = {
337766,
337794,
338384,
},
["Ráfaga de fragmentos de luz"] = {
337768,
},
["Estado visual de desviador de ánima"] = {
337771,
337772,
337773,
337774,
},
["Inflorescencia de La Fuente del Sol"] = {
337777,
392907,
398901,
},
["Convertirse en kyriano"] = {
337779,
360992,
},
["Convertirse en necroseñor"] = {
337781,
361033,
},
["Convertirse en venthyr"] = {
337782,
345715,
361039,
},
["Convertirse en sílfide nocturna"] = {
337784,
361041,
},
["Transformación del dolor"] = {
337786,
337787,
372991,
372994,
},
["Sombra liberada"] = {
337789,
},
["Exaltación"] = {
337790,
373042,
},
["Afeitado apurado"] = {
337791,
},
["Cabeza peluda"] = {
337792,
},
["Fuente de almas"] = {
337793,
},
["Hacia atrás con brillantina"] = {
337795,
},
["Pinchitos"] = {
337796,
},
["Con la gorra"] = {
337797,
},
["A pecho descubierto"] = {
337798,
},
["Efectos de acechador de Moraa"] = {
337799,
},
["Camisa de manga corta"] = {
337800,
},
["Camisa de manga larga"] = {
337801,
},
["Tinte negro"] = {
337802,
},
["Tinte azul"] = {
337803,
},
["Tinte verde"] = {
337804,
},
["Tinte rojo"] = {
337805,
},
["Tinte de pigmento azul"] = {
337806,
},
["Tinte de pigmento verde"] = {
337807,
},
["Tinte de pigmento morado"] = {
337808,
},
["Tinte de pigmento rojo"] = {
337810,
},
["Espíritu duradero"] = {
337811,
},
["Quiebrasombras, Alba del Sol"] = {
337812,
337815,
},
["Cuadrante norte"] = {
337813,
},
["Cuadrante este"] = {
337814,
},
["Cuadrante sur"] = {
337817,
},
["Cuadrante oeste"] = {
337818,
},
["Conjurar sombra"] = {
337820,
337821,
},
["Frío acelerado"] = {
337822,
},
["Temeroso y asustado"] = {
337827,
},
["Sigilo grabado de vengador sagrado"] = {
337831,
},
["Quitárselos de encima"] = {
337832,
},
["Esto podría funcionar"] = {
337833,
},
["Establecer mapa de piedra angular: Estela Necrótica"] = {
337836,
},
["Agarrarse fuerte"] = {
337837,
},
["Sagrario del protector candente"] = {
337838,
},
["Establecer mapa de piedra angular: Bajapeste"] = {
337839,
},
["Establecer mapa de piedra angular: Nieblas de Tirna Scithe"] = {
337840,
},
["Establecer mapa de piedra angular: Salas de la Expiación"] = {
337841,
},
["Establecer mapa de piedra angular: Agujas de Ascensión"] = {
337843,
},
["Establecer mapa de piedra angular: Teatro del Dolor"] = {
337844,
},
["Establecer mapa de piedra angular: El Otro Lado"] = {
337845,
},
["Establecer mapa de piedra angular: Cavernas Sanguinas"] = {
337846,
},
["Baluarte de furia recta"] = {
337847,
337848,
386652,
386653,
},
["Reino de los reyes eternos"] = {
337850,
},
["Reino de los antiguos reyes"] = {
337852,
},
["Cuadrante central"] = {
337860,
},
["Preparar cuadrantes"] = {
337861,
},
["Estratagema de flanqueo"] = {
337862,
337864,
337866,
338156,
},
["Piroestallido desatado"] = {
337865,
343025,
},
["Dispositivo de control"] = {
337868,
337882,
338014,
343350,
},
["Invocar a Darion"] = {
337870,
},
["Misión del mundo de dragador completada"] = {
337873,
},
["Enfoque entrópico"] = {
337874,
337876,
},
["Aniquilador del Vacío"] = {
337875,
},
["Aplicando \"Arma secreta\""] = {
337877,
},
["Estado de flujo de combate"] = {
337883,
},
["Activando medidas de control"] = {
337885,
},
["Penitencia presta"] = {
337891,
372997,
},
["Corte y cornada"] = {
337893,
337894,
},
["Animado de estigia"] = {
337896,
},
["Cargado de estigia"] = {
337897,
},
["Existencia fugaz"] = {
337899,
337904,
346489,
346492,
},
["Cicatriz del Vacío"] = {
337900,
},
["Portal de los Especuladores"] = {
337905,
},
["Estratagema de formación apretada"] = {
337907,
337910,
337911,
338153,
},
["Zombificación mejorada"] = {
337912,
},
["Alivio enfocado"] = {
337914,
337939,
372354,
372355,
},
["Invocar sujeto de pruebas"] = {
337915,
},
["Penumbra inestable"] = {
337918,
337919,
337920,
337922,
},
["Mataciones"] = {
337921,
338056,
},
["Glándula ácida potente"] = {
337927,
337928,
348025,
348026,
355602,
355603,
},
["AVISO: Control inestable"] = {
337931,
},
["Golpe erradicador"] = {
337934,
337936,
},
["Forma torpe"] = {
337938,
337940,
337942,
348043,
348044,
348045,
},
["Vuelo al Tremaculum"] = {
337944,
344167,
},
["Palabras resonantes"] = {
337947,
337948,
372309,
372313,
},
["Hambre de carne"] = {
337952,
},
["Recuperación mental"] = {
337954,
337956,
},
["Vuelo a las Madrigueras de las Bestias"] = {
337962,
},
["Protección astral"] = {
337964,
},
["Ascensión valiente"] = {
337966,
},
["Haz de hiperluz"] = {
337967,
346639,
},
["Huesos endurecidos"] = {
337972,
337973,
},
["Aguas refrescantes"] = {
337974,
378211,
393905,
},
["Invocar natopiedra"] = {
337977,
},
["Transfusión degenerativa"] = {
337979,
},
["Abrazar la muerte"] = {
337980,
},
["Acrecentamiento vital"] = {
337981,
337984,
},
["Ritual de carne"] = {
337987,
},
["Siemprescarcha"] = {
337988,
337989,
376938,
376974,
},
["Red de vuelo"] = {
337990,
},
["Cólera desbordante"] = {
337995,
},
["Ira explosiva"] = {
337996,
337997,
413584,
},
["Sigilo de Xennir"] = {
338006,
},
["Oleada de magma"] = {
338008,
338010,
338020,
1258475,
},
["Rayo absorbente"] = {
338016,
},
["Deriva chispeante"] = {
338017,
338112,
338114,
},
["Protección solitaria"] = {
338018,
},
["Invocar a Bron"] = {
338021,
338132,
},
["Polvo de polilla irritante"] = {
338023,
338024,
338027,
},
["Alacapa centelleante"] = {
338029,
},
["Flecha de humo"] = {
338031,
338032,
},
["Zarpas atronadoras"] = {
338033,
338036,
378075,
378076,
},
["Meditación solitaria"] = {
338035,
},
["Cuerpo de ensamblaje: \"Phillip el Férreo\""] = {
338037,
},
["Velo brumoso"] = {
338038,
},
["Cuerpo de ensamblaje: \"Guillotina\""] = {
338039,
},
["Cuerpo de ensamblaje: \"Sabrina\""] = {
338040,
},
["Espíritu solitario"] = {
338041,
},
["Oleada totémica"] = {
338042,
381867,
},
["Cuerpo de ensamblaje: \"Naxx\""] = {
338043,
},
["Luz de semilla de ánima"] = {
338045,
},
["Ataduras de bienestar"] = {
338046,
342173,
},
["Llevar semilla de ánima"] = {
338047,
},
["Resonancia espiritual"] = {
338048,
},
["Incineración virulenta"] = {
338049,
},
["Orden de celador"] = {
338051,
338053,
},
["Maleficio entorpecedor"] = {
338054,
338055,
},
["Bolsa de golosinas de Twigin"] = {
338059,
},
["Figurilla de carnepétrea"] = {
338062,
338065,
338066,
347982,
347983,
347984,
},
["Llamar al general Draven"] = {
338067,
338068,
338083,
338084,
338086,
347696,
},
["Uña destrozada de Gruul"] = {
338072,
338076,
},
["Duda concentrada"] = {
338080,
},
["Conversación de llamar al general Draven"] = {
338087,
},
["Viento fugaz"] = {
338089,
338093,
},
["Cuchilla pesada endurecida"] = {
338090,
},
["Cuchilla pesada blanda"] = {
338091,
},
["Esposas de orgullo"] = {
338094,
},
["Cadenas de esposas templadas"] = {
338095,
},
["Cadenas de esposas ligeras"] = {
338096,
},
["Grilletes de amarre"] = {
338097,
},
["Tarta de manzana de Arden"] = {
338100,
},
["Corteza de torta de avena"] = {
338101,
},
["Manzanas de Arden troceadas"] = {
338102,
},
["Inmune a Distraer"] = {
338104,
},
["Estofado de administrador"] = {
338105,
},
["Caldo de huesos de rumiante"] = {
338106,
},
["Verduras en dados"] = {
338107,
},
["Sirviente de añublo"] = {
338109,
},
["Cecina de araña"] = {
338110,
},
["Carne de araña gruesa"] = {
338113,
},
["Salsa de ascuas"] = {
338115,
},
["Brocheta de carne"] = {
338116,
},
["Chuletas chamuscadas"] = {
338117,
},
["Electrocutador de bichos"] = {
338119,
},
["Lanza de puntería fina"] = {
338121,
},
["Cristal irrompible"] = {
338123,
},
["Marca de llama perpetua"] = {
338125,
},
["Potencia baja"] = {
338134,
},
["Ritual de traslado de alma"] = {
338135,
338136,
338143,
},
["Mustia"] = {
338137,
},
["Pasiones carbonizadas"] = {
338138,
338140,
338141,
347687,
347688,
386954,
386956,
386959,
386963,
386965,
},
["Potenciación solitaria"] = {
338142,
},
["En área de vehículo"] = {
338149,
},
["¡Aviso!"] = {
338151,
},
["Lluvia de rubíes"] = {
338159,
338163,
338165,
338166,
},
["Asco"] = {
338183,
},
["Poción de reposo invernal"] = {
338190,
},
["Sueño líquido"] = {
338191,
},
["Raíz de sueño en polvo"] = {
338192,
},
["Frasco de disciplina medida"] = {
338194,
},
["Resolución destilada"] = {
338195,
},
["Flor de brisa pulverizada"] = {
338196,
},
["Jarabe de fuerza grotesca"] = {
338198,
},
["Aceite brutal"] = {
338199,
},
["Huesos machacados"] = {
338200,
},
["Elixir de humildad"] = {
338202,
},
["Sumisión refinada"] = {
338203,
},
["Zumo de gujaespino"] = {
338204,
},
["Poción de salud"] = {
338207,
388620,
},
["Runa de los Elegidos"] = {
338208,
338209,
338211,
},
["Batería energizada"] = {
338210,
},
["Cable eléctrico"] = {
338212,
},
["Martillo de poder"] = {
338213,
},
["Ensamblaje de pistones"] = {
338214,
},
["Tornillos endurecidos"] = {
338216,
},
["Lanzador de estacas de hueso"] = {
338217,
},
["Tubo de oxxeína reforzado con hueso"] = {
338218,
},
["Puñado de tornillos de oxxeína"] = {
338219,
},
["Pistola de duelista"] = {
338220,
},
["Cañón de sinvyr"] = {
338222,
},
["Mecanismo de activación de sinvyr"] = {
338223,
},
["Tomar el trono"] = {
338224,
},
["Cantoral del sosiego"] = {
338225,
},
["Pergamino de versos tranquilizadores"] = {
338226,
},
["Tinta de baya de Arden"] = {
338227,
},
["Invocación del deber"] = {
338228,
},
["Poema sobre el deber"] = {
338229,
},
["Tinta opalescente"] = {
338230,
},
["Letanía de poderío"] = {
338231,
},
["Pergamino de fuerza implacable"] = {
338232,
},
["Tinta necrótica"] = {
338233,
},
["Catálogo de pecados"] = {
338234,
},
["Pergamino de escarmiento"] = {
338235,
},
["Tinta de orgullo"] = {
338236,
},
["Tensiones elevadas"] = {
338237,
},
["Broche con incrustaciones de gemas"] = {
338238,
},
["Sortija de faedro grabada"] = {
338239,
},
["Gemas pulidas"] = {
338240,
},
["Collar de kyranita reluciente"] = {
338241,
},
["Colgante de kyranita"] = {
338242,
},
["Alambre de solenio"] = {
338243,
},
["Anillo de cristal grabado"] = {
338244,
},
["Cristal hueco"] = {
338245,
},
["Cristal facetado"] = {
338246,
},
["Gargantilla siniestra"] = {
338247,
},
["Adorno luminoso"] = {
338248,
},
["Cadena de sinvyr fina"] = {
338249,
},
["Cuero de venado rúnico teñido"] = {
338253,
},
["Correa de cuero de venado rúnico"] = {
338254,
},
["Carcaj de cuero de acechador"] = {
338255,
},
["Arnés de cueracero"] = {
338257,
},
["Cinturón de cueracero"] = {
338258,
},
["Correa de cueracero"] = {
338259,
},
["Puño con tachuelas de hueso"] = {
338260,
},
["Pellejo limpiado"] = {
338262,
},
["Botas de cuero refinadas"] = {
338263,
},
["Suela torturada"] = {
338264,
},
["Cuero ablandado"] = {
338265,
},
["Capa de camuflaje"] = {
338267,
},
["Rollo de tela de seda de Arden"] = {
338269,
},
["Tela de seda de Arden"] = {
338270,
},
["Guerrera de gasa tejida"] = {
338271,
},
["Rollo de gasa tejida"] = {
338272,
},
["Tela de gasa"] = {
338273,
},
["Semilla de hidra"] = {
338274,
},
["Caperuza inquietante"] = {
338275,
},
["Rollo de tela lúgubre"] = {
338276,
},
["Tela lúgubre"] = {
338277,
},
["Tapiz amenazante"] = {
338278,
},
["Rollo de tejido de orgullo"] = {
338279,
},
["Paño de tejido de orgullo"] = {
338280,
},
["Soltar semilla"] = {
338282,
},
["Suplicar"] = {
338294,
},
["Calderón de sílfide"] = {
338305,
},
["Tierra y cielo"] = {
338307,
},
["Agarre infinito"] = {
338311,
338312,
},
["Alma osuna"] = {
338313,
},
["Percepciones destrozadas"] = {
338315,
391112,
},
["Don de Aliothe"] = {
338317,
},
["Vientos indisciplinados"] = {
338318,
390288,
},
["Apariciones mortificadoras"] = {
338319,
373200,
},
["Abandonar \"La batalla de la Cuenca Invernal\""] = {
338320,
},
["Abrazo de la tierra"] = {
338329,
},
["Avidez insaciable"] = {
338330,
},
["Devorador de mentes"] = {
338332,
338333,
373202,
373204,
},
["Vincular comealmas"] = {
338334,
338337,
342176,
342210,
},
["Sombras rabiosas"] = {
338338,
373426,
},
["Corrientes espirales"] = {
338339,
338340,
378094,
},
["Ecos disonantes"] = {
338342,
343144,
},
["Precipitaciones intensas"] = {
338343,
338344,
},
["Plegaria Sagrada"] = {
338345,
372345,
},
["Enfoque de la Naturaleza"] = {
338346,
382019,
},
["Nutrida"] = {
338349,
},
["Salpicasangre"] = {
338353,
442530,
442603,
442604,
452766,
459066,
461919,
461921,
},
["Piedras del pecado de inquisidor"] = {
338354,
},
["Vórtice horripilante"] = {
338360,
338361,
},
["Repulsión volcánica"] = {
338368,
},
["Charla"] = {
338369,
338373,
338376,
},
["Lanzamiento inverso: Charla (velocidad) (JDA)"] = {
338370,
},
["Viajero renombrado"] = {
338371,
358112,
},
["Luchador renombrado"] = {
338372,
},
["Lanzamiento inverso: Charla (lucha) (JDA)"] = {
338374,
},
["Superviviente renombrado"] = {
338375,
},
["Beneficios"] = {
338379,
},
["Bombardeo mágico"] = {
338382,
339221,
339222,
339225,
},
["Sombrero festivo"] = {
338383,
400761,
400762,
400763,
400764,
400840,
401047,
421317,
421335,
421336,
421342,
421351,
421403,
421404,
421405,
426012,
426013,
426014,
474275,
474277,
474278,
474295,
1269583,
1324621,
1324641,
1324647,
1324716,
1324733,
},
["Fuerza de sangre"] = {
338385,
},
["Servicios de administrador: Depósito de componentes"] = {
338386,
},
["Aro espinoso"] = {
338388,
338389,
},
["Piedra endurecida"] = {
338391,
},
["Resguardo de pecado"] = {
338394,
338396,
},
["Invocar imagen persistente"] = {
338400,
338402,
338403,
},
["Barrido de parasitador"] = {
338401,
},
["Cerrar heridas"] = {
338404,
},
["Purificar pecados"] = {
338405,
},
["Vientos glaciales"] = {
338407,
338408,
338412,
338416,
338418,
338420,
338421,
345147,
355055,
355056,
355058,
355059,
355061,
},
["+1 p. de herrería de Shadowlands"] = {
338413,
},
["Tortura ociosa"] = {
338415,
342060,
},
["Ocultar espejo"] = {
338417,
338584,
},
["+1 p. de alquimia de Shadowlands"] = {
338422,
},
["Capturar reflejo"] = {
338423,
338583,
},
["+1 p. de cocina de Shadowlands"] = {
338424,
},
["+1 p. de encantamiento de Shadowlands"] = {
338425,
},
["+1 p. de ingeniería de Shadowlands"] = {
338426,
},
["+1 p. de pesca de Shadowlands"] = {
338427,
},
["+1 p. de herboristería de Shadowlands"] = {
338428,
},
["+1 p. de inscripción de Shadowlands"] = {
338430,
},
["+1 p. de joyería de Shadowlands"] = {
338431,
},
["+1 p. de peletería de Shadowlands"] = {
338432,
},
["+1 p. de minería de Shadowlands"] = {
338433,
},
["+1 p. de desuello de Shadowlands"] = {
338436,
},
["+1 p. de sastrería de Shadowlands"] = {
338437,
},
["Arca de susurros espectrales"] = {
338446,
},
["Refrigerio de alma"] = {
338447,
358523,
},
["Obliterador de bichos"] = {
338448,
},
["Brazos esqueléticos alargados"] = {
338449,
},
["Red endeble"] = {
338450,
},
["Invocar misiles de facultad de curia"] = {
338451,
338478,
},
["Matar gigantes"] = {
338467,
338473,
},
["Abandonar misión o vehículo"] = {
338476,
},
["Eco de Eonar"] = {
338477,
338489,
347458,
347660,
347662,
347663,
347665,
},
["Poderío de los Elegidos"] = {
338479,
338500,
338513,
338533,
338545,
338546,
338549,
338550,
338551,
338571,
338572,
338573,
338574,
338575,
},
["Efecto de brillo"] = {
338484,
},
["Invisibilidad en misión de gormito"] = {
338485,
},
["Trance de conversión"] = {
338486,
},
["Frenesí desaforado"] = {
338492,
338501,
376905,
376907,
},
["Sostener espejo"] = {
338499,
},
["Llamarada embotellada de Chispabrillante"] = {
338502,
338505,
},
["Restablecer curia"] = {
338503,
},
["Fijación mórbida"] = {
338504,
338606,
338610,
343555,
343556,
343558,
},
["Relación simbiótica"] = {
338506,
338507,
474750,
474754,
474760,
1301638,
},
["Cadenas espectrales"] = {
338509,
338514,
},
["Rencoroso"] = {
338510,
},
["Flauta de sílfide"] = {
338511,
338698,
339726,
339733,
},
["Mirada de la muerte"] = {
338512,
338515,
338524,
},
["Mal debilitador"] = {
338516,
338523,
},
["Canto de batalla"] = {
338518,
338522,
},
["Tener flauta de sílfide"] = {
338519,
338521,
339727,
339729,
},
["Seguidora: Rahel"] = {
338527,
},
["Seguidor: Cabeza Pétrea"] = {
338528,
},
["Seguidora: Simone"] = {
338529,
},
["Seguidora: Sibila Perdida"] = {
338530,
},
["Seguidora: Vulca"] = {
338531,
},
["Seguidor: Bogdan"] = {
338532,
},
["Seguidora: Nemea"] = {
338534,
},
["Seguidor: Pelodis"] = {
338535,
},
["Seguidora: Sika"] = {
338536,
},
["Seguidora: Clora"] = {
338537,
},
["Seguidor: Apolon"] = {
338538,
},
["Seguidor: Bron"] = {
338539,
},
["Ataduras del Modelador de carne"] = {
338540,
},
["Seguidor: Discípulo Kosmas"] = {
338541,
},
["Ilusión: Cólera del pecado"] = {
338542,
},
["Seguidora: Guardiana Kota"] = {
338543,
},
["Seguidor: Te'zan"] = {
338544,
},
["Seguidor: Maestro Sha'lor"] = {
338547,
},
["Seguidor: Qadarin"] = {
338548,
},
["Seguidora: Vigía Floravíspera"] = {
338552,
},
["Convocación de los muertos"] = {
338553,
},
["Ilusión: Filo del pecado"] = {
338554,
},
["Seguidora: Groonoomcrooek"] = {
338555,
},
["Charco de engendrar comevidas"] = {
338562,
},
["Alimentar a la bestia"] = {
338565,
338568,
338647,
338669,
342218,
342233,
342234,
342235,
342238,
342274,
},
["Peste persistente"] = {
338566,
},
["Armadura bendecida de los caídos"] = {
338570,
},
["Trauma colectivo"] = {
338581,
338582,
},
["Estatua cincelada"] = {
338592,
338594,
338595,
338613,
338713,
341811,
},
["Disparo destrozador"] = {
338593,
340641,
},
["Desafío a la muerte"] = {
338596,
391757,
401304,
401305,
1266818,
},
["Destruye la llave de torturador"] = {
338603,
},
["Bonus de felicidad"] = {
338605,
350433,
},
["Juramento del druida anciano"] = {
338608,
338643,
},
["Descarga sañosa"] = {
338615,
},
["Hervidero de putrefacción palpitante"] = {
338616,
338620,
338623,
353747,
353748,
353749,
},
["Guardia de la nobleza"] = {
338618,
},
["Resolución oscura"] = {
338625,
},
["Alas de ánima"] = {
338626,
},
["Penumbra impenetrable"] = {
338628,
},
["Nulificador de combate 07-X"] = {
338630,
},
["Forma de enjambre"] = {
338631,
},
["Escudriñar Torghast"] = {
338632,
},
["¡Anular!"] = {
338633,
},
["Fabricación combinada"] = {
338634,
338635,
},
["Separar carne"] = {
338636,
},
["Atrapar mosquitos de ascuas"] = {
338648,
},
["Invocar can de sombras embridado"] = {
338650,
},
["Agarre brutal"] = {
338651,
},
["Eliminar mosquitos de ascuas"] = {
338655,
},
["Animar mano"] = {
338656,
340620,
340658,
},
["El ciclo de vida y muerte"] = {
338657,
391969,
400320,
469012,
},
["Jarabe de enfoque profundo"] = {
338658,
},
["Can de sombras robado"] = {
338659,
},
["Visión clara de Oneth"] = {
338661,
339797,
},
["Aura de muerte"] = {
338662,
},
["Proliferación"] = {
338664,
},
["Cognición distorsionada"] = {
338666,
346468,
},
["Can de sombras ocioso"] = {
338667,
},
["Púlsar Arcano primordial"] = {
338668,
338825,
338828,
393960,
393961,
},
["Robar can de sombras"] = {
338670,
348176,
},
["Defensor vil"] = {
338671,
},
["Atuendo formal"] = {
338672,
},
["Atuendo informal"] = {
338673,
},
["Carta importante, organizador de fiestas excelente"] = {
338674,
},
["Materiales de trabajo despojados"] = {
338675,
},
["Absorción de alma"] = {
338676,
},
["Himno de Nathria: Abrasapecado"] = {
338677,
338683,
341728,
341730,
},
["Tinta viscosa"] = {
338682,
},
["Himno de Nathria: Sombraeterna"] = {
338684,
338685,
341648,
341651,
},
["Himno de Nathria: Ocasovacuo"] = {
338686,
338687,
341637,
341638,
},
["Himno de Nathria: Velumbra"] = {
338688,
338689,
341714,
341715,
},
["Aspecto de pezuñaclara"] = {
338691,
338692,
},
["¡D-d-d-descarga!"] = {
338699,
338700,
338701,
},
["Carga de electrocutor"] = {
338703,
},
["Transmitir energía"] = {
338704,
},
["Esqueje de sobrecrecimiento"] = {
338705,
347934,
},
["Apariencia de natopiedra"] = {
338711,
},
["Llamas protectoras"] = {
338714,
426313,
},
["¡Kaja'Mente!"] = {
338715,
},
["Antorcha ceremonial"] = {
338718,
},
["Módulo de conversión de energía"] = {
338722,
},
["Sosteniendo antorcha"] = {
338723,
},
["Núcleo de centurión volátil"] = {
338728,
},
["Ánima cargada"] = {
338729,
338731,
},
["Corazón siempre palpitante"] = {
338733,
347966,
355663,
},
["Lanzar núcleo"] = {
338734,
},
["Un poco de especia burbujeante"] = {
338736,
348800,
348801,
348802,
348803,
},
["Promocionar a la banda local"] = {
338740,
},
["Llamada divina"] = {
338741,
338748,
},
["Corte de segador"] = {
338742,
},
["Sacrificio de vitalidad"] = {
338743,
338746,
},
["Promocionar a la banda"] = {
338745,
},
["Desactivar contenedor"] = {
338749,
},
["Activar contenedor"] = {
338750,
},
["Llamar a los hambrientos"] = {
338751,
338761,
},
["Venado rúnico majestuoso"] = {
338752,
338753,
},
["Engendro comealmas"] = {
338759,
},
["Rogi"] = {
338763,
},
["Trajinador"] = {
338764,
1221339,
},
["Jeebs"] = {
338765,
},
["Ferroso"] = {
338766,
},
["Higgs"] = {
338767,
},
["Mugricio Villafango III"] = {
338768,
},
["Belvy"] = {
338769,
},
["Wustur"] = {
338770,
},
["Riff"] = {
338771,
},
["Escombro"] = {
338772,
},
["Dragaberto"] = {
338773,
},
["Furgus"] = {
338774,
},
["Colem"] = {
338775,
},
["Panns"] = {
338776,
},
["Iniciar persecución"] = {
338777,
},
["Mugrosio"] = {
338778,
1222245,
},
["Dobb"] = {
338779,
},
["Cepillo"] = {
338780,
464561,
},
["Valecobre"] = {
338781,
},
["Capa de alma de asesino"] = {
338784,
},
["Palabras protectoras"] = {
338787,
338788,
358829,
},
["Escape de forja"] = {
338789,
338790,
},
["Restauración destrozada"] = {
338793,
389824,
},
["Fred"] = {
338794,
},
["Egor"] = {
338795,
},
["Grupi de la Banda del Cáliz Perdido"] = {
338797,
},
["Pipa de la Banda del Cáliz Perdido"] = {
338798,
},
["Celeridad de fuego vil"] = {
338799,
338804,
389846,
389847,
},
["Me llamo"] = {
338801,
338805,
338806,
338807,
338808,
338809,
338810,
338811,
338812,
338813,
338814,
338815,
338816,
338817,
338818,
338819,
338820,
338821,
338822,
338823,
338824,
},
["Infusión verdeante"] = {
338829,
392410,
},
["Lección del Titán Oscuro"] = {
338831,
},
["Visión del crecimiento infinito"] = {
338832,
},
["Consumo voraz"] = {
338835,
445019,
445132,
},
["Regurgitación inestable"] = {
338840,
338844,
},
["Invocar misiles de brazal de curia"] = {
338841,
338842,
338843,
},
["Arrastre de espinazo"] = {
338848,
339122,
},
["Restos rebeldes"] = {
338849,
339239,
339240,
339241,
339252,
},
["Señor de los caídos"] = {
338850,
},
["Calavera ululante"] = {
338851,
339121,
},
["Implantar"] = {
338852,
338916,
440118,
455496,
},
["Vientos marchitos"] = {
338854,
339039,
339040,
},
["Semillas de pesar"] = {
338855,
},
["Réquiem del sagrario caído"] = {
338856,
339023,
},
["Mugre corriente"] = {
338860,
338861,
},
["Cosechar envidia"] = {
338862,
338869,
338874,
},
["Explosión terránea"] = {
338864,
},
["Baile de las Sombras"] = {
338865,
338871,
},
["Colocar carga"] = {
338866,
},
["Granizo de piedras"] = {
338867,
},
["Charco mugroso"] = {
338870,
},
["Mugre endurecida"] = {
338872,
},
["Escoria concentrada"] = {
338901,
338902,
338905,
},
["Clamaíra"] = {
338904,
338913,
},
["Refugio de los Condenados"] = {
338907,
339676,
354444,
},
["Himno de sabiduría"] = {
338909,
},
["Himno de humildad"] = {
338910,
},
["Himno de coraje"] = {
338912,
},
["Recitar"] = {
338915,
},
["Engendro engullidor del fin del mundo"] = {
338919,
},
["Filtrado de aire personal"] = {
338920,
},
["Secreción pegajosa"] = {
338921,
442627,
442628,
},
["Agarre de resguardo de alma"] = {
338922,
353743,
},
["Descarga de terror"] = {
338923,
},
["Martillo de reprensión"] = {
338925,
338931,
338932,
390523,
405397,
},
["Sombras gemebundas"] = {
338926,
},
["Energías sanadoras"] = {
338927,
},
["¡Va!"] = {
338934,
339033,
},
["Pétalos afilados"] = {
338935,
1242912,
},
["Cortahojas"] = {
338940,
338941,
},
["Resguardo encubierto"] = {
338945,
},
["Marca de la acusadora"] = {
338947,
},
["Capa de subterfugio de V'lara"] = {
338948,
338949,
347985,
347986,
},
["Marca de penitencia"] = {
338950,
345709,
345710,
},
["Disipar resguardo"] = {
338954,
},
["Inyección acídula"] = {
338955,
},
["Invocar a Xandria"] = {
338961,
},
["Asalto con aguijón"] = {
338962,
338967,
},
["Confesión oscura"] = {
338964,
338999,
339005,
},
["Ánima regenerativa"] = {
338965,
},
["Cuerpo efímero"] = {
339006,
},
["Grito abrumador"] = {
339007,
},
["Cuerpo resonante"] = {
339010,
},
["Gran ruptura"] = {
339012,
341784,
},
["Emanaciones temibles"] = {
339015,
},
["Explosión regia"] = {
339016,
344933,
},
["Marca socavada"] = {
339018,
},
["Bendición salvaje"] = {
339019,
},
["Mordedura de dragón"] = {
339021,
},
["Efigie efímera"] = {
339024,
347961,
},
["Efigie resonante"] = {
339026,
347960,
},
["Mordedura revitalizante"] = {
339028,
339031,
},
["Alma pesada"] = {
339032,
},
["Alma aligerada"] = {
339034,
},
["Sopesar alma"] = {
339035,
},
["Convocatorias de la curia"] = {
339036,
339037,
339038,
339041,
},
["Reunir crías de plaga"] = {
339042,
},
["Facultad de clase de las sílfides nocturnas"] = {
339043,
},
["Crear llamada de la dominación"] = {
339047,
},
["Detención demoníaca"] = {
339048,
339051,
},
["Furia de Ursoc recordada"] = {
339056,
345048,
},
["Mirada fija del Carcelero"] = {
339058,
},
["Descarga potenciada"] = {
339059,
339061,
354677,
354690,
357263,
},
["Abrazo imbuido de esponja vegetal"] = {
339060,
},
["Legado del durmiente"] = {
339062,
},
["La voluntad del orden natural"] = {
339063,
},
["Apariencia de comando"] = {
339076,
},
["Teletransporte a: Área B"] = {
339079,
},
["Ánima emergente"] = {
339080,
},
["Teletransporte a: Área C"] = {
339081,
},
["Área de activador de gesta"] = {
339090,
339135,
339136,
346397,
},
["Conclusión de \"Un billete de ida al corazón\", cámara nueva"] = {
339092,
},
["Ánima incendiaria"] = {
339102,
339103,
339106,
339107,
},
["Conversación de escena 01 JR"] = {
339108,
},
["Armonización de espíritu"] = {
339109,
},
["Pliego de noble bañado"] = {
339111,
},
["Arrancacorazones"] = {
339112,
},
["Camino dorado"] = {
339114,
339119,
377128,
377129,
},
["Misiles de corazón"] = {
339115,
339116,
},
["Distorsión de corazón"] = {
339118,
},
["Movimiento sombrío"] = {
339123,
},
["Concentración pura"] = {
339124,
},
["Quitar disfraz"] = {
339125,
469424,
},
["Sentencia imperial"] = {
339126,
},
["Inmune a beneficios de estadísticas"] = {
339127,
},
["Celeridad vil"] = {
339130,
},
["Someterse a la oscuridad"] = {
339132,
339133,
},
["Ansia del superdepredador"] = {
339139,
339140,
391881,
391882,
},
["Ojo de simetría temerosa"] = {
339141,
339142,
339143,
},
["Bibelot de ojo de gato"] = {
339144,
339145,
},
["Perdido en la oscuridad"] = {
339149,
389849,
},
["Equipos de dragadores"] = {
339150,
},
["Venenoflechas"] = {
339155,
},
["Sin paracaídas"] = {
339158,
},
["Modo fácil"] = {
339161,
},
["Hora del té"] = {
339166,
339167,
1229293,
},
["Fuente inmunda"] = {
339168,
},
["Miasma tóxico"] = {
339169,
339173,
},
["Teletransporte al borde del mundo"] = {
339177,
},
["Chorro nocivo"] = {
339179,
339180,
},
["Embate de cadenas (enraizar)"] = {
339181,
},
["Réquiem elisio"] = {
339182,
},
["Extracción esencial"] = {
339183,
},
["Cosecha copiosa"] = {
339185,
},
["Oleadas vertiginosas"] = {
339186,
339187,
382040,
382041,
},
["Sangrado de cadenas"] = {
339189,
},
["Retirar a Mograine"] = {
339200,
},
["Tirar baba"] = {
339201,
339202,
339203,
339208,
339725,
341239,
342742,
342768,
},
["Baba viviente"] = {
339206,
343785,
343786,
343787,
},
["Enmugrecido"] = {
339207,
},
["Frasco de resistencia a la vileza"] = {
339227,
},
["Bailar con el destino"] = {
339228,
389978,
},
["Herida expuesta"] = {
339229,
410147,
},
["Guja dentada"] = {
339230,
390154,
390155,
},
["Inferno creciente"] = {
339231,
390158,
},
["Abominación - Visual - Atrezo - Mochila de ingeniero"] = {
339233,
},
["Luz de expiación"] = {
339234,
339235,
},
["Abominación - Visual - Atrezo - Mochila de alas"] = {
339236,
},
["Visual de acechador"] = {
339238,
},
["Seguidora: Ashraka"] = {
339245,
},
["Seguidor: Tragabrazos"] = {
339246,
},
["Seguidor: Talethi"] = {
339247,
},
["Seguidor: Xertora"] = {
339248,
},
["Seguidor: Bolsonaja"] = {
339249,
},
["Seguidor: Velkein"] = {
339250,
},
["Malicioso"] = {
339254,
341189,
341194,
350961,
350962,
},
["Conversación de solicitud del alto señor"] = {
339255,
},
["Controlador de colisión de pedestal"] = {
339258,
},
["Veredicto perforador"] = {
339259,
},
["Golpe malicioso"] = {
339260,
339263,
339266,
},
["Ventaja de tirador"] = {
339264,
339284,
},
["Reputación de veterano"] = {
339265,
339267,
},
["Barda de la Luz"] = {
339268,
},
["Barrera resuelta"] = {
339272,
389359,
},
["Absorbiendo ánima"] = {
339276,
},
["Misiles de vísceras"] = {
339277,
},
["Llamada de Lysonia"] = {
339278,
},
["Alijo de contrabando"] = {
339280,
},
["Vitalidad acumulada"] = {
339282,
339298,
386613,
386614,
},
["Transformación de Mortanis"] = {
339286,
},
["Invocar vísceras"] = {
339287,
},
["Atisbo de la oscuridad"] = {
339290,
339323,
},
["Arrancar el mal"] = {
339292,
460720,
},
["Efecto de engendrar"] = {
339293,
},
["Intro de Oribos 9.0 - Activar puerta de Revendreth - Crédito"] = {
339294,
},
["Zarzas de escalofrío eterno"] = {
339301,
339303,
339309,
},
["Gorm explosivo"] = {
339302,
},
["Carga de vuelta de ataques rápidos"] = {
339308,
},
["Conversación de Kaal y Draven 1"] = {
339314,
},
["Bendiciones resonantes"] = {
339316,
387801,
},
["Libertad resonante"] = {
339321,
394454,
},
["Salvaguarda resonante"] = {
339324,
387804,
},
["Encender blandón"] = {
339327,
1302887,
},
["Restaurando"] = {
339329,
353590,
353650,
357775,
360473,
375361,
399324,
401350,
401354,
403301,
403302,
409326,
409331,
409346,
409348,
},
["Sagacidad de Norgannon"] = {
339340,
339443,
339445,
},
["Caída de la noche"] = {
339342,
},
["Murmullos en la oscuridad"] = {
339343,
},
["Dictamen de la Enjuiciadora"] = {
339344,
339560,
339567,
339675,
},
["Proclamación de Sephuz"] = {
339348,
339463,
345675,
},
["Cebo de fantasmagorías estable"] = {
339351,
339360,
},
["Logro de Altimor el Cazador - Comprobación de Sangremal"] = {
339363,
},
["Logro de Altimor el Cazador - Sangremal completado"] = {
339365,
},
["Golpe de filo"] = {
339368,
},
["Castigo angustioso"] = {
339370,
},
["Quitina impenetrable"] = {
339373,
},
["Estela de la verdad"] = {
339374,
339376,
383350,
383351,
403695,
403696,
},
["Armonía de los tortolianos"] = {
339377,
},
["Sombra del Terror"] = {
339379,
},
["¡Se ha zafado!"] = {
339394,
},
["Logro de Altimor el Cazador - Comprobación de Bargast"] = {
339395,
},
["Logro de Altimor el Cazador - Bargast completado"] = {
339396,
},
["Viento rejuvenecedor"] = {
339399,
339400,
385539,
385540,
},
["Logro de Altimor el Cazador - Comprobación de Hecutis"] = {
339401,
},
["Salva de Corpecado"] = {
339402,
339405,
339407,
339409,
339410,
},
["Logro de Altimor el Cazador - Hecutis completado"] = {
339403,
},
["¡A investigar!"] = {
339404,
403811,
429556,
},
["Inercia demoníaca"] = {
339411,
339412,
},
["Esconderse de la justicia"] = {
339413,
},
["Forma de piedra cosmética"] = {
339421,
345968,
},
["Ancla de amarre"] = {
339422,
},
["Horno de almas"] = {
339423,
339424,
391165,
391166,
391172,
},
["Vacío hambriento"] = {
339426,
339958,
339969,
339980,
345218,
345219,
445428,
},
["Orbe hambriento"] = {
339427,
339490,
339493,
},
["Desatar cadáver"] = {
339428,
},
["Detonación de capa pétrea"] = {
339430,
339437,
340038,
},
["Prueba - Establecer kyriano"] = {
339431,
},
["Prueba - Establecer ninguno"] = {
339432,
},
["Prueba - Establecer necroseñor"] = {
339433,
},
["Prueba - Establecer sílfide nocturna"] = {
339434,
},
["Palabras mágicas"] = {
339436,
339438,
339477,
339491,
},
["Castigo"] = {
339447,
340042,
383136,
392263,
403530,
},
["Llamar a Sabrina"] = {
339451,
339456,
},
["Tesoro de pluma"] = {
339452,
},
["Explosión Juraoscuro"] = {
339453,
339454,
339789,
339790,
},
["Mirada de corrupción"] = {
339455,
},
["Temple del cazador"] = {
339459,
339461,
},
["Escultura por encargo"] = {
339466,
},
["Recoger escrito"] = {
339467,
},
["Conversación de limpieza"] = {
339470,
},
["Oscuridad sofocante"] = {
339471,
339474,
339478,
341850,
},
["Cancelar todo"] = {
339479,
355191,
355255,
355314,
364579,
431167,
448622,
},
["Agonía duradera"] = {
339481,
},
["Despellejar ánima"] = {
339483,
339489,
339514,
339519,
},
["Resguardo de basalto"] = {
339486,
},
["Resguardo de granito"] = {
339494,
},
["Iniciar elección de curia para alts"] = {
339497,
},
["Lanzar misión de elección de curia para alts"] = {
339499,
},
["Malignidad enfocada"] = {
339500,
399668,
},
["Forja Eterna -> Capilla de Miri"] = {
339504,
},
["Esencia de demonio de fantasmagoría"] = {
339507,
},
["Disfraz ilusorio"] = {
339508,
339509,
339515,
345391,
},
["Capilla de Miri -> Forja Eterna"] = {
339512,
},
["Mina champiñón"] = {
339513,
340851,
},
["Sudario de luz trémula"] = {
339516,
},
["Polvo de luz trémula"] = {
339517,
346438,
},
["Orden virtuosa"] = {
339518,
339664,
339669,
383304,
383305,
383307,
},
["Visión fantasmal del Teatro del Dolor"] = {
339520,
},
["Prueba: Alderyn y Myn'ir"] = {
339523,
},
["Prototipo de gladiador de Ecos de matanza (1 fija a 2 como objetivo)"] = {
339524,
},
["Las Fauces 9.0 - Torghast - Otorgar estadísticas de guardián de almas"] = {
339526,
},
["Prototipo de gladiador de Ecos de matanza (2 fija a 1 como objetivo)"] = {
339530,
},
["Vindicación del templario"] = {
339531,
383274,
},
["Erradicación desesperada"] = {
339532,
339534,
339579,
},
["EJN - Horda - Aura general"] = {
339533,
},
["Llamada de dominio"] = {
339536,
},
["Transmutar estigia"] = {
339541,
339549,
},
["Eco de batalla"] = {
339550,
},
["Invocar eco de gladiador"] = {
339551,
339566,
339792,
339802,
339804,
339807,
339808,
339809,
339853,
},
["Vigor del guepardo"] = {
339558,
},
["Desvanecimiento de eco de batalla"] = {
339561,
},
["Rosas sanguinas marchitas"] = {
339563,
},
["Ramo de rosas sanguinas marchitas"] = {
339565,
},
["Espíritu fogoso"] = {
339570,
341741,
},
["Recoger trepador"] = {
339571,
339572,
},
["Ecos de matanza"] = {
339573,
339575,
339759,
},
["Ramo de rosas sanguinas florecientes"] = {
339574,
},
["Descarga debilitadora"] = {
339576,
386976,
},
["Transmutar ánima"] = {
339581,
339648,
},
["Lanzar misión de redención de la curia"] = {
339582,
339773,
339774,
339775,
},
["Mordaza de demonio"] = {
339587,
339589,
388111,
394933,
1266329,
1266616,
},
["Correpecados Blanchy"] = {
339588,
},
["Cría de alatemible piel de piedra"] = {
339590,
},
["Arañita de punta escarlata"] = {
339591,
},
["Pluma perdida"] = {
339593,
},
["Asesinar presa"] = {
339599,
345424,
345425,
},
["Piedra fracturadora"] = {
339600,
339601,
339602,
},
["Revés rocoso"] = {
339604,
},
["Conversación de infernal de Las Fauces derrotado"] = {
339616,
},
["Fuerza aplastante"] = {
339617,
382764,
},
["Otorgador de esperanza"] = {
339619,
},
["Explosion [DNT]"] = {
339628,
},
["Salto engullidor"] = {
339629,
339649,
},
["Invocar a la avizora Blair"] = {
339630,
},
["Zampón arbóreo"] = {
339632,
},
["Conversación de acercamiento de Kel'Thuzad"] = {
339633,
},
["AdE de Alma arrancada"] = {
339638,
},
["Invocar al avizor Lenuvas"] = {
339640,
},
["Fuego rugidor"] = {
339644,
391178,
},
["Acechadores carnívoros"] = {
339656,
339673,
386194,
386195,
},
["Reabastecer decoraciones"] = {
339657,
},
["Hacha espectral"] = {
339658,
339660,
},
["Sombras cortantes"] = {
339663,
},
["Imbuir rubíes"] = {
339665,
339702,
},
["El conde"] = {
339668,
339705,
},
["Estridador del Salto del Pecado"] = {
339670,
353587,
},
["Murci"] = {
339671,
},
["Piedri"] = {
339674,
},
["Larva de piojo de sangre"] = {
339677,
},
["Destino dirigido"] = {
339681,
339754,
339758,
},
["Debilidad: Poza virulenta"] = {
339688,
},
["Peligro: Tierra helada"] = {
339692,
},
["Convertirse en kyriano de nuevo"] = {
339694,
},
["Aliento atiborrado"] = {
339695,
339703,
},
["Luz trémula"] = {
339698,
339699,
339700,
},
["Apetito feroz"] = {
339704,
},
["Carga fantasmal"] = {
339706,
339751,
},
["Crédito de muerte: Piedra del pecado perdida"] = {
339710,
},
["Luz rutilante"] = {
339712,
339744,
390765,
392902,
392903,
},
["Acometida en estampida"] = {
339713,
340415,
},
["Invocar eco de jinete de toros"] = {
339714,
339887,
340366,
},
["Invocar arsenal"] = {
339717,
},
["Trepador del cenagal joven"] = {
339722,
},
["Farol estelar"] = {
339723,
},
["Meteoro pulverizador"] = {
339728,
342544,
},
["Reabastecer entretenimiento"] = {
339730,
},
["Alivio de la Soñadora"] = {
339735,
339738,
},
["Bien despierto"] = {
339736,
415179,
},
["Aplicando ensalmo"] = {
339739,
},
["Huevo de Las Fauces"] = {
339743,
339752,
},
["Uno con la bestia"] = {
339750,
},
["Volver a convertirse en venthyr"] = {
339755,
361037,
},
["Volver a convertirse en necroseñor"] = {
339756,
361036,
},
["Volver a convertirse en sílfide nocturna"] = {
339757,
361038,
},
["Alma de tirano"] = {
339766,
339784,
},
["Reabastecer refrigerios"] = {
339787,
},
["Percepción de Oneth"] = {
339800,
},
["Furia traicionada"] = {
339801,
339815,
339822,
339834,
},
["Plaga de ratas"] = {
339803,
},
["Acometida de rata de Las Fauces"] = {
339820,
339828,
},
["Bastón del Prelado equipado"] = {
339831,
},
["Reabastecer seguridad"] = {
339839,
},
["Salto de rata de Las Fauces"] = {
339844,
354346,
},
["Comando vil"] = {
339845,
339848,
},
["Terreno abjurante"] = {
339846,
339847,
},
["Orbe de ánima enorme"] = {
339883,
339884,
},
["Infección de ánima"] = {
339885,
},
["Engullir ánima"] = {
339886,
},
["Devastación engañosa"] = {
339890,
},
["Machaque devorador"] = {
339891,
},
["Restos cinéreos"] = {
339892,
387252,
},
["Repetir decreto"] = {
339895,
},
["Motor de combustión"] = {
339896,
339986,
},
["Tormento del inquisidor"] = {
339900,
},
["Efecto visual de teletransportador"] = {
339902,
340888,
},
["Arrepentirse"] = {
339903,
},
["Margravina Sin'dane"] = {
339909,
},
["Lanza del destino"] = {
339916,
339917,
339919,
339953,
340142,
343479,
},
["Rastro nigromántico"] = {
339918,
339968,
391964,
391979,
391980,
},
["Enfoque de tirador certero"] = {
339920,
},
["Manto de victoria eterna"] = {
339923,
},
["Proyectiles brutales"] = {
339924,
339928,
339929,
},
["Impacto bullente"] = {
339930,
},
["Reverberaciones destructivas"] = {
339939,
},
["Abandonar misión - Audiencia con la Enjuiciadora"] = {
339940,
},
["Equilibrio de todas las cosas"] = {
339942,
339943,
339946,
394048,
394049,
394050,
},
["Portal de salida"] = {
339945,
422532,
422533,
},
["Mordisco de falince"] = {
339947,
},
["Perturbar la paz"] = {
339948,
},
["Vinculasueños vetusto"] = {
339949,
340049,
},
["Premio para lariones"] = {
339950,
},
["Arañazo metálico"] = {
339954,
},
["Destrero jurafauces"] = {
339956,
},
["Mano de Hrestimorak"] = {
339957,
},
["Rugido dominante"] = {
339960,
},
["Niebla pacificadora"] = {
339966,
339978,
},
["Tercer ojo"] = {
339970,
},
["Vacío engullidor"] = {
339971,
405933,
405934,
1246230,
},
["Cadena letal"] = {
339973,
},
["Golpe severo"] = {
339975,
},
["Fun Goso"] = {
339976,
},
["Acometida animática"] = {
339977,
340139,
340141,
},
["Devoralibros"] = {
339979,
340020,
},
["Hojador"] = {
339981,
},
["Truti"] = {
339982,
},
["Peciolín"] = {
339983,
},
["Dedicación desmedida"] = {
339987,
339990,
387814,
387815,
},
["Conversación de armisticio"] = {
339988,
},
["Teletransporte de Empacho de sangre"] = {
339989,
},
["Conversación de desenlace"] = {
339993,
},
["Saltador luzrúnica"] = {
339997,
},
["Saltador brumoso"] = {
339998,
},
["Acaparador de Ramacentella"] = {
339999,
},
["Sir Reginald"] = {
340002,
},
["Conversación de redención de Balmedar"] = {
340003,
},
["Choque vengativo"] = {
340006,
340007,
},
["Baluarte de ánima"] = {
340011,
340015,
},
["Castigar al culpable"] = {
340012,
},
["Devorar pecados"] = {
340019,
},
["Kel'Thuzad derrotado"] = {
340021,
},
["Certificación de mayordomo dragador"] = {
340022,
},
["Defensor resuelto"] = {
340023,
385422,
},
["Nika"] = {
340024,
},
["Pesadumbre gemebunda"] = {
340026,
347751,
},
["Escrutinio aumentado"] = {
340028,
},
["Decreto real"] = {
340030,
340147,
},
["Fijación ciega"] = {
340032,
},
["Precisión potente"] = {
340033,
},
["Espaldares del imperio"] = {
340035,
},
["Capa pétrea volátil"] = {
340037,
},
["Marca infernal"] = {
340041,
340045,
340048,
387475,
387476,
387478,
},
["Clave de ofuscación"] = {
340046,
340050,
},
["Sortija de frenesí"] = {
340053,
},
["Perforador de corazón"] = {
340058,
},
["Atisbo fugaz de Lycara"] = {
340059,
340060,
},
["Poza de meditación"] = {
340063,
},
["Comprobación de criterios"] = {
340064,
},
["¡Piiii!"] = {
340067,
409378,
},
["Caminamuerte tocado por el pecado"] = {
340068,
},
["Escupir órganos"] = {
340071,
340072,
340073,
},
["Marca del maestro asesino"] = {
340076,
340094,
},
["Pluma de dragón recia"] = {
340077,
},
["Hoja tóxica diminuta"] = {
340078,
343474,
381800,
},
["Esencia de Colmillo de Sangre"] = {
340079,
},
["Gallardo malandrín"] = {
340081,
340426,
381797,
},
["Hoja funesta"] = {
340082,
342045,
342046,
342047,
342136,
342138,
381673,
},
["Insignia de Zoldyck"] = {
340083,
},
["Parche de caminocaso"] = {
340084,
},
["Mimbres de piel verde"] = {
340085,
340573,
386823,
394131,
},
["Talismán de astucia"] = {
340086,
340580,
},
["Trabuco oculto"] = {
340088,
340587,
},
["Fragmento de alma de Akaari"] = {
340090,
341111,
},
["El podrido"] = {
340091,
341134,
382015,
394203,
},
["Rastro de estréllulas"] = {
340093,
},
["Conductos de purificación"] = {
340095,
340098,
},
["Recoger estréllulas"] = {
340101,
},
["Vínculo de ánima"] = {
340103,
340106,
},
["Capturada"] = {
340104,
},
["Prueba: Corinth Medroso"] = {
340105,
},
["Prueba: Pesadilla Rajacorteza"] = {
340108,
},
["El Necronomi-ñam"] = {
340110,
340118,
340161,
340183,
340184,
341640,
},
["Angustia enfurecedora"] = {
340117,
},
["Invocar contendiente fantasmal"] = {
340132,
},
["Remolino de Espada del Viento"] = {
340144,
},
["Kit de reparación de cinturones"] = {
340145,
344041,
},
["Ataques cargados"] = {
340146,
340148,
},
["Salto celeste"] = {
340149,
},
["Fragmentos de estigia"] = {
340152,
},
["Alas kyrianas regurgitadas"] = {
340153,
340155,
340156,
},
["Lanza celeste"] = {
340154,
340157,
},
["Champifuerte sabroso"] = {
340158,
},
["Servicio pétreo"] = {
340159,
340217,
340223,
340454,
340457,
340462,
340463,
},
["Aliento radiante"] = {
340160,
340163,
340469,
},
["Champidístico sabroso"] = {
340162,
},
["Recoger enseñanzas"] = {
340164,
340181,
340187,
340195,
},
["Erupción de cristal"] = {
340165,
},
["Flotación fúngica"] = {
340167,
340173,
340178,
340179,
},
["¡Pisoteado!"] = {
340168,
463539,
},
["Deflagración de bomba rúnica"] = {
340176,
},
["Ojos del exánime"] = {
340177,
},
["Vial de oscuridad irrefrenable"] = {
340180,
340182,
},
["El largo verano"] = {
340185,
},
["Orgulloso"] = {
340186,
340384,
340880,
342333,
},
["Charco de radiancia"] = {
340189,
340470,
},
["Herida exanimadora"] = {
340190,
},
["Radiancia de rejuvenecimiento"] = {
340191,
340471,
},
["Poderío de rectitud"] = {
340192,
340193,
},
["Ingredientes especiales"] = {
340196,
340198,
340199,
},
["Estertor de Las Fauces"] = {
340197,
340201,
341617,
},
["Piedra de hogar de necroseñor"] = {
340200,
346060,
},
["Maldición del pacto de Renagal"] = {
340202,
},
["Discernimiento santificado"] = {
340203,
340212,
340214,
},
["Maldición del legado de Teramanik"] = {
340206,
},
["Destello de ánima"] = {
340207,
},
["Esconderse y esperar"] = {
340215,
340216,
340220,
},
["Claridad resonante"] = {
340218,
},
["Alma reparadora"] = {
340222,
},
["Vapuleo incesante"] = {
340224,
340226,
340228,
340236,
340240,
},
["Diezmo de alma"] = {
340229,
340238,
},
["Olla de charco mugroso"] = {
340241,
},
["Exterminio fatal"] = {
340268,
},
["Eliminar recetas especiales de aprendizaje de aura - Inscripción de Revendreth"] = {
340272,
},
["Recitado rápido"] = {
340276,
},
["Clave de atenuación"] = {
340284,
},
["Selector de hechizo de teniente guardahuesos"] = {
340287,
},
["Manifestación del orgullo"] = {
340290,
340381,
340382,
340383,
},
["Moco palpitante"] = {
340293,
340294,
340295,
},
["Barrera de runas de anclaje"] = {
340297,
},
["Azote de lengua"] = {
340300,
},
["Machaque de babas"] = {
340301,
},
["Secreciones venenosas"] = {
340304,
},
["Frenesí de Marcahonda"] = {
340308,
340309,
},
["Modales de Ardenweald"] = {
340312,
},
["Origen catastrófico"] = {
340316,
},
["Fijador de objetivos de pereza"] = {
340317,
},
["Fijador de objetivos de lujuria"] = {
340318,
},
["Fijador de objetivos de avaricia"] = {
340319,
},
["Modales de Bastión"] = {
340323,
},
["Corazón hambriento"] = {
340325,
340330,
340332,
340335,
},
["Modales de Maldraxxus"] = {
340326,
},
["Modales de Revendreth"] = {
340327,
},
["Mayordomo erradicador"] = {
340328,
},
["Tiempo de descanso"] = {
340329,
},
["Avaricia dorada"] = {
340331,
340422,
340423,
},
["Frenesí brillante"] = {
340333,
},
["Llamar a Phillip el Férreo"] = {
340340,
},
["Moco de ampolla candente"] = {
340341,
340342,
340343,
340345,
},
["Entrenamiento de adiestramiento"] = {
340346,
},
["Comealmas"] = {
340348,
363324,
363331,
368566,
415010,
454949,
454950,
},
["Perspicacia de duelista"] = {
340349,
},
["Acceso al Bastión de la Perdición"] = {
340350,
},
["Acceso a las Madrigueras de las Bestias"] = {
340351,
},
["Recluta leal"] = {
340360,
340362,
340442,
340443,
},
["Maldición de los ritos de Demoltrov"] = {
340361,
},
["Prueba: Thran'tiok"] = {
340371,
},
["Rabieta sangrienta"] = {
340374,
340375,
},
["Elegido del necroseñor"] = {
340378,
},
["Orden de necroseñor"] = {
340379,
349928,
},
["Tajo de Sabriel"] = {
340380,
340389,
},
["Rajahuesos"] = {
340385,
},
["Prueba: Nuuminuuru"] = {
340388,
},
["Fetiche de purificación"] = {
340391,
340418,
},
["Astas pesadas"] = {
340392,
},
["Pesaroso"] = {
340394,
457513,
},
["Invocar monstruo"] = {
340396,
},
["Forma de Drust"] = {
340397,
},
["¡A montar!"] = {
340399,
442689,
442693,
442699,
442703,
442705,
442706,
464298,
464301,
468391,
},
["Haz Drust"] = {
340402,
},
["Bravuconada beligerante"] = {
340407,
342466,
342489,
342494,
342495,
342595,
348097,
},
["Residuo corrupto"] = {
340409,
340410,
340411,
340412,
},
["Colmillo de Sangre"] = {
340424,
},
["Fijador de objetivos de ánima"] = {
340432,
},
["Bendición del Salto del Pecado"] = {
340433,
},
["Frasco de oscuridad irrefrenable"] = {
340435,
340438,
},
["Seguimiento de misiones de Talethi"] = {
340440,
340447,
},
["Arrojar barril de peste"] = {
340441,
340453,
},
["Seguimiento de misiones de Xertora"] = {
340444,
},
["Incensario de sombras asfixiantes"] = {
340445,
340585,
},
["Marca de envidia"] = {
340446,
},
["Ropas de baile de Tollar"] = {
340448,
},
["Forma de oscuridad"] = {
340451,
},
["Seguimiento de misiones de Velkein"] = {
340455,
},
["Llamar a Mondadientes"] = {
340465,
340466,
},
["Ánima muy concentrada"] = {
340477,
342322,
},
["Tormenta de hongos explosiva"] = {
340482,
},
["Aliviando"] = {
340484,
},
["Cayado del alivio"] = {
340485,
340486,
340491,
},
["Aliviado"] = {
340488,
},
["Cambio de blandones"] = {
340490,
},
["Tromba de aguijones"] = {
340493,
340494,
},
["Logro de Blandón fogoso"] = {
340495,
},
["Logro de Explosión de ascuas"] = {
340496,
},
["Logro de Blandón humeante"] = {
340499,
},
["Embate terrorífico"] = {
340500,
427001,
427002,
427007,
451115,
451116,
451117,
},
["Logro de Blandón llameante"] = {
340501,
},
["Espíritu pacificado"] = {
340502,
},
["Cuernofilo umbrío"] = {
340503,
},
["Zerekriss"] = {
340505,
},
["Mascota de la maestra"] = {
340506,
},
["Liberación de Korinna"] = {
340507,
},
["Test Sparkles"] = {
340510,
},
["Cancel Test Sparkles"] = {
340511,
},
["Mirada empaladora"] = {
340512,
340528,
},
["Duro como la corteza"] = {
340529,
},
["Smorgasbord"] = {
340530,
340535,
},
["Rebote nigromántico"] = {
340532,
},
["Carne misteriosa"] = {
340539,
340547,
340548,
},
["Vigor osuno"] = {
340540,
340541,
377842,
393903,
},
["Resolución innata"] = {
340543,
377811,
},
["Estimular regeneración"] = {
340544,
},
["Persecución incansable"] = {
340545,
340546,
377801,
393897,
},
["Crecimiento imparable"] = {
340549,
382559,
},
["Listo para cualquier cosa"] = {
340550,
},
["Agresividad descontrolada"] = {
340552,
},
["Instintos bien afinados"] = {
340553,
340555,
340556,
377847,
382912,
396425,
},
["Vara de torturador"] = {
340554,
340650,
},
["Recoger bellota de ánima"] = {
340557,
},
["Transición de fase de Xy'Mox"] = {
340558,
},
["Sangre cuajada"] = {
340559,
1292505,
1292552,
1302517,
1306922,
1306925,
},
["Túmulo revuelto"] = {
340561,
442412,
},
["Sangrita diabólica"] = {
340562,
340563,
},
["Machaque de Gieger"] = {
340567,
},
["Furia de Borgulla"] = {
340568,
},
["Sombras asfixiantes"] = {
340571,
414144,
420472,
422806,
422811,
424728,
425581,
431293,
431294,
1246589,
1246735,
},
["Polen contaminado"] = {
340578,
340579,
},
["Colisión atormentadora"] = {
340581,
},
["Perspicacia superficial"] = {
340582,
},
["Perspicacia moderada"] = {
340583,
},
["Perspicacia profunda"] = {
340584,
},
["Atormentar alma"] = {
340586,
345024,
345025,
346990,
},
["Ojo embrujador"] = {
340590,
},
["Tono purificador"] = {
340592,
},
["Embate desconcertante"] = {
340593,
},
["Eructo desdichado"] = {
340594,
340596,
},
["Bailar en las sombras"] = {
340597,
},
["Comprobación de salud de sombra de alma"] = {
340599,
},
["Irrevocable: Ruptura"] = {
340601,
385951,
},
["Irrevocable: Pólvora negra"] = {
340603,
385948,
},
["Crin a capas"] = {
340605,
},
["Recoger alijo de ánima"] = {
340606,
},
["Combatiente salvaje"] = {
340609,
340613,
},
["Expulsar gas"] = {
340611,
340625,
},
["Formación 1 correcta"] = {
340615,
},
["Destello de claridad"] = {
340616,
392220,
1272262,
},
["Devorar alma inferior"] = {
340617,
},
["Vestir"] = {
340618,
},
["Reciclaje floral"] = {
340621,
},
["Seguimiento de misiones de Bolsonaja"] = {
340624,
},
["Ulceración"] = {
340630,
388260,
},
["Formación 2 correcta"] = {
340632,
},
["Charco fétido"] = {
340638,
},
["Impacto mortal"] = {
340642,
342924,
},
["Apéndice salvaje de Tollar"] = {
340643,
340644,
340651,
340653,
},
["Piedra agrietada"] = {
340646,
340647,
},
["Llevando bote de ánima"] = {
340656,
},
["Clave de inflado"] = {
340660,
340661,
340667,
340669,
},
["Trato letal"] = {
340662,
340670,
},
["Entregar fichas poco comunes"] = {
340671,
},
["Glóbulo de oscuridad empalagosa"] = {
340672,
340673,
},
["Frasco de fortificación oculto de Tollar"] = {
340676,
340677,
},
["Gratitud de administrador"] = {
340680,
},
["Externalizar ira"] = {
340681,
340689,
340695,
340704,
340713,
},
["Velo de penumbra"] = {
340685,
340687,
341719,
341720,
},
["Cazador incesante"] = {
340686,
340688,
},
["Aire congelado"] = {
340690,
},
["Ira externalizada"] = {
340693,
},
["Emboscada repentina"] = {
340694,
340698,
384667,
1244483,
},
["Instinto carnívoro"] = {
340705,
390902,
},
["Alineación precisa"] = {
340706,
},
["Examinar trozo"] = {
340709,
},
["Chamusco"] = {
340710,
},
["Agitación retorcida"] = {
340712,
342496,
342525,
},
["Échame una mano"] = {
340714,
},
["Formación 3 correcta"] = {
340715,
},
["Carpo"] = {
340717,
},
["Intensidad umbría"] = {
340719,
383195,
},
["Inspiración estelar"] = {
340720,
383194,
},
["Bichóbito de torre"] = {
340721,
},
["Bichóbito siseante"] = {
340722,
},
["Cerceno"] = {
340723,
},
["Erupción extravagante"] = {
340724,
},
["Extremidad atiborrada"] = {
340725,
},
["Frenesí de la baronesa"] = {
340727,
},
["Agarre fatal"] = {
340728,
1256204,
1256210,
},
["Bomba de danza macabra"] = {
340729,
340730,
},
["Acometida de arco iris"] = {
340733,
340734,
340736,
},
["Imágenes engañosas"] = {
340737,
340738,
},
["Toxina oscura"] = {
340739,
342904,
},
["Arenas de desesperación"] = {
340742,
340744,
},
["Jimi"] = {
340743,
},
["Llave extrañamente intangible"] = {
340745,
340747,
347967,
},
["Toxina traicionera"] = {
340746,
},
["Núcleo oscuro"] = {
340749,
},
["Llevar hojas"] = {
340752,
},
["Patada de tiempo de Cromi"] = {
340753,
},
["Agarrador prostético"] = {
340755,
},
["Manifestación de terror"] = {
340759,
},
["Capa de la Muerte"] = {
340766,
},
["Pergamino de teletransporte de Cromi"] = {
340767,
341154,
341159,
341251,
341259,
341265,
},
["Cegador empecinado de Tollar"] = {
340774,
},
["Gema de entrenamiento cercana"] = {
340776,
},
["Aparición de hielo"] = {
340778,
},
["Portal a la Cumbre de Dominación"] = {
340785,
340829,
},
["Salva de llama aterradora"] = {
340799,
342561,
},
["Estruendo helado"] = {
340800,
},
["Grabados amontonados"] = {
340801,
340804,
340830,
347972,
347973,
347974,
},
["Desplazamiento sísmico"] = {
340803,
340817,
341087,
342437,
},
["Rugido enérgico"] = {
340816,
1255385,
},
["Amontonados en la oscuridad"] = {
340823,
},
["Chamuscar alma"] = {
340824,
340842,
},
["Libro sencillo sobre vinculación de huesos"] = {
340825,
},
["Cómo educar a tu dragón"] = {
340826,
},
["Oscuridad irrefrenable"] = {
340836,
},
["Llamar a Guillotina"] = {
340839,
},
["Portal de la Cumbre de Dominación"] = {
340840,
},
["Llamar a Naxx"] = {
340841,
},
["Revestimiento abrasivo"] = {
340844,
340846,
},
["Rezón de estigia"] = {
340845,
340853,
340868,
},
["Cosechador de sombras"] = {
340850,
340855,
340856,
340861,
},
["Huésped no deseado"] = {
340857,
},
["¡Sin pantalones!"] = {
340858,
},
["Palabra de abjurante: escudo"] = {
340867,
340885,
},
["Ataduras nefastas"] = {
340869,
340871,
},
["Rebosante de orgullo"] = {
340873,
342332,
},
["Pulso aterrador"] = {
340875,
1258798,
1258802,
},
["Llamada resonante"] = {
340876,
},
["Bofetada gaseosa"] = {
340879,
},
["Ilusión: Favor de la Cacería"] = {
340881,
},
["Llamar a Bolsa de Gas"] = {
340882,
},
["Invocar al Caído"] = {
340883,
340884,
340887,
},
["Alegría de volar"] = {
340890,
348644,
348646,
348647,
348654,
348655,
348656,
},
["Verdugo informe"] = {
340928,
340969,
},
["Chorro travieso"] = {
340975,
357399,
},
["Exoneración"] = {
341067,
341078,
341079,
342504,
342507,
342508,
},
["Succión de babas"] = {
341080,
},
["Rata de Las Fauces incendiaria"] = {
341081,
341082,
},
["Gas potenciador"] = {
341083,
},
["Anfitrión de enjambre"] = {
341095,
},
["Mejora de ensamblaje"] = {
341096,
},
["Estabilizador de flujo de ánima"] = {
341097,
341284,
},
["Liberación de la Muerte"] = {
341098,
341100,
},
["Manos afiladas"] = {
341099,
},
["Roca fracturada"] = {
341102,
341483,
},
["Salva de descarga de muerte"] = {
341104,
},
["Eclipse total"] = {
341106,
1240206,
1255743,
1260261,
1260599,
1260778,
1261871,
1270125,
1285562,
1285563,
},
["Carga astral"] = {
341107,
},
["Robusto"] = {
341114,
341115,
},
["Lluvia cósmica"] = {
341116,
341120,
341122,
341126,
},
["Pezuñaveloz"] = {
341117,
},
["Cortador óseo"] = {
341127,
},
["Pérdida compasiva"] = {
341128,
},
["Atado al servicio"] = {
341129,
},
["Armonización de ánima"] = {
341132,
341135,
341186,
341253,
},
["Zarcillos sombríos aviesos"] = {
341137,
341138,
341140,
},
["Explosión de tortura"] = {
341143,
352248,
},
["Maduración fúngica"] = {
341144,
},
["Potenciación profunda"] = {
341145,
},
["Salva de descarga de pecado"] = {
341146,
},
["Invocar ánima suelta"] = {
341148,
341149,
341216,
341221,
341287,
341288,
},
["Aparición de gorm"] = {
341152,
},
["Magma estigio"] = {
341155,
341173,
},
["Llevar prisma de espejo"] = {
341158,
},
["Desafío de Kalisthene"] = {
341162,
341348,
},
["Recogiendo esporas"] = {
341164,
},
["Grimorio desechado"] = {
341169,
},
["Recoger muestras de esporas"] = {
341172,
},
["Disfraz de acólito"] = {
341175,
341238,
341243,
341244,
341326,
341327,
341328,
341329,
341332,
341333,
341921,
341924,
},
["Frenesí del Vacío"] = {
341176,
341177,
469968,
1245952,
},
["Alerta de facultad: Lluvia infecciosa"] = {
341180,
},
["Llamar al Profesor"] = {
341181,
},
["Alimentado con champiñón"] = {
341182,
},
["Fin de la Muerte"] = {
341184,
},
["Remanentes de alma"] = {
341191,
},
["Boss 04 Trash Room Cleared"] = {
341195,
341201,
},
["Ingenio de campo de batalla"] = {
341203,
341204,
},
["Mapa de exploración: Elección de Bastión completada"] = {
341210,
},
["Ballesta jurafauces"] = {
341212,
341220,
},
["Invocar gargon fiel"] = {
341218,
},
["Mapa de exploración: Elección de Ardenweald completada"] = {
341224,
},
["Mapa de exploración: Elección de Maldraxxus completada"] = {
341225,
},
["Mapa de exploración: Elección de Revendreth completada"] = {
341227,
},
["Nidore Ocularis"] = {
341228,
},
["Colocar cornamenta"] = {
341229,
},
["Invocar administrador"] = {
341232,
341233,
341297,
341299,
},
["Rebosante de experiencia"] = {
341235,
},
["Vista más allá del olfato"] = {
341236,
},
["Tesoro del capataz"] = {
341237,
348233,
},
["Forma del Vacío mejorada"] = {
341240,
},
["Coro del chambelán"] = {
341245,
},
["Golpe punzante"] = {
341246,
},
["Maximizar descansos"] = {
341248,
341381,
},
["Furia truculenta"] = {
341250,
},
["Conjuro tejesombras"] = {
341267,
341290,
},
["Fracturas repentinas"] = {
341272,
},
["Ilusión: Espíritu inmortal"] = {
341276,
},
["Nacido de nuevo"] = {
341280,
341448,
},
["Clave de Oublion"] = {
341286,
},
["Reptador de Las Fauces"] = {
341289,
},
["Masticador cinéreo"] = {
341292,
},
["Rata de Las Fauces enloquecida"] = {
341293,
},
["Acechador de Las Fauces"] = {
341295,
},
["Destello de resplandor"] = {
341296,
},
["Rondador de Torghast"] = {
341298,
},
["Trampa maestra de jugador astuto"] = {
341300,
341304,
341351,
341352,
341520,
341521,
341522,
},
["Mordisqueador lavanda"] = {
341301,
},
["Voluntad de Remornia"] = {
341302,
},
["Escombros fracturados"] = {
341305,
341306,
341307,
378836,
378858,
378861,
378984,
387941,
387945,
387956,
387962,
388027,
388028,
388036,
388041,
388043,
392856,
392858,
392859,
392860,
392863,
392864,
392866,
392869,
392876,
397620,
397701,
},
["Choque séptico"] = {
341309,
},
["Cicatrices de azotes"] = {
341310,
},
["Recuperador"] = {
341312,
378996,
},
["Ir a la Reina del Invierno"] = {
341314,
},
["Espíritu fugaz"] = {
341318,
},
["Energizar semilla de ánima"] = {
341320,
},
["Invocar acechador de recolector de ánima"] = {
341321,
},
["Disparo repelente"] = {
341323,
341346,
},
["Oscuridad descontrolada"] = {
341324,
341375,
343174,
},
["Destrucción controlada"] = {
341325,
383669,
453268,
},
["Recuento de ánima"] = {
341343,
},
["Suelo debilitador"] = {
341344,
},
["Cierre de jaula de ánima"] = {
341347,
},
["Tándem mortal"] = {
341350,
},
["Infusión profana"] = {
341358,
341456,
},
["Buscador de almas"] = {
341359,
341455,
341486,
341487,
},
["Río de tormento"] = {
341360,
341454,
341526,
341528,
},
["Llama congelada"] = {
341362,
341452,
341511,
341512,
341513,
341514,
},
["Vórtice oscuro"] = {
341363,
341461,
341523,
341524,
},
["Resguardo del archiexánime"] = {
341365,
},
["Agarre hueco"] = {
341366,
341371,
341372,
341636,
358827,
},
["Caparazón reflectante"] = {
341369,
},
["Oscuridad en desvanecimiento"] = {
341373,
},
["Reproducir escena: Muerte de la mano del coraje"] = {
341377,
},
["Lealtad extrema"] = {
341378,
},
["Represalias eternas"] = {
341379,
341665,
},
["Campo de resguardo"] = {
341382,
341384,
341525,
341527,
348547,
},
["Censura abrasadora"] = {
341391,
341419,
341426,
341731,
341732,
341733,
},
["Redirección esférica"] = {
341393,
341395,
341396,
341397,
},
["Update Player Phase/Auras After 5 Sec"] = {
341394,
},
["Juzgar penitencia"] = {
341402,
341411,
},
["Levantar con cuidado"] = {
341403,
},
["Explosión orbital"] = {
341404,
341405,
341406,
},
["Seguidor: Secutor Mevix"] = {
341412,
},
["Seguidor: Gunn Gargantaósea"] = {
341413,
},
["Seguidora: Rencissa la Dínamo"] = {
341414,
},
["Seguidor: Khaliiq"] = {
341415,
},
["Aliado vulgar"] = {
341416,
341422,
},
["Seguidor: Apestín"] = {
341417,
},
["Seguidor: Rathan"] = {
341418,
},
["Hoja del hechicero"] = {
341420,
},
["Manto de ritualista"] = {
341424,
},
["Alquiler"] = {
341425,
},
["Tinte de amatistina"] = {
341428,
},
["Activar forja de vínculos"] = {
341431,
},
["Fuego llameante"] = {
341433,
341578,
341579,
341589,
},
["Efecto terrenal"] = {
341434,
},
["Confluencia de elementos"] = {
341446,
},
["Enjambre evolucionado"] = {
341447,
},
["Liderando la manada"] = {
341450,
377835,
},
["Nacido de lo salvaje"] = {
341451,
},
["9.0 Pre-Launch Maw Affix"] = {
341462,
},
["Listo para lanzar"] = {
341464,
369578,
369836,
},
["¡Lánzame bien alto!"] = {
341465,
},
["¡Lánzame bajo!"] = {
341466,
},
["¡Lánzame a la izquierda!"] = {
341467,
},
["¡Lánzame a la derecha!"] = {
341468,
},
["Parasol encantado"] = {
341469,
},
["Lanzamiento por el aire"] = {
341470,
},
["Metralla devastadora"] = {
341480,
341481,
},
["Impacto fracturado"] = {
341482,
341484,
},
["Luz de sangre"] = {
341489,
343306,
343384,
344234,
344235,
346301,
},
["El farol de sangre"] = {
341490,
341684,
341690,
343303,
344124,
344126,
345307,
},
["Apariciones sombrías"] = {
341491,
},
["Bichóbito inmortal"] = {
341493,
},
["Rata de Las Fauces putrefacta"] = {
341494,
},
["Zarpafilada"] = {
341495,
},
["Indumentaria: Autoridad cosida de Maldraxxus"] = {
341496,
},
["Buscamuerte"] = {
341497,
},
["Fabricar la indumentaria: Autoridad cosida de Maldraxxus"] = {
341498,
},
["Indumentaria: Prontitud cosida de Maldraxxus"] = {
341499,
},
["Fabricar la indumentaria: Prontitud cosida de Maldraxxus"] = {
341500,
},
["Indumentaria: Astucia cosida de Maldraxxus"] = {
341501,
},
["Fabricar la indumentaria: Astucia cosida de Maldraxxus"] = {
341502,
},
["Indumentaria: Razón cosida de Maldraxxus"] = {
341503,
},
["Fabricar la indumentaria: Razón cosida de Maldraxxus"] = {
341504,
},
["Un par reunido"] = {
341505,
341506,
341507,
341508,
},
["Despeine"] = {
341515,
},
["Tembleque"] = {
341516,
1249735,
},
["Gormito faucespina"] = {
341519,
},
["Envuelto en sombras"] = {
341529,
341530,
382515,
386165,
},
["Decisiones rápidas"] = {
341531,
382503,
},
["Ejecución apresurada"] = {
341534,
378803,
},
["Preparado para todo"] = {
341535,
},
["Katar envenenado"] = {
341536,
},
["Acero certero"] = {
341537,
},
["Amputar y destrozar"] = {
341538,
},
["Venenos letales"] = {
341539,
},
["Triple amenaza"] = {
341540,
1214935,
},
["Tentar a la suerte"] = {
341546,
},
["Dagas profundas"] = {
341549,
341550,
382517,
383405,
},
["Bombardeo de natopiedra"] = {
341555,
341558,
341561,
341563,
353233,
},
["Ejecución planeada"] = {
341556,
382508,
},
["Estilete staccato"] = {
341559,
382509,
},
["Venas perforadas"] = {
341567,
341572,
382518,
394254,
426602,
},
["Núcleo de alma aullante"] = {
341576,
},
["Ráfaga de lamentos"] = {
341580,
},
["Propagador de añublo experimental"] = {
341582,
341588,
341613,
},
["Pena de muerte de la Mirada del Carcelero"] = {
341584,
},
["Tomas prestado un propagador de añublo experimental."] = {
341585,
},
["Líquido experimental"] = {
341591,
},
["Alarido de dolor"] = {
341596,
397892,
},
["Ilusión: Resolución inquebrantable"] = {
341598,
},
["Coro de almas muertas"] = {
341602,
341645,
341646,
348979,
},
["Vista perforavelos"] = {
341607,
},
["Retorno a la existencia"] = {
341614,
},
["Boost Experience - BfA / Shadowlands - Gryphon Teleport"] = {
341618,
},
["Exponer cognición"] = {
341623,
},
["Parasol de la condesa"] = {
341624,
},
["Exponer corazón"] = {
341625,
},
["Desaparición de alma"] = {
341626,
341633,
344948,
},
["Aplicar líquido experimental"] = {
341627,
341628,
},
["Caída con parasol"] = {
341630,
341677,
341680,
431962,
431995,
431999,
432002,
},
["Sobrecarga experimental"] = {
341632,
},
["Moco iridiscente"] = {
341635,
},
["Correpecados de la corte"] = {
341639,
},
["Página 76 del Necronomi-ñam"] = {
341641,
},
["Carne ambulante de Emeni"] = {
341650,
},
["¡Juguemos al pilla pilla!"] = {
341657,
341702,
},
["Una parte de muchas"] = {
341658,
341700,
},
["Larvas agradecidas"] = {
341664,
},
["Salpicadura de larvas"] = {
341666,
341668,
},
["Imbuir semilla catalizadora"] = {
341670,
},
["Vapuleo acorazado"] = {
341672,
},
["Filacteria en miniatura"] = {
341673,
341674,
},
["Barrido de estigia"] = {
341675,
},
["Parasol negro elegante"] = {
341678,
},
["Parasol morado deteriorado"] = {
341682,
},
["Invocar farol"] = {
341686,
341687,
},
["Lanzar farol"] = {
341689,
},
["Cabeza arrojadiza"] = {
341698,
342782,
},
["Amplificador resonante"] = {
341710,
},
["Estatuillas gritonas"] = {
341721,
},
["Ira del campeón congelado"] = {
341724,
341725,
377076,
377077,
},
["Calmar alma"] = {
341726,
350067,
},
["Restaurar piedra"] = {
341735,
},
["Reiniciar misiones de rastreo"] = {
341736,
348122,
},
["Fractura auditiva"] = {
341737,
341738,
},
["Orbe de cambio improbable"] = {
341745,
},
["Enraizado en ánima"] = {
341746,
},
["Miseria sobrecogedora"] = {
341747,
},
["Extracción violenta"] = {
341751,
341752,
341759,
},
["Cazador de almas colgante"] = {
341753,
341754,
341756,
},
["En crecimiento"] = {
341755,
},
["¡Viscosín!"] = {
341757,
},
["Sustento cambiante"] = {
341762,
341763,
},
["Orbe volátil"] = {
341764,
341768,
},
["Can oscuro cosido para la guerra"] = {
341766,
},
["Pincho de tumba"] = {
341771,
},
["Mensaje ancestral"] = {
341773,
},
["Crinoscura vientofuerte"] = {
341776,
},
["Tejido incorpóreo"] = {
341780,
341783,
},
["Perforapeste"] = {
341785,
341786,
},
["Portal de Thros"] = {
341789,
},
["Llamar pestelín"] = {
341790,
},
["Apestado."] = {
341792,
341793,
},
["Aura de llave"] = {
341794,
},
["Pestelín"] = {
341797,
},
["Marca de inestabilidad"] = {
341798,
341799,
},
["Charco estigio"] = {
341803,
341809,
341812,
346818,
},
["Contemplación comedida"] = {
341804,
341824,
343290,
},
["Ídolo retorcido"] = {
341805,
},
["Reloj de arena retorcido"] = {
341813,
341814,
},
["Égida de las almas perdidas"] = {
341817,
341818,
},
["Abrir prisión de almas"] = {
341819,
},
["Entrar en la gesta"] = {
341823,
},
["Geist pútrido"] = {
341825,
},
["Descarga estigia"] = {
341828,
},
["Llamada estigia"] = {
341830,
341831,
341832,
341846,
341847,
341848,
},
["Lista de peticiones: Aura de forzar lanzamiento"] = {
341835,
351514,
352905,
360924,
},
["Bastón del Prelado"] = {
341836,
},
["Gloria de Bastión"] = {
341837,
341838,
},
["Ilusión: Alma trascendente"] = {
341842,
},
["Cosechar semillas"] = {
341845,
},
["Ilusión: Alma salvaje"] = {
341849,
},
["Aliento de Fríosombra"] = {
341856,
341858,
},
["Barrido helado"] = {
341871,
341872,
},
["Babas enfriadas"] = {
341883,
},
["Conversación furiosa"] = {
341888,
},
["Fervor profano"] = {
341902,
341910,
},
["Tinta cinérea"] = {
341908,
},
["Pigmento de mucosa"] = {
341909,
},
["Sierrahuesos dentada"] = {
341911,
},
["Máscara de doctor de peste"] = {
341912,
},
["Bombañón"] = {
341915,
341916,
341950,
},
["Armamento de entrenamiento"] = {
341925,
},
["Succionador de esencia"] = {
341951,
341953,
},
["Las manos espectrales de Arcadne"] = {
341954,
341955,
},
["Ruido de muchedumbre"] = {
341956,
},
["Incubar peste"] = {
341959,
},
["Invocando a Emeni"] = {
341961,
},
["Contrición forzosa"] = {
341962,
341970,
341972,
341986,
341989,
342039,
342043,
342044,
},
["Crecimiento completado"] = {
341965,
},
["Robacorazones"] = {
341968,
},
["Descarga marchitadora"] = {
341969,
},
["Bulbo de cortesano de la noche"] = {
341971,
},
["Talismán de ráfaga de almas"] = {
341973,
341976,
341978,
},
["Esfuerzo de Corona de Hielo"] = {
341980,
},
["Esfuerzo continuo"] = {
341981,
},
["Atuendo de entrenamiento"] = {
341985,
},
["Martillo del forjador"] = {
341987,
342042,
343068,
343410,
},
["Hacha necrótica"] = {
341994,
},
["Talega de cortesano de la noche"] = {
341996,
},
["Marca de banquete de Arcadne"] = {
342008,
342024,
},
["Torrente de dagas"] = {
342010,
342014,
342020,
342140,
},
["Natopiedra fiel"] = {
342021,
342165,
342171,
348444,
},
["Máscara ritual de Arcadne"] = {
342023,
342025,
},
["Órgano rancio"] = {
342028,
342031,
},
["Catal-ojo"] = {
342032,
342035,
},
["Mataciones de Emeni"] = {
342033,
342087,
},
["Estocada tormentosa"] = {
342038,
},
["Memoria restauradora"] = {
342040,
367716,
},
["Bien entrenado"] = {
342051,
},
["Caparazón jurafauces"] = {
342057,
365594,
},
["Bendición del nexo de almas"] = {
342059,
},
["Creando arte"] = {
342062,
},
["Esporas rebotadoras"] = {
342070,
342099,
342105,
},
["Ecolocalización"] = {
342074,
342075,
342077,
342731,
373545,
373547,
409769,
412480,
412550,
412554,
},
["Un nombre menos en la lista"] = {
342085,
},
["Zona nevada"] = {
342086,
1236194,
1236412,
1236427,
},
["Llamar a miembro de la manada"] = {
342100,
},
["Seguidor: Molako"] = {
342101,
},
["Seguidor: Ispiron"] = {
342102,
},
["Seguidora: Hala"] = {
342104,
},
["Piedra del pecado venthyr"] = {
342122,
},
["Salto brutal"] = {
342124,
342125,
342126,
},
["Lluvia de sabiduría"] = {
342141,
342143,
342148,
342150,
},
["Voluble"] = {
342146,
},
["Ejemplo de liderazgo"] = {
342156,
342181,
},
["Núcleo colosal"] = {
342158,
},
["Coger núcleo"] = {
342169,
},
["Encarna el ensamblaje"] = {
342174,
342179,
342183,
},
["Insertar núcleo"] = {
342188,
},
["Bendición natopiedra"] = {
342189,
},
["El botón"] = {
342193,
},
["Llaves del maestro de canes"] = {
342195,
342220,
},
["Disolución de almas fundidas"] = {
342203,
},
["Preparar misión de rastreo de Falir"] = {
342211,
},
["Preparar a Falir"] = {
342212,
},
["Pegote gorm extrapringoso"] = {
342216,
342224,
},
["Bienvenida del príncipe caído"] = {
342217,
},
["Tocar"] = {
342222,
342568,
},
["¡Relájate!"] = {
342223,
},
["Eco Arcano"] = {
342231,
342232,
464515,
1228220,
1293543,
},
["Retar a un duelo"] = {
342236,
},
["Pruebas de reclutas"] = {
342237,
},
["Golpe de hielo"] = {
342240,
384357,
466467,
466469,
470194,
},
["Dominar el tiempo"] = {
342249,
},
["Matanza maligna"] = {
342253,
342254,
},
["Pedir fuerzas de las Sombras"] = {
342256,
342257,
342258,
342259,
342260,
},
["Lanzamiento inverso: Duelo (JDA)"] = {
342263,
},
["Venas ígneas"] = {
342266,
},
["Correr sin cansarse"] = {
342270,
342309,
},
["Orgullo del Rey del Sol"] = {
342272,
342273,
},
["Gratitud de los liberados"] = {
342276,
},
["Ungüento de sanación"] = {
342277,
},
["Lanzar néctar"] = {
342279,
},
["Codicia del Rey del Sol"] = {
342283,
342307,
},
["Control necrótico"] = {
342284,
342301,
},
["Extraer estigia"] = {
342285,
347666,
347667,
347669,
},
["Pecados menores y sufrimiento"] = {
342287,
},
["Pecados mayores y sufrimiento"] = {
342290,
},
["Falla de Las Fauces"] = {
342292,
},
["Pulso ígneo"] = {
342294,
},
["Nublo de nube pequeño"] = {
342296,
},
["Mecánico administrador"] = {
342298,
352323,
},
["Dar red"] = {
342299,
},
["Perspicacia eterna"] = {
342314,
342315,
342316,
},
["Salto de taquiones"] = {
342317,
348275,
348279,
361034,
363125,
366941,
},
["Ansia del Rey del Sol"] = {
342318,
},
["Ansia"] = {
342319,
437124,
437153,
},
["Ánima ligeramente concentrada"] = {
342320,
},
["Cambiar accesorio"] = {
342329,
},
["Absorción despiadada"] = {
342331,
},
["Cieloleno ascendido"] = {
342335,
},
["Rebuscando hongos"] = {
342337,
},
["Trampa de agujero de gusano"] = {
342338,
342339,
342340,
},
["Dolencia de agujero de gusano"] = {
342341,
},
["Envenenador"] = {
342350,
},
["Canto de Quelícera"] = {
342351,
342352,
342353,
},
["Hasta el infinito y más allá"] = {
342361,
342369,
377920,
396737,
441514,
},
["Aumento de velocidad de movimiento de espíritu fugaz"] = {
342363,
342364,
},
["Concentración de sílfide"] = {
342371,
},
["Zarcillos de sílfide"] = {
342372,
342373,
},
["Tormentos persistentes"] = {
342374,
},
["Reflexión de malicia"] = {
342376,
},
["Semillas de extinción míticas"] = {
342381,
},
["Infusión de poderío necrótico"] = {
342382,
342384,
},
["Bucle de plaga perdido de la baronesa"] = {
342387,
},
["Conducción de vehículo 2"] = {
342389,
},
["Detonador de alma de Maldo"] = {
342390,
},
["Cuchilla implacable"] = {
342391,
},
["Pisotón desafiante"] = {
342392,
342393,
},
["Polvo de duendecillo"] = {
342397,
342398,
373573,
},
["Farol de dicha de sílfide"] = {
342399,
},
["Vuelo aterrador"] = {
342400,
342401,
342403,
342407,
342408,
342545,
},
["Hada divina"] = {
342402,
},
["Rugido victorioso"] = {
342404,
},
["Champiñones hilvanados de sueños"] = {
342409,
},
["Guantes del mentemante"] = {
342411,
},
["Lombrioído"] = {
342412,
},
["Estridamentes rajado"] = {
342413,
342414,
},
["Estratagema de Talbadar"] = {
342415,
342416,
},
["Talega de ingeniería"] = {
342418,
},
["¡Encadénalos!"] = {
342419,
342420,
346955,
},
["Instrucciones de funcionamiento"] = {
342421,
},
["Armadura de danzante de espadas"] = {
342423,
342426,
},
["Salpicadura de vientos cargados de ánima"] = {
342427,
342428,
},
["Anular animación"] = {
342429,
360249,
360250,
376629,
},
["Mota de sol persistente"] = {
342432,
342433,
342434,
},
["Abrazo del sol"] = {
342435,
344412,
},
["Brebaje abultado"] = {
342444,
},
["Carbonación corrosiva"] = {
342445,
342446,
},
["Corona de flores"] = {
342447,
},
["Halo de pureza"] = {
342448,
},
["Caldo de huesos sin filtrar"] = {
342453,
},
["Protector de cráneo"] = {
342454,
},
["Lente de ojo rojo"] = {
342455,
},
["Fiebre del baile"] = {
342456,
342457,
342856,
342859,
342861,
345420,
347342,
347347,
347350,
347355,
347364,
347434,
347488,
},
["Réplica de sílfide"] = {
342458,
342459,
348631,
},
["Aluvión de jabalinas"] = {
342462,
342464,
},
["Es solo un rasguño"] = {
342463,
},
["Pájaro de la felicidad"] = {
342468,
},
["Teletransporte de Kael'thas JR a la arena"] = {
342469,
},
["Ánima profusa"] = {
342470,
342471,
},
["Teletransporte de Kael'thas JR"] = {
342473,
342475,
},
["Vuelo de fénix"] = {
342474,
},
["Atenuador de estigia"] = {
342478,
},
["Talega de seis leguas"] = {
342483,
},
["Atenuación de estigia"] = {
342484,
342485,
349931,
350884,
},
["Maestro de bandejas Stue"] = {
342487,
342490,
},
["9.0 Transportar bandeja de Maldraxxus"] = {
342491,
},
["Colocar baliza de observación"] = {
342492,
},
["Yugo psíquico"] = {
342519,
},
["Refrigerio empíreo"] = {
342520,
342521,
342523,
},
["Calcular disparos"] = {
342522,
},
["Disparos exhaustivos"] = {
342526,
342529,
345635,
},
["Potenciador neuronal de mascotas"] = {
342540,
342541,
},
["Glándula secretora de rata de Las Fauces"] = {
342546,
342547,
},
["Atiborrado de ratas de Las Fauces"] = {
342549,
342556,
},
["Dedos agostados"] = {
342552,
},
["Aparición de larvas"] = {
342553,
},
["Abominación abandonada"] = {
342558,
},
["Distorsionar estigia"] = {
342571,
347206,
347207,
},
["Trozo de tierra"] = {
342574,
342576,
342577,
342578,
342588,
},
["Cobertura de carga de cuerno"] = {
342591,
},
["Conjurar runasombra"] = {
342592,
},
["Runasombra"] = {
342593,
},
["Botín de Combatiente pecaminoso"] = {
342602,
345506,
345507,
345508,
345509,
},
["Botín de contendiente pecaminoso"] = {
342603,
},
["Botín de rival pecaminoso"] = {
342604,
},
["Botín de duelista pecaminoso"] = {
342605,
},
["Botín de Gladiador pecaminoso"] = {
342608,
},
["Inmunidad al poderío de Maldraxxus"] = {
342610,
},
["Alma salvada"] = {
342616,
},
["Golpe abominable"] = {
342618,
1238114,
},
["Inicio de gesta FTB"] = {
342622,
},
["Repeler a Kaal parte 0 v2"] = {
342624,
342627,
},
["Florecimiento Drust"] = {
342625,
342628,
342646,
342649,
},
["Gormito temible"] = {
342631,
342633,
},
["Costura malévola"] = {
342632,
342662,
},
["Catalizador cambiante"] = {
342634,
},
["Vencedor del duelo"] = {
342635,
},
["Viaje de hierro"] = {
342638,
347220,
},
["Cargado de ánima"] = {
342647,
},
["Cargado de ánima volátil"] = {
342648,
},
["Infusión de ánima volátil"] = {
342655,
},
["Consumir ánima volátil"] = {
342659,
},
["Potenciar extractor"] = {
342661,
342663,
},
["Fémur musofóbico"] = {
342664,
},
["Polilla de Arden ámbar"] = {
342666,
},
["Revoloteadora vibrante"] = {
342667,
},
["Cazador aladesierto"] = {
342668,
365050,
},
["Cérvido regio pálido"] = {
342671,
365040,
},
["PH Progenitor Spider"] = {
342677,
},
["Aleteador vespoide"] = {
342678,
365046,
},
["Aurélido estrellabismal"] = {
342680,
},
["Erupción de hoja afilada"] = {
342681,
},
["Invocación de engullidor"] = {
342682,
342683,
342684,
342687,
},
["PH Progenitor Wombat"] = {
342686,
},
["Aura de mantenimiento de engullidor"] = {
342688,
342711,
342713,
342714,
},
["Bebé rata de Las Fauces"] = {
342693,
},
["Atiborrado de ánima"] = {
342694,
355249,
355258,
355259,
356471,
},
["Mamá rata de Las Fauces"] = {
342695,
},
["Atiborrado de ánima volátil"] = {
342697,
},
["Infección de ánima volátil"] = {
342698,
},
["Añadir afijo de piedra angular: Orgullosa"] = {
342699,
},
["Festín de ánima volátil"] = {
342700,
},
["Tempestad putrefacta"] = {
342701,
342703,
342704,
342705,
342706,
},
["Carne volátil"] = {
342710,
342717,
},
["Expulsión de cólera pétrea"] = {
342712,
342722,
},
["Reproducir escena: mejora de pieza central"] = {
342716,
342724,
},
["Coacción estigia"] = {
342725,
},
["Invocar trotador de pena"] = {
342726,
},
["Montar en trotador de pena"] = {
342727,
342756,
},
["Vestido adecuadamente"] = {
342730,
},
["Festín voraz"] = {
342732,
342733,
342735,
343271,
343272,
343273,
1290505,
1290516,
1290654,
1290662,
1290722,
1310211,
},
["Fingir muerte permanente (sin animación de muerte)"] = {
342734,
},
["Taller de Remiendos"] = {
342737,
},
["Barrido voraz"] = {
342740,
343274,
},
["Zolramus"] = {
342743,
},
["¡A trompicones!"] = {
342745,
},
["Congelación criogénica"] = {
342747,
342755,
},
["Nervios congelados"] = {
342748,
},
["Carga supurante"] = {
342752,
},
["Niebla pegajosa"] = {
342757,
342758,
},
["Pergamino de burbujas"] = {
342760,
},
["Inspeccionar coaccionador jurafauces"] = {
342769,
},
["Semillas de erradicación"] = {
342770,
342776,
342777,
},
["Embozo de Xennir"] = {
342773,
},
["Poderío de abjurante"] = {
342778,
342784,
342790,
},
["Sueños cristalizados"] = {
342779,
342783,
},
["Tributo del margrave Krexus"] = {
342785,
342786,
},
["Semilla silvestre de contrabando"] = {
342789,
},
["Mini Tierras Sombrías: gran maestro Vole"] = {
342791,
},
["Base de Mini Tierras Sombrías: Gran maestro Vole"] = {
342792,
},
["Chal murmurante"] = {
342793,
342796,
},
["Llave retorcida"] = {
342799,
342801,
},
["Mejor amigo de un ensamblaje"] = {
342803,
342811,
342825,
},
["Matriz de posibilidades"] = {
342815,
},
["Máscara de fulminación"] = {
342818,
342819,
},
["Costura"] = {
342821,
1225992,
1232549,
},
["Modo difícil completado"] = {
342828,
342975,
},
["Shadowlands - Sound Squisher"] = {
342837,
},
["Talega del recolector Kash"] = {
342841,
},
["Mochila de Caída segura"] = {
342842,
},
["Gato pegajoso"] = {
342845,
},
["Mariposas"] = {
342846,
},
["Ritmo de Revendreth"] = {
342847,
},
["Sombrero de mago"] = {
342851,
},
["Desatar poder"] = {
342854,
},
["Chirrido retumbante"] = {
342862,
},
["Chirrido resonante"] = {
342863,
342864,
342865,
342866,
},
["Escudo de estasis"] = {
342874,
},
["Desaparición de clon"] = {
342877,
},
["Histornado"] = {
342878,
342880,
},
["Pretora recuperada invocada - Abandonar vehículo"] = {
342879,
},
["Polvo crepuscular"] = {
342886,
},
["Poción de paso sin trabas"] = {
342887,
},
["Paso sin trabas"] = {
342890,
},
["Explosión de carga"] = {
342892,
1233259,
},
["Mirada agorera"] = {
342893,
},
["Contendiente ascendido"] = {
342894,
},
["Monóculo de intelectual"] = {
342895,
},
["Lametón venenoso"] = {
342896,
388747,
},
["Arma de repuesto"] = {
342899,
},
["Encogerse de miedo"] = {
342900,
},
["Infusión de poder ilimitado"] = {
342901,
},
["Autoestopista"] = {
342902,
},
["Mocos estragados"] = {
342906,
342907,
},
["9.0 - Shadowlands - Vuelo a Bastión"] = {
342908,
},
["Bengala de emergencias"] = {
342909,
342910,
},
["Explosión colosal"] = {
342911,
},
["Invocar guardia de la garra"] = {
342912,
},
["Tajo de Escarcha"] = {
342922,
},
["Hoja purulenta"] = {
342925,
},
["Estado de caza: presa"] = {
342940,
},
["Estado de caza: depredador"] = {
342942,
},
["Presencia proyectada"] = {
342950,
},
["Comprobación de estado de recompensas de caza"] = {
342959,
342960,
},
["Acometida perruna"] = {
342963,
342965,
},
["Barrera de colágeno"] = {
342980,
},
["Hebras de pureza"] = {
342981,
342983,
342993,
342996,
},
["Respuesta incorrecta"] = {
342982,
345057,
1287951,
},
["Efigie tempespiedra"] = {
342985,
},
["Reprimenda del vigía"] = {
342987,
},
["Barrido ciego"] = {
343005,
},
["Visita inoportuna"] = {
343007,
343008,
},
["Recompensas de caza"] = {
343015,
347101,
347178,
347179,
347180,
348752,
348753,
348754,
348755,
},
["Carga vil mejorada"] = {
343017,
},
["Descenso mortal"] = {
343020,
343021,
},
["Segunda escena de batalla aérea"] = {
343030,
},
["Teletransporte primordial"] = {
343033,
344666,
344668,
344669,
344670,
345883,
345886,
345887,
},
["Arcanos desatados"] = {
343041,
},
["Caparazón mágico"] = {
343046,
},
["Preparar a Ohm"] = {
343052,
},
["Perforacadáveres"] = {
343053,
},
["Haz de perforacadáveres"] = {
343054,
},
["Ataque trinchante"] = {
343055,
},
["Cañón de purificación"] = {
343056,
354667,
},
["Rompeesperanzas maestro"] = {
343061,
},
["Carga divina"] = {
343064,
343065,
343071,
343079,
},
["Descarga de vida"] = {
343069,
},
["Cadáver perforado"] = {
343074,
343075,
},
["Pincho endurecido"] = {
343078,
343080,
343081,
},
["Tajo de dechado"] = {
343083,
},
["Shuriken rebotador"] = {
343085,
343086,
},
["Lágrimas de pesar"] = {
343091,
343092,
343093,
343094,
},
["Aliento estigio"] = {
343098,
},
["Marca del artesano I"] = {
343099,
343184,
343195,
343204,
343679,
343684,
343691,
343697,
},
["Marca del artesano II"] = {
343100,
343185,
343193,
343202,
343678,
343683,
343689,
343696,
},
["Frío punzante"] = {
343101,
},
["Marca del artesano III"] = {
343102,
343186,
343192,
343201,
343677,
343695,
},
["Marca del artesano de la isla encadenada"] = {
343103,
343188,
343189,
343200,
343676,
343694,
},
["Quemadura"] = {
343104,
358238,
376956,
428661,
428663,
1306449,
1306450,
},
["Un eco en la oscuridad"] = {
343106,
},
["Tañido de campana de vísperas"] = {
343107,
},
["Victoria importante"] = {
343108,
},
["Victoria menor"] = {
343109,
},
["Explosión de antorcha"] = {
343112,
},
["Redención para el redentor"] = {
343114,
343116,
345633,
},
["Sello del Cruzado"] = {
343115,
385723,
385728,
416770,
416771,
},
["Sentencia de Rectitud"] = {
343117,
},
["Réquiem lastimero"] = {
343119,
},
["Atticus"] = {
343123,
},
["Alijo gigantesco de tesoro épico"] = {
343124,
},
["Baluarte de alma del pecado"] = {
343126,
343135,
},
["Regresa a la superficie"] = {
343133,
},
["Hacha oscura"] = {
343138,
},
["Magma de estigia"] = {
343146,
},
["Brebaje de calor muerto"] = {
343148,
},
["Pisotón desdeñoso"] = {
343149,
},
["Runa congelante de almas"] = {
343158,
343166,
343172,
},
["Bichoespina"] = {
343161,
},
["Piedra en erupción"] = {
343162,
343164,
343319,
},
["Quedar bichoespinado"] = {
343163,
},
["Teletransporte al fondo"] = {
343168,
},
["Nova de Escarcha mejorada"] = {
343183,
},
["Fuerza de Fuego"] = {
343191,
},
["Tañido de fatalidad"] = {
343203,
},
["Golpe de caos mejorado"] = {
343206,
},
["Cuchilla enfocada"] = {
343207,
},
["Contendiente deshonrado"] = {
343210,
},
["Proyección de entrenamiento"] = {
343213,
343218,
},
["Fragmentos óseos fracturados"] = {
343220,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
