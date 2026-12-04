local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esES" then return end

local spells = {
["Llamada de Zujothgul"] = {
275158,
275161,
275163,
275218,
275348,
275349,
},
["Arterias endurecidas"] = {
275165,
275182,
275189,
275191,
275193,
},
["Perfora que perfora (arriba)"] = {
275169,
},
["Corrupción imparable"] = {
275173,
275204,
},
["Bramido sónico"] = {
275175,
275177,
},
["Perfora que perfora (abajo)"] = {
275176,
},
["Flema rocosa"] = {
275178,
},
["Flema enjoyada"] = {
275179,
275181,
},
["Flema arenosa"] = {
275183,
},
["El retorno de Malfurion"] = {
275185,
},
["Corazón hinchado"] = {
275203,
275205,
275209,
},
["Golpe de bisección"] = {
275212,
},
["Ofrenda del Vacío"] = {
275213,
1242042,
},
["Barrera vampírica"] = {
275214,
},
["Explosión vampírica"] = {
275221,
275674,
280340,
},
["Aliento de ondina"] = {
275222,
280620,
280621,
280622,
},
["Volver"] = {
275231,
443183,
461526,
471435,
1225694,
1262674,
1268892,
1268907,
1268908,
1268913,
},
["Liberar a aldeano"] = {
275237,
},
["Desenredando"] = {
275240,
303515,
428913,
428974,
428977,
428979,
1248123,
1266024,
},
["Jaula de zarzas"] = {
275241,
},
["Soltar azerita"] = {
275257,
},
["Propelente"] = {
275264,
},
["Lanzar al Vacío"] = {
275265,
},
["Pesca con mosca"] = {
275266,
},
["Disolviendo"] = {
275271,
279492,
312518,
312520,
1266147,
},
["Recogiendo azerita"] = {
275278,
},
["Portal del Vacío abierto"] = {
275282,
},
["Llegada de Atal'Dazar"] = {
275288,
},
["Invocar a Delaryn"] = {
275294,
},
["Polvos somníferos"] = {
275296,
275301,
},
["Teletransporte al Palacete"] = {
275299,
},
["Gallywix encontrado"] = {
275303,
},
["Desatando..."] = {
275306,
281256,
281257,
},
["Intenta abrir el arcón de Sweete"] = {
275309,
},
["Invocar a magister Umbric"] = {
275312,
},
["Vientos de la Naturaleza"] = {
275322,
275323,
},
["Quitar conchas"] = {
275331,
},
["Empujar conchas marinas"] = {
275332,
},
["Amenazante"] = {
275338,
},
["Rocío brillante"] = {
275342,
},
["Rocío nocturno"] = {
275343,
},
["Explosión oscurecida"] = {
275345,
},
["Caparazón rígido"] = {
275350,
275351,
275352,
275354,
},
["Solicitar ataque aéreo"] = {
275356,
275357,
275387,
275426,
275427,
275438,
275449,
},
["Pilar resonante"] = {
275360,
275362,
},
["Rabieta atronadora"] = {
275363,
275365,
},
["Una máscara vudú diminuta"] = {
275369,
},
["Calamidad torrencial"] = {
275372,
275376,
275378,
1261124,
1261125,
},
["Eco de los elementales"] = {
275381,
462864,
},
["Elemental de ascuas"] = {
275385,
},
["Elemental de chispas"] = {
275386,
},
["Potencial explosivo"] = {
275395,
275398,
388827,
1246030,
1246032,
},
["Aura del abismo"] = {
275397,
},
["Punto crítico"] = {
275425,
275429,
387259,
387263,
428019,
431708,
},
["Necrófago inferior"] = {
275430,
1242998,
1254252,
1255830,
1277098,
1282535,
1294026,
1294029,
1294180,
},
["Probabilidad de bloqueo aumentada"] = {
275434,
},
["Lanza de azerita"] = {
275435,
275447,
},
["Fauces de magma"] = {
275442,
419374,
},
["Una escafandra diminuta"] = {
275446,
},
["Aullido volcánico"] = {
275453,
275455,
275457,
},
["Invocar elemental de azerita"] = {
275454,
},
["Muerto voraz"] = {
275460,
275461,
},
["Bomba profana"] = {
275462,
},
["Revelaciones divinas"] = {
275463,
275466,
275468,
275469,
387808,
387810,
387812,
},
["Trampa de bestia de carne"] = {
275464,
275465,
},
["Invocar bestia de carne"] = {
275467,
308209,
327207,
},
["Tormento eterno"] = {
275476,
275485,
292926,
295777,
318449,
318450,
318451,
318464,
326039,
328673,
350075,
355790,
358962,
},
["Luz interior"] = {
275477,
275481,
275483,
342809,
342813,
344009,
355897,
386553,
386556,
386568,
451894,
1261111,
1261113,
1261159,
1261160,
},
["Lanzándose"] = {
275479,
},
["Café del Bosque Trol: máscara de ojos Zandalari"] = {
275482,
},
["¡Sorpresa!"] = {
275486,
318791,
318859,
318873,
320566,
},
["Putrefacción de G'huun"] = {
275487,
},
["Corriente creciente"] = {
275488,
275495,
275499,
275502,
},
["Golpetazo"] = {
275489,
275490,
288312,
288313,
297543,
297551,
299131,
470700,
1218322,
1220419,
},
["Agitación de azerita"] = {
275491,
275493,
275494,
},
["Restablecer matriz energética"] = {
275492,
},
["Justicia indómita"] = {
275496,
},
["Precisión orbital"] = {
275509,
275514,
275517,
},
["Asignar elemental de sangre"] = {
275515,
275516,
},
["Descarga de azerita"] = {
275523,
},
["Fallo de armario"] = {
275524,
275565,
},
["Trípode"] = {
275526,
},
["Prueba de poderío"] = {
275529,
275531,
275532,
275540,
385008,
385009,
385012,
385013,
},
["Restos de disfraz"] = {
275530,
},
["Ping Night Elf Refugee RP (Auction House)"] = {
275535,
},
["Profundidad de las Sombras"] = {
275541,
275542,
275544,
451308,
},
["Calibrar canal de comunicaciones"] = {
275547,
},
["Confirmar orientación del instrumento"] = {
275548,
},
["Nado de marsopa"] = {
275550,
},
["Llamada del espíritu"] = {
275555,
},
["Susurros de G'huun"] = {
275556,
},
["Escena de explosión de Vol'dun"] = {
275559,
},
["Adrenalina abrasadora"] = {
275560,
},
["Pelaje ardiente"] = {
275561,
275562,
},
["Brinco"] = {
275564,
287804,
355450,
415845,
415846,
437116,
438678,
438680,
},
["Manos entumecidas"] = {
275566,
},
["Descarga de cristal vinculante"] = {
275567,
},
["Armado hasta los dientes"] = {
275576,
},
["Misil de sapo"] = {
275585,
},
["Teletransporte al Redención del Viento"] = {
275590,
},
["\"Ascendido\""] = {
275598,
},
["Invocar a Gebish Robollave"] = {
275599,
},
["Letanía piadosa"] = {
275602,
391209,
},
["Terror puro"] = {
275607,
390919,
},
["Pastar"] = {
275610,
},
["Humo de azerita"] = {
275613,
275614,
275616,
},
["Lanzar burbuja"] = {
275615,
},
["Serpiente sangrienta de Nazjatar"] = {
275623,
},
["Escena del regreso de Guzbert"] = {
275625,
},
["Aliento del santuario"] = {
275630,
275633,
275640,
275646,
275660,
275661,
275662,
275666,
},
["Golpes pulverizadores"] = {
275632,
275670,
275672,
275689,
387951,
387952,
387953,
387954,
387996,
1240210,
1240222,
1240257,
},
["Abrasapiés"] = {
275636,
275638,
275639,
275644,
275650,
275653,
},
["Lanzar hojas"] = {
275641,
},
["Lanzar bola de fuego"] = {
275649,
},
["Lanzamiento helado"] = {
275659,
},
["Lanzamiento rocoso"] = {
275665,
},
["Rugido sobrecogedor"] = {
275671,
},
["Expulsión helada"] = {
275675,
304213,
},
["Azerita infernal"] = {
275678,
},
["Cofre robado"] = {
275679,
},
["Machaque rocoso"] = {
275680,
},
["Furia desbocada"] = {
275681,
},
["Otorgar conquista"] = {
275682,
},
["Coz de cabra"] = {
275688,
},
["Sueños enloquecedores"] = {
275690,
275717,
275718,
},
["Invocar a Alatifón"] = {
275691,
275741,
278168,
},
["Invocar a Flynn Vientopropicio"] = {
275695,
283812,
283813,
430243,
430244,
},
["Pensamientos trastocados"] = {
275700,
},
["Cultivar calabaza"] = {
275711,
275714,
275715,
},
["Arco de fuego"] = {
275719,
},
["Activar teletransportador"] = {
275721,
310196,
},
["Susurros de los condenados"] = {
275722,
275725,
275726,
},
["Saltadores de altura a propulsión NX-01"] = {
275731,
},
["Sostener calabaza"] = {
275732,
},
["Mirando hacia el canal"] = {
275736,
},
["Pulverizador venenoso"] = {
275743,
276219,
434133,
434135,
434137,
461630,
1288228,
1288231,
1288236,
},
["Hoz"] = {
275746,
},
["Colmillo paralizante"] = {
275748,
},
["Comprobar si se ha completado la misión de Ingrid"] = {
275751,
},
["Ojo revelador portátil"] = {
275755,
},
["Distracción alborotada"] = {
275769,
340674,
},
["Enjambre escurridizo"] = {
275772,
},
["Zarzas espinosas"] = {
275776,
337098,
},
["Laúd en la espalda"] = {
275785,
},
["Bombas enormes"] = {
275786,
275799,
275800,
275803,
},
["Mojo de Krag'wa"] = {
275790,
},
["Cancelar Mojo de Krag'wa"] = {
275791,
},
["Golpe inmolador"] = {
275793,
},
["Aura de magma"] = {
275797,
275798,
345521,
345522,
},
["Teletransporte: Fuerte Valiente"] = {
275801,
},
["Bomba enorme"] = {
275805,
},
["Grito reforzador"] = {
275826,
},
["Saltadores de altura a propulsión NX-02"] = {
275827,
},
["Revestimiento de veneno punzante"] = {
275835,
},
["Pterrordáctilo de cobalto"] = {
275837,
},
["Acechapantanos capturado"] = {
275838,
},
["Medidor de corrupción"] = {
275839,
},
["Rascadunas Voldunai"] = {
275840,
},
["Enjambrista de expedición"] = {
275841,
},
["Agresión de Furiamarea"] = {
275843,
},
["Mortero de Ar'gorok"] = {
275852,
275870,
},
["Vientos de Pa'ku"] = {
275857,
286408,
},
["Grifo oscuro de los Crestavía"] = {
275859,
},
["Blindaje reforzado"] = {
275860,
275864,
275867,
1220894,
},
["Vigía de las costas de los Canto Tormenta"] = {
275866,
},
["Explorador marino de los Valiente"] = {
275868,
},
["Piel de relámpago"] = {
275874,
},
["Botas cohete: cohetes de Coda"] = {
275875,
},
["Dispositivo desconocido"] = {
275876,
},
["Escopeta revólver enorme"] = {
275884,
275885,
},
["Rendición de duelo"] = {
275891,
},
["Listo para estallar"] = {
275892,
275893,
275894,
},
["Desgarro de Kimbul"] = {
275895,
},
["Hoja en la oscuridad"] = {
275896,
279752,
279754,
},
["Piel brillante"] = {
275900,
},
["Aguante del Enorme"] = {
275901,
},
["Simon confrontado"] = {
275902,
},
["Hocico de cerdo"] = {
275903,
},
["Cadáver encontrado"] = {
275904,
},
["Zarpas retorcidas"] = {
275906,
275908,
275909,
},
["A toda pastilla"] = {
275911,
},
["Reiniciar salvaguardas"] = {
275913,
},
["Restaurar impulso de recreación"] = {
275914,
},
["Trato con Bwonsamdi"] = {
275915,
275916,
},
["Aullido resonante"] = {
275917,
275918,
403319,
410247,
},
["Agua asfixiante"] = {
275922,
},
["Rocío helado"] = {
275923,
},
["Abrazo de los Caído Oscuro"] = {
275924,
275926,
},
["Torbellino dentado"] = {
275927,
275993,
},
["Descomposición angustiosa"] = {
275929,
275930,
275931,
},
["Poder iracundo"] = {
275934,
275935,
275936,
},
["Bilis de magma"] = {
275940,
},
["Puerto Saqueo a buque insignia"] = {
275954,
},
["Puerto Saqueo a nave"] = {
275955,
},
["Buque insignia a Puerto Saqueo"] = {
275956,
},
["Nave a Puerto Saqueo"] = {
275957,
},
["Nave a buque insignia"] = {
275958,
},
["Buque insignia a nave"] = {
275959,
},
["Vómito de huesos"] = {
275960,
},
["Flema terránea"] = {
275962,
},
["Regüeldo humeante"] = {
275967,
},
["Rastro de vapor"] = {
275971,
},
["Picos brumosos"] = {
275975,
276025,
280386,
388682,
},
["Invocar a múrloc muerto"] = {
275977,
},
["Humo nocivo"] = {
275982,
275985,
},
["Gases abrasadores"] = {
275990,
},
["Catalizador chorreante"] = {
275992,
275994,
275999,
},
["Nova Crepuscular"] = {
275997,
},
["Relámpago abisal"] = {
276003,
},
["Excoriar"] = {
276007,
276027,
},
["Géiser de vapor"] = {
276008,
276011,
276015,
276019,
},
["Salva devastadora"] = {
276010,
276016,
276017,
276035,
},
["Misil de calamar"] = {
276018,
},
["Fauces de hierro"] = {
276021,
276026,
410973,
410978,
410980,
410981,
},
["Presagista de la Fatalidad"] = {
276023,
},
["Trufa violeta"] = {
276024,
},
["Ignorar ataque automático de esbirro de Zul"] = {
276032,
},
["Golpes feroces"] = {
276036,
283900,
283901,
395841,
395842,
1315567,
1315568,
},
["Restos esqueléticos"] = {
276037,
276038,
},
["Decadencia"] = {
276040,
296840,
},
["Trufa deliciosa"] = {
276041,
},
["Invocar a rompemareas"] = {
276045,
},
["Arrebato venenoso"] = {
276048,
276054,
276159,
},
["Geosacro"] = {
276050,
276060,
},
["Marca del delfín"] = {
276058,
},
["Glifo del delfín"] = {
276059,
},
["Crear cráneo"] = {
276065,
334787,
},
["Cráneo trol"] = {
276066,
276089,
},
["Cráneo en boca"] = {
276071,
334812,
344717,
},
["Alambre envenenado"] = {
276072,
276076,
276083,
},
["Invocar cráneo trol"] = {
276074,
},
["Alcance mortífero"] = {
276079,
},
["Taladrando"] = {
276081,
276082,
},
["Marca del saltamareas"] = {
276087,
},
["Glifo del saltamareas"] = {
276088,
},
["Piedra buscadora"] = {
276090,
276168,
276169,
276170,
281396,
281398,
},
["Montículo de nieve"] = {
276092,
1237804,
},
["Presencia sanguina"] = {
276093,
276094,
},
["Trampa entrópica"] = {
276095,
276097,
},
["Dagas afiladas"] = {
276099,
},
["La verdadera líder de Zandalar"] = {
276119,
},
["Marca del volador humilde"] = {
276120,
},
["Glifo del volador humilde"] = {
276121,
281323,
},
["Baraja de Borrascas"] = {
276123,
},
["As de Borrascas"] = {
276124,
},
["Dos de Borrascas"] = {
276125,
},
["Tres de Borrascas"] = {
276126,
},
["Cuatro de Borrascas"] = {
276127,
},
["Cinco de Borrascas"] = {
276128,
},
["Seis de Borrascas"] = {
276129,
},
["Siete de Borrascas"] = {
276130,
},
["Ocho de Borrascas"] = {
276131,
},
["Borrasca asfixiante"] = {
276132,
},
["Baraja de Mareas"] = {
276135,
},
["As de Mareas"] = {
276136,
},
["Dos de Mareas"] = {
276137,
},
["Tres de Mareas"] = {
276138,
},
["Cuatro de Mareas"] = {
276139,
},
["Cinco de Mareas"] = {
276140,
},
["Seis de Mareas"] = {
276141,
},
["Siete de Mareas"] = {
276142,
},
["Ocho de Mareas"] = {
276143,
},
["Rejuvenating Tides (KILL THIS DNT)"] = {
276145,
},
["Mareas rejuvenecedoras"] = {
276146,
},
["Sol del atardecer"] = {
276152,
276153,
276154,
},
["Corteza pétrea"] = {
276155,
276156,
276157,
},
["No acercarse"] = {
276173,
276174,
296988,
296992,
334819,
334820,
},
["Coger cráneo"] = {
276175,
334821,
},
["Poner equipo"] = {
276177,
276178,
276179,
276180,
276181,
276182,
276183,
276184,
276185,
276186,
276228,
276230,
285840,
285842,
},
["As de Profundidades"] = {
276187,
},
["Dos de Profundidades"] = {
276188,
},
["Tres de Profundidades"] = {
276189,
},
["Cuatro de Profundidades"] = {
276190,
},
["Cinco de Profundidades"] = {
276191,
},
["Seis de Profundidades"] = {
276192,
},
["Siete de Profundidades"] = {
276193,
},
["Ocho de Profundidades"] = {
276194,
},
["Caída profunda"] = {
276196,
276199,
},
["Poder sagrado"] = {
276197,
},
["Ofrecer helado"] = {
276201,
},
["Lanzar repollo"] = {
276203,
277335,
331465,
331472,
429919,
},
["As de Bloqueos"] = {
276204,
},
["Dos de Bloqueos"] = {
276205,
},
["Tres de Bloqueos"] = {
276206,
},
["Cuatro de Bloqueos"] = {
276207,
},
["Cinco de Bloqueos"] = {
276208,
},
["Seis de Bloqueos"] = {
276209,
},
["Siete de Bloqueos"] = {
276210,
},
["Ocho de Bloqueos"] = {
276211,
},
["Invocar BUMBA"] = {
276212,
},
["Montar en Alapresta"] = {
276220,
276221,
276700,
276761,
276906,
276909,
277173,
277175,
278321,
280789,
280790,
280791,
280792,
},
["Bendición de las aguas"] = {
276226,
},
["Micromisiles"] = {
276229,
276231,
276234,
1214800,
},
["Barco de la Horda"] = {
276232,
},
["No puedo ver a Kelsey"] = {
276235,
},
["No puedo ver a Keeshan"] = {
276236,
},
["Carne de almeja de río"] = {
276237,
},
["Cancelar No puedo ver a Kelsey"] = {
276238,
},
["Cancelar No puedo ver a Keeshan"] = {
276239,
},
["Remando (Derecha, no-muerto)"] = {
276241,
},
["Remando (Izquierda, no-muerto)"] = {
276242,
},
["Evento"] = {
276251,
281395,
298250,
308214,
442739,
1230108,
},
["TESTING"] = {
276253,
},
["Faltriquera de pellejo de tempestad"] = {
276256,
},
["Estirar enredadera"] = {
276257,
},
["Haz de tentáculo de calamar"] = {
276261,
},
["Poción de restauración"] = {
276263,
},
["Salpicaduras de calamar"] = {
276264,
},
["Tirar calamar completado"] = {
276267,
430022,
},
["Golpe tumultuoso"] = {
276268,
312884,
},
["Descarga parasitaria"] = {
276276,
},
["Huracán cortante"] = {
276282,
276286,
},
["Embate giratorio"] = {
276292,
},
["Leer contrato."] = {
276293,
},
["Leer contrato"] = {
276298,
},
["Fractura fulminante"] = {
276299,
},
["Rescate de calamar"] = {
276300,
},
["¿En qué piensas?"] = {
276303,
276304,
},
["Leyendo la letra pequeña"] = {
276305,
},
["Ojeando contrato"] = {
276306,
},
["Leyendo por encima"] = {
276307,
},
["Teletransporte a: Jaina (Personal)"] = {
276311,
},
["Botas de salto de Kelsey"] = {
276421,
},
["Colocar documentos falsos"] = {
276423,
},
["Sed devoradora"] = {
276424,
401443,
},
["Carne putrefacta"] = {
276432,
276434,
319831,
319998,
1261396,
},
["Residuo abisal"] = {
276440,
},
["Botas de caminar sobre el agua de Kelsey"] = {
276442,
},
["Eliminar residuo abisal"] = {
276654,
},
["Ligaduras de sangre"] = {
276655,
276667,
277162,
},
["Regreso sangriento"] = {
276659,
},
["Sombra desatada"] = {
276672,
332668,
332936,
341590,
},
["Tiene Oleada tormentosa"] = {
276673,
281450,
281454,
},
["Reuniendo tormenta"] = {
276674,
},
["Calamar me explota"] = {
276678,
},
["Disipar sigilo"] = {
276679,
},
["Explosión de mugre"] = {
276683,
436179,
1215693,
},
["Guja ensangrentada de Vol'jin"] = {
276686,
},
["Purificar a ciudadanos de Albergue del Ocaso"] = {
276687,
},
["Creando falla de Vacío"] = {
276689,
},
["Arrodillarse y sanar en el agua"] = {
276690,
},
["Despejar la niebla"] = {
276693,
},
["Límites"] = {
276697,
281859,
},
["Risa de Pa'ku"] = {
276703,
},
["Puntos de control"] = {
276705,
},
["Celebrar"] = {
276711,
423788,
423790,
},
["Inerte"] = {
276725,
314838,
319522,
398267,
401329,
404657,
},
["Teletransporte al Mare Magnum"] = {
276740,
277510,
},
["Ira titánica"] = {
276749,
394329,
},
["Invocar a Alapresta"] = {
276752,
277452,
278338,
279726,
},
["Golpe a mono"] = {
276757,
},
["Golpe a monos"] = {
276758,
},
["Tormenta de lava"] = {
276762,
276763,
276765,
408492,
408493,
408494,
408495,
408562,
408581,
408583,
408585,
},
["Vacío consumido"] = {
276768,
472765,
1228003,
1236610,
1322634,
1322635,
},
["Demoliendo barrera"] = {
276769,
},
["Charlemos"] = {
276770,
},
["Lanzamiento despiadado contra el jugador"] = {
276778,
},
["Invocar a Falstad"] = {
276782,
},
["Invocar a combatiente pirata"] = {
276786,
},
["Descarga arqueada"] = {
276791,
276794,
276795,
276825,
276829,
276833,
276834,
276836,
},
["Arrancarlo"] = {
276797,
},
["Bumerán rudimentario"] = {
276804,
276810,
},
["Champiñón Tristespora"] = {
276805,
276814,
},
["Robuscardo"] = {
276806,
276813,
},
["Red rudimentaria"] = {
276807,
276811,
},
["Roca pesada"] = {
276808,
276812,
},
["Lanza rudimentaria"] = {
276809,
276815,
},
["Agua profunda"] = {
276816,
313173,
313186,
313187,
313190,
},
["Linterna apagada"] = {
276819,
287239,
},
["Facultades de Alapresta - Vacío"] = {
276820,
},
["Ir hacia el objetivo"] = {
276822,
},
["Regresar a Boralus"] = {
276830,
278273,
},
["Águila de montar"] = {
276831,
276910,
},
["Paracaídas sigiloso gnómico"] = {
276835,
},
["Ejército de los malditos"] = {
276837,
317776,
1242294,
},
["Armas plateadas"] = {
276840,
276846,
276852,
},
["Facultades de Alapresta - Ir a la Borrasca Carmesí"] = {
276841,
},
["Defensa de robogoblin"] = {
276851,
},
["Trillador de cosecha"] = {
276858,
281384,
},
["Tomo de Plata y Ceniza"] = {
276859,
276891,
},
["Megabomba"] = {
276860,
},
["Olvido aplastante"] = {
276863,
},
["Vigor de inquisidor"] = {
276880,
277080,
},
["Descarga de ámbar"] = {
276892,
304376,
313630,
313680,
},
["Invocar a Zelling"] = {
276895,
284460,
},
["Zelling está cerca"] = {
276897,
},
["Arma viviente"] = {
276905,
276912,
276922,
},
["Está bajo el agua"] = {
276916,
},
["En tensión"] = {
276919,
},
["Barrera velada"] = {
276924,
},
["Supermisiles"] = {
276928,
},
["Alertar a Falstad"] = {
276935,
},
["Ráfaga sanguina"] = {
276936,
276938,
276958,
},
["Causa perdida"] = {
276943,
},
["Devorar existencia"] = {
276944,
},
["Crear cantimplora"] = {
276947,
},
["Cancelar No puedo ver a Halford"] = {
276949,
276951,
},
["Crear cantimplora vacía"] = {
276952,
},
["Terror congelante"] = {
276953,
},
["Eliminar cantimplora"] = {
276956,
},
["Cortina de sangre"] = {
276962,
362016,
362018,
362021,
362115,
},
["Planeador de emergencia"] = {
276964,
276967,
},
["Confianza rampante"] = {
276969,
},
["Frasco místico"] = {
276970,
},
["Caldera mística"] = {
276971,
276972,
276975,
276976,
276977,
},
["Ritual de apertura"] = {
276980,
},
["Claridad"] = {
276989,
349029,
1216178,
},
["Hervor rebosante"] = {
276994,
277005,
277007,
277092,
277094,
},
["Escenario listo"] = {
277013,
},
["Llanto del Alma en Pena"] = {
277018,
},
["Swiftwing Abilities - Go To Banshee's Wail"] = {
277019,
},
["Tensión"] = {
277034,
},
["Salva salobre"] = {
277042,
},
["Mirada corruptora"] = {
277047,
454006,
},
["Ver entrar a los enanos Hierro Negro"] = {
277051,
},
["Invocar a Halford Aterravermis"] = {
277053,
277054,
},
["Invocar hervor rebosante"] = {
277057,
277071,
},
["No puedo ver a Halford en las cubiertas inferiores"] = {
277068,
},
["Siega"] = {
277079,
377514,
1235261,
1242654,
1244519,
},
["Pisotón pegajoso"] = {
277109,
387481,
},
["Validar agua de carpa"] = {
277110,
},
["Golpe espinal"] = {
277114,
},
["Infección viva"] = {
277120,
277121,
277128,
277130,
277131,
277132,
277133,
277140,
},
["Ofrecer esencia aborrecible"] = {
277122,
},
["Portal: Vega de Tuercespina"] = {
277125,
},
["Portal: Fiordo Aquilonal"] = {
277126,
},
["Bucear en las profundidades"] = {
277129,
279891,
},
["Reemplazo de animación de descenso"] = {
277136,
},
["Putrefacción envolvente"] = {
277147,
277148,
},
["Informe de exploración"] = {
277149,
277151,
277152,
277153,
277154,
277157,
277158,
278587,
278589,
278591,
278607,
278610,
278612,
},
["Oscuridad susurrante"] = {
277150,
277165,
436257,
436985,
441345,
443971,
464995,
},
["Cosmetic - Corrupting the Waters"] = {
277156,
},
["Cancelar invocación de Halford"] = {
277159,
},
["Marcar a leal de Zul"] = {
277160,
284337,
},
["Neblina fétida"] = {
277167,
},
["Desmontar y teletransportarse"] = {
277168,
277172,
277174,
277184,
},
["Corrompiendo"] = {
277169,
277170,
294262,
294263,
294273,
299674,
},
["Ride Old K'zlotech (Force Cast 05)"] = {
277178,
},
["Ping Flynn and Taelia, RP"] = {
277180,
},
["Insignia de Gladiador"] = {
277181,
277182,
345229,
345230,
},
["Distintivo de Gladiador"] = {
277185,
345228,
},
["Emblema de Gladiador"] = {
277187,
345231,
357596,
},
["Martillo salvaje"] = {
277188,
},
["Nova radiante"] = {
277195,
430218,
430224,
430226,
},
["Marcar huérfano"] = {
277200,
},
["Cancelar frasco de invisibilidad"] = {
277205,
279053,
},
["Río Culebra"] = {
277212,
},
["Abandono de Don Amable"] = {
277213,
},
["Set Vignette Icon"] = {
277217,
277222,
},
["Descarga fríoarcana"] = {
277218,
},
["Living Infection Death Cosmetic"] = {
277219,
},
["Daño propio de Infección viva"] = {
277220,
},
["Arcanofísico"] = {
277221,
},
["Molestia biolumínica"] = {
277227,
},
["Reclamado por la corrupción"] = {
277232,
},
["Carga de salto de orbe de sangre"] = {
277240,
},
["Escafandra robusta"] = {
277241,
279190,
},
["Simbionte de G'huun"] = {
277242,
277261,
277264,
277566,
},
["Invocar persecución 2"] = {
277243,
},
["Tell Player to Summon Pursuit"] = {
277244,
},
["Salpicadura corruptora"] = {
277245,
},
["Nazmir Raid Blood Orb Cosmetic Visual"] = {
277246,
},
["Descarga corruptora"] = {
277250,
364649,
404904,
404905,
},
["Balas de azerita"] = {
277251,
277252,
280610,
280611,
288142,
288143,
},
["Invocar a Pike y a Taelia"] = {
277256,
277257,
277263,
},
["Explosión 1"] = {
277258,
},
["Explosión 2"] = {
277262,
},
["Explosión 3"] = {
277265,
},
["Explosión 4"] = {
277267,
},
["Eliminar tensión"] = {
277268,
},
["Destrucción natural"] = {
277276,
277277,
},
["Destrucción solar"] = {
277278,
277279,
},
["Destrucción arcanética"] = {
277280,
277281,
},
["Inclinarse sobre la guadaña de jardín"] = {
277283,
},
["Explosivo improvisado"] = {
277289,
},
["Chafarote oxidado"] = {
277301,
},
["Martillo rebotador"] = {
277305,
},
["Descarga sangrearcana"] = {
277308,
},
["Ping Undead Refugee RP (Bank)"] = {
277313,
},
["Blocker: Do Not Spawn Additional Deckhands For Me Yet"] = {
277314,
},
["Spawn Deckhand For Me"] = {
277316,
},
["Give Blocker Aura to Tap List"] = {
277330,
277928,
},
["Brillo amarillo"] = {
277331,
},
["Ping Undead Refugee RP (Auction House)"] = {
277333,
},
["Muerto cosmético"] = {
277337,
},
["Buscado por la tripulación"] = {
277341,
},
["Ráfaga de azerita menor"] = {
277344,
},
["Ping Undead Refugee RP (Cleft of Shadows)"] = {
277346,
},
["Veneno giratorio"] = {
277347,
1306293,
1306295,
1306298,
1306306,
1306310,
},
["Examinar los libros"] = {
277348,
},
["Ping Undead Refugee RP (Valley of Spirits)"] = {
277349,
},
["Troleo"] = {
277350,
277351,
277354,
277355,
},
["Invocar poodad"] = {
277360,
},
["Aliento geoarcano "] = {
277361,
},
["Ancla personal"] = {
277362,
277406,
277425,
},
["Subyugación potenciada"] = {
277365,
},
["Trampa activada"] = {
277367,
317716,
317718,
317721,
317724,
317726,
317728,
354273,
},
["Arrastrar polvo"] = {
277372,
},
["Ride Trap - Demon Creator (Reverse Cast)"] = {
277374,
},
["Trampa - Montar"] = {
277377,
},
["Misión despejada"] = {
277378,
277379,
277381,
277382,
},
["Bomba de azerita"] = {
277387,
277390,
277686,
277946,
281161,
},
["Invocar a Geya'rah"] = {
277388,
277389,
},
["Choque de hechizo"] = {
277391,
},
["Flechas vinculasombras"] = {
277392,
},
["Carga rastreadora"] = {
277397,
277403,
277404,
277405,
},
["Invocar persecución 1"] = {
277398,
},
["Absorber misil de azerita"] = {
277401,
278690,
278701,
287807,
},
["Absorción de misil de azerita"] = {
277408,
277410,
277411,
278740,
278741,
278745,
278749,
278750,
278762,
278763,
280430,
280451,
},
["Púas de azerita empaladoras"] = {
277414,
277417,
},
["Nota de Zenbaro"] = {
277416,
},
["¡Atrapado! (Cancelar)"] = {
277421,
},
["Salva de ron volátil"] = {
277422,
277423,
277426,
},
["Toxina de cazador"] = {
277424,
277431,
},
["Anulación de seguridad"] = {
277439,
367984,
},
["Disparo de azerita"] = {
277441,
299723,
},
["Sombra de Gorak Tul"] = {
277443,
},
["Invocar trampa de conejo"] = {
277444,
},
["Rebelión"] = {
277447,
},
["Artillería de azerita"] = {
277450,
277465,
},
["¡Tiempo extra!"] = {
277451,
},
["Invocar objeto de recompensa"] = {
277453,
277456,
},
["Baa'l"] = {
277461,
278060,
278061,
},
["Terror del héroe"] = {
277463,
},
["Producir aire"] = {
277467,
},
["Microgestión"] = {
277472,
},
["Machacar carne"] = {
277475,
277477,
},
["Salto destrozador"] = {
277478,
277487,
1239651,
1239652,
},
["Runa de aceleración"] = {
277484,
277485,
},
["Crecimiento inestable"] = {
277488,
277492,
277493,
277494,
277503,
277555,
},
["Golpe incapacitador"] = {
277491,
},
["Vapuleando"] = {
277501,
277507,
},
["Invocar a Falstad (rescate)"] = {
277504,
},
["Machaque sorpresa"] = {
277515,
},
["Legado de los Crestavía"] = {
277522,
},
["Alas de toque"] = {
277531,
},
["Esporas fúngicas"] = {
277536,
277547,
443808,
1271141,
1271145,
1271146,
1271147,
1271149,
},
["¡Prende la mecha!"] = {
277544,
277549,
277550,
277552,
289587,
289588,
289591,
289592,
},
["Administrar remedio"] = {
277546,
},
["Indumentaria: vestimentas de los Sabiomar"] = {
277554,
311272,
},
["Agotamiento alquímico"] = {
277558,
},
["Esquife"] = {
277563,
1236952,
},
["Desgarro sanguinario"] = {
277569,
453551,
},
["Escudo de varón vrykul"] = {
277570,
449827,
},
["Chili de Haw'li"] = {
277572,
},
["Salva asesina"] = {
277577,
277579,
},
["Fusión de mente"] = {
277582,
},
["Quemaduras de chili"] = {
277583,
},
["Expulsión sanguina"] = {
277589,
277590,
},
["Pisotón de temblor"] = {
277599,
277734,
295741,
295742,
365961,
},
["Desenterrando"] = {
277606,
294479,
},
["Empujar piedra rúnica"] = {
277609,
},
["Tromba ofídica"] = {
277611,
},
["Barrera de agua (solo taumaturgo)"] = {
277612,
},
["Llamar"] = {
277615,
337100,
1254510,
},
["Explosión de Martillazos"] = {
277617,
},
["Dar hachazo"] = {
277622,
277627,
277629,
277707,
277709,
},
["Quemar madera"] = {
277628,
},
["Nova de sangrearcana"] = {
277633,
},
["Mordedura de cobra"] = {
277634,
277635,
277916,
},
["Prepárate para el impacto"] = {
277636,
278122,
278124,
386029,
386030,
},
["Furia infinita"] = {
277638,
278130,
278134,
413622,
413623,
},
["Ola sísmica"] = {
277639,
278495,
278497,
278506,
358970,
425027,
},
["Provisional poderoso"] = {
277641,
},
["Caos aplastante"] = {
277644,
277705,
277706,
387355,
387356,
417234,
417282,
},
["Pulso firme"] = {
277651,
277957,
277959,
},
["Garfas borrosas"] = {
277653,
277966,
277969,
},
["Ascuas con rastro"] = {
277656,
277700,
277703,
},
["Orillas desbordantes"] = {
277658,
278077,
278095,
383222,
383223,
},
["Túnel de hielo"] = {
277663,
277902,
277904,
},
["Bendición de Niuzao"] = {
277665,
278535,
},
["Resonancia ancestral"] = {
277666,
277926,
277942,
277943,
},
["Patada circular presta"] = {
277669,
278707,
278710,
},
["Ahogar el pasado"] = {
277670,
277924,
281255,
},
["Choque de sinapsis"] = {
277671,
277958,
277960,
},
["Traspasar"] = {
277673,
277719,
277720,
},
["Incandescencia radiante"] = {
277674,
278138,
278142,
278145,
278147,
},
["Defensa juiciosa"] = {
277675,
278573,
278574,
278642,
},
["Ataque relámpago de salteador"] = {
277676,
277723,
277724,
277725,
},
["Derecho divino"] = {
277678,
278519,
278523,
},
["Ofrenda de perdón"] = {
277680,
},
["Luz eterna"] = {
277681,
1249233,
},
["Apariciones maliciosas"] = {
277682,
},
["Repique de campana"] = {
277689,
281716,
},
["Pre-devorador ignoto"] = {
277691,
277693,
},
["Pre-Zul"] = {
277692,
277694,
},
["Pre Disc Boss Intro"] = {
277696,
},
["Pre Disc Boss Cats Intro"] = {
277697,
},
["Pre Disc Boss Selfies"] = {
277698,
},
["Pre-elemental de sangre"] = {
277699,
},
["Buscador de la Luz de hierro"] = {
277704,
},
["Facultades de Alapresta - Iniciar Bombardeo"] = {
277710,
},
["Atuendo de ritual"] = {
277712,
},
["Odre de agua"] = {
277713,
},
["Facultades de Alapresta - Bombardeo (cancelar ambos)"] = {
277716,
},
["Piedra de hogar a Ventormenta"] = {
277745,
},
["Energía de visualización de anulación de madre"] = {
277746,
},
["Sudario de arcanista"] = {
277748,
},
["Luz sobre las aguas"] = {
277749,
278064,
},
["Igual no está tan mal después de todo"] = {
277753,
},
["Voluntad de rajadragones"] = {
277755,
277756,
},
["Beneficio de velocidad"] = {
277757,
},
["Voluntad de G'huun"] = {
277768,
277770,
},
["Aspecto leonino"] = {
277773,
},
["Moco primigenio"] = {
277775,
},
["Aspecto accipitrino"] = {
277776,
},
["Aspecto terópodo"] = {
277777,
},
["Barrido de zarpa"] = {
277794,
},
["Rugido de la manada"] = {
277799,
},
["Plaga coagulada"] = {
277808,
277809,
277810,
},
["Receptáculo de G'huun"] = {
277816,
},
["Hojas salvajes"] = {
277817,
277818,
},
["Orbe ártico"] = {
277824,
277825,
},
["Dagas heladas"] = {
277829,
277862,
},
["Antídoto"] = {
277863,
1292823,
},
["Cuchillo"] = {
277866,
279413,
282785,
},
["Veneno helado"] = {
277870,
388304,
},
["Valero"] = {
277873,
},
["Brunold"] = {
277874,
},
["Aerin"] = {
277875,
},
["Estrujones"] = {
277876,
},
["Royston"] = {
277877,
},
["Nano"] = {
277878,
},
["Pía"] = {
277879,
},
["Gimzy"] = {
277880,
},
["Frankie"] = {
277881,
},
["Doscalcetas"] = {
277882,
},
["Karyn"] = {
277883,
},
["Barbamugre"] = {
277885,
},
["Sylvester"] = {
277886,
},
["Deshi"] = {
277887,
},
["Mechaluz"] = {
277888,
},
["Tunante"] = {
277889,
},
["Vihzio"] = {
277890,
},
["Gregg"] = {
277891,
},
["Li el Viejo"] = {
277892,
},
["Yuke"] = {
277893,
},
["Patalarga"] = {
277894,
},
["Nizhoni"] = {
277895,
},
["Taz'anga"] = {
277896,
},
["Manape"] = {
277897,
},
["Arwan"] = {
277898,
},
["Ataque automático crítico aumentado"] = {
277903,
},
["Recompensa de indulgencia"] = {
277906,
},
["Zona de control"] = {
277908,
277919,
},
["Invocar máquina de asedio"] = {
277910,
279618,
303496,
},
["Corte torrencial"] = {
277917,
},
["Tornado de shuriken"] = {
277925,
1264764,
},
["Medusa de mar encadenada"] = {
277930,
},
["Olla con sopa de tortuga"] = {
277931,
},
["Muñecas de trapo"] = {
277940,
},
["Alatifón"] = {
277945,
},
["14.º aniversario de WoW"] = {
277952,
},
["Conjunto de armadura de juguete"] = {
277955,
277956,
},
["Sujetando un arpón"] = {
277962,
},
["Carga insoportable"] = {
277971,
},
["Acometida de Murky"] = {
277974,
},
["Salva de Acometida de Murky"] = {
277975,
},
["Ráfaga viral"] = {
277977,
},
["Maldición venenosa"] = {
277981,
},
["Invocar logro de caja de puzles de Yogg-Saron"] = {
277987,
},
["Abanico venenoso"] = {
277991,
},
["Invocar a los San'layn"] = {
277993,
},
["Corte nocivo"] = {
277996,
289650,
323623,
343353,
},
["Sobrecarga de poder"] = {
277997,
278008,
302197,
302201,
302204,
389179,
},
["Activar caja de puzles de Yogg-Saron"] = {
278000,
278001,
},
["Otorgar logro de Devorador fétido"] = {
278002,
},
["Buscado por los San'layn"] = {
278004,
},
["Cancelar atuendo ritual"] = {
278016,
},
["Servobrazo conectado"] = {
278017,
278018,
},
["Sobrescribir visualización de poder"] = {
278021,
279748,
279749,
},
["Eliminar yelmo"] = {
278025,
},
["Marcar misión de rastreo"] = {
278028,
286719,
298959,
299135,
300760,
302637,
302967,
302968,
302969,
302970,
346867,
1292545,
1294673,
1298241,
1298242,
},
["Barco a Fin del Destino"] = {
278041,
},
["Repulsión de Magni"] = {
278042,
435178,
},
["Credit - Effigy Placed"] = {
278043,
},
["Llegada de vinculados a la Luz"] = {
278046,
},
["Moldear sangre"] = {
278053,
},
["Conjunto de acciones"] = {
278054,
},
["Orbe de modelasangre cargado"] = {
278055,
},
["Explosión de sangre volátil"] = {
278057,
},
["Botas cohete"] = {
278058,
278069,
291588,
292586,
456028,
457424,
},
["Inercia titánica"] = {
278067,
},
["Sobrecarga titánica"] = {
278070,
382822,
},
["Mordedura de relámpagos"] = {
278072,
},
["Compartir carga"] = {
278075,
},
["Inoculación de anticuerpos mutantes"] = {
278081,
},
["Anticuerpos mutantes"] = {
278086,
278102,
},
["Anticuerpo mutante"] = {
278088,
},
["Contragolpe rúnico"] = {
278094,
402884,
},
["Val'kyr"] = {
278107,
},
["Destreza crítica"] = {
278108,
278109,
},
["Infección extenuante"] = {
278110,
},
["Jeringa de dolencia de sangre"] = {
278112,
},
["Eliminar Val'kyr"] = {
278114,
},
["Aprender Val'kyr"] = {
278116,
},
["Cámara del Corazón atenuada"] = {
278129,
283760,
},
["Sable de tormentacero"] = {
278131,
278132,
278133,
},
["Golpe de de martillo de tormenta"] = {
278137,
278191,
},
["Corpúsculo frenético"] = {
278140,
},
["Arrastrar polvo de ancla personal"] = {
278141,
},
["Ira enajenada"] = {
278143,
},
["Frenesí frenético"] = {
278144,
1243807,
1243995,
1243996,
1244004,
1244023,
1244079,
1278969,
},
["Golpe frenético"] = {
278148,
},
["Pezuña pesada"] = {
278149,
},
["Regresión sistemática"] = {
278152,
},
["Sectores del Vacío"] = {
278153,
},
["Poder persistente"] = {
278154,
345905,
},
["Poder persistente de Xalzaix"] = {
278155,
},
["Poder no contenido"] = {
278156,
},
["Mirada de Xalzaix"] = {
278158,
279924,
293822,
},
["Velo de Xalzaix"] = {
278159,
},
["Zarcillo derrotado de G'huun"] = {
278161,
278163,
279667,
},
["Barco de Fin del Destino"] = {
278165,
},
["Pelaje de espinas"] = {
278173,
278174,
},
["Garra de zarzas"] = {
278175,
},
["Parras envolventes"] = {
278180,
278181,
358170,
358171,
},
["Llamada para... Zeb'ahari"] = {
278187,
},
["Golpe de martillo de tormenta"] = {
278189,
},
["Llamada para... Volver a Atal'Gral"] = {
278197,
},
["Aliento terráneo"] = {
278198,
285200,
285231,
},
["Bola de zarzas"] = {
278200,
278202,
},
["Mirada desintegradora"] = {
278201,
278764,
},
["Protección de los San'layn"] = {
278208,
},
["Huida San'layn"] = {
278211,
},
["Golpe pesado"] = {
278213,
429576,
},
["Riendas"] = {
278216,
285621,
286334,
},
["Guiar"] = {
278217,
},
["Trance del Vacío"] = {
278220,
},
["Vaina espinosa"] = {
278227,
},
["Furia del Señor del Bosque"] = {
278231,
},
["La manzana mordida"] = {
278234,
},
["Bendición del mar"] = {
278235,
},
["Cabra muerta"] = {
278241,
},
["Piedra de hogar del Gran Padre Invierno"] = {
278244,
},
["Borrasca Carmesí"] = {
278245,
},
["Tempestad de la hojafilo"] = {
278248,
278249,
},
["Tempestad aviaria"] = {
278251,
},
["Bendición de la Luz eterna"] = {
278254,
},
["Jinete muerto"] = {
278259,
},
["Vibropotenciado"] = {
278260,
},
["Sabiduría del Señor del Bosque"] = {
278267,
},
["Avión de Pía"] = {
278269,
},
["Eligiendo a Bwonsamdi"] = {
278278,
},
["Eligiendo a Krag'wa"] = {
278282,
},
["Teletransportar a los jugadores fuera de la mazmorra"] = {
278283,
470968,
470969,
1217414,
1258907,
},
["Bendición de eternidad"] = {
278285,
},
["Fuerza de Kraulok"] = {
278287,
278288,
},
["Invocaciones abisales"] = {
278289,
278294,
457438,
},
["Sustitución de animación de andar"] = {
278291,
},
["Maíz podrido"] = {
278292,
},
["Invocar mensajero terráneo"] = {
278293,
278315,
},
["Patata podrida"] = {
278299,
},
["Manzana podrida"] = {
278300,
312264,
312310,
313135,
317252,
},
["Calabaza podrida"] = {
278301,
},
["Naranja podrida"] = {
278302,
},
["Melón podrido"] = {
278304,
},
["Ajo podrido"] = {
278305,
},
["Naba podrida"] = {
278306,
},
["Calabacín podrido"] = {
278307,
},
["Plátano podrido"] = {
278308,
},
["Mordedura de tumba"] = {
278316,
},
["Estela de fatalidad"] = {
278317,
},
["Grito del capitán goblin"] = {
278319,
},
["Cubierto de monos"] = {
278320,
},
["Lanza de caza"] = {
278323,
},
["Empujón del Vacío"] = {
278332,
312712,
},
["Himno estresante"] = {
278343,
},
["Odio sangriento"] = {
278356,
278359,
},
["Furia resentida"] = {
278364,
},
["Antorcha empapada en brea"] = {
278367,
},
["Luz tenue"] = {
278369,
401503,
},
["Oscuro como la noche"] = {
278373,
},
["Reafilado"] = {
278376,
},
["Crueldad aumentada"] = {
278377,
278831,
},
["Intensidad oscura"] = {
278378,
278379,
},
["Tempestad convulsa"] = {
278383,
},
["Invocar vendaval"] = {
278385,
},
["Instintos desalmados"] = {
278388,
278389,
},
["Llamada para... Xibala"] = {
278391,
},
["Llamada para... puerto de Zuldazar"] = {
278395,
},
["Seccionar arteria"] = {
278396,
},
["Teletransportar trituradora al inicio"] = {
278399,
},
["Viento impetuoso "] = {
278400,
278403,
},
["Expulsión vengativa"] = {
278406,
},
["Zarpazo desmañado"] = {
278409,
},
["Saloma disonante"] = {
278410,
278412,
},
["Detector de azerita improvisado"] = {
278411,
},
["Rastreapeces de monelita"] = {
278413,
},
["Lino espuma de marea de enganche tosco"] = {
278414,
},
["Espuelas de plata de tormenta"] = {
278415,
},
["Pico de minero magnético"] = {
278416,
},
["Piedra de afilar de platino"] = {
278417,
},
["Vara de desencantar"] = {
278418,
},
["Lente caleidoscópica"] = {
278419,
},
["Poción de búsqueda de hierbas"] = {
278420,
},
["Ofrenda de funeral extraviada"] = {
278421,
},
["Pozo de tinta escarlata"] = {
278422,
},
["Cuerno de llamamiento ámbar"] = {
278423,
},
["Recoger la Friebichos"] = {
278425,
},
["Notas de química"] = {
278428,
},
["Parasitario"] = {
278431,
},
["Vacío infinito"] = {
278442,
278473,
278477,
317627,
317630,
317631,
317634,
317699,
},
["Eligiendo a Kimbul"] = {
278446,
278797,
},
["Eligiendo a Akunda"] = {
278447,
278471,
},
["Canalizar resguardo"] = {
278457,
},
["Cancelar juego"] = {
278472,
},
["Reconstrucción de efigie"] = {
278474,
278476,
278602,
},
["Averiado"] = {
278478,
463331,
466093,
467542,
472990,
1217752,
1217756,
},
["Runa de arma eterna"] = {
278479,
278534,
278543,
},
["Escarcha asesina"] = {
278480,
278603,
},
["Heridas ulcerativas"] = {
278482,
},
["Estrago"] = {
278483,
},
["Huesos del condenado"] = {
278484,
279502,
279503,
},
["Tempestad de hielo"] = {
278487,
1235656,
1235658,
1235684,
1297738,
1297739,
1297740,
1297749,
1312759,
1312760,
},
["Sorpresa final"] = {
278489,
279606,
},
["Hojas sedientas"] = {
278493,
278729,
278736,
},
["Planeador de tormentas"] = {
278499,
},
["Ojos iracundos"] = {
278500,
279442,
},
["Ciclo vinculante"] = {
278502,
278766,
278769,
389718,
},
["Ritual de ascenso"] = {
278503,
278504,
},
["Sol de mediodía"] = {
278505,
279070,
},
["Metralla lunar"] = {
278507,
279641,
415169,
},
["Pulso de cirujano"] = {
278508,
},
["Laceraciones sangrantes"] = {
278509,
279468,
279471,
},
["Regeneración sangrienta"] = {
278510,
279536,
279537,
},
["Ira del guardián"] = {
278511,
279540,
279541,
},
["Salmón de medianoche"] = {
278512,
278517,
},
["Gangrena"] = {
278514,
},
["Malaria"] = {
278516,
},
["Coger Kaja'Cola"] = {
278518,
},
["Kaja'Cola de superfuerza"] = {
278524,
},
["Lanzar Kaja'Cola de superfuerza"] = {
278525,
278526,
},
["Alfa de la manada"] = {
278528,
},
["Recarga rápida"] = {
278530,
431156,
1272136,
},
["Supervivencia salvaje"] = {
278532,
279589,
},
["Cara a cara"] = {
278533,
279591,
279593,
},
["Chispa galvanizadora"] = {
278536,
279080,
279081,
},
["Eco explosivo"] = {
278537,
},
["Incineración doble"] = {
278538,
279084,
},
["Mente ígnea"] = {
278539,
279715,
383499,
383501,
},
["La Barra de Arena"] = {
278545,
},
["Fetiche de alma"] = {
278551,
278556,
278561,
278563,
278567,
},
["Piedra de hogar del Jinete decapitado"] = {
278559,
},
["Entrenamiento de Niuzao"] = {
278569,
278767,
383714,
383733,
},
["Quemaduras y llagas"] = {
278570,
},
["Movimientos elusivos"] = {
278571,
279605,
387046,
387047,
},
["Brazos cansados"] = {
278572,
},
["Botas con refuerzo de acero"] = {
278575,
},
["Espíritus elevados"] = {
278576,
279603,
388551,
388555,
},
["Sobornar con caramelos"] = {
278578,
},
["Placaje deslizante"] = {
278579,
278621,
278644,
},
["Golpes meridianos"] = {
278580,
391330,
},
["Anclaje profundo"] = {
278592,
278601,
278604,
},
["Gracia del justicar"] = {
278593,
278784,
278785,
},
["Caída del alba"] = {
278594,
279406,
387879,
1253363,
1253364,
1253370,
},
["Escudo a propulsión"] = {
278605,
278951,
278954,
378457,
},
["Transformarse: Forma de oso de druida (elfo de la noche)"] = {
278608,
},
["Vanguardia inspiradora"] = {
278609,
279387,
279397,
393019,
393020,
393022,
},
["Efecto burbuja"] = {
278614,
},
["Retirar clon personal"] = {
278616,
},
["Inquisidor implacable"] = {
278617,
279201,
279204,
337297,
337315,
383388,
383389,
},
["Sermón desdeñoso"] = {
278629,
278904,
313267,
},
["Luminiscencia duradera"] = {
278643,
279245,
390685,
},
["Sobrescribir visualización de poder de Taloc"] = {
278647,
},
["Favor de Jani"] = {
278650,
288579,
288614,
},
["Llama sagrada"] = {
278655,
279434,
444548,
},
["Fénix espectral"] = {
278656,
},
["Tarjeta roja"] = {
278660,
278669,
278673,
},
["Coros de demencia"] = {
278661,
279572,
},
["Asfixia invisible"] = {
278666,
279703,
385478,
394664,
},
["Arremetida plumífera"] = {
278672,
278679,
331047,
331048,
},
["Dar un puñetazo a Carentan"] = {
278674,
},
["Paraíso perdido"] = {
278675,
278962,
},
["Un as en la manga"] = {
278676,
279712,
279714,
381828,
394120,
1257886,
},
["Licor pastoso"] = {
278678,
},
["El primer baile"] = {
278681,
278981,
382505,
470677,
470678,
},
["Presión de las profundidades del mar"] = {
278682,
},
["Armonía natural"] = {
278697,
279027,
281823,
443442,
},
["Fuerza profana"] = {
278698,
},
["Oleada abisal"] = {
278704,
440615,
440617,
455978,
456052,
470587,
1227704,
1227710,
1227713,
},
["Llamada de Wa'mundi"] = {
278712,
},
["Complexión aberrante"] = {
278714,
},
["Espíritus diluviales"] = {
278715,
279504,
279505,
288384,
462383,
462384,
},
["Energizar rápido"] = {
278716,
},
["Punto de presión (pasiva)"] = {
278718,
},
["Agonía repentina"] = {
278721,
1260209,
},
["Logro fallado"] = {
278726,
1306394,
},
["Llamada sombría"] = {
278727,
279650,
},
["Control manual de la Friebichos"] = {
278728,
},
["Hacer una ofrenda"] = {
278730,
},
["Eco sónico"] = {
278731,
},
["Meteoro demoníaco"] = {
278737,
387396,
},
["Conocimiento prohibido"] = {
278738,
279665,
279666,
300053,
300055,
324113,
324114,
355811,
356029,
359015,
371352,
371356,
371357,
371358,
389840,
389842,
394766,
1242158,
1242223,
1244516,
1256565,
1256566,
},
["Anular bomba de harina"] = {
278739,
},
["Cantos de sirena"] = {
278743,
278744,
},
["Estragos múltiples"] = {
278747,
278931,
387569,
387570,
},
["Inferno caótico"] = {
278748,
279672,
279673,
1244788,
1244860,
},
["Señor de la guerra"] = {
278752,
279202,
279203,
},
["Desesperación angustiosa"] = {
278755,
},
["Corazón de Azeroth potenciado"] = {
278756,
},
["Ira bullente"] = {
278757,
278840,
278841,
},
["Aluvión temerario"] = {
278758,
279632,
283810,
293104,
293105,
1279954,
1279955,
},
["Anular feromonas de abeja"] = {
278759,
},
["Represalia cruel"] = {
278760,
278991,
278999,
},
["Fortaleza férrea"] = {
278765,
279141,
279142,
},
["Plasma devastado"] = {
278772,
278773,
},
["Activador de reacción de arena - Salud baja"] = {
278775,
},
["Activador de reacción de arena"] = {
278776,
},
["Presencia horripilante"] = {
278777,
},
["Examinar el coral"] = {
278778,
},
["Beber todo"] = {
278779,
},
["Dispositivo de retorcimiento gnómico"] = {
278780,
279275,
},
["Sangre borboteante"] = {
278781,
278783,
278787,
},
["Recoger feromonas de abeja"] = {
278782,
},
["Recoger dinamita"] = {
278791,
},
["Matar espina de alma"] = {
278792,
},
["Cancelar todos los hechizos de las escenas de Azeroth"] = {
278793,
},
["La orden del Rey Fungánime"] = {
278799,
278802,
278805,
},
["Activar proyector"] = {
278800,
278801,
403791,
403815,
403819,
403821,
403823,
403824,
},
["Gran raya de mar"] = {
278803,
},
["Astucia de león"] = {
278806,
},
["Agua envenenada"] = {
278811,
},
["Gracia de león"] = {
278812,
278815,
},
["Charco paralizante"] = {
278816,
412497,
412498,
},
["Red pesada"] = {
278822,
},
["Espiral de colmenilla"] = {
278825,
},
["Abrecaminos de Battle for Azeroth"] = {
278833,
281576,
},
["La Agonía de Hongos está hambrienta"] = {
278837,
278847,
},
["Erupción sanguina"] = {
278848,
278850,
278853,
278857,
278861,
},
["Portal: Ventormenta (Puerto)"] = {
278851,
},
["Firma de libros"] = {
278858,
},
["Frío de las runas"] = {
278859,
278862,
},
["Reacción de olasangre"] = {
278863,
},
["Rajar y escupir"] = {
278866,
},
["Pilón eléctrico de cuerda"] = {
278869,
},
["Lanzar orujo tiki"] = {
278872,
278879,
},
["Velo espectral"] = {
278873,
},
["Antenas conductivas"] = {
278874,
278875,
},
["Tentáculo venenoso"] = {
278876,
278877,
},
["Rocío zumbante"] = {
278878,
},
["Cortapétalo"] = {
278880,
278883,
},
["Hemorragia violenta"] = {
278881,
278884,
278886,
278890,
278893,
},
["Anular balde de leche"] = {
278892,
},
["Trampa de herboristería - Picadura de sirena - Alianza"] = {
278896,
},
["Borrasca embotellada"] = {
278897,
278898,
},
["Invocar bichos de sangre"] = {
278899,
},
["Trampa de herboristería - Picadura de sirena - Horda"] = {
278900,
},
["Abdomen de alebrilla"] = {
278903,
},
["Escama Rompepedras"] = {
278907,
},
["Pluma de vuelo veraz"] = {
278908,
278930,
},
["Diente delicadamente serrado"] = {
278909,
278911,
},
["Arqueología de Battle for Azeroth"] = {
278912,
},
["Lanzar pez globo brillante"] = {
278913,
291110,
291112,
291114,
291117,
291119,
},
["Prisión de runa fantasmal"] = {
278914,
},
["Fetiche de calavera siniestra"] = {
278915,
},
["Piedra de hogar de Heyman"] = {
278916,
278949,
},
["Polvo de centella"] = {
278917,
},
["Hueva gelatinosa"] = {
278918,
},
["Ofrecer latigazo de trol"] = {
278922,
},
["Ofrecer ponche de gruta"] = {
278923,
},
["Ofrecer Bwonzombi"] = {
278924,
},
["Ofrecer ginebra de Zul"] = {
278925,
},
["Kul Tiras Arena Crowd Boos (Sound Only)"] = {
278926,
},
["Ofrecer mojo'ito"] = {
278928,
},
["Ofrecer zumo de Jani"] = {
278929,
},
["Ofrecer mula Amani"] = {
278932,
},
["Oleada explosiva"] = {
278933,
278934,
},
["Kul Tiras Arena Crowd Cheers (Sound Only)"] = {
278937,
},
["Ilusión maliciosa"] = {
278938,
278995,
},
["Champiñón estático"] = {
278939,
},
["Flagelo potente"] = {
278947,
},
["Garras brincadoras"] = {
278948,
278950,
},
["Erradicado"] = {
278959,
},
["Mente putrefacta"] = {
278961,
},
["Apagar relámpagos"] = {
278965,
},
["Pegaso ígneo"] = {
278966,
},
["Carga alada"] = {
278967,
},
["Esfumarse de Jaina"] = {
278970,
278983,
278984,
},
["Presencia sobrecogedora"] = {
278972,
278974,
},
["No te caigas"] = {
278975,
},
["Relámpago de tormenta"] = {
278977,
278978,
},
["Medusa de oleaje"] = {
278979,
},
["Soplar el cuerno"] = {
278987,
280120,
},
["Ira sanguinolenta"] = {
278990,
},
["Seguidora: Shandris Plumaluna"] = {
278996,
},
["Ataque al corazón"] = {
279007,
341966,
382803,
},
["Destrozar esencia"] = {
279013,
332239,
332250,
332255,
},
["Choque cardiaco"] = {
279014,
279015,
279016,
},
["Fango ardiente"] = {
279017,
1301198,
},
["Primer fragmento encontrado"] = {
279021,
},
["Segundo fragmento encontrado"] = {
279022,
},
["Tercer fragmento encontrado"] = {
279023,
},
["Cuarto fragmento encontrado"] = {
279024,
},
["Invocar hechicera"] = {
279025,
280244,
280273,
280275,
},
["Armonía natural: Fuego"] = {
279028,
},
["Armonía natural: Escarcha"] = {
279029,
},
["Torrente de combustible"] = {
279031,
279032,
292902,
},
["Armonía natural: Naturaleza"] = {
279033,
},
["Marcar Canoa de Zem'lan"] = {
279038,
},
["¡Cohetes G6!"] = {
279040,
279041,
},
["Robots de reparación de élite L3"] = {
279044,
},
["Misión del mundo del barco (vacía)"] = {
279046,
},
["Activador de muerte y poca salud de arena"] = {
279047,
},
["Abrazado por la oscuridad"] = {
279048,
},
["Invocar papagayo de montar"] = {
279049,
300175,
},
["El barco entra en la mazmorra 2"] = {
279050,
},
["Petróleo emergente"] = {
279055,
279064,
279068,
},
["Armamento místico animado"] = {
279057,
279059,
},
["Estampar jarra"] = {
279060,
303467,
305027,
},
["Barrica-diana de gnoll"] = {
279063,
},
["Galleta de mascota fantasmal"] = {
279065,
},
["Retorno de vinculación de espíritu decaído"] = {
279066,
},
["Acelerar tiempo"] = {
279067,
376908,
},
["Escuchando el ritmo de la música"] = {
279069,
279074,
279075,
281789,
291109,
291116,
},
["Invocar tótem de fiesta"] = {
279072,
},
["Medusa disco"] = {
279073,
},
["Hoguera de Akunda"] = {
279076,
},
["Fuego eléctrico de Akunda"] = {
279077,
},
["Golpe purificante"] = {
279078,
},
["Calavera de viajero"] = {
279083,
281781,
281782,
281783,
281784,
281785,
281787,
281788,
},
["En El Zócalo"] = {
279085,
},
["Loa atrapado"] = {
279086,
},
["Bancal de Artesanos"] = {
279088,
},
["Comenzar el final"] = {
279089,
},
["Inmersión profunda"] = {
279090,
430755,
},
["Ancla echada"] = {
279091,
},
["Combustión de alimaña"] = {
279092,
},
["Pertenece a la Alianza"] = {
279099,
},
["Lanzar dispositivo explosivo"] = {
279100,
},
["Mostrar a Vorrik en la cueva"] = {
279102,
},
["Rescatar pterrordáctilo"] = {
279103,
},
["Anular sigilo"] = {
279104,
},
["Desaparición (con retraso)"] = {
279109,
},
["Invocar a marinero de cubierta"] = {
279111,
287763,
},
["Montar elekk"] = {
279119,
},
["Invocar dispositivo explosivo"] = {
279120,
},
["Dispositivo explosivo"] = {
279121,
},
["Aura celeste"] = {
279122,
},
["Raíces"] = {
279129,
},
["Montar en submarino"] = {
279130,
279131,
},
["Pulverizador de grasa"] = {
279137,
402237,
},
["Llamada de trompeta"] = {
279139,
279144,
},
["Invocar elekk de guerra"] = {
279148,
},
["Poción de batalla de intelecto"] = {
279151,
279162,
279163,
279164,
},
["Poción de batalla de agilidad"] = {
279152,
279159,
279160,
279161,
},
["Poción de batalla de fuerza"] = {
279153,
279168,
279169,
279170,
},
["Poción de batalla de aguante"] = {
279154,
279165,
279166,
279167,
},
["Tragadón comiendo"] = {
279156,
},
["Escondrijo de Heyman"] = {
279158,
},
["Brutus"] = {
279171,
},
["Afición a la sangre"] = {
279172,
279193,
279194,
},
["Pulverizador de crema"] = {
279173,
},
["Asedio de Boralus"] = {
279174,
},
["Invocar cajón de hierro"] = {
279175,
279176,
},
["¡Hoyo en uno!"] = {
279177,
},
["Reposo de los Reyes"] = {
279178,
},
["Deja el pasado atrás"] = {
279198,
},
["Golpe con llave inglesa"] = {
279199,
},
["Anguila abisal"] = {
279205,
},
["Abejorro de Brisamarina"] = {
279206,
},
["Halcón de Corlain"] = {
279207,
},
["Jabato de Drustvar"] = {
279208,
},
["Cola de algodón demenciada"] = {
279209,
},
["Arácnida Dientebilis"] = {
279210,
},
["Papagayo Alamagna"] = {
279211,
},
["Perro de la pradera mecánico"] = {
279212,
},
["Cachorro de mimbre"] = {
279213,
},
["Cuernoatroz diminuto"] = {
279214,
},
["Muerdespinillas Zandalari"] = {
279215,
},
["Larva sanguinaria"] = {
279216,
},
["Tragg el Curioso"] = {
279217,
},
["Pequeño Ben'fon"] = {
279218,
},
["Cachorro ranishu"] = {
279219,
},
["Vástago de Jani"] = {
279220,
},
["Sapo de pantano"] = {
279221,
},
["Aojador detestable"] = {
279224,
372390,
},
["Prole de saurolisco"] = {
279225,
},
["Revoloteador azul"] = {
279226,
},
["Punzador de agua dulce"] = {
279227,
},
["Rana carmesí"] = {
279228,
},
["Taberna de Torga"] = {
279229,
},
["Cangrejo ermitaño erosionado"] = {
279230,
},
["Avispa picarena"] = {
279231,
},
["Cou'pa"] = {
279232,
},
["Azotador carnívoro"] = {
279233,
},
["Azeriti"] = {
279234,
},
["Hacer explotar más"] = {
279235,
},
["Hacer explotar escombros"] = {
279236,
},
["Plaga de Zem'lan"] = {
279237,
279324,
},
["Adalid de los vulperas"] = {
279238,
279327,
},
["Jinete de las dunas"] = {
279239,
279240,
279241,
279242,
279328,
},
["Flema asquerosa"] = {
279244,
},
["Aturdir la mente"] = {
279246,
},
["¡Por el poder de los loa!"] = {
279251,
280779,
},
["Calor radiante"] = {
279252,
},
["Caparazón calcificado"] = {
279254,
},
["Érase una vez un loa"] = {
279257,
},
["De tasca en tasca"] = {
279258,
},
["Esquisto fulgurante"] = {
279259,
},
["Marcar historia de Rosaline"] = {
279265,
279798,
279799,
},
["Lomo argénteo"] = {
279266,
},
["Encantador"] = {
279270,
352610,
352619,
},
["Abrir puerta de telarañas"] = {
279271,
},
["Dígito perforador"] = {
279272,
},
["Cómo emptrenar a tu pterrordáctilo"] = {
279273,
},
["Paku'ai"] = {
279274,
},
["Conocer mortalidad"] = {
279278,
296146,
},
["[DNT] Boralus Conversation"] = {
279281,
},
["[DNT] Cancel Thresher Aura"] = {
279288,
},
["Revelar desesperanza"] = {
279301,
},
["Furia de la vermis de escarcha"] = {
279302,
279303,
279306,
279307,
371747,
410790,
1229418,
1229441,
1256635,
1256655,
1265384,
},
["Configuración de la Torcanata"] = {
279304,
},
["Un ranishu con mucha, mucha hambre"] = {
279305,
279310,
},
["Aguardiente Hablaespinas"] = {
279308,
},
["La vida se abre camino... ¡hacia la muerte!"] = {
279309,
},
["Contraespionaje de la Séptima Legión"] = {
279311,
},
["Dar de comer al brutosaurio un pastel de macedonia"] = {
279312,
},
["Ahuyentar"] = {
279313,
295626,
300956,
1247701,
},
["Cosecha de champiñones"] = {
279314,
},
["Cazaespías Zandalari"] = {
279315,
279377,
279378,
279380,
},
["Tallada en piedra y escrita en sangre"] = {
279316,
},
["Esto se nos está yendo de las manos"] = {
279317,
279376,
},
["La venganza es un plato que se sirve rápido"] = {
279318,
279375,
},
["Apocalipsis de lo más eficiente"] = {
279319,
279374,
},
["Un momento de tranquilidad"] = {
279320,
},
["Inclinarte ante tus maestros"] = {
279321,
},
["Cómete las verduras"] = {
279322,
},
["Cazaescamas de gusano"] = {
279323,
},
["Campeón de Vorrik"] = {
279325,
},
["Marcar conversación con Ancel"] = {
279326,
},
["Carroñero de las arenas"] = {
279329,
},
["Uso inteligente de los explosivos"] = {
279330,
},
["La canción de las colinas"] = {
279333,
},
["Se me va la trufa"] = {
279335,
},
["Enjambre de moscas"] = {
279336,
},
["La esencia oscura del logro"] = {
279337,
},
["Teletransporte a Stromgarde"] = {
279340,
279518,
279519,
285403,
285404,
},
["Primer interviniente"] = {
279341,
},
["Contagio total"] = {
279342,
},
["+20 en ingeniería de Kul Tiras"] = {
279347,
},
["+20 en ingeniería Zandalari"] = {
279349,
},
["El gran engaño"] = {
279353,
},
["Llueven bombas en Fuerte Libre"] = {
279358,
},
["Asistente digitalizado"] = {
279359,
},
["Leyendas de los Sabiomar"] = {
279360,
},
["Guantelete complejo"] = {
279361,
},
["Bomba de esporonita"] = {
279363,
279367,
},
["Despido deshonroso"] = {
279364,
},
["Gota de azerita"] = {
279365,
},
["Cautivador"] = {
279366,
281875,
},
["Zampona mecanizada"] = {
279368,
},
["Alijo mortal"] = {
279369,
},
["Tarántula gigante"] = {
279371,
},
["Cobra real"] = {
279372,
},
["Sabletrones, ¡reuníos!"] = {
279373,
},
["¡Brillante!"] = {
279379,
},
["Sensación siniestra"] = {
279381,
},
["Teletransporte a Ar'gorok"] = {
279382,
279499,
279500,
285379,
285380,
},
["Hechizo de repuesto"] = {
279388,
279389,
279390,
279391,
279392,
279393,
279394,
279395,
279396,
280758,
},
["Marcar desbloqueo de icono"] = {
279398,
},
["Pellejo antiguo"] = {
279399,
279400,
},
["¡Lanzar granada!"] = {
279404,
279409,
},
["Armadura de desguazador vulpera"] = {
279407,
},
["Estandarte de batalla Voldunai"] = {
279408,
},
["Duro"] = {
279411,
},
["Melodía reconfortante"] = {
279412,
},
["Frente de guerra: La batalla por Stromgarde"] = {
279414,
279443,
},
["Frenesí de plaga"] = {
279415,
1259132,
1259141,
1259143,
},
["Tajo de carnicero"] = {
279416,
279426,
},
["Soldado avezado"] = {
279423,
},
["Ornitosaurio perdido"] = {
279433,
},
["Bebé tragadón"] = {
279435,
},
["Machaque sacudetierra"] = {
279438,
279439,
},
["Responsabilizar"] = {
279448,
},
["Flash de cámara"] = {
279451,
},
["Disparo estrangulador"] = {
279452,
279453,
},
["Faucepunzante de conquistador"] = {
279454,
},
["Caballo mesteño de las Tierras Altas"] = {
279456,
},
["Mesteño de las Tierras Altas domado"] = {
279457,
},
["Flauta perdida"] = {
279458,
},
["Rostro deslumbrante"] = {
279462,
279463,
},
["Vengador Crepuscular"] = {
279466,
},
["Saltasimas cuernorrisco"] = {
279467,
},
["Can eterno de Qinsho"] = {
279469,
},
["Golpes resentidos"] = {
279470,
279472,
},
["Cuernoatroz pellejopálido"] = {
279474,
},
["Hacha con runas sombrías"] = {
279479,
},
["Disrupción del tiempo"] = {
279482,
},
["Reminiscencia"] = {
279486,
360819,
365972,
369285,
369483,
},
["Redemática 5000"] = {
279490,
},
["Volver a ver La amenaza de los trols de sangre"] = {
279493,
},
["¡Una bruja!"] = {
279509,
279545,
},
["Teletransporte a Boralus"] = {
279520,
},
["Neblina de sangre"] = {
279524,
279525,
1263729,
1263743,
1263752,
1263774,
},
["Sacrificador salvaje"] = {
279527,
},
["Genn"] = {
279530,
},
["Baratón sumergido"] = {
279535,
381321,
},
["Tirador de primera"] = {
279538,
321293,
},
["Marejada de agua salobre"] = {
279539,
279542,
279543,
},
["Golpe fijador"] = {
279544,
},
["Estado visual de las sombras"] = {
279551,
},
["Crin con capas"] = {
279552,
279555,
384721,
},
["Hoja del Rey"] = {
279554,
},
["Fuego cercano"] = {
279562,
},
["Raptor albino presto"] = {
279569,
},
["Miasma asfixiante"] = {
279575,
},
["Garrapaterror sanguijuela"] = {
279576,
},
["Burrito"] = {
279608,
},
["Disipándose"] = {
279609,
},
["Rompecalaveras"] = {
279611,
},
["Bombardear Ar'gorok"] = {
279612,
},
["Lunas gemelas"] = {
279620,
281847,
},
["Efecto de portal: Astranaar"] = {
279623,
},
["Portal: Astranaar"] = {
279624,
},
["Reptadora afelpada"] = {
279631,
},
["Rebrote de Aldrus"] = {
279638,
},
["Barra de bar"] = {
279639,
281819,
},
["Espíritu animado"] = {
279642,
279646,
279647,
279648,
289335,
},
["Agitavacío"] = {
279643,
},
["Orbe titánico diminuto"] = {
279657,
},
["Zasca"] = {
279658,
},
["Virus endémico"] = {
279660,
279661,
279662,
},
["Epidemia en expansión"] = {
279663,
},
["Bilis sangrienta"] = {
279664,
},
["Llevar trozo de azerita"] = {
279668,
279682,
},
["Brote bacteriano"] = {
279669,
},
["Triturando"] = {
279670,
420504,
},
["Blooming Siren's Sting Credit (DNT)"] = {
279676,
},
["Blooming Siren's Sting Visual (DNT)"] = {
279677,
280160,
},
["Cariñín - Mascota"] = {
279683,
},
["Costras"] = {
279686,
},
["Nox"] = {
279695,
},
["Puntero láser"] = {
279704,
279711,
279713,
312050,
340811,
},
["Piofurioso"] = {
279723,
},
["Plumainfame"] = {
279724,
},
["Invocar guardián elemental"] = {
279730,
279755,
279756,
279757,
},
["¡Preparaos para la batalla!"] = {
279737,
},
["Esencia de invocación"] = {
279740,
279758,
279764,
279792,
},
["Pergamino de regreso lujoso"] = {
279741,
},
["Verdad interior"] = {
279742,
},
["Salir de la máquina topo"] = {
279753,
288162,
},
["Ratón robot"] = {
279765,
},
["Obsequio de Ulfar"] = {
279766,
},
["Piel de mimbre"] = {
279767,
},
["Botín de Gladiador aterrador"] = {
279772,
},
["Botín de duelista aterrador"] = {
279773,
281083,
281087,
281091,
281804,
},
["Botín de rival aterrador"] = {
279774,
281085,
281089,
281093,
281802,
},
["Botín de contendiente aterrador"] = {
279775,
281084,
281088,
281092,
281803,
},
["Cuidado de la arboleda"] = {
279778,
279779,
279793,
383193,
},
["Acelerar destino"] = {
279787,
279794,
279801,
279805,
},
["Barrido de guja"] = {
279788,
},
["Abandonar misión: Jalando jarcias"] = {
279789,
},
["Botín de Combatiente aterrador"] = {
279790,
281086,
281090,
281094,
281801,
},
["Embestir más fuerte"] = {
279803,
},
["Asaltante Martillo Salvaje"] = {
279817,
},
["Crecimiento fortalecedor"] = {
279818,
},
["Montarse en Canijo"] = {
279819,
},
["Invocar a Canijo"] = {
279820,
},
["Raíces Cortezaférrea"] = {
279821,
},
["Jinete de grifos"] = {
279823,
},
["Armadura de Elune"] = {
279828,
},
["Potencial ígneo"] = {
279829,
279830,
},
["En mano de Donk"] = {
279832,
},
["Invocar a Donk"] = {
279834,
},
["Invocar el árbol de la vida"] = {
279849,
281466,
281467,
281518,
281519,
},
["Impacto anómalo"] = {
279867,
},
["Alafunesta Secacorteza"] = {
279868,
},
["Rayo prometeo"] = {
279870,
279871,
279932,
},
["Comandante supremo"] = {
279878,
279879,
279884,
279885,
305599,
},
["Presteza de Torga"] = {
279882,
},
["Brebaje de Gruñevuelo"] = {
279888,
},
["Volver al dique"] = {
279892,
},
["Iniciar misiones subacuáticas"] = {
279894,
},
["Sujetando llaves"] = {
279898,
},
["Forma de mimbre"] = {
279903,
},
["Otorgar frasco de invisibilidad"] = {
279905,
},
["Fulgor explosivo"] = {
279909,
279911,
279913,
},
["Aterrizaje forzoso"] = {
279912,
305464,
325136,
1281745,
},
["Pedestal"] = {
279916,
},
["Golpes de palma abierta"] = {
279918,
279921,
279922,
392970,
392972,
392973,
},
["Desactivar escenario"] = {
279919,
279920,
},
["Vínculo terrestre"] = {
279926,
279927,
279928,
},
["Fozrukito"] = {
279929,
},
["Crédito de logro de bomba de sporonita"] = {
279931,
},
["Discordant Cadenza Trigger Aura"] = {
279933,
},
["Gorro brasero"] = {
279934,
},
["En el momento justo y en el lugar adecuado"] = {
279935,
},
["Altura del elevador"] = {
279936,
},
["Invocar al maestro del yunque"] = {
279938,
279939,
},
["Mezclando"] = {
279940,
427179,
},
["Crear fórmula"] = {
279944,
},
["Coleguita"] = {
279945,
},
["Oferta irrechazable"] = {
279946,
},
["Repulsión en área"] = {
279950,
},
["Rifle al hombro"] = {
279951,
},
["Tripa nauseabunda"] = {
279963,
},
["Teletransporte a la parte inferior del elevador"] = {
279964,
},
["Podredumbre nociva"] = {
279965,
279994,
},
["Potenciar el Corazón"] = {
279969,
279970,
279971,
280028,
280102,
280442,
280584,
295708,
304787,
},
["Rostro espectral"] = {
279977,
},
["Máscara de la Hermandad"] = {
279983,
},
["Vaciar saco de alimentos"] = {
279984,
},
["Lanzar roca de diversión mágica"] = {
279989,
279995,
},
["Potenciando el Corazón"] = {
279990,
280025,
280083,
280100,
280150,
280153,
280156,
280424,
},
["Potenciando el Corazón de Azeroth"] = {
279991,
280026,
280029,
284183,
},
["Maldición de Aterracorazón"] = {
279997,
},
["Kul Tiras: Saltar introducción"] = {
279998,
293943,
},
["Open Lock - Current Target"] = {
280003,
},
["Llevando a cabo ritual"] = {
280004,
280067,
280068,
},
["Llevando a cabo ritual: paso 1"] = {
280005,
},
["Llevando a cabo ritual: paso 2"] = {
280006,
},
["Cazador de almas Drust"] = {
280007,
},
["Usar cazador de almas"] = {
280008,
},
["Blindaje templado al fuego"] = {
280009,
},
["Agacharse y cubrirse"] = {
280014,
280169,
280170,
},
["Barrido preciso"] = {
280016,
280182,
280184,
280187,
},
["Corcel gallardo"] = {
280017,
280189,
280191,
280192,
},
["Magia retorcida"] = {
280018,
280198,
},
["Cancelar invocación de trituradora"] = {
280019,
},
["Manto velado"] = {
280020,
280199,
280200,
280201,
},
["Espíritu de manada"] = {
280021,
280203,
280205,
},
["Poder desesperado"] = {
280022,
280207,
280208,
},
["Momento de gloria"] = {
280023,
280209,
280210,
311203,
311206,
311207,
311209,
311302,
311303,
327193,
393899,
},
["Aura maceradora"] = {
280030,
},
["Soga de rápel: arriba"] = {
280042,
},
["Rappelling Rope Beam"] = {
280043,
},
["Dar de comer al brutosaurio una sandía primitiva"] = {
280050,
},
["Dar de comer al brutosaurio una brocheta de serpiente"] = {
280051,
},
["Refrigerador Ira Helada"] = {
280053,
},
["Eco del tiempo"] = {
280057,
281224,
281225,
281629,
},
["Blindaje sobreforjado"] = {
280058,
},
["Blindaje Roca Negra"] = {
280059,
},
["Extremidad fétida"] = {
280061,
297575,
297580,
},
["Confusión colectiva"] = {
280062,
297421,
},
["Grisgrís de bigotes de rata"] = {
280064,
},
["Pata de conejo"] = {
280065,
},
["Bloqueador de aura"] = {
280066,
},
["Cola paso alegre"] = {
280070,
},
["Barrita de cereales fragorosos"] = {
280071,
},
["Chicle de menta"] = {
280073,
},
["Patatas \"saludables\""] = {
280074,
},
["Estrella de hierro Kor'kron"] = {
280075,
280076,
},
["Detener tañido"] = {
280077,
},
["Detener foco"] = {
280078,
},
["Detener sangre"] = {
280079,
},
["Armadura sin forjar"] = {
280080,
},
["Sello abandonado"] = {
280081,
},
["Forma de Val'kyr"] = {
280082,
},
["Gong Secacorteza"] = {
280084,
280086,
},
["Potenciación del Corazón"] = {
280087,
296483,
296764,
302907,
},
["Firelands Lava Visual DNT"] = {
280090,
},
["Catalejo modificado"] = {
280091,
},
["Aumento de nivel del Corazón de Azeroth"] = {
280094,
295717,
295720,
},
["Teletranspórtate a Reproche de Talanji"] = {
280096,
},
["Hacer que el jefe vulpera se enfrente a los aliados - Comenzar la pelea"] = {
280099,
},
["Llega Kelsey"] = {
280103,
},
["Rastreando hechizo"] = {
280105,
},
["Neblina de nexo de almas"] = {
280106,
281123,
297160,
},
["Misión"] = {
280108,
292255,
292256,
292257,
292258,
292259,
292699,
292710,
292858,
292859,
292866,
292867,
295597,
295632,
295633,
295635,
295636,
295924,
295925,
295926,
296487,
296488,
296489,
296490,
296491,
296606,
296607,
296608,
296609,
296610,
296699,
296703,
296710,
296711,
296906,
296907,
296908,
304858,
304874,
304892,
304958,
304960,
304961,
304962,
304963,
304964,
304965,
304990,
305077,
305078,
305079,
305080,
305081,
305589,
305910,
306647,
306649,
306650,
306651,
306658,
306669,
307246,
307247,
307248,
307249,
307841,
308399,
309565,
309663,
309735,
309788,
310027,
310384,
310460,
346511,
387574,
398564,
398565,
398567,
398568,
398569,
398570,
405128,
405129,
405130,
405132,
405133,
405135,
456530,
},
["Rastreando bandera"] = {
280114,
},
["Llave de celda descartada"] = {
280118,
280124,
},
["Disfraz de Korvork"] = {
280121,
},
["Máquinas de guerra"] = {
280125,
},
["Enterrar el hacha"] = {
280128,
280211,
280212,
},
["8.0 Fishmonger - Fish and Scroll"] = {
280129,
},
["Halcón domesticado"] = {
280130,
},
["Invocar a Kelsey"] = {
280131,
311852,
},
["Morrión de Molok"] = {
280133,
},
["Brebaje fuego rápido"] = {
280134,
},
["Alas de hierro"] = {
280135,
280136,
},
["Invocar cañón sethrak"] = {
280145,
},
["Zancudo de las dunas"] = {
280151,
},
["Pergamino Aterracorazón"] = {
280152,
280158,
},
["Beja"] = {
280157,
},
["Conversación de introducción del consejo de capitanes"] = {
280162,
280314,
},
["Tromba de muchas bombas"] = {
280163,
280662,
280663,
280984,
282825,
},
["Talismán de mimbre"] = {
280164,
280171,
289319,
289320,
289327,
},
["Rebotador inflable pírico"] = {
280168,
},
["Cauterizador personal"] = {
280172,
},
["Condensador de chispas sináptico"] = {
280174,
},
["Chisme de normalización relacional"] = {
280178,
},
["Generar chatarra"] = {
280179,
280180,
},
["Absorbotrón personal"] = {
280181,
280660,
280661,
},
["Minitorre de asedio"] = {
280185,
},
["Cosmetic - WASit02 and Fish Breakable"] = {
280186,
},
["Minimáquina de guerra"] = {
280188,
},
["Torre de asedio de juguete"] = {
280190,
},
["Cosmetic - SitGround and Drink Breakable (Vulpera Gourd)"] = {
280194,
},
["Máquina de guerra de juguete"] = {
280196,
},
["Teletransporte al Llamada de Gral"] = {
280215,
},
["Despojar azerita"] = {
280216,
},
["Cambiar rasgos de objeto potenciado con azerita"] = {
280220,
},
["Teletransporte al Puerto de Boralus"] = {
280222,
},
["Invocar Limpiar ave"] = {
280225,
},
["Teletransporte al Puerto de Zandalar"] = {
280228,
289902,
293685,
},
["Limpiar ave"] = {
280239,
},
["Apocalipsis eficiente"] = {
280267,
280268,
280269,
},
["Arremetida enfurecida mejorada"] = {
280270,
383854,
},
["Salchicha embrujada"] = {
280271,
280276,
},
["Aura revitalizante"] = {
280279,
},
["Salchicha embrujada Aterracorazón"] = {
280282,
},
["Daga en la espalda"] = {
280284,
280285,
280286,
},
["Venganza veloz"] = {
280288,
280289,
280290,
280291,
},
["Calmando"] = {
280299,
291331,
371844,
383198,
383199,
417555,
439542,
446143,
467140,
470325,
470327,
470331,
470332,
1233868,
},
["Interactuar con marinero"] = {
280300,
},
["Extinguiendo"] = {
280301,
282068,
282188,
313149,
1234587,
},
["Send Event - Meerah + Kiro Leave Vorrik's Sanctum"] = {
280305,
},
["Tambor ritual de Oomgut"] = {
280308,
},
["Obliterar avispa"] = {
280309,
},
["Crear cachorro de mimbre"] = {
280310,
},
["Mordedura oscura"] = {
280311,
},
["Explotanator 5000"] = {
280327,
280328,
280329,
},
["Cría de Solescama"] = {
280331,
},
["Tunelador de sangrita"] = {
280332,
},
["Bufiditos"] = {
280333,
},
["Cría de flancoalmizcle"] = {
280334,
},
["Conchasalada joven"] = {
280335,
},
["Cría de kunchong"] = {
280336,
},
["Correolas Luz Fría"] = {
280337,
},
["Parasitador Voru'kar"] = {
280338,
},
["Ruina espiritual"] = {
280358,
},
["Posesión fantasmal"] = {
280360,
},
["Eliminar Posesión fantasmal"] = {
280364,
},
["Compañero de armas"] = {
280366,
280376,
417887,
},
["Reducto"] = {
280373,
},
["Acumulando presión"] = {
280385,
},
["Haz de Posesión fantasmal"] = {
280388,
},
["Cuchilla de carne"] = {
280392,
},
["Pista de baile de Kul Tiras"] = {
280401,
280535,
280537,
280538,
},
["Rito de sangre"] = {
280407,
280408,
280409,
},
["Incitar a la manada"] = {
280410,
280411,
280412,
280413,
},
["Legado de los Mag'har"] = {
280416,
},
["Legado de los Hierro Negro"] = {
280417,
},
["Salva de azerita"] = {
280418,
280437,
280612,
280613,
288144,
288145,
303351,
},
["Reparar el Yunquenegro"] = {
280420,
},
["Terror apabullante"] = {
280422,
281439,
351117,
351118,
357886,
},
["Monstruosidad macabra"] = {
280428,
},
["Remolino de arena"] = {
280429,
280432,
280433,
366091,
366092,
366097,
},
["Liberar el Corazón de Azeroth"] = {
280431,
},
["Perdición del rey Drust"] = {
280434,
280435,
280445,
280446,
},
["Barco en el horizonte"] = {
280448,
280449,
},
["Deslizarse con estilo"] = {
280456,
},
["Estilo libre congelado"] = {
280457,
},
["Cuestas resbaladizas"] = {
280458,
},
["Orbe de armonía\013\010"] = {
280461,
280490,
},
["Ola sagrada"] = {
280462,
},
["Llevando guja"] = {
280464,
},
["Ajustar energía"] = {
280465,
},
["Carrera de práctica"] = {
280466,
},
["Requiere Llanto del Alma en Pena"] = {
280477,
},
["Ajustar energía a 0"] = {
280479,
},
["Quest RP"] = {
280480,
},
["Cortar la cubierta"] = {
280487,
},
["Guja penetrante"] = {
280488,
},
["Contador de carrera"] = {
280498,
},
["Apariencia de Umbric"] = {
280511,
},
["Encendiendo mecha"] = {
280513,
288201,
},
["Fintar y esquivar"] = {
280515,
},
["Púa torva"] = {
280521,
},
["Sello lúgubre"] = {
280523,
},
["Terror inminente"] = {
280525,
280526,
},
["Sostener jarra de Kul Tiras"] = {
280529,
},
["Teletransporte de Umbric"] = {
280536,
},
["Plantilla de paso ligero"] = {
280542,
},
["Blindaje de acero plegado"] = {
280543,
},
["Púas con resorte"] = {
280544,
280545,
},
["Runas embrujadas"] = {
280546,
},
["Colgante de conchas arco iris"] = {
280547,
},
["Atacar a enemigo cercano"] = {
280548,
},
["Jarabe de capacidad"] = {
280549,
},
["Set Health (Random 30%-55%)"] = {
280552,
},
["Placas de armadura robustas"] = {
280553,
},
["Archivo de los titanes"] = {
280555,
280708,
280709,
},
["Matriz láser"] = {
280559,
280702,
280703,
280705,
280706,
280707,
},
["Sobrescribir color de energía"] = {
280563,
},
["El monstruo de las galletas"] = {
280564,
},
["El arcón de Sweete"] = {
280566,
281850,
281852,
281986,
},
["Matriz de recreación"] = {
280573,
281237,
},
["Muerte de calcinacielos"] = {
280575,
280576,
280589,
},
["Gloria en la batalla"] = {
280577,
280778,
280780,
},
["Furia vengativa"] = {
280579,
280785,
280787,
280788,
1231506,
},
["Poderío combinado"] = {
280580,
280848,
},
["Voluntad colectiva"] = {
280581,
280830,
280837,
},
["Foco del campo de batalla"] = {
280582,
280816,
280817,
282724,
},
["Cauterización"] = {
280583,
389487,
},
["Lanzar botellas"] = {
280585,
280586,
},
["Todas las antorchas encendidas"] = {
280592,
281061,
},
["Ajustando antorcha"] = {
280593,
280594,
280595,
281039,
},
["Resolución de Sylvanas"] = {
280598,
280806,
280809,
280810,
},
["Invocar Sabiomar"] = {
280599,
280600,
},
["Tortura de relámpagos"] = {
280601,
},
["Comprobar singularidad"] = {
280608,
352230,
},
["Crecida relámpago"] = {
280614,
280615,
390290,
},
["Saltarina con amortiguador"] = {
280617,
},
["Sanguinaria hinchada"] = {
280618,
},
["Resbalín"] = {
280619,
},
["Poderío de liberador"] = {
280623,
280851,
280852,
},
["Última ofrenda"] = {
280624,
280860,
280861,
280862,
},
["La unión hace la fuerza"] = {
280625,
280865,
},
["Luchar unidos"] = {
280626,
280856,
280858,
},
["Precisión de campo de batalla"] = {
280627,
280854,
280855,
282720,
},
["Dedicación de Anduin"] = {
280628,
280872,
280874,
280876,
},
["Vela de cera de bigote"] = {
280632,
},
["Neuroflor"] = {
280635,
},
["Absorbiendo"] = {
280636,
290822,
291566,
294032,
294034,
373154,
373155,
374068,
},
["Especial de Villaescoria"] = {
280639,
},
["Muertes diestras Mocoverde"] = {
280640,
},
["Visión en el tiempo"] = {
280641,
},
["Aumento de normalización"] = {
280653,
},
["Reducción de normalización"] = {
280654,
},
["Espiral de chispa"] = {
280655,
280846,
280847,
},
["D. E. P."] = {
280656,
},
["R.I.P. (DNT NO LONGER USED)"] = {
280657,
},
["CURA"] = {
280658,
},
["M.E.N.D. (DNT NO LONGER USED)"] = {
280659,
},
["Canal lunar"] = {
280664,
},
["Conocimiento del anuario de 'Abeja de antaño'"] = {
280670,
},
["Camisote barbárico de hierro"] = {
280671,
},
["Ojo crítico de Landoi"] = {
280672,
},
["Guardia cuidadosa"] = {
280675,
},
["INTERNAL BOT - 2 Minute Drain"] = {
280701,
},
["Shuriken ocultos"] = {
280717,
},
["Técnica secreta"] = {
280719,
280720,
281786,
282438,
282439,
282440,
282448,
282449,
282480,
1269560,
1269663,
1305994,
},
["Sacar a Hearthy"] = {
280726,
},
["Crustabalde"] = {
280727,
},
["Señor Pinzas"] = {
280728,
},
["Garfa vil demenciado"] = {
280729,
},
["Trotador Almapura"] = {
280730,
},
["Legendario de Legion: Aumenta el daño infligido"] = {
280737,
},
["Legendario de Legion: Reduce el daño recibido"] = {
280738,
},
["Legendario de Legion: Aumenta la sanación realizada"] = {
280739,
},
["Legendario de Legion: Aumenta la sanación realizada y el daño infligido"] = {
280740,
},
["Legendario de Legion: Reduce el daño recibido y aumenta el daño infligido"] = {
280741,
},
["Acumulando energía"] = {
280751,
338724,
1219680,
},
["NPC Ping"] = {
280759,
280760,
280761,
280762,
280763,
280764,
280765,
280766,
280767,
280768,
},
["Rompedor de asedio"] = {
280772,
280773,
},
["Fijando..."] = {
280825,
1217251,
},
["Estandarte de guerra de héroe de Orgrimmar"] = {
280827,
},
["Estandarte de guerra de campeón de Ventormenta"] = {
280828,
},
["Recuperando..."] = {
280834,
375339,
409487,
409516,
409517,
414438,
414510,
414519,
415332,
415333,
415334,
417278,
419129,
427545,
428174,
428228,
428235,
428237,
},
["Saboteando..."] = {
280835,
},
["Poderío de los orcos"] = {
280841,
},
["Poderío de los trols"] = {
280842,
},
["Poderío de los tauren"] = {
280843,
},
["Poderío de los Renegados"] = {
280844,
},
["Poderío de los sin'dorei"] = {
280845,
},
["Desaparición de clon personal"] = {
280853,
333776,
},
["Fuerza de los humanos"] = {
280866,
},
["Fuerza de los elfos de la noche"] = {
280867,
},
["Fuerza de los enanos"] = {
280868,
},
["Fuerza de los draenei"] = {
280869,
},
["Fuerza de los gnomos"] = {
280870,
},
["Historias de los loa"] = {
280875,
280878,
280881,
280882,
280883,
280884,
280885,
280886,
280894,
280895,
280896,
280897,
280898,
280899,
280900,
},
["Interrumpir conversación"] = {
280942,
},
["COSMETIC - Bonfire (DNT)"] = {
280981,
},
["Barrage Of Many Bombs - Random (DNT)"] = {
280983,
},
["Se siente"] = {
280985,
281414,
},
["Cosmetic - SitLow and Drink Breakable (Zandalari Bottle)"] = {
280988,
},
["[DNT] Gryphon Ride"] = {
280989,
},
["Last Chance at Humanity: Despawn Personal Summons - Extended fix for WOW8-28953 [DNT]"] = {
281009,
},
["Atenuación de ira"] = {
281038,
},
["Trotador forjado con sangre prestigioso"] = {
281044,
},
["Despawn Personal Phase: Out Like Flynn"] = {
281062,
},
["Baliza de marinero"] = {
281073,
281082,
281097,
},
["Usa el talismán de control superior"] = {
281095,
},
["Artilugio inestable"] = {
281104,
},
["Control de la Alianza"] = {
281114,
281115,
},
["Control de la Horda"] = {
281116,
281117,
},
["Espíritu de los kaldorei"] = {
281126,
},
["Real de a ocho"] = {
281128,
290479,
},
["Cartas rompibles"] = {
281139,
},
["Explosiones de nave"] = {
281155,
281156,
281163,
},
["Misión improbable: aura de guardián Krokk"] = {
281172,
},
["Invocar a hablaespinas"] = {
281173,
},
["Invocar a protector Monte Alto"] = {
281176,
},
["Tormento de G'huun"] = {
281181,
},
["Misión completada: Cargado y listo"] = {
281183,
},
["Grímpola gloriosa"] = {
281194,
281215,
281216,
412524,
},
["[DNT] Reset Ping"] = {
281212,
387567,
},
["Reserva de plátanos"] = {
281227,
},
["Carro de alfanjes"] = {
281228,
},
["Brebaje Dientenegro"] = {
281229,
},
["Festín de Sweete"] = {
281230,
},
["Maestría de la niebla"] = {
281231,
},
["Aterrizaje presto"] = {
281240,
281413,
},
["Sabor exótico"] = {
281241,
},
["Embajador ogro"] = {
281266,
},
["Fogata de petróleo yaungol"] = {
281286,
},
["Esfera de luz jinyu"] = {
281288,
},
["Reproducir escena: Retirada de piratas"] = {
281292,
},
["Disfraz de trogg"] = {
281298,
},
["Hozenando"] = {
281302,
},
["Máscara de mono esquelético"] = {
281303,
},
["Crear plátano en su punto de madurez"] = {
281306,
},
["Puerto"] = {
281309,
281310,
281313,
281498,
},
["Vigor de los vientos alisios"] = {
281329,
},
["Scene: Out Like Flynn Getaway Boat"] = {
281331,
},
["Conversación de introducción a la camorra"] = {
281338,
},
["Conversación de introducción a la fiesta de las Ratas de Pantoque"] = {
281340,
},
["Alliance Boss 03 Defeated Convo"] = {
281342,
281353,
},
["Conversation: Post Movie (Tides of War)"] = {
281343,
},
["Trash Event Outro Conversation"] = {
281345,
281346,
},
["Invocar a fan"] = {
281360,
281367,
281368,
},
["Achievement Complete [DNT]"] = {
281363,
1228445,
1228447,
1228452,
1228459,
1228466,
1229079,
1229080,
1229161,
1229163,
1229164,
1229398,
1229399,
1229400,
1229401,
1229404,
1229410,
1229411,
1229413,
1229415,
1229417,
1229419,
1229420,
1229428,
1229429,
1229431,
1229434,
1229435,
1229436,
1229438,
1229439,
1229440,
1229471,
1229701,
1229710,
1229712,
1230561,
1230562,
},
["Player Catcher: Teleport to Stormwind Keep"] = {
281364,
},
["Fan"] = {
281372,
},
["En el barco de Jaina"] = {
281378,
},
["Limpieza: Cargado y listo"] = {
281379,
},
["Limpieza de mozo de labranza"] = {
281380,
},
["Larry Test Polymorph Morag Brute"] = {
281383,
},
["[DNT] Alpha State 0%"] = {
281387,
},
["Tiempos y medidas"] = {
281390,
},
["Eco Drust"] = {
281392,
},
["Portal: Dazar'alor"] = {
281402,
},
["Teletransporte a: Dazar'alor"] = {
281404,
289283,
},
["Comprobación de Brug"] = {
281417,
},
["Vinculando"] = {
281423,
285939,
285954,
300416,
312168,
318408,
318410,
321040,
},
["Nunca"] = {
281447,
},
["Espíritus benévolos"] = {
281470,
},
["Resonar"] = {
281482,
332851,
332852,
333335,
333336,
342506,
342511,
342514,
343574,
343575,
344407,
351340,
},
["Seleccionar alimaña más cercana"] = {
281502,
},
["Catalizador inestable"] = {
281514,
281515,
281516,
281517,
},
["Nodo de control de Uldir - 01"] = {
281523,
},
["Nodo de control de Uldir - 02"] = {
281524,
},
["Nodo de control de Uldir - 03"] = {
281525,
},
["Busto parlante"] = {
281535,
281536,
1232168,
1232306,
1232307,
1232308,
},
["Mejora de proceso"] = {
281543,
281797,
},
["Escrutinio de Landoi"] = {
281544,
281545,
},
["Epifanía de Landoi"] = {
281546,
},
["Gran recopilación del traumatizador Ley"] = {
281547,
},
["Catapulta de despojos"] = {
281554,
},
["Sin conquistar"] = {
281561,
},
["Zul Spawn"] = {
281562,
},
["Aprender Abrecaminos de Battle for Azeroth"] = {
281577,
284751,
},
["Efecto de sangre en pantalla"] = {
281578,
},
["Añadiendo"] = {
281581,
417162,
417164,
417165,
417169,
456535,
456550,
456551,
456552,
456553,
456554,
456555,
456556,
456557,
456558,
456559,
456560,
456561,
456957,
456958,
456959,
456960,
456962,
456963,
456965,
456966,
456967,
456969,
456970,
456971,
456972,
456979,
456980,
456981,
456982,
456983,
456984,
456987,
456988,
456989,
456990,
456991,
456993,
456994,
456995,
456996,
456997,
456998,
456999,
457001,
457002,
457003,
457004,
457005,
457006,
457007,
457008,
464659,
464725,
464726,
464727,
474559,
474561,
474562,
474563,
474572,
474573,
474574,
474576,
474577,
474578,
474579,
474580,
474581,
474582,
474583,
474584,
474585,
474586,
474587,
474588,
474589,
474590,
474591,
474592,
474593,
474594,
474595,
474596,
474599,
474600,
474601,
474605,
474606,
474607,
474608,
474609,
474610,
474611,
474612,
474613,
474614,
474615,
474616,
474617,
474618,
474619,
474620,
474621,
474622,
474623,
474624,
474625,
474626,
474627,
474628,
474629,
1224959,
1224961,
1224962,
1224963,
1224964,
1224965,
1224967,
1224968,
1224970,
1224972,
1224973,
1224974,
1224978,
1224979,
1224981,
1224982,
1224983,
1224985,
1224988,
1224989,
1224990,
1224991,
1224993,
1224994,
1224995,
1224996,
1224998,
1225000,
1225001,
1225061,
1225062,
1225063,
1225064,
1225065,
1225066,
1225067,
1225068,
1225069,
1225070,
1225072,
1225073,
1225076,
1225077,
1225079,
1225080,
1225081,
1225082,
1225083,
1225084,
1225085,
1225087,
1225088,
1225089,
1225090,
1225091,
1225092,
1225093,
1248523,
1248525,
1248526,
1248527,
1248529,
1248531,
1248532,
1248551,
1248552,
1248553,
1248554,
1248555,
1248556,
1248557,
1248558,
1248559,
1248560,
1248561,
1248562,
1248564,
1248565,
1248566,
1248577,
1248578,
1248579,
1248580,
1248581,
1248582,
1248583,
1248584,
1248585,
1248586,
1248587,
1248588,
1248589,
1248590,
1248591,
1248592,
1248593,
1248594,
1256170,
1261812,
1261816,
1261817,
1261818,
1262069,
1262070,
1262071,
1262072,
1262113,
1262186,
1262188,
1262189,
1262268,
1262270,
1262271,
1262272,
1283695,
1288603,
1288604,
1288605,
1288606,
1288609,
1288610,
1288611,
1288612,
1288613,
1288614,
1288615,
1288616,
1288617,
1288618,
1288619,
1288620,
1314571,
1314982,
1315161,
1315163,
1315173,
1315184,
1315186,
1315188,
},
["Reclutar brutos"] = {
281582,
},
["Escena de las escalera de Nazmir"] = {
281583,
},
["Lanzahachas de la Horda"] = {
281594,
281596,
},
["¡Fin del espectáculo!"] = {
281601,
281602,
281603,
},
["Torre sin límites"] = {
281613,
},
["Camarero"] = {
281632,
1218465,
},
["Esencia de Belinato"] = {
281648,
281727,
281728,
281729,
281730,
281737,
281740,
281741,
281742,
281743,
281750,
281751,
281752,
281753,
281754,
281765,
281766,
281767,
281768,
281769,
281770,
281771,
281772,
281773,
281774,
283435,
283436,
283437,
283438,
283439,
283446,
283447,
283448,
283449,
283450,
283479,
283480,
283481,
283482,
283483,
283484,
283485,
283486,
283487,
283488,
285997,
286066,
286067,
286068,
286069,
296822,
306009,
306014,
306016,
306017,
306018,
306029,
306030,
306031,
306032,
306033,
306039,
306040,
306041,
306042,
306043,
306049,
306050,
306051,
306052,
306053,
306059,
306060,
306061,
306062,
306063,
308248,
308269,
309909,
309910,
309911,
309912,
309913,
309919,
309920,
309921,
309922,
309923,
309940,
309941,
309942,
309943,
309944,
},
["Lacayo de la Alianza"] = {
281653,
281656,
},
["Fusilero de la Alianza"] = {
281658,
281660,
},
["Sacerdote de la Alianza"] = {
281662,
281664,
},
["Caballero de la Alianza"] = {
281666,
281668,
},
["Reclutar tropas"] = {
281669,
282494,
},
["Muñeco de la Mano de Plata"] = {
281695,
},
["Escudo de tormenta turbulenta"] = {
281702,
},
["Zul Jump Pad Visual [DNT]"] = {
281703,
},
["Esencia destrozada"] = {
281708,
281731,
281732,
281733,
281734,
281745,
281746,
281747,
281748,
281749,
281755,
281756,
281757,
281758,
281759,
281760,
281761,
281762,
281763,
281764,
281775,
281776,
281777,
281778,
281779,
283452,
283453,
283454,
283456,
283457,
283463,
283464,
283465,
283466,
283467,
283468,
283469,
283470,
283471,
283472,
283473,
283474,
283475,
283477,
283478,
286022,
286024,
286070,
286071,
286072,
286073,
286074,
288770,
288771,
306013,
306019,
306021,
306022,
306023,
306034,
306035,
306036,
306037,
306038,
306044,
306045,
306046,
306047,
306048,
306054,
306055,
306056,
306057,
306058,
306064,
306065,
306066,
306067,
306068,
306104,
306105,
309914,
309915,
309916,
309917,
309918,
309924,
309925,
309926,
309927,
309928,
309945,
309946,
309947,
309948,
309949,
311093,
311094,
445798,
462700,
462704,
464756,
1235733,
},
["Rastreador de muerte de geoda de trillium"] = {
281709,
},
["Corte de la muerte"] = {
281711,
281712,
},
["Recompensa de la muerte"] = {
281713,
},
["Brisamarina"] = {
281723,
281724,
},
["Buscadores de polvo de capitán"] = {
281725,
},
["Faja de cadena de ancla"] = {
281726,
},
["Módulo de precisión"] = {
281791,
},
["Condensador de iteración"] = {
281792,
},
["Cachivache de eficiencia"] = {
281794,
},
["Circuito adaptable"] = {
281795,
},
["General Defensive Passive - Plate"] = {
281825,
288261,
290476,
290533,
413766,
},
["Vientos alisios"] = {
281841,
281842,
281843,
281844,
},
["Gran día de Bwonsamdi"] = {
281848,
},
["Root & Ignore Gravity [DNT]"] = {
281855,
},
["[DNT] Death Trigger"] = {
281867,
281869,
},
["7.0 Artifacts - Warlock Order Formation - Start Scenario - Backup Area Trigger Teleport [DNT]"] = {
281868,
},
["Mejora de silbato de maestro de vuelo: Frentes de guerra"] = {
281872,
},
["Sable de guerra negro sañoso"] = {
281887,
},
["Sable de guerra blanco sañoso"] = {
281888,
},
["Corcel óseo blanco sañoso"] = {
281889,
},
["Corcel óseo negro sañoso"] = {
281890,
},
["Mochila cohete de Grizzek"] = {
281901,
281902,
281917,
281920,
281921,
281922,
},
["Carga de azerita"] = {
281906,
283371,
454437,
454438,
454439,
},
["Pez secreto"] = {
281910,
345099,
},
["Zarpazos asesinos"] = {
281913,
281914,
},
["Cola para Costa Oscura"] = {
281915,
},
["Sombras de la caza"] = {
281919,
},
["Aterrizaje superheroico"] = {
281923,
},
["Zepelín en llamas"] = {
281924,
},
["Eliminar clima"] = {
281929,
},
["Emboscada letal"] = {
281932,
},
["Simio enfadado"] = {
281938,
},
["Llevando a Chibo"] = {
281941,
281945,
},
["Temeridad apropiada"] = {
281942,
},
["Neutralizabots"] = {
281944,
281947,
290091,
},
["Soltar a Chibo"] = {
281946,
},
["Aspirador de pececillos: engendrar peces"] = {
281948,
},
["Bala abrasadora"] = {
281949,
},
["Bofetón civilizado"] = {
281950,
},
["Cebo de las cien brazas"] = {
281953,
293394,
},
["Descenso de pterrordáctilo"] = {
281954,
289674,
},
["Poder combinado"] = {
281959,
},
["Pez globo venenoso"] = {
281964,
281976,
281977,
281988,
},
["Desactivar mina terrestre"] = {
281966,
},
["Desactivar trituradora"] = {
281974,
},
["Llamas hipnotizadoras"] = {
281980,
281981,
281982,
281989,
281992,
281995,
},
["Tornado de pirañas"] = {
281983,
281984,
281985,
281990,
281996,
},
["Veneno de pez globo"] = {
281993,
},
["Chibo herido"] = {
281994,
},
["Sanación aplastante"] = {
281998,
284505,
},
["Mareas de alivio"] = {
281999,
1238147,
},
["Volver al combate"] = {
282015,
},
["El amor está en la flecha"] = {
282024,
282027,
},
["Golpe izquierdo"] = {
282028,
},
["Pezuña férrea de Niuzao"] = {
282029,
},
["Golpe por los flancos"] = {
282030,
284028,
284064,
284065,
284066,
284067,
284068,
284069,
284074,
285672,
285818,
286995,
287308,
287310,
287312,
287314,
287943,
290069,
290070,
},
["Fuego en la niebla"] = {
282031,
288639,
},
["Anillo de hostilidad"] = {
282032,
284146,
284656,
284668,
290308,
297568,
},
["Dragón de Jade"] = {
282033,
284155,
284157,
284159,
290721,
},
["Lanzafuegos"] = {
282034,
},
["Fénix llameante"] = {
282040,
},
["Reflejos de espíritus"] = {
282048,
284173,
284174,
284425,
284426,
284427,
284428,
},
["Exponer"] = {
282050,
282085,
432965,
435401,
438845,
1262501,
},
["No expuesto"] = {
282070,
},
["Marra divina"] = {
282074,
282077,
287439,
},
["Avatar de la Luz"] = {
282078,
282091,
},
["Pacto de los loa"] = {
282079,
282080,
},
["Golpe desnudador"] = {
282081,
},
["Combo bestial"] = {
282082,
289556,
},
["Aplastamiento bestial"] = {
282083,
283078,
},
["Baba pútrida"] = {
282084,
306806,
306807,
326176,
},
["Bombamática 9000"] = {
282086,
282123,
282125,
286694,
377676,
377680,
383995,
383996,
},
["Jirón de tela"] = {
282088,
},
["Martillo de venganza"] = {
282092,
282096,
282097,
282108,
282127,
282132,
},
["Ofrenda de viento"] = {
282098,
288304,
288305,
290570,
},
["Desnudamiento"] = {
282099,
282100,
282101,
282102,
282103,
},
["Daño de Fuego periódico"] = {
282106,
},
["Cólera de Pa'ku"] = {
282107,
282109,
282118,
282827,
283690,
},
["Encarnación de héroe: caballero de la peste"] = {
282111,
},
["Venganza duradera"] = {
282112,
},
["Cólera de Paku"] = {
282117,
},
["Infiltración"] = {
282119,
303381,
303398,
327354,
360337,
360496,
360498,
360516,
360601,
360602,
360678,
360680,
360759,
361528,
363172,
365157,
365158,
},
["Restaurar energía alternativa"] = {
282120,
},
["Furia abominable"] = {
282122,
},
["Llevar saco (campesino)"] = {
282130,
},
["Buenos ojos"] = {
282133,
303372,
323554,
362738,
},
["Maleficio reptador"] = {
282135,
282136,
283193,
290572,
290573,
290610,
},
["Almizcle hipnotizador"] = {
282137,
},
["Oferta tentadora"] = {
282138,
},
["Rápido y flatulento"] = {
282141,
},
["Proposición interesante"] = {
282145,
},
["Podredumbre de peste"] = {
282146,
322490,
322491,
322492,
329112,
329116,
341565,
},
["Evacuación de emergencia"] = {
282150,
},
["Cañón arrasador"] = {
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
["Rompedor de asedio divino"] = {
282154,
},
["Cólera de Gonk"] = {
282155,
282830,
290700,
},
["Piedra del Vacío"] = {
282158,
284684,
284716,
285885,
286764,
286765,
286766,
287240,
},
["Clamatormentas"] = {
282162,
284569,
284597,
285884,
286748,
286749,
286750,
287233,
291370,
291376,
291441,
291453,
454021,
},
["Brazales de satén de Combatiente siniestro"] = {
282164,
282165,
282166,
},
["Cinturón de satén de Combatiente siniestro"] = {
282168,
282169,
282170,
},
["Tridente del océano profundo"] = {
282171,
283088,
284768,
284769,
285883,
286688,
286689,
286690,
287237,
},
["Centinela kaldorei"] = {
282173,
282274,
},
["Pantalones de satén de Combatiente siniestro"] = {
282175,
282176,
282177,
},
["Embate resonante"] = {
282179,
282180,
289055,
311116,
363879,
363884,
363934,
372971,
372973,
},
["Eco resonante"] = {
282181,
364690,
466505,
},
["Sabotear bombas de peste"] = {
282189,
},
["Misil rastreador megaatómico"] = {
282190,
282212,
282213,
282215,
},
["Mitones de satén de Combatiente siniestro"] = {
282191,
282192,
282193,
},
["Botas de satén de Combatiente siniestro"] = {
282194,
282195,
282196,
},
["Transportar bomba de peste"] = {
282197,
282232,
313308,
},
["Poción de mareas"] = {
282198,
},
["Invocar a Pinchitos"] = {
282200,
},
["Hechizos de combate de abominación"] = {
282201,
},
["Capa de satén de Combatiente siniestro"] = {
282204,
282275,
282276,
},
["Poción de tempestad"] = {
282219,
},
["Poción de tormentas"] = {
282224,
},
["Otorgar hechizos de combate de abominación"] = {
282226,
},
["Hechizos de fuera de combate de abominación"] = {
282231,
},
["Arpón Marea Oscura"] = {
282234,
282239,
282240,
},
["Engorilador 3000"] = {
282236,
282247,
},
["Lanzar bomba de peste"] = {
282238,
341407,
},
["Primatizar"] = {
282243,
},
["Empujar vagoneta"] = {
282244,
459047,
459048,
},
["Estrellarse"] = {
282245,
283394,
287796,
287797,
321035,
321036,
321090,
428775,
435457,
435513,
435514,
435737,
435742,
435761,
435763,
},
["Arquero kaldorei"] = {
282251,
282267,
},
["Cazador kaldorei"] = {
282253,
282273,
},
["Druida de la Rama"] = {
282256,
282272,
},
["Alquimista renegado"] = {
282258,
282279,
},
["Lancero renegado"] = {
282260,
282280,
},
["Guardia de la muerte renegado"] = {
282262,
282282,
},
["Tirador renegado"] = {
282265,
282283,
},
["Hechizos de fuera de combate de vigilante de la arboleda"] = {
282266,
},
["Hechizos de combate de vigilante de la arboleda"] = {
282268,
},
["Arco de Combatiente siniestro"] = {
282277,
282278,
282281,
},
["Encarnación de héroe: vigilante de la arboleda"] = {
282284,
},
["Guardabrazos de malla de Combatiente siniestro"] = {
282287,
282288,
282289,
},
["Guardarrenes de malla de Combatiente siniestro"] = {
282290,
282291,
282292,
},
["Orbe Marea Oscura"] = {
282294,
282295,
},
["Furia abominable lista"] = {
282297,
},
["Invocar quimera kaldorei"] = {
282300,
},
["Quimera kaldorei"] = {
282301,
282304,
},
["Leotardos de malla de Combatiente siniestro"] = {
282302,
282303,
282305,
},
["Guanteletes de malla de Combatiente siniestro"] = {
282306,
282307,
282308,
},
["Botines de malla de Combatiente siniestro"] = {
282309,
282310,
282311,
},
["Guardabrazos de cuero de Combatiente siniestro"] = {
282312,
282313,
282314,
},
["Guardarrenes de cuero de Combatiente siniestro"] = {
282318,
282319,
282320,
},
["Leotardos de cuero de Combatiente siniestro"] = {
282321,
282322,
282323,
},
["Guanteletes de cuero de Combatiente siniestro"] = {
282324,
282325,
282326,
},
["Botines de cuero de Combatiente siniestro"] = {
282327,
282328,
282329,
},
["Raíces atenazantes"] = {
282332,
},
["Faltriquera de bombas de humo"] = {
282333,
282350,
},
["Quitar bombas de humo asfixiantes"] = {
282335,
},
["Forma de gigante marino"] = {
282336,
287619,
},
["Bastón intuitivo de Combatiente siniestro"] = {
282343,
282344,
282345,
},
["Guardián bruto"] = {
282348,
},
["Abominación: invocar vehículo"] = {
282355,
},
["Usar cañones del barco"] = {
282357,
},
["Liberar presión"] = {
282362,
437129,
473245,
},
["Invocar grifo de los Valiente"] = {
282366,
282369,
},
["Elixir maravilloso de Mirjam"] = {
282368,
},
["Encarnación de héroe: abominación"] = {
282374,
},
["Cosmetic - Ice Bridge"] = {
282376,
},
["Simio enrabietado"] = {
282379,
},
["Simio enfurecido"] = {
282380,
},
["Guja de centinela"] = {
282381,
284213,
290163,
290164,
290174,
},
["Forma de bruja naga"] = {
282383,
},
["Cortar mente"] = {
282384,
},
["Forma de makrura"] = {
282385,
287686,
},
["Explosión afótica"] = {
282386,
283524,
},
["Forma de cangrejo pirata"] = {
282387,
287613,
},
["Cazadora"] = {
282388,
},
["Servogarras"] = {
282393,
282394,
},
["Donar hierro"] = {
282396,
282455,
282457,
282461,
282492,
282501,
282529,
282971,
},
["Donar madera"] = {
282397,
282456,
282458,
282462,
282496,
282503,
282531,
282972,
},
["Muerte anunciada"] = {
282399,
282412,
},
["Escudo de fuerza gnómico"] = {
282401,
},
["Pulso de chispas"] = {
282406,
282408,
284283,
289226,
289228,
289232,
289233,
},
["Tocado por la muerte"] = {
282415,
},
["Escamas de tormenta"] = {
282422,
282436,
283678,
283687,
},
["Repollo verde maduro"] = {
282426,
},
["Verduras apetecibles"] = {
282429,
},
["Garras lacerantes"] = {
282444,
289560,
1244632,
},
["Entrenar tropas"] = {
282445,
284910,
},
["Cólera de Kimbul"] = {
282446,
282447,
282597,
282834,
283500,
283508,
283691,
290617,
},
["Invocar bombabots de mecha corta"] = {
282460,
282554,
282555,
282556,
},
["Explosión vudú"] = {
282467,
282468,
282469,
282471,
},
["Invocar a grifo del Cresta de la Ola"] = {
282470,
282600,
},
["Wavecrest Gryphon - Exit at Target"] = {
282472,
282601,
},
["Remendando el tiempo"] = {
282473,
},
["Altar de los ancianos"] = {
282478,
282849,
},
["Lanzas"] = {
282481,
1288800,
1293620,
},
["Aceleración cronal"] = {
282482,
},
["Esporas de arboleda"] = {
282483,
},
["Hendidura entorpecedora"] = {
282484,
284221,
},
["Invocar Muñeco diana sup3rmejorado"] = {
282485,
},
["Invocar a lanzagujas"] = {
282490,
},
["Regreso temporal"] = {
282505,
282506,
},
["Agarre de vid"] = {
282507,
},
["Portal temporal"] = {
282513,
411957,
1220764,
},
["Rostro del más allá"] = {
282515,
287817,
},
["Sup3raliento"] = {
282516,
},
["Eco aterrador"] = {
282517,
},
["Invocar sup3rc3n7inela Mk. X8.0"] = {
282519,
},
["Espectro de la muerte"] = {
282523,
282526,
},
["Fusionar Vacío"] = {
282524,
},
["¡Inventar!"] = {
282525,
282539,
282591,
298196,
298221,
},
["Transformación invisible"] = {
282527,
430713,
},
["Potenciación de muerte"] = {
282533,
},
["Agente de perdición"] = {
282540,
},
["Embate letal"] = {
282543,
282544,
},
["Eco letal"] = {
282545,
},
["Temblor del Vacío"] = {
282552,
},
["Arsenal"] = {
282557,
285157,
},
["Heraldo Oscuro"] = {
282561,
},
["Promesas de poder"] = {
282562,
282566,
287770,
},
["Olvidar vendas de primeros auxilios: no tienes sastrería"] = {
282563,
},
["Olvidar antídotos de primeros auxilios: no tienes alquimia"] = {
282564,
},
["Afectado por Manía lunar"] = {
282574,
},
["Invocar cañón de asedio"] = {
282575,
318237,
},
["Reservas de recursos"] = {
282577,
},
["Error - Demasiada madera"] = {
282579,
},
["Error - No hay madera que recoger"] = {
282581,
},
["Brillo de hoguera"] = {
282583,
},
["Brillo de Delormi"] = {
282587,
},
["Asalto cerebral"] = {
282589,
285154,
},
["Cosmetic - ChannelCastDirected Breakable (With Arcane)"] = {
282595,
},
["Altar"] = {
282598,
285156,
},
["Tromba de bombas de peste"] = {
282602,
282612,
},
["Portal: Viejo Camino Mercantil"] = {
282603,
},
["Bengala de azerita inestable"] = {
282604,
},
["Olvidar esponja vegetal con plumas: no tienes sastrería"] = {
282606,
},
["Árbol de las edades"] = {
282607,
},
["Árbol de la eternidad"] = {
282608,
},
["Revelación sobrenatural"] = {
282617,
282619,
282623,
},
["Contemplar el fin"] = {
282621,
283540,
291580,
291582,
},
["Explosión de azerita inestable"] = {
282624,
},
["Invocar llamarada"] = {
282626,
},
["Forma incompleta"] = {
282630,
361934,
362020,
},
["Cólera de Krag'wa"] = {
282633,
282635,
282636,
282683,
284709,
},
["Búho brillante"] = {
282662,
282663,
},
["Efecto de pila de equipamiento"] = {
282665,
},
["Pacto de los Infatigables"] = {
282675,
},
["Destrero de Kul Tiras"] = {
282682,
},
["Galope forestal"] = {
282687,
},
["Restaurar el tridente"] = {
282688,
},
["Azerita ardiendo"] = {
282691,
},
["Encontrar la reliquia oceánica"] = {
282698,
282712,
282714,
},
["Lanzar relámpago"] = {
282700,
282706,
},
["Reclutar soldado"] = {
282701,
282704,
},
["Aréa de combate de Piedra del Vacío"] = {
282705,
},
["Breathe Deep Marker Buff"] = {
282707,
},
["Invocar globo de Pimbabum"] = {
282708,
},
["Guarida pirata"] = {
282711,
},
["Gas de polinización"] = {
282713,
},
["En la daga"] = {
282717,
},
["Usa el portal"] = {
282722,
282987,
},
["7.3.5 Boost 110 - Artifact Quest Credit Per Spec [DNT]"] = {
282728,
},
["Sujetando estandarte de guerra de la Horda"] = {
282732,
299384,
},
["Breathe Deep Marker Periodic"] = {
282733,
},
["Breathe Deep Marker Search"] = {
282734,
},
["Cubierto de añublo"] = {
282735,
},
["Cólera de los loa"] = {
282736,
},
["Abrazo del Vacío"] = {
282738,
283012,
283053,
283156,
283665,
284733,
284734,
286769,
286770,
1253234,
1253238,
},
["Local Transportation - Boralus [DNT]"] = {
282740,
},
["Caparazón umbrío"] = {
282741,
284722,
286771,
295179,
295271,
1251586,
1258176,
1260199,
1291714,
},
["Tormenta de aniquilación"] = {
282742,
282743,
284583,
284601,
286754,
286755,
},
["Local Transportation - Zuldazar [DNT]"] = {
282744,
},
["El tejido del tiempo"] = {
282746,
},
["Vara encantadora de Iwen"] = {
282748,
287494,
},
["Custodia de las profundidades"] = {
282750,
283066,
283070,
283075,
283092,
284772,
284801,
284803,
284804,
284806,
286696,
286698,
286701,
286704,
292650,
292653,
292675,
},
["Hechizos de fuera de combate de dragón feérico"] = {
282754,
},
["Encarnación de héroe: dragón feérico"] = {
282756,
},
["Hechizos de combate de dragón feérico"] = {
282757,
},
["Store Combat Area"] = {
282758,
},
["Estandarte de guerra de la Horda (pequeño)"] = {
282759,
},
["Bombas listas"] = {
282760,
},
["Fuera bombas"] = {
282761,
282762,
},
["Esputo lunar"] = {
282763,
},
["Aturdimiento de gólem inerte"] = {
282764,
},
["Reencantando vigilamareas"] = {
282765,
},
["Animar escombros"] = {
282767,
},
["Luz de luna tranquila"] = {
282768,
},
["Encantar vigilamareas"] = {
282769,
},
["Abrazo oceánico"] = {
282770,
282777,
282788,
282940,
},
["Pellejo de naga"] = {
282771,
298441,
298442,
298461,
298466,
300789,
300797,
300800,
301076,
},
["Disparo de tanque"] = {
282776,
},
["Destruir suministros"] = {
282782,
},
["Quitar estandarte"] = {
282790,
},
["Administrar panacea"] = {
282794,
},
["Panacea volátil"] = {
282796,
287420,
},
["Defender - Has Discovered Attacker's Portal Camp"] = {
282797,
},
["Luz feérica"] = {
282798,
},
["Vuelo feérico"] = {
282799,
},
["Blindaje de platino"] = {
282801,
299869,
},
["Vasija con grabados de Combatiente siniestro"] = {
282803,
282804,
282805,
},
["Descombobulador de Combatiente siniestro"] = {
282806,
282807,
282808,
},
["Destructor de tormentacero de Combatiente siniestro"] = {
282809,
282810,
282811,
},
["Angustia cercenada"] = {
282812,
282813,
282814,
282817,
},
["Devorar pensamientos"] = {
282818,
282819,
318771,
},
["Large Fire - Cosmetic"] = {
282821,
},
["Invocar a Pa'ku"] = {
282822,
},
["Grito de los caídos"] = {
282823,
286060,
286077,
286164,
286168,
286209,
286211,
286212,
286213,
},
["Sigilador 55 robado"] = {
282824,
},
["Protección contra descargas goblin"] = {
282826,
},
["Invocar mina reptadora"] = {
282829,
285728,
287343,
287349,
287350,
287373,
287374,
287375,
287376,
287433,
287434,
287435,
287436,
288357,
470541,
470547,
470558,
470559,
},
["Paso acelerado"] = {
282832,
},
["[REUSE ME] MTMM"] = {
282836,
},
["Mina reptadora: abandonar vehículo"] = {
282837,
287345,
},
["Construir lanzagujas"] = {
282838,
},
["Silbato de huérfano de Kul Tiras"] = {
282840,
},
["Armadura ártica"] = {
282841,
287282,
287284,
287418,
},
["Invocar a taumaturgo de Akunda"] = {
282846,
},
["Attacker - Has Gone Through Portal"] = {
282850,
},
["Cetro hechicero de Combatiente siniestro"] = {
282851,
282855,
282857,
},
["Muerte de cañón Marea Oscura"] = {
282852,
},
["Arma de asta de Combatiente siniestro"] = {
282859,
282860,
282861,
},
["Faca de Combatiente siniestro"] = {
282862,
282863,
282864,
},
["Hoja de hechizo de Combatiente siniestro"] = {
282865,
282866,
282867,
},
["Golpeacubiertas de Combatiente siniestro"] = {
282868,
282869,
282870,
},
["Alfanje de Combatiente siniestro"] = {
282871,
282872,
282873,
},
["Bombardeo de gujas"] = {
282875,
282877,
282880,
282881,
282882,
282883,
282884,
282885,
282890,
282891,
282892,
283312,
284334,
288042,
288043,
288044,
},
["Escudo de Combatiente siniestro"] = {
282876,
282878,
282879,
},
["Derrumbe abisal"] = {
282886,
284809,
},
["Antiminas"] = {
282888,
},
["Guardabrazos de placas de Combatiente siniestro"] = {
282889,
283237,
283238,
},
["Sierra zumbido"] = {
282898,
282945,
291263,
450580,
452715,
452716,
},
["Portal disponible"] = {
282899,
},
["Machacapistones"] = {
282900,
282942,
282943,
},
["Reliquia de antigüedad"] = {
282912,
283157,
},
["Armonización de tormenta"] = {
282915,
393359,
},
["Armonización oceánica"] = {
282916,
},
["¡Llénala!"] = {
282917,
440104,
440147,
442108,
},
["Invocar a Dori'thur"] = {
282919,
282920,
},
["Sin tocar"] = {
282924,
},
["Cancelar Dori'thur"] = {
282925,
},
["Flavor Spell"] = {
282928,
},
["Desmenuzar azerita"] = {
282929,
282933,
282956,
282958,
282959,
282960,
282961,
},
["Ejemplo"] = {
282930,
363587,
},
["Invocar a Tejetiempo Delormi"] = {
282931,
},
["La tejetiempo Delormi está cerca"] = {
282932,
},
["Llamas de castigo"] = {
282939,
283063,
287513,
287659,
},
["Invocar cofre de azerita"] = {
282941,
},
["Entregar carta"] = {
282950,
},
["Saboteador cerca"] = {
282951,
},
["Inspeccionando..."] = {
282953,
282954,
282955,
},
["Encontrador 2000"] = {
282957,
},
["Revelación de espías activada"] = {
282967,
347937,
},
["Liberación de océano"] = {
282968,
},
["Llevar cajones"] = {
282973,
454194,
470659,
470660,
},
["Sup3rllave"] = {
282975,
},
["Aura cronal"] = {
282977,
},
["Invocar helión goblin"] = {
282988,
},
["Goblin Hellion - Exit at Target"] = {
282989,
},
["Invocar murciélago de montar"] = {
282990,
},
["Invocar a Rusty Marpinzón"] = {
282991,
282992,
},
["Invocar a Russell el Bardo"] = {
282993,
282994,
},
["Tromba melódica"] = {
282995,
282996,
},
["Invocar a Erma Milforth"] = {
282997,
282998,
},
["Correa de ravasaurio"] = {
283000,
},
["Invocar centinela de perímetro reconfigurado"] = {
283007,
},
["Golpe pulverizador"] = {
283013,
309757,
},
["Pisotón de charco"] = {
283017,
283018,
},
["Rociar con salmuera"] = {
283024,
283064,
},
["Invocar a Hades Prescott"] = {
283057,
283058,
},
["Fuego megaatómico"] = {
283069,
},
["Invocar falla temporal"] = {
283074,
},
["Haz descombobulador"] = {
283076,
},
["Escudo de sal marina"] = {
283080,
},
["Dar orden a cañoneros"] = {
283082,
283083,
},
["Cañoneros de la Horda en espera"] = {
283084,
},
["Sup3rmódulo: muñeco de entrenamiento"] = {
283094,
},
["Sup3rmódulo: invocar bombabots de mecha corta"] = {
283098,
283399,
},
["Canalización de Tejetiempo Delormi"] = {
283099,
},
["Sup3rmódulo: c3n7inela Mk. X8.0"] = {
283100,
},
["Cabeza de tridente"] = {
283101,
284416,
},
["Mango de tridente"] = {
283102,
284417,
},
["Holding Treasure Sack (Vulpera Male)"] = {
283103,
},
["Explosión de meca"] = {
283113,
},
["Gratinadora de Ventura y Cía."] = {
283117,
283118,
},
["Encarnación de héroe: alma en pena"] = {
283121,
},
["Hechizos de fuera de combate de alma en pena"] = {
283122,
},
["Hechizos de combate de alma en pena"] = {
283123,
},
["Restallido de tormenta"] = {
283124,
},
["Lamento letal"] = {
283127,
283129,
286919,
286920,
286947,
287101,
287102,
},
["Colocando bomba de azerita"] = {
283128,
},
["Erupción tenebrosa"] = {
283130,
},
["Aumento de Portal temporal"] = {
283131,
},
["Reducción de Portal temporal"] = {
283132,
},
["Pulso de las eternas"] = {
283136,
},
["Potenciar reliquia"] = {
283139,
283141,
},
["Fuerza de los Sepulnato"] = {
283140,
},
["Magnetobrazo"] = {
283143,
283146,
283534,
283551,
295699,
305278,
305281,
},
["Sobre cubierta"] = {
283144,
},
["Inercia angustiada"] = {
283147,
},
["Invocar girocóptero de la Alianza"] = {
283148,
283162,
},
["Marca de Sepulnato"] = {
283151,
283152,
},
["Alliance Gyro Copter - Exit at Target"] = {
283158,
},
["Montar en prole de grifo"] = {
283160,
},
["Cangrejo gigante"] = {
283161,
283164,
},
["Ametralladora de barcaza"] = {
283165,
283166,
},
["Canalización previa del portal de la tejetiempo Delormi: Cavernas del Tiempo"] = {
283168,
},
["Montar en Misha"] = {
283171,
283172,
},
["Canalización de 3 s de la tejetiempo Delormi"] = {
283177,
},
["Salto arqueado"] = {
283182,
283183,
283184,
},
["Puñado de hachas"] = {
283186,
283203,
283205,
},
["Tonelazo"] = {
283188,
},
["Leyendo pergamino"] = {
283191,
430024,
},
["Granos gastados"] = {
283192,
286161,
},
["Conversación: Declaración"] = {
283195,
},
["Cancelar conversación: Declaración"] = {
283198,
},
["Golpe de frío"] = {
283199,
286117,
286167,
},
["Cuerda de carga"] = {
283200,
283201,
283204,
},
["Explosión de azerita dirigida"] = {
283213,
283214,
283220,
283221,
283224,
},
["Actitud cautelosa"] = {
283216,
},
["Sujetar llama púrpura"] = {
283217,
284718,
},
["¡Llamada convocatoria!"] = {
283222,
283223,
305509,
305510,
},
["Encarnación de héroe: dríade"] = {
283225,
},
["Hechizos de fuera de combate de dríade"] = {
283226,
},
["Hechizos de combate de dríade"] = {
283227,
},
["Conversación: Instrucciones"] = {
283228,
},
["Infusión de Bwonsamdi"] = {
283232,
},
["Veneno de los bosques"] = {
283233,
},
["Lanza verdeante"] = {
283234,
},
["Mano del mar"] = {
283235,
284525,
},
["Guardarrenes de placas de Combatiente siniestro"] = {
283239,
283240,
283241,
},
["Grebas de placas de Combatiente siniestro"] = {
283242,
283243,
283244,
},
["Guanteletes de placas de Combatiente siniestro"] = {
283245,
283247,
283248,
},
["Anims: Stand/Run/Fly/Swim/Walk/Sprint -> Hover"] = {
283246,
},
["Botas de placas de Combatiente siniestro"] = {
283249,
283250,
283251,
},
["Conversación: En huelga"] = {
283253,
},
["Barco al Embarcadero Puntamuelle"] = {
283254,
283607,
},
["Despojar azerita empobrecida"] = {
283255,
},
["Canalización de médico brujo"] = {
283256,
},
["Canalización de caminaespíritus"] = {
283257,
},
["Vides crujientes"] = {
283258,
},
["Cangrejo espeluznante"] = {
283261,
},
["Salir de la estrella de hierro"] = {
283267,
},
["Hechizos de la estrella de hierro"] = {
283268,
},
["Potenciación de la naturaleza"] = {
283277,
},
["Llamada de la naturaleza"] = {
283278,
283279,
286445,
},
["Canalización de sacerdotisa de maleficios"] = {
283283,
},
["Invocar al consejero Belgrum"] = {
283284,
},
["Mantener invocación de consejero Belgrum"] = {
283289,
},
["Lanzar crédito de combate"] = {
283292,
},
["Invocar pterrordáctilo adiestrado"] = {
283313,
283317,
},
["Bien equipado"] = {
283315,
},
["Cangrejo coronado"] = {
283316,
},
["Montar en MGOD"] = {
283322,
283325,
283334,
283335,
283340,
283360,
283361,
283881,
283882,
283886,
284694,
284695,
284755,
285182,
285183,
},
["Tormenta cuántica"] = {
283323,
283344,
},
["Vuelo acuático"] = {
283328,
283346,
283357,
},
["Obtener flecha"] = {
283329,
},
["Bolsa de peleón"] = {
283330,
},
["Volando a Drustvar"] = {
283331,
292469,
},
["Favor de la lady almirante"] = {
283339,
},
["Montar en dracohalcón"] = {
283348,
285614,
},
["Hoja presta"] = {
283349,
},
["Primavera alegre"] = {
283353,
},
["Bolso de camorrista: Ingeniería GG"] = {
283354,
},
["Bolso de camorrista: Lord Sylysthrel"] = {
283364,
},
["Bolso de camorrista: Xan-Sallish"] = {
283365,
},
["Inquisidor Notley"] = {
283366,
},
["Corazón espinado"] = {
283368,
283370,
284554,
},
["Carga de Misha"] = {
283373,
283641,
},
["Pisotón de azerita"] = {
283374,
283382,
283385,
},
["Invocar a Augustus Hawks"] = {
283378,
283379,
},
["Masacre de azerita"] = {
283395,
283396,
},
["Sup3rmódulo: sup3rc3n7inela Mk. X8.0"] = {
283401,
},
["Sup3rmódulo: muñeco diana sup3rmejorado"] = {
283403,
},
["Explosión de gigavoltios"] = {
283411,
288806,
288810,
},
["Teletransporte al Estudio de Madoran"] = {
283416,
},
["Teletransporte a Antigua Forjaz"] = {
283418,
},
["Aceleración máxima"] = {
283421,
283422,
283565,
283593,
},
["Pericia de ingeniería"] = {
283430,
},
["Invocar cartel"] = {
283455,
291486,
354894,
},
["Vulnerabilidad a la peste"] = {
283495,
},
["Llave inglesa goblin requisada"] = {
283502,
},
["Espíritus sufridores"] = {
283504,
},
["Reparar vehículo de asedio"] = {
283506,
},
["Lanzar bollo de grano ámbar"] = {
283511,
},
["Potenciar a Xal'atath"] = {
283517,
},
["Transición de Vuelo Infinito"] = {
283531,
},
["Forma de alce"] = {
283536,
425281,
1303884,
},
["Forma de ave"] = {
283537,
},
["Forma de foca"] = {
283539,
},
["Canalización de Delormi infinita"] = {
283545,
},
["Deceso definitivo"] = {
283548,
},
["Canalización de Delormi infinita (3 S)"] = {
283550,
},
["Maldición de perdición"] = {
283552,
283554,
},
["Eyección"] = {
283553,
283592,
283601,
283624,
284704,
284706,
284708,
284710,
284711,
285037,
},
["Hoja sacra"] = {
283572,
283573,
},
["Clonar pasajero de Jaina"] = {
283581,
},
["frost nova cosmetic"] = {
283589,
283591,
},
["Montar en girocóptero"] = {
283594,
283599,
386968,
},
["Invocar a Jaina para montar en barco"] = {
283603,
},
["Eliminar Mantener invocación"] = {
283605,
},
["Desaparición de clones"] = {
283611,
283981,
334281,
339330,
339416,
341336,
341400,
341634,
342037,
344636,
384155,
425859,
448260,
458807,
464572,
472757,
1230703,
},
["Cometa de dragón planeadora"] = {
283613,
},
["Check if part 4 quests have all been accepted"] = {
283615,
},
["Silbato de huérfano Zandalari"] = {
283620,
},
["Ráfaga divina"] = {
283626,
},
["Fe cegadora"] = {
283650,
283651,
},
["Resorte volteador"] = {
283653,
},
["Embate saltarín"] = {
283654,
283657,
291327,
},
["Invocar a cruzado Forjasombría"] = {
283663,
},
["Invocar a discípula ungida"] = {
283664,
},
["Ataque de todas las unidades"] = {
283666,
},
["Tempestad carmesí"] = {
283668,
1247227,
},
["Piedra del Vacío encontrada"] = {
283669,
},
["Llamada de quimera"] = {
283683,
283684,
},
["Cólera de Akunda"] = {
283685,
283692,
286811,
286821,
},
["Sello de pureza"] = {
283686,
},
["Aletear más rápido"] = {
283688,
289072,
},
["Corriente makariana"] = {
283701,
},
["Peón de segundo rango"] = {
283705,
},
["Sello de resguardo"] = {
283709,
283780,
},
["Peón jefe"] = {
283710,
},
["Peón líder"] = {
283711,
},
["Muerte ígnea (repulsión)"] = {
283722,
360037,
},
["Globo con forma de caballo"] = {
283740,
},
["Globo con forma de múrloc"] = {
283741,
},
["Globo con forma de lobo"] = {
283744,
},
["Cosmetic - MountFlightIdle"] = {
283756,
},
["Guarida de los peones"] = {
283761,
},
["Manejando un cañón"] = {
283765,
},
["Encadenamiento de Arthas"] = {
283767,
},
["Chorro de tormenta"] = {
283769,
283793,
283794,
},
["Invocar a alma en pena"] = {
283782,
},
["Apagón"] = {
283786,
284602,
},
["Espíritu de Vol'jin"] = {
283791,
283797,
283902,
284773,
284774,
285366,
285368,
287950,
},
["Luz del campeón"] = {
283795,
},
["Invocar regla"] = {
283796,
},
["Baine Pezuña de Sangre"] = {
283798,
},
["Consumir el Vacío"] = {
283799,
284890,
},
["Descoronado"] = {
283806,
},
["Radiación de cuerpo negro"] = {
283809,
},
["Invocar a Leeroy Jenkins"] = {
283814,
283815,
},
["[DNT] Catch-All Completion"] = {
283816,
},
["Hechizos de fuera de combate del prototipo de Azermek"] = {
283823,
283825,
},
["Encarnación de héroe: prototipo de Azermek"] = {
283824,
},
["Locomoción experimental"] = {
283826,
},
["Anciano despierto"] = {
283827,
},
["Mecadestructor"] = {
283829,
},
["Nanomeks"] = {
283831,
},
["Nanocombustión"] = {
283837,
283838,
284762,
},
["Activar propulsores"] = {
283840,
},
["Invocar a prisionero de la Alianza"] = {
283847,
283848,
},
["Cancelar mantenimientos de invocaciones"] = {
283861,
},
["Aniquilación arbórea"] = {
283877,
288660,
},
["Perforavidas"] = {
283880,
},
["Invocar a Mekkatorque"] = {
283885,
311853,
},
["Cañón de vaporización"] = {
283893,
},
["Desencantamiento interrumpido"] = {
283896,
},
["Xal Talk 01"] = {
283906,
},
["Llamar a Xal"] = {
283908,
},
["Plan de escape de Rhan'ka"] = {
283910,
},
["Canción temible de Escama Oscura"] = {
283911,
},
["Mejora de silbato de maestro de vuelo: Frente de guerra de Costa Oscura"] = {
283919,
285261,
},
["Llevar cuenco"] = {
283920,
},
["Carga de lancero"] = {
283921,
},
["Xal Talk 02"] = {
283922,
},
["Xal Talk 03"] = {
283923,
},
["Xal Talk 04"] = {
283924,
},
["Xal Talk 05"] = {
283925,
},
["Xal Talk 06"] = {
283926,
},
["Invocar a escolta de Sef Iwen"] = {
283927,
},
["Defendiendo a Jaina Valiente"] = {
283931,
283932,
},
["Sentencia: Rectitud"] = {
283933,
},
["Bendición casta"] = {
283934,
283936,
},
["Bendición guardada"] = {
283940,
},
["Xal Talk 07"] = {
283943,
},
["Xal Talk 08"] = {
283944,
},
["Xal Talk 09"] = {
283945,
},
["Xal Talk 10"] = {
283946,
},
["Eliminar sello"] = {
283955,
},
["Invocar magmito explosivo"] = {
283956,
},
["Invocar a prisionero de la Horda"] = {
283963,
283964,
},
["Sostener objeto desencantable"] = {
283967,
283968,
},
["Boleto de apuesta"] = {
283982,
},
["Suministros robados"] = {
283983,
},
["Chistera empapada de sangre"] = {
283984,
},
["Triángulo amoroso"] = {
283987,
291791,
},
["Encubrimiento"] = {
283988,
291792,
},
["Ahogado en deudas"] = {
283989,
291793,
},
["Lord Sylysthrel"] = {
283990,
},
["Thrall"] = {
283991,
},
["Bolsa enorme de almas"] = {
283993,
},
["Pergamino sombrío"] = {
283994,
},
["Confesión firmada"] = {
283995,
},
["Disipación de Talanji"] = {
283998,
},
["Corazón"] = {
284000,
291795,
},
["Sombrero"] = {
284001,
291796,
421635,
},
["Puja más alta"] = {
284002,
},
["Rey Exánime"] = {
284003,
},
["Monstruo sombrío invisible"] = {
284004,
},
["Espada con joyas"] = {
284005,
},
["Bollo de grano ámbar a medio comer"] = {
284006,
},
["Fibras de vestido rojo"] = {
284007,
},
["Espía de la Alianza"] = {
284010,
},
["Aburrida"] = {
284012,
},
["Forma de brutosaurio"] = {
284013,
},
["Falsificación"] = {
284014,
291801,
},
["Forma de ornitosaurio"] = {
284015,
},
["Fundido a negro y teletransporte"] = {
284016,
284019,
284222,
284450,
290451,
291608,
291660,
299934,
299938,
299941,
410216,
410409,
410422,
410425,
410428,
410431,
410434,
410437,
410441,
410443,
410446,
410449,
410452,
410455,
410458,
410461,
410464,
410467,
410470,
410473,
410476,
410479,
410482,
410485,
410488,
410491,
410494,
410524,
410975,
},
["Hurto"] = {
284017,
291802,
},
["Flema de zepelín"] = {
284020,
},
["Jefe del foso Husmopasta"] = {
284022,
},
["Maestro de las Sombras Skrizzik"] = {
284023,
},
["Libbiara Hongoveloz"] = {
284024,
},
["Testimonio"] = {
284025,
284029,
284030,
284031,
284032,
284033,
284034,
284035,
284036,
284037,
284038,
284039,
284040,
284041,
284047,
284048,
291812,
291813,
291814,
291815,
291816,
291817,
291818,
291819,
291820,
291821,
291822,
291823,
291824,
291825,
291826,
291827,
1300397,
},
["No lo sé"] = {
284026,
291807,
},
["Desplegar chispabot"] = {
284042,
284049,
287691,
288410,
},
["Lanzamiento ígneo"] = {
284055,
284335,
},
["Prueba de fuego"] = {
284058,
},
["Recorriendo las sombras"] = {
284063,
},
["Raíces de la naturaleza"] = {
284071,
284109,
284110,
284122,
284123,
},
["Desaparición de fase personal"] = {
284079,
296680,
309824,
313650,
325979,
325980,
325993,
326578,
326591,
326592,
340029,
343583,
346996,
364970,
365083,
367020,
},
["Escondido en un barril"] = {
284080,
},
["Haz rubí"] = {
284081,
284105,
284422,
},
["Haz de Azermek"] = {
284082,
284127,
284128,
284133,
},
["Base acuosa"] = {
284086,
},
["Defensa exitosa"] = {
284089,
},
["Corrupción de La Fuente del Sol"] = {
284090,
},
["Legado de los Zandalari"] = {
284091,
294134,
},
["Legado de Kul Tiras"] = {
284093,
294135,
},
["Saltar a un lugar seguro"] = {
284095,
286123,
},
["Mirada de los loa"] = {
284098,
},
["Área de láser de Azermek"] = {
284100,
284102,
},
["Invocar a Talanji"] = {
284104,
285363,
},
["Invocar raíces"] = {
284111,
},
["Conversación: Comandante Mokor"] = {
284115,
},
["Conversación: Guardafilada Sonji"] = {
284119,
},
["Bum atronador"] = {
284120,
284121,
},
["Ping Spell"] = {
284124,
},
["Canalización de haz de Azermek"] = {
284129,
},
["Vagón"] = {
284132,
},
["Botín de contendiente siniestro"] = {
284134,
284136,
284137,
284138,
284139,
},
["Abrir tesoro"] = {
284143,
},
["Propulsores pesados"] = {
284145,
},
["¡Tesoros!"] = {
284147,
284148,
},
["Invocar memoria fracturada"] = {
284150,
},
["Fundido de salida + entrada (hasta cancelación)"] = {
284160,
},
["Destello voltaico"] = {
284165,
284262,
284285,
287183,
287184,
288938,
288941,
288943,
288968,
},
["Genn Leaves War Room"] = {
284170,
},
["Punto final de haz de matar a Azermek"] = {
284172,
},
["Descarga de Hiperpotencia"] = {
284177,
},
["Explosión de zepelín"] = {
284178,
},
["Flagelo desalentador"] = {
284185,
},
["Rata de Pantoque por un día"] = {
284195,
},
["Estandarte de las Ratas de Pantoque"] = {
284199,
284343,
459996,
},
["Alteración temporal inestable"] = {
284206,
},
["Botín de Combatiente siniestro"] = {
284207,
284208,
284209,
284210,
284211,
},
["Pasiva defensiva general: malla"] = {
284216,
},
["Aura de guardián de Azala"] = {
284229,
},
["Aura de guardián de Liam"] = {
284230,
},
["Escalando"] = {
284235,
},
["Vino de Nomi"] = {
284238,
},
["Arrojar cadáver"] = {
284241,
284242,
284246,
284247,
342787,
},
["Copa de vino"] = {
284243,
345895,
1264653,
},
["Trato de Bwonsamdi"] = {
284245,
288186,
289422,
289424,
289918,
},
["Pulverizadores de pintura verde"] = {
284248,
},
["Invocar a Brynja"] = {
284261,
284413,
286656,
},
["Hoja rebotadora"] = {
284263,
285028,
285047,
285050,
285055,
285056,
285058,
285134,
333861,
},
["Desvío mágico"] = {
284264,
},
["Llevando a bebé Torga"] = {
284265,
},
["Cancelar invocación de Brynja"] = {
284272,
},
["Invocar a Vorrik"] = {
284274,
},
["Contrato: La Séptima Legión"] = {
284275,
284292,
284293,
284294,
},
["Vincular almas"] = {
284276,
284280,
297020,
297021,
1231130,
},
["Contrato: Defensores del Honor"] = {
284277,
284295,
284296,
284297,
},
["Conversación: Bienvenida"] = {
284281,
},
["Invocar segunda mascota"] = {
284284,
287972,
292140,
292142,
414256,
419167,
451888,
},
["Xal'atath, Daga del Imperio Negro"] = {
284289,
},
["Invocar a Sethraliss"] = {
284300,
},
["Latigazo de tormenta"] = {
284302,
284305,
},
["Carga inspiradora"] = {
284308,
286193,
287870,
460033,
},
["Frenesí de rata de Pantoque"] = {
284309,
},
["Sin daño de caída"] = {
284310,
},
["Salva de las mareas"] = {
284316,
},
["Eliminar tormenta"] = {
284317,
},
["Botín de rival siniestro"] = {
284318,
284319,
284320,
284321,
284322,
},
["Botín de duelista siniestro"] = {
284323,
284324,
284325,
284326,
284327,
},
["Botín de élite siniestro"] = {
284328,
},
["Evento de muerte"] = {
284329,
},
["Ceniza + ascuas intensas"] = {
284331,
},
["Carga inspiradora - Fin"] = {
284336,
},
["Invocar a Jani"] = {
284339,
},
["Purificar restos"] = {
284340,
},
["Ojos rojos brillantes"] = {
284344,
},
["Sin tirar"] = {
284348,
},
["Llamar a Brynja"] = {
284351,
286658,
286667,
},
["Levantar a forestal oscura"] = {
284353,
284386,
},
["Minería múrloc"] = {
284355,
284356,
},
["Palabras de Akunda"] = {
284357,
284358,
289052,
289054,
289104,
289106,
289107,
289108,
289109,
289110,
289111,
289112,
289113,
289114,
289115,
289116,
289117,
289118,
289119,
289120,
289121,
289122,
289123,
289124,
289126,
299653,
},
["Tormenta marina"] = {
284360,
284361,
284362,
284365,
284367,
284369,
284370,
},
["Levantar a forestal oscuro"] = {
284364,
284387,
291133,
291135,
},
["Soplo de polvo"] = {
284372,
},
["Presencia de la muerte"] = {
284376,
},
["Sin vida"] = {
284377,
},
["Energizar de Bwonsamdi"] = {
284380,
},
["Caja celeste de guerrera nocturna"] = {
284382,
},
["Tentación del mar"] = {
284383,
289160,
289178,
},
["Tribuna de media luna"] = {
284385,
},
["Canción tentadora"] = {
284404,
284405,
284406,
284410,
284616,
286495,
286496,
},
["Perdición del mar"] = {
284407,
},
["Encantar batería de runas"] = {
284415,
},
["Tierra agostadora"] = {
284424,
424499,
425438,
425451,
},
["Choque de chi"] = {
284434,
},
["Invocar orbe congelado"] = {
284435,
},
["Barril ígneo"] = {
284442,
284759,
},
["Escena de muerte de Vol'jin"] = {
284444,
},
["Recoger almas"] = {
284447,
},
["Teletransporte a Loch Modan"] = {
284452,
},
["Reino de la muerte"] = {
284455,
},
["Tres son multitud"] = {
284456,
},
["Elementos desatados"] = {
284463,
434271,
434272,
434276,
434282,
434287,
434290,
434297,
434305,
434306,
434307,
434308,
434309,
434331,
434332,
434333,
434334,
434335,
434336,
434342,
434343,
434344,
434345,
434346,
434347,
},
["Baliza"] = {
284464,
330889,
},
["Tierra desatada"] = {
284465,
398883,
398941,
},
["Fuego desatado"] = {
284467,
},
["Sello de reprensión"] = {
284469,
},
["Maleficio letal"] = {
284472,
},
["Sentencia: Juicio"] = {
284474,
},
["Vórtice de espíritus"] = {
284475,
284478,
284479,
},
["Liberando cosechadora"] = {
284482,
},
["Castañeta"] = {
284483,
},
["Teletransporte al reino de la muerte"] = {
284486,
},
["Escudo verde"] = {
284487,
},
["Ola de reprensión"] = {
284488,
},
["Desactivar escudo verde"] = {
284491,
},
["Toxina de aceleración de pulso"] = {
284493,
},
["Engendrar a Nugg/Jussho"] = {
284497,
},
["Cosmetic - Void Base"] = {
284499,
},
["Escupetornillos"] = {
284501,
284502,
284503,
292691,
292692,
297952,
},
["Xal Finish"] = {
284504,
},
["Protocolo de reparación"] = {
284507,
286309,
300171,
},
["Desactivar escudo rojo"] = {
284509,
},
["Pulso acelerado"] = {
284519,
318220,
318227,
318266,
318492,
318496,
1266845,
},
["Expulsión de espíritu"] = {
284521,
},
["Veneno de los bosques: notificar al taumaturgo"] = {
284523,
},
["Finalizar Golpe por los flancos"] = {
284526,
},
["Diamante del protector firme"] = {
284527,
},
["Llamada de Fe cegadora"] = {
284528,
},
["Escudo morado"] = {
284532,
},
["Desactivar escudo morado"] = {
284534,
},
["Invocar a fantasma de la reprensión"] = {
284540,
},
["Invocar a fantasma de la ira"] = {
284542,
},
["Invocar a fantasma de la matanza"] = {
284543,
},
["Invocar a fantasma de la ruina"] = {
284544,
284545,
},
["Diamante agotado"] = {
284546,
},
["Baluarte solar"] = {
284547,
284548,
284552,
},
["Escudo amarillo"] = {
284551,
},
["Desactivar escudo amarillo"] = {
284553,
},
["Escudo azul"] = {
284555,
},
["Amatista del Rey de las Sombras"] = {
284558,
},
["Desactivar escudo azul"] = {
284560,
},
["Zafiro de viento de cola"] = {
284567,
286812,
},
["Escudo naranja"] = {
284570,
},
["Desactivar escudo naranja"] = {
284572,
},
["Vientos de cola"] = {
284573,
},
["¡Por Anasterian!"] = {
284579,
},
["Disparo de azerita salvaje"] = {
284589,
289994,
},
["Bombardeo de azerita"] = {
284590,
},
["Renunciar a poder"] = {
284598,
},
["Desencantando con cuidado"] = {
284604,
},
["Levantar espíritu"] = {
284608,
},
["Rubí de animus enfocado"] = {
284611,
},
["Baliza de teletransporte Arcano"] = {
284612,
284617,
284619,
},
["Nativo del reino de la muerte"] = {
284613,
},
["Animus enfocado"] = {
284614,
284624,
},
["Vuelo desde balcón"] = {
284615,
290410,
},
["Restos ruidosos"] = {
284623,
},
["Mano libre"] = {
284626,
},
["Desencantar reliquia Drust"] = {
284627,
285279,
285506,
},
["Xal Leaves Dagger"] = {
284629,
},
["Trazar"] = {
284630,
},
["Colocando tridente"] = {
284634,
},
["Colocando corona"] = {
284635,
},
["Colocando piedra"] = {
284636,
},
["Construyendo un cañón de arpones"] = {
284637,
},
["Llamas de A'lar"] = {
284638,
284639,
284640,
},
["Vaciar océano"] = {
284642,
},
["Topacio de luz solar brillante"] = {
284645,
},
["Daga vacía"] = {
284646,
},
["Invocar a A'lar"] = {
284648,
},
["Invocar a Ash'alah"] = {
284649,
285209,
},
["Enfrentamiento entre naves"] = {
284652,
288147,
289607,
289889,
},
["Sello de purificación"] = {
284662,
284676,
286537,
290448,
290450,
},
["Cólera de Bwonsamdi"] = {
284663,
284666,
284673,
284687,
286672,
},
["Incandescencia"] = {
284664,
385464,
385752,
385816,
456992,
},
["Summon Rideable Ship A Pterrordax"] = {
284665,
},
["Crear cerveza enana"] = {
284667,
},
["Destello de fénix"] = {
284669,
},
["Cancelar invocación de fuego fatuo"] = {
284670,
},
["Salto meteórico"] = {
284686,
284688,
284691,
284715,
293439,
296039,
296047,
296049,
296051,
298307,
},
["Summon Rideable Ship B Pterrordax"] = {
284689,
},
["Endless Tincture of Fractional Power (DNT)"] = {
284696,
},
["Estandarte naga"] = {
284698,
},
["Forma de piedra potenciada"] = {
284699,
284913,
285650,
},
["Controlador de bombardeo"] = {
284714,
284717,
},
["Trampa de fardo de madera dura"] = {
284729,
},
["Hacha dolorosa"] = {
284740,
284781,
290955,
},
["Engendro de sombras"] = {
284743,
284745,
},
["Desbordamiento necrótico"] = {
284748,
284749,
284750,
285252,
},
["Ultramagnetizado"] = {
284753,
},
["Cancel All Summons (DNT)"] = {
284756,
345379,
345380,
350842,
376336,
376337,
377403,
1226349,
1230294,
},
["Taumaturgo: notificación de Nanocombustión"] = {
284758,
},
["Mareas catastróficas"] = {
284760,
288696,
},
["Potenciación de las mareas"] = {
284765,
286563,
288114,
},
["Aggro Convo"] = {
284771,
284777,
284778,
284779,
},
["Tiempo de reutilización de conversación"] = {
284775,
},
["Haz cosmético de Poder crepitante"] = {
284782,
},
["Invocar catapulta"] = {
284783,
},
["Espíritus nostálgicos"] = {
284786,
},
["Altar de las tormentas"] = {
284792,
},
["Truenos en ebullición"] = {
284793,
},
["Brillo tenebroso"] = {
284796,
},
["Cadencia de los deshuesados"] = {
284797,
},
["Sumamente incandescente"] = {
284798,
},
["Derek Proudmoore Revived (DNT)"] = {
284800,
},
["Aura brillante"] = {
284802,
},
["Armadura titánica óptima de protocapas"] = {
284811,
},
["Abandonar MGOD"] = {
284813,
},
["Esmeralda de Raíces terráneas"] = {
284814,
},
["Raíces terráneas"] = {
284817,
},
["Construir lanzaañublo de los Renegados"] = {
284819,
},
["Conversación de muerte"] = {
284821,
284822,
284823,
284824,
},
["Kills Player Convo 01"] = {
284825,
284827,
284832,
284834,
},
["Kills Player Convo 02"] = {
284826,
284828,
284833,
284835,
},
["Escoltando a Sef Iwen"] = {
284829,
},
["Guiño"] = {
284830,
284877,
287557,
},
["Detonación agostadora"] = {
284831,
284846,
289915,
289916,
401525,
401628,
},
["Aura de área de activación"] = {
284842,
},
["Ability Callout Gift of Wind Convo 01"] = {
284847,
},
["Ability Callout Gift of Wind Convo 02"] = {
284848,
},
["Bombardeo de añublo"] = {
284849,
284852,
284853,
284855,
284859,
284861,
284865,
284866,
285048,
285049,
288926,
},
["Ability Callout Gift of Wind Convo 03"] = {
284850,
},
["Toque del fin"] = {
284851,
295479,
},
["Ability Callout Lacerating Claws Convo 01"] = {
284854,
},
["Ability Callout Lacerating Claws Convo 02"] = {
284856,
},
["Ability Callout Lacerating Claws Convo 03"] = {
284857,
},
["Ability Callout Mark of Prey Convo 01"] = {
284862,
},
["Ability Callout Mark of Prey Convo 02"] = {
284863,
},
["Potenciación de las mareas superior"] = {
284864,
},
["Muro de niebla"] = {
284868,
1229233,
},
["Ability Callout Mark of Prey Convo 03"] = {
284869,
},
["Ability Callout Thundering Storm Convo 01"] = {
284870,
},
["Ability Callout Thundering Storm Convo 02"] = {
284872,
},
["Ability Callout Thundering Storm Convo 03"] = {
284878,
},
["Controlador de nave"] = {
284880,
},
["Ópalo de ira desatada"] = {
284881,
},
["Mirada fantasmal"] = {
284884,
},
["Seto autopodante"] = {
284885,
292332,
292333,
292985,
294954,
},
["Anillo del Vacío"] = {
284892,
},
["Larry Rep Dude 1"] = {
284896,
},
["Deep Horde - Rep Dude Reputation 1"] = {
284900,
},
["Avatar de sufrimiento"] = {
284901,
284902,
284909,
},
["Prueba de aura"] = {
284904,
},
["Llevar metal antiguo"] = {
284908,
},
["Paso meteórico"] = {
284914,
284960,
},
["Nazjatar Rep Dude 1 - XP Bar"] = {
284916,
},
["Plaga de sapos"] = {
284917,
284918,
284933,
285041,
291126,
291127,
291128,
291129,
291130,
},
["Reclamar avanzada"] = {
284919,
284920,
284921,
284922,
284923,
284924,
284925,
284926,
284927,
284928,
284929,
284930,
284932,
},
["Sufrimiento masivo"] = {
284935,
284936,
284939,
},
["Lamento de codicia"] = {
284941,
284942,
},
["Prisión de la celadora"] = {
284946,
284947,
284948,
284949,
315383,
},
["Guja de Maiev"] = {
284951,
284952,
284956,
},
["Loro muerto"] = {
284954,
},
["Llevar metal fundido"] = {
284955,
},
["Poner fin al sufrimiento"] = {
284957,
},
["Abandonar las sombras"] = {
284962,
284963,
},
["Vol'jin escoltado"] = {
284964,
},
["Teletransporte al elevador"] = {
284967,
},
["Nivel aumentado: entrenamiento completado"] = {
284974,
285067,
},
["Poner a Laminaria en posición"] = {
284993,
},
["Polvo de zombi"] = {
284994,
284995,
292269,
},
["Larry Rep Dude 1 Is Near"] = {
284996,
},
["Puños cubiertos de algas"] = {
284997,
285378,
},
["¡Forjar!"] = {
284999,
285001,
},
["Cubierto de algas"] = {
285000,
285002,
},
["Tótem de polvo de zombi"] = {
285003,
},
["Recorriendo recuerdos"] = {
285004,
},
["Baba de sapo venenoso"] = {
285010,
},
["Enviar señal a Nathanos"] = {
285012,
285013,
},
["Lluvia de monedas"] = {
285014,
285027,
285046,
405493,
405616,
405617,
},
["Ira de las profundidades"] = {
285017,
285040,
285064,
285070,
285071,
285072,
288061,
288109,
288113,
288115,
},
["Larry Rep Dude 2"] = {
285035,
},
["Larry Rep Dude 2 Is Near"] = {
285036,
},
["Toxina de sapo"] = {
285044,
},
["Crear mena de plata de tormenta sin santificar"] = {
285051,
},
["Bengala SOS"] = {
285052,
},
["¡Silencio, mortal!"] = {
285057,
},
["Alucinado"] = {
285059,
},
["Obsequio de N'Zoth"] = {
285061,
295689,
313334,
313609,
},
["Obsequio otorgado"] = {
285062,
},
["Nazjatar Rep Dude 2 - XP Bar"] = {
285065,
},
["Poza de marea helada"] = {
285075,
},
["Mantener invocación de Brann"] = {
285076,
},
["Calzones de mar profundo mejorados"] = {
285077,
},
["Guantes de mar profundo mejorados"] = {
285078,
},
["Botas de brumascama mejoradas"] = {
285079,
},
["Grebas de brumascama mejoradas"] = {
285080,
},
["Faja de tormentacero mejorada"] = {
285081,
},
["Musleras de tormentacero mejoradas"] = {
285082,
},
["Botas de tempestad mejoradas"] = {
285083,
},
["Leotardos de tempestad mejorados"] = {
285084,
},
["Calzones de mar profundo reforzados"] = {
285085,
},
["Guantes de mar profundo reforzados"] = {
285086,
},
["Botas de brumascama reforzadas"] = {
285087,
},
["Grebas de brumascama reforzadas"] = {
285088,
},
["Faja de tormentacero reforzada"] = {
285089,
},
["Musleras de tormentacero reforzadas"] = {
285090,
},
["Botas de tempestad reforzadas"] = {
285091,
},
["Leotardos de tempestad reforzados"] = {
285092,
},
["Calzones de mar profundo templados"] = {
285093,
},
["Guantes de mar profundo templados"] = {
285094,
},
["Botas de brumascama templadas"] = {
285095,
},
["Grebas de brumascama templadas"] = {
285096,
},
["Faja de tormentacero templada"] = {
285097,
},
["Musleras de tormentacero templadas"] = {
285098,
},
["Botas de tempestad templadas"] = {
285099,
},
["Leotardos de tempestad templados"] = {
285100,
},
["Negrura de tinta - Reinicio"] = {
285137,
},
["GreenReset"] = {
285138,
},
["Lanzaenemigos"] = {
285150,
285152,
285153,
},
["Gran sala"] = {
285159,
},
["Bastión"] = {
285160,
},
["Fortaleza"] = {
285161,
316605,
},
["Objetivo completado - Tiragarde"] = {
285170,
},
["Choca esos huesos"] = {
285171,
473248,
},
["Olvido desgarrador"] = {
285180,
285185,
285210,
285214,
285225,
285226,
},
["Marcar a Sira"] = {
285188,
286729,
},
["Marcar a Nathanos"] = {
285189,
285245,
},
["Hojas serradas desmontables"] = {
285191,
},
["Marchitamiento letal"] = {
285195,
289926,
},
["Lanzar zarza enredada"] = {
285198,
285218,
285219,
285220,
285870,
286148,
286149,
286172,
286571,
289329,
},
["Colocaminas"] = {
285199,
},
["Estallido de escopeta"] = {
285204,
290083,
},
["Poder de un jefe"] = {
285208,
285216,
},
["Invocar a Lyana"] = {
285211,
285238,
285262,
285337,
285338,
285935,
285936,
},
["Montar en Ash'alah"] = {
285217,
},
["Alma recogida"] = {
285222,
},
["Sifón de alma"] = {
285227,
320468,
},
["Embate hendiente"] = {
285250,
},
["Invocar a elemental de marea"] = {
285257,
},
["Sosteniendo cabeza de orco"] = {
285260,
},
["Obsequio quitado"] = {
285278,
297664,
},
["Olas abrasadoras"] = {
285280,
285281,
},
["Mochila de escapatoria de Gallywix"] = {
285283,
285284,
285286,
285287,
285288,
285289,
},
["Mareas heladas"] = {
285292,
285302,
285305,
},
["Activando DPG"] = {
285293,
285294,
285312,
285313,
285314,
286180,
286181,
286182,
286183,
286184,
286185,
},
["Iluminar el camino"] = {
285295,
285486,
285937,
452895,
452903,
452905,
460269,
},
["Lugar vil"] = {
285298,
},
["Confrontación con Bwonsamdi"] = {
285300,
291583,
},
["Ejército de Rakera"] = {
285309,
},
["Sudario de susurros"] = {
285310,
292590,
292594,
},
["Tormenta electrificante"] = {
285319,
285321,
285322,
},
["Exhumando restos"] = {
285327,
},
["Regeneración antinatural"] = {
285333,
},
["Voladores Zandalari"] = {
285336,
},
["Niebla misteriosa"] = {
285341,
},
["Estela energizante"] = {
285342,
285348,
},
["Poción humanizadora"] = {
285343,
285429,
287431,
290426,
290429,
290685,
},
["Colocar mina"] = {
285344,
285351,
},
["Ojos enloquecedores de N'Zoth"] = {
285345,
285932,
285951,
286110,
295737,
},
["Peste de fuego"] = {
285346,
285347,
285349,
285355,
290212,
},
["Aullido de la tormenta"] = {
285350,
285426,
287144,
},
["Disparar mina"] = {
285356,
},
["Entusiasta de las camisetas"] = {
285357,
},
["Ayuda de Talanji"] = {
285358,
285365,
},
["Mirada perforadora de N'Zoth"] = {
285359,
285367,
},
["Cénit de la Dama Blanca"] = {
285360,
},
["Piedra de hogar de anciano lunar"] = {
285362,
},
["Talanji y Baine"] = {
285364,
287935,
},
["White-out"] = {
285369,
},
["Ojos de N'Zoth"] = {
285376,
},
["Mina de C0MB473"] = {
285377,
1215039,
1215072,
1216431,
1216432,
1216433,
},
["Cólera primigenia"] = {
285381,
468881,
},
["Cubierta de algas"] = {
285382,
},
["Retirar a Baine y Talanji"] = {
285387,
},
["Conductos de reactor"] = {
285388,
285468,
318587,
1216282,
1216286,
1216397,
1216402,
},
["Cancelar a Baine y Talanji"] = {
285389,
},
["Campo electromagnético"] = {
285391,
285888,
291142,
291143,
291144,
291145,
303430,
303433,
303436,
},
["Confronta a la Val'kyr"] = {
285392,
285395,
},
["Cancelar a Vol'jin"] = {
285396,
},
["Cadena de vudú"] = {
285397,
285401,
},
["Vientos aceleradores"] = {
285945,
},
["Detener aprovechar debilidad de Esfera de olvido"] = {
285398,
285399,
},
["Puerta de la muerte de Bwondsamdi"] = {
285421,
285422,
285439,
285480,
},
["Piedra de hogar adorable de Pies Rápidos"] = {
285424,
},
["Invocar resto energizado"] = {
285425,
},
["Fuego de la niebla"] = {
285428,
},
["Solo monje heroico"] = {
285430,
},
["Hurgar en la herida"] = {
285436,
},
["Cañón de llamas \"oculto\""] = {
285437,
285440,
285443,
294977,
},
["Luz estelar petrificadora"] = {
285441,
285442,
},
["Obsequio de N'Zoth: oscuridad"] = {
285446,
285453,
285457,
285461,
285462,
285465,
285467,
},
["Descombo-BUM-lador"] = {
285454,
285460,
},
["Anillo de hielo"] = {
285459,
287198,
287199,
288213,
290036,
305501,
},
["Sacudida atronadora"] = {
285469,
285470,
},
["Corriente helada"] = {
285471,
285472,
},
["Lanzacamisetas"] = {
285473,
285474,
},
["Oleada de kaja'mita"] = {
285475,
285476,
},
["Sacudida enervante"] = {
285478,
},
["Ferocidad de los skrog"] = {
285482,
285483,
},
["Listo para usar el farol"] = {
285487,
285938,
},
["Raíces engullidoras"] = {
285488,
285613,
286416,
286499,
286776,
},
["Poderío de los Faucenegra"] = {
285489,
285490,
},
["Confrontación con el Rey Exánime"] = {
285491,
285492,
287930,
},
["Iniciar siguiente misión"] = {
285493,
286592,
287178,
},
["Tocado por la luna"] = {
285495,
285496,
},
["Orgullo Gurubashi"] = {
285499,
285500,
},
["Barril de munición"] = {
285507,
285508,
285566,
292899,
292900,
},
["Correa de abominación"] = {
285510,
},
["Manejando una balista"] = {
285511,
1234739,
1237386,
1238884,
1238885,
},
["Inicio de \"En plena noche\""] = {
285517,
},
["Tiempo de reutilización de texto de \"En plena noche\""] = {
285518,
},
["Disfraz de cabeza de dragón azul"] = {
285519,
},
["Disfraz de cabeza de dragón verde"] = {
285520,
},
["Disfraz de cuerpo de dragón azul"] = {
285521,
},
["Disfraz de cuerpo de dragón verde"] = {
285522,
},
["Disfraz de cola de dragón azul"] = {
285523,
},
["Disfraz de cola de dragón verde"] = {
285524,
},
["Runa vantus: Campeona de la Luz"] = {
285535,
285553,
},
["Runa vantus: Grong"] = {
285536,
285554,
},
["Runa vantus: Maestros Fuego de Jade"] = {
285537,
285555,
289195,
289196,
},
["Runa vantus: Opulencia"] = {
285538,
285556,
},
["Runa vantus: Cónclave de los Elegidos"] = {
285539,
285557,
},
["Runa vantus: rey Rastakhan"] = {
285540,
285558,
},
["Runa vantus: manitas mayor Mekkatorque"] = {
285541,
285559,
},
["Runa vantus: Bloqueo de la tormenta"] = {
285542,
285560,
},
["Runa vantus: lady Jaina Valiente"] = {
285543,
285561,
},
["Terror inescrutable"] = {
285562,
285713,
},
["Bilis corrosiva"] = {
285565,
388349,
460976,
470612,
1292185,
},
["Mur"] = {
285568,
286187,
},
["Disparo fulminante"] = {
285570,
285866,
},
["Inicio de \"Noche mortal\""] = {
285571,
},
["Descarga de sepultura"] = {
285572,
288693,
},
["Dibujar contorno de enemigos"] = {
285573,
285574,
},
["Patada de golpe ascendente"] = {
285579,
},
["Teletransportarse a Cámara del Tesoro Zandalari"] = {
285580,
},
["Brinco heroico"] = {
285581,
},
["Escudo de varón vargul"] = {
285589,
},
["Sello de Bwonsamdi"] = {
285590,
285592,
286664,
286669,
286671,
286695,
291156,
},
["Runa vantus: Batalla de Dazar'alor"] = {
285591,
285639,
285640,
285641,
},
["Sigilo de trampa para fantasmas"] = {
285593,
},
["Despertar oscuro"] = {
285599,
285807,
286784,
453271,
},
["Invis uno mismo"] = {
285601,
},
["Atadura sombría"] = {
285603,
285604,
285605,
285618,
285635,
285636,
286493,
286494,
286517,
},
["Agrandado"] = {
285622,
285841,
285999,
286179,
286230,
287425,
287430,
307391,
309455,
314785,
},
["Ritual Val'kyr"] = {
285625,
},
["Defendiendo el ritual Val'kyr"] = {
285626,
285627,
},
["Acechando"] = {
285632,
417023,
},
["Cancelar el ritual Val'kyr"] = {
285633,
},
["Zarpa del tigre"] = {
285634,
},
["Obsequio de N'Zoth: histeria"] = {
285638,
285642,
},
["Chirrido de batalla"] = {
285643,
},
["Máscara tiki encantada"] = {
285644,
},
["Espíritus de Xuen"] = {
285645,
285647,
286497,
287015,
287016,
},
["Tormento insaciable"] = {
285652,
295609,
},
["Alimentarse de los indignos"] = {
285653,
285676,
},
["Detonación de relámpagos"] = {
285654,
},
["Eliminar amenaza del otro barco"] = {
285656,
},
["Núcleo del Engorilador"] = {
285658,
285659,
285661,
},
["Descargar núcleo del Engorilador"] = {
285660,
},
["Sierra podadora"] = {
285673,
},
["Quizla Sitting On Post (Goblin Female)"] = {
285675,
},
["Purgando oscuridad"] = {
285677,
},
["Tiburón cubredaga joven"] = {
285678,
},
["¡Subiendo la temperatura!"] = {
285682,
},
["Dar patada a tiburón"] = {
285684,
},
["Obsequio de N'Zoth: locura"] = {
285685,
},
["Ácido explosivo"] = {
285691,
},
["Matriz de invisibilidad estática"] = {
285693,
285731,
},
["Hechizos de bombardero de ácido"] = {
285695,
},
["Cebo de arenque escarlata"] = {
285706,
285895,
},
["Efecto de Completamente congelado"] = {
285709,
},
["Fragmento de Vesara"] = {
285724,
285729,
285730,
287498,
},
["Eclipse abrasador"] = {
285738,
285812,
},
["Activar pedestal"] = {
285744,
},
["Talanji: desmontar"] = {
285749,
},
["El Terror de Costa Oscura"] = {
285752,
314557,
},
["Huida de Tol Dagor"] = {
285755,
290221,
},
["Igualdad"] = {
285758,
},
["Guja de la celadora"] = {
285765,
285766,
285791,
285794,
287048,
},
["Advertir a jugadores de Eliminar sello (Reprensión) - Frida"] = {
285768,
},
["Advertir a jugadores de Eliminar sello (Juicio) - Frida"] = {
285769,
},
["Warn Players of Blinding Faith"] = {
285771,
},
["Invocar a Usha Ojo de Gubia"] = {
285772,
285778,
},
["Transformándose en Valiente"] = {
285783,
285796,
286083,
},
["Rastreador goblin"] = {
285784,
},
["Detección de Escuadrón Gob"] = {
285786,
285787,
285788,
285789,
},
["Órdenes de ataque"] = {
285790,
},
["Control de velocidad de agua"] = {
285797,
},
["Mataavatares"] = {
285798,
},
["Extractor de azerita"] = {
285806,
285848,
},
["Atizador goblin"] = {
285809,
285824,
},
["Revelando"] = {
285810,
},
["Desplegar extractor"] = {
285811,
285850,
},
["Llamar a guardián imperecedero"] = {
285820,
286165,
},
["Extraer azerita"] = {
285836,
285837,
285856,
460945,
460946,
},
["Moral del líder"] = {
285838,
},
["Tarántula de Crestagrana"] = {
285843,
},
["Empezar con salto"] = {
285845,
},
["Guardias cerca"] = {
285847,
285849,
285851,
285852,
285872,
},
["Extrayendo azerita"] = {
285854,
},
["Patada debilitadora"] = {
285855,
286486,
},
["Patada alta"] = {
285857,
},
["Colocar a Xal'atath"] = {
285862,
},
["Gruta de Grong"] = {
285863,
},
["Montar en MEMOM"] = {
285864,
285865,
285914,
288468,
288471,
288476,
288583,
288584,
288585,
288586,
288591,
},
["Grong está cerca"] = {
285876,
},
["Borrón mental"] = {
285878,
285879,
286706,
286708,
287931,
},
["Mejora de puesto de avanzada"] = {
285881,
285962,
286355,
286412,
286668,
286756,
},
["Somanta salvaje"] = {
285893,
285894,
289489,
},
["Xal'atath alimentada"] = {
285896,
},
["Runa vantus: La Cábala Infatigable"] = {
285897,
285900,
},
["Runa vantus: Uu'nat, Presagista del Vacío"] = {
285898,
285901,
},
["Runa vantus: Crisol de Tormentas"] = {
285902,
285925,
285926,
285927,
},
["Plataforma de teletransporte"] = {
285905,
286160,
286162,
286200,
397264,
1213592,
1213609,
},
["Bendición de la Guerrera Nocturna"] = {
285907,
290834,
},
["Actitud agotada"] = {
285920,
285922,
},
["Bala con efecto"] = {
285921,
},
["Bandera-marcador"] = {
285955,
285956,
},
["Directo, sin persecución"] = {
285958,
285959,
290186,
},
["Invocar a Grong"] = {
285960,
287170,
},
["Vitalidad refrescante"] = {
285966,
},
["Ejército Zandalari"] = {
285970,
},
["Corteza destrozada"] = {
285971,
},
["Disparos múltiples de cañón arrasador"] = {
285972,
},
["Grong"] = {
285990,
286216,
286365,
},
["Espíritus de oro"] = {
285995,
},
["Mejora de puesto de avanzada: Ruinas de Zul'jan"] = {
286005,
},
["¡Pégame!"] = {
286023,
286553,
287398,
287406,
290477,
295586,
296337,
},
["Canalizar oro"] = {
286026,
},
["Piedra de hogar de jardinero noble"] = {
286031,
},
["Oro explosivo"] = {
286033,
286035,
286038,
286039,
},
["Ráfaga de oro"] = {
286040,
},
["Festín sanguinario"] = {
286050,
287108,
287110,
287112,
},
["Hiperpotencia"] = {
286051,
},
["Una cantidad de daño dolorosa"] = {
286059,
},
["Dejar de ser Valiente"] = {
286078,
286151,
},
["Vínculo de la nubecilla de maná: Gnomeregan"] = {
286079,
},
["Entrar a Tol Dagor"] = {
286080,
289923,
},
["Invocar a Umbric"] = {
286093,
},
["Esperando"] = {
286102,
286129,
289603,
299579,
299582,
299675,
302680,
308559,
310814,
310843,
310844,
312032,
312033,
312035,
410543,
418803,
431816,
442811,
446913,
446915,
449822,
449832,
449913,
451458,
1220847,
1252862,
},
["¡Manipulando!"] = {
286105,
},
["Purgar la sombra"] = {
286119,
},
["Sombras replicantes"] = {
286121,
286130,
286131,
286175,
382506,
},
["Fin de barrera"] = {
286132,
},
["Hechizo de aparición de barrera"] = {
286133,
286137,
287759,
},
["Tirada de bonus de campo de batalla"] = {
286134,
},
["Transformación posible"] = {
286136,
290258,
},
["Actualizar facultades"] = {
286141,
},
["Toque de N'Zoth"] = {
286146,
},
["Can See Marker"] = {
286150,
},
["Llave de tuerca naranja"] = {
286152,
},
["Estandarte de los Filibusteros Velaniebla"] = {
286177,
},
["Calibrando"] = {
286178,
440722,
440726,
440727,
458102,
1232058,
1232059,
1232060,
},
["Pollo púrpura"] = {
286192,
},
["Mega aturdimiento"] = {
286194,
},
["Frenesí Velaniebla"] = {
286196,
},
["Aura de estandarte"] = {
286197,
},
["Espíritu flotante"] = {
286202,
},
["Muelle verde"] = {
286215,
},
["Tornillo amarillo"] = {
286219,
},
["Montando en caravana"] = {
286224,
},
["Engranaje azul"] = {
286226,
},
["Decreto de la Luz"] = {
286229,
286231,
286232,
395605,
},
["Trampa para fantasmas activada"] = {
286236,
},
["Esperando: No se recomienda"] = {
286251,
},
["Esperando: Anotado"] = {
286254,
},
["Teletransporte a: Sagrario de Sef Iwen"] = {
286255,
},
["Filibustero Velaniebla por un día"] = {
286257,
},
["Invocar a filibustero Velaniebla"] = {
286258,
},
["Capitán Pastas"] = {
286268,
},
["Capa desgastada"] = {
286277,
},
["Echar raíces"] = {
286278,
},
["Tromba Velaniebla"] = {
286280,
},
["Muy dañado"] = {
286289,
},
["Guardian Health Tracker"] = {
286291,
},
["Salva de cohetes"] = {
286295,
},
["Golpe convincente"] = {
286305,
},
["Sylvanas se marcha"] = {
286308,
},
["Montado en un prototipo de bombardero"] = {
286323,
},
["Invocar a guardia de fuego"] = {
286325,
286359,
},
["Piedra de hogar de tragafuegos"] = {
286331,
},
["Haciendo señales a cañoneros"] = {
286332,
},
["Salvaguarda de Gladiador"] = {
286341,
286342,
288756,
293809,
},
["Maldición de Gladiador"] = {
286348,
286349,
294127,
302144,
305105,
305106,
305108,
305109,
305249,
305251,
305252,
358259,
360090,
363715,
},
["Esperando: Ya basta por ahora"] = {
286352,
},
["Piedra de hogar de juerguista de la Fiesta de la Cerveza"] = {
286353,
},
["Llamada desde el Vacío"] = {
286371,
287124,
},
["Escalofrío de muerte"] = {
286373,
357278,
357279,
357282,
357283,
},
["Salto con lanza"] = {
286377,
286386,
286389,
286391,
},
["Pastel de miel"] = {
286381,
},
["Poder empíreo"] = {
286390,
286392,
286393,
326732,
326733,
},
["Invocar cosechador"] = {
286398,
},
["Zarza enredada"] = {
286404,
},
["En manos del cosechador"] = {
286406,
},
["Jaina con un 70% de salud"] = {
286411,
287968,
},
["Marcar mortero"] = {
286413,
},
["Cancelar fase personal"] = {
286419,
286456,
},
["Grupo de abordaje de estribor"] = {
286421,
},
["Dispersión de espíritu"] = {
286430,
},
["Núcleo necrótico"] = {
286431,
286433,
286434,
},
["Descargar núcleo necrótico"] = {
286435,
},
["Tormenta de jade giratoria"] = {
286436,
286439,
},
["Portal para mascotas interdimensional"] = {
286438,
},
["Océano"] = {
286442,
286444,
},
["Combo necrótico"] = {
286450,
289568,
},
["Neutralizabot"] = {
286455,
},
["Reacción: Océano"] = {
286457,
},
["Reacción: Tormenta"] = {
286458,
},
["Reacción: Vacío"] = {
286459,
},
["Conversación: ¡Abortar!"] = {
286460,
},
["Energizar robot"] = {
286462,
286463,
286720,
286722,
},
["Desplegar generadores de escudo"] = {
286465,
},
["Engendrar grupo de abordaje derecho"] = {
286470,
},
["Mecántula"] = {
286472,
286478,
286514,
},
["Golpe energizado"] = {
286473,
},
["Botón correcto presionado"] = {
286479,
},
["Descarga antialteraciones"] = {
286480,
286516,
},
["Vástago de truenagarto"] = {
286482,
},
["Vástago de Pa'ku"] = {
286483,
},
["Engendro de Krag'wa"] = {
286484,
},
["Conversación: Ya basta por ahora"] = {
286485,
},
["Espíritus armoniosos"] = {
286487,
286488,
},
["Llamarada trepadora"] = {
286501,
},
["Invocar disparo de cañón"] = {
286506,
},
["Aluvión con hacha dolorosa"] = {
286509,
},
["Misión aceptada"] = {
286515,
},
["Teletransporte a: Mekkatorque"] = {
286519,
},
["Fase de asesinato del Fuerte Daelin"] = {
286522,
},
["Disparando cañón"] = {
286527,
},
["Inteligencia"] = {
286533,
},
["Invocar a la Camarera Negra"] = {
286542,
286555,
},
["Invocar alma de sacerdote de las mareas"] = {
286544,
},
["Invocar alma de sacerdotisa de las mareas"] = {
286545,
},
["Mordisco tajante"] = {
286546,
},
["Transmutar: hierbas en anclas"] = {
286547,
},
["Embozo de marea"] = {
286558,
},
["Agrandando"] = {
286559,
},
["Céfiro de Talanji"] = {
286564,
286566,
},
["Destierro de Talanji"] = {
286568,
},
["Música de la Garganta Grito de Guerra de la Horda"] = {
286572,
},
["Nada personal"] = {
286573,
286579,
286581,
289467,
},
["Curiana mecánica"] = {
286574,
},
["Música de la Garganta Grito de Guerra de la Alianza"] = {
286575,
},
["Rata paria"] = {
286576,
},
["Perroalarma"] = {
286582,
},
["¡Huida desesperada!"] = {
286583,
},
["Música de preparación"] = {
286584,
},
["Danza de Chi-Ji"] = {
286585,
286586,
286587,
325201,
325202,
438439,
438443,
},
["Bendición de la Camarera"] = {
286589,
},
["Sujetar lanza"] = {
286590,
},
["Carga de gigavoltios"] = {
286597,
286646,
287757,
},
["Hacer señas a los pilotos de girocóptero"] = {
286599,
},
["Marejada torrencial"] = {
286606,
286618,
286619,
286626,
286627,
286629,
286633,
287571,
},
["Disolución sanguinaria"] = {
286630,
},
["Reconstrucción sanguinaria"] = {
286631,
},
["Canalización de portal de El Exodar"] = {
286636,
},
["Reliquias de poder"] = {
286638,
286639,
286642,
286643,
},
["Invocación sanguinaria"] = {
286644,
},
["Termodegradación sanguinaria"] = {
286647,
},
["Cromatografía sanguinaria"] = {
286649,
},
["Recalibración sanguinaria"] = {
286651,
},
["Cambio de piel sanguinario"] = {
286652,
},
["Alteración sanguinaria"] = {
286654,
},
["Expulsión sanguinaria"] = {
286665,
},
["Invocación de Elune"] = {
286687,
286691,
},
["Invocar conejito centinela"] = {
286697,
286707,
},
["Mirada de Bwonsamdi"] = {
286699,
},
["Engendrar núcleo de energía"] = {
286702,
286712,
},
["Omnicanalización de Naturaleza"] = {
286705,
},
["Canalización de portal de Pandaria"] = {
286709,
},
["Delevitador X-52"] = {
286710,
286711,
286713,
},
["Rubí visual"] = {
286715,
},
["Ópalo visual"] = {
286716,
},
["Aura de control de desaparición de la Camarera"] = {
286718,
},
["Esmeralda visual"] = {
286721,
},
["Topacio visual"] = {
286723,
},
["Espíritu alzado"] = {
286724,
},
["Ficha simulada de fase de Mekkatorque"] = {
286728,
},
["Humo negro y fuego"] = {
286730,
},
["Ataque falso"] = {
286734,
},
["Protocolo antialteraciones"] = {
286735,
},
["Furia de las ascuas"] = {
286737,
},
["Viajar a la costa"] = {
286738,
},
["Bendición de la Orden de Ascuas"] = {
286739,
},
["Machaque necrótico"] = {
286742,
},
["Canalización de luna"] = {
286743,
},
["Marcar prueba de efecto de golpe en el blanco"] = {
286745,
},
["Marcar prueba de efecto de golpe en el blanco (resistente a latidos)"] = {
286746,
},
["Cólera de la Guerrera Nocturna"] = {
286777,
289156,
289157,
289159,
},
["Liberándote"] = {
286778,
},
["Perdición enfocada"] = {
286779,
},
["Ladrido aterrador"] = {
286780,
},
["Lanzamiento de caja periódico"] = {
286781,
},
["Dar orden a Bwefya"] = {
286782,
},
["Munición de azerita"] = {
286783,
286800,
286801,
286890,
286918,
},
["Minitanque araña"] = {
286790,
},
["Filo contagiado"] = {
286802,
286803,
286805,
},
["Sanación de Zarpamarrón"] = {
286804,
},
["Hacer cola para Talloscuro"] = {
286808,
},
["Hacer cola para Guardianes Atormentados"] = {
286813,
},
["Hacer cola para Falla de Aln"] = {
286814,
},
["Hacer cola para Acueductos Arqueados"] = {
286815,
},
["Hacer cola para Athenaeum Real"] = {
286816,
},
["Hacer cola para Aguja de la Noche"] = {
286817,
},
["Hacer cola para Auge del Traidor"] = {
286818,
},
["Hacer cola para Prueba del Valor"] = {
286819,
},
["Hacer cola para las Puertas del Infierno"] = {
286820,
},
["Hacer cola para Cámaras de los Lamentos"] = {
286822,
},
["Hacer cola para Cámara del Avatar"] = {
286823,
},
["Hacer cola para Caída del Impostor"] = {
286824,
},
["Hacer cola para Brecha de la Luz"] = {
286826,
},
["Hacer cola para Descenso Prohibido"] = {
286827,
},
["Hacer cola para Fin de la Esperanza"] = {
286828,
},
["Hacer cola para Trono del Panteón"] = {
286829,
},
["Cadenas infernales"] = {
286832,
286834,
286835,
286836,
286954,
286978,
286979,
287142,
290813,
290814,
},
["Ánima de mimbre"] = {
286837,
},
["Conversación: Quejas"] = {
286839,
},
["Pulso resonante"] = {
286840,
},
["Ráfaga resonante"] = {
286842,
286843,
1237117,
1237125,
},
["Enfoque resonante"] = {
286844,
286848,
374543,
1237122,
1237123,
},
["Potenciando cetro"] = {
286849,
},
["Hacer cola para la batalla por Costa Oscura"] = {
286850,
},
["Viajar a Costa Oscura"] = {
286852,
},
["Interactuar (invocar Buen viaje 6000)"] = {
286853,
286891,
},
["Portal: Puerto de Zandalar"] = {
286854,
},
["Cohete goblin - Jugador (revertir lanzamiento)"] = {
286858,
},
["Cancelar conversación: Quejas"] = {
286859,
},
["Vuelta en cohete"] = {
286860,
},
["Cascada resonante"] = {
286861,
286862,
286888,
},
["Lanzamiento de bombardero"] = {
286863,
},
["Lentes bifocales biónicas sobrecargadas"] = {
286864,
},
["Lentes bifocales biónicas 4N1-M4-D4S"] = {
286865,
},
["Lentes bifocales biónicas 4N1-M4-D4S cargadas"] = {
286866,
},
["Gafas entrelazadas sobrecargadas"] = {
286867,
},
["Gafas entrelazadas 4N1-M4-D4S"] = {
286868,
},
["Gafas entrelazadas 4N1-M4-D4S cargadas"] = {
286869,
},
["Óptica ortogonal sobrecargada"] = {
286870,
},
["Óptica ortogonal 4N1-M4-D4"] = {
286871,
},
["Óptica ortogonal 4N1-M4-D4 cargada"] = {
286872,
},
["Lentes sintéticas sobrecargadas"] = {
286873,
},
["Lentes sintéticas 4N1-M4-D4S"] = {
286874,
},
["Lentes sintéticas 4N1-M4-D4S cargadas"] = {
286875,
},
["Cañoneo"] = {
286876,
286885,
286892,
},
["Forzar reacción: Bancal de los Elegidos."] = {
286879,
},
["Vial de llamas"] = {
286898,
401470,
401471,
},
["Enfoque elemental"] = {
286899,
395694,
},
["Escudo resonante"] = {
286900,
},
["Contragolpe resonante"] = {
286901,
},
["Géiser volátil"] = {
286902,
286903,
},
["Activar arma"] = {
286908,
},
["Omnicanalización de Vacío"] = {
286909,
286910,
},
["Cepo volátil"] = {
286911,
},
["Interactuar (invocar bombardero experimental de Pozzik)"] = {
286912,
287186,
},
["Piedra de alquimista de marea"] = {
286921,
},
["Piedra de alquimista animada"] = {
286922,
},
["Piedra de alquimista eterna"] = {
286923,
},
["Capitán Hartford"] = {
286924,
},
["Bombardero de Pozzik - Jugador (revertir lanzamiento)"] = {
286925,
},
["Montar en bombardero de Pozzik"] = {
286926,
},
["Dominar elemental"] = {
286927,
290658,
},
["Poco común"] = {
286928,
396396,
},
["Vuelo de pterrordáctilo a punto de ID"] = {
286929,
},
["Recuerdo perdido"] = {
286930,
286937,
286939,
286941,
287003,
},
["Élite poco común"] = {
286931,
},
["Advertir a jugadores de Eliminar sello (Reprensión) - Ra'wani"] = {
286934,
},
["Advertir a jugadores de Eliminar sello (Juicio) - Ra'wani"] = {
286935,
},
["Deflagración mediana"] = {
286942,
},
["Letargo entrópico"] = {
286944,
},
["Legado de los Barbabronce"] = {
286946,
290845,
},
["Legado de los sin'dorei"] = {
286948,
290839,
},
["Trueno tectónico"] = {
286949,
286967,
286976,
},
["Teletransporte a portaaviones"] = {
286952,
},
["Púas de pluma"] = {
286953,
290480,
},
["Múrloc titánico"] = {
286955,
},
["Regeneración elemental"] = {
286956,
},
["Teletransporte a Costa Oscura"] = {
286957,
286958,
286959,
286960,
286961,
286962,
433020,
},
["Con piloto automático"] = {
286964,
313079,
},
["Controlar elemental de agua"] = {
286970,
},
["Explosión de vendaval"] = {
286973,
306289,
307041,
307047,
310205,
323777,
1259804,
},
["Ascuas abrasadoras"] = {
286987,
286988,
},
["Ascua desatada"] = {
286989,
},
["Puño de marea"] = {
286997,
296546,
296566,
},
["Efectos visuales de bombardero de Pozzik"] = {
287002,
},
["¡Éxito!"] = {
287004,
},
["¡Fracaso!"] = {
287005,
},
["Lanzamiento de bomba"] = {
287021,
},
["Contrabandista"] = {
287028,
287113,
},
["Barrido de monedas"] = {
287037,
405491,
},
["Guiar al Vacío"] = {
287050,
},
["Clima de Tempestion"] = {
287051,
},
["Redescombobulador"] = {
287052,
},
["Furia de Xuen"] = {
287055,
287062,
287063,
396166,
396167,
396168,
440833,
440837,
},
["Alteración de fase"] = {
287056,
291604,
292143,
292496,
303037,
305177,
305178,
305410,
305411,
306300,
306632,
309818,
313648,
317939,
321775,
350756,
413095,
1275542,
1275543,
},
["Invocación siniestra"] = {
287059,
287060,
},
["Montar en Grong"] = {
287061,
287393,
287394,
287395,
287396,
287397,
},
["Partida de Tol Dagor"] = {
287065,
1216229,
1217895,
},
["Acopio de poder"] = {
287070,
},
["Oro líquido"] = {
287072,
287073,
1218152,
1218155,
1218156,
1303396,
1303397,
1303399,
},
["Orden de Xal'atath"] = {
287076,
},
["Miembro de la brigada ciudadana"] = {
287079,
},
["Silbato de la brigada ciudadana"] = {
287080,
},
["Fisura congelada"] = {
287082,
287083,
287084,
},
["Colocando madera"] = {
287085,
},
["Búsqueda periódica de trampa para fantasmas"] = {
287086,
},
["Colocando seda"] = {
287088,
},
["Colocando batería de runas"] = {
287089,
},
["Controlar bestia de batalla"] = {
287090,
287091,
305069,
},
["Inspirando a fuego fatuo"] = {
287092,
},
["Consecuencias atroces"] = {
287093,
287097,
},
["Red de cazador"] = {
287094,
},
["Domesticar oso"] = {
287095,
},
["Generador de agujeros de gusano"] = {
287098,
287226,
287952,
288232,
},
["Ataduras cardíacas"] = {
287104,
287105,
287106,
},
["Siega aterradora"] = {
287109,
287116,
287147,
},
["Teletransporte mal calculado"] = {
287114,
},
["Reparaciones de emergencia"] = {
287118,
291077,
305129,
362308,
432837,
1218295,
},
["Convicción honrada"] = {
287126,
},
["Pidiendo refuerzos"] = {
287133,
332076,
},
["Escafandra prestada"] = {
287137,
356076,
},
["Combate mortal"] = {
287143,
},
["Derecho a salvoconducto"] = {
287146,
},
["Prototipo de pistola de bombardero"] = {
287150,
287152,
287157,
287164,
287204,
287207,
288830,
438302,
438441,
},
["Pilotar submarino"] = {
287151,
},
["Explosión de expositor de armas"] = {
287168,
},
["Imbuir de vudú"] = {
287173,
287182,
},
["Entrando en comunión con el viento"] = {
287177,
},
["Canalización de portal de Shattrath"] = {
287187,
288540,
},
["Grupo de abordaje del puerto"] = {
287188,
},
["Canalización de portal de Azsuna"] = {
287193,
288451,
},
["Área de combate de Absolución"] = {
287195,
},
["Guardián lacayo"] = {
287197,
},
["Disparar torpedo"] = {
287201,
},
["Forzar lanzamiento de Gemelo malvado"] = {
287222,
},
["Fuego de artillería del MEMO"] = {
287227,
287228,
},
["Haz de ritual (azul/negro)"] = {
287230,
},
["Yelmo de dominación"] = {
287231,
359513,
359591,
359691,
363749,
},
["Disolución acuosa"] = {
287234,
},
["Reconstrucción acuosa"] = {
287235,
},
["Explosión de gas de añublo"] = {
287236,
},
["Prototipo de armamento"] = {
287246,
},
["Cosecha temprana"] = {
287251,
287253,
287255,
},
["Yeti vinculado"] = {
287252,
},
["Balaexplosiva"] = {
287256,
},
["Pila de maná"] = {
287259,
287260,
287261,
},
["Brillo de Luz"] = {
287268,
287269,
287280,
287285,
287286,
325966,
325983,
325984,
414593,
416618,
416619,
418339,
},
["Invocación acuosa"] = {
287270,
},
["Cromotografía acuosa"] = {
287271,
},
["Recalibración acuosa"] = {
287272,
},
["Cambio de piel acuoso"] = {
287273,
},
["Alteración acuosa"] = {
287274,
},
["Termodegradación acuosa"] = {
287279,
},
["Indignación de cría de Escarcha"] = {
287283,
287303,
287320,
287321,
287331,
287334,
287338,
377251,
},
["Cristal de maná recogido"] = {
287287,
},
["Vial de ofuscación"] = {
287288,
},
["Ansia por el fin"] = {
287291,
287292,
},
["Impulsar"] = {
287293,
290338,
466715,
},
["Impulsado"] = {
287297,
289186,
},
["Reino de N'Zoth"] = {
287298,
},
["Cambio de marea"] = {
287300,
287302,
},
["Reproducir Luna sangrienta"] = {
287304,
},
["Monitor de jugador de asedio"] = {
287315,
},
["Escuchar ansia de sangre"] = {
287323,
287324,
},
["Cohete defensivo"] = {
287329,
287335,
287341,
},
["Generar evento"] = {
287332,
339487,
345336,
359500,
374063,
},
["Final inevitable"] = {
287333,
288576,
454434,
1261409,
},
["Promesa de liberación"] = {
287336,
287337,
287340,
},
["Luna sangrienta"] = {
287339,
355995,
360258,
},
["Teletransporte a invocador"] = {
287344,
},
["Ejército tiki"] = {
287346,
},
["Invocar: ejército tiki (máscara de espíritus)"] = {
287352,
},
["Examinar"] = {
287354,
301174,
301187,
316350,
323998,
327321,
331103,
347872,
350708,
350710,
350711,
355104,
355105,
368022,
386618,
386644,
408850,
1214928,
1214936,
1233653,
1260750,
},
["Revelación súbita"] = {
287355,
287356,
287360,
360513,
},
["Bruto infestado"] = {
287358,
},
["Invocar: ejército tiki (máscara de sombras)"] = {
287359,
},
["Invocar: ejército tiki (máscara de poder)"] = {
287361,
},
["Brea abrasadora"] = {
287363,
287365,
287896,
287921,
290889,
},
["Procurador"] = {
287364,
287366,
287367,
287495,
288317,
288323,
},
["Corte de sombras"] = {
287369,
296447,
361057,
362653,
362654,
},
["Poder opresivo"] = {
287370,
287478,
},
["Espíritus de locura"] = {
287371,
287453,
},
["Bastión de poderío"] = {
287377,
287378,
287379,
},
["Invocar recursos"] = {
287382,
287532,
287533,
287534,
},
["Invocar hierro"] = {
287387,
287388,
287389,
287390,
},
["Dar orden a peón"] = {
287401,
287403,
},
["Cohete perforador de armadura"] = {
287404,
},
["Lanzacohetes perforador de armadura"] = {
287408,
},
["Máscara de sombras"] = {
287409,
},
["Canalización de portal de Boralus"] = {
287413,
},
["Runa purificadora"] = {
287414,
},
["Renovación angélica"] = {
287419,
},
["Túnel de Vacío"] = {
287423,
},
["Azote de ladrón"] = {
287424,
},
["Escalar"] = {
287428,
288445,
291200,
},
["Máscara de espíritus"] = {
287429,
},
["Canalización de portal de Lunargenta"] = {
287432,
},
["Haz congelado"] = {
287437,
375401,
375573,
391825,
},
["Desplazamiento caótico"] = {
287438,
289383,
290369,
291146,
},
["Poción del ojo revelador"] = {
287443,
287447,
287448,
287449,
},
["Máscara de poder"] = {
287462,
},
["Enviar orden a minas"] = {
287464,
},
["Sombra de Elune"] = {
287467,
287468,
287471,
},
["Rezo por los caídos"] = {
287469,
},
["Canalización de portal de Zandalar"] = {
287470,
},
["Suministros entregados"] = {
287474,
287572,
},
["Suministros soltados"] = {
287475,
287477,
287483,
},
["Suministros 1"] = {
287491,
},
["Suministros 2"] = {
287492,
},
["Receta: vara encantadora de Iwen"] = {
287499,
},
["Suministros 3"] = {
287500,
},
["Suministros 4"] = {
287501,
},
["Suministros 5"] = {
287502,
},
["Tigre alfa"] = {
287503,
287504,
},
["Levantavientos"] = {
287506,
290500,
290501,
357633,
},
["Rugido destrozamentes"] = {
287507,
},
["Oleada antinatural"] = {
287511,
},
["Corteza agostada"] = {
287520,
},
["¡Ka-bum!"] = {
287525,
287526,
},
["Rastreatormentas"] = {
287527,
287528,
},
["Paquete de explosivos"] = {
287530,
290190,
},
["Invocar furia de marea"] = {
287536,
},
["Ciénaga apestada"] = {
287538,
287539,
288483,
},
["Invocar pestelín"] = {
287551,
287552,
287553,
},
["Protección envolvente"] = {
287566,
287568,
287603,
},
["Toma de tierra goblin"] = {
287574,
},
["Retirar a peón"] = {
287578,
289253,
289275,
},
["Pasar páginas"] = {
287579,
},
["Orbe de sangre"] = {
287593,
},
["Invocar centinela V-1337 Sentry"] = {
287595,
},
["Dar orden a marinero de cubierta"] = {
287596,
287597,
},
["Cadenas de girocóptero"] = {
287598,
},
["Puntos de presión"] = {
287599,
450432,
457389,
},
["Conduciendo un tanque araña"] = {
287600,
},
["Autodestrucción de lanzacohetes"] = {
287601,
},
["Baluarte de los ancestros"] = {
287604,
287605,
},
["Puños de furia demente"] = {
287606,
},
["Selección de objetivo de autodestrucción de lanzacohetes"] = {
287607,
},
["Desarraigado"] = {
287608,
},
["Ingeniería gnómica superior"] = {
287614,
},
["Camino de Niuzao"] = {
287615,
287616,
287623,
},
["Esperando por Niuzao"] = {
287617,
},
["Comentario de Xal'atath"] = {
287620,
},
["Invocar ravasaurio domesticado"] = {
287621,
},
["Agarre de Escarcha"] = {
287626,
1292206,
1297953,
},
["Aspirador de azerita"] = {
287630,
287634,
287635,
287636,
287682,
287690,
},
["Brebajes de boticario"] = {
287631,
287633,
},
["Disparo de raíl"] = {
287632,
287666,
},
["Fragmentos de caos"] = {
287637,
287656,
287658,
287660,
387386,
387387,
387390,
},
["Añublo de boticario"] = {
287638,
},
["Bálsamo de boticario"] = {
287639,
},
["Hojas resonantes"] = {
287649,
287650,
287653,
},
["Entrar en la visión de N'Zoth"] = {
287655,
287991,
294620,
294651,
302608,
305200,
},
["Hambre insaciable"] = {
287662,
287664,
287665,
287668,
287669,
287674,
297255,
297294,
297302,
362576,
362581,
362582,
1303124,
},
["Turbopuños"] = {
287681,
},
["Forma de naga"] = {
287684,
},
["¡Por el Dioh de la Sangre!"] = {
287688,
},
["Vínculo invisible"] = {
287692,
287693,
},
["Invocar a Zekhan"] = {
287694,
287698,
},
["Reparaciones rápidas"] = {
287697,
},
["Estratagema superior"] = {
287699,
287700,
287701,
},
["Lluvia torrencial"] = {
287702,
409391,
},
["Montar en barca de contrabandista"] = {
287704,
},
["Disparos emergentes"] = {
287707,
287711,
287715,
336867,
336869,
391559,
391561,
},
["Al pasar la barca"] = {
287709,
},
["Muerte negada"] = {
287717,
287719,
287722,
287723,
352950,
352951,
352952,
354527,
},
["Resguardo empíreo"] = {
287729,
287730,
287731,
387791,
387792,
},
["Explosión de peste"] = {
287732,
},
["Cordura: Barra de poder"] = {
287742,
319942,
321135,
321140,
321398,
},
["Orbe de fuerza"] = {
287747,
},
["¡Maniobras evasivas!"] = {
287751,
},
["Transformación trogg"] = {
287756,
287758,
290530,
},
["Furia de Thunderaan"] = {
287768,
287801,
287802,
},
["Conciencia de N'Zoth"] = {
287769,
301125,
},
["Invertir daño"] = {
287771,
290461,
342928,
372163,
372204,
372215,
},
["Púlsar Arcano"] = {
287773,
287784,
287790,
305179,
},
["Talismán de ankh antiguo"] = {
287774,
287775,
287777,
287778,
287786,
},
["Ritual del relámpago"] = {
287779,
287783,
},
["Cruce de puente de hielo"] = {
287782,
},
["Surtidor de combustible goblin"] = {
287787,
},
["Pistola goblin"] = {
287791,
466973,
466974,
},
["Repostando"] = {
287799,
287860,
310107,
},
["Facultad potenciada"] = {
287803,
287805,
287808,
287809,
287810,
287811,
},
["Infestar máquina topo"] = {
287812,
},
["Romper casco"] = {
287814,
288268,
},
["Pulverizando añublo"] = {
287815,
},
["Usar culebrina improvisada"] = {
287816,
},
["Huir o combatir"] = {
287818,
287821,
287827,
},
["Voluntad de Krag'wa"] = {
287819,
287823,
},
["Terror de la mente"] = {
287822,
287828,
},
["Infusión secreta"] = {
287829,
287830,
287831,
287835,
287836,
287837,
388491,
388496,
388497,
388498,
388499,
388500,
},
["Culebrina improvisada"] = {
287838,
287868,
},
["Pacto de Bwonsamdi"] = {
287840,
287841,
287849,
288375,
288383,
288385,
288389,
288684,
288685,
288686,
288692,
289876,
289877,
289878,
289879,
289880,
289881,
289882,
289883,
289884,
289913,
289914,
289917,
290024,
356391,
356959,
364915,
},
["Lanzamiento inverso de Reflejo exacto"] = {
287844,
310783,
},
["Cohetes goblins"] = {
287847,
289280,
},
["Carga sobrecargada"] = {
287850,
},
["Megacañón"] = {
287854,
287855,
287881,
},
["Completar"] = {
287862,
290379,
290382,
290384,
290386,
290388,
290390,
},
["Gestos de Valtrois"] = {
287865,
287866,
},
["Santuario de las Sombras"] = {
287869,
},
["Estandarte de los Voldunai"] = {
287871,
},
["Falla de muerte"] = {
287872,
288048,
289893,
318999,
319091,
319126,
},
["Frenesí de los Voldunai"] = {
287873,
},
["Explosión de alimañas"] = {
287877,
287885,
},
["¡Asedio!"] = {
287878,
},
["Potenciación de la tormenta"] = {
287887,
},
["Potenciación de la tormenta superior"] = {
287889,
},
["Metralla de oveja"] = {
287891,
},
["¡Abrasar!"] = {
287895,
287922,
},
["Pulsando un botón"] = {
287897,
287899,
287918,
287919,
},
["Canalizando agua"] = {
287914,
},
["VIGOR activado"] = {
287915,
287916,
290042,
290051,
290052,
},
["Sobrecarga oscilante"] = {
287917,
},
["Vínculo de agua"] = {
287927,
},
["Llamar a ovejas explosivas"] = {
287929,
},
["Vulpera por un día"] = {
287932,
},
["Invocar vulpera"] = {
287933,
},
["Bálsamo de la naturaleza"] = {
287938,
287940,
},
["Vientos poderosos"] = {
287939,
},
["Vientos de poder"] = {
287941,
287946,
},
["Brillante"] = {
287945,
},
["Reprensión definitiva"] = {
287947,
290786,
355614,
355718,
355772,
},
["Tiempo de reutilización de VIGOR"] = {
287967,
},
["Invocar diablo de polvo"] = {
287971,
},
["Cancelar vehículo"] = {
287975,
},
["Tótem extintor"] = {
287979,
},
["Raíces de Onu"] = {
287983,
},
["Corrientes extintoras"] = {
287984,
},
["Crecimiento tranquilo"] = {
287986,
},
["Avisar a jugadores de Mareas catastróficas: Laminaria"] = {
287987,
},
["Ataque de mascota"] = {
287988,
},
["Invocar can de añublo"] = {
287990,
},
["Tocando tambores"] = {
287992,
1301398,
1301402,
1315981,
},
["Bruma horripilante"] = {
287994,
},
["Embozo eléctrico"] = {
287995,
},
["Bebé raptor Zandalari"] = {
287996,
},
["Rapidax"] = {
287997,
},
["Ascendido"] = {
287998,
296484,
},
["Espejo de destino entrelazado"] = {
287999,
291170,
},
["Susurro de N'Zoth"] = {
288002,
288005,
300022,
300023,
315395,
315396,
315520,
315521,
315645,
315647,
316737,
317375,
317377,
317380,
},
["Andarín"] = {
288006,
},
["Aviah - Salida al final"] = {
288007,
},
["Tanzil"] = {
288009,
},
["Corsario recolector"] = {
288013,
},
["Letalidad"] = {
288017,
382238,
1259922,
},
["Gimiendo"] = {
288019,
},
["Maldición"] = {
288023,
},
["Barrera de diamantes"] = {
288024,
288034,
295643,
},
["El jugador entra a la mazmorra"] = {
288025,
},
["Pan de frutos silvestres"] = {
288027,
288028,
288029,
},
["Filete con patatas sazonado"] = {
288030,
288032,
288033,
},
["Lanzamiento de mascota de Devorar magia"] = {
288035,
},
["Objetivo marcado"] = {
288037,
288038,
},
["Descarga de la marea"] = {
288040,
},
["Elemental impetuoso"] = {
288045,
288046,
288083,
},
["Lanzamiento de mascota de Bloqueo de hechizo"] = {
288047,
},
["Gotita de agua impetuosa"] = {
288052,
},
["Ráfaga marchitadora"] = {
288053,
367503,
367504,
367705,
},
["Buen loro"] = {
288054,
},
["Ferocidad desbocada"] = {
288056,
288060,
389603,
},
["En espera"] = {
288079,
288146,
288158,
288202,
302331,
},
["Acero frío y sangre caliente"] = {
288080,
288084,
288085,
288087,
383959,
383978,
},
["Meteoro caótico"] = {
288081,
288082,
},
["Ráfaga impetuosa"] = {
288086,
1271431,
},
["Sala iluminada de Rastakhan"] = {
288088,
},
["Sala oscura de Rastakhan"] = {
288092,
},
["Invocar elemental de tormenta de arena"] = {
288093,
},
["Ruptura de añublo"] = {
288094,
289163,
},
["Teletransporte a punto intermedio"] = {
288096,
289886,
},
["Ascuas humeantes"] = {
288101,
288102,
},
["Maldición de debilitamiento"] = {
288103,
},
["Raíces inmovilizadoras"] = {
288108,
},
["Picotazo abrasador"] = {
288116,
1307095,
},
["Pico abrasador"] = {
288120,
426951,
429580,
429599,
466064,
466091,
1283541,
1283544,
},
["Agilidad mental"] = {
288121,
288125,
288126,
341167,
},
["Deshabilitar aturdibot"] = {
288132,
},
["Carcelero de los malditos: abandonar"] = {
288135,
},
["Pterrordáctilo - Salida al final"] = {
288140,
},
["Garras de dragón"] = {
288149,
},
["Probado"] = {
288151,
342264,
},
["Llamar a vástago"] = {
288153,
},
["Colocar farol"] = {
288155,
288157,
288512,
},
["FURIA"] = {
288156,
288173,
288286,
288295,
290048,
290722,
290723,
},
["Debilidad de azerita"] = {
288159,
},
["Pasivo"] = {
288161,
288177,
288178,
288179,
288180,
288181,
302612,
302793,
428569,
},
["Cañones equipados"] = {
288168,
},
["Estela gélida"] = {
288170,
},
["Poción de estados cambiantes"] = {
288176,
},
["Poción de durabilidad"] = {
288182,
},
["Reemplazar Desarmado por ataque de monje"] = {
288185,
},
["Salva de chispas"] = {
288188,
383917,
383935,
384351,
},
["Marca de la tormenta"] = {
288190,
288192,
},
["Marca de los mares"] = {
288191,
288195,
},
["Deuda con Bwonsamdi"] = {
288193,
},
["Trato de Bwonsamdi cumplido"] = {
288194,
},
["Dejar de manejar cañón"] = {
288208,
},
["Ritual de ritos de muerte"] = {
288217,
288290,
328362,
328363,
},
["Hielo refractivo"] = {
288219,
},
["Establecer nivel de piedra angular: 14"] = {
288227,
},
["Establecer nivel de piedra angular: 13"] = {
288228,
},
["Establecer nivel de piedra angular: 12"] = {
288229,
},
["Establecer nivel de piedra angular: 11"] = {
288230,
},
["Establecer nivel de piedra angular: 10"] = {
288231,
},
["Establecer mapa de piedra angular: Atal'Dazar"] = {
288235,
},
["Suministrar explosivos"] = {
288236,
},
["Establecer mapa de piedra angular: Fuerte Libre"] = {
288237,
},
["Establecer mapa de piedra angular: Reposo de los Reyes"] = {
288239,
},
["Establecer mapa de piedra angular: Altar de la Tormenta"] = {
288241,
},
["Establecer mapa de piedra angular: Asedio de Boralus"] = {
288242,
},
["Establecer mapa de piedra angular: Templo de Sethraliss"] = {
288243,
},
["Establecer mapa de piedra angular: VETA MADRE"] = {
288244,
},
["Controlador de engendro de Laminaria"] = {
288245,
},
["Establecer mapa de piedra angular: Catacumbas Putrefactas"] = {
288246,
},
["Establecer mapa de piedra angular: Tol Dagor"] = {
288247,
},
["Establecer mapa de piedra angular: Mansión Crestavía"] = {
288248,
},
["Añadir afijo de piedra angular: Infestada"] = {
288250,
},
["Interrupción de llamas"] = {
288256,
},
["El especial Pernolatón"] = {
288270,
288272,
},
["Fuga de vapor"] = {
288271,
288334,
},
["Archimago de hielo"] = {
288274,
},
["Botín de guerra"] = {
288275,
},
["A toda máquina"] = {
288279,
},
["A la refriega"] = {
288281,
288524,
},
["Furia de Yu'lon"] = {
288282,
},
["Invocación de Yu'lon"] = {
288283,
289521,
},
["Línea de llamas"] = {
288288,
288291,
},
["Terreno ártico"] = {
288297,
288408,
288409,
288510,
},
["Panel suelto"] = {
288299,
},
["Salva necrótica"] = {
288300,
317367,
451268,
},
["Oscuridad de la luna"] = {
288301,
288302,
288303,
1249382,
1316435,
1316437,
1316438,
1329044,
1329112,
1329114,
1329115,
1329136,
1329140,
1329162,
},
["Huesos rebosantes"] = {
288306,
288316,
288318,
288359,
},
["Forzar a creador demoníaco a montar sobre mí"] = {
288310,
430386,
1287920,
},
["Propagador de peste"] = {
288314,
},
["Probar Esquirlas glaciales"] = {
288322,
},
["Esquirlas glaciales"] = {
288324,
288325,
303779,
303781,
303782,
},
["Arreglando teletransportador"] = {
288326,
},
["Zarpa cortante de Kimbul"] = {
288328,
288330,
288332,
288333,
},
["Atraegoren oxidado de Kaz"] = {
288335,
},
["Invocar goren"] = {
288336,
},
["Desprender calor"] = {
288337,
288338,
288366,
},
["Rayo glacial"] = {
288345,
288347,
288363,
288400,
298269,
300083,
303575,
303576,
303577,
340769,
340770,
1280958,
},
["¡Pila goren!"] = {
288346,
},
["Circuitos potenciados"] = {
288356,
},
["Pulso energizado"] = {
288360,
},
["El especial Pernolatón listo"] = {
288362,
},
["Devastación umbría"] = {
288381,
288382,
1238909,
},
["Mares vengativos"] = {
288392,
289905,
},
["Magia Arcana"] = {
288398,
288399,
},
["Ability Callout Corsair on the Port Side"] = {
288401,
},
["Surtidor de combustible gnómico"] = {
288404,
},
["Magus de los muertos"] = {
288417,
288544,
290187,
390196,
},
["Invocar almafatal"] = {
288435,
},
["Zarpanegra"] = {
288438,
},
["Establecer cordura"] = {
288439,
},
["Caída de hielo"] = {
288441,
288475,
288479,
288484,
288507,
303569,
303571,
337415,
337416,
337417,
337418,
},
["Invocar a Kelsey en el tanque"] = {
288448,
},
["Golpeando el yunque"] = {
288452,
288455,
},
["Locura: Aterrorizado"] = {
288457,
},
["Canalización de portal de Ashran"] = {
288462,
},
["Invocar espíritu Altonato"] = {
288463,
288464,
},
["Representante de jugador"] = {
288467,
290414,
290420,
291596,
291597,
307275,
312085,
312086,
},
["Eliminar representante de jugador"] = {
288470,
},
["Keymote"] = {
288472,
},
["Aura de resistencia a las Sombras"] = {
288477,
288509,
295668,
295669,
},
["¡Liberad el almafatal!"] = {
288478,
},
["Centinela de Costa Oscura"] = {
288486,
},
["Dar madera"] = {
288490,
},
["Expulsión de llamas"] = {
288491,
},
["Quimera de Vallefresno"] = {
288495,
},
["Kodo asustado"] = {
288499,
},
["Sable de la noche pardo"] = {
288503,
},
["Sable de la noche kaldorei"] = {
288505,
},
["Sable de la noche arenoso"] = {
288506,
},
["Empujar el botín"] = {
288513,
291208,
297222,
297226,
297263,
319986,
319988,
319989,
327197,
348047,
357674,
357675,
357681,
368570,
368575,
368589,
374076,
377468,
377515,
377571,
377721,
377757,
377905,
456076,
1232106,
},
["Cancelar hechizos del almafatal"] = {
288514,
288568,
},
["Comida de ravasaurio"] = {
288515,
288528,
288680,
},
["Explosión del almafatal"] = {
288519,
288547,
288678,
},
["Núcleo goblin fundido"] = {
288520,
},
["Tornado virulento"] = {
288526,
288534,
1309415,
1309416,
},
["Fundido"] = {
288527,
1239191,
},
["Dominado por el Vacío"] = {
288550,
},
["Vida mágica"] = {
288555,
},
["Locura: Confundido"] = {
288559,
},
["Bajo el efecto de la locura"] = {
288566,
},
["Finalizar ritual"] = {
288567,
323946,
323947,
324050,
},
["Intuición primigenia"] = {
288570,
288571,
288573,
},
["Encontrar tributo"] = {
288580,
288593,
},
["Ráfaga de Cyclarus"] = {
288582,
},
["Saltapantanos azul"] = {
288587,
},
["Saltapantanos amarillo"] = {
288589,
},
["Detective Ray"] = {
288592,
},
["Corazones"] = {
288594,
288607,
},
["Gotita de agua de Hydrath"] = {
288595,
},
["Antárbol en llamas perpetuas"] = {
288597,
},
["Medusa del Vacío"] = {
288598,
},
["Ralentización superior"] = {
288599,
},
["Zur'aj el Menguado"] = {
288600,
},
["Mapa de exploración de la Séptima Legión"] = {
288601,
288605,
},
["Mapa de exploración de los Defensores del Honor"] = {
288602,
288608,
},
["Exhumar magia"] = {
288606,
},
["Aspecto de Jani"] = {
288610,
288632,
},
["Risa de Jani"] = {
288611,
},
["Jani acepta el tributo"] = {
288612,
},
["Tributo recibido"] = {
288620,
},
["Estado de transporte de munición"] = {
288622,
},
["Lanzar tributo"] = {
288625,
},
["Llevando tributo"] = {
288626,
},
["Robar objeto brillante"] = {
288630,
1259737,
},
["Gloria del Alba"] = {
288634,
288636,
392958,
392959,
},
["Parte dos"] = {
288643,
},
["Reiniciar almafatal"] = {
288648,
},
["Ensamblaje del Vacío"] = {
288649,
},
["Purga de los loa"] = {
288650,
},
["Dejar de construir cañón de arpones"] = {
288655,
},
["Caja celeste de Jaina"] = {
288662,
290269,
},
["Lanza destrozadora"] = {
288665,
288666,
288671,
288799,
298270,
323056,
337120,
337124,
337126,
339724,
},
["Rocío neblinoso"] = {
288669,
},
["Efectos de muerte de Mekkatorque"] = {
288672,
305412,
},
["Haciendo burbujas"] = {
288677,
},
["Pelar patata"] = {
288679,
},
["Grifo a Vientos Alisios"] = {
288683,
},
["Compañía del Vacío"] = {
288689,
},
["Invocar ravasaurio formado por el Vacío"] = {
288690,
},
["Limpieza de Vacío"] = {
288691,
},
["Fingir muerte de Mekkatorque"] = {
288708,
},
["Montar en murciélago"] = {
288709,
},
["Caballito de agua salada"] = {
288711,
},
["Cuernoviejo petrapiel"] = {
288712,
},
["Alatemible sanguinario"] = {
288714,
},
["Imagen prismática"] = {
288715,
288734,
288747,
289589,
},
["Caída de Fuego"] = {
288716,
288717,
288718,
},
["Cazador sangriento"] = {
288720,
},
["Escamatrueno de isla"] = {
288721,
},
["Yegua resucitada"] = {
288722,
},
["Disolver al morir"] = {
288732,
},
["Intangibilidad"] = {
288733,
},
["Crolusco de caparazón rubí"] = {
288735,
},
["Crolusco de caparazón azur"] = {
288736,
},
["Invocar fuego fatuo enfadado"] = {
288737,
288738,
},
["Sable de la luna de la sacerdotisa"] = {
288740,
},
["Protección de la Naturaleza"] = {
288744,
290056,
454027,
454029,
},
["Poder tentador"] = {
288749,
288757,
288777,
288784,
289190,
290519,
290522,
290523,
},
["Transformación caótica"] = {
288754,
388112,
},
["Tabla de olas del Bosque Nudoso"] = {
288758,
288818,
},
["Escudo de invisibilidad"] = {
288761,
},
["Tecnología de invisibilidad gnómica"] = {
288767,
288768,
},
["Sustitución de animación"] = {
288773,
328749,
420089,
},
["Guja kaldorei"] = {
288778,
288779,
288782,
},
["Alma dispuesta"] = {
288783,
350137,
},
["Sujetar bolsa"] = {
288787,
1247153,
},
["Zona de radiación de gigavoltios"] = {
288792,
},
["Liberar a Gobernalle"] = {
288797,
},
["Almas vinculadas"] = {
288802,
288804,
288839,
288841,
1295909,
1295910,
1295911,
},
["Truco de teletransporte de Rastakhan"] = {
288820,
},
["Hechizos de quimera"] = {
288821,
},
["Cancelar hechizos de quimera"] = {
288823,
},
["Pistola de bombardero de venta estándar"] = {
288824,
288825,
292542,
},
["Rugido de estampida mejorado"] = {
288826,
},
["Flema electrificada"] = {
288827,
288877,
},
["Llamar a raptor"] = {
288828,
},
["Soporte vital"] = {
288831,
},
["Cañón arrasador Mk. II"] = {
288832,
},
["Truco de teletransporte de prelado"] = {
288833,
},
["Truco de teletransporte de rebanacabezas"] = {
288834,
},
["Morder al gran Jerkmon"] = {
288835,
},
["Mirada depredadora"] = {
288836,
},
["Truco de teletransporte de rompedor de asedio"] = {
288837,
},
["Truco de teletransporte de Bwonsamdi"] = {
288838,
},
["Lanzar objetos"] = {
288840,
288842,
290355,
356706,
},
["Abrazo demoníaco"] = {
288843,
},
["Alma resucitada"] = {
288844,
},
["Hojarruna sangrienta"] = {
288845,
288846,
288847,
289339,
289347,
289348,
289349,
},
["Astucia de nigromante"] = {
288848,
1278154,
},
["Maestro de costura"] = {
288849,
1281529,
},
["Gramola de Meerah"] = {
288851,
288865,
},
["Resucitar a abominación"] = {
288853,
1237676,
1242608,
},
["Caja de música de Meerah"] = {
288862,
290701,
},
["Bebé petrapiel"] = {
288867,
},
["Estridador alacuero"] = {
288868,
},
["Necrófago en podredumbre"] = {
288870,
},
["Madera de Bosque Oscuro recolectada"] = {
288871,
288881,
},
["Favor de Val'kyr"] = {
288872,
},
["Cachorro lomopincho"] = {
288875,
},
["Hora de la siega"] = {
288878,
288880,
288882,
},
["Prole de plumaumbría"] = {
288889,
},
["Vigilaalba albino"] = {
288890,
},
["Golpe de eclipse"] = {
288891,
},
["Zumbón llamaguijón"] = {
288895,
},
["Simio no-muerto"] = {
288900,
},
["Lord Guauwington"] = {
288901,
},
["Simio necrótico"] = {
288902,
},
["Simio letal"] = {
288905,
},
["Restallalengua"] = {
288910,
},
["Chilliditos"] = {
288914,
},
["Horrible"] = {
288915,
},
["Vástago de escamatrueno"] = {
288916,
},
["Octópodo carmesí"] = {
288919,
},
["Tocar madera"] = {
288923,
},
["Explosión necrótica"] = {
288927,
305073,
334805,
334806,
345132,
345133,
345135,
345136,
345137,
470602,
},
["Descomposición hirviente"] = {
288930,
},
["Toc, toc... toc"] = {
288931,
},
["Cordura: Reduce la cordura en la zona negativa"] = {
288932,
},
["Radiación de gigavoltios"] = {
288939,
288940,
288982,
},
["Encender hoguera"] = {
288945,
},
["Restablecer cordura"] = {
288946,
316459,
1226774,
},
["Pacto traicionero"] = {
288953,
288964,
288981,
288989,
289007,
289014,
},
["Escrito sobre susurros oscuros empapado de sangre"] = {
288956,
},
["Absorción Arcana"] = {
288957,
1295980,
},
["Susurros crecientes"] = {
288958,
},
["Temple mental"] = {
288961,
},
["Aparición no-muerta"] = {
288965,
},
["Desenredando raíces"] = {
288967,
288972,
},
["Prosperidad en el caos"] = {
288973,
288997,
288999,
},
["Mantener la cabeza fría"] = {
288979,
288985,
288988,
},
["Invocar estridador vil"] = {
288994,
},
["Toque de la Val'kyr"] = {
288998,
289051,
},
["Madera pesada"] = {
289000,
},
["Más madera pesada"] = {
289001,
},
["Madera extrapesada"] = {
289003,
},
["Maldición de codicia"] = {
289009,
289011,
289016,
},
["Estridador vil"] = {
289017,
289018,
},
["Forma de misil"] = {
289031,
},
["Premio de conquista: 500"] = {
289035,
},
["Primera ofrenda para Jani"] = {
289039,
},
["Madera extremadamente pesada"] = {
289040,
},
["Reprensión de codicia"] = {
289041,
289042,
},
["Eligiendo a Jani"] = {
289059,
},
["Invocar mono"] = {
289060,
},
["Aliento de Akunda"] = {
289064,
289860,
},
["Miedo de mono"] = {
289065,
},
["Llamada del jinete de murciélagos"] = {
289074,
289075,
},
["Invocar balista"] = {
289076,
},
["MGOD"] = {
289083,
},
["Atracavientos de Dazar'alor"] = {
289101,
},
["Bajarse de bestia de batalla"] = {
289102,
},
["Anillo de ojo de kraken"] = {
289105,
},
["Estrujar"] = {
289132,
295063,
296613,
296614,
299041,
299308,
313033,
1239360,
},
["Cuerno de guerra Grito de Guerra"] = {
289133,
},
["Cuerno de guerra renegado"] = {
289134,
},
["Canalización de portal de Dalaran"] = {
289141,
},
["Controlador de cólera de loa"] = {
289152,
},
["Oro emergente"] = {
289155,
},
["Xal'atath despertada"] = {
289161,
},
["Implacabilidad inmortal"] = {
289162,
},
["Favor de la Guerrera Nocturna"] = {
289164,
},
["Subyugar a fuego fatuo"] = {
289167,
},
["Anillo de ojo de kraken imbuido"] = {
289174,
},
["Anillo de ojo de kraken blasonado"] = {
289175,
},
["Anillo de ojo de kraken de las mareas"] = {
289179,
},
["Anillo de ojo de kraken vivaz"] = {
289180,
},
["Anillo de ojo de kraken eterno"] = {
289181,
},
["Capucha de repuesto de forestal oscura"] = {
289184,
291147,
291148,
},
["Controlador de arma mítica"] = {
289187,
},
["Runa vantus: Grong el Resucitado"] = {
289193,
289194,
},
["Brebaje aturdidor"] = {
289197,
},
["Volver a Bashal'Aran"] = {
289198,
289201,
},
["Tromba de hielo"] = {
289199,
289208,
375716,
375717,
375718,
1276948,
1276959,
1276967,
1276973,
},
["Ferocidad sin vida"] = {
289200,
289213,
},
["Guja oscura"] = {
289202,
289204,
289205,
289206,
289207,
289295,
304404,
304460,
},
["Liberar abominación"] = {
289203,
},
["Gas de Kelp'thar"] = {
289209,
},
["Relámpago estático"] = {
289236,
289238,
289239,
1227639,
1227641,
1227642,
1227778,
1227793,
1234699,
1242310,
},
["Nave de bombardeo voladora"] = {
289246,
},
["Armadura TRAMA"] = {
289248,
},
["Imágenes prismáticas"] = {
289254,
},
["Invocar anciano"] = {
289273,
},
["Ángel de la Resurrección: Brynja"] = {
289277,
},
["Lanzamiento bestial"] = {
289292,
289294,
289305,
289317,
289401,
289403,
289406,
},
["Fijar a chispabot"] = {
289297,
},
["Restablecimiento de cordura"] = {
289298,
294167,
},
["Avatar de Venganza Humeante"] = {
289299,
},
["Venganza humeante"] = {
289304,
289306,
311979,
},
["Glifo de las mareas"] = {
289311,
289312,
289313,
},
["Explosión de salvajismo"] = {
289314,
289315,
},
["Estrategia de salida"] = {
289322,
289323,
289324,
},
["Transformador de elemental de marea"] = {
289326,
},
["Cangrejo cascarrabias"] = {
289330,
},
["Vuelo de Palanqueta"] = {
289333,
289460,
},
["Residuo de maná"] = {
289336,
289338,
},
["Ancla de mano"] = {
289337,
},
["Llamada de Akunda"] = {
289350,
},
["Glifo del Despertar de la Tormenta"] = {
289351,
289356,
},
["Transformación de elemental de agua de Canto Tormenta"] = {
289358,
},
["Vigía noctivelado"] = {
289359,
},
["Llamada de Kimbul"] = {
289360,
},
["Invocación pandémica"] = {
289364,
289367,
289368,
386759,
386760,
386762,
},
["Venganza de Teldrassil"] = {
289371,
289374,
289375,
},
["Acometida lacerante"] = {
289372,
289373,
},
["Acumulando Ventisca"] = {
289379,
289425,
},
["Mythic Dungeons: On Aura Removed Start Quest"] = {
289381,
},
["Colega de nieve gélido"] = {
289382,
289413,
},
["Flagelo salvaje"] = {
289384,
},
["Arañazo de alma"] = {
289385,
},
["Sangre congelante"] = {
289387,
},
["Muro de sufrimiento"] = {
289389,
289390,
289397,
289399,
289407,
289414,
},
["Ráfaga caótica"] = {
289393,
290358,
1214959,
},
["Muerte de Rastakhan"] = {
289394,
314558,
},
["Arqueta oculta"] = {
289395,
289396,
289398,
289402,
},
["Validated Quest Complete"] = {
289404,
},
["Nieve recolectada"] = {
289405,
289408,
289411,
},
["Impacto bestial"] = {
289412,
},
["Instinto de manada"] = {
289415,
289416,
},
["Llamada de Gonk"] = {
289417,
},
["Maleficio en masa"] = {
289419,
},
["Llamada de Pa'ku"] = {
289420,
},
["Furia de Pa'ku"] = {
289421,
},
["Carga de la muerte"] = {
289423,
444010,
444347,
461461,
1292428,
1292429,
1292430,
1292431,
1292469,
1292529,
1292549,
1292550,
},
["Inmunidad contra atropellos"] = {
289426,
},
["Descarga mortal"] = {
289429,
324589,
330926,
340678,
340773,
340783,
344938,
361215,
387613,
430168,
440195,
453179,
1278893,
1278894,
1309845,
1315058,
},
["Tajo infeccioso"] = {
289430,
418226,
},
["Equitación con estilo"] = {
289433,
1213951,
},
["Receptáculo Drust"] = {
289435,
},
["Interact  (Summon Stolen Krolusk WAT)"] = {
289436,
},
["Llenar receptáculo"] = {
289438,
289450,
289451,
289452,
289453,
},
["Receptáculo Drust 1"] = {
289441,
},
["Receptáculo Drust 2"] = {
289442,
},
["Receptáculo Drust 3"] = {
289443,
},
["Que suba la marea"] = {
289444,
290394,
},
["Receptáculo Drust lleno"] = {
289446,
},
["Interact  (Summon Armored Ram WAT)"] = {
289454,
},
["Montículo de nieve principal"] = {
289456,
},
["Interact  (Summon Sturdy Warhorse WAT)"] = {
289457,
},
["Visión bicromática"] = {
289458,
},
["Abanico de gujas"] = {
289459,
},
["Lanzamiento de prueba"] = {
289462,
},
["Efecto de pantalla de pirámide"] = {
289463,
},
["Montículo de nieve secundario"] = {
289464,
},
["Aparición de la rondadora Be'loa"] = {
289468,
},
["Eco de Elune"] = {
289474,
},
["Interact  (Summon Honorbound War Wolf WAT)"] = {
289477,
},
["Aliento engullidor"] = {
289480,
},
["Comprobación de mascota"] = {
289481,
},
["Venganza en masa"] = {
289483,
289485,
289486,
289492,
314745,
},
["Bloqueo congelante"] = {
289488,
289853,
289855,
},
["Ráfaga agostadora"] = {
289493,
},
["Tótem de grito de arena"] = {
289503,
289505,
},
["Tótem de grito de arena (creación)"] = {
289506,
},
["Salto pulverizador"] = {
289509,
289510,
447139,
447141,
447145,
},
["Lustre incandescente"] = {
289522,
289523,
289590,
},
["Luminosidad incandescente"] = {
289524,
},
["Escalofrío eterno"] = {
289525,
289526,
},
["Caja de música de los Valiente"] = {
289531,
289532,
},
["Bufé de desayuno de Colmillo Dorado"] = {
289533,
289534,
290762,
},
["Cuenco de pez globo brillante"] = {
289536,
291106,
291121,
291122,
},
["Dragón oculto"] = {
289542,
},
["Tormenta glacial de las mareas"] = {
289555,
},
["Interactuar (invocar vuelta en cohete)"] = {
289557,
},
["Introducción de aventura"] = {
289558,
289559,
289561,
289562,
289564,
289565,
289566,
289608,
289609,
289610,
289611,
289612,
289613,
289614,
289615,
},
["Final de aventura"] = {
289563,
},
["Interactuar (invocar destrero de guerra renegado)"] = {
289569,
},
["Desminiaturizándose"] = {
289571,
},
["Transferir esencia"] = {
289573,
},
["Establecer escala en escala maestra"] = {
289580,
},
["¡Por el Rey!"] = {
289596,
290352,
},
["Profundidades agitadas"] = {
289600,
289617,
289618,
289619,
289621,
},
["Robot gorila reconstruido"] = {
289604,
},
["Araña mecánica reconstruida"] = {
289605,
},
["Cría de albatros"] = {
289606,
},
["Salida de emergencia"] = {
289616,
1221540,
1222883,
1222887,
1271709,
1279785,
},
["Cría de murciélago carmesí"] = {
289622,
},
["Pescando al grande"] = {
289624,
},
["Cuervo de cobalto"] = {
289629,
},
["Inmunidad de victoria de aturdibot"] = {
289630,
},
["Anguila abisal violeta"] = {
289633,
},
["Bruce"] = {
289639,
},
["Escudo de chispas"] = {
289644,
289648,
},
["Controlador de ataque de rondador"] = {
289646,
},
["Embate de rana"] = {
289649,
289672,
},
["Golpes de electrochoque"] = {
289696,
},
["Amplificación de electrochoque"] = {
289699,
},
["Golpe de electrochoque"] = {
289705,
},
["Interactuar (invocar vociferador celeste)"] = {
289706,
},
["Paracaídas goblin"] = {
289724,
},
["Llamada de Krag'wa"] = {
289730,
289733,
},
["Inspiración de Broadside"] = {
289736,
289770,
289775,
},
["Generador de campo defensivo"] = {
289737,
},
["Campo defensivo"] = {
289742,
357738,
},
["Bloqueo de Luz"] = {
289747,
},
["Pinza cargada"] = {
289768,
289771,
},
["Peón con vida"] = {
289773,
},
["Luz de luna abrasadora"] = {
289774,
},
["Radiancia dorada"] = {
289776,
},
["Impulsores de nitro"] = {
289777,
},
["Campo de fuerza defensivo"] = {
289778,
},
["Crear araña mecánica"] = {
289815,
},
["Crear gorila mecánico"] = {
289816,
},
["Protocolo de escudo"] = {
289817,
},
["Grong a la carrera"] = {
289819,
},
["Golpe menguante"] = {
289822,
},
["Cólera de la noche"] = {
289823,
},
["Muerte de barrera"] = {
289834,
},
["Tirar de la lanza"] = {
289836,
},
["Malace Subumbra"] = {
289842,
},
["¡Fuego rápido!"] = {
289845,
},
["Caminar con los espíritus"] = {
289849,
},
["Llamarada de Trampa de fuego"] = {
289854,
289856,
289857,
},
["Tormenta de joyas"] = {
289864,
289867,
},
["Maestro lancero"] = {
289869,
},
["Cadena de relámpagos dorada"] = {
289870,
},
["Técnica refinada"] = {
289872,
},
["Bombardero de añublo"] = {
289887,
},
["La muerte que todo lo abarca"] = {
289890,
289892,
},
["Llegada de portal"] = {
289907,
},
["Partida de portal"] = {
289909,
},
["Polvo cristalino"] = {
289940,
400063,
472146,
1292553,
1298109,
},
["Haz de elemental de marea"] = {
289966,
},
["Teletransporte al bancal"] = {
289977,
},
["Remolino cargado"] = {
289980,
289981,
289983,
289988,
289989,
},
["Jarabe de diez tierras"] = {
289982,
},
["Teletransporte al reino de los espíritus"] = {
289992,
},
["Cordura: Perder cada segundo"] = {
289995,
},
["Bulbo volátil"] = {
289997,
289999,
290004,
290012,
290013,
},
["Reglas del combate"] = {
290008,
290009,
290010,
},
["Combustión de bulbo volátil"] = {
290016,
290017,
},
["Intranquilo"] = {
290019,
},
["Resolución"] = {
290020,
330136,
1222417,
1227958,
1246354,
},
["Decreto de la Reina: Golpe de vuelta"] = {
290026,
290027,
},
["Encantamiento primigenio"] = {
290028,
},
["Polvo del ocaso"] = {
290031,
},
["Himno de fanatismo"] = {
290032,
},
["Bramido reforzador"] = {
290033,
},
["Cancelar Vuelo de Palanqueta"] = {
290034,
},
["Lo mejor de Gnomeregan"] = {
290039,
},
["Omni Arcano"] = {
290040,
},
["Flagelo de lanza"] = {
290045,
393426,
},
["¡Zandalar eterno!"] = {
290047,
},
["Invocar imagen prismática"] = {
290050,
},
["Estómago lleno"] = {
290068,
302936,
},
["Transformación de miedo"] = {
290072,
290074,
},
["Golpe de iceberg"] = {
290075,
},
["Cerrar puerta"] = {
290076,
326976,
},
["Escarcha fragmentadora"] = {
290087,
290166,
},
["Encierro de Luz"] = {
290093,
290096,
290100,
290101,
290102,
290103,
290107,
},
["Recitar hechizo"] = {
290094,
},
["Libros voladores"] = {
290095,
1259827,
1259833,
1303812,
},
["Láser de defensa"] = {
290104,
},
["Núcleo purificado"] = {
290113,
361489,
},
["Succión de tinta"] = {
290118,
},
["Extraer joya"] = {
290119,
},
["Enfocar luz"] = {
290120,
292371,
292373,
292387,
292389,
292391,
292392,
292393,
292394,
292395,
292396,
292414,
292415,
},
["Sup3rensamblaje"] = {
290121,
},
["Dale al tambor"] = {
290123,
},
["Receta: martillo de herrería de Khaz'goria"] = {
290124,
},
["Soñador de Sylveria"] = {
290132,
},
["Compañero vulpino"] = {
290133,
},
["Hogrus, el cerdo de la buena suerte"] = {
290134,
},
["Petardo Poderío de la Horda"] = {
290151,
},
["Petardo Orgullo del león"] = {
290152,
300368,
307956,
},
["Transmutador etéreo"] = {
290154,
290215,
297571,
},
["Área de disparo"] = {
290162,
},
["¡Prepárate para la batalla!"] = {
290165,
},
["Entrada de Albóndiga"] = {
290185,
},
["Saludos periódicos"] = {
290198,
290199,
},
["Cancelar Raíces engullidoras"] = {
290200,
},
["Capturando alma"] = {
290207,
290208,
290214,
290219,
},
["Florecimiento pleno"] = {
290213,
421419,
426775,
426855,
429673,
},
["Bendición de las Agujas"] = {
290216,
},
["Bendición de las Agujas superior"] = {
290217,
},
["Transmutado"] = {
290218,
290597,
290598,
290883,
290884,
290886,
290906,
290907,
290908,
290909,
290910,
290911,
290916,
290917,
290918,
290919,
290920,
290921,
290922,
290923,
290924,
290925,
290926,
290927,
290928,
290929,
290930,
290931,
290932,
290933,
290934,
290935,
290936,
290937,
290938,
290939,
290940,
290941,
290942,
290943,
290944,
290945,
290946,
290947,
290948,
290949,
290950,
290951,
290952,
290953,
290954,
290956,
290957,
290958,
290959,
290960,
290961,
290962,
290963,
290964,
290965,
290966,
290967,
290968,
290969,
290970,
290974,
290975,
290976,
290977,
290978,
290979,
290980,
290981,
290982,
290983,
290984,
290985,
290986,
290987,
290988,
290989,
290990,
290991,
290992,
290993,
290994,
290995,
290996,
290997,
290998,
290999,
291000,
291001,
291002,
291003,
291004,
291005,
291006,
291007,
291008,
291009,
291010,
291011,
291012,
291013,
291014,
291015,
291016,
291017,
291018,
291019,
291020,
291021,
291022,
291023,
291024,
291025,
291026,
291027,
291028,
291029,
291030,
291031,
291032,
291033,
291034,
291035,
291036,
291037,
291038,
291039,
291040,
291041,
291042,
291043,
291044,
291045,
291046,
291047,
291048,
291049,
291050,
291051,
291052,
291053,
291054,
291055,
291056,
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
291680,
291681,
291682,
291683,
291684,
291685,
291686,
291687,
291688,
291689,
291690,
291691,
291692,
291693,
291694,
291695,
291696,
291697,
291698,
291699,
291700,
291701,
291702,
291703,
291704,
291705,
291706,
291707,
291708,
291709,
291710,
291711,
291712,
291713,
291714,
291715,
291716,
291717,
291718,
291719,
291720,
291721,
291722,
291723,
291724,
291725,
291726,
291727,
291728,
291729,
291730,
291731,
291732,
291733,
291734,
291735,
291736,
291737,
291738,
291739,
291740,
291741,
291742,
291743,
291744,
291745,
291746,
291747,
291748,
291749,
291750,
291751,
291752,
291753,
291754,
291755,
291756,
291757,
291758,
291759,
291760,
291762,
291763,
291764,
291765,
291766,
291767,
291772,
291773,
291774,
291775,
291776,
291777,
291778,
1237987,
1237988,
},
["Bendición de las Agujas poderosa"] = {
290220,
},
["Granada de añublo neutralizado"] = {
290225,
},
["¡Hazla girar!"] = {
290226,
290251,
290262,
290265,
},
["Frente de guerra: La batalla por Costa Oscura"] = {
290228,
290253,
},
["Estampar moneda"] = {
290234,
290235,
},
["Marcar al maestro como retirado"] = {
290238,
},
["Pericia del manitas mayor"] = {
290240,
},
["Senda dorada"] = {
290243,
290244,
},
["Luz del mar"] = {
290249,
},
["Regalo ancestral"] = {
290254,
290641,
},
["Jinete de meca"] = {
290255,
290256,
},
["Mochila de escapatoria dañada"] = {
290259,
},
["Artillería sin explotar"] = {
290260,
},
["Sostener yelmo"] = {
290261,
359486,
},
["Regalo de los loa"] = {
290263,
290264,
},
["Energía máxima"] = {
290275,
1249332,
1249339,
1249340,
1249341,
1249342,
1249343,
1249344,
1249345,
1249347,
1249348,
},
["Recuerdo de los Altonato"] = {
290279,
290280,
290283,
},
["Furia de la Guerrera Nocturna"] = {
290285,
319712,
338295,
},
["Alaportentosa 2.0"] = {
290328,
},
["Desengarzar gema"] = {
290333,
},
["Corona de opulencia"] = {
290334,
},
["El sabor de la victoria"] = {
290337,
290340,
292137,
},
["Wear Winter Veil Hat, Red, Citizens Brigade [DNT]"] = {
290344,
},
["Transición de Jaina al iceberg"] = {
290346,
},
["Escena de cámara de prueba"] = {
290348,
294056,
},
["Destrozo de sombra"] = {
290360,
},
["Destrozo velado"] = {
290361,
},
["Recuerdos de la comandante firme "] = {
290362,
},
["Bloqueador de montura chispabot"] = {
290363,
},
["Ámbar del ocaso"] = {
290364,
290397,
},
["Zafiro de resplandor"] = {
290365,
},
["Vientos gélidos de comandante"] = {
290366,
},
["Esmeralda de vigor"] = {
290367,
},
["Diamante de sustento"] = {
290370,
},
["Topacio estrellado"] = {
290371,
},
["Turmalina crepitante"] = {
290372,
},
["Bazofia antimagia"] = {
290374,
},
["Bendición de las flores"] = {
290376,
},
["Ira temeraria"] = {
290377,
365187,
369806,
369807,
370094,
},
["Roca de vida"] = {
290378,
},
["General Defensive Passive - Mail"] = {
290393,
295529,
},
["Efecto de ralentización"] = {
290409,
},
["Teletransporte al transporte"] = {
290419,
},
["Aura de guardián de Zekhan"] = {
290440,
},
["Teletransporte a la Colina de Vistalonga"] = {
290452,
},
["Robot de combate campeón"] = {
290460,
},
["Puñetazo potente"] = {
290462,
},
["Pasos energizados"] = {
290463,
},
["Interferencia de robot de combate"] = {
290465,
},
["Legado de los Shu'halo"] = {
290470,
291621,
},
["Morcilla de Boralus"] = {
290471,
290472,
290473,
},
["Modificador de bloqueo"] = {
290475,
},
["Juego de té aojador"] = {
290483,
290790,
291140,
291141,
},
["Mano del protector"] = {
290492,
315924,
},
["Invocaciones de santuario antiguo"] = {
290503,
},
["Espectral"] = {
290506,
344739,
346603,
},
["Teletransporte a vuelo de bombardero"] = {
290509,
},
["Destrucción de barrera"] = {
290510,
398186,
},
["Retado recientemente"] = {
290512,
},
["Mota de poder antigua"] = {
290513,
290516,
290517,
290518,
},
["Flag Quest - Battletorn Blue"] = {
290520,
},
["Impactronador 5000"] = {
290524,
290525,
290529,
290560,
290592,
290628,
296296,
},
["Disminuido"] = {
290556,
},
["Piezas que faltan"] = {
290576,
},
["Cuchillo de Bwonsamdi"] = {
290578,
},
["Fijar al más cercano"] = {
290585,
290589,
1217657,
},
["Acribillador volátil"] = {
290587,
290642,
290643,
290651,
293083,
300892,
},
["Arma 4"] = {
290588,
290611,
290612,
290638,
},
["Repotenciador de robot"] = {
290594,
290600,
291809,
298667,
},
["Cuernoatroz de cruzado"] = {
290608,
},
["El juego de los caparazones maestro"] = {
290618,
},
["Corazones flotantes"] = {
290620,
333622,
382291,
},
["Prisión de piedra"] = {
290623,
353983,
1304171,
},
["Parálisis necrótica"] = {
290624,
308511,
},
["Descomposición propagadora"] = {
290625,
332125,
},
["Aullido debilitante"] = {
290626,
},
["Lanzador de fuegos artificiales de azerita"] = {
290627,
291134,
},
["Tierra"] = {
290630,
396246,
396247,
396248,
405656,
405657,
},
["Recibir espada"] = {
290633,
292237,
},
["Estandarte de guerra de llamamiento"] = {
290636,
291080,
291082,
291083,
291087,
291098,
291101,
291138,
291139,
},
["Efecto visual de Lluvia de sanación"] = {
290646,
},
["Conocimiento oscuro"] = {
290648,
},
["Piezas sueltas"] = {
290661,
},
["Portal a Zuldazar"] = {
290662,
290669,
429298,
464560,
1230162,
1230163,
},
["Impacto de chispa"] = {
290668,
},
["Orgrimmar: Portal de la Horda a Zuldazar"] = {
290670,
},
["Derribo de la nave"] = {
290682,
},
["Activando mecanismo de aflicción"] = {
290683,
},
["Victoria de Cocina: imposible"] = {
290687,
},
["Brillo dorado"] = {
290688,
455486,
},
["Mosca marina dorada"] = {
290697,
290703,
290707,
},
["Teletransporte a Uldir"] = {
290698,
290842,
},
["Unmasking the False Boss Accept"] = {
290702,
},
["Invocar meca"] = {
290709,
},
["\"Mejoramentes\" goblin"] = {
290711,
},
["Unidad aérea R-21/X"] = {
290718,
},
["Anillo de compromiso de azerita"] = {
290719,
},
["Aullido atronador"] = {
290720,
},
["Mosca marina germinante"] = {
290727,
290748,
290750,
},
["Mosca marina radiante"] = {
290728,
290746,
290751,
},
["Recibir bastón"] = {
290729,
292698,
},
["Brillo de azerita"] = {
290745,
},
["Brillo de hierba"] = {
290747,
},
["Mosca marina hinchada"] = {
290752,
290753,
294199,
294200,
},
["Ataque orco"] = {
290757,
},
["Invocar meca 2"] = {
290765,
},
["Invocar meca 3"] = {
290766,
},
["Modo de combate"] = {
290772,
},
["Modo de viaje"] = {
290775,
},
["Reiniciar lucha de orcos"] = {
290782,
},
["Mofa"] = {
290797,
},
["Delirio cacofónico"] = {
290815,
},
["Acontecimiento detonador"] = {
290816,
},
["Entrar a la cámara"] = {
290821,
},
["Construction - Gears Visual - Drill Rig"] = {
290823,
},
["Agenda de construcción: Torreta de llamas 1"] = {
290824,
},
["Estado del mundo"] = {
290830,
300757,
300935,
},
["Donar monedas (100) - Torreta de llamas 1"] = {
290846,
},
["Crear mena caliente"] = {
290855,
},
["Esquema: sup3rllave"] = {
290863,
},
["Forjando yunque"] = {
290870,
},
["Moldeando metal"] = {
290874,
291238,
291248,
291251,
},
["Colocar 1 pieza < 10"] = {
290877,
},
["Huida glacial"] = {
290878,
},
["Energía limitada"] = {
290888,
},
["Asiento de la prueba"] = {
290891,
},
["Colocar 10 piezas (crear)"] = {
290893,
},
["Colocar 10 piezas (reponer)"] = {
290894,
},
["Estatuilla"] = {
290896,
296663,
},
["Dino de cuerda"] = {
290897,
},
["Poder del océano"] = {
290898,
291107,
291108,
297063,
297064,
297065,
297066,
},
["Glow OLD DELETE"] = {
290899,
},
["¡Atención!"] = {
290901,
290904,
330552,
330554,
},
["DEBUG - Mirar a la derecha"] = {
290903,
},
["Reiniciar lucha de Jenkins"] = {
290914,
},
["Selección de espíritu"] = {
290973,
},
["Invocar Colisión de muro"] = {
291059,
291219,
},
["Corrosión de muerte"] = {
291060,
291061,
},
["Summon Microbot OLD DELETE"] = {
291063,
},
["Puente mecánico"] = {
291065,
291180,
},
["Evento de espíritu - Kodo"] = {
291070,
293984,
},
["Evento de espíritu - Corneja"] = {
291071,
},
["Evento de espíritu - Zancudo de llanura"] = {
291072,
293977,
},
["Evento de espíritu - Gacela"] = {
291073,
293976,
},
["Piedra de alquimista sanguinaria"] = {
291084,
},
["Piedra de alquimista imbuida"] = {
291085,
},
["Piedra de alquimista blasonada"] = {
291086,
},
["Lentes sintéticas imbuidas"] = {
291089,
},
["Lentes sintéticas blasonadas"] = {
291090,
},
["Gafas entrelazadas imbuidas"] = {
291091,
},
["Gafas entrelazadas blasonadas"] = {
291092,
},
["Lentes bifocales biónicas imbuidas"] = {
291093,
},
["Lentes bifocales biónicas blasonadas"] = {
291094,
},
["Óptica ortogonal imbuida"] = {
291095,
},
["Óptica ortogonal blasonada"] = {
291096,
},
["Contener demosaurio"] = {
291124,
},
["Reproducir cinemática"] = {
291125,
},
["\"Necessity is the MOTHER\" On Abandon"] = {
291131,
},
["Summon Pestbot OLD DELETE"] = {
291149,
},
["Reproducir música"] = {
291152,
291157,
291158,
291159,
291160,
291161,
},
["Iniciar actualización v2"] = {
291155,
},
["Robot llave de repetición energizado"] = {
291178,
},
["Equipado con una llave"] = {
291179,
303142,
473144,
},
["Listo para taladrar"] = {
291181,
},
["Summon Ambidextrous Drillbot OLD DELETE"] = {
291182,
},
["Descarga desguazadora"] = {
291188,
291190,
292481,
},
["Invocar Atornillador oxidado"] = {
291189,
},
["Examinar robot"] = {
291192,
},
["Acción giratoria"] = {
291194,
},
["Crear 3 piezas de repuesto"] = {
291195,
},
["Cargado de electricidad"] = {
291196,
401223,
},
["Agenda de construcción: Estación de carga 1"] = {
291197,
},
["Señor Tenacitas"] = {
291203,
},
["Mecanolobo asesinado"] = {
291204,
291205,
},
["Haciendo chatarra"] = {
291207,
},
["Activaciones de consola de puerta"] = {
291209,
},
["Aniquilador de café"] = {
291210,
},
["\"One-Way Ticket to the Heart\" On Abandon"] = {
291211,
},
["Donar piezas de repuesto (250) - Estación de carga 1"] = {
291213,
},
["Picotín"] = {
291214,
},
["Ranita"] = {
291215,
},
["Donar célula de energía (1) - Estación de carga 1"] = {
291216,
},
["Té de azerita"] = {
291221,
},
["Escamillas"] = {
291223,
},
["Arco iris"] = {
291224,
},
["temp"] = {
291225,
},
["Bombardeo Arcano salvaje"] = {
291228,
291229,
},
["Cancelar Reino de los espíritus"] = {
291232,
},
["Cargando célula de energía"] = {
291234,
294527,
},
["\"One-Way Ticket to the Heart\" Wrap Up"] = {
291235,
},
["Conclusión de \"Un billete de ida al corazón\", cámara vieja"] = {
291236,
},
["Disfraz de Grizzek"] = {
291244,
},
["Invocar trogg"] = {
291245,
291473,
},
["Force Cast: Self and Summons 1"] = {
291246,
},
["Hecho chatarra"] = {
291254,
},
["Invocar jefe trogg"] = {
291255,
},
["Metal calentado: disolver"] = {
291265,
},
["Engendrar metal calentado"] = {
291266,
},
["Siguiendo al líder"] = {
291269,
},
["Yunque de Khaz'gorian - Inicio de disolución"] = {
291270,
},
["Efectos de baba de esqueleto"] = {
291271,
},
["Activar consola"] = {
291272,
444901,
1231394,
},
["Invocar girocóptero de expedición"] = {
291274,
},
["Vegetales infestados"] = {
291275,
},
["Calabaza mogu infestada"] = {
291277,
},
["Cazador Akana"] = {
291281,
294052,
},
["Yunque creado"] = {
291282,
},
["Invocar metal calentado"] = {
291292,
},
["Rompecódigo"] = {
291294,
},
["Protección de mente"] = {
291295,
},
["Piedrasalmuera ígnea"] = {
291301,
},
["Piedrasalmuera ámbar"] = {
291304,
},
["Piedrasalmuera de jade"] = {
291305,
},
["Piedrasalmuera azur"] = {
291309,
},
["Piedrasalmuera violeta"] = {
291310,
},
["Otorgar yunque"] = {
291312,
},
["Liberar a Ormhun"] = {
291313,
},
["Piezas de robot"] = {
291315,
291333,
291379,
291393,
291997,
},
["Locura: Murmullo incontrolable"] = {
291317,
},
["Salir de visión"] = {
291330,
291611,
295020,
295021,
295250,
299193,
470890,
1235231,
1277447,
},
["Locura: Desconfiado"] = {
291337,
},
["Locura: Bebedor de sangre"] = {
291341,
},
["Cristal colocado"] = {
291350,
},
["Eliminar sigilo"] = {
291359,
},
["Minería de piedrasalmuera"] = {
291360,
},
["Politransfigurado"] = {
291362,
},
["Vasija sacralizada del caminaespíritus"] = {
291371,
},
["Luz aclaratoria"] = {
291374,
},
["Agenda de construcción: Equipo de excavación 1"] = {
291375,
},
["Donar piezas de repuesto (25) - Equipo de excavación 1"] = {
291377,
},
["Warlords Timewalking Marker"] = {
291378,
},
["Arcada oscura"] = {
291382,
},
["Donar célula de energía (1) - Equipo de excavación 1"] = {
291385,
},
["Invocar a Darius"] = {
291389,
291390,
292331,
},
["Efusión oscura"] = {
291394,
291400,
},
["Tirando de cable alfa"] = {
291395,
294916,
},
["Cable energizado"] = {
291397,
291404,
291456,
291459,
292921,
292922,
294960,
294962,
304484,
304486,
304490,
304491,
311328,
},
["Tirar de cable energizado completado"] = {
291398,
},
["Explosión tétrica"] = {
291406,
},
["Aura de Explosión tétrica"] = {
291408,
},
["Recolector oscuro/tétrico"] = {
291409,
},
["Mecaárbol gaviotil"] = {
291410,
},
["Mecaenjambre gaviotil"] = {
291414,
},
["Mecagaviota enana"] = {
291415,
291418,
},
["Emisión oscura"] = {
291416,
},
["Balada del viejo marinero"] = {
291417,
},
["Según las normas - Abandono"] = {
291419,
},
["Torrente umbrío"] = {
291420,
291422,
291423,
291428,
291438,
409612,
409613,
409614,
409615,
409616,
1294023,
},
["Invocar corgi"] = {
291424,
},
["Invocar festín"] = {
291425,
},
["Invocar gallina"] = {
291426,
},
["Invocar avispón"] = {
291427,
},
["Invocar tortuga"] = {
291429,
},
["Invocar medusa"] = {
291431,
},
["Invocar sapo"] = {
291432,
},
["Fijar cable alfa"] = {
291433,
},
["Restos umbríos"] = {
291434,
},
["Poza de cordura"] = {
291435,
293072,
},
["Seleccionar pista"] = {
291439,
},
["Factótum"] = {
291442,
333910,
},
["Raza aliada: trol Zandalari"] = {
291443,
},
["Seguridad"] = {
291444,
291445,
},
["Cancelar cable energizado"] = {
291446,
},
["Chispas de cable energizado"] = {
291448,
},
["Excavación exploratoria"] = {
291454,
297332,
300938,
},
["Misiles de cable energizado"] = {
291455,
291457,
292923,
294982,
304485,
304487,
304492,
304493,
311329,
},
["Tirando de cable beta"] = {
291458,
},
["Fijar cable beta"] = {
291461,
},
["Crear silla de montar sañosa"] = {
291466,
},
["Quemadura Arcana"] = {
291474,
291475,
291476,
291477,
291479,
291480,
1222202,
},
["Ataque maestro"] = {
291481,
},
["Mecanorreptador oxidado"] = {
291492,
},
["Start RTC - Gnome Vault"] = {
291496,
296696,
},
["Gestor de evento de muerte"] = {
291497,
1246119,
},
["Energía de resurrección de cordura"] = {
291498,
291499,
},
["Acción extra: Descargar"] = {
291505,
},
["Guía de ancestro"] = {
291508,
305138,
305140,
},
["Perla de sangre"] = {
291510,
},
["Garrapétrea"] = {
291513,
},
["Lanzando"] = {
291514,
291624,
291784,
291785,
291786,
295851,
298979,
307894,
307895,
308175,
364685,
452524,
452530,
452543,
452563,
456128,
1214702,
1277715,
1291389,
1291602,
},
["Espíritu díscolo"] = {
291515,
},
["Cometa"] = {
291517,
},
["Defendiendo a MADRE"] = {
291518,
},
["Cancelar defensa de MADRE"] = {
291519,
},
["Trampa de chatarra"] = {
291524,
291552,
291554,
378041,
396650,
},
["Baoh-Xi"] = {
291533,
},
["Buscaviento azur"] = {
291537,
},
["Raya de las mareas de los Desencadenados"] = {
291538,
},
["Client Scene - Intro - Fade In/Out"] = {
291541,
},
["Dejar el libro"] = {
291543,
291546,
},
["Espíritu de la primavera"] = {
291547,
},
["Cría de plaga Kor'thik"] = {
291548,
},
["Aguijonero del Resplandor Ámbar"] = {
291549,
},
["Engendro de Garalon"] = {
291553,
},
["Ruptura de tormenta"] = {
291558,
374621,
374622,
378859,
378860,
389870,
389873,
},
["Explosión de trampa de chatarra"] = {
291559,
396658,
},
["Cría orgullosa voraz"] = {
291560,
},
["Invocar tierra esclavizada"] = {
291563,
},
["Atuendo de Roadtrogg"] = {
291564,
},
["Saltar al desguazador"] = {
291569,
},
["Caja fuerte cerrada"] = {
291572,
},
["Destrozado por la tormenta"] = {
291576,
},
["Explosión de oro"] = {
291578,
},
["Cadenas de makrura"] = {
291581,
},
["Montón de oro"] = {
291586,
434613,
434732,
434771,
434772,
434857,
434871,
437365,
437366,
447105,
451886,
452963,
452965,
452966,
452967,
452968,
452969,
452970,
452971,
457256,
457258,
457259,
1216297,
1227528,
1247249,
1282108,
},
["Servos de hologramificación"] = {
291589,
},
["Hati renacido"] = {
291590,
292689,
},
["Robot desguazado"] = {
291591,
},
["Encantar máscara vudú"] = {
291593,
},
["Marcar espíritu"] = {
291594,
},
["Borrar recuerdo"] = {
291595,
},
["Núcleo de energía cibergenética-500S"] = {
291598,
},
["Cargador de emergencia"] = {
291600,
},
["Abandonar reino de los espíritus"] = {
291607,
},
["Purificar recuerdos"] = {
291610,
471034,
},
["Garito de Bizmo"] = {
291617,
},
["Reencantando"] = {
291620,
},
["Hijos del mar"] = {
291622,
},
["Enjambre de anguilas"] = {
291623,
291811,
291830,
291831,
},
["Velocidad modificada"] = {
291625,
},
["Prototipo de hechizo de entrenamiento"] = {
291627,
},
["Desestimación"] = {
291628,
291843,
},
["Client Scene - Intro - Teleport Player to Book Dungeon"] = {
291641,
},
["Donar monedas (100) - Dispositivo de recuperación"] = {
291761,
},
["Defensa de pilón"] = {
291768,
},
["Agenda de construcción: Dispositivo de recuperación inactivo"] = {
291769,
},
["[DNT] Credit - Clue Found"] = {
291779,
},
["Reencantando máscara vudú"] = {
291781,
},
["Controlado por la visión"] = {
291782,
300686,
300689,
},
["Eliminación de Alteración de fase"] = {
291787,
},
["Llave de roboarcón"] = {
291788,
},
["Gramófono de Pernoóxido"] = {
291789,
},
["Fibras de chaqueta negra"] = {
291797,
},
["Espía de la Horda"] = {
291798,
},
["Aburrido"] = {
291800,
417892,
},
["Flema de sala VIP"] = {
291803,
},
["Lord Winifred Browne"] = {
291804,
},
["Maestro de las Sombras O'Flannerty"] = {
291805,
},
["Grant Lazarby"] = {
291806,
},
["Enviar"] = {
291808,
},
["Temporizador de evento"] = {
291810,
304938,
},
["Conversación de declaraciones iniciales"] = {
291828,
},
["Mecánico (se puede reparar)"] = {
291834,
},
["Orbe de plasma"] = {
291835,
291915,
},
["Invocar orbe de plasma"] = {
291837,
},
["Daño autoinfligido 1%"] = {
292292,
},
["Pavés lustroso de anulación sistemática de trastornos Arcanos"] = {
291838,
},
["Recalibración"] = {
291839,
291845,
291856,
291865,
296243,
302377,
302378,
363152,
},
["[DNT] Ping Baine"] = {
291840,
},
["[DNT] Horn"] = {
291841,
},
["[DNT] Event - Spawn Zelling"] = {
291842,
},
["Eliminar ligamentes"] = {
291844,
},
["[DNT] Event - Set Sail"] = {
291846,
},
["Sha Battle Pet AoE Dummy"] = {
291847,
},
["[DNT] Set Sail"] = {
291848,
291849,
},
["Abrir grilletes"] = {
291851,
},
["Aporreando puerta"] = {
291852,
},
["Necesita energía"] = {
291853,
},
["Reemplazando célula de energía"] = {
291854,
300431,
},
["Aceptar Resolver el misterio"] = {
291857,
},
["Escribir carta"] = {
291858,
},
["Lanzar mecachuche"] = {
291863,
},
["Minería makrura"] = {
291866,
},
["Mecachuche"] = {
291869,
},
["Invocar a maestro manitas Sobrechispa"] = {
291870,
291871,
298181,
},
["Revoltijo cúbico"] = {
291872,
},
["Calibrar acelerador de vuelo"] = {
291873,
},
["Invocar a Gila Cruzacables"] = {
291876,
291877,
},
["Explosión de pulsos"] = {
291878,
},
["Invocar a arqueomanitólogo"] = {
291882,
291883,
291884,
291885,
291911,
291912,
291932,
291933,
291934,
292630,
},
["Entrar a la cámara pt. 3"] = {
291886,
},
["Fuego a la izquierda"] = {
291887,
},
["Drenar cordura"] = {
291897,
291898,
295957,
306358,
},
["Fuego al frente"] = {
291905,
},
["Fuego a la derecha"] = {
291906,
},
["Mineral de azerita"] = {
291924,
},
["Desenfrenado"] = {
291926,
298473,
352263,
352844,
352854,
},
["Bendición de Goldrinn"] = {
291927,
},
["Megadescarga"] = {
291928,
291939,
292064,
292264,
292267,
},
["Ocultándose tras la chatarra"] = {
291931,
291937,
291940,
},
["Nube de polvo terráneo de Uróboros básica"] = {
291935,
},
["Nube de polvo Arcano de Uróboros básica"] = {
291936,
},
["Rastrea esto"] = {
291942,
},
["Abrir la primera puerta"] = {
291945,
},
["Soltar llamas"] = {
291946,
291949,
},
["Patata asada"] = {
291947,
},
["Esencia de desesperación"] = {
291948,
},
["Enrabietándose"] = {
291950,
},
["Dañar cubos"] = {
291951,
295497,
296095,
},
["Destruir cubos"] = {
291952,
296096,
},
["Bomba de chatarra"] = {
291953,
302183,
302195,
302199,
419926,
419929,
419930,
419931,
1286942,
},
["Atuendo de embrollarrocas"] = {
291956,
},
["Teletransporte a Mecandria (seguro)"] = {
291957,
},
["Atuendo de hiladora embrollarrocas"] = {
291958,
},
["Explosión PEM"] = {
291961,
},
["Tecnología de sigilo"] = {
291964,
},
["Salto explosivo"] = {
291967,
291972,
291973,
292020,
292022,
292031,
292035,
306001,
306004,
306010,
430687,
},
["Monólogo execrable"] = {
291974,
},
["Membrana rica en oxígeno"] = {
291977,
},
["Ensillando"] = {
291979,
291980,
291984,
291990,
297193,
443898,
443899,
},
["Transportador ultraseguro: Mecandria"] = {
291981,
291987,
},
["Teletransporte a Mecandria (planeador)"] = {
291983,
},
["Planeador de emergencia ultraseguro"] = {
291985,
},
["Teletransporte a Mecandria (cumbre de la montaña)"] = {
291986,
},
["Llevando caja de herramientas"] = {
291989,
},
["Marcador de inicio"] = {
291998,
},
["Camino real"] = {
292002,
},
["Fuente de agua"] = {
292003,
},
["Contrato de sangre: Derramamiento de sangre"] = {
292012,
292013,
},
["Client Scene - Intro - Hide Player"] = {
292016,
},
["Fin de disolver de fantasma"] = {
292019,
},
["Locura: Pie pesado"] = {
292021,
306579,
},
["Alabar"] = {
292044,
337842,
},
["Ha donado para torretas de llamas"] = {
292046,
},
["Legado de Gilneas"] = {
292047,
313601,
},
["Ha donado para estaciones de carga"] = {
292049,
},
["Ha donado para equipos de excavación"] = {
292050,
},
["Invocar mascota técnica chatarrera"] = {
292053,
},
["Equipo de guerrero"] = {
292059,
},
["Trampa de grasa"] = {
292061,
},
["Avanzada"] = {
292067,
333693,
450384,
},
["Toldo"] = {
292068,
},
["Fundidor"] = {
292069,
},
["Lanzar a compañero"] = {
292071,
},
["Controlador de chatarrobot"] = {
292078,
},
["Pegote de grasa"] = {
292085,
},
["Piedra de hogar de la avanzada"] = {
292103,
},
["Cañón de cazador asesino"] = {
292104,
310444,
},
["Arthur Vientos Alisios"] = {
292105,
},
["Teletransporte a: Torghast"] = {
292112,
},
["Cofre brillante"] = {
292114,
300337,
300344,
300345,
306850,
306851,
306852,
306853,
306854,
},
["Desaparición de Animkit"] = {
292118,
},
["No a la izquierda"] = {
292122,
},
["No a la derecha"] = {
292123,
},
["Azerita detectada"] = {
292124,
},
["Profundidades Lúgubres"] = {
292127,
},
["Biomasa radiante"] = {
292138,
295412,
},
["Seguir a Shaw"] = {
292145,
},
["Crear clon de Nola"] = {
292147,
},
["Reproducir escena ZDB"] = {
292153,
},
["Espina tóxica"] = {
292159,
292162,
292167,
298052,
},
["Tocando"] = {
292181,
292191,
292192,
294932,
326640,
326643,
326664,
},
["Locura: Huida de la mente débil"] = {
292186,
},
["Alga tigre"] = {
292187,
},
["Disfraz de Junkrete"] = {
292189,
},
["Quedarse quieto"] = {
292198,
},
["Marcar a actores"] = {
292202,
},
["Invocar ardilla curiosa"] = {
292204,
},
["Nube bioluminiscente"] = {
292205,
302135,
},
["Láser de azerita"] = {
292206,
},
["Láser de azerita: rango 4"] = {
292207,
},
["Conducta inapropiada"] = {
292208,
292209,
292210,
292211,
},
["Activador de escolta"] = {
292213,
},
["No despertar a Naralex"] = {
292214,
},
["Reclutar seguidor"] = {
292215,
299495,
300117,
},
["Set Health (Random 15%-25%)"] = {
292219,
},
["[DNT] Dorian Randomizer"] = {
292221,
},
["Furia de la tempestad"] = {
292225,
388424,
388425,
},
["Tacos"] = {
292228,
},
["[DNT] Complete"] = {
292231,
292233,
297460,
297461,
418275,
420656,
467524,
1258849,
},
["Palpos bioeléctricos"] = {
292232,
292247,
297932,
305330,
305405,
305406,
},
["Deflagración litoral"] = {
292234,
},
["Client Scene - Outro - Spawn Avatar"] = {
292236,
},
["Piedra de jefe 1"] = {
292239,
},
["Entomofobia"] = {
292240,
},
["Avatar Spawn Cosmetic"] = {
292241,
},
["Locura: Ilusión óptica"] = {
292244,
},
["Pulso bioeléctrico"] = {
292245,
292246,
},
["Play RTC: Magni Meets MOTHER"] = {
292249,
292250,
292262,
},
["Cancelar Inconsciente"] = {
292251,
},
["Listo para comer"] = {
292253,
},
["Aparición de sangrador"] = {
292254,
},
["Exceso oscuro"] = {
292260,
292261,
},
["Lanzar caparazón de tortuga"] = {
292263,
292287,
},
["Reacción de activación de consola"] = {
292265,
},
["Etapa 0 - Seleccionar agua"] = {
292271,
305285,
},
["Etapa 0 - Seleccionar fuego"] = {
292272,
},
["Etapa 0 - Seleccionar tierra"] = {
292273,
},
["Frost Bolt - Sound Test - (TEMP)"] = {
292275,
},
["Slinging Ink - Trial Canceled"] = {
292276,
},
["Etapa 1 - Seleccionar agua"] = {
292283,
},
["Etapa 1 - Seleccionar fuego"] = {
292284,
},
["Etapa 1 - Seleccionar tierra"] = {
292285,
},
["Etapa 1 - No seleccionar ninguno"] = {
292286,
},
["[DNT] Chatty Arthur 01"] = {
292288,
},
["Protocolo noventa y nueve"] = {
292290,
},
["Marcar a Mylune"] = {
292296,
},
["Etapa 2 - Reiniciar selecciones"] = {
292298,
},
["Miradas desde abajo"] = {
292307,
305403,
},
["La muerte desde abajo"] = {
292310,
293001,
453916,
},
["El jefe está cerca"] = {
292315,
},
["Inicio de disolver sangre"] = {
292316,
},
["Contrato de sangre: Guardia de sangre"] = {
292320,
292321,
},
["Contrato de sangre: Olvido"] = {
292322,
292323,
},
["Desguazador de chatarra pequeño"] = {
292325,
},
["Colocando receptáculo Drust"] = {
292338,
},
["Llamar a Stanley"] = {
292339,
},
["Aún no hay vuelo"] = {
292341,
},
["Supercolisionador"] = {
292352,
292353,
292366,
292367,
297944,
},
["Activación de puerta"] = {
292355,
302470,
344617,
344996,
344997,
344998,
},
["Abrazo de Akunda"] = {
292359,
292474,
},
["Abrazo de Bwonsamdi"] = {
292360,
292380,
},
["Abrazo de Pa'ku"] = {
292361,
292463,
},
["Abrazo de Gonk"] = {
292362,
},
["Abrazo de Kimbul"] = {
292363,
292473,
},
["Abrazo de Krag'wa"] = {
292364,
292486,
},
["Sellar pesadilla"] = {
292365,
},
["Gizmomática patentada de Pascal-R3Y"] = {
292372,
},
["Salir de gesta"] = {
292382,
306688,
315326,
},
["Finalización de \"Un billete de ida al corazón\""] = {
292384,
292386,
},
["En gesta"] = {
292401,
401255,
},
["Raya de las mareas ankoan"] = {
292407,
},
["Flor de roca"] = {
292408,
},
["Beso de serpiente"] = {
292409,
},
["Flor del rey"] = {
292410,
},
["Raya hinchada azsh'ari"] = {
292419,
},
["Raíz de lodo"] = {
292423,
},
["Hoja de mar"] = {
292424,
},
["Flosmarea"] = {
292425,
},
["Añadir a gesta"] = {
292429,
1286248,
},
["Anims: Run/Fly/Swim/Walk/Sprint -> Stand"] = {
292432,
},
["Fracaso de gesta"] = {
292436,
},
["Cerrar gesta"] = {
292438,
},
["Sangresencia"] = {
292441,
292442,
},
["Cubierto de grasa"] = {
292443,
},
["Base: azul"] = {
292447,
},
["Inspiración justa"] = {
292460,
},
["Agenda de construcción: misión de Equipo de excavación"] = {
292464,
},
["Santuario de ring de batalla"] = {
292465,
420518,
},
["Sombrero de brujo"] = {
292466,
},
["[DNT] Boat Stops"] = {
292471,
},
["Análisis"] = {
292472,
398015,
438513,
438802,
},
["Agenda de construcción: Circuito"] = {
292476,
},
["Ha donado para circuito"] = {
292477,
},
["Donar piezas de repuesto (25) - Circuito"] = {
292478,
},
["Donar célula de energía (1) - Circuito"] = {
292479,
},
["Invocar a can de chatarra energizado"] = {
292480,
294016,
},
["Construction - Gears Visual - Charging Station"] = {
292484,
},
["Abrazo de los loa"] = {
292492,
292751,
292752,
296451,
},
["Leap to Target - UNUIUSED"] = {
292500,
},
["Caja de anillo de defensa"] = {
292502,
},
["Santurario de caja de anillo de defensa"] = {
292504,
},
["Líquido de limpieza"] = {
292507,
},
["Invocar a jefe de cohetes"] = {
292511,
292512,
},
["Lanzar muelles y piñones"] = {
292520,
},
["Lanzar baterías"] = {
292524,
},
["Lanzar líquido volátil"] = {
292525,
},
["Necesita ingrediente C"] = {
292531,
},
["Necesita ingrediente B"] = {
292532,
},
["Necesita ingrediente A"] = {
292533,
},
["Necesita ingrediente D"] = {
292534,
},
["Legado de Gnomeregan"] = {
292536,
296926,
},
["Mount Construction Tracking Quest 1"] = {
292538,
300599,
},
["Máscara de orco"] = {
292543,
},
["Farol del Festival del Errante"] = {
292544,
},
["Conquista de Arthur"] = {
292559,
292561,
292583,
},
["Un lamento trágico"] = {
292574,
},
["Un punto de vista diferente"] = {
292577,
},
["Hoguera cercana"] = {
292579,
},
["Partículas energizadas"] = {
292585,
},
["Caparazón férreo"] = {
292592,
343062,
},
["Energía robada"] = {
292597,
292605,
},
["Marcar a Tess"] = {
292603,
296498,
296500,
296501,
296505,
},
["Locura: Ahogamiento"] = {
292612,
},
["Donar monedas (20) - Tutorial para Equipo de excavación"] = {
292614,
},
["Refuerzos de la segunda misión"] = {
292617,
},
["Donar monedas (1) - Tutorial para Equipo de excavación"] = {
292618,
},
["Equipo de excavación completado"] = {
292620,
},
["Raza aliada: humano de Kul Tiras"] = {
292621,
},
["Reproducir RTC: Renacimiento de Hati"] = {
292623,
},
["Invocar a Alarian"] = {
292631,
292632,
},
["Marcar Alarian"] = {
292634,
},
["Misiles de relámpagos"] = {
292637,
292638,
},
["Reformar a Hati"] = {
292639,
292660,
},
["Transformación de espíritu de Hati"] = {
292642,
},
["Diálogo de confirmación de especialización Bestias"] = {
292645,
},
["Nimbo tormentoso"] = {
292648,
295157,
295812,
},
["Zapar"] = {
292649,
303403,
303406,
},
["Refuerzo de domesticar a Hati"] = {
292651,
},
["Lluvia nimbo"] = {
292652,
},
["Formando"] = {
292661,
359199,
},
["Formado"] = {
292665,
},
["Locura: Expuesto"] = {
292667,
},
["Entrega especial de Ricket"] = {
292671,
292672,
293066,
293069,
466453,
467787,
467788,
471522,
471530,
},
["Donar monedas (75) - Tutorial para Equipo de excavación"] = {
292676,
},
["Marra de pieles atronadoras"] = {
292677,
292686,
293073,
293076,
},
["Cordura perdida"] = {
292681,
420067,
},
["Apurar misión"] = {
292688,
},
["Campo de invalidación"] = {
292693,
292695,
292719,
303141,
303848,
303850,
304374,
1256010,
1269640,
},
["Invocar Microbot protector"] = {
292694,
292697,
},
["Hoja de furia"] = {
292705,
},
["Azul - V1"] = {
292706,
},
["Azul - V2"] = {
292707,
},
["Azul - V3"] = {
292708,
},
["Tromba de energía"] = {
292713,
368076,
368077,
368243,
},
["Investigación druídica"] = {
292715,
292940,
},
["Amarillo - Base"] = {
292723,
},
["Amarillo - V1"] = {
292724,
},
["Amarillo - V2"] = {
292725,
},
["Amarillo - V3"] = {
292726,
},
["Rojo - Base"] = {
292727,
},
["Rojo - V1"] = {
292728,
},
["Rojo - V2"] = {
292729,
},
["Rojo - V3"] = {
292730,
},
["Esencia de la Furia Titánica"] = {
292731,
},
["Invocar esencia de Hati"] = {
292732,
292762,
292787,
292789,
292791,
292793,
},
["Enderezar situación de Delitha"] = {
292735,
},
["MODODIFICIL"] = {
292741,
292744,
292745,
292746,
292747,
292750,
292781,
292782,
292783,
292784,
292805,
292806,
296468,
296469,
297139,
297140,
},
["Mantener invocación de guardián - Delitha"] = {
292743,
},
["Invocación de guardián - Delitha"] = {
292749,
},
["Recibir maza de dos manos"] = {
292753,
},
["Hacer desaparecer a Hati"] = {
292754,
},
["Recibir rifle de caza"] = {
292755,
},
["Mazmorra de duelo de mascotas: Stratholme"] = {
292759,
302082,
},
["Esencia de Visión de Águila"] = {
292761,
},
["Regresando"] = {
292764,
374292,
1287705,
},
["Delitha cierra el portal"] = {
292765,
},
["Una puntada a tiempo - Delitha arregla la falla"] = {
292766,
},
["Una puntada a tiempo - Hilo sincrónico de Delormi"] = {
292767,
},
["Esencia de Trueno de Elekk"] = {
292786,
},
["Esencia de Cañón de Disparo de Jabalí"] = {
292788,
},
["Esencia de Mordedura de Serpiente"] = {
292790,
},
["Esencia de Sacrificio de Hati"] = {
292792,
},
["Despertar a los cangrejos"] = {
292795,
},
["Lanzar hechizo de teletransporte de Delitha"] = {
292796,
},
["Retraso de tutorial de movimiento"] = {
292799,
},
["Ocultar otros jugadores"] = {
292804,
},
["El mecaoriginador"] = {
292808,
},
["Reinicio del temporizador"] = {
292809,
},
["Migración de cangrejos"] = {
292811,
},
["Migración de limpieza"] = {
292812,
},
["Aura cosmética de Delitha"] = {
292814,
},
["Volar con Plumas"] = {
292819,
292827,
},
["Sacudida mental"] = {
292826,
1216901,
},
["Teletransporte a: Piso A"] = {
292835,
298271,
},
["Teletransporte a: Piso B"] = {
292836,
},
["Teletransporte a: Piso C"] = {
292837,
},
["Teletransporte a: Piso D"] = {
292838,
},
["Teletransporte a: Piso E"] = {
292839,
},
["Teletransporte a: Piso F"] = {
292840,
},
["Teletransporte a: Piso de jefe A"] = {
292842,
},
["Teletransporte a: Piso de jefe B"] = {
292843,
},
["¡Socorro!"] = {
292853,
292854,
},
["Estrés costural - Abandonar hechizo"] = {
292862,
},
["Invocar a Neri"] = {
292865,
301804,
301805,
},
["Escudo cronal"] = {
292868,
},
["Transformación infinita"] = {
292871,
},
["Ataque de baba"] = {
292873,
},
["Baba encuentra objetivo"] = {
292874,
},
["Pasiva de baba"] = {
292876,
},
["Invocar caracol azul"] = {
292877,
},
["Volver a principal"] = {
292879,
},
["Mordedura de tiburón ballena"] = {
292883,
},
["Equipando"] = {
292885,
315271,
},
["Esperando datos"] = {
292886,
},
["Invocar babosa hambrienta"] = {
292887,
},
["Tirando de cable delta"] = {
292905,
},
["NRGIA-100"] = {
292906,
},
["Fragmento de hielo corrupto"] = {
292907,
},
["Toque helado por el Vacío"] = {
292908,
},
["Grilletes"] = {
292910,
294160,
308228,
308229,
316081,
318024,
318192,
330877,
344207,
},
["¡Sistema sobrecargado!"] = {
292915,
474437,
},
["Error 37"] = {
292916,
},
["Pulsar cualquier botón"] = {
292917,
294076,
},
["Fijar cable delta"] = {
292918,
},
["Borrar caché"] = {
292919,
},
["Reiniciar sistema"] = {
292920,
},
["Terreno de Fríosombra"] = {
292939,
},
["Hilo sincrónico"] = {
292946,
},
["Receta: hilo sincrónico"] = {
292948,
},
["Ilusión de conejo"] = {
292954,
},
["Ilusión de fuegos artificiales"] = {
292956,
},
["Re-Energized OLD DELETE"] = {
292969,
},
["Manifestación nauseabunda - Emerger"] = {
292973,
},
["Descarga de habitación"] = {
292978,
},
["Rastreador de poder"] = {
292979,
325852,
331565,
},
["Discípulo de N'Zoth"] = {
292981,
292982,
307234,
307235,
},
["Taxi de Plumas"] = {
292984,
},
["Crear razas primordiales"] = {
292989,
},
["[DNT] Intro Complete"] = {
292992,
},
["Crear códice Dungard"] = {
292995,
},
["Erupción enloquecedora"] = {
292996,
294957,
294963,
295076,
295079,
295414,
295416,
298230,
302145,
316307,
316308,
},
["Llamar a Neri"] = {
292997,
292998,
292999,
295268,
295269,
305307,
306847,
},
["A olfatear"] = {
293009,
},
["Portal: Embajada de Ventormenta"] = {
293013,
1242136,
},
["Cofre de arsenal"] = {
293018,
},
["Dádiva inmortal de Azeroth"] = {
293019,
294650,
294653,
294655,
294951,
295872,
298080,
298081,
298278,
298279,
298280,
},
["Esencia de corazón de llamas"] = {
293020,
},
["Llamar a Vim"] = {
293021,
293213,
293243,
},
["Llamar a Poen"] = {
293022,
293212,
293234,
},
["Elige un amigo"] = {
293023,
},
["Robustez de Obleron"] = {
293025,
298370,
298383,
303846,
308205,
347943,
352100,
},
["Robustez de Obleron x2"] = {
293026,
},
["Robustez de Obleron x3"] = {
293027,
},
["Resguardo inquebrantable"] = {
293030,
296003,
296004,
296031,
296032,
299538,
299539,
299540,
299541,
299544,
310422,
310426,
},
["Pulso de supresión"] = {
293031,
296203,
300009,
300010,
},
["Invocación de la Patrona de la Vida"] = {
293032,
296213,
296214,
296220,
296221,
299510,
299511,
299512,
299513,
299520,
299521,
299943,
299944,
},
["Sentencia de Mecandria"] = {
293033,
301013,
301014,
301017,
301018,
301019,
301057,
301074,
},
["Tirar de baba"] = {
293034,
293497,
},
["Comer objetivo"] = {
293035,
},
["Succión de esencia"] = {
293037,
},
["NRGIA-100 - Bobina Tesla"] = {
293038,
},
["Caracol consumido"] = {
293040,
},
["Palo roto"] = {
293045,
},
["[DNT] Hatchling Growth Bar"] = {
293047,
},
["Dar pellejos al jugador"] = {
293049,
},
["Ardilla amedrentada"] = {
293051,
},
["Ataque frenético"] = {
293052,
},
["Espinazo de raptor"] = {
293053,
},
["Flema helada"] = {
293055,
},
["Algoritmo de detección"] = {
293056,
294313,
},
["[DNT] Kill Credit: Play"] = {
293059,
},
["Muros desmoronados"] = {
293063,
293064,
293065,
},
["Receta: marra de pieles atronadoras"] = {
293067,
},
["Célula de energía cargada"] = {
293070,
},
["Huella de zarpa sospechosa"] = {
293071,
368125,
},
["PNJ amables"] = {
293077,
},
["¡CHILLA!"] = {
293078,
},
["[DNT] Create Fruit"] = {
293079,
},
["[DNT] Kill Credit: Treat"] = {
293080,
},
["[DNT] AICast Pet"] = {
293082,
},
["Montar en Aviash"] = {
293096,
},
["Iniciando carrera"] = {
293103,
293324,
293374,
293375,
293376,
293377,
293378,
293379,
},
["Más vehículos"] = {
293114,
293182,
293183,
293185,
},
["Build-a-pet - Summon unit 1"] = {
293120,
},
["Tambor de poderío primigenio"] = {
293135,
},
["Subrutina: revolucionar"] = {
293136,
},
["Revolucionado"] = {
293142,
},
["Tonk el Terrible"] = {
293150,
},
["Remove Aura-Learn Special Recipes - Make Some Noise"] = {
293161,
},
["Aspirador de pececillos"] = {
293171,
293172,
293178,
293303,
293547,
293556,
293773,
},
["Eliminar mejoras del arsenal"] = {
293188,
},
["Haz ocular 2.0"] = {
293227,
293230,
293335,
293371,
},
["Exit Vehicle (Console 1 - Teleport)"] = {
293235,
},
["Exit Vehicle (Console 1 - Clear World State)"] = {
293236,
},
["Invocar Tanque de pececillos"] = {
293249,
},
["Una tortuga ha llegado al agua"] = {
293252,
},
["Tubería de clasificación de pececillos"] = {
293260,
},
["Proxy de jugador (Consola 1)"] = {
293265,
343957,
},
["Selección de vehículo en curso"] = {
293318,
},
["Proxy de jugador (Consola 2)"] = {
293327,
},
["Proxy de jugador (Consola 3)"] = {
293328,
},
["Proxy de jugador (Consola 4)"] = {
293329,
},
["Proxy de jugador (Consola 5)"] = {
293330,
},
["Proxy de jugador (Consola 6)"] = {
293333,
},
["Proxy de jugador (Consola 7)"] = {
293334,
},
["Proxy de jugador (Consola 8)"] = {
293336,
},
["Exit Vehicle (Console 2 - Teleport)"] = {
293353,
},
["Exit Vehicle (Console 3 - Teleport)"] = {
293355,
},
["Exit Vehicle (Console 4 - Teleport)"] = {
293356,
},
["Exit Vehicle (Console 5 - Teleport)"] = {
293357,
},
["Exit Vehicle (Console 6 - Teleport)"] = {
293358,
},
["Exit Vehicle (Console 7 - Teleport)"] = {
293359,
},
["Exit Vehicle (Console 8 - Teleport)"] = {
293360,
},
["Exit Vehicle (Console 2 - Clear World State)"] = {
293363,
},
["Exit Vehicle (Console 3 - Clear World State)"] = {
293364,
},
["Exit Vehicle (Console 4 - Clear World State)"] = {
293365,
},
["Exit Vehicle (Console 5 - Clear World State)"] = {
293367,
},
["Teletransporte a Cima del Vigía"] = {
293856,
},
["Exit Vehicle (Console 6 - Clear World State)"] = {
293368,
},
["Exit Vehicle (Console 7 - Clear World State)"] = {
293369,
},
["Exit Vehicle (Console 8 - Clear World State)"] = {
293370,
},
["Finalizar carrera (Estado del mundo)"] = {
293388,
},
["Hipnosis prismática"] = {
293404,
},
["Nivel 1"] = {
293406,
430319,
448921,
461219,
1260938,
1260939,
1260940,
1286722,
},
["Nivel 2"] = {
293407,
424519,
448922,
461220,
1260942,
1260943,
1260944,
1286723,
1321496,
1321497,
},
["Nivel 3"] = {
293408,
430320,
448923,
461221,
1260946,
1260947,
1260948,
1286967,
},
["Nivel 4"] = {
293409,
430321,
448925,
457771,
1260950,
1260951,
1260952,
1287584,
},
["Nivel 5"] = {
293410,
430322,
448926,
1260954,
1260955,
1287585,
},
["Bobina Tesla 1 Azul - Área"] = {
293415,
},
["Carga 1"] = {
293417,
},
["A Savage Path Through Time: On Aura Removed Start Quest"] = {
293440,
},
["Esencia oceánica"] = {
293455,
293459,
293464,
293465,
293468,
293475,
293478,
293488,
293489,
},
["Bobina Tesla 2 - Área"] = {
293457,
},
["Carga 2"] = {
293460,
},
["Bobina Tesla 3 - Área"] = {
293466,
},
["Carga 3"] = {
293471,
},
["Bobina Tesla 4 - Área"] = {
293476,
},
["Carga vil con propulsión a cohete"] = {
293482,
293595,
},
["Circuito: Finalizar (Comprobar resultados)"] = {
293484,
},
["¡Aturdido!"] = {
293485,
316298,
316326,
},
["Circuito: Finalizar (primer puesto)"] = {
293486,
},
["Explosión ciclotrónica"] = {
293491,
},
["Fanatismo recién nacido"] = {
293503,
},
["Nivel 6"] = {
293508,
430323,
448927,
1260957,
1260958,
},
["Manifestar pesadillas"] = {
293509,
293517,
293701,
303585,
303609,
303610,
303612,
},
["Hedor a pescado"] = {
293511,
},
["Desmaterializador armónico"] = {
293512,
306393,
312058,
},
["Circuito: Finalizar (segundo puesto)"] = {
293515,
},
["Circuito: Finalizar (tercer puesto)"] = {
293518,
},
["Circuito: Finalizar (cuarto puesto)"] = {
293520,
},
["Circuito: Finalizar (quinto puesto)"] = {
293521,
},
["Circuito: Finalizar (sexto puesto)"] = {
293522,
},
["Circuito: Finalizar (séptimo puesto)"] = {
293523,
},
["Circuito: Finalizar (octavo puesto)"] = {
293524,
},
["Rubí destrozado"] = {
293527,
},
["Presura felina"] = {
293529,
},
["Hacer desaparecer todos los vehículos del circuito"] = {
293530,
},
["Atrapable de tubo de succión"] = {
293537,
},
["Recarga de carrera loca"] = {
293548,
},
["Tortoliana joven: saludo"] = {
293552,
},
["Ola eléctrica"] = {
293573,
293577,
293578,
293579,
},
["Carga de Tonk"] = {
293574,
},
["Rastro de fuego"] = {
293594,
},
["Comunión con Elune"] = {
293603,
},
["Chispa titánica"] = {
293613,
},
["Esencia de ira"] = {
293614,
293615,
},
["Oxigenación automática"] = {
293620,
},
["Piedra de transporte de Silas"] = {
293642,
},
["Resonancia inestable"] = {
293653,
293665,
},
["Agitar el agua"] = {
293656,
},
["Resonancia inestable: Tormenta"] = {
293661,
},
["Resonancia inestable: Océano"] = {
293662,
},
["Resonancia inestable: Vacío"] = {
293663,
},
["Autonomía neural"] = {
293664,
},
["Chispa invasora"] = {
293666,
293830,
293835,
293839,
293841,
},
["Desaparición de óculo"] = {
293668,
},
["Explosión de Matrícula maldita"] = {
293669,
},
["Hoja de cadenas"] = {
293670,
},
["Gafas de peces secretos"] = {
293671,
293698,
293713,
293715,
293719,
293740,
293768,
293769,
293770,
293772,
303719,
303728,
},
["Teletransporte a Atal'gral"] = {
293674,
},
["Teletransporte a Campamento Náufrago"] = {
293675,
},
["Teletransporte a Xibala - Allianza"] = {
293676,
},
["Teletransporte al Puesto Proveescamas"] = {
293679,
},
["Gujas de sierra mecánica"] = {
293680,
},
["Teletransporte a Travesía de Nesingwary"] = {
293681,
},
["Teletransporte al Jardín de los Loa"] = {
293682,
},
["Teletransporte a la Isla Diente Marfil"] = {
293684,
},
["Teletransporte al Templo del Profeta"] = {
293686,
},
["Teletransporte al Gran Sello"] = {
293687,
},
["Teletransporte a Mugambala"] = {
293688,
},
["Teletransporte al Redil Bestia de Guerra"] = {
293689,
},
["Teletransporte a Xibala - Horda"] = {
293690,
},
["Teletransporte a Zeb'ahari"] = {
293693,
},
["Enfundar gujas de sierra mecánica"] = {
293706,
},
["Piador imparable"] = {
293711,
},
["Zancalarga"] = {
293712,
},
["Agarrar pez"] = {
293714,
293771,
300924,
345056,
391129,
},
["Generador interno"] = {
293717,
293718,
},
["Entorpecido"] = {
293721,
},
["Schleimphage Feeding Tracker"] = {
293775,
},
["Modificación de escala -15%"] = {
293787,
},
["Sonido de montaña rusa - Lento"] = {
293788,
},
["Sonido de montaña rusa - Medio [DOES NOT CANCEL]"] = {
293789,
},
["Sonido de montaña rusa - Rápido"] = {
293790,
},
["Sonido de montaña rusa - Muy rápido"] = {
293791,
},
["Sonido de montaña rusa - Escalando"] = {
293792,
},
["Sonido de montaña rusa - Freno en seco"] = {
293793,
},
["Sonido de montaña rusa - Inicio rápido"] = {
293794,
},
["Vial de curado continuo de Silas"] = {
293795,
},
["Corrupción oscura"] = {
293796,
293924,
295155,
300709,
307516,
},
["Sonido de montaña rusa - Eliminar todos"] = {
293797,
},
["Teletransporte al Fuerte Victoria"] = {
293799,
},
["Teletransporte a la Avanzada de Fincagrana"] = {
293800,
},
["Glifo de Luminosidad de Dalaran"] = {
293801,
},
["Teletransporte a las Ruinas de Zul'jan"] = {
293802,
},
["Teletransporte a las Ruinas de Zo'bal"] = {
293803,
},
["Teletransporte a la Cuenca Tenebrosa"] = {
293804,
},
["Viendo la destrucción de Theramore"] = {
293807,
},
["Teletransporte a la Cala Selvamuerta"] = {
293811,
},
["Teletransporte al Santuario de los Devotos"] = {
293812,
},
["Teletransporte a la Avanzada Arenas Calcinadas"] = {
293813,
},
["Teletransporte al Puerto Ruina Pétrea"] = {
293815,
},
["Teletransporte al Sagrario de Vorrik"] = {
293816,
},
["Teletransporte al Refugio Tortuka"] = {
293817,
},
["Teletransporte al Escondrijo Vulpera"] = {
293818,
},
["Teletransporte al Templo de Akunda"] = {
293820,
},
["Teletransporte a Calacualquiera"] = {
293821,
},
["Sonido de montaña rusa - Descenso en picado rápido"] = {
293823,
},
["Gigadescarga"] = {
293827,
},
["Devoramoco 1 alimentado"] = {
293828,
},
["Escudo de arco"] = {
293833,
},
["Centro de la tormenta"] = {
293834,
293855,
},
["Centro del océano"] = {
293836,
293857,
},
["Centro del Vacío"] = {
293837,
293860,
},
["Teletransporte a La Avanzada Pernochispa"] = {
293842,
},
["Teletransporte a la Cala Pescalodo"] = {
293843,
},
["Teletransporte al Puesto Vientoveloz"] = {
293844,
},
["Teletransporte a la Cala Deforestada"] = {
293845,
},
["Teletransporte a Punto del Verdugo"] = {
293846,
},
["Teletransporte a Campamento del Mercader"] = {
293847,
},
["Teletransporte a Albergue del Ocaso"] = {
293848,
},
["Teletransporte a Puesto de Arom"] = {
293849,
},
["Teletransporte a Médano del Halcón"] = {
293850,
},
["Activar ardilla antipersona"] = {
293854,
},
["Ardilla antipersona"] = {
293861,
},
["¡Aumento!"] = {
293862,
},
["Comunión con la Madre Tierra"] = {
293864,
},
["Matrícula maldita"] = {
293867,
},
["Invocar microbot mejorador"] = {
293868,
293869,
},
["Teletransporte a Puertopuente"] = {
293870,
},
["Teletransporte a Punto del Náufrago"] = {
293872,
},
["Teletransporte a Vaderia"] = {
293873,
},
["Campo mejorador"] = {
293874,
293886,
},
["Teletransporte a Residencia Kennings"] = {
293875,
},
["Teletransporte a Hacienda de Norwington"] = {
293876,
},
["Teletransporte a Punto de Vinta"] = {
293877,
},
["Teletransporte a Puerto Saqueo"] = {
293878,
},
["Teletransporte a Puesto Puñopiedra"] = {
293879,
},
["Teletransporte a Avanzada Leñotalado"] = {
293880,
},
["Teletransporte a Mercado Vientos Alisios"] = {
293881,
},
["Teletransporte a Alto del Vigía"] = {
293882,
},
["Teletransporte a Glaciar Menguante"] = {
293883,
},
["Teletransporte a Guarida del Lobo"] = {
293885,
},
["Sonido de montaña rusa - Descenso"] = {
293897,
},
["Brillo de borde claro"] = {
293901,
},
["Heredar espada y escudo"] = {
293902,
},
["Teletransporte a Observatorio Colmipétreo"] = {
293904,
},
["Teletransporte a Pastos Crestacolina"] = {
293905,
},
["Teletransporte a Mirador Machacahierro"] = {
293906,
},
["Teletransporte a Caverna Cielo Caído"] = {
293907,
},
["Teletransporte a Fuerte Guerracolmillo"] = {
293908,
},
["Teletransporte a Cuenca Colmillofunesto"] = {
293909,
},
["Teletransporte a Vista de los Buscadores"] = {
293910,
},
["Teletransporte a Fuerte Daelin"] = {
293912,
},
["Teletransporte a Aldea Muelerroca"] = {
293913,
293918,
},
["Teletransporte a Ribera Inerte"] = {
293914,
},
["Teletransporte a Brennadam"] = {
293915,
},
["Teletransporte a Granja de Hidromiel Mildenhall"] = {
293916,
},
["Teletransporte a Cruce de la Marea"] = {
293917,
},
["Escape de energía"] = {
293921,
1219227,
1228079,
},
["El rey de la chatarra"] = {
293922,
},
["Hendidura del Vacío"] = {
293931,
},
["Poción de prosperidad de Silas"] = {
293945,
293946,
},
["En el arsenal"] = {
293950,
},
["Fustigación del Vacío"] = {
293954,
350159,
451435,
},
["Enraizado por las sombras"] = {
293955,
},
["Piedrafauces"] = {
293956,
294113,
294114,
},
["Vitalidad aumentada"] = {
293958,
},
["Drenar vitalidad"] = {
293960,
293961,
293962,
293963,
293964,
293966,
294008,
294010,
},
["Invocar a robot de chatarra energizado"] = {
293972,
},
["Garrosh: invocar vehículo"] = {
293973,
},
["Evento de espíritu - Aguilón"] = {
293983,
},
["Heredar magia Arcana"] = {
293987,
},
["Cohete altamente explosivo"] = {
293996,
303157,
},
["Caja de música de buscador"] = {
294001,
},
["Fabricando tambores"] = {
294002,
},
["Canción del buscador"] = {
294003,
296057,
},
["Partida dispuesta"] = {
294004,
},
["Máscara de gas trogg"] = {
294006,
},
["Lanzar cohetes altamente explosivos"] = {
294015,
},
["Vitalidad desestabilizada"] = {
294017,
},
["Yelmo trogg 1"] = {
294019,
300624,
},
["Invocar a alimañabot energizado (minus)"] = {
294021,
},
["Invocar a robot de chatarra energizado (minus)"] = {
294023,
},
["Invocar a microbot energizado (minus)"] = {
294024,
},
["Cubierto de aceite"] = {
294025,
},
["Aliento de aceite"] = {
294026,
},
["Frenesí de golpes"] = {
294029,
1217377,
},
["Ajustar salud (Aleatoria 75% - 100%)"] = {
294030,
},
["Chispas en la cabeza"] = {
294033,
},
["¡Enfado!"] = {
294036,
472335,
},
["Zascaviraje"] = {
294037,
},
["Bocadragón real"] = {
294038,
},
["Hundidor mordaz"] = {
294039,
},
["Teletransporte a la Guarida de Neltharion (gesta del CdA)"] = {
294040,
295056,
295069,
},
["Quitar espada y escudo"] = {
294045,
},
["Invocar guardián: Cuerno de Ébano"] = {
294048,
},
["Tonquexplosión"] = {
294051,
},
["Robot muerto"] = {
294054,
},
["Teletransportarse fuera del Camino del Sueño Esmeralda"] = {
294057,
},
["Cohetes altamente explosivos"] = {
294058,
294098,
304319,
396183,
466314,
473436,
473438,
473440,
},
["Invocar a can de chatarra energizado (minus)"] = {
294059,
},
["Susurros de N'Zoth"] = {
294060,
300734,
300736,
314639,
321426,
},
["Picotazo volador"] = {
294061,
294064,
294073,
},
["Invocar a robot de chatarra energizado (élite - chispas en la cabeza)"] = {
294062,
},
["Teletransporte a Tierras Altas Crepusculares"] = {
294068,
300131,
302182,
},
["Aliento de zanahoria nocivo"] = {
294070,
},
["Heredar cuerpo a cuerpo mágico"] = {
294074,
},
["¡Borrar caché!"] = {
294078,
},
["¡Reiniciar sistema!"] = {
294080,
},
["Quitar cuerpo a cuerpo mágico"] = {
294090,
},
["Con mucho ojo"] = {
294092,
},
["Misiles zanahoria"] = {
294094,
294095,
294099,
294102,
},
["Exceso de energía"] = {
294096,
1292280,
1297959,
1297960,
1297965,
},
["NRGIA-100 - Daño periódico"] = {
294097,
},
["Desangrado"] = {
294100,
328897,
356372,
1300794,
1300797,
},
["Mandíbulas metálicas"] = {
294107,
298894,
331548,
},
["Salto electrizante"] = {
294110,
294115,
},
["Sellar fisura"] = {
294116,
294118,
294125,
294132,
294595,
},
["Piedra de elementos"] = {
294117,
},
["Visor del primogénito"] = {
294130,
},
["El equipo rojo"] = {
294136,
295934,
295935,
},
["Armamento de Obleron"] = {
294138,
362182,
},
["Tambores creados"] = {
294139,
294344,
},
["Abrazar la locura"] = {
294140,
294141,
295026,
},
["Poderío primigenio: rapidez del gato"] = {
294142,
},
["Mecanogato X-995"] = {
294143,
},
["Heredar facultades de paladín"] = {
294144,
},
["Quitar facultades de paladín"] = {
294146,
},
["Comentario de robot llave"] = {
294147,
},
["Delay Self and Summons 1"] = {
294153,
},
["Poderío primigenio: furia de la bestia"] = {
294155,
},
["Vacío sobrecogedor"] = {
294157,
294158,
},
["Poderío primigenio: robustez de la tortuga"] = {
294161,
},
["Poderío primigenio: brutalidad del murciélago"] = {
294163,
},
["Anims: Run/Fly/Swim -> Walk"] = {
294164,
},
["Fuerza maldita"] = {
294165,
355062,
358260,
},
["Portal a la realidad"] = {
294166,
300584,
302198,
302200,
302202,
302219,
303297,
},
["Poderío primigenio"] = {
294168,
},
["Disparo crítico"] = {
294171,
336048,
355069,
},
["Embestida descomunal"] = {
294173,
295932,
295933,
468884,
468904,
468912,
468926,
468929,
},
["Despierta del Vacío"] = {
294176,
294191,
294196,
},
["Desecho llameante"] = {
294180,
294227,
},
["Comprobación de babosa hambrienta"] = {
294182,
},
["Ranura de barra 01"] = {
294184,
},
["Provocar cortocircuito"] = {
294185,
297127,
297128,
},
["Teletransporte Crepuscular"] = {
294188,
},
["Ranura de barra 02"] = {
294189,
},
["Ranura de barra 03"] = {
294190,
},
["Ranura de aprender hechizo 02"] = {
294192,
295573,
},
["Puntero láser de mecanogato"] = {
294193,
},
["Facultades de bastón"] = {
294194,
295658,
},
["Electrocución voltaica"] = {
294195,
1229510,
},
["Rompemundos obsidiana"] = {
294197,
},
["Corriente de vapor encubridora"] = {
294198,
294201,
294212,
294215,
294267,
294270,
294272,
},
["Vial desintoxicante"] = {
294202,
},
["Curar dragones"] = {
294204,
294210,
300294,
},
["Derrame de pintura"] = {
294205,
295370,
},
["Pequeño Nefarian"] = {
294206,
},
["Tintineo"] = {
294211,
470960,
},
["Sueño del Vacío"] = {
294218,
},
["Pisotón del Crisol"] = {
294226,
294232,
294657,
},
["Locuela"] = {
294231,
},
["Revisar batería drenada"] = {
294233,
},
["Activar torre de seguridad"] = {
294235,
},
["Entramado oscuro"] = {
294236,
},
["Pintado de naranja"] = {
294248,
},
["Pintado de azul"] = {
294249,
406953,
},
["Pintado de verde"] = {
294250,
318198,
406954,
},
["Piezas robadas saqueadas"] = {
294251,
},
["Brillo de árbol"] = {
294252,
},
["Cecina sacudida"] = {
294253,
},
["Piedra de chispas cargada"] = {
294254,
},
["Protocolo Dorsacerado"] = {
294255,
294936,
294939,
294940,
294941,
294942,
294943,
294944,
295522,
},
["Pelota de goma"] = {
294256,
294710,
294712,
295535,
295538,
},
["Fez voltaico"] = {
294257,
},
["Velocidad rasante"] = {
294264,
338395,
},
["Exposición gélida"] = {
294265,
296570,
300549,
},
["Limaco marino baboso"] = {
294274,
},
["Nutria babosa"] = {
294275,
},
["Octópodo baboso"] = {
294276,
},
["Pez abisal baboso"] = {
294277,
},
["Anguila babosa"] = {
294278,
},
["Cazasombras baboso"] = {
294279,
},
["Cangrejo ermitaño baboso"] = {
294280,
},
["Llevar cajón (gnomo)"] = {
294281,
},
["Salto con garras"] = {
294283,
294284,
294286,
},
["Jurado - Reacción"] = {
294285,
},
["Tormenta de garras"] = {
294288,
294289,
},
["Procesar residuos"] = {
294290,
294291,
1213148,
1213149,
},
["Obtener vitalidad"] = {
294295,
},
["Especias secretas"] = {
294296,
295694,
298397,
313174,
},
["Recomponiendo"] = {
294297,
},
["Robar pantalones"] = {
294300,
},
["Paso sombrío"] = {
294302,
294303,
294304,
294353,
294541,
294993,
295002,
297100,
363976,
},
["Robar guantes"] = {
294306,
},
["Robar zapatos"] = {
294307,
},
["Armadura robada"] = {
294308,
},
["Mero luminiscente"] = {
294314,
},
["Anguila luminiscente"] = {
294318,
},
["Medusa luminiscente"] = {
294319,
},
["Teletransporte a Reposo Antiguo"] = {
294321,
},
["Encontrar a Thisalee"] = {
294323,
},
["Megataladro"] = {
294324,
1215409,
1215410,
},
["Empujón petulante"] = {
294325,
},
["Objetivo despejados de la IA"] = {
294330,
},
["Esencia de Vim"] = {
294331,
},
["Arpón dentado"] = {
294338,
295188,
295189,
295241,
295295,
295405,
},
["Esencia de vigor"] = {
294340,
},
["Sumergir trozos"] = {
294348,
},
["Residuos volátiles"] = {
294349,
},
["Sumergir fragmentos"] = {
294350,
},
["Invocar a ancestro jefe"] = {
294352,
294357,
294358,
294359,
},
["Pececillos en lata"] = {
294360,
},
["Ola de sufrimiento"] = {
294362,
336262,
},
["Claxon estridente"] = {
294367,
294374,
},
["Melón"] = {
294368,
294370,
294379,
294419,
},
["Llama espiritual"] = {
294375,
},
["Toxina de viuda"] = {
294376,
},
["Volviendo a crecer"] = {
294377,
294485,
315437,
},
["Dije tauren antiguo"] = {
294378,
},
["Llevar a casa"] = {
294381,
295555,
},
["Parapente de la Alianza"] = {
294383,
},
["Parapente de la Horda"] = {
294384,
},
["Conquista de Thisalee"] = {
294385,
294386,
294390,
},
["Notas de investigación sobre luminiscentes"] = {
294387,
},
["Bomba de telaraña"] = {
294391,
294398,
294403,
439838,
439990,
439992,
449804,
451609,
451610,
454316,
1219640,
},
["Hidrofilia"] = {
294396,
},
["Tromba discordante"] = {
294401,
294402,
294405,
},
["Orbe de terminal"] = {
294410,
},
["Terraburón G99,99"] = {
294420,
302861,
},
["Forraje hinchador"] = {
294422,
298372,
},
["Ráfaga de forraje hinchador"] = {
294423,
},
["Arrastrar a Sangrojos"] = {
294425,
294474,
},
["Invocar huargen"] = {
294426,
301798,
},
["Eructo de llamas"] = {
294438,
},
["El asesino sañoso"] = {
294440,
},
["Devoramoco 2 alimentado"] = {
294442,
},
["Devoramoco 3 alimentado"] = {
294443,
},
["Devoramoco 4 alimentado"] = {
294445,
},
["Aproximación de lobo"] = {
294450,
},
["Llamar a arañas"] = {
294454,
294460,
},
["Amenaza detectada"] = {
294455,
294739,
294740,
401078,
},
["Desincronizar"] = {
294458,
294478,
362313,
},
["Adornar"] = {
294459,
294467,
},
["A rastras"] = {
294461,
317436,
},
["Deterioro de buceo"] = {
294462,
},
["Botín 1"] = {
294463,
},
["Botín 2"] = {
294464,
},
["Botín 3"] = {
294465,
},
["Botín 4"] = {
294466,
},
["Rupert se marcha"] = {
294476,
},
["Pensamiento distante"] = {
294477,
294483,
},
["Hoja de sierra equipada"] = {
294486,
294703,
},
["Objetivo disponible"] = {
294489,
294490,
344516,
},
["Arena de fase"] = {
294493,
},
["Clamor"] = {
294497,
294498,
391572,
},
["Robar tiempo"] = {
294499,
294500,
294502,
},
["Invocar brinquitos"] = {
294501,
},
["Corrupción encharcada"] = {
294503,
294504,
},
["Llamas de la Naturaleza"] = {
294509,
294581,
294583,
294866,
},
["Lanzar melones"] = {
294511,
},
["Invocar a vendedor"] = {
294512,
},
["Rasgadura oscura"] = {
294515,
299615,
473023,
473629,
473631,
},
["Pesadilla en erupción"] = {
294516,
},
["Rugido en fase"] = {
294517,
},
["Indumentaria: atuendo de camorrista"] = {
294522,
294523,
},
["Refuerzos obsidiana"] = {
294525,
},
["Caballo de la Alianza"] = {
294529,
296275,
},
["Maldición acechante"] = {
294530,
},
["Nova de explosión de alma"] = {
294533,
},
["Esencia reforjada"] = {
294536,
},
["Aura de movimiento - Se cancela cuando el jugador se mueve"] = {
294538,
},
["Aura de movimiento - Se cancela cuando el jugador deja de moverse"] = {
294539,
},
["Lubricante \"no tóxico\""] = {
294540,
},
["¡Perseguir!"] = {
294543,
327345,
327350,
327423,
},
["¡Dureza!"] = {
294544,
},
["¡Frenesí!"] = {
294546,
375359,
},
["Recordatorios de iniciar movimiento"] = {
294547,
},
["Llamas del horno"] = {
294549,
294557,
297854,
301299,
301876,
},
["Tormenta de llaves"] = {
294554,
294556,
294558,
294559,
},
["Mantener: Cuerno de Ébano"] = {
294555,
},
["Varilla para buscar agua"] = {
294562,
344590,
348708,
},
["Mejora mental"] = {
294565,
},
["Presencia rejuvenecedora de Mylune"] = {
294567,
},
["Colmihierro de señor de las bestias"] = {
294568,
},
["Lobo de guerra de señor de las bestias"] = {
294569,
},
["Día uno"] = {
294570,
},
["Salpicadura acuciante"] = {
294573,
},
["Controlador de sala de portal"] = {
294574,
},
["Camino de falla"] = {
294575,
294596,
294612,
294614,
344157,
347617,
347618,
347619,
347620,
350397,
360808,
360810,
1256011,
1269641,
},
["Púas de Obleron"] = {
294578,
298363,
298379,
303842,
347944,
352102,
},
["Salto de Hati"] = {
294580,
},
["Lametón cargado"] = {
294582,
},
["¡Fallo!"] = {
294585,
321458,
330695,
378954,
391407,
1222639,
1226243,
1263851,
},
["\"The Stuff Dreams Are Made Of\" Clean Up"] = {
294586,
},
["Púas de Obleron x2"] = {
294587,
},
["Púas de Obleron x3"] = {
294588,
},
["Vientos de Obleron"] = {
294592,
298368,
298381,
303844,
347945,
358020,
},
["Vientos de Obleron x2"] = {
294593,
},
["Vientos de Obleron x3"] = {
294594,
},
["Talismán de Obleron"] = {
294597,
298369,
298382,
303845,
347946,
},
["Fuego eléctrico"] = {
294599,
294613,
298355,
},
["Talismán de Obleron x2"] = {
294600,
},
["Talismán de Obleron x3"] = {
294601,
},
["Recuerdos de Obleron"] = {
294602,
298371,
298384,
303847,
347947,
},
["Recuerdos de Obleron x2"] = {
294603,
},
["Recuerdos de Obleron x3"] = {
294604,
},
["Alterando"] = {
294606,
},
["Charco letal"] = {
294607,
294608,
294618,
294647,
295007,
298681,
308159,
},
["Veneno de Obleron"] = {
294609,
298365,
298380,
303843,
347948,
358015,
},
["Veneno de Obleron x2"] = {
294610,
},
["Veneno de Obleron x3"] = {
294611,
},
["Teletransporte desde la Guarida de Neltharion (gesta del CdA)"] = {
294621,
295059,
},
["Poción de sanación costera de camorrista"] = {
294622,
},
["Crear consumible"] = {
294624,
},
["Poción de batalla de agilidad de camorrista"] = {
294625,
},
["Poción de batalla de fuerza de camorrista"] = {
294626,
},
["Poción de batalla de intelecto de camorrista"] = {
294627,
},
["Invocar guardián - Avatar de derramamiento de sangre"] = {
294628,
},
["Invocar guardián - Avatar del guardia de sangre"] = {
294629,
},
["Invocar guardián - Avatar de olvido"] = {
294630,
},
["Teletransporte de gesta"] = {
294631,
},
["Avatar de derramamiento de sangre"] = {
294632,
},
["Avatar de olvido"] = {
294633,
},
["Avatar del guardia de sangre"] = {
294634,
},
["Aplastamiento carmesí"] = {
294637,
},
["Descarga sanguina"] = {
294643,
},
["Invocar carroñero dragabasura"] = {
294644,
},
["Bruto preparado"] = {
294646,
},
["Zarpas incapacitadoras"] = {
294652,
},
["Cosechadora arácnida: Provocar"] = {
294654,
},
["Araña golpeada"] = {
294661,
},
["Golpetazo de araña"] = {
294664,
294679,
},
["Mención de los arakkoa desterrados"] = {
294666,
},
["Azerita endurecida"] = {
294668,
294685,
294687,
294688,
294689,
295883,
298082,
298083,
},
["Mención de la Orden de los Despiertos"] = {
294671,
},
["Doma a Hati"] = {
294672,
},
["Mención de la Sociedad Patrimonial Bonvapor"] = {
294675,
},
["Mención de los Acechasablerones"] = {
294678,
},
["Mención de los orcos Lobo Gélido"] = {
294680,
},
["Crecimiento radiante"] = {
294683,
},
["Forzar lanzamiento de objeto del juego"] = {
294690,
},
["Hacer calcetín de múrloc limpio"] = {
294692,
},
["Santuario de Gonk"] = {
294694,
},
["Bendición del errante"] = {
294695,
},
["Santuario de Akunda"] = {
294696,
},
["Santuario de Bwonsamdi"] = {
294697,
},
["Santuario de Kimbul"] = {
294698,
},
["Santuario de Krag'wa"] = {
294699,
},
["Santuario de Pa'ku"] = {
294700,
},
["Mención del Consejo de los Exarcas"] = {
294702,
},
["Mención de los orcos Riecráneos"] = {
294704,
},
["Mención de la Defensa Sha'tari"] = {
294705,
},
["Égida vital"] = {
294706,
},
["Llevando caracola"] = {
294708,
},
["Pescado flatulento"] = {
294714,
295297,
},
["Marca tóxica"] = {
294715,
295285,
302589,
},
["Nido"] = {
294716,
366625,
367446,
},
["Pedo"] = {
294717,
},
["Imbuir Corazón de Azeroth"] = {
294718,
300948,
},
["Enigma embotellado"] = {
294719,
294720,
356916,
356917,
},
["Puede usar caparazón de tortuga"] = {
294721,
},
["Arma lateral reluciente"] = {
294722,
},
["Moneda falseada"] = {
294723,
},
["Marcas quiméricas"] = {
294726,
294733,
294734,
294735,
},
["Interact  (Summon Hand of Navarrogg Vehicle)"] = {
294727,
},
["Convertir a los dignos"] = {
294728,
},
["Mano de Navarrogg"] = {
294729,
},
["Montar sobre vehículo: Mano de Navarrogg"] = {
294730,
},
["Cola para la Batalla de Stromgarde heroica"] = {
294731,
300241,
},
["Roca especialmente densa"] = {
294732,
},
["Energía de batería"] = {
294744,
},
["Golpe cortante entorpecedor"] = {
294745,
},
["Botas de placas de Combatiente déspota"] = {
294748,
294749,
294750,
},
["Guanteletes de placas de Combatiente déspota"] = {
294751,
294752,
294753,
},
["Grebas de placas de Combatiente déspota"] = {
294754,
294755,
294756,
},
["Escudo de Combatiente déspota"] = {
294757,
294758,
294759,
},
["Guardarrenes de placas de Combatiente déspota"] = {
294760,
294761,
294762,
},
["Guardabrazos de placas de Combatiente déspota"] = {
294763,
294764,
294765,
},
["Alfanje de Combatiente déspota"] = {
294766,
294767,
294768,
},
["Golpeacubiertas de Combatiente déspota"] = {
294769,
294770,
294771,
},
["Hoja de hechizo de Combatiente déspota"] = {
294772,
294773,
294774,
},
["Faca de Combatiente déspota"] = {
294775,
294776,
294777,
},
["Arma de asta de Combatiente déspota"] = {
294778,
294779,
294780,
},
["Cetro hechicero de Combatiente déspota"] = {
294781,
294782,
294783,
},
["Descombobulador de Combatiente déspota"] = {
294784,
294785,
294786,
},
["Destructor de tormentacero de Combatiente déspota"] = {
294787,
294788,
294789,
},
["Vasija con grabados de Combatiente déspota"] = {
294790,
294791,
294792,
},
["Bastón intuitivo de Combatiente déspota"] = {
294793,
294794,
294795,
},
["Botines de cuero de Combatiente déspota"] = {
294796,
294797,
294798,
},
["Guanteletes de cuero de Combatiente déspota"] = {
294799,
294800,
294801,
},
["Leotardos de cuero de Combatiente déspota"] = {
294802,
294803,
294804,
},
["Guardarrenes de cuero de Combatiente déspota"] = {
294805,
294806,
294807,
},
["Guardabrazos de cuero de Combatiente déspota"] = {
294808,
294809,
294810,
},
["Botines de malla de Combatiente déspota"] = {
294811,
294812,
294813,
},
["Guanteletes de malla de Combatiente déspota"] = {
294814,
294815,
294816,
},
["Leotardos de malla de Combatiente déspota"] = {
294817,
294818,
294819,
},
["Guardarrenes de malla de Combatiente déspota"] = {
294820,
294821,
294822,
},
["Guardabrazos de malla de Combatiente déspota"] = {
294823,
294824,
294825,
},
["Arco de Combatiente déspota"] = {
294826,
294827,
294828,
},
["Capa de satén de Combatiente déspota"] = {
294829,
294830,
294831,
},
["Botas de satén de Combatiente déspota"] = {
294832,
294833,
294834,
},
["Mitones de satén de Combatiente déspota"] = {
294835,
294836,
294837,
},
["Pantalones de satén de Combatiente déspota"] = {
294838,
294839,
294840,
},
["Cinturón de satén de Combatiente déspota"] = {
294841,
294842,
294843,
},
["Brazales de satén de Combatiente déspota"] = {
294844,
294845,
294846,
},
["Concha terránea"] = {
294849,
},
["Máquina plantada"] = {
294850,
},
["Aliados llamados"] = {
294851,
},
["Silenciador"] = {
294852,
},
["Activar planta"] = {
294853,
},
["Explosión de pétalos"] = {
294855,
294860,
},
["Maestría en caligrafía - Círculo"] = {
294857,
},
["Maestría en caligrafía - Cuadrado"] = {
294858,
},
["Maestría en caligrafía - Triángulo"] = {
294859,
},
["Fuente de petróleo"] = {
294863,
340274,
340275,
340277,
340278,
396451,
},
["Balas pesadas"] = {
294864,
},
["Brebaje virulento"] = {
294872,
},
["Girocacharro"] = {
294884,
294890,
300159,
300160,
},
["Cuerno múrloc de volumen molesto"] = {
294886,
},
["Pañuelo de glotón"] = {
294887,
294888,
294889,
294891,
},
["Chispas de avería"] = {
294892,
294894,
294896,
300156,
},
["Lanzador de explosivos de fuerza"] = {
294897,
},
["Donar piezas de repuesto (25) - Equipo de excavación 2"] = {
294898,
},
["Donar célula de energía (1) - Equipo de excavación 2"] = {
294899,
},
["Agenda de construcción: Equipo de excavación 2"] = {
294900,
},
["Espadas dentadas"] = {
294901,
1246225,
},
["Activar seto"] = {
294905,
},
["Esfera de supresión"] = {
294906,
294907,
294908,
294909,
294910,
294912,
294919,
294920,
294922,
298292,
298418,
298419,
298420,
300012,
300013,
},
["Hati"] = {
294923,
},
["Ánima de la Muerte"] = {
294926,
294945,
294946,
295306,
295307,
300002,
300003,
},
["Disparo pesado"] = {
294927,
},
["Dentellada llameante"] = {
294929,
294961,
},
["Perla de maná inestable"] = {
294930,
294935,
294965,
294979,
295003,
295004,
},
["Kvaldir"] = {
294937,
294973,
},
["Exprimido"] = {
294949,
},
["Soltar célula de energía"] = {
294950,
294952,
},
["Sin mirar"] = {
294955,
},
["Fijar cable gamma"] = {
294958,
},
["Tirando de cable gamma"] = {
294959,
},
["Ánima de la Vida"] = {
294964,
294966,
294969,
294970,
294972,
300004,
300005,
302847,
},
["Montón de pegote apestoso"] = {
294967,
},
["Huyendo"] = {
294974,
388103,
465224,
},
["Bloqueo de huida"] = {
294975,
},
["Cerca de baba"] = {
294976,
},
["Coge mis cosas"] = {
294978,
},
["Soltar célula de energía descargada"] = {
294981,
294983,
},
["Dispositivo de propulsión sumergible"] = {
294985,
},
["Mermelada de medusa"] = {
294986,
294994,
},
["Soltar piezas de repuesto"] = {
294987,
294988,
},
["Trasto"] = {
294989,
459533,
},
["El Crisol"] = {
294996,
},
["Fin del Crisol"] = {
294997,
},
["Comer carne"] = {
294998,
},
["Cuchilla sangrienta"] = {
295008,
295009,
},
["Anims: Fly -> Swim"] = {
295010,
},
["Moler carne"] = {
295013,
},
["Disfraz de cabeza de metal"] = {
295014,
},
["Fragmento de concentración apexis"] = {
295017,
},
["Sales aromáticas"] = {
295018,
},
["Sobrecargado de azerita"] = {
295019,
299990,
302922,
},
["Mirando"] = {
295022,
},
["Quemador de arbustos 9000"] = {
295028,
295030,
},
["Naga"] = {
295031,
},
["Pulverizador de gasóleo"] = {
295032,
295034,
295035,
},
["Susto de herrero"] = {
295033,
},
["Estandarte de los Filo Ardiente"] = {
295037,
},
["Invocar a pataveloz energizado"] = {
295039,
},
["Siguiente piso"] = {
295040,
305481,
305494,
305626,
321251,
321274,
321673,
321678,
323473,
326313,
326322,
326360,
326362,
326367,
326368,
326369,
326370,
326371,
326372,
326373,
326374,
326412,
326413,
326420,
326421,
326422,
326423,
326424,
326425,
326427,
326428,
326650,
326651,
327128,
327129,
327632,
327633,
327634,
327635,
327636,
327637,
327638,
327639,
327640,
327641,
327642,
327643,
327644,
327645,
327665,
327666,
327667,
327668,
327669,
327670,
327671,
327672,
327678,
327679,
327681,
327682,
327684,
327685,
327686,
327687,
327688,
327689,
327690,
327691,
329186,
329188,
329190,
329191,
329194,
329195,
329196,
329198,
329199,
331222,
333006,
333007,
333008,
341213,
341231,
341234,
341703,
341704,
341705,
341706,
341707,
341708,
342673,
344019,
344020,
344237,
344238,
344250,
344251,
344252,
344253,
344254,
344255,
344258,
344259,
344260,
344261,
344262,
344263,
344264,
344265,
344268,
344269,
344270,
344271,
344272,
344273,
344274,
344275,
344276,
344277,
344278,
344279,
344280,
344281,
344282,
344283,
344284,
344285,
344286,
344287,
344288,
344289,
344290,
344291,
344293,
344294,
344295,
344296,
344297,
344298,
344299,
344300,
},
["Reparar baliza de transporte"] = {
295041,
},
["Vasija contaminada de energía vil"] = {
295042,
},
["Arma 2"] = {
295043,
},
["Invocar océano hipercomprimido"] = {
295044,
296238,
424067,
424071,
},
["Océano hipercomprimido"] = {
295045,
},
["Toque de lo eterno"] = {
295046,
295047,
295048,
295098,
295119,
295129,
295308,
298412,
298414,
298415,
298416,
299984,
299988,
},
["Sanar herida"] = {
295052,
296708,
302868,
391310,
},
["Dados mágicos"] = {
295062,
},
["Cerebro galáctico"] = {
295064,
},
["Obtención de energía periódica"] = {
295065,
299956,
306936,
319661,
322803,
},
["Fantasmagoría enorme"] = {
295067,
},
["Abundancia de fantasmagorías"] = {
295068,
},
["Fantasmagorías aumentadas"] = {
295070,
},
["Fantasmagorías considerables"] = {
295071,
},
["Faltriquera de fantasmagorías"] = {
295072,
},
["Cartera de fantasmagorías"] = {
295073,
},
["Sangrevida"] = {
295078,
295117,
295132,
295137,
295165,
295166,
298627,
299333,
305694,
},
["Nube de fantasmagoría"] = {
295080,
295081,
295083,
295085,
295095,
},
["Poción de visión sombría"] = {
295084,
},
["Detención permanente"] = {
295086,
295089,
295100,
},
["Vapulear espinazo"] = {
295090,
},
["Pensamientos confusos"] = {
295092,
},
["Poen"] = {
295097,
},
["Oscuridad perforada"] = {
295099,
},
["Mención de los Rebanacabezas de Vol'jin"] = {
295101,
},
["Mención de la Mano del Profeta"] = {
295102,
},
["Buena tirada"] = {
295109,
295150,
},
["Evasión sagaz"] = {
295110,
},
["Premios brillantes"] = {
295112,
},
["Hoja brillante"] = {
295113,
},
["Fragmento de sangrevida"] = {
295114,
309562,
},
["Golpe de machacador - Enemigo adicional grande"] = {
295115,
},
["Invocar gran gusano"] = {
295116,
},
["Teletransporte al Búnker de Orgrimmar"] = {
295121,
295122,
295300,
},
["Mrrl está cerca"] = {
295124,
},
["Invocar a Mrrl"] = {
295125,
},
["Encogerse y volver a crecer (5 s)"] = {
295126,
},
["Nervios de acero"] = {
295127,
},
["Neutralizar amenaza"] = {
295128,
295130,
},
["Vitalidad reforzada"] = {
295131,
295134,
},
["Estela asoladora"] = {
295133,
295141,
},
["Tromba sobrecogedora"] = {
295138,
295144,
295159,
296551,
298122,
298484,
},
["Efigie de obsidiana"] = {
295139,
},
["Estado de corrupción"] = {
295140,
},
["Broche escudo"] = {
295145,
},
["Beneficio de ritual de encantamiento de gólem"] = {
295146,
},
["Armadura reflectante"] = {
295147,
},
["Reparar relé de transporte"] = {
295148,
},
["Más allá de la muerte"] = {
295149,
},
["Vendedor ayudado"] = {
295152,
},
["Zancada profunda"] = {
295154,
295167,
295221,
},
["Resonancia del Vetamundo"] = {
295160,
295186,
295206,
295208,
295209,
295210,
298606,
298607,
298609,
298611,
298628,
299334,
313310,
},
["Descarga generalizada"] = {
295161,
},
["Reino del miedo"] = {
295173,
},
["Vínculo malévolo"] = {
295175,
295178,
},
["Contragolpe del Vacío"] = {
295176,
432805,
},
["Quitando arpón"] = {
295180,
},
["Prender petróleo"] = {
295181,
},
["Pirateando relé de nulificador"] = {
295184,
},
["Arnés de rata de Las Fauces"] = {
295185,
295187,
295190,
342780,
},
["Agenda de construcción: Torreta de llamas 2"] = {
295191,
},
["Agenda de construcción: Torreta de llamas 3"] = {
295192,
},
["Pacto imperecedero"] = {
295193,
295198,
295199,
295245,
295608,
295638,
},
["Agenda de construcción: Torreta de llamas 4"] = {
295194,
},
["Agenda de construcción: Torreta de llamas 5"] = {
295195,
},
["Agenda de construcción: Torreta de llamas 6"] = {
295196,
},
["Agenda de construcción: Torreta de llamas 7"] = {
295197,
},
["Donar monedas (100) - Torreta de llamas 2"] = {
295200,
},
["Donar monedas (100) - Torreta de llamas 3"] = {
295201,
},
["Donar monedas (100) - Torreta de llamas 4"] = {
295202,
},
["Donar monedas (100) - Torreta de llamas 5"] = {
295203,
},
["Donar monedas (10) - Torreta de llamas 6"] = {
295204,
},
["Donar monedas (10) - Torreta de llamas 7"] = {
295205,
},
["Relé de transporte nulificador"] = {
295207,
},
["Terror múrloc"] = {
295218,
},
["Atravesar barrera"] = {
295224,
295237,
},
["Herida incapacitante"] = {
295242,
},
["Soy una caracola"] = {
295247,
},
["Reino del delirio"] = {
295249,
},
["Esencia del iris de enfoque"] = {
295253,
298618,
298620,
298621,
298623,
},
["Marea anegadora"] = {
295254,
295257,
295279,
295280,
},
["Haz de azerita enfocado"] = {
295258,
295261,
295262,
295263,
295264,
295272,
295273,
299336,
299338,
299564,
},
["Bestia robot desactivada"] = {
295259,
},
["Activar bestia robot"] = {
295265,
295266,
298600,
},
["Beneficio"] = {
295267,
},
["Líquido amniótico"] = {
295274,
},
["Erupción amniótica"] = {
295276,
298459,
},
["Marca de escarcha"] = {
295284,
},
["Favor de Torcali"] = {
295286,
},
["Manifestación nauseabunda"] = {
295287,
},
["Barrilera de Pernoóxido"] = {
295288,
},
["Granada de chatarra"] = {
295290,
295294,
295302,
298094,
298095,
299109,
299525,
299534,
},
["Soltar caracola"] = {
295292,
},
["Cancelar película"] = {
295314,
449532,
453781,
1214020,
1217776,
1310045,
},
["Llama del Vacío"] = {
295318,
},
["Ascendente"] = {
295319,
},
["Psique destrozada"] = {
295327,
308340,
344662,
344663,
344664,
391090,
391092,
},
["Teletransporte a las Cámaras Escarlata"] = {
295330,
449426,
473445,
473560,
},
["Reverberación aplastante"] = {
295332,
300817,
304829,
},
["Oscuridad del más allá"] = {
295335,
298192,
},
["Invocar guardián - Registrador de derramamiento de sangre"] = {
295344,
},
["Invocar guardián mantenido - Registrador de derramamiento de sangre"] = {
295345,
},
["Frío desbordante"] = {
295348,
295415,
},
["Moliendo"] = {
295356,
301999,
302001,
302697,
302698,
302700,
302701,
302703,
302704,
},
["Cargador de bestia robot"] = {
295362,
},
["Llamas concentradas"] = {
295368,
295373,
295374,
295375,
295376,
295377,
295378,
295379,
295380,
295384,
299349,
299353,
302564,
},
["Garraescarcha acorazado"] = {
295386,
},
["Destrero flancosangriento"] = {
295387,
},
["Lanza de olvido"] = {
295391,
295392,
295393,
295394,
295395,
},
["Brocheta de anguila"] = {
295402,
303788,
},
["Impacto de escudo de tierra"] = {
295407,
},
["Obsequio insidioso"] = {
295408,
295501,
295504,
295505,
295508,
295513,
297572,
},
["Resguardo de marinero"] = {
295411,
295423,
296456,
},
["Veneno desbordante"] = {
295417,
295421,
},
["Teletransporte: Gol Koval"] = {
295424,
},
["Aparición entintada"] = {
295426,
295448,
295581,
295591,
296249,
296298,
296318,
296319,
296332,
296333,
296343,
296345,
296346,
296347,
296349,
296358,
296359,
296361,
296362,
296363,
296364,
296366,
296367,
296368,
296369,
296373,
296860,
},
["Angustia desenfrenada"] = {
295427,
295428,
295866,
},
["Vigor efímero"] = {
295430,
295431,
},
["Detector de robot llave"] = {
295434,
},
["Recuperando arpón"] = {
295435,
},
["Consumo indiscriminado"] = {
295440,
295962,
297668,
},
["Atadura mental"] = {
295444,
295480,
295495,
295498,
295537,
295539,
295550,
295642,
},
["Dolor fantasma"] = {
295446,
295450,
295527,
296154,
467941,
468019,
},
["Indumentaria: armadura de senda de amarantina"] = {
295447,
},
["Forma de manada"] = {
295449,
},
["PNJ amables parte 2"] = {
295455,
},
["Donar célula de energía (1) - Dispositivo de recuperación"] = {
295456,
},
["Daño autoinfligido 25%"] = {
295457,
},
["Indumentaria: malla de anillas de la caza intemporal"] = {
295464,
},
["Rey de la montaña"] = {
295470,
},
["Indumentaria: equipo de batalla vinculado al sueño inquieto"] = {
295471,
},
["Modificación de escala -30%"] = {
295473,
295565,
},
["Modificación de escala 35%"] = {
295475,
295564,
},
["Reiniciar tiempo de reutilización de piedra de hogar"] = {
295478,
},
["Gólem destruido"] = {
295483,
},
["Giro maligno del gólem"] = {
295502,
},
["Sanar a Mak"] = {
295514,
},
["Subir por la torre"] = {
295518,
305167,
320688,
320967,
},
["Trapo de Hati"] = {
295523,
},
["Powen"] = {
295549,
},
["Escarbar en el pasado - Zooey Tintapiñón - Colocar libro"] = {
295551,
},
["Semental espíritu"] = {
295556,
},
["Modificación de escala -20%"] = {
295566,
},
["Modificación de escala -10%"] = {
295567,
},
["Zona segura"] = {
295569,
353117,
370481,
370482,
},
["Facultades de espada y escudo"] = {
295572,
},
["Huevos electrificados"] = {
295578,
295585,
},
["Indumentaria: atavío ligado al espíritu tranquilo"] = {
295589,
},
["Cuidamotos cuecehuevos"] = {
295596,
},
["Begin Tutorial (DNT)"] = {
295600,
},
["Descargas de choque de escarcha"] = {
295601,
},
["Escena contemplada"] = {
295605,
},
["Vaina de coralhondo"] = {
295610,
},
["Gas de coralhondo"] = {
295612,
},
["Brote de coralhondo"] = {
295614,
},
["Descarga de choque de escarcha"] = {
295616,
295619,
295731,
},
["Inquina de los sangraleta"] = {
295625,
296415,
},
["Cofre de Las Fauces"] = {
295627,
295628,
295629,
295630,
},
["Depurar cofres"] = {
295631,
},
["Saqueo"] = {
295637,
362928,
},
["Equipar escudo"] = {
295646,
390587,
},
["Periódico - Actualizar aura de zona al cambiar de nivel"] = {
295648,
},
["Equipar cinturón"] = {
295649,
},
["Cancelar acumulaciones de inquina"] = {
295650,
295651,
},
["Incrementar"] = {
295652,
},
["Aura de clemencia"] = {
295654,
295655,
},
["Recibir maza"] = {
295656,
},
["Recibir bastón mágico"] = {
295657,
295659,
},
["Volver al área"] = {
295660,
},
["Equipar tabardo"] = {
295661,
},
["Equipar guantes"] = {
295662,
},
["Elegir 3 armas"] = {
295665,
},
["Visión ardiente de N'Zoth"] = {
295666,
300261,
305075,
},
["Drenando alma"] = {
295672,
300312,
307589,
},
["Recibir bastón Arcano retrasado"] = {
295673,
},
["Recibir bastón Arcano"] = {
295674,
},
["Crear botín"] = {
295683,
302978,
},
["Recibir rifle retrasado"] = {
295684,
},
["Recibir rifle"] = {
295685,
},
["Recibir varita retrasado"] = {
295686,
},
["Recibir varita"] = {
295687,
},
["Facultades de apoyo"] = {
295688,
},
["Recibir hacha retrasado"] = {
295691,
},
["Recibir hacha"] = {
295692,
},
["Acero atornillado"] = {
295716,
},
["Restringir desplazamiento por portales"] = {
295721,
},
["Forja desbloqueada"] = {
295726,
297321,
},
["Pesca en océano comprimido"] = {
295727,
},
["Forja del Corazón"] = {
295728,
305161,
305229,
305230,
305231,
305232,
305233,
316858,
},
["Crear cofre"] = {
295729,
295823,
296159,
296313,
302790,
310973,
326782,
326785,
},
["Llevando cofre"] = {
295730,
296158,
310856,
326780,
326784,
},
["Ídolo dorado"] = {
295732,
},
["Quitando lanza"] = {
295734,
295735,
},
["Cambiar estilo de lucha"] = {
295739,
},
["Cambiar de rol"] = {
295740,
},
["Barrera anuladora potenciada"] = {
295746,
300015,
300016,
},
["Dínamo anuladora"] = {
295747,
295748,
295844,
295845,
295846,
296000,
297384,
298281,
298282,
298284,
467233,
467286,
467287,
467289,
467291,
},
["Rabia de arrecife"] = {
295752,
},
["Misión de rastreo de finalización diaria"] = {
295753,
},
["Llama de purificador"] = {
295754,
295755,
300707,
316599,
},
["Motor de progreso constante"] = {
295756,
295783,
295785,
295787,
295788,
295828,
295898,
295899,
295900,
295901,
295927,
299359,
299360,
299361,
299364,
},
["Flag Quest Complete: Jewel of the Tides (H) (55578) (DNT)"] = {
295757,
},
["Flag Quest Complete: Cracking the Surface (H) (55579) (DNT)"] = {
295758,
},
["Flag Quest Complete: High Prospect (H) (55580) (DNT)"] = {
295759,
},
["Flag Quest Complete: Sun-Speckled Dunes (A) (55581) (DNT)"] = {
295760,
},
["Flag Quest Complete: Not All That Glitters (A) (55582) (DNT)"] = {
295761,
},
["Motor de celeridad"] = {
295762,
},
["Flag Quest Complete: Out With the Old (A) (55583) (DNT)"] = {
295763,
},
["Motor de golpe crítico"] = {
295764,
},
["Flag Quest Block: Shrine of Storms Block (A) (DNT)"] = {
295765,
},
["Motor de maestría"] = {
295767,
},
["Flag Quest Block: Shrine of the Eventide Block (A) (DNT)"] = {
295768,
},
["Flag Quest Block: Shrine of the Sea Block (A) (DNT)"] = {
295770,
},
["Flag Quest Block: Shrine of the Dawning Block (H) (DNT)"] = {
295771,
},
["Flag Quest Block: Shrine of the Sands Block (H) (DNT)"] = {
295772,
},
["Flag Quest Block: Shrine of Nature Block (H) (DNT)"] = {
295774,
},
["Lanza acuática"] = {
295779,
295799,
295808,
},
["Iniciar evento de duelo"] = {
295780,
},
["Inversión"] = {
295791,
304872,
394584,
396011,
1296195,
},
["Alliance Introduction (DNT)"] = {
295792,
},
["Lanzar carnada"] = {
295793,
},
["Carnada"] = {
295794,
296017,
300479,
377850,
},
["Sangre venenosa"] = {
295796,
},
["Preocultar IU"] = {
295801,
},
["Energía de sangre venenosa"] = {
295804,
},
["Quemadura de poder de sangre venenosa"] = {
295805,
},
["Escena intermedia cancelada, activar todo"] = {
295806,
},
["Charco de nimbo"] = {
295809,
},
["Ruptura psicótica"] = {
295814,
295815,
295817,
295819,
295821,
295829,
295831,
295908,
295909,
301068,
301106,
301112,
301113,
},
["Pulso conductivo"] = {
295822,
453041,
453042,
453048,
453052,
},
["Corriente voltaica"] = {
295825,
298413,
298421,
303440,
303441,
305048,
305857,
307167,
307224,
448249,
456027,
},
["Cambio de fase de control de la Alianza"] = {
295830,
},
["Cambio de fase de control de la Horda"] = {
295832,
},
["Blandón de luz"] = {
295833,
338707,
338709,
},
["Fuerza vital condensada"] = {
295834,
295836,
295837,
295838,
295839,
295892,
299312,
299313,
299314,
299315,
299354,
299357,
302352,
},
["Pico de azerita"] = {
295835,
295856,
302555,
},
["Guardián de Azeroth"] = {
295840,
295841,
295843,
295855,
299355,
299358,
300091,
300566,
302335,
302337,
303347,
303349,
},
["Caparazón mudado"] = {
295858,
305066,
},
["Velocidad de demoledor"] = {
295859,
296979,
},
["Armas de demoledor"] = {
295865,
304865,
},
["Explosivo de azerita"] = {
295867,
295869,
295870,
},
["A Test of Quills - Update Interactions"] = {
295868,
},
["Escoltar al guardia"] = {
295876,
},
["Summon Bag of Cloth (DNT)"] = {
295880,
},
["Risen Ghoul Self Dummy Passive"] = {
295881,
},
["Tótem de ocultación"] = {
295885,
},
["Intro - Neri Go Home"] = {
295890,
},
["Acabar con Neri"] = {
295891,
},
["Tempestad ancestral"] = {
295907,
295916,
295920,
295921,
296341,
296342,
300307,
},
["¡Ratas!"] = {
295929,
295930,
},
["Cancel Conversationl [DNT]"] = {
295936,
295937,
},
["Rayo aniquilador"] = {
295939,
296043,
303246,
},
["Lección del clarividente"] = {
295948,
},
["Fluido brillavalva"] = {
295949,
},
["Purificar área"] = {
295960,
},
["Égida desmoronada"] = {
295963,
298391,
308204,
},
["Miasma curioso"] = {
295965,
295967,
298393,
308201,
},
["Fantasmagoría protectora"] = {
295969,
295971,
},
["Destruir escrito"] = {
295970,
},
["Expedición en girocóptero - salir y empezar"] = {
295972,
},
["Eco de Azeroth"] = {
295978,
295980,
},
["Soldadura"] = {
295982,
295984,
},
["Machaque terrestre"] = {
295985,
295988,
335549,
},
["Tornillos de tonque"] = {
295989,
295990,
},
["Poderío torpe"] = {
295991,
355802,
},
["Corona de terquedad"] = {
295997,
308203,
},
["Terquedad"] = {
295998,
},
["Delirio cáustico"] = {
295999,
296014,
296015,
},
["Expedición en girocóptero - salir y terminar"] = {
296002,
},
["Bendición del Vuelo Rojo"] = {
296008,
297204,
},
["Subir a montura"] = {
296009,
},
["Invocar taxi"] = {
296011,
296024,
349039,
349804,
349884,
349885,
363915,
},
["Terror frenético"] = {
296012,
296018,
296021,
296022,
302504,
},
["Pulso aniquilador"] = {
296025,
},
["Clima lluvioso"] = {
296026,
},
["Recargar cristal"] = {
296027,
},
["Ataque relámpago de conquistador"] = {
296033,
296438,
},
["Arconte de justicia"] = {
296034,
296441,
},
["Caparazón guardián"] = {
296036,
296038,
296104,
299542,
310425,
310442,
310443,
312130,
313001,
},
["Barrido vencedor"] = {
296040,
296437,
},
["La marea creciente"] = {
296050,
296059,
296062,
296065,
296067,
299514,
299515,
299516,
299517,
299523,
299878,
299879,
},
["Pulso oscuro"] = {
296052,
296078,
296085,
303971,
303972,
303978,
328137,
437025,
437476,
437489,
437533,
441395,
441885,
},
["Cimientos de justicia"] = {
296053,
},
["Alas de justicia"] = {
296079,
},
["Descontrolado"] = {
296080,
301491,
303540,
331927,
331933,
1216193,
1216194,
},
["Artificio del tiempo"] = {
296081,
296089,
296091,
296102,
296103,
299506,
299507,
299508,
299509,
299518,
299519,
299885,
299887,
},
["Barrido refrescante"] = {
296082,
},
["Fractura mental"] = {
296084,
},
["Aprender Doble empuñadura"] = {
296088,
},
["Resonancia: Perseverancia de judicar"] = {
296092,
},
["Estatismo"] = {
296094,
299882,
299883,
},
["Redimir espíritu"] = {
296097,
},
["Atuendo de Elise Buscaestelar"] = {
296100,
},
["Recibir escudo pavés retrasado"] = {
296107,
},
["Recibir escudo pavés"] = {
296108,
},
["Montón de restos flotantes"] = {
296110,
},
["Teletransporte a Mecandria (Bahía de Prospección)"] = {
296111,
},
["Bota pesada antigua"] = {
296112,
296113,
},
["Mamporro con bota"] = {
296114,
},
["Cordura en riesgo"] = {
296115,
},
["Atuendo de Reno Jackson"] = {
296116,
},
["Enemigo poderoso - Visibilidad y conversación"] = {
296117,
},
["Teletransporte al Puerto de Zandalar (sub de Mecandria)"] = {
296119,
},
["Nature Cast (Omni)"] = {
296121,
},
["Red de pesca enredada"] = {
296122,
296123,
},
["Potenciación esmeralda"] = {
296126,
298161,
},
["Resonancia: Envoltura de judicar"] = {
296127,
},
["Barrido duradero"] = {
296129,
},
["Resonancia: Maestría de judicar"] = {
296132,
},
["Alas aplastantes"] = {
296133,
},
["El pozo de la existencia"] = {
296136,
296138,
296184,
296192,
296193,
298305,
298346,
298348,
298349,
299524,
299526,
299527,
299528,
299530,
299935,
299936,
},
["Recolector de metal poco común"] = {
296137,
},
["Haz de defensa"] = {
296139,
},
["Corazón de bestiatrémula"] = {
296140,
347975,
},
["Conocimiento de la mortalidad"] = {
296141,
},
["Veta de osmenita"] = {
296143,
296144,
296145,
},
["Depósito de osmenita"] = {
296147,
296148,
296149,
},
["Explosión de conducto"] = {
296150,
299957,
299960,
299961,
299962,
299994,
301079,
301083,
301084,
301087,
301094,
301096,
301098,
301099,
301104,
301107,
301110,
301115,
301116,
301118,
301120,
},
["Lanza vengativa"] = {
296151,
},
["Resonancia: Voluntad del imperador"] = {
296152,
},
["Lanza veloz"] = {
296156,
},
["Lanza de carga"] = {
296157,
},
["Resonancia: Maldad del imperador"] = {
296160,
},
["Lanza sanadora"] = {
296161,
},
["Tirando de alga"] = {
296164,
},
["Misil de metal poco común 3"] = {
296165,
},
["Tiempo de reutilización de tutorial de piedra de hogar"] = {
296166,
},
["Haz de algas"] = {
296167,
},
["kramer test spell2 - crit buff"] = {
296168,
},
["Lanza de alma"] = {
296170,
},
["Misil de metal poco común (piezas de repuesto) 1"] = {
296171,
},
["Lanzar baya"] = {
296174,
1249627,
1255235,
},
["Llevar barrica (azerita) en cuclillas"] = {
296175,
},
["Interrumpir barrera"] = {
296176,
},
["Carga de fuego"] = {
296177,
445209,
445210,
445211,
445214,
},
["Carga esquiva"] = {
296179,
},
["Llevar azerita en cuclillas"] = {
296180,
},
["Carga fulgurante"] = {
296181,
},
["Resonancia: Senda del conquistador"] = {
296183,
},
["Carga aventadora"] = {
296185,
},
["Ferocidad del ejecutor"] = {
296186,
},
["Misil de metal poco común 1"] = {
296187,
296311,
},
["Llevar pila de bombas en cuclillas"] = {
296188,
},
["Bisecar vitalidad"] = {
296190,
},
["Llevar Kaja'Colas en cuclillas"] = {
296191,
},
["Llevar motor (Horda de Hierro) en cuclillas"] = {
296194,
},
["Jetpack (No Flames)"] = {
296196,
},
["Jetpack (Only Flames)"] = {
296198,
},
["Brillo de escamas angelicales"] = {
296206,
},
["Semilla de Eonar"] = {
296207,
296211,
296212,
299939,
299940,
305500,
},
["Esencia de corazón"] = {
296208,
298554,
},
["Explosión azul"] = {
296209,
},
["Robot centinela"] = {
296215,
296218,
296219,
296227,
296443,
296445,
296446,
},
["Activar robot centinela"] = {
296216,
296444,
},
["Explosión naranja"] = {
296222,
},
["Conducto de vitalidad"] = {
296223,
296225,
296228,
296229,
296230,
296232,
296233,
299550,
299551,
299552,
299554,
299559,
299560,
299951,
299954,
299955,
299958,
299959,
303460,
303463,
303472,
304722,
314008,
314018,
314022,
},
["Explosión verde"] = {
296224,
},
["Jugo"] = {
296226,
},
["Conducto de vitalidad (Sin usar)"] = {
296231,
},
["Color Hater Attack Player"] = {
296237,
},
["No comprimido"] = {
296239,
},
["Colisión de cazador asesino"] = {
296244,
},
["Runatormenta"] = {
296245,
},
["Recoger veneno"] = {
296246,
},
["Tambor (Zandalari)"] = {
296248,
},
["Antorcha de luz profunda"] = {
296252,
},
["Toxina de bocadragón"] = {
296254,
296897,
},
["Impulso de La ayuda de un hermano"] = {
296256,
},
["Abriendo el reino del miedo"] = {
296257,
},
["Hackeo"] = {
296260,
},
["Purificar tótem"] = {
296265,
},
["Talismán espejo"] = {
296271,
296273,
},
["Electrocución de jefe"] = {
296272,
},
["Invocar a Pronk"] = {
296274,
},
["Resonancia: Versatilidad del arconte"] = {
296277,
},
["Teletransporte antiintrusiones"] = {
296279,
},
["Arconte infinito"] = {
296280,
},
["Arconte llameante"] = {
296282,
},
["Invocar elementales corruptos"] = {
296283,
296293,
296312,
},
["Arconte duradero"] = {
296284,
},
["Invocar botón"] = {
296285,
},
["Arconte furioso"] = {
296288,
},
["Acumulación de ira"] = {
296289,
},
["Resonancia: Vuelo del arconte"] = {
296290,
},
["Abrazo de justicia"] = {
296291,
},
["Apalizado"] = {
296297,
},
["Sombrero maravilloso de Murloco"] = {
296301,
296435,
},
["Aprender varitas"] = {
296302,
},
["Trozo prismático"] = {
296307,
},
["¡¡Eyectar!!"] = {
296308,
},
["Alma prismática"] = {
296309,
},
["Celda de ánima saqueada"] = {
296316,
},
["Aspirar a la perfección"] = {
296320,
296321,
296322,
296324,
296330,
299367,
299369,
309447,
},
["Activar destrozador omega"] = {
296323,
},
["Visión de perfección"] = {
296325,
296326,
296327,
296328,
297736,
297737,
297738,
297739,
297745,
297866,
297868,
297869,
298084,
298130,
299296,
299297,
299298,
299299,
299368,
299370,
302585,
302656,
302657,
303342,
303344,
303345,
304185,
},
["Cancelar inquina"] = {
296329,
},
["Claridad lunar"] = {
296334,
296475,
},
["Activar aura"] = {
296335,
296352,
},
["Alerta y precaución"] = {
296336,
},
["Subyugar espíritu"] = {
296355,
},
["Aullido de furia"] = {
296356,
},
["Explorando el palacio"] = {
296360,
300994,
303749,
305280,
},
["Subyugar esencia"] = {
296365,
},
["Subyugar alma"] = {
296372,
296374,
},
["Barra de energía de bobina Tesla grande"] = {
296382,
},
["Carga de barra de energía de bobina Tesla grande"] = {
296384,
},
["Receptor de radio encriptada"] = {
296386,
},
["Radio desechable"] = {
296387,
},
["Aumento de electroaturdimiento"] = {
296390,
},
["Teletransporte: Nazjatar"] = {
296394,
299868,
305017,
305019,
},
["Succión de portal"] = {
296395,
296402,
296406,
},
["Espectro de tormenta"] = {
296408,
},
["Invocar a sir Finley Mrrgglton"] = {
296410,
296411,
},
["Aura de doble visión"] = {
296412,
},
["Invocar centinela sangraleta"] = {
296416,
},
["Arcanado"] = {
296419,
296421,
304068,
304070,
},
["Invocar hidromántico sangraleta"] = {
296425,
},
["Ráfaga de arcanado"] = {
296428,
296430,
296449,
304065,
304066,
304067,
},
["Haciendo que quede bonito"] = {
296429,
},
["Invocar cangrejo"] = {
296431,
361043,
373504,
},
["Hoces"] = {
296436,
},
["Baño del Vacío"] = {
296439,
},
["Atadura de energía"] = {
296450,
330884,
330894,
},
["Persecución voraz"] = {
296452,
402914,
403039,
426662,
426663,
},
["Desvanecerse en la nada"] = {
296454,
341532,
341533,
341907,
341918,
382514,
386237,
},
["Destructor"] = {
296458,
},
["Trampa de borrasca"] = {
296459,
296460,
296462,
296506,
296508,
296509,
300098,
},
["Greasemonkey Skysneaker - Player (Reverse Cast)"] = {
296461,
},
["Viaje en el espiacielos de los Mecánicos"] = {
296463,
},
["Relé de refuerzo"] = {
296464,
299937,
301351,
302165,
302166,
302169,
302272,
303552,
303553,
303554,
},
["Teletransporte a puerto de Zuldazar (con vehículo)"] = {
296466,
},
["Interact (Summon Greasemonkey Skysneaker)"] = {
296467,
},
["Destrozar coral"] = {
296470,
296471,
},
["Legado del sumo sacerdote"] = {
296485,
313892,
},
["Alteración climática local"] = {
296486,
296574,
},
["Selector definitivo"] = {
296493,
},
["Legado de la hoja de las Sombras"] = {
296499,
313836,
},
["Legado del alto señor"] = {
296502,
313843,
},
["Legado del señor de la batalla"] = {
296503,
313857,
},
["Legado del destripador"] = {
296504,
313821,
},
["Legado del señor de la Muerte"] = {
296507,
313850,
},
["Reptador espeluznante"] = {
296510,
},
["Bobina Tesla"] = {
296511,
305038,
305040,
305041,
454912,
},
["Superbomba 9000"] = {
296513,
},
["Brecha mental"] = {
296515,
},
["Prisión de marea"] = {
296516,
},
["Duración de batería robótica de negación de área"] = {
296517,
},
["Garras hambrientas"] = {
296525,
296593,
},
["Ataque de arpía"] = {
296526,
},
["Teletransporte a Ataque de arpía"] = {
296528,
},
["Reducción de salud"] = {
296531,
},
["Detonación de ATOMIKA Mk. II"] = {
296533,
296541,
304719,
},
["Crecimiento de coral"] = {
296534,
296554,
296555,
296556,
296569,
299584,
299689,
302858,
440424,
},
["Veneno de hoja espiral"] = {
296539,
},
["Consumir mente"] = {
296540,
},
["Armadura de concha cónica"] = {
296547,
},
["Desaparición de diablillo"] = {
296557,
},
["Estática remanente"] = {
296560,
},
["Contaminar suelo"] = {
296561,
},
["PvP Rune Rejuv Visual (New)"] = {
296579,
},
["Invocar potenciamiento de rejuvenecimiento"] = {
296580,
},
["PvP Rune Berserking Visual (New)"] = {
296582,
},
["PvP Rune Speed Visual (New)"] = {
296583,
},
["Invocar potenciamiento de rabia"] = {
296584,
},
["Invocar potenciamiento de velocidad"] = {
296585,
},
["PvP Rune Haste Visual (New)"] = {
296588,
},
["PvP Rune Defense Visual (New)"] = {
296589,
},
["Listos para partir"] = {
296590,
},
["Invocar potenciamiento de celeridad"] = {
296591,
},
["Invocar potenciamiento de defensa"] = {
296592,
},
["Tiburón ballena exprés"] = {
296594,
305379,
},
["CLAC-371"] = {
296595,
296597,
},
["Llave maestra"] = {
296601,
1223075,
1237238,
},
["Tambor (hobgoblin)"] = {
296605,
},
["Purificar esquirlas"] = {
296615,
},
["Successful Remove Aura Visual [DNT]"] = {
296620,
},
["Gral entra"] = {
296621,
},
["Gancho de las profundidades"] = {
296623,
},
["Agujereado"] = {
296624,
},
["Teletransporte a Mecandria (submarino de la Horda)"] = {
296630,
},
["Tirando de vid"] = {
296639,
},
["Misil de piedra rúnica"] = {
296640,
},
["Haz de vid de azotador"] = {
296642,
413987,
429600,
441534,
},
["Salpicaduras de azotador"] = {
296643,
414141,
430012,
1270904,
1271190,
},
["Reubicador temporal"] = {
296644,
299137,
299138,
299139,
299894,
},
["Desplegar robot de negación de área"] = {
296645,
302167,
304805,
304859,
304861,
},
["Flotabilidad"] = {
296648,
},
["Controlar vigía"] = {
296649,
296652,
},
["Desvanecimiento"] = {
296651,
},
["Mejora (rápido)"] = {
296655,
},
["Mejora (lento)"] = {
296656,
},
["Interact (Ride Jetpack to Beach)"] = {
296657,
297451,
},
["Jetpack (With Flames)"] = {
296658,
},
["Cancel: Jetpack (With Flames)"] = {
296659,
},
["Ola ondulante"] = {
296662,
296671,
296688,
296913,
404819,
404821,
404829,
404830,
},
["Mover barra"] = {
296666,
},
["Hacia la ley"] = {
296667,
},
["Apéndice acechante"] = {
296669,
296670,
296674,
},
["Teletransporte a La Vorágine"] = {
296681,
},
["Teletransporte fuera de La Vorágine"] = {
296682,
},
["Resonancia: Paso destrozador"] = {
296683,
},
["Sentencia ígnea"] = {
296684,
},
["Jetpack (With Flames - Cast From Vehicle)"] = {
296685,
1308407,
},
["Cancel: Jetpack (With Flames - Cast From Vehicle)"] = {
296686,
},
["Interact (Ride Jetpack to Submarine)"] = {
296690,
},
["Temblor retumbante"] = {
296698,
},
["Sacudida de vendaval"] = {
296701,
304098,
},
["Conflagración sagrada"] = {
296702,
},
["Separación de poderes"] = {
296704,
296716,
},
["Interact  (Summon Keeper Disc)"] = {
296720,
},
["Disco de vigilante"] = {
296721,
},
["Montar sobre vehículo: Disco de vigilante"] = {
296722,
},
["Telonis' Prized Leather - Aggressive Faction (DNT)"] = {
296724,
},
["Azote de percebes"] = {
296725,
},
["Coral cortante"] = {
296726,
296752,
302534,
},
["Sheza's Prized Leather - Aggressive Faction (DNT)"] = {
296728,
},
["Erupción venenosa"] = {
296729,
296732,
1294656,
1294965,
1294968,
1294997,
},
["Teletransporte: Cima de la Aguja"] = {
296730,
297103,
},
["Sistema de defensa de bobina Tesla"] = {
296731,
},
["Sanar geomántico"] = {
296749,
},
["Desmontar pez"] = {
296750,
},
["Superar tus límites"] = {
296755,
},
["Destruyecorduras"] = {
296756,
},
["Mejora de objetos"] = {
296758,
297032,
306008,
306011,
306012,
},
["Halcón fúlgido"] = {
296759,
},
["Canalizar Corazón"] = {
296760,
296761,
296763,
296765,
296766,
296776,
298076,
},
["Equilibrio del poder"] = {
296767,
296768,
296795,
296797,
},
["Palpos pesados"] = {
296769,
296854,
296857,
296873,
},
["Play RTC: MOTHER, Magni and the Dragons"] = {
296771,
296772,
},
["Play RTC: Magni Celebration"] = {
296773,
296775,
305263,
305264,
},
["Conducto arcano"] = {
296774,
297938,
301647,
301648,
},
["Cólera del Rey del Sol"] = {
296778,
321866,
},
["Elegido del Rey del Sol"] = {
296779,
},
["Invocar a Yu'lon"] = {
296783,
},
["Mecaciclo modelo W"] = {
296788,
304162,
},
["Zapatillas de montura hinchables"] = {
296790,
296863,
299971,
301413,
},
["Favor de Chi-Ji"] = {
296793,
299726,
},
["Llama de esperanza"] = {
296794,
426958,
429604,
429633,
436975,
},
["Locura: Miedo a la oscuridad"] = {
296798,
},
["Mirada de los fervientes"] = {
296799,
},
["Módulo de aprisionamiento de ATOMIKA"] = {
296801,
296803,
},
["Invocar a Chi-Ji"] = {
296802,
},
["Confalón de batalla Ramkahen"] = {
296804,
296806,
296808,
},
["Toxinas territoriales"] = {
296807,
296812,
296836,
296853,
},
["Locura: Miedo a la muerte"] = {
296809,
},
["Titanic Forging - Check Demon Creator Range (DNT)"] = {
296811,
},
["Titanic Forging - Periodic Demon Creator Range Check (DNT)"] = {
296813,
},
["Bendición de la grulla"] = {
296814,
},
["Invocar a Niuzao"] = {
296818,
296819,
296820,
},
["Freno de emergencia"] = {
296825,
296826,
},
["Amenaza periódica"] = {
296831,
},
["Automuerteinstant"] = {
296832,
},
["Dogma maníaco"] = {
296833,
296834,
},
["Almamuerta"] = {
296835,
},
["Barda de jinete cómoda"] = {
296837,
299293,
300027,
301411,
324735,
},
["Engranaje reparado"] = {
296845,
},
["Aura opresiva"] = {
296846,
296847,
},
["Veredicto fanático"] = {
296850,
296851,
296852,
},
["Máxima velocidad"] = {
296855,
},
["Text Read"] = {
296862,
},
["Guarida de Gazlowe"] = {
296867,
},
["Acelerar crecimiento"] = {
296868,
},
["Erupción desmesurada"] = {
296870,
},
["Estasis Crepuscular"] = {
296871,
300648,
},
["Invocar a Skaggit"] = {
296878,
296917,
299857,
},
["Invocar a Jack el Martillo"] = {
296879,
297554,
299859,
},
["Invocar a mecánico ingeniero 1"] = {
296880,
},
["Invocar a mecánico ingeniero 2"] = {
296881,
},
["Invocar a mecánico ingeniero 3"] = {
296882,
},
["Cámara penetrada"] = {
296883,
},
["Poder desencadenado"] = {
296894,
302465,
349918,
},
["Place Wood Cover (DNT)"] = {
296919,
},
["A punto de sucumbir"] = {
296921,
},
["Abrir cámaras de crecimiento"] = {
296923,
},
["Distractor de ATOMIKA"] = {
296925,
296927,
296928,
},
["Azerita voltaica"] = {
296930,
296938,
296939,
296940,
296941,
296942,
296943,
296944,
297229,
},
["Holograma materializado"] = {
296946,
},
["Arcana latente"] = {
296962,
296971,
305190,
},
["Tinta conductiva"] = {
296963,
296964,
302491,
302565,
302597,
},
["Potenciar forja"] = {
296966,
296968,
296998,
296999,
297009,
300966,
301199,
301200,
304967,
304968,
422939,
},
["Dañar alma"] = {
296978,
},
["Juguete"] = {
296982,
296989,
},
["Crear juguete"] = {
296984,
},
["Juguete en boca"] = {
296985,
300563,
},
["Invocar juguete"] = {
296986,
},
["Desaparición de todo"] = {
296987,
445908,
},
["Coger juguete"] = {
296991,
},
["Buscando civiles"] = {
297006,
},
["Teletransporte a Silithus"] = {
297010,
297269,
297270,
301590,
301591,
316727,
321713,
321714,
},
["Ir a otra parte"] = {
297011,
},
["Atar a la realidad"] = {
297013,
},
["Grito de Padre de la Manada"] = {
297016,
},
["Cadena de sufrimiento rota"] = {
297022,
},
["Cadena de sufrimiento"] = {
297023,
297036,
297038,
297104,
305188,
},
["Eco de alma"] = {
297024,
297025,
297026,
297028,
297031,
},
["Ojo perforador"] = {
297027,
},
["Orbe de muerte"] = {
297041,
297046,
297047,
297111,
},
["Mesa de alimentos nutritivos pero jugosos y apetitosos para rebeldes"] = {
297048,
297105,
297106,
297107,
},
["Invocar tormentillas"] = {
297049,
297062,
},
["Invocar tormentilla"] = {
297052,
304193,
389877,
},
["Estatua de marfil"] = {
297060,
},
["Ojo de Theras"] = {
297061,
},
["Elixir de Slen"] = {
297067,
},
["Crear esquemas de núcleo de energía"] = {
297068,
},
["Suprimir a los débiles"] = {
297072,
297073,
297076,
},
["Sopa de pescado fragante"] = {
297074,
297075,
297077,
},
["\"Big Meca\" del MecaDowals"] = {
297078,
297079,
297080,
},
["Patatuela marinera"] = {
297081,
297082,
297083,
},
["Croqueta de frito abisal"] = {
297084,
297085,
297086,
},
["Bil'Tong"] = {
297087,
297088,
297089,
},
["Alforjacaídas"] = {
297090,
300031,
301409,
},
["Sangre del enemigo"] = {
297108,
297120,
297122,
297969,
297970,
297971,
298182,
298183,
298273,
298277,
299039,
},
["Temblor de pantalla propia"] = {
297110,
368230,
1275674,
1304446,
},
["Resguardo de poder"] = {
297113,
297306,
299178,
300551,
300828,
300829,
},
["Frenesí vengativo"] = {
297131,
297138,
},
["Contramedida defensiva"] = {
297133,
299428,
300996,
303941,
},
["Observador"] = {
297145,
299996,
299998,
299999,
300000,
},
["Empapado de sangre"] = {
297147,
297162,
297168,
297177,
297178,
298274,
298275,
1284613,
},
["Llamada de Madre de la Manada"] = {
297149,
297151,
},
["Potenciación de la Luz"] = {
297150,
},
["Golpe de olvido"] = {
297153,
},
["Talismán abandonado"] = {
297154,
},
["Varita del Vacío"] = {
297155,
},
["Itinerante de Chatarralandia"] = {
297157,
},
["Bestias de las profundidades"] = {
297158,
},
["Agenda de construcción: Equipo de excavación 3"] = {
297167,
},
["Efecto de transición de piso"] = {
297170,
},
["Lanzar muestra"] = {
297171,
},
["Mente casi perdida"] = {
297173,
},
["Orbe de inversión"] = {
297175,
297180,
297182,
297183,
297186,
297188,
297189,
297191,
},
["Mente perdida"] = {
297176,
302896,
316864,
316865,
319927,
322092,
337068,
474309,
},
["Donar piezas de repuesto (25) - Equipo de excavación 3"] = {
297179,
},
["Bofetada húmeda"] = {
297194,
430149,
},
["Llama esmeralda"] = {
297195,
},
["Séquito real"] = {
297196,
},
["Camarera"] = {
297197,
},
["Azerita expuesta"] = {
297201,
297203,
297206,
},
["Incineración volátil"] = {
297202,
297213,
297245,
313271,
},
["Atar a los infieles"] = {
297207,
297211,
297214,
297221,
297223,
297232,
297233,
},
["Recuperar mente"] = {
297209,
},
["Invocar elemental del Vacío inferior"] = {
297215,
},
["Donar célula de energía (1) - Equipo de excavación 3"] = {
297216,
},
["Poder de favor"] = {
297217,
},
["Magia de favor"] = {
297218,
},
["Mente recuperada"] = {
297219,
},
["Relámpago retorcido"] = {
297220,
},
["Descarga de gas"] = {
297230,
},
["[DNT] Charge Barrier"] = {
297235,
},
["Beso oscuro"] = {
297236,
297268,
297271,
},
["Tótem de hambre insaciable"] = {
297237,
},
["Coral regenerativo"] = {
297238,
302836,
302844,
302851,
302855,
},
["[DNT] Ping Barricade"] = {
297239,
},
["Mente restaurada"] = {
297241,
305074,
313478,
},
["Mente perdida recuperada"] = {
297247,
},
["[DNT] AI Cast Ping"] = {
297253,
},
["Rostro de mente perdida"] = {
297258,
297260,
},
["Abjuración acuática"] = {
297267,
},
["Fluido luminiscente"] = {
297273,
},
["Invocar Fluido luminiscente"] = {
297274,
},
["Ritual de Alexstrasza"] = {
297275,
},
["Ritual de Merithra"] = {
297276,
},
["Ritual de Kalecgos"] = {
297277,
},
["Ritual de Cuerno de Ébano"] = {
297278,
},
["Cancelar aura de ritual"] = {
297279,
},
["Powen liberado"] = {
297280,
},
["Ritual de Cromi"] = {
297281,
},
["Algas pegajosas"] = {
297282,
},
["Llamada del draco negro"] = {
297285,
},
["Protocolo de evacuación"] = {
297286,
302460,
302493,
304218,
306465,
306466,
306552,
306553,
311020,
311036,
311042,
311043,
312522,
314000,
314916,
314917,
319828,
320174,
470828,
470830,
},
["Armonización de forja"] = {
297289,
},
["Vista de mente perdida"] = {
297291,
},
["Caparazón espinado"] = {
297292,
297304,
},
["Invocar guardián de Rupert"] = {
297296,
298935,
},
["Invocar guardián de Brok"] = {
297297,
297298,
},
["Descarga refrescante"] = {
297303,
},
["Corrupción de mareas"] = {
297307,
},
["Robar vitalidad"] = {
297310,
1301641,
1301644,
},
["Sacudida del Vacío"] = {
297315,
},
["Apurar conversación"] = {
297317,
},
["Arrebato de fanático"] = {
297319,
297320,
297323,
},
["Arrebato violento"] = {
297325,
386477,
386478,
},
["[DNT] Flying Barriers"] = {
297328,
297329,
},
["Invocar centinelas"] = {
297331,
},
["Infierno grasoso"] = {
297339,
},
["Lanzar piedra enorme"] = {
297340,
297341,
},
["[DNT] Summoned Vehicle"] = {
297342,
},
["Aura de nivel 6"] = {
297343,
297474,
297507,
297604,
297634,
297675,
},
["Aura de nivel 7"] = {
297344,
297475,
297508,
297605,
297635,
297676,
},
["Aura de nivel 8"] = {
297345,
297476,
297509,
297606,
297636,
297677,
},
["Aura de nivel 9"] = {
297346,
297478,
297510,
297607,
297637,
297678,
},
["Aura de nivel 10"] = {
297347,
297479,
297511,
297608,
297638,
297679,
},
["Aura de nivel 11"] = {
297348,
297480,
297513,
297609,
297639,
297680,
},
["Aura de nivel 12"] = {
297349,
297481,
297514,
297610,
297640,
297681,
},
["Aura de nivel 13"] = {
297350,
297482,
297515,
297611,
297641,
297682,
},
["Aura de nivel 14"] = {
297351,
297483,
297520,
297612,
297642,
297683,
},
["Aura de nivel 15"] = {
297352,
297484,
297521,
297613,
297643,
297684,
},
["Aura de nivel 16"] = {
297353,
297485,
297522,
297614,
297644,
297685,
},
["Aura de nivel 17"] = {
297355,
297486,
297523,
297615,
297645,
297686,
},
["Aura de nivel 18"] = {
297356,
297487,
297524,
297616,
297646,
297687,
},
["Aura de nivel 19"] = {
297357,
297488,
297525,
297617,
297647,
297688,
},
["Aura de nivel 20"] = {
297359,
297489,
297526,
297618,
297649,
297690,
},
["Aura de nivel 21"] = {
297360,
297490,
297527,
297619,
297650,
297691,
},
["Aura de nivel 22"] = {
297361,
297491,
297528,
297620,
297651,
297692,
},
["Aura de nivel 23"] = {
297362,
297492,
297529,
297621,
297652,
297693,
},
["Aura de nivel 24"] = {
297363,
297493,
297530,
297622,
297653,
297694,
},
["Aura de nivel 25"] = {
297364,
297494,
297531,
297623,
297654,
297695,
},
["Ánima de la Vida y la Muerte"] = {
297365,
298286,
298287,
298288,
},
["Aura de nivel 26"] = {
297366,
297495,
297532,
297624,
297655,
297696,
},
["Aura de nivel 27"] = {
297367,
297496,
297533,
297625,
297657,
297697,
},
["Aura de nivel 28"] = {
297368,
297497,
297534,
297626,
297658,
297698,
},
["Aura de nivel 29"] = {
297369,
297498,
297535,
297627,
297659,
297699,
},
["Aura de nivel 30"] = {
297370,
297499,
297536,
297628,
297660,
297700,
},
["Inversión de fortuna"] = {
297371,
339495,
339498,
},
["Inversión de fortuna superior"] = {
297372,
},
["Formar filas"] = {
297373,
297377,
298022,
298050,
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
["Imbuir forja del Corazón"] = {
297374,
},
["Espíritu de preservación"] = {
297375,
297546,
297547,
297935,
297961,
297964,
297965,
298184,
298309,
298312,
299149,
},
["Resolución de la fortuna"] = {
297376,
},
["Brebaje refrescante"] = {
297379,
298012,
303241,
},
["Invocar linaje"] = {
297381,
297400,
420028,
},
["Romper filas"] = {
297385,
298070,
471645,
471648,
471650,
1216488,
1216489,
1216490,
},
["Inicio de los resguardos"] = {
297386,
},
["Mente caída"] = {
297387,
},
["Charco de grasa"] = {
297389,
},
["Has entrado en la visión"] = {
297394,
297408,
307783,
},
["Repulsión y muerte de trogg"] = {
297395,
},
["Lanzar granadas a lo loco"] = {
297399,
297401,
298874,
298875,
},
["Quemator 5000"] = {
297405,
},
["Espíritu devoto"] = {
297411,
297412,
297542,
297544,
298185,
298302,
298304,
310530,
316007,
319919,
},
["Llaves de grillete"] = {
297413,
},
["Sin formación"] = {
297419,
},
["Furia de Torcali"] = {
297420,
297422,
},
["Carga de salto trogg"] = {
297424,
},
["Visión de Ventormenta"] = {
297427,
},
["Nadar"] = {
297428,
303487,
333688,
403075,
},
["Jabalina de Suramar"] = {
297432,
297434,
301995,
303748,
},
["[DNT] Barrier Trigger"] = {
297435,
297436,
},
["Selector de hechizo de lady Gobernalle"] = {
297437,
},
["Caracola visual"] = {
297438,
},
["Caracola no visual"] = {
297439,
304380,
},
["Cebo pinchado en un palo"] = {
297445,
},
["Esencia de aliento de dragón"] = {
297446,
},
["Dientes succionadores"] = {
297447,
},
["[DNT] Phase Aura"] = {
297448,
428304,
429756,
429761,
429852,
1230336,
1230357,
1237216,
1243329,
1243330,
1248081,
1281703,
1281704,
},
["[DNT] Voluntary Dismount"] = {
297449,
297450,
297452,
297453,
},
["[DNT] Despawn All"] = {
297462,
},
["Soldador por puntos"] = {
297463,
297467,
},
["Jetpack (With Flames + Anims - Hobgoblin)"] = {
297464,
},
["[DNT] Abandon Ping"] = {
297468,
},
["Aura de nivel 1"] = {
297469,
297501,
297599,
297629,
297661,
},
["Aura de nivel 2"] = {
297470,
297503,
297600,
297630,
297669,
},
["Aura de nivel 3"] = {
297471,
297504,
297601,
297631,
297670,
},
["Aura de nivel 4"] = {
297472,
297505,
297602,
297632,
297671,
},
["Aura de nivel 5"] = {
297473,
297506,
297603,
297633,
297674,
},
["Nelu encontrada"] = {
297502,
},
["Salchicha deliciosa"] = {
297517,
},
["Príncipe Erazmin encontrado"] = {
297518,
298190,
},
["Llamas intensas"] = {
297537,
297539,
390530,
458775,
458778,
},
["Vara del Rey del Trueno"] = {
297545,
},
["Heraldo muerto"] = {
297549,
},
["Powen encontrado"] = {
297550,
},
["Sandel encontrado"] = {
297552,
},
["Recolección de veneno"] = {
297559,
},
["Cría de Torcali"] = {
297560,
},
["Caracola exterior oculta"] = {
297561,
},
["Comer salchicha"] = {
297563,
297963,
303240,
},
["Sentencia aplazada"] = {
297564,
297566,
297578,
302645,
302651,
302674,
303117,
304128,
},
["Trabajo de múrloc"] = {
297573,
},
["Colmillo de bestiatrémula"] = {
297576,
297577,
297579,
300318,
},
["Estado de mecagnomo"] = {
297581,
},
["Obedece o sufre"] = {
297585,
303124,
},
["Armamento de azerita"] = {
297587,
298310,
299734,
299738,
299739,
299740,
299741,
303450,
},
["Marco de unidad de escolta"] = {
297589,
},
["Tótem ámbar"] = {
297590,
},
["Marcar tecnología robada"] = {
297596,
297597,
},
["Aislamiento"] = {
297648,
297656,
297672,
297673,
303121,
312811,
312824,
312826,
401493,
1259438,
1259440,
},
["Pellizquito"] = {
297662,
412669,
},
["Pellizco aplastante"] = {
297665,
1214246,
},
["Barra de energía de machaque cargada"] = {
297689,
297701,
},
["Ha donado para plataforma de lanzamiento"] = {
297702,
},
["AOE Kill Credit: Launch Pads"] = {
297703,
},
["Donar piezas de repuesto (20) - Plataforma de lanzamiento 1"] = {
297704,
},
["Agenda de construcción: Plataforma de lanzamiento 1"] = {
297705,
},
["Donar piezas de repuesto (20) - Plataforma de lanzamiento 2"] = {
297707,
},
["Donar piezas de repuesto (20) - Plataforma de lanzamiento 3"] = {
297708,
},
["Donar piezas de repuesto (20) - Plataforma de lanzamiento 4"] = {
297709,
},
["Donar piezas de repuesto (20) - Plataforma de lanzamiento 5"] = {
297710,
},
["Donar piezas de repuesto (20) - Plataforma de lanzamiento 6"] = {
297711,
},
["Donar piezas de repuesto (20) - Plataforma de lanzamiento 7"] = {
297712,
},
["Agenda de construcción: Plataforma de lanzamiento 2"] = {
297714,
},
["Agenda de construcción: Plataforma de lanzamiento 3"] = {
297715,
},
["Agenda de construcción: Plataforma de lanzamiento 4"] = {
297716,
},
["Agenda de construcción: Plataforma de lanzamiento 5"] = {
297717,
},
["Agenda de construcción: Plataforma de lanzamiento 6"] = {
297718,
},
["Agenda de construcción: Plataforma de lanzamiento 7"] = {
297719,
},
["Esposas de subyugador"] = {
297721,
297722,
},
["Placas para pezuñas de paso ligero"] = {
297729,
299712,
301412,
},
["Mochila cohete de Pernoóxido"] = {
297735,
1299345,
},
["Zancos acuáticos de Los Pescadores"] = {
297744,
297871,
299583,
},
["Llamada de Kritch"] = {
297802,
},
["Disparar pistola tecnológica"] = {
297805,
},
["Atragantándose"] = {
297806,
298037,
},
["Mejorar puntuación"] = {
297815,
},
["Géiser del Vacío"] = {
297819,
},
["Pringue tóxico"] = {
297821,
297913,
298223,
1319270,
},
["Machaque de bobina"] = {
297825,
297826,
},
["Chispa potente"] = {
297831,
297832,
297836,
297851,
301947,
301949,
304047,
},
["Útiles de ladrón encantados"] = {
297833,
},
["Ola tóxica"] = {
297834,
},
["Fusionarse"] = {
297835,
313019,
1241414,
1283267,
},
["Limpiar carne"] = {
297837,
297839,
388952,
388953,
},
["Confrontando la locura"] = {
297838,
},
["Sintonizado con el Vacío"] = {
297840,
},
["Exhortación"] = {
297842,
297848,
303166,
},
["Confrontar la locura"] = {
297845,
},
["Invocar a POGO"] = {
297847,
},
["Orbis de cristallum"] = {
297849,
},
["Disparo de chatarra fundida"] = {
297853,
297855,
},
["Invocar Cañón de chatarra"] = {
297856,
},
["Tornillo de chatarra"] = {
297858,
},
["Dinamitador de Collejas"] = {
297860,
297974,
},
["Círculo de puntos"] = {
297864,
297865,
},
["¡Atrápame!"] = {
297867,
297881,
},
["Invocar sup3rbobina"] = {
297870,
},
["Listo para atrapar"] = {
297874,
},
["Injerto de Mobius"] = {
297876,
297877,
297878,
298838,
},
["Invocar bestias de carne"] = {
297879,
},
["Energía efervescente"] = {
297882,
297883,
297899,
},
["Aura de fase de carretera"] = {
297888,
},
["Entrenamiento de cachorro"] = {
297889,
},
["Propulsor de nado"] = {
297890,
297891,
},
["Lanzamiento de esponja"] = {
297894,
},
["Corazón maldito"] = {
297898,
297900,
297907,
342239,
342252,
343416,
343421,
},
["Pulverizador desinfectante"] = {
297901,
297904,
298133,
},
["Visual de Decreto final"] = {
297905,
},
["Naga oculto"] = {
297906,
},
["Presenciar ataque"] = {
297908,
},
["Stand Alone Decree Visual"] = {
297915,
},
["Obey or Suffer Decree Visual"] = {
297916,
},
["Deferred Sentence Decree Visual"] = {
297917,
},
["Form Ranks Decree Visual"] = {
297918,
},
["Share the Pain Decree Visual"] = {
297919,
},
["Recuerdo de Val'kyr"] = {
297921,
},
["Barrera de percebes"] = {
297923,
},
["Vista"] = {
297933,
},
["Anhelo"] = {
297934,
304260,
},
["Recuerdos dolorosos"] = {
297937,
304267,
324831,
326824,
326833,
327432,
},
["Saturación del Vacío"] = {
297939,
},
["Preparar arpón"] = {
297940,
},
["Puente de circuito remoto"] = {
297941,
},
["El jugador sale de la mazmorra"] = {
297946,
},
["Aliado transportado"] = {
297950,
},
["Lanzamiento castigador"] = {
297953,
297955,
297956,
297957,
297958,
306071,
},
["Cancelar Pringue tóxico"] = {
297954,
},
["Proyección del Vacío"] = {
297959,
1299284,
},
["Invocar Decretos"] = {
297960,
},
["Infestación de locura"] = {
297962,
},
["Devorar armamento de Obleron"] = {
297966,
},
["Invocar escolta kyriano"] = {
297967,
297968,
},
["Varita de inundación"] = {
297977,
},
["[DNT] Seat Preparation"] = {
297978,
},
["Tragómetro"] = {
297980,
303051,
303232,
},
["Ataque de arcadas"] = {
297982,
},
["Decreto: Última palabra"] = {
297984,
},
["Devorador de Obleron"] = {
297988,
},
["Acuerdo de celeridad"] = {
297989,
297994,
298016,
},
["Acuerdo de versatilidad"] = {
297991,
297993,
297999,
},
["Acuerdo de maestría"] = {
297995,
298001,
298002,
},
["Posición de jugador"] = {
297996,
297997,
},
["Marcar a Rupert y a Brok"] = {
297998,
},
["Petrolera municipal de la Ciudad de Mecandria"] = {
298007,
},
["Acuerdo de golpe crítico"] = {
298009,
298010,
298011,
},
["Explosión de frío"] = {
298014,
},
["Disparo a quemarropa"] = {
298017,
},
["Marcar pasajero 1"] = {
298019,
},
["Lanzamiento inverso de montar en asiento 3"] = {
298023,
},
["Marcar pasajero 3"] = {
298024,
},
["Presa de Apalear"] = {
298026,
},
["Pinzada de tenazario"] = {
298029,
},
["Velo de la Reina"] = {
298030,
},
["Cierre Ley Arcano"] = {
298047,
298565,
298654,
298657,
298659,
},
["Cierre de runas Arcano"] = {
298048,
298598,
298661,
298663,
298665,
300496,
300857,
300927,
302286,
304095,
},
["Ráfaga fría"] = {
298054,
298055,
298056,
298057,
},
["Teletransporte al último piso"] = {
298058,
},
["Proyección holográfica"] = {
298067,
339778,
438103,
1226711,
1237355,
},
["Digitalización holográfica de piedra de hogar"] = {
298068,
299411,
},
["Poder rutilante"] = {
298072,
},
["Goteo de icor"] = {
298077,
298087,
298100,
298102,
298103,
299095,
305225,
305227,
},
["Haz caótico"] = {
298079,
},
["Invocar a Shaw"] = {
298089,
},
["Form Ranks Hidden Safe Aura"] = {
298090,
},
["Cancelar Mantener invocación"] = {
298091,
298406,
298498,
305506,
305921,
318912,
347828,
347832,
347834,
347835,
},
["Nuevo plato"] = {
298096,
298129,
303242,
},
["Machaque de robot de chatarra"] = {
298098,
},
["Apagando fuegos"] = {
298101,
298118,
},
["Géiser inestable"] = {
298106,
},
["Bunny Kill"] = {
298108,
},
["Aislante bentónico"] = {
298109,
},
["Jabalina"] = {
298110,
298113,
298114,
},
["Orbe de marea"] = {
298111,
298115,
298116,
},
["Orbes de relámpagos"] = {
298119,
298120,
298121,
298132,
},
["Babeado"] = {
298124,
298125,
298259,
303530,
1304935,
},
["Teletransporte propio de pringue"] = {
298126,
},
["Cobertura de robot de pringue"] = {
298127,
},
["Aura de descargas de choque de escarcha"] = {
298128,
},
["Dispositivo de transferencia de protocolo"] = {
298134,
},
["Pollo cohete de emergencia"] = {
298136,
299099,
374206,
374207,
},
["Caja de batalla"] = {
298137,
},
["Insignia de la Resistencia de Pernoóxido"] = {
298138,
298151,
420222,
},
["Requisa de Pernoóxido"] = {
298140,
},
["Subrutina: optimización"] = {
298141,
299464,
306242,
},
["Zin'anthid"] = {
298142,
298143,
298144,
},
["Marcar chorrobot"] = {
298145,
298216,
},
["Poción de batalla de agilidad superior"] = {
298146,
298729,
298730,
298731,
},
["Poción de batalla de intelecto superior"] = {
298152,
298741,
298742,
298743,
},
["Poción de batalla de aguante superior"] = {
298153,
298747,
298748,
298749,
},
["Poción de batalla de fuerza superior"] = {
298154,
298750,
298751,
298752,
},
["Poción de piel de acero superior"] = {
298155,
298734,
298735,
298736,
},
["Picadura insensibilizante"] = {
298156,
},
["Poción de reconstitución"] = {
298157,
298737,
298738,
298740,
},
["Energías en fuga"] = {
298159,
298171,
298214,
298236,
298322,
298323,
},
["[DNT] Sausage Tracking"] = {
298162,
},
["Parálisis cardíaca"] = {
298164,
},
["Cancelar Potenciación esmeralda parcial"] = {
298165,
},
["Cancelar Potenciación esmeralda total"] = {
298166,
},
["Égida de las profundidades"] = {
298168,
298169,
298174,
298186,
298353,
298503,
299237,
299238,
299239,
299240,
299273,
299275,
304693,
},
["Dispositivo de eco explosivo"] = {
298175,
},
["Conversación: fuerzas nagas"] = {
298177,
},
["Datos de eco explosivo"] = {
298179,
298203,
},
["Sup3rmódulo: POGO"] = {
298188,
298255,
},
["Sup3rmódulo: sup3rbobina"] = {
298189,
298257,
},
["Sup3rmódulo: cañón de chatarra"] = {
298191,
298256,
},
["Espacio de lucha"] = {
298194,
298195,
354030,
},
["Invertir mente"] = {
298201,
},
["¡Múrlocs a la carrera!"] = {
298206,
},
["Protocolo de transferencia"] = {
298208,
},
["Comprimir veneno"] = {
298210,
},
["Cubierto de cartas"] = {
298211,
},
["Descarga de lodo"] = {
298212,
338011,
339925,
},
["Un amigo gigante"] = {
298217,
298361,
},
["Controlador de decreto"] = {
298218,
},
["Poción de proximidad potenciada"] = {
298225,
298726,
298727,
298728,
},
["Efecto de congelación de visión"] = {
298226,
},
["Invocar a la almirante Garrick"] = {
298233,
},
["Invocar guardián de Cork"] = {
298234,
},
["Partida de gigante"] = {
298237,
303827,
},
["Interact (Summon Symmetry)"] = {
298239,
},
["Disfraz de ogro"] = {
298241,
},
["Fluido de incubación"] = {
298242,
298306,
298314,
},
["Untalent Raid"] = {
298243,
},
["Viaje de simetría"] = {
298248,
},
["¡Mejora!"] = {
298253,
},
["Calmar tierra"] = {
298254,
},
["Llevar cubo de basura"] = {
298258,
310961,
},
["Decreto: Sentencia aplazada"] = {
298260,
},
["Decreto: Formar filas"] = {
298261,
},
["Decreto: Aislamiento"] = {
298262,
},
["Decreto: Obedece o sufre"] = {
298263,
},
["Inmunidad a Pringue tóxico"] = {
298264,
},
["Sueños lúcidos"] = {
298268,
298318,
298321,
298324,
298325,
298327,
298328,
298329,
298330,
298331,
298332,
298333,
298334,
298337,
298339,
298343,
298373,
298404,
298405,
299058,
299371,
299373,
304501,
304632,
304633,
352779,
353477,
358122,
},
["Piedra enorme"] = {
298272,
},
["Preparar tridente"] = {
298276,
},
["Activador general 2"] = {
298283,
316926,
},
["Descalificado"] = {
298293,
326160,
328807,
392728,
},
["Vínculo de Piedramar"] = {
298294,
},
["Poción de resolución enfocada"] = {
298317,
298744,
298745,
298746,
},
["Lanza cargada"] = {
298320,
298422,
298425,
300605,
301078,
321009,
321034,
321088,
322137,
324663,
328462,
328463,
328466,
333887,
334207,
342652,
},
["KRISPYR"] = {
298326,
},
["[DNT] Chowdown Vision"] = {
298335,
},
["Moco bioluminiscente"] = {
298336,
},
["Machacar robot"] = {
298345,
},
["Explosión de las mareas"] = {
298356,
},
["Recuerdo de sueños lúcidos"] = {
298357,
298376,
298377,
299300,
299302,
299304,
299305,
299372,
299374,
300120,
303399,
303412,
},
["Luz bioluminiscente"] = {
298358,
298494,
299332,
},
["Marcar a Lindie y a Cork"] = {
298359,
},
["Montar en gigante"] = {
298362,
},
["Lanzar concha"] = {
298364,
},
["Impacto de espíritu"] = {
298366,
},
["Mollie"] = {
298367,
},
["Añadir afijo de piedra angular: Segadora"] = {
298378,
},
["[DNT] Reset Chowdown"] = {
298392,
},
["Indulgencia oscura"] = {
298394,
372972,
},
["Invocar al príncipe Erazmin"] = {
298395,
},
["Avisar a jugadores de Invocar Decretos"] = {
298401,
},
["Avisar a los jugadores de Arrebato fanático"] = {
298402,
},
["Llegan refuerzos"] = {
298403,
},
["Fuerza imprudente"] = {
298407,
298409,
298444,
298445,
298448,
298449,
298450,
299375,
299377,
302917,
302932,
304038,
},
["Poder de la esencia"] = {
298423,
},
["Aplastamiento de huevo"] = {
298426,
},
["Savia viviente"] = {
298429,
302659,
},
["Salpique amniótico"] = {
298430,
298435,
298443,
298458,
298465,
302049,
305246,
305248,
307253,
},
["Genialidad del maquinista"] = {
298431,
298433,
300693,
300718,
300761,
300762,
300769,
300770,
},
["Barra de energía de ola tóxica"] = {
298432,
298434,
},
["Restauración oceánica"] = {
298437,
298438,
298512,
298515,
300786,
},
["Multiplicador de fuerza"] = {
298439,
298440,
300690,
300691,
300788,
300795,
300801,
300802,
300809,
300893,
355782,
1244443,
1244446,
},
["Protección de Gazlowe"] = {
298451,
},
["La fuerza desatada"] = {
298452,
298453,
298455,
298456,
298457,
299321,
299322,
299323,
299324,
299376,
299378,
},
["Protección del maestro manitas Sobrechispa"] = {
298454,
},
["Bombardeo de Gazlowe"] = {
298460,
},
["Ataque aéreo"] = {
298467,
},
["Pulverizador de pintura naranja"] = {
298469,
},
["Pulverizador de pintura azul"] = {
298471,
},
["Nacimiento de cría hondaspiral"] = {
298472,
},
["Caída de catarata"] = {
298474,
},
["Yelmo trogg 2"] = {
298478,
300625,
},
["Arma basura trogg 1"] = {
298479,
},
["Arma basura trogg 2"] = {
298480,
},
["Arma basura trogg 3"] = {
298481,
},
["Yelmo trogg 3"] = {
298482,
},
["Impacto de basura lanzada"] = {
298483,
},
["Bombardeo de Sobrechispa"] = {
298487,
},
["Invocar a Genn"] = {
298489,
302562,
302563,
},
["Mantener invocación: ataque a Piedramar"] = {
298492,
},
["Apurar resguardo antiguo"] = {
298496,
},
["Piedramar asegurada"] = {
298500,
303750,
},
["Destruyendo catapulta"] = {
298501,
},
["Agotamiento eterno"] = {
298508,
298509,
},
["Toxina mental aqir"] = {
298510,
298514,
315973,
},
["Favor del Vuelo Azur"] = {
298519,
},
["Muda del criadero"] = {
298522,
298525,
298526,
},
["Líder del enjambre"] = {
298532,
},
["¡Por el Enjambre!"] = {
298533,
},
["Transformación: Kalecgos"] = {
298537,
},
["Drenar resguardo antiguo"] = {
298539,
300205,
300334,
300365,
300491,
302031,
302032,
302497,
303456,
303692,
},
["Enemigos derrotados"] = {
298540,
},
["Incubadora gigante"] = {
298548,
304347,
305347,
},
["Abrazo de dragón"] = {
298556,
},
["Reverberaciones persistentes"] = {
298561,
},
["Fisura estrepitosa"] = {
298562,
},
["Temblores violentos"] = {
298563,
},
["Poderío del Quiebramundos"] = {
298564,
298568,
},
["Energizar resguardo antiguo"] = {
298567,
},
["Alma drenada"] = {
298569,
335550,
339251,
},
["Arma basura trogg 4"] = {
298570,
},
["Tormenta tectónica"] = {
298572,
},
["Lanza de escarcha"] = {
298574,
299222,
299235,
299414,
356414,
},
["Resonancia terránea"] = {
298576,
298578,
},
["Resguardo de drenaje"] = {
298577,
},
["Terminar excavación"] = {
298579,
},
["Sacudir los cimientos"] = {
298581,
298582,
338252,
338266,
385513,
385514,
},
["Mount Construction Tracking Quest 1 (no Phase Shift)"] = {
298589,
},
["Embate totémico"] = {
298590,
},
["Aguijón resplandeciente"] = {
298594,
298595,
305337,
305404,
},
["Mirada de Zharessa"] = {
298599,
299413,
},
["El Crisol de Llamas"] = {
298601,
298603,
298604,
298605,
},
["Aura eléctrica"] = {
298612,
},
["Resolución enfocada"] = {
298614,
},
["Aura de Fuego"] = {
298616,
},
["Runa vantus: Comandante abisal Sivara"] = {
298622,
298629,
},
["Runa vantus: Palacio Eterno"] = {
298625,
298639,
298647,
298648,
},
["Runa vantus: Radiancia de Azshara"] = {
298631,
298640,
},
["Runa vantus: Behemoth de Aguasnegras"] = {
298632,
298642,
},
["Runa vantus: Lady Gobernalle"] = {
298633,
298643,
},
["Runa vantus: Orgozoa"] = {
298635,
298644,
},
["Runa vantus: Corte de la reina"] = {
298636,
298645,
},
["Gafas entrelazadas A5C-3N-D1D4S"] = {
299008,
},
["Runa vantus: Za'qul, Presagista de Ny'alotha"] = {
298637,
298646,
},
["Marea restauradora"] = {
298641,
305451,
},
["Charco corrupto"] = {
298649,
},
["Terreno inestable"] = {
298650,
},
["Kill Credit: Attrition"] = {
298653,
298673,
},
["Redirigiendo energía"] = {
298655,
1277898,
},
["Aplicando"] = {
298668,
319666,
319697,
319698,
319699,
445523,
1255295,
1261058,
1266227,
},
["Posición defensiva"] = {
298670,
420508,
},
["Exhortar"] = {
298672,
299213,
299918,
299919,
300466,
301755,
301756,
302034,
302283,
302297,
},
["Piezas de repuesto gratis"] = {
298678,
},
["Crear cangrejo"] = {
298684,
},
["Armonía térmica"] = {
298685,
},
["Absorber fluidos"] = {
298689,
},
["Cadenas de servidumbre"] = {
298691,
298701,
298704,
298770,
},
["Bendición de Ahune"] = {
298692,
},
["Hackeando"] = {
298693,
304630,
},
["Descarga de portabobinas"] = {
298695,
},
["Descarga de portabobinas visual"] = {
298696,
},
["Elemental corrupto"] = {
298697,
299447,
},
["Vision of Perfection - DPS/Tank Test"] = {
298698,
},
["Vision of Perfection - healer Test"] = {
298699,
},
["Detector de metales"] = {
298700,
},
["Generador de estela"] = {
298703,
},
["Credit Counter"] = {
298708,
},
["Cazador asesino derrotado"] = {
298709,
},
["Dispositivo de oxigenación complementario"] = {
298710,
},
["Listo con cubo"] = {
298711,
},
["Himno de combate"] = {
298717,
},
["Megadisparo eléctrico"] = {
298718,
302681,
302682,
302687,
304452,
304465,
},
["Bramido vigorizante"] = {
298719,
},
["Polvo Crepuscular"] = {
298721,
},
["Encantamiento de las mareas"] = {
298722,
},
["Update Player Interactions After 1 Sec"] = {
298724,
},
["Invocar a Theronar"] = {
298733,
},
["Dragón atacado"] = {
298753,
},
["Ataque de dragón"] = {
298755,
},
["Sobrecarga sísmica"] = {
298765,
},
["Invocar enemigo"] = {
298766,
301790,
},
["Caerán montañas"] = {
298767,
381726,
},
["Pisotón dominante"] = {
298774,
},
["Activador general 50 a Theronar"] = {
298779,
},
["Muñeco diana"] = {
298784,
},
["Resguardo de azerita"] = {
298785,
298802,
298805,
299681,
299682,
299683,
300065,
300066,
300067,
302929,
302930,
302931,
},
["Orbes Arcanos"] = {
298787,
385971,
385974,
386544,
387691,
396817,
},
["Fantasmagoría astral"] = {
298789,
},
["Ópalo oscuro versátil"] = {
298794,
},
["Espinela de arenas movedizas"] = {
298796,
},
["Pasa de mar maestra"] = {
298797,
},
["Lázuli de lava mortal"] = {
298798,
},
["Ojo de leviatán de fuerza"] = {
298799,
},
["Ojo de leviatán de agilidad"] = {
298800,
},
["Ojo de leviatán de intelecto"] = {
298801,
},
["Secretos de llama viva"] = {
298803,
},
["Invocar montones de carne"] = {
298804,
298809,
298817,
},
["Consumido por la llama"] = {
298806,
298810,
298811,
298813,
422641,
},
["Fingir muerte con animaciones especiales"] = {
298807,
328382,
},
["Teletransporte a Ataque de dragón"] = {
298808,
},
["Profanar resguardo"] = {
298822,
298824,
298825,
298868,
},
["Dispositivo antigravedad de emergencia"] = {
298823,
},
["Otorgar Animus a Krelun"] = {
298827,
},
["Krelun"] = {
298828,
},
["Conversión del Vacío"] = {
298829,
},
["Ataque de dragón completado"] = {
298830,
},
["Deslizamiento eléctrico"] = {
298833,
298849,
298881,
298882,
298888,
298889,
298890,
},
["Finalizar tour"] = {
298834,
298944,
299125,
},
["Frasco de las corrientes superior"] = {
298836,
298842,
298843,
298845,
},
["Frasco de profundidades infinitas superior"] = {
298837,
298846,
298847,
298848,
},
["Frasco del vasto horizonte superior"] = {
298839,
298850,
298851,
298852,
},
["Frasco de la resaca superior"] = {
298841,
298853,
298854,
298855,
},
["Palpos lacerantes"] = {
298856,
298857,
298866,
312258,
},
["Resguardo profanado"] = {
298858,
},
["Frasco místico superior"] = {
298859,
},
["Caldera mística superior"] = {
298860,
298861,
298862,
298863,
298864,
},
["Simulador de océano"] = {
298869,
},
["Desgarre tormentoso"] = {
298870,
},
["Chamán vinculador"] = {
298871,
306322,
306323,
306324,
306325,
},
["Grito lastimero"] = {
298872,
298876,
},
["BfA 8.2 Patch Quest Launch"] = {
298879,
},
["Gila Cruzacables - Tomando notas"] = {
298880,
},
["Clave del clarividente"] = {
298883,
},
["Don del clarividente"] = {
298884,
},
["Invocación del clarividente"] = {
298885,
},
["Mito del clarividente"] = {
298886,
},
["Ultimátum del clarividente"] = {
298887,
},
["Llamarada insaciable"] = {
298891,
298905,
298963,
},
["Fauces crepitantes"] = {
298893,
},
["Arrancar"] = {
298897,
299112,
410285,
410287,
460156,
460158,
462314,
469974,
1213591,
1257617,
1257724,
1257913,
},
["¡Despliegue!"] = {
298898,
298900,
},
["Apariencia necrótica"] = {
298906,
306095,
},
["Vientos de la Resistencia"] = {
298910,
},
["Choque de arrabio"] = {
298911,
},
["Joyatrón 7000"] = {
298926,
298930,
},
["Moler zin'anthid a granel"] = {
298927,
},
["Identificar aliado/enemigo"] = {
298928,
},
["Tinta bermellón"] = {
298929,
},
["Activar forja del Corazón de Azeroth"] = {
298931,
},
["Conectando"] = {
298933,
337237,
337385,
337391,
337396,
427132,
427133,
430366,
},
["Apariencia elemental"] = {
298934,
},
["Invocar guardián de Ralia"] = {
298937,
},
["Sellar barrera de fuego"] = {
298939,
},
["Rompetuercas"] = {
298940,
298942,
},
["Marcar a Rupert y a Ralia"] = {
298941,
},
["Contravapor"] = {
298943,
},
["Grieta de garra"] = {
298945,
},
["Disfraz de k'thir económico"] = {
298948,
},
["Resistencias electromagnéticas"] = {
298950,
},
["Vendaval envolvente"] = {
298951,
},
["Oblación de Ignan"] = {
298952,
},
["Frenesí de la bestia"] = {
298954,
},
["Buzo de falla"] = {
298955,
},
["Erupción cáustica"] = {
298956,
358058,
358059,
358060,
372045,
373927,
395363,
449033,
449034,
449037,
1290154,
},
["Reclamando..."] = {
298962,
298967,
298987,
300844,
300845,
300846,
},
["Pristy - Advice - Polite (JDA)"] = {
298964,
},
["Caparazón de guerra endurecido"] = {
298966,
298968,
},
["Pristy - Advice - Angry (JDA)"] = {
298970,
},
["Vídeo de introducción de Nazjatar"] = {
298972,
298976,
299078,
299079,
299081,
},
["Sostener a Richter"] = {
298973,
},
["Speak with Nathanos Kill Credit [DNT]"] = {
298977,
},
["Christy - Advice - Polite (JDA)"] = {
298980,
},
["Christy - Advice - Angry (JDA)"] = {
298981,
},
["Prince - Advice - Polite (JDA)"] = {
298982,
},
["Prince - Advice - Angry (JDA)"] = {
298983,
},
["UseStanding"] = {
298986,
},
["Cielo ahogado"] = {
298988,
},
["Piedra de alquimista abisal"] = {
298995,
},
["Piedra de alquimista aplastante"] = {
298996,
},
["Piedra de alquimista ascendida"] = {
298997,
},
["Musleras de osmenita"] = {
298998,
},
["Musleras de osmenita reforzadas"] = {
298999,
},
["Musleras de osmenita con franjas"] = {
299000,
},
["Faja de osmenita"] = {
299001,
},
["Faja de osmenita reforzada"] = {
299002,
},
["Faja de osmenita con franjas"] = {
299003,
},
["Lentes sintéticas abisales"] = {
299004,
},
["Lentes sintéticas A5C-3N-D1D4S"] = {
299005,
},
["Lentes sintéticas A5C-3N-D1D4S cargadas"] = {
299006,
},
["Gafas entrelazadas abisales"] = {
299007,
},
["Gafas entrelazadas A5C-3N-D1D4S cargadas"] = {
299009,
},
["Lentes bifocales biónicas abisales"] = {
299010,
},
["Lentes bifocales biónicas A5C-3N-D1D4S"] = {
299011,
},
["Lentes bifocales biónicas A5C-3N-D1D4S cargadas"] = {
299012,
},
["Óptica ortogonal abisal"] = {
299013,
},
["Óptica ortogonal A5C-3N-D1D4"] = {
299014,
},
["Óptica ortogonal A5C-3N-D1D4 cargada"] = {
299015,
},
["Anillo de ojo de leviatán"] = {
299016,
},
["Anillo de ojo de leviatán aplastante"] = {
299017,
},
["Anillo de ojo de leviatán ascendido"] = {
299018,
},
["Botas de cuero pulido"] = {
299019,
},
["Botas pulidas reforzadas"] = {
299020,
},
["Botas pulidas con franjas"] = {
299021,
},
["Leotardos de cuero pulido"] = {
299022,
},
["Leotardos pulidos reforzados"] = {
299023,
},
["Leotardos pulidos con franjas"] = {
299024,
},
["Botas de riscoescama"] = {
299025,
},
["Botas de riscoescama reforzadas"] = {
299026,
},
["Botas de riscoescama con franjas"] = {
299027,
},
["Grebas de riscoescama"] = {
299028,
},
["Grebas de riscoescama reforzadas"] = {
299029,
},
["Grebas de riscoescama con franjas"] = {
299030,
},
["Guantes de tejido marino dorados"] = {
299031,
},
["Guantes de tejido marino reforzados"] = {
299032,
},
["Guantes de tejido marino con franjas"] = {
299033,
},
["Calzones de tejido marino dorados"] = {
299034,
},
["Calzones de tejido marino reforzados"] = {
299035,
},
["Calzones de tejido marino con franjas"] = {
299036,
},
["Salir rodando"] = {
299037,
299043,
398085,
405950,
},
["Reset Choice Quest [DNT]"] = {
299040,
},
["Sobrescritura de circuito sináptico"] = {
299042,
},
["Construction - Gears Visual - Flame Turret"] = {
299044,
},
["Construction - Gears Visual - Launch Pad"] = {
299045,
},
["Subrutina: desfragmentación"] = {
299047,
},
["Corazón de la forja"] = {
299049,
299050,
},
["Análisis de trayectoria"] = {
299053,
299054,
},
["Subrutina: recalibración"] = {
299062,
299064,
},
["Recalibrando"] = {
299065,
303521,
},
["Ojo observador"] = {
299066,
},
["Encantar aguas"] = {
299068,
299069,
299272,
},
["Retraso de escena"] = {
299070,
},
["Abandon Q:56043"] = {
299071,
299073,
299074,
},
["[DNT] 8.1.5 Outland Shadowmoon Valley Hotfix for Kul Tiran Netherwing Rep Bug WOW8-91333 (ELM)"] = {
299082,
},
["Relámpago arácnido"] = {
299086,
},
["Alarmantemente eficaz"] = {
299087,
},
["Señal"] = {
299089,
299094,
302141,
303223,
303224,
303759,
303797,
303799,
303801,
1232309,
1261697,
1261702,
},
["Control territorial"] = {
299090,
},
["Vuelo a Revendreth"] = {
299092,
344599,
},
["Chasqueador cantaespina"] = {
299100,
},
["Varita de absorción"] = {
299101,
},
["Generador de agujeros de gusano: Kul Tiras"] = {
299105,
},
["Generador de agujeros de gusano: Zandalar"] = {
299106,
},
["Orbe de aniquilación"] = {
299108,
299110,
299111,
},
["Mover hacia delante"] = {
299114,
473844,
},
["Abandon Q:56044"] = {
299116,
299117,
299118,
},
["Vuelo a Bastión"] = {
299119,
344595,
},
["Vuelo a Maldraxxus"] = {
299120,
334503,
344589,
},
["Vuelo a Ardenweald"] = {
299121,
344600,
},
["Speak with Lor'themar Credit [DNT]"] = {
299122,
},
["20% progreso - rebelión de Pernoóxido"] = {
299123,
300652,
300654,
301803,
},
["5% progreso - rebelión de Pernoóxido"] = {
299124,
300936,
},
["Disfraz de robot del mercado negro"] = {
299126,
},
["Radio del mercado negro encriptada"] = {
299127,
299128,
300275,
},
["Futuro alternativo"] = {
299129,
},
["Visuales de interacción de NRGIA-100"] = {
299130,
},
["Invocar monociclo de Izira"] = {
299132,
},
["Montando modelo W"] = {
299134,
},
["Sustitución de animación: gnomo"] = {
299136,
},
["Escanear bancos de datos"] = {
299140,
299143,
},
["Inmune"] = {
299144,
347865,
1310611,
},
["Shadowy Ghost Visual State, Purple"] = {
299145,
},
["Pacificador de Mecandria"] = {
299158,
},
["Mecaraña forjada con chatarra"] = {
299159,
},
["Excluir punto de nube de humo"] = {
299160,
299162,
},
["[DNT] Conversation: Ebonhorn"] = {
299161,
},
["Condition Aura - The Dragon's Spine"] = {
299163,
},
["Arcana inestable"] = {
299165,
299166,
382055,
1232900,
},
["Pulso de plasma"] = {
299167,
},
["Machaque de arena"] = {
299169,
},
["Resistencia de Pernoóxido"] = {
299170,
},
["Combina medusas"] = {
299176,
299177,
},
["¡Estrujar!"] = {
299182,
},
["Visión de N'Zoth"] = {
299184,
306114,
307237,
307254,
308880,
318448,
1243106,
1243114,
},
["Excluir punto de carga de mecaciclo"] = {
299185,
299187,
},
["Aumento de aventurero experimental"] = {
299186,
299536,
299537,
},
["Invulnerable"] = {
299189,
331036,
},
["Carga de campeón"] = {
299190,
299191,
299195,
299197,
},
["Hoja zarandeadora"] = {
299192,
},
["Poder de la niebla"] = {
299196,
},
["Explosión de capacitador"] = {
299198,
},
["Calibrar modo de vuelo"] = {
299199,
},
["Soldador de plasma"] = {
299201,
299210,
},
["_JKL - ChangeVehicleTest - Ride"] = {
299202,
},
["Curia kyriana"] = {
299204,
299294,
},
["Curia venthyr"] = {
299205,
299295,
},
["Curia de las sílfides nocturnas"] = {
299206,
299351,
},
["Curia de los necroseñores"] = {
299207,
},
["Tonques de combate"] = {
299208,
299209,
299211,
},
["Cancel Auras Clean Up"] = {
299245,
},
["¡Sufrid!"] = {
299249,
},
["¡Obedeced!"] = {
299251,
},
["¡En marcha!"] = {
299252,
303480,
305387,
305399,
},
["¡Alto!"] = {
299253,
305488,
305499,
457875,
},
["¡Formar filas!"] = {
299254,
},
["¡Aislamiento!"] = {
299255,
305365,
},
["Cosmetic - SitGround and Drink Breakable (Kaja Cola)"] = {
299262,
},
["Aura de conducción de vehículo"] = {
299263,
},
["Sanción"] = {
299276,
},
["Asado"] = {
299284,
401533,
},
["Fundido a negro de reubicador temporal"] = {
299285,
},
["Placas para pezuñas aligeradas con monelita"] = {
299291,
},
["Ondulación en el espacio"] = {
299306,
299307,
299309,
299310,
302731,
302732,
302770,
302778,
302780,
302864,
302910,
302982,
302983,
},
["[DNT] Keg Tapping"] = {
299339,
},
["Curia del Señor de la Muerte"] = {
299352,
},
["Octoagarre"] = {
299379,
},
["... ¡Y también un tiburón!"] = {
299381,
},
["Nimbo galvanizador"] = {
299388,
299389,
},
["Fog Cloud [DNT]"] = {
299390,
},
["Llamada del relámpago"] = {
299392,
},
["Abrazo ardiente"] = {
299396,
},
["[DNT] Hivemother Rep Turn-In"] = {
299397,
299398,
299399,
303685,
},
["[DNT] Drone Rep Turn-In"] = {
299402,
299403,
299404,
303704,
},
["[DNT] Honey Bee Rep Turn-In"] = {
299405,
299406,
299407,
303709,
},
["[DNT] Queen Rep Turn-In"] = {
299408,
299409,
299410,
303707,
},
["Sombras pulsantes"] = {
299412,
299435,
},
["Bobina cargada"] = {
299415,
299416,
299417,
301689,
301691,
301692,
456617,
456619,
},
["Llamada del océano"] = {
299418,
299421,
299427,
299555,
},
["Salir del humo"] = {
299420,
},
["Deslizamiento eléctrico desde el humo"] = {
299422,
},
["Tromba helada"] = {
299423,
299424,
299425,
299426,
299532,
300552,
300553,
300554,
300555,
300556,
392493,
392496,
392498,
},
["Error: ¡fallo del servo!"] = {
299431,
},
["Error: ¡fallo del inhibidor!"] = {
299432,
},
["Error: ¡fallo crítico!"] = {
299437,
},
["Decreto protegido"] = {
299440,
},
["Totem Of Concealment Area Trigger Cancel [DNT]"] = {
299442,
},
["Escudo de repulsión"] = {
299443,
},
["Gafas de apicultor"] = {
299445,
},
["[DNT] Despawn Stalker"] = {
299446,
},
["Desguazador"] = {
299449,
299450,
},
["Subrutina: reparaciones de emergencia"] = {
299453,
},
["Mejoras de Terremoto"] = {
299454,
},
["Protocolo de réplica"] = {
299455,
},
["Protocolo de desensamblaje"] = {
299457,
301990,
},
["Estatua mogu"] = {
299461,
},
["Condensadores regenerativos"] = {
299467,
},
["Hojas Arcanas"] = {
299468,
299470,
},
["Tajo destripador"] = {
299474,
},
["TRANQUI"] = {
299475,
299477,
299479,
},
["Colocar carne de almeja"] = {
299478,
},
["Marcar dracos verdes"] = {
299480,
},
["Carga titánica"] = {
299481,
299493,
299614,
},
["No puedes entrar"] = {
299482,
},
["Técnica de herboristería: zin'anthid (rango 3)"] = {
299487,
306371,
306372,
},
["Asalto armado"] = {
299496,
299497,
299500,
},
["Tecnotraslación"] = {
299498,
},
["Esgrimidor Inowari"] = {
299501,
299896,
},
["Nanocercenadora"] = {
299502,
},
["Explosión de chatarra"] = {
299535,
302178,
},
["Técnica de minería: depósito de osmenita (rango 3)"] = {
299543,
306361,
306362,
},
["Marcar Kalec"] = {
299547,
300213,
},
["Teletransporte a: Piso I"] = {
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
["Pergamino de poder desatado"] = {
299569,
299576,
299577,
299589,
299693,
300366,
300384,
},
["Teletransporte Arcano"] = {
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
["Residuo ancestral"] = {
299585,
301759,
301764,
},
["Salto de medusa"] = {
299586,
299592,
},
["Bruma necrótica"] = {
299590,
},
["Sudario de miedo"] = {
299591,
299616,
},
["Puerta del miedo"] = {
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
["Cocodrilo"] = {
299618,
},
["Summon Horrific Add in Fear Realm"] = {
299621,
},
["Matar corrupción"] = {
299622,
},
["Pruebachismes Dientestrella"] = {
299623,
},
["Cosquillas"] = {
299626,
},
["Prismatic Barrier, Cosmetic [DNT]"] = {
299627,
},
["Battle for Nazjatar Victory"] = {
299631,
299632,
},
["Nazjatar PvP Event Intro Music Alliance"] = {
299645,
},
["Nazjatar PvP Event Intro Music Horde"] = {
299646,
},
["Battle for Nazjatar Defeat"] = {
299647,
299648,
},
["Chorro de aceite"] = {
299650,
},
["Disparar granadas sin control"] = {
299654,
299655,
},
["Técnica de minería: veta de osmenita (rango 3)"] = {
299659,
306363,
306364,
},
["Nefarian"] = {
299660,
},
["Contrato: Ankoan"] = {
299661,
299665,
299666,
299667,
},
["Contrato: Desencadenados"] = {
299662,
299668,
299669,
299670,
},
["Alimentación acuosa"] = {
299663,
},
["Contrato: Resistencia de Pernoóxido"] = {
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
["[DNT] Send Event"] = {
299684,
299691,
333849,
334024,
359151,
373855,
385681,
404469,
405635,
405636,
417025,
418109,
419461,
420037,
424307,
424309,
430530,
430630,
430955,
431216,
432360,
432456,
432553,
434393,
434498,
434881,
434915,
435013,
436042,
436046,
443646,
443941,
446754,
448240,
455383,
461485,
461491,
464982,
466046,
468118,
469245,
470234,
472001,
472606,
472607,
472673,
472877,
473830,
473907,
474660,
474673,
1224550,
1225417,
1226812,
1227915,
1227933,
1228160,
1231369,
1231457,
1231461,
1231464,
1234327,
1234349,
1236930,
1237311,
1241824,
1242506,
1242667,
1242888,
1251333,
1252426,
1259080,
1259081,
1261269,
1261270,
1261271,
1261272,
1261273,
1261274,
1264119,
1264759,
1265124,
1265757,
1266769,
1270269,
1277660,
1277678,
1277746,
1277834,
1278234,
1281424,
1281425,
1281427,
1281428,
1281429,
1282222,
1282573,
1285920,
1289668,
1293761,
1293999,
1296488,
1296524,
1297410,
1318288,
1323977,
},
["xxxDummy Visual Spell"] = {
299690,
},
["Jetpack (With Flames + Anims)"] = {
299692,
},
["Fingir muerte permanente (ahogado 0%)"] = {
299700,
},
["Pasadizo oscuro"] = {
299702,
299703,
299705,
299706,
},
["Elige un portal"] = {
299711,
},
["Dar órdenes a Jack"] = {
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
["Personalización animada"] = {
299729,
},
["Decisión celestial"] = {
299732,
},
["Invocar presa"] = {
299733,
},
["Invocar simetría"] = {
299735,
299736,
299737,
},
["Hojamarea"] = {
299743,
420162,
},
["Cántico ankoan"] = {
299744,
},
["Puñalada profunda"] = {
299750,
},
["Lanza con ganchos"] = {
299751,
299799,
},
["Trampa para anguilas"] = {
299752,
299802,
304211,
},
["Trampa para anguilas superior"] = {
299753,
299803,
},
["Aura de acechador de las profundidades"] = {
299754,
304212,
},
["Vórtice de tifón"] = {
299755,
299804,
304222,
},
["Tejebaile"] = {
299756,
299826,
304225,
},
["Cataplasma de sanación"] = {
299757,
},
["Envoltura rejuvenecedora"] = {
299758,
},
["Camuflaje hinchacoral"] = {
299759,
},
["Escudo de parada Zanj'ir"] = {
299762,
},
["Cristal de marea"] = {
299764,
},
["Zarpa de bocadragón de la suerte"] = {
299766,
},
["Sentido de la estrategia"] = {
299767,
299872,
},
["Puyazo y punzada"] = {
299768,
449768,
},
["Aletas de las profundidades"] = {
299770,
},
["Colmillos profundos"] = {
299771,
},
["Embate de tsunami"] = {
299772,
299904,
},
["Aplastar caracola"] = {
299773,
},
["Aplastar concha"] = {
299774,
},
["Amuleto erosionado por el agua"] = {
299776,
},
["Tormenta de marea"] = {
299778,
299881,
},
["Lluvia de marea"] = {
299779,
299880,
299899,
},
["Salpicadura grande"] = {
299780,
387719,
458166,
},
["Concha empedrada"] = {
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
["Retraso secreto"] = {
299793,
},
["Tiene datos"] = {
299794,
299795,
299797,
305067,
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
["Pilón final"] = {
299817,
299916,
},
["Colmillos corroídos"] = {
299821,
},
["Transformación de lobo"] = {
299823,
},
["Soltar red"] = {
299827,
},
["Ráfaga glacial"] = {
299828,
299844,
299854,
},
["[DNT] Flag Tracking Quest: Talked to Barry"] = {
299829,
},
["Replicador de motoaraña"] = {
299841,
299842,
299847,
301499,
},
["Estandarte de Pernoóxido"] = {
299846,
},
["Claridad celestial"] = {
299849,
},
["Púa helada"] = {
299850,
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
["Portal: Nazjatar"] = {
299873,
300292,
},
["Efecto de portal: Nazjatar"] = {
299874,
300293,
},
["Tocar tierra en puerto"] = {
299877,
},
["Acelerar resguardo de poder"] = {
299886,
},
["Protección de N'Zoth"] = {
299898,
301799,
},
["Aplicar descanso"] = {
299902,
344344,
384058,
1283251,
},
["Quemadura de fusión"] = {
299905,
299906,
},
["Oreja puesta"] = {
299908,
},
["Bucle de lógica del mantenimiento"] = {
299909,
},
["Aro de broca reiniciador"] = {
299910,
301861,
},
["Invocar a cortador energizado"] = {
299920,
},
["El jugador está cerca de la forja del Corazón"] = {
299921,
},
["Invocar a robóxido energizado"] = {
299924,
},
["Explosión nulificadora"] = {
299925,
},
["Invocar a motoaraña energizada"] = {
299926,
299927,
},
["Alquimia abisal"] = {
299928,
},
["Barrera de bueyes"] = {
299929,
},
["Interruptor"] = {
299945,
311809,
},
["Escombros del rey"] = {
299950,
},
["Aumento de aventurero extraordinario"] = {
299952,
},
["Interact (Ride Jetpack to Submarine Deck)"] = {
299953,
},
["Inclinarse ante la reina"] = {
299963,
299964,
},
["Explosión salobre"] = {
299965,
},
["Reunir a los sangraleta"] = {
299967,
299972,
299976,
299978,
},
["Elige un terror"] = {
299974,
},
["Hoja zumbante"] = {
299979,
299983,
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
},
["Inscripción abisal"] = {
300008,
300014,
},
["Invocar orbe de pico de energía"] = {
300017,
300059,
},
["Orbe de sobrecarga"] = {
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
["La arpía atrapa a Brok"] = {
300030,
},
["Krelun pasivo"] = {
300033,
},
["Cocina abisal"] = {
300034,
300036,
},
["Herrería abisal"] = {
300044,
},
["Capa colorida del charlatán"] = {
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
["Pesca abisal"] = {
300068,
},
["Herboristería abisal"] = {
300070,
},
["Favor del Vetamundo"] = {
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
["Oleada de presión"] = {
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
["En caso de abandono, engendra tentáculos"] = {
300090,
},
["Explosión mecánica"] = {
300092,
403636,
},
["Candelabro"] = {
300093,
},
["Cordura pasajera"] = {
300100,
},
["Ability Callout: All Realms Open"] = {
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
["Cargar: Soplete de maestro desguazador"] = {
300121,
},
["Soplete de maestro desguazador"] = {
300122,
},
["Bucle de lógica de la sinergia"] = {
300123,
},
["Bucle de lógica de la división"] = {
300124,
},
["Bucle de lógica de la recurrencia"] = {
300125,
},
["Aro de broca revolucionador"] = {
300126,
301886,
},
["Aro de broca cortocircuitador"] = {
300127,
301887,
},
["Aro de broca protector"] = {
300128,
301884,
},
["Protocolo de autodestrucción"] = {
300129,
},
["Yelmo trogg 4 (gafas)"] = {
300130,
},
["Atadura rota"] = {
300133,
},
["Maestro de la basura"] = {
300134,
},
["Piedra de visión"] = {
300135,
300328,
300539,
},
["Torreta de mecanorreptador"] = {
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
["Inducción electrostática"] = {
300145,
},
["Bocadragón acechaalgas"] = {
300146,
},
["Bocadragón coralhondo"] = {
300147,
},
["Planeador silencioso"] = {
300149,
},
["Fabius"] = {
300150,
},
["Buscaprofundo escamatinta"] = {
300151,
},
["Semental de mareas"] = {
300152,
},
["Semental de mareas carmesí"] = {
300153,
},
["Semental de mareas plateado"] = {
300154,
},
["[DNT] Chowdown Organizer"] = {
300158,
},
["Interfaz de ordenador-persona"] = {
300168,
},
["Buscar tesoro"] = {
300169,
},
["Corazón de relojería"] = {
300170,
300173,
300174,
300210,
},
["Cargar: Aumento de aventurero experimental"] = {
300176,
},
["Cargar: Cargador de bestia robot"] = {
300178,
},
["Cargar: Puntero láser de mecanogato"] = {
300179,
},
["Cargar: Terraburón G99,99"] = {
300181,
},
["Cargar: Pollo cohete de emergencia"] = {
300182,
},
["Cargar: Trampa de chatarra"] = {
300183,
},
["Cargar: Insignia de la Resistencia de Pernoóxido"] = {
300184,
},
["Cargar: Requisa de Pernoóxido"] = {
300185,
},
["Cargar: Barrilera de Pernoóxido"] = {
300186,
},
["Cargar: Gramófono de Pernoóxido"] = {
300187,
},
["Cañón de chatarra"] = {
300188,
},
["Cargar: Dispositivo de transferencia de protocolo"] = {
300189,
},
["Cargar: Mecachuche"] = {
300190,
},
["Cargar: Digitalización holográfica de relé"] = {
300191,
},
["Cargar: Equipo de reparación de emergencia"] = {
300192,
},
["Cargar: Cargador de emergencia"] = {
300193,
},
["Cargar: Pececillos en lata"] = {
300194,
},
["Cargar: CLAC-371"] = {
300196,
},
["Cargar: Caja de batalla"] = {
300197,
},
["Cargar: Aumento de aventurero extraordinario"] = {
300198,
},
["Cargar: Aumento de aventurero avanzado"] = {
300199,
},
["Bobina de choque"] = {
300207,
},
["Cargar: Reubicador temporal personal"] = {
300208,
},
["Cargar: Roboespray naranja"] = {
300209,
},
["Acceso bloqueado"] = {
300212,
},
["Vuelo desbloqueado: Kua'fon"] = {
300214,
},
["Cargar: Roboespray verde"] = {
300215,
},
["Cargar: Roboespray azul"] = {
300216,
},
["Cargar: Mecanozarpador"] = {
300217,
},
["Cargar: Microbot XD"] = {
300218,
},
["Cargar: Diferencial perfectamente sincronizado"] = {
300219,
},
["Cargar: Mochila antigravedad"] = {
300220,
},
["Cargar: Torreta de bolsillo de Pernoóxido"] = {
300221,
},
["Cargar: Banda de Plastatrón"] = {
300222,
},
["Muro de cordura"] = {
300223,
300264,
305934,
},
["Cargar: Radio del mercado negro encriptada"] = {
300224,
},
["Cargar: Tarjeta perforada generada por reproceso"] = {
300225,
},
["Cargar: TQ32"] = {
300226,
},
["Cargar: TQ33"] = {
300227,
},
["Cargar: TQ34"] = {
300228,
},
["Cargar: TQ35"] = {
300229,
},
["Cargar: TQ36"] = {
300230,
},
["Cargar: TQ37"] = {
300231,
},
["Cargar: TQ38"] = {
300232,
},
["Cargar: TQ39"] = {
300233,
},
["Cargar: TQ40"] = {
300234,
},
["Cargar: TQ41"] = {
300235,
},
["Cargar: TQ42"] = {
300236,
},
["Cargar: TQ43"] = {
300237,
},
["[DNT] Client Scene"] = {
300238,
},
["Cargar: TQ44"] = {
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
311915,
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
301203,
},
["Deshabilitar resguardo antiguo"] = {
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
["Susurrar"] = {
300259,
},
["Reubicador temporal personal"] = {
300265,
},
["Roboespray naranja"] = {
300266,
},
["Roboespray verde"] = {
300267,
},
["Roboespray azul"] = {
300268,
},
["Mecanozarpador"] = {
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
["Torreta de bolsillo de Pernoóxido"] = {
300273,
302841,
302843,
},
["Banda de Plastatrón"] = {
300274,
302882,
302883,
378032,
},
["Huevo de criadero"] = {
300276,
},
["Tarjeta perforada generada por reproceso"] = {
300277,
},
["Oscilador galvánico"] = {
300278,
},
["Bobinas de ignición encadenadas"] = {
300279,
},
["TQ34"] = {
300280,
},
["TQ35"] = {
300281,
},
["TQ36"] = {
300282,
},
["TQ37"] = {
300283,
},
["TQ38"] = {
300284,
},
["TQ39"] = {
300285,
},
["TQ40"] = {
300286,
},
["TQ41"] = {
300287,
},
["TQ42"] = {
300288,
},
["TQ43"] = {
300289,
},
["TQ44"] = {
300290,
},
["Cajón PRO"] = {
300291,
},
["[DNT] Chowdown Winner"] = {
300295,
},
["Caída en picado"] = {
300302,
322724,
322725,
324480,
324482,
1255472,
1255473,
1255474,
},
["Huevoexplosión"] = {
300308,
1268802,
1268961,
1270611,
1286972,
1290432,
},
["Espuma de marea"] = {
300309,
300373,
},
["Agua flotante"] = {
300313,
},
["Marcar Alexstrasza"] = {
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
["Ideas: Gazlowe - Horda"] = {
300320,
},
["Ideas: Gazlowe - Alianza"] = {
300321,
},
["Ideas: Príncipe Erazmin"] = {
300322,
},
["Ideas: Sobrechispa - Alianza"] = {
300323,
},
["Ideas: Sobrechispa - Horda"] = {
300324,
},
["Grillo dorado"] = {
300325,
},
["Ideas: Waren Ciervoacople"] = {
300326,
},
["Ideas: Christy Pegapiñón"] = {
300331,
},
["Fingir muerte permanente (aturdir, imposible de rastrear, inmune)"] = {
300332,
381913,
431790,
441883,
441884,
},
["Ideas: Grizzek"] = {
300333,
},
["Ideas: Saffy"] = {
300336,
},
["Ideas: Reciclador Porrazo"] = {
300338,
},
["Adepto osuno"] = {
300346,
},
["Teletransporte de Cromi"] = {
300347,
343942,
},
["Teletransporte de Merithra"] = {
300348,
},
["Adepto felino"] = {
300349,
},
["Puño impetuoso"] = {
300351,
300353,
300354,
300355,
320759,
},
["Ideas: Flip Cargaveloz"] = {
300356,
},
["Ideas: Pristy Cargaveloz"] = {
300357,
},
["Ideas: Ricket"] = {
300358,
},
["Ideas: Aprietatuercas Aturuguarda"] = {
300360,
},
["Ideas: Bolten Chispamuelle"] = {
300361,
},
["Final Word Visual"] = {
300362,
},
["Vástago fantasmal"] = {
300367,
},
["Viaja a Tiragarde"] = {
300372,
},
["Clean Up Fight Debuffs"] = {
300376,
},
["Montar en alacielo Azur"] = {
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
["Diezmador"] = {
300385,
300388,
300411,
300412,
300426,
360561,
360562,
360565,
360858,
364488,
364493,
364942,
364943,
1270704,
},
["[DNT] Kill Credit"] = {
300386,
332740,
348712,
349237,
349241,
349362,
349431,
349434,
349435,
349436,
349443,
349662,
351620,
355649,
355652,
359478,
359505,
359596,
359609,
359644,
360353,
361411,
361497,
362438,
363304,
365713,
365926,
365943,
365944,
366562,
369348,
369349,
369350,
369941,
370492,
372257,
372999,
373800,
373823,
373824,
374103,
374167,
374331,
374363,
374370,
374452,
374536,
374595,
375024,
375267,
375597,
375627,
376977,
377228,
377812,
381704,
383511,
383528,
383694,
385080,
385626,
385629,
386347,
390101,
390479,
390794,
395119,
395909,
400219,
402961,
405238,
405240,
405241,
405242,
405244,
405245,
405246,
405247,
405248,
405249,
405250,
405251,
405252,
405470,
405888,
406782,
407337,
407549,
407643,
407644,
407705,
408050,
408758,
409977,
411184,
413797,
413816,
414004,
414080,
414082,
414084,
414087,
414494,
414592,
415626,
417017,
417294,
417390,
418191,
419069,
419350,
419357,
419360,
419362,
419363,
419834,
420167,
421357,
422279,
422285,
422287,
422289,
422290,
422644,
423516,
423836,
424863,
425326,
425750,
427584,
430275,
430303,
430767,
431289,
431290,
432324,
432325,
432461,
433814,
433942,
433943,
434293,
434295,
434381,
434383,
434384,
434385,
434749,
434846,
435439,
436033,
436706,
437662,
439041,
439809,
441789,
443276,
443573,
444513,
444520,
444846,
446013,
446511,
447011,
449565,
450709,
451264,
455389,
455969,
456449,
459810,
459811,
459821,
459926,
459959,
460081,
460383,
460413,
462294,
462367,
462405,
462412,
463014,
463191,
463230,
463245,
463261,
463304,
463310,
463311,
463315,
464466,
464474,
464625,
464651,
464689,
464958,
465088,
465090,
465092,
465132,
465135,
465141,
465146,
465563,
465889,
465901,
467100,
468683,
468684,
468685,
468686,
468697,
468705,
468740,
468914,
468930,
469127,
469187,
469195,
469248,
470817,
470912,
470936,
471609,
471762,
472500,
473216,
473358,
474280,
1213844,
1215762,
1216144,
1217264,
1219175,
1219237,
1219719,
1220470,
1220697,
1220704,
1221760,
1221817,
1225566,
1229473,
1230617,
1231427,
1231429,
1235670,
1239449,
1241849,
1243841,
1246101,
1246148,
1247299,
1249486,
1249567,
1249635,
1249930,
1249952,
1250069,
1250277,
1250295,
1250296,
1250297,
1250298,
1250299,
1251588,
1251800,
1251864,
1252902,
1253967,
1254087,
1258079,
1258897,
1260758,
1260922,
1262412,
1262679,
1263934,
1264308,
1264323,
1266163,
1267099,
1267103,
1267106,
1270969,
1270970,
1271093,
1271095,
1271096,
1271097,
1272347,
1273041,
1276272,
1277690,
1278273,
1278792,
1279382,
1279383,
1279384,
1279410,
1279739,
1281710,
1282132,
1286023,
1286451,
1286647,
1287469,
1288589,
1289673,
1290460,
1291033,
1291093,
1291096,
1293296,
1293363,
1293368,
1294771,
1294773,
1295347,
1298509,
1299081,
1299082,
1299856,
1301515,
1301566,
1301925,
1301996,
1305785,
1305797,
1305817,
1305818,
1305820,
1310064,
1310071,
1311702,
1314386,
},
["Minimante"] = {
300387,
},
["Puesto de Christy Pegapiñón"] = {
300390,
},
["10% progreso - rebelión de Pernoóxido"] = {
300391,
},
["Invocar a Izira Fielargolla"] = {
300392,
300393,
},
["Descarga ferviente"] = {
300395,
},
["Teletransporte de Alexstrasza"] = {
300398,
},
["Escena de ritual"] = {
300402,
},
["Puños atronadores"] = {
300403,
300404,
},
["[DNT] Brew Channel"] = {
300406,
},
["Mole fanática"] = {
300408,
},
["Ordenando"] = {
300421,
301064,
},
["[DNT] Brew Omni"] = {
300422,
},
["Reforzando"] = {
300423,
300984,
300985,
300986,
300987,
369906,
1233782,
},
["[DNT] Brew Explosion"] = {
300425,
},
["Entrada del palacio"] = {
300430,
305611,
305613,
},
["Teletransporte: Operación: Mecandria"] = {
300433,
},
["Maldición enredadora"] = {
300436,
},
["Purificar corazón corrupto"] = {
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
["Dispositivo de cómputo de bolsillo"] = {
300465,
},
["Mostrar todas las recetas"] = {
300467,
},
["[DNT] Kua Kill Credit"] = {
300468,
},
["Elementales de cerveza vivos"] = {
300469,
},
["Velo de Resolución"] = {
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
["[DNT] Fade From Black"] = {
300473,
},
["Summon Baker"] = {
300475,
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
["Teletransporte a: salida de mazmorra de Mecandria"] = {
300481,
},
["Jefe 01 derrotada"] = {
300482,
305618,
305619,
},
["Provocación de la reina Azshara"] = {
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
["Tiempo de reutilización de Saltar"] = {
300495,
},
["Erupción ferviente"] = {
300500,
301807,
301808,
},
["Avisar a los jugadores de Dogma maníaco"] = {
300501,
},
["Maestría Arcana"] = {
300502,
385441,
1236712,
1236721,
1241729,
},
["[DNT] Maintain Summon: Kelya"] = {
300506,
300509,
},
["Idear nuevos inventos"] = {
300507,
},
["Maldición debilitadora"] = {
300508,
},
["Suicidio silencioso (Fuego)"] = {
300510,
},
["Ocultar recetas bloqueadas"] = {
300511,
},
["[DNT] Ping Kelya 1"] = {
300513,
},
["Criaturas del evento derrotadas"] = {
300517,
},
["Canción de Azshara"] = {
300524,
303706,
303712,
303717,
},
["Tallador de mentes"] = {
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
["¡De compras!"] = {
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
["Summon Inn Keeper"] = {
300542,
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
},
["Habitación central revelada"] = {
300567,
},
["Eel Boss Approach"] = {
300568,
},
["Sobrecarga de archivo"] = {
300569,
300572,
},
["Primera fuente de energía destruida"] = {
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
["Rage Boss Approach"] = {
300578,
300992,
},
["Voluntad de la reina naga"] = {
300579,
},
["Última fuente de energía destruida"] = {
300580,
},
["Una presencia oscura en el palacio"] = {
300581,
},
["Gobernalle traicionada"] = {
300582,
},
["Gobernalle derrotada"] = {
300585,
},
["Hatchery Approach"] = {
300586,
},
["Géiser chorreante"] = {
300590,
300593,
300595,
},
["Naga Council Approach"] = {
300591,
},
["Consejo naga derrotado"] = {
300594,
},
["Herald of N'Zoth Approach"] = {
300597,
},
["Corrupción de archivo"] = {
300598,
},
["Lanza perforadora"] = {
300600,
300601,
300602,
300604,
300607,
302709,
454352,
454357,
},
["Heraldo de N'Zoth derrotado"] = {
300608,
},
["Mordisco con colmillos"] = {
300610,
357953,
},
["Alga enredadora"] = {
300611,
300614,
300653,
300684,
411394,
411396,
},
["Mejorar sinapsis"] = {
300612,
},
["Comprobación de acceso de equipo de montura"] = {
300617,
},
["Prospección en masa de osmenita"] = {
300619,
},
["Acceso: estación de carga"] = {
300623,
300627,
300765,
300794,
},
["Escudo destrozado"] = {
300626,
},
["Torbellino del Vacío"] = {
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
["Pesadilla envolvente"] = {
300635,
300636,
300732,
},
["Cuervo: mátame"] = {
300637,
},
["Cancelar + Iniciar conversación"] = {
300639,
},
["La primera arcanista Thalyssra está cerca"] = {
300641,
302227,
},
["Forzar permitir monturas terrestres"] = {
300644,
},
["Esmog asfixiante"] = {
300650,
446328,
446332,
458430,
},
["Invocar escama"] = {
300655,
300823,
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
["Invocar guardián de Alarian"] = {
300677,
},
["Crear gloria creciente"] = {
300692,
},
["Alma resistente"] = {
300695,
316911,
340843,
457427,
},
["Disparomática giratoria"] = {
300696,
300708,
},
["Invocar guardián de Bjorn"] = {
300697,
300700,
},
["Púas con veneno de Escarcha"] = {
300698,
300699,
},
["Escarchahielo"] = {
300701,
},
["Mancha séptica"] = {
300705,
},
["Tentáculos tóxicos"] = {
300706,
},
["Teletransporte a: Radiancia de Azshara"] = {
300710,
},
["Teletransporte a: Behemoth de Aguasnegras"] = {
300711,
},
["Teletransporte a: Lady Gobernalle"] = {
300712,
},
["Teletransporte a: Criadero"] = {
300713,
},
["Poción de furia desbocada"] = {
300714,
300717,
300749,
300750,
300751,
},
["Summon Laser Bunny"] = {
300716,
},
["Tierra séptica"] = {
300719,
300962,
},
["Teletransporte a: Consejo naga"] = {
300720,
},
["Haz de disparomática giratoria"] = {
300721,
},
["Teletransporte a: Za'qul"] = {
300723,
},
["Teletransporte a: Azshara"] = {
300724,
},
["Invocar guardián de Kee-La"] = {
300727,
},
["Guillotina de vitalidad"] = {
300730,
300731,
},
["Guillotina saciada"] = {
300733,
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
["Escudo del Corruptor"] = {
300746,
},
["Zarpa celestial"] = {
300747,
},
["Crear sombranoche"] = {
300748,
},
["Ágata de salvia de expansión"] = {
300756,
},
["Marca de baba"] = {
300764,
},
["Sostener pollo"] = {
300766,
},
["Hoja del arrancavidas"] = {
300771,
300772,
347976,
347977,
},
["Olababa"] = {
300774,
300777,
300787,
300816,
},
["Teletransporte a: Banda de Nazjatar"] = {
300775,
},
["Acceso comprado"] = {
300790,
},
["Crear raizmédula"] = {
300798,
},
["Mareas espirales"] = {
300805,
300806,
},
["Baluarte místico"] = {
300813,
300814,
},
["Flux - Complain (JDA)"] = {
300815,
},
["La arpía atrapa a alguien de la Horda"] = {
300819,
},
["Compendio Altonato del Cataclismo"] = {
300830,
302188,
},
["Presión volcánica"] = {
300832,
},
["Poder rezumante"] = {
300835,
},
["Chorrobot atrapado"] = {
300838,
},
["Moco ardiente"] = {
300840,
300841,
},
["Prisión líquida"] = {
300842,
},
["Liberación controlada"] = {
300848,
},
["Consola titánica"] = {
300850,
301632,
},
["Salva angustiosa"] = {
300855,
304870,
304875,
},
["Pringue viscoso"] = {
300859,
},
["Marca a Rupert para cancelar la invocación (STM)"] = {
300863,
},
["Esencia de Azeroth"] = {
300866,
301483,
},
["Enfermedad de inversión"] = {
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
["Temporizador de recorrido de chorrobot"] = {
300886,
300950,
},
["Vaina aqir"] = {
300887,
},
["Pulverizador purificador"] = {
300894,
},
["Armadura Forjabisal"] = {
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
["Centinela vigilante"] = {
300905,
300911,
300912,
},
["Activador de escena"] = {
300906,
301870,
},
["Compendio Altonato de las tormentas"] = {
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
["Cancelar Reino extravagante"] = {
300915,
},
["Expiación de las tormentas"] = {
300917,
},
["Piedrasalmuera"] = {
300918,
},
["Acuófilo"] = {
300921,
},
["Herboristería de Shadowlands"] = {
300932,
},
["Brinquitos aventurero"] = {
300934,
},
["Invocar robot de chatarra"] = {
300937,
},
["Perla de maná verde fulgurante"] = {
300939,
},
["Perla de maná roja fulgurante"] = {
300940,
},
["¿Qué hay en la caja?"] = {
300942,
},
["Desbloqueo de ranura del Corazón de Azeroth"] = {
300949,
},
["Cáustico"] = {
300954,
},
["Robín"] = {
300955,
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
["Perla de maná amarilla fulgurante"] = {
300974,
},
["Púa terránea"] = {
300975,
},
["[DNT] Emerald Dragonscale"] = {
300979,
},
["Residuo hirviente"] = {
300982,
300983,
},
["[DNT] Hold Barrel"] = {
300988,
370110,
370798,
},
["[DNT] Throw Barrel"] = {
300991,
},
["Ira de Azshara"] = {
300997,
303944,
1234392,
1234393,
1234394,
1234395,
1234396,
},
["Choque de chispas"] = {
300999,
301002,
301004,
301005,
301006,
314682,
},
["Nova hirviente"] = {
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
["Atizador Zanj'ir"] = {
301015,
},
["Aletalga"] = {
301020,
},
["Conchadiamante relumbrante"] = {
301021,
},
["Buscanidos pinzarena"] = {
301022,
},
["Brillavalva perlescente"] = {
301023,
},
["Brillavalva lustroso"] = {
301024,
},
["Brillavalva luminoso"] = {
301025,
},
["Aguja cantaespina"] = {
301026,
},
["Pesadilla de cueva oscura"] = {
301027,
},
["Devorador cantaespina"] = {
301028,
},
["Emboscador lóbrego"] = {
301029,
},
["Engendro de Nalaada"] = {
301030,
},
["Delirasangre de mente perdida"] = {
301031,
},
["Frenesí dientedaga"] = {
301032,
},
["Octópodo sin nombre"] = {
301033,
},
["Conchablanda amatista"] = {
301034,
},
["Conchablanda prismático"] = {
301035,
},
["Babosa luzúmida"] = {
301036,
},
["Contoneos"] = {
301037,
446464,
},
["Furia marina"] = {
301038,
},
["Ira de tormenta"] = {
301039,
},
["Vigía de arena"] = {
301040,
},
["Hidra linajescama"] = {
301041,
},
["Murgle"] = {
301042,
},
["Renacuajo necroaleta"] = {
301043,
},
["Algan piedrasalmuera"] = {
301044,
},
["Algan floreciente"] = {
301045,
},
["Retoño de azotador de coral"] = {
301046,
},
["Anguila escurridiza"] = {
301047,
},
["Cría ahogada"] = {
301048,
},
["Resoplador dorado"] = {
301049,
},
["Mordisqueador nievesuave"] = {
301050,
},
["Narigudo pelóxido"] = {
301051,
},
["OOX-35/MG"] = {
301052,
302102,
302148,
},
["Roboagarre perdido"] = {
301053,
},
["Microbot 8D"] = {
301056,
},
["Marca de Sentencia"] = {
301059,
301071,
},
["Marcar a vigía"] = {
301060,
},
["[DNT] Hold Barrel Run"] = {
301066,
},
["Teletransporte a: Cámara del Corazón"] = {
301072,
},
["[DNT] Summon Interrogator's Whisper"] = {
301077,
},
["Recoger botín"] = {
301080,
301085,
301086,
301090,
},
["Actualizar fases - Sombra con alas negras"] = {
301082,
},
["Pesca de zampón de fuente termal"] = {
301092,
},
["Entrando a las catacumbas"] = {
301097,
314429,
},
["Voltereta cargada"] = {
301119,
301123,
},
["Mordisco negro"] = {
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
["Robot correteador arácnido"] = {
301137,
},
["Preparando grifo"] = {
301139,
},
["Seguidor: Capitán"] = {
301140,
},
["Céfiro de cumbre"] = {
301157,
},
["Eco de moquito"] = {
301162,
},
["Desequilibrado"] = {
301163,
301164,
318071,
},
["Repetir actuación"] = {
301169,
301244,
303126,
304409,
304410,
},
["Líneas de energía"] = {
301171,
301172,
301173,
},
["Elige una facultad definitiva"] = {
301179,
},
["Muerte de robot"] = {
301181,
},
["Examinar heridas"] = {
301186,
},
["Consola"] = {
301188,
1232540,
},
["Pacto letal"] = {
301192,
},
["Fingir muerte permanente (quemado)"] = {
301208,
301421,
301422,
302713,
},
["Rellenar"] = {
301275,
301276,
301277,
301997,
301998,
302000,
339799,
},
["Poción de sanación abisal"] = {
301308,
301310,
301311,
301312,
},
["Invocar a los ahogados"] = {
301309,
304377,
},
["Circuito largo"] = {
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
["Oxidín de metal dentado"] = {
301358,
},
["Manta de silla de montar Brisamarina"] = {
301367,
301378,
301403,
},
["Nova de baba"] = {
301372,
},
["[DNT] All Waves Complete"] = {
301390,
},
["[DNT] Wave Counter"] = {
301391,
301464,
},
["Mecabytes"] = {
301392,
},
["Vejiga de cuero pulido"] = {
301405,
},
["Decreto: Repetir actuación"] = {
301408,
},
["Ruedas máximas"] = {
301418,
301423,
301473,
},
["Descarga controlada"] = {
301424,
301425,
305787,
},
["Sobracarga"] = {
301431,
301435,
301456,
301457,
301458,
301459,
301460,
301461,
301462,
},
["Invocar Muro de agua"] = {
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
["Púa perforante"] = {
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
["Célula de energía libre"] = {
301479,
},
["Registro de vehículo de reanimación"] = {
301480,
},
["Ojos de ave"] = {
301487,
},
["Circuito de ferocidad"] = {
301490,
},
["Canalizando tormenta"] = {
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
["Acoplando válvula de escape a presión"] = {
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
["Neblina perturbadora"] = {
301516,
},
["Gran pico de energía"] = {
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
["Reclamar escama cargada"] = {
301522,
301654,
},
["Bioelectrocutar"] = {
301524,
304183,
},
["Potenciar escama durmiente"] = {
301527,
},
["Cancelar Potenciar escama durmiente"] = {
301529,
},
["Superconductor"] = {
301531,
},
["Liberar a prisioneros"] = {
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
},
["Liberando presión"] = {
301552,
301556,
301569,
},
["Maestra de vuelo: Kelya Puestaluna"] = {
301553,
},
["Deflector anodizado"] = {
301554,
},
["Pulsar el gran botón rojo"] = {
301572,
},
["Veneno de escalofrío"] = {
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
["Despejar charcos cercanos"] = {
301582,
},
["Laceración guiada"] = {
301583,
},
["La puerta doble"] = {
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
["Transportar libros nagas"] = {
301588,
},
["Trampa de máquina - Jugador (lanzamiento inverso)"] = {
301594,
},
["Imagen de Azshara"] = {
301597,
},
["Parroquiano"] = {
301615,
},
["Cancelar: Propagación"] = {
301617,
},
["Provocación de Azshara 02"] = {
301618,
},
["Invocar a los dobles"] = {
301620,
},
["Desechar roborresiduos"] = {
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
["[DNT] Flower Patch"] = {
301635,
},
["Incrementar estado del mundo"] = {
301636,
348834,
348835,
},
["Muerte de doble"] = {
301637,
},
["Invisibilidad en misión 6"] = {
301639,
},
["Montón de cadáveres cantaespina"] = {
301640,
},
["Ecos gladiatorios"] = {
301641,
},
["Donar: valor de los recursos (40%)"] = {
301646,
},
["Donar: valor de los recursos (16%)"] = {
301649,
},
["Donar: valor de los recursos (80%)"] = {
301650,
},
["Modificación de escala 120%"] = {
301651,
},
["Donar: valor de los recursos (6%)"] = {
301652,
},
["Destino desolado"] = {
301653,
301665,
},
["Colapso mental"] = {
301656,
301771,
301773,
301774,
301795,
316771,
},
["Atadura de alma"] = {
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
["Cargar al punto de destino"] = {
301664,
},
["Ráfaga de Naturaleza"] = {
301666,
301668,
},
["Teletransporte de Kalecgos"] = {
301669,
},
["Muñeco de Fuego rápido"] = {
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
["Monitor de salud"] = {
301685,
474287,
},
["Salva del Errante"] = {
301690,
301694,
301721,
},
["Ojo de los Errantes"] = {
301693,
},
["Mejorar objeto"] = {
301701,
301772,
},
["Condenación sin fin"] = {
301709,
301716,
301717,
301729,
301748,
},
["Recuerdo Arcano"] = {
301713,
},
["Tromba del Errante"] = {
301723,
},
["Recuerdo del pacto"] = {
301727,
314461,
},
["Destrucción sin fin"] = {
301730,
},
["Novedades de chismorreos de Baine"] = {
301731,
},
["Aplastamiento neumático"] = {
301734,
},
["Arcanocristal bentónico - Activar"] = {
301736,
301761,
305204,
},
["Tormenta de Hielo"] = {
301737,
301742,
376657,
376658,
376659,
393914,
393915,
393917,
397023,
},
["Arcanocristal bentónico - Desactivar"] = {
301738,
301762,
},
["Arcanocristal bentónico"] = {
301739,
301758,
},
["Lleno de residuos"] = {
301740,
},
["Fijar en Tess"] = {
301750,
},
["Soltar residuos"] = {
301751,
},
["Relámpago teselado"] = {
301753,
301754,
},
["Arcanocristal piroestallante"] = {
301765,
301900,
},
["Arcanocristal piroestallante - Activar"] = {
301766,
301898,
305205,
},
["Arcanocristal piroestallante - Desactivar"] = {
301767,
301899,
},
["Corazón verdeante"] = {
301768,
},
["Tormento oscuro"] = {
301769,
},
["Rastrear a Tess"] = {
301775,
},
["Reproducir escena - Viendo el ejército"] = {
301776,
302567,
},
["Vacío - Base"] = {
301777,
},
["Invocar guerrero humano"] = {
301783,
},
["Ha donado para un equipo de recuperación"] = {
301784,
},
["Arcanocristal lítico"] = {
301791,
301859,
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
["Jefe de misión cazador asesino - Añadir jugadores a la lista de amenazas"] = {
301811,
301812,
301813,
},
["Eructo de lodo"] = {
301816,
302196,
332723,
332725,
332735,
332747,
},
["Baile con el Vacío"] = {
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
["Donar: valor de los recursos (60%)"] = {
301824,
},
["Toque de Silivaz"] = {
301825,
301828,
},
["¡Vamos a por ellos!"] = {
301827,
},
["Toque de Pashmar"] = {
301829,
301830,
},
["Hartazgo"] = {
301831,
},
["Fervor fanático"] = {
301832,
314383,
},
["Escalofríos venenosos"] = {
301834,
305290,
},
["Erupción potenciada"] = {
301836,
301849,
301851,
301862,
},
["Puñetazo de pistón"] = {
301844,
451128,
456611,
},
["Invocar a Norbit"] = {
301845,
301848,
302310,
},
["Eliminar interactividad de Mente perdida"] = {
301846,
},
["Robot nuclear invocado - Abandonar vehículo"] = {
301852,
},
["Brinco de robot pirata"] = {
301860,
},
["Reunión del ejército"] = {
301863,
},
["Acelerón acuático"] = {
301865,
},
["Megadebilitamiento"] = {
301866,
},
["Encontrar a jugador"] = {
301868,
},
["Gramófono: Gnomeregan"] = {
301873,
},
["Selección de música: sin música"] = {
301874,
},
["Aguas hondas"] = {
301875,
301877,
301879,
301882,
},
["Selección de música: Gnomeregan"] = {
301878,
},
["Derribo de AdE"] = {
301880,
316883,
},
["Aguas hondas potenciadas"] = {
301883,
301885,
},
["Descarga terrestre potenciada"] = {
301889,
301890,
},
["Robopintor naranja"] = {
301892,
},
["Robopintor azul"] = {
301893,
},
["Robopintor verde"] = {
301894,
},
["Estado de proyección"] = {
301904,
302327,
},
["Teletransporte a jefe de remate"] = {
301905,
},
["[DNT] Loot Cooldown"] = {
301906,
},
["Provocación de Azshara 03"] = {
301909,
},
["Provocación de Azshara 04"] = {
301910,
},
["Ya completado"] = {
301926,
},
["Aceptar \"El laboratorio de Mardivas\""] = {
301927,
},
["Invocar a Okani"] = {
301934,
302607,
},
["A punto para el brindis"] = {
301939,
},
["Vínculo de la nubecilla de maná: Stratholme"] = {
301941,
},
["Ya está fijado"] = {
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
["Reproducir cinemática de Azshara"] = {
301959,
},
["Invocar a Oculeth"] = {
301978,
301983,
},
["Teletransporte a la Cámara del Corazón"] = {
301979,
315926,
},
["Abandonar misión: \"Fue elección suya\""] = {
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
["Gunker Pool Knockback"] = {
301989,
},
["Ziggy"] = {
301992,
},
["Maligno de cripta"] = {
301996,
},
["Limpieza de la Piedramar"] = {
302002,
},
["Chillona"] = {
302003,
},
["Cuero pulido"] = {
302007,
302010,
302011,
},
["Técnica de desuello: Cuero pulido (Rango 1)"] = {
302008,
},
["Técnica de desuello: Cuero pulido (Rango 2)"] = {
302012,
},
["Técnica de desuello: Cuero pulido (Rango 3)"] = {
302013,
},
["Riscoescama"] = {
302014,
302015,
302016,
},
["Intentando reconstruir"] = {
302017,
302018,
},
["Habla con Janius"] = {
302020,
},
["BUM-TÁSTICO 3000"] = {
302021,
},
["Cohete Norbit"] = {
302022,
302147,
},
["Neri junto a los restos"] = {
302024,
},
["Abrumado por los susurros"] = {
302026,
},
["Favor de la reina"] = {
302029,
},
["Repulsión de la reina"] = {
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
["Escupir moneda"] = {
302038,
302039,
},
["Corregir Aislamiento"] = {
302041,
},
["Corregir Formar filas"] = {
302042,
},
["Corregir Sentencia aplazada"] = {
302043,
},
["Corregir Obedece o sufre"] = {
302044,
},
["Corregir Repetir actuación"] = {
302045,
},
["Ecodivisión"] = {
302046,
302051,
302085,
},
["Desagrado de la reina"] = {
302047,
},
["Babas de sangre sombría"] = {
302048,
},
["Queen's Court Achievement Check"] = {
302054,
},
["Play RTC: Magni, Wrathion"] = {
302057,
302058,
},
["Salva de chispatornillos"] = {
302060,
302088,
302103,
302125,
302128,
},
["Botín de Combatiente déspota"] = {
302061,
302062,
302063,
302064,
302065,
},
["Botín de Contendiente déspota"] = {
302066,
302067,
302068,
302069,
302070,
},
["Botín de Duelista déspota"] = {
302071,
302072,
302073,
302074,
302075,
},
["Botín de Rival déspota"] = {
302076,
302077,
302078,
302079,
302080,
},
["Botín de Élite déspota"] = {
302081,
},
["Canalizar línea Ley"] = {
302084,
302091,
302095,
},
["Baya del mar de Neri"] = {
302108,
},
["Debajo de la unidad de opresión aérea KPU7"] = {
302111,
},
["Colmillos del Vacío"] = {
302112,
},
["Carga de Viejo Colmillón"] = {
302117,
302121,
302124,
302126,
},
["Elección musical: Toda la lista de reproducción"] = {
302123,
},
["Vinilo: Gnomeregan por siempre"] = {
302127,
},
["Estado de trampa cerrada"] = {
302132,
},
["Vinilo: Inspiración de Mimiron"] = {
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
["Mapa del tesoro perdido de Zem'lan"] = {
302150,
302933,
},
["¡Locura de caracol!"] = {
302163,
302168,
302174,
},
["Neri vaina esclava"] = {
302164,
},
["Arcanoengendro desatado"] = {
302171,
302176,
302177,
},
["Baba extraña"] = {
302179,
302180,
302215,
},
["Compendio Altonato de Mareas espirales"] = {
302187,
},
["Compendio Altonato de Baluarte místico"] = {
302190,
},
["Caos proximal"] = {
302191,
302193,
302203,
302207,
},
["Introduciendo menudillos"] = {
302194,
},
["Caparazón energizado"] = {
302213,
},
["Daphne Vibrarritmo: Reproducir música"] = {
302214,
},
["OOX-Bombardero/MG Viaje"] = {
302217,
},
["Summon Norbit Spell U.I."] = {
302220,
},
["Crecimiento maravilloso"] = {
302222,
328015,
328016,
},
["Raíces debilitantes"] = {
302224,
302226,
302251,
339936,
339937,
339938,
},
["Invocar a la primera arcanista Thalyssra"] = {
302228,
},
["Retirar a Thalyssra"] = {
302229,
},
["Cancelar: Haz de cuerda"] = {
302233,
},
["Explosión de mocos"] = {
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
["En busca de una llave"] = {
302245,
302246,
},
["En pos del Vetamundo"] = {
302247,
},
["Escudaje de mekaciclo recuperado"] = {
302258,
},
["Sirvientes caídos: Elemental del olvido"] = {
302259,
},
["Sabiduría del explorador de visiones"] = {
302260,
},
["Sabiduría del explorador de visiones: +10% de recuerdos purificados"] = {
302261,
},
["Bolsillo de Neri"] = {
302264,
},
["Bolsillo de Poen"] = {
302265,
},
["Don de la Reina"] = {
302268,
302269,
302271,
},
["El corazón de un campeón"] = {
302273,
},
["Chispazo fulminante"] = {
302274,
},
["Imagen inestable"] = {
302280,
},
["Descarga dividida"] = {
302282,
},
["Furia de la Reina"] = {
302284,
440188,
},
["Partir espina"] = {
302288,
},
["Drenaje mental"] = {
302289,
302294,
302304,
},
["Unidad de reparación de nanorrobots"] = {
302291,
},
["Norbit: Aviso de abandono del área"] = {
302292,
},
["Garra cortante"] = {
302295,
388745,
464825,
},
["20% de progreso - Abandonar Norbit"] = {
302306,
},
["Dispositivo de teledirección"] = {
302307,
302308,
302311,
302312,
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
["Absorción de esencia"] = {
302326,
319687,
319688,
330468,
1257500,
},
["Quitar mina"] = {
302328,
},
["Fragmento Crepuscular"] = {
302336,
},
["Moving Mine-Bot 5000 Knockback Effect [DNT]"] = {
302345,
},
["Caja de cambios de perfección mejorada"] = {
302348,
},
["Conchas de las profundidades"] = {
302350,
302568,
},
["Campo disuasor alterador"] = {
302351,
302355,
},
["Malignos con olor a pescado"] = {
302358,
},
["Acrobacias del fondo marino"] = {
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
["Espiral Crepuscular"] = {
302364,
302368,
},
["Fauces del Vacío"] = {
302365,
302366,
1235531,
1237929,
1238128,
1292231,
1293947,
1294004,
},
["Verificador poco común"] = {
302370,
},
["Ánima concentradora de vida"] = {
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
},
["Purgado por la locura"] = {
302373,
},
["Carta despojada"] = {
302376,
},
["Existencias de comerciante"] = {
302380,
},
["Instintos elementales"] = {
302381,
},
["Daño a aberraciones"] = {
302382,
},
["Corredor del fondo marino"] = {
302383,
},
["Salud de resurrección"] = {
302385,
305670,
},
["Mini-Azeroth: Izira Fielargolla"] = {
302389,
302506,
303052,
},
["Base de mini-Azeroth"] = {
302391,
},
["Mini-Azeroth: Buscar pelea"] = {
302392,
},
["Mini-Azeroth: A luchar"] = {
302393,
},
["Difusión del Vacío"] = {
302394,
302395,
},
["Mini-Azeroth: Explosión"] = {
302401,
303143,
},
["Mini-Azeroth: Bondo Granbloque"] = {
302404,
302511,
303058,
},
["Mini-Azeroth: Robot llave"] = {
302405,
303144,
303145,
},
["Visión ciega"] = {
302406,
},
["Mini-Azeroth: Roadtrogg"] = {
302407,
302551,
303035,
},
["Base de mini-Azeroth: Mecandria"] = {
302408,
302445,
},
["Atuendo de Roadtrogg (mini)"] = {
302409,
},
["Imagen Arcana"] = {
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
["Utilizar base de mini-Azeroth"] = {
302414,
},
["Teletransporte: Palacio Eterno"] = {
302415,
},
["Mini-Azeroth: Sobrechispa"] = {
302416,
302557,
303054,
},
["Decreto de la Reina: Imparable"] = {
302417,
302418,
},
["Decreto de la Reina: Esconderse"] = {
302420,
302421,
},
["Mini-Azeroth: Gazlowe"] = {
302422,
302518,
303053,
},
["Mini-Azeroth: KPU7"] = {
302423,
302559,
303057,
},
["Mini-Azeroth: Rey Mecandria"] = {
302424,
302572,
303055,
},
["Mini-Azeroth: Erazmin"] = {
302425,
302519,
303056,
},
["Mini-Azeroth: Aprietatuercas Aturuguarda"] = {
302426,
302574,
303060,
},
["Cañón de cazador asesino (mini)"] = {
302427,
},
["Puede sanar a Cuerno de Ébano"] = {
302430,
},
["Mini-Azeroth: Dientestrella"] = {
302444,
302582,
303062,
},
["Senda de hielo"] = {
302452,
302453,
302522,
},
["Fragmento de escarcha corrupto"] = {
302454,
},
["Fragmento de llama corrupto"] = {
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
["Mini-Azeroth: Muerte instantánea"] = {
302464,
},
["Navegación intraoceánica"] = {
302467,
},
["Hurgando"] = {
302471,
304621,
307070,
327844,
331337,
384145,
391032,
391034,
396582,
397613,
428111,
430471,
432272,
444380,
460176,
464741,
468263,
469257,
1220866,
1234109,
1235128,
1243143,
1243147,
1243150,
1243817,
1286603,
},
["Laceración fantasma"] = {
302474,
},
["Bocado espantoso"] = {
302475,
},
["Escáner casifacético"] = {
302476,
302485,
305256,
},
["Invocar civil"] = {
302479,
},
["Averia"] = {
302480,
},
["Invocar mano"] = {
302486,
310048,
},
["Engendros de Thalyssra"] = {
302492,
},
["Descarga de Vacío"] = {
302494,
423324,
423327,
442162,
442163,
442164,
1268670,
},
["Daphne Vibrarritmo: DJ Agujeroreja"] = {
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
["Aglomeración de sangre del Vencido"] = {
302498,
},
["Furor del campo de batalla creciente"] = {
302499,
},
["Segunda oportunidad de mini-Azeroth"] = {
302501,
},
["Medioambientalista bentónico"] = {
302502,
},
["Mini-Azeroth: Naeno Megachoque"] = {
302505,
302576,
303059,
},
["Picadura final"] = {
302507,
305996,
441485,
441489,
443487,
443491,
450697,
450700,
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
["Cuerpo expuesto"] = {
302515,
},
["KPU7 dirigiéndose al Vertedero de Bondo"] = {
302526,
},
["KPU7 dirigiéndose a la Guarida Oseomorralla"] = {
302527,
},
["Soltar bote pulido"] = {
302528,
},
["KPU7 dirigiéndose al Depósito Trastovatio"] = {
302532,
},
["Bote pulido"] = {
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
["Barrera de luz trémula"] = {
302543,
},
["Entrada de jugadores en el Vertedero de Bondo"] = {
302544,
},
["Fondo marino agrietado"] = {
302546,
},
["Zone Intro RP"] = {
302549,
},
["Inundación rebosante"] = {
302550,
302579,
302580,
306146,
},
["Polvo sedante"] = {
302552,
},
["Entrada de jugadores en la Guarida Oseomorralla"] = {
302553,
},
["El rey trogg grita a los jugadores"] = {
302554,
},
["Advertencia de KPU7"] = {
302556,
},
["Animando"] = {
302570,
302650,
312785,
},
["Marcar mini-Azeroth: Junkrete"] = {
302575,
},
["Mudar espina"] = {
302578,
},
["Entrada de jugadores en las Chatarrerías"] = {
302581,
},
["Mini-Azeroth: Detonatrón"] = {
302584,
302586,
303061,
},
["Embate del Vacío"] = {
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
["Entereza de primera línea"] = {
302599,
},
["Mano de Neptulon"] = {
302602,
},
["Baya del mar de Neri corta"] = {
302615,
},
["Flecha de mini-Azeroth"] = {
302616,
},
["Neri Flavor 01"] = {
302626,
},
["Neri Flavor 08"] = {
302634,
},
["Regalo de teniente centáuride naga"] = {
302638,
},
["Don de las mareas"] = {
302642,
},
["Base de mini-Azeroth: Nazjatar"] = {
302643,
302644,
},
["Corrupción kypari"] = {
302647,
302741,
},
["Mini-Azeroth: X- Lady Silazsi"] = {
302652,
},
["Mini-Azeroth: X- Turg"] = {
302653,
},
["Mini-Azeroth: X- Ulmath"] = {
302655,
},
["Cantaespina de Neri"] = {
302661,
},
["Neri Kelp grass, full"] = {
302666,
},
["Neri Kelp grass, short"] = {
302667,
},
["Bocadragón de Neri"] = {
302672,
},
["Hydraxis"] = {
302675,
},
["Neri: Romper huevos"] = {
302684,
},
["Esperar"] = {
302686,
333028,
1290160,
},
["Negociación del Vacío"] = {
302696,
302702,
302960,
303104,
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
["Aura del Sol"] = {
302721,
317445,
},
["Trofeo de la Comilona de la Fiesta de la Cerveza"] = {
302723,
302750,
362988,
},
["Volver con Hydraxis"] = {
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
["Campeón de la Comilona de la Fiesta de la Cerveza"] = {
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
["Explosión de araña motoseso"] = {
302748,
},
["Carne de anguila de Poen"] = {
302749,
},
["Conchas de Poen"] = {
302751,
},
["Agua de Poen"] = {
302752,
},
["Collar de Poen"] = {
302753,
},
["Huevos de raya de Poen"] = {
302754,
},
["Carne de raya de Poen"] = {
302755,
},
["Pergaminos de Poen"] = {
302757,
},
["Gloria de la Comilona de la Fiesta de la Cerveza"] = {
302758,
302759,
304930,
},
["A resguardo"] = {
302761,
302762,
},
["Dentellada de leviatán"] = {
302763,
302773,
},
["Llevando alimaña indefensa"] = {
302766,
302787,
},
["Cambiar duración de Aislamiento"] = {
302767,
},
["Mordedura cargada"] = {
302768,
302772,
447921,
},
["Desafiando la gravedad"] = {
302771,
1239219,
},
["Algas luminosas"] = {
302775,
302776,
},
["Remove Mine Success Visual [DNT]"] = {
302777,
},
["Ola ondulante potenciada"] = {
302779,
},
["Cambiar duración de Formar filas"] = {
302781,
},
["Cambiar duración de Sentencia aplazada"] = {
302782,
},
["Cambiar duración de Obedece o sufre"] = {
302783,
},
["Cambiar duración de Repetir actuación"] = {
302784,
},
["Baba conductiva"] = {
302792,
302798,
},
["Raya de las profundidades espectral presta"] = {
302794,
},
["Magnetonave espectral presta"] = {
302795,
},
["Grifo espectral presto acorazado"] = {
302796,
},
["Pterrordáctilo espectral presto"] = {
302797,
},
["[DNT] Bee On Wall"] = {
302802,
},
["Soltar alimaña indefensa"] = {
302803,
},
["[DNT] Bee On Wall 02"] = {
302804,
},
["[DNT] Bee On Wall 03"] = {
302805,
},
["Hozen del evento derrotados"] = {
302806,
},
["Fragmentos de azerita"] = {
302816,
302819,
},
["[DNT] Validated Event Send"] = {
302818,
},
["Vim  Flavor 01"] = {
302821,
},
["Vim  Flavor 02"] = {
302822,
},
["Vim  Flavor 03"] = {
302823,
},
["Vim  Flavor 04"] = {
302824,
},
["Vim  Flavor 05"] = {
302825,
},
["Vim  Flavor 06"] = {
302826,
},
["Vim  Flavor 07"] = {
302827,
},
["Vim  Flavor 08"] = {
302828,
},
["Vim  Flavor 09"] = {
302829,
},
["Vim  Flavor 10"] = {
302830,
},
["Vim  Quest Blow"] = {
302831,
},
["Vim  Quest Romp"] = {
302832,
},
["Vim  Quest Hydra"] = {
302833,
},
["Vim  Quest Reveal"] = {
302834,
},
["[DNT] Fade Out + Trigger Teleport"] = {
302838,
},
["[DNT] Fade Out"] = {
302839,
388775,
431768,
},
["Muchas picaduras dolorosas"] = {
302842,
},
["Holoesfera visual"] = {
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
["[DNT] Flag Tracking Quest"] = {
302859,
302863,
308236,
348442,
362556,
367037,
386172,
387546,
387958,
390535,
390536,
390538,
390539,
390544,
390545,
390547,
390549,
390551,
390553,
390595,
390598,
390600,
390601,
390603,
390604,
390605,
390606,
390607,
390608,
399693,
406027,
412509,
418513,
427188,
427305,
427317,
427463,
427466,
427482,
427483,
427650,
431630,
432323,
432825,
432827,
434965,
434966,
434967,
434968,
442539,
442800,
442906,
442910,
443731,
443748,
443749,
443751,
443752,
443753,
443754,
448395,
448396,
448397,
474659,
474662,
1218009,
1221192,
1240887,
1276764,
1278247,
1278248,
1282580,
1285939,
1285940,
1285941,
1285942,
1289835,
1289836,
1289837,
1289838,
1289839,
1289840,
1289841,
1289842,
1289843,
1289844,
1289845,
1289846,
1291675,
1302382,
1302383,
1306397,
1306398,
1306399,
1306400,
1306401,
1306402,
1306403,
1306404,
1306405,
1306406,
1306407,
1306408,
},
["Reina Azshara"] = {
302860,
304752,
304753,
304754,
304755,
304756,
},
["Comprobación de finalización de encuentro"] = {
302876,
},
["Aura inicial"] = {
302877,
},
["Escudo irrompible"] = {
302878,
302879,
302898,
},
["Bocado de tiburón"] = {
302880,
},
["Teletransporte a: Piso J"] = {
302881,
},
["Técnica de desuello: Riscoescama (Rango 1)"] = {
302886,
},
["Técnica de desuello: Riscoescama (Rango 2)"] = {
302887,
},
["Técnica de desuello: Riscoescama (Rango 3)"] = {
302888,
},
["Cauce de esencia"] = {
302890,
1255417,
},
["Mini-Azeroth: Sapphronetta"] = {
302891,
302894,
303063,
},
["Molesto"] = {
302895,
326761,
338796,
},
["Energizar tronco"] = {
302897,
},
["[DNT] Teleport"] = {
302899,
319583,
319614,
351476,
352497,
353526,
353607,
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
["Flor atrayente"] = {
302906,
},
["Runa vantus: Reina Azshara"] = {
302913,
302914,
},
["Cambio de realidad"] = {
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
["Lady Priscilla Gobernalle"] = {
302920,
},
["Huevo en la cara"] = {
302935,
},
["Pisotón empapado"] = {
302939,
},
["Atrapar presa"] = {
302943,
398782,
},
["¡¿ABEJAS?!"] = {
302945,
},
["Venganza de los muertos"] = {
302946,
},
["Cargar: planos de recursos"] = {
302947,
},
["Embate conductivo"] = {
302948,
},
["Hechizo de colocación de decreto"] = {
302959,
},
["Llegada de Azshara"] = {
302974,
},
["Ascensión de Gobernalle"] = {
302976,
},
["Tajo mental"] = {
302979,
},
["Potencia de prodigio"] = {
302986,
302988,
302995,
303017,
303018,
},
["Regeneración inestable"] = {
302987,
},
["Figura de Sapphronetta Tartanas"] = {
303000,
},
["Efecto de proc"] = {
303001,
},
["Primera capa irradiada"] = {
303003,
},
["Corazón Arcano"] = {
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
["Montura submarina de Nazjatar"] = {
303016,
},
["Coralhondo en ciernes"] = {
303020,
},
["Roboespray 0D"] = {
303023,
},
["Declarar edicto"] = {
303028,
},
["Edictos de los infieles"] = {
303036,
},
["Edicto del mirmidón"] = {
303041,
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
["Canalizando"] = {
303076,
333966,
336283,
336309,
336312,
1285407,
1289512,
},
["Orbe crepitante"] = {
303077,
303082,
303085,
},
["Donar células de energía (1) - Plataforma de lanzamiento 1"] = {
303086,
},
["Donar células de energía (1) - Plataforma de lanzamiento 2"] = {
303087,
},
["Donar células de energía (1) - Plataforma de lanzamiento 3"] = {
303088,
},
["Donar células de energía (1) - Plataforma de lanzamiento 4"] = {
303090,
},
["Donar células de energía (1) - Plataforma de lanzamiento 5"] = {
303091,
},
["Donar células de energía (1) - Plataforma de lanzamiento 6"] = {
303092,
},
["Donar células de energía (1) - Plataforma de lanzamiento 7"] = {
303093,
},
["Salto estático"] = {
303095,
303096,
},
["Haz escalar"] = {
303097,
},
["jkwon speel t1a"] = {
303099,
},
["jktes2a jkwon"] = {
303100,
},
["ERROR"] = {
303103,
303105,
303178,
303181,
},
["Mini-Azeroth: Cancelar flecha"] = {
303107,
},
["Expandir piezas de repuesto"] = {
303112,
},
["Relámpago voltaico"] = {
303127,
},
["Paquetes de energía"] = {
303128,
},
["Reproducir escena: Barco en cascada"] = {
303129,
},
["Mini-Azeroth - Batalla - Derrota"] = {
303130,
},
["Mini-Azeroth - Batalla - Tu turno"] = {
303131,
},
["Pez globo explosivo"] = {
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
["Mini-Azeroth - Batalla - Fin de la batalla"] = {
303136,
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
["Mini-Azeroth: Transformación de ardilla"] = {
303154,
},
["Mecaoriginador"] = {
303155,
},
["Mini-Azeroth: Especial de Sobrechispa"] = {
303159,
},
["Escudo de coral"] = {
303160,
},
["Mini-Azeroth: Pascal-R3Y"] = {
303163,
303169,
303170,
},
["Mini-Azeroth: Ardilla"] = {
303164,
},
["Embate de marea"] = {
303167,
378128,
378129,
455304,
},
["Mini-Azeroth: Bestia robot"] = {
303171,
303172,
303173,
},
["Mini-Azeroth: Limpieza"] = {
303174,
},
["Vínculo eléctrico"] = {
303184,
303186,
304856,
305692,
305693,
},
["En formación"] = {
303188,
},
["Enchufe eléctrico"] = {
303194,
},
["Rabia abisal"] = {
303197,
303198,
455307,
},
["Omnipotencia"] = {
303212,
},
["¡HAZLO!"] = {
303213,
},
["Esclavitud de espíritus"] = {
303217,
303219,
},
["Mandato de la reina"] = {
303225,
303244,
399071,
399073,
},
["Fijar en Taoshi"] = {
303229,
},
["Conjuro de esperanza"] = {
303230,
},
["Eliminar acciones errantes"] = {
303235,
},
["Campo antiintrusiones"] = {
303252,
303259,
303264,
},
["Furia de señor de las mareas"] = {
303260,
},
["Portal extravagante"] = {
303262,
303270,
303273,
},
["Invocar: warg de la muerte"] = {
303263,
},
["Reino extravagante"] = {
303266,
},
["Visión del fin"] = {
303277,
303431,
303455,
},
["Purga de Bola de Fuego"] = {
303281,
},
["Teletransporte a centro del área"] = {
303291,
},
["Flecha bañada en veneno"] = {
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
["Cancelar Campo antiintrusiones"] = {
303307,
},
["Corte de pelo"] = {
303309,
303323,
303435,
},
["Saliendo del área de misión"] = {
303313,
},
["Exiting Mission Area Insta Kill"] = {
303314,
},
["Pintando el mecanogato"] = {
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
["Transportando pergaminos"] = {
303321,
},
["Vaina ankoan ceremonial"] = {
303325,
},
["¡Pop!"] = {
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
["Establecer la cantidad de monedas"] = {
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
["Flor de mar vibrante"] = {
303334,
},
["Espinas paralizadoras"] = {
303350,
305191,
},
["Fez"] = {
303352,
},
["Carga bioeléctrica"] = {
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
["Mejora de silbato de maestro de vuelo: Nazjatar"] = {
303357,
},
["Acometida venenosa"] = {
303358,
303558,
},
["Lanza escalofriante"] = {
303361,
303560,
371853,
371855,
371856,
371857,
371862,
376306,
},
["Experiencia de los guardianes de los Desencadenados"] = {
303362,
},
["Disparo de espinazo"] = {
303364,
},
["Salpicadura electrificada"] = {
303368,
303374,
303379,
303443,
303444,
303446,
},
["Salva de descarga tóxica"] = {
303373,
},
["Carga liberada"] = {
303376,
303385,
303387,
},
["Llamar a guardián dentado"] = {
303377,
},
["Teletransporte al campamento de Confluencia de las Mareas"] = {
303383,
},
["Amenaza: Uldum"] = {
303402,
},
["Invocar elemental de Escarcha"] = {
303405,
},
["Transportando azerita sin procesar"] = {
303408,
303423,
},
["Experiencia de los guardianes ankoan"] = {
303426,
},
["Tirar azerita sin procesar"] = {
303427,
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
["Equipar armas de azerita"] = {
303464,
},
["Sabiduría del vuelo"] = {
303466,
},
["Subyugar bruto"] = {
303478,
303481,
},
["Relámpago dirigido"] = {
303482,
303484,
303485,
303495,
},
["Sangre de N'Zoth"] = {
303483,
307559,
},
["Ráfaga electrocutante"] = {
303488,
303491,
303498,
},
["Asador de Junkrete"] = {
303489,
303490,
303769,
303770,
303785,
},
["Aniquilación de rocas"] = {
303497,
},
["Coral sediento de sangre"] = {
303499,
303505,
303520,
444433,
444434,
444435,
444455,
},
["Exit Mine-Bot Vehicle [DNT]"] = {
303507,
},
["Portal a las Cavernas del Tiempo"] = {
303510,
466599,
466601,
},
["Kate's Dummy Spell [DNT]"] = {
303514,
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
1293477,
1305858,
1305863,
1306257,
1306258,
1306274,
1306275,
},
["Superaumento"] = {
303525,
},
["Residuo de pringue"] = {
303529,
},
["Destreza de Azshara"] = {
303531,
303534,
},
["Mareas bramadoras"] = {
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
["Cangrejo ermitaño extrañamente sabio"] = {
303541,
},
["Corrientes reconfortantes"] = {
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
["[DNT] Teleport + Fade In"] = {
303551,
},
["Comer queso"] = {
303557,
},
["Tornillo escalofriante"] = {
303559,
},
["[UNUSED]Remove Impediment Visual [DNT]"] = {
303561,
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
["Invocar: araña aterradora"] = {
303578,
303751,
},
["Residuo sanguino"] = {
303589,
303594,
303597,
303682,
},
["Placa base crítica"] = {
303590,
305340,
306402,
306403,
},
["Placa base veloz"] = {
303592,
305341,
306404,
306405,
},
["Hoja coronada de sombras"] = {
303593,
303598,
304866,
304867,
},
["Placa base maestra"] = {
303595,
305342,
306406,
306407,
},
["Placa base versátil"] = {
303596,
305343,
306409,
306410,
},
["Máscara ignota del dolor"] = {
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
["Apresurar el final"] = {
303604,
},
["Arma de asta potenciada"] = {
303605,
303606,
},
["Cría de elemental irradiada"] = {
303608,
},
["Rajaalmas"] = {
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
["Amistad duradera"] = {
303624,
303746,
406459,
},
["El mejor de nosotros"] = {
303626,
},
["Ponche de océano bioluminiscente"] = {
303628,
},
["Oscuridad explosiva"] = {
303630,
303633,
},
["Hojas imbuidas de tormenta"] = {
303677,
303686,
},
["Rellenando..."] = {
303688,
452896,
452898,
},
["Tornado crepitante"] = {
303690,
303694,
303729,
},
["Alarido inhumano"] = {
303695,
},
["Yerbamedusa luminosa"] = {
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
["Recompensa por dragador atrapado 001"] = {
303715,
},
["Tormenta de lo Eterno"] = {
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
["Vehículo dragón"] = {
303730,
},
["Invocar elemental de glaciar"] = {
303738,
303739,
314602,
},
["Derribo aplastante"] = {
303741,
},
["Centinela congelado"] = {
303752,
},
["Retirar bandera de duelo"] = {
303763,
},
["Has participado"] = {
303764,
},
["Zángano mielabdomen"] = {
303766,
},
["Madre de colmena mielabdomen"] = {
303767,
},
["Roboarcón acorazado"] = {
303784,
},
["Catapulta"] = {
303789,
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
["Aspirador de pececillos: cancelar"] = {
303809,
},
["Campo de opresión"] = {
303810,
},
["Stage 2 Area Trigger Loc 2 Attack [DNT]"] = {
303817,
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
["Purificador transparente"] = {
303839,
},
["Jarabe de sanación alquímico"] = {
303849,
303851,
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
["Trampa de torbellino"] = {
303862,
303863,
},
["[DNT] Ping Shandris"] = {
303865,
},
["Eliminar moneda"] = {
303866,
},
["Odio de su corte"] = {
303872,
303873,
},
["Escarcha abrumadora"] = {
303875,
},
["Toxina abrumadora"] = {
303876,
},
["Recompensa poco común comprada"] = {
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
["Sin PE/botín"] = {
303887,
},
["Trueno chisporroteante"] = {
303888,
},
["Carnívoro de las profundidades"] = {
303893,
},
["Hulla"] = {
303899,
},
["Invocar: elemental de orgullo"] = {
303900,
},
["Muerte de algan"] = {
303918,
},
["Defensas anguiléctricas"] = {
303919,
303929,
},
["Engrasado"] = {
303924,
},
["Hojas de tormenta"] = {
303935,
303961,
},
["Influencia de la sometedora"] = {
303937,
303943,
},
["Pesadillas combinadas"] = {
303939,
303942,
303945,
},
["Turbo de mecaperfección"] = {
303947,
},
["Mecaraña"] = {
303948,
},
["Choquemordida"] = {
303953,
},
["Huevos rotos"] = {
303962,
305329,
},
["Pérdida de cordura"] = {
303964,
314365,
314366,
},
["Zoatroide en incubación"] = {
303965,
305322,
305338,
},
["Crianza de medusas"] = {
303966,
305346,
},
["Regresar a la entrada"] = {
303967,
},
["Mecamachacado"] = {
303968,
},
["Mapa al Último Vetamundo"] = {
303988,
303989,
},
["Una pequeña llave de relojería"] = {
303990,
},
["Pintar el aerodeslizador"] = {
303991,
},
["Libro de los Desencadenados"] = {
303994,
},
["Amuleto tallado ankoan"] = {
303995,
},
["Tamizado"] = {
303998,
},
["Mini-Azeroth: Ciencia"] = {
304001,
304003,
304004,
},
["Mini-Azeroth: Transformación de ciencia"] = {
304002,
},
["Glifo de las Profundidades oscuras"] = {
304028,
304029,
304030,
},
["Glifo de Furia de vapor"] = {
304031,
304032,
304033,
},
["Glifo de las Olas frías"] = {
304034,
304035,
304036,
},
["Pez descarriado fermentado"] = {
304037,
},
["Glifo de Abejas temibles"] = {
304039,
304042,
},
["Abejas temibles"] = {
304041,
},
["Transformación de elemental de agua de las profundidades oscuro"] = {
304044,
},
["Transformación de elemental de agua de vapor"] = {
304045,
},
["Transformación de elemental de agua de ola creciente"] = {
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
449319,
},
["Conductivo"] = {
304063,
},
["Atar a los caídos"] = {
304075,
},
["Drenar orgullo"] = {
304087,
},
["Debilitar en masa"] = {
304093,
},
["Actualizar registro de vehículo de reanimación"] = {
304099,
},
["Vejiga llena de pintura"] = {
304102,
304103,
304104,
},
["Baliza de aniquilación"] = {
304106,
},
["Autoaterrizador de Porrazo"] = {
304107,
},
["Perdición de los mares"] = {
304108,
304725,
},
["Vigor batallador"] = {
304109,
},
["Chatarra oxidada"] = {
304110,
304113,
},
["Vitalidad batalladora"] = {
304111,
},
["Chispa de los elementos"] = {
304112,
},
["Esporas gangrenosas"] = {
304114,
},
["Niebla al músculo"] = {
304115,
},
["Pelea o huida"] = {
304116,
},
["Piedra de afilar envenenada"] = {
304117,
},
["Perforadora mejorada"] = {
304118,
},
["Gocete"] = {
304119,
},
["Velocidad líquida"] = {
304120,
},
["Purga natural"] = {
304122,
},
["Equilibrar la naturaleza"] = {
304124,
},
["Medicina herbal"] = {
304126,
},
["Defensor de Pandaria"] = {
304134,
},
["Drustvar Dungeon On Path Failing Check"] = {
304138,
},
["Reposo de la Naturaleza"] = {
304139,
},
["Distintivo del cazador de magos"] = {
304146,
},
["Conversión de hechizos"] = {
304151,
},
["Vómito desesperado"] = {
304165,
},
["Marcar a MADRE"] = {
304181,
},
["Capón temible"] = {
304182,
},
["Púa Arcana"] = {
304186,
},
["Favor"] = {
304198,
},
["Agitación de tentáculo"] = {
304205,
304207,
304208,
304232,
304248,
},
["Aura condicional"] = {
304219,
305537,
309551,
309559,
315471,
315994,
315998,
317637,
317638,
328044,
329045,
333934,
338281,
341899,
342029,
342030,
},
["See Recap Cutscene [ DNT]"] = {
304220,
305210,
305364,
},
["Tomando un trago..."] = {
304223,
},
["Favor: nivel 1"] = {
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
["Realidad distorsionada"] = {
304241,
409044,
},
["Lanza tóxica"] = {
304245,
},
["Agarre inmortal"] = {
304247,
304325,
},
["Hambre profana"] = {
304249,
},
["Púas del Vacío"] = {
304251,
},
["Ojo atento de Colmillosauro"] = {
304252,
},
["Algas rejuvenecedoras"] = {
304259,
304261,
},
["Acabar con los vivos"] = {
304262,
304270,
304277,
},
["Susurros apaciguadores"] = {
304274,
},
["Corrupción en estampida"] = {
304282,
304285,
304334,
},
["Fijación de Thrall"] = {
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
["Mucosidad asquerosa"] = {
304297,
},
["Mostrar bastón"] = {
304299,
},
["Botas de placas de Combatiente asombroso"] = {
304307,
306086,
306087,
},
["Guanteletes de placas de Combatiente asombroso"] = {
304308,
306084,
306085,
},
["Teletransporte fuera del Templo del Dragón de Jade"] = {
304309,
},
["Intemporal"] = {
304311,
},
["Grebas de placas de Combatiente asombroso"] = {
304312,
306082,
306083,
},
["Escudo de Combatiente asombroso"] = {
304314,
306310,
306312,
},
["Guardarrenes de placas de Combatiente asombroso"] = {
304315,
306080,
306081,
},
["Guardabrazos de placas de Combatiente asombroso"] = {
304317,
306078,
306079,
},
["Alfanje de Combatiente asombroso"] = {
304318,
305852,
305853,
},
["Golpeacubiertas de Combatiente asombroso"] = {
304320,
305850,
305851,
},
["Hoja de hechizo de Combatiente asombroso"] = {
304322,
305848,
305849,
},
["Faca de Combatiente asombroso"] = {
304323,
305846,
305847,
},
["Arma de asta de Combatiente asombroso"] = {
304324,
305844,
305845,
},
["Canal de Vacío dirigido"] = {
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
["Arena calentada por el sol"] = {
304369,
},
["Sombraescama"] = {
304370,
},
["Símbolo de Gral"] = {
304372,
},
["Cubertería del Palacio Eterno"] = {
304373,
},
["Puntos de susurro 0 en objetivo"] = {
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
["Baño de fluidos"] = {
304388,
},
["Placeholder Cutscene Announce [DNT]"] = {
304393,
},
["Propiedad perdida"] = {
304394,
},
["Invocar compañero autómata"] = {
304395,
},
["Prohibido"] = {
304396,
},
["Sharas'dal"] = {
304397,
},
["Vómito de magma"] = {
304398,
304401,
304402,
404392,
404396,
},
["Teletransporte a Cerrotajo"] = {
304399,
305209,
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
["Pretora"] = {
304411,
},
["Botines de cuero de Combatiente asombroso"] = {
304412,
304413,
304414,
},
["Guanteletes de cuero de Combatiente asombroso"] = {
304415,
304416,
304417,
},
["Leotardos de cuero de Combatiente asombroso"] = {
304418,
304419,
304420,
},
["Guardarrenes de cuero de Combatiente asombroso"] = {
304421,
304422,
304423,
},
["Guardabrazos de cuero de Combatiente asombroso"] = {
304424,
304425,
304426,
},
["Botines de malla de Combatiente asombroso"] = {
304427,
304428,
304429,
},
["Guanteletes de malla de Combatiente asombroso"] = {
304430,
304431,
304432,
},
["Leotardos de malla de Combatiente asombroso"] = {
304433,
304434,
304435,
},
["Guardarrenes de malla de Combatiente asombroso"] = {
304436,
304437,
304438,
},
["Guardabrazos de malla de Combatiente asombroso"] = {
304439,
304440,
304441,
},
["Arco de Combatiente asombroso"] = {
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
["Vómito sombrío"] = {
304454,
304456,
304457,
},
["Vómito viscoso"] = {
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
["Caldera en ebullición"] = {
304474,
},
["Masa de almas"] = {
304477,
304478,
},
["Salpicadura burbujeante"] = {
304479,
},
["Afloramiento de algas"] = {
304481,
446430,
},
["Agotamiento Arcano"] = {
304482,
},
["Alga agarrada"] = {
304494,
304525,
304531,
304535,
},
["Potenciación de obsidiana"] = {
304495,
},
["Transformación de Janius"] = {
304497,
},
["Montando en grifo"] = {
304498,
},
["Pez que se revuelve"] = {
304502,
},
["Expositor de armas Zanj'ir"] = {
304504,
},
["Señal de aviso Shirakess"] = {
304505,
},
["Cenagal del Fin"] = {
304510,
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
["Visual de Luz purgadora 1"] = {
304521,
},
["Caragarrote está cerca"] = {
304522,
},
["Invocar a Caragarrote"] = {
304524,
305960,
312504,
},
["Invocar al lord chambelán"] = {
304527,
},
["El lord chambelán está cerca"] = {
304528,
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
["Restauración de cordura"] = {
304557,
},
["Luz purgadora cercana"] = {
304558,
},
["Guantes de tejido marino inquietantes"] = {
304559,
},
["Guantes de tejido marino enloquecedores"] = {
304560,
},
["Guantes de tejido marino sobrenaturales"] = {
304561,
},
["Calzones de tejido marino inquietantes"] = {
304562,
},
["Calzones de tejido marino enloquecedores"] = {
304563,
},
["Calzones de tejido marino sobrenaturales"] = {
304564,
},
["Capa de satén de Combatiente asombroso"] = {
304565,
304566,
304567,
},
["Botas de satén de Combatiente asombroso"] = {
304568,
304569,
304570,
},
["Mitones de satén de Combatiente asombroso"] = {
304571,
304572,
304573,
},
["Pantalones de satén de Combatiente asombroso"] = {
304574,
304575,
304576,
},
["Cinturón de satén de Combatiente asombroso"] = {
304577,
304578,
304579,
},
["Brazales de satén de Combatiente asombroso"] = {
304580,
304581,
304582,
},
["Montar en carruaje de Refugioscuro"] = {
304590,
304592,
304977,
304978,
347864,
},
["Intercambiar botín"] = {
304596,
304597,
304598,
},
["Maldición de las mareas"] = {
304603,
304604,
304605,
304606,
},
["Baliza titánica"] = {
304610,
304622,
304670,
305470,
},
["Maldición de las mareas: descomposición"] = {
304611,
},
["Maldición de las mareas: presión"] = {
304612,
},
["[desguazado] Nexo oscuro"] = {
304613,
304625,
},
["Maldición de las mareas: agua oscura"] = {
304614,
304619,
},
["Farola marina Sondaluz"] = {
304620,
},
["Repeler a un lugar seguro"] = {
304626,
},
["Disciplina Hojamarea"] = {
304627,
304628,
},
["Cazador de las profundidades"] = {
304637,
},
["Usar elevador: Nivel 5"] = {
304641,
},
["Llave del elevador: Nivel 10"] = {
304642,
},
["Llave del elevador: Nivel 15"] = {
304643,
},
["Llave del elevador: Nivel 20"] = {
304644,
},
["Caparazón espinabrillante"] = {
304660,
},
["Envoltura de barro"] = {
304661,
304662,
},
["Baba de lodo"] = {
304663,
},
["Resbalón de baba"] = {
304664,
},
["Escudo de escamavoltio"] = {
304665,
304666,
},
["Aliento de escamavoltio"] = {
304667,
},
["Guardia de mareas"] = {
304668,
},
["Primera página del diario"] = {
304669,
304674,
},
["Tótem de mar"] = {
304672,
},
["Tótem de tormenta marina"] = {
304675,
},
["Retirar páginas de diario"] = {
304677,
304695,
},
["Invocar bocadragón"] = {
304685,
304687,
304688,
304689,
304690,
361078,
},
["Visual de magia de sangre"] = {
304686,
},
["Segunda página del diario"] = {
304691,
},
["Glándula odorífera de bocadragón"] = {
304692,
},
["Primera y segunda páginas del diario"] = {
304694,
},
["Aleta alfa"] = {
304696,
},
["Golpe de caracola"] = {
304697,
304698,
},
["Perla del abismo"] = {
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
["Primera, segunda y tercera páginas del diario"] = {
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
["Gotita de marea"] = {
304715,
304716,
305271,
305286,
},
["Iridiscencia brillante"] = {
304717,
},
["Deslizarse entre dimensiones"] = {
304723,
},
["Velocidad sangrante"] = {
304732,
},
["Entereza espiritual"] = {
304734,
},
["Hoja diezmante"] = {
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
["Veneno para cazar ilegal"] = {
304741,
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
["Escoria"] = {
304765,
351589,
351591,
351603,
},
["Cazador-asesino en camino a la sección de basura"] = {
304773,
},
["See Gates of Orgrimmar Cutscene [ DNT]"] = {
304776,
305254,
305790,
},
["Figurilla de gato cristalina"] = {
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
["Desfibrilación craneal de urgencia"] = {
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
["Porquería radioactiva"] = {
304826,
},
["Tidente de Escarcha"] = {
304827,
},
["Lanzamiento fisible"] = {
304830,
304832,
304834,
},
["Kill Credit: Blackwing Descent Reached"] = {
304836,
},
["Forzar reacción 2"] = {
304837,
},
["Emisión de neutrones"] = {
304838,
304839,
},
["Machaque de tridente"] = {
304842,
},
["Procedimientos de vivificación"] = {
304844,
},
["Estribos de rata de Las Fauces"] = {
304845,
},
["Procedimientos purificadores"] = {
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
["Trixie grita a los jugadores"] = {
304868,
},
["Escena final de Azshara"] = {
304869,
},
["Inversión: Bebedor de sangre"] = {
304873,
},
["Inversión: Ahogamiento"] = {
304876,
},
["Inversión: Aterrorizado"] = {
304878,
},
["Inversión: Miedo a la muerte"] = {
304881,
},
["Inversión: Pie pesado"] = {
304883,
},
["Inversión: Desincronizado"] = {
304884,
311314,
},
["Inversión: Desconfiado"] = {
304885,
},
["Inversión: Confundido"] = {
304891,
},
["Inversión: Ilusión óptica"] = {
304893,
},
["Inversión: Huida de la mente débil"] = {
304894,
},
["Radiancia de Azshara"] = {
304895,
},
["Inversión: Expuesto"] = {
304896,
},
["Inversión: Murmullo incontrolable"] = {
304897,
},
["Celda de ánima voraz"] = {
304898,
304899,
},
["Expedición con éxito"] = {
304901,
},
["Limosna bentónica"] = {
304904,
},
["Arnés de can almamuerta"] = {
304912,
304914,
304917,
343635,
},
["Arnés de buscador de Las Fauces"] = {
304915,
304916,
304918,
343632,
},
["Ecos de Mardivas"] = {
304927,
},
["Alientos finales"] = {
304931,
},
["Eliminar escombros"] = {
304935,
320425,
320426,
},
["Aparición de tormento"] = {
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
["Desgarrón de las Sombras"] = {
304946,
},
["Golpe en caída"] = {
304948,
304949,
356814,
358871,
},
["Honor Him Ping [ DNT]"] = {
304955,
},
["¡Cumple con tu parte!"] = {
304959,
305601,
},
["Reúne los requisitos para las recompensas"] = {
304966,
},
["Armamento caído"] = {
304970,
335945,
337880,
337881,
355695,
355696,
},
["Estrago divino"] = {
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
["Reemplazar"] = {
304972,
},
["Aullidos del Vacío"] = {
304975,
304976,
319643,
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
["Iniciar Bienvenidos a Revendreth"] = {
304991,
},
["Sortija de quemaduras profundas"] = {
304992,
},
["Quemaduras profundas"] = {
304993,
},
["Desgajador de Escarcha"] = {
304996,
304997,
305119,
},
["Peridoto de ciclo tormentoso"] = {
304998,
305000,
},
["Llevar un jarrón"] = {
305001,
},
["Iris ensombrecido"] = {
305002,
305003,
},
["Palabras de gloria incomprensible"] = {
305004,
},
["Gloria incomprensible"] = {
305005,
},
["Pergamino de Elchaver"] = {
305006,
305007,
},
["Golpe de hematoma"] = {
305008,
321928,
},
["Hematoma"] = {
305009,
},
["Bendición de la reina"] = {
305010,
},
["Influencia de N'Zoth"] = {
305023,
},
["Cuernoatroz de la Mano de Plata"] = {
305032,
},
["Dedo de furia congelada"] = {
305042,
305043,
308194,
},
["Polvo de relámpagos"] = {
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
["Moscaluz vigilante"] = {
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
["Megaguante de Yel'Shir"] = {
305054,
305055,
305060,
},
["Visión kyriana"] = {
305056,
},
["Llamada del Cuidador"] = {
305057,
},
["Tañer"] = {
305058,
305059,
305062,
305063,
305064,
305065,
356500,
356502,
356504,
},
["Montar en jabalí gigante"] = {
305068,
321670,
},
["Cargar: Transportador ultraseguro: Mecandria"] = {
305072,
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
["La piedra del pecado"] = {
305096,
},
["Curiosidades de Nazjatar"] = {
305101,
},
["Estatua de Denathrius"] = {
305104,
},
["Subir volando"] = {
305110,
},
["Estabilizador mental sincronizado"] = {
305111,
305118,
318307,
472166,
},
["Coger masa"] = {
305114,
305701,
},
["Unión"] = {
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
["Transfi-mogu-rador"] = {
305123,
},
["Lanza de Sombras"] = {
305136,
},
["Caparazón endurecido con azerita"] = {
305141,
},
["Claridad portátil"] = {
305146,
},
["Munición del Shadopan"] = {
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
["Copiar"] = {
305156,
305158,
352399,
},
["Carrera de la diversión"] = {
305157,
305173,
305175,
},
["Cargar: Granada de chatarra"] = {
305160,
},
["Excavador"] = {
305162,
428572,
429842,
459681,
459682,
},
["Bastón intuitivo de Combatiente asombroso"] = {
305168,
305170,
305171,
},
["Pericia en labores experimentales"] = {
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
["Locura: Ver visiones"] = {
305189,
},
["Omitir lección de amigo"] = {
305199,
},
["Montar en la cometa de Chen"] = {
305206,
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
["Campana de la Humildad"] = {
305228,
305357,
},
["Dracoleón a Orgrimmar"] = {
305234,
},
["Placeholder Clientscene Announce [DNT]"] = {
305255,
},
["Cúpula de protección"] = {
305259,
},
["Autoridad del celador"] = {
305266,
305309,
},
["Jaula de almas afanada"] = {
305269,
},
["Vial de potencial perdido"] = {
305273,
},
["Armamento oscuro"] = {
305274,
305276,
},
["Asesinato bentónico"] = {
305275,
},
["Cenizas tragallamas"] = {
305277,
},
["Talismán de alacristal"] = {
305282,
305284,
356920,
356921,
},
["Sacatuétanos"] = {
305287,
},
["Guarda esquelético"] = {
305288,
305289,
308198,
},
["Concordia del prisionero"] = {
305293,
305295,
},
["Despojarse del orgullo"] = {
305294,
},
["Volver a la humildad"] = {
305300,
306368,
},
["Lanzallamas del Shadopan"] = {
305301,
},
["Recoger alma"] = {
305306,
305311,
305312,
},
["Bolso de especulador"] = {
305308,
331668,
331669,
331670,
331671,
},
["Teletransporte seguro de barco"] = {
305310,
},
["Viajar a Villaescoria"] = {
305325,
306977,
},
["Mardivas"] = {
305333,
305370,
},
["Engendrar Vacío"] = {
305344,
},
["Tridente de veneno"] = {
305349,
},
["Labrar piedra"] = {
305363,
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
["Blindaje eliminado"] = {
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
["Montar en caballito de mar"] = {
305400,
305402,
},
["Aún no se puede volar"] = {
305407,
},
["Eitrigg Defeated Credit [DNT]"] = {
305426,
},
["Disparo de cañón mogu"] = {
305437,
305440,
305444,
},
["Criatura - Fijar maná a 10%"] = {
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
["Ojos espeluznantes"] = {
305457,
305459,
305461,
305495,
},
["Ojo espeluznante"] = {
305463,
},
["Marcar al Chambelán"] = {
305466,
},
["Resplandor azul de jardín"] = {
305467,
},
["A bordo de la cometa de Chen"] = {
305468,
},
["Moneda flotante"] = {
305482,
},
["Marcar conejos de fuego"] = {
305486,
},
["Reclutar a Varlassen"] = {
305487,
},
["Ocupante de criadero"] = {
305491,
},
["Mantener guardián: la Acechamiedos"] = {
305492,
305493,
},
["Invocar a Eitrigg/Orco capturado"] = {
305502,
},
["Speak with Eitrigg Credit and Defect! [DNT]"] = {
305505,
},
["Investigando..."] = {
305512,
305516,
305667,
310140,
463465,
},
["Liberar yak"] = {
305519,
},
["Detener rastreo de alma"] = {
305527,
},
["Speak with Genn Credit [DNT]"] = {
305530,
},
["Cambiar al asiento 1"] = {
305533,
},
["Recoger toneles de Cerveza de Trueno"] = {
305535,
306544,
},
["Recoger barril"] = {
305542,
},
["Desaparición de fase"] = {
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
["Invocar yak: Cerveza de Trueno"] = {
305547,
},
["Desaparición de Exploramática"] = {
305548,
},
["Efectos de Azshara"] = {
305550,
},
["Conversación de aparición de jefe de tonques de combate"] = {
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
["Barriles en yak"] = {
305565,
305581,
305582,
305583,
305593,
305594,
305595,
305767,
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
["Campo de ritual"] = {
305575,
314297,
1307919,
},
["Escoger portal de orbe"] = {
305577,
},
["Invocar orbe del Vacío"] = {
305579,
312603,
},
["Crear flor de viuda"] = {
305580,
},
["Recoger toneles de Pócima Errante"] = {
305586,
306551,
},
["Recoger toneles de Brisa Dorada"] = {
305588,
306639,
},
["Invocar yak: Pócima Errante"] = {
305590,
},
["Invocar yak: Brisa Dorada"] = {
305591,
},
["Mecazancudo de Mecandria"] = {
305592,
},
["Viajar a La Costa Salvaje"] = {
305598,
},
["Golpe de cierre"] = {
305600,
},
["Escoger portal de meta"] = {
305605,
},
["Escondiéndose"] = {
305606,
399745,
453373,
461865,
466199,
},
["¡Gooooooooooooooooool!"] = {
305607,
},
["Piloto de girocóptero - Macho 01"] = {
305608,
},
["Diseminación necrótica"] = {
305622,
},
["Levitar semilla"] = {
305623,
},
["Manifestación de la oscuridad"] = {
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
["Desaparición de la almirante Garrick"] = {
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
["Aviso de Tarragrue A"] = {
305673,
},
["Égida oscura"] = {
305675,
},
["Aviso de Tarragrue B"] = {
305677,
},
["Aviso de Tarragrue C"] = {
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
["Flecha arriba"] = {
305691,
},
["Visita de las piedras del pecado 001"] = {
305695,
},
["Limpieza de visita de las piedras del pecado"] = {
305696,
305704,
},
["Visita de las piedras del pecado 002"] = {
305700,
},
["Trigger Eitrigg go stand captive [ DNT]"] = {
305702,
},
["Visita de las piedras del pecado 003"] = {
305705,
},
["Visita de las piedras del pecado 004"] = {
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
["Cambio de tamaño"] = {
305716,
313269,
325345,
325346,
},
["Impacto del cambiatamaños"] = {
305721,
305724,
305742,
},
["Fragmentación de obsidiana"] = {
305722,
314909,
314911,
315098,
},
["Activar Corriente de escarcha"] = {
305728,
},
["Activar Corriente de llamas"] = {
305733,
},
["Ataque automático"] = {
305741,
305747,
305751,
305755,
305758,
308612,
419591,
463303,
},
["Aviso de seguimiento de IA robot"] = {
305743,
306160,
307245,
413569,
422131,
422354,
422355,
422356,
422357,
422358,
422359,
422360,
422361,
422362,
423677,
423678,
423679,
424126,
424127,
424129,
424130,
424131,
424133,
424134,
424135,
424533,
424561,
427219,
427220,
427221,
427257,
427562,
429401,
433117,
447082,
454720,
460984,
463694,
1232482,
1241150,
1243920,
1243927,
1244327,
1249713,
1268838,
},
["Orientación"] = {
305745,
305746,
305748,
},
["Jabalina de justicia"] = {
305752,
},
["Llevando jabalina"] = {
305753,
},
["Sin piedad"] = {
305759,
350223,
442612,
442613,
444771,
472660,
},
["Mirada del Carcelero"] = {
305760,
315525,
334745,
336355,
347216,
348254,
348782,
348783,
351068,
},
["Crear antorcha de vigilia"] = {
305761,
},
["Loyalist Override Aura [DNT]"] = {
305763,
},
["Crear estrella mortal"] = {
305764,
},
["Unidad de carga de salto"] = {
305768,
},
["Está cerca del borde del puente"] = {
305770,
},
["Ambición"] = {
305772,
},
["Test Sound Frostbolt [DNT]"] = {
305783,
},
["Humeante"] = {
305788,
436634,
},
["Montar en yak"] = {
305789,
305928,
306306,
},
["Botas de cuero pulido enloquecedoras"] = {
305795,
},
["Botas de cuero pulido inquietantes"] = {
305796,
},
["Leotardos de cuero pulido enloquecedores"] = {
305798,
},
["Leotardos de cuero pulido sobrenaturales"] = {
305799,
},
["Grebas de riscoescama inquietantes"] = {
305800,
},
["Botas de riscoescama sobrenaturales"] = {
305801,
},
["Botas de riscoescama enloquecedoras"] = {
305802,
},
["Botas de riscoescama inquietantes"] = {
305803,
},
["Leotardos de cuero pulido inquietantes"] = {
305804,
},
["Botas de cuero pulido sobrenaturales"] = {
305805,
},
["Grebas de riscoescama enloquecedoras"] = {
305806,
},
["Grebas de riscoescama sobrenaturales"] = {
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
["Lanzamiento inverso al sur"] = {
305813,
},
["A lomos del yak"] = {
305819,
305927,
},
["Cancelar montar en yak"] = {
305821,
305906,
305929,
306173,
},
["Custodiador de muerte necrótico"] = {
305824,
305825,
305828,
305829,
305854,
306200,
},
["Faja de osmenita sobrenatural"] = {
305838,
},
["Faja de osmenita enloquecedora"] = {
305839,
},
["Faja de osmenita inquietante"] = {
305840,
},
["Musleras de osmenita sobrenaturales"] = {
305841,
},
["Musleras de osmenita enloquecedoras"] = {
305842,
},
["Musleras de osmenita inquietantes"] = {
305843,
},
["Destructor de tormentacero de Combatiente asombroso"] = {
305858,
305859,
305860,
},
["Descombobulador de Combatiente asombroso"] = {
305861,
305862,
305863,
},
["[DNT] Floating Journal"] = {
305865,
},
["Zarpazo de panal"] = {
305867,
},
["Estatua visual"] = {
305871,
},
["Fluido visceral"] = {
305872,
305875,
305892,
},
["Controlar ubicación - Eliminación lenta"] = {
305876,
},
["Pelaje meloso"] = {
305877,
},
["Bloqueo Arcano"] = {
305885,
370678,
1293530,
},
["Lanzamiento inverso de montar en asiento 7"] = {
305895,
319663,
},
["Invocar a Drog"] = {
305899,
},
["Los dragadores están cerca"] = {
305903,
},
["Apretar puntos"] = {
305904,
},
["Pisotón de Echelon"] = {
305914,
},
["Piedra del pecado"] = {
305924,
},
["Lanzamiento inverso: Aura de montar"] = {
305925,
},
["Adecuada eliminación a alta temperatura"] = {
305935,
},
["Cetro hechicero de Combatiente asombroso"] = {
305936,
305937,
305938,
},
["Gafas entrelazadas supremas"] = {
305940,
},
["Gafas entrelazadas superiores"] = {
305941,
},
["Gafas entrelazadas A-N0M-A-L1A"] = {
305942,
},
["Lentes sintéticas supremas"] = {
305943,
},
["Lentes sintéticas superiores"] = {
305944,
},
["Lentes sintéticas A-N0M-A-L1A"] = {
305945,
},
["Óptica ortogonal suprema"] = {
305946,
},
["Óptica ortogonal superior"] = {
305947,
},
["Óptica ortogonal A-N0M-A-L1A"] = {
305948,
},
["Lentes bifocales biónicas supremas"] = {
305949,
},
["Lentes bifocales biónicas superiores"] = {
305950,
},
["Lentes bifocales biónicas A-N0M-A-L1A"] = {
305951,
},
["Vasija con grabados de Combatiente asombroso"] = {
305952,
305953,
305954,
},
["Marcar a Chen para montar en yak"] = {
305955,
},
["Marcar a Li Li para montar en yak"] = {
305956,
},
["Ordena a las invocaciones que monten."] = {
305957,
},
["Invocar a Rendle"] = {
305962,
318642,
},
["Lanzar cerveza"] = {
305963,
469694,
469695,
},
["Machacar con cerveza"] = {
305964,
306599,
},
["¡Espacio aéreo protegido!"] = {
305969,
},
["Autorización de vuelo"] = {
305970,
},
["Imagen reflejada de objetivo de escucha"] = {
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
["Limpieza de los dragadores están cerca"] = {
305979,
},
["Anillo de ojo de leviatán incomparable"] = {
305980,
},
["Anillo de ojo de leviatán despierto"] = {
305981,
},
["Anillo de ojo de leviatán desatado"] = {
305982,
},
["Marcar dragadores"] = {
305983,
},
["Reprimenda de la Acusadora"] = {
305987,
305988,
},
["Visual de objetivo de escucha"] = {
305990,
},
["Piedra de alquimista incomparable"] = {
305992,
},
["Piedra de alquimista despierta"] = {
305993,
},
["Piedra de alquimista desatada"] = {
305994,
},
["Escuchando"] = {
306000,
374669,
374953,
375008,
},
["Marcar: Acechamiedos honrados"] = {
306006,
},
["Escupir miel"] = {
306028,
},
["Leer piedra del pecado"] = {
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
["Deuda impagada"] = {
306077,
},
["Materiales de destrucción"] = {
306091,
},
["Invocar vita"] = {
306092,
},
["Visuales de tormento"] = {
306093,
},
["Atracción inevitable"] = {
306106,
},
["Mutación infecciosa"] = {
306121,
306775,
},
["Efecto de misión luctuosa"] = {
306124,
},
["Escoltar a aspirante"] = {
306130,
},
["Armadura personal X-52"] = {
306131,
307174,
313293,
313300,
313421,
313633,
313728,
},
["[DNT] Hauling"] = {
306144,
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
["Reunión con Denathrius"] = {
306159,
315617,
},
["Luz reanimadora"] = {
306161,
},
["Rayo de reanimación"] = {
306162,
},
["Montando en dracoleón"] = {
306164,
},
["Extraer Vacío"] = {
306168,
},
["Invocar Vacío"] = {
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
["Aullar de dolor"] = {
306199,
},
["Azote de los orgullosos"] = {
306210,
306213,
307352,
},
["Teletransporte de cofre de bonus"] = {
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
["Volver a la vida"] = {
306218,
306232,
306237,
306244,
341279,
},
["Locura: Fallo crítico"] = {
306220,
},
["Entrada en las Tierras Sombrías"] = {
306223,
306233,
306238,
306245,
341278,
},
["Conversación de introducción de Wrathion"] = {
306227,
},
["Locura: Pies agostados"] = {
306241,
},
["Cerca del inquisidor Sorin"] = {
306252,
},
["Cerca del inquisidor Petre"] = {
306253,
},
["Cerca de la inquisidora Otilia"] = {
306254,
},
["Pies agostados"] = {
306255,
306275,
313963,
315385,
},
["El Chambelán carga hacia la catedral"] = {
306262,
},
["El lord chambelán volando veloz"] = {
306267,
},
["Controlar ubicación - Aparición de jefe"] = {
306274,
},
["Sacudida de polen"] = {
306277,
306278,
},
["Exposición a la inestabilidad"] = {
306279,
},
["Teletransporte a la acusadora volando en la catedral"] = {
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
["Cancelar evacuación"] = {
306297,
},
["Cancelar Alteración de fase"] = {
306302,
},
["Ritual de la acusadora"] = {
306303,
},
["Orbe de animateria"] = {
306316,
306318,
320582,
},
["Saeta de poder"] = {
306317,
308959,
308961,
309415,
319682,
327940,
331526,
345389,
345626,
345896,
},
["Marcar: Maestro de caza Puñoazote"] = {
306320,
},
["Veneno de ctenízida"] = {
306321,
},
["Escoltar a la acusadora"] = {
306329,
306330,
},
["Visuales de trampa de Devorapecados"] = {
306335,
},
["Invocar activador de área"] = {
306345,
307889,
},
["Extracción de ánima"] = {
306346,
313816,
321250,
321254,
323368,
},
["Cancelar: Escoltar a la acusadora"] = {
306367,
},
["Invocar a animado descerebrado"] = {
306369,
},
["Locura: Corto de vista"] = {
306370,
},
["Infusión de animateria"] = {
306373,
306416,
306490,
306492,
},
["Corto de vista"] = {
306375,
309895,
309896,
309897,
309898,
},
["Acusadora entregada"] = {
306376,
},
["Cancelar: Visuales de trampa de la acusadora"] = {
306379,
},
["Fin de animateria"] = {
306382,
},
["Marcar pedestal ambiental"] = {
306385,
},
["Magia consumida"] = {
306386,
306387,
},
["Velocidad de la luz"] = {
306396,
},
["Invocar a animado iracundo"] = {
306401,
},
["Locura: Desincronizado"] = {
306413,
},
["En evidencia"] = {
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
319816,
},
["Abierta"] = {
306420,
},
["Gruñidor Lobo Gélido"] = {
306421,
},
["Invocar a animado desorientado"] = {
306422,
306518,
306561,
},
["Hiena de caravana"] = {
306423,
},
["Caramelo etéreo"] = {
306426,
},
["Nuevo nombre de animateria"] = {
306437,
},
["Guiar a los perdidos"] = {
306439,
306460,
306461,
306462,
},
["Lanzamiento de colmena"] = {
306445,
},
["Manto umbrío"] = {
306447,
306448,
},
["Miembro de la curia de Bastión"] = {
306451,
},
["¡ABEJAAAAS!"] = {
306459,
306463,
306467,
309571,
},
["Elixir jeringador"] = {
306464,
306468,
306472,
},
["Portador de la marra bendita"] = {
306469,
},
["Runa vantus: Wrathion, el Emperador Negro"] = {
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
["Runa vantus: La mente colmena"] = {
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
["Runa vantus: Ny'alotha, Ciudad del Despertar"] = {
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
["Restricción de zona de obelisco ritual"] = {
306493,
},
["Invocar obelisco ritual"] = {
306495,
},
["Bofetón pegajoso"] = {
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
["Bebida deliciosa"] = {
306525,
},
["Llamada del alfa"] = {
306527,
},
["Liberar a Mobi"] = {
306528,
},
["Locura: Sombras inquietantes"] = {
306531,
},
["Sombras inquietantes"] = {
306532,
306545,
310173,
1279355,
},
["Embate espectral"] = {
306533,
306536,
306538,
445016,
},
["Descarga sombría"] = {
306534,
306537,
},
["Forzar a objetivo actual a montar sobre mí"] = {
306535,
328327,
},
["Pie pegajoso"] = {
306539,
},
["Marcar a Mobi"] = {
306540,
306549,
306554,
},
["Bendición kyriana"] = {
306563,
306565,
},
["Pago de Maldraxxus"] = {
306571,
306572,
},
["Ofrenda de Ardenweald"] = {
306573,
306574,
},
["Gratitud de venthyr"] = {
306575,
306577,
},
["Cancelar Invocar yak"] = {
306580,
},
["Haz de portal del Vacío"] = {
306582,
},
["Pie pesado"] = {
306583,
},
["Espada a la espalda"] = {
306590,
},
["Bolsa ensangrentada"] = {
306591,
},
["Bolsa del obsequio de la Naturaleza"] = {
306592,
},
["Monedero de venthyr"] = {
306593,
},
["Ofrenda de almas"] = {
306594,
342027,
},
["Borrado de alma"] = {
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
["Raíces del árbol de los sueños"] = {
306615,
306623,
},
["Anillo de caos"] = {
306617,
306618,
306646,
},
["Cilicio de Denathrius"] = {
306625,
},
["Llevando baba mefítica"] = {
306630,
},
["Escudo de serenidad"] = {
306633,
},
["Acumular ira"] = {
306635,
},
["Llevando aceite viscoso"] = {
306636,
},
["Ráfaga de Vacío inestable"] = {
306637,
},
["Poza de mezclado"] = {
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
["Caída furiosa"] = {
306642,
306644,
},
["Charco del Vacío"] = {
306643,
1235206,
},
["Lanzar baba mefítica"] = {
306648,
},
["Pantera agazapada"] = {
306652,
306672,
},
["Lanzar baba miscible"] = {
306657,
},
["Lanzar aceite viscoso"] = {
306659,
},
["Emanación de almas"] = {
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
["Interacción con el orbe del Vacío"] = {
306663,
},
["Reflejo - Futuro"] = {
306675,
},
["Reflejo - Pasado"] = {
306676,
},
["Ataque umbrío"] = {
306680,
},
["Sirvientes caídos: Vez'okk el Lóbrego"] = {
306685,
},
["Reflejo - Imagen"] = {
306686,
306698,
307565,
},
["8.2 Nazjatar - World Boss - Bonus Roll Prompt"] = {
306687,
},
["¡Al máximo!"] = {
306690,
},
["Miasma viviente"] = {
306692,
},
["Valle de pureza"] = {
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
["Baba mefítica"] = {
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
["Cuerno de Ébano sanado"] = {
306725,
},
["Cancelar Cuerno de Ébano sanado"] = {
306727,
},
["Potenciación de la vita"] = {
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
320817,
},
["Aliento pastoso"] = {
306736,
},
["Montar en la araña"] = {
306745,
},
["Diezmado"] = {
306746,
309860,
365423,
},
["Bajar de la araña"] = {
306747,
313121,
},
["Brillo de filo"] = {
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
["Crear marra"] = {
306762,
},
["Aliento de forja"] = {
306770,
},
["Guadaña de almas"] = {
306771,
327967,
333722,
343593,
343597,
343599,
343601,
343603,
},
["Guadaña enorme"] = {
306772,
},
["Corrupción en podredumbre"] = {
306776,
},
["De la llama"] = {
306778,
},
["Aura de combate"] = {
306787,
306839,
},
["Resultados inesperados"] = {
306791,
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
["Talk [DNT]"] = {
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
["SAPZ"] = {
306808,
},
["Caldera de esqueletos"] = {
306810,
},
["Llevar vial"] = {
306812,
},
["[UNUSED]Zapper Disintegration"] = {
306816,
},
["Golpe anulador"] = {
306819,
1251682,
},
["Conversación de la acusadora"] = {
306826,
},
["Decreto elisio"] = {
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
["Cancelar: Conversación de la acusadora"] = {
306832,
},
["Inicio de evento de combate"] = {
306835,
},
["Agresividad temeraria"] = {
306844,
},
["[DNT] Pacify - Silence"] = {
306846,
},
["Concentrated Flame Cooldown (DNT)"] = {
306848,
},
["Llamar a acechador crepitante"] = {
306865,
},
["Llamar a cazador del Vacío"] = {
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
["Golpe de condensación"] = {
306870,
},
["Ráfaga electrostática"] = {
306875,
308864,
},
["Colapso oscuro"] = {
306876,
361463,
1281123,
1281131,
1281194,
},
["Regalo del Vacío"] = {
306878,
306981,
306983,
306996,
307715,
307723,
310833,
1272847,
},
["Salto de babosa"] = {
306879,
335128,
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
324167,
327658,
335856,
335859,
340701,
353988,
354230,
},
["An Abyssal Opportunity - Quest Aura (DNT)"] = {
306906,
},
["Sombras almamuerta"] = {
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
["Anular color de barra de energía (umbría)"] = {
306943,
},
["Anular color de barra de energía (burbujeante)"] = {
306944,
},
["Anular color de barra de energía (entrópica)"] = {
306945,
},
["Flema debilitante"] = {
306946,
306952,
306953,
307350,
307351,
307358,
307408,
},
["Fin de la fase B"] = {
306947,
},
["Locura: Delirios oscuros"] = {
306954,
306955,
306960,
319653,
},
["Corrompido recientemente"] = {
306968,
},
["Regalo del Vacío (registro de vehículo de jugador)"] = {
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
["Regalo del Vacío (mantener registros de vehículo de jugador)"] = {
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
["Humo y espejos"] = {
306995,
307051,
},
["Fase B de recarga de energía"] = {
306998,
},
["Mirada perceptiva"] = {
307001,
352172,
},
["Infiltrar"] = {
307002,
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
["Potenciar Ashjra'kamas"] = {
307026,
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
["Invocar cultor fanático"] = {
307034,
},
["Canyon Army Client Scene Aura Cancel"] = {
307036,
},
["Invocar cultor siniestro"] = {
307038,
},
["Invocar cultor vinculado"] = {
307039,
},
["Invocar cultor de voluntad de hierro"] = {
307040,
},
["Antígeno adaptable"] = {
307042,
},
["Anticuerpo de pesadilla"] = {
307044,
},
["Masa regenerativa"] = {
307058,
},
["Bubón micelial"] = {
307059,
307060,
307061,
307062,
},
["Génesis de quistes"] = {
307063,
307064,
307826,
313118,
313119,
},
["Invocar acechapiedras"] = {
307069,
},
["Síntesis"] = {
307071,
307079,
307080,
311018,
317423,
},
["Poder de los elegidos"] = {
307075,
307116,
307141,
316009,
316745,
},
["Corcho"] = {
307078,
},
["Mutiladora terrorífica"] = {
307082,
307084,
},
["Caldera eterna"] = {
307087,
307150,
307151,
307153,
307154,
307157,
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
["Despertar acechapiedras"] = {
307099,
307226,
},
["Antídoto espiritual"] = {
307100,
307165,
},
["Frasco de poder espectral"] = {
307101,
307185,
},
["Frasco de aguante espectral"] = {
307103,
307187,
},
["Faltriquera de alquimista"] = {
307105,
},
["Acechapiedras controlado"] = {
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
["Antorcha de vigilia molida"] = {
307121,
},
["Flor de viuda molida"] = {
307122,
},
["Raizmédula molida"] = {
307123,
},
["Gloria creciente molida"] = {
307124,
},
["Sombranoche molida"] = {
307125,
},
["Tentáculo cubierto de bubones"] = {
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
["Descubrir los secretos de N'Zoth"] = {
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
["Lingote de terror sombrío"] = {
307142,
307611,
},
["Piedra sombría"] = {
307143,
},
["Piedras a menas"] = {
307144,
},
["Transmutar 9.0: 04"] = {
307145,
},
["Transmutar 9.0: 05"] = {
307146,
},
["Transmutar 9.0: 06"] = {
307147,
},
["Transmutar 9.0: 07"] = {
307148,
},
["Transmutar 9.0: 08"] = {
307149,
},
["Frasco eterno"] = {
307166,
},
["Jaula mental"] = {
307169,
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
373765,
},
["Palpo aterrador"] = {
307180,
},
["Flor preciosa"] = {
307181,
},
["Torre del Carcelero: Teletransporte a nivel 5"] = {
307184,
},
["Torre del Carcelero: Teletransporte a nivel 10"] = {
307188,
},
["Torre del Carcelero: Teletransporte a nivel 15"] = {
307190,
},
["Torre del Carcelero: Teletransporte a nivel 20"] = {
307191,
},
["Poción de visión de las Sombras"] = {
307196,
},
["Poción de perdón de la Enjuiciadora"] = {
307198,
},
["Piedra de alquimia espiritual"] = {
307200,
},
["Control de la mente colmena de Ka'zir"] = {
307201,
315889,
},
["Activador de fallo de la mente colmena"] = {
307204,
},
["Diezmador Crepuscular"] = {
307206,
307212,
307218,
307250,
310225,
310237,
310238,
315762,
},
["Fallo de cancelación de propagación de jefes"] = {
307210,
},
["Control de la mente colmena de Tek'ris"] = {
307213,
315884,
},
["Muñeco de prevención de fallo de acumulación de jefes"] = {
307215,
},
["Resonancia psiónica"] = {
307217,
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
["Rostro de sombra sepulcral"] = {
307238,
316559,
},
["Despedida completada"] = {
307239,
},
["Arrebato pastoso"] = {
307240,
311849,
},
["Desertor de Nazjatar"] = {
307241,
},
["Desertor de Nazjatar - Rastreador de fragmento"] = {
307242,
},
["Rastreador de estado del mundo"] = {
307244,
309017,
},
["Barril de éter"] = {
307252,
},
["Drenaje de cordura"] = {
307255,
},
["Saltajunglas de explorador"] = {
307256,
},
["Locura: Sanguinario"] = {
307257,
311344,
},
["Corredunas de explorador"] = {
307263,
},
["Rikki"] = {
307264,
},
["Hemorragia horripilante"] = {
307270,
307290,
307293,
307299,
307306,
316866,
},
["Alma torturada encadenada"] = {
307272,
},
["Ojo crispado"] = {
307273,
},
["Ojo acechador"] = {
307276,
1315275,
307301,
},
["Controlando Minabot 5000"] = {
307286,
},
["Invertir lanzamiento de hechizo simulado (objetivo actual)"] = {
307288,
},
["Establecer conexión"] = {
307294,
},
["Recoger a Cabeza Pétrea y lanzar al exterior (lanzamiento inverso)"] = {
307295,
},
["Recoger a Cabeza Pétrea y lanzar al exterior"] = {
307296,
},
["Calia visible"] = {
307298,
},
["Extracción de ojo completada"] = {
307300,
},
["Evento de forestal"] = {
307302,
},
["Descarga de condensación"] = {
307303,
310121,
},
["Permanent Feign Death [DNT]"] = {
307309,
},
["Atravesar la red"] = {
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
["Recoger a Cabeza Pétrea (lanzamiento inverso)"] = {
307321,
},
["Recoger a Cabeza Pétrea y lanzar al interior (lanzamiento inverso)"] = {
307322,
307341,
},
["Recoger a Cabeza Pétrea y lanzar al interior"] = {
307323,
307346,
},
["Recoger a Cabeza Pétrea y sostener (lanzamiento inverso)"] = {
307324,
},
["Recoger a Cabeza Pétrea y sostener"] = {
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
["Nexo de almas: Nadjia la Hojaniebla"] = {
307337,
345653,
},
["Interconectividad"] = {
307340,
312810,
},
["Liberarme (exterior)"] = {
307347,
307348,
343293,
},
["Conversación: Impugnación del supervisor"] = {
307353,
307360,
},
["Tono enloquecedor"] = {
307354,
},
["Cancelar conversación: Bienvenida"] = {
307362,
},
["Nadjia la Hojaniebla está cerca"] = {
307363,
},
["Invocar a Nadjia la Hojaniebla"] = {
307364,
360338,
},
["Muñeco aqir inferior"] = {
307369,
},
["Tótem agrandador"] = {
307378,
},
["Absorción de dúo de bichos"] = {
307380,
},
["Poción de exorcismos potenciados"] = {
307381,
307494,
},
["Poción de fuego fantasmal"] = {
307382,
307495,
},
["Poción de despertar divino"] = {
307383,
307496,
},
["Poción de fijación mortífera"] = {
307384,
307497,
},
["Falsificar carta de condena"] = {
307386,
},
["Agrandamiento"] = {
307392,
},
["Liberarme (interior)"] = {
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
["¡Perdiendo la señal!"] = {
307398,
},
["Heridas de las Sombras"] = {
307399,
310455,
314905,
314906,
315882,
},
["Expulsión de emociones"] = {
307407,
307409,
},
["LUIS TEST - Enchant"] = {
307414,
},
["Enchant Visual - Test - LIA"] = {
307418,
},
["Volar con Draka"] = {
307422,
332742,
},
["Poción de lucidez temporal"] = {
307423,
},
["Montar la marra tonal"] = {
307426,
},
["Bestia de carne aparición de criatura"] = {
307431,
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
["Respuesta"] = {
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
["Attach to Player [DNT]"] = {
307449,
364880,
365564,
365566,
},
["Alerta de facultad Incineración 01"] = {
307450,
},
["Alerta de facultad Incineración 02"] = {
307451,
},
["El Vacío desatado"] = {
307453,
307491,
307492,
},
["Vulnerabilidad de Chispa radiante"] = {
307454,
376104,
},
["Alerta de facultad Cataclismo ardiente 01"] = {
307455,
},
["Alerta de facultad Cataclismo ardiente 02"] = {
307456,
},
["Alerta de facultad fin de la fase B"] = {
307457,
},
["Alerta de facultad inicio de la fase B"] = {
307458,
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
["Machacar y Disolver: cubierta"] = {
307469,
},
["Dragar"] = {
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
["Rumores de logros"] = {
307475,
},
["Sujetar vehículo dragador"] = {
307477,
},
["Sujetar dragador"] = {
307479,
307926,
},
["Lanzar dragador"] = {
307480,
},
["Botón de lanzar"] = {
307481,
},
["Campana clara"] = {
307486,
},
["Aura de condumio viviente"] = {
307487,
},
["Aumento periódico de velocidad de condumio viviente"] = {
307489,
},
["Séquito de Theotar"] = {
307508,
309026,
},
["Vulnerable a la Luz"] = {
307511,
324682,
},
["Envuelto en oscuridad"] = {
307512,
382507,
},
["Abrumado por la Luz"] = {
307513,
},
["Materiales ventajosos"] = {
307515,
},
["Maestría en saneamiento"] = {
307517,
},
["Cazador de visiones"] = {
307518,
312562,
312583,
312585,
472265,
472266,
472267,
},
["Visión clara"] = {
307519,
312628,
312629,
472238,
472246,
472248,
},
["Cartografía de visiones"] = {
307520,
},
["Reorganización de visiones"] = {
307525,
},
["Manual de uso del orbe"] = {
307527,
470990,
},
["Canalización de ánima"] = {
307535,
},
["Invocar: engullidor devorador"] = {
307548,
},
["Invocar: amenazas de dragador [venthyr]"] = {
307549,
},
["Seleccionar visión"] = {
307551,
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
["Atacar a los enemigos más cercanos"] = {
307568,
},
["Abrir puerta cerrada"] = {
307570,
},
["Fingir muerte permanente (kit de animaciones en tierra)"] = {
307573,
},
["Invocar: vándalo de charco mugroso"] = {
307578,
337460,
},
["Regalo de absorción de jefe"] = {
307579,
},
["Dismiss Pronk [DNT]"] = {
307580,
},
["Abismo devorado"] = {
307586,
307839,
309853,
310028,
310117,
315291,
},
["Botín de la arboleda"] = {
307595,
},
["Jardín desmesurado"] = {
307597,
},
["Arboleda calada de sol"] = {
307598,
307602,
},
["Llamar enjambre de escarabajos"] = {
307599,
},
["Llamar enjambre volador grupo 1"] = {
307601,
},
["Atrapar: Mantener"] = {
307604,
},
["Dosel oscurecedor"] = {
307605,
307612,
},
["Atrapar: Esperar"] = {
307606,
},
["Dentro del caparazón (P2-P3)"] = {
307607,
},
["Atrapar: Buscar"] = {
307614,
},
["Dentro del caparazón (P4)"] = {
307617,
},
["Mod de velocidad de montura: montura voladora legendaria"] = {
307619,
},
["Mod de velocidad de montura: montura voladora épica"] = {
307620,
},
["Mod de velocidad de montura: montura voladora estándar"] = {
307621,
},
["Mod de velocidad de montura: montura terrestre épica"] = {
307622,
},
["Mod de velocidad de montura: montura terrestre estándar"] = {
307623,
},
["Ascensión fanática"] = {
307625,
307729,
310826,
},
["Invocar escolta venthyr"] = {
307626,
307627,
},
["Atrapar: Lanzar"] = {
307628,
},
["Invocar escolta sílfide"] = {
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
["Corazón de oscuridad"] = {
307639,
307645,
316101,
317137,
},
["Quest - Self Stun (2 sec, Hidden)"] = {
307640,
},
["Atrapar: Impacto"] = {
307643,
},
["Sabiduría y furia"] = {
307647,
307652,
},
["Engarce de eletio"] = {
307648,
},
["Sylbranquias"] = {
307654,
},
["Marduin"] = {
307655,
},
["Abrazo de la sabiduría"] = {
307660,
},
["Árbol magnánimo"] = {
307661,
307662,
},
["Coraza de ceremonia"] = {
307663,
},
["Escarpes de ceremonia"] = {
307664,
},
["Guanteletes de ceremonia"] = {
307665,
},
["Yelmo de ceremonia"] = {
307666,
},
["Grebas de ceremonia"] = {
307667,
},
["Espaldares de ceremonia"] = {
307668,
},
["Guardarrenes de ceremonia"] = {
307669,
},
["Guardabrazos de ceremonia"] = {
307670,
},
["Escudo de ceremonia"] = {
307671,
},
["Hacha de ceremonia"] = {
307672,
},
["Ira sobrecogedora"] = {
307673,
374037,
382767,
},
["Maza de ceremonia"] = {
307674,
},
["Estoque de ceremonia"] = {
307675,
},
["Segadora de ceremonia"] = {
307676,
},
["Machacador de ceremonia"] = {
307677,
},
["Mandoble de ceremonia"] = {
307678,
},
["Hoja de ceremonia"] = {
307679,
},
["Faca de ceremonia"] = {
307680,
},
["Lanza de ceremonia"] = {
307681,
},
["Guja de guerra de ceremonia"] = {
307682,
},
["Guardabrazos de terror sombrío"] = {
307705,
332006,
332041,
338976,
},
["Guardarrenes de terror sombrío"] = {
307706,
332007,
332042,
338975,
},
["Espaldares de terror sombrío"] = {
307707,
332008,
332043,
338974,
},
["Grebas de terror sombrío"] = {
307708,
332009,
332044,
338972,
},
["Yelmo de terror sombrío"] = {
307709,
332010,
332045,
338971,
},
["Guanteletes de terror sombrío"] = {
307710,
332011,
332046,
338970,
},
["Escarpes de terror sombrío"] = {
307711,
332012,
332047,
338969,
},
["Coraza de terror sombrío"] = {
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
["Piedra de afilar sombría"] = {
307718,
},
["Contrapeso poroso"] = {
307719,
},
["Contrapeso sombrío"] = {
307720,
},
["Llave maestra de laestrita"] = {
307721,
346245,
},
["Ayuda de banda"] = {
307726,
},
["Champiñomante"] = {
307727,
343009,
},
["Barrera de la marea"] = {
307731,
307748,
},
["Vientos de Bastión"] = {
307738,
},
["Controlar la arboleda"] = {
307741,
},
["Alivio de ámbar"] = {
307742,
},
["Nadjia la Hojaniebla"] = {
307749,
307755,
},
["Mantenimiento de la red"] = {
307753,
},
["Fijar en tanque"] = {
307756,
},
["Haz de raíz de champiñón"] = {
307757,
},
["Purificación abrasadora"] = {
307763,
},
["Presentar recuerdos"] = {
307764,
},
["Foco de público"] = {
307767,
307782,
},
["Marca de Saffy"] = {
307768,
},
["Desconcertado"] = {
307769,
441224,
460927,
1314781,
},
["Foco de escenario"] = {
307770,
},
["Aniquilación estigia"] = {
307773,
308044,
347224,
},
["Reproducir escena: Robo del hada"] = {
307777,
307778,
320758,
},
["A dormir"] = {
307780,
307781,
},
["Cadáver aprovechable"] = {
307787,
307789,
327021,
},
["Debilitar espíritu"] = {
307790,
},
["Anular nombre: Salón del Duque Loco"] = {
307791,
},
["Intro de logros"] = {
307792,
},
["Marcar defensores"] = {
307794,
},
["Comprobar jugadores vivos"] = {
307796,
320187,
},
["Fragmento de arconte"] = {
307797,
307804,
307824,
307830,
308015,
},
["Mostrar"] = {
307798,
334095,
334098,
334115,
334116,
334118,
334121,
334122,
334124,
334125,
334126,
334127,
334164,
334165,
1286089,
1286092,
},
["Espíritu drenado"] = {
307800,
},
["Polvo de arrastre de fragmento de arconte"] = {
307801,
},
["Immune Silence/Pacify/No Actions [DNT]"] = {
307813,
},
["Esfera oscurecedora"] = {
307814,
},
["Cancelar conversaciones de cámara"] = {
307815,
},
["Fragmento de arconte - Contribución"] = {
307816,
307825,
},
["Ofuscado"] = {
307817,
},
["Embaucado"] = {
307819,
},
["Fragmento de arconte - Salto"] = {
307827,
},
["Corrupción de Vacío potenciada"] = {
307828,
},
["Fragmento de arconte - Deflagración"] = {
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
["Prohibido bailar"] = {
307833,
},
["Mirada del Carcelero: Añadir puntos"] = {
307834,
307836,
307838,
319766,
319769,
326533,
335333,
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
["Marcar guardianes"] = {
307843,
312028,
312075,
1248598,
1249172,
1258567,
1265597,
},
["Fuera del caparazón (P1)"] = {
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
["Marcar recibidores"] = {
307862,
320736,
320738,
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
["Piedra de hogar - Éter"] = {
307896,
},
["Marra usada"] = {
307898,
},
["Troche y Moche"] = {
307902,
309009,
309033,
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
["Vínculos oscuros"] = {
307914,
},
["Reproducir escena: Llegada al árbol marchito"] = {
307916,
307917,
},
["Llevando frondas de fragancia fuerte"] = {
307920,
},
["Activadores de área de cancelación de la mente colmena"] = {
307925,
},
["Visectus - Rastrear enemigos"] = {
307928,
},
["Fragmento de arconte - Engendrar enemigos"] = {
307929,
},
["Vermis eterna embrujada"] = {
307932,
},
["Dragador estático"] = {
307933,
},
["Desgarrar psique"] = {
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
["Transportando lobo"] = {
307949,
},
["Ibón de engaño"] = {
307957,
},
["Invocar encadenador carnecosida"] = {
307960,
},
["Activar conversación"] = {
307962,
307967,
307969,
},
["Conexión restaurada"] = {
307965,
},
["Explosión anuladora"] = {
307966,
307968,
},
["Llevando champicante fuerte"] = {
307976,
},
["Invocar horror suturado de acero"] = {
307979,
},
["Llevando fulgurraíz luminosa"] = {
307981,
},
["Llevando matorral engañoso"] = {
307983,
},
["Partida"] = {
308001,
333678,
346532,
364788,
386403,
},
["Restaurar ánima"] = {
308004,
308019,
},
["Indumentaria: equipo de batalla de valor"] = {
308006,
},
["Indumentaria: vestiduras Calígine"] = {
308007,
},
["Indumentaria: los elementos"] = {
308008,
},
["Indumentaria: armadura Arte Sombrío"] = {
308009,
},
["Indumentaria: vestimentas del devoto"] = {
308010,
},
["Indumentaria: armadura Forjaluz"] = {
308011,
},
["Indumentaria: atavío de magister"] = {
308012,
},
["Indumentaria: armadura de acechabestias"] = {
308013,
},
["Indumentaria: vestiduras corazón salvaje"] = {
308014,
},
["Anomalía de ánima"] = {
308016,
},
["Caparazón quebrado"] = {
308018,
308028,
},
["Documentos capturados"] = {
308022,
},
["Localizador de resonancia"] = {
308023,
},
["Desbordamiento burbujeante"] = {
308025,
308149,
314735,
314736,
315885,
315886,
315888,
},
["Fragmento de arconte - Misil brillante"] = {
308034,
},
["Esencia de vita"] = {
308035,
},
["Reformar huesos"] = {
308037,
308057,
},
["Anomalía de Ánima"] = {
308041,
},
["Invocar a Corl"] = {
308047,
308048,
},
["Llevando tetera"] = {
308049,
308989,
},
["Calmar a Corl"] = {
308050,
},
["Maldraxxus - Construir una abominación - Aura de progreso de rastreo"] = {
308051,
},
["Butus"] = {
308052,
308053,
308054,
},
["Infestación aqir"] = {
308056,
308058,
},
["Llamar al maestro"] = {
308060,
},
["Visual de Lanza de Bastión"] = {
308062,
},
["Vermizo de ánima"] = {
308067,
},
["Golpe del maestro"] = {
308068,
308084,
},
["Invocar a Hanrax Hug'oth"] = {
308069,
308070,
},
["Esparciendo esporas"] = {
308071,
},
["Barrido sepulcral"] = {
308073,
},
["Ruiditos la Bromista"] = {
308078,
},
["Sombras imbuidoras"] = {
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
["Cancelar: Troche y Moche"] = {
308085,
},
["Cancelar todas las auras de té"] = {
308086,
},
["Yun el Afortunado"] = {
308087,
},
["Obelisco negro"] = {
308091,
},
["Evento de oleada"] = {
308092,
},
["Infierno aplastante"] = {
308095,
308096,
308097,
308098,
},
["Pelota de sabiduría"] = {
308109,
},
["¡Butus bebe!"] = {
308113,
},
["Beber mugre"] = {
308114,
308117,
},
["En poza de dragadores"] = {
308115,
},
["Alma kyriana"] = {
308116,
},
["Calavera en la cabeza"] = {
308119,
},
["Patear pelota de sabiduría"] = {
308120,
},
["Invocar salvador - Lobo fantasmal"] = {
308121,
308122,
},
["Arrastrando vaina"] = {
308125,
},
["Destruir champiñones"] = {
308126,
},
["Invocar salvador - Fauno"] = {
308127,
308128,
},
["Llevar vaina"] = {
308129,
309758,
309764,
309765,
327928,
352988,
},
["Añadir cartílago reforzado"] = {
308133,
308344,
},
["Añadir suturas de anesteacero"] = {
308134,
308345,
},
["Añadir hueso inscrito con runas"] = {
308135,
308347,
},
["Invocación de retroespectro"] = {
308144,
308145,
},
["Vinculación de la Luz"] = {
308165,
},
["Mente colmena"] = {
308166,
313707,
},
["Acumulación entrópica"] = {
308167,
308169,
308173,
308177,
},
["Misión de vendedor de máscaras completada"] = {
308180,
},
["Añublo corrupto"] = {
308181,
308265,
},
["Piropiedra perdida"] = {
308197,
},
["Harapos de sombriforme"] = {
308202,
},
["15.º aniversario de WoW"] = {
308212,
},
["Visual de exterminador"] = {
308213,
},
["Globos del aniversario rojos"] = {
308217,
},
["Globos del aniversario azules"] = {
308218,
},
["Alfiler afilado"] = {
308219,
},
["El rescate comienza"] = {
308220,
},
["Cartílago reforzado - Visual"] = {
308223,
},
["Activar Eliminar cartílago reforzado"] = {
308224,
},
["Activar Eliminar suturas de anesteacero"] = {
308225,
},
["Activar Eliminar hueso inscrito con runas"] = {
308226,
},
["Suturas de anesteacero - Visual"] = {
308230,
},
["Hueso inscrito con runas - Visual"] = {
308231,
},
["Lanzar cartílago reforzado"] = {
308232,
},
["Lanzar suturas de anesteacero"] = {
308233,
},
["Lanzar hueso inscrito con runas"] = {
308234,
},
["Viendo recuerdos..."] = {
308235,
},
["Capa de la curia"] = {
308237,
308238,
},
["Presenciar el pasado"] = {
308239,
308243,
320547,
345527,
},
["Carro de vainas vacío"] = {
308240,
},
["GOOOOOOOOOOOOOOOOOOOOOL"] = {
308241,
},
["Teletransporte a: Fuerte Elisio"] = {
308242,
},
["Rebeldes en el camino - Aceptar misión"] = {
308246,
313219,
},
["Carnero de batalla de Pico Tormenta"] = {
308250,
},
["Invocar al Tarragrue"] = {
308251,
308252,
},
["Autocorrección"] = {
308253,
},
["Maldraxxus - Evento - Hanarx - Comentar aura"] = {
308257,
},
["Carro de vainas lleno"] = {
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
["Destruir pasador"] = {
308267,
},
["Reunir sombras"] = {
308268,
308351,
1262901,
1263593,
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
["Cuchillo rúnico antiguo"] = {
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
["Añadir piel de abominación"] = {
308281,
308331,
},
["Cápsula salvavidas"] = {
308282,
},
["Bastón rúnico antiguo"] = {
308283,
308285,
},
["Lanzamiento de pelota de playa (otro, ralentización)"] = {
308291,
},
["Conversación - Descubrimiento de Xem'altan"] = {
308292,
},
["Activar Conseguir piel"] = {
308293,
},
["Piel de abominación - Visual"] = {
308294,
},
["Invocar diablillos (invocación)"] = {
308309,
},
["Invocar demonios"] = {
308310,
},
["Práctica de prueba de tiempo"] = {
308312,
308393,
},
["Pelaje reforzado de acero elegido"] = {
308314,
},
["Fin de disolver fuego"] = {
308318,
},
["Añadir cabeza de abominación"] = {
308326,
308330,
},
["Alma intrépida elegida"] = {
308327,
},
["Activar Conseguir cabeza"] = {
308328,
},
["Elegir cartílago reforzado"] = {
308332,
},
["Elegir suturas de anesteacero"] = {
308333,
},
["Elegir hueso inscrito con runas"] = {
308334,
},
["Aliento ionizado"] = {
308335,
308336,
},
["Restaurar - Hechizo de cobertura"] = {
308338,
},
["Atrapar pelota de playa"] = {
308343,
},
["Forja de esencia"] = {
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
["Estallido cargado"] = {
308352,
313930,
},
["Evento - Abominación"] = {
308353,
},
["Estirón"] = {
308358,
319366,
347526,
347527,
350692,
408303,
},
["Servir"] = {
308365,
308370,
},
["Tormento agonizante"] = {
308366,
},
["Aparición visual de zángano aqir"] = {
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
["Icor imbuido de Vacío"] = {
308377,
310670,
310964,
310968,
317989,
317990,
},
["Red abisal"] = {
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
["Eliminar una acumulación de Maldraxxus - Construir una abominación - Progreso de rastreo"] = {
308389,
},
["Añadir Apretar puntos"] = {
308391,
308572,
},
["Sacado de puntos completado"] = {
308392,
},
["Haz de sacar puntos"] = {
308394,
},
["Recopilando recuerdo..."] = {
308396,
},
["Costillas marinadas al caramelo"] = {
308397,
},
["LUIS TEST - Enchant - Base Visual"] = {
308398,
},
["Suflé espinoso con patatas fritas"] = {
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
["Estofado de macabijo a la canela"] = {
308404,
},
["Áspic de corona asada tenebrosa"] = {
308405,
},
["Galletas y caviar"] = {
308410,
},
["Pasteles de serviola confitada"] = {
308411,
},
["Empanadillas de manzana carnosa"] = {
308412,
},
["Raviolis iridiscentes con salsa de manzana"] = {
308413,
},
["Batido de carne adobada"] = {
308414,
},
["Budín de plátano y ternera"] = {
308415,
},
["Canes silenciosos"] = {
308416,
},
["Alitas de serafín"] = {
308417,
},
["Corvo al vapor"] = {
308419,
},
["Macabijo frito"] = {
308420,
},
["Salchichas dulces de platabranquia"] = {
308425,
},
["Filete en salsa"] = {
308426,
},
["Hojas contaminadas del Vacío"] = {
308432,
308438,
},
["Travesía a Los Tallos"] = {
308436,
},
["Travesía a El Anillo"] = {
308437,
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
["Activar Conseguir brazo"] = {
308464,
},
["Explosión entrópica"] = {
308470,
},
["Ascuas de fogón"] = {
308471,
308483,
},
["Esparciendo..."] = {
308472,
},
["Añadir brazos de abominación"] = {
308473,
308477,
},
["Llamas vigorizantes"] = {
308478,
},
["Fingir muerte permanente (aturdir, imposible de rastrear, inmune, WADead01)"] = {
308479,
},
["Fingir muerte permanente (aturdir, imposible de rastrear, inmune, WADead02)"] = {
308480,
},
["Fingir muerte permanente (aturdir, imposible de rastrear, inmune, WADead03)"] = {
308482,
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
["Disparo potenciado"] = {
308500,
},
["Reverse Cast: Missile Shot [DNT]"] = {
308501,
},
["Absorción de daño oculto"] = {
308503,
},
["Engallinado"] = {
308528,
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
["Aura de engendro"] = {
308571,
},
["Activar eliminar Apretar puntos"] = {
308573,
},
["Sigilo de cultor"] = {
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
["Ilusión: Arenas hirientes"] = {
308594,
308595,
},
["Slab (DNT)"] = {
308600,
},
["Haz de medusa"] = {
308601,
308602,
},
["Trastabilleando"] = {
308604,
},
["Restos abejiles"] = {
308609,
},
["Teletransporte a la necrópolis"] = {
308619,
311805,
315789,
345893,
},
["Controlador de vendedor de Paseos en el tiempo"] = {
308620,
},
["Cola para Paseo en el tiempo: Tierras de Fuego"] = {
308623,
},
["Campo de pulsor magnético"] = {
308625,
},
["Sacar ánima"] = {
308627,
316843,
337221,
337383,
337387,
337395,
345782,
345783,
345787,
345788,
345790,
345791,
345793,
345795,
},
["Abominación - DPS V1"] = {
308631,
},
["Chained (DNT)"] = {
308642,
308644,
308647,
358155,
},
["Cohetes de relojería"] = {
308643,
402744,
},
["Eructo acre"] = {
308646,
},
["Rayo de pulsor magnético"] = {
308649,
},
["Soltar bastón"] = {
308650,
},
["Visual de pasta volátil"] = {
308652,
},
["Proteger a Chichón"] = {
308654,
},
["Sacar espada"] = {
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
["Jirón de demencia"] = {
308674,
308675,
308686,
308711,
308784,
308809,
},
["Hebra de pulsor magnético"] = {
308678,
},
["Escamas de Wrathion"] = {
308679,
308680,
308682,
308797,
},
["Invocar ojo de caos"] = {
308681,
308704,
},
["Sacar arma"] = {
308683,
308684,
334455,
334457,
},
["Montar en carruaje"] = {
308685,
},
["Unidad principal del condensador magnético"] = {
308691,
308693,
},
["Cambio cromático"] = {
308702,
},
["Ilusión: ánima gélida"] = {
308706,
308725,
},
["Intro de Classic"] = {
308710,
},
["Intro de The Burning Crusade"] = {
308712,
},
["Intro de Wrath of the Lich King"] = {
308713,
},
["Activar ancla de alma"] = {
308714,
308740,
},
["Intro de Cataclysm"] = {
308715,
},
["Intro de Mists of Pandaria"] = {
308718,
},
["Intro de Warlords of Draenor"] = {
308719,
},
["Intro de Legion"] = {
308720,
},
["Intro de Battle for Azeroth"] = {
308721,
},
["Recuerdo de la Puerta de Cólera"] = {
308724,
},
["Recuerdo de los huargen"] = {
308727,
},
["Recuerdo de los goblins"] = {
308732,
},
["Recuerdo de La caída del Rey Exánime"] = {
308736,
},
["Alma de dragón - Acto 1"] = {
308737,
},
["Alma de dragón - Acto 2"] = {
308738,
},
["Alma de dragón - Acto 3"] = {
308739,
},
["Alma de dragón - Acto 4"] = {
308741,
},
["Piedra de hogar de viajero eterno"] = {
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
["Visual de pelota"] = {
308750,
},
["Consumir jirón de demencia"] = {
308761,
308781,
},
["Buscando escachatrenes de cuerda alborozado"] = {
308763,
},
["Agitamundos"] = {
308768,
308812,
339353,
},
["Uberpaseo"] = {
308769,
308789,
308791,
336397,
},
["A tanquear"] = {
308770,
308772,
308777,
},
["Indicador de arena"] = {
308775,
},
["Liberar dragador"] = {
308782,
},
["Lanzar pelota babeada"] = {
308783,
337218,
},
["Cancel Conversation [DNT]"] = {
308785,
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
["Controlador de facción"] = {
308794,
325164,
},
["Esfuerzo monstruoso"] = {
308798,
327000,
327020,
},
["Ocultar enfoque de fabricación"] = {
308800,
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
["Mantener invocación: príncipe Renathal"] = {
308816,
309379,
},
["Abeja embotellada"] = {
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
["Levantar tu arma"] = {
308826,
308829,
},
["Destello del pasado"] = {
308827,
308835,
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
["Piedra de hogar a Tranquillien"] = {
308841,
},
["En fase mental"] = {
308842,
},
["En fase física"] = {
308843,
},
["Añadir afijo de piedra angular: Cautivadora"] = {
308844,
},
["Periódico de mascota de duelo"] = {
308853,
312625,
346589,
1224593,
},
["Invocar quilen guardián"] = {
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
["Patada de los vientos crecientes"] = {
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
["Salva de descarga de piedra"] = {
308877,
},
["Formar ensamblaje"] = {
308879,
309651,
},
["Listo para templar arma"] = {
308881,
},
["Genérico - Engendrar alfa (90%)"] = {
308882,
},
["Estado de Tocado por el Vacío con alfa"] = {
308883,
},
["Agarre del Señor Pétreo"] = {
308886,
},
["Cubierto de ánima"] = {
308889,
},
["Golpe cortante dentado"] = {
308891,
},
["Crear púas de lava"] = {
308894,
308905,
},
["Cuero desolado"] = {
308895,
},
["Pellejo calloso"] = {
308896,
},
["Pellejo calloso pesado"] = {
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
["Luz reflejada"] = {
308902,
319742,
319771,
319772,
321411,
321493,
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
["Toque de lo Arcano"] = {
308915,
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
["Gigante triturador"] = {
308921,
},
["Buque triturador"] = {
308922,
},
["Acebo salvaje"] = {
308923,
308929,
},
["Reproducir escena: Salida del árbol marchito"] = {
308925,
308926,
},
["Reno salvaje"] = {
308930,
},
["Marcar hada"] = {
308934,
309464,
},
["Prueba de jugador"] = {
308935,
},
["Locura enredadora"] = {
308940,
308943,
308950,
},
["Dolores agonizantes"] = {
308941,
308947,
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
["Diluvio sangriento"] = {
308956,
},
["Parasol fabricado a mano"] = {
308963,
340430,
},
["Levantar polvo"] = {
308966,
330405,
},
["Palizas incesantes"] = {
308967,
308970,
1231046,
},
["Campo de proyección mental"] = {
308973,
},
["Llevando parasol"] = {
308974,
},
["Bubón corruptor"] = {
308976,
308980,
},
["Portador de montura"] = {
308981,
},
["Montado en portador"] = {
308982,
},
["Erupción sangrienta"] = {
308983,
},
["Cancelar montar en portador"] = {
308988,
310156,
},
["Acceso"] = {
308990,
},
["Levantar la moral"] = {
308998,
309000,
1231047,
1231048,
},
["Atraer"] = {
309001,
342166,
342167,
342187,
342196,
343417,
343420,
343422,
343423,
441481,
468399,
1249626,
1280043,
1281413,
1283696,
},
["Bomba de ánima"] = {
309005,
309066,
309294,
322514,
322515,
329027,
329037,
},
["Agente oculto"] = {
309007,
},
["Invocar proles"] = {
309014,
309409,
},
["Atrapar bicharrico"] = {
309016,
},
["Como un rayo"] = {
309018,
},
["Cañón de cubierta"] = {
309020,
},
["Marcar JR"] = {
309022,
},
["Ola de olvido"] = {
309023,
445457,
445537,
},
["Misiles entrópicos"] = {
309035,
309373,
},
["Llevando un martillo"] = {
309036,
},
["Peletería de Shadowlands"] = {
309038,
309039,
},
["Abeja voladora"] = {
309041,
},
["Vacío ondulante"] = {
309043,
309044,
},
["Puerta mental"] = {
309046,
312127,
316463,
316467,
},
["Don del Vivificador"] = {
309047,
},
["Cancelar aura de guardián"] = {
309048,
309542,
},
["Tajo temible"] = {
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
["Tambores de ferocidad mortífera"] = {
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
["Botines de escamas desoladas"] = {
309182,
},
["Jubón de escamas desoladas"] = {
309183,
},
["Guanteletes de escamas desoladas"] = {
309184,
},
["Yelmo de escamas desoladas"] = {
309185,
},
["Grebas de escamas desoladas"] = {
309186,
},
["Espaldares de escamas desoladas"] = {
309187,
},
["Guardarrenes de escamas desoladas"] = {
309188,
},
["Guardabrazos de escamas desoladas"] = {
309189,
},
["Nudillos cubiertos de hueso"] = {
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
["Botines de pellejo umbrío"] = {
309198,
332014,
332049,
338980,
},
["Jubón de pellejo umbrío"] = {
309199,
332015,
332050,
338979,
},
["Guanteletes de pellejo umbrío"] = {
309200,
332016,
332051,
338981,
},
["Yelmo de pellejo umbrío"] = {
309201,
332017,
332052,
338982,
},
["Leotardos de pellejo umbrío"] = {
309202,
332018,
332053,
338983,
},
["Espaldares de pellejo umbrío"] = {
309203,
332019,
332054,
338984,
},
["Guardarrenes de pellejo umbrío"] = {
309204,
332020,
332055,
338985,
},
["Guardabrazos de pellejo umbrío"] = {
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
["Cuero de hada maliciosa"] = {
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
["Cinturón suelto"] = {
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
["Botines escamalóbrega"] = {
309238,
},
["Jubón escamalóbrega"] = {
309239,
},
["Guanteletes escamalóbrega"] = {
309240,
},
["Yelmo escamalóbrega"] = {
309241,
},
["Leotardos escamalóbrega"] = {
309242,
},
["Espaldares escamalóbrega"] = {
309243,
},
["Guardarrenes escamalóbrega"] = {
309244,
},
["Guardabrazos escamalóbrega"] = {
309245,
},
["Consciencia cercenada"] = {
309296,
309297,
309299,
315149,
315163,
315222,
315224,
315263,
},
["Miel de flormarea"] = {
309298,
},
["Restablecer consciencia"] = {
309307,
},
["Cancelar fase mental"] = {
309309,
},
["Llevar cajón de botellas abierto"] = {
309313,
328844,
341255,
341303,
356178,
},
["Al árbol"] = {
309323,
},
["Cancelar Al árbol"] = {
309324,
309334,
},
["Pozo de inhibición"] = {
309327,
},
["Ver príncipe en el pozo 1 (JRC)"] = {
309330,
},
["Príncipe en el pozo 1 (JRC)"] = {
309331,
},
["Shift Phase, Reset and Despawn [DNT]"] = {
309337,
},
["Aplicar arcilla"] = {
309343,
},
["Visual de Draka"] = {
309351,
309518,
},
["Llevando jabalí"] = {
309361,
},
["Ver príncipe en el pozo 2 (JRC)"] = {
309381,
},
["Vorpalia"] = {
309383,
},
["A Las Fauces"] = {
309386,
},
["Invocar Orbe guía"] = {
309393,
},
["Forzar teletransporte a ubicación"] = {
309394,
309791,
312131,
312133,
324212,
324213,
334209,
360776,
},
["Teletransporte a lugar de exploración de necrópolis"] = {
309395,
309792,
},
["Descarga solar"] = {
309396,
1254669,
1261573,
},
["Reconfortando"] = {
309397,
315060,
1232538,
},
["Emisión estelar"] = {
309399,
1234569,
1234570,
},
["Tormenta helada"] = {
309400,
309451,
309572,
309573,
},
["Tirna Rowen contra las oleadas"] = {
309401,
},
["Cancelar Tirna Rowen contra las oleadas"] = {
309408,
},
["Ver príncipe al final (JRC)"] = {
309414,
},
["Inspiración de cosechador"] = {
309417,
},
["Modificación de fase: Personal - Gran administrador"] = {
309421,
},
["Lapislázuli inestable"] = {
309423,
309425,
309427,
},
["Templo de la Pureza elegido"] = {
309424,
},
["Marcar a Krelnor"] = {
309428,
},
["Dedos pegajosos"] = {
309429,
},
["Nova de odio"] = {
309435,
309446,
},
["Glifo de Raciones fastuosas"] = {
309440,
309443,
},
["Raciones fastuosas"] = {
309441,
},
["Indumentaria: vestimentas del viajero eterno"] = {
309452,
},
["Buscador ciego"] = {
309453,
},
["Alma noble: Cansado"] = {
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
["Invocar acechador vil y diablillo (invocación)"] = {
309468,
},
["Invocar acechadores viles (invocación)"] = {
309469,
},
["Invocar señor vil y diablillos (invocación)"] = {
309478,
},
["Invocar señores viles (invocación)"] = {
309481,
},
["Invocar Señor del foso (invocación)"] = {
309482,
},
["Invocar guardián de Vorpalia"] = {
309483,
},
["Vorpalia está cerca"] = {
309484,
},
["Invocar guardián de Renathal"] = {
309494,
},
["Renathal está cerca"] = {
309496,
},
["Sujetando cincel"] = {
309502,
},
["Hechizo de prueba de Ken"] = {
309507,
},
["Teletransporte a: Salto del Pecado"] = {
309509,
309970,
325467,
325758,
325897,
325898,
325900,
325901,
},
["Pati"] = {
309516,
},
["Limpieza de fase personal"] = {
309517,
},
["Revoloteadora Aguasol"] = {
309519,
},
["Brincadora carmesí"] = {
309522,
},
["Técnica: Glifo de Raciones fastuosas"] = {
309523,
},
["Recolección de las Tierras Sombrías"] = {
309524,
323316,
},
["Fuerza eterna"] = {
309526,
},
["Velocidad reforzada"] = {
309528,
},
["Evasión reforzada"] = {
309530,
},
["Parasitar reforzado"] = {
309531,
},
["Caminaalmas ágil"] = {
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
["Entrar en campamento"] = {
309538,
},
["Haz de luz de Salto del Pecado"] = {
309543,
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
["Lanza de Agthia"] = {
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
["Salto del Pecado desbloqueado"] = {
309558,
},
["Cardenal negro"] = {
309563,
},
["Despertado por el Vacío"] = {
309569,
312406,
},
["Poderío en desarrollo"] = {
309592,
314893,
},
["Anular mostrar color"] = {
309605,
310178,
322472,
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
["Alma iluminada"] = {
309608,
},
["Intelecto eterno"] = {
309609,
},
["Piedra de hogar cubierta"] = {
309610,
323929,
},
["Trato de golpe crítico"] = {
309612,
},
["Trato de celeridad"] = {
309613,
},
["Trato de maestría"] = {
309614,
},
["Trato de versatilidad"] = {
309615,
},
["Doctrina de golpe crítico"] = {
309616,
},
["Doctrina de celeridad"] = {
309617,
},
["Doctrina de maestría"] = {
309618,
},
["Doctrina de versatilidad"] = {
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
["Revelación pecaminosa"] = {
309623,
324260,
},
["Atavío del Festival de Invierno"] = {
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
["Pellejo calloso pesado encantado"] = {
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
["Prueba de Steph"] = {
309647,
},
["Polimorfia corrupta"] = {
309648,
312346,
},
["Gólem de ánima"] = {
309653,
319865,
},
["Desprecio"] = {
309654,
315710,
315715,
315718,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
