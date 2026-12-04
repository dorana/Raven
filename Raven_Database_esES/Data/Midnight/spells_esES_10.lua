local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esES" then return end

local spells = {
["Despertar del Sueño"] = {
207634,
},
["Despertar del Ensueño"] = {
207636,
207814,
},
["Invocar prole feroz"] = {
207638,
},
["Invocar mensajero tras gesta"] = {
207653,
},
["Heridas de pesadilla"] = {
207662,
},
["Mirada de la Pesadilla"] = {
207663,
210931,
219030,
219031,
},
["Último aliento de Anund"] = {
207664,
215209,
215210,
},
["Sigilos concentrados"] = {
207666,
},
["Acechadracos"] = {
207670,
207671,
},
["Presencia del guardián"] = {
207672,
},
["Rastreador de energía"] = {
207677,
229929,
234632,
236630,
236633,
236634,
239338,
268745,
270561,
282737,
282745,
282747,
282749,
282752,
286645,
287213,
287243,
296465,
348739,
},
["Disolver"] = {
207679,
209267,
218089,
228572,
233280,
233680,
237075,
253647,
271721,
274467,
307472,
307478,
335910,
336481,
336553,
358125,
368161,
373572,
373574,
373575,
373576,
373577,
373621,
447249,
1223872,
1230573,
1231037,
1233506,
1233690,
1246992,
1251980,
1266417,
1292629,
1301414,
},
["Descender al Trono de las Mareas"] = {
207683,
},
["Trampavid"] = {
207686,
},
["Invocar tótem de trampavid"] = {
207687,
},
["Cuartel"] = {
207688,
218416,
227295,
282317,
285158,
},
["Invocar a Ursol"] = {
207691,
},
["Cinidaria, la Simbionte"] = {
207692,
},
["Golpe de simbionte"] = {
207694,
},
["Corcho de lata de gusanos"] = {
207695,
231291,
},
["Corcho de cabeza de gato de juguete"] = {
207696,
231319,
},
["Corcho de pato"] = {
207698,
231341,
},
["Corcho de múrloc"] = {
207699,
231349,
},
["Corcho descomunal"] = {
207700,
},
["Locura de Mangaza"] = {
207701,
},
["Oscuro"] = {
207702,
207759,
278372,
},
["Aclarar"] = {
207703,
},
["Demonio veloz"] = {
207704,
},
["Engendrar lobos"] = {
207708,
},
["Sangrita"] = {
207711,
207757,
209984,
211664,
211682,
1218128,
1224133,
},
["Aumentar nivel de objeto"] = {
207713,
208142,
211996,
211997,
240855,
240857,
240858,
428324,
436448,
436449,
436450,
436451,
436452,
436453,
436454,
440514,
440538,
1219105,
},
["Contemplar el Vacío"] = {
207720,
},
["Toque doloroso de las gemelas"] = {
207721,
207724,
237373,
},
["Mochila de viajero"] = {
207725,
},
["Descarga repugnante"] = {
207729,
},
["¡Hidromiel ideal!"] = {
207733,
},
["Infusión de mugre"] = {
207734,
},
["Duelo sombrío"] = {
207736,
207756,
210558,
},
["Fatalidad y oscuridad"] = {
207737,
},
["Arder vivo"] = {
207739,
207760,
},
["Llave de Kalyndras"] = {
207745,
},
["Evento - Azuregos sanado"] = {
207750,
},
["Transformación de Azuregos"] = {
207752,
207763,
207897,
},
["Invocar a Azuregos"] = {
207754,
207755,
207838,
211724,
211725,
},
["Control de sangrita"] = {
207761,
209985,
},
["Suero de la Pesadilla"] = {
207764,
},
["Crédito de logro"] = {
207766,
215376,
219241,
220169,
220171,
232699,
232700,
233346,
253603,
261953,
261968,
296413,
298285,
314181,
328803,
366295,
1223307,
},
["Corazón de piedra de Ayala"] = {
207767,
},
["Impacto del Vacío"] = {
207768,
207813,
448065,
448066,
448071,
1220608,
1220611,
1220614,
1223166,
1223167,
1233881,
1233882,
1233903,
1233905,
1233943,
1234077,
1234078,
1234090,
1247615,
1247616,
1248084,
1262086,
1262087,
1277775,
1279518,
1279805,
1288181,
},
["Liberación de El Gris"] = {
207774,
207828,
},
["Furia de Fujieda"] = {
207775,
207776,
},
["Chaparrón"] = {
207778,
252159,
363895,
363897,
462486,
462488,
462603,
1252978,
},
["Ira de Ceann-Ar"] = {
207779,
207780,
},
["Ritual de los vientos"] = {
207781,
},
["Invocar a Allari la Devoraalmas"] = {
207795,
},
["Invocar oponente"] = {
207796,
207823,
207829,
253669,
255336,
262608,
},
["Engendro de Sentencia divina"] = {
207799,
},
["Tomado por la Oscuridad"] = {
207801,
},
["Baliza de señalización"] = {
207806,
},
["Vínculo abisal"] = {
207810,
207811,
207812,
},
["Frasco de la noche solemne"] = {
207815,
208182,
210385,
215224,
},
["Aura de pistola"] = {
207817,
},
["Nova corruptora"] = {
207830,
225896,
},
["Gran trígono"] = {
207831,
},
["Conjunción"] = {
207832,
},
["Guanteletes de escama tormentosa de Kakushan"] = {
207841,
207844,
},
["Manos sacrificadas de Kargath"] = {
207845,
207846,
},
["Descenso en picado vil"] = {
207847,
},
["Bestia interior"] = {
207852,
207854,
207855,
},
["Contaminación ennegrecida"] = {
207853,
},
["La segunda prueba"] = {
207858,
},
["Descarga oscurecida"] = {
207859,
},
["Abandono"] = {
207860,
208172,
210060,
},
["Seísmo"] = {
207863,
369611,
1250766,
1250767,
1250959,
},
["Aura de tormenta"] = {
207864,
207869,
207875,
},
["Fragor"] = {
207867,
},
["Capturar recipiente"] = {
207882,
208364,
},
["Transformación de aparecido"] = {
207884,
},
["Cristalino"] = {
207885,
309463,
},
["Encuentro de Erunak y Murky"] = {
207894,
},
["Invocar objetivo defensivo"] = {
207902,
},
["Ráfaga de lava rompehielo"] = {
207904,
},
["Miembro del grupo de Lea"] = {
207905,
208528,
},
["Intensidad ardiente"] = {
207906,
207907,
215813,
215815,
215816,
},
["Discurso de Otoño Nublo"] = {
207911,
},
["Engendro de Bilaal"] = {
207916,
},
["Andanada apestada"] = {
207920,
207978,
},
["Estado de manos de diablillo"] = {
207929,
},
["Aura de barra de hechizos: barra de metal"] = {
207931,
},
["Piedra lacrimal de Elune"] = {
207932,
},
["Verter escoria"] = {
207934,
},
["Aura de barra de hechizos: escoria fundida"] = {
207935,
},
["Aura de barra de hechizos: molde"] = {
207936,
},
["Ursol"] = {
207937,
},
["Edraith, ataduras de Aglaya"] = {
207943,
},
["Cólera de la Luz por defecto"] = {
207945,
},
["Cólera de la Luz"] = {
207946,
207947,
207948,
208011,
208039,
214858,
215795,
219016,
219017,
219070,
219088,
373178,
1256367,
1256368,
1256369,
1256370,
1256371,
},
["Controlando"] = {
207949,
211759,
251385,
251387,
251566,
255574,
263791,
272689,
442390,
},
["Golpe oscuro de Sacrolash"] = {
207952,
207953,
337111,
386986,
},
["Llamas de reproche"] = {
207960,
},
["Chispa de cólera"] = {
207966,
},
["Fragmento de El Exodar"] = {
207970,
},
["Ira dirigida"] = {
207982,
},
["Nube sombría"] = {
207986,
207987,
},
["Mayla Monte Alto está cerca"] = {
207992,
},
["Cólera de la Luz controlada"] = {
207993,
207996,
},
["Ojo del Vacío Abisal"] = {
207994,
},
["Fuego de El Vacío Abisal"] = {
207995,
},
["Cadenas heladas"] = {
207997,
208003,
232730,
414191,
414192,
},
["Escalofrío de El Vacío Abisal"] = {
207998,
},
["Choque de El Vacío Abisal"] = {
207999,
},
["Comenzar la prueba"] = {
208000,
228814,
},
["Poder contenido"] = {
208002,
246978,
},
["Construir tropa - Estudiante de Xuen - Iniciado del tigre"] = {
208017,
},
["Construir tropa - Estudiante de Chi-Ji - Iniciado de la grulla"] = {
208019,
},
["Invocar a Mayla"] = {
208022,
208023,
},
["Invocar a Cielogrís"] = {
208024,
208025,
},
["Vinculación del Vacío"] = {
208026,
462661,
1243863,
1243881,
},
["Eclipse de Katsuo"] = {
208045,
},
["Bilis vil"] = {
208049,
251018,
281720,
281721,
},
["Secreto de Sephuz"] = {
208051,
208052,
226262,
228005,
234867,
236763,
},
["Invocar a Kal"] = {
208053,
},
["Liberación cronométrica"] = {
208061,
},
["Invocar animales"] = {
208062,
},
["Invocar a Angus Puño de Hierro"] = {
208063,
208417,
},
["Luz de T'uure"] = {
208065,
210807,
},
["Invocar oso"] = {
208066,
210585,
423783,
471990,
471993,
1225858,
},
["Destruir artefacto: Cólera de la Luz"] = {
208067,
},
["Cancelar Invocar oso"] = {
208070,
208074,
208077,
},
["Invocar roc"] = {
208073,
},
["Invocar felino"] = {
208076,
329850,
329851,
329885,
329888,
423802,
},
["Demonio de las Sombras parasitario"] = {
208079,
208641,
210425,
221087,
221089,
},
["Brazaletes de asalto de Rhonin"] = {
208080,
208081,
},
["Invocar a Sylara Corazón de Sombras"] = {
208084,
},
["Cuchilla de Fríosombra"] = {
208088,
},
["Estratagema intemporal"] = {
208091,
},
["Adelee habla con Erunak"] = {
208096,
},
["Imagen de Kalec"] = {
208097,
},
["Toque ardiente de Koralon"] = {
208099,
},
["Iniciar conversación de combate"] = {
208104,
243034,
},
["Conversación próxima al inicio"] = {
208105,
},
["Conversación media"] = {
208106,
},
["Conversación próxima al final"] = {
208107,
},
["Conversación de muerte de Ysera"] = {
208108,
},
["Enfado"] = {
208115,
},
["Gran enfado"] = {
208117,
},
["¡No haces más que EMPEORARLO!"] = {
208122,
},
["Cancelar aura de seguimiento"] = {
208124,
228351,
232891,
241335,
},
["Hechizo compartido de invasión completada/abandono de la Legión"] = {
208129,
},
["Invocar cristal atenuante"] = {
208132,
208136,
},
["Hechizo compartido de invasión completada/abandono de la Legión 2"] = {
208138,
},
["Encender fuego"] = {
208143,
215625,
1275548,
},
["Inicio"] = {
208144,
211066,
271648,
271941,
272068,
292066,
342976,
421539,
423655,
423812,
424511,
425367,
425797,
425877,
426103,
432906,
432960,
},
["Enviar inicio"] = {
208145,
228476,
},
["Agarre de lady Vashj"] = {
208146,
208147,
},
["Aparición de viaje espiritual"] = {
208150,
},
["Cancelar Invocar cristal atenuante"] = {
208155,
},
["Teletransporte a meseta"] = {
208156,
},
["Niebla de viaje espiritual"] = {
208160,
},
["Draugr, faja del rey eterno"] = {
208161,
224166,
},
["Teletransporte a sepulcro"] = {
208162,
},
["Brebaje de tormenta"] = {
208163,
208169,
208187,
218569,
218574,
233192,
},
["Liberar recipiente"] = {
208164,
},
["Alma marchitadora"] = {
208165,
1253842,
1253844,
1293781,
},
["Agarre de Illidan: lanzar"] = {
208173,
},
["Peso de la tierra"] = {
208177,
},
["Los Baldíos - Zona de rescate 1"] = {
208178,
208180,
},
["Hechizo compartido de finalización/abandono 2"] = {
208183,
},
["Hechizo compartido de finalización/abandono 1"] = {
208184,
208311,
},
["Cabra Cuernogris"] = {
208185,
},
["Presencia oscura"] = {
208186,
208196,
216264,
216265,
368986,
1227624,
},
["El atrapasueños esmeralda"] = {
208190,
224706,
},
["Esencia de infusión"] = {
208191,
},
["Mosquete recortado"] = {
208193,
},
["Furia aislada"] = {
208194,
208201,
208203,
208211,
},
["Cabra atada"] = {
208198,
},
["Energía vil manipulada"] = {
208199,
},
["Eliminar cuerda"] = {
208204,
},
["Muda intacta de Nazjatar"] = {
208207,
},
["Abalanzadores Ailuro"] = {
208209,
226014,
},
["Evento de salvar a Hiro"] = {
208212,
208233,
208234,
208235,
208236,
},
["Previsión de Norgannon"] = {
208213,
208215,
234797,
236373,
236374,
236375,
236380,
236430,
236431,
1221409,
1221410,
1221413,
1221414,
1221415,
},
["Resistencia de Skysec"] = {
208218,
208219,
},
["Sabiduría de Aman'thul"] = {
208220,
208221,
214062,
},
["Tajo de sable"] = {
208222,
208223,
224807,
257616,
294741,
324405,
324406,
1233918,
1265475,
},
["Tromba de mosquete"] = {
208226,
208227,
},
["Determinación dual"] = {
208228,
},
["Invocar a Hiro: Invocar"] = {
208238,
},
["Invocar a Hiro"] = {
208239,
208421,
},
["Agresión"] = {
208248,
},
["Busto parlante de Kanthor"] = {
208249,
},
["Esencia de G'Hanir"] = {
208253,
214845,
218889,
},
["Conducto de poder Arcano"] = {
208274,
210466,
},
["Infestación debilitadora"] = {
208278,
},
["Promesa de Elune, diosa de la luna"] = {
208283,
},
["Poder de Elune, diosa de la luna"] = {
208284,
},
["Forma de pesadilla"] = {
208288,
208289,
},
["Polvo de pesadilla"] = {
208290,
},
["Clon de espejo negativo"] = {
208293,
},
["Viaje en clon de espejo negativo"] = {
208296,
208297,
},
["Hojas de Guerra Aldrachi"] = {
208299,
208300,
208301,
208302,
208325,
225107,
},
["Nidada del Formaferal"] = {
208319,
},
["Desafío de Toranaar"] = {
208323,
},
["Recuperar anillo"] = {
208327,
},
["Controlado mentalmente"] = {
208330,
},
["Añadiendo veneno"] = {
208331,
208333,
},
["Drenando..."] = {
208334,
208335,
234072,
234073,
},
["Encierro eterno de Elize"] = {
208342,
},
["Ruptura del Vacío"] = {
208345,
301395,
1249708,
1252156,
1261246,
1261249,
1262036,
1263730,
1263964,
1263965,
1270184,
1279889,
1279890,
1279931,
1283465,
},
["Descarga corrupta"] = {
208355,
208362,
208363,
208385,
208386,
208387,
212124,
},
["Llamar a águila esquelética"] = {
208357,
},
["Héroe de la Alianza"] = {
208359,
},
["Sobrecargando"] = {
208367,
208368,
283390,
293932,
328685,
328719,
412253,
1242835,
1270573,
1281883,
1293942,
1298106,
},
["Ecos del Vacío"] = {
208369,
208413,
213531,
213534,
213650,
215668,
215669,
215875,
215879,
215906,
215918,
216295,
279157,
317092,
},
["Fase 3: conversación de introducción"] = {
208377,
224967,
},
["Conversación de final de fase"] = {
208379,
224951,
},
["Tinieblas Necroscuro"] = {
208392,
250243,
},
["Invocar a Li Li Cerveza de Trueno"] = {
208397,
},
["Voluntad de Valeera"] = {
208402,
208403,
},
["Hielosombra volátil"] = {
208405,
208406,
208409,
},
["Flecha"] = {
208407,
372516,
373099,
373100,
373102,
373103,
373104,
373105,
373115,
373117,
373118,
373119,
},
["Furia desatada de Liadrin"] = {
208408,
208410,
},
["Invocar a Sylara"] = {
208419,
},
["Efecto de montar disco"] = {
208423,
},
["Embozo de la Pesadilla"] = {
208424,
209951,
209957,
},
["Succionando magia"] = {
208427,
210241,
436106,
459462,
1257936,
},
["Trasteando"] = {
208428,
210922,
},
["Corrupción: Descenso a la locura"] = {
208431,
},
["Andar del sátiro de las Sombras"] = {
208436,
208440,
224914,
},
["Preparando..."] = {
208439,
409650,
438979,
439170,
},
["Garrasangre"] = {
208451,
208465,
},
["Ídolo de las Sombras"] = {
208462,
208463,
},
["Vapuleo necrótico"] = {
208470,
},
["Levantar sospechas"] = {
208478,
248709,
254335,
276677,
307006,
333669,
351415,
442045,
},
["Invocar al Consejo"] = {
208479,
},
["Héroe de la Horda"] = {
208489,
253081,
},
["Aparece Krosus"] = {
208495,
},
["Poder contenido - Activador de conversación"] = {
208497,
},
["Temblor de cámara tras terremoto 3s"] = {
208509,
223751,
},
["Alma cristalizada"] = {
208510,
},
["Adiós de la Legión"] = {
208511,
},
["Costa Abrupta completa"] = {
208513,
208516,
},
["Invocar a Lea"] = {
208521,
},
["Protector eléctrico"] = {
208534,
},
["Camino esmeralda"] = {
208538,
},
["Baluarte rúnico"] = {
208542,
208544,
208547,
209177,
209307,
},
["Espíritus angustiados"] = {
208545,
208546,
213897,
213898,
216961,
},
["Invocar vehículo elevador"] = {
208560,
},
["Salir del elevador"] = {
208565,
},
["Esencia corruptora"] = {
208568,
208569,
317358,
1233526,
1241520,
1242262,
1242264,
1261531,
},
["Némesis"] = {
208579,
208605,
208607,
208608,
208609,
208610,
208611,
208612,
208613,
208614,
270471,
},
["Cámara de elevador"] = {
208580,
},
["Comiendo..."] = {
208584,
208585,
},
["Paso de la Pesadilla"] = {
208586,
208688,
},
["Teletransporte: jefe cambiaformas"] = {
208587,
},
["Teletransporte: jefe árbol malvado"] = {
208588,
},
["Teletransporte: jefe dragón pestilente"] = {
208591,
},
["Teletransporte: Dragones de la Pesadilla"] = {
208592,
},
["Teletransporte: jefe Xavius"] = {
208593,
},
["Teletransporte: jefe Cenarius"] = {
208594,
},
["Teletransporte: jefe Ursoc"] = {
208595,
},
["Pelambre de Petrapiel curtida"] = {
208596,
},
["Visión brumosa"] = {
208597,
},
["Explosión corruptora"] = {
208599,
},
["Suspiro de la Pesadilla"] = {
208620,
},
["Fuerza retorcida"] = {
208622,
352047,
352049,
363241,
},
["Respiración de letargo"] = {
208627,
},
["Humo durmiente"] = {
208629,
},
["Invocar barca"] = {
208631,
258829,
287708,
},
["Selector de afijo de engendro poco común"] = {
208636,
},
["Cristal de reemplazo de Kalec"] = {
208638,
},
["Águila centinela"] = {
208643,
},
["Destierro de águilas"] = {
208649,
},
["Mareado por el vuelo"] = {
208651,
},
["Bestia temible: halcón"] = {
208652,
208679,
208684,
208819,
240698,
},
["Oleada carroñera"] = {
208658,
208671,
208672,
},
["Anillo arcanético"] = {
208659,
208666,
208675,
208807,
208808,
208809,
209330,
225650,
228877,
228881,
229107,
229109,
232881,
232882,
},
["Teletransporte a: Escorpión de cristal"] = {
208660,
},
["Teletransporte a: anomalía cronomática"] = {
208661,
},
["Teletransporte a: avizor Arcano"] = {
208662,
},
["Teletransporte a: hoja de hechizo"] = {
208663,
},
["Teletransporte a: Señor del Terror"] = {
208664,
},
["Teletransporte a: astromante"] = {
208665,
},
["Teletransporte a: botánico"] = {
208667,
},
["Teletransporte a: señor de la fatalidad"] = {
208668,
},
["Teletransporte a: Magistrix"] = {
208669,
},
["Teletransporte a: Gul'dan"] = {
208670,
},
["Invocar a narrador"] = {
208676,
215170,
},
["Envolturas de esponja vegetal"] = {
208681,
},
["Aprende Medallón de Gladiador"] = {
208682,
},
["Medallón de Gladiador"] = {
208683,
277179,
336126,
},
["Rugido desintegrador"] = {
208685,
},
["Lista de fórmulas: encantamiento de capas"] = {
208686,
},
["Conversación de introducción de mazmorra"] = {
208687,
240707,
},
["Engaño del Señor del Terror"] = {
208692,
208693,
228224,
},
["Fórmula: traumatizador Ley"] = {
208698,
},
["Acrimonia de Al'Akir"] = {
208699,
},
["Invocar dríade y antárbol"] = {
208700,
},
["Servicio de Sanguino"] = {
208706,
},
["Voluntad de la Naturaleza"] = {
208707,
},
["Miembro del grupo de Mylune"] = {
208708,
},
["Lección de Razuvious"] = {
208713,
},
["Miembro del grupo del depositario"] = {
208716,
},
["Martillo Maldito de mano izquierda activo"] = {
208717,
},
["Lista de fórmulas: encantamiento de anillos"] = {
208718,
},
["Ecos del Gran Cataclismo"] = {
208722,
208723,
336215,
336217,
384087,
384088,
},
["Vapuleo aplastante"] = {
208724,
},
["Tentáculos de agonía"] = {
208727,
},
["Disolución del Martillo Maldito de mano izquierda"] = {
208729,
},
["Acechadores viles"] = {
208736,
},
["Hacia la oscuridad"] = {
208737,
360319,
363275,
363276,
},
["Núcleo cargado de Emalon"] = {
208741,
208742,
},
["Corrupción: Sombras aplastantes"] = {
208748,
208860,
},
["Invocar acechadores viles"] = {
208757,
208758,
208759,
208761,
},
["Magullador"] = {
208762,
},
["Redención de Nobundo"] = {
208763,
208764,
},
["Actualizar cambio de fase y desapariciones de invocaciones (Creador de demonios)"] = {
208768,
},
["Flor"] = {
208773,
211112,
226738,
226744,
226751,
226753,
228292,
},
["Restabilizadores elementales"] = {
208776,
208777,
},
["Aura de alce guardián"] = {
208781,
},
["Nueva voluntad de Koltira"] = {
208782,
208783,
},
["Uvanimor, el Horripilante"] = {
208786,
208800,
},
["Máscara de fiesta encantada"] = {
208791,
208824,
1219468,
},
["Destruir artefacto: Garras de Ursoc"] = {
208792,
},
["Abandonar Cuando los sueños se convierten en pesadillas"] = {
208797,
208798,
208799,
},
["Aura de distorsión"] = {
208801,
208835,
},
["Corrosión del alma"] = {
208802,
212140,
228265,
470218,
},
["Piedra rúnica"] = {
208811,
268500,
277867,
},
["Activar piedra rúnica"] = {
208815,
208816,
216204,
},
["Arnés improvisado"] = {
208817,
208820,
},
["Locura de Streten"] = {
208821,
208822,
},
["Estabilizadores biónicos Mo'arg"] = {
208826,
},
["Inquina de los semigigantes"] = {
208827,
},
["Inquina descomunal"] = {
208828,
},
["Carcelero"] = {
208831,
209593,
212275,
},
["Crédito de muertes: Portal de El Cruce #2"] = {
208832,
208894,
},
["Fórmula: desuello de Legion"] = {
208836,
},
["Brebaje imperial de Gai Plin"] = {
208837,
208840,
383700,
383701,
},
["Embate torrencial"] = {
208838,
219026,
219027,
219028,
219046,
333939,
},
["Cenedril, Reflejo de odio"] = {
208842,
},
["Grabado en el tiempo"] = {
208861,
210745,
},
["Orbe nocturno"] = {
208862,
},
["Abandonar la Fuente de la Noche"] = {
208863,
208865,
208866,
208867,
225485,
},
["Aplicar fase"] = {
208864,
283273,
283533,
284299,
284461,
290887,
293978,
293979,
293981,
336454,
342365,
},
["Maldad sin'dorei"] = {
208868,
208871,
242690,
},
["Sentidos encantados"] = {
208874,
},
["Vínculo rúnico"] = {
208876,
},
["Observación fundamental"] = {
208878,
387035,
},
["Aplicar activador de área"] = {
208879,
},
["Ofrenda de Veri'thas"] = {
208881,
},
["Purificar petrificación"] = {
208883,
},
["Máscara vudú de cazador de las Sombras"] = {
208884,
},
["Invocar elemental de tiempo - Lento"] = {
208885,
209005,
211614,
},
["Invocar elemental de tiempo - Rápido"] = {
208886,
209007,
211616,
},
["Invocar elementales de tiempo"] = {
208887,
},
["Regeneración del cazador de las Sombras"] = {
208888,
},
["Crear polvo de traición"] = {
208889,
},
["Boya"] = {
208890,
281247,
},
["Negación de los semigigantes"] = {
208892,
},
["Escarpines de caminocaso"] = {
208895,
},
["Encantamientos de Brisalborada"] = {
208896,
},
["Encantamientos de Llamalyn"] = {
208897,
},
["Encantamientos de Driana"] = {
208898,
},
["Arpa"] = {
208900,
},
["Muerte del elemental de tiempo - Lento"] = {
208906,
209881,
},
["Esposas sanguinarias de Mannoroth"] = {
208908,
},
["Ira revitalizante"] = {
208909,
},
["Vínculos arqueados"] = {
208910,
208915,
208918,
208924,
208930,
209023,
},
["Muerte del elemental de tiempo - Rápido"] = {
208911,
209882,
},
["Visión del centinela"] = {
208912,
208913,
},
["Cambiar de modo - Elemental de tiempo - Lento"] = {
208914,
},
["Cambiar de modo - Elemental de tiempo - Rápido"] = {
208916,
},
["Depurar mapa de proximidad de Joel"] = {
208919,
},
["Muerte segura"] = {
208927,
213394,
},
["Tótem de mareas"] = {
208932,
209069,
233487,
},
["Ritos del contendiente"] = {
208934,
},
["Heridas abrasadoras"] = {
208935,
222079,
372860,
},
["Fuente de la Noche"] = {
208936,
},
["Nacimiento de la llama"] = {
208938,
},
["Tribuna de astromante 1"] = {
208952,
},
["Tribuna de astromante 2"] = {
208955,
},
["Tribuna de astromante 3"] = {
208957,
},
["Llamas reveladoras"] = {
208958,
208959,
208960,
208961,
208962,
},
["Ventisca reveladora"] = {
208965,
208966,
208967,
208968,
208969,
},
["Entrega"] = {
208973,
208974,
221834,
227067,
311516,
311517,
322138,
},
["Potenciar ascua"] = {
208978,
208979,
211111,
},
["Raíces de Shaladrassil"] = {
208980,
233665,
},
["Nutrición de Shaladrassil"] = {
208981,
},
["Sacrificio de Loramus Thalimedes"] = {
209002,
},
["Invocar a Valeera"] = {
209003,
},
["Lista de fórmulas: encantamiento de capas avanzado"] = {
209009,
},
["Lista de fórmulas: compañeros encantados"] = {
209012,
},
["Lista de fórmulas: encantamiento de anillos avanzado"] = {
209015,
},
["Ráfaga vil volátil"] = {
209019,
209024,
},
["Golpe calmante"] = {
209027,
355637,
355638,
},
["Cambio de capa temporal"] = {
209030,
},
["Ataduras de terror"] = {
209032,
209034,
210449,
210451,
},
["Fortificación"] = {
209033,
213340,
213341,
307231,
470062,
},
["Insignia de Ravenholdt"] = {
209041,
209043,
},
["Consumo de Thal'kiel"] = {
209046,
211714,
211715,
211717,
},
["Portal retorcido"] = {
209056,
209065,
},
["Aria de Aviana"] = {
209057,
},
["Presencia de aprensión"] = {
209058,
281718,
},
["Despertar violento"] = {
209059,
281719,
},
["Invocar a Val'zuun"] = {
209060,
209830,
},
["Vientos de Hyjal"] = {
209062,
209430,
},
["Conversación con Aviana"] = {
209064,
227139,
},
["Portal a la Ciudadela Sangrenegra"] = {
209066,
},
["Posibilidad de interrumpir Embozo de la Pesadilla"] = {
209079,
},
["Golpe transgresor"] = {
209082,
},
["Detonación quijotesca"] = {
209083,
209084,
209120,
},
["Alteración Arcana"] = {
209085,
},
["Fragmentos de la Pesadilla"] = {
209115,
},
["Subir una capa temporal"] = {
209123,
},
["Señor del Terror"] = {
209127,
209142,
209148,
},
["Desquiciado"] = {
209128,
456865,
457018,
},
["Puerta infernal"] = {
209129,
211325,
211326,
},
["Invocar ola (centro)"] = {
209133,
},
["Chof"] = {
209138,
466852,
466856,
},
["Impacto oscuro"] = {
209149,
},
["Avanzada Illidari: haz de Jace a resguardo demoníaco"] = {
209151,
},
["Mancillar alma"] = {
209158,
},
["Escena: entrar en Trono de Arderon"] = {
209159,
},
["Tiempo ralentizado"] = {
209165,
240479,
306431,
361426,
361427,
},
["Tiempo acelerado"] = {
209166,
306427,
361428,
361429,
415089,
},
["Pillado por la ola"] = {
209167,
},
["Singularidad extendida"] = {
209168,
209169,
209170,
209171,
209172,
209174,
209186,
209187,
209433,
209500,
227794,
232974,
233009,
233010,
233011,
233012,
233013,
233064,
233065,
233066,
233067,
233068,
},
["Represalia del vigía"] = {
209173,
211984,
},
["Disfraz de fiesta de vértices"] = {
209175,
},
["Runa prohibida"] = {
209182,
209183,
209189,
},
["Salpicadura de pilar"] = {
209184,
},
["Heridas de maldición vil"] = {
209190,
},
["Ojo de Tyr"] = {
209202,
214856,
387174,
},
["Disfraz de fiesta de polilla"] = {
209213,
},
["Disfraz de fiesta de zhebra"] = {
209214,
},
["Tratar fiebre"] = {
209215,
211353,
221988,
},
["Bastión de la verdad"] = {
209216,
},
["Sentencia severa"] = {
209217,
},
["Consagración de las llamas"] = {
209218,
379022,
},
["Vórtice vil"] = {
209219,
},
["Defensa inquebrantable"] = {
209220,
270531,
270532,
},
["Brebaje añejo de botas de piedra ígnea"] = {
209221,
209222,
},
["Dispersión de las sombras"] = {
209223,
},
["Resolución de Verdad"] = {
209224,
278076,
},
["Cruzado intachable"] = {
209226,
213570,
213571,
213572,
213573,
213574,
},
["Grilletes de Bryndaor"] = {
209228,
209232,
},
["A descubierto"] = {
209240,
},
["Desterrar a Helheim"] = {
209241,
},
["Haz delfúrico"] = {
209242,
209244,
209246,
209248,
213716,
214278,
214295,
225654,
423628,
423634,
423635,
423636,
423746,
423771,
},
["Tapa de cuerno para beber"] = {
209256,
391370,
},
["Activación periódica"] = {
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
228441,
228499,
228530,
228574,
232765,
251300,
262011,
262079,
324719,
},
["Energía vil no contenida"] = {
209261,
},
["Falda mística del maestro de runas"] = {
209280,
209302,
},
["Sigilos acelerados"] = {
209281,
},
["Sacrificio del justo"] = {
209285,
384820,
},
["Ruina oscura"] = {
209288,
209294,
225898,
},
["Clarividente Nobundo"] = {
209289,
},
["Duplicar"] = {
209291,
209296,
209297,
1259171,
1259173,
1259174,
1259175,
},
["Eco temporal"] = {
209292,
281328,
},
["Dispersión de Luz"] = {
209293,
},
["Disfraz de fiesta de fénix"] = {
209303,
},
["Placa de hielo"] = {
209304,
},
["Filo abisal"] = {
209308,
},
["Cordón de infinidad"] = {
209311,
209316,
281263,
},
["Consumo de Vacío"] = {
209315,
209874,
243212,
250790,
1227351,
1255168,
},
["Cenizas viles"] = {
209317,
209318,
226495,
226506,
226683,
449756,
},
["Haz carroñero"] = {
209325,
209326,
},
["Verdades dolorosas"] = {
209331,
209332,
209341,
},
["Niebla maldita"] = {
209333,
209339,
458646,
458648,
},
["Absorción de almas"] = {
209342,
209343,
255517,
},
["Canalización de orbe vil"] = {
209346,
},
["Delirios de grandeza"] = {
209354,
315184,
315186,
315197,
318392,
318393,
319694,
319695,
319701,
},
["Gran aura azul con base de Viento furioso"] = {
209355,
226903,
},
["Magia pura"] = {
209359,
},
["Llamar a las Val'kyr"] = {
209364,
209375,
},
["Engendrar cosmético"] = {
209367,
214746,
217166,
217191,
217250,
240130,
241351,
241353,
245088,
249105,
253695,
253756,
263443,
295107,
297562,
301016,
302083,
345265,
346791,
},
["Golpe desgarbado"] = {
209370,
356234,
},
["Abstinente fiel"] = {
209376,
},
["Visión de fantasma sombrío"] = {
209381,
211179,
213677,
226366,
231201,
250638,
251383,
259678,
295709,
312531,
312534,
},
["Tótem Viento furioso pasivo"] = {
209386,
},
["Corrupción acuosa"] = {
209387,
212855,
226471,
},
["Baluarte de orden"] = {
209388,
209389,
387740,
453043,
},
["Sigilo de vinculación"] = {
209393,
319743,
327409,
},
["Alma"] = {
209399,
283999,
291794,
323674,
413043,
},
["Marcar a Yowlon - Ampliar los límites"] = {
209401,
},
["Sellar magia"] = {
209404,
},
["Intuición de Oneth"] = {
209405,
209406,
},
["Exceso de confianza de Oneth"] = {
209407,
},
["Orbe del ocaso"] = {
209410,
},
["Contener"] = {
209413,
257403,
334542,
334544,
334554,
334556,
334562,
338406,
},
["Invocación de Garfastral con validador"] = {
209415,
},
["Marca de Mayruna con validador"] = {
209416,
},
["Remedio Crin de Río"] = {
209418,
},
["Canalización shivaísta"] = {
209419,
},
["Manillas encharcadas de piel verde"] = {
209420,
209423,
},
["Misil de canalización shivaísta"] = {
209421,
},
["Invocar a Colmillo de Plata"] = {
209422,
},
["Crear mortero y majadero"] = {
209425,
},
["Lanzar barco fantasma"] = {
209428,
},
["Manos de llamas"] = {
209435,
},
["Ciclón de sangre"] = {
209436,
},
["Alternador de animaciones de lanzador de fuegos artificiales"] = {
209437,
},
["Manos Arcanas"] = {
209438,
},
["Gota de sangre"] = {
209439,
209440,
209446,
277982,
278059,
},
["Texto de tiempo de reutilización"] = {
209442,
},
["Infusión de la Pesadilla"] = {
209443,
209444,
},
["Canalización de fuego vil"] = {
209448,
212361,
},
["Arrebatador de cabezas"] = {
209449,
260065,
},
["Ataduras preeminentes del Rey del Sol"] = {
209450,
},
["Facultad definitiva de Kael'thas"] = {
209455,
},
["Sanación de globo"] = {
209456,
},
["Recogido por Grash"] = {
209457,
},
["Ira inagotable"] = {
209459,
},
["Trabajador lamenta soltar cuerda"] = {
209461,
},
["Uno contra muchos"] = {
209462,
429637,
450988,
},
["Engendrar tentáculos"] = {
209464,
},
["Sangre intranquila"] = {
209466,
209467,
},
["Toque de corrupción"] = {
209469,
},
["Oculus inestable"] = {
209470,
209475,
209486,
209491,
209503,
209505,
209506,
},
["Golpes aplastantes"] = {
209472,
},
["Déspota de Tyr"] = {
209474,
209478,
378285,
378286,
420426,
},
["Detonación salvaje"] = {
209477,
},
["Sala acuática"] = {
209479,
},
["Poderío de Thoradin"] = {
209480,
},
["Arpón Valarjar"] = {
209482,
209488,
},
["Avance táctico"] = {
209483,
209484,
327832,
328334,
330961,
346528,
},
["Drenar magia"] = {
209485,
209490,
},
["Ojo de Gul'dan potenciado"] = {
209489,
211107,
211132,
211152,
221728,
221731,
},
["Aprovechar la debilidad"] = {
209494,
383162,
},
["Púa terrorífica"] = {
209496,
},
["Punta de hierro reluciente"] = {
209497,
},
["Púa consagrada"] = {
209498,
},
["Púa de llamas"] = {
209499,
},
["\"La Viliquia\""] = {
209501,
},
["Choquinator"] = {
209502,
},
["Inmolación cosmética"] = {
209504,
},
["Fibrilla de alma"] = {
209507,
},
["Fibrilla inmaculada"] = {
209509,
},
["Marca acuosa"] = {
209510,
},
["Marca de Straszan"] = {
209511,
},
["Energía perturbadora"] = {
209512,
224572,
},
["Gusano necrófago"] = {
209513,
},
["Navarrogg corta el paso"] = {
209517,
},
["Farol"] = {
209519,
322726,
},
["Antiguas artes de tejedor de niebla"] = {
209520,
233502,
},
["Invocar a Mayruna"] = {
209521,
},
["Invocar a Mardranel"] = {
209522,
},
["Haciendo señales..."] = {
209523,
209524,
258830,
258831,
},
["Cadena perpetua"] = {
209526,
209530,
209547,
},
["Anarquía"] = {
209527,
},
["Luz de los Titanes"] = {
209528,
209539,
209540,
378405,
378412,
},
["Invocar sangre corrupta vil"] = {
209529,
},
["Conversación de alerta de oteador"] = {
209531,
},
["Barca de señalización"] = {
209537,
},
["Paciencia"] = {
209538,
},
["Toque de Zakajz"] = {
209541,
209933,
},
["Inmolación potenciada"] = {
209546,
},
["Voluntad del primer rey"] = {
209548,
209553,
},
["Quemadura persistente"] = {
209549,
425574,
425575,
},
["Enfoque en batalla"] = {
209554,
},
["Activar a Boros"] = {
209555,
210011,
},
["Conversación: Gryan Mantorrecio"] = {
209558,
209875,
209961,
209970,
210021,
210201,
214092,
214102,
217624,
217625,
217630,
217631,
217633,
217635,
217638,
217639,
217653,
217654,
217657,
217658,
217660,
217661,
217662,
217663,
},
["Medidas defensivas"] = {
209559,
},
["Imbuir bendiciones"] = {
209562,
209883,
},
["Estribos de acero demoníaco"] = {
209563,
209564,
233043,
},
["Sangre corrupta de Zakajz"] = {
209566,
209567,
209569,
},
["Liberación exotérmica"] = {
209568,
209571,
},
["Crear piedra tahu"] = {
209570,
},
["Cuchilla del Vacío"] = {
209573,
209700,
1262335,
1280928,
},
["Emoción ante fallo del jugador"] = {
209575,
227053,
},
["Belígera"] = {
209577,
214870,
262161,
1223103,
1223108,
1223110,
},
["Alcance de Strom'kar"] = {
209579,
209732,
209733,
},
["Conversación de acercamiento de gusano"] = {
209582,
},
["Té de enfoque zen"] = {
209584,
468430,
},
["Invocar infercan"] = {
209586,
},
["Tiempo comprimido"] = {
209590,
209591,
209594,
},
["Temporálisis"] = {
209595,
209596,
209623,
},
["Ráfaga conflexiva"] = {
209597,
209598,
209599,
},
["Señor vil"] = {
209600,
209601,
212292,
},
["Oleada de hojas"] = {
209602,
209613,
209667,
211335,
211337,
},
["Aro de ópalo de reina"] = {
209603,
209606,
209609,
},
["Colgante de ópalo de reina"] = {
209604,
209607,
209610,
},
["Sortija de rubí sombrío"] = {
209605,
209608,
209611,
},
["Imagen de viento"] = {
209614,
},
["Armadura machacada"] = {
209619,
},
["Recurrencia"] = {
209620,
209621,
},
["Psicosis de la Pesadilla"] = {
209622,
},
["Descubrir a Akaari"] = {
209626,
},
["Invocar activador de área de reptador"] = {
209627,
209631,
209734,
209735,
209880,
209889,
209916,
209917,
210178,
210179,
210404,
210405,
211806,
216126,
216127,
219165,
232868,
234690,
234691,
250816,
255603,
255604,
264691,
272750,
272751,
281849,
300118,
300119,
312475,
312476,
326000,
326001,
351051,
351052,
},
["Vendaval perforador"] = {
209628,
209630,
209671,
209675,
210534,
},
["Viajar a Dalaran"] = {
209633,
209634,
},
["Inquisidor"] = {
209637,
212293,
},
["Boya de piedra Ley"] = {
209645,
},
["Moler aethril a granel"] = {
209658,
},
["Moler frondasueño a granel"] = {
209659,
},
["Moler flor de raposa a granel"] = {
209660,
},
["Moler fjarnskaggl a granel"] = {
209661,
},
["Moler rosa luz estelar a granel"] = {
209662,
},
["Moler matojo vil a granel"] = {
209664,
},
["Soy Sharas'dal, Cetro de las Mareas"] = {
209668,
},
["Reparar el filtro - Coger jarabes y tela"] = {
209669,
},
["Crédito de muertes: \"Joyas de la hacienda: el broche de un bravucón\""] = {
209673,
},
["Vorágine cortante"] = {
209676,
209678,
209741,
209742,
214980,
214985,
},
["Navarrogg salta por el agujero"] = {
209682,
},
["Sharas'dal, Cetro de las Mareas"] = {
209684,
209685,
},
["Druida de la Zarpa"] = {
209690,
215200,
215202,
215203,
439460,
},
["Exoesqueleto cromático"] = {
209691,
},
["¡Desenfreno!"] = {
209694,
209697,
210972,
263571,
1251429,
},
["Confesión coaccionada"] = {
209695,
},
["Corazón de Escarcha"] = {
209707,
209721,
287460,
287461,
289220,
289221,
},
["Vínculo de astucia"] = {
209712,
209713,
},
["Vínculo de crueldad"] = {
209717,
209719,
},
["Vínculo de llamas"] = {
209722,
209723,
},
["Invocar ardilla de la Pesadilla"] = {
209724,
},
["Protector de la arboleda"] = {
209730,
209731,
},
["Invocar a Boros"] = {
209737,
209845,
217789,
},
["Aura de lechúcico lunar"] = {
209740,
209746,
},
["Conversación en portal a hogar"] = {
209743,
},
["Llamas reponedoras"] = {
209744,
209745,
},
["Destrozo"] = {
209755,
209757,
209764,
209768,
295445,
302279,
},
["Tomo vil"] = {
209756,
211082,
},
["Purificando..."] = {
209765,
209767,
234079,
234080,
},
["Mordedura de Buchegore"] = {
209782,
209783,
209784,
209786,
220901,
426591,
426592,
426593,
1269217,
1269674,
1309274,
1309309,
},
["Flecha congelante"] = {
209789,
209790,
},
["T.N.T."] = {
209793,
},
["Colmillos del Devorador"] = {
209809,
209810,
209816,
209817,
209818,
209819,
},
["Aplastamiento de arañita"] = {
209828,
},
["Pisotear arañita"] = {
209829,
246449,
311575,
},
["Alma de Akaari"] = {
209835,
209836,
209837,
212204,
},
["Difusión ardiente"] = {
209839,
},
["Llegada de Boros"] = {
209844,
},
["Tromba de carámbanos"] = {
209846,
209847,
209848,
210996,
211001,
211003,
},
["Herida necrótica"] = {
209858,
223929,
233409,
356528,
357610,
458212,
},
["Reforzar"] = {
209859,
280001,
336010,
460020,
1281377,
1310319,
},
["Columna de humo volcánico"] = {
209860,
209861,
209862,
357707,
357708,
371789,
},
["Fuerza de la gravedad"] = {
209863,
209864,
209865,
209866,
},
["Emotexto de jefe"] = {
209873,
216346,
227515,
228996,
246841,
250485,
313353,
314393,
330998,
401691,
},
["Cristales de vagoneta"] = {
209876,
},
["Crear pelo de Khadgar"] = {
209886,
},
["Fuente para servir varón"] = {
209887,
216452,
},
["Carrera de entrada"] = {
209888,
},
["Invocar recipiente activo"] = {
209894,
},
["Máscara de sirviente"] = {
209898,
},
["Fuente para servir hembra"] = {
209901,
216450,
},
["Sacrificio del fanático"] = {
209902,
209906,
},
["Fijar a Grash"] = {
209903,
},
["Batacazo"] = {
209904,
224666,
},
["Desaparición de pesadillas"] = {
209909,
},
["Material de Pesadillas"] = {
209915,
},
["Destructor de magma"] = {
209920,
209921,
209926,
209930,
216368,
},
["Canalización de la Pesadilla"] = {
209925,
225565,
},
["Glóbulo cosmético"] = {
209927,
},
["Pesadilla espeluznante"] = {
209928,
},
["Glóbulos de agua"] = {
209929,
209931,
209935,
209937,
209938,
209939,
209998,
},
["Crear glóbulos de agua"] = {
209934,
},
["Agarre de la Pesadilla"] = {
209941,
212240,
},
["Sacar a los aliados de los glóbulos de agua"] = {
209942,
},
["Invocar a Lespin"] = {
209944,
},
["Desafío de Rana"] = {
209949,
},
["Forma de viaje: venado"] = {
209959,
},
["Liberación de Sylendra"] = {
209962,
},
["Colisión de muro de cristal"] = {
209963,
209964,
},
["Engendrar sangre"] = {
209965,
209966,
255471,
},
["Pulso mutilador"] = {
209971,
},
["Deflagración mutiladora"] = {
209973,
211799,
},
["Sujetando copa de vino"] = {
209976,
},
["Examinar el altar de Malorne"] = {
209977,
},
["Invocar a Broll Manto de Oso"] = {
209978,
210183,
212687,
},
["Controlar pensamientos"] = {
209983,
},
["Polvo de maná preparado"] = {
209988,
},
["Palabra de poder: expiación"] = {
209990,
},
["Sentarse en la silla"] = {
210001,
210518,
271243,
279054,
},
["Púas cortantes"] = {
210003,
},
["Elixir Ley reforzado"] = {
210007,
},
["Mantener a Boros"] = {
210010,
},
["Salvación desde arriba"] = {
210016,
},
["Orbe temporáneo"] = {
210022,
210023,
210024,
210275,
210577,
210578,
210581,
210582,
210588,
210589,
210591,
210592,
211618,
213739,
213955,
213956,
225655,
228944,
228949,
1261444,
},
["Bendición de protección superior"] = {
210054,
210059,
},
["Sustituir insignia"] = {
210062,
},
["Jugador despejado"] = {
210063,
212420,
},
["Entrar en la Morada de las Sombras"] = {
210064,
212422,
},
["Teletransporte a: Tierras del Interior"] = {
210066,
},
["Canalización cosmética de espectro de maná"] = {
210069,
},
["Teletransporte a: Feralas"] = {
210073,
},
["Energía antigua"] = {
210075,
},
["Omitir teletransporte de vuelo"] = {
210076,
},
["Eliminar sello de Ysondre"] = {
210078,
},
["Jorach invocado"] = {
210082,
},
["Bengala de la abuelita"] = {
210084,
},
["Llave de la puerta de la celda"] = {
210097,
},
["Objetos"] = {
210106,
211129,
},
["De pastoreo"] = {
210113,
},
["Moler semillas de yseralina a granel"] = {
210116,
},
["Muñeco Cono de frío"] = {
210120,
},
["Examinar pista 2"] = {
210123,
},
["Muñeco Descarga de Escarcha"] = {
210127,
},
["Farol brillante"] = {
210129,
211095,
267028,
267044,
},
["Veraguardia"] = {
210132,
210133,
399295,
406385,
406395,
1268904,
},
["Manos de viento"] = {
210140,
},
["Contención de lágrimas de Xavius"] = {
210142,
},
["Huellas: Invisible"] = {
210149,
},
["Arcada tóxica"] = {
210150,
210159,
210164,
210166,
217828,
217851,
224719,
},
["Barrido mortal"] = {
210152,
210153,
210155,
334107,
393054,
393055,
},
["Crear bebida de Lunastre"] = {
210169,
},
["Salir de la Morada de las Sombras"] = {
210176,
212425,
},
["Escudo de púas"] = {
210177,
213512,
277505,
},
["Reformar el consejo"] = {
210181,
},
["Especial de llamas azules"] = {
210182,
},
["Invocar a Rana Grampezuña"] = {
210185,
210186,
},
["Elección de abandono"] = {
210188,
},
["Alas de la Legión"] = {
210189,
},
["Forma del Vacío 4"] = {
210196,
},
["Forma del Vacío 3"] = {
210197,
},
["Forma del Vacío 2"] = {
210198,
},
["Forma del Vacío 1"] = {
210199,
},
["Hedor nauseabundo"] = {
210202,
},
["Nivel de demencia 1"] = {
210203,
},
["Nivel de demencia 2"] = {
210204,
},
["Invocar Vigía de la noche"] = {
210208,
210209,
210210,
210211,
},
["Eliminando glifo"] = {
210212,
},
["Machacando"] = {
210213,
210214,
262367,
289302,
289316,
465374,
470965,
1231671,
},
["Cosmético: canalización de espíritu de Tahu"] = {
210218,
},
["Animar"] = {
210224,
216474,
241842,
287624,
287629,
307951,
307970,
307972,
309410,
317355,
318069,
327108,
328112,
328174,
347749,
387703,
418836,
419063,
436796,
453793,
453801,
453807,
466499,
1266756,
1311855,
},
["Vertido de la Pesadilla"] = {
210227,
210234,
210236,
},
["Colmillos goteantes"] = {
210228,
210229,
269788,
1280934,
1280935,
},
["Persistente"] = {
210238,
},
["Teletransporte a Ulduar"] = {
210240,
292589,
},
["Telaraña de dolor"] = {
210242,
210245,
210254,
215288,
215300,
215303,
215307,
218656,
233485,
},
["Sujetando a Kaya"] = {
210246,
},
["Desaparición de todos los seguidores"] = {
210247,
},
["Deshabilitar baliza"] = {
210253,
},
["Bendición de santuario"] = {
210256,
},
["Parálisis del Vacío"] = {
210258,
},
["Crecimiento Arcano"] = {
210260,
},
["Muerte de pesadilla"] = {
210262,
},
["Manifestar corrupción"] = {
210264,
},
["Mezclando pigmento"] = {
210267,
},
["Pergamino encharcado"] = {
210270,
211087,
},
["Salvaguardas antiguas"] = {
210272,
226021,
227115,
227116,
302664,
},
["Polvos bloqueaextremidades"] = {
210274,
210276,
210381,
},
["Cielo de Pesadilla"] = {
210278,
},
["Pesadillas espeluznantes"] = {
210279,
210280,
},
["Inicio de araña"] = {
210284,
},
["Invocar horror de la Pesadilla"] = {
210289,
},
["Zarzas de la Pesadilla"] = {
210290,
210311,
210312,
210315,
210316,
210331,
210337,
214308,
225808,
},
["Transformación de araña"] = {
210292,
226055,
228523,
},
["Transformación de pájaro"] = {
210293,
226039,
228513,
},
["Favor divino"] = {
210294,
210303,
460422,
1270916,
},
["Interactuar"] = {
210295,
217187,
223975,
233554,
243909,
265713,
266291,
268294,
268714,
268728,
270234,
271444,
274094,
274158,
274486,
274512,
275855,
282066,
282076,
282185,
282402,
283114,
287191,
287484,
295016,
299901,
304602,
304855,
309682,
310211,
318063,
320306,
320472,
324738,
325308,
328047,
329861,
334096,
337586,
340534,
340560,
343797,
346995,
347634,
349843,
363428,
363433,
363435,
363438,
363439,
369455,
382790,
415507,
427128,
472730,
1237846,
1266542,
1283769,
1286786,
1291362,
1299976,
1302807,
1303512,
1304695,
1306065,
1307221,
1308638,
1308727,
1309172,
1310149,
},
["Demencia cíclica"] = {
210297,
},
["Base de Forma del Vacío"] = {
210299,
},
["Un anillo intacto: abandonar teletransporte"] = {
210300,
},
["Un anillo intacto: abandonar"] = {
210301,
},
["Maraña de zarzas"] = {
210302,
},
["Transportando a los heridos"] = {
210304,
},
["Megacanalización de Escarcha"] = {
210306,
},
["Forma de Alaoscura"] = {
210308,
},
["Disolución de transformación"] = {
210309,
},
["Trance crepuscular"] = {
210313,
},
["Venganza primordial"] = {
210318,
},
["Behemoth de marea asesinado"] = {
210325,
},
["Forma de arácnido"] = {
210326,
226020,
},
["Reptadores de telaraña"] = {
210327,
210644,
224833,
},
["Glifo de El camaleón feral"] = {
210333,
225532,
},
["El camaleón feral"] = {
210334,
},
["Espinas aterradoras"] = {
210340,
210342,
210601,
},
["Flor otoñal"] = {
210343,
},
["Receta: Glifo de Llamas crepitantes"] = {
210344,
},
["Aura de espinas aterradoras"] = {
210346,
},
["Invocar gatito de maná"] = {
210348,
},
["Seguidora: Zen'tabra"] = {
210349,
},
["Seguidor: Naralex"] = {
210350,
},
["Seguidor: Broll Manto de Oso"] = {
210351,
},
["Seguidora: Sylendra Cantaclaro"] = {
210352,
},
["Unirse al grupo - Jace"] = {
210353,
212211,
},
["Seguidor: Alafeliz"] = {
210354,
},
["Seguidora: Mylune"] = {
210355,
},
["Seguidor: Hamuul Tótem de Runa"] = {
210356,
},
["Seguidor: Remulos"] = {
210357,
},
["Volver a Dalaran"] = {
210358,
210359,
210360,
211980,
213022,
},
["¿Invisibilidad?"] = {
210365,
},
["Inicio de lanzamiento de Transformación en pájaro"] = {
210366,
},
["Coger arañita"] = {
210367,
},
["Oscuridad previa al alba"] = {
210378,
210391,
},
["Embate de la Luz"] = {
210379,
212629,
},
["Tormento permeliativo"] = {
210382,
210384,
210386,
210387,
210406,
210409,
210445,
210456,
210458,
211258,
211259,
211260,
211261,
225653,
},
["Sígueme, dulce criaturita"] = {
210389,
210390,
},
["Invocar a cautivo Marchito"] = {
210392,
},
["Invocar dragón feérico"] = {
210393,
},
["Frasco envenenado"] = {
210397,
},
["Quitando flecha..."] = {
210402,
},
["Transformar a Zeryxia"] = {
210403,
},
["Invocar a actor Anarys femenino"] = {
210420,
},
["Mal preparado"] = {
210421,
},
["Jarabe de sueño de Ysera"] = {
210427,
},
["Temblor de cámara - Pequeño"] = {
210428,
460795,
},
["Teletransporte a: Trono Crepuscular"] = {
210431,
},
["Invocar a actor Anarys"] = {
210432,
},
["Teletransporte a: Abismo Crepuscular"] = {
210434,
},
["Llamar a Vigía de la noche alerta"] = {
210435,
},
["Llamar a Vigía de la noche desprevenido"] = {
210436,
},
["¡Detén a Gul'dan!: Extermineitor muere 01"] = {
210439,
},
["Muln Furiatierra"] = {
210443,
},
["¡Detén a Gul'dan!: Obteniendo poder 02"] = {
210461,
},
["Ayudar a Jace"] = {
210468,
},
["Activar cristal"] = {
210469,
},
["Maestro del escape"] = {
210476,
},
["Between Us and Freedom: Bastillax Dies 02"] = {
210496,
},
["Poder demoníaco"] = {
210508,
265273,
281870,
1276788,
},
["Invocar prisionero Guardia Lunar"] = {
210513,
},
["Activar objeto vil"] = {
210514,
},
["Captura de maná"] = {
210516,
},
["Invocar a jefe de misión Anarys"] = {
210521,
},
["Invocar a jefe de misión Anarys femenino"] = {
210522,
},
["Energizar guardián"] = {
210523,
},
["¡Envenenado!"] = {
210524,
},
["Capaz de levantar vaso"] = {
210531,
},
["Reunir a los Vigías de la noche"] = {
210543,
210554,
},
["Caída de Orbe temporáneo"] = {
210546,
},
["Alafilada"] = {
210547,
210553,
212842,
212853,
222140,
222142,
222143,
228743,
232747,
317908,
319275,
345102,
345182,
345183,
},
["Haz de telaraña"] = {
210550,
441891,
451034,
453981,
457711,
464226,
},
["Ritual de las fieras"] = {
210552,
},
["Instintos afinados"] = {
210557,
},
["Construir tropa - Brujo A - Acólitos de la Cosecha Oscura"] = {
210562,
},
["Construir tropa - Demonios guardias viles"] = {
210567,
},
["Crear envío - Tropa - Brujo - Demonios guardias viles"] = {
210568,
239376,
},
["Colmillos cortantes"] = {
210570,
},
["Poder feral"] = {
210571,
},
["Talar árbol"] = {
210574,
210586,
},
["Energía de Crinceniza"] = {
210579,
210583,
},
["Sintonía con la Naturaleza"] = {
210590,
},
["Rasgar la carne"] = {
210593,
},
["Aura de guardián de Anarys"] = {
210596,
},
["Limpieza general"] = {
210598,
},
["Bajo control"] = {
210600,
},
["Clamamareas del pretoriano"] = {
210604,
},
["Barrer patio"] = {
210605,
},
["Enfocador de Jonat, el Ancestro"] = {
210606,
},
["Enfoque de Jonat"] = {
210607,
},
["Songs of Battle"] = {
210608,
210653,
},
["Sediento de maná"] = {
210615,
},
["Pesadillas destructivas"] = {
210617,
210619,
216757,
},
["Portal esmeralda"] = {
210625,
},
["Songs of Peace"] = {
210626,
210654,
},
["Songs of the Legion"] = {
210628,
210656,
},
["Voluntad inquebrantable de Muze"] = {
210632,
},
["Martillada"] = {
210635,
},
["Raíces endurecidas"] = {
210638,
},
["Maestría de tótems"] = {
210643,
226772,
262395,
333925,
},
["Perdición Arcana"] = {
210645,
},
["Discurso de Malorne"] = {
210647,
},
["Tejetormentas"] = {
210648,
410673,
},
["Protección de Crinceniza"] = {
210650,
210655,
213557,
214274,
},
["Tótem de ascuas"] = {
210657,
210658,
262398,
262399,
},
["Tótem de viento de cola"] = {
210659,
210660,
262400,
262401,
},
["Flujo inestable"] = {
210662,
232072,
},
["Lechuza gavilana del norte"] = {
210665,
},
["Ekowraith, Creador de Mundos"] = {
210667,
},
["Búho celador volantón"] = {
210669,
},
["Ojo apagado"] = {
210671,
},
["Ojo odioso"] = {
210672,
},
["Ojo de inquisición"] = {
210673,
},
["Vástago del Sueño"] = {
210674,
},
["Vástago de la Pesadilla"] = {
210675,
},
["Vapuleo de las Sombras"] = {
210676,
210686,
210687,
1264485,
},
["Medusa de las cloacas"] = {
210677,
},
["Jabato Cumbrelomo"] = {
210678,
},
["Jabato marrón"] = {
210679,
},
["Jabato negro"] = {
210680,
},
["Jabato taumatúrgico"] = {
210681,
},
["Roboalarma"] = {
210682,
},
["Joyatrón de imitación"] = {
210683,
},
["Fijar objetivo aleatorio"] = {
210685,
210744,
210746,
},
["Cría roja"] = {
210690,
},
["Estirpe de línea Ley"] = {
210691,
},
["Cría morada"] = {
210692,
},
["Cría amarilla"] = {
210693,
},
["Bebé cuernoviejo"] = {
210694,
},
["Val'kyr Solnacida"] = {
210695,
},
["Vermisina Sinhueso"] = {
210697,
},
["Cría celestial"] = {
210698,
},
["Cría de murciélago vil"] = {
210699,
},
["Cachorro de corgi"] = {
210701,
},
["Mordedura de Crinceniza"] = {
210702,
},
["Estrangulamiento de las Sombras"] = {
210703,
},
["Desgarro de Crinceniza"] = {
210705,
224435,
},
["Hielofuria"] = {
210714,
462816,
462818,
},
["Sentencia Sagrada"] = {
210715,
210718,
},
["Frenesí de Crinceniza"] = {
210722,
210723,
214843,
217363,
217364,
},
["Ritual de desvinculación"] = {
210724,
210763,
210768,
},
["Toque de los magi"] = {
210725,
210824,
210833,
321507,
343215,
},
["Marca de Aluneth"] = {
210726,
211056,
211076,
211088,
214849,
224968,
},
["Gran ralentización"] = {
210730,
210732,
},
["T'uure"] = {
210733,
210734,
},
["Introducción"] = {
210739,
},
["Tormenta electrostática"] = {
210747,
210748,
210749,
},
["Aspecto del zorro"] = {
210751,
1219162,
1223907,
},
["Aspecto del dracohalcón"] = {
210752,
},
["Aspecto del mono"] = {
210753,
435533,
},
["Aspecto de la víbora"] = {
210754,
},
["Aspecto del halcón de hierro"] = {
210759,
},
["Golpe de runa"] = {
210764,
274773,
316239,
},
["Vaina de pesadilla"] = {
210766,
},
["Ritual de las mareas"] = {
210773,
210876,
},
["Pesadilla funesta"] = {
210780,
210786,
},
["Reconstitución oscura"] = {
210781,
249113,
265089,
307569,
},
["Sombras retorcidas"] = {
210792,
210850,
210863,
210864,
210877,
214434,
221869,
316632,
316642,
316644,
316645,
316647,
316648,
316652,
341629,
342015,
},
["Trueno ascendente"] = {
210804,
},
["¡Anomalía temporal!"] = {
210808,
371736,
},
["Aura de agua"] = {
210809,
},
["Receta: moler semillas de yseralina a granel"] = {
210810,
},
["Receta: moler aethril a granel"] = {
210811,
},
["Receta: moler frondasueño a granel"] = {
210812,
},
["Receta: moler flor de raposa a granel"] = {
210813,
},
["Receta: moler fjarnskaggl a granel"] = {
210814,
},
["Receta: moler rosa luz estelar a granel"] = {
210815,
},
["Receta: moler matojo vil a granel"] = {
210816,
},
["Invocar escala"] = {
210821,
},
["Terremoto de ritual de las mareas"] = {
210823,
},
["Pesca de Legion"] = {
210829,
271672,
271673,
},
["Conversación de jefe final completada"] = {
210834,
214499,
},
["Reactivando"] = {
210836,
210841,
237220,
241313,
311031,
311032,
384045,
1235818,
1240165,
},
["Justo encima"] = {
210837,
},
["Rapiña de Razelikh"] = {
210840,
337544,
},
["Colocar hueso"] = {
210849,
211926,
221991,
},
["Crear envío - Tropa - Mago - Aprendiz"] = {
210851,
},
["Mantón de Acherus"] = {
210852,
210862,
},
["Asalto elemental"] = {
210853,
},
["Enfoque de guardián serpiente"] = {
210855,
247571,
},
["Guardián serpiente de Vol'jin"] = {
210858,
},
["Herida vil"] = {
210860,
},
["Germinando"] = {
210861,
},
["Espaldares de maestro de runas"] = {
210867,
},
["Texto de invocación"] = {
210871,
210872,
},
["Pulso cargado"] = {
210875,
355584,
},
["Construir tropa - Mago - Elementales de agua"] = {
210878,
},
["Construir tropa - Mago - Aprendiz"] = {
210881,
},
["Construir tropa - Caballero de la Muerte - Necrófagos"] = {
210883,
},
["Construir tropa - Caballero de la Muerte - Caballeros de Ébano"] = {
210884,
},
["Construir tropa - Cazador de demonios - Guerreros Lengua de Ceniza"] = {
210886,
},
["Construir tropa - Cazador de demonios - Adepto Illidari"] = {
210887,
},
["Construir tropa - Druida - Dríades"] = {
210889,
},
["Construir tropa - Druida de la Zarpa"] = {
210890,
},
["Cuerno de Jale"] = {
210891,
210983,
},
["Construir tropa - Druidas - Vigilantes de la arboleda"] = {
210892,
},
["Construir tropa - Cazador - Arqueros"] = {
210893,
},
["Construir tropa - Cazador - Rastreadores"] = {
210894,
},
["Construir tropa - Paladín - Escuderos de la Mano de Plata"] = {
210898,
},
["Construir tropa - Paladín - Caballeros de la Mano de Plata"] = {
210899,
},
["Construir tropa - Sacerdote - Acólitos"] = {
210901,
},
["Construir tropa - Sacerdote - Zelotes"] = {
210902,
},
["Construir tropa - Pícaro - Bandidos"] = {
210904,
},
["Construir tropa - Pícaro - Piratas"] = {
210905,
},
["Construir tropa - Chamán - Elementales inferiores"] = {
210909,
},
["Construir tropa - Chamán C - Ascendientes"] = {
210910,
},
["Construir tropa - Guerrero - Aspirante Valajar"] = {
210911,
},
["Construir tropa - Guerrero - Doncellas escuderas"] = {
210912,
},
["Crear envío - Tropa - Mago - Elementales de agua"] = {
210915,
},
["Raíces vinculadas"] = {
210921,
210946,
},
["Tratando"] = {
210925,
210926,
381536,
},
["Activar trampa"] = {
210928,
},
["Ataque sigiloso"] = {
210929,
212428,
},
["Suerte de cervecero"] = {
210930,
},
["Corazón de las Sombras"] = {
210932,
212352,
212458,
},
["Cólera de Odyn"] = {
210935,
210937,
211316,
211393,
},
["Crear envío - Tropa - Caballero de la Muerte - Necrófagos"] = {
210938,
},
["Crear envío - Tropa - Caballero de la Muerte - Caballeros de Ébano"] = {
210939,
},
["Crear envío - Tropa - Cazador de demonios - Guerreros Lengua de Ceniza"] = {
210941,
},
["Crear envío - Tropa - Cazador de demonios - Adepto Illidari"] = {
210943,
},
["Crear envío - Tropa - Druida - Dríades"] = {
210945,
},
["Visión de pimpollo"] = {
210947,
},
["Tormenta oscura"] = {
210948,
211033,
211038,
211049,
211122,
211124,
213936,
},
["Crear envío - Tropa - Druida - Druida de la Zarpa"] = {
210949,
},
["Crear envío - Tropa - Druida - Vigilantes de la arboleda"] = {
210950,
},
["Crear envío - Tropa - Cazador - Arqueros"] = {
210951,
},
["Crear envío - Tropa - Cazador - Rastreadores"] = {
210952,
},
["Crear envío - Tropa - Paladín - Escuderos de la Mano de Plata"] = {
210954,
},
["Crear envío - Tropa - Paladín - Caballeros de la Mano de Plata"] = {
210955,
},
["Crear envío - Tropa - Sacerdote - Acólitos"] = {
210957,
},
["Crear envío - Tropa - Sacerdote - Zelotes"] = {
210958,
},
["Crear envío - Tropa - Pícaro - Bandidos"] = {
210960,
},
["Crear envío - Tropa - Pícaro - Piratas"] = {
210961,
},
["Crear envío - Tropa - Chamán - Elementales inferiores"] = {
210964,
},
["Crear envío - Tropa - Chamán - Ascendientes"] = {
210965,
},
["Crear envío - Tropa - Guerrero - Aspirante Valarjar"] = {
210966,
},
["Crear envío - Tropa - Guerrero - Doncellas escuderas"] = {
210967,
},
["Kirel narak"] = {
210970,
},
["Ojo del destino"] = {
210984,
},
["Disolver Purificado"] = {
210988,
},
["Furia de las fauces"] = {
210990,
228027,
228032,
228055,
228291,
228300,
228313,
230356,
},
["Bufas de piedra de obsidiana"] = {
210992,
210999,
},
["Barrera de Chispa del Trueno"] = {
210993,
},
["Herida abisal"] = {
211000,
},
["Máscara de reflejo exacto"] = {
211006,
},
["Ojo del Vórtice"] = {
211007,
},
["Desactivar facción"] = {
211021,
223228,
337140,
387019,
},
["Actualizar interacciones en Latido"] = {
211024,
},
["Alma de las Sombras"] = {
211026,
},
["Zona de celeridad"] = {
211037,
211064,
215131,
215132,
},
["Runa de muerte"] = {
211040,
},
["Cancelar Montar en vehículo"] = {
211044,
211072,
234101,
},
["Fallo de visión de estado"] = {
211055,
},
["Marca del cazador de Adam en todo"] = {
211059,
},
["Llega Malorne"] = {
211069,
},
["Iniciar canalizar"] = {
211070,
},
["Cerveza de rosa luz estelar"] = {
211071,
},
["Pisotón deshidratante"] = {
211073,
226816,
226821,
},
["Luz reconfortante"] = {
211080,
},
["Aguas corrientes"] = {
211084,
},
["Potenciación lunar"] = {
211091,
292664,
},
["Amparo oscuro"] = {
211096,
},
["Fauces de las Sombras"] = {
211099,
},
["Cocina suculenta"] = {
211102,
},
["Manos sucias"] = {
211105,
},
["Fatalidad de Azeroth"] = {
211106,
},
["Destreza de invocador"] = {
211108,
},
["Esporas umbrías"] = {
211110,
},
["Brecha de fase"] = {
211115,
},
["Horno infernal"] = {
211119,
},
["Teletransportando"] = {
211120,
211121,
211584,
211593,
239337,
292670,
310060,
310062,
357963,
357969,
357983,
363660,
363944,
373184,
381356,
387905,
431518,
431519,
431520,
444066,
446917,
446921,
449851,
449852,
449853,
},
["Terracolmillos afilados"] = {
211123,
215111,
},
["Dimensión paralela"] = {
211125,
},
["Cólera de la Legión"] = {
211126,
},
["Reyerta Grajo Negro"] = {
211128,
211197,
211570,
220098,
},
["Resolución firme"] = {
211131,
318378,
},
["Polvo feérico"] = {
211134,
211364,
284260,
},
["Vientos nauseabundos"] = {
211137,
240229,
240238,
264572,
264576,
264604,
355127,
355128,
},
["Invocar mago borracho"] = {
211143,
},
["Abrir enlace"] = {
211144,
},
["¡Empalado!"] = {
211153,
},
["Estabilizar"] = {
211155,
211696,
221990,
408960,
435393,
1217320,
1234024,
1264339,
1264425,
1264462,
1264463,
1264464,
},
["Llamar a guardiaescama"] = {
211157,
211159,
211163,
211164,
211166,
211167,
211175,
211281,
},
["Diablillo pillo"] = {
211158,
416230,
},
["Defensas naturales"] = {
211160,
1233585,
},
["50 p. de maná antiguo"] = {
211161,
222929,
},
["Crear botella medio llena de vino de arco"] = {
211168,
},
["Item - Druid T19 Restoration 4P Bonus"] = {
211170,
232469,
},
["Vaso de vino de arco"] = {
211171,
},
["Sacudida de la Pesadilla"] = {
211178,
211180,
211182,
},
["Buscador de demonios"] = {
211184,
},
["Congelado en el tiempo"] = {
211187,
229899,
417587,
424924,
},
["Aliento podrido"] = {
211188,
211189,
211192,
211196,
241879,
241881,
273475,
273599,
},
["Estela destructora"] = {
211191,
211198,
1277955,
1277956,
},
["Falla Arcana"] = {
211200,
388901,
388902,
1279418,
},
["Invocar chispa astral"] = {
211202,
},
["Cercenador Arcano"] = {
211204,
211205,
211209,
211217,
211221,
211424,
1277975,
1277978,
1277979,
1277980,
1277981,
1277982,
},
["5P-2x3D activado"] = {
211207,
},
["Forzar especialización"] = {
211211,
211214,
211215,
211222,
211223,
211225,
211226,
211227,
211228,
211229,
211230,
211231,
211232,
211233,
211234,
211235,
211236,
211237,
211238,
211239,
211240,
211241,
211242,
211243,
211244,
211245,
211246,
211247,
211248,
211249,
211250,
211251,
211252,
211253,
211254,
211255,
292644,
},
["Rey Tormenheim"] = {
211212,
211213,
},
["Mercenarios"] = {
211218,
211219,
228906,
387600,
387601,
},
["Descargando"] = {
211257,
},
["Vehículo de fúrbolg: mantener"] = {
211270,
},
["Teletransporte desde la Guerra de los Ancestros (Val'sharah)"] = {
211278,
234248,
234249,
234250,
},
["Obtener muestra de sangre"] = {
211284,
211467,
},
["Nalthanis: encantamiento cosmético"] = {
211288,
},
["Garra de oso"] = {
211290,
211292,
},
["Sangre drenada"] = {
211291,
},
["Repaso abrasador"] = {
211293,
211296,
211297,
211298,
211299,
211300,
211303,
211304,
211305,
343912,
343913,
410126,
410201,
},
["Pose de Arkethrax"] = {
211294,
},
["Modificar visión de aura - Específica de zona de misión 2"] = {
211295,
},
["Night Elf Vehicle: Maintain"] = {
211301,
},
["Haz de fuerza"] = {
211307,
},
["Aguante artificial"] = {
211309,
},
["Restitución del arzobispo Benedictus"] = {
211317,
211336,
},
["Prueba de Sarah"] = {
211318,
237549,
},
["Restitución"] = {
211319,
388615,
391124,
},
["Objeto - Cazador T19 Puntería 4P Bonificación"] = {
211322,
},
["Disparo certero"] = {
211327,
288613,
},
["Objeto - Cazador T19 Puntería 2P Bonificación"] = {
211331,
},
["Asalto enloquecido"] = {
211338,
211339,
},
["Prensa de fusión"] = {
211342,
211343,
211901,
212203,
},
["Autolectura"] = {
211366,
},
["Visión fantasmal de martillo"] = {
211367,
},
["Toque de vida retorcido"] = {
211368,
211462,
},
["Imagen de Calindris"] = {
211380,
},
["Alerta de facultad maníaca 01"] = {
211381,
},
["Salto de llamarada vil"] = {
211384,
},
["Charco de llamarada vil"] = {
211387,
211391,
},
["Viento atribulado"] = {
211388,
},
["Aliado de combate"] = {
211390,
},
["Piedra pesada"] = {
211392,
211413,
211465,
},
["Invocar exiliado de Suramar"] = {
211396,
},
["Vehículo de dríade: mantener"] = {
211398,
},
["En racha"] = {
211399,
},
["Ascuas a la deriva"] = {
211401,
211408,
211412,
224375,
224376,
224377,
402736,
402738,
402742,
402745,
402746,
},
["Canción venenosa"] = {
211405,
},
["Retirada engañosa"] = {
211414,
211416,
},
["Desatar vientos"] = {
211419,
},
["Elevando"] = {
211421,
},
["Llamar a Plumanívea"] = {
211431,
},
["Maestro del combo"] = {
211432,
401299,
401301,
},
["Voluntad del demonio interior"] = {
211439,
227069,
228240,
},
["Soltar piedra"] = {
211441,
},
["Invocar a Malorne"] = {
211445,
},
["Uno con el claro"] = {
211446,
211447,
211580,
},
["Roca soltada"] = {
211458,
211460,
},
["Criatura comiendo"] = {
211459,
},
["Marcar el torbellino para que se mueva"] = {
211468,
},
["Soltar aquí"] = {
211469,
1276274,
},
["Toque desdeñado"] = {
211471,
211472,
211487,
},
["Aura de Guerra de los Ancestros de Val'sharah"] = {
211474,
},
["Invocar cría"] = {
211475,
224445,
},
["Vehículo de árbol: mantener"] = {
211479,
},
["Aura de Guerra de los Ancestros de Monte Alto"] = {
211481,
},
["Transición a encuentro de Thwen con uno mismo"] = {
211482,
},
["Disparo del trueno"] = {
211484,
211486,
211488,
},
["Fallo crítico"] = {
211485,
306222,
},
["Maestría con sigilos"] = {
211489,
},
["Enredo espinoso"] = {
211493,
241750,
},
["Hendidura impetuosa"] = {
211494,
},
["Jabalina de la Pesadilla"] = {
211498,
211507,
},
["Transformación en nube blanca mullida"] = {
211500,
},
["Brillo de orbe Sagrado"] = {
211502,
},
["Dorothee"] = {
211506,
},
["Soledad"] = {
211508,
211509,
211510,
221837,
},
["Reyerta Grajo Negro: teletransporte"] = {
211514,
211576,
218880,
},
["Tentempié eléctrico"] = {
211515,
211516,
},
["Cabezalata"] = {
211519,
},
["Probar maestría"] = {
211521,
},
["La vieja bruja"] = {
211523,
},
["Romulo"] = {
211524,
},
["Julianne"] = {
211525,
},
["Traje del teatro"] = {
211527,
},
["Fórmula: Palabra de versatilidad"] = {
211528,
},
["Ensoñación de Elune"] = {
211531,
},
["Atavío de arcanista"] = {
211534,
},
["Vestiduras Corazón Oscuro"] = {
211536,
},
["Armadura de acechagigantes"] = {
211537,
},
["Armadura de Justiciero"] = {
211538,
},
["Vestiduras de Cenarius"] = {
211539,
},
["Armadura de Destripador Nocturno"] = {
211540,
},
["Vestimentas de profecía"] = {
211542,
},
["Traje de nivel 1"] = {
211544,
},
["Ciudadano de Dalaran"] = {
211548,
},
["Recuperar Morheim"] = {
211549,
211550,
},
["Amortiguador"] = {
211551,
211552,
},
["Haz de estabilización"] = {
211555,
292595,
452989,
},
["Mirada de la justicia"] = {
211557,
243573,
},
["Chapapoteando más"] = {
211568,
211569,
},
["Invocar a Esara Verrinde"] = {
211572,
},
["Esara Verrinde anda cerca"] = {
211573,
},
["Mascar cristal"] = {
211574,
},
["Visión de Potenciar arma"] = {
211577,
},
["¡A la batalla!"] = {
211585,
211586,
298583,
1233817,
},
["Tomar artefacto prestado"] = {
211587,
},
["Objetivo completado: A inspección..."] = {
211603,
},
["Brillo Sagrado consumido"] = {
211605,
},
["Abordaje"] = {
211607,
},
["Túnel de gusano Ley"] = {
211611,
},
["Raíces reponedoras"] = {
211612,
211619,
},
["Petardos encantados"] = {
211613,
211814,
211817,
},
["Volar al Templo de las Tormentas"] = {
211623,
211624,
211653,
211655,
},
["Objetivos despejados de la IA"] = {
211625,
},
["Fuerza de movimiento de ignorar Pesadilla"] = {
211627,
},
["Ablución caótica"] = {
211631,
},
["La oscuridad infinita"] = {
211634,
},
["Lanzar hechizo de ayuda"] = {
211639,
},
["Invocar demonio marcado por el tiempo"] = {
211641,
},
["Invocar devorador cuántico"] = {
211642,
},
["Completar evento"] = {
211644,
211679,
211892,
213604,
213671,
213684,
213827,
214149,
214150,
214151,
214152,
214153,
214154,
214155,
214156,
214157,
214159,
214160,
214161,
215436,
215437,
215438,
215439,
223916,
223927,
},
["Perímetro de buhogatito (aparición) tutorial"] = {
211648,
},
["Toque de purificador"] = {
211649,
},
["Estallido carroñero"] = {
211656,
242470,
242480,
242489,
242540,
1307700,
},
["Grabado con sangre"] = {
211662,
},
["Manejo de la espada"] = {
211669,
},
["Vinculación fatídica"] = {
211670,
211683,
},
["Carne mutilada"] = {
211672,
340431,
381672,
394021,
},
["Púas del Vacío de las profundidades"] = {
211674,
211675,
211676,
211677,
},
["Desgarrón en la realidad"] = {
211678,
217458,
217719,
217723,
244016,
245628,
261417,
261421,
261431,
274849,
274904,
274916,
274918,
308995,
311830,
315765,
315766,
426131,
426133,
426136,
1291303,
1291423,
},
["Cadenas de la Legión"] = {
211684,
211686,
211689,
236727,
},
["Trance enfocado"] = {
211685,
},
["Recuperando armas..."] = {
211687,
},
["Energía Arcana inestable"] = {
211691,
211748,
211755,
},
["Atado al Vacío"] = {
211698,
},
["Invocar gran maligno"] = {
211701,
434587,
457578,
},
["Lanzamiento inverso de montar en vehículo"] = {
211703,
255427,
255428,
258344,
289028,
292278,
296886,
304226,
305113,
465246,
},
["Desaparición de pasajeros"] = {
211704,
},
["Seguidor: Duque Hydraxis"] = {
211707,
},
["Acometida cariñosa"] = {
211709,
},
["Asignar barra de hechizos de brujo"] = {
211718,
},
["Discordia de Thal'kiel"] = {
211720,
211727,
211729,
},
["Chispa Arcana"] = {
211737,
304808,
304809,
304810,
304811,
1270170,
},
["Ascensión titánica"] = {
211739,
},
["Mirando en la oscuridad"] = {
211749,
},
["Paso vil"] = {
211752,
211754,
},
["Portal: Argus"] = {
211757,
211758,
},
["Aluneth por defecto"] = {
211760,
},
["Inicio de disolución de vileza"] = {
211762,
232302,
235664,
237765,
246187,
256583,
1242137,
1245632,
},
["Recogiendo el Cráneo del Man'ari"] = {
211766,
},
["Aparición de eco de Aluneth"] = {
211768,
},
["Aluneth controlado"] = {
211770,
211772,
},
["Profecías de fatalidad"] = {
211771,
},
["Ojo de la bestia"] = {
211774,
211775,
},
["Ritual acuático"] = {
211779,
274341,
274343,
287795,
287813,
430686,
},
["Tomo exótico"] = {
211791,
},
["Hojas de caos"] = {
211796,
211797,
214796,
247938,
},
["Crecimiento milagroso"] = {
211798,
},
["Fragmentos volátiles"] = {
211801,
214660,
214661,
214662,
214663,
226279,
},
["Cofre naga"] = {
211803,
},
["Erupción y manifestación"] = {
211804,
},
["Mezclando tinta"] = {
211808,
},
["Lanzar cofre naga"] = {
211809,
},
["Achicharrado"] = {
211812,
227108,
},
["Lanzar rastro de tutorial"] = {
211818,
211819,
212806,
213938,
214327,
214356,
214361,
215140,
216957,
218673,
218675,
218697,
218698,
},
["Examinando libro exótico"] = {
211822,
},
["Glifo del Salvador llameante"] = {
211829,
225560,
},
["Salvador llameante"] = {
211830,
},
["Mano de Plata"] = {
211838,
211842,
216318,
},
["Bomba de fuego infernal"] = {
211840,
211841,
211843,
211844,
211847,
211849,
211891,
211894,
211895,
211896,
},
["Embestida sanguinaria"] = {
211845,
211846,
},
["Visión de escala y estado de La Cólera de Azshara: Piedramar de Golganneth"] = {
211850,
},
["Guardia lúgubre"] = {
211861,
211864,
},
["Tumba de Tyr destruida"] = {
211862,
211867,
},
["Detonación purificadora"] = {
211878,
213403,
},
["Visión de falla de distorsión"] = {
211880,
},
["Cerrar falla de distorsión"] = {
211883,
},
["El gran anzuelo"] = {
211885,
},
["Víctima de Mutilación"] = {
211887,
},
["Glifo de Ojo del inquisidor"] = {
211899,
225554,
},
["Ojo del inquisidor"] = {
211900,
386389,
},
["Invocar a Thurox"] = {
211908,
},
["Glifo de Ojo de demonio"] = {
211910,
},
["Ojo de demonio"] = {
211911,
},
["Invocar trampa de runa de hechizos"] = {
211922,
263087,
},
["Invocar chispa de distorsión"] = {
211923,
},
["Lanzamiento inverso de Invocar chispa de distorsión"] = {
211924,
},
["Trampa de runa de hechizos"] = {
211928,
263089,
},
["Visión de devorador cuántico"] = {
211929,
},
["Devorador cuántico"] = {
211930,
},
["Gran bota"] = {
211931,
},
["Sueño ancestral"] = {
211935,
211939,
216512,
216516,
},
["Lanzar cebo"] = {
211950,
},
["Aluneth"] = {
211954,
},
["Interrogar"] = {
211955,
217807,
220447,
440301,
1216647,
1216737,
},
["Lanzar libro"] = {
211958,
233489,
316716,
473512,
1239289,
},
["Llevar botín"] = {
211968,
},
["Kit de cervecero"] = {
211972,
211973,
},
["Toque desatado"] = {
211976,
211989,
},
["Dar semillas"] = {
211977,
},
["Vínculo"] = {
211982,
211983,
1262442,
},
["Vínculo del trueno"] = {
211985,
291592,
292690,
},
["Esencia desatada"] = {
211990,
},
["Lanzar manta"] = {
211995,
},
["Lanzar pastel"] = {
211999,
},
["Lanzar Trueno Furioso, Espada Bendita del Hijo del Viento"] = {
212001,
},
["Lanzar guja de guerra de Azzinoth"] = {
212006,
},
["Lanzar bota"] = {
212008,
261017,
},
["Furia Titánica"] = {
212009,
212010,
212011,
212012,
212013,
},
["Item - Warlock T19 Destruction 4P Bonus"] = {
212017,
},
["Item - Warlock T19 Destruction 2P Bonus"] = {
212018,
},
["Aceptar el caos"] = {
212019,
},
["Explosión cargada"] = {
212031,
342204,
370454,
370455,
},
["Golpe temerario"] = {
212033,
262684,
},
["Tretas"] = {
212035,
212150,
213995,
},
["Prueba de insignia"] = {
212038,
},
["Sanar a compañero de la Alianza"] = {
212041,
},
["Transformación de barril"] = {
212042,
218902,
},
["Sanar a compañero de la Horda"] = {
212043,
},
["Aluneth bebe"] = {
212044,
212220,
228421,
},
["Vapores de sanación"] = {
212047,
212049,
212053,
},
["Visión ancestral"] = {
212048,
1309117,
},
["Vinculaciones viles"] = {
212054,
214410,
214414,
226459,
236724,
},
["Hojas envenenadas"] = {
212061,
212064,
389243,
},
["Efecto ritual"] = {
212066,
},
["Tratar quemaduras"] = {
212067,
212068,
221989,
},
["Potenciación temporal"] = {
212074,
392659,
},
["Bomba de dinamitero"] = {
212075,
212122,
},
["Espíritu secuestrado"] = {
212078,
212120,
},
["Canalización de tormenta con relámpago cosmético"] = {
212079,
},
["Trato de ladrón"] = {
212081,
213985,
354825,
354827,
},
["Devastación vil"] = {
212084,
212105,
212106,
320639,
333105,
333110,
333120,
346502,
346503,
393831,
393834,
1227117,
1227119,
},
["Mareas cautivas"] = {
212091,
212095,
212096,
212097,
212098,
212101,
212201,
},
["Crédito de Farondis"] = {
212092,
},
["Crédito de Irisse"] = {
212093,
},
["Carga temporal"] = {
212099,
226845,
},
["Aura de área de fuente Arcana"] = {
212102,
212221,
212248,
228419,
},
["Machaque temporal"] = {
212109,
212115,
222283,
},
["Fórmula: Favor del carroñero"] = {
212114,
},
["Desaparición fuera de combate"] = {
212121,
},
["Unísono"] = {
212123,
213804,
213872,
213884,
388477,
388478,
388479,
388480,
},
["Misión del mundo: lanzamiento de logro"] = {
212128,
},
["Marcha de la Legión"] = {
212132,
228445,
228446,
},
["Fórmula: Favor del favorito"] = {
212139,
},
["Furia de marea"] = {
212165,
212177,
212184,
212185,
212186,
260599,
260691,
265235,
272960,
388532,
},
["Suelo purificante"] = {
212170,
212630,
212639,
212681,
214249,
},
["Odr, chal de los Ymirjar"] = {
212172,
212173,
337163,
337164,
},
["Actualizar interacciones, cambio de fase y auras de zona"] = {
212176,
},
["Finalización de la Cámara del Nexo"] = {
212180,
},
["Invocar fuegos fatuos"] = {
212187,
212188,
212191,
212192,
212194,
},
["Activador de créditos de Vistanocturna"] = {
212189,
},
["Lanza de Egyl"] = {
212196,
212969,
},
["Crear: vial carmesí"] = {
212205,
},
["Garra destrozadora"] = {
212207,
256619,
256620,
270120,
275085,
288517,
},
["Activación de orbe Sagrado"] = {
212208,
},
["Sello de necrofantasía"] = {
212216,
},
["Controla y vencerás"] = {
212217,
354406,
354420,
},
["Fórmula: Favor del recolector"] = {
212226,
},
["Haz de fuego vil"] = {
212228,
},
["Incubando"] = {
212231,
318542,
323618,
1284378,
},
["Invocar dríade"] = {
212242,
212243,
},
["Bloqueo crítico"] = {
212245,
},
["Estatua frágil"] = {
212246,
},
["Mirada dorada"] = {
212247,
},
["Crear vino de arco de tonel"] = {
212705,
},
["Alerta de transformación maníaca 02"] = {
212263,
},
["Alerta de transformación maníaca 03"] = {
212264,
},
["Alerta de transformación maníaca 04"] = {
212265,
},
["Alerta de transformación maníaca 05"] = {
212266,
},
["Inercia de reyerta"] = {
212270,
},
["Forma del Vacío de Mordoth"] = {
212271,
},
["Armamento reluciente"] = {
212272,
},
["Vigilancia duradera"] = {
212273,
},
["Qa'pla, orden de guerra en eredun"] = {
212278,
336830,
},
["Cremación"] = {
212282,
212327,
470363,
1289875,
1295269,
1303163,
1306664,
},
["Símbolos de la Muerte"] = {
212283,
227151,
247895,
319063,
328077,
},
["Piedra de fuego"] = {
212284,
},
["Forzar reacción de Therazane"] = {
212285,
262703,
},
["Cuadro clicable"] = {
212286,
279597,
},
["Egoísta"] = {
212287,
},
["Legión Ardiente"] = {
212291,
},
["Resguardo abisal"] = {
212295,
467521,
},
["Volatilidad temporal"] = {
212297,
212302,
212320,
},
["Gólem de carne"] = {
212298,
},
["Encantando libro durmiente"] = {
212315,
212360,
},
["Nukitsuke"] = {
212326,
},
["Puerta Arcana"] = {
212328,
},
["Garra del superdepredador"] = {
212329,
},
["Glifo del Tridente"] = {
212339,
225543,
},
["Aura de objeto encantado"] = {
212340,
},
["Tridente"] = {
212343,
},
["Glifo de Gancho"] = {
212354,
225541,
},
["Glifo de Rebanacabezas"] = {
212358,
},
["Rebanacabezas"] = {
212359,
411929,
411930,
},
["Encantando cajón durmiente"] = {
212363,
212372,
212374,
},
["Interrogado"] = {
212370,
},
["Putrefacción y descomposición"] = {
212371,
},
["Bilis protectora"] = {
212384,
212385,
},
["Sifón de los man'ari"] = {
212391,
},
["Encantando redil durmiente"] = {
212392,
},
["Fórmula: pluma encantada"] = {
212398,
},
["Hiro el Sanador"] = {
212399,
213473,
},
["Cerveza de Hiro"] = {
212400,
212401,
},
["Invocar misil visual de dríade"] = {
212402,
212409,
212432,
212433,
213025,
},
["Transformar infernal"] = {
212405,
},
["Glifo de Aracnofobia"] = {
212407,
225535,
},
["Aracnofobia"] = {
212408,
1301593,
1301594,
},
["Glifo de Némesis de Nesingwary"] = {
212410,
225536,
},
["Némesis de Nesingwary"] = {
212411,
},
["DespejarTodo de Adam"] = {
212413,
},
["Campeón de los Hacharruna"] = {
212415,
},
["Montura de caminarrisco de Cima de la Tormenta"] = {
212421,
},
["Disparo de vagador"] = {
212423,
248856,
},
["Hachas rúnicas"] = {
212427,
},
["Shadogolpe"] = {
212435,
},
["Invocar elementales monstruosos"] = {
212450,
},
["Glifo de Bengala antigravitatoria goblin"] = {
212451,
225539,
},
["Bengala antigravitatoria goblin"] = {
212452,
},
["Llamar a señor vil"] = {
212459,
212460,
1217445,
},
["Inicio de disolver Pesadilla"] = {
212461,
},
["Visión de invocación de fuegos fatuos"] = {
212466,
212467,
},
["Gancho de carne"] = {
212470,
212528,
212540,
},
["Llamar a cresas de sangre"] = {
212473,
212475,
212476,
},
["Imagen proyectada"] = {
212474,
1293950,
},
["Cercanías del puesto de vigilancia"] = {
212479,
212480,
},
["Fórmula: herboristería de Legion"] = {
212485,
},
["Fórmula: topografía de Legion"] = {
212487,
},
["Fórmula: minería de Legion"] = {
212488,
},
["Lanzamiento montado"] = {
212493,
},
["Aniquilado"] = {
212494,
215458,
},
["Crear runa vil empírea"] = {
212510,
},
["Marineros naufragados: iniciar versión de la Alianza de la misión"] = {
212516,
},
["Marineros naufragados: iniciar versión de la Horda de la misión"] = {
212517,
},
["Glifo de Hielo rajado"] = {
212524,
225522,
},
["Hielo rajado"] = {
212525,
},
["Glifo de Hielo seco"] = {
212526,
},
["Hielo seco"] = {
212527,
},
["Rayo láser"] = {
212529,
},
["Replicar: Marca de Escarcha"] = {
212530,
},
["Teletransportador de Astoril"] = {
212534,
},
["Corrupción de Garfánima"] = {
212536,
},
["Botines astutos de Thraxi"] = {
212539,
},
["Esfera de desintegración"] = {
212542,
},
["Ritual del rabioso"] = {
212544,
277480,
},
["Llamada de atención"] = {
212546,
213689,
233141,
},
["Emisión vil"] = {
212547,
251972,
308850,
308851,
},
["Misil Sagrado"] = {
212548,
},
["Paso espectral"] = {
212552,
212654,
218999,
219006,
219014,
223804,
1289558,
1320553,
},
["Marca del rabioso"] = {
212553,
277499,
},
["Carga embestidora"] = {
212554,
212555,
212556,
212557,
},
["Invocar Furia vil"] = {
212558,
},
["Fin de disolver Purificado"] = {
212562,
},
["Fin de disolver Pesadilla"] = {
212563,
},
["Mirada inquisitiva"] = {
212564,
212565,
214957,
234425,
234426,
234427,
},
["Invocar orbe atormentador"] = {
212567,
212569,
214970,
216934,
216935,
216936,
},
["Abrazo de sangrepiedra"] = {
212572,
},
["Botines atrapadores de Nesingwary"] = {
212574,
212575,
},
["Tonel pesado"] = {
212578,
},
["Ojo del observador"] = {
212580,
},
["Teletransporte a: Pesadilla de Malorne"] = {
212581,
},
["Incisión ritual"] = {
212583,
},
["Golpe de Alatormenta"] = {
212586,
212906,
},
["Demencia mítica de nivel A"] = {
212592,
},
["Demencia mítica de nivel B"] = {
212593,
},
["Demencia mítica de nivel C"] = {
212594,
},
["Demencia mítica de nivel D"] = {
212595,
},
["Soltar barril (vinicultor)"] = {
212596,
},
["Demencia mítica de nivel E"] = {
212597,
},
["Llevando vino de maná"] = {
212598,
},
["Invocar dracos"] = {
212603,
212604,
},
["Cazador de demonios Devastación"] = {
212612,
462066,
1256955,
},
["Cazador de demonios Venganza"] = {
212613,
462067,
1256959,
},
["Activar tribuna de viento"] = {
212614,
},
["Activar tribuna de huracán"] = {
212615,
},
["Zarpamos"] = {
212617,
257000,
257001,
257002,
257003,
257039,
257041,
257087,
257089,
257098,
},
["Dolor placentero"] = {
212618,
},
["Llamar a manáfago"] = {
212619,
},
["Rastreador de tipos"] = {
212622,
212624,
226953,
226954,
},
["Maestro invocador"] = {
212628,
1240189,
},
["Raptor espectral"] = {
212633,
},
["Guijarros"] = {
212634,
228353,
},
["Glifo de Guijarros"] = {
212635,
225552,
},
["Glifo de Titileo"] = {
212636,
225551,
},
["Titileo"] = {
212637,
228355,
237183,
},
["Red de rastreador"] = {
212638,
361127,
},
["Venda de alivio"] = {
212640,
},
["Reina"] = {
212643,
},
["Aterido"] = {
212647,
},
["Deflagración de Marca de Escarcha"] = {
212648,
},
["Crédito de logro de participante en carrera de caracoles"] = {
212657,
},
["Grupo de caza"] = {
212658,
},
["Luminosidad de Dalaran"] = {
212660,
292848,
292849,
},
["Golpe audaz"] = {
212661,
212671,
212672,
},
["Barón Escaldius"] = {
212665,
},
["Aura: eliminar guardián"] = {
212666,
213965,
234658,
236227,
},
["Alimentar a Theryn"] = {
212674,
},
["Invocar recipiente inactivo"] = {
212675,
},
["¡Zoom!"] = {
212677,
},
["Disparo explosivo: ¡detonar!"] = {
212679,
},
["Aliados ancestrales: abandonar"] = {
212684,
},
["Hilo de Telaceniza"] = {
212685,
},
["Invocar a Sylendra Cantaclaro"] = {
212689,
},
["Invocar a Mylune"] = {
212693,
219164,
},
["Indumentaria de Boombrul"] = {
212695,
},
["Crear vino de arco"] = {
212703,
},
["Eliminar tonel"] = {
212706,
},
["Nubes próximas"] = {
212707,
212708,
212709,
212710,
212711,
212712,
215294,
436201,
},
["Cólera de Yvelyn"] = {
212713,
212714,
215416,
215418,
215419,
215420,
},
["Estandarte de Poder"] = {
212719,
},
["Purificar suelo"] = {
212724,
295959,
},
["Misiles de Fuego de alma"] = {
212725,
},
["Fuerzas de la Pesadilla"] = {
212726,
212976,
212978,
},
["Detonar: Marca de Escarcha"] = {
212734,
212735,
},
["Poza de Escarcha"] = {
212736,
222138,
},
["Halcón inferno"] = {
212737,
},
["Bloqueo de puerta de cámara oeste"] = {
212745,
},
["Liberar crías"] = {
212748,
},
["Zoom"] = {
212749,
320543,
},
["Matar al mensajero"] = {
212750,
},
["Marejada de alivio"] = {
212751,
277036,
},
["Sacrificio innoble"] = {
212756,
},
["Misión del mundo: lanzamiento de logro - forzar responsable de lanzamiento"] = {
212759,
212761,
},
["Caminante blanco"] = {
212764,
212765,
},
["Muerte de libro"] = {
212766,
},
["Draco de tormenta comiendo"] = {
212768,
},
["Teletransporte a torre de mando"] = {
212769,
},
["Canalización de demonio"] = {
212774,
236660,
249060,
},
["Orden de jarl"] = {
212775,
},
["Llenar odre de vino de arco"] = {
212779,
},
["Ofrecer vino"] = {
212781,
},
["Práctica con varita"] = {
212782,
},
["Crear odre de vino de arco lleno"] = {
212783,
},
["Tormenta de ojos"] = {
212784,
212790,
212791,
},
["Desarraigar"] = {
212786,
212788,
264038,
275720,
276028,
278849,
418030,
1244277,
1244278,
1244316,
1244318,
1244325,
1255205,
1287091,
},
["Marca de Argus"] = {
212794,
212795,
213740,
215413,
220109,
},
["Detonación Criaodio"] = {
212797,
},
["Cepo marino"] = {
212798,
212844,
212851,
},
["Baliza de desplazamiento"] = {
212799,
},
["Entre páginas"] = {
212804,
212949,
212956,
212957,
229726,
229731,
229735,
371003,
},
["Lanzar rastro de tutorial maestro"] = {
212807,
},
["¡PILLADO!"] = {
212808,
},
["Perlas de recompensa"] = {
212810,
},
["Peste de algas"] = {
212811,
},
["???"] = {
212812,
459549,
},
["Estado de Nova de Escarcha"] = {
212815,
},
["Abrazar el dolor"] = {
212816,
},
["Perdición ígnea"] = {
212817,
212818,
389220,
414585,
465094,
465095,
465096,
465268,
465276,
471541,
1307369,
1307371,
1307372,
},
["Voluntad de los Illidari"] = {
212819,
389695,
},
["Devorar almas"] = {
212821,
253504,
},
["De nuevo al alcance"] = {
212823,
1290064,
},
["Destrozo de almas"] = {
212827,
},
["Aura de guardián de transición de Valtrois"] = {
212828,
},
["Púas defensivas"] = {
212829,
212871,
},
["Pulso de taquiones"] = {
212831,
},
["Sacudida crepitante"] = {
212837,
212838,
212841,
},
["Sabotear portal"] = {
212839,
},
["Reducir alcance de detección"] = {
212843,
},
["Sabiduría del Consejo"] = {
212846,
},
["Lanzando magia de hielo"] = {
212848,
},
["Granada clon"] = {
212849,
},
["Piedra de duelo inmaculada de Alimaña"] = {
212856,
},
["Piedra de duelo inmaculada de Elemental"] = {
212857,
},
["Piedra de duelo inmaculada de Magia"] = {
212858,
},
["Piedra de duelo inmaculada de Dragonante"] = {
212859,
},
["Piedra de duelo inmaculada de Volador"] = {
212860,
},
["Piedra de duelo inmaculada de Máquina"] = {
212861,
},
["Piedra de duelo inmaculada de Bestia"] = {
212862,
},
["Piedra de duelo inmaculada de Agua"] = {
212863,
},
["Piedra de duelo inmaculada de No-muerto"] = {
212864,
},
["Fase de portal Llamarada Vil"] = {
212865,
},
["Piedra de duelo inmaculada de Humanoide"] = {
212866,
},
["Barrito explosivo"] = {
212868,
},
["Impartiendo sabiduría"] = {
212869,
212923,
},
["Amputadoras rojas ígneas"] = {
212875,
236757,
},
["Visión de Zoth"] = {
212893,
},
["Llamas demoníacas"] = {
212894,
},
["Efecto de campo reluciente"] = {
212896,
},
["Detonación de explosión vil"] = {
212901,
},
["Campo reluciente"] = {
212908,
},
["Crédito de libro 02"] = {
212913,
},
["Crédito de libro 03"] = {
212914,
},
["Engendrar orbe estático cosmético"] = {
212915,
},
["Flujo odioso"] = {
212920,
212928,
212930,
212933,
},
["Sigilo de campo reluciente"] = {
212922,
},
["Sigilo de angustia"] = {
212926,
212927,
212931,
212932,
212934,
212937,
},
["Ofrenda de protección"] = {
212929,
},
["Fuerza de Sal'salabim"] = {
212935,
383697,
},
["Estandarte de Protección"] = {
212936,
},
["Invocar a Lorin"] = {
212938,
},
["Invocar a Sylessa"] = {
212939,
},
["Invocar a Cyrille"] = {
212941,
},
["Reabsorción"] = {
212942,
382820,
382998,
},
["Blandón de armonía acuática"] = {
212945,
212946,
},
["Marcar para asesinar"] = {
212952,
},
["Ofrenda de rejuvenecimiento"] = {
212953,
212954,
},
["Invocar trío de asesinas"] = {
212955,
},
["Retraso de interacción"] = {
212958,
},
["Invocar trío de sanadores"] = {
212959,
},
["Invocar trío de daño"] = {
212960,
},
["Corrupción acuática"] = {
212963,
},
["Estandarte de Rejuvenecimiento"] = {
212964,
},
["Lanzamiento inverso de silla de montura 1 (OBJETIVO ACTUAL)"] = {
212965,
325860,
},
["Putrescencia vil"] = {
212967,
212973,
456057,
},
["Red de esclavista"] = {
212968,
},
["Trampa de señuelo"] = {
212970,
213002,
213004,
},
["Lamento de Lana'thel"] = {
212974,
212975,
},
["Raíz de carnero"] = {
212977,
},
["Parpadeo parpadea"] = {
212979,
212982,
212983,
},
["Rechazo de carnero"] = {
212980,
327099,
},
["Oculto en cesta"] = {
212984,
213204,
},
["Finalizar invisibilidad"] = {
212985,
213206,
},
["Pluma fulgurante"] = {
212986,
212992,
212993,
213064,
221913,
221993,
221994,
222004,
},
["Invocar cesta"] = {
212990,
},
["Recogiendo los Colmillos de Crinceniza"] = {
212994,
214714,
},
["Detonación de trampa"] = {
213005,
},
["Eyectar a todos los pasajeros y Desaparición"] = {
213007,
},
["Sabiduría reticente de Eldragosa"] = {
213008,
},
["Hojas de Guerra carbonizadas"] = {
213010,
213011,
},
["Llamada oscura"] = {
213012,
1287562,
1287564,
},
["Restricción de Varo'then"] = {
213014,
213019,
},
["Visión de escudo de semillas"] = {
213016,
},
["Impulsado por el dolor"] = {
213017,
},
["Visión de telaraña"] = {
213023,
},
["Sustitución de animación de araña"] = {
213027,
},
["Pasiva de Secreto"] = {
213028,
},
["Secreto"] = {
213030,
},
["Cofre de ropa: ciudadanos de Dalaran"] = {
213031,
213035,
},
["Cofre de ropa: Núcleo de Magma"] = {
213032,
213037,
},
["Cofre de ropa: Teatro de Karazhan"] = {
213033,
213036,
},
["Lobo Feroz"] = {
213034,
},
["Rápel"] = {
213041,
233523,
},
["Megapropulsores"] = {
213043,
},
["Limpieza al vapor"] = {
213045,
248782,
},
["Ráfaga de vapor"] = {
213046,
241481,
241485,
248781,
442487,
442488,
},
["Patada potente"] = {
213047,
},
["Cordón elástico"] = {
213048,
},
["Puños de obsidiana"] = {
213051,
},
["Sombras amenazantes"] = {
213052,
213056,
246940,
246941,
248523,
},
["Carga rúnica de Fiora"] = {
213053,
},
["Detonación de trampa de señuelo"] = {
213054,
},
["Aplazamiento persistente"] = {
213055,
},
["Petardeo de trampa"] = {
213060,
},
["Portal: Reposo del archimago Vargoth"] = {
213075,
},
["Vehículo lanzarrocas"] = {
213078,
252129,
372063,
387305,
387736,
440398,
1237850,
},
["Asignador de atuendos"] = {
213081,
213091,
225472,
},
["¡Carne!"] = {
213090,
},
["Desactivar Resurrección"] = {
213094,
317433,
},
["Pedrada"] = {
213110,
252131,
372067,
387312,
387739,
440400,
},
["Toque prohibido del maestro oculto"] = {
213112,
213114,
},
["Viuda Colmillo de Sangre"] = {
213115,
},
["Palma facial"] = {
213116,
227679,
337569,
360726,
389942,
389943,
},
["Aura de cañón Espiral de Odio"] = {
213117,
},
["Teletransporte al Reposo del archimago Vargoth"] = {
213119,
},
["Teletransportarse fuera del Reposo del archimago Vargoth"] = {
213120,
},
["Invocar ojo"] = {
213122,
},
["Mirada glacial"] = {
213126,
},
["Balas negras"] = {
213127,
419843,
419845,
},
["Bastón de Fillmaff"] = {
213128,
},
["Buen apetito"] = {
213133,
},
["Infernal Llamarada Vil"] = {
213134,
},
["Trozo de carne de olor fétido"] = {
213135,
},
["Estudiante dotado"] = {
213136,
227678,
},
["Cubierto de carne"] = {
213138,
},
["Estrújalos"] = {
213144,
},
["Visión oscura"] = {
213146,
234288,
308669,
308670,
308673,
310195,
},
["Montura de huargo de Cima de la Tormenta"] = {
213147,
},
["Ataque con acometida"] = {
213151,
},
["Salinfierno, cuerda del merodeador de la bruma"] = {
213154,
},
["Marca de Salinfierno"] = {
213156,
},
["Contemplasangre depredador"] = {
213158,
},
["Imparcial"] = {
213160,
},
["Veloz como un río"] = {
213161,
213177,
1263345,
1263346,
},
["Cazador Plumanívea"] = {
213163,
},
["Picoterrible luminoso"] = {
213164,
},
["Garfafilada veridiano"] = {
213165,
},
["Liberar a Cora"] = {
213169,
},
["Barra de mando"] = {
213170,
260534,
344857,
},
["Conversación: aceptar misión Comunión Arcana"] = {
213171,
},
["Vínculo empático"] = {
213172,
},
["Montar en vehículo (Forzar al dueño a montar, sin restricciones)"] = {
213174,
},
["Teletransporte a: Santuario de Malorne"] = {
213176,
},
["Brebaje de fuego de dragón"] = {
213183,
227681,
383994,
387621,
},
["Debilitamiento de la Pesadilla"] = {
213187,
},
["Maldición de los embrujados"] = {
213188,
},
["Libertad de la manada"] = {
213200,
},
["Escupir relámpagos"] = {
213201,
213202,
},
["Invocar cesta de espía personal"] = {
213203,
},
["Zarpazo de pesadilla"] = {
213207,
},
["Devorador de acero"] = {
213209,
},
["Invocar centinela"] = {
213210,
274933,
275634,
275655,
302473,
},
["Invocar a Majareto"] = {
213211,
},
["Invocar a Iadreth"] = {
213215,
},
["Mirada del juicio"] = {
213221,
213222,
213223,
314647,
314650,
314656,
317595,
},
["Nova de pesadilla"] = {
213224,
},
["Marca del Lirio Nocturno"] = {
213225,
},
["Recluta de la Sociedad Empírea"] = {
213226,
},
["Disfraz de Nocheterna"] = {
213228,
},
["Invocar a Horux"] = {
213230,
},
["Invocar a Zorux"] = {
213231,
},
["Huevos podridos"] = {
213232,
},
["Invitado no deseado"] = {
213233,
213235,
},
["Escudo de reliquia"] = {
213234,
},
["Zona de la Verdad"] = {
213236,
213237,
},
["Ver la reliquia"] = {
213246,
},
["Conversación de Semillix con el maestro"] = {
213247,
},
["Transmutar: menas en tela"] = {
213248,
213259,
251310,
},
["Transmutar: tela en pieles"] = {
213249,
213260,
251314,
},
["Transmutar: pieles en menas"] = {
213250,
213261,
},
["Transmutar: menas en hierbas"] = {
213251,
213262,
251309,
},
["Transmutar: tela en hierbas"] = {
213252,
213263,
},
["Transmutar: pieles en hierbas"] = {
213253,
213264,
},
["Transmutar: peces en gemas"] = {
213254,
213266,
251822,
},
["Transmutar: carne en pantalones"] = {
213255,
213267,
},
["Transmutar: carne en mascota"] = {
213256,
213268,
251808,
},
["Transmutar: sangre de Sargeras"] = {
213257,
213271,
},
["Piedra de falla inestable"] = {
213258,
},
["Derechos de sangre"] = {
213273,
},
["Detonar: Marca abrasadora"] = {
213275,
213276,
},
["Asignador de pista"] = {
213280,
213285,
225474,
},
["Energía vil radiante"] = {
213282,
213284,
213287,
213292,
},
["¡Luchar por la gloria!"] = {
213289,
},
["Crear chispa"] = {
213293,
219297,
},
["Cocinar carne"] = {
213297,
262246,
},
["Pelillos erizados"] = {
213299,
},
["Indignación justificada"] = {
213304,
},
["Ojos furtivos"] = {
213305,
},
["Filete suculento"] = {
213308,
},
["Vuelo a la Caída de Crinceniza"] = {
213310,
},
["Rugido de madre del cubil"] = {
213312,
},
["Marcar oso corvino"] = {
213315,
},
["Volar a la Caída de Crinceniza"] = {
213317,
213321,
213322,
},
["Hipogrifo de la Arboleda de los Sueños"] = {
213318,
213319,
213330,
213332,
},
["Supervivencia fallida"] = {
213323,
},
["Detonar: Orbe Arcano"] = {
213328,
213390,
},
["Volar a la Arboleda de los Sueños"] = {
213335,
213336,
},
["Cama de mascotas"] = {
213337,
299578,
},
["Gran cuernoviejo del norte"] = {
213339,
},
["A cal y canto"] = {
213343,
259711,
296019,
296023,
302004,
355153,
356942,
356943,
},
["Nacimiento de horror de corrupción"] = {
213345,
},
["Infernal Bengala del Núcleo"] = {
213349,
},
["Infernal Trocescarcha"] = {
213350,
},
["Ritual del oso corvino"] = {
213351,
},
["Embate estremecedor"] = {
213354,
213355,
213356,
},
["Batiendo las alas"] = {
213357,
},
["Justicia absoluta de Akainu"] = {
213359,
},
["Experto en supervivencia"] = {
213362,
},
["Cronómetro mítico de El Ensueño"] = {
213364,
},
["Cambiar danza"] = {
213365,
},
["Visión de chalado"] = {
213366,
},
["Dejar de bailar"] = {
213367,
},
["Conversación de druida Feral"] = {
213368,
},
["Sanación de la grulla"] = {
213370,
213373,
},
["Cancelar danza"] = {
213371,
},
["Retirar rememoración"] = {
213372,
},
["Oleada de aura de interacción con rememoración 1"] = {
213374,
},
["Ven aquí"] = {
213375,
},
["Brebaje vigorizante"] = {
213376,
269621,
269622,
270639,
},
["Disparo atronador"] = {
213379,
},
["Ritual fallido"] = {
213383,
235036,
311898,
},
["Crear brebaje turbio"] = {
213387,
213388,
},
["Trampas de dispersión"] = {
213396,
213401,
213402,
213406,
213412,
404533,
},
["Quemar alma"] = {
213398,
253599,
253600,
253601,
254959,
385899,
387626,
},
["Alma errante"] = {
213404,
259485,
259616,
269834,
269840,
273825,
280204,
326404,
340516,
},
["Brebaje turbio"] = {
213408,
},
["Demoníaco"] = {
213410,
321453,
426115,
},
["Pobre alma desgraciada"] = {
213413,
},
["Envenenamiento por comida"] = {
213416,
217846,
},
["Resultados de Naralex"] = {
213419,
},
["Azote de tentáculo"] = {
213420,
},
["Esencia de alma"] = {
213422,
},
["Reacción de campamento de Nesingwary"] = {
213425,
},
["Explosión de barrido"] = {
213426,
360076,
360161,
360165,
360172,
360206,
360209,
367747,
},
["Daño artificial"] = {
213428,
219655,
226829,
},
["Eliminar objetos"] = {
213429,
},
["Águila constante"] = {
213431,
},
["Especial del Errante"] = {
213435,
213436,
213437,
213438,
},
["Alma maldita"] = {
213441,
243794,
243803,
243827,
243838,
243839,
243847,
243884,
247118,
287017,
353453,
},
["Tótem de los Crin de Río"] = {
213442,
213444,
},
["Salto abajo de Zotstik"] = {
213446,
},
["Temporizador de desaparición de diablillo"] = {
213452,
},
["Mejora de forja vil"] = {
213453,
},
["Aura de rememoración"] = {
213454,
1225806,
1225807,
},
["Oleada de aura de interacción con rememoración 2"] = {
213459,
},
["Oleada de aura de interacción con rememoración 3"] = {
213461,
},
["Eliminar mascarada"] = {
213462,
226740,
232769,
},
["Bombardeo de Cuerno del Cielo"] = {
213467,
213474,
241897,
},
["Oleada de aura de interacción con rememoración 4"] = {
213468,
},
["Defensa de Chen"] = {
213471,
},
["Magia simiesca"] = {
213472,
},
["Lanzar glándula de telaraña"] = {
213481,
},
["Crear diamante"] = {
213482,
},
["Zona de telaraña"] = {
213483,
213484,
},
["Crear ganzúas"] = {
213485,
},
["Visión demoníaca"] = {
213486,
},
["Destruir demonio"] = {
213488,
},
["Muerte de oso corvino"] = {
213489,
},
["Bigote cervecero"] = {
213494,
213495,
214372,
214373,
},
["Bomba improvisada"] = {
213500,
},
["Niebla Arcana"] = {
213504,
},
["Montar en barca"] = {
213507,
258957,
287703,
287749,
287750,
},
["Fuente corrompida"] = {
213515,
},
["Nova de lava"] = {
213518,
},
["Piedra de duelo inmaculada"] = {
213521,
},
["Tripulación maldita"] = {
213522,
213523,
213530,
249930,
249931,
249951,
},
["Guerrero bravo sanado"] = {
213524,
},
["Destrozar tripulantes"] = {
213532,
213533,
},
["Aura de draco muerto"] = {
213536,
},
["Perforación sangrienta"] = {
213537,
},
["Tiros prestos"] = {
213538,
},
["Recuperar la llave de Mornath"] = {
213558,
},
["Giro tóxico"] = {
213559,
1316351,
1316352,
1316353,
1316354,
1316811,
1318637,
},
["Animar: Orbe Arcano"] = {
213564,
},
["Animar: Marca abrasadora"] = {
213567,
},
["Escapada del lobo de mar"] = {
213580,
213581,
213584,
213588,
213590,
},
["Explosión de gritos"] = {
213582,
238590,
336584,
},
["Tromba de corrupción"] = {
213585,
213586,
213587,
213591,
213592,
},
["Invocar Pilar de la Creación"] = {
213589,
},
["Máscara"] = {
213601,
1231362,
},
["Resguardo Sagrado"] = {
213610,
233473,
234682,
240521,
},
["Convocación de las Sombras"] = {
213612,
213637,
213639,
213641,
213643,
213647,
213649,
},
["Levantar jinete"] = {
213614,
213633,
213679,
213930,
215173,
215174,
215175,
215181,
217690,
217691,
217692,
220560,
220561,
220562,
224211,
224227,
},
["Detonar pimpollo"] = {
213615,
213619,
},
["El santuario en peligro"] = {
213616,
213675,
228497,
},
["Desaparición de puerta"] = {
213618,
214818,
},
["Tajo cruel"] = {
213620,
432432,
},
["Tumbas de hielo"] = {
213621,
213622,
},
["Furia crepuscular"] = {
213627,
301973,
301977,
302006,
302009,
},
["Purificar enfermedad"] = {
213634,
440006,
},
["Recluta del buey"] = {
213636,
213727,
213729,
218101,
218102,
218103,
218113,
218114,
218115,
},
["Limpiar toxinas"] = {
213644,
426184,
440013,
},
["Hoja de llamas"] = {
213653,
},
["Purificación espiritual"] = {
213654,
},
["Barrera de energía Arcana"] = {
213655,
},
["Ojo del terror"] = {
213656,
220242,
446261,
},
["Rugido de terror"] = {
213657,
},
["Crear: brebaje avezado"] = {
213658,
289922,
},
["Telarañas asfixiantes"] = {
213663,
373027,
373048,
373085,
395306,
},
["Brebaje avezado"] = {
213664,
224551,
354540,
},
["Nieblas merodeadoras"] = {
213665,
},
["Mostrarse"] = {
213668,
213683,
214677,
},
["Bola de telaraña"] = {
213669,
227228,
},
["Teletransporte a: Cámara de Alodi"] = {
213681,
},
["Cegado por el sol"] = {
213682,
},
["Linaje atrayente"] = {
213687,
241494,
},
["Aura de expiración de oleada 4"] = {
213700,
},
["Entregar refrigerio creado"] = {
213704,
225715,
225722,
347001,
347002,
347003,
347005,
347006,
347007,
347009,
347010,
347011,
347012,
},
["Finalizar comunión Arcana"] = {
213705,
},
["Zancudo acuático caminando sobre el agua"] = {
213710,
},
["Estocada suave"] = {
213712,
},
["Aguas dadoras de vida"] = {
213713,
213714,
213722,
},
["Equipar espada de gomaespuma verde"] = {
213715,
},
["Aura de beber sangre de Hado y Fortuna"] = {
213721,
},
["Consumir almas"] = {
213723,
213732,
},
["Canción de las profundidades"] = {
213728,
264241,
},
["Escoria suelta"] = {
213730,
213731,
213733,
213734,
},
["Veneno de arañita"] = {
213741,
213758,
},
["Escama de hierro"] = {
213742,
},
["Arenas sísmicas"] = {
213743,
213748,
},
["Recluta del tigre"] = {
213752,
213755,
213756,
218093,
218094,
218095,
218149,
218150,
218151,
},
["Actualizar fase/auras de jugador"] = {
213759,
221842,
1218007,
},
["Arder"] = {
213763,
213765,
213768,
450142,
450145,
450148,
},
["Amalgama espeluznante"] = {
213766,
},
["Recluta de la grulla"] = {
213767,
213774,
213775,
},
["Engendrar horror espeluznante"] = {
213773,
213776,
},
["Colisión ardiente"] = {
213780,
},
["Crear elemental"] = {
213783,
231053,
231670,
},
["Comida copiosa"] = {
213787,
273803,
},
["Crear gigante azul"] = {
213792,
},
["Agua burbujeante"] = {
213794,
240480,
},
["Ráfaga de Escarcha de Kalecgos"] = {
213798,
},
["Crear gigante azulado"] = {
213799,
},
["Crear gigante verde"] = {
213800,
},
["Crear gigante gris"] = {
213802,
},
["Elementos inestables"] = {
213806,
},
["Ráfaga de magia"] = {
213808,
213809,
},
["Invocar gigante azul"] = {
213810,
},
["Invocar gigante verde"] = {
213812,
},
["Invocar gigante azulado"] = {
213813,
},
["Invocar gigante gris"] = {
213814,
},
["Ráfaga de Escarcha de Kalecgos periódica"] = {
213817,
},
["Arma lateral"] = {
213819,
384391,
384404,
},
["Anillo de carga curiosa"] = {
213821,
},
["Chirrido masivo"] = {
213822,
241876,
},
["Mandíbulas devoradoras"] = {
213823,
},
["Acometida desgarradora"] = {
213824,
255814,
270845,
319145,
472196,
1295737,
},
["Crear duendes de llamas"] = {
213825,
213832,
213841,
},
["Llevar bolsa"] = {
213834,
239803,
248886,
},
["Maldición de seda"] = {
213836,
},
["Círculo ritual imperceptible"] = {
213837,
237784,
},
["Gracia del fuego fatuo"] = {
213838,
226314,
},
["Llamas radiantes"] = {
213839,
213840,
},
["Sostener arma lateral"] = {
213845,
},
["Disparar arma lateral"] = {
213848,
},
["Fuego fatuo protector"] = {
213849,
},
["Dentellada trituradora"] = {
213851,
213856,
},
["Replicar: Orbe Arcano"] = {
213852,
},
["Animar: Marca de Escarcha"] = {
213853,
},
["Explosión de energía"] = {
213855,
213863,
226937,
229496,
293062,
360644,
376772,
385959,
448219,
1224809,
1232843,
1242273,
},
["Encantamiento helado"] = {
213864,
216389,
},
["Lava vil"] = {
213865,
235263,
243091,
251701,
251702,
},
["Encantamiento ígneo"] = {
213867,
225726,
253582,
253583,
253654,
253664,
},
["Salva de cristal"] = {
213868,
426345,
449069,
449070,
},
["Encantamiento mágico"] = {
213869,
},
["Encantamiento vil"] = {
213870,
},
["Invocar abominación Arcana"] = {
213885,
},
["Aumentar producción"] = {
213889,
},
["Probar Bola de Fuego"] = {
213892,
},
["Descarga cristalina"] = {
213895,
},
["Expulsión de poder"] = {
213900,
},
["Bienvenido a la Caída de Crinceniza"] = {
213906,
},
["Determinación obstinada"] = {
213907,
213908,
214374,
214376,
216424,
},
["Esencia del caído"] = {
213911,
},
["Invocar ánima/alma en pena"] = {
213912,
},
["Arnés de can del Núcleo vil"] = {
213916,
},
["Las rememoraciones aplican sombreado de interacción"] = {
213917,
},
["Ofrenda de sangre"] = {
213918,
},
["Aura de Escarcha de Levantar jinete"] = {
213919,
213920,
},
["Aura: Levantar jinete"] = {
213932,
215201,
217693,
220847,
},
["Barrido con arpón"] = {
213933,
},
["Invocar a Rose Agua Sabia"] = {
213937,
214307,
},
["Viajar con Colmillo de Ébano"] = {
213939,
213940,
213968,
214609,
},
["Introducción de busto parlante (Lo que hay en Puestaluna)"] = {
213941,
},
["Aura de detención de invocación de Rose Agua Sabia"] = {
213943,
226404,
},
["Viajar a Falanaar"] = {
213944,
213945,
},
["Telaraña de llamas"] = {
213946,
},
["Invocar a Corine"] = {
213948,
},
["Rastreador de Corine"] = {
213950,
},
["Sostener bandeja"] = {
213954,
},
["Llamar a montura"] = {
213960,
270237,
270239,
1220959,
},
["Huargo comiendo"] = {
213961,
},
["Golpe desesperado"] = {
213962,
265754,
271768,
},
["Añublo marchitador"] = {
213963,
341949,
},
["Invocar a Molino Tormenta de Maná"] = {
213966,
},
["Molino Tormenta de Maná está cerca"] = {
213967,
},
["Obsequio del mártir"] = {
213969,
},
["Ráfaga cautivadora"] = {
213975,
},
["Asesino fantasma"] = {
213986,
216883,
},
["Imbuir esencia"] = {
213987,
213991,
213992,
213993,
213994,
},
["Oleada desgarbada"] = {
213988,
},
["Interruptor estropeado"] = {
213989,
213996,
},
["Perforación de fragmento"] = {
213990,
},
["Puñetazo en la puerta"] = {
213997,
},
["Picado del cuervo"] = {
214001,
214002,
},
["Jugando con fuego"] = {
214004,
214005,
214006,
214007,
},
["Desbloquear portal"] = {
214008,
214009,
214010,
214011,
214012,
214013,
},
["Noche espeluznante"] = {
214023,
214024,
},
["Rastro"] = {
214025,
214026,
291938,
1325430,
1325551,
1325605,
},
["Obsesionado"] = {
214029,
},
["Magia leve"] = {
214030,
},
["Cargado con energía Arcana"] = {
214034,
214035,
},
["Orden demoníaca"] = {
214038,
},
["Maná volátil"] = {
214039,
214040,
214041,
214042,
214044,
474512,
1215904,
1223001,
1223002,
},
["Crepitación abisal"] = {
214058,
214061,
214072,
214173,
},
["Nacimiento de pesadilla"] = {
214065,
},
["Bomba pesticida"] = {
214066,
214067,
214073,
214078,
},
["Crear hojahechizo"] = {
214068,
214069,
214070,
214071,
214087,
},
["Temporizador de media hora de susurros de carga de Aluneth"] = {
214074,
},
["Aura de barrera de energía Arcana"] = {
214075,
},
["Susurros de carga de Aluneth"] = {
214077,
},
["Mensaje cifrado"] = {
214079,
218892,
},
["Relleno rectangular de Ventisca"] = {
214088,
},
["Égida Arcana"] = {
214089,
1232707,
1232711,
1232720,
1234422,
1234423,
1234424,
1234425,
1234426,
},
["Escena: introducción de Puestaluna"] = {
214097,
},
["Invocar conejo de carga de Aluneth"] = {
214098,
},
["Volar a Faronaar"] = {
214099,
},
["Marca de la Fuente de la Noche"] = {
214104,
},
["Gesta de calentamiento de adquisición de mago Escarcha"] = {
214106,
},
["Abandonar misión - Mago Escarcha"] = {
214107,
214108,
},
["Cubrir facultad"] = {
214111,
},
["Llamarada de grog"] = {
214116,
},
["Lanzar grog"] = {
214117,
278699,
278702,
278706,
283125,
283138,
294902,
294903,
},
["Empapado en grog"] = {
214118,
},
["Invocar draco joven"] = {
214119,
},
["Trasladar campo"] = {
214122,
214123,
},
["Pacto de sangre del Impostor"] = {
214131,
214134,
},
["Antitoxina abisal"] = {
214140,
214142,
},
["Bomba de vórtice"] = {
214145,
214178,
224158,
224161,
224162,
},
["Almizco de manada"] = {
214146,
},
["Crear misión: Resistencia de Puestaluna"] = {
214172,
214174,
},
["Vista espectral"] = {
214175,
},
["Guiar almizcos"] = {
214176,
},
["Golpes demoníacos"] = {
214177,
214179,
214180,
},
["Ráfaga de bazofia"] = {
214181,
223865,
},
["Escena: escena final de Puestaluna OLD"] = {
214188,
},
["Escena final de Resistencia de Puestaluna completada"] = {
214189,
},
["Tea"] = {
214190,
},
["Aura de guardián de transición de caminavalles"] = {
214193,
},
["Voluta de las Sombras"] = {
214197,
214199,
214201,
314536,
314569,
314579,
456295,
456297,
456309,
},
["Imperio de la ley"] = {
214202,
1249271,
1327766,
1327776,
1327779,
},
["Corrupción volátil"] = {
214204,
214216,
214220,
214227,
214230,
214231,
312595,
},
["Trinidad"] = {
214205,
290793,
},
["Bucle inactivo de Ethel Agua Sabia"] = {
214207,
},
["Inicializar - Mítica"] = {
214209,
},
["Bucle activo de Ethel Agua Sabia"] = {
214211,
225676,
},
["Invocar torturador 01 (esbirro diablillo)"] = {
214214,
},
["Invocar torturador 02 (esbirro diablillo)"] = {
214215,
},
["Invocar torturador 03 (esbirro diablillo)"] = {
214217,
},
["Invocar torturador 04 (esbirro diablillo)"] = {
214218,
},
["Invocar torturador (jefe sátiro)"] = {
214219,
},
["Protección de la Fuente de la Noche"] = {
214221,
},
["Última maldición de Kazzak"] = {
214225,
214292,
387483,
},
["Hoja de arco"] = {
214226,
224511,
262907,
262926,
},
["Activador VO"] = {
214234,
},
["Ilusión de cubo"] = {
214242,
},
["Resguardo de ritual gigante"] = {
214246,
},
["Resguardo de atenuación vil activado"] = {
214247,
},
["Alha'ara activa espíritus"] = {
214258,
},
["Llamar demonio"] = {
214259,
214267,
242645,
242646,
},
["Tempestades tormentosas"] = {
214260,
214265,
214273,
214452,
},
["Gastar alma"] = {
214261,
},
["Sacudida tormentosa"] = {
214262,
},
["Ejecución demoníaca"] = {
214270,
},
["Seducción demoníaca"] = {
214271,
},
["Baile de Mugi"] = {
214272,
},
["Conjuro"] = {
214277,
214283,
325352,
328776,
},
["Charquito de petróleo"] = {
214280,
214281,
},
["Líder de los Illidari: saludo Illidari"] = {
214282,
},
["Bucle en pie de Ethel Agua Sabia"] = {
214285,
},
["Supresión abisal"] = {
214286,
218287,
225243,
},
["Equipar arma recuperada"] = {
214290,
},
["Alha'ara alza a Barbasalmuera"] = {
214291,
},
["Aquí está la abuela"] = {
214293,
},
["Vinculaciones demoníacas"] = {
214298,
},
["Tajo crepitante"] = {
214301,
224510,
},
["Sombra emergente"] = {
214302,
214312,
214313,
214315,
214477,
},
["Recompensa por victoria de Mar revuelto (santuario 02)"] = {
214319,
},
["Alce de montar"] = {
214322,
},
["Escabullirse en el tiempo"] = {
214324,
},
["Barril detonante"] = {
214326,
325153,
388867,
},
["Emboscada infame"] = {
214328,
214339,
214346,
214348,
215215,
215219,
215253,
},
["Aura AUS del Cetro de las Mareas"] = {
214330,
},
["Lanzamiento de portal demoníaco"] = {
214332,
},
["Entrada en activador de área de rodeo de alces"] = {
214333,
214347,
231608,
231609,
},
["Atención a las mareas"] = {
214334,
},
["Sigilo de invocación superior de Wilfred"] = {
214345,
337020,
},
["Esencia de pesadilla"] = {
214349,
214350,
},
["Seguidor: Ragnvald Hijo de Draco"] = {
214353,
},
["Seguidora: Finna Bjornsdottir"] = {
214354,
},
["Deflagración demoníaca"] = {
214355,
},
["Lanzar boleadora"] = {
214357,
214473,
214542,
214544,
220419,
220420,
},
["Gancho demoníaco"] = {
214358,
},
["Anillo de Escarcha vil"] = {
214359,
214364,
},
["Gesta de calentamiento de adquisición de pícaro Asesinato"] = {
214363,
228927,
},
["Cuerpo cristalino"] = {
214366,
},
["Hojas de asesino"] = {
214368,
},
["Grimorio de arte Arcano"] = {
214370,
},
["Un movimiento sin igual: portal vil"] = {
214378,
},
["Inspeccionando cajón"] = {
214379,
},
["Seguidor: Svergan Mantosombra"] = {
214381,
},
["Seguidor: Hymdall"] = {
214382,
},
["Seguidor: Enano Férreo"] = {
214383,
},
["Seguidor: Rey Ymiron"] = {
214384,
},
["Seguidor: Thorim"] = {
214385,
},
["Seguidor: Hodir"] = {
214386,
},
["Teletransporte de salida eredar"] = {
214390,
},
["Pasar desapercibido"] = {
214391,
345716,
},
["Mirada letárgica"] = {
214392,
214401,
},
["Aura de guardián caminavalles"] = {
214393,
},
["Barbasalmuera resucitado"] = {
214395,
},
["Teletransporte de salida de Vargoth"] = {
214400,
},
["Guardián de Stellagosa + Aura de escena"] = {
214402,
},
["Poderío de Magtheridon"] = {
214403,
214404,
},
["Invocar a guardián caminavalles"] = {
214406,
},
["Mantener invocación: guardián caminavalles"] = {
214407,
},
["Salto atronador"] = {
214408,
214409,
},
["Barril lleno"] = {
214428,
},
["Guardián de las Tormentas"] = {
214440,
},
["Invocación de portal demoníaco"] = {
214442,
},
["Cuernos zarandeadores"] = {
214448,
214453,
},
["Llamas asfixiantes"] = {
214449,
214459,
},
["Pesadillas enredadoras"] = {
214454,
214460,
214462,
214463,
214505,
},
["Balido desolador"] = {
214461,
},
["Por el Sendero Rompeciclón"] = {
214468,
},
["Pisotón de peso"] = {
214472,
},
["Boleadora llameante"] = {
214476,
214479,
220467,
220468,
},
["Cristal Ley radiante"] = {
214482,
},
["Cordón de Maiev, sacerdotisa de la Luna"] = {
214484,
},
["Devorar Pesadilla"] = {
214488,
214490,
},
["Anomalía entorpecedora"] = {
214489,
214491,
},
["Almas de la Pesadilla"] = {
214497,
},
["Azufre y fuego infernal"] = {
214500,
214503,
214539,
},
["Estrellas resonantes"] = {
214508,
214519,
226104,
},
["Invisibilidad demoníaca"] = {
214510,
},
["Eliminar barrera"] = {
214512,
220011,
334801,
1235643,
1235644,
1288959,
},
["Luna carmesí"] = {
214513,
214515,
214518,
214520,
214521,
214523,
},
["Cólera celeste"] = {
214514,
},
["Niebla de sabiduría"] = {
214516,
},
["Atuendo de Finley"] = {
214517,
},
["Lanza de pesadillas"] = {
214529,
},
["Un movimiento sin igual: el cajón explota"] = {
214531,
},
["Enfrentamiento en El Templo Oscuro: teletransporte a la gesta del Templo Oscuro - Versión de Altruis"] = {
214536,
},
["Invocar lanzador de boleadoras"] = {
214537,
214538,
219123,
},
["Pesadilla colapsada"] = {
214540,
214543,
},
["Pisotón pesado"] = {
214541,
395936,
412283,
412614,
},
["Abandonar misión de boleadoras"] = {
214554,
},
["Invocar a Barón"] = {
214555,
},
["Barón está cerca"] = {
214556,
},
["Modificación de escala 90-110%"] = {
214567,
},
["Desaparición de Corine"] = {
214568,
},
["Grilletes de entrenamiento de la familia Zoldyck"] = {
214569,
},
["Skjoldr, Santuario de Ivagont"] = {
214576,
},
["Serpenteadoras"] = {
214579,
214581,
214641,
240711,
},
["Irritar a cuernorruna"] = {
214580,
214590,
},
["Captura de Verstok"] = {
214585,
},
["Esencia del Sueño: Vallefresno"] = {
214587,
214588,
},
["Armadura gélida"] = {
214589,
289400,
},
["Nivel de ritual 1"] = {
214595,
},
["Carga territorial"] = {
214596,
214597,
},
["Lanzar barrica de pescado"] = {
214598,
},
["Esencia del Sueño: Bosque del Ocaso"] = {
214599,
214601,
},
["Nivel de ritual 2"] = {
214600,
},
["Nivel de ritual 3"] = {
214602,
},
["Horqueta"] = {
214603,
},
["Esencia del Sueño: Feralas"] = {
214604,
214605,
},
["Potenciación del Vacío"] = {
214606,
242846,
251328,
306733,
383900,
403284,
403287,
403303,
403304,
403305,
403306,
403308,
404557,
404564,
406915,
406916,
406917,
406920,
406922,
408577,
410631,
410654,
411718,
424259,
450138,
450150,
1237083,
1238919,
1238921,
1238922,
1257582,
},
["Barra de hechizos de ritual gigante"] = {
214607,
},
["Caja celeste pre-Costa Abrupta"] = {
214608,
226036,
},
["Esencia del Sueño: Tierras del Interior"] = {
214610,
214612,
},
["¡Irritado!"] = {
214613,
275370,
455062,
},
["Trampa de energía Arcana"] = {
214615,
254084,
},
["Esencia del Sueño"] = {
214616,
214623,
423997,
424000,
424258,
424666,
},
["Rastreador dormido"] = {
214617,
},
["Descomposición purulenta"] = {
214618,
},
["Runa trampa de energía Arcana"] = {
214619,
},
["Captura de Xalan el Temible"] = {
214620,
},
["Entereza del Señor de la Guerra"] = {
214622,
214624,
},
["Ráfaga de Pirosombra"] = {
214627,
214628,
242554,
242555,
242565,
242643,
242644,
406783,
},
["Descargas devastadoras"] = {
214629,
},
["Aura de trampa de energía Arcana"] = {
214630,
},
["Inspiración de Dejahna"] = {
214633,
214637,
281456,
},
["Descarga de ébano"] = {
214634,
214851,
228599,
257537,
257538,
284752,
284815,
},
["Error de placa"] = {
214635,
},
["Asiento de lanzador de boleadoras"] = {
214639,
},
["Desaparición de Iadreth"] = {
214640,
},
["Invocar portal al Templo Oscuro"] = {
214642,
},
["Escamas aceradas"] = {
214643,
},
["Agotamiento del Señor de la Guerra"] = {
214648,
},
["Guardián Barón"] = {
214650,
},
["Nueve de hielo"] = {
214664,
},
["Bendecir"] = {
214667,
},
["Estacar"] = {
214669,
},
["Tambor pequeño"] = {
214674,
},
["Dientes como cuchillas"] = {
214675,
214676,
258798,
},
["Alerta de transformación maníaca de esbirro rojo 02"] = {
214678,
},
["Alerta de transformación maníaca de esbirro rojo 03"] = {
214679,
},
["Alerta de transformación maníaca de esbirro rojo 04"] = {
214680,
},
["Alerta de transformación maníaca de esbirro rojo 05"] = {
214681,
},
["Capa de humo"] = {
214682,
},
["Guardián de Khadgar"] = {
214684,
},
["Invocar guardianes"] = {
214687,
},
["Venda bendita"] = {
214689,
227820,
228760,
259483,
259484,
},
["Blindaje quebradizo"] = {
214691,
},
["Placa resonadora"] = {
214693,
214698,
214700,
214704,
},
["Abrazo de Phyrix"] = {
214694,
214705,
234689,
234693,
},
["Portal de emboscada vil"] = {
214695,
},
["Llaves Arcanas"] = {
214696,
},
["Deflagración de llegada al portal vil"] = {
214699,
},
["Deflagración de portal vil"] = {
214701,
},
["Soltar llaves"] = {
214702,
},
["Protector de Explosión de la Pesadilla"] = {
214706,
},
["Semilla antigua"] = {
214708,
1257875,
},
["Rabia de la tormenta"] = {
214713,
217365,
},
["Agarre vil y teletransporte"] = {
214719,
214730,
214751,
},
["Colmillos de Crinceniza - Abandonar"] = {
214722,
214724,
214727,
},
["Entrar en Ventormenta"] = {
214723,
},
["Destruir artefacto: Colmillos de Crinceniza"] = {
214725,
},
["Tirar monedas"] = {
214726,
},
["Subir a bordo del barco"] = {
214728,
268925,
271618,
},
["Visión de alas de ébano"] = {
214733,
},
["Colmillos de triturador"] = {
214736,
},
["Magos encontrados"] = {
214741,
},
["Marcador de Salinfierno infinito"] = {
214742,
},
["Almas atormentadas"] = {
214744,
216695,
},
["Estrella naciente"] = {
214747,
214748,
214749,
214757,
388849,
},
["Invocar tambor"] = {
214759,
},
["Establecerse en la fase de tambor"] = {
214760,
},
["Crear montón de tomos"] = {
214763,
},
["Crear vajilla fina"] = {
214764,
},
["Crear toga de Thalyssra"] = {
214765,
},
["Pergaminos recogidos"] = {
214767,
},
["Fase: criterios de \"Un antiguo secreto\" completados"] = {
214768,
},
["Eliminar guardián de Molino"] = {
214770,
},
["Invocar tambor en lista de amenazas"] = {
214772,
},
["Aparece Hakkar"] = {
214774,
},
["Ébano Glacial"] = {
214775,
},
["Fuera hace frío"] = {
214776,
},
["Fragmentos dentados"] = {
214777,
228834,
},
["Teletransporte a: exterior del reino eredar"] = {
214778,
},
["Incubar huevo de araña"] = {
214781,
266139,
},
["Engendrar proles"] = {
214787,
214792,
470366,
470368,
470374,
},
["Pez de fondo hondasal"] = {
214791,
},
["Vigilante"] = {
214793,
225489,
254338,
},
["Tajo de alfanje"] = {
214794,
269996,
274957,
277300,
},
["Gujas de guerra de caos"] = {
214795,
},
["Hojas sangrientas"] = {
214797,
214801,
},
["Aullido de Ingvar"] = {
214802,
},
["Lamento de Svala"] = {
214803,
},
["Baliza de Fal'adora activada"] = {
214805,
},
["Réquiem de Inquinoda"] = {
214807,
},
["Mi chispeante poni XL"] = {
214813,
214814,
},
["Canalización de uso arrodillado"] = {
214819,
},
["Desplazamiento órfico"] = {
214824,
},
["Flechas de viento"] = {
214826,
},
["Drenar futuro"] = {
214834,
},
["Barril llameante"] = {
214852,
},
["Descripción de muñeco y pasivo general"] = {
214859,
214863,
214866,
214867,
},
["Vínculo ardiente"] = {
214873,
},
["Bestias de la Pesadilla"] = {
214876,
},
["Niebla atenazante"] = {
214877,
214878,
225797,
},
["Transferencia de personalidad"] = {
214880,
215065,
},
["Ensamblaje desactivado"] = {
214881,
},
["Personalidades duales"] = {
214882,
215066,
},
["Aliados de la Naturaleza corruptos"] = {
214884,
},
["Enfrentamiento en El Templo Oscuro: Haz de puerta de Malevolencia"] = {
214885,
},
["Enfrentamiento en El Templo Oscuro: Haz ocular [masculino]"] = {
214886,
},
["Enfrentamiento en El Templo Oscuro: Akama captura a los Illidari"] = {
214888,
},
["Celada de relámpagos"] = {
214889,
},
["Invocar portal al Martillo Vil"] = {
214890,
},
["Enfrentamiento en El Templo Oscuro: Teletransporte al Martillo vil"] = {
214891,
},
["Parloteo de Thal'kiel - Terracechador"] = {
214902,
228747,
},
["La Fauce hambrienta"] = {
214903,
},
["Muerdealmas"] = {
214904,
},
["Abrasacarnes"] = {
214906,
},
["Parloteo de Thal'kiel - BLOQUEADOR de terracechador"] = {
214908,
228746,
},
["Engullidor de almas"] = {
214909,
},
["Furia de Goldrinn"] = {
214910,
},
["Colmillos del Primero"] = {
214911,
},
["Vínculo de Ursoc"] = {
214912,
},
["Flor de G'Hanir"] = {
214913,
223670,
},
["Flechas vueloviento"] = {
214915,
},
["Voz de los dioses salvajes"] = {
214916,
},
["Hoja de hechizo potenciada"] = {
214918,
},
["Portahechizo"] = {
214919,
},
["Firmeza del Errante"] = {
214920,
},
["Golpes natoviento"] = {
214922,
},
["Toque de plata"] = {
214923,
},
["Luz implacable"] = {
214924,
},
["Llama prohibida"] = {
214925,
},
["Susurros oscurecedores"] = {
214927,
},
["Precisión del destripador"] = {
214928,
},
["Acero maldito"] = {
214929,
},
["Hoja de la Legión"] = {
214930,
},
["Poder de Guardia de la Tormenta"] = {
214931,
},
["Golpes rompeterra"] = {
214932,
},
["Flujo de las mareas"] = {
214933,
382039,
},
["Poder persistente de Thal'kiel"] = {
214935,
},
["Acero irrompible"] = {
214937,
},
["Baluarte irrompible"] = {
214939,
},
["Agarre infernal"] = {
214940,
},
["Parloteo de Thal'kiel - Invocación de terracechador"] = {
214941,
228745,
},
["Revelación de Melris"] = {
214942,
},
["Parloteo de Thal'kiel - Esclavizar demonio"] = {
214944,
},
["Parloteo de Thal'kiel - BLOQUEADOR de Esclavizar demonio"] = {
214945,
},
["Parloteo de Thal'kiel - Invocación de Esclavizar demonio"] = {
214946,
},
["Parloteo de Thal'kiel - Ojo de Kilrogg"] = {
214947,
},
["Parloteo de Thal'kiel - BLOQUEADOR de ojo de Kilrogg"] = {
214948,
},
["Parloteo de Thal'kiel - Invocación de ojo de Kilrogg"] = {
214949,
},
["Parloteo de Thal'kiel - BLOQUEADOR de portal demoníaco"] = {
214950,
},
["Parloteo de Thal'kiel - Portal demoníaco"] = {
214951,
},
["Parloteo de Thal'kiel - Invocación de portal demoníaco"] = {
214952,
},
["Rito de desvinculación"] = {
214953,
},
["Ira de Svergan"] = {
214954,
},
["Rastreador de combate"] = {
214955,
},
["Guardias hostiles"] = {
214959,
},
["Enfundado en Escarcha"] = {
214962,
},
["Reducción de daño invisible"] = {
214963,
},
["Hoja ensangrentada"] = {
214967,
},
["Burbuja gaseosa"] = {
214971,
},
["Haz de caballero de la Muerte"] = {
214978,
227814,
231506,
},
["Seguidor: Archimago Kalec"] = {
214986,
},
["Consumir a los vivos"] = {
214993,
214999,
215000,
215018,
},
["Búho celador"] = {
214994,
},
["Campeón: Akama"] = {
215001,
},
["Parloteo de Thal'kiel - BLOQUEADOR de ritual de invocación"] = {
215002,
},
["Parloteo de Thal'kiel - Invocación de ritual de invocación"] = {
215003,
},
["Parloteo de Thal'kiel - Ritual de invocación"] = {
215004,
},
["Pausar tiempo"] = {
215005,
},
["Atrapar can manáfago"] = {
215007,
215010,
},
["Seguidora: Archimaga Modera"] = {
215009,
},
["Viraje"] = {
215012,
},
["Misiones de mago Escarcha completadas"] = {
215019,
215095,
215520,
},
["Aceptar misión: La carga del caminavalles"] = {
215021,
},
["Hambre persistente"] = {
215041,
215059,
215063,
},
["Restos mágicos"] = {
215043,
},
["Circuitos resistentes"] = {
215045,
},
["Lanzamiento Arcano omni"] = {
215046,
},
["Estado de aura de energía 01"] = {
215048,
},
["Arañazo desgarrador"] = {
215056,
},
["Caída de los muros"] = {
215057,
},
["Sostener piedra"] = {
215060,
322718,
},
["Garras de hierro"] = {
215061,
},
["Invocar trozo de carne"] = {
215067,
},
["Orden de Tak'theritrix"] = {
215068,
215069,
215074,
},
["Entrada - Rastro"] = {
215071,
},
["Segunda mitad - Rastro"] = {
215080,
},
["Carga de muñeco"] = {
215082,
},
["Salto de evasión"] = {
215084,
},
["Llevar cierva"] = {
215087,
},
["Comer anca de carne"] = {
215088,
},
["Impulsor del destino"] = {
215090,
215157,
},
["Experimento"] = {
215093,
},
["Vértebras de Naj'entus"] = {
215096,
227201,
227203,
},
["Teletransporte a: fuera de la Cámara de Alodi"] = {
215097,
},
["Lanzamiento de jabalina"] = {
215106,
317875,
317876,
319411,
319924,
324309,
351082,
351185,
},
["Misión completada: La carga del caminavalles"] = {
215108,
},
["Matarreyes"] = {
215112,
215113,
215114,
215115,
},
["Campeón: Sombra de Akama"] = {
215116,
},
["Campeona: Madre matriarca Malevolencia"] = {
215117,
},
["Baba coagulada"] = {
215120,
215126,
455914,
455915,
},
["Sonido de superregeneración"] = {
215121,
},
["Sonido de superbloqueo"] = {
215122,
},
["Sonido de supercrítico"] = {
215123,
},
["Sonido de superparar"] = {
215124,
},
["Viento vil"] = {
215125,
215142,
},
["Regurgitación fétida"] = {
215127,
224437,
},
["Campeón: Altruis el Sufridor"] = {
215129,
},
["Campeón: Kayn Furia del Sol"] = {
215133,
},
["Dar arena fina"] = {
215136,
},
["Campeona: Asha Cantocorvino"] = {
215138,
},
["Viajar a Nueva Dalaran"] = {
215144,
},
["Estabilizando"] = {
215146,
215147,
233342,
247414,
284298,
284739,
284742,
284975,
360173,
1219667,
},
["Campeona: Kor'vas Sangrespina"] = {
215148,
},
["Ojos torrenciales de Raddon"] = {
215149,
},
["Beber sentado"] = {
215150,
},
["Seguidor: Molino Tormenta de Maná"] = {
215152,
},
["Llegar a núcleo con semilla"] = {
215153,
},
["Cebo de gusano Ley"] = {
215154,
},
["Lanzar múrloc"] = {
215156,
215161,
295723,
388563,
388572,
},
["Hipogrifo olvidado hace tiempo"] = {
215159,
},
["Seguidor: Elemental Arcano"] = {
215164,
},
["Golpeado por trozo"] = {
215166,
},
["Charco de sangre inmundo de trozo de carne"] = {
215167,
},
["Seguidor: Ravandwyr"] = {
215168,
},
["Seguidora: Esara Verrinde"] = {
215171,
},
["Vigor del dios del Trueno"] = {
215176,
},
["Llamas del foso"] = {
215183,
},
["¡Gurglrgmrgl!"] = {
215186,
223412,
},
["Gema extraña"] = {
215193,
227164,
},
["Tela de araña en fase"] = {
215196,
215197,
215198,
},
["Pergamino de runa de Escarcha"] = {
215199,
215208,
},
["Dificultar"] = {
215204,
},
["Reunir agua Arcana"] = {
215207,
},
["Sáname"] = {
215211,
255806,
369407,
},
["Durabilidad demoníaca"] = {
215223,
},
["Cajón de armamento azur"] = {
215229,
},
["Furia de tormento"] = {
215233,
215234,
},
["Explosión volcadora"] = {
215236,
},
["Vuelco"] = {
215237,
215283,
231200,
},
["Tarea de limpieza"] = {
215238,
},
["Pergamino de runa agostada"] = {
215239,
215240,
},
["Pergamino de runa Ley"] = {
215244,
215246,
215249,
},
["Barrendero automático"] = {
215245,
215252,
},
["Embozo del Naglfar"] = {
215247,
215248,
},
["Seducción de madre Shahraz"] = {
215250,
236523,
},
["Modificación de escala -40%"] = {
215251,
295472,
},
["Desactivar Visión espectral"] = {
215254,
},
["Traer la Luz..."] = {
215258,
},
["Ecos frágiles"] = {
215266,
225281,
225292,
225294,
225297,
225298,
225366,
429020,
},
["Eco frágil"] = {
215267,
215270,
},
["Rastro de zona ya obtenido"] = {
215269,
},
["Incineración traviesa"] = {
215273,
},
["Mira"] = {
215274,
},
["Fisura de caos"] = {
215276,
219117,
394243,
},
["Pista dada"] = {
215281,
},
["Tormenta enfurecida"] = {
215293,
215296,
215314,
371331,
371332,
376323,
377322,
378449,
383106,
385569,
388094,
392797,
395962,
405290,
1240856,
1240857,
},
["Lanzamiento de la IA - Escrito prohibido"] = {
215295,
},
["La cúpula del trueno 2"] = {
215299,
215321,
},
["Orbe de visión"] = {
215301,
},
["Cancelar aura de escrito prohibido"] = {
215304,
},
["Latigazo de dolor"] = {
215306,
},
["Lanzamiento de la IA - Aceite de llamarada vil"] = {
215308,
},
["Aplicar"] = {
215309,
},
["Aceite de llamarada vil"] = {
215310,
},
["Crecimiento abundante"] = {
215312,
223518,
223603,
280551,
},
["Sentidos curtidos"] = {
215313,
},
["Racha de aire"] = {
215315,
313425,
313430,
},
["Cajón inadvertido"] = {
215329,
},
["Coordinar"] = {
215333,
},
["Toque abisal"] = {
215334,
254066,
},
["Lanza de aspecto maligno"] = {
215337,
215342,
215346,
},
["Lanzamiento de la IA - Lanza vrykul"] = {
215339,
},
["Invocar hipogrifo olvidado hace tiempo"] = {
215345,
},
["Mamporros relámpago"] = {
215348,
215349,
},
["Lanzamiento de la IA - Plato de sobras"] = {
215356,
},
["Disipar barrera"] = {
215359,
230934,
426061,
426063,
426064,
426066,
428943,
429491,
},
["Invocar Huesitos"] = {
215363,
},
["Zarpa carpiana"] = {
215364,
},
["Poderío de Taurson"] = {
215366,
215367,
},
["Aflicción marchita"] = {
215369,
},
["¡Noqueo!"] = {
215373,
},
["La Fauce debe alimentarse"] = {
215377,
},
["Armas de los elementos"] = {
215381,
},
["Invocar a Than"] = {
215389,
},
["Invocar a Estynna"] = {
215392,
},
["Trozo de alma inferior"] = {
215393,
},
["Paliza pétrea"] = {
215394,
},
["Embate pasmante"] = {
215395,
357862,
},
["Maestro rastreador"] = {
215403,
},
["Bramido de espíritus"] = {
215410,
215415,
215427,
215432,
215445,
215446,
215447,
215487,
226530,
},
["Enfrentamiento en El Templo Oscuro: teletransporte a la gesta del Templo Oscuro - Versión de Kayn"] = {
215411,
},
["Iniciar encantamiento"] = {
215417,
},
["Enfrentamiento en El Templo Oscuro: Invocar Sombra de Akama"] = {
215422,
},
["Invocar a Garona"] = {
215426,
},
["Ciclogénesis"] = {
215431,
215434,
},
["Protección del centinela"] = {
215435,
215448,
},
["Convección"] = {
215440,
215441,
372083,
372085,
372086,
416715,
},
["Tósigo necrótico"] = {
215443,
215449,
215451,
215452,
215459,
215460,
215461,
215464,
215469,
218831,
233434,
259369,
331192,
358012,
},
["Aliento de cristal"] = {
215450,
309420,
},
["Seguidora: Yvelyn"] = {
215453,
},
["Invocar copa de vino de maná"] = {
215462,
},
["Suramar - Escena de introducción de ciudad de Ly'leth - JSB"] = {
215465,
},
["Expulsar sombras"] = {
215466,
215471,
215475,
234217,
234283,
234529,
234875,
317359,
},
["Sombra en colapso"] = {
215467,
215476,
},
["Introducción de llegada a Suramar"] = {
215470,
},
["Establecer crédito de misión del Ébano Glacial"] = {
215477,
},
["Postergar"] = {
215479,
322120,
},
["Invocar a Verene"] = {
215481,
},
["Lanzamiento de la IA - Blandón de la Sociedad Empírea"] = {
215483,
},
["Pozo de espíritus"] = {
215484,
},
["Nave de la Legión"] = {
215486,
225710,
226225,
235074,
241214,
},
["Ataque con cuernos"] = {
215488,
},
["Indumentaria: armadura de placas de Gladiador brutal"] = {
215490,
238953,
},
["Rostro fantasmal"] = {
215491,
},
["Ruptura violenta"] = {
215503,
},
["Aguantando"] = {
215504,
357003,
371801,
400210,
406852,
},
["Invocar arañita deslizante"] = {
215505,
215507,
215508,
},
["Plumas dentadas"] = {
215506,
},
["Lanzamiento de la IA - Rosquilla de retirada de Vargoth"] = {
215522,
},
["Lanzamiento de la IA - Bola de cristal de retirada de Vargoth"] = {
215524,
},
["Lanzamiento de la IA - Pergamino de retirada de Vargoth"] = {
215526,
},
["Lanzamiento de la IA - Diario de retirada de Vargoth"] = {
215529,
},
["Desaparición de Phin"] = {
215531,
},
["Invocar a Phin"] = {
215532,
},
["Visión de Escarcha"] = {
215533,
},
["Armamento de contendiente de Draenor"] = {
215536,
},
["Trauma"] = {
215537,
215538,
},
["Establecer crédito de misión de magos no Escarcha"] = {
215539,
},
["Aura: eliminar a Kalec"] = {
215540,
},
["Alatumba magistral"] = {
215545,
},
["Atracción espantosa"] = {
215552,
},
["Finalizar evento"] = {
215554,
},
["Ratrotón"] = {
215558,
},
["Búho pigmeo"] = {
215560,
},
["Cajón de armamento azur encantado"] = {
215561,
},
["Marcar a Arthas"] = {
215563,
283766,
},
["En compañía de pájaros"] = {
215564,
},
["Tribuna abisal falsa"] = {
215565,
233573,
},
["Ira interna"] = {
215573,
},
["Senda de la niebla"] = {
215576,
353110,
353111,
},
["Huevo pulsante cosmético"] = {
215581,
},
["Garfas de barrido"] = {
215582,
222037,
222996,
222997,
269256,
},
["Encantamiento Sagrado"] = {
215598,
215601,
},
["Ilusión: ninguna"] = {
215600,
},
["Visión de fantasma de murciélago"] = {
215605,
},
["Misión de rastro de expansión Legion iniciada"] = {
215608,
},
["Blandón fantasmal"] = {
215620,
},
["Ebullición de huesos"] = {
215633,
215708,
220288,
},
["Visión de empalado"] = {
215635,
},
["Invocar guardia (combate)"] = {
215651,
},
["Escudo de virtud"] = {
215652,
217824,
},
["Venganza de justicar"] = {
215661,
408394,
},
["Hechizo muñeco de Invocar elemental inestable"] = {
215665,
283954,
},
["Carga previa de fase personal de introducción de Suramar"] = {
215671,
},
["Crea envío - Tropa - Brujo - Diablillo - Grupo de diablillos salvajes"] = {
215673,
},
["Construir tropa - Diablillo - Grupo de diablillos salvajes"] = {
215674,
},
["Abandonar misión: Rastro de ecos"] = {
215675,
},
["Secreción turbia"] = {
215678,
215683,
215717,
},
["Entrar en el Bastión Violeta"] = {
215687,
},
["Invocar elemental inestable"] = {
215691,
},
["Tajo hacia el mar"] = {
215697,
},
["Almas aullantes"] = {
215710,
215712,
329978,
342207,
},
["Erupción de lava cosmética"] = {
215716,
},
["Crear envío - Tropa - Brujo - Demonios guardias de cólera viles"] = {
215718,
},
["Construir tropa - Demonios guardias de cólera viles"] = {
215719,
},
["Tajo a las tripas"] = {
215721,
},
["Tributo huargen a Uther"] = {
215726,
},
["Tributo pandaren a Uther"] = {
215728,
},
["Arrodillarse y tensar arco"] = {
215731,
},
["Escena: escena final de Puestaluna"] = {
215733,
},
["Tributo goblin a Grom"] = {
215734,
},
["Tributo pandaren a Grom"] = {
215735,
},
["Ojos viles"] = {
215737,
231985,
233560,
233677,
236261,
},
["Crear amplificador Arcano"] = {
215740,
},
["Lamento angustiado"] = {
215742,
},
["Revelar demonio"] = {
215743,
},
["Afilar espada"] = {
215744,
},
["Engendro de Serpentrix"] = {
215745,
215750,
358859,
},
["Grito desconcertante"] = {
215746,
},
["Succionando"] = {
215749,
219647,
239477,
392250,
392254,
399312,
409907,
409908,
416111,
1231833,
1244330,
1244510,
1245248,
},
["Organizador de partículas"] = {
215751,
},
["Disparo anulador"] = {
215755,
215756,
},
["Pedrín"] = {
215757,
},
["Bomba de explosivos"] = {
215759,
},
["Implosión vil"] = {
215762,
},
["Subhechizo de Implosión vil 02"] = {
215764,
},
["Flamaescama"] = {
215766,
215767,
},
["Fulgor de la Luz"] = {
215768,
355851,
356084,
},
["Aura: Vargoth rescatado"] = {
215772,
},
["Teletransporte a la sede de los cazadores de demonios"] = {
215782,
232170,
},
["Teletransporte a la sede de caballeros de la Muerte"] = {
215783,
},
["Teletransporte a la sede de los druidas"] = {
215784,
},
["Teletransporte a la sede de los cazadores"] = {
215786,
},
["Teletransporte a la sede de los magos"] = {
215787,
},
["Teletransporte a la sede de los monjes"] = {
215788,
},
["Teletransporte a la sede de los paladines"] = {
215789,
235568,
},
["Teletransporte a la sede de los sacerdotes"] = {
215790,
},
["Teletransporte a la sede de los pícaros"] = {
215791,
},
["Teletransporte a El Corazón de Azeroth"] = {
215792,
},
["Teletransporte a la sede de los brujos"] = {
215793,
},
["Teletransporte a la sede de los guerreros"] = {
215794,
},
["Bocaza"] = {
215796,
},
["Abrazo de oso"] = {
215799,
},
["Diablillo"] = {
215809,
215812,
215814,
},
["Demonio guardia vil"] = {
215822,
215824,
215826,
},
["Demonio guardia de cólera vil"] = {
215827,
215828,
215829,
},
["Acólito de la Cosecha Oscura"] = {
215832,
215833,
215834,
},
["Establecer crédito de misión de El final de la saga"] = {
215838,
},
["Invocar familiares viles"] = {
215842,
},
["Apoyo de zona - Todas las zonas / Gestor de activación de edificios"] = {
215843,
255686,
},
["Familiar vil"] = {
215844,
215847,
},
["Esporas dispersas"] = {
215845,
},
["Bolsa de seis almas"] = {
215850,
215853,
215858,
215865,
215866,
215867,
215868,
215869,
218837,
},
["Cancelar Montar en Vethir"] = {
215851,
},
["Buscador de la Verdad"] = {
215854,
215903,
215907,
215951,
227259,
},
["Tierra ardiente"] = {
215856,
215860,
215872,
215876,
},
["Sombras acechantes"] = {
215861,
215873,
215883,
436950,
436996,
},
["Evento: jugador a Vargoth"] = {
215862,
},
["Mareas crecientes"] = {
215874,
218554,
242458,
268027,
440293,
1283141,
1283142,
1283144,
1283343,
1283349,
1283350,
},
["Erupción vil cosmética"] = {
215882,
},
["Matrona de diablillos - Construir diablillo al azar"] = {
215892,
},
["Fingir muerte permanente (quemado v2)"] = {
215899,
},
["Energía volátil"] = {
215902,
215908,
215913,
215917,
230236,
230241,
230242,
451303,
1255489,
},
["Deflagración de orbe vil"] = {
215905,
},
["Piedra de salud de Almaíra"] = {
215909,
},
["Varita de Khadgar v2"] = {
215910,
},
["Longevidad temible"] = {
215911,
},
["Eco revelador"] = {
215912,
},
["Botas de eficiencia"] = {
215915,
},
["Atuendo de pirata de emergencia"] = {
215916,
},
["Activador de área de la Veraguardia"] = {
215919,
227258,
254055,
364956,
},
["Nova de guardián"] = {
215921,
},
["Ver a Orik Corazón Veraz"] = {
215922,
215924,
},
["Ver a Travard"] = {
215926,
215927,
},
["Arácnido desintegrador"] = {
215929,
},
["Ver a Efrina"] = {
215930,
215932,
},
["Ver a Tahu"] = {
215933,
215934,
},
["Libro de insultos parcialmente mordido"] = {
215935,
},
["Chispa de varita"] = {
215937,
},
["Cosmético: Brillo Sagrado"] = {
215939,
},
["Pústula malsana"] = {
215943,
215945,
215946,
215950,
},
["Aura de guardián de chispa de varita"] = {
215947,
},
["Invocar: Chispa de varita 1"] = {
215948,
},
["Invocar: Chispa de varita 2"] = {
215953,
},
["Invocar: Chispa de varita 3"] = {
215954,
},
["Senda del Valarjar"] = {
215956,
215964,
215965,
216010,
216011,
216012,
216013,
216014,
216015,
},
["Curiosidad de Xavier"] = {
215957,
},
["Haz doble"] = {
215961,
},
["Embelesado"] = {
215966,
234268,
253996,
},
["Ráfaga de sangre violenta"] = {
215971,
215975,
},
["Pesadilla carroñera"] = {
215973,
215988,
465266,
466079,
},
["Activador de área de Selia"] = {
215981,
},
["Espíritu del redentor"] = {
215982,
217941,
},
["Activador de área de Quin'el"] = {
215983,
},
["Activador de área de Coura"] = {
215984,
},
["Sin engendros de ascuas"] = {
215991,
},
["Picadura de maná"] = {
215993,
235984,
235992,
},
["Transformar en Marchito"] = {
215994,
},
["Mirada de Odyn"] = {
215997,
},
["Caos corruptor"] = {
216009,
},
["Invocar: Chispa de varita 4"] = {
216017,
},
["Atuendo de papá múrloc"] = {
216018,
},
["Atuendo de mamá múrloc"] = {
216021,
},
["Haz de Orbyth"] = {
216022,
},
["Barrera bendita"] = {
216023,
249365,
260585,
262248,
279035,
281780,
400608,
427468,
427474,
428691,
441897,
},
["Herida volátil"] = {
216024,
},
["Zona abisal"] = {
216026,
216027,
465283,
465284,
},
["Persecución rápida"] = {
216028,
},
["Portal al Pico de la Serenidad"] = {
216029,
312010,
},
["Campeón: Belath Hojalba"] = {
216031,
},
["Aura de objeto"] = {
216042,
230167,
230207,
230211,
},
["Grito de los atormentados"] = {
216044,
},
["Indumentaria: cadena de la Cruzada Escarlata"] = {
216045,
},
["Indumentaria: escama de la Cruzada Escarlata"] = {
216046,
},
["Invocar a Guviena"] = {
216056,
216057,
},
["Perseverancia del mártir de Ébano"] = {
216059,
237844,
},
["Invocar al archimago Vargoth"] = {
216060,
},
["Sombra del buscador"] = {
216066,
216068,
216069,
216070,
216091,
216103,
},
["Ira destrozadora"] = {
216072,
216073,
},
["Oleada de niebla"] = {
216074,
227344,
246328,
},
["Establecer crédito de misión de El rastro del hermano"] = {
216077,
},
["Marcador de zona de inicio (A)"] = {
216078,
},
["Marcador de zona de inicio (H)"] = {
216079,
},
["El archimago Vargoth está cerca"] = {
216080,
},
["Ardilla mecánica de bomba"] = {
216085,
216092,
216093,
320793,
320825,
320830,
},
["Embate arrasador"] = {
216088,
},
["Ritssyn Testallama"] = {
216089,
},
["¡Oh, bellotas!"] = {
216099,
},
["Explosión descontrolada"] = {
216110,
216111,
},
["Despejar zona"] = {
216112,
},
["Invocar la Luz"] = {
216122,
},
["Escalofrío sepulcral"] = {
216123,
216155,
216177,
269973,
},
["Corrupción de sangre"] = {
216128,
252595,
252600,
253579,
255045,
255705,
262987,
277048,
454007,
},
["Colmillo corrupto"] = {
216129,
},
["Invocar Acecha ojos marchito"] = {
216131,
216132,
},
["Buscador embozado"] = {
216133,
},
["Testallama"] = {
216139,
},
["Danza de plumas"] = {
216142,
216198,
216205,
},
["Distorsión infinita"] = {
216146,
},
["Naturaleza ígnea"] = {
216152,
216159,
},
["Gemelas eredar"] = {
216153,
216156,
216162,
},
["Invocar a gemela eredar"] = {
216154,
},
["Lady Sacrolash"] = {
216157,
},
["Bruja suprema Alythess"] = {
216160,
},
["Teletransporte a tierra de oculus"] = {
216163,
},
["Embate de alma vil"] = {
216164,
},
["Aura: piedra de alma Nocheterna utilizable"] = {
216166,
},
["Comprobación de invisibilidad"] = {
216171,
},
["Golpes maestros"] = {
216172,
},
["Invocar vehículo de rescate de murciélago vil"] = {
216174,
225306,
},
["Revelación de Su Hee"] = {
216179,
},
["Ruptura de energía"] = {
216184,
216185,
216186,
},
["Invocar cristales pulsantes"] = {
216193,
},
["Consagrar"] = {
216200,
216220,
216221,
233903,
236730,
236731,
236732,
},
["Señuelo"] = {
216209,
440553,
440562,
},
["Descarga de Almasombría"] = {
216210,
},
["Volar al Refugio Alblanco"] = {
216213,
216216,
},
["Foco de ritual"] = {
216215,
216223,
216226,
216529,
216530,
216534,
346447,
},
["Resolución llameante"] = {
216227,
},
["Sigilo de poder"] = {
216228,
216229,
},
["Receta: máscara de pellejo de guerra (Rango 2)"] = {
216231,
},
["Receta: guantes de pellejo de guerra (Rango 2)"] = {
216232,
},
["Receta: pantalones de pellejo de guerra (Rango 2)"] = {
216233,
},
["Receta: mandiletes de vínculo bélico (Rango 2)"] = {
216234,
},
["Receta: yelmo de guerra de vínculo bélico (Rango 2)"] = {
216235,
},
["Receta: leotardos de vínculo bélico (Rango 2)"] = {
216236,
},
["Descarga de cristal"] = {
216243,
},
["Poderío de cristal"] = {
216248,
216252,
},
["Atado con llamas"] = {
216256,
216257,
221429,
221430,
},
["Rastro de cliente"] = {
216258,
221806,
},
["Barrido de llamas"] = {
216267,
228226,
228227,
228228,
},
["Contemplación profunda"] = {
216268,
},
["Aura de permisividad"] = {
216269,
},
["Tajos salvajes"] = {
216273,
390864,
},
["Muchos caerán"] = {
216274,
},
["Restringir visión"] = {
216277,
216289,
},
["Helar hasta los huesos"] = {
216291,
216294,
},
["Hasta el final"] = {
216293,
},
["Invocar a Gravillo"] = {
216297,
},
["Invocar a Pinchu"] = {
216298,
},
["Torrente de esencia"] = {
216303,
},
["Piedra de alma Nocheterna"] = {
216307,
233595,
233621,
235223,
},
["Comer sentado"] = {
216322,
262289,
},
["Cruzado vengativo"] = {
216331,
216371,
281465,
394088,
},
["Estofado con patatas"] = {
216333,
216334,
},
["Cosmético de engendro de invasión de la Legión"] = {
216335,
222514,
},
["Reiniciar misión"] = {
216336,
241751,
283843,
},
["Represalia de la naturaleza"] = {
216340,
},
["Talla de runas"] = {
216341,
268207,
268210,
288097,
469379,
},
["Signo estelar: dragón"] = {
216344,
},
["Signo estelar: cazador"] = {
216345,
},
["Costillar"] = {
216347,
216354,
},
["Bombardeo Arcano"] = {
216349,
216350,
216351,
291230,
332892,
352556,
384581,
424951,
424953,
458423,
458433,
458438,
458439,
458444,
472723,
472734,
},
["Acuanato"] = {
216355,
},
["Escena de cliente de partida a la Costa Abrupta"] = {
216356,
225147,
},
["Grabado de runas"] = {
216357,
216358,
},
["Infierno creciente"] = {
216359,
216369,
},
["Ajustador de desbordamiento de PS mítico"] = {
216362,
},
["Mantener invocación: Phin"] = {
216364,
},
["Balista explosiva"] = {
216365,
},
["Resurgimiento de la tierra"] = {
216366,
},
["Vínculo eterno periódico"] = {
216370,
},
["Iniciador de Batalla por El Exodar"] = {
216378,
220513,
},
["Llevar dos barriles"] = {
216397,
217943,
},
["Runa purificada"] = {
216403,
216404,
251665,
251666,
},
["Crédito de muerte"] = {
216406,
216535,
220483,
227454,
227853,
227855,
228175,
228357,
240240,
241218,
241230,
241279,
241336,
244391,
244999,
245007,
245431,
245720,
245823,
245838,
245945,
245989,
245999,
246000,
246113,
246221,
247001,
247276,
247516,
248137,
248153,
248159,
248620,
248629,
248644,
248954,
249809,
249914,
249975,
250748,
250749,
250750,
251072,
251138,
251157,
251158,
251198,
251277,
251299,
251442,
251443,
252371,
252579,
252593,
252931,
252933,
253043,
253075,
253195,
253311,
253641,
253758,
253848,
253957,
254005,
254006,
254007,
254546,
254547,
254548,
254549,
254550,
254983,
256110,
256114,
256115,
256117,
256118,
256147,
256307,
256559,
256603,
258667,
258809,
261205,
261822,
261979,
262596,
262597,
262680,
262871,
262881,
263145,
265185,
265186,
265959,
266076,
267079,
267370,
267371,
267372,
267839,
268676,
268677,
268678,
268679,
268680,
268681,
268682,
268683,
268684,
268890,
268891,
268892,
269122,
269647,
269952,
271252,
272132,
272170,
272628,
273314,
273572,
273791,
274617,
275608,
276937,
277202,
277380,
278651,
278790,
278835,
278836,
279299,
280088,
280089,
280533,
280534,
280777,
280794,
280808,
280960,
281134,
281341,
281873,
282666,
282780,
282923,
283515,
283817,
283913,
283948,
283950,
283951,
283969,
284153,
284154,
284191,
284220,
284314,
285741,
285770,
285844,
286189,
287040,
287041,
287454,
287781,
288352,
288358,
288811,
289476,
290189,
290684,
290773,
290831,
290847,
291319,
291493,
291567,
292584,
292816,
293971,
294041,
296371,
296622,
296664,
297246,
298059,
299236,
299282,
299444,
299620,
299695,
299701,
299930,
299931,
300097,
300099,
300114,
300202,
300622,
301194,
301195,
301936,
302374,
302446,
303869,
303889,
304684,
304864,
304903,
304973,
305021,
305686,
305706,
305744,
305762,
305765,
305823,
305855,
305856,
305890,
306276,
306291,
306292,
306298,
306400,
306935,
306976,
307203,
307304,
309037,
309557,
309782,
310114,
311039,
311970,
311973,
312015,
314808,
315046,
315211,
315853,
315854,
315868,
315903,
315969,
316015,
316017,
316699,
316962,
316963,
316965,
316966,
316967,
317148,
317193,
317194,
317584,
317585,
317586,
317682,
317835,
317836,
317942,
317981,
318447,
319099,
319185,
319194,
319599,
319926,
320023,
320157,
321172,
322060,
323046,
325459,
325634,
325636,
326277,
326279,
326280,
326560,
326582,
326665,
326666,
326742,
326743,
327151,
327695,
327841,
329735,
330088,
330090,
330091,
330707,
330851,
331593,
331595,
331596,
331597,
331797,
331853,
331854,
331855,
331856,
333017,
335490,
335678,
336520,
336596,
336597,
338445,
339823,
340009,
340065,
340066,
342089,
342090,
342091,
342092,
342095,
342096,
342097,
342098,
342115,
342164,
342295,
343767,
343930,
343951,
343989,
343990,
344040,
344054,
344056,
344082,
344083,
344084,
344086,
344102,
344103,
344104,
344106,
344152,
344173,
344175,
344176,
344184,
344185,
344186,
344188,
344189,
344190,
344191,
344192,
344193,
344194,
344195,
344196,
344197,
344198,
344199,
344200,
344534,
344539,
344540,
344541,
344542,
344547,
344554,
344573,
344891,
345205,
345206,
345216,
345435,
345437,
345584,
345585,
345586,
345588,
345590,
345591,
345592,
345593,
345677,
345679,
345712,
345728,
345738,
345761,
345868,
345878,
345879,
345880,
345881,
345882,
345884,
345900,
345973,
346124,
346362,
346372,
346373,
347365,
347558,
347567,
347568,
347570,
347571,
347584,
347627,
347866,
347867,
348067,
348280,
348440,
348491,
350545,
351984,
352189,
352738,
353542,
354415,
355177,
355188,
355803,
355808,
355817,
360749,
368717,
368727,
368730,
368833,
368836,
368877,
370395,
371819,
},
["Profanación abyecta"] = {
216408,
},
["Purgar las Sombras"] = {
216409,
},
["Destierro Arcano"] = {
216414,
},
["Barra de hechizos de sacerdote Disciplina"] = {
216416,
},
["Imbuir de Luz"] = {
216418,
251479,
},
["Barra de hechizos de sacerdote Sagrado"] = {
216419,
},
["Estallido de Fuego"] = {
216427,
216428,
216429,
},
["\"Tercer aliento\""] = {
216431,
},
["Puño de hielo"] = {
216432,
},
["Llevando barril - Brazo derecho"] = {
216439,
},
["Llevando barril - Brazo izquierdo"] = {
216440,
},
["Invocar a Eitrigg"] = {
216443,
233790,
269222,
277385,
277386,
305920,
},
["Mano de sentencia"] = {
216444,
},
["Cancelar aura de Eitrigg"] = {
216447,
},
["Un movimiento sin igual: rastro del diablillo escurridizo"] = {
216454,
},
["Burbuja salina"] = {
216456,
216460,
216462,
297324,
297333,
297335,
297338,
297396,
297397,
297398,
297402,
302989,
302992,
303272,
303276,
},
["Inestabilidad de fragmento"] = {
216457,
1260264,
1260269,
},
["Engendro de alma atormentada"] = {
216459,
},
["Caña Sondaluz"] = {
216461,
216487,
216489,
216490,
216491,
216492,
},
["División de fragmento"] = {
216466,
},
["A la nieve"] = {
216467,
},
["Poción marina"] = {
216468,
},
["Emoción - ManosCerradas"] = {
216469,
},
["Machaque de energía"] = {
216478,
216485,
216495,
216498,
},
["Juramento"] = {
216483,
216502,
},
["Invocar a Dalton"] = {
216497,
},
["Vacío interminable"] = {
216501,
},
["Cancelar aura de Dalton"] = {
216503,
},
["Ola de aplastamiento"] = {
216504,
216507,
216517,
276984,
276985,
276986,
276988,
375385,
},
["La apuesta de la Llama Negra"] = {
216506,
216509,
216992,
216995,
217000,
217006,
},
["Fortuna celestial"] = {
216519,
216521,
},
["Prueba de visión de calavera de demonología"] = {
216524,
},
["Una última oferta: Invoca a Kil'jaeden"] = {
216525,
},
["Gafas birratizadoras XL"] = {
216526,
},
["Bendición de orador del agua"] = {
216528,
},
["Una última oferta: Invocar portal"] = {
216532,
},
["Una última oferta: Runas de portal"] = {
216533,
},
["Indumentaria: conjunto de placas de Gladiador belicista"] = {
216541,
216542,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador belicista"] = {
216543,
216544,
},
["Indumentaria: conjunto escamado de Gladiador belicista"] = {
216545,
216546,
},
["Indumentaria: armadura de cota guarnecida de Gladiador belicista"] = {
216547,
216548,
},
["Indumentaria: armadura de anillas de Gladiador belicista"] = {
216549,
216550,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador belicista"] = {
216551,
216552,
},
["Indumentaria: armadura de piel de hierro de Gladiador belicista"] = {
216553,
216554,
},
["Indumentaria: armadura de cuero de Gladiador belicista"] = {
216555,
216556,
},
["Indumentaria: armadura de seda de Gladiador belicista"] = {
216557,
216558,
},
["Indumentaria: armadura de satén de Gladiador belicista"] = {
216559,
216560,
},
["Indumentaria: armadura de tejido vil de Gladiador belicista"] = {
216561,
216562,
},
["Indumentaria: armadura de anillas de Combatiente primigenio"] = {
216565,
216566,
},
["Indumentaria: armadura de pellejo de dragón de Combatiente primigenio"] = {
216567,
216568,
},
["Indumentaria: conjunto de placas de tinieblas de Combatiente primigenio"] = {
216569,
216570,
},
["Indumentaria: armadura de tejido vil de Combatiente primigenio"] = {
216571,
216572,
},
["Indumentaria: armadura de piel de hierro de Combatiente primigenio"] = {
216573,
216574,
},
["Indumentaria: armadura de cuero de Combatiente primigenio"] = {
216575,
216576,
},
["Indumentaria: conjunto de placas de Combatiente primigenio"] = {
216577,
216578,
},
["Indumentaria: armadura de cota guarnecida de Combatiente primigenio"] = {
216579,
216580,
},
["Indumentaria: armadura de satén de Combatiente primigenio"] = {
216581,
216582,
},
["Indumentaria: conjunto escamado de Combatiente primigenio"] = {
216583,
216584,
},
["Indumentaria: armadura de seda de Combatiente primigenio"] = {
216585,
216586,
},
["Indumentaria: armadura de anillas de Gladiador primigenio"] = {
216587,
216588,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador primigenio"] = {
216589,
216590,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador primigenio"] = {
216591,
216592,
},
["Indumentaria: armadura de tejido vil de Gladiador primigenio"] = {
216593,
216594,
},
["Indumentaria: armadura de piel de hierro de Gladiador primigenio"] = {
216595,
216596,
},
["Indumentaria: armadura de cuero de Gladiador primigenio"] = {
216597,
216598,
},
["Indumentaria: conjunto de placas de Gladiador primigenio"] = {
216599,
216600,
},
["Indumentaria: armadura de cota guarnecida de Gladiador primigenio"] = {
216601,
216602,
},
["Indumentaria: armadura de satén de Gladiador primigenio"] = {
216603,
216604,
},
["Indumentaria: conjunto escamado de Gladiador primigenio"] = {
216605,
216606,
},
["Indumentaria: armadura de seda de Gladiador primigenio"] = {
216607,
216608,
},
["Visitantes inesperados: Caria y Varedis se van"] = {
216609,
},
["Indumentaria: armadura de anillas de Combatiente belicista"] = {
216610,
216611,
},
["Indumentaria: armadura de pellejo de dragón de Combatiente belicista"] = {
216612,
216613,
},
["Indumentaria: conjunto de placas de tinieblas de Combatiente belicista"] = {
216614,
216615,
},
["Indumentaria: armadura de tejido vil de Combatiente belicista"] = {
216616,
216617,
},
["Indumentaria: armadura de piel de hierro de Combatiente belicista"] = {
216618,
216619,
},
["Indumentaria: armadura de cuero de Combatiente belicista"] = {
216620,
216621,
},
["Indumentaria: conjunto de placas de Combatiente belicista"] = {
216622,
216623,
},
["Indumentaria: armadura de cota guarnecida de Combatiente belicista"] = {
216624,
216625,
},
["Indumentaria: armadura de satén de Combatiente belicista"] = {
216626,
216627,
},
["Indumentaria: conjunto escamado de Combatiente belicista"] = {
216628,
216629,
},
["Indumentaria: armadura de seda de Combatiente belicista"] = {
216630,
216631,
},
["Indumentaria: armadura de anillas de Combatiente salvaje"] = {
216632,
216633,
},
["Indumentaria: armadura de pellejo de dragón de Combatiente salvaje"] = {
216634,
216635,
},
["Indumentaria: conjunto de placas de tinieblas de Combatiente salvaje"] = {
216636,
216637,
},
["Indumentaria: armadura de tejido vil de Combatiente salvaje"] = {
216638,
216639,
},
["Indumentaria: armadura de piel de hierro de Combatiente salvaje"] = {
216640,
216641,
},
["Indumentaria: armadura de cuero de Combatiente salvaje"] = {
216642,
216643,
},
["Indumentaria: conjunto de placas de Combatiente salvaje"] = {
216644,
216645,
},
["Indumentaria: armadura de cota guarnecida de Combatiente salvaje"] = {
216646,
216647,
},
["Indumentaria: armadura de satén de Combatiente salvaje"] = {
216648,
216649,
},
["Indumentaria: conjunto escamado de Combatiente salvaje"] = {
216650,
216651,
},
["Indumentaria: armadura de seda de Combatiente salvaje"] = {
216652,
216653,
},
["Indumentaria: armadura de anillas de Gladiador salvaje"] = {
216654,
216655,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador salvaje"] = {
216656,
216657,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador salvaje"] = {
216658,
216659,
},
["Indumentaria: armadura de tejido vil de Gladiador salvaje"] = {
216660,
216661,
},
["Indumentaria: armadura de piel de hierro de Gladiador salvaje"] = {
216662,
216663,
},
["Indumentaria: armadura de cuero de Gladiador salvaje"] = {
216664,
216665,
},
["Indumentaria: conjunto de placas de Gladiador salvaje"] = {
216666,
216667,
},
["Indumentaria: armadura de cota guarnecida de Gladiador salvaje"] = {
216668,
216669,
},
["Indumentaria: armadura de satén de Gladiador salvaje"] = {
216670,
216671,
},
["Indumentaria: conjunto escamado de Gladiador salvaje"] = {
216672,
216673,
},
["Indumentaria: armadura de seda de Gladiador salvaje"] = {
216674,
216675,
},
["La invasión de Niskara: Teletransporte a la gesta de Niskara - Versión de Altruis"] = {
216677,
},
["Activar consola de control"] = {
216679,
232566,
232591,
},
["La invasión de Niskara: Teletransporte a la gesta de Niskara - Versión de Kayn"] = {
216680,
},
["Final de la noche"] = {
216688,
339341,
},
["Cristal de hielo"] = {
216696,
},
["Pulso gélido"] = {
216697,
460623,
},
["Segar almas"] = {
216698,
},
["Fingir y volver a la vida"] = {
216709,
},
["Consumición de alma atormentada"] = {
216714,
},
["Ráfaga abisal"] = {
216718,
1235362,
1271479,
1272815,
1272820,
1295237,
1295243,
},
["Anillo de Sombras"] = {
216723,
216725,
216726,
216727,
216728,
},
["Arsenal: armas de Combatiente primigenio"] = {
216729,
216730,
},
["Arsenal: armas de Combatiente belicista"] = {
216731,
216732,
},
["Arsenal: armas de Combatiente salvaje"] = {
216733,
216734,
},
["Arsenal: armas de Gladiador primigenio"] = {
216735,
216736,
},
["Arsenal: armas de Gladiador salvaje"] = {
216738,
216739,
},
["Arsenal: armas de Gladiador belicista"] = {
216740,
216741,
},
["Exceso de poder"] = {
216745,
216746,
459275,
459276,
459282,
459320,
},
["Invocar exiliado Marchito"] = {
216747,
219220,
223091,
223745,
},
["Invocar rabioso Marchito"] = {
216750,
},
["Invocar furibundo de maná Marchito"] = {
216752,
},
["Invocar mirahechizos Marchito"] = {
216753,
},
["Ola oscura"] = {
216756,
216866,
234685,
234686,
235047,
235048,
235049,
235050,
345067,
},
["Expulsión de energía"] = {
216763,
216765,
216766,
216770,
216771,
216772,
216779,
386077,
386338,
},
["Ascuas viles"] = {
216768,
216781,
216794,
227446,
},
["Cosméticos de Legertha"] = {
216778,
},
["Seguidor: Loren Pezuña Tempestuosa"] = {
216785,
},
["Seguidor: Rexxar"] = {
216787,
273025,
},
["Seguidora: Maestra de bestias Hilaire"] = {
216788,
},
["Seguidora: Addie Silbarisma"] = {
216789,
},
["Seguidor: Hemet Nesingwary"] = {
216790,
},
["Seguidor: Montero Blake"] = {
216791,
},
["Seguidor: Halduron Alasol"] = {
216793,
},
["Baile de espinas"] = {
216796,
},
["Devorar fanático"] = {
216797,
216826,
},
["Retirar gujas"] = {
216799,
},
["Robar huevo"] = {
216800,
216809,
216811,
},
["Enigma de la tierra completado"] = {
216801,
216840,
},
["Poción de desafío"] = {
216802,
},
["Poción de invisibilidad trivial"] = {
216805,
},
["Salto perverso"] = {
216808,
216834,
455016,
455027,
463272,
463274,
},
["Poción de sentidos agudizados"] = {
216810,
},
["Proyección espiritual"] = {
216816,
},
["¡Haces pum!"] = {
216817,
216822,
},
["Ashildir atrapada"] = {
216818,
},
["Celemín de manzanas"] = {
216827,
},
["Nictosis"] = {
216830,
216832,
216877,
216878,
219334,
},
["Invocar ensamblaje"] = {
216835,
252240,
313731,
365779,
},
["Remanente de la Luz"] = {
216837,
},
["Conversación - H - Vuelo de Colmillosauro"] = {
216838,
},
["Enigmas completados"] = {
216839,
},
["Enigma de la flor completado"] = {
216841,
216842,
},
["Patear puerta"] = {
216844,
217035,
},
["Enigma de pureza completado"] = {
216845,
216846,
},
["Garrote sacudetierra"] = {
216847,
},
["Piedra de alma Nocheterna vil"] = {
216848,
},
["Deber sagrado"] = {
216853,
1266403,
},
["Devorar langosta"] = {
216854,
},
["Custodiado por la Luz"] = {
216855,
216857,
},
["Aura: eliminar guardián de Vargoth"] = {
216858,
},
["Desconcierto fúngico"] = {
216859,
},
["Sentencias del puro"] = {
216860,
216869,
217848,
355858,
355867,
356047,
},
["Crédito: Piedra ritual destruida"] = {
216863,
},
["Absorber aethril"] = {
216865,
},
["Sedante temporal"] = {
216867,
},
["Agarrar comemoscas"] = {
216874,
},
["Avatar de las Sombras"] = {
216885,
216887,
216888,
},
["Desensamblar"] = {
216891,
},
["Conversación - A - Vuelo de Danath"] = {
216892,
},
["Poder de la Luz"] = {
216894,
},
["Inicio de disolver Vacío"] = {
216900,
252489,
297330,
404172,
1221942,
1227907,
1236915,
1237943,
},
["Daño cronometrado"] = {
216902,
},
["Amor mrlglr"] = {
216905,
},
["Fuerza devoramundos"] = {
216909,
217039,
},
["Ola de terror"] = {
216911,
216917,
216919,
249246,
249248,
316211,
1264693,
},
["Olas de terror"] = {
216916,
249250,
},
["Frasco de maná de Kel'danath"] = {
216918,
},
["Soltar grano"] = {
216922,
},
["Seguidora: Julia Celeste"] = {
216923,
},
["Seguidora: Delas Dienteluna"] = {
216924,
},
["Seguidor: Arator el Redentor"] = {
216925,
},
["Seguidor: Lothraxion"] = {
216926,
},
["La invasión de Niskara: Volar"] = {
216927,
},
["Coger núcleo de energía"] = {
216932,
},
["Comandante Marchito - Modo de caos"] = {
216937,
},
["Comandante Marchito - Modo de seguimiento"] = {
216938,
},
["¡Sígueme!"] = {
216942,
},
["¡Caos!"] = {
216943,
216958,
317773,
317789,
319564,
},
["Prueba de destripamiento vil"] = {
216949,
},
["Traje de palanquín"] = {
216951,
228113,
},
["Portador frontal derecho"] = {
216959,
},
["Can manáfago volantón"] = {
216962,
224201,
},
["Resonancia elemental"] = {
216964,
216970,
1258895,
},
["Barra de energía morada"] = {
216966,
},
["Aura de guardián de transición de Silgryn"] = {
216971,
},
["Crédito - Escena del Rey dios"] = {
216973,
},
["Invocar palanquín"] = {
216980,
},
["Aura de zorro bailarín"] = {
216982,
},
["Disolver ojo del Vacío"] = {
216984,
},
["La invasión de Niskara: Fundido a negro"] = {
216986,
},
["Internal Only - Crear tropas de brujos"] = {
216989,
},
["Absorber energía inestable"] = {
216998,
381574,
},
["Asfixia bestial"] = {
217002,
217007,
},
["Niebla somnífera"] = {
217003,
217018,
249235,
249239,
356984,
},
["Temporizador de resistencia"] = {
217004,
},
["Víctima"] = {
217005,
},
["Nube somnífera"] = {
217012,
249240,
356985,
360229,
360235,
360239,
360260,
},
["Estallido vil"] = {
217013,
},
["Teletransporte a la Guarida de Kyrtos"] = {
217015,
},
["Sentidos amplificados"] = {
217016,
},
["Somnolencia"] = {
217017,
229596,
249238,
355561,
},
["Sentidos embotados"] = {
217021,
},
["Cornada de cornamenta"] = {
217023,
},
["Llamar a masa de esbirros furiosos"] = {
217028,
},
["Espectro desvanecido"] = {
217038,
},
["Ilusión de las Sombras"] = {
217040,
217043,
217044,
249242,
249244,
249245,
},
["Remanente devorador"] = {
217046,
217048,
217054,
},
["Pisotear fruta de maná"] = {
217056,
217057,
217062,
},
["Golpe de sentencia"] = {
217058,
},
["Llevando barril"] = {
217059,
289024,
329088,
},
["Skybox de introducción"] = {
217061,
},
["Activar piedra de alma Nocheterna"] = {
217063,
},
["Chasquido pesaroso"] = {
217066,
},
["Lanzamiento de la IA - Piedra rúnica potenciada"] = {
217072,
},
["Recoger langosta"] = {
217074,
},
["Piedra rúnica potenciada"] = {
217077,
},
["Muertes gloriosas"] = {
217078,
},
["Canalización invisible"] = {
217084,
235739,
382195,
},
["Ráfaga de maná"] = {
217085,
405870,
225404,
1226383,
1226431,
},
["Protección del sueño"] = {
217086,
},
["Golpe de hojas gemelas"] = {
217087,
449690,
449797,
449798,
},
["Puñalada perforadora"] = {
217091,
},
["Locura de las Sombras"] = {
217093,
249228,
},
["Conoce a tu presa"] = {
217094,
},
["Ira famélica"] = {
217095,
},
["La invasión de Niskara: paso 01 - Invocar vehículo de artillería"] = {
217100,
},
["Vigor vil"] = {
217101,
},
["Artillería del Martillo Vil"] = {
217102,
},
["Llevar percebe"] = {
217103,
},
["La invasión de Niskara: paso 01 - Canalizar hacia vehículo de artillería frente al objetivo"] = {
217105,
},
["Cúpula del Trueno"] = {
217114,
217115,
217116,
217117,
217118,
},
["Neblina insidiosa"] = {
217119,
217121,
217122,
217125,
217126,
217130,
},
["Viento viviente"] = {
217123,
217127,
217129,
217131,
217139,
217141,
},
["Espinas de la Pesadilla"] = {
217124,
217132,
},
["Transformar cruzado"] = {
217133,
},
["Gesta de calentamiento de adquisición de guerrero Furia"] = {
217143,
},
["Iniciar juego"] = {
217144,
271446,
271585,
272999,
273000,
273001,
273002,
273003,
276200,
},
["La invasión de Niskara: paso 01 - Devastador de la Legión - Lanzamiento de cañón vil"] = {
217147,
},
["Escrito de ilusiones - Azeroth"] = {
217151,
},
["Movimiento lunar"] = {
217153,
217155,
281521,
},
["La invasión de Niskara: paso 01 - Devastador de la Legión - Efecto de cañón vil"] = {
217154,
},
["Ritual"] = {
217156,
235089,
235095,
235099,
235100,
258386,
258388,
278135,
293036,
293041,
308920,
312166,
319449,
320133,
329890,
338139,
1242450,
1257630,
1257652,
1264014,
1264044,
},
["Herida dentada"] = {
217157,
311122,
313674,
},
["Armas dentadas"] = {
217158,
},
["Tromba de arpones"] = {
217160,
246286,
276198,
276252,
},
["Reprimenda Arcana"] = {
217161,
},
["Completar el juego"] = {
217162,
},
["Corrupción de frondasueño"] = {
217164,
},
["Desenredar"] = {
217165,
466282,
1264378,
1264379,
},
["Conoce a tu presa - Máquina"] = {
217168,
},
["Cazador de máquinas"] = {
217170,
},
["Escrito de ilusiones - Terrallende"] = {
217171,
},
["Escrito de ilusiones - Rasganorte"] = {
217172,
},
["Escrito de ilusiones - Cataclismo"] = {
217173,
},
["Escrito de ilusiones - Señores elementales"] = {
217174,
},
["Escrito de ilusiones - Pandaria"] = {
217175,
},
["Escrito de ilusiones - Secretos del Shadopan"] = {
217177,
},
["Rebobinar heridas"] = {
217178,
},
["Agarrar Marchito"] = {
217179,
220642,
220646,
220648,
},
["Escrito de ilusiones - Draenor"] = {
217180,
},
["Torrente de viento"] = {
217182,
217190,
217197,
},
["Elaborar vino de arco no fortificado"] = {
217189,
223149,
},
["Golpear muro"] = {
217193,
217195,
},
["Tomando muestras..."] = {
217194,
},
["Crédito de néctar"] = {
217199,
},
["Crédito de jarabe"] = {
217201,
},
["Pisotear uvas"] = {
217202,
},
["Añadir frutasombría"] = {
217203,
},
["Añadir agua purificada"] = {
217204,
},
["Añadir lirio de la noche"] = {
217205,
},
["Añadir agua pura"] = {
217213,
},
["Añadir agua pura - Primero"] = {
217214,
},
["Dulcísimo"] = {
217215,
},
["Añadir grano"] = {
217216,
},
["Añadir grano - Primero"] = {
217217,
},
["Cría de raya látigo"] = {
217218,
},
["Añadir cerveza maloliente"] = {
217219,
},
["Añadir cerveza maloliente - Primero"] = {
217220,
},
["Potenciar farol"] = {
217223,
217231,
217275,
},
["Añadir plátanos"] = {
217224,
},
["Añadir plátanos - Primero"] = {
217225,
},
["Torrente arrasador"] = {
217229,
},
["¡Agrio!"] = {
217232,
},
["Salto de introducción"] = {
217233,
217234,
},
["Rey Mono - Activador general 49"] = {
217244,
},
["Aura de fracaso"] = {
217247,
},
["Crédito de agua pura"] = {
217248,
},
["Chorro masivo"] = {
217249,
217277,
},
["Agua pura añadida"] = {
217251,
},
["Fracaso - Texto de fallo de expiración de plazo"] = {
217252,
},
["Vapor de aguas puras"] = {
217256,
},
["Ilusión: fuego solar"] = {
217257,
},
["Ilusión: escarcha de alma"] = {
217258,
},
["Teletransporte - Tramo Piedranegra"] = {
217259,
},
["Ilusión: resguardo de hojas"] = {
217261,
},
["Ilusión: coloso"] = {
217265,
},
["Ilusión: marca de Sombraluna"] = {
217267,
},
["Hojacardo - Sostener frondasueño"] = {
217268,
},
["Ilusión: marca de los Mano Destrozada"] = {
217269,
},
["Ilusión: marca de los Foso Sangrante"] = {
217270,
},
["Ilusión: marca de los Roca Negra"] = {
217271,
},
["Entrar en Alianza de la Costa Abrupta"] = {
217273,
},
["Fracaso - El Rey Mono dice un texto de fracaso aleatorio"] = {
217274,
},
["Grano"] = {
217278,
},
["Crédito de grano"] = {
217280,
},
["Elaboración de vino de arco fallida"] = {
217281,
},
["Grano añadido"] = {
217282,
},
["Ettin ataca edificio"] = {
217284,
},
["Cerveza maloliente"] = {
217286,
},
["Crédito de cerveza maloliente"] = {
217287,
},
["Vapor de cerveza maloliente"] = {
217288,
},
["Thassarian"] = {
217289,
},
["Cerveza maloliente añadida"] = {
217290,
},
["Reputación de Margoss"] = {
217291,
219392,
},
["Eliminar acumulación de Pisotear uvas"] = {
217292,
223159,
},
["Plátano"] = {
217294,
255123,
},
["Crédito de plátano"] = {
217295,
},
["Plátano añadido"] = {
217296,
},
["Desafío del Rey Mono - Principal"] = {
217297,
},
["Evento - Dentellada de Guarm"] = {
217298,
},
["Invocar al maestro Rey Mono"] = {
217302,
},
["Dentellada de Guarm"] = {
217303,
},
["Seguidor: Meryl Tormenta Vil"] = {
217305,
},
["Conoce a tu presa - Bestia"] = {
217306,
},
["Cazador de bestias"] = {
217307,
},
["Conoce a tu presa - Demonio"] = {
217308,
},
["Invocar a Margaux"] = {
217309,
},
["Seguidor: Archimago Vargoth"] = {
217310,
},
["Conoce a tu presa - Dragón"] = {
217312,
},
["Cazador de dragones"] = {
217313,
},
["Conoce a tu presa - Elemental"] = {
217314,
},
["Cazador de elementales"] = {
217315,
},
["Conoce a tu presa - Gigante"] = {
217316,
},
["Cazador de gigantes"] = {
217317,
},
["Conoce a tu presa - No-muerto"] = {
217318,
},
["No-muerto cazador"] = {
217319,
},
["Conoce a tu presa - Humanoide"] = {
217320,
},
["Medidor de poder de brebaje"] = {
217321,
},
["Cazador de humanoides"] = {
217322,
},
["Activar Eliminar acumulación de Pisotear uvas"] = {
217323,
},
["Activar Eliminar frutasombría"] = {
217327,
},
["Activar Eliminar agua purificada"] = {
217328,
},
["Activar Eliminar lirio de la noche"] = {
217329,
},
["Dar suministros"] = {
217330,
218166,
},
["Brebaje completado"] = {
217331,
},
["Aura de brebaje completado"] = {
217332,
},
["Abandonar Q:42868"] = {
217333,
},
["Llenar medidor de poder del brebaje"] = {
217334,
},
["Reducir medidor de poder de brebaje"] = {
217336,
217346,
},
["Borrar medidor de poder de brebaje"] = {
217337,
},
["Racha enfocada"] = {
217338,
217340,
217341,
217345,
241773,
241775,
},
["Fracaso de forzar lanzamiento"] = {
217339,
},
["Tela de araña vil"] = {
217342,
256401,
261911,
434828,
434830,
435466,
439205,
},
["Invocar a mascota Apata para volar a Monte Alto"] = {
217343,
},
["Electrificar"] = {
217344,
217352,
247542,
250078,
294239,
297861,
304746,
304747,
},
["Fuerza del viento"] = {
217347,
217348,
},
["Teletransporte - Ubicación inicial del atacante"] = {
217350,
},
["Teletransporte - Ubicación inicial del defensor"] = {
217351,
},
["Avería Arcana"] = {
217354,
},
["Activador de alcance de Ashildir"] = {
217358,
},
["Vórtice turbulento"] = {
217360,
217361,
217362,
},
["Visión de interruptor de teletransporte abierto"] = {
217366,
},
["Pesadilla sobrecogedora"] = {
217368,
},
["Condena a muerte"] = {
217376,
217377,
},
["El último mensaje"] = {
217378,
217379,
217528,
217566,
217567,
217569,
217570,
},
["Golpeado por el trueno"] = {
217383,
217384,
255817,
257516,
284149,
376238,
392127,
396278,
396342,
1235657,
1242210,
1242356,
1242419,
},
["Embestida espinosa"] = {
217385,
},
["Misiles de alma"] = {
217386,
233447,
},
["Condenado a muerte"] = {
217389,
},
["La invasión de Niskara: paso 01 - Devastador de la Legión - Efecto de cañón vil de PJ"] = {
217393,
},
["Golpes aullantes"] = {
217398,
217401,
},
["Sostener pescado"] = {
217400,
267970,
375027,
},
["Lanzar pescado"] = {
217402,
240780,
240781,
240793,
269927,
373945,
399941,
399943,
430332,
},
["Giro Arcano"] = {
217414,
225091,
225094,
225095,
424359,
},
["Tempestad vil"] = {
217417,
217421,
217424,
217425,
217728,
217729,
217730,
217731,
},
["Ilusión: Pesadilla"] = {
217435,
},
["Aceleración de cámara de envejecimiento"] = {
217437,
217438,
},
["Ilusión: Chronos"] = {
217440,
},
["Invocar cometa de Tak-Tak (taxi oscuro)"] = {
217441,
},
["Volar a Pandaria"] = {
217442,
217444,
},
["Aplicar descanso - Jugador en interior"] = {
217443,
},
["Prueba - Objetivo de objeto actual"] = {
217445,
},
["Ilusión: Escarcha letal"] = {
217453,
},
["Bebidas espirituosas de espíritu"] = {
217461,
},
["Fase de Elya"] = {
217472,
217619,
},
["Mirada de Collidus el Vigía"] = {
217473,
217474,
226902,
},
["Aullido de Hati"] = {
217475,
217477,
217503,
},
["Visión de lanzar frutasombría"] = {
217476,
},
["Subyugación vil"] = {
217480,
},
["Artesana tormentosa"] = {
217481,
},
["Visión de lanzar agua purificada"] = {
217482,
},
["Visión de lanzar jazmín de plata"] = {
217485,
},
["Invocar místico Rocavil"] = {
217486,
217487,
},
["Invocar domador de bestias Rocavil"] = {
217488,
},
["Cerveza negra Gordok"] = {
217489,
},
["Tempestad volátil"] = {
217491,
217556,
217562,
217575,
},
["Armonizar haz: azul"] = {
217492,
},
["Final del juego"] = {
217493,
217972,
272069,
},
["Armadura ardiente"] = {
217495,
231363,
334417,
},
["Fragmento de la Prisión del Traidor"] = {
217496,
217500,
},
["Cerveza Sangrerroja de Mannoroth"] = {
217504,
},
["Activador de diálogo tras éxito en pisotear fruta"] = {
217506,
223158,
},
["Lucecita"] = {
217507,
},
["Fijación"] = {
217508,
},
["La invasión de Niskara: paso 01 - Invocar vehículo de rescate de murciélago vil"] = {
217513,
},
["Cascahuesos"] = {
217515,
217516,
217542,
},
["Mancha rebosante"] = {
217517,
217518,
217527,
217529,
},
["Pilares del Portal Oscuro"] = {
217519,
217551,
337065,
337096,
346499,
346500,
},
["La invasión de Niskara: paso 01 - Hechizo para salir del vehículo de rescate de murciélago vil"] = {
217520,
},
["Draco de piedra liberado"] = {
217547,
},
["Fuente volátil"] = {
217553,
},
["Ráfaga vil caótica"] = {
217554,
217555,
217590,
217715,
223421,
223422,
223424,
223425,
223428,
},
["Ira ancestral: Fuego"] = {
217563,
},
["Cosmético de ancestro Tótem Sangriento"] = {
217572,
},
["El último mensaje: Abandonar misión"] = {
217576,
},
["Golpe torturado"] = {
217581,
217620,
217629,
},
["Hoja salobre"] = {
217582,
217584,
217587,
217588,
},
["Tormento Arcano"] = {
217583,
395650,
395651,
1278280,
1278777,
1278781,
1278787,
1278904,
1278905,
1278931,
1278972,
1279016,
},
["Crear envío - Tropa - Brujo - Acólito - Invocadores de la Cosecha Oscura"] = {
217592,
},
["Llama vil viviente"] = {
217593,
217595,
217600,
},
["Construir tropa - Brujo A - Invocadores de la Cosecha Oscura"] = {
217594,
},
["Sombrero de novato místico"] = {
217597,
},
["Enigmas completados - Mantener"] = {
217606,
},
["Maestro cervecero - Activador general 50"] = {
217608,
},
["Trituración de cristal"] = {
217613,
},
["Teletransporte a acechador de la Alianza"] = {
217614,
228799,
290398,
},
["Fuente de Fuente de la Noche - Misil"] = {
217616,
},
["Fuente de Fuente de la Noche"] = {
217617,
},
["Viajar al Templo del Dragón de Jade"] = {
217618,
},
["Derribar"] = {
217621,
},
["Crédito - Escudo examinado"] = {
217623,
},
["Transformación de Elya"] = {
217632,
},
["Envoltura de invierno de Ovyd"] = {
217634,
217642,
217647,
},
["Escrito de ilusiones: Azeroth"] = {
217637,
},
["Recogiendo energía"] = {
217640,
218813,
},
["Escrito de ilusiones: Terrallende"] = {
217641,
},
["Escrito de ilusiones: Rasganorte"] = {
217644,
},
["Escrito de ilusiones: Cataclismo"] = {
217645,
},
["Resucitar la Tierra"] = {
217648,
},
["Escrito de ilusiones: señores elementales"] = {
217649,
},
["Escrito de ilusiones: Pandaria"] = {
217650,
},
["Escrito de ilusiones: secretos del Shadopan"] = {
217651,
},
["Cristales Ley pequeños"] = {
217652,
},
["Escrito de ilusiones: Draenor"] = {
217655,
},
["Engendro de conejito de la Fuente de la Noche"] = {
217656,
},
["Gesta - Invocar Pétalo Estival 1a"] = {
217659,
},
["Libros de Elya A"] = {
217664,
},
["Libros de Elya B"] = {
217665,
},
["Gesta - Invocar Pétalo Estival 2"] = {
217666,
},
["Gesta - Invocar Rey Mono 1a"] = {
217667,
},
["Solicitar visita del maestro"] = {
217668,
},
["Gesta - Invocar Rey Mono 2"] = {
217669,
},
["Marcar a Daglop - Asignador de misiones"] = {
217678,
},
["La invasión de Niskara: paso 02 - Salto de cazadores de demonios"] = {
217680,
},
["Invocadores de la Cosecha Oscura"] = {
217682,
217683,
217684,
224291,
224292,
224293,
},
["Lanzar salchicha"] = {
217685,
},
["Impacto de Lanzar salchicha"] = {
217686,
},
["Refrigerio conjurado de Meryl"] = {
217687,
},
["Crédito - Escudo examinado (retraso)"] = {
217696,
},
["Invocar a espía Nocheterna"] = {
217698,
},
["Guardián opalescente"] = {
217700,
},
["Deberes adicionales"] = {
217704,
217821,
},
["Efecto de cita"] = {
217706,
},
["¡Arresto!"] = {
217707,
},
["Gorro salchicha famoso de Gravil Trenzadorada"] = {
217708,
},
["Iniciar infierno de balas"] = {
217709,
217711,
217712,
217713,
217714,
},
["¡Expulsado!"] = {
217710,
},
["Invocar acechador de escudo"] = {
217718,
},
["Finalizar infierno de balas"] = {
217720,
},
["Incineratus"] = {
217724,
217726,
217732,
217737,
},
["Bombardeo orbital"] = {
217734,
217736,
222182,
},
["Capa de llamas viles"] = {
217735,
217741,
},
["Rasgadura Arcana"] = {
217739,
217823,
290014,
},
["Llevar huevos"] = {
217743,
},
["Marcharse"] = {
217751,
221360,
},
["Invocar a sargento Nocheterna"] = {
217753,
},
["Motor vil"] = {
217754,
225713,
226226,
235783,
240062,
241764,
241769,
},
["Invocar a la teniente Piet"] = {
217755,
},
["Busto parlante de Elvire"] = {
217757,
},
["Busto parlante de Oculeth"] = {
217758,
},
["Reproducir escena de núcleo: capítulo 1"] = {
217760,
},
["Compartir vino de arco"] = {
217761,
},
["Fórmula: escrito de ilusiones: señores elementales"] = {
217762,
},
["Electrocutar bicho"] = {
217763,
},
["Licor salvaje de Lorcan"] = {
217764,
},
["Crédito de sobornar a Arluin/gasto de maná"] = {
217772,
},
["Centro de mando de la Legión: humo de motor"] = {
217773,
},
["Ilusión: runa de cuchilla de hielo"] = {
217776,
},
["Devorar mente"] = {
217777,
217778,
},
["Bomba de Fuego vil"] = {
217785,
217786,
217787,
217788,
219638,
},
["Saltar sobre murciélago vil"] = {
217798,
},
["Invocar a Julia Celeste"] = {
217799,
224350,
},
["Pozo de gravedad vil"] = {
217809,
},
["Murciélago vil de Niskara sin jinete periódico"] = {
217811,
},
["El destino de Hodir"] = {
217812,
},
["Fu Zan"] = {
217813,
},
["Recuperar a Fu Zan"] = {
217814,
},
["Salto potenciado"] = {
217815,
218028,
1285695,
},
["Preparación para el inicio del evento de oleada"] = {
217816,
},
["Efectos de aparición"] = {
217822,
},
["Pulso volátil"] = {
217826,
217940,
},
["Conversación de activación de recogida"] = {
217829,
},
["Ira ancestral: Escarcha"] = {
217831,
},
["Prueba en el templo - Abandonar"] = {
217833,
217862,
217863,
217864,
},
["Ira ancestral: Arcano"] = {
217834,
},
["Cebo hipermagnético"] = {
217835,
},
["Sardina aurífaga"] = {
217836,
},
["Pegote de superadhesivo"] = {
217837,
},
["Generador de microvórtices"] = {
217838,
},
["Cristal de los deseos"] = {
217839,
},
["Agente de enlace alquímico"] = {
217840,
},
["Varita de succión"] = {
217841,
225104,
},
["Estrella marina con hilo"] = {
217842,
},
["Crear ampolla de energía de la Fuente de la Noche"] = {
217843,
},
["Aparato agarrador diminuto"] = {
217844,
},
["Crédito de recogida de vino de arco"] = {
217845,
},
["Manada espiritual"] = {
217850,
226888,
},
["Desentrañar las runas"] = {
217857,
},
["Runas protectoras"] = {
217858,
217859,
},
["Activar módulo 3-5x1"] = {
217865,
},
["Marca de Sigvid"] = {
217866,
217867,
217873,
},
["Bomba ardiente"] = {
217874,
217877,
217879,
},
["Abrir puerta de celda"] = {
217881,
},
["Sostener remos"] = {
217882,
217910,
},
["Aura de supresión de poder legendario"] = {
217883,
},
["Descarga de salmuera"] = {
217884,
217991,
298820,
},
["Aeosera oculta"] = {
217885,
},
["Despejar aura de Aeosera"] = {
217886,
},
["Quintaesencia sin límites"] = {
217887,
218277,
222542,
},
["Energías crudas"] = {
217892,
217899,
305361,
},
["Llamas coléricas"] = {
217893,
217897,
217900,
217903,
217907,
},
["Ritual de Nobundo"] = {
217896,
},
["Construyendo..."] = {
217898,
},
["Empezar a remar"] = {
217904,
},
["Dejar de remar"] = {
217906,
},
["Disfraz exquisito de Grommash"] = {
217917,
},
["Marcar bote de remos"] = {
217918,
},
["Cometa helado"] = {
217919,
217920,
217921,
217922,
217925,
217928,
217929,
218390,
},
["Ráfaga febril"] = {
217923,
},
["Corriente de resaca"] = {
217926,
302153,
302170,
1254251,
},
["Pisotón infernal"] = {
217931,
217934,
248505,
248506,
},
["Indicador de fuera de alcance"] = {
217932,
228413,
},
["Actualizar datos de misión adicionales"] = {
217935,
},
["Desechar toneles"] = {
217944,
},
["Desechar tonel izquierdo"] = {
217945,
},
["Engendro de la Pesadilla"] = {
217953,
218629,
218630,
218631,
218632,
},
["Destruir botella"] = {
217960,
},
["Llamar al Martillo Vil"] = {
217961,
219975,
},
["La invasión de Niskara: Haz del Martillo Vil - Canalizar"] = {
217963,
},
["Huevo fosilizado"] = {
217964,
},
["Hechizo de aparición de centinela"] = {
217971,
},
["Crisálida de espuma de mar"] = {
217976,
},
["Arrodillarse con miedo"] = {
217977,
},
["Reunir a los defensores"] = {
217984,
},
["Infección atormentadora"] = {
217987,
217989,
217990,
},
["La invasión de Niskara: paso 06 - Efectos de base de Kil'jaeden y activador de área de daño"] = {
217988,
},
["Pulsarcano"] = {
218003,
218005,
218012,
299580,
299581,
},
["Perdición de Kil'jaeden"] = {
218004,
},
["Hacha de runas resplandeciente"] = {
218006,
},
["Interacción de Velen con muñeco"] = {
218007,
},
["Desechar tonel derecho"] = {
218008,
},
["Torbellino de runas"] = {
218017,
},
["Resonancia cristalina"] = {
218020,
218021,
},
["Hojas famosas"] = {
218022,
},
["Honor de héroe"] = {
218023,
218029,
218036,
218084,
218086,
328583,
328584,
},
["La invasión de Niskara: Haz del Martillo Vil - Efecto"] = {
218052,
},
["Aparición de araña invocada de arañita venenosa"] = {
218073,
},
["Embate de gigante"] = {
218077,
},
["Portal para mascotas de bolsillo"] = {
218078,
},
["Aparición de punto de anclaje ambiental de cadáver"] = {
218079,
},
["Lanzamiento de ettin cosmético"] = {
218080,
},
["Filoluna"] = {
218081,
218085,
},
["Reunir cofre"] = {
218088,
},
["Bramido de aguas profundas"] = {
218090,
218112,
},
["Pesadilla pura"] = {
218108,
},
["Golpe del Vigía"] = {
218109,
254325,
},
["Llamarada de antorcha"] = {
218110,
},
["Carne picada"] = {
218111,
218167,
},
["Detectar invisibilidad de sobrestante"] = {
218116,
},
["Invisibilidad en misión"] = {
218119,
245408,
},
["Aura de muerte de escolta de caravana"] = {
218120,
},
["Crear runa Arcana"] = {
218128,
},
["Conseguir cofre 02"] = {
218129,
},
["Disfraz de alma en pena"] = {
218131,
218132,
},
["Venganza de Uldgar"] = {
218133,
218134,
218135,
},
["Vigorización Arcana"] = {
218136,
},
["Conseguir cofre 03"] = {
218139,
},
["Derrumbe solar"] = {
218148,
218152,
218155,
223734,
225134,
225746,
229737,
},
["Peregrinaje"] = {
218156,
},
["Pose sobrenatural"] = {
218158,
},
["Invocar escoltas de caravana de vino"] = {
218159,
},
["Muerdepiedras"] = {
218165,
226885,
295546,
309688,
309711,
},
["Saco de harina"] = {
218171,
},
["Patada del buey"] = {
218174,
},
["Sentencia superior"] = {
218178,
414019,
231644,
231663,
},
["Más entrenamiento"] = {
218182,
218185,
218186,
},
["Destruir portal"] = {
218184,
220176,
227788,
245882,
247315,
},
["Trampa para osos vieja"] = {
218188,
},
["El Derrumbamiento: teletransporte de vuelta a la entrada"] = {
218193,
},
["Desbloqueo de rabioso Marchito"] = {
218195,
},
["Yelmo rabioso de Ondry'el"] = {
218196,
},
["Araña demoníaca"] = {
218202,
},
["Tromba de Escarcha"] = {
218206,
218207,
264969,
264972,
264973,
264986,
264987,
264988,
264989,
264990,
264991,
264992,
264998,
264999,
387652,
387655,
449871,
449873,
1257605,
1257608,
1257614,
1257644,
1259277,
1260307,
1273023,
1273024,
1280104,
1280115,
1280117,
1280118,
1310270,
1310307,
},
["Invocar a Finna Bjornsdottir"] = {
218210,
},
["Finna Torbjornsdottir está cerca"] = {
218211,
},
["Invocar guardia izquierdo"] = {
218212,
},
["Invocar guardia derecho"] = {
218213,
},
["Invocar a Ragnvald Hijo de Draco"] = {
218214,
},
["Invocar guardias"] = {
218215,
},
["Ragnvald Hijo de Draco está cerca"] = {
218216,
},
["Desatar energía"] = {
218217,
252283,
439488,
439491,
439492,
439493,
439494,
},
["Aura: acciones de guardián de Finna"] = {
218221,
},
["Aura: acciones de guardián de Ragnvald"] = {
218223,
},
["Drenar energía"] = {
218224,
293024,
},
["Invocar a Picotormenta"] = {
218227,
223171,
},
["Efecto de cuerda con gancho"] = {
218242,
219382,
219388,
286604,
286620,
414440,
},
["La invasión de Niskara: paso 05 - Todos atrás"] = {
218244,
},
["Torrente ártico"] = {
218245,
218246,
258747,
258748,
},
["Flrgl drgl drgl grgl"] = {
218250,
218251,
},
["Fragmento de piedra Ley reconfortante"] = {
218252,
},
["Sortija de susurros apaciguadores"] = {
218254,
},
["Máscara de furia del arcanista"] = {
218257,
},
["Embate de meteoro"] = {
218258,
},
["Desbloqueo de furibundo de maná"] = {
218259,
},
["Lentes de mirahechizos Dellian"] = {
218260,
},
["La invasión de Niskara: Prisión de alma de carcelero Alma Vil - Canalizar"] = {
218264,
},
["La invasión de Niskara: Prisión de alma de carcelero Alma Vil - Misil"] = {
218266,
},
["Disco del llamaestrellas"] = {
218269,
},
["Desbloqueo de mirahechizos"] = {
218270,
},
["Desbloquear llamaestrellas"] = {
218271,
},
["Succión de vida"] = {
218274,
229706,
},
["Invocar llamaestrellas Marchito"] = {
218276,
},
["Chuchería para mascotas ominosa"] = {
218279,
},
["Escudo sangriento"] = {
218281,
},
["Proteger a ciudadano aterrorizado"] = {
218296,
},
["Ruta de vuelo"] = {
218299,
218950,
351457,
},
["Grillete parasitario"] = {
218304,
218357,
218424,
219259,
219278,
219340,
223414,
},
["Elemental inferior"] = {
218306,
218307,
218308,
},
["Hojas deslumbrantes"] = {
218309,
},
["Aspecto del oso"] = {
218310,
},
["Elemental superior"] = {
218313,
218314,
218315,
},
["Conversación completada"] = {
218316,
218318,
228511,
},
["Canalización de runa vil"] = {
218319,
},
["Arrastrado a Helheim"] = {
218321,
},
["La invasión de Niskara: paso 07 - Teletransporte al Martillo Vil"] = {
218323,
},
["Estallar en llamas"] = {
218325,
},
["Referencia a grell"] = {
218328,
},
["Égida temeraria"] = {
218329,
},
["Clamatierras"] = {
218331,
218332,
218334,
},
["Ascendiente"] = {
218339,
218340,
218341,
},
["Fijación parasitaria"] = {
218342,
},
["Mensajería por murciélago vil"] = {
218347,
},
["Vinculado a la vileza"] = {
218350,
218352,
218353,
218354,
248656,
248657,
248658,
248659,
252621,
252622,
252623,
252624,
},
["Velo de la noche"] = {
218351,
},
["Canal de trenza verde 2"] = {
218355,
},
["Asalto de furia vil"] = {
218356,
},
["Machaque de la Legión"] = {
218359,
},
["Fragmento de Argus"] = {
218361,
218362,
218363,
218509,
248651,
248653,
248654,
248655,
},
["Maldición del árbol retorcido"] = {
218367,
},
["Visión de rafting, barril de pesca, sombrío"] = {
218370,
},
["Balsa de pesca de Alynrus"] = {
218371,
},
["Enganchar boya"] = {
218377,
},
["Val'sharah - Escena de Caída de la Despierta - Evento final"] = {
218378,
},
["Ofrenda de Luraura"] = {
218379,
},
["Sede de la clase de los chamanes a Silithus"] = {
218380,
},
["Silithus a la sede de la clase de chamanes"] = {
218381,
},
["Canto de Rauren cosmético"] = {
218383,
},
["Frenesí mordedor"] = {
218385,
218401,
},
["Llamada de la Luz"] = {
218391,
218392,
},
["Puerta del cuartel"] = {
218393,
},
["Viajar a Infralar con Mylra"] = {
218394,
},
["Portal: Bastión Violeta"] = {
218398,
},
["Disparo mutilador"] = {
218399,
218417,
},
["Obligar al jugador a cancelar Fundido a negro"] = {
218400,
},
["Arco de llamarada vil"] = {
218404,
},
["Pánico en las calles"] = {
218405,
},
["Recipiente vacío"] = {
218411,
},
["Canalizar esencia"] = {
218414,
},
["Cachivache prismático"] = {
218418,
},
["Cadáver dañado vil"] = {
218423,
229744,
229745,
},
["Succionar magia"] = {
218427,
218429,
218432,
},
["Descarga violenta"] = {
218435,
},
["Caos controlado"] = {
218438,
218447,
218463,
218466,
218470,
219950,
1276816,
},
["Asalto de Picotormenta"] = {
218439,
227431,
227468,
},
["Postcorrupción de Ysera"] = {
218440,
},
["Vórtice protector"] = {
218441,
},
["Alto de palanquín"] = {
218445,
},
["Carga de salto de palanquín"] = {
218446,
},
["Contenido"] = {
218452,
378278,
399763,
406069,
1297785,
},
["Portal: Monte Alto"] = {
218490,
},
["Listo para interactuar"] = {
218491,
361205,
},
["Desaparición de cuartel"] = {
218493,
},
["Teletransporte a mazmorra de BDG de Jeremy"] = {
218495,
},
["Destruir cuartel"] = {
218496,
227775,
},
["Zarapito atrapado"] = {
218497,
},
["Aliento azur"] = {
218498,
218500,
411657,
},
["Capaz de saltar: teletransporte al centro de mando en Bastión Alma Vil"] = {
218499,
},
["Golpes recursivos"] = {
218502,
218503,
218508,
225135,
225736,
225739,
},
["Reiniciar juego"] = {
218511,
},
["Espíritu del águila"] = {
218513,
},
["Salto depredador"] = {
218514,
218515,
},
["Imagen de la Legión"] = {
218517,
},
["Eliminar balista improvisada"] = {
218518,
},
["Esfera de plasma"] = {
218520,
223243,
},
["Golpe de yunque"] = {
218524,
401306,
408533,
408578,
410264,
},
["Geomántico"] = {
218525,
218526,
218527,
},
["REUTILIZAR"] = {
218536,
220042,
231520,
232312,
233282,
236418,
276983,
284473,
288127,
367495,
367529,
1285773,
},
["¡Tengo una pinza!"] = {
218538,
},
["¡Tengo un caparazón!"] = {
218540,
},
["¡Tengo aceite!"] = {
218541,
},
["¡Tengo arena!"] = {
218542,
},
["Apariencia de Jergosh"] = {
218545,
},
["Caballero de la Muerte - Mograine"] = {
218547,
218550,
},
["Salpicadura de sanación"] = {
218549,
},
["Aguas aplastantes"] = {
218555,
218556,
268028,
268029,
287521,
287522,
287524,
440296,
440297,
},
["Giro rúnico"] = {
218562,
},
["Piel de alma"] = {
218565,
218567,
},
["Piel vil"] = {
218566,
},
["Fatalidad, duplicada"] = {
218571,
218572,
},
["Batalla final de Kanthor"] = {
218578,
},
["Aturdimiento burbujeante"] = {
218579,
218582,
},
["Murciélago - Activador general 5 para pasajeros"] = {
218591,
},
["Descarga de terroadicto"] = {
218592,
218594,
},
["Eliminar maldición del árbol retorcido"] = {
218593,
},
["Cadena pesada"] = {
218597,
},
["Visión de murciélago"] = {
218598,
},
["Horca de los acusados injustamente"] = {
218599,
},
["Murciélago - Activador general 10 para jefe"] = {
218600,
},
["Haz colector de maná"] = {
218601,
},
["Furia de Manto de Oso"] = {
218602,
218803,
311736,
},
["Niebla de la Falla de Aln"] = {
218606,
},
["Garras del tigre"] = {
218607,
},
["Teletransporte de nadador"] = {
218611,
225595,
290399,
290401,
},
["Alimentar al demonio"] = {
218612,
},
["Machaque vil"] = {
218620,
241189,
},
["Torbellino vil"] = {
218622,
241096,
241098,
},
["Invocar cometa de Tak-Tak"] = {
218623,
},
["Fase 2: escena"] = {
218626,
224947,
},
["Rakeesh está al mando de esbirros"] = {
218634,
},
["Fase 2: visión lejana"] = {
218636,
224983,
},
["Llamas destructivas"] = {
218639,
218651,
248767,
248768,
},
["Tiradores"] = {
218646,
218647,
218648,
},
["Llama destructiva"] = {
218652,
248764,
},
["Crear envío - Tropa - Cazador - Tiradores"] = {
218653,
},
["Construir tropa - Cazador - Tiradores"] = {
218655,
},
["Carne quemada"] = {
218657,
218659,
264002,
336639,
336640,
},
["Chillido de Aria"] = {
218660,
},
["Crear envío - Tropa - Cazador - Forestales"] = {
218661,
},
["Construir tropa - Cazador - Forestales"] = {
218662,
},
["Rastreadores"] = {
218663,
218664,
218665,
},
["Forestales"] = {
218666,
218667,
218668,
},
["Carbonizado"] = {
218669,
227177,
413904,
421038,
425002,
467454,
},
["Campeona: Garona Semiorco"] = {
218670,
},
["Olas de lava"] = {
218672,
218674,
218680,
218688,
248758,
248759,
248760,
248761,
},
["Campeona: Allari la Devoraalmas"] = {
218681,
},
["Campeón: Jace Tejeoscuro"] = {
218682,
},
["Erupción de púas viles"] = {
218683,
},
["Elemental de agua"] = {
218689,
218690,
218691,
375049,
},
["Gólem Arcano"] = {
218692,
218693,
218694,
},
["Crear envío - Tropa - Mago - Gólem Arcano"] = {
218695,
},
["Construir tropa - Mago - Gólem Arcano"] = {
218696,
},
["Aprendiz"] = {
218699,
218700,
218701,
331070,
331071,
331073,
331074,
331075,
331076,
331077,
331078,
331079,
331080,
331081,
331082,
331086,
331087,
331088,
331089,
331090,
331091,
331092,
331093,
331094,
331095,
331096,
331097,
},
["Conjurador"] = {
218702,
218703,
218704,
},
["Crear envío - Tropa - Mago - Conjurador"] = {
218705,
},
["Construir tropa - Mago - Conjurador"] = {
218706,
},
["Invocar montura de Aeosera"] = {
218707,
},
["Mesa de refrigerio"] = {
218708,
},
["Crear envío - Tropa - Druida - Antárbol"] = {
218709,
},
["Construir tropa - Druida - Antárbol"] = {
218710,
},
["Vida natural"] = {
218711,
},
["Cancelar aura de Aeosera"] = {
218712,
},
["Antárbol"] = {
218716,
218717,
218718,
},
["Dríade"] = {
218719,
218720,
218721,
1236556,
},
["Vigilante de la arboleda"] = {
218722,
218723,
218724,
},
["Crear envío - Tropa - Paladín - Falanges de la Mano de Plata"] = {
218725,
},
["Construir tropa - Paladín - Falanges de la Mano de Plata"] = {
218726,
},
["Crear envío - Tropa - Paladín - Templarios de la Mano de Plata"] = {
218727,
},
["Construir tropa - Paladín - Templarios de la Mano de Plata"] = {
218728,
},
["Escudero de la Mano de Plata"] = {
218729,
218730,
218731,
},
["Falanges de la Mano de Plata"] = {
218732,
218733,
218734,
},
["Campeón de la Mano de Plata"] = {
218738,
218739,
218740,
},
["Construir tropa - Guerrero - Valarjar Tronaforjado"] = {
218743,
},
["Charco de corrupción"] = {
218759,
},
["Incineración masiva"] = {
218763,
},
["Salida de la Cámara del Nexo"] = {
218764,
},
["Indumentaria: armadura de placas de forja vil"] = {
218766,
},
["Indumentaria: armadura de malla de anillas viles"] = {
218767,
},
["Indumentaria: armadura de cuero de sayo vil"] = {
218768,
},
["Indumentaria: armadura de tela imbuida de vileza"] = {
218769,
},
["Forjado vil"] = {
218770,
218771,
218772,
218775,
218776,
218777,
221900,
221901,
221902,
},
["Pergaminos de Meitre"] = {
218773,
},
["Invocar esferas de plasma"] = {
218774,
},
["A punto para su recolección"] = {
218779,
},
["Deflagración de plasma"] = {
218780,
},
["Aspirantes Valarjar"] = {
218781,
218782,
218783,
},
["Valarjar Tronaforjado"] = {
218784,
218785,
218786,
},
["Doncella escudera"] = {
218787,
218788,
218789,
},
["Doncella escudera Valkyra"] = {
218790,
218791,
218792,
},
["Sudar sangre"] = {
218799,
},
["Visión ígnea"] = {
218802,
223748,
},
["Redención de Elune"] = {
218805,
},
["Llamada de la noche"] = {
218807,
218809,
218820,
218821,
220249,
220250,
220251,
},
["Invocar murciélago terroadicto"] = {
218810,
218811,
},
["Salto tormentoso"] = {
218814,
},
["Montura de gran venado de Cima de la Tormenta"] = {
218815,
},
["Nodo de línea Ley"] = {
218817,
},
["Obtener energía Ley"] = {
218819,
218830,
},
["Mirada de la Val'kyr"] = {
218822,
218834,
218835,
218836,
218850,
218877,
},
["Prueba de combate"] = {
218826,
268640,
},
["Energía Ley ya conseguida"] = {
218827,
},
["Activar todos los nodos de líneas Ley"] = {
218828,
},
["Eclipse Arcano"] = {
218838,
},
["Desactivar todos los nodos de líneas Ley"] = {
218839,
},
["Activar ilusiones"] = {
218843,
218848,
},
["Vigilia Picaestrella"] = {
218844,
218845,
},
["Abrir puerta"] = {
218846,
218863,
218864,
218865,
218867,
218868,
222329,
230980,
254073,
286415,
324721,
331794,
331798,
340866,
440990,
440994,
},
["Energía al máximo"] = {
218847,
},
["Daño de salto tormentoso"] = {
218851,
},
["Carga de tempestad"] = {
218855,
218856,
218857,
218859,
},
["Clarividencia"] = {
218858,
218869,
317394,
428940,
1250914,
},
["Timirgos encontrado"] = {
218860,
},
["Cebo Arcano"] = {
218861,
},
["Explosión ilusoria"] = {
218862,
},
["Suelo apestado"] = {
218866,
218878,
},
["Lamento perdido"] = {
218871,
},
["Finalizar clarividencia"] = {
218873,
},
["Chen Cerveza de Trueno"] = {
218874,
218876,
},
["Maldición susurrante"] = {
218875,
},
["Predicción"] = {
218879,
218942,
321374,
1223477,
1230351,
1231326,
},
["Activador - Invocación del Rey Mono"] = {
218882,
},
["Activador - Invocación de Pétalo Estival"] = {
218883,
},
["Llamas traviesas"] = {
218888,
},
["Montura de oso de guerra de Cima de la Tormenta"] = {
218891,
},
["Leer mensaje cifrado"] = {
218893,
},
["Montura terrestre de aventura JcJ"] = {
218901,
},
["Campaña enfocada"] = {
218904,
},
["Crear envío - Tropa - Cazador de demonios - Mirmidón naga"] = {
218905,
},
["Construir tropa - Cazador de demonios - Mirmidón naga"] = {
218906,
},
["Efundir"] = {
218907,
218912,
218913,
},
["Crear envío - Tropa - Cazador de demonios - Furia Illidari"] = {
218908,
},
["Construir tropa - Cazador de demonio - Furia Illidari"] = {
218909,
},
["Barril giratorio"] = {
218911,
218920,
431883,
},
["Guerrero Lengua de Ceniza"] = {
218914,
218915,
218916,
},
["Mirmidón naga"] = {
218917,
218918,
218919,
298291,
},
["Adepto Illidari"] = {
218921,
218922,
218923,
},
["Furia Illidari"] = {
218924,
218925,
218926,
},
["Finalizar conversación"] = {
218929,
},
["Nova de caos potenciada"] = {
218930,
219824,
219846,
},
["Hojas Gemelas del Impostor"] = {
218932,
218933,
218936,
},
["Haz final de estación Ley"] = {
218935,
},
["Frenado ilusorio"] = {
218944,
218948,
223311,
},
["Inicializar a Timirgos"] = {
218945,
},
["Despejar a Timirgos"] = {
218946,
},
["Gesta de calentamiento de Infralar"] = {
218949,
},
["Haz de estación Ley alto"] = {
218957,
},
["Garfatormenta"] = {
218964,
},
["Melodía de Mylune"] = {
218965,
219192,
},
["Levantar necrófagos"] = {
218968,
},
["Melodía de Mylune - Invocación de alimaña"] = {
218976,
},
["Glifo de Caparazón carmesí"] = {
218979,
225525,
},
["Caparazón carmesí"] = {
218983,
},
["Cuadro frágil"] = {
218986,
},
["Sonidos de ataques automáticos de Corazón de Roble"] = {
218987,
218993,
},
["Glifo de Caparazón helado"] = {
218989,
225524,
},
["Caparazón helado"] = {
218991,
},
["Montura voladora de aventura JcJ"] = {
218994,
},
["Conversación - Introducción al bloque D"] = {
218995,
},
["¡Golpe de vela!"] = {
219002,
},
["Aura: Levantar necrófagos"] = {
219005,
},
["Fisura de llamas"] = {
219013,
219048,
219056,
219059,
248770,
248771,
248772,
},
["Transformación de palo de oveja"] = {
219021,
},
["Armadura resuelta"] = {
219024,
},
["Armadura vulnerable"] = {
219025,
},
["Ímpetu de sangre"] = {
219033,
219034,
219035,
219037,
465237,
465240,
1236822,
},
["Portal de succión del Vacío"] = {
219036,
},
["Campo enervante"] = {
219038,
219042,
219043,
219044,
},
["Abrazo de la madre"] = {
219045,
219068,
227351,
},
["Seguir a los Mareskorn: abandonar"] = {
219050,
228622,
},
["Visual de gancho de muro"] = {
219063,
},
["Marca del centinela"] = {
219064,
},
["Montar en vehículo de artillería"] = {
219066,
},
["Invocar acechador de haz ocular"] = {
219067,
219074,
},
["¡FUEGO!"] = {
219072,
219080,
},
["Luz deslumbrante"] = {
219075,
219077,
219100,
},
["Salva giratoria"] = {
219081,
},
["Puerto a cueva"] = {
219086,
},
["Puerto a tierra"] = {
219089,
},
["Glifo de Sendero del bosque"] = {
219093,
225533,
},
["Sendero del bosque"] = {
219094,
},
["Aumentar potencia"] = {
219096,
},
["Reducir poder"] = {
219097,
},
["Ojo de oscuridad"] = {
219112,
219118,
249067,
249068,
},
["Escudo de cuchilla"] = {
219115,
219122,
},
["Rugido enfurecido"] = {
219121,
394423,
},
["Vómito de pescado"] = {
219126,
},
["Objetivo de artillería"] = {
219127,
},
["Barrido sobrecogedor"] = {
219128,
222469,
},
["Despejar objetivo de artillería"] = {
219130,
},
["Poza de gracia"] = {
219135,
219136,
},
["Devorar grulla"] = {
219137,
},
["Activar cristal vil"] = {
219144,
},
["Lanzamiento de trastos"] = {
219146,
1245381,
},
["Gracia de Malorne"] = {
219147,
},
["Atraer a Mal'Dreth"] = {
219148,
},
["Máscara lúgubre"] = {
219150,
221071,
},
["Succionar energía vil"] = {
219151,
},
["Poderío vil"] = {
219153,
387338,
},
["Necrófagos"] = {
219154,
219155,
219156,
},
["12.º aniversario de WoW"] = {
219159,
},
["Crear envío - Tropa - Caballero de la Muerte - Geists"] = {
219168,
},
["Construir tropa - Caballero de la Muerte - Geists"] = {
219169,
},
["Crear envío - Tropa - Caballero de la Muerte - Devastador de Ébano"] = {
219170,
},
["Construir tropa - Caballero de la Muerte - Devastador de Ébano"] = {
219172,
},
["Segregar Sombras"] = {
219176,
219178,
219180,
249069,
249070,
249071,
},
["Glifo de Establo temible"] = {
219183,
225538,
},
["Establo temible"] = {
219184,
},
["Caballeros de Ébano"] = {
219185,
219186,
219187,
},
["Campeones de Ébano"] = {
219188,
219189,
219191,
},
["Embate de garra"] = {
219190,
278371,
},
["Temible"] = {
219197,
},
["Explosión reluciente"] = {
219200,
219204,
219205,
219206,
219207,
277464,
},
["Invocar dragones feéricos"] = {
219201,
},
["Romper gancho"] = {
219203,
},
["Preparar rifles"] = {
219208,
},
["Carga esmeralda"] = {
219209,
219210,
219261,
219372,
219373,
219408,
},
["Invocar al guardián Remulos"] = {
219211,
},
["Glifo de Maleficio de alimaña"] = {
219213,
225550,
},
["Maleficio de alimaña"] = {
219214,
},
["Veloz como la brisa"] = {
219222,
219223,
},
["Velen lidera a los elegidos de la Luz"] = {
219224,
},
["Moneda de oro"] = {
219232,
1214649,
},
["Arco de moneda de oro"] = {
219236,
},
["Rebote sangriento"] = {
219237,
219239,
219240,
219242,
},
["Hoja ennegrecida"] = {
219238,
},
["Doble de las Sombras"] = {
219243,
219244,
219245,
219251,
},
["Pieza"] = {
219246,
219250,
219262,
251308,
251313,
272971,
},
["Distracción cara"] = {
219256,
},
["Sobrecarga de Hielofuria"] = {
219271,
},
["Aura de yelmo"] = {
219273,
},
["Fijar caos"] = {
219274,
},
["Hombro izquierdo"] = {
219276,
},
["Hombro derecho"] = {
219277,
},
["¡Blindado!"] = {
219279,
434522,
},
["Promesa de calamidad"] = {
219292,
},
["Objetivo alcanzado"] = {
219295,
220529,
220531,
225461,
230336,
251307,
},
["Cuidador blindado"] = {
219298,
},
["Explosión repelente"] = {
219299,
446230,
446232,
446254,
},
["Ladrones"] = {
219300,
219301,
219302,
},
["Bandidos Defias"] = {
219303,
219304,
219305,
},
["Mirar arriba"] = {
219306,
219315,
},
["Carga de voluntad férrea"] = {
219307,
},
["Actualización de objetivo de Velen"] = {
219309,
},
["Taran Zhu invocado recientemente"] = {
219311,
},
["Misil de aura de yelmo"] = {
219312,
},
["Crear envío - Tropa - Pícaro - Ladrones Defias"] = {
219313,
},
["Construir tropa - Pícaro - Ladrones Defias"] = {
219314,
},
["Misil de aura de hombro izquierdo"] = {
219317,
},
["Misil de aura de hombro derecho"] = {
219318,
},
["Duelistas"] = {
219319,
219320,
219321,
},
["Piratas"] = {
219322,
219324,
219326,
},
["Crear envío - Tropa - Pícaro - Duelistas"] = {
219330,
},
["Construir tropa - Pícaro - Duelistas"] = {
219332,
},
["Por debajo de la mesa"] = {
219337,
},
["Teletransporte a: Bastión de Baradin"] = {
219338,
},
["Descarga de Escarcha vil"] = {
219341,
},
["Campo de infierno de balas"] = {
219342,
},
["Rechinador de huesos"] = {
219346,
219347,
},
["Pulverizador corrosivo"] = {
219349,
},
["Telarañas cáusticas"] = {
219364,
219366,
},
["Instinto maternal"] = {
219370,
},
["Bola de arañas"] = {
219374,
219375,
},
["Llamada a las águilas"] = {
219376,
219377,
219380,
},
["Visual de Ojo de Dalaran"] = {
219391,
},
["Picado de águila"] = {
219397,
390241,
390253,
390278,
},
["Valor del Comandante"] = {
219410,
219565,
219567,
219568,
219634,
219650,
},
["Destripador de dimensión"] = {
219415,
457025,
},
["Error"] = {
219420,
259471,
271695,
372105,
384454,
384456,
388981,
398070,
399229,
410706,
432915,
432916,
432917,
434310,
442295,
448914,
453005,
458961,
458975,
1291688,
1321882,
1321892,
},
["Marca del Castigador"] = {
219427,
219428,
219429,
219430,
219433,
},
["Aura de escama de Hati"] = {
219435,
},
["Grimorio de shivarra"] = {
219437,
225556,
},
["Grimorio de Señor del Vacío"] = {
219446,
225558,
},
["Grimorio de abisal"] = {
219460,
225553,
},
["Orbe explosivo"] = {
219462,
219464,
240445,
249439,
},
["Canalización de doncella del fragmento"] = {
219465,
},
["Grimorio de guardia de cólera"] = {
219468,
225559,
},
["Invocar orbes explosivos"] = {
219469,
249440,
},
["Barrendero"] = {
219475,
219477,
219482,
219483,
219488,
219496,
219498,
},
["Infernal de vínculo vil"] = {
219479,
},
["Traje del Festival de Invierno desechable"] = {
219485,
222368,
},
["Activador de zona de explosión de ilusiones"] = {
219489,
},
["Autoexplosión de ilusión"] = {
219491,
},
["Ventisca de Escarcha vil"] = {
219505,
219506,
},
["Nova Corazón Oscuro"] = {
219507,
},
["Reunir a los Tejesueños: abandonar"] = {
219508,
},
["Relámpago crepitante del buey"] = {
219509,
219511,
},
["Glifo de Relámpago crepitante del buey"] = {
219510,
232274,
},
["Relámpago crepitante de la grulla"] = {
219512,
219514,
},
["Rakeesh reacciona a los portales"] = {
219517,
219667,
},
["No es fácil ser un diablillo"] = {
219519,
},
["Invocar señor de cólera de vínculo vil"] = {
219522,
219541,
219576,
},
["Peste putrefacta"] = {
219524,
412990,
},
["Saludo de Arluin en fase"] = {
219526,
},
["Insignia Valarjar"] = {
219527,
228617,
240032,
241226,
1249738,
},
["Insignia de tejesueños"] = {
219528,
228614,
240033,
241223,
1249744,
},
["Insignia de la Corte de Farondis"] = {
219529,
228613,
240034,
241222,
1249745,
},
["Insignia de la tribu Monte Alto"] = {
219530,
228615,
240035,
241224,
1249742,
},
["Insignia de Celadora"] = {
219531,
228618,
240036,
241221,
1249736,
},
["Insignia de los Caídos de la Noche"] = {
219532,
228616,
240037,
241225,
1249739,
},
["Pilar de Luz"] = {
219538,
1258597,
1273074,
},
["Lanzar mancha de pesadilla"] = {
219539,
219545,
219566,
},
["Diálogo de finalización de Arluin"] = {
219543,
},
["Diálogo de inicio de Arluin"] = {
219547,
},
["Niskara - Odyn - Busto parlante 01"] = {
219550,
},
["Follaje atormentador"] = {
219554,
219579,
},
["Glifo de Gracia de Yu'lon"] = {
219557,
225547,
},
["Gracia de Yu'lon"] = {
219558,
414131,
414143,
},
["Búsqueda de Timirgos"] = {
219564,
},
["Lanzar trastos"] = {
219569,
223179,
241914,
294035,
294298,
337354,
440551,
1291933,
1291934,
1291935,
1306014,
1306127,
1306137,
1306145,
},
["Aura de muñeco de Imagen de Mimiron"] = {
219570,
},
["Explosión letal de Escarcha vil"] = {
219571,
},
["Lanzar diablillo llama vil"] = {
219575,
241917,
241918,
},
["Baba de las Sombras"] = {
219577,
},
["¡Ese es mío!"] = {
219578,
219590,
219637,
219640,
219652,
},
["Polen atormentador"] = {
219580,
},
["Sin descanso eterno: misil de alma 02"] = {
219581,
},
["Sin descanso eterno: misil de alma 01"] = {
219582,
},
["Implosión de llama vil"] = {
219586,
241919,
},
["Efecto de trogg reventado"] = {
219587,
},
["Derrumbamiento de cimientos"] = {
219591,
219600,
},
["Glifo de Abrasar"] = {
219592,
225546,
},
["Lanzar diablillo tramposo"] = {
219593,
241921,
},
["Desbloquear misiones de Mimiron"] = {
219599,
},
["Arar nieve"] = {
219601,
219602,
219610,
219612,
219625,
},
["Reputación de jefe de la mazmorra de Valarjar"] = {
219605,
},
["Reventar troggs"] = {
219606,
},
["Reputación de jefe de mazmorra de la tribu Monte Alto"] = {
219607,
},
["Reputación de jefe de la mazmorra de celadores"] = {
219609,
},
["Infusión Ley"] = {
219611,
219836,
225976,
226002,
},
["Aura de proximidad a Rax"] = {
219613,
},
["¡Cruce de cables!"] = {
219614,
219618,
219623,
219628,
219629,
243926,
},
["Crear envío - Tropa - Brujo - Diablillo - Tutorial de diablillo"] = {
219621,
},
["Poción experimental"] = {
219622,
219723,
219725,
219726,
219730,
219731,
219841,
219842,
219845,
219862,
219863,
219864,
219988,
},
["Globo de nieve"] = {
219624,
246235,
246236,
253969,
253973,
1216698,
},
["Lanza de corrupción emergente"] = {
219627,
},
["Glifo de Proporciones polimórficas"] = {
219630,
225545,
},
["Encender la mecha"] = {
219631,
223215,
268412,
428464,
441545,
},
["Proporciones polimórficas"] = {
219632,
219641,
},
["Cohetes C-A-0S"] = {
219635,
219639,
219833,
219838,
},
["Corrupción emergente"] = {
219636,
},
["¡Condenación!"] = {
219642,
},
["¡¡¡¡¡CONDENACIÓÓÓÓÓÓÓÓÓN!!!!!"] = {
219649,
},
["Entregar partes"] = {
219662,
},
["Armas heroicas"] = {
219663,
222351,
},
["Entregar intercambiador de esencia"] = {
219664,
},
["Corrupción controlada"] = {
219665,
219675,
},
["Colocar la carga"] = {
219666,
},
["Desvanecimiento fantasmal"] = {
219670,
},
["Addie Silbarisma"] = {
219671,
},
["Estado de cristal"] = {
219672,
247715,
},
["Glifo de Destello cegador"] = {
219678,
225549,
},
["Cancelar aura de ojo"] = {
219684,
},
["Invocar cristal de la Pesadilla"] = {
219695,
},
["Asalto de Emmarel"] = {
219698,
219699,
},
["Invocar a Emmarel Velasombra"] = {
219700,
},
["Invocar hermanas"] = {
219702,
219703,
219704,
},
["Portal demoníaco a Dalaran"] = {
219705,
221318,
},
["Conversación - Fin de gesta"] = {
219706,
219927,
},
["Probar esclavizar"] = {
219707,
},
["Cráneo de demonio"] = {
219708,
},
["Entregar artefacto vetusto"] = {
219710,
},
["Almas vilificadas"] = {
219714,
},
["Tierra oscurecida"] = {
219717,
219718,
},
["Agarre del horror"] = {
219719,
219720,
},
["Arrimar la oreja"] = {
219722,
},
["Campaña: Tutorial - Tropas construidas"] = {
219728,
},
["Construir tropa - Diablillo - Tutorial"] = {
219732,
},
["Carga de la Naturaleza"] = {
219733,
219734,
219735,
219736,
219737,
219738,
},
["Crear envío - Tropa - Chamán - B - Tutorial de elementales inferiores"] = {
219743,
},
["Glifo de Almas tocadas por el maná"] = {
219744,
225529,
},
["Construir tropa - Chamán - Tutorial de elementales inferiores"] = {
219745,
},
["Almas tocadas por el maná"] = {
219746,
},
["Seguidora: Calia Menethil"] = {
219756,
},
["Seguidora: Suma sacerdotisa Ishanah"] = {
219757,
},
["Seguidor: Zabra Hexx"] = {
219758,
},
["Seguidora: Yalia Murmullo Sabio"] = {
219759,
},
["Seguidor: Engendro de luz"] = {
219761,
},
["Seguidora: Mariella Ward"] = {
219762,
},
["Seguidora: Natalie Seline"] = {
219763,
},
["Seguidor: Alonsus Faol"] = {
219764,
},
["Crear envío - Tropa - Monje - Niuzao - Tutorial de iniciado del buey"] = {
219765,
},
["Construir tropa - Estudiante de Niuzao - Tutorial de iniciado del buey"] = {
219766,
},
["Conversación con caminavalles 2"] = {
219768,
},
["Conversación con caminavalles 3"] = {
219769,
},
["Conversación con caminavalles 4"] = {
219770,
},
["Conversación con caminavalles 1"] = {
219771,
},
["Cordura sostenida"] = {
219772,
},
["Hechizo de cobertura de rama cristalizada"] = {
219773,
},
["Crear envío - Tropa - Guerrero - Tutorial de aspirante Valajar"] = {
219776,
},
["Construir tropa - Guerrero - Tutorial de aspirante Valajar"] = {
219777,
},
["Invocar a caminavalles"] = {
219778,
},
["Marcha de los Malditos"] = {
219779,
280011,
280143,
280149,
363116,
363133,
363233,
364020,
1316728,
1316797,
},
["Inmunidad a Marcha de los Malditos"] = {
219780,
},
["Crear envío - Tropa - Pícaro - Tutorial de bandidos"] = {
219781,
},
["Construir tropa - Pícaro - Tutorial de bandidos"] = {
219782,
},
["Crear envío - Tropa - Paladín - Tutorial de escuderos de la Mano de Plata"] = {
219783,
},
["Construir tropa - Paladín - Tutorial de escuderos de la Mano de Plata"] = {
219784,
},
["Angustia liberada"] = {
219785,
},
["Osario"] = {
219786,
219788,
},
["Crear envío - Tropa - Mago - Tutorial de elementales de agua"] = {
219787,
},
["Construir tropa - Mago - Tutorial de elementales de agua"] = {
219789,
},
["Crear envío - Tropa - Cazador - Tutorial de arqueros"] = {
219790,
},
["Construir tropa - Cazador - Tutorial de arqueros"] = {
219791,
},
["Crear envío - Tropa - Druida - Tutorial de antárbol"] = {
219792,
},
["Construir tropa - Druida - Tutorial de antárbol"] = {
219793,
},
["Vuelo bajo"] = {
219794,
219795,
219798,
},
["Crear envío - Tropa - Cazador de demonios - Tutorial de guerreros Lengua de Ceniza"] = {
219796,
},
["Construir tropa - Cazador de demonios - Tutorial de guerreros Lengua de Ceniza"] = {
219797,
},
["Erupción contaminada"] = {
219799,
219800,
219804,
219805,
365853,
},
["Crear envío - Tropa - Caballero de la Muerte - Tutorial de necrófagos"] = {
219801,
},
["Construir tropa - Caballero de la Muerte - Tutorial de necrófagos"] = {
219802,
},
["Lanzamiento de hielo"] = {
219803,
},
["Inicializar - Heroica"] = {
219806,
},
["Cronomatizar"] = {
219808,
},
["Lápida"] = {
219809,
1252420,
1263823,
1263831,
1263834,
1263837,
1263841,
1263865,
1306419,
1306423,
},
["Absorber piedras Ley"] = {
219813,
},
["Orbes temporales"] = {
219815,
},
["Bomba de mecha corta"] = {
219817,
219997,
219999,
220000,
220001,
},
["Activador de área de barco"] = {
219822,
},
["¡Estoy en un barco!"] = {
219828,
},
["Escena de cetro de brujo"] = {
219829,
},
["Cetro de Sargeras"] = {
219839,
},
["Luz de A'dal"] = {
219840,
},
["Poderío de la Mano de Plata"] = {
219853,
},
["Vínculo con fuego fatuo"] = {
219856,
},
["Ascenso de fantasma purificado"] = {
219857,
},
["Encontrar víctima"] = {
219867,
},
["Víctima encontrada"] = {
219868,
},
["Crédito de muerte: Gul'dan escuchado"] = {
219870,
},
["Cristal de enfoque vil"] = {
219871,
},
["Saltar a la víctima"] = {
219872,
},
["Aura de reverencia"] = {
219873,
},
["Volar al final"] = {
219877,
219917,
},
["Acólito"] = {
219878,
219879,
219880,
},
["Plantar semilla de sueño"] = {
219881,
224471,
},
["Crear envío - Tropa - Sacerdote - Dechados"] = {
219886,
},
["Construir tropa - Sacerdote - Dechados"] = {
219887,
},
["Crear envío - Tropa - Sacerdote - Tutorial de acólitos"] = {
219888,
},
["Construir tropa - Sacerdote - Tutorial de acólitos"] = {
219889,
},
["Zelote"] = {
219896,
219897,
219898,
},
["Zelote oscuro"] = {
219899,
219900,
219901,
},
["Crear envío - Tropa - Sacerdote - Zelotes oscuros"] = {
219903,
},
["Construir tropa - Sacerdote - Zelotes oscuros"] = {
219905,
},
["Aura de profanación"] = {
219909,
},
["Abandonar misión - Ubicación de brujo - Arruinar el ritual"] = {
219918,
219919,
},
["Sobrecargar el portal"] = {
219920,
219923,
},
["Lanzar verdura"] = {
219921,
},
["Vehículo lanzaverduras"] = {
219922,
},
["Impacto de verdura"] = {
219924,
},
["Salpicadura de estofado"] = {
219925,
},
["Sostener verdura"] = {
219928,
},
["Recarga"] = {
219929,
287766,
386921,
464587,
},
["Cancelar Sostener verdura"] = {
219931,
},
["Vehículo lanzacangrejos"] = {
219933,
},
["Meteorito de las Sombras"] = {
219934,
219939,
219940,
219944,
223066,
223119,
},
["Lanzar cangrejo"] = {
219935,
},
["Impacto de cangrejo"] = {
219936,
},
["Sostener cangrejo"] = {
219937,
},
["Cancelar Sostener cangrejo"] = {
219938,
},
["Conversación con caminavalles 5"] = {
219942,
},
["Vehículo lanzacereales"] = {
219945,
},
["Lanzar cereales suculentos"] = {
219946,
},
["Impacto de cereales"] = {
219947,
},
["Sostener cereales"] = {
219948,
},
["Cancelar Sostener cereales"] = {
219949,
},
["Mantener invocación de caminavalles"] = {
219953,
},
["Marca de Baldrazar"] = {
219957,
219958,
},
["Marca explosiva"] = {
219959,
},
["Mente rota"] = {
219963,
405631,
},
["Iniciar misión: Madre Ozram"] = {
219969,
},
["Investigación de conocimiento del artefacto"] = {
219976,
222454,
222455,
222456,
222457,
222458,
222459,
222460,
222461,
222462,
222463,
222464,
235765,
237255,
237256,
237257,
237258,
237259,
237262,
237263,
237264,
237265,
237266,
237267,
237268,
},
["Consumir guardapelo carbonizado"] = {
219977,
},
["Piroexplosión vil"] = {
219980,
},
["Forzar lanzamiento de Piroexplosión vil"] = {
219981,
},
["Lanzamiento de barril de peste"] = {
219983,
220849,
},
["Arañazo inmundo"] = {
219987,
},
["Invocar al cañonero Dargal"] = {
219989,
220009,
228199,
},
["Herida inmunda"] = {
219991,
},
["Invocar al comandante Jarod Cantosombrío"] = {
219993,
219994,
220055,
220056,
226685,
226686,
},
["Canibalismo cosmético"] = {
219996,
225476,
},
["Cronista"] = {
219998,
},
["Soltar trampas estáticas"] = {
220002,
220003,
},
["Armonización Arcana"] = {
220004,
},
["Armonización de Escarcha"] = {
220007,
411649,
},
["Peznado"] = {
220008,
},
["Burbuja mágica"] = {
220014,
},
["Barrera de magia anodina"] = {
220015,
},
["Burbuja de vuelo flotante"] = {
220019,
228185,
},
["Banquete de Los Bajos Fondos"] = {
220021,
220025,
},
["La magia del vuelo"] = {
220023,
},
["Finalizar misión"] = {
220026,
228899,
230407,
230896,
230900,
},
["Descarga de energía Ley"] = {
220027,
},
["Cancelar invocación de Jace"] = {
220028,
},
["Explosión deflagradora (larga)"] = {
220029,
},
["Explosión deflagradora (media)"] = {
220030,
},
["Explosión deflagradora (corta)"] = {
220031,
},
["Recuperar artefacto Arcano"] = {
220034,
},
["Artefacto Arcano"] = {
220035,
},
["Cabra comiendo"] = {
220036,
},
["Restablecer barrera"] = {
220039,
},
["Barrera a la deriva"] = {
220041,
},
["Carga conductiva"] = {
220043,
220048,
220049,
220053,
220059,
223920,
223921,
396983,
396993,
397051,
397052,
},
["Teletransporte a: Corte de las Estrellas"] = {
220052,
},
["Eliminar auras de barrera"] = {
220054,
},
["Invocar a Jarod y montar"] = {
220057,
},
["Imagen de Khadgar"] = {
220061,
},
["Ilusión mejorada"] = {
220063,
},
["Latido de artefacto de Ensenada Marchita"] = {
220068,
},
["Artefacto vetusto"] = {
220069,
},
["La estatua despierta"] = {
220072,
},
["Babosa del Vacío"] = {
220074,
1246983,
1246985,
},
["Rompehechizos"] = {
220081,
},
["Repique de truenos"] = {
220082,
},
["Maldición de Ursaaj"] = {
220084,
},
["Pulverizador estancado"] = {
220089,
},
["Potenciación de Escarcha"] = {
220092,
},
["Potenciación de Fuego"] = {
220093,
},
["Capa de Multidisparo"] = {
220096,
},
["Nieblas putrefactas"] = {
220097,
220100,
220102,
220105,
},
["Exposición Arcana"] = {
220114,
1292204,
1298978,
},
["Arnés de ratrotón"] = {
220123,
220124,
220218,
},
["Ayuda de la archimaga Modera"] = {
220126,
},
["Tempestad crepitante"] = {
220129,
220130,
220132,
220133,
},
["Detonador"] = {
220131,
},
["Colocación de bombas"] = {
220137,
220215,
220216,
220217,
474546,
1233414,
},
["Evento - Saludo de caballería"] = {
220142,
},
["Tajo espiral"] = {
220148,
220192,
},
["Una distracción ardiente: Temporizador explosivo"] = {
220149,
},
["Alas baldías"] = {
220158,
},
["Descarga masiva"] = {
220162,
},
["Salto aullante"] = {
220163,
220167,
},
["Embate violento"] = {
220168,
},
["Campeona: Valeera Sanguinar"] = {
220172,
},
["Cambio cruzado"] = {
220175,
},
["Cobertura de las Sombras"] = {
220180,
},
["Plátanos de oro"] = {
220181,
},
["Invocar acelerador"] = {
220182,
},
["Petición de ayuda de Nobundo"] = {
220183,
},
["¡Vamos, vamos, vamos!"] = {
220185,
322447,
},
["Aura de objetivo de Nythendra"] = {
220189,
},
["Llamas caminantes de Floki"] = {
220190,
},
["Tajo cruzado"] = {
220191,
220204,
220220,
},
["Invocar engendro de luz"] = {
220193,
},
["Plan maestro"] = {
220195,
},
["Llama caminante de Floki"] = {
220196,
},
["Embate ártico"] = {
220197,
220199,
220200,
392709,
},
["Interacción con Nobundo"] = {
220206,
},
["Rebobinar"] = {
220207,
220214,
296101,
363534,
363558,
384089,
395012,
395013,
421554,
436146,
436147,
436149,
442583,
},
["Arneses de ratrotón"] = {
220208,
220229,
},
["Beneficio de amenaza"] = {
220209,
1283720,
},
["Chasquido desgarrador"] = {
220222,
},
["Glifo de Alas viles"] = {
220225,
220228,
225527,
},
["Alas viles"] = {
220230,
231981,
},
["Alas andrajosas"] = {
220231,
},
["Invocar a Astrix"] = {
220235,
},
["Tortugas de guerra mutantes jóvenes"] = {
220236,
},
["Carnaza vil"] = {
220237,
},
["Glifo de Enemigos viles"] = {
220240,
225528,
},
["Enemigos viles"] = {
220241,
},
["Glifo de Enemigos de las Sombras"] = {
220244,
225530,
},
["Enemigos de las Sombras"] = {
220245,
},
["Liberador de crocoliscos"] = {
220253,
},
["Caída de arco iris"] = {
220255,
},
["Silbato estridador"] = {
220260,
},
["Contrato vinculante con diablillos"] = {
220265,
},
["Contrato de Hermana Viuda"] = {
220266,
},
["Una distracción ardiente: escena de cliente"] = {
220272,
227076,
},
["Varita de maná salvaje"] = {
220273,
},
["Discurso de Sylvanas"] = {
220274,
},
["Fin del discurso de Sylvanas"] = {
220275,
},
["Invocar acechador de restos de naufragio"] = {
220277,
},
["Protector de la Luz"] = {
220278,
},
["Glifo de Consunción"] = {
220279,
225548,
},
["JcJ todos contra todos"] = {
220282,
},
["Tajo de Luz"] = {
220283,
},
["Sprint de pícaro - Lanzar humo periódico"] = {
220284,
},
["Conductor de facción"] = {
220286,
},
["Invocar ignoto"] = {
220287,
},
["Control mental múrloc"] = {
220292,
},
["Rescatar a Yalia"] = {
220294,
},
["Restos de naufragio"] = {
220295,
220354,
},
["Evento - Discurso de Velapastrosa"] = {
220296,
},
["Munición Arcana"] = {
220297,
220298,
},
["Atraído por las Sombras"] = {
220306,
},
["Barrera de energía vil"] = {
220324,
},
["Masticar jaula"] = {
220326,
},
["Garfas en picado"] = {
220332,
220333,
220336,
},
["Aura de barrera de energía vil"] = {
220334,
220353,
},
["Golpe de pecio"] = {
220340,
220367,
1247653,
},
["Reiniciar objetivos de bonificación"] = {
220345,
220466,
375900,
},
["Escombros dentados"] = {
220352,
},
["Muerte de Skarn"] = {
220355,
},
["Marca de la grulla"] = {
220357,
228287,
},
["Golpes de ciclón"] = {
220358,
},
["El maestro de espías cautivo: invocar a Taoshi"] = {
220359,
},
["Taoshi"] = {
220360,
},
["Maldición de los Boca Infernal"] = {
220366,
},
["Doble garra"] = {
220372,
220376,
},
["Golpe de pecio cosmético"] = {
220373,
},
["Portal demoníaco al Alto de Krasus"] = {
220374,
},
["Reiniciar a cero los objetivos de bonificación"] = {
220375,
},
["Expansión de linaje"] = {
220377,
220386,
220416,
},
["Radio de Golpe de pecio cosmético"] = {
220382,
},
["Llamar baba de hueso ondulante"] = {
220385,
},
["Llega Kalec"] = {
220389,
220392,
220393,
220398,
222148,
222150,
222151,
222152,
225398,
225400,
},
["Llamada del capitán"] = {
220399,
220400,
220401,
220402,
220406,
},
["Corriente de corrupción"] = {
220403,
},
["Caja de rompecabezas"] = {
220407,
},
["El maestro de espías cautivo: reiniciar tiempo de reutilización de esfumarse"] = {
220408,
},
["Favor de Helya"] = {
220409,
220411,
220414,
277062,
277063,
277064,
356892,
356897,
},
["Juntar las piezas"] = {
220410,
},
["Montar en lanzador de boleadoras"] = {
220413,
},
["Garras cortantes"] = {
220418,
},
["Iniciador de misión"] = {
220423,
},
["Golpe de garras"] = {
220426,
},
["Inspirar tripulación"] = {
220428,
220431,
},
["Activar llave de invocación"] = {
220430,
},
["Invocar demonio poco común"] = {
220432,
},
["Red de anillos mágicos"] = {
220435,
220449,
220450,
220451,
220452,
220453,
220463,
220464,
220465,
223429,
223430,
},
["Paliza revientacalaveras"] = {
220436,
},
["Estela de sombra"] = {
220441,
},
["Estela de las Sombras"] = {
220443,
245069,
245083,
245087,
329841,
329845,
},
["Metralla cristalina"] = {
220445,
220523,
},
["Combinación"] = {
220454,
393995,
},
["Visión de Velen"] = {
220461,
},
["Despertar la Luz"] = {
220473,
220898,
220905,
},
["Forúnculo trasero"] = {
220475,
220476,
220477,
220478,
},
["Gesta de calentamiento del Templo del Tigre"] = {
220479,
},
["Destrero de la muerte de la Espada de Ébano"] = {
220480,
},
["Orbe desestabilizado"] = {
220481,
220482,
220498,
220500,
220502,
},
["Destrero de la muerte de Nazgrim"] = {
220484,
},
["Dragón cabreado"] = {
220486,
},
["Destrero de la muerte de Aterratrols"] = {
220488,
},
["Destrero de la muerte de Melenablanca"] = {
220489,
},
["Destrero de la muerte de Mograine"] = {
220491,
},
["Toque de lo oculto"] = {
220492,
300796,
300803,
},
["Nube vil"] = {
220494,
220495,
231828,
231829,
},
["Dragón feliz"] = {
220496,
},
["Atraer a Jorhuttam"] = {
220497,
},
["Última carga de Nobundo fallida"] = {
220503,
},
["Destrero de la Mano de Plata"] = {
220504,
220507,
281296,
},
["Kodo de la Mano de Plata"] = {
220505,
},
["Elekk de la Mano de Plata"] = {
220506,
},
["Manta de silla de montar Tótem Sangriento"] = {
220510,
220511,
233046,
},
["Salud baja interrumpida"] = {
220512,
220573,
},
["Krosus del Festival de Invierno"] = {
220518,
290339,
290341,
290342,
290343,
290345,
290349,
290443,
},
["Modificación de escala 25%"] = {
220520,
},
["Discurso de Rogers"] = {
220527,
},
["Buscar pelea: Haz vil"] = {
220528,
},
["Ataque de colmillos gemelos"] = {
220530,
},
["Disminución"] = {
220532,
224433,
351605,
},
["Mordisco insaciable"] = {
220534,
},
["Animar mezclas"] = {
220535,
},
["Fin del discurso de Rogers"] = {
220536,
},
["Crear charco de brebaje"] = {
220537,
},
["Invocar elemental de brebaje"] = {
220544,
},
["Raíz de druida - Suelo"] = {
220554,
},
["Montar en sable de maná"] = {
220556,
225401,
},
["Raíz de druida - Objetivo volador"] = {
220557,
},
["Invocar hielo"] = {
220571,
251562,
},
["Niebla corrupta"] = {
220572,
397795,
},
["Visión de salud baja de sanador"] = {
220574,
},
["Desplomasombras"] = {
220575,
220576,
220578,
261988,
261993,
261996,
262002,
371023,
1231378,
1231379,
1231521,
},
["Muestra de dominación"] = {
220580,
},
["Descarga fragmentaria"] = {
220583,
},
["Emanación de los vientos"] = {
220584,
},
["Explosión estancada"] = {
220585,
277041,
},
["Buscar pelea: Teletransporte de salida de las cloacas"] = {
220588,
},
["Para Ben"] = {
220589,
},
["Abrir caja de puzle"] = {
220592,
},
["Desbloqueo de apariencia oculta - Pícaro, Combate"] = {
220593,
},
["Invocar a Su'esh"] = {
220595,
220614,
},
["Expulsión de veneno"] = {
220606,
220608,
220613,
1297313,
1297314,
},
["Leer las estrellas"] = {
220618,
},
["Cargar fase de Miraespíritus"] = {
220619,
},
["Martillo de paladín"] = {
220620,
},
["Fase personal de desaparición instantánea - Cazador"] = {
220621,
},
["Golpe putrefacto"] = {
220622,
277043,
313213,
330697,
},
["Devorar demonio"] = {
220624,
221254,
},
["Augur estelar Etraeus"] = {
220629,
220630,
},
["Escudo pétreo"] = {
220631,
},
["Hoja de hechizo Aluriel"] = {
220633,
220634,
},
["Pisotón del guardián"] = {
220635,
},
["Haz de erradicación"] = {
220639,
220641,
},
["Capa de carga de Plumanívea"] = {
220643,
},
["Ánima Retorcida de Almas"] = {
220645,
},
["Autoaturdimiento perpetuo - Emoción aturdido"] = {
220649,
},
["Runas del oscurecimiento"] = {
220651,
},
["Garfio del Segador de Huesos"] = {
220655,
},
["Apariencia del Caminamuerte"] = {
220658,
},
["Baluarte del Celador de Hierro"] = {
220662,
},
["El florecimiento solar"] = {
220663,
},
["Zapatos escurridizos"] = {
220664,
},
["Polvo de humo"] = {
220665,
257793,
},
["Pluma del Espíritu de la Luna"] = {
220670,
},
["Marca del guardián del claro"] = {
220676,
},
["Bellota del infinito"] = {
220679,
},
["Furia de Kalecgos"] = {
220680,
220906,
220912,
},
["Diseños del Gran Arquitecto"] = {
220681,
},
["Cuchillos debilitadores"] = {
220682,
},
["Notas de Syriel Cascadacrecida: Guardacuervos"] = {
220683,
},
["Último Aliento del Bosque"] = {
220684,
},
["La Carga del Lanomántico"] = {
220688,
},
["Diseño de las Estrellas"] = {
220690,
},
["Cristal de Llama Perpetua"] = {
220691,
},
["Leyenda del Rey Mono"] = {
220692,
},
["Aliento de la Serpiente Inmortal"] = {
220693,
},
["El Puño de Tormenta"] = {
220694,
},
["Secretos Perdidos del vigía"] = {
220696,
},
["Noble elegante"] = {
220697,
},
["Poción de astucia de Valeera"] = {
220698,
},
["Chispa del Exarca Caído"] = {
220699,
},
["Elixir de velocidad de Taoshi"] = {
220700,
},
["Corazón de la Corrupción"] = {
220701,
},
["Motín a la carrera"] = {
220702,
220725,
287510,
},
["Escrituras del Fin"] = {
220703,
},
["Bastón de los Natoluz"] = {
220705,
224310,
},
["Garra de N'Zoth"] = {
220706,
},
["El Código del Hueso Roto"] = {
220708,
},
["Tomo de venenos de otro mundo"] = {
220709,
},
["Códice Perdido de los Amani"] = {
220710,
},
["Tónico de agilidad de Tess"] = {
220711,
},
["La maza de guerra de Shirvallah"] = {
220712,
},
["Mezcla de batalla de Jorach"] = {
220714,
},
["Espiral de la reina ahogada"] = {
220715,
},
["Rito del verdugo"] = {
220718,
},
["Mezcla evasiva de Garona"] = {
220722,
},
["Rostro del Primer Heraldo"] = {
220724,
},
["Página de diario de Aponi"] = {
220726,
},
["Baba ardiente"] = {
220728,
220736,
252526,
252528,
252531,
252533,
},
["La Joya Ardiente de Sargeras"] = {
220729,
},
["Poción de energía infinita de Tethys"] = {
220730,
},
["Strom'kar, la Rompehojas"] = {
220731,
},
["Los matadragones"] = {
220732,
228132,
},
["Sangre ardiente del Rompemundos"] = {
220734,
},
["Desbloqueo de apariencia oculta - Caballero de la Muerte, Sangre"] = {
220737,
},
["Desbloqueo de apariencia oculta - Caballero de la Muerte, Escharcha"] = {
220740,
},
["Desbloqueo de apariencia oculta - Caballero de la Muerte, Profano"] = {
220742,
},
["Desbloqueo de apariencia oculta - Cazador de demonios, Caos"] = {
220744,
},
["Desbloqueo de apariencia oculta - Cazador de demonios, Venganza"] = {
220745,
},
["Pergamino de teletransporte: Ravenholdt"] = {
220746,
},
["Desbloqueo de apariencia oculta - Druida, Equilibrio"] = {
220747,
},
["Desbloqueo de apariencia oculta - Druida, Feral"] = {
220748,
},
["Desbloqueo de apariencia oculta - Druida, Guardián"] = {
220749,
},
["Desbloqueo de apariencia oculta - Druida, Restauración"] = {
220750,
},
["Desbloqueo de apariencia oculta - Cazador, Maestro de bestias"] = {
220751,
},
["Desbloqueo de apariencia oculta - Cazador, Puntería"] = {
220752,
},
["Desbloqueo de apariencia oculta - Cazador, Supervivencia"] = {
220753,
},
["Desbloqueo de apariencia oculta - Mago, Arcano"] = {
220754,
},
["Desbloqueo de apariencia oculta - Mago, Fuego"] = {
220755,
},
["Desbloqueo de apariencia oculta - Mago, Escarcha"] = {
220756,
},
["Desbloqueo de apariencia oculta - Monje, Maestro cervecero"] = {
220757,
},
["Desbloqueo de apariencia oculta - Monje, Tejedor de niebla"] = {
220758,
},
["Desbloqueo de apariencia oculta - Monje, Viajero del viento"] = {
220759,
},
["Desbloqueo de apariencia oculta - Paladín, Sagrado"] = {
220760,
},
["Desbloqueo de apariencia oculta - Paladín, Protección"] = {
220761,
},
["Desbloqueo de apariencia oculta - Paladín, Reprensión"] = {
220762,
},
["Generador de enemigos heroicos"] = {
220763,
220788,
},
["Línea de gancho"] = {
220764,
220769,
220772,
220775,
},
["Acometida de las Sombras"] = {
220765,
220894,
},
["Desbloqueo de apariencia oculta - Sacerdote, Disciplina"] = {
220766,
},
["Teletransporte a: Niskara"] = {
220767,
},
["Desbloqueo de apariencia oculta - Sacerdote, Sagrado"] = {
220768,
},
["Desbloqueo de apariencia oculta - Sacerdote, Sombra"] = {
220770,
},
["Desbloqueo de apariencia oculta - Pícaro, Asesinato"] = {
220771,
},
["Desbloqueo de apariencia oculta - Pícaro, Sutileza"] = {
220773,
},
["Desbloqueo de apariencia oculta - Chamán, Elemental"] = {
220774,
},
["Desbloqueo de apariencia oculta - Chamán, Mejora"] = {
220776,
},
["Desbloqueo de apariencia oculta - Chamán, Restauración"] = {
220777,
},
["Desbloqueo de apariencia oculta - Brujo, Aflicción"] = {
220778,
},
["Desbloqueo de apariencia oculta - Brujo, Demonología"] = {
220779,
},
["Desbloqueo de apariencia oculta - Brujo, Destrucción"] = {
220780,
},
["Desbloqueo de apariencia oculta - Guerrero, Armas"] = {
220781,
},
["Desbloqueo de apariencia oculta - Guerrero, Furia"] = {
220782,
},
["Desbloqueo de apariencia oculta - Guerrero, Protección"] = {
220783,
},
["Libro robado de conocimiento sobre artefactos"] = {
220784,
},
["Bendición del Sumo vindicador"] = {
220785,
},
["Machaque doble"] = {
220786,
468579,
468580,
1267082,
},
["Teletransporte a: Acceso Llamarada Vil"] = {
220787,
},
["Bendición del espíritu del águila activada"] = {
220789,
},
["Vigilancia de la Luz"] = {
220792,
220887,
},
["Invocar placa de suelo santificado"] = {
220793,
},
["Invocar a Aponi"] = {
220794,
},
["Krosus - Cuidador de mascotas"] = {
220799,
220802,
220848,
222702,
},
["Mano helada"] = {
220817,
},
["Glifo de Metamorfosis temible"] = {
220831,
},
["Prueba"] = {
220836,
222594,
226756,
227504,
235830,
241920,
243439,
249913,
250927,
254997,
255919,
258652,
263427,
264927,
276648,
277254,
288816,
293513,
295015,
295219,
297248,
297250,
297251,
300587,
303089,
303094,
303927,
306308,
307209,
307415,
308568,
309861,
311287,
316514,
321184,
324310,
344828,
395073,
395384,
400000,
413223,
425698,
429238,
430146,
434267,
436653,
436685,
437545,
438951,
452025,
453352,
453789,
453795,
453805,
453806,
456471,
456678,
462293,
1232551,
1272354,
1274960,
},
["Vigilia"] = {
220842,
220843,
},
["PNJ se une a tu grupo"] = {
220846,
},
["Cajón sospechoso"] = {
220856,
},
["Talixae Corona de Fuego del Festival de Invierno"] = {
220861,
},
["Rey Barbaprofunda del Festival de Invierno"] = {
220862,
},
["Caja sospechosa"] = {
220865,
},
["Cancelar forma de espíritu"] = {
220869,
},
["Invocar forma de vuelo espiritual"] = {
220870,
220900,
226290,
},
["Illysanna Cresta Cuervo del Festival de Invierno"] = {
220873,
},
["Voluta de Luz"] = {
220880,
},
["Liberar Luz"] = {
220881,
},
["Teletransporte + Aplicar ilusión"] = {
220891,
},
["Teletransporte a la taberna"] = {
220892,
},
["Gesta de calentamiento de adquisición de cazador Supervivencia"] = {
220899,
},
["Aparición de Thunderaan"] = {
220904,
},
["Desaparición de Thunderaan"] = {
220909,
},
["Suelo contaminado"] = {
220911,
220916,
221967,
221980,
363965,
363970,
363982,
1282643,
1282656,
},
["Liberación sobrecogedora"] = {
220918,
220919,
220922,
},
["Eclosionar abominación"] = {
220921,
},
["Compañero animal"] = {
220923,
267116,
},
["Compañero animal: Misha"] = {
220927,
},
["Compañero animal: Leokk"] = {
220929,
},
["Inteligencia de la Legión"] = {
220935,
},
["Cubrir dagas"] = {
220940,
},
["Veneno tóxico"] = {
220941,
287505,
},
["Conversación: salvar a Arator"] = {
220960,
222154,
},
["Mirada petrificadora"] = {
220963,
},
["Marcar misión de cámara saqueada de pícaro"] = {
220965,
221763,
221765,
},
["Articulaciones petrificadas"] = {
220969,
},
["Torbellino de golpes"] = {
220970,
},
["Invocar insecto"] = {
220978,
},
["Aliento de maná"] = {
220980,
},
["Primer asalto, ¡a luchar!: aura de guardián de Severicio"] = {
220988,
},
["Voto decisivo"] = {
220991,
220992,
},
["Arcanista Shal'iman - Nivel 3"] = {
220993,
},
["Arcavellus - Nivel 3"] = {
220994,
},
["Brogozog - Nivel 3"] = {
220995,
},
["Capitán Volo'ren - Nivel 3"] = {
220996,
},
["Señor de la fatalidad Kazrok - Nivel 3"] = {
220997,
},
["Señor infernal - Nivel 3"] = {
220998,
},
["Inquisidor Tivos - Nivel 3"] = {
220999,
},
["Normantis el Derrocado - Nivel 3"] = {
221000,
},
["Syphonus - Nivel 3"] = {
221001,
},
["Vorthax - Nivel 3"] = {
221002,
},
["Belisario Mox'na - Nivel 3"] = {
221003,
},
["Bodash el Acaparador - Nivel 3"] = {
221004,
},
["Oscuridad devoradora - Nivel 3"] = {
221005,
},
["Gurbog el Azotador - Nivel 3"] = {
221006,
},
["Shara Hálito Vil - Nivel 3"] = {
221007,
},
["Egyl el Tenaz - Nivel 3"] = {
221008,
},
["Fathnyr - Nivel 3"] = {
221009,
},
["Glimar Puño de Hierro - Nivel 3"] = {
221010,
},
["Hannval el Carnicero - Nivel 3"] = {
221011,
},
["Isel la Maza - Nivel 3"] = {
221012,
},
["Rey sin nombre - Nivel 3"] = {
221013,
},
["Señor feudal Irglov - Nivel 3"] = {
221014,
},
["Tiptog el Perdido - Nivel 3"] = {
221015,
},
["Urgev el Despellejador - Nivel 3"] = {
221016,
},
["Madre de linaje Shu'malis - Nivel 3"] = {
221017,
},
["Cirilina - Nivel 3"] = {
221018,
},
["Sanaar - Nivel 3"] = {
221019,
},
["Vis'ileth - Nivel 3"] = {
221020,
},
["Kiranys Susurro del Anochecer - Nivel 3"] = {
221021,
},
["Perrexx - Nivel 3"] = {
221022,
},
["Skul'vrax - Nivel 3"] = {
221023,
},
["Theryssia - Nivel 3"] = {
221024,
},
["Thondrax - Nivel 3"] = {
221025,
},
["Gancho de izquierda"] = {
221026,
},
["Disparo de cerdo callejero"] = {
221027,
},
["Descomposición inestable"] = {
221028,
221029,
221030,
},
["Cerdo callejero Ult"] = {
221031,
221032,
},
["Enjambre pútrido"] = {
221033,
221034,
221035,
221036,
},
["Marca de gancho de cerdo callejero"] = {
221038,
},
["Salto con agarre"] = {
221051,
},
["Invocación de gancho de cerdo callejero"] = {
221054,
},
["Tirón de gancho de cerdo callejero"] = {
221055,
},
["Cadena de gancho de cerdo callejero"] = {
221056,
221060,
},
["Fuerza de gancho de cerdo callejero"] = {
221058,
},
["Ola de descomposición"] = {
221059,
265668,
278789,
},
["Gancho inverso de cerdo callejero"] = {
221061,
},
["Machaque de martillo"] = {
221069,
266933,
266962,
272188,
},
["Protección de escudo"] = {
221070,
},
["Disparo lúgubre"] = {
221075,
221076,
},
["Soltar armas"] = {
221082,
221083,
221084,
},
["Bajo el manto de la oscuridad: teletransporte a la ciudad de Ventormenta"] = {
221088,
},
["Bailarín ilusorio diminuto Nocheterna"] = {
221103,
},
["Bailarina ilusoria diminuta Nocheterna"] = {
221104,
},
["Invocar a Randril"] = {
221118,
},
["Aparición de baba"] = {
221123,
},
["Invocar enemigo baba"] = {
221124,
},
["Iniciar El regreso de la Legión"] = {
221136,
225763,
},
["Inicio de misión de parche de prelanzamiento de Legion"] = {
221137,
},
["Invocar a Saepher"] = {
221138,
},
["Velen a O'ros"] = {
221150,
},
["Velen sostiene el Corazón de la Luz"] = {
221152,
},
["Liberar el Vacío"] = {
221156,
221158,
},
["Comprimir el Vacío"] = {
221160,
221162,
},
["Misiones activadas para apariencia de armas"] = {
221161,
},
["Salto con pisotón"] = {
221163,
221165,
},
["Fulminar"] = {
221164,
},
["Explosión de maná"] = {
221166,
221174,
},
["Rect Area Fill Bug"] = {
221167,
},
["Misión de Helgar disponible"] = {
221168,
},
["Esparcir"] = {
221172,
221173,
221189,
221191,
},
["Abandonar grupo de jugador"] = {
221181,
},
["Tormenta temporal"] = {
221185,
221192,
221194,
435366,
435367,
438549,
},
["Activador de área de diario de Putricidio"] = {
221190,
221195,
},
["Crédito de cotilleo de Ymiron"] = {
221201,
},
["Activador de correa"] = {
221203,
221248,
},
["Soy el bastón de Adelee"] = {
221207,
},
["Soy el diario de Adelee"] = {
221214,
},
["Pulverizador de bilis"] = {
221215,
221218,
452651,
},
["Reformar libro"] = {
221224,
221229,
},
["Reformando"] = {
221230,
260384,
},
["Entregar planeador de seguridad de portal"] = {
221234,
},
["Machaque de cuchilla"] = {
221243,
221244,
301818,
},
["Maldición del guarda apocalíptico"] = {
221246,
},
["¡Animar!"] = {
221257,
311926,
},
["¡Aplaudir!"] = {
221258,
},
["Invocar a Timolain"] = {
221259,
},
["Teletransporte a: Shal'Aran"] = {
221260,
222816,
},
["Flujo temporal"] = {
221261,
299146,
299147,
299458,
305818,
305820,
310068,
310069,
395024,
395025,
395062,
395064,
395065,
395066,
395068,
395069,
395311,
408950,
413580,
414086,
414090,
414096,
415851,
417477,
417478,
417479,
},
["Inspeccionar cajón"] = {
221263,
},
["Transformación de cajón"] = {
221264,
},
["Desactivar Nobundo"] = {
221266,
},
["Seleccionar capitán"] = {
221272,
},
["Activador de saludo de Su'esh"] = {
221273,
},
["Rescatar a apóstata"] = {
221274,
},
["Puerto de salida de la aventura de Su'esh"] = {
221275,
},
["Iniciar Nobundo"] = {
221276,
},
["Pedir escudo"] = {
221277,
},
["Compañero animal: Bufar"] = {
221278,
},
["Compañero animal: Espíritu"] = {
221280,
},
["Secretos del Kirin Tor"] = {
221282,
221321,
},
["Fase personal de desaparición instantánea - Brujo- Tumba de Sargeras"] = {
221286,
},
["Golpe de marea"] = {
221287,
},
["Pedir ataque"] = {
221288,
},
["Borrar medidor de poder de brebaje uno mismo"] = {
221291,
},
["Escudo de la noche"] = {
221292,
},
["Baluarte de Azzinoth"] = {
221299,
221408,
221414,
},
["Explosión de O'ros"] = {
221301,
},
["Condicionamiento mental"] = {
221302,
398077,
},
["Chisporroteo de tormenta de maná"] = {
221305,
},
["Perspicacia de Leokk"] = {
221310,
221332,
},
["El impostor: interacción con punto de agarre 01"] = {
221311,
},
["Potenciación apocalíptica"] = {
221315,
221334,
},
["El impostor: interacción con primer punto de agarre 02"] = {
221316,
},
["Semilla del caos"] = {
221317,
221326,
221336,
221337,
221382,
},
["Succionar Fuente de la Noche"] = {
221319,
221340,
},
["Chisporroteo de tormenta de maná de efectos de árbol"] = {
221320,
},
["Invocar infernal Llamafantasma"] = {
221323,
},
["Rugido brutal"] = {
221328,
},
["Orbe aniquilador"] = {
221329,
221333,
221344,
221345,
},
["Invocar a Mariella"] = {
221330,
},
["Mariella está cerca"] = {
221331,
},
["Intelecto Arcano del archimago Vargoth"] = {
221335,
},
["Machaque de pilar"] = {
221338,
},
["Aceptar misión: Cambio de estación"] = {
221339,
},
["El impostor: aceptar misión"] = {
221342,
},
["Un par de gafas diminutas"] = {
221346,
},
["Liberar energía de la Fuente de la Noche"] = {
221347,
},
["¡A la carrrrrrga!"] = {
221348,
221350,
228826,
228827,
1264243,
},
["Cortar el flanco"] = {
221352,
},
["Rugido atormentador"] = {
221355,
},
["Hablar con Delas"] = {
221361,
},
["Veneno desintegrador"] = {
221363,
221371,
},
["Lanzado"] = {
221364,
1287717,
1292702,
},
["Osa hambrienta"] = {
221365,
221367,
},
["El impostor: IV:7 - Fase personal no compartible"] = {
221370,
},
["Invocar ratas apestadas"] = {
221377,
},
["Invocar sátiro"] = {
221379,
},
["Aluvión cortante"] = {
221383,
221384,
},
["Se busca: ¡muerto!"] = {
221385,
},
["El alzamiento de Skovald"] = {
221387,
221390,
221576,
},
["Ráfaga de llama vil"] = {
221388,
221389,
},
["Aspecto de caminarrisco"] = {
221392,
},
["Tromba piroclástica vil"] = {
221394,
230114,
},
["Muda venenosa"] = {
221395,
},
["Capitán seleccionado"] = {
221396,
222957,
},
["Detonar ratas"] = {
221401,
},
["Deflagración de ratas"] = {
221406,
},
["Cosmético de engendro infernal"] = {
221410,
224174,
240367,
},
["Invocar mortero espectral"] = {
221411,
},
["Ejército de ranas"] = {
221412,
},
["Aspecto de huargo de la tormenta"] = {
221413,
},
["Aspecto de venado de la tormenta"] = {
221415,
},
["Aspecto de oso de guerra"] = {
221416,
},
["Implacable"] = {
221419,
370086,
386332,
1248169,
1249646,
1265385,
1265386,
1265387,
1298870,
},
["Retorno"] = {
221420,
230441,
239314,
243304,
261007,
267449,
277183,
285063,
285066,
306366,
320073,
361227,
366150,
369500,
369501,
401317,
404889,
406826,
406827,
406828,
411584,
458699,
1262257,
},
["Visión de Odyn"] = {
221427,
},
["Replicar: Ofrenda de Mannoroth"] = {
221439,
221444,
221459,
221610,
},
["Disparo de mortero espectral"] = {
221442,
},
["Escarcha aullante"] = {
221443,
},
["Llamada del hielo"] = {
221446,
373818,
},
["Bajo el manto de la oscuridad/El impostor: invocar francotirador del IV:7"] = {
221448,
},
["Tyrande se acerca a Shala'nir"] = {
221449,
},
["Acercamiento al primer objetivo (solo Malfurion)"] = {
221450,
},
["Primer objetivo completado"] = {
221452,
},
["Salida del primer objetivo"] = {
221453,
},
["Cuarto objetivo completado - A"] = {
221454,
},
["Cuarto objetivo completado - H"] = {
221455,
},
["Segundo objetivo completado"] = {
221456,
},
["Salida del segundo objetivo"] = {
221457,
},
["Tercer objetivo completado"] = {
221458,
},
["Energías caóticas"] = {
221460,
221464,
221465,
},
["PE de artefacto"] = {
221475,
},
["Sondaluz"] = {
221477,
},
["El impostor: disparo de francotirador del IV:7 01"] = {
221479,
},
["El impostor: disparo de francotirador del IV:7 02"] = {
221480,
},
["El impostor: fardo de heno - 01. Carga de interacción"] = {
221481,
},
["El impostor: fardo de heno - 02. Activador de área"] = {
221482,
},
["Oculto y protegido"] = {
221483,
},
["Lanzamiento de hechizos"] = {
221485,
},
["Esencia purificada"] = {
221486,
227013,
},
["Llamada a las estrellas"] = {
221487,
},
["Esencia de destrucción"] = {
221489,
},
["Nenúfar hipnótico"] = {
221492,
},
["Llamada de las llamas"] = {
221493,
251411,
251412,
251413,
},
["Vanessa VanCleef"] = {
221497,
},
["El impostor: interacción con segundo punto de agarre 02"] = {
221506,
},
["El impostor: círculo de detección de sigilo de guardia de la ciudad de Ventormenta"] = {
221508,
},
["Volver al Bastión Celestial"] = {
221509,
231348,
},
["Llamada de la magia"] = {
221511,
277056,
},
["Teletransporte a: Templo de la Luz Abisal"] = {
221513,
},
["Niskara - Hymdall - Busto parlante 01"] = {
221517,
},
["Alarido de los muertos - Construir tropa aleatoria"] = {
221518,
},
["Corazón de Zin-Azshari"] = {
221520,
},
["Canalización de juglar"] = {
221522,
},
["Atrapado por Nagaz"] = {
221523,
},
["Brebaje Pasopresto"] = {
221526,
},
["Comulgar con las estrellas"] = {
221529,
},
["Espíritu de encantamiento"] = {
221530,
221531,
221532,
221537,
221538,
221539,
221555,
},
["Redirigir"] = {
221541,
221542,
},
["Brebaje cantacielos"] = {
221543,
},
["Brebaje de corazón recio"] = {
221544,
},
["Brebaje de tripa burbujeante"] = {
221545,
},
["Brebaje llenapulmones"] = {
221547,
},
["Brebaje de caminante del mar"] = {
221548,
},
["Brebaje de pesoligero"] = {
221549,
},
["Brebaje de volteretas"] = {
221550,
},
["Descarga de arco"] = {
221552,
221554,
241290,
283097,
},
["Ofrenda de Mannoroth"] = {
221556,
},
["Brebaje de encantanutrias"] = {
221558,
},
["Hechizo de cobertura de barril giratorio"] = {
221559,
},
["Activar ensamblajes"] = {
221560,
221612,
},
["Toque enervante"] = {
221563,
225201,
},
["Maestría mágica"] = {
221564,
},
["Invocar a conejito general de daga de las Sombras"] = {
221565,
228236,
},
["Detonar: Ofrenda de Mannoroth"] = {
221566,
221568,
221609,
221611,
},
["Energizar escudo de distorsión"] = {
221572,
},
["Escudo de distorsión"] = {
221573,
},
["Marca de misión - Fase de árbol 02"] = {
221575,
},
["Marca de misión - Fase de árbol 03"] = {
221578,
},
["Hojas máculas giratorias"] = {
221579,
},
["Logro de anillo de esmeraldas completado"] = {
221583,
},
["Derrumbe celeste"] = {
221584,
},
["Vientos esmeralda"] = {
221585,
221631,
421024,
421027,
421097,
},
["Blandir arma"] = {
221591,
221604,
221614,
},
["Marca de misión - Fase de árbol 04"] = {
221593,
},
["Caminarrisco de Cima de la Tormenta"] = {
221595,
},
["Marca del heredero"] = {
221598,
},
["Montura de destrero con bandera de paladín"] = {
221601,
},
["Vigorización heroica"] = {
221615,
221616,
},
["Entereza heroica"] = {
221617,
221618,
223338,
},
["Aura de logro fallado"] = {
221619,
},
["Poder del Señor de la Muerte"] = {
221620,
221621,
},
["Uña y carne"] = {
221622,
},
["Montura de corcel nefasto con bandera de caballero de la Muerte"] = {
221623,
},
["Vindicador Boros"] = {
221626,
},
["Géiser torrencial"] = {
221627,
221629,
221685,
458149,
458157,
458165,
458181,
458185,
},
["Ensalmo"] = {
221628,
331191,
333755,
},
["Giro de llamas"] = {
221634,
221659,
},
["Vigorización esmeralda"] = {
221636,
221637,
},
["Prontitud esmeralda"] = {
221638,
221639,
},
["Beneficio de velocidad de movimiento"] = {
221640,
},
["Ferocidad del Maestro de caza"] = {
221642,
221643,
},
["Sabiduría del Gran Maestro"] = {
221651,
221652,
},
["Bendición de la Mano de Plata"] = {
221653,
221654,
},
["Cólera del vindicador"] = {
221657,
},
["Restablecer maná"] = {
221658,
},
["Avidez del acechasombras"] = {
221662,
221663,
},
["Poderío de La Vorágine"] = {
221664,
221665,
},
["Soltar maná"] = {
221666,
226019,
226057,
226077,
226080,
},
["Furia del Señor abisal"] = {
221667,
221668,
},
["Mano de Odyn"] = {
221669,
221670,
},
["Oso de guerra de Cima de la Tormenta"] = {
221671,
},
["Gran venado de Cima de la Tormenta"] = {
221672,
},
["Huargo de Cima de la Tormenta"] = {
221673,
},
["Beneficio de daño del cielo"] = {
221674,
},
["Recoger esencia"] = {
221675,
229681,
338002,
},
["Aguas calmantes"] = {
221677,
221678,
293865,
293911,
298265,
},
["Beneficio de salud"] = {
221679,
},
["Fanático de la Horda"] = {
221683,
},
["Entusiasta de la Alianza"] = {
221684,
},
["Tripa burbujeante"] = {
221686,
},
["Lluvia Arcana"] = {
221687,
221693,
221697,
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
["Detonación sobrecogedora"] = {
221688,
},
["Beneficio de burbujas"] = {
221689,
},
["Bálsamo de plata"] = {
221690,
221691,
221692,
},
["Furia del dios salvaje"] = {
221695,
},
["Disparo de agua"] = {
221698,
},
["Teletransporte de pasajero a Vashj'ir"] = {
221700,
},
["Detonar ensamblaje"] = {
221702,
},
["Círculo de lanzamiento"] = {
221703,
221705,
236800,
236801,
},
["Fuerza del vindicador"] = {
221707,
},
["Terror del vindicador"] = {
221708,
},
["Efectos de sonido de girocóptero"] = {
221709,
},
["Drenaje de esencia"] = {
221711,
221715,
265658,
265660,
265664,
265666,
275553,
275554,
330407,
},
["Arator el Redentor"] = {
221714,
},
["Redentor"] = {
221722,
},
["Reventar saco de huevos"] = {
221726,
223438,
},
["Mazmorras Daga de las Sombras - Prueba a hablar"] = {
221735,
},
["Aura de letargo"] = {
221736,
221738,
},
["Abominación"] = {
221737,
224831,
},
["Traslación de maná"] = {
221739,
},
["Bandera 1"] = {
221740,
},
["Mirada de sentencia"] = {
221742,
221743,
221745,
221747,
226912,
},
["Animar: Ofrenda de Mannoroth"] = {
221746,
},
["Ímpetu giratorio"] = {
221749,
},
["Objeto poco común de cámara: mostrar pergamino"] = {
221750,
},
["Objeto poco común de cámara: mostrar cajón"] = {
221751,
},
["Marcar objetivo actual"] = {
221755,
243891,
},
["Invocar a Melenablanca"] = {
221756,
444251,
454389,
},
["Estampida oscura"] = {
221757,
221761,
},
["Puñalada de plumas"] = {
221759,
},
["El impostor: teletransporte demoníaco 02"] = {
221760,
},
["Invocar a Aterratrols"] = {
221762,
444254,
454390,
},
["Sacrificador"] = {
221767,
},
["Tormenta, Tierra y Fuego: Fijar"] = {
221771,
},
["Garfas de la Horda de Hierro"] = {
221773,
},
["Afinidad sanguinaria"] = {
221775,
},
["El impostor: teletransporte de vuelta a Dalaran"] = {
221776,
},
["Escribiendo una leyenda"] = {
221777,
},
["Campeona: Taoshi"] = {
221778,
},
["Campeón: Maestro Mathias Shaw"] = {
221779,
},
["Desolar terreno"] = {
221781,
},
["Supresión de aliado de combate"] = {
221782,
228953,
},
["Instinto sanguinario"] = {
221786,
},
["Crear leyenda"] = {
221788,
},
["Huesos sagrados"] = {
221790,
221793,
},
["Los Helarjar han aparecido"] = {
221794,
221795,
},
["Vial envenenado"] = {
221797,
},
["Invocar a Garona Semiorco"] = {
221798,
},
["Vendaval violento"] = {
221800,
221802,
},
["Impacto de Deflagración Arcana"] = {
221801,
},
["Pestilencia parasitante"] = {
221805,
},
["Poderío de la Legión"] = {
221808,
221809,
252455,
252932,
},
["Bandera 2"] = {
221810,
},
["Enjambre de peste"] = {
221811,
221812,
326135,
326136,
},
["Bandera 3"] = {
221813,
},
["Bandera 4"] = {
221814,
},
["Bandera 5"] = {
221817,
},
["Alas de guardián"] = {
221820,
},
["Bandera A"] = {
221821,
},
["Bandera B"] = {
221822,
},
["Bandera C"] = {
221823,
},
["Bandera D"] = {
221824,
},
["Bandera E"] = {
221825,
},
["Bandera F"] = {
221826,
},
["Bandera G"] = {
221827,
},
["Bandera H"] = {
221828,
},
["Visión de fantasma sombrío, brillante"] = {
221829,
},
["Gas desorientador"] = {
221830,
221832,
221838,
},
["Disparo sobrecargado"] = {
221831,
221833,
},
["Micología de la Pesadilla"] = {
221835,
},
["Sombras del Vacío"] = {
221836,
},
["Burbuja de Erunak"] = {
221840,
},
["Luz de la Veraguardia"] = {
221841,
},
["Ciclón atormentador"] = {
221845,
221857,
221865,
},
["Colmillos de las Sombras"] = {
221856,
236740,
},
["Conversación de regreso de misión"] = {
221858,
},
["Sombras cristalinas"] = {
221862,
},
["Recorrido abisal"] = {
221875,
},
["Fijar Sombras retorcidas"] = {
221877,
},
["Conversación: B"] = {
221881,
},
["Aliento de Thal'kiel"] = {
221882,
},
["Brazos cruzados"] = {
221884,
},
["Misión despejar cámara de pícaro"] = {
221896,
},
["Llegada imperial"] = {
221898,
},
["Cancelar aura de montar"] = {
221899,
221905,
},
["Fuego fatuo purificador"] = {
221903,
221992,
},
["Total de población de Ensenada Marchita"] = {
221904,
},
["Transmutante"] = {
221906,
},
["Vermizo desvinculado"] = {
221907,
},
["Buhogatito acechante"] = {
221908,
},
["Conversación: aparece un paladín"] = {
221910,
},
["Prelanzamiento uber Sagrado"] = {
221911,
},
["Rakeesh provoca a Velen"] = {
221995,
},
["Cosmético - Estado de vigilia de la Poza de la Luna"] = {
221996,
},
["Diezmar la tormenta"] = {
221999,
222000,
},
["Bufido"] = {
222002,
222003,
222007,
222009,
222011,
},
["Aplastamiento de relámpagos"] = {
222008,
},
["El don del profeta"] = {
222014,
222137,
233796,
},
["Envío recogido"] = {
222033,
},
["Aura de prevención de Amparo oscuro"] = {
222034,
},
["Frenesí de la Reina"] = {
222038,
},
["Intrépido"] = {
222040,
},
["Sigilo de alumno"] = {
222044,
},
["Huevo de araña"] = {
222045,
222047,
1216760,
1216762,
1216763,
},
["Solicitar potenciación"] = {
222048,
},
["Quemado por energía vil"] = {
222051,
},
["Santificar suelo"] = {
222053,
233797,
234687,
},
["Vinculación celestial"] = {
222057,
222058,
},
["Caminante de telarañas"] = {
222063,
},
["Bandera I"] = {
222064,
},
["Golpe arqueado"] = {
222065,
387135,
},
["Recuperar el aliento"] = {
222066,
},
["Bandera J"] = {
222067,
},
["Zabra Hexx"] = {
222071,
},
["Cosmético de tejeyel"] = {
222073,
},
["Colgando"] = {
222077,
222093,
250549,
253963,
255159,
255160,
326416,
359817,
359842,
359857,
359872,
440305,
},
["Hoja infernal"] = {
222078,
},
["Reprimenda odiosa"] = {
222082,
222085,
222086,
222103,
222104,
},
["Alonsus Faol"] = {
222094,
222095,
},
["El jugador está peleando"] = {
222097,
},
["Semilla de llama"] = {
222101,
222102,
422333,
422426,
423261,
423302,
424665,
424978,
425403,
430582,
430584,
},
["Beneficio Respiración subacuática"] = {
222105,
},
["Beneficio Caminar sobre el agua"] = {
222106,
},
["Llama enturbiada"] = {
222108,
222111,
},
["Destello del cielo"] = {
222109,
225992,
},
["Polen vigorizante"] = {
222114,
252056,
},
["Niebla de la Pesadilla"] = {
222115,
},
["Aura de seguimiento de descansados"] = {
222119,
230389,
},
["Niebla horripilante"] = {
222121,
223016,
},
["Abandonar misión - Ubicación de brujo - Gesta"] = {
222123,
},
["Cosmético - Dormir Zzz"] = {
222124,
246849,
246865,
257448,
266099,
302892,
308936,
323771,
327881,
330271,
367386,
},
["Fauces corrosivas"] = {
222125,
222126,
222136,
222374,
241109,
241111,
241113,
241117,
241278,
250548,
},
["Aura de suelo: Sagrado"] = {
222127,
},
["Información del IV:7"] = {
222129,
222132,
222147,
223309,
223310,
223360,
},
["Conversación de fase 2"] = {
222130,
},
["Falla abisal"] = {
222131,
222153,
232692,
437620,
437839,
437960,
463609,
464259,
1245582,
1245586,
1245591,
1245594,
1245595,
1245596,
1245725,
},
["Conversación de fase 3"] = {
222133,
241818,
},
["Conversación de fase 4"] = {
222134,
243312,
265211,
},
["Veredicto del total de población de Ensenada Marchita"] = {
222135,
},
["Invocar elemental naga desatado"] = {
222139,
},
["Runa de estado: Sagrado"] = {
222144,
},
["Explosión mental masiva"] = {
222145,
249260,
},
["Solicitar invocación"] = {
222146,
},
["Cúpula brillante: Sagrado"] = {
222158,
},
["Inicio de disolución de vileza y escala aleatoria (90-120)"] = {
222159,
},
["Ke'lorin desbloqueado"] = {
222160,
225691,
},
["Activador de aparición de beneficio de arcanista Ke'lorin"] = {
222163,
},
["Apéndices espantosos"] = {
222166,
222167,
},
["Embate espantoso"] = {
222168,
},
["Conversación: G"] = {
222170,
222767,
},
["Susurro asesino de Il'gynoth"] = {
222173,
},
["Baluarte de tejido Ley"] = {
222174,
222176,
},
["Muerte desde las Sombras"] = {
222177,
},
["Conjunto de reemplazo animaciones de la Mano de Plata"] = {
222181,
},
["Bomba de draco"] = {
222185,
222404,
},
["Llamar a legión de diablillos"] = {
222186,
222188,
222195,
},
["Icor volátil"] = {
222187,
222191,
222194,
222197,
},
["Espina"] = {
222198,
222199,
222213,
222217,
},
["Indulto del Ángel de la Resurrección"] = {
222201,
},
["Trotador de bronce prestigioso"] = {
222202,
},
["Efecto de invocación de portal"] = {
222203,
},
["Marca de Thassarian"] = {
222204,
222205,
222226,
222245,
222308,
222313,
222317,
},
["Jugar con cerillas"] = {
222206,
},
["En la sala del jefe"] = {
222210,
},
["Comprobación periódica de Filotormentoso"] = {
222214,
},
["Atontamiento de runa trampa"] = {
222218,
},
["Entran los vrykuls"] = {
222220,
},
["Impacto de Hargal"] = {
222221,
},
["Aliento llameante"] = {
222224,
222229,
226690,
226691,
241180,
252673,
402344,
405626,
409093,
409094,
409238,
410684,
},
["Fertilizar"] = {
222225,
222433,
223104,
255875,
},
["Expulsar"] = {
222227,
362316,
374045,
403270,
403309,
403371,
403427,
448143,
448146,
450137,
451405,
463247,
463248,
470259,
470261,
470262,
},
["¡A por el barco!"] = {
222228,
222232,
},
["Entusiasmo venenoso"] = {
222231,
},
["Engendro de aniquilador vil"] = {
222234,
},
["Trotador real prestigioso"] = {
222236,
},
["Trotador del bosque prestigioso"] = {
222237,
},
["Trotador de marfil prestigioso"] = {
222238,
},
["Trotador azur prestigioso"] = {
222240,
},
["Trotador de medianoche prestigioso"] = {
222241,
},
["Puños de fragmento de hielo"] = {
222243,
222244,
},
["Puerto de grupo de Joyatrón"] = {
222249,
},
["Rugido interruptor"] = {
222250,
342135,
},
["Invocatormentas"] = {
222251,
},
["La invasión de Niskara: paso 07 - Desaparición de Kil'jaeden"] = {
222254,
},
["Crédito de pesca con cohete"] = {
222261,
},
["Resolución lúgubre"] = {
222267,
222278,
},
["Rectitud de albaluz"] = {
222268,
},
["Guía de La Vorágine"] = {
222269,
},
["Caminante nemoroso"] = {
222270,
},
["Resentimiento"] = {
222271,
227747,
351399,
355294,
},
["Presencia tranquila"] = {
222272,
222294,
},
["Ventaja sutil"] = {
222273,
},
["Totalmente retorcido"] = {
222274,
222302,
},
["Bendición"] = {
222275,
227727,
227728,
287643,
333946,
340421,
455059,
},
["Brujería sin sentido"] = {
222276,
},
["Albaluz"] = {
222277,
431377,
431380,
431381,
431382,
431399,
431460,
431522,
431581,
},
["Vómito contaminado"] = {
222279,
222280,
},
["Puntapié a nido"] = {
222281,
},
["Machaque de escarcha"] = {
222282,
},
["A por los ojos"] = {
222288,
},
["¡Ay! ¡Mis ojos!"] = {
222289,
},
["Invocar mascota cangrejo"] = {
222290,
},
["Desactivar animación - FlyAttackUnarmed -> AttackUnarmed"] = {
222297,
},
["Efecto de polimorfia - Azsuna"] = {
222298,
},
["Temporizador de dos horas de susurros de mazmorra de Aluneth"] = {
222299,
},
["Demencia rúnica"] = {
222300,
},
["Salen los vrykuls"] = {
222303,
},
["Hablar con Liadrin"] = {
222307,
},
["Aura corta - Morada"] = {
222309,
},
["Aniquilación vil de O'ros"] = {
222310,
},
["Conversación - DH - Seleccionador"] = {
222314,
},
["Soltar hacha de Helgar"] = {
222316,
},
["Armonización con el Vacío"] = {
222319,
282913,
},
["Teletransporte a: Meredil"] = {
222327,
},
["Velen sana a O'ros"] = {
222328,
},
["Hacha de filotormentas de Hargal"] = {
222331,
},
["Desaparición de hacha"] = {
222332,
},
["Cristal de maná antiguo"] = {
222333,
233126,
},
["Fragmentos de maná antiguo"] = {
222334,
},
["Gema de maná antiguo"] = {
222335,
222336,
},
["Efecto de polimorfia - Monte Alto"] = {
222337,
},
["Efecto de polimorfia - Val'sharah"] = {
222339,
242115,
},
["Sanación de La Vorágine"] = {
222342,
},
["Golpe de múrloc"] = {
222343,
},
["Efecto de polimorfia - Tormenheim"] = {
222344,
},
["Efecto de polimorfia - Suramar"] = {
222347,
},
["Invocar oveja volátil"] = {
222349,
222352,
},
["Invocar a Kayn"] = {
222353,
},
["Sello de Ravenholdt"] = {
222357,
222717,
},
["Trajes festivos"] = {
222360,
},
["¿Oveja negra?"] = {
222361,
},
["Salto final de Hargal"] = {
222363,
},
["Beneficio de caída lenta"] = {
222364,
},
["Invocar a Koltira Tejemuerte"] = {
222366,
},
["Cofre de ropa: atuendos festivos desechables"] = {
222367,
},
["Conjunto Furia terrenal"] = {
222369,
},
["Recolectar veneno"] = {
222371,
222375,
222413,
222415,
222470,
},
["Desaparición de jinetes"] = {
222373,
},
["Lothraxion: Cadena vil"] = {
222376,
222377,
},
["Aumento de moneda - Energizar Shal'Aran"] = {
222380,
},
["Aumento de moneda - La carga del caminavalles"] = {
222381,
},
["Cresa"] = {
222382,
222406,
},
["Aumento de moneda - La morada de Thalyssra"] = {
222383,
},
["Aumento de moneda - Cómo se hace el vino de arco"] = {
222384,
},
["Aumento de moneda - Deja tu huella"] = {
222385,
264454,
},
["Lente de las mareas"] = {
222386,
},
["Detonar roca"] = {
222388,
},
["Mordedura ácida"] = {
222394,
263863,
},
["Susurros de Aluneth en Dalaran (voz)"] = {
222395,
},
["Invocar prueba de Aluneth en Dalaran"] = {
222398,
},
["Chutar múrloc"] = {
222400,
},
["Control de susurros de Aluneth en Dalaran"] = {
222401,
},
["Palabra de poder: égida"] = {
222403,
},
["Leyenda no escrita"] = {
222408,
},
["Temporizador de cuatro horas de susurros de Aluneth en Dalaran"] = {
222412,
},
["Destello solar"] = {
222419,
},
["Lanzamiento de la IA - Observar"] = {
222420,
},
["¡Aterrorizado!"] = {
222421,
325426,
371842,
406326,
1234800,
1236609,
1251885,
1265020,
1286549,
},
["¡Rodeado de trols!"] = {
222422,
},
["Temporizador de una hora de susurros comunes de Aluneth"] = {
222423,
},
["Portalizar"] = {
222425,
},
["Susurros de Aluneth SM (voz)"] = {
222426,
},
["Invocar conejo de Aluneth SM"] = {
222427,
},
["Lanzar Miedo a los trols"] = {
222428,
},
["Susurros de Aluneth invisible (voz)"] = {
222430,
},
["Invocar conejo de Aluneth invisible"] = {
222431,
},
["Senda Oculta"] = {
222432,
},
["Subida 2.0 [Caballero de la Muerte|Profano] - En Golpe de la Plaga con heridas degenerativas"] = {
222434,
},
["Subida 2.0[Cab. de la Muerte|Profano]-Comb. básico-Heridas degenerativas/Golpe de la Plaga-Observ."] = {
222437,
},
["Mirada de Alaceniza"] = {
222446,
222447,
222448,
},
["Aparición de cresas"] = {
222450,
},
["Pisotón reblandecedor"] = {
222467,
},
["PJinmune"] = {
222468,
},
["Vómito corrosivo"] = {
222473,
222474,
387012,
391800,
394620,
394622,
1218066,
1218067,
},
["Lamento vengativo"] = {
222477,
344776,
345559,
},
["Reflejo sombrío"] = {
222478,
222479,
222481,
222485,
},
["Seísmo marino"] = {
222482,
222483,
},
["Tajo hediondo"] = {
222484,
277035,
396325,
},
["Avisar a los jugadores del seísmo marino"] = {
222486,
},
["Mentalidad de manada"] = {
222489,
222490,
222492,
392248,
452157,
472358,
},
["Golpe mutilador"] = {
222494,
222499,
},
["Conversación: liberar al forastero"] = {
222497,
},
["Sacudida de sable"] = {
222501,
412346,
},
["Destellos de acero"] = {
222502,
222503,
},
["Llamada de los mares"] = {
222504,
},
["Rakeesh sube a aniquilador"] = {
222505,
222506,
},
["Flujo volátil"] = {
222507,
222508,
222510,
222511,
},
["Frenesí feral"] = {
222509,
274837,
274838,
412269,
412271,
412279,
},
["Aliados de la Naturaleza"] = {
222512,
},
["Ojos llorosos"] = {
222513,
222515,
},
["Evento de aparición de enviar oveja"] = {
222516,
225670,
},
["Bendición del anciano purificado"] = {
222517,
},
["Bendición del fuego fatuo purificado"] = {
222518,
},
["Bendición de la hermana purificada"] = {
222519,
},
["Aliento del draco purificado"] = {
222520,
},
["Fase de precarga de misión del mundo de TRex"] = {
222521,
},
["Introducción de Rakeesh"] = {
222522,
},
["Invocar ojo debilitador"] = {
222523,
},
["Géiser explosivo"] = {
222524,
222528,
222530,
},
["Explosión debilitadora"] = {
222526,
222527,
},
["Teletransporte de recuperación de Il'gynoth"] = {
222531,
},
["Neblina congelante"] = {
222532,
222537,
},
["Comprobación de clase"] = {
222534,
222613,
},
["Interrogatorio corrupto"] = {
222535,
},
["Congelación"] = {
222536,
233583,
239639,
312752,
370088,
391419,
396050,
397045,
411308,
463407,
463426,
1221389,
1285475,
1294342,
},
["Propagavil"] = {
222540,
222544,
222554,
223006,
},
["Corruptor vil"] = {
222541,
223005,
},
["Teletransporte a: Finca de Lunastre"] = {
222545,
},
["Teletransporte a: Terreno de Desfiles"] = {
222546,
},
["Teletransporte a: Tel'anor"] = {
222547,
},
["Teletransporte a: Guardia Lunar"] = {
222548,
},
["Teletransporte a: Santuario del Orden"] = {
222549,
229237,
},
["Teletransporte a: Bastión Alma Vil"] = {
222550,
},
["Favor del corruptor vil"] = {
222552,
},
["Bendición de la sede"] = {
222578,
},
["Vil empalado"] = {
222581,
},
["Favor del celador"] = {
222583,
},
["Amenaza 5000%"] = {
222584,
},
["Amenaza 10 000%"] = {
222585,
},
["Capa de sanación"] = {
222586,
},
["Capa de rejuvenecimiento"] = {
222587,
},
["Sustitución de animación de guja"] = {
222589,
},
["Conjunto de las diez tormentas"] = {
222590,
},
["Orbe de esencia"] = {
222591,
222592,
222593,
222595,
222597,
332191,
},
["Conjunto de clamatormentas"] = {
222598,
},
["Aparición de Revil"] = {
222599,
},
["Susurros de comida de Aluneth (voz)"] = {
222601,
},
["Invocar conejo de comida de Aluneth"] = {
222602,
},
["El Trizaterrador"] = {
222603,
},
["Crear envío - Tropa - Druida - Anciano de la guerra"] = {
222606,
},
["Anciano de la guerra"] = {
222607,
},
["Construir tropa - Anciano de la guerra"] = {
222608,
},
["Susurros de Robar hechizo de Aluneth (voz)"] = {
222609,
},
["Invocar conejo de Robar hechizo de Aluneth"] = {
222610,
},
["Susurros de portal de Aluneth (voz)"] = {
222611,
},
["Invocar conejo de portal de Aluneth"] = {
222612,
},
["Conjunto de ciclón"] = {
222614,
},
["Botón de encendido"] = {
222616,
},
["Aparición de campeones de la orden"] = {
222618,
},
["Vanguardia de sangre"] = {
222619,
222621,
},
["Invocar Caballero de sangre (Izquierda 1)"] = {
222624,
},
["Beneficio de Rodar"] = {
222625,
},
["Invocar Caballero de sangre (Izquierda 2)"] = {
222626,
},
["Invocar Caballero de sangre (Derecha 1)"] = {
222627,
},
["Invocar Caballero de sangre (Derecha 2)"] = {
222628,
},
["Pira del caos"] = {
222629,
222631,
},
["Cuerno vrykul Tronaforjado"] = {
222630,
},
["Comprobación de crédito"] = {
222633,
},
["Conjunto de Cataclismo"] = {
222635,
},
["Aura de ciudades capitales del Martillo Maldito"] = {
222638,
},
["Conjunto de Devastador del Cielo"] = {
222639,
},
["Fijador de objetivos de flautista mágico"] = {
222640,
},
["Talismán de flautista mágico"] = {
222641,
228512,
},
["Conjunto Rompeterra de Héroes"] = {
222643,
},
["Vigor de la Naturaleza"] = {
222644,
},
["Conjunto de rompemundos valeroso"] = {
222645,
},
["Seguidor de la Luz"] = {
222646,
},
["Conjunto de conquista de Nobundo"] = {
222647,
},
["Virtudes de la Luz"] = {
222648,
},
["Thal'kiel Main Area Talk Buff"] = {
222649,
},
["Invocar conejo general de Thal'kiel"] = {
222651,
},
["Activador general 2 de conejo de Thal'kiel"] = {
222653,
},
["Conjunto de conquista de Thrall"] = {
222654,
},
["Conjunto de bruja de Escarcha"] = {
222655,
},
["Controlador de tiempo de combate"] = {
222657,
222666,
223012,
},
["Mazmorras Thal'kiel - Prueba a hablar"] = {
222659,
243585,
243586,
},
["Invocar conejo de historia de Thal'kiel"] = {
222660,
},
["Visión de la Guadaña de Elune"] = {
222661,
},
["Beneficio de flautista mágico"] = {
222664,
},
["Consumir locura"] = {
222665,
},
["Tonel explosivo"] = {
222667,
},
["Expiración de combate"] = {
222668,
222669,
},
["Corrupción óptica"] = {
222671,
222672,
222673,
222674,
222675,
},
["Precipitación de las Sombras"] = {
222677,
222678,
222679,
222681,
222683,
222782,
},
["Salida de fuego fatuo"] = {
222680,
},
["Activador de mero"] = {
222684,
},
["Vínculo de sombra"] = {
222685,
},
["Piedra de hogar de Dalaran"] = {
222695,
450410,
1245828,
},
["Tur Patafuria"] = {
222696,
222697,
222752,
222762,
222763,
},
["Hacer sonar el Cuerno de Gjallar"] = {
222701,
},
["Sueños envenenados"] = {
222705,
222706,
222711,
222715,
},
["Invocar a Thalyssra"] = {
222712,
228697,
229263,
300640,
301778,
301781,
},
["Conversación onírica 1"] = {
222713,
},
["Conversación onírica 2"] = {
222714,
},
["Tromba de terror"] = {
222716,
},
["Deshonra"] = {
222719,
222725,
222760,
365300,
},
["Introducción de Xavius"] = {
222726,
},
["Entrar en el Templo de la Luz Abisal"] = {
222727,
},
["Hacer crecer árbol"] = {
222728,
418094,
},
["Otorgar honor"] = {
222730,
275379,
275473,
299649,
1262703,
1270835,
},
["Conversación - Diablillo de Azsuna"] = {
222733,
},
["Conversación - Abisario de Azsuna"] = {
222735,
},
["Conversación - Súcubo de Azsuna"] = {
222741,
},
["Aniquilador vil AlEntrarEnCombate"] = {
222744,
},
["Conversación - Azsuna"] = {
222746,
},
["Muerte de Rakeesh"] = {
222748,
},
["Conversación de Thal'kiel"] = {
222749,
222825,
222844,
222869,
222899,
222921,
239576,
252928,
},
["Portal: Templo de la Luz Abisal"] = {
222754,
},
["Conjunto de vestiduras de Cenarius"] = {
222759,
},
["Vapores virulentos"] = {
222764,
222769,
222770,
1291461,
1291467,
},
["Conjunto de vestiduras de Tempestira"] = {
222766,
},
["Heridas letales espantosas"] = {
222771,
},
["Oso escabroso"] = {
222772,
},
["Baba cargada"] = {
222774,
222778,
222788,
},
["Rugido de tormento"] = {
222776,
},
["Conjunto de vestiduras génesis"] = {
222777,
},
["Volver al Templo de la Luz Abisal"] = {
222779,
},
["Vestiduras de Caminasueños"] = {
222780,
},
["Tintura nociva"] = {
222781,
222784,
},
["Conjunto de Malorne"] = {
222792,
},
["Mirada aviesa"] = {
222793,
222824,
329376,
329377,
},
["Contestación aterradora"] = {
222794,
},
["Conversación - Guardia vil de Azsuna"] = {
222800,
},
["Cuestión de Ketchum"] = {
222801,
222898,
},
["Rakeesh huye"] = {
222803,
},
["Conversación - Shivarra de Azsuna"] = {
222804,
},
["Rakeesh muere"] = {
222805,
},
["Conversación - Guarda terrorífico de Azsuna"] = {
222806,
},
["Conversación - Señor del Vacío de Azsuna"] = {
222808,
},
["Conversación - Observador de Azsuna"] = {
222811,
},
["Conjunto de Nordrassil"] = {
222812,
},
["Conjunto de Corazón Atronador"] = {
222815,
},
["Comida de acechador vil cosmética"] = {
222818,
},
["Consumido por la energía vil"] = {
222819,
},
["Chispilla atrapado"] = {
222823,
},
["Dvalen Runaférrea"] = {
222828,
},
["Azufre cosmético"] = {
222830,
},
["Conjunto de Caminasueños de Héroes"] = {
222831,
},
["Turbax atrapado"] = {
222832,
},
["Conversación - Diablillo de Monte Alto"] = {
222833,
},
["Conversación - Abisario de Monte Alto"] = {
222834,
},
["Conversación - Súcubo de Monte Alto"] = {
222835,
},
["Conversación - Guardia vil de Monte Alto"] = {
222836,
},
["Conversación - Shivarra de Monte Alto"] = {
222837,
},
["Conversación - Guarda terrorífico de Monte Alto"] = {
222838,
},
["Conversación - Señor del Vacío de Monte Alto"] = {
222839,
},
["Conversación - Observador de Monte Alto"] = {
222840,
},
["Invocar Sombra de Akama"] = {
222841,
},
["Conversación - Monte Alto"] = {
222843,
},
["Chasquiazote atrapado"] = {
222845,
},
["Atrapado por la llama"] = {
222846,
},
["Finto atrapado"] = {
222847,
},
["Pringui atrapado"] = {
222848,
},
["Conversación: final"] = {
222849,
},
["Conversación - Diablillo de Tormenheim"] = {
222850,
},
["Favor del recuperador"] = {
222851,
222854,
},
["Favor del buscador de maná"] = {
222852,
222855,
},
["Favor del cazasangre"] = {
222853,
222856,
},
["Qué elegante"] = {
222857,
},
["Caballeros de la Muerte aturdidos"] = {
222858,
},
["Conversación - Abisario de Tormenheim"] = {
222860,
},
["Conversación - Súcubo de Tormenheim"] = {
222861,
},
["Conversación - Guardia vil de Tormenheim"] = {
222862,
},
["Conversación - Shivarra de Tormenheim"] = {
222864,
},
["Conversación - Guarda terrorífico de Tormenheim"] = {
222865,
},
["Conversación - Señor del Vacío de Tormenheim"] = {
222866,
},
["Conversación - Observador de Tormenheim"] = {
222867,
},
["Conversación - Tormenheim"] = {
222868,
},
["Disco"] = {
222874,
226635,
},
["Conjunto de Arrullanoche valeroso"] = {
222878,
},
["Demosaurio de la Pesadilla"] = {
222879,
},
["Descarga infernal"] = {
222880,
222895,
227615,
227621,
228249,
228958,
433891,
434506,
},
["Conversación - Diablillo de Val'sharah"] = {
222882,
},
["Conversación - Abisario de Val'sharah"] = {
222884,
},
["Conversación - Súcubo de Val'sharah"] = {
222885,
},
["Conversación - Guardia vil de Val'sharah"] = {
222886,
},
["Conversación - Shivarra de Val'sharah"] = {
222887,
},
["Conversación - Guarda terrorífico de Val'sharah"] = {
222888,
},
["Conversación - Señor del Vacío de Val'sharah"] = {
222890,
},
["Conversación - Observador de Val'sharah"] = {
222893,
},
["Conversación - Val'sharah"] = {
222894,
},
["Conjunto de conquista de Malfurion"] = {
222896,
},
["Conversación - Diablillo de Suramar"] = {
222901,
},
["Pasivo de juglar"] = {
222904,
},
["Periódico de juglar"] = {
222905,
},
["Hoja de azufre"] = {
222906,
},
["Espejo de Narcissa"] = {
222907,
},
["Rakeesh entra en combate"] = {
222908,
},
["Teletransporte de Señor del Terror"] = {
222909,
222910,
},
["Conversación - Abisario de Suramar"] = {
222911,
},
["Modificación de escala 175%"] = {
222912,
309994,
},
["Cosa del arcoíris"] = {
222913,
},
["Conversación - Súcubo de Suramar"] = {
222914,
},
["Conversación - Guardia vil de Suramar"] = {
222915,
},
["Conversación - Shivarra de Suramar"] = {
222916,
},
["Conversación - Guarda terrorífico de Suramar"] = {
222917,
},
["Conversación - Señor del Vacío de Suramar"] = {
222918,
},
["Conversación - Observador de Suramar"] = {
222919,
},
["Conversación - Suramar"] = {
222920,
},
["Conjunto de conquista de Tótem de Runa"] = {
222922,
},
["Conjunto de tejeazote"] = {
222923,
},
["Golpe titánico"] = {
222926,
},
["Danza de la muerte"] = {
222928,
222952,
},
["Pesadilla radiante"] = {
222932,
222934,
},
["Congelación apresurada de Hodir"] = {
222933,
},
["Cambio de aires"] = {
222937,
},
["100 p. de maná antiguo"] = {
222942,
},
["300 p. de maná antiguo"] = {
222945,
},
["150 p. de maná antiguo"] = {
222947,
},
["Revis Captain"] = {
222949,
},
["200 p. de maná antiguo"] = {
222950,
},
["Velen y Rakeesh"] = {
222953,
},
["Baliza de telemancia avanzada 1 (Ágora)"] = {
222959,
},
["Conjunto de armadura de acechagigantes"] = {
222960,
},
["Invocar a Belath Hojalba"] = {
222965,
},
["Baliza de telemancia avanzada 2 (Bazar)"] = {
222966,
},
["Teletransporte a: Cámara de Eyir"] = {
222967,
},
["Baliza de telemancia avanzada 3 (Vigilia)"] = {
222968,
},
["Conjunto de armadura de acechadragón"] = {
222969,
},
["Conjunto de asediador"] = {
222970,
},
["Armadura de acechacriptas"] = {
222972,
},
["Conjunto de armadura de acechademonios"] = {
222974,
},
["Activador general 1 de conejo de Thal'kiel"] = {
222975,
},
["Conjunto de armadura de acechador de falla"] = {
222976,
},
["Baliza de telemancia avanzada"] = {
222978,
222982,
223070,
223078,
},
["Conjunto de armadura de acechagronns"] = {
222979,
},
["Conjunto de equipo de batalla de acechacriptas de héroes"] = {
222980,
},
["Conjunto de equipo de batalla de acechador de la Plaga valeroso"] = {
222989,
},
["Conjunto de equipo de batalla de conquista de Brisaveloz"] = {
222990,
},
["Conjunto de persecución de conquista de Brisaveloz"] = {
222991,
},
["Triunfo de la Luz"] = {
222992,
},
["Conjunto de equipo de batalla de cazador de sangre Ahn'Kahar"] = {
222993,
},
["Vientos confluyentes"] = {
222998,
222999,
223000,
},
["Conversación: Gallywix"] = {
223001,
223003,
223004,
223080,
223081,
223083,
223085,
223086,
223087,
223088,
223090,
223092,
223096,
223097,
223099,
223103,
223105,
223106,
223123,
223124,
223125,
223127,
223128,
223129,
},
["Crecimiento lento de loto negro"] = {
223002,
},
["Fatalmente herido"] = {
223008,
},
["Emboscada miserable"] = {
223009,
223013,
223014,
223015,
223020,
223022,
223023,
223024,
223026,
223028,
223029,
},
["Daga de veneno"] = {
223010,
},
["Eructo vil"] = {
223011,
223017,
226976,
248157,
248158,
276316,
276317,
},
["Habitante de las profundidades"] = {
223018,
},
["Llamar crecimiento extraño"] = {
223019,
},
["Bajo el manto de la oscuridad: aceptar misión"] = {
223025,
},
["Zarpa hambrienta"] = {
223027,
},
["Activador de pestilencia"] = {
223032,
},
["Invocar esferas de caos"] = {
223034,
},
["El impostor: El Antiguo Cuartel - Fase personal no compartible"] = {
223035,
},
["Esfera de caos"] = {
223036,
},
["Terror emergente"] = {
223038,
},
["Entrada de jugadores en Claro de la Luna"] = {
223040,
},
["Remanente Arcano de Falanaar"] = {
223041,
241232,
},
["Invocar a Meryl"] = {
223042,
224331,
},
["Comprobar si hay dos Vargoths"] = {
223043,
},
["Bastón de Vargoth activo"] = {
223044,
},
["Marcar a Meryl"] = {
223046,
224337,
},
["Golpe refractor"] = {
223047,
},
["Vargoth y conversación de Vargoth"] = {
223053,
},
["Meryl clonado"] = {
223059,
},
["Susurrar a jugadores"] = {
223063,
},
["Saquea la cala: arqueta despojada"] = {
223095,
},
["Aparición de Meryl"] = {
223102,
},
["Bestiecita fluvial"] = {
223110,
},
["Conejo del Vacío"] = {
223113,
},
["Letargo final"] = {
223121,
},
["Sobrecarga de la Luz"] = {
223126,
},
["Chiribitas"] = {
223131,
384738,
},
["Poderío colosal de Thorim"] = {
223135,
},
["Caricia de madre"] = {
223136,
223137,
},
["Muerte de Señor del Terror"] = {
223141,
},
["Esconder PNJ de 2ª opción"] = {
223142,
},
["Adorno prismático"] = {
223143,
},
["Invocar a Graddoc"] = {
223144,
225442,
225444,
},
["Estado de fatuo del Vacío"] = {
223145,
},
["Posición de introducción de jefe cosmético"] = {
223146,
},
["Inicio de conversación de pisoteo de fruta de Margaux"] = {
223150,
},
["Interrogar a libertino de Stelleris"] = {
223151,
},
["Conjunto de atavío de arcanista"] = {
223156,
},
["Descarga vil cosmética"] = {
223157,
},
["Montar en vehículo de jefe"] = {
223162,
},
["Ofrenda de Argus"] = {
223163,
223164,
223165,
223173,
},
["Sobrecargado de Luz"] = {
223166,
},
["Conjunto de atavío viento abisal"] = {
223168,
},
["El festín de un jarl"] = {
223172,
223174,
},
["Presa legítima"] = {
223176,
},
["Ofrenda de Emeriss"] = {
223178,
},
["Ofrenda de Lethon"] = {
223180,
},
["Ofrenda de Taerar"] = {
223181,
},
["Mella con guja"] = {
223182,
},
["Conjunto de atavío Fuego de Escarcha"] = {
223183,
},
["Cuervo de tormenta"] = {
223184,
223185,
},
["Conjunto de atavío de los Aldor"] = {
223186,
},
["Conjunto de atavío Tirisfal"] = {
223187,
},
["Conjunto de atavío de tempestad"] = {
223188,
},
["Conjunto de Fuego de Escarcha de los héroes"] = {
223189,
},
["Renacer de O'ros"] = {
223190,
},
["Conjunto valeroso del Kirin Tor"] = {
223191,
},
["Conjunto de atavío de conquista de Khadgar"] = {
223192,
},
["Conjunto de atavío de conquista de Caminante del Sol"] = {
223194,
},
["Conjunto de atavío de mago sangriento"] = {
223195,
},
["Aura de Detener tiempo"] = {
223207,
},
["Efecto mortal de O'ros"] = {
223208,
},
["Portal de Suramar 01"] = {
223209,
223229,
},
["Aura de seguimiento de montón de tierra plantado 1"] = {
223211,
},
["Aura de seguimiento de montón de tierra plantado 2"] = {
223212,
},
["Teletransporte a falla"] = {
223216,
223217,
223237,
225811,
247087,
247213,
247232,
247950,
247951,
250466,
251190,
251210,
251213,
251215,
251222,
251226,
251594,
251595,
251674,
251675,
251676,
251677,
251678,
255190,
255214,
255215,
255216,
255217,
255218,
},
["Cervecería"] = {
223218,
},
["Invocar esferas caóticas de la Naturaleza"] = {
223219,
},
["Bendito"] = {
223220,
278680,
},
["Conjunto de armadura de Justiciero"] = {
223231,
},
["Conjunto de armadura de la Sentencia"] = {
223238,
},
["Portal de Suramar 02"] = {
223245,
223257,
},
["Armadura de redención"] = {
223247,
},
["Conjunto de justicar"] = {
223252,
},
["Conjunto de forjacristal"] = {
223255,
},
["Conjunto de Iluminado"] = {
223262,
},
["Conjunto de redención de los héroes"] = {
223263,
},
["Efecto de columna de portal de Suramar"] = {
223264,
225997,
},
["Conjunto de égida valeroso"] = {
223265,
},
["Conjunto de conquista de Turalyon"] = {
223266,
},
["Conjunto de conquista de Liadrin"] = {
223267,
},
["Conjunto de juraluz"] = {
223268,
},
["Dibujo de runas: Arcana 01"] = {
223278,
},
["Dibujo de runas: Arcana 02"] = {
223279,
},
["Dibujo de runas: Arcana 03"] = {
223280,
},
["Dibujo de runas: Arcana 04"] = {
223281,
},
["Dibujo de runas: Fuego 01"] = {
223282,
},
["Dibujo de runas: Fuego 02"] = {
223283,
},
["Dibujo de runas: Fuego 03"] = {
223284,
},
["Dibujo de runas: Fuego 04"] = {
223285,
},
["Dibujo de runas: Escarcha 01"] = {
223286,
},
["Dibujo de runas: Escarcha 02"] = {
223287,
},
["Dibujo de runas: Escarcha 03"] = {
223288,
},
["Dibujo de runas: Escarcha 04"] = {
223289,
},
["Hoja de Corvotenazas"] = {
223290,
},
["¡Arde!"] = {
223299,
},
["Corvo de cangrejo"] = {
223303,
},
["Encontrar hueso"] = {
223305,
},
["Otorgar fe"] = {
223306,
343618,
},
["Raja meteórica"] = {
223312,
359812,
360378,
},
["Portal de Suramar 03"] = {
223313,
223314,
},
["Conoce a los Illidari: Shivarra - Sacrificando a Sevis Llamaviva 03"] = {
223315,
},
["Restos rotos"] = {
223317,
},
["Cuerda del maestro de canes"] = {
223318,
},
["Absorbiendo esencia"] = {
223322,
223451,
404157,
404219,
404221,
},
["Activar pilón de reconocimiento del norte"] = {
223324,
},
["Activar pilón de reconocimiento del oeste"] = {
223325,
},
["Activar pilón de reconocimiento del este"] = {
223326,
},
["Activar pilón de reconocimiento del sur"] = {
223327,
},
["Explosión de guja"] = {
223333,
226670,
240958,
241714,
242780,
244623,
250913,
},
["Actualización del hambre del Caído de la Noche"] = {
223334,
263159,
},
["Invitado de Odyn"] = {
223335,
},
["Cría de murciélago de fuego"] = {
223339,
},
["Muñeco de consumir fruta"] = {
223340,
},
["Caballo de guerra gilneano sañoso"] = {
223341,
},
["Iniciar misión de retorno"] = {
223342,
},
["Fruta en mano"] = {
223343,
},
["Pluma encantada periódica"] = {
223345,
},
["Pluma encantada pasiva"] = {
223346,
},
["Curado"] = {
223347,
},
["Invocar burbuja a Vashj'ir"] = {
223348,
},
["Determinar destino de la burbuja"] = {
223353,
},
["Triciclo de guerra sañoso"] = {
223354,
},
["Bilis rezumante"] = {
223355,
223357,
223361,
223364,
},
["Invocar baliza de Khadgar"] = {
223356,
},
["Corgnelius"] = {
223359,
},
["Zancudo de guerra sañoso"] = {
223363,
},
["Invocar burbuja de Erunak a Vashj'ir"] = {
223369,
},
["Transformación de lente de teletransporte"] = {
223370,
},
["Afinidad abisal"] = {
223371,
223372,
},
["Vómito marino"] = {
223373,
223374,
223391,
223401,
223403,
223404,
},
["Cólera infame"] = {
223381,
},
["Naturaleza caótica"] = {
223386,
223387,
223389,
},
["Salva de cólera aterradora"] = {
223392,
},
["Sangrepétalo corrupto"] = {
223400,
},
["Marcarlo todo"] = {
223405,
},
["Energía de la Pesadilla"] = {
223408,
223410,
223482,
224200,
},
["Bentónico"] = {
223409,
},
["Nexo de teletransporte"] = {
223413,
},
["Aparición sombría de Pesadilla cosmética"] = {
223416,
},
["Invocar espíritu aterrador"] = {
223417,
},
["Bandeja de comilona"] = {
223418,
},
["Carga aterradora"] = {
223419,
223504,
},
["Reguero de sangre"] = {
223426,
223520,
1284567,
},
["Conjunto de vestimentas de profecía"] = {
223436,
},
["Derrumbe de la noche"] = {
223437,
},
["Celebración excesiva"] = {
223439,
},
["Retorno de baliza de telemancia móvil"] = {
223444,
},
["Máscara de fiesta casera"] = {
223446,
},
["Núcleo de depravación"] = {
223447,
223513,
223514,
223515,
223516,
223517,
},
["Conjunto de vestimentas de trascendencia"] = {
223448,
},
["Vestimentas de fe"] = {
223449,
},
["Conversación de Helya - Después de Helheim para guerreros Furia"] = {
223464,
},
["Conjunto de encarnado"] = {
223465,
},
["Conjunto de avatar"] = {
223466,
},
["Conjunto de absolución"] = {
223467,
},
["Conjunto de fe"] = {
223468,
},
["Conjunto de santificación"] = {
223469,
},
["Conjunto de conquista de Velen"] = {
223470,
},
["Conjunto de conquista de Zabra"] = {
223471,
},
["Conjunto de acólito carmesí"] = {
223472,
},
["Presentar respetos"] = {
223475,
472782,
1293465,
1300043,
1300054,
},
["Visión de Atiesh"] = {
223476,
224007,
},
["Conjunto de armadura de Destripador Nocturno"] = {
223477,
},
["Levantar jarra"] = {
223478,
},
["Insultar"] = {
223479,
225659,
1217479,
},
["Conjunto de armadura de Colmillo de Sangre"] = {
223480,
},
["Conjunto de armadura de Segahuesos"] = {
223481,
},
["Conjunto de filo abisal"] = {
223483,
},
["Conjunto de manto de la muerte"] = {
223484,
},
["Conjunto de armadura de destripador"] = {
223485,
},
["Conjunto de equipo de batalla de Segahuesos de los héroes"] = {
223486,
},
["Conjunto de equipo de batalla de hoja de terror valeroso"] = {
223487,
},
["Caído del cielo"] = {
223488,
},
["Tótem caído del cielo"] = {
223491,
223493,
},
["Conjunto de conquista de equipo de batalla de VanCleef"] = {
223492,
},
["Atiesh a Khadgar"] = {
223494,
},
["Conjunto de conquista de equipo de batalla de Garona"] = {
223495,
},
["Conjunto de equipo de batalla de Hoja de las Sombras"] = {
223496,
},
["Arnés de guerra Cuerno del Cielo"] = {
223497,
},
["Arnés de guerra Crin de Río"] = {
223498,
},
["Arnés de guerra Tótem Sangriento"] = {
223499,
},
["Arnés de guerra Monte Alto"] = {
223500,
},
["Invocar grifo de Khadgar"] = {
223501,
},
["Panfleto"] = {
223505,
241997,
},
["Impacto aterrador"] = {
223506,
},
["Ídolo puñobrul"] = {
223507,
223594,
},
["IAAD"] = {
223508,
224003,
},
["Fuego fatuo"] = {
223509,
223510,
276240,
1265882,
},
["Arrastrarse por el lodo"] = {
223511,
},
["Propagar corrupción"] = {
223519,
},
["Ola de depravación"] = {
223521,
},
["Zona de plantas 1 de la sede de druidas despojada"] = {
223523,
},
["Oreth el Vil - Nivel 3"] = {
223524,
},
["Maestro de asedio Aedrin - Nivel 3"] = {
223525,
},
["Guardián Thor'el - Nivel 3"] = {
223526,
},
["Mal'Dreth el Corruptor - Nivel 3"] = {
223527,
},
["Cadraeus - Nivel 3"] = {
223529,
},
["Boticario Faldren - Nivel 3"] = {
223530,
},
["Magister Phaedris - Nivel 3"] = {
223531,
},
["Teniente Strathmar - Nivel 3"] = {
223532,
},
["Hertha Grimdottir - Nivel 3"] = {
223533,
},
["Shal'an - Nivel 3"] = {
223534,
},
["Pesadilla en propagación"] = {
223541,
},
["Zona de plantas 2 de la sede de druidas despojada"] = {
223542,
},
["Furia de los vrykuls"] = {
223543,
},
["Conjunto de vestiduras Corazón Oscuro"] = {
223544,
},
["Hora del día del Torreón Grajo Negro"] = {
223545,
},
["Conjunto de vestiduras de la Némesis"] = {
223546,
},
["Conjunto de ropajes de clamacondenas"] = {
223547,
},
["Vestiduras corazón de peste"] = {
223548,
},
["Lanzar llama de arco"] = {
223549,
223556,
},
["Conjunto de vestiduras de corazón del Vacío"] = {
223550,
},
["Conjunto de vestiduras de corruptor"] = {
223551,
},
["Conjunto de vestiduras maléficas"] = {
223552,
},
["Conjunto de corazón de peste los héroes"] = {
223553,
},
["Conjunto de libramorte valeroso"] = {
223554,
},
["Conjunto de atavío de conquista de Kel'Thuzad"] = {
223555,
},
["Conjunto de atavío de conquista de Gul'dan"] = {
223558,
},
["Conjunto de atavío del aquelarre oscuro"] = {
223560,
},
["Liberar a Kayn y a Altruis: nuevo"] = {
223563,
},
["Cielo que cae"] = {
223567,
223568,
223597,
},
["Crear frasco de llama de arco"] = {
223570,
},
["Bayas espirituales"] = {
223573,
},
["Elekk de guerra sañoso"] = {
223578,
279150,
279155,
},
["Finna, falange personal"] = {
223580,
},
["Champiñón creciente"] = {
223581,
},
["Finna invocada recientemente"] = {
223583,
},
["Explosión mística"] = {
223585,
223588,
1278011,
1278012,
},
["Caída oscura"] = {
223589,
223590,
223596,
},
["Fruta solar"] = {
223595,
},
["Filamentos de maná"] = {
223598,
},
["Presencia marchita"] = {
223599,
223632,
},
["Bayas oníricas"] = {
223602,
},
["Introducir libro: kóbold A"] = {
223604,
},
["Introducir libro: kóbold B"] = {
223605,
},
["Introducir libro: kóbold C"] = {
223606,
},
["Introducir libro: skrog A"] = {
223607,
},
["Introducir libro: skrog B"] = {
223608,
},
["Introducir libro: skrog C"] = {
223609,
},
["Introducir libro: dragón A"] = {
223610,
},
["Introducir libro: dragón B"] = {
223611,
},
["Introducir libro: dragón C"] = {
223612,
},
["Descargas de cambio nocturno"] = {
223623,
223624,
223627,
223628,
223634,
223646,
223708,
},
["Escudo de la Legión"] = {
223626,
227142,
},
["Efecto de aparición de ensamblaje Arcano"] = {
223629,
},
["Lanzar nenúfar hipnótico"] = {
223631,
},
["Golpe baboso"] = {
223633,
},
["Visión de colisión de objeto vinculado a la Luz"] = {
223638,
},
["Propagador vil de bolsillo"] = {
223639,
},
["Pegote de energía vil"] = {
223640,
223642,
223644,
223645,
},
["Ráfaga mortificadora"] = {
223647,
223650,
},
["Carga rezumante"] = {
223655,
223668,
223671,
223674,
234585,
},
["Encallar"] = {
223656,
223663,
},
["Detener a Gul'dan: aceptar misión"] = {
223661,
},
["Sin marcharse"] = {
223664,
},
["Gafas de espionaje elegantes"] = {
223665,
},
["Talloespino"] = {
223667,
},
["Lanzamiento inverso: mostrar"] = {
223672,
},
["Flor de la Arboleda de los Sueños perfecta"] = {
223676,
},
["75 p. de maná antiguo"] = {
223677,
},
["Una estrella fugaz"] = {
223679,
223694,
},
["Cancelar Cólera Sagrada"] = {
223683,
},
["Cancelar barra Arcana"] = {
223684,
},
["Energía nochestable"] = {
223685,
223686,
223688,
223689,
},
["Demencia súbita"] = {
223687,
},
["Una estrella fugaz para Dan"] = {
223690,
},
["Caos verdadero"] = {
223693,
},
["Marcar ciudadanos del puerto"] = {
223696,
},
["Existencia marchita"] = {
223698,
223702,
},
["Conjunto de equipo de batalla de poderío"] = {
223700,
},
["Cuchilla espantosa"] = {
223704,
324323,
},
["Conjunto de equipo de batalla de la cólera"] = {
223705,
},
["Fragmento de maná inestable"] = {
223707,
},
["Conjunto de equipo de batalla de conquistador"] = {
223709,
},
["Babosa explosiva"] = {
223710,
223712,
223714,
223716,
223718,
},
["Equipo de batalla acorator"] = {
223711,
},
["Más... ¡MÁS, MÁS, MÁS!"] = {
223715,
223723,
223725,
223737,
},
["Conjunto de armadura de belisario"] = {
223717,
},
["Estado de muerte cosmética"] = {
223721,
},
["Polen de flor solar"] = {
223722,
},
["Rugido retumbante"] = {
223730,
1283721,
1290552,
1290558,
},
["Machaque de rama"] = {
223731,
},
["Rama antigua"] = {
223733,
},
["Cosmético - Llevando cesta 1"] = {
223738,
},
["Conjunto de armadura de destructor"] = {
223739,
},
["Aumentar daño"] = {
223740,
},
["Cosmético - Llevando cesta 2"] = {
223741,
},
["Conjunto de embate"] = {
223743,
},
["Invocar arrastrapiés Marchito"] = {
223744,
},
["Conjunto de acorator de Héroes"] = {
223746,
},
["Conjunto de rompedor de asedio valeroso"] = {
223749,
},
["Conjunto de conquista de Wrynn"] = {
223752,
},
["Blasón de heroísmo"] = {
223753,
223756,
},
["Blasón de matanza"] = {
223754,
223757,
},
["Blasón de devastación"] = {
223755,
223758,
},
["Conjunto de conquista de Grito Infernal"] = {
223759,
},
["Conjunto de señor Ymirjar"] = {
223760,
},
["Daño aumentado"] = {
223761,
},
["Subida 2.0 [Todos] - Comprobar mascota"] = {
223763,
},
["Conjunto de vestimentas Enigma"] = {
223765,
},
["Subida 2.0 [Todos] - Comprobar veneno"] = {
223767,
},
["Lanzar caca"] = {
223769,
},
["Conjunto de equipo de batalla del Vengador"] = {
223770,
},
["Conjunto de prendas del oráculo"] = {
223771,
},
["Abrazo de mortífero"] = {
223772,
},
["En un libro"] = {
223773,
223774,
},
["Detonación de trampa Arcana"] = {
223786,
232990,
235918,
},
["Pensamientos oscuros"] = {
223802,
223994,
1240388,
},
["Ataques de la Legión"] = {
223803,
224043,
},
["Fallas dimensionales avanzadas"] = {
223805,
223806,
223807,
223808,
223809,
223810,
223811,
223812,
},
["Crédito de misión: Ataques de la Legión"] = {
223813,
},
["Extractor de madera mecanizado"] = {
223814,
},
["Propósito divino"] = {
223817,
223819,
408458,
408459,
},
["Zorro manso"] = {
223825,
},
["Rama del Arcan'dor"] = {
223826,
223827,
223845,
223871,
},
["Misión de rastreo - Teletransporte a Tormenheim"] = {
223834,
},
["Misión de rastreo - Teletransporte a Azsuna"] = {
223835,
},
["Misión de rastreo - Teletransporte a Val'sharah"] = {
223836,
},
["Misión de rastreo - Teletransporte a Suramar"] = {
223837,
},
["Teletransporte a Karazhan"] = {
223838,
},
["Roca mascota"] = {
223839,
},
["Toxina atrayente"] = {
223843,
223873,
},
["Proyecto de arqueología"] = {
223844,
223846,
223848,
223849,
223850,
223851,
223852,
223853,
223854,
223855,
223856,
223857,
223858,
},
["Marchito embelesado avanzado"] = {
223847,
},
["Temporizador de aura de guardián Marchito avanzado"] = {
223862,
},
["Azuregos invocado"] = {
223863,
},
["Azuregos invocado cancelado"] = {
223864,
},
["Misiles piroarcanos"] = {
223866,
223869,
},
["Aura cosmética de invocar acechador"] = {
223870,
},
["Llamar a asesinos"] = {
223874,
223924,
223925,
223926,
},
["Convertir a aliado"] = {
223892,
223943,
},
["Rendirse a la oscuridad"] = {
223898,
1259090,
1259091,
},
["Apariencia ilusoria"] = {
223901,
223931,
},
["Canal de Azuregos"] = {
223908,
},
["Mente frágil"] = {
223915,
},
["Aura deambulante de Cráneo del Man'ari"] = {
223917,
},
["Tótem corrupto"] = {
223918,
},
["Ritual de fatalidad"] = {
223922,
224235,
224677,
227892,
342601,
342607,
342609,
1223521,
1224070,
1273004,
},
["Nova retorcida"] = {
223923,
},
["Luz de cueva"] = {
223928,
228548,
228557,
1301271,
1301279,
1303724,
1315029,
1315030,
1315031,
},
["Disolución de alma"] = {
223932,
},
["Lealtades vacilantes"] = {
223934,
},
["Aliado de la oscuridad"] = {
223935,
},
["Songs of the Horde"] = {
223937,
223940,
},
["Songs of the Alliance"] = {
223938,
223941,
},
["Bocanegra sostiene el Corazón de la Luz"] = {
223942,
},
["Cosmético de Trilliax muerto"] = {
223945,
},
["Golpe a la yugular"] = {
223948,
},
["Consumición de alma"] = {
223949,
},
["Erupción de lodo"] = {
223955,
223958,
},
["Vitriolo liberado"] = {
223957,
},
["Volar a Acherus"] = {
223962,
},
["Oscuridad corruptora"] = {
223965,
223966,
},
["Carga del cazador"] = {
223971,
247145,
},
["Mirada de los malditos"] = {
223974,
},
["Cosmético - Leyendo libro"] = {
223977,
1224600,
},
["Conjunto de vástagos de la Plaga de Héroes"] = {
223981,
},
["Conjunto de runaoscura valeroso"] = {
223982,
},
["Conjunto de conquista de Thassarian"] = {
223983,
},
["Conjunto de conquista de Koltira"] = {
223984,
},
["Conjunto de Señor de la Plaga"] = {
223986,
},
["Conjunto de placas de magma"] = {
223988,
},
["Conjunto de placamuerte de elementium"] = {
223989,
},
["Conjunto de placas óseas necróticas"] = {
223990,
},
["Amenaza 1 - 15 m"] = {
223991,
},
["Conjunto de la catacumba perdida"] = {
223992,
},
["Conjunto de las fauces absorbentes"] = {
223993,
},
["Conjunto de pavor ciclópeo"] = {
223995,
},
["Aumento profanado"] = {
224001,
284307,
},
["Conversación: Misión completada"] = {
224002,
231268,
},
["Amenaza 1 - 40 m"] = {
224006,
},
["Conjunto de la Grulla Roja"] = {
224011,
},
["Conjunto del talismán de fuego"] = {
224012,
},
["Invocación de trotasoles"] = {
224013,
},
["Conjunto de los siete sellos sagrados"] = {
224014,
},
["Animkit - Arrodillarse y acariciar"] = {
224016,
},
["Conjunto de la mirada sombría"] = {
224017,
},
["Ojo del huracán"] = {
224019,
248142,
248145,
},
["Nivel de cazador de demonios 19"] = {
224022,
},
["Virinya desbloqueada"] = {
224027,
225693,
},
["Activador de aparición de beneficio de tempomante Virinya"] = {
224029,
},
["Gracia de tempomante"] = {
224030,
},
["100% de reducción de daño"] = {
224031,
},
["Temporizador de transformación"] = {
224032,
},
["Haz ultraoscuro"] = {
224039,
224040,
},
["Puños viles"] = {
224041,
224042,
},
["Ovin desbloqueado"] = {
224045,
225696,
},
["Activador de aparición de beneficio de tejedor de fuego Ovin"] = {
224046,
},
["Furia del tejedor de fuego"] = {
224047,
},
["Pimpollo"] = {
224050,
},
["Sumersión de Krosus"] = {
224051,
},
["Cosmético - Luz de cueva de celadora (escala x0.15)"] = {
224052,
},
["Cosmetic - Warden Orange Cave Light (Scale x0.50)"] = {
224054,
},
["Explosión de sangre"] = {
224056,
465871,
},
["Estampida de demosaurio"] = {
224059,
224060,
224061,
},
["Despojar cadáver"] = {
224063,
},
["Estela de sangre"] = {
224067,
224069,
224070,
249259,
249263,
249264,
},
["Rompemundos valeroso"] = {
224068,
},
["Luz de vela"] = {
224071,
431200,
441994,
449487,
464059,
1266684,
},
["Mordedura de demosaurio"] = {
224073,
224074,
},
["Correa de choque de demosaurio"] = {
224076,
224078,
},
["Eliminar bicho"] = {
224083,
},
["Exterminar bicho"] = {
224084,
},
["Narcolepsia"] = {
224091,
249257,
},
["Objeto vinculado a la Luz localizado"] = {
224097,
},
["Cuerpo y alma"] = {
224098,
441470,
},
["Poder de los jinetes"] = {
224099,
224100,
224101,
224104,
},
["Velen acaba con Rakeesh"] = {
224102,
},
["Claridad de visión"] = {
224106,
},
["Fase personal de desaparición instantánea - Brujo - Castel Darrow"] = {
224110,
},
["Salchicha pinchada en un palo"] = {
224113,
369912,
},
["Aura de armar Ráfaga de relámpagos"] = {
224117,
},
["Control de Ráfaga de relámpagos"] = {
224118,
},
["Aliento Ley"] = {
224120,
},
["Aura de Ráfaga de relámpagos"] = {
224121,
},
["Marca de la cierva"] = {
224123,
},
["Curando cosmético"] = {
224124,
},
["Ventaja helada"] = {
224126,
247240,
},
["Oleada crepitante"] = {
224127,
},
["Ráfaga roja"] = {
224129,
},
["Resguardos, sigilos y el camino de los Nocheterna"] = {
224130,
},
["Riego cosmético"] = {
224131,
},
["Ataduras rúnicas retorcidas"] = {
224132,
},
["Aura feral"] = {
224134,
224581,
224587,
224597,
224628,
224636,
},
["Nieblas fluyentes"] = {
224141,
224142,
},
["Caza presta"] = {
224143,
},
["Arcanum de la Fuente de la Noche"] = {
224146,
224147,
},
["Ardid de Jacin"] = {
224148,
224149,
},
["Juramento del traidor"] = {
224150,
224151,
},
["Fase personal de desaparición instantánea - Mago Escarcha"] = {
224152,
},
["Otorgar ruta de vuelo"] = {
224156,
},
["Absorbiendo poder"] = {
224159,
224360,
},
["Sable de maná curioso desbloqueado"] = {
224163,
225698,
},
["Pujanza de ettin"] = {
224164,
224165,
224167,
},
["Marcar palanquín"] = {
224168,
},
["Infusión del Maestro de caza"] = {
224169,
224170,
224172,
224173,
},
["Desbocado"] = {
224176,
},
["Fase personal de desaparición instantánea - Paladín Sagrado"] = {
224180,
},
["Machaque estelar"] = {
224181,
224194,
},
["Iniciar misión - Un enemigo olvidado"] = {
224183,
224220,
},
["Iniciar misión - Los ojos del dragón"] = {
224184,
224221,
},
["Refuerzo de personaje con misión de Gelidar"] = {
224185,
},
["Camino de distorsión"] = {
224186,
224187,
},
["Maestría de líneas Ley"] = {
224189,
224565,
},
["Supresión de aparición de envío de tropas"] = {
224190,
},
["Iniciador de Legado de Cresta Cuervo"] = {
224191,
},
["Polilla"] = {
224192,
},
["Dragón nimbo"] = {
224195,
},
["Medusa"] = {
224198,
271669,
299587,
299613,
1272858,
1302962,
},
["Devastación Ley"] = {
224199,
},
["Gatito de maná"] = {
224202,
261366,
261367,
261368,
261369,
},
["Espíritu del Camino del Sueño"] = {
224203,
224207,
},
["Destrozo arqueado"] = {
224205,
},
["Pez"] = {
224208,
443066,
},
["Bendición de incineración"] = {
224210,
},
["Iniciar misión - Aprovechar el fuego sagrado"] = {
224212,
},
["Iniciar misión - Sentencia de liberación"] = {
224213,
},
["Iniciar misión - La Cámara del Nexo"] = {
224215,
224224,
},
["Iniciar misión - Emplear lo Arcano"] = {
224222,
},
["Iniciar misión - Arcano desatado"] = {
224223,
},
["Bendición de la montaña"] = {
224226,
},
["Bendición de presteza"] = {
224228,
},
["Decidir destino"] = {
224229,
},
["Lanzamiento de Talfurion"] = {
224231,
},
["Desventurado"] = {
224234,
},
["Aura de seguimiento de minijuego de viñedo"] = {
224237,
},
["Eliminar acumulación de aura de seguimiento de minijuego de viñedo"] = {
224238,
},
["Grietas de las Sombras"] = {
224241,
},
["Regresar al Martillo Vil: Asha Cantocorvino 02 - Invocar"] = {
224244,
},
["Rastrear al enemigo A"] = {
224245,
},
["Pozo de arco"] = {
224246,
},
["Invocar a Danica la Recolectora"] = {
224250,
},
["Rastrear al enemigo B"] = {
224251,
},
["Rastrear al enemigo C"] = {
224252,
},
["Cosmético: impacto de Tromba Arcana"] = {
224254,
},
["Regresar al Martillo Vil: aceptar misión 01"] = {
224255,
},
["Activación de gólem"] = {
224256,
},
["Disparo de disco"] = {
224265,
},
["Sanación lenta"] = {
224267,
},
["Semilla del Vacío"] = {
224268,
224269,
276297,
},
["Celestial"] = {
224270,
224271,
224272,
},
["Teletransporte a: Crisol Lunar"] = {
224273,
},
["Demonios de las Sombras"] = {
224277,
},
["Regresar a la Cámara de las Sombras: Valeera Sanguinar 02 - Invocar"] = {
224286,
},
["Regresar a la Cámara de las Sombras: aceptar misión 01"] = {
224288,
},
["Energía nocturna"] = {
224299,
224303,
},
["Owen Test"] = {
224300,
},
["Florecimiento solar"] = {
224301,
},
["Crear objeto - Pellejo pestilente de Nythendra"] = {
224308,
233902,
},
["Tótem inacabado"] = {
224309,
228494,
},
["Ruta de transporte"] = {
224318,
308187,
323773,
},
["Invocaciones de diablillos"] = {
224319,
235119,
},
["¡Embate con escudo!"] = {
224324,
},
["Invocar acólito"] = {
224338,
},
["Invocar sacerdote encapuchado"] = {
224339,
},
["Solemnidad"] = {
224346,
224347,
},
["Potenciar a Vigía del ocaso"] = {
224348,
},
["Alerta de facultad de mayordomo esbirro 02"] = {
224355,
},
["Cancelar noches"] = {
224357,
},
["Haz de Chronos"] = {
224359,
224366,
224383,
},
["Polimorfia inconcebiblemente volátil"] = {
224362,
},
["Fase personal de precarga de apariencia en JcE"] = {
224367,
},
["Fase personal de desaparición instantánea de apariencia en JcE"] = {
224368,
},
["Descarga luminosa"] = {
224378,
},
["Urna funeraria encantada"] = {
224379,
},
["Notas de investigación de Krytos"] = {
224380,
},
["Cristal de línea Ley volátil"] = {
224381,
},
["Piedra infinita"] = {
224382,
},
["Alerta de facultad maníaca de esbirro 01"] = {
224386,
},
["Golpe estelar"] = {
224387,
225374,
},
["Aura de calor fulgurante"] = {
224388,
224389,
},
["Bomba de arco"] = {
224390,
224394,
},
["Apariencia de Ulthalesh"] = {
224395,
224396,
224405,
224651,
224652,
224653,
228646,
},
["Elekk de peluche de recuerdo"] = {
224397,
},
["Recoger elekk"] = {
224398,
},
["Conversación: PRUEBA"] = {
224400,
},
["Raptor de peluche de recuerdo"] = {
224401,
},
["Recoger raptor"] = {
224402,
},
["Escriba de la corte"] = {
224403,
},
["Benefíciame - Camino de distorsión"] = {
224404,
},
["Sopa de fideos remapiés"] = {
224406,
},
["Gamalost a la parrilla y sopa de La Arquería"] = {
224407,
},
["Palitos de pescado"] = {
224408,
},
["Almizco picado envuelto en maíz"] = {
224409,
},
["Levadura de vinatero y tostada con pasta especiada"] = {
224410,
},
["Porción individual de pan frito redondo con queso"] = {
224411,
},
["Comida de demosaurio"] = {
224412,
},
["Haz de canalización invisible"] = {
224413,
390451,
423227,
},
["Benefíciame - Maestría de líneas Ley 01"] = {
224414,
},
["Benefíciame - Maestría de líneas Ley 02"] = {
224415,
},
["Benefíciame - Maestría de líneas Ley 03"] = {
224416,
},
["Benefíciame - Maestría de líneas Ley 04"] = {
224417,
},
["Benefíciame - Maestría de líneas Ley 05"] = {
224418,
},
["Benefíciame - Maestría de líneas Ley 06"] = {
224419,
},
["Benefíciame - Maestría de líneas Ley 07"] = {
224420,
},
["Benefíciame - Maestría de líneas Ley 08"] = {
224421,
},
["Suprimir runas vantus"] = {
224422,
},
["Hacha antigua"] = {
224426,
224427,
},
["Espada antigua"] = {
224428,
},
["Arcarráfaga"] = {
224436,
},
["Bucle en pie de uso cosmético"] = {
224439,
},
["Cambiar de facción"] = {
224443,
},
["Parasitación"] = {
224447,
255725,
},
["Escupir veneno"] = {
224464,
224465,
1303375,
1303376,
},
["Aura de energía"] = {
224470,
},
["Estado de aura de energía 02"] = {
224472,
},
["Pellejo Venenoso"] = {
224481,
},
["Invertir heridas"] = {
224488,
},
["Brebaje añejo para botas de piedra ígnea"] = {
224489,
},
["Explosión deformada"] = {
224515,
},
["Teletransporte fuera del Lago Conquista del Invierno"] = {
224517,
},
["Ataque con guja"] = {
224518,
},
["Teletransporte - AUS"] = {
224520,
},
["Furia de la sombra"] = {
224529,
224530,
1269653,
},
["1 p. de maná antiguo"] = {
224531,
224533,
},
["3 p. de maná antiguo"] = {
224534,
},
["5 p. de maná antiguo"] = {
224535,
},
["Azotador de la Pesadilla"] = {
224536,
},
["Crear armamento"] = {
224540,
},
["Marcar defensores de la Horda de Hierro"] = {
224545,
},
["Conversación de huargen"] = {
224546,
},
["Hambre de Zevrim"] = {
224550,
},
["Poza gélida"] = {
224558,
224559,
},
["Marca celestial"] = {
224560,
224561,
},
["Potenciar vermis de maná"] = {
224562,
},
["Arma coronada de llamas"] = {
224567,
224569,
260062,
260064,
},
["Contención masiva"] = {
224568,
},
["Aviso de calentamiento"] = {
224592,
},
["Carrerilla vil"] = {
224596,
224600,
},
["Guja de guerra I"] = {
224622,
},
["Guja de guerra D"] = {
224623,
},
["Pisotón agitador"] = {
224646,
},
["Actualizar títulos"] = {
224648,
},
["Astrólogo Nocheterna observa planetas"] = {
224655,
},
["Misil de fuego vil"] = {
224656,
384657,
},
["Llamada de la progenie"] = {
224659,
224661,
225227,
438877,
438879,
438883,
},
["Veneno de arañita sañosa"] = {
224662,
224663,
},
["Teletransporte a: Falanaar"] = {
224669,
},
["Teletransporte a: El Creciente Menguante"] = {
224670,
228971,
},
["Teletransporte a: Viñedos Crepusculares"] = {
224674,
},
["Marcar a Ranzana"] = {
224676,
},
["Energía vil condensada"] = {
224679,
},
["Cosmético - Aturdir (Permanente - Solo remolino de cabeza, unido a la cabeza)"] = {
224686,
},
["Proyectil del cielo"] = {
224689,
224694,
},
["Ráfaga azul"] = {
224690,
},
["Ráfaga verde"] = {
224691,
},
["Tajo flechado"] = {
224698,
},
["Fuente de lava"] = {
224702,
},
["Juicio sumario"] = {
224704,
},
["Lanzar restos de naufragio"] = {
224707,
224708,
224709,
},
["Ráfaga de fuente de lava"] = {
224710,
},
["Cocinar los libros"] = {
224716,
},
["Guadaña giratoria"] = {
224718,
},
["Verdugo fantasma"] = {
224725,
224727,
224728,
},
["Drenar tiempo"] = {
224731,
},
["Carga de caballería"] = {
224732,
},
["Hojas de llama vil"] = {
224734,
},
["Encantar: viento"] = {
224739,
},
["Encantar: llamas"] = {
224741,
},
["Crédito de sobornar a Arluin/gasto de maná 2"] = {
224742,
},
["Analizar"] = {
224743,
261376,
261377,
329904,
370874,
},
["Libros vivientes"] = {
224745,
224746,
},
["Huesos desgarradores"] = {
224751,
224752,
},
["¡El mar!"] = {
224753,
},
["Ave rapaz"] = {
224764,
224765,
},
["Guarda de la Primera Arcanista"] = {
224772,
},
["Llamada del verdugo"] = {
224776,
224778,
224779,
},
["Marcar esqueleto"] = {
224780,
},
["+15 en pesca"] = {
224781,
},
["Disparo oscuro"] = {
224782,
},
["Marcha de Kalecgos"] = {
224784,
},
["Visión de Daglop en montura"] = {
224785,
},
["Antárbol de la Pesadilla"] = {
224786,
},
["Tiempo de reutilización de aura: interrogado"] = {
224789,
},
["Tratado sobre Verdad"] = {
224791,
},
["Brillo Arcano"] = {
224792,
},
["Estasis de Corazón de la Luz"] = {
224793,
224802,
},
["Rastro de lodo"] = {
224794,
224798,
224799,
},
["Golpe astral"] = {
224795,
},
["Cría celestial pasiva"] = {
224796,
},
["Cría celestial periódica"] = {
224797,
},
["Aliento astral"] = {
224801,
374361,
387401,
454361,
},
["Visión de cría celestial"] = {
224808,
},
["¡Por la Horda!"] = {
224811,
251500,
261586,
264299,
289061,
425747,
472305,
},
["Montón de trozos y huesos - Construir aberración"] = {
224813,
},
["Cosmético - Nocheterna leyendo libro"] = {
224814,
},
["Pisotón enfurecido"] = {
224817,
299434,
299806,
299807,
440448,
},
["Desagüe de pozo"] = {
224820,
},
["Pista de cristal fase 1"] = {
224822,
},
["Añubloexplosión"] = {
224823,
1254552,
},
["Campo de contención"] = {
224825,
224829,
332452,
347254,
366171,
366173,
366179,
373780,
373781,
373783,
373968,
},
["Invocar tierra"] = {
224826,
},
["Benefíciame - Guarda de la Primera Arcanista"] = {
224828,
},
["Ritual del verdugo"] = {
224834,
224835,
224844,
},
["Portal: Salón del Guardián (teletransporte)"] = {
224836,
},
["Faja de protoescama prístina"] = {
224837,
224852,
},
["Visión de orbe de maná"] = {
224840,
},
["Gracia del mar"] = {
224841,
},
["Encarcelamiento abisal"] = {
224851,
224853,
224855,
224872,
224884,
224887,
224892,
},
["Transformación de raptor elemental"] = {
224854,
428470,
},
["Estado de visión de fantasmal sombrío, azul"] = {
224864,
264067,
283907,
294848,
},
["Teletransporte a: Dalaran - Islas Abruptas"] = {
224869,
},
["Portal: Dalaran - Islas Abruptas"] = {
224871,
224873,
},
["Radiancia de la Luz"] = {
224874,
},
["Crédito - Esencia del verdugo"] = {
224875,
},
["Teletransporte a:Un'goro"] = {
224877,
},
["Teletransporte a Cima del Trueno"] = {
224878,
291609,
},
["Teletransporte a Camino del Sueño Esmeralda"] = {
224879,
294044,
},
["Teletransporte a Colinas Pardas"] = {
224880,
},
["Luminosidad sobrecogedora"] = {
224882,
},
["Misil de canalización Arcana"] = {
224885,
},
["Poderío de Trol'kalar"] = {
224886,
},
["Cuchilla de Trol'kalar"] = {
224888,
},
["Teletransporte desde Un'goro"] = {
224889,
225589,
},
["Destrozar prisión vil"] = {
224890,
},
["Teletransporte desde Cima del Trueno"] = {
224891,
},
["Teletransporte desde Camino del Sueño Esmeralda"] = {
224893,
},
["Teletransporte desde Colinas Pardas"] = {
224894,
},
["Grito de introducción de Azgalor"] = {
224899,
},
["Conversación tierras de Azgalor"] = {
224906,
},
["Enjambre de meteorito vil"] = {
224908,
224912,
224913,
},
["Conversación de combate de Azgalor"] = {
224909,
},
["Conversación de Azgalor 25%"] = {
224910,
},
["Conversación de muerte de Azgalor"] = {
224911,
},
["Hacer cola para Ciudad Amurallada"] = {
224915,
},
["Hacer cola para Sagrario Arcano"] = {
224916,
},
["Hacer cola para Ascenso del Imperador"] = {
224917,
},
["Hacer cola para Rescoldos"] = {
224918,
},
["Hacer cola para Forja Negra"] = {
224919,
},
["Hacer cola para Galería de Hierro"] = {
224920,
},
["Hacer cola para Crisol de Puño Negro"] = {
224921,
},
["Hacer cola para Brecha Infernal"] = {
224922,
},
["Hacer cola para Cámaras de Sangre"] = {
224923,
},
["Hacer cola para Bastión de las Sombras"] = {
224924,
},
["Hacer cola para Auge del Destructor"] = {
224925,
},
["Hacer cola para La Puerta Negra"] = {
224926,
},
["Invocar chamán del Anillo de la Tierra"] = {
224927,
},
["Invocar rebanacabezas Lanza Negra"] = {
224928,
},
["Il'gynoth Knockback Trigger"] = {
224929,
},
["Il'gynoth Knockback"] = {
224930,
},
["Invocar a Illidan"] = {
224931,
224932,
226792,
},
["Montar en dorsocoral"] = {
224935,
},
["Cristal de poder corrupto"] = {
224936,
},
["Pesadilla temida"] = {
224937,
},
["Peor pesadilla"] = {
224938,
},
["Pesadilla encarnada"] = {
224939,
},
["CAMBIAR LOCALIZACIÓN DE MUNDO FINAL A 1220 Teletransporte desde Legado de Cresta Cuervo"] = {
224940,
},
["En la Puerta de la Muerte"] = {
224941,
},
["Voluntad de la Legión"] = {
224944,
},
["Conversación en parte inferior del acantilado"] = {
224945,
},
["Avanzar a la conversación de Sylvanas"] = {
224946,
},
["Conversación de llegada a portal"] = {
224948,
},
["Conversación de pista de cristal de Thrall"] = {
224950,
},
["Invocar valientes de Cima del Trueno"] = {
224952,
},
["Invocar forestales oscuros"] = {
224954,
},
["Cañones de Fuego Infernal periódico 1"] = {
224956,
},
["Abismo infinito"] = {
224974,
224975,
224976,
224978,
274928,
274929,
274932,
},
["Gujas"] = {
224980,
225197,
289465,
},
["Eco de Falanaar"] = {
224986,
224987,
224989,
},
["Proyección de una futura fal'dorei"] = {
224992,
},
["Hacer cola para gesta de La Arquería"] = {
224994,
},
["Supresión oscura"] = {
224995,
440800,
440801,
454762,
457818,
458117,
458183,
},
["Fase 3: escena hecha"] = {
224996,
},
["Fase 3: escena"] = {
224998,
},
["Potenciación de Iridi"] = {
224999,
},
["Lanzamiento de araña"] = {
225000,
452227,
},
["Araña"] = {
225002,
225007,
225008,
225009,
225010,
225011,
225012,
225013,
225014,
225251,
},
["Bajo cubierta"] = {
225004,
},
["Aura de Aluneth hostil"] = {
225015,
},
["Vuelo a la Arboleda de los Sueños"] = {
225016,
},
["¡Arañas!"] = {
225017,
329177,
},
["Energía ardiente"] = {
225019,
},
["Cristales de vinculación de Aegwynn"] = {
225020,
225027,
225028,
225030,
},
["Ver lo que quieres ver"] = {
225021,
},
["Electrocutar bichos"] = {
225022,
225024,
},
["Colocar pergamino antiguo de Meitre"] = {
225023,
225025,
225026,
},
["Invocar a Verstok"] = {
225029,
},
["Caparazón viviente"] = {
225033,
},
["Mantener invocación: Iadreth"] = {
225034,
},
["Aegisjalmur, los guardabrazos del sobrecogimiento"] = {
225036,
225056,
},
["Mancha de la Pesadilla"] = {
225048,
},
["Sentidos concentrados"] = {
225049,
225051,
},
["Podar"] = {
225052,
},
["Arbolexplosión"] = {
225058,
},
["Armadura aumentada"] = {
225059,
225060,
},
["Campeón: Marin Tragonublo"] = {
225061,
},
["Tormentárbol 1"] = {
225063,
},
["Tormentárbol 2"] = {
225064,
},
["Tormentárbol 3"] = {
225065,
},
["Aplicar auras de Tormentárbol"] = {
225066,
},
["Veneno corruptor"] = {
225067,
},
["Imbuir con esencia vital"] = {
225068,
},
["Conversación de Krosus 75%"] = {
225069,
},
["Conversación de Krosus 50%"] = {
225070,
},
["Conversación de Krosus 25%"] = {
225071,
},
["Gesta de calentamiento de adquisición de guerrero Protección"] = {
225072,
},
["Raíces arrasadoras"] = {
225073,
},
["Bloquear interfaz del jugador"] = {
225074,
},
["Mente en blanco"] = {
225076,
},
["Campeón: Almirante de la flota Tethys"] = {
225077,
},
["Lluvia de mugre"] = {
225079,
225081,
},
["Gesta de calentamiento de adquisición de guerrero Armas"] = {
225086,
},
["Campeón: Lord Ravenholdt"] = {
225088,
},
["Aura: Hodir sube 1"] = {
225090,
},
["Abrazo de los Aspectos"] = {
225092,
},
["Portal: Salir de Ulduar (teletransporte)"] = {
225097,
},
["Zona grande de activación de agro de la Horda"] = {
225098,
},
["Zona grande de activación de agro de la Alianza"] = {
225099,
},
["Estación de carga"] = {
225100,
},
["Teletransporte vil"] = {
225103,
},
["Liberación Arcana"] = {
225105,
225583,
},
["Conversación de muerte de Krosus"] = {
225106,
},
["Despejar misión"] = {
225108,
225113,
233096,
378000,
409235,
1234949,
1248080,
},
["Conversación del abismo fase 5"] = {
225109,
},
["Conversación de Tyrande"] = {
225111,
},
["Catapultarse a Val'sharah"] = {
225114,
225115,
},
["Asalto Arcano"] = {
225119,
},
["Ola de choque cristalina"] = {
225123,
225716,
1224414,
1226823,
1233411,
1233416,
1243721,
1279371,
},
["Acelerando"] = {
225125,
225719,
278253,
},
["¡Pastel delicioso!"] = {
225126,
225723,
231290,
},
["Flagelo Arcano"] = {
225127,
225721,
385343,
},
["Tranquilidad de la Fuente de la Noche"] = {
225128,
225724,
225725,
229670,
},
["Triunvirato"] = {
225129,
},
["Constelaciones"] = {
225136,
},
["Puerta estelar"] = {
225137,
},
["Presciencia"] = {
225139,
409311,
410089,
},
["Contrato infernal"] = {
225140,
},
["Ira vil enloquecida"] = {
225141,
225777,
},
["Pacto nefario"] = {
225142,
225774,
},
["Entrar a la Costa Abrupta: Horda"] = {
225143,
},
["Entrar a la Costa Abrupta"] = {
225144,
},
["Escena de introducción"] = {
225150,
228719,
236522,
238486,
240155,
},
["Ver lo que no quieres ver"] = {
225151,
},
["A por todas: Teletransporte de Oculeth"] = {
225154,
},
["Trampa para dedos de Frizzo"] = {
225155,
281262,
},
["Aceptar misión: A por todas"] = {
225159,
},
["Catapultarse a Azsuna"] = {
225162,
225163,
},
["Invocar perros de Fuego"] = {
225164,
225165,
225174,
225175,
},
["Erupción de llamarada vil"] = {
225166,
225169,
225171,
},
["Pacto de diablillos"] = {
225167,
},
["Invocar Señor del Fuego"] = {
225172,
225178,
},
["Lápida de necrófago"] = {
225173,
},
["Baliza Lengua de Ceniza"] = {
225179,
},
["Corteza encantada"] = {
225181,
},
["Órdenes de arqueros"] = {
225182,
},
["Juramento del iniciado del buey"] = {
225185,
},
["Juramento del escudero"] = {
225186,
},
["Votos del acólito"] = {
225187,
},
["Cartel de \"Se busca bandido\""] = {
225188,
},
["Marca terrestre"] = {
225189,
},
["Sortija de aspirante con runas"] = {
225190,
},
["Benax"] = {
225200,
},
["Teletransporte a Acherus"] = {
225206,
},
["Asalto inquebrantable"] = {
225207,
225208,
},
["Abandonar misión - Preinicio de Grommash"] = {
225209,
},
["Hechizo de arranque de vehículo - Cancelar inmunidad"] = {
225211,
},
["Activar visión de frutasombría"] = {
225213,
},
["Activar visión de agua purificada"] = {
225216,
},
["Activar visión de lirio de la noche"] = {
225217,
},
["Multidisparo oscuro"] = {
225218,
},
["Catapultarse a Tormenheim"] = {
225219,
225220,
},
["Tajo perverso"] = {
225222,
344226,
432120,
432220,
},
["¡Cohetes!"] = {
225228,
225229,
277458,
457432,
460864,
},
["Catapultarse a Suramar"] = {
225232,
225233,
},
["Conversación final"] = {
225234,
225236,
225242,
277266,
},
["¡Llamas!"] = {
225235,
225237,
},
["Conversación de muerte de la oleada 1"] = {
225239,
},
["Turbocuchilla"] = {
225240,
225241,
},
["Comprobador de soborno de Arluin"] = {
225244,
225245,
},
["Activar nodos de líneas Ley cercanos"] = {
225246,
},
["Comprobador de alimentación de Theryn"] = {
225248,
},
["Explosión de Aluneth liberada"] = {
225253,
},
["Lanzamiento de la IA: gasto de maná"] = {
225257,
},
["Invocar arañita venenosa"] = {
225260,
225261,
225262,
},
["Terror persistente"] = {
225263,
},
["Lanzamiento de la IA: gasto de maná 2"] = {
225264,
},
["Lanzamiento de la IA: Alimentar a Theryn"] = {
225265,
},
["Laboratorio secreto de Putricidio"] = {
225276,
225295,
},
["Mordedura llameante"] = {
225286,
},
["Canción de llamas"] = {
225290,
1228226,
},
["Hechizo de salida voluntaria de vehículo - Cancelar inmunidad"] = {
225293,
},
["Suspiro putrefacto"] = {
225296,
},
["Cancelar aura: Recogiendo energía"] = {
225299,
},
["Escena de tumba de brujo"] = {
225301,
},
["Tumba de Sargeras: caída del teletransporte de vuelta"] = {
225303,
},
["Escritura"] = {
225305,
},
["Enseñar escalas de águila"] = {
225315,
},
["Descargas de caos aleatorias"] = {
225318,
},
["Cólera de draco"] = {
225324,
225325,
225329,
},
["Escamoso atrapado"] = {
225326,
},
["Escamoso golpeado por pez"] = {
225327,
},
["Luz consoladora"] = {
225328,
},
["Mantener invocación: guardiana Thalyssra 01"] = {
225331,
},
["Invocar a guardiana Thalyssra 01"] = {
225332,
},
["Invocar a guardián Arluin 01"] = {
225333,
},
["Mantener invocación: guardián Arluin 01"] = {
225334,
},
["Illidan Tempestira"] = {
225336,
},
["Activador de área Arluin 01"] = {
225337,
},
["Activador de área Thalyssra 01"] = {
225338,
},
["Safety in the Shadows"] = {
225339,
},
["Ojos invidentes"] = {
225342,
},
["Cadáver succionado"] = {
225345,
},
["Aura de libro 1"] = {
225351,
},
["Aura de libro 2"] = {
225352,
225353,
},
["Reputación máxima con la Guardia Lunar"] = {
225354,
},
["Rugido amenazador"] = {
225358,
},
["Aura de eco 1"] = {
225359,
},
["Aura de eco 2"] = {
225360,
225361,
},
["Rastreador de energía de transformación de pájaro inicial"] = {
225364,
},
["Imposible atontar"] = {
225367,
},
["Aura de barrera 1"] = {
225369,
},
["Aura de barrera 2"] = {
225370,
225371,
},
["Rastreador de energía de transformación de pájaro"] = {
225375,
},
["Lanzar Transformación de araña"] = {
225376,
},
["Fase 02: guardianes corren hacia la puerta"] = {
225377,
225378,
},
["Escupir sangre"] = {
225379,
225380,
225381,
225382,
225383,
225384,
225385,
},
["Lanzar Transformación de pájaro"] = {
225386,
},
["Rastreador de energía de transformación de araña"] = {
225387,
},
["Escudo protector"] = {
225389,
225391,
225399,
1226097,
},
["Luz verde vil"] = {
225392,
},
["Colocando..."] = {
225402,
449461,
1283828,
},
["Marcar a víctima de traslación"] = {
225403,
},
["Fusión de comida"] = {
225405,
225406,
},
["Aullido lastimero"] = {
225407,
},
["Salva marchitadora"] = {
225410,
},
["Succión masiva"] = {
225412,
},
["Maldición de los nocturnos"] = {
225414,
225415,
},
["Drenar a los vivos"] = {
225420,
},
["Voto de Delas"] = {
225421,
},
["Peluche mágico"] = {
225422,
},
["Álzate, paladín"] = {
225423,
225426,
},
["Encontrar objetivo de frenesí"] = {
225424,
},
["Portal de ciudad: Shala'nir"] = {
225428,
},
["Conversación de introducción 1"] = {
225430,
},
["Autoaturdimiento + visión"] = {
225431,
},
["Portal de ciudad: Sashj'tar"] = {
225434,
},
["Portal de ciudad: Kal'delar"] = {
225435,
},
["Portal de ciudad: Faronaar"] = {
225436,
},
["Vientos violentos cosmético"] = {
225437,
225438,
225439,
225441,
},
["Portal de ciudad: Lian'tril"] = {
225440,
},
["Extraer sangre de Sargeras"] = {
225443,
},
["Marcha del Alto Señor"] = {
225455,
},
["Tajo salvaje"] = {
225466,
255931,
265019,
369563,
395753,
},
["Estado de espera del eco temporal - Anillo arcanético"] = {
225471,
},
["Montar en cañón vil"] = {
225477,
},
["¡Todo arde!"] = {
225479,
},
["Pergamino mágico"] = {
225480,
},
["Destripe doloroso"] = {
225484,
427635,
446779,
},
["Aura de exclusión de objetivo"] = {
225486,
},
["Libro mágico"] = {
225491,
},
["Iniciar gesta del Templo de Elune"] = {
225492,
},
["Llorian desbloqueado"] = {
225493,
227086,
},
["Estado de espera del eco temporal - Haces delfúricos"] = {
225494,
},
["Artefacto despojable"] = {
225496,
},
["Infusión corrupta"] = {
225497,
225503,
},
["Puede lanzar ritual malo"] = {
225498,
},
["Escena de balas de cañón"] = {
225502,
},
["Cancelar heridas de alrededor"] = {
225504,
},
["Ofrenda de los elementos"] = {
225506,
},
["Estado de espera de eco temporal - Tormento permeliativo"] = {
225507,
},
["Estado de espera de eco temporal - Orbe temporáneo"] = {
225508,
},
["Disparo vigilante"] = {
225510,
},
["Cargar bomba de hechizo"] = {
225513,
},
["Glifo de Cierva"] = {
225531,
},
["Glifo de Flor otoñal"] = {
225534,
233059,
},
["Metamorfosis de sangre"] = {
225562,
},
["Invocar acechador de frenesí"] = {
225566,
},
["Insignia de honor"] = {
225567,
},
["Transformación de lente de teletransporte PEQUEÑA"] = {
225569,
},
["Portal de Suramar 04"] = {
225571,
225582,
},
["Error al invocar oveja"] = {
225572,
},
["Campeón: Thassarian"] = {
225575,
},
["Cresta Viento Risueño"] = {
225576,
},
["Campeón: Nazgrim"] = {
225577,
},
["Imbuirse de la Fuente de la Noche"] = {
225579,
},
["Campeón: Koltira"] = {
225580,
},
["Brebaje de tormenta: abandonar"] = {
225581,
},
["Prevención de portal de Suramar 04"] = {
225584,
},
["Crear agua de glaciar"] = {
225586,
},
["Campeón: Thoras Aterratrols"] = {
225587,
},
["Objetivo prioritario"] = {
225591,
1242343,
},
["Teletransporte a acechador de la Horda"] = {
225594,
228798,
290400,
},
["Silla mágica"] = {
225612,
},
["Crédito de bandera: Aerodel"] = {
225625,
},
["Pedestal de caballero de la Muerte"] = {
225626,
},
["Invocar a Aerodel"] = {
225628,
},
["Colocar PTEM"] = {
225629,
},
["Estado visual de PEM"] = {
225630,
225631,
225632,
226022,
},
["Parloteo de Thal'kiel - Invocación de cráneo"] = {
225633,
225634,
225636,
225639,
225640,
225641,
},
["Hablar con Allari"] = {
225648,
},
["Reyerta Grajo Negro: puerta de teletransporte fuera"] = {
225651,
},
["Tesoro"] = {
225652,
257826,
344042,
344043,
344044,
344045,
344046,
344047,
344048,
344049,
},
["Saludos"] = {
225656,
},
["Amenazar"] = {
225657,
272475,
272497,
1221560,
1231084,
1246747,
1277595,
1290628,
1327579,
},
["Amenazar a gnomo"] = {
225658,
},
["Poder heroico"] = {
225660,
},
["Squirky"] = {
225663,
1294165,
},
["Peloropel"] = {
225664,
},
["Portal de Suramar 05"] = {
225665,
225667,
},
["Prevención de portal de Suramar 05"] = {
225666,
},
["¡Zaaaaaaaas!"] = {
225668,
},
["Calidad mejorada"] = {
225669,
},
["Activador de lanzamiento inverso de roc (CREADOR DE DEMONIOS)"] = {
225671,
},
["Portal de Suramar 06"] = {
225673,
225675,
},
["Prevención de portal de Suramar 06"] = {
225674,
},
["Alimentar a desdichado Nocheterna"] = {
225677,
225690,
},
["Marcador"] = {
225681,
229939,
278475,
345080,
423422,
423444,
423450,
423454,
},
["Promesas de N'ero"] = {
225683,
},
["Contemplad un arma de los ancianos"] = {
225684,
},
["Nada que ver aquí"] = {
225685,
},
["Reacción de arma de druida"] = {
225686,
},
["Coger múrloc"] = {
225687,
},
["Múrloc de peluche de recuerdo"] = {
225688,
},
["Charla de Guadaña"] = {
225689,
},
["Campeona: Alta inquisidora Melenablanca"] = {
225692,
},
["Charla de las Garras de Ursoc"] = {
225694,
225707,
},
["Charla de los Colmillos de Crinceniza"] = {
225695,
225709,
},
["Charla de G'Hanir"] = {
225697,
225714,
},
["Campeón: Podretripa"] = {
225701,
},
["Contener demonio"] = {
225702,
},
["Campeón: Amal'thazad"] = {
225703,
},
["Rechazo de fondo de Dargrul"] = {
225704,
},
["Campeón: Darion Mograine"] = {
225705,
},
["Cosmética - Invocación de diablillo"] = {
225706,
},
["Invocación de Cinere"] = {
225708,
},
["Estado de espera de eco temporal - Ráfaga conflexiva"] = {
225711,
},
["Estado de espera de eco temporal - Singularidad extendida"] = {
225712,
},
["Activar búho celador"] = {
225728,
463466,
},
["Encantamiento de Escarcha"] = {
225729,
},
["Encantamiento Arcano"] = {
225730,
},
["Derrotar"] = {
225732,
},
["Burbuja de Squirky"] = {
225740,
},
["Eliminar burbuja de Squirky"] = {
225741,
},
["Conversación de salida del portal"] = {
225742,
},
["Portal de la Legión de Niskara"] = {
225745,
},
["Teletransporte a Lanza de Guerra"] = {
225747,
},
["Teletransporte a Escudo de Tormenta"] = {
225748,
},
["Señal del hipopótamo"] = {
225749,
},
["Afán de batalla"] = {
225750,
225751,
},
["Señal de la liebre"] = {
225752,
},
["Señal del dragón"] = {
225753,
},
["Portón de la muerte de Dalaran"] = {
225754,
},
["Squirky pasivo"] = {
225755,
},
["Encontrar objetivo de Squirky"] = {
225756,
},
["Squirky seleccionado"] = {
225757,
},
["Visiones de Ysera"] = {
225758,
},
["Teletransporte de salida de seguridad"] = {
225759,
226060,
274682,
275024,
},
["Salida de barril de Cuerno de Ébano"] = {
225760,
},
["Engañifo"] = {
225761,
},
["Meteorito abisal"] = {
225764,
},
["Hipogrifo de pluma Ley"] = {
225765,
},
["Matriz de defensa desbloqueada"] = {
225773,
225775,
},
["Deuda diabólica"] = {
225776,
},
["Conversación de Cuerno de Ébano de introducción de trabajador"] = {
225779,
},
["Filo de hechizo"] = {
225780,
225781,
225784,
},
["Canalización cosmética"] = {
225782,
231433,
287547,
337217,
1267034,
},
["Visión de canalización cosmética"] = {
225783,
},
["Ataque aliado 01"] = {
225785,
},
["Ataque aliado 02"] = {
225786,
225789,
225791,
225793,
},
["Señal del guerrero"] = {
225787,
},
["Ataque aliado 03"] = {
225792,
},
["Cuerno de Ébano se va"] = {
225794,
},
["Mojo extradenso"] = {
225798,
},
["Distorsión temporal superior"] = {
225800,
},
["Magia sellada"] = {
225801,
225802,
225803,
},
["Pilares de la noche"] = {
225804,
225805,
225806,
225807,
},
["Inversión de tiempo"] = {
225809,
},
["Catalizador de maná"] = {
225818,
},
["Crear cuenca de maná"] = {
225819,
},
["Lavado Arcano"] = {
225820,
},
["Crear ducha Arcana"] = {
225821,
},
["Chispeante"] = {
225822,
231940,
231965,
245987,
},
["Desplegar esfera de Luz"] = {
225824,
},
["Invocar anomalía astral"] = {
225825,
},
["Dispersar cervato"] = {
225827,
253715,
},
["Apertura de polvera"] = {
225828,
},
["Invocar infernal colosal"] = {
225830,
},
["Fuego fatuo Resplandor nocturno"] = {
225832,
225836,
},
["Sueño lúcido"] = {
225835,
225838,
225839,
278513,
278958,
378935,
378959,
392221,
392223,
},
["Reflejo fulgurante"] = {
225840,
},
["Donde Arthas mató a su padre"] = {
225841,
},
["Tornado de efectos de tormenta de maná"] = {
225842,
},
["Chisporroteo de efectos de tormenta de maná"] = {
225844,
},
["Destino elegido"] = {
225845,
225846,
},
["Enviar evento de reinicio"] = {
225849,
},
["Caída al suelo de Illidan"] = {
225850,
},
["Repulsión forzada"] = {
225851,
},
["Zarzas venenosas"] = {
225856,
225858,
},
["Torrente de agua"] = {
225859,
442095,
442098,
442100,
1272335,
1272336,
1280112,
1282742,
1291261,
},
["Llevar facultad activa a barra"] = {
225860,
225862,
225863,
225864,
225865,
225866,
225867,
225868,
225869,
225870,
225872,
225873,
225874,
225875,
225876,
225877,
225878,
225879,
225880,
225881,
225882,
225883,
225884,
225885,
225886,
225887,
225888,
225889,
225890,
225891,
225892,
225893,
225894,
},
["Prospección en masa de piedra Ley"] = {
225902,
},
["Prospección en masa de pizarra vil"] = {
225904,
},
["Veneno de alma"] = {
225908,
225909,
},
["Ruptura interna"] = {
225917,
},
["Evento de llegada"] = {
225918,
},
["Teletransporte a: Altar de Kron"] = {
225920,
},
["Teletransportar Dalaran"] = {
225925,
},
["Arru - Nivel 3"] = {
225930,
},
["Zurracrín - Nivel 3"] = {
225931,
},
["Bucheshuk el Hambriento - Nivel 3"] = {
225932,
},
["Infusión espiritual"] = {
225934,
},
["Sekhan - Nivel 3"] = {
225935,
},
["Dormilón - Nivel 3"] = {
225936,
},
["Iris cosmético"] = {
225937,
},
["Cuernoviejo majestuoso - Nivel 3"] = {
225941,
},
["Teletransporte al Sueño Esmeralda"] = {
225949,
},
["Aspecto de fuente de espíritus cosmético"] = {
225952,
},
["Esencia absorbida"] = {
225953,
},
["Teletransporte de Xavius al Sueño Esmeralda"] = {
225954,
},
["Misión de rastreo - W2 - Dalaran - Hablado con Khadgar"] = {
225957,
},
["Abandonar - Despejar misión"] = {
225959,
226345,
232282,
},
["Lanzamiento de la IA - Libro mágico de retirada de Vargoth"] = {
225961,
},
["Salto sanguinario"] = {
225962,
225963,
},
["Llegada a la Forja de Odyn"] = {
225964,
},
["Conejito de invocación de Squirky"] = {
225965,
},
["Salir del Acceso"] = {
225993,
},
["Expulsado del Círculo"] = {
225994,
},
["Cría celestial pasiva 2"] = {
225996,
},
["Evacuar"] = {
226000,
278684,
278753,
279114,
279116,
290514,
290515,
434244,
434245,
},
["Eliminación de cría celestial pasiva 2"] = {
226001,
},
["Probar Energizar"] = {
226004,
},
["Visión de resguardo Ley cosmético"] = {
226007,
},
["Salida del Templo del Dragón de Jade"] = {
226008,
},
["Conversación de introducción de Elerethe"] = {
226009,
},
["Terrolodo - Nivel 3"] = {
226010,
},
["Sombraoscura - Nivel 3"] = {
226011,
},
["Versei - Nivel 3"] = {
226012,
},
["Bahagar - Nivel 3"] = {
226013,
},
["Memoria Arcana"] = {
226016,
},
["Transformación inicial de druida"] = {
226017,
},
["Escudo de los magi"] = {
226023,
226024,
},
["Defensa Arcana"] = {
226033,
},
["Poste furioso"] = {
226040,
},
["Ver misión de invisibilidad 1"] = {
226041,
},
["Simetría de shivarra"] = {
226045,
226318,
},
["Transformación de druida"] = {
226046,
},
["Poste feliz"] = {
226047,
},
["Poste pensativo"] = {
226048,
},
["Comprobación de placa ardiente del Rompemundos"] = {
226053,
},
["Cráneo del ejecutado"] = {
226054,
},
["Desactivar radio de interacción - 15 m"] = {
226058,
},
["Celadoras: conversación de escena final (humanoide)"] = {
226059,
},
["Colisión arqueada"] = {
226061,
226066,
},
["Ayudar a los elementos"] = {
226064,
},
["Puerto de transporte de Joel"] = {
226065,
},
["Llamada chirriante"] = {
226070,
226079,
},
["Expulsión de arboleda"] = {
226074,
},
["Pesadillas lúcidas"] = {
226075,
},
["Suelo teñido de sombras"] = {
226081,
},
["Suelo teñido de fuego"] = {
226082,
},
["Permitir aura de embate en el suelo"] = {
226086,
},
["Electrosacudida XLC"] = {
226087,
},
["Colocar carga de seforio - Horda"] = {
226090,
},
["Interacción con Arluin"] = {
226092,
},
["Colocar carga de seforio - Alianza"] = {
226094,
},
["Forjar dientes de sable"] = {
226095,
},
["Forjar hipogrifo"] = {
226097,
},
["Armas heroicas: paladín"] = {
226101,
},
["Descarga nocturna"] = {
226102,
431303,
463455,
},
["Guantes de escamas ligeras"] = {
226105,
},
["Brazales de escamas ligeras"] = {
226106,
},
["Cinturón de escamas ligeras"] = {
226107,
},
["Chaleco de escamas ligeras"] = {
226108,
},
["Botas de escamas ligeras"] = {
226109,
},
["Botines chamánicos"] = {
226110,
},
["Pantalones de escamas ligeras"] = {
226111,
},
["Camisote de anillas"] = {
226112,
},
["Botas de anillas"] = {
226113,
},
["Coraza de escamas crepitantes"] = {
226114,
},
["Leotardos de anillas azules"] = {
226115,
},
["Brazales de anillas"] = {
226116,
},
["Leotardos de anillas"] = {
226117,
},
["Guanteletes de anillas"] = {
226118,
},
["Cinturón de anillas"] = {
226119,
},
["Cubrehombros de escamas de duende"] = {
226120,
},
["Espaldares de anillas"] = {
226121,
},
["Mandiletes de elementos"] = {
226122,
},
["Guanteletes de escamas pesadas"] = {
226123,
},
["Manijas de escamas pesadas"] = {
226124,
},
["Calzones de escamas de duende"] = {
226125,
},
["Pantalones de escamas pesadas"] = {
226126,
},
["Cincho de escamas de duende"] = {
226127,
},
["Camisa de escamas pesadas"] = {
226128,
},
["Espaldares de escamas pesadas"] = {
226129,
},
["Chaleco de escamas de duende"] = {
226130,
},
["Guantes de escamas de duende"] = {
226131,
},
["Cinturón de escamas pesadas"] = {
226132,
},
["Manijas de escamas de duende"] = {
226133,
},
["Botas de escamas pesadas"] = {
226134,
},
["Caperuza de escamas pesadas"] = {
226135,
},
["Aro de escamas de duende"] = {
226136,
},
["Botas de escamas de duende"] = {
226137,
},
["Dar piedra demoníaca a jugador"] = {
226138,
},
["Reforjar familiar"] = {
226140,
},
["Conversación: Entrenar a la tropa A"] = {
226143,
},
["Refugio de infusión Ley"] = {
226147,
},
["Electrosacudida XLH"] = {
226148,
},
["Electrosacudida XLR"] = {
226149,
},
["Electrosacudida XLA"] = {
226151,
},
["Boost 2.0 [InfantrySpecial] - Force Exit Combat"] = {
226155,
},
["Marca del Espíritu de la Luna"] = {
226156,
226157,
226158,
},
["Reparación máxima"] = {
226159,
229877,
},
["Llegar a Meredil"] = {
226160,
226161,
},
["El recipiente perdido: abandonar"] = {
226162,
},
["Refugio de infusión espiritual"] = {
226163,
},
["Estática"] = {
226165,
253866,
264785,
},
["Todos los misiles"] = {
226166,
226167,
226168,
},
["Aparición de Ejeomega"] = {
226171,
},
["Vial de pringue verde"] = {
226175,
},
["Forzar pluma de buhogatitos"] = {
226176,
},
["Torrente desatado"] = {
226177,
226181,
226195,
226196,
},
["Activador de Rodar"] = {
226179,
226418,
},
["Fase 1 de energización de Xavius"] = {
226184,
},
["Fase 3 de energización de Xavius"] = {
226185,
},
["Forma de expositor de armas nagas cosmética"] = {
226188,
},
["Desenlace de gesta de La Arquería: entrar en Shal'Aran"] = {
226189,
},
["Iniciar energización de Xavius"] = {
226192,
},
["Fase 2 de energización de Xavius"] = {
226193,
},
["Galerías Retorcidas"] = {
226194,
},
["Invocar cabeza de Khadgar"] = {
226201,
226202,
},
["Cosmético - Gran Deflagración Arcana"] = {
226204,
},
["Reconstitución Arcana"] = {
226206,
},
["Miasma oscuro"] = {
226207,
335699,
335711,
337180,
1246231,
},
["Aliado de combate - Cancelar"] = {
226208,
},
["Aura de cancelación de Infestar"] = {
226213,
},
["Manifestarse"] = {
226218,
243010,
261783,
284986,
285246,
286529,
288688,
323871,
355701,
355845,
355906,
429043,
1257647,
1259816,
1264221,
1286140,
1286141,
1286219,
1286642,
},
["Forzar primer libro"] = {
226223,
},
["Forzar libro de recompensa"] = {
226224,
},
["Resonancia volátil"] = {
226229,
1228446,
1228453,
},
["Vaga esperanza"] = {
226231,
},
["Códice de la mente tranquila"] = {
226234,
226241,
226248,
227239,
227240,
311424,
324028,
324029,
},
["Stefan Barbagélida - Repeler"] = {
226235,
},
["Visión de escudo de roca"] = {
226238,
226239,
226240,
},
["¡¡¡Fatalidad!!!"] = {
226243,
},
["Vacío marchitador"] = {
226246,
},
["Repeler a Stefan Barbagélida"] = {
226247,
},
["Cuerno del Cielo"] = {
226252,
226255,
226260,
226268,
},
["Cancelar aura de Plumanívea"] = {
226253,
},
["Misión de rastreo - W2 - Dalaran - Hablado con Brann"] = {
226254,
},
["Efecto de columna de portal de Suramar (Cobertizo)"] = {
226261,
},
["Skybox de Xe'ra"] = {
226265,
},
["Último mensaje: Haz sagrado"] = {
226266,
},
["Eliminador de gran estropicio"] = {
226267,
226270,
},
["Códice de mando: cadenas"] = {
226272,
},
["Soltar sable de maná de vínculo vil"] = {
226280,
226289,
},
["Lanzamiento de la IA - Portal vil"] = {
226282,
},
["1 000 000 p. de daño de asedio"] = {
226283,
},
["Teletransporte de la Horda"] = {
226286,
},
["Notas de investigación perdidas"] = {
226297,
},
["Luz puntual de alma en pena"] = {
226299,
},
["Amistad con sable de maná"] = {
226306,
},
["Corrupción de piedra Ley"] = {
226307,
},
["Venado de mascota"] = {
226308,
},
["Módulo potenciado"] = {
226310,
226461,
},
["Forma de espíritu de águila"] = {
226319,
},
["Llama de alma de fortificación"] = {
226322,
226323,
},
["Llama de alma de prontitud"] = {
226325,
226333,
},
["Llama de alma de perspicacia"] = {
226326,
226334,
},
["Llama de alma de rejuvenecimiento"] = {
226327,
226335,
},
["Llama de alma de escarmiento"] = {
226329,
226336,
},
["Beneficio de cazador de demonios 6"] = {
226330,
},
["Implementación de cazador de demonios 6"] = {
226337,
},
["Implementación de cazador de demonios 7"] = {
226338,
},
["Beneficio de cazador de demonios 7"] = {
226341,
},
["Abrecaminos de las Islas Abruptas"] = {
226342,
233368,
329288,
},
["Cosmetic Nightborne Goober Visual"] = {
226343,
},
["Destrucción de piedra"] = {
226347,
319965,
394795,
},
["Crédito de bota polvorienta"] = {
226348,
},
["Muerte de venado"] = {
226356,
},
["Crédito de Escapar del Animalario"] = {
226358,
},
["Misión de rastreo - W2 - Dalaran - Jaina se va"] = {
226363,
},
["A guja limpia"] = {
226365,
},
["Gujas con grabados viles"] = {
226367,
226454,
},
["Sosteniendo las Lágrimas de Elune"] = {
226373,
},
["Hacia la Gran Oscuridad del Más Allá"] = {
226374,
226375,
},
["Máquina de mascota"] = {
226391,
},
["Hidra de mascota"] = {
226395,
},
["Rylak de mascota"] = {
226397,
},
["Bestia fluvial de mascota"] = {
226398,
},
["Cuernoatroz de mascota"] = {
226399,
},
["Uñagrieta de mascota"] = {
226400,
},
["Skybox de escena de Dalaran - Legión"] = {
226402,
},
["Skybox de escena de Dalaran - Borrar"] = {
226403,
},
["Flagelo de ascuas"] = {
226406,
315740,
},
["Maldición de la noche"] = {
226407,
},
["Fuego nocturno"] = {
226408,
231436,
357451,
357454,
422535,
422536,
},
["Cancelar rastro de sacerdote"] = {
226410,
226413,
},
["Invocar víctima"] = {
226411,
},
["Conversación de puerta de cámara de Cuerno de Ébano"] = {
226416,
},
["Portal de Pirofrío preparado"] = {
226417,
},
["Detección de ubicación de arquetas"] = {
226419,
},
["Tierra de magma"] = {
226425,
226426,
226427,
289513,
289514,
358464,
358465,
369117,
369118,
},
["Malevolencia de fuego fatuo corrupto"] = {
226446,
},
["Proyección astral"] = {
226448,
},
["Lanzamiento de la IA - Cristal de la Pesadilla"] = {
226449,
},
["Dominando"] = {
226450,
326260,
326267,
345180,
345181,
359710,
360697,
373493,
},
["Cosmetic Nightborne Goober Visual (Closed)"] = {
226453,
},
["Talla Ley"] = {
226455,
},
["Lanzamiento de la IA - Agua infernal"] = {
226456,
},
["Traumatizador Arcano"] = {
226458,
226460,
},
["Agua infernal"] = {
226469,
226478,
},
["Icor sanguino"] = {
226489,
226510,
226512,
340299,
340324,
342073,
},
["Guja con grabados viles 2"] = {
226501,
},
["Reproducir escena de cliente: Broxigar destroza cara"] = {
226502,
},
["Protección oculta: abandonar"] = {
226507,
},
["Teletransportar comida"] = {
226508,
},
["Enemigos de aire: abandonar"] = {
226509,
},
["Descarga del anochecer"] = {
226511,
267169,
},
["¡AL LADRÓN!"] = {
226527,
},
["Visión de comida"] = {
226540,
},
["Transformación de carne"] = {
226562,
},
["Vileza enfocada"] = {
226668,
},
["Transformación de sirviente"] = {
226677,
},
["Teletransporte propio - Solo visión"] = {
226678,
},
["Arremetida debilitadora"] = {
226679,
311019,
},
["Dedos viles"] = {
226680,
},
["Esfera de sabiduría maravillosa"] = {
226682,
},
["Noche extenuadora"] = {
226687,
262809,
},
["En una misión"] = {
226701,
230893,
231640,
},
["Ver objetivo bajo A"] = {
226702,
},
["Ver objetivo bajo B"] = {
226703,
},
["Ver objetivo bajo C"] = {
226704,
},
["Ver interruptor corto"] = {
226705,
},
["Ver objetivo alto A"] = {
226706,
},
["Ver objetivo alto B"] = {
226707,
},
["Ver objetivo alto C"] = {
226708,
},
["Ver interruptor alto"] = {
226709,
},
["Hablar con Sylvannas"] = {
226711,
},
["Invocar a Broxigar el Rojo"] = {
226712,
226714,
},
["Detonar corrupto"] = {
226713,
},
["Activador general 1 a sí mismo"] = {
226721,
237874,
},
["Khadglobe Answer"] = {
226723,
},
["Ira ettin"] = {
226737,
},
["Sangre nueva: abandonar"] = {
226762,
},
["Estabilizar portal"] = {
226764,
234818,
235023,
352411,
},
["Golpe de empuñadura"] = {
226770,
},
["Generic - 2s Fade In"] = {
226777,
},
["Usar escalera"] = {
226789,
},
["Desaparición de Grampezuña"] = {
226800,
},
["Regreso desde la Gran Oscuridad del Más Allá"] = {
226811,
},
["El Hundimiento"] = {
226812,
},
["Cervato rescatado"] = {
226813,
},
["Escudo de Reinhardt"] = {
226825,
},
["Bilis de vermis"] = {
226837,
},
["Lanzacartuchos explosivos magnetizados"] = {
226841,
},
["Ruina demoníaca"] = {
226842,
255653,
},
["Conversación: introducción de Mograine"] = {
226844,
},
["Sangre enemiga: abandonar"] = {
226849,
},
["Querer es poder: abandonar"] = {
226850,
},
["Seguir sus pasos: abandonar"] = {
226851,
},
["Revelación del Señor del Foso completada"] = {
226853,
},
["Revelación del Señor del Foso"] = {
226854,
228117,
},
["Suministro de línea Ley de Shal'Aran"] = {
226856,
},
["Entendido en vino de arco"] = {
226857,
},
["Thrall y la basura demoníaca hablan"] = {
226861,
},
["Amplificación arcana"] = {
226862,
},
["Obligar al jugador a iniciar provocaciones"] = {
226864,
},
["Toque del Arcan'dor"] = {
226865,
},
["Haz de maná"] = {
226868,
},
["Frasco de maná de Durant"] = {
226869,
},
["Cancelación de transformación de dragón"] = {
226871,
},
["Explosión calcinante"] = {
226874,
},
["Llamada de Xe'ra"] = {
226875,
226878,
},
["Thrall se deshace en elogios"] = {
226886,
},
["Obligar al jugador a iniciar elogios de Thrall"] = {
226887,
},
["TEMP"] = {
226891,
226892,
226893,
226894,
226895,
226896,
226897,
226898,
226899,
},
["Forceitem Dalaran Hearhstone"] = {
226914,
},
["Erunak y Adelee hablan del Cetro"] = {
226917,
},
["Meryl en cama"] = {
226918,
},
["Aliado de combate - Cancelar beneficios de bonificación pasivos"] = {
226919,
},
["Chispazo de energía"] = {
226931,
},
["Conversación: Khadgar - Retraso"] = {
226933,
},
["Escupir icor"] = {
226936,
271498,
304799,
304800,
304804,
304806,
317500,
},
["Recorrido de trinchera"] = {
226938,
},
["Búsqueda de maná antiguo"] = {
226941,
226945,
226946,
},
["Detonar 2.0"] = {
226949,
},
["Expulsión parasítica"] = {
226955,
},
["Llamada a Xe'ra"] = {
226956,
226962,
226964,
226968,
226973,
228309,
},
["Recuerdo antiguo"] = {
226957,
226961,
226965,
226969,
226972,
},
["Visiones del Titán Oscuro"] = {
226975,
226979,
226980,
226982,
226988,
227002,
227004,
227007,
227008,
227014,
227015,
227016,
227018,
227019,
227020,
227021,
227024,
227025,
227031,
227032,
},
["Objeto - Proc de agilidad"] = {
226990,
},
["Ferocidad demoníaca"] = {
226991,
},
["Chispa Ley"] = {
227023,
231941,
},
["Patada furiosa"] = {
227033,
},
["Neutralizar energías anómalas"] = {
227039,
},
["Cercenado"] = {
227040,
},
["Escrito de la mente tranquila"] = {
227041,
227043,
311425,
321923,
},
["Ataque automático de Illidan"] = {
227044,
},
["Tormenta infernal"] = {
227047,
},
["Reparar portal"] = {
227048,
227050,
},
["Portal a Suramar"] = {
227049,
241142,
259125,
1234254,
},
["Legionario Murky"] = {
227051,
},
["Capitán caballero Murky"] = {
227052,
},
["Cola para partida a la Costa Abrupta"] = {
227058,
},
["Invocar acólito de la Guardia Lunar"] = {
227059,
227060,
227062,
227063,
227064,
227066,
227604,
227605,
227606,
227607,
},
["Dominación vil"] = {
227072,
333889,
474380,
},
["Esencia de lo Arcano"] = {
227077,
227387,
227608,
227609,
227705,
},
["Caída lunar"] = {
227082,
227083,
},
["Bomba de hechizo cargada"] = {
227088,
227092,
},
["Comprobador de maná"] = {
227090,
},
["Dientenieve"] = {
227093,
},
["Fijar maligno de las Sombras"] = {
227101,
},
["Tempestira"] = {
227102,
227104,
},
["Visión de eco Arcano imperceptible"] = {
227109,
},
["Visión de eco Arcano parpadeante"] = {
227110,
},
["Visión de eco Arcano pulsante"] = {
227111,
},
["Huevo de conejito del Jardín Noble"] = {
227112,
},
["Arcano potenciado +4"] = {
227144,
},
["Arcano potenciado +12"] = {
227145,
},
["Arcano potenciado +30"] = {
227146,
228207,
},
["Zona asegurada"] = {
227147,
},
["Chisp-I"] = {
227149,
},
["Desvío enfocado"] = {
227153,
},
["Furia del cosmos"] = {
227154,
227232,
},
["Arcano potenciado +16"] = {
227159,
},
["Halcón de guerra"] = {
227160,
227231,
},
["Fase del Vacío"] = {
227162,
246913,
},
["Arcano potenciado +8"] = {
227165,
},
["[DNT] Cosmetic - Heart State - Love Canoe"] = {
227166,
},
["Invocar a Alodi"] = {
227167,
},
["A la fuga"] = {
227172,
},
["Efecto colateral"] = {
227174,
},
["Oscuridad amplificada"] = {
227178,
},
["Aura de prueba de Ryan"] = {
227182,
},
["[UNUSED]The Right Weapon for the Job: In Oceanus Cove Cave Micro"] = {
227204,
},
["Fase 04 completada"] = {
227205,
},
["Segundo portal abierto"] = {
227210,
},
["Usar Furia del cosmos"] = {
227211,
},
["Invisibilidad del Fuerte Grommash"] = {
227223,
},
["Bramido corrupto"] = {
227233,
227234,
227235,
},
["Ruptura de asedio"] = {
227237,
227328,
},
["Teletransporte al piso de arriba"] = {
227244,
227245,
},
["Teletransporte al piso de abajo"] = {
227246,
227247,
},
["Aura de oscurecimiento de Segacedi"] = {
227248,
},
["Crear campo de oscurecimiento de Segacedi"] = {
227249,
},
["Montar rápido"] = {
227252,
},
["Comandante Marchito"] = {
227261,
},
["Invocar energía volátil"] = {
227267,
234416,
},
["Abandonar misión - Preinicio de Karazhan"] = {
227271,
},
["Ignorar radio de interacción - 4 m"] = {
227273,
},
["Varita cosmética de Gwindle"] = {
227276,
},
["Descarga de poder"] = {
227278,
227279,
227285,
227289,
227465,
268415,
268417,
473214,
},
["Invocar orbe nocturno"] = {
227282,
227283,
},
["Caparazón resbaladizo"] = {
227292,
},
["Fusionar poder"] = {
227297,
230210,
230212,
230225,
},
["Erupción arcanética"] = {
227300,
},
["Misiones del mundo"] = {
227303,
273743,
273746,
304905,
304906,
338946,
344241,
},
["Energía Ley"] = {
227305,
},
["Avances de Cresta Cuervo"] = {
227311,
},
["Energía interrumpida"] = {
227312,
},
["Proyección venenosa"] = {
227319,
227325,
228065,
},
["Invocar a Mackay Barbafuego"] = {
227324,
},
["Gula"] = {
227327,
227330,
264004,
349627,
},
["Silbato de maestro de vuelo"] = {
227334,
227343,
248906,
253937,
272863,
299200,
299319,
},
["Sin jinete"] = {
227338,
},
["Mezair"] = {
227339,
227693,
254644,
},
["Descarga fastuosa"] = {
227341,
},
["Invocar a Thalanor"] = {
227342,
},
["Magnífico mágico"] = {
227346,
227347,
227538,
227776,
232235,
},
["Capturar el portal: Abandonar"] = {
227357,
},
["Deflagración de maná"] = {
227364,
},
["Congoja de madre"] = {
227372,
},
["Lanzar misión: Rastro de Suramar"] = {
227373,
},
["Emoción"] = {
227374,
465298,
472291,
1214164,
},
["Mano inicial"] = {
227388,
233428,
},
["Letal en el tablero"] = {
227389,
227390,
},
["La moneda"] = {
227392,
227395,
},
["La carta justa"] = {
227393,
227396,
},
["Mano completa"] = {
227394,
227397,
},
["Desafiar la gravedad"] = {
227405,
227406,
227444,
227447,
},
["Nuevo crecimiento"] = {
227408,
227409,
},
["Radiancia maravillosa"] = {
227410,
227416,
},
["Poción de amor n.º 13"] = {
227412,
},
["Imbuir de maná"] = {
227413,
227414,
},
["Centelleando"] = {
227422,
1253031,
1254398,
},
["Vendaval de llamas arrasador"] = {
227449,
227452,
227453,
227467,
227471,
},
["Alas de asistente alado"] = {
227450,
},
["Energizar devorador de maná"] = {
227451,
232066,
},
["Lanzar \"cosas\""] = {
227461,
},
["[DNT] Fire"] = {
227464,
413811,
466398,
1224510,
1224513,
1253629,
1253651,
1253653,
1253655,
1253659,
1253671,
1253681,
},
["Absorber maná suelto"] = {
227466,
},
["Desmontado"] = {
227474,
269318,
302019,
401278,
1295040,
},
["Conversación de introducción de Vandros"] = {
227476,
},
["Vendaval de llamas"] = {
227480,
230213,
230215,
230226,
231952,
231963,
231978,
},
["Vacío rebosante"] = {
227492,
1237615,
},
["Sombrero con vela"] = {
227497,
},
["Atuendo de criada"] = {
227505,
},
["Esencia exterminadora"] = {
227507,
},
["Arrepentimiento en masa"] = {
227508,
},
["Policéfalo"] = {
227512,
227642,
},
["Colmillos deslumbrantes"] = {
227514,
256390,
256391,
269624,
269625,
269787,
270651,
},
["Subida 2.0 - Abandonar misión 3b de la Costa Abrupta"] = {
227516,
},
["Subida 2.0 - Marcar misiones 1 y 2 de introducción como completadas"] = {
227517,
},
["Vacío de energía"] = {
227523,
227524,
227528,
},
["Diálogo de confirmación de obtención de especialización"] = {
227534,
228033,
228034,
228035,
228036,
228037,
228038,
228039,
228040,
228041,
228042,
228043,
228044,
228045,
228046,
228047,
228081,
228082,
228083,
228084,
228085,
228087,
228089,
228090,
228091,
228092,
228093,
228094,
228095,
228096,
228097,
228098,
228099,
228100,
228101,
228103,
},
["Flema ígnea"] = {
227539,
228758,
232777,
357619,
357634,
357640,
},
["Cobertura de beneficio H"] = {
227540,
},
["Descarga lóbrega"] = {
227543,
},
["Aparición - relámpago azul"] = {
227547,
},
["Escudo mutilador"] = {
227548,
},
["Guadaña vil"] = {
227550,
227551,
227554,
227557,
227571,
227574,
228163,
243518,
243521,
},
["Protección de aterramagos"] = {
227553,
},
["Furia de la vileza"] = {
227556,
},
["Escrito de la mente clara"] = {
227561,
227563,
},
["Códice de la mente clara"] = {
227562,
227564,
227565,
227569,
},
["Babas saladas"] = {
227566,
228768,
232798,
357620,
357636,
357644,
},
["Barrido de patada ardiente"] = {
227568,
},
["Secreción oscura"] = {
227570,
228769,
232800,
357626,
357635,
357643,
},
["Aliento del guardián"] = {
227573,
227658,
227660,
227666,
227667,
227669,
227673,
228187,
232773,
232774,
232775,
232776,
232801,
232802,
232803,
232804,
232805,
232806,
232807,
232808,
232809,
232810,
232811,
357628,
357630,
358834,
358835,
},
["Manual básico"] = {
227599,
},
["Intermedio"] = {
227601,
1273410,
},
["Sin límite"] = {
227613,
},
["Armas potenciadas"] = {
227616,
},
["Prueba de Odyn"] = {
227626,
228911,
},
["Misiles perforadores"] = {
227628,
227641,
227644,
},
["Explosión infalible"] = {
227629,
229644,
230989,
230990,
231277,
231278,
303878,
},
["Manto de la oscuridad"] = {
227635,
357419,
},
["Ataque montado"] = {
227636,
272523,
},
["Torbellino de hierro"] = {
227637,
227643,
227646,
227651,
},
["Pisotear"] = {
227638,
227640,
305556,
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
},
["Reforzado con Luz"] = {
227656,
227822,
227829,
228900,
},
["Vuelo Arcano"] = {
227671,
},
["Alma de Illidan"] = {
227674,
227677,
231213,
231226,
231256,
231262,
231263,
231264,
},
["Elementos mezclados"] = {
227720,
227721,
227735,
},
["Piedra adivinatoria de maná"] = {
227723,
},
["Montón de maná antiguo fulgurante"] = {
227729,
},
["La llamada del Consejo"] = {
227740,
},
["Crédito de espía seguido"] = {
227748,
},
["Ritual del trueno"] = {
227777,
227780,
230222,
230224,
230228,
},
["Invierno incesante"] = {
227779,
227806,
228222,
228232,
228588,
},
["Fase 2: teletransporte"] = {
227791,
227792,
},
["Escena de ejecución"] = {
227801,
227803,
},
["Tormenta de justicia"] = {
227802,
227807,
227808,
227959,
232250,
238021,
},
["Inmunidad de Lanza de Luz"] = {
227815,
},
["Carga apresurada"] = {
227816,
227833,
228344,
229480,
},
["Baluarte Sagrado"] = {
227817,
253072,
432459,
432496,
432607,
432800,
},
["Marcar bruja"] = {
227819,
},
["Montar en escoba"] = {
227821,
},
["Comprobar chaqueta"] = {
227832,
227844,
227845,
227846,
227851,
},
["Ya tiene artefacto"] = {
227842,
227849,
262852,
},
["Conocimiento del artefacto"] = {
227850,
238562,
},
["Vulnerabilidad temporánea"] = {
227856,
},
["Escena de teletransporte a Dalaran visualizada"] = {
227857,
},
["Día de lanzamiento de Legion - Teletransporte automático"] = {
227858,
227859,
228934,
228968,
228969,
},
["Reproducir escena de teletransporte a Dalaran"] = {
227861,
},
["Estado de prelanzamiento de Khadgar"] = {
227866,
},
["Investigación culinaria: caballa plateada"] = {
227867,
},
["Abanico de seis plumas"] = {
227868,
227869,
},
["Descarga de viento"] = {
227870,
410760,
},
["En un abrir y cerrar de ojos"] = {
227871,
319651,
},
["Purga espantosa"] = {
227872,
},
["Logro profano: Abandonar"] = {
227874,
},
["Inicio de misión de parche de lanzamiento de Legion"] = {
227875,
258792,
265316,
281351,
},
["Vientos"] = {
227878,
},
["Trabajar con las Celadoras: Abandonar"] = {
227879,
},
["Preparativos para la invasión: Abandonar"] = {
227880,
},
["Saltar a la batalla"] = {
227882,
228688,
},
["Salto rugidor"] = {
227883,
227894,
227902,
229350,
},
["Invertidor"] = {
227884,
},
["Despertar de la Luz: Abandonar"] = {
227885,
},
["Desorientar al IV:7: Abandonar"] = {
227890,
},
["¿Dónde se esconde Mathias?: Abandonar"] = {
227893,
},
["Regreso a las Tierras de Fuego: Abandonar"] = {
227895,
},
["Potenciar el alma: Abandonar"] = {
227897,
},
["Aderezo de caldera"] = {
227898,
},
["El león caído"] = {
227899,
},
["Trampa para fantasmas"] = {
227900,
227908,
227909,
227960,
228685,
228691,
228692,
228693,
232685,
},
["Prepararse para la guerra: Abandonar"] = {
227901,
},
["El destino de la Horda"] = {
227911,
},
["El Manantial de Freya: Abandonar"] = {
227916,
},
["Embate poético"] = {
227917,
},
["Vínculo estático"] = {
227919,
227928,
227932,
227935,
},
["Telón final"] = {
227925,
},
["En el punto de mira"] = {
227931,
295281,
312926,
},
["Eliminar efectos temporales"] = {
227936,
},
["Omitir introducción de la Costa Abrupta"] = {
227951,
227952,
},
["Cuerno de Gjallar"] = {
227953,
228136,
},
["Tortuga de guerra arcadia"] = {
227956,
},
["Llamita ígnea"] = {
227964,
},
["Picar entrada"] = {
227965,
},
["Aliento de aguabilis"] = {
227967,
228851,
230216,
230229,
},
["Lodo de aguabilis"] = {
227970,
227972,
},
["Tormenta de libros"] = {
227978,
334686,
334716,
334720,
},
["Herrumbre de aguabilis"] = {
227982,
},
["Fan rabioso"] = {
227983,
},
["Abollar armadura"] = {
227985,
},
["Dragón de tormenta de Gladiador vindicativo"] = {
227986,
},
["¡Campanilla para la cena!"] = {
227987,
},
["Dragón de tormenta de Gladiador intrépido"] = {
227988,
},
["Dragón de tormenta de Gladiador cruel"] = {
227989,
},
["Licuación de aguabilis"] = {
227990,
227992,
227993,
228984,
},
["Dragón de tormenta de Gladiador feroz"] = {
227991,
},
["Dragón de tormenta de Gladiador fiero"] = {
227994,
},
["Dragón de tormenta de Gladiador dominante"] = {
227995,
},
["Corrosión de aguabilis"] = {
227998,
},
["Regalo del cielo"] = {
227999,
228000,
228001,
228008,
228009,
},
["Donación caritativa"] = {
228010,
228017,
},
["Pulverizador de sopa"] = {
228011,
},
["Ruina total"] = {
228014,
},
["Sobras"] = {
228015,
228019,
240064,
244819,
244820,
254895,
},
["Vínculo Valarjar"] = {
228016,
228018,
229469,
229529,
229530,
},
["Infusión de niebla"] = {
228021,
228627,
228854,
},
["Poderío de Val'kyr"] = {
228022,
},
["Poderío de los Valarjar"] = {
228024,
},
["Guardián de la reina olvidada"] = {
228048,
228049,
},
["Orbe de corrosión"] = {
228056,
228057,
228058,
228059,
228060,
228061,
228062,
228063,
230267,
232496,
235206,
},
["Aura: entrada a sala de Hodir y Thorim"] = {
228071,
},
["Aura: salida de sala de Hodir y Thorim"] = {
228072,
},
["Disecado"] = {
228105,
},
["Aviso: Anarquía"] = {
228116,
1306585,
},
["Taumaturgo de niebla"] = {
228125,
231736,
231852,
232327,
},
["Preparación de mazmorra"] = {
228128,
},
["Favor del Vacío"] = {
228138,
228139,
},
["Observar el cosmos"] = {
228140,
},
["Incensario gigante de Marfisi"] = {
228141,
},
["Impregnado de incienso"] = {
228142,
},
["Tierra de nadie"] = {
228157,
},
["En la Terminal"] = {
228158,
},
["En Malavía"] = {
228159,
},
["Impacto de martillo"] = {
228164,
},
["Teletransporte desde destino frustrado"] = {
228170,
},
["Esperar 3 s y cambiar de fase"] = {
228172,
},
["Cosmetic - Alpha State 75%"] = {
228176,
},
["Bandera JcJ de la Torre del Celador"] = {
228181,
},
["Llamado a las armas"] = {
228194,
},
["Suelto"] = {
228201,
},
["Crear piedra adivinatoria de maná"] = {
228203,
},
["Tablilla Arcana de Falanaar"] = {
228211,
241228,
},
["Limpieza a fondo"] = {
228213,
228215,
228221,
232165,
},
["Resolviendo el rompecabezas"] = {
228214,
},
["Energía protegida"] = {
228217,
},
["Bloqueador de hechizos"] = {
228219,
},
["Luz conservadora"] = {
228223,
},
["Calor sofocante"] = {
228225,
},
["7FX Nightborne Arcane Portal State"] = {
228230,
},
["Manual de firma"] = {
228237,
},
["Lamento terrorífico"] = {
228239,
},
["Toque maldito"] = {
228241,
},
["Barrido de Escarcha"] = {
228246,
228247,
228248,
1292747,
},
["Barrido de las Sombras"] = {
228250,
228251,
228253,
},
["Parásito de almas"] = {
228254,
228255,
228974,
405908,
},
["Expulsión de alma"] = {
228267,
1253909,
1279514,
1279517,
},
["Recogiendo muestra"] = {
228271,
401397,
},
["Grilletes de servidumbre"] = {
228277,
},
["Huevo personal"] = {
228290,
},
["Tajo abisal"] = {
228293,
},
["Vacío purificador"] = {
228299,
},
["Abismo de alivio"] = {
228304,
},
["Desgarro implacable"] = {
228305,
},
["Aprender Abrecaminos de las Islas Abruptas"] = {
228311,
233367,
},
["Lluvia del Vacío"] = {
228314,
228315,
253069,
253074,
272755,
272757,
308838,
310784,
},
["Descarga abisal"] = {
228316,
274231,
451119,
},
["Blandón cercano"] = {
228317,
},
["Carga volátil"] = {
228320,
228328,
228331,
228333,
283507,
283557,
283570,
283574,
287640,
287642,
287645,
287648,
291184,
291185,
368959,
368960,
368969,
},
["Escudo de Krota"] = {
228323,
},
["Imagen del Guardián"] = {
228334,
228338,
228339,
},
["Descargar esencia"] = {
228337,
230239,
},
["Agarrar fuego"] = {
228341,
228359,
},
["Inicio de disolver Arcano"] = {
228343,
1278930,
},
["Escalofrío invernal"] = {
228358,
361156,
371776,
385305,
},
["Corazón de la Luz"] = {
228367,
231242,
231243,
231244,
231245,
},
["Aliento de terror"] = {
228368,
228370,
228371,
},
["Niebla de Helheim"] = {
228372,
},
["Horror de los ahogados"] = {
228374,
},
["Treasure Corpse"] = {
228375,
228392,
},
["Ancla"] = {
228376,
258873,
259397,
273694,
280993,
283380,
436334,
446202,
446207,
446210,
},
["Glifo de Trueno fulminante"] = {
228378,
228381,
},
["Trueno fulminante"] = {
228379,
},
["Resurrección de Vincular espíritu"] = {
228393,
},
["Marca del pellejo pesado"] = {
228398,
228399,
228402,
228403,
228404,
},
["Marca de la sacerdotisa anciana"] = {
228400,
228401,
228408,
228409,
228410,
},
["Marca del soldado adiestrado"] = {
228405,
228406,
228407,
},
["Acceso a las Ruinas de Falanaar"] = {
228411,
},
["Ping Felguard Marauders"] = {
228412,
},
["Spell Override: First Arcanist's Token"] = {
228427,
},
["Carga azotadora"] = {
228431,
},
["Aura de cadena usada"] = {
228434,
},
["Viaje a través del tiempo"] = {
228447,
},
["Entereza de los Nocheterna"] = {
228448,
228449,
},
["Energía estabilizada"] = {
228450,
228451,
228452,
228453,
228454,
228455,
228456,
228457,
228458,
228459,
228460,
},
["Sabor a maná"] = {
228461,
},
["Sello de Melandrus"] = {
228462,
233001,
233005,
},
["Brysngamen, torques de Helheim"] = {
228463,
228464,
},
["Instintos de Bjorn"] = {
228465,
},
["Fragmentos de poder"] = {
228467,
228468,
},
["Log Visual"] = {
228482,
},
["Corazón de demonio llameante"] = {
228483,
228489,
},
["Corazón de demonio enigmático"] = {
228484,
228490,
},
["Corazón de demonio coactivo"] = {
228485,
228491,
},
["Corazón de demonio susurrante"] = {
228486,
228492,
},
["Corazón de demonio inmenso"] = {
228487,
228493,
},
["Cólera de los Nocheterna"] = {
228495,
},
["7.0 - Class Hall - Mage - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228500,
},
["7.0 - Class Hall - Death Knight - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228501,
},
["7.0 - Class Hall - Demon Hunter - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228502,
},
["7.0 - Class Hall - Paladin - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228503,
},
["7.0 - Class Hall - Warlock - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228504,
},
["7.0 - Class Hall - Warrior - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228505,
},
["Conversación: aparece Hakkar"] = {
228506,
},
["Conversación: Hakkar ataca"] = {
228510,
},
["Asegurando resguardo"] = {
228517,
},
["Embate de ancla"] = {
228519,
230997,
283190,
},
["Flirtear"] = {
228526,
},
["Vídeo de la corrupción de Ysera"] = {
228531,
},
["Marca de Aquaos"] = {
228538,
},
["Forma cambiada"] = {
228545,
},
["Perfume encantador"] = {
228559,
},
["Poder engullidor"] = {
228577,
},
["Captado"] = {
228578,
228607,
},
["Limpieza de escena"] = {
228584,
},
["Busto parlante de Sylendra"] = {
228586,
},
["Fundido a negro - LAB"] = {
228590,
},
["Urna embrujada"] = {
228626,
348723,
},
["Demonio interrogado"] = {
228682,
},
["Espuma volátil"] = {
228684,
228809,
228817,
228824,
},
["Principios de la guerra"] = {
228696,
},
["Esfera de Luz kaldorei"] = {
228704,
228705,
},
["Vuelta al Templo Oscuro: Reproducir película"] = {
228721,
298916,
},
["Golpe de tentáculo"] = {
228728,
228730,
228767,
1262008,
},
["Embate de tentáculo"] = {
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
["Lanzamiento de IA: Tintar tejido"] = {
228732,
},
["Espuma volátil flameante"] = {
228744,
228794,
},
["Equipo de reactores goblin"] = {
228764,
},
["Reactores goblin"] = {
228765,
286109,
},
["Abordar a ciudadanos"] = {
228771,
},
["Electrocutar a civil"] = {
228774,
},
["Crear conversación: escena final de La carga del caminavalles"] = {
228777,
},
["Todos inmunes"] = {
228779,
326701,
},
["Poder fluyente"] = {
228789,
270638,
270640,
270641,
400835,
400836,
},
["Ignición de alma"] = {
228796,
228800,
237188,
237189,
403403,
404385,
},
["Tentáculo adherente"] = {
228797,
228828,
229334,
},
["Tormenta en ciernes"] = {
228803,
},
["Espuma volátil salobre"] = {
228810,
228811,
},
["Fuego de mecha"] = {
228816,
228822,
228823,
1264333,
1264334,
},
["Espuma volátil sombría"] = {
228818,
228819,
},
["Voluntad del rey de la montaña"] = {
228825,
},
["Huesos ardientes"] = {
228829,
228830,
228844,
},
["Aumentar modificación de escala"] = {
228831,
228832,
},
["Descender en rápel"] = {
228841,
263705,
},
["Escudo devastahuesos"] = {
228845,
},
["Detonación de Escudo devastahuesos"] = {
228848,
},
["Frenesí del huargen"] = {
228850,
},
["Alce suelto"] = {
228855,
228856,
228857,
228860,
228866,
},
["Generador de maná activo"] = {
228861,
},
["Escudo principal activo"] = {
228865,
},
["Está que arde"] = {
228867,
},
["Nova corrosiva"] = {
228872,
},
["Descarga no consagrada"] = {
228875,
},
["Encadenados juntos"] = {
228876,
312383,
324194,
},
["Principio de la fila"] = {
228878,
},
["Juicio profano"] = {
228883,
228884,
},
["Mostrar sigilo"] = {
228886,
},
["Resaca oscura"] = {
228889,
},
["Rocío gélido"] = {
228891,
},
["Examinar baliza"] = {
228908,
228989,
228990,
},
["Lanza Tronaforjado"] = {
228914,
228915,
228918,
228932,
239142,
},
["Raya aguaoscura"] = {
228919,
},
["Recoger jarrón"] = {
228922,
229000,
},
["Marcar liberación de jaula"] = {
228926,
240791,
},
["Profanar cadáver"] = {
228941,
},
["Disponible"] = {
228943,
1247553,
},
["Invocar trozo de alma"] = {
228950,
},
["Invocar góndola Nocheterna"] = {
228951,
},
["Grito de muerte de corresueños"] = {
228965,
},
["Mensaje de Oculeth"] = {
228966,
},
["Lanzar orbe de agua"] = {
228982,
},
["Poza cáustica"] = {
228993,
228994,
},
["Veneno cáustico"] = {
228995,
297538,
1286000,
1290036,
},
["Lenguavermis comiendo carne"] = {
228997,
228999,
},
["Cancelar mantenimiento de invocación de Thalyssra"] = {
229001,
},
["Cancelar mantenimiento de invocación de Arluin"] = {
229002,
},
["Reunir esencia de alma"] = {
229007,
},
["Transformación: maestra de asedio Mar'tak"] = {
229008,
},
["Transformación: Kormrok"] = {
229014,
},
["Viaje en barco de los Nocheterna"] = {
229015,
},
["Busto parlante de Aargoss"] = {
229016,
},
["Preparar remo de 2M"] = {
229019,
},
["Escudo de brasas"] = {
229025,
},
["Transformación: Kilrogg Mortojo"] = {
229033,
},
["Transformación: Gurtogg Sangre Hirviente"] = {
229036,
},
["Transformación: tirana Velhari"] = {
229040,
},
["Bolsa de filoseda imbuida"] = {
229041,
229043,
229045,
229062,
},
["Transformación: Xhul'horac"] = {
229046,
},
["Transformación: Mannoroth"] = {
229057,
},
["Transformación: Archimonde"] = {
229058,
},
["Viaje en barco"] = {
229059,
229061,
229549,
},
["Invocar a Fulgor"] = {
229065,
},
["Cancel Aura: Carry Oculeth"] = {
229067,
},
["Eco de Medivh"] = {
229074,
234508,
234820,
},
["Presencia de Medivh"] = {
229077,
},
["Lenguavermis descuartizando"] = {
229080,
229081,
},
["Lanzar vino de arco"] = {
229082,
},
["Fauces Temibles"] = {
229090,
},
["Cría de snóbold"] = {
229091,
},
["Enjambrista nerubiano"] = {
229092,
},
["Rabiosillo de magma"] = {
229093,
},
["Protocría vinculahierro"] = {
229094,
},
["Servidor Runaforjado"] = {
229095,
},
["Cachorro del Sagrario"] = {
229096,
},
["Rabiosillo invernal"] = {
229097,
},
["Quiebrazotador"] = {
229098,
},
["Ultratonque G0-R41-0N"] = {
229099,
},
["Tentáculo trepador"] = {
229100,
},
["Astihueso"] = {
229101,
},
["Vahofétido"] = {
229103,
},
["Vástago Almarrota"] = {
229104,
},
["Bracero necrófago"] = {
229105,
},
["Alma perversa"] = {
229106,
1286653,
},
["Revivir a Fulgor"] = {
229111,
229143,
229146,
},
["BUG - Immune: Knockback causing grey cast bars"] = {
229118,
},
["Resbaladizo asesinado"] = {
229130,
},
["Invocar a Resbaladizo"] = {
229131,
},
["Interacción con Medivh"] = {
229132,
},
["Recién fijado"] = {
229135,
},
["Inversión Arcana"] = {
229145,
},
["Desintegrar"] = {
229151,
229153,
229933,
250443,
356995,
362355,
362357,
366738,
366739,
369093,
369503,
369694,
369787,
369819,
369841,
369842,
377214,
387189,
405391,
405392,
405413,
405423,
405457,
424128,
430825,
1236949,
1239288,
1264151,
1264159,
1264196,
},
["Siéntate"] = {
229152,
},
["Solo ante el peligro"] = {
229154,
},
["Campo protector"] = {
229156,
229893,
},
["Invocar a Marchito enfadado"] = {
229158,
229203,
},
["Sombras caóticas"] = {
229159,
},
["Transformación: Sanguino"] = {
229167,
},
["Colocando resguardo"] = {
229170,
},
["Transformación: señor vil Zakuun"] = {
229172,
},
["Limpieza de salvas"] = {
229173,
},
["Runa vantus: Odyn"] = {
229174,
229177,
229180,
229183,
229186,
},
["Runa vantus: Guarm"] = {
229175,
229178,
229181,
229184,
229187,
},
["Runa vantus: Helya"] = {
229176,
229179,
229182,
229185,
229188,
},
["Arcánima invertida"] = {
229190,
},
["Teletransporte a mazmorra de BDG: Ojo de la Eternidad"] = {
229196,
},
["Iluminar baldosa"] = {
229202,
229289,
229295,
229296,
229297,
},
["Iluminar baldosas negras"] = {
229204,
},
["Aura de tiempo de reutilización de salud baja de Nagrand"] = {
229205,
},
["Poción de poder prolongado"] = {
229206,
229217,
229218,
229220,
},
["Inicio de disolver Marchitos"] = {
229208,
301810,
},
["Iluminar baldosas blancas"] = {
229210,
},
["Arena de Nagrand: equipo Grito de Guerra"] = {
229211,
},
["Arena de Nagrand: equipo Lobo Gélido"] = {
229212,
},
["Lanzar orbe de telemancia"] = {
229213,
230839,
231094,
},
["Inicializar baldosas"] = {
229214,
},
["Electrificando la pista de baile"] = {
229215,
229223,
229227,
229232,
229316,
229317,
229318,
229319,
229320,
229321,
229322,
229324,
229625,
229626,
229628,
229629,
229630,
229631,
229632,
229633,
229634,
229635,
229636,
229637,
229638,
229640,
229641,
229642,
229686,
236033,
236034,
236035,
236036,
236037,
236038,
236039,
236040,
236041,
236042,
},
["Onda de sonido"] = {
229221,
231710,
},
["Asedio completado"] = {
229224,
},
["Fin de disolver Vacío"] = {
229225,
259767,
270699,
276692,
277050,
328572,
},
["Transformación de Nocturno"] = {
229226,
},
["Holograma"] = {
229229,
231696,
237741,
250664,
275498,
275510,
290650,
313537,
326453,
340514,
342524,
356964,
466883,
467255,
474042,
1221340,
},
["Identificar recuerdo"] = {
229233,
229234,
229235,
},
["Otorgar recursos de la sede (200)"] = {
229238,
},
["Pergamino vincularrunas misterioso"] = {
229239,
229240,
229268,
229274,
229440,
230391,
230394,
},
["Orden: Haz vil"] = {
229242,
},
["Tormenta arqueada"] = {
229254,
229255,
229256,
},
["Moroes"] = {
229260,
},
["Presencia de la Primera Arcanista"] = {
229266,
},
["Mente imbuida"] = {
229267,
},
["Orden: bombardeo"] = {
229284,
},
["Movimiento del caballo"] = {
229292,
229298,
229562,
229563,
229564,
229565,
},
["Acceso concedido"] = {
229299,
1280667,
},
["Invisibilidad de arcanista"] = {
229301,
229881,
},
["Alzando no-muerto"] = {
229302,
},
["Explosión de generador de maná"] = {
229306,
},
["Sombras resonantes"] = {
229307,
},
["Amedrentado"] = {
229308,
381959,
442431,
453858,
},
["Baila esto"] = {
229323,
229405,
229513,
},
["Muñeco horizontal"] = {
229325,
},
["Muñeco vertical"] = {
229326,
},
["Movimiento de la torre"] = {
229329,
229331,
229335,
229567,
229568,
229569,
229570,
},
["Disfraz de Lenguavermis"] = {
229332,
231046,
},
["Acceso obtenido"] = {
229348,
},
["Volver visible a Fulgor"] = {
229351,
},
["Alimentando a los pájaros"] = {
229353,
},
["Fijación de Fulgor"] = {
229357,
},
["Teletransporte a: Faro"] = {
229361,
},
["Conversación con Khadgar y Oculeth"] = {
229368,
},
["Teletransporte de Andaris"] = {
229369,
},
["Movimiento del alfil"] = {
229371,
229372,
229544,
229545,
229546,
229557,
229558,
229559,
229560,
229561,
},
["Disco prismático de los Archimagos"] = {
229376,
241854,
287982,
},
["Buscador juraluz de los Sumos sacerdotes"] = {
229377,
240981,
},
["Movimiento de la reina"] = {
229380,
229382,
229384,
229392,
229411,
},
["Ban-Lu, compañero de los Grandes Maestros"] = {
229385,
240963,
},
["Lobohalcón leal de los Maestros de caza"] = {
229386,
239829,
},
["Destructor de estirpe vil de los Señores de la Muerte"] = {
229387,
241411,
},
["Vermis de guerra sanguinaria de los Señores de la batalla"] = {
229388,
241491,
},
["TEMP Vashj'ir Intro Workaround"] = {
229390,
},
["7.X - Corrección para personajes de la subida de nivel inmediata que abandonan la Costa Abrupta"] = {
229399,
},
["Escudo de fuerza de Andaris"] = {
229401,
229885,
},
["Lanzar semilla de ruina"] = {
229403,
229406,
229412,
},
["Explosión tormentosa"] = {
229413,
},
["Adquiriendo la apariencia"] = {
229414,
234765,
},
["Triunfo del contendiente"] = {
229415,
229416,
229418,
229907,
229932,
229970,
234764,
},
["Murciélago vil adiestrado de los Asesinos"] = {
229417,
241856,
},
["Carpanta"] = {
229419,
},
["Movimiento del rey"] = {
229423,
229424,
},
["Tajo real"] = {
229425,
229426,
229427,
229429,
229574,
},
["Vuelo a Cima de Thorim"] = {
229431,
},
["Teletransporte a: Puerto de los Astravar"] = {
229432,
},
["Nube encantada"] = {
229433,
463615,
463617,
463618,
},
["Armar a ciudadano rebelde"] = {
229434,
233234,
},
["Teletransporte de vuelta a: Shal'Aran"] = {
229436,
},
["Lobohalcón fiero de los Maestros de caza"] = {
229438,
},
["Lobohalcón temible de los Maestros de caza"] = {
229439,
},
["Pieza de ajedrez"] = {
229442,
229467,
229470,
},
["Pandaren asesinado"] = {
229447,
},
["Victorias de carro enemigo"] = {
229452,
},
["Montar nube"] = {
229453,
},
["Tirar de calesa de cerveza fría"] = {
229460,
229464,
229497,
},
["A bailar"] = {
229465,
},
["Mover pieza"] = {
229468,
},
["Bloquear calesa de cerveza fría"] = {
229475,
229476,
},
["Oso de guerra sañoso"] = {
229486,
229487,
},
["Realeza"] = {
229489,
303348,
458027,
464941,
464942,
},
["Corte del rey"] = {
229490,
229493,
},
["Patada de maestro cervecero"] = {
229491,
229492,
},
["Colocando trampa"] = {
229498,
},
["Medianoche"] = {
229499,
248959,
259350,
361175,
1242486,
1250088,
1250094,
1263514,
1266382,
1266622,
1266623,
},
["Teletransporte a: El Salón Púrpura"] = {
229500,
},
["León de guerra sañoso"] = {
229512,
},
["Haciendo sonar la campana"] = {
229516,
},
["Lanza de la montaña creciente"] = {
229517,
},
["Orgullo enano"] = {
229518,
229519,
230363,
},
["Rastrear máquinas"] = {
229533,
},
["Aprender Rastrear máquinas"] = {
229536,
},
["Colocar vino"] = {
229537,
},
["Sujetando grog"] = {
229539,
},
["Aura de jefe"] = {
229540,
},
["Sirviendo grog"] = {
229542,
229547,
},
["Teletransporte al Faro"] = {
229548,
229550,
},
["Dar grog"] = {
229554,
},
["Invocar a espíritu de roca enfadado"] = {
229555,
},
["Limpiar tablero"] = {
229566,
},
["Mover piezas"] = {
229572,
},
["Pasos chulos"] = {
229573,
229578,
229586,
},
["Risa burlona"] = {
229585,
},
["Limpiaogrones"] = {
229587,
},
["Explosión activada"] = {
229588,
},
["Indecisión"] = {
229589,
},
["Efecto vil"] = {
229590,
},
["Transformación de portal"] = {
229598,
},
["Inanimado"] = {
229606,
},
["Invocar a rebelde Nocheterna"] = {
229624,
229627,
},
["Entrenando a rebeldes"] = {
229643,
},
["Portal de energía"] = {
229650,
229651,
},
["Fuego de Escarcha"] = {
229652,
},
["Sombrero de aprendiz"] = {
229654,
},
["Poder de Hipopótamo"] = {
229657,
},
["Iluminación"] = {
229662,
237552,
243470,
287307,
291372,
303992,
306589,
307868,
320162,
387993,
391586,
414138,
414378,
418485,
418488,
427062,
1228430,
1269492,
1287865,
1303345,
},
["Manto de aprendiz"] = {
229663,
},
["Toga de aprendiz"] = {
229664,
},
["Quemar togas"] = {
229666,
230961,
230963,
},
["Resguardo de telemancia"] = {
229667,
},
["Inmolación alegre"] = {
229679,
229680,
229682,
229683,
229943,
229949,
},
["Prole Plumavieja"] = {
229687,
237356,
237359,
},
["Arañar"] = {
229692,
256337,
257258,
277623,
316511,
328291,
330399,
340627,
392466,
428669,
429932,
434526,
437289,
437829,
448818,
450188,
458361,
1219383,
},
["Colmillo venenoso"] = {
229693,
265722,
308949,
389515,
432030,
1254032,
1299187,
},
["Eclosión de Plumavieja"] = {
229699,
},
["Fuego de contención"] = {
229701,
278012,
},
["Salvar a Weinhaus"] = {
229707,
229708,
},
["Alargar duración de prole"] = {
229709,
},
["Impacto desollador"] = {
229710,
},
["Seguidor: Moroes"] = {
229712,
},
["Rastrear esencia"] = {
229713,
},
["Teletransportar mercancía"] = {
229718,
},
["DPS cuerpo a cuerpo"] = {
229721,
},
["AdE"] = {
229722,
},
["Robar armamento"] = {
229725,
},
["Colocar queso"] = {
229732,
},
["Puñetazo de demonio explosivo"] = {
229733,
},
["Colocar asado de costilla"] = {
229734,
},
["Sonny/Wes asesinado"] = {
229736,
},
["Torrente de estrellas"] = {
229738,
229739,
229740,
229741,
423617,
},
["Puerta de Fuego vil"] = {
229742,
245590,
},
["Canalizar energía de tierra"] = {
229748,
},
["Escudo de puerta de banda"] = {
229749,
},
["Escudo arqueado reforzado"] = {
229750,
},
["Invalidación Arcana"] = {
229751,
},
["Cargar portal"] = {
229753,
},
["Teletransporte a: La Ciudadela Violeta"] = {
229754,
},
["Aviso de hechizo"] = {
229757,
229758,
229759,
229760,
229761,
229762,
229763,
229764,
268942,
327415,
},
["Programación imperfecta"] = {
229768,
229769,
229770,
229821,
},
["Gema imbuida de Sombras"] = {
229771,
},
["Gema imbuida de fuego"] = {
229772,
},
["Gema imbuida de poder Arcano"] = {
229773,
},
["Ofrecerse como guardia de la ciudad"] = {
229774,
231163,
231193,
},
["Gema imbuida de Escarcha"] = {
229777,
},
["Lodo de bracero"] = {
229797,
},
["Expulsión de bracero"] = {
229802,
},
["Catapultarse a Helheim"] = {
229808,
236618,
},
["Descarga de bracero"] = {
229809,
271143,
},
["Salva de descarga de bracero"] = {
229812,
},
["Sombra activada"] = {
229815,
},
["Explosión de bracero"] = {
229816,
},
["Fuego activado"] = {
229817,
},
["Arcano activado"] = {
229818,
},
["Escarcha activada"] = {
229819,
},
["Cajón astillado"] = {
229820,
229966,
},
["Poder de voluntad salvaje"] = {
229822,
},
["Rescatar a refugiado"] = {
229827,
229909,
229916,
229919,
},
["Crear misiles"] = {
229828,
},
["Volar al Torreón Grajo Negro"] = {
229829,
229879,
},
["Vino colocado"] = {
229830,
},
["Carne colocada"] = {
229831,
234066,
},
["Queso colocado"] = {
229832,
},
["Activar aracnodrón"] = {
229833,
},
["Manchado de aceite"] = {
229835,
229867,
229868,
},
["Fluido de bracero"] = {
229836,
229869,
229870,
},
["Rayos rojos grandes"] = {
229837,
229871,
229872,
},
["Rayo mortal Arcano"] = {
229838,
},
["Puzle fallido"] = {
229841,
},
["Introducción de Moroes"] = {
229842,
},
["Subir volando al Torreón Grajo Negro"] = {
229844,
},
["Armas antiaéreas"] = {
229845,
229846,
},
["Indumentaria: armadura ennegrecida Defias"] = {
229863,
},
["Momento zen"] = {
229865,
229866,
},
["Prueba de sacudida de cámara"] = {
229873,
229874,
},
["Orbe zen"] = {
229878,
229884,
},
["Venga, venga, venga"] = {
229882,
},
["Zarpa saltadora"] = {
229888,
229890,
},
["Fragmento destruido"] = {
229894,
},
["Graznido de advertencia"] = {
229895,
},
["Invocar arma"] = {
229903,
},
["Camorra: Tumulto Grito de Guerra"] = {
229908,
},
["¡Khadgar está aquí!"] = {
229913,
229914,
},
["Tormento infernal"] = {
229917,
},
["Camino de la desesperación"] = {
229918,
229926,
},
["Defensas temporales"] = {
229920,
},
["Desgarro de garfa"] = {
229923,
263852,
},
["Canalizar energía"] = {
229928,
301476,
301478,
301749,
301752,
1293867,
1303967,
},
["Puntas quemadas"] = {
229934,
},
["Progression Conversation"] = {
229935,
},
["Carta de reyerta: Celador del dolor"] = {
229936,
},
["Colocando sigilo"] = {
229941,
},
["El especial de Oculeth"] = {
229942,
},
["Carta de reyerta: Estampida de pinguinos"] = {
229955,
},
["Carta de reyerta: Batalla cervecera"] = {
229956,
},
["Carta de reyerta: Senya"] = {
229957,
},
["Entre tiempos"] = {
229958,
},
["Carta de reyerta: Reyerta 5"] = {
229959,
},
["Carta de reyerta: Reyerta 6"] = {
229960,
},
["Mente inquieta"] = {
229961,
},
["Carta de reyerta: Reyerta 7"] = {
229962,
},
["Carta de reyerta: Reyerta 8"] = {
229963,
},
["Protegido por Khadgar"] = {
229964,
},
["Invocar escudo"] = {
229965,
},
["¡Pasa el orbe!"] = {
229977,
229978,
},
["\"Órdenes de la madre\" completado"] = {
229979,
},
["Consola de la Legión"] = {
229982,
229986,
},
["Llamas agostadoras"] = {
229983,
229984,
229985,
},
["Orbe pasado"] = {
229987,
},
["Baldosa ardiente"] = {
229988,
229989,
},
["Cuerno de Helya"] = {
229991,
233883,
233975,
233980,
233984,
240186,
},
["Controlar mortero vil"] = {
229995,
},
["Risa maníaca"] = {
229998,
302181,
},
["Invocando brumas"] = {
229999,
279731,
},
["Llamar a prisioneros"] = {
230000,
230106,
},
["Seccionar llameante"] = {
230002,
},
["Devorar vileza"] = {
230008,
230009,
230845,
230848,
230971,
230973,
},
["Garrote cruel"] = {
230011,
},
["Impotente"] = {
230013,
},
["Barco: eyectar prisioneros"] = {
230014,
},
["Viajes en zepelín gratis"] = {
230018,
},
["¡Bebidas gratis!"] = {
230023,
},
["¡Pociones gratis!"] = {
230025,
},
["Ángel de la Resurrección de camorrista"] = {
230027,
},
["Incentivo financiero de participación"] = {
230029,
},
["Hacer sonar la campana de los sirvientes"] = {
230030,
},
["Peleas aleatorias"] = {
230033,
},
["Plaga volátil"] = {
230034,
230096,
230097,
},
["Sombra volátil"] = {
230035,
},
["Poción de poder prolongado de camorrista"] = {
230039,
},
["Tortilla de falcosaurio especiada"] = {
230046,
},
["Esponja vegetal con plumas"] = {
230047,
},
["Exfoliación vegetal"] = {
230048,
},
["Hoja de fuerza"] = {
230050,
},
["Lanza de energía"] = {
230057,
},
["Frenesí de falcosaurio"] = {
230059,
230400,
},
["Remo de barco"] = {
230062,
},
["Invocar a prisionero Nocheterna"] = {
230071,
230099,
},
["Prole de Plumanívea"] = {
230073,
230433,
},
["Prole de Picoterrible"] = {
230074,
230434,
},
["Prole de Garfafilada"] = {
230075,
230435,
},
["Prole de Contemplasangre"] = {
230076,
230437,
},
["Objetivo de invasión completado"] = {
230077,
},
["Invalidación"] = {
230083,
230094,
230098,
230115,
},
["Estabilizar falla"] = {
230084,
230086,
230089,
230258,
},
["Revigorizado"] = {
230087,
},
["Área de fase del interior del santuario"] = {
230092,
},
["Invocar cristal vil"] = {
230093,
230111,
230112,
230192,
},
["[DNT] Cosmetic - Heart State - Love Canoe - Periodic"] = {
230095,
},
["Aprender Prole de Plumanívea"] = {
230100,
},
["Campanilla para la cena"] = {
230101,
239990,
265407,
345553,
},
["Bastante satisfecho"] = {
230102,
230103,
230104,
230105,
},
["Invocar góndola de rescate"] = {
230107,
},
["Aprender Prole de Garfafilada"] = {
230108,
},
["Aprender Prole de Picoterrible"] = {
230109,
},
["Aprender prole de Contemplasangre"] = {
230110,
},
["Héroe de Ogrewatch asesinado"] = {
230116,
},
["Teletransporte a: Karazhan"] = {
230118,
373515,
},
["Portal activado"] = {
230119,
1242877,
},
["Familiar del guardián"] = {
230121,
230166,
},
["Sorpresa"] = {
230138,
1222228,
},
["Disparo de hidra"] = {
230139,
230143,
232753,
240427,
242997,
},
["Carga previa de fase personal"] = {
230145,
281307,
473639,
},
["Administrador fiel"] = {
230155,
},
["Estocada poderosa"] = {
230160,
},
["Invocar horda de diablillos"] = {
230163,
230164,
230165,
230351,
230359,
236681,
242995,
242998,
242999,
243000,
243001,
},
["Iniciando prueba"] = {
230193,
230492,
},
["Aguas turbias"] = {
230197,
},
["Don limpio"] = {
230199,
},
["Sueño de falcosauro"] = {
230200,
},
["Carga de dolor"] = {
230201,
230214,
234747,
},
["Efecto de hechizo Hexágono"] = {
230204,
},
["Mejorado con energía vil"] = {
230217,
},
["Jugar al Buscamaleficios"] = {
230220,
},
["Maná absorbido"] = {
230221,
},
["Oro de camorrista"] = {
230231,
},
["Mordisco de las Sombras"] = {
230237,
230238,
},
["Segador Arcano"] = {
230244,
232665,
232667,
},
["Fusionar almas"] = {
230247,
},
["Corrupción de las Sombras"] = {
230248,
456718,
},
["Bolso de aspirante"] = {
230250,
},
["Alma fusionada"] = {
230251,
230254,
},
["Acometida aérea"] = {
230263,
230346,
232039,
245072,
245074,
320535,
471074,
},
["Crear rubí Roca Negra"] = {
230264,
},
["Imbuido de energía vil"] = {
230269,
},
["Alajaspe de Tuercespina"] = {
230272,
},
["Profundidades oscuras"] = {
230273,
230274,
240273,
240274,
},
["Manipulación de línea Ley"] = {
230275,
},
["Mandíbulas de las profundidades"] = {
230276,
240275,
},
["Piel de lava"] = {
230286,
},
["Tanque"] = {
230287,
},
["Blindaje vil"] = {
230289,
},
["Activar campos de energía"] = {
230293,
230453,
230454,
230455,
230456,
},
["Joya de ascuas llameantes"] = {
230295,
},
["DPS a distancia"] = {
230322,
},
["Jefe doble"] = {
230326,
},
["Campo de energía negativa"] = {
230328,
},
["Hidalgo"] = {
230332,
},
["CC"] = {
230335,
},
["Campo de energía objetivo"] = {
230338,
},
["Cometa aplastante"] = {
230339,
230345,
232249,
232254,
233024,
244548,
244580,
244581,
244582,
},
["Híbrido"] = {
230340,
},
["Furia de Agatha"] = {
230350,
242878,
242879,
242880,
242885,
},
["Garfa de marfil"] = {
230357,
},
["Choque atronador"] = {
230358,
230360,
230362,
},
["Proyector de barrera"] = {
230366,
230369,
},
["Valla arqueada"] = {
230371,
231948,
231968,
231969,
},
["Salto potenciado\013\010"] = {
230373,
230374,
},
["Descarga gemebunda"] = {
230377,
},
["Tablero del Buscamaleficios"] = {
230378,
},
["Marca de la presa"] = {
230381,
282208,
282209,
468370,
468371,
1231992,
},
["Caza exitosa"] = {
230382,
},
["Hambre acuciante"] = {
230384,
230855,
230920,
234459,
234661,
467237,
467239,
},
["Has pisado una mina"] = {
230386,
},
["Construir nido"] = {
230387,
},
["Manto de Phloem"] = {
230388,
},
["Crear manto"] = {
230395,
230447,
},
["Hoja regurgitada"] = {
230396,
},
["Pluma de marfil"] = {
230398,
},
["Halcón zancudo de marfil"] = {
230401,
},
["Un ganador eres tú"] = {
230406,
230448,
230449,
230450,
230451,
320672,
},
["Misiones del mundo de los Helarjar"] = {
230408,
},
["Salto Velo de Bruma"] = {
230424,
230425,
},
["Filtrando energía vil"] = {
230431,
},
["Amante celoso"] = {
230436,
},
["Golpe apabullante"] = {
230438,
296976,
},
["Pincho infernal"] = {
230439,
233019,
233021,
233050,
233055,
233514,
241872,
},
["Puesto de control"] = {
230440,
272975,
276709,
328615,
},
["Barrido devastador"] = {
230442,
237599,
},
["Escudero obediente"] = {
230443,
},
["Brutito obediente"] = {
230444,
},
["Marcar Marchitos"] = {
230445,
231699,
},
["Pequeño fracaso"] = {
230446,
},
["Marcar aprendiz"] = {
230457,
},
["Iniciando partida de Buscamaleficios"] = {
230459,
230460,
230461,
230462,
230463,
293516,
},
["Romper Lanza Negra"] = {
230467,
},
["Forjando Lanza Negra"] = {
230470,
},
["Tracking Quest"] = {
230474,
230874,
230909,
230933,
231868,
231933,
231934,
232823,
247027,
247077,
247115,
247140,
247169,
247204,
247337,
357754,
359465,
403674,
403675,
430702,
438423,
438424,
438425,
438426,
438427,
438428,
438429,
438430,
438431,
438432,
438433,
470833,
},
["Toga de Raethas"] = {
230478,
},
["Chalupa"] = {
230479,
230480,
230481,
230483,
},
["Arremetida retumbante"] = {
230482,
},
["Suelo retumbante"] = {
230488,
317808,
406026,
},
["Destruir cristal vil"] = {
230489,
},
["Sombrero de Lobos"] = {
230498,
},
["Bendición de purificación"] = {
230499,
},
["Draco capturado"] = {
230506,
},
["Canal vanidoso"] = {
230507,
},
["Destruir cañón vil"] = {
230670,
242721,
},
["Experimentos Alma Vil"] = {
230671,
},
["Invocar a Marchito"] = {
230673,
230674,
230850,
230851,
230853,
230854,
231026,
231027,
231028,
231865,
},
["Activador de área de Fuego vil"] = {
230743,
},
["Invocar a Marchito hambriento"] = {
230840,
230841,
},
["Iniciar ronda"] = {
230842,
},
["Iniciar experimento"] = {
230843,
230969,
},
["Basilisco fornido de camorrista"] = {
230844,
},
["Abalorio de escudero fanfarrón"] = {
230846,
},
["Abalorio de brutito fanfarrón"] = {
230847,
},
["Crear sombrero"] = {
230849,
},
["Cancelar la partida"] = {
230858,
},
["Vínculos infernales"] = {
230869,
},
["Barril correcto seleccionado"] = {
230877,
},
["Barril equivocado seleccionado"] = {
230878,
},
["Elegir barril"] = {
230882,
},
["Experimento avanzado"] = {
230883,
},
["Iniciar una ronda"] = {
230884,
},
["Inicia una ronda"] = {
230891,
},
["Poni vanidoso"] = {
230894,
},
["Alma vil"] = {
230901,
},
["Ronda exitosa"] = {
230902,
},
["Lobo vanidoso"] = {
230904,
},
["Juego completado"] = {
230907,
231959,
231960,
231961,
231962,
},
["Ronda fracasada"] = {
230910,
},
["Bonus de tiempo"] = {
230923,
350441,
},
["Orbe"] = {
230932,
265315,
265348,
269487,
269756,
326713,
326769,
326770,
329249,
334774,
423277,
423278,
423279,
423280,
423281,
423282,
423283,
423284,
423285,
459829,
1232134,
1303580,
1303583,
},
["Tambores de la montaña"] = {
230935,
230936,
230954,
230955,
},
["Desactivar cristales"] = {
230937,
},
["Libro"] = {
230940,
465654,
},
["Mu"] = {
230942,
},
["Invocar sirviente diablillo"] = {
230943,
230944,
},
["Llamar a los sirvientes"] = {
230945,
274255,
274256,
},
["Sonda de maná"] = {
230946,
230948,
},
["Oscuridad encubridora"] = {
230950,
230959,
},
["Relámpago Ley"] = {
230953,
},
["Cuerno de toro"] = {
230957,
},
["Cadenas de destierro"] = {
230958,
231147,
231155,
231157,
231158,
},
["El nivel secreto de las vacas"] = {
230964,
230965,
},
["Desterrar sombra"] = {
230968,
232750,
},
["Resistencia vil"] = {
230970,
},
["Prontitud temporal"] = {
230975,
252472,
},
["Canalización de Xylem"] = {
230977,
},
["Contador de diablillo"] = {
230984,
},
["Entrar"] = {
230986,
},
["Sable de maná de arcanista"] = {
230987,
},
["Escorpión de guerra sañoso"] = {
230988,
},
["Anteojos de vista Ley"] = {
230998,
},
["El jarrón del maestro"] = {
231000,
},
["Garfas con púas"] = {
231003,
},
["Emanaciones Arcanas"] = {
231005,
},
["Instructor Marchito"] = {
231014,
},
["Saco de suministros para mascotas roto"] = {
231015,
},
["Águila ratonera albina"] = {
231017,
},
["Golpe congelante"] = {
231029,
},
["Recrecimiento mejorado"] = {
231032,
},
["Sanación persistente"] = {
231040,
},
["Explosión de fuego"] = {
231043,
231044,
},
["Seleccionador de hechizos"] = {
231045,
},
["Fuego solar mejorado"] = {
231050,
},
["Acechar mejorado"] = {
231052,
405834,
},
["Analizando energía Ley"] = {
231062,
},
["Garras despiadadas"] = {
231063,
},
["Reflejos de relámpago"] = {
231065,
},
["Golpe de roca"] = {
231086,
231124,
},
["Invocar Marchitos resistentes"] = {
231090,
231093,
},
["Configuración del cazador de demonios"] = {
231104,
},
["Tesoros de la Costa Abrupta"] = {
231115,
},
["Flor morada"] = {
231129,
},
["Mochila diminuta"] = {
231142,
300933,
},
["Cuchara sucia"] = {
231143,
},
["Dientes falsos"] = {
231144,
},
["Aura de Escudo vil"] = {
231145,
},
["Escudo vil de criatura"] = {
231153,
},
["Salto del cielo"] = {
231166,
231167,
231168,
231173,
231179,
},
["Languidez Arcana"] = {
231174,
},
["Radiación vil inferior"] = {
231186,
},
["Cañón de fuego vil"] = {
231187,
231189,
231216,
231217,
231218,
231219,
231220,
231221,
},
["Vendar a matriarca"] = {
231191,
231197,
231198,
231199,
},
["Invocar a invasor"] = {
231192,
},
["Prelanzamiento de Teletransporte"] = {
231202,
237661,
361505,
},
["Dar orden a Marchito"] = {
231207,
},
["Estado de runa lunar"] = {
231210,
231236,
231239,
},
["Estado de runa de las Sombras"] = {
231211,
231235,
231238,
},
["Drenar vileza"] = {
231212,
231232,
231234,
231240,
234437,
},
["Prole de dardo solar"] = {
231215,
},
["Golpes torrenciales"] = {
231222,
231225,
231233,
231514,
231518,
},
["Marcar runa"] = {
231224,
243860,
},
["Cambio de runa"] = {
231227,
231237,
231246,
243858,
243864,
243867,
},
["Conjuro reforzador"] = {
231248,
},
["Refuerzo Arcano"] = {
231250,
},
["Runa desgarradora"] = {
231251,
},
["Meteorito Arcano"] = {
231254,
231258,
231406,
231407,
231408,
},
["Tiene esbirro"] = {
231259,
},
["Leche de cabra agria y caliente"] = {
231260,
},
["Niebla de guerra"] = {
231275,
239469,
284312,
286851,
301197,
354076,
},
["Proyectiles"] = {
231301,
},
["Caja de herramientas"] = {
231302,
},
["Alma de clarividencia"] = {
231306,
},
["Invocar siervo óseo"] = {
231312,
},
["Azote arcanético"] = {
231314,
231316,
},
["Compulsión halagadora"] = {
231315,
231331,
},
["Girocóptero"] = {
231322,
238596,
},
["Tomo"] = {
231323,
433920,
433921,
433922,
434007,
434008,
434009,
434011,
434012,
434013,
434461,
},
["Piroexplosión definitiva"] = {
231324,
},
["Bilis cáustica"] = {
231325,
231327,
275156,
275159,
275170,
},
["Recuperar tarjeta perforada"] = {
231326,
},
["Deflagración terminal"] = {
231330,
231332,
231528,
},
["Bastión Celestial"] = {
231335,
},
["Inmersión vil"] = {
231336,
},
["Montar en sable de la noche"] = {
231347,
},
["Punición radiante"] = {
231350,
231355,
},
["Descarga de la Fuente de la Noche"] = {
231352,
231737,
231741,
231742,
233545,
},
["Eco de radiancia"] = {
231357,
},
["Transformar Valarjar"] = {
231360,
231451,
},
["Breaking Out: Hidden Kill Credits to Player on Login Area-Assigned Aura"] = {
231371,
},
["Poder del Alto Señor"] = {
231372,
},
["Invocar cubo de memoria"] = {
231375,
},
["Golpe de centinela"] = {
231381,
273610,
278214,
278215,
424217,
424241,
},
["Ráfaga desgarradora"] = {
231382,
},
["Reprensión divina"] = {
231383,
406155,
},
["Descarga divina"] = {
231385,
251614,
},
["Embate de tentáculo activo"] = {
231386,
},
["Aura de prevención de Escudo de alma"] = {
231387,
232760,
},
["_JKL - test merge"] = {
231389,
},
["Escindir el vínculo"] = {
231391,
},
["Sirvienta esclava"] = {
231394,
231398,
},
["Erupción ardiente"] = {
231395,
233025,
381774,
},
["Teletransporte a: Terraza Lunaeterna"] = {
231400,
231401,
},
["Alma esclavizada"] = {
231409,
},
["Hechizo pequeño de vida"] = {
231415,
},
["Cercenador corrosivo"] = {
231416,
231417,
231418,
231420,
},
["Hechizo pequeño de inercia"] = {
231422,
},
["Hechizo de fuerza"] = {
231423,
},
["Hechizo de destreza"] = {
231424,
},
["Larry Soul"] = {
231425,
},
["Vermis de ascuas humeante"] = {
231428,
},
["Presagio mortífero de los Hojas de las Sombras"] = {
231434,
240982,
},
["Destrero dorado de los Altos Señores"] = {
231435,
241853,
},
["Forma de alalunar de los Archidruidas"] = {
231437,
241857,
243612,
243616,
243619,
243719,
},
["Tempestad enfurecida de los Clarividentes"] = {
231442,
241852,
},
["Arremetida desafiante"] = {
231448,
},
["Vista previa de armadura dorada"] = {
231449,
},
["Tromba radiante"] = {
231452,
231455,
},
["Destruir púa de la aflicción"] = {
231457,
},
["Pedrea"] = {
231464,
231467,
231469,
231552,
},
["Teletransporte de Elisande"] = {
231470,
},
["Salva de nieve"] = {
231487,
},
["Esclavizar alma"] = {
231497,
233874,
240235,
},
["Haz de púa de la aflicción"] = {
231498,
231516,
},
["Gran hechizo de la serpiente"] = {
231502,
},
["Gran hechizo de adepto"] = {
231503,
},
["Portal a la ciudad"] = {
231504,
231505,
350944,
471236,
1277185,
},
["Colocación de bomba"] = {
231508,
},
["Hechizo de veneno"] = {
231510,
},
["Boost Experience - Gryphon Safety Timer"] = {
231511,
},
["Boost Experience - Gryphon Safety Timer - Teleport"] = {
231515,
},
["Presagio letal de los Hojas de las Sombras"] = {
231523,
},
["Presagio funesto de los Hojas de las Sombras"] = {
231524,
},
["Presagio carmesí de los Hojas de las Sombras"] = {
231525,
},
["Pelota de mates púrpura"] = {
231529,
},
["Runa de tortura"] = {
231531,
},
["Descarga electrificante"] = {
231532,
},
["Interrumpir runa"] = {
231534,
},
["Golpe castigador"] = {
231535,
1297675,
1297677,
},
["Reacción a la fuerza: Demonios"] = {
231537,
},
["Cuerda con trampa"] = {
231539,
231540,
231553,
1242834,
},
["Luz de alivio"] = {
231542,
},
["Excitación mejorada"] = {
231546,
},
["Hoja divina"] = {
231547,
251605,
},
["La bestia interior"] = {
231548,
},
["Arpón mejorado"] = {
231550,
},
["Romper enfoque"] = {
231559,
231563,
231920,
243820,
243821,
243822,
},
["Helyatosis"] = {
231561,
235130,
},
["Corte en arco"] = {
231564,
},
["Actualización de progreso"] = {
231566,
},
["Kro'nak aparece"] = {
231569,
},
["Aliento de draco"] = {
231570,
231571,
231572,
231573,
231574,
231575,
},
["Escultural"] = {
231576,
231591,
231597,
231599,
285948,
},
["Teletransporte a mazmorra de BDG"] = {
231585,
232526,
232536,
233379,
233380,
234517,
284249,
306975,
324186,
337212,
361511,
},
["Destrero vengativo de los Altos Señores"] = {
231587,
},
["Destrero vigilante de los Altos Señores"] = {
231588,
},
["Destrero valeroso de los Altos Señores"] = {
231589,
},
["Colocando ofrenda"] = {
231600,
1239490,
},
["Vivificar mejorado"] = {
231602,
},
["Invocar a Karam"] = {
231614,
231615,
},
["Retirar a Karam"] = {
231616,
},
["Amenazas ocultas"] = {
231621,
},
["Marcador de disparo recibido"] = {
231624,
},
["Bonus de pieza de armadura de torso"] = {
231626,
},
["Cuerno de la vermis de escarcha"] = {
231628,
231629,
363344,
},
["Oleada de ¡Subidón!"] = {
231631,
},
["Fuente de esencia"] = {
231633,
353937,
},
["Indumentaria: vestimentas de los Muertos Elegidos"] = {
231638,
231671,
231672,
231673,
},
["Crear manifiesto"] = {
231641,
},
["Torre de Radiancia"] = {
231642,
},
["Simular vida"] = {
231649,
231734,
233144,
},
["Mate"] = {
231651,
},
["Desactivar largo alcance"] = {
231658,
},
["Desactivar alcance de mate"] = {
231660,
},
["¡Subidón!"] = {
231662,
470248,
470251,
470252,
470253,
470254,
},
["Diseñar vida"] = {
231664,
231936,
231983,
232008,
232009,
},
["Rozzeleth está cerca"] = {
231666,
},
["Irrupción radiante"] = {
231667,
},
["Indumentaria: atuendo de los Muertos Elegidos"] = {
231674,
231675,
231676,
231677,
},
["Indumentaria: cadenas de los Muertos Elegidos"] = {
231678,
231679,
231680,
231681,
},
["Indumentaria: placas funerarias de los Muertos Elegidos"] = {
231683,
231684,
231685,
231686,
},
["Sprint mejorado"] = {
231691,
},
["Vuelo a la Costa Abrupta"] = {
231695,
},
["JR visto"] = {
231697,
},
["Almas crecientes cosméticas"] = {
231700,
},
["Elementos de Fuego"] = {
231704,
},
["Corte abrasador"] = {
231708,
},
["Emitiendo energía: Fuego"] = {
231717,
237279,
},
["Nervios entumecidos"] = {
231719,
},
["Inspeccionar orbe de visión de la Vigía del ocaso"] = {
231720,
},
["Vida simulada"] = {
231724,
231767,
232355,
232362,
232363,
232365,
232366,
232367,
232369,
232370,
234172,
},
["Invocar jefe asesino"] = {
231728,
},
["Humo desorientador"] = {
231730,
},
["Teletransporte al Crisol Lunar"] = {
231740,
},
["Vientos arcanos"] = {
231747,
231759,
},
["Suplicando"] = {
231748,
},
["Esperando sentencia"] = {
231751,
},
["Portal: Costa Abrupta"] = {
231757,
},
["Listo para la Costa Abrupta"] = {
231760,
},
["Disipar runas"] = {
231761,
},
["Sensores de precisión"] = {
231764,
},
["Escudo infernal"] = {
231769,
},
["Mordedura cruenta"] = {
231772,
231774,
},
["Ira demoníaca"] = {
231778,
240934,
474197,
1223533,
},
["Albóndiga hambriento"] = {
231779,
231782,
},
["Enjambre Vuelovil"] = {
231781,
},
["Fase de muerte"] = {
231783,
244525,
270429,
297169,
},
["Tónico \"Kuratodo\" de La Corona"] = {
231784,
},
["Tiro de mate"] = {
231789,
},
["Conflagrar mejorado"] = {
231793,
},
["Ola de Fuego 01"] = {
231797,
},
["Ola de Fuego 02"] = {
231805,
},
["Ola de Fuego 03"] = {
231806,
},
["Ola de Fuego 04"] = {
231807,
},
["Ola de Fuego 05"] = {
231808,
},
["Drenar memoria"] = {
231810,
},
["Pelota de mates verde"] = {
231813,
},
["Pelota de mates naranja"] = {
231814,
},
["Ahogamiento de cultor"] = {
231815,
},
["Tirón de cultor"] = {
231816,
},
["Zarandeo"] = {
231823,
314878,
},
["Canal Sagrado"] = {
231825,
245688,
279250,
468602,
},
["Hoja de cólera"] = {
231832,
281178,
},
["Colocar bomba Arcana"] = {
231839,
231840,
},
["Arte de la guerra"] = {
231843,
267344,
317912,
406064,
406086,
1299636,
},
["Mordedor de Guarm"] = {
231846,
235900,
},
["Usar gema"] = {
231849,
},
["Caída dimensional"] = {
231851,
},
["Erupción funesta"] = {
231862,
231863,
},
["Gema activada"] = {
231864,
232268,
232269,
232270,
},
["Protección de Marchito"] = {
231866,
},
["Fuga desagradable"] = {
231867,
231875,
231879,
231884,
},
["Vínculo de makaku"] = {
231869,
},
["Soltar hueso"] = {
231874,
231913,
232036,
235737,
},
["Transformación vil enloquecida"] = {
231897,
},
["Boca seca"] = {
231901,
242395,
},
["Cambios de humor"] = {
231903,
231905,
},
["Atender heridas"] = {
231904,
239950,
},
["Flagelo de Albóndiga"] = {
231908,
},
["Cancelar elementos de aplicación de Fuego"] = {
231909,
},
["Choque prismático"] = {
231914,
},
["Escudo de mina terrestre"] = {
231919,
},
["Implantes oculares"] = {
231921,
},
["Teletransportar demonio"] = {
231927,
465783,
},
["Chispa de maná"] = {
231939,
},
["Potenciar portal"] = {
231942,
334994,
353540,
358684,
},
["Condensador de arco oscilante"] = {
231943,
},
["Colocando disruptor"] = {
231944,
},
["Arco inferior"] = {
231945,
},
["Arco uniforme"] = {
231946,
},
["Arco superior"] = {
231947,
},
["Arinor aparece"] = {
231951,
},
["Pechera del presagiado"] = {
231953,
},
["Guantes del presagiado"] = {
231954,
},
["Yelmo del presagiado"] = {
231955,
},
["Leotardos del presagiado"] = {
231956,
},
["Sobrehombros del presagiado"] = {
231957,
},
["Capa del presagiado"] = {
231958,
},
["Tribuna"] = {
231970,
281846,
},
["Invocar disco de Fuego"] = {
231972,
},
["Invocar disco de Escarcha"] = {
231973,
},
["Invocar disco Arcano"] = {
231974,
},
["Aceleración temporal"] = {
231980,
363379,
383418,
396195,
396204,
417581,
467768,
1230571,
},
["Barrera Arcana de reposición"] = {
231982,
},
["Colgante Piedramácula"] = {
231984,
},
["Elementos de los Arcano"] = {
231986,
},
["Cancelar aplicación de elementos de lo Arcano"] = {
231988,
},
["Destrucción Sagrada"] = {
231989,
232001,
},
["Elementos de escarcha"] = {
231992,
},
["Cancelar elementos de aplicación de Escarcha"] = {
231994,
},
["Glifo de Leal corcel"] = {
231996,
232275,
},
["Leal corcel"] = {
231997,
},
["Abrasión dentada"] = {
231998,
},
["Cancelar Diseñar vida"] = {
232005,
},
["Volar a Mardum"] = {
232013,
},
["Capa de runas brillantes"] = {
232025,
241048,
241062,
},
["Ola de Escarcha 01"] = {
232029,
},
["Ola de Escarcha 02"] = {
232030,
},
["Ola de Escarcha 03"] = {
232031,
},
["Ola de Escarcha 04"] = {
232032,
},
["Ola de Escarcha 05"] = {
232033,
},
["Emitiendo energía: Escarcha"] = {
232034,
237283,
},
["Campo de lanzamiento"] = {
232041,
245081,
},
["Firmeza heroica"] = {
232043,
},
["Hueso astillante"] = {
232048,
232050,
},
["Agarre apestado"] = {
232051,
232052,
232053,
},
["Muro de energía"] = {
232058,
},
["Suelo de energía"] = {
232059,
},
["Potenciación sagrada"] = {
232067,
},
["Espíritu liberado"] = {
232069,
263291,
},
["Libro en estantería"] = {
232070,
},
["Libro demasiado grande"] = {
232071,
},
["Activar baliza de pulso Ley"] = {
232082,
},
["Encontrar objetivo de Carrerilla"] = {
232110,
},
["Dando fruta"] = {
232112,
},
["Golpes agostadores"] = {
232114,
335487,
},
["Portal de las Tierras de Fuego"] = {
232115,
232116,
232119,
232120,
},
["Transformación: vil"] = {
232133,
232140,
},
["Punzada sangrienta"] = {
232135,
},
["Tenedores deslumbrantes"] = {
232137,
232142,
232144,
},
["Engendrar araña reptapeñones"] = {
232138,
},
["Sentidos demoníacos"] = {
232143,
},
["¡Kara Kazham!"] = {
232153,
232154,
},
["Servicio espectral"] = {
232156,
},
["Descarga helada"] = {
232174,
},
["Fauces voraces"] = {
232183,
232184,
},
["Rugido de orden"] = {
232192,
239425,
239426,
239427,
448847,
1300220,
1300229,
1300245,
},
["Invocar elementales de tiempo pequeños"] = {
232193,
232194,
},
["Extraña bola de energía"] = {
232195,
},
["Pólvora vil"] = {
232196,
},
["Atropello rabioso"] = {
232197,
232224,
},
["Teletransporte a: Cámara de Pruebas de Oculeth"] = {
232201,
},
["Invocar sanamareas"] = {
232204,
},
["Tajo demoníaco"] = {
232212,
},
["Digno"] = {
232214,
355794,
356415,
},
["Golpes viles"] = {
232220,
232221,
232223,
},
["Hervir"] = {
232225,
391195,
},
["Cerrar falla inestable"] = {
232228,
},
["Desgarro espiritual"] = {
232231,
232236,
232237,
1259255,
1273097,
1297110,
1301863,
},
["En máxima alerta"] = {
232234,
1224465,
},
["Dominar alma"] = {
232246,
},
["Guitarra de doce cuerdas"] = {
232247,
232592,
232596,
232597,
232598,
232599,
},
["La huida: Explosión en la prisión Illidari"] = {
232248,
},
["Invocar Marchitos malos"] = {
232251,
},
["Acometida jurásica"] = {
232252,
232261,
232267,
1259083,
1259085,
},
["Forzar a invocador a invocar Marchitos malos"] = {
232253,
},
["Esencia de titán"] = {
232255,
232258,
},
["Ataque de magia vil"] = {
232259,
},
["Beneficio de Carrerilla"] = {
232266,
},
["Sangre corrupta vil"] = {
232272,
},
["Engranaje motorizado en el sentido de las agujas del reloj"] = {
232276,
},
["Engranaje en el sentido contrario a las agujas del reloj"] = {
232280,
},
["Teletransporte a Elisande"] = {
232281,
232284,
},
["Engranaje en el sentido de las agujas del reloj"] = {
232283,
},
["Aturdimiento jurásico"] = {
232285,
},
["Teletransporte a Cámaras"] = {
232286,
232287,
},
["Teletransporte a Gul'dan"] = {
232291,
232292,
},
["Determinación jurásica"] = {
232293,
},
["Viaja a El Ojo de la Eternidad"] = {
232296,
},
["Distancia de visión"] = {
232299,
},
["Cancelar distancia de visión"] = {
232300,
},
["Prueba de los Elegidos"] = {
232301,
},
["Dentro"] = {
232304,
},
["Aplastamiento abisal"] = {
232305,
232306,
},
["Controlador de V.O"] = {
232314,
},
["Explosión de llama vil"] = {
232315,
},
["Flema de llama vil"] = {
232316,
232317,
232318,
232319,
232320,
},
["Tomo diabólico de vínculo"] = {
232323,
},
["Contagio vil"] = {
232326,
233070,
233074,
233376,
235860,
390279,
},
["Asedio a la puerta - Introducción"] = {
232328,
},
["Asedio a la puerta - Introducción, limpieza"] = {
232329,
},
["Bengala ancestral"] = {
232332,
},
["Nacido de la tormenta"] = {
232341,
},
["Tótem de canal de sanación"] = {
232343,
232383,
232396,
},
["Tótem de resguardo"] = {
232344,
232377,
},
["Tótem vigorizador"] = {
232345,
232387,
},
["Reunión de los Kvaldir"] = {
232346,
},
["Invocar a Kor'vas"] = {
232347,
},
["Kor'vas Sangrespina está cerca"] = {
232348,
},
["Tótem de ferocidad"] = {
232349,
232380,
},
["Invocar a Vandel"] = {
232351,
},
["Lady S'theno"] = {
232353,
235506,
235507,
235508,
235509,
},
["Scott's Fireball"] = {
232356,
},
["Puño de magma"] = {
232360,
298969,
298971,
338331,
372311,
372372,
393520,
393528,
},
["Scott's Fire Nova"] = {
232372,
},
["Vientos punzantes"] = {
232373,
},
["Reflejo oscuro"] = {
232374,
232386,
232388,
232390,
324094,
},
["Ola glacial"] = {
232376,
},
["Armonía astral"] = {
232378,
},
["Reunir energía"] = {
232379,
253407,
1228108,
1228140,
},
["Reflejo oscuro cosmético"] = {
232389,
},
["Hueso favorito de Guarm"] = {
232391,
232393,
},
["Sable de llamas primigenio"] = {
232405,
},
["Skybox de la Legión"] = {
232407,
},
["Corcel de cólera caótico de los Señores abisales"] = {
232412,
241851,
},
["Interrumpiendo líneas Ley"] = {
232413,
},
["Axión corrupto"] = {
232449,
232450,
232452,
},
["Soplar mrgrglhjorn"] = {
232454,
},
["Salir de estancia continua"] = {
232456,
},
["Teletransporte a: Bastión Nocturno"] = {
232457,
232539,
262338,
265577,
},
["Invocar a Minerva"] = {
232458,
236456,
},
["Marcar madre"] = {
232459,
},
["Minerva está cerca"] = {
232460,
},
["Disco flotante de aprendiz"] = {
232461,
},
["Teletransporte a: entrada de banda"] = {
232470,
},
["Reproducir escena 1"] = {
232480,
232486,
},
["Odio oscuro"] = {
232488,
},
["Perturbación temporal"] = {
232491,
},
["Teletransporte a mazmorra de BDG de Brian"] = {
232492,
},
["Absorción de llamas"] = {
232498,
},
["Invocar antorcha de las Sombras"] = {
232505,
},
["Encontrar antorchas de las Sombras"] = {
232507,
},
["Carga hacia la antorcha"] = {
232509,
},
["Reproducir escena 2"] = {
232515,
232516,
},
["Resucitar a Daumyr"] = {
232517,
236415,
},
["Cancelar barra de temporizador"] = {
232518,
},
["Gusano del abismo"] = {
232519,
},
["Tortuga de guerra sañosa"] = {
232523,
232525,
},
["Ocaso estelar"] = {
232546,
410544,
410559,
},
["Astromancer Stars Pre-Combat Visual [DO NOT TRANSLATE]"] = {
232550,
},
["Minerva: Montar en madre de linaje"] = {
232561,
},
["Reproducir escena 3"] = {
232562,
232563,
},
["Comprobación de cañón de cubierta de El Abrasacielos"] = {
232564,
},
["Forzar lanzamiento: Comprobación de cañón de cubierta de El Abrasacielos"] = {
232565,
},
["Rayo agostador"] = {
232569,
233295,
236880,
236885,
236955,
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
["Lluvia de ascuas"] = {
232574,
232634,
236921,
236929,
236934,
},
["Bloqueo de puerta"] = {
232575,
},
["Teletransporte de Odyn"] = {
232580,
232581,
},
["Teletransporte seleccionado"] = {
232582,
232583,
},
["Reproducir escena 4"] = {
232589,
232590,
},
["Lista para el despegue"] = {
232595,
},
["Crear misiones de semana 2"] = {
232603,
},
["Crear misiones de semana 3"] = {
232604,
},
["Prisma de almas de los Illidari"] = {
232607,
},
["Aparición visual de Illidan en Helheim"] = {
232611,
},
["Corcho de Pepe de madera"] = {
232613,
},
["Visibilidad de Kor'vas en el balcón"] = {
232619,
},
["Manipular fragmento de alma"] = {
232626,
232627,
},
["Seguidora: Lady S'theno"] = {
232628,
},
["Caída dimensional a mitad de caída"] = {
232630,
},
["Mascarada: sable de maná"] = {
232641,
},
["Disfraz de sable de maná de arcanista"] = {
232644,
},
["Roedor de tamaño común"] = {
232648,
},
["Aturdimiento de fragmento de alma"] = {
232651,
232655,
},
["Poder fenomenal"] = {
232656,
267179,
280351,
361364,
},
["Teletransporte a: El Martillo Vil"] = {
232657,
},
["Paranoico"] = {
232658,
233292,
290021,
},
["Una noche en Karazhan"] = {
232663,
},
["Título de rector"] = {
232676,
},
["Marcar pozo de almas 0"] = {
232688,
},
["Marcar pozo de almas 1"] = {
232689,
},
["Marcar pozo de almas 2"] = {
232690,
},
["Marcar pozo de almas 3"] = {
232691,
},
["Marcar pozo de almas 4"] = {
232693,
},
["Marcar pozo de almas 5"] = {
232694,
},
["Teletransporte al Patio"] = {
232702,
232703,
},
["Teletransporte a las Catacumbas"] = {
232704,
232705,
},
["Transformar - Jefe de Guerra"] = {
232710,
},
["Transformar - Necrólito"] = {
232711,
},
["Transformar - Brujo"] = {
232712,
},
["Transformar - Lobo"] = {
232713,
},
["Jefe vrykul: Montar en draco"] = {
232714,
},
["Montura de Lanzamiento inverso"] = {
232720,
},
["Tornado cortante"] = {
232722,
232723,
232732,
234547,
234548,
234809,
234821,
},
["Hinchazón de bilis"] = {
232726,
},
["Portón de la muerte del Foso de Saron"] = {
232727,
},
["Fauces devoradoras"] = {
232745,
232819,
232884,
232886,
233389,
234621,
244561,
247116,
247117,
247120,
287509,
},
["Atraer a Sarukel"] = {
232746,
},
["Ácido de hidra"] = {
232754,
234332,
},
["Invocar a Ossunet"] = {
232756,
},
["Llamar a Vellius"] = {
232757,
},
["Mente dominada"] = {
232759,
},
["Marcar Señor del Terror"] = {
232762,
},
["Disminución de Escudo de alma"] = {
232763,
},
["Masquerade Completed - Criteria Check"] = {
232768,
},
["Piedramácula reclamada"] = {
232778,
232815,
232817,
},
["Enfermo de energía vil"] = {
232812,
},
["Aura de piedra vil"] = {
232813,
},
["¡Te elijo a ti!"] = {
232828,
232831,
},
["Restablecer apariencia de Hati"] = {
232830,
},
["Centelleo curioso"] = {
232847,
},
["¡Choca!"] = {
232854,
},
["Aterrizaje seguro"] = {
232856,
338335,
},
["Golpe colérico"] = {
232858,
},
["Furia de los cielos"] = {
232859,
232860,
232861,
340708,
384656,
},
["Completar vuelo"] = {
232863,
232864,
},
["Picoteo"] = {
232867,
232871,
},
["Teletransporte: Costa Abrupta"] = {
232870,
},
["7.1 Raid Trial of Valor - Artifact Power - Boss 01"] = {
232873,
},
["Esencia de Niuzao"] = {
232876,
232877,
},
["Retirar a Picoteo"] = {
232878,
},
["Completamente cargado"] = {
232880,
401169,
409539,
},
["Devorar por completo"] = {
232885,
240430,
240438,
243005,
},
["Teletransporte a: Prueba del Valor"] = {
232892,
},
["[DND] Cleanup"] = {
232895,
},
["Bombardeo de Fuego vil"] = {
232898,
233743,
233751,
},
["Tinta inficionada"] = {
232902,
232903,
232905,
232913,
232916,
232918,
233302,
234178,
},
["Esconder a Kor'vas"] = {
232904,
},
["Nube de nevasca"] = {
232907,
},
["Nube de nevasca (grande)"] = {
232908,
},
["Volar a la Cervecería del Trueno"] = {
232910,
},
["[DNT] Arluelle Interact"] = {
232911,
},
["Tinta asquerosa"] = {
232919,
},
["Sombrero genérico rojo del Festival de Invierno"] = {
232920,
},
["Viajar a la Cervecería del Trueno en cometa"] = {
232926,
},
["Subida 2.0 [Cazador | Supervivencia] - Vigía"] = {
232927,
},
["Actualizar auras de zona, cambio de fase e interacciones"] = {
232929,
},
["Limpiar Algo no va bien..."] = {
232976,
},
["D'Bynn"] = {
232980,
233541,
236560,
},
["Pisotear larva adácica"] = {
232981,
},
["Sombrero de la Fiesta de la Cerveza"] = {
232983,
},
["Cosmético: canalización de magia de Omni"] = {
232992,
},
["Extraer poder: mítico: limpia"] = {
233002,
},
["Aura de llama vil"] = {
233004,
241990,
242012,
251414,
251418,
252013,
253611,
},
["Apuntando"] = {
233007,
387778,
391541,
413593,
422992,
464460,
464469,
465567,
1216299,
1250044,
},
["Invocar tonelero pandaren"] = {
233014,
},
["Meñique arqueado"] = {
233027,
},
["Contención de cadáver"] = {
233029,
233033,
},
["RPP de 7.1: Salto a Suramar"] = {
233032,
},
["Invocar Murgulis"] = {
233047,
233049,
},
["Deflagración de puerta de cervecería"] = {
233051,
},
["[DNT] Quest Fix for Broken Warlock Dest Artifacts"] = {
233056,
},
["Quemadura infernal"] = {
233062,
233078,
233090,
},
["Saludo del campeón"] = {
233069,
},
["Armadura abrasiva"] = {
233071,
},
["Bacalao máculo"] = {
233072,
},
["Hide Ward A"] = {
233076,
},
["Ward Visual"] = {
233077,
},
["Marcar a Almai"] = {
233079,
},
["¡Quémalo!"] = {
233080,
266132,
},
["Eye of Aman'thul Ward Tracing"] = {
233087,
},
["Palabra de las Sombras"] = {
233095,
},
["Cura sin probar"] = {
233099,
233100,
233105,
233106,
},
["Pez detectado"] = {
233109,
},
["Soltar comida para múrlocs"] = {
233115,
233116,
},
["Recordatorio incierto"] = {
233117,
234814,
},
["Malfurion: Montar en Malorne"] = {
233118,
},
["Bacalao máculo ardiente"] = {
233120,
},
["Zemorath aparece"] = {
233125,
},
["Transformación de mascota de duelo"] = {
233130,
},
["Ojos del triunvirato"] = {
233136,
},
["Tormenta preparada"] = {
233137,
233139,
},
["Misiones de arqueología"] = {
233138,
233149,
},
["Teletransporte de salida secreta"] = {
233151,
233152,
},
["Marcar bruto naga"] = {
233157,
},
["Semilla de oscuridad"] = {
233164,
233248,
},
["Mage - Follower Visibility Aura"] = {
233169,
},
["Someter mente"] = {
233171,
233174,
233186,
233187,
233212,
},
["Invocar a cervecera Almai"] = {
233172,
},
["Cervecera Almai"] = {
233173,
},
["Cepillado"] = {
233179,
},
["Engendro de Gzzaj"] = {
233185,
233197,
233198,
233199,
},
["Bebiendo brebaje de tormenta"] = {
233188,
},
["Agitación demoníaca"] = {
233196,
233201,
233205,
233963,
236370,
243152,
243161,
243164,
243165,
243168,
},
["Oculto en las sombras"] = {
233206,
234705,
239428,
239429,
239454,
},
["Invocar a Sigryn"] = {
233207,
233208,
240397,
240503,
},
["Meteoritos de fragmento vil"] = {
233213,
235855,
247925,
},
["Meteorito de fragmento vil"] = {
233214,
233216,
235853,
235854,
247924,
247926,
1247011,
1270409,
},
["Legado de Skovald"] = {
233222,
},
["Persecución horripilante"] = {
233224,
233225,
233226,
233227,
236110,
236111,
},
["Flagelo agostador"] = {
233228,
},
["Red de asesino"] = {
233230,
},
["Koi con escamas Ley"] = {
233232,
},
["Salto del balcón"] = {
233233,
233238,
},
["¡Con un arma!"] = {
233239,
},
["Beber brebaje de tormenta"] = {
233241,
},
["Tregua temporal"] = {
233251,
236683,
308828,
},
["Abrazo del eclipse"] = {
233263,
233264,
},
["Gracia de Aviana"] = {
233265,
},
["Lluvia de azufre"] = {
233266,
233285,
238587,
238588,
238659,
},
["Estrella devastadora"] = {
233269,
233272,
233274,
233279,
233281,
233289,
233290,
235943,
1265804,
},
["Glifo de Flor crepuscular"] = {
233275,
233278,
},
["Flor crepuscular"] = {
233277,
},
["Nova devastadora"] = {
233283,
304228,
304229,
304230,
},
["Detonación umbría"] = {
233284,
},
["Planeador"] = {
233286,
233287,
384739,
387566,
401643,
},
["Desgarro de falla"] = {
233303,
1262240,
1262244,
1262246,
1262248,
1263546,
1264465,
1264496,
1264499,
1264512,
},
["Ritmo soso"] = {
233307,
233308,
233309,
},
["Behemoth extraño"] = {
233313,
},
["Suministros para mascotas mojados"] = {
233325,
},
["Artilugio de distracción de pistón"] = {
233329,
},
["Espora del Eterno"] = {
233331,
},
["Mocasín de caverna"] = {
233333,
},
["Colmillo de veneno joven"] = {
233335,
},
["Controlador de Vis"] = {
233338,
},
["Cancelar controlador de Vis"] = {
233339,
},
["En realidad es un druida"] = {
233340,
},
["Alfombra voladora de tejido Ley"] = {
233364,
},
["Reiniciar ordenador"] = {
233369,
},
["Mirada de Aman'thul"] = {
233373,
233375,
233377,
233378,
},
["Brebaje vil"] = {
233384,
233385,
243641,
},
["Ejército extraño"] = {
233386,
233387,
},
["Caballo raro"] = {
233392,
},
["Protección mítica"] = {
233393,
},
["Arma de runas abrumadora"] = {
233394,
},
["Gaviota furiosa"] = {
233398,
},
["Quitar propagación vil"] = {
233399,
239147,
},
["Aluvión vil"] = {
233405,
233407,
251322,
251323,
465606,
465607,
},
["Último baile"] = {
233412,
},
["Guadaña de hueso"] = {
233420,
233423,
},
["Emitiendo energía: Arcana"] = {
233424,
237271,
},
["Barrido de guadaña"] = {
233426,
},
["Golpes gélidos"] = {
233429,
233520,
233548,
233553,
},
["Tormento insoportable"] = {
233430,
243324,
},
["Púas calcificadas"] = {
233431,
233432,
233435,
},
["Aplicando antídoto"] = {
233438,
403254,
},
["Humo de relámpagos"] = {
233440,
233442,
},
["Reformación oscura"] = {
233449,
},
["Activar a Minerva"] = {
233450,
237673,
},
["Invocar barrica de brebaje de tormenta"] = {
233452,
},
["Barrica de brebaje de tormenta"] = {
233453,
235818,
237331,
},
["Volver a invocar a tu mascota de duelo"] = {
233470,
233471,
},
["Cólera de Kruul"] = {
233472,
237381,
237382,
},
["Pesadilla de corruptor vil"] = {
233474,
},
["Gesta de muerte"] = {
233480,
233501,
233793,
234400,
},
["Recuperar energía"] = {
233492,
},
["Aflicción inestable - Contagio"] = {
233494,
285149,
},
["Rastreador de muerte"] = {
233500,
},
["Sobrecargar generadores del motor"] = {
233505,
},
["Aliento de brebaje de tormenta"] = {
233521,
},
["Cuerda de paracaídas"] = {
233525,
},
["Ciénaga torrencial"] = {
233526,
233530,
},
["Raro, raro"] = {
233527,
233536,
},
["Conversación - Parte II"] = {
233528,
},
["Energía recuperada"] = {
233531,
233533,
233552,
},
["Cancel Aura Stack (Override Points)"] = {
233532,
},
["Llamada de sirena"] = {
233535,
},
["Sujetar libro"] = {
233538,
338341,
346606,
},
["BUM"] = {
233546,
},
["Activar pilón"] = {
233555,
},
["Matriz corrupta"] = {
233556,
},
["Noromonde aparece"] = {
233557,
},
["Invocar a clon durmiente"] = {
233561,
},
["Clonar jugador"] = {
233562,
255571,
255572,
255573,
262594,
342876,
},
["Incitar pánico"] = {
233568,
233569,
233570,
237178,
},
["Aplicando raíz de maná"] = {
233571,
},
["Indumentaria: armadura de anillas de Gladiador infame"] = {
233578,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador infame"] = {
233580,
},
["Arraigado en las llamas"] = {
233581,
233582,
},
["Misión actualizada"] = {
233587,
239329,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador infame"] = {
233588,
},
["Detonación de llamarada vil"] = {
233593,
},
["Disfraz de cabeza de dragón rojo"] = {
233594,
},
["Disfraz de cuerpo de dragón rojo"] = {
233598,
},
["Disfraz de cola de dragón rojo"] = {
233599,
},
["Inmunidad a Incitar pánico"] = {
233600,
},
["Infusión de poder vil"] = {
233601,
},
["Indumentaria: armadura de tejido vil de Gladiador infame"] = {
233602,
},
["Indumentaria: armadura de piel de hierro de Gladiador infame"] = {
233603,
},
["Indumentaria: armadura de cuero de Gladiador infame"] = {
233604,
},
["Indumentaria: conjunto de placas de Gladiador infame"] = {
233605,
},
["Indumentaria: armadura de cota guarnecida de Gladiador infame"] = {
233606,
},
["Indumentaria: armadura de satén de Gladiador infame"] = {
233607,
},
["Indumentaria: conjunto escamado de Gladiador infame"] = {
233608,
},
["Indumentaria: armadura de seda de Gladiador infame"] = {
233609,
},
["Indumentaria: armadura de anillas de Gladiador severo"] = {
233610,
233611,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador severo"] = {
233612,
233651,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador severo"] = {
233613,
233653,
},
["Indumentaria: armadura de tejido vil de Gladiador severo"] = {
233615,
233654,
},
["Item Visual - Katoom's Mask"] = {
233616,
},
["Indumentaria: armadura de piel de hierro de Gladiador severo"] = {
233617,
233655,
},
["Indumentaria: armadura de cuero de Gladiador severo"] = {
233618,
233656,
},
["Almas para la piedra de alma: Misil de alma"] = {
233622,
},
["Indumentaria: conjunto de placas de Gladiador severo"] = {
233624,
233657,
},
["Indumentaria: armadura de cota guarnecida de Gladiador severo"] = {
233625,
233658,
},
["Tess está cerca"] = {
233627,
},
["Indumentaria: armadura de satén de Gladiador severo"] = {
233628,
233659,
},
["Indumentaria: conjunto escamado de Gladiador severo"] = {
233630,
233660,
},
["Indumentaria: armadura de seda de Gladiador severo"] = {
233632,
233662,
},
["Invocar a Tess"] = {
233637,
291975,
291976,
292216,
292457,
292467,
292468,
428720,
428722,
},
["Invocar a Lilian"] = {
233638,
273875,
},
["Lilian está cerca"] = {
233639,
},
["Barrido limpio"] = {
233640,
401071,
401072,
},
["Comandante del Ocaso de la Legión"] = {
233641,
},
["Renovación vilificada"] = {
233645,
},
["Boquete"] = {
233647,
},
["Ira vilificada"] = {
233648,
},
["Naxxy"] = {
233649,
},
["Hearthy"] = {
233650,
},
["Barrera gélida"] = {
233667,
},
["Bajar volando del Torreón Grajo Negro"] = {
233668,
},
["Noche de cena"] = {
233669,
233671,
233676,
},
["Vulnerable al Fuego"] = {
233672,
},
["Guardián a la cima de la rampa"] = {
233678,
},
["Disolver teletransporte"] = {
233684,
},
["Anular color de barra de energía"] = {
233685,
241486,
245029,
245753,
272625,
272626,
272627,
272830,
284225,
284429,
290273,
290392,
290536,
292658,
299970,
301659,
301660,
301661,
321255,
341160,
360944,
388184,
},
["Bomba viva mejorada"] = {
233727,
233728,
233742,
233787,
233788,
},
["Saltar a las Cámaras del Valor"] = {
233729,
233730,
},
["Guía de Eyir"] = {
233731,
233869,
},
["Invocar a sirviente"] = {
233734,
233776,
239505,
241445,
395674,
},
["Transformación: reina"] = {
233735,
233745,
},
["Código de autodestrucción A"] = {
233736,
},
["Código de autodestrucción B"] = {
233738,
},
["Fallo de activador"] = {
233749,
},
["Armadura Plumahierro"] = {
233752,
},
["Guardián celestial"] = {
233754,
234081,
},
["Arrebatar arma"] = {
233759,
},
["Acometida glacial"] = {
233760,
259324,
},
["Invocar rabia de Escarcha"] = {
233763,
},
["Control de la niebla"] = {
233765,
233766,
233954,
},
["Invocar chiribitas de Escarcha"] = {
233771,
},
["Anular Dispersar"] = {
233774,
},
["Quitar barril de pólvora con fugas"] = {
233775,
},
["Asalto de fuego vil"] = {
233777,
233778,
240517,
240819,
240823,
243117,
245376,
245377,
252502,
252503,
},
["Canalización piromántica"] = {
233780,
},
["Invocar a lord Darius"] = {
233791,
},
["Basurín"] = {
233805,
},
["Barrera de ataque"] = {
233807,
233809,
264330,
264331,
},
["Crédito a la Horda en la guerra"] = {
233814,
},
["Línea Ley"] = {
233817,
1307428,
},
["_JKL - Transform suppression test"] = {
233818,
},
["Moco vil corrosivo"] = {
233820,
},
["Controlador de música de banda de tumba"] = {
233824,
},
["Raíz de maná"] = {
233829,
},
["Nido ardiente"] = {
233833,
},
["Maximillian de Villanorte"] = {
233834,
233972,
234868,
234870,
234871,
234872,
},
["Fractura de línea Ley"] = {
233841,
},
["Basura"] = {
233842,
324354,
474165,
1253980,
},
["Clones en la cueva"] = {
233843,
},
["Infección virulenta"] = {
233850,
},
["Eitrigg"] = {
233853,
234904,
234905,
234906,
234908,
},
["Lord Darius Crowley"] = {
233854,
},
["Protocolo de purificación"] = {
233856,
234755,
241008,
295293,
295305,
295310,
295317,
295333,
295351,
295363,
299316,
299317,
299318,
299320,
299343,
299346,
316970,
316971,
316972,
319349,
319350,
319351,
349954,
},
["Eitrigg rescatado"] = {
233857,
},
["Explosión de nido de falcosaurios"] = {
233858,
},
["Disipar invisibilidad"] = {
233859,
},
["Sombrero de canela"] = {
233861,
},
["Aliento de dragón mejorado"] = {
233862,
233863,
233871,
233880,
237677,
},
["Saltar a la Cámara de Eyir"] = {
233866,
233867,
},
["Haz vinculante"] = {
233877,
233878,
240628,
},
["Pista de disco de fuego"] = {
233884,
},
["Gesta de montura de sacerdote"] = {
233888,
},
["Invocar a Kvaldir"] = {
233891,
240175,
},
["Rabioso Kvaldir"] = {
233892,
},
["Pata de conejo de la suerte"] = {
233893,
},
["Oscuridad asfixiante"] = {
233894,
233895,
233901,
416236,
416238,
416857,
1279127,
1279130,
1279131,
1279133,
1279136,
1279137,
1279138,
},
["Lord Darius rescatado"] = {
233896,
},
["Suelo protegido"] = {
233897,
},
["Pisotear cucaracha"] = {
233899,
},
["Detonación infernal"] = {
233900,
},
["Ola Arcana 01"] = {
233912,
},
["Ola Arcana 02"] = {
233913,
},
["Ola Arcana 03"] = {
233914,
},
["Ola Arcana 04"] = {
233915,
},
["Ola Arcana 05"] = {
233916,
},
["Dominancia de lo Arcano"] = {
233941,
},
["Dominancia de Fuego"] = {
233942,
},
["Dominancia de Escarcha"] = {
233943,
},
["Teletransporte: Las Mil Agujas"] = {
233947,
},
["Disolver prisión de Luz"] = {
233948,
},
["Llamar a los Kvaldir"] = {
233949,
233967,
233969,
234652,
240177,
},
["Reprender"] = {
233951,
302477,
316612,
322554,
322567,
418297,
},
["Potenciación de matriz"] = {
233961,
},
["Respiradero"] = {
233962,
},
["Invocar guardia de honor"] = {
233968,
},
["Kam Xi'raff"] = {
233978,
233997,
281457,
},
["Saltar a Los Pantanales"] = {
233982,
233985,
233988,
},
["Angustia resonante"] = {
233983,
},
["Invocar llaves"] = {
233989,
},
["Desestabilizar portales"] = {
233993,
},
["Foco persistente"] = {
234002,
},
["Expulsión vil"] = {
234003,
234005,
250950,
251326,
269813,
269836,
269838,
269842,
269843,
},
["Toque de Sargeras"] = {
234008,
234009,
234012,
234013,
239057,
239058,
239204,
239205,
239206,
239207,
239287,
240827,
240834,
240840,
243280,
243281,
},
["Ráfaga atormentadora"] = {
234015,
},
["Ataque dirigido"] = {
234016,
234039,
234128,
240789,
313926,
},
["Crear montura Arcana"] = {
234020,
},
["Lanzar blasón abisal"] = {
234024,
},
["Transformación de Kalecgos en Kalec"] = {
234026,
},
["Favor de Odyn"] = {
234030,
396908,
396909,
},
["Crear montura de Fuego"] = {
234035,
},
["Crear montura de Escarcha"] = {
234036,
},
["Viajar a la sede de los magos"] = {
234037,
},
["El Ojo de Odyn te vigila"] = {
234040,
},
["Remanente de corrupción"] = {
234041,
},
["Avatar de Odyn"] = {
234043,
234044,
},
["Salva de flechas"] = {
234051,
234058,
},
["Atontado."] = {
234055,
},
["Caos desatado"] = {
234057,
234059,
234062,
239482,
275144,
275147,
275148,
347461,
347462,
},
["Aliado de Odyn"] = {
234070,
},
["Ruptura de realidades"] = {
234074,
234085,
234090,
235413,
235471,
235572,
236419,
239132,
239152,
},
["Salto Tronaforjado"] = {
234086,
234091,
234092,
234093,
234096,
234097,
234098,
234099,
234100,
},
["Confrontación"] = {
234095,
},
["Reprimenda punzante"] = {
234106,
234108,
},
["Vergüenza"] = {
234109,
282115,
},
["Carga de poder"] = {
234119,
234121,
234327,
451035,
451049,
},
["Teletransporte a la Costa Abrupta"] = {
234123,
},
["Tajo ostentoso"] = {
234129,
},
["Viajar a Stratholme"] = {
234130,
},
["Correr a casa"] = {
234132,
},
["Talla vil"] = {
234133,
234135,
238310,
},
["Aturdimiento vil"] = {
234136,
},
["Lanzamiento de AdE de la IA"] = {
234139,
280221,
280224,
280226,
280231,
280233,
280234,
280235,
280237,
280242,
280247,
280266,
280272,
280281,
280347,
280356,
280363,
280648,
280649,
280650,
280651,
280652,
280803,
280994,
280997,
280999,
281002,
281004,
281005,
281006,
281010,
281016,
281017,
281018,
281019,
281020,
417035,
448180,
453175,
472214,
1226424,
1308539,
1308565,
1308573,
1308744,
1308760,
1308761,
1312043,
1315320,
1315321,
1315397,
1315398,
1315400,
1315403,
1315416,
1315452,
1315461,
1315476,
1315597,
1315603,
1315606,
1315608,
1315610,
1315613,
1315616,
1315617,
1315621,
1315624,
1315625,
1315679,
1315729,
1315734,
1316519,
1316787,
1317572,
1320647,
},
["Colapsar"] = {
234142,
},
["Banda: escena final de Gul'dan"] = {
234147,
240316,
},
["Imposible interactuar"] = {
234151,
},
["Fase normal"] = {
234160,
},
["Pisotear babosa"] = {
234163,
},
["Establecer objetivo en fase normal"] = {
234166,
},
["Invocar barco Velanegra"] = {
234173,
234174,
234201,
},
["Teletransporte desde barco Velanegra"] = {
234176,
},
["Inicio de introducción"] = {
234181,
},
["Toga de cultor Crepuscular"] = {
234182,
},
["Capucha de cultor Crepuscular"] = {
234184,
},
["Manto de cultor Crepuscular"] = {
234185,
},
["Reunión de los Valarjar"] = {
234187,
},
["Fuera de la poza"] = {
234190,
},
["Indulto"] = {
234193,
355459,
},
["Baba helada"] = {
234194,
271858,
275973,
277826,
},
["Montar en hipogrifo"] = {
234200,
234209,
332635,
},
["_JKL - Test Visual Placer"] = {
234202,
},
["Sobrecargar energía"] = {
234224,
239157,
},
["Escudero, clase Peón"] = {
234227,
},
["Marcar contemplador"] = {
234232,
},
["Gatgar"] = {
234234,
},
["Pico de obrero de forja vil"] = {
234238,
},
["Respuesta de Brann"] = {
234255,
},
["Piedra de la Muerte sobrecargada"] = {
234258,
234260,
},
["Seguidor: Maximillian de Villanorte"] = {
234259,
},
["Plataforma de salida"] = {
234261,
234262,
},
["Armadura derretida"] = {
234264,
242217,
242219,
401399,
403782,
},
["Seguidora: Almai"] = {
234265,
},
["Tormenta ciclón"] = {
234266,
234271,
234272,
},
["Llama hambrienta"] = {
234269,
234284,
234285,
},
["Viajar a la Costa Abrupta en cometa"] = {
234273,
},
["Estado de convocatoria"] = {
234276,
},
["Carne en polvo"] = {
234290,
},
["Cuchilla de alma"] = {
234292,
234293,
236010,
338088,
},
["Lluvia de armagedón"] = {
234295,
234309,
234310,
240832,
},
["Marcar brujo"] = {
234296,
},
["Puño de justicia"] = {
234299,
},
["Inestabilidad temporal"] = {
234302,
252249,
252263,
},
["Sacudida de energía"] = {
234303,
},
["Salto pardo"] = {
234305,
234361,
234365,
234371,
},
["Posesión oscura"] = {
234312,
333360,
},
["Golpe garrafal"] = {
234313,
},
["Llamar a Precioso"] = {
234314,
234315,
},
["Vindicador Dran'aan"] = {
234322,
},
["Gesta completada"] = {
234324,
263948,
263949,
263950,
286662,
299154,
342657,
1286378,
},
["Alawa Vuelosabio"] = {
234344,
},
["Fiona Pozotormenta"] = {
234345,
},
["VPP Phasing"] = {
234347,
},
["Misil de erupción vil"] = {
234348,
234381,
},
["Guldek Petrescudo"] = {
234349,
},
["Kralgon Barbaclara"] = {
234350,
},
["Melhen Luzfuriosa"] = {
234352,
},
["Nalenn Atracacorazones"] = {
234353,
},
["Phillip Pozotormenta"] = {
234354,
},
["Rasean Luzocaso"] = {
234355,
},
["Tayen Cueracero"] = {
234356,
},
["Thelsia Roblespina"] = {
234357,
},
["Vindicadora Edhri"] = {
234358,
},
["Mirada de Illidan"] = {
234359,
234393,
},
["Telegrafiar Erupción vil"] = {
234366,
234367,
234368,
},
["Retirar a Fiona Pozotormenta"] = {
234372,
},
["Retirar a Kralgon Barbaclara"] = {
234373,
},
["Retirar a Phillip Pozotormenta"] = {
234374,
},
["Retirar a Thelsia Roblespina"] = {
234375,
},
["Retirar al vindicador Dran'aan"] = {
234376,
},
["Retirar a la vindicadora Edhri"] = {
234377,
},
["Fijación voraz"] = {
234378,
234379,
},
["Mordedura consuntiva"] = {
234385,
},
["Piedra en polvo"] = {
234404,
},
["Fisura sagrada"] = {
234408,
},
["Bomba oscura"] = {
234409,
234411,
},
["Abrir jaula de la Legión"] = {
234410,
},
["Permitir cambio de talentos"] = {
234415,
},
["Lluvia del Destructor"] = {
234417,
234418,
236674,
240396,
241036,
241039,
241040,
},
["Nombrado escudero"] = {
234419,
},
["Liberar ciudadano de Suramar"] = {
234420,
},
["Aura de decadencia"] = {
234421,
234422,
241743,
363569,
},
["Paseo en barco"] = {
234449,
},
["Escudero, clase Aprendiz"] = {
234455,
},
["Escudero, clase Oficial"] = {
234456,
},
["Entrenamiento de escuderos"] = {
234457,
},
["Día del Barco"] = {
234458,
},
["Garras psíquicas"] = {
234461,
},
["Golpe fulminante"] = {
234472,
234473,
},
["Aura de protección de Pincho infernal"] = {
234475,
},
["Retirar a Alawa Vuelosabio"] = {
234477,
},
["Retirar a Guldek Petrescudo"] = {
234478,
},
["Retirar a Melhen Luzfuriosa"] = {
234479,
},
["Retirar a Nalenn Atracacorazones"] = {
234480,
},
["Retirar a Rasean Luzocaso"] = {
234481,
},
["Retirar a Tayen Cueracero"] = {
234482,
},
["Rugido de escopetazo"] = {
234489,
234492,
},
["Interrogatorio vil"] = {
234498,
},
["Launch Val'sharah DS Scenario"] = {
234499,
},
["Mención de los Klaxxi"] = {
234502,
},
["Mención del Shadopan"] = {
234503,
},
["Mención del Loto Dorado"] = {
234504,
},
["Mención de Los Augustos Celestiales"] = {
234505,
},
["Mención de los Atracasol"] = {
234506,
},
["Mención de la Ofensiva del Kirin Tor"] = {
234507,
},
["Mención de Los Labradores"] = {
234509,
},
["Mención de la Orden del Dragón Nimbo"] = {
234510,
},
["Mención de la Ofensiva de Dominancia"] = {
234511,
},
["Mención de la Operación: Muro de escudos"] = {
234512,
},
["Mención del Asalto del Shadopan"] = {
234513,
},
["Mención de Los Pescadores"] = {
234514,
},
["Mención del emperador Shaohao"] = {
234515,
},
["Invocar murciélago vil (en la Tumba de Sargeras)"] = {
234519,
},
["Escudero, Primera clase"] = {
234522,
},
["Invocar a PNJ murciélago vil (en la Tumba de Sargeras)"] = {
234525,
},
["Toques"] = {
234526,
},
["Rally the Troops"] = {
234538,
241055,
241056,
},
["Elección: pícaro"] = {
234551,
},
["Elegir sede"] = {
234552,
},
["Elección: mago"] = {
234553,
},
["Cancelar: Invocar murciélago vil (en la Tumba de Sargeras)"] = {
234554,
},
["Prole Infinita"] = {
234555,
},
["Espíritu de la paradoja"] = {
234556,
},
["Elección: guerrero"] = {
234557,
},
["Elección: sacerdote"] = {
234558,
},
["Poción de sanación de isla"] = {
234564,
},
["Disco flotante Rakeeshi"] = {
234567,
234569,
},
["Elección: paladín"] = {
234570,
},
["Aumentando calor"] = {
234573,
},
["Unbeleyvable Cleanup"] = {
234575,
},
["Elección: chamán"] = {
234576,
},
["Elección: Cazador de demonios"] = {
234578,
},
["Permanent Feign Death (Desaturate, Fel Dissolve)"] = {
234586,
},
["Francotirador paciente"] = {
234588,
234610,
},
["En transporte"] = {
234592,
245787,
268991,
269037,
269046,
272623,
278429,
278430,
278544,
278554,
278560,
278566,
278581,
278585,
278596,
278611,
278618,
278622,
278628,
278640,
278646,
278648,
278649,
278652,
278653,
279988,
279999,
280781,
383330,
},
["Elección: druida"] = {
234596,
},
["Reutilización_todo"] = {
234597,
},
["Talismán con inscripciones"] = {
234598,
},
["Elección: cazador"] = {
234599,
},
["Elección: monje"] = {
234600,
},
["Trepar escala de cuerda"] = {
234602,
},
["Elección: brujo"] = {
234603,
},
["Elección: Caballero de la Muerte"] = {
234604,
},
["7.1 Tavern District Peaceful Phase"] = {
234608,
},
["7.1 Tavern District Attack Phase"] = {
234609,
},
["Agarrar atracador vil"] = {
234616,
234624,
234625,
234627,
234640,
},
["Andanada vil"] = {
234628,
234629,
234630,
234634,
234635,
234636,
234655,
},
["Purgando"] = {
234633,
234698,
},
["¡A jugar!"] = {
234638,
},
["La Costa Abrupta (teletransporte)"] = {
234642,
235553,
},
["Obtener azerita"] = {
234643,
271605,
277098,
277099,
277100,
277101,
277102,
277103,
277104,
281037,
},
["Cerca del barco"] = {
234645,
290836,
},
["Trampa Huesopúa"] = {
234646,
244908,
},
["Construcción naval"] = {
234647,
},
["Teletransporte a la cripta mogu"] = {
234649,
250613,
},
["Resolución de Saruan"] = {
234653,
},
["Haz aterrador"] = {
234660,
},
["Cara visible de la luna"] = {
234664,
},
["Desbloquear rasgo de artefacto"] = {
234667,
234681,
},
["Recibir el regalo"] = {
234670,
234679,
},
["Pisabisal"] = {
234672,
234673,
234674,
234675,
},
["Seguidor: Eitrigg/Darius"] = {
234688,
},
["Ruptura de las Sombras"] = {
234694,
322564,
322566,
322571,
424493,
431299,
},
["Motivo oculto de Rammal"] = {
234710,
234711,
},
["Caída vil"] = {
234718,
},
["Campamento avanzado"] = {
234719,
234727,
235088,
},
["Flota"] = {
234720,
234721,
},
["¡Fiesta de barcos!"] = {
234722,
},
["Truco molón de barco"] = {
234726,
},
["Indumentaria: armadura de anillas de Gladiador orgulloso"] = {
234729,
234753,
},
["Armar bulla"] = {
234730,
},
["Carga de celebración"] = {
234731,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador orgulloso"] = {
234732,
234754,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador orgulloso"] = {
234733,
234757,
},
["Polvo desvanecedor prestado"] = {
234734,
234778,
234779,
},
["Indumentaria: armadura de tejido vil de Gladiador orgulloso"] = {
234735,
234759,
},
["Algo sigiloso"] = {
234736,
},
["Indumentaria: armadura de piel de hierro de Gladiador orgulloso"] = {
234738,
234760,
},
["Indumentaria: armadura de cuero de Gladiador orgulloso"] = {
234739,
234766,
},
["Disco volador"] = {
234740,
238602,
},
["Portal: Espesura Carmesí"] = {
234744,
},
["Disco volador Rakeeshi"] = {
234745,
},
["Indumentaria: conjunto de placas de Gladiador orgulloso"] = {
234748,
234767,
},
["Indumentaria: armadura de cota guarnecida de Gladiador orgulloso"] = {
234749,
234768,
},
["Indumentaria: armadura de satén de Gladiador orgulloso"] = {
234750,
234769,
},
["Indumentaria: conjunto escamado de Gladiador orgulloso"] = {
234751,
234770,
},
["Indumentaria: armadura de seda de Gladiador orgulloso"] = {
234752,
234771,
},
["Enorme"] = {
234758,
289023,
456648,
459050,
459054,
459059,
472185,
1232624,
},
["Garras puntiagudas"] = {
234761,
},
["Caparazón huesudo"] = {
234763,
},
["Imbuyendo"] = {
234775,
236812,
236813,
315611,
326093,
359575,
373798,
417962,
1251416,
1288903,
},
["Velocidad del rayo"] = {
234776,
},
["Mojo jurásico"] = {
234781,
},
["Aliento de llamas pequeño"] = {
234785,
},
["Gestor de seguidores"] = {
234787,
},
["Invocar barredores"] = {
234788,
234789,
},
["Retírate"] = {
234791,
234792,
},
["A mi lado"] = {
234795,
234796,
},
["Drenaje de energía vil"] = {
234806,
},
["Ojos atormentadores"] = {
234810,
234811,
},
["Soledad oscura"] = {
234817,
234819,
234824,
234830,
},
["Ascuas iracundas"] = {
234825,
234826,
},
["Teletransporte en globo"] = {
234831,
},
["Wave Event Complete"] = {
234840,
243066,
243067,
243068,
},
["Último aliento de Maraad"] = {
234848,
234862,
340458,
340459,
388018,
388019,
},
["Levantar esqueletos"] = {
234860,
472093,
472105,
472106,
472107,
472108,
472119,
472147,
},
["Conversación de escalar torre de Jarod"] = {
234861,
},
["Conversación de eliminar teniente de Jarod"] = {
234863,
},
["Drenaalmas"] = {
234864,
234987,
241674,
},
["Conversación de transporte en nave de Jarod"] = {
234865,
},
["Chispa del Titán Oscuro"] = {
234873,
239309,
242883,
},
["Succión necrótica"] = {
234874,
347062,
},
["Desgracia de las Sombras"] = {
234877,
236615,
},
["Indumentaria: armadura de anillas de Gladiador tiránico"] = {
234883,
234924,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador tiránico"] = {
234887,
234925,
},
["Invocar inquisidor"] = {
234888,
},
["Cólera de los Creadores"] = {
234891,
234896,
234917,
235014,
236432,
236433,
237339,
},
["Activar: Zrul"] = {
234900,
},
["Desactivar: Zrul"] = {
234902,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador tiránico"] = {
234907,
234926,
},
["Indumentaria: armadura de tejido vil de Gladiador tiránico"] = {
234909,
234927,
},
["Indumentaria: armadura de satén de Gladiador tiránico"] = {
234910,
234934,
},
["Indumentaria: armadura de piel de hierro de Gladiador tiránico"] = {
234911,
234928,
},
["Indumentaria: armadura de cuero de Gladiador tiránico"] = {
234912,
234930,
},
["Darius Crowley"] = {
234913,
234914,
234915,
234916,
},
["Indumentaria: conjunto de placas de Gladiador tiránico"] = {
234918,
234932,
},
["Indumentaria: armadura de cota guarnecida de Gladiador tiránico"] = {
234919,
234933,
},
["Cúpula de las Sombras"] = {
235294,
},
["Indumentaria: conjunto escamado de Gladiador tiránico"] = {
234921,
234935,
},
["Indumentaria: armadura de seda de Gladiador tiránico"] = {
234923,
234936,
},
["Invocar globo: Uldum"] = {
234937,
},
["Atraer grulla"] = {
234938,
},
["Indumentaria: armadura de seda de Gladiador malévolo"] = {
234940,
},
["A la espera de un globo"] = {
234941,
},
["Indumentaria: conjunto escamado de Gladiador malévolo"] = {
234942,
},
["Indumentaria: conjunto de placas de Gladiador malévolo"] = {
234943,
},
["Indumentaria: armadura de piel de hierro de Gladiador malévolo"] = {
234945,
},
["Montar en globo"] = {
234947,
},
["Indumentaria: armadura de cuero de Gladiador malévolo"] = {
234948,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador malévolo"] = {
234949,
},
["Indumentaria: armadura de satén de Gladiador malévolo"] = {
234950,
},
["Indumentaria: armadura de tejido vil de Gladiador malévolo"] = {
234951,
},
["Indumentaria: armadura de cota guarnecida de Gladiador malévolo"] = {
234952,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador malévolo"] = {
234953,
},
["Indumentaria: armadura de anillas de Gladiador malévolo"] = {
234954,
},
["Gesta de escudo pavés"] = {
234958,
},
["Desintegración vil"] = {
234959,
236277,
241589,
},
["Comportamiento grosero"] = {
234965,
},
["Varita de disipación"] = {
234966,
243043,
},
["Activar: Talar"] = {
234967,
},
["Desactivar: Telaar"] = {
234968,
},
["Activar: Rux"] = {
234969,
},
["Desactivar: Rux"] = {
234970,
},
["Activar: Dregla"] = {
234971,
},
["Desactivar: Dregla"] = {
234972,
},
["Activar: Taam"] = {
234973,
},
["Desactivar: Taam"] = {
234974,
},
["Activar: Cyiq"] = {
234975,
},
["Desactivar: Cyiq"] = {
234976,
},
["Activar: Xiur"] = {
234977,
},
["Desactivar: Xiur"] = {
234978,
},
["Activar: Igannok"] = {
234979,
},
["Desactivar: Igannok"] = {
234980,
},
["Invocar globo: Suramar"] = {
234993,
},
["Impregnación lunar"] = {
234995,
},
["Impregnación umbría"] = {
234996,
},
["Iniciar introducción de la Costa Abrupta"] = {
234997,
240476,
243588,
},
["Purga astral"] = {
234998,
},
["Fantasma corpóreo"] = {
234999,
},
["Protección de hierro"] = {
235003,
235006,
},
["Esclavizar demonio mejorado"] = {
235004,
235010,
},
["Invocar jefe esqueleto"] = {
235005,
},
["Precio del progreso"] = {
235011,
235012,
1233429,
},
["Meloncolía"] = {
235015,
235016,
},
["Furúnculo fermentado"] = {
235017,
235018,
},
["Iniciativa de maestro asesino"] = {
235022,
235027,
},
["Baluarte titánico"] = {
235028,
236069,
413024,
413026,
413027,
},
["Invocar a Syaith"] = {
235030,
},
["Demonio prestado"] = {
235031,
},
["Intro del vuelo"] = {
235032,
},
["Marcar controlador"] = {
235034,
316956,
400124,
408769,
437008,
},
["Guardián quebradizo"] = {
235037,
254702,
},
["Empujar cajón"] = {
235038,
},
["Caricia de X'oni"] = {
235039,
235040,
},
["Tácticas de manada"] = {
235043,
260224,
321014,
367510,
367511,
469766,
469771,
},
["Recomenzar ritual"] = {
235045,
},
["Condensador del Emperador"] = {
235053,
235054,
337291,
393039,
},
["Canalización sagrada"] = {
235056,
248351,
301178,
315366,
319931,
428789,
1227023,
1270886,
},
["Singularidad desintegradora"] = {
235058,
235059,
312724,
1226649,
1226710,
},
["Taxi"] = {
235063,
235102,
236301,
337456,
350813,
384289,
384300,
384307,
384308,
384309,
397463,
397464,
397465,
397470,
397471,
397491,
397508,
415805,
431393,
431396,
437303,
438477,
1243086,
},
["Can manáfago comiendo"] = {
235068,
235069,
},
["LÁSER DE NAVE"] = {
235073,
235075,
},
["Bombardeo de barco"] = {
235076,
},
["Invocar can"] = {
235079,
256912,
},
["Energías de las Sombras"] = {
235091,
},
["Skorn"] = {
235097,
},
["Invocar globo: Tormenheim"] = {
235098,
},
["Invocar aberración"] = {
235108,
},
["Horrores abisales"] = {
235110,
},
["Infernal humeante"] = {
235112,
},
["Barrera espiritual"] = {
235113,
235620,
235732,
235734,
},
["Llama aterradora en erupción"] = {
235120,
},
["Escudo potenciado"] = {
235121,
},
["Asalto de la Legión"] = {
235122,
},
["Portal: Aguja de Dalaran"] = {
235124,
236231,
},
["Invocar globo: Monte Alto"] = {
235127,
},
["Charla de vehículo 1"] = {
235128,
},
["Arsenal: armas de Gladiador malévolo"] = {
235129,
},
["Invocar globo: Azsuna"] = {
235131,
},
["Teletransporte a: Faronaar"] = {
235132,
},
["Arsenal: armas de Gladiador tiránico"] = {
235134,
235135,
},
["Invocar globo: Bosque Canto de Cristal"] = {
235136,
},
["Arsenal: armas de Gladiador orgulloso"] = {
235137,
235141,
},
["Venganza de Agatha"] = {
235140,
},
["Arsenal: armas de Gladiador severo"] = {
235142,
235144,
},
["Cordana"] = {
235150,
},
["Dantalionax"] = {
235151,
},
["Bertrug"] = {
235152,
},
["Sael'orn"] = {
235153,
},
["Escape de nave a torre"] = {
235154,
},
["Transfusión de vida potenciada"] = {
235156,
235157,
},
["Invocar globo: Nagrand"] = {
235158,
},
["Fragmento de cristal vil"] = {
235168,
},
["Odio renacido de Archimonde"] = {
235169,
235188,
},
["Invocar a Fhambar"] = {
235180,
235181,
},
["Retirar a Fhambar"] = {
235182,
},
["Invocar sable de maná"] = {
235183,
},
["Potenciado con energía vil"] = {
235186,
239495,
},
["Cristales viles agotados"] = {
235187,
},
["Investigación de la Costa Abrupta: abandonar"] = {
235190,
},
["Aplasta aplasta aplasta"] = {
235192,
235193,
},
["Invocar geist"] = {
235197,
},
["Crecimiento de Posí"] = {
235202,
},
["Levia encadenada"] = {
235211,
},
["Ira de Agatha"] = {
235212,
},
["Misil de invocar geist"] = {
235217,
},
["Mordedura de frío"] = {
235219,
269771,
321699,
358894,
358897,
358898,
358899,
},
["Témpanos"] = {
235227,
},
["Ilusión rota"] = {
235229,
},
["Borrasca vil"] = {
235230,
235236,
235237,
},
["Daño directo"] = {
235231,
},
["Esfumarse de Raemien"] = {
235234,
},
["Puñalada de las Sombras"] = {
235241,
235242,
},
["Seguidora: Aelthalyste"] = {
235243,
},
["Esporegio"] = {
235258,
},
["Disparo de lava vil"] = {
235259,
235261,
},
["Trufa acre"] = {
235260,
235264,
1232260,
},
["Acechavidas fúngico"] = {
235265,
},
["Inestabilidad en masa"] = {
235267,
243243,
243266,
},
["Fantasma lunar"] = {
235268,
},
["Setascarcha"] = {
235269,
},
["Fantasma lunar (felino)"] = {
235270,
},
["Remanente de esperanza"] = {
235272,
235293,
235295,
235301,
241604,
243560,
248739,
},
["Espiral de gravedad"] = {
235273,
},
["Seguidor: Aethas Atracasol"] = {
235274,
},
["Refuerzo triple"] = {
235275,
},
["Estado oscuro"] = {
235277,
},
["Estado de zona de las Sombras"] = {
235278,
},
["Seguidora: Thisalee"] = {
235279,
},
["Geist Boss Summon"] = {
235280,
},
["Seguidor: Nerus Dienteluna"] = {
235283,
},
["Invocar jefe zombi"] = {
235288,
},
["En el reino de las Sombras"] = {
235289,
},
["Saco de esporas de sanación"] = {
235292,
},
["Tormento interminable"] = {
235296,
235298,
420726,
},
["Aislamiento glacial"] = {
235297,
},
["Báculo y yunque"] = {
235299,
235300,
236605,
386937,
},
["Seguidor: Kanrethad Crinébano"] = {
235302,
},
["Recolección de huesos"] = {
235303,
},
["Seguidora: Cazadora de la noche Syrenne"] = {
235304,
},
["El prisionero de la Legión"] = {
235305,
247174,
},
["Alas de hueso dentado"] = {
235306,
235307,
},
["Llamada de socorro"] = {
235310,
},
["Barrera llameante"] = {
235313,
235314,
255714,
255715,
295238,
295239,
414662,
1265927,
},
["Invocar a Murgly"] = {
235315,
},
["Seguidora: Minerva"] = {
235318,
},
["Cúpula Sagrada"] = {
235319,
},
["Lord Grayson Quiebrasombras"] = {
235321,
},
["Invocar a Birbit"] = {
235322,
},
["Invocar a Tenacito"] = {
235323,
},
["Invocar a Gribbl"] = {
235324,
},
["Invocar a Burbujito"] = {
235325,
235769,
235770,
278459,
278460,
},
["Invocar a Blop"] = {
235326,
},
["Invocar a Chapucín"] = {
235327,
},
["Invocar a Saladillo"] = {
235328,
},
["Invocar a Lrmrgrmr"] = {
235329,
},
["Invocar a Coracino"] = {
235330,
},
["Invocar a Salino"] = {
235331,
},
["Invocar a Murgamurky"] = {
235332,
},
["Invocar a Plaf"] = {
235333,
},
["Invocar a Chof"] = {
235334,
},
["Invocar a Moquito"] = {
235335,
},
["Invocar al pequeño Gill"] = {
235336,
},
["Invocar a Loco"] = {
235337,
},
["Invocar a Glr-Glr"] = {
235338,
},
["Invocar a Chaf"] = {
235339,
},
["Invocar a Tim"] = {
235340,
},
["Invocar a Steve"] = {
235341,
},
["Invocar a Pinchito"] = {
235342,
},
["Invocar a Murky Jr."] = {
235343,
},
["Invocar a Berbert"] = {
235344,
},
["Invocar a Bjorrgl"] = {
235345,
},
["Invocar a Ariel"] = {
235346,
},
["Invocar a Lalla"] = {
235347,
},
["Invocar a Coral"] = {
235348,
},
["Invocar a Glrglia"] = {
235349,
},
["Invocar a Cascarete"] = {
235350,
},
["Invocar a Dorgly"] = {
235351,
},
["Invocar a Grrlgmr"] = {
235352,
},
["Portal a la taberna"] = {
235372,
},
["Kanrethad Crinébano"] = {
235386,
235387,
235388,
235389,
},
["Magatha Tótem Siniestro"] = {
235392,
235393,
235394,
235395,
},
["Lilian Voss"] = {
235397,
235398,
235399,
235400,
},
["Tess Cringrís"] = {
235402,
235403,
235404,
235405,
},
["Aelthalyste"] = {
235407,
235408,
235409,
235410,
},
["Seguidora: Magatha"] = {
235414,
},
["Retirar a Grayson Quiebrasombras"] = {
235415,
},
["Trozo de alma de Curator"] = {
235417,
},
["Trozo de alma de los Aposentos de los Invitados"] = {
235418,
},
["Trozo de alma de la Sala de Banquetes"] = {
235419,
},
["Munición vil"] = {
235420,
235423,
},
["Trozo de alma de las Alcobas de los Sirvientes"] = {
235421,
},
["Trozo de alma de la Sala de la Ópera"] = {
235422,
},
["Mirada Iravil"] = {
235425,
235561,
235562,
235566,
},
["Dragón ascendente"] = {
235426,
},
["Sustitución de animación - Inactivo -> Aturdido"] = {
235427,
},
["Sombrero vikingo"] = {
235430,
},
["Jabalí Erizapúas"] = {
235431,
},
["Sombrero de calamar"] = {
235432,
},
["Bigote"] = {
235434,
},
["Bálsamo de raíz de maná"] = {
235436,
},
["Rasgar falla"] = {
235446,
235447,
235456,
235457,
235525,
237563,
239130,
239214,
240020,
243982,
336868,
337001,
337008,
337010,
337012,
352472,
352493,
367528,
},
["Barrera prismática"] = {
235450,
414663,
1239672,
1240881,
},
["Nerus Dienteluna"] = {
235451,
235452,
235454,
235455,
},
["Canal Arcano 2"] = {
235453,
},
["Almai"] = {
235464,
235465,
235466,
235467,
},
["Seguidora: Lilian o Tess"] = {
235468,
},
["Final de robo de Égida RP"] = {
235472,
241382,
241384,
},
["Nube de polvo de tierra, pequeña"] = {
235478,
},
["Aullador Colmillorroca"] = {
235483,
},
["Entre ceja y ceja mejorada"] = {
235484,
},
["El Gran Akazamzarak"] = {
235488,
235489,
235490,
235491,
},
["Aethas Atracasol"] = {
235492,
235493,
235494,
235495,
236219,
},
["Cazadora de la noche Syrenne"] = {
235496,
235497,
235498,
235499,
},
["Halcón Picosangre"] = {
235505,
},
["Minerva Penacuervo"] = {
235513,
235514,
235515,
235516,
},
["Tapa a presión de fragmento"] = {
235521,
},
["Espíritu de la Llama Oscura"] = {
235524,
235543,
235551,
337541,
337542,
337543,
},
["Potenciación titánica"] = {
235528,
315793,
315808,
315858,
316451,
372719,
384999,
408183,
},
["Chispa potenciada"] = {
235529,
},
["Merodeador de vínculo vil"] = {
235531,
},
["Jabalí de vínculo vil"] = {
235532,
},
["Gracia del creador"] = {
235534,
},
["Vigor de demonio"] = {
235538,
1250230,
},
["Desvanecimiento de huir volando"] = {
235539,
},
["Huir volando"] = {
235540,
235541,
},
["Marcha fúnebre"] = {
235556,
},
["Hemostasia de Huesoflor"] = {
235558,
},
["Hemostasia"] = {
235559,
273946,
273947,
},
["Invocar a Sombracrín"] = {
235563,
},
["Colocar barda"] = {
235564,
},
["Contener a Sombracrín"] = {
235565,
},
["Grayson: Colocar agua bendita"] = {
235567,
},
["Martillo de la creación"] = {
235569,
241624,
241635,
},
["Montar Bruto"] = {
235570,
},
["Martillo de desintegración"] = {
235573,
241634,
241636,
250793,
},
["Agarre del más allá"] = {
235578,
},
["Invocar taxi hipogrifo"] = {
235579,
},
["Mano del Más allá"] = {
235580,
235602,
235607,
235609,
235619,
237562,
},
["Aura de espada"] = {
235582,
},
["No hago milagros"] = {
235587,
},
["Presencia de espíritus"] = {
235589,
235629,
},
["Reino corpóreo"] = {
235590,
},
["Desvanecimiento completado"] = {
235591,
},
["Corazón congelado"] = {
235592,
299819,
299848,
342905,
355759,
},
["Sentencia de Delas"] = {
235600,
},
["Núcleo frío de la consorte"] = {
235605,
},
["Carga de salto de plataforma"] = {
235613,
},
["Sin armadura"] = {
235615,
235961,
},
["Conversación de evacuación de nave de Jarod"] = {
235618,
},
["Llave"] = {
235627,
265256,
277864,
334269,
339458,
341337,
344640,
1216845,
},
["Velo del más allá"] = {
235631,
},
["Zancadas furiosas"] = {
235641,
235642,
},
["Transición de fundido a negro"] = {
235649,
263421,
},
["Ponzoña venenosa"] = {
235652,
},
["Adaptación: Piel venenosa"] = {
235654,
},
["Adaptación: Adrenalina"] = {
235655,
},
["Adaptación: Patas pesadas"] = {
235656,
},
["Adaptación: Esporas"] = {
235658,
},
["Adaptación: Sangre cáustica"] = {
235659,
},
["Adaptación: Inestabilidad cronométrica"] = {
235660,
},
["Llama de ira vil"] = {
235663,
},
["Alcaloide lipofílico"] = {
235666,
},
["¡Conejo explosivo!"] = {
235669,
235683,
235792,
},
["Onda expansiva"] = {
235673,
},
["Esporas explosivas"] = {
235675,
235676,
235677,
269872,
269880,
269893,
1291881,
1291883,
1291884,
1291895,
1291900,
},
["Intangible"] = {
235684,
235707,
235708,
419844,
},
["¡Elige una carta!"] = {
235688,
235689,
235790,
},
["Estabilizador giroscópico Mk. II"] = {
235691,
},
["Marca del maestro"] = {
235695,
235699,
235703,
},
["Marca del versátil"] = {
235696,
235700,
235704,
},
["Marca del rápido"] = {
235697,
235701,
235705,
},
["Marca del mortífero"] = {
235698,
235702,
235706,
},
["Carta cargada"] = {
235709,
},
["Golpe de artefacto"] = {
235710,
},
["Traslación cronos"] = {
235711,
236298,
236299,
},
["Estabilización giroscópica"] = {
235712,
},
["Refugio de Rin"] = {
235719,
235750,
281301,
},
["Arqueólogo de ruinas"] = {
235720,
},
["Manto de mando"] = {
235721,
247993,
},
["Ayudante de herrería"] = {
235723,
},
["Launch Stormheim DS Scenario"] = {
235724,
},
["Marcar a S'theno"] = {
235729,
},
["Favor del constructor"] = {
235731,
237293,
},
["Liberando draco"] = {
235735,
},
["Suelo de ubicación de carga de salto"] = {
235740,
235741,
},
["Relámpago de choque"] = {
235745,
295818,
},
["¡Árbol va!"] = {
235751,
},
["Tecnoquevedos a medida"] = {
235753,
},
["Tecnoquevedos bastos"] = {
235754,
},
["Tecnoquevedos de eslabones"] = {
235755,
},
["Tecnoquevedos pesados"] = {
235756,
},
["Loco de amor tenaz"] = {
235759,
},
["Rastreador de recomenzar runa"] = {
235760,
},
["Invocar centro de mando"] = {
235763,
},
["Raya de maná espora oscura"] = {
235764,
},
["Galas de taberna"] = {
235773,
235776,
235925,
236394,
236395,
236396,
236397,
236398,
236399,
236400,
236401,
236402,
236403,
236404,
236405,
236406,
236407,
236408,
236409,
236410,
236411,
236412,
236413,
236414,
},
["Batería de Atraquito recargable"] = {
235775,
},
["Premeditación"] = {
235777,
343160,
343170,
343173,
},
["Esquema: batería de Atraquito recargable"] = {
235779,
},
["Precipitaciones"] = {
235781,
252154,
},
["Vileza enredadora"] = {
235784,
},
["Vileza gaseosa"] = {
235791,
},
["Oleada iniciada"] = {
235793,
},
["Favor del cuidador de zoo"] = {
235794,
235795,
},
["Tótem Crepuscular"] = {
235814,
},
["Ardiendo en fuego vil"] = {
235819,
},
["Iniciar ola 01"] = {
235822,
},
["Disparo de Mortojo"] = {
235837,
241066,
270506,
},
["Alexius derrotado"] = {
235848,
},
["Aflicción vil"] = {
235851,
},
["Oleada Crepuscular"] = {
235856,
},
["Fragmentos de esencia"] = {
235859,
236061,
250500,
},
["Iniciar ola 02"] = {
235862,
},
["Iniciar ola 03"] = {
235863,
},
["Abrir portal 04"] = {
235864,
},
["Furia de Alexstrasza"] = {
235870,
334277,
},
["Conjuro de las Sombras"] = {
235871,
},
["Respuesta de Lilian"] = {
235872,
236005,
},
["Marcador de nave demoníaca"] = {
235880,
},
["Fisura en colapso"] = {
235885,
235889,
235890,
235907,
},
["Invocar a la manada"] = {
235886,
235887,
235888,
},
["Primero de los Illidari"] = {
235893,
},
["Zona flotante Arcana"] = {
235895,
},
["Poción de derretir carne"] = {
235896,
},
["Fe de la Hermandad"] = {
235897,
235898,
},
["Inscripción vil"] = {
235901,
},
["Conductor de puntos de guardia"] = {
235902,
},
["Inspiración demoníaca"] = {
235908,
235909,
386858,
386861,
},
["Golpes enloquecidos"] = {
235926,
235928,
},
["Viajar a las Cámaras del Valor"] = {
235929,
1277827,
},
["Susurros"] = {
235930,
235931,
306128,
306132,
306138,
},
["Tela de ignición pirotex"] = {
235940,
},
["Maestro y Comandante"] = {
235941,
},
["Consumir putrefacción"] = {
235942,
},
["Invocar a heliones"] = {
235948,
235949,
},
["Jaula de huesos"] = {
235952,
},
["Furia del sol"] = {
235953,
235954,
235955,
236423,
341316,
},
["Cepo vil"] = {
235957,
235958,
235959,
235960,
235962,
235970,
},
["Visión futura de Velen"] = {
235966,
235967,
},
["Oscuridad enredadora"] = {
235968,
458099,
},
["A las Cámaras del Valor"] = {
235971,
235972,
},
["Furia de sangrevil"] = {
235977,
},
["Gritos atormentados"] = {
235988,
235989,
236011,
236065,
238018,
238570,
},
["Toxina fértil"] = {
235990,
},
["Voluntad ardiente de Kil'jaeden"] = {
235991,
235999,
236062,
237665,
},
["Salva de veneno"] = {
235993,
235995,
235996,
432227,
433841,
449031,
458104,
458369,
460008,
460031,
1291480,
1291482,
1291483,
1298253,
1305396,
1317258,
},
["Disfrazado de tortuga"] = {
235997,
},
["Semblante de terror"] = {
236003,
242668,
242677,
},
["Cámaras del Valor"] = {
236006,
},
["Presteza de Malorne"] = {
236012,
236147,
},
["Sala vip gratuita"] = {
236013,
},
["Teletransporte a Damrul"] = {
236017,
},
["La fuerza de lo salvaje"] = {
236019,
236440,
236716,
289045,
},
["Herida atroz"] = {
236020,
236021,
1217789,
},
["Suprimir corrupción"] = {
236024,
236643,
},
["Amputación iracunda"] = {
236025,
236026,
},
["Damrul derrotado"] = {
236028,
},
["Omanawkwa derrotado"] = {
236043,
},
["Asrea derrotada"] = {
236044,
},
["Damrul retado"] = {
236048,
},
["Omanawkwa retado"] = {
236049,
},
["Larva"] = {
236054,
236055,
236057,
},
["Conversación: Introducción"] = {
236056,
243645,
243989,
246498,
249020,
249940,
250196,
},
["Velocidad frenética"] = {
236058,
236060,
},
["Dominar la energía vil"] = {
236059,
},
["Momento de claridad"] = {
236068,
307530,
360428,
},
["Polen vil"] = {
236070,
236071,
236073,
236074,
},
["Alma marchita"] = {
236076,
346913,
},
["Ayuda de Cantosombrío"] = {
236078,
236079,
},
["Cenizas polvorientas"] = {
236106,
383283,
383300,
},
["Vid cristalina"] = {
236108,
},
["La Siembra"] = {
236114,
281494,
},
["Teletransporte incorpóreo"] = {
236115,
236224,
},
["Energizar vid"] = {
236119,
},
["Consumir vid"] = {
236120,
236124,
},
["Invocar vid"] = {
236126,
236127,
},
["Esporas energizadas"] = {
236128,
},
["Reiniciar"] = {
236132,
236134,
237747,
241020,
265137,
265180,
265184,
317300,
317316,
343549,
417578,
423795,
1225565,
1234437,
1246634,
},
["Aura de energía de diablillo"] = {
236136,
},
["Sobrecarga de diablillo de fuego"] = {
236140,
236143,
},
["Deflagración de atracador"] = {
236141,
},
["Maestro en cambio de forma"] = {
236144,
236185,
236187,
236188,
289237,
290640,
295966,
411143,
411144,
411146,
411231,
411266,
411267,
411269,
411270,
},
["Gancho de Puntos"] = {
236146,
236159,
},
["Velocidad rugiente"] = {
236148,
},
["Frenesí furioso"] = {
236153,
236665,
},
["Zona de peste"] = {
236161,
236163,
243095,
},
["Rayo de luna de centro"] = {
236171,
},
["Lecciones del espacio-tiempo"] = {
236174,
236176,
281496,
},
["Atracador de llamas"] = {
236175,
236223,
},
["Atracasol"] = {
236182,
236225,
},
["Luz purgadora"] = {
236186,
269310,
274737,
304553,
305490,
318960,
368428,
419672,
419695,
},
["Infusión demoníaca"] = {
236189,
},
["Invocar pterodáctilo"] = {
236192,
},
["Escupir bilis"] = {
236197,
236210,
236211,
242468,
242472,
242566,
},
["Lealtad del Heraldo"] = {
236199,
236200,
281495,
},
["Bolso de camorrista: Ash'katzuum"] = {
236201,
},
["Bolso de camorrista: Ritmotrón"] = {
236202,
},
["Bolso de camorrista: Una gaviota"] = {
236203,
},
["Bolso de camorrista: Bruce"] = {
236205,
},
["Bolso de camorrista: Cocosangre"] = {
236206,
},
["Bolso de camorrista: Unguloxx"] = {
236207,
},
["Bolso de camorrista: Hexos"] = {
236208,
},
["Poner a disposición"] = {
236209,
},
["Asrea retada"] = {
236212,
},
["Vigía de la Muerte"] = {
236213,
},
["Invocar triceratops"] = {
236214,
},
["Recoger pulso de unidades"] = {
236216,
},
["Invocar a Aethas Atracasol"] = {
236218,
},
["Convertir almas"] = {
236228,
252689,
},
["Grito primigenio"] = {
236230,
},
["Lanzar gesta"] = {
236232,
236350,
237735,
},
["Revelar bruto"] = {
236234,
},
["Putrefacción de alma"] = {
236235,
236241,
237588,
323693,
323718,
323733,
323734,
325640,
331623,
337444,
340655,
358272,
386997,
386998,
440348,
},
["Escudo de protector"] = {
236240,
},
["Adaptar según nivel"] = {
236254,
},
["Cantosombrío sale corriendo"] = {
236265,
},
["Campamento de bichos: al morir todos"] = {
236267,
},
["Sobrecarga de diablillo de las Sombras"] = {
236269,
236274,
236275,
},
["Infusión de caos"] = {
236272,
},
["Devastadora"] = {
236279,
236282,
458006,
458008,
},
["Prisionero de Belac"] = {
236283,
},
["Lavadero de yaks portátil"] = {
236284,
},
["Tylarr Gronnson"] = {
236285,
},
["Hrefna derrotada"] = {
236295,
},
["Foso de alquitrán"] = {
236297,
259035,
},
["Disparo incorpóreo"] = {
236304,
236305,
236306,
237570,
248911,
},
["Tormenta de destrucción"] = {
236308,
424597,
},
["Filtrar"] = {
236314,
236315,
236316,
},
["Equipo de preparación del globoaficionado"] = {
236318,
236323,
},
["Viajar a la sede de los guerreros"] = {
236319,
},
["Fantasma corpóreo (montura)"] = {
236324,
},
["Quemadura de estrella"] = {
236329,
},
["Vulnerabilidad astral"] = {
236330,
},
["Absorber alquitrán"] = {
236335,
236339,
243931,
},
["Endurecer alquitrán"] = {
236336,
},
["Alquitrán hirviente"] = {
236338,
},
["Aplastar mente"] = {
236340,
241566,
},
["Salto de sable"] = {
236344,
236345,
},
["Schnottz tiene que irse"] = {
236346,
236349,
236371,
},
["Esencia vinculada"] = {
236351,
238580,
238585,
363728,
365337,
365339,
},
["No intimidado"] = {
236352,
},
["Llamas de Xoroth"] = {
236354,
236355,
236356,
244607,
429657,
},
["Fuente de Elune"] = {
236357,
},
["Golpe de alquitrán"] = {
236358,
},
["Atrapado en alquitrán"] = {
236360,
},
["Invocar añublovil"] = {
236362,
},
["Veneno caninovil"] = {
236372,
},
["Reflejo de las Sombras: lamento"] = {
236378,
},
["Lamento afligido"] = {
236381,
241564,
241597,
},
["Informe de introducción"] = {
236382,
236383,
},
["Avatar de Eyir"] = {
236390,
238434,
},
["Última llamada"] = {
236391,
236392,
242684,
},
["Resucitar engendro de Daumyr"] = {
236416,
},
["Objetos perdidos: sombreros"] = {
236417,
},
["Resguardo de Aegwynn"] = {
236420,
241565,
241569,
241593,
},
["Barra de poder de égida"] = {
236421,
},
["Égida drenada"] = {
236424,
},
["Odyn Free Drakes Conversation"] = {
236425,
},
["Odyn Bombing Run Conversation"] = {
236426,
},
["Odyn Sabotage Ship Conversation"] = {
236427,
},
["Odyn Weaken Ship Conversation"] = {
236428,
},
["Odyn Final Congrats Conversation"] = {
236429,
},
["Tierra quemada"] = {
236434,
},
["Delantal de huesos de carnicero"] = {
236446,
236447,
},
["Protocolo de fortificación"] = {
236450,
},
["Venganza del conserje"] = {
236452,
236453,
},
["Estela"] = {
236457,
255809,
298705,
301180,
301190,
301428,
302036,
305085,
309840,
309841,
309842,
315626,
315637,
322893,
388569,
415041,
441257,
1254359,
1285641,
1285646,
1285779,
},
["Gesta de Tormenheim en fase 2"] = {
236463,
},
["Almeja perlescente"] = {
236467,
265135,
},
["Cosa de pesadilla"] = {
236470,
},
["Invocar globo: Valle de los Cuatro Vientos"] = {
236472,
},
["Inicio de Bola de la muerte"] = {
236473,
},
["Reflejo gemebundo"] = {
236475,
252715,
},
["Salto de fuego vil"] = {
236476,
},
["Cabeza de Corazón de Roble"] = {
236478,
236479,
},
["Tormenta de gujas"] = {
236480,
239378,
239379,
239381,
239382,
239383,
239384,
239385,
239386,
342817,
342857,
1235255,
1235257,
1244557,
1264586,
1264588,
1264589,
1264630,
},
["Montar en draco liberado y establecer fase"] = {
236485,
},
["Alma demoníaca potenciada"] = {
236492,
},
["Desolar"] = {
236494,
329455,
329574,
},
["Descubre Un cuento de Odyn"] = {
236495,
},
["Reflejo de las Sombras: malignidad"] = {
236498,
},
["Radiancia definitiva"] = {
236499,
},
["Reflejo maligno"] = {
236500,
},
["Invocamareas"] = {
236501,
236502,
},
["Absorbeesencia demoníaca"] = {
236503,
},
["Quietus"] = {
236507,
236595,
236673,
236678,
242620,
449634,
},
["Descubre Un cuento de los Valarjar"] = {
236508,
},
["Armadura de huesos"] = {
236513,
},
["Quemadura lunar"] = {
236518,
236519,
},
["Esporas venenosas"] = {
236524,
244338,
269871,
269879,
269894,
308279,
373761,
},
["Desempedrar"] = {
236525,
},
["Azotadores fulminantes"] = {
236527,
236592,
239756,
},
["Onda de oscuridad"] = {
236528,
},
["Guja Crepuscular"] = {
236529,
236541,
237561,
},
["Modificación de escala +25%"] = {
236530,
},
["Prender fuego a la nave"] = {
236531,
},
["Saco de objetos recuperados"] = {
236535,
},
["Soltar saco de chatarra"] = {
236538,
},
["Fatalidad hendiente"] = {
236542,
236563,
236564,
},
["Hendimiento condenado"] = {
236544,
236567,
236568,
},
["Exterminatus de Zek"] = {
236545,
236546,
},
["Guja lunar"] = {
236547,
282269,
282271,
286274,
},
["Incorporeidad"] = {
236550,
},
["Velo del Impostor"] = {
236555,
241983,
242696,
},
["Tormenta elemental"] = {
236558,
392768,
},
["Grilletes de los Illidari"] = {
236559,
236576,
},
["La carga de la guardiana"] = {
236569,
236609,
},
["Hojas sombrías"] = {
236571,
236573,
236577,
236591,
236593,
236604,
237666,
238460,
239419,
239422,
240970,
241588,
242004,
},
["Detección de alma de demonio"] = {
236578,
},
["Oleada ácida"] = {
236582,
236583,
236587,
},
["Angustia maligna"] = {
236597,
236631,
244392,
},
["Angustia de alma"] = {
236602,
},
["Catapultarse a la Costa Abrupta"] = {
236624,
241928,
241931,
},
["Fulminación floral"] = {
236627,
238673,
240839,
},
["Traslado de tesoros"] = {
236629,
},
["Teletransporte: La Vorágine"] = {
236635,
},
["Demonizado"] = {
236636,
},
["Neutral"] = {
236637,
244531,
},
["Transformación de Lenguavermis"] = {
236638,
},
["Azotadores bulbosos"] = {
236639,
},
["Savia tóxica"] = {
236640,
239037,
},
["Troceado vil"] = {
236642,
},
["Oro"] = {
236648,
246829,
308005,
384520,
415567,
466240,
1216292,
1216293,
},
["Púrpura"] = {
236649,
291525,
},
["Distorsión de almas"] = {
236658,
},
["Demonizar"] = {
236661,
},
["Clamahielo"] = {
236662,
},
["Polimórfiame"] = {
236664,
},
["Magia mogu"] = {
236667,
},
["Derribar a un murciélago"] = {
236676,
},
["Salto de pesteling"] = {
236680,
},
["En los huesos"] = {
236686,
},
["Cadenas demoníacas"] = {
236687,
},
["Abrir portal 05"] = {
236692,
},
["Llamar a Garfaluna"] = {
236694,
},
["Chirrido sepulcral"] = {
236697,
},
["Reflejo de las Sombras: erupción"] = {
236710,
},
["Reflejo en erupción"] = {
236711,
},
["Baliza lunar"] = {
236712,
},
["Tromba lunar"] = {
236717,
236726,
237351,
},
["Ventaja abierta"] = {
236721,
},
["Regalo del emperador"] = {
236722,
},
["Revisando"] = {
236729,
},
["¡Descubierto!"] = {
236733,
241829,
335900,
335970,
441129,
1258376,
},
["Amenaza ritual"] = {
236734,
},
["Aura de tiempo de reutilización de rey de la arena Filospada, VO"] = {
236744,
},
["Plaga de pústulas"] = {
236761,
},
["Fuerza mental"] = {
236771,
},
["Trampa sumamente explosiva"] = {
236775,
236776,
236777,
},
["Transición al campo de batalla"] = {
236778,
},
["Colisión tóxica"] = {
236793,
236794,
236796,
236808,
236809,
},
["Colisión del infierno"] = {
236795,
},
["Colisión furiosa"] = {
236798,
236799,
},
["Despedazar"] = {
236802,
262537,
263857,
275570,
275996,
314498,
314519,
315311,
316296,
316297,
317667,
317668,
327116,
327122,
327123,
327879,
329609,
332937,
333081,
347087,
441583,
441585,
441591,
441602,
441605,
458762,
458767,
458771,
1277002,
1277007,
1277101,
1277102,
1277105,
1296215,
1296217,
1307332,
1311858,
1311862,
1311864,
1312406,
},
["Invocar zombis de peste"] = {
236803,
236805,
},
["¡No llevarte vela!"] = {
236804,
236844,
1291938,
},
["Lazo putrefacto"] = {
236811,
},
["Sangría de Sargeras"] = {
236821,
396592,
},
["Escudo Pezuña de Acero"] = {
236828,
238039,
},
["Embate de Pezuña de Acero"] = {
236829,
236830,
236831,
},
["Camino de Eyir"] = {
236834,
236835,
236836,
237094,
238465,
},
["Carga solar"] = {
236837,
236838,
236843,
236895,
236901,
1265151,
1265155,
1265163,
1265172,
1265192,
1265262,
1265292,
},
["Luz calmante"] = {
236846,
},
["Seat 1"] = {
236858,
},
["Salto del cielo 01"] = {
236866,
236867,
},
["Salto del cielo 02"] = {
236868,
236869,
},
["Salto del cielo 03"] = {
236870,
236871,
},
["Salto del cielo 04"] = {
236872,
236873,
},
["Clank"] = {
236875,
236886,
236894,
236913,
236914,
236932,
},
["Invocar a agostizos"] = {
236888,
236889,
236890,
236891,
236892,
384139,
384140,
},
["Poderío crepitante"] = {
236907,
236909,
},
["Regatear a la alta"] = {
236923,
},
["Regatear a la baja"] = {
236924,
},
["Pelota en juego"] = {
236926,
},
["Capturar punto 1"] = {
236931,
},
["¡Machaca!"] = {
236945,
},
["Lanzamiento de caos"] = {
236947,
},
["Lanza de barrido"] = {
236948,
236972,
238448,
238449,
238450,
238451,
238453,
378950,
},
["Colmillos siniestros"] = {
236952,
236954,
},
["Muerte llameante"] = {
236966,
239024,
},
["Territorio controlado por la Alianza"] = {
236968,
},
["Capturar punto 2"] = {
236976,
},
["Alivio antiguo"] = {
236982,
},
["Mazmorra de duelo de mascotas: Minas de la Muerte"] = {
237003,
},
["Lanza glacial"] = {
237004,
237005,
237012,
237026,
},
["Fragmento cortante"] = {
237033,
},
["Invocar chiribitas"] = {
237040,
237041,
237042,
237043,
237044,
},
["Saliva abrasadora"] = {
237055,
237056,
252637,
},
["Devolviendo"] = {
237066,
273482,
},
["Golpe de trueno"] = {
237068,
237069,
},
["Nave de la Legión Ardiente"] = {
237072,
},
["Vitalidad mística"] = {
237076,
},
["Clasificando correo"] = {
237081,
261854,
},
["Salir"] = {
237082,
283202,
284794,
284795,
287486,
291531,
302724,
351305,
351406,
351477,
351844,
351945,
352350,
363652,
363653,
370684,
370685,
387078,
404786,
404798,
407845,
423793,
424700,
428108,
440945,
447223,
459439,
460640,
460683,
461052,
469212,
470340,
470341,
472431,
1217012,
1221147,
1221205,
1221206,
1226554,
1239286,
1249798,
1252129,
1253288,
1262407,
1262617,
1285790,
1285792,
},
["Launch Azsuna DS Scenario"] = {
237126,
},
["Investigación disponible"] = {
237128,
237133,
237387,
237389,
},
["7.2 Broken Shore - Buildings - Enable Mage Tower Buff for Player"] = {
237135,
},
["Entendido"] = {
237137,
},
["NINGUNO"] = {
237140,
240978,
240983,
240984,
240990,
},
["Frenesí de murciélagos"] = {
237172,
},
["Deflagración vil inestable"] = {
237173,
237174,
237654,
},
["Explorador resucitado"] = {
237177,
237185,
},
["Aterrado"] = {
237179,
237182,
333215,
},
["Ojos tímidos"] = {
237180,
237181,
},
["Mago resucitado"] = {
237184,
},
["Arquera resucitada"] = {
237186,
},
["Refuerzos Illidari: marca de latido"] = {
237214,
237999,
},
["Recolectar cristal"] = {
237240,
237241,
},
["Cristal recolectado"] = {
237242,
},
["Vástago de linaje de sangre"] = {
237250,
},
["Vástago de linaje de Escarcha"] = {
237251,
},
["Vástago de linaje vil"] = {
237252,
},
["Tirar los dados"] = {
237270,
237273,
237274,
237275,
251841,
263629,
1259750,
1304225,
},
["Invocar a jefe Arcano"] = {
237272,
},
["Garrote pulverizador"] = {
237276,
},
["Portal de corcel nefasto"] = {
237280,
},
["Invocar a jefe de Escarcha"] = {
237281,
},
["Carroñero de las dunas"] = {
237286,
},
["Hiena de alabastro"] = {
237287,
},
["Riendas de la hiena de guerra ónice"] = {
237288,
288378,
},
["Regreso a Xoroth"] = {
237289,
},
["Llevando botín"] = {
237290,
271613,
},
["Llevando suministros"] = {
237292,
369548,
369550,
369835,
1239428,
},
["Visto y no visto"] = {
237294,
324701,
345339,
441359,
441762,
1255530,
1255531,
1255533,
1255550,
1255556,
1269039,
1269222,
1271951,
1291873,
},
["Energizar a Goroth"] = {
237333,
},
["Desgarro de plano"] = {
237370,
},
["Barrido de espinas"] = {
237386,
},
["Aroma atrayente"] = {
237391,
242022,
1239302,
1239349,
},
["Indumentaria: armadura de seda de Combatiente vindicativo"] = {
237402,
237404,
},
["Indumentaria: conjunto escamado de Combatiente vindicativo"] = {
237405,
237406,
},
["Indumentaria: armadura de satén de Combatiente vindicativo"] = {
237407,
237408,
},
["Indumentaria: armadura de cota guarnecida de Combatiente vindicativo"] = {
237409,
237410,
},
["Indumentaria: conjunto de placas de Combatiente vindicativo"] = {
237411,
237412,
},
["Indumentaria: armadura de cuero de Combatiente vindicativo"] = {
237413,
237414,
},
["Indumentaria: armadura de piel de hierro de Combatiente vindicativo"] = {
237415,
237416,
},
["Indumentaria: armadura de tejido vil de Combatiente vindicativo"] = {
237417,
237418,
},
["Indumentaria: conjunto de placas de tinieblas de Combatiente vindicativo"] = {
237419,
237420,
},
["Indumentaria: armadura de pellejo de dragón de Combatiente vindicativo"] = {
237421,
237422,
},
["Indumentaria: armadura de anillas de Combatiente vindicativo"] = {
237423,
237424,
},
["Indumentaria: armadura de tejido vil de Gladiador vindicativo"] = {
237425,
237426,
},
["Indumentaria: armadura de satén de Gladiador vindicativo"] = {
237427,
237428,
},
["Indumentaria: armadura de seda de Gladiador vindicativo"] = {
237429,
237430,
},
["Indumentaria: armadura de cuero de Gladiador vindicativo"] = {
237431,
237432,
},
["Indumentaria: armadura de piel de hierro de Gladiador vindicativo"] = {
237433,
237434,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador vindicativo"] = {
237435,
237436,
},
["Indumentaria: armadura de anillas de Gladiador vindicativo"] = {
237437,
237438,
},
["Indumentaria: armadura de cota guarnecida de Gladiador vindicativo"] = {
237439,
237440,
},
["Indumentaria: conjunto escamado de Gladiador vindicativo"] = {
237441,
237442,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador vindicativo"] = {
237443,
237444,
},
["Indumentaria: conjunto de placas de Gladiador vindicativo"] = {
237445,
237446,
},
["Indumentaria: armadura de tela de Combatiente impávido"] = {
237451,
237452,
},
["Indumentaria: conjunto de placas de Combatiente impávido"] = {
237455,
237456,
},
["Indumentaria: armadura de cuero de Combatiente impávido"] = {
237457,
237458,
},
["Indumentaria: armadura de malla de Combatiente impávido"] = {
237467,
237468,
},
["Indumentaria: armadura de tejido vil de Gladiador intrépido"] = {
237469,
237470,
},
["Indumentaria: armadura de satén de Gladiador intrépido"] = {
237471,
237472,
},
["Indumentaria: armadura de seda de Gladiador intrépido"] = {
237473,
237474,
},
["Indumentaria: armadura de cuero de Gladiador intrépido"] = {
237475,
237476,
},
["Indumentaria: armadura de piel de hierro de Gladiador intrépido"] = {
237477,
237478,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador intrépido"] = {
237479,
237480,
},
["Indumentaria: armadura de anillas de Gladiador intrépido"] = {
237481,
237482,
},
["Indumentaria: armadura de cota guarnecida de Gladiador intrépido"] = {
237483,
237484,
},
["Indumentaria: conjunto escamado de Gladiador intrépido"] = {
237485,
237486,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador intrépido"] = {
237487,
237488,
},
["Indumentaria: conjunto de placas de Gladiador intrépido"] = {
237489,
237490,
},
["Indumentaria: armadura de tejido vil de Gladiador intrépido de élite"] = {
237491,
237492,
},
["Indumentaria: armadura de satén de Gladiador intrépido de élite"] = {
237493,
237494,
},
["Indumentaria: armadura de seda de Gladiador intrépido de élite"] = {
237495,
237496,
},
["Indumentaria: armadura de cuero de Gladiador intrépido de élite"] = {
237497,
237498,
},
["Indumentaria: armadura de piel de hierro de Gladiador intrépido de élite"] = {
237499,
237500,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador intrépido de élite"] = {
237501,
237502,
},
["Indumentaria: armadura de anillas de Gladiador intrépido de élite"] = {
237503,
237504,
},
["Indumentaria: armadura de cota guarnecida de Gladiador intrépido de élite"] = {
237505,
237506,
},
["Indumentaria: conjunto escamado de Gladiador intrépido de élite"] = {
237507,
237508,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador intrépido de élite"] = {
237509,
237510,
},
["Escarcha rúnica"] = {
238043,
},
["Indumentaria: conjunto de placas de Gladiador intrépido de élite"] = {
237511,
237512,
},
["Indumentaria: armadura de piel vil de Gladiador intrépido de élite"] = {
237513,
237514,
},
["Indumentaria: armadura de tejido vil de Gladiador vindicativo de élite"] = {
237515,
237516,
},
["Indumentaria: armadura de satén de Gladiador vindicativo de élite"] = {
237517,
237518,
},
["Indumentaria: armadura de seda de Gladiador vindicativo de élite"] = {
237519,
237520,
},
["Indumentaria: armadura de cuero de Gladiador vindicativo de élite"] = {
237521,
237522,
},
["Indumentaria: armadura de piel de hierro de Gladiador vindicativo de élite"] = {
237523,
237524,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador vindicativo de élite"] = {
237525,
237526,
},
["Indumentaria: armadura de anillas de Gladiador vindicativo de élite"] = {
237527,
237528,
},
["Indumentaria: armadura de cota guarnecida de Gladiador vindicativo de élite"] = {
237529,
237530,
},
["Indumentaria: conjunto escamado de Gladiador vindicativo de élite"] = {
237531,
237532,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador vindicativo de élite"] = {
237533,
237534,
},
["Indumentaria: conjunto de placas de Gladiador vindicativo de élite"] = {
237535,
237536,
},
["Indumentaria: armadura de piel vil de Gladiador vindicativo de élite"] = {
237537,
237538,
},
["Indumentaria: armadura de piel vil de Combatiente vindicativo"] = {
237539,
237540,
},
["Indumentaria: armadura de piel vil de Gladiador vindicativo"] = {
237541,
237542,
},
["Indumentaria: armadura de piel vil de Gladiador intrépido"] = {
237545,
237546,
},
["Resucitar a los muertos"] = {
237550,
245814,
250454,
250487,
257846,
257855,
257867,
258309,
272183,
324058,
},
["Hurgando en el Vacío"] = {
237551,
},
["Aura de Resguardo del cielo del Kirin Tor"] = {
237553,
},
["Rejuvenecimiento vil"] = {
237558,
},
["Gesta de montura de cazador"] = {
237559,
},
["Lluvia virulenta"] = {
237565,
237566,
237567,
237568,
},
["Realizando el ritual"] = {
237572,
321075,
},
["Celeridad ardiente"] = {
237573,
237577,
237583,
},
["Reflejo de las Sombras: desesperanza"] = {
237590,
},
["Canal de elemental de aire"] = {
237595,
},
["Descuartizamiento abrasador"] = {
237596,
240293,
240294,
240295,
245857,
245858,
245859,
245861,
},
["Scared Cosmetic"] = {
237597,
},
["Invocar águila de guerra"] = {
237603,
},
["Protección de Cuerno del Cielo"] = {
237606,
},
["Llevar brebaje"] = {
237608,
},
["Llamar a águila de guerra"] = {
237609,
},
["Invocar a cervecero de Cerveza de Trueno"] = {
237610,
237612,
237614,
},
["Cervecero de Cerveza de Trueno"] = {
237611,
237613,
237615,
},
["Marcar pasajero"] = {
237617,
303754,
307171,
350753,
366464,
444988,
},
["Marcar cervecero 1"] = {
237619,
},
["Marcar cervecero 2"] = {
237620,
},
["Marcar cervecero 3"] = {
237621,
},
["Teletransporte a gesta de la Reina diosa [DNT]"] = {
237622,
237664,
241107,
},
["Guja espectral"] = {
237633,
},
["Generar guantelete de diablillos viles"] = {
237653,
},
["Radiación vil superior"] = {
237655,
},
["Radiación vil mortal"] = {
237656,
},
["resuse"] = {
237659,
},
["Amalgama de mago"] = {
237668,
},
["Atar a los huesos"] = {
237669,
},
["Eyección de fuego vil"] = {
237671,
237672,
},
["Comprobación de misión"] = {
237678,
237679,
286785,
},
["Corruptor"] = {
237683,
},
["Sujetando la Llama de Thorim"] = {
237685,
},
["Mantener en vertical"] = {
237686,
},
["Fenryr comiendo"] = {
237687,
},
["Gobbo"] = {
237693,
},
["Estado de cerveza de Odyn"] = {
237709,
},
["Granada aturdidora Arcana"] = {
237711,
237714,
237721,
},
["Golpe de vuelta"] = {
237722,
248812,
267836,
267838,
267841,
267842,
273706,
290025,
387627,
387793,
391382,
395501,
395624,
395725,
395736,
395742,
463499,
463500,
},
["Reflejo desesperado"] = {
237724,
},
["Mirada desdeñosa"] = {
237726,
},
["Alas Oscuras"] = {
237730,
237759,
237761,
237769,
237772,
237833,
239089,
469184,
469188,
469189,
469193,
469198,
469202,
469204,
},
["Defensa de Monte Alto"] = {
237734,
},
["Hotmogu"] = {
237738,
},
["Invocar vehículo de Daumyr"] = {
237749,
237885,
},
["Conversación de Farondis ayuda a los dracos azules"] = {
237750,
237753,
},
["Conversación de Farondis ordena la extracción"] = {
237754,
},
["Xeritas Stage 4 Orders Felweaver Conversation"] = {
237756,
},
["Xeritas Stage 5 Taunts Party Conversation"] = {
237757,
},
["Inicio de disolución de las Sombras"] = {
237758,
244331,
},
["Golpe batiente"] = {
237762,
237763,
},
["Teletransporte: Plataforma de Invocación"] = {
237767,
},
["Detonación lunar"] = {
237782,
},
["Marcar ensamblaje"] = {
237783,
},
["Runa vantus: Avatar Caído"] = {
237795,
237820,
},
["Runa vantus: Goroth"] = {
237796,
237821,
},
["Runa vantus: Hermanas de la Luna"] = {
237797,
237822,
},
["Runa vantus: Doncella Vigía"] = {
237798,
237823,
},
["Runa vantus: Harjatan"] = {
237799,
237824,
},
["Runa vantus: Kil'jaeden"] = {
237800,
237825,
},
["Runa vantus: Maestra Sassz'ine"] = {
237801,
237826,
},
["Runa vantus: Huésped Inhóspito"] = {
237802,
237827,
},
["Runa vantus: Inquisición demoníaca"] = {
237803,
237828,
},
["Eliminar guardián de Almai"] = {
237836,
},
["Estado de cerveza vrykul"] = {
237837,
},
["Fijado en Goldrinn"] = {
237839,
},
["Gesta: Las Minas de la Muerte"] = {
237840,
},
["Fantasma azul"] = {
237848,
},
["Torre de magi ogros"] = {
237852,
},
["Cañones de cubierta"] = {
237853,
243589,
},
["Retraso en diálogo de cólera"] = {
237856,
},
["Cancelar todos los cambios de forma, transformaciones y reflejos y montar"] = {
237859,
},
["Neblina vil"] = {
237872,
},
["Poción de sanación valerosa"] = {
237875,
},
["Poción de armadura valerosa"] = {
237876,
},
["Carga desdeñosa"] = {
237891,
238462,
238469,
},
["Estallido sombrío"] = {
237892,
237893,
237894,
237895,
237896,
237901,
237902,
},
["Espíritu calmado"] = {
237897,
},
["Cólera de Daumyr"] = {
237898,
237899,
237905,
237906,
238001,
},
["Tótem de Oleada vil"] = {
237903,
243224,
},
["Escudo de corrupción"] = {
237907,
},
["Detonación rúnica"] = {
237908,
237910,
237911,
237912,
237914,
239021,
},
["Iniciar canalización"] = {
237909,
},
["Diluvio de Daumyr"] = {
237915,
},
["Persecución"] = {
237938,
},
["Tótem Nexo Terrestre vil"] = {
237942,
},
["Sangre del padre"] = {
237945,
237946,
},
["Ira de rabioso"] = {
237947,
1236727,
1236728,
1241723,
},
["Conocimiento ancestral"] = {
237949,
237952,
},
["Ídolo drógbar"] = {
237951,
237953,
237954,
237955,
},
["Reducción de daño de caída"] = {
237956,
274236,
},
["Égida infecta"] = {
237957,
},
["Ancestro Pezuña de Acero"] = {
237974,
237976,
237992,
238022,
238023,
238025,
},
["Refuerzos extraordinarios"] = {
237993,
},
["Remanencia de Luz"] = {
237994,
238028,
},
["Zapador de segunda"] = {
237995,
},
["Llama vil humeante"] = {
237996,
238000,
238003,
},
["Debilitamiento ligero"] = {
237997,
},
["Nova de fuerza cataclísmica"] = {
238005,
},
["Minerva: Montar sobre Daumyr: Bombardeo"] = {
238009,
},
["Invocar a chamán Crin de Río"] = {
238013,
},
["Orbe de valor"] = {
238014,
238017,
238019,
238020,
243584,
},
["Águilas Cuerno del Cielo preparadas"] = {
238034,
},
["Canalización de Mor'zul"] = {
238036,
},
["Festín de carroña"] = {
238042,
},
["Latigazo de las Sombras"] = {
238044,
},
["Ojos grandes"] = {
238045,
},
["Sufrimiento persistente"] = {
238046,
},
["Luz de la estrella vespertina"] = {
238047,
},
["Garras destrozadoras"] = {
238048,
405300,
},
["Luz de luna centelleante"] = {
238049,
},
["Restauración eterna"] = {
238050,
},
["Serpientes sinuosas"] = {
238051,
},
["Flechas infalibles"] = {
238052,
},
["Mandíbulas de mangosta"] = {
238053,
},
["Intensidad de Aegwynn"] = {
238054,
},
["Prequemado"] = {
238055,
},
["Lanza obsidiana"] = {
238056,
},
["Jarabe de oscuridad"] = {
238057,
},
["Zarcillos de reanimación"] = {
238058,
},
["Doble personalidad"] = {
238059,
316529,
316536,
316473,
316481,
316484,
316510,
316528,
316600,
},
["Munificencia de Tyr"] = {
238060,
},
["Égida sagrada"] = {
238061,
385515,
},
["Veredicto justo"] = {
238062,
238996,
267610,
267611,
},
["Indulgencia"] = {
238063,
},
["Caricia de los Naaru"] = {
238064,
},
["Oscuridad maligna"] = {
238065,
},
["Asfixiador"] = {
238066,
},
["Sablemetría"] = {
238067,
},
["Desestabilización elemental"] = {
238069,
},
["Martillo aplastante"] = {
238070,
},
["Levantamareas"] = {
238071,
},
["Agredir"] = {
238072,
},
["Mano izquierda de la oscuridad"] = {
238073,
238998,
},
["Pulso de la batalla"] = {
238076,
},
["Bastión de los Aspectos"] = {
238077,
},
["Escalofríos rúnicos"] = {
238079,
},
["Presagista de la muerte"] = {
238080,
413750,
},
["Almas emergentes"] = {
238082,
243160,
},
["Creciente y menguante"] = {
238083,
239952,
},
["Furia de Crinceniza"] = {
238084,
240670,
},
["Tejer carne"] = {
238085,
},
["Alegría de la primavera"] = {
238086,
240484,
},
["Tajo del trueno"] = {
238087,
243234,
},
["Pies de viento"] = {
238088,
240777,
},
["Vínculo de garfas"] = {
238089,
},
["Avaricia de Aluneth"] = {
238090,
},
["Calidez del fénix"] = {
238091,
240671,
},
["Lluvia congelante"] = {
238092,
240555,
270232,
270233,
373131,
389604,
389620,
389637,
389966,
389971,
390180,
390186,
390191,
390205,
394074,
395191,
},
["Insatisfecho"] = {
238093,
},
["Brumas efusivas"] = {
238094,
},
["Maestro de combinaciones"] = {
238095,
240672,
},
["Defensor de la verdad"] = {
238097,
240059,
},
["Bendición de la Crematoria"] = {
238098,
242981,
},
["Tiranía del dolor"] = {
238099,
242094,
},
["Clemencia angelical"] = {
238100,
},
["Brebaje denso"] = {
238102,
240523,
240525,
},
["Vigor de las Hojas Pérfidas"] = {
238103,
},
["Vorágine henchida"] = {
238105,
381707,
},
["Vientos de cambio"] = {
238106,
381517,
381518,
383059,
},
["Semillas siniestras"] = {
238108,
},
["Mandíbulas de las Sombras"] = {
238109,
242922,
1227814,
},
["Grito de caos"] = {
238110,
243011,
387522,
387547,
},
["Alma de la matanza"] = {
238111,
240432,
},
["Sangre jurada"] = {
238112,
},
["Escamas relucientes"] = {
238113,
},
["Bebedora de almas"] = {
238114,
240558,
},
["Rompetronos"] = {
238115,
},
["Garras negras"] = {
238116,
},
["Embate caótico"] = {
238117,
},
["Alma flameante"] = {
238118,
},
["Invocación circadiana"] = {
238119,
240606,
240607,
},
["Flaqueza del flebotomista"] = {
238120,
},
["Pronóstico vapuleador"] = {
238121,
},
["Enraizamiento profundo"] = {
238122,
},
["Comandante cobra"] = {
238123,
243042,
},
["Ráfaga ciclónica"] = {
238124,
242712,
},
["Ecos de Ohn'ara"] = {
238125,
},
["Tiempo y espacio"] = {
238126,
240689,
240692,
},
["Erupción glacial"] = {
238128,
242851,
},
["Trago rápido"] = {
238129,
383764,
388505,
},
["Susurros de Shaohao"] = {
238130,
242400,
},
["Alba sagrada"] = {
238132,
243174,
},
["Incondicional bendito"] = {
238133,
242869,
},
["Juzgar como indigno"] = {
238134,
},
["Barrera eterna"] = {
238135,
},
["Onda cósmica"] = {
238136,
243241,
},
["Latigazo de locura"] = {
238137,
240843,
344838,
},
["Circulación siniestra"] = {
238138,
},
["Dados trucados"] = {
238139,
240837,
256170,
256171,
1216708,
},
["Tormenta sísmica"] = {
238141,
},
["Llamas lacerantes"] = {
238142,
240842,
334046,
334168,
},
["Aguas profundas"] = {
238143,
295530,
295531,
295570,
1284945,
1284952,
},
["Ascensión de Thal'kiel"] = {
238145,
242832,
},
["Falla de llamas"] = {
238146,
242983,
243045,
390715,
390717,
394832,
423874,
423884,
1280875,
},
["Precisión de verdugo"] = {
238147,
242188,
262128,
272866,
272867,
272870,
386633,
386634,
},
["Muerte y gloria"] = {
238148,
},
["Trueno de Neltharion"] = {
238149,
243016,
},
["Crear objeto"] = {
238151,
238153,
238154,
238155,
238156,
238157,
238158,
238159,
238160,
238161,
238162,
238163,
238164,
238165,
238166,
238167,
238168,
238169,
238170,
238171,
238172,
238173,
238174,
238175,
238176,
238177,
238178,
238179,
238180,
238181,
238182,
238183,
238184,
238185,
238186,
238187,
238188,
238189,
238190,
238191,
238192,
238193,
238194,
238195,
238196,
238197,
238198,
238199,
238200,
238201,
238202,
238203,
238204,
238205,
238206,
238207,
238208,
238209,
238210,
238211,
238212,
238213,
238214,
238215,
238216,
238217,
238218,
238219,
238220,
238221,
238222,
238223,
238224,
238225,
238226,
238227,
238228,
238229,
238230,
238231,
238232,
238233,
238235,
238236,
238237,
238238,
238239,
238240,
238241,
238242,
238243,
238254,
238255,
238256,
238257,
238258,
238259,
238260,
238261,
238262,
238263,
238264,
238265,
238266,
238267,
238268,
238269,
238270,
238271,
238272,
238273,
238274,
238275,
238276,
238277,
238278,
238279,
238280,
238281,
238282,
238283,
238284,
238285,
238286,
238287,
238288,
238289,
238290,
238291,
238292,
238293,
238294,
238295,
238296,
238297,
238298,
238436,
239581,
239583,
239584,
239586,
239587,
239589,
239590,
239591,
239592,
239596,
239597,
239598,
239599,
239600,
239601,
239602,
239603,
239604,
239605,
239606,
239607,
239608,
239609,
239610,
239611,
239612,
239613,
239614,
239615,
239616,
239617,
239618,
239619,
239620,
239621,
239622,
239910,
243727,
243728,
243729,
243730,
243731,
243732,
243733,
243734,
243735,
243736,
243738,
243740,
243741,
243742,
243743,
243744,
243745,
243746,
244352,
244353,
244354,
244355,
244356,
244357,
244358,
244359,
244360,
244363,
244365,
244367,
244369,
244370,
244372,
244374,
244375,
244376,
244377,
244378,
244379,
244423,
244424,
244425,
244426,
244427,
244428,
244429,
244430,
244431,
244432,
244434,
244435,
244436,
244437,
244438,
305183,
306454,
449788,
},
["Haz de pilón"] = {
238244,
238335,
240630,
},
["Cadena atenazante"] = {
238253,
},
["Terreno dificultoso"] = {
238300,
369336,
369337,
},
["Invocar a espíritu Altonato dócil"] = {
238301,
},
["Modificación de escala 100%"] = {
238309,
},
["Invocar nodo lucrativo"] = {
238314,
238404,
},
["Remanencia vil"] = {
238316,
238408,
},
["Transformación de Altonato"] = {
238317,
},
["Tormenta espiral"] = {
238319,
238326,
238327,
238334,
},
["Mazmorra de duelo de mascotas: Gnomeregan"] = {
238324,
285637,
286154,
},
["Invocar a espíritu Altonato perturbado"] = {
238409,
238411,
238412,
238414,
},
["Invocar fosa común"] = {
238415,
},
["Ecos viles"] = {
238416,
238417,
238419,
238420,
},
["Invocar diario"] = {
238421,
},
["Tribus de Monte Alto"] = {
238423,
},
["Movilizar fuerzas"] = {
238427,
},
["Llama aterradora rebosante"] = {
238429,
238430,
238455,
250918,
250919,
340796,
342560,
},
["Megapatada"] = {
238437,
},
["Invocar súcubos"] = {
238439,
238440,
238441,
},
["Dando antídoto"] = {
238444,
},
["Invocar a Señor del Foso reanimado"] = {
238447,
},
["Corcel de cólera azufrado de los Señores abisales"] = {
238452,
},
["Corcel de cólera maldito de los Señores abisales"] = {
238454,
},
["Invocar calavera de Señor del Foso"] = {
238456,
},
["Invocar cuerno"] = {
238457,
},
["Residuo de alma"] = {
238459,
358495,
},
["Runa de valor"] = {
238466,
},
["Luz del tejesueños"] = {
238467,
},
["Escamas viles endurecidas"] = {
238471,
243184,
},
["Extinguir vida"] = {
238472,
238475,
},
["Endurecer escamas viles"] = {
238473,
},
["AK"] = {
238474,
},
["Escamas debilitadas"] = {
238476,
},
["Biblioteca maravillosa"] = {
238477,
238479,
243488,
243489,
243490,
243491,
243492,
243493,
243600,
243601,
243602,
243603,
243606,
243607,
243608,
243823,
},
["Hacia las Tierras Sombrías"] = {
238478,
},
["Ficción atrapadora"] = {
238480,
},
["Invoca un corcel vil"] = {
238481,
},
["Biografía cautivadora"] = {
238483,
238484,
},
["Introducción completada"] = {
238491,
},
["Invocar nodos demoníacos"] = {
238494,
238495,
238496,
},
["Sigilo del Lirio Nocturno"] = {
238497,
238507,
238508,
},
["Piedra de terror"] = {
238498,
},
["Golpe de la Sombra"] = {
238499,
},
["Llama aterradora enfocada"] = {
238502,
238505,
},
["Explosión aterradora enfocada"] = {
238503,
},
["Fin de disolver Arcano"] = {
238504,
255976,
256395,
256543,
},
["Inicio de disolución de resistencia"] = {
238506,
},
["Marcha de los Marchitos"] = {
238509,
238510,
238511,
238512,
},
["Lanzar cajón de Lenguavermis"] = {
238520,
238522,
},
["Marca de la resistencia"] = {
238521,
},
["Viajar a la Cornisa Vuelovil"] = {
238529,
},
["Absorbiendo el poder de Elune"] = {
238533,
},
["Engrasar los mecanismos"] = {
238534,
},
["Launch Highmountain DS Scenario"] = {
238536,
},
["Gesta de calentamiento Santuario de Aviana"] = {
238539,
},
["Fragmentos de maná antiguos"] = {
238541,
238542,
238546,
},
["Alivio demoníaco"] = {
238543,
},
["Fijar gusano enterrado"] = {
238544,
},
["Desaparición de espíritu de Clara"] = {
238545,
},
["Robar corcel vil"] = {
238547,
},
["Iniciar fase 2"] = {
238549,
},
["Brebaje salvaje"] = {
238550,
},
["Festín del cazador"] = {
238551,
},
["Arrojar hueso"] = {
238552,
238553,
},
["Invocar introducción de águila de guerra"] = {
238554,
},
["Runa vantus: Tumba de Sargeras"] = {
238555,
238577,
238578,
238579,
},
["Miseria"] = {
238558,
243961,
},
["Cuello anillado"] = {
238561,
},
["Bilis negra"] = {
238563,
},
["Aura JR de guardián"] = {
238564,
},
["Envenenado con energía vil"] = {
238565,
},
["Lanzamiento de gesta de La advertencia de Azeroth"] = {
238571,
},
["Teletransporte a Los Pantanales"] = {
238581,
},
["Suplicio mental"] = {
238584,
316711,
316713,
},
["Machaque de odio"] = {
238586,
251626,
253613,
},
["Trato oscuro"] = {
238591,
267407,
267409,
273405,
273406,
442184,
},
["Hoja desgarradora"] = {
238594,
253610,
},
["Saltar 01"] = {
238597,
238638,
268820,
},
["Saltar 02"] = {
238599,
},
["Latido lento"] = {
238600,
},
["Sujeto"] = {
238603,
},
["Saludo de Vethir"] = {
238604,
},
["Viajar al Martillo Vil"] = {
238611,
},
["Sangrado periódico"] = {
238614,
238615,
},
["Saludar a lobohalcón"] = {
238625,
},
["Maldición de gusanos"] = {
238626,
238628,
238629,
},
["Celebra toda la noche"] = {
238633,
238635,
},
["Despojar IAQ"] = {
238640,
},
["Marcar a Ryanna"] = {
238644,
},
["Bramido salvaje"] = {
238657,
241758,
1303951,
},
["Espíritu salvaje"] = {
238658,
328520,
},
["Barrido salvaje"] = {
238660,
401366,
},
["Aparición salvaje"] = {
238664,
238665,
238670,
238671,
},
["Huida de Tugar"] = {
238667,
},
["Vientos salvajes"] = {
238676,
238680,
241755,
357896,
357903,
357907,
357908,
385748,
428816,
428907,
428915,
428918,
},
["Sátira sofocante"] = {
238678,
},
["Actualizar"] = {
238683,
243478,
431791,
},
["Lanza de venganza"] = {
238690,
238691,
},
["Thisalee está cerca"] = {
238702,
239119,
239202,
},
["Transformar gusano enterrado"] = {
238703,
},
["Indumentaria: armadura de tejido vil de Gladiador cataclísmico"] = {
238704,
},
["Indumentaria: armadura de satén de Gladiador cataclísmico"] = {
238706,
},
["Indumentaria: armadura de seda de Gladiador cataclísmico"] = {
238708,
},
["Indumentaria: armadura de cuero de Gladiador cataclísmico"] = {
238710,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador cataclísmico"] = {
238712,
},
["Indumentaria: armadura de anillas de Gladiador cataclísmico"] = {
238714,
},
["Indumentaria: armadura de cota guarnecida de Gladiador cataclísmico"] = {
238716,
},
["Indumentaria: conjunto escamado de Gladiador cataclísmico"] = {
238718,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador cataclísmico"] = {
238720,
},
["Indumentaria: conjunto de placas de Gladiador cataclísmico"] = {
238722,
},
["Indumentaria: armadura de tejido vil de Gladiador cataclísmico de élite"] = {
238724,
},
["Indumentaria: armadura de satén de Gladiador cataclísmico de élite"] = {
238726,
},
["Indumentaria: armadura de seda de Gladiador cataclísmico de élite"] = {
238728,
},
["Indumentaria: armadura de cuero de Gladiador cataclísmico de élite"] = {
238730,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador cataclísmico de élite"] = {
238732,
},
["Indumentaria: armadura de anillas de Gladiador cataclísmico de élite"] = {
238734,
},
["Indumentaria: armadura de cota guarnecida de Gladiador cataclísmico de élite"] = {
238736,
},
["Indumentaria: conjunto escamado de Gladiador cataclísmico de élite"] = {
238738,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador cataclísmico de élite"] = {
238740,
},
["Indumentaria: conjunto de placas de Gladiador cataclísmico de élite"] = {
238742,
},
["Indumentaria: armadura de tejido vil de Gladiador implacable"] = {
238744,
},
["Indumentaria: armadura de satén de Gladiador implacable"] = {
238746,
},
["Indumentaria: armadura de seda de Gladiador implacable"] = {
238748,
},
["Indumentaria: armadura de cuero de Gladiador implacable"] = {
238750,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador implacable"] = {
238752,
},
["Indumentaria: armadura de anillas de Gladiador implacable"] = {
238754,
},
["Indumentaria: armadura de cota guarnecida de Gladiador implacable"] = {
238756,
},
["Indumentaria: conjunto escamado de Gladiador implacable"] = {
238758,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador implacable"] = {
238760,
},
["Indumentaria: conjunto de placas de Gladiador implacable"] = {
238762,
},
["Indumentaria: armadura de tejido vil de Gladiador implacable de élite"] = {
238764,
},
["Indumentaria: armadura de satén de Gladiador implacable de élite"] = {
238766,
},
["Indumentaria: armadura de seda de Gladiador implacable de élite"] = {
238768,
},
["Indumentaria: armadura de cuero de Gladiador implacable de élite"] = {
238770,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador implacable de élite"] = {
238772,
},
["Indumentaria: armadura de anillas de Gladiador implacable de élite"] = {
238774,
},
["Indumentaria: armadura de cota guarnecida de Gladiador implacable de élite"] = {
238776,
},
["Indumentaria: conjunto escamado de Gladiador implacable de élite"] = {
238778,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador implacable de élite"] = {
238780,
},
["Indumentaria: conjunto de placas de Gladiador implacable de élite"] = {
238782,
},
["Indumentaria: armadura de tejido vil de Gladiador sañoso"] = {
238784,
},
["Indumentaria: armadura de satén de Gladiador sañoso"] = {
238786,
},
["Indumentaria: armadura de seda de Gladiador sañoso"] = {
238788,
},
["Indumentaria: armadura de cuero de Gladiador sañoso"] = {
238790,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador sañoso"] = {
238792,
},
["Indumentaria: armadura de anillas de Gladiador sañoso"] = {
238794,
},
["Indumentaria: armadura de cota guarnecida de Gladiador sañoso"] = {
238796,
},
["Indumentaria: conjunto escamado de Gladiador sañoso"] = {
238798,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador sañoso"] = {
238800,
},
["Indumentaria: conjunto de placas de Gladiador sañoso"] = {
238802,
},
["Indumentaria: armadura de tejido vil de Gladiador sanguinario"] = {
238804,
},
["Indumentaria: armadura de satén de Gladiador sanguinario"] = {
238806,
},
["Indumentaria: armadura de seda de Gladiador sanguinario"] = {
238808,
},
["Kill Credit: Fire"] = {
239289,
},
["Indumentaria: armadura de cuero de Gladiador sanguinario"] = {
238810,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador sanguinario"] = {
238812,
},
["Indumentaria: armadura de anillas de Gladiador sanguinario"] = {
238814,
},
["Indumentaria: armadura de cota guarnecida de Gladiador sanguinario"] = {
238816,
},
["Indumentaria: conjunto escamado de Gladiador sanguinario"] = {
238818,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador sanguinario"] = {
238820,
},
["Indumentaria: conjunto de placas de Gladiador sanguinario"] = {
238822,
},
["Indumentaria: armadura de tejido vil de Gladiador colérico"] = {
238824,
},
["Indumentaria: armadura de satén de Gladiador colérico"] = {
238826,
},
["Indumentaria: armadura de seda de Gladiador colérico"] = {
238828,
},
["Indumentaria: armadura de cuero de Gladiador colérico"] = {
238830,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador colérico"] = {
238832,
},
["Indumentaria: armadura de anillas de Gladiador colérico"] = {
238834,
},
["Indumentaria: armadura de cota guarnecida de Gladiador colérico"] = {
238836,
},
["Indumentaria: armadura escamada de Gladiador colérico"] = {
238838,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador colérico"] = {
238840,
},
["Indumentaria: armadura de placas de Gladiador colérico"] = {
238842,
},
["Indumentaria: armadura de tejido vil de Gladiador incansable"] = {
238844,
},
["Indumentaria: armadura de satén de Gladiador incansable"] = {
238846,
},
["Indumentaria: armadura de seda de Gladiador incansable"] = {
238848,
},
["Indumentaria: armadura de cuero de Gladiador incansable"] = {
238850,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador incansable"] = {
238852,
},
["Indumentaria: armadura de anillas de Gladiador incansable"] = {
238854,
},
["Indumentaria: armadura de cota guarnecida de Gladiador incansable"] = {
238856,
},
["Indumentaria: armadura escamada de Gladiador incansable"] = {
238858,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador incansable"] = {
238860,
},
["Indumentaria: armadura de placas de Gladiador incansable"] = {
238862,
},
["Indumentaria: armadura de tejido vil de Gladiador furioso"] = {
238864,
},
["Indumentaria: armadura de satén de Gladiador furioso"] = {
238866,
},
["Indumentaria: armadura de seda de Gladiador furioso"] = {
238868,
},
["Indumentaria: armadura de cuero de Gladiador furioso"] = {
238870,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador furioso"] = {
238872,
},
["Indumentaria: armadura de anillas de Gladiador furioso"] = {
238874,
},
["Indumentaria: armadura de cota guarnecida de Gladiador furioso"] = {
238876,
},
["Indumentaria: armadura escamada de Gladiador furioso"] = {
238878,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador furioso"] = {
238880,
},
["Indumentaria: armadura de placas de Gladiador furioso"] = {
238882,
},
["Indumentaria: armadura de tejido vil de Gladiador mortal"] = {
238884,
},
["Indumentaria: armadura de satén de Gladiador mortal"] = {
238886,
},
["Indumentaria: armadura de seda de Gladiador mortal"] = {
238888,
},
["Indumentaria: armadura de cuero de Gladiador mortal"] = {
238890,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador mortal"] = {
238892,
},
["Indumentaria: armadura de anillas de Gladiador mortal"] = {
238894,
},
["Indumentaria: armadura de cota guarnecida de Gladiador mortal"] = {
238896,
},
["Indumentaria: armadura escamada de Gladiador mortal"] = {
238898,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador mortal"] = {
238900,
},
["Indumentaria: armadura de placas de Gladiador mortal"] = {
238902,
},
["Indumentaria: armadura de tejido vil de Gladiador odioso"] = {
238904,
},
["Indumentaria: armadura de satén de Gladiador odioso"] = {
238906,
},
["Indumentaria: armadura de seda de Gladiador odioso"] = {
238908,
},
["Indumentaria: armadura de cuero de Gladiador odioso"] = {
238910,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador odioso"] = {
238912,
},
["Indumentaria: armadura de anillas de Gladiador odioso"] = {
238914,
},
["Indumentaria: armadura de cota guarnecida de Gladiador odioso"] = {
238916,
},
["Indumentaria: armadura escamada de Gladiador odioso"] = {
238918,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador odioso"] = {
238920,
},
["Indumentaria: armadura de placas de Gladiador odioso"] = {
238922,
},
["Indumentaria: armadura de tejido vil de Gladiador indómito"] = {
238924,
},
["Indumentaria: armadura de satén de Gladiador indómito"] = {
238926,
},
["Indumentaria: armadura de seda de Gladiador indómito"] = {
238928,
},
["Indumentaria: armadura de cuero de Gladiador indómito"] = {
238930,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador indómito"] = {
238932,
},
["Indumentaria: armadura de anillas de Gladiador indómito"] = {
238934,
},
["Indumentaria: armadura de cota guarnecida de Gladiador indómito"] = {
238936,
},
["Indumentaria: armadura escamada de Gladiador indómito"] = {
238938,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador indómito"] = {
238940,
},
["Indumentaria: armadura de placas de Gladiador indómito"] = {
238942,
},
["Indumentaria: armadura de tejido vil de Gladiador brutal"] = {
238944,
},
["Indumentaria: armadura de satén de Gladiador brutal"] = {
238945,
},
["Indumentaria: armadura de seda de Gladiador brutal"] = {
238946,
},
["Indumentaria: armadura de cuero de Gladiador brutal"] = {
238947,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador brutal"] = {
238948,
},
["Indumentaria: armadura de anillas de Gladiador brutal"] = {
238949,
},
["Indumentaria: armadura de cota guarnecida de Gladiador brutal"] = {
238950,
},
["Indumentaria: armadura escamada de Gladiador brutal"] = {
238951,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador brutal"] = {
238952,
},
["Indumentaria: armadura de tejido vil de Gladiador vengativo"] = {
238954,
},
["Indumentaria: armadura de satén de Gladiador vengativo"] = {
238955,
},
["Indumentaria: armadura de seda de Gladiador vengativo"] = {
238956,
},
["Indumentaria: armadura de cuero de Gladiador vengativo"] = {
238957,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador vengativo"] = {
238958,
},
["Indumentaria: armadura de anillas de Gladiador vengativo"] = {
238959,
},
["Indumentaria: armadura de cota guarnecida de Gladiador vengativo"] = {
238960,
},
["Indumentaria: armadura escamada de Gladiador vengativo"] = {
238961,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador vengativo"] = {
238962,
},
["Indumentaria: armadura de placas de Gladiador vengativo"] = {
238963,
},
["Indumentaria: armadura de tejido vil de Gladiador despiadado"] = {
238964,
},
["Indumentaria: armadura de satén de Gladiador despiadado"] = {
238965,
},
["Indumentaria: armadura de seda de Gladiador despiadado"] = {
238966,
},
["Indumentaria: armadura de cuero de Gladiador despiadado"] = {
238967,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador despiadado"] = {
238968,
},
["Indumentaria: armadura de anillas de Gladiador despiadado"] = {
238969,
},
["Indumentaria: armadura de cota guarnecida de Gladiador despiadado"] = {
238970,
},
["Indumentaria: armadura escamada de Gladiador despiadado"] = {
238971,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador despiadado"] = {
238972,
},
["Indumentaria: armadura de placas de Gladiador despiadado"] = {
238973,
},
["Indumentaria: armadura de tejido vil de Gladiador"] = {
238974,
},
["Indumentaria: armadura de satén de Gladiador"] = {
238975,
},
["Indumentaria: armadura de seda de Gladiador"] = {
238976,
},
["Indumentaria: armadura de cuero de Gladiador"] = {
238977,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador"] = {
238978,
},
["Indumentaria: armadura de anillas de Gladiador"] = {
238979,
},
["Indumentaria: armadura de cota guarnecida de Gladiador"] = {
238980,
},
["Indumentaria: armadura escamada de Gladiador"] = {
238981,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador"] = {
238982,
},
["Indumentaria: armadura de placas de Gladiador"] = {
238983,
},
["Bolsillos polvorientos"] = {
238986,
},
["Espinas con púas"] = {
238990,
238991,
},
["Ira vrykul"] = {
238992,
},
["Efecto de muerte"] = {
238993,
288542,
288556,
},
["Fuego vil marchitador"] = {
238994,
},
["Biología Arcana"] = {
239000,
243307,
},
["Corpóreo"] = {
239002,
464371,
},
["Disonancia"] = {
239006,
239007,
239014,
239015,
288572,
312855,
343090,
364447,
409126,
1249584,
1249585,
1267201,
1268666,
1295191,
},
["Invocar águila de guerra de tauren cautivo"] = {
239009,
},
["Ensamblaje bélico forjado por la Luz"] = {
239013,
250830,
251486,
251487,
254808,
},
["Palidez del alma"] = {
239016,
239978,
},
["Destruir nave de la Legión"] = {
239017,
241543,
241682,
},
["Marcar a Thisalee - Asignadora de misiones"] = {
239019,
239127,
},
["Lanza en la espalda"] = {
239020,
},
["Cuidado"] = {
239023,
},
["Arsenal: armas de Gladiador"] = {
239038,
},
["Arsenal: armas de Gladiador despiadado"] = {
239039,
},
["Arsenal: armas de Gladiador vengativo"] = {
239040,
},
["Arsenal: armas de Gladiador brutal"] = {
239041,
},
["Acuerdo del Ocaso de la Legión"] = {
239042,
242583,
242584,
242586,
243096,
},
["Arsenal: armas de Gladiador indómito"] = {
239043,
},
["Ofrenda para Aviana colocada"] = {
239044,
},
["Conversación de introducción de Lasan y Mayla fase 0"] = {
239045,
},
["Mayla Stage 2 Assistant Request Conversation"] = {
239046,
},
["Crolusco de obsidiana"] = {
239049,
},
["Aura: Listo para el portal"] = {
239051,
},
["Llamada de araña"] = {
239052,
239053,
},
["Madeja vil"] = {
239056,
363299,
363301,
},
["Doom Guard LT Ambush Convo"] = {
239059,
},
["Neblina vil no visible"] = {
239060,
},
["\"Lobo solitario\" aceptada"] = {
239061,
},
["Conversación de escolta de Lasan y Mayla fase 5"] = {
239066,
},
["Ráfaga de fragmentos"] = {
239068,
239069,
239071,
248801,
},
["Conversación de eliminar de Lasan, Mayla y Comandante fase 9"] = {
239073,
},
["Conducto de las Sombras"] = {
239084,
239085,
},
["Sombrero gigante"] = {
239090,
},
["Conversación de repasar órdenes de Lasan y Mayla fase 6"] = {
239091,
},
["Lanzar escrito Arcano"] = {
239101,
239113,
240429,
242836,
242837,
},
["Engendro de creación espontánea"] = {
239105,
},
["Matar jefe demonio"] = {
239108,
},
["Engendro de desintegración espontánea"] = {
239111,
},
["Conversación de huida de Lasan y Mayla fase 10"] = {
239116,
},
["Misión de rastreo de caza de tesoros"] = {
239121,
},
["Alerta de portal"] = {
239123,
},
["Alerta de Goldrinn"] = {
239126,
},
["Viajar al Muro Celeste"] = {
239128,
},
["Conversación de partida de Lasan fase 6"] = {
239134,
},
["Erupción atormentada"] = {
239135,
239136,
239144,
},
["Esencia vil"] = {
239137,
},
["Mejora de esencia vil"] = {
239138,
239139,
239140,
239141,
},
["Libro del Invierno Eterno"] = {
239145,
239156,
242838,
},
["Lanzar escrito de Escarcha"] = {
239146,
240380,
240384,
242839,
},
["Thisalee regresa al santuario"] = {
239148,
239241,
},
["Fragmentación espontánea"] = {
239153,
239158,
239159,
241697,
241728,
},
["Opresión de gravedad"] = {
239154,
239155,
},
["Fin de disolución de vileza"] = {
239160,
254220,
257307,
1242968,
},
["Escrito del Silencio Eterno"] = {
239161,
239162,
240556,
242840,
},
["Lanzar escrito de Silencio"] = {
239163,
240554,
242841,
},
["Elegir libro"] = {
239165,
},
["\"El avance de la naturaleza\" aceptada"] = {
239170,
},
["Vileza de arrabio"] = {
239172,
239178,
240249,
240363,
240364,
241556,
241557,
250907,
},
["Extrayendo"] = {
239181,
239183,
239195,
251866,
301058,
311512,
311513,
363865,
385032,
400315,
400841,
407051,
407054,
412603,
412604,
422546,
435110,
1219044,
1219046,
},
["Descoser"] = {
239184,
239186,
},
["Tintes"] = {
239185,
},
["Reparando"] = {
239187,
239189,
250209,
258877,
272322,
272811,
272813,
279604,
286562,
287523,
289067,
289068,
289069,
289070,
291491,
293702,
359362,
392129,
398284,
404322,
407181,
412192,
412197,
412228,
412563,
412564,
429256,
445817,
450541,
455944,
459302,
459305,
459308,
459309,
459310,
469296,
472378,
1226292,
1241817,
1268929,
1271768,
1289298,
},
["Puliendo"] = {
239188,
},
["Forjando martillo"] = {
239191,
239192,
239193,
},
["Engrasando"] = {
239196,
468258,
},
["Remendando"] = {
239197,
},
["Oscuridad latente"] = {
239212,
420588,
442577,
442580,
442581,
457056,
457273,
1280075,
},
["Combustión vil"] = {
239213,
},
["Mirada cegadora"] = {
239215,
239217,
239232,
},
["Teletransporte a la cueva supersecreta"] = {
239218,
},
["Teletransportarse fuera de la cueva supersecreta"] = {
239219,
},
["Protección de Thunderaan"] = {
239222,
},
["Crear envío - Tropa - Guerrero - Grupo de asalto"] = {
239228,
},
["Construir tropa - Guerrero - Grupo de asalto"] = {
239229,
},
["Volar a un lugar seguro"] = {
239231,
},
["Destrucción enfocada"] = {
239235,
239236,
239237,
239238,
},
["Torbellino cosmético"] = {
239239,
},
["Salto de plataforma - Este > Norte"] = {
239240,
},
["Salto de plataforma - Norte > Este"] = {
239252,
},
["Orbe flameante"] = {
239253,
239254,
239256,
244856,
250723,
250746,
250754,
250760,
},
["Salto de plataforma - Este > Sur"] = {
239257,
},
["Salto de plataforma - Norte > Oeste"] = {
239258,
},
["Salto de plataforma - Oeste > Norte"] = {
239259,
},
["Salto de plataforma - Oeste > Sur"] = {
239260,
},
["Salto de plataforma - Sur > Oeste"] = {
239261,
},
["Salto de plataforma - Sur > Este"] = {
239262,
},
["Salto de plataforma - Tierra cosmética"] = {
239263,
},
["Fuego selenita"] = {
239264,
},
["Tormenta de veneno"] = {
239265,
239266,
239268,
239269,
452881,
1309418,
},
["Detonación llameante"] = {
239267,
},
["Aguapura"] = {
239270,
298290,
310557,
1328463,
},
["Crear envío - Tropa - Caballero de la Muerte - Tejescarchas de Caballeros de Ébano"] = {
239273,
},
["Construir tropa - Caballero de la Muerte - Tejescarchas de Caballeros de Ébano"] = {
239274,
},
["Fuego vil aterrador"] = {
239275,
},
["Torrente rugidor"] = {
239277,
239279,
},
["Telarañas viscosas"] = {
239278,
239281,
},
["Lanzar glóbulo"] = {
239284,
239286,
},
["Hebras ardientes"] = {
239288,
},
["Cruzada intachable"] = {
239293,
239294,
},
["Transformación de Karla"] = {
239299,
},
["Regreso a Aguapura"] = {
239300,
298308,
},
["Teletransporte a: Sombrero de Akazamzarak"] = {
239303,
},
["Puñetazo torrencial"] = {
239310,
},
["\"Hacia la arboleda\" aceptada"] = {
239311,
},
["Cauce de almas del cuerno de Helya"] = {
239328,
},
["Filtrar vileza"] = {
239331,
},
["Desterrar pesadillas"] = {
239334,
},
["Presencia purificadora"] = {
239336,
},
["Invocar campeón"] = {
239341,
239346,
},
["Invocar a Daglop"] = {
239342,
},
["Infazzar ha escapado"] = {
239345,
},
["Energía vil curiosa"] = {
239351,
},
["Conversación de introducción de apostador"] = {
239355,
},
["Condumio de campeón"] = {
239356,
},
["Arrebato angustiado"] = {
239358,
},
["Aberrant Light Cosmetic"] = {
239359,
},
["Tapa a presión de aberración"] = {
239360,
},
["Aberrant Fel Cosmetic"] = {
239361,
},
["Pez globo delicioso"] = {
239362,
239369,
239375,
239388,
239393,
239403,
},
["Hipogrifo espectral presto"] = {
239363,
},
["Create Shipment - Troop - Paladin  - Silver Hand Crusaders"] = {
239365,
},
["Build Troop - Paladin - Silver Hand Crusaders"] = {
239366,
},
["Create Shipment - Troop - Priest - Hooded Priests"] = {
239367,
},
["Build Troop - Priest - Hooded Priests"] = {
239368,
},
["Create Shipment - Troop - Rogue - Ravenholdt Assassins"] = {
239370,
},
["Build Troop - Rogue - Ravenholdt Assassins"] = {
239371,
},
["Lanzar hechizo de Elune de las Sombras"] = {
239372,
},
["Create Shipment - Troop - Shaman - Earthen Ring Protectors"] = {
239373,
},
["Build Troop - Shaman - Earthen Ring Protectors"] = {
239374,
},
["Build Troop - Warlock - Felguard Demons"] = {
239377,
},
["Vinculado por el fragmento antiguo"] = {
239380,
239437,
},
["Soltar cubo"] = {
239389,
239410,
},
["Fragmento de vinculación antiguo"] = {
239390,
},
["Beneficio del 20%"] = {
239395,
},
["Beneficio de mitigación del 10%"] = {
239396,
},
["Gesta de calentamiento No me puedes robar el cielo"] = {
239400,
},
["Punzadas de culpabilidad"] = {
239401,
},
["Vórtice hiriente"] = {
239402,
239405,
239406,
240919,
240920,
240922,
242482,
},
["Marejada de sanación"] = {
239404,
239455,
239456,
239909,
},
["Celumbra, la dicotomía de la noche"] = {
239412,
},
["Refugio eterno de la Centinela"] = {
239413,
241331,
241846,
},
["Percha de vigilancia"] = {
239414,
241332,
242066,
},
["Coraje incesante de Rethu"] = {
239415,
241330,
242597,
242599,
242601,
},
["Thunderaan Kill Credit"] = {
239416,
},
["Vientos negros"] = {
239417,
239418,
241988,
242002,
242008,
242017,
},
["Eventos finales"] = {
239421,
},
["Tiburón aterrador"] = {
239423,
239424,
239430,
239434,
239435,
239436,
},
["Machaque desintegrador"] = {
239439,
251921,
},
["Cosmetic - Giant Demonic Circle"] = {
239440,
},
["Portal a Acherus"] = {
239443,
239445,
},
["Sonido de portal"] = {
239449,
},
["Tempestad de Escarcha"] = {
239450,
239595,
239640,
239641,
239896,
},
["Vendaval congelante"] = {
239451,
239452,
239527,
},
["Vientos reconfortantes"] = {
239457,
261525,
},
["Destruir cubo"] = {
239463,
},
["Ocultar escena de jugador"] = {
239464,
278009,
291516,
},
["Sensación inexplicable"] = {
239465,
},
["Crear visión guía"] = {
239466,
},
["Ciclón de tormenta de arena - aleatorio"] = {
239467,
},
["Aura de idioma"] = {
239470,
},
["Rohash Kill Credit"] = {
239472,
},
["Liberar tu espíritu"] = {
239475,
},
["Nezir Kill Credit"] = {
239478,
},
["Anshal Kill Credit"] = {
239479,
},
["Escena de iceberg"] = {
239480,
},
["Espectral helado"] = {
239481,
},
["Agarrar cámara"] = {
239483,
},
["Illidan aparece"] = {
239484,
},
["Illidan se va"] = {
239485,
},
["Erupción caótica"] = {
239486,
241004,
241005,
245017,
},
["Lobo comiendo"] = {
239490,
257295,
},
["Misión de gesta disponible"] = {
239493,
},
["Escena final"] = {
239497,
239498,
239499,
240181,
277512,
},
["Colmillo de peste"] = {
239504,
},
["Aura de reacción"] = {
239517,
240207,
},
["Bronze Dragon Conversation"] = {
239518,
},
["Efecto de invocación"] = {
239519,
},
["Llamar a infernal"] = {
239546,
414748,
},
["Llamar a abisario"] = {
239547,
},
["Ingredientes preparados"] = {
239550,
},
["Red Dragon Conversation 2"] = {
239555,
},
["Gesta de montura de caballero de la Muerte 1"] = {
239557,
},
["Poza de géiser vil"] = {
239562,
},
["Perspicacia demoníaca"] = {
239564,
},
["Salida de gesta de montura de caballero de la Muerte 1"] = {
239571,
},
["Te has reunido con Thisalee"] = {
239572,
},
["Globo de energía vil"] = {
239574,
},
["Bloqueador"] = {
239578,
243910,
253348,
274298,
276735,
280183,
280261,
406824,
465786,
465788,
465794,
1217192,
1217196,
1217197,
1218099,
1218100,
1218101,
1271771,
1271774,
1272150,
1272151,
1286085,
1293179,
1308090,
},
["Invocar el Ojo que todo lo ve"] = {
239623,
},
["Esencia entregada"] = {
239638,
239757,
},
["Tesoros viles"] = {
239645,
},
["Cazador épico"] = {
239647,
},
["Fuerzas de la Orden"] = {
239648,
},
["Golpe Ley"] = {
239654,
239655,
239657,
},
["Mephistroth derrotado"] = {
239658,
},
["Invocar a Tótem Siniestro"] = {
239662,
239664,
239678,
239679,
239680,
},
["Detonación de alma"] = {
239666,
256899,
},
["Maldición de prendedora"] = {
239667,
239670,
},
["Llamada de la manada"] = {
239669,
239671,
},
["Deflagración de fuego fatuo"] = {
239672,
},
["Por la boca muere el pez"] = {
239673,
240223,
1216669,
},
["Gambler Flavor Conversation"] = {
239682,
239683,
239684,
239685,
239686,
},
["Lanzar bolsa"] = {
239690,
},
["Campamento de la Legión infiltrado."] = {
239691,
239692,
},
["Cauce de vida"] = {
239694,
239768,
239771,
},
["Envoltura de alma"] = {
239697,
},
["Alas de libertad"] = {
239737,
239738,
1241704,
},
["Marca oscura"] = {
239739,
239742,
239819,
239824,
239825,
239828,
240127,
240398,
256915,
341900,
341903,
},
["Explosión de Nihil"] = {
239746,
},
["Kil'jaeden derrotado"] = {
239747,
239763,
},
["Reacción de hacha"] = {
239758,
},
["Tanque de guerra qiraji azul"] = {
239766,
},
["Tanque de guerra qiraji rojo"] = {
239767,
},
["Tanque de guerra qiraji morado"] = {
239769,
},
["Tanque de guerra qiraji negro"] = {
239770,
},
["Ensalmamares Kvaldir"] = {
239777,
},
["No lanzar Cauce de vida"] = {
239779,
},
["Explosión de esencia"] = {
239781,
293808,
293923,
359565,
359618,
361519,
369297,
369299,
392268,
396187,
417402,
430835,
},
["Obelisco demoníaco"] = {
239785,
239852,
},
["Animación profana"] = {
239786,
},
["Céfiros de rejuvenecimiento"] = {
239787,
},
["Putrefacción ósea inestable"] = {
239790,
},
["Canal de lanzaorbes"] = {
239800,
},
["Marcar altar"] = {
239805,
},
["Armadura de jaula de almas"] = {
239808,
},
["Disipado"] = {
239809,
},
["Cosa de la tierra de Therazane"] = {
239815,
239831,
239832,
},
["Pico purulento"] = {
239817,
},
["Gesta de montura de caballero de la Muerte 2"] = {
239820,
},
["Explosión rúnica profanada"] = {
239821,
239836,
},
["Alas de murciélago vil ajadas"] = {
239826,
245779,
246465,
},
["¡Sacudiéndote!"] = {
239827,
239830,
},
["Outro Conversation"] = {
239842,
},
["Intro"] = {
239847,
1226841,
1281808,
1281978,
},
["Esfera fulminante"] = {
239871,
},
["Cancelar Marejada de sanación"] = {
239881,
},
["Bendición de Thunderaan"] = {
239882,
},
["Haz de energía vil y Escarcha"] = {
239883,
},
["Haz de energía vil y aire"] = {
239892,
},
["Haz de energía vil y Fuego"] = {
239893,
},
["Supersalto hozen"] = {
239897,
242670,
},
["Aura infernal"] = {
239898,
},
["Brebaje de propulsión"] = {
239899,
},
["Invocación de no-muerto feral"] = {
239900,
239901,
},
["Bastón de supersalto hozen"] = {
239905,
242065,
},
["Granadas de brebaje de tormenta"] = {
239906,
},
["Hoja chorreante"] = {
239907,
239915,
},
["Tribuna de glaciar"] = {
239911,
},
["Escena intermedia"] = {
239912,
260706,
260707,
261031,
265351,
315716,
316231,
},
["Aura de acechador central"] = {
239913,
239914,
},
["Alijo oculto de Lenguavermis despojado"] = {
239916,
},
["Protocolo de contención de vileza"] = {
239917,
239925,
239985,
239986,
},
["7.2 Broken Shore - Buildings - Mage Tower - Unlock Kill Credit"] = {
239922,
},
["Cancelar aura de Calado"] = {
239926,
},
["Cancel Intro Aura (Right)"] = {
239929,
},
["Santuario antiguo"] = {
239933,
},
["Sabiduría antigua"] = {
239936,
},
["Vientos ancestrales"] = {
239937,
},
["Cancel Intro Aura (Left)"] = {
239938,
},
["Quemadura corruptora"] = {
239940,
},
["Temporizador de persecución de gusano enterrado"] = {
239942,
},
["7.2 Broken Shore - Buildings - Mage Tower - Unlock Kill Credit and Cinematic"] = {
239955,
},
["Ciclón de Thunderaan"] = {
239957,
242401,
242402,
242403,
242404,
242405,
242406,
242407,
},
["Potenciación de brebaje vil"] = {
239959,
},
["Inicio de disolución de Garfaluna"] = {
239960,
},
["7.2 Broken Shore - Buildings - Nether Disruptor - Unlock Kill Credit and Play Scene"] = {
239961,
},
["Esfuerzo de guerra"] = {
239966,
},
["Sellar tu destino"] = {
239967,
},
["El destino te sonríe"] = {
239968,
},
["Tiempo de reutilización de campaña"] = {
239972,
},
["Teletransporte a Puesto de Liberación"] = {
239973,
244591,
},
["Conversación: aceptar Secretos dracónicos"] = {
239979,
},
["All Dragons Done Conversation"] = {
239980,
},
["Codex Read  Kill Credit"] = {
239987,
},
["Llamar a vermis de Escarcha"] = {
239989,
},
["Invocar a Aleifir que se puede montar"] = {
239994,
},
["Invocar a Hrafsir que se puede montar"] = {
239996,
},
["Invocar a Erilar que se puede montar"] = {
239997,
},
["Runa mística"] = {
239998,
240000,
},
["Conversación de códice leído"] = {
239999,
},
["Montar en draco de bombardeo de fase 2"] = {
240003,
},
["Miedo de cría de murciélago vil"] = {
240008,
},
["Aullido del más allá"] = {
240009,
},
["Desterrando"] = {
240010,
},
["Broken Shore - Cosmetic - Army of the Dead - 2 - Periodic Effect"] = {
240011,
},
["Escudo de Xeritas"] = {
240016,
},
["7.2 Broken Shore - Buildings - Activation Buff - Manager"] = {
240022,
},
["Invocar a Magatha"] = {
240023,
},
["Magatha está cerca"] = {
240030,
},
["Insignia del Ocaso de la Legión"] = {
240039,
1249740,
},
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (2v2)"] = {
240041,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (2v2)"] = {
240042,
},
["Corriente Ley"] = {
240043,
},
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (3v3)"] = {
240047,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (3v3)"] = {
240048,
},
["Descarga Ley"] = {
240050,
},
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (10v10)"] = {
240051,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (10v10)"] = {
240052,
},
["Azotador fulminante"] = {
240054,
},
["Encender luz dorada"] = {
240055,
},
["Secreción bulbosa"] = {
240061,
240063,
240065,
},
["Bloqueo de Fragor de las Sombras"] = {
240067,
},
["El reputado"] = {
240072,
},
["Disparo cuidadoso"] = {
240075,
},
["Usar el telar de gracia de la reina"] = {
240092,
},
["La Piedra de la Muerte"] = {
240093,
240142,
},
["Crear hilo estelar y paño de las Sombras"] = {
240094,
241430,
},
["Maldición abrasadora"] = {
240100,
},
["Visiones de caos"] = {
240103,
240104,
},
["Salva de peste"] = {
240110,
240115,
369135,
369158,
},
["Lanzar bomba vil"] = {
240119,
},
["Retirar campeón"] = {
240122,
},
["Portal de dominación"] = {
240123,
},
["Reacción de antaen"] = {
240124,
},
["Unir seguidor a grupo"] = {
240128,
},
["Enseña de las Sombras"] = {
240131,
297054,
297146,
297148,
310024,
310025,
319304,
319305,
},
["Polvo"] = {
240139,
240140,
240141,
246032,
249989,
},
["Conversación con Magni"] = {
240143,
240289,
240291,
240292,
240557,
243522,
},
["Pepita"] = {
240144,
},
["Trigger Self and Summons 9"] = {
240145,
},
["Cristal de comunicación de Magni"] = {
240146,
},
["Afinando"] = {
240153,
240178,
240179,
361481,
362281,
362284,
362285,
362289,
448976,
},
["Entrar en la gesta de la Costa Abrupta"] = {
240156,
},
["Seamless Transfer to Broken Shore Scenario"] = {
240161,
240189,
243582,
},
["Warm Up Transfer to Broken Shore Scenario"] = {
240162,
},
["Aliviar heridas"] = {
240165,
325222,
342600,
},
["Trigger Self and Summons 10"] = {
240174,
},
["Inconsciencia"] = {
240183,
},
["Sobrecarga de Piedra de la Muerte"] = {
240185,
},
["Trigger Self and Summons 11"] = {
240187,
},
["La Gracia de Elune"] = {
240192,
241002,
443046,
},
["Invocar a propagador vil"] = {
240194,
240195,
},
["Invocar a espíritu de vínculo vil"] = {
240201,
},
["Salva vil"] = {
240205,
240206,
240208,
251408,
390916,
390922,
390923,
390924,
392135,
395654,
},
["Montar sobre Daumyr"] = {
240211,
},
["Llamas de caos"] = {
240213,
},
["Crear pellejo vetusto de fuego fatuo"] = {
240220,
},
["Usar morada de Hrul"] = {
240234,
},
["Ira cegadora"] = {
240236,
},
["Ira cegadora - Niebla leve"] = {
240241,
},
["Ira cegadora - Niebla media"] = {
240242,
},
["Ira cegadora - Niebla densa"] = {
240243,
},
["Transformación: dragón Rojo"] = {
240244,
},
["Visión de Resguardo de Aegwynn"] = {
240255,
},
["Capturar búho"] = {
240257,
},
["Incinerar heridas"] = {
240259,
},
["Conversación de sagrario infiltrado"] = {
240260,
},
["Invocar a súcubo vil"] = {
240263,
},
["Invocar a súcubo de las Sombras"] = {
240266,
},
["Orbe de tentadora vil"] = {
240268,
},
["Grimorio de súcubo de las Sombras"] = {
240271,
240272,
},
["Impulso apocalíptico"] = {
240277,
244152,
253300,
},
["Espíritu del padre de los búhos capturado"] = {
240284,
},
["Llevar cadáver"] = {
240286,
},
["Respuesta de Capturar búho"] = {
240290,
},
["Stormheim 03 - Update"] = {
240296,
},
["Greater Domination Portal"] = {
240297,
},
["Invocar a Than'otalion"] = {
240298,
},
["Portal a Tormenta de Fuego"] = {
240299,
},
["Portal a Tormenta de Fuego superior"] = {
240300,
},
["Invocar a Skulguloth"] = {
240301,
},
["Portal a la matanza"] = {
240302,
},
["Portal a la matanza superior"] = {
240303,
},
["Invocar al general Xillious"] = {
240304,
},
["Portal de bestia de guerra"] = {
240305,
},
["Portal de bestia de guerra superior"] = {
240306,
},
["Invocar a An'thyna"] = {
240307,
},
["Portal de ingeniería"] = {
240308,
},
["Portal de ingeniería superior"] = {
240309,
},
["Invocar a obliterador vil"] = {
240310,
},
["Portal de Tormento"] = {
240311,
},
["Portal de Tormento superior"] = {
240312,
},
["Invocar a Illisthyndria"] = {
240313,
},
["Alma decreciente"] = {
240317,
240324,
240325,
240326,
240348,
240356,
240358,
240359,
240365,
},
["Masacre de dragón"] = {
240318,
},
["Puñalada vil"] = {
240323,
},
["Indumentaria: placa de batalla de la Mano de Plata"] = {
240328,
},
["Engendrar anomalía titánica"] = {
240330,
240351,
},
["Activador general 4 a sí mismo"] = {
240334,
240338,
},
["Kill all Naga Brute Adds"] = {
240336,
},
["Starter Area Trigger"] = {
240341,
},
["Lower Area Trigger"] = {
240342,
},
["Ping Mythic Eggs Controller"] = {
240343,
},
["Upper Area Trigger"] = {
240344,
},
["Eclosionar huevo mítico rojo"] = {
240345,
},
["Salir volando"] = {
240346,
242654,
347576,
420197,
},
["Warn Players of Hatching Eggs"] = {
240347,
},
["Crear martillo de héroes olvidados"] = {
240353,
},
["Eclosionar renacuajo múrloc rojo mítico"] = {
240360,
},
["Engendrar cangrejo"] = {
240362,
},
["Proteger a las crías"] = {
240369,
240370,
},
["Kill Legionfall Cosmetic"] = {
240371,
240373,
},
["Dar agua bendita"] = {
240372,
},
["Engendrar visión angustiante"] = {
240374,
},
["Pesadillas fusionadas"] = {
240375,
},
["Logro completado"] = {
240382,
355284,
1277752,
},
["Usar aura de la piedra del firmamento"] = {
240383,
},
["Arne's Test Pet Summon"] = {
240385,
},
["Crear escama de vigía suprema"] = {
240386,
},
["Usar aura de Celea"] = {
240387,
},
["Learn Arne's Test Pet"] = {
240388,
},
["Cuerno vrykul"] = {
240391,
},
["Cosmético: estado de orbe de visión"] = {
240392,
},
["Escort Trigger 01"] = {
240399,
},
["Núcleo podrido"] = {
240400,
240401,
240403,
240404,
},
["Brillando"] = {
240402,
},
["Generic Retrigger"] = {
240405,
},
["Escort Trigger 02"] = {
240409,
},
["Impacto de baliza"] = {
240425,
},
["Piedra de alma de Tehd"] = {
240426,
},
["Llegada del Ejército de la Luz"] = {
240434,
},
["Sacudida de marisco"] = {
240435,
},
["Invocar monstruosidad"] = {
240439,
242942,
242944,
243107,
1266486,
},
["Warn Players of Incoming Murloc Adds"] = {
240440,
},
["Cosmético de Magni"] = {
240441,
240442,
},
["Explosivos"] = {
240444,
243110,
243175,
243180,
341671,
},
["Descarga acuática profanada"] = {
240451,
},
["Ya puedes volar a la nave de la Legión"] = {
240452,
240610,
},
["Barril salobre"] = {
240453,
240454,
},
["Lamento inquietante"] = {
240460,
},
["Visión de beneficio de rabia"] = {
240461,
},
["Visión de beneficio de velocidad"] = {
240462,
},
["Visión de beneficio de comida"] = {
240463,
},
["Vómito de diablillo"] = {
240468,
},
["Teach Taxi Node: Vindicaar"] = {
240469,
},
["Ovodetonador"] = {
240472,
240473,
240490,
240519,
243660,
},
["Pelota acuática"] = {
240478,
247041,
257968,
258050,
},
["Subirse a tobogán acuático"] = {
240482,
},
["Identificar legendario"] = {
240485,
240487,
240508,
240509,
240510,
240511,
240512,
240513,
240514,
240515,
240516,
240518,
},
["Tobogán acuático"] = {
240488,
},
["Marcar habitantes transeúntes"] = {
240492,
},
["Consumir energía vil"] = {
240495,
},
["Devolver al remitente"] = {
240496,
240499,
},
["Extraer energía"] = {
240497,
250497,
252042,
261351,
261356,
261357,
261358,
307014,
310016,
371449,
371540,
},
["Babosa de cueva pegajosa"] = {
240498,
},
["Es de cajón"] = {
240507,
240520,
},
["Creciente"] = {
240526,
},
["¡Bingo!"] = {
240527,
240530,
240531,
240535,
240536,
240537,
240538,
},
["Menguante"] = {
240528,
},
["Haz de luz de luna"] = {
240529,
240532,
},
["Megahaz"] = {
240533,
},
["Generic - Spawn Alpha (70%)"] = {
240534,
},
["Mrrgrlrgr agresivo"] = {
240540,
},
["Bombas de maná adquiridas"] = {
240541,
},
["Exterminadores: Marca del cazador"] = {
240542,
},
["Explosión de Megahaz"] = {
240544,
},
["Burbuja de Velen"] = {
240545,
},
["Whispers of a Frightened World Push"] = {
240549,
},
["Conversación con Magni en Sholazar"] = {
240552,
},
["Feet Aura for Ely"] = {
240553,
},
["North Barrens 4.x - DGK - Quest Caravan \"Crossroads Caravan Pickup\" - Hold Rifle (ELM)"] = {
240565,
},
["Ímpetu de serpiente"] = {
240580,
240592,
},
["Entregar fichas"] = {
240590,
240730,
240731,
240732,
240733,
240734,
320244,
},
["Ilyssia de las Aguas"] = {
240593,
},
["Introducción de Ban-Lu"] = {
240596,
},
["Abrazo de las mareas"] = {
240599,
240604,
},
["Unstable Portal State Visual"] = {
240600,
},
["Teletransporte al interior del Monasterio del Shadopan"] = {
240602,
},
["Teletransporte a la nave de mando intermedio"] = {
240603,
},
["Desactivando portal abisal"] = {
240605,
},
["Activar pilones"] = {
240614,
},
["Pies enfadados"] = {
240621,
},
["Matriz contaminada"] = {
240623,
240631,
240675,
240746,
240748,
240758,
240760,
},
["Expulsión de ira"] = {
240624,
},
["Bendición de Rezan"] = {
240625,
271726,
},
["Pegote"] = {
240626,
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
["Pisotón de bruto"] = {
240627,
},
["Grito de bruto"] = {
240632,
},
["Lluvia de energía vil"] = {
240637,
240642,
240652,
248326,
248329,
248332,
250554,
},
["La sombra del Sentinax"] = {
240640,
},
["Marcar (radio de 20 m)"] = {
240649,
},
["Expulsión de ira - Misiles pequeños"] = {
240654,
},
["Cogiendo bombas"] = {
240664,
},
["Expulsión de ira - Misil grande"] = {
240665,
},
["Expulsión de ira - Invocar sha"] = {
240666,
},
["Cancelar acumulaciones de Pies enfadados"] = {
240667,
},
["Invocar combatiente del Ocaso de la Legión"] = {
240668,
},
["Marcar invocador"] = {
240669,
249282,
273033,
316352,
},
["Akule Cuerno de Río"] = {
240677,
},
["Diablillus"] = {
240678,
},
["Guardiana Raynae"] = {
240679,
},
["Sha'leth"] = {
240680,
},
["Corbyn"] = {
240681,
},
["Marcar bruto"] = {
240682,
},
["Detectar aura de corredores de bruto"] = {
240683,
},
["Huella 1"] = {
240684,
},
["Trampa de Aegwynn"] = {
240690,
240700,
240704,
240705,
240822,
240825,
},
["Huella 2"] = {
240691,
},
["Huella 4"] = {
240693,
},
["Huella 3"] = {
240694,
},
["Comunión con el agua"] = {
240695,
},
["Fuegos de fatalidad"] = {
240696,
240702,
240703,
240799,
},
["Conversación de Khadgar sobre pájaro invocado"] = {
240699,
},
["Secuencia de activación de teletransportador"] = {
240708,
},
["El grisgrís de Tufillo"] = {
240713,
},
["Pechera del predestinado"] = {
240716,
},
["Guantes del predestinado"] = {
240717,
},
["Yelmo del predestinado"] = {
240718,
},
["Leotardos del predestinado"] = {
240719,
},
["Sobrehombros del predestinado"] = {
240720,
},
["Capa del predestinado"] = {
240721,
},
["Avisar a los jugadores de la llegada de múrlocs"] = {
240724,
},
["Inmunidad a Ráfaga acuosa"] = {
240726,
},
["Tótem de Norgabbon de Furia tectónica"] = {
240729,
},
["Bomba de Polimorfia"] = {
240735,
240737,
418585,
418589,
418591,
418614,
418717,
418720,
418740,
418757,
421541,
425410,
427258,
427259,
427262,
429121,
429123,
},
["Mano de Arax'ath"] = {
240736,
240750,
240751,
240752,
240753,
},
["Fin de disolver Mephistroth"] = {
240738,
241909,
243384,
},
["Furia tectónica"] = {
240739,
240740,
240755,
},
["Deflagración de la Máquina de Almas"] = {
240741,
},
["Electrocución vil"] = {
240742,
240744,
},
["Bestia de carga"] = {
240743,
297181,
},
["Conversación de introducción de escalones de mazmorra 3"] = {
240747,
},
["Conversación de escena final de escalones de Maiev en mazmorra"] = {
240749,
},
["Matar eredar"] = {
240762,
},
["Semilla de Xoroth"] = {
240764,
240767,
240769,
240829,
240830,
240831,
},
["Magia disonante"] = {
240766,
},
["Paliza sagrada"] = {
240768,
},
["Exterminadores: Energizar"] = {
240772,
},
["Botánico alimentador de plantas JR"] = {
240773,
240779,
240787,
},
["Exterminadores: Desenergizar"] = {
240775,
241791,
},
["Final del maestro Bu"] = {
240783,
240785,
},
["Inmunidad a Ataque dirigido"] = {
240792,
255483,
},
["Ban-Fu, cachorro de Ban-Lu"] = {
240794,
},
["Misión de asalto iniciada"] = {
240795,
},
["Corcho encantado"] = {
240800,
},
["Cabeza demoníaca"] = {
240801,
},
["Tótem flotante"] = {
240802,
},
["Yelmo de madera tallado"] = {
240803,
},
["Réplica de góndola"] = {
240804,
},
["Fase 5 - Llegada de Illidan"] = {
240805,
},
["Rostro del bosque"] = {
240806,
},
["Fase 2 - Asegurar la playa"] = {
240807,
},
["Fase 3 - Tomar el Puesto de Liberación"] = {
240808,
},
["Fase 3 - Inicio de jefe"] = {
240809,
},
["Fase 4 - Inicio"] = {
240810,
},
["Fase 4 - Llegada de Maiev/Velen"] = {
240811,
},
["Fase 4 - Arganoth 1"] = {
240812,
},
["Fase 4 - Arganoth 2"] = {
240813,
},
["Fase 4 - Arganoth 50%"] = {
240814,
},
["Fase 4 - Muerte de Arganoth"] = {
240815,
},
["Fase 4 - Inicio de combate con Arganoth"] = {
240816,
},
["Fase 6 - Puerta"] = {
240817,
},
["Exterminadores: Invocar"] = {
240818,
241820,
241825,
249047,
},
["Fase 7 - Introducción de bomba Arcana"] = {
240820,
},
["Prevención"] = {
240821,
432804,
},
["Fase 7 - Llegada del cuervo"] = {
240826,
},
["Martillo de Odyn"] = {
240828,
240861,
},
["Fase 8 - Inicio de Mephistroth"] = {
240833,
},
["Fase 8 - Prepárate"] = {
240835,
},
["Fase 3 - Jefe muerto"] = {
240838,
},
["Fase 3 - Fin"] = {
240841,
},
["Marca de comerciante trol"] = {
240844,
},
["Ver comerciante trol"] = {
240845,
},
["Muro de fatalidad"] = {
240846,
240847,
240848,
240849,
241298,
241299,
241300,
241301,
},
["Salpicaduras"] = {
240850,
},
["Zona de destrucción del Sentinax"] = {
240852,
240865,
},
["Maestro Bu"] = {
240853,
},
["Aplicador de Agitación"] = {
240856,
240863,
},
["Lenguavermis JR"] = {
240859,
},
["Libro de diablillos JR"] = {
240864,
240892,
240905,
},
["Brebaje hediondo"] = {
240868,
240869,
252925,
},
["Transición de Puerto de Ventormenta a Boralus"] = {
240872,
240873,
240876,
240881,
269767,
293939,
293941,
},
["Catalizador volátil"] = {
240880,
240883,
},
["Colisión de Luz"] = {
240890,
240893,
240925,
241000,
},
["Nieve del maestro Bu"] = {
240896,
},
["¡Despierta!"] = {
240897,
259594,
415174,
415177,
},
["Exterminadores: Acumulaciones"] = {
240898,
},
["Conversación de Velen 01"] = {
240899,
},
["Conversación de Velen 02"] = {
240900,
},
["Conversación de Velen 03"] = {
240901,
},
["Conversación de Jakra'zet"] = {
240902,
},
["Exterminadores: Aumentar acumulaciones"] = {
240904,
},
["Falla abierta"] = {
240906,
333020,
416882,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
