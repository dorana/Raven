local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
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
["Congelación apresurada de Hodir"] = {
222933,
},
["Cambio de aires"] = {
222937,
},
["Revis Captain"] = {
222949,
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
226976,
},
["Llamar crecimiento extraño"] = {
223019,
},
["Bajo el manto de la oscuridad: aceptar misión"] = {
223025,
},
["Activador de pestilencia"] = {
223032,
},
["El impostor: El Antiguo Cuartel - Fase personal no compartible"] = {
223035,
},
["Esfera de caos"] = {
223036,
},
["Entrada de jugadores en Claro de la Luna"] = {
223040,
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
["Conejo del Vacío"] = {
223113,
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
["Aura de seguimiento de montón de tierra plantado 1"] = {
223211,
},
["Aura de seguimiento de montón de tierra plantado 2"] = {
223212,
},
["Teletransporte a falla"] = {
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
["Encontrar hueso"] = {
223305,
},
["Otorgar fe"] = {
343618,
},
["Raja meteórica"] = {
359812,
360378,
},
["Conoce a los Illidari: Shivarra - Sacrificando a Sevis Llamaviva 03"] = {
223315,
},
["Restos rotos"] = {
223317,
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
242780,
250913,
},
["Actualización del hambre del Caído de la Noche"] = {
223334,
263159,
},
["Invitado de Odyn"] = {
223335,
},
["Muñeco de consumir fruta"] = {
223340,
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
["Bilis rezumante"] = {
223357,
223361,
},
["Invocar baliza de Khadgar"] = {
223356,
},
["Invocar burbuja de Erunak a Vashj'ir"] = {
223369,
},
["Transformación de lente de teletransporte"] = {
223370,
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
["Celebración excesiva"] = {
223439,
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
["Tótem caído del cielo"] = {
223491,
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
["Crear frasco de llama de arco"] = {
223570,
},
["Elekk de guerra sañoso"] = {
279150,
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
["Presencia marchita"] = {
223599,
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
["Escudo de la Legión"] = {
223626,
},
["Efecto de aparición de ensamblaje Arcano"] = {
223629,
},
["Lanzar nenúfar hipnótico"] = {
223631,
},
["Visión de colisión de objeto vinculado a la Luz"] = {
223638,
},
["Pegote de energía vil"] = {
223640,
223644,
223645,
},
["Carga rezumante"] = {
223671,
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
["Lanzamiento inverso: mostrar"] = {
223672,
},
["Cancelar Cólera Sagrada"] = {
223683,
},
["Cancelar barra Arcana"] = {
223684,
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
223714,
223716,
},
["Equipo de batalla acorator"] = {
223711,
},
["Conjunto de armadura de belisario"] = {
223717,
},
["Estado de muerte cosmética"] = {
223721,
},
["Rugido retumbante"] = {
1290552,
1290558,
},
["Machaque de rama"] = {
223731,
},
["Cosmético - Llevando cesta 1"] = {
223738,
},
["Conjunto de armadura de destructor"] = {
223739,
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
["Propósito divino"] = {
223817,
408459,
},
["Zorro manso"] = {
223825,
},
["Rama del Arcan'dor"] = {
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
["Aura cosmética de invocar acechador"] = {
223870,
},
["Llamar a asesinos"] = {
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
1223521,
1224070,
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
["Volar a Acherus"] = {
223962,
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
["Ovin desbloqueado"] = {
224045,
225696,
},
["Activador de aparición de beneficio de tejedor de fuego Ovin"] = {
224046,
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
["Estampida de demosaurio"] = {
224060,
224061,
},
["Despojar cadáver"] = {
224063,
},
["Estela de sangre"] = {
224067,
224070,
249259,
249264,
},
["Rompemundos valeroso"] = {
224068,
},
["Luz de vela"] = {
224071,
449487,
464059,
},
["Mordedura de demosaurio"] = {
224074,
},
["Eliminar bicho"] = {
224083,
},
["Exterminar bicho"] = {
224084,
},
["Objeto vinculado a la Luz localizado"] = {
224097,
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
["Ventaja helada"] = {
247240,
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
224165,
224167,
},
["Marcar palanquín"] = {
224168,
},
["Infusión del Maestro de caza"] = {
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
1302962,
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
["Pez"] = {
224208,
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
["Lanzamiento de Talfurion"] = {
224231,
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
["Semilla del Vacío"] = {
224269,
},
["Celestial"] = {
224270,
224271,
224272,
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
["Crear objeto - Pellejo pestilente de Nythendra"] = {
233902,
},
["Tótem inacabado"] = {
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
["Potenciar a Vigía del ocaso"] = {
224348,
},
["Alerta de facultad de mayordomo esbirro 02"] = {
224355,
},
["Cancelar noches"] = {
224357,
},
["Fase personal de precarga de apariencia en JcE"] = {
224367,
},
["Fase personal de desaparición instantánea de apariencia en JcE"] = {
224368,
},
["Alerta de facultad maníaca de esbirro 01"] = {
224386,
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
["Conversación: PRUEBA"] = {
224400,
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
["Bucle en pie de uso cosmético"] = {
224439,
},
["Cambiar de facción"] = {
224443,
},
["Parasitación"] = {
255725,
},
["Escupir veneno"] = {
224464,
},
["Aura de energía"] = {
224470,
},
["Estado de aura de energía 02"] = {
224472,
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
["Marcar defensores de la Horda de Hierro"] = {
224545,
},
["Conversación de huargen"] = {
224546,
},
["Marca celestial"] = {
224560,
},
["Potenciar vermis de maná"] = {
224562,
},
["Aviso de calentamiento"] = {
224592,
},
["Carrerilla vil"] = {
224596,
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
["Llamada de la progenie"] = {
224661,
438877,
438879,
438883,
},
["Veneno de arañita sañosa"] = {
224663,
},
["Teletransporte a: Falanaar"] = {
224669,
},
["Teletransporte a: El Creciente Menguante"] = {
224670,
},
["Teletransporte a: Viñedos Crepusculares"] = {
224674,
},
["Marcar a Ranzana"] = {
224676,
},
["Cosmético - Aturdir (Permanente - Solo remolino de cabeza, unido a la cabeza)"] = {
224686,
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
["Lanzar restos de naufragio"] = {
224707,
224709,
},
["Ráfaga de fuente de lava"] = {
224710,
},
["Guadaña giratoria"] = {
224718,
},
["Carga de caballería"] = {
224732,
},
["Crédito de sobornar a Arluin/gasto de maná 2"] = {
224742,
},
["Analizar"] = {
261376,
261377,
},
["Ave rapaz"] = {
224764,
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
["Marcha de Kalecgos"] = {
224784,
},
["Visión de Daglop en montura"] = {
224785,
},
["Tiempo de reutilización de aura: interrogado"] = {
224789,
},
["Brillo Arcano"] = {
224792,
},
["Estasis de Corazón de la Luz"] = {
224793,
224802,
},
["Cría celestial pasiva"] = {
224796,
},
["Cría celestial periódica"] = {
224797,
},
["Aliento astral"] = {
387401,
},
["¡Por la Horda!"] = {
251500,
261586,
264299,
289061,
425747,
472305,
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
["Misil de canalización Arcana"] = {
224885,
},
["Cuchilla de Trol'kalar"] = {
224888,
},
["Teletransporte desde Un'goro"] = {
224889,
225589,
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
224976,
274928,
274929,
},
["Gujas"] = {
224980,
225197,
289465,
},
["Eco de Falanaar"] = {
224986,
224987,
},
["Hacer cola para gesta de La Arquería"] = {
224994,
},
["Supresión oscura"] = {
440800,
454762,
458117,
458183,
},
["Fase 3: escena hecha"] = {
224996,
},
["Fase 3: escena"] = {
224998,
},
["Lanzamiento de araña"] = {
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
},
["Cristales de vinculación de Aegwynn"] = {
225020,
225027,
225028,
225030,
},
["Electrocutar bichos"] = {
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
["Mantener invocación: Iadreth"] = {
225034,
},
["Mancha de la Pesadilla"] = {
225048,
},
["Arbolexplosión"] = {
225058,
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
["Bloquear interfaz del jugador"] = {
225074,
},
["Mente en blanco"] = {
225076,
},
["Campeón: Almirante de la flota Tethys"] = {
225077,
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
["Zona grande de activación de agro de la Horda"] = {
225098,
},
["Zona grande de activación de agro de la Alianza"] = {
225099,
},
["Teletransporte vil"] = {
225103,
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
["Ola de choque cristalina"] = {
225716,
1233411,
1233416,
1243721,
1279371,
},
["Acelerando"] = {
225719,
278253,
},
["¡Pastel delicioso!"] = {
225723,
231290,
},
["Flagelo Arcano"] = {
385343,
},
["Tranquilidad de la Fuente de la Noche"] = {
225724,
},
["Pacto nefario"] = {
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
["A por todas: Teletransporte de Oculeth"] = {
225154,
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
["Invocar Señor del Fuego"] = {
225172,
225178,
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
432220,
},
["¡Cohetes!"] = {
225228,
225229,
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
["Lanzamiento de la IA: gasto de maná 2"] = {
225264,
},
["Lanzamiento de la IA: Alimentar a Theryn"] = {
225265,
},
["Canción de llamas"] = {
1228226,
},
["Hechizo de salida voluntaria de vehículo - Cancelar inmunidad"] = {
225293,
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
["Cólera de draco"] = {
225324,
225325,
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
["Conversación de introducción 1"] = {
225430,
},
["Autoaturdimiento + visión"] = {
225431,
},
["Vientos violentos cosmético"] = {
225437,
225438,
225439,
225441,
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
["Estado de espera de eco temporal - Tormento permeliativo"] = {
225507,
},
["Estado de espera de eco temporal - Orbe temporáneo"] = {
225508,
},
["Disparo vigilante"] = {
225510,
},
["Glifo de Flor otoñal"] = {
233059,
},
["Invocar acechador de frenesí"] = {
225566,
},
["Transformación de lente de teletransporte PEQUEÑA"] = {
225569,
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
["Peloropel"] = {
225664,
},
["Prevención de portal de Suramar 05"] = {
225666,
},
["¡Zaaaaaaaas!"] = {
225668,
},
["Activador de lanzamiento inverso de roc (CREADOR DE DEMONIOS)"] = {
225671,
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
["Contemplad un arma de los ancianos"] = {
225684,
},
["Nada que ver aquí"] = {
225685,
},
["Reacción de arma de druida"] = {
225686,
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
["Afán de batalla"] = {
225750,
225751,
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
},
["Canalización cosmética"] = {
225782,
231433,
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
["Pilares de la noche"] = {
225805,
225806,
},
["Lavado Arcano"] = {
225820,
},
["Chispeante"] = {
231940,
231965,
},
["Dispersar cervato"] = {
225827,
253715,
},
["Fuego fatuo Resplandor nocturno"] = {
225836,
},
["Sueño lúcido"] = {
225835,
225838,
225839,
278958,
378959,
392221,
392223,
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
["Enviar evento de reinicio"] = {
225849,
},
["Caída al suelo de Illidan"] = {
225850,
},
["Torrente de agua"] = {
1272336,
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
["Ver misión de invisibilidad 1"] = {
226041,
},
["Simetría de shivarra"] = {
226318,
},
["Transformación de druida"] = {
226046,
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
},
["Ayudar a los elementos"] = {
226064,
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
["Permitir aura de embate en el suelo"] = {
226086,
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
["Armas heroicas: paladín"] = {
226101,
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
["Forzar pluma de buhogatitos"] = {
226176,
},
["Torrente desatado"] = {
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
["Miasma oscuro"] = {
226207,
335699,
335711,
337180,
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
},
["Forzar primer libro"] = {
226223,
},
["Forzar libro de recompensa"] = {
226224,
},
["Resonancia volátil"] = {
1228446,
},
["Códice de la mente tranquila"] = {
226234,
324028,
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
["Luz puntual de alma en pena"] = {
226299,
},
["Corrupción de piedra Ley"] = {
226307,
},
["Venado de mascota"] = {
226308,
},
["Módulo potenciado"] = {
226461,
},
["Forma de espíritu de águila"] = {
226319,
},
["Llama de alma de fortificación"] = {
226323,
},
["Llama de alma de prontitud"] = {
226333,
},
["Llama de alma de perspicacia"] = {
226334,
},
["Llama de alma de rejuvenecimiento"] = {
226335,
},
["Llama de alma de escarmiento"] = {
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
["Fuego nocturno"] = {
357451,
422535,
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
369117,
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
326267,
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
226478,
},
["Icor sanguino"] = {
226489,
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
["Escudo de Reinhardt"] = {
226825,
},
["Ruina demoníaca"] = {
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
["Frasco de maná de Durant"] = {
226869,
},
["Cancelación de transformación de dragón"] = {
226871,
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
["Recorrido de trinchera"] = {
226938,
},
["Búsqueda de maná antiguo"] = {
226941,
226945,
226946,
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
226979,
226980,
226982,
226988,
227002,
227004,
227007,
227014,
227015,
227016,
227018,
227019,
227020,
227024,
227031,
227032,
},
["Ferocidad demoníaca"] = {
226991,
},
["Chispa Ley"] = {
227023,
},
["Escrito de la mente tranquila"] = {
227041,
311425,
321923,
},
["Ataque automático de Illidan"] = {
227044,
},
["Reparar portal"] = {
227048,
227050,
},
["Portal a Suramar"] = {
241142,
259125,
1234254,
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
474380,
},
["Caída lunar"] = {
227083,
},
["Comprobador de maná"] = {
227090,
},
["Tempestira"] = {
227102,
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
["Chisp-I"] = {
227149,
},
["Furia del cosmos"] = {
227154,
},
["Halcón de guerra"] = {
227160,
},
["Fase del Vacío"] = {
246913,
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
268415,
268417,
473214,
},
["Invocar orbe nocturno"] = {
227282,
227283,
},
["Fusionar poder"] = {
227297,
230210,
230212,
230225,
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
["Avances de Cresta Cuervo"] = {
227311,
},
["Energía interrumpida"] = {
227312,
},
["Proyección venenosa"] = {
227319,
},
["Invocar a Mackay Barbafuego"] = {
227324,
},
["Gula"] = {
227327,
227330,
264004,
},
["Silbato de maestro de vuelo"] = {
227334,
227343,
272863,
299200,
299319,
},
["Sin jinete"] = {
227338,
},
["Invocar a Thalanor"] = {
227342,
},
["Magnífico mágico"] = {
227346,
227347,
227538,
232235,
},
["Capturar el portal: Abandonar"] = {
227357,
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
227406,
227444,
227447,
},
["Nuevo crecimiento"] = {
227408,
},
["Radiancia maravillosa"] = {
227410,
},
["Imbuir de maná"] = {
227413,
},
["Centelleando"] = {
227422,
},
["Alas de asistente alado"] = {
227450,
},
["Energizar devorador de maná"] = {
227451,
232066,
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
["Vacío rebosante"] = {
1237615,
},
["Sombrero con vela"] = {
227497,
},
["Atuendo de criada"] = {
227505,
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
["Cobertura de beneficio H"] = {
227540,
},
["Aparición - relámpago azul"] = {
227547,
},
["Escrito de la mente clara"] = {
227563,
},
["Códice de la mente clara"] = {
227565,
227569,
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
227829,
},
["Vuelo Arcano"] = {
227671,
},
["La llamada del Consejo"] = {
227740,
},
["Crédito de espía seguido"] = {
227748,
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
232250,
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
["Marcar bruja"] = {
227819,
},
["Montar en escoba"] = {
227821,
},
["Comprobar chaqueta"] = {
227844,
227845,
227846,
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
["Picar entrada"] = {
227965,
},
["Aliento de aguabilis"] = {
228851,
},
["Tormenta de libros"] = {
227978,
334686,
334716,
334720,
},
["Fan rabioso"] = {
227983,
},
["Abollar armadura"] = {
227985,
},
["Regalo del cielo"] = {
227999,
228000,
228008,
228009,
},
["Donación caritativa"] = {
228010,
228017,
},
["Ruina total"] = {
228014,
},
["Sobras"] = {
228015,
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
},
["Poderío de Val'kyr"] = {
228022,
},
["Poderío de los Valarjar"] = {
228024,
},
["Orbe de corrosión"] = {
228057,
228059,
228061,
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
["Limpieza a fondo"] = {
228213,
228221,
232165,
},
["Energía protegida"] = {
228217,
},
["Bloqueador de hechizos"] = {
228219,
},
["7FX Nightborne Arcane Portal State"] = {
228230,
},
["Manual de firma"] = {
228237,
},
["Barrido de Escarcha"] = {
1292747,
},
["Parásito de almas"] = {
228974,
},
["Expulsión de alma"] = {
1253909,
1279514,
},
["Recogiendo muestra"] = {
401397,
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
},
["Blandón cercano"] = {
228317,
},
["Carga volátil"] = {
228328,
228331,
283570,
287642,
291184,
291185,
368969,
},
["Agarrar fuego"] = {
228341,
228359,
},
["Inicio de disolver Arcano"] = {
228343,
},
["Escalofrío invernal"] = {
371776,
385305,
},
["Aliento de terror"] = {
228370,
},
["Niebla de Helheim"] = {
228372,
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
},
["Glifo de Trueno fulminante"] = {
228378,
},
["Resurrección de Vincular espíritu"] = {
228393,
},
["Marca del pellejo pesado"] = {
228398,
228399,
},
["Marca de la sacerdotisa anciana"] = {
228400,
228401,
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
["Energía estabilizada"] = {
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
["Sello de Melandrus"] = {
233001,
233005,
},
["Brysngamen, torques de Helheim"] = {
228464,
},
["Instintos de Bjorn"] = {
228465,
},
["Log Visual"] = {
228482,
},
["Corazón de demonio llameante"] = {
228489,
},
["Corazón de demonio enigmático"] = {
228490,
},
["Corazón de demonio coactivo"] = {
228491,
},
["Corazón de demonio susurrante"] = {
228492,
},
["Corazón de demonio inmenso"] = {
228493,
},
["Cólera de los Nocheterna"] = {
228495,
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
["Demonio interrogado"] = {
228682,
},
["Espuma volátil"] = {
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
228767,
1262008,
},
["Embate de tentáculo"] = {
231295,
231296,
267364,
267382,
271487,
271491,
271596,
277249,
303831,
313363,
341839,
343435,
406057,
456880,
1213426,
1213427,
},
["Lanzamiento de IA: Tintar tejido"] = {
228732,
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
400836,
},
["Tentáculo adherente"] = {
228797,
228828,
229334,
},
["Fuego de mecha"] = {
228816,
228822,
228823,
1264333,
1264334,
},
["Voluntad del rey de la montaña"] = {
228825,
},
["Huesos ardientes"] = {
228830,
},
["Descender en rápel"] = {
228841,
263705,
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
["Encadenados juntos"] = {
228876,
312383,
324194,
},
["Principio de la fila"] = {
228878,
},
["Juicio profano"] = {
228884,
},
["Examinar baliza"] = {
228908,
228989,
228990,
},
["Lanza Tronaforjado"] = {
228932,
},
["Recoger jarrón"] = {
228922,
229000,
},
["Marcar liberación de jaula"] = {
228926,
240791,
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
["Transformación: maestra de asedio Mar'tak"] = {
229008,
},
["Transformación: Kormrok"] = {
229014,
},
["Viaje en barco de los Nocheterna"] = {
229015,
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
["Alma perversa"] = {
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
["Desintegrar"] = {
229153,
229933,
362357,
366738,
366739,
369694,
369787,
405391,
405413,
1239288,
1264151,
},
["Siéntate"] = {
229152,
},
["Solo ante el peligro"] = {
229154,
},
["Transformación: Sanguino"] = {
229167,
},
["Transformación: señor vil Zakuun"] = {
229172,
},
["Limpieza de salvas"] = {
229173,
},
["Runa vantus: Odyn"] = {
229186,
},
["Runa vantus: Guarm"] = {
229187,
},
["Runa vantus: Helya"] = {
229188,
},
["Arcánima invertida"] = {
229190,
},
["Teletransporte a mazmorra de BDG: Ojo de la Eternidad"] = {
229196,
},
["Aura de tiempo de reutilización de salud baja de Nagrand"] = {
229205,
},
["Inicio de disolver Marchitos"] = {
229208,
301810,
},
["Arena de Nagrand: equipo Grito de Guerra"] = {
229211,
},
["Arena de Nagrand: equipo Lobo Gélido"] = {
229212,
},
["Electrificando la pista de baile"] = {
229215,
229223,
229227,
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
229298,
229562,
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
["Amedrentado"] = {
229308,
381959,
442431,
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
229567,
229569,
229570,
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
229544,
229546,
229557,
229558,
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
["Ban-Lu, compañero de los Grandes Maestros"] = {
240963,
},
["Lobohalcón leal de los Maestros de caza"] = {
239829,
},
["Destructor de estirpe vil de los Señores de la Muerte"] = {
241411,
},
["Vermis de guerra sanguinaria de los Señores de la batalla"] = {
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
["Tajo real"] = {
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
},
["Teletransporte de vuelta a: Shal'Aran"] = {
229436,
},
["Pieza de ajedrez"] = {
229442,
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
["Bloquear calesa de cerveza fría"] = {
229475,
229476,
},
["Realeza"] = {
229489,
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
248959,
259350,
361175,
},
["Teletransporte a: El Salón Púrpura"] = {
229500,
},
["Haciendo sonar la campana"] = {
229516,
},
["Orgullo enano"] = {
229518,
229519,
230363,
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
306589,
307868,
320162,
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
1299187,
},
["Eclosión de Plumavieja"] = {
229699,
},
["Fuego de contención"] = {
278012,
},
["Salvar a Weinhaus"] = {
229707,
229708,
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
["Catapultarse a Helheim"] = {
236618,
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
["Manchado de aceite"] = {
229835,
229867,
},
["Fluido de bracero"] = {
229869,
229870,
},
["Rayos rojos grandes"] = {
229871,
229872,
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
["Momento zen"] = {
229866,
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
["Defensas temporales"] = {
229920,
},
["Desgarro de garfa"] = {
229923,
263852,
},
["Canalizar energía"] = {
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
["Colocando sigilo"] = {
229941,
},
["El especial de Oculeth"] = {
229942,
},
["Entre tiempos"] = {
229958,
},
["Mente inquieta"] = {
229961,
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
229985,
},
["Orbe pasado"] = {
229987,
},
["Cuerno de Helya"] = {
233883,
233975,
233980,
233984,
240186,
},
["Invocando brumas"] = {
229999,
279731,
},
["Llamar a prisioneros"] = {
230000,
230106,
},
["Devorar vileza"] = {
230009,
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
["Frenesí de falcosaurio"] = {
230059,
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
265407,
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
["Don limpio"] = {
230199,
},
["Sueño de falcosauro"] = {
230200,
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
["Oro de camorrista"] = {
230231,
},
["Fusionar almas"] = {
230247,
},
["Corrupción de las Sombras"] = {
230248,
},
["Bolso de aspirante"] = {
230250,
},
["Alma fusionada"] = {
230251,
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
["Imbuido de energía vil"] = {
230269,
},
["Alajaspe de Tuercespina"] = {
230272,
},
["Profundidades oscuras"] = {
230274,
240274,
},
["Manipulación de línea Ley"] = {
230275,
},
["Tanque"] = {
230287,
},
["Activar campos de energía"] = {
230293,
230453,
230454,
230455,
230456,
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
["CC"] = {
230335,
},
["Campo de energía objetivo"] = {
230338,
},
["Cometa aplastante"] = {
230339,
232254,
233024,
244580,
244581,
},
["Híbrido"] = {
230340,
},
["Choque atronador"] = {
230360,
},
["Valla arqueada"] = {
230371,
231968,
231969,
},
["Salto potenciado\013\010"] = {
230373,
230374,
},
["Tablero del Buscamaleficios"] = {
230378,
},
["Marca de la presa"] = {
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
467239,
},
["Manto de Phloem"] = {
230388,
},
["Crear manto"] = {
230395,
230447,
},
["Misiones del mundo de los Helarjar"] = {
230408,
},
["Salto Velo de Bruma"] = {
230424,
230425,
},
["Golpe apabullante"] = {
230438,
296976,
},
["Pincho infernal"] = {
230439,
233019,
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
230460,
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
["Iniciar ronda"] = {
230842,
},
["Iniciar experimento"] = {
230843,
230969,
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
["Llamar a los sirvientes"] = {
274255,
274256,
},
["Sonda de maná"] = {
230948,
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
252472,
},
["Canalización de Xylem"] = {
230977,
},
["Entrar"] = {
230986,
},
["El jarrón del maestro"] = {
231000,
},
["Garfas con púas"] = {
231003,
},
["Instructor Marchito"] = {
231014,
},
["Seleccionador de hechizos"] = {
231045,
},
["Analizando energía Ley"] = {
231062,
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
["Mochila diminuta"] = {
300933,
},
["Aura de Escudo vil"] = {
231145,
},
["Escudo vil de criatura"] = {
231153,
},
["Salto del cielo"] = {
231167,
231168,
231173,
231179,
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
234437,
},
["Golpes torrenciales"] = {
231222,
231514,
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
["Meteorito Arcano"] = {
231254,
},
["Tiene esbirro"] = {
231259,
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
["Recuperar tarjeta perforada"] = {
231326,
},
["Deflagración terminal"] = {
231330,
231528,
},
["Inmersión vil"] = {
231336,
},
["Descarga de la Fuente de la Noche"] = {
231352,
},
["Transformar Valarjar"] = {
231360,
231451,
},
["Breaking Out: Hidden Kill Credits to Player on Login Area-Assigned Aura"] = {
231371,
},
["Golpe de centinela"] = {
231381,
273610,
278214,
278215,
424217,
424241,
},
["Reprensión divina"] = {
406155,
},
["Descarga divina"] = {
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
233025,
},
["Teletransporte a: Terraza Lunaeterna"] = {
231400,
231401,
},
["Alma esclavizada"] = {
231409,
},
["Larry Soul"] = {
231425,
},
["Presagio mortífero de los Hojas de las Sombras"] = {
240982,
},
["Destrero dorado de los Altos Señores"] = {
241853,
},
["Forma de alalunar de los Archidruidas"] = {
241857,
243612,
243616,
243619,
243719,
},
["Tempestad enfurecida de los Clarividentes"] = {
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
},
["Destruir púa de la aflicción"] = {
231457,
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
["Colocación de bomba"] = {
231508,
},
["Boost Experience - Gryphon Safety Timer"] = {
231511,
},
["Boost Experience - Gryphon Safety Timer - Teleport"] = {
231515,
},
["Pelota de mates púrpura"] = {
231529,
},
["Runa de tortura"] = {
231531,
},
["Interrumpir runa"] = {
231534,
},
["Golpe castigador"] = {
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
},
["Luz de alivio"] = {
231542,
},
["Helyatosis"] = {
231561,
235130,
},
["Actualización de progreso"] = {
231566,
},
["Kro'nak aparece"] = {
231569,
},
["Aliento de draco"] = {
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
["Colocando ofrenda"] = {
231600,
1239490,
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
["Cuerno de la vermis de escarcha"] = {
231629,
},
["Oleada de ¡Subidón!"] = {
231631,
},
["Fuente de esencia"] = {
353937,
},
["Crear manifiesto"] = {
231641,
},
["Simular vida"] = {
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
["Disipar runas"] = {
231761,
},
["Sensores de precisión"] = {
231764,
},
["Mordedura cruenta"] = {
231772,
},
["Ira demoníaca"] = {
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
297169,
},
["Tiro de mate"] = {
231789,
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
281178,
},
["Colocar bomba Arcana"] = {
231839,
231840,
},
["Arte de la guerra"] = {
231843,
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
["Cambios de humor"] = {
231903,
231905,
},
["Atender heridas"] = {
239950,
},
["Flagelo de Albóndiga"] = {
231908,
},
["Cancelar elementos de aplicación de Fuego"] = {
231909,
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
["Potenciar portal"] = {
231942,
334994,
353540,
358684,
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
363379,
383418,
396195,
396204,
417581,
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
["Portal de las Tierras de Fuego"] = {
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
["Digno"] = {
232214,
356415,
},
["Hervir"] = {
391195,
},
["Cerrar falla inestable"] = {
232228,
},
["Desgarro espiritual"] = {
1273097,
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
["Beneficio de Carrerilla"] = {
232266,
},
["Engranaje motorizado en el sentido de las agujas del reloj"] = {
232276,
},
["Engranaje en el sentido contrario a las agujas del reloj"] = {
232280,
},
["Teletransporte a Elisande"] = {
232284,
},
["Engranaje en el sentido de las agujas del reloj"] = {
232283,
},
["Aturdimiento jurásico"] = {
232285,
},
["Teletransporte a Cámaras"] = {
232287,
},
["Teletransporte a Gul'dan"] = {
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
["Contagio vil"] = {
232326,
233070,
233074,
233376,
235860,
},
["Asedio a la puerta - Introducción"] = {
232328,
},
["Asedio a la puerta - Introducción, limpieza"] = {
232329,
},
["Nacido de la tormenta"] = {
232341,
},
["Tótem de canal de sanación"] = {
232343,
232383,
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
["Puño de magma"] = {
298969,
298971,
338331,
},
["Reflejo oscuro"] = {
232388,
232390,
324094,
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
["Hueso favorito de Guarm"] = {
232391,
232393,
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
232452,
},
["Salir de estancia continua"] = {
232456,
},
["Teletransporte a: Bastión Nocturno"] = {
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
["Teletransporte a mazmorra de BDG de Brian"] = {
232492,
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
236885,
355495,
355496,
454861,
1253539,
1253540,
},
["Lluvia de ascuas"] = {
232574,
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
["Aparición visual de Illidan en Helheim"] = {
232611,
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
["Aturdimiento de fragmento de alma"] = {
232651,
232655,
},
["Paranoico"] = {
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
232703,
},
["Teletransporte a las Catacumbas"] = {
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
232723,
232732,
234548,
234809,
234821,
},
["Fauces devoradoras"] = {
232745,
232819,
232884,
232886,
233389,
244561,
247116,
247117,
247120,
287509,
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
["Furia de los cielos"] = {
232861,
340708,
384656,
},
["Completar vuelo"] = {
232863,
232864,
},
["Picoteo"] = {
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
401169,
409539,
},
["Devorar por completo"] = {
232885,
240430,
240438,
243005,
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
251414,
},
["Apuntando"] = {
233007,
387778,
391541,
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
["Contención de cadáver"] = {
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
233078,
233090,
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
["Oculto en las sombras"] = {
234705,
239454,
},
["Invocar a Sigryn"] = {
233207,
233208,
240397,
240503,
},
["Legado de Skovald"] = {
233222,
},
["Persecución horripilante"] = {
233224,
233225,
233227,
236110,
236111,
},
["Red de asesino"] = {
233230,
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
["Gracia de Aviana"] = {
233265,
},
["Lluvia de azufre"] = {
233266,
238587,
238659,
},
["Estrella devastadora"] = {
233269,
233272,
233274,
233279,
233289,
233290,
235943,
},
["Glifo de Flor crepuscular"] = {
233275,
},
["Nova devastadora"] = {
304230,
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
1264465,
1264496,
},
["Ritmo soso"] = {
233307,
233309,
},
["Behemoth extraño"] = {
233313,
},
["Artilugio de distracción de pistón"] = {
233329,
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
["Reiniciar ordenador"] = {
233369,
},
["Mirada de Aman'thul"] = {
233373,
233375,
233377,
233378,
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
233407,
251322,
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
["Gesta de muerte"] = {
233480,
233501,
233793,
234400,
},
["Rastreador de muerte"] = {
233500,
},
["Sobrecargar generadores del motor"] = {
233505,
},
["Ciénaga torrencial"] = {
233526,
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
["Aplicando raíz de maná"] = {
233571,
},
["Arraigado en las llamas"] = {
233581,
},
["Misión actualizada"] = {
233587,
239329,
},
["Inmunidad a Incitar pánico"] = {
233600,
},
["Item Visual - Katoom's Mask"] = {
233616,
},
["Almas para la piedra de alma: Misil de alma"] = {
233622,
},
["Tess está cerca"] = {
233627,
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
233778,
240517,
240819,
240823,
252502,
252503,
},
["Invocar a lord Darius"] = {
233791,
},
["Barrera de ataque"] = {
233807,
233809,
264330,
264331,
},
["Línea Ley"] = {
233817,
1307428,
},
["_JKL - Transform suppression test"] = {
233818,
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
234755,
241008,
295293,
295351,
295363,
299343,
299346,
316972,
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
233871,
233880,
},
["Saltar a la Cámara de Eyir"] = {
233866,
233867,
},
["Haz vinculante"] = {
233878,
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
["Oscuridad asfixiante"] = {
416236,
1279130,
1279131,
1279133,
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
},
["Potenciación de matriz"] = {
233961,
},
["Invocar guardia de honor"] = {
233968,
},
["Saltar a Los Pantanales"] = {
233982,
233985,
233988,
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
269836,
269842,
},
["Toque de Sargeras"] = {
240834,
240840,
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
["Transformación de Kalecgos en Kalec"] = {
234026,
},
["Favor de Odyn"] = {
234030,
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
239482,
275147,
347461,
347462,
},
["Aliado de Odyn"] = {
234070,
},
["Ruptura de realidades"] = {
234085,
234090,
235413,
235471,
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
234108,
},
["Vergüenza"] = {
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
["Viajar a Stratholme"] = {
234130,
},
["Correr a casa"] = {
234132,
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
["Reunión de los Valarjar"] = {
234187,
},
["Fuera de la poza"] = {
234190,
},
["Indulto"] = {
355459,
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
242217,
},
["Seguidora: Almai"] = {
234265,
},
["Tormenta ciclón"] = {
234266,
234272,
},
["Viajar a la Costa Abrupta en cometa"] = {
234273,
},
["Estado de convocatoria"] = {
234276,
},
["Cuchilla de alma"] = {
338088,
},
["Marcar brujo"] = {
234296,
},
["Puño de justicia"] = {
234299,
},
["Inestabilidad temporal"] = {
252249,
252263,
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
["Vindicador Dran'aan"] = {
234322,
},
["Gesta completada"] = {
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
["Permitir cambio de talentos"] = {
234415,
},
["Lluvia del Destructor"] = {
236674,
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
["Elección: mago"] = {
234553,
},
["Cancelar: Invocar murciélago vil (en la Tumba de Sargeras)"] = {
234554,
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
234635,
234655,
},
["Purgando"] = {
234633,
234698,
},
["¡A jugar!"] = {
234638,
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
},
["Teletransporte a la cripta mogu"] = {
234649,
250613,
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
},
["Seguidor: Eitrigg/Darius"] = {
234688,
},
["Ruptura de las Sombras"] = {
322566,
322571,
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
["Armar bulla"] = {
234730,
},
["Carga de celebración"] = {
234731,
},
["Polvo desvanecedor prestado"] = {
234734,
234778,
234779,
},
["Algo sigiloso"] = {
234736,
},
["Disco volador"] = {
234740,
238602,
},
["Disco volador Rakeeshi"] = {
234745,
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
1251416,
1288903,
},
["Velocidad del rayo"] = {
234776,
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
234819,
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
},
["Invocar inquisidor"] = {
234888,
},
["Cólera de los Creadores"] = {
235014,
237339,
},
["Activar: Zrul"] = {
234900,
},
["Desactivar: Zrul"] = {
234902,
},
["Darius Crowley"] = {
234913,
234914,
234915,
234916,
},
["Invocar globo: Uldum"] = {
234937,
},
["Atraer grulla"] = {
234938,
},
["A la espera de un globo"] = {
234941,
},
["Montar en globo"] = {
234947,
},
["Gesta de escudo pavés"] = {
234958,
},
["Comportamiento grosero"] = {
234965,
},
["Varita de disipación"] = {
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
["Iniciar introducción de la Costa Abrupta"] = {
234997,
240476,
243588,
},
["Protección de hierro"] = {
235006,
},
["Esclavizar demonio mejorado"] = {
235004,
},
["Invocar jefe esqueleto"] = {
235005,
},
["Precio del progreso"] = {
235012,
},
["Meloncolía"] = {
235016,
},
["Iniciativa de maestro asesino"] = {
235027,
},
["Baluarte titánico"] = {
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
["Tácticas de manada"] = {
235043,
260224,
367510,
367511,
469766,
469771,
},
["Recomenzar ritual"] = {
235045,
},
["Condensador del Emperador"] = {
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
312724,
},
["Taxi"] = {
235063,
235102,
236301,
350813,
384289,
384300,
384307,
384308,
384309,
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
["Invocar globo: Tormenheim"] = {
235098,
},
["Barrera espiritual"] = {
235113,
235620,
235732,
235734,
},
["Escudo potenciado"] = {
235121,
},
["Asalto de la Legión"] = {
235122,
},
["Invocar globo: Monte Alto"] = {
235127,
},
["Charla de vehículo 1"] = {
235128,
},
["Invocar globo: Azsuna"] = {
235131,
},
["Teletransporte a: Faronaar"] = {
235132,
},
["Invocar globo: Bosque Canto de Cristal"] = {
235136,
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
235157,
},
["Invocar globo: Nagrand"] = {
235158,
},
["Fragmento de cristal vil"] = {
235168,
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
["Misil de invocar geist"] = {
235217,
},
["Mordedura de frío"] = {
321699,
},
["Ilusión rota"] = {
235229,
},
["Borrasca vil"] = {
235237,
},
["Daño directo"] = {
235231,
},
["Esfumarse de Raemien"] = {
235234,
},
["Seguidora: Aelthalyste"] = {
235243,
},
["Trufa acre"] = {
235264,
},
["Fantasma lunar"] = {
235268,
},
["Fantasma lunar (felino)"] = {
235270,
},
["Remanente de esperanza"] = {
235272,
235301,
243560,
248739,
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
["Tormento interminable"] = {
420726,
},
["Báculo y yunque"] = {
235299,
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
["Alas de hueso dentado"] = {
235306,
235307,
},
["Llamada de socorro"] = {
235310,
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
},
["Trozo de alma de las Alcobas de los Sirvientes"] = {
235421,
},
["Trozo de alma de la Sala de la Ópera"] = {
235422,
},
["Mirada Iravil"] = {
235561,
235566,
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
235456,
235457,
337001,
337008,
337010,
337012,
352472,
352493,
367528,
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
["Potenciación titánica"] = {
315793,
316451,
372719,
384999,
},
["Merodeador de vínculo vil"] = {
235531,
},
["Jabalí de vínculo vil"] = {
235532,
},
["Vigor de demonio"] = {
1250230,
},
["Huir volando"] = {
235541,
},
["Hemostasia"] = {
235559,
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
241624,
241635,
},
["Martillo de desintegración"] = {
241634,
241636,
250793,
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
["Corazón congelado"] = {
299848,
},
["Sentencia de Delas"] = {
235600,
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
["¡Conejo explosivo!"] = {
235683,
},
["Onda expansiva"] = {
235673,
},
["Esporas explosivas"] = {
235675,
235676,
1291881,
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
},
["Golpe de artefacto"] = {
235710,
},
["Estabilización giroscópica"] = {
235712,
},
["Arqueólogo de ruinas"] = {
235720,
},
["Manto de mando"] = {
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
237293,
},
["Liberando draco"] = {
235735,
},
["Suelo de ubicación de carga de salto"] = {
235740,
},
["¡Árbol va!"] = {
235751,
},
["Rastreador de recomenzar runa"] = {
235760,
},
["Invocar centro de mando"] = {
235763,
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
235795,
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
["Conductor de puntos de guardia"] = {
235902,
},
["Inspiración demoníaca"] = {
235908,
235909,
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
["Furia del sol"] = {
235953,
235954,
235955,
341316,
},
["Cepo vil"] = {
235957,
235958,
235962,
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
236065,
238570,
},
["Voluntad ardiente de Kil'jaeden"] = {
237665,
},
["Salva de veneno"] = {
235993,
235995,
235996,
460008,
1291480,
1298253,
},
["Disfrazado de tortuga"] = {
235997,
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
},
["Ayuda de Cantosombrío"] = {
236078,
236079,
},
["Cenizas polvorientas"] = {
383283,
},
["Vid cristalina"] = {
236108,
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
["Deflagración de atracador"] = {
236141,
},
["Maestro en cambio de forma"] = {
236144,
236185,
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
["Rayo de luna de centro"] = {
236171,
},
["Lecciones del espacio-tiempo"] = {
236176,
},
["Luz purgadora"] = {
269310,
274737,
304553,
305490,
318960,
},
["Infusión demoníaca"] = {
236189,
},
["Invocar pterodáctilo"] = {
236192,
},
["Escupir bilis"] = {
236210,
236211,
242468,
242566,
},
["Lealtad del Heraldo"] = {
236200,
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
323718,
323733,
337444,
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
["Hrefna derrotada"] = {
236295,
},
["Foso de alquitrán"] = {
236297,
},
["Disparo incorpóreo"] = {
236304,
236305,
237570,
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
["Lamento afligido"] = {
241597,
},
["Informe de introducción"] = {
236382,
236383,
},
["Avatar de Eyir"] = {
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
},
["Venganza del conserje"] = {
236452,
},
["Estela"] = {
255809,
301180,
301190,
301428,
305085,
309840,
309841,
309842,
315626,
315637,
322893,
1254359,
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
236479,
},
["Tormenta de gujas"] = {
239378,
239379,
239381,
239382,
239383,
239384,
239385,
239386,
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
},
["Radiancia definitiva"] = {
236499,
},
["Invocamareas"] = {
236501,
236502,
},
["Absorbeesencia demoníaca"] = {
236503,
},
["Quietus"] = {
236673,
236678,
242620,
449634,
},
["Armadura de huesos"] = {
236513,
},
["Quemadura lunar"] = {
236518,
},
["Esporas venenosas"] = {
308279,
373761,
},
["Desempedrar"] = {
236525,
},
["Guja Crepuscular"] = {
236529,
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
["Guja lunar"] = {
236547,
282269,
282271,
286274,
},
["Incorporeidad"] = {
236550,
},
["Tormenta elemental"] = {
236558,
392768,
},
["La carga de la guardiana"] = {
236569,
236609,
},
["Hojas sombrías"] = {
236573,
236577,
236591,
236593,
238460,
239422,
241588,
242004,
},
["Detección de alma de demonio"] = {
236578,
},
["Catapultarse a la Costa Abrupta"] = {
236624,
241928,
241931,
},
["Fulminación floral"] = {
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
["Troceado vil"] = {
236642,
},
["Oro"] = {
236648,
246829,
308005,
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
["Polimórfiame"] = {
236664,
},
["Magia mogu"] = {
236667,
},
["Derribar a un murciélago"] = {
236676,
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
["Tromba lunar"] = {
236726,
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
["Fuerza mental"] = {
236771,
},
["Transición al campo de batalla"] = {
236778,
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
327122,
327879,
329609,
332937,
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
238465,
},
["Carga solar"] = {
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
236886,
236894,
236932,
},
["Invocar a agostizos"] = {
236889,
236891,
236892,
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
238451,
238453,
378950,
},
["Colmillos siniestros"] = {
236952,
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
["Mazmorra de duelo de mascotas: Minas de la Muerte"] = {
237003,
},
["Invocar chiribitas"] = {
237041,
237042,
237043,
},
["Saliva abrasadora"] = {
237056,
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
460683,
461052,
469212,
470340,
470341,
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
["Riendas de la hiena de guerra ónice"] = {
288378,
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
441359,
1255530,
1255531,
1255556,
1269039,
},
["Energizar a Goroth"] = {
237333,
},
["Aroma atrayente"] = {
1239302,
1239349,
},
["Escarcha rúnica"] = {
238043,
},
["Resucitar a los muertos"] = {
237550,
245814,
250454,
257855,
257867,
258309,
324058,
},
["Aura de Resguardo del cielo del Kirin Tor"] = {
237553,
},
["Gesta de montura de cazador"] = {
237559,
},
["Lluvia virulenta"] = {
237566,
237567,
},
["Realizando el ritual"] = {
237572,
321075,
},
["Descuartizamiento abrasador"] = {
240293,
240294,
245858,
245859,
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
237672,
},
["Comprobación de misión"] = {
237678,
237679,
286785,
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
237721,
},
["Golpe de vuelta"] = {
267836,
267842,
387793,
},
["Mirada desdeñosa"] = {
237726,
},
["Alas Oscuras"] = {
237730,
237759,
237769,
237772,
237833,
239089,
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
["Marcar ensamblaje"] = {
237783,
},
["Runa vantus: Avatar Caído"] = {
237795,
},
["Runa vantus: Goroth"] = {
237796,
},
["Runa vantus: Hermanas de la Luna"] = {
237797,
},
["Runa vantus: Doncella Vigía"] = {
237798,
},
["Runa vantus: Harjatan"] = {
237799,
},
["Runa vantus: Kil'jaeden"] = {
237800,
},
["Runa vantus: Maestra Sassz'ine"] = {
237801,
},
["Runa vantus: Huésped Inhóspito"] = {
237802,
},
["Runa vantus: Inquisición demoníaca"] = {
237803,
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
},
["Escudo de corrupción"] = {
237907,
},
["Detonación rúnica"] = {
239021,
},
["Iniciar canalización"] = {
237909,
},
["Persecución"] = {
237938,
},
["Sangre del padre"] = {
237945,
},
["Ira de rabioso"] = {
237947,
1236727,
1236728,
1241723,
},
["Conocimiento ancestral"] = {
237949,
},
["Ídolo drógbar"] = {
237951,
237953,
237954,
},
["Reducción de daño de caída"] = {
237956,
274236,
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
["Zapador de segunda"] = {
237995,
},
["Debilitamiento ligero"] = {
237997,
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
},
["Tiranía del dolor"] = {
238099,
},
["Clemencia angelical"] = {
238100,
},
["Brebaje denso"] = {
238102,
240523,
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
},
["Semillas siniestras"] = {
238108,
},
["Mandíbulas de las Sombras"] = {
238109,
},
["Grito de caos"] = {
238110,
387522,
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
},
["Ecos de Ohn'ara"] = {
238125,
},
["Tiempo y espacio"] = {
238126,
},
["Erupción glacial"] = {
238128,
},
["Trago rápido"] = {
238129,
383764,
388505,
},
["Susurros de Shaohao"] = {
238130,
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
},
["Latigazo de locura"] = {
238137,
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
},
["Falla de llamas"] = {
238146,
242983,
243045,
390715,
394832,
423874,
423884,
1280875,
},
["Precisión de verdugo"] = {
238147,
242188,
262128,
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
},
["Crear objeto"] = {
238215,
238216,
238217,
238225,
238226,
238233,
238235,
238240,
238241,
238278,
238280,
238290,
238291,
238293,
238294,
238295,
238436,
239910,
305183,
306454,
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
["Transformación de Altonato"] = {
238317,
},
["Tormenta espiral"] = {
238319,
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
["Invocar diario"] = {
238421,
},
["Tribus de Monte Alto"] = {
238423,
},
["Movilizar fuerzas"] = {
238427,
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
["Invocar calavera de Señor del Foso"] = {
238456,
},
["Invocar cuerno"] = {
238457,
},
["Residuo de alma"] = {
238459,
},
["Runa de valor"] = {
238466,
},
["Luz del tejesueños"] = {
238467,
},
["AK"] = {
238474,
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
["Invoca un corcel vil"] = {
238481,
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
["Fin de disolver Arcano"] = {
238504,
255976,
256395,
256543,
},
["Inicio de disolución de resistencia"] = {
238506,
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
["Launch Highmountain DS Scenario"] = {
238536,
},
["Gesta de calentamiento Santuario de Aviana"] = {
238539,
},
["Fragmentos de maná antiguos"] = {
238541,
238542,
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
["Invocar introducción de águila de guerra"] = {
238554,
},
["Miseria"] = {
238558,
},
["Cuello anillado"] = {
238561,
},
["Aura JR de guardián"] = {
238564,
},
["Lanzamiento de gesta de La advertencia de Azeroth"] = {
238571,
},
["Teletransporte a Los Pantanales"] = {
238581,
},
["Suplicio mental"] = {
316711,
316713,
},
["Machaque de odio"] = {
238586,
253613,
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
["Celebra toda la noche"] = {
238633,
238635,
},
["Marcar a Ryanna"] = {
238644,
},
["Bramido salvaje"] = {
238657,
241758,
1303951,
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
428907,
},
["Actualizar"] = {
238683,
243478,
431791,
},
["Lanza de venganza"] = {
238690,
},
["Thisalee está cerca"] = {
238702,
239119,
239202,
},
["Transformar gusano enterrado"] = {
238703,
},
["Kill Credit: Fire"] = {
239289,
},
["Bolsillos polvorientos"] = {
238986,
},
["Espinas con púas"] = {
238990,
},
["Ira vrykul"] = {
238992,
},
["Efecto de muerte"] = {
238993,
288542,
288556,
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
239014,
239015,
288572,
312855,
409126,
},
["Invocar águila de guerra de tauren cautivo"] = {
239009,
},
["Ensamblaje bélico forjado por la Luz"] = {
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
["Acuerdo del Ocaso de la Legión"] = {
239042,
242583,
242584,
242586,
243096,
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
},
["Conversación de eliminar de Lasan, Mayla y Comandante fase 9"] = {
239073,
},
["Sombrero gigante"] = {
239090,
},
["Conversación de repasar órdenes de Lasan y Mayla fase 6"] = {
239091,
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
239136,
},
["Esencia vil"] = {
239137,
},
["Mejora de esencia vil"] = {
239138,
},
["Thisalee regresa al santuario"] = {
239148,
239241,
},
["Fragmentación espontánea"] = {
239159,
},
["Fin de disolución de vileza"] = {
239160,
254220,
257307,
1242968,
},
["Elegir libro"] = {
239165,
},
["\"El avance de la naturaleza\" aceptada"] = {
239170,
},
["Vileza de arrabio"] = {
240363,
241556,
250907,
},
["Extrayendo"] = {
251866,
301058,
311512,
311513,
363865,
385032,
400315,
400841,
412603,
412604,
422546,
435110,
1219044,
1219046,
},
["Reparando"] = {
258877,
272322,
272811,
272813,
279604,
286562,
293702,
359362,
392129,
398284,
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
469296,
472378,
1226292,
1268929,
1271768,
1289298,
},
["Engrasando"] = {
468258,
},
["Oscuridad latente"] = {
457056,
457273,
},
["Combustión vil"] = {
239213,
},
["Mirada cegadora"] = {
239232,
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
239236,
239237,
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
["Tormenta de veneno"] = {
239265,
239269,
1309418,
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
["Telarañas viscosas"] = {
239278,
239281,
},
["Lanzar glóbulo"] = {
239284,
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
["\"Hacia la arboleda\" aceptada"] = {
239311,
},
["Cauce de almas del cuerno de Helya"] = {
239328,
},
["Filtrar vileza"] = {
239331,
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
239369,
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
["Vórtice hiriente"] = {
239406,
240919,
240920,
242482,
},
["Marejada de sanación"] = {
239404,
239455,
239456,
},
["Celumbra, la dicotomía de la noche"] = {
239412,
},
["Refugio eterno de la Centinela"] = {
239413,
241846,
},
["Percha de vigilancia"] = {
239414,
242066,
},
["Coraje incesante de Rethu"] = {
239415,
242597,
242599,
242601,
},
["Thunderaan Kill Credit"] = {
239416,
},
["Vientos negros"] = {
242002,
242008,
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
["Ciclón de tormenta de arena - aleatorio"] = {
239467,
},
["Rohash Kill Credit"] = {
239472,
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
240181,
277512,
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
["Red Dragon Conversation 2"] = {
239555,
},
["Gesta de montura de caballero de la Muerte 1"] = {
239557,
},
["Salida de gesta de montura de caballero de la Muerte 1"] = {
239571,
},
["Te has reunido con Thisalee"] = {
239572,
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
["Esencia entregada"] = {
239638,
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
256899,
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
239768,
239771,
},
["Envoltura de alma"] = {
239697,
},
["Alas de libertad"] = {
239737,
239738,
},
["Marca oscura"] = {
239824,
239825,
239828,
},
["Kil'jaeden derrotado"] = {
239747,
239763,
},
["Reacción de hacha"] = {
239758,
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
293923,
359565,
369297,
396187,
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
["Disipado"] = {
239809,
},
["Gesta de montura de caballero de la Muerte 2"] = {
239820,
},
["Alas de murciélago vil ajadas"] = {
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
242065,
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
["Desterrando"] = {
240010,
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
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (10v10)"] = {
240051,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (10v10)"] = {
240052,
},
["Encender luz dorada"] = {
240055,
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
241430,
},
["Visiones de caos"] = {
240104,
},
["Lanzar bomba vil"] = {
240119,
},
["Retirar campeón"] = {
240122,
},
["Reacción de antaen"] = {
240124,
},
["Unir seguidor a grupo"] = {
240128,
},
["Enseña de las Sombras"] = {
297054,
319305,
},
["Polvo"] = {
240139,
240140,
240141,
246032,
},
["Conversación con Magni"] = {
240143,
240289,
240291,
240292,
240557,
243522,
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
["Seamless Transfer to Broken Shore Scenario"] = {
240161,
240189,
243582,
},
["Warm Up Transfer to Broken Shore Scenario"] = {
240162,
},
["Aliviar heridas"] = {
325222,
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
},
["Invocar a espíritu de vínculo vil"] = {
240201,
},
["Salva vil"] = {
390922,
390924,
},
["Montar sobre Daumyr"] = {
240211,
},
["Usar morada de Hrul"] = {
240234,
},
["Transformación: dragón Rojo"] = {
240244,
},
["Visión de Resguardo de Aegwynn"] = {
240255,
},
["Conversación de sagrario infiltrado"] = {
240260,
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
},
["Usar aura de la piedra del firmamento"] = {
240383,
},
["Arne's Test Pet Summon"] = {
240385,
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
["Escort Trigger 01"] = {
240399,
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
1266486,
},
["Warn Players of Incoming Murloc Adds"] = {
240440,
},
["Explosivos"] = {
240444,
243110,
243175,
243180,
341671,
},
["Ya puedes volar a la nave de la Legión"] = {
240452,
240610,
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
["Teach Taxi Node: Vindicaar"] = {
240469,
},
["Ovodetonador"] = {
240472,
240490,
243660,
},
["Pelota acuática"] = {
240478,
},
["Subirse a tobogán acuático"] = {
240482,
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
},
["Megahaz"] = {
240533,
},
["Generic - Spawn Alpha (70%)"] = {
240534,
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
["Expulsión de ira"] = {
240624,
},
["Bendición de Rezan"] = {
240625,
271726,
},
["Pegote"] = {
420006,
},
["Pisotón de bruto"] = {
240627,
},
["Grito de bruto"] = {
240632,
},
["Lluvia de energía vil"] = {
248326,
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
["Conversación de Khadgar sobre pájaro invocado"] = {
240699,
},
["Avisar a los jugadores de la llegada de múrlocs"] = {
240724,
},
["Inmunidad a Ráfaga acuosa"] = {
240726,
},
["Bomba de Polimorfia"] = {
418591,
418717,
},
["Furia tectónica"] = {
240740,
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
240830,
240831,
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
["Misión de asalto iniciada"] = {
240795,
},
["Fase 5 - Llegada de Illidan"] = {
240805,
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
["Zona de destrucción del Sentinax"] = {
240852,
240865,
},
["Maestro Bu"] = {
240853,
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
240893,
240925,
241000,
},
["Nieve del maestro Bu"] = {
240896,
},
["¡Despierta!"] = {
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
416882,
},
["Granizo de armagedón"] = {
240916,
},
["Montura de basura fantasma lunar"] = {
240917,
},
["Montura de basura fantasma umbrío"] = {
240918,
},
["Crecimiento vil"] = {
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
},
["Electropuerto"] = {
240967,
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
["Aumento enorme"] = {
240989,
},
["Inicio de disolución de Domatrax"] = {
241001,
},
["Liberar sha"] = {
241003,
241061,
},
["Drenaje de poder"] = {
309607,
317740,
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
243389,
253235,
253510,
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
},
["Jolgorio de tiovivo - Parada"] = {
241035,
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
241058,
241060,
},
["Liberar sha - Invocar sha"] = {
241063,
},
["Golden retriever"] = {
241072,
},
["Engendrar foso"] = {
241081,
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
277275,
317545,
424065,
},
["Bomba lunar"] = {
241171,
},
["Tajo umbrío"] = {
427022,
427102,
},
["Salto astral"] = {
241174,
},
["Gran tajo"] = {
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
["Orbe estático"] = {
241215,
265482,
303375,
},
["Explosión vil potenciada"] = {
241242,
241244,
241250,
241255,
241256,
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
["Degradación de la Cosecha Oscura"] = {
241257,
},
["Bonificación de alistamiento"] = {
241260,
},
["Borrasca fulminante"] = {
241263,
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
["Campeón: El Gran Akazamzarak"] = {
241277,
},
["Silenciar a Akazamzarak"] = {
241282,
241493,
},
["Desilenciar a Akazamzarak"] = {
241283,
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
242600,
},
["Exterminadores: Aviso"] = {
241338,
},
["Lamento ensordecedor"] = {
241347,
},
["Seguimiento de misiones"] = {
241349,
},
["Despejar seguimiento de misiones"] = {
241350,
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
264427,
},
["Invocar a malignos"] = {
241364,
},
["Golpe angustioso"] = {
241385,
360284,
362711,
366629,
366631,
},
["De vida a muerte"] = {
241389,
241391,
1258906,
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
243785,
},
["Portal abisal inestable activado"] = {
241467,
},
["Matriz de reconstitución"] = {
359343,
},
["Roca Fuego vil"] = {
241473,
241477,
},
["Grieta profunda"] = {
241474,
},
["Elemental de vapor"] = {
241478,
},
["Regresar a Acherus"] = {
241483,
},
["Activar Prueba de Estilo"] = {
241487,
},
["Brecha de Tormenta vil"] = {
241499,
241500,
},
["Fragmento adhesivo"] = {
241510,
},
["Ponle un anillo"] = {
241519,
},
["Comprobación de furia"] = {
241520,
},
["Comprobación de púa de cristal"] = {
241522,
},
["Objetivo completado: Audiencia con lady Katherine"] = {
241525,
},
["Teletransporte a Tol Dagor"] = {
241526,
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
306756,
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
["Presencia abrasadora"] = {
251801,
},
["Aguas densas"] = {
241637,
},
["Ráfaga de condensación"] = {
241639,
241642,
242699,
},
["Invocar baliza"] = {
241647,
248612,
},
["Vórtice de sueños"] = {
241649,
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
["Protección de la Corte"] = {
241695,
},
["Inicio de evento"] = {
241696,
},
["Reacción Arcana"] = {
241711,
},
["Fijar fragmentación espontánea"] = {
241713,
241727,
},
["Truco de vuelo de RPP"] = {
241726,
},
["Parte 2 de conversación de escolta de Lasan y Mayla fase 5"] = {
241730,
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
241770,
},
["Aullido sobrenatural"] = {
241772,
251341,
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
["Guía de Talanji"] = {
241824,
241827,
242590,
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
["En el escenario"] = {
241844,
243100,
243530,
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
["Ojo del Kirin Tor"] = {
241910,
},
["Círculo de selección izquierdo"] = {
241912,
},
["Círculo de selección derecho"] = {
241913,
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
["¡El gigante ha despertado!"] = {
241957,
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
["Transformar en huevo adolorido"] = {
242027,
},
["Transformar en huevo empapado"] = {
242030,
},
["Transformar en huevo enfermo"] = {
242031,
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
242077,
},
["Forma de búho espiritual"] = {
242070,
242072,
242105,
242110,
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
1318849,
},
["Montar en vehículo de Daglop"] = {
242163,
},
["Misiones del mundo de Costa Abrupta"] = {
242180,
},
["Piel infernal"] = {
242209,
},
["Aceleración astral"] = {
1299499,
1299500,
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
["Item - Rogue T20 Assassination 4P Bonus"] = {
242274,
},
["Item - Rogue T20 Assassination 2P Bonus"] = {
242275,
},
["En la cabeza"] = {
242277,
},
["Relámpago restallante"] = {
242286,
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
["Activar dispositivo falso de El Exodar"] = {
242310,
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
299419,
},
["Fase de las Sombras"] = {
242392,
},
["Barrera de llamas"] = {
426990,
467655,
467657,
},
["Escape de Vacío"] = {
242397,
},
["Exudar Sombras"] = {
242475,
},
["Aceite de pétalo vil"] = {
242477,
},
["Golpe envenenador"] = {
257436,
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
251526,
270625,
275621,
279897,
279901,
313231,
1233592,
1234397,
},
["Rescatar cachorros"] = {
242529,
},
["Bandera de la Horda visual brillante"] = {
242539,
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
1215355,
1215360,
1215387,
1215388,
},
["Prisión de sangre"] = {
242552,
},
["Desplegar objetivos terrestres"] = {
242559,
242787,
},
["Bandera de la Alianza visual brillante"] = {
242562,
},
["Escape demoníaco"] = {
252309,
},
["Busto parlante de Arkhaan"] = {
242596,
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
["Baluarte de gracia"] = {
242618,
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
["El Círculo del Valor"] = {
242667,
},
["Invocar montura de Talanji"] = {
242682,
},
["Disipando manifestación"] = {
255460,
},
["Derrame de Vacío"] = {
242691,
242692,
},
["Susurro de las Sombras"] = {
242707,
},
["Mirada siniestra"] = {
242708,
242709,
242713,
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
["Raíces viles"] = {
242779,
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
["Cazadoras Nocheterna"] = {
242802,
242803,
242804,
},
["Ilusión: Tiranía demoníaca"] = {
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
["Paliza temible"] = {
242828,
},
["Paso del cuervo"] = {
242843,
242844,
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
417327,
450089,
450093,
450612,
1214612,
1223874,
1248229,
1252641,
1252642,
1266838,
1271081,
1287333,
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
["Expulsión sangrienta"] = {
242877,
},
["Furia de arco"] = {
242903,
},
["Baquetas"] = {
242908,
},
["Haz abrasador"] = {
242918,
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
["Uno con el Vacío"] = {
242962,
242963,
},
["Relámpago de tormenta vil"] = {
242974,
242979,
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
["Ritmo en el cuerpo"] = {
243138,
246050,
},
["Portal de Tehd"] = {
243172,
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
["Resguardo del Ocaso de la Legión"] = {
243202,
},
["Limpiador afanado"] = {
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
["Promoción militar: el jugador ha matado a un enemigo"] = {
243225,
},
["Promoción militar"] = {
243226,
439403,
},
["Oficial"] = {
243230,
},
["Una serie de novelas románticas tórridas"] = {
243244,
},
["Parche elegante"] = {
243247,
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
["Luz de Velen"] = {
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
},
["Cercenador vil"] = {
243292,
243295,
243296,
243297,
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
["Bony Xuk Backup DNT"] = {
243318,
},
["Afilar arma"] = {
243322,
333484,
369521,
},
["Oso de batalla marrón"] = {
243323,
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
["Terror fusionado"] = {
243346,
},
["Terror abrumador"] = {
243349,
},
["Enseña esa sonrisa"] = {
243355,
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
},
["Cepo de las Sombras"] = {
243395,
243396,
},
["Invocar masa de fragmentos del vacío"] = {
243403,
},
["Invocar prole de cuernoatroz"] = {
243426,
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
},
["Hombre oso"] = {
243479,
243595,
},
["Conversación de guardián de Sholazar"] = {
243481,
243482,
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
["¡Montar!"] = {
243520,
},
["Fuente de luz"] = {
243532,
},
["Mirar al Vacío"] = {
243535,
},
["Aprender Tanque de guerra qiraji negro"] = {
243538,
},
["Teletransporte a Incursión de la Guardia de las Sombras"] = {
243543,
},
["Vista de espíritu"] = {
243544,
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
1253745,
},
["Estrella de mar pegajosa"] = {
243576,
264742,
},
["Bienvenidos a Zuldazar"] = {
243620,
273059,
},
["Atracción de lamentos"] = {
243626,
},
["Runa mogu"] = {
243632,
248005,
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
["Diezmar el alma"] = {
243653,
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
343509,
343521,
345832,
},
["Velonieve"] = {
243724,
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
["Bomba de volcán vil"] = {
243796,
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
347528,
353787,
353832,
353833,
353834,
},
["Alimentando..."] = {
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
["Centelleo de alma"] = {
243844,
243845,
},
["Entrenamiento de cuernoatroz - Teletransporte al abandonar vehículo"] = {
243848,
245697,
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
262818,
1266370,
},
["Maldición del alma esclava"] = {
243924,
},
["Aura de control"] = {
243957,
},
["Dormido"] = {
243958,
385103,
},
["Molestando"] = {
243962,
299491,
326756,
},
["Solo en la oscuridad"] = {
244326,
336201,
},
["Decapitado"] = {
243993,
},
["Erupción oscura"] = {
296753,
},
["Marcando..."] = {
244009,
},
["Invocar a Notley"] = {
244010,
283398,
},
["Brea llameante"] = {
255247,
255783,
},
["Palos fluorescentes morados"] = {
246218,
},
["Portal a Xoroth"] = {
244017,
244073,
244075,
244111,
244112,
244393,
248538,
254507,
254508,
257939,
},
["Oscuridad detonante"] = {
314777,
},
["Invocar a mascota de señor del Vacío"] = {
244022,
253698,
},
["Bombardeo de nave de mando"] = {
244031,
},
["Desgarro de llama"] = {
244208,
},
["Instructor de siestas"] = {
244036,
},
["Presa marcada"] = {
244522,
257156,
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
["Toque de alma"] = {
244053,
251444,
},
["Succionar corrupción"] = {
244578,
},
["Prender corrupción"] = {
244471,
},
["Mirada desoladora"] = {
244064,
244441,
244768,
},
["Locura de El Traidor"] = {
244067,
},
["Peso de la oscuridad"] = {
244069,
244071,
244679,
254429,
254444,
340691,
},
["Toque de magma"] = {
244072,
244084,
244086,
244095,
249119,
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
244159,
},
["Entrenamiento de cuernoatroz - Reiniciar circuito"] = {
244117,
},
["Recuerdo de Tyrande"] = {
244120,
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
244730,
248539,
254510,
254511,
257941,
},
["Detonación acuciante"] = {
251366,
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
["Entrega aérea"] = {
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
["Invocar a Bwu'ja (Necrópolis)"] = {
244201,
},
["Brote de azucena calmante"] = {
244203,
251122,
},
["Escena de limpieza"] = {
244285,
},
["Domaenemigos"] = {
244291,
245458,
256224,
258686,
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
246360,
246368,
246369,
454868,
},
["Exterminio"] = {
244399,
245338,
245768,
245790,
246686,
246691,
252793,
252798,
387176,
387180,
454873,
456985,
},
["Desenlace del circuito de entrenamiento"] = {
244413,
},
["Entrenamiento de cuernoatroz - Circuito completado"] = {
244417,
},
["Pulso de caos"] = {
257976,
257977,
},
["Cambio umbrío"] = {
247576,
274665,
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
["Retirado"] = {
244474,
},
["Palma del abismo"] = {
244479,
244483,
244503,
246133,
246135,
259982,
},
["Entrenamiento de cuernoatroz - Completado"] = {
244491,
},
["Antídoto tocado por la luna"] = {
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
248819,
392253,
},
["Residuo del Vacío"] = {
300847,
329577,
1251533,
1251534,
},
["Camino desolador"] = {
244589,
244831,
},
["Desafío"] = {
244594,
283789,
459803,
},
["Expulsión oscura"] = {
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
245211,
245277,
},
["Levantar escudo"] = {
244617,
},
["Sujetar arma de asta en vertical"] = {
244622,
},
["Acribillar"] = {
257257,
269984,
},
["Potenciación de alma"] = {
338924,
347054,
347055,
347058,
353744,
356854,
},
["Aplicando bálsamo"] = {
431794,
1238193,
},
["Vaticinio"] = {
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
244687,
244692,
244706,
245485,
245486,
246192,
246194,
},
["Técnica de Taeshalach"] = {
244688,
256208,
},
["Estela de llamas"] = {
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
1272074,
1286735,
1286736,
},
["Tormento de Khaz'goroth"] = {
244733,
250333,
259066,
},
["Luz penetrante"] = {
244738,
254303,
254312,
278236,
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
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 04"] = {
244786,
},
["Busto parlante de Rokhan"] = {
244788,
},
["Entrenamiento de cuernoatroz - Abandono de vehículo - Marcar controlador"] = {
244791,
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
["Vendaval abisal"] = {
244834,
},
["Vacío latente"] = {
244841,
244842,
244843,
428428,
},
["Detonación cáustica"] = {
244864,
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
},
["Emisor de Escudo vil"] = {
244902,
255140,
},
["Activar Escudo vil"] = {
244907,
},
["Esencia parasitaria"] = {
244918,
},
["Azote del Vacío"] = {
1264581,
1271976,
1272295,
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
244942,
244946,
244948,
},
["Distorsión del Vacío"] = {
244934,
244940,
1242840,
1282348,
},
["Invocar tentáculos potenciados"] = {
244943,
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
},
["Equilibrio del maestro cervecero"] = {
245013,
},
["Elección de loa de Nazmir"] = {
245019,
},
["Invocación sombría"] = {
245020,
},
["Fuego devastador"] = {
245292,
466990,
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
250623,
252250,
252255,
252256,
252257,
252310,
259032,
419144,
421922,
},
["Invocar ascua"] = {
245042,
245056,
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
["Cicatriz de las Sombras"] = {
245077,
245151,
},
["Retirar vagón de golfillos"] = {
245084,
},
["Polvoriento"] = {
245092,
308969,
330406,
},
["Liberando espíritu"] = {
254041,
},
["Fan número uno"] = {
245102,
},
["Sombras repugnantes"] = {
245104,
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
447204,
447232,
447243,
1233583,
},
["Recibiendo mensaje"] = {
245120,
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
245240,
},
["Fragmento de desesperación"] = {
245164,
245165,
1261647,
},
["Add Vignette Record Override Points DNT"] = {
245171,
},
["Abertura de desgarro del Vacío"] = {
245176,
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
["Desde el Vacío"] = {
245235,
245236,
247911,
},
["Remanente de angustia"] = {
245241,
249057,
1263543,
1263544,
1263545,
},
["Resonancia oscura"] = {
245246,
307357,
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
309466,
309771,
},
["Pico de minero"] = {
245284,
},
["Aniquilación potenciada"] = {
245288,
},
["Exterminio potenciado"] = {
245294,
},
["Tormenta de oscuridad"] = {
252861,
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
},
["Enfoque titánico"] = {
245346,
245704,
245825,
251086,
},
["Secuelas del rebanacabezas Jo"] = {
245356,
},
["Desesperación creciente"] = {
245360,
245362,
329619,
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
["Activador de Cerca del barco"] = {
245380,
},
["Hoja tóxica"] = {
257281,
},
["Lamento de los naaru"] = {
245393,
248535,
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
388979,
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
["Atrapado por relámpagos"] = {
245507,
},
["Vacío corruptor"] = {
246591,
284395,
},
["Potenciación umbría"] = {
245512,
245519,
},
["Eyección de cañón diezmador"] = {
245515,
},
["Reiniciar encuentro"] = {
245516,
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
307173,
314705,
},
["Monedas de aire"] = {
245645,
},
["Isla completada"] = {
245618,
},
["Descenso de araña del techo"] = {
245624,
},
["Sable giratorio"] = {
245630,
246486,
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
},
["Serpientes en el cajón"] = {
245654,
},
["Vacío arqueado"] = {
245655,
},
["Colocar tablilla"] = {
245666,
245667,
245668,
245669,
245670,
},
["Invocar a Salamandra"] = {
245677,
},
["Sombra oscura"] = {
245687,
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
246660,
246671,
254578,
254579,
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
["Soltar auras"] = {
245726,
252910,
},
["Entrenamiento de cuernoatroz - Despejar misión"] = {
245733,
},
["Marchitación oscura"] = {
245735,
},
["Desgarre del Vacío"] = {
245736,
254583,
},
["¡Qué estilo!"] = {
245743,
},
["Fuerza completa"] = {
245759,
},
["Efecto visual de aperitivos de Nomi"] = {
245761,
},
["Esencia de la Patrona de la Vida"] = {
245764,
253875,
},
["Colisión de Vacío"] = {
245773,
},
["Epidemia oscura"] = {
245774,
},
["Fuegos artificiales de línea de salida"] = {
245776,
},
["Derrame umbrío"] = {
245778,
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
},
["Oscuridad devastadora"] = {
245800,
245801,
245802,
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
["Inicio de misión: Llamacolmillos Sk'eth"] = {
245867,
},
["Salto oscuro"] = {
273657,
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
["Golpe electrocutor"] = {
245884,
},
["Omnicanal vil"] = {
245899,
248706,
},
["Ejército espectral de Norgannon"] = {
245904,
},
["Forjado en llamas"] = {
265224,
},
["Punto de salto"] = {
245925,
245929,
245974,
245976,
},
["Gran descarga"] = {
245932,
245986,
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
["Jugador de gesta de Monte Alto desconectado por teletransporte"] = {
245959,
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
260237,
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
["Entrenamiento de combate de cuernoatroz - Inmunidad"] = {
246028,
},
["Matriz de cristal"] = {
246031,
},
["Runa de espíritu"] = {
246033,
},
["Genérico - Suicidio instantáneo - Sangriento"] = {
246041,
},
["Consumo de esencia"] = {
246047,
247784,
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
["Enjambre de murciélagos viles"] = {
246160,
},
["Mirada de destrucción"] = {
246171,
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
},
["Teletransporte a Kil'jaeden"] = {
246189,
},
["Segadora anotamuerte"] = {
246191,
},
["Proyectil de azerita potenciada"] = {
246203,
},
["Bolso de camorrista: Clank"] = {
246212,
},
["Tromba Sagrada"] = {
246214,
246219,
246254,
},
["Eco de actuación"] = {
246215,
},
["Item - Mage T20 Arcane 4P Bonus"] = {
246225,
},
["Torre infernal 2"] = {
246252,
},
["Beneficiomática"] = {
246255,
259503,
259504,
},
["Forma de Cromi"] = {
246269,
},
["Maldición eterna de Zem'lan"] = {
246270,
248425,
254366,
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
["Cañones de Zeb'ahari"] = {
246285,
},
["Barajamático"] = {
246290,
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
["Artillería de la Paraxis"] = {
246313,
248836,
},
["Hoja de negación"] = {
246317,
},
["Fuerza entrópica"] = {
246324,
},
["Pies raudos"] = {
246330,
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
["Romper red"] = {
246388,
328317,
},
["Sueño esquelético"] = {
246409,
},
["Pergamino en eredun"] = {
246415,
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
["Activar atajo"] = {
246443,
},
["Aura de aplastamiento de arañita"] = {
246448,
},
["Golpe crepitante"] = {
246450,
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
["Resbalón del Vacío"] = {
1232918,
},
["Música"] = {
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
370441,
},
["Baliza abisal"] = {
246514,
259477,
264864,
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
246553,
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
["Elementos enfocados"] = {
246594,
},
["Sentencia de la Luz"] = {
247985,
248091,
248152,
248408,
251465,
251483,
251986,
254807,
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
250533,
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
246653,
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
474730,
},
["Temporizador de aura de la gesta de Cromi"] = {
246650,
},
["Explosión titánica"] = {
246656,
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
["Mejorar"] = {
296653,
312458,
345966,
345970,
345971,
356612,
370354,
387544,
397769,
397770,
397771,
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
247445,
},
["Ráfaga de Aladuna"] = {
246713,
},
["¡Despegue!"] = {
246719,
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
248214,
},
["Esencia estabilizada"] = {
246747,
},
["Amplificado de manera crítica"] = {
246749,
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
["Esfera de malabarismos (atrapar)"] = {
246823,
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
["Descontrol"] = {
246897,
246965,
254391,
},
["Activar focos"] = {
246899,
},
["Vínculo ancestral"] = {
246902,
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
262911,
262912,
264840,
272229,
278677,
341770,
1283470,
1283474,
},
["Hacha calcificada"] = {
246912,
246914,
},
["Exterminación descontrolada"] = {
246919,
},
["Contención de Vacío"] = {
246922,
},
["Eyecraft"] = {
246924,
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
},
["Devorar de Urok"] = {
246967,
},
["Glifo de Fragmentos flotantes"] = {
246972,
},
["Sentencia sacra"] = {
246973,
253806,
},
["Glifo de Fragmentos de ascuas"] = {
246975,
},
["Teletransporte de entrada del dragón del tiempo"] = {
246980,
},
["Heridas viles"] = {
246989,
},
["Impacto enorme"] = {
246994,
},
["Glifo de Fragmentos vilificados"] = {
246997,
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
["¡Detonación!"] = {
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
["Tiempo detenido"] = {
247125,
248586,
},
["Manipular tiempo"] = {
247128,
},
["Aprovisionamiento de Azeroth"] = {
247129,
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
337482,
393053,
},
["Viales volátiles"] = {
247257,
247283,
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
247397,
247668,
248223,
},
["Sellar puerta de estasis"] = {
247377,
},
["Aliento soporífero"] = {
247379,
247382,
},
["Infección de garrapaterrores"] = {
247383,
},
["Granada de pulsos potenciada"] = {
247398,
247400,
248154,
248155,
248156,
},
["Alanceado"] = {
247394,
},
["Presencia agostadora"] = {
247401,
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
["Náusea"] = {
247441,
},
["Espiral activa"] = {
247446,
},
["Gas de añublo"] = {
247450,
247569,
249013,
282199,
282242,
282614,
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
261418,
267183,
},
["Preparar mortero"] = {
247514,
},
["Pegar saltos"] = {
247519,
},
["Libro de invocación"] = {
247522,
},
["Invocar guardián de Taelia"] = {
247528,
265766,
277352,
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
["Activando tótem"] = {
247581,
247789,
247790,
},
["Comprobar si hay mineros"] = {
247606,
},
["Debug Wave Portal Teleport"] = {
247626,
},
["Objetivo completado: muelle"] = {
247639,
},
["Disfraz de los Gobernalle"] = {
266248,
266466,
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
["Trol de sangre comiendo hueso"] = {
247682,
},
["Continuo de recuerdos"] = {
247692,
247693,
},
["Piedra de alquimista astral"] = {
247697,
},
["Explosiones cargadas"] = {
247704,
247707,
247711,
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
248870,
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
["Conversación B de la llegada a Andorhal"] = {
247747,
},
["Objetivo completado: banco"] = {
247748,
},
["Recorrido del centro: conversación del banco"] = {
247749,
},
["Objetivo completado: maestro de vuelo"] = {
247752,
},
["Recorrido del centro: conversación del maestro de vuelo"] = {
247753,
},
["Correr por Gnomeregan"] = {
247759,
247768,
},
["Cronocarisma"] = {
247769,
247770,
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
["Charla de ranas 2"] = {
247806,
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
["Trampa para cangrejos"] = {
247882,
},
["Corte del Vacío"] = {
247878,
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
["Invocar Vacíos menguantes"] = {
247909,
},
["Aumento de salud y daño en las islas"] = {
247910,
},
["Invocador de escudo"] = {
247919,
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
["Chromie Leash/Teleporter"] = {
248024,
},
["Pericia con esferas glaucas"] = {
248026,
},
["Aura de espíritu Tortuka"] = {
248038,
},
["Protocolo de purga"] = {
248048,
258020,
354742,
456948,
456952,
456986,
},
["División de esencia"] = {
248049,
248232,
},
["Caparazón ígneo"] = {
248053,
453493,
},
["Bendición de Pa'ku"] = {
248054,
},
["Avance oscuro"] = {
248055,
248059,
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
["Gran impacto"] = {
450982,
451037,
451039,
},
["Bombardeo de metralla potenciado"] = {
248076,
248077,
248079,
248080,
248309,
},
["Teoría del caos"] = {
389687,
390195,
},
["Desactivar pozo del corazón"] = {
248078,
},
["Furia de la Naturaleza"] = {
248521,
370695,
370701,
370704,
381655,
},
["Pársel"] = {
248085,
},
["Bendición de Gonk"] = {
248086,
},
["Celeridad de los Brisaveloz"] = {
248088,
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
["Fragmentos rotos de Sindragosa"] = {
248176,
},
["Expurgación de inquisidor Escarlata"] = {
248289,
},
["Valor de la Horda"] = {
248104,
},
["Corona vacía"] = {
248201,
},
["Primeros muertos"] = {
248210,
},
["Vociferadores de muerte"] = {
248119,
},
["Disipar ritual"] = {
248123,
248125,
},
["Escudado con runas"] = {
248127,
},
["Remanente oscurecido"] = {
248128,
248129,
},
["Explosión estigia"] = {
331689,
356206,
356207,
},
["Contra el suelo"] = {
248141,
},
["Altura de aura de marcador de ola"] = {
248144,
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
["Liberar a Rezan"] = {
248164,
272998,
},
["Cono de muerte"] = {
364644,
},
["Niebla de muerte"] = {
266981,
},
["Cuchillo carnicero de colmillo de draco"] = {
248172,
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
["Activar objetivo del Vindicaar"] = {
248188,
},
["Conversación con Rezan y Rastakhan"] = {
248189,
},
["Islas"] = {
259547,
286094,
286491,
298511,
},
["Pergamino infernal"] = {
253210,
},
["Mochilas cohete"] = {
248194,
248995,
},
["Kil'jaeden Farclip Aura"] = {
248197,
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
["Corazón del Vacío"] = {
449880,
},
["Rastro de guía tortoliana"] = {
248220,
},
["Retroalimentación oscura"] = {
248221,
},
["Plataforma de salto"] = {
248222,
361924,
361925,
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
["Niebla de lodazal"] = {
248243,
},
["Elegir Sentencia de la Luz"] = {
248244,
},
["Más puntuación"] = {
248246,
},
["Menos puntuación"] = {
248247,
},
["Desembarco infernal"] = {
248250,
255472,
},
["Aguas ahogantes"] = {
248270,
},
["Invocar ensamblaje bélico forjado por la Luz"] = {
248272,
248273,
255492,
},
["Guía de alabastro"] = {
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
["Señal del Segundo"] = {
248362,
},
["PPF activo"] = {
248363,
},
["Rastro vil"] = {
248365,
250151,
250170,
},
["Hierro"] = {
248366,
259942,
260801,
282542,
282546,
},
["Trago de fatalidad"] = {
248370,
},
["Lanza naga"] = {
248371,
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
1244088,
1244091,
},
["Talgath aparece"] = {
248520,
},
["Visión de Ilusión sombría"] = {
248524,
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
315832,
316037,
316077,
329395,
351686,
453056,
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
289974,
289975,
1240083,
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
["Avisar a jugadores de Crepúsculo eterno"] = {
248742,
},
["Patrón: calzones de tejido de luz (Rango 1)"] = {
248752,
},
["Artimaña de ladrones"] = {
248762,
},
["Embozo de ecos Arcanos"] = {
250832,
251491,
251492,
254809,
},
["Lanza de fatalidad"] = {
248789,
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
},
["A Harsh Mistress - Text Aura 01"] = {
248907,
},
["A Harsh Mistress - Text Aura 02"] = {
248908,
},
["Destruir esterillas: abandonar: coraza empírea"] = {
248916,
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
318207,
363307,
396205,
417358,
417894,
1249075,
1253891,
1265538,
1265552,
1265553,
1265554,
1265555,
1267204,
1269002,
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
270302,
270510,
272693,
272704,
277409,
},
["Otorgar Llamada a la Luz"] = {
248997,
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
["Reacción: Ascuas ardientes"] = {
249015,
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
249253,
249254,
250722,
},
["Falla vil"] = {
249265,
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
["Transformación de Eonar"] = {
249296,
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
["Partida del Vindicaar"] = {
249454,
},
["Llegada del Vindicaar"] = {
249456,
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
["Explosión"] = {
249544,
261618,
272028,
467008,
472740,
473589,
1252444,
1268769,
1308751,
1309171,
},
["¡Cañones de babor, fuego!"] = {
249592,
},
["¡Cañones de estribor, fuego!"] = {
249594,
},
["Viento de cola"] = {
249597,
308200,
374154,
375556,
378105,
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
["Exterminio resonante"] = {
249680,
249686,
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
249889,
},
["Garras abrasadoras"] = {
249875,
},
["Onda virulenta"] = {
249880,
249881,
},
["Enfoque de Micronax"] = {
249888,
},
["Reprensión Sagrada"] = {
249897,
250366,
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
249933,
},
["Fin de Disolver"] = {
249944,
262165,
},
["Conversación de inicio del asalto a la Guardia de las Sombras"] = {
249945,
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
["Eyección oscura"] = {
249994,
},
["Velocidad delirante"] = {
249998,
},
["Conversación en que Alleria describe a L'ura"] = {
250011,
},
["Ecos de Shadra"] = {
250020,
256116,
257066,
257074,
257291,
258611,
263092,
263094,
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
469384,
470047,
470049,
470158,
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
259947,
},
["Disipar Toque de Krag'wa"] = {
250134,
},
["Granada de azerita"] = {
250141,
258672,
274680,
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
250186,
253000,
},
["Tótem de reanimación"] = {
253626,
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
},
["Ancla de alma"] = {
250229,
256675,
259537,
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
["Salto tóxico"] = {
250708,
395961,
},
["Transformación de dragón a humanoide"] = {
250260,
},
["¡Suéltalo!"] = {
250261,
267134,
},
["Pergaminos robados"] = {
250265,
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
["Pergamino de ilusión: Malandrín"] = {
250284,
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
["Habitante de cueva"] = {
250364,
},
["Hedor nocivo"] = {
301826,
},
["Corazón de Luz"] = {
250383,
},
["Caparazón refractivo"] = {
250386,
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
},
["Trampas mogu"] = {
250480,
},
["Aumento de sanación y daño en la isla"] = {
250483,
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
["Haz amarillo"] = {
250525,
},
["Haz naranja"] = {
250526,
},
["Esencia de espíritu"] = {
450595,
450596,
1233447,
1284646,
1293072,
1293091,
},
["Escudo exánime"] = {
250532,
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
["Incienso de batalla"] = {
250595,
},
["Colapso de alma"] = {
250624,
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
251088,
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
["Acumulación Arcana"] = {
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
250717,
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
["Mirada cósmica"] = {
250752,
250755,
250757,
250758,
250763,
250824,
250900,
},
["Fango liberado"] = {
250764,
},
["Vacío parasitante"] = {
251498,
},
["Parásito del Vacío"] = {
451311,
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
},
["Cargando cañón"] = {
252505,
},
["Chadwick Paxton renegado sangrando"] = {
250778,
},
["Arreglando a Chadwick"] = {
250780,
254820,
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
250805,
250807,
250808,
},
["Jefe del aquelarre derrotado"] = {
250806,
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
277652,
277654,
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
["Poción de sanación costera"] = {
252382,
252383,
},
["Poción de maná costera"] = {
252385,
252386,
},
["Poción de rejuvenecimiento costera"] = {
252388,
252389,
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
252394,
252395,
},
["Fortificación de la Luz Abisal"] = {
250879,
},
["Bombardeo de choque vil"] = {
250880,
250887,
250888,
290546,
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
251276,
},
["Ambiente"] = {
250928,
250930,
},
["Corrupción del Dios de la Sangre"] = {
250932,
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
250960,
252400,
252401,
},
["Machaque aterrador"] = {
250961,
250962,
},
["Aluvión sobrecogedor"] = {
250963,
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
385415,
385818,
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
439021,
},
["Huellas de gato del camino púrpura"] = {
251101,
},
["Darle a loh tamboreh - Ritual"] = {
251106,
},
["Colocar bomba"] = {
251112,
251174,
251175,
},
["Esporas incrustadas"] = {
251123,
},
["Esfera glacial"] = {
251128,
},
["Escudo de rectitud"] = {
251133,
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
252397,
252398,
},
["Zambullida"] = {
251147,
304386,
304389,
318305,
},
["¡Al vuelo!"] = {
275329,
275330,
},
["Pedúnculo de espora"] = {
251153,
},
["Onda vil"] = {
251155,
},
["Mejunjes inestables"] = {
251164,
},
["Machaque descendiente"] = {
251166,
316954,
},
["Vileza crepitante"] = {
251170,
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
251216,
},
["Aparición de jefe de falla"] = {
251212,
},
["Derruir"] = {
251218,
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
252334,
252335,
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
["Asustar a pterrordáctilo"] = {
251262,
251263,
},
["Explosión de humo vil"] = {
251265,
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
251282,
},
["Ven a mí"] = {
251283,
},
["Obediencia"] = {
251284,
},
["Flecha (fallo)"] = {
251287,
},
["Tomar cobre"] = {
251289,
251297,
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
["Poción de sangre bullente"] = {
252341,
252342,
265514,
},
["Haz imperioso"] = {
251317,
251318,
},
["Forma del águila magna"] = {
251320,
},
["Fuga cáustica"] = {
251324,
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
["Golpe cuádruple"] = {
251386,
251399,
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
["Escoria de fosa"] = {
251452,
251455,
251456,
},
["Abrazo abisal"] = {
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
["Visión de transformación de druida"] = {
251471,
},
["Complete Scenario / Teleport To Deliverance Point"] = {
251472,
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
["Conversación completa actual"] = {
251560,
},
["Frío entorpecedor"] = {
251563,
},
["Equipo morado"] = {
251567,
251578,
},
["Aura de disipación"] = {
251568,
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
["Ráfaga de sombras"] = {
251585,
},
["Tromba divina"] = {
251590,
251591,
251593,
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
1267028,
1267044,
},
["Rito de vinculación"] = {
251630,
},
["Poder abrasador"] = {
254457,
},
["Darle un toque a Urok"] = {
251639,
},
["Resplandor de la Luz"] = {
251640,
251643,
252712,
252717,
},
["Abandonar hombre de mimbre"] = {
251647,
251648,
},
["Tótem de Loti"] = {
251650,
251652,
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
["Poderío de Sur'jan"] = {
251664,
},
["Insignia del Gran Ejército"] = {
251671,
},
["Furia del Gran Ejército"] = {
251673,
251926,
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
},
["Tonel de pólvora de azerita"] = {
251693,
251694,
280820,
280821,
280833,
},
["Expulsión de brea"] = {
251714,
251715,
},
["Mascota Pa'ku"] = {
251717,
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
["Bendición ancestral"] = {
251729,
},
["Orbes viles"] = {
251731,
251732,
},
["Vientos de tormento"] = {
251739,
},
["Oscuridad opresiva"] = {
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
252348,
252349,
},
["Frasco de profundidades infinitas"] = {
252351,
252352,
},
["Frasco del vasto horizonte"] = {
252354,
252355,
},
["Frasco de la resaca"] = {
252357,
252358,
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
251891,
},
["Quitina vil"] = {
251892,
},
["Pasos abrasadores"] = {
251896,
251900,
251918,
474231,
},
["Tótem avizor"] = {
251899,
},
["Lava fundida"] = {
252735,
},
["Disparar boleadora"] = {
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
},
["Runas abrasadoras"] = {
251919,
},
["Morteros ígneos"] = {
251924,
251931,
},
["Vientos de Kareth"] = {
251927,
251928,
251939,
},
["Misiones del mundo del Bosque Petrificado"] = {
251934,
},
["Oleada de llamas"] = {
410629,
427544,
427547,
},
["Mordedura vil"] = {
1282244,
},
["Voz de Pa'ku"] = {
251956,
251978,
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
["Cañón Gobernalle visual"] = {
251983,
},
["Atacar a presa"] = {
251988,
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
["Emanaciones viles"] = {
252010,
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
["Cambiar canes"] = {
252025,
252074,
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
252052,
},
["Trozo de alma de tábido"] = {
252060,
},
["Fuego purificador"] = {
1312161,
},
["Vides sagradas"] = {
252083,
252085,
252086,
},
["Asustando"] = {
252092,
},
["Flanco expuesto"] = {
252094,
},
["Hoguera caliente"] = {
252096,
},
["Efecto de Torrente del Vacío"] = {
252102,
252104,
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
["Invocar familiar vinculado al maná"] = {
252145,
},
["Sobrecargar familiar"] = {
252146,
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
["Vid energizada"] = {
252176,
252183,
},
["Corromper pedúnculo de espora"] = {
252177,
},
["Red de defensa cristalina"] = {
252184,
252186,
252187,
252188,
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
["Baliza forjada por la Luz: Fin del Triunvirato"] = {
252199,
},
["Baliza forjada por la Luz: Recoveco Krokul"] = {
252201,
},
["Baliza forjada por la Luz: Punto de Destino"] = {
252203,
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
378255,
},
["Matriz defensiva"] = {
252242,
},
["Elegir matriz"] = {
252243,
},
["Matriz ofensiva"] = {
252245,
},
["Neutral ForceReaction"] = {
252246,
},
["Suelo sísmico"] = {
252262,
257624,
375021,
376267,
378037,
},
["Parche de escarcha"] = {
282410,
341920,
341923,
},
["Orbe de nieve"] = {
252268,
},
["Olor extraño"] = {
252275,
},
["Venenos virulentos"] = {
381543,
},
["Alma volátil"] = {
252280,
},
["Familiares desatados"] = {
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
["Alto"] = {
252290,
},
["Reforjando llave del arsenal: activador"] = {
252293,
},
["Conversación: El carro se va"] = {
252294,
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
},
["Brecha de energía"] = {
252315,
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
["Poción de reabastecimiento"] = {
252337,
252339,
},
["Poción de muerte acuciante"] = {
252344,
252345,
},
["Tintura de combate renovado interminable"] = {
252361,
252362,
265476,
},
["Inoculación"] = {
252364,
433290,
},
["Piedra de alquimista de sirena"] = {
252368,
252369,
},
["Tintura de poder ínfimo interminable"] = {
252376,
252377,
},
["Piedra de alquimista impetuosa"] = {
252379,
252380,
},
["Jarabe de engaño de Demitri"] = {
252391,
252392,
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
252453,
},
["Golpe de zelote"] = {
252454,
},
["Golpe de manáfago"] = {
252461,
},
["Materialización cosmética"] = {
252464,
},
["Cuchilla de ejecutor"] = {
252465,
},
["Invocar búnker"] = {
252471,
},
["Fuerza oscura"] = {
330890,
},
["Descarga aterradora"] = {
288966,
288970,
289973,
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
},
["Infusión ácida"] = {
252501,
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
470747,
470750,
1220965,
1220966,
1233772,
},
["Activar falla exotérmica"] = {
252522,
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
["Vórtice umbrío"] = {
252539,
1259772,
1259779,
},
["Flagelo de garfa"] = {
252540,
454539,
},
["Soplahojas"] = {
252542,
},
["Luz de Absolarn"] = {
252543,
252546,
252547,
},
["Llamas de Ruvaraad"] = {
252549,
252551,
252552,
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
["Potenciación de sangre"] = {
252618,
253682,
261517,
271577,
271578,
},
["Energía inquieta"] = {
1214947,
1215040,
},
["Derribando tótem"] = {
252627,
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
1223742,
},
["Invocar rayo divino"] = {
252655,
},
["Potenciación de venerador"] = {
252658,
},
["Golpe de colmillo de veneno"] = {
252687,
},
["Montar en saurolisco"] = {
252688,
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
["Conducto del Vacío"] = {
252714,
299180,
299181,
299215,
299216,
299217,
299226,
299265,
299266,
},
["Puntos vitales"] = {
252719,
},
["6FX Fogata"] = {
252723,
},
["Carretilla de mojo"] = {
252724,
},
["Extenuar"] = {
336060,
},
["Gestos de las Sombras"] = {
252732,
257945,
},
["Guardia de honor durmiendo"] = {
252737,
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
["Asalto oscuro"] = {
252773,
},
["Domadora de fuego"] = {
252778,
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
["Jo'chenga acabado"] = {
252800,
},
["Seguir a Jo'chenga"] = {
252802,
},
["Debilitar vudú"] = {
252829,
},
["Ímpetu de la Luz"] = {
252827,
252828,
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
["Carrerilla rápida"] = {
252847,
},
["Enfoque radiante"] = {
252848,
454559,
454560,
454782,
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
["Oscuridad caótica"] = {
252888,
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
["Llamando"] = {
252924,
430982,
431653,
431656,
431658,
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
["Lanzamiento de la IA - Invocar a Thun'ka el Marchitador"] = {
253009,
},
["Profanar santuario"] = {
253010,
},
["Habilitar reacción de Alleria"] = {
253013,
},
["Ira de Gul'dan"] = {
253014,
257926,
},
["Presencia de comandante"] = {
315168,
315309,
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
["Disparo de traje de batalla al atracador vil cosmético"] = {
253060,
253062,
253066,
},
["Lanzamiento de la IA - Comunión"] = {
253063,
253766,
},
["Arco para buitres"] = {
253064,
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
["Reavivado"] = {
253101,
},
["Regresar a Dazar'alor"] = {
253104,
},
["Placas para pezuñas endurecidas con monelita"] = {
253110,
267557,
286015,
},
["Estribos endurecidos con monelita"] = {
253112,
267559,
286017,
286018,
},
["Escudo endurecido con monelita"] = {
253113,
},
["Escudo de tormentacero"] = {
253116,
253117,
},
["Descombobulador magnético"] = {
253122,
},
["Alfanje endurecido con monelita"] = {
253125,
},
["REUTILÍZAME"] = {
253129,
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
256786,
},
["Ajustador de actitud de precisión"] = {
253150,
253151,
},
["Daga de tormentacero"] = {
253156,
253157,
},
["Lanza de tormentacero"] = {
253159,
253160,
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
["Faja de tormentacero"] = {
253190,
},
["Cerrar portales"] = {
253199,
},
["Enfadar garfacielo"] = {
253204,
},
["Marcar sacerdotisa"] = {
253208,
253209,
253212,
},
["Consumir llama"] = {
253211,
444088,
},
["Aterrizaje de robot de batalla"] = {
253214,
253832,
},
["Pirodestello"] = {
253217,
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
["Destripando"] = {
253245,
},
["Invocar a Joma"] = {
253247,
},
["Bombardeo de la Legión"] = {
256327,
},
["Explosión ártica"] = {
253257,
420171,
},
["Ciclo de la Legión"] = {
253260,
},
["Fervor de la Legión"] = {
253261,
},
["Mente en expansión"] = {
253262,
},
["Bucle de retroalimentación"] = {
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
["Dar pescado"] = {
253283,
454448,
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
["Golpe relampagueante"] = {
381817,
},
["Minas de fuego"] = {
253320,
256025,
},
["Golpe de arpón visual"] = {
253319,
},
["Legado de Gorshalach"] = {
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
["Misiones de Krokuun"] = {
253368,
},
["Equipo de Eredath"] = {
253369,
},
["Misiones de Eredath"] = {
253370,
},
["Equipo forjado por la Luz"] = {
253375,
},
["Misiones de los forjados por la Luz"] = {
253376,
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
406691,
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
["Cancelar acercamiento a jefe Aggramar"] = {
253426,
},
["Muro de hierro"] = {
253428,
},
["Plegarias respondidas"] = {
253437,
391387,
394289,
},
["Crear generador de portal de caminante abisal"] = {
253439,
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
["Potenciación de manada de guerra"] = {
253507,
},
["Hexamordisco"] = {
253516,
},
["Trogg dormido"] = {
253518,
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
253559,
253560,
253561,
},
["Aura maestra de demostración de equitación"] = {
253540,
},
["Puntos de objetivos gnoll"] = {
253551,
253591,
},
["Estrella de fatalidad"] = {
253568,
},
["Invocar a Bella"] = {
253565,
253720,
},
["Llevar espora"] = {
253566,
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
["Ofrenda de Jorak"] = {
253587,
},
["Aparición de holograma"] = {
253589,
},
["Ataque inexorable"] = {
253593,
253594,
281043,
},
["Fallecimiento de Magura"] = {
253596,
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
["Limpieza de Arrojar Luz sobre el asunto"] = {
253658,
},
["Comenzar demostración"] = {
253659,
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
253727,
},
["Ataduras de tortura"] = {
253708,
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
},
["Guarda"] = {
253877,
253882,
253885,
253886,
253887,
355989,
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
["Un baile con el Vacío"] = {
253789,
},
["Fingir muerte permanente (en tierra, imposible de rastrear, inmune)"] = {
253798,
},
["Cazador del Vacío"] = {
1215372,
},
["Flujo de la sangre"] = {
253803,
},
["Abrazo de Vacío"] = {
312933,
445902,
449625,
},
["Llamada a la tormenta"] = {
253815,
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
["Toque de G'huun"] = {
253876,
262972,
},
["Elegir a Breakwater"] = {
253878,
},
["Tromba debilitadora"] = {
253890,
253891,
},
["Obsequio del mar"] = {
257306,
},
["Breakwater muere"] = {
253892,
},
["Máscara de ranishu robada"] = {
253893,
},
["Colmilargo muere"] = {
253899,
},
["Aura de bracero rebelde"] = {
253904,
},
["Activar bracero"] = {
253905,
254077,
},
["Teletransporte a la nave de Vishax"] = {
253910,
},
["Teletransporte desde la nave de Vishax"] = {
253911,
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
["Regreso a la oscuridad"] = {
253933,
253934,
},
["Baba oscura"] = {
253939,
253940,
},
["Revelar"] = {
253947,
254382,
263655,
312732,
331999,
362962,
365803,
373128,
376656,
376663,
394292,
412237,
418492,
425627,
1220772,
1255211,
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
["Ritual de mimbre"] = {
253970,
},
["Aullido terrorífico"] = {
253971,
},
["Emisor de portal inestable"] = {
253992,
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
254010,
},
["Avisar a los jugadores de Erupción abisal"] = {
253999,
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
254036,
},
["Crear hueso de diablillo"] = {
254033,
},
["Crear efigie de hueso"] = {
254037,
},
["Chirrido devastador"] = {
254044,
411309,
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
["Caja de entidades contaminadas por el Vacío"] = {
254110,
254112,
254113,
254114,
254115,
254116,
254117,
254118,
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
["Aparición de elementales"] = {
254124,
},
["Mantener invocación de Alleria"] = {
254126,
},
["Pergamino sellado"] = {
254129,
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
["Ensamblaje de la Patrona de la Vida visual"] = {
254167,
},
["Invocar a Lucille"] = {
254171,
},
["Pergamino de combustión"] = {
254184,
254726,
267321,
279534,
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
["Amenaza invisible"] = {
254214,
},
["Ejecución pospuesta cancelada"] = {
254223,
},
["Glifo del engendro de luz"] = {
254225,
},
["Retoño del Vacío"] = {
1244618,
1244619,
},
["Glifo del retoño del Vacío"] = {
254233,
},
["Glifo de Absolución oscura"] = {
254236,
},
["Favor de los titanes"] = {
254239,
},
["Decisión"] = {
254250,
},
["Invocar a Torga"] = {
254254,
},
["Grito voraz"] = {
254266,
},
["Engendrar visual"] = {
254267,
254273,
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
["Subir a vehículo - Viaje 003"] = {
254300,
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
["Barrera de muerte"] = {
254326,
},
["Colocando tótem"] = {
254328,
410781,
},
["Tótem de santificación colocado"] = {
254330,
},
["Fuego de la torre visual"] = {
254336,
},
["Siempre firme"] = {
254339,
298193,
298204,
298351,
298352,
299274,
299277,
},
["Saltar sobre Hir'eek"] = {
254343,
},
["Purga Sagrada"] = {
254345,
254349,
},
["Cancelar fase"] = {
254354,
},
["Reproducir escena: El Vindicaar dispara al muro"] = {
254355,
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
["Explosión de Ju'ngo"] = {
254367,
},
["Explosión láser"] = {
254377,
254378,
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
474107,
},
["Flor de tumba"] = {
254395,
},
["Pergamino de retorno eterno"] = {
268031,
},
["Convertirse en Torga"] = {
254401,
},
["Retorno eterno"] = {
254404,
},
["Cubo de hallazgo"] = {
254406,
},
["Crédito de círculo corruptor sublime"] = {
254407,
},
["Convertirse en bebé Torga"] = {
254408,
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
["Silbato de vuelo mejorado"] = {
254462,
},
["Brida de destrero valeroso"] = {
254465,
},
["Brida de destrero vengativo"] = {
254467,
},
["Brida de destrero vigilante"] = {
254469,
},
["Brida de destrero dorado"] = {
254475,
},
["Botín robado"] = {
254484,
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
["Devolver esfera de Luz"] = {
254504,
},
["Volver a Zo'bal"] = {
254505,
},
["Cañón enano"] = {
254516,
},
["Arena de luz trémula"] = {
254519,
},
["Territorio hostil"] = {
254536,
},
["Vindicador ascendido"] = {
254539,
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
254591,
},
["+6 en pesca"] = {
254605,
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
["Conversación: La última vez, en Eredath"] = {
254668,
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
["Invocar exiliado subyugado"] = {
254704,
},
["Matar combatiente invocado"] = {
254705,
254709,
},
["Favor del Iluminado"] = {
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
254715,
315010,
319840,
351172,
353191,
359128,
364957,
364961,
373969,
373970,
374174,
374180,
391298,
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
["Azote oscuro"] = {
254727,
254732,
260256,
},
["Murmullos del reino"] = {
254730,
},
["Vindicar"] = {
254736,
},
["Cosmetic - Yellow Crystal Cosmetic Aura"] = {
254737,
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
["Interceptor M.V.S. pasivo"] = {
254753,
},
["Crédito de mochila"] = {
254754,
},
["Crédito de diario encontrado"] = {
254755,
},
["Uuna"] = {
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
["Liberar a T'paartos"] = {
254819,
255084,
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
["Voluntad de trueno"] = {
254871,
},
["Sujetando jarra vacía"] = {
254878,
267324,
},
["Pescado fresco"] = {
384842,
384847,
384848,
385492,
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
330676,
330677,
388688,
1248434,
1248436,
},
["Comer alimento"] = {
441949,
},
["Vendedor de salchichas maldito"] = {
254930,
},
["Los espíritus te protegen"] = {
254931,
255728,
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
["Quemando efigie"] = {
255031,
255033,
255036,
},
["Herboristería de Kul Tiras"] = {
265833,
},
["Minería de Kul Tiras"] = {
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
["Desuello de Kul Tiras"] = {
265870,
},
["Piedra de hogar rápida"] = {
255067,
},
["Fabricación veloz"] = {
255069,
},
["Sello de golpe crítico"] = {
255086,
},
["Sello de celeridad"] = {
255087,
},
["Sello de maestría"] = {
255088,
},
["Sello de versatilidad"] = {
255089,
},
["Pacto de golpe crítico"] = {
255090,
},
["Pacto de celeridad"] = {
255091,
},
["Pacto de maestría"] = {
255092,
},
["Pacto de versatilidad"] = {
255093,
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
255104,
255148,
},
["Encantamiento de arma: Reducción de amenaza (REQUIERE NOMBRE)"] = {
255106,
255107,
},
["Succión"] = {
255111,
294129,
294162,
302921,
339469,
346490,
},
["Resistencia del errante"] = {
255114,
},
["Otorgando poder"] = {
255125,
},
["Naranja"] = {
291528,
466242,
},
["Torrente de elementos"] = {
255130,
255150,
267685,
},
["Lanzamiento de la IA - Montón de huesos de Zem'lan"] = {
255133,
},
["Golpes de vendaval"] = {
255142,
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
1295229,
},
["Polimorfado"] = {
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
255392,
255393,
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
258651,
269034,
274450,
280642,
283345,
284984,
285202,
292072,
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
411120,
429896,
429975,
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
282521,
},
["Invocar a Dot"] = {
255376,
},
["Dot está cerca"] = {
255377,
},
["Toque marchitador"] = {
318865,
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
255389,
},
["Propagador de peste termoacelerado"] = {
255395,
255396,
},
["Granada de desconcierto orgánico"] = {
255407,
255408,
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
},
["Vulnerabilidad Arcana"] = {
255433,
283494,
303673,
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
},
["Repositorio interdimensional de compañeros"] = {
256080,
256082,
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
256073,
256074,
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
["Gólem bueno"] = {
255527,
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
362174,
448147,
451408,
1230581,
1230592,
},
["Oro fundido"] = {
255583,
255584,
255591,
265915,
377017,
1218157,
1310759,
},
["Silbato de calavera Rastari"] = {
256090,
263018,
263597,
263598,
},
["Aparición de monóculo"] = {
255590,
},
["Temp"] = {
255596,
},
["Barricada destruida"] = {
255598,
315432,
},
["Puntos de emotexto de jefe 0 en objetivo"] = {
255600,
},
["Enredando"] = {
255608,
408553,
408779,
},
["Resonador de vitalidad"] = {
255613,
},
["Mordisco de mangosta"] = {
255616,
259387,
265888,
282222,
},
["Torrente de relámpagos"] = {
255618,
444034,
444044,
444123,
464868,
1214322,
1238691,
},
["Caldera de oro manchada de sangre"] = {
255619,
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
280383,
281100,
297466,
},
["Usar bálsamo"] = {
255633,
},
["Forja de Luz"] = {
255650,
},
["Expiación de la Luz"] = {
255652,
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
470224,
1270087,
},
["Calma sobrenatural"] = {
255670,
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
["Expulsar gusanos"] = {
255697,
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
["Brutalidad de la Legión"] = {
255742,
},
["Disipar profanación"] = {
255743,
},
["Malicia de la Legión"] = {
255744,
},
["Obligar al conductor a abandonar el vehículo"] = {
255748,
},
["Torrente gemebundo"] = {
255751,
255752,
255753,
},
["Flema de Naja"] = {
255759,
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
["Anclarme"] = {
255801,
},
["Seleccionador de sirena"] = {
255808,
},
["0"] = {
463715,
463724,
},
["Ira de fanático"] = {
255824,
},
["¡Estrujado!"] = {
255828,
255833,
},
["Diario de Rakera"] = {
255829,
},
["Darle un toque a G'huun"] = {
255850,
},
["Descuartizar a Torga"] = {
255853,
},
["Tótem anulador"] = {
255863,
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
["Aceptación de jaula de Koloa"] = {
255885,
},
["Cronista 1"] = {
255892,
},
["Garras envenenadas"] = {
450442,
},
["Eliminar cronista 1"] = {
255896,
},
["Encadenando"] = {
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
["Poder cósmico"] = {
1240158,
},
["Encantamiento de cinturón: Proyector de horror holográfico"] = {
269205,
},
["Encantamiento de cinturón: Amplificador de espacio personal"] = {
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
},
["Amplificador de espacio personal"] = {
255974,
},
["Robar abalorio"] = {
255977,
337356,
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
["Cristal de Illidan"] = {
256006,
256012,
256015,
},
["Motivador de monturas de electrochoque"] = {
256070,
256071,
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
["Engendrar loro"] = {
256056,
},
["Ignición cruzada"] = {
256057,
256078,
256079,
265161,
},
["Brebaje revitalizante"] = {
256064,
263274,
263292,
263296,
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
256107,
},
["Disparo de punta de lanza"] = {
256108,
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
["Poción de presteza espectral"] = {
256133,
},
["Poción de pureza de alma"] = {
256134,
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
},
["Disipar disfraz"] = {
256150,
256152,
256168,
},
["Reorganizador de atuendo desplegable"] = {
256154,
256155,
},
["Drekal confrontado"] = {
256157,
},
["Llevar barrica (Zandalari) en cuclillas"] = {
256160,
},
["Azerita llameante"] = {
256493,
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
256474,
263116,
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
256214,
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
256232,
256233,
},
["Tomo de la mente silenciosa"] = {
256231,
256235,
256236,
},
["Naipe de la Luna Negra de Guerra"] = {
256245,
278527,
},
["Vasija mística con inscripciones"] = {
256247,
256248,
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
},
["Bastón de intuición de diamante escarlata"] = {
256258,
256259,
},
["Visión embrujada"] = {
256274,
},
["Contrato: Almirantazgo de la Casa Valiente"] = {
256275,
},
["Contrato: Orden de Ascuas"] = {
256278,
},
["Contrato: Despertar de la Tormenta"] = {
256281,
},
["Contrato: Imperio Zandalari"] = {
256284,
},
["Contrato: Expedición de Talanji"] = {
256287,
},
["Contrato: Voldunai"] = {
256290,
},
["Contrato: Buscadores Tortolianos"] = {
256294,
},
["Contrato: Campeones de Azeroth"] = {
256297,
},
["Cálamo de pluma sanguino de Lana'thel"] = {
256301,
},
["Moler alga de ancla a granel"] = {
256308,
},
["Corte de salud"] = {
256309,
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
["Secuencia de inicio"] = {
256388,
258029,
},
["Conversación: Llegada de Zissiah"] = {
256392,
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
["Montar en tiburón"] = {
256410,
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
358278,
360521,
370297,
370299,
388501,
390106,
390107,
390108,
390109,
390110,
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
474226,
1272104,
},
["Mejora de armadura de acero"] = {
256449,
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
["Horror sangriento"] = {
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
},
["Aro de ojobúho"] = {
256511,
256516,
},
["Aro de amatista marina"] = {
256512,
256518,
},
["Aro de cuarzo real"] = {
256513,
256520,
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
1287477,
},
["Zarandeo de tiburón"] = {
256550,
256551,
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
["Hir'eek engulle el sacrificio"] = {
256562,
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
["Yelmo de esqueleto Drust"] = {
256604,
},
["Montón de huesos"] = {
256606,
256608,
256634,
256708,
256720,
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
["No ver a Jomubu"] = {
256654,
},
["Cancelar No ver a Jomubu"] = {
256655,
},
["Tótem cazador de almas"] = {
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
["Acero silbante"] = {
256709,
},
["Arsenal ardiente"] = {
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
["Barda de cuero burdo"] = {
256790,
},
["Tambores de La Vorágine"] = {
256791,
},
["Cristal de enfoque"] = {
256741,
256743,
256744,
256746,
256747,
},
["Traje de buceo de brilloescama"] = {
256792,
},
["Escafandra de brilloescama"] = {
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
["Leotardos de tempestad endurecidos"] = {
256768,
},
["Botas de brumascama"] = {
256771,
},
["Leotardos de brumascama"] = {
256774,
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
},
["Nudillos de tempestad endurecidos"] = {
256782,
256783,
},
["Montar ensamblaje"] = {
256785,
272690,
},
["Arco corvo de la costa"] = {
256787,
256788,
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
257233,
},
["Baluarte celestial"] = {
256816,
},
["Destello de iluminación"] = {
256818,
},
["Flor esmeralda"] = {
257503,
365261,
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
["Emboscada de hierro"] = {
256866,
257270,
},
["Peso pesado"] = {
256867,
273681,
381885,
},
["Astilla de hueso"] = {
256880,
266035,
},
["Refugiado agazapado"] = {
256883,
},
["Señal rúnica"] = {
354926,
354927,
354928,
357046,
},
["Comilona"] = {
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
461409,
1239678,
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
["Llamaceniza"] = {
256953,
257016,
},
["Caparazón hermético"] = {
256957,
},
["Descomposición putrefacta"] = {
258722,
258724,
258725,
258726,
},
["Tromba espinosa"] = {
256962,
256964,
256965,
265760,
265761,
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
},
["Púa astillada"] = {
257017,
257020,
265757,
265758,
},
["Inicio de la isla"] = {
257025,
},
["Prendemechas"] = {
259273,
271839,
271840,
},
["Llamada terrorífica"] = {
257032,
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
257047,
257060,
257061,
},
["Furia picoteadora"] = {
257054,
},
["Armamento"] = {
257068,
262327,
263052,
263053,
},
["Dominar al débil"] = {
257070,
},
["Invocar goliat punzante"] = {
257085,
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
},
["Guantes de mar profundo bordados"] = {
257118,
},
["Calzones de mar profundo bordados"] = {
257122,
},
["Bolsa de mar profundo"] = {
257125,
257126,
},
["Bandera de batalla: Espíritu de libertad"] = {
257131,
257132,
},
["Bandera de batalla: Defensa de falange"] = {
257134,
257135,
},
["Bandera de batalla: Formación veloz"] = {
257137,
257138,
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
257201,
257202,
},
["Disfraz de caballo sucio"] = {
257204,
257205,
},
["Cremación Sagrada"] = {
257206,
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
257269,
413139,
413140,
413143,
413147,
413149,
},
["Rugido terrorífico"] = {
257275,
},
["Susurros misteriosos"] = {
257290,
},
["Ascua de ira"] = {
257298,
257300,
},
["Metralla llameante"] = {
464392,
},
["Bomba de pólvora negra"] = {
257314,
},
["Los Dazar'ai completado"] = {
257323,
},
["Choque sangriento"] = {
257326,
},
["Guarda de almas"] = {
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
["Ciervo comiendo"] = {
257341,
},
["Golpe intrépido"] = {
257345,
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
1239350,
1239859,
},
["Sethrak - Vigilando"] = {
257441,
},
["Abrazo verde"] = {
1242514,
},
["Enganche"] = {
257452,
257459,
321768,
},
["Pterrordáctilo liberado"] = {
257456,
},
["Lanzar raspas"] = {
257457,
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
257492,
257493,
},
["Vestigio Aguacortada"] = {
257494,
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
},
["Conejo comiendo"] = {
257529,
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
},
["Azote rocoso"] = {
257549,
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
["Engendro terracundo"] = {
257595,
},
["Infusión de azerita"] = {
257596,
271698,
275807,
275808,
275813,
275814,
275817,
275818,
276102,
276104,
276105,
},
["Pterrordáctilo rescatado"] = {
257599,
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
},
["Disparos trucados"] = {
257621,
257622,
1220290,
1220309,
1220353,
1220370,
1222788,
1225925,
1225935,
},
["Médico brujo consultado"] = {
257623,
},
["Colisión terránea"] = {
257629,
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
["Jarra de grog cáustico soltada"] = {
257698,
},
["Teletransporte a Atal'Dazar"] = {
275277,
293667,
},
["Páginas de una tesis sobre los colmillos de jabalí"] = {
257706,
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
["Bajo la mesa"] = {
257735,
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
261233,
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
["Ruptura de agua"] = {
257884,
395168,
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
257904,
257905,
257906,
},
["Poner trampa"] = {
257903,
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
["Death Titan Floating in Space Visual"] = {
257967,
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
["Buscar charcos"] = {
258002,
},
["Charco sanguino"] = {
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
258010,
258011,
},
["Viaje en barcaza, invocar trol esquelético"] = {
258019,
},
["La colmena de alabilis se rompe"] = {
258023,
},
["Prueba de Doug - Resaturar aura"] = {
258028,
},
["Puntos de susurro de IA 0 en objetivo"] = {
258031,
314967,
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
["Marcar agro de anguila"] = {
258056,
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
["Mordedura hiriente"] = {
258147,
},
["Explosión de sal"] = {
271046,
},
["¡Taz'dingo!"] = {
258154,
265319,
},
["Conversación: Carro preparado"] = {
258163,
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
},
["Gorro de Marea de Hierro"] = {
258192,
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
472633,
},
["Resguardo de la cima"] = {
258225,
},
["Guante pesado"] = {
258230,
},
["Dardo de púas somnífero"] = {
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
["Tiene estandarte"] = {
258279,
},
["Invocar a la pequeña Tika"] = {
258280,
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
["Sueño de gorila al aparecer"] = {
258343,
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
},
["Viaje en barcaza, invocar tiranosaurio"] = {
258400,
},
["Tromba de sangre"] = {
258401,
258405,
323156,
},
["Aura de hombre de mimbre"] = {
258402,
},
["Serrando"] = {
258409,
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
["Conversación de introducción de prisionero"] = {
258623,
},
["Conversación de escena final de prisionero"] = {
258624,
},
["Rubelita - Bonus de experiencia +5%"] = {
258645,
},
["Liberar saurolisco"] = {
258655,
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
["Oro corrupto"] = {
258703,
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
["Lucemosca"] = {
258796,
258797,
},
["Diseño: Enfoque de Martijoya"] = {
258800,
},
["Filtro de Argus"] = {
258803,
258811,
258817,
},
["Caldera burbujeante"] = {
1285455,
1288466,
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
328899,
329613,
},
["Guadaña desgarraalmas"] = {
258838,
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
},
["Luto"] = {
258882,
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
["Bala perforadora"] = {
258901,
},
["Plataforma MAX POTENCIA"] = {
258902,
},
["Ups."] = {
258909,
},
["Invocar a la teniente Albaclara"] = {
258940,
263740,
},
["La mano de Antu'sul"] = {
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
["Catalizador de azerita"] = {
258971,
258973,
258983,
},
["Hoja cruel"] = {
258978,
},
["Encargo de misión especial"] = {
258997,
259058,
259067,
259078,
259080,
259081,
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
["Enseñar nodo de taxi: K3, Las Cumbres Tormentosas"] = {
259042,
},
["Tañido melancólico"] = {
270297,
270298,
270299,
277747,
278062,
279222,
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
["Llamada del abismo"] = {
259148,
264595,
264940,
446079,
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
["Baliza abisal despojada"] = {
259196,
},
["Manto del clamaolas despojado"] = {
259197,
},
["Todas las almas recuperadas"] = {
259199,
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
["Fetiche de Jin'Tiki"] = {
259234,
},
["Estrujando"] = {
259242,
259243,
297272,
1283802,
1287548,
},
["Visual de falla de Vacío inminente"] = {
259248,
},
["¡Ding!"] = {
259253,
},
["¡Está que arde!"] = {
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
306576,
309742,
309743,
344330,
407339,
},
["Montón de azerita"] = {
259326,
},
["Giro sangriento"] = {
259328,
},
["Torrente congelante"] = {
259352,
},
["Zona de arena"] = {
259330,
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
259360,
},
["Despertar piedras"] = {
259359,
},
["Marcar raptor peque - Descubrir cadáver del jefe"] = {
259371,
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
["Falla espacial - OCULTADOR"] = {
259407,
},
["Banquete de galera"] = {
259418,
259419,
},
["Festín generoso de capitán"] = {
259421,
},
["Kul Tiramisú"] = {
259411,
259412,
},
["Pierna almibarada"] = {
259414,
259415,
},
["Tartaletas de bayas de cuervo"] = {
259424,
259425,
},
["Pescado de ciénaga con patatas fritas"] = {
259427,
259428,
},
["Siluro a la parrilla"] = {
259430,
259431,
},
["Lomo adobado"] = {
259433,
259434,
},
["Hogaza de los loa"] = {
259436,
259437,
},
["Pastel de marinero"] = {
259439,
259440,
},
["Mon'Dazi"] = {
259442,
259443,
},
["Pargo especiado"] = {
259445,
259446,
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
["Kris de la marea"] = {
259476,
265336,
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
265163,
282214,
282216,
390382,
1253171,
},
["Despertando a peón"] = {
259505,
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
["Penetrando en las Sombras"] = {
259562,
266115,
283105,
301168,
},
["Escudo de guardián de los titanes"] = {
259570,
},
["Preparación de asedio"] = {
259585,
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
["Protección de Hezrel"] = {
259611,
},
["Libranza de sacrificio"] = {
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
264290,
270875,
274125,
},
["Rasgadura truculenta"] = {
259618,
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
["Invocar guardián - Avatar de sacrificio"] = {
259663,
},
["Contrato de sangre: Sacrificio"] = {
259665,
259666,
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
},
["Teletransporte a inicio del deslizamiento de pingüiño"] = {
259699,
},
["Restricción de zona"] = {
259704,
},
["Brutosaurio de caravana"] = {
259705,
},
["Marcar perro"] = {
259713,
},
["Esporas putrefactas"] = {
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
["Alzar rabioso"] = {
259733,
},
["Oídos taponados"] = {
259737,
},
["Garras de piedra"] = {
259739,
343159,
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
["Piedra del destino"] = {
259752,
},
["Invocar jabaespín aterrado"] = {
259757,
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
["Detonación inestable"] = {
259780,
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
259814,
259949,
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
265969,
265976,
265980,
265981,
265982,
265983,
265984,
265985,
},
["Colmillo"] = {
259855,
389112,
},
["Vaina de esporas golpeada por facultad de jefe"] = {
259862,
},
["Pollo crudo"] = {
259863,
259866,
259871,
259881,
},
["Confianza perdida"] = {
259869,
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
273270,
},
["Invocar barredor"] = {
259901,
},
["Trigger Remove Hearthbloom"] = {
259902,
},
["Pulverizador de salsa"] = {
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
["Bota de acero"] = {
259939,
},
["Descarga motriz"] = {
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
["Torrente llameante"] = {
259978,
259981,
},
["Invocaciones de grifo"] = {
259988,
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
["Rugido sedicioso"] = {
260047,
},
["Sostener hoja de palma"] = {
260050,
},
["Cascada entrópica"] = {
260051,
},
["Hoja vil"] = {
260059,
260063,
},
["Vapuleo sañoso"] = {
260067,
260266,
267108,
272237,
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
["Caballo de los Valiente 2"] = {
260176,
},
["Lanzar tinta - Eyectar jugador"] = {
260187,
},
["Configuración: Perforar"] = {
260189,
},
["Configuración: Combate"] = {
260190,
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
["Destino inevitable"] = {
260197,
},
["Llamada del loa"] = {
260203,
271985,
271987,
274920,
},
["Vacío persistente"] = {
1270371,
},
["Invocar a Brug"] = {
260219,
},
["Tácticas de guerrilla"] = {
260221,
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
["Inicio de la aventura de la bestia de mimbre"] = {
260260,
260296,
},
["Barrido del Vacío"] = {
260269,
260272,
260273,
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
},
["Tejido de almas"] = {
260302,
},
["Maestro tirador"] = {
260309,
269576,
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
["Vientopresto"] = {
260347,
},
["Invocar garrapata de sangre"] = {
260353,
260768,
},
["Singularidad anuladora"] = {
260359,
},
["Efecto de impacto de misil"] = {
260357,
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
300011,
},
["Disparo devastador"] = {
260372,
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
280769,
298725,
298732,
},
["Disparo veloz"] = {
260381,
260382,
473380,
},
["Agro de vinta"] = {
260383,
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
["Anticipar los disparos"] = {
260404,
},
["Discurso terminado"] = {
260408,
263478,
},
["Lote avinagrado"] = {
260428,
},
["Zapador goblin"] = {
260413,
},
["Pedir a los oyentes que se dispersen"] = {
260417,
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
},
["Instintos primigenios"] = {
260440,
265952,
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
["Oscuridad eruptiva"] = {
260465,
260504,
1214634,
1214638,
},
["Envío de pergaminos"] = {
260473,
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
["Pararrayos cosmético"] = {
260528,
},
["Seleccionar pararrayos"] = {
260529,
},
["Manos con olor a pescado"] = {
260537,
},
["Controlador de pararrayos"] = {
260540,
266513,
},
["Cepillo ardiente"] = {
260541,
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
1314519,
},
["Espinas de alma"] = {
260551,
260552,
260553,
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
},
["Extracto de aturdimiento mental"] = {
260616,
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
320651,
326746,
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
315807,
},
["Marca de batalla"] = {
260689,
260690,
},
["Descarga de zarzas"] = {
260697,
260701,
},
["Estado de devoraalmas"] = {
260704,
},
["Lanzando fuego líquido"] = {
274290,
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
["Marca de espíritu"] = {
260775,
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
},
["Abeja reina honoraria"] = {
260800,
},
["Depósito de hierro medio"] = {
260803,
},
["Iris de enfoque"] = {
260805,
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
["Espíritu de lobo"] = {
260878,
260881,
260882,
},
["Ala de tormenta"] = {
260880,
260908,
260989,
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
},
["Manipulación de alma"] = {
260907,
260923,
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
["Nechala"] = {
261005,
261006,
},
["Carrera en ravasaurio - Salto de emergencia"] = {
261019,
},
["Bebedor de almas"] = {
294332,
294333,
295005,
},
["¡Zan'ya ataca!"] = {
261024,
},
["Vela brillante y reluciente"] = {
261025,
261189,
},
["Remolino maravilloso"] = {
261028,
},
["Invocar bota"] = {
261030,
},
["Ráfaga fétida"] = {
261033,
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
["Destripamiento exquisito"] = {
261219,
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
["Ronroneo"] = {
261364,
},
["Arañazo de maná"] = {
261365,
},
["Pulso de análisis"] = {
261378,
},
["La mente colmena"] = {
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
["Crear larva"] = {
261422,
},
["Poción de rejuvenecimiento espiritual"] = {
261423,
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
["Desorientado."] = {
261435,
},
["Hechizo de cobertura de vudú de amor"] = {
261436,
},
["Patógeno virulento"] = {
261439,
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
261478,
261480,
},
["Desgarrabrujas"] = {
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
},
["Silencio mental"] = {
261547,
},
["Lamento de terror"] = {
261560,
261718,
1308011,
},
["Recogiendo espuma"] = {
261554,
261555,
},
["Gravibomba 3000"] = {
261623,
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
["Fuego en la letrina"] = {
261603,
},
["Espíritus acuciantes"] = {
261630,
},
["Romper jaula"] = {
261606,
},
["Cartucho detonante"] = {
261609,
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
["Colocando venda"] = {
261622,
},
["Hologramizar (púrpura, 90% alfa, sin materialización)"] = {
261627,
},
["Haz cortante"] = {
295904,
1226680,
},
["Disparo buscador"] = {
261649,
},
["Poción de escudo de piedra"] = {
261635,
},
["Alimentar pterrordáctilo"] = {
261639,
261647,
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
261672,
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
456254,
468626,
},
["Vorágine estigia"] = {
261680,
261681,
},
["Disparo de cañón de nave"] = {
261696,
},
["Fruta espinosa"] = {
261699,
},
["Aturdimiento cosmético"] = {
261700,
},
["Vórtice asfixiante"] = {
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
},
["Arena asoladora"] = {
261735,
274207,
278711,
1299241,
1310302,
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
359203,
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
354284,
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
["Punto de carga de salto"] = {
261940,
272747,
},
["Carne podrida"] = {
261942,
261945,
316281,
384953,
384961,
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
},
["Misión completada: Nos vemos"] = {
262118,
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
["Sin regeneración de maná"] = {
262173,
1226737,
},
["Romper servidor"] = {
262175,
},
["Chistera"] = {
262182,
262273,
455574,
1305997,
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
["Elemental de miel"] = {
262261,
},
["Sangre volátil"] = {
1225044,
1225046,
1226528,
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
275761,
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
1281070,
},
["Controlador de energía de quimera"] = {
262293,
},
["Tragadón de carga"] = {
262297,
},
["Teletransporte a Avanzada de los Buscadores"] = {
293678,
},
["Miasma maloliente"] = {
274409,
},
["Paroxismo pútrido"] = {
274417,
},
["Extraer pluma de raptor volador"] = {
262320,
},
["Extraer pellejo de ciervo"] = {
262321,
},
["La tormenta se desvanece"] = {
262329,
},
["Yelmo de Baine"] = {
262331,
},
["Última pregunta - Negociar la información"] = {
262344,
},
["Pulso estático"] = {
434604,
434611,
434612,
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
["Golpe de machacador"] = {
262415,
262444,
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
262436,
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
["Friebichos"] = {
262465,
},
["Búnker portátil de los Jinetes Férreos"] = {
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
},
["Armadura sagrada de Sur'jan"] = {
262496,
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
["Invocar falcón"] = {
262550,
313620,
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
["Abandonar búnker portátil de los Jinetes Férreos"] = {
262587,
},
["Floritura"] = {
262590,
262785,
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
["Atarraya"] = {
262610,
276096,
358642,
},
["Bomba de aceite"] = {
262611,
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
262678,
278540,
},
["Gran final"] = {
262695,
262853,
465167,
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
277468,
},
["Marcar duelista"] = {
262720,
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
["Ordenar movimiento del torbellino"] = {
262857,
262873,
262874,
267072,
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
275733,
275735,
},
["Pellejo maligno"] = {
262885,
},
["Cerrar el trato"] = {
262887,
262909,
275235,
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
["Acometida tóxica"] = {
262938,
262939,
},
["Toque"] = {
262948,
},
["Fase de Yazma"] = {
262950,
},
["Aturdido."] = {
262964,
265396,
280372,
347999,
},
["Barrera de sangre"] = {
262980,
269281,
322766,
323482,
},
["Conjurar relámpagos"] = {
309727,
},
["Dinamita imbuida de azerita"] = {
263796,
},
["Antorcha ardiente"] = {
262991,
262992,
},
["Torbellino de páginas"] = {
262994,
},
["Obsequio de las profundidades"] = {
262997,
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
["Llevar escudo"] = {
263076,
},
["Esclavo mental"] = {
263077,
290743,
298069,
298267,
300054,
},
["Canalizar rayo de fuego"] = {
263084,
},
["Experimentación alquímica"] = {
263086,
264309,
},
["Llevando bota"] = {
263090,
},
["Sin botas"] = {
263097,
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
268916,
297822,
297875,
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
["Abandonar El Gran Cazador"] = {
263175,
},
["Llevar piedra"] = {
263184,
263203,
282906,
298319,
409788,
},
["Aluvión de minería"] = {
263199,
263211,
},
["Lanza de roca"] = {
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
["Marcar guardián de Rhan'ka"] = {
263210,
263273,
},
["Prisión de moneda maldita"] = {
263219,
},
["Marca del Dios de la Sangre"] = {
263224,
},
["Sangre pútrida"] = {
269303,
300965,
},
["La colmena picarena se rompe"] = {
263232,
},
["Obtener recuerdo"] = {
263251,
},
["Lanzamiento de gesta de extracción de Ventormenta"] = {
263252,
342623,
},
["Acuclillarse"] = {
263272,
1235022,
},
["Pedir prestado"] = {
263282,
},
["Ráfaga de fénix"] = {
263285,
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
["Enviar evento - Rhan'ka salta fuera de su escondite"] = {
263311,
},
["Montar en águila"] = {
263312,
273183,
1258004,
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
["Enviar evento - Engendrar espíritus"] = {
263366,
},
["Regurgitación espantosa"] = {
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
263418,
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
["Reserva"] = {
263404,
},
["Crisálida gelatinosa - Obsoleta"] = {
263407,
},
["Piedra canela"] = {
263411,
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
273214,
},
["Núcleo eléctrico"] = {
263445,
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
263504,
267761,
269439,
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
["Medidas desesperadas"] = {
263601,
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
["Sangre enturbiada"] = {
263688,
265385,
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
["Invocar al maestro Ashton"] = {
263760,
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
288642,
288644,
288653,
288654,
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
315198,
},
["Erizar"] = {
263869,
},
["¡Por aquí!"] = {
263870,
265379,
},
["Argucia de dragón"] = {
263887,
},
["Paliza frenética"] = {
263889,
263893,
},
["Reteniendo"] = {
272896,
272897,
},
["Rasguño dentado"] = {
263899,
},
["Presteza serpentina"] = {
263904,
},
["Terror del Horado"] = {
263906,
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
263930,
263931,
},
["Espalda plateada"] = {
263938,
263939,
},
["Aguas vivientes"] = {
263944,
},
["Energías inestables"] = {
263956,
},
["Nudo de serpientes"] = {
1290029,
1290030,
1290031,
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
},
["Coalescencia"] = {
263980,
450529,
469101,
1257987,
},
["Oleada de veneno"] = {
263985,
263986,
1287330,
1298376,
1298377,
1298378,
1298379,
1300451,
1300452,
1300453,
1300457,
1300458,
1300459,
1309406,
1315241,
},
["Remolino elemental"] = {
270667,
},
["Escuchar mi llamada"] = {
271681,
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
417952,
417954,
418021,
418022,
1252702,
},
["Muerte acechante"] = {
264000,
},
["Zandalar Finale Scenario Launch"] = {
264009,
},
["Skeleton Freeze State"] = {
264011,
264097,
},
["Flujo de torrente"] = {
264016,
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
["Mantener invocación: O'no"] = {
264030,
},
["Enjambre trepador"] = {
264032,
},
["Montar en Winston"] = {
264036,
},
["Lanzamiento inverso de montar en Winston"] = {
264037,
},
["Retirada con señuelo sombrío"] = {
264045,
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
["Pergamino misterioso"] = {
264081,
},
["Tajo con cuerno"] = {
264084,
},
["Desatar el infierno"] = {
264090,
264275,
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
},
["Carga de ola"] = {
264102,
274260,
274261,
313169,
462234,
462235,
462236,
462237,
},
["Fetiche potenciado con fuego"] = {
264107,
264142,
},
["Hoja oscurecida"] = {
264110,
},
["Llamas de los antepasados"] = {
264113,
},
["Invocar maligno vil"] = {
474408,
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
["Descarga de bruja letal"] = {
264174,
},
["Seco"] = {
264181,
},
["Mandíbulas putrefactas"] = {
264195,
},
["Al compás"] = {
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
1278780,
},
["Ascua ardiente"] = {
377469,
377473,
377477,
377519,
377531,
},
["Empatía de nidada"] = {
264368,
},
["Client Scene Start: Korthek Floating"] = {
264370,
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
264399,
},
["Talismán espectral"] = {
264396,
},
["Succión vigorosa"] = {
264397,
},
["Embate con concha"] = {
264400,
},
["Maduración en barrica"] = {
264401,
308346,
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
264522,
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
264512,
},
["Extensión de visión nocturna ocular roja incorpórea"] = {
264524,
},
["Trampa de metralla"] = {
264525,
264527,
264529,
},
["Zarcillos reptadores"] = {
264528,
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
},
["Attack1H>CombatWound [DNT]"] = {
264554,
391582,
1262593,
},
["Golpe desgarrador"] = {
264556,
1253074,
1253161,
1253166,
1256931,
},
["Salmuera asfixiante"] = {
264703,
264714,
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
["Mareas machacadoras"] = {
1287513,
1287522,
1287552,
},
["El barco entra a la mazmorra"] = {
264659,
264678,
},
["Vendas pútridas"] = {
264660,
},
["Sed del depredador"] = {
264663,
284301,
},
["El ciclo de la vida"] = {
371832,
371871,
371877,
381745,
387228,
388973,
},
["Mandíbula fétida"] = {
264669,
},
["Client Scene Start: Korthek Fall"] = {
264674,
},
["Justicia desatada"] = {
264677,
264685,
},
["Pisotón tremendo"] = {
264686,
},
["Colmillo sanguinolento"] = {
264688,
},
["Expulsión pútrida"] = {
264693,
264697,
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
264713,
},
["Consumirlo todo"] = {
264730,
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
},
["Pergamino de guerra de intelecto"] = {
264766,
},
["Pergamino de guerra de Grito de batalla"] = {
264767,
},
["Paso de chispa"] = {
264765,
267287,
},
["Pergamino de guerra de entereza"] = {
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
["Talismán vinculador"] = {
264836,
264860,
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
["Mira de la cofa"] = {
264878,
264960,
264961,
},
["Construcción de horror de huesos"] = {
264879,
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
["Dando puñetazo"] = {
264918,
},
["Rescatado"] = {
264920,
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
265061,
266470,
267019,
},
["Mira de prontitud de monelita"] = {
264957,
264964,
264966,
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
287466,
287581,
},
["Consumir sirviente"] = {
265002,
},
["Cosecha de sangre"] = {
265015,
265016,
},
["Preparando poción"] = {
265035,
265063,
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
["Talismán de servidumbre"] = {
265062,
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
265120,
265121,
265122,
},
["Munición cubierta de escarcha"] = {
265100,
265101,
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
},
["Controlador de tiempo inestable"] = {
283914,
},
["Invocar moneda de oro"] = {
265125,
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
["Explosión invernal"] = {
265146,
},
["Espirales constrictoras"] = {
265150,
},
["Despiadada"] = {
265152,
},
["Carga sanguinaria"] = {
265165,
265166,
},
["Brebaje de Fuerte Libre cáustico"] = {
265168,
265171,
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
["Explosivos de Moxi"] = {
265204,
},
["Stormwind Burning"] = {
265207,
},
["Vuelo de Pa'ku"] = {
265210,
},
["Invocar alarmabot"] = {
265218,
265411,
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
["Tirar los huesos"] = {
265241,
},
["Tell Cleardawn to Move to Gol Osigr"] = {
265242,
},
["Teletransporte a: Valle Canto Tormenta"] = {
265247,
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
["Baba de cloaca"] = {
265271,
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
["Sombrero de pirata aterrador"] = {
265313,
},
["Wrath of Azshara Object"] = {
265329,
},
["Leyendo orden de retirada"] = {
265330,
},
["Golpe de hocico"] = {
265337,
},
["Enjambre de diablillos"] = {
434474,
434476,
434479,
},
["Entierro corrupto"] = {
265342,
},
["Añublo de sapo"] = {
265354,
},
["Invocar a k'thir"] = {
265355,
},
["Purificar las Catacumbas Putrefactas"] = {
265356,
},
["Engaño turbio"] = {
265402,
265437,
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
},
["Vientos de invierno"] = {
265383,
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
279968,
279972,
279974,
1259785,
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
265413,
},
["Cortadora de fatalidad Puño Negro"] = {
265414,
},
["Naga de caza"] = {
265417,
265564,
268597,
273574,
},
["Hoja funesta de Shahram"] = {
265419,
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
["Invocar vehículo final"] = {
265479,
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
["Comer basura"] = {
265509,
},
["Administrando antídoto"] = {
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
},
["Forma de raptor"] = {
283966,
},
["Forma de cuernoatroz"] = {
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
},
["Tromba de Vorrik"] = {
265551,
},
["Summon Hatchling Questgiver"] = {
265565,
},
["Revelar pasado"] = {
265576,
},
["Sentándose"] = {
265579,
268930,
268934,
},
["Tromba de burbujas"] = {
445412,
},
["Garras oprimentes"] = {
265583,
},
["Piel de camaleón"] = {
265585,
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
["Poza asfixiante"] = {
265621,
265634,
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
["Interacción con cofre de Maokka"] = {
265643,
},
["Contraseña"] = {
265652,
265756,
},
["Drenar objetivo"] = {
265653,
},
["Suspiro de negación"] = {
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
265682,
325836,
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
267276,
298757,
298758,
298759,
299678,
299679,
299680,
300062,
300063,
300064,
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
265744,
},
["Montura de Vorrik"] = {
265732,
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
267172,
279516,
279517,
280324,
280325,
288289,
},
["Orbe reclamado"] = {
265755,
},
["Escupir oro"] = {
1306736,
},
["Drenaje de goliat"] = {
265777,
265778,
265779,
},
["Corretear"] = {
265780,
},
["Presencia de azerita"] = {
265782,
288187,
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
["Acumular carga"] = {
265912,
},
["Llamada de Lucre"] = {
265923,
},
["Plantando estandarte"] = {
265924,
},
["Estandarte vulpera"] = {
265929,
},
["Farol cubierto"] = {
265934,
},
["Ofrecer pescado"] = {
265936,
},
["Chasis reforzado de monelita"] = {
265938,
265939,
},
["Denticulado"] = {
265948,
},
["Dientes de demosaurio serrados"] = {
265950,
},
["Toque de oro"] = {
265953,
},
["Ping Roarke on Quest Accept"] = {
265955,
},
["Lanzando antorcha"] = {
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
1290378,
1291597,
1291618,
1309413,
1309426,
1309488,
1309491,
},
["Núcleo de energía"] = {
265989,
313104,
313106,
313107,
},
["Engendrar cresas"] = {
265997,
266003,
278437,
278438,
},
["Cavando..."] = {
266014,
1237884,
},
["Fuente"] = {
266017,
428001,
},
["Chispa caótica"] = {
266022,
},
["Explosión de baba"] = {
266023,
},
["Olor asqueroso"] = {
266033,
},
["Erupción de cloaca"] = {
266043,
},
["Llanto de tortuga"] = {
266052,
},
["Decaying Corpse Visual"] = {
266057,
266084,
},
["Charged Bolt Protection Aura"] = {
266060,
},
["Imagen enigmática"] = {
266073,
},
["Colocar pez"] = {
266075,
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
272829,
},
["Misiles de fuego cruzado"] = {
266182,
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
["Energizamiento periódico"] = {
266255,
415092,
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
["Alma mermada"] = {
266316,
},
["Toquemuerte"] = {
266453,
},
["Throwing Flames"] = {
266455,
},
["Absorción de azerita"] = {
266461,
267655,
284977,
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
266478,
266482,
266485,
266489,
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
["Esencia de la tormenta"] = {
266491,
},
["Salida aplastante"] = {
266495,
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
["Ataque coordinado"] = {
266779,
360969,
361735,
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
["Montura subadulta"] = {
266922,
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
279955,
},
["¡Encontrado!"] = {
266938,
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
["Tormenta imbuida"] = {
266980,
278583,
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
["Sables sombríos"] = {
270565,
},
["Añublo de G'huun"] = {
267080,
267103,
},
["Mover a Arena"] = {
267082,
},
["Confianza"] = {
267086,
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
["Tiburón muerto"] = {
267174,
},
["Reacción de cría tortoliana"] = {
267175,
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
["Venda de lino espuma de marea"] = {
267201,
},
["Venda de mar profundo"] = {
267202,
},
["Bombarderos de azote de bilis"] = {
267211,
267212,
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
["Sostener botín"] = {
267263,
},
["Soltar botín"] = {
267265,
},
["Kua'fon"] = {
301841,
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
["Obstáculo de tablón"] = {
267307,
},
["Poderío del Vacío"] = {
267312,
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
["Dados molones de Sweete"] = {
267337,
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
267425,
267442,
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
267379,
438980,
438997,
439003,
439005,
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
["Ride Battle Krolusk - Player (Reverse Cast)"] = {
267451,
},
["Electrocución letal"] = {
267463,
},
["Chispas sueltas"] = {
267473,
267493,
268598,
271297,
273233,
273235,
273240,
274564,
274568,
281428,
},
["La X marca el lugar"] = {
267481,
333403,
},
["Explosión de hidromiel"] = {
267507,
},
["Dirigiendo"] = {
267497,
324798,
324800,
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
["Remolino de hojas"] = {
267531,
272377,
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
},
["Éxito de logro"] = {
267613,
270325,
},
["Rama potenciadora"] = {
267614,
},
["Teletransporte a: Silithus"] = {
269799,
453374,
},
["Destruir puerta de supresión"] = {
267624,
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
452096,
452100,
},
["Introducción de Nazmir realizada"] = {
267635,
},
["Ritual de tormenta"] = {
267644,
},
["Visión de portal enigmático"] = {
267638,
},
["Misiles de órgano"] = {
267643,
267646,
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
["Carga de Madriloma"] = {
267668,
267670,
},
["Cosmetic Missile Transform"] = {
267669,
},
["Vientos de guerra"] = {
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
270673,
270674,
283311,
},
["Fin de conversación de persecución"] = {
267689,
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
["Forcejeo"] = {
267764,
},
["Teach Taxi Node: Ferry - Eastpoint Station"] = {
267765,
},
["Brackish Void Base Cosmetic"] = {
267766,
},
["Provisiones de hierro"] = {
267773,
282551,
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
["Red de defensa"] = {
267810,
267831,
267832,
267833,
279687,
279692,
1270741,
},
["Huésped sangriento"] = {
268099,
268103,
},
["Ocupante de la 1.ª sala"] = {
267814,
},
["Intención oscura"] = {
268074,
269507,
},
["Ocupante de la 2.ª sala"] = {
267817,
},
["Viento cortante"] = {
275880,
},
["Ocupante de la 3.ª sala"] = {
267819,
},
["Canto de Nahjeen"] = {
267822,
},
["Herida de azerita"] = {
285629,
},
["Botella de Zauljin"] = {
267828,
},
["Establecer mapa de piedra angular: Arboleda Corazón Oscuro"] = {
1237297,
},
["Derribo de cueva"] = {
267837,
},
["Marcar como malo"] = {
267843,
1316988,
},
["Casco recuperado"] = {
267876,
},
["En camino"] = {
292113,
292580,
},
["Vinculaheridas"] = {
270677,
},
["Alivio concentrado"] = {
272258,
},
["Salvador"] = {
270679,
},
["Escalofrío vigorizante"] = {
272275,
},
["Recuperación efímera"] = {
272570,
272572,
289362,
},
["Resguardo de presteza"] = {
267902,
},
["Presagios benditos"] = {
271818,
},
["Crecimiento sinérgico"] = {
272087,
},
["Bendición de Proaférrea"] = {
267901,
},
["Resguardo de refuerzo"] = {
267903,
},
["Corazón de Azeroth"] = {
271170,
271184,
271378,
275824,
275825,
275828,
277282,
277286,
277336,
277384,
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
302869,
305260,
305270,
311981,
471443,
1264161,
1264163,
},
["Guardián eterno"] = {
269351,
269361,
},
["Pergamino de cuerospalda"] = {
267925,
},
["Bastón"] = {
267928,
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
["Esencia entrelazada"] = {
267979,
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
["Provisiones de hierro - Se pueden recoger"] = {
268026,
282550,
},
["Abandonar a Krag'wa el Terrible"] = {
268032,
},
["Almas ardientes"] = {
268045,
268047,
},
["Teletransporte a Nazmir"] = {
268064,
274186,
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
269051,
279200,
},
["Error - Demasiado hierro"] = {
268096,
},
["Error - No hay hierro que recoger"] = {
268101,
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
["Atracador del Vacío"] = {
268175,
},
["Ritual de viento"] = {
268195,
274440,
297981,
298006,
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
268369,
268371,
},
["Cadena Pétrea"] = {
268215,
},
["Ride Vehicle"] = {
268221,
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
["Murciélago mensajero Nazmani"] = {
268235,
268410,
},
["Tormenta quiebrabarcos"] = {
268236,
},
["Grito silenciador"] = {
268240,
},
["Contramaestre Jamboya"] = {
268241,
},
["Haz defensivo de Uldir"] = {
268245,
269827,
274921,
275228,
275441,
277717,
277742,
277961,
277973,
280436,
281412,
281642,
281644,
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
431130,
1248019,
},
["Invocar engendro de G'huun"] = {
268262,
268266,
268268,
271813,
},
["Machaque profundo"] = {
268279,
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
},
["Apariencia cambiante"] = {
268312,
274305,
},
["Devoración de raptor"] = {
268313,
},
["Vuelo de los abejorros"] = {
268330,
268331,
268333,
268334,
},
["Retirada ágil"] = {
269036,
272418,
},
["Cinta"] = {
268349,
},
["Furia del mar"] = {
268350,
},
["¿Volar?"] = {
268372,
},
["Volar es difícil"] = {
268374,
},
["Abandonar misión: Flynn del encierro"] = {
268384,
},
["Restos contagiosos"] = {
268385,
},
["Activar extractor"] = {
268389,
285835,
285853,
},
["Ataque mental"] = {
296537,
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
["Prevención de prueba de alcance"] = {
268442,
},
["Salva terrorífica"] = {
268928,
268933,
268944,
273557,
273558,
273660,
273661,
273662,
273663,
279568,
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
["Piqueta"] = {
268499,
277865,
},
["Veneno de víbora"] = {
268501,
268552,
},
["Campanillas de vendaval"] = {
268518,
},
["Regatear poder"] = {
268519,
},
["Reliquia de los Creadores"] = {
268520,
},
["Intimidador trol"] = {
268521,
},
["Alguita de primalista"] = {
268522,
},
["Barrera de sonido"] = {
268532,
314323,
314332,
314384,
},
["Que no te falte de nada"] = {
268534,
},
["Lo mejor"] = {
268536,
},
["Exposición"] = {
268547,
},
["Tarro de miel luminoso"] = {
268558,
},
["Cuentas rituales de Rikal"] = {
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
},
["Catalizador goblin"] = {
268607,
},
["Manipulador de potencia"] = {
268609,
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
},
["Muy herido"] = {
268618,
},
["Frenesí de diemetradón"] = {
268619,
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
["Activar Soltar bomba"] = {
268711,
},
["Bolsa de bombas"] = {
268712,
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
["Torrente giratorio"] = {
268779,
},
["Saltar de la nave"] = {
268770,
},
["Artillería inestable"] = {
268963,
268976,
268986,
268995,
},
["Armadura de batalla Amani"] = {
268776,
},
["Expulsar al capitán de la nave"] = {
268784,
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
},
["Mutación inestable"] = {
409876,
},
["Dando una patada"] = {
268812,
1242533,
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
["Recogiendo leche"] = {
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
268854,
268855,
268856,
268878,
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
},
["Botón activador"] = {
268867,
340508,
362860,
},
["Puente"] = {
268876,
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
268895,
},
["Paquete de Marie recogido"] = {
268889,
},
["Navegación maestra"] = {
268898,
268899,
268900,
268902,
},
["Navegación mortal"] = {
268904,
268905,
268906,
268908,
},
["Navegación incondicional"] = {
268910,
268911,
268912,
268914,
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
392087,
392088,
435455,
435461,
435511,
435512,
435731,
435733,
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
268982,
},
["Red de mar profundo enganchada"] = {
268983,
},
["Zarpa terrestre"] = {
268967,
268974,
},
["Tótem Cosechaalmas periódico"] = {
268977,
269074,
},
["Tótem Cosechaalmas"] = {
269060,
269084,
},
["Secuencia de cañón"] = {
268981,
286326,
286387,
},
["Entrada del Campamento Última Brisa"] = {
268992,
},
["Esqueletos se unen a vulpera"] = {
268997,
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
269094,
269095,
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
273710,
273715,
441960,
441990,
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
269064,
},
["Pergamino de desbloqueo"] = {
269063,
269065,
},
["Cólera de Vig'Goth"] = {
269073,
277528,
277529,
277534,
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
["Encantamiento de cinturón: Escudo de plasma en miniatura"] = {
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
},
["Alimentar a Rakataka"] = {
269219,
269223,
},
["Invocar a Gallywix"] = {
269224,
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
269314,
},
["Caballo"] = {
269316,
},
["Invocar a lobo de montar"] = {
269317,
},
["Recubrimiento de petróleo"] = {
346523,
},
["Recolectando madera"] = {
269331,
},
["Invocar antárbol"] = {
269333,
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
["Devorar festín"] = {
269367,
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
["Llevando festín"] = {
269398,
},
["Colocar festín"] = {
269400,
},
["Silbido de vapor"] = {
269417,
},
["Guanteletes de placas de Combatiente honorable"] = {
269421,
},
["Botas de placas de Combatiente honorable"] = {
269424,
},
["Espiral de vacío"] = {
269427,
},
["Incendiario"] = {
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
},
["Corcovo de grifo"] = {
269445,
},
["Guardarrenes de placas de Combatiente honorable"] = {
269448,
},
["Guardabrazos de placas de Combatiente honorable"] = {
269451,
},
["Escudo de Combatiente honorable"] = {
269458,
},
["Alfanje de Combatiente honorable"] = {
269464,
},
["Golpeacubiertas de Combatiente honorable"] = {
269470,
},
["Faca de Combatiente honorable"] = {
269476,
},
["Arma de asta de Combatiente honorable"] = {
269479,
},
["Atraparrevoloteadoras"] = {
269482,
277376,
277402,
277433,
278562,
},
["Hogar"] = {
269483,
},
["Encabritar"] = {
269491,
},
["Tirar de las riendas"] = {
269492,
368621,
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
},
["Guanteletes de cuero de Combatiente honorable"] = {
269519,
},
["Leotardos de cuero de Combatiente honorable"] = {
269522,
},
["Guardarrenes de cuero de Combatiente honorable"] = {
269525,
},
["Guardabrazos de cuero de Combatiente honorable"] = {
269528,
},
["Botines de malla de Combatiente honorable"] = {
269531,
},
["Guanteletes de malla de Combatiente honorable"] = {
269534,
},
["Leotardos de malla de Combatiente honorable"] = {
269537,
},
["Guardarrenes de malla de Combatiente honorable"] = {
269540,
},
["Guardabrazos de malla de Combatiente honorable"] = {
269543,
},
["Arco de Combatiente honorable"] = {
269552,
},
["Tormento de los tormentos"] = {
269555,
},
["Hilo de hechizo ligero"] = {
279184,
},
["Hilo de hechizo discreto"] = {
269559,
279183,
},
["Ataduras del destino"] = {
269561,
270649,
270650,
},
["Teletransporte a Gorak Tul"] = {
269562,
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
269594,
270647,
},
["Capa de satén de Combatiente honorable"] = {
269596,
},
["Botas de satén de Combatiente honorable"] = {
269599,
},
["Mitones de satén de Combatiente honorable"] = {
269602,
},
["Pantalones de satén de Combatiente honorable"] = {
269605,
},
["Cinturón de satén de Combatiente honorable"] = {
269608,
},
["Brazales de satén de Combatiente honorable"] = {
269611,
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
272736,
274734,
281441,
281451,
281458,
283211,
283362,
283384,
298207,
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
270539,
},
["Alerta de petróleo"] = {
269699,
},
["Tormenta de piedras"] = {
269706,
},
["Polvo \"mágico\""] = {
269708,
},
["Sótano del santuario"] = {
269714,
},
["Cetro hechicero de Combatiente honorable"] = {
269715,
},
["Descombobulador de Combatiente honorable"] = {
269724,
},
["Destructor de tormentacero de Combatiente honorable"] = {
269727,
},
["Teletransporte a Drustvar"] = {
269730,
},
["Bastón intuitivo de Combatiente honorable"] = {
269734,
},
["Depredador alfa"] = {
269737,
1277025,
},
["Vasija con grabados de Combatiente honorable"] = {
269740,
},
["Limpiando"] = {
269743,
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
["Subidón de kaja'mita"] = {
269783,
},
["Ola de sangre"] = {
274040,
274050,
1225117,
1225146,
1225156,
1226527,
},
["Mirada perforaalmas"] = {
269797,
},
["Sin tiempo de reutilización de Fuego salvaje"] = {
269802,
},
["Corrupción explosiva"] = {
269805,
275756,
275759,
275781,
277082,
},
["Infección fúngica"] = {
269806,
269809,
269830,
},
["Cola para ir a Lordaeron"] = {
269807,
},
["Vómito periódico"] = {
269819,
},
["Teletransporte a: Thalyssra"] = {
269829,
276290,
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
["Golpe sobrecogedor"] = {
269882,
274511,
},
["Desatar el poder de Zem'lan"] = {
269883,
},
["Maldad residual"] = {
269885,
},
["Tiempo de ebullición"] = {
269887,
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
["Raíces nutritivas"] = {
269902,
},
["Uno con el mar"] = {
269904,
271584,
},
["Brote fúngico"] = {
287545,
287546,
287549,
317502,
320156,
320254,
415297,
415368,
415369,
1222473,
},
["Champiñón putrefacto"] = {
269909,
269913,
},
["Bebiendo leche caliente"] = {
269920,
270466,
},
["Defensa vigilante"] = {
269928,
1257546,
},
["Caos de MADRE"] = {
269929,
280982,
},
["Llamatroz"] = {
269940,
},
["Pescado en un palo"] = {
269944,
},
["Foso de desesperación"] = {
269965,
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
["Tromba defensiva"] = {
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
270018,
},
["Inhibidores soltados"] = {
270016,
},
["Golpe iracundo"] = {
270017,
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
345063,
345937,
347166,
347260,
347263,
347599,
385988,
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
["Revés pesado"] = {
270132,
271448,
277295,
},
["Carga sobrecogedora"] = {
270137,
},
["Buen ojo"] = {
270143,
},
["Pilar de alma"] = {
270158,
270159,
},
["Invocar mero voraz"] = {
270172,
},
["Canto de Sirena: Reproducir escena"] = {
270175,
280060,
},
["Teletransporte de Magni"] = {
270180,
},
["Cien golpes"] = {
270190,
270191,
},
["Tótem de burbujas"] = {
297902,
},
["Ataduras elementales"] = {
297713,
},
["Micromochila cohete GG-118"] = {
270198,
296420,
296426,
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
375603,
1235621,
},
["Comunicación de Magni"] = {
270230,
},
["Resguardo vil"] = {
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
1247282,
},
["Witch Ground FX"] = {
270291,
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
270327,
271015,
},
["Comeserpientes"] = {
270324,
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
["Golpe distanciador"] = {
270358,
270359,
},
["Taladro oscilante"] = {
270364,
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
297227,
297259,
},
["Summon Ai'twen, Reset (MDE)"] = {
270391,
},
["Play RTC: SSC"] = {
270393,
},
["Efecto visual de carro de prisioneros"] = {
270396,
},
["Aguas espirituales"] = {
297903,
},
["Raíces desatadas"] = {
297595,
},
["Witch FX"] = {
270401,
},
["Granada de fuego"] = {
270418,
},
["Defensa del templo iniciada"] = {
270420,
},
["Mezcla nutritiva"] = {
270442,
277288,
},
["Corrupción creciente"] = {
270447,
},
["Golpe de inquisidora"] = {
270448,
},
["Omnicanal de bruja"] = {
270452,
},
["Estocada desgarradora"] = {
270458,
},
["Erupción pétrea"] = {
273772,
273773,
377394,
387045,
},
["Fuerza sísmica"] = {
375015,
378053,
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
["Beso gélido - Interruptor"] = {
270512,
},
["Agitación sísmica"] = {
270514,
334338,
334498,
337595,
342569,
},
["Tromba de azerita"] = {
456896,
456897,
456977,
},
["Inicio de misión"] = {
270517,
279267,
280217,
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
["Aparición de tentáculo"] = {
308349,
316347,
316348,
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
280712,
280713,
},
["Tiempo de defensa restante"] = {
270587,
},
["Rompecascos"] = {
270590,
},
["Hojas espinosas"] = {
270594,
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
["Animación de Toki de Lanzamiento de mina"] = {
270612,
},
["El Despertar de la Tormenta"] = {
270616,
},
["Abrazo aplastante"] = {
270623,
270624,
270626,
280485,
292563,
292566,
292570,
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
270645,
270646,
},
["Aporreo Arcano"] = {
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
["Chafarote venenoso"] = {
270698,
271329,
},
["Horror invocado"] = {
270700,
},
["Torbellino espiritual"] = {
270718,
},
["Ola congelada"] = {
288504,
},
["Ejército de almas esclavas"] = {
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
275287,
280214,
},
["Artículos de campamento"] = {
270727,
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
366419,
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
["Punzador enjoyado"] = {
270866,
},
["Veneno persistente"] = {
270869,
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
},
["Embestida feroz"] = {
270878,
279136,
},
["Camorrista Dientenegro"] = {
270881,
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
},
["Bestia de guerra kodo"] = {
270983,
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
271018,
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
["Furia de lince"] = {
271036,
271043,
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
["Cerca del arma"] = {
271069,
},
["Caracola de susurros oscuros"] = {
271071,
},
["Herida con sal"] = {
271077,
},
["Tubos de escape de llamas"] = {
271078,
277587,
277594,
277598,
},
["Fuente de purificación"] = {
271094,
},
["Ojo reluciente de Rezan"] = {
271102,
271103,
},
["Ojo de carnicero"] = {
271105,
},
["Escoltando a Bellaco"] = {
271157,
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
360092,
360450,
360451,
364906,
366087,
},
["Salto devastador"] = {
271175,
271178,
313733,
313734,
333739,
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
277769,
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
271519,
271636,
271714,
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
},
["Escudo de hogar"] = {
271370,
292182,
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
},
["Echando pólvora"] = {
271399,
},
["Chaparrón torrencial"] = {
271410,
271416,
},
["Crear cajón neutral en el suelo"] = {
271429,
},
["Piedra de hogar adelantada"] = {
271431,
},
["Desarmando"] = {
271434,
272937,
},
["Golpe de pala"] = {
271442,
273604,
450781,
},
["Colisión descendiente"] = {
271449,
277294,
},
["Colocar marcador de ofrenda"] = {
271463,
},
["Disparar cañón de mano"] = {
271766,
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
["Caparazón cristalino"] = {
271537,
271538,
271539,
},
["Escudo incapacitador"] = {
271542,
271543,
271544,
},
["Máscara de gas resistente al añublo"] = {
271541,
},
["Remanso centelleante"] = {
271559,
},
["Lamentación"] = {
356671,
356674,
356675,
},
["Líquido de embalsamar"] = {
271563,
1306083,
},
["Salpicadura de fluido"] = {
271566,
},
["Actualizar interacciones - Objetivo actual"] = {
271573,
},
["Caparazón salvaje"] = {
271574,
271575,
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
["Efectos visuales de tentáculo de ojo de Shul-Nagruth"] = {
271639,
},
["Dummy Aura: Medium Fire Low Slow"] = {
271642,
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
["Pesca de Kul Tiras"] = {
271675,
271719,
},
["Pesca Zandalari"] = {
271677,
271720,
},
["Dummy Aura: Smoldering Fire"] = {
271680,
},
["Doblón de navegante"] = {
271688,
},
["Tiburón"] = {
271697,
},
["Fallo - Retomar posición"] = {
271699,
},
["Montar en caballo de madera"] = {
271704,
},
["Tieing a Prisoner Cosmetic"] = {
271706,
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
["Cajón"] = {
271767,
271773,
},
["Barra de energía de Rabieta"] = {
271771,
},
["Machaque de azerita"] = {
271779,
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
["Cuchillos deslumbrantes"] = {
271806,
},
["Organizar tablero de juego"] = {
271807,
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
1217551,
},
["Liberar a la bestia"] = {
271883,
},
["Barrido lateral"] = {
271886,
},
["Tromba abisal"] = {
271888,
},
["Energía estática sanguina"] = {
271890,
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
["Teletransporte: Thros"] = {
271921,
1285987,
},
["Cañón de azerita"] = {
273378,
277750,
282689,
284398,
284576,
286917,
304191,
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
["Charco de oscuridad"] = {
272024,
273360,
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
},
["Gafas entrelazadas AZ3-R1-T4"] = {
272059,
},
["Lentes bifocales biónicas AZ3-R1-T4"] = {
272062,
},
["Óptica ortogonal AZ3-R1-T4"] = {
272065,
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
["Fauces de las profundidades"] = {
272243,
},
["Naufragar"] = {
272245,
},
["Colmillos giratorios"] = {
272249,
},
["Agitar tierra"] = {
272250,
272255,
},
["Rencor de los enanos"] = {
272259,
},
["Furia de la matriarca de guerra"] = {
272266,
},
["Pellejo de tempestad endurecido"] = {
272278,
},
["Salir del Cañón"] = {
272286,
},
["Recuerdo indeseado"] = {
272287,
272371,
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
["Sello de destino implacable"] = {
272311,
272314,
},
["Ira de Zul"] = {
272313,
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
["Cancelar transporte"] = {
272334,
},
["Memoria fracturada"] = {
272339,
},
["Post Boss 3 Convo"] = {
272340,
},
["Descargar azerita"] = {
272349,
},
["Puños de rompedor de asedio"] = {
272353,
},
["Rebosante de poder"] = {
272360,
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
304913,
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
["Invocar a personajes con misión"] = {
272448,
},
["Hojas conductivas"] = {
272452,
272453,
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
["Llamada del colmillo"] = {
272473,
272474,
},
["Arremetida enraizada"] = {
272486,
272489,
272490,
},
["Invocar ánima de bruja"] = {
272494,
272500,
},
["Despejando barricada"] = {
272499,
},
["Trinchando"] = {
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
["Combustible volátil"] = {
272568,
273199,
444355,
},
["Comer carnaza"] = {
272569,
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
277735,
},
["Mordisco de acero"] = {
272585,
},
["Abandon Q:51696"] = {
272597,
273127,
273128,
},
["Mirada enloquecedora"] = {
272635,
272653,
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
["NOT USED"] = {
272714,
276706,
327890,
327892,
327894,
330020,
330061,
330074,
333908,
339972,
340112,
438768,
460616,
},
["Montar crolusco"] = {
272715,
},
["Fauces serradas"] = {
272726,
},
["Ciudadela helada"] = {
272719,
272721,
272723,
},
["Llegada al Sagrario de Vorrik"] = {
272727,
},
["Fatalidad purulenta"] = {
272739,
272741,
},
["Racimo de fuego salvaje"] = {
272743,
272744,
272760,
336896,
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
["Rallying Call"] = {
272774,
},
["Tótem del sol"] = {
272779,
272784,
},
["Bendición del sol"] = {
272785,
},
["Brebaje hirviente"] = {
272797,
},
["Invocar a rapiñadores"] = {
272800,
272803,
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
["Pisotón ensordecedor"] = {
272825,
279006,
339415,
383613,
},
["Golpe de loa"] = {
272826,
},
["Baba viscosa"] = {
272828,
},
["Pisotear a los débiles"] = {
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
["Liberando minero"] = {
272855,
},
["Montar en vehículo"] = {
275076,
275201,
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
283851,
283852,
283853,
283854,
284609,
285832,
288633,
289080,
289085,
289086,
289087,
290169,
291544,
294743,
295571,
296747,
297724,
304227,
307344,
317119,
317591,
319571,
320832,
330992,
332636,
338482,
340663,
342518,
345273,
355241,
355869,
356880,
364984,
381248,
415801,
417472,
419579,
421644,
426813,
427336,
427345,
427350,
427426,
427526,
427528,
430116,
430213,
431395,
432589,
434061,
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
1215239,
1225956,
1237719,
1243087,
1252122,
1256030,
1271207,
1282528,
1285748,
1285900,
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
["Buena estrella"] = {
272872,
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
272892,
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
273666,
273668,
273678,
},
["Llamas de prontitud"] = {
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
272956,
272957,
},
["Hielo compacto"] = {
272969,
272970,
},
["Baluarte de la Luz"] = {
272977,
},
["Relámpago volcánico"] = {
272980,
272981,
},
["Trampa burbujeante"] = {
354625,
},
["Disfrutar del dolor"] = {
272985,
272986,
343011,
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
273018,
400975,
},
["Creación de portal"] = {
272991,
},
["Primera mano"] = {
273005,
273006,
},
["Pared de runas mogu"] = {
273020,
},
["Azerita"] = {
273023,
273459,
273460,
},
["Aliento de mártir"] = {
273032,
273034,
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
274411,
},
["Tótem de Hundimiento"] = {
273118,
},
["Hundimiento"] = {
273125,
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
["Furia de Rezan"] = {
273153,
273792,
273794,
281834,
429229,
429233,
},
["Orden de Rezan"] = {
273154,
},
["Libre"] = {
273161,
},
["Salto bendito"] = {
273164,
273170,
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
["Sound Spell Template"] = {
273200,
},
["Wave Wall Creation"] = {
273202,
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
273232,
343311,
343312,
},
["Armadura infernal"] = {
273237,
273238,
320331,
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
273358,
},
["Analizando"] = {
273257,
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
273263,
273264,
},
["Vainas volátiles"] = {
273271,
273285,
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
["Veneno latente"] = {
273284,
273286,
},
["Acercar"] = {
273287,
370276,
},
["Pulso vibrante"] = {
273288,
},
["Técnica del amanecer"] = {
273292,
273298,
273299,
275673,
},
["Abandonar Por el camino de los loa"] = {
273303,
},
["Bienestar y congoja"] = {
390786,
},
["Tormenta cerebral"] = {
273327,
273330,
288460,
},
["Nieblas desbordantes"] = {
273334,
273348,
388511,
388512,
388513,
},
["Precalentar"] = {
273332,
273333,
},
["No Siege Tower Target"] = {
273336,
},
["Ferocidad indómita"] = {
273339,
},
["Ferocidad desatada"] = {
273340,
},
["Remove ImmunePC"] = {
273342,
},
["Instintos maestros"] = {
273349,
},
["Alcance del invierno"] = {
273347,
},
["Activar ojo izquierdo"] = {
273351,
},
["Activar ojo derecho"] = {
273352,
},
["Restauración coordinada"] = {
273353,
},
["Intercepción Arcana"] = {
273356,
},
["Poder de la luna"] = {
273389,
273390,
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
["Teletransporte a Canto Tormenta, Punto Vigía del Mar"] = {
273408,
279495,
279579,
},
["Venganza de la noche"] = {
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
273454,
273455,
382953,
},
["Invocar canoa"] = {
273458,
},
["Golpes abrumadores"] = {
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
339371,
383344,
},
["Encogimiento aleatorio"] = {
273474,
},
["Poder del viento"] = {
273484,
273535,
},
["Activar esencia del Vacío"] = {
273494,
},
["Ola de obliteración"] = {
273675,
},
["Esporas refrescantes"] = {
273498,
273500,
},
["Montar en elemental"] = {
273518,
273519,
},
["Muerte inevitable"] = {
273522,
334319,
363466,
364452,
364453,
},
["Llamarada umbría"] = {
273524,
405798,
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
["Invocar cría de cobra guardiana"] = {
273600,
},
["Cavahuesos"] = {
273605,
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
},
["Vínculo parasitario"] = {
273667,
},
["Invocar tragadón"] = {
273670,
273687,
274791,
},
["Intriga meticulosa"] = {
273684,
273685,
273703,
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
287200,
292017,
307320,
},
["Regando"] = {
273700,
274500,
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
["Fuente de Vacío"] = {
273780,
277591,
},
["Absorción del Vacío"] = {
273783,
273786,
273788,
},
["Talla de Maokka"] = {
273798,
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
["Nathanos está cerca"] = {
273824,
},
["Secretos de las profundidades"] = {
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
273835,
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
["Barrido de zarza"] = {
273900,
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
["El otro lado"] = {
273917,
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
["Salva del Vacío"] = {
1230903,
1242171,
},
["Tolerancia a la alquimia"] = {
273956,
},
["Salpicadura sangrienta"] = {
273958,
273961,
277089,
277090,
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
273992,
},
["Me voy a pescar"] = {
273993,
},
["Aura de cristal"] = {
273998,
284731,
315145,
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
["Lady's Fate Reset on Abandon"] = {
274058,
},
["Destripar y arrasar"] = {
274059,
},
["La táctica del rey"] = {
274060,
},
["Rugido monstruoso"] = {
274065,
303192,
399024,
1262497,
},
["Contagio glacial"] = {
274071,
},
["Pinchazo de cactus"] = {
274077,
},
["Putrefuerza"] = {
274373,
},
["Retirar garrapata de sangre"] = {
274082,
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
["Ajuste de máquina de asedio"] = {
274101,
},
["Consumir entero"] = {
274105,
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
274146,
},
["Picofino"] = {
274150,
},
["Agua turbia"] = {
274152,
},
["Paso acuoso"] = {
274154,
274157,
274159,
276907,
276908,
},
["Cinturón tachonado de cuernoatroz"] = {
274162,
},
["Controlando aguas"] = {
274163,
274164,
},
["Desactivar conducto"] = {
274166,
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
["Atavío Viento de cola"] = {
274216,
},
["Astucia de las hermanas del mar"] = {
274218,
},
["Conjunto de Mordisco venenoso"] = {
274219,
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
["Control de escolta de Rastakhan"] = {
274227,
},
["Placas de Tormenta de arena"] = {
274233,
},
["Arenas cambiantes"] = {
277440,
375655,
375657,
375664,
},
["Montar en el ranishu"] = {
274238,
},
["Placa de batalla salvaje"] = {
274239,
},
["Frenesí salvaje"] = {
451276,
},
["Crédito de muerte: Visión de recuerdo de marinero"] = {
274244,
},
["Vacío corrupto"] = {
274247,
},
["Expulsión estática"] = {
274258,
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
465856,
465859,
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
},
["Pelear sucio"] = {
274377,
314599,
},
["Resguardo tétrico"] = {
274379,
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
["Llamarada solar"] = {
274398,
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
274425,
274426,
},
["Muerte de Idej"] = {
274428,
},
["Grietas del Vacío"] = {
274439,
},
["Baile de la muerte"] = {
274442,
274443,
390713,
459567,
459572,
},
["Visión infalible"] = {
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
["Plagas"] = {
274473,
},
["Murciélago de montar"] = {
274474,
},
["Invocar a raptor esquelético"] = {
274478,
},
["Raptor esquelético"] = {
274480,
},
["Embestida rodante"] = {
274482,
274584,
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
["Mordedura escabrosa"] = {
274555,
},
["ROBOT INTERNO - 30 s de drenaje"] = {
274557,
},
["Niebla revitalizante"] = {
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
},
["Nieblas vigorizadoras"] = {
274586,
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
["Honrando"] = {
274595,
381256,
},
["Maestría de explosión"] = {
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
["Vínculo de muerte"] = {
274611,
},
["Bendición de oficial Sabiomar"] = {
274615,
274618,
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
278654,
},
["Cancelar Visión mental"] = {
274759,
},
["Explosión destruyerrones"] = {
274770,
},
["Zarpa enorme"] = {
274772,
330455,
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
["Aliento glacial"] = {
274891,
393417,
393443,
},
["Púa de escarcha permanente"] = {
274896,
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
368379,
},
["Hilo de hechizo resistente"] = {
279182,
},
["Transferencia incandescente"] = {
274975,
},
["Esfera de salud"] = {
274978,
274980,
274982,
},
["Interrupción de combate"] = {
274987,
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
275061,
},
["Aullido bestial"] = {
275034,
333929,
1223079,
},
["Zona peligrosa"] = {
275039,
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
["Teletransporte: Puerto Saqueo"] = {
275058,
},
["Cetraria"] = {
275059,
},
["Marejada de sangre"] = {
275065,
},
["Lazo de alpaca electrificado ultraseguro"] = {
275071,
275073,
},
["Esencia sanadora"] = {
275083,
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
["Frasco de invisibilidad"] = {
276676,
276702,
280850,
280863,
280864,
280871,
},
["Invisibilidad vampírica"] = {
275127,
280355,
},
["Oso con pez"] = {
275128,
},
["Harli el Presto"] = {
275131,
},
["Invocar a Flicka"] = {
275139,
275202,
280616,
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
["Llamada de Zujothgul"] = {
275348,
275349,
},
["Perfora que perfora (arriba)"] = {
275169,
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
["Golpe de bisección"] = {
275212,
},
["Ofrenda del Vacío"] = {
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
["Volver"] = {
275231,
443183,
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
["Caparazón rígido"] = {
275351,
275352,
275354,
},
["Solicitar ataque aéreo"] = {
275356,
},
["Rabieta atronadora"] = {
275363,
275365,
},
["Calamidad torrencial"] = {
275376,
275378,
},
["Eco de los elementales"] = {
462864,
},
["Potencial explosivo"] = {
275398,
388827,
1246030,
1246032,
},
["Aura del abismo"] = {
275397,
},
["Punto crítico"] = {
275429,
387259,
387263,
},
["Necrófago inferior"] = {
1242998,
1255830,
},
["Probabilidad de bloqueo aumentada"] = {
275434,
},
["Aullido volcánico"] = {
275453,
275455,
},
["Muerto voraz"] = {
275460,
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
318464,
350075,
355790,
358962,
},
["Luz interior"] = {
342809,
342813,
344009,
1261111,
1261113,
1261159,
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
["Golpetazo"] = {
275489,
275490,
288313,
297551,
299131,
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
["Fallo de armario"] = {
275524,
275565,
},
["Trípode"] = {
275526,
},
["Prueba de poderío"] = {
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
391209,
},
["Terror puro"] = {
275607,
},
["Pastar"] = {
275610,
},
["Lanzar burbuja"] = {
275615,
},
["Escena del regreso de Guzbert"] = {
275625,
},
["Aliento del santuario"] = {
275630,
275640,
275646,
275660,
275661,
275662,
275666,
},
["Golpes pulverizadores"] = {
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
["Lanzar hojas"] = {
275641,
},
["Lanzar bola de fuego"] = {
275649,
},
["Lanzamiento rocoso"] = {
275665,
},
["Rugido sobrecogedor"] = {
275671,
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
["Cultivar calabaza"] = {
275714,
},
["Arco de fuego"] = {
275719,
},
["Activar teletransportador"] = {
275721,
310196,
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
["Enjambre escurridizo"] = {
275772,
},
["Laúd en la espalda"] = {
275785,
},
["Mojo de Krag'wa"] = {
275790,
},
["Cancelar Mojo de Krag'wa"] = {
275791,
},
["Aura de magma"] = {
275797,
345521,
},
["Teletransporte: Fuerte Valiente"] = {
275801,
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
["Blindaje reforzado"] = {
275864,
275867,
1220894,
},
["Botas cohete: cohetes de Coda"] = {
275875,
},
["Dispositivo desconocido"] = {
275876,
},
["Rendición de duelo"] = {
275891,
},
["Desgarro de Kimbul"] = {
275895,
},
["Hoja en la oscuridad"] = {
279752,
279754,
},
["Simon confrontado"] = {
275902,
},
["Cadáver encontrado"] = {
275904,
},
["Zarpas retorcidas"] = {
275908,
275909,
},
["A toda pastilla"] = {
275911,
},
["Trato con Bwonsamdi"] = {
275915,
275916,
},
["Abrazo de los Caído Oscuro"] = {
275926,
},
["Torbellino dentado"] = {
275927,
275993,
},
["Descomposición angustiosa"] = {
275930,
},
["Poder iracundo"] = {
275935,
275936,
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
["Picos brumosos"] = {
280386,
388682,
},
["Humo nocivo"] = {
275982,
275985,
},
["Catalizador chorreante"] = {
275992,
},
["Excoriar"] = {
276007,
276027,
},
["Géiser de vapor"] = {
276008,
276011,
276015,
},
["Salva devastadora"] = {
276010,
276016,
276017,
276035,
},
["Fauces de hierro"] = {
276026,
410973,
410978,
410980,
410981,
},
["Presagista de la Fatalidad"] = {
276023,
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
},
["Invocar a rompemareas"] = {
276045,
},
["Arrebato venenoso"] = {
276048,
276054,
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
276076,
},
["Invocar cráneo trol"] = {
276074,
},
["Taladrando"] = {
276081,
276082,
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
["Dagas afiladas"] = {
276099,
},
["La verdadera líder de Zandalar"] = {
276119,
},
["Glifo del volador humilde"] = {
281323,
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
["Sol del atardecer"] = {
276153,
276154,
},
["Corteza pétrea"] = {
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
["Montar en Alapresta"] = {
276220,
276221,
276700,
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
["Embate giratorio"] = {
276292,
},
["Leer contrato."] = {
276293,
},
["Leer contrato"] = {
276298,
},
["Rescate de calamar"] = {
276300,
},
["¿En qué piensas?"] = {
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
["Colocar documentos falsos"] = {
276423,
},
["Carne putrefacta"] = {
276432,
},
["Residuo abisal"] = {
276440,
},
["Ligaduras de sangre"] = {
276655,
276667,
277162,
},
["Regreso sangriento"] = {
276659,
},
["Tiene Oleada tormentosa"] = {
276673,
281450,
281454,
},
["Calamar me explota"] = {
276678,
},
["Explosión de mugre"] = {
276683,
436179,
},
["Guja ensangrentada de Vol'jin"] = {
276686,
},
["Purificar a ciudadanos de Albergue del Ocaso"] = {
276687,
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
408583,
408585,
},
["Vacío consumido"] = {
1228003,
1236610,
1322634,
},
["Charlemos"] = {
276770,
},
["Invocar a Falstad"] = {
276782,
},
["Invocar a combatiente pirata"] = {
276786,
},
["Descarga arqueada"] = {
276794,
276795,
276825,
276833,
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
["Vigor de inquisidor"] = {
276880,
277080,
},
["Descarga de ámbar"] = {
304376,
},
["Invocar a Zelling"] = {
276895,
284460,
},
["Zelling está cerca"] = {
276897,
},
["Está bajo el agua"] = {
276916,
},
["En tensión"] = {
276919,
},
["Alertar a Falstad"] = {
276935,
},
["Causa perdida"] = {
276943,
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
362021,
},
["Planeador de emergencia"] = {
276964,
276967,
},
["Confianza rampante"] = {
276969,
},
["Caldera mística"] = {
276971,
276975,
},
["Ritual de apertura"] = {
276980,
},
["Claridad"] = {
276989,
349029,
},
["Hervor rebosante"] = {
276994,
277005,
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
377514,
1242654,
1244519,
},
["Validar agua de carpa"] = {
277110,
},
["Golpe espinal"] = {
277114,
},
["Infección viva"] = {
277131,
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
["Martillo salvaje"] = {
277188,
},
["Nova radiante"] = {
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
["Nazmir Raid Blood Orb Cosmetic Visual"] = {
277246,
},
["Descarga corruptora"] = {
364649,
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
["Destrucción natural"] = {
277276,
},
["Destrucción solar"] = {
277278,
},
["Destrucción arcanética"] = {
277280,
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
1306298,
1306306,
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
["Ancla personal"] = {
277362,
277406,
},
["Trampa activada"] = {
277367,
354273,
},
["Arrastrar polvo"] = {
277372,
},
["Ride Trap - Demon Creator (Reverse Cast)"] = {
277374,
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
},
["Toxina de cazador"] = {
277424,
},
["Anulación de seguridad"] = {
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
278060,
278061,
},
["Terror del héroe"] = {
277463,
},
["Producir aire"] = {
277467,
},
["Machacar carne"] = {
277475,
277477,
},
["Salto destrozador"] = {
1239651,
1239652,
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
443808,
},
["¡Prende la mecha!"] = {
277549,
277550,
289588,
289591,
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
["Salva asesina"] = {
277577,
277579,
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
},
["Desenterrando"] = {
277606,
294479,
},
["Empujar piedra rúnica"] = {
277609,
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
["Mordedura de cobra"] = {
277634,
277635,
},
["Prepárate para el impacto"] = {
278122,
278124,
386029,
386030,
},
["Furia infinita"] = {
278130,
278134,
},
["Ola sísmica"] = {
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
277705,
277706,
387355,
417234,
},
["Pulso firme"] = {
277957,
277959,
},
["Garfas borrosas"] = {
277966,
277969,
},
["Orillas desbordantes"] = {
278077,
383222,
},
["Túnel de hielo"] = {
277902,
277904,
},
["Resonancia ancestral"] = {
277926,
277942,
277943,
},
["Patada circular presta"] = {
278707,
278710,
},
["Ahogar el pasado"] = {
277670,
277924,
281255,
},
["Choque de sinapsis"] = {
277958,
277960,
},
["Traspasar"] = {
277719,
277720,
},
["Ataque relámpago de salteador"] = {
277723,
277724,
277725,
},
["Luz eterna"] = {
1249233,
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
["Hojas salvajes"] = {
277817,
277818,
},
["Orbe ártico"] = {
277824,
},
["Dagas heladas"] = {
277829,
},
["Antídoto"] = {
277863,
},
["Cuchillo"] = {
277866,
279413,
282785,
},
["Veneno helado"] = {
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
["Carga insoportable"] = {
277971,
},
["Invocar logro de caja de puzles de Yogg-Saron"] = {
277987,
},
["Invocar a los San'layn"] = {
277993,
},
["Sobrecarga de poder"] = {
278008,
302201,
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
["Conjunto de acciones"] = {
278054,
},
["Orbe de modelasangre cargado"] = {
278055,
},
["Botas cohete"] = {
278058,
291588,
292586,
457424,
},
["Sobrecarga titánica"] = {
278070,
},
["Compartir carga"] = {
278075,
},
["Val'kyr"] = {
278107,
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
},
["Golpe de de martillo de tormenta"] = {
278137,
278191,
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
["Poder persistente de Xalzaix"] = {
278155,
},
["Mirada de Xalzaix"] = {
279924,
293822,
},
["Zarcillo derrotado de G'huun"] = {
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
["Llamada para... Zeb'ahari"] = {
278187,
},
["Golpe de martillo de tormenta"] = {
278189,
},
["Llamada para... Volver a Atal'Gral"] = {
278197,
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
["Borrasca Carmesí"] = {
278245,
},
["Tempestad de la hojafilo"] = {
278249,
},
["Bendición de la Luz eterna"] = {
278254,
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
["Fuerza de Kraulok"] = {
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
312712,
},
["Odio sangriento"] = {
278359,
},
["Luz tenue"] = {
278369,
401503,
},
["Oscuro como la noche"] = {
278373,
},
["Crueldad aumentada"] = {
278377,
},
["Intensidad oscura"] = {
278379,
},
["Instintos desalmados"] = {
278388,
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
["Zarpazo desmañado"] = {
278409,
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
278476,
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
278534,
278543,
},
["Escarcha asesina"] = {
278603,
},
["Estrago"] = {
278483,
},
["Huesos del condenado"] = {
279502,
279503,
},
["Tempestad de hielo"] = {
1297738,
1297739,
1297740,
1312759,
1312760,
},
["Hojas sedientas"] = {
278729,
278736,
},
["Ojos iracundos"] = {
279442,
},
["Ciclo vinculante"] = {
278766,
278769,
389718,
},
["Ritual de ascenso"] = {
278503,
},
["Sol de mediodía"] = {
279070,
},
["Metralla lunar"] = {
415169,
},
["Pulso de cirujano"] = {
278508,
},
["Laceraciones sangrantes"] = {
279468,
279471,
},
["Regeneración sangrienta"] = {
279536,
279537,
},
["Ira del guardián"] = {
279540,
279541,
},
["Salmón de medianoche"] = {
278517,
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
["Recarga rápida"] = {
431156,
1272136,
},
["Supervivencia salvaje"] = {
279589,
},
["Cara a cara"] = {
279591,
279593,
},
["Chispa galvanizadora"] = {
279080,
279081,
},
["Incineración doble"] = {
279084,
},
["Mente ígnea"] = {
383499,
},
["La Barra de Arena"] = {
278545,
},
["Fetiche de alma"] = {
278556,
278563,
278567,
},
["Entrenamiento de Niuzao"] = {
278767,
383714,
383733,
},
["Quemaduras y llagas"] = {
278570,
},
["Movimientos elusivos"] = {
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
279603,
388551,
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
391330,
},
["Anclaje profundo"] = {
278601,
},
["Caída del alba"] = {
1253363,
1253370,
},
["Escudo a propulsión"] = {
378457,
},
["Transformarse: Forma de oso de druida (elfo de la noche)"] = {
278608,
},
["Vanguardia inspiradora"] = {
393022,
},
["Efecto burbuja"] = {
278614,
},
["Retirar clon personal"] = {
278616,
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
444548,
},
["Tarjeta roja"] = {
278660,
278669,
278673,
},
["Asfixia invisible"] = {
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
278962,
},
["Un as en la manga"] = {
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
278981,
382505,
470677,
470678,
},
["Armonía natural"] = {
279027,
281823,
443442,
},
["Fuerza profana"] = {
278698,
},
["Oleada abisal"] = {
278704,
},
["Complexión aberrante"] = {
278714,
},
["Espíritus diluviales"] = {
279504,
288384,
462383,
},
["Energizar rápido"] = {
278716,
},
["Punto de presión (pasiva)"] = {
278718,
},
["Agonía repentina"] = {
1260209,
},
["Logro fallado"] = {
278726,
},
["Llamada sombría"] = {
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
387396,
},
["Conocimiento prohibido"] = {
279665,
279666,
300053,
359015,
389840,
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
278744,
},
["Estragos múltiples"] = {
387569,
},
["Inferno caótico"] = {
279672,
279673,
},
["Señor de la guerra"] = {
279202,
279203,
},
["Corazón de Azeroth potenciado"] = {
278756,
},
["Ira bullente"] = {
278840,
278841,
},
["Aluvión temerario"] = {
279632,
283810,
293104,
293105,
1279954,
},
["Anular feromonas de abeja"] = {
278759,
},
["Represalia cruel"] = {
278991,
278999,
},
["Fortaleza férrea"] = {
279141,
279142,
},
["Activador de reacción de arena - Salud baja"] = {
278775,
},
["Activador de reacción de arena"] = {
278776,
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
278802,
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
["Agua envenenada"] = {
278811,
},
["Gracia de león"] = {
278812,
},
["Red pesada"] = {
278822,
},
["Abrecaminos de Battle for Azeroth"] = {
278833,
281576,
},
["Erupción sanguina"] = {
278848,
278850,
278857,
},
["Firma de libros"] = {
278858,
},
["Frío de las runas"] = {
278862,
},
["Reacción de olasangre"] = {
278863,
},
["Rajar y escupir"] = {
278866,
},
["Cortapétalo"] = {
278883,
},
["Anular balde de leche"] = {
278892,
},
["Trampa de herboristería - Picadura de sirena - Alianza"] = {
278896,
},
["Invocar bichos de sangre"] = {
278899,
},
["Trampa de herboristería - Picadura de sirena - Horda"] = {
278900,
},
["Pluma de vuelo veraz"] = {
278930,
},
["Diente delicadamente serrado"] = {
278909,
},
["Arqueología de Battle for Azeroth"] = {
278912,
},
["Piedra de hogar de Heyman"] = {
278916,
278949,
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
["Apagar relámpagos"] = {
278965,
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
341966,
382803,
},
["Destrozar esencia"] = {
332239,
332250,
332255,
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
},
["Estampar jarra"] = {
279060,
303467,
305027,
},
["Escuchando el ritmo de la música"] = {
279069,
279074,
279075,
281789,
291109,
291116,
},
["Fuego eléctrico de Akunda"] = {
279077,
},
["Calavera de viajero"] = {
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
},
["Ancla echada"] = {
279091,
},
["Pertenece a la Alianza"] = {
279099,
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
["Aura celeste"] = {
279122,
},
["Montar en submarino"] = {
279130,
279131,
},
["Llamada de trompeta"] = {
279139,
279144,
},
["Invocar elekk de guerra"] = {
279148,
},
["Poción de batalla de intelecto"] = {
279162,
279163,
},
["Poción de batalla de agilidad"] = {
279159,
279160,
},
["Poción de batalla de fuerza"] = {
279168,
279169,
},
["Poción de batalla de aguante"] = {
279165,
279166,
},
["Tragadón comiendo"] = {
279156,
},
["Escondrijo de Heyman"] = {
279158,
},
["Afición a la sangre"] = {
279193,
279194,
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
["Aojador detestable"] = {
372390,
},
["Taberna de Torga"] = {
279229,
},
["Hacer explotar más"] = {
279235,
},
["Hacer explotar escombros"] = {
279236,
},
["Plaga de Zem'lan"] = {
279324,
},
["Adalid de los vulperas"] = {
279327,
},
["Jinete de las dunas"] = {
279328,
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
["Esquisto fulgurante"] = {
279259,
},
["Marcar historia de Rosaline"] = {
279265,
279798,
279799,
},
["Encantador"] = {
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
["[DNT] Boralus Conversation"] = {
279281,
},
["[DNT] Cancel Thresher Aura"] = {
279288,
},
["Furia de la vermis de escarcha"] = {
279306,
279307,
1229418,
1229441,
1256635,
1256655,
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
["+20 en ingeniería Zandalari"] = {
279349,
},
["El gran engaño"] = {
279353,
},
["Llueven bombas en Fuerte Libre"] = {
279358,
},
["Leyendas de los Sabiomar"] = {
279360,
},
["Despido deshonroso"] = {
279364,
},
["Cautivador"] = {
281875,
},
["Alijo mortal"] = {
279369,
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
["Tajo de carnicero"] = {
279416,
},
["Soldado avezado"] = {
279423,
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
["Flauta perdida"] = {
279458,
},
["Rostro deslumbrante"] = {
279463,
},
["Golpes resentidos"] = {
279470,
279472,
},
["Disrupción del tiempo"] = {
279482,
},
["Reminiscencia"] = {
360819,
365972,
369285,
369483,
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
279525,
1263743,
},
["Genn"] = {
279530,
},
["Baratón sumergido"] = {
279535,
381321,
},
["Marejada de agua salobre"] = {
279542,
},
["Golpe fijador"] = {
279544,
},
["Estado visual de las sombras"] = {
279551,
},
["Crin con capas"] = {
279555,
384721,
},
["Hoja del Rey"] = {
279554,
},
["Fuego cercano"] = {
279562,
},
["Disipándose"] = {
279609,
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
["Barra de bar"] = {
279639,
281819,
},
["Espíritu animado"] = {
279646,
279648,
289335,
},
["Zasca"] = {
279658,
},
["Llevar trozo de azerita"] = {
279668,
279682,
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
["Puntero láser"] = {
279711,
279713,
312050,
340811,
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
["Salir de la máquina topo"] = {
279753,
288162,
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
279779,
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
["Invocar a Canijo"] = {
279820,
},
["Jinete de grifos"] = {
279823,
},
["Potencial ígneo"] = {
279830,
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
["Comandante supremo"] = {
279879,
279884,
279885,
305599,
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
279927,
},
["Crédito de logro de bomba de sporonita"] = {
279931,
},
["Discordant Cadenza Trigger Aura"] = {
279933,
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
["Teletransporte a la parte inferior del elevador"] = {
279964,
},
["Podredumbre nociva"] = {
279994,
},
["Potenciar el Corazón"] = {
279969,
279970,
279971,
295708,
304787,
},
["Vaciar saco de alimentos"] = {
279984,
},
["Lanzar roca de diversión mágica"] = {
279995,
},
["Potenciando el Corazón"] = {
280083,
280100,
280150,
280153,
280156,
280424,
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
["Magia retorcida"] = {
280018,
},
["Cancelar invocación de trituradora"] = {
280019,
},
["Manto velado"] = {
280020,
},
["Espíritu de manada"] = {
280021,
280203,
},
["Momento de gloria"] = {
280023,
280209,
280210,
311206,
311207,
311209,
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
["Eco del tiempo"] = {
280057,
281224,
281225,
281629,
},
["Extremidad fétida"] = {
297580,
},
["Bloqueador de aura"] = {
280066,
},
["Estrella de hierro Kor'kron"] = {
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
["Sello abandonado"] = {
280081,
},
["Forma de Val'kyr"] = {
280082,
},
["Gong Secacorteza"] = {
280086,
},
["Potenciación del Corazón"] = {
280087,
296483,
296764,
302907,
},
["Aumento de nivel del Corazón de Azeroth"] = {
280094,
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
["Llave de celda descartada"] = {
280118,
280124,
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
["Conversación de introducción del consejo de capitanes"] = {
280162,
280314,
},
["Tromba de muchas bombas"] = {
280163,
280662,
280663,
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
["Cosmetic - WASit02 and Fish Breakable"] = {
280186,
},
["Cosmetic - SitGround and Drink Breakable (Vulpera Gourd)"] = {
280194,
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
["Arremetida enfurecida mejorada"] = {
280270,
383854,
},
["Salchicha embrujada"] = {
280271,
},
["Aura revitalizante"] = {
280279,
},
["Daga en la espalda"] = {
280285,
280286,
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
["Obliterar avispa"] = {
280309,
},
["Mordedura oscura"] = {
280311,
},
["Explotanator 5000"] = {
280327,
280328,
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
280408,
280409,
},
["Incitar a la manada"] = {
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
280437,
280613,
288145,
303351,
},
["Reparar el Yunquenegro"] = {
280420,
},
["Terror apabullante"] = {
281439,
},
["Monstruosidad macabra"] = {
280428,
},
["Remolino de arena"] = {
280432,
280433,
},
["Liberar el Corazón de Azeroth"] = {
280431,
},
["Perdición del rey Drust"] = {
280434,
280435,
280445,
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
},
["Fintar y esquivar"] = {
280515,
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
280708,
280709,
},
["Matriz láser"] = {
280702,
280703,
280706,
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
280778,
280780,
},
["Furia vengativa"] = {
280785,
280787,
280788,
1231506,
},
["Poderío combinado"] = {
280848,
},
["Voluntad colectiva"] = {
280830,
280837,
},
["Foco del campo de batalla"] = {
280816,
280817,
282724,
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
["Crecida relámpago"] = {
280614,
280615,
},
["Poderío de liberador"] = {
280851,
280852,
},
["Última ofrenda"] = {
280860,
280861,
280862,
},
["La unión hace la fuerza"] = {
280865,
},
["Luchar unidos"] = {
280856,
280858,
},
["Precisión de campo de batalla"] = {
280854,
280855,
282720,
},
["Dedicación de Anduin"] = {
280872,
280874,
280876,
},
["Neuroflor"] = {
280635,
},
["Absorbiendo"] = {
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
["Camisote barbárico de hierro"] = {
280671,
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
282480,
},
["Sacar a Hearthy"] = {
280726,
},
["Legendario de Legion: Reduce el daño recibido"] = {
280738,
},
["Legendario de Legion: Aumenta la sanación realizada"] = {
280739,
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
["Control de la Alianza"] = {
281114,
281115,
},
["Control de la Horda"] = {
281116,
281117,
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
["Aterrizaje presto"] = {
281240,
281413,
},
["Sabor exótico"] = {
281241,
},
["Fogata de petróleo yaungol"] = {
281286,
},
["Reproducir escena: Retirada de piratas"] = {
281292,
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
["En el barco de Jaina"] = {
281378,
},
["Limpieza: Cargado y listo"] = {
281379,
},
["Limpieza de mozo de labranza"] = {
281380,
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
["Comprobación de Brug"] = {
281417,
},
["Vinculando"] = {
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
["Sin conquistar"] = {
281561,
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
1256170,
1283695,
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
462700,
},
["Rastreador de muerte de geoda de trillium"] = {
281709,
},
["Corte de la muerte"] = {
281711,
},
["General Defensive Passive - Plate"] = {
281825,
288261,
290476,
290533,
413766,
},
["Vientos alisios"] = {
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
454437,
454438,
},
["Pez secreto"] = {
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
["Bofetón civilizado"] = {
281950,
},
["Cebo de las cien brazas"] = {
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
281995,
},
["Tornado de pirañas"] = {
281983,
281984,
281985,
281990,
},
["Chibo herido"] = {
281994,
},
["Sanación aplastante"] = {
281998,
284505,
},
["Volver al combate"] = {
282015,
},
["El amor está en la flecha"] = {
282024,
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
297568,
},
["Dragón de Jade"] = {
282033,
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
},
["No expuesto"] = {
282070,
},
["Marra divina"] = {
287439,
},
["Pacto de los loa"] = {
282079,
282080,
},
["Combo bestial"] = {
282082,
289556,
},
["Aplastamiento bestial"] = {
282083,
283078,
},
["Bombamática 9000"] = {
282086,
282123,
282125,
286694,
377676,
383995,
383996,
},
["Jirón de tela"] = {
282088,
},
["Martillo de venganza"] = {
282092,
282097,
282108,
},
["Ofrenda de viento"] = {
282098,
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
["Cólera de Pa'ku"] = {
282107,
282118,
282827,
283690,
},
["Encarnación de héroe: caballero de la peste"] = {
282111,
},
["Cólera de Paku"] = {
282117,
},
["Infiltración"] = {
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
329112,
341565,
},
["Evacuación de emergencia"] = {
282150,
},
["Cañón arrasador"] = {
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
},
["Brazales de satén de Combatiente siniestro"] = {
282164,
},
["Cinturón de satén de Combatiente siniestro"] = {
282168,
},
["Tridente del océano profundo"] = {
282171,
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
},
["Embate resonante"] = {
282179,
282180,
289055,
311116,
363884,
363934,
372971,
372973,
},
["Eco resonante"] = {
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
},
["Mitones de satén de Combatiente siniestro"] = {
282191,
},
["Botas de satén de Combatiente siniestro"] = {
282194,
},
["Transportar bomba de peste"] = {
282197,
282232,
313308,
},
["Poción de mareas"] = {
282198,
},
["Hechizos de combate de abominación"] = {
282201,
},
["Capa de satén de Combatiente siniestro"] = {
282204,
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
},
["Encarnación de héroe: vigilante de la arboleda"] = {
282284,
},
["Guardabrazos de malla de Combatiente siniestro"] = {
282287,
},
["Guardarrenes de malla de Combatiente siniestro"] = {
282290,
},
["Orbe Marea Oscura"] = {
282295,
},
["Furia abominable lista"] = {
282297,
},
["Invocar quimera kaldorei"] = {
282300,
},
["Quimera kaldorei"] = {
282304,
},
["Leotardos de malla de Combatiente siniestro"] = {
282302,
},
["Guanteletes de malla de Combatiente siniestro"] = {
282306,
},
["Botines de malla de Combatiente siniestro"] = {
282309,
},
["Guardabrazos de cuero de Combatiente siniestro"] = {
282312,
},
["Guardarrenes de cuero de Combatiente siniestro"] = {
282318,
},
["Leotardos de cuero de Combatiente siniestro"] = {
282321,
},
["Guanteletes de cuero de Combatiente siniestro"] = {
282324,
},
["Botines de cuero de Combatiente siniestro"] = {
282327,
},
["Faltriquera de bombas de humo"] = {
282333,
282350,
},
["Forma de gigante marino"] = {
282336,
287619,
},
["Bastón intuitivo de Combatiente siniestro"] = {
282343,
},
["Guardián bruto"] = {
282348,
},
["Abominación: invocar vehículo"] = {
282355,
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
},
["Escudo de fuerza gnómico"] = {
282401,
},
["Pulso de chispas"] = {
282406,
284283,
},
["Escamas de tormenta"] = {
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
282554,
282555,
282556,
},
["Explosión vudú"] = {
282467,
282468,
282469,
},
["Invocar a grifo del Cresta de la Ola"] = {
282470,
282600,
},
["Wavecrest Gryphon - Exit at Target"] = {
282472,
282601,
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
["Hendidura entorpecedora"] = {
282484,
},
["Invocar a lanzagujas"] = {
282490,
},
["Regreso temporal"] = {
282505,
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
287817,
},
["Espectro de la muerte"] = {
282523,
282526,
},
["¡Inventar!"] = {
282525,
282539,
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
["Arsenal"] = {
282557,
285157,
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
282623,
},
["Explosión de azerita inestable"] = {
282624,
},
["Forma incompleta"] = {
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
["Galope forestal"] = {
282687,
},
["Restaurar el tridente"] = {
282688,
},
["Azerita ardiendo"] = {
282691,
},
["Lanzar relámpago"] = {
282700,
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
283156,
283665,
284734,
286769,
},
["Local Transportation - Boralus [DNT]"] = {
282740,
},
["Caparazón umbrío"] = {
295179,
1258176,
},
["Local Transportation - Zuldazar [DNT]"] = {
282744,
},
["El tejido del tiempo"] = {
282746,
},
["Custodia de las profundidades"] = {
283066,
283070,
283075,
283092,
284772,
284801,
284803,
284806,
286696,
286698,
286701,
292653,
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
["Aturdimiento de gólem inerte"] = {
282764,
},
["Reencantando vigilamareas"] = {
282765,
},
["Encantar vigilamareas"] = {
282769,
},
["Pellejo de naga"] = {
298466,
300797,
300800,
301076,
},
["Disparo de tanque"] = {
282776,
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
["Vuelo feérico"] = {
282799,
},
["Blindaje de platino"] = {
282801,
},
["Vasija con grabados de Combatiente siniestro"] = {
282803,
},
["Descombobulador de Combatiente siniestro"] = {
282806,
},
["Destructor de tormentacero de Combatiente siniestro"] = {
282809,
},
["Angustia cercenada"] = {
282812,
282813,
282814,
},
["Large Fire - Cosmetic"] = {
282821,
},
["Invocar a Pa'ku"] = {
282822,
},
["Grito de los caídos"] = {
282823,
286211,
286212,
286213,
},
["Sigilador 55 robado"] = {
282824,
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
},
["Muerte de cañón Marea Oscura"] = {
282852,
},
["Arma de asta de Combatiente siniestro"] = {
282859,
},
["Faca de Combatiente siniestro"] = {
282862,
},
["Hoja de hechizo de Combatiente siniestro"] = {
282865,
},
["Golpeacubiertas de Combatiente siniestro"] = {
282868,
},
["Alfanje de Combatiente siniestro"] = {
282871,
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
},
["Antiminas"] = {
282888,
},
["Guardabrazos de placas de Combatiente siniestro"] = {
282889,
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
},
["Armonización oceánica"] = {
282916,
},
["¡Llénala!"] = {
282917,
440104,
440147,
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
363587,
},
["Invocar a Tejetiempo Delormi"] = {
282931,
},
["La tejetiempo Delormi está cerca"] = {
282932,
},
["Invocar cofre de azerita"] = {
282941,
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
},
["Pisotón de charco"] = {
283017,
},
["Rociar con salmuera"] = {
283024,
},
["Invocar a Hades Prescott"] = {
283057,
283058,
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
["Sup3rmódulo: invocar bombabots de mecha corta"] = {
283399,
},
["Canalización de Tejetiempo Delormi"] = {
283099,
},
["Holding Treasure Sack (Vulpera Male)"] = {
283103,
},
["Explosión de meca"] = {
283113,
},
["Gratinadora de Ventura y Cía."] = {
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
["Lamento letal"] = {
286919,
286920,
},
["Colocando bomba de azerita"] = {
283128,
},
["Aumento de Portal temporal"] = {
283131,
},
["Reducción de Portal temporal"] = {
283132,
},
["Potenciar reliquia"] = {
283139,
},
["Magnetobrazo"] = {
283143,
283146,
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
286117,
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
["Mano del mar"] = {
283235,
284525,
},
["Guardarrenes de placas de Combatiente siniestro"] = {
283239,
},
["Grebas de placas de Combatiente siniestro"] = {
283242,
},
["Guanteletes de placas de Combatiente siniestro"] = {
283245,
},
["Anims: Stand/Run/Fly/Swim/Walk/Sprint -> Hover"] = {
283246,
},
["Botas de placas de Combatiente siniestro"] = {
283249,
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
283370,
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
354894,
},
["Vulnerabilidad a la peste"] = {
283495,
},
["Llave inglesa goblin requisada"] = {
283502,
},
["Reparar vehículo de asedio"] = {
283506,
},
["Transición de Vuelo Infinito"] = {
283531,
},
["Forma de alce"] = {
283536,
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
["Clonar pasajero de Jaina"] = {
283581,
},
["frost nova cosmetic"] = {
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
["Llamada de quimera"] = {
283683,
283684,
},
["Cólera de Akunda"] = {
283692,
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
["Peón jefe"] = {
283710,
},
["Peón líder"] = {
283711,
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
["Nanocombustión"] = {
283838,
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
},
["Recorriendo las sombras"] = {
284063,
},
["Raíces de la naturaleza"] = {
284071,
284109,
284110,
284122,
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
284262,
288938,
288968,
},
["Genn Leaves War Room"] = {
284170,
},
["Punto final de haz de matar a Azermek"] = {
284172,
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
},
["Trato de Bwonsamdi"] = {
284245,
289422,
289424,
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
284292,
},
["Vincular almas"] = {
284276,
284280,
297020,
297021,
},
["Contrato: Defensores del Honor"] = {
284295,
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
284358,
299653,
},
["Tormenta marina"] = {
284360,
284361,
284367,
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
},
["Perdición del mar"] = {
284407,
},
["Encantar batería de runas"] = {
284415,
},
["Tierra agostadora"] = {
425438,
},
["Invocar orbe congelado"] = {
284435,
},
["Escena de muerte de Vol'jin"] = {
284444,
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
434271,
434272,
434282,
434287,
434290,
434297,
434305,
434307,
434308,
434309,
434331,
434332,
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
398883,
398941,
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
["Desactivar escudo verde"] = {
284491,
},
["Engendrar a Nugg/Jussho"] = {
284497,
},
["Cosmetic - Void Base"] = {
284499,
},
["Escupetornillos"] = {
284501,
284503,
292691,
},
["Xal Finish"] = {
284504,
},
["Protocolo de reparación"] = {
284507,
286309,
},
["Desactivar escudo rojo"] = {
284509,
},
["Pulso acelerado"] = {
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
286812,
},
["Escudo naranja"] = {
284570,
},
["Desactivar escudo naranja"] = {
284572,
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
["Animus enfocado"] = {
284614,
284624,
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
284639,
},
["Daga vacía"] = {
284646,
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
286537,
},
["Cólera de Bwonsamdi"] = {
284663,
284666,
284673,
284687,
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
284715,
293439,
296039,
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
285252,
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
["Altar de las tormentas"] = {
284792,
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
284853,
284855,
284861,
284866,
285049,
288926,
},
["Ability Callout Gift of Wind Convo 03"] = {
284850,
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
["Sufrimiento masivo"] = {
284935,
284936,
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
285002,
},
["Tótem de polvo de zombi"] = {
285003,
},
["Recorriendo recuerdos"] = {
285004,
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
285070,
285071,
285072,
288061,
288109,
288113,
},
["Larry Rep Dude 2"] = {
285035,
},
["Larry Rep Dude 2 Is Near"] = {
285036,
},
["Crear mena de plata de tormenta sin santificar"] = {
285051,
},
["¡Silencio, mortal!"] = {
285057,
},
["Alucinado"] = {
285059,
},
["Obsequio de N'Zoth"] = {
285061,
},
["Obsequio otorgado"] = {
285062,
},
["Nazjatar Rep Dude 2 - XP Bar"] = {
285065,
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
["Negrura de tinta - Reinicio"] = {
285137,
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
285210,
285225,
},
["Marcar a Sira"] = {
285188,
286729,
},
["Marcar a Nathanos"] = {
285189,
},
["Hojas serradas desmontables"] = {
285191,
},
["Lanzar zarza enredada"] = {
285219,
285220,
285870,
286149,
286172,
289329,
},
["Colocaminas"] = {
285199,
},
["Estallido de escopeta"] = {
285204,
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
["Sosteniendo cabeza de orco"] = {
285260,
},
["Obsequio quitado"] = {
285278,
297664,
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
285321,
},
["Exhumando restos"] = {
285327,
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
285932,
285951,
286110,
295737,
},
["Peste de fuego"] = {
285346,
285347,
285355,
290212,
},
["Aullido de la tormenta"] = {
287144,
},
["Disparar mina"] = {
285356,
},
["Ayuda de Talanji"] = {
285358,
285365,
},
["Cénit de la Dama Blanca"] = {
285360,
},
["Talanji y Baine"] = {
285364,
287935,
},
["White-out"] = {
285369,
},
["Mina de C0MB473"] = {
285377,
1215072,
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
318587,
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
["Invocar resto energizado"] = {
285425,
},
["Fuego de la niebla"] = {
285428,
},
["Solo monje heroico"] = {
285430,
},
["Cañón de llamas \"oculto\""] = {
285437,
285440,
294977,
},
["Luz estelar petrificadora"] = {
285442,
},
["Obsequio de N'Zoth: oscuridad"] = {
285446,
285457,
285461,
285462,
285465,
285467,
},
["Anillo de hielo"] = {
288213,
305501,
},
["Corriente helada"] = {
285472,
},
["Lanzacamisetas"] = {
285473,
285474,
},
["Oleada de kaja'mita"] = {
285476,
},
["Ferocidad de los skrog"] = {
285483,
},
["Listo para usar el farol"] = {
285487,
285938,
},
["Poderío de los Faucenegra"] = {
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
285496,
},
["Orgullo Gurubashi"] = {
285500,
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
285713,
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
286695,
291156,
},
["Sigilo de trampa para fantasmas"] = {
285593,
},
["Despertar oscuro"] = {
285599,
285807,
286784,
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
["Espíritus de Xuen"] = {
285645,
285647,
286497,
287015,
287016,
},
["Eliminar amenaza del otro barco"] = {
285656,
},
["Núcleo del Engorilador"] = {
285658,
285661,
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
["Matriz de invisibilidad estática"] = {
285693,
285731,
},
["Hechizos de bombardero de ácido"] = {
285695,
},
["Cebo de arenque escarlata"] = {
285895,
},
["Fragmento de Vesara"] = {
285729,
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
287931,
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
285959,
290186,
},
["Invocar a Grong"] = {
285960,
287170,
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
287108,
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
286130,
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
["Engranaje azul"] = {
286226,
},
["Decreto de la Luz"] = {
286231,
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
["Haciendo señales a cañoneros"] = {
286332,
},
["Salvaguarda de Gladiador"] = {
286342,
288756,
293809,
},
["Esperando: Ya basta por ahora"] = {
286352,
},
["Llamada desde el Vacío"] = {
286371,
287124,
},
["Escalofrío de muerte"] = {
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
286392,
326732,
},
["Invocar cosechador"] = {
286398,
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
["Núcleo necrótico"] = {
286431,
286433,
},
["Tormenta de jade giratoria"] = {
286436,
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
["Golpe energizado"] = {
286473,
},
["Botón correcto presionado"] = {
286479,
},
["Conversación: Ya basta por ahora"] = {
286485,
},
["Espíritus armoniosos"] = {
286487,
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
286579,
},
["Música de la Garganta Grito de Guerra de la Alianza"] = {
286575,
},
["¡Huida desesperada!"] = {
286583,
},
["Música de preparación"] = {
286584,
},
["Danza de Chi-Ji"] = {
286586,
325201,
438439,
},
["Sujetar lanza"] = {
286590,
},
["Carga de gigavoltios"] = {
286597,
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
["Canalización de luna"] = {
286743,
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
["Lanzamiento de caja periódico"] = {
286781,
},
["Dar orden a Bwefya"] = {
286782,
},
["Munición de azerita"] = {
286783,
286800,
286890,
286918,
},
["Filo contagiado"] = {
286802,
286803,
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
286834,
},
["Conversación: Quejas"] = {
286839,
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
["Cohete goblin - Jugador (revertir lanzamiento)"] = {
286858,
},
["Cancelar conversación: Quejas"] = {
286859,
},
["Cascada resonante"] = {
286861,
286888,
},
["Lentes bifocales biónicas sobrecargadas"] = {
286864,
},
["Gafas entrelazadas sobrecargadas"] = {
286867,
},
["Óptica ortogonal sobrecargada"] = {
286870,
},
["Lentes sintéticas sobrecargadas"] = {
286873,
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
401471,
},
["Enfoque elemental"] = {
286899,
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
["Interactuar (invocar bombardero experimental de Pozzik)"] = {
286912,
287186,
},
["Piedra de alquimista de marea"] = {
286921,
},
["Capitán Hartford"] = {
286924,
},
["Bombardero de Pozzik - Jugador (revertir lanzamiento)"] = {
286925,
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
["Legado de los Barbabronce"] = {
286946,
290845,
},
["Legado de los sin'dorei"] = {
286948,
290839,
},
["Trueno tectónico"] = {
286967,
286976,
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
["Controlar elemental de agua"] = {
286970,
},
["Explosión de vendaval"] = {
286973,
323777,
},
["Puño de marea"] = {
286997,
296546,
296566,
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
["Furia de Xuen"] = {
287062,
287063,
396166,
396167,
396168,
440833,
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
["Partida de Tol Dagor"] = {
287065,
1216229,
1217895,
},
["Acopio de poder"] = {
287070,
},
["Oro líquido"] = {
1218155,
1303397,
},
["Orden de Xal'atath"] = {
287076,
},
["Miembro de la brigada ciudadana"] = {
287079,
},
["Fisura congelada"] = {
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
287097,
},
["Red de cazador"] = {
287094,
},
["Domesticar oso"] = {
287095,
},
["Ataduras cardíacas"] = {
287104,
287105,
287106,
},
["Siega aterradora"] = {
287109,
287116,
},
["Teletransporte mal calculado"] = {
287114,
},
["Reparaciones de emergencia"] = {
287118,
362308,
432837,
1218295,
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
287157,
438302,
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
["Fuego de artillería del MEMO"] = {
287228,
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
["Prototipo de armamento"] = {
287246,
},
["Yeti vinculado"] = {
287252,
},
["Pila de maná"] = {
287259,
287260,
},
["Brillo de Luz"] = {
287269,
414593,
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
287303,
287331,
287334,
377251,
},
["Vial de ofuscación"] = {
287288,
},
["Ansia por el fin"] = {
287291,
287292,
},
["Impulsar"] = {
466715,
},
["Reino de N'Zoth"] = {
287298,
},
["Cambio de marea"] = {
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
1214936,
1233653,
1260750,
},
["Revelación súbita"] = {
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
["Procurador"] = {
287364,
287366,
287367,
287495,
288317,
288323,
},
["Corte de sombras"] = {
361057,
362653,
362654,
},
["Poder opresivo"] = {
287370,
},
["Bastión de poderío"] = {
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
["Túnel de Vacío"] = {
287423,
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
375573,
},
["Desplazamiento caótico"] = {
287438,
290369,
291146,
},
["Poción del ojo revelador"] = {
287447,
},
["Máscara de poder"] = {
287462,
},
["Enviar orden a minas"] = {
287464,
},
["Sombra de Elune"] = {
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
["Oleada antinatural"] = {
287511,
},
["Corteza agostada"] = {
287520,
},
["Paquete de explosivos"] = {
287530,
},
["Invocar furia de marea"] = {
287536,
},
["Ciénaga apestada"] = {
287539,
288483,
},
["Invocar pestelín"] = {
287551,
287552,
287553,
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
1292206,
1297953,
},
["Aspirador de azerita"] = {
287630,
287690,
},
["Brebajes de boticario"] = {
287633,
},
["Disparo de raíl"] = {
287632,
287666,
},
["Fragmentos de caos"] = {
287656,
287658,
287660,
387386,
387390,
},
["Hojas resonantes"] = {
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
287664,
287665,
287668,
287669,
287674,
297294,
362581,
362582,
},
["Turbopuños"] = {
287681,
},
["Forma de naga"] = {
287684,
},
["Invocar a Zekhan"] = {
287694,
287698,
},
["Estratagema superior"] = {
287700,
287701,
},
["Lluvia torrencial"] = {
287702,
},
["Montar en barca de contrabandista"] = {
287704,
},
["Disparos emergentes"] = {
287711,
287715,
336869,
391559,
391561,
},
["Al pasar la barca"] = {
287709,
},
["Muerte negada"] = {
287719,
287722,
287723,
352950,
352951,
352952,
354527,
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
["Transformación trogg"] = {
287756,
287758,
290530,
},
["Furia de Thunderaan"] = {
287801,
287802,
},
["Conciencia de N'Zoth"] = {
287769,
301125,
},
["Invertir daño"] = {
342928,
372163,
372204,
372215,
},
["Púlsar Arcano"] = {
287784,
287790,
305179,
},
["Talismán de ankh antiguo"] = {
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
["Huir o combatir"] = {
287821,
287827,
},
["Voluntad de Krag'wa"] = {
287819,
287823,
},
["Terror de la mente"] = {
287828,
},
["Infusión secreta"] = {
287830,
388491,
388496,
},
["Culebrina improvisada"] = {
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
290024,
},
["Lanzamiento inverso de Reflejo exacto"] = {
287844,
310783,
},
["Cohetes goblins"] = {
287847,
289280,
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
319126,
},
["Frenesí de los Voldunai"] = {
287873,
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
["¡Abrasar!"] = {
287895,
},
["Pulsando un botón"] = {
287897,
287899,
},
["Canalizando agua"] = {
287914,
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
["Tocando tambores"] = {
287992,
1301398,
1315981,
},
["Bruma horripilante"] = {
287994,
},
["Bebé raptor Zandalari"] = {
287996,
},
["Ascendido"] = {
287998,
296484,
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
["Aviah - Salida al final"] = {
288007,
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
295643,
},
["El jugador entra a la mazmorra"] = {
288025,
},
["Pan de frutos silvestres"] = {
288027,
288028,
},
["Filete con patatas sazonado"] = {
288030,
288032,
},
["Lanzamiento de mascota de Devorar magia"] = {
288035,
},
["Objetivo marcado"] = {
288037,
288038,
},
["Elemental impetuoso"] = {
288045,
},
["Lanzamiento de mascota de Bloqueo de hechizo"] = {
288047,
},
["Gotita de agua impetuosa"] = {
288052,
},
["Ferocidad desbocada"] = {
288060,
389603,
},
["En espera"] = {
288146,
288158,
288202,
302331,
},
["Acero frío y sangre caliente"] = {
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
289163,
},
["Teletransporte a punto intermedio"] = {
288096,
289886,
},
["Raíces inmovilizadoras"] = {
288108,
},
["Pico abrasador"] = {
466064,
1283541,
},
["Agilidad mental"] = {
288125,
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
["Colocar farol"] = {
288155,
288157,
288512,
},
["FURIA"] = {
288156,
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
["Marca de la tormenta"] = {
288190,
288192,
},
["Marca de los mares"] = {
288191,
288195,
},
["Trato de Bwonsamdi cumplido"] = {
288194,
},
["Dejar de manejar cañón"] = {
288208,
},
["Ritual de ritos de muerte"] = {
288217,
328362,
},
["Suministrar explosivos"] = {
288236,
},
["Controlador de engendro de Laminaria"] = {
288245,
},
["El especial Pernolatón"] = {
288272,
},
["Fuga de vapor"] = {
288271,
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
["Terreno ártico"] = {
288408,
288409,
288510,
},
["Panel suelto"] = {
288299,
},
["Huesos rebosantes"] = {
288306,
288316,
288318,
},
["Forzar a creador demoníaco a montar sobre mí"] = {
288310,
430386,
1287920,
},
["Propagador de peste"] = {
288314,
},
["Arreglando teletransportador"] = {
288326,
},
["Zarpa cortante de Kimbul"] = {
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
["Rayo glacial"] = {
288347,
288400,
300083,
},
["¡Pila goren!"] = {
288346,
},
["El especial Pernolatón listo"] = {
288362,
},
["Devastación umbría"] = {
288381,
288382,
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
390196,
},
["Invocar almafatal"] = {
288435,
},
["Establecer cordura"] = {
288439,
},
["Caída de hielo"] = {
288479,
288484,
337415,
},
["Invocar a Kelsey en el tanque"] = {
288448,
},
["Golpeando el yunque"] = {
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
["¡Liberad el almafatal!"] = {
288478,
},
["Dar madera"] = {
288490,
},
["Expulsión de llamas"] = {
288491,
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
1232106,
},
["Cancelar hechizos del almafatal"] = {
288514,
288568,
},
["Comida de ravasaurio"] = {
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
["Fundido"] = {
1239191,
},
["Dominado por el Vacío"] = {
288550,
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
288571,
288573,
},
["Encontrar tributo"] = {
288580,
288593,
},
["Corazones"] = {
288594,
288607,
},
["Mapa de exploración de la Séptima Legión"] = {
288605,
},
["Mapa de exploración de los Defensores del Honor"] = {
288608,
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
},
["Gloria del Alba"] = {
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
["Lanza destrozadora"] = {
288665,
288799,
323056,
337124,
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
["Caída de Fuego"] = {
288717,
},
["Disolver al morir"] = {
288732,
},
["Intangibilidad"] = {
288733,
},
["Invocar fuego fatuo enfadado"] = {
288737,
288738,
},
["Protección de la Naturaleza"] = {
288744,
290056,
},
["Poder tentador"] = {
288757,
288777,
288784,
289190,
290519,
290522,
290523,
},
["Transformación caótica"] = {
388112,
},
["Tabla de olas del Bosque Nudoso"] = {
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
288804,
288839,
288841,
1295909,
1295910,
1295911,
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
["Llamar a raptor"] = {
288828,
},
["Soporte vital"] = {
288831,
},
["Cañón arrasador Mk. II"] = {
288832,
},
["Morder al gran Jerkmon"] = {
288835,
},
["Mirada depredadora"] = {
288836,
},
["Lanzar objetos"] = {
288840,
288842,
290355,
356706,
},
["Alma resucitada"] = {
288844,
},
["Hojarruna sangrienta"] = {
288845,
288846,
288847,
289347,
289348,
289349,
},
["Astucia de nigromante"] = {
1278154,
},
["Gramola de Meerah"] = {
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
["Madera de Bosque Oscuro recolectada"] = {
288871,
288881,
},
["Favor de Val'kyr"] = {
288872,
},
["Hora de la siega"] = {
288880,
288882,
},
["Simio no-muerto"] = {
288900,
},
["Simio necrótico"] = {
288902,
},
["Simio letal"] = {
288905,
},
["Horrible"] = {
288915,
},
["Tocar madera"] = {
288923,
},
["Explosión necrótica"] = {
305073,
334805,
345132,
345133,
345136,
},
["Toc, toc... toc"] = {
288931,
},
["Cordura: Reduce la cordura en la zona negativa"] = {
288932,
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
288964,
288981,
288989,
289007,
289014,
},
["Susurros crecientes"] = {
288958,
},
["Temple mental"] = {
288961,
},
["Desenredando raíces"] = {
288967,
288972,
},
["Prosperidad en el caos"] = {
288997,
288999,
},
["Mantener la cabeza fría"] = {
288985,
288988,
},
["Invocar estridador vil"] = {
288994,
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
},
["Eligiendo a Jani"] = {
289059,
},
["Invocar mono"] = {
289060,
},
["Llamada del jinete de murciélagos"] = {
289074,
289075,
},
["Invocar balista"] = {
289076,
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
["Implacabilidad inmortal"] = {
289162,
},
["Favor de la Guerrera Nocturna"] = {
289164,
},
["Subyugar a fuego fatuo"] = {
289167,
},
["Anillo de ojo de kraken de las mareas"] = {
289179,
},
["Capucha de repuesto de forestal oscura"] = {
289184,
291147,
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
},
["Guja oscura"] = {
289202,
289204,
289205,
289206,
289207,
289295,
304404,
},
["Liberar abominación"] = {
289203,
},
["Relámpago estático"] = {
1227639,
1227641,
1227642,
1227778,
1227793,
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
},
["Glifo de las mareas"] = {
289311,
},
["Explosión de salvajismo"] = {
289315,
},
["Estrategia de salida"] = {
289323,
289324,
},
["Transformador de elemental de marea"] = {
289326,
},
["Vuelo de Palanqueta"] = {
289333,
289460,
},
["Residuo de maná"] = {
289336,
289338,
},
["Glifo del Despertar de la Tormenta"] = {
289351,
},
["Transformación de elemental de agua de Canto Tormenta"] = {
289358,
},
["Invocación pandémica"] = {
386759,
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
["Muro de sufrimiento"] = {
289389,
289390,
289397,
289399,
289407,
289414,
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
["Carga de la muerte"] = {
289423,
444010,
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
1309845,
1315058,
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
["Interact  (Summon Honorbound War Wolf WAT)"] = {
289477,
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
},
["Lustre incandescente"] = {
289523,
289590,
},
["Luminosidad incandescente"] = {
289524,
},
["Caja de música de los Valiente"] = {
289532,
},
["Bufé de desayuno de Colmillo Dorado"] = {
289534,
290762,
},
["Cuenco de pez globo brillante"] = {
291106,
291121,
291122,
},
["Dragón oculto"] = {
289542,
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
["Establecer escala en escala maestra"] = {
289580,
},
["¡Por el Rey!"] = {
289596,
290352,
},
["Salida de emergencia"] = {
289616,
1221540,
1222883,
1222887,
1271709,
1279785,
},
["Pescando al grande"] = {
289624,
},
["Inmunidad de victoria de aturdibot"] = {
289630,
},
["Escudo de chispas"] = {
289644,
},
["Controlador de ataque de rondador"] = {
289646,
},
["Amplificación de electrochoque"] = {
289699,
},
["Interactuar (invocar vociferador celeste)"] = {
289706,
},
["Paracaídas goblin"] = {
289724,
},
["Inspiración de Broadside"] = {
289736,
289770,
289775,
},
["Campo defensivo"] = {
289742,
},
["Peón con vida"] = {
289773,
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
["Grong a la carrera"] = {
289819,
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
["Tormenta de joyas"] = {
289864,
289867,
},
["Maestro lancero"] = {
289869,
},
["Técnica refinada"] = {
289872,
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
["Teletransporte al reino de los espíritus"] = {
289992,
},
["Cordura: Perder cada segundo"] = {
289995,
},
["Bulbo volátil"] = {
289999,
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
},
["Cancelar Vuelo de Palanqueta"] = {
290034,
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
["Encierro de Luz"] = {
290093,
290096,
290100,
290101,
290102,
290103,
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
},
["Enfocar luz"] = {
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
["Dale al tambor"] = {
290123,
},
["Receta: martillo de herrería de Khaz'goria"] = {
290124,
},
["Petardo Orgullo del león"] = {
300368,
307956,
},
["Transmutador etéreo"] = {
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
},
["Florecimiento pleno"] = {
421419,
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
290235,
},
["Marcar al maestro como retirado"] = {
290238,
},
["Senda dorada"] = {
290244,
},
["Regalo ancestral"] = {
290254,
290641,
},
["Jinete de meca"] = {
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
290283,
},
["Furia de la Guerrera Nocturna"] = {
319712,
338295,
},
["Corona de opulencia"] = {
290334,
},
["El sabor de la victoria"] = {
290337,
290340,
},
["Wear Winter Veil Hat, Red, Citizens Brigade [DNT]"] = {
290344,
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
290397,
},
["Bazofia antimagia"] = {
290374,
},
["Bendición de las flores"] = {
290376,
},
["Ira temeraria"] = {
290377,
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
["Legado de los Shu'halo"] = {
290470,
291621,
},
["Morcilla de Boralus"] = {
290471,
},
["Modificador de bloqueo"] = {
290475,
},
["Juego de té aojador"] = {
290790,
291140,
291141,
},
["Espectral"] = {
290506,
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
},
["Flag Quest - Battletorn Blue"] = {
290520,
},
["Impactronador 5000"] = {
290524,
290560,
},
["Disminuido"] = {
290556,
},
["Piezas que faltan"] = {
290576,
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
300892,
},
["Arma 4"] = {
290611,
},
["Repotenciador de robot"] = {
290594,
298667,
},
["Corazones flotantes"] = {
290620,
333622,
382291,
},
["Prisión de piedra"] = {
353983,
1304171,
},
["Descomposición propagadora"] = {
332125,
},
["Aullido debilitante"] = {
290626,
},
["Lanzador de fuegos artificiales de azerita"] = {
291134,
},
["Tierra"] = {
290630,
405656,
405657,
},
["Recibir espada"] = {
290633,
},
["Estandarte de guerra de llamamiento"] = {
291080,
291082,
291083,
291087,
291098,
291101,
291138,
291139,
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
["Energía limitada"] = {
290888,
},
["Asiento de la prueba"] = {
290891,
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
["Selección de espíritu"] = {
290973,
},
["Invocar Colisión de muro"] = {
291059,
291219,
},
["Corrosión de muerte"] = {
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
["Lentes sintéticas imbuidas"] = {
291089,
},
["Gafas entrelazadas imbuidas"] = {
291091,
},
["Lentes bifocales biónicas imbuidas"] = {
291093,
},
["Óptica ortogonal imbuida"] = {
291095,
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
["Cargado de electricidad"] = {
291196,
401223,
},
["Agenda de construcción: Estación de carga 1"] = {
291197,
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
["Donar célula de energía (1) - Estación de carga 1"] = {
291216,
},
["Té de azerita"] = {
291221,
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
["Donar célula de energía (1) - Equipo de excavación 1"] = {
291385,
},
["Invocar a Darius"] = {
291389,
291390,
292331,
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
291438,
409613,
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
291475,
291476,
291477,
291479,
291480,
},
["Ataque maestro"] = {
291481,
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
},
["Perla de sangre"] = {
291510,
},
["Lanzando"] = {
291785,
307894,
307895,
308175,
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
["Defendiendo a MADRE"] = {
291518,
},
["Cancelar defensa de MADRE"] = {
291519,
},
["Trampa de chatarra"] = {
291524,
291554,
396650,
},
["Client Scene - Intro - Fade In/Out"] = {
291541,
},
["Dejar el libro"] = {
291543,
291546,
},
["Ruptura de tormenta"] = {
291558,
374621,
374622,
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
["Invocar orbe de plasma"] = {
291837,
},
["Daño autoinfligido 1%"] = {
292292,
},
["Recalibración"] = {
296243,
302377,
302378,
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
292064,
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
306001,
306004,
306010,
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
["Seguir a Shaw"] = {
292145,
},
["Crear clon de Nola"] = {
292147,
},
["Reproducir escena ZDB"] = {
292153,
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
["Disfraz de Junkrete"] = {
292189,
},
["Quedarse quieto"] = {
292198,
},
["Marcar a actores"] = {
292202,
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
292261,
},
["Lanzar caparazón de tortuga"] = {
292263,
292287,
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
292353,
292367,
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
},
["Abrazo de Bwonsamdi"] = {
292360,
},
["Abrazo de Pa'ku"] = {
292361,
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
["Caparazón férreo"] = {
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
},
["Zapar"] = {
292649,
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
467787,
467788,
},
["Donar monedas (75) - Tutorial para Equipo de excavación"] = {
292676,
},
["Marra de pieles atronadoras"] = {
293073,
},
["Apurar misión"] = {
292688,
},
["Campo de invalidación"] = {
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
374292,
1287705,
},
["Delitha cierra el portal"] = {
292765,
},
["Una puntada a tiempo - Delitha arregla la falla"] = {
292766,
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
["Reinicio del temporizador"] = {
292809,
},
["Migración de cangrejos"] = {
292811,
},
["Aura cosmética de Delitha"] = {
292814,
},
["Volar con Plumas"] = {
292819,
292827,
},
["Sacudida mental"] = {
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
["Cofre de arsenal"] = {
293018,
},
["Dádiva inmortal de Azeroth"] = {
293019,
294650,
294653,
294655,
295872,
298080,
298081,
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
303846,
308205,
347943,
352100,
},
["Robustez de Obleron x3"] = {
293027,
},
["Resguardo inquebrantable"] = {
299544,
},
["Invocación de la Patrona de la Vida"] = {
299520,
299521,
},
["Sentencia de Mecandria"] = {
293033,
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
["Ardilla amedrentada"] = {
293051,
},
["Ataque frenético"] = {
293052,
},
["Espinazo de raptor"] = {
293053,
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
293577,
293578,
},
["Rastro de fuego"] = {
293594,
},
["Comunión con Elune"] = {
293603,
},
["Esencia de ira"] = {
293614,
293615,
},
["Oxigenación automática"] = {
293620,
},
["Agitar el agua"] = {
293656,
},
["Autonomía neural"] = {
293664,
},
["Chispa invasora"] = {
293666,
293830,
293835,
293841,
},
["Desaparición de óculo"] = {
293668,
},
["Hoja de cadenas"] = {
293670,
},
["Gafas de peces secretos"] = {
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
["Corrupción oscura"] = {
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
["Devoramoco 1 alimentado"] = {
293828,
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
["¡Aumento!"] = {
293862,
},
["Comunión con la Madre Tierra"] = {
293864,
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
["En el arsenal"] = {
293950,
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
["Frenesí de golpes"] = {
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
["Robot muerto"] = {
294054,
},
["Teletransportarse fuera del Camino del Sueño Esmeralda"] = {
294057,
},
["Cohetes altamente explosivos"] = {
294098,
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
294095,
294099,
},
["Exceso de energía"] = {
1292280,
1297959,
1297965,
},
["NRGIA-100 - Daño periódico"] = {
294097,
},
["Desangrado"] = {
294100,
328897,
},
["Mandíbulas metálicas"] = {
294107,
298894,
331548,
},
["Sellar fisura"] = {
294116,
294118,
294125,
294132,
294595,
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
},
["Poderío primigenio: rapidez del gato"] = {
294142,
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
["Portal a la realidad"] = {
294166,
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
["Comprobación de babosa hambrienta"] = {
294182,
},
["Ranura de barra 01"] = {
294184,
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
["Corriente de vapor encubridora"] = {
294198,
294201,
294212,
294215,
294267,
294270,
294272,
},
["Curar dragones"] = {
294204,
294210,
300294,
},
["Tintineo"] = {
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
["Protocolo Dorsacerado"] = {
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
294710,
294712,
295535,
295538,
},
["Velocidad rasante"] = {
294264,
338395,
},
["Llevar cajón (gnomo)"] = {
294281,
},
["Salto con garras"] = {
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
294541,
294993,
295002,
297100,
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
["Invocar a ancestro jefe"] = {
294352,
294357,
294358,
294359,
},
["Pececillos en lata"] = {
294360,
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
["Volviendo a crecer"] = {
315437,
},
["Llevar a casa"] = {
294381,
295555,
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
439838,
449804,
454316,
1219640,
},
["Hidrofilia"] = {
294396,
},
["Tromba discordante"] = {
294401,
294402,
},
["Orbe de terminal"] = {
294410,
},
["Terraburón G99,99"] = {
294420,
},
["Arrastrar a Sangrojos"] = {
294425,
294474,
},
["Invocar huargen"] = {
294426,
301798,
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
["Amenaza detectada"] = {
294455,
294739,
294740,
401078,
},
["Adornar"] = {
294459,
294467,
},
["A rastras"] = {
294461,
317436,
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
},
["Objetivo disponible"] = {
294489,
294490,
344516,
},
["Clamor"] = {
391572,
},
["Invocar brinquitos"] = {
294501,
},
["Lanzar melones"] = {
294511,
},
["Invocar a vendedor"] = {
294512,
},
["Rasgadura oscura"] = {
473629,
},
["Refuerzos obsidiana"] = {
294525,
},
["Caballo de la Alianza"] = {
294529,
296275,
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
["Tormenta de llaves"] = {
294554,
294556,
294558,
},
["Mantener: Cuerno de Ébano"] = {
294555,
},
["Varilla para buscar agua"] = {
294562,
344590,
348708,
},
["Presencia rejuvenecedora de Mylune"] = {
294567,
},
["Día uno"] = {
294570,
},
["Controlador de sala de portal"] = {
294574,
},
["Camino de falla"] = {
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
303842,
347944,
352102,
},
["Salto de Hati"] = {
294580,
},
["¡Fallo!"] = {
294585,
321458,
378954,
391407,
1222639,
1226243,
1263851,
},
["Vientos de Obleron"] = {
303844,
347945,
358020,
},
["Talismán de Obleron"] = {
303845,
347946,
},
["Fuego eléctrico"] = {
294599,
294613,
298355,
},
["Recuerdos de Obleron"] = {
303847,
347947,
},
["Recuerdos de Obleron x3"] = {
294604,
},
["Alterando"] = {
294606,
},
["Charco letal"] = {
294608,
294618,
294647,
295007,
298681,
308159,
},
["Veneno de Obleron"] = {
303843,
347948,
358015,
},
["Veneno de Obleron x3"] = {
294611,
},
["Teletransporte desde la Guarida de Neltharion (gesta del CdA)"] = {
294621,
295059,
},
["Crear consumible"] = {
294624,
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
["Invocar carroñero dragabasura"] = {
294644,
},
["Bruto preparado"] = {
294646,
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
["Doma a Hati"] = {
294672,
},
["Crecimiento radiante"] = {
294683,
},
["Forzar lanzamiento de objeto del juego"] = {
294690,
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
295285,
},
["Nido"] = {
294716,
366625,
367446,
},
["Imbuir Corazón de Azeroth"] = {
294718,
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
},
["Guanteletes de placas de Combatiente déspota"] = {
294751,
},
["Grebas de placas de Combatiente déspota"] = {
294754,
},
["Escudo de Combatiente déspota"] = {
294757,
},
["Guardarrenes de placas de Combatiente déspota"] = {
294760,
},
["Guardabrazos de placas de Combatiente déspota"] = {
294763,
},
["Alfanje de Combatiente déspota"] = {
294766,
},
["Golpeacubiertas de Combatiente déspota"] = {
294769,
},
["Hoja de hechizo de Combatiente déspota"] = {
294772,
},
["Faca de Combatiente déspota"] = {
294775,
},
["Arma de asta de Combatiente déspota"] = {
294778,
},
["Cetro hechicero de Combatiente déspota"] = {
294781,
},
["Descombobulador de Combatiente déspota"] = {
294784,
},
["Destructor de tormentacero de Combatiente déspota"] = {
294787,
},
["Vasija con grabados de Combatiente déspota"] = {
294790,
},
["Bastón intuitivo de Combatiente déspota"] = {
294793,
},
["Botines de cuero de Combatiente déspota"] = {
294796,
},
["Guanteletes de cuero de Combatiente déspota"] = {
294799,
},
["Leotardos de cuero de Combatiente déspota"] = {
294802,
},
["Guardarrenes de cuero de Combatiente déspota"] = {
294805,
},
["Guardabrazos de cuero de Combatiente déspota"] = {
294808,
},
["Botines de malla de Combatiente déspota"] = {
294811,
},
["Guanteletes de malla de Combatiente déspota"] = {
294814,
},
["Leotardos de malla de Combatiente déspota"] = {
294817,
},
["Guardarrenes de malla de Combatiente déspota"] = {
294820,
},
["Guardabrazos de malla de Combatiente déspota"] = {
294823,
},
["Arco de Combatiente déspota"] = {
294826,
},
["Capa de satén de Combatiente déspota"] = {
294829,
},
["Botas de satén de Combatiente déspota"] = {
294832,
},
["Mitones de satén de Combatiente déspota"] = {
294835,
},
["Pantalones de satén de Combatiente déspota"] = {
294838,
},
["Cinturón de satén de Combatiente déspota"] = {
294841,
},
["Brazales de satén de Combatiente déspota"] = {
294844,
},
["Concha terránea"] = {
294849,
},
["Máquina plantada"] = {
294850,
},
["Silenciador"] = {
294852,
},
["Activar planta"] = {
294853,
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
},
["Chispas de avería"] = {
300156,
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
294910,
294919,
294920,
294922,
300012,
300013,
},
["Hati"] = {
294923,
},
["Ánima de la Muerte"] = {
294945,
294946,
295306,
295307,
},
["Disparo pesado"] = {
294927,
},
["Perla de maná inestable"] = {
294935,
294965,
294979,
295003,
295004,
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
},
["Montón de pegote apestoso"] = {
294967,
},
["Huyendo"] = {
388103,
465224,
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
["Mermelada de medusa"] = {
294986,
},
["Soltar piezas de repuesto"] = {
294987,
294988,
},
["Trasto"] = {
294989,
},
["El Crisol"] = {
294996,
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
["Sobrecargado de azerita"] = {
295019,
299990,
302922,
},
["Mirando"] = {
295022,
},
["Susto de herrero"] = {
295033,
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
["Invocar océano hipercomprimido"] = {
296238,
424067,
424071,
},
["Toque de lo eterno"] = {
295046,
295048,
295098,
295119,
295129,
295308,
299984,
299988,
},
["Sanar herida"] = {
295052,
296708,
302868,
391310,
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
["Faltriquera de fantasmagorías"] = {
295072,
},
["Cartera de fantasmagorías"] = {
295073,
},
["Sangrevida"] = {
295117,
295132,
295137,
295166,
298627,
299333,
305694,
},
["Nube de fantasmagoría"] = {
295080,
295081,
295083,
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
["Neutralizar amenaza"] = {
295128,
295130,
},
["Vitalidad reforzada"] = {
295134,
},
["Tromba sobrecogedora"] = {
295138,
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
295167,
295221,
},
["Resonancia del Vetamundo"] = {
295206,
295210,
298628,
299334,
313310,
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
},
["Agenda de construcción: Torreta de llamas 2"] = {
295191,
},
["Agenda de construcción: Torreta de llamas 3"] = {
295192,
},
["Pacto imperecedero"] = {
295608,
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
["Esencia del iris de enfoque"] = {
295253,
},
["Marea anegadora"] = {
295280,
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
298094,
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
["Teletransporte a las Cámaras Escarlata"] = {
449426,
473445,
473560,
},
["Reverberación aplastante"] = {
295332,
300817,
304829,
},
["Invocar guardián - Registrador de derramamiento de sangre"] = {
295344,
},
["Invocar guardián mantenido - Registrador de derramamiento de sangre"] = {
295345,
},
["Frío desbordante"] = {
295348,
},
["Moliendo"] = {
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
295376,
295377,
295378,
295379,
295380,
299349,
299353,
},
["Lanza de olvido"] = {
295392,
},
["Impacto de escudo de tierra"] = {
295407,
},
["Obsequio insidioso"] = {
295408,
295504,
295505,
297572,
},
["Resguardo de marinero"] = {
295423,
},
["Veneno desbordante"] = {
295421,
},
["Teletransporte: Gol Koval"] = {
295424,
},
["Aparición entintada"] = {
295448,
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
["Vigor efímero"] = {
295431,
},
["Detector de robot llave"] = {
295434,
},
["Recuperando arpón"] = {
295435,
},
["Atadura mental"] = {
295498,
295539,
295550,
},
["Dolor fantasma"] = {
296154,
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
["Rey de la montaña"] = {
295470,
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
["Powen"] = {
295549,
},
["Escarbar en el pasado - Zooey Tintapiñón - Colocar libro"] = {
295551,
},
["Semental espíritu"] = {
295556,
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
296415,
},
["Cofre de Las Fauces"] = {
295627,
295628,
295629,
295630,
},
["Saqueo"] = {
295637,
362928,
},
["Equipar escudo"] = {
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
["Elegir 3 armas"] = {
295665,
},
["Visión ardiente de N'Zoth"] = {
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
467233,
467286,
467287,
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
},
["Sangre venenosa"] = {
295796,
},
["Preocultar IU"] = {
295801,
},
["Escena intermedia cancelada, activar todo"] = {
295806,
},
["Pulso conductivo"] = {
453041,
},
["Corriente voltaica"] = {
298413,
298421,
305048,
305857,
307167,
307224,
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
299354,
299357,
302352,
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
295869,
295870,
},
["A Test of Quills - Update Interactions"] = {
295868,
},
["Escoltar al guardia"] = {
295876,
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
["Fluido brillavalva"] = {
295949,
},
["Purificar área"] = {
295960,
},
["Égida desmoronada"] = {
308204,
},
["Destruir escrito"] = {
295970,
},
["Expedición en girocóptero - salir y empezar"] = {
295972,
},
["Soldadura"] = {
295982,
295984,
},
["Machaque terrestre"] = {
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
["Clima lluvioso"] = {
296026,
},
["Recargar cristal"] = {
296027,
},
["Ataque relámpago de conquistador"] = {
296438,
},
["Arconte de justicia"] = {
296441,
},
["Caparazón guardián"] = {
299542,
},
["Barrido vencedor"] = {
296437,
},
["La marea creciente"] = {
299523,
},
["Pulso oscuro"] = {
296052,
},
["Descontrolado"] = {
296080,
301491,
303540,
1216193,
},
["Artificio del tiempo"] = {
299518,
299519,
},
["Fractura mental"] = {
296084,
},
["Aprender Doble empuñadura"] = {
296088,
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
["El pozo de la existencia"] = {
298305,
298346,
298348,
298349,
299530,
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
296145,
},
["Depósito de osmenita"] = {
296147,
296149,
},
["Explosión de conducto"] = {
299957,
299960,
299961,
299962,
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
["Misil de metal poco común (piezas de repuesto) 1"] = {
296171,
},
["Lanzar baya"] = {
296174,
1255235,
},
["Llevar barrica (azerita) en cuclillas"] = {
296175,
},
["Carga de fuego"] = {
445209,
445210,
445211,
445214,
},
["Llevar azerita en cuclillas"] = {
296180,
},
["Misil de metal poco común 1"] = {
296187,
296311,
},
["Llevar pila de bombas en cuclillas"] = {
296188,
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
["Esencia de corazón"] = {
296208,
298554,
},
["Explosión azul"] = {
296209,
},
["Robot centinela"] = {
296218,
296219,
296227,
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
299559,
299560,
},
["Explosión verde"] = {
296224,
},
["Jugo"] = {
296226,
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
296897,
},
["Impulso de La ayuda de un hermano"] = {
296256,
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
["Invocar elementales corruptos"] = {
296283,
296293,
296312,
},
["Invocar botón"] = {
296285,
},
["Acumulación de ira"] = {
296289,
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
["¡¡Eyectar!!"] = {
296308,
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
298130,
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
["Aullido de furia"] = {
296356,
},
["Explorando el palacio"] = {
296360,
300994,
303749,
305280,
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
["Teletransporte: Nazjatar"] = {
296394,
299868,
305017,
305019,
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
["Invocar hidromántico sangraleta"] = {
296425,
},
["Haciendo que quede bonito"] = {
296429,
},
["Invocar cangrejo"] = {
296431,
},
["Hoces"] = {
296436,
},
["Atadura de energía"] = {
296450,
330894,
},
["Persecución voraz"] = {
296452,
403039,
426662,
426663,
},
["Desvanecerse en la nada"] = {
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
["Greasemonkey Skysneaker - Player (Reverse Cast)"] = {
296461,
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
313892,
},
["Alteración climática local"] = {
296486,
296574,
},
["Legado de la hoja de las Sombras"] = {
313836,
},
["Legado del alto señor"] = {
313843,
},
["Legado del señor de la batalla"] = {
313857,
},
["Legado del destripador"] = {
313821,
},
["Legado del señor de la Muerte"] = {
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
["Crecimiento de coral"] = {
296534,
296554,
296556,
296569,
},
["Armadura de concha cónica"] = {
296547,
},
["PvP Rune Rejuv Visual (New)"] = {
296579,
},
["PvP Rune Berserking Visual (New)"] = {
296582,
},
["PvP Rune Speed Visual (New)"] = {
296583,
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
["Tiburón ballena exprés"] = {
296594,
305379,
},
["CLAC-371"] = {
296595,
},
["Llave maestra"] = {
296601,
1223075,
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
["Agujereado"] = {
296624,
},
["Teletransporte a Mecandria (submarino de la Horda)"] = {
296630,
},
["Tirando de vid"] = {
296639,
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
299137,
299138,
},
["Desplegar robot de negación de área"] = {
296645,
302167,
304805,
304859,
304861,
},
["Controlar vigía"] = {
296649,
296652,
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
296671,
404819,
404829,
},
["Mover barra"] = {
296666,
},
["Teletransporte a La Vorágine"] = {
296681,
},
["Teletransporte fuera de La Vorágine"] = {
296682,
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
["Separación de poderes"] = {
296716,
},
["Interact  (Summon Keeper Disc)"] = {
296720,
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
["Sheza's Prized Leather - Aggressive Faction (DNT)"] = {
296728,
},
["Erupción venenosa"] = {
1294656,
1294965,
1294968,
},
["Teletransporte: Cima de la Aguja"] = {
296730,
297103,
},
["Sanar geomántico"] = {
296749,
},
["Destruyecorduras"] = {
296756,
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
296854,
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
["Elegido del Rey del Sol"] = {
296779,
},
["Invocar a Yu'lon"] = {
296783,
},
["Mecaciclo modelo W"] = {
304162,
},
["Zapatillas de montura hinchables"] = {
296790,
296863,
301413,
},
["Favor de Chi-Ji"] = {
296793,
299726,
},
["Llama de esperanza"] = {
296794,
},
["Locura: Miedo a la oscuridad"] = {
296798,
},
["Mirada de los fervientes"] = {
296799,
},
["Invocar a Chi-Ji"] = {
296802,
},
["Confalón de batalla Ramkahen"] = {
296804,
296808,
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
["Almamuerta"] = {
296835,
},
["Barda de jinete cómoda"] = {
296837,
299293,
301411,
324735,
},
["Engranaje reparado"] = {
296845,
},
["Aura opresiva"] = {
296846,
},
["Veredicto fanático"] = {
296850,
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
["Place Wood Cover (DNT)"] = {
296919,
},
["A punto de sucumbir"] = {
296921,
},
["Abrir cámaras de crecimiento"] = {
296923,
},
["Azerita voltaica"] = {
296930,
296938,
296939,
296940,
296941,
296942,
296943,
297229,
},
["Holograma materializado"] = {
296946,
},
["Arcana latente"] = {
296962,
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
["Eco de alma"] = {
297025,
297026,
297031,
},
["Ojo perforador"] = {
297027,
},
["Orbe de muerte"] = {
297041,
297046,
297047,
},
["Mesa de alimentos nutritivos pero jugosos y apetitosos para rebeldes"] = {
297105,
},
["Estatua de marfil"] = {
297060,
},
["Elixir de Slen"] = {
297067,
},
["Suprimir a los débiles"] = {
297072,
297073,
297076,
},
["Sopa de pescado fragante"] = {
297075,
297077,
},
["\"Big Meca\" del MecaDowals"] = {
297078,
297079,
},
["Patatuela marinera"] = {
297081,
297082,
},
["Croqueta de frito abisal"] = {
297084,
297085,
},
["Bil'Tong"] = {
297087,
297088,
},
["Alforjacaídas"] = {
297090,
301409,
},
["Sangre del enemigo"] = {
297120,
297122,
298182,
298183,
298273,
298277,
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
["Talismán abandonado"] = {
297154,
},
["Varita del Vacío"] = {
297155,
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
297191,
},
["Mente perdida"] = {
297176,
302896,
316864,
316865,
319927,
322092,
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
["Incineración volátil"] = {
297202,
313271,
},
["Atar a los infieles"] = {
297207,
297211,
297214,
297221,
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
["[DNT] Charge Barrier"] = {
297235,
},
["Beso oscuro"] = {
297236,
},
["Coral regenerativo"] = {
297238,
302836,
302844,
302851,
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
["Apurar conversación"] = {
297317,
},
["Arrebato de fanático"] = {
297319,
297320,
297323,
},
["Arrebato violento"] = {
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
297546,
297547,
298184,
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
297542,
297544,
298185,
310530,
316007,
},
["Llaves de grillete"] = {
297413,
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
390530,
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
297579,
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
303121,
401493,
},
["Pellizquito"] = {
297662,
412669,
},
["Pellizco aplastante"] = {
297665,
1214246,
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
["Placas para pezuñas de paso ligero"] = {
297729,
301412,
},
["Mochila cohete de Pernoóxido"] = {
297735,
},
["Zancos acuáticos de Los Pescadores"] = {
297744,
297871,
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
1319270,
},
["Machaque de bobina"] = {
297825,
297826,
},
["Chispa potente"] = {
297831,
297832,
297851,
301947,
301949,
},
["Útiles de ladrón encantados"] = {
297833,
},
["Fusionarse"] = {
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
["Disparo de chatarra fundida"] = {
297855,
},
["Invocar Cañón de chatarra"] = {
297856,
},
["Tornillo de chatarra"] = {
297858,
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
},
["Corazón maldito"] = {
297898,
297900,
342239,
343416,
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
},
["Invocar Decretos"] = {
297960,
},
["Infestación de locura"] = {
297962,
},
["Invocar escolta kyriano"] = {
297967,
297968,
},
["[DNT] Seat Preparation"] = {
297978,
},
["Tragómetro"] = {
297980,
303051,
303232,
},
["Decreto: Última palabra"] = {
297984,
},
["Devorador de Obleron"] = {
297988,
},
["Acuerdo de celeridad"] = {
297994,
},
["Acuerdo de versatilidad"] = {
297991,
},
["Acuerdo de maestría"] = {
298001,
},
["Posición de jugador"] = {
297996,
297997,
},
["Marcar a Rupert y a Brok"] = {
297998,
},
["Acuerdo de golpe crítico"] = {
298010,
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
299411,
},
["Poder rutilante"] = {
298072,
},
["Goteo de icor"] = {
298077,
298100,
298102,
298103,
299095,
305225,
305227,
},
["Invocar a Shaw"] = {
298089,
},
["Form Ranks Hidden Safe Aura"] = {
298090,
},
["Cancelar Mantener invocación"] = {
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
["Géiser inestable"] = {
298106,
},
["Bunny Kill"] = {
298108,
},
["Jabalina"] = {
298110,
298113,
298114,
},
["Orbe de marea"] = {
298111,
298116,
},
["Orbes de relámpagos"] = {
298132,
},
["Babeado"] = {
298125,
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
374206,
374207,
},
["Caja de batalla"] = {
298137,
},
["Insignia de la Resistencia de Pernoóxido"] = {
298138,
},
["Requisa de Pernoóxido"] = {
298140,
},
["Subrutina: optimización"] = {
298141,
},
["Zin'anthid"] = {
298142,
298144,
},
["Marcar chorrobot"] = {
298145,
298216,
},
["Poción de batalla de agilidad superior"] = {
298729,
298730,
},
["Poción de batalla de intelecto superior"] = {
298741,
298742,
},
["Poción de batalla de aguante superior"] = {
298747,
298748,
},
["Poción de batalla de fuerza superior"] = {
298750,
298751,
},
["Poción de piel de acero superior"] = {
298734,
298735,
},
["Poción de reconstitución"] = {
298737,
298738,
},
["[DNT] Sausage Tracking"] = {
298162,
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
298203,
},
["Espacio de lucha"] = {
298195,
354030,
},
["¡Múrlocs a la carrera!"] = {
298206,
},
["Cubierto de cartas"] = {
298211,
},
["Un amigo gigante"] = {
298217,
298361,
},
["Controlador de decreto"] = {
298218,
},
["Poción de proximidad potenciada"] = {
298726,
298727,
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
298744,
298745,
},
["Lanza cargada"] = {
298320,
298422,
301078,
321009,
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
["[DNT] Chowdown Vision"] = {
298335,
},
["Moco bioluminiscente"] = {
298336,
},
["Machacar robot"] = {
298345,
},
["Recuerdo de sueños lúcidos"] = {
298357,
298376,
298377,
299372,
299374,
300120,
303399,
303412,
},
["Luz bioluminiscente"] = {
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
["[DNT] Reset Chowdown"] = {
298392,
},
["Indulgencia oscura"] = {
298394,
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
["Aplastamiento de huevo"] = {
298426,
},
["Salpique amniótico"] = {
298465,
305246,
},
["Genialidad del maquinista"] = {
300693,
300718,
300761,
300762,
300769,
},
["Restauración oceánica"] = {
298437,
298512,
300786,
},
["Multiplicador de fuerza"] = {
300690,
300691,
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
298455,
298456,
298457,
},
["Protección del maestro manitas Sobrechispa"] = {
298454,
},
["Bombardeo de Gazlowe"] = {
298460,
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
["Agotamiento eterno"] = {
298508,
298509,
},
["Favor del Vuelo Azur"] = {
298519,
},
["Muda del criadero"] = {
298522,
298525,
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
["Poderío del Quiebramundos"] = {
298568,
},
["Energizar resguardo antiguo"] = {
298567,
},
["Alma drenada"] = {
298569,
},
["Arma basura trogg 4"] = {
298570,
},
["Tormenta tectónica"] = {
298572,
},
["Lanza de escarcha"] = {
299414,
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
["Mirada de Zharessa"] = {
298599,
299413,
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
["Runa vantus: Za'qul, Presagista de Ny'alotha"] = {
298637,
298646,
},
["Marea restauradora"] = {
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
["Megadisparo eléctrico"] = {
304465,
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
385971,
385974,
386544,
387691,
396817,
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
298842,
298843,
},
["Frasco de profundidades infinitas superior"] = {
298846,
298847,
},
["Frasco del vasto horizonte superior"] = {
298850,
298851,
},
["Frasco de la resaca superior"] = {
298853,
298854,
},
["Palpos lacerantes"] = {
298857,
312258,
},
["Caldera mística superior"] = {
298860,
298862,
298863,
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
298963,
},
["Arrancar"] = {
299112,
410285,
410287,
460156,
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
},
["Vientos de la Resistencia"] = {
298910,
},
["Choque de arrabio"] = {
298911,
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
["Resistencias electromagnéticas"] = {
298950,
},
["Vendaval envolvente"] = {
298951,
},
["Frenesí de la bestia"] = {
298954,
},
["Erupción cáustica"] = {
358058,
358059,
358060,
373927,
395363,
449033,
449034,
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
["Musleras de osmenita"] = {
298998,
},
["Faja de osmenita"] = {
299001,
},
["Lentes sintéticas abisales"] = {
299004,
},
["Gafas entrelazadas abisales"] = {
299007,
},
["Lentes bifocales biónicas abisales"] = {
299010,
},
["Óptica ortogonal abisal"] = {
299013,
},
["Anillo de ojo de leviatán"] = {
299016,
},
["Botas de cuero pulido"] = {
299019,
},
["Leotardos de cuero pulido"] = {
299022,
},
["Botas de riscoescama"] = {
299025,
},
["Grebas de riscoescama"] = {
299028,
},
["Guantes de tejido marino dorados"] = {
299031,
},
["Calzones de tejido marino dorados"] = {
299034,
},
["Salir rodando"] = {
299037,
299043,
398085,
405950,
},
["Construction - Gears Visual - Flame Turret"] = {
299044,
},
["Construction - Gears Visual - Launch Pad"] = {
299045,
},
["Análisis de trayectoria"] = {
299054,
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
["Generador de agujeros de gusano: Kul Tiras"] = {
299105,
},
["Generador de agujeros de gusano: Zandalar"] = {
299106,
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
["Sustitución de animación: gnomo"] = {
299136,
},
["Escanear bancos de datos"] = {
299143,
},
["Inmune"] = {
347865,
1310611,
},
["Shadowy Ghost Visual State, Purple"] = {
299145,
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
},
["Machaque de arena"] = {
299169,
},
["Combina medusas"] = {
299176,
299177,
},
["¡Estrujar!"] = {
299182,
},
["Visión de N'Zoth"] = {
306114,
307237,
307254,
308880,
318448,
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
299197,
},
["Hoja zarandeadora"] = {
299192,
},
["Poder de la niebla"] = {
299196,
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
305387,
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
["Asado"] = {
299284,
},
["Fundido a negro de reubicador temporal"] = {
299285,
},
["Placas para pezuñas aligeradas con monelita"] = {
299291,
},
["Ondulación en el espacio"] = {
302731,
302732,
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
["Fog Cloud [DNT]"] = {
299390,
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
["Salir del humo"] = {
299420,
},
["Deslizamiento eléctrico desde el humo"] = {
299422,
},
["Tromba helada"] = {
300552,
300553,
300554,
300555,
},
["Decreto protegido"] = {
299440,
},
["Totem Of Concealment Area Trigger Cancel [DNT]"] = {
299442,
},
["[DNT] Despawn Stalker"] = {
299446,
},
["Mejoras de Terremoto"] = {
299454,
},
["Protocolo de desensamblaje"] = {
299457,
301990,
},
["Estatua mogu"] = {
299461,
},
["Hojas Arcanas"] = {
299468,
299470,
},
["Tajo destripador"] = {
299474,
},
["TRANQUI"] = {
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
["Pergamino de poder desatado"] = {
299569,
299576,
299577,
299589,
299693,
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
["Disparar granadas sin control"] = {
299654,
299655,
},
["Técnica de minería: veta de osmenita (rango 3)"] = {
299659,
306363,
306364,
},
["Contrato: Ankoan"] = {
299666,
299667,
},
["Contrato: Desencadenados"] = {
299669,
299670,
},
["Alimentación acuosa"] = {
299663,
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
},
["Puñalada profunda"] = {
299750,
},
["Lanza con ganchos"] = {
299751,
299799,
},
["Aura de acechador de las profundidades"] = {
299754,
304212,
},
["Tejebaile"] = {
299756,
304225,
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
["Pilón final"] = {
299817,
299916,
},
["Transformación de lobo"] = {
299823,
},
["Soltar red"] = {
299827,
},
["Ráfaga glacial"] = {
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
["Claridad celestial"] = {
299849,
},
["Invocar a Xuen"] = {
299852,
},
["Línea de visión"] = {
299860,
299862,
},
["Aumento de aventurero avanzado"] = {
299864,
},
["Trampa mental"] = {
304342,
304343,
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
["Aplicar descanso"] = {
299902,
344344,
384058,
1283251,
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
["Reunir a los sangraleta"] = {
299967,
299972,
299976,
299978,
},
["Hoja zumbante"] = {
299979,
299983,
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
["Mount Construction Tracking Quest 1 (no Phase Shift) (Right Bot Job)"] = {
300021,
},
["Resistencia al ácido"] = {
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
["Estandarte de guerra de la Alianza"] = {
300922,
},
["Apoyo de Kee-La"] = {
300107,
},
["Confalón de guerra de la Alianza"] = {
300314,
},
["Corriente de ánima"] = {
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
["Aro de broca revolucionador"] = {
301886,
},
["Aro de broca protector"] = {
301884,
},
["Yelmo trogg 4 (gafas)"] = {
300130,
},
["Piedra de visión"] = {
300135,
300328,
},
["Torreta de mecanorreptador"] = {
300138,
},
["Confalón de guerra de la Horda"] = {
300925,
},
["Estandarte de guerra de la Horda"] = {
300923,
},
["Semental de mareas"] = {
300152,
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
},
["Microbot XD"] = {
300270,
},
["Diferencial perfectamente sincronizado"] = {
300271,
},
["Mochila antigravedad"] = {
300272,
303841,
},
["Torreta de bolsillo de Pernoóxido"] = {
300273,
302843,
},
["Banda de Plastatrón"] = {
300274,
302883,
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
1255474,
},
["Espuma de marea"] = {
300309,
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
["Clean Up Fight Debuffs"] = {
300376,
},
["Montar en alacielo Azur"] = {
300377,
},
["[DNT] Remove Item"] = {
300380,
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
360561,
360562,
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
359596,
359609,
359644,
360353,
361411,
361497,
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
432461,
433814,
433942,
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
444520,
444846,
446013,
449565,
450709,
451264,
455389,
455969,
456449,
459810,
459821,
459926,
459959,
460081,
462294,
462367,
462405,
462412,
463014,
463191,
463230,
463304,
463310,
463311,
463315,
464474,
464651,
465563,
465889,
465901,
467100,
468683,
468684,
468685,
468686,
468697,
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
1215762,
1216144,
1219175,
1219237,
1219719,
1220470,
1220697,
1220704,
1221760,
1221817,
1229473,
1230617,
1231427,
1231429,
1235670,
1239449,
1241849,
1243841,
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
1286451,
1287469,
1288589,
1289673,
1290460,
1291033,
1291093,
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
["Purificar corazón corrupto"] = {
300437,
},
["Velocidad de movimiento menor+"] = {
300438,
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
318389,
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
403549,
403727,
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
["Tallador de mentes"] = {
300526,
300529,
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
300653,
411394,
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
["Invocar a Shandris Plumaluna"] = {
300632,
301420,
},
["Shandris Plumaluna está cerca"] = {
300633,
301415,
},
["Pesadilla envolvente"] = {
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
["Invocar escama"] = {
300655,
300823,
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
["Alma resistente"] = {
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
["Poción de furia desbocada"] = {
300749,
300750,
},
["Summon Laser Bunny"] = {
300716,
},
["Tierra séptica"] = {
300719,
},
["Haz de disparomática giratoria"] = {
300721,
},
["Invocar guardián de Kee-La"] = {
300727,
},
["Guillotina saciada"] = {
300733,
},
["Escalada eléctrica"] = {
300740,
},
["Poción de alivio salvaje"] = {
300752,
300753,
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
["Sostener pollo"] = {
300766,
},
["Hoja del arrancavidas"] = {
300771,
347976,
},
["Olababa"] = {
300774,
300777,
300787,
},
["Acceso comprado"] = {
300790,
},
["Mareas espirales"] = {
300806,
},
["Baluarte místico"] = {
300814,
},
["Flux - Complain (JDA)"] = {
300815,
},
["La arpía atrapa a alguien de la Horda"] = {
300819,
},
["Compendio Altonato del Cataclismo"] = {
302188,
},
["Chorrobot atrapado"] = {
300838,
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
["Temporizador de recorrido de chorrobot"] = {
300886,
300950,
},
["Vaina aqir"] = {
300887,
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
["Piedrasalmuera"] = {
300918,
},
["Acuófilo"] = {
300921,
},
["Herboristería de Shadowlands"] = {
300932,
},
["Invocar robot de chatarra"] = {
300937,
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
300970,
300971,
300989,
307216,
},
["[DNT] Emerald Dragonscale"] = {
300979,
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
1234392,
1234393,
1234394,
1234395,
1234396,
},
["Choque de chispas"] = {
301002,
301004,
301005,
},
["Icor oscuro"] = {
323461,
},
["OOX-35/MG"] = {
302102,
302148,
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
},
["Mordisco negro"] = {
301121,
},
["Burbuja del Vacío"] = {
1234321,
1256022,
1256043,
},
["Preparando grifo"] = {
301139,
},
["Seguidor: Capitán"] = {
301140,
},
["Desequilibrado"] = {
301163,
301164,
318071,
},
["Repetir actuación"] = {
301244,
303126,
304409,
},
["Líneas de energía"] = {
301171,
301172,
301173,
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
["Fingir muerte permanente (quemado)"] = {
301208,
301421,
301422,
302713,
},
["Rellenar"] = {
301276,
301277,
301997,
301998,
302000,
},
["Poción de sanación abisal"] = {
301310,
301311,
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
["Manta de silla de montar Brisamarina"] = {
301378,
301403,
},
["[DNT] All Waves Complete"] = {
301390,
},
["[DNT] Wave Counter"] = {
301391,
301464,
},
["Vejiga de cuero pulido"] = {
301405,
},
["Decreto: Repetir actuación"] = {
301408,
},
["Ruedas máximas"] = {
301418,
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
322736,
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
301654,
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
["Retirar a Shandris"] = {
301577,
},
["Poción de sanación espiritual"] = {
301578,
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
["Donar: valor de los recursos (40%)"] = {
301646,
},
["Donar: valor de los recursos (16%)"] = {
301649,
},
["Donar: valor de los recursos (80%)"] = {
301650,
},
["Donar: valor de los recursos (6%)"] = {
301652,
},
["Destino desolado"] = {
301653,
301665,
},
["Colapso mental"] = {
316771,
},
["Atadura de alma"] = {
301944,
1225859,
1242867,
1242882,
1242883,
1242900,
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
},
["Cadenas de almas"] = {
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
332723,
332725,
332735,
332747,
},
["Baile con el Vacío"] = {
301819,
301847,
},
["Donar: valor de los recursos (60%)"] = {
301824,
},
["Toque de Silivaz"] = {
301825,
},
["¡Vamos a por ellos!"] = {
301827,
},
["Toque de Pashmar"] = {
301829,
},
["Hartazgo"] = {
301831,
},
["Fervor fanático"] = {
314383,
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
["Selección de música: Gnomeregan"] = {
301878,
},
["Derribo de AdE"] = {
301880,
316883,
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
302090,
302099,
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
["Limpieza de la Piedramar"] = {
302002,
},
["Cuero pulido"] = {
302007,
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
302016,
},
["Intentando reconstruir"] = {
302017,
302018,
},
["Habla con Janius"] = {
302020,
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
304757,
304758,
304759,
304760,
304761,
304762,
304763,
304766,
304768,
304770,
304771,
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
["Queen's Court Achievement Check"] = {
302054,
},
["Play RTC: Magni, Wrathion"] = {
302057,
302058,
},
["Salva de chispatornillos"] = {
302088,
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
["¡Locura de caracol!"] = {
302163,
302168,
302174,
},
["Neri vaina esclava"] = {
302164,
},
["Baba extraña"] = {
302179,
},
["Compendio Altonato de Baluarte místico"] = {
302190,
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
["Summon Norbit Spell U.I."] = {
302220,
},
["Crecimiento maravilloso"] = {
302222,
328015,
328016,
},
["Raíces debilitantes"] = {
302251,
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
},
["Furia de la Reina"] = {
302284,
440188,
},
["Partir espina"] = {
302288,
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
302311,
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
1257500,
},
["Quitar mina"] = {
302328,
},
["Moving Mine-Bot 5000 Knockback Effect [DNT]"] = {
302345,
},
["Conchas de las profundidades"] = {
302350,
302568,
},
["Campo disuasor alterador"] = {
302351,
},
["Fauces del Vacío"] = {
1292231,
1293947,
1294004,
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
["Mini-Azeroth: Izira Fielargolla"] = {
302389,
302506,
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
["Mini-Azeroth: Explosión"] = {
302401,
303143,
},
["Mini-Azeroth: Bondo Granbloque"] = {
302404,
302511,
},
["Mini-Azeroth: Robot llave"] = {
302405,
303145,
},
["Visión ciega"] = {
302406,
},
["Mini-Azeroth: Roadtrogg"] = {
302407,
302551,
},
["Base de mini-Azeroth: Mecandria"] = {
302408,
},
["Atuendo de Roadtrogg (mini)"] = {
302409,
},
["Imagen Arcana"] = {
401648,
1228033,
1228034,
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
["Mini-Azeroth: Sobrechispa"] = {
302416,
302557,
},
["Mini-Azeroth: Gazlowe"] = {
302422,
302518,
},
["Mini-Azeroth: KPU7"] = {
302423,
302559,
},
["Mini-Azeroth: Rey Mecandria"] = {
302424,
302572,
},
["Mini-Azeroth: Erazmin"] = {
302425,
302519,
},
["Mini-Azeroth: Aprietatuercas Aturuguarda"] = {
302426,
302574,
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
},
["Senda de hielo"] = {
302452,
302453,
302522,
},
["[DNT] Summon Eye Spy Whisper"] = {
302458,
},
["[DNT] Pheromone Trail"] = {
302462,
},
["Mini-Azeroth: Muerte instantánea"] = {
302464,
},
["Hurgando"] = {
302471,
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
["Furor del campo de batalla creciente"] = {
302499,
},
["Mini-Azeroth: Naeno Megachoque"] = {
302505,
302576,
},
["Picadura final"] = {
302507,
441485,
441489,
443487,
450697,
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
["Entrada de jugadores en el Vertedero de Bondo"] = {
302544,
},
["Fondo marino agrietado"] = {
302546,
},
["Zone Intro RP"] = {
302549,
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
},
["Embate del Vacío"] = {
1269079,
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
["Trofeo de la Comilona de la Fiesta de la Cerveza"] = {
302723,
302750,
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
["Dentellada de leviatán"] = {
302763,
},
["Llevando alimaña indefensa"] = {
302766,
302787,
},
["Cambiar duración de Aislamiento"] = {
302767,
},
["Desafiando la gravedad"] = {
302771,
1239219,
},
["Algas luminosas"] = {
302775,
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
["Comprobación de finalización de encuentro"] = {
302876,
},
["Aura inicial"] = {
302877,
},
["Escudo irrompible"] = {
302879,
302898,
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
1255417,
},
["Mini-Azeroth: Sapphronetta"] = {
302891,
302894,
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
468218,
469739,
469741,
469885,
469887,
471189,
473787,
1226497,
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
1257710,
1265791,
1266224,
1269327,
1270725,
1271531,
1271532,
1271533,
1272461,
1272466,
1273130,
1273149,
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
1294918,
1295255,
1318852,
1319068,
1319275,
},
["[DNT] Summon Bee"] = {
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
["Figura de Sapphronetta Tartanas"] = {
303000,
},
["Efecto de proc"] = {
303001,
},
["Corazón Arcano"] = {
303211,
},
["Leal hasta el final"] = {
303250,
303365,
},
["Mareas ondulantes"] = {
303388,
},
["Montura submarina de Nazjatar"] = {
303016,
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
333966,
336283,
336309,
336312,
1285407,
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
["Haz escalar"] = {
303097,
},
["Mini-Azeroth: Cancelar flecha"] = {
303107,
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
305313,
305314,
305315,
305331,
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
["Mini-Azeroth: Especial de Sobrechispa"] = {
303159,
},
["Escudo de coral"] = {
303160,
},
["Mini-Azeroth: Pascal-R3Y"] = {
303163,
303170,
},
["Mini-Azeroth: Ardilla"] = {
303164,
},
["Mini-Azeroth: Bestia robot"] = {
303171,
303173,
},
["Mini-Azeroth: Limpieza"] = {
303174,
},
["Vínculo eléctrico"] = {
303184,
304856,
305692,
305693,
},
["En formación"] = {
303188,
},
["Rabia abisal"] = {
303197,
303198,
455307,
},
["Omnipotencia"] = {
303212,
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
},
["Furia de señor de las mareas"] = {
303260,
},
["Invocar: warg de la muerte"] = {
303263,
},
["Visión del fin"] = {
303431,
},
["Purga de Bola de Fuego"] = {
303281,
},
["Presa del cazador"] = {
303298,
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
["Otorgar recuerdos"] = {
303317,
304950,
304994,
304995,
307687,
},
["Transportando pergaminos"] = {
303321,
},
["¡Pop!"] = {
1258150,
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
["Carga bioeléctrica"] = {
303580,
},
["Tesoro de los mares"] = {
303355,
},
["Frenesí delirante"] = {
303584,
},
["Mejora de silbato de maestro de vuelo: Nazjatar"] = {
303357,
},
["Lanza escalofriante"] = {
371853,
371855,
371856,
371857,
371862,
376306,
},
["Disparo de espinazo"] = {
303364,
},
["Salpicadura electrificada"] = {
303446,
},
["Carga liberada"] = {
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
313414,
313436,
314714,
},
["Sabiduría del vuelo"] = {
303466,
},
["Subyugar bruto"] = {
303481,
},
["Sangre de N'Zoth"] = {
303483,
307559,
},
["Asador de Junkrete"] = {
303489,
303490,
303769,
},
["Aniquilación de rocas"] = {
303497,
},
["Coral sediento de sangre"] = {
303520,
444434,
},
["Exit Mine-Bot Vehicle [DNT]"] = {
303507,
},
["Portal a las Cavernas del Tiempo"] = {
303510,
466599,
466601,
},
["Acechado"] = {
303524,
303526,
1293477,
1305863,
1306257,
1306274,
},
["Destreza de Azshara"] = {
303531,
303534,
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
["Corrientes reconfortantes"] = {
303546,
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
["[UNUSED]Remove Impediment Visual [DNT]"] = {
303561,
},
["Coral afilado"] = {
303565,
303568,
303570,
303572,
},
["Invocar: araña aterradora"] = {
303578,
303751,
},
["Residuo sanguino"] = {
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
["Arma de asta potenciada"] = {
303605,
303606,
},
["Alma persistente"] = {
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
},
["El mejor de nosotros"] = {
303626,
},
["Ponche de océano bioluminiscente"] = {
303628,
},
["Hojas imbuidas de tormenta"] = {
303677,
},
["Rellenando..."] = {
452896,
452898,
},
["Tornado crepitante"] = {
303690,
303694,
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
303723,
303724,
},
["Disparo de fuegos artificiales"] = {
303720,
},
["Aniquilación purificadora"] = {
303736,
303742,
303755,
303757,
},
["Vehículo dragón"] = {
303730,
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
["Catapulta"] = {
303789,
},
["Ejército de Azshara"] = {
303802,
306176,
306177,
},
["Plaga de llamas"] = {
303803,
303805,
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
303851,
},
["Anillo de amante maldito"] = {
303855,
304923,
304943,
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
["Flag Tracking Quest [DNT]"] = {
303884,
453564,
453565,
455046,
455047,
455048,
455049,
455051,
455053,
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
},
["Sin PE/botín"] = {
303887,
},
["Invocar: elemental de orgullo"] = {
303900,
},
["Muerte de algan"] = {
303918,
},
["Engrasado"] = {
303924,
},
["Hojas de tormenta"] = {
303935,
},
["Influencia de la sometedora"] = {
303943,
},
["Turbo de mecaperfección"] = {
303947,
},
["Mecaraña"] = {
303948,
},
["Huevos rotos"] = {
305329,
},
["Pérdida de cordura"] = {
303964,
314365,
314366,
},
["Zoatroide en incubación"] = {
305322,
305338,
},
["Crianza de medusas"] = {
305346,
},
["Regresar a la entrada"] = {
303967,
},
["Mecamachacado"] = {
303968,
},
["Pintar el aerodeslizador"] = {
303991,
},
["Mini-Azeroth: Ciencia"] = {
304001,
304003,
304004,
},
["Glifo de las Profundidades oscuras"] = {
304028,
},
["Glifo de Furia de vapor"] = {
304031,
},
["Glifo de las Olas frías"] = {
304034,
},
["Glifo de Abejas temibles"] = {
304039,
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
},
["Conductivo"] = {
304063,
},
["Drenar orgullo"] = {
304087,
},
["Actualizar registro de vehículo de reanimación"] = {
304099,
},
["Baliza de aniquilación"] = {
304106,
},
["Chatarra oxidada"] = {
304113,
},
["Drustvar Dungeon On Path Failing Check"] = {
304138,
},
["Marcar a MADRE"] = {
304181,
},
["Capón temible"] = {
304182,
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
},
["Realidad distorsionada"] = {
304241,
},
["Ojo atento de Colmillosauro"] = {
304252,
},
["Susurros apaciguadores"] = {
304274,
},
["Corrupción en estampida"] = {
304282,
304285,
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
["Mostrar bastón"] = {
304299,
},
["Botas de placas de Combatiente asombroso"] = {
304307,
},
["Guanteletes de placas de Combatiente asombroso"] = {
304308,
},
["Teletransporte fuera del Templo del Dragón de Jade"] = {
304309,
},
["Intemporal"] = {
304311,
},
["Grebas de placas de Combatiente asombroso"] = {
304312,
},
["Escudo de Combatiente asombroso"] = {
304314,
},
["Guardarrenes de placas de Combatiente asombroso"] = {
304315,
},
["Guardabrazos de placas de Combatiente asombroso"] = {
304317,
},
["Alfanje de Combatiente asombroso"] = {
304318,
},
["Golpeacubiertas de Combatiente asombroso"] = {
304320,
},
["Hoja de hechizo de Combatiente asombroso"] = {
304322,
},
["Faca de Combatiente asombroso"] = {
304323,
},
["Arma de asta de Combatiente asombroso"] = {
304324,
},
["Canal de Vacío dirigido"] = {
304326,
},
["Emanaciones cáusticas"] = {
304359,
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
["Teletransporte a Cerrotajo"] = {
304399,
305209,
},
["Tromba glacial"] = {
1239736,
1239743,
1241412,
},
["León autómata"] = {
304405,
},
["Pretora"] = {
304411,
},
["Botines de cuero de Combatiente asombroso"] = {
304412,
},
["Guanteletes de cuero de Combatiente asombroso"] = {
304415,
},
["Leotardos de cuero de Combatiente asombroso"] = {
304418,
},
["Guardarrenes de cuero de Combatiente asombroso"] = {
304421,
},
["Guardabrazos de cuero de Combatiente asombroso"] = {
304424,
},
["Botines de malla de Combatiente asombroso"] = {
304427,
},
["Guanteletes de malla de Combatiente asombroso"] = {
304430,
},
["Leotardos de malla de Combatiente asombroso"] = {
304433,
},
["Guardarrenes de malla de Combatiente asombroso"] = {
304436,
},
["Guardabrazos de malla de Combatiente asombroso"] = {
304439,
},
["Arco de Combatiente asombroso"] = {
304442,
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
["Incinerado"] = {
304464,
305034,
305037,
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
["Alga agarrada"] = {
304535,
},
["Transformación de Janius"] = {
304497,
},
["Montando en grifo"] = {
304498,
},
["Cenagal del Fin"] = {
304510,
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
["Fragmento de cordura"] = {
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
["Capa de satén de Combatiente asombroso"] = {
304565,
},
["Botas de satén de Combatiente asombroso"] = {
304568,
},
["Mitones de satén de Combatiente asombroso"] = {
304571,
},
["Pantalones de satén de Combatiente asombroso"] = {
304574,
},
["Cinturón de satén de Combatiente asombroso"] = {
304577,
},
["Brazales de satén de Combatiente asombroso"] = {
304580,
},
["Montar en carruaje de Refugioscuro"] = {
304590,
304592,
304977,
304978,
347864,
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
["Maldición de las mareas: agua oscura"] = {
304614,
},
["Repeler a un lugar seguro"] = {
304626,
},
["Disciplina Hojamarea"] = {
304627,
},
["Envoltura de barro"] = {
304661,
},
["Primera página del diario"] = {
304669,
304674,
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
},
["Visual de magia de sangre"] = {
304686,
},
["Segunda página del diario"] = {
304691,
},
["Primera y segunda páginas del diario"] = {
304694,
},
["Golpe de caracola"] = {
304698,
},
["Conocimiento abisal"] = {
304700,
316286,
},
["Conchafilada"] = {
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
304712,
},
["Eliminar picaduras"] = {
304713,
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
["Regurgitar presa"] = {
304737,
},
["Favor del cazador de magos"] = {
304739,
305458,
305460,
310549,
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
["Kill Credit: Blackwing Descent Reached"] = {
304836,
},
["Forzar reacción 2"] = {
304837,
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
},
["Arnés de buscador de Las Fauces"] = {
304915,
304916,
304918,
},
["Eliminar escombros"] = {
304935,
320425,
},
["Aparición de tormento"] = {
304937,
},
["Susurros de Azshara"] = {
304939,
},
["Fortaleza oscura"] = {
337878,
356825,
},
["Bebiendo..."] = {
304944,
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
337881,
355696,
},
["Estrago divino"] = {
312952,
326011,
375609,
1248644,
1248646,
1248659,
},
["Reemplazar"] = {
304972,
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
["Desgajador de Escarcha"] = {
305119,
},
["Llevar un jarrón"] = {
305001,
},
["Golpe de hematoma"] = {
305008,
321928,
},
["Hematoma"] = {
305009,
},
["Influencia de N'Zoth"] = {
305023,
},
["Cuernoatroz de la Mano de Plata"] = {
305032,
},
["Vientos deslumbrantes"] = {
305046,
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
["Sacatuétanos"] = {
305287,
},
["Guarda esquelético"] = {
305288,
305289,
308198,
},
["Concordia del prisionero"] = {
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
["Labrar piedra"] = {
305363,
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
305444,
},
["Criatura - Fijar maná a 10%"] = {
305448,
},
["Rastrear alma"] = {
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
305461,
305495,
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
["Misil necrótico"] = {
305573,
},
["Invocar a Myskia"] = {
305574,
},
["Campo de ritual"] = {
1307919,
},
["Invocar orbe del Vacío"] = {
305579,
312603,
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
["Viajar a La Costa Salvaje"] = {
305598,
},
["Golpe de cierre"] = {
305600,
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
["Diseminación necrótica"] = {
305622,
},
["Levitar semilla"] = {
305623,
},
["Alas negras"] = {
305663,
},
["Desaparición de la almirante Garrick"] = {
305666,
},
["Artillería explosiva"] = {
305674,
305717,
305718,
},
["Aviso de Tarragrue A"] = {
305673,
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
313269,
325345,
},
["Impacto del cambiatamaños"] = {
305721,
305724,
305742,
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
348782,
348783,
351068,
},
["Loyalist Override Aura [DNT]"] = {
305763,
},
["Unidad de carga de salto"] = {
305768,
},
["Está cerca del borde del puente"] = {
305770,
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
305825,
305828,
305829,
305854,
},
["Destructor de tormentacero de Combatiente asombroso"] = {
305860,
},
["Descombobulador de Combatiente asombroso"] = {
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
["Controlar ubicación - Eliminación lenta"] = {
305876,
},
["Pelaje meloso"] = {
305877,
},
["Bloqueo Arcano"] = {
370678,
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
},
["Vasija con grabados de Combatiente asombroso"] = {
305952,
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
["Limpieza de los dragadores están cerca"] = {
305979,
},
["Marcar dragadores"] = {
305983,
},
["Reprimenda de la Acusadora"] = {
305988,
},
["Visual de objetivo de escucha"] = {
305990,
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
["Leer piedra del pecado"] = {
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
["Atracción inevitable"] = {
306106,
},
["Mutación infecciosa"] = {
306121,
},
["Efecto de misión luctuosa"] = {
306124,
},
["Escoltar a aspirante"] = {
306130,
},
["Armadura personal X-52"] = {
307174,
313293,
313300,
313421,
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
["Exposición a la inestabilidad"] = {
306279,
},
["Teletransporte a la acusadora volando en la catedral"] = {
306286,
},
["Ritual prohibido"] = {
440306,
440324,
440326,
440606,
440680,
440754,
440913,
440914,
442239,
454778,
1291717,
1291719,
1291720,
1291776,
1291866,
1291902,
1292868,
1292871,
},
["Maná prohibido"] = {
306293,
312367,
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
},
["Marcar: Maestro de caza Puñoazote"] = {
306320,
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
["Invocar a animado desorientado"] = {
306422,
306518,
306561,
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
},
["Miembro de la curia de Bastión"] = {
306451,
},
["Elixir jeringador"] = {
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
310173,
},
["Embate espectral"] = {
306533,
306536,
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
306641,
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
["Cilicio de Denathrius"] = {
306625,
},
["Llevando baba mefítica"] = {
306630,
},
["Escudo de serenidad"] = {
306633,
},
["Llevando aceite viscoso"] = {
306636,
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
["Charco del Vacío"] = {
306643,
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
306662,
319811,
358189,
358190,
358192,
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
["Cataclismo ardiente"] = {
306948,
306949,
306956,
320817,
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
["Conversación de la acusadora"] = {
306826,
},
["Decreto elisio"] = {
312941,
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
["Regalo del Vacío"] = {
306878,
306981,
306983,
306996,
},
["Salto de babosa"] = {
306879,
335128,
},
["Mantener ritual de invocación"] = {
306880,
},
["Recolector de ánima"] = {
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
["Manto nocivo"] = {
306931,
},
["Manto entrópico"] = {
306933,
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
316197,
},
["Regalo del Vacío (mantener registros de vehículo de jugador)"] = {
306980,
},
["Bomba de demencia"] = {
316224,
},
["Membrana adaptable"] = {
306988,
306990,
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
["Estatua de warg de la muerte"] = {
307009,
},
["Puerta oscura"] = {
307029,
307043,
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
["Masa regenerativa"] = {
307058,
},
["Invocar acechapiedras"] = {
307069,
},
["Síntesis"] = {
307071,
307079,
307080,
311018,
},
["Poder de los elegidos"] = {
307116,
307141,
316009,
},
["Corcho"] = {
307078,
},
["Mutiladora terrorífica"] = {
307082,
307084,
},
["Caldera eterna"] = {
307150,
},
["Poción de agilidad espectral"] = {
307093,
},
["Poción de sombras endurecidas"] = {
307094,
},
["Poción de claridad espiritual"] = {
307095,
},
["Poción de intelecto espectral"] = {
307096,
},
["Poción de aguante espectral"] = {
307097,
},
["Poción de fuerza espectral"] = {
307098,
},
["Despertar acechapiedras"] = {
307099,
307226,
},
["Antídoto espiritual"] = {
307100,
},
["Frasco de poder espectral"] = {
307101,
},
["Frasco de aguante espectral"] = {
307103,
},
["Faltriquera de alquimista"] = {
307105,
},
["Acechapiedras controlado"] = {
307113,
},
["Aceite de núcleo sombrío"] = {
307118,
},
["Aceite de embalsamador"] = {
307119,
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
313618,
313619,
317344,
317348,
317356,
317484,
},
["Descubrir los secretos de N'Zoth"] = {
307132,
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
["Piedra de alquimia espiritual"] = {
307200,
},
["Activador de fallo de la mente colmena"] = {
307204,
},
["Diezmador Crepuscular"] = {
310225,
310237,
310238,
},
["Fallo de cancelación de propagación de jefes"] = {
307210,
},
["Muñeco de prevención de fallo de acumulación de jefes"] = {
307215,
},
["Vacío resonante"] = {
307236,
1225878,
1225879,
},
["Eco del Vacío"] = {
1239409,
},
["Rostro de sombra sepulcral"] = {
307238,
316559,
},
["Despedida completada"] = {
307239,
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
["Locura: Sanguinario"] = {
307257,
311344,
},
["Hemorragia horripilante"] = {
307270,
},
["Alma torturada encadenada"] = {
307272,
},
["Ojo crispado"] = {
307273,
},
["Ojo acechador"] = {
307276,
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
["Calia visible"] = {
307298,
},
["Extracción de ojo completada"] = {
307300,
},
["Evento de forestal"] = {
307302,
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
["Recoger a Cabeza Pétrea y sostener (lanzamiento inverso)"] = {
307324,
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
["Poción de exorcismos potenciados"] = {
307381,
},
["Poción de fuego fantasmal"] = {
307382,
},
["Poción de despertar divino"] = {
307383,
},
["Poción de fijación mortífera"] = {
307384,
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
310315,
311268,
},
["¡Perdiendo la señal!"] = {
307398,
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
312950,
},
["Proyección ilusoria"] = {
307445,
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
307561,
},
["Presencia de N'Zoth"] = {
307562,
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
["Quest - Self Stun (2 sec, Hidden)"] = {
307640,
},
["Atrapar: Impacto"] = {
307643,
},
["Sabiduría y furia"] = {
307647,
},
["Engarce de eletio"] = {
307648,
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
1314781,
},
["Foco de escenario"] = {
307770,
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
["Fragmento de arconte - Deflagración"] = {
307829,
345647,
},
["Sirviente de N'Zoth"] = {
316587,
},
["Prohibido bailar"] = {
307833,
},
["Mirada del Carcelero: Añadir puntos"] = {
307834,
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
387823,
388449,
},
["Marcar recibidores"] = {
307862,
320736,
320738,
},
["Lanza de Bastión"] = {
312957,
324497,
324499,
324500,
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
["Vínculos oscuros"] = {
307914,
},
["Reproducir escena: Llegada al árbol marchito"] = {
307916,
307917,
},
["Activadores de área de cancelación de la mente colmena"] = {
307925,
},
["Visectus - Rastrear enemigos"] = {
307928,
},
["Dragador estático"] = {
307933,
},
["Desgarrar psique"] = {
309680,
},
["Erupción umbría"] = {
307943,
307944,
308157,
1272130,
},
["Enviar evento periódico"] = {
307946,
},
["Transportando lobo"] = {
307949,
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
},
["Invocar horror suturado de acero"] = {
307979,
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
["Anomalía de ánima"] = {
308016,
},
["Caparazón quebrado"] = {
308028,
},
["Desbordamiento burbujeante"] = {
308025,
308149,
314735,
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
["Anomalía de Ánima"] = {
308041,
},
["Invocar a Corl"] = {
308047,
308048,
},
["Llevando tetera"] = {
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
308058,
},
["Llamar al maestro"] = {
308060,
},
["Golpe del maestro"] = {
308068,
},
["Invocar a Hanrax Hug'oth"] = {
308069,
308070,
},
["Barrido sepulcral"] = {
308073,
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
["Obelisco negro"] = {
308091,
},
["Evento de oleada"] = {
308092,
},
["Infierno aplastante"] = {
308097,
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
},
["Misión de vendedor de máscaras completada"] = {
308180,
},
["Piropiedra perdida"] = {
308197,
},
["Harapos de sombriforme"] = {
308202,
},
["Visual de exterminador"] = {
308213,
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
325094,
},
["Cielo oscurecido"] = {
1234044,
1234047,
1234049,
1234050,
1234051,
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
["Evento - Abominación"] = {
308353,
},
["Estirón"] = {
319366,
347526,
347527,
408303,
},
["Servir"] = {
308365,
308370,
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
311796,
},
["Abandonar la red"] = {
308372,
343937,
},
["Regeneración aberrante"] = {
308373,
},
["Conversación de vuelo"] = {
308374,
},
["Icor imbuido de Vacío"] = {
310670,
310964,
310968,
317989,
317990,
},
["Red abisal"] = {
308385,
},
["Romper grilletes"] = {
308386,
308387,
},
["Ráfaga de ánima"] = {
319457,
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
["Festín sorprendentemente sabroso"] = {
308402,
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
308438,
},
["Travesía a Los Tallos"] = {
308436,
},
["Travesía a El Anillo"] = {
308437,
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
["Ascuas de fogón"] = {
308471,
},
["Esparciendo..."] = {
308472,
},
["Añadir brazos de abominación"] = {
308473,
308477,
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
312947,
},
["Sentry In Range [DNT]"] = {
308492,
},
["Sombras inestables"] = {
422732,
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
308595,
},
["Slab (DNT)"] = {
308600,
},
["Teletransporte a la necrópolis"] = {
308619,
311805,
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
337221,
337383,
337387,
337395,
},
["Chained (DNT)"] = {
308642,
308644,
308647,
358155,
},
["Cohetes de relojería"] = {
402744,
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
},
["Jirón de demencia"] = {
308674,
308686,
308711,
308784,
308809,
},
["Hebra de pulsor magnético"] = {
308678,
},
["Escamas de Wrathion"] = {
308797,
},
["Invocar ojo de caos"] = {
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
327020,
},
["Ocultar enfoque de fabricación"] = {
308800,
},
["Golpes descerebrados"] = {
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
["Invocar al príncipe Renathal"] = {
308815,
309378,
},
["Mantener invocación: príncipe Renathal"] = {
308816,
309379,
},
["Abeja embotellada"] = {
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
["En fase mental"] = {
308842,
},
["En fase física"] = {
308843,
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
["Patada de los vientos crecientes"] = {
308863,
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
["Cuero desolado"] = {
308895,
},
["Pellejo calloso"] = {
308896,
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
["Invocar a Heirmir"] = {
308909,
308910,
352584,
},
["Devorar manifestación"] = {
309316,
},
["¡Pelota!"] = {
308919,
},
["Acebo salvaje"] = {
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
},
["Dolores agonizantes"] = {
308941,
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
["Llevando parasol"] = {
308974,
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
309000,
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
329027,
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
["Puerta mental"] = {
312127,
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
["Tambores de ferocidad mortífera"] = {
309173,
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
315163,
315222,
315224,
315263,
},
["Miel de flormarea"] = {
309298,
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
["Reconfortando"] = {
309397,
315060,
1232538,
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
},
["Templo de la Pureza elegido"] = {
309424,
},
["Marcar a Krelnor"] = {
309428,
},
["Nova de odio"] = {
309435,
309446,
},
["Glifo de Raciones fastuosas"] = {
309440,
},
["Indumentaria: vestimentas del viajero eterno"] = {
309452,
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
["Limpieza de fase personal"] = {
309517,
},
["Técnica: Glifo de Raciones fastuosas"] = {
309523,
},
["Recolección de las Tierras Sombrías"] = {
323316,
},
["Furia del primogénito"] = {
309533,
309536,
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
},
["Drenaje de ánima"] = {
309556,
309560,
315698,
315699,
335334,
335681,
341335,
},
["Salto del Pecado desbloqueado"] = {
309558,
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
["Piedra de hogar cubierta"] = {
323929,
},
["Fuerza lóbrega"] = {
323932,
},
["Gracia eterna"] = {
324200,
324202,
},
["Vigor ascendido"] = {
324224,
324226,
},
["Revelación pecaminosa"] = {
324260,
},
["Atavío del Festival de Invierno"] = {
309626,
309692,
309693,
309694,
},
["Guía celestial"] = {
324748,
},
["Pellejo calloso pesado encantado"] = {
309637,
},
["Seda lóbrega encantada"] = {
309638,
},
["Cristal eterno"] = {
309645,
},
["Prueba de Steph"] = {
309647,
},
["Polimorfia corrupta"] = {
312346,
},
["Gólem de ánima"] = {
309653,
319865,
},
["Encapsulado"] = {
309660,
311222,
},
["Regalo de las tormentas"] = {
309673,
},
["Tocar la flauta"] = {
317891,
333270,
345815,
},
["Psique desgarrada"] = {
309681,
},
["Mente ilustrada"] = {
309683,
309684,
309685,
309686,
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
["Revestimiento cáustico"] = {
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
["Dunmira recién nacida"] = {
309880,
309881,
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
348195,
},
["Ojo de N'Zoth"] = {
311454,
},
["Forzar cristal de mando"] = {
309967,
},
["Alivio de ánima"] = {
309968,
346241,
},
["Humo y fuego"] = {
309969,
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
["Engullir energía"] = {
309985,
309995,
309996,
316336,
},
["Velo de angustia"] = {
309988,
},
["Tripulación de Pistón"] = {
309989,
},
["Aureola del Vacío"] = {
312482,
},
["Máscara ignota del puente quemado"] = {
313413,
313435,
314713,
},
["Máscara ignota de la noche larga"] = {
313416,
313437,
314716,
},
["Máscara ignota de la imaginación oscura"] = {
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
310021,
},
["Escala de vínculos cargados"] = {
310020,
},
["Recogida de cápsula"] = {
310029,
},
["Amanecer"] = {
310031,
414176,
},
["Embate furioso"] = {
310032,
310033,
310103,
310104,
361204,
361208,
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
312209,
315772,
315834,
315876,
316027,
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
},
["Odio eterno"] = {
310130,
310131,
},
["Zona de descarga de cápsula"] = {
310132,
},
["Warmode Shift - Saurfang and Alliance [DNT]"] = {
310133,
},
["Aura de perro ausente"] = {
310139,
},
["Forma de alma"] = {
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
310227,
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
["Leer piedra del pecado del inquisidor Petre"] = {
310259,
},
["Leer piedra del pecado de la inquisidora Otilia"] = {
310264,
},
["Leer piedra del pecado del inquisidor Traian"] = {
310269,
},
["Leer piedra del pecado de la alta inquisidora Gabi"] = {
310275,
},
["Leer piedra del pecado de la alta inquisidora Radu"] = {
310281,
},
["Leer piedra del pecado de la alta inquisidora Magda"] = {
310286,
},
["Leer piedra del pecado del alto inquisidor Dacian"] = {
310293,
},
["Leer piedra del pecado del gran inquisidor Nicu"] = {
310300,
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
["Amenaza de paso de Wekemara"] = {
310317,
},
["Mirada del Corruptor"] = {
310319,
310320,
310321,
310334,
310433,
},
["Disfraz de D'yet"] = {
310336,
310338,
},
["Hasta arriba de cabezas"] = {
310337,
},
["Aqir ácido"] = {
310349,
},
["Murmullos de demencia"] = {
310351,
310352,
310359,
310380,
310381,
},
["Inmunidad del inquisidor"] = {
310364,
},
["Pulverización de ácido"] = {
1307485,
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
315194,
1264670,
1264678,
1264755,
},
["Diezmo de ánima"] = {
310408,
319038,
319059,
348597,
},
["Inversión: Corto de vista"] = {
310450,
},
["Inversión: No mires"] = {
310451,
},
["Armas de orden"] = {
312106,
312951,
387179,
387185,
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
["Granada cascanueces"] = {
310484,
},
["Mina terrestre de las Sombras"] = {
310485,
321346,
},
["Lanzador de boleadoras bomba"] = {
310486,
},
["Botas de redistribución de inercia"] = {
310490,
322231,
},
["Cañón codificador gravimétrico"] = {
310492,
341717,
},
["7R4MP4 D3 4LM45"] = {
310493,
330609,
},
["Cambio dimensional"] = {
310495,
},
["Electrosalto"] = {
310496,
321425,
},
["Represalias de daño"] = {
310497,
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
330038,
},
["Mira réflex infraverde"] = {
310534,
321532,
329666,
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
["Dañar a Dunmira"] = {
310559,
},
["Alkorn empeora"] = {
310560,
312863,
},
["Murmullos de traición"] = {
310563,
},
["Fulgor de Azeroth"] = {
314819,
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
},
["Cebo de serviola iridiscente"] = {
310664,
},
["Cebo de lucio platabranquia"] = {
310665,
},
["Cebo de macabijo marcado"] = {
310666,
},
["Cebo de piraña espinosa"] = {
310667,
},
["Cebo de thade elisio"] = {
310668,
},
["Caña de pescar aureolada"] = {
310669,
},
["Pesca de Shadowlands"] = {
310675,
310676,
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
["Ver recuerdo"] = {
310743,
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
["Armas cargadas"] = {
310835,
},
["Marcar trampa de Vacío"] = {
310837,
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
368466,
368714,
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
407698,
},
["Despertar con éter"] = {
310974,
310975,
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
455177,
466863,
467343,
1214694,
},
["Efectos de punto de victorias de la Alianza"] = {
311051,
},
["Defensa firme"] = {
311052,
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
319296,
319297,
324526,
327014,
328601,
336768,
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
311165,
311169,
311170,
311171,
},
["Silla ornamentada"] = {
311174,
311175,
},
["Defensor de Torghast"] = {
311180,
},
["Teletransporte reflejado a: Torre de Redelav"] = {
311183,
},
["Poderío elisio"] = {
311193,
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
},
["Confiscando..."] = {
311229,
},
["Orbe guía"] = {
311231,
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
},
["Jenafur"] = {
311289,
},
["Abominación de Bastión"] = {
311290,
343929,
},
["Tótem de campana de vísperas"] = {
312955,
},
["Cola para Costa Oscura (heroica)"] = {
311301,
},
["Inversión: Perseguido por las Sombras"] = {
311312,
},
["Conversación: Sentándose"] = {
311319,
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
311401,
},
["Emanaciones Crepusculares"] = {
311378,
311380,
},
["Sincronizando..."] = {
311384,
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
311650,
},
["Naipe de la Luna Negra de Muerte"] = {
311441,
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
["Invocar fantasmas"] = {
311511,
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
["Marca de combate"] = {
311553,
311554,
431854,
436276,
459361,
},
["Locura: Intención volátil"] = {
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
311624,
},
["Colección de Reposo"] = {
333812,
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
1260720,
},
["Niebla enjambradora"] = {
337043,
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
},
["Ayuda de dragón"] = {
311677,
397924,
},
["Jefe cultor - Acechador de arena"] = {
311679,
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
},
["Instalar cristal de mando"] = {
311702,
},
["Instruyendo..."] = {
311710,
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
["Otorgar elixir"] = {
311725,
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
["Subir a vehículo uno de Twigin"] = {
311787,
},
["Encogerse y volver a crecer (1 s)"] = {
311790,
},
["Aura de movimiento de Margarita"] = {
311793,
},
["La acusadora abandona la cripta"] = {
311797,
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
311851,
},
["Invocar a Erazmin"] = {
311854,
},
["Tripulación del asalto a la ciudad"] = {
311855,
},
["Jarra de granero"] = {
311858,
},
["Cúmulo de joyas versátiles"] = {
311859,
},
["Botín de élite corrupto"] = {
311860,
},
["Jarra de jade"] = {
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
["Ocultar identidad"] = {
312066,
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
["Condenar"] = {
312122,
317320,
337056,
},
["Intercesión"] = {
312123,
1270841,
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
["Imagen de Cámaras de los Orígenes"] = {
312171,
316265,
},
["Criptas de Expiación"] = {
312173,
},
["Wig'nit - Marcar"] = {
312184,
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
312956,
},
["Fusionar ánima"] = {
312608,
},
["Voracidad incontrolable"] = {
312329,
},
["Teletransporte reflejado a: Casa"] = {
312330,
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
470953,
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
386401,
386402,
386448,
},
["Invocar a Sha'lor"] = {
312440,
312441,
},
["Cancelar Tragado entero"] = {
312452,
312453,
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
["Como ellos mismos"] = {
312489,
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
312635,
312636,
},
["Mugre"] = {
312630,
312660,
},
["Llevando un autómata"] = {
312639,
},
["Empieza el primer acto, Xavius"] = {
312641,
},
["Enjambre voraz"] = {
443507,
1234826,
1234827,
1250079,
},
["Empieza el segundo acto, Gul'dan"] = {
312651,
},
["Apearse"] = {
312655,
},
["Provisiones estigias"] = {
312670,
312671,
312672,
},
["Empieza el tercer acto, Kil'jaeden"] = {
312675,
},
["Entre viajes (viejo, no usar)"] = {
312689,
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
},
["Réplica de conocimiento"] = {
313046,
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
314342,
321046,
333751,
348559,
},
["Extraer pesadilla"] = {
312750,
},
["Merodeador dorado"] = {
312772,
},
["Cancelar Fingir muerte"] = {
312781,
},
["Convergencia"] = {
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
336398,
377628,
377634,
401152,
},
["Desconectar de Tirna Vaal"] = {
312812,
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
},
["Reprimenda resonante"] = {
312954,
375912,
375913,
375914,
375915,
375916,
385616,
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
},
["¡Cuarto acto, adelante!"] = {
312969,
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
["Pesadilla inestable"] = {
313002,
313003,
313077,
313133,
316035,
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
["Invocar orbe solar"] = {
313023,
313028,
},
["Colmillos súbitos"] = {
313026,
},
["En deterioro"] = {
313032,
313038,
},
["Desaparición de portal del Vacío"] = {
313034,
412726,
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
331325,
},
["Aura - Interrupción de tierra/nado"] = {
313057,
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
["Ataque de enjambre"] = {
313084,
313086,
},
["Llevando púa"] = {
313098,
},
["Vial de sanación"] = {
317821,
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
},
["Golpe cacofónico"] = {
313143,
313144,
313145,
},
["\"Siempre hay margen para la mejora\" - Conversación al llegar"] = {
313147,
},
["Rayos sanadores"] = {
313151,
313152,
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
313188,
},
["\"Te observan\" Aceptar conversación"] = {
313181,
},
["En fase de emboscada"] = {
313192,
313214,
},
["Cancelar todas las auras de emboscada de Las Fauces"] = {
313196,
},
["Arrebato histérico"] = {
313199,
},
["Rebeldes en el camino"] = {
313218,
},
["Imágenes de absolución"] = {
313239,
},
["Imaginación oscura"] = {
313247,
315971,
315975,
315976,
315979,
},
["Instalación torácica"] = {
313257,
},
["Energizar terror"] = {
313262,
},
["Perdido en una pesadilla"] = {
313263,
313266,
313268,
},
["Carga colocada"] = {
313289,
329601,
329602,
},
["Puente quemado"] = {
313292,
313294,
},
["Invocar a Christy"] = {
313295,
313357,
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
323519,
334908,
334910,
353231,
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
352116,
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
["Descarga de zapador FIN"] = {
313371,
},
["Romper escombros"] = {
313375,
},
["Prestar tu juramento"] = {
313376,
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
["Botín de duelista corrupto"] = {
313412,
},
["Reactor AQUÍ"] = {
313422,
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
["Escudo indómito"] = {
315090,
},
["Peso del mundo"] = {
313449,
},
["Especial sin mecha"] = {
313450,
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
["Máscaras ignotas"] = {
313471,
1233529,
1234356,
},
["Inmunidad a la triza de Escarcha"] = {
313475,
},
["Porra goblin"] = {
313476,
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
["Conversación previa al final"] = {
313511,
},
["Cadenas de soledad"] = {
313518,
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
["Luchar con \"Anduin\""] = {
313713,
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
["Devastación abisal"] = {
313737,
313738,
313739,
313740,
313741,
313742,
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
315801,
324587,
473467,
},
["Bastón necrótico"] = {
313944,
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
["Tótem de jefe ancestral"] = {
313952,
},
["Zángano inestable"] = {
313953,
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
315964,
317819,
317827,
317855,
317856,
317858,
318568,
320347,
320612,
},
["Maldición del Vacío"] = {
313977,
},
["Destrozar puerta"] = {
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
["Aura de bloqueador"] = {
314028,
314986,
},
["Nariz afortunada"] = {
314037,
},
["Manifiesto de locura: Capítulo dos"] = {
314040,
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
314071,
314073,
},
["[DNT] Crédito de objetivo"] = {
314072,
314094,
314192,
},
["Transferencia de ánima"] = {
314076,
},
["Plaga de la tierra"] = {
314082,
},
["Marca de desensamblaje"] = {
314155,
},
["Patada de la noche sin luna"] = {
314083,
},
["Conocimiento sobre nombres"] = {
314084,
314086,
},
["Enriquecido"] = {
314087,
},
["Campana de los recuerdos"] = {
314089,
315989,
315990,
},
["Piezas útiles"] = {
314090,
314091,
314093,
314096,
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
["Orbes de demencia"] = {
314122,
314138,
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
["Fregar suelo (con cepillo y burbujas)"] = {
314143,
},
["\"Procura no explotar\" - Conversación íntegra"] = {
314145,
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
1281517,
1281760,
},
["Activador de área de mina antisabotaje"] = {
314157,
},
["Polvo de loto mortal"] = {
314163,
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
["Latigazo del pecado"] = {
314182,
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
},
["Pacto de los acechadores de almas"] = {
314247,
356263,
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
356255,
356641,
360953,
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
},
["Invocar guardaenjambre"] = {
314307,
},
["Rompeespíritus"] = {
314308,
},
["Activadores de área de cancelación de la mente colmena en Tek'ris"] = {
314313,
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
449610,
},
["Aura de logro de Drest'agath"] = {
314338,
},
["Manifestación salvaje"] = {
314339,
},
["Asfixia nociva"] = {
314347,
},
["Construir espíritu"] = {
314350,
},
["Iniciar eventos de piedrafauces"] = {
314352,
},
["Iniciar acumulaciones de piedrafauces"] = {
314353,
},
["Interrumpir conexión"] = {
314355,
},
["Reproducir escena: [ADP] Aventura del dechado de la pureza"] = {
314358,
},
["Pasos abyectos"] = {
314361,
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
314398,
351626,
351629,
351630,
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
},
["Aumento de tortuga de agua dulce"] = {
314427,
},
["Disminución de tortuga de agua dulce"] = {
314428,
},
["Fuente sanguina"] = {
314433,
314443,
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
["[INTERNAL, DNT] Limpieza de encuentros"] = {
314468,
},
["Terror torrencial"] = {
314477,
},
["Ataque de ánima"] = {
314479,
323341,
},
["Llamar a terror nocturno"] = {
314484,
},
["[DNT] Domamiedo"] = {
314495,
},
["8.3 Amenazas de N'Zoth - Jefe de mundo - Entrada de bonificación - Mogu"] = {
314500,
314501,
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
315344,
},
["Marcar ubicación de hueso sabroso"] = {
314525,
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
["Desaparición de Kael'thas"] = {
314596,
},
["Bloqueador: Sin aura de Kael'thas"] = {
314603,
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
},
["Ajustar salud (Aleatoria 1% - 5%)"] = {
314629,
},
["[DNT] Teletransporte"] = {
314632,
},
["Dejar a la Acusadora"] = {
314640,
},
["El Cruce"] = {
314642,
},
["Arenas aviesas"] = {
314659,
},
["Chispa de fuerza inquebrantable"] = {
314678,
314679,
},
["Invocar bestia de Bastión"] = {
314683,
},
["Aliento de espíritu eterno"] = {
314685,
314686,
},
["Desbloquear consola de galería"] = {
314688,
314692,
},
["Fruta puriana fermentada"] = {
314693,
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
["Engendro del Vacío"] = {
1227381,
},
["Teletransporte de Xanesh"] = {
314707,
},
["Luz solar concentrada"] = {
314719,
},
["Incrementar puntuación de fruta"] = {
314710,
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
["Bomba de hada"] = {
314765,
335706,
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
337435,
},
["Espejos de tormento"] = {
337048,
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
["Arco quiebraalmas"] = {
314814,
314815,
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
["Ataque relámpago de Fragor de las Sombras"] = {
314855,
},
["Colmillos teñidos de Vacío"] = {
314861,
},
["Torrente de veneno"] = {
314876,
},
["Portal a la locura"] = {
314877,
},
["Ola de histeria"] = {
314880,
},
["Ánima - Entrega de moneda 100"] = {
314888,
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
348134,
},
["Halo fragmentado"] = {
314920,
314922,
314930,
},
["Forma de águila"] = {
314921,
},
["Drenar núcleo de ánima"] = {
314923,
},
["Mirada del Carcelero: Oleada de almas"] = {
314932,
},
["Centinela necrótico"] = {
314934,
},
["Ataque de forja"] = {
314937,
},
["Corazón armonizador"] = {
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
["Invocar espécimen evolucionado"] = {
315045,
315047,
315048,
315049,
315050,
315051,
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
389694,
395001,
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
["Búscalo"] = {
315107,
},
["Invocar fuego fatuo de ánima"] = {
315109,
},
["Recuerdo"] = {
315116,
335967,
336285,
340429,
457305,
457321,
457876,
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
["Adentrarse en las visiones"] = {
315136,
},
["El Tarragrue está cerca"] = {
315137,
},
["Desactivar cuba de peste"] = {
315141,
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
315169,
},
["Entrar en El fin del sueño"] = {
315223,
337455,
},
["Defensas de la biblioteca"] = {
315156,
315158,
},
["Salir de El fin del sueño"] = {
337450,
},
["Construcción de espejo"] = {
315165,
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
["Crecimiento óseo"] = {
315245,
},
["Clariposas"] = {
315230,
321436,
322245,
322264,
322265,
322266,
},
["Himno de pureza"] = {
315233,
338911,
},
["Asesino"] = {
315237,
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
["Teletransporte reflejado a: Maldraxxus"] = {
315280,
},
["Teletransporte reflejado a: desde Maldraxxus"] = {
315283,
},
["Iluminar acechadores"] = {
315307,
},
["Oscurecer acechadores"] = {
315308,
},
["Brida espectral"] = {
315314,
},
["Intro del señor del diezmo"] = {
315318,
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
["Entre ceja y ceja"] = {
315341,
},
["Inicio de atrapasueños A"] = {
315343,
},
["Los natopiedra - Limpieza"] = {
315347,
},
["Ysera asesinada"] = {
315351,
315500,
},
["Cambio de montura"] = {
315356,
315357,
},
["Invocar conejo láser"] = {
315359,
},
["Observación de larión"] = {
315361,
},
["Agarre de la condesa"] = {
315365,
},
["Caravana"] = {
315368,
},
["Deflagración sagrada"] = {
315369,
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
},
["Escrito sobre delicias indescriptibles"] = {
315434,
},
["Avance alado"] = {
315441,
316845,
},
["Cuota de la muerte"] = {
324165,
337430,
},
["Extremidad abominable"] = {
323950,
335486,
335933,
383315,
431048,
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
["Llevar montura a barras"] = {
315462,
315488,
315489,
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
408851,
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
["Magistral"] = {
320253,
},
["Expeditivo"] = {
320257,
},
["Versátil"] = {
320259,
},
["Severo"] = {
320261,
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
},
["En el templo"] = {
315581,
},
["Maldición de los Cosechadores"] = {
315583,
315612,
},
["Cargado de vita"] = {
315787,
316522,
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
["Incorporando"] = {
315610,
},
["Alwin está cerca"] = {
315614,
},
["Mente aprisionada"] = {
315624,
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
["Acoplar conducto de ánima"] = {
315661,
315662,
},
["Tirar de conducto de bilis"] = {
315666,
},
["Tentáculo destrozador"] = {
315673,
315820,
},
["Cancelar conducto de ánima"] = {
315676,
},
["Favor de N'Zoth"] = {
315678,
315679,
},
["Emeni"] = {
325188,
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
},
["Saltador de almas"] = {
315729,
},
["Pureza del Alma del Mundo"] = {
315730,
316922,
},
["Cargado de Vacío"] = {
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
},
["Actualizador de estado del mundo de agonía periódica"] = {
315754,
},
["Autoridad otorgada"] = {
315755,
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
["Juicio final"] = {
315822,
315825,
315828,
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
["Alma de Emeni elegida"] = {
315883,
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
["Mirada malévola"] = {
315991,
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
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
