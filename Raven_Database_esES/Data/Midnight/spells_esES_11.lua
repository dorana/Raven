local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esES" then return end

local spells = {
["Niebla vil"] = {
240907,
},
["Explosión de armagedón"] = {
240908,
},
["Granizo de armagedón"] = {
240911,
240912,
240915,
240916,
},
["Montura de basura fantasma lunar"] = {
240917,
},
["Montura de basura fantasma umbrío"] = {
240918,
},
["Crecimiento vil"] = {
240924,
240926,
240927,
},
["Aceptar misión El rastro de Ban-Lu"] = {
240929,
240930,
240931,
},
["Fase de muerte - Torre de Xylem"] = {
240932,
},
["Rebanada ardiente"] = {
240935,
},
["Revelar espíritus"] = {
240941,
},
["Escena de vídeo final de monje"] = {
240942,
},
["Conversación de escena final de escalones de mazmorra 3"] = {
240949,
},
["Eliminar Caparazón endurecido"] = {
240957,
},
["Teletransporte posterior al viaje en barco"] = {
240964,
},
["Vileza espumosa"] = {
240965,
240966,
},
["Electropuerto"] = {
240967,
240969,
},
["Aura de escudo"] = {
240968,
},
["Reputado"] = {
240979,
},
["Riendas reforzadas"] = {
240985,
241540,
},
["Campeones dignos"] = {
240986,
},
["Buena preparación"] = {
240987,
},
["Teletransporte a: Catedral de la Noche Eterna"] = {
240988,
},
["Aumento enorme"] = {
240989,
},
["Teletransporte a: Tumba de Sargeras"] = {
240991,
},
["Teletransporte a: Harjatan el Parásito"] = {
240992,
},
["Teletransporte a: Maestra Sassz'ine"] = {
240993,
},
["Teletransporte a: Hermanas de la Luna"] = {
240994,
},
["Teletransporte a: Huésped Inhóspito"] = {
240995,
},
["Teletransporte a: Inquisición demoníaca"] = {
240996,
},
["Teletransporte a: Doncella Vigía"] = {
240997,
},
["Teletransporte a: Avatar Caído"] = {
240998,
},
["Teletransporte a: Kil'jaeden"] = {
240999,
},
["Inicio de disolución de Domatrax"] = {
241001,
},
["Liberar sha"] = {
241003,
241061,
},
["Drenaje de poder"] = {
241009,
309607,
317740,
362205,
1214022,
1215376,
1215382,
1215541,
},
["Comprobador de delimitación"] = {
241012,
},
["Aluvión de las Sombras"] = {
241014,
241015,
243389,
243390,
253235,
253236,
253509,
253510,
404747,
404748,
404750,
},
["Invocar tauren Crin de Río"] = {
241016,
241017,
},
["Entereza de la Espada de Ébano"] = {
241018,
},
["Transformación de naga"] = {
241022,
},
["Base de prelanzamiento Sagrado"] = {
241026,
},
["Desolación de la luna"] = {
241027,
241028,
241032,
},
["Jolgorio de tiovivo - Parada"] = {
241035,
},
["Explosión lunar"] = {
241043,
},
["Detonación toroidal"] = {
241044,
},
["Recoger tambor"] = {
241046,
},
["Ferocidad de la Espada de Ébano"] = {
241047,
},
["Astucia de la Espada de Ébano"] = {
241050,
},
["Tromba de estrellas"] = {
241057,
241058,
241059,
241060,
},
["Liberar sha - Invocar sha"] = {
241063,
},
["Golden retriever"] = {
241072,
},
["Orbe de vuelo de Velen"] = {
241078,
},
["Engendrar foso"] = {
241081,
},
["Disco de vuelo de Khadgar"] = {
241084,
},
["Tormento vil"] = {
241087,
},
["Vuelo de Illidan"] = {
241089,
},
["Ferocidad Illidari"] = {
241090,
},
["Durabilidad Illidari"] = {
241091,
},
["Golpe de luna"] = {
241097,
241104,
241105,
241155,
},
["Radiancia del Círculo Cenarion"] = {
241099,
},
["Ferocidad del Círculo Cenarion"] = {
241100,
},
["Entereza del Círculo Cenarion"] = {
241101,
},
["Gracia del Círculo Cenarion"] = {
241102,
},
["Transición de avatar VO"] = {
241103,
},
["Colmillo vil"] = {
241106,
},
["Arpón para empalar"] = {
241108,
241116,
271893,
},
["Vínculo de la Senda Oculta"] = {
241110,
},
["Agudeza de la Senda Oculta"] = {
241114,
},
["Ferocidad de la Senda Oculta"] = {
241115,
},
["Invocar eco"] = {
241119,
},
["Intensidad de la Guardia de Tirisfal"] = {
241121,
},
["Inestabilidad de la Guardia de Tirisfal"] = {
241124,
},
["Frialdad de la Guardia de Tirisfal"] = {
241125,
},
["Portal a Monte Alto"] = {
241129,
},
["Robustez del Templo Quebrado"] = {
241131,
},
["Nieblas del Templo Quebrado"] = {
241134,
},
["Ferocidad del Templo Quebrado"] = {
241136,
},
["Portal a Val'sharah"] = {
241139,
429286,
433025,
},
["Portal a Tormenheim"] = {
241140,
417836,
},
["Basura de eco"] = {
241141,
},
["Luz de la Mano de Plata"] = {
241145,
},
["Baluarte de la Mano de Plata"] = {
241146,
},
["Ferocidad de la Mano de Plata"] = {
241147,
},
["Voluntad del Cónclave"] = {
241148,
},
["Luz del Cónclave"] = {
241149,
},
["Oscuridad del Cónclave"] = {
241150,
},
["Silencio de los Descoronados"] = {
241152,
},
["Bravuconería de los Descoronados"] = {
241153,
},
["Sombras de los Descoronados"] = {
241154,
},
["Destrucción umbría"] = {
241168,
241169,
277274,
277275,
317545,
317546,
416040,
416048,
416056,
424065,
424076,
426763,
426936,
429260,
},
["Bomba lunar"] = {
241170,
241171,
241172,
},
["Tajo umbrío"] = {
241173,
298104,
298105,
418294,
418295,
418296,
427022,
427025,
427100,
427102,
1226945,
1315573,
},
["Salto astral"] = {
241174,
},
["Herida astral"] = {
241175,
},
["Gran tajo"] = {
241179,
303453,
},
["Agarre del Rey del foso"] = {
241185,
241194,
},
["Ocultar a elegido de la Luz"] = {
241188,
},
["Audiencia con el Rey"] = {
241199,
273061,
},
["Poder del Anillo de la Tierra"] = {
241202,
},
["Poderío del Anillo de la Tierra"] = {
241203,
},
["Gracia de Elune"] = {
241204,
241206,
},
["Eco del Anillo de la Tierra"] = {
241205,
},
["Transformación de Daumyr"] = {
241209,
},
["Conversación de introducción previa al final"] = {
241210,
},
["Invocando a la Horda"] = {
241211,
284196,
},
["Disparo astral"] = {
241213,
},
["Orbe estático"] = {
241215,
265482,
265493,
265495,
286833,
286838,
303375,
},
["Zona estática"] = {
241220,
},
["Explosión vil potenciada"] = {
241233,
241242,
241244,
241250,
241255,
241256,
},
["Disparo oscurecedor"] = {
241234,
},
["Llamando a casa"] = {
241236,
},
["Misión canina de la ciudadela de la bandera"] = {
241239,
},
["Mgarglgargl"] = {
241240,
},
["Enjambres de la Cosecha Oscura"] = {
241252,
},
["Llamas de la Cosecha Oscura"] = {
241253,
},
["Miedo de dedos de Escarcha"] = {
241254,
241258,
},
["Degradación de la Cosecha Oscura"] = {
241257,
},
["Niebla persistente"] = {
241259,
241261,
},
["Bonificación de alistamiento"] = {
241260,
},
["Borrasca fulminante"] = {
241263,
241265,
241285,
},
["Armas de los Valarjar"] = {
241264,
},
["Furia de los Valarjar"] = {
241269,
},
["Protección de los Valarjar"] = {
241270,
},
["Llanto de los Malditos"] = {
241275,
},
["Campeón: El Gran Akazamzarak"] = {
241277,
},
["Hendealma"] = {
241280,
},
["Charco lleno de niebla"] = {
241281,
241286,
},
["Silenciar a Akazamzarak"] = {
241282,
241493,
},
["Desilenciar a Akazamzarak"] = {
241283,
},
["Charcos llenos de niebla"] = {
241289,
},
["Gota vil"] = {
241294,
},
["Desafío de Naxxramas"] = {
241296,
},
["Contingencia"] = {
241302,
241303,
247966,
},
["Lanzar relámpagos"] = {
241306,
241312,
},
["Fragor de alma"] = {
241310,
},
["Salva de cadenas de espíritu"] = {
241311,
},
["Señal del Primero"] = {
241318,
},
["Establecer a Daumyr en fase"] = {
241319,
},
["Tajo falso"] = {
241323,
},
["La dicotomía de la noche"] = {
241334,
242600,
},
["Exterminadores: Aviso"] = {
241338,
},
["Vómito de bilis"] = {
241343,
241344,
316254,
316257,
},
["Explosión limpiadora"] = {
241345,
},
["Lamento ensordecedor"] = {
241347,
241348,
},
["Seguimiento de misiones"] = {
241349,
},
["Despejar seguimiento de misiones"] = {
241350,
},
["Maldición de agotamiento en masa"] = {
241354,
},
["Teletransportar a Asrea"] = {
241356,
},
["Encuentro de bicho final"] = {
241357,
},
["Aura de logro de Gran final"] = {
241361,
},
["Ahogándose"] = {
241362,
264427,
428171,
},
["Invocar a malignos"] = {
241364,
},
["Golpe angustioso"] = {
241367,
241385,
360284,
360287,
360288,
362711,
366629,
366631,
366632,
},
["Barrera luminiscente"] = {
241374,
241379,
},
["De vida a muerte"] = {
241389,
241391,
1258906,
},
["Roca de escoria"] = {
241390,
},
["Láser del Sentinax"] = {
241399,
241400,
241403,
241404,
241405,
241406,
241407,
},
["Teletransporte a"] = {
241402,
241410,
},
["Aparición de demonio"] = {
241409,
251298,
},
["Ira de anciano"] = {
241415,
241416,
},
["Inicio de disolución de portal del Sentinax"] = {
241418,
},
["Inicio de disolución de portal del Sentinax: Jefe"] = {
241419,
},
["Aqualoc"] = {
241420,
},
["Lanza ardiente"] = {
241422,
},
["Piedramar de Golganneth"] = {
241423,
},
["Bendición de la Madre Tierra"] = {
241427,
241428,
},
["Fase 2: Las hordas ardientes"] = {
241435,
},
["Golpe de onda sónica"] = {
241436,
},
["Fase 1: La marcha de los guardias viles"] = {
241437,
},
["Escoltar a Velen 1"] = {
241443,
},
["Fingir muerte permanente (Congelado)"] = {
241444,
},
["Favor de Eyir"] = {
241450,
241451,
},
["¡A Argus!"] = {
241454,
243785,
},
["Portal abisal inestable activado"] = {
241467,
},
["Matriz de reconstitución"] = {
241468,
241469,
359343,
},
["Roca Fuego vil"] = {
241473,
241475,
241477,
241502,
241523,
243570,
},
["Grieta profunda"] = {
241474,
},
["Elemental de vapor"] = {
241478,
},
["Invocar elemental de vapor"] = {
241480,
361083,
361123,
},
["Regresar a Acherus"] = {
241483,
},
["Activar Prueba de Estilo"] = {
241487,
},
["Drenar vacío"] = {
241495,
},
["Misiles de fuego vil"] = {
241497,
241498,
241503,
241506,
241507,
241508,
253912,
253914,
},
["Brecha de Tormenta vil"] = {
241499,
241500,
},
["Fragmento adhesivo"] = {
241505,
241510,
},
["Desplegar matriz de reconstitución"] = {
241512,
},
["Ponle un anillo"] = {
241519,
},
["Comprobación de furia"] = {
241520,
},
["Reconstitución angustiosa"] = {
241521,
},
["Comprobación de púa de cristal"] = {
241522,
},
["Angustia explosiva"] = {
241524,
},
["Objetivo completado: Audiencia con lady Katherine"] = {
241525,
},
["Teletransporte a Tol Dagor"] = {
241526,
},
["Arsenal: armas de Gladiador cataclísmico"] = {
241527,
},
["Arsenal: armas de Gladiador mortal"] = {
241528,
},
["Arsenal: armas de Gladiador furioso"] = {
241529,
},
["Arsenal: armas de Gladiador odioso"] = {
241530,
},
["Arsenal: armas de Gladiador incansable"] = {
241531,
},
["Arsenal: armas de Gladiador implacable"] = {
241532,
},
["Arsenal: armas de Gladiador sañoso"] = {
241533,
},
["Arsenal: armas de Gladiador colérico"] = {
241534,
},
["No me puedes robar el cielo"] = {
241539,
241541,
},
["Tótem de Norgabbon"] = {
241542,
241553,
},
["Flecha del Vacío"] = {
241544,
243388,
253232,
306756,
306758,
306861,
},
["Eclosionar huevo mítico azul"] = {
241558,
},
["Eclosionar huevos míticos verdes"] = {
241559,
},
["Eclosionar renacuajo múrloc azul mítico"] = {
241562,
},
["Eclosionar renacuajo múrloc verde mítico"] = {
241563,
},
["Absorbiendo conocimiento"] = {
241567,
241575,
245143,
245144,
245145,
245146,
},
["Detección de reflector"] = {
241572,
},
["Chorreando"] = {
241573,
241574,
},
["Fuente espiritual"] = {
241576,
241577,
1260511,
1260565,
1260670,
1260677,
1260680,
},
["Reiniciar reto"] = {
241579,
},
["Iniciar ola 2"] = {
241580,
},
["Iniciar ola 3"] = {
241582,
},
["Iniciar ola 4"] = {
241583,
},
["Reto completado"] = {
241586,
},
["Fijar enfermo"] = {
241600,
},
["Marcar cultor"] = {
241601,
241602,
},
["Emisión podrida"] = {
241603,
},
["Crescendo"] = {
241606,
328214,
328217,
330723,
336161,
336162,
336396,
336444,
341662,
341663,
351734,
},
["Presencia abrasadora"] = {
241607,
241609,
251800,
251801,
251802,
1258480,
1258481,
1258482,
},
["Fatalidad apremiante"] = {
241622,
},
["Energía virulenta"] = {
241625,
241626,
},
["Aguas densas"] = {
241637,
},
["Ráfaga de condensación"] = {
241638,
241639,
241641,
241642,
242699,
242700,
},
["Modificación de escala de -40% a -60%"] = {
241643,
},
["Invocar baliza"] = {
241647,
248612,
},
["Vórtice de sueños"] = {
241649,
241663,
},
["Glifo de Súcubo de las Sombras"] = {
241658,
},
["Portal al Sagrario de Alturus"] = {
241659,
},
["Portal a Karazhan"] = {
241660,
},
["Linaje de Senegos"] = {
241670,
241684,
},
["Agua salpicada"] = {
241680,
},
["Protección de la Corte"] = {
241695,
241699,
},
["Inicio de evento"] = {
241696,
},
["Purgar Arcano"] = {
241700,
},
["Almasombría"] = {
241701,
241718,
},
["Almasombría desestabilizado"] = {
241702,
242074,
},
["Campo de inquina"] = {
241709,
},
["Piedra de agua"] = {
241710,
},
["Reacción Arcana"] = {
241711,
},
["Fijar fragmentación espontánea"] = {
241713,
241727,
},
["Furia de Jormog"] = {
241719,
},
["Mirada ciega de Illidan"] = {
241721,
},
["Truco de vuelo de RPP"] = {
241726,
},
["Alma devastada"] = {
241729,
},
["Parte 2 de conversación de escolta de Lasan y Mayla fase 5"] = {
241730,
},
["Maldición de Gul'dan"] = {
241742,
},
["Conversación de presentación de Harjatan"] = {
241744,
},
["Dresanoth oculto"] = {
241747,
241777,
},
["Búho Alalunar"] = {
241754,
},
["Ruta de vuelo de la Costa Abrupta"] = {
241761,
},
["Orbe de jade"] = {
241762,
241765,
241770,
241771,
},
["Visión maldita"] = {
241768,
279058,
},
["Aullido sobrenatural"] = {
241772,
251341,
300858,
},
["Colmillos vilificados"] = {
241778,
},
["Lanza de las Valkyras"] = {
241779,
241783,
241800,
241802,
},
["Exterminadores"] = {
241781,
241821,
241826,
},
["Cosmético: estado de pesadilla"] = {
241782,
},
["Invocar a Alleria"] = {
241786,
251382,
251384,
258930,
258931,
439073,
468564,
1233163,
1233164,
},
["Acometida tenaz"] = {
241792,
241793,
},
["Marcar clones"] = {
241805,
312135,
367420,
369420,
369425,
369426,
369428,
369429,
},
["Convocar falla de Vacío"] = {
241812,
},
["Espíritu del lobohalcón"] = {
241813,
},
["Conversación de fase 5"] = {
241819,
},
["Sombra asfixiante"] = {
241822,
1271341,
},
["Guía de Talanji"] = {
241824,
241827,
242590,
},
["Pisotón arrollador"] = {
241828,
},
["Escoltar a Talanji"] = {
241830,
241832,
257091,
},
["Atuendo previo al concurso"] = {
241834,
},
["Luz estelar de Celumbra"] = {
241835,
},
["Sombra de Celumbra"] = {
241836,
},
["Inmundicia atufante"] = {
241837,
241838,
243777,
},
["En el escenario"] = {
241844,
243100,
243530,
},
["Protocolo de sedación de sueño"] = {
241845,
},
["Valkyra"] = {
241847,
},
["Teletransporte a la izquierda del escenario"] = {
241848,
},
["Teletransporte a la derecha del escenario"] = {
241865,
},
["Votando"] = {
241866,
},
["Azote de huesos"] = {
241867,
},
["Votar por participante A"] = {
241868,
},
["Votar por participante B"] = {
241870,
},
["Pezuña de hierro"] = {
241882,
241883,
258801,
},
["Vacío susurrante"] = {
241884,
},
["¡Vota!"] = {
241886,
},
["Cuerno caótico"] = {
241890,
},
["Equino de caos"] = {
241891,
},
["Chamán Crin de Río"] = {
241895,
},
["Demostración de fuerza"] = {
241898,
241899,
241906,
241908,
339818,
339825,
385842,
385843,
},
["Invocar a Almasombría"] = {
241901,
},
["Ojo del Kirin Tor"] = {
241910,
241911,
},
["Círculo de selección izquierdo"] = {
241912,
},
["Círculo de selección derecho"] = {
241913,
},
["Abrazo amargo"] = {
241924,
},
["Celadora"] = {
241927,
241929,
241930,
},
["Inyectar huevos"] = {
241939,
241940,
},
["Ráfaga de crías"] = {
241941,
241944,
},
["Latido rápido"] = {
241942,
},
["Hielahuesos"] = {
241943,
},
["¡El gigante ha despertado!"] = {
241957,
},
["Usando el simulador de invasión de la Legión"] = {
241968,
},
["Antigravedad"] = {
241971,
1226703,
},
["Cañón vil"] = {
241974,
241975,
241977,
},
["Contendiente - Limpieza"] = {
241976,
},
["Motores a tope"] = {
241978,
},
["Antorcha de cremación"] = {
241992,
250353,
},
["Montar disco"] = {
241993,
},
["Ráfaga de chi inmortal"] = {
242007,
242011,
},
["Guardián de tumbas"] = {
242010,
},
["Nova de Fríosombra"] = {
242021,
242023,
},
["Transformar en huevo adolorido"] = {
242027,
},
["Transformar en huevo empapado"] = {
242030,
},
["Transformar en huevo enfermo"] = {
242031,
},
["Invocar reflejo de las Sombras: erupción"] = {
242032,
},
["Babas cáusticas"] = {
242033,
256362,
276945,
276946,
294552,
294553,
308932,
},
["Aura de huevo adolorido"] = {
242039,
},
["Aura de huevo empapado"] = {
242040,
},
["Aura de huevo enfermo"] = {
242041,
},
["Hijo de Skum"] = {
242047,
},
["Potenciado rúnico"] = {
242057,
},
["Objeto - Caballero de la Muerte T20 Escarcha 2P Bonificación"] = {
242058,
},
["Objeto - Caballero de la Muerte T20 Escarcha 4P Bonificación"] = {
242063,
},
["Objeto - Caballero de la Muerte T20 Profano 2P Bonificación"] = {
242064,
},
["Mirada de caos"] = {
242069,
242077,
309817,
309821,
309826,
},
["Forma de búho espiritual"] = {
242070,
242072,
242105,
242110,
},
["¡Diablillos!"] = {
242071,
242073,
242075,
253692,
253693,
253696,
},
["Participante de la izquierda"] = {
242086,
},
["Participante de la derecha"] = {
242087,
},
["Teletransporte al centro del escenario"] = {
242091,
},
["Aegis Safety Clear"] = {
242097,
},
["Explosión de fuego apocalíptico"] = {
242102,
242145,
},
["Title Card"] = {
242127,
},
["Coger piedra del vindicador"] = {
242143,
},
["Premio de consolación"] = {
242149,
},
["Ráfaga cáustica"] = {
242153,
242156,
242157,
242161,
242162,
1318849,
1318850,
1318851,
},
["Parentesco híbrido"] = {
242155,
},
["Montar en vehículo de Daglop"] = {
242163,
},
["Misiones del mundo de Costa Abrupta"] = {
242180,
},
["Luz flagelante"] = {
242185,
250340,
},
["Golpear estalactita"] = {
242187,
243674,
243692,
},
["Piel infernal"] = {
242207,
242209,
},
["Cenizas infernales"] = {
242215,
242218,
},
["Sigilo de versatilidad"] = {
242230,
},
["Aceleración astral"] = {
242232,
1299499,
1299500,
1299501,
},
["Item - Hunter T20 Marksmanship 4P Bonus"] = {
242241,
},
["Puntería crítica"] = {
242243,
},
["Item - Mage T20 Arcane 2P Bonus"] = {
242246,
},
["Presencia mortal"] = {
242247,
},
["Masivo crítico"] = {
242251,
},
["Masa congelada"] = {
242253,
},
["Protección de vengador"] = {
242265,
},
["Item - Rogue T20 Assassination 4P Bonus"] = {
242274,
},
["Item - Rogue T20 Assassination 2P Bonus"] = {
242275,
},
["En la cabeza"] = {
242277,
471363,
1277558,
},
["Relámpago restallante"] = {
242286,
},
["Velocidad demoníaca"] = {
242292,
},
["Item - Warrior T20 Arms 4P Bonus"] = {
242297,
},
["Item - Warrior T20 Arms 2P Bonus"] = {
242298,
},
["Sed enfurecida"] = {
242300,
},
["Ira de protección"] = {
242303,
},
["Vagarruinas cibelino"] = {
242305,
},
["Caos de magma"] = {
242306,
242308,
242309,
},
["Activar dispositivo falso de El Exodar"] = {
242310,
},
["Tromba salada"] = {
242311,
242312,
242314,
},
["Floración fructífera"] = {
242315,
},
["Conciencia intranquila"] = {
242325,
242327,
424856,
},
["Carga espantosa"] = {
242326,
242328,
242329,
242330,
},
["División llameante"] = {
242358,
},
["Lanza llameante"] = {
242360,
299419,
},
["Invocar escupebilis"] = {
242379,
243167,
},
["Vientos de las Sombras"] = {
242382,
242388,
271868,
271869,
},
["Fase de las Sombras"] = {
242392,
},
["Barrera de llamas"] = {
242393,
426990,
467655,
467657,
},
["Escape de Vacío"] = {
242397,
242466,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador cruel de élite"] = {
242408,
242409,
},
["Indumentaria: conjunto de placas de tinieblas de Gladiador cruel"] = {
242410,
242411,
},
["Indumentaria: armadura de piel vil de Gladiador cruel de élite"] = {
242412,
242413,
},
["Indumentaria: armadura de piel vil de Gladiador cruel"] = {
242414,
242415,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador cruel de élite"] = {
242416,
242417,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador cruel"] = {
242418,
242419,
},
["Indumentaria: armadura de anillas de Gladiador cruel de élite"] = {
242420,
242421,
},
["Indumentaria: armadura de anillas de Gladiador cruel"] = {
242422,
242423,
},
["Indumentaria: armadura de seda de Gladiador cruel de élite"] = {
242424,
242425,
},
["Indumentaria: armadura de seda de Gladiador cruel"] = {
242426,
242427,
},
["Indumentaria: armadura de piel de hierro de Gladiador cruel de élite"] = {
242428,
242429,
},
["Indumentaria: armadura de piel de hierro de Gladiador cruel"] = {
242430,
242431,
},
["Indumentaria: conjunto escamado de Gladiador cruel de élite"] = {
242432,
242433,
},
["Indumentaria: conjunto escamado de Gladiador cruel"] = {
242434,
242435,
},
["Indumentaria: armadura de satén de Gladiador cruel de élite"] = {
242436,
242437,
},
["Indumentaria: armadura de satén de Gladiador cruel"] = {
242438,
242439,
},
["Indumentaria: armadura de cuero de Gladiador cruel de élite"] = {
242440,
242441,
},
["Indumentaria: armadura de cuero de Gladiador cruel"] = {
242442,
242443,
},
["Indumentaria: armadura de cota guarnecida de Gladiador cruel de élite"] = {
242444,
242445,
},
["Indumentaria: armadura de cota guarnecida de Gladiador cruel"] = {
242446,
242447,
},
["Indumentaria: armadura de tejido vil de Gladiador cruel de élite"] = {
242448,
242449,
},
["Indumentaria: armadura de tejido vil de Gladiador cruel"] = {
242450,
242451,
},
["Indumentaria: conjunto de placas de Gladiador cruel de élite"] = {
242452,
242453,
},
["Indumentaria: conjunto de placas de Gladiador cruel"] = {
242454,
242455,
},
["Abrazo del mar"] = {
242459,
242460,
242461,
242462,
242463,
242464,
242465,
242467,
242474,
303301,
},
["Galleta para animales"] = {
242473,
},
["Exudar Sombras"] = {
242475,
242476,
},
["Aceite de pétalo vil"] = {
242477,
},
["Descarga resplandeciente"] = {
242481,
},
["Golpe envenenador"] = {
242488,
257436,
257437,
},
["Grito de las almas perdidas"] = {
242494,
},
["Toxina incesante"] = {
242497,
},
["Indumentaria: conjunto de placas de tinieblas de Combatiente cruel"] = {
242498,
242499,
},
["Indumentaria: armadura de piel vil de Combatiente cruel"] = {
242500,
242501,
},
["Indumentaria: armadura de pellejo de dragón de Combatiente cruel"] = {
242502,
242503,
},
["Indumentaria: armadura de anillas de Combatiente cruel"] = {
242504,
242505,
},
["Indumentaria: armadura de seda de Combatiente cruel"] = {
242506,
242507,
},
["Indumentaria: armadura de piel de hierro de Combatiente cruel"] = {
242508,
242509,
},
["Indumentaria: conjunto escamado de Combatiente cruel"] = {
242510,
242511,
},
["Indumentaria: armadura de satén de Combatiente cruel"] = {
242512,
242513,
},
["Indumentaria: armadura de cuero de Combatiente cruel"] = {
242514,
242515,
},
["Indumentaria: armadura de cota guarnecida de Combatiente cruel"] = {
242516,
242517,
},
["Indumentaria: armadura de tejido vil de Combatiente cruel"] = {
242518,
242519,
},
["Indumentaria: conjunto de placas de Combatiente cruel"] = {
242520,
242521,
},
["Confirmación"] = {
242522,
310190,
311572,
313504,
313505,
372077,
372094,
},
["Ritmo acelerado"] = {
242523,
242527,
},
["Terror de las profundidades"] = {
242524,
242525,
246560,
251526,
251531,
270625,
275621,
278286,
279897,
279901,
313231,
313241,
313242,
313244,
1233592,
1233594,
1233595,
1233596,
1234397,
1234398,
1234399,
1234400,
1234401,
1261118,
},
["Rescatar cachorros"] = {
242529,
242727,
},
["Bandera de la Horda visual brillante"] = {
242539,
},
["Cáliz de luz de luna"] = {
242541,
},
["Infusión lunar"] = {
242543,
},
["Cosmético de hierba vilificada"] = {
242546,
},
["Estragos del Vacío"] = {
242547,
1237157,
1263342,
},
["Trueno de rectitud"] = {
242548,
},
["Enfoque vil"] = {
242551,
1215355,
1215360,
1215387,
1215388,
1215708,
},
["Prisión de sangre"] = {
242552,
},
["Tormenta de gujas umbrías"] = {
242553,
242556,
242561,
364271,
},
["Gujas umbrías devastadoras"] = {
242557,
},
["Desplegar objetivos terrestres"] = {
242559,
242787,
},
["Bandera de la Alianza visual brillante"] = {
242562,
},
["Cambio de mundo parcial"] = {
242569,
},
["Búho espectral"] = {
242570,
},
["Descarga espectral"] = {
242571,
255999,
270493,
315076,
318773,
388741,
1295122,
1295125,
},
["Orbe de inmolación"] = {
242574,
242576,
242577,
242578,
},
["Diablillo fugitivo"] = {
242587,
242588,
242589,
242594,
},
["Acechador vil fugitivo"] = {
242591,
242592,
242593,
},
["Escape demoníaco"] = {
242595,
252309,
},
["Busto parlante de Arkhaan"] = {
242596,
},
["Cúmulo abisal"] = {
242598,
242627,
},
["Insignia del Ocaso de la Legión superior"] = {
242603,
},
["Vigor demoníaco"] = {
242611,
242612,
},
["Fragmento de vigor"] = {
242613,
242614,
243627,
243628,
243629,
243630,
244584,
244585,
244586,
244587,
},
["Gracia de los creadores"] = {
242616,
242617,
},
["Baluarte de gracia"] = {
242618,
},
["Matriz purificadora"] = {
242619,
},
["Mano inspiradora"] = {
242622,
248747,
},
["Maquinaciones fructíferas"] = {
242623,
},
["Astucia del Impostor"] = {
242628,
242629,
242630,
},
["Aura oculta de Fijar enfermo"] = {
242631,
},
["Guerreros robados visibles"] = {
242634,
},
["Angustia sobrecogedora"] = {
242641,
},
["Toque febril"] = {
242650,
},
["Repiqueteo"] = {
242652,
},
["Fuera"] = {
242656,
},
["Aura de última llamada"] = {
242657,
242658,
},
["Teletransportarse al centro de la arena"] = {
242659,
},
["Almas desvaídas"] = {
242661,
},
["Blop"] = {
242664,
242665,
242671,
242672,
242678,
},
["Blopi"] = {
242666,
},
["El Círculo del Valor"] = {
242667,
},
["Invocar montura de Talanji"] = {
242682,
},
["Disipando manifestación"] = {
242689,
255460,
},
["Derrame de Vacío"] = {
242691,
242692,
},
["Disipar sombras"] = {
242695,
},
["Aliento de Fuego potenciado"] = {
242698,
},
["Corte de mente"] = {
242704,
243289,
},
["Susurro de las Sombras"] = {
242707,
},
["Mirada siniestra"] = {
242708,
242709,
242710,
242713,
},
["Erupción Sagrada"] = {
242715,
},
["Invocación de Arkhaan"] = {
242716,
},
["Invocación de Alleria"] = {
242718,
},
["Refuerzos rápidos"] = {
242722,
},
["Alarido aterrador"] = {
242724,
303543,
},
["Fuerzas de choque"] = {
242725,
242731,
242732,
242736,
242737,
242738,
},
["Rey Anduin"] = {
242726,
},
["Tajo de garfas"] = {
242735,
263144,
271873,
386107,
},
["Incendiado"] = {
242745,
375554,
1264205,
},
["Destino: Superficie de Argus"] = {
242746,
244805,
},
["Quitar hombros"] = {
242748,
},
["Quitar yelmo"] = {
242749,
353385,
},
["Quitar escudo"] = {
242750,
},
["Tosco guardia vil"] = {
242751,
242752,
242753,
},
["Escudo de vengador superior"] = {
242754,
242757,
},
["Colisión leñosa"] = {
242760,
},
["Protectores del Anillo de la Tierra"] = {
242761,
242762,
242763,
},
["Asesinos de Ravenholdt"] = {
242764,
242765,
242766,
},
["Elección de zona de Kul Tiras"] = {
242771,
},
["Raíces viles"] = {
242772,
242779,
242792,
333214,
333217,
},
["Sacerdote encapuchado"] = {
242776,
242777,
242778,
},
["Cruzados de la Mano de Plata"] = {
242781,
242782,
242783,
},
["Destino: Eredath"] = {
242784,
244809,
},
["Tromba santificada"] = {
242785,
242786,
},
["Maestros de la Serenidad"] = {
242789,
242790,
242791,
},
["Guardianes del Kirin Tor"] = {
242793,
242794,
242795,
},
["Eco de Ohn'ara"] = {
242798,
},
["Cazadoras Nocheterna"] = {
242802,
242803,
242804,
},
["Ilusión: Tiranía demoníaca"] = {
242806,
242835,
},
["Celadores de la Arboleda"] = {
242807,
242809,
242810,
},
["Destino: Núcleo del mundo"] = {
242808,
244810,
},
["Mil latigazos"] = {
242815,
242816,
},
["Escarchadores de la Espada de Ébano"] = {
242817,
242819,
242820,
},
["¡Descubrir!"] = {
242826,
},
["Paliza temible"] = {
242828,
},
["Glándulas viles abultadas"] = {
242830,
},
["Paso del cuervo"] = {
242843,
242844,
},
["Modificar escala 175%"] = {
242845,
},
["Infusión del Vacío"] = {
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
448157,
450088,
450089,
450090,
450093,
450612,
1214612,
1223874,
1232782,
1245960,
1248229,
1252641,
1252642,
1262508,
1264223,
1264229,
1266838,
1271081,
1287333,
1287336,
1287358,
},
["Enloquecido por el Vacío"] = {
242853,
},
["Curando"] = {
242870,
},
["Tiempo de reutilización del Sentinax"] = {
242872,
},
["La tormenta vil"] = {
242873,
},
["Cuernoviejo Monte Alto"] = {
242874,
},
["Corresueños salvaje"] = {
242875,
},
["Expulsión sangrienta"] = {
242877,
1302013,
1302048,
1302695,
},
["Hipogrifo Alanube"] = {
242881,
},
["Alatormenta Valarjar"] = {
242882,
},
["Zorro de guerra sañoso"] = {
242896,
242897,
},
["Salva de ráfagas de las Sombras"] = {
242901,
},
["Furia de arco"] = {
242903,
242905,
},
["Baquetas"] = {
242908,
},
["Esporas descarriadas"] = {
242916,
},
["Haz abrasador"] = {
242918,
242920,
1294422,
},
["Peligro: Tormenta visual"] = {
242919,
},
["Abanico de cuchillos virulentos"] = {
242926,
},
["Micrófono"] = {
242932,
},
["Azote de múrloc"] = {
242945,
242946,
},
["Corrupción potenciada"] = {
242954,
318970,
},
["Descarga demoníaca"] = {
242955,
418539,
},
["Drenar alma superior"] = {
242956,
},
["Uno con el Vacío"] = {
242962,
242963,
},
["Relámpago de tormenta vil"] = {
242974,
242979,
242982,
243869,
243886,
243889,
},
["Platillo mágico"] = {
242975,
},
["Platillo eliminado"] = {
242976,
242977,
},
["Bajo maldición sangrienta"] = {
242988,
},
["Dark Solitude Safety Clear"] = {
242991,
},
["Refuerzos"] = {
242992,
242993,
},
["Niebla pútrida"] = {
243004,
},
["Completando construcción"] = {
243007,
243008,
243009,
},
["Conversation DNT"] = {
243013,
},
["Prevention Aura DNT"] = {
243014,
243015,
},
["Abrazo de Alleria"] = {
243019,
243020,
245314,
253055,
253056,
253057,
},
["Gusano mental del amante de enigmas"] = {
243025,
},
["Fel Titan Intro VO"] = {
243036,
},
["Set Can't Talk to 1"] = {
243040,
},
["Set Can't Talk to 0"] = {
243041,
},
["Captain Yathae Becomes Active Conversation"] = {
243044,
},
["Descargas abrasadoras"] = {
243046,
423885,
1280879,
},
["Lunaspyre Becomes Active Conversation"] = {
243047,
},
["Ultimate Time Conversation"] = {
243048,
},
["Kasparian Kill Conversation A"] = {
243051,
},
["Kasparian Kill Conversation B"] = {
243052,
},
["Kasparian Kill Conversation C"] = {
243053,
},
["Teletransporte a Cuevas de los Lamentos"] = {
243054,
},
["Caparazón endurecido por la sal"] = {
243055,
},
["MoonStrike Kill Conversation A"] = {
243056,
},
["MoonStrike Kill Conversation B"] = {
243057,
},
["MoonStrike Kill Conversation C"] = {
243058,
},
["Lunaspyre Kill Conversation A"] = {
243059,
},
["Lunaspyre Kill Conversation B"] = {
243060,
},
["Lunaspyre Kill Conversation C"] = {
243061,
},
["Summon Unstable Portal Boss DNT"] = {
243064,
243065,
},
["Atadura inestable"] = {
243069,
},
["Victory Conversation"] = {
243071,
},
["Relámpago sísmico"] = {
243073,
},
["Rastreador de cementerio"] = {
243087,
},
["Bailando"] = {
243089,
305757,
307537,
},
["Fin de disolver de sombra de Mephistroth"] = {
243090,
},
["Líder de escuadrón"] = {
243097,
243103,
243105,
},
["Desplegar escuadrón 1"] = {
243099,
},
["Teletransporte fuera del escenario"] = {
243101,
243528,
248241,
248242,
},
["Desplegar escuadrón 2"] = {
243102,
},
["Desplegar escuadrón 3"] = {
243104,
},
["Líder de escuadrón - APARICIONES NO COMPLETADAS, USAR POR TU CUENTA Y RIESGO"] = {
243106,
},
["Floración explosiva"] = {
243109,
},
["Aura de muerte de Emisión podrida"] = {
243115,
},
["Lanzar Garrote"] = {
243124,
243153,
},
["Murciélago vil huérfano"] = {
243136,
},
["Ritmo en el cuerpo"] = {
243138,
246050,
},
["Apariencia de Celadora"] = {
243139,
},
["Portal de Tehd"] = {
243172,
},
["Sombras hendientes"] = {
243173,
},
["Viejo K'zlotec"] = {
243181,
243186,
},
["Gracia de danzante de espadas"] = {
243188,
},
["Conocimientos perdidos descubiertos"] = {
243189,
},
["Agresivo"] = {
243192,
243193,
243557,
243559,
},
["Guitarra"] = {
243196,
},
["Odyn"] = {
243199,
},
["Dragón de tormenta de Gladiador demoníaco"] = {
243201,
},
["Resguardo del Ocaso de la Legión"] = {
243202,
},
["Piedra lunar creciente"] = {
243208,
},
["Limpiador afanado"] = {
243209,
243222,
},
["Cañón de cólera"] = {
243211,
243235,
243437,
},
["Invocar trol de sangre"] = {
243213,
},
["K'zlotec escamado"] = {
243216,
},
["Desdén de Helya"] = {
243223,
},
["Promoción militar: el jugador ha matado a un enemigo"] = {
243225,
},
["Promoción militar"] = {
243226,
439403,
},
["Elixir de matanza sublime de demonios"] = {
243227,
},
["Gloria de Odyn"] = {
243228,
},
["Oficial"] = {
243230,
},
["Saliva imbuida de vileza"] = {
243238,
},
["Estandarte del Ocaso de la Legión"] = {
243240,
},
["Una serie de novelas románticas tórridas"] = {
243244,
},
["Fragmento dimensional extraño"] = {
243246,
},
["Parche elegante"] = {
243247,
},
["Invocar barril de parches"] = {
243248,
},
["Rastreador de parches elegantes"] = {
243249,
},
["Ligeramente entretenido"] = {
243256,
},
["Moderadamente estimulado"] = {
243258,
},
["Bastante emocionado"] = {
243259,
},
["Totalmente enardecido"] = {
243261,
},
["Potenciación de Elune"] = {
243262,
},
["Piedra de fatalidad"] = {
243265,
},
["Luz de Velen"] = {
243267,
1227286,
},
["Teletransporte a: Isla Bruma Azur"] = {
243270,
247215,
247217,
},
["Antídoto del contagio"] = {
243277,
},
["Furia de las Eras"] = {
243290,
347490,
},
["Cercenador vil"] = {
243292,
243293,
243294,
243295,
243296,
243297,
},
["Latigazo de dominación"] = {
243298,
360372,
},
["13.º aniversario de WoW"] = {
243305,
},
["Virtos"] = {
243308,
},
["Promoción militar: ascender generales"] = {
243309,
},
["Teletransporte a Punto de Éxodo"] = {
243310,
254664,
},
["General del frente de batalla"] = {
243311,
},
["Espíritus eredar tras la muerte"] = {
243314,
},
["Stage 2 Room 1 Conversation"] = {
243316,
},
["Traje de trogg"] = {
243317,
},
["Bony Xuk Backup DNT"] = {
243318,
},
["Traje de jabaespín"] = {
243319,
},
["Disfraz de yeti mecánico tranquilo"] = {
243321,
},
["Afilar arma"] = {
243322,
322749,
322762,
333484,
369521,
},
["Oso de batalla marrón"] = {
243323,
},
["Lanzar ficha"] = {
243325,
},
["Formación de guerra"] = {
243327,
},
["Espíritus de las Sombras"] = {
243329,
243330,
243331,
},
["All Phases [DNT]"] = {
243335,
},
["Portal al Mando de Vanguardia"] = {
243337,
243340,
},
["Portal: Mando de Vanguardia"] = {
243338,
},
["Teletransporte a Fin del Triunvirato"] = {
243339,
},
["Ocaso de la Legión"] = {
243341,
},
["Campana del barco"] = {
243342,
},
["Baliza de ataque"] = {
243345,
243350,
243351,
243352,
243353,
},
["Terror fusionado"] = {
243346,
},
["Terror abrumador"] = {
243349,
},
["Enseña esa sonrisa"] = {
243355,
},
["Arsenal: armamento de la Espada de Ébano"] = {
243366,
},
["Arsenal: armamento de la Mano de Plata"] = {
243367,
},
["Ping Player Aura - 10 seconds DNT"] = {
243368,
},
["Larry Test, Lightbloom"] = {
243372,
},
["Acometida del Vacío"] = {
243392,
276779,
276780,
1272422,
1272778,
},
["Cepo de las Sombras"] = {
243395,
243396,
},
["Invocar masa de fragmentos del vacío"] = {
243403,
},
["Invocar reflejo de las Sombras: desesperanza"] = {
243404,
},
["Azotador fortalecedor"] = {
243406,
},
["Invocar reflejo de las Sombras: malignidad"] = {
243407,
},
["Invocar reflejo de las Sombras: lamento"] = {
243408,
},
["Aura de Naturaleza"] = {
243425,
243427,
243428,
243433,
},
["Invocar prole de cuernoatroz"] = {
243426,
274348,
},
["Llamas desactivadas"] = {
243429,
},
["Play Scene - Val'sharah Legion Ship"] = {
243430,
},
["Alcance de Taeshalach"] = {
243431,
244675,
245990,
252584,
},
["Prole de cuernoatroz"] = {
243432,
243434,
},
["The Beam (DNT)"] = {
243436,
},
["Agua clara"] = {
243440,
},
["Activador de susurro"] = {
243441,
243442,
},
["Explosión de seguridad de la piedra del vindicador"] = {
243443,
},
["Guardián cuernoatroz"] = {
243445,
243446,
243447,
},
["Infección pútrida"] = {
243451,
243452,
},
["Marcar prole de cuernoatroz"] = {
243453,
},
["Bug 485783 - Positioner difference depending on caster 7.2"] = {
243457,
},
["Portal Trigger 01"] = {
243458,
},
["Whispers of a Frightened World Phasing"] = {
243462,
},
["Entrenamiento de cuernoatroz - Invocar vehículo"] = {
243475,
281189,
},
["Infusión caótica"] = {
243476,
243483,
330408,
},
["Hombre oso"] = {
243479,
243595,
},
["Conversación de guardián de Sholazar"] = {
243481,
243482,
},
["Crepusculín"] = {
243499,
},
["Noche"] = {
243502,
414789,
417680,
},
["Aceptar conversación"] = {
243507,
},
["Presencia del Vacío"] = {
243508,
431239,
434208,
},
["Vacío ineludible"] = {
243511,
},
["Buscaestelar luminoso"] = {
243512,
},
["¡Montar!"] = {
243520,
},
["Sombra giratoria"] = {
243529,
},
["Fuente de luz"] = {
243532,
},
["Mirar al Vacío"] = {
243535,
},
["Erupción persistente"] = {
243536,
},
["Aprender Tanque de guerra qiraji negro"] = {
243538,
},
["Orbe en erupción"] = {
243542,
},
["Teletransporte a Incursión de la Guardia de las Sombras"] = {
243543,
},
["Vista de espíritu"] = {
243544,
},
["Invocar diablillo humeante"] = {
243547,
},
["Facción"] = {
243548,
249707,
249751,
253673,
260913,
},
["Prueba de Estilo"] = {
243549,
470923,
},
["Destruir portal de la Legión"] = {
243550,
},
["Bruto de la Horda"] = {
243551,
281584,
},
["Selección de objetivo de Arrojar lanza"] = {
243552,
},
["Misiles Sagrados"] = {
243555,
},
["Llevar cesta de plantas"] = {
243569,
243572,
},
["Disparar dardo"] = {
243575,
1253745,
1262025,
1262367,
},
["Estrella de mar pegajosa"] = {
243576,
264742,
},
["Palomitas de maíz"] = {
243617,
},
["Bienvenidos a Zuldazar"] = {
243620,
273059,
},
["Esperanza persistente"] = {
243621,
},
["Malignidad persistente"] = {
243622,
},
["Debilitamiento maligno"] = {
243623,
},
["Lamento persistente"] = {
243624,
},
["Atracción de lamentos"] = {
243625,
243626,
},
["Runa mogu"] = {
243632,
248005,
248006,
248007,
248008,
248009,
248010,
248126,
},
["Runa mogu visual"] = {
243633,
250621,
},
["Llegada del teletransporte"] = {
243634,
243787,
259544,
},
["Caja celeste de espíritu"] = {
243635,
},
["Cementerio investigado"] = {
243638,
},
["Ur'zul encadenado"] = {
243651,
},
["Maligno vil"] = {
243652,
},
["Diezmar el alma"] = {
243653,
},
["Miedo amenazante"] = {
243654,
243670,
},
["No te quitaré los ojos de encima"] = {
243655,
},
["Misión de camorra JcJ"] = {
243673,
246267,
306738,
306739,
369856,
369857,
1286457,
},
["Ángeles"] = {
243677,
},
["Sujetar antorcha"] = {
243679,
247256,
261692,
261772,
282578,
314644,
318431,
406084,
424548,
424678,
430245,
},
["Modificación de escala de -25% a -35%"] = {
243685,
},
["Carcaj visual"] = {
243691,
},
["Invocar a Reade"] = {
243695,
},
["Entender lechúcico lunar"] = {
243697,
},
["Entrenamiento de combate de cuernoatroz"] = {
243698,
},
["Invocar maza"] = {
243701,
245271,
},
["Invocar a Abby Lewis"] = {
243704,
},
["Abby está cerca"] = {
243706,
},
["Rebuscando"] = {
243707,
243711,
1296412,
},
["Agarre oscuro"] = {
243716,
243717,
252360,
343504,
343509,
343521,
345832,
},
["Arsenal: gujas de guerra de Azzinoth"] = {
243721,
},
["Velonieve"] = {
243724,
396514,
},
["Reflejo en masa"] = {
243739,
},
["Activar aura de Burlar a la muerte"] = {
243748,
},
["Aura de estatua roja"] = {
243752,
252903,
},
["Aura de estatua azul"] = {
243753,
252902,
},
["Aura de estatua amarilla"] = {
243754,
252904,
},
["Elección de zona de Zandalar"] = {
243756,
},
["Azul"] = {
243761,
261138,
291522,
},
["Fin de disolver de Reflejo desesperado"] = {
243778,
},
["Credit - Agatha"] = {
243786,
},
["Sangrando"] = {
243791,
243792,
267064,
371794,
},
["Buscavenas saltador"] = {
243795,
},
["Bomba de volcán vil"] = {
243796,
},
["Explosión de volcán de vileza de arrabio"] = {
243797,
},
["Marcador de mapa"] = {
243801,
},
["Marcador de mapa (100 m)"] = {
243802,
},
["Destruir ídolo"] = {
243807,
},
["Escolta de convoy"] = {
243817,
},
["Invocar mascota de duelo favorita aleatoria"] = {
243819,
},
["Outro Scene (DNT)"] = {
243824,
},
["Defendiendo al capitán Martillo Largo"] = {
243826,
},
["Sprint aterrado"] = {
243830,
},
["Crecimiento rápido"] = {
243831,
243832,
246881,
282500,
319367,
338853,
347528,
353787,
353832,
353833,
353834,
},
["Alimentando..."] = {
243833,
244020,
274235,
},
["Las Muertes de Cromi"] = {
243836,
245930,
245947,
},
["Invocar cuernoatroz joven"] = {
243840,
},
["Cuernoatroz joven"] = {
243841,
},
["Campo de láser"] = {
243842,
},
["Centelleo de alma"] = {
243844,
243845,
},
["Entrenamiento de cuernoatroz - Teletransporte al abandonar vehículo"] = {
243848,
245697,
},
["Engendro conejo"] = {
243850,
},
["Alma maldita - Marcar"] = {
243852,
},
["Sudario de la Muerte"] = {
243853,
},
["Primera emboscada"] = {
243854,
},
["Activador inicial de escolta"] = {
243856,
},
["Disparando catapulta"] = {
243874,
},
["Segunda emboscada"] = {
243882,
},
["Volar en dracoleón"] = {
243885,
},
["Invocar a Yorrick"] = {
243887,
},
["Poni flotador azul"] = {
243888,
347874,
347887,
347891,
},
["Invocar a acechasombras"] = {
243890,
248305,
254588,
254589,
254590,
},
["Conversación: escoltar a Kaja"] = {
243892,
},
["Larva de garrapaterror"] = {
243902,
},
["Teletransporte a Andorhal"] = {
243905,
},
["Teletransporte a Stratholme"] = {
243907,
302185,
321674,
},
["Teletransporte al Pozo de la Eternidad"] = {
243911,
246179,
},
["Poni flotador naranja"] = {
243913,
},
["Poni flotador verde"] = {
243914,
},
["Reutilízame"] = {
243916,
},
["Teletransporte al Reposo del Dragón"] = {
243918,
247195,
247992,
},
["Pterrordáctilo"] = {
243919,
246244,
262818,
264306,
264307,
264731,
270258,
305241,
305242,
305243,
1266370,
},
["Maldición del alma esclava"] = {
243924,
},
["Acelerón de velocidad de poni flotador"] = {
243933,
},
["Salpicadura desvalijadora"] = {
243940,
244011,
},
["Corrupción insidiosa"] = {
243941,
},
["Cordura extraída"] = {
243942,
},
["Cuernoatroz"] = {
243944,
},
["Tomo de cordura desenredada"] = {
243952,
250998,
},
["Pirata temible"] = {
243955,
},
["Aura de control"] = {
243957,
243975,
},
["Dormido"] = {
243958,
246043,
385103,
},
["Molestando"] = {
243962,
299491,
326756,
},
["Solo en la oscuridad"] = {
243963,
244326,
336201,
},
["Tormento de llamas"] = {
243967,
243968,
},
["Tormento de sombras"] = {
243973,
243974,
},
["Tormento de Escarcha"] = {
243976,
243977,
},
["Tormento de energía vil"] = {
243979,
243980,
},
["Mundo en colapso"] = {
243983,
243984,
},
["Medallón Furia abrasadora"] = {
243988,
243991,
243992,
},
["Decapitado"] = {
243993,
},
["Demoledor empíreo"] = {
243994,
243996,
},
["Tromba de tormenta vil"] = {
244000,
244001,
244004,
},
["Erupción oscura"] = {
244006,
248642,
296751,
296753,
296754,
304316,
304321,
361553,
456712,
456713,
456715,
},
["Marcando..."] = {
244009,
},
["Invocar a Notley"] = {
244010,
283398,
},
["Brea llameante"] = {
244012,
255247,
255258,
255294,
255783,
255784,
255788,
396975,
},
["Palos fluorescentes verdes"] = {
244014,
246229,
},
["Palos fluorescentes morados"] = {
244015,
246218,
246228,
},
["Portal a Xoroth"] = {
244017,
244073,
244075,
244111,
244112,
244319,
244320,
244393,
244488,
248538,
254507,
254508,
257939,
},
["Guía del Profeta"] = {
244018,
},
["Oscuridad detonante"] = {
244021,
314777,
314792,
314796,
},
["Invocar a mascota de señor del Vacío"] = {
244022,
253698,
},
["Bombardeo de nave de mando"] = {
244030,
244031,
},
["Desgarro de llama"] = {
244033,
244208,
245463,
254654,
256216,
},
["Colmillo Oscuro esmeralda"] = {
244034,
244035,
},
["Instructor de siestas"] = {
244036,
},
["Presa marcada"] = {
244042,
244068,
244522,
257156,
322563,
},
["Invocar vagoneta A"] = {
244045,
},
["Invocar vagoneta B"] = {
244046,
},
["Invocar vagoneta C"] = {
244047,
},
["Favor del Destructor"] = {
244049,
244050,
},
["Crear equipo"] = {
244052,
285433,
},
["Toque de alma"] = {
244053,
251444,
332550,
},
["Succionar corrupción"] = {
244056,
244578,
},
["Prender corrupción"] = {
244057,
244471,
},
["Mirada desoladora"] = {
244064,
244441,
244442,
244768,
},
["Locura de El Traidor"] = {
244066,
244067,
},
["Peso de la oscuridad"] = {
244069,
244071,
244679,
254429,
254444,
340691,
340692,
},
["Cazador de las Sombras"] = {
244070,
252105,
},
["Toque de magma"] = {
244072,
244084,
244086,
244092,
244095,
244099,
244100,
249119,
249227,
249241,
},
["Reino físico"] = {
244074,
},
["Instructor Fuego lunar"] = {
244076,
},
["Instructor de baile"] = {
244079,
},
["Criatura - Invocar prole de cuernoatroz"] = {
244080,
},
["Aura fulgurante"] = {
244081,
},
["Temblor de pantalla"] = {
244088,
278233,
345525,
362049,
419124,
423303,
425482,
437959,
472050,
1226538,
1245710,
1251161,
1251162,
1251163,
1308245,
},
["Abrazo necrótico"] = {
244093,
244094,
244097,
},
["Blindaje grueso"] = {
244101,
},
["Frente de batalla de Los Baldíos: organizador diario"] = {
244102,
},
["Invocar a Rifu"] = {
244104,
},
["Esfera acuciante"] = {
244107,
244115,
244131,
244159,
254403,
},
["Entrenamiento de cuernoatroz - Reiniciar circuito"] = {
244117,
},
["Recuerdo de Tyrande"] = {
244120,
244134,
},
["Estado de gusano"] = {
244121,
},
["Portal a Rancora"] = {
244129,
244136,
244137,
244138,
244139,
244404,
244725,
244730,
244734,
246083,
246084,
248539,
254510,
254511,
257941,
},
["Detonación acuciante"] = {
244130,
251366,
258013,
},
["Bwu'ja inspirada"] = {
244140,
},
["Entrar en cápsula"] = {
244141,
},
["Cielo hostil"] = {
244143,
},
["Portal a Nathreza"] = {
244144,
244145,
244146,
244148,
244149,
244401,
246155,
246159,
248537,
254514,
254515,
257942,
},
["Prole del lechúcico lunar"] = {
244151,
244155,
244157,
244158,
},
["Aprender hechizo"] = {
244156,
244207,
246039,
435312,
},
["7.2.5 Raid World Boss - Bonus Roll Prompt"] = {
244164,
244165,
244166,
244182,
244183,
244184,
},
["7.2.5 Raid World Boss Bonus Roll"] = {
244168,
244170,
244171,
244185,
244186,
244187,
},
["Ataque psíquico"] = {
244172,
314077,
},
["Entrega aérea"] = {
244174,
291874,
291880,
291916,
291918,
291922,
291930,
361595,
361596,
371090,
381677,
384380,
},
["Alimentar a prole de lechúcico lunar"] = {
244188,
},
["Desactivar facción (equipo lila)"] = {
244192,
},
["Sobrescribir facción (equipo dorado)"] = {
244196,
},
["Runa de velocidad de carrera"] = {
244198,
468984,
1285615,
},
["Sopa de múrloc"] = {
244199,
},
["Invocar a Bwu'ja (Necrópolis)"] = {
244201,
},
["Brote de azucena calmante"] = {
244203,
251122,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador fiero de élite"] = {
244210,
244211,
},
["Indumentaria: armadura de placas de tinieblas de Combatiente fiero"] = {
244212,
244213,
},
["Indumentaria: armadura de placas de tinieblas de Gladiador fiero"] = {
244214,
244215,
},
["Indumentaria: armadura de piel vil de Gladiador fiero de élite"] = {
244216,
244217,
},
["Indumentaria: armadura de piel vil de Combatiente fiero"] = {
244218,
244219,
},
["Indumentaria: armadura de piel vil de Gladiador fiero"] = {
244220,
244221,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador fiero de élite"] = {
244222,
244223,
},
["Indumentaria: armadura de pellejo de dragón de Combatiente fiero"] = {
244224,
244225,
},
["Indumentaria: armadura de pellejo de dragón de Gladiador fiero"] = {
244226,
244227,
},
["Indumentaria: armadura de anillas de Gladiador fiero de élite"] = {
244228,
244229,
},
["Indumentaria: armadura de anillas de Combatiente fiero"] = {
244230,
244231,
},
["Indumentaria: armadura de anillas de Gladiador fiero"] = {
244232,
244233,
},
["Indumentaria: armadura de seda de Gladiador fiero de élite"] = {
244234,
244235,
},
["Indumentaria: armadura de seda de Combatiente fiero"] = {
244236,
244237,
},
["Indumentaria: armadura de seda de Gladiador fiero"] = {
244238,
244239,
},
["Indumentaria: armadura de piel de hierro de Gladiador fiero de élite"] = {
244240,
244241,
},
["Indumentaria: armadura de piel de hierro de Combatiente fiero"] = {
244242,
244243,
},
["Indumentaria: armadura de piel de hierro de Gladiador fiero"] = {
244244,
244245,
},
["Indumentaria: armadura escamada de Gladiador fiero de élite"] = {
244246,
244247,
},
["Indumentaria: armadura escamada de Combatiente fiero"] = {
244248,
244249,
},
["Indumentaria: armadura escamada de Gladiador fiero"] = {
244250,
244251,
},
["Indumentaria: armadura de satén de Gladiador fiero de élite"] = {
244252,
244253,
},
["Indumentaria: armadura de satén de Combatiente fiero"] = {
244254,
244255,
},
["Indumentaria: armadura de satén de Gladiador fiero"] = {
244256,
244257,
},
["Indumentaria: armadura de cuero de Combatiente fiero"] = {
244258,
244259,
},
["Indumentaria: armadura de cuero de Gladiador fiero de élite"] = {
244260,
244261,
},
["Indumentaria: armadura de cuero de Gladiador fiero"] = {
244262,
244263,
},
["Indumentaria: armadura de cota guarnecida de Gladiador fiero de élite"] = {
244264,
244265,
},
["Indumentaria: armadura de cota guarnecida de Combatiente fiero"] = {
244266,
244267,
},
["Indumentaria: armadura de cota guarnecida de Gladiador fiero"] = {
244268,
244269,
},
["Indumentaria: armadura de tejido vil de Gladiador fiero de élite"] = {
244270,
244271,
},
["Indumentaria: armadura de tejido vil de Combatiente fiero"] = {
244272,
244273,
},
["Indumentaria: armadura de tejido vil de Gladiador fiero"] = {
244274,
244275,
},
["Indumentaria: armadura de placas de Combatiente fiero"] = {
244276,
244279,
},
["Indumentaria: armadura de placas de Gladiador fiero de élite"] = {
244277,
244278,
},
["Indumentaria: armadura de placas de Gladiador fiero"] = {
244280,
244281,
},
["Escena de limpieza"] = {
244285,
},
["Domaenemigos"] = {
244291,
245458,
254655,
256224,
258686,
},
["Otorgar recursos de la sede (4000)"] = {
244301,
},
["Carga astilladora"] = {
244307,
245718,
245719,
},
["Teletransporte a las Minas de la Muerte"] = {
244311,
},
["Golpe forjador"] = {
244312,
254919,
257978,
},
["Mina de fuego"] = {
244313,
},
["Portal potenciado a Xoroth"] = {
244316,
244318,
244487,
},
["Trampa para espíritus"] = {
244322,
244323,
},
["Ojos del cazador de las Sombras"] = {
244324,
},
["Invocar a Rokhan"] = {
244325,
262138,
262139,
262140,
285776,
285777,
},
["Reverberación de llamas"] = {
244328,
},
["¿Campamento en disputa?"] = {
244333,
244702,
244703,
},
["Tercera emboscada"] = {
244334,
},
["Brillo de relámpagos"] = {
244339,
},
["Inspeccionar"] = {
244342,
258116,
324122,
324123,
324515,
324604,
330774,
331913,
395870,
396032,
410189,
412632,
464597,
},
["Lanzar juguete"] = {
244343,
296983,
},
["Cañón de bolsillo"] = {
244345,
},
["Activador final"] = {
244347,
},
["Juguete para mascotas - Pelota - Ven aquí"] = {
244349,
},
["Mantener a Bwu'ja (Necrópolis)"] = {
244351,
},
["Barrera destruida"] = {
244380,
},
["Bendición de Karabor"] = {
244381,
244386,
},
["Zarzas punzantes"] = {
244384,
},
["Crear activador de área"] = {
244385,
266929,
292439,
302808,
},
["Lesión psíquica"] = {
244388,
253306,
253417,
},
["Inyector vil"] = {
244390,
244414,
},
["La barrera se está rompiendo"] = {
244394,
245192,
},
["Tromba abrasadora"] = {
244395,
244398,
244400,
246360,
246368,
246369,
246373,
396865,
396866,
396868,
397100,
454867,
454868,
458147,
},
["Exterminio"] = {
244399,
244410,
244448,
244449,
245338,
245768,
245770,
245771,
245772,
245790,
246686,
246687,
246689,
246690,
246691,
252793,
252795,
252796,
252797,
252798,
254946,
254948,
315769,
387176,
387180,
454873,
456985,
457555,
},
["Desenlace del circuito de entrenamiento"] = {
244413,
},
["Entrenamiento de cuernoatroz - Circuito completado"] = {
244417,
},
["Pulso de caos"] = {
244418,
244419,
244420,
257972,
257973,
257974,
257976,
257977,
},
["Cambio umbrío"] = {
244433,
247576,
253819,
253825,
253826,
274665,
1290152,
},
["Ratricornio"] = {
244440,
},
["Arco de llamas"] = {
244443,
244714,
},
["Entrenamiento de cuernoatroz - Actualizar auras"] = {
244446,
},
["Plataforma al Nexo"] = {
244450,
},
["Llevar madera"] = {
244453,
258648,
268469,
329640,
},
["Plataforma a Xoroth"] = {
244454,
244455,
251144,
},
["Mascota segadora 50"] = {
244466,
},
["Retirado"] = {
244474,
},
["Determinación de alma"] = {
244475,
244619,
244633,
244634,
244637,
},
["Toque del abismo"] = {
244478,
298033,
299243,
},
["Palma del abismo"] = {
244479,
244483,
244503,
246133,
246134,
246135,
246136,
259980,
259982,
259984,
},
["Entrenamiento de cuernoatroz - Completado"] = {
244491,
},
["Antídoto tocado por la luna"] = {
244493,
244495,
244496,
247409,
},
["Vínculo de la nubecilla de maná: Páramos de Poniente"] = {
244502,
},
["Vínculo de la nubecilla de maná: Cuevas de los Lamentos"] = {
244506,
},
["Hermandad de los Sargerei"] = {
244509,
},
["Ola calmante"] = {
244510,
},
["Plataforma a Rancora"] = {
244512,
244515,
251145,
},
["Plataforma a Nathreza"] = {
244513,
245055,
245060,
251146,
},
["Infectado por el Vacío"] = {
244519,
251649,
296692,
300204,
304166,
307279,
},
["Prevención de Vis"] = {
244521,
},
["Tambor ceremonial"] = {
244524,
244527,
244528,
},
["Saludo de Rastakhan"] = {
244534,
258384,
},
["Conversación de aproximación al trono de Rastakhan"] = {
244535,
},
["Personaje con misión"] = {
244542,
},
["Invocar fruta espinosa"] = {
244545,
},
["Cromi"] = {
244549,
},
["¡El futuro!"] = {
244550,
},
["Bendición de Akunda - TEMP"] = {
244553,
},
["Muerte de remanente de almas"] = {
244558,
},
["Amar es morir completada"] = {
244568,
244569,
},
["Tambor de los espíritus"] = {
244573,
},
["Succionado"] = {
244583,
248819,
392253,
1244511,
},
["Residuo del Vacío"] = {
244588,
300847,
329575,
329577,
1251533,
1251534,
},
["Camino desolador"] = {
244589,
244767,
244825,
244831,
244833,
},
["Vileza caliente de magma"] = {
244590,
},
["Desafío"] = {
244594,
283789,
459803,
},
["Alma succionada"] = {
244595,
244600,
244615,
},
["Expulsión oscura"] = {
244599,
358241,
1290434,
},
["Vacío fusionado"] = {
244602,
246139,
1247018,
1277350,
},
["Ryuli - Clone Prevention Aura"] = {
244604,
},
["Ryuli Area Trigger Aura"] = {
244605,
},
["Invocar espíritu - Ritmo de tambor"] = {
244609,
},
["DEPURAR"] = {
244611,
},
["Llamas perpetuas"] = {
244612,
244613,
244661,
244664,
245153,
245211,
245277,
},
["Levantar escudo"] = {
244617,
},
["Liberar energía del Vacío"] = {
244618,
},
["Sujetar arma de asta en vertical"] = {
244622,
},
["Acribillar"] = {
244625,
244626,
244627,
257257,
269984,
405531,
1270419,
1296937,
},
["Potenciación de alma"] = {
244629,
338924,
338928,
347054,
347055,
347058,
353744,
353745,
356854,
356855,
},
["Dolor ardiente"] = {
244631,
},
["Aplicando bálsamo"] = {
244636,
246085,
376906,
431794,
1226636,
1238193,
},
["Vaticinio"] = {
244642,
253728,
342968,
345324,
345345,
384861,
384862,
384863,
384864,
384865,
},
["Invocar aparecido"] = {
244652,
244654,
244655,
257680,
},
["Máscara de Gee'dae"] = {
244658,
},
["Brasa de Azzinoth"] = {
244665,
},
["Boss DEBUG Script"] = {
244669,
},
["Visión de Gee'dae"] = {
244671,
},
["Arenas ralentizadoras"] = {
244672,
244707,
244726,
377838,
},
["Alleria contempla el Vacío"] = {
244673,
250677,
},
["Portal de transporte"] = {
244677,
244687,
244689,
244692,
244706,
245485,
245486,
246192,
246194,
},
["Enjambre de meteoritos"] = {
244678,
244680,
244686,
245767,
245769,
245919,
245920,
414433,
414436,
414437,
},
["Destello ardiente"] = {
244681,
245021,
},
["Técnica de Taeshalach"] = {
244688,
256208,
},
["Estela de llamas"] = {
244693,
244718,
244736,
247158,
254257,
},
["Afinar puntería"] = {
244696,
},
["Energía ganada"] = {
244697,
280467,
280557,
280572,
382062,
396431,
404561,
408411,
408446,
409574,
409579,
422983,
440613,
445999,
464949,
1217173,
},
["Teleport To Scenario DNT"] = {
244700,
},
["Invocar batería forjada por la Luz"] = {
244710,
255314,
255315,
},
["Pterrorala espectral"] = {
244712,
},
["Portal potenciado a Rancora"] = {
244717,
246081,
246082,
},
["Kil'jaeden Outro"] = {
244719,
246240,
},
["Lanzamiento de la IA - Abrir"] = {
244720,
244727,
244873,
244876,
246323,
},
["Eyección umbría"] = {
244731,
244732,
1269408,
1270212,
1272074,
1286735,
1286736,
1286737,
},
["Tormento de Khaz'goroth"] = {
244733,
250333,
259066,
},
["TBC Timewalking RAID Marker"] = {
244735,
},
["Luz penetrante"] = {
244738,
244739,
254302,
254303,
254312,
278236,
278237,
288488,
289128,
},
["Tormento de Norgannon"] = {
244740,
250334,
259069,
},
["Entrar en Zo'bal"] = {
244741,
},
["Drekal está cerca"] = {
244746,
},
["Invocar a Drekal"] = {
244747,
248832,
},
["Caza de las Sombras"] = {
244749,
246658,
},
["Oscuridad aulladora"] = {
244751,
245538,
},
["Vuelo a Zul'jan"] = {
244752,
269365,
},
["Oraciones de Arkhaan"] = {
244754,
244755,
244757,
244759,
244760,
244822,
},
["Tormento de Golganneth"] = {
244756,
249793,
259070,
},
["Conversación de Gallywix y Nathanos - El Zócalo"] = {
244765,
},
["Inicio de Ligado al alma"] = {
244766,
},
["Tentáculos umbríos"] = {
244769,
1263537,
1263538,
1263539,
1268722,
},
["Invocar tentáculos"] = {
244770,
245038,
},
["Tajo férreo"] = {
244776,
260651,
388897,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 01"] = {
244777,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 02"] = {
244778,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 03"] = {
244779,
},
["Area Farclip Override"] = {
244780,
245258,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Loot - Boss 04"] = {
244781,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 01"] = {
244782,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 02"] = {
244783,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 03"] = {
244784,
},
["Guja hambrienta"] = {
244785,
257938,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 04"] = {
244786,
},
["Busto parlante de Rokhan"] = {
244788,
},
["Entrenamiento de cuernoatroz - Abandono de vehículo - Marcar controlador"] = {
244791,
},
["Voluntad ardiente de Taeshalach"] = {
244792,
},
["\"Tu siguiente paso\" al abandonar"] = {
244796,
},
["Crías autostopistas"] = {
244797,
},
["Inferno oscurecedor"] = {
244798,
244801,
},
["Sustitución de animación: nuevo ebrio"] = {
244807,
282999,
},
["Campo de distorsión"] = {
244821,
244824,
},
["Agujas"] = {
244829,
244830,
340666,
340668,
},
["Vendaval abisal"] = {
244834,
},
["Vacío latente"] = {
244841,
244842,
244843,
428428,
1262521,
1262522,
1264181,
},
["Detonación cáustica"] = {
244853,
244864,
329748,
},
["Punición devastadora"] = {
244854,
244857,
244858,
},
["Embestida temeraria"] = {
244884,
244885,
},
["Égida corrupta"] = {
244894,
254022,
},
["Visiones de oscuridad"] = {
244895,
},
["Ritual renegado"] = {
244896,
252462,
},
["Catalizando presencia"] = {
244901,
244903,
},
["Emisor de Escudo vil"] = {
244902,
255140,
},
["Activar Escudo vil"] = {
244907,
},
["Perdición oscura"] = {
244911,
244913,
244917,
},
["Esencia parasitaria"] = {
244915,
244918,
246805,
},
["Azote del Vacío"] = {
244916,
248733,
255284,
429728,
1264576,
1264581,
1264583,
1271976,
1272295,
1280326,
},
["Conversación: Hacia las dunas"] = {
244919,
246649,
246651,
246652,
246665,
280354,
},
["Envoltura de seda vil"] = {
244926,
244942,
244946,
244948,
244949,
244952,
},
["Distorsión del Vacío"] = {
244934,
244940,
1242840,
1282348,
},
["Invocar tentáculos potenciados"] = {
244943,
245037,
},
["Invocar a piromántico"] = {
244944,
},
["Invocar a defensor"] = {
244947,
},
["Gran entrada"] = {
244950,
330708,
330709,
454769,
},
["Muro de lamentos"] = {
244953,
244954,
244955,
245001,
},
["Contador de refuerzos"] = {
244958,
},
["Llanuras Sinuosas"] = {
244960,
244961,
},
["El alma sigue su curso"] = {
244963,
},
["Arrastrando carro"] = {
244964,
},
["Núcleo del Vacío"] = {
244965,
1282247,
1282248,
1282250,
},
["Consumo de sombras"] = {
244966,
},
["Invocar núcleo del Vacío"] = {
244967,
},
["Sucumbir a la oscuridad"] = {
244968,
},
["Entregado al Vacío"] = {
244970,
},
["Establecer salud (aleatorio entre 15% y 55%)"] = {
244971,
},
["Establecer salud (aleatorio entre 65% y 85%)"] = {
244972,
},
["Orbe de alma"] = {
244977,
250944,
},
["Alma absorbida"] = {
244978,
},
["Activar talentos JcJ"] = {
244983,
},
["Anular plantar bomba"] = {
245003,
},
["Proc de Tentáculo del Vacío"] = {
245006,
},
["Piel resbaladiza"] = {
245009,
245012,
},
["Alma de Hoja de las Sombras"] = {
245011,
247509,
},
["Equilibrio del maestro cervecero"] = {
245013,
},
["Erupción latente"] = {
245014,
245018,
},
["Elección de loa de Nazmir"] = {
245019,
},
["Invocación sombría"] = {
245020,
422054,
},
["Vestigio Ardiente"] = {
245022,
245023,
},
["Fuego devastador"] = {
245027,
245033,
245085,
245103,
245292,
347928,
353513,
353514,
353515,
466990,
466991,
},
["Acumular Vacío"] = {
245028,
249346,
},
["Cuerdas de poder"] = {
245031,
245032,
245140,
},
["Impresionado"] = {
245034,
288933,
},
["Corromper"] = {
245040,
250623,
252250,
252255,
252256,
252257,
252310,
259032,
419144,
421922,
421923,
430443,
451395,
451396,
451397,
},
["Invocar ascua"] = {
245042,
245056,
245057,
},
["Explosión oscura potenciada"] = {
245045,
},
["Sanar grifo"] = {
245048,
},
["Crear código del Ejército de la Luz"] = {
245051,
},
["Invocar a la sombra"] = {
245052,
245054,
},
["Crear segunda misiva"] = {
245053,
},
["Destrucción oscura"] = {
245059,
245064,
341865,
},
["Fan aficionado"] = {
245063,
},
["Fan comprometido"] = {
245065,
},
["Fan acérrimo"] = {
245066,
},
["Penumbra hambrienta"] = {
245075,
},
["Cicatriz de las Sombras"] = {
245077,
245100,
245149,
245151,
},
["Portal: Templo Oscuro"] = {
245079,
245111,
245173,
245411,
},
["Retirar vagón de golfillos"] = {
245084,
},
["Polvoriento"] = {
245092,
308969,
330406,
},
["Ola demoníaca"] = {
245095,
},
["Liberando espíritu"] = {
245096,
254041,
},
["Fan número uno"] = {
245102,
},
["Sombras repugnantes"] = {
245104,
245118,
},
["Salto desde el escenario"] = {
245105,
246701,
246702,
470094,
470095,
470099,
470100,
},
["Embate devastador"] = {
245108,
447204,
447232,
447243,
1233583,
},
["Ruptura inmunda"] = {
245115,
},
["Recibiendo mensaje"] = {
245120,
},
["Descarga entrópica"] = {
245121,
246638,
253290,
371823,
371826,
1254928,
1269378,
},
["Selector de cañón"] = {
245124,
},
["Transformar cañón invisible"] = {
245125,
},
["Alzamiento de antaen"] = {
245132,
},
["Tromba de arena"] = {
245141,
},
["Tesoro maldito de Zem'lan"] = {
245147,
},
["Al público"] = {
245148,
},
["¡Yeaaaaah!"] = {
245152,
},
["¡Oooh yeah!"] = {
245154,
},
["¡Aaaaaaaaaaah!"] = {
245155,
},
["Luz imperecedera"] = {
245157,
},
["Mina entrópica"] = {
245159,
245161,
245304,
257262,
},
["Bajo"] = {
245160,
},
["Penumbra opresiva"] = {
245163,
245240,
},
["Fragmento de desesperación"] = {
245164,
245165,
245177,
1261647,
},
["Bola de Fuego en cadena"] = {
245166,
},
["Add Vignette Record Override Points DNT"] = {
245171,
},
["Invocar baliza de disrupción"] = {
245174,
255147,
},
["Abertura de desgarro del Vacío"] = {
245176,
},
["Desesperación rezumante"] = {
245178,
},
["En el Reposo del Dragón"] = {
245183,
},
["Crash Targeting Aura"] = {
245187,
},
["Crear piel resbaladiza"] = {
245195,
},
["Cielo del Vacío"] = {
245196,
1296936,
},
["Salto de fuego solar"] = {
245199,
251219,
},
["Marcar maza"] = {
245201,
},
["Cruzando"] = {
245205,
245213,
250841,
},
["Exterminación del Vacío"] = {
245206,
},
["Atacar a 2M"] = {
245207,
},
["Asumir el mando"] = {
245227,
245229,
},
["Ligado al alma - Mambu"] = {
245232,
},
["Ligado al alma - Gee'dae"] = {
245233,
},
["Desde el Vacío"] = {
245235,
245236,
247911,
},
["Remanente de angustia"] = {
245241,
245242,
245244,
249057,
249058,
1263543,
1263544,
1263545,
},
["Resonancia oscura"] = {
245246,
245247,
245487,
307357,
343089,
},
["Cancelar paseo por el Vacío"] = {
245248,
253034,
},
["Tomar el té"] = {
245251,
},
["Palidez sepulcral"] = {
245255,
},
["Cólera del Profeta"] = {
245262,
246222,
},
["Cosechando..."] = {
245269,
291485,
},
["Controlador de Vis de maza"] = {
245273,
},
["Cancelar controlador de Vis de maza"] = {
245274,
},
["Trampa de Vacío"] = {
245278,
245873,
246027,
470698,
},
["Colapso del Vacío"] = {
245280,
245282,
245347,
267008,
306881,
307632,
309466,
309771,
329569,
1228052,
},
["Pico de minero"] = {
245284,
},
["Aniquilación potenciada"] = {
245287,
245288,
245354,
},
["Exterminio potenciado"] = {
245294,
},
["Hervir sombras"] = {
245295,
255223,
},
["Tempestad abrasadora"] = {
245301,
246014,
254653,
256225,
},
["Tormenta de oscuridad"] = {
245307,
245337,
245350,
245444,
252861,
252919,
253020,
254018,
254574,
255232,
},
["Sospechoso"] = {
245308,
309746,
338580,
},
["Sirviendo té"] = {
245309,
},
["Colgado"] = {
245319,
},
["Salud de metal"] = {
245327,
},
["Cambio abisal"] = {
245332,
1223426,
},
["Aparición de Fingir muerte"] = {
245333,
312607,
337684,
},
["Escudo de orbe vil"] = {
245334,
},
["Bombardeo Sagrado"] = {
245335,
245336,
},
["Enfoque titánico"] = {
245346,
245704,
245825,
251086,
},
["Pulso titánico"] = {
245348,
245349,
},
["Secuelas del rebanacabezas Jo"] = {
245356,
},
["Desesperación creciente"] = {
245360,
245362,
329619,
329623,
336182,
},
["Pozo del Vacío"] = {
245361,
245365,
245373,
},
["Recuento de puntuaciones"] = {
245363,
},
["Gran tromba"] = {
245366,
245368,
},
["Capturar alebrillas"] = {
245367,
246096,
340097,
},
["Estandarte de mano izquierda"] = {
245369,
},
["Vértice Caída Oscura"] = {
245370,
245371,
250546,
250547,
},
["Modelo de artefacto de Paseo en el tiempo"] = {
245372,
},
["Haz de mojo"] = {
245375,
},
["Haz de barrera de mojo"] = {
245378,
},
["Activador de Cerca del barco"] = {
245380,
},
["Mortojo de Flynn"] = {
245381,
245619,
},
["Hoja tóxica"] = {
245388,
245389,
257281,
257282,
},
["Lamento de los naaru"] = {
245393,
245396,
248535,
1254256,
},
["¡Marcar para atacar!"] = {
245398,
},
["¡Al ataque!"] = {
245399,
245400,
277702,
292151,
292154,
354339,
392274,
392290,
392428,
392431,
392433,
432511,
444424,
1233584,
1262291,
},
["Cofre mediano"] = {
245418,
},
["Invocar controlador de entrenamiento"] = {
245427,
},
["Hechizo canalizado (plantilla)"] = {
245430,
},
["Parche de pie"] = {
245432,
},
["Invocar puerta de entrada de combate 1"] = {
245433,
},
["Abrir puerta de entrada de combate 1"] = {
245435,
},
["Invocar puerta de salida de combate 1"] = {
245436,
},
["Señal de nave"] = {
245437,
},
["Cartel JR"] = {
245441,
},
["Torre infernal 1"] = {
245447,
},
["Invocar demosaurio"] = {
245450,
267282,
},
["Circuito de entrenamiento - Marcar demosaurio y cuidadores"] = {
245454,
},
["Disipar acción"] = {
245455,
},
["Lanzar trampa de Escarcha"] = {
245456,
245457,
},
["Invocar cuidador 1"] = {
245460,
},
["Invocar cuidador de desenlace"] = {
245461,
},
["Invocar cuidador 3"] = {
245462,
},
["Hacer ofrenda al loa rana"] = {
245464,
},
["En busca de Zulsan"] = {
245465,
},
["Zulsan invocado"] = {
245466,
},
["Máscara espiritual"] = {
245469,
248675,
},
["Montón de arena"] = {
245476,
280298,
280357,
280414,
280471,
},
["Golpe de la tormenta"] = {
245479,
388979,
388980,
389812,
},
["Conversación de introducción de Aegwynn"] = {
245480,
},
["Experimentación oscura"] = {
245483,
252680,
252681,
252683,
252684,
252685,
},
["Inicio de disolución de las Sombras (lento)"] = {
245490,
},
["Liberar alebrillas"] = {
245491,
},
["Pedestal de GDI - Vendedor de piedras míticas"] = {
245492,
},
["Haz etéreo"] = {
245493,
461141,
1227305,
1227306,
1245450,
},
["Evento de ofrenda fallido"] = {
245494,
},
["Colisión de dragón"] = {
245501,
245503,
},
["Sombras aulladoras"] = {
245504,
249212,
},
["Atrapado por relámpagos"] = {
245507,
},
["Vacío corruptor"] = {
245510,
246591,
246592,
249077,
254614,
284395,
},
["Potenciación umbría"] = {
245512,
245517,
245519,
1229084,
},
["Eyección de cañón diezmador"] = {
245515,
},
["Reiniciar encuentro"] = {
245516,
},
["Niebla entrópica"] = {
245522,
254613,
1232287,
},
["Canto de sirena"] = {
245526,
255606,
255607,
255689,
255690,
255691,
258858,
264010,
268512,
268528,
},
["Eyección de cañón aniquilador"] = {
245527,
},
["Aura exánime"] = {
245535,
},
["Retirar a escolta"] = {
245536,
},
["Forjar cristal de alma"] = {
245537,
},
["Interacción con Cromi OK"] = {
245539,
},
["Adaptación vil"] = {
245542,
},
["Pedestal de GDI - Teletransportar jugador"] = {
245545,
},
["50 000 de oro"] = {
245547,
},
["Pedestal de GDI - Vendedor de oro"] = {
245548,
},
["Porrazo en la cabeza"] = {
245549,
1245186,
},
["Abrir puerta de salida de combate 1"] = {
245560,
},
["Golpe agresivo"] = {
245561,
},
["Cola para Paseo en el tiempo: Templo Oscuro"] = {
245562,
},
["Mordisco juguetón"] = {
245563,
},
["Machacar a Reade"] = {
245564,
},
["Cerrar puerta de entrada de combate 1"] = {
245567,
},
["Krokuun"] = {
245568,
245569,
},
["Llegada de baliza forjada por la Luz"] = {
245570,
},
["Machacar a otros"] = {
245576,
},
["Aura de Señor del Terror"] = {
245577,
},
["Aura de sátiro"] = {
245578,
},
["Aura de dios del Vacío"] = {
245579,
},
["Aura de comprobación de jugador"] = {
245580,
},
["Llamas de Taeshalach"] = {
245581,
245582,
245583,
},
["Teletransporte: Regreso a Karazhan"] = {
245588,
},
["Cerrar puerta de salida de combate 1"] = {
245589,
},
["Destripe energizado"] = {
245591,
},
["Cañón pira de almas"] = {
245598,
},
["Colapso implosivo"] = {
245599,
245602,
},
["Agresión acelerada"] = {
245600,
247750,
247760,
247902,
247904,
},
["Descarga umbría"] = {
245601,
249350,
254621,
1262510,
1275583,
},
["Determinación de dragón"] = {
245604,
},
["Pasiva de Cronocarisma"] = {
245607,
247099,
},
["Hechizo de cobertura"] = {
245608,
250053,
250055,
250057,
250059,
254449,
255054,
255132,
256868,
273838,
282783,
282791,
283571,
283763,
283879,
296098,
296427,
307173,
314705,
},
["Monedas de aire"] = {
245616,
245645,
},
["Isla completada"] = {
245618,
},
["Encarcelamiento de sangre"] = {
245620,
},
["Descenso de araña del techo"] = {
245624,
},
["Sable giratorio"] = {
245627,
245629,
245630,
245634,
246486,
},
["Llama descontrolada"] = {
245631,
245632,
246060,
},
["Equipo morado (Alianza)"] = {
245635,
},
["Absuelto"] = {
245637,
},
["Combo de shuriken"] = {
245639,
245640,
},
["Furia del Vacío"] = {
245647,
245648,
245649,
245650,
245651,
},
["Serpientes en el cajón"] = {
245654,
},
["Vacío arqueado"] = {
245655,
245656,
426283,
430805,
},
["Colocar tablilla"] = {
245666,
245667,
245668,
245669,
245670,
},
["Llamas de Khaz'goroth"] = {
245671,
245674,
245937,
},
["Invocar a Salamandra"] = {
245677,
},
["Indumentaria: atavío grabado con maná"] = {
245680,
},
["Indumentaria: atuendo de merodeador obsidiana"] = {
245683,
},
["Indumentaria: armadura Der'izu"] = {
245684,
},
["Indumentaria: placa de batalla recta"] = {
245685,
},
["¡A la moda!"] = {
245686,
},
["Sombra oscura"] = {
245687,
443346,
443352,
443362,
},
["Sujetar remo"] = {
245690,
250943,
278111,
},
["Invocar barrera rompible 1"] = {
245695,
},
["Legion Assault Scenario Quest Reset [DNT]"] = {
245699,
245700,
245701,
245702,
},
["Golpe ruinoso"] = {
245706,
246660,
246671,
254578,
254579,
254581,
},
["Entrenamiento de cuernoatroz - Abandono de vehículo"] = {
245711,
},
["Cancelar infusiones"] = {
245713,
},
["Invocar barrera rompible 2"] = {
245714,
},
["Abrir barrera"] = {
245716,
245717,
},
["Herida oscura"] = {
245722,
254582,
},
["Cazacielos de Ventormenta"] = {
245723,
},
["Interceptor de Orgrimmar"] = {
245725,
},
["Soltar auras"] = {
245726,
252910,
},
["Emergencia estilística"] = {
245730,
},
["Entrenamiento de cuernoatroz - Despejar misión"] = {
245733,
},
["Marchitación oscura"] = {
245735,
249080,
},
["Desgarre del Vacío"] = {
245736,
254583,
260199,
274242,
277525,
309894,
309997,
317021,
},
["¡Qué estilo!"] = {
245743,
},
["Fuerza completa"] = {
245759,
},
["Aperitivos de Nomi"] = {
245760,
},
["Efecto visual de aperitivos de Nomi"] = {
245761,
},
["Esencia de la Patrona de la Vida"] = {
245764,
253875,
},
["Colisión de Vacío"] = {
245766,
245773,
},
["Epidemia oscura"] = {
245774,
245775,
},
["Fuegos artificiales de línea de salida"] = {
245776,
},
["Derrame umbrío"] = {
245778,
245780,
},
["Oleada de vida"] = {
245781,
245782,
245786,
253874,
254506,
255079,
},
["Cambio oscuro"] = {
245783,
245784,
245789,
254070,
254071,
254072,
},
["Defensas reforzadas"] = {
245788,
},
["Arpón de Vacío"] = {
245795,
245796,
245797,
},
["Residuo oscuro"] = {
245799,
1233105,
},
["Oscuridad devastadora"] = {
245800,
245801,
245802,
245803,
245806,
},
["Pergamino de los clamavacíos"] = {
245805,
},
["Flanqueo umbrío"] = {
245819,
245820,
245821,
245829,
245837,
247245,
247246,
},
["Pesadilla inexorable"] = {
245822,
},
["Poder del loa rana"] = {
245831,
245832,
265126,
265128,
},
["Broken Shore Nether Portal onDeath [DNT]"] = {
245834,
245846,
},
["Inmunidad de Flanqueo umbrío"] = {
245840,
},
["Temporizador de Tictac"] = {
245845,
},
["Cancelar temporizador de Tictac"] = {
245847,
},
["Lanzar misión de Santuario de Dragones Esmeralda"] = {
245850,
},
["Machaque de tripa"] = {
245852,
245855,
},
["Atrapapesadillas"] = {
245863,
245865,
},
["Inicio de misión: Llamacolmillos Sk'eth"] = {
245867,
},
["Salto oscuro"] = {
245875,
245880,
245886,
273657,
273658,
324842,
324849,
1215313,
},
["Restos de La Libación"] = {
245876,
245878,
},
["Explosión devastadora"] = {
245879,
248395,
252097,
},
["Desplazamiento planetario"] = {
245881,
245887,
249347,
},
["Exudar veneno"] = {
245883,
},
["Golpe electrocutor"] = {
245884,
},
["Omnicanal vil"] = {
245899,
248706,
},
["Ejército espectral de Norgannon"] = {
245904,
245906,
245908,
245909,
245910,
245921,
246366,
},
["Remanentes de magma"] = {
245905,
245916,
},
["Forjado en llamas"] = {
245911,
265224,
},
["Llamas activadas"] = {
245912,
},
["Aislado"] = {
245914,
},
["Punto de salto"] = {
245925,
245929,
245974,
245976,
},
["Gran descarga"] = {
245932,
245936,
245986,
247155,
},
["Resolución de Kruul"] = {
245941,
},
["Paracaídas de pésima calidad"] = {
245942,
245943,
},
["Broken Shore Nether Portal Daily [DNT]"] = {
245944,
},
["Descompresión súbita"] = {
245946,
245950,
245954,
},
["Reducción de daño de jefe de mundo"] = {
245948,
},
["Descenso imprudente"] = {
245952,
},
["Invocar ascua potenciada"] = {
245955,
245956,
245957,
},
["Jugador de gesta de Monte Alto desconectado por teletransporte"] = {
245959,
},
["Erupción llameante potenciada"] = {
245960,
},
["Cotilleo de Santuario de Dragones Rojos completado"] = {
245962,
},
["Cotilleo de Santuario de Dragones Negros completado"] = {
245963,
},
["Cotilleo de Santuario de Dragones Verdes completado"] = {
245964,
},
["Cotilleo de Santuario de Dragones Azules completado"] = {
245965,
},
["Disipar ilusión"] = {
245966,
312596,
312616,
312701,
312716,
315737,
321213,
321435,
351205,
1254707,
},
["Tablón destartalado"] = {
245968,
279979,
279980,
279982,
279985,
},
["Jarra de agua"] = {
245972,
},
["Dos jarras de agua"] = {
245975,
},
["Corredores directos"] = {
245979,
245980,
1279528,
},
["Velo oscuro"] = {
245985,
260237,
325476,
335141,
335142,
1282588,
},
["Dando brillo vigorosamente"] = {
245988,
},
["Llamarada agostadora"] = {
245993,
245994,
245995,
246036,
},
["Desvío de orbe Arcano"] = {
246005,
},
["Surgimiento vil"] = {
246009,
},
["Restaurar salud"] = {
246012,
357514,
358106,
358107,
358108,
},
["Eliminación de Sudario umbrío"] = {
246013,
},
["Invocar botín capturado"] = {
246015,
},
["Visión de botín capturado"] = {
246017,
246018,
246020,
},
["Botella rota"] = {
246021,
279087,
},
["Circuito de entrenamiento - Marcar demosaurio"] = {
246024,
},
["Verdad indiscutible"] = {
246025,
},
["Entrenamiento de combate de cuernoatroz - Inmunidad"] = {
246028,
},
["Matriz de cristal"] = {
246031,
},
["Runa de espíritu"] = {
246033,
},
["Puño de roca"] = {
246035,
},
["Genérico - Suicidio instantáneo - Sangriento"] = {
246041,
},
["Consumo de esencia"] = {
246047,
247784,
273396,
},
["Bendición de Sargeras"] = {
246057,
},
["Bolso de camorrista: Splat"] = {
246061,
},
["Bolso de camorrista: el Oso y la Doncella"] = {
246064,
},
["Fauna brutal"] = {
246066,
},
["Bolso de camorrista: Gran Badabum"] = {
246067,
},
["Bolso de camorrista: Ty'thar"] = {
246068,
},
["Fuegos artificiales de la carrera"] = {
246069,
},
["Fuegos artificiales de línea de meta"] = {
246070,
},
["Bolso de camorrista: Muecafilada"] = {
246071,
},
["Implosión catastrófica"] = {
246075,
},
["Preparación de artillería"] = {
246076,
},
["Invocar artillería"] = {
246078,
272111,
},
["Bolso de camorrista: Abuelo Chiriflauta"] = {
246080,
},
["Ancla de pizarra vil"] = {
246098,
247700,
},
["Bolso de camorrista: Meca-Bruce"] = {
246099,
},
["Bolso de camorrista: Chapuzón y Bobalicón"] = {
246100,
},
["Montar en artillería"] = {
246102,
},
["Bolso de camorrista: Ro Shambo"] = {
246104,
},
["Bolso de camorrista: Joyatrón 3000"] = {
246106,
},
["Bolso de camorrista: Mingus Cavaré"] = {
246108,
},
["Teletransportar cámara"] = {
246109,
},
["Sujetar ramo"] = {
246112,
},
["Cólera bestial"] = {
246116,
},
["Bolso de camorrista: Héroe ciego"] = {
246119,
},
["Item - Hunter T20 Beast Mastery 2P Bonus Driver"] = {
246126,
},
["Remolino mortífero"] = {
246127,
},
["Rayo divino"] = {
246130,
},
["Estabulando"] = {
246145,
},
["Portal potenciado a Nathreza"] = {
246154,
246157,
},
["Ráfaga de racimo"] = {
246156,
},
["Enjambre de murciélagos viles"] = {
246160,
},
["Mirada de destrucción"] = {
246161,
246162,
246171,
},
["Ataque relámpago de línea Ley"] = {
246169,
},
["Poderío de Argus"] = {
246172,
},
["Cólera inmunda"] = {
246173,
},
["Cristal descontrolado"] = {
246174,
246184,
},
["Canal de erupción vil"] = {
246176,
},
["Teletransporte al Trono de la Reina Azshara"] = {
246178,
},
["Visiones de Colmillo Dorado"] = {
246186,
263442,
},
["Teletransporte a Kil'jaeden"] = {
246189,
},
["Segadora anotamuerte"] = {
246191,
},
["Notas de muerte resonadoras"] = {
246193,
},
["Cargar munición"] = {
246201,
246311,
},
["Proyectil de azerita potenciada"] = {
246203,
},
["Red ácida"] = {
246208,
249211,
},
["Llama castigadora"] = {
246209,
},
["Maldición del abrazo de la muerte"] = {
246210,
},
["Chillido de los Sepulnato"] = {
246211,
},
["Bolso de camorrista: Clank"] = {
246212,
},
["Tromba Sagrada"] = {
246213,
246214,
246219,
246254,
},
["Eco de actuación"] = {
246215,
246216,
},
["Item - Mage T20 Arcane 4P Bonus"] = {
246225,
},
["Traje de Xavius exquisito"] = {
246237,
},
["Disfraz de trasero de caballo"] = {
246241,
},
["Disfraz de cabeza de caballo"] = {
246242,
},
["Torre infernal 2"] = {
246252,
},
["Pez de escamas relucientes"] = {
246253,
},
["Beneficiomática"] = {
246255,
248446,
259503,
259504,
301935,
},
["Ráfaga congelada"] = {
246265,
},
["Forma de Cromi"] = {
246269,
},
["Maldición eterna de Zem'lan"] = {
246270,
248425,
254366,
},
["Terror de Urok"] = {
246275,
},
["¡Nos atacan!"] = {
246278,
246279,
246298,
246300,
246314,
248631,
248632,
248755,
248756,
},
["Agitando grog"] = {
246282,
},
["Cañones de Zeb'ahari"] = {
246285,
},
["Hearthstación"] = {
246289,
246351,
},
["Barajamático"] = {
246290,
},
["Vacío entrópico"] = {
246291,
246295,
246299,
246306,
},
["Sobre de cartas mejorado"] = {
246292,
},
["Preparar tablero"] = {
246293,
},
["Cólera vil"] = {
246296,
246297,
},
["Jugar partida"] = {
246308,
246343,
},
["Herida macabra"] = {
246312,
},
["Artillería de la Paraxis"] = {
246313,
246315,
248836,
252510,
},
["Esencia de veneno"] = {
246316,
},
["Hoja de negación"] = {
246317,
252695,
},
["Drenaje de alma ELIMINADO"] = {
246320,
},
["Maldición ELIMINADA"] = {
246322,
},
["Fuerza entrópica"] = {
246324,
246326,
},
["Maldición reductora"] = {
246325,
},
["Palos fluorescentes eternos"] = {
246327,
},
["Pies raudos"] = {
246330,
},
["Erupción abisal"] = {
246340,
267310,
267311,
},
["Muerte de un titán"] = {
246344,
},
["Victorias del dueño"] = {
246346,
},
["Victorias del invitado"] = {
246347,
},
["Desaparición de todas las invocaciones y actualización de auras"] = {
246352,
},
["Vista del cazador (cazador encontrado)"] = {
246363,
},
["Vista del cazador"] = {
246364,
},
["Vista del cazador (cazador desaparecido)"] = {
246365,
},
["Página del diario de Rakera"] = {
246378,
},
["Romper red"] = {
246388,
328317,
},
["Conjunto de armas de juguete"] = {
246407,
246413,
},
["Sueño esquelético"] = {
246409,
},
["Pergamino en eredun"] = {
246415,
},
["Vínculo del corazón vil"] = {
246421,
248011,
248019,
248022,
248023,
255222,
},
["El regalo perfecto"] = {
246422,
},
["Argucia del rapiñador"] = {
246423,
},
["Hambre de Varimathras"] = {
246424,
},
["Activar guardaespaldas y piedra del vindicador"] = {
246431,
},
["Lanzar baqueta"] = {
246438,
},
["Activar atajo"] = {
246443,
},
["Aura de aplastamiento de arañita"] = {
246448,
},
["Golpe crepitante"] = {
246450,
274108,
},
["Tictac se va"] = {
246452,
},
["Impulsado por el tormento"] = {
246454,
246455,
247141,
},
["Máscara bélica pintada a mano"] = {
246457,
},
["Invocar reflejo temible"] = {
246461,
},
["Dirigir reflejos temibles"] = {
246463,
},
["Torrente temible"] = {
246464,
406342,
406343,
406344,
},
["Reflejos temibles"] = {
246466,
},
["Resbalón del Vacío"] = {
246476,
246478,
246483,
252698,
253206,
253207,
1232918,
1269137,
1269138,
1269139,
},
["Música"] = {
246479,
246750,
246767,
397477,
419584,
419588,
442606,
442607,
442608,
442609,
466941,
473880,
1223523,
1285130,
},
["En un estado versátil"] = {
246487,
},
["Caparazón endurecido (rojo)"] = {
246491,
},
["Caparazón endurecido (azul)"] = {
246492,
},
["Caparazón endurecido (verde)"] = {
246493,
},
["Activar objetivo del pozo del corazón"] = {
246494,
},
["Iniciando"] = {
246504,
370441,
},
["Aparición de atracador"] = {
246511,
},
["Baliza abisal"] = {
246514,
259477,
264859,
264864,
264868,
265601,
},
["Destroy 7ER Inn Medium"] = {
246515,
},
["Protocolo apocalíptico"] = {
246516,
},
["Sabotear - Invocar investigador de la Horda"] = {
246517,
},
["Sabotear - Invocar perito de la Alianza"] = {
246518,
},
["Penitente"] = {
246519,
341421,
},
["Actitud de guardia tortoliana"] = {
246529,
},
["Mover pies"] = {
246546,
},
["Blindaje de hierro pesado"] = {
246547,
},
["Red de defensa electrocinética"] = {
246548,
},
["IA Garganta Grito de Guerra - La unidad tiene la bandera, la IA necesita aura"] = {
246549,
},
["Componente de alquimia experimental"] = {
246551,
246553,
},
["Cápsula de absorción de relámpagos"] = {
246554,
},
["Explosivos militares"] = {
246556,
246557,
},
["Subidón de adrenalina ligero"] = {
246558,
},
["Saludo de Parche"] = {
246565,
},
["Lanzamiento de la IA - Bebiendo"] = {
246577,
},
["Guitarrista"] = {
246583,
350654,
},
["Bajista"] = {
246584,
},
["Coros"] = {
246586,
466898,
},
["Sueño esquelético al aparecer"] = {
246588,
},
["Reconstituir"] = {
246589,
},
["Hojas del Vacío"] = {
246590,
},
["Elementos enfocados"] = {
246594,
},
["Sentencia de la Luz"] = {
246595,
246596,
247308,
247427,
247985,
248091,
248149,
248150,
248152,
248185,
248186,
248408,
251465,
251483,
251986,
254807,
255647,
256893,
257588,
286550,
288652,
1272809,
1272810,
1272813,
1272814,
},
["Explosión apocalíptica"] = {
246599,
246629,
246634,
250533,
251911,
},
["Desvanecimiento esquelético"] = {
246622,
},
["¡Nos atacan! ¡Otra vez!"] = {
246635,
246636,
246637,
248753,
248754,
},
["Salones Infinitos"] = {
246640,
247796,
},
["Fragmento oscuro"] = {
246641,
246653,
254618,
254619,
419936,
},
["Abajo"] = {
246642,
1240841,
},
["Paso de prisionero"] = {
246644,
},
["Imperio sethrak"] = {
246647,
},
["Orbe titánico"] = {
246648,
411512,
474730,
},
["Temporizador de aura de la gesta de Cromi"] = {
246650,
},
["Explosión titánica"] = {
246656,
},
["Explosión de aniquilación"] = {
246666,
303206,
},
["Vacío adherente"] = {
246669,
246672,
246673,
246684,
},
["Llevando calabaza"] = {
246693,
},
["Ráfaga de saurolisco"] = {
246694,
},
["Marca de anulación"] = {
246697,
},
["Llevando zanahorias"] = {
246699,
},
["Llevando nabas"] = {
246703,
},
["Invocar escudo de luz"] = {
246709,
248515,
},
["Algo potente"] = {
246710,
},
["Mejorar"] = {
246711,
293779,
293780,
296653,
312458,
345966,
345970,
345971,
356612,
361234,
361235,
370354,
385392,
385394,
385395,
385396,
387544,
397769,
397770,
397771,
404501,
404504,
411637,
411641,
411642,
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
459244,
459245,
459255,
459272,
459278,
470063,
470065,
470066,
470067,
470107,
1221089,
1221090,
1221094,
1221104,
1247097,
1247104,
1247116,
1247132,
1247133,
1257670,
1257671,
1257678,
1257679,
1271356,
1271360,
1271365,
1271368,
1271370,
1280766,
1280767,
1280768,
1280770,
1282785,
1282786,
1297712,
1297713,
1297714,
1297715,
1297716,
1309287,
1309289,
1309819,
1309821,
1309822,
1310580,
1310581,
1310585,
1310586,
},
["Paquete propulsor de Cora"] = {
246712,
246716,
247445,
},
["Ráfaga de Aladuna"] = {
246713,
},
["¡Despegue!"] = {
246719,
291613,
},
["Granadas propulsadas"] = {
246722,
246723,
},
["Algo resonante"] = {
246725,
},
["Retorno de paquete propulsor"] = {
246727,
255387,
},
["Remedio para la resaca"] = {
246730,
},
["Cosechando"] = {
246731,
},
["Recogiendo artefacto"] = {
246734,
},
["Rey Rastakhan"] = {
246736,
246737,
},
["Llevando carne de yak"] = {
246738,
291074,
},
["Llevar agua"] = {
246740,
},
["Bomba diabólica"] = {
246746,
246754,
246779,
248214,
},
["Esencia estabilizada"] = {
246747,
},
["Amplificado de manera crítica"] = {
246749,
},
["Angustia perforadora"] = {
246751,
},
["Bola mortal Arcana"] = {
246752,
},
["Filo de olvido"] = {
246765,
336037,
},
["Sube la adrenalina"] = {
246766,
},
["Alzar a Rastakhan"] = {
246768,
246781,
246782,
},
["Lluvia de espíritu"] = {
246771,
},
["Mente caótica"] = {
246774,
},
["Orbe de desvío"] = {
246775,
},
["Deflagración sangrienta menor"] = {
246777,
246838,
258108,
},
["Baile de corredores directos"] = {
246780,
},
["Deshabilitar resguardos"] = {
246783,
},
["Nieve ligera"] = {
246784,
281429,
},
["Moscas cosméticas"] = {
246790,
},
["Nieve intensa"] = {
246791,
},
["Lluvia ligera"] = {
246794,
},
["Ceniza ligera"] = {
246796,
},
["Ceniza intensa"] = {
246797,
},
["Item - Warrior T20 Arms 2P Bonus Target Finder"] = {
246799,
},
["Lugar"] = {
246803,
},
["Lanzar esfera"] = {
246809,
363403,
},
["Esfera de malabarismos (otros, lento)"] = {
246810,
},
["Esfera de malabarismos (otros, medio)"] = {
246811,
},
["Esfera de malabarismos (otros, rápido)"] = {
246812,
},
["Lanzamiento de esfera (Sombras), rápido"] = {
246813,
},
["Lanzamiento de esfera (Sombras), medio"] = {
246814,
},
["Lanzamiento de esfera (Sombras), lento"] = {
246815,
},
["Lanzamiento de esfera (Sombras), propio"] = {
246816,
},
["Esfera de malabarismos (propia)"] = {
246817,
},
["Distintivos del tiempo"] = {
246818,
},
["Reputación con Cromi"] = {
246819,
246827,
246828,
},
["Esfera de malabarismos (atrapar)"] = {
246823,
},
["Colmillos del Vuelo Bronce"] = {
246830,
},
["Pellejo del Vuelo Bronce"] = {
246831,
},
["Alas del Vuelo Bronce"] = {
246832,
},
["Favor del Vuelo Bronce"] = {
246835,
},
["Draco Bronce"] = {
246836,
},
["Rescate del sacerdote"] = {
246842,
},
["Ahogamiento salpicador"] = {
246844,
},
["Capturando ubicación"] = {
246845,
246979,
246986,
246993,
247010,
},
["Destrucción atrayente"] = {
246848,
247159,
},
["Misil de falla de ondas"] = {
246859,
246860,
246861,
1262304,
1266430,
},
["Baile de corredores directos (mano izquierda)"] = {
246862,
},
["Corredores directos (mano izquierda)"] = {
246864,
},
["Criando..."] = {
246868,
246877,
},
["Aparición de espíritu atormentado"] = {
246875,
},
["Saprish pide refuerzos 01"] = {
246876,
},
["Saprish pide refuerzos 02"] = {
246878,
},
["Saprish pide refuerzos 03"] = {
246879,
},
["Aparece Saprish"] = {
246880,
},
["Mindcraft"] = {
246882,
},
["Deflagración de muro de hielo"] = {
246883,
},
["Falla caótica"] = {
246887,
246898,
302256,
350394,
},
["Activar munición cercana"] = {
246894,
260105,
},
["Proyectiles volátiles de devastador"] = {
246895,
},
["Descontrol"] = {
246897,
246965,
254391,
},
["Activar focos"] = {
246899,
},
["Contagio oscuro"] = {
246900,
},
["Vínculo ancestral"] = {
246902,
392197,
392198,
},
["Atraer llamas"] = {
246903,
},
["Desgarro humeante"] = {
246904,
289355,
},
["Maldito"] = {
246908,
246932,
247182,
248423,
248917,
258625,
262278,
262911,
262912,
264840,
272229,
278677,
323833,
323834,
341767,
341770,
1283470,
1283474,
1309980,
},
["Vínculo: Xoroth"] = {
246911,
},
["Hacha calcificada"] = {
246912,
246914,
},
["Vínculo quebrado"] = {
246916,
246927,
246930,
},
["Exterminación descontrolada"] = {
246919,
246920,
},
["Contención de Vacío"] = {
246922,
},
["Eyecraft"] = {
246924,
},
["Vínculo: Rancora"] = {
246925,
},
["Vínculo: Nathreza"] = {
246929,
},
["Mantener invocación: escape de la prisión de Flynn"] = {
246931,
},
["Invocar a guardián de Flynn"] = {
246933,
255486,
255487,
},
["Teletransporte a entrada trasera de Neltharion"] = {
246936,
},
["Teletransporte de entrada trasera de Neltharion"] = {
246937,
},
["Celeridad temida"] = {
246962,
},
["Espinas viles"] = {
246966,
247008,
},
["Devorar de Urok"] = {
246967,
},
["Glifo de Fragmentos flotantes"] = {
246972,
246984,
},
["Sentencia sacra"] = {
246973,
253806,
},
["Glifo de Fragmentos de ascuas"] = {
246975,
246982,
},
["Teletransporte de entrada del dragón del tiempo"] = {
246980,
},
["Fragmentos de ascuas"] = {
246981,
},
["Fragmentos flotantes"] = {
246983,
},
["Heridas viles"] = {
246989,
},
["Impacto enorme"] = {
246994,
},
["Maestro de necrófagos"] = {
246995,
},
["Glifo de Fragmentos vilificados"] = {
246997,
246999,
},
["Fragmentos vilificados"] = {
246998,
},
["¡Que continúe la carrera!"] = {
247005,
},
["Caja de recuerdos"] = {
247020,
247021,
247022,
247023,
247024,
247025,
},
["Aura de fase"] = {
247030,
},
["Frenesí enajenado"] = {
247038,
306548,
},
["Familiar de Escarcha"] = {
247042,
257933,
},
["Interactuar con bote de huida"] = {
247045,
},
["Llevando bomba"] = {
247050,
454619,
1279688,
},
["Armando bomba"] = {
247056,
},
["Baliza de azufre"] = {
247063,
},
["¡Detonación!"] = {
247068,
281510,
},
["Entrar en falla"] = {
247069,
},
["Modificación de escala 50%"] = {
247070,
},
["¡Recógeme!"] = {
247072,
247080,
},
["Dispersando"] = {
247073,
312799,
440874,
445951,
},
["Desgarro de llama potenciado"] = {
247079,
255058,
},
["Escupir goblin"] = {
247081,
},
["Cromi: aura periódica de jugador"] = {
247086,
},
["Pasiva de Colisión de dragón"] = {
247089,
247090,
},
["Catalizado"] = {
247091,
},
["Pasiva de Agresión acelerada"] = {
247092,
},
["Pasiva de Determinación de dragón"] = {
247093,
},
["Fortuito"] = {
247094,
247689,
},
["Teletransporte desde falla"] = {
247095,
247203,
247234,
},
["Pasiva de Recuperación acelerada"] = {
247096,
247097,
},
["Cañonazo"] = {
247098,
247775,
280587,
},
["Pasiva de Perspicacia"] = {
247101,
},
["Pasiva de Detener tiempo"] = {
247102,
247103,
},
["Pasiva de Aceleración"] = {
247104,
247105,
},
["Pasiva de Manipular tiempo"] = {
247107,
},
["Rapidez infinita"] = {
247108,
247110,
},
["Invocar carne de yak"] = {
247109,
},
["Pasiva de Bendición del Vuelo Bronce"] = {
247111,
},
["Lanza de muerte"] = {
247119,
},
["Marmota escurridiza"] = {
247123,
},
["Tiempo detenido"] = {
247125,
248586,
418718,
},
["Manipular tiempo"] = {
247128,
},
["Aprovisionamiento de Azeroth"] = {
247129,
},
["Hachuela oscura"] = {
247138,
},
["En comunicación"] = {
247139,
},
["Primer cronofragmento de la historia completo"] = {
247144,
},
["Revelación de alma"] = {
247148,
},
["Obtener llave"] = {
247151,
},
["Obtener baliza"] = {
247152,
},
["Obtener piedra lunar"] = {
247153,
},
["Obtener documentos"] = {
247154,
},
["Quemar bandera"] = {
247156,
},
["Disolución de cadáver"] = {
247163,
},
["Martillo colocado"] = {
247171,
},
["Lágrimas colocadas"] = {
247172,
},
["Piedramar colocada"] = {
247173,
},
["Carga bruta"] = {
247183,
247186,
},
["Sujetar utensilios"] = {
247184,
247185,
},
["Recuperación de Shalamayne"] = {
247188,
},
["Asalto de Kil'jaeden"] = {
247190,
},
["Cómo sobrevivir en Kalimdor"] = {
247191,
},
["Apertura de la tumba"] = {
247192,
},
["Poción de crecimiento monstruoso"] = {
247193,
},
["Confrontación con el Impostor"] = {
247194,
},
["Maestría en pociones"] = {
247198,
},
["Salida de Hanzabu"] = {
247199,
},
["Eliminar salida de Hanzabu"] = {
247200,
},
["Trampa de sobrecarga"] = {
247206,
},
["Recorrer Kalimdor con la Madre Tierra"] = {
247212,
},
["Golpe furibundo"] = {
247218,
1251714,
},
["Máscara de boca abierta de metalero de añublo"] = {
247219,
},
["Máscara con mohicana de metalero de añublo"] = {
247220,
},
["Máscara de pelopincho de metalero de añublo"] = {
247221,
},
["Máscara de pelo de punta de metalero de añublo"] = {
247222,
},
["Máscara de sonrisa macabra de metalero de añublo"] = {
247223,
},
["Máscara de heridas dolorosas de metalero de añublo"] = {
247224,
},
["Máscara de Devlynn Styx"] = {
247225,
},
["Mente vacía"] = {
247226,
},
["La campaña de Azeroth"] = {
247227,
},
["Nave exploradora de la Legión"] = {
247233,
250380,
},
["Descubierto por la Legión"] = {
247235,
},
["Invocar logro"] = {
247238,
},
["Prueba de placa"] = {
247241,
247244,
},
["Bestia temible: rana"] = {
247242,
},
["Cerca del campamento"] = {
247243,
247906,
},
["Punto de presión"] = {
247255,
278577,
337482,
393053,
},
["Viales volátiles"] = {
247257,
247283,
247307,
},
["Romper cáscara de huevo mítico"] = {
247258,
},
["Invocando..."] = {
247259,
},
["Vuelta al trabajo"] = {
247266,
247296,
247298,
247300,
248389,
248392,
248394,
248707,
248711,
248718,
251508,
256100,
257504,
259061,
},
["Caminar"] = {
247268,
248454,
322703,
348309,
398149,
1220994,
1231458,
1247949,
1248469,
1249458,
1329899,
},
["Abriendo..."] = {
247277,
257819,
259152,
311691,
311692,
311716,
370789,
370881,
382212,
},
["Bofetada"] = {
247280,
},
["Avisar a jugadores de Ira descontrolada perdida"] = {
247281,
},
["Invocar a Turalyon"] = {
247282,
},
["Flagelo de emboscado"] = {
247284,
},
["Mantener invocación"] = {
247287,
258941,
263741,
263759,
263768,
274729,
275696,
283608,
284103,
298086,
305503,
305958,
307986,
307991,
307993,
307995,
307997,
307999,
317523,
325456,
343589,
1286170,
1286185,
1286422,
1286424,
1287926,
1287939,
},
["Encabritarse"] = {
247291,
},
["Lodo trepador"] = {
247292,
247306,
},
["Visión de invocación de Kimbul"] = {
247293,
247304,
},
["Cráneo cubierto de moco"] = {
247294,
},
["Cuchillo cubierto de moco"] = {
247301,
},
["Hueso cubierto de moco"] = {
247302,
},
["Mojo antiguo"] = {
247309,
},
["Visión de invocación de Vunanju"] = {
247311,
},
["Absorber daño evitable"] = {
247317,
},
["Orbe rojo"] = {
247321,
},
["Orbe azul"] = {
247322,
},
["Orbe amarillo"] = {
247323,
},
["Orbe morado"] = {
247324,
},
["Orbe verde"] = {
247326,
},
["Medio galope"] = {
247327,
248455,
},
["Bestias malditas"] = {
247328,
},
["Invocar ur'zul"] = {
247329,
247374,
252303,
252458,
268001,
},
["Runa azul"] = {
247331,
},
["Runa roja"] = {
247333,
},
["Runa amarilla"] = {
247334,
},
["Runa morada"] = {
247335,
},
["Runa verde"] = {
247336,
},
["Teletransporte a la sala final"] = {
247348,
},
["Darle a loh tamboreh"] = {
247356,
247359,
247538,
247562,
},
["Desatar cronofragmento"] = {
247357,
247364,
247365,
247366,
},
["Teletransporte a: Conservatorio de lo Arcano"] = {
247363,
},
["Granada de pulsos"] = {
247373,
247375,
247376,
247381,
247386,
247388,
247397,
247668,
247681,
248223,
250002,
},
["Sellar puerta de estasis"] = {
247377,
},
["Explosión estática"] = {
247378,
},
["Aliento soporífero"] = {
247379,
247382,
247389,
},
["Infección de garrapaterrores"] = {
247383,
},
["Granada de pulsos potenciada"] = {
247390,
247398,
247400,
248068,
248154,
248155,
248156,
250006,
250007,
250009,
},
["Alanceado"] = {
247394,
},
["Presencia agostadora"] = {
247401,
247411,
},
["Mostrar PDI de Cronoportales"] = {
247405,
},
["Despejar Hyjal"] = {
247406,
},
["Despejar Stratholme"] = {
247407,
},
["Despejar Pozo de la Eternidad"] = {
247408,
},
["Ciudadela"] = {
247434,
},
["Barco de Randall"] = {
247435,
},
["Náusea"] = {
247441,
},
["Engendro grotesco"] = {
247443,
247447,
247497,
247498,
247499,
},
["Espiral activa"] = {
247446,
},
["Dirigible de la Luna Negra"] = {
247448,
},
["Gas de añublo"] = {
247450,
247569,
249013,
282199,
282242,
282614,
},
["Mono de mina"] = {
247452,
},
["Sombrero del capitán"] = {
247462,
},
["Robando sombrero"] = {
247471,
},
["Sombrero náutico"] = {
247472,
},
["Rata de madriguera"] = {
247474,
},
["Regreso a las ranas"] = {
247475,
247478,
247482,
},
["Completada"] = {
247476,
364848,
},
["Xenedar"] = {
247479,
},
["Dando un toque"] = {
247481,
},
["Brebaje de ojo de tigre"] = {
247483,
248643,
248646,
248689,
1261703,
1261724,
1261844,
1261849,
},
["Sembrar"] = {
247495,
247577,
259857,
259859,
259861,
337577,
340814,
341124,
345428,
345433,
345684,
},
["Despejar amenaza"] = {
247500,
248097,
267725,
395114,
},
["Despejar mi amenaza"] = {
247501,
247504,
354207,
},
["Colocando incienso"] = {
247502,
261418,
267183,
},
["Alma del Archidruida"] = {
247503,
247505,
247506,
247507,
247508,
},
["Preparar mortero"] = {
247514,
},
["Alma del Señor de la Muerte"] = {
247518,
247523,
247524,
247525,
},
["Pegar saltos"] = {
247519,
},
["Alma del Asesino"] = {
247520,
247521,
},
["Libro de invocación"] = {
247522,
},
["Invocar guardián de Taelia"] = {
247528,
265766,
277352,
},
["Alma del Maestro de caza"] = {
247529,
247530,
247531,
247533,
},
["Mantener invocación: recorrido del centro de Taelia"] = {
247532,
},
["Darle a loh tamboreh - Ritmo de tambor"] = {
247539,
},
["Elfo del Vacío"] = {
247541,
},
["Corteza enredadora"] = {
247543,
},
["Visión de Rastakhan"] = {
247545,
},
["Embeleso cautivador"] = {
247549,
247551,
},
["Bote de gas soporífero"] = {
247552,
254244,
255029,
257196,
},
["Alma del Archimago"] = {
247553,
247554,
247555,
247556,
},
["Alma del Gran Maestro"] = {
247558,
247559,
247560,
247561,
},
["Gas soporífero"] = {
247565,
},
["Alma del Alto Señor"] = {
247566,
247578,
247579,
247580,
},
["Activando tótem"] = {
247581,
247789,
247790,
},
["Semillas de caos"] = {
247585,
247586,
247588,
247589,
247592,
},
["Alma del Sumo sacerdote"] = {
247591,
247593,
247594,
247595,
},
["Alma del Clarividente"] = {
247598,
247600,
247601,
247602,
},
["Alma del Señor abisal"] = {
247603,
247605,
247607,
247608,
},
["Comprobar si hay mineros"] = {
247606,
},
["Alma del Señor de la batalla"] = {
247610,
247611,
247612,
247618,
},
["Runa vantus: Antorus, el Trono Ardiente"] = {
247614,
247615,
247616,
247617,
},
["Elixir de sangreluz"] = {
247619,
247620,
247622,
247625,
252258,
},
["Debug Wave Portal Teleport"] = {
247626,
},
["Indumentaria: galas de cronoarúspice"] = {
247627,
},
["Indumentaria: vestimentas agrietadas"] = {
247628,
},
["Indumentaria: malla de centinela de época"] = {
247629,
},
["Indumentaria: placas de celador del tiempo"] = {
247630,
},
["Campo de muerte"] = {
247632,
247635,
},
["Objetivo completado: muelle"] = {
247639,
},
["Disfraz de los Gobernalle"] = {
247642,
247648,
266248,
266466,
},
["Falla volátil"] = {
247643,
},
["Sombra de Azeroth"] = {
247647,
},
["Someter y capturar"] = {
247651,
},
["Fuerza letal"] = {
247653,
355479,
355480,
355487,
},
["Crear portal de la Legión"] = {
247654,
},
["Canibalismo de trol de sangre"] = {
247656,
},
["Engendrar roca carbonizada"] = {
247661,
},
["Tocar canción"] = {
247666,
308656,
},
["Terminar canción"] = {
247667,
},
["Recorrido del centro: conversación del ferri"] = {
247669,
},
["Crear chapucero de la falla"] = {
247670,
},
["Mejorar chapucero de la falla"] = {
247672,
},
["Aura de juicio"] = {
247675,
},
["Lamento mortal"] = {
247678,
},
["Trol de sangre comiendo hueso"] = {
247682,
},
["Lágrimas de los naaru"] = {
247686,
247688,
247690,
247691,
},
["Continuo de recuerdos"] = {
247692,
247693,
},
["Piedra de alquimista astral"] = {
247694,
247695,
247696,
247697,
},
["Transmutar: sargerita primigenia"] = {
247701,
},
["Grilletes de fe"] = {
247702,
247730,
},
["Explosiones cargadas"] = {
247704,
247707,
247711,
247716,
247727,
248254,
248968,
257197,
},
["Por encima del hombro"] = {
247705,
273994,
},
["Coraza empírea"] = {
247710,
247713,
247714,
248870,
},
["Zapatillas de reducción gravitacional"] = {
247717,
247732,
},
["Zapatillas de reducción gravitacional: saltar"] = {
247719,
247720,
247721,
247722,
247723,
247724,
247725,
247726,
247728,
247729,
},
["Aura del devoto"] = {
247735,
},
["Bendición del devoto"] = {
247736,
},
["Crear atrapapesadillas"] = {
247738,
},
["Alterac Valley Mob Scaling Aura"] = {
247743,
307483,
},
["Generador de agujeros de gusano: Argus"] = {
247744,
},
["Conversación B de la llegada a Andorhal"] = {
247747,
},
["Objetivo completado: banco"] = {
247748,
},
["Recorrido del centro: conversación del banco"] = {
247749,
},
["Corona empírea cósmica"] = {
247751,
247754,
247755,
},
["Objetivo completado: maestro de vuelo"] = {
247752,
},
["Recorrido del centro: conversación del maestro de vuelo"] = {
247753,
},
["Corona empírea abisal"] = {
247756,
247757,
247758,
},
["Correr por Gnomeregan"] = {
247759,
247768,
},
["Prospección en masa de empirium"] = {
247761,
},
["Corona empírea elemental"] = {
247762,
247763,
247764,
},
["Corona empírea titánica"] = {
247765,
247766,
247767,
},
["Cronocarisma"] = {
247769,
247770,
},
["Quimirina intensa mortal"] = {
247771,
},
["Lucesfena rápida"] = {
247772,
},
["Argulita maestra"] = {
247773,
},
["Labradorita versátil"] = {
247774,
},
["Alma de Asesino"] = {
247786,
},
["Éter persistente"] = {
247788,
},
["Liberar demosaurio"] = {
247794,
},
["Charla de ranas 1"] = {
247797,
},
["Absorber daño evitable (banda)"] = {
247798,
},
["Cancelar absorción de daño evitable (banda)"] = {
247799,
},
["Guardahombros malignos"] = {
247800,
247801,
247802,
},
["Bufas malignas"] = {
247803,
247804,
247805,
},
["Charla de ranas 2"] = {
247806,
},
["Calzones de tejido de luz"] = {
247807,
247808,
247809,
},
["Charla de ranas completa"] = {
247810,
},
["Shoak apuñalado"] = {
247811,
},
["Gloria astral"] = {
247812,
247813,
247814,
247827,
},
["Técnica de herboristería: gloria astral (Rango 1)"] = {
247815,
},
["Técnica de herboristería: gloria astral (Rango 2)"] = {
247817,
},
["Técnica de herboristería: gloria astral (Rango 3)"] = {
247818,
},
["Ovación del público"] = {
247821,
1279763,
1279764,
1279768,
1279769,
},
["Catapultarse"] = {
247825,
247832,
247865,
247953,
319738,
319741,
319746,
355017,
},
["Objetivo completado: entrar en la taberna"] = {
247828,
},
["Invocar a celador de falla superior"] = {
247831,
},
["Vinculado al Vacío"] = {
247835,
434402,
440456,
},
["Cuero maligno"] = {
247842,
247843,
247844,
},
["Técnica de desuello: cuero maligno (Rango 1)"] = {
247845,
},
["Técnica de desuello: cuero maligno (Rango 2)"] = {
247846,
},
["Técnica de desuello: cuero maligno (Rango 3)"] = {
247847,
},
["Depósito de empirium"] = {
247848,
247849,
247850,
},
["Veta de empirium"] = {
247851,
247852,
247853,
},
["Técnica de minería: Depósito de empirium"] = {
247854,
247855,
247856,
},
["Técnica de minería: Veta de empirium"] = {
247857,
247858,
247859,
},
["Moler gloria astral a granel"] = {
247861,
},
["Receta: moler gloria astral a granel"] = {
247862,
},
["Tortura de sangre"] = {
247864,
},
["Determinar % de salud (usa Anular puntos) (sin regeneración de salud)"] = {
247866,
},
["Buscar fallas desatadas/Lanzar Torrente oscuro"] = {
247870,
},
["Examinando..."] = {
247874,
251293,
263729,
303574,
371783,
429832,
},
["Unir receta de cocina"] = {
247875,
},
["Trampa para cangrejos"] = {
247876,
247882,
394272,
},
["Corte del Vacío"] = {
247878,
458090,
1229037,
1295599,
},
["Potenciar familiar"] = {
247879,
},
["Punto de captura"] = {
247883,
247884,
},
["Teletransporte al Santuario de Dragones Obsidiana"] = {
247885,
},
["Teletransporte al Santuario de Dragones Azur"] = {
247887,
},
["Danza de nieblas"] = {
247891,
},
["Recorrido del centro: conversación de la posada"] = {
247894,
},
["Invocar a Kaja"] = {
247900,
256629,
258379,
},
["Explosión latente"] = {
247901,
247908,
},
["Invocar Vacíos menguantes"] = {
247909,
},
["Aumento de salud y daño en las islas"] = {
247910,
},
["Invocador de escudo"] = {
247919,
},
["Cadencia umbría"] = {
247930,
},
["Destinos de aventura de Kalimdor"] = {
247933,
},
["Guía de viaje de los Reinos del Este"] = {
247936,
},
["Escena de Exterminación del Vacío"] = {
247942,
},
["Canibalismo de Jal'aya"] = {
247952,
},
["Aceptar"] = {
247958,
253289,
287861,
290380,
290381,
290383,
290385,
290387,
290389,
306519,
395768,
395773,
395775,
395776,
395777,
395778,
395779,
395780,
397890,
397894,
397902,
397905,
424007,
424011,
424017,
424021,
},
["Lightforged Dissolve In"] = {
247963,
},
["Atraer objeto"] = {
247965,
},
["Marcar zona"] = {
247972,
253944,
254142,
254145,
256030,
256601,
265155,
},
["Cancelar invocación"] = {
247973,
247974,
247975,
247976,
247977,
},
["Elección: tauren Monte Alto"] = {
247978,
},
["Elección: Nocheterna"] = {
247980,
},
["Conversación: Randall se mueve"] = {
247981,
},
["Elegir aliado"] = {
247982,
251726,
},
["Partida de baliza forjada por la Luz"] = {
247987,
},
["Aquí, cerdito"] = {
247991,
},
["Gargantilla cubierta de maná"] = {
248012,
},
["Cadena de maná ostentosa"] = {
248013,
},
["Cadena de oración forjada con maná"] = {
248014,
},
["Trenza de maná elegante"] = {
248015,
},
["Guardapelo de recuerdos mágicos"] = {
248016,
},
["Cronómetro sutil"] = {
248017,
},
["Tarjeta managráfica"] = {
248018,
},
["Chromie Leash/Teleporter"] = {
248024,
},
["Invocar protocría Bronce"] = {
248025,
},
["Pericia con esferas glaucas"] = {
248026,
},
["Corazón en llamas"] = {
248029,
},
["Canción camaleónica"] = {
248034,
},
["Puerta a ninguna parte"] = {
248035,
},
["Fuego en las profundidades"] = {
248036,
},
["Halo interno"] = {
248037,
},
["Aura de espíritu Tortuka"] = {
248038,
},
["Último aliento de Cerveza de Trueno"] = {
248044,
},
["Protocolo de purga"] = {
248048,
248061,
258020,
258021,
259493,
350534,
352538,
354742,
456948,
456952,
456956,
456986,
},
["División de esencia"] = {
248049,
248232,
266067,
266068,
266069,
266080,
},
["Caparazón ígneo"] = {
248053,
453493,
},
["Bendición de Pa'ku"] = {
248054,
259241,
260072,
},
["Avance oscuro"] = {
248055,
248057,
248059,
248060,
254598,
254600,
},
["Pistola de Flynn"] = {
248062,
248082,
248115,
274574,
420187,
},
["Bendición de Torcali"] = {
248063,
},
["Corrupción del Cazador de Almas"] = {
248066,
},
["Gran impacto"] = {
248067,
248071,
254601,
450982,
451037,
451039,
},
["Bombardeo de metralla potenciado"] = {
248070,
248076,
248077,
248079,
248080,
248094,
248309,
},
["Teoría del caos"] = {
248072,
337551,
389687,
390195,
},
["Abrazo del olvido"] = {
248074,
},
["Desactivar pozo del corazón"] = {
248078,
},
["Ornato de behemoth"] = {
248081,
},
["Furia de la Naturaleza"] = {
248083,
248521,
248522,
364931,
370695,
370701,
370704,
381655,
},
["Pársel"] = {
248084,
248085,
},
["Bendición de Gonk"] = {
248086,
},
["Celeridad de los Brisaveloz"] = {
248087,
248088,
281297,
},
["Capa de depredador oculto"] = {
248089,
},
["Barrica visual"] = {
248090,
},
["Rey de los Fosos"] = {
248092,
},
["Invocación abisal"] = {
248093,
},
["Invocar a teniente cuerpo a cuerpo"] = {
248095,
},
["Invocar a teniente taumaturgo"] = {
248096,
},
["Arcane Barrage Procs Arcane Orb"] = {
248098,
},
["Núcleo infernal contenido"] = {
248099,
248146,
},
["Fragmentos rotos de Sindragosa"] = {
248100,
248176,
},
["Sopla el viento"] = {
248101,
281452,
},
["Pilares de Luz íntima"] = {
248102,
281291,
},
["Expurgación de inquisidor Escarlata"] = {
248103,
248289,
},
["Valor de la Horda"] = {
248104,
},
["Corona vacía"] = {
248106,
248201,
281492,
},
["Maldición de inquietud"] = {
248107,
281493,
},
["Primeros muertos"] = {
248110,
248210,
},
["Clamatormentas de ascendiente"] = {
248111,
},
["Maestro cosechador"] = {
248113,
},
["Espejos de sangre de Ararat"] = {
248117,
},
["Gran ojo de la tormenta"] = {
248118,
},
["Vociferadores de muerte"] = {
248119,
},
["Rabiosos Valarjar"] = {
248120,
},
["Disipar ritual"] = {
248123,
248125,
},
["Sacrificar loa"] = {
248124,
},
["Escudado con runas"] = {
248127,
},
["Remanente oscurecido"] = {
248128,
248129,
248130,
1262060,
1262097,
},
["Explosión estigia"] = {
248133,
331689,
356204,
356205,
356206,
356207,
},
["Grilletes de Rezan"] = {
248134,
248135,
},
["Invocar acechadores de pico"] = {
248136,
},
["Contra el suelo"] = {
248141,
},
["Altura de aura de marcador de ola"] = {
248144,
},
["Núcleo infernal en erupción"] = {
248147,
},
["Presenciando"] = {
248160,
249810,
249916,
255198,
275581,
276103,
276106,
276107,
},
["Montar en Rezan"] = {
248162,
},
["Luz de luna radiante"] = {
248163,
394121,
},
["Liberar a Rezan"] = {
248164,
272998,
},
["Cono de muerte"] = {
248165,
248166,
256457,
333733,
333735,
333736,
342053,
342054,
342583,
342584,
342641,
364643,
364644,
371169,
},
["Niebla de muerte"] = {
248167,
248290,
266981,
266982,
342052,
342582,
371202,
},
["Fuerza de magma"] = {
248168,
248169,
470647,
470648,
},
["Garra humeante"] = {
248170,
248171,
},
["Cuchillo carnicero de colmillo de draco"] = {
248172,
248173,
},
["Ira de la vermis de escarcha"] = {
248177,
},
["Rabiar de los Valarjar"] = {
248179,
},
["Rezan"] = {
248180,
},
["Tortura oscura"] = {
248184,
254577,
},
["Activar objetivo del Vindicaar"] = {
248188,
},
["Conversación con Rezan y Rastakhan"] = {
248189,
},
["Islas"] = {
248191,
259547,
273902,
286094,
286491,
298511,
},
["Pergamino infernal"] = {
248193,
253210,
},
["Mochilas cohete"] = {
248194,
248995,
},
["Kil'jaeden Farclip Aura"] = {
248197,
},
["Destripapiedras"] = {
248198,
},
["Corte de demonio"] = {
248199,
},
["Anillo de gran poder"] = {
248200,
470627,
},
["Música para bailar"] = {
248203,
248207,
},
["Cerca del puerto"] = {
248204,
},
["Reunión"] = {
248205,
},
["Capa del depredador oculto"] = {
248212,
},
["Conversación: Reunidos"] = {
248213,
},
["Update Phase Shift Zone Aura"] = {
248216,
452571,
},
["Pergamino de orientación"] = {
248217,
256812,
},
["Armas del maestro de canes"] = {
248218,
470629,
},
["Corazón del Vacío"] = {
248219,
248296,
449880,
449887,
},
["Rastro de guía tortoliana"] = {
248220,
},
["Retroalimentación oscura"] = {
248221,
270374,
},
["Plataforma de salto"] = {
248222,
361924,
361925,
361937,
378306,
378390,
386209,
386213,
388481,
1239212,
},
["Ráfaga de lodo"] = {
248236,
},
["Acoplamiento oscuro"] = {
248239,
248249,
254606,
},
["Invocar draco Bronce intemporal"] = {
248240,
},
["Niebla de lodazal"] = {
248243,
},
["Elegir Sentencia de la Luz"] = {
248244,
},
["Elegir vínculo del corazón vil"] = {
248245,
},
["Más puntuación"] = {
248246,
},
["Menos puntuación"] = {
248247,
},
["Esporas catalíticas"] = {
248248,
},
["Desembarco infernal"] = {
248250,
255472,
},
["Cohetes infernales"] = {
248252,
248255,
},
["Sopla Fuego"] = {
248256,
},
["Puñosangre"] = {
248257,
470637,
},
["Casco de camarero"] = {
248260,
470631,
},
["Espetadora forjacráneos"] = {
248262,
},
["Kris de Zul'Serak"] = {
248264,
},
["La mano cruel de Timmy"] = {
248265,
},
["Puño del condenado"] = {
248266,
},
["Guadaña de ánima"] = {
248267,
},
["Hoja de los desdichados"] = {
248269,
},
["Aguas ahogantes"] = {
248270,
278817,
},
["Invocar ensamblaje bélico forjado por la Luz"] = {
248272,
248273,
250436,
255492,
},
["Martillo de Fuego de Galgann"] = {
248274,
},
["Escupeveneno"] = {
248276,
1286333,
1286334,
1286339,
1286340,
},
["Faca gancho"] = {
248277,
},
["Explosión de sentencia"] = {
248291,
248292,
249981,
249993,
250433,
250889,
},
["Guía de alabastro"] = {
248295,
335928,
},
["Invocación salvaje"] = {
248304,
254592,
281218,
401131,
},
["Invocar a Aletacielo"] = {
248306,
},
["Invocar a acechador de distorsión"] = {
248307,
467807,
},
["Destruir huevos"] = {
248310,
1302953,
},
["Orbe de añublo de alma"] = {
248317,
},
["Explosión de hongos florecientes"] = {
248318,
},
["Construir establos"] = {
248331,
248337,
248341,
248378,
248379,
248380,
},
["Barra de mando del frente de batalla"] = {
248343,
},
["Llevar champiñón"] = {
248344,
313155,
},
["Dije del Profeta"] = {
248345,
252295,
},
["Señal del Segundo"] = {
248362,
},
["PPF activo"] = {
248363,
},
["Rastro vil"] = {
248365,
248795,
248796,
250151,
250170,
},
["Hierro"] = {
248366,
259942,
260801,
261664,
282542,
282546,
},
["Trago de fatalidad"] = {
248370,
},
["Lanza naga"] = {
248371,
},
["Orbe de añublo"] = {
248376,
},
["Comprar"] = {
248377,
248531,
248532,
248533,
248545,
248546,
248822,
248823,
248824,
248825,
248826,
250010,
250724,
250725,
250726,
250727,
406588,
},
["Receta: elixir de sangreluz"] = {
248381,
},
["Establecer nivel de objeto"] = {
248384,
248385,
248386,
248387,
254483,
},
["Añublo de alma"] = {
248396,
},
["Usar atrapapesadillas"] = {
248398,
},
["Receta: lágrimas de los naaru"] = {
248402,
},
["Receta: piedra de alquimista astral"] = {
248403,
},
["Trampa inestable"] = {
248411,
248412,
248413,
254595,
254596,
254597,
},
["Talismán visual"] = {
248415,
},
["Talismán activo visual"] = {
248416,
},
["Vínculo del corazón vil desgarrado"] = {
248419,
},
["Círculo de bruja visual"] = {
248420,
},
["Usando pergamino infernal..."] = {
248421,
},
["Que arda en llamas"] = {
248422,
},
["Acumulando poder"] = {
248424,
353288,
355049,
},
["Montar en caballo"] = {
248426,
248440,
},
["Fin de disolver fuego genérico"] = {
248427,
},
["Escena de entrada de Stratholme"] = {
248435,
},
["Pergamino de sanación milagrosa"] = {
248438,
},
["Imágenes de fatalidad"] = {
248442,
248444,
},
["Finura de forestal"] = {
248443,
408518,
408579,
},
["Aparición de Tick"] = {
248447,
},
["Conversación de abrir puerta de L'ura"] = {
248451,
},
["Abrir barrera de la puerta"] = {
248460,
248461,
1265989,
1270790,
},
["Guiar a Xe'ra"] = {
248463,
},
["Fuegos artificiales de Cima del Trueno"] = {
248464,
},
["Intro de Dama Pecado"] = {
248465,
},
["Fuegos artificiales de celebración"] = {
248469,
308211,
1252155,
},
["Vuelo a la Cuenca Tenebrosa"] = {
248470,
},
["Percepción del campo de batalla"] = {
248473,
},
["Maldito por la muerte"] = {
248476,
255674,
271231,
271919,
278242,
},
["Teletransporte a: reino de la muerte (falso)"] = {
248477,
248560,
},
["Sed de vileza"] = {
248479,
},
["Invocar bastón de Saprish"] = {
248480,
1266451,
},
["Apariencia del bastón de Saprish"] = {
248481,
},
["Invocar marcador de salto"] = {
248482,
},
["Pergamino de ilusión"] = {
248495,
},
["Guadaña arrolladora"] = {
248499,
342050,
342581,
},
["Cielo del dios antiguo"] = {
248514,
},
["Interponer"] = {
248518,
248519,
1244088,
1244091,
},
["Talgath aparece"] = {
248520,
},
["Visión de Ilusión sombría"] = {
248524,
},
["Forma de Gral"] = {
248527,
},
["Nadador mortal"] = {
248528,
},
["Cancelar forma de tiburón"] = {
248530,
265418,
265556,
345123,
},
["Ofrenda de Gral"] = {
248534,
},
["Teletransporte al Vindicaar"] = {
248543,
250329,
250362,
250365,
250367,
251898,
251906,
251907,
258297,
258298,
},
["La llegada"] = {
248544,
257565,
},
["Invocar cuadro de misión clicable"] = {
248548,
248549,
},
["Disco volador de la Legión"] = {
248550,
},
["Invocar impostor de la cripta"] = {
248551,
},
["Teletransporte a: Albergue del Ocaso"] = {
248554,
248561,
265251,
},
["Invertir lanzamiento de montar de Cromi"] = {
248555,
},
["Montar sobre Cooper"] = {
248559,
},
["Cofre con oro"] = {
248568,
248571,
248573,
},
["Explosión de aflicción"] = {
248572,
},
["Limpieza del frente de batalla"] = {
248575,
},
["Dios antiguo de Cuerno de Ébano subyugado"] = {
248576,
249007,
},
["Diseño: ancla de pizarra vil"] = {
248582,
},
["Caparazón de Pinzota"] = {
248584,
},
["Diseño: coraza empírea"] = {
248589,
},
["Aguas vinculantes"] = {
248596,
273276,
},
["Esquema: zapatillas de reducción gravitacional"] = {
248600,
},
["Invocar elemental de marea esclavo"] = {
248605,
272257,
278986,
},
["Comprobar si hay malos"] = {
248607,
248608,
248611,
267844,
},
["Conversación de Talgath"] = {
248614,
},
["Recuerdo de Velen: Sargeras aparece ante el Triunvirato"] = {
248615,
248617,
},
["Entrar a matar"] = {
248621,
248622,
252095,
},
["Oración final"] = {
248628,
},
["El grupo está reunido"] = {
248630,
},
["Vuelo en cohete desde la Extensión Desgarrada"] = {
248633,
},
["Salamandra prepara el cohete"] = {
248634,
},
["Revelar cohete"] = {
248635,
},
["Diezmar a los débiles"] = {
248645,
248662,
315832,
316037,
316077,
329395,
351686,
453056,
1259886,
},
["¡Brebaje de ojo de tigre!"] = {
248648,
},
["Esquema: generador de agujeros de gusano: Argus"] = {
248661,
},
["Fervor de la Luz"] = {
248667,
},
["Géiser de azerita"] = {
248668,
291100,
291102,
},
["Tormento desenfrenado"] = {
248669,
248671,
},
["Invocar nodo de captura de azerita"] = {
248674,
262748,
262749,
},
["Invocar cañón"] = {
248679,
267200,
268169,
268201,
},
["Activar azerita"] = {
248688,
305698,
},
["Canción del mar"] = {
248694,
248695,
289971,
289974,
289975,
1240083,
1249457,
},
["Objetivo completado: disparo de barrica"] = {
248699,
},
["Montar en burro"] = {
248703,
},
["Conversación del disparo de barrica"] = {
248704,
},
["Ecos de fatalidad"] = {
248725,
248732,
248740,
248835,
},
["Barrica de pescado"] = {
248728,
248738,
},
["Llamada ardiente"] = {
248729,
},
["The Siren's Call: Force Cast Play Scene"] = {
248731,
},
["Enlaza la sierpe"] = {
248734,
},
["Crepúsculo eterno"] = {
248736,
},
["Avisar a jugadores de Crepúsculo eterno"] = {
248742,
},
["Patrón: calzones de tejido de luz (Rango 1)"] = {
248752,
},
["Artimaña de ladrones"] = {
248762,
},
["Invisibilidad del Vindicaar"] = {
248778,
248820,
},
["Embozo de ecos Arcanos"] = {
248779,
250832,
251491,
251492,
254809,
},
["Lanza de fatalidad"] = {
248789,
248861,
},
["Lista de bocetos: tallar gemas de Argus"] = {
248792,
},
["Lista de bocetos: coronas de Argus"] = {
248797,
},
["Lista de patrones: peletería de Argus"] = {
248798,
},
["Carga de cruzado"] = {
248802,
248803,
249982,
},
["Marcar el Tiburón Blanco"] = {
248805,
},
["Aplauso"] = {
248806,
452458,
452461,
452471,
1266754,
},
["Cortando cebolla"] = {
248808,
250130,
},
["Invocar a Níquel"] = {
248809,
},
["Silencio envolvente"] = {
248818,
},
["Perro de caza"] = {
248828,
},
["Spawn Event 1 Check"] = {
248834,
},
["Plátanos de invisibilidad"] = {
248838,
283930,
},
["Engendrar clon"] = {
248840,
},
["Llamada a la Luz"] = {
248851,
},
["Spawn Event 2 Check"] = {
248852,
},
["Spawn Event 3 Check"] = {
248853,
},
["Spawn Event 4 Check"] = {
248854,
},
["Maestría con portales"] = {
248855,
},
["Succión mágica"] = {
248857,
250179,
},
["Agua de visión"] = {
248858,
},
["Remaches empíreos"] = {
248864,
},
["Peto empíreo"] = {
248867,
},
["Placa trasera empírea"] = {
248869,
},
["Prototipo de zapatillas de reducción gravitacional: cubierta"] = {
248872,
},
["Prototipo de zapatillas de reducción gravitacional"] = {
248873,
248874,
248875,
},
["Calibrando zapatillas"] = {
248876,
248877,
},
["Prototipo de zapatillas de reducción gravitacional: salto 01"] = {
248879,
},
["Prototipo de zapatillas de reducción gravitacional: salto 02"] = {
248880,
},
["Prototipo de zapatillas de reducción gravitacional: salto 03"] = {
248881,
},
["¡Capturado!"] = {
248883,
},
["Polimorfia crítica"] = {
248888,
},
["Sacar"] = {
248893,
},
["Teletransportarse a Baliza de teletransporte"] = {
248899,
},
["A Harsh Mistress - Clear Auras"] = {
248903,
},
["Poción de potenciación"] = {
248905,
248921,
},
["A Harsh Mistress - Text Aura 01"] = {
248907,
},
["A Harsh Mistress - Text Aura 02"] = {
248908,
},
["Aceite para curtir de Enstraa"] = {
248914,
},
["Destruir esterillas: abandonar: coraza empírea"] = {
248916,
},
["Toque de la tormenta"] = {
248918,
257773,
},
["Bendición de clamacielos"] = {
248922,
257730,
},
["Reproducir escena de cliente"] = {
248923,
248955,
258631,
258633,
279570,
281154,
},
["Abandonar teletransporte de vehículos"] = {
248935,
249937,
249939,
},
["Vudú de libertad"] = {
248936,
},
["Aro empíreo"] = {
248937,
},
["Engarce de heseliana empírea"] = {
248938,
},
["Engarce de malaquita florida empírea"] = {
248939,
},
["Corona empírea"] = {
248940,
},
["Destruir esterillas: abandonar: corona empírea"] = {
248943,
},
["Llorando"] = {
248944,
},
["Grietas del suelo"] = {
248946,
288423,
},
["Cadáver chamuscado"] = {
248949,
288492,
},
["Engendrador de la Horda"] = {
248950,
},
["Apaciguando"] = {
248951,
268299,
281874,
401104,
410979,
},
["Otorgar activador de la Sentencia de la Luz"] = {
248952,
},
["Otorgar vínculo del corazón vil"] = {
248953,
},
["Periódico"] = {
248957,
272952,
328005,
328759,
331360,
336104,
1236817,
},
["Insectos que pican"] = {
248961,
},
["Rompiendo..."] = {
248964,
250819,
252030,
264391,
},
["Atrapando"] = {
248965,
260536,
290695,
295903,
317224,
318207,
363307,
365846,
396205,
417358,
417894,
1249075,
1253891,
1265538,
1265545,
1265552,
1265553,
1265554,
1265555,
1267204,
1269002,
},
["Tropa de Argus - Reclutar tábidos viles"] = {
248970,
},
["Tropa de Argus - Reclutar tábido del Vacío"] = {
248972,
},
["Tropa de Argus - Reclutar Ejército de la Luz"] = {
248974,
},
["Tábido vil"] = {
248978,
248979,
},
["Tábido del Vacío"] = {
248980,
248981,
},
["Ejército de la Luz"] = {
248982,
248983,
},
["Lanzar dardo"] = {
248988,
270302,
270510,
272693,
272704,
277409,
},
["Elegir Llamada a la Luz"] = {
248996,
},
["Otorgar Llamada a la Luz"] = {
248997,
},
["Elegir aparato de invisibilidad del Vindicaar"] = {
248999,
},
["Otorgar aparato de invisibilidad del Vindicaar"] = {
249000,
},
["Otorgar baliza de teletransporte del Vindicaar"] = {
249001,
},
["Elegir baliza de teletransporte del Vindicaar"] = {
249002,
},
["Elegir ensamblaje bélico forjado por la Luz"] = {
249003,
},
["Otorgar traje mecánico forjado por la Luz"] = {
249004,
},
["Crear puerta"] = {
249005,
249915,
249950,
},
["Gran desplazamiento"] = {
249009,
},
["Crear cebolla"] = {
249012,
},
["Reacción: Pasos hediondos"] = {
249014,
},
["Reacción: Ascuas ardientes"] = {
249015,
},
["Reacción: Objetivo"] = {
249016,
},
["Reacción: Singularidad Arcana"] = {
249017,
},
["Aura de detección"] = {
249044,
307393,
436330,
},
["Activador de Explosión apocalíptica"] = {
249048,
},
["¡+2 puntos de victoria!"] = {
249049,
},
["¡+1 punto de victoria!"] = {
249050,
},
["¡+16 puntos de victoria!"] = {
249051,
},
["¡+12 puntos de victoria!"] = {
249052,
},
["Potenciación: amarilla"] = {
249053,
249907,
},
["Potenciación: roja"] = {
249054,
249908,
},
["Potenciación: verde"] = {
249055,
249909,
},
["Potenciación: azul"] = {
249056,
249910,
},
["Cancelar aura y actualizar cambio de fase"] = {
249059,
},
["Echarlo fuera"] = {
249063,
256204,
},
["Ranas capturadas"] = {
249076,
},
["Entrada inestable"] = {
249082,
},
["Hablar con leal de Zul"] = {
249083,
277176,
277177,
},
["Bestia mensajera"] = {
249092,
249093,
},
["Teletransportador"] = {
249094,
1224523,
1230515,
1230526,
1230527,
1264244,
1264261,
1264267,
},
["Modificación de escala +40 %"] = {
249096,
1271264,
},
["Battle Suit Cosmetic Field of Fire"] = {
249099,
249100,
},
["Traspasando las puertas"] = {
249106,
249107,
},
["Liberando moscasangres"] = {
249108,
250131,
},
["Administrando veneno"] = {
249110,
250132,
},
["Boss Fell Reaver Approach"] = {
249111,
249112,
},
["Disipación débil"] = {
249115,
},
["Boss Fel Reaver Defeated"] = {
249117,
},
["Drain Sapped Voidlord Cosmetic"] = {
249120,
},
["Condenación final"] = {
249121,
467900,
},
["Boss Portal Keeper Approach"] = {
249124,
},
["Boss Portal Keeper Defeated"] = {
249125,
},
["Escudo de enfermedad"] = {
249129,
},
["Famished Broken Cannibalize Ooze Cosmetic"] = {
249133,
},
["Boss Hounds Approach"] = {
249145,
249424,
},
["Boss Hounds Defeated"] = {
249147,
},
["Boss War Council Approach"] = {
249152,
},
["Boss War Council Defeated"] = {
249154,
},
["Carga unida"] = {
249197,
249524,
},
["Boss Eonar Approach"] = {
249247,
},
["Falla ardiente"] = {
249252,
249253,
249254,
250722,
},
["Falla vil"] = {
249262,
249265,
249266,
},
["Contrarrestar"] = {
249279,
249821,
253683,
255342,
385256,
},
["Invocar a combatiente demoníaco"] = {
249280,
},
["Erradicación acuciante"] = {
249293,
},
["Efecto pantalla de Residuo de Vacío"] = {
249294,
},
["Transformación de Eonar"] = {
249296,
},
["Llamas de recreación"] = {
249297,
249303,
249418,
},
["Golpe enajenado"] = {
249298,
},
["Invocar a combatiente forjado por la Luz"] = {
249321,
255706,
},
["Armonización: amarilla"] = {
249323,
},
["Armonización: roja"] = {
249324,
},
["Armonización: verde"] = {
249325,
},
["Armonización: azul"] = {
249326,
},
["Reforjando llave del arsenal"] = {
249330,
},
["Invocar guardias etéreos"] = {
249335,
249336,
},
["Velocidad de crucero"] = {
249352,
},
["Modo ánima"] = {
249359,
249362,
},
["Vendando..."] = {
249366,
},
["Boss Eonar Saved"] = {
249373,
},
["Alijo de suministros de guerra"] = {
249376,
249378,
},
["Cosmetic Heal Channel"] = {
249402,
},
["Wing 01 Cleared"] = {
249441,
249674,
},
["Puerta del arsenal abierta"] = {
249444,
},
["Abrir el arsenal del Triunvirato"] = {
249446,
},
["Partida del Vindicaar"] = {
249454,
},
["Llegada del Vindicaar"] = {
249456,
},
["Explosión de ruina"] = {
249458,
},
["¡Todo a babor!"] = {
249489,
},
["¡Todo a estribor!"] = {
249490,
},
["¡Avante a toda máquina!"] = {
249491,
},
["Corbeta de Kul Tiras"] = {
249498,
},
["Estado de las Sombras"] = {
249500,
},
["Rompiendo"] = {
249518,
252320,
284290,
311972,
312001,
312003,
317649,
366402,
417201,
433144,
1266675,
1266676,
},
["Precognición temporal"] = {
250252,
250253,
252488,
},
["Genérico - Aviso urbano - Socializar con transeúnte (seleccionar a uno mismo)"] = {
249526,
},
["Demolido"] = {
249535,
356039,
},
["Motores"] = {
249536,
},
["Demolición diabólica"] = {
249539,
249541,
},
["Explosión"] = {
249543,
249544,
249547,
249549,
261618,
272028,
281973,
302487,
303220,
309024,
451579,
451581,
451584,
454636,
467008,
472740,
473473,
473589,
1232754,
1232848,
1252444,
1268769,
1283132,
1308751,
1309171,
},
["Abandonar nave"] = {
249568,
},
["¡Cañones de babor, fuego!"] = {
249592,
},
["¡Cañones de estribor, fuego!"] = {
249594,
},
["Estado vil"] = {
249595,
},
["Viento de cola"] = {
249597,
270001,
308200,
374149,
374154,
375556,
378105,
391958,
393597,
},
["Esencia en erupción"] = {
249629,
},
["Genérico - PNJ urbano - Trabajador - Necesidad de empujar - Llevar carga a destino, uno mismo"] = {
249650,
},
["Sello del arsenal"] = {
249655,
},
["Abrir el arsenal"] = {
249656,
},
["Pozo Sagrado"] = {
249676,
249677,
250707,
},
["Exterminio resonante"] = {
249680,
249686,
249724,
},
["Genérico - PNJ urbano - Trabajador - Eliminar necesidad - Llevar carga a punto de destino, uno mismo"] = {
249683,
},
["Empezar encuentro"] = {
249685,
249862,
253671,
253672,
},
["Cambiar asiento"] = {
249695,
},
["Cortando comida"] = {
249697,
},
["Reiniciar facción"] = {
249708,
253674,
260915,
},
["Escudo de Luz potenciado"] = {
249715,
},
["Hélice"] = {
249716,
249725,
},
["Llevar barrica"] = {
249732,
260516,
302318,
306708,
312430,
317266,
317397,
},
["Vínculo de dolor"] = {
249755,
},
["Boss Bounty Hunter Approach"] = {
249794,
},
["Boss Engineer Approach"] = {
249802,
},
["Comandante Atalaa asesinada"] = {
249805,
},
["Boss Engineer Defeated"] = {
249807,
},
["No interactivo"] = {
249823,
253280,
253281,
336705,
},
["Semblante del titán"] = {
249863,
},
["Aura de ataque"] = {
249865,
},
["Ganador"] = {
249868,
255320,
255335,
369809,
369810,
412514,
},
["Patada de burro"] = {
249869,
},
["Micronax"] = {
249870,
249889,
},
["Garras abrasadoras"] = {
249875,
249876,
404939,
404942,
},
["Onda virulenta"] = {
249877,
249878,
249879,
249880,
249881,
249882,
},
["Enfoque de Micronax"] = {
249888,
},
["Reprensión Sagrada"] = {
249896,
249897,
249901,
249902,
249903,
250366,
250702,
254521,
254523,
},
["Avisar a los jugadores del fragmento de desesperación"] = {
249905,
},
["Invocar barrera rompible 3"] = {
249906,
},
["Circuito de entrenamiento - Marcar controlador"] = {
249911,
},
["Mejora de armas"] = {
249920,
},
["Fuga de vileza"] = {
249922,
},
["Máscara de médico brujo"] = {
249925,
},
["Engendro de alma"] = {
249926,
},
["Salva de la Garra"] = {
249932,
249933,
252112,
},
["Control de almas"] = {
249943,
},
["Fin de Disolver"] = {
249944,
262165,
},
["Conversación de inicio del asalto a la Guardia de las Sombras"] = {
249945,
},
["Emanación oscura"] = {
249946,
},
["Destruye el muro e inicia el asalto"] = {
249952,
},
["Obliterum primigenio"] = {
249954,
249956,
249957,
249958,
249959,
249960,
249961,
249962,
249964,
249965,
249966,
},
["Summon Locus Walker After Boss 2"] = {
249955,
},
["Locus Walker Takes the Staff Pt 1 Conversation"] = {
249963,
},
["Destruir bastón de Saprish"] = {
249967,
},
["Arma Sagrada"] = {
249976,
},
["Cielo llameante"] = {
249984,
270758,
},
["Sin residuos de azerita"] = {
249986,
},
["Conversación inicial de Alleria"] = {
249987,
},
["Aceptar TH"] = {
249988,
253441,
253444,
253446,
263435,
263452,
263566,
263660,
263752,
263797,
264273,
264283,
264393,
265158,
265325,
265340,
265425,
265604,
266046,
267121,
267122,
268921,
269080,
269577,
270181,
270204,
270249,
270251,
270257,
270260,
270262,
270550,
270552,
270554,
270556,
286003,
},
["Poder de los loa"] = {
249990,
},
["Cohete con propulsión a cohete"] = {
249991,
},
["Tornado de agua"] = {
249992,
257864,
387732,
389745,
},
["Eyección oscura"] = {
249994,
},
["Velocidad delirante"] = {
249998,
},
["Cambio de las Sombras"] = {
250000,
},
["Conversación en que Alleria describe a L'ura"] = {
250011,
},
["Ecos de Shadra"] = {
250013,
250020,
250022,
250028,
250050,
256036,
256116,
257066,
257074,
257291,
258611,
258612,
263069,
263092,
263093,
263094,
263096,
263100,
},
["Iniciar escena final de mazmorra de Argus (sin vídeo)"] = {
250018,
},
["Conversación de transformación de Alleria (sin vídeo)"] = {
250019,
},
["Iniciar escena final de mazmorra de Argus (con vídeo)"] = {
250021,
},
["Talismán de contrahechizo"] = {
250023,
},
["Conversación de transformación de Alleria (con vídeo) 1"] = {
250024,
},
["Conversación de transformación de Alleria (con vídeo) 2"] = {
250025,
},
["Conversación de llamas"] = {
250026,
},
["Forma del Vacío de Alleria"] = {
250027,
},
["Determinar final de mazmorra de Argus"] = {
250029,
},
["Drenando sangre"] = {
250031,
},
["Arsenal: armas forjadas por la Luz"] = {
250032,
},
["Restos sombríos"] = {
250036,
263098,
},
["Indefenso"] = {
250044,
360415,
},
["Crear grabado"] = {
250052,
250054,
250056,
250058,
},
["Sésil activado"] = {
250061,
},
["Sésil desactivado"] = {
250062,
},
["Orientación del pergamino de Kajosh"] = {
250082,
},
["Carga explosiva"] = {
250090,
271451,
329598,
469375,
469377,
469378,
469384,
469592,
470047,
470049,
470158,
},
["Mensajero bola de cañón"] = {
250091,
},
["Libro de los Muertos"] = {
250092,
},
["Maquinaciones de Aman'thul"] = {
250095,
250097,
},
["Marcar a Reade"] = {
250098,
},
["Vigilante activado"] = {
250100,
},
["Mazazo esquelético"] = {
250102,
},
["Lo'gwush el Valeroso"] = {
250115,
},
["Impacto de ¡Despegue!"] = {
250117,
},
["Marcar a Lucille"] = {
250118,
},
["Decirle a Rebecca que se mueva a la ubicación C"] = {
250119,
},
["Toque de Krag'wa"] = {
250127,
259947,
},
["Disipar Toque de Krag'wa"] = {
250134,
},
["Pasos hediondos"] = {
250139,
250140,
},
["Granada de azerita"] = {
250141,
250142,
258672,
258673,
274680,
274686,
282553,
282894,
383675,
},
["Runa vantus: Aggramar"] = {
250143,
250144,
},
["Runa vantus: Argus el Aniquilador"] = {
250145,
250146,
},
["Runa vantus: Kin'garoth"] = {
250147,
250148,
},
["Runa vantus: Eonar, la Patrona de la Vida"] = {
250149,
250150,
},
["Runa vantus: Rompemundos garothi"] = {
250152,
250153,
},
["Bolsa"] = {
250154,
257219,
},
["Runa vantus: Canes manáfagos de Sargeras"] = {
250155,
250156,
},
["Runa vantus: Imonar Cazador de Almas"] = {
250157,
250158,
},
["Runa vantus: Guardiana de los portales Hasabel"] = {
250159,
250160,
},
["Runa vantus: Aquelarre shivarra"] = {
250162,
250163,
},
["Runa vantus: Varimathras"] = {
250164,
250165,
},
["Runa vantus: Consejo de Guerra"] = {
250166,
250167,
},
["Recuerdo de Velen: Huida de Argus"] = {
250174,
254671,
},
["Carga explosiva forjada por la Luz"] = {
250175,
250176,
},
["Desaparición de Velen"] = {
250178,
},
["Amplificar desgarro del Vacío"] = {
250182,
250185,
251115,
251116,
},
["Haz explosivo"] = {
250183,
250186,
253000,
},
["Tótem de reanimación"] = {
250190,
252720,
252726,
252728,
253626,
},
["Vudú malvado"] = {
250192,
255960,
255967,
255968,
255970,
255971,
255972,
272618,
},
["Invocar bestia de sangre, en llamas"] = {
250198,
},
["Recoger lombrioído"] = {
250199,
},
["Quemado por el fuego"] = {
250201,
},
["El hijo de la Luz y las Sombras"] = {
250203,
1270272,
},
["Distorsión completada"] = {
250204,
},
["Tótem de alma"] = {
250210,
255642,
},
["Bajastral"] = {
250225,
250226,
250228,
},
["Ancla de alma"] = {
250229,
256675,
259537,
},
["Maleficio menor: sáurido"] = {
250238,
},
["Dilatación de poder"] = {
250244,
},
["Poder ascendente"] = {
250245,
353234,
353237,
353279,
353280,
356972,
1238266,
},
["Poder descendente"] = {
250246,
427626,
},
["Canalizar portal del Vacío"] = {
250250,
},
["Arma presta"] = {
250254,
},
["Lanza de choque potenciada"] = {
250255,
},
["Electrificar potenciado"] = {
250256,
250257,
},
["Salto tóxico"] = {
250258,
250259,
250708,
395961,
395963,
395964,
},
["Transformación de dragón a humanoide"] = {
250260,
},
["¡Suéltalo!"] = {
250261,
267134,
},
["Sangre rebosante"] = {
250262,
250263,
},
["Pergaminos robados"] = {
250265,
},
["Huevo de tortuga"] = {
250276,
},
["Sumergido - NYI"] = {
250277,
},
["Dardos de cerbatana envenenados"] = {
250278,
},
["Traje dañado"] = {
250279,
250286,
},
["Dardo de punta envenenada"] = {
250280,
267934,
},
["Pergamino de ilusión: Malandrín"] = {
250284,
250337,
},
["Terror inducido por el veneno"] = {
250285,
},
["Envenenado recientemente"] = {
250291,
},
["Tiempo de reutilización de Sentencia de la Luz"] = {
250300,
},
["Comprobar si se han completado ambas misiones"] = {
250304,
},
["Marca de misión"] = {
250307,
251520,
266317,
267099,
},
["Soltar bolsa de sangre"] = {
250308,
250310,
},
["Liberar a forjado por la Luz"] = {
250325,
},
["Aliado forjado por la Luz"] = {
250327,
250336,
250339,
250341,
},
["Tormento de Aman'thul"] = {
250335,
252479,
259068,
},
["Invocar espíritu zombi"] = {
250338,
},
["Seguidor de Bwonsamdi"] = {
250354,
},
["Polvo al polvo"] = {
250355,
},
["PNJ quemando cadáveres"] = {
250358,
},
["Pulverizador de descarga de agua"] = {
250359,
},
["Ola de sanación en masa"] = {
250360,
},
["Habitante de cueva"] = {
250364,
},
["Hedor nocivo"] = {
250368,
259572,
301826,
301850,
},
["Náuseas persistentes"] = {
250372,
259574,
},
["Corazón de Luz"] = {
250383,
},
["Caparazón refractivo"] = {
250386,
252207,
252208,
},
["Invocar lombrioídos"] = {
250387,
},
["Carga felina"] = {
250396,
250397,
250398,
250399,
},
["Evacuando"] = {
250404,
319079,
319295,
319760,
1239742,
},
["Carne cruda"] = {
250426,
294947,
},
["Traje destruido"] = {
250427,
},
["Animaciones ebrias"] = {
250429,
},
["Activar matriz"] = {
250430,
},
["Salto de cruzado"] = {
250434,
251484,
251485,
251691,
},
["Ensamblaje bélico forjado por la Luz activado"] = {
250437,
},
["Consumir comida"] = {
250438,
250439,
250493,
},
["Mutación de sangre"] = {
250451,
258080,
},
["Embarcando"] = {
250455,
250458,
397762,
399780,
},
["Comunicación de sangre"] = {
250465,
},
["Baldosa de púas"] = {
250477,
250478,
250479,
},
["Trampas mogu"] = {
250480,
},
["Aumento de sanación y daño en la isla"] = {
250483,
},
["Tomar matriz y activar Sentencia de la Luz"] = {
250492,
251548,
},
["Nodo de taxi"] = {
250498,
},
["Temblor de aterrizaje"] = {
250519,
250520,
},
["Temblor de relámpago"] = {
250521,
},
["Torrente del Vacío visual"] = {
250522,
},
["Haz amarillo"] = {
250525,
},
["Haz naranja"] = {
250526,
},
["Esencia de espíritu"] = {
250529,
250530,
450595,
450596,
1233447,
1233478,
1284646,
1293072,
1293091,
},
["Invocación forjada por la Luz"] = {
250531,
},
["Escudo exánime"] = {
250532,
419539,
},
["Haz final"] = {
250534,
},
["Sustitución de animación: sirena de pie"] = {
250535,
},
["Canción de Lugeia"] = {
250543,
},
["Darle un toque a exánime"] = {
250544,
},
["Enseñar nodo de taxi: Vindicaar 1"] = {
250545,
},
["Final de lanzamiento de jugador"] = {
250553,
},
["Ritual de Bwonsamdi"] = {
250560,
},
["Encendiendo antorcha..."] = {
250572,
},
["Rugido atontador"] = {
250573,
},
["Canal de estasis"] = {
250584,
251046,
},
["Descargas terráneas"] = {
250593,
},
["Incienso de batalla"] = {
250595,
250596,
250597,
250599,
},
["Colapso de alma"] = {
250624,
346878,
346879,
},
["Explosión de filacteria"] = {
250626,
},
["Llama fusionada"] = {
250634,
250676,
253082,
},
["Canalización de Agujero negro"] = {
250635,
},
["Subir a vehículo - Viaje 001"] = {
250636,
},
["Misil del Vacío periódico"] = {
250640,
250643,
250644,
},
["Bálsamo del jefe"] = {
250647,
251088,
},
["Toque del cosmos"] = {
250648,
},
["Canalización de Orbe del Vacío"] = {
250649,
},
["Inicio del encuentro"] = {
250650,
},
["Canalización de Aflicción del Vacío"] = {
250654,
},
["Marcar a jugador de Xibala"] = {
250659,
},
["Machaque de falla"] = {
250660,
250661,
250730,
250850,
251679,
251680,
251681,
},
["Embrujo fantasmal"] = {
250665,
255281,
255364,
255468,
},
["Teñido de peste"] = {
250674,
250678,
},
["Algo se mueve"] = {
250687,
250688,
250689,
250690,
},
["Poder fusionado"] = {
250692,
250740,
250753,
250756,
250759,
250761,
},
["Acumulación Arcana"] = {
250693,
378074,
},
["Llegada al Ala 3"] = {
250695,
},
["Entrar en área Sagrada"] = {
250698,
},
["Acercamiento al jefe Aggramar"] = {
250700,
250728,
},
["Invocar activador"] = {
250710,
},
["Esfera de animación"] = {
250715,
250716,
250717,
255731,
255732,
},
["Fuente de cinta de las almas"] = {
250719,
256668,
},
["Enseñar nodo de taxi: Recoveco Krokul"] = {
250720,
},
["Comprobar estado del mundo"] = {
250731,
251553,
},
["Bálsamo de flor de tumba"] = {
250733,
},
["Grabando geografía"] = {
250734,
},
["Tragadón sangriento"] = {
250735,
},
["Untar bálsamo de flor de tumba"] = {
250736,
},
["Copiar apariencia"] = {
250738,
319431,
319542,
460992,
},
["Visión de ultratumba"] = {
250741,
},
["Reflector"] = {
250744,
},
["Visual de alijo del Vacío sellado"] = {
250745,
},
["Efecto de logro de Abalanzamiento de las Sombras"] = {
250747,
},
["Mirada cósmica"] = {
250752,
250755,
250757,
250758,
250763,
250824,
250900,
250912,
},
["Fango liberado"] = {
250764,
},
["Vacío parasitante"] = {
250765,
250896,
251498,
1262506,
1262507,
},
["Charco de Vacío puro"] = {
250766,
},
["Parásito del Vacío"] = {
250767,
451311,
451963,
451964,
},
["Susurros de L'ura"] = {
250768,
},
["Sosteniendo una manzana"] = {
250769,
},
["Sosteniendo una poción"] = {
250770,
},
["Municiones explosivas"] = {
250771,
250772,
250773,
},
["Cargando cañón"] = {
250774,
252504,
252505,
},
["Chadwick Paxton renegado sangrando"] = {
250778,
},
["Usar enlace con la matriz"] = {
250779,
},
["Arreglando a Chadwick"] = {
250780,
254820,
},
["Palabra de L'ura"] = {
250781,
},
["Recuperando piernas"] = {
250782,
},
["Falla exotérmica"] = {
250789,
},
["Liberación de Alleria"] = {
250791,
},
["Resolución de Brisaveloz"] = {
250792,
250794,
},
["Comprobar si se han completado todas las misiones"] = {
250795,
},
["Acercarse a Varimathras"] = {
250797,
254650,
},
["Iniciar gesta de desbloqueo de elfo del Vacío"] = {
250798,
},
["Impacto de haz de alma"] = {
250799,
},
["Ráfaga piroclástica"] = {
250800,
250805,
250807,
250808,
250818,
252790,
},
["Jefe del aquelarre derrotado"] = {
250806,
},
["Visión de orbe del Vacío"] = {
250809,
},
["Busto parlante de las ruinas"] = {
250810,
},
["Chupacerebros"] = {
250811,
},
["Comer mosca"] = {
250812,
},
["Sostener martillo y clavo"] = {
250817,
362776,
},
["Presión creciente"] = {
250820,
},
["Incitado"] = {
250826,
250828,
},
["Corazón vil de Argus"] = {
250827,
251493,
251494,
254810,
},
["Baliza de teletransporte del Vindicaar"] = {
250831,
},
["Tentáculo del Vacío"] = {
250834,
250846,
250848,
277597,
277652,
277654,
277655,
312720,
453395,
473288,
},
["Presentarse"] = {
250835,
250837,
},
["Evento de finalización"] = {
250838,
},
["Retraso de finalización actual"] = {
250839,
},
["Retraso de evento de finalización"] = {
250842,
250843,
},
["Gema de clamacielos"] = {
250845,
250849,
250996,
251020,
254999,
},
["Evaporado"] = {
250847,
},
["Nave accidentada"] = {
250852,
},
["Brillo de cueva"] = {
250854,
},
["Invocar hombre de mimbre"] = {
250858,
251555,
},
["Activador de área de comprobación de alcance"] = {
250861,
},
["Invocar a PNJ de escolta Joan"] = {
250862,
},
["Pisotón temerario"] = {
250863,
250868,
290543,
290544,
},
["Emboscada 1"] = {
250864,
},
["Favor del mar"] = {
250865,
250866,
255452,
},
["Suicidarse"] = {
250867,
255206,
270207,
301114,
430208,
444707,
},
["Colisión de fuego vil"] = {
250869,
290545,
},
["Poción de sanación costera"] = {
250870,
252382,
252383,
252384,
},
["Poción de maná costera"] = {
250871,
252385,
252386,
252387,
},
["Poción de rejuvenecimiento costera"] = {
250872,
252388,
252389,
252390,
},
["Aura de exclusión de fase"] = {
250874,
258437,
},
["Cancelar aura de exclusión de fase"] = {
250875,
},
["Vindicaar"] = {
250877,
},
["Poción de pies ligeros"] = {
250878,
252394,
252395,
252396,
},
["Fortificación de la Luz Abisal"] = {
250879,
},
["Bombardeo de choque vil"] = {
250880,
250885,
250887,
250888,
290546,
290547,
290548,
290549,
},
["Montar en bote de remos"] = {
250886,
},
["El Vindicaar se vuelve dorado"] = {
250890,
250892,
},
["Emboscada 2"] = {
250894,
},
["Transformación de hombre de mimbre PH"] = {
250902,
},
["Salto sangriento"] = {
250904,
250909,
},
["Teach Taxi Node: Destiny Point"] = {
250905,
},
["Llamada del acechador del Vacío"] = {
250908,
250966,
251035,
251121,
},
["Enfermo de amor"] = {
250911,
},
["Paracaídas propulsor"] = {
250917,
250921,
262359,
361929,
},
["Fel Hand Cosmetic"] = {
250923,
},
["Inmunidad de fango vil"] = {
250924,
},
["Colisión hendiente"] = {
250925,
251276,
385762,
386259,
386462,
386665,
386666,
387635,
},
["Terreno hendiente"] = {
250926,
},
["Ambiente"] = {
250928,
250930,
},
["Remolino vil"] = {
250929,
},
["Corrupción del Dios de la Sangre"] = {
250932,
},
["Gran inmolación"] = {
250933,
},
["Garras oxidadas"] = {
250937,
250938,
},
["Cancelar montar en bote de remos"] = {
250940,
},
["Gema de clamacielos sobrecargada"] = {
250942,
250959,
250995,
},
["Cancelar objetivo de sujetar remo"] = {
250945,
},
["Aviso: Soy una alimaña"] = {
250946,
},
["Muerte instantánea: alimaña"] = {
250948,
},
["Descarga de sentencia"] = {
250949,
},
["Cuchillas segadoras"] = {
250951,
250953,
},
["Esencia persistente"] = {
250954,
},
["Poción de ocultación"] = {
250956,
250960,
252400,
252401,
252402,
},
["Machaque aterrador"] = {
250961,
250962,
311023,
314883,
},
["Aluvión sobrecogedor"] = {
250963,
250964,
254431,
254432,
},
["Lanzamiento inverso de Descarga de sentencia"] = {
250965,
},
["Estableciendo base"] = {
250994,
},
["Advertir sobre gema de clamacielos"] = {
250997,
},
["Hora de equiparse"] = {
250999,
},
["Dibujo de círculo ritual"] = {
251002,
},
["Avance de paso de conversación"] = {
251008,
},
["Entregar pez"] = {
251025,
},
["Dentellada virulenta"] = {
251026,
},
["Frasco de Flynn"] = {
251027,
},
["Sombras en erupción"] = {
251033,
257238,
257240,
257484,
},
["Invocar campo de batalla de combatiente forjado por la Luz"] = {
251036,
},
["Invocar escolta de Flynn"] = {
251037,
},
["Engendro etéreo del Vacío"] = {
251038,
},
["Corte desgarrador"] = {
251040,
254320,
260291,
},
["Teletransporte: El Vindicaar"] = {
251041,
},
["Acometida aterradora"] = {
251042,
251043,
},
["Runa vil explosiva"] = {
251047,
251048,
},
["Corazón de cerdo"] = {
251049,
},
["Explosiones"] = {
251052,
251060,
},
["Transporte de túnel"] = {
251053,
251054,
251055,
251056,
},
["Garras filtrantes"] = {
251058,
},
["Flynn lanza el frasco"] = {
251065,
},
["Polimorfia: Talbuk"] = {
251073,
},
["Furia de la gran profesora"] = {
251075,
251103,
251111,
},
["Círculo de Luz"] = {
251076,
251077,
348540,
1256029,
},
["Salto en picado"] = {
251078,
251084,
251085,
254497,
259946,
},
["Visiones oscuras"] = {
251083,
},
["Moler ingredientes"] = {
251087,
},
["Derrumbe"] = {
251089,
311387,
311565,
311620,
369910,
369911,
375215,
375222,
375227,
381240,
381243,
382009,
385415,
385818,
386501,
420207,
465547,
},
["Ordenar bombardeo"] = {
251091,
263214,
},
["Golpe temible"] = {
251094,
},
["Camino púrpura"] = {
251095,
},
["Camino naranja"] = {
251097,
},
["Camino verde"] = {
251098,
},
["Fisura en erupción"] = {
251100,
386660,
394154,
439021,
},
["Huellas de gato del camino púrpura"] = {
251101,
},
["Capa de antoran"] = {
251104,
},
["Pechera de antoran"] = {
251105,
},
["Darle a loh tamboreh - Ritual"] = {
251106,
},
["Sobrehombros de antoran"] = {
251107,
},
["Yelmo de antoran"] = {
251108,
},
["Leotardos de antoran"] = {
251109,
},
["Guantes de antoran"] = {
251110,
},
["Colocar bomba"] = {
251112,
251174,
251175,
},
["Esporas incrustadas"] = {
251123,
},
["Desgarramiento arcanético"] = {
251125,
},
["Esfera glacial"] = {
251128,
251130,
},
["Escudo de rectitud"] = {
251133,
251134,
},
["Tormenta del Vacío de elfo del Vacío"] = {
251139,
262605,
},
["Fuente para servir"] = {
251140,
280936,
299038,
301745,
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
["Poción de niebla marina"] = {
251143,
252397,
252398,
252399,
},
["Zambullida"] = {
251147,
304386,
304389,
318305,
},
["¡Al vuelo!"] = {
251148,
251149,
275326,
275327,
275328,
275329,
275330,
},
["Hoja del Alto Exarca"] = {
251150,
268742,
268753,
343088,
},
["Pedúnculo de espora"] = {
251153,
},
["Onda vil"] = {
251155,
251156,
},
["Colisión castigadora"] = {
251159,
},
["Cruz vil"] = {
251160,
422396,
432774,
},
["Abanico vil"] = {
251161,
},
["Mejunjes inestables"] = {
251163,
251164,
},
["Machaque descendiente"] = {
251166,
316954,
},
["Vileza crepitante"] = {
251170,
251172,
251173,
},
["Turalyon Talkie 1"] = {
251171,
},
["Turalyon Talkie 2"] = {
251177,
},
["Turalyon Talkie 3"] = {
251178,
},
["Turalyon Talkie 4"] = {
251179,
},
["Turalyon Talkie 5"] = {
251180,
},
["Turalyon Talkie 6"] = {
251181,
},
["Turalyon Talkie 7"] = {
251182,
},
["Mantener invocación de Rokhan"] = {
251184,
251236,
},
["Salto vapuleador"] = {
251187,
251188,
257969,
257970,
257971,
264682,
264683,
323107,
323110,
330693,
330694,
427292,
427293,
428096,
428097,
454629,
454630,
454634,
},
["Deflagración de astillero"] = {
251189,
},
["Tiburón fantasma"] = {
251191,
},
["Liberar la Luz"] = {
251192,
},
["Estatua de Sorvos"] = {
251193,
},
["Mantener invocación de Jo'chenga"] = {
251195,
256335,
},
["Invocar a Narez"] = {
251196,
},
["Mantener invocación de Bwu'ja"] = {
251197,
},
["Mantener invocación de Narez"] = {
251200,
},
["Mantener invocación de Zel'duk"] = {
251201,
},
["Invocar a Zel'duk"] = {
251202,
},
["Cosmetic - Demonic Circle (scale x2; Visual in Front)"] = {
251204,
},
["Decirle a Rebecca que se mueva al camino para la escolta"] = {
251207,
},
["Visión de portal de ánima abisal de elfo del Vacío"] = {
251208,
},
["Tótem de pesca de arrastre"] = {
251211,
251216,
},
["Aparición de jefe de falla"] = {
251212,
},
["Derruir"] = {
251218,
1227756,
},
["Darle un toque a Rokhan"] = {
251221,
},
["Cristal vil inestable"] = {
251225,
251233,
},
["Conversación de introducción de Baldrazar"] = {
251227,
},
["Reanimar ensamblaje"] = {
251229,
251237,
},
["Poción de piel de acero"] = {
251231,
252334,
252335,
252336,
},
["Cancelar invocación de Rokhan"] = {
251239,
},
["Cancelar aura: Aviso de alimaña"] = {
251241,
},
["Inspiración aterradora"] = {
251245,
},
["Embate bruto"] = {
251246,
},
["Destruyendo arca de almas"] = {
251249,
},
["Ayudante de Keula"] = {
251253,
251257,
},
["Festín de pescados"] = {
251254,
251258,
},
["Asustar a pterrordáctilo"] = {
251262,
251263,
},
["Explosión de humo vil"] = {
251265,
251266,
},
["Silbido de comida para alpacas"] = {
251267,
},
["Niña trol fantasmal - Completa"] = {
251270,
},
["Fase personal de desaparición instantánea"] = {
251273,
284761,
290777,
},
["Rugido pterrorizador"] = {
251274,
},
["Pterrordáctilo gritón"] = {
251275,
},
["Hojas corruptas"] = {
251279,
251280,
251281,
251282,
},
["Ven a mí"] = {
251283,
},
["Obediencia"] = {
251284,
354703,
364927,
},
["Flecha (fallo)"] = {
251287,
},
["Arco fiable para buitres de Sezahjin"] = {
251288,
},
["Tomar cobre"] = {
251289,
251297,
},
["Invocar a Corbyn"] = {
251291,
},
["Manos de garra"] = {
251292,
},
["Dar cobre"] = {
251294,
},
["Laberinto"] = {
251301,
251304,
},
["Golpe de vuelta colosal"] = {
251302,
330461,
338362,
},
["Transmutar: hierbas en menas"] = {
251305,
},
["Transmutar: hierbas en tela"] = {
251306,
},
["Transmutar: menas en gemas"] = {
251311,
},
["Esmeralda de Sondaluz"] = {
251315,
},
["Poción de sangre bullente"] = {
251316,
252341,
252342,
252343,
265514,
},
["Haz imperioso"] = {
251317,
251318,
251319,
},
["Forma del águila magna"] = {
251320,
},
["Fuga cáustica"] = {
251324,
251325,
},
["Escupir alquitrán"] = {
251329,
},
["Bofetada aceitosa"] = {
251330,
},
["Golpe del anochecer"] = {
251337,
251338,
251339,
},
["Catalejo de Flynn"] = {
251342,
280097,
},
["Forma de sangre"] = {
251344,
254119,
},
["Enfocando energía"] = {
251356,
},
["Barrido vil"] = {
251358,
316192,
},
["Visión de fantasma sombrío, enfadado"] = {
251361,
},
["Construir edificio"] = {
251362,
251407,
251410,
251476,
251477,
255867,
255868,
255869,
259031,
259176,
259559,
259560,
259992,
260017,
260024,
260039,
264536,
273957,
273964,
274325,
274328,
274331,
274333,
274334,
274378,
274381,
274535,
274537,
},
["Bastón del morador de cuevas helado"] = {
251364,
253085,
253705,
265287,
265693,
265694,
265695,
},
["Reclutar"] = {
251365,
251994,
252032,
266063,
266064,
269390,
269391,
269639,
274068,
274069,
281419,
281432,
306433,
},
["Teletransporte A - Inicio"] = {
251367,
},
["Teletransporte B - Inicio"] = {
251368,
},
["Teletransporte C - Imagen de Saprish"] = {
251369,
},
["Teletransporte D - Forja del Vacío"] = {
251370,
},
["Presentas tus respetos."] = {
251372,
},
["Presentando respetos"] = {
251373,
285525,
305185,
},
["Esporas oscuras"] = {
251378,
251379,
251380,
252072,
252073,
252134,
},
["Golpe cuádruple"] = {
251386,
251399,
},
["Haz torvo"] = {
251388,
},
["Fin de disolver dios antiguo"] = {
251389,
},
["Destruir puerta"] = {
251391,
258059,
},
["Ethereal Talkie 01"] = {
251393,
},
["Ethereal Talkie 02"] = {
251394,
},
["Ethereal Talkie 03"] = {
251395,
},
["Ethereal Talkie 04"] = {
251396,
},
["Invocar puerta de desenlace"] = {
251397,
},
["Cerrar puerta de desenlace"] = {
251398,
},
["Llevar guadaña"] = {
251400,
},
["Incontrolable"] = {
251401,
},
["Mochila de paracaídas"] = {
251403,
},
["Llevar fardo"] = {
251405,
},
["Invocar peón"] = {
251420,
258411,
},
["Engendro de barco de invasión de la Legión"] = {
251446,
},
["Fauces corruptoras"] = {
251447,
254760,
},
["Indumentaria: armadura del Triunvirato bruñida"] = {
251449,
},
["Indumentaria: atavío del Triunvirato de tejido ligero"] = {
251451,
},
["Escoria de fosa"] = {
251452,
251455,
251456,
251457,
},
["Indumentaria: malla de anillas del Triunvirato extraordinaria"] = {
251453,
},
["Indumentaria: placa de batalla del Triunvirato venerada"] = {
251454,
},
["Abrazo abisal"] = {
251458,
442422,
},
["Acecho del Vacío"] = {
251459,
251461,
},
["Circuito de entrenamiento - Marcar demosaurio y cuidador de desenlace"] = {
251460,
},
["Lanzar restos"] = {
251462,
},
["Cristal de la matriz del Vindicaar"] = {
251463,
255529,
},
["Infusión infernal"] = {
251466,
},
["Visión de transformación de druida"] = {
251471,
},
["Complete Scenario / Teleport To Deliverance Point"] = {
251472,
},
["Cuchilla ardiente"] = {
251473,
1264093,
},
["El Vindicaar destruye la puerta"] = {
251475,
},
["Marcar a peón"] = {
251480,
267591,
267650,
267674,
},
["Amparo protector"] = {
251501,
},
["Absorbiendo fuerza vital"] = {
251503,
268180,
},
["Mejorar edificio"] = {
251511,
251512,
259524,
259525,
260082,
260085,
274329,
274330,
274525,
274526,
274547,
274550,
},
["Retorno arcanético"] = {
251529,
},
["Send Event - Vindicaar Destroys Door"] = {
251530,
},
["Puño divino"] = {
251532,
269919,
},
["Invocar al fantasma liberado del cazador"] = {
251536,
},
["Llamar a Sar'jun"] = {
251537,
},
["Obsequio del Peregrino"] = {
251538,
251539,
251543,
251561,
},
["Antieyección"] = {
251540,
},
["Arengando"] = {
251542,
324812,
467003,
},
["Decir a los pasajeros que abandonen el vehículo"] = {
251544,
},
["Calor de blandón"] = {
251547,
},
["Aura de exclusión de fase de cazador"] = {
251551,
},
["Cancelar aura de exclusión de fase de cazador"] = {
251552,
},
["Exclusión de fase"] = {
251556,
253002,
253872,
254186,
254939,
259526,
264152,
},
["Cancelar exclusión de fase"] = {
251557,
253003,
254179,
254187,
254940,
259528,
264156,
},
["Marcar hombre de mimbre"] = {
251558,
},
["Gancho de Sur'jan"] = {
251559,
},
["Conversación completa actual"] = {
251560,
},
["Frío entorpecedor"] = {
251563,
251564,
397644,
397700,
397729,
397730,
397761,
},
["Equipo morado"] = {
251567,
251578,
},
["Aura de disipación"] = {
251568,
},
["Bomba de almas"] = {
251570,
260227,
},
["Detonación de Bomba de almas"] = {
251571,
},
["Detonación de Ráfaga de almas"] = {
251572,
},
["Aura de exclusión de fase de sacerdote"] = {
251573,
},
["Cancelar aura de exclusión de fase de sacerdote"] = {
251574,
},
["Decirle a Mercy que se mueva a la ubicación B"] = {
251576,
},
["Equipo morado (Horda)"] = {
251579,
},
["Quemar tótem"] = {
251584,
},
["Ráfaga de sombras"] = {
251585,
260483,
},
["Imbuir sombra"] = {
251587,
},
["Tromba divina"] = {
251590,
251591,
251593,
},
["Acometida tétrica"] = {
251601,
},
["En llamas, Disolver"] = {
251602,
},
["Cadáver infectado muerto"] = {
251604,
},
["Cadáver infectado muerto en llamas"] = {
251607,
},
["Bastón de Velen"] = {
251608,
},
["Invocar armiño"] = {
251610,
},
["Succionando almas"] = {
251615,
251663,
},
["Vínculo sangriento"] = {
251616,
337957,
337960,
1267028,
1267032,
1267044,
1277365,
},
["Activador de área de Urok"] = {
251629,
},
["Rito de vinculación"] = {
251630,
},
["Impulso divino"] = {
251631,
},
["Poder abrasador"] = {
251636,
251914,
254457,
},
["Darle un toque a Urok"] = {
251639,
},
["Resplandor de la Luz"] = {
251640,
251643,
251644,
252712,
252717,
},
["Poción de sanación astral"] = {
251645,
251646,
251651,
251658,
},
["Abandonar hombre de mimbre"] = {
251647,
251648,
},
["Tótem de Loti"] = {
251650,
251652,
251685,
272027,
},
["Eyección de hombre de mimbre"] = {
251653,
251655,
251669,
},
["Update Zone Auras and Phase Shift - 1 Second Delay"] = {
251654,
},
["Runa corruptora"] = {
251656,
},
["Poderío de Sur'jan"] = {
251664,
},
["Insignia del Gran Ejército"] = {
251671,
251977,
},
["Furia del Gran Ejército"] = {
251673,
251926,
},
["Cólera del ancestro"] = {
251683,
},
["Inutilizar"] = {
251684,
314180,
322744,
332183,
362310,
1247229,
},
["Forja del Vacío activa"] = {
251686,
251688,
},
["Comprobar si se han completado todas las misiones de la primera parte"] = {
251687,
},
["Ira de la matrona"] = {
251689,
251690,
},
["Tonel de pólvora de azerita"] = {
251693,
251694,
251695,
280820,
280821,
280833,
},
["Descarga de cólera"] = {
251703,
},
["Desenfreno vil"] = {
251706,
},
["Expulsión de brea"] = {
251714,
251715,
251716,
},
["Mascota Pa'ku"] = {
251717,
},
["Machaque de mugre"] = {
251718,
},
["Restablecer hechizo"] = {
251720,
},
["Placaje"] = {
251723,
},
["Elección: elfo del Vacío"] = {
251724,
},
["Elección: draenei forjado por la Luz"] = {
251725,
},
["Resguardo antiguo"] = {
251727,
297051,
297114,
297115,
297305,
300822,
300825,
300826,
389170,
389438,
389442,
},
["Favor antiguo"] = {
251728,
},
["Bendición ancestral"] = {
251729,
},
["Orbes viles"] = {
251731,
251732,
251733,
251734,
},
["Ola de destrucción"] = {
251736,
},
["Vientos de tormento"] = {
251739,
251740,
},
["Oscuridad opresiva"] = {
251743,
447023,
447025,
447042,
447047,
447049,
447075,
447104,
447107,
447112,
447119,
447120,
447150,
447154,
447236,
447237,
450633,
450635,
463083,
1226947,
1248709,
1270255,
},
["Erupción vil masiva"] = {
251745,
251747,
},
["Ata, el Señor Alado"] = {
251746,
252916,
257179,
289965,
289967,
},
["Item - Hunter T21 Survival 2P Bonus - Flanking Strikes Buffs Raptor Strike Crit"] = {
251751,
},
["Item - Hunter T21 Survival 4P Bonus - Mongoose Bite Buffs Raptor Strike Damage"] = {
251752,
},
["Item - Hunter T21 Marksmanship 4P Bonus - Marked Shot Sometimes Shoots Twice"] = {
251753,
},
["Item - Hunter T21 Marksmanship 2P Bonus - Marked Shot Buffs Focus Builders"] = {
251754,
},
["Item - Hunter T21 Beast Mastery 2P Bonus - Kill Command Damage"] = {
251755,
},
["Item - Hunter T21 Beast Mastery 4P Bonus - Kill Command Aspect of the Wild CD"] = {
251756,
},
["Item - Shaman T21 Elemental 2P Bonus - Lava Burst Buffs Maelstrom Spenders"] = {
251757,
},
["Item - Shaman T21 Elemental 4P Bonus - Earth Shock Overload"] = {
251758,
},
["Guadaña aterradora"] = {
251759,
251763,
251766,
251768,
},
["Destrucción de drenasangre"] = {
251760,
251775,
251784,
},
["Item - Shaman T21 Enhancement 4P Bonus - Rockbiter Buffs Fire/Nature Damage"] = {
251761,
},
["Item - Shaman T21 Enhancement 2P Bonus - Stormstrike Buffs Rockbiter"] = {
251762,
},
["Item - Shaman T21 Restoration 2P Bonus - Immediate Heal In Riptide Area"] = {
251764,
},
["Item - Shaman T21 Restoration 4P Bonus - Heal Copies to Player in Healing Rain"] = {
251765,
},
["Item - Demon Hunter T21 Havoc 2P Bonus - Eye Beam Damage"] = {
251767,
},
["Item - Demon Hunter T21 Havoc 4P Bonus - Haste After Eye Beam"] = {
251769,
},
["Item - Demon Hunter T21 Vengeange 2P Bonus - Demon Spike Parry Chance"] = {
251770,
},
["Lava volátil"] = {
251772,
251773,
251916,
252649,
},
["Item - Demon Hunter T21 Vengeance 4P Bonus - Parry Reduces Meta CD"] = {
251774,
},
["Item - Rogue T21 Assassination 2P Bonus - Envenom Increases Poison Crit Chance"] = {
251776,
},
["Item - Rogue T21 Assassination 4P Bonus - Poison Crit Generates Energy"] = {
251777,
},
["Item - Rogue T21 Outlaw 2P Bonus - Extra Saber Slash Buffs Run Through"] = {
251778,
},
["Filo de desintegración"] = {
251779,
251815,
252049,
252152,
255826,
255839,
258687,
342066,
342067,
342068,
342585,
342586,
342587,
342658,
343027,
},
["Charco sangriento"] = {
251781,
251782,
252019,
252024,
},
["Item - Rogue T21 Outlaw 4P Bonus - Run Through Grants Random RtB Buff"] = {
251783,
},
["Item - Rogue T21 Subtlety 2P Bonus - Combo Points Spent Buffs Backstab"] = {
251785,
},
["Pilotar ensamblaje bélico"] = {
251786,
251807,
},
["Item - Rogue T21 Subtlety 4P Bonus - Nightblade and Eviscerate CP Refund"] = {
251788,
},
["Item - Druid  T21 Feral 2P Bonus - Shred Increases Rip Duration"] = {
251789,
},
["Item - Druid  T21 Feral 4P Bonus - Rip Ticks Proc Free Ferocious Bite"] = {
251790,
},
["Item - Druid  T21 Guardian 2P Bonus - Gore Proc Reduces Surv Instinct Cooldown"] = {
251791,
},
["Item - Druid  T21 Guardian 4P Bonus - Bonus Healing After Barkskin"] = {
251792,
},
["Enseñar nodo de taxi: Xenedar"] = {
251793,
},
["Furia herida"] = {
251797,
},
["Aluvión desgarrador"] = {
251798,
251799,
},
["Item - Druid  T21 Balance 2P Bonus - Solar Wrath and Lunar Strike Damage"] = {
251803,
},
["Corcel treparriscos"] = {
251804,
},
["Item - Druid  T21 Balance 4P Bonus - Starsurge Buffs Moonfire/Sunfire"] = {
251809,
},
["Pena"] = {
251810,
252921,
253022,
},
["Disfraz de trol de sangre"] = {
251811,
},
["Sabiduría del Gran Ejército"] = {
251812,
251930,
},
["Item - Druid  T21 Restoration 2P Bonus - Yseras Gift Applies HoT"] = {
251813,
},
["Item - Druid  T21 Restoration 4P Bonus - Ysera's Gift Heals Faster"] = {
251814,
},
["Urgencia del Gran Ejército"] = {
251817,
251929,
},
["WAApoyo 02 rompible (solo femenino, sin volteo de arma)"] = {
251818,
},
["WAApoyo 02 rompible (solo femenino)"] = {
251819,
},
["WAApoyo 01 rompible"] = {
251820,
},
["Item - Monk T21 Windwalker 2P Bonus - Free Blackout Kick Damage Increase"] = {
251821,
},
["Item - Monk T21 Windwalker 4P Bonus - Free Blackout Kick Generates Chi"] = {
251823,
},
["Item - Monk T21 Mistweaver 2P Bonus - Gust of Mists Applies HoT"] = {
251825,
},
["Item - Monk T21 Mistweaver 4P Bonus - Renewing Mist Casts Heal Gust of Mist Targets"] = {
251826,
},
["Cañón de luz"] = {
251827,
251828,
},
["Item - Monk T21 Brewmaster 2P Bonus - Breath of Fire Generates Bonus EB Stacks"] = {
251829,
},
["Item - Monk T21 Brewmaster 4P Bonus - Dodging Resets Breath of Fire CD"] = {
251830,
},
["Item - Priest T21 Holy 2P Bonus - Prayer of Healing Procs Flash Heal/Heal"] = {
251831,
},
["Transmutar: expulsom"] = {
251832,
},
["Frasco de las corrientes"] = {
251836,
252348,
252349,
252350,
},
["Frasco de profundidades infinitas"] = {
251837,
252351,
252352,
252353,
},
["Frasco del vasto horizonte"] = {
251838,
252354,
252355,
252356,
},
["Frasco de la resaca"] = {
251839,
252357,
252358,
252359,
},
["Seguido"] = {
251840,
},
["Item - Priest T21 Holy 4P Bonus - Flash Heal/Heal  Buffs Prayer of Healing"] = {
251842,
},
["Item - Priest T21 Discipline 2P Bonus - Power Word: Radiance Recharge Time"] = {
251843,
},
["Item - Priest T21 Discipline 4P Bonus - Power Word: Radiance Buffs Penance"] = {
251844,
},
["Item - Priest T21 Shadow 2P Bonus - Mind Flay and Mind Blast Crit Damage"] = {
251845,
},
["Item - Priest T21 Shadow 4P Bonus - Void Form Stacks Increase Crit"] = {
251846,
},
["Item - Warlock T21 Affliction 2P Bonus - Drain Soul Increases UA Duration"] = {
251847,
},
["Item - Warlock T21 Affliction 4P Bonus - Corruption Causes Drain Soul Tick Faster"] = {
251849,
},
["Item - Warlock T21 Demonology 2P Bonus - Hand of Guldan Buffs Dreadstalkers"] = {
251851,
},
["Item - Warlock T21 Demonology 4P Bonus - Demonic Empowerment Extra Dreadbite"] = {
251852,
},
["WAAsiento rompible"] = {
251853,
},
["Item - Warlock T21 Destruction 2P Bonus - Chaos Bolt Increases Incinerate Crit Chance"] = {
251854,
},
["Item - Warlock T21 Destruction 4P Bonus - Chaos Bolt Burns Extra Damage"] = {
251855,
},
["WAPuesto de guardia 01 rompible"] = {
251856,
},
["Item - Mage T21 Fire 2P Bonus - Combustion Duration"] = {
251857,
},
["Item - Mage T21 Fire 4P Bonus - Combustion Increases Crit Damage"] = {
251858,
},
["Item - Mage T21 Frost 2P Bonus - Flurry Damage"] = {
251859,
},
["Item - Mage T21 Frost 4P Bonus - Brain Freeze Buffs Frostbolt"] = {
251860,
},
["Item - Mage T21 Arcane 2P Bonus - Spending Arcane Charge Buffs Damage"] = {
251861,
},
["Item - Mage T21 Arcane 4P Bonus - Generating Arcane Charge Grants Haste"] = {
251862,
},
["Item - Paladin T21 Holy 2P Bonus - Flash of Light and Holy Light Beacon Transfer Buff"] = {
251863,
},
["WAPuesto de guardia 01 rompible (cabeza casual)"] = {
251864,
},
["Item - Paladin T21 Holy 4P Bonus - Holy Shock Buffs Crit Healing"] = {
251865,
},
["Item - Paladin T21 Retribution 2P Bonus - Judgment Damage"] = {
251867,
},
["Item - Paladin T21 Retribution 4P Bonus - Judgment Reduces Spender Cost"] = {
251868,
},
["Item - Paladin T21 Protection 2P Bonus - Block Chance Buff"] = {
251869,
},
["Item - Paladin T21 Protection 4P Bonus - Blocks Reduce Shield of the Righteous CD"] = {
251870,
},
["Item - Death Knight T21 Unholy 2P Bonus - Death Coil Damage Over Time"] = {
251871,
},
["Item - Death Knight T21 Unholy 4P Bonus - Death Coil Double Fire"] = {
251872,
},
["Item - Death Knight T21 Frost 2P Bonus - Howling Blast/Obliterate Damage"] = {
251873,
},
["Alzamiento de haz"] = {
251874,
},
["Item - Death Knight T21 Frost 4P Bonus - Frost Damage Flashy Proc"] = {
251875,
},
["Item - Death Knight T21 Blood 2P Bonus - IBF Cooldown"] = {
251876,
},
["Item - Death Knight T21 Blood 4P Bonus - IBF Rune Haste"] = {
251877,
},
["Item - Warrior T21 Arms 2P Bonus - Colossus Smash Crit Damage"] = {
251878,
},
["Item - Warrior T21 Arms 4P Bonus - Mortal Strike Buffs WW/Slam"] = {
251879,
},
["Item - Warrior T21 Fury 2P Bonus - Rampage Damage Over Time"] = {
251880,
},
["Item - Warrior T21 Fury 4P Bonus - Recklessness Buffs Rampage"] = {
251881,
},
["Item - Warrior T21 Protection 2P Bonus - Demo Shout Buffs Shield Block Duration"] = {
251882,
},
["Item - Warrior T21 Protection 2P Bonus - Blocked Attacks Buff Ignore Pain"] = {
251883,
},
["Encantado por el fuego"] = {
251888,
251917,
},
["Liberación ígnea"] = {
251890,
251891,
252575,
},
["Quitina vil"] = {
251892,
251893,
},
["Pasos abrasadores"] = {
251896,
251900,
251918,
474231,
474234,
474235,
},
["Tótem avizor"] = {
251899,
},
["Lava fundida"] = {
251901,
252735,
},
["Disparar boleadora"] = {
251902,
251909,
},
["Volver a la veranda"] = {
251903,
},
["Esqueje de cardovid"] = {
251905,
},
["Iniciar gesta de desbloqueo de Nocheterna"] = {
251908,
},
["Apocalipsis inminente"] = {
251910,
253054,
1227338,
1227707,
},
["Runa abrasadora"] = {
251915,
},
["Runas abrasadoras"] = {
251919,
},
["Morteros ígneos"] = {
251924,
251931,
251933,
},
["Portales inestables"] = {
251925,
},
["Vientos de Kareth"] = {
251927,
251928,
251938,
251939,
},
["Misiones del mundo del Bosque Petrificado"] = {
251934,
},
["Nova escalofriante"] = {
251940,
},
["Armadura congelada"] = {
251941,
},
["Baluarte de llamas"] = {
251946,
255587,
},
["Oleada de llamas"] = {
251947,
251948,
410629,
410639,
427297,
427298,
427311,
427544,
427547,
},
["Forjado con martillo"] = {
251949,
251952,
},
["Mordedura vil"] = {
251953,
1282244,
},
["Voz de Pa'ku"] = {
251954,
251956,
251978,
},
["Ojo de los canes"] = {
251963,
255768,
255769,
},
["Daño a uno mismo (90%)"] = {
251965,
},
["Peste aterradora"] = {
251966,
252063,
1240996,
1242564,
},
["Ojo de Shatug"] = {
251967,
256718,
},
["Ojo de F'harg"] = {
251968,
256719,
},
["Rescatar soldado"] = {
251973,
},
["Coronado de llamas"] = {
251974,
},
["Arrastrar soldado"] = {
251976,
},
["Veneno goteante"] = {
251980,
},
["Llevando bala de cañón de azerita"] = {
251982,
},
["Cañón Gobernalle visual"] = {
251983,
},
["Atacar a presa"] = {
251988,
},
["Explosión de fragmentos viles"] = {
251995,
},
["Taller"] = {
251998,
274619,
282599,
285162,
},
["Fuego fatuo cosmético de Eonar"] = {
252003,
},
["Bestia infectada"] = {
252004,
},
["Infección esquelética"] = {
252006,
},
["Fisura aplastante"] = {
252008,
252009,
},
["Emanaciones viles"] = {
252010,
252011,
},
["Jefe aparecido"] = {
252015,
},
["Activador de área de piedra ritual"] = {
252016,
},
["Ritual de potenciación"] = {
252020,
252028,
252047,
},
["Luciérnagas cosméticas de Eonar"] = {
252021,
},
["Conducto de Zem'lan"] = {
252022,
},
["Haces viles gemelos"] = {
252023,
},
["Cambiar canes"] = {
252025,
252074,
252075,
255770,
255771,
},
["Comprobar si se han completado todas las misiones de la segunda parte"] = {
252026,
},
["Consumir pedúnculo de espora"] = {
252029,
},
["Socorro"] = {
252031,
},
["Explosión de dispersión"] = {
252035,
252123,
260495,
423753,
423768,
},
["Rugido majestuoso"] = {
252037,
},
["Lágrima del soberano"] = {
252038,
},
["Pájaro cosmético de Eonar"] = {
252039,
},
["Comprobar si se han completado todas las misiones de la tercera parte"] = {
252043,
},
["Champiñón vigorizador"] = {
252048,
252050,
252052,
},
["Ráfaga entorpecedora"] = {
252057,
},
["Trozo de alma de tábido"] = {
252060,
},
["Esencia de tábido"] = {
252061,
252062,
},
["Fuego purificador"] = {
252066,
1312161,
1312290,
},
["Vides sagradas"] = {
252083,
252084,
252085,
252086,
252093,
},
["Crear quinteto"] = {
252089,
},
["Asustando"] = {
252092,
},
["Flanco expuesto"] = {
252094,
459861,
459864,
},
["Hoguera caliente"] = {
252096,
},
["Efecto de Torrente del Vacío"] = {
252102,
252104,
},
["Despedazamiento del caos"] = {
252106,
},
["Fragmento de las Sombras"] = {
252108,
},
["Sacrificio de sangre a Zem'lan"] = {
252110,
},
["Repleto de esporas"] = {
252113,
},
["Enfoque fijado"] = {
252118,
},
["Conjunto de esporas"] = {
252119,
252120,
252289,
},
["Esporas enloquecedoras"] = {
252121,
252122,
252338,
},
["Lanzamiento de la IA - Sacrificio de sangre a Zem'lan"] = {
252124,
},
["Estado de runa roja"] = {
252125,
},
["Eliminación"] = {
252128,
1301696,
1310740,
},
["Tirando piedra"] = {
252130,
},
["Estado de runa azul"] = {
252133,
},
["Cargado de esporas"] = {
252135,
},
["Advertencia de Filo de desintegración"] = {
252136,
},
["Enfurecido por la vileza"] = {
252137,
},
["Fuerza terránea"] = {
252141,
},
["Sobrecarga de Choque de tierra"] = {
252143,
381725,
},
["Invocar familiar vinculado al maná"] = {
252145,
},
["Sobrecargar familiar"] = {
252146,
252147,
},
["Elementos expuestos"] = {
252151,
260694,
269808,
},
["Trance ritual"] = {
252155,
252156,
},
["Furia del Traidor"] = {
252165,
},
["Esporas consumidas"] = {
252173,
},
["Vid energizada"] = {
252176,
252183,
},
["Corromper pedúnculo de espora"] = {
252177,
},
["Resguardo arcanético"] = {
252178,
},
["Golpe tétrico"] = {
252181,
},
["Red de defensa cristalina"] = {
252184,
252186,
252187,
252188,
},
["Destello arcanético"] = {
252189,
},
["Baliza forjada por la Luz: Conservatorio de lo Arcano"] = {
252193,
},
["Baliza forjada por la Luz: Reflejo del Profeta"] = {
252194,
},
["Baliza forjada por la Luz: Incursión de la Guardia de las Sombras"] = {
252196,
},
["Resguardo de mago superior"] = {
252198,
},
["Baliza forjada por la Luz: Fin del Triunvirato"] = {
252199,
},
["Baliza forjada por la Luz: Recoveco Krokul"] = {
252201,
},
["Baliza forjada por la Luz: Punto de Destino"] = {
252203,
},
["Tromba mística"] = {
252204,
252205,
},
["Armas de acero"] = {
252214,
},
["Acometida de tigre"] = {
252216,
},
["Baliza forjada por la Luz: Centro de la Ciudad"] = {
252220,
},
["Bala de cañón de azerita"] = {
252230,
252231,
},
["Ignorar efectos de reducción de movimiento"] = {
252235,
},
["Consumir bala de cañón de azerita"] = {
252238,
},
["Pisotón de Urok"] = {
252239,
},
["Llamada del fuego"] = {
252241,
299391,
378255,
},
["Matriz defensiva"] = {
252242,
368021,
},
["Elegir matriz"] = {
252243,
},
["Enaltecido"] = {
252244,
},
["Matriz ofensiva"] = {
252245,
252247,
},
["Neutral ForceReaction"] = {
252246,
},
["Pico sísmico"] = {
252261,
375033,
378040,
381610,
},
["Suelo sísmico"] = {
252262,
257624,
257625,
375021,
376267,
376268,
378028,
378037,
},
["Parche de escarcha"] = {
252265,
252266,
282410,
282414,
341919,
341920,
341922,
341923,
1297648,
},
["Orbe de nieve"] = {
252267,
252268,
},
["Olor extraño"] = {
252275,
},
["Venenos virulentos"] = {
252277,
381543,
},
["Celeridad de visir"] = {
252278,
},
["Gran nova"] = {
252279,
},
["Alma volátil"] = {
252280,
},
["Familiares desatados"] = {
252281,
252282,
},
["Sables afilados"] = {
252285,
},
["Aullido revelador"] = {
252286,
},
["Lanzamiento inverso de montar en cañón Gobernalle"] = {
252287,
},
["Montar en cañón de los Gobernalle"] = {
252288,
},
["Alto"] = {
252290,
},
["Reforjando llave del arsenal: activador"] = {
252293,
},
["Conversación: El carro se va"] = {
252294,
},
["Crear disfraz de trol de sangre"] = {
252296,
},
["Suministros de la Compañía Gobernalle destruidos"] = {
252298,
},
["Conversación: Confrontación con Jorak"] = {
252299,
},
["Activador de área de derribo"] = {
252305,
},
["Conversación: Jorak avistado"] = {
252306,
},
["Prueba de Chorreando"] = {
252307,
},
["Colisión tétrica"] = {
252311,
252312,
252313,
334923,
},
["Brecha de energía"] = {
252315,
252316,
252317,
},
["Teach Taxi Node: Vigilia Estigia"] = {
252319,
},
["Apuñalado"] = {
252321,
252323,
258898,
258900,
258912,
1249336,
},
["Pulso de crédito: Atascado en fase P"] = {
252325,
},
["Cosmético de Canalización sangrienta"] = {
252327,
},
["Golpe cruzado"] = {
252329,
329764,
329765,
},
["Puyazo vil"] = {
252330,
},
["Poción de reabastecimiento"] = {
252337,
252339,
252340,
252753,
},
["Poción de muerte acuciante"] = {
252344,
252345,
252346,
269853,
271292,
},
["Aullido del Vacío"] = {
252347,
1244917,
1245058,
1245059,
1245070,
1245301,
1245302,
1285374,
1285375,
},
["Tintura de combate renovado interminable"] = {
252361,
252362,
252363,
265476,
265477,
},
["Inoculación"] = {
252364,
433290,
},
["Piedra de alquimista de sirena"] = {
252368,
252369,
252370,
},
["Tintura de poder ínfimo interminable"] = {
252376,
252377,
252378,
},
["Piedra de alquimista impetuosa"] = {
252379,
252380,
252381,
},
["Jarabe de engaño de Demitri"] = {
252391,
252392,
252393,
},
["Teletransporte de Urchin"] = {
252404,
},
["Brotarrío"] = {
252405,
252406,
252407,
},
["Musgo estelar"] = {
252408,
252409,
252410,
},
["Mordisco de Akunda"] = {
252411,
252412,
252413,
},
["Golpe de palma oscuro"] = {
252414,
},
["Beso gélido"] = {
252415,
252416,
252417,
},
["Polen de sirena"] = {
252418,
252419,
252420,
},
["Tallomar"] = {
252421,
252422,
252423,
},
["Alga de ancla"] = {
252424,
252425,
252426,
},
["Técnica de herboristería: brotarrío (rango 1)"] = {
252427,
},
["Técnica de herboristería: brotarrío (rango 2)"] = {
252428,
},
["Técnica de herboristería: brotarrío (rango 3)"] = {
252429,
},
["Técnica de herboristería: musgo estelar (rango 1)"] = {
252430,
},
["Técnica de herboristería: musgo estelar (rango 2)"] = {
252431,
},
["Técnica de herboristería: musgo estelar (rango 3)"] = {
252432,
},
["Técnica de herboristería: mordisco de Akunda (rango 1)"] = {
252433,
},
["Técnica de herboristería: mordisco de Akunda (rango 2)"] = {
252434,
},
["Técnica de herboristería: mordisco de Akunda (rango 3)"] = {
252435,
},
["Técnica de herboristería: beso gélido (rango 1)"] = {
252436,
},
["Técnica de herboristería: beso gélido (rango 2)"] = {
252437,
},
["Técnica de herboristería: beso gélido (rango 3)"] = {
252439,
},
["Técnica de herboristería: polen de sirena (rango 1)"] = {
252440,
},
["Técnica de herboristería: polen de sirena (rango 2)"] = {
252441,
},
["Técnica de herboristería: polen de sirena (rango 3)"] = {
252442,
},
["Técnica de herboristería: tallomar (rango 1)"] = {
252443,
},
["Técnica de herboristería: tallomar (rango 2)"] = {
252444,
},
["Técnica de herboristería: tallomar (rango 3)"] = {
252445,
},
["Técnica de herboristería: alga de ancla (rango 1)"] = {
252446,
},
["Técnica de herboristería: alga de ancla (rango 2)"] = {
252447,
},
["Técnica de herboristería: alga de ancla (rango 3)"] = {
252448,
},
["Explosión aplastante"] = {
252450,
252451,
252453,
},
["Golpe de zelote"] = {
252454,
},
["Puño vil"] = {
252460,
},
["Golpe de manáfago"] = {
252461,
},
["Hendimiento vil"] = {
252463,
},
["Materialización cosmética"] = {
252464,
},
["Cuchilla de ejecutor"] = {
252465,
},
["Explosión radiante"] = {
252468,
252469,
},
["Invocar búnker"] = {
252471,
},
["Fuerza oscura"] = {
252473,
299051,
299055,
299056,
299061,
330890,
419664,
},
["Aplastamiento umbrío"] = {
252474,
},
["Descarga aterradora"] = {
252476,
266460,
288966,
288970,
289972,
289973,
461843,
461844,
1307184,
},
["Moviendo"] = {
252477,
272075,
275871,
},
["Haz de cuerda de Kul Tiras"] = {
252481,
252554,
},
["Objetos amarrados"] = {
252484,
},
["Fingir muerte permanente (charco de sangre y moscas, sin animación)"] = {
252486,
},
["Paradoja temporal"] = {
252487,
},
["Sincronización"] = {
252490,
},
["Iniciar ataque"] = {
252493,
},
["Volver a Desembarco de la Esperanza"] = {
252494,
},
["Cancelar aura de piloto"] = {
252495,
},
["Glóbulo ácido"] = {
252498,
326020,
326021,
326022,
},
["Infusión ácida"] = {
252501,
},
["La Paraxis"] = {
252508,
},
["Escudo de la Luz"] = {
252509,
252832,
252973,
},
["Mirada del titán"] = {
252514,
252515,
},
["Los Discos de Norgannon"] = {
252516,
},
["El ritual del murciélago"] = {
252517,
252780,
},
["Activar falla ardiente"] = {
252518,
},
["Disparo de Vacío"] = {
252519,
470747,
470750,
1220965,
1220966,
1233772,
},
["Garra oscura"] = {
252521,
278919,
397931,
},
["Activar falla exotérmica"] = {
252522,
},
["Hechizo cosmético de vida"] = {
252523,
},
["Hacer área interactiva"] = {
252525,
},
["Misión oculta"] = {
252527,
},
["Lamento del Vacío"] = {
252529,
},
["Placaje umbrío"] = {
252534,
},
["Vórtice umbrío"] = {
252539,
252556,
1259772,
1259777,
1259779,
1264309,
},
["Flagelo de garfa"] = {
252540,
454539,
},
["Llenando cantimplora"] = {
252541,
276940,
},
["Soplahojas"] = {
252542,
},
["Luz de Absolarn"] = {
252543,
252545,
252546,
252547,
},
["Llamas de Ruvaraad"] = {
252549,
252550,
252551,
252552,
256415,
},
["Objetos amarrados completados"] = {
252558,
},
["Sostener hierbas"] = {
252561,
},
["Sostener entrañas"] = {
252562,
},
["Sostener grano"] = {
252563,
},
["Sostener mimbre"] = {
252564,
},
["Objetos amarrados rescatados: barrica"] = {
252565,
},
["Sostener huesos"] = {
252566,
},
["Vínculo de Thun'ka"] = {
252567,
},
["Sostener pergaminos"] = {
252568,
},
["Fin de transición"] = {
252570,
},
["Sostener fruta"] = {
252572,
},
["Misiones del mundo de Krokuun"] = {
252573,
},
["Misiones del mundo de Fuerte de Nath'raxas"] = {
252574,
},
["Misiones del mundo de Baldío Antoran"] = {
252576,
},
["Soplo destructivo"] = {
252577,
391115,
},
["Nube"] = {
252580,
},
["Invocar elemental rebosante"] = {
252581,
},
["Señalar grifos"] = {
252583,
},
["Conversación del señor de los maleficios Raal"] = {
252588,
},
["Invocar: pez que se revuelve"] = {
252592,
},
["Pez que se revuelve visual"] = {
252594,
},
["Bendición de Zardrax"] = {
252597,
252601,
},
["Invocar a Eddie Norwington"] = {
252598,
},
["Eddie está cerca"] = {
252599,
},
["Nacimiento sangriento"] = {
252603,
266269,
},
["Adoración de Zardrax"] = {
252605,
},
["Volar al Sentinax"] = {
252613,
},
["Baliza cósmica"] = {
252616,
},
["Potenciación de sangre"] = {
252618,
253682,
261517,
271577,
271578,
},
["Energía inquieta"] = {
252625,
1214947,
1215040,
},
["Derribando tótem"] = {
252627,
},
["Teletransporte a: Trono del Triunvirato"] = {
252631,
},
["Misiones del mundo de Eredath"] = {
252632,
},
["Eliminar ofrendas"] = {
252633,
},
["Manada de guerra"] = {
252636,
252638,
275792,
},
["Objetos amarrados rescatados: poni flotador"] = {
252639,
},
["Salto de poni"] = {
252642,
},
["Potenciar a Zardrax"] = {
252644,
},
["Objetos amarrados rescatados: cajón"] = {
252645,
},
["Invocar: contenido del cajón"] = {
252650,
},
["Objetos amarrados rescatados: corcho"] = {
252652,
},
["Invocar: cangrejo"] = {
252653,
},
["Máquina topo"] = {
252654,
265225,
381847,
381852,
389798,
389835,
390156,
1223742,
},
["Invocar rayo divino"] = {
252655,
},
["Potenciación de venerador"] = {
252658,
},
["Lapso tétrico"] = {
252659,
},
["Hoja con la punta envenenada"] = {
252661,
252666,
265119,
1239237,
},
["Cólera de Argus"] = {
252663,
},
["Furia eredar"] = {
252668,
252669,
},
["Iris ardiente"] = {
252672,
},
["Golpe de colmillo de veneno"] = {
252687,
},
["Montar en saurolisco"] = {
252688,
},
["Brea inflamable"] = {
252690,
252691,
},
["Golpe embotador"] = {
252692,
265678,
},
["Tambores"] = {
252693,
},
["Reunir sangre"] = {
252696,
254762,
261751,
},
["Gas nocivo del pantano"] = {
252697,
281034,
},
["Colapso de falla"] = {
252699,
},
["Ráfaga de sangre de tótem"] = {
252700,
},
["Gancho colosal"] = {
252701,
},
["Cortando"] = {
252705,
282784,
289597,
289638,
323015,
323019,
327194,
398911,
450830,
1232311,
1243821,
},
["Potenciar bruja"] = {
252706,
},
["Rayo cósmico"] = {
252707,
252729,
},
["Salpicadura del Vacío"] = {
252708,
303563,
1217673,
},
["Trituración oscura"] = {
252709,
},
["Conducto del Vacío"] = {
252714,
252716,
299180,
299181,
299215,
299216,
299217,
299226,
299265,
299266,
303890,
},
["Quemando túmulo"] = {
252718,
},
["Puntos vitales"] = {
252719,
},
["Embate oscuro"] = {
252721,
441792,
},
["Ráfaga lúgubre"] = {
252722,
326837,
},
["6FX Fogata"] = {
252723,
},
["Carretilla de mojo"] = {
252724,
},
["Égida de la Luz"] = {
252725,
},
["Extenuar"] = {
252730,
336060,
},
["Gestos de las Sombras"] = {
252732,
257945,
},
["Guardia de honor durmiendo"] = {
252737,
},
["Corte umbrío"] = {
252738,
},
["Oscuridad dentada"] = {
252748,
455104,
},
["Persistencia"] = {
252749,
},
["Cuchillada sangrienta"] = {
252750,
},
["Superdepredador"] = {
252752,
255984,
1223813,
},
["Tótem de Sumber"] = {
252754,
},
["Misiones del mundo de Bancal de Kil'jaeden"] = {
252755,
},
["Disparo de garra al traje de batalla cosmético"] = {
252756,
252759,
},
["Elección de loa"] = {
252757,
},
["Misiones del mundo del oeste de Eredath"] = {
252761,
},
["Eligiendo a Gonk"] = {
252763,
279561,
},
["Eligiendo a Pa'ku"] = {
252764,
279560,
},
["Solsticio solar"] = {
252767,
},
["Paso por el Vacío"] = {
252771,
450480,
450483,
450497,
450958,
461040,
1246916,
},
["Mordisqueo oscuro"] = {
252772,
},
["Asalto oscuro"] = {
252773,
252774,
},
["Aullido desde el Vacío"] = {
252775,
1217171,
},
["Domadora de fuego"] = {
252778,
},
["Derrumbe oscuro"] = {
252779,
},
["Maleficio inestable"] = {
252781,
252845,
279118,
},
["Rechazar a Zardrax"] = {
252782,
},
["Morder"] = {
252783,
320655,
330636,
389572,
393609,
},
["Marcar: Elemental a tótem de agua"] = {
252786,
},
["Bombardeo de traje de batalla cosmético"] = {
252787,
252789,
252791,
252792,
},
["Jo'chenga habla"] = {
252788,
},
["Choque de Luz"] = {
252799,
252801,
},
["Jo'chenga acabado"] = {
252800,
},
["Seguir a Jo'chenga"] = {
252802,
},
["Debilitar vudú"] = {
252804,
252829,
},
["Ímpetu de la Luz"] = {
252827,
252828,
},
["Restaurar elemental"] = {
252831,
},
["Reflejo exacto de Zardrax"] = {
252840,
},
["Proyecciones de Zardrax"] = {
252842,
},
["Invocar reflejos exactos"] = {
252843,
252851,
252852,
315111,
},
["Halo de la Luz"] = {
252844,
252850,
252854,
},
["Carrerilla rápida"] = {
252847,
},
["Enfoque radiante"] = {
252848,
454558,
454559,
454560,
454782,
463108,
},
["Señal del cónsul"] = {
252858,
},
["Interactuar: Aplicar/Eliminar azul"] = {
252859,
252860,
},
["Señal del erudito"] = {
252863,
},
["Interactuar: Aplicar/Eliminar rojo"] = {
252865,
252866,
},
["Renovación de las aguas"] = {
252868,
},
["Señal del heraldo"] = {
252869,
},
["Coger larva"] = {
252871,
449228,
},
["Interactuar: Aplicar/Eliminar amarillo"] = {
252872,
252873,
},
["Aleatorizador de beneficios"] = {
252876,
},
["¡Cubierto de abejas!"] = {
252877,
},
["Disparo de traje de batalla a la garra cosmética"] = {
252878,
252880,
},
["Puño del vindicador"] = {
252885,
},
["Oscuridad caótica"] = {
252888,
252896,
252897,
},
["Invocar reflejo exacto"] = {
252908,
315121,
315122,
315123,
315124,
315125,
},
["Proyección fantasmal"] = {
252911,
1250975,
1285430,
},
["Reflejo exacto destruido"] = {
252913,
},
["Jarabe experimental"] = {
252914,
},
["Penas oscuras"] = {
252922,
},
["Explosión venenosa"] = {
252923,
426581,
1288662,
},
["Llamando"] = {
252924,
430982,
431653,
431656,
431658,
},
["Llamas de Antorus"] = {
252926,
},
["Infusión alquímica"] = {
252927,
},
["Convicción del Aquelarre"] = {
252929,
},
["Serpiente cosmética"] = {
252930,
},
["Argus - Thal'kiel - 01"] = {
252935,
252937,
},
["Agonía atormentada"] = {
252938,
256807,
},
["Trampa de Thun'ka"] = {
252939,
},
["Argus - Thal'kiel - 02"] = {
252940,
252941,
},
["Argus - Thal'kiel - 03"] = {
252942,
252943,
},
["Argus - Thal'kiel - 04"] = {
252944,
252945,
},
["Seat - Thal'kiel - 01"] = {
252947,
252948,
},
["Destierro del Vacío"] = {
252949,
},
["Seat - Thal'kiel - 02"] = {
252951,
252952,
},
["Seat - Thal'kiel - 03"] = {
252953,
252954,
},
["Raid - Thal'kiel - 01"] = {
252955,
252956,
},
["Raid - Thal'kiel - 02"] = {
252957,
252958,
},
["Generic - Spawn Alpha w/ Yellow Vertex Glow (50%)"] = {
252959,
},
["Raid - Thal'kiel - 03"] = {
252960,
252961,
},
["Raid - Thal'kiel - 04"] = {
252962,
252963,
},
["Raid - Thal'kiel - 05"] = {
252964,
252965,
},
["Raid - Thal'kiel - 06"] = {
252966,
252967,
},
["Raptor de guerra"] = {
252968,
},
["Argus - Xal'atath - 01"] = {
252969,
252970,
},
["Argus - Xal'atath - 02"] = {
252971,
252972,
},
["Argus - Xal'atath - 03"] = {
252974,
252975,
},
["Argus - Xal'atath - 04"] = {
252976,
252977,
},
["Argus - Xal'atath - 05"] = {
252978,
252979,
},
["Seat - Xal'atath - 01"] = {
252980,
252981,
},
["Seat - Xal'atath - 02"] = {
252982,
252983,
},
["Seat - Xal'atath - 03"] = {
252984,
252985,
},
["Raid - Xal'atath - 01"] = {
252986,
252987,
},
["Raid - Xal'atath - 02"] = {
252988,
252993,
},
["Raid - Xal'atath - 03"] = {
252989,
252994,
},
["Raid - Xal'atath - 04"] = {
252990,
252995,
},
["Raid - Xal'atath - 05"] = {
252991,
252996,
},
["Raid - Xal'atath - 06"] = {
252992,
252997,
},
["Bug ID: 501763"] = {
252998,
},
["Vagarruinas de amatista"] = {
253004,
},
["Vagarruinas de berilio"] = {
253005,
},
["Vagarruinas rojizo"] = {
253006,
},
["Vagarruinas cerúleo"] = {
253007,
},
["Vagarruinas pardo"] = {
253008,
},
["Lanzamiento de la IA - Invocar a Thun'ka el Marchitador"] = {
253009,
},
["Profanar santuario"] = {
253010,
253029,
},
["Habilitar reacción de Alleria"] = {
253013,
},
["Ira de Gul'dan"] = {
253014,
257926,
},
["Presencia de comandante"] = {
253015,
253023,
315168,
315309,
},
["Inevitabilidad inevitable"] = {
253026,
},
["Tajo buscasangre"] = {
253028,
},
["Golpe de arpón"] = {
253030,
455430,
},
["Unirse a grupo de invocador"] = {
253031,
},
["Llamar a pterrordáctilo"] = {
253041,
281048,
},
["Practicar Cargar"] = {
253044,
},
["Alabar a Thun'ka"] = {
253045,
},
["Desollado"] = {
253046,
},
["Liberando JR"] = {
253047,
},
["Activador de coloso"] = {
253053,
253067,
253091,
},
["Trotacaos enajenado"] = {
253058,
},
["Disparo de traje de batalla al atracador vil cosmético"] = {
253060,
253062,
253066,
},
["Explosión de estrellas"] = {
253061,
},
["Lanzamiento de la IA - Comunión"] = {
253063,
253766,
},
["Arco para buitres"] = {
253064,
},
["Profecía de calamidad"] = {
253068,
},
["Seguridad en la Luz"] = {
253070,
253073,
},
["Exponer herida"] = {
253077,
},
["Tajo feroz"] = {
253079,
},
["Montar sobre Rosita"] = {
253086,
290230,
},
["Can umbrío antoran"] = {
253087,
},
["Sabueso calcinado antoran"] = {
253088,
},
["Colisión demoníaca"] = {
253089,
},
["Golpe de guja"] = {
253094,
253095,
},
["Reavivado"] = {
253101,
},
["Regresar a Dazar'alor"] = {
253104,
},
["Raya de maná vibrante"] = {
253106,
},
["Raya de maná luminiscente"] = {
253107,
},
["Raya de maná de brillo vil"] = {
253108,
},
["Raya de maná centelleante"] = {
253109,
},
["Placas para pezuñas endurecidas con monelita"] = {
253110,
267557,
267558,
286015,
286016,
},
["Estribos endurecidos con monelita"] = {
253112,
267559,
267560,
286017,
286018,
},
["Escudo endurecido con monelita"] = {
253113,
},
["Escudo de tormentacero"] = {
253116,
253117,
253118,
},
["Faja reforzada"] = {
253119,
332618,
},
["Descombobulador magnético"] = {
253122,
},
["Alfanje endurecido con monelita"] = {
253125,
},
["REUTILÍZAME"] = {
253129,
259249,
259534,
372867,
},
["Golpeacubiertas endurecido con monelita"] = {
253132,
},
["Mandoble endurecido con monelita"] = {
253135,
},
["Faca endurecida con monelita"] = {
253138,
},
["Arma de asta endurecida con monelita"] = {
253141,
},
["Hoja de hechizo de Combatiente honorable"] = {
253144,
253149,
256786,
},
["Martillo de herrería de Khaz'goria"] = {
253145,
},
["Ajustador de actitud de precisión"] = {
253150,
253151,
253152,
},
["Daga de tormentacero"] = {
253156,
253157,
253158,
},
["Lanza de tormentacero"] = {
253159,
253160,
253161,
},
["Coraza endurecida con monelita"] = {
253162,
},
["Botas endurecidas con monelita"] = {
253165,
},
["Guanteletes endurecidos con monelita"] = {
253168,
},
["Yelmo endurecido con monelita"] = {
253171,
},
["Grebas endurecidas con monelita"] = {
253174,
},
["Espaldares endurecidos con monelita"] = {
253177,
},
["Guardarrenes endurecidos con monelita"] = {
253180,
},
["Guardabrazos endurecidos con monelita"] = {
253183,
},
["Musleras de tormentacero"] = {
253186,
},
["Musleras de tormentacero imbuidas"] = {
253187,
},
["Musleras de tormentacero blasonadas"] = {
253188,
},
["Pacto shivaísta"] = {
253189,
253203,
},
["Faja de tormentacero"] = {
253190,
},
["Faja de tormentacero imbuida"] = {
253191,
},
["Faja de tormentacero blasonada"] = {
253192,
},
["Cerrar portales"] = {
253198,
253199,
},
["Telebomba gnómica"] = {
253200,
},
["Martillo de Khaz'goria"] = {
253201,
},
["Enfadar garfacielo"] = {
253204,
},
["Martillo de Khaz'goria - Aura"] = {
253205,
},
["Marcar sacerdotisa"] = {
253208,
253209,
253212,
},
["Consumir llama"] = {
253211,
444088,
444089,
445495,
},
["Aterrizaje de robot de batalla"] = {
253214,
253832,
},
["Pirodestello"] = {
253217,
},
["Potenciar efigie"] = {
253223,
},
["Interior"] = {
253226,
327177,
330891,
},
["Vestirse para la ocasión"] = {
253231,
258649,
},
["Lanzar transformación de Alleria en elfa del Vacío"] = {
253233,
253234,
},
["Invocar a Mallo"] = {
253237,
},
["Asalto despiadado"] = {
253239,
253279,
344956,
344957,
409983,
},
["Prototipo de exterminador personal"] = {
253242,
253243,
255629,
},
["Destripando"] = {
253245,
},
["Invocar a Joma"] = {
253247,
},
["Bombardeo de la Legión"] = {
253248,
255712,
255713,
255724,
256119,
256120,
256135,
256325,
256327,
257364,
257376,
},
["Aplicar hechizo de cobertura de núcleo de la matriz"] = {
253250,
},
["Eliminar hechizo de cobertura de núcleo de la matriz"] = {
253252,
},
["Explosión ártica"] = {
253257,
420171,
},
["Vitalidad resonante"] = {
253258,
},
["Ciclo de la Legión"] = {
253259,
253260,
},
["Fervor de la Legión"] = {
253261,
},
["Mente en expansión"] = {
253262,
},
["Bucle de retroalimentación"] = {
253268,
253269,
405633,
1270061,
1270062,
1270064,
},
["Miedo a Poz'ga"] = {
253271,
253272,
},
["Aceptar misión validada"] = {
253274,
254816,
254831,
258666,
262110,
272917,
273440,
289392,
298984,
325309,
329079,
330507,
352591,
},
["Piedra angular de Tarratus"] = {
253282,
255924,
256046,
256092,
},
["Dar pescado"] = {
253283,
454448,
},
["Agonía refrescante"] = {
253284,
255980,
255981,
},
["Puntualidad del Gran Padre"] = {
253285,
253287,
253288,
255932,
},
["Caballo de montar de Mallo"] = {
253294,
},
["Subir a vehículo - Viaje 002"] = {
253298,
},
["Pensamiento raudo"] = {
253299,
},
["Imágenes de teletransporte"] = {
253303,
},
["Corrupción de Shatug"] = {
253304,
253307,
},
["Llamas de F'harg"] = {
253305,
253308,
},
["Golpe relampagueante"] = {
253309,
256067,
381816,
381817,
},
["Minas de fuego"] = {
253310,
253320,
253321,
253322,
256025,
},
["Golpe de arpón visual"] = {
253319,
},
["Eco de Gorshalach"] = {
253326,
253327,
255672,
256647,
},
["Legado de Gorshalach"] = {
253329,
255673,
255987,
},
["Escudo de vindicador"] = {
253331,
},
["Depósito de monelita"] = {
253333,
253334,
253335,
},
["Depósito de plata de tormenta"] = {
253336,
253337,
253338,
},
["Depósito de platino"] = {
253339,
253340,
253341,
},
["Veta de monelita"] = {
253342,
253343,
253344,
},
["Veta de plata de tormenta"] = {
253345,
253346,
253347,
},
["Técnica de minería: depósito de monelita (rango 1)"] = {
253349,
},
["Técnica de minería: depósito de monelita (rango 2)"] = {
253350,
},
["Técnica de minería: depósito de monelita (rango 3)"] = {
253351,
},
["Técnica de minería: depósito de plata de tormenta (rango 1)"] = {
253352,
},
["Técnica de minería: depósito de plata de tormenta (rango 2)"] = {
253353,
},
["Técnica de minería: depósito de plata de tormenta (rango 3)"] = {
253354,
},
["Técnica de minería: depósito de platino (rango 1)"] = {
253355,
},
["Técnica de minería: depósito de platino (rango 2)"] = {
253356,
},
["Técnica de minería: depósito de platino (rango 3)"] = {
253357,
},
["Técnica de minería: veta de monelita (rango 1)"] = {
253358,
},
["Técnica de minería: veta de monelita (rango 2)"] = {
253359,
},
["Técnica de minería: veta de monelita (rango 3)"] = {
253360,
},
["Técnica de minería: veta de plata de tormenta (rango 1)"] = {
253361,
},
["Técnica de minería: veta de plata de tormenta (rango 2)"] = {
253362,
},
["Técnica de minería: veta de plata de tormenta (rango 3)"] = {
253363,
},
["Equipo de Krokuun"] = {
253365,
},
["Espirales de devastación"] = {
253367,
},
["Misiones de Krokuun"] = {
253368,
},
["Equipo de Eredath"] = {
253369,
},
["Misiones de Eredath"] = {
253370,
},
["Construir dique de peñarroja"] = {
253373,
},
["Teletransporte a: Canes manáfagos de Sargeras"] = {
253374,
},
["Equipo forjado por la Luz"] = {
253375,
},
["Misiones de los forjados por la Luz"] = {
253376,
},
["Teletransporte a: Consejo de Guerra"] = {
253377,
},
["Teletransporte a: Guardiana de los portales Hasabel"] = {
253378,
},
["Teletransporte a: Eonar"] = {
253379,
},
["Teletransporte a: Imonar Cazador de Almas"] = {
253380,
},
["Maestría de runas"] = {
253381,
374574,
374585,
},
["Veterano de guerra"] = {
253382,
},
["Hoja pesada"] = {
253383,
347227,
},
["Matanza"] = {
253384,
1236150,
1258602,
},
["Cancelar Ataque psíquico"] = {
253386,
},
["Maldición de Jani"] = {
253391,
253420,
262388,
262414,
262574,
262575,
263002,
263003,
266309,
266311,
268290,
268291,
273416,
},
["El grande"] = {
253394,
253395,
268258,
268259,
275637,
406527,
406557,
406681,
406687,
406691,
407035,
411605,
411606,
1280946,
1280949,
},
["Comunión con Jani"] = {
253397,
262169,
262409,
262563,
262918,
262933,
262954,
262971,
262978,
262998,
266123,
266165,
266189,
266283,
268252,
289079,
294105,
},
["Morder a Nokano"] = {
253398,
},
["Cascada de muerte"] = {
253401,
253402,
253403,
253404,
},
["Drenar esencia titánica"] = {
253405,
},
["Destruido"] = {
253406,
377941,
390443,
438437,
},
["Baliza forjada por la Luz: Campos Devastados"] = {
253409,
},
["Baliza forjada por la Luz: Baldío Antoran"] = {
253410,
},
["Globo cosmético de Eonar"] = {
253411,
},
["Baliza forjada por la Luz: Asidero de la Luz"] = {
253412,
},
["Baliza forjada por la Luz: Guarida Velada"] = {
253413,
},
["Finalización de maldición de Jani"] = {
253414,
253415,
268292,
268293,
},
["Holoproyector"] = {
253416,
253435,
},
["Marcar al perro para que busque"] = {
253419,
},
["Teletransporte a: Kin'garoth"] = {
253421,
},
["Teletransporte a: Aquelarre shivarra"] = {
253422,
},
["Teletransporte a: Varimathras"] = {
253423,
},
["Teletransporte a: Aggramar"] = {
253424,
},
["Teletransporte a: Argus el Aniquilador"] = {
253425,
},
["Cancelar acercamiento a jefe Aggramar"] = {
253426,
},
["Muro de hierro"] = {
253428,
},
["Pulso fulminante"] = {
253429,
253520,
253538,
},
["Corrupción en masa"] = {
253431,
},
["Soñador"] = {
253432,
},
["Plegarias respondidas"] = {
253437,
391387,
394289,
},
["Haz de vida cosmético"] = {
253438,
},
["Crear generador de portal de caminante abisal"] = {
253439,
},
["Sombras aniquilantes"] = {
253440,
},
["Completar TH"] = {
253442,
253445,
253447,
263437,
263454,
263567,
263661,
263754,
263826,
264274,
264284,
264395,
265159,
265328,
265343,
265426,
265607,
266048,
268922,
269082,
269578,
270182,
270206,
270250,
270252,
270259,
270261,
270263,
270551,
270553,
270555,
270558,
},
["Esperanza eterna"] = {
253443,
},
["Niebla de serenidad"] = {
253448,
},
["Boleadoras"] = {
253493,
},
["Lanzar boleadora visual"] = {
253495,
},
["Aviso: Soy un jugador, sígueme"] = {
253496,
},
["Invocar a lord Kennings"] = {
253497,
},
["Estilo"] = {
253498,
},
["Limpieza de comunión con Jani"] = {
253499,
262170,
262203,
262410,
262564,
262919,
262921,
262934,
262935,
262955,
262956,
262973,
262974,
262979,
262981,
262999,
266125,
266126,
266166,
266168,
266194,
266196,
266284,
268284,
},
["Invocar a Cooper"] = {
253500,
284350,
},
["Kennings está cerca"] = {
253501,
},
["Aluvión asesino"] = {
253502,
},
["Potenciación de manada de guerra"] = {
253507,
},
["Palabra de alivio"] = {
253512,
253517,
278645,
},
["Hexamordisco"] = {
253516,
},
["Trogg dormido"] = {
253518,
},
["Atraer vida"] = {
253522,
},
["Teletransporte a: Antorus, el Trono Ardiente"] = {
253524,
},
["Golpe del vigilante"] = {
253527,
},
["Muro del defensor"] = {
253528,
253535,
},
["Lanzamiento inverso de montar sobre Cooper"] = {
253529,
},
["Invocar objetivo de corrupción - Lado guerrero"] = {
253533,
},
["Bombardeo infernal"] = {
253537,
253541,
253542,
253543,
253559,
253560,
253561,
},
["Aura maestra de demostración de equitación"] = {
253540,
},
["Manto de Bwonsamdi"] = {
253544,
253548,
},
["Fatalidad potenciada"] = {
253545,
253554,
},
["Puntos de objetivos gnoll"] = {
253551,
253591,
},
["Estrella de fatalidad"] = {
253563,
253568,
253571,
},
["Invocar a Bella"] = {
253565,
253720,
},
["Llevar espora"] = {
253566,
},
["Mota de poder titánico"] = {
253569,
253580,
},
["Interacción de clase"] = {
253572,
},
["Interacción de pedúnculo de espora"] = {
253573,
},
["Ranishu rodante"] = {
253574,
262456,
},
["Pelaje regenerativo"] = {
253575,
},
["Invocar espíritu de acólito"] = {
253576,
},
["Invocar objetivo de corrupción - Lado taumaturgo"] = {
253577,
},
["Acometida de chi"] = {
253581,
},
["Copiar Haz de vida cosmético"] = {
253585,
},
["Ofrenda de Jorak"] = {
253587,
},
["Explosión fulminante"] = {
253588,
303885,
303886,
},
["Aparición de holograma"] = {
253589,
},
["Muerte helada"] = {
253590,
},
["Ataque inexorable"] = {
253593,
253594,
253595,
253597,
281043,
},
["Fallecimiento de Magura"] = {
253596,
},
["Imbuir de magia vil"] = {
253602,
},
["Activador de logro"] = {
253604,
},
["Argus Dungeon WQ Dungeon Creature Intro 01"] = {
253608,
},
["Teletransporte de la Legión en marcha"] = {
253636,
},
["Alahechizo violeta"] = {
253639,
},
["Hanging Fiend Trigger"] = {
253642,
253732,
},
["Iniciar gesta de desbloqueo"] = {
253643,
253751,
255266,
273325,
274462,
279496,
279743,
279815,
},
["Teletransportar jugadores a la superficie de Eredath"] = {
253646,
254212,
254899,
},
["Dedos repulsivos"] = {
253656,
},
["Sentimiento repulsivo"] = {
253657,
},
["Limpieza de Arrojar Luz sobre el asunto"] = {
253658,
},
["Comenzar demostración"] = {
253659,
},
["Rechinador dientebilis"] = {
253660,
},
["Faucesclava carmesí"] = {
253661,
},
["Eructador de ácido"] = {
253662,
},
["Cerrar fisura"] = {
253663,
364952,
},
["Summon P Vis Vehicle"] = {
253668,
255337,
},
["Despawn Ping"] = {
253670,
},
["Puntuación"] = {
253689,
376285,
},
["Atronador"] = {
253694,
316152,
1250726,
},
["Glifo de tortura"] = {
253699,
},
["Escalahuesos"] = {
253702,
},
["Desterrar a portador de fatalidad"] = {
253706,
253707,
253727,
},
["Ataduras de tortura"] = {
253708,
},
["Ortiga de estanque"] = {
253711,
},
["Blandengue"] = {
253714,
253723,
253873,
259911,
263115,
},
["Baluarte juju"] = {
253721,
258653,
268931,
},
["Obtener puntuación de jinete"] = {
253722,
},
["Invocar objetivo gnoll"] = {
253726,
},
["Módulo de recreación"] = {
253729,
256389,
},
["Hielofrío"] = {
253730,
256537,
},
["Retrospectiva"] = {
253733,
},
["Escabullidor dimensional"] = {
253736,
253737,
253739,
254063,
},
["Guarda"] = {
253738,
253877,
253879,
253882,
253885,
253886,
253887,
355989,
355991,
},
["Inside Dark Ritual Rune 1"] = {
253740,
},
["Hanging Fiend Cosmetic"] = {
253741,
253742,
},
["Inside Dark Ritual Rune 2"] = {
253743,
},
["Inside Dark Ritual Rune 3"] = {
253744,
},
["Invocar objetivos gnoll en masa"] = {
253746,
},
["Lanzamiento de guijarro"] = {
253749,
},
["Sensación de temor"] = {
253752,
253753,
253757,
253759,
258018,
},
["Orbe de vida"] = {
253754,
254155,
254156,
254157,
254158,
},
["Bloqueador de habla"] = {
253762,
},
["000"] = {
253764,
},
["Akunda habla"] = {
253770,
},
["Control activo 1"] = {
253775,
},
["Control inactivo 1"] = {
253779,
},
["Control activo 2"] = {
253780,
},
["Control activo 3"] = {
253781,
},
["Control inactivo 2"] = {
253782,
},
["Control inactivo 3"] = {
253783,
},
["Disfraz de recolector Lenguavermis"] = {
253784,
},
["Chiquitrón"] = {
253788,
},
["Un baile con el Vacío"] = {
253789,
},
["Experimento descartado"] = {
253790,
},
["Garra del Vacío"] = {
253793,
253797,
},
["Fingir muerte permanente (en tierra, imposible de rastrear, inmune)"] = {
253798,
},
["Huesonaja"] = {
253799,
},
["Cazador del Vacío"] = {
253802,
1215372,
},
["Flujo de la sangre"] = {
253803,
},
["Hermana de guarida Crepuscular"] = {
253805,
},
["Abrazo de Vacío"] = {
253807,
253808,
295174,
312933,
445902,
449625,
},
["Corriente esclava"] = {
253809,
},
["Esbirro ignoto"] = {
253813,
},
["Llamada a la tormenta"] = {
253815,
},
["Príncipe cefiriano"] = {
253816,
},
["Bocanada"] = {
253818,
},
["Electrocución abrasadora"] = {
253827,
269889,
269891,
},
["Invocando robot de batalla"] = {
253829,
253830,
253935,
253936,
},
["Asa-Asa"] = {
253831,
},
["Fin Crepuscular"] = {
253849,
253850,
},
["Cuerno de batalla de la montaña"] = {
253855,
253908,
272923,
},
["Campeón del concurso de comer"] = {
253860,
},
["Rey Ñam-Ñam"] = {
253863,
},
["INCORRECTO"] = {
253869,
},
["Elegir a Colmilargo"] = {
253870,
},
["Reparar generador de portal"] = {
253871,
},
["Toque de G'huun"] = {
253876,
262972,
},
["Elegir a Breakwater"] = {
253878,
},
["Aliento devastado"] = {
253880,
},
["Espíritu de Khaz'goroth"] = {
253881,
},
["Obsequio del cielo"] = {
253884,
257313,
258646,
},
["Tromba debilitadora"] = {
253888,
253890,
253891,
},
["Obsequio del mar"] = {
253889,
257306,
258647,
},
["Breakwater muere"] = {
253892,
},
["Máscara de ranishu robada"] = {
253893,
},
["Insignia de la Gloria de Argus"] = {
253894,
253895,
1249746,
},
["Insignia del Ejército de la Luz"] = {
253896,
253897,
1249734,
},
["Colmilargo muere"] = {
253899,
},
["Fuerza del mar"] = {
253901,
},
["Fuerza del cielo"] = {
253903,
},
["Aura de bracero rebelde"] = {
253904,
},
["Activar bracero"] = {
253905,
254077,
},
["Salva mortecina"] = {
253907,
},
["Teletransporte a la nave de Vishax"] = {
253910,
},
["Teletransporte desde la nave de Vishax"] = {
253911,
},
["Can de fuego"] = {
253916,
},
["Ermitaña Telaceniza"] = {
253918,
},
["Destruir naturaleza"] = {
253919,
253920,
253922,
253923,
253943,
253945,
253946,
253959,
},
["Marea"] = {
253924,
},
["Pirogarra infernal"] = {
253925,
},
["Azotamentes ignoto"] = {
253926,
},
["Tentáculo inestable"] = {
253928,
},
["Amalgama de destrucción"] = {
253929,
},
["Bengala de Vacío"] = {
253930,
},
["Regreso a la oscuridad"] = {
253933,
253934,
},
["Señal de krokul de Argus"] = {
253938,
},
["Baba oscura"] = {
253939,
253940,
253942,
253948,
1243220,
1243270,
},
["Revelar"] = {
253947,
254382,
263655,
312732,
331998,
331999,
333677,
362962,
365803,
373128,
373786,
373980,
376656,
376663,
394292,
412237,
418492,
425627,
1220772,
1255211,
},
["Espíritu de Aman'thul"] = {
253949,
},
["Espíritu de Norgannon"] = {
253950,
},
["Espíritu de Golganneth"] = {
253951,
},
["El Trono Ardiente"] = {
253955,
},
["Matar cabra"] = {
253962,
},
["Crecimiento de flor de Eonar"] = {
253964,
},
["Yeti muerto"] = {
253965,
},
["Salto espectral"] = {
253966,
253967,
253968,
},
["Ritual de mimbre"] = {
253970,
},
["Aullido terrorífico"] = {
253971,
},
["Emisor de portal inestable"] = {
253977,
253992,
},
["Catalizado: prueba de velocidad"] = {
253980,
},
["Estantería visual"] = {
253981,
},
["Sostener carne"] = {
253985,
},
["Máscara de devorador ranishu"] = {
253986,
},
["Formando una nube de polvo"] = {
253988,
253989,
269184,
},
["Dar de comer al rey Ñam-Ñam"] = {
253998,
254010,
},
["Avisar a los jugadores de Erupción abisal"] = {
253999,
},
["Puñalada envenenada"] = {
254011,
},
["Teletransporte de mascota de las Cloacas de Dalaran"] = {
254013,
},
["Vinculación sangrienta"] = {
254017,
},
["Cancelar misil"] = {
254019,
},
["Embozo oscurecido"] = {
254020,
254021,
},
["Invocar enjambrista ranishu"] = {
254023,
},
["Crear hueso de maligno"] = {
254030,
},
["Crear hueso de ur'zul"] = {
254031,
},
["Ola de venganza"] = {
254032,
254034,
254035,
254036,
254038,
},
["Crear hueso de diablillo"] = {
254033,
},
["Crear efigie de hueso"] = {
254037,
},
["Pergamino de carga sagrada"] = {
254039,
254040,
},
["Bendición de la Patrona de la Vida"] = {
254042,
254097,
},
["Chirrido devastador"] = {
254044,
411309,
},
["Tallar barco de juguete vrykul"] = {
254050,
},
["Interrupción de Carga Sagrada"] = {
254051,
},
["Teletransporte de área"] = {
254052,
},
["Romper colmillo"] = {
254053,
},
["Chistera con forma de magdalena"] = {
254059,
},
["¡Magdalenas para todos!"] = {
254060,
254061,
},
["Saprish del Festival de Invierno"] = {
254068,
},
["Machacavil glorioso"] = {
254069,
},
["Varimathras del Festival de Invierno"] = {
254076,
},
["Festín asqueroso"] = {
254078,
},
["Machaque umbrío"] = {
254079,
254091,
254092,
272478,
272485,
272488,
},
["Runa Augari"] = {
254086,
},
["Conversación: Indicaciones"] = {
254087,
},
["Conversación: Zombis"] = {
254088,
},
["Nodo de taxi: Centro de la Ciudad"] = {
254089,
},
["Obtener pelo manchado de sangre"] = {
254090,
},
["Base de tentáculo"] = {
254095,
271955,
},
["Mother Rosula Hint Area"] = {
254098,
},
["Invocar zepelín objetivo"] = {
254103,
281187,
},
["Frasco de mojo envenenado"] = {
254104,
},
["Crear festín asqueroso"] = {
254105,
},
["Caja de entidades contaminadas por el Vacío"] = {
254107,
254110,
254112,
254113,
254114,
254115,
254116,
254117,
254118,
},
["Situar festín asqueroso"] = {
254108,
},
["Probar festín asqueroso"] = {
254109,
},
["Crisol de Luz Abisal"] = {
254111,
},
["Mazmorra: Trono del Triunvirato"] = {
254121,
},
["Nube de confusión"] = {
254122,
254125,
},
["Aparición de elementales"] = {
254124,
},
["Mantener invocación de Alleria"] = {
254126,
},
["Pergamino sellado"] = {
254129,
},
["Extraer intruso"] = {
254130,
254131,
},
["Pod Passenger Cover"] = {
254132,
},
["Summon Mythic Bats Periodic"] = {
254133,
},
["Mojo envenenado"] = {
254134,
},
["Invocar a seguidor enjambrista ranishu"] = {
254138,
},
["Marcar lista de amenazas"] = {
254139,
256031,
},
["Suma sacerdotisa Zenja"] = {
254140,
},
["Marcar a Arkhaan"] = {
254146,
255192,
},
["Cena a la fuga"] = {
254152,
},
["Oso pardo desollado"] = {
254159,
},
["Invocando a Bwonsamdi"] = {
254160,
},
["Embozo de ecos Arcanos abrumador"] = {
254161,
},
["Ensamblaje de la Patrona de la Vida visual"] = {
254167,
},
["Invocar a Lucille"] = {
254171,
},
["Agente del Omnividente"] = {
254174,
},
["Latigazo castigador"] = {
254176,
254178,
},
["Pergamino de combustión"] = {
254180,
254184,
254726,
267321,
270019,
279534,
},
["Piel chamuscada"] = {
254181,
254183,
},
["Pergamino de purga"] = {
254185,
},
["Explosión del ritual de sangre"] = {
254189,
},
["Activador de área de ángel sollozante"] = {
254191,
},
["Trogg atado"] = {
254193,
},
["Observador enojado"] = {
254196,
},
["Marsuul huérfano"] = {
254197,
},
["Daño de arrastre de trogg"] = {
254205,
},
["Agarre sangriento"] = {
254207,
254241,
254246,
254247,
254248,
278717,
278724,
278742,
278746,
},
["Atender a los caídos"] = {
254208,
},
["Bendición del honrado"] = {
254210,
},
["Dentellada miserable"] = {
254211,
},
["Salto rezumante"] = {
254213,
254215,
254216,
},
["Amenaza invisible"] = {
254214,
},
["Charco rezumante"] = {
254218,
},
["Contramedidas defensivas"] = {
254219,
254221,
},
["Ejecución pospuesta cancelada"] = {
254223,
},
["Engendro de luz"] = {
254224,
254226,
398342,
},
["Glifo del engendro de luz"] = {
254225,
254227,
},
["Retoño del Vacío"] = {
254230,
254232,
254234,
398364,
1244618,
1244619,
},
["Glifo del retoño del Vacío"] = {
254231,
254233,
},
["Glifo de Absolución oscura"] = {
254236,
254238,
},
["Absolución oscura"] = {
254237,
},
["Favor de los titanes"] = {
254239,
},
["Hoguera cristalina"] = {
254240,
},
["Garra ardiente"] = {
254243,
254700,
},
["Decisión"] = {
254250,
},
["Invocar a Torga"] = {
254254,
},
["Marsuul garravil"] = {
254255,
},
["Machacavil bendito"] = {
254258,
},
["Machacavil vengativo"] = {
254259,
},
["Vagarruinas uñalúgubre"] = {
254260,
},
["Frenesí aterrador"] = {
254263,
},
["Entropía vil"] = {
254265,
},
["Grito voraz"] = {
254266,
},
["Engendrar visual"] = {
254267,
254273,
},
["Azotador vil"] = {
254271,
},
["Truco de final del juego del RPP"] = {
254274,
},
["Corrientes"] = {
254275,
254277,
},
["Fauces esclavizantes"] = {
254278,
},
["Fauces dentadas"] = {
254280,
256715,
277309,
453947,
},
["Teletransportar jugadores al Vindicaar, en Argus"] = {
254282,
},
["Cántaro de mojo"] = {
254283,
},
["Sombra debilitadora"] = {
254286,
},
["Aletacielo dócil"] = {
254295,
},
["Aletacielo afectado por la vileza"] = {
254296,
},
["Manifestación enredadora"] = {
254297,
},
["Larva de bilis fosorial"] = {
254298,
},
["Subir a vehículo - Viaje 003"] = {
254300,
},
["Destrozo vil"] = {
254306,
},
["Fuerza de la montaña"] = {
254308,
437068,
},
["Protección Augari"] = {
254310,
},
["Cinemática de reunión de titanes"] = {
254311,
},
["Jefe Aggramar derrotado"] = {
254315,
},
["Conversación de araña"] = {
254321,
},
["Transferencia de alma cosmética"] = {
254322,
},
["Hachuela vil"] = {
254323,
},
["Barrera de muerte"] = {
254326,
},
["Defensas perimetrales"] = {
254327,
254331,
254494,
},
["Colocando tótem"] = {
254328,
410781,
},
["Tótem de santificación colocado"] = {
254330,
},
["Pureza de la Luz"] = {
254332,
},
["Fuego de la torre visual"] = {
254336,
},
["Siempre firme"] = {
254339,
298193,
298197,
298204,
298351,
298352,
299274,
299277,
},
["Saltar sobre Hir'eek"] = {
254343,
},
["Piedra de alma demoníaca"] = {
254344,
},
["Purga Sagrada"] = {
254345,
254349,
},
["Tomo de manipulación Nathrezim"] = {
254346,
},
["Cancelar fase"] = {
254354,
},
["Reproducir escena: El Vindicaar dispara al muro"] = {
254355,
},
["Activador de área de Ju'ngo"] = {
254357,
},
["Darle un toque a Ju'ngo"] = {
254358,
},
["Toque del Dios de la Sangre"] = {
254359,
},
["Añadir engendro"] = {
254363,
352557,
},
["Gema de control de Radinax rajada"] = {
254365,
},
["Explosión de Ju'ngo"] = {
254367,
},
["Montando en Radinax"] = {
254372,
},
["Púa de maldad"] = {
254376,
},
["Explosión láser"] = {
254377,
254378,
267896,
267897,
275450,
275451,
275737,
275738,
},
["Aprender Exploración de Argus"] = {
254390,
},
["Exploración de Argus"] = {
254392,
1262734,
},
["Liberar oscuridad"] = {
254394,
474104,
474107,
474123,
474519,
1214628,
1214631,
},
["Flor de tumba"] = {
254395,
},
["Pergamino de retorno eterno"] = {
254396,
268031,
},
["Microartillería de ráfaga vil"] = {
254397,
},
["Convertirse en Torga"] = {
254401,
},
["Retorno eterno"] = {
254404,
},
["Cubo de hallazgo"] = {
254405,
254406,
},
["Crédito de círculo corruptor sublime"] = {
254407,
},
["Convertirse en bebé Torga"] = {
254408,
},
["Amuleto de entrenamiento man'ari"] = {
254409,
},
["Transición de visión de ultratumba"] = {
254433,
},
["Yell Passed Points 0"] = {
254447,
356498,
},
["Resguardo de fuego vil"] = {
254448,
},
["Llamarada voraz"] = {
254451,
254452,
254455,
254458,
254459,
254460,
254461,
},
["Silbato de vuelo mejorado"] = {
254462,
},
["Brida de destrero valeroso"] = {
254465,
254466,
},
["Brida de destrero vengativo"] = {
254467,
254468,
},
["Brida de destrero vigilante"] = {
254469,
254470,
},
["Brida de destrero dorado"] = {
254475,
254476,
},
["Vileza virulenta"] = {
254477,
254478,
},
["Runa de poder roja"] = {
254481,
},
["Botín robado"] = {
254484,
},
["Runa de poder azul"] = {
254485,
},
["Runa de poder amarilla"] = {
254486,
},
["Runa de poder morada"] = {
254487,
},
["Runa de poder verde"] = {
254488,
},
["Runa de poder naranja"] = {
254489,
},
["Vuelo desde la Guarida de Hir'eek"] = {
254490,
},
["Crédito de círculo corruptor menor"] = {
254492,
},
["Venerador corrupto de Bwonsamdi"] = {
254493,
},
["Salto aterrador"] = {
254496,
254500,
254501,
254502,
},
["Transición de banda 01"] = {
254498,
},
["Transición de banda 02"] = {
254499,
},
["Lanzar esfera de Luz"] = {
254503,
},
["Devolver esfera de Luz"] = {
254504,
},
["Volver a Zo'bal"] = {
254505,
},
["Generador de barrera"] = {
254513,
},
["Cañón enano"] = {
254516,
},
["Arco de llamas (prueba de motor)"] = {
254517,
},
["Arena de luz trémula"] = {
254519,
},
["Visión del Omnividente"] = {
254533,
254541,
},
["Venda bendita superior"] = {
254534,
254535,
},
["Territorio hostil"] = {
254536,
},
["Espada ligera destrozada"] = {
254537,
},
["Vindicador ascendido"] = {
254539,
},
["Brillo del sol"] = {
254544,
},
["Turbotalbuk"] = {
254545,
},
["Destrozar efigie"] = {
254551,
},
["Cancelar Maldito por la muerte"] = {
254558,
255675,
271509,
278243,
},
["Conversación: ¡Fuego!"] = {
254561,
},
["Conversación: Asesinos descubiertos"] = {
254563,
},
["Invocar acechador de susurros"] = {
254569,
},
["Montar en bestia de batalla"] = {
254571,
254832,
},
["Sombrero escudo múrloc"] = {
254572,
},
["Penitencia del Profeta"] = {
254573,
},
["El Sigilo del Despertar"] = {
254576,
},
["Favor del Impertérrito"] = {
254584,
254591,
},
["+6 en pesca"] = {
254605,
},
["Sedal antiguo"] = {
254607,
},
["Regulación de evento"] = {
254627,
},
["Teletransporte al Enclave del Observador"] = {
254665,
},
["Teletransporte desde el Enclave del Observador"] = {
254666,
254669,
},
["Portal al Enclave del Observador"] = {
254667,
},
["Conversación: La última vez, en Eredath"] = {
254668,
},
["Ojo de demonio estrujado"] = {
254670,
},
["Cosmético de mascota"] = {
254675,
254676,
254678,
254679,
254680,
254681,
254682,
254683,
254684,
254685,
254686,
254687,
254688,
254689,
254690,
254691,
254692,
254693,
255032,
256642,
256643,
260472,
260613,
},
["El hijo de la Luz y la Sombra"] = {
254677,
},
["Desatar manifestación"] = {
254694,
},
["Llamarada inagotable"] = {
254695,
},
["Invocar exiliado subyugado"] = {
254704,
},
["Matar combatiente invocado"] = {
254705,
254709,
},
["Favor del Iluminado"] = {
254706,
254707,
},
["Azote de escudo de combatiente invocado"] = {
254708,
},
["Extrayendo núcleo"] = {
254710,
},
["Golpe descendiente"] = {
254711,
317894,
},
["Armonizando"] = {
254714,
254715,
315010,
319840,
351172,
353191,
359128,
364957,
364961,
373966,
373969,
373970,
374174,
374180,
391298,
428540,
447482,
456491,
465424,
1227481,
1235782,
1256083,
},
["Humo trucado"] = {
254716,
},
["Nova fallida"] = {
254718,
254719,
},
["Invocar cobra Almamácula"] = {
254721,
},
["Cristal armonizador"] = {
254722,
},
["Flanqueando"] = {
254724,
},
["Carga fallida"] = {
254725,
},
["Azote oscuro"] = {
254727,
254728,
254732,
254733,
260256,
},
["Murmullos del reino"] = {
254730,
},
["Vindicar"] = {
254736,
254738,
},
["Cosmetic - Yellow Crystal Cosmetic Aura"] = {
254737,
},
["Carne de talbuk fresca"] = {
254742,
},
["Partir rocas"] = {
254743,
},
["Liberación de Vacío"] = {
254744,
1278148,
},
["Misil de Vacío periódico"] = {
254745,
254746,
},
["Diablillo rebelde"] = {
254749,
},
["Interceptor M.V.S."] = {
254752,
},
["Interceptor M.V.S. pasivo"] = {
254753,
},
["Crédito de mochila"] = {
254754,
},
["Crédito de diario encontrado"] = {
254755,
},
["Orbe de comunicación de la Legión"] = {
254756,
},
["Uuna"] = {
254763,
260548,
260576,
260578,
262319,
},
["Introducción de Argus"] = {
254765,
},
["Resurrección de Xe'ra"] = {
254766,
},
["Pico de minero krokul"] = {
254767,
},
["Encuentro de Alleria"] = {
254768,
},
["Decirle a Marcus que se mueva a la ubicación B"] = {
254770,
},
["Golpe resonante potenciado"] = {
254795,
},
["Bomba diabólica potenciada"] = {
254796,
},
["Arruinador potenciado"] = {
254797,
},
["Inquina de los Ancestros"] = {
254801,
},
["Graznidos"] = {
254811,
},
["Plumamar real"] = {
254812,
},
["Invocar a Cazatiburones"] = {
254813,
},
["Liberar a T'paartos"] = {
254814,
254817,
254819,
255084,
255085,
},
["Activar inmune a PNJ"] = {
254815,
},
["Colmillos de Rasgatripas"] = {
254818,
},
["Aparición de elementales de reliquia"] = {
254821,
},
["Aparición de reliquia"] = {
254822,
},
["Abandonar combate"] = {
254823,
290601,
},
["Almas devoradoras"] = {
254824,
},
["Sopa de tortuga muy caliente"] = {
254825,
},
["Estofado de aleta negra"] = {
254826,
},
["Sopa de tofu de pargo"] = {
254827,
},
["Rollitos de primavera al vapor"] = {
254828,
},
["Solomillo crepitante"] = {
254833,
},
["Cangrejo al vapor"] = {
254834,
},
["Salmón de jade sellado"] = {
254835,
},
["Costillas especiadas"] = {
254837,
},
["Melón costero"] = {
254839,
},
["Pez limón a la parrilla"] = {
254840,
},
["Arroz salteado con cebolla"] = {
254841,
},
["Arroz combinado costero"] = {
254842,
},
["Empanadillas pandaren"] = {
254844,
},
["Asado de aves silvestres"] = {
254845,
},
["Pezfango al horno"] = {
254846,
},
["Lanzar llamas"] = {
254847,
254848,
254850,
254854,
254860,
254864,
},
["Hamburguesa de pescado"] = {
254849,
},
["Maíz de Los Cultivos Florecientes"] = {
254851,
},
["Fideos del Dragón de jade"] = {
254852,
},
["Cubo de almejas"] = {
254853,
},
["Pincho de calamar"] = {
254856,
},
["Kebab de larva"] = {
254857,
},
["Cucaracha atravesada"] = {
254859,
},
["Milpiés cubierto de gelatina"] = {
254861,
},
["Marisco al horno"] = {
254862,
},
["Bandeja de degustación sethrak"] = {
254863,
},
["Torre de kebab sethrak"] = {
254865,
},
["Cheddar bien curado"] = {
254867,
},
["Fjarnpiñones salteados"] = {
254868,
},
["Tabla de filetes de buey"] = {
254870,
},
["Voluntad de trueno"] = {
254871,
},
["Recluta Marea de Hierro"] = {
254873,
},
["Sujetando jarra vacía"] = {
254878,
267324,
},
["Jarra de grog cáustico"] = {
254879,
},
["El postre favorito del capitán"] = {
254881,
},
["Embutidos curados"] = {
254882,
},
["Maridaje delicado"] = {
254883,
},
["Mezcla de lechugas"] = {
254884,
},
["Mezcla de frutos secos tropicales"] = {
254885,
},
["Pescado fresco"] = {
254886,
384842,
384847,
384848,
385492,
},
["Pareja de peces sable jaspeados"] = {
254887,
},
["Perca ojolustroso"] = {
254888,
},
["Salmón rojo medio devorado"] = {
254889,
},
["Tartar de caparazón rojo"] = {
254890,
},
["Cubo de carnaza"] = {
254891,
},
["Bandeja de fruta y queso"] = {
254892,
},
["Pata de hipogrifo medio devorada"] = {
254893,
},
["Plato de pollo y manzana"] = {
254894,
},
["Tomahawk jugoso"] = {
254896,
},
["Costillas de mushan"] = {
254897,
},
["Tentempié costero"] = {
254898,
},
["Banda - Aluneth - 01"] = {
254902,
254903,
},
["Revitalizar obelisco espiritual"] = {
254904,
},
["Banda - Aluneth - 02"] = {
254905,
254909,
},
["Banda - Aluneth - 03"] = {
254906,
254910,
},
["Banda - Aluneth - 04"] = {
254907,
254911,
},
["Banda - Aluneth - 05"] = {
254908,
254912,
},
["Mordedura triple"] = {
254920,
254924,
254928,
266120,
266121,
266122,
298771,
298772,
330676,
330677,
340288,
340289,
388688,
1248434,
1248436,
},
["Comer alimento"] = {
254929,
255124,
441949,
},
["Vendedor de salchichas maldito"] = {
254930,
},
["Los espíritus te protegen"] = {
254931,
255728,
},
["Arbusto de arándano agrio"] = {
254936,
},
["Apto para fase personal"] = {
254937,
},
["Cuerda improvisada"] = {
254941,
},
["Huesos petrificados"] = {
254945,
},
["Suicidio de tiranosaurio esquelético gigantesco"] = {
254947,
},
["Ensamblaje forjado con almas"] = {
254958,
254973,
},
["Salpicadura de moneda"] = {
254960,
},
["Retrasar aura"] = {
254968,
450414,
},
["Maestría: Robar"] = {
254975,
},
["Máquina voladora de bolsillo"] = {
254977,
},
["Spawn Skeleton - NOT USED"] = {
254984,
},
["Recompensa extra de la arena"] = {
254990,
255025,
},
["Viejo Rotana"] = {
254998,
271238,
},
["Rememoración de Zem'lan"] = {
255000,
255027,
},
["Corneado"] = {
255004,
255113,
},
["Puñalada triple"] = {
255009,
},
["Piel serpentina"] = {
255012,
},
["Llevar cajón cosmético"] = {
255013,
},
["Efecto de Tótem derribador"] = {
255016,
},
["Quemando efigie"] = {
255030,
255031,
255033,
255036,
},
["Herboristería de Kul Tiras"] = {
255035,
265833,
},
["Minería de Kul Tiras"] = {
255040,
265852,
},
["Hologramizar (azul, 70% alfa, sin materialización)"] = {
255042,
},
["Frenesí lunar"] = {
255046,
},
["Llamada de Zardrax"] = {
255052,
},
["Domaenemigos potenciado"] = {
255059,
255060,
},
["Tempestad abrasadora potenciada"] = {
255061,
255062,
255063,
},
["Desuello de Kul Tiras"] = {
255065,
265870,
},
["Topografía de Kul Tiras"] = {
255066,
},
["Piedra de hogar rápida"] = {
255067,
255068,
267495,
},
["Fabricación veloz"] = {
255069,
},
["Artesanía de Kul Tiras"] = {
255070,
},
["Sello de golpe crítico"] = {
255071,
255086,
255094,
},
["Sello de celeridad"] = {
255072,
255087,
255095,
},
["Sello de maestría"] = {
255073,
255088,
255096,
},
["Sello de versatilidad"] = {
255074,
255089,
255097,
},
["Pacto de golpe crítico"] = {
255075,
255090,
255098,
},
["Pacto de celeridad"] = {
255076,
255091,
255099,
},
["Pacto de maestría"] = {
255077,
255092,
255100,
},
["Pacto de versatilidad"] = {
255078,
255093,
255101,
},
["Aura de enlace externo"] = {
255081,
},
["Esfumación de Zardrax"] = {
255083,
},
["Paraxis acercándose"] = {
255102,
},
["Fuerza costera"] = {
255103,
255104,
255105,
255148,
267537,
},
["Encantamiento de arma: Reducción de amenaza (REQUIERE NOMBRE)"] = {
255106,
255107,
},
["Succión"] = {
255110,
255111,
255112,
294129,
294162,
302921,
324003,
326159,
339469,
346490,
455471,
},
["Resistencia del errante"] = {
255114,
},
["Otorgando poder"] = {
255121,
255125,
},
["Naranja"] = {
255126,
291528,
466242,
},
["Torrente de elementos"] = {
255129,
255130,
255131,
255150,
267685,
},
["Lanzamiento de la IA - Montón de huesos de Zem'lan"] = {
255133,
},
["Maldición agigantadora"] = {
255135,
},
["Festín de almas ELIMINADO"] = {
255136,
},
["Velocidad de almas ELIMINADA"] = {
255138,
},
["Recluta de los Malditos"] = {
255139,
},
["Golpes de vendaval"] = {
255141,
255142,
255143,
255151,
267612,
},
["Golpes mutiladores"] = {
255144,
255146,
277312,
277315,
},
["Abrir cofre Augari"] = {
255145,
},
["Campo de batalla: Puerta de Sangre"] = {
255154,
},
["Marcar unidades de vehículo"] = {
255156,
},
["Eliminar vudú infernal"] = {
255174,
},
["Yugo de terror"] = {
255189,
},
["Forja con Luz"] = {
255191,
},
["Puertas malditas"] = {
255193,
1244353,
1244501,
1244541,
},
["Marcar monstruos agregados"] = {
255195,
},
["Rey pirata Zem'lan"] = {
255196,
},
["Avatar de Aggramar"] = {
255199,
},
["Favor de Aggramar"] = {
255200,
},
["Sacrificio de Aggramar"] = {
255201,
},
["Sacrificar a Jamboya"] = {
255202,
},
["Reunir sangre, potenciador de Zardrax"] = {
255204,
},
["Aluvión de garfas"] = {
255211,
},
["Succionar sangre"] = {
255220,
474341,
474343,
1295229,
},
["Ofrenda de la Reina"] = {
255227,
278082,
},
["Polimorfado"] = {
255228,
386368,
393769,
459457,
1259621,
1259622,
1259623,
1259624,
1292634,
1292635,
1292636,
1292637,
1292638,
1292644,
},
["Piel reflectante"] = {
255229,
},
["Invocar corcel"] = {
255236,
},
["Atracón sangriento"] = {
255239,
},
["Estimulación de licor pastoso"] = {
255243,
},
["Aura detonante"] = {
255250,
},
["FRITO"] = {
255251,
255252,
255392,
255393,
255394,
},
["Hechizo de murciélagos"] = {
255253,
255269,
255297,
},
["Remando (izquierda)"] = {
255263,
},
["Tripulación pirata (bicornio, azul)"] = {
255267,
},
["Proyección de filacteria"] = {
255268,
},
["Intendente Tulmac"] = {
255272,
},
["Capitán pirata (azul)"] = {
255273,
},
["Tripulación pirata (parche)"] = {
255275,
},
["Ira caníbal"] = {
255276,
},
["Tripulación pirata (parche, izquierdo)"] = {
255277,
},
["Disolución de Kel'vax"] = {
255278,
},
["Giro de torbellino"] = {
255279,
255282,
255307,
255308,
337351,
337352,
},
["Contramaestre pirata (azul)"] = {
255280,
},
["Drenando esencia"] = {
255289,
1224458,
1228085,
},
["Sujetando cartel pirata"] = {
255292,
},
["Vinculado a Bwonsamdi"] = {
255293,
},
["Disolución de seguidor de Bwonsamdi"] = {
255295,
},
["Patada circular voladora"] = {
255300,
255303,
255305,
},
["Vendando"] = {
255316,
258650,
258651,
267467,
269034,
274450,
280642,
283345,
284984,
285202,
292072,
297415,
303713,
305584,
308000,
312580,
318032,
343928,
344309,
373544,
385014,
387050,
387632,
389988,
390292,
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
1233967,
1237363,
1241221,
1265337,
1277859,
1288446,
},
["Propagador de peste acelerado"] = {
255318,
255319,
},
["Marca de Bloquear"] = {
255338,
},
["Marca de Agarrar"] = {
255339,
},
["Encendiendo"] = {
255343,
376963,
416271,
416273,
427552,
1218313,
1226758,
1226761,
1248807,
1248820,
1248822,
1248900,
1248948,
1248990,
1248995,
1248998,
1249004,
1249007,
},
["Lanzamiento de la IA - Tótem de Sumber"] = {
255346,
},
["Jarra"] = {
255351,
470142,
},
["Huesos secos antiguos"] = {
255365,
255444,
},
["Sethrak - Preparado para el combate"] = {
255367,
},
["Invocar a Dolly"] = {
255368,
},
["Dolly está cerca"] = {
255369,
},
["Ataque cuerpo a cuerpo de sethrak"] = {
255370,
},
["Rostro aterrador"] = {
255371,
282521,
},
["Invocar a Dot"] = {
255376,
},
["Dot está cerca"] = {
255377,
},
["Toque marchitador"] = {
255378,
318833,
318865,
340849,
340852,
340854,
340860,
1215600,
},
["Hipopótamo de tripulación pirata"] = {
255382,
},
["Máscara tiki múrloc"] = {
255383,
},
["Entrenamiento de ataque cuerpo a cuerpo de sethrak"] = {
255385,
},
["Seguir"] = {
255386,
1233996,
},
["Paquete propulsor de Ferriny"] = {
255388,
255389,
},
["Propagador de peste termoacelerado"] = {
255395,
255396,
255397,
},
["Granada de desconcierto orgánico"] = {
255407,
255408,
255409,
},
["Disparar al hombre de mimbre"] = {
255416,
},
["Aura de bolsa botín de bombas de Bizmo"] = {
255417,
},
["Vulnerabilidad física"] = {
255418,
},
["Vulnerabilidad Sagrada"] = {
255419,
283476,
},
["Activador de disparar al hombre de mimbre"] = {
255426,
},
["Vulnerabilidad al Fuego"] = {
255429,
283489,
},
["Vulnerabilidad a las Sombras"] = {
255430,
283493,
330725,
},
["Vulnerabilidad Arcana"] = {
255433,
283494,
302999,
303673,
323692,
326127,
340533,
362837,
366381,
},
["Dientes serrados"] = {
255434,
454587,
},
["Amo del grog"] = {
255443,
},
["Destructor de tormentacero bien afinado"] = {
255457,
255458,
255459,
},
["Golpe rebelde"] = {
255461,
},
["Activador de área de gorila"] = {
255462,
},
["Echar"] = {
255463,
},
["Puntos de emoción en chat cero 0 en objetivo"] = {
255466,
},
["Pisotear arañita escurridiza"] = {
255469,
403230,
},
["Engendro de sangre"] = {
255470,
263794,
263808,
263809,
1266133,
},
["Repositorio interdimensional de compañeros"] = {
255473,
256080,
256082,
256084,
},
["Hojas del Eterno"] = {
255478,
},
["Nacido de la sangre"] = {
255479,
339578,
},
["Mantener invocación: guardián de Flynn"] = {
255485,
},
["Aviso: Soy un jugador"] = {
255490,
},
["Sumergible XA-1000"] = {
255491,
256073,
256074,
256075,
},
["Velocidad de carrera aleatoria"] = {
255494,
},
["Hora del día"] = {
255495,
264875,
267914,
267915,
274810,
274811,
274812,
313254,
1231593,
1231596,
1231597,
1231599,
},
["Espada del cosmos"] = {
255496,
},
["Tromba de agua"] = {
255499,
429766,
429768,
},
["Interacción con zombi"] = {
255501,
},
["Fogonazo de antorcha"] = {
255508,
},
["Eclosión de huevo aparición de criatura"] = {
255509,
},
["Puntos de invasión superiores"] = {
255510,
},
["Presencia de Bwonsamdi"] = {
255512,
275525,
341843,
},
["Poner huevos"] = {
255516,
367469,
367473,
368265,
1276388,
1276389,
1276390,
1313541,
1313542,
},
["Ruinas de Zo'bal"] = {
255519,
},
["Tirar moneda"] = {
255523,
255639,
255640,
280148,
},
["Muerte de Kel'vax"] = {
255524,
},
["Administrando tónico"] = {
255525,
},
["Gólem bueno"] = {
255527,
},
["Vínculo abrasador"] = {
255528,
255530,
},
["Gólem malo"] = {
255531,
},
["Poder de Zardrax expulsado"] = {
255532,
},
["Visión de teletransporte para entrar"] = {
255534,
},
["Mosquete recortado reluciente"] = {
255538,
255539,
},
["Canal de viento"] = {
255540,
},
["Cortar cuerda"] = {
255548,
},
["Lanza negra"] = {
255553,
255554,
255845,
},
["Cuerda pesada"] = {
255561,
255562,
255563,
255564,
272520,
272840,
284448,
},
["Kill Credit: Speak to Vorrik"] = {
255570,
},
["Montar en el vehículo del hombre de mimbre"] = {
255578,
255621,
},
["Garras doradas"] = {
255579,
255581,
},
["Expulsión"] = {
255580,
351562,
351570,
351571,
362173,
362174,
448147,
448151,
449413,
450149,
451408,
451410,
1230581,
1230592,
1271142,
1295152,
},
["Oro fundido"] = {
255582,
255583,
255584,
255591,
265914,
265915,
287074,
377017,
377018,
473694,
473704,
1218157,
1218158,
1310759,
},
["Silbato de calavera Rastari"] = {
255588,
256090,
263018,
263597,
263598,
},
["Aparición de monóculo"] = {
255590,
},
["Cielo y mar"] = {
255594,
},
["Temp"] = {
255596,
},
["Barricada destruida"] = {
255598,
315432,
},
["Mordisco de putrefacción"] = {
255599,
},
["Puntos de emotexto de jefe 0 en objetivo"] = {
255600,
},
["Enredando"] = {
255608,
408553,
408555,
408779,
},
["Golpe aislado"] = {
255609,
},
["Resonador de vitalidad"] = {
255613,
},
["Mordisco de mangosta"] = {
255616,
259387,
265888,
265893,
282222,
},
["Torrente de relámpagos"] = {
255618,
444034,
444044,
444057,
444123,
444250,
464868,
1214315,
1214322,
1214323,
1238691,
1306359,
1306366,
1307488,
},
["Caldera de oro manchada de sangre"] = {
255619,
255842,
},
["Erupción purulenta"] = {
255620,
255626,
},
["Uso de emoción"] = {
255623,
},
["Cólera de Lei Shen"] = {
255625,
},
["Estocada perforadora"] = {
255627,
271841,
},
["Explosión atronadora"] = {
255630,
265496,
265497,
265512,
265519,
273748,
273750,
273751,
273756,
273757,
280380,
280383,
280384,
281100,
297455,
297457,
297466,
386410,
389313,
390745,
},
["Trueno condensado"] = {
255631,
},
["Usar bálsamo"] = {
255633,
},
["Cólera de Golganneth"] = {
255646,
255648,
255683,
255684,
256674,
},
["Forja de Luz"] = {
255650,
259930,
},
["Sagrada providencia"] = {
255651,
},
["Expiación de la Luz"] = {
255652,
256896,
},
["Embestida astada"] = {
255654,
255723,
306398,
309655,
309659,
314371,
356457,
356458,
},
["Orgullo de Cuerno Férreo"] = {
255655,
},
["Quien guarda, siempre tiene"] = {
255656,
258851,
},
["Con permiso para huir"] = {
255657,
414042,
},
["Montaraz"] = {
255658,
},
["Tenacidad basta"] = {
255659,
},
["Sortilegios"] = {
255661,
},
["Historia antigua"] = {
255663,
},
["Afinidad mágica"] = {
255665,
},
["Conexión etérea"] = {
255667,
},
["Escalofrío de la noche"] = {
255668,
},
["Abrazo entrópico"] = {
255669,
256374,
259756,
259760,
470224,
1270087,
},
["Calma sobrenatural"] = {
255670,
},
["Pistola de llamas"] = {
255676,
271740,
278157,
},
["Enfoque de cazador -40%"] = {
255677,
},
["Nota desintegradora"] = {
255680,
},
["Marcar ID de cadena"] = {
255682,
256727,
271308,
272101,
273039,
274370,
275321,
277229,
277230,
277231,
280495,
287516,
},
["Chorro contundente"] = {
255687,
},
["Spell Vis Debug"] = {
255694,
},
["Semental Trenzamar"] = {
255695,
},
["Ravasaurio engalanado"] = {
255696,
},
["Expulsar gusanos"] = {
255697,
},
["Explosión de cargador de arena"] = {
255698,
},
["Tortu"] = {
255702,
},
["Invocar cargador de arena"] = {
255703,
},
["Engendrar cargador de arena incitado"] = {
255708,
},
["Machaque de olas"] = {
255709,
},
["El vudú"] = {
255717,
},
["Listo"] = {
255719,
271571,
272909,
285203,
290227,
290229,
369984,
369986,
369987,
369988,
414062,
419346,
419347,
419348,
419349,
437885,
439061,
468544,
1231189,
1276189,
1279080,
1279082,
},
["Invocar chupamentes"] = {
255721,
},
["Obligar al conductor a cambiar al asiento 2"] = {
255734,
296351,
},
["Impacto de colmena"] = {
255735,
312484,
},
["Reflejo ardiente"] = {
255737,
255738,
},
["Brutalidad de la Legión"] = {
255742,
},
["Disipar profanación"] = {
255743,
},
["Malicia de la Legión"] = {
255744,
},
["Garra venenosa"] = {
255745,
255750,
},
["Obligar al conductor a abandonar el vehículo"] = {
255748,
},
["Torrente gemebundo"] = {
255751,
255752,
255753,
},
["Barrido abrasador"] = {
255755,
},
["Flema de Naja"] = {
255759,
},
["Tornado destructivo"] = {
255763,
255764,
},
["Invocación de trueno"] = {
255765,
},
["Agarre de G'huun"] = {
255767,
},
["Crear madera +50"] = {
255774,
},
["Carga llameante"] = {
255780,
263244,
419196,
419203,
},
["Crear hierro +50"] = {
255786,
},
["Cadáver dañado"] = {
255789,
255791,
255961,
255963,
290737,
},
["Renovación de fénix"] = {
255797,
255798,
},
["Anclarme"] = {
255801,
},
["Seleccionador de sirena"] = {
255808,
},
["0"] = {
255818,
463715,
463724,
},
["Ira de fanático"] = {
255824,
},
["Visión elemental"] = {
255825,
},
["¡Estrujado!"] = {
255828,
255833,
},
["Diario de Rakera"] = {
255829,
},
["Armadura etérea"] = {
255840,
},
["Baluarte del sol"] = {
255841,
},
["Darle un toque a G'huun"] = {
255850,
},
["Descuartizar a Torga"] = {
255853,
},
["Tótem anulador"] = {
255863,
255876,
},
["Invocar a Brannon"] = {
255864,
},
["Devorar de tragadón"] = {
255865,
1229945,
},
["Activador A"] = {
255871,
},
["Activador B"] = {
255872,
},
["Activador C"] = {
255873,
},
["Desterrar Vacío"] = {
255879,
},
["Aceptación de jaula de Koloa"] = {
255885,
},
["Pluma de fénix"] = {
255891,
},
["Cronista 1"] = {
255892,
},
["Garras envenenadas"] = {
255894,
255895,
450441,
450442,
},
["Eliminar cronista 1"] = {
255896,
},
["Encadenando"] = {
255898,
317081,
317094,
355138,
1250411,
},
["Prisionero sethrak"] = {
255900,
255902,
},
["Vulnerabilidad punzante"] = {
255909,
},
["Usando antídoto"] = {
255911,
},
["Guardia 1"] = {
255912,
},
["Eliminar guardia 1"] = {
255913,
},
["Guardia 2"] = {
255922,
},
["Eliminar guardia 2"] = {
255923,
},
["Ritual de vudú"] = {
255934,
255943,
258727,
},
["Poder cósmico"] = {
255935,
1240158,
},
["Encantamiento de cinturón: Proyector de horror holográfico"] = {
255936,
269205,
},
["Encantamiento de cinturón: Amplificador de espacio personal"] = {
255940,
269208,
},
["Mensaje de Illidan"] = {
255942,
},
["Liberar a Drekal"] = {
255947,
},
["Carrrga"] = {
255952,
258773,
268718,
},
["Amplificador de espacio personal"] = {
255974,
},
["Robar abalorio"] = {
255977,
337356,
},
["Mirada pálida"] = {
255978,
265346,
},
["Colocando calavera"] = {
255997,
},
["Bombardeo traicionero"] = {
256000,
256005,
256035,
256040,
256042,
257272,
257273,
278992,
278993,
},
["Transformación de trol de sangre"] = {
256002,
256004,
256024,
276772,
},
["Veneno de Cazasangre"] = {
256003,
},
["Cristal de Illidan"] = {
256006,
256012,
256015,
},
["Motivador de monturas de electrochoque"] = {
256008,
256070,
256071,
256072,
},
["Orbe de llamaceniza"] = {
256009,
256019,
256022,
},
["Cabra demoníaca"] = {
256010,
},
["Cubierta traicionera"] = {
256016,
257274,
278994,
},
["Conversación: Corazón de Sethraliss"] = {
256027,
},
["Llegada de la flota"] = {
256032,
256033,
256081,
},
["¡Alegría!"] = {
256043,
},
["Activar caca"] = {
256052,
},
["Bombalón de azerita"] = {
256054,
},
["Engendrar loro"] = {
256056,
},
["Ignición cruzada"] = {
256057,
256078,
256079,
256083,
265161,
},
["Drenaje vampírico"] = {
256058,
330387,
},
["Brebaje revitalizante"] = {
256060,
256064,
263274,
263292,
263296,
263297,
},
["Asaltante de la Horda"] = {
256063,
281590,
},
["Disparo en la tripa"] = {
256076,
273470,
279511,
279512,
384343,
384353,
},
["Chamán de la Horda"] = {
256097,
281589,
},
["Disparo de pólvora de azerita"] = {
256106,
256107,
},
["Disparo de punta de lanza"] = {
256108,
},
["Todoterreno Xiwyllag"] = {
256123,
},
["Ráfaga de Silbaflor"] = {
256127,
},
["Llevar cajón (Zandalari) arrodillado"] = {
256129,
},
["Llevar montón de cajones (Zandalari)"] = {
256130,
},
["Motor sobrealimentado"] = {
256132,
},
["Poción de presteza espectral"] = {
256133,
307501,
},
["Poción de pureza de alma"] = {
256134,
307199,
},
["Fingir muerte permanente (Kit de animaciones ahogado)"] = {
256136,
},
["Golpe ferviente"] = {
256138,
},
["No ver a Jo'chenga"] = {
256139,
},
["Cancelar No ver a Jo'chenga"] = {
256140,
},
["Conversación: Confrontación con Jakra'zet"] = {
256141,
},
["Cubierto de miel"] = {
256142,
286351,
},
["Disipar disfraz"] = {
256150,
256152,
256168,
309749,
339783,
},
["Reorganizador de atuendo desplegable"] = {
256153,
256154,
256155,
256156,
},
["Drekal confrontado"] = {
256157,
},
["Llevar barrica (Zandalari) en cuclillas"] = {
256160,
},
["Azerita llameante"] = {
256163,
256493,
270882,
},
["Invocar al guardafilado Tarkaj"] = {
256166,
},
["Lanzamiento de la IA - Dar agua"] = {
256173,
},
["Liberando..."] = {
256174,
258544,
408028,
},
["Ofrecer vendas"] = {
256175,
},
["Lanzamiento de la IA - Dar vendas"] = {
256176,
},
["Lanzamiento de la IA - Dar comida"] = {
256178,
},
["Ofrecer cama"] = {
256179,
},
["Lanzamiento de la IA - Ofrecer cama"] = {
256180,
},
["Gancho retráctil"] = {
256188,
},
["Cerveza del Hombre Muerto"] = {
256190,
},
["Leche de cabra"] = {
256192,
},
["Leche de cabra en una jarra de calavera"] = {
256195,
},
["Manos del Vacío cosmético"] = {
256197,
},
["Cartuchos de azerita: incendiarios"] = {
256198,
},
["Cartuchos de azerita: explosivos"] = {
256199,
},
["Veneno Muerte Diestra"] = {
256200,
256211,
256474,
263116,
472895,
},
["Cartuchos explosivos"] = {
256207,
256227,
},
["Tragón descuidado"] = {
256210,
},
["Desplegar barrica"] = {
256212,
},
["Lanzador de bombalones"] = {
256213,
256214,
269493,
269496,
},
["Moler brotarrío a granel"] = {
256217,
},
["Moler musgo de estrella a granel"] = {
256218,
},
["Moler mordisco de Akunda a granel"] = {
256219,
},
["Moler beso gélido a granel"] = {
256220,
},
["Moler polen de sirena a granel"] = {
256221,
},
["Balido"] = {
256222,
275569,
},
["Moler tallomar a granel"] = {
256223,
},
["Códice de la mente silenciosa"] = {
256229,
256230,
256232,
256233,
256234,
},
["Tomo de la mente silenciosa"] = {
256231,
256235,
256236,
256237,
},
["Naipe de la Luna Negra de Guerra"] = {
256245,
256246,
278527,
},
["Vasija mística con inscripciones"] = {
256247,
256248,
256249,
},
["Bastón de prontitud de viridium"] = {
256253,
},
["Bastón de intuición de rubelita"] = {
256254,
},
["Bastón de prontitud de laribola"] = {
256255,
256256,
256257,
},
["Bastón de intuición de diamante escarlata"] = {
256258,
256259,
256260,
},
["Visión embrujada"] = {
256274,
},
["Contrato: Almirantazgo de la Casa Valiente"] = {
256275,
256276,
256277,
256434,
},
["Contrato: Orden de Ascuas"] = {
256278,
256279,
256280,
256451,
},
["Contrato: Despertar de la Tormenta"] = {
256281,
256282,
256283,
256452,
},
["Contrato: Imperio Zandalari"] = {
256284,
256285,
256286,
256453,
},
["Contrato: Expedición de Talanji"] = {
256287,
256288,
256289,
256455,
},
["Contrato: Voldunai"] = {
256290,
256291,
256293,
256456,
},
["Contrato: Buscadores Tortolianos"] = {
256294,
256295,
256296,
256459,
},
["Contrato: Campeones de Azeroth"] = {
256297,
256298,
256299,
256460,
},
["Cálamo de pluma sanguino de Lana'thel"] = {
256301,
},
["Runa vantus: Uldir"] = {
256302,
256303,
256304,
256305,
},
["Moler alga de ancla a granel"] = {
256308,
},
["Corte de salud"] = {
256309,
},
["Pergamino de vuelco"] = {
256310,
},
["Golpe espinoso"] = {
256314,
},
["Furia de Hir'eek"] = {
256316,
256328,
256530,
256531,
256917,
},
["Tambor volátil"] = {
256317,
256318,
256319,
},
["Panza endurecida"] = {
256320,
256670,
263828,
},
["Afeitando"] = {
256323,
},
["Comprobar si se han completado Q48800 y Q49078"] = {
256326,
},
["El golpe"] = {
256332,
256345,
279079,
279082,
},
["Obsequio de la Patrona de la Vida"] = {
256338,
256351,
257619,
261239,
},
["Caparazón puntiagudo"] = {
256339,
256340,
},
["Dentro del charco de sangre"] = {
256341,
},
["Darle un toque a Jo'chenga"] = {
256348,
},
["Viaje en Hir'eek"] = {
256352,
256353,
},
["Dinoficación sublime"] = {
256354,
},
["Dentellada sañosa"] = {
256355,
392006,
444972,
465820,
},
["Lanzamiento de tiburón"] = {
256358,
256420,
256424,
256477,
256584,
},
["Objetivo completado: tomar un trago"] = {
256360,
},
["Puñetazo desgarrador"] = {
256363,
},
["Puñalada de veneno"] = {
256364,
256367,
},
["Montar en tiburón derecho"] = {
256368,
},
["Vehículo en picado de Hir'eek"] = {
256373,
},
["Dinoficación menor"] = {
256384,
},
["Terrenos del Templo"] = {
256385,
256386,
},
["Pezuña maldita"] = {
256387,
288502,
},
["Secuencia de inicio"] = {
256388,
256397,
258029,
},
["Conversación: Llegada de Zissiah"] = {
256392,
},
["Pulso de recreación"] = {
256393,
256396,
},
["Raíces de energía vital"] = {
256398,
},
["Raíces marchitas"] = {
256399,
},
["Cancelar viaje en Hir'eek"] = {
256400,
},
["Montar en tiburón abandonado"] = {
256402,
},
["Tornado de tiburón"] = {
256405,
256546,
},
["Superstición aterradora"] = {
256407,
},
["Intercambio de esencia"] = {
256408,
},
["Montar en tiburón"] = {
256410,
},
["Muestra de sangre"] = {
256411,
},
["Investigación del arsenal"] = {
256413,
283318,
285243,
},
["Comprobar el aura que posee el jugador (Visión embrujada)"] = {
256414,
},
["\"Poniendo a prueba\""] = {
256416,
},
["Comprobar el aura que posee el jugador (Aullido desconcertante)"] = {
256417,
},
["Comprobar el aura que posee el jugador (Mirada pálida)"] = {
256418,
},
["Comprobar el aura que posee el jugador (Pezuña maldita)"] = {
256419,
},
["Veneno de saurolisco"] = {
256421,
},
["Mejora de armas de acero"] = {
256433,
},
["Conversación: El ruego de Drekal"] = {
256435,
},
["Habutu"] = {
256437,
},
["Zolani"] = {
256438,
},
["Montando"] = {
256439,
272577,
294913,
296635,
298060,
299619,
307281,
358278,
359607,
359716,
360521,
366956,
370297,
370298,
370299,
388501,
390106,
390107,
390108,
390109,
390110,
401085,
405896,
417771,
422797,
423827,
423828,
423829,
427495,
427496,
428018,
428020,
428080,
440744,
440752,
440774,
456869,
471342,
474226,
1213755,
1213756,
1214328,
1214329,
1272083,
1272104,
},
["Mejora de armadura de acero"] = {
256449,
},
["Disparo de soga"] = {
256450,
256465,
262101,
},
["Armadura de acero"] = {
256454,
264740,
},
["Batir alas"] = {
256469,
},
["Activar facultad de Golganneth"] = {
256471,
},
["Cerbatana"] = {
256478,
},
["Asustar a renacuajo"] = {
256481,
},
["Montar en vehículo (cuerda)"] = {
256491,
},
["Horror sangriento"] = {
256497,
256548,
},
["Anillo de kyanita"] = {
256501,
272230,
},
["Guau, guau"] = {
256506,
},
["Anillo de gemasol"] = {
256507,
272226,
},
["Anillo de berilio dorado"] = {
256508,
272227,
},
["Anillo de kubilina"] = {
256509,
272228,
},
["Aro de fuegoámbar"] = {
256510,
256514,
256515,
},
["Aro de ojobúho"] = {
256511,
256516,
256517,
},
["Aro de amatista marina"] = {
256512,
256518,
256519,
},
["Aro de cuarzo real"] = {
256513,
256520,
256521,
},
["Caída libfred"] = {
256527,
256528,
},
["Aura de retraso de conversación"] = {
256533,
},
["Conversación de caída sobre Jo'chenga"] = {
256534,
},
["Falso agazapar"] = {
256540,
256547,
256549,
},
["El fin de todas las cosas"] = {
256544,
314610,
1287477,
},
["Zarandeo de tiburón"] = {
256550,
256551,
256552,
256553,
256555,
},
["Darle un toque a Jo'chenga para resaltar"] = {
256554,
},
["Abandono de charco de sangre"] = {
256556,
},
["Darle un toque a Jo'chenga para quitar resaltado"] = {
256557,
},
["Engullido por Hir'eek"] = {
256560,
},
["Sobrecarga de Choque de Escarcha"] = {
256561,
},
["Hir'eek engulle el sacrificio"] = {
256562,
},
["Vómitos sangrientos"] = {
256563,
},
["Invocar vehículo grifo"] = {
256566,
256729,
},
["Reyerta"] = {
256568,
256569,
},
["Visualización de alerta de Niebla de muerte"] = {
256570,
},
["Con permiso para deambular"] = {
256571,
},
["Marca de los Malditos"] = {
256573,
},
["Chistera de cerdo"] = {
256574,
},
["Gafas de cerdo"] = {
256576,
},
["Soltar con cuidado"] = {
256578,
348496,
},
["Escape de ranishu"] = {
256580,
},
["¡Pisotón!"] = {
256581,
441012,
448351,
472345,
1233454,
},
["Gorro de cerdo"] = {
256582,
},
["Machaque de barrica"] = {
256589,
256594,
},
["Apoyo aéreo"] = {
256596,
322363,
322426,
322428,
322430,
322435,
322452,
335843,
337985,
},
["Cinturón de cerdo"] = {
256598,
},
["Explosión a quemarropa"] = {
256600,
},
["_JKL - Favorites Auto Add Test"] = {
256602,
},
["Yelmo de esqueleto Drust"] = {
256604,
},
["Montón de huesos"] = {
256606,
256608,
256634,
256708,
256720,
257446,
257483,
260679,
324083,
1234068,
1276319,
1276498,
1276502,
1276504,
1276506,
1276510,
1278748,
1278749,
1278994,
},
["Montar en cañón"] = {
256609,
272137,
},
["Prospección en masa de monelita"] = {
256611,
},
["Prospección en masa de plata de tormenta"] = {
256613,
},
["Bordón de conmoción"] = {
256615,
261688,
261794,
},
["Rompedientes"] = {
256616,
},
["Arpón de vinta"] = {
256617,
256618,
},
["Prospección en masa de platino"] = {
256622,
},
["Zumbababas"] = {
256627,
},
["Kaja está cerca"] = {
256628,
258378,
280395,
},
["Invocar a Rakera"] = {
256630,
},
["Rakera está cerca"] = {
256631,
280396,
},
["Raptor reanimado"] = {
256633,
257525,
},
["Controlador de IA: eliminar necesidad"] = {
256646,
},
["Corrupción de loa"] = {
256652,
},
["No ver a Jomubu"] = {
256654,
},
["Cancelar No ver a Jomubu"] = {
256655,
},
["Tótem cazador de almas"] = {
256659,
256725,
},
["Marca de succión de alma"] = {
256662,
},
["Armazón desalmada"] = {
256665,
},
["Invocar a Kenzou"] = {
256672,
},
["Cerdo colgante"] = {
256677,
},
["Invocar a Tacha"] = {
256680,
},
["Invocar a Omi"] = {
256684,
},
["Gemasol letal"] = {
256689,
},
["Kyanita versátil"] = {
256690,
},
["Viridium de expansión"] = {
256691,
},
["Kubilina maestra"] = {
256692,
},
["Rubelita natatoria"] = {
256693,
},
["Berilio dorado rápido"] = {
256694,
},
["Cuarzo real versátil"] = {
256695,
},
["Fuegoámbar letal"] = {
256696,
},
["Amatista marina maestra"] = {
256698,
},
["Ojobúho rápido"] = {
256699,
},
["Ojo de kraken de fuerza"] = {
256700,
},
["Ojo de kraken de agilidad"] = {
256701,
},
["Ojo de kraken de intelecto"] = {
256702,
},
["Enfoque de Martijoya"] = {
256703,
},
["Acero silbante"] = {
256709,
},
["Arsenal ardiente"] = {
256710,
265688,
},
["Ir"] = {
256712,
},
["Visión antigua"] = {
256714,
},
["Fuente del Sol (Vacío)"] = {
256717,
256876,
256877,
},
["Marcar ID de cadena de invocaciones"] = {
256721,
},
["Visión antigua, Hereje"] = {
256722,
},
["Conversación: Desaparición de Xal'zaix"] = {
256726,
},
["Conversación: ¡Eso es mío!"] = {
256728,
},
["Recoger filacteria"] = {
256733,
},
["Pinchando"] = {
256738,
279508,
},
["Barda de cuero burdo"] = {
256739,
256790,
286019,
286021,
},
["Tambores de La Vorágine"] = {
256740,
256791,
},
["Cristal de enfoque"] = {
256741,
256743,
256744,
256746,
256747,
461257,
},
["Traje de buceo de brilloescama"] = {
256742,
256792,
},
["Escafandra de brilloescama"] = {
256745,
256793,
},
["Botines de cuero burdo"] = {
256748,
},
["Jubón de cuero burdo"] = {
256749,
},
["Guanteletes de cuero burdo"] = {
256750,
},
["Yelmo de cuero burdo"] = {
256751,
},
["Leotardos de cuero burdo"] = {
256752,
},
["Fin de disolución de las Sombras"] = {
256753,
264928,
},
["Espaldares de cuero burdo"] = {
256754,
},
["Guardarrenes de cuero burdo"] = {
256755,
},
["Guardabrazos de cuero burdo"] = {
256756,
},
["Guardabrazos de brilloescama"] = {
256757,
},
["Guardarrenes de brilloescama"] = {
256758,
},
["Espaldares de brilloescama"] = {
256759,
},
["Leotardos de brilloescama"] = {
256760,
},
["Yelmo de brilloescama"] = {
256761,
},
["Guanteletes de brilloescama"] = {
256762,
},
["Jubón de brilloescama"] = {
256763,
},
["Botines de brilloescama"] = {
256764,
},
["Botas de tempestad endurecidas"] = {
256765,
},
["Botas de tempestad imbuidas"] = {
256766,
},
["Botas de tempestad blasonadas"] = {
256767,
},
["Leotardos de tempestad endurecidos"] = {
256768,
},
["Leotardos de tempestad imbuidos"] = {
256769,
},
["Leotardos de tempestad blasonados"] = {
256770,
},
["Botas de brumascama"] = {
256771,
},
["Botas de brumascama imbuidas"] = {
256772,
},
["Botas de brumascama blasonadas"] = {
256773,
},
["Leotardos de brumascama"] = {
256774,
},
["Leotardos de brumascama imbuidos"] = {
256775,
},
["Leotardos de brumascama blasonados"] = {
256776,
},
["Asediador de brilloescama"] = {
256777,
},
["Cestus de cuero burdo"] = {
256778,
},
["Nudillos de brumascama"] = {
256779,
256780,
256781,
},
["Nudillos de tempestad endurecidos"] = {
256782,
256783,
256784,
},
["Montar ensamblaje"] = {
256785,
272690,
},
["Arco corvo de la costa"] = {
256787,
256788,
256789,
},
["Lezna de diamante curva"] = {
256794,
},
["Conversación: Descubrimiento"] = {
256795,
},
["Marcar muerte"] = {
256797,
},
["Supervivencia 8 - Golpe de flanco"] = {
256802,
},
["Haz fantasmal"] = {
256804,
},
["Inicio de disolución de las Sombras (muy lento)"] = {
256808,
},
["Mirada reveladora"] = {
256811,
370223,
370754,
371042,
397215,
},
["Barril de grog cáustico"] = {
256813,
},
["Marca del Panteón"] = {
256814,
257233,
},
["Marca de Aggramar"] = {
256815,
},
["Baluarte celestial"] = {
256816,
},
["Marca de Aman'thul"] = {
256817,
},
["Destello de iluminación"] = {
256818,
},
["Marca de Golganneth"] = {
256819,
256821,
},
["Tormenta devastadora"] = {
256820,
257286,
},
["Marca de Eonar"] = {
256822,
256824,
},
["Flor esmeralda"] = {
256823,
257442,
257503,
355913,
355916,
365261,
367979,
373766,
},
["Marca de Khaz'goroth"] = {
256825,
},
["Llama del Forjador de Mundos"] = {
256826,
257244,
},
["Avalancha de conocimiento"] = {
256828,
},
["Mirada del Panteón"] = {
256829,
},
["Senda de los Titanes"] = {
256830,
},
["Fortaleza de Aggramar"] = {
256831,
},
["Grandeza de Aman'thul"] = {
256832,
},
["Cólera relampagueante de Golganneth"] = {
256833,
257430,
257671,
},
["Abrazo verde de Eonar"] = {
256834,
257470,
257471,
257472,
257473,
257474,
257475,
},
["Don de Khaz'goroth"] = {
256835,
},
["Orden de Norgannon"] = {
256836,
},
["Abandonar a Keula"] = {
256837,
},
["Gólem: Invocar espíritu"] = {
256841,
},
["Asignar necesidad"] = {
256843,
},
["Gólem: Invocar espíritu en lista de amenazas"] = {
256845,
},
["Puntería certera"] = {
256846,
},
["Acompañamiento de Jo'chenga"] = {
256847,
},
["Fuerza jurásica"] = {
256849,
256850,
},
["Caída rodando"] = {
256852,
},
["Tablero de guerra neutral"] = {
256856,
},
["Marcar a Jo'chenga para que aparezca"] = {
256858,
},
["Animar gólem"] = {
256859,
256860,
},
["Jo'chenga aparece sobre Hir'eek"] = {
256861,
},
["Llamada de Keula"] = {
256862,
},
["Caída segura de vehículo"] = {
256863,
},
["Tiro presto"] = {
256864,
},
["Descarga ruinosa"] = {
256865,
256952,
260696,
260700,
265877,
273150,
277394,
280206,
339120,
386096,
},
["Emboscada de hierro"] = {
256866,
257270,
},
["Peso pesado"] = {
256867,
273681,
381885,
},
["Salva ruinosa"] = {
256871,
265876,
},
["Maldición de alma"] = {
256874,
},
["Astilla de hueso"] = {
256880,
266035,
},
["Refugiado agazapado"] = {
256883,
},
["Señal rúnica"] = {
256885,
256887,
264104,
264105,
354926,
354927,
354928,
357046,
},
["Pergamino de los perdidos"] = {
256886,
},
["Comilona"] = {
256888,
273717,
417308,
1217217,
},
["Invocar alma hambrienta"] = {
256891,
},
["Alma hambrienta"] = {
256894,
},
["Mandíbulas apresadoras"] = {
256897,
256928,
},
["Invocar a la vigilamuertes Chala"] = {
256898,
},
["Sostener casco"] = {
256902,
257943,
},
["¡A por ellos!"] = {
256903,
256910,
256961,
259593,
297465,
459920,
461409,
1239678,
1253137,
1253138,
1295669,
},
["Lanzar cajones"] = {
256911,
256967,
},
["Hoja con púas"] = {
256913,
256914,
},
["Tiburón martillo"] = {
256918,
},
["Hoja rúnica"] = {
256921,
256922,
},
["Tiburón Denteserra"] = {
256923,
},
["Invocar Canespina"] = {
256930,
},
["Invocar al jefe Tak"] = {
256933,
},
["El jefe Tak está cerca"] = {
256934,
},
["Invocar guardazarza"] = {
256936,
},
["Crolusco liberado"] = {
256943,
},
["Vídeo de introducción del Panteón"] = {
256945,
},
["Inicio de disolver jefe del Vacío"] = {
256946,
},
["Falla espacial"] = {
256948,
257034,
257040,
1247312,
1297867,
},
["Toque putrefacto"] = {
256951,
265881,
318312,
339046,
},
["Llamaceniza"] = {
256953,
256955,
257016,
},
["Caparazón hermético"] = {
256957,
257069,
},
["Descomposición putrefacta"] = {
256959,
256960,
258722,
258724,
258725,
258726,
368700,
392758,
392760,
},
["Tromba espinosa"] = {
256962,
256964,
256965,
265760,
265761,
},
["Pergamino de refrigeración"] = {
256966,
},
["Pergamino de aceleración"] = {
256968,
},
["Muere el maestro de bestias"] = {
256972,
},
["Muere la bestia"] = {
256974,
},
["Llevando alma contenida"] = {
256975,
},
["Disparo de pólvora"] = {
256979,
274830,
},
["Pisotón aterrorizado"] = {
256981,
256983,
256991,
256992,
256995,
256996,
262606,
},
["Recolectar cargamento"] = {
256985,
},
["Alma restaurada"] = {
256987,
},
["Aterrizaje de carga de salto"] = {
256989,
},
["Disparo de racimo"] = {
256990,
256993,
256994,
258352,
258381,
347366,
347367,
347371,
347373,
347375,
348246,
348247,
348317,
348318,
348322,
348323,
348324,
348325,
348327,
348328,
348329,
348331,
},
["Alma sollozante"] = {
257010,
265878,
},
["Púa astillada"] = {
257015,
257017,
257020,
265757,
265758,
265759,
},
["Inicio de la isla"] = {
257025,
},
["Prendemechas"] = {
257028,
257033,
258634,
259273,
271839,
271840,
},
["Pavor persistente"] = {
257030,
265882,
1251813,
},
["Llamada terrorífica"] = {
257032,
},
["Sacar estómago"] = {
257035,
},
["Carga sollozante"] = {
257037,
257038,
},
["Vínculo feral"] = {
257042,
257043,
},
["Lluvia de descomposición"] = {
257046,
257047,
257051,
257060,
257061,
},
["Furia picoteadora"] = {
257054,
},
["Suelo putrefacto"] = {
257065,
},
["¡Zarpamos!"] = {
257067,
},
["Armamento"] = {
257068,
262327,
263052,
263053,
},
["Dominar al débil"] = {
257070,
257072,
},
["Invocar goliat punzante"] = {
257085,
},
["Hedor vil"] = {
257090,
257094,
},
["Sandalias de lino espuma de marea"] = {
257095,
},
["Mitones de lino espuma de marea"] = {
257096,
},
["Caperuza de lino espuma de marea"] = {
257097,
},
["Pantalones de lino espuma de marea"] = {
257099,
},
["Bofetada rajadora"] = {
257100,
},
["Bufas de lino espuma de marea"] = {
257101,
},
["Cinturón de lino espuma de marea"] = {
257102,
},
["Brazales de lino espuma de marea"] = {
257103,
},
["Toga de lino espuma de marea"] = {
257104,
},
["Capa de lino espuma de marea"] = {
257107,
},
["Capa de mar profundo bordada"] = {
257114,
257115,
257116,
},
["Los sietes de la suerte"] = {
257117,
},
["Guantes de mar profundo bordados"] = {
257118,
},
["Guantes de mar profundo imbuidos"] = {
257120,
},
["Guantes de mar profundo blasonados"] = {
257121,
},
["Calzones de mar profundo bordados"] = {
257122,
},
["Calzones de mar profundo imbuidos"] = {
257123,
},
["Calzones de mar profundo blasonados"] = {
257124,
},
["Bolsa de mar profundo"] = {
257125,
257126,
257127,
},
["Bolsa de mar profundo bordada"] = {
257128,
257129,
257130,
},
["Bandera de batalla: Espíritu de libertad"] = {
257131,
257132,
257133,
274827,
},
["Bandera de batalla: Defensa de falange"] = {
257134,
257135,
257136,
274836,
},
["Bandera de batalla: Formación veloz"] = {
257137,
257138,
257139,
},
["Aguja - Herramienta (REQUIERE NOMBRE)"] = {
257140,
},
["Mascota - Globo aerostático (REQUIERE NOMBRE)"] = {
257141,
},
["El mojo"] = {
257142,
},
["Agarre terráneo"] = {
257143,
275821,
387657,
},
["Recolectar cuero"] = {
257146,
257147,
257148,
},
["Reunir escamas"] = {
257149,
257150,
257151,
},
["Reunir huesos"] = {
257152,
257153,
257154,
},
["Técnica de desuello: recoger cuero (Rango 1)"] = {
257155,
},
["Técnica de desuello: recoger cuero (Rango 2)"] = {
257158,
},
["Técnica de desuello: recoger cuero (Rango 3)"] = {
257159,
},
["Técnica de desuello: recoger hueso (Rango 1)"] = {
257162,
},
["Técnica de desuello: recoger hueso (Rango 2)"] = {
257163,
},
["Técnica de desuello: recoger hueso (Rango 3)"] = {
257164,
},
["Técnica de desuello: recoger escama (Rango 1)"] = {
257165,
},
["Técnica de desuello: recoger escama (Rango 2)"] = {
257166,
},
["Técnica de desuello: recoger escama (Rango 3)"] = {
257167,
},
["Tajo maldito"] = {
257168,
},
["Tempestad salvaje"] = {
257170,
275775,
},
["La montura está muerta"] = {
257180,
},
["Invocar guardián leñador"] = {
257194,
257198,
281891,
281892,
},
["Bomba de núcleo de lava"] = {
257199,
257201,
257202,
257211,
},
["Disfraz de caballo sucio"] = {
257204,
257205,
},
["Cremación Sagrada"] = {
257206,
},
["Invocar a Caramba"] = {
257207,
},
["Barra de energía de Khaz'goroth"] = {
257213,
},
["Forja de titán"] = {
257214,
258408,
258419,
258420,
258422,
258423,
258424,
258425,
258431,
258432,
258433,
258434,
258435,
258436,
},
["Forjado por el titán"] = {
257215,
},
["Ahuyentando"] = {
257217,
1219657,
1262675,
},
["Carga en picado"] = {
257221,
257222,
257224,
266988,
266989,
},
["Colmillos dentados"] = {
257223,
},
["Garra espinada"] = {
257225,
264140,
277395,
},
["Zeecha ha muerto"] = {
257227,
257245,
},
["Deflagración espinosa"] = {
257228,
},
["Mandar a pique"] = {
257229,
257230,
},
["Llamas en erupción"] = {
257236,
257239,
257485,
381476,
},
["Bola de Fuego de Norgannon"] = {
257241,
},
["Descarga de Escarcha de Norgannon"] = {
257242,
},
["Misil Arcano de Norgannon"] = {
257243,
},
["Talanji huyendo"] = {
257248,
257249,
},
["Piel de zarza"] = {
257250,
257251,
},
["Los verdaderos trols de sangre"] = {
257255,
},
["Invocar leñador"] = {
257259,
257261,
284732,
},
["Sable Vientoveloz"] = {
257267,
257268,
257269,
257278,
257293,
257454,
413139,
413140,
413143,
413145,
413146,
413147,
413149,
},
["Rugido terrorífico"] = {
257275,
325549,
1305775,
},
["Susurros misteriosos"] = {
257290,
},
["Alimentar papagayo"] = {
257294,
},
["Ira torturada"] = {
257296,
},
["Moldear espinas"] = {
257297,
272285,
},
["Ascua de ira"] = {
257298,
257299,
257300,
},
["Metralla llameante"] = {
257308,
464392,
},
["Bomba de pólvora negra"] = {
257314,
257315,
},
["¡Alto, arrr!"] = {
257316,
},
["Agarre de Zardrax"] = {
257319,
},
["Los Dazar'ai completado"] = {
257323,
},
["Choque sangriento"] = {
257326,
},
["Esencia despierta"] = {
257327,
},
["Guarda de almas"] = {
257328,
274458,
274459,
314797,
},
["Te avisé"] = {
257329,
257331,
257335,
262038,
305442,
305443,
},
["Pinza electrificante"] = {
257333,
257337,
267551,
275102,
},
["Ciervo comiendo"] = {
257341,
},
["Golpe intrépido"] = {
257345,
},
["Ráfaga de espinas"] = {
257351,
425181,
},
["Inmundicia de alma"] = {
257359,
},
["none"] = {
257368,
},
["Salva de inmundicia de alma"] = {
257385,
},
["Cerrado"] = {
257386,
355276,
355277,
355278,
},
["Estado de sujetar arco"] = {
257389,
},
["Podredumbre terrenal"] = {
257390,
257393,
277649,
277650,
},
["Machaque penetrante"] = {
257396,
},
["Cólera del gólem"] = {
257400,
257401,
},
["Dados trucados: ¡Toda la tripulación!"] = {
257402,
},
["Desaparición de gancho"] = {
257406,
257439,
},
["Revés brutal"] = {
257412,
257426,
},
["Llamas de mochila cohete"] = {
257416,
448491,
1219172,
},
["Jabalina espinosa"] = {
257429,
},
["¡Tripulación a mí!"] = {
257435,
278552,
278555,
278568,
1239350,
1239859,
},
["En manos de los malditos"] = {
257438,
323827,
},
["Sethrak - Vigilando"] = {
257441,
},
["Venganza de Ateena"] = {
257443,
257445,
},
["Abrazo verde"] = {
257444,
360995,
361195,
370115,
373514,
396557,
409895,
1242513,
1242514,
},
["Venganza de Jocasta"] = {
257447,
257449,
},
["Enganche"] = {
257452,
257459,
321768,
},
["Tótem de hidrofracturación"] = {
257455,
257480,
257481,
258475,
268204,
268206,
},
["Pterrordáctilo liberado"] = {
257456,
},
["Lanzar raspas"] = {
257457,
},
["Dados trucados: Buque de guerra"] = {
257458,
},
["Escombros ígneos"] = {
257460,
347935,
},
["Ataque rápido"] = {
257462,
},
["Sethrak - Preparado para el combate, Jefe"] = {
257463,
},
["Invocar cría de pterrordáctilo"] = {
257466,
276078,
},
["Mirada del alma"] = {
257467,
257468,
257489,
},
["Potenciando gema"] = {
257469,
257486,
257487,
},
["Caparazón taraceado"] = {
257477,
},
["Arrojando lanza cargada"] = {
257490,
257492,
257493,
},
["Vestigio Aguacortada"] = {
257491,
257494,
},
["Barrera de burbujas"] = {
257496,
},
["Guardián de los Bosques"] = {
257499,
1217474,
1217484,
},
["Gran aullido"] = {
257502,
},
["Liberar cría de Rakjan"] = {
257509,
266203,
},
["Subyugación de clamacielos"] = {
257512,
},
["Encontrar todos los montones"] = {
257513,
},
["Huesos inquietos"] = {
257515,
},
["Golpe podrido"] = {
257518,
257519,
},
["Conejo comiendo"] = {
257529,
},
["Punición divina de Norgannon"] = {
257532,
},
["Cólera de Norgannon"] = {
257533,
},
["Descarga de las Sombras de Norgannon"] = {
257534,
},
["Trampa de jabaespín"] = {
257539,
},
["Corte dentado"] = {
257543,
257544,
269169,
293089,
},
["Invocar a sucesor de Rakjan"] = {
257547,
},
["Aullido sepulcral"] = {
257548,
358635,
},
["Azote rocoso"] = {
257549,
},
["Golpe terráneo"] = {
257552,
352671,
420125,
},
["Piedra giratoria"] = {
257553,
},
["Invocar prole naranja"] = {
257557,
},
["Invocar prole negra"] = {
257560,
},
["Invocar prole marrón"] = {
257562,
},
["Aura cosmética"] = {
257568,
303973,
},
["Muerte de esqueleto"] = {
257569,
257573,
257574,
257576,
},
["Añade a todos los jugadores en 300 m a la lista clave (vivos o muertos)"] = {
257581,
},
["Mirada enfurecida"] = {
257582,
271526,
},
["Huida de Argus"] = {
257586,
},
["La decisión del Triunvirato"] = {
257587,
},
["Visión de Brisaveloz"] = {
257589,
},
["Animación terránea"] = {
257590,
257592,
},
["Obsequio de la corona"] = {
257591,
},
["Llamar a terracundo"] = {
257593,
},
["Engendro terracundo"] = {
257595,
},
["Infusión de azerita"] = {
257596,
257597,
271698,
275806,
275807,
275808,
275812,
275813,
275814,
275817,
275818,
275819,
276102,
276104,
276105,
},
["Pterrordáctilo rescatado"] = {
257599,
},
["Loro peculiar de Perculia"] = {
257603,
},
["Carro de Chaud"] = {
257604,
},
["Invocación de Argus"] = {
257605,
},
["Abandonando Argus"] = {
257606,
},
["Expulsión mortificadora"] = {
257610,
257611,
257613,
257614,
257643,
},
["Disparos trucados"] = {
257621,
257622,
1220290,
1220309,
1220353,
1220370,
1220375,
1222788,
1225925,
1225935,
1226288,
},
["Médico brujo consultado"] = {
257623,
},
["Colisión terránea"] = {
257629,
},
["Escape de polvo"] = {
257640,
},
["Marcar invocaciones: Finalizar bombardeo de Rakjan"] = {
257646,
},
["Gancho salvaje"] = {
257647,
},
["Soltar el grog"] = {
257648,
257699,
},
["Ira en ebullición"] = {
257649,
257650,
283206,
283207,
283208,
377384,
},
["Humo asfixiante"] = {
257651,
},
["Ira anclada"] = {
257659,
257660,
257661,
},
["Invocar vehículo de Rakjan el Indemne"] = {
257668,
},
["WAMartillo 01 rompible"] = {
257669,
257888,
258240,
260439,
390427,
},
["Furia de G'huun"] = {
257670,
},
["Energía vital"] = {
257673,
},
["Aparición de mocos"] = {
257681,
},
["Marcar aparición de moco"] = {
257682,
},
["Máscara tiki"] = {
257685,
277065,
},
["Ver emoción de miedo de Venrik"] = {
257686,
},
["Emoción de miedo de Venrik"] = {
257687,
},
["Llamarada tiki"] = {
257689,
257692,
258421,
279247,
279249,
},
["IconA"] = {
257695,
},
["IconB"] = {
257696,
},
["IconC"] = {
257697,
},
["Jarra de grog cáustico soltada"] = {
257698,
},
["Teletransporte a Atal'Dazar"] = {
257700,
275277,
293667,
},
["Teletransporte a Fuerte Libre"] = {
257701,
},
["Páginas de una tesis sobre los colmillos de jabalí"] = {
257706,
},
["Salpicadura cáustica de grog"] = {
257708,
},
["Sierra ceremonial"] = {
257715,
},
["Tomo vincularrunas antiguo"] = {
257716,
},
["Hoz destripadora"] = {
257717,
},
["Hoja serrada de los Drust"] = {
257718,
},
["Fetiche ritual"] = {
257719,
},
["Vasija de Akun'Jar"] = {
257720,
},
["Urna de pasaje"] = {
257721,
},
["Ídolo de Rezan"] = {
257722,
},
["Caperuza de gran boticario"] = {
257723,
},
["Máscara vudú de Bwonsamdi"] = {
257724,
},
["Cruzar el velo"] = {
257731,
354841,
},
["Bramido devastador"] = {
257732,
},
["Reserva privada de Raoul"] = {
257734,
},
["Bajo la mesa"] = {
257735,
},
["Borrasca atronadora"] = {
257736,
257737,
},
["Ira ciega"] = {
257739,
257741,
343371,
343372,
420525,
420531,
420604,
422139,
455549,
455551,
455555,
},
["Disparo de agarre"] = {
257745,
257746,
261222,
261233,
},
["Cámara SELFI prestada"] = {
257750,
262333,
},
["Diplomacia: Amani"] = {
257758,
},
["Vial de mojo salvaje"] = {
257770,
},
["Hombre de mimbre inactivo"] = {
257771,
},
["Paso de peste"] = {
257774,
257775,
},
["Chafarote entorpecedor"] = {
257777,
},
["Golpe de ánima"] = {
257778,
257781,
},
["Diplomacia: Furiarena"] = {
257779,
},
["Afeándose"] = {
257780,
},
["Mojo de golpe de ánima"] = {
257782,
},
["Dagas deslumbrantes"] = {
257785,
263019,
263020,
265503,
},
["Fase personal de arena de Fuerte Libre"] = {
257786,
},
["Viaje en barcaza"] = {
257788,
257789,
},
["Miedo aullante"] = {
257791,
422959,
449455,
},
["Visual de portal desactivado"] = {
257792,
},
["Viaje en barcaza, invocar trol"] = {
257794,
},
["Brebaje vampírico"] = {
257798,
},
["Atavío de Aguacortada"] = {
257800,
},
["Mandíbula venenosa"] = {
257804,
257805,
},
["Azshara"] = {
257809,
},
["Preparando barcaza"] = {
257811,
},
["Bajo un estandarte"] = {
257821,
},
["[DNT] Summon Ungo"] = {
257822,
},
["Grito motivador"] = {
257827,
273633,
},
["Grasiento"] = {
257829,
257950,
},
["Círculo del botín: introducción ronda 1"] = {
257830,
282337,
282338,
282339,
282340,
282341,
282342,
},
["¡Chillido!"] = {
257832,
},
["Desatando"] = {
257837,
413109,
},
["[DNT] Summon Iri"] = {
257839,
},
["[DNT] Summon Kor"] = {
257845,
},
["Círculo del botín: introducción ronda 2"] = {
257850,
},
["Fingir muerte permanente (Kit de animaciones de sueño + aturdimiento) (sin movimiento)"] = {
257852,
359877,
},
["Canalización de bruja"] = {
257853,
262055,
266050,
},
["Fase de barcaza"] = {
257873,
},
["Enfurecer esqueletos"] = {
257874,
},
["¡Sucio, malvado y asqueroso ladrón de caramelos!"] = {
257875,
},
["Círculo del botín: introducción ronda 4"] = {
257876,
},
["Estocada valiente"] = {
257878,
},
["Ruptura de agua"] = {
257882,
257883,
257884,
395167,
395168,
395169,
},
["Charco de salmuera"] = {
257886,
279959,
},
["Invocar grifo de escape"] = {
257897,
},
["Motivación dolorosa"] = {
257899,
},
["Rebote de caparazón"] = {
257900,
257901,
257902,
257904,
257905,
257906,
},
["Poner trampa"] = {
257903,
},
["Hoja aceitada"] = {
257908,
1214712,
},
["Espíritu de la madre"] = {
257912,
},
["Destruir efigie"] = {
257913,
1257871,
1257903,
},
["Coger cerdo"] = {
257915,
257917,
},
["Defensa audaz"] = {
257916,
},
["Urna de voces"] = {
257918,
277739,
277740,
},
["Antorcha vil"] = {
257920,
257921,
},
["WAPurificación 01 rompible"] = {
257925,
314020,
},
["Miedo de Sargeras"] = {
257931,
258739,
},
["Dados de Harlan: Susurro de jefe 01"] = {
257934,
},
["Dados de Harlan: Susurro de jefe 02"] = {
257935,
},
["Llamada de la matriarca"] = {
257936,
257951,
261467,
261475,
},
["Dados de Harlan: Susurro de jefe 03"] = {
257937,
},
["Dados de Harlan: Susurro de jefe 04"] = {
257940,
},
["Emoción de la caza"] = {
257944,
257946,
312365,
1265051,
},
["Efecto fatuo"] = {
257948,
},
["Atracador vil flotante"] = {
257955,
},
["Máscara tiki (Zandalari)"] = {
257957,
258061,
},
["Cadenas de Sargeras"] = {
257961,
},
["Sentencia de Sargeras"] = {
257966,
257987,
258088,
},
["Death Titan Floating in Space Visual"] = {
257967,
},
["Salpicador de sangre"] = {
257975,
},
["Hidratación"] = {
257982,
294203,
365873,
},
["Frustrando"] = {
257988,
},
["Crear objeto de tela"] = {
257992,
},
["Crear objeto de cuero"] = {
257993,
},
["Crear objeto de malla"] = {
257994,
},
["Crear objeto de placas"] = {
257995,
},
["Neblina zuvembi"] = {
257998,
259060,
},
["Teletransporte al Portal de La Fuente del Sol"] = {
257999,
},
["Vínculos destrozados"] = {
258000,
},
["Buscar charcos"] = {
258002,
},
["Charco sanguino"] = {
258003,
258004,
294667,
294669,
1301052,
},
["Atenuación de furia"] = {
258006,
258069,
},
["Módulo de apocalipsis"] = {
258007,
258206,
258207,
},
["Audio de elevador"] = {
258008,
},
["Dragando las profundidades"] = {
258009,
258010,
258011,
},
["Viaje en barcaza, invocar trol esquelético"] = {
258019,
},
["Machacavil forjado por la Luz"] = {
258022,
},
["La colmena de alabilis se rompe"] = {
258023,
},
["Castigo colectivo"] = {
258026,
258027,
258782,
258783,
},
["Prueba de Doug - Resaturar aura"] = {
258028,
},
["Zona de apocalipsis"] = {
258030,
258034,
258035,
},
["Puntos de susurro de IA 0 en objetivo"] = {
258031,
314967,
},
["Pulso apocalíptico"] = {
258037,
258038,
},
["Guadaña mortal"] = {
258039,
},
["Esencia titánica"] = {
258040,
},
["Alma rebosante"] = {
258043,
},
["Viaje en barcaza, invocar jinete de murciélagos"] = {
258049,
},
["Embellecido"] = {
258053,
},
["Remolino marino"] = {
258054,
},
["Marcar agro de anguila"] = {
258056,
},
["Pezuña Trueno de Monte Alto"] = {
258060,
},
["Fetiche de mojo de Hanzabu"] = {
258062,
},
["Un tributo a la muerte"] = {
258063,
},
["Viaje en barcaza, invocar a Talanji"] = {
258064,
},
["Furia de Talanji"] = {
258066,
},
["Mordedura irritante"] = {
258075,
260016,
},
["Haz de efigie"] = {
258077,
},
["Rugido escalofriante"] = {
258078,
259854,
448449,
448452,
},
["Dentellada enorme"] = {
258079,
326909,
},
["Garras gélidas"] = {
258082,
},
["Conversación: Sanado"] = {
258091,
},
["Mojo de fuego"] = {
258092,
},
["Aliento de Vol'jamba"] = {
258094,
},
["Ojos de Vol'jamba"] = {
258097,
258799,
},
["Resguardo de sanación"] = {
258100,
258101,
258102,
},
["Espiral de muerte"] = {
258103,
473519,
1215787,
1215790,
1215793,
1215810,
1215881,
1215884,
1215889,
1216453,
1216474,
1216745,
1216748,
1223240,
},
["Ojo de Vol'jamba"] = {
258105,
258106,
258109,
},
["Vaina vacía"] = {
258122,
},
["Alerta de detonación"] = {
258123,
},
["Evento de repeler efigie"] = {
258127,
},
["8FX Fogata (con sonido)"] = {
258131,
},
["Ataque de azotadores"] = {
258132,
},
["Paso oscuro"] = {
258133,
389424,
391642,
420886,
1286169,
1286173,
},
["Chafarote improvisado"] = {
258134,
},
["Agarre drenador"] = {
258136,
258137,
258140,
},
["Descarga de agua de mar"] = {
258142,
},
["Mordedura hiriente"] = {
258147,
},
["Explosión de sal"] = {
258150,
271046,
},
["Cúpula de agua"] = {
258153,
},
["¡Taz'dingo!"] = {
258154,
265319,
},
["Ataque aterrador"] = {
258162,
},
["Conversación: Carro preparado"] = {
258163,
},
["Terremoto de arena"] = {
258169,
258170,
258171,
258173,
258174,
},
["Nova de arena"] = {
258175,
258178,
258196,
258211,
},
["Hachazo doble"] = {
258183,
258184,
265323,
265324,
265332,
265341,
},
["Activar hechizo"] = {
258185,
},
["Acuchillamiento machacante"] = {
258186,
},
["Fractura de la tierra"] = {
258188,
},
["Furia del fénix"] = {
258189,
258191,
260427,
},
["Gorro de Marea de Hierro"] = {
258192,
},
["Genérico - Creador de demonio sanación completa"] = {
258193,
},
["Púas empaladoras"] = {
258200,
258201,
258204,
277415,
351621,
449038,
449040,
449045,
449047,
449049,
449050,
449051,
449061,
449062,
449064,
449065,
},
["Mina terrestre"] = {
258210,
305083,
},
["Saltar hacia Hir'eek"] = {
258213,
258217,
259111,
},
["Conversación de Zalamar 01"] = {
258214,
},
["Lanzar savia"] = {
258223,
},
["Lanzar mina"] = {
258224,
258305,
472633,
},
["Resguardo de la cima"] = {
258225,
},
["Guante pesado"] = {
258230,
},
["Dardo de púas somnífero"] = {
258235,
258236,
259226,
261567,
},
["Carga de piedra"] = {
258237,
},
["Conversación de Zalamar 02"] = {
258238,
},
["¡Aquí, perrito!"] = {
258242,
259592,
},
["Conversación de Zalamar 03"] = {
258244,
},
["Subyugar guardián máculo"] = {
258246,
},
["Posado"] = {
258247,
466036,
},
["Lanzamiento de la IA - Dar arma: Espadas"] = {
258248,
},
["Lanzamiento de la IA - Dar casco"] = {
258251,
},
["Lanzamiento de la IA - Dar estandarte"] = {
258253,
},
["Amo de llaves"] = {
258254,
},
["Ráfaga de corrupción vil"] = {
258255,
},
["Bomba de púas"] = {
258257,
258258,
260148,
260149,
},
["Nisha está cerca"] = {
258265,
309504,
},
["Tiene espadas"] = {
258271,
},
["Calabaza"] = {
258273,
258292,
},
["Tiene bastón"] = {
258275,
},
["Has Kris"] = {
258276,
},
["Tiene yelmo"] = {
258277,
},
["Repelente de púas viscoso"] = {
258278,
},
["Tiene estandarte"] = {
258279,
},
["Invocar a la pequeña Tika"] = {
258280,
274202,
},
["Guardiana Nisha - Casco"] = {
258281,
},
["Mantener invocación - Pequeña Tika"] = {
258282,
},
["Marcar raptor peque - Misión completada"] = {
258283,
},
["Guardiana Nisha - Estandarte"] = {
258284,
},
["Lanzamiento de la IA - Dar Arma: Bastón"] = {
258287,
},
["Lanzamiento de la IA - Dar Arma: Escudo"] = {
258289,
},
["EN LA CARA NO"] = {
258295,
258296,
259375,
272143,
},
["Llamar a águila pescadora"] = {
258299,
},
["Haciéndose el difícil"] = {
258301,
258330,
258331,
258332,
},
["Desaparición de Tika"] = {
258302,
},
["Indicaciones de Natal'hakata"] = {
258308,
},
["Invocar a Salton"] = {
258312,
},
["Esposar"] = {
258313,
},
["Teletransporte a gesta"] = {
258315,
304327,
},
["Aferrarse a brazo"] = {
258316,
},
["Escudo de disturbios"] = {
258317,
},
["Aferrarse a pierna"] = {
258320,
},
["Hoja inmunda"] = {
258321,
},
["Vapores enfurecedores"] = {
258329,
},
["Llavero de Fuerte Libre"] = {
258333,
},
["Abandonar - Eliminar rastreo de misiones"] = {
258335,
},
["Barril de impacto"] = {
258337,
258338,
258874,
258875,
258878,
},
["Bola de nieve helada"] = {
258342,
},
["Sueño de gorila al aparecer"] = {
258343,
},
["Teletransporte a ubicación de escena final"] = {
258348,
},
["Desaparición de teletransporte"] = {
258351,
},
["Conversación de final de pelea"] = {
258353,
},
["Montón de chatarra"] = {
258365,
},
["Agarre del Aniquilador"] = {
258373,
258375,
},
["Selección de objetivo de Disparos trucados y Disparo de puntería"] = {
258374,
},
["Selección de objetivo de Disparos trucados y Fuego rápido"] = {
258376,
},
["Rakera avistada"] = {
258380,
},
["Conversación: Rakera avistada"] = {
258382,
},
["Defensas resistentes"] = {
258387,
},
["Estado de fotógrafo"] = {
258389,
258395,
258396,
},
["Supervisor del aserradero"] = {
258391,
},
["Restos de armadura"] = {
258393,
258397,
261713,
},
["Viaje en barcaza, invocar tiranosaurio"] = {
258400,
},
["Tromba de sangre"] = {
258401,
258405,
323064,
323067,
323068,
323108,
323111,
323118,
323156,
323485,
},
["Aura de hombre de mimbre"] = {
258402,
},
["Serrando"] = {
258409,
},
["Llave de primordium"] = {
258417,
},
["Invocar murciélago trol de sangre"] = {
258426,
},
["Conexión de arco iris"] = {
258428,
},
["Hacha del leñador"] = {
258430,
259001,
289744,
290150,
},
["Viaje en barcaza, invocar bruja de sangre Cazex"] = {
258439,
},
["Invocar tiranosaurio final"] = {
258440,
258460,
},
["Refuerzos de misión"] = {
258444,
258445,
399651,
},
["Cancelar aura de exclusión de fase de escolta"] = {
258450,
},
["Decirle a Joan que inicie la escolta"] = {
258451,
},
["Petrificado recientemente"] = {
258453,
},
["Producción de tropas"] = {
258456,
},
["Actualizar cambio de fase - 25 s de retraso"] = {
258459,
},
["Akunda liberado"] = {
258462,
281152,
},
["Cola para Paseo en el tiempo: Ulduar"] = {
258464,
},
["Extremidad incorpórea"] = {
258465,
258466,
},
["Isla"] = {
258467,
},
["Recordar"] = {
258470,
258471,
367551,
1281915,
},
["Conversación: Rakera recuerda"] = {
258476,
},
["Los Baldíos del Norte"] = {
258477,
},
["Vallefresno"] = {
258479,
258553,
},
["Someter elementos"] = {
258480,
},
["Sierra Espolón"] = {
258481,
258555,
},
["Los Baldíos del Sur"] = {
258482,
258557,
},
["Desolace"] = {
258483,
258558,
},
["Las Mil Agujas"] = {
258484,
258559,
},
["Feralas"] = {
258485,
258560,
},
["Marjal Revolcafango"] = {
258486,
258561,
},
["Tanaris"] = {
258487,
258562,
},
["Frondavil"] = {
258488,
258563,
1288386,
},
["Cuna del Invierno"] = {
258489,
258564,
},
["Cráter de Un'Goro"] = {
258490,
258565,
},
["Silithus"] = {
258491,
258566,
},
["Bosque de Argénteos"] = {
258492,
},
["Tierras Fantasma"] = {
258493,
},
["Laderas de Trabalomas"] = {
258495,
},
["Tierras Altas de Arathi"] = {
258497,
258567,
},
["Norte de la Vega de Tuercespina"] = {
258498,
258568,
},
["Tierras del Interior"] = {
258499,
258569,
},
["El Cabo de Tuercespina"] = {
258500,
258570,
},
["Tierras de la Peste del Oeste"] = {
258501,
258571,
},
["Pantano de las Penas"] = {
258502,
258572,
},
["Tierras Inhóspitas"] = {
258503,
258573,
},
["La Garganta de Fuego"] = {
258504,
258574,
},
["Las Tierras Devastadas"] = {
258505,
258575,
},
["Las Estepas Ardientes"] = {
258508,
258576,
},
["Tierras de la Peste del Este"] = {
258509,
258577,
},
["Península del Fuego Infernal"] = {
258510,
258578,
},
["Marisma de Zangar"] = {
258511,
258579,
},
["Bosque de Terokkar"] = {
258512,
258580,
},
["Nagrand"] = {
258513,
258541,
258581,
258608,
455237,
},
["Montañas Filospada"] = {
258514,
258582,
},
["Valle Sombraluna"] = {
258516,
258584,
258604,
455234,
},
["Cementerio de Dragones"] = {
258519,
258587,
},
["Colinas Pardas"] = {
258520,
258588,
455238,
},
["Zul'Drak"] = {
258521,
258589,
},
["Monte Hyjal"] = {
258526,
258593,
455229,
},
["Vashj'ir"] = {
258527,
258594,
},
["Infralar"] = {
258528,
258595,
},
["Uldum"] = {
258529,
258596,
455232,
},
["Tierras Altas Crepusculares"] = {
258530,
258597,
300078,
300079,
455233,
1219112,
},
["Bosque de Jade"] = {
258531,
258598,
450734,
},
["Valle de los Cuatro Vientos"] = {
258532,
258599,
},
["Espesura Krasarang"] = {
258533,
258600,
},
["Cima Kun-Lai"] = {
258534,
258601,
451776,
},
["Estepas de Tong Long"] = {
258535,
258602,
},
["Desierto del Pavor"] = {
258536,
258603,
},
["Cresta Fuego Glacial"] = {
258537,
},
["Gorgrond"] = {
258538,
258605,
455236,
},
["Talador"] = {
258539,
258606,
},
["Cumbres de Arak"] = {
258540,
258607,
},
["Deflagración necrótica"] = {
258543,
315907,
},
["Conversación: Plan de Jakra'zet"] = {
258546,
},
["Costa Oscura"] = {
258548,
285803,
285804,
285805,
288172,
288174,
290266,
290268,
},
["Páramos de Poniente"] = {
258549,
},
["Loch Modan"] = {
258550,
},
["Isla Bruma de Sangre"] = {
258551,
},
["Montañas Crestagrana"] = {
258552,
},
["Bosque del Ocaso"] = {
258554,
1263003,
},
["Los Humedales"] = {
258556,
},
["Campana de reclutamiento"] = {
258609,
},
["Crédito de muerte colocado"] = {
258613,
},
["Canal de magia"] = {
258616,
},
["Temblor resonante"] = {
258622,
258628,
471894,
1213143,
},
["Conversación de introducción de prisionero"] = {
258623,
},
["Conversación de escena final de prisionero"] = {
258624,
},
["Réplica resonante"] = {
258627,
},
["Pulir"] = {
258630,
},
["Danza glacial"] = {
258636,
258637,
},
["Mareagua imbuida"] = {
258638,
},
["Trampa de cloaca"] = {
258639,
},
["Sobrecarga de reacciones"] = {
258643,
},
["Ubersanación"] = {
258644,
},
["Rubelita - Bonus de experiencia +5%"] = {
258645,
},
["Liberar saurolisco"] = {
258655,
},
["Talando"] = {
258657,
},
["Anilla de escalada"] = {
258668,
258669,
259768,
},
["Alteración de espíritus"] = {
258689,
259075,
259228,
},
["Cortando carne"] = {
258691,
},
["Restablecer marca"] = {
258694,
258708,
259789,
261929,
266062,
266138,
280243,
319442,
},
["Hielo vigorizante"] = {
258697,
},
["Oro corrupto"] = {
258703,
258709,
277072,
},
["Fluir espiritual"] = {
258712,
},
["Rescatando a Arañazos"] = {
258717,
},
["¡Arañado!"] = {
258718,
},
["Joya gigante - Cosmética"] = {
258720,
},
["Fetiche de cerdo colgante"] = {
258721,
},
["Charco grotesco"] = {
258723,
},
["Producción de vehículos"] = {
258728,
},
["Filtro de fondo"] = {
258730,
},
["Poder de Sargeras"] = {
258731,
},
["Silbato militar"] = {
258737,
261734,
},
["Vendado"] = {
258742,
},
["Filtro de las Tierras de Fuego"] = {
258749,
258820,
},
["Filtro de la Agonía de Escarcha"] = {
258750,
258818,
},
["Filtro de sha"] = {
258751,
258819,
},
["Filtro Crepuscular"] = {
258752,
258815,
},
["Preparar desarmado"] = {
258753,
331507,
331508,
1224866,
1231907,
},
["Lanzar remo"] = {
258757,
},
["Invocar a Baine"] = {
258763,
258764,
285361,
},
["Gema de caja fuerte - Haz azul"] = {
258765,
},
["Gema de caja fuerte - Haz verde"] = {
258766,
},
["Gema de caja fuerte - Haz rojo"] = {
258767,
},
["Tajo seccionador"] = {
258768,
},
["Esmeralda destrozada"] = {
258774,
},
["Zafiro destrozado"] = {
258775,
},
["Chorro marino"] = {
258777,
258778,
258779,
},
["Primeros 3 santuarios completados - Samuel JR"] = {
258784,
},
["Impacto de palomitas de maíz"] = {
258786,
},
["Atuendo de leñador"] = {
258788,
259335,
259337,
259338,
},
["Invocar a Taelia"] = {
258789,
268414,
268418,
269760,
271253,
272200,
363882,
363883,
363889,
363892,
},
["Invocar a Pike"] = {
258790,
264664,
264784,
283298,
},
["Bloque de hielo regenerativo"] = {
258794,
},
["Lucemosca"] = {
258796,
258797,
},
["Diseño: Enfoque de Martijoya"] = {
258800,
},
["Explosión ectoplásmica"] = {
258802,
},
["Filtro de Argus"] = {
258803,
258811,
258817,
},
["Niebla de vudú"] = {
258806,
},
["Caldera burbujeante"] = {
258807,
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
["¡La tienes!"] = {
258812,
},
["Filo de aniquilación"] = {
258832,
258833,
258834,
258835,
328878,
328880,
328899,
328971,
329613,
},
["Guadaña desgarraalmas"] = {
258838,
},
["Caldera estropeada"] = {
258844,
},
["Sable de maná Nocheterna"] = {
258845,
},
["Escafandra antigua"] = {
258852,
},
["Limpiar fantasmas"] = {
258853,
},
["Rotura de esencia"] = {
258860,
320338,
1245759,
},
["Crear traducción"] = {
258861,
},
["Registrar ensamblaje destrozado"] = {
258862,
},
["Fuego de supresión"] = {
258864,
265624,
},
["Intervención del Profeta"] = {
258870,
},
["Sentarse a hablar"] = {
258872,
},
["El gorila del jefe"] = {
258880,
258884,
},
["Rastro de ruina"] = {
258881,
258883,
},
["Luto"] = {
258882,
},
["Colmillo de Gahz'rilla"] = {
258885,
},
["Ciclo de odio"] = {
258887,
1214887,
1214890,
},
["Una, dos y..."] = {
258890,
258891,
258892,
258893,
},
["Mordisco de Serra'kis"] = {
258896,
},
["Bala perforadora"] = {
258901,
},
["Plataforma MAX POTENCIA"] = {
258902,
258910,
},
["Huevecillo"] = {
258904,
},
["Ups."] = {
258909,
},
["Llamas interiores"] = {
258935,
258938,
329422,
329423,
},
["Invocar a la teniente Albaclara"] = {
258940,
263740,
},
["La mano de Antu'sul"] = {
258942,
258943,
},
["Primeros 3 santuarios completados - Sanshuli JR"] = {
258947,
},
["En trance"] = {
258951,
267825,
471086,
1214598,
1253318,
},
["Interacción de máscara 1"] = {
258952,
258961,
},
["Interacción de máscara 2"] = {
258953,
258962,
},
["Talwar aguaoscura"] = {
258954,
},
["Interacción de máscara 3"] = {
258955,
258963,
},
["Invocar al hermano Pike"] = {
258958,
269633,
272446,
},
["Abandonar marca"] = {
258959,
},
["Cuchilla de glotón"] = {
258969,
},
["Catalizador de azerita"] = {
258971,
258973,
258983,
259022,
259023,
259327,
259533,
259787,
270028,
270037,
270042,
270065,
270067,
},
["Víbora hiriente"] = {
258972,
},
["Picador diabólico"] = {
258976,
},
["Hoja cruel"] = {
258978,
},
["Hoja mácula Sangre Maldita"] = {
258981,
},
["Encargo de misión especial"] = {
258982,
258997,
259025,
259058,
259067,
259077,
259078,
259079,
259080,
259081,
},
["Guanteletes navaja"] = {
258984,
},
["Hacha Bocaimán"] = {
258989,
},
["Garra de Celebras"] = {
259003,
},
["Cetro de la princesa Theradras"] = {
259004,
},
["Hoja de oscuridad eterna"] = {
259005,
},
["Daga Ira Helada"] = {
259007,
},
["Látigo de sátiro"] = {
259008,
},
["Golpe de la hidra"] = {
259009,
},
["Susurro de jefe al acercarse a la puerta rota"] = {
259021,
},
["Marcar a Pike"] = {
259024,
},
["Pasar cubo de agua"] = {
259036,
},
["Visual: agarrar"] = {
259039,
},
["Invocar cadáver"] = {
259040,
347053,
356282,
},
["Colocar tótem vudú de Jangalar"] = {
259041,
},
["Enseñar nodo de taxi: K3, Las Cumbres Tormentosas"] = {
259042,
},
["Salva de ascuas"] = {
259043,
},
["Tañido melancólico"] = {
259044,
259575,
270149,
270297,
270298,
270299,
277747,
278062,
279222,
279223,
},
["Puertas alcanzadas"] = {
259045,
},
["Llevar cajón (trol macho)"] = {
259046,
259050,
},
["Tiene alma"] = {
259048,
277758,
277762,
284212,
325662,
340489,
},
["Afilar arma (trol macho)"] = {
259051,
},
["Fin de disolución de agua"] = {
259053,
1253646,
1291651,
},
["Impacto de agua"] = {
259054,
278761,
451052,
},
["Cogiendo"] = {
259055,
272612,
278103,
278104,
1250844,
},
["Llevar cañón"] = {
259056,
},
["Tomando"] = {
259057,
267328,
329193,
361728,
361814,
361821,
361827,
420810,
},
["Retirando"] = {
259059,
306360,
417934,
432925,
434634,
453348,
464275,
1244485,
1244486,
1244491,
1244492,
1253508,
},
["Furia de la Horda"] = {
259062,
},
["Tirada de bonus 3.0"] = {
259072,
},
["Invocar obrero de batallón"] = {
259073,
},
["Coger cañón"] = {
259076,
},
["Prendiendo fuego..."] = {
259082,
275677,
},
["Leñador"] = {
259083,
259340,
1233533,
1233534,
1233636,
1266232,
},
["PNJ del frente de guerra"] = {
259089,
265395,
265398,
265399,
265400,
266161,
277207,
277209,
277210,
277211,
277214,
279514,
},
["Desenlace de Zuldazar"] = {
259090,
259091,
},
["Teletransporte a Lordaeron"] = {
259094,
},
["Establecer salud aleatoria, 30-50%"] = {
259095,
},
["Evasión astuta"] = {
259099,
259102,
},
["Bajo los efectos del maleficio"] = {
259103,
259107,
259108,
259109,
259112,
259113,
259114,
259115,
},
["Muerte de máscara tiki"] = {
259116,
},
["Conversación: Rikal reacciona"] = {
259117,
},
["Portal a Tótem del Trueno"] = {
259122,
},
["Corrupción fatal"] = {
259123,
},
["Acosando"] = {
259126,
},
["Llama tiki"] = {
259127,
259130,
},
["Destrucción de cristal"] = {
259135,
},
["Colocar cañón"] = {
259137,
},
["DEBUG - Get Cursor Loc"] = {
259142,
},
["Inversión de crecimiento"] = {
259143,
},
["Encogiendo..."] = {
259144,
},
["Llamada del abismo"] = {
259148,
264595,
264940,
446079,
446080,
446081,
464931,
},
["Sujetando una bebida"] = {
259149,
},
["Subida 2.0 [Cazador de demonios|Devastación] - Establecer TR de Haz ocular para prácticas"] = {
259153,
},
["Enfureciendo..."] = {
259154,
},
["Invocar a teniente Bauer"] = {
259155,
},
["Invocar a especialista Wembley"] = {
259156,
},
["Bauer está cerca"] = {
259157,
},
["Wembley está cerca"] = {
259158,
},
["Invocar aliados"] = {
259159,
},
["Acometida sangrienta"] = {
259160,
},
["Velocidad de Gonk"] = {
259161,
},
["Bala mortífera"] = {
259162,
},
["Aterrizaje explosivo"] = {
259163,
},
["Listo para remar"] = {
259164,
},
["Misterificando"] = {
259167,
259229,
281670,
},
["Arpón Zeth'jir"] = {
259173,
259276,
259305,
259312,
259314,
259316,
},
["Mesa de construcción"] = {
259175,
},
["Señor de la guerra Zul-ka asesinado"] = {
259177,
},
["Atal'Dazar"] = {
259178,
},
["Reclutando"] = {
259179,
275953,
276694,
351895,
351905,
},
["Subida 2.0 [Cazador de demonios|Devastación] - Combate avanzado B - Vigía"] = {
259181,
},
["Kris de la marea despojado"] = {
259193,
},
["Absorbiendo mojo de fuego"] = {
259194,
},
["Baliza abisal despojada"] = {
259196,
},
["Manto del clamaolas despojado"] = {
259197,
},
["Todas las almas recuperadas"] = {
259199,
},
["Zancavacío Maldición Estelar"] = {
259202,
1272855,
},
["Manto del clamaolas"] = {
259203,
259475,
},
["Todas las ataduras destruidas"] = {
259204,
},
["Espíritu de oro"] = {
259205,
},
["Lady Canto Tormenta asesinada"] = {
259206,
},
["Alma recuperada"] = {
259207,
331146,
},
["Atadura destruida"] = {
259208,
},
["Invocar espíritu de oro"] = {
259209,
},
["Comprobador de combate de constelar"] = {
259210,
},
["Semental del almirantazgo"] = {
259213,
},
["Red de espinas"] = {
259220,
294456,
303396,
},
["Vol'jamba en fase"] = {
259221,
},
["Montar en Har'leena"] = {
259223,
},
["Barrera vudú"] = {
259233,
},
["Fetiche de Jin'Tiki"] = {
259234,
},
["Prisión de piedra rúnica"] = {
259236,
},
["Estrujando"] = {
259242,
259243,
297272,
317175,
359977,
1283802,
1287548,
},
["Visual de falla de Vacío inminente"] = {
259248,
},
["¡Ding!"] = {
259253,
},
["Flagelo glacial"] = {
259264,
},
["¡Está que arde!"] = {
259267,
259287,
259289,
},
["Invocar pterrordáctilo"] = {
259268,
},
["Despejar aura de taxi"] = {
259269,
},
["Golpe de flanco"] = {
259272,
259278,
259516,
269751,
269752,
269754,
462037,
462038,
462039,
462041,
1249903,
},
["Dejar área JR"] = {
259274,
},
["PRINT ALL INCOMING SPELL DAMAGE"] = {
259280,
},
["Aviso de objetivo de jugador"] = {
259286,
},
["Eyectar postergado"] = {
259292,
},
["Mordedura repugnante"] = {
259296,
1282892,
1300263,
},
["Puñado de púas"] = {
259300,
},
["Gran golpe"] = {
259302,
295492,
295493,
316855,
344935,
},
["Haz de Falla de Alleria"] = {
259307,
},
["Haz de Falla Arcana"] = {
259308,
},
["Lanzamiento inverso de montar en cañón de Alto del Vigía"] = {
259310,
},
["Montar sobre cañón de Alto del Vigía"] = {
259311,
},
["Ira glotona"] = {
259313,
},
["Haz de Falla de fuego"] = {
259317,
},
["Poderío abisal"] = {
259318,
},
["Ataques de arpón"] = {
259319,
},
["Actualizar auras de zona"] = {
259321,
269632,
305124,
306576,
309742,
309743,
344330,
344479,
407339,
},
["Puño gélido"] = {
259323,
},
["Montón de azerita"] = {
259326,
},
["Giro sangriento"] = {
259328,
},
["Torrente congelante"] = {
259329,
259352,
},
["Zona de arena"] = {
259330,
413329,
413332,
},
["Diseño: cálamo de pluma sanguino de Lana'thel"] = {
259346,
},
["Samuel detectado"] = {
259347,
},
["Órdenes para Samuel"] = {
259348,
},
["Enviar a casa a Pike"] = {
259351,
},
["Cancelar hermano Pike"] = {
259354,
},
["Confalón de los Valiente"] = {
259357,
259360,
},
["Cálamo de pluma sanguino de Lana'thel - Beneficio de inventario"] = {
259358,
},
["Despertar piedras"] = {
259359,
},
["Marcar raptor peque - Descubrir cadáver del jefe"] = {
259371,
},
["Teletransporte a: Falla de Telogrus"] = {
259377,
},
["Lanzar cabeza de pescado"] = {
259378,
},
["Golpe del comandante"] = {
259380,
},
["Tajo de concha"] = {
259382,
303215,
},
["Garras derrotadas de Yogg-Saron"] = {
259384,
282121,
},
["Despertar de las mareas"] = {
259386,
259576,
},
["Furia de mangosta"] = {
259388,
282223,
1252708,
},
["Chakrams"] = {
259391,
259396,
259398,
260420,
260426,
267605,
267617,
267666,
267933,
279797,
},
["Shu-zen, el Centinela Divino"] = {
259395,
},
["Falla espacial - OCULTADOR"] = {
259407,
},
["Banquete de galera"] = {
259409,
259418,
259419,
259420,
},
["Festín generoso de capitán"] = {
259410,
259421,
259422,
259423,
},
["Kul Tiramisú"] = {
259411,
259412,
259413,
},
["Pierna almibarada"] = {
259414,
259415,
259416,
},
["Tartaletas de bayas de cuervo"] = {
259424,
259425,
259426,
},
["Pescado de ciénaga con patatas fritas"] = {
259427,
259428,
259429,
},
["Siluro a la parrilla"] = {
259430,
259431,
259432,
},
["Lomo adobado"] = {
259433,
259434,
259435,
},
["Hogaza de los loa"] = {
259436,
259437,
259438,
},
["Pastel de marinero"] = {
259439,
259440,
259441,
},
["Mon'Dazi"] = {
259442,
259443,
259444,
},
["Pargo especiado"] = {
259445,
259446,
259447,
},
["Acribillador titánico"] = {
259461,
259677,
},
["Explosión de tiranosaurio"] = {
259463,
},
["Don de Gonk"] = {
259473,
},
["Componente abrasador"] = {
259474,
280497,
},
["Kris de la marea"] = {
259476,
265333,
265336,
265749,
},
["Don de Pa'ku"] = {
259480,
},
["Capitán aliado"] = {
259481,
},
["Esencia disfrazada"] = {
259488,
},
["Chuletillas grasientas"] = {
259494,
259498,
},
["Bomba de fuego salvaje"] = {
259495,
259496,
263182,
265157,
265163,
269747,
282214,
282216,
282217,
282218,
390382,
1253171,
},
["Liberar esencia"] = {
259497,
},
["Presentando atavío"] = {
259502,
},
["Despertando a peón"] = {
259505,
268033,
},
["INSPECCIÓN DE SEGURIDAD"] = {
259506,
},
["Hacer carnaza"] = {
259509,
},
["Guardián de la fuente"] = {
259510,
275263,
},
["Piedracanto"] = {
259513,
260814,
},
["Mostrar piedracanto"] = {
259514,
259518,
},
["Presentar atavío"] = {
259515,
274958,
278549,
},
["Reforzar portal"] = {
259517,
},
["La manada de guerra"] = {
259522,
259567,
259755,
263514,
263518,
},
["Sellar"] = {
259527,
317390,
325380,
325407,
325417,
473270,
1247800,
},
["Espíritu del loa"] = {
259535,
},
["Presentando ofrenda..."] = {
259546,
},
["Invocar a Gral"] = {
259548,
},
["Silla de pescar de Harold"] = {
259549,
259566,
},
["Firmar"] = {
259550,
259695,
259931,
},
["Puñetazo poderoso"] = {
259551,
},
["Teletransporte a: Tierras Fantasma"] = {
259553,
},
["Penetrando en las Sombras"] = {
259562,
266115,
283105,
301168,
},
["Escudo de guardián de los titanes"] = {
259570,
},
["Excremento parabólico"] = {
259582,
},
["Preparación de asedio"] = {
259585,
},
["Fuego salvaje agostador"] = {
259587,
},
["Bloodbound Ledger - Missile - Left Hand - SCS"] = {
259588,
},
["Aceptado"] = {
259589,
282727,
},
["Cólera de Azshara"] = {
259590,
},
["Bloodbound Ledger - Missile - Right Hand - SCS"] = {
259591,
},
["Activar uno mismo e invocaciones"] = {
259596,
},
["A los cañones"] = {
259605,
259607,
},
["Apocalipsis sangriento"] = {
259610,
},
["Protección de Hezrel"] = {
259611,
},
["Libranza de sacrificio"] = {
259612,
259624,
259628,
},
["Dilema del prisionero"] = {
259614,
260263,
266463,
266465,
266472,
267601,
},
["Ataque de asedio"] = {
259615,
259619,
264290,
264301,
270875,
270876,
274125,
},
["Rasgadura truculenta"] = {
259618,
},
["Putrefacción sin límites"] = {
259621,
259727,
259830,
259845,
273055,
273056,
277732,
280567,
},
["Deslizamiento de pingüiño"] = {
259622,
281133,
},
["Golpe de suerte"] = {
259630,
},
["Desactivar deslizamiento de pingüino"] = {
259631,
},
["Favor de Rastakhan"] = {
259654,
},
["Caídas divertidas de Piesplumas"] = {
259658,
},
["Invocar guardián - Avatar de sacrificio"] = {
259663,
},
["Avatar de sacrificio"] = {
259664,
},
["Contrato de sangre: Sacrificio"] = {
259665,
259666,
},
["Detonación de vaina de esporas"] = {
259668,
},
["Ralentizado por la nieve"] = {
259669,
},
["Potenciando..."] = {
259684,
},
["Persecución de yeti"] = {
259687,
},
["Loco por la miel"] = {
259688,
},
["Cancelar persecución de yeti"] = {
259689,
},
["Bendición de Gral"] = {
259690,
262556,
299760,
299761,
299763,
299765,
299775,
299782,
304499,
},
["Lanzar fruta"] = {
259698,
305991,
356403,
},
["Teletransporte a inicio del deslizamiento de pingüiño"] = {
259699,
},
["Restricción de zona"] = {
259700,
259701,
259702,
259704,
418218,
},
["Brutosaurio de caravana"] = {
259705,
},
["Marcar perro"] = {
259713,
},
["Esporas putrefactas"] = {
259714,
273226,
274721,
324883,
},
["Escalofrío de Gral"] = {
259722,
},
["Destruir círculo de vínculo"] = {
259726,
263864,
},
["Transportando"] = {
259729,
279678,
295038,
312417,
317297,
339364,
356711,
365923,
365939,
365946,
429733,
429969,
443076,
},
["Cosecha purulenta"] = {
259732,
259888,
},
["Alzar rabioso"] = {
259733,
},
["Salto con sacudida"] = {
259734,
259736,
},
["Oídos taponados"] = {
259737,
},
["Garras de piedra"] = {
259739,
343159,
},
["Saltapantanos verde"] = {
259740,
},
["Cosechadora mielabdomen"] = {
259741,
},
["Pergamino de la Mano del Destino"] = {
259742,
259876,
263714,
},
["Puerta de fortaleza"] = {
259745,
},
["Gancho del destino"] = {
259747,
259770,
},
["Llevar armas"] = {
259749,
441008,
1258238,
},
["Legado de Lei Shen"] = {
259750,
259753,
},
["Piedra del destino"] = {
259752,
},
["Invocar jabaespín aterrado"] = {
259757,
},
["Dart"] = {
259758,
},
["Tijeras del destino"] = {
259759,
},
["Piedra de afilar"] = {
259761,
448794,
},
["Client Scene - Intro - Setup"] = {
259762,
},
["Papel del destino"] = {
259764,
259818,
},
["Llamar a la Mano del Destino"] = {
259769,
},
["Carga Sagrada"] = {
259772,
259773,
},
["Descarga crepitante"] = {
259774,
},
["Detonación inestable"] = {
259776,
259780,
},
["Golpe divino"] = {
259777,
259778,
259782,
},
["Fortuna del destino"] = {
259779,
259781,
},
["Alivio del destino"] = {
259794,
},
["Cepillo de fregar"] = {
259795,
},
["Suertudo (eliminar aura)"] = {
259796,
},
["Condenado (eliminar aura)"] = {
259797,
},
["Empapado en miel"] = {
259798,
},
["[DNT] Entered Central Platform"] = {
259799,
},
["Frasco ígneo vulpera"] = {
259806,
259807,
259814,
259949,
259950,
},
["Mantener invocación: Humphrey"] = {
259810,
},
["Llevando jarra"] = {
259816,
},
["Balista aniquiladora celestial"] = {
259819,
286399,
},
["Cribando con cuidado"] = {
259820,
260035,
268805,
},
["Sujetando jarra"] = {
259822,
},
["Garra tajante"] = {
259825,
},
["Guja enorme"] = {
259832,
277373,
},
["Anuncio de Pa'ku"] = {
259834,
},
["Conversación de Rezan"] = {
259835,
},
["Runa activada"] = {
259838,
},
["Orbe sangriento"] = {
259839,
},
["Creando fuego alquímico"] = {
259841,
},
["Teletransportar de vuelta a la superficie"] = {
259843,
},
["Estruendo resonante"] = {
259850,
259858,
265969,
265976,
265978,
265980,
265981,
265982,
265983,
265984,
265985,
317272,
317275,
},
["Quemadura química"] = {
259852,
259853,
259856,
},
["Colmillo"] = {
259855,
389112,
},
["Invocar a Lyco"] = {
259860,
},
["Vaina de esporas golpeada por facultad de jefe"] = {
259862,
},
["Pollo crudo"] = {
259863,
259866,
259871,
259881,
259882,
},
["Confianza perdida"] = {
259869,
322818,
},
["Activar eliminar salitre"] = {
259877,
},
["Añadir salitre"] = {
259878,
},
["Creando fuego alquímico fallido"] = {
259879,
},
["Aura de seguimiento de minijuego de alquimista de Médano del Halcón"] = {
259884,
},
["Enjambre zumbador"] = {
259885,
259886,
},
["Eliminar acumulación de aura de seguimiento de minijuego de alquimista de Médano del Halcón"] = {
259887,
},
["Instalando núcleo"] = {
259890,
473406,
1216649,
},
["Fuego para asar"] = {
259893,
259894,
259896,
259897,
273270,
},
["Gas nocivo"] = {
259898,
304769,
450128,
450131,
450133,
},
["Invocar barredor"] = {
259901,
263033,
},
["Trigger Remove Hearthbloom"] = {
259902,
},
["Pulverizador de salsa"] = {
259903,
259912,
},
["Barrer"] = {
259904,
321844,
394017,
432598,
},
["Añadir hogarita"] = {
259905,
},
["Barriendo"] = {
259906,
259907,
267220,
273630,
315468,
447506,
455216,
455371,
1219118,
1248750,
1261981,
},
["Invocar a Penny Hardwick"] = {
259908,
},
["Escoltando a Penny Hardwick"] = {
259909,
},
["Activar eliminar azufre"] = {
259910,
},
["Añadir azufre"] = {
259914,
},
["Añadir savia volátil"] = {
259915,
},
["Activar eliminar savia volátil"] = {
259916,
},
["Cancelar aura de barredor"] = {
259917,
263031,
},
["Llevar plato de tacos (Zandalari hembra)"] = {
259920,
},
["Llevar plato de pimientos (Zandalari hembra)"] = {
259922,
},
["Reclutar peones"] = {
259923,
},
["Cola para la Batalla de Stromgarde"] = {
259925,
275149,
},
["Cancelar escoltar a Penny"] = {
259926,
},
["Marcar objetivo de salsa"] = {
259927,
},
["Mezclar"] = {
259929,
464885,
464887,
464889,
},
["Pollo delicioso"] = {
259932,
},
["Órdenes de halconería"] = {
259934,
},
["Cancelar órdenes de halconería"] = {
259935,
},
["Invocar pollo delicioso"] = {
259936,
},
["Invocando a Winston"] = {
259937,
},
["Bota de acero"] = {
259939,
},
["Descarga motriz"] = {
259940,
260103,
260154,
260669,
270075,
270099,
1217672,
1217674,
1233590,
},
["Lanzar frasco ígneo"] = {
259941,
},
["Misil de huesos"] = {
259952,
},
["Completamente saciado"] = {
259953,
},
["Detonación de vaina de esporas GRANDE"] = {
259958,
},
["Agro de Winston"] = {
259961,
},
["Activador de área de falcón maldito"] = {
259962,
},
["Atacar a Winston"] = {
259963,
},
["Lanzar halcón"] = {
259967,
},
["Haz de vaina de esporas"] = {
259968,
},
["Validar tragadín"] = {
259969,
},
["¡Sin trampas!"] = {
259977,
},
["Torrente llameante"] = {
259978,
259981,
259985,
},
["Invocaciones de grifo"] = {
259988,
},
["Golpe perspicaz"] = {
259990,
},
["Descargas estáticas"] = {
259993,
260015,
},
["Carga de garfas"] = {
259994,
},
["Vínculo de tragadín"] = {
259996,
},
["Llamada de la reina de las arenas"] = {
260001,
},
["Vinculación de libro"] = {
260002,
260004,
260358,
},
["Tambor (orco hembra)"] = {
260005,
},
["Choque de tempestad"] = {
260008,
},
["Ofuscar"] = {
260009,
},
["Informe de inteligencia del IV:7"] = {
260012,
},
["Activar visión de azufre"] = {
260027,
260029,
},
["Trigger Hearthbloom Visual"] = {
260028,
},
["Activar visión de savia volátil"] = {
260030,
},
["Throw Hearthbloom Visual"] = {
260038,
},
["Red ardiente"] = {
260043,
},
["Rugido sedicioso"] = {
260047,
},
["Sostener hoja de palma"] = {
260050,
},
["Cascada entrópica"] = {
260051,
260056,
},
["Hoja vil"] = {
260059,
260063,
260092,
},
["Fumigador de garrapaterrores de Sur'jan"] = {
260060,
},
["Vapuleo sañoso"] = {
260067,
260266,
267108,
272237,
},
["Sabiduría de los cielos"] = {
260070,
},
["Visión de lanzar azufre"] = {
260071,
},
["Visión de lanzar salitre"] = {
260076,
},
["Visión de lanzar savia volátil"] = {
260077,
},
["Llamada de tragadín"] = {
260078,
},
["Descarga escaldante"] = {
260089,
304821,
449824,
},
["Perno de ballesta"] = {
260094,
260095,
260144,
},
["Selección de objetivo"] = {
260096,
278390,
288422,
293859,
},
["Activador de área de ballestero maldito"] = {
260097,
},
["Desenfreno rasgador"] = {
260100,
260101,
},
["Balas de cañón cargadas"] = {
260104,
260106,
},
["Cuaderno manchado de miel"] = {
260114,
},
["Pluma encantada - Vehículo"] = {
260117,
},
["Lanzar tinta - Ralentizar velocidad"] = {
260119,
},
["Introducción de Drustvar"] = {
260120,
260121,
},
["Salir de fase del reino de la muerte"] = {
260122,
},
["Aviso de cueva"] = {
260128,
},
["Perla iridiscente"] = {
260130,
299098,
},
["Aura de hombre colgado"] = {
260133,
},
["Afeitada"] = {
260134,
},
["Putrefacción cerebral"] = {
260145,
},
["Perla imperfecta"] = {
260146,
},
["Asedio finalizado, llevar a Albaclara con el alcalde"] = {
260150,
},
["Sentarse y beber"] = {
260152,
},
["Armado y listo"] = {
260153,
260167,
276149,
},
["Pedir a Albaclara que haga un clon y que después se mueva a la ubicación B"] = {
260156,
},
["Espacio sagrado"] = {
260157,
},
["Dejar de disparar"] = {
260158,
},
["Tajo maníaco"] = {
260163,
},
["Corcel moteado"] = {
260172,
},
["Destrero ceniciento"] = {
260173,
},
["Mula de carga aterrorizada"] = {
260174,
},
["Crindorada"] = {
260175,
},
["Caballo de los Valiente 2"] = {
260176,
},
["Lanzar tinta - Eyectar jugador"] = {
260187,
},
["Potenciación Jambani"] = {
260188,
263558,
},
["Configuración: Perforar"] = {
260189,
},
["Configuración: Combate"] = {
260190,
},
["Quemadura del Vacío"] = {
260191,
260337,
1266404,
1266413,
},
["Lanzar tinta - Abandonar misión"] = {
260192,
},
["Machaque perforante"] = {
260193,
260194,
260202,
261657,
270926,
271456,
},
["Mordedura del Vacío"] = {
260196,
},
["Destino inevitable"] = {
260197,
},
["Llamada del loa"] = {
260203,
271985,
271987,
274920,
},
["Mirada vudú"] = {
260205,
},
["Vacío persistente"] = {
260215,
424961,
424966,
1270371,
1287810,
1287812,
},
["Invocar a Brug"] = {
260219,
},
["Tácticas de guerrilla"] = {
260221,
264332,
},
["Mezcla volátil"] = {
260230,
},
["Disparos precisos"] = {
260240,
260242,
270436,
270437,
1257703,
},
["Mordedura de hidra"] = {
260241,
282907,
282908,
},
["Buscasangre"] = {
260248,
260249,
},
["Merodeando..."] = {
260255,
260261,
},
["Cosmético Arcano"] = {
260259,
},
["Inicio de la aventura de la bestia de mimbre"] = {
260260,
260296,
},
["Golpe trastornado"] = {
260265,
},
["Barrido del Vacío"] = {
260269,
260270,
260272,
260273,
},
["Locura M.O.J.O."] = {
260277,
},
["Limpieza bélica de Campodorado"] = {
260278,
},
["Ametralladora pesada"] = {
260279,
260280,
266171,
266172,
1214798,
1214809,
1214813,
1225115,
},
["Punta de la lanza"] = {
260285,
260286,
381653,
381654,
381657,
460852,
471536,
1280140,
},
["Abanico de agujas"] = {
260293,
},
["Boleadora ártica"] = {
260297,
390231,
390232,
},
["Tejido de almas"] = {
260300,
260301,
260302,
},
["Maestro tirador"] = {
260309,
269576,
},
["Cañón alfa"] = {
260318,
260323,
1214799,
1214819,
1216794,
1216795,
},
["Reinicio de la aventura de la bestia de mimbre"] = {
260319,
},
["Druida de guerra Loti"] = {
260328,
262083,
},
["Marca de la manada de guerra"] = {
260329,
262084,
},
["Aves de presa"] = {
260331,
},
["Quemar munición"] = {
260335,
260336,
260338,
260339,
},
["Vientopresto"] = {
260347,
},
["Invocar garrapata de sangre"] = {
260353,
260768,
},
["Singularidad anuladora"] = {
260354,
260359,
260374,
260378,
},
["Marca de la Reina Alma en Pena"] = {
260356,
},
["Efecto de impacto de misil"] = {
260357,
},
["Visión de relámpago de Libro de Vínculo"] = {
260361,
},
["Campo vinculante"] = {
260363,
260370,
},
["Embestida de garfa"] = {
260365,
260366,
265528,
},
["Aerodinamizar"] = {
260367,
342076,
},
["Invocar garrapata de sangre - Rabieta"] = {
260368,
},
["Escudo de fuerza"] = {
260371,
260506,
300011,
},
["Disparo devastador"] = {
260372,
273647,
289386,
289391,
465939,
1266643,
1266649,
},
["Sostener dinamita"] = {
260377,
},
["Llaves del triciclo de guerra"] = {
260379,
},
["Potenciación de azerita"] = {
260380,
268539,
268632,
275507,
275511,
280769,
295050,
296706,
298725,
298732,
302866,
},
["Disparo veloz"] = {
260381,
260382,
473380,
},
["Agro de vinta"] = {
260383,
},
["Esfera de transmutación de Silus"] = {
260385,
},
["Saltar del ferri"] = {
260388,
},
["Invocar larva - Rabieta"] = {
260390,
},
["Invocar larva"] = {
260391,
260411,
},
["Disparos letales"] = {
260393,
260395,
269502,
},
["Esfera de transmutación de Silas"] = {
260403,
},
["Anticipar los disparos"] = {
260404,
},
["Discurso terminado"] = {
260408,
263478,
},
["Lote avinagrado"] = {
260410,
260428,
},
["Zapador goblin"] = {
260413,
},
["Pedir a los oyentes que se dispersen"] = {
260417,
},
["Destruir larva"] = {
260418,
},
["¡Bum rebum!"] = {
260419,
419629,
419630,
419631,
419632,
},
["Ignorar ataque automático"] = {
260422,
305739,
305740,
308613,
354295,
355796,
390757,
390761,
471484,
},
["Carga desesperada"] = {
260430,
},
["Golpe de doble"] = {
260431,
},
["Lanzar el Vacío"] = {
260432,
260434,
313279,
},
["Instintos primigenios"] = {
260440,
265952,
279806,
279807,
279810,
},
["Invocar larva - Cargar"] = {
260441,
},
["Instinto primigenio: Ferocidad"] = {
260442,
267104,
},
["Instinto primigenio: Rapidez"] = {
260443,
267133,
},
["Invocar garrapata de sangre - Cargar"] = {
260446,
},
["Fragmentos de Uul"] = {
260448,
260449,
260451,
},
["Colmillos serrados"] = {
260455,
314870,
314871,
},
["Zarcillos de Uul"] = {
260459,
260460,
260461,
260467,
},
["Toque de Uul"] = {
260463,
},
["Oscuridad eruptiva"] = {
260464,
260465,
260468,
260479,
260481,
260504,
272021,
273363,
334051,
419685,
1214634,
1214638,
1214645,
1293962,
1293970,
1293972,
},
["Envío de pergaminos"] = {
260473,
},
["Invocar tótem de invulnerabilidad"] = {
260482,
},
["Invocar resguardo sáurido"] = {
260485,
},
["Invocar llama eterna"] = {
260486,
},
["Invocar fuegos fatuos susurrantes"] = {
260487,
},
["¡No es azerita!"] = {
260490,
},
["Pedir a los personajes con misión que se muevan"] = {
260492,
},
["Analizar portal"] = {
260497,
303795,
303874,
},
["Disparo de salmuera"] = {
260505,
260511,
260513,
},
["Batalla del Barranco Fuegosangre - Inicio"] = {
260507,
},
["Invocar niño preocupado"] = {
260514,
},
["Mantener invocación: niño preocupado"] = {
260515,
},
["Cancelar invocación: niño preocupado"] = {
260517,
},
["Invocar a Otto"] = {
260518,
},
["Otto está cerca"] = {
260519,
},
["Marcar creador de demonios"] = {
260521,
},
["Otto está ansioso"] = {
260523,
},
["Descarga electrizante"] = {
260527,
264012,
264013,
266778,
},
["Pararrayos cosmético"] = {
260528,
},
["Seleccionar pararrayos"] = {
260529,
},
["Manos con olor a pescado"] = {
260537,
},
["Toque de Gyneth"] = {
260539,
260546,
},
["Controlador de pararrayos"] = {
260540,
266513,
},
["Cepillo ardiente"] = {
260541,
260547,
},
["Nuu"] = {
260543,
},
["Varita"] = {
260544,
},
["Corona"] = {
260545,
},
["Barrera de tormenta"] = {
260549,
1314519,
},
["Pisotón de las Sombras"] = {
260550,
419624,
474206,
},
["Espinas de alma"] = {
260551,
260552,
260553,
260554,
267907,
267911,
267912,
},
["Interactivo"] = {
260565,
},
["Transformación de tótem de fuego"] = {
260571,
},
["Cuaderno manchado de miel descubierto"] = {
260574,
260583,
},
["Invocar máscaras vudú"] = {
260577,
260579,
260580,
260581,
},
["Control de plagas"] = {
260586,
},
["Pegote de sangre"] = {
260587,
260588,
},
["Himno de vinculación"] = {
260589,
260595,
260596,
},
["Pilotar mozo de labranza"] = {
260590,
},
["Montar en el vehículo de Winston"] = {
260591,
},
["Bota empapada en miel descubierta"] = {
260592,
260594,
},
["Amuleto de efigie Zandalari"] = {
260593,
},
["Cólera abisal"] = {
260598,
},
["Cancelar invocación de creador"] = {
260600,
},
["Marcador de exploración"] = {
260601,
290484,
},
["Eliminar cuaderno manchado de miel"] = {
260603,
},
["Catalizador reactivo"] = {
260607,
260608,
260609,
},
["Extracto de aturdimiento mental"] = {
260616,
260617,
},
["Lanzar barro"] = {
260618,
},
["Establecerse en la fase"] = {
260620,
270767,
301743,
},
["Flema de bilis"] = {
260641,
267997,
320593,
320651,
320673,
320676,
326746,
326747,
326748,
326749,
426574,
426576,
1213376,
},
["Machacacráneos"] = {
260643,
427040,
447261,
447268,
},
["Aura de exclusión de fase de alcalde"] = {
260656,
},
["Cancelar aura de exclusión de fase de alcalde"] = {
260657,
},
["Disolvente de almas"] = {
260672,
260673,
260674,
260675,
},
["Gafas de gorila"] = {
260676,
},
["Pedir al alquimista que se mueva"] = {
260680,
},
["Temblor óseo"] = {
260683,
},
["Mezcla nociva"] = {
260684,
315807,
},
["Mácula de G'huun"] = {
260685,
},
["Marca de batalla"] = {
260689,
260690,
},
["Descarga de zarzas"] = {
260697,
260701,
},
["Señal rúnica inestable"] = {
260702,
260703,
},
["Estado de devoraalmas"] = {
260704,
},
["Lanzando fuego líquido"] = {
260705,
260728,
274290,
274291,
274292,
},
["Acumulación de oleada 0"] = {
260711,
},
["Legado de los Monte Alto"] = {
260718,
},
["Acumulación de oleada 1"] = {
260719,
},
["Potenciación de kaja'mita"] = {
260722,
260865,
260868,
260877,
261432,
262045,
287171,
},
["Legado de los shal'dorei"] = {
260723,
},
["Legado de los ren'dorei"] = {
260724,
},
["Legado de los forjados por la Luz"] = {
260725,
},
["Hoguera de Uuna"] = {
260726,
260727,
260730,
},
["Liberar ardilla"] = {
260732,
},
["Residuo de azerita"] = {
260738,
273413,
282921,
282980,
282981,
282982,
298499,
},
["Ortigas dentadas"] = {
260741,
},
["Modificación de escala 130%"] = {
260742,
},
["Embozo mortal"] = {
260750,
265067,
281706,
},
["Guardián de colmena enfurecido"] = {
260751,
},
["Attack1H>Parry [DNT]"] = {
260752,
450618,
1216534,
1284955,
},
["Burbuja titilante - Despojar"] = {
260757,
},
["Jinson rescatado"] = {
260759,
260761,
},
["Metamorfosis - fase 2"] = {
260766,
},
["Metamorfosis - fase 3"] = {
260767,
},
["Transmutando arbusto"] = {
260770,
},
["Disparo infalible"] = {
260771,
},
["Ritual temible"] = {
260773,
},
["Desaparición de globo"] = {
260774,
},
["Marca de espíritu"] = {
260775,
},
["Esconder arbusto"] = {
260776,
},
["Araña colgante"] = {
260777,
260778,
320532,
328118,
372846,
413182,
413184,
},
["Enjambre de abejas"] = {
260787,
},
["Invocar a Jinson"] = {
260788,
},
["Fuera hoguera"] = {
260794,
},
["Romper crisálida"] = {
260795,
},
["Conjunto de acciones de devoraalmas"] = {
260796,
261121,
},
["Liberar a gorila pacifista"] = {
260797,
262099,
},
["Lanzaestrellas"] = {
260799,
282766,
},
["Abeja reina honoraria"] = {
260800,
},
["Depósito de hierro medio"] = {
260803,
},
["Iris de enfoque"] = {
260805,
370843,
370844,
1232411,
1232412,
1244514,
1250185,
},
["Enfriamiento (aura)"] = {
260808,
260810,
},
["Invocar garrapata de sangre - Aliento"] = {
260809,
},
["Invocar larva - Aliento"] = {
260812,
},
["Abeja reina honoraria nunca más"] = {
260818,
},
["Amenaza del defensor"] = {
260824,
},
["Panel de control"] = {
260832,
},
["Disolver tótem"] = {
260833,
},
["Golpe vigilante"] = {
260834,
289642,
},
["¡Botas dulces!"] = {
260841,
},
["[DND] Adventure Calls Flagging"] = {
260842,
},
["Rociar"] = {
260843,
},
["Canalizar piedracanto"] = {
260844,
},
["Examinar piedracanto"] = {
260845,
},
["Sujetar piedracanto"] = {
260846,
},
["Recolectar hongoletal"] = {
260849,
},
["Destruir piedracanto"] = {
260850,
},
["Rociar - Hechizo de cobertura"] = {
260851,
},
["Reclamar el iris"] = {
260852,
},
["Soltar el iris"] = {
260853,
260854,
},
["Liberar a Tsunga"] = {
260858,
},
["Descansando"] = {
260861,
421448,
1224911,
1273314,
1285174,
},
["Batalla del Barranco Fuegosangre - Transición más fluida"] = {
260864,
},
["Teletransporte a: Velo del Destino - Isla 1"] = {
260866,
260867,
},
["Invocar a granjero perdido"] = {
260869,
261841,
},
["Mantener invocación: granjero perdido"] = {
260870,
261842,
},
["Cancelar invocación: granjero perdido"] = {
260871,
261843,
},
["Invocar minero"] = {
260872,
280496,
},
["Ira volcánica"] = {
260876,
},
["Espíritu de lobo"] = {
260878,
260881,
260882,
},
["Ala de tormenta"] = {
260880,
260908,
260989,
393592,
393595,
393596,
393598,
},
["Elemailtal"] = {
260887,
},
["Supresión del Vacío"] = {
260888,
470126,
},
["Podredumbre trepadora"] = {
260889,
260891,
260894,
261496,
261497,
261498,
275062,
275063,
275068,
275103,
1293839,
},
["Inspeccionar suelo del Vacío"] = {
260898,
},
["Manipulación de alma"] = {
260900,
260907,
260923,
260926,
},
["¡Cálmate!"] = {
260918,
260950,
261103,
442427,
},
["Tempestad de acero"] = {
260924,
},
["Parte trasera de vela"] = {
260927,
},
["Cosmético: aluvión de trineo de pingüino"] = {
260945,
},
["Desenlace de Uuna"] = {
260947,
261160,
261161,
261188,
},
["Cosmético: misil"] = {
260948,
},
["Mirada de hierro"] = {
260953,
260954,
},
["Máscara de taumaturgo"] = {
260975,
},
["Farol de cabeza"] = {
260980,
},
["Carga de hundimiento - Sala de máquinas"] = {
260981,
},
["Miedo atroz"] = {
260982,
},
["Bota apestosa"] = {
260988,
},
["Invocar el trueno"] = {
260990,
},
["Montar en ravasaurio"] = {
260992,
},
["Cosmético: orbe congelado"] = {
260996,
},
["Baba apestosa"] = {
261003,
},
["Nechala"] = {
261005,
261006,
},
["Carrera en ravasaurio - Salto de emergencia"] = {
261019,
},
["Bebedor de almas"] = {
261021,
294332,
294333,
295005,
469638,
},
["¡Zan'ya ataca!"] = {
261024,
},
["Vela brillante y reluciente"] = {
261025,
261189,
},
["Encarnación del dolor"] = {
261026,
},
["Remolino maravilloso"] = {
261028,
},
["Invocar bota"] = {
261030,
},
["Ráfaga fétida"] = {
261033,
261036,
1291913,
},
["Molesta"] = {
261037,
},
["Llega la tormenta"] = {
261040,
},
["Excavación frenética"] = {
261043,
261054,
},
["Mirada distante"] = {
261055,
},
["Invocar a Leon"] = {
261058,
261155,
},
["No disponible"] = {
261066,
},
["Hedor terrible"] = {
261082,
261083,
},
["Impacto de huracán"] = {
261088,
261092,
261107,
261167,
261186,
},
["La Torcanata"] = {
261089,
},
["Llegar a la cubierta superior - Fase 2"] = {
261094,
},
["Desfile de alimañas"] = {
261095,
261099,
},
["Invocar alimaña"] = {
261096,
261098,
},
["Teletransporte a la gesta de la emboscada (Alianza)"] = {
261105,
},
["Lazo del ahorcado"] = {
261106,
261108,
261428,
},
["Lanzas de repuesto"] = {
261116,
},
["Espectro fantástico"] = {
261117,
},
["Carga de hundimiento - Cañón principal"] = {
261119,
},
["Torcanata"] = {
261133,
279269,
},
["Verde"] = {
261139,
291526,
},
["Subir al murciélago"] = {
261145,
},
["Red de caza"] = {
261148,
261150,
},
["La veda está abierta"] = {
261149,
},
["Muromuerte"] = {
261156,
261158,
274232,
290686,
1299379,
},
["Llama de Torcali"] = {
261157,
},
["Carga de hundimiento - Orden"] = {
261159,
},
["Golpe de rabioso"] = {
261163,
},
["Gnomeliminación"] = {
261164,
261740,
},
["Fin de viaje en murciélago"] = {
261176,
},
["Escarcha chisporroteante"] = {
261183,
},
["Ejército de muertos congelados"] = {
261194,
261197,
},
["Grog sabroso"] = {
261196,
},
["Invocar creador de demonios"] = {
261202,
},
["Golpes fulgurantes"] = {
261216,
261218,
},
["Vómito nocivo"] = {
261217,
474069,
474072,
},
["Destripamiento exquisito"] = {
261219,
},
["¡Escuadrón Gob, al ataque!"] = {
261223,
},
["Escuadrón Gob - Roxie"] = {
261224,
},
["Escuadrón Gob - Bloxie"] = {
261225,
},
["Escuadrón Gob - Loxie"] = {
261226,
},
["Picotazo fuerte"] = {
261227,
},
["Rastreador de fantasma"] = {
261228,
1290382,
},
["Rifle de amarre"] = {
261230,
261244,
},
["Rifle de amarre cosmético"] = {
261240,
},
["Refracción estelar"] = {
261247,
261255,
},
["Refracción estelar azul"] = {
261248,
},
["Refracción estelar verde"] = {
261249,
},
["Refracción estelar roja"] = {
261250,
},
["Refracción estelar amarilla"] = {
261251,
},
["Refractor estelar redondo"] = {
261252,
},
["Refractor estelar angular"] = {
261253,
},
["Refractor estelar dentado"] = {
261254,
},
["Detector de azerita"] = {
261256,
},
["Armadura de alma"] = {
261264,
271590,
},
["Escudo Cortezaférrea"] = {
261265,
},
["Resguardo rúnico"] = {
261266,
},
["Frasco de mojo a gogó"] = {
261269,
261271,
},
["Relámpago abrasador"] = {
261278,
},
["Revertir activador general 9"] = {
261281,
289891,
291941,
},
["Éxito"] = {
261290,
265181,
265182,
271696,
383655,
440730,
},
["Puesto de control de Torcanata 01"] = {
261300,
},
["Puesto de control de Torcanata 02"] = {
261303,
},
["Puesto de control de Torcanata 03"] = {
261304,
},
["Puesto de control de Torcanata 04"] = {
261305,
},
["Puesto de control de Torcanata 05"] = {
261306,
},
["Dentellada científica"] = {
261313,
},
["¡TORCANATA!"] = {
261315,
},
["Haz de luz de Uuna"] = {
261316,
},
["Empuje de fusión"] = {
261331,
},
["Activador de Uuna"] = {
261332,
261333,
261334,
261335,
261336,
261338,
261339,
261340,
},
["Tablero de guerra"] = {
261341,
},
["Salir del núcleo de fusión"] = {
261345,
261738,
261775,
316691,
316694,
316705,
},
["Juguete de gato perdido"] = {
261361,
261362,
},
["Ronroneo"] = {
261364,
},
["Arañazo de maná"] = {
261365,
},
["Orbe agorero"] = {
261370,
},
["Pulso de análisis"] = {
261378,
},
["La mente colmena"] = {
261395,
261400,
},
["Mente colmena unida"] = {
261396,
292555,
},
["Desaparición de vid"] = {
261404,
},
["Ocultar seta"] = {
261405,
},
["Abrazo"] = {
261407,
},
["Bolsa de piedras de transmutación"] = {
261416,
261594,
},
["Crear larva"] = {
261422,
},
["Poción de rejuvenecimiento espiritual"] = {
261423,
307194,
354568,
354706,
},
["Poción de espíritu oculto"] = {
261424,
},
["Vudú de amor"] = {
261425,
},
["Talanji en el Barranco Fuegosangre"] = {
261426,
},
["Talanji en Fuegosangre"] = {
261427,
},
["Perno de plata"] = {
261429,
1248605,
1248694,
1248695,
1283542,
1283576,
1283577,
1283578,
1289561,
1289579,
1289613,
1297726,
1327403,
1327458,
},
["Validar tragadón"] = {
261430,
},
["Basilisco de guerra sañoso"] = {
261433,
261434,
},
["Desorientado."] = {
261435,
},
["Hechizo de cobertura de vudú de amor"] = {
261436,
},
["Mecamogul Mk2"] = {
261437,
274621,
},
["Golpe extenuante"] = {
261438,
},
["Patógeno virulento"] = {
261439,
261440,
261441,
},
["Incrustaciones de plata"] = {
261442,
},
["Golpe de plata"] = {
261443,
},
["Cosmético - Sentarse en el suelo y beber rompible"] = {
261444,
},
["Descarga atroz"] = {
261445,
268281,
},
["Transferir vitalidad"] = {
261446,
267953,
},
["Vitalidad pútrida"] = {
261447,
},
["Chispa cosmética"] = {
261457,
261458,
},
["Resonancia cosmética"] = {
261459,
261460,
261489,
},
["Transformación cosmética"] = {
261461,
},
["Receta: esfera de transmutación de Silas"] = {
261463,
},
["Primer respiradero de vapor de kaja'mita"] = {
261469,
},
["Místico"] = {
261476,
261477,
261478,
261480,
},
["Desgarrabrujas"] = {
261479,
262094,
},
["Metralla de plata"] = {
261482,
261483,
263231,
},
["Aura de cuento de Médano del Halcón"] = {
261484,
},
["Invocar a Talanji - Recorrido del puerto"] = {
261485,
},
["Talanji está cerca"] = {
261486,
},
["Activador general 6 a sí mismo"] = {
261490,
},
["Bendición de devoción"] = {
261492,
},
["Q: 50138 Marcar Talanji - 3"] = {
261500,
},
["Q: 50138 Marcar Talanji - 2"] = {
261503,
},
["Q: 50138 Marcar Talanji - 1"] = {
261505,
},
["Místico giratorio"] = {
261506,
261508,
261510,
261511,
},
["Gran disparo"] = {
261507,
261787,
},
["Haz de cuerda trol de sangre"] = {
261513,
},
["Torreta de cohetes"] = {
261516,
},
["Soltar jaula"] = {
261520,
},
["Ataque de cohete"] = {
261526,
},
["Escena de cliente"] = {
261530,
261637,
261852,
261853,
265706,
268649,
268650,
268732,
271136,
271528,
271529,
274083,
274084,
278754,
279529,
281026,
281694,
281963,
290404,
292173,
298180,
},
["Robot sanador"] = {
261531,
},
["Rascando con cuidado"] = {
261533,
261534,
},
["Lanzar barrica (Zandalari)"] = {
261535,
},
["Activador de barrica de hidromiel"] = {
261537,
},
["Llevar barrica (Zandalari)"] = {
261538,
},
["Exposición de Talanji"] = {
261541,
261549,
265711,
},
["Aliento de menta fresca"] = {
261542,
311103,
},
["Crear vial vacío"] = {
261543,
},
["Destruir vial vacío"] = {
261544,
},
["Recoger babosa"] = {
261545,
335123,
},
["Activación de recoger babosa"] = {
261546,
},
["Silencio mental"] = {
261547,
},
["Lamento de terror"] = {
261552,
261560,
261718,
1286399,
1308011,
},
["Recogiendo espuma"] = {
261554,
261555,
},
["Gravibomba 3000"] = {
261556,
261561,
261562,
261623,
261788,
},
["Cosmético - Sentarse en lo alto y hablar rompible"] = {
261557,
},
["Invocar ola de mole"] = {
261559,
},
["Marcar habitante"] = {
261569,
},
["Clear Tracking Quests"] = {
261573,
261643,
271851,
273248,
273885,
273886,
273888,
273938,
273939,
273940,
},
["Esencia fusionada"] = {
261575,
261597,
261600,
278224,
278225,
},
["Llevando un cubo de agua."] = {
261577,
},
["Juguete sobre gólem"] = {
261590,
},
["Desaparición cosmética"] = {
261596,
},
["Amenaza 200 simple"] = {
261599,
262207,
},
["Estampilla"] = {
261602,
},
["Fuego en la letrina"] = {
261603,
},
["Espíritus acuciantes"] = {
261605,
261630,
261632,
},
["Romper jaula"] = {
261606,
},
["Cartucho detonante"] = {
261608,
261609,
261611,
},
["¡Lo estás haciendo genial!"] = {
261613,
357646,
},
["Comprobación de Estampilla"] = {
261617,
},
["Cosmético - Leyendo libro pandaren (Zandalari)"] = {
261619,
},
["Subidón de miel"] = {
261620,
},
["Colocando venda"] = {
261622,
},
["Hologramizar (púrpura, 90% alfa, sin materialización)"] = {
261627,
},
["Agarre Crepuscular"] = {
261629,
},
["Haz cortante"] = {
261631,
261789,
291626,
291914,
295904,
295912,
295914,
296331,
1226680,
},
["Disparo buscador"] = {
261634,
261640,
261649,
},
["Poción de escudo de piedra"] = {
261635,
},
["Alimentar pterrordáctilo"] = {
261639,
261647,
},
["Aracnobomba 2.0"] = {
261648,
261790,
},
["Tablero de guerra de la Alianza"] = {
261654,
},
["Tablero de guerra de la Horda"] = {
261655,
},
["Filtro amoroso"] = {
261656,
},
["Resina viscosa"] = {
261658,
261660,
261662,
},
["Ritual sethrak"] = {
261661,
},
["Crear azerita robada"] = {
261663,
},
["Supresión del Vacío 2"] = {
261666,
},
["Calcinacielos machacado"] = {
261668,
},
["Marejada oscura"] = {
261669,
261670,
261672,
261674,
261675,
},
["Ráfaga de artillería"] = {
261676,
261690,
},
["Rompeterra"] = {
261677,
263114,
270411,
270414,
319292,
443499,
443500,
456254,
456256,
468626,
},
["Vorágine estigia"] = {
261679,
261680,
261681,
},
["Lanzar granada de humo"] = {
261695,
},
["Disparo de cañón de nave"] = {
261696,
},
["Pulso de relámpagos torrencial"] = {
261697,
261793,
},
["Fruta espinosa"] = {
261699,
},
["Aturdimiento cosmético"] = {
261700,
},
["Vórtice asfixiante"] = {
261701,
261770,
261771,
},
["Crédito pequeño de clasificación de correo"] = {
261702,
},
["Crédito grande de clasificación de correo"] = {
261703,
},
["Carro de carne"] = {
261705,
},
["Lanzamiento de lanza Zandalari"] = {
261709,
},
["Machaque de cabeza"] = {
261711,
},
["Soga de rápel"] = {
261721,
},
["Bote de añublo"] = {
261723,
261724,
},
["Campo de agrandamiento de abejas"] = {
261727,
261733,
261800,
},
["\"Regeneración\" de lanzallamas"] = {
261728,
},
["Preparando bengala de señalización"] = {
261729,
261736,
},
["Tajo de pala"] = {
261730,
},
["SIERRA zumbido"] = {
261731,
},
["Arena cegadora"] = {
261732,
263914,
269970,
271457,
271777,
273704,
275192,
300474,
389364,
432150,
},
["Arena asoladora"] = {
261735,
272655,
274207,
278711,
387217,
1299241,
1310302,
},
["Carga de explodium"] = {
261739,
261741,
261743,
},
["Marea cambiante"] = {
261742,
},
["Aura de soga de rápel"] = {
261744,
},
["Conducto de tempestad"] = {
261746,
261747,
},
["Láser de la muet-te"] = {
261752,
},
["Minitanque silítido"] = {
261755,
},
["Rastrear tableros de guerra"] = {
261764,
},
["Fuerza interior"] = {
261767,
261769,
272347,
},
["Velo de los loa"] = {
261768,
},
["Crédito de muerte: esencia de tormenta de jefe de PDI"] = {
261781,
},
["Apariencia de acechador de serpientes"] = {
261782,
},
["Motivar a prospector"] = {
261785,
},
["Colmillo tóxico"] = {
261798,
},
["Invocar elemental de aire inferior"] = {
261799,
},
["Lanzamiento de Hir'eek"] = {
261805,
},
["¡Evacuación!"] = {
261807,
261808,
283805,
283970,
308046,
},
["El pacto del halconero"] = {
261809,
},
["Golpe extractor"] = {
261811,
},
["Llamar a Leonard"] = {
261812,
},
["Invocar elemental de aire mayor"] = {
261813,
},
["Invocar elemental de aire superior"] = {
261814,
},
["Invocar elemental de arena inferior"] = {
261815,
},
["Invocar elemental de arena mayor"] = {
261816,
},
["Invocar elemental de arena superior"] = {
261817,
},
["Proc de Llevo puesto un amuleto"] = {
261819,
},
["Aura de Llevo puesto un amuleto"] = {
261820,
},
["Corte de sable"] = {
261827,
277399,
},
["Guardia fuerte"] = {
261828,
},
["Estado del orbe verde"] = {
261831,
},
["Gracia del halcón"] = {
261834,
},
["Dar silbato"] = {
261837,
},
["Winston herido"] = {
261839,
},
["Golpe cargado"] = {
261840,
359203,
365572,
},
["Exploración completada"] = {
261844,
},
["Abeja reina muerta"] = {
261847,
},
["Barricadas destruidas"] = {
261849,
},
["Invocar vientos"] = {
261858,
},
["Canción del destino"] = {
261859,
},
["Golpe trinchante"] = {
261861,
},
["Lanzamiento de la IA - Invocar vehículo pterrordáctilo hambriento - Fuera de la ciudad"] = {
261862,
},
["Lanzamiento de la IA - Invocar vehículo pterrordáctilo hambriento - Dentro de la ciudad"] = {
261863,
},
["Aliento fúngico"] = {
261864,
415253,
},
["Avalancha de furia"] = {
261867,
},
["Hacer una donación pequeña"] = {
261869,
},
["Hacer una donación media"] = {
261870,
},
["Hacer una donación grande"] = {
261871,
},
["Lanzar trampa"] = {
261874,
261878,
276006,
287210,
317650,
317652,
319445,
319979,
320010,
320020,
354272,
354277,
354284,
377852,
},
["Lanzamiento de la IA - Donación pequeña"] = {
261875,
},
["Lanzamiento de la IA - Donación media"] = {
261876,
},
["Lanzamiento de la IA - Donación grande"] = {
261877,
},
["Trampa de mandíbula de acero"] = {
261882,
},
["Apretando con suavidad"] = {
261890,
261891,
},
["Abrasión"] = {
261894,
},
["Encerrado en miel"] = {
261895,
},
["Fingir herida"] = {
261896,
},
["Destrozando miel"] = {
261898,
},
["Fórmula de la agresividad vudú"] = {
261899,
},
["Reforzar caparazón"] = {
261904,
},
["Cosmético - Sueño de tragadón"] = {
261905,
},
["Garras bestiales"] = {
261907,
261924,
},
["Crear vial de babosa melosa"] = {
261908,
},
["Tajo cortante"] = {
261910,
},
["Aura de escalado de Azeroth"] = {
261912,
},
["Reflejos agudos"] = {
261917,
},
["Cosmético: Fuego de escenario"] = {
261918,
},
["Cosmético: Foco de escenario"] = {
261923,
},
["Enfureciendo con vudú..."] = {
261926,
},
["Invocar a Huiteco"] = {
261930,
261937,
},
["Despejar a Huiteco"] = {
261931,
},
["Cancelar aura de Huiteco"] = {
261933,
},
["Pista de baile de la Prueba de Estilo"] = {
261935,
},
["Foco de la Prueba de Estilo"] = {
261938,
},
["Llamas de la Prueba de Estilo"] = {
261939,
},
["Punto de carga de salto"] = {
261940,
272747,
},
["Carne podrida"] = {
261942,
261945,
316281,
316283,
384953,
384961,
384974,
},
["Marcarse a uno mismo"] = {
261944,
265932,
307906,
311099,
364242,
419373,
424043,
441851,
453346,
1288334,
},
["Puño del Tigre Blanco"] = {
261947,
261977,
261978,
},
["Carga silítida"] = {
261949,
261950,
261958,
261959,
},
["Veneno de tragadón"] = {
261951,
},
["Coger a Babitas"] = {
261952,
},
["Torbellino brutal"] = {
261962,
},
["Dar equipamiento"] = {
261972,
},
["Barridos salvajes"] = {
261973,
},
["Mandíbula serrada"] = {
261976,
264209,
264210,
},
["Babitas"] = {
261981,
1224434,
},
["Ferocidad de la manada"] = {
261983,
},
["Herrero trabajando"] = {
261985,
},
["Marcar a Elsie"] = {
261987,
},
["Conversación de fracaso de La gracia del marketing"] = {
261990,
},
["Aviso de jugador"] = {
261992,
},
["Invisibilidad en misión 27 de naves de Silithus"] = {
261999,
},
["Astucia de la manada"] = {
262001,
},
["Cebo en el agua"] = {
262003,
},
["Cancelar Calmar"] = {
262005,
},
["Lleno de arpones"] = {
262008,
},
["Invocar a ciudadano hostil"] = {
262010,
},
["Pistola de grasa"] = {
262019,
267980,
280455,
463777,
463780,
},
["Empuñar Desgarrabrujas"] = {
262021,
},
["Protodraco de Gladiador aterrador"] = {
262022,
},
["Protodraco de Gladiador siniestro"] = {
262023,
},
["Protodraco de Gladiador déspota"] = {
262024,
},
["Protodraco de Gladiador blanquecino"] = {
262025,
},
["Protodraco de Gladiador verde"] = {
262026,
},
["Protodraco de Gladiador corrupto"] = {
262027,
},
["Protodraco de Gladiador dorado"] = {
262028,
},
["Out of Bounds - 02 - Summon Visual: You Were Warned"] = {
262033,
},
["Extracción de kaja'mita"] = {
262036,
},
["Desaparición del clon de Taelia"] = {
262039,
},
["Reajuste tectónico"] = {
262047,
},
["Dar patada a siluro"] = {
262049,
},
["Cañón de mano"] = {
262058,
271440,
277290,
398632,
},
["Aura de seguimiento de ermitaño de agua dulce"] = {
262059,
},
["Nocheterna"] = {
262061,
},
["Elfos del Vacío"] = {
262062,
},
["Tauren Monte Alto"] = {
262063,
},
["Draenei forjados por la Luz"] = {
262064,
},
["Escudo cargado"] = {
262066,
263628,
1227275,
},
["Locomoción por trayectoria balística"] = {
262069,
262070,
},
["Hemorragia nasal"] = {
262076,
},
["Colocando la cabeza"] = {
262077,
},
["Enlace de tótem"] = {
262081,
},
["Reconstrucción corpórea"] = {
262082,
},
["Territorio inexplorado"] = {
262086,
262087,
262088,
262141,
284674,
292374,
292375,
},
["Abandonar plataforma MAX POTENCIA"] = {
262091,
},
["Inhalar vapores"] = {
262092,
},
["Trocear carne"] = {
262093,
262095,
},
["Esencia de tormenta"] = {
262103,
287111,
293271,
293280,
293283,
293284,
293285,
293295,
293297,
293300,
293366,
},
["Coger corazón"] = {
262104,
},
["Marcar aliados"] = {
262106,
},
["Destierro del reino de la muerte"] = {
262109,
262148,
},
["Maestría: Heridas profundas"] = {
262111,
},
["Llamando a la tormenta"] = {
262113,
262116,
262184,
},
["Misión completada: Nos vemos"] = {
262118,
},
["Polvo de ilusión enriquecido"] = {
262119,
},
["Polvo de ilusión ligero"] = {
262120,
},
["Atados juntos"] = {
262121,
},
["Desaparición de invocaciones y actualización de fase"] = {
262123,
},
["Cosmético - Amar brutosaurio"] = {
262124,
},
["Aguijón múrloc"] = {
262126,
},
["Ráfaga de ascuas"] = {
262127,
},
["Bramido de tragadón"] = {
262129,
},
["Estertor mortal"] = {
262131,
},
["Amaka devorada"] = {
262132,
},
["Salto sobre jefa tragadón"] = {
262133,
262134,
262135,
262137,
},
["Soltar a los tragadones"] = {
262136,
},
["Garras famélicas"] = {
262142,
262143,
1306333,
1306335,
1306338,
1306341,
1306342,
},
["Acorator"] = {
262150,
315961,
315962,
},
["Abandonar conversación"] = {
262160,
},
["Ver otro"] = {
262163,
},
["Invocar enjambrista de sangre"] = {
262167,
},
["Mordedura de lobo espectral"] = {
262168,
277059,
},
["Terror de sangre"] = {
262171,
},
["Sin regeneración de maná"] = {
262173,
1226737,
},
["Romper servidor"] = {
262175,
},
["Hacia la tormenta"] = {
262177,
},
["Chistera"] = {
262182,
262273,
455574,
1305997,
},
["Pergamino de sanación"] = {
262194,
},
["Botas de velocidad"] = {
262195,
},
["Tenacidad de la manada"] = {
262197,
},
["Amoroso enorme"] = {
262204,
},
["Activar/desactivar interacción"] = {
262209,
},
["Cólera de Rezan"] = {
262210,
},
["Invocaciones de sangre"] = {
262212,
262214,
262215,
},
["Zarcillos aplastantes"] = {
262216,
},
["Quitar"] = {
262217,
262218,
276923,
449262,
},
["Orden de sangre"] = {
262219,
},
["Activar/desactivar fase de Talanji"] = {
262223,
262224,
},
["Maldición robamentes"] = {
262229,
},
["Cegado por la Luz"] = {
262250,
341701,
345263,
1230926,
},
["Terror destrozador"] = {
262255,
262256,
},
["Carne cocinada"] = {
262257,
},
["Suero de transfiguración"] = {
262259,
263066,
466901,
},
["Elemental de miel"] = {
262261,
},
["Sangre volátil"] = {
262263,
273652,
274413,
1225044,
1225046,
1226528,
},
["Compuesto cáustico"] = {
262266,
262268,
262270,
1214735,
1214736,
1214737,
},
["Vapuleo terrible"] = {
262274,
262277,
},
["Lo que opino de ti"] = {
262275,
},
["Vitalidad de la marea"] = {
262276,
},
["Mortero de Stromgarde"] = {
262279,
262884,
275761,
},
["Carga de conmoción"] = {
262282,
262284,
262287,
281621,
463785,
463786,
463790,
463796,
},
["Pisotón de onda de choque"] = {
262288,
},
["Misión de rastreo"] = {
262290,
277319,
277320,
277321,
277322,
277323,
277324,
277325,
277326,
277327,
277328,
277329,
277393,
277830,
277831,
277832,
277833,
277834,
277835,
277836,
277837,
277838,
277839,
277840,
277841,
277842,
277843,
277844,
277845,
277846,
277847,
277848,
277849,
277850,
277851,
277852,
277853,
277854,
277855,
277856,
277857,
277858,
277859,
277860,
277861,
278276,
278279,
278280,
278281,
281261,
281267,
281268,
281269,
281270,
281271,
281272,
281273,
281274,
281275,
281276,
281277,
281278,
281279,
281280,
281281,
281282,
281283,
281284,
281511,
281512,
281513,
303424,
309049,
309050,
312116,
317233,
332198,
332588,
343829,
343926,
343943,
345776,
345777,
345778,
345779,
350866,
350867,
350868,
350869,
350870,
366093,
366094,
366095,
366096,
366806,
366807,
366808,
366809,
377997,
399940,
400630,
400632,
435105,
473042,
1221476,
1281070,
},
["Regurgitación putrefacta"] = {
262291,
262292,
},
["Controlador de energía de quimera"] = {
262293,
},
["Tragadón de carga"] = {
262297,
},
["Teletransporte a Avanzada de los Buscadores"] = {
262312,
293678,
},
["Miasma maloliente"] = {
262313,
274408,
274409,
},
["Paroxismo pútrido"] = {
262314,
274417,
},
["Hojas inmundas"] = {
262316,
262326,
277223,
277224,
},
["Extraer pluma de raptor volador"] = {
262320,
},
["Extraer pellejo de ciervo"] = {
262321,
},
["Clamatormentas a tiempo parcial"] = {
262324,
},
["La tormenta se desvanece"] = {
262329,
},
["Golpeado por la tormenta"] = {
262330,
},
["Yelmo de Baine"] = {
262331,
},
["Acechasangre"] = {
262336,
262343,
},
["Última pregunta - Negociar la información"] = {
262344,
},
["Pulso estático"] = {
262347,
300494,
434604,
434611,
434612,
},
["Deflagración de mina"] = {
262348,
275096,
279826,
463740,
470687,
},
["Tótem corruptor"] = {
262351,
},
["Skydive Blackout Area Trigger Marker"] = {
262358,
},
["Esencia tentadora"] = {
262364,
},
["Buscar vainas maduras"] = {
262368,
},
["Consumir corrupción"] = {
262370,
},
["Invocar fragmentos de pilar"] = {
262373,
},
["Misil de fragmento de pilar"] = {
262374,
},
["Montar en demoledor"] = {
262376,
265117,
},
["Frenesí fétido"] = {
262378,
},
["Desaparición de fragmentos"] = {
262381,
},
["Colocar mina reptadora"] = {
262382,
262383,
262384,
},
["Repulsión de azerita"] = {
262385,
},
["Festín grotesco"] = {
262390,
262393,
262411,
},
["Canalización de las Sombras V2"] = {
262394,
275020,
286727,
},
["Mirada de perturbación"] = {
262407,
262408,
},
["Golpe de machacador"] = {
262415,
262444,
},
["Machacador terráneo"] = {
262420,
},
["Llevar leña"] = {
262422,
317350,
},
["Haz de hidromiel"] = {
262429,
267465,
},
["Salto a propulsión"] = {
262430,
262435,
262436,
},
["Indumentaria: vestiduras de suplicio mental"] = {
262431,
},
["Indumentaria: armadura de rencor de la tundra"] = {
262432,
},
["Indumentaria: atuendo de centinela carmesí"] = {
262433,
},
["Indumentaria: placas espináurea"] = {
262434,
},
["Idioma shalassiano"] = {
262439,
},
["Montar en bote"] = {
262440,
},
["Subir en bote Zandalari"] = {
262441,
},
["Oficina del Jefe de Correos"] = {
262442,
},
["Invocar bote"] = {
262443,
270682,
271790,
},
["Llevando bombas fétidas"] = {
262445,
},
["Caldera vudú"] = {
262446,
},
["Círculo de selección de objetivo"] = {
262448,
},
["Desaparición de Rastakhan"] = {
262450,
262598,
},
["Activador de área de Rastakhan"] = {
262451,
262599,
},
["Idioma thalassiano - Alianza"] = {
262454,
},
["Sonido de avión de entrega de suministros aéreos"] = {
262457,
},
["Muerto"] = {
262458,
265629,
405307,
408284,
415697,
440307,
456679,
},
["Finalización de El Gran Cazador"] = {
262459,
262460,
},
["Aura de Vis de Rastakhan"] = {
262461,
},
["Cancelar aura de Vis de Rastakhan"] = {
262462,
},
["¡LANZALLAMAS!"] = {
262463,
262471,
},
["Bomba de fragmentación explotamática"] = {
262464,
262469,
262470,
},
["Friebichos"] = {
262465,
269305,
},
["Búnker portátil de los Jinetes Férreos"] = {
262467,
262578,
262585,
},
["Invocar gusano pequeño"] = {
262468,
},
["Engendro de gusano"] = {
262474,
262475,
},
["Llamada para... Perlatriste"] = {
262476,
278239,
},
["Llamada para... Mugambala"] = {
262477,
278394,
},
["Validar Perlatriste"] = {
262479,
},
["Validar Rastari"] = {
262480,
},
["Abandonar Rastari"] = {
262481,
},
["Abandonar Perlatriste"] = {
262482,
},
["Mirada de Jarkadiax"] = {
262492,
262549,
},
["Armadura sagrada de Sur'jan"] = {
262496,
},
["Daga ritual de Sur'jan"] = {
262498,
262519,
},
["Rugido cacofónico"] = {
262503,
335250,
382954,
},
["Buscacorazones de azerita"] = {
262510,
262513,
262515,
262516,
281534,
},
["Oteador experimentado"] = {
262518,
},
["Marcar habitante de suburbio"] = {
262520,
},
["Eyector explosivo automático"] = {
262523,
},
["Eyectar explosivo"] = {
262524,
296959,
296973,
},
["Invocar habitante de suburbio"] = {
262527,
},
["Acompañar a Gonk"] = {
262529,
262842,
},
["Lanzar falcón"] = {
262530,
262553,
263339,
263340,
263355,
},
["Sujetar falcón"] = {
262531,
262532,
262626,
263337,
263342,
},
["Bomba de agujero negro"] = {
262534,
262535,
262536,
262601,
},
["Invocar falcón"] = {
262550,
313620,
},
["Forma de ankylodón"] = {
262551,
},
["Forma de colmisable"] = {
262552,
287362,
},
["Invocar a Rastakhan"] = {
262555,
274243,
279795,
279796,
279808,
},
["Actitud provocadora"] = {
262560,
},
["Cancelación de aura de invocación de Rastakhan y desaparición de invocaciones"] = {
262561,
},
["Gral se marcha"] = {
262562,
},
["Burbuja flotante"] = {
262566,
},
["Sombrero de mercader trol"] = {
262567,
262583,
},
["Alijo mortal: invocar anzuelo"] = {
262570,
262651,
262704,
278520,
},
["Invocar a Bailey"] = {
262572,
},
["Cancelar cuerda"] = {
262576,
453125,
},
["Lanzar conejo"] = {
262579,
262584,
262586,
},
["¡Comienzo del duelo!"] = {
262581,
262754,
},
["Canalización de Sanar espíritu - Costa Hirviente"] = {
262582,
},
["Abandonar búnker portátil de los Jinetes Férreos"] = {
262587,
},
["Floritura"] = {
262590,
262785,
373628,
},
["Morder brutosaurio de caravana"] = {
262592,
},
["Liebre colgante"] = {
262595,
},
["Armadura hendida"] = {
262600,
},
["Sujetando el mástil superior"] = {
262602,
},
["Cancelar aura de duelo"] = {
262603,
},
["Haz de cefirium"] = {
262607,
262616,
},
["Extinguiendo..."] = {
262609,
},
["Atarraya"] = {
262610,
276096,
358642,
},
["Bomba de aceite"] = {
262611,
262615,
},
["Escudo de cruzado"] = {
262617,
},
["Explosión de céfiro"] = {
262619,
262621,
},
["Mantener invocación: Mankrik"] = {
262620,
},
["Cancelar invocación: Mankrik"] = {
262623,
},
["Espíritus elementales"] = {
262624,
262629,
262717,
},
["Vial de ácido"] = {
262625,
284273,
},
["Invocar \"gemelo\""] = {
262633,
},
["Epílogo de Silithus de la Alianza"] = {
262638,
},
["Epílogo de Silithus de la Horda"] = {
262640,
},
["Expulsar a pasajero"] = {
262643,
},
["Duelo inicial preparado"] = {
262645,
},
["Robar sombrero de mercader"] = {
262646,
},
["Alijo mortal: desaparición de anzuelo"] = {
262654,
},
["Forma de pterrordáctilo"] = {
262657,
265524,
},
["Finalización del robo del gran sombrero"] = {
262659,
262660,
},
["Invocar a Hank"] = {
262662,
262864,
},
["Repelido"] = {
262664,
262726,
431278,
465855,
465857,
},
["Pasar por la quilla"] = {
262673,
262674,
262677,
262678,
278540,
},
["Tormento psíquico"] = {
262682,
262685,
262693,
},
["BombaBot 9000"] = {
262688,
262702,
},
["Gran final"] = {
262695,
262853,
465165,
465167,
466203,
472293,
472294,
1214182,
1214183,
},
["Hank está cerca"] = {
262705,
},
["Barrica está cerca"] = {
262706,
},
["Separación de señuelo de Vértigo"] = {
262707,
},
["Alijo mortal: invocar sedal"] = {
262709,
262710,
278521,
},
["Invocar a Gonk"] = {
262711,
},
["Invocar vástago de Gonk 1"] = {
262716,
},
["Invocar vástago de Gonk 2"] = {
262718,
},
["Acometida tenebrosa"] = {
262719,
277468,
277523,
},
["Marcar duelista"] = {
262720,
},
["Cadena estática de cefirium"] = {
262722,
262725,
},
["Alijo mortal: desaparición de sedal"] = {
262724,
275262,
},
["Recordando"] = {
262729,
262730,
283185,
283803,
},
["Detectar jabaespín"] = {
262731,
},
["Reparando demoledor"] = {
262740,
262747,
},
["Los raptores defienden a Zajera"] = {
262746,
},
["Llave inglesa grande"] = {
262753,
262781,
285196,
285197,
},
["Sin experiencia"] = {
262759,
292242,
},
["Casco de minero"] = {
262763,
},
["Pterrordáctilo estridente"] = {
262764,
},
["Alertar a los moradores"] = {
262768,
},
["Marcar prole"] = {
262770,
265947,
},
["Esclavizar esclavos de guerra trols de sangre"] = {
262776,
},
["¡Desequilibrado!"] = {
262777,
},
["Marcar asiento final"] = {
262778,
},
["Equipar rifle"] = {
262784,
1220876,
},
["Cabeza de burbuja"] = {
262790,
},
["Latigazo mental"] = {
262794,
1215916,
},
["Ormhun elegido"] = {
262796,
},
["Yunque elegido"] = {
262798,
},
["Cría de pterrordáctilo"] = {
262800,
262819,
265945,
},
["Glóbulo parasitario"] = {
262804,
262811,
262908,
262937,
262940,
268884,
},
["Rechazo de Gonk"] = {
262805,
},
["Acólita Mali"] = {
262806,
262807,
},
["Solitario: volver al nido"] = {
262808,
},
["Invocar a Hareth"] = {
262812,
},
["Invocar a Barry"] = {
262814,
},
["Invocar a Saraleigh"] = {
262815,
},
["Alimentar dinosaurio"] = {
262816,
266016,
266089,
},
["Invocar a Pescapán"] = {
262817,
},
["Misión genérica: Detección de invisibilidad 1"] = {
262822,
},
["Invocar custodio"] = {
262825,
269454,
460689,
},
["Marcar custodio"] = {
262826,
262830,
},
["Lluvia de peces"] = {
262827,
262828,
},
["Marcar duelista para el final"] = {
262829,
},
["Mankrik ve a Poká"] = {
262831,
},
["Abandonar El robo del gran sombrero"] = {
262832,
},
["Rescatar a Pa'ku"] = {
262834,
},
["Activar viaje de Mankrik"] = {
262836,
},
["Invocar tornado de libros"] = {
262855,
},
["Ordenar movimiento del torbellino"] = {
262857,
262873,
262874,
267072,
},
["Punición mejorada"] = {
262861,
},
["Sostener comida y bebida"] = {
262862,
},
["Engendrar coloso"] = {
262868,
262870,
},
["Corte de papel"] = {
262875,
},
["Lanzar el sedal"] = {
262883,
275232,
275733,
275735,
275749,
},
["Pellejo maligno"] = {
262885,
},
["Cerrar el trato"] = {
262887,
262909,
275235,
},
["Lanzar pluma"] = {
262890,
},
["Lanzar papel"] = {
262894,
},
["Alijo mortal: invocar plomo"] = {
262895,
262914,
278522,
},
["Preparado para saltar"] = {
262896,
},
["Pf"] = {
262897,
262913,
},
["Alijo mortal: desaparición de plomo"] = {
262899,
275603,
278774,
281336,
},
["Pf, pf"] = {
262900,
262901,
},
["Marcar guardián de la granja de abejas al morir"] = {
262915,
},
["Marcar a Ancel en el descubrimiento de la granja"] = {
262927,
},
["Llevar rocas"] = {
262928,
263662,
267664,
1229416,
},
["Escamas regenerativas"] = {
262929,
},
["Acometida tóxica"] = {
262938,
262939,
},
["Residuos tóxicos"] = {
262941,
262942,
},
["Llamar a la marea"] = {
262945,
262953,
262957,
262959,
},
["Sintetizar legendario"] = {
262946,
},
["Inyección de azerita"] = {
262947,
},
["Toque"] = {
262948,
},
["Fase de Yazma"] = {
262950,
},
["Último aliento de Shadra"] = {
262951,
262952,
},
["Beso de alabilis"] = {
262960,
},
["Aturdido."] = {
262964,
265396,
280372,
347999,
},
["Barrera de sangre"] = {
262980,
269185,
269281,
322759,
322766,
322773,
323482,
329840,
329849,
329852,
373724,
},
["Conjurar relámpagos"] = {
262983,
309717,
309727,
},
["Invocar Enciclopedia antagónica"] = {
262985,
},
["Invocar libro de hechizos animado"] = {
262986,
},
["Dinamita imbuida de azerita"] = {
262990,
263796,
},
["Antorcha ardiente"] = {
262991,
262992,
268808,
280141,
},
["Torbellino de páginas"] = {
262994,
},
["Obsequio de las profundidades"] = {
262997,
303587,
},
["Marcar a Ancel en babosa glotona"] = {
263001,
},
["Herrería clásica"] = {
263004,
},
["Herrería de Terrallende"] = {
263005,
264436,
264437,
},
["Herrería de Rasganorte"] = {
263006,
264438,
264439,
},
["Herrería de Cataclysm"] = {
263007,
264440,
264441,
},
["Herrería de Pandaria"] = {
263008,
264442,
264443,
},
["Herrería de Legion"] = {
263010,
264446,
264447,
},
["Llevando moneda"] = {
263014,
},
["Ingenio de prisión"] = {
263022,
},
["Cancelar llevando moneda"] = {
263024,
},
["Finalización de Por el camino de los loa"] = {
263025,
263026,
},
["Mirada de fatalidad"] = {
263027,
312118,
},
["Conversación: Primer montón de tierra retirado"] = {
263034,
268806,
},
["Ruptura de colmena de Silbaflor"] = {
263036,
},
["Alimentar azotasangre"] = {
263042,
},
["Retirar bombas fétidas"] = {
263050,
},
["Tótem de cólera explosiva"] = {
263067,
263083,
},
["Llevar escudo"] = {
263076,
},
["Esclavo mental"] = {
263077,
269691,
273401,
277498,
290743,
298069,
298267,
300054,
},
["Toxina de azotadora"] = {
263080,
389033,
425528,
},
["Canalizar rayo de fuego"] = {
263084,
},
["Experimentación alquímica"] = {
263086,
264309,
},
["Manipulador titánico"] = {
263088,
},
["Llevando bota"] = {
263090,
},
["Sin botas"] = {
263097,
},
["Soplete"] = {
263103,
263105,
466906,
466907,
},
["Robar botas de Nesingwary"] = {
263104,
},
["Grimorio del otro lado"] = {
263111,
},
["Llevar pergaminos"] = {
263118,
310753,
328845,
},
["Lanza de cazador"] = {
263120,
},
["Lanzamiento de lanza Furiarena"] = {
263122,
},
["Llamar tentáculo"] = {
263123,
263124,
},
["Oscuridad emergente"] = {
263127,
265451,
265452,
265454,
265530,
265558,
265559,
265560,
267350,
268916,
271030,
271032,
271035,
274730,
275084,
275925,
297822,
297872,
297875,
297880,
306765,
306766,
306767,
},
["Invocar a Rhan'ka"] = {
263130,
},
["Maestría: Vínculo de espíritu"] = {
263135,
459722,
459726,
},
["Plátano gigante (mano derecha)"] = {
263136,
},
["Cráneo de Zulsan (mano izquierda)"] = {
263137,
},
["Liberar espíritu encadenado"] = {
263158,
},
["Tótem Puapétrea"] = {
263173,
263174,
},
["Abandonar El Gran Cazador"] = {
263175,
},
["Puapétrea"] = {
263180,
263185,
263189,
},
["Llevar piedra"] = {
263184,
263203,
282906,
298319,
409788,
},
["Flanker's Advantage [NYI]"] = {
263186,
},
["Aluvión de minería"] = {
263199,
263211,
},
["Lanza de roca"] = {
263202,
271579,
1215934,
1215943,
},
["Despertar espiritual"] = {
263204,
392051,
392066,
1270375,
},
["Acceso denegado"] = {
263205,
1257536,
},
["Dardo entumecedor"] = {
263206,
277356,
},
["Marcar guardián de Rhan'ka"] = {
263210,
263273,
},
["Barrera tectónica"] = {
263215,
},
["Prisión de moneda maldita"] = {
263219,
},
["Marca del Dios de la Sangre"] = {
263224,
},
["Sangre pútrida"] = {
263225,
263227,
263334,
269301,
269303,
300965,
},
["La colmena picarena se rompe"] = {
263232,
},
["Hoja arqueada"] = {
263234,
},
["Pergamino de flotar"] = {
263241,
},
["Obtener recuerdo"] = {
263251,
},
["Lanzamiento de gesta de extracción de Ventormenta"] = {
263252,
342623,
},
["Conducción"] = {
263256,
263371,
263374,
},
["Flema de esquisto"] = {
263262,
},
["Acuclillarse"] = {
263272,
1235022,
},
["Pedir prestado"] = {
263282,
},
["Poderío de sangre"] = {
263284,
},
["Ráfaga de fénix"] = {
263285,
264404,
},
["Sostener fronda de palmera"] = {
263286,
},
["Invocar bestia de mimbre"] = {
263293,
263294,
263299,
},
["Abandonar MEMO"] = {
263302,
},
["Abandonar meca"] = {
263303,
264649,
264744,
},
["Conversación: Historia del desierto"] = {
263305,
},
["Parloteo aturdidor"] = {
263307,
},
["Enviar evento - Rhan'ka salta fuera de su escondite"] = {
263311,
},
["Montar en águila"] = {
263312,
273183,
1258004,
},
["Masa ondulante"] = {
263320,
263321,
263326,
271953,
},
["Pedir a los personajes con misión del bosque del sur que se muevan"] = {
263322,
},
["Miel destrozada"] = {
263324,
},
["Conversación: Templo avistado"] = {
263327,
},
["Liberar a Sam Robinson"] = {
263329,
},
["Amarrado"] = {
263330,
333229,
337114,
337727,
347929,
347930,
},
["Invocar diluvio encadenado"] = {
263331,
},
["Entrar en fase del reino de la muerte"] = {
263332,
},
["Halconería"] = {
263343,
},
["Vacío oscuro"] = {
263346,
391450,
},
["Marcar ubicación de robot alarma "] = {
263348,
},
["Maldición de bruja"] = {
263352,
},
["Disparando..."] = {
263353,
},
["Señal a los cañones"] = {
263356,
},
["Círculo de los Elementos"] = {
263357,
275109,
},
["Visión de calor"] = {
263359,
},
["Activador general 3 a objetivo actual"] = {
263363,
},
["Activador general 6 a objetivo actual"] = {
263364,
},
["Un repique del trueno"] = {
263365,
},
["Enviar evento - Engendrar espíritus"] = {
263366,
},
["Regurgitación espantosa"] = {
263367,
263380,
263384,
},
["Recurso"] = {
263369,
1284946,
},
["Tomándose un descanso"] = {
263370,
},
["Matriz de poder"] = {
263372,
263418,
263420,
263426,
263433,
274174,
274559,
274566,
},
["Depositar matriz de poder"] = {
263373,
},
["Rompible purificando de pie 01"] = {
263379,
},
["Pulso de alarma de alarmabot"] = {
263381,
266996,
},
["Teletransporte a: Las Mazmorras"] = {
263386,
269934,
},
["Acometida en arco"] = {
263389,
263391,
263424,
263425,
263432,
263751,
274322,
274342,
},
["Canal de agua"] = {
263390,
269328,
269329,
269330,
269346,
269386,
271314,
277994,
299063,
},
["Lanzamiento de cuerno"] = {
263398,
375058,
},
["Leer más"] = {
263400,
},
["Palo de fuego"] = {
263401,
267517,
},
["Impacto de palo de fuego"] = {
263403,
},
["Reserva"] = {
263404,
},
["Crisálida gelatinosa - Obsoleta"] = {
263407,
},
["Piedra canela"] = {
263411,
},
["Lanzar matriz de poder"] = {
263416,
},
["Contador de jugador de enjambre de langostas"] = {
263422,
},
["Bloquear mandíbula"] = {
263423,
},
["Generar langostas"] = {
263428,
263430,
263431,
},
["Fisiología imperfecta"] = {
263436,
273214,
},
["Núcleo eléctrico"] = {
263445,
263448,
},
["Marca de muñeco"] = {
263451,
},
["Hechizo de misión"] = {
263465,
},
["Alma sacrificada"] = {
263469,
},
["Invocar a Wrex"] = {
263470,
},
["Invocar criatura"] = {
263480,
263486,
},
["Explosión de recreación"] = {
263482,
263503,
263504,
267761,
269439,
273251,
281444,
},
["Invocar alimaña (conejo)"] = {
263488,
},
["Invocar monstruo (babosa melosa)"] = {
263490,
},
["Modificación de escala -60%"] = {
263498,
},
["Activar conducto"] = {
263499,
1238924,
1238928,
},
["Visión de Pozo de las Sombras"] = {
263500,
},
["Recopilar información"] = {
263505,
1230233,
},
["Dominio de las olas"] = {
263509,
},
["Interactuar con tubería de las cloacas"] = {
263522,
263523,
263524,
},
["La ciudad de oro"] = {
263525,
263526,
291619,
},
["Tiro inesperado"] = {
263529,
},
["Bot AI Leader Advert"] = {
263532,
},
["Carga rauda"] = {
263533,
},
["Corriente reforzadora"] = {
263534,
263541,
269641,
269642,
},
["Recoger tinta"] = {
263538,
263543,
},
["Forma de agua"] = {
263545,
},
["Espectadores de circuito de entrenamiento de cuernoatroz"] = {
263547,
},
["Recoger sujeción de tinta"] = {
263548,
},
["Invocar máscota de máscara de sangre"] = {
263549,
},
["Modificación de escala -75%"] = {
263551,
},
["Desaparición de medusa"] = {
263559,
},
["Corcel presto"] = {
263560,
},
["Se puede atraer"] = {
263568,
},
["Llevar una señal"] = {
263582,
},
["Agarrar comida"] = {
263584,
420252,
420315,
},
["Estampida machacadora"] = {
263588,
270823,
},
["Comida podrida"] = {
263592,
268287,
356482,
359222,
},
["Flagelo maldito"] = {
263596,
},
["Medidas desesperadas"] = {
263601,
300088,
458718,
},
["Maldición aplastante"] = {
263604,
},
["Montar en kodo"] = {
263606,
},
["¡Emboscada!"] = {
263608,
322055,
322056,
322058,
322059,
332414,
332416,
332417,
1272296,
},
["Invocar kodo de guerra"] = {
263609,
},
["Anulación de animación"] = {
263611,
263612,
},
["Prerrogativa del rey"] = {
263613,
263615,
},
["Conversación: Raal y Loti"] = {
263614,
263625,
},
["Lobo loco"] = {
263616,
263618,
263620,
},
["Restaurando gema de clamacielos"] = {
263619,
267376,
},
["Cenizas de Theramore"] = {
263623,
},
["Enmascarar muerte"] = {
263624,
},
["Mirada invernal"] = {
263626,
},
["Excavando"] = {
263632,
267499,
267500,
291447,
315350,
403456,
408911,
411817,
413411,
413542,
421122,
421310,
432613,
432620,
446077,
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
464613,
464631,
467704,
},
["Avatar del desierto"] = {
263633,
263851,
},
["Soltar comida"] = {
263634,
},
["Tendedero"] = {
263635,
263636,
263637,
},
["Retirar comida podrida"] = {
263645,
},
["Ping Villager"] = {
263649,
},
["Maldición de la bruja: Salamandra"] = {
263652,
},
["Sangre enturbiada"] = {
263657,
263659,
263667,
263669,
263688,
265385,
277155,
},
["Favor de la bruja: Excelencia"] = {
263664,
264815,
},
["Ventilador"] = {
263673,
},
["Tablilla de Sulthis #1"] = {
263674,
},
["Nutrientes"] = {
263675,
},
["Tablilla de Sulthis #2"] = {
263676,
},
["Tablilla de Sulthis #3"] = {
263677,
},
["Tablilla de Sulthis #4"] = {
263678,
},
["Tablilla de Sulthis"] = {
263680,
},
["Remedio herbario"] = {
263681,
},
["Despejar misiones"] = {
263683,
284187,
311763,
323458,
},
["Patrón alfa de lanzamiento de plátano"] = {
263684,
},
["Veneno asfixiante"] = {
263685,
},
["Enfermedad debilitante"] = {
263690,
},
["Ciencia de primate"] = {
263696,
263699,
263702,
},
["Cuernoatroz Zandalari"] = {
263707,
},
["Favor de la bruja: Entereza"] = {
263708,
264811,
},
["Abandonar canales"] = {
263709,
},
["Cancelar pergamino de la Mano del Destino"] = {
263710,
},
["Maldición de la bruja: Embriaguez"] = {
263721,
264812,
},
["Columna de humo"] = {
263744,
},
["Engendrar misil"] = {
263748,
263755,
311348,
311349,
},
["Barrera de Talanji"] = {
263750,
},
["Engendrar esbirro"] = {
263753,
},
["Invocar al maestro Ashton"] = {
263760,
},
["Dardo de inoculación"] = {
263762,
},
["Invocar al aprendiz Marten Webb"] = {
263767,
},
["Rotating Ring"] = {
263769,
},
["Ring Head"] = {
263770,
},
["Sujetando cajón"] = {
263771,
299356,
407149,
},
["Presencia intimidatoria"] = {
263781,
288641,
288642,
288644,
288653,
288654,
310392,
},
["Rugido agorero"] = {
263789,
},
["Alcance ancestral"] = {
263790,
382732,
},
["Quemadura de relámpago"] = {
263792,
},
["Fase de entrada de Reino de la Muerte"] = {
263802,
},
["Cataplasma medicinal"] = {
263811,
},
["Tormenta de flechas"] = {
263814,
},
["Reducción de pérdida de durabilidad"] = {
263815,
},
["Dejar de ser un fideo"] = {
263816,
},
["Alas vigorosas"] = {
263818,
},
["Invocar triciclo de guerra"] = {
263820,
},
["Incapacitado"] = {
263822,
329508,
465696,
1225131,
1225842,
1301391,
},
["Explosión desmesurada"] = {
263824,
},
["Quemar estandarte de guerra"] = {
263827,
},
["Canalización de haz de azerita"] = {
263830,
},
["Favor de la bruja: Ira"] = {
263831,
264814,
},
["Favor de la bruja: Vitalidad extra"] = {
263833,
264813,
},
["Engendro de portavoz de la muerte"] = {
263835,
},
["Mordedura furiosa"] = {
263840,
303183,
},
["Trampa terrestre de servidor de mimbre"] = {
263844,
},
["Picadura tóxica"] = {
263858,
},
["Escudo de escamas"] = {
263865,
},
["Piel de obsidiana"] = {
263867,
306005,
306070,
314803,
314907,
315198,
316651,
},
["Erizar"] = {
263869,
},
["¡Por aquí!"] = {
263870,
265379,
},
["Voluntad de la Reina"] = {
263872,
},
["Argucia de dragón"] = {
263887,
},
["Paliza frenética"] = {
263889,
263893,
},
["Reteniendo"] = {
263894,
272896,
272897,
},
["Purificando infección"] = {
263895,
},
["Lanzamadera"] = {
263897,
},
["Rasguño dentado"] = {
263899,
},
["Presteza serpentina"] = {
263904,
},
["Tajo marcador"] = {
263905,
},
["Terror del Horado"] = {
263906,
},
["Hoja con polvo de azerita"] = {
263909,
263919,
},
["Indocilidad"] = {
263920,
263921,
},
["Trampa inmóvil de servidor de mimbre"] = {
263923,
},
["Estático"] = {
263924,
},
["Pelaje grueso"] = {
263926,
263934,
275573,
},
["Agarre maldito"] = {
263928,
},
["Raíces con púas"] = {
263929,
263930,
263931,
263932,
},
["Espalda plateada"] = {
263938,
263939,
},
["Aguas vivientes"] = {
263944,
},
["Invocar a leñador enredado"] = {
263955,
},
["Energías inestables"] = {
263956,
},
["Hadotoxina"] = {
263957,
},
["Nudo de serpientes"] = {
263958,
263964,
1290029,
1290030,
1290031,
},
["Salva de almas"] = {
263959,
335783,
},
["Velas de amparo"] = {
263961,
264027,
},
["Protección resonante"] = {
263962,
269279,
270568,
},
["Invocar a O'no"] = {
263973,
},
["Desaparición de O'no"] = {
263974,
},
["Azerita potenciada"] = {
263978,
270813,
271993,
275765,
},
["Coalescencia"] = {
263980,
450529,
452058,
452168,
469101,
1257987,
1277686,
1292919,
1292922,
},
["Oleada de veneno"] = {
263982,
263983,
263985,
263986,
263988,
1287330,
1298376,
1298377,
1298378,
1298379,
1298386,
1298388,
1300451,
1300452,
1300453,
1300457,
1300458,
1300459,
1309406,
1309412,
1315241,
},
["Remolino elemental"] = {
263984,
268953,
268954,
268955,
268956,
270667,
},
["Escuchar mi llamada"] = {
263987,
271681,
271685,
271686,
443444,
},
["Invocar a la Cólera"] = {
263990,
},
["Matemáticas teóricas"] = {
263991,
},
["Reubicar"] = {
263992,
263997,
264298,
264300,
347427,
353219,
354263,
354264,
367351,
417944,
417952,
417954,
418020,
418021,
418022,
427812,
1252702,
},
["Muerte acechante"] = {
264000,
},
["François"] = {
264001,
},
["Obsequio oscuro"] = {
264006,
},
["Traslación de alma"] = {
264007,
},
["Zandalar Finale Scenario Launch"] = {
264009,
},
["Skeleton Freeze State"] = {
264011,
264097,
},
["Flujo de torrente"] = {
264015,
264016,
454526,
454528,
454529,
454530,
454531,
},
["Poner botas"] = {
264018,
},
["Montar en raptor"] = {
264019,
267373,
285742,
285743,
286011,
286012,
286020,
286025,
286138,
286139,
286580,
286588,
286971,
},
["Vaina de marea"] = {
264025,
268280,
},
["Mantener invocación: O'no"] = {
264030,
},
["Robot médico"] = {
264031,
},
["Enjambre trepador"] = {
264032,
264033,
264039,
279732,
},
["Montar en Winston"] = {
264036,
},
["Lanzamiento inverso de montar en Winston"] = {
264037,
},
["Espinas desarraigadas"] = {
264040,
},
["Retirada con señuelo sombrío"] = {
264045,
},
["Estabilizando elemental"] = {
264046,
},
["Comprobar"] = {
264048,
304378,
326953,
327044,
327861,
355690,
383378,
416077,
437024,
444765,
444766,
1262934,
1262938,
},
["Retirar a elemental de magma"] = {
264051,
},
["AI Cast - Spy on Korthek"] = {
264054,
},
["Golpe de alma"] = {
264057,
267964,
},
["Brutosaurio de caravana poderoso"] = {
264058,
},
["8.0 PH Reputation - Nazmir"] = {
264060,
},
["8.0 PH Reputation - Zuldazar - FIX FACTION"] = {
264061,
},
["8.0 PH Reputation - Vol'dun"] = {
264062,
},
["8.0 PH Reputation - Tiragarde"] = {
264063,
},
["Grant Clue Credit"] = {
264065,
},
["8.0 PH Reputation - Drustvar"] = {
264066,
},
["King Freeze State"] = {
264068,
},
["8.0 PH Reputation - Stormsong"] = {
264069,
},
["Frenesí de hacha"] = {
264070,
264074,
264075,
},
["AI Regen / Crit"] = {
264071,
413873,
420130,
420181,
430526,
430779,
458019,
472912,
1232713,
},
["8.0 PH Reputation - Tortollan"] = {
264072,
},
["8.0 PH Reputation - Magni"] = {
264073,
},
["8.0 PH Reputation - War Effort - Horde"] = {
264076,
},
["8.0 PH Reputation - War Effort - Alliance"] = {
264077,
},
["Latigazo aterrador"] = {
264078,
},
["Pergamino misterioso"] = {
264081,
265708,
},
["Tajo con cuerno"] = {
264084,
},
["Desatar el infierno"] = {
264090,
264275,
},
["Gafas de corgi ultracalibradas"] = {
264091,
},
["Kill Credit: Korthek Meeting"] = {
264093,
},
["Inicio de escena de cliente"] = {
264095,
},
["Especialista en armas"] = {
264096,
},
["Cabezazo poderoso"] = {
264098,
},
["Ola de fuego"] = {
264099,
264282,
395557,
395558,
},
["Carga de ola"] = {
264101,
264102,
264155,
274260,
274261,
313169,
313170,
318068,
462234,
462235,
462236,
462237,
},
["Fetiche potenciado con fuego"] = {
264107,
264120,
264142,
},
["Hoja oscurecida"] = {
264110,
264111,
},
["Llamas de los antepasados"] = {
264113,
},
["Invocar maligno vil"] = {
264119,
474408,
1251778,
1251781,
},
["Electropotencia"] = {
264121,
},
["Soy una cobra"] = {
264124,
},
["Someter"] = {
264127,
264204,
},
["Matar a bruja"] = {
264132,
264133,
},
["In Combat With Players"] = {
264139,
},
["Cuernoatroz derrotado"] = {
264143,
264157,
},
["Vinculación abisal"] = {
264147,
264148,
},
["Pergamino de grabación"] = {
264149,
},
["Aliento putrefacto"] = {
264159,
1215738,
},
["Dinomancia: Cuernoatroz"] = {
264164,
},
["Desaparición de clones personales"] = {
264165,
},
["Escena del patio"] = {
264169,
264171,
},
["Alma quemada"] = {
264170,
},
["Núcleo demoníaco"] = {
264173,
267102,
270171,
270176,
},
["Descarga de bruja letal"] = {
264174,
},
["Seco"] = {
264181,
},
["Aguas corrosivas"] = {
264187,
},
["Bendición de Kimbul"] = {
264189,
},
["Mandíbulas putrefactas"] = {
264195,
},
["Al compás"] = {
264198,
272733,
407404,
407405,
461797,
},
["Rebote giratorio"] = {
264199,
},
["Ping Lumberjack"] = {
264203,
},
["Zandalar Finale Ambient Scene"] = {
264207,
},
["Alquimia de Terrallende"] = {
264213,
264214,
},
["Poción debilitante"] = {
264216,
264217,
264218,
},
["Alquimia de Rasganorte"] = {
264220,
264221,
},
["Montar en viejo K'zlotec"] = {
264223,
264610,
264839,
},
["Explosión de fuego salvaje"] = {
264224,
264225,
264226,
},
["Modo de ataque"] = {
264232,
},
["Alquimia de Cataclysm"] = {
264243,
264244,
},
["Alquimia de Pandaria"] = {
264245,
264246,
},
["Alquimia de Draenor"] = {
264247,
264248,
},
["Alquimia de Legion"] = {
264250,
264251,
},
["Alquimia de Kul Tiras"] = {
264255,
264256,
},
["Detonación viscosa"] = {
264257,
},
["Poción de sagacidad de combate"] = {
264276,
},
["Conversación: Julwaba encontrada"] = {
264295,
},
["Taxi de jabalí"] = {
264303,
},
["Revés salvaje"] = {
264305,
},
["Conversación: Aliados inesperados"] = {
264308,
},
["Colocando distracción"] = {
264310,
},
["Deducción letal"] = {
264311,
},
["Asesino de la Horda"] = {
264314,
},
["Subir a vehículo"] = {
264319,
270271,
272961,
286659,
},
["Ping Raimond on Quest Complete"] = {
264322,
},
["Hielo espinoso"] = {
264324,
},
["Embate de tortuga"] = {
264333,
},
["Lisiado"] = {
264335,
},
["Teleport: Start Loc"] = {
264340,
},
["Ping Prisoner"] = {
264341,
271978,
272022,
},
["Portar saco de sethrak"] = {
264342,
},
["Barrido de cola de tigre"] = {
264348,
},
["Contrapeso"] = {
264351,
264352,
264353,
286027,
},
["Marcar guardián de cría de rak'jani"] = {
264357,
},
["Busto parlante de Inora"] = {
264358,
},
["Moviendo barrera"] = {
264359,
},
["Agilidad alada"] = {
264360,
},
["Ascuas"] = {
264364,
407314,
407315,
456311,
1278780,
},
["Ascua ardiente"] = {
264365,
346135,
347798,
374855,
377469,
377473,
377477,
377519,
377531,
456312,
},
["Empatía de nidada"] = {
264368,
},
["Client Scene Start: Korthek Floating"] = {
264370,
},
["Fragmentar alma"] = {
264378,
},
["Aplique llameante"] = {
264379,
264389,
},
["Consumir fragmentos"] = {
264384,
264385,
},
["Vulnerable(+200%) to Commander Abilities (Encounter 3; Hidden)"] = {
264386,
},
["Fragmento de alma consumido"] = {
264387,
},
["Remate de lúpulo"] = {
264394,
264398,
264399,
264403,
},
["Talismán espectral"] = {
264396,
},
["Succión vigorosa"] = {
264397,
},
["Embate con concha"] = {
264400,
363729,
},
["Maduración en barrica"] = {
264401,
264465,
308346,
},
["Dardo envenenado"] = {
264402,
265651,
},
["Relámpago de la aguja oeste"] = {
264405,
264653,
},
["Soldado de la Horda"] = {
264408,
},
["Explosivo de seguimiento"] = {
264411,
264456,
264476,
},
["Asesino de la Alianza"] = {
264415,
},
["Soldado de la Alianza"] = {
264420,
},
["Relámpago de la aguja este"] = {
264426,
},
["Qiraji Warrior Fixate Controller"] = {
264428,
264570,
264701,
},
["Hechizo de ataque"] = {
264429,
},
["Armadura de monelita"] = {
264430,
264519,
},
["Armas de monelita"] = {
264431,
264514,
},
["Herrería de Kul Tiras"] = {
264448,
264449,
},
["Armas de plata de tormenta"] = {
264450,
264513,
},
["Armadura de plata de tormenta"] = {
264451,
264517,
},
["Armadura de platino"] = {
264452,
264516,
},
["Armas de platino"] = {
264453,
264515,
},
["Encantamiento de Terrallende"] = {
264460,
264461,
},
["Encantamiento de Rasganorte"] = {
264462,
264463,
},
["Encantamiento de Cataclysm"] = {
264464,
264466,
},
["Encantamiento de Pandaria"] = {
264467,
264468,
},
["Encantamiento de Draenor"] = {
264469,
264470,
},
["Encantamiento de Kul Tiras"] = {
264473,
264474,
},
["Alcance de las profundidades"] = {
264477,
264522,
264526,
},
["Ingeniería de Terrallende"] = {
264479,
264480,
},
["Ingeniería de Rasganorte"] = {
264481,
264482,
},
["Ingeniería de Cataclysm"] = {
264483,
264484,
},
["Ingeniería de Pandaria"] = {
264485,
264486,
},
["Ingeniería de Draenor"] = {
264487,
264488,
},
["Liberar a Malak"] = {
264489,
},
["Ingeniería de Legion"] = {
264490,
264491,
},
["Ingeniería de Kul Tiras"] = {
264492,
264493,
},
["Inscripción de Terrallende"] = {
264496,
264497,
},
["Inscripción de Rasganorte"] = {
264498,
264499,
},
["Inscripción de Cataclysm"] = {
264500,
264501,
},
["Inscripción de Pandaria"] = {
264502,
264503,
},
["Inscripción de Draenor"] = {
264504,
264505,
},
["Inscripción de Legion"] = {
264506,
264507,
},
["Inscripción de Kul Tiras"] = {
264508,
264509,
},
["Respuesta irregular"] = {
264511,
264512,
},
["Serpiente mutiladora"] = {
264520,
},
["Extensión de visión nocturna ocular roja incorpórea"] = {
264524,
},
["Trampa de metralla"] = {
264525,
264527,
264529,
264531,
},
["Zarcillos reptadores"] = {
264528,
264530,
264552,
268165,
268166,
268168,
},
["Joyería de Terrallende"] = {
264534,
264535,
},
["Joyería de Rasganorte"] = {
264537,
264538,
},
["Joyería de Cataclysm"] = {
264539,
264541,
},
["Joyería de Pandaria"] = {
264542,
264543,
},
["Joyería de Legion"] = {
264546,
264547,
},
["Joyería de Kul Tiras"] = {
264548,
264549,
},
["Fragmento devastador"] = {
264550,
264551,
},
["Attack1H>CombatWound [DNT]"] = {
264554,
391582,
1262593,
},
["Golpe desgarrador"] = {
264556,
1253065,
1253074,
1253161,
1253166,
1256931,
},
["Alimentar a bebé"] = {
264559,
},
["Salmuera asfixiante"] = {
264560,
264703,
264714,
264773,
266920,
268194,
268196,
},
["Pregonero del pueblo"] = {
264567,
},
["Peletería de Terrallende"] = {
264579,
264580,
},
["Peletería de Rasganorte"] = {
264581,
264582,
},
["Peletería de Cataclysm"] = {
264583,
264584,
},
["Peletería de Pandaria"] = {
264585,
264586,
},
["Testarada"] = {
264587,
264596,
},
["Peletería de Legion"] = {
264590,
264591,
},
["Peletería de Kul Tiras"] = {
264592,
264593,
},
["Explosión de fuego rápido"] = {
264598,
},
["Atendiendo el bar"] = {
264605,
},
["Brebaje de Fuerte Libre vigorizador"] = {
264608,
264715,
265056,
},
["Ojo ciego"] = {
264611,
264612,
264614,
},
["Sastrería de Terrallende"] = {
264618,
264619,
},
["Sastrería de Rasganorte"] = {
264620,
264621,
},
["Sastrería de Cataclysm"] = {
264622,
264623,
},
["Sastrería de Pandaria"] = {
264624,
264625,
},
["Sastrería de Legion"] = {
264628,
264629,
},
["Sastrería de Kul Tiras"] = {
264630,
264631,
},
["Cocina clásica"] = {
264632,
},
["Cocina de Terrallende"] = {
264634,
264635,
},
["Cocina de Rasganorte"] = {
264636,
264637,
},
["Cocina de Cataclysm"] = {
264638,
264639,
},
["Cocina de Pandaria"] = {
264640,
264641,
},
["Cocina de Draenor"] = {
264642,
264643,
},
["Cocina de Legion"] = {
264644,
264645,
},
["Cocina de Kul Tiras"] = {
264646,
264647,
},
["Ordenar explosión"] = {
264648,
},
["Pegote marchitador"] = {
264655,
},
["Mareas machacadoras"] = {
264657,
264658,
1287508,
1287513,
1287520,
1287522,
1287552,
},
["El barco entra a la mazmorra"] = {
264659,
264678,
},
["Vendas pútridas"] = {
264660,
264661,
},
["Sed del depredador"] = {
264663,
284301,
},
["Corazón de la foresta"] = {
264665,
264666,
},
["El ciclo de la vida"] = {
264668,
371832,
371871,
371877,
371879,
381745,
387228,
388973,
},
["Mandíbula fétida"] = {
264669,
264670,
},
["Arcanismo ancestral"] = {
264672,
264673,
304048,
},
["Client Scene Start: Korthek Fall"] = {
264674,
},
["Atrapafuego"] = {
264675,
264676,
},
["Justicia desatada"] = {
264677,
264685,
264687,
},
["Pisotón tremendo"] = {
264686,
},
["Colmillo sanguinolento"] = {
264688,
},
["Expulsión pútrida"] = {
264693,
264694,
264697,
264698,
264712,
268231,
},
["Barra de temporizador"] = {
264699,
},
["Escamas fortalecidas"] = {
264705,
},
["Escamas reflectantes"] = {
264706,
},
["Evento de crecimiento"] = {
264708,
},
["Krag'wa"] = {
264709,
274970,
},
["Garras tóxicas"] = {
264711,
264713,
},
["Consumirlo todo"] = {
264730,
264734,
},
["Guja cargada"] = {
264736,
264745,
},
["Eye Beam Stalker Transform"] = {
264738,
264865,
},
["Facultad de tiempo de guerra"] = {
264739,
},
["Festín sanguino"] = {
264747,
264753,
264757,
},
["Bálsamo sanador de MEMOV"] = {
264754,
},
["Pergamino de guerra de intelecto"] = {
264760,
264766,
},
["Pergamino de guerra de Grito de batalla"] = {
264761,
264767,
},
["Paso de chispa"] = {
264763,
264765,
267287,
},
["Pergamino de guerra de entereza"] = {
264764,
264769,
},
["Llega Genn"] = {
264770,
264771,
264772,
},
["Tinta ultramarina"] = {
264776,
},
["Tinta escarlata"] = {
264777,
},
["Tinta verdosa"] = {
264778,
},
["Bendición de Akunda"] = {
264780,
265774,
265775,
265776,
272329,
},
["Agujero profundo"] = {
264794,
},
["Abandonar MEMOV"] = {
264810,
},
["Favor de la bruja: Selector de beneficio de todas las estadísticas"] = {
264819,
},
["Favor de la bruja: Selector de beneficio de vitalidad extra"] = {
264821,
},
["Maldición de la bruja: Selector de beneficio de daño"] = {
264823,
},
["Indumentaria: placas de defensor Sha'tari"] = {
264826,
},
["Maldición de la bruja: Selector de beneficio de ira indolente"] = {
264827,
},
["Maldición de la bruja: Selector de beneficio de embriaguez"] = {
264828,
},
["Armadura de rango 2 - Visual"] = {
264832,
},
["Armadura de rango 3 - Visual"] = {
264833,
},
["Indumentaria: equipo de batalla de los Lobo Gélido"] = {
264835,
},
["Talismán vinculador"] = {
264836,
264860,
},
["Indumentaria: galas de Karabor ceremoniales"] = {
264837,
},
["Comprobación de daño de combate de jugador"] = {
264841,
},
["Montar en Pa'ku"] = {
264845,
},
["Aguja oeste activa"] = {
264861,
},
["Aguja este activa"] = {
264862,
},
["Disolución de relámpago en"] = {
264866,
},
["Llevando una poción de olor fétido"] = {
264870,
},
["Limpiar vapores enfurecedores"] = {
264873,
},
["Mira de la cofa"] = {
264877,
264878,
264960,
264961,
264962,
},
["Construcción de horror de huesos"] = {
264879,
},
["Muerte estática"] = {
264881,
},
["Poción de sanación inferior (no sirve para combate)"] = {
264883,
},
["Invocar a Lorash"] = {
264886,
264887,
275297,
},
["Liquidación brutal"] = {
264893,
264906,
264907,
},
["Recolector de monedas magnético"] = {
264894,
},
["Horror de huesos"] = {
264895,
},
["Realmente irascible"] = {
264897,
},
["Jump To Dest"] = {
264901,
},
["Aguas en erupción"] = {
264903,
264911,
264912,
264913,
264941,
264943,
265030,
},
["Invocar horror de huesos"] = {
264905,
},
["Recursos congelados"] = {
264909,
},
["Soltar jabato"] = {
264910,
},
["Relámpago espiral"] = {
264917,
},
["Dando puñetazo"] = {
264918,
},
["Rescatado"] = {
264920,
},
["Mojo de visión de Talanji"] = {
264922,
},
["Mojo de sangre"] = {
264924,
},
["Invocar a Moxie Girallave"] = {
264925,
264926,
},
["Inicio de disolución de agua"] = {
264929,
},
["Destruir tentáculo"] = {
264930,
},
["Llamar a sirviente"] = {
264931,
264936,
},
["Arco sethrak"] = {
264946,
},
["Tajo truculento"] = {
264947,
},
["Marca de consumir sirviente"] = {
264948,
},
["Chispa de titán"] = {
264950,
264954,
265061,
266470,
267019,
},
["Mira de prontitud de monelita"] = {
264957,
264959,
264964,
264966,
264967,
},
["Ordenar al vehículo que expulse a todos los pasajeros"] = {
264963,
},
["Suprimir dolor"] = {
264968,
},
["Efecto de recuerdo"] = {
264975,
265459,
},
["Ayuda de soldado"] = {
264982,
},
["Human Corpse Visual"] = {
264983,
265068,
},
["Plegaria del loa: barrera"] = {
264994,
283977,
287465,
287466,
287581,
},
["Hacha de guerra ígnea"] = {
265000,
},
["Explosión de mar"] = {
265001,
},
["Consumir sirviente"] = {
265002,
},
["Bastón del Bosque del Ocaso"] = {
265003,
},
["Cosecha de sangre"] = {
265015,
265016,
},
["Archeus"] = {
265025,
},
["Fitohoja"] = {
265027,
},
["Hoja oscura rúnica"] = {
265034,
},
["Preparando poción"] = {
265035,
265063,
},
["Garra del Sombramántico"] = {
265036,
},
["Objetivo de fuego enfocado"] = {
265040,
},
["Sacrificio de sangre"] = {
265042,
265283,
268973,
268978,
269003,
269010,
1306517,
1306549,
1306550,
1306641,
1306657,
},
["Invocar crustáceo"] = {
265044,
265048,
265050,
},
["Orbes virulentos"] = {
265045,
265047,
265049,
},
["Correagua"] = {
265051,
},
["Despojar chispas"] = {
265052,
265054,
},
["Nombramiento de líder de robots"] = {
265053,
},
["Sostener flores"] = {
265055,
},
["Hacha curva sangrante"] = {
265057,
},
["Preparar poción"] = {
265060,
265064,
},
["Talismán de servidumbre"] = {
265062,
},
["Zarpadura"] = {
265066,
},
["Amenaza negra"] = {
265071,
},
["El Cachetero"] = {
265072,
},
["Destripador de silítido"] = {
265073,
},
["Susurros en lo profundo"] = {
265077,
},
["Herramienta de desarme de Shoni"] = {
265078,
},
["Martillo de tormenta de jinete de grifos"] = {
265079,
},
["Espada de maestría de Linken"] = {
265082,
},
["Brebaje de Fuerte Libre potenciador de confianza"] = {
265085,
265086,
265088,
},
["Ofrenda de G'huun"] = {
265091,
265160,
},
["Llamas del Profeta Oscuro"] = {
265093,
265115,
265120,
265121,
265122,
},
["Munición cubierta de escarcha"] = {
265095,
265096,
265100,
265101,
265102,
},
["Varita crepuscular encantada"] = {
265105,
},
["Varita umbría de encantador"] = {
265106,
},
["Cetro hechicero de encantador"] = {
265110,
265111,
265112,
},
["Controlador de tiempo inestable"] = {
265116,
283914,
283915,
283916,
348479,
},
["Invocar moneda de oro"] = {
265125,
},
["Infección persistente"] = {
265127,
281080,
},
["Vector omega"] = {
265129,
265130,
265140,
265143,
267158,
267160,
267161,
267162,
267163,
267164,
267165,
267166,
267167,
267168,
267261,
276439,
277764,
277767,
},
["¡Explota!"] = {
265131,
},
["Armada para explotar"] = {
265132,
},
["Moxi Bomb Comment"] = {
265134,
},
["Teletransporte a: Brennadam"] = {
265136,
},
["Gual-I: Investigación"] = {
265141,
},
["Explosión invernal"] = {
265146,
396447,
},
["Espirales constrictoras"] = {
265150,
},
["Despiadada"] = {
265152,
},
["Portador de fatalidad"] = {
265162,
},
["Carga sanguinaria"] = {
265165,
265166,
},
["Brebaje de Fuerte Libre cáustico"] = {
265168,
265171,
278467,
},
["Pico Darrow"] = {
265174,
},
["Martillo hielahuesos"] = {
265176,
},
["Aflicción en desarrollo"] = {
265178,
},
["Invocar tirano demoníaco"] = {
265187,
},
["Summon Shredder Reset Cooldown"] = {
265188,
},
["[DNT] Send Event - RTC Complete"] = {
265191,
},
["Eliminar armas"] = {
265195,
},
["Invocar orbe de sangre"] = {
265196,
},
["Normalidad"] = {
265197,
},
["Periodic Shield Beam"] = {
265198,
},
["Usando remedio"] = {
265199,
},
["Palabra sagrada: salvación"] = {
265202,
},
["Explosivos de Moxi"] = {
265204,
},
["Inmunosupresión"] = {
265206,
},
["Stormwind Burning"] = {
265207,
},
["Gestar"] = {
265208,
265209,
265212,
265215,
266077,
},
["Vuelo de Pa'ku"] = {
265210,
},
["Invocar alarmabot"] = {
265218,
265411,
},
["Poción reconstituyente"] = {
265219,
},
["Poderío del rey Drust"] = {
265220,
},
["Sangrardiente"] = {
265221,
265226,
273104,
},
["Fabricación en masa"] = {
265222,
},
["Explorador de mazmorras"] = {
265223,
},
["Martillo de guerra de platino fulgurante"] = {
265230,
},
["Desgarrantrañas"] = {
265233,
},
["Destripador de Hameya"] = {
265234,
},
["Escupeicor"] = {
265238,
},
["Tirar los huesos"] = {
265241,
},
["Tell Cleardawn to Move to Gol Osigr"] = {
265242,
},
["Teletransporte a: Valle Canto Tormenta"] = {
265247,
},
["Quel'Serrar"] = {
265255,
},
["Moxi Magnet comment"] = {
265257,
},
["Ping"] = {
265260,
265617,
265620,
265622,
265718,
},
["Rescatar a Barbamugre"] = {
265262,
},
["Espada de esprínter"] = {
265266,
},
["Baba de cloaca"] = {
265271,
},
["Explosión de fuego demoníaco"] = {
265279,
},
["Géiser de sangre"] = {
265281,
265370,
265928,
277438,
},
["Hoja de infinidad"] = {
265285,
},
["Jinete del viento"] = {
265288,
265290,
376246,
},
["Invocar a guardián Kiro"] = {
265298,
265505,
265526,
},
["Invocar a guardiana Nisha"] = {
265302,
265500,
},
["Invocar esqueje"] = {
265304,
},
["Invocar planta mala"] = {
265305,
},
["Vis'kag el Flebotomista chamuscado"] = {
265310,
},
["Sombrero de pirata aterrador"] = {
265313,
},
["Quel'Serrar reluciente"] = {
265317,
},
["Quel'Serrar bruñida"] = {
265327,
},
["Wrath of Azshara Object"] = {
265329,
},
["Leyendo orden de retirada"] = {
265330,
},
["Vis'kag el Flebotomista templado"] = {
265331,
},
["Golpe de hocico"] = {
265337,
},
["Enjambre de diablillos"] = {
265339,
434474,
434476,
434479,
},
["Entierro corrupto"] = {
265342,
},
["Añublo de sapo"] = {
265352,
265354,
},
["Invocar a k'thir"] = {
265355,
},
["Purificar las Catacumbas Putrefactas"] = {
265356,
},
["Engaño turbio"] = {
265358,
265360,
265361,
265363,
265369,
265402,
265437,
281473,
},
["Lametón contagioso"] = {
265364,
},
["Tajo condenado"] = {
265365,
},
["Defensa vivaz"] = {
265368,
},
["Arañazo de Kimbul"] = {
265375,
},
["Trampa con gancho"] = {
265377,
1266374,
1266378,
1266381,
},
["Plegaria del loa: regeneración"] = {
265382,
265647,
},
["Vientos de invierno"] = {
265383,
355724,
355733,
355735,
357348,
359387,
359423,
359424,
359425,
},
["De la muerte surge la vida"] = {
265384,
473491,
1221200,
},
["Foco de dolor"] = {
265386,
},
["Sacrificio ritual"] = {
265387,
279966,
279968,
279972,
279974,
1259785,
1259786,
1259789,
1259794,
1265767,
1270245,
},
["Posición de sacrificio"] = {
265389,
},
["Lanzar chatarra"] = {
265390,
432540,
461315,
474438,
1243275,
},
["Devastación carnosa"] = {
265391,
265392,
265393,
},
["Trampas congelantes"] = {
265394,
},
["Sauce petrificado"] = {
265409,
265413,
292823,
292824,
},
["Cortadora de fatalidad Puño Negro"] = {
265414,
292975,
},
["Sierra de fatalidad Puño Negro"] = {
265416,
},
["Naga de caza"] = {
265417,
265564,
268597,
273574,
},
["Hoja funesta de Shahram"] = {
265419,
292991,
},
["Sauce impregnado"] = {
265420,
265421,
},
["Planes adquiridos"] = {
265424,
},
["Ataque de tiburón"] = {
265430,
},
["Add Shield Block Flat"] = {
265432,
},
["Maldición fulminante"] = {
265433,
265468,
},
["Roiling Deceit Stalker Transform"] = {
265434,
265435,
},
["Kiro Complete"] = {
265436,
},
["Carne apestosa"] = {
265438,
},
["Tintura de poder ínfimo"] = {
265440,
},
["Tintura de las corrientes"] = {
265442,
},
["Tintura de profundidades infinitas"] = {
265443,
},
["Tintura del vasto horizonte"] = {
265444,
},
["Tintura de la resaca"] = {
265446,
},
["Encantar serpiente"] = {
265447,
},
["Clonar niño"] = {
265453,
},
["Idioma gnómico binario"] = {
265460,
},
["Idioma goblin binario"] = {
265461,
},
["Idioma kalimag"] = {
265462,
},
["Idioma lechúcico lunar"] = {
265463,
},
["Idioma múrloc"] = {
265464,
},
["Idioma Shath'yar"] = {
265465,
},
["Idioma duende"] = {
265466,
},
["Idioma zombi"] = {
265467,
},
["Mod de idioma Shath'yar"] = {
265473,
},
["Relámpago encantado"] = {
265475,
265480,
},
["Invocar vehículo final"] = {
265479,
},
["Gran repulsión"] = {
265481,
},
["Niño a la fuga"] = {
265483,
},
["Explosión de Moxi"] = {
265484,
},
["Perímetro de niños"] = {
265486,
280904,
},
["Ballesta de fuego"] = {
265499,
329020,
376942,
},
["Forma de espina"] = {
265501,
},
["Invocar a guardia Vorrik"] = {
265507,
},
["Vapores de ira caústica"] = {
265508,
},
["Comer basura"] = {
265509,
},
["Administrando antídoto"] = {
265510,
269938,
1256543,
1256557,
},
["A Zandalar"] = {
265516,
265517,
},
["Agarre del abismo"] = {
265518,
265520,
265521,
},
["Forma de raptor"] = {
265522,
271899,
283966,
285889,
},
["Invocar tótem Drenaje de espíritu"] = {
265523,
},
["Forma de cuernoatroz"] = {
265527,
284018,
},
["Correr"] = {
265531,
286032,
286061,
286062,
1254165,
1254166,
1254167,
},
["Fauce sangrienta"] = {
265533,
},
["Bilis podrida"] = {
265537,
265538,
265540,
265542,
},
["Tromba de Vorrik"] = {
265551,
},
["Summon Hatchling Questgiver"] = {
265565,
},
["Presagio oscuro"] = {
265568,
265625,
},
["Revelar pasado"] = {
265576,
},
["Sentándose"] = {
265579,
268930,
268934,
},
["Descarga de burbujas"] = {
265581,
440501,
440502,
},
["Tromba de burbujas"] = {
265582,
440506,
440508,
440509,
445412,
445415,
456780,
456783,
456784,
1243790,
1243792,
1243794,
},
["Garras oprimentes"] = {
265583,
},
["Piel de camaleón"] = {
265585,
},
["Marcador de objetivos"] = {
265593,
},
["Scenario Start FTB"] = {
265595,
},
["Akunda"] = {
265605,
265623,
272212,
272214,
272215,
},
["Llamar a crías"] = {
265613,
265616,
},
["Carga helada"] = {
265614,
265615,
},
["Barrido puntiagudo"] = {
265618,
},
["Poza asfixiante"] = {
265621,
265634,
265681,
},
["Misiles de agua"] = {
265626,
},
["Enfermedad de mastín"] = {
265630,
},
["Transformación de cadáver"] = {
265635,
},
["Vapuleo rompehuesos"] = {
265636,
265638,
},
["Disolver cadáver"] = {
265640,
},
["Invocar limpiador"] = {
265641,
},
["Crujido malsano"] = {
265642,
},
["Interacción con cofre de Maokka"] = {
265643,
},
["Voluntad del Corruptor"] = {
265646,
265672,
},
["Contraseña"] = {
265652,
265756,
},
["Drenar objetivo"] = {
265653,
},
["Suspiro de negación"] = {
265654,
265667,
},
["Poder de Krag'wa"] = {
265655,
265657,
},
["Invocar a espía"] = {
265659,
307330,
},
["Pacto del Corruptor"] = {
265662,
},
["Fango hediondo"] = {
265663,
265665,
},
["¡Llegada de limpiador!"] = {
265671,
},
["Barra de crecimiento"] = {
265674,
265746,
265762,
265768,
268244,
275583,
275593,
275605,
},
["Dagas raudas"] = {
265679,
329916,
389245,
},
["Niebla nociva"] = {
265680,
265682,
325836,
326574,
326629,
327100,
},
["Maldición de dolor"] = {
265684,
344924,
},
["Flag Quest and Add Rep"] = {
265692,
266028,
},
["Palo de entrenamiento"] = {
265699,
},
["Energía de azerita"] = {
265701,
265702,
265703,
267276,
298757,
298758,
298759,
298761,
299677,
299678,
299679,
299680,
300061,
300062,
300063,
300064,
302923,
302924,
302926,
302927,
},
["Impacto de olasangre"] = {
265717,
},
["Aluvión de granadas"] = {
265729,
265730,
265733,
265734,
265744,
},
["Modificación de escala 115%"] = {
265731,
},
["Montura de Vorrik"] = {
265732,
},
["Pulso de corrupción"] = {
265736,
265738,
265740,
429028,
},
["Salir de fase del Reino de la Muerte"] = {
265739,
},
["Drenar esencia de alma"] = {
265741,
},
["Desguazando"] = {
265742,
},
["Drenar esencia de goliat"] = {
265743,
},
["Cañón devastador"] = {
265751,
265752,
267172,
279516,
279517,
280324,
280325,
288289,
288327,
},
["Orbe reclamado"] = {
265755,
},
["Escupir oro"] = {
265773,
290421,
1306736,
1312104,
},
["Drenaje de goliat"] = {
265777,
265778,
265779,
},
["Corretear"] = {
265780,
},
["Soplo serpentino"] = {
265781,
1296536,
1311987,
1311988,
},
["Presencia de azerita"] = {
265782,
288187,
},
["Abrir jaula improvisada"] = {
265784,
},
["Alquimia Zandalari"] = {
265787,
265788,
},
["Despertar criatura de piedra"] = {
265790,
},
["Tormenta de arena azul"] = {
265794,
},
["Haz canalizado de aldeano capturado"] = {
265797,
},
["Disolver la tormenta"] = {
265801,
},
["Herrería Zandalari"] = {
265803,
265804,
},
["Encantamiento Zandalari"] = {
265805,
265806,
},
["Ingeniería Zandalari"] = {
265807,
265808,
},
["Inscripción Zandalari"] = {
265809,
265810,
},
["Joyería Zandalari"] = {
265811,
265812,
},
["Peletería Zandalari"] = {
265813,
265814,
},
["Sastrería Zandalari"] = {
265815,
265816,
},
["Cocina Zandalari"] = {
265817,
265818,
},
["Herboristería de Terrallende"] = {
265822,
},
["Herboristería de Rasganorte"] = {
265824,
},
["Herboristería de Cataclysm"] = {
265826,
},
["Herboristería de Pandaria"] = {
265828,
},
["Herboristería de Draenor"] = {
265830,
},
["Herboristería Zandalari"] = {
265836,
267458,
},
["Minería de Terrallende"] = {
265840,
},
["Minería de Rasganorte"] = {
265842,
},
["Minería de Cataclysm"] = {
265844,
},
["Minería de Pandaria"] = {
265846,
},
["Minería de Draenor"] = {
265848,
},
["Minería Zandalari"] = {
265854,
267482,
},
["Desuello de Terrallende"] = {
265858,
},
["Desuello de Rasganorte"] = {
265860,
},
["Desuello de Cataclysm"] = {
265862,
},
["Desuello de Pandaria"] = {
265864,
},
["Desuello de Draenor"] = {
265866,
},
["Desuello Zandalari"] = {
265872,
267486,
},
["Potenciar capitán"] = {
265874,
},
["Transformar espía"] = {
265875,
},
["Configuración de mortero"] = {
265884,
},
["Golpe de antorcha"] = {
265889,
},
["Muerte por cornada"] = {
265891,
},
["Atadura"] = {
265901,
265994,
267300,
267302,
268629,
268643,
268645,
},
["Embarcar"] = {
265904,
269221,
273850,
277194,
278047,
283196,
286328,
289785,
},
["Liberar carga"] = {
265911,
1293475,
},
["Acumular carga"] = {
265912,
1293464,
1310739,
},
["Llamada de Lucre"] = {
265923,
},
["Plantando estandarte"] = {
265924,
272019,
292178,
},
["Estandarte vulpera"] = {
265929,
},
["Farol cubierto"] = {
265934,
},
["Crear todoterreno Xiwyllag"] = {
265935,
},
["Ofrecer pescado"] = {
265936,
},
["Chasis reforzado de monelita"] = {
265937,
265938,
265939,
},
["Escalofrío paralizador"] = {
265942,
},
["Manijas rituales"] = {
265946,
},
["Denticulado"] = {
265948,
},
["Dientes de demosaurio serrados"] = {
265950,
},
["Toque de oro"] = {
265953,
265954,
},
["Ping Roarke on Quest Accept"] = {
265955,
},
["Lanzando antorcha"] = {
265957,
274209,
},
["En campo abierto"] = {
265960,
},
["Nivel de energía"] = {
265970,
265971,
265972,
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
366484,
},
["Inducción"] = {
265974,
265975,
1290531,
1291817,
1309525,
},
["Aguja de relámpagos"] = {
265977,
265979,
265986,
265988,
265990,
274006,
1290367,
1290370,
1290378,
1290405,
1290442,
1291597,
1291598,
1291618,
1309413,
1309426,
1309488,
1309491,
},
["Galvanizar"] = {
265987,
1284525,
1284526,
1284527,
1284528,
1284529,
1284530,
1284532,
1284533,
1287199,
1287201,
1290862,
},
["Núcleo de energía"] = {
265989,
313104,
313106,
313107,
},
["Lustre"] = {
265991,
},
["Engendrar cresas"] = {
265997,
266003,
278437,
278438,
},
["Trueno robado"] = {
266000,
},
["Cargando..."] = {
266002,
},
["Pulverizar inmundicia"] = {
266004,
266006,
},
["Cavando..."] = {
266014,
1237884,
},
["Fuente"] = {
266017,
428001,
},
["Toque del vudú"] = {
266018,
280926,
},
["Chispa caótica"] = {
266022,
325427,
326386,
},
["Explosión de baba"] = {
266023,
},
["Olor asqueroso"] = {
266033,
},
["Erupción de cloaca"] = {
266039,
266043,
266044,
},
["Aullido motivador"] = {
266047,
},
["Llanto de tortuga"] = {
266052,
},
["Decaying Corpse Visual"] = {
266057,
266084,
},
["Acechador de tumbas"] = {
266058,
},
["Charged Bolt Protection Aura"] = {
266060,
},
["Repulsión leve"] = {
266061,
352831,
},
["Imagen enigmática"] = {
266073,
},
["Colocar pez"] = {
266075,
},
["Invocar chatarra de metal"] = {
266078,
},
["Credit - Lady Waycrest Found"] = {
266085,
},
["Sosteniendo una calavera"] = {
266088,
},
["Engendrar gusanos de cadáver"] = {
266090,
},
["Current Eat Target Tracker"] = {
266092,
},
["Jump Nearby Random"] = {
266093,
},
["Marcar misión y añadir reputación"] = {
266094,
},
["Pedir a los atacantes que se dispersen"] = {
266096,
},
["Destruir carga humeante"] = {
266098,
},
["Durmiendo en una hamaca"] = {
266101,
},
["Taxi to the Golden Throne"] = {
266110,
},
["Recoger arma"] = {
266111,
340468,
},
["Pompas de jabón"] = {
266112,
277936,
390894,
},
["Escupir piedra"] = {
266114,
266965,
},
["Antorcha extracaliente"] = {
266117,
},
["Barrera de vórtice"] = {
266119,
266290,
266292,
},
["Susurros molestos"] = {
266127,
},
["Regurgitar sombras"] = {
266130,
},
["Credit - Assassin Boss Killed"] = {
266131,
},
["Cuidar huevo"] = {
266133,
},
["Cosmetic - Goblin with a Flamethrower"] = {
266140,
},
["Canto guerrero"] = {
266143,
},
["Azerite Test Missile Bar"] = {
266149,
},
["Haz encantado"] = {
266150,
},
["Rompiendo cadenas"] = {
266160,
266300,
272393,
272396,
272398,
272399,
},
["Poder enfurecido"] = {
266163,
279634,
281853,
282474,
284517,
284518,
},
["Despejar nieve"] = {
266169,
},
["Clonar apariencia de jugador"] = {
266179,
474022,
1286563,
},
["Esencia aterradora"] = {
266181,
266184,
272829,
},
["Misiles de fuego cruzado"] = {
266182,
266186,
284269,
284270,
},
["Fuego alquímico"] = {
266188,
266198,
266211,
},
["Crossfire Missiles Protection Aura"] = {
266193,
},
["AI Cast - Vorrik Release"] = {
266202,
},
["Frenesí perverso"] = {
266209,
},
["Invocar joven"] = {
266212,
},
["Proporcionar fuego alquímico"] = {
266214,
266217,
266219,
},
["Quitar todo"] = {
266215,
266218,
266272,
266274,
267092,
267095,
267097,
267098,
267100,
267145,
267146,
277171,
},
["Ping Juvie"] = {
266221,
},
["Avatar de Sethraliss"] = {
266223,
1301347,
1302942,
},
["Teletransportar de vuelta al nidal"] = {
266224,
267094,
},
["Relámpago oscurecido"] = {
266225,
270464,
},
["Hermandad de duelistas"] = {
266226,
266236,
266239,
266242,
266243,
272354,
272410,
273180,
273386,
273777,
},
["Area Trigger Visual - Positive 1"] = {
266227,
},
["Area Trigger Visual - Positive 2"] = {
266228,
},
["Raptor zombi chiflado"] = {
266229,
},
["Hacha mutiladora"] = {
266231,
},
["Revés debilitador"] = {
266237,
266240,
266241,
},
["Revolver tumbas"] = {
266244,
266247,
266250,
266251,
},
["Completion Ping"] = {
266246,
267173,
272583,
},
["Baliza olvidada"] = {
266249,
},
["Energizamiento periódico"] = {
266255,
415092,
1233969,
},
["Invocar a esclavista toquemuerte"] = {
266258,
266260,
266264,
266266,
},
["Desconfianza"] = {
266259,
},
["Aire rudo"] = {
266261,
},
["Abrazo perverso"] = {
266265,
},
["Limpieza de estimulador agrícola"] = {
266271,
},
["Monitor de unidad amistosa"] = {
266282,
},
["Carga enredadora"] = {
266287,
266289,
266293,
},
["Fin del guardián"] = {
266294,
},
["Volver al inicio"] = {
266296,
266297,
267113,
267114,
274187,
},
["Abandonar sorpresa de sáurido"] = {
266303,
},
["Tell Cleardawn and Webb to Move to Ashton"] = {
266305,
},
["Warn Players of Alchemical Fire"] = {
266307,
},
["Lanzallamas patentado de Pantoque"] = {
266310,
266313,
},
["Alma mermada"] = {
266316,
},
["Campo de arco"] = {
266318,
},
["Toquemuerte"] = {
266453,
},
["Throwing Flames"] = {
266455,
},
["Golpe de toquemuerte"] = {
266457,
},
["Absorción de azerita"] = {
266461,
267655,
267656,
268340,
270330,
278126,
284976,
284977,
284978,
284979,
},
["Azote de cañón"] = {
266464,
},
["Invocar crecimiento óseo"] = {
266468,
},
["Lente de la muerte"] = {
266474,
266475,
266478,
266482,
266485,
266489,
266724,
268202,
268203,
},
["Invocar enjambre"] = {
266476,
266477,
},
["Facultad de invocar enjambre"] = {
266481,
},
["Robar sombrero de chef"] = {
266484,
},
["Infusión: batalla"] = {
266486,
},
["Infusión: intelecto"] = {
266488,
},
["Infusión: entereza"] = {
266490,
},
["Esencia de la tormenta"] = {
266491,
},
["Salida aplastante"] = {
266495,
},
["Infusión: sabiduría"] = {
266496,
},
["Fragmento de alma potenciado"] = {
266504,
},
["Garra sajadora"] = {
266505,
289848,
374865,
396476,
1258136,
},
["Reiniciar fragmento de alma"] = {
266507,
},
["Consumir carga"] = {
266512,
},
["Ataque coordinado"] = {
266779,
360952,
360969,
361735,
361736,
361738,
377572,
1249769,
1249986,
1249989,
},
["Engendrar guerrero qiraji"] = {
266913,
},
["Invocar destrero de los Valiente"] = {
266914,
},
["Sorpresa de sáurido: finalización"] = {
266915,
266916,
},
["Nacido para ser salvaje"] = {
266921,
},
["Montura subadulta"] = {
266922,
},
["Galvanizado"] = {
266923,
},
["Albatros alacieno"] = {
266925,
},
["Sobrecarga de electrochoque"] = {
266927,
},
["Imposible marcar a Benjin"] = {
266928,
},
["¡Guau!"] = {
266931,
468449,
1238814,
1241247,
},
["Glóbulos de azerita"] = {
266936,
279955,
279956,
279958,
},
["¡Encontrado!"] = {
266938,
},
["Relámpago robado"] = {
266945,
},
["Embestida viciosa"] = {
266946,
266947,
389054,
},
["Atavío de Dientenegro"] = {
266950,
},
["Atavío de las Ratas de Pantoque"] = {
266952,
},
["Llevando criminal"] = {
266955,
},
["Decir a Albaclara que vuelva con el alcalde"] = {
266956,
},
["Creando fuego alquímico fallido: saltando"] = {
266960,
},
["Vial de aroma"] = {
266966,
267232,
},
["Tormenta imbuida"] = {
266980,
278583,
},
["Invocar a Plumasangre"] = {
266983,
},
["Tirando de cuerda"] = {
266984,
421505,
421507,
421514,
421517,
421518,
421537,
421538,
1247034,
},
["Recolectar agua"] = {
266986,
431693,
},
["Estatua derribada"] = {
266987,
266997,
},
["Haz de estatua"] = {
266990,
},
["Lanzamiento inverso: haz de estatua"] = {
266991,
},
["Bala explosiva"] = {
267000,
267001,
},
["Hoja de la falla"] = {
267005,
},
["Caballo lento"] = {
267011,
},
["Impacto de estatua"] = {
267012,
},
["Estranguladoras"] = {
267024,
267039,
},
["Cepo para animales"] = {
267025,
267042,
},
["Flor gigante"] = {
267026,
267043,
},
["Semilla resplandeciente"] = {
267029,
267040,
},
["Cajón pesado"] = {
267030,
267041,
286791,
},
["Destripado"] = {
267032,
},
["Susurros de poder"] = {
267034,
267037,
},
["Expectorar"] = {
267035,
},
["Puerta golpeada"] = {
267036,
267073,
267074,
267075,
267076,
267078,
267679,
267681,
},
["Invocar subadulto"] = {
267046,
},
["Fragmento de falla"] = {
267052,
},
["Sables sombríos"] = {
267054,
270565,
},
["Invocar retoño del Vacío"] = {
267065,
},
["Abrir falla inestable"] = {
267067,
},
["Añublo de G'huun"] = {
267080,
267103,
274723,
274725,
},
["Mazo de Mareas"] = {
267081,
},
["Mover a Arena"] = {
267082,
},
["Mazo de Borrascas"] = {
267083,
},
["Mazo de Profunidades"] = {
267085,
276176,
},
["Confianza"] = {
267086,
334341,
},
["Mazo de Bloqueos"] = {
267087,
276202,
},
["Poder restaurado"] = {
267107,
},
["Crear ciudadela: Zandalar"] = {
267109,
},
["Combustión súbita"] = {
267115,
},
["Pasos"] = {
267119,
},
["Más cerca"] = {
267128,
},
["Sostener martillo"] = {
267132,
279952,
1265374,
1312024,
},
["Patear botella"] = {
267135,
},
["Invocar mecazancudo"] = {
267136,
},
["Rocío de monedas"] = {
267138,
},
["Blindando"] = {
267140,
267141,
},
["Invocar vehículo pterrordáctilo"] = {
267142,
},
["Invocar a Raal y Ata"] = {
267143,
},
["Aura de Raal"] = {
267147,
267148,
267149,
},
["Desertor encontrado"] = {
267150,
},
["Inspiración oscura"] = {
267157,
274264,
},
["Fauces perversas"] = {
267170,
270569,
},
["Fuerza demoníaca"] = {
267171,
},
["Tiburón muerto"] = {
267174,
},
["Reacción de cría tortoliana"] = {
267175,
},
["Elemental diminuto en un tarro"] = {
267177,
},
["Colocar incienso"] = {
267184,
355202,
400696,
},
["Misil de Rocío de monedas"] = {
267185,
},
["Cólera del tigre"] = {
267188,
267254,
},
["Add Rep"] = {
267190,
},
["Haz cosmético de invocación de taumaturgo Anub'ar"] = {
267191,
},
["Invocar a taumaturgo Anub'ar"] = {
267192,
},
["Barril rojo explosivo"] = {
267193,
272708,
},
["Venda de lino espuma de marea"] = {
267201,
},
["Venda de mar profundo"] = {
267202,
},
["Bombarderos de azote de bilis"] = {
267211,
267212,
267213,
282248,
},
["Almas sacrificadas"] = {
267214,
272591,
},
["Consumo demoníaco"] = {
267215,
267971,
267972,
},
["Talismán calmante"] = {
267223,
267224,
267225,
},
["N'Zoth Stalker Transform"] = {
267236,
},
["N'Zoth Ability Stalker Transform"] = {
267238,
},
["Recoger pergamino"] = {
267240,
},
["Bombardeo de nave aérea"] = {
267250,
267289,
267378,
},
["Lanzar azerita"] = {
267252,
},
["Muro terrestre"] = {
267256,
},
["Sostener botín"] = {
267263,
},
["Soltar botín"] = {
267265,
},
["Kua'fon"] = {
267270,
301841,
},
["Susurro de Jani"] = {
267272,
},
["Lobo temible Mag'har"] = {
267274,
},
["Obstáculo de carro"] = {
267281,
281615,
},
["Golpe de obstáculo"] = {
267286,
},
["Teletransporte al inicio"] = {
267294,
342669,
},
["Invocar perro fantasma"] = {
267296,
},
["Regreso de flota"] = {
267298,
},
["Llamada al abismo"] = {
267299,
267304,
267306,
},
["Obstáculo de tablón"] = {
267307,
},
["Poderío del Vacío"] = {
267312,
1241715,
},
["Maestría: Sentencia del Alto Señor"] = {
267316,
},
["Barcaza de Kul Tiras"] = {
267320,
},
["Obstáculo de pila de madera"] = {
267323,
},
["Dado trucado: Maestría"] = {
267325,
267326,
},
["Dado trucado: Celeridad"] = {
267327,
267329,
},
["Dado trucado: Golpe crítico"] = {
267330,
267331,
},
["Dados molones de Sweete"] = {
267337,
274835,
},
["Cancelar Pergamino de combustión"] = {
267338,
},
["Disparo de Priscilla"] = {
267339,
},
["Baluarte de Vorrik"] = {
267347,
},
["Cólera de Vorrik"] = {
267349,
},
["Brebaje de las Ratas de Pantoque"] = {
267351,
281357,
},
["Obstáculo de barril"] = {
267355,
281617,
},
["Fiesteros de las Ratas de Pantoque"] = {
267358,
},
["Alcance de la Ciudad Sumergida"] = {
267360,
267425,
267442,
267444,
267542,
274556,
278209,
},
["Recarga de Vorrik"] = {
267361,
},
["Comunión velada"] = {
267362,
},
["Lightning Orb Collector (Not Displayed)"] = {
267366,
},
["Silencio de los loa"] = {
267369,
},
["Abrazo del bosque"] = {
267374,
},
["Miel pegajosa"] = {
267375,
267379,
267399,
438980,
438997,
439003,
439005,
},
["Piedra de hogar de Zuldazar"] = {
267381,
},
["Imagen de lord Canto Tormenta"] = {
267384,
},
["Interactuar (Invocar crolusco de Korthek)"] = {
267386,
},
["Sujetar jarra de mendigo"] = {
267387,
},
["¡Hora de luchar!"] = {
267389,
},
["Glándula venenosa ponzoñosa"] = {
267402,
},
["Teletransportarse objetivo a sí mismo"] = {
267414,
267415,
319517,
},
["Carretilla de repollos"] = {
267417,
281626,
},
["Summon Jangalar's Projection Ben'jin"] = {
267421,
},
["Asistencia de jefe 1"] = {
267422,
},
["Mecer a bebé"] = {
267424,
},
["Mecer a gato"] = {
267426,
269579,
},
["Mecer cesta"] = {
267429,
268034,
268057,
268058,
268060,
268083,
},
["Canalización de brutosaurio"] = {
267431,
},
["Activar meca"] = {
267433,
1213893,
},
["Despachar a las brujas"] = {
267436,
},
["Summon Jangalar's Projection Maka'fon"] = {
267440,
},
["Hacha dentada"] = {
267441,
407120,
456653,
},
["Montar en meca"] = {
267443,
},
["Ride Battle Krolusk - Player (Reverse Cast)"] = {
267451,
},
["Crolusco de batalla"] = {
267456,
272731,
},
["Luz del protector"] = {
267461,
},
["Erupción putrefacta"] = {
267462,
},
["Electrocución letal"] = {
267463,
},
["Chispas sueltas"] = {
267473,
267483,
267484,
267493,
268598,
271297,
273233,
273234,
273235,
273240,
274564,
274568,
281428,
1225638,
},
["La X marca el lugar"] = {
267481,
333403,
},
["Reflejo helado"] = {
267487,
267488,
},
["Topografía Zandalari"] = {
267490,
},
["Explosión de hidromiel"] = {
267492,
267507,
},
["Dirigiendo"] = {
267497,
324798,
324800,
},
["Artesanía Zandalari"] = {
267498,
},
["Mil Fauces"] = {
267509,
278827,
278830,
278834,
},
["Asistencia de teletransporte de médico brujo"] = {
267519,
273050,
},
["Oleada cortante"] = {
267522,
267523,
},
["La Ciudad Sumergida"] = {
267524,
267525,
},
["Aplicar carga"] = {
267529,
},
["Bendición de la Naturaleza"] = {
267530,
343043,
343047,
343048,
},
["Remolino de hojas"] = {
267531,
267533,
272374,
272377,
272397,
},
["Garras de miel"] = {
267532,
},
["Comprobar progreso"] = {
267538,
},
["Apoquinar"] = {
267546,
},
["Fondos insuficientes"] = {
267547,
},
["Despertar de leviatán"] = {
267548,
},
["Enjambre de avispones"] = {
267550,
},
["Presencia divina perturbadora"] = {
267552,
268275,
},
["Frenesí de polen"] = {
267553,
},
["Trituradora"] = {
267562,
351976,
395499,
},
["Campamento médico"] = {
267563,
},
["Gnomo mago"] = {
267564,
},
["Balas de cañón"] = {
267565,
},
["Rejuveneciendo"] = {
267608,
300409,
330615,
},
["Éxito de logro"] = {
267613,
270325,
333096,
},
["Rama potenciadora"] = {
267614,
},
["Babosa asoladora"] = {
267616,
},
["Drenar fluidos"] = {
267618,
334748,
334749,
338690,
},
["Teletransporte a: Silithus"] = {
267619,
269799,
453374,
},
["Venganza divina"] = {
267620,
267621,
267975,
},
["Destruir puerta de supresión"] = {
267624,
},
["Barra de energía de Oscuridad emergente"] = {
267625,
267629,
},
["Marca de ceniza"] = {
267627,
},
["Mansión Crestavía: acercamiento de Gorak Tul"] = {
267628,
},
["Misiones del mundo de Magni"] = {
267630,
},
["Kill Credit: Iron"] = {
267632,
},
["Arrebatar"] = {
267633,
339586,
447411,
447440,
450191,
450199,
450343,
450345,
450357,
452096,
452100,
456519,
456521,
461820,
},
["Caparazón salobre"] = {
267634,
},
["Introducción de Nazmir realizada"] = {
267635,
},
["Ritual de tormenta"] = {
267636,
267640,
267644,
271037,
},
["Visión de portal enigmático"] = {
267638,
},
["Quemar corrupción"] = {
267639,
1311956,
},
["Invocar falla enigmática"] = {
267641,
},
["Misiles de órgano"] = {
267643,
267646,
},
["Fragmento sombrío"] = {
267645,
},
["Absorbiendo azerita"] = {
267647,
268335,
269702,
269704,
277418,
284236,
},
["Madriloma se une a la batalla"] = {
267651,
267652,
},
["Grix trabajando en la forja"] = {
267653,
},
["Muerte de fungimántico"] = {
267654,
},
["Contagio impuro"] = {
267657,
267659,
267660,
},
["Grix trabajando en el yunque"] = {
267658,
281608,
},
["Llamando a peón"] = {
267661,
},
["Depósitos de hierro"] = {
267662,
},
["Portal: Zuldazar"] = {
267663,
268778,
271204,
299895,
},
["Velocidad vital"] = {
267665,
},
["Carga de Madriloma"] = {
267668,
267670,
},
["Cosmetic Missile Transform"] = {
267669,
},
["Vientos de guerra"] = {
267671,
269214,
270675,
},
["Arreglo de plantilla de Nazmir"] = {
267673,
},
["Garras de espinas"] = {
267676,
},
["Niebla cegadora"] = {
267682,
},
["Venas de azerita"] = {
267683,
270673,
270674,
283311,
},
["Fin de conversación de persecución"] = {
267689,
},
["Caos gigante"] = {
267690,
},
["Priscilla Talking Head 1"] = {
267691,
},
["Priscilla Talking Head 2"] = {
267692,
},
["Priscilla Talking Head 3"] = {
267693,
},
["Mansión Crestavía: Conversación de acercamiento de lady Crestavía"] = {
267694,
},
["Llevar bolas de cañón"] = {
267695,
273601,
275815,
},
["Mansión Crestavía: Gorak Tul derrotado"] = {
267696,
},
["Arena Leash Area Trigger 100 yds / 80 yds"] = {
267699,
},
["Mirada de G'huun"] = {
267700,
275160,
},
["Protección de correa"] = {
267701,
},
["Confinar"] = {
267702,
267707,
271555,
271556,
271569,
},
["Crédito de Klonk"] = {
267703,
},
["Crédito de Fixi"] = {
267704,
},
["Crédito de Kane"] = {
267705,
},
["Crédito de Klause"] = {
267706,
},
["Abrir sarcófago"] = {
267758,
271290,
1316958,
1316960,
},
["Alerta de protección a distancia"] = {
267760,
},
["Hacha espantosa"] = {
267762,
},
["Descarga miserable"] = {
267763,
},
["Forcejeo"] = {
267764,
},
["Teach Taxi Node: Ferry - Eastpoint Station"] = {
267765,
},
["Brackish Void Base Cosmetic"] = {
267766,
},
["Ritual de momificación"] = {
267770,
267834,
},
["Provisiones de hierro"] = {
267773,
282551,
},
["Añadir temporizador de Nova de las Sombras"] = {
267776,
267777,
},
["Arena Leash Area Trigger 70 yds / 50 yds"] = {
267779,
},
["Misil de Celeridad Arcana"] = {
267780,
},
["Saciedad de esencia"] = {
267784,
281186,
},
["Disparo infame"] = {
267786,
},
["Golpe desinfectante"] = {
267787,
},
["Corrupción de azerita"] = {
267788,
267921,
268351,
271960,
272044,
272174,
275981,
276067,
},
["Bote de remos de Kul Tiras"] = {
267794,
270468,
271202,
277551,
},
["Disparo ígneo"] = {
267796,
},
["Alerta de autodestrucción"] = {
267804,
},
["Red de defensa"] = {
267810,
267821,
267831,
267832,
267833,
279687,
279692,
1270741,
},
["Huésped sangriento"] = {
267813,
268099,
268103,
},
["Ocupante de la 1.ª sala"] = {
267814,
},
["Intención oscura"] = {
267815,
267816,
268074,
269507,
},
["Ocupante de la 2.ª sala"] = {
267817,
},
["Viento cortante"] = {
267818,
275880,
328540,
},
["Ocupante de la 3.ª sala"] = {
267819,
},
["Canto de Nahjeen"] = {
267822,
},
["Herida de azerita"] = {
267823,
285629,
},
["Herir alma"] = {
267824,
},
["Botella de Zauljin"] = {
267828,
},
["Establecer mapa de piedra angular: Arboleda Corazón Oscuro"] = {
267835,
1237297,
},
["Derribo de cueva"] = {
267837,
},
["Marcar como malo"] = {
267843,
1316988,
},
["Establecer mapa de piedra angular: Torreón Grajo Negro"] = {
267846,
},
["Establecer mapa de piedra angular: Catedral de la Noche Eterna"] = {
267847,
},
["Establecer mapa de piedra angular: Corte de las Estrellas"] = {
267848,
},
["Establecer mapa de piedra angular: Ojo de Azshara"] = {
267849,
},
["Establecer mapa de piedra angular: Cámaras del Valor"] = {
267850,
},
["Establecer mapa de piedra angular: Fauce de Almas"] = {
267851,
},
["Establecer mapa de piedra angular: Karazhan inferior"] = {
267852,
},
["Establecer mapa de piedra angular: Karazhan superior"] = {
267853,
},
["Establecer mapa de piedra angular: Trono del Triunvirato"] = {
267854,
},
["Establecer mapa de piedra angular: La Arquería"] = {
267855,
},
["Establecer mapa de piedra angular: Cámara de las Celadoras"] = {
267856,
},
["Establecer nivel de piedra angular: 15"] = {
267857,
},
["Establecer nivel de piedra angular: 16"] = {
267858,
},
["Establecer nivel de piedra angular: 17"] = {
267860,
},
["Establecer nivel de piedra angular: 18"] = {
267861,
},
["Establecer nivel de piedra angular: 19"] = {
267862,
},
["Establecer nivel de piedra angular: 20"] = {
267863,
},
["Establecer nivel de piedra angular: 21"] = {
267864,
},
["Establecer nivel de piedra angular: 22"] = {
267865,
},
["Establecer nivel de piedra angular: 23"] = {
267866,
},
["Establecer nivel de piedra angular: 24"] = {
267867,
},
["Establecer nivel de piedra angular: 25"] = {
267868,
},
["Establecer nivel de piedra angular: 26"] = {
267869,
},
["Establecer nivel de piedra angular: 27"] = {
267870,
},
["Establecer nivel de piedra angular: 28"] = {
267871,
},
["Establecer nivel de piedra angular: 29"] = {
267872,
},
["Establecer nivel de piedra angular: 30"] = {
267873,
},
["Casco recuperado"] = {
267876,
},
["Portal: Boralus"] = {
267877,
268969,
281400,
288621,
299651,
},
["En camino"] = {
267879,
292113,
292580,
},
["Vinculaheridas"] = {
267880,
269085,
270677,
},
["Alivio concentrado"] = {
267882,
272258,
272260,
},
["Salvador"] = {
267883,
269108,
270679,
441149,
441150,
441151,
},
["Escalofrío vigorizante"] = {
267884,
272275,
272276,
272428,
272436,
},
["Recuperación efímera"] = {
267886,
272570,
272572,
289362,
},
["Resguardo de presteza"] = {
267888,
267890,
267891,
267902,
},
["Presagios benditos"] = {
267889,
271818,
271843,
280052,
},
["Crecimiento sinérgico"] = {
267892,
272087,
272089,
272090,
272091,
272092,
272093,
272094,
272095,
},
["Bendición de Proaférrea"] = {
267901,
},
["Resguardo de refuerzo"] = {
267903,
267904,
267905,
267952,
268186,
272001,
272002,
},
["Corazón de Azeroth"] = {
267913,
268338,
271170,
271184,
271378,
275824,
275825,
275828,
277253,
277282,
277286,
277287,
277293,
277336,
277384,
277412,
277413,
277419,
277442,
280027,
283189,
285628,
285630,
285649,
285651,
285657,
292125,
292126,
292136,
295053,
296709,
301991,
302869,
302908,
305260,
305270,
311981,
471443,
1264161,
1264163,
},
["Drenar lanzatinta"] = {
267917,
267918,
},
["Guardián eterno"] = {
267922,
267923,
269351,
269361,
},
["Descanso eterno"] = {
267924,
},
["Pergamino de cuerospalda"] = {
267925,
},
["Bastón"] = {
267928,
},
["Resguardos defensivos"] = {
267931,
},
["Partida de ferri"] = {
267932,
},
["Electrocutado"] = {
267956,
355683,
358168,
413567,
},
["Reiniciar defensas"] = {
267957,
},
["Siguiente túnel de viento: este"] = {
267967,
},
["Siguiente túnel de viento: oeste"] = {
267968,
},
["Golpe de las mareas"] = {
267973,
},
["Esencia entrelazada"] = {
267979,
},
["Aura protectora"] = {
267981,
},
["Mirada protectora"] = {
267982,
},
["Invocar a príncipe Malchezaar"] = {
267986,
},
["Invocar a sátiro Illidari"] = {
267987,
},
["Invocar can del averno sañoso"] = {
267988,
},
["Invocar ojo de Gul'dan"] = {
267989,
},
["Invocar terror del Vacío"] = {
267991,
},
["Invocar azote de bilis"] = {
267992,
},
["Invocar can oscuro"] = {
267996,
},
["Disolver portal abisal"] = {
268002,
272443,
281311,
},
["Trepar muro"] = {
268003,
},
["Ataque desgarrador"] = {
268007,
303501,
375937,
442442,
},
["Amuleto de serpiente"] = {
268008,
},
["Provisiones de hierro - Se pueden recoger"] = {
268026,
282550,
},
["Torrentes de alivio"] = {
268030,
},
["Abandonar a Krag'wa el Terrible"] = {
268032,
},
["Vainas de esporas persistentes"] = {
268035,
268062,
268068,
278708,
},
["Añadir afijo de piedra angular: Tiránica"] = {
268036,
},
["Añadir afijo de piedra angular: Reforzada"] = {
268037,
},
["Añadir afijo de piedra angular: Bullente"] = {
268038,
},
["Añadir afijo de piedra angular: Volcánica"] = {
268039,
},
["Añadir afijo de piedra angular: Inquieta"] = {
268040,
},
["Añadir afijo de piedra angular: Furibunda"] = {
268041,
},
["Añadir afijo de piedra angular: Necrótica"] = {
268042,
},
["Almas ardientes"] = {
268045,
268047,
},
["Añadir afijo de piedra angular: Potenciante"] = {
268049,
},
["Ancla de vinculación"] = {
268050,
268059,
},
["Añadir afijo de piedra angular: Dolorosa"] = {
268051,
},
["Añadir afijo de piedra angular: Sanguina"] = {
268052,
},
["Añadir afijo de piedra angular: Sísmica"] = {
268053,
},
["Añadir afijo de piedra angular: Explosiva"] = {
268055,
},
["Añadir afijo de piedra angular: Detonante"] = {
268056,
},
["Teletransporte a Nazmir"] = {
268064,
274186,
},
["Comunicándose con Torga"] = {
268069,
},
["Decirle a Cesi que se mueva a la cala"] = {
268073,
},
["Aura de apatía"] = {
268077,
268080,
},
["Purga purificadora"] = {
268089,
268095,
269051,
269057,
279200,
},
["Error - Demasiado hierro"] = {
268096,
},
["Error - No hay hierro que recoger"] = {
268101,
},
["X-P100D"] = {
268128,
268282,
},
["Refresco de Kaja'Cola"] = {
268129,
268130,
},
["Fuerza menguante"] = {
268140,
268144,
},
["Cañón de cuerda"] = {
268167,
},
["Tortura ritual"] = {
268170,
268672,
},
["Ritual torturador"] = {
268171,
268673,
},
["Zarcillos de corrupción"] = {
268174,
},
["Atracador del Vacío"] = {
268175,
},
["Resguardo de presteza menor"] = {
268183,
268184,
},
["Chorro helado"] = {
268185,
280604,
1214776,
},
["Crustáceo salobre"] = {
268191,
},
["Ritual de viento"] = {
268195,
274440,
297981,
298006,
},
["Cascada salobre"] = {
268197,
},
["Corrupción aferradora"] = {
268198,
},
["Eclosionar huevos verdes"] = {
268199,
},
["Eclosionar huevos marrones"] = {
268200,
},
["Leer pergaminos"] = {
268205,
},
["Portal siniestro"] = {
268208,
},
["Presenciar visión del pasado"] = {
268209,
268369,
268370,
268371,
},
["Resguardo de refuerzo menor"] = {
268211,
268212,
},
["Grabar carne"] = {
268214,
},
["Cadena Pétrea"] = {
268215,
},
["Ride Vehicle"] = {
268221,
270231,
270272,
270273,
368031,
},
["Cavar en la arena"] = {
268225,
},
["Flagelo carmesí"] = {
268230,
},
["Registrando ubicación"] = {
268232,
},
["Choque electrizante"] = {
268233,
},
["Murciélago mensajero Nazmani"] = {
268235,
268410,
},
["Tormenta quiebrabarcos"] = {
268236,
268239,
268242,
},
["Grito silenciador"] = {
268240,
},
["Contramaestre Jamboya"] = {
268241,
},
["Haz defensivo de Uldir"] = {
268245,
268253,
269827,
274921,
275228,
275432,
275441,
275445,
277717,
277742,
277961,
277973,
280436,
281412,
281642,
281644,
284631,
284632,
284633,
},
["Arena exterior"] = {
268247,
268269,
},
["Fase 2"] = {
268251,
466706,
1224404,
1224405,
1293480,
1293481,
},
["Marcar misión"] = {
268254,
275710,
305258,
431124,
431126,
431127,
431130,
1248019,
},
["Invocar engendro de G'huun"] = {
268262,
268266,
268268,
271813,
},
["Herida de azerita grande"] = {
268267,
},
["Conmoción atroz"] = {
268271,
268278,
},
["Machaque profundo"] = {
268273,
268276,
268279,
},
["Lanzar comida podrida"] = {
268274,
},
["Recuperando placas"] = {
268295,
},
["Morder a intendente"] = {
268297,
},
["¡Largo!"] = {
268303,
407808,
445247,
1298258,
},
["Soltando"] = {
268304,
},
["Cadencia discordante"] = {
268306,
268307,
268308,
},
["Favor de clamavendavales"] = {
268311,
268314,
281651,
},
["Apariencia cambiante"] = {
268312,
274305,
},
["Devoración de raptor"] = {
268313,
},
["Ráfaga de miel"] = {
268316,
},
["Desgarrar mente"] = {
268317,
},
["Toque de los ahogados"] = {
268322,
312537,
},
["Vuelo de los abejorros"] = {
268330,
268331,
268333,
268334,
},
["Estasis cristalina"] = {
268343,
},
["Supresión de azerita"] = {
268345,
},
["Retirada ágil"] = {
268346,
269036,
272418,
},
["Cinta"] = {
268349,
452010,
},
["Furia del mar"] = {
268350,
},
["Carga minera"] = {
268361,
268362,
268363,
268364,
268365,
280454,
418807,
418808,
},
["¿Volar?"] = {
268372,
},
["Volar es difícil"] = {
268374,
},
["Leer mente"] = {
268375,
},
["Abandonar misión: Flynn del encierro"] = {
268384,
},
["Restos contagiosos"] = {
268385,
268387,
},
["Activar extractor"] = {
268389,
285835,
285853,
},
["Ataque mental"] = {
268391,
296537,
},
["Pesca en arena"] = {
268395,
},
["Reverse Cast Ride Vehicle, Seat 3"] = {
268396,
},
["Montar en lancha de desembarco"] = {
268407,
272323,
},
["Cañón de mano de Disparo reductor"] = {
268409,
},
["Disparo reductor"] = {
268411,
},
["Acribillador de arena"] = {
268422,
},
["Lancha de desembarco - Saltar"] = {
268425,
},
["Invocar a Victoria"] = {
268430,
},
["Fortificación de azerita"] = {
268435,
270658,
270659,
},
["Ballesta de disparatormenta"] = {
268436,
},
["Rostro impasible"] = {
268437,
270117,
270654,
},
["Vibraciones beneficiosas"] = {
268439,
},
["Corazón de elemental resonador"] = {
268441,
},
["Prevención de prueba de alcance"] = {
268442,
},
["Salva terrorífica"] = {
268443,
268927,
268928,
268933,
268940,
268944,
273557,
273558,
273560,
273561,
273660,
273661,
273662,
273663,
279568,
281393,
324417,
339162,
},
["Protocolo de reparación de emergencia"] = {
268444,
1214708,
},
["Añublo persistente"] = {
268450,
},
["Inicio de oleada 1"] = {
268451,
},
["Sed de aventura"] = {
268462,
},
["Sed de tesoro"] = {
268464,
},
["Descarga de posesión"] = {
268465,
268470,
268486,
},
["Sed de brebaje"] = {
268468,
},
["Invocar a acompañantes"] = {
268482,
},
["Lanzar tronco"] = {
268483,
},
["Equipar máscara"] = {
268485,
},
["Viejo Roehueso"] = {
268490,
},
["Poción volátil"] = {
268494,
284059,
},
["Piqueta"] = {
268499,
277865,
},
["Veneno de víbora"] = {
268501,
268552,
356730,
},
["Semilla de tormenta de anciano"] = {
268503,
273936,
},
["¡Hora del té!"] = {
268504,
},
["Campanillas de vendaval"] = {
268506,
268518,
},
["Regatear poder"] = {
268507,
268519,
},
["Reliquia de los Creadores"] = {
268508,
268520,
},
["Soltar barro"] = {
268509,
268526,
},
["Funcionario"] = {
268514,
},
["Espora terrible"] = {
268516,
268524,
},
["Intimidador trol"] = {
268521,
},
["Alguita de primalista"] = {
268522,
325687,
},
["Barrera de sonido"] = {
268531,
268532,
314323,
314332,
314384,
},
["Que no te falte de nada"] = {
268533,
268534,
},
["Lo mejor"] = {
268535,
268536,
},
["Relámpago embotellado"] = {
268544,
},
["Exposición"] = {
268546,
268547,
347142,
},
["Orgullo de grifo"] = {
268550,
},
["Bote de petróleo viviente"] = {
268553,
268554,
},
["Tarro de miel luminoso"] = {
268557,
268558,
},
["Cuentas rituales de Rikal"] = {
268566,
268567,
},
["Evitar huida"] = {
268582,
},
["Interactable Info"] = {
268585,
},
["Combo de hojas"] = {
268586,
268587,
268589,
268590,
268591,
269503,
1303205,
},
["Destino de Carga de salto"] = {
268593,
281430,
281431,
285890,
351891,
355946,
355952,
1245709,
},
["Caminante lejano"] = {
268594,
270621,
270653,
},
["Baluarte de las masas"] = {
268595,
270655,
270656,
270657,
309366,
},
["Pellejo de gemas"] = {
268596,
270576,
270579,
},
["Velocidad vampírica"] = {
268599,
269238,
269239,
270652,
434028,
434029,
},
["Independencia"] = {
268600,
270660,
270661,
309352,
},
["Visión del maestro"] = {
268602,
268603,
},
["Catalizador goblin"] = {
268607,
},
["Manipulador de potencia"] = {
268609,
268610,
},
["Veneno de Dientebilis"] = {
268611,
},
["Maldición de Bichocoma"] = {
268612,
},
["Magia de Paramosca"] = {
268613,
},
["Marejada de vudú"] = {
268616,
268617,
},
["Muy herido"] = {
268618,
},
["Frenesí de diemetradón"] = {
268619,
268620,
},
["Bomba de humo de ocupante de la 1.ª sala"] = {
268625,
},
["Invocar perforadora "] = {
268626,
},
["Reina roja - Sala uno"] = {
268631,
284585,
},
["Prueba de combate fallida"] = {
268639,
},
["Disparador del enjambre ranishu"] = {
268642,
269038,
},
["Prueba de combate superada"] = {
268644,
},
["Enjambre ranishu"] = {
268647,
},
["Luz de llama"] = {
268648,
},
["Cólera de tormentas"] = {
268653,
268654,
268655,
268656,
268657,
268658,
268659,
268660,
268662,
268663,
268671,
270129,
270130,
270131,
276914,
276915,
276917,
},
["Quemar canoa"] = {
268666,
},
["Portal a más allá"] = {
268674,
268685,
},
["Caña de pesca en arena"] = {
268692,
},
["Revelación de Zul"] = {
268693,
268738,
},
["Invocar oveja negra"] = {
268694,
},
["Alimentar hiena"] = {
268695,
268802,
},
["Ofrecer golosina"] = {
268696,
354098,
417648,
},
["Cancelar Invocar oveja negra"] = {
268697,
},
["Crear pólvora"] = {
268698,
},
["Recorrido del centro: conversación 04"] = {
268699,
},
["Temblor furioso"] = {
268702,
268704,
},
["Activar Soltar bomba"] = {
268711,
},
["Bolsa de bombas"] = {
268712,
268713,
271171,
},
["Montar en el barco de Jamboya"] = {
268716,
268881,
274161,
},
["Barco de Jamboya"] = {
268720,
},
["Invocar a guardián de contramaestre Jamboya"] = {
268731,
},
["Ataque de la Horda"] = {
268750,
},
["Desaparición de Victoria"] = {
268751,
268773,
},
["Muerto a la vista"] = {
268756,
268758,
268769,
},
["Torrente giratorio"] = {
268768,
268779,
},
["Saltar de la nave"] = {
268770,
},
["Catalejo del capitán aterrador"] = {
268771,
},
["Artillería inestable"] = {
268774,
268963,
268976,
268986,
268995,
269015,
},
["Armadura de batalla Amani"] = {
268776,
},
["Portal: Salas de Comunión"] = {
268780,
},
["Expulsar al capitán de la nave"] = {
268784,
},
["Transmutar: enemigo en baba"] = {
268791,
268797,
},
["Llevar saco de grano"] = {
268799,
279563,
1232067,
},
["Martillo espiritual"] = {
268807,
268809,
268813,
268825,
},
["Mutación inestable"] = {
268810,
408788,
409876,
},
["Dando una patada"] = {
268812,
1242533,
},
["Sangre enriquecida con azerita"] = {
268815,
},
["Canalización de azerita"] = {
268817,
},
["Tajo rápido"] = {
268818,
},
["Aura temible"] = {
268819,
},
["Aliento rejuvenecedor"] = {
268826,
268848,
269498,
},
["Sangre de mis enemigos"] = {
268828,
268836,
},
["Recogiendo leche"] = {
268830,
276716,
},
["Dolencia oscura"] = {
268837,
},
["Mochila de dinamita"] = {
268838,
},
["Ordeñada"] = {
268840,
},
["¡Cabra equivocada!"] = {
268845,
},
["Hoja de eco"] = {
268846,
473261,
},
["Desaparición de Taelia"] = {
268847,
},
["Navegación versátil"] = {
268852,
268854,
268855,
268856,
268878,
268879,
},
["Clon de sangre corrupta"] = {
268853,
268871,
268875,
279675,
279694,
},
["Ala presta"] = {
268857,
268873,
},
["Cañón de fuerza"] = {
268865,
268872,
},
["Botón activador"] = {
268867,
340508,
362860,
},
["Puente"] = {
268876,
},
["Mente estimulada"] = {
268880,
},
["Tocando la flauta"] = {
268883,
268885,
409872,
},
["Rugido espeluznante"] = {
268886,
},
["Navegación rápida"] = {
268887,
268888,
268893,
268894,
268895,
268897,
},
["Paquete de Marie recogido"] = {
268889,
},
["Navegación maestra"] = {
268898,
268899,
268900,
268901,
268902,
268903,
},
["Navegación mortal"] = {
268904,
268905,
268906,
268907,
268908,
268909,
},
["Navegación incondicional"] = {
268910,
268911,
268912,
268913,
268914,
268915,
},
["Invocar a contramaestre Jamboya"] = {
268920,
274170,
},
["Recoger tesoro"] = {
268929,
},
["Salto sísmico"] = {
268932,
268936,
273654,
273656,
320789,
390826,
392087,
392088,
435454,
435455,
435461,
435510,
435511,
435512,
435729,
435731,
435733,
435757,
435758,
435762,
1215242,
1303323,
1303324,
1303325,
1303326,
1303327,
1303328,
},
["Quartermaster Tulmac Spawn - Treasure Check"] = {
268939,
},
["Invocar a intendente Tulmac"] = {
268946,
274181,
},
["Defender retaguardia"] = {
268947,
},
["Invocar a artillero Bosanya"] = {
268957,
274185,
},
["Invocar a Jukanga el Soplón"] = {
268961,
274183,
},
["Plantando semillas"] = {
268962,
398599,
418615,
},
["Red de lino espuma de marea"] = {
268965,
268982,
},
["Red de mar profundo enganchada"] = {
268966,
268983,
},
["Zarpa terrestre"] = {
268967,
268970,
268974,
},
["Tótem Cosechaalmas periódico"] = {
268977,
269074,
},
["Tótem Cosechaalmas"] = {
268980,
269060,
269084,
},
["Secuencia de cañón"] = {
268981,
286326,
286387,
},
["Poción de carnificación"] = {
268985,
},
["Entrada del Campamento Última Brisa"] = {
268992,
},
["Esqueletos se unen a vulpera"] = {
268997,
},
["Alma prendida"] = {
268998,
},
["Rama de Fuegotorvo"] = {
268999,
},
["Defender a la izquierda"] = {
269000,
},
["Defender a la derecha"] = {
269004,
},
["Controlando cañón"] = {
269008,
},
["Multipinchazo eléctrico"] = {
269009,
},
["Onda de choque"] = {
269011,
},
["Invocar carne"] = {
269013,
269018,
269019,
269020,
269024,
269025,
269026,
269027,
},
["Miel cristalizada"] = {
269017,
},
["Despertar al Vacío"] = {
269021,
269094,
269095,
269097,
},
["Raptor Spawn Splash"] = {
269023,
},
["Aura de guardián de Cyrus"] = {
269028,
},
["Despejar la cubierta"] = {
269029,
281579,
},
["Aura de guardián Aterravermis"] = {
269030,
},
["Artillería pesada"] = {
269040,
273322,
273710,
273715,
273716,
273718,
273720,
273721,
277965,
280933,
280934,
441960,
441990,
442362,
442421,
442440,
442452,
442531,
464212,
},
["Clon de jugador"] = {
269041,
269042,
361669,
},
["Colocado"] = {
269043,
269626,
},
["Brebaje experimental"] = {
269045,
376193,
},
["Lanzamiento llameante"] = {
269047,
269048,
269052,
269053,
269061,
269070,
},
["Deflagración de arena"] = {
269049,
296432,
},
["Objetivo de encontrar a Cyrus completado"] = {
269054,
},
["Forma de las Sombras de Zul"] = {
269058,
},
["Llave esqueleto de monelita"] = {
269062,
269064,
},
["Pergamino de desbloqueo"] = {
269063,
269065,
280493,
},
["Momia cubierta de oro"] = {
269066,
},
["Bomba de mojo Bombsamdi"] = {
269068,
269069,
},
["Espíritu de momia"] = {
269071,
269075,
},
["Cólera de Vig'Goth"] = {
269073,
277527,
277528,
277529,
277534,
277535,
277537,
},
["Zul->Canalización de sombra de Dazar"] = {
269077,
},
["Alistamiento"] = {
269083,
282559,
289954,
},
["Misil de Latigazo del Vacío"] = {
269098,
},
["Vara de las Mareas"] = {
269101,
269102,
269277,
269307,
276701,
278788,
},
["Vacío explosivo"] = {
269104,
314612,
},
["Dar patada a nido"] = {
269109,
367358,
367407,
367408,
367409,
},
["Disparar ballesta al objetivo"] = {
269119,
325571,
346414,
350952,
361912,
458730,
},
["Escudo de plasma en miniatura"] = {
269120,
},
["Encantamiento de cinturón: Escudo de plasma en miniatura"] = {
269123,
269126,
},
["Lanzar piqueta"] = {
269125,
269127,
460288,
460289,
460290,
},
["Carga acumulada"] = {
269129,
1215761,
1215770,
1215774,
},
["Dominamentes ancestral"] = {
269131,
269309,
},
["Llamada de los caídos de Stromgarde"] = {
269148,
269152,
269161,
269165,
269166,
269167,
269171,
269173,
269280,
269283,
269284,
269285,
269286,
269287,
269288,
269322,
},
["Llevar fardo de heno"] = {
269149,
},
["Viajar a Vol'dun"] = {
269154,
273827,
},
["Mina marina de cuerda"] = {
269156,
},
["Zul: Estado animado"] = {
269157,
},
["Invisible Channel Beam"] = {
269162,
},
["Trasladador titánico"] = {
269183,
295439,
318381,
318384,
},
["Proyector de horror holográfico"] = {
269186,
},
["Escena de cliente: Una nación dividida"] = {
269191,
},
["Invocar a bruto"] = {
269197,
},
["Invocar a lanzahachas"] = {
269198,
},
["Invocar a chamán"] = {
269199,
278964,
},
["Invocar a jinete de lobos"] = {
269200,
},
["Crear alfazaque"] = {
269202,
},
["Pulverizador de fuego"] = {
269206,
269486,
},
["Alimentar a Rakataka"] = {
269219,
269223,
},
["Invocar a Gallywix"] = {
269224,
},
["Musgo estelar humeante"] = {
269229,
271196,
},
["Salto de caza"] = {
269230,
269231,
269232,
270500,
270502,
270503,
277802,
277804,
277805,
1303039,
1303155,
1310473,
1314883,
1314884,
1314885,
},
["Imbuir relámpago"] = {
269234,
269237,
},
["Rendirse al Vacío"] = {
269242,
1261423,
1261442,
1263601,
1263615,
1284095,
1284096,
},
["Bastión justo"] = {
269245,
},
["Andre Zaren"] = {
269263,
},
["Runa vantus: Taloc"] = {
269268,
269276,
},
["Runa vantus: MADRE"] = {
269269,
269405,
},
["Runa vantus: Zek'voz"] = {
269270,
269407,
},
["Runa vantus: Devorador fétido"] = {
269271,
269408,
},
["Runa vantus: Vectis"] = {
269272,
269409,
},
["Runa vantus: Zul"] = {
269273,
269411,
},
["Runa vantus: Mythrax"] = {
269274,
269412,
},
["Runa vantus: G'huun"] = {
269275,
269413,
},
["Discípulo de Vol'zith"] = {
269289,
},
["En una trampa para osos"] = {
269290,
},
["Manifestaciones sangrientas"] = {
269291,
269292,
},
["Maestría de sables"] = {
269297,
},
["Rocío de petróleo"] = {
269304,
269306,
},
["Contaminante"] = {
269308,
270627,
},
["Despedida de Keula"] = {
269311,
},
["Explosión final"] = {
269313,
269314,
269315,
},
["Caballo"] = {
269316,
},
["Invocar a lobo de montar"] = {
269317,
},
["Recubrimiento de petróleo"] = {
269319,
292860,
346523,
},
["Vuelo al Altar de Putrefacción"] = {
269323,
},
["Recolectando madera"] = {
269331,
},
["Invocar antárbol"] = {
269333,
},
["Baba disolvente"] = {
269340,
},
["Iniciativa"] = {
269343,
},
["Invocar triciclo"] = {
269348,
},
["Invocar a todos"] = {
269350,
},
["Blandón"] = {
269353,
},
["Aura de guardián de triciclo"] = {
269354,
},
["Aura de guardián de Eitrigg"] = {
269356,
},
["Aura de guardián de Gallywix"] = {
269358,
},
["Muerte de Aliento de ácido"] = {
269359,
},
["Devorar festín"] = {
269367,
},
["Rugido sepulcral"] = {
269369,
334708,
},
["Malabarismos con cuchillos"] = {
269370,
},
["Feast Pings Raal"] = {
269371,
},
["Controlador de patrón de púa"] = {
269377,
},
["Noche larga"] = {
269379,
269380,
270611,
389781,
},
["Cubierto en llamas"] = {
269397,
390914,
},
["Llevando festín"] = {
269398,
},
["Puerta amplia"] = {
269399,
269419,
},
["Colocar festín"] = {
269400,
},
["Silbido de vapor"] = {
269417,
},
["Guanteletes de placas de Combatiente honorable"] = {
269421,
269422,
269423,
},
["Botas de placas de Combatiente honorable"] = {
269424,
269425,
269426,
},
["Espiral de vacío"] = {
269427,
},
["Incendiario"] = {
269440,
309983,
},
["Ojo de Sethraliss"] = {
269443,
1225647,
1225650,
1225651,
},
["Grebas de placas de Combatiente honorable"] = {
269444,
269446,
269447,
},
["Corcovo de grifo"] = {
269445,
},
["Guardarrenes de placas de Combatiente honorable"] = {
269448,
269449,
269450,
},
["Guardabrazos de placas de Combatiente honorable"] = {
269451,
269452,
269453,
},
["Recoger matriz de poder"] = {
269455,
},
["Escudo de Combatiente honorable"] = {
269458,
269459,
269460,
},
["Alfanje de Combatiente honorable"] = {
269464,
269465,
269466,
},
["Golpeacubiertas de Combatiente honorable"] = {
269470,
269471,
269472,
},
["Faca de Combatiente honorable"] = {
269476,
269477,
269478,
},
["Arma de asta de Combatiente honorable"] = {
269479,
269480,
269481,
},
["Atraparrevoloteadoras"] = {
269482,
277376,
277396,
277402,
277433,
278562,
},
["Hogar"] = {
269483,
},
["Polimorfia: planta"] = {
269485,
271013,
},
["Encabritar"] = {
269491,
},
["Tirar de las riendas"] = {
269492,
368621,
},
["Cañón destruido"] = {
269494,
},
["Invocar proyección de Maka'fon de Jangalar"] = {
269497,
},
["Víctima de red de la selva liberada"] = {
269499,
},
["Rata volátil"] = {
269501,
},
["Botines de cuero de Combatiente honorable"] = {
269516,
269517,
269518,
},
["Guanteletes de cuero de Combatiente honorable"] = {
269519,
269520,
269521,
},
["Leotardos de cuero de Combatiente honorable"] = {
269522,
269523,
269524,
},
["Guardarrenes de cuero de Combatiente honorable"] = {
269525,
269526,
269527,
},
["Guardabrazos de cuero de Combatiente honorable"] = {
269528,
269529,
269530,
},
["Botines de malla de Combatiente honorable"] = {
269531,
269532,
269533,
},
["Guanteletes de malla de Combatiente honorable"] = {
269534,
269535,
269536,
},
["Leotardos de malla de Combatiente honorable"] = {
269537,
269538,
269539,
},
["Guardarrenes de malla de Combatiente honorable"] = {
269540,
269541,
269542,
},
["Guardabrazos de malla de Combatiente honorable"] = {
269543,
269544,
269545,
},
["Arco de Combatiente honorable"] = {
269552,
269553,
269554,
},
["Tormento de los tormentos"] = {
269555,
},
["Hilo de hechizo ligero"] = {
269558,
279184,
},
["Hilo de hechizo discreto"] = {
269559,
279183,
},
["Explosión de mina terrestre"] = {
269560,
278944,
306209,
313667,
390578,
},
["Ataduras del destino"] = {
269561,
270649,
270650,
},
["Teletransporte a Gorak Tul"] = {
269562,
},
["Porcentajes de salud de Dazar"] = {
269563,
},
["Triciclo de guerra"] = {
269564,
269868,
},
["Explosión de madera (pequeña)"] = {
269565,
},
["Restablecimiento"] = {
269567,
},
["Gracia del asediador"] = {
269570,
},
["Beber de jarra de Kul Tiras"] = {
269572,
281876,
},
["Teletransporte a la sala de órganos"] = {
269573,
},
["Invocar a elementalista Hierro Negro"] = {
269575,
},
["¡Levando anclas!"] = {
269580,
},
["Invocar a goblin"] = {
269584,
},
["Pisotear larva"] = {
269586,
269589,
274726,
274727,
},
["Reparar partes"] = {
269588,
269948,
},
["Centella meteórica"] = {
269590,
269594,
270647,
},
["Capa de satén de Combatiente honorable"] = {
269596,
269597,
269598,
},
["Botas de satén de Combatiente honorable"] = {
269599,
269600,
269601,
},
["Mitones de satén de Combatiente honorable"] = {
269602,
269603,
269604,
},
["Pantalones de satén de Combatiente honorable"] = {
269605,
269606,
269607,
},
["Cinturón de satén de Combatiente honorable"] = {
269608,
269609,
269610,
},
["Brazales de satén de Combatiente honorable"] = {
269611,
269612,
269613,
},
["Redención del Viento abandonado"] = {
269614,
},
["Maldiciendo"] = {
269615,
},
["Recoger cebolla"] = {
269620,
},
["Explosión de azerita"] = {
269630,
269631,
272032,
272033,
272343,
272735,
272736,
274734,
281441,
281442,
281451,
281458,
281459,
282694,
283211,
283362,
283363,
283367,
283384,
283405,
298207,
},
["Polimorfia alterada"] = {
269643,
269645,
},
["Levando anclas"] = {
269646,
},
["Decir a Albaclara y a Webb que vayan al bosque"] = {
269653,
},
["Galletas recién hechas"] = {
269654,
270676,
},
["Resquebrajar"] = {
269677,
270539,
},
["Vínculo letal"] = {
269692,
},
["Alerta de petróleo"] = {
269699,
},
["Tormenta de piedras"] = {
269706,
269711,
},
["Polvo \"mágico\""] = {
269708,
},
["Sótano del santuario"] = {
269714,
},
["Cetro hechicero de Combatiente honorable"] = {
269715,
269716,
269719,
},
["Descombobulador de Combatiente honorable"] = {
269724,
269725,
269726,
},
["Destructor de tormentacero de Combatiente honorable"] = {
269727,
269728,
269729,
},
["Teletransporte a Drustvar"] = {
269730,
},
["Bastón intuitivo de Combatiente honorable"] = {
269734,
269735,
269736,
},
["Depredador alfa"] = {
269737,
1277025,
},
["Vasija con grabados de Combatiente honorable"] = {
269740,
269741,
269742,
},
["Limpiando"] = {
269743,
303509,
355046,
404056,
406949,
406951,
419747,
420363,
430976,
445071,
446761,
467219,
1271602,
},
["¡Invocar abejas!"] = {
269749,
},
["Recogida de petróleo"] = {
269758,
},
["Aluvión escalofriante"] = {
269763,
269764,
269768,
},
["Invocar a Samuel Williams"] = {
269765,
272447,
},
["Escolta armada"] = {
269772,
},
["Teletransporte fuera del barco"] = {
269775,
281460,
},
["Inyección infestadora"] = {
269780,
},
["Subidón de kaja'mita"] = {
269783,
},
["Ola de sangre"] = {
269796,
274040,
274050,
274206,
462268,
1225117,
1225146,
1225156,
1226527,
},
["Mirada perforaalmas"] = {
269797,
269798,
278665,
278795,
},
["Plumas infectadas"] = {
269800,
},
["Flautista Cuentarena manchado de petróleo"] = {
269801,
},
["Sin tiempo de reutilización de Fuego salvaje"] = {
269802,
},
["Corrupción explosiva"] = {
269805,
272504,
272505,
272506,
272508,
274262,
275756,
275759,
275781,
277082,
277083,
277088,
},
["Infección fúngica"] = {
269806,
269809,
269830,
446405,
446406,
1258406,
},
["Cola para ir a Lordaeron"] = {
269807,
},
["Portal: El asedio de Loraeron"] = {
269811,
},
["Burbuja de tortuga"] = {
269815,
270826,
},
["Vómito periódico"] = {
269819,
},
["Poción explosiva"] = {
269825,
},
["Teletransporte a: Thalyssra"] = {
269829,
276290,
},
["Lodo tóxico"] = {
269831,
458835,
},
["Esqueleto de Ráfaga de las Sombras"] = {
269832,
},
["Cancelar barra de atracción"] = {
269835,
},
["Corvo raudo"] = {
269837,
},
["Misión de galletas iniciada"] = {
269839,
},
["Sostener galletas"] = {
269841,
},
["Hierro endurecido"] = {
269851,
},
["Bendición de las profundidades"] = {
269854,
303187,
303189,
},
["Ayudante de chatarra"] = {
269857,
},
["Armonización de desguazador"] = {
269858,
},
["Teletransporte a Jaina"] = {
269865,
288627,
},
["Invocar perro de mimbre"] = {
269867,
},
["Establecer mapa de piedra angular: Guarida de Neltharion"] = {
269876,
},
["Esporas gélidas"] = {
269878,
269881,
269892,
},
["Golpe sobrecogedor"] = {
269882,
274511,
},
["Desatar el poder de Zem'lan"] = {
269883,
269884,
},
["Maldad residual"] = {
269885,
269886,
},
["Tiempo de ebullición"] = {
269887,
269888,
},
["Puñetazo percutidor"] = {
269890,
},
["Selector de lanzamiento de esporas"] = {
269895,
},
["Vigor embrionario"] = {
269896,
},
["Descarga podrida"] = {
269897,
270977,
270978,
273514,
339934,
414945,
1221970,
},
["Raíces nutritivas"] = {
269902,
},
["Haz de Polimorfia"] = {
269903,
},
["Uno con el mar"] = {
269904,
271584,
},
["Brote fúngico"] = {
269906,
287543,
287545,
287546,
287549,
317501,
317502,
320156,
320164,
320254,
339935,
415250,
415251,
415297,
415368,
415369,
1221637,
1222473,
1271870,
},
["Champiñón putrefacto"] = {
269909,
269913,
269915,
},
["Miradas heladas"] = {
269910,
269912,
},
["Bebiendo leche caliente"] = {
269920,
270466,
},
["Desplazamiento vertical"] = {
269925,
276722,
},
["Defensa vigilante"] = {
269928,
1257546,
},
["Caos de MADRE"] = {
269929,
280982,
},
["Invocar elemental Llamatroz"] = {
269930,
},
["Tajo huracanado"] = {
269931,
269932,
1296541,
},
["Vinculado a las sombras"] = {
269935,
273432,
},
["Llamatroz"] = {
269939,
269940,
},
["Pescado en un palo"] = {
269944,
},
["Apariencia de horror"] = {
269957,
273433,
},
["Foso de desesperación"] = {
269965,
273434,
276031,
},
["Montar telescopio"] = {
269971,
},
["Salva de maleficio"] = {
269972,
},
["Piezas de reparación atenazantes"] = {
269974,
},
["Soltar piezas de reparación"] = {
269983,
},
["Agrandador láser de kyanita"] = {
269985,
269987,
269989,
269991,
269992,
},
["Prestigio"] = {
269988,
269990,
},
["Cañón atenazante"] = {
269993,
},
["Soltar cañón"] = {
269995,
269997,
},
["Embate de supresión"] = {
270002,
270003,
},
["Fijar en Kisha"] = {
270004,
},
["Tallo de tallomar"] = {
270011,
},
["Tromba defensiva"] = {
270012,
282755,
288753,
},
["Teletransporte a Zuldazar"] = {
270014,
275049,
279510,
285575,
1321389,
},
["Diablos de polvo"] = {
270015,
270018,
},
["Inhibidores soltados"] = {
270016,
},
["Golpe iracundo"] = {
270017,
},
["Bomba de harina"] = {
270020,
},
["Pulso psiónico"] = {
270024,
426905,
},
["Tocar el tambor"] = {
270031,
270077,
270082,
270093,
270095,
270096,
270097,
270098,
270102,
270105,
270106,
270134,
},
["Rastro de chispas"] = {
270039,
1222936,
},
["Abandonar misión: Audiencia con lady Katherine"] = {
270046,
},
["Conteo de cañón"] = {
270048,
},
["Invocar abominación"] = {
270050,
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
["Aumento dañado por la batalla"] = {
270058,
317065,
},
["Tiene escudo"] = {
270060,
},
["Hojas ocultas"] = {
270061,
270070,
280718,
},
["Despertar en Tol Dagor"] = {
270081,
281057,
281332,
},
["Hachas dentadas"] = {
270084,
},
["Clic derecho"] = {
270101,
},
["Engendrar espora putrefacta"] = {
270104,
},
["Fijar en espora putrefacta"] = {
270107,
},
["Espora putrefacta"] = {
270108,
},
["Tiempo de reutilización de campana de los muertos"] = {
270115,
},
["Muerte putrefacta"] = {
270116,
},
["Más listo de lo normal"] = {
270118,
},
["Exploración"] = {
270119,
450772,
450839,
450841,
},
["¡Que le corten la cabeza!"] = {
270124,
},
["Explosión plomiza"] = {
270125,
},
["Revés pesado"] = {
270132,
271448,
277295,
},
["Carga sobrecogedora"] = {
270137,
353435,
353436,
},
["Buen ojo"] = {
270143,
},
["Crecimiento terrible"] = {
270148,
},
["Corazón fulminante"] = {
270157,
272468,
},
["Pilar de alma"] = {
270158,
270159,
},
["Desperdigar ratas"] = {
270163,
},
["Invocar mero voraz"] = {
270172,
},
["Explosión umbría"] = {
270173,
316578,
340519,
340524,
340526,
340527,
340750,
1254350,
},
["Canto de Sirena: Reproducir escena"] = {
270175,
280060,
},
["Teletransporte de Magni"] = {
270180,
},
["Ignitor de fuego"] = {
270188,
},
["Cien golpes"] = {
270190,
270191,
},
["Portal: Silithus"] = {
270193,
305296,
},
["Vendaval en erupción"] = {
270194,
},
["Tótem de burbujas"] = {
270195,
270366,
297723,
297742,
297902,
},
["Ataduras elementales"] = {
270196,
297713,
},
["Disparo a quemarropa "] = {
270197,
289575,
},
["Micromochila cohete GG-118"] = {
270198,
296420,
296426,
},
["Fuerza de viento"] = {
270203,
},
["Miniaturizador"] = {
270209,
428792,
},
["Miedo a las ratas"] = {
270211,
},
["Sin daño de los PNJ por debajo del 75%"] = {
270214,
},
["Sin daño de los PNJ por debajo del 50%"] = {
270216,
},
["Sin daño de los PNJ por debajo del 25%"] = {
270217,
},
["Disolver sangre"] = {
270218,
281563,
},
["Sin daño de los PNJ por debajo del 5%"] = {
270221,
},
["Sombras de la muerte"] = {
270223,
},
["Devastador sangriento"] = {
270225,
270321,
270326,
270337,
307521,
307523,
307526,
},
["Trigger Conversation Bunny"] = {
270226,
},
["Marcar a Nisha"] = {
270228,
},
["Montar en el carro"] = {
270229,
319356,
375603,
1235621,
},
["Comunicación de Magni"] = {
270230,
},
["Resguardo vil"] = {
270235,
270236,
298020,
},
["Hacer desaparecer a Sam Williams"] = {
270240,
},
["Hacer desaparecer a Taelia"] = {
270242,
},
["Hacer desaparecer al hermano Pike"] = {
270243,
},
["Montar en taladro"] = {
270268,
},
["Deployable Attire Rearranger Cosmetic"] = {
270274,
},
["Conversación: Amigos en lugares extraños"] = {
270275,
},
["Haz purificador"] = {
270284,
270289,
1247282,
},
["Tierra contagiada"] = {
270286,
270287,
},
["Witch Ground FX"] = {
270291,
},
["Golpe purificador"] = {
270293,
},
["Fantasmalmente apuñalado"] = {
270294,
},
["Interdemensional Companion Repository Cosmetic"] = {
270307,
},
["Invocar oso holográfico"] = {
270309,
},
["Bucle de posición"] = {
270311,
},
["Misil de azerita"] = {
270313,
},
["Prelanzamiento de azerita"] = {
270314,
},
["Lluvia de plumas"] = {
270316,
270435,
},
["Invocar mina marina"] = {
270317,
270319,
},
["Bomba de feromonas"] = {
270323,
270327,
270329,
270332,
271015,
},
["Comeserpientes"] = {
270324,
1287653,
1287677,
1287680,
1287681,
},
["Crédito de azerita persistente"] = {
270328,
},
["Player Force Cast - Azerite Poor Loot"] = {
270333,
},
["Invocar gato holográfico"] = {
270344,
},
["Invocar lobo holográfico"] = {
270345,
},
["Invocar raptor holográfico"] = {
270346,
},
["Invocar mecapollo holográfico"] = {
270347,
},
["Destruir campana de los muertos"] = {
270350,
},
["Choque de mordisco de Akunda"] = {
270357,
},
["Golpe distanciador"] = {
270358,
270359,
},
["Taladro oscilante"] = {
270364,
},
["Fuerza agostadora"] = {
270367,
},
["Puñetazo ígneo"] = {
270371,
},
["Pizza de piña"] = {
270372,
},
["Picadora globlin"] = {
270375,
},
["Picadora goblin"] = {
270376,
},
["Golpe hendiente"] = {
270378,
307577,
316859,
372158,
376429,
377900,
390548,
390718,
390720,
390721,
390724,
411439,
1250394,
1270274,
1270351,
1315446,
},
["Pico giratorio"] = {
270379,
271441,
},
["Zul Pre Boss 2 Convo"] = {
270382,
},
["Invocar a Ai'twen"] = {
270384,
270389,
},
["Cristal de luz"] = {
270387,
270390,
297224,
297227,
297259,
},
["Summon Ai'twen, Reset (MDE)"] = {
270391,
},
["Play RTC: SSC"] = {
270393,
},
["Zarzamora"] = {
270394,
270395,
},
["Efecto visual de carro de prisioneros"] = {
270396,
},
["Aguas espirituales"] = {
270397,
270398,
297862,
297873,
297903,
},
["Raíces desatadas"] = {
270399,
297595,
},
["Witch FX"] = {
270401,
},
["Vial ámbar"] = {
270402,
270403,
},
["Espejo oscuro"] = {
270413,
},
["Refracción Arcana"] = {
270417,
},
["Granada de fuego"] = {
270418,
270423,
},
["Disparo de piedra"] = {
270419,
},
["Defensa del templo iniciada"] = {
270420,
},
["Invocar descarnador"] = {
270432,
270433,
},
["Mezcla explosiva"] = {
270439,
271844,
},
["Mezcla nutritiva"] = {
270442,
277288,
},
["Mordedura corruptora"] = {
270443,
270454,
},
["Corrupción creciente"] = {
270447,
},
["Golpe de inquisidora"] = {
270448,
},
["Descarga de plasma"] = {
270449,
271222,
271224,
271225,
278887,
278888,
278889,
},
["Omnicanal de bruja"] = {
270452,
},
["Estocada desgarradora"] = {
270458,
},
["Erupción pétrea"] = {
270460,
273772,
273773,
273774,
369368,
377394,
387045,
},
["Fuerza sísmica"] = {
270461,
375011,
375015,
378053,
378058,
},
["Colmillos helados"] = {
270465,
},
["Aullido helado"] = {
270467,
275040,
},
["Toque decrépito"] = {
270469,
},
["Hechizo de estatua de Zul'jin"] = {
270470,
},
["Invocar lacayo"] = {
270472,
355870,
356619,
},
["Flechas dentadas"] = {
270473,
418009,
},
["Misil espiritual"] = {
270475,
270476,
1214659,
1214661,
1214671,
1214788,
1214824,
1214825,
1214856,
1214858,
1214859,
1214881,
1214888,
1214901,
1214978,
1214979,
1214981,
1214982,
1215035,
1215038,
1219156,
1219159,
1219160,
1219168,
1219169,
1219170,
},
["Golpe fuerte"] = {
270478,
},
["Embestida violenta"] = {
270482,
270485,
},
["Acero serrado"] = {
270486,
},
["Hoja amputadora"] = {
270487,
},
["Pez muerto"] = {
270491,
},
["Beso gélido - Interruptor"] = {
270512,
},
["Derrame de azerita"] = {
270513,
302799,
302800,
},
["Agitación sísmica"] = {
270514,
334338,
334498,
334500,
337595,
342569,
460364,
},
["Tromba de azerita"] = {
270515,
271707,
271933,
271934,
456896,
456897,
456977,
457044,
},
["Inicio de misión"] = {
270517,
274509,
275199,
275431,
275648,
275697,
276227,
276927,
277228,
277455,
277684,
277998,
278264,
278481,
278945,
279019,
279026,
279179,
279248,
279267,
279445,
279446,
279477,
279497,
279521,
280217,
285877,
285965,
286356,
286414,
286670,
286757,
287033,
287115,
318308,
325642,
339093,
345483,
345488,
345734,
345735,
348733,
349867,
360028,
362891,
365454,
389706,
394401,
398560,
416858,
426093,
426129,
426140,
426165,
432022,
433233,
436876,
439987,
},
["Aparición de paracaidista"] = {
270518,
},
["Move Ashton to proper phase"] = {
270519,
},
["Mordisco de Akunda - Interruptor"] = {
270521,
},
["51402 - Escena final"] = {
270523,
},
["Degüello"] = {
270524,
},
["Piedra de hogar de Gary"] = {
270525,
},
["Intro de Magni"] = {
270534,
270541,
274757,
},
["Azeroth apuñalado"] = {
270537,
},
["Tornado de libros"] = {
270540,
277520,
},
["Mordisco maldito"] = {
270546,
},
["Uñagrieta de guerra sañoso"] = {
270560,
},
["Invocar carnero Forjaoscura"] = {
270562,
},
["Aparición de tentáculo"] = {
270563,
308349,
316347,
316348,
},
["Invocar carnero Forjalba"] = {
270564,
},
["Velo desvaído"] = {
270566,
270567,
},
["Combinación de bombas destruyerrobots"] = {
270570,
},
["Elección de zona de Ciudadela de Zandalar"] = {
270571,
},
["Lanzamiento de mina marina"] = {
270572,
},
["Lobociclo"] = {
270575,
},
["Congelación de Beso gélido"] = {
270577,
},
["Burbujas bajo el agua"] = {
270578,
},
["Marcar grifo para montar"] = {
270580,
},
["Dentellada amplia"] = {
270582,
},
["Campeón de Azeroth"] = {
270583,
270584,
270586,
270643,
280710,
280712,
280713,
},
["Plantar pimpollo de mordisco de Akunda"] = {
270585,
},
["Tiempo de defensa restante"] = {
270587,
},
["Llanto del Vacío"] = {
270589,
},
["Rompecascos"] = {
270590,
},
["Descarga contagiada"] = {
270593,
},
["Hojas espinosas"] = {
270594,
},
["Colmillos oscurecidos"] = {
270597,
305469,
},
["Fauces tóxicas"] = {
270598,
270600,
},
["De vuelta a la naturaleza: invocar avispón famélico"] = {
270602,
},
["Invocar demoledor"] = {
270605,
277454,
279586,
300735,
},
["Reproducir escena: Procesión de Jaina"] = {
270608,
},
["Siega de la muerte"] = {
270609,
},
["Animación de Toki de Lanzamiento de mina"] = {
270612,
},
["El Despertar de la Tormenta"] = {
270616,
289354,
},
["Descarga psiónica"] = {
270620,
},
["Abrazo aplastante"] = {
270623,
270624,
270626,
280485,
292563,
292565,
292566,
292570,
292571,
292572,
301141,
328429,
328431,
328432,
329197,
329201,
329220,
329222,
329223,
329224,
329225,
329226,
329227,
329228,
334290,
335090,
345429,
},
["Summon Ai'twen Spell U.I."] = {
270629,
},
["Cristales incrustados"] = {
270631,
},
["Cristal incrustado"] = {
270632,
270633,
},
["Invocar equipamiento completo de Ai'twen"] = {
270636,
270664,
},
["Mareagua infecta"] = {
270644,
270645,
270646,
},
["Aporreo Arcano"] = {
270669,
270670,
270671,
},
["Ritual de bruja"] = {
270672,
},
["Llamada para... Atal'Gral"] = {
270681,
},
["Llamada para... Puerto"] = {
270683,
},
["Fragmento de azerita"] = {
270684,
},
["Tifus"] = {
270686,
},
["Aparición de espíritu trol amistoso"] = {
270691,
},
["Chafarote venenoso"] = {
270698,
271329,
},
["Horror invocado"] = {
270700,
},
["Torbellino espiritual"] = {
270704,
270718,
},
["Ola congelada"] = {
270705,
288504,
},
["Ejército de almas esclavas"] = {
270707,
270708,
270709,
},
["Buitres voraces"] = {
270711,
},
["Invocar buitre"] = {
270713,
270714,
},
["Haz y brillo de Voluntad del Corruptor"] = {
270717,
},
["En el barco"] = {
270719,
},
["Teletransporte a Xibala"] = {
270721,
275287,
280214,
},
["Artículos de campamento"] = {
270727,
},
["Orbe de negación"] = {
270756,
},
["Gema de alma de tejerredes"] = {
270809,
270810,
270812,
270827,
270867,
},
["Hidroerupción"] = {
270814,
},
["Fuerza de olas"] = {
270815,
},
["Tajo de borrasca"] = {
270816,
},
["Atuendo de pirata"] = {
270820,
},
["Corsario Aguacortada"] = {
270824,
},
["Atracción hacia la muerte"] = {
270829,
},
["Aguijón venenoso"] = {
270831,
366419,
},
["Explosión de burbuja de tortuga"] = {
270832,
},
["Montando en vagoneta"] = {
270834,
},
["Colmillos afilados"] = {
270836,
1236566,
1264774,
1264775,
},
["Rata de Pantoque"] = {
270837,
},
["Accidente de vagoneta"] = {
270842,
459589,
},
["Asaltante Marea de Hierro"] = {
270844,
},
["Lanza goteaveneno"] = {
270865,
},
["Punzador enjoyado"] = {
270866,
},
["Veneno persistente"] = {
270868,
270869,
439198,
},
["Enjoyado"] = {
270870,
},
["Corteza erosionada"] = {
270871,
270877,
270879,
},
["Bombardeo de Stromgarde"] = {
270874,
276658,
276715,
276718,
},
["Embestida feroz"] = {
270878,
279136,
},
["Camorrista Dientenegro"] = {
270881,
},
["Mordisco de Akunda cargado"] = {
270885,
},
["Invocar bandada"] = {
270899,
270902,
270903,
270904,
270905,
270960,
270961,
270962,
270963,
270964,
},
["Texto de tiempo de reutilización de campana de los muertos"] = {
270900,
},
["Sanación profana"] = {
270901,
},
["Nautilus de Hadal"] = {
270908,
270910,
270921,
},
["Vincular alma"] = {
270920,
330810,
},
["Concha salada"] = {
270933,
},
["Ofrenda de alga"] = {
270934,
},
["Big Bada Boom"] = {
270935,
},
["Cerca de la cueva"] = {
270936,
},
["RADAR"] = {
270938,
270939,
270949,
},
["Ocultar puerta"] = {
270953,
},
["Nisha"] = {
270955,
},
["En fase: Colmillo Partido"] = {
270966,
},
["Nacido de las llamas"] = {
270969,
},
["Explosión de vid"] = {
270970,
1290485,
},
["Carcajada maníaca"] = {
270975,
},
["Llamas de dracohalcón"] = {
270980,
270981,
},
["Bestia de guerra kodo"] = {
270983,
270984,
},
["Llamar a la bestia"] = {
270987,
},
["Eco de la llamada"] = {
270991,
},
["Vestirse de pirata"] = {
270994,
},
["Fuga de aceite"] = {
270996,
},
["Cadena de mina marina de Ventura y Cía."] = {
271000,
},
["Hacha envenenada"] = {
271001,
},
["Bomba de racimo robot"] = {
271002,
271011,
},
["Escena de aterrizaje de cohete"] = {
271003,
},
["Teletransporte de escena de aterrizaje de cohete"] = {
271004,
},
["Torrente rejuvenecedor"] = {
271006,
271010,
},
["Remolino de las Sombras"] = {
271007,
271008,
299472,
},
["Muerte rápida de Clamañublo"] = {
271012,
271018,
279403,
},
["Amenazando"] = {
271017,
},
["¡Invocar avispas!"] = {
271019,
},
["Espíritu del lince"] = {
271024,
},
["Tótem de sanación"] = {
271026,
},
["Furia de lince"] = {
271036,
271043,
},
["Mina marina activada"] = {
271041,
},
["Comer de pie"] = {
271042,
},
["Pasajero"] = {
271044,
},
["El túnel secreto"] = {
271051,
271056,
},
["Colmillos de esencia entrelazada"] = {
271054,
271058,
},
["Cerca del arma"] = {
271069,
},
["Caracola de susurros oscuros"] = {
271071,
271072,
},
["Herida con sal"] = {
271077,
},
["Tubos de escape de llamas"] = {
271078,
271120,
277587,
277594,
277598,
},
["Decreto de los Canto Tormenta"] = {
271083,
},
["Fuente de purificación"] = {
271094,
},
["Invocar a monstruos agregados míticos"] = {
271099,
},
["Ojo reluciente de Rezan"] = {
271102,
271103,
},
["Ojo de carnicero"] = {
271104,
271105,
},
["Lustre dorado"] = {
271107,
},
["Mecha del mago de ignición"] = {
271115,
271117,
},
["Maldición de los Drust"] = {
271144,
},
["Escoltando a Bellaco"] = {
271157,
},
["Pulso devastador"] = {
271163,
286388,
},
["Pulverizador de corrupción"] = {
271172,
},
["Concha"] = {
271173,
271338,
271340,
271341,
271342,
271343,
271344,
271345,
271346,
271347,
271348,
271349,
271350,
271351,
271352,
271353,
271354,
271355,
271356,
271357,
271358,
271359,
271360,
271361,
271362,
271363,
},
["Arcadas"] = {
271174,
360092,
360093,
360448,
360449,
360450,
360451,
364906,
366086,
366087,
},
["Salto devastador"] = {
271175,
271178,
313733,
313734,
333739,
333742,
442592,
},
["Deriva de tortuga"] = {
271177,
271179,
},
["Capitán pirata (verde)"] = {
271188,
},
["Capitán pirata (gris)"] = {
271189,
},
["Lanzacañonazos de Kul Tiras"] = {
271190,
271191,
271194,
271197,
},
["Presencia indescriptible"] = {
271193,
275724,
},
["Gran deflagración"] = {
271199,
348750,
397440,
411092,
463024,
},
["Maestro intendente/encargado pirata"] = {
271200,
},
["Maestro de armas pirata"] = {
271201,
},
["Sistema de emergencia"] = {
271207,
},
["Portal: Kul Tiras"] = {
271210,
282609,
},
["Depósito lleno"] = {
271218,
},
["No me interrumpas"] = {
271221,
},
["Asediar"] = {
271223,
299987,
299993,
300032,
300037,
300080,
300101,
301596,
301598,
302450,
307904,
307907,
},
["Talanji disipa la barrera"] = {
271226,
},
["Canto purificador"] = {
271229,
},
["Baúl"] = {
271230,
},
["Amplificador de Toque de la muerte"] = {
271232,
271233,
},
["Maldición maestra"] = {
271249,
},
["Ritual bestial"] = {
271255,
},
["Incertidumbre"] = {
271258,
271260,
271263,
271266,
271267,
},
["Modelo de almacenamiento de poder de azerita"] = {
271259,
271261,
271262,
},
["Provocación"] = {
271265,
},
["Golpe dentado"] = {
271272,
315711,
370742,
441294,
},
["Decir a Zallestrasza que empiece"] = {
271275,
},
["Barrera de agua"] = {
271276,
277769,
391793,
400077,
},
["¡Todos fuera!"] = {
271280,
271284,
271311,
271312,
271860,
271861,
271862,
271863,
},
["Reliquia perdida"] = {
271281,
},
["Golpe dorado"] = {
271285,
},
["Azote atesorado"] = {
271286,
},
["Invocar a cangrejo voraz"] = {
271289,
},
["Corrientes fluyentes"] = {
271293,
271294,
271330,
},
["Maza de sangre"] = {
271296,
271519,
271636,
271714,
271811,
},
["Teletransporte a Canto Tormenta"] = {
271304,
},
["Corriente fluyente"] = {
271313,
},
["Collera de soldado de asalto"] = {
271318,
},
["¡Ponte en marcha!"] = {
271320,
},
["Tajo redondo"] = {
271332,
},
["Púa de tentáculo"] = {
271335,
271336,
271339,
271481,
},
["Piedra de hogar segura"] = {
271365,
271366,
},
["Escudo de hogar"] = {
271370,
292182,
},
["Gran botón rojo de Razdunk"] = {
271374,
271376,
286603,
358833,
},
["Puerta abierta"] = {
271375,
},
["Ramo"] = {
271377,
},
["El juego de los caparazones"] = {
271379,
},
["Expulsión horrible"] = {
271389,
271392,
},
["Echando pólvora"] = {
271399,
},
["Chaparrón torrencial"] = {
271409,
271410,
271412,
271416,
},
["Latigazo de energía"] = {
271428,
},
["Crear cajón neutral en el suelo"] = {
271429,
},
["Piedra de hogar adelantada"] = {
271431,
271433,
},
["Desarmando"] = {
271434,
272937,
278927,
},
["Tic, tac, tic, tac"] = {
271435,
289033,
392434,
},
["Golpe de pala"] = {
271442,
273604,
450781,
},
["Láser de minería"] = {
271445,
},
["Colisión descendiente"] = {
271449,
277294,
},
["Muñeco de vudú de corteza podrida"] = {
271462,
271465,
271468,
},
["Colocar marcador de ofrenda"] = {
271463,
},
["Barrera luminosa"] = {
271466,
},
["Disparar cañón de mano"] = {
271480,
271766,
},
["Antorcha de sobrestante"] = {
271488,
},
["Mirada inquietante"] = {
271489,
},
["Crear bomba destruyerrobots"] = {
271490,
},
["Crea objeto: colgante"] = {
271499,
274735,
},
["Usar"] = {
271500,
332130,
355882,
355883,
355932,
355937,
355942,
355944,
355957,
355958,
366784,
},
["Tajo de cosecha"] = {
271508,
},
["Escala según número de jugadores"] = {
271511,
271533,
271620,
},
["Efectos visuales de tentáculo de Shul-Nagruth"] = {
271520,
},
["Volar a Valle Canto Tormenta"] = {
271530,
},
["Maestría: Gracia"] = {
271534,
},
["Rompiendo cadenas de mina marina"] = {
271535,
},
["Caparazón cristalino"] = {
271536,
271537,
271538,
271539,
},
["Escudo incapacitador"] = {
271540,
271542,
271543,
271544,
},
["Máscara de gas resistente al añublo"] = {
271541,
},
["Remanso centelleante"] = {
271557,
271559,
},
["Lamentación"] = {
271561,
271562,
356671,
356673,
356674,
356675,
},
["Líquido de embalsamar"] = {
271563,
1306083,
},
["Fluido persistente"] = {
271564,
},
["Salpicadura de fluido"] = {
271565,
271566,
},
["Bomba de trabajador de petróleo"] = {
271567,
},
["Actualizar interacciones - Objetivo actual"] = {
271573,
},
["Caparazón salvaje"] = {
271574,
271575,
},
["Pólvora negra especial"] = {
271583,
},
["¡De Loh Coh!"] = {
271587,
273013,
273014,
273015,
273016,
273017,
276195,
},
["Invocar a Loh"] = {
271589,
},
["Estado de salida de serpiente dorada"] = {
271598,
},
["Retirar a Loh"] = {
271599,
276437,
279626,
},
["Girar a la derecha 30"] = {
271603,
},
["Girar a la izquierda 30"] = {
271604,
},
["Girar a la derecha 45"] = {
271606,
},
["Girar a la izquierda 45"] = {
271607,
},
["Pergamino de explosión"] = {
271608,
271781,
271938,
292149,
},
["Erupción de tentáculo"] = {
271609,
},
["Invocar a combatiente de Kul Tiras"] = {
271610,
},
["¡Loh, adelante!"] = {
271611,
271760,
},
["Pescando"] = {
271616,
272011,
274371,
275095,
373299,
373301,
377831,
382908,
384481,
386039,
386040,
386041,
386042,
389234,
391669,
391853,
409658,
433758,
437890,
438491,
450647,
450648,
454010,
454752,
454753,
454754,
454755,
454757,
454758,
454759,
454760,
454761,
1234750,
1281811,
1281821,
1281822,
1281823,
1281824,
1281825,
1281827,
1281828,
1281829,
1281830,
1281831,
1281833,
},
["Extender fuego pequeño"] = {
271621,
},
["Extender fuego vertical"] = {
271622,
},
["Extender fuego medio"] = {
271623,
},
["Empate"] = {
271626,
271630,
},
["Caja de música de lady Crestavía"] = {
271631,
271683,
},
["Invocar elementales de Escarcha"] = {
271637,
271638,
271641,
271643,
271644,
},
["Efectos visuales de tentáculo de ojo de Shul-Nagruth"] = {
271639,
},
["Revelación oscura"] = {
271640,
271684,
271967,
271968,
273365,
273435,
273437,
273438,
1298304,
1298317,
},
["Dummy Aura: Medium Fire Low Slow"] = {
271642,
},
["Can del Núcleo Hierro Negro"] = {
271646,
},
["World - Meteor Unsoaked Visual (Self, Until Cancelled)"] = {
271647,
},
["Dummy Aura: Fire Low Area"] = {
271650,
},
["A mí no"] = {
271653,
},
["Muerte de fauces de Shul-Nagruth"] = {
271654,
},
["Corcho vil"] = {
271655,
},
["Pesca de Terrallende"] = {
271656,
271657,
},
["Pesca de Rasganorte"] = {
271658,
271659,
},
["Pesca de Cataclysm"] = {
271660,
271661,
},
["Pesca de Pandaria"] = {
271662,
271663,
},
["Cangrejo"] = {
271666,
},
["Banco de peces"] = {
271667,
},
["Acorde cacofónico"] = {
271671,
},
["Pesca de Kul Tiras"] = {
271675,
271719,
},
["Pesca Zandalari"] = {
271677,
271720,
},
["Luz sagrada"] = {
271678,
271679,
},
["Dummy Aura: Smoldering Fire"] = {
271680,
},
["Acorde armonioso"] = {
271682,
},
["Doblón de navegante"] = {
271688,
},
["Tiburón"] = {
271697,
279268,
},
["Fallo - Retomar posición"] = {
271699,
},
["Fuego de alquitrán"] = {
271703,
},
["Montar en caballo de madera"] = {
271704,
},
["Tieing a Prisoner Cosmetic"] = {
271706,
},
["Vudú oscuro"] = {
271712,
},
["Embate elemental"] = {
271713,
},
["Expulsión volátil"] = {
271715,
271716,
},
["Busto parlante de Jaina"] = {
271717,
271718,
},
["Mejorar transporte de Razdunk"] = {
271722,
},
["Ataque de justa"] = {
271723,
},
["Desarraigando pimpollo"] = {
271725,
},
["Desarraigo de pimpollo completado"] = {
271727,
},
["Recuperar maza"] = {
271728,
271729,
271864,
271885,
},
["Parada chirriante"] = {
271730,
407831,
407837,
407840,
},
["Empujar objeto"] = {
271733,
},
["Conversación: Llega Nisha"] = {
271736,
},
["Requisar máquina de guerra"] = {
271738,
},
["Decir a Zallestrasza que se transforme"] = {
271739,
},
["Fase de tanque de Plaza de Brennadam"] = {
271745,
},
["Deflagración de azerita"] = {
271748,
271751,
271753,
283718,
},
["Activar Volver a casa"] = {
271750,
},
["Golpe volador"] = {
271754,
},
["Esencia de maestro de vuelo"] = {
271756,
},
["Aliento de azerita"] = {
271757,
},
["Recargar láser"] = {
271758,
},
["Reservas de cohetes"] = {
271761,
},
["Escupir bolo alimenticio"] = {
271762,
275611,
},
["Colmillos de Escarcha"] = {
271765,
},
["Cajón"] = {
271767,
271773,
},
["Barra de energía de Rabieta"] = {
271771,
271775,
},
["Machaque de azerita"] = {
271779,
275456,
},
["Lanzar monedas"] = {
271784,
271785,
271796,
1217286,
},
["Protección de centinela"] = {
271789,
},
["Invocar espíritu de Zalazane"] = {
271791,
271792,
},
["Granada de conmoción"] = {
271793,
271794,
},
["Guja de Vol'jin"] = {
271795,
275713,
},
["Reparación en campo de batalla"] = {
271797,
271800,
},
["Clic"] = {
271798,
311324,
},
["Zarpada"] = {
271799,
},
["Fundir plata de tormenta"] = {
271802,
},
["Arañazo de Rez'okun"] = {
271804,
271805,
},
["Cuchillos deslumbrantes"] = {
271806,
},
["Organizar tablero de juego"] = {
271807,
},
["Crescendo lastimero"] = {
271808,
},
["Procesando"] = {
271809,
312907,
},
["Himno de esperanza"] = {
271810,
},
["Explosión de sirena"] = {
271812,
},
["Espada grande"] = {
271821,
},
["Acción 4"] = {
271825,
},
["Acción 5"] = {
271826,
},
["Enfundar"] = {
271827,
},
["Elección: Zuldazar"] = {
271828,
},
["Elección: Vol'dun"] = {
271829,
},
["Elección: Nazmir"] = {
271830,
},
["Marchito"] = {
271835,
},
["Saltar del barco"] = {
271838,
273578,
273581,
},
["Brebaje tóxico"] = {
271845,
271846,
271849,
},
["Zumo de puavid"] = {
271847,
},
["Cancelar Volver a casa"] = {
271848,
},
["Invocar a Ai'twen, fin de salida"] = {
271853,
},
["Pagar para ganar"] = {
271859,
271867,
},
["Maldición de la Domina"] = {
271870,
},
["Bendecir lingotes de plata de tormenta"] = {
271871,
274894,
},
["Aura de espíritu de huesos"] = {
271872,
},
["Imán de monedas"] = {
271874,
271898,
271903,
271904,
271905,
474665,
1217533,
1217551,
},
["Liberar a la bestia"] = {
271883,
},
["Barrido lateral"] = {
271886,
},
["Tromba abisal"] = {
271887,
271888,
271891,
},
["Energía estática sanguina"] = {
271890,
271894,
271895,
272582,
},
["Terminar escolta"] = {
271892,
},
["Provocar a objetivo Talanji"] = {
271908,
},
["Provocar a objetivo Thalyssra"] = {
271909,
},
["Provocar a objetivo Rokhan"] = {
271910,
},
["Provocar a objetivo Sansa"] = {
271911,
},
["Provocar a objetivo Nathanos"] = {
271912,
},
["Provocar a objetivo Malcolm"] = {
271913,
},
["Nova de trueno"] = {
271914,
},
["Teletransporte: Thros"] = {
271921,
1285987,
},
["Cañón de azerita"] = {
271925,
273378,
277750,
277751,
277752,
282689,
284398,
284576,
284577,
286915,
286916,
286917,
304188,
304191,
304200,
},
["Destino Gélido"] = {
271927,
},
["Autodestrucción activada"] = {
271932,
},
["Limpieza de máquina de guerra"] = {
271935,
},
["Recuperando placas de identificación"] = {
271936,
},
["Activar placa de identificación"] = {
271937,
},
["Cabeza de playa"] = {
271940,
292060,
},
["Fin"] = {
271942,
292829,
293109,
293630,
417182,
},
["Surging Darkness VO"] = {
271943,
},
["Leave Combat VO"] = {
271945,
},
["Invocar saco de tesoro"] = {
271947,
},
["Kill Player VO"] = {
271949,
271950,
},
["Emboscada - Rexxar"] = {
271951,
},
["Eliminar auras"] = {
271954,
},
["Defeated VO"] = {
271957,
},
["Marcar objetivo de cañón"] = {
271958,
},
["Aggro VO"] = {
271959,
271961,
},
["Montón de tierra"] = {
271969,
},
["Hechizo de cobertura de Mordisco de terror"] = {
271970,
},
["Engendrar tortugas"] = {
271972,
292075,
},
["Voluntad de Rezan"] = {
271975,
271976,
},
["Engendrar pájaros"] = {
271980,
},
["Voluntad de la Reina Alma en Pena"] = {
271981,
271982,
},
["Revertir tiempo"] = {
271984,
369719,
},
["Diario de pesca"] = {
271990,
},
["Invocar niño vulpera (rosa)"] = {
271995,
},
["Invocar niño vulpera (rojo)"] = {
271996,
},
["Invocar niño vulpera (naranja)"] = {
271997,
},
["Invocar niño vulpera (blanco)"] = {
271998,
},
["Devorar tortuga"] = {
272003,
272050,
292201,
292277,
292850,
},
["Furia de los vulperas"] = {
272007,
},
["Colmillos de demonio"] = {
272013,
},
["Charco de oscuridad"] = {
272014,
272015,
272024,
273360,
273361,
1309385,
},
["Absorbido por la oscuridad"] = {
272018,
274387,
},
["Activar invocación de saco de tesoro"] = {
272020,
},
["Previsualización y susurro de Pacto del Corruptor"] = {
272023,
},
["Cargando Mordisco de Akunda 1"] = {
272052,
},
["Cargando Mordisco de Akunda 2"] = {
272053,
},
["Serpiente"] = {
272054,
272070,
272085,
272086,
},
["Lentes sintéticas AZ3-R1-T4"] = {
272056,
272057,
272058,
},
["Gafas entrelazadas AZ3-R1-T4"] = {
272059,
272060,
272061,
},
["Lentes bifocales biónicas AZ3-R1-T4"] = {
272062,
272063,
272064,
},
["Óptica ortogonal AZ3-R1-T4"] = {
272065,
272066,
272067,
},
["Rugido de Rezan"] = {
272071,
},
["Previsualización de Llanto del Vacío"] = {
272074,
},
["Invocar moneda perdida"] = {
272078,
},
["Mover adelante"] = {
272080,
},
["Mover a la izquierda"] = {
272081,
292057,
299103,
346940,
},
["Mover a la derecha"] = {
272082,
292058,
299113,
346938,
},
["Estandarte bendecido"] = {
272084,
272099,
},
["Equipar yelmo"] = {
272088,
},
["Arremetida azotadora"] = {
272098,
},
["Invocar a Parches"] = {
272108,
272194,
},
["Configuración de cañón"] = {
272113,
},
["Liberando alma perdida"] = {
272116,
},
["Favor de Gonk"] = {
272118,
277236,
},
["Favor de Pa'ku"] = {
272119,
277124,
285976,
},
["Bendición del estandarte"] = {
272120,
},
["Favor de Akunda"] = {
272121,
277146,
},
["Favor de Kimbul"] = {
272123,
277163,
285978,
},
["Fruta del dragón"] = {
272124,
},
["Atenuador de intrusión mágica"] = {
272126,
280732,
280733,
280734,
},
["Favor de Krag'wa"] = {
272128,
277119,
278297,
285979,
},
["Ir a Lordaeron"] = {
272129,
272130,
},
["Space"] = {
272134,
},
["Game Object Position Finder"] = {
272135,
},
["Salva de hierro"] = {
272136,
272140,
272168,
272231,
272232,
272236,
272252,
277429,
277432,
277434,
277435,
277436,
277437,
},
["Reverse Ride Cannon SPECIAL"] = {
272138,
},
["Activar huevos míticos"] = {
272139,
},
["Visión borrosa"] = {
272145,
},
["Drenando poder"] = {
272149,
272186,
},
["Esfera de olvido"] = {
272177,
272394,
272404,
272407,
272409,
284944,
435313,
435314,
435854,
435874,
436724,
},
["Esputo del Vacío"] = {
272180,
1270314,
},
["Vía libre"] = {
272185,
},
["Ráfaga de azerita"] = {
272190,
272191,
274310,
277317,
277345,
285237,
},
["Mordisco glotón"] = {
272192,
},
["Shrink and regrow (2.5 sec)"] = {
272195,
},
["Invocar fantasma vengativo"] = {
272201,
},
["Investigation Target Mirror Image"] = {
272206,
272208,
272210,
272219,
272220,
272221,
272222,
},
["Arrancando tubérculo"] = {
272207,
},
["Desarraigo de tubérculo completado"] = {
272209,
},
["Tubérculo dudoso"] = {
272211,
},
["Desbloquear"] = {
272225,
352846,
363810,
395826,
403008,
1251085,
1251086,
1251087,
1251088,
},
["Proteger el nido"] = {
272235,
},
["Babas tóxicas"] = {
272242,
},
["Fauces de las profundidades"] = {
272243,
},
["Naufragar"] = {
272245,
},
["Invocar alma inestable"] = {
272247,
},
["Colmillos giratorios"] = {
272249,
},
["Agitar tierra"] = {
272250,
272255,
},
["Teletransporte a: Atal'Dazar"] = {
272256,
},
["Rencor de los enanos"] = {
272259,
},
["Teletransporte a: Reposo de los Reyes"] = {
272261,
1289778,
},
["Teletransporte a: Fuerte Libre"] = {
272262,
},
["Teletransporte a: Altar de la Tormenta"] = {
272263,
},
["Teletransporte a: Asedio de Boralus"] = {
272264,
272265,
},
["Furia de la matriarca de guerra"] = {
272266,
},
["Teletransporte a: Templo de Sethraliss"] = {
272267,
1289782,
},
["Teletransporte a: VETA MADRE"] = {
272268,
},
["Teletransporte a: Catacumbas Putrefactas"] = {
272269,
},
["Teletransporte a: Tol Dagor"] = {
272270,
},
["Teletransporte a: Mansión Crestavía"] = {
272271,
},
["Pellejo de tempestad endurecido"] = {
272278,
},
["Teletransporte a: Uldir"] = {
272280,
},
["Salir del Cañón"] = {
272286,
},
["Recuerdo indeseado"] = {
272287,
272371,
},
["Teletransporte a: MADRE"] = {
272288,
},
["Teletransporte a: elemental de sangre"] = {
272289,
},
["Teletransporte a: Zek'voz"] = {
272290,
},
["Teletransporte a: devorador fétido"] = {
272291,
},
["Teletransporte a: Zul"] = {
272292,
},
["Teletransporte a: Mythrax"] = {
272293,
},
["Teletransporte a: G'huun"] = {
272294,
},
["Se busca"] = {
272295,
272296,
},
["Rakjan el Indemne"] = {
272299,
273979,
},
["Volver a Pico de Rakjan"] = {
272300,
273983,
280980,
},
["Carga de Vorrik"] = {
272305,
},
["Sethrak Missiles (Spiral Vortex)"] = {
272307,
},
["Crear objetos"] = {
272309,
},
["Cabeza de Tongo"] = {
272310,
},
["Sello de destino implacable"] = {
272311,
272314,
363804,
},
["Ira de Zul"] = {
272313,
363806,
},
["Tragar poción"] = {
272315,
},
["Teletransportarse al Tramo del Leviatán"] = {
272316,
},
["Reaccionar"] = {
272327,
290744,
290867,
300039,
300041,
300046,
},
["Apagando llama"] = {
272332,
},
["Cancelar transporte"] = {
272334,
},
["Memoria fracturada"] = {
272339,
},
["Post Boss 3 Convo"] = {
272340,
},
["Expulsión de azerita"] = {
272342,
},
["Explosión distorsionada"] = {
272344,
329379,
},
["Mordisco tenebroso"] = {
272345,
1222242,
1222341,
1227768,
},
["Tormento interior"] = {
272346,
},
["Descargar azerita"] = {
272349,
272350,
},
["Puños de rompedor de asedio"] = {
272353,
},
["Estallido nocivo"] = {
272355,
},
["Escombros de comefango"] = {
272357,
},
["Mod Scale -23%"] = {
272359,
},
["Rebosante de poder"] = {
272360,
},
["Polvo de comefango"] = {
272362,
},
["Impacto potenciado de Vorrik"] = {
272363,
},
["Arrojar alquitrán"] = {
272364,
},
["Decir a Zallestrasza que deje de canalizar"] = {
272372,
},
["Ankunda's Bite Charging 0"] = {
272381,
},
["En cola"] = {
272386,
},
["Mantener cañón"] = {
272389,
},
["Invocar a tragadones de guerra"] = {
272390,
272391,
},
["Llamar a tragadones de guerra"] = {
272392,
},
["Cuenca Olvidada"] = {
272395,
},
["Lanzamiento con rebote"] = {
272402,
},
["Sombra de Bwonsamdi"] = {
272403,
},
["Estado de reforma"] = {
272406,
272408,
},
["Arrastrando arpón"] = {
272412,
272413,
272416,
},
["Teletransporte a la cima del elevador"] = {
272419,
281598,
284953,
},
["Artillería avistada"] = {
272421,
272422,
272425,
272426,
304913,
471578,
471579,
471580,
},
["Invocar a la Liga de Arathor"] = {
272423,
272424,
},
["Muerte de orbe"] = {
272431,
},
["Mordisco vil"] = {
272435,
},
["Hoja de trituradora"] = {
272437,
272444,
},
["Mordisco de muchas caras"] = {
272439,
},
["Satén de mar profundo bordado"] = {
272440,
},
["Lanzar cebolla"] = {
272442,
},
["Invocar a personajes con misión"] = {
272448,
},
["Hojas conductivas"] = {
272452,
272453,
272454,
272455,
},
["Rasgar el cielo"] = {
272458,
},
["Gancho huesudo"] = {
272461,
},
["Arenas de ocultamiento"] = {
272462,
272464,
},
["Invocar crolusco de montar"] = {
272465,
},
["Hoja Corazón Oscuro"] = {
272466,
},
["Fragmento de existencia"] = {
272467,
272480,
272487,
},
["Embate abisal"] = {
272469,
},
["Murcipeste de Entrañas"] = {
272472,
},
["Llamada del colmillo"] = {
272473,
272474,
},
["Pergamino de purificación"] = {
272476,
},
["Bestia fluvial de guerra sañosa"] = {
272481,
},
["Arremetida enraizada"] = {
272486,
272489,
272490,
272493,
},
["Invocar ánima de bruja"] = {
272494,
272500,
},
["Despejando barricada"] = {
272499,
},
["Trinchando"] = {
272502,
296625,
296646,
296647,
},
["Despejar barricada"] = {
272509,
272514,
},
["Trampa de herboristería: restos de naufragio"] = {
272510,
},
["En prisión"] = {
272512,
},
["Corrupción virulenta"] = {
272513,
273486,
273540,
277081,
},
["Salva de hojas afiladas"] = {
272516,
275774,
278045,
339921,
},
["Mordisco carmesí"] = {
272518,
},
["Bajar de elevador"] = {
272524,
},
["Trinchable"] = {
272529,
323964,
},
["Trinchado"] = {
272530,
},
["Lanzar carnaza"] = {
272531,
272534,
272548,
451854,
},
["Cancelar malas marcas"] = {
272532,
},
["Ruina inminente"] = {
272533,
272536,
272541,
272543,
272544,
279566,
},
["Oscuridad antinatural"] = {
272537,
},
["Escudo de Rakera"] = {
272545,
},
["Aluvión de plátanos"] = {
272546,
272547,
274936,
274941,
274942,
275132,
},
["Escena de Puertopuente"] = {
272556,
},
["Invocar a Jol"] = {
272561,
},
["Invocar a Jamil"] = {
272563,
},
["Pétalo afilado"] = {
272566,
278044,
339922,
},
["Combustible volátil"] = {
272568,
273199,
444355,
},
["Comer carnaza"] = {
272569,
},
["Aguas asfixiantes"] = {
272571,
},
["Dentellada de tragadón"] = {
272576,
},
["Haciendo sonar"] = {
272578,
272580,
},
["Combustible inflamable"] = {
272584,
272586,
277735,
},
["Mordisco de acero"] = {
272585,
},
["Heridas putrefactas"] = {
272588,
},
["Tentáculo abisal"] = {
272592,
},
["Abandon Q:51696"] = {
272597,
273127,
273128,
},
["Mirada enloquecedora"] = {
272609,
272635,
272653,
293957,
314205,
},
["Invocar a cría tortoliana"] = {
272629,
272630,
},
["Paliza magulladora"] = {
272631,
},
["Teletransporte a Tiragarde"] = {
272636,
274191,
},
["Invocar a Kiro"] = {
272637,
317991,
},
["Patada de pollo"] = {
272645,
},
["Vuelve las tornas de la batalla"] = {
272649,
272650,
},
["Ordenar a mascota"] = {
272651,
},
["Avisar a jugadores de Cosecha de almas"] = {
272661,
},
["Gancho de hierro"] = {
272662,
454546,
},
["Hemet Nesingwary"] = {
272671,
},
["Simulación de sangre"] = {
272672,
272674,
},
["Anular Ordenar a mascota"] = {
272676,
},
["Entereza del oso"] = {
272679,
388035,
392956,
},
["Vapor de sangre"] = {
272680,
},
["Cortes profundos"] = {
272684,
272685,
1267216,
},
["Invocar al espíritu de Rastakhan"] = {
272687,
},
["Restaurando espíritu"] = {
272688,
272694,
},
["Abandonar demoledor carmesí"] = {
272691,
272692,
},
["Invocar venganza vudú"] = {
272706,
},
["Invocando espíritu"] = {
272707,
},
["NOT USED"] = {
272714,
276704,
276706,
327888,
327890,
327892,
327894,
330020,
330061,
330074,
332167,
333908,
339972,
340112,
340116,
423037,
438768,
460616,
},
["Montar crolusco"] = {
272715,
},
["Fauces serradas"] = {
272717,
272726,
},
["Ciudadela helada"] = {
272718,
272719,
272721,
272723,
},
["Plato de Cazatiburones recogido"] = {
272722,
},
["Comida de Cazatiburones recogida"] = {
272725,
},
["Llegada al Sagrario de Vorrik"] = {
272727,
},
["Fatalidad purulenta"] = {
272738,
272739,
272741,
},
["Racimo de fuego salvaje"] = {
272742,
272743,
272744,
272745,
272760,
336895,
336896,
336899,
336900,
},
["Invocar espinas"] = {
272752,
},
["Sangre Vital"] = {
272762,
272763,
272764,
},
["Invocar ataúd"] = {
272765,
278170,
278171,
},
["Rastro del Pavor"] = {
272770,
},
["Invocar a Trompicón"] = {
272771,
},
["Invocar al capitán Pastas"] = {
272772,
},
["Rallying Call"] = {
272774,
},
["Momento de reposo"] = {
272775,
272776,
},
["Tótem del sol"] = {
272779,
272784,
},
["Brillo penetrante"] = {
272780,
272782,
272783,
},
["Bendición del sol"] = {
272785,
},
["Teletransporte detrás de ti"] = {
272786,
},
["Diálogo abrasador"] = {
272788,
288371,
},
["Brebaje hirviente"] = {
272792,
272797,
},
["Invocar a rapiñadores"] = {
272800,
272803,
},
["Esencia fúngica"] = {
272802,
272805,
272807,
},
["Puños de hierro"] = {
272804,
272806,
},
["Invocar a defensor de Arathor"] = {
272808,
},
["Invocar a arbalestero de Arathor"] = {
272809,
},
["Invocar a fiel de Arathor"] = {
272810,
},
["Estofado de muela de afila"] = {
272816,
},
["Pisotón ensordecedor"] = {
272824,
272825,
279006,
339415,
383613,
},
["Golpe de loa"] = {
272826,
},
["Baba viscosa"] = {
272827,
272828,
272834,
},
["Pisotear a los débiles"] = {
272836,
272837,
272838,
},
["Invocar a arbalestero rapiñador"] = {
272841,
},
["Invocar a lacayo corruptor"] = {
272842,
},
["Invocar a Sacerdote de las Sombras corruptor"] = {
272843,
},
["Aceptar La maestra de las mentiras"] = {
272846,
},
["Montar en trituradora"] = {
272851,
283035,
288616,
},
["Llamar al supervisor"] = {
272852,
272854,
},
["Bomba de maldición"] = {
272853,
272856,
},
["Liberando minero"] = {
272855,
},
["Montar en vehículo"] = {
272858,
272962,
273368,
275076,
275201,
275701,
276783,
276788,
276789,
276796,
276799,
276801,
278246,
278445,
278448,
278449,
278450,
278452,
279440,
279845,
279846,
279949,
280294,
280415,
280472,
280929,
280930,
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
282828,
283406,
283807,
283851,
283852,
283853,
283854,
284609,
285832,
286660,
288633,
289030,
289080,
289085,
289086,
289087,
289331,
289332,
290169,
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
307344,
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
445780,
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
["Llamar a los colegas"] = {
272861,
},
["Hoja de mil filos"] = {
272864,
272865,
456790,
456791,
},
["Aliento de serpiente"] = {
272868,
272869,
285176,
285178,
},
["Buena estrella"] = {
272871,
272872,
272873,
},
["Mostrar instrucción - Izquierda"] = {
272876,
},
["Mostrar instrucción - Adelante"] = {
272878,
},
["Mostrar instrucción - Derecha"] = {
272879,
},
["Mostrar instrucción - Disparar"] = {
272882,
},
["Barril empezado"] = {
272884,
272900,
},
["Mostrar instrucción - Despejar"] = {
272886,
},
["Acercándose a Gonk"] = {
272889,
},
["Brillantez atroz"] = {
272891,
272892,
272893,
},
["Poderío del vengador"] = {
272898,
272903,
272904,
},
["Disparo en cadena"] = {
272902,
272905,
},
["Despojar rifle"] = {
272907,
},
["Fuerza compartida"] = {
272908,
},
["Frenos"] = {
272910,
372217,
},
["Jungleweb Victim Freed (Reverse Cast)"] = {
272914,
},
["Eructo de sangre"] = {
272924,
273038,
273666,
273668,
273678,
273776,
430549,
},
["Llamas de prontitud"] = {
272932,
272933,
272934,
},
["Hacer cola para las islas (JcJ)"] = {
272946,
272947,
},
["Casa abastecida"] = {
272948,
272949,
},
["JcJ"] = {
272950,
},
["Efecto"] = {
272951,
414859,
},
["Activar puzle del tesoro"] = {
272954,
},
["Acelerante"] = {
272955,
272956,
272957,
},
["Charco virulento"] = {
272958,
},
["Ruptura virulenta"] = {
272959,
},
["Hielo compacto"] = {
272968,
272969,
272970,
},
["Baluarte de la Luz"] = {
272976,
272977,
272979,
},
["Relámpago volcánico"] = {
272978,
272980,
272981,
},
["Trampa burbujeante"] = {
272982,
354625,
},
["Disfrutar del dolor"] = {
272983,
272985,
272986,
272987,
343011,
343013,
343014,
1265857,
},
["Despedir a las hermanas"] = {
272984,
},
["Tótem de serpiente superior"] = {
272988,
285172,
},
["Aguas reconfortantes"] = {
272989,
273018,
273019,
344346,
400975,
404313,
404318,
},
["Creación de portal"] = {
272991,
},
["Primera mano"] = {
272992,
273005,
273006,
},
["Doble dosis"] = {
273007,
273009,
},
["Pared de runas mogu"] = {
273020,
},
["Azerita"] = {
273023,
273459,
273460,
275760,
275762,
295051,
296707,
302867,
},
["Aliento de mártir"] = {
273027,
273032,
273034,
273035,
},
["Matar a combatiente invocado"] = {
273037,
365893,
},
["Runa mogu púrpura"] = {
273041,
},
["Borrar último comando"] = {
273042,
},
["Reunir combustible"] = {
273043,
273044,
},
["Transfusión de sangrenegra"] = {
273046,
},
["Mantener invocación de trituradora"] = {
273049,
},
["Asistencia de teletransporte de rabioso"] = {
273051,
},
["Disipación de jefe vencido"] = {
273054,
},
["Bufé de desayuno"] = {
273057,
},
["Huésped de Colmillo Dorado"] = {
273058,
},
["Hechizo ritual"] = {
273060,
},
["Invocar a Zolani"] = {
273064,
},
["Invocar a Rezan"] = {
273065,
},
["Cubrir: invocar a todos"] = {
273066,
},
["Invocar a cazatesoros"] = {
273071,
273072,
273079,
273080,
273091,
273092,
},
["Coletazo"] = {
273073,
},
["Frío latente"] = {
273093,
},
["Experimentación horrible"] = {
273095,
273096,
},
["Comentario de Eddard el Desdentado"] = {
273099,
274915,
},
["Comentario de tajadora Darry"] = {
273100,
},
["Comentario de Balor el Afortunado"] = {
273101,
},
["Comentario de tesoro de Marea de Hierro de Moxi"] = {
273102,
},
["Despertar férreo"] = {
273103,
},
["Energy Bar Costmetic"] = {
273111,
},
["Simulación de sangre potenciada"] = {
273114,
273115,
273116,
274411,
},
["Tótem de Hundimiento"] = {
273118,
},
["Dardo de veneno"] = {
273119,
327539,
330037,
},
["Hundimiento"] = {
273123,
273125,
1229329,
1229330,
},
["Apacible"] = {
273126,
},
["Baliza inspiradora"] = {
273130,
},
["Gracia rejuvenecedora"] = {
273131,
},
["UINUSED"] = {
273132,
},
["Descarga de anguila"] = {
273133,
},
["Auras fortificadoras"] = {
273134,
},
["Bomba casera"] = {
273135,
273155,
},
["Escudo del Rey"] = {
273139,
},
["Martillo de sanación"] = {
273142,
},
["Teletransporte: Isla Inexplorada"] = {
273144,
273688,
},
["Hojas abrasadoras"] = {
273145,
},
["Posesión sangrienta"] = {
273151,
},
["Furia de Rezan"] = {
273153,
273790,
273792,
273794,
281834,
429228,
429229,
429233,
},
["Orden de Rezan"] = {
273154,
},
["Desafío de Jani fallido"] = {
273156,
},
["Invocar a engrendro de Merektha"] = {
273159,
},
["Libre"] = {
273161,
},
["Salto bendito"] = {
273164,
273170,
273173,
273174,
},
["Teletransporte: mesa de cola del frente de guerra de la Horda"] = {
273166,
},
["Autocompletar"] = {
273169,
275988,
278037,
283830,
293929,
293995,
293997,
360711,
360712,
360715,
360722,
360724,
360744,
360748,
},
["Sangre furiosa"] = {
273172,
},
["Consagración bendita"] = {
273178,
},
["Acuchillamiento bendito"] = {
273181,
273182,
},
["Invocar baba inmunda"] = {
273184,
},
["Garona Sheathe"] = {
273190,
273201,
},
["Agitando"] = {
273193,
307743,
428780,
428783,
428784,
},
["Invocar a Roda"] = {
273195,
},
["Sound Spell Template"] = {
273200,
},
["Wave Wall Creation"] = {
273202,
},
["Matriz inestable"] = {
273203,
},
["Invocar a Lametones"] = {
273215,
},
["Cielos despejados"] = {
273216,
1266721,
},
["Vigor compasivo"] = {
273217,
},
["Liberar de burbuja"] = {
273219,
},
["Sangre salvaje"] = {
273220,
},
["Aura de logro"] = {
273224,
},
["Elección de zona de Ciudadela de Kul Tiras"] = {
273227,
},
["Elección: Estrecho de Tiragarde"] = {
273228,
},
["Elección: Drustvar"] = {
273229,
},
["Elección: Valle Canto Tormenta"] = {
273230,
},
["Mirada furiosa"] = {
273231,
273232,
343311,
343312,
},
["Armadura infernal"] = {
273236,
273237,
273238,
273239,
320331,
320334,
},
["Muro de chispas"] = {
273241,
273242,
273252,
},
["Muros de chispas"] = {
273249,
},
["Fauces hambrientas"] = {
273254,
273255,
},
["Tótem burbujeante"] = {
273256,
273358,
},
["Analizando"] = {
273257,
1288474,
},
["Cuerno de Val'kyr"] = {
273258,
},
["Teletransporte de duelo"] = {
273260,
273269,
274374,
277819,
277820,
277821,
},
["Pinta de pollo muerto"] = {
273261,
},
["Neblina de ira"] = {
273262,
273263,
273264,
},
["Vainas volátiles"] = {
273271,
273285,
273300,
287928,
},
["Terreno polarizado"] = {
273272,
273274,
},
["Invocar compañero animal"] = {
273277,
},
["Nazmir Melee Add Energy Controller"] = {
273281,
},
["Siega de esencia"] = {
273282,
274693,
},
["Veneno latente"] = {
273283,
273284,
273286,
273289,
378015,
378016,
},
["Acercar"] = {
273287,
303011,
370276,
},
["Pulso vibrante"] = {
273288,
},
["Técnica del amanecer"] = {
273291,
273292,
273298,
273299,
275673,
},
["Aceite de pescado aromático"] = {
273293,
},
["Abandonar Por el camino de los loa"] = {
273303,
},
["Bienestar y congoja"] = {
273307,
273308,
390786,
390787,
},
["Bienestar"] = {
273310,
},
["Congoja"] = {
273312,
356651,
356652,
},
["Santuario bendito"] = {
273313,
},
["Cosechador de pensamientos"] = {
273319,
273320,
288340,
288342,
288343,
288365,
406788,
},
["Pensamientos cosechados"] = {
273321,
},
["Sobrecarga de Escudo de relámpagos"] = {
273323,
},
["Tormenta cerebral"] = {
273326,
273327,
273329,
273330,
288460,
288466,
},
["Nieblas desbordantes"] = {
273328,
273334,
273348,
273354,
388511,
388512,
388513,
388514,
},
["Precalentar"] = {
273331,
273332,
273333,
},
["No Siege Tower Target"] = {
273336,
},
["Ferocidad indómita"] = {
273338,
273339,
},
["Ferocidad desatada"] = {
273340,
},
["Remove ImmunePC"] = {
273342,
},
["Instintos maestros"] = {
273344,
273349,
},
["Presteza de los Sabiomar"] = {
273345,
},
["Alcance del invierno"] = {
273346,
273347,
},
["Fragmento de sangre"] = {
273350,
},
["Activar ojo izquierdo"] = {
273351,
},
["Activar ojo derecho"] = {
273352,
},
["Restauración coordinada"] = {
273353,
273355,
},
["Intercepción Arcana"] = {
273356,
},
["Poder de la luna"] = {
273367,
273389,
273390,
288216,
},
["Tótem en erupción"] = {
273373,
273377,
},
["Reparar Corazón de Azeroth"] = {
273376,
},
["Avance de Zandalar"] = {
273387,
273603,
},
["Vínculo de ala de draco"] = {
273392,
},
["Esencia consumida"] = {
273397,
},
["Añublo aterrador"] = {
273402,
273403,
273404,
},
["Teletransporte a Canto Tormenta, Punto Vigía del Mar"] = {
273408,
279495,
279579,
},
["Venganza de la noche"] = {
273418,
273419,
273424,
},
["Recogiendo bidón de petróleo"] = {
273427,
},
["Grieta en el suelo"] = {
273439,
1235784,
1261412,
1261413,
1261416,
},
["Crédito de residuo de azerita"] = {
273441,
},
["Quitar sombrero de mercader trol"] = {
273447,
},
["Golpe de abono"] = {
273450,
},
["Tormenta de acero"] = {
273452,
273454,
273455,
382953,
},
["Succionar icor"] = {
273456,
273493,
},
["Invocar canoa"] = {
273458,
},
["Golpes abrumadores"] = {
273464,
273468,
273469,
387624,
387625,
389975,
},
["Llave inglesa"] = {
273471,
413733,
},
["Expurgación"] = {
273473,
273476,
273481,
339371,
344067,
383344,
383346,
},
["Encogimiento aleatorio"] = {
273474,
},
["Invocar ranas"] = {
273478,
},
["Poder del viento"] = {
273484,
273535,
},
["Retorcer el cuchillo"] = {
273488,
},
["Invocar bruja bailarina"] = {
273491,
},
["Activar esencia del Vacío"] = {
273494,
},
["Ola de obliteración"] = {
273496,
273538,
273552,
273554,
273675,
},
["Esporas refrescantes"] = {
273498,
273500,
},
["Momento de compasión"] = {
273513,
387786,
},
["Montar en elemental"] = {
273518,
273519,
},
["Muerte inevitable"] = {
273521,
273522,
273525,
334319,
334320,
334463,
363466,
364452,
364453,
},
["Llamarada umbría"] = {
273523,
273524,
273526,
405798,
405802,
},
["Ataque subterráneo"] = {
273527,
273534,
273566,
1233144,
1233159,
1233184,
},
["Peón orco: escabullirse"] = {
273528,
},
["Inmersión de ataque subterráneo"] = {
273531,
},
["Resguardo ardiente"] = {
273533,
},
["Liberación oscura"] = {
273537,
273539,
281007,
281008,
},
["Tragadón de las Catacumbas Putrefactas"] = {
273541,
},
["Girar en círculos"] = {
273542,
},
["Divinidad imperturbable"] = {
273553,
273555,
},
["Transfusión de icor"] = {
273556,
},
["Recolección de petróleo"] = {
273562,
},
["Saco de azerita grande"] = {
273564,
},
["Matando"] = {
273567,
},
["Barridos frenéticos"] = {
273570,
273577,
},
["Llevar azerita"] = {
273583,
},
["Flujo y reflujo"] = {
273597,
},
["Invocar cría de cobra guardiana"] = {
273600,
273839,
},
["Daño de lanzallamas"] = {
273602,
274591,
},
["Cavahuesos"] = {
273605,
},
["Golpe de forja"] = {
273614,
},
["Salva de fuego Sagrado"] = {
273616,
},
["Teletransporte a: Zuldazar"] = {
273617,
274051,
278127,
281344,
281350,
281352,
},
["¡Reclamad el poder!"] = {
273625,
273690,
273691,
},
["Consumir energía"] = {
273628,
},
["Marra de madera"] = {
273634,
},
["Automarca de guardián"] = {
273635,
},
["Cohete a Lomatúmulo"] = {
273645,
},
["Pulverizador de espinas"] = {
273650,
301940,
},
["Cadáver"] = {
273655,
273659,
388370,
},
["Alteración sísmica"] = {
273665,
},
["Vínculo parasitario"] = {
273667,
276784,
},
["Invocar tragadón"] = {
273670,
273687,
274790,
274791,
},
["Intriga meticulosa"] = {
273682,
273684,
273685,
273702,
273703,
273705,
273709,
},
["Arañas ardientes"] = {
273689,
273693,
273698,
},
["Teletransporte a: Boralus"] = {
273695,
274093,
275056,
281354,
281355,
281356,
281403,
287200,
289284,
292017,
307320,
},
["Regando"] = {
273700,
274500,
428316,
1253015,
},
["Invocar cuerpo a cuerpo"] = {
273707,
273708,
},
["¡Carpe diem!"] = {
273714,
},
["Explosión de cisterna"] = {
273725,
273726,
273729,
273730,
273737,
273738,
},
["Expediciones insulares"] = {
273741,
},
["Tumulto graso"] = {
273747,
},
["Pinchazo sombrío"] = {
273775,
},
["Puntas de cola de saurolisco"] = {
273779,
},
["Fuente de Vacío"] = {
273780,
277591,
},
["Lágrimas de Bwonsamdi"] = {
273781,
},
["Absorción del Vacío"] = {
273783,
273784,
273785,
273786,
273787,
273788,
448580,
464188,
},
["Raíz de Gnarl"] = {
273797,
},
["Talla de Maokka"] = {
273798,
273799,
},
["Teletransportar fuera del edificio"] = {
273804,
273805,
273806,
273807,
273808,
276698,
281840,
},
["Despertar de Xalzaix"] = {
273810,
273811,
273831,
},
["Cerbatana sethrak"] = {
273812,
},
["Seguidor: Falstad Martillo Salvaje"] = {
273814,
},
["Cántaro con ranas"] = {
273815,
},
["Seguidor: arcanista Valtrois"] = {
273816,
},
["Prole de cuernoatroz intacta"] = {
273817,
},
["Vástago de Rezan"] = {
273818,
273821,
273828,
},
["Tótem sanguino"] = {
273819,
},
["Invocar a Nathanos"] = {
273822,
277445,
289953,
},
["Infusión de vástagos del añublo"] = {
273823,
},
["Nathanos está cerca"] = {
273824,
},
["Secretos de las profundidades"] = {
273829,
273830,
273832,
273833,
273840,
273841,
273842,
273843,
273856,
273857,
},
["Transfusión inmunda"] = {
273834,
273835,
273836,
},
["Destruir cargamento"] = {
273837,
},
["Arca de almas"] = {
273851,
},
["Baile de los muertos"] = {
273852,
},
["Aparecido restaurado"] = {
273854,
},
["Fetiche de mente atormentada"] = {
273855,
},
["Invocar taumaturgo"] = {
273862,
273863,
318036,
},
["Aguja cargada"] = {
273864,
},
["Invocar pollo vengativo"] = {
273869,
},
["Garras despedazadoras"] = {
273871,
273892,
1238247,
1241217,
1257364,
1260191,
1264341,
1290568,
1294338,
},
["Invocar piedra"] = {
273876,
},
["Llamada de la sangre"] = {
273889,
273893,
274098,
274099,
274119,
274122,
},
["Acometida putrefacta"] = {
273896,
},
["Barrido de zarza"] = {
273900,
},
["Golpe de la luna"] = {
273901,
},
["Crear frasco de bebida abandonada"] = {
273903,
},
["Trampas Garraférrea"] = {
273904,
},
["Trampa Garraférrea"] = {
273905,
273908,
273909,
},
["Conflagración sombría"] = {
273914,
},
["El otro lado"] = {
273917,
},
["Bomba sangrienta"] = {
273920,
273921,
273927,
277084,
277085,
277087,
277108,
},
["Salir de barco de Jamboya pronto"] = {
273923,
277514,
},
["Seguidor: Cazador de las Sombras Ty'jin"] = {
273931,
},
["Paso de la receta"] = {
273932,
},
["Montar nata"] = {
273934,
},
["Norte verdadero"] = {
273935,
},
["Espíritus reforzados"] = {
273942,
},
["Salva del Vacío"] = {
273944,
273945,
276894,
283903,
432959,
1230903,
1236425,
1236426,
1240401,
1242171,
1242173,
1242189,
1269563,
},
["Garra de los muertos"] = {
273952,
273977,
273980,
273984,
},
["Vista de catalejo"] = {
273955,
},
["Tolerancia a la alquimia"] = {
273956,
},
["Salpicadura sangrienta"] = {
273958,
273959,
273961,
277089,
277090,
277091,
},
["Romper huevos"] = {
273960,
273962,
},
["Pulverizador de vainilla"] = {
273963,
},
["Nube de harina"] = {
273967,
273968,
},
["Leche giratoria"] = {
273969,
},
["Último plato"] = {
273970,
},
["Seguidor: Hobart Martillazos"] = {
273971,
},
["Seguidor: Magister Umbric"] = {
273972,
},
["Seguidor: John J. Keeshan"] = {
273973,
},
["Voluntad de los loa"] = {
273974,
273975,
},
["Brasa de cocina"] = {
273982,
},
["Rotura de cristal"] = {
273986,
315146,
352836,
},
["Añadir contador"] = {
273990,
},
["Velocidad de los espíritus"] = {
273991,
273992,
},
["Me voy a pescar"] = {
273993,
},
["Explosión pírrica"] = {
273995,
},
["Aura de cristal"] = {
273998,
284731,
315145,
},
["Llama de incendiario"] = {
274000,
274001,
},
["Llamar a los Marea de Hierro"] = {
274002,
},
["Aluvión de magma"] = {
274003,
},
["Limpieza de maldición de Jani"] = {
274010,
274011,
},
["Seguidora: Kelsey Chispacero"] = {
274013,
},
["Seguidora: Lilian Voss"] = {
274015,
},
["Rayo reductor de blanco asegurado"] = {
274031,
},
["Sangre de tuétano"] = {
274057,
},
["Lady's Fate Reset on Abandon"] = {
274058,
},
["Destripar y arrasar"] = {
274059,
},
["La táctica del rey"] = {
274060,
},
["Profundidades emergentes"] = {
274063,
274064,
274080,
277601,
277602,
277603,
288697,
288698,
288699,
304848,
},
["Rugido monstruoso"] = {
274065,
303192,
399024,
1262497,
},
["Contagio glacial"] = {
274070,
274071,
274074,
},
["Pinchazo de cactus"] = {
274077,
},
["Embestida ñam ñam"] = {
274078,
},
["Putrefuerza"] = {
274081,
274373,
},
["Retirar garrapata de sangre"] = {
274082,
},
["Anillo de Zampapeces"] = {
274086,
},
["Ciclón de hojas"] = {
274090,
},
["Destruir champiñón"] = {
274091,
},
["Energía de loa"] = {
274097,
},
["Maldición del Exaltado"] = {
274100,
},
["Ajuste de máquina de asedio"] = {
274101,
},
["Consumir entero"] = {
274105,
274106,
303895,
},
["Elección de la Horda"] = {
274107,
},
["Reparar máquina de asedio"] = {
274109,
279276,
279277,
},
["Orbes conductivos"] = {
274110,
274111,
274112,
},
["Soltar planeador"] = {
274116,
274139,
274189,
},
["Bombardeo de cañón de asedio"] = {
274117,
279478,
},
["Muerte de sacerdote marino"] = {
274130,
},
["Ofrecer vinosangre Dientenegro"] = {
274131,
},
["Ofrecer cerveza rubia de la Arboleda Blanca"] = {
274132,
},
["Ofrecer hidromiel de Mildenhall"] = {
274133,
},
["Ofrecer schnapps de Puntagarfio"] = {
274134,
},
["Ofrecer brandy de manzana de Brennadam"] = {
274135,
},
["Ofrecer vodka amargo de Raíz Oscura"] = {
274136,
},
["Ofrecer \"Aurora Borealis\""] = {
274137,
},
["Ofrecer café espumoso del alcalde"] = {
274138,
},
["Invocar a Picofino"] = {
274145,
274146,
},
["Picofino"] = {
274150,
},
["Agua turbia"] = {
274152,
},
["Fragmento de energía"] = {
274153,
278894,
},
["Paso acuoso"] = {
274154,
274157,
274159,
276907,
276908,
},
["Cinturón tachonado de cuernoatroz"] = {
274155,
274162,
},
["Asiento 1 de barco de Jamboya"] = {
274160,
},
["Controlando aguas"] = {
274163,
274164,
},
["Desactivar conducto"] = {
274166,
},
["Epicentro de corrupción"] = {
274168,
},
["Oscuridad inminente"] = {
274169,
},
["Invocar a Plumatormenta"] = {
274176,
274178,
},
["Barco de misiones del mundo"] = {
274193,
},
["Soltar cargas de profundidad"] = {
274197,
},
["Summon Storm Feathers Spell U.I."] = {
274200,
},
["Reinicio de Invocar a Plumatormenta"] = {
274204,
1250312,
1290942,
},
["Energía agotada"] = {
274205,
1283554,
},
["Huesos reanimados"] = {
274210,
},
["Revelar oscuridad"] = {
274212,
},
["Atavío Viento de cola"] = {
274216,
},
["Astucia de las hermanas del mar"] = {
274218,
},
["Conjunto de Mordisco venenoso"] = {
274219,
},
["Veneno de depredador"] = {
274220,
},
["Loa destrozado"] = {
274221,
},
["Validación completada"] = {
274222,
274223,
},
["Salida de ranishu"] = {
274224,
},
["Armadura de Chocatrueno"] = {
274225,
},
["Descarca estática"] = {
274226,
},
["Control de escolta de Rastakhan"] = {
274227,
},
["Velo del olvido"] = {
274230,
274761,
},
["Placas de Tormenta de arena"] = {
274233,
},
["Arenas cambiantes"] = {
274234,
277440,
375655,
375657,
375664,
393985,
413984,
},
["Aliento rancio"] = {
274237,
},
["Montar en el ranishu"] = {
274238,
},
["Placa de batalla salvaje"] = {
274239,
},
["Frenesí salvaje"] = {
274240,
451276,
},
["Crédito de muerte: Visión de recuerdo de marinero"] = {
274244,
},
["Vacío corrupto"] = {
274247,
274248,
},
["Nova conductiva"] = {
274257,
},
["Expulsión estática"] = {
274258,
274259,
},
["Esencia de Rakera"] = {
274266,
},
["Esencia de Kaja"] = {
274267,
},
["Esencia de Vorrik"] = {
274269,
},
["Olas de sangre"] = {
274270,
},
["Presa de Lilian"] = {
274273,
},
["Montar en jabalí"] = {
274275,
},
["Resguardo sanguino"] = {
274288,
274301,
},
["Dar forma a azerita"] = {
274300,
274319,
},
["Relámpago de plasma"] = {
274302,
},
["Saltarines"] = {
274306,
},
["Invocar a lacayos"] = {
274308,
},
["Devastación sangrienta"] = {
274309,
274312,
274313,
274314,
},
["Invocar a fusileros"] = {
274316,
},
["Invocar a sacerdote"] = {
274317,
},
["Invocar a caballero"] = {
274320,
},
["Pulverizador de sangre"] = {
274321,
274324,
420061,
465856,
465859,
465860,
},
["Montar en cohete"] = {
274332,
274510,
},
["Combate de loa"] = {
274335,
},
["Mercader de almas"] = {
274344,
274345,
274346,
389711,
391234,
},
["Impacto del Vacío de Sabiomar"] = {
274347,
},
["¡Siguiente!"] = {
274350,
390925,
},
["Ira de Rezan"] = {
274351,
274352,
},
["Invocar a Taptaf"] = {
274353,
274427,
},
["Objetivo del cañón"] = {
274354,
},
["Quebrando sangre"] = {
274358,
},
["Réquiem del abismo"] = {
274359,
274364,
274365,
274367,
},
["Escudo salobre"] = {
274360,
},
["Sangre quebrada"] = {
274363,
},
["Sagrario"] = {
274366,
274368,
274369,
},
["Disparo de bola de cañón"] = {
274372,
},
["Galletas recién hechas de Marie"] = {
274375,
274376,
276214,
},
["Pelear sucio"] = {
274377,
314599,
},
["Resguardo tétrico"] = {
274379,
},
["Invocar a aparecido restaurado"] = {
274380,
},
["Trampas para ratas"] = {
274383,
274384,
274386,
274389,
295942,
295943,
295944,
295945,
},
["Protector adepto"] = {
274388,
274391,
274395,
},
["Llamarada solar"] = {
274397,
274398,
274399,
1253367,
1254329,
1254330,
1254332,
1281876,
},
["Lance de duelista"] = {
274400,
281074,
1214778,
1214779,
1214784,
},
["Invocar a Halford"] = {
274402,
},
["Subida de arena"] = {
274410,
},
["Espíritu sereno"] = {
274412,
274416,
274823,
},
["Lanzar hechizo: volver a la orilla"] = {
274415,
},
["Furia de la selva"] = {
274424,
274425,
274426,
},
["Muerte de Idej"] = {
274428,
},
["Reloj de tictac incesante"] = {
274429,
},
["Tic"] = {
274430,
},
["Tac"] = {
274431,
},
["Hojas otoñales"] = {
274432,
274436,
287247,
},
["Grietas del Vacío"] = {
274439,
},
["Baile de la muerte"] = {
274441,
274442,
274443,
390713,
459567,
459572,
},
["Visión infalible"] = {
274444,
274445,
274446,
274447,
386876,
386877,
386878,
474738,
},
["Obtener lista de amenaza y ganar poder"] = {
274449,
},
["Beber mucho"] = {
274451,
274469,
},
["Sostener tijeras"] = {
274457,
},
["Cámara del Corazón"] = {
274461,
296042,
301770,
304236,
},
["Frenesí de rabioso"] = {
274472,
},
["Plagas"] = {
274473,
},
["Murciélago de montar"] = {
274474,
},
["Invocar a raptor esquelético"] = {
274477,
274478,
},
["Raptor esquelético"] = {
274480,
},
["Embestida rodante"] = {
274482,
274584,
},
["Plátano kajificado"] = {
274484,
274573,
274575,
},
["Aperitivo de azotador"] = {
274498,
},
["¡Métete en mi barriga!"] = {
274499,
},
["Invocar al sargento Ermey"] = {
274506,
},
["Invocar al soldado James"] = {
274508,
},
["Ralentización de lanzamiento de masa mutada"] = {
274517,
},
["Warchief's Command: Thousand Needles!: Horde - Unlearned Taxi Orgrimmar --> Mudsprocket"] = {
274518,
},
["¡Sabes mal!"] = {
274533,
},
["Sobrecarga de matriz"] = {
274534,
274536,
},
["Warchief's Command: Tanaris!: Horde - Unlearned Taxi Orgrimmar --> Gadgetzan"] = {
274538,
},
["Lengua antigua"] = {
274540,
274542,
274543,
274544,
274545,
274546,
274549,
274551,
274552,
274553,
287588,
287591,
287592,
},
["¡Plantaexplosión!"] = {
274541,
},
["Sucumbir al Vacío"] = {
274554,
},
["Mordedura escabrosa"] = {
274555,
},
["ROBOT INTERNO - 30 s de drenaje"] = {
274557,
},
["Niebla revitalizante"] = {
274569,
1331367,
1331368,
},
["Lanzamiento de choque"] = {
274579,
},
["Warchief's Command: Un'Goro Crater!: Horde - Unlearned Taxi Orgrimmar --> Marshal's Stand"] = {
274581,
},
["Golpe de tempestad"] = {
274583,
274585,
276899,
276902,
458075,
458076,
471200,
},
["Nieblas vigorizadoras"] = {
274586,
425804,
},
["Salto triturador"] = {
274587,
274588,
288949,
288950,
},
["Warchief's Command: Silithus!: Horde - Unlearned Taxi Orgrimmar --> Cenarion Hold"] = {
274589,
},
["Destrucción de azotador"] = {
274592,
},
["Presión Arcana"] = {
274594,
},
["Honrando"] = {
274595,
381256,
},
["Maestría de explosión"] = {
274596,
274597,
274598,
},
["Canoa trol"] = {
274600,
274602,
279476,
290634,
290635,
290876,
292912,
},
["Repulsión de escudo de sangre de Taloc"] = {
274607,
283842,
},
["Hipogrifo de Teldrassil"] = {
274610,
},
["Vínculo de muerte"] = {
274611,
},
["Bendición de oficial Sabiomar"] = {
274615,
274618,
},
["Protocolo de desactivación remoto"] = {
274616,
},
["Transformación en renegado"] = {
274626,
},
["Llevar cajón de azerita"] = {
274627,
},
["Bendición de Proaférrea inferior"] = {
274631,
},
["Investigación de herrero"] = {
274637,
},
["Inspiración ingeniera"] = {
274644,
},
["Explosión enfurecida"] = {
274645,
274648,
},
["Detección de jugador"] = {
274651,
330005,
335911,
458456,
1216816,
1306371,
1322282,
},
["Haz de cable negro"] = {
274671,
},
["Lengua vieja"] = {
274676,
1213826,
1267080,
1267081,
},
["Muro de hierro - Abandono"] = {
274684,
},
["Símbolo del miedo"] = {
274685,
},
["Poción de azerita"] = {
274688,
},
["Coger plata de tormenta sin santificar"] = {
274691,
},
["Acelerón"] = {
274692,
274694,
274695,
274696,
332598,
1224693,
1256702,
1256703,
1261961,
},
["Adivinación de lugar"] = {
274699,
},
["Rastro de polvo"] = {
274702,
},
["Carga electrificada"] = {
274704,
},
["Bastón de Vorrik (mano derecha)"] = {
274706,
},
["Bastón de clamacielos robado"] = {
274708,
},
["Golpe de clamacielos"] = {
274709,
},
["Liberar Vacío"] = {
274710,
274711,
},
["Llamada de la Reina"] = {
274715,
},
["Velo de secretos"] = {
274719,
},
["Pase de ferri"] = {
274724,
},
["Invocar a Arthur Vientos Alisios"] = {
274728,
},
["Llegada oscura"] = {
274733,
},
["Moxi Grogtok death comment"] = {
274736,
},
["Rictus de los Riecráneos"] = {
274739,
},
["Fervor de los Filo Ardiente"] = {
274740,
},
["Ferocidad de los Lobo Gélido"] = {
274741,
},
["Poderío de los Roca Negra"] = {
274742,
},
["Enviar a casa a Gual-I"] = {
274745,
},
["Bomba destrozabarriles"] = {
274754,
278654,
},
["Cancelar Visión mental"] = {
274759,
},
["Invocar máscara tiki encantada"] = {
274760,
},
["Explosión destruyerrones"] = {
274770,
},
["Zarpa enorme"] = {
274772,
330455,
},
["Invocar momia"] = {
274776,
},
["Pinchar con palo"] = {
274779,
},
["Invocar a Shandris"] = {
274783,
274931,
276790,
286084,
286085,
302530,
302531,
},
["Explosivos de Nisha"] = {
274788,
},
["Retirar a Vientos Alisios"] = {
274789,
},
["Usar fuego"] = {
274793,
},
["Atención"] = {
274800,
353845,
},
["Warchief's Command: Dustwallow Marsh!: Horde - Unlearned Taxi Orgrimmar --> Brackenwall Village"] = {
274808,
},
["Agarre calmante"] = {
274819,
},
["Llevando las cenizas de Vol'jin"] = {
274821,
},
["Espíritu de libertad"] = {
274826,
},
["Llamada de los Reyes"] = {
274831,
},
["Furia de Azurethos"] = {
274839,
274840,
274841,
},
["Visión: El Trato"] = {
274843,
},
["Visión: La Horda"] = {
274844,
},
["Visión: El Jefe de Guerra"] = {
274845,
},
["Anchored - Return Teleport"] = {
274846,
},
["Formación veloz"] = {
274847,
},
["Warchief's Command: Southern Barrens!: Horde - Unlearned Taxi Orgrimmar --> Malaka'jin"] = {
274848,
},
["Procesión a Vol'jin"] = {
274850,
283061,
283062,
},
["Maestro Gadrin"] = {
274851,
},
["Princesa Talanji"] = {
274852,
},
["Lanzamiento destructor"] = {
274860,
274861,
274862,
274890,
},
["Puños escarchados"] = {
274888,
274889,
},
["Aliento glacial"] = {
274891,
274892,
393417,
393443,
393451,
458168,
},
["Tempestad congelante"] = {
274895,
374624,
374625,
1297365,
},
["Púa de escarcha permanente"] = {
274896,
274900,
},
["Teletransporte: Abismo"] = {
274897,
},
["Invocar a Krag'wa"] = {
274898,
274899,
},
["Niebla naciente"] = {
274909,
274912,
},
["Apoyo de la Alianza"] = {
274919,
},
["Sostener una manzana"] = {
274923,
},
["Bomba - Polimorfia"] = {
274930,
},
["Invocar aleatorizador"] = {
274935,
},
["Generador de amenaza"] = {
274938,
},
["Portal de avanzada"] = {
274940,
},
["Ayuda de Krag'wa"] = {
274944,
},
["Montar sobre Krag'wa"] = {
274946,
},
["Iniciar Operación Realeza"] = {
274947,
},
["Carga pesada"] = {
274951,
274952,
274954,
274955,
},
["¡Próximamente!"] = {
274960,
},
["Pozo de fuente"] = {
274963,
274964,
},
["Pisotón furioso"] = {
274965,
368376,
368377,
368379,
},
["Armadura espiritual"] = {
274969,
},
["Aliento de oscuridad"] = {
274972,
},
["Hilo de hechizo resistente"] = {
274973,
279182,
},
["Transferencia incandescente"] = {
274975,
},
["Esfera de salud"] = {
274978,
274980,
274982,
1240636,
1240640,
},
["Parásito atiborrado"] = {
274983,
275053,
},
["Interrupción de combate"] = {
274985,
274987,
274988,
},
["Erupción terminal"] = {
274989,
},
["Lesiones desgarradoras"] = {
274990,
274999,
},
["Aguas pútridas"] = {
274991,
275014,
275051,
},
["Potenciar sangre"] = {
274994,
},
["Invocar a Katherine"] = {
274995,
274996,
277984,
277985,
},
["Vomitar ron"] = {
275003,
},
["Ecos parlantes"] = {
275008,
},
["Charco de crúor"] = {
275017,
},
["Sujetar pistola"] = {
275018,
},
["Montar en grifo"] = {
275021,
293087,
293092,
298495,
298497,
326307,
373563,
421770,
},
["Carga arrolladora"] = {
275022,
275023,
420946,
420947,
420948,
420951,
420956,
420958,
420967,
420979,
422052,
422055,
423420,
459776,
459779,
460965,
460966,
461998,
470015,
470022,
472781,
1215616,
1216692,
1255712,
1256086,
1257330,
1299674,
1299675,
1299676,
1299677,
1299679,
},
["Dentellada monstruosa"] = {
275026,
448474,
448477,
},
["Corrupción coagulada"] = {
275027,
275057,
275061,
},
["Amaraina de zafiro"] = {
275032,
},
["Aullido bestial"] = {
275034,
333929,
1223079,
},
["Gran mención de los Klaxxi"] = {
275036,
},
["Mordisco helado"] = {
275037,
},
["Zarpa gélida"] = {
275038,
1223078,
},
["Zona peligrosa"] = {
275039,
},
["Lanza de las mareas Zeth'jir"] = {
275041,
275042,
},
["Ira de Bwonsamdi"] = {
275046,
},
["Palabra de Bwonsamdi"] = {
275047,
301757,
},
["Adepto del abismo"] = {
275050,
275116,
},
["Riendas electrizantes"] = {
275052,
},
["Ira de Krag'wa"] = {
275054,
},
["Engendrar parásito"] = {
275055,
},
["Teletransporte: Puerto Saqueo"] = {
275058,
},
["Cetraria"] = {
275059,
},
["Marejada de sangre"] = {
275064,
275065,
},
["Lazo de alpaca electrificado ultraseguro"] = {
275066,
275071,
275073,
},
["Esencia sanadora"] = {
275083,
},
["Gema de aquiescencia"] = {
275089,
},
["Ayuda de centinela"] = {
275093,
},
["Horde Attack"] = {
275098,
},
["Mirar a destino"] = {
275101,
},
["Zarpa podrida"] = {
275110,
},
["Vapuleo enfermizo"] = {
275112,
},
["Combinar fragmentos abisales"] = {
275121,
},
["Frasco de invisibilidad"] = {
275122,
276676,
276702,
280850,
280863,
280864,
280871,
},
["Aterrizaje vampírico"] = {
275124,
275126,
},
["Invisibilidad vampírica"] = {
275127,
280355,
},
["Oso con pez"] = {
275128,
},
["Masa corpulenta"] = {
275129,
},
["Despegue vampírico"] = {
275130,
},
["Harli el Presto"] = {
275131,
},
["Invocar a Flicka"] = {
275139,
275202,
280616,
},
["Pellejo rúnico"] = {
275140,
},
["Secuencia cinemática de Jaina"] = {
275145,
275146,
281359,
281361,
},
["Elección de la Alianza"] = {
275150,
285975,
},
["Calma silenciadora"] = {
275154,
301952,
},
["Pulverizador de hidrofracturación"] = {
275155,
275157,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
