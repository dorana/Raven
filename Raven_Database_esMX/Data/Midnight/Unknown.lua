local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Palabra de regreso de otro"] = {
4,
},
["Suicidio"] = {
116325,
117455,
},
["Drenaje de maná"] = {
14,
},
["Autosanación sublime (PRUEBA)"] = {
24,
},
["Aturdir"] = {
131030,
},
["Unir uno mismo (TEST)"] = {
26,
},
["Invisibilidad"] = {
391028,
},
["Cargar"] = {
287039,
},
["Polimorfia"] = {
166060,
173613,
181752,
185255,
189172,
334111,
360313,
1247629,
1264209,
},
["Bola de Fuego"] = {
115324,
115325,
},
["Desterrar"] = {
177306,
},
["Forma felina"] = {
1276743,
1276807,
},
["Torbellino"] = {
223153,
1285976,
1285977,
},
["Fuego infernal"] = {
1316454,
1316455,
1316456,
},
["Sanar"] = {
120962,
},
["Despachar"] = {
467059,
},
["Frenesí"] = {
117752,
169504,
1292035,
1310722,
},
["Abriendo"] = {
287582,
287667,
287670,
287671,
287675,
287676,
287677,
287678,
287679,
287680,
},
["Teletransporte"] = {
47754,
115237,
143313,
150542,
211450,
211454,
217272,
226889,
226890,
237355,
279101,
280879,
280892,
280893,
288745,
303465,
321979,
322069,
322070,
332379,
333864,
345292,
356475,
356835,
358376,
368885,
369214,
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
430310,
430313,
430314,
430316,
461381,
1294898,
1297332,
},
["Limpiar"] = {
1240460,
},
["Detonar"] = {
117241,
},
["Deflagración"] = {
100626,
100627,
105380,
},
["Atropello"] = {
163174,
},
["Miedo"] = {
246277,
},
["Piedra de alma"] = {
201060,
},
["Disparar cañón"] = {
111530,
},
["Lanzar tierra"] = {
150076,
},
["Racha de viento"] = {
76147,
},
["Duelo"] = {
62863,
},
["Transformación"] = {
261830,
},
["Voluntad de los Renegados"] = {
412757,
},
["Llamas"] = {
424110,
},
["Sangre maldita"] = {
314206,
},
["Emboscada"] = {
271093,
271116,
},
["Fuego lunar"] = {
428545,
},
["Energizar"] = {
142645,
337889,
369100,
},
["Leer pergamino"] = {
1264575,
},
["Teletransporte a Gnomeregan"] = {
288098,
},
["Portal: Orgrimmar"] = {
345469,
},
["Radiación venenosa"] = {
1277665,
1277666,
},
["Poder Arcano"] = {
225055,
},
["Antorcha"] = {
281204,
},
["Aluvión de acero"] = {
331851,
},
["Aluvión"] = {
420955,
},
["Beber poción de sanación"] = {
129130,
415444,
},
["En fase"] = {
1284352,
},
["Bilis pútrida"] = {
338681,
},
["Crear calavera resonadora"] = {
17269,
},
["Crear polvo óseo"] = {
17270,
},
["Sufrimiento"] = {
277034,
},
["Conflagrar"] = {
120161,
},
["Enfoque"] = {
77442,
},
["Relámpago"] = {
147804,
},
["Atrapar"] = {
1265545,
},
["Disparo de puntería"] = {
131024,
},
["Cruzado"] = {
116161,
},
["Chispa"] = {
274744,
296259,
354839,
},
["Campo de polvo"] = {
48329,
},
["Detener tiempo"] = {
246058,
},
["Succión de sangre"] = {
259195,
259222,
},
["Luz luminosa"] = {
138811,
},
["Crear fragmento de alma"] = {
24827,
},
["Lanzallamas"] = {
133377,
133618,
417851,
},
["Trasladar"] = {
1252811,
1253250,
1278019,
1278020,
1278141,
1278142,
1280559,
1280561,
1280603,
1280604,
1280613,
1280614,
1280637,
1280638,
1280643,
1280644,
1280656,
1280657,
1282749,
1282752,
1282754,
1282756,
1284148,
1284156,
1284164,
1284165,
1284166,
1284167,
},
["Consumir"] = {
354890,
},
["Furia recta"] = {
150626,
169368,
},
["Criatura de pesadilla"] = {
418110,
},
["Explosión del Vacío"] = {
433974,
},
["Flotar"] = {
429473,
},
["Oleada de poder"] = {
137550,
},
["Atracción magnética"] = {
120111,
},
["Escabullida"] = {
289748,
},
["Transformar"] = {
181483,
181698,
181699,
206406,
},
["Saltar"] = {
226923,
},
["Descarga eléctrica"] = {
386031,
},
["Inhalar"] = {
122852,
},
["Ciclón"] = {
1327112,
},
["Distorsión espacial"] = {
1281444,
},
["Perseguir"] = {
106476,
106865,
118961,
},
["Escombros"] = {
128053,
},
["Infusión vil"] = {
233482,
233994,
233995,
234402,
237733,
240368,
},
["Teletransporte a Dalaran"] = {
206277,
},
["Danza de hojas"] = {
104995,
194257,
1241260,
},
["Chirrido"] = {
1251461,
},
["Automiedo"] = {
68326,
},
["Envenenar"] = {
276245,
},
["Torrente arcano"] = {
297592,
},
["Viento Furioso"] = {
163084,
},
["Consumir esencia"] = {
284891,
},
["Teletransporte a Lunargenta"] = {
255827,
},
["Gravedad cero"] = {
241902,
},
["Visión de las Sombras"] = {
34709,
},
["Chorro de agua"] = {
131548,
},
["Lanzar antorcha"] = {
142251,
},
["Metamorfosis"] = {
138033,
},
["Reflejo exacto"] = {
391033,
},
["Marca de muerte"] = {
433421,
},
["Carga"] = {
88539,
},
["Giro"] = {
37363,
42563,
},
["Herida degenerativa"] = {
1227025,
},
["Devorar"] = {
38979,
},
["Escudo de espíritu"] = {
130679,
},
["Destierro"] = {
116272,
},
["Fijación"] = {
330967,
},
["Descubierto"] = {
168455,
1226632,
},
["Disparo de cañón"] = {
283218,
},
["Haz de cuerda"] = {
308574,
},
["Montar sobre vehículo"] = {
120059,
137253,
164314,
},
["Lanzar cohete"] = {
135536,
135537,
294011,
294012,
294013,
294014,
},
["Fuego"] = {
454734,
},
["Asalto superior"] = {
403787,
},
["Relámpagos viles"] = {
183272,
193739,
},
["Camera Shake - Tremor"] = {
69235,
155371,
},
["Estampida"] = {
151358,
},
["Rugido atronador"] = {
127254,
},
["Poder de la tormenta"] = {
385793,
},
["Herido"] = {
168215,
},
["Resucitar muerto"] = {
257846,
},
["Congelado"] = {
154817,
},
["Inoculado recientemente"] = {
47675,
},
["Mole Machine Player Land"] = {
47676,
},
["Summon Telestra Clone (Fire)"] = {
47707,
},
["Summon Telestra Clone (Arcane)"] = {
47708,
},
["Summon Telestra Clone (Frost)"] = {
47709,
},
["Invocar clones de Telestra"] = {
47710,
},
["Telestra vuelve a aparecer"] = {
47714,
},
["Gong Effect"] = {
47730,
},
["Danza del caballero de la Muerte"] = {
47739,
},
["Mundo de las sombras"] = {
47740,
},
["Criatura de sombra"] = {
47741,
47749,
},
["Ira de Jin'arrak"] = {
47744,
},
["Dark Iron Light Aura, Blue"] = {
47759,
},
["Dark Iron Light Aura, Red"] = {
47760,
},
["Headless Horseman Matron Quest Accepted"] = {
47768,
},
["Evento de matrona"] = {
47771,
},
["Distinción del Señor Supremo"] = {
47786,
47787,
},
["Cargar gólem de guerra"] = {
47799,
},
["Mina terrestre Grito de Guerra"] = {
47839,
},
["Cosmetic - Purple Ghost Aura"] = {
47840,
},
["Rayo de la Plaga"] = {
47850,
},
["PEM"] = {
47911,
},
["You're a ...! (Parent)"] = {
47912,
},
["Montar sobre el zombi"] = {
47914,
},
["Hacer zombi de peste"] = {
47915,
},
["Combustible"] = {
47916,
},
["Control de tanque de asedio"] = {
47963,
},
["[DND] Force Response - Salute (0. Aura)"] = {
47934,
},
["Púa de cristal"] = {
47936,
47941,
47942,
47943,
47947,
},
["Cosmetic - Acid Burn"] = {
47946,
},
["Invocar púa de cristal"] = {
47954,
47955,
47956,
47957,
57077,
57078,
57080,
57081,
},
["Púas de cristal"] = {
47958,
57082,
57083,
},
["Soldado rescatado"] = {
47967,
47968,
},
["Baluarte del Señor de la Guerra"] = {
47975,
},
["Haz de conversión de la Plaga"] = {
47976,
},
["Taxi hipogrifo a Hibergarde"] = {
48013,
},
["Liberar alma"] = {
1314358,
},
["Destruir estructura de Hibergarde"] = {
48034,
48035,
},
["Orb Visual"] = {
48044,
},
["Iron Dwarf Snapshot Credit"] = {
48047,
},
["Canalizar orbe"] = {
48048,
},
["You're a ...! (Effects3)"] = {
48050,
},
["Espíritu de competición: participante (efecto)"] = {
48056,
},
["Espíritu de competición: ganador (efecto)"] = {
48057,
},
["Colocar ofrenda"] = {
48059,
},
["Forgotten Aura"] = {
48143,
},
["Horseman's Conflagration Sound Throttle"] = {
48148,
},
["Horseman's Conflagration Sound"] = {
48149,
},
["Espíritu de competición: participante"] = {
48163,
},
["Espíritu de competición: ganador"] = {
48164,
},
["Canal de Arugal"] = {
48185,
},
["You're a ...! (Player Test #2 possess me)"] = {
48192,
},
["Jin'arrak Kill Credit"] = {
48194,
},
["Surgimiento de azotador esmeralda"] = {
48195,
},
["Contagiado"] = {
48196,
},
["Aura de sanador"] = {
48200,
},
["Arugal Hulk Out Channel"] = {
48202,
},
["Kodo entregado"] = {
48203,
48204,
},
["Machacar"] = {
48222,
48223,
},
["Agarrar esqueleto"] = {
48285,
},
["Lanzar esqueleto"] = {
48284,
},
["Elegir espíritu"] = {
48306,
},
["Channel Ymiron -> Spirit"] = {
48307,
},
["King Spirit 01 Visual"] = {
48308,
},
["Curar infección"] = {
48309,
},
["King Spirit 02 Visual"] = {
48311,
},
["King Spirit 03 Visual"] = {
48312,
},
["King Spirit 04 Visual"] = {
48313,
},
["Channel Spirit -> Ymiron"] = {
48316,
},
["Letrina"] = {
48321,
48339,
},
["Indispuesto"] = {
48323,
53017,
},
["Indispuesto II"] = {
48324,
},
["Crear grano ámbar"] = {
48330,
},
["Volverse mono"] = {
48333,
},
["Cadenas de Tur"] = {
48334,
48398,
48399,
},
["Letrina II"] = {
48340,
},
["Indispuesto III"] = {
48341,
},
["Quejido"] = {
48343,
},
["Helpless Wintergarde Villager Aggro Aura"] = {
48361,
48362,
},
["Gruñido de letrina"] = {
48382,
},
["Heridas infectadas"] = {
354571,
},
["Kill Credit"] = {
284843,
287454,
1219013,
},
["Asolar"] = {
358640,
},
["Ataque de robot cohete"] = {
49058,
},
["Inestabilidad violenta"] = {
49171,
},
["Gryphon Taxi to Stars' Rest"] = {
49511,
},
["Toque helado"] = {
70589,
70591,
},
["Propulsión con cohete"] = {
142005,
142018,
},
["Gryphon Taxi to Westguard Keep"] = {
50028,
},
["Mutación de licor etéreo"] = {
50368,
},
["Anuncio de instructor de equitación"] = {
50398,
},
["Efecto de anuncio de instructor de equitación"] = {
50399,
67109,
67110,
67111,
},
["Crystal Spike Pre-visual"] = {
50442,
},
["Montar sobre Wilhelm"] = {
50556,
},
["Desgarro salvaje"] = {
50871,
},
["Rocket (Hits Target)"] = {
50892,
},
["Kyle's Test Spell 2(Internal Only)"] = {
51220,
},
["Agotar"] = {
52063,
},
["La llamada de El Etimidiano"] = {
52081,
},
["Elementos dominados"] = {
52290,
},
["Defender"] = {
415971,
415975,
},
["Fuera de control"] = {
237357,
},
["Rugido salvaje"] = {
52610,
62071,
},
["Poder rúnico"] = {
138214,
195191,
},
["Muñeco de vudú"] = {
122151,
},
["Aterrorizado"] = {
290022,
},
["Barrera antimagia"] = {
205727,
},
["Nova de relámpagos"] = {
57322,
140574,
},
["Eliminar recuerdo embrujado"] = {
54041,
},
["Cosmetic Chains"] = {
54319,
54321,
54324,
54327,
54328,
54549,
65612,
68341,
71211,
73964,
75843,
75844,
76489,
77531,
88964,
103875,
103876,
103877,
141553,
},
["Baile de Tyrael"] = {
54398,
},
["Abandonar vehículo"] = {
116559,
},
["Regurgitar"] = {
237600,
},
["Rugido"] = {
1264632,
},
["Detección"] = {
203759,
},
["To Icecrown Airship - Teleport to Airship (A)"] = {
56917,
},
["To Icecrown Airship - Teleport to Airship (H)"] = {
57417,
},
["To Icecrown Airship - Player - Aura - Teleport to Dalaran Trigger"] = {
57461,
},
["Icecrown Airship - A - Attack - 03 Cannon Fire"] = {
57945,
},
["Icecrown Airship - A - Attack - 01 Target Check"] = {
57962,
},
["Icecrown Airship - A - Attack - 02 Cannon Shield Fire"] = {
58021,
},
["Icecrown Airship - H - Attack - 01 Target Check"] = {
58112,
},
["Asustado"] = {
218958,
},
["Apretón de la oscuridad"] = {
151313,
},
["Golpe necrótico"] = {
115803,
},
["Escurrir"] = {
360868,
},
["Atiborrado con pavo"] = {
61813,
},
["Sentar mascota"] = {
61853,
},
["Colapso"] = {
419326,
},
["Aliento petrificante"] = {
216065,
},
["Rebrote de Teldrassil"] = {
62499,
62504,
},
["Ligar visión a Carga profunda"] = {
62695,
},
["Duelo montado"] = {
62875,
},
["Imbuir"] = {
315696,
},
["Forzar lanzamiento"] = {
112962,
},
["Invitación al Torneo Argenta"] = {
63823,
},
["Argent Tournament Invitation (Effect)"] = {
63824,
},
["Disfraz"] = {
403597,
},
["Embestida"] = {
214666,
},
["Potenciado"] = {
1301201,
},
["Debilitado"] = {
376834,
},
["Probar objetivo cuerpo a cuerpo"] = {
64204,
},
["Probar objetivo a distancia"] = {
64211,
},
["Probar cargar objetivos"] = {
64212,
},
["Fuerza de la manada"] = {
359768,
},
["Campo magnético"] = {
120099,
120100,
120102,
120118,
120119,
},
["Salto apabullante"] = {
420961,
},
["Rompiendo las cadenas"] = {
272393,
272396,
272398,
272399,
},
["Capturando"] = {
334950,
336121,
},
["[DND] Explosion"] = {
65725,
},
["Autorrechazo"] = {
348481,
},
["Bomba de sanación"] = {
65886,
},
["Frío penetrante"] = {
1297952,
},
["Venomhide Raptor Spawn Check"] = {
66926,
},
["Recoger"] = {
383927,
},
["Rifle gauss C-14"] = {
67366,
},
["Acometida de zerguezno"] = {
1224657,
},
["Ataque de zerguezno"] = {
67400,
1224656,
1224665,
},
["Recuerdos de los muertos"] = {
67704,
},
["Nova de aire inestable"] = {
68922,
},
["Vástago de Onyxia"] = {
69006,
},
["Crear Espinazo empalador"] = {
105151,
},
["Redimido"] = {
70012,
},
["[DND] Dustfall"] = {
70179,
},
["Duro aterrizaje"] = {
70910,
},
["Sabotaje"] = {
107268,
},
["Orbe congelado"] = {
327137,
},
["Gas asfixiante"] = {
279197,
},
["Copiar daño"] = {
125458,
},
["Tormenta de nieve"] = {
373198,
},
["Cazar"] = {
202579,
},
["Miasma de terror"] = {
74061,
},
["Transformación de cristal"] = {
74485,
},
["Explosión de tormenta"] = {
220379,
},
["Ligar visión a Polard"] = {
74886,
},
["Marcar"] = {
120510,
120602,
120603,
133482,
166339,
},
["Rugido desorientador"] = {
377707,
},
["Sobrecargado"] = {
353464,
},
["Púa terrestre"] = {
381361,
},
["Convocar"] = {
336166,
},
["Corrupto"] = {
463598,
},
["Brian's 4.0 Taxi Start Spell"] = {
75812,
},
["Restauración terránea"] = {
76144,
},
["Salpicadura refrescante"] = {
76149,
},
["Observar a Bocados"] = {
76745,
},
["Examinando"] = {
187307,
228933,
},
["Apalear"] = {
347210,
},
["Invocar tótem"] = {
118293,
118294,
118295,
118296,
},
["Rockpool Rope Beam R"] = {
77455,
},
["Taxi to Thal'darah Overlook"] = {
77600,
},
["Lanzar cuerda"] = {
383055,
},
["Nemesis Crystal Red Glow Effect"] = {
77742,
},
["Nemesis Crystal Examination"] = {
77753,
},
["Energía desatada"] = {
1231043,
},
["Rockpool Rope Beam L"] = {
79380,
},
["Rethiel's Bloom"] = {
79382,
},
["Embate corporal"] = {
127342,
},
["Manía sangrienta"] = {
378063,
},
["Barrera"] = {
1226439,
},
["Ongolongo - Chain Visual"] = {
79806,
79807,
},
["Desplazamiento temporal"] = {
296644,
},
["Niebla roja"] = {
302455,
},
["Ráfaga de sangre"] = {
269907,
},
["¡Fuego!"] = {
125611,
1214601,
1216521,
},
["Cosmetic Rope"] = {
81759,
87926,
},
["Desactivado"] = {
241358,
247196,
},
["Fangoso"] = {
153270,
},
["Vientos espirales"] = {
160948,
},
["Interrogando"] = {
295816,
295826,
295827,
},
["Instrucción de combate"] = {
323071,
},
["[DND] Branching Death"] = {
84592,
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
["Harrison's Rope Beam"] = {
85051,
},
["Explosión de polvo"] = {
133874,
138970,
298776,
327169,
393856,
440704,
},
["Harrison's Rope Beam 01"] = {
85316,
94020,
},
["Harrison's Rope Beam 02"] = {
85323,
94021,
},
["Tromba de luz"] = {
312633,
},
["Cuerda de la mano izquierda de Fiona"] = {
85610,
},
["Cuerda de la mano derecha de Fiona"] = {
85611,
},
["Teletransporte a la superficie"] = {
350876,
},
["Observe Gnaws 02"] = {
86437,
},
["Recogiendo"] = {
361757,
},
["Forma etérea"] = {
296497,
},
["Estrella en colapso"] = {
1244886,
},
["Madera"] = {
261665,
},
["[DNT] Cancel"] = {
1239921,
1240087,
1241607,
},
["Botín"] = {
361520,
363134,
363158,
391985,
393390,
},
["Impacto de ametralladora"] = {
93479,
},
["Listo para la batalla"] = {
210418,
427241,
},
["¡Marra!"] = {
89442,
},
["Gaviota de Monrojo"] = {
90268,
},
["Cachorro de armadillo"] = {
96452,
},
["Túnel de viento"] = {
373173,
},
["Vulpix"] = {
93698,
},
["Chorro de lanzallamas"] = {
91101,
},
["Adoración"] = {
91317,
},
["Oleada de tierra"] = {
189797,
},
["Explosión de vida"] = {
286276,
},
["Burbuja"] = {
258478,
429437,
},
["Cosmetic - Multicolor Ghost Aura"] = {
93853,
},
["Camera Shake - Demon Creator"] = {
94157,
},
["Invocar draenei"] = {
94400,
},
["Beber poción de maná"] = {
94527,
},
["Summon Sword Dancers"] = {
94691,
},
["Moonkin Hatchling Sit [DND]"] = {
95800,
},
["Moonkin Hatchling Dance [DND]"] = {
95801,
},
["Wintersaber Cub Spawn Check"] = {
96108,
},
["Ayuda de Bwemba"] = {
96613,
},
["Red del Filo Ardiente"] = {
96661,
},
["Hambriento"] = {
333726,
},
["[ph] Bwemba Cleanse Serpent Poison Credit"] = {
97295,
},
["Capullo de Telaceniza"] = {
97503,
97535,
97539,
},
["Invocar a druida de Hyjal capturado"] = {
97518,
97986,
},
["Invocar a celador de las Sombras"] = {
97561,
},
["Cadenas de celador"] = {
97586,
97994,
97996,
},
["Invocar a azotador de fuego"] = {
98144,
98212,
98220,
98298,
},
["Invocar enredadera asfixiante"] = {
98217,
},
["Frenesí sangriento"] = {
209037,
265069,
},
["Inmolación de Tarecgosa"] = {
98271,
98425,
},
["Invocar a Avrilla"] = {
98299,
},
["Invocar árbol revivido"] = {
98372,
},
["Esencia de Tarecgosa"] = {
100169,
},
["Roca en derrumbe"] = {
127256,
},
["Summon Burnt Tree Controller"] = {
99227,
},
["Grom'gol Defender - Failed"] = {
99420,
},
["Permiso"] = {
306614,
306671,
306674,
},
["Test Spell"] = {
182100,
},
["Semilla de Malfurion"] = {
100490,
},
["Esplendor de la Naturaleza"] = {
100494,
},
["Ofrenda de Malfurion"] = {
100507,
},
["Invocar semilla del Árbol Centinela"] = {
100510,
},
["Colocación de la semilla centinela"] = {
100603,
},
["Cohete de Ricket"] = {
100607,
},
["Trofeo de oso pardo"] = {
100776,
},
["Buscando"] = {
265602,
265608,
265609,
265611,
265612,
1226635,
},
["Cosmetic Rope Beam"] = {
103109,
119901,
119959,
},
["Golpe maestro"] = {
192967,
},
["An Windfur (Boss Fight summon)"] = {
103715,
},
["Torrente de Escarcha"] = {
103962,
104050,
},
["[DND] Ritual Magic Beam"] = {
104158,
},
["[DND] Ritual of Spiritbinding Bolt PZ"] = {
104173,
},
["[DND] Ritual of Spiritbinding Bolt Golem"] = {
104175,
},
["Fuerza elemental"] = {
154458,
},
["Acero danzante"] = {
272026,
},
["Invocar babosa"] = {
361077,
},
["[DND] Spooky Ghost Aura"] = {
105202,
},
["Huida"] = {
294974,
},
["Frightened Winds Offtime Aura"] = {
105678,
},
["Confalón de Theramore"] = {
105690,
},
["Radio cohete"] = {
105724,
},
["Torbellino de hojas"] = {
105856,
},
["Salto del Shadopan"] = {
115414,
115415,
115416,
},
["Arco del Shadopan"] = {
106046,
106211,
119054,
119060,
},
["Invocar a Anduin"] = {
106077,
113825,
133981,
133992,
},
["Hydrolance Splash"] = {
106216,
},
["Estilo de parada"] = {
106844,
},
["Shan Jitong Kill Credit"] = {
106557,
},
["Acero giratorio"] = {
106699,
},
["Lanzar chi"] = {
106825,
},
["Sapo en botella"] = {
106845,
},
["AICast: Bottle Toad"] = {
106846,
},
["Corrupción del sha"] = {
127887,
},
["Pick a Player"] = {
107097,
},
["Succionar energía"] = {
228342,
},
["The Golden Dream: Teleport"] = {
107972,
},
["Tira del cordón"] = {
108689,
},
["Alterar el tiempo"] = {
348432,
},
["Reflejos"] = {
109126,
118220,
},
["Placeholder"] = {
461147,
461148,
},
["Cayendo"] = {
307313,
351341,
351345,
358299,
},
["Atenuación"] = {
122440,
122444,
122448,
122454,
122474,
122479,
122496,
122497,
122513,
122514,
122970,
123721,
123722,
127834,
},
["Desvanecimiento del Shadopan"] = {
115410,
},
["Mordisco"] = {
142996,
},
["Visión de centinela"] = {
110623,
},
["Hojas de Luz"] = {
112955,
},
["Reiniciar perro"] = {
111674,
},
["Portal demoníaco"] = {
130935,
207944,
210230,
},
["Desatado"] = {
1227956,
},
["Desguarnecido"] = {
113969,
113970,
},
["Scan for Enemies"] = {
113384,
},
["Lamento de desesperación"] = {
113998,
},
["Trabajando"] = {
255134,
},
["Llamada de desesperación"] = {
114849,
},
["Embelesar a Daggin"] = {
114894,
},
["Player Farm - Plot 1 Harvest Cooldown"] = {
115641,
},
["Player Farm - Plot 2 Harvest Cooldown"] = {
115645,
},
["Mosh Pit"] = {
115674,
},
["Trabazón espiritual"] = {
116158,
},
["Muñecos de vudú"] = {
115999,
116000,
},
["Experienced Guide Despawn Trigger"] = {
116024,
},
["Despawn Experiended Guide"] = {
116025,
},
["Cruzar"] = {
116166,
116195,
117730,
},
["Invocar tótem de espíritu"] = {
116964,
},
["Frágil hilo de la vida"] = {
116227,
121475,
},
["Segar alma"] = {
116275,
116276,
131673,
131675,
131677,
},
["Player Farm - Plot 3 Harvest Cooldown"] = {
116337,
},
["Player Farm - Plot 4 Harvest Cooldown"] = {
116338,
},
["Player Farm - Plot 5 Harvest Cooldown"] = {
116339,
},
["Player Farm - Plot 6 Harvest Cooldown"] = {
116340,
},
["Player Farm - Plot 7 Harvest Cooldown"] = {
116341,
},
["Muriendo"] = {
436198,
},
["Explosivos trol"] = {
116545,
},
["Carga trol"] = {
116606,
116607,
},
["Conducto al reino de los espíritus"] = {
116827,
122180,
122181,
},
["Tap into the Spirit World"] = {
117002,
},
["Recoger arma"] = {
323956,
},
["Impulso espiritual"] = {
117543,
117544,
117545,
117546,
117547,
117548,
117549,
117687,
117688,
121068,
121070,
121071,
121072,
121089,
121091,
121111,
121112,
},
["Comer"] = {
267631,
},
["Alma endeble"] = {
117723,
},
["Invocar Patada de las Sombras"] = {
117883,
117884,
},
["Troll Door Smasher Recoil"] = {
117985,
},
["Daño de vudú"] = {
118058,
118059,
},
["Charco de armonía"] = {
118369,
},
["Quest - Kiun-Lai Summit - Give Explosives"] = {
118245,
},
["Cosmetic - Red Ghost Aura"] = {
118265,
},
["Abandonar"] = {
460640,
472431,
1217012,
},
["Destino final"] = {
118469,
},
["Cannoneer Spawn"] = {
118511,
},
["Crecimiento gigante: 500%"] = {
118652,
141920,
},
["Bombas"] = {
119342,
},
["Asedio"] = {
302450,
},
["Activate a Clan Leader"] = {
119475,
},
["Cólera desatada"] = {
354049,
},
["Initialize Clan Leaders Encounter"] = {
119501,
},
["Atacar a clan rival"] = {
119533,
},
["Crear caos"] = {
119679,
},
["Interacción con torre"] = {
119854,
},
["Quilen Pounce Targeting"] = {
119957,
},
["Derviche giratorio"] = {
119981,
119982,
120063,
},
["Meteorito"] = {
120194,
120195,
},
["Voodoo Dolls in 5"] = {
120299,
},
["Voodoo Dolls Recast"] = {
120323,
},
["Voodoo Doll Manager"] = {
120357,
},
["Mod Scale 105-110%"] = {
120374,
123169,
},
["Mod Scale 115-120%"] = {
120375,
123168,
},
["Mod Scale 95-100%"] = {
120379,
123167,
},
["Challenge Mode Start - Send Event"] = {
120382,
},
["Interact Transition"] = {
120419,
},
["Drenar barril"] = {
120448,
},
["Ran Dry"] = {
120450,
},
["Pick Shockwave Target"] = {
120499,
},
["Devolver alma"] = {
120715,
},
["Pistola de dragón del Shadopan"] = {
120964,
},
["Shadowy"] = {
120767,
},
["Ping Aura"] = {
120915,
121256,
133481,
144354,
},
["Grunt Aura - Melee"] = {
121658,
},
["Grunt Reaction - Melee"] = {
121660,
},
["Grunt Reaction - Ranged"] = {
121661,
},
["Grunt Aura - Ranged"] = {
121662,
},
["Grunt Aura - Periodically Check for Players"] = {
121746,
},
["Grunt Aura - Periodic Check for Players"] = {
121748,
},
["Grunt Aura - Player Jump Charge"] = {
121752,
},
["Aplastando"] = {
317175,
},
["Preparando"] = {
411849,
},
["Copiar salud"] = {
122074,
},
["Proc en cualquier golpe dañino"] = {
122077,
},
["Scan for Cannonneers"] = {
122247,
},
["Sonic Ring Visual [DNT]"] = {
122334,
},
["Summon Sonic Rings - Tri Shot"] = {
122362,
},
["Summon Sonic Rings - 4 Diagonals"] = {
122365,
122366,
122367,
122368,
},
["Summon Sonic Rings - Sprial Clockwise"] = {
122375,
},
["Summon Sonic Rings - Ripple"] = {
122377,
},
["Summon Sonic Rings - Zig Zag - Leg B"] = {
122426,
},
["Summon Sonic Rings - Zag Zig - Leg B"] = {
122427,
},
["Summon Sonic Rings - Zig Zag - Leg C"] = {
122428,
},
["Summon Sonic Rings - Zag Zig - Leg C"] = {
122429,
},
["Summon Sonic Rings - Zig Zag - Leg D"] = {
122430,
},
["Summon Sonic Rings - Zag Zig - Leg D"] = {
122431,
},
["Summon Sonic Rings - 72 Left"] = {
122432,
},
["Summon Sonic Rings - 72 Right"] = {
122433,
},
["Summon Sonic Rings - 90 Left"] = {
122434,
},
["Summon Sonic Rings - 90 Right"] = {
122435,
},
["Summon Sonic Rings - Quad Shot"] = {
122437,
},
["Summon Sonic Rings - Five Spokes"] = {
122491,
},
["Summon Sonic Rings - 144 Left"] = {
122494,
},
["Summon Sonic Rings - 144 Right"] = {
122495,
},
["Summon Sonic Rings - Backwards"] = {
122511,
},
["Summon Sonic Rings - Forward and Back"] = {
122512,
},
["Cancelación de ruido"] = {
122706,
122707,
},
["Fuerza y reverberación"] = {
122713,
},
["Create Noise Cancelling Area Trigger"] = {
122731,
},
["Convertir"] = {
122740,
123119,
},
["Exhalar"] = {
122761,
},
["Carraspear"] = {
122933,
},
["Mogu'shan Palace - Loot Jade Quilin"] = {
123206,
},
["Mogu'shan Palace - Achievement - Jade Quilin Looted"] = {
123207,
},
["Mogu'shan Palace - Achievement - Jade Quilin Summon"] = {
123208,
},
["Referee Aura"] = {
123209,
},
["Worldstate Update"] = {
123210,
},
["Summon Jade Quilen for Looting"] = {
123224,
},
["Riña"] = {
123251,
123253,
},
["Ambush Quest Credit"] = {
123337,
},
["Cancelar aura"] = {
243156,
1231769,
},
["Golpes vitales"] = {
123421,
},
["Test"] = {
321184,
430146,
1213284,
1260213,
},
["Armadura de ciclón"] = {
123491,
},
["Devoción inmortal"] = {
123502,
},
["Momentos finales"] = {
123619,
},
["Carga fanática"] = {
123638,
},
["Summon Sonic Rings - Three Spokes"] = {
123719,
},
["Feromonas de celo"] = {
123811,
123833,
124018,
},
["Summon Shomi (Force Cast)"] = {
123897,
},
["Mod Scale 95-120%"] = {
123978,
127595,
127596,
},
["Mogu'shan Palace - Achievement - Jade Quilen - Success"] = {
124352,
},
["Sonic Pulse Visual"] = {
124668,
},
["Invocar Impulso sónico"] = {
124669,
},
["Reunited Quest Abandon Clean-Up"] = {
125065,
},
["Rons's Test Misc"] = {
125255,
},
["Quilen Reaction - Melee"] = {
125332,
},
["Quilen Aura - Melee"] = {
125333,
},
["Quilen Aura - Periodic Check for Players"] = {
125334,
},
["Quilen Aura - Periodically Check for Players"] = {
125335,
},
["Raggis Ride Vehicle"] = {
125386,
},
["Burrow Charge - Pick a Target"] = {
125400,
},
["¡Apunten!"] = {
125609,
},
["Cohete de Ruk-Ruk"] = {
125613,
},
["test"] = {
244059,
},
["Heart of Fear - Zor'lok - Achievement - Loot Bug"] = {
125784,
},
["Parásito fanático"] = {
125785,
},
["A Toast To You"] = {
125836,
},
["¡Mono a la cara!"] = {
125929,
},
["Activar artefacto"] = {
126022,
},
["Ruinas humeantes"] = {
126287,
126296,
},
["Alas de mántide"] = {
127498,
},
["Teleport (DNT)"] = {
1259832,
1259834,
},
["Tajo lateral"] = {
126887,
},
["Fragor de jade"] = {
127258,
},
["Pisotón de jade"] = {
127259,
},
["Pick Shock Therapy Target"] = {
127279,
},
["Vórtice de sha"] = {
127336,
},
["Sha de lanza"] = {
127339,
},
["Fijación enfurecida"] = {
127340,
},
["Charco de bilis"] = {
127343,
},
["Pick Someone to Heal"] = {
127383,
},
["Romper jaula mántide"] = {
127400,
},
["Llamada primigenia"] = {
127414,
},
["Atravesar puerta"] = {
127419,
127420,
127421,
},
["Eco de Zor'lok"] = {
127496,
},
["Eco"] = {
127545,
},
["Golpes frenéticos"] = {
1311850,
},
["Only Hover Idle [DNT]"] = {
127603,
},
["Activate Mogu Runes [DNT]"] = {
127605,
},
["Horde Hub Swap Cancel"] = {
127613,
},
["Horde Hub Swap Complete"] = {
127614,
},
["[DNT] Explosion"] = {
428774,
},
["Mod Scale 95-120% + Sha Birth"] = {
128342,
},
["Shadow Geyser [DNT]"] = {
128420,
},
["Cosmetic - Green Ghost Aura"] = {
128665,
},
["[DNT]Change Seat - 3"] = {
128723,
},
["Colisión"] = {
463316,
},
["[DNT]Paoquin Hollow - Zijin Hollowfly spawn spell"] = {
129011,
},
["Repeler"] = {
239315,
261481,
},
["[DNT] Kick Players into Play"] = {
129354,
},
["[DNT] Jump into Play"] = {
129355,
},
["[DNT] Mantid Jump Into Fly"] = {
129414,
},
["Zouchin Invasion Clean-UP"] = {
129509,
},
["Player Farm - Plot 8 Harvest Cooldown"] = {
129524,
},
["Player Farm - Plot 9 Harvest Cooldown"] = {
129525,
},
["Player Farm - Plot 10 Harvest Cooldown"] = {
129526,
},
["Player Farm - Plot 11 Harvest Cooldown"] = {
129527,
},
["Player Farm - Plot 12 Harvest Cooldown"] = {
129528,
},
["Player Farm - Plot 13 Harvest Cooldown"] = {
129529,
},
["Player Farm - Plot 14 Harvest Cooldown"] = {
129530,
},
["Player Farm - Plot 15 Harvest Cooldown"] = {
129532,
},
["Player Farm - Plot 16 Harvest Cooldown"] = {
129533,
},
["Create Bonus Noise Cancelling Area Trigger [DNT]"] = {
130303,
},
["Fuego de artillería"] = {
130495,
130496,
},
["Salto a la lucha"] = {
130528,
},
["forcecast"] = {
130921,
},
["make the crane do something"] = {
130922,
},
["Teletransporte de portal demoníaco"] = {
130936,
130943,
130944,
130945,
130946,
130947,
},
["[DNT] Make Player Vehicle"] = {
131035,
},
["Mordedura de tiburón"] = {
131109,
223968,
},
["[DNT] Shark Attack"] = {
131111,
},
["Congealed Terror Visual"] = {
131348,
},
["Réplica"] = {
210712,
},
["Rayo"] = {
399605,
},
["Rojo"] = {
131687,
},
["Nova de polvo"] = {
131721,
},
["Congealed Despair Visual"] = {
132094,
},
["[DNT] Summon Sonic Rings - 45 Left"] = {
132238,
},
["[DNT] Summon Sonic Rings - 45 Right"] = {
132239,
},
["[DNT] Summon Sonic Rings - 30 Left"] = {
132241,
},
["[DNT] Summon Sonic Rings - 30 Right"] = {
132242,
},
["[DNT] Summon Sonic Rings - 23 Right"] = {
132248,
},
["[DNT] Summon Sonic Rings - 23 Left"] = {
132249,
},
["Ráfaga de disparos"] = {
246158,
},
["Atrapado"] = {
305926,
},
["Trap Crane Event (H)"] = {
133173,
},
["Trap Tiger Event (H)"] = {
133174,
},
["Trap Crane Event (A)"] = {
133178,
},
["Trap Tiger Event (A)"] = {
133179,
},
["Tromba de cohetes goblin"] = {
133223,
},
["Fatalidad sombría"] = {
133341,
},
["Placeholder Spell"] = {
133665,
133666,
133667,
133668,
133669,
},
["Metal pesado"] = {
448416,
},
["Abrir cofre"] = {
134337,
},
["Invocar avizor"] = {
213210,
},
["Update Phase Shift"] = {
384178,
},
["Invocar a Sarannha"] = {
135119,
135126,
135198,
135208,
},
["Invocar a Avartu"] = {
135135,
},
["Invocar a mago darnassiano"] = {
135168,
},
["Invocar a Ishi"] = {
135212,
135214,
},
["Invocar parra salvaje"] = {
135410,
},
["Carga brutal"] = {
135429,
},
["Update Phases"] = {
294488,
368681,
},
["Mal aliento"] = {
142994,
},
["Vientos impetuosos"] = {
385154,
},
["Embelesar a Amber"] = {
135641,
},
["Embelesar a Mishka"] = {
135642,
},
["Embelesar a Sully"] = {
135653,
},
["Tromba de mortero de Bertha"] = {
135833,
},
["Invocar portal a Darnassus"] = {
135888,
},
["Palabra Sagrada: Castigo"] = {
135925,
},
["Poder desatado"] = {
135931,
136038,
},
["DLA Hotfix 000"] = {
135948,
},
["DLA Hotfix 001"] = {
135949,
},
["DLA Hotfix 002"] = {
135950,
},
["DLA Hotfix 003"] = {
135951,
},
["DLA Hotfix 004"] = {
135952,
},
["JLR Hotfix 001"] = {
135957,
},
["JLR Hotfix 002"] = {
135958,
},
["JLR Hotfix 003"] = {
135959,
},
["JLR Hotfix 004"] = {
135960,
},
["JLR Hotfix 005"] = {
135961,
},
["JLR Hotfix 006"] = {
135962,
},
["Embelesar a Kromthar"] = {
135968,
},
["Embelesar a Perno"] = {
136078,
},
["Embelesar a Kiryn"] = {
136079,
},
["Embelesar a Shokia"] = {
136080,
},
["QA Test - Push Loot - Force Mailer"] = {
136651,
},
["Invocar basilisco"] = {
361074,
},
["Cosmetic - Ghost Aura"] = {
137135,
137321,
137549,
137649,
151033,
},
["Cefalea"] = {
1251622,
},
["Cosmetic - Buried Aura"] = {
137322,
},
["Scale Passengers"] = {
137324,
137325,
},
["Cosmetic - Turn Invisible"] = {
137358,
},
["Cosmetic - Soul Harvest"] = {
137383,
},
["Ganas de vivir"] = {
137551,
},
["Cosmetic - Health Equalize"] = {
137970,
},
["Cosmetic - Lightning Pillar Beam"] = {
138090,
},
["Cosmetic - Lightning Pillar Spark"] = {
138091,
138152,
138153,
},
["Point of Light Visual"] = {
138725,
},
["Brilliant Light Visual"] = {
138807,
},
["Cosmetic - Red Pool"] = {
139088,
180573,
},
["Charco de sangre"] = {
151080,
153018,
},
["Estandarte del imperio mántide"] = {
139775,
},
["Escala de hidra"] = {
140029,
},
["Defender Self Stun DND"] = {
140120,
},
["Anvil Active Cosmetic DND"] = {
140134,
},
["Find Anvil Stalker Dest Dummy"] = {
140140,
},
["Defender High HP Cosmetic (DND)"] = {
140337,
},
["Veneno de la piedra"] = {
140486,
},
["Invocar portal a la Isla del Trueno"] = {
140491,
140492,
},
["Tótem de visión lejana"] = {
155101,
},
["Tantear"] = {
433030,
},
["Reverse Cast Give Credit 1"] = {
141272,
},
["Reverse Cast Give Credit 2"] = {
141275,
},
["Reverse Cast Give Credit 3"] = {
141297,
},
["Destrozar tierra"] = {
150292,
150294,
150295,
},
["Tirar dados malditos"] = {
142061,
},
["Eliminar perjuicio de dados"] = {
142467,
},
["Aliento de halcón fénix"] = {
142643,
},
["Ghost Pirate Cosmetic"] = {
142873,
},
["Deactivated Spawn Handler"] = {
143486,
},
["Activated Spawn Handler"] = {
143488,
},
["Listo para luchar"] = {
287000,
},
["Objetivo fijado"] = {
303152,
},
["Erradicar"] = {
184592,
},
["Spawn Dragon Turtle Boss"] = {
144055,
},
["Stalker Clean-up Effect"] = {
144219,
},
["Jaula de obsidiana"] = {
144603,
144621,
},
["[DND] Moon Moon Dance"] = {
144764,
},
["Inspiración de ogro"] = {
145021,
},
["Launch Quest - Frostfire Ridge - Kill Guttra Wolfchew (JP3)"] = {
146579,
},
["Invocar ánima del vacío"] = {
212870,
},
["Engendro"] = {
330539,
},
["Tesoro de Canh"] = {
147020,
},
["Centrifuge NYI"] = {
147099,
},
["Complete Quest - Frostfire Ridge - Kill [Named Leader] (JP3)"] = {
147109,
},
["test - hw"] = {
147303,
},
["Trofeo del Asesino de gigantes"] = {
147753,
},
["Activando"] = {
291222,
1288951,
},
["Juramento de celador de llamas"] = {
148387,
},
["Ataque con cohete"] = {
283905,
298427,
298754,
298763,
302234,
302235,
456725,
},
["Chispas"] = {
1237894,
},
["Explosión de puerta"] = {
148964,
},
["Rugido de mascota (Zao)"] = {
149281,
},
["Shadowmoon Valley - Foreling Forest - Free Drainei event - (Jp3)"] = {
149604,
},
["Lanzar Llama"] = {
150078,
},
["Cancel Aura"] = {
285941,
298547,
},
["Blink"] = {
150429,
},
["Carga de salto"] = {
190741,
},
["Guerrero jabaespín"] = {
150591,
150592,
150593,
},
["Telaraña de enredadera"] = {
150712,
},
["Abrumado"] = {
1266468,
},
["Shrink Cast"] = {
150814,
},
["Shadowmoon Valley 6.0 - Iron Horde - Trigger Summon Scouts finale in the Iron Horde area (JP3)"] = {
150835,
},
["Lanzar rocas"] = {
383057,
},
["Mod Scale 70-130%"] = {
151051,
},
["Cadáver reciente"] = {
151064,
151121,
},
["Huesos de trofeo"] = {
151073,
151078,
},
["Camera Shake"] = {
151232,
151239,
151240,
},
["Jagahari se une al grupo"] = {
151736,
},
["Jagahari Responds: Quest accepted Bully Beatdown (JP3)"] = {
151793,
},
["Jagahari Responds: Objective Completed- Spikey Shield (JP3)"] = {
151798,
},
["Cadena atrayente"] = {
151806,
},
["Portal del Vacío"] = {
261615,
},
["Jagahari Responds: Objective Completed- Spikey Club (JP3)"] = {
151851,
},
["Jagahari Responds: Objective Completed- Jagahari's Charm (JP3)"] = {
151853,
},
["Big Plant Death Response"] = {
151877,
},
["Rooter se une al grupo"] = {
152206,
},
["Cosmetic - Smoke Transform"] = {
152491,
},
["Bird Attack on Pride Leader Response"] = {
152501,
},
["Cannot Move Aura"] = {
152503,
},
["Cannot Mine Aura"] = {
152505,
},
["Trofeo de acechagronns"] = {
152512,
},
["Y'kish Responds: Greatscar Intro- (JP3)"] = {
152554,
},
["Tracking Quest Complete - Greatscar Intro"] = {
152565,
},
["Patada revientaescudos"] = {
152677,
},
["X Tracker"] = {
152681,
},
["Y Tracker"] = {
152682,
},
["Dummy Spell - Y'kish responds to Greatscar Final Fight"] = {
152734,
},
["Agonía mortal"] = {
272796,
},
["Mod Scale 135-150%"] = {
152765,
},
["Mod Scale 65-80%"] = {
152790,
},
["Send Event"] = {
258129,
284746,
398596,
},
["Forcecast"] = {
154408,
},
["Mod Scale 20-30%"] = {
152827,
},
["Enviar evento de aparición de Sah'rhee"] = {
152900,
},
["Aluvión de mordeduras"] = {
152972,
},
["Energía a vapor"] = {
153066,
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
["Objective Complete - Punishing the Pride - Swiftshadow Escapes - Y'kish talks (Jp3)"] = {
153143,
},
["Quest Complete - Punishing the Pride -  Y'kish Paths to Final postion (Jp3)"] = {
153148,
},
["Tracking Quest Complete - Saberon Servent Snip Scene."] = {
153155,
},
["Y'kish se une al grupo"] = {
153171,
},
["Cosmetic - Mini Dark Portal Shader"] = {
153219,
},
["Dark Portal Toy Summon Logic"] = {
153223,
},
["Dummy Spell - Swiftshadow Lands"] = {
153507,
},
["Quest Complete - Punishing the Pride -  Y'kish Ending Text (Jp3)"] = {
153519,
},
["Event Controller Spawn Wave 1"] = {
153835,
165335,
},
["Event Controller Spawn Wave 2"] = {
153837,
165342,
},
["Dummy Spell - Thaelin Responds (Quest Start)"] = {
154077,
},
["Intreraction Spell - Greblin Sparkshift"] = {
154434,
},
["Armado"] = {
291154,
291557,
396653,
441767,
453441,
},
["Aplicador de estado"] = {
154818,
},
["Test Interact Spell"] = {
154819,
},
["Tracking Quest Complete - Aklana Rescue"] = {
154937,
},
["Debug - Garrison - Event - Danger - Destroy Hiding Spots"] = {
154978,
},
["Segar"] = {
1301139,
1301140,
},
["Derribado"] = {
297911,
},
["Quitando collar de esclavo"] = {
155083,
},
["Destruir suministros de minería"] = {
155218,
},
["Consumir mena de roca negra"] = {
155862,
},
["Borisari Quest Accept"] = {
155863,
},
["UNUSED"] = {
316431,
},
["Mod Scale 10-30%"] = {
156328,
},
["Ubicar explosivo"] = {
156329,
},
["Colocar explosivo"] = {
156360,
156361,
156362,
156364,
},
["Cosmetic"] = {
1249175,
},
["Colocando tótem"] = {
158194,
},
["Ritual completo"] = {
158202,
},
["Vinculador de llamas polimorfo"] = {
158214,
},
["Enviar evento a Drek'Thar"] = {
158222,
},
["Cosmetic - Scary Ghost Form Aura"] = {
158254,
},
["Reproducir escena: fin"] = {
158257,
},
["Allow Interact with Great Rylak"] = {
158359,
},
["Invocar espectro"] = {
1285973,
},
["Luz radiante"] = {
449686,
449720,
},
["Olas de llamas"] = {
424918,
},
["Rexxar lanza un goblin"] = {
159351,
},
["Cosmetic - 6.0 Invasion Ghost Form Aura"] = {
159471,
},
["Retirar espíritu"] = {
159553,
},
["Llamado de cuerno de Rexxar"] = {
159559,
},
["Retirar Haratha"] = {
159578,
},
["Ratas sucias aceptadas"] = {
159789,
},
["Aceptar la misión \"Reduciendo la marea oscura\""] = {
159941,
},
["Force Cast - Garrison Trees Summon Loggers - Clearing 001"] = {
160221,
},
["Force Cast - Khadgar Opens the Portal"] = {
160395,
},
["Test - Give Sword"] = {
160441,
},
["Seguidor 001"] = {
160471,
},
["Hechizo muñeco - Aceptar clavar la bandera"] = {
160611,
},
["Mod Scale 140%"] = {
160758,
},
["Apertura Sombraluna"] = {
160811,
},
["Garrison Attack - Debug Event - Progress - Stage 1"] = {
160873,
},
["Garrison Attack - Debug Event - Progress - Stage 2"] = {
160874,
},
["Trigger Multispells (Establish Garrison)"] = {
161031,
},
["Trigger Multi Spells - Qiana Moonshadow accepts (Follower 001 Mission)"] = {
161050,
},
["Trigger Multi Spell - Miners enter the cave"] = {
161216,
},
["Trigger Multi Spells - Clip King Deathbloom Complete"] = {
161658,
},
["Portal"] = {
1270127,
},
["Garrison - Attack - Lightning Strike - Cosmetic"] = {
283299,
},
["Trigger Multi Spells - Loola's Love Complete"] = {
162471,
},
["Retira ranas fangosas"] = {
162262,
},
["Marcar catapultas"] = {
162376,
},
["Mod Scale -50%"] = {
162428,
},
["Mod Scale -70%"] = {
162457,
},
["Fortaleza: choza de pesca"] = {
162524,
},
["Muñeco - Trampa floreciente"] = {
162987,
},
["Trigger Multi Spells - Paralyzed Herbalist"] = {
163115,
},
["Cancelar"] = {
473419,
},
["Crédito de Círculo ritual A"] = {
163551,
},
["Empezar la pelea Genesaurio"] = {
163579,
},
["Crédito de Círculo ritual B"] = {
163648,
},
["Crédito de Círculo ritual C"] = {
163649,
},
["Lanzamiento invertido de Lanzar duelo de mascota PNJ"] = {
163778,
},
["Techo que se desmorona"] = {
163891,
},
["Sombra de Sketts: completado"] = {
164046,
},
["Cancelar invocaciones"] = {
164098,
365589,
},
["Force Cast - Kill Credit - Baros Runs to Barracks"] = {
164562,
},
["Colocando bomba de Fuego"] = {
164385,
},
["Fortaleza: mina"] = {
164500,
},
["Iniciar conversación"] = {
1219014,
},
["Arma de poni"] = {
164607,
},
["Debug - Fortaleza - PNJ descansa - Quitar Romper Aura"] = {
164748,
},
["Invocar a Guardia Garfa Terokk"] = {
164875,
},
["Fortaleza: Herbario"] = {
165077,
},
["Mod Scale -20%"] = {
165091,
},
["Comunión con el Vacío"] = {
1248060,
},
["Activar"] = {
411401,
422263,
1247306,
1247319,
1247321,
1263994,
1264474,
1266459,
},
["Destruir espora"] = {
165990,
},
["Montar sobre vehículo de Perno"] = {
166064,
},
["Trigger Multi Spells- Summoned Rylak - Quest Accept - Q34354"] = {
166912,
},
["Monedas de hierro deslucidas"] = {
166929,
166935,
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
["Astucia de Rylak"] = {
167165,
},
["Anzuelos de acero"] = {
167252,
},
["Firefly Scene"] = {
167611,
},
["Poder"] = {
289670,
289671,
289752,
289758,
289763,
289764,
},
["Escena de curiana"] = {
168145,
},
["Cofre"] = {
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
},
["Guante de poder megagolpe"] = {
168538,
},
["Empezar conversación: Espina contra Asesino Filo Ardiente 001"] = {
168585,
},
["Force Cast - Summon Burning Blade Assassin 003"] = {
168830,
},
["Trigger Multi Spells - Cancel Dummy Auras - Abandon Q36160 (Every Rose has its Thorn)"] = {
169055,
},
["Semilla de Tomen tierno - Venta"] = {
169213,
},
["Intrépidos Desi y Pug"] = {
169353,
},
["Revisión de engendro"] = {
169510,
},
["Garrison - Attack - Victory - No Buildings Damaged"] = {
169636,
},
["Garrison - Attack - Victory - No Buildings Damaged - Breakers"] = {
169638,
},
["Garrison - Attack - Victory - No Buildings Damaged - Thunderlords"] = {
169639,
},
["Garrison - Attack - Victory - No Buildings Damaged - Shadowmoon"] = {
169640,
},
["Garrison - Attack - Victory - No Buildings Damaged - Iron Horde"] = {
169641,
},
["Garrison - Attack - Victory - No Buildings Damaged - Ogre"] = {
169642,
},
["Garrison - Attack - Victory - No Buildings Damaged - Shadow Council"] = {
169644,
},
["Garrison - Attack - Victory - Ecology Primals"] = {
169648,
},
["Garrison - Attack - Victory - Ecology Breakers"] = {
169649,
},
["Garrison - Attack - Victory - Ecology Thunderlords"] = {
169651,
},
["Garrison - Attack - Victory - Ecology Shadowmoon"] = {
169652,
},
["Garrison - Attack - Victory - Ecology Iron Horde"] = {
169653,
},
["Garrison - Attack - Victory - Ecology Ogre"] = {
169655,
},
["Garrison - Attack - Victory - Ecology Shadow Council"] = {
169656,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands)"] = {
169727,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands) (Maraad)"] = {
169739,
},
["Entrar a la máquina topo"] = {
169974,
176641,
},
["Abandon Quest - Dirty Rats (Darktide Roost)"] = {
170768,
},
["El Vacío"] = {
400659,
},
["Vacío devorador"] = {
1228182,
},
["[DND] Embedded Gold Icon"] = {
171242,
},
["Montar sobre vehículo curado"] = {
171356,
},
["El Ojo de Aman'Thul"] = {
171458,
},
["Marca de banda 6"] = {
171555,
},
["Marca de banda 7"] = {
171556,
},
["Marca de banda 8"] = {
171557,
},
["Ritual del Vacío"] = {
1214717,
},
["Desactivar"] = {
292785,
},
["Garrison Attack - Max Level Quest"] = {
172806,
},
["Roben - Cocinero de campo - Conversación"] = {
173041,
},
["Elodor Elder Dinner - Conversation"] = {
173171,
},
["Beber poción restauradora"] = {
173848,
},
["Crédito de puerta"] = {
173932,
},
["Temblor de estampida"] = {
174797,
},
["Unused"] = {
247820,
},
["Garrison - Reset Guard Race"] = {
174977,
},
["Rompedor de voluntad"] = {
227670,
},
["Cantidades de recompensa de misión de joyería"] = {
176844,
},
["Crear silbato"] = {
177251,
177252,
177253,
177254,
177255,
177256,
},
["TEST - DND"] = {
177324,
177325,
177326,
177327,
},
["Garrison - Summon Lightning Strike, MANY"] = {
177426,
},
["Trigger Multispells - Complete quest - 34692 (Delegating on Draenor)"] = {
177500,
},
["Nagrand 6.0:JP3 - Launch Quest - News for Nixxie (Alliance)"] = {
177981,
},
["Kill Credit - Nagrand 6.0:JP3 - Broken Precipice - Brokyo's Prized Possession"] = {
177989,
},
["Misión completa - Rastreando misión - Ver cofre cerrado - Horda - Ataque de fortaleza"] = {
178136,
},
["Activa multihechizos - Aceptar misión - El corazón robado"] = {
178146,
},
["Comer cangrejo"] = {
178181,
},
["Quest Failed - Finding a foothold"] = {
178783,
},
["Forcecast - Back up velen - Forces spell 160856 on player"] = {
178790,
},
["Tracking Quest Cleared - See Greblin Fastfizzle (Broken Precipice)"] = {
178846,
},
["Tracking Quest Cleared - See Shelly Hamby (Gloomshade Grove)"] = {
178855,
},
["Tracking Quest Cleared - See Thrall"] = {
178859,
},
["Ride Vehicle [DNT]"] = {
334956,
1281986,
},
["Llamas espirituales"] = {
251131,
},
["Cólera de la Crematoria"] = {
184323,
},
["Cargar Pestañear"] = {
179823,
},
["Oleada de sangre"] = {
438824,
},
["Invasión de la Legión"] = {
384666,
},
["Cosmetic - Bloody Ghost Aura"] = {
180576,
},
["Misión de rastreo completada - Bóveda de Aggramar"] = {
180896,
},
["Misión de rastreo despejada - Bóveda de Aggramar"] = {
180900,
},
["Invocar a Malfurion"] = {
181853,
},
["Invocar a E'lothir"] = {
181855,
},
["Invocar a Koda Garra de Acero"] = {
181856,
},
["Summon Ysera Event Bunny"] = {
181857,
},
["Invocar a Nyandra"] = {
181879,
},
["Destruir farol de Helira"] = {
182107,
},
["Evadir a Guarm: quitarse disfraz Kvaldir"] = {
182109,
},
["Frenesí vil"] = {
237307,
},
["Cosmetic - Drum Stick Hand Visual"] = {
182278,
},
["Conversación de introducción"] = {
198227,
216102,
},
["Búsqueda de alma: forzar lanzamiento - clonar objetivo"] = {
182586,
},
["Arrodíllate ante Helira"] = {
182599,
},
["Consumir magia"] = {
182657,
},
["Luz"] = {
426766,
},
["Carga Sangrepiedra"] = {
182871,
},
["Invocar larvas infecciosas"] = {
183087,
},
["Llamado de la tempestad"] = {
183065,
191761,
},
["Establecer tipo de invasión de estado mundial"] = {
183215,
},
["Invocar portal de la Legión"] = {
183217,
183340,
},
["Engendrar Legión"] = {
183219,
},
["Colocando sensor"] = {
183320,
190825,
},
["Ver Cazador Nocturno"] = {
183613,
},
["Llamas corruptas"] = {
419903,
},
["Crédito por muerte - Misión: tocando las puertas de Valhalla"] = {
183687,
},
["Invocar demonio de invasión aleatorio (Pequeño)"] = {
183770,
},
["Abandonar misión"] = {
185793,
186014,
186149,
186171,
188430,
205469,
206719,
206806,
207214,
208657,
208996,
214310,
216321,
223323,
223489,
398160,
398163,
398164,
398165,
398166,
},
["Mod Scale -17 to -23%"] = {
183953,
},
["Vuela a Dalaran"] = {
212077,
},
["Rayo de cadena"] = {
226422,
},
["Orbe de almas - Desaparición"] = {
184509,
},
["Baile de mascota"] = {
184513,
},
["Uso de mascota"] = {
184514,
},
["Especial de mascota"] = {
184515,
},
["Activador de área de desaparición"] = {
184666,
},
["ForceCast - Creador de clones de demonios"] = {
184772,
},
["Modificación de daño % Done +100% (todas las escuelas de magia)"] = {
184868,
},
["7.0Tesoro artefacto - Altar - Maestro de plegaria"] = {
184961,
},
["Forzar lanzamiento - Arrodillarse ante Helira"] = {
185211,
},
["Fel Wall Prop Breaking - Earth"] = {
185273,
},
["Fel Wall Prop Breaking - Holy"] = {
185418,
190929,
},
["Misión completada"] = {
206864,
},
["DEPURAR - 25 Puntos de demonios"] = {
186212,
},
["Escala de modificación 50-150%"] = {
186243,
},
["Rescatando"] = {
370237,
386239,
},
["Misión de rastreo - Completar misión \"Introducción del Rey dios\""] = {
186498,
},
["Tormenta de relámpagos - Bóveda de Aggramar \"Misión aceptada\""] = {
186670,
},
["Zambullida"] = {
188556,
188694,
},
["Pronóstico - Invocar halcón (Portador de los ojos gigantes)"] = {
186784,
},
["Tirolina"] = {
363673,
363926,
},
["Canto de sirena"] = {
186969,
},
["Kill Credit - Purificación del pozo"] = {
187192,
},
["Visual"] = {
371101,
371291,
436657,
},
["Explosión"] = {
187545,
},
["Fortaleza: astillero, nivel 2"] = {
187787,
},
["Fortaleza: astillero, nivel 3"] = {
187788,
},
["Xhul'horac Spawn Visual"] = {
187836,
},
["Dummy"] = {
279428,
279429,
279431,
279432,
289831,
289832,
289833,
289835,
289837,
289838,
289839,
289840,
289841,
},
["Fragmentos afilados"] = {
209718,
},
["Mod escama 125%"] = {
188236,
},
["Energizar Tempestad"] = {
188372,
},
["Invocar holograma de Cresta Cuervo"] = {
188412,
},
["Dispel Jarod Summon Aura"] = {
188509,
},
["Oleada de Fuego de Tótem de tempestad"] = {
188653,
},
["Quest Shadowsong Reunion Summon Maiev"] = {
188954,
},
["Quest Shadowsong Reunion Summon Jarod"] = {
188955,
},
["Logística mejorada"] = {
189189,
},
["No-creación"] = {
189427,
},
["No serás marcado por Lanza explosiva"] = {
189496,
189765,
},
["Salto celestial"] = {
231166,
},
["Teletransporte al astillero"] = {
189842,
189843,
},
["Vignette (Rally the Wilds) Buff Received"] = {
189866,
},
["Standing Beside Train [INTERNAL ONLY]"] = {
189954,
},
["Hacerse amigo de tortuga"] = {
190210,
},
["Montar vehículo"] = {
193555,
250616,
250637,
250673,
252149,
253291,
253301,
253312,
253313,
253314,
254301,
254304,
254333,
254334,
254379,
254381,
264320,
264321,
264323,
266204,
270231,
270272,
270273,
272858,
272962,
286660,
305367,
305386,
305389,
307416,
308606,
308607,
308608,
333644,
334764,
365029,
374909,
396462,
396464,
407857,
432281,
443717,
452803,
464176,
1215210,
1223660,
},
["Oleada psiónica"] = {
190764,
},
["Final de la escena Las Espadas del Príncipe Caído"] = {
190794,
},
["Choque de puños drogbar"] = {
190980,
},
["Activar Halloween"] = {
191036,
},
["Activar Festival de Invierno"] = {
191040,
},
["Desactivar Fiestas"] = {
191041,
},
["Escala de modificación 95-120%"] = {
191450,
},
["Crecimiento gigante - 200%"] = {
191749,
},
["Mod escama 200%"] = {
191779,
},
["Selección del jugador"] = {
305226,
},
["7.0 Dalaran - Perro furioso"] = {
191828,
},
["Spawn Sabletalon"] = {
192045,
},
["Golpe de relámpago"] = {
356745,
},
["Revolver estofado"] = {
192176,
},
["Dominación de Helya"] = {
192395,
},
["Aguas turbulentas"] = {
358298,
},
["Cancelar aura - Sosteniendo la llave de Charon"] = {
192685,
},
["Torrente de almas"] = {
328323,
328377,
328378,
},
["Potenciar a Thalyssra"] = {
193045,
},
["Alimentar a Silgryn"] = {
193130,
},
["Potenciar a Silgryn"] = {
193133,
},
["¿En qué número de hechizo vamos?"] = {
193181,
},
["Template - Cone AoE Weapon % Damage"] = {
193343,
},
["Nightmare Flight Test"] = {
193517,
},
["¡Ruido sordo!"] = {
193697,
},
["Sin usar"] = {
194092,
},
["Escala de modificación -80%"] = {
194145,
},
["Espejo interdimensional"] = {
194292,
},
["Abrojos"] = {
1315057,
},
["Reactivar ensamblaje Arcano"] = {
194290,
},
["Inicio de baba de Murky"] = {
194394,
},
["Elimina la infusión de Saylanna"] = {
194422,
},
["Eliminar afinidad ley"] = {
194542,
},
["Controlador de succión de maná"] = {
194870,
},
["Vinculador de luz ley - Rojo"] = {
195384,
},
["Vinculador de luz ley - Naranja"] = {
195385,
},
["Trampa del cofre del tesoro desactivada"] = {
195492,
},
["Cofre del tesoro desarmado"] = {
195641,
},
["Siguiente cofre del tesoro"] = {
195654,
195664,
195665,
195666,
195667,
195668,
195671,
195674,
195675,
},
["Último cofre del tesoro"] = {
195680,
},
["Salto doble"] = {
205354,
},
["Enviar evento"] = {
204322,
204323,
204325,
204326,
229505,
},
["Explosión de portal"] = {
196084,
},
["Utilización de Amigo de bolsillo"] = {
196089,
},
["Tomando el control"] = {
203438,
},
["Efecto invocado"] = {
199249,
},
["Escala de modificación 85-100%"] = {
196285,
},
["Visual de enfoque de Luz estelar"] = {
196527,
},
["Varita de Khadgar"] = {
196952,
},
["CSA Test Spell"] = {
197320,
},
["Clima tormentoso"] = {
197420,
200699,
},
["Ejército de uno"] = {
333672,
},
["Tentáculo"] = {
269430,
285205,
},
["Contrahechizo concentrado"] = {
197913,
},
["Marcar a Vorgos para despegue"] = {
198746,
},
["Vuela a Stormheim"] = {
207807,
},
["Módulo de Atraquito: modo de generación de agujero de gusano"] = {
200161,
},
["Módulo de Atraquito: modo reparación"] = {
200158,
},
["Módulo de Atraquito: modo distribución de bocadillos"] = {
200157,
},
["Módulo de Atraquito: modo accesorios"] = {
200155,
},
["Módulo de Atraquito: modo de combate piloteado"] = {
200162,
},
["Hechizo de prueba"] = {
199342,
242495,
},
["Temporal de Larry"] = {
199995,
},
["Prueba"] = {
303089,
303094,
306308,
395073,
395384,
453805,
},
["Modulo de Atraquito: modo visualización de fuegos artificiales"] = {
200160,
},
["Modo de visualización de fuegos artificiales"] = {
367411,
},
["Modo de joyas"] = {
367412,
},
["Crédito por recolectar: mordidas de animal"] = {
200563,
},
["Weapon Trail Test"] = {
200577,
},
["Habla con Ardonu"] = {
200581,
},
["Spider Scene"] = {
200735,
},
["Iniciar interacción de prueba- Valendrel Caído de la Noche"] = {
200890,
},
["Misión de rastreo de bandera: Dorion alimentado"] = {
201068,
},
["Potenciar 2.0 - Enviar evento - Habilitar activador de área"] = {
201083,
},
["Potenciar a Oculeth"] = {
201451,
},
["Saludos piratas"] = {
201461,
},
["Daga del Imperio Negro"] = {
285297,
291288,
},
["Temblor de cámara - Grande"] = {
209055,
},
["Cancelar aura - Gafas de armatesta"] = {
201982,
},
["Kill Credit: Toryl encontrada"] = {
202186,
},
["Comunión astral"] = {
450599,
},
["Mejora 2.0 - Teletransporte dentro del calabozo"] = {
202392,
},
["Mod escama 150%"] = {
202427,
},
["Evento de líneas aleatorias de Toryl"] = {
202547,
},
["Potenciar 2.0 - Enviar evento - Oleada de engendros 2"] = {
203010,
},
["Potenciar 2.0 - Enviar evento - Oleada de engendros 3"] = {
203012,
},
["Potenciar 2.0 - Enviar evento - Oleada de engendros 4"] = {
203013,
},
["Garras malignas"] = {
203242,
},
["Dummy Manafiend Interact"] = {
203347,
},
["Disipar marca"] = {
471499,
},
["Desaparecer concentrador de maná"] = {
203572,
},
["Manzanas envenenadas"] = {
203573,
},
["Primavera anticipada"] = {
428937,
},
["Disipar ilusiones"] = {
203887,
217756,
},
["Eyectar pasajero del Cañón Jandvik"] = {
203781,
},
["Despawn Dummy"] = {
203841,
},
["Invocar un maestro ciudadano de Jandvik"] = {
203908,
},
["Teletransporte a arena"] = {
203911,
},
["Invoca a guerrero Jandvik maestro"] = {
203934,
},
["Conversación de cierre"] = {
212419,
216104,
216742,
},
["_JKL - push action set to player"] = {
204038,
},
["Activar comentario de Brandolf"] = {
204055,
},
["Potenciar a Valtrois"] = {
204178,
},
["Desarmar ballesta"] = {
204214,
},
["Evento - Portales de engendramiento"] = {
204249,
},
["Afinidad acuática"] = {
204388,
},
["Confluencia de la naturaleza"] = {
204542,
},
["Crear trampa rúnica"] = {
204575,
},
["Marca de muñeco"] = {
204721,
},
["Lanzamiento de IA"] = {
342225,
342567,
343959,
344099,
},
["_JKL - Multiple Resource Type"] = {
205019,
},
["Collar de dominación"] = {
205061,
},
["Recolectando"] = {
314724,
},
["Planear a Recinto del Disparo Certero"] = {
205366,
},
["Pilotando"] = {
385340,
},
["Eliminar beneficios del aspirante"] = {
205586,
},
["Balista reparada"] = {
205837,
},
["Efecto de aparición de balista"] = {
205845,
},
["TEST Missile IMPACT"] = {
205889,
},
["Autoexplosión de barril de pólvora"] = {
206205,
},
["Eliminar aura de barril de pólvora"] = {
206217,
},
["Desolación corrupta"] = {
206362,
},
["Crédito por misión: barril de pólvora abandonado"] = {
206568,
},
["Misiones de rastreo limpio: ¿Dónde está nuestro vino?"] = {
206606,
},
["Misiones de rastreo de bandera: ¿Dónde está nuestro vino?"] = {
206670,
},
["Canalizar cólera sagrada"] = {
207099,
},
["Teletransporte abajo de la Aguja de la Ciudadela Violeta - Vientomuerto"] = {
207371,
},
["Teletransporte arriba de la Aguja de la Ciudadela Violeta - Vientomuerto"] = {
207374,
},
["Explosión de arpón"] = {
207500,
},
["Crédito por matar de Malfurion"] = {
208446,
},
["Voluntad de la naturaleza"] = {
208707,
},
["Invocar acechadores viles"] = {
208759,
},
["Invocación periódica de esqueleto 2"] = {
209557,
},
["Animar"] = {
317355,
},
["Teletransportarse a Ulduar"] = {
292589,
},
["Barril"] = {
271182,
},
["Fuego de forja"] = {
210347,
},
["Mal preparado"] = {
210421,
},
["Ala afilada"] = {
210553,
},
["Teletransporte en curso"] = {
211120,
211584,
},
["Teletransportando"] = {
211593,
292670,
},
["Vuela al Templo de las Tormentas"] = {
211653,
},
["Kit del cervecero"] = {
211973,
},
["Desarraigo"] = {
1244325,
},
["Engendrar"] = {
265296,
},
["Quitar mascarada"] = {
213462,
226740,
},
["Invocar Abominación Arcana"] = {
213885,
},
["Montando un alce"] = {
214322,
},
["Levantamiento"] = {
273615,
},
["Mod Scale 90-110%"] = {
214567,
},
["Agarre vil y Teletransportación"] = {
214719,
},
["Entrar a Ventormenta"] = {
214723,
},
["Aceptar misión: La carga del Caminante del valle"] = {
215021,
},
["Lanzamiento de jabalina"] = {
351185,
},
["Boost 2.0 - Creatre - Pyroblast Caster - Spawn Actions"] = {
215305,
},
["Entrar al Bastión Violeta"] = {
215687,
},
["_JKL - Aciton Set Focus Bug"] = {
215998,
},
["Resolución ardiente"] = {
216227,
},
["Hasta el final"] = {
216293,
},
["Profanación hedionda"] = {
216408,
},
["Guardia Ramo Cardohoja - Conversación"] = {
217293,
},
["Stomp Fruit Success Dialog Trigger"] = {
217506,
223158,
},
["Invocar vino de escolta de caravana"] = {
218159,
},
["Más entrenamiento: Kill Credit"] = {
218179,
218180,
218181,
},
["Rompiendo gancho"] = {
219203,
},
["Cosmetic - Water Splash on Landing Interrupt 02 - Splash"] = {
220362,
},
["Disparo de Cerdo callejero"] = {
221027,
},
["Cerdo callejero Ult"] = {
221032,
},
["Disparo Grimm"] = {
221076,
},
["Misión aceptada: Un cambio de temporadas"] = {
221339,
},
["El poder de la Legión"] = {
221808,
},
["Hacha Filotormentosa de Hargal"] = {
222331,
},
["Frenesí salvaje"] = {
274240,
},
["Sonido del Gjallahorn"] = {
222701,
},
["Ingresar al Templo Luz Abisal"] = {
222727,
},
["Mod escama 175%"] = {
222912,
},
["Recoge un elekk"] = {
224398,
},
["Recoge un raptor"] = {
224402,
},
["Escudo protector"] = {
225399,
},
["Visión de la Sombra"] = {
225649,
},
["Recoge un múrloc"] = {
225687,
},
["Puerto de transporte de Joel"] = {
226065,
},
["Refugio infusión de ley"] = {
226147,
},
["Haz de maná"] = {
226868,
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
["IGC dissolve test"] = {
227352,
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
["Mod Scale Increase"] = {
228831,
228832,
},
["_JKL - History Test"] = {
228901,
},
["Viaje en bote"] = {
229061,
},
["Dummy Spell"] = {
1287396,
},
["Invocar marchitos enfadados"] = {
229158,
229203,
},
["Teletransporte - Acertijo nimbo"] = {
229462,
},
["Tocar campanilla"] = {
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
["Prueba de Temblor de cámara"] = {
229873,
229874,
},
["Volar a la Fuerte Torre Oscura"] = {
229879,
},
["Terminar"] = {
1285472,
},
["Revisar el escudo activo"] = {
230004,
230053,
},
["Devorar vil"] = {
230008,
},
["Verificación temporal"] = {
230010,
},
["Blindaje vil"] = {
230289,
},
["Cadenas cosméticas"] = {
230352,
},
[""] = {
230508,
269039,
345199,
414785,
},
["Gorgrond - Maddening Whorl Visual - PRK"] = {
230677,
},
["Shadowmoon Dungeon - Ner'zhul - Ritual of Bones Area Trigger - CRT"] = {
230678,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 4 - CRT"] = {
230679,
},
["Demon Vanguard - Boss - Malevolent Crash 2. Create Fel Pool"] = {
230680,
},
["Mage - Arcane Orb"] = {
230681,
},
["Foundry Raid - Beastmaster - Flame Infusion - KLH"] = {
230682,
},
["Foundry Raid - Beastmaster - Superheated Shrapnel - KLH"] = {
230683,
},
["Foundry Raid - Beastmaster - Inferno Breath - KLH"] = {
230684,
},
["Foundry Raid - Iron Maidens - Rogue - Withering Shadows 3. Area Trigger"] = {
230685,
},
["Gorgrond 6.0: zto - Goren Acid Pool"] = {
230686,
},
["Talador - Zorkra's Fall - Shadow Rift"] = {
230687,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 1 (Cosmetic) - CRT"] = {
230688,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 2 (Cosmetic) - CRT"] = {
230689,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 3 (cosmetic) - CRT"] = {
230690,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 3 (cosmetic SIDEWAYS) - CRT"] = {
230691,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 1 (Cosmetic SIDEWAYS) - CRT"] = {
230692,
},
["Talador 6.0 - Mage Tower - Nature Resist Mushroom - GJC"] = {
230693,
},
["Talador 6.0 - Mage Tower - Launch Up Mushroom - GJC"] = {
230694,
},
["Frostfire Ridge - Gronn Grotto - Slowfall - KLH"] = {
230695,
},
["Talador 6.x - Hami - Dash - 03 Area Trigger - Left - MRN"] = {
230696,
},
["TEST GJC"] = {
230697,
},
["Shadowmoon Valley 6.x:LWB - The Shimmering Mor - Vignette - The Crystal Blade of Torvath - Area Tri"] = {
230698,
},
["Foundry Raid - Shaman - Zerk - Cosmetic Fire Wave Right - MRN"] = {
230699,
},
["Foundry Raid - Shaman - Zerk - Cosmetic Fire Wave Left - MRN"] = {
230700,
},
["Talador 6.x - Hami - Dash - 03 Area Trigger - Right - MRN"] = {
230701,
},
["Ostrich - Tier 3 - Flap - 01 Area Trigger - MRN"] = {
230702,
},
["Highmaul Raid - DEBUG - Arena Teleport"] = {
230703,
},
["Auchindoun 6.0 - Azzakel - Demon Pool"] = {
230704,
},
["Blackrock Train Depot - Environment - Teleport To Train Trigger - KJD"] = {
230705,
},
["Spires of Arak:(LWB) - Vignette - The Egg of Varasha - Active VFX"] = {
230706,
},
["Shadowmoon Rune Trap - MRN"] = {
230707,
},
["Spires of Arak:(LWB) - Incense VFX"] = {
230708,
},
["6.0 Ashran - Toy - Proxy Bot"] = {
230709,
},
["Overgrown Outpost - Boss 1 - Trash Cosmetics - 0Xb Area Trigger - MRN"] = {
230710,
},
["Highmaul Raid - House Fire"] = {
230711,
},
["Shadowmoon POI - Safe Area - 5-man Zone - MRN"] = {
230712,
},
["Shadowmoon POI - Safe Area - Entry Point - MRN"] = {
230713,
},
["Shadowmoon POI - Safe Area - 3-man Area - MRN"] = {
230714,
},
["Ashran - Graveyard Immunity - Hallowed Ground (Alliance)"] = {
230715,
},
["Legendary 6.0 - Trail of Garona"] = {
230716,
},
["Sparring Arena - Thundering Heartbeats"] = {
230717,
},
["Ashran - Graveyard Immunity - Hallowed Ground (Horde)"] = {
230718,
},
["Everbloom - Big Fire"] = {
230719,
},
["Everbloom - Small Fire"] = {
230720,
},
["The Coliseum - Teleport to Coliseum Floor Battle Not Started"] = {
230721,
},
["Stormheim: (DLA) - Intro - Static Field Trap"] = {
230722,
},
["Isle of Conquest- Graveyard Immunity - Hallowed Ground (Horde)"] = {
230723,
},
["Isle of Conquest - Graveyard Immunity - Hallowed Ground (Alliance)"] = {
230724,
},
["6.2 Hellfire Raid - Gorefiend - Stomach Exit Trigger - MRN"] = {
230725,
},
["Spires of Arak - Lost Veil Anzu - Entrance Area Trigger"] = {
230726,
},
["6.2 Tanaan - Treasure 000 - Shadow Effect - LWB"] = {
230727,
},
["Broken Shore 7.0 - Ashbringer - Dest Avoidance - Fel Fire Area Trigger - GJC"] = {
230728,
},
["Legion Dungeon - Fel Stream Visual"] = {
230729,
},
["Legion Dungeon - Fel Stream Visual 2"] = {
230730,
},
["Legion Dungeon - Portal Visual"] = {
230731,
},
["6.2 Hellfire Raid - Kilrogg Deadeye - Fel Pool"] = {
230732,
},
["7.0 Legion - Fel - Fel Slagblast"] = {
230733,
},
["Foundry Raid - Hanz & Franz - Smoke Visual"] = {
230734,
},
["7.0 Kirin Tor Shore - Protective Dome - CRT"] = {
230735,
},
["Legion Dungeon - Fel Fire Visual"] = {
230736,
},
["7.0 Azsuna - Rift 01 - East Chasm -> West Chasm"] = {
230737,
},
["7.0 Azsuna - Rift 01 - West Chasm -> East Chasm"] = {
230738,
},
["7.0 Legion Invasion - Impassible Shield"] = {
230739,
},
["7.0 Highmountain - Thunder Totem - Teleport top to base"] = {
230740,
},
["7.0 Artifacts - DH - Havoc - Acquisition - Interrogation - Violet Hold Entrance - GJC"] = {
230741,
},
["7.0 Artifacts - DH - Havoc - Acquisition - Interrogation - Violet Hold Exit - GJC"] = {
230742,
},
["Fel Fire Area Trigger"] = {
230743,
},
["7.0 - Azsuna - Demon Invasion - Fel Beam - CRT"] = {
230744,
},
["7.0 Artifacts - Icecrown - Mal'Ganis Movement Aura - LWB"] = {
230745,
},
["7.0 Naga Dungeon - Wrath of Azshara - Tidal Wave - KLH"] = {
230746,
},
["Warden Dungeon - Trash - Boss 4 - Elune's Light - Ambient"] = {
230748,
},
["7.0 Artifacts - Monk - Start Order Formation - Dust Fall VFX"] = {
230749,
},
["7.0 Artifact - Demon Hunter - Varedis - Throw Glaive (2) Area Trigger 2 - CRT"] = {
230750,
},
["7.0 Artifacts - Druid Shrine - Toy - Aviana's Feather - GJC"] = {
230751,
},
["7.0 Artifacts - Hunter - Surv - Mist Damage - JMC"] = {
230752,
},
["Item - Stormheim - Static Field Trap"] = {
230753,
},
["7.0 Professions - Herbalism - Foxflower Scraps"] = {
230754,
},
["7.0 Artifacts - Frost Mage - Ebonchill Power - Frozen Orb Area Trigger"] = {
230755,
},
["Warden Dungeon - Trash - Spiderling - Barbed Web"] = {
230756,
},
["Creature - Holy Word: Sanctuary"] = {
230757,
},
["Legion Invasion - Legion Creep Test"] = {
230758,
},
["7.0 Artifact - Fury Warr - Thick Fog Area Trigger - CRT"] = {
230759,
},
["Valhallas - Teleporter - From Hunting Grounds - MRN"] = {
230760,
},
["Avenger's Shield (Creature, Scalable, Area Trigger Out and Return)"] = {
230761,
},
["7.0 Helheim Dungeon - Cosmetic - Soul Cage Visuals A - KJD"] = {
230762,
},
["7.0 Helheim Dungeon - Cosmetic - Soul Cage Visuals B - KJD"] = {
230763,
},
["Broken Shore Scenario 7.0 - Area Effects X"] = {
230764,
},
["Warden Dungeon - Boss 4 - Walkway"] = {
230765,
},
["Warden Dungeon - Boss 4 - Door Balcony"] = {
230766,
},
["7.0 Artifacts - Hunter - Surv - Boss Damage Mists - JMC"] = {
230767,
},
["7.0 Suramar: (DLA) - Teleporter Puzzle - Drift Charge"] = {
230768,
},
["7.0 Artifacts - Deadwind Harvester (Warlock) - Ariden Knockback Trigger - TSH"] = {
230769,
},
["Boost 2.0 [Mage] - Area Trigger - Short Cooldowns"] = {
230771,
},
["PvP Talent - Monk - Ride the Wind"] = {
230772,
},
["Darkbrul Arena - Deep Shadows"] = {
230774,
},
["7.0 Adventure - PvP Towers - Arcane Orb - DWAB"] = {
230775,
},
["Darkbrul Arena Exit"] = {
230776,
},
["Darkbrul Arena Exit (Visual Only)"] = {
230777,
},
["7.0 Highmountain - Adventure (\"Mists Take You\", Mistladen Windfury 00, Area Trigger ) - ZtO"] = {
230778,
},
["Azsuna Finale - Khadgar's Shield - PRK"] = {
230779,
},
["7.0 Artifact - Druid - Rest - Acquisition - Emerald Dream - Choking Fog Area Trigger - GJC"] = {
230780,
},
["7.0 Artifacts - Nexus Vault - Heated Ground Trigger - TSH"] = {
230781,
},
["Suramar Raid - Dooomlord - Treasure Trest Visuals - MRN"] = {
230782,
},
["7.0 Artifacts - Druid - Guardian - Claws of Ursoc Barrier - Active VFX - LWB"] = {
230783,
},
["7.0 Artifacts - Nexus Vault - Arcane Ground Trigger (Narrow) (CSA)"] = {
230784,
},
["7.0 Artifacts - Nexus Vault - Unstable Ground Trigger (CSA)"] = {
230785,
},
["7.0 Artifacts - Rogue - Subtlety - Stage 1 - Center Damage Trigger - GJC"] = {
230786,
},
["7.0 Artifacts - Rogue - Subtlety - Stage 4 - Center Damage Trigger - GJC"] = {
230787,
},
["7.0 Val'Sharah - Temple of Elune - Moonbeam Visual (JAK)"] = {
230788,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap Large - SBV"] = {
230789,
},
["7.0 Artifacts - Monk - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230790,
},
["7.0 Artifact - Holy Paladin - Light Sphere - CRT"] = {
230791,
},
["7.0 - Destiny Unfulfilled - Raid Marker Red  - CRT"] = {
230792,
},
["7.0 - Destiny Unfulfilled - Raid Marker Blue  - CRT"] = {
230793,
},
["7.0 - Destiny Unfulfilled - Raid Marker Purple - CRT"] = {
230794,
},
["Stormheim - Southern Coast - Drake Food - RZN"] = {
230795,
},
["7.0 Highmountain: zto - Skyhorn Strafing Run"] = {
230796,
},
["7.0 Artifacts - Rogue - Assass - Acquisition - Stage All - Crowd Concealment - GJC"] = {
230797,
},
["Stormheim - Gates of Valhallas - Holy Fog (Small)"] = {
230798,
},
["Stormheim - Gates of Valhallas - Holy Fog (Large)"] = {
230799,
},
["7.0 - Destiny Unfulfilled - Raid Marker Orange - CRT"] = {
230800,
},
["7.0 Suramar - Moon Guard - Bubble Visual (JAK)"] = {
230801,
},
["7.0 Azsuna Adventure - Rare Elite Forever Rise - Hippogryph - 03 Area Trigger - Right - KLH"] = {
230802,
},
["7.0 Azsuna Adventure - Rare Elite Forever Rise - Hippogryph - Left - KLH"] = {
230803,
},
["Mage - Frozen Orb <PvP Talent Version>"] = {
230804,
},
["7.0 Artifacts - Priest - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230805,
},
["7.0 Val'sharah: zto - \"Lost Wisp\" - Grouper Trigger"] = {
230806,
},
["7.0 Artifacts - Warrior - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230807,
},
["7.0 Artifacts - Shaman - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230808,
},
["7.0 Artifacts - Warlock - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230809,
},
["7.0 Val'sharah - Fog Beast Spawn Area Trigger (RKS)"] = {
230810,
},
["Mage - Frozen Orb"] = {
230811,
},
["7.0 Artifacts - Deadwind Executioner - Weapon Visual - TSH"] = {
230812,
},
["7.0 Artifacts - Paladin - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230813,
},
["7.0 Artifacts - DH - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230814,
},
["7.0 Nightmare Raid - UnGoro Trash - Nightmare Pool - SAN"] = {
230815,
},
["7.0 Nightmare Raid - Trash - Tainted Bloodpetal Lasher - Spores 1. Area Trigger - SAN"] = {
230816,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 1 (CSA)"] = {
230817,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 2 (CSA)"] = {
230818,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 3 (CSA)"] = {
230819,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap Rune - SBV"] = {
230820,
},
["7.0 Artifacts - DK - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230821,
},
["7.0 Artifacts - Rogue - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230822,
},
["7.0 Artifacts - Mage - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230823,
},
["7.0 Professions - Fishing - Margoss' Retreat - Glow - PRK"] = {
230824,
},
["7.0 Order Hall - Warrior - Ch 3 - Ulduar - Fel Barrier - SBV"] = {
230825,
},
["7.0 Order Hall - Warrior - Ch 3 - Ulduar - Fel Barrier Large - SBV"] = {
230826,
},
["7.0 Suramar - City - Chapter Four - Lightning Cloud Spell Visual (JAK)"] = {
230827,
},
["Suramar Raid - Doomlord - Fel Goop - MRN"] = {
230828,
},
["7.0 Artifacts - Order Hall Portal - Warrior (CSA)"] = {
230829,
},
["7.0 Val'Sharah - Black Rook Rumble - Damage Powerup "] = {
230830,
},
["7.0 Val'Sharah - Black Rook Rumble - Speed Powerup "] = {
230831,
},
["7.0 Val'Sharah - Black Rook Rumble - Defense Powerup "] = {
230832,
},
["7.0 Val'Sharah - Black Rook Rumble - Healing Powerup "] = {
230833,
},
["7.0 Val'Sharah - Black Rook Rumble - Stealth Powerup "] = {
230834,
},
["7.0 Suramar: (DLA) - Arcway Scenario - Thalyssra's Barrier"] = {
230835,
},
["7.0 Artifacts - Druid - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230836,
},
["7.0 Artifacts - Hunter - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230837,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap - SBV"] = {
230838,
},
["Invocar marchitados hambrientos"] = {
230840,
},
["Invocar marchitos hambrientos"] = {
230841,
},
["Visual de Activador de área - Portal vertical persistente del Martillo Crepuscular"] = {
231276,
},
["Teletransporte de Elisande"] = {
231470,
},
["Salva de nieve"] = {
231487,
},
["Explosión arcana"] = {
231899,
231902,
},
["Invocar elementales de tiempo pequeños"] = {
232193,
232194,
},
["Disipar aura de invocación de Jarod"] = {
232600,
},
["Volar a la Costa Quebrada"] = {
233134,
233518,
233953,
},
["Forma de las sombras"] = {
284439,
},
["D'Bynn"] = {
233541,
236560,
},
["Fuego sagrado"] = {
1309090,
},
["Navegando"] = {
1261691,
},
["Elegir Salón de la orden"] = {
234552,
},
["Trampa de huesopúa"] = {
244908,
},
["Taxi"] = {
337456,
397463,
},
["Domo de las sombras"] = {
235294,
},
["Escape de vuelo"] = {
235540,
},
["Presencia espiritual"] = {
1213779,
1213780,
1250990,
1265128,
},
["Carga de salto - Terreno objetivo"] = {
235741,
},
["Paso de las sombras"] = {
296264,
},
["Corrompido por magia vil"] = {
236137,
},
["Atracador solar"] = {
236182,
},
["Campamento contaminado - Todos muertos"] = {
236267,
},
["Cosmético - Ejército de muertos - 2 - Efecto periódico"] = {
236570,
},
["Visual de Barrera de draco"] = {
237248,
},
["Rotura planar"] = {
237370,
},
["Conversation"] = {
278238,
281693,
281697,
1229004,
},
["Niebla vil"] = {
240907,
},
["Cosmético- Estado de aura de fantasma rojo"] = {
237904,
},
["7.2 Broken Shore: zto - Drogbar Fists (RKS)"] = {
238426,
},
["Carrera de caballos - Portal - Visual"] = {
238525,
},
["Prueba de Doug - hechizo nuevo para visuales"] = {
238632,
},
["Corrompido con energía vil"] = {
239088,
239444,
},
["Mejora de Esenciavil"] = {
239139,
239140,
239141,
},
["Escena final"] = {
239499,
},
["Tiempo de reutilización de campaña"] = {
239972,
},
["Costa Quebrada - Cosmético - Ejército de muertos - 2 - Efecto periódico"] = {
240011,
},
["Polymorph"] = {
246597,
255349,
255350,
259150,
},
["Entrar a la Gesta Costa Quebrada"] = {
240156,
},
["Ira ciega - Niebla ligera"] = {
240241,
},
["Ira ciega - Niebla intermedia"] = {
240242,
},
["Ira ciega - Niebla densa"] = {
240243,
},
["Cosmetic - Vision Orb State"] = {
240392,
},
["AI Gulch"] = {
240424,
},
["Magni Cosmetic"] = {
240441,
240442,
},
["AI Gulch Start"] = {
240504,
},
["AI Gulch Stop"] = {
240505,
},
["Gran mella"] = {
241179,
},
["Cosmético - Quemadura ácida"] = {
241314,
},
["Desplegar matriz de reconstitución"] = {
241512,
},
["Escala de modificación -40% a -60%"] = {
241643,
},
["_JKL - Search Test word1word2"] = {
241707,
},
["Cosmetic - Nightmare State"] = {
241782,
245004,
},
["Apertura"] = {
242078,
},
["Conciencia culpable"] = {
424856,
},
["Disipación de las sombras"] = {
242695,
},
["Elección de zona de Kul Tiras"] = {
242771,
},
["Mod Scale 175%"] = {
242845,
},
["Get Wyrmtongue's Cache Key DNT"] = {
243198,
},
["Fuego de artificio de Dalaran"] = {
243501,
},
["Runa mogu - Visual"] = {
243633,
250621,
},
["Spawn Bunny"] = {
243850,
},
["Pterrordáctilo"] = {
243919,
246244,
264306,
264307,
264731,
270258,
305241,
305242,
305243,
},
["Cuernoatroz"] = {
243944,
},
["Aprender hechizo"] = {
435312,
},
["_JKL - Copy in place example"] = {
244409,
},
["Escape"] = {
279332,
},
["Invocar tentáculos potenciados"] = {
245037,
},
["Cubrir hechizo"] = {
296427,
},
["Camera: Test - IGC"] = {
245732,
},
["Inkrot Transmog Test Spell"] = {
245755,
},
["AI Cast"] = {
277683,
281464,
298071,
310053,
311257,
311258,
311259,
317527,
319372,
329358,
},
["Movimiento oscuro"] = {
245789,
},
["Cargar municiones"] = {
246201,
246311,
},
["Terror de Urok"] = {
246275,
},
["Flame State"] = {
246496,
},
["Oro"] = {
384520,
},
["Caminar"] = {
398149,
},
["Send Event: Meet Velen Complete"] = {
247385,
},
["Bote de Randall"] = {
247435,
},
["Colocando incienso"] = {
247502,
},
["Hierro"] = {
261664,
},
["_JKL - AI Behavior Tree Test"] = {
248536,
},
["Boost 2.0 - Immune Damage - Cast Visual"] = {
248570,
},
["_JKL - Behavior Tree - Cancel Marker Aura - X"] = {
248726,
},
["Troll Forest Cafe: Area Trigger Rain F/X"] = {
249199,
},
["Shadow State"] = {
249500,
},
["Salir de la nave"] = {
249568,
},
["Fel State"] = {
249595,
},
["Reparando"] = {
1241817,
},
["Visual de corriente del Vacío"] = {
250522,
},
["Esfera animada"] = {
250716,
255731,
},
["Shadow Pounce Achievement Effect"] = {
250747,
},
["Visual de orbe del Vacío"] = {
250809,
},
["Flama purificadora"] = {
286467,
},
["Petaca de Flynn"] = {
251027,
},
["Desmenuzar"] = {
1227756,
},
["Urok's Area Trigger"] = {
251629,
},
["Restablecer hechizo"] = {
251720,
},
["Máquina topo"] = {
390156,
},
["Infusión alquímica"] = {
252927,
},
["Bombardeo de la Legión"] = {
255713,
257364,
},
["En comunión"] = {
327943,
327944,
327945,
},
["Runa arcana"] = {
254082,
},
["Bendición del honrado"] = {
254210,
},
["Ju'ngo Area Trigger"] = {
254357,
},
["Liberar a Tor'paantos"] = {
254817,
},
["Larry VFX Test"] = {
255507,
},
["Torrente de relámpagos"] = {
444057,
},
["Explosión de arenador"] = {
255698,
},
["7.3.5 Nightborne - Void Creep Trail (RKS)"] = {
255704,
},
["Hechizo de prueba 2"] = {
256466,
},
["_JKL - Favorites Auto Add Test"] = {
256602,
},
["Move"] = {
256713,
},
["REUSE ME (DNT)"] = {
282541,
},
["Infusión de azerita"] = {
275806,
275812,
275819,
},
["Teletransporte a Atal'Dazar"] = {
257700,
},
["Teletransporte a Puerto Libre"] = {
257701,
},
["Canalización de bruja"] = {
266050,
},
["Teletranportarse al Portal de la Fuente del Sol"] = {
257999,
},
["Furia de Talanji"] = {
258066,
},
["Generic - Demon Creator Full Heal"] = {
258193,
},
["Kill Credit (DNT)"] = {
289210,
289938,
320090,
361456,
386217,
399737,
406114,
},
["Teletransportarse a ubicación de escena final"] = {
258348,
},
["Restos de armadura"] = {
261713,
},
["Recuerdo"] = {
1304189,
},
["Explosión necrótica"] = {
315907,
},
["Trampa de cloaca"] = {
258639,
},
["REUSEME"] = {
372867,
372889,
},
["Jeremy's Test Spell"] = {
258688,
},
["_JKL - SQL - Chain Cast 03a"] = {
258704,
},
["_JKL - SQL - Chain Cast 03b"] = {
258705,
},
["_JKL - SQL - Chain Cast 02"] = {
258706,
},
["_JKL - SQL - Chain Cast 01"] = {
258707,
},
["Bala fatal"] = {
259162,
},
["Client Scene Start (DNT)"] = {
259564,
},
["Podredumbre ilimitada"] = {
273056,
},
["Start Personal Phase (DNT)"] = {
259685,
},
["Completamente satisfecho"] = {
259953,
},
["Destruir larva"] = {
260418,
},
["Ayudando"] = {
410174,
},
["Escala de modificación 130%"] = {
260742,
},
["¡Escuadrón goblin, al ataque!"] = {
261223,
},
["Éxito"] = {
383655,
},
["Montar vagoneta"] = {
261487,
},
["Interact - Doodad & Creature Test - Quest Complete Spell"] = {
261501,
},
["Interact - Doodad & Creature Test - Quest Complete Display Spell 01"] = {
261502,
},
["Interact - Doodad & Creature Test - Quest Complete Display Spell 02"] = {
261504,
},
["Carga silítida"] = {
261959,
},
["Cebo en el agua"] = {
262003,
},
["JKL - Overwrite test"] = {
262437,
},
["Sonido de avión de lanzamiento de suministros aéreos"] = {
262457,
},
["_JKL - Revert Test"] = {
262533,
},
["Pergamino flotante"] = {
263241,
},
["Impacto de vara de fuego"] = {
263403,
},
["Resguardo de alma"] = {
310588,
},
["Avatar del desierto"] = {
263633,
263851,
},
["Aparición de basura"] = {
263753,
},
["Marmota"] = {
263897,
},
["Invocar leñador atrapado"] = {
263955,
},
["Potenciación con azerita"] = {
275765,
295050,
296706,
302866,
},
["Colocando distracción"] = {
264310,
},
["Wisp Credit"] = {
264366,
},
["Caparazonazo"] = {
363729,
},
["Hechizo de ataque"] = {
264429,
},
["Cleanup Enraging Vapors"] = {
264873,
},
["Elaborar poción"] = {
265060,
265064,
},
["Francesco Test - Aura"] = {
265156,
},
["Summon Shredder Reset Cooldown"] = {
265188,
},
["8.0 Drustvar - Corlain - Summon Winston (Vehicle) - Blow Whistle - Audio"] = {
265380,
},
["Mod Scale 115%"] = {
265731,
},
["Invocar chatarra"] = {
266078,
},
["Sin cadenas"] = {
266160,
266300,
},
["Absorción de azerita"] = {
278126,
284976,
284978,
},
["Estatua derribada"] = {
266987,
},
["Cólera de Vorrik"] = {
267349,
},
["Disc Boss Phase One Token Dummy"] = {
267596,
},
["Disc Boss Default Token Dummy"] = {
267599,
},
["Disc Boss Phase Mythic  Token Dummy"] = {
267600,
},
["Muerte de fungimántico"] = {
267654,
},
["Purga purificadora"] = {
269057,
},
["Ride Vehicle"] = {
276783,
276788,
276789,
276796,
276799,
276801,
},
["Cleanup Water Bucket"] = {
268390,
},
["Subirse a la caravana"] = {
268492,
},
["_JKL - Spawn Spell Test"] = {
268760,
},
["Torrente arremolinado"] = {
268768,
},
["Sonando"] = {
351673,
351724,
351726,
351727,
351729,
351730,
351731,
351732,
},
["_BUG - Revert Across Schemas With Clobber"] = {
268964,
},
["Vuelo al Altar de Putrefacción"] = {
269323,
},
["Porcentajes de salud de Dazar"] = {
269563,
},
["Explosión de azerita"] = {
283405,
},
["Ola sangrienta"] = {
462268,
},
["Raíz de tallo marino"] = {
270011,
},
["Montar carreta"] = {
270229,
},
["Misil espiritual"] = {
270476,
},
["Aparición de espíritu de trol amigable"] = {
270691,
},
["Mordedura de Akunda cargada"] = {
270885,
},
["Agregar invocación mítica"] = {
271099,
},
["Destrucción de cadenas de mina marina"] = {
271535,
},
["Acción 4"] = {
271825,
},
["Acción 5"] = {
271826,
},
["Mod Scale -23%"] = {
272359,
},
["Plato de ceburón elegido"] = {
272722,
},
["Comida de ceburón elegida"] = {
272725,
},
["Desafío de Jani fallado"] = {
273156,
},
["Ping Nathanos"] = {
285245,
},
["_JKL - Stamp Test"] = {
273989,
},
["Comer hasta explotar"] = {
274078,
},
["Siege Trigger"] = {
274114,
279613,
},
["Arenas cambiantes"] = {
274234,
},
["Zul Phase Transition DJ Entry"] = {
274401,
},
["Tic"] = {
274430,
},
["Tac"] = {
274431,
},
["Protocolo de desactivación remota"] = {
274616,
},
["Recolectar plata de tormenta sin santificar"] = {
274691,
},
["Gran mención de los Klaxxi"] = {
275036,
},
["P3 Transition Visual"] = {
275151,
275152,
275153,
},
["Ofrenda del vacío"] = {
275213,
},
["Expulsión gélida"] = {
1214015,
},
["Crear calavera"] = {
276065,
334787,
},
["Generic Ping to Self"] = {
276818,
336798,
},
["Quitar sufrimiento"] = {
277268,
},
["Sudario del arcanista"] = {
277748,
},
["[DNT] Jen's Flavor Spell"] = {
278686,
},
["Looted Treasure"] = {
278794,
},
["On the Eve - Kill Credit"] = {
278870,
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
["Phasing"] = {
279125,
279126,
279127,
279128,
},
["Plaga de Zem'lan"] = {
279237,
},
["Campeón de los vulperas"] = {
279238,
},
["Montadunas"] = {
279239,
279240,
279241,
279242,
},
["Un loa de cuento"] = {
279257,
},
["De bar en bar"] = {
279258,
},
["[DNT] Kill Credit"] = {
324477,
324478,
324481,
328646,
328648,
328653,
328962,
359505,
444513,
447011,
1213844,
1217264,
1246101,
1247299,
1254087,
1258079,
1258897,
1286023,
1286647,
1291096,
1314386,
},
["[DNT] Cancel Aura"] = {
308093,
453891,
453907,
1290663,
1291829,
1325498,
1325752,
},
["[DNT] Flavor Spell"] = {
279295,
279296,
279297,
279298,
},
["Backup Spell [DNT]"] = {
396942,
397028,
397029,
},
["Ingresar a máquina topo"] = {
398460,
},
["Potenciando el Corazón de Azeroth"] = {
279991,
280026,
280029,
284183,
},
["Firelands Lava Visual DNT"] = {
280090,
},
["Aumento de nivel de objeto del Corazón de Azeroth"] = {
295717,
},
["Bandera de rastreo"] = {
1260255,
},
["Marcar invocaciones: Abandonar Bomba va"] = {
280836,
},
["En la víspera - Crédito de muerte"] = {
281118,
},
["Lil' Siege Tower Attack (DNT)"] = {
281220,
},
["Lil' War Machine Attack (DNT)"] = {
281232,
},
["Doug Test - Rampage"] = {
281316,
},
["[DNT] Interact"] = {
283856,
283859,
285456,
285458,
},
["[DNT] Send Event"] = {
432360,
432456,
432553,
1242888,
},
["[DNT] Finale Summons"] = {
281673,
281677,
281680,
281683,
281687,
},
["Fail Quest \"Cities in Dust\" [DNT]"] = {
281701,
},
["Minnow Vac - Spawn Fish"] = {
281948,
},
["Cebo de cien brazas"] = {
281953,
},
["Erics Test"] = {
282000,
},
["Tridente del océano profundo"] = {
283088,
},
["Limpieza de bombas de humo"] = {
282335,
},
["¡Invención!"] = {
282591,
},
["Encuentra la reliquia del océano"] = {
282698,
282712,
282714,
},
["Portal de las sombras"] = {
282718,
297663,
},
["Animar escombros"] = {
282767,
},
["Our War Continues Kill Credit"] = {
282948,
},
["Dar carta"] = {
282950,
},
["Portal Effect: Suramar Jeweled Estate"] = {
283001,
},
["Portal Effect: Northrend Bronze Dragonshrine"] = {
283081,
},
["Cabeza de tridente"] = {
284416,
},
["Asta de tridente"] = {
284417,
},
["Explosión de azerita dirigida"] = {
283224,
},
["Visión de las sombras"] = {
422392,
},
["Portal Effect: Dazar'alor"] = {
283546,
},
["frost nova cosmetic"] = {
283589,
},
["Eliminar mantener invocaciones"] = {
283605,
},
["Desconcertado"] = {
460927,
},
["Piedra del Vacío encontrada"] = {
283669,
},
["Paint Sprayers - Green"] = {
284248,
},
["Xal'atath, Daga del Imperio Negro"] = {
284289,
},
["Palabras de Akunda"] = {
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
},
["Lanzatornillos"] = {
292692,
297952,
},
["Baluarte solar"] = {
284547,
},
["Arcane Teleport Beacon"] = {
284612,
284617,
284619,
},
["Llamas de A'lar"] = {
284638,
284640,
},
["Invocar a A'lar"] = {
284648,
},
["Ping Sira"] = {
284677,
},
["Encendiendo"] = {
285455,
},
["Cancel Auras (DNT)"] = {
285043,
},
["GreenReset"] = {
285138,
},
["AI Grant Healthstone Charges"] = {
285192,
},
["Ráfagas de ventilación"] = {
1216286,
1216397,
},
["Torcer el puñal"] = {
285436,
},
["The Dead of Night Wrap Up"] = {
285463,
},
["Dead of Night Wrap Up"] = {
285464,
},
["Initial talk at Rastakhan's body (DNT)"] = {
285563,
291575,
},
["Colocar a Xal'atath"] = {
285862,
},
["Starboard Boarding Party Spawn"] = {
286470,
},
["Espíritus en armonía"] = {
286488,
},
["Vuelta en cohete"] = {
286860,
},
["Lanzamiento de bombardero"] = {
286863,
},
["Vuelta en Bombardero de Pozzik"] = {
286926,
},
["Teletransporte al portanaves"] = {
286952,
},
["En piloto automático"] = {
286964,
313079,
},
["¡Fuera de control! (Teletransporte)"] = {
286966,
},
["Fuera de control (Advertencia)"] = {
286968,
344601,
344652,
428935,
449230,
},
["¡Fuera de control! (Periódico - Advertencia)"] = {
286969,
},
["Cancelar: En piloto automático"] = {
286972,
},
["Visuales de Bombardero de Pozzik"] = {
287002,
},
["Cancelar: Listo para luchar"] = {
287011,
},
["Piloto de girocóptero - Hombre 01"] = {
287035,
305608,
},
["Montar a Grong"] = {
287061,
287393,
287394,
287395,
287396,
287397,
},
["Port Boarding Party Spawn"] = {
287189,
},
["Explosión de gas de añublo"] = {
287236,
},
["Tiki Army - Ride Aura (Ritual)"] = {
287326,
},
["Teletransporte a Cámaras de Piedra"] = {
288106,
},
["Tormenta inminente"] = {
376117,
},
["Doomsoul - Ride Aura"] = {
288446,
},
["Visuales del Alma de Fatalidad"] = {
288480,
},
["Visuales de Alma de Fatalidad (Ritual)"] = {
288489,
},
["Empujar botín"] = {
456076,
},
["Rastakhan Teleport Cheat"] = {
288820,
},
["Prelate Teleport Cheat"] = {
288833,
},
["Headhunter Teleport Cheat"] = {
288834,
},
["Siegebreaker Teleport Cheat"] = {
288837,
},
["Bwonsamdi Teleport Cheat"] = {
288838,
},
["Xal'atath despierta"] = {
289161,
},
["[DNT] - Flavor Spell 9"] = {
303150,
},
["Prisión lumínica"] = {
289747,
},
["Zuldazar Reuse Spell 06"] = {
289795,
},
["Protocolo protector"] = {
289817,
},
["¡Fuego rápido!"] = {
289845,
},
["El mejor de Gnomeregan"] = {
290039,
},
["Abandon Quest (No Teleport)"] = {
290153,
},
["Rompebot de batalla"] = {
290465,
},
["Invocaciones de santuario ancestral"] = {
290503,
},
["Mota de poder antiguo"] = {
290518,
},
["Electrozap 5000"] = {
290592,
290628,
296296,
},
["Cañón volátil"] = {
290651,
293083,
},
["Arma 4"] = {
290612,
},
["Reenergizante de robots"] = {
290600,
291809,
},
["Teleport [DNT]"] = {
332558,
389613,
397556,
397557,
397558,
397562,
397563,
397564,
439845,
440318,
440321,
451540,
1226778,
},
["Despawn Mechs"] = {
290706,
},
["Despawn Mechs 2"] = {
290767,
},
["Restablecer lucha con orco"] = {
290782,
},
["Tutorial - Camera (DNT)"] = {
290800,
},
["Tutorial - Turn In Quest  (DNT)"] = {
290804,
},
["Tutorial - Minimap (DNT)"] = {
290805,
},
["Tutorial - Select an Enemy (DNT)"] = {
290806,
},
["Tutorial - Attack an Enemy (DNT)"] = {
290807,
},
["Aplicar 1 piezas < 10"] = {
290877,
},
["Aplicar 10 piezas (engendrar)"] = {
290893,
},
["Aplicar 10 piezas (reposición)"] = {
290894,
},
["Restablecer lucha con Jenkins"] = {
290914,
},
["[DNT] Cancel Vehicle"] = {
422607,
},
["Crear 3 piezas de repuesto"] = {
291195,
},
["8.1.5 Magni - Open Sesame"] = {
291199,
},
["8.1.5 Magni - Activate Consoles"] = {
291206,
},
["Otorgar yunque"] = {
291312,
},
["Montón de oro"] = {
1227528,
},
["Class Bombastic Move (DNT)"] = {
292157,
292160,
292161,
292163,
292165,
292168,
},
["Reacción de activación de consola"] = {
292265,
},
["Brush With Death - Trial Canceled"] = {
292276,
},
["Supercolisionador"] = {
292366,
297944,
},
["Start Conversation: Zandalari Start Accept"] = {
292535,
},
["Destroy Items (DNT)"] = {
292656,
},
["Entrega especial de Ricket"] = {
293066,
293069,
466453,
},
["Cordura perdida"] = {
292681,
},
["Limpiar migración"] = {
292812,
},
["Efecto de portal: Límite del Destino"] = {
292834,
},
["Kill Credit - Drum of the Maelstrom"] = {
292959,
},
["[DNT] Flag Tracking Quest"] = {
367037,
406027,
},
["Dar pellejos al jugador"] = {
293049,
},
["Racetrack: Console 1 - Ride Aura"] = {
293122,
},
["Racetrack: Vehicle - Ride Aura"] = {
293163,
},
["Racetrack: Console 2 - Ride Aura"] = {
293337,
},
["Racetrack: Console 3 - Ride Aura"] = {
293338,
},
["Racetrack: Console 4 - Ride Aura"] = {
293340,
},
["Racetrack: Console 5 - Ride Aura"] = {
293341,
},
["Racetrack: Console 6 - Ride Aura"] = {
293342,
},
["Racetrack: Console 7 - Ride Aura"] = {
293343,
},
["Racetrack: Console 8 - Ride Aura"] = {
293344,
},
["Mejorar"] = {
385392,
385394,
385395,
385396,
},
["Placas malditas"] = {
293867,
},
["Gujazuka"] = {
294108,
},
["Derrame de pintura"] = {
294205,
295370,
},
["Revisar batería gastada"] = {
294233,
},
["Activar torre de seguridad"] = {
294235,
},
["\"The Stuff Dreams Are Made Of\" Clean Up"] = {
294586,
},
["Aliados convocados"] = {
294851,
},
["Bloqueador en huida"] = {
294975,
},
["Fin del Crisol"] = {
294997,
},
["Relé de transporte nulificador"] = {
295207,
},
["Dolor fantasma"] = {
295527,
},
["Cancel Golem Ritual Aura (DNT)"] = {
295468,
},
["Escala de modificación -20%"] = {
295566,
},
["Debug Chests"] = {
295631,
},
["Summon Bag of Cloth (DNT)"] = {
295880,
},
["Pulso oscuro"] = {
437476,
},
["Purificar tótem"] = {
296265,
},
["Invocar cangrejo"] = {
361043,
373504,
},
["Aventón de espiacielos mecánico"] = {
296463,
},
["Crecimiento coralino"] = {
299689,
},
["Cancel Cleansing Shards Aura"] = {
296618,
},
["Sistema de defensa de espiral Tesla"] = {
296731,
},
["Mejora de objeto"] = {
296758,
297032,
306008,
306011,
306012,
},
["Invocar a Niuzao"] = {
296818,
},
["Ir a otra parte"] = {
297011,
},
["Crear esquema de núcleo de poder"] = {
297068,
},
["Estallido atronador"] = {
297457,
},
["Llamas intensas"] = {
297539,
},
["Cast Ice [DNT]"] = {
297583,
},
["Cancelar Mantener invocaciones"] = {
298091,
},
["Untalent Raid"] = {
298243,
},
["Viaje de Simetría"] = {
298248,
},
["Cancel Auras"] = {
298313,
298315,
330759,
},
["Choose to be Disloyal [DNT]"] = {
298408,
},
["Speak with Thrall Kill Credit [DNT]"] = {
298410,
},
["Pulverizador de pintura: Naranja"] = {
298469,
},
["Pulverizador de pintura: Azul"] = {
298471,
},
["Thrown Trash Impact(MDE)"] = {
298483,
},
["Destruyendo catapulta"] = {
298501,
},
["Save Baine Credit [DNT]"] = {
298638,
},
["Speak with Nathanos Kill Credit [DNT]"] = {
298977,
},
["Reset Choice Quest [DNT]"] = {
299040,
},
["Speak with Lor'themar Credit [DNT]"] = {
299122,
},
["Tonqueluchas"] = {
299209,
},
["Visión del Vacío"] = {
299218,
299227,
299278,
302419,
},
["Cosmético - Influencia del conducto del vacío"] = {
299244,
},
["Acariciar mascota"] = {
299578,
},
["Crocolisco"] = {
299618,
},
["Nefarian"] = {
299660,
},
["Danza marina"] = {
299826,
},
["Gran salpicadura"] = {
458166,
},
["[DNT] Credit - Objective Complete"] = {
315449,
},
["Escuchar a escondidas"] = {
299908,
},
["Vejiga llena de aire"] = {
299997,
},
["Candelabro"] = {
300093,
},
["Corriente de ánima"] = {
300112,
},
["Seguir ruta de transporte"] = {
300246,
},
["[DNT] Remove Item"] = {
381600,
381895,
381941,
382462,
},
["Arrojar basura"] = {
324150,
},
["Scott Test Interactible Conditions"] = {
301202,
},
["Follow Taxi Path"] = {
301203,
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
["La Puerta de los Dobles"] = {
301595,
},
["Imagen de Azshara"] = {
301597,
},
["Jake Test Interactible Conditions"] = {
301631,
},
["Escala de modificación 120%"] = {
301651,
},
["Seen Horde (DNT)"] = {
301707,
},
["Fuego cosmético (estructura)"] = {
301908,
},
["Escupitajo de monedas"] = {
302038,
302039,
},
["[DNT] Teleport"] = {
311095,
433558,
1225740,
1225811,
1227094,
1227433,
1246474,
1247373,
1250422,
1258119,
1259271,
1260727,
1262039,
1265365,
1265368,
1270578,
1278024,
1278031,
1278032,
1294893,
1294907,
},
["Paseo en OOX-Bombardero/MG"] = {
302217,
},
["Solesa Naksu [DNT] Name"] = {
302257,
},
["Anti-Gravity Backpack Ride [DNT]"] = {
302764,
},
["Placeholder [DNT]"] = {
303030,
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
["jkwon test 5a"] = {
303106,
},
["Supresión aérea"] = {
303151,
},
["¡Plop!"] = {
303327,
},
["Equipar armas de azerita"] = {
303464,
},
["Parrilla de Junkbrat"] = {
303785,
},
["Larry Testing 11508"] = {
303512,
},
["Kate's Dummy Spell [DNT]"] = {
303514,
},
["[DNT] Stealth Gauntlet Clean Up"] = {
303528,
},
["Flag Tracking Quest [DNT]"] = {
396944,
397059,
},
["Botín de huevo"] = {
303962,
},
["Incubando zoatroide"] = {
303965,
},
["Esto huele a medusa"] = {
303966,
},
["Separación sombría"] = {
342134,
},
["Ping [DNT]"] = {
1238022,
},
["Cambiar botín"] = {
304596,
304597,
304598,
},
["Invocar boca de dragón"] = {
361078,
},
["Prueba de sonido de apertura de bolsa (solo sonido)"] = {
305279,
},
["Teletransporte de bote salvavidas"] = {
305310,
},
["Reprimenda de la Acusadora"] = {
305987,
},
["Volver a la puerta"] = {
306170,
306182,
},
["[DNT] Start Conversation"] = {
422647,
},
["Doug Test - Enter Jailers Tower At Level X"] = {
306543,
},
["Crear mazo"] = {
306762,
},
["Recolector de ánima"] = {
306882,
},
["Torre del Carcelero: Teletransporte al nivel 5"] = {
307184,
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
["Stonehead Pickup + Throw Outside"] = {
307296,
},
["Stonehead Pickup + Throw Inside"] = {
307323,
307346,
},
["Stonehead Pickup + Hold"] = {
307325,
},
["Tocando"] = {
307434,
317238,
},
["Proyección ilusoria"] = {
307725,
},
["Dragando"] = {
324216,
},
["Cuerno de alarma"] = {
307912,
},
["Fragmento de Arconte - Engendrar enemigos"] = {
307929,
},
["Kill Credit: Fronds"] = {
307935,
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
["Reformar huesos"] = {
308057,
},
["Llevando tetera"] = {
308049,
},
["Destruir champiñones"] = {
308126,
},
["Invocar demonios"] = {
308310,
},
["Invocar abominación"] = {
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
346840,
347165,
347211,
347212,
},
["Teletransporte a necrópolis"] = {
315789,
},
["Retazo de demencia"] = {
308675,
},
["Activar ancla de almas"] = {
308714,
308740,
},
["Esfuerzo monstruoso"] = {
327000,
},
["Golpes descerebrados"] = {
326999,
},
["[DNT]"] = {
462788,
463520,
463522,
1227720,
1227722,
1271334,
},
["Reubicación"] = {
309322,
317259,
},
["Cancel Stealth"] = {
309972,
},
["Cazando al Inquisidor Sorin"] = {
310240,
},
["Maintain Summon Temel: Inquisitor 1 [DNT]"] = {
310244,
},
["Cazando al Inquisidor Petre"] = {
310256,
},
["Maintain Summon Temel: Inquisitor 2 [DNT]"] = {
310257,
},
["Cazando a la Inquisidora Otilia"] = {
310261,
},
["Maintain Summon Temel: Inquisitor 3 [DNT]"] = {
310262,
},
["Cazando al Inquisidor Traian"] = {
310266,
},
["Maintain Summon Temel: Inquisitor 4 [DNT]"] = {
310267,
},
["Cazando a la Alta inquisidora Gabi"] = {
310272,
},
["Maintain Summon Temel: Inquisitor 5 [DNT]"] = {
310273,
},
["Cazando a la Alta inquisidora Radu"] = {
310278,
},
["Maintain Summon Temel: Inquisitor 6 [DNT]"] = {
310279,
},
["Cazando a la Alta inquisidora Magda"] = {
310283,
},
["Maintain Summon Temel: Inquisitor 7 [DNT]"] = {
310284,
},
["Cazando al Alto inquisidor Dacian"] = {
310290,
},
["Maintain Summon Temel: Inquisitor 8 [DNT]"] = {
310291,
},
["Cazando al Gran inquisidor Nicu"] = {
310295,
},
["Maintain Summon Temel: Inquisitor 9 [DNT]"] = {
310297,
},
["Cazando a la Gran inquisidora Aurica"] = {
310303,
},
["Maintain Summon Temel: Inquisitor 10 [DNT]"] = {
310304,
},
["Abominación - Elegir"] = {
310429,
},
["TR4MP4-D3-4LM4"] = {
343987,
},
["Cosmetic - Ardenweald Druid State [DNT]"] = {
310590,
},
["Piso tóxico"] = {
310619,
},
["Cancel: Soul Ward [DNT]"] = {
310625,
},
["Summon Abomination - Visual"] = {
310707,
},
["Carry Me Away [DNT]"] = {
310716,
},
["Observando recuerdo"] = {
315330,
},
["Vomitivo"] = {
310979,
},
["[DNT] Unused"] = {
321983,
375702,
},
["Extrayendo ánima"] = {
313090,
},
["Invocar fantasmas"] = {
311515,
},
["Twigin's Ride Aura"] = {
311795,
},
["Cancel Take City"] = {
312115,
},
["Cosmetic - Possessed Fae State"] = {
312156,
320814,
},
["Cancel Aura [DNT]"] = {
454858,
467126,
467871,
468404,
1228191,
1240307,
},
["Miedo aleatorio"] = {
312207,
},
["Control Location - Reset 1"] = {
312314,
},
["Charco de mugre"] = {
338870,
},
["Cosmetic - Wear Blindfold"] = {
312719,
},
["[DNT] Eject"] = {
312823,
},
["Llevando escritos prohibidos"] = {
312993,
},
["Soltar escritos prohibidos"] = {
312997,
},
["Ping Self - At Library [DNT]"] = {
313005,
},
["Crisálida nacida colocada"] = {
313013,
},
["Contemplado"] = {
313043,
},
["Llamas de Fauces"] = {
313296,
},
["Obrero de mina terrestre goblin"] = {
313467,
},
["Transformación en ogro"] = {
313583,
},
["Ogre Transformation (DNT)"] = {
313598,
},
["Abomination - Visual"] = {
313735,
},
["[DNT] Dummy"] = {
398407,
464205,
464522,
464574,
464576,
464577,
464910,
},
["[DNT] Credit - Rare Kill"] = {
313776,
313785,
},
["[DNT] Credit - Elite Kill"] = {
313777,
},
["Colocando piedra de las fauces"] = {
314004,
},
["Con máscara"] = {
314025,
},
["Transferencia de ánima"] = {
324418,
},
["Ritual necrótico"] = {
314144,
316979,
325406,
325408,
326249,
},
["Propósito de piedra de las fauces descubierto"] = {
314146,
314362,
321824,
},
["\"Intenta no explotar\" - Abandonada"] = {
314178,
},
["[DNT] Hold Mawstone"] = {
314210,
},
["Cancel all \"Try Not to Explode\" Mechanics"] = {
314354,
},
["Guía de Draka"] = {
314465,
314641,
},
["Enter Dungeon (DNT)"] = {
314521,
},
["Convicción de Kael'thas"] = {
314613,
314637,
},
["[DNT] Credit - 10% Defended"] = {
314674,
},
["Cosmetic - Drust Spectral Form"] = {
314761,
},
["Crisálida de la Soñadora vinculada"] = {
315016,
},
["Forma de visión"] = {
315052,
315053,
315110,
456478,
},
["Entrar a El fin del sueño"] = {
315155,
},
["Defensas de la biblioteca"] = {
315166,
},
["Abandonar El fin del sueño"] = {
315160,
},
["Crecimiento óseo"] = {
323055,
},
["Atacar el templo"] = {
315345,
},
["Ping Ysera"] = {
315348,
},
["Terminar El fin del sueño"] = {
315422,
},
["Hechizo de transporte"] = {
320466,
},
["Infundiendo"] = {
332921,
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
["Cancel Shift Phase and Despawn [DNT]"] = {
315856,
343914,
},
["Cancel Shift Phase [DNT]"] = {
315896,
331352,
},
["Movimiento de Emeni"] = {
316033,
},
["Cancelar Sombralúgubre"] = {
316251,
},
["Test [DNT]"] = {
332441,
341806,
},
["ReviveCredit [DNT]"] = {
316673,
},
["Cosmetic - Ritual Component"] = {
316912,
},
["Absorción necrótica"] = {
317017,
},
["Entrar a la batalla por Tirna Glayn"] = {
317071,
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
["Arrastrando a Mefiles"] = {
320178,
},
["Doug Test - Cackle"] = {
317438,
},
["Cosmetic - Slime Lab"] = {
317574,
},
["Cosmetic - Ardenweald Kate tests Stuff Spell [DNT]"] = {
317632,
},
["Cosmetic - Bastion Hostile Memory State"] = {
317804,
},
["[DNT] Credit - Elite Objective Complete"] = {
317832,
},
["Cosmetic - Bastion Friendly Memory State"] = {
317987,
},
["Entrar a El camino a la totalidad"] = {
318008,
},
["Llevar corazón"] = {
318066,
},
["Arrojar corazón"] = {
318084,
},
["Maintain Summon Temel [DNT]"] = {
318089,
},
["[DNT] Summon Parts"] = {
318106,
},
["Cosmetic - Moonbeam State"] = {
318144,
},
["Cosmetic - Frozen Memory State"] = {
318150,
},
["Cosmetic - Night Warrior State"] = {
318183,
},
["Invocar elemental de cenizas"] = {
319419,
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
["Catch Renny: Ardenweald Credit"] = {
318805,
},
["Catch Renny: Bastion Credit"] = {
318806,
},
["Catch Renny: Maldraxxus Credit"] = {
318874,
},
["Fist of Krengaath Unlurk FX"] = {
319148,
},
["Summon Ash Elemental Add Unlurk FX"] = {
319272,
},
["Summon Ash Elemental Broadcast Local Push Data"] = {
319307,
},
["Polinización brillosa"] = {
319308,
},
["Kill Credit: End of the Road"] = {
319312,
},
["Cosmetic - Slime Cauldron"] = {
319502,
},
["Desuello cuidadoso"] = {
322727,
},
["[DNT] Reuse Me [MTMM]"] = {
319515,
},
["Teleport to Ledge [DNT]"] = {
356135,
},
["[DNT] Cancel Conversation"] = {
319759,
319768,
426100,
435099,
435346,
435530,
435562,
436301,
1308969,
},
["Grashaal Ride [DNT]"] = {
319948,
},
["Teleport to Balcony [DNT]"] = {
319950,
},
["Recoger llave"] = {
355288,
355290,
355293,
},
["Limpiar escombros"] = {
320426,
},
["Rastro resplandeciente"] = {
320427,
},
["Sifón de baba: Engendrar nódulos"] = {
320633,
},
["Portal Down Visual"] = {
320684,
},
["Xav"] = {
320695,
},
["Suelo sagrado"] = {
320737,
345059,
345062,
},
["Pila de cadáveres"] = {
334182,
},
["[DNT] Relocation"] = {
320977,
},
["Bómbola"] = {
330555,
},
["Atiborrarse"] = {
321402,
},
["Enseñar vuelo"] = {
321839,
},
["Humo cegador"] = {
321986,
},
["Tetera de Tubín"] = {
322057,
},
["Justicia de Mograine"] = {
322704,
322705,
},
["Portal de Zolramus"] = {
334907,
},
["Serenidad perseguida"] = {
322989,
},
["Absorto en pensamientos"] = {
323004,
},
["Discutir sabores de té"] = {
323005,
},
["Disfrutar el aroma"] = {
323007,
},
["Luz consagradora"] = {
323070,
},
["Juicio: Orgullo"] = {
323170,
},
["Right Answer [DNT]"] = {
323172,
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
["Jake Test Spell [DNT]"] = {
323460,
},
["¡Guerra de comida!"] = {
323562,
323574,
},
["Selección del jugador 1"] = {
323754,
},
["Cosmetic - Cursed Ardenweald Druid State"] = {
324042,
},
["Tinte"] = {
324084,
353614,
},
["¡A tu salud!"] = {
324126,
},
["Kill Credit [DNT]"] = {
324320,
372928,
372984,
373066,
378265,
382202,
382208,
382209,
382653,
382655,
383053,
383054,
383056,
386261,
399068,
399083,
},
["Historia de Sybille, la perdida"] = {
324554,
},
["Teleport to Mad Duke's Parlor [DNT]"] = {
324558,
},
["Historia de Theotar"] = {
324573,
},
["Historia de Vulca"] = {
324576,
},
["La historia de Gubín y Tubín"] = {
324582,
347809,
},
["Arremetida de estampida"] = {
324913,
},
["Salva de cuchillas"] = {
325082,
},
["Crisol de Almas"] = {
325487,
},
["Enviar evento de chismes"] = {
325864,
326300,
336505,
},
["Tirar baba"] = {
325946,
},
["Venenocios"] = {
325977,
},
["[DNT] Create Conversation"] = {
1296482,
},
["Cancel Curse [DNT]"] = {
326116,
},
["Recuerdo atormentador"] = {
432892,
},
["Iniciar misión 4"] = {
326250,
},
["[DNT] Quest Complete"] = {
1239296,
1239298,
1239299,
1239301,
1248018,
},
["[DNT] Credit: Mawforged Lock Opened"] = {
326604,
},
["Runecarver Backstory Converstation (DNT)"] = {
327074,
},
["Frente frío"] = {
413292,
1316445,
1316446,
1316447,
},
["[DNT] Cauldron Escort"] = {
328597,
},
["Baya Lunar seguida"] = {
327560,
},
["[DNT] Conversation"] = {
472942,
473835,
473879,
473888,
473894,
473905,
1239381,
1240096,
1241605,
1286152,
1287007,
},
["[DNT] Teleport to Safe Loc"] = {
328052,
337273,
337279,
465544,
465691,
465797,
},
["Hojarruna terminada"] = {
328115,
},
["Trigger Portal Cosmetics A"] = {
328237,
},
["Forjando hojarruna"] = {
328427,
},
["Habla resplandeciente"] = {
328522,
},
["[DNT] Kill Credit: Teleport to Second Floor"] = {
328638,
},
["AI Cast: Drink Tea [JDA]"] = {
328746,
},
["[DNT] Nightmare Mist"] = {
328855,
},
["Trigger Portal Cosmetics B"] = {
328989,
},
["Cancelar Envuelto en sombras"] = {
328999,
},
["Cancel Distance Check Aura"] = {
329070,
},
["Portal a Ardenweald"] = {
370341,
},
["[DNT] Play Conversation"] = {
429209,
429210,
429212,
429213,
429218,
1239341,
1247300,
1247369,
1262046,
},
["Juego de té de Theotar"] = {
329473,
},
["Sosteniendo la bandeja de té de Theotar"] = {
329474,
},
["Copa para brindar de Theotar"] = {
329568,
},
["Trigger Portal Cosmetics C"] = {
329828,
},
["[DNT] Test"] = {
449362,
},
["Drain Nightseed (DNT)"] = {
330450,
},
["Drust Magic Leak (DNT)"] = {
330460,
},
["Holding Animacone, 1 (DNT)"] = {
330583,
},
["Holding Animacone, 2 (DNT)"] = {
330594,
},
["Holding Animacone, 3 (DNT)"] = {
330617,
},
["Regal Mistdancer Cosmetic Hands + Growth"] = {
330754,
},
["Vehículo de semilla silvestre"] = {
330984,
},
["Pequeño Eddie"] = {
331438,
},
["Quitar cuna de espíritus"] = {
331509,
},
["Blocker Aura: Spell 1 [DNT]"] = {
331693,
},
["Blocker Aura: Spell 2 [DNT]"] = {
331694,
},
["Blocker Aura: Spell 3 [DNT]"] = {
331696,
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
["Lunarlight Bud - Flag Quest"] = {
331875,
331876,
331877,
331878,
331879,
331880,
331881,
331882,
331883,
331884,
331885,
331886,
331887,
331888,
331889,
331890,
331891,
331892,
331893,
331894,
331896,
331897,
331898,
331899,
331900,
338283,
338284,
338285,
338286,
338287,
},
["DNT WIP"] = {
331973,
},
["Cancel: Everything"] = {
332221,
},
["Possession (DNT)"] = {
332285,
},
["[DNT] Speed Boost"] = {
421752,
425145,
},
["[DNT] Teleport Maw"] = {
332405,
},
["Alas de Baya Lunar"] = {
332434,
},
["Patrol: Proc [DNT]"] = {
332565,
},
["Furia del cosechador"] = {
332891,
},
["Cosmético - Torta y sombrero de fiesta de baba"] = {
333140,
},
["Cosmético - Sombrero de fiesta de nigromante"] = {
333151,
},
["Ride Random Dancer Vehicle [DNT]"] = {
333245,
},
["Activate Stage Element [DNT]"] = {
333310,
},
["Teleport: Iven Vehicle [DNT]"] = {
333409,
},
["Práctica de baile"] = {
333410,
},
["Bump Random Dancer [DNT]"] = {
333539,
},
["Tentáculos de pesadilla"] = {
333608,
},
["Water Sphere (Large) [DNT]"] = {
333655,
},
["TEST - Optional Reagent Messaging (DNT)"] = {
333656,
},
["Teleport: Gorm Vehicle [DNT]"] = {
333705,
},
["Burrowing [DNT]"] = {
333752,
},
["Llevar mero"] = {
333952,
},
["Ping Self - In Water [DNT]"] = {
333954,
},
["Teleport: Cleaner Vehicle [DNT]"] = {
333971,
},
["Llevar gormulino"] = {
333992,
},
["Ping Self - In Crate [DNT]"] = {
333995,
},
["Ola de oscuridad"] = {
334187,
},
["Conversation [DNT]"] = {
470150,
470151,
470180,
470191,
1266186,
},
["_JKL - Favorite Auto Test"] = {
334543,
},
["Aplastamiento terráneo"] = {
407590,
},
["Trampa de Ta'saran"] = {
334588,
},
["Alijo de feeris elusivo"] = {
334627,
},
["Cosmetic - Drust Soul Shade"] = {
334958,
},
["Comenzar conversación de selección de pacto"] = {
335029,
},
["Crear mochila"] = {
335131,
},
["Quiero ver el dinero"] = {
336113,
},
["Tetera de la suerte de Tubín"] = {
336325,
},
["[DNT] Dummy Ping"] = {
450814,
},
["Tetera formal"] = {
336676,
336689,
},
["Choose Teapot [DNT]"] = {
336686,
},
["Cópiame"] = {
337615,
},
["Expuesto al peligro"] = {
344742,
},
["On Spawn, Ardenweald Soul Shader [DNT]"] = {
338310,
},
["Materiales de trabajo despojados"] = {
338675,
},
["Recitando"] = {
338915,
},
["Restaurando"] = {
339329,
},
["Prueba - Establecer Kyrian"] = {
339431,
},
["Prueba - Establecer ninguno"] = {
339432,
},
["Prueba - Establecer Necroseñor"] = {
339433,
},
["Prueba - Establecer Noctifeéricos"] = {
339434,
},
["On Spawn, Revendreth Soul Shader [DNT]"] = {
339915,
},
["Flotación fúngica"] = {
340178,
},
["Cancel anchoring rune barrier [dnt]"] = {
340298,
},
["Transición de fase de Xy'mox"] = {
340558,
},
["Llevando lata de ánima."] = {
340656,
},
["Kael'thas Dummy Data"] = {
341241,
},
["[DNT] Otherside Broker Boss Achievement Visuals"] = {
341281,
},
["Listo para lanzar"] = {
341464,
},
["¡Lánzame alto!"] = {
341465,
},
["¡Lánzame abajo!"] = {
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
["Volando por los aires"] = {
341470,
},
["Gratitud de los liberados"] = {
342276,
},
["Random Thing Happens (DNT)"] = {
342548,
},
["Cancel Shift Phase only [DNT]"] = {
342551,
},
["Knock Kaal Away pt. 0 v2"] = {
342627,
},
["[DNT] Maw Gauntlet Clean Up"] = {
342692,
},
["[DNT] Drop Shard"] = {
342696,
},
["Maldraxxus"] = {
343261,
343262,
343263,
343264,
343265,
343266,
343267,
343268,
343269,
},
["[DNT] - Flavor 10"] = {
343337,
},
["[DNT] Pelagos Ascendant Spell VFX"] = {
343699,
},
["Out of Bounds! (Periodic - Warning)"] = {
344602,
344631,
344649,
},
["Taxi a Bastión"] = {
344960,
},
["Taxi a Maldraxxus"] = {
344961,
},
["Taxi a Ardenweald"] = {
344962,
},
["Taxi a Revendreth"] = {
344963,
},
["Visual Effect [DNT]"] = {
345731,
},
["Especial de montura de mascota"] = {
346408,
},
["Reparando campana"] = {
346730,
346872,
346893,
346895,
346897,
346899,
346901,
346903,
346905,
346907,
},
["Debug (DNT)"] = {
397078,
},
["Campana reparada"] = {
346749,
},
["Carne de baba reactiva"] = {
346989,
},
["Repaired: Bell 02 [DNT]"] = {
347032,
},
["Repaired: Bell 03 [DNT]"] = {
347033,
},
["Repaired: Bell 04 [DNT]"] = {
347034,
},
["Repaired: Bell 05 [DNT]"] = {
347035,
},
["Visuals [DNT]"] = {
347194,
353850,
353893,
353913,
354418,
},
["Invocar a Stanikos"] = {
347196,
},
["Puño cosido"] = {
347209,
},
["Sylvanas"] = {
353660,
355148,
},
["Liberar animales"] = {
347739,
},
["Ping Random Unique Customer"] = {
348001,
},
["[DNT] Send Wave 01"] = {
348297,
},
["[DNT] Send Wave 02"] = {
348298,
},
["[DNT] Note Stacks"] = {
348563,
},
["Construction Finished [DNT]"] = {
348906,
},
["Cancel Entourage [ DNT]"] = {
349253,
},
["Gancho de Silbaviento"] = {
349300,
},
["Construction Started [DNT]"] = {
349743,
},
["Foundation Spawned  [DNT]"] = {
349745,
},
["_JKL - test"] = {
349810,
},
["Test Sound - Broker Music Short Activate [DNT]"] = {
349915,
},
["Terminan la Batalla de Ardenweald"] = {
349960,
359263,
},
["Salir de la Batalla de Ardenweald"] = {
349961,
},
["Entrar a la Batalla de Ardenweald"] = {
349973,
351736,
},
["Cosmetic - Slime Helmet"] = {
350125,
},
["Lealtad de Skyja"] = {
350472,
356066,
356067,
356068,
},
["[DNT] Ceremony Trigger"] = {
350619,
},
["Vuela a Bastión del Cielo"] = {
350751,
},
["Teletransporte a Exoramas"] = {
350874,
},
["[DNT] Kill Credit: Incense"] = {
351048,
351784,
},
["[DNT] Kill Credit: Anima"] = {
351049,
},
["[DNT] Kah-Than Delay"] = {
351259,
},
["[DNT] Kill Credit: Offering"] = {
351312,
},
["[DNT] Kill Credit: Journal"] = {
351783,
},
["[DNT] Kill Credit: Search Complete"] = {
351785,
},
["Teleport to Tremaculum Wall [DNT]"] = {
351934,
352298,
352544,
},
["¡Tubín al rescate!"] = {
351935,
},
["Telar de los destinos"] = {
352991,
},
["Carretilla de té"] = {
352228,
},
["Soulbind Trait [DNT]"] = {
352247,
},
["La misión de Temel"] = {
352299,
},
["Carga de salto de Al'dalil"] = {
352416,
},
["Totalmente crecido"] = {
352543,
352712,
352713,
352714,
352715,
352716,
352717,
},
["Atuendo de moquito"] = {
352870,
},
["[DNT] Kill Credit: Infected"] = {
353222,
},
["Descripción emergente"] = {
353335,
353337,
353338,
353339,
353341,
353344,
353345,
353346,
353347,
353356,
353357,
353358,
362231,
362233,
362234,
362235,
440513,
},
["Paseo predilecto de Chufa"] = {
353796,
},
["Teleport to Crucible of the Damned [DNT]"] = {
353801,
},
["[DNT] Cancel Everything"] = {
354078,
354079,
354089,
375101,
417266,
417283,
419424,
419425,
432312,
434235,
434751,
435543,
437210,
444238,
456920,
1231796,
1248477,
1249267,
1250234,
1250243,
1282854,
},
["AI Cast Horn (DNT)"] = {
354134,
},
["Cobertura de hechizo de portal"] = {
354220,
},
["[DNT] Spawn"] = {
468477,
},
["Prisión del alma abandonada"] = {
354601,
354651,
354652,
354814,
354817,
354819,
},
["[DNT] Uther Death"] = {
354605,
354609,
358886,
},
["Explosión de puerta de oficina postal"] = {
354939,
},
["Embate en carrera"] = {
355186,
},
["Fuerza de sobrecarga"] = {
355364,
},
["Grilletes de jurafauces"] = {
357843,
},
["Reorientation Buffer"] = {
355607,
},
["Cancel Everything [DNT]"] = {
368807,
368808,
},
["Domar al salvajezno"] = {
356137,
},
["Alzando"] = {
386974,
},
["Grilletes de imprecación"] = {
356568,
},
["Escoltando suministros de asalto"] = {
356670,
},
["Carga de relámpago"] = {
434466,
},
["[DNT] Area Trigger Visual"] = {
409390,
410347,
},
["Sujetando"] = {
357003,
371801,
400210,
406852,
},
["[DNT] Automa Sound Test - Talk Emote"] = {
357111,
},
["[DNT] Automa Sound Test - Talk Question Emote"] = {
357117,
},
["[DNT] Automa Sound Test - Talk Exclaim Emote"] = {
357118,
},
["[DNT] Test Spell"] = {
400151,
},
["Reforzar el asalto"] = {
357487,
357488,
357490,
},
["So'leah Health Threshold [DNT]"] = {
357693,
},
["Gromit huelebotín"] = {
357939,
359012,
},
["Surf"] = {
358147,
358246,
},
["[DNT] Flame Vent Trigger Visuals"] = {
358202,
},
["Buscaolas de la Quelonia"] = {
358251,
},
["Fichas de la guía de calabozos"] = {
358629,
},
["[DNT] Placeholder"] = {
358660,
358661,
358662,
},
["[DNT] Necklace Swap"] = {
358680,
},
["Colmillo brillante"] = {
358726,
},
["[DNT] Hexagon Movement 10 - Summon"] = {
359017,
},
["Boostland Scenario Step"] = {
359163,
},
["Nube de progenio"] = {
359212,
},
["[DND] Ride Vehicle"] = {
359810,
363302,
},
["Control del robot progenitor"] = {
359826,
},
["Engendrar mano"] = {
361239,
},
["Portal de Firim"] = {
362367,
362368,
362370,
362371,
362372,
362373,
362374,
362375,
362376,
362377,
362378,
362379,
362380,
},
["Explorando ubicación"] = {
360962,
366319,
366320,
366321,
366322,
},
["Invocar salamandra"] = {
361068,
389552,
},
["Invocar bestia de río"] = {
361075,
},
["Invocar hidra"] = {
361076,
},
["Invocar cantaespín"] = {
361079,
},
["Invocar cantaespines"] = {
361125,
},
["Invocar fénix"] = {
361535,
361536,
},
["Invocar cuervo ígneo"] = {
361538,
361540,
390337,
},
["Invocar caracol"] = {
361541,
361543,
},
["Invocar magmamut"] = {
361545,
361547,
390330,
},
["Pocopoc perspicaz"] = {
361928,
},
["Blocker Aura: Ability 1 (Dirt) [DNT]"] = {
362140,
},
["Blocker Aura: Ability 2 (Dirt) [DNT]"] = {
362142,
},
["Blocker Aura: Ability 3 (Dirt) [DNT]"] = {
362143,
},
["Blocker Aura: Ability 4 (Dirt) [DNT]"] = {
362144,
},
["Blocker Aura: Ability 5 (Dirt) [DNT]"] = {
362145,
},
["Blocker Aura: Ability 6 (Dirt) [DNT]"] = {
362146,
},
["Gancho automático"] = {
367105,
},
["Determinación de Gladiador"] = {
366220,
366221,
366236,
},
["Conocimiento poderoso"] = {
369008,
},
["La defensa de Pocopoc"] = {
362784,
362865,
},
["Lightning Pools Visual"] = {
362971,
},
["Corrutinas de asistencia activadas"] = {
362993,
},
["Aeronave"] = {
453847,
},
["[DND] Cancel Auras"] = {
363380,
},
["Deshabilitar salto"] = {
363456,
},
["[DNT] Override Trigger"] = {
363820,
},
["Obrero maduro"] = {
363836,
363838,
},
["Búsqueda del tesoro"] = {
363925,
},
["[DNT] Geyser Trigger"] = {
364104,
},
["Desprecio creciente"] = {
364648,
},
["Mi Obet"] = {
364813,
},
["Cristalización"] = {
433666,
433667,
433668,
433670,
433673,
},
["10.0 The Forbidden Reach - Raszageth the Storm-Eater Trigger 002 (Visual)"] = {
365059,
},
["Fire Rifle Periodically [DNT]"] = {
365435,
},
["Neltharion's Command Observed"] = {
365506,
},
["Artefacto extraño"] = {
1222222,
},
["Probar el prototipo"] = {
365977,
},
["[DNT] Teleport Trigger"] = {
365983,
},
["[DNT] Visual"] = {
437364,
},
["Learned Node Terrestrial 02"] = {
366577,
},
["Errático"] = {
366682,
},
["[DNT] Search"] = {
366717,
},
["Haz potenciador"] = {
366798,
},
["Salto hacia adelante"] = {
367328,
},
["Modo de distribución de bocadillos"] = {
367415,
},
["[DNT] Complete Tracking Quest"] = {
384555,
},
["Blocker Aura: Ability 1 (Camera) [DNT]"] = {
367750,
},
["Blocker Aura: Ability 2 (Camera) [DNT]"] = {
367751,
},
["Blocker Aura: Ability 3 (Camera) [DNT]"] = {
367752,
},
["Blocker Aura: Ability 4 (Camera) [DNT]"] = {
367753,
},
["Blocker Aura: Ability 5 (Camera) [DNT]"] = {
367754,
},
["Blocker Aura: Ability 6 (Camera) [DNT]"] = {
367755,
},
["[DNT] Create Item"] = {
1259400,
},
["[DNT] Cancel Summons"] = {
367816,
367849,
367860,
},
["Teleport to Docks [DNT]"] = {
367852,
385028,
385648,
386084,
386502,
387207,
387418,
407760,
420681,
420904,
447158,
448420,
449657,
449658,
465551,
465552,
},
["[DNT] Cancel Aethas Summons"] = {
367863,
367866,
367868,
},
["[DNT] Cancel Rommath Summons"] = {
367864,
367867,
367869,
},
["[DNT] On Abandon"] = {
367865,
368264,
1279018,
1279059,
1279737,
1281330,
1287160,
1287335,
},
["Lanzar excavadores mágicos"] = {
368253,
},
["Excavación mágica"] = {
368256,
382012,
},
["Retirar monarca gnoll"] = {
368285,
},
["Destrucción de Recrecimiento geomental"] = {
368343,
},
["Dismiss Gnoll Monarch Mounted"] = {
368505,
},
["¡Un tour aéreo guiado!"] = {
368606,
},
["Teletransporte a Krev'rel"] = {
368658,
},
["Cancel Tourguide [DNT]"] = {
368806,
},
["Boss Despawn Aura [DNT]"] = {
368928,
},
["[DNT] Destroy Yugosa's Bloody Journal Page"] = {
369104,
},
["Kill Count Advancement [DNT]"] = {
369131,
},
["Convo Starter [DNT]"] = {
369137,
},
["Vientos de Ohn'ahra"] = {
369393,
},
["Temporal Mote Destroy"] = {
369614,
},
["Question>Exclamation [DNT]"] = {
369704,
},
["Talk>Exclamation [DNT]"] = {
369705,
},
["Create Temporal Mote Pt 2 - Create"] = {
369715,
},
["Create Temporal Mote Pt 1 - AICast"] = {
369716,
},
["Fragmento de piedra de juramento"] = {
369773,
},
["Forja obsidiana"] = {
369783,
},
["Piedra de juramento obsidiana"] = {
369785,
},
["[DNT] Gleamfish Aura"] = {
369944,
},
["[DNT] Red Mist"] = {
370038,
},
["Hanging on Rope [DNT]"] = {
370057,
},
["[DNT] FF3300 Part - Gears"] = {
370058,
},
["[DNT] FF3300 Part - Gasket"] = {
370059,
},
["[DNT] FF3300 Part - Exhaust Pipe"] = {
370060,
},
["Llamar salamandra"] = {
370139,
388975,
},
["[DNT] Collect Screechflight Pendant"] = {
370195,
},
["[DNT] Cancel - Screechflight Disguises"] = {
370199,
},
["[DNT] Gorloc Historian - Create Items"] = {
370213,
},
["Arrojando paracaídas"] = {
370219,
},
["Usar telescopio de inspección"] = {
370275,
},
["[DND] Zoom 30"] = {
370277,
},
["[DND] Zoom 20"] = {
370278,
},
["[DND] Zoom 10"] = {
370281,
},
["[DNT] Curious Chest Found!"] = {
370282,
},
["Portal a Jardines Esmeralda"] = {
370352,
},
["Poción calmante"] = {
370376,
371502,
},
["Incienso sagaz"] = {
371234,
371250,
},
["¡Sobrevolar!"] = {
370906,
},
["Create Gnawbone Armaments [DNT]"] = {
371088,
},
["Colocar huevo en estofado"] = {
371285,
},
["[DNT] Cancel Screechflight Disguise"] = {
396082,
},
["End Climb [DNT]"] = {
371431,
},
["Salto de pez"] = {
371542,
371544,
},
["[DNT] Spell"] = {
411852,
},
["rleask Test Empowered Spell"] = {
371749,
},
["Kill Credit: Ipko Found [DNT]"] = {
371781,
},
["[DND] Zoom Dummy"] = {
371795,
},
["Despawn summoned units [DNT]"] = {
371882,
},
["[DNT] Play Scene"] = {
426153,
},
["Egg Go Boom"] = {
372333,
},
["[DNT] Barrier Argument + Kill Credit"] = {
372351,
},
["Geoscanner Test [DNS]"] = {
372758,
},
["Lanzando rocas"] = {
372908,
},
["Lanzando cuerda"] = {
373068,
},
["Latigazo de cuerda"] = {
373072,
373092,
},
["[DNT] Kill Credit - Pulling Door Bubble"] = {
373187,
},
["[DNT] Chromie Change to Dragon Form - Spell Ping"] = {
373193,
},
["[DNT] Cancel Snowstorm"] = {
373199,
},
["[DNT] Kill Credit - Drain Time Crystals"] = {
373260,
},
["[DNT] RIVER RAPIDS RIDE: Fish Target Visual"] = {
373551,
},
["Mail Aura Cancel"] = {
373587,
},
["Cancel Tracks Periodic Aura"] = {
373650,
},
["[DNT] Ward Periodic"] = {
373889,
},
["Spawn Collect Boss"] = {
374069,
},
["[DNT] Ice Wyrm Avoidance Vis"] = {
374079,
},
["Disminución de temperatura"] = {
398845,
},
["[DNT] Bound Shader"] = {
374589,
},
["Niebla gélida"] = {
374628,
},
["[DNT] Net Visual"] = {
374749,
},
["Rescue Marmoset [DNT]"] = {
374818,
},
["[DNT]Titan Ward Ball Kill Credit 1"] = {
374978,
},
["[DNT]Corrupted Springwater Death"] = {
375224,
},
["Portal de bronce"] = {
375488,
},
["Blade of the Storm-Eater Visual"] = {
375564,
},
["[DNT]Water Pylon Interact Spell"] = {
375566,
},
["[DNT] Rescuing Lukh"] = {
375589,
},
["[DNT]Cancel Carrying Aura"] = {
375595,
},
["Torbellino enfurecido"] = {
375770,
},
["Teleport to Conservatory Outpost [DNT]"] = {
376451,
},
["Windfiend Summoning Trigger Visual"] = {
376462,
},
["Estandarte de herbología de explorador"] = {
387229,
387249,
387251,
},
["Estandarte de geología de explorador"] = {
387909,
387933,
387934,
},
["Snow Blind Immune"] = {
376830,
},
["[DNT]Lasher Emerge and Submerge Cosmetic"] = {
377049,
},
["Cower From Lightning [DNT]"] = {
377110,
},
["Viaje en dragón"] = {
377123,
},
["[DND] Cancel Stasis"] = {
377132,
},
["Khadgar Air Defense (DNT)"] = {
377161,
377220,
377252,
377254,
377255,
377256,
377257,
377258,
377259,
377260,
377261,
377262,
377263,
377264,
377265,
377266,
377316,
377352,
377425,
},
["Toddy sabe qué hacer en la consola central de estasis"] = {
377196,
},
["Bubble Stasis Failure [DNT]"] = {
377211,
},
["Decoración de llamas"] = {
394405,
394409,
397346,
},
["Antorcha ruinosa maníaca"] = {
395703,
},
["[DNT] Flag Tracking Quest: Garden Party - 1 - Tuesday"] = {
377492,
},
["[DNT] Flag Tracking Quest: Garden Party - 2 - Wednesday"] = {
377494,
},
["[DNT] Flag Tracking Quest: Garden Party - 3 - Thursday"] = {
377495,
},
["[DNT] Flag Tracking Quest: Garden Party - 4 - Friday"] = {
377496,
},
["[DNT] Flag Tracking Quest: Garden Party - 5 - Saturday"] = {
377497,
},
["[DNT] Flag Tracking Quest: Garden Party - 6 - Sunday"] = {
377498,
},
["[DNT] Flag Tracking Quest: Garden Party - 7 - Monday"] = {
377499,
},
["Proyección onírica"] = {
377913,
},
["Suministro de la Sociedad de artesanos"] = {
377621,
},
["Golpes infundidos por la tierra"] = {
377661,
},
["Ábrete sésamo"] = {
377698,
},
["Burbuja de estasis reanudada"] = {
377817,
},
["Carga dorada"] = {
378206,
},
["Has Orb [DNT]"] = {
378252,
},
["Atraer protodragón"] = {
378253,
},
["Fixate Cleanup"] = {
378263,
},
["Kill Credit: Captured ANY Proto-dragon [DNT]"] = {
378300,
},
["Kirin Tor Air Defense (DNT)"] = {
378308,
},
["Cosmetic - Lunar Aura"] = {
381242,
},
["Generic Target Visual [DNT]"] = {
381422,
},
["Ipko Target Visual [DNT]"] = {
381426,
},
["[DNT]Whelpling Despawn"] = {
381453,
},
["Playtest Teleport to Waking Shores"] = {
381499,
381510,
},
["Playtest Teleport to Ohn'ahran Plains"] = {
381505,
},
["Playtest Teleport to Azure Span"] = {
381508,
},
["Playtest Teleport to Thaldraszus"] = {
381509,
},
["[DNT] Summon Rift - Exit"] = {
381735,
},
["10.0 Explorers - Ch1 - Naleidea Offers Next Steps and then Leaves"] = {
381984,
},
["Arrojar pico de Hefesta"] = {
382013,
},
["[DNT] Spectral Camera"] = {
382047,
},
["Ídolo de descomposición pura"] = {
382116,
388611,
},
["Teleport to Embassy [DNT]"] = {
382181,
},
["Blocker Aura: Primalists [DNT]"] = {
382184,
},
["Blocker Aura: Dragonriders [DNT]"] = {
382185,
},
["Blocker Aura: Djaradin [DNT]"] = {
382186,
},
["Return to Ground [DNT]"] = {
382187,
},
["[DNT] Fire Prof Gear Conversation"] = {
382439,
},
["Vehicle Defense (DNT)"] = {
382534,
382635,
382637,
},
["Yes to Picking Up Kit [DNT]"] = {
382543,
},
["[DNT] Thomas New Bottle Cleanup"] = {
382568,
},
["Photo Spot Visual 1 [DNT]"] = {
382594,
},
["Photo Spot Visual 2 [DNT]"] = {
382599,
},
["Photo Spot Visual 3 [DNT]"] = {
382600,
},
["Summon Spheres (DNT)"] = {
382651,
},
["Event Test [DNT]"] = {
382807,
},
["Kill Credit: Flare [DNT]"] = {
382809,
},
["Kill Credit: Arrival [DNT]"] = {
382810,
},
["Q70041 Abandoned (DNT)"] = {
382915,
},
["[DNT] Kill Credit Jimothy"] = {
383144,
},
["[DNT] Kill Credit Jimothy Main"] = {
383145,
},
["Remove ALL Gear Auras [DNT]"] = {
383380,
},
["[DNT] Get Pulled"] = {
383434,
392328,
},
["Reaction Minigame (DNT)"] = {
383498,
383557,
},
["¡Juego completado!"] = {
383662,
},
["[DNT]Titan Ward Ball Kill Credit 2"] = {
383713,
},
["[DNT]Titan Ward Ball Kill Credit 3"] = {
383715,
},
["Sentarse un rato"] = {
384091,
},
["Barrera ablativa"] = {
389726,
},
["Tempo arcano"] = {
383997,
},
["Smoky poof - area vfx [DNT]"] = {
384334,
},
["Llama primigenia"] = {
397114,
},
["[DNT]Cancel Sack Carrying Aura"] = {
384556,
},
["[DNT] Alchemy Spec Point Mentor"] = {
384722,
},
["[DNT] Blacksmith Spec Point Mentor"] = {
384746,
},
["[DNT] Enchanting Spec Point Mentor"] = {
384747,
},
["[DNT] Engineering Spec Point Mentor"] = {
384748,
},
["[DNT] Herbalism Spec Point Mentor"] = {
384749,
},
["[DNT] Inscription Spec Point Mentor"] = {
384750,
},
["[DNT] Jewelcrafting Spec Point Mentor"] = {
384751,
},
["[DNT] Leatherworking Spec Point Mentor"] = {
384753,
},
["[DNT] Mining Spec Point Mentor"] = {
384754,
},
["[DNT] Skinning Spec Point Mentor"] = {
384755,
},
["[DNT] Tailoring Spec Point Mentor"] = {
384756,
},
["Empujar tesoro de alquimia"] = {
384806,
},
["Cancelar Asfixia I"] = {
384934,
},
["Voltear mesa"] = {
386206,
},
["[DNT] Personality Quiz Drop Aura"] = {
385858,
},
["Aura Kill [DNT]"] = {
386065,
},
["Carrying Slyvern Kits [DNT]"] = {
386238,
},
["[DNT] Honey Plum Visual (LQM)"] = {
386280,
},
["Revealed [DNT]"] = {
386345,
},
["[DNT] Collect Honey Plum"] = {
386351,
},
["Discard Totem [DND]"] = {
386643,
},
["Dar un paseo a la cría"] = {
386805,
},
["Tormenta arcana"] = {
1227785,
},
["¡Lanceado!"] = {
387155,
},
["Vagabundo de burbujas"] = {
387188,
},
["Marcar comentario"] = {
387226,
},
["[DNT] Cancel Aura - Time Traveling"] = {
387378,
},
["[DNT] Cancel Aura - Cooling Off"] = {
387380,
},
["Administer Medicine Gossip Cast [DNT]"] = {
388189,
},
["Throw Ball Back [DND]"] = {
388803,
},
["Catch [DND]"] = {
388806,
},
["Duck Standing on Turtle [DNT]"] = {
388833,
},
["Playtest Teleport to Valdrakken"] = {
388916,
},
["Invocar salamantra"] = {
388977,
},
["Kill Credit: Power Core Fully Attuned"] = {
389012,
},
["Núcleo de poder completamente armonizado"] = {
389023,
},
["Ottuk Ping [DNT]"] = {
389145,
},
["Capucha del Soplafuegos"] = {
389173,
},
["[DNT] Spirit Form"] = {
389485,
},
["Activación ilusoria: fundida"] = {
389777,
},
["Fragmento de Irideus"] = {
389785,
},
["[DNT] Risen Heroes Weapon Kill Credit"] = {
389901,
},
["Descansando con tu halcón"] = {
390285,
},
["Piedra de ritual de monarca"] = {
390638,
390652,
390829,
390830,
390863,
390866,
390884,
390887,
},
["Fuegos artificiales azur"] = {
390641,
},
["Tarasek flamascama"] = {
390716,
},
["Ventisca localizada"] = {
391038,
},
["Fiesta colmillar dichosa"] = {
391067,
391069,
391070,
391071,
391072,
391073,
391074,
},
["Fiesta de pesca colmillar dichosa"] = {
391053,
},
["Invocación suprema"] = {
391132,
},
["Cría obsidiana"] = {
391334,
},
["[DNT] Kill Credit - Rebellious Cliffs WQ"] = {
391173,
},
["Disfraz de centauro barato"] = {
391605,
},
["[DNT] Flag Tracking Quest: Garden Party - 0X - Start"] = {
391778,
},
["[DNT] Flag Tracking Quest: Garden Party - XX - End"] = {
391779,
},
["Gorloc Shore Field Experiment Cancel [DNT]"] = {
391824,
},
["Raszageth Phase Transition Info Dummy"] = {
392000,
},
["Carga de Bronquillo"] = {
392011,
},
["Celda arcana inestable"] = {
392148,
},
["[DNT] Despawn Aura"] = {
392154,
433387,
},
["[DNT] Pushed Snowball"] = {
392155,
},
["Awoken"] = {
392453,
},
["[DNT] Controller 2 hour timer"] = {
392604,
},
["Perform Actionset [DNT]"] = {
392676,
},
["Efecto de sanación"] = {
392746,
},
["[DND] Cancel Not Valid for Storms"] = {
393423,
},
["Oteador de El Dragontina Rústico"] = {
393468,
},
["Regreso a cubierta"] = {
393469,
393477,
},
["Oteador de El Dragontina Rebelde"] = {
393475,
},
["[DNT] Force Mount into Ready Anim"] = {
393837,
},
["[DNT] Yeti Wear Hard Construction Hat"] = {
394210,
},
["[DNT] Yeti Hold hobo Sack"] = {
394211,
},
["Review Box Positive response [DNT]"] = {
394353,
},
["Expulsar babas"] = {
394666,
394668,
394691,
},
["Infinito"] = {
395074,
413624,
413659,
},
["Turn in Convo [DNT]"] = {
395276,
},
["[DNT] Cancel Player Stormbuff"] = {
395356,
},
["[DNT] Show Menu"] = {
395822,
},
["Surf Exit [DNT]"] = {
395890,
},
["Capitán flamascama"] = {
396039,
},
["Tomar sol"] = {
396170,
},
["Estandarte de expedicionario"] = {
396255,
396256,
396257,
},
["Slippery Salmon Despawn Timer (DNT)"] = {
396421,
},
["Clear Highlights (DNT)"] = {
396510,
},
["[DNT] Reward Baby Turtle"] = {
396747,
},
["Manantial congelado"] = {
396804,
},
["[DNT] Fire Cloud Area Trigger Spell Visual"] = {
396852,
},
["[DNT] Cutting Winds Trigger Visual"] = {
397018,
},
["Arrojar comida para hienas"] = {
397042,
},
["Lanza de huesos de ballena"] = {
397065,
397066,
},
["Té ancestral"] = {
397069,
},
["Silbato de cazador"] = {
397071,
},
["[DNT] Boulder Vehicle Area Trigger Visual"] = {
397126,
},
["[DNT]Boulder Spawn"] = {
397158,
},
["[DNT] Dirt Cloud Spell Visual"] = {
397162,
},
["[DNT] Storm Buff Air Visual"] = {
397422,
},
["[DNT] Storm Buff Earth Visual"] = {
397423,
},
["[DNT] Storm Buff Fire Visual"] = {
397424,
},
["[DNT] Storm Buff Water Visual"] = {
397425,
},
["Entrar a Bastión Lobo Gélido"] = {
397489,
},
["Emberthal Guardian Cancel"] = {
397731,
398706,
},
["[DNT] Kill Credit to Party"] = {
397760,
},
["Ingresar a la habitación del tesoro"] = {
397822,
},
["Salir de la bóveda"] = {
397823,
400692,
},
["[PH] Enter Vehicle Tyr - Empty"] = {
398058,
},
["[PH] Exit Vehicle Tyr - Empty"] = {
398060,
},
["[PH] Forced Exit Vehicle Tyr - Empty"] = {
398062,
},
["Trading Post Customer 2 [DNT]"] = {
398125,
},
["Trading Post Customer 3 [DNT]"] = {
398126,
},
["Trading Post Customer 5 [DNT]"] = {
398128,
},
["Trading Post Customer 1 [DNT]"] = {
398129,
},
["Sent Event [DNT]"] = {
398551,
398664,
},
["Kill Credit for Zone Chosen (DNT)"] = {
398606,
398610,
399077,
400338,
403046,
},
["Arcane Erupt Delay (DNT)"] = {
398979,
},
["[DNT] Gathered Propoganda Kill Credit"] = {
399023,
},
["[DNT] Alex Maldra Conversation Kill Credit"] = {
399030,
},
["[DNT] Bronze Dragon Magic Burst"] = {
399318,
},
["[DNT] Cancel Deep Sniff"] = {
399660,
},
["Cavar más profundo"] = {
411041,
},
["Teleport - return to quest start [DNT]"] = {
400152,
},
["[DNT] Elemental Full of Snakes"] = {
400231,
},
["[DNT] Release Snake Missile"] = {
400281,
},
["[DNT] Summon Relocated Watersnakes"] = {
400282,
},
["[DNT] Alexstrasza and Belaphon Conversation Credit"] = {
400299,
},
["[DNT] Elemental Release Snakes"] = {
400390,
},
["[DNT] Out of Bounds"] = {
1280120,
},
["Lava Visual"] = {
400476,
},
["Enter Breaking Ground"] = {
400637,
},
["Leave Breaking Ground"] = {
400638,
},
["Finish Breaking Ground"] = {
400639,
},
["Entrar en la bóveda"] = {
400675,
400689,
},
["Seguridad para artilugios"] = {
400743,
},
["Quedarse un rato"] = {
400902,
404337,
410989,
417802,
441114,
453613,
},
["Unirse al equipo Dragontina"] = {
401369,
},
["Start Dig: Puzzle 23 [DNT]"] = {
401413,
410209,
},
["Montón de nieve"] = {
401541,
},
["[DND] Teleport to Caldera Instantly"] = {
403116,
},
["(DNT) Kill Credit - Djaradin Forces Defeated"] = {
403126,
},
["(DNT) Kill Credit - Dragon Nests Zone Inspected"] = {
403128,
},
["[DNT] Remove Aura Stack"] = {
403276,
},
["Colección de pergaminos"] = {
403407,
},
["Comenzar ritual"] = {
403555,
},
["10.1 - Ch01 - B1 - Abandon Spell"] = {
404179,
},
["[DNT] Move Wrathion to Endpoint"] = {
404489,
},
["Anular olor olfatopo"] = {
404511,
},
["Piedras primordiales"] = {
404861,
},
["[DNT] Move Sabellian to Endpoint"] = {
404633,
},
["Todo a babor"] = {
404653,
},
["[DND] Forbidden Racing: Reach 01 Complete Credit"] = {
404731,
},
["10.1 - Ch01 - D3 - Abandon Spell"] = {
404768,
},
["[DNT] Ping Wrathion - Antechamber - First Hallway Conversation"] = {
404811,
},
["[DNT] Ping Wrathion - Antechamber - Second Hallway Conversation"] = {
404817,
},
["[DNT] Ping Sabellian - Drained Djaradin Found Conversation"] = {
404822,
},
["[DNT] Ping Wrathion -  Upper Platform Entrance Staircase Conversation"] = {
404850,
},
["[DNT] Ping Wrathion - Lower Platform Staircase Conversation"] = {
404857,
},
["[DNT] Wind Resistance"] = {
404858,
},
["[DNT] Ping Wrathion - Talonstalker Kavia Conversation"] = {
404953,
},
["[DNT] Ping Kavia - Talonstalker Kavia Conversation"] = {
404963,
},
["Tiempo de reutilización de zapacelerador"] = {
404984,
},
["[DNT] Raid Finale Rewatch Complete"] = {
405119,
},
["[DNT] Ping Sabellian - Djaradin Killed"] = {
405164,
},
["[DNT] Ping Wrathion - Before Final Room Conversation"] = {
405177,
},
["Orb Visibility [DNT]"] = {
405258,
},
["Voraxian and Veritistrasz [DNT]"] = {
405259,
},
["Triturador arcano"] = {
405306,
},
["Aceleración frontal"] = {
405723,
},
["Taming the Elderwing [DNT]"] = {
405858,
},
["Entrenar con Amythora"] = {
405972,
},
["Rune Lock Aura Ping [DNT]"] = {
406029,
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
["Ráfaga de sueño"] = {
433850,
1246652,
},
["[DNT] Ping Sabellian - First Djaradin Freed"] = {
406402,
},
["Canalización de primalista de fuego"] = {
412185,
412191,
412198,
},
["[DND] Grab Nearest Handhold"] = {
406866,
},
["Portales del tiempo"] = {
415803,
},
["[DNT] Bolster"] = {
407134,
},
["Teleport to Safety [DNT]"] = {
407186,
},
["Corriente llameante"] = {
407577,
},
["[DNT]Center Conduit Activate Visual"] = {
407824,
},
["Cámara de Eric"] = {
407901,
},
["Esporicapa ondulante"] = {
408391,
},
["[DNT] Hellsteel Bunker Buster"] = {
408389,
},
["[DNT] Ping Wrathion - Mount Up"] = {
408663,
},
["[DNT] Ping Sabellian - Mount Up"] = {
408664,
},
["[DNT] Ping Wrathion's Mount - Start Flight Path"] = {
408910,
},
["Dummy Spell Event"] = {
409006,
},
["Q02 - Abandon/Complete"] = {
409187,
},
["Test Kill Credit Spell [DNT]"] = {
409318,
},
["Push Conversation [DNT]"] = {
409392,
},
["[DNT]Incense Slime Kill Credit and Aura Cancel"] = {
409529,
},
["Defensor de Brasathal"] = {
409735,
},
["Push Loot [DNT]"] = {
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
},
["[DNT] Cancel Control Aura"] = {
410151,
},
["Start Dig [DNT]"] = {
410211,
},
["Start Dig: Puzzle 24 [DNT]"] = {
410408,
410410,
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
["Start Dig: Puzzle 07 [DNT]"] = {
410523,
410525,
410974,
410976,
},
["Mover Impulso de avance a la barra de acción"] = {
410627,
},
["Mover Ascenso al cielo a la barra de acción"] = {
410630,
},
["Mover Aceleración giratoria a la barra de acción"] = {
410632,
},
["Mover Bloqueo temporal bronce a la barra de acción"] = {
410633,
},
["Mover Alto aéreo a la barra de acción"] = {
410634,
},
["Puertas de la fortaleza"] = {
410801,
},
["Madam Shadow's Grimoire Cancel [DNT]"] = {
410957,
},
["[DNT] Eject Self"] = {
411037,
},
["Cancel Auras [DNT]"] = {
1234704,
1240477,
},
["Invocar matriz de conocimiento titánico."] = {
411293,
},
["Polvo de guijarro"] = {
411484,
},
["Eye of Kilrogg Cancel [DNT]"] = {
411567,
},
["Lanzar cristal vil"] = {
411571,
},
["Cupón a la cueva Bandera comprado"] = {
411572,
},
["[DNT] Stink Cloud"] = {
411598,
411963,
},
["Olor horrible"] = {
411600,
},
["Anillo llameante de alarde"] = {
411827,
411831,
411833,
411846,
},
["[DNT]Self Damage"] = {
412006,
},
["Cosmetic Visual [DNT]"] = {
412010,
412648,
},
["Soulstone Cancel [DNT]"] = {
412098,
413956,
},
["Haz limpiador de impurezas"] = {
412301,
},
["Limpiador de impurezas"] = {
412315,
},
["Capitán celestial Kragg"] = {
412329,
},
["Tierra destructiva"] = {
412370,
},
["[DNT] Cancel Convo"] = {
412384,
412392,
412439,
},
["Subjugate Cancel [DNT]"] = {
412458,
},
["Aportar remanente radiante"] = {
415778,
431257,
431945,
442523,
},
["[DNT] Legion You Active Aura"] = {
412641,
},
["Clone Testing [DNT]"] = {
412741,
},
["Saco de residuos de llama de las sombras"] = {
412880,
},
["Saco grande de residuos de llama de las sombras"] = {
412881,
},
["Carne y hueso"] = {
412916,
},
["Perdido en las nubes"] = {
413167,
},
["¡Lanza!"] = {
413702,
},
["Conversión de llamas"] = {
413840,
420056,
427135,
},
["[DNT] Oil Puddle Visual"] = {
413849,
},
["Party Imp Burning Rush [DNT]"] = {
413911,
},
["[DNT] To the Black Empire Timeway"] = {
413930,
},
["(DNT) Kill Credit: Leave the City (MA)"] = {
414052,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger"] = {
414058,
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
["Confluencia de portales de tiempo"] = {
414216,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger - Org"] = {
414232,
},
["[DNT] Thorny Vine Visual"] = {
414596,
},
["Defendiendo el árbol"] = {
415512,
},
["Event Push [DNT]"] = {
1265401,
},
["Criatura del Sueño"] = {
416811,
420351,
424811,
429610,
434250,
},
["[DNT] Test Force Equip"] = {
416997,
},
["Limpiar cubo de agua."] = {
417331,
},
["Aro de tiempo"] = {
418102,
},
["[DNT] Cancel Scene"] = {
417398,
},
["NAK Test Spell 6 [DNT]"] = {
417804,
},
["Espíritu de cooperación"] = {
417805,
},
["Desfasaje onírico"] = {
417809,
},
["Amistad anunciada"] = {
417815,
},
["Amplificar vida"] = {
418012,
},
["Invocar árbol"] = {
418040,
418044,
418048,
424045,
},
["Oleada onírica"] = {
433831,
},
["[DNT] Final conversation complete"] = {
418409,
},
["[DNT] Gnolls Defeated"] = {
418594,
},
["Aportar A"] = {
418634,
418646,
418648,
},
["Aportar B"] = {
418660,
418661,
418662,
},
["Aportar C"] = {
418663,
418664,
418665,
},
["Aportar D"] = {
418666,
418669,
418672,
},
["Aportar E"] = {
418667,
418670,
418673,
},
["Aportar F"] = {
418668,
418671,
418674,
418675,
},
["Límite de poder"] = {
418683,
430849,
},
["Aportar G"] = {
418728,
418734,
418737,
},
["Aportar H"] = {
418788,
418800,
418801,
},
["Artefacto perdido en el tiempo"] = {
419187,
},
["Choqueplaneta"] = {
419507,
},
["Burbuja valiente"] = {
420589,
},
["Brecha caótica"] = {
419292,
419370,
},
["[DNT] Remove 1 stack"] = {
419311,
},
["Reemplazo de gafas"] = {
419376,
},
["[DNT] Done"] = {
444992,
457884,
},
["Colocando tomo"] = {
419967,
},
["Empacando almuerzos"] = {
420132,
},
["[DNT] Despawn"] = {
454196,
},
["Sello de distorsión"] = {
420492,
},
["Encarnación: lechúcico lunar"] = {
420540,
},
["[DNT] Druid Totem Energy Release - COSMETIC"] = {
420607,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Fertilizer Complete Credit"] = {
420704,
},
["Llamar a esporiélago"] = {
420777,
420778,
},
["Llegada a los Abismos"] = {
420786,
},
["[DNT] 10.2.0 Mount Unlock - Q3 - Scene Watch Phasing 1. Cover/Delay Spell"] = {
421103,
},
["[DNT] Depart Tyrhold"] = {
421123,
},
["Aportar I"] = {
421124,
421125,
421126,
},
["Aportar J"] = {
421129,
421130,
421132,
},
["Aportar K"] = {
421139,
421144,
421157,
},
["Aportar L"] = {
421150,
421151,
421154,
},
["Aportar M"] = {
421194,
421195,
421198,
},
["[DNT] Carpe Diem Complete Cancel Aura"] = {
421232,
},
["[DNT] Sylvan Slalom Abandon Cancel Aura"] = {
421237,
},
["Arremetida de la Guardia de Tyr"] = {
421314,
},
["[DNT] Edge Area Trigger Visual"] = {
421504,
},
["Transition Info Dummy"] = {
421528,
},
["Vial de agua de la poza de luna"] = {
421612,
422282,
422298,
422314,
426003,
426004,
},
["[DNT]Yeet Area Trigger Visual"] = {
421657,
},
["Debatir segundo plan"] = {
421678,
},
["Escape en portal del tiempo de Elisande"] = {
421680,
},
["Lilian guardian trigger"] = {
421885,
},
["Árbol llameante"] = {
424089,
},
["[DNT] AdvFlyDown"] = {
421943,
},
["Capture Point Timer [DNT]"] = {
421980,
},
["Depositando ingrediente"] = {
422418,
422433,
422435,
},
["Rain Bubble Interact [DNT]"] = {
422194,
},
["[DNT] Repairing The Bellows Cover"] = {
422281,
},
["Sosteniendo raíz naranja"] = {
422391,
},
["Sosteniendo vegetales silvestres"] = {
422425,
},
["Anciano ígneo"] = {
424313,
},
["Pluma potenciada"] = {
422509,
422510,
425095,
},
["Aportar N"] = {
423229,
423232,
423233,
},
["Aportar P"] = {
423307,
423308,
423309,
424004,
},
["Aportar O"] = {
423310,
423311,
423312,
430030,
430032,
},
["[DNT] Heal Flower Visual"] = {
423565,
},
["Tiro certero"] = {
423703,
424254,
},
["Charco de cera"] = {
423931,
},
["Vinculación lóbrega tirante"] = {
424812,
424830,
424832,
},
["Aportar Q"] = {
423998,
424001,
},
["[DNT]Area Trigger Visuals - Green Column of Light"] = {
424059,
},
["Llamar a garfaonírico"] = {
424705,
424707,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Remove Corrupting Flames"] = {
424722,
},
["Llamar a sacudidor"] = {
424789,
424790,
},
["Sueños delirantes"] = {
424848,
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
["Tenacidad de Kalimdor"] = {
424853,
},
["Salvación onírica"] = {
424854,
425127,
},
["Sueños del submundo"] = {
424855,
},
["[DNT] Dream Surge Diminishing Returns Reset"] = {
425342,
},
["Pluma caída"] = {
425657,
},
["Llevar Segundo aliento a la barra de acción"] = {
425783,
},
["Collision Warning Trigger"] = {
425786,
},
["Test Target Cover Spell"] = {
426170,
},
["Mareas de Kul Tiras"] = {
426274,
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
["Vestigios de la Fuente de la Noche"] = {
426281,
},
["Maestría en especias pandaren"] = {
426282,
},
["[DNT] Send Local Event"] = {
426499,
430757,
},
["10.2 Raid - Dream - Critter - Firelands Moth - JZM"] = {
426807,
},
["Frenesí de enjambre"] = {
427035,
},
["[DNT] Fungarian Mind Rot"] = {
427094,
},
["[DNT] Platform Portal Visual"] = {
427246,
},
["[DNT] Lightning Aura"] = {
427264,
},
["Caminata por la naturaleza"] = {
427324,
},
["Sombra fundida"] = {
427411,
427442,
},
["Moruud"] = {
427798,
},
["[DNT] Test Conversation"] = {
428154,
},
["10.2.5 AA Technoscrying - Scenario - Step 6578 - Conversation - Hidden Runes Instructions"] = {
428536,
},
["10.2.5 AA Technoscrying - Scenario - Step 6195 - Conversation - Relic Analysis Instructions"] = {
428537,
},
["Antárboles de la luna"] = {
428544,
},
["Poder de la naturaleza"] = {
428859,
428866,
449001,
},
["Abandonando el Superflorecimiento"] = {
428931,
},
["[DNT] Special Attack Enable Aura"] = {
429094,
},
["Florecimiento generoso"] = {
429215,
},
["Durabilidad de la naturaleza"] = {
429227,
},
["[DNT] Replay Conversation"] = {
429236,
463898,
},
["Expansividad"] = {
429399,
},
["Bendición de la dríade"] = {
429415,
},
["Large Site - Excavation - Talking Head"] = {
429439,
429441,
429448,
429452,
429453,
429458,
},
["Large Site - Technoscrying - Talking Head"] = {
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
["Large Site - Researching - Talking Head"] = {
429443,
429445,
429446,
429450,
429451,
},
["Large Site - Prep for Boss - Talking Head"] = {
429465,
},
["Conversation / Kill Credit"] = {
429817,
},
["Gritos calcinantes"] = {
430444,
},
["[DNT] Rubble Spawn Trigger"] = {
430145,
},
["[DNT] Bone Pile Spawn Trigger"] = {
430233,
},
["[DNT] Knockback on Spawn"] = {
430997,
},
["[DNT] Credit"] = {
1286312,
},
["Instrucciones de senda acuática"] = {
431824,
},
["Bendición del farolero"] = {
431963,
},
["Disfraz de pato"] = {
437723,
437729,
437731,
437735,
437736,
437738,
1292630,
},
["Training Spell - Kill Credit"] = {
432808,
},
["Test Alchemy Category"] = {
432817,
},
["Crystal Cover Just for Spell FX [DNT]"] = {
433876,
},
["Poder del sueño"] = {
434220,
},
["Memoria"] = {
434318,
442980,
443034,
443060,
},
["[DNT] Ping Guardian"] = {
441389,
445939,
448320,
448945,
1238268,
1261479,
1268968,
},
["[DNT] Teleport Out Of Scenario"] = {
434515,
},
["Favor de los corventosos"] = {
465354,
},
["[DNT] Kill Credit Clay"] = {
435098,
435529,
436300,
},
["[DNT] Kill Credit Combine Honey + Clay"] = {
435345,
},
["Suero de placer ilimitado"] = {
435487,
},
["Cinturón de viales"] = {
435496,
},
["[DNT] Kill Credit Throw Honey"] = {
435561,
},
["Agazapado"] = {
449538,
},
["Salpicadura de gigante montés"] = {
436273,
},
["Ahuyentar luciérnagas"] = {
436591,
},
["Zeta-Zeta investiga la Central Eléctrica"] = {
436716,
},
["<DNT> Spawn Portal"] = {
436755,
},
["[DNT] Brew Pick Ups"] = {
436846,
},
["Formación"] = {
436997,
},
["Blasfemita inerte"] = {
437034,
},
["Final de teletransporte"] = {
437038,
},
["Ornamento"] = {
437127,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Quest Accept Conversation"] = {
437536,
},
["Ping a Creature with a StringID that's Near You"] = {
437548,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 1"] = {
437588,
},
["Zeta-Zeta ZZ investiga el cuarto de tuberías"] = {
437667,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Pipe Room Conversation"] = {
437672,
},
["Cancelar guardián"] = {
437706,
},
["[DNT] Fire Explosion"] = {
438448,
},
["NPC Teleport [DNT]"] = {
438664,
},
["[DNT] Endless Possbility Fixup Flag Account Quest"] = {
439032,
},
["Clase - Caballero de la muerte - Invocación - Bestia de sangre"] = {
439193,
},
["Abandon ZZ Vehicle and Return [DNT]"] = {
439402,
},
["Convocar jinete de la tormenta"] = {
439433,
},
["Residuo devorador"] = {
439569,
},
["Habla con Vanathia"] = {
439805,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe Ingress 1 Taxi"] = {
440512,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe Ingress - FPath Version"] = {
440535,
},
["[DNT] Drop Loot In Place"] = {
440587,
},
["Pink Elekk Aura Cancel"] = {
440686,
},
["Feromonas fortificantes"] = {
441015,
},
["Feromonas rancias"] = {
441019,
441021,
},
["[DNT]Send Event - Ping Kalecgos and Cindrethresh to Walk"] = {
441102,
},
["<DNT> Start Private Conversation"] = {
441509,
},
["Zarparrío recordado"] = {
449777,
},
["[DNT] Summon Monster"] = {
441650,
441712,
441755,
441998,
441999,
447531,
448083,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - Defunct Golem Interact"] = {
441768,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G1 - Final Wave Ready"] = {
441797,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G2 - Final Wave Ready"] = {
441828,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G1 Ping to ZZ Interact"] = {
441831,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G2 Ping to ZZ Interact"] = {
441832,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G4 Ping to ZZ Interact"] = {
441834,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G3 - Final Wave Ready"] = {
441836,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G4 - Final Wave Ready"] = {
441837,
},
["<DNT> Placeholder Text"] = {
442137,
},
["<DNT> Placeholder text"] = {
442160,
},
["Salida cercana aleatoria"] = {
442361,
},
["Jaula de madeja lúgubre"] = {
442457,
},
["11.0 Z2 - Max Level - Climax - PERSONAL - War Golem Awaken"] = {
442937,
},
["flag quest test"] = {
443474,
},
["[DNT] Kill Credit Sheep"] = {
443822,
},
["Teleport to Hillside [DNT]"] = {
444006,
},
["Stay a While [DNT]"] = {
1235106,
1240473,
1252763,
},
["<DNT> Start Conversation"] = {
1226931,
},
["[DND]Kill Credit"] = {
445022,
},
["[DNT] Blood Shader"] = {
445499,
},
["[DNT] Despawn Summons"] = {
1263413,
},
["[DNT] Clear Auras"] = {
1251808,
1284517,
},
["<DNT> Area Trigger"] = {
463669,
},
["[DNT] Shine On"] = {
445859,
},
["Abandonar bola de sombras"] = {
446626,
},
["[DNT] Cracker Open Visual"] = {
446795,
},
["<DNT> Test"] = {
447052,
},
["[DNT] Kill Credit Scanner 1"] = {
447449,
},
["[DNT] Kill Credit Scanner 2"] = {
447450,
},
["[DNT] Kill Credit Scanner 3 Containment Break"] = {
447451,
},
["[DNT] Activate Scanner"] = {
447518,
},
["[DNT] Deactivate Scanner"] = {
447536,
},
["Chascapinzas rechoncho"] = {
447969,
},
["Portal a Minahonda"] = {
474404,
},
["Monstruo aterrador"] = {
448382,
},
["Teleport to Starting Loc [DNT]"] = {
448423,
1248296,
},
["11.0 Z2 - Max Level - Q8 - PING - Zee-Zee Stationary - Quest Accept Conversation"] = {
448486,
},
["GUR Port (DNT)"] = {
448802,
448806,
},
["[DNT] Ping Haranir"] = {
448951,
},
["Recolección de pertenencias terráneas"] = {
449150,
},
["Dagran - To Shadowvein - Quest Accept"] = {
449241,
},
["[DNT] Spy Trail"] = {
449408,
},
["[DNT] 11.0 Z1 - Guarding Against Quest Cheaters (RPS)"] = {
449688,
},
["Erupción ácida"] = {
462555,
},
["Corvento"] = {
473232,
},
["Pedrusco ígneo"] = {
450741,
450742,
450744,
},
["[DNT] Grant Kill Credit"] = {
457355,
},
["Pandemonio de regalos"] = {
452188,
},
["Behemoth oscuro"] = {
451417,
},
["Conductos abisales"] = {
451802,
},
["Llave de abismo rara de la Asamblea de las Minas comprada"] = {
451846,
},
["Zeta-Zeta reactiva la central eléctrica"] = {
452088,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 2"] = {
452089,
},
["[DNT] Activate Console"] = {
452426,
},
["[DNT] Deactivate Console"] = {
452427,
},
["[DNT]Dead Red Dragon"] = {
452549,
},
["Water Pulse Trap (DNT)"] = {
452672,
},
["[DNT]Dead Red Dragon Center"] = {
452751,
},
["Call Down Beam Visual"] = {
453033,
},
["Awful [DNT]"] = {
453378,
},
["Poor [DNT]"] = {
453380,
},
["Ok [DNT]"] = {
453382,
},
["Good [DNT]"] = {
453383,
},
["Marca del erradicador"] = {
454673,
454677,
},
["Acordes radiantes"] = {
454043,
},
["[DNT] Lava Pit Visual"] = {
454284,
},
["Enjambre skardyn - Impacto en el suelo de carga de salto"] = {
454678,
},
["Can See Lynx Treasure [DNT]"] = {
454713,
},
["Cat on a Walk [DNT]"] = {
454717,
},
["[DNT] Kill Credit Scanner 3"] = {
454800,
},
["Montar hilo"] = {
455092,
},
["[DNT] Collect Page"] = {
455151,
},
["[DNT] Kill Credit Golf Ball"] = {
455208,
},
["[DNT] Bunny Ping"] = {
455235,
},
["[DNT] Deepsflayer Patrol Ping Spell"] = {
455592,
},
["[DNT] Clear Quest - Go Take Candle!"] = {
455880,
},
["[DNT] Collect Fragment"] = {
457197,
},
["[DNT] Unseeming Enemy Active Aura"] = {
457261,
},
["[DNT] Nizrek Trail"] = {
457523,
},
["Escupir globos de agua"] = {
457565,
},
["11.0 Z1 - Max Level - Spell - TEST (RPS)"] = {
458495,
},
["Egg Swell (DNT)"] = {
458906,
},
["Dejar caja"] = {
459063,
},
["[DNT] Dome Visuals"] = {
459226,
},
["[DNT] Ritual Summoning VFX"] = {
459298,
},
["[DNT] Lich Spawn Visuals"] = {
459301,
},
["Dejar de escalar"] = {
459357,
},
["Cosmetic - Slime Trash"] = {
459645,
},
["(DNT) Credit for Map Choice"] = {
459967,
},
["Crafting Order - Kill Credit"] = {
460118,
},
["[DNT] Activate Dummy Scanner"] = {
460318,
},
["[DNT] Deactivate Dummy Scanner"] = {
460319,
},
["Efusión tóxica"] = {
1291497,
},
["Teleport to Station [DNT]"] = {
460650,
},
["Brillar"] = {
460972,
},
["Teleport to Undermine [DNT]"] = {
461277,
},
["Create Pamphlet [DNT]"] = {
461445,
},
["Leer panfleto"] = {
461448,
},
["Chispa de legados"] = {
462005,
},
["Saeta de trocescarcha"] = {
462006,
},
["[DNT][DNT] Remove Mail Aura"] = {
462013,
},
["Saeta con púas"] = {
462017,
},
["Filtración"] = {
462327,
462332,
468485,
},
["[DNT] Thoughtful Pursuits - Give Crystal Ocular Lenses"] = {
462420,
},
["[DNT] Thoughtful Pursuits - Give Thought Calculating Apparatus"] = {
462446,
},
["[DNT] Thoughtful Pursuits - Give Downy Helmet Liner"] = {
462448,
},
["Mechita"] = {
462733,
},
["Inside Bay - Teleport to Pipe 1 [DNT]"] = {
463239,
},
["[DNT] Collect Projection"] = {
463292,
},
["[DNT] Grant Talent"] = {
463326,
},
["Resucitador de rocas"] = {
463623,
463947,
1216896,
},
["Umbral de visión"] = {
463508,
},
["Tiempo fragmentado"] = {
464041,
},
["Hechizo Las cosas buenas completo"] = {
464045,
},
["[DNT][DNT] Rep with Meerah"] = {
464069,
},
["[DNT][DNT] Reset Rep with Meerah"] = {
464077,
},
["[DNT] Floating Projections Jumpad Visuals"] = {
464167,
},
["[DNT] Stay Awhile"] = {
1286646,
},
["Clasificación electromagnética"] = {
464589,
465453,
},
["[DNT] Burning Oil"] = {
464977,
},
["Diezmo de sangre"] = {
1306727,
},
["Configurar datos"] = {
465259,
465260,
469068,
472943,
474254,
1219674,
1220451,
1220452,
1220453,
1225241,
1226447,
},
["Aspiradora de ánima"] = {
465336,
1221227,
1249897,
1249905,
},
["[DNT]Ping Alveria to Fight"] = {
466645,
},
["Contribuir a Foso Tembloroso"] = {
465565,
},
["Contribuir al Drenaje"] = {
465572,
},
["Contribuir a la Guarida Inundada"] = {
465574,
},
["[DNT][DNT] Rep with Flynn"] = {
465673,
},
["Invocar hiena desdichada"] = {
465711,
},
["Invocar cadáver de pájaro"] = {
465712,
},
["Dummy plant attack"] = {
465852,
},
["name :D"] = {
466082,
},
["[DNT] Lightning Floor Visuals"] = {
466120,
1225007,
},
["Asumir el mando"] = {
466433,
},
["[ph] Detonate Bomb"] = {
466497,
},
["[DNT]Cancel Faerin Summon After Fight"] = {
466705,
},
["Dios antiguo"] = {
466712,
467277,
467284,
472348,
1237902,
},
["[DNT] Push Loot: Decoded Notes"] = {
467039,
},
["Mochivoladora experimental"] = {
467295,
},
["Marcador de objetivos N.U.K.U.L.A.R."] = {
467516,
471518,
},
["[DNT] Tracking Quest: Learn where to go"] = {
468126,
},
["[DNT] Tracking Quest: Learn Cooktholomew's Real Name"] = {
468127,
},
["[DNT] Push Loot: Case Notes for Pirate Gastronomy"] = {
468130,
},
["A punto de estallar"] = {
468549,
},
["Balloon Burst (DNT)"] = {
468718,
1213237,
1213262,
1213264,
1213265,
1213266,
1213267,
1213293,
1213294,
1213295,
1213296,
},
["[DNT] Push Loot: Lost & Found Chest"] = {
468742,
},
["[DNT] Abandoned Quest: Lost & Found"] = {
468937,
},
["[DNT] Remove Item: Well-Worn Journal"] = {
468992,
},
["[DNT] Remove Item: Jade Amulet"] = {
469007,
},
["[DNT] Remove Item: Potion Bottle"] = {
469013,
},
["[DNT] Remove Item: Mechanical Mouse"] = {
469018,
},
["[DNT] Remove Item: Ivory Locket"] = {
469019,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Kelsey"] = {
469419,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Mrs.G"] = {
469423,
},
["Demasiada expectativa..."] = {
469662,
},
["[DNT] Blood Stain Visual"] = {
469826,
},
["Give Lime [DNT]"] = {
469973,
},
["Líquido antipulgas"] = {
470238,
},
["¡Hiperactividad!"] = {
470253,
},
["Gallywix"] = {
1223277,
1223363,
1223393,
1223406,
1223408,
1225712,
1225720,
1225721,
1225722,
1229312,
},
["Núcleo mecánico goblin"] = {
470674,
},
["<DNT> Knockback"] = {
470751,
},
["Misiones completadas"] = {
471360,
},
["Desaparecer dron"] = {
471410,
},
["[DNT] Ambush Jump"] = {
471540,
},
["Fasenáutica"] = {
1232207,
},
["Mirada de Xal'atath"] = {
471606,
471635,
471641,
472453,
472463,
472471,
472472,
472492,
472493,
},
["Tromba celestial"] = {
472881,
1214831,
},
["[DNT] Biker Weapons Destroyed Kill Credit"] = {
471639,
},
["Escala de modificación 95-105%"] = {
471891,
},
["[DNT] Ping Bargus"] = {
472690,
},
["[DNT][DNT] Desolace Credit Check"] = {
472205,
},
["Moneda"] = {
1251296,
1251591,
1254073,
},
["[DNT] Geological Report"] = {
473301,
},
["[DNT] Technician Report"] = {
473305,
},
["[DNT] Botanical Report"] = {
473306,
},
["Dispersor de feromonas"] = {
473352,
474033,
},
["Portal a Páramos de Poniente"] = {
473366,
},
["Campo minado"] = {
473415,
},
["Turning Console On - AIcast"] = {
473749,
},
["Use Force - AIcast"] = {
473783,
},
["Colocando matriz de defensa del Vacío"] = {
473917,
},
["Desatar oscuridad"] = {
474519,
},
["[DNT]Void Wall"] = {
474358,
},
["[DNT] Knockup Hole Cosmetics"] = {
474409,
},
["[DNT] zzVO - Test"] = {
474445,
},
["Compañero solitario"] = {
474747,
474751,
},
["[DNT] Ping Nearby"] = {
1214074,
1223228,
1237126,
},
["[DNT] Conveyor Area Trigger Visual"] = {
1213468,
1213472,
1213475,
},
["Learn Warband Scene Test"] = {
1214228,
},
["Arthas Transform [DNT]"] = {
1214456,
},
["Amplificador de mecanonúcleo"] = {
1216035,
1216036,
},
["Push Test (DNT)"] = {
1215069,
},
["RTC - Cancel All Player Actions (DNT)"] = {
1215070,
},
["Lanamusgo saciado"] = {
1215759,
},
["Megamagnetismo"] = {
1216504,
},
["[DNT] Party Zone Visual - White"] = {
1216715,
},
["Atraviesa la Falla"] = {
1216723,
},
["[DNT] Oil Canister Soak Visual"] = {
1216736,
},
["[DNT] Party Zone Visual - Rainbow"] = {
1216766,
},
["Púlsar del Vacío"] = {
1216821,
},
["Recuerdos de Eitrigg"] = {
1217534,
},
["Zona de expulsión"] = {
1224082,
},
["[DNT] Ballista Missiles"] = {
1218602,
},
["Anunciante del Oasis"] = {
1219196,
},
["Q4 Complete [DNT]"] = {
1219259,
},
["Pompous Mage Add Name Override Refresh [DNT]"] = {
1219335,
},
["VFX"] = {
1219495,
},
["Bocina"] = {
1219600,
1219601,
1219602,
1219603,
1219604,
},
["Enter Phase Diving"] = {
1219692,
},
["Exit Phase Diving"] = {
1219701,
1233909,
},
["11.2.7 - Horde Housing District - Test Endeavor - Reset Gather Quest - (JKM)"] = {
1220374,
},
["Protocolo: Purga"] = {
1224420,
},
["[DNT] Eject Landro"] = {
1221737,
},
["Ping Aggro (DNT)"] = {
1221229,
1238237,
1244207,
1246620,
1249283,
1249320,
1270884,
1286466,
},
["Ping Fans (DNT)"] = {
1221346,
},
["Ping Fans Start (DNT)"] = {
1221349,
},
["Onboarding Training Spell Grants Kill Credit (DAS)"] = {
1221682,
},
["Onboarding Training Spell Starts Convo (DAS)"] = {
1221723,
},
["Onboarding Training Spell Starts Convo and Kill Credit (DAS)"] = {
1222790,
},
["RTC Complete [DNT]"] = {
1223142,
1224207,
1235137,
},
["Teleport to Eagle Temple [DNT]"] = {
1223836,
},
["Inside Cave [DNT]"] = {
1223864,
},
["[DNT] Lightning Torrent Precast Area Trigger Visual"] = {
1224439,
},
["Medidor de aire"] = {
1224700,
1271613,
1271614,
1271615,
1289396,
},
["Elegir zona"] = {
1225400,
},
["Desplazamiento de fase"] = {
1232328,
1247601,
},
["Cancel Scene 01 (DNT)"] = {
1225422,
},
["Cancel Guardian (DNT)"] = {
1225432,
1225609,
1294104,
},
["Abandon Q08 (DNT)"] = {
1225433,
},
["Recorrido visual"] = {
1280882,
},
["Pescador abisal"] = {
1225598,
},
["[DNT] Kid Reading Map"] = {
1225959,
},
["Pegote devorador"] = {
1225974,
1303526,
},
["Visión titánica"] = {
1226323,
1226328,
1226338,
},
["Colapso de portal"] = {
1226741,
},
["[DNT] Q02ab Turn In Event"] = {
1227027,
},
["Ping Leona - Ramon'ta defeated"] = {
1227575,
},
["Modificar escala 200-300%"] = {
1227630,
},
["Cancel combat target (DNT)"] = {
1227646,
},
["Acechador de objetivo del revés"] = {
1227698,
},
["Prey Hunt Meter - Periodic Aura [DNT]"] = {
1227769,
1230202,
1231637,
},
["Invasiones del más allá"] = {
1227786,
},
["Ningún desafío"] = {
1227787,
},
["Lluvia posritual"] = {
1227951,
1227952,
1227953,
},
["Prey Hunt Meter - Proc Trigger [DNT]"] = {
1228514,
1230259,
1231643,
},
["Iris de enfoque prismático"] = {
1252411,
},
["Event send if Condition Met and Cancel Timepiece Aura [DNT]"] = {
1230591,
},
["Nulobomba - Anulación"] = {
1230622,
},
["Modificar escala 105-130%"] = {
1231038,
},
["Enemy Aura Test"] = {
1231089,
},
["Soplo del Vacío"] = {
1283430,
},
["Ping the Void Elf for Credit and Clone Scene"] = {
1232319,
},
["Kal'shin"] = {
1232635,
},
["Indicar a Arator que apoye a los elfos del Vacío"] = {
1232531,
},
["Recuperar tecnología robada"] = {
1232984,
},
["Dispositivo de Información Segura, Contenida y Organizada"] = {
1233261,
},
["Suerte"] = {
1233389,
1233573,
},
["Test Spell (BJS)"] = {
1233420,
},
["Procesamiento de madera"] = {
1233580,
},
["Comerciar bayas"] = {
1233612,
},
["Wind Visual"] = {
1233875,
},
["Coax Pet Cover"] = {
1234072,
},
["[DNT] Cosmetic Plant"] = {
1234218,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Spell Visual (Hufton)"] = {
1234296,
},
["Cancel Scene 02 (DNT)"] = {
1234829,
},
["Cancel Scene 03 (DNT)"] = {
1234838,
},
["[DNT] End Run"] = {
1315703,
},
["Medidas prácticas"] = {
1235067,
},
["Complete Q08 (DNT)"] = {
1235051,
},
["Naval"] = {
1235081,
},
["Cancel All Scenario Auras [DNT]"] = {
1235285,
},
["[DNT] Ccsmetic Fire"] = {
1235695,
},
["Pilar etéreo"] = {
1235778,
1235835,
},
["Desplegar defensas"] = {
1236096,
1236113,
1236114,
1236117,
},
["Tracking Quest (DNT)"] = {
1236533,
},
["Sobrefloración"] = {
1237200,
},
["[DNT] Phased Souls"] = {
1237927,
},
["Captured Cultist (DNT)"] = {
1239163,
},
["Aprender juguete: Eco de Xal'atath, Daga del Imperio Negro"] = {
1239110,
},
["Erupción cromática"] = {
1239387,
},
["[DNT] In Plot"] = {
1239847,
},
["Ping Paladin (DNT)"] = {
1240039,
},
["[DNT] Is in OC Delve"] = {
1240093,
},
["Placa etérea"] = {
1241382,
},
["Flickering Waygate Teleport"] = {
1241112,
},
["[DNT] Modify Gravity"] = {
1241422,
},
["11.2 - Renown - Renown UI Unlock"] = {
1241660,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Interact (Hufton)"] = {
1242183,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Part 3 Interact (Hufton)"] = {
1242369,
},
["12.0 Delves - DevouringHost01 - V01 - Barricade: Part 3 Interact (Hufton)"] = {
1242370,
},
["Ping Abandon (DNT)"] = {
1242417,
},
["Ping Arator to Return from Quests"] = {
1242544,
},
["[DNT] Reuse Me"] = {
1242624,
},
["Bendición: Transportabolsos de la victoria"] = {
1273359,
},
["Bendición: Transportabolsos de fuego"] = {
1273361,
},
["Bendición: Transportabolsos de la guerra"] = {
1273362,
},
["Teletransportación fásica"] = {
1243437,
1243438,
1243439,
1243441,
1243442,
1243444,
1243445,
1250106,
},
["Barricada"] = {
1243715,
},
["[DNT] AICast - Phase-Port"] = {
1243878,
1243884,
1243886,
1243888,
1243889,
1243891,
1243895,
1243896,
},
["Kristy Test"] = {
1244185,
},
["Pipe Test Repro"] = {
1244375,
},
["Rabia de la naturaleza"] = {
1245149,
},
["[DNT] Luke Test AT Create"] = {
1244968,
},
["[DNT] Ping Blooming Corpse"] = {
1245133,
},
["Dispositivo arcano improvisado"] = {
1245134,
1283899,
1284488,
},
["Pipe Test Repro Copy 1"] = {
1245401,
},
["Pipe Test Repro Copy 2"] = {
1245403,
},
["[DNT] K'aresh Fox Noise"] = {
1245435,
},
["[DNT] Culling Malganis Convo Trigger - Conversation"] = {
1245533,
},
["[DNT] Culling Malganis Convo Trigger"] = {
1245534,
},
["Extracto tortuoso"] = {
1252451,
},
["Push Action Set to Mechagnome Visitor"] = {
1246311,
},
["Dream Burst - Periodic [DNT]"] = {
1246650,
},
["Té de florespectral"] = {
1246776,
},
["Flecha desgarradora"] = {
1247197,
},
["Protegido por la naturaleza"] = {
1247255,
},
["Tambor de vínculos renovados"] = {
1247625,
1247626,
1247627,
1247628,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Uninteractable Script (Hufton)"] = {
1247906,
},
["[DNT] Cancel Trail 01"] = {
1248110,
},
["[DNT] Cancel Trail 02"] = {
1248202,
},
["[DNT] Cancel Trail 03"] = {
1248203,
},
["[DNT] Cancel Trail 04"] = {
1248204,
},
["Moneda de la suerte"] = {
1248971,
},
["[DNT] Waves On"] = {
1301745,
},
["[DNT] Cosmetic AreaTrigger"] = {
1249598,
},
["Valeera Test Add Rep"] = {
1249855,
},
["Teleport to Docks Start[DNT]"] = {
1249976,
1290057,
},
["Lleno de anguilas eléctricas"] = {
1250406,
},
["[DNT] Release Eel Missile"] = {
1250496,
},
["[DNT] Summon Cosmetic Eel"] = {
1250497,
},
["Ping Repeat Path (DNT)"] = {
1250649,
},
["Disfruta de un bocadillo"] = {
1250723,
},
["Cancel {DNT}"] = {
1251117,
},
["Muestras de defensas"] = {
1251344,
},
["Visión de Russula"] = {
1251679,
},
["Arreglo protector de piedra del Vacío"] = {
1252022,
},
["Retirar tomo"] = {
1252088,
},
["Ping RP (DNT)"] = {
1252113,
1269293,
1269295,
1269299,
1271670,
},
["Aspiradora biológica"] = {
1252799,
},
["Rosa risueña de Sheri"] = {
1253300,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Circle Visual"] = {
1254047,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide - Circle Visual"] = {
1254049,
},
["Colapso de singularidad"] = {
1254159,
},
["Recolección de bayas"] = {
1254962,
},
["Proyección de llamas"] = {
1255547,
},
["Puerto del Vacío"] = {
1255858,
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
["[DNT] Harbinger Conversation"] = {
1256250,
},
["[DNT] Harbinger Cover"] = {
1256251,
},
["[DNT]  About the Radiant Song Conversation"] = {
1256264,
},
["Nulamarea"] = {
1256629,
},
["[DNT] Arrival in Dornegal/Coreway Conversation"] = {
1256332,
},
["[DNT]  Post echoes of compassion/Pre-Rookery Conversation"] = {
1256343,
},
["[DNT] Post Rookery Nerubian attack conversation"] = {
1256347,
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
["[DNT] Ringing Deeps Ending"] = {
1256516,
},
["[DNT] To Mereldar"] = {
1256529,
},
["[DNT] Pre Rise of the Reckoning"] = {
1256532,
},
["[DNT] to the Weaver's lair conversation"] = {
1256536,
},
["[DNT] back to Dornegal conversation"] = {
1256541,
},
["[DNT] Ansurek 2.5d"] = {
1256659,
},
["[DNT] Ansurek Story mode conversation"] = {
1256675,
},
["[DNT] Pre Boardroom Cinematic"] = {
1256719,
},
["[DNT] Post Boardroom Cinematic"] = {
1256720,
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
["[DNT] Manipulated Wastelander Conversation"] = {
1256745,
},
["[DNT] Like a Knife Through Aether Conversation"] = {
1256756,
},
["Template - Trinket - Use"] = {
1256791,
},
["Regalo de Aln'sharan"] = {
1256801,
},
["Recolección de grisgrís"] = {
1257162,
},
["[DNT] Summon Drust Native Female"] = {
1257205,
},
["[DNT] Summon Drust Realm Monster"] = {
1257174,
1257201,
},
["[DNT] Pre Dawntower Conversation"] = {
1257594,
},
["[DNT] Post Rise of the Reckoning"] = {
1257645,
},
["[DNT] Post Into a Skittering City conversation"] = {
1257659,
},
["Housing Teleport (DNT)"] = {
1263365,
},
["Recompensa de grisgrís"] = {
1258346,
},
["[DNT] Teleport to Seeker Waiting Room"] = {
1260595,
},
["[DNT] Teleport to Tower Entrance"] = {
1260600,
},
["[DNT] Teleport to Hider Start"] = {
1260621,
},
["Baratija de auxiliar"] = {
1260809,
1260815,
},
["Ping Leona - Ravenor defeated"] = {
1261722,
},
["[DNT] Death of Hakkar Convo Trigger - Conversation"] = {
1261819,
},
["[DNT] Death of Hakkar Convo Trigger"] = {
1261820,
},
["[DNT] End Convo Trigger - Conversation"] = {
1261855,
},
["[DNT] Q05 End Convo Trigger"] = {
1261856,
},
["Kaiju Egg Visual"] = {
1261924,
},
["[DNT] WQ 12 - Completion"] = {
1261977,
},
["[DNT] Ping End Leona"] = {
1262027,
},
["Agregar pétalos de sangre a la mezcla"] = {
1262104,
},
["Decorating Mode (DNT)"] = {
1263381,
},
["Semilla con brillo suave"] = {
1263648,
},
["Misterioso"] = {
1263918,
},
["Cosmetic - Unicorn Bunny"] = {
1264081,
},
["Auxilio de Nalorakk"] = {
1264172,
1266573,
1266574,
},
["Mod Scale 50-150%"] = {
1264218,
},
["Vehicle Touchdown [DNT]"] = {
1264313,
},
["Otorgar reputación"] = {
1264371,
},
["[DNT] Chest Looted Event"] = {
1264814,
},
["Colapso de agujero"] = {
1265978,
},
["12.0 Devourer - LLS - Q06 - Leona Returns Conversation + Scene"] = {
1266259,
},
["Skybridge Air Defense (DNT)"] = {
1266276,
1266277,
},
["Teletransporte desde la Torre de Entrenamiento Sigilo y Secuestro"] = {
1266422,
},
["Teletransporte a la Torre de Entrenamiento Sigilo y Secuestro"] = {
1266429,
},
["[DNT] Summon Sparring Partner"] = {
1266588,
},
["[DNT] Clear Hole 1"] = {
1266567,
},
["[DNT] Ping Past Amani"] = {
1266569,
},
["[DNT] Clear Hole 2"] = {
1266575,
},
["[DNT] Clear Hole 3"] = {
1266576,
},
["Auxilio de Akil'zon"] = {
1266613,
},
["Auxilio de Jan'alai"] = {
1266615,
},
["[DNT] Ping Child"] = {
1266639,
},
["Huevo de la Fuente del Sol"] = {
1266795,
},
["Aliento de Jan'alai"] = {
1269342,
1273039,
1275803,
1306269,
},
["[DNT] Teleporting"] = {
1267156,
},
["Crack Visual Aura"] = {
1268951,
},
["[DNT] Ping Big Mon"] = {
1268991,
},
["[DNT] Vulpera Squad Spawner Spell"] = {
1269075,
},
["[DNT] Double Charge Generic"] = {
1269114,
},
["[DNT] Aelric Puppetshow conversation"] = {
1269941,
},
["[DNT] Ping Combat Leona"] = {
1271238,
},
["Vórtice estelar"] = {
1272603,
},
["Provisiones de Tormenta del Vacío"] = {
1272997,
},
["Suministros esenciales para el final"] = {
1272998,
},
["Mod Scale 90-110% + Illusion Cosmetic"] = {
1273079,
},
["Bendición: Transportabolsos de la caza"] = {
1273360,
},
["Reliquias de Atal'Aman: carcaj"] = {
1273365,
},
["Recolección de incienso"] = {
1276079,
},
["Ráfaga del victorioso"] = {
1276175,
},
["Ráfaga del emboscador"] = {
1276176,
},
["Ráfaga del rabioso"] = {
1276180,
},
["12.0 [DNT] OLD (JKP)"] = {
1276290,
},
["[DNT] Anu'shalla, Shadow's Guidance Unlocked"] = {
1276806,
},
["Guía de Lindormi"] = {
1284818,
},
["(DNT) Post Arcantina TLS Event"] = {
1278760,
},
["Disolver arcano"] = {
1278930,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Interact Spell"] = {
1279112,
},
["[DNT] Voidling Shader"] = {
1279439,
},
["[DNT] 12.0 Prey First Four Hunts Bonus Anguish"] = {
1279779,
},
["Destellos de flor"] = {
1280273,
},
["[DNT] Build Hex Brazier"] = {
1280303,
},
["[DNT] On Complete"] = {
1280920,
},
["[DNT] Ping Ambush"] = {
1281122,
},
["Teletransporte al Nido del Amo"] = {
1281818,
1281819,
},
["Housing - Area Trigger Visuals - Medium Plot"] = {
1282351,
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
["[DNT] Collected one lost animal"] = {
1285004,
},
["[DNT] Remove collected one lost animal aura"] = {
1285009,
},
["Continuar"] = {
1285473,
},
["Examinado"] = {
1285677,
},
["Play movie [DNT]"] = {
1286104,
1286122,
1286160,
1298000,
},
["Generator - Aqir Larva - Mature Action Set"] = {
1286245,
},
["[DNT] Ping Memory Amani"] = {
1286666,
},
["Cancelar teletransporte a un lugar seguro"] = {
1287093,
},
["[DNT] Ping Amani at Battle Start"] = {
1287169,
},
["Teleport Normal (DNT)"] = {
1287348,
1287349,
},
["Teleport Far Away (DNT)"] = {
1287352,
},
["Nombre aleatorio"] = {
1287698,
},
["Vendedor de vecindario"] = {
1287729,
1287783,
},
["Gemelos"] = {
1288046,
},
["[DNT] Diver - Fresh Start"] = {
1288215,
1288216,
1288220,
},
["[DNT] Cast spells"] = {
1288516,
1289567,
1289571,
1289578,
},
["[DNT]Fire Pyre"] = {
1289219,
},
["Barrera venenosa"] = {
1289294,
},
["Locate Prey Cancel [DNT]"] = {
1289418,
1329160,
},
["[DNT] Aol'ggin to Tekkan - After Wave"] = {
1289525,
},
["Atrapaalmas"] = {
1290327,
1290627,
1290630,
},
["[DNT] Area Visuals"] = {
1290391,
1290461,
1290465,
},
["[DNT] Void Creature Portal Pointer"] = {
1290781,
},
["Batacazo poderoso"] = {
1311871,
},
["Cultivo de champrimaverales"] = {
1297800,
},
["[DNT] PushLoot + Cancel Participation Aura"] = {
1292676,
1299108,
},
["Toque de energía vil"] = {
1293510,
1293546,
},
["[DNT] Summon Canoe"] = {
1294113,
},
["[DNT] Item Create"] = {
1294042,
},
["DNT 12.0.5 Event - Prop Hunt - Seeking - Ability - 2 - Dispel Magic - NEW TEST Impact"] = {
1294521,
},
["Armada"] = {
1294843,
},
["[DNT] Ping Target"] = {
1294956,
},
["Ojo"] = {
1296968,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile Impact"] = {
1297113,
},
["Cate Test Damage"] = {
1297214,
},
["[DNT] Cancel Override - Infuse With Void (JTL)"] = {
1297593,
},
["Forma extraña de Dundun"] = {
1297821,
},
["Play Conversation then launch scenario [DNT]"] = {
1298002,
},
["Seamless Test (DNT)"] = {
1299126,
1299131,
},
["[DNT] Ritual Barrier Visual"] = {
1299263,
},
["[DNT] Lost Arvillo Event"] = {
1300133,
},
["Escupitajo energizado"] = {
1300400,
},
["Promotor de taberna"] = {
1301172,
},
["Códice corrosivo"] = {
1301269,
},
["[DNT] Corruption Aura"] = {
1301553,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 1. Area Trigger Create"] = {
1301819,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 1. Area Trigger Create"] = {
1301822,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 1. Area Trigger Create"] = {
1301826,
},
["Abstinencia de veneno"] = {
1302078,
},
["[DNT] Generic - Cosmic - Void Cosmic Shield"] = {
1303073,
1303074,
},
["[DNT] Test Transfer 02"] = {
1303464,
},
["[DNT] Test Transfer 03"] = {
1303465,
},
["[DNT] Void Cosmic Shield"] = {
1303888,
},
["Leave Vehicle - Teleport - Cancel Aura [DNT]"] = {
1304728,
1318543,
},
["Conjunto: Armadura de tela de Belicista venenoso"] = {
1305268,
},
["Conjunto: Armadura de cuero de Belicista venenoso"] = {
1305269,
},
["Conjunto: Armadura de malla de Belicista venenoso"] = {
1305270,
},
["Conjunto: Armadura de placas de Belicista venenoso"] = {
1305271,
},
["Modificar alcance de escala"] = {
1306263,
},
["Amuleto de Naj'kula"] = {
1306656,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 01 Complete"] = {
1308417,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 02 Complete"] = {
1308421,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 03 Complete"] = {
1308422,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 04 Complete"] = {
1308423,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 05 Complete"] = {
1308424,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 06 Complete"] = {
1308425,
},
["¡Maldita!"] = {
1308503,
},
["Escalofrío vigorizante"] = {
1308624,
},
["Crecimiento gigante: 300%"] = {
1308642,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Character - Final Boss Kill"] = {
1309365,
},
["Flanquear"] = {
1311848,
1311849,
},
["Cancelar escenas"] = {
1310351,
},
["[DNT] Cancel Jeytha Aura"] = {
1310537,
1310538,
1310539,
1310540,
1310541,
1310542,
},
["[DNT] Shared Entrance Tooltip - Normal"] = {
1315274,
},
["[DNT] Kindo Fanfare"] = {
1315424,
},
["[DNT] Periodic Eye Spawn"] = {
1315762,
},
["[DNT] Abandon Vehicle and Teleport (AOC)"] = {
1316300,
},
["[DNT] Clear Interact Blocker"] = {
1316320,
},
["[DNT] 12.1.5 Labyrinth - (1) Door - Final Boss Room - Chamber Counter - Visual - 1)"] = {
1316867,
},
["[DNT] 12.1.5 Labyrinth - (2) Door - Final Boss Room - Chamber Counter - Visual - 2)"] = {
1316882,
},
["[DNT] 12.1.5 Labyrinth - (3) Door - Final Boss Room - Chamber Counter - Visual - 3)"] = {
1316883,
},
["[DNT] 12.1.5 Labyrinth - (4) Door - Final Boss Room - Chamber Counter - Visual - 4)"] = {
1316884,
},
["[DNT] 12.1.5 Labyrinth - (5) Door - Final Boss Room - Chamber Counter - Visual - 5)"] = {
1316885,
},
["[DNT] 12.1.5 Labyrinth - (6) Door - Final Boss Room - Chamber Counter - Visual - 6)"] = {
1316886,
},
["[DNT] 12.1.5 Labyrinth - (7) Door - Final Boss Room - Chamber Counter - Visual - 7)"] = {
1316887,
},
["[DNT] 12.1.5 Labyrinth - (8) Door - Final Boss Room - Chamber Counter - Visual - 8)"] = {
1316888,
},
["[DNT] 12.1.5 Labyrinth - (9) Door - Final Boss Room - Chamber Counter - Visual - 9)"] = {
1316889,
},
["[DNT] Shared Entrance Tooltip - Veteran"] = {
1320663,
1320664,
1320665,
},
["[DNT] 12.1.5 Labyrinth - Door - Area Trigger - Dummy - ZGS"] = {
1322161,
},
["12.1.5 Kithix - Campaign - Epilogue - Lor'themar Zul'jarra Convo (AS)"] = {
1301309,
},
["12.1.5 Kithix - Campaign - Epilogue - What the World Sees - Turn In (AS)"] = {
1302513,
},
["[DNT] Golly Chest Ride Vehicle"] = {
1315365,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
