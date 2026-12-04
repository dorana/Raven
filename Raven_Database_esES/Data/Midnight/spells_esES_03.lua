local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "esES" then return end

local spells = {
["Ola de calor"] = {
35236,
63677,
63679,
64533,
64534,
75851,
143570,
143572,
143575,
143576,
152867,
152896,
152897,
152940,
185180,
185183,
228025,
228026,
369201,
369202,
375725,
391982,
404751,
404849,
414993,
427422,
427423,
427897,
1315083,
1315101,
1315116,
1315117,
},
["Conejo marrón"] = {
35239,
},
["Intoxicación Machacasangre"] = {
35240,
},
["Darkstalker Birth"] = {
35242,
},
["Vides asfixiantes"] = {
35244,
35249,
164965,
164967,
173861,
176261,
236650,
236651,
238593,
238598,
238685,
238688,
238692,
238995,
},
["Filospada - Aguja del Filo - Haz verde en ID de cadena"] = {
35245,
},
["Colocar marcador de reconocimiento"] = {
35246,
},
["Herida asfixiante"] = {
35247,
},
["Invocar gólem Arcano"] = {
35251,
35260,
},
["Nube inestable"] = {
35252,
79826,
},
["Nova Arcana"] = {
35261,
38936,
44644,
46036,
47696,
57046,
172071,
183411,
225221,
471136,
473251,
1270012,
},
["Lanzar flecha Aguja del Filo 01"] = {
35262,
},
["Ataque de Escarcha"] = {
35263,
39087,
45195,
},
["Quemadura solar"] = {
35267,
38930,
1249369,
},
["Champiñón inestable de primera"] = {
35273,
},
["Invocar Llamas enfurecidas"] = {
35275,
39084,
},
["Llamas enfurecidas"] = {
35278,
35312,
62436,
400965,
404276,
404303,
419066,
419504,
429848,
432070,
},
["Electrocutor vil"] = {
35282,
},
["Invocar ánima abisal"] = {
35285,
35286,
35287,
35288,
},
["Enfado contrariado"] = {
35289,
51499,
135851,
},
["Invocar fragmento hendido"] = {
35310,
},
["Corriente de fluido mecánico"] = {
35311,
},
["Mirada hipnótica"] = {
35313,
160664,
160686,
160687,
},
["Sangre gélida"] = {
35317,
137979,
245520,
245532,
245586,
256356,
},
["Piel eléctrica"] = {
35319,
35320,
},
["Herida sangrante"] = {
35321,
38363,
39215,
58279,
72132,
74846,
99308,
100024,
113855,
115962,
135528,
165308,
166638,
192329,
247318,
260582,
288091,
296777,
312413,
312523,
318179,
318187,
318272,
326298,
332678,
385042,
393444,
403589,
1227289,
1227290,
1227291,
1227292,
1227293,
1237602,
},
["Sangre resplandeciente"] = {
35325,
},
["Martillazo"] = {
35326,
224673,
},
["Martillo neumático"] = {
35327,
39194,
},
["Sangre luminosa"] = {
35328,
},
["Sangre vibrante"] = {
35329,
},
["Efecto de Martillo neumático"] = {
35330,
39195,
},
["Sangre negra"] = {
35331,
136999,
137000,
271166,
431985,
432003,
432009,
432011,
432032,
433656,
433658,
433660,
433665,
434275,
438601,
439482,
443311,
443312,
445420,
445435,
445518,
445961,
448137,
448139,
448140,
448141,
448148,
451003,
451023,
451042,
451836,
455406,
455408,
459768,
459769,
459771,
461824,
461825,
462439,
474143,
474194,
1215912,
1240924,
},
["Flagelo de cola"] = {
35333,
43352,
45017,
215618,
228786,
228787,
307971,
307974,
315872,
368970,
470723,
470724,
},
["Choque abisal"] = {
35334,
44957,
1240352,
},
["Sanguijuela abisal"] = {
35335,
},
["Esporas tonificantes"] = {
35336,
},
["Bum visual"] = {
35341,
},
["Distorsionar tiempo"] = {
35346,
},
["Apertura de prisión de El Etereum"] = {
35349,
},
["Estasis"] = {
35350,
36527,
119396,
133548,
249168,
250474,
251045,
298222,
298251,
298266,
309449,
309454,
326312,
334691,
362331,
365504,
365560,
366620,
366636,
369406,
369418,
369427,
369496,
369497,
369727,
369735,
370537,
370562,
370564,
375729,
382137,
389778,
398620,
407853,
432999,
464416,
},
["Falla temporal"] = {
35353,
49592,
147812,
147840,
212072,
212076,
212090,
409045,
},
["Mano de Muerte"] = {
35354,
289131,
289137,
289140,
},
["Inscripción de amparo"] = {
35355,
},
["Aparición de fingir muerte"] = {
35356,
35357,
131638,
135252,
},
["Champiñón inestable visual"] = {
35362,
},
["Encendedor del Protectorado"] = {
35370,
35372,
},
["Haz blanco"] = {
35371,
35519,
35782,
40193,
},
["Flame Patch Periodic"] = {
35380,
93517,
},
["Reflejo de Ya-six"] = {
35381,
},
["Zona en llamas"] = {
35383,
46836,
52208,
65218,
65540,
93518,
205037,
205470,
205472,
294441,
294444,
294451,
315241,
315242,
377367,
377371,
377372,
378968,
378983,
445193,
445212,
},
["Carga de trillalisco"] = {
35385,
},
["Inscripción de amparo superior"] = {
35402,
},
["Inscripción de fe"] = {
35403,
},
["Inscripción de fe superior"] = {
35404,
},
["Inscripción de disciplina"] = {
35405,
},
["Inscripción de disciplina superior"] = {
35406,
},
["Inscripción de venganza"] = {
35407,
},
["Proc de Miedo"] = {
35408,
},
["Humo de forja de cristal vil"] = {
35411,
},
["Semilla de revitalización"] = {
35413,
},
["Inscripción de venganza superior"] = {
35417,
},
["Invocar furia Esporala"] = {
35421,
35422,
},
["Invocar frenesíes vientoespora"] = {
35423,
},
["Sombras del alma"] = {
35424,
135606,
197386,
},
["Invocar imagen de sombra"] = {
35425,
},
["Haz morado de Filospada"] = {
35427,
},
["Inscripción del caballero"] = {
35432,
},
["Inscripción del caballero superior"] = {
35433,
},
["Inscripción del oráculo"] = {
35434,
},
["Inscripción del oráculo superior"] = {
35435,
},
["Inscripción del orbe"] = {
35436,
},
["Inscripción del orbe superior"] = {
35437,
},
["Inscripción de la hoja"] = {
35438,
},
["Inscripción de la hoja superior"] = {
35439,
},
["Spar Dummy Vertex"] = {
35440,
},
["Inscripción de robustez"] = {
35441,
},
["Todas las resistencias aumentadas"] = {
35442,
},
["Arcanum del defensor"] = {
35443,
},
["Arcanum de renovación"] = {
35445,
},
["Arcanum de poder"] = {
35447,
},
["Arcanum de ferocidad"] = {
35452,
},
["Arcanum de Gladiador"] = {
35453,
},
["Arcanum de amparo contra la naturaleza"] = {
35454,
},
["Arcanum de amparo contra lo Arcano"] = {
35455,
},
["Arcanum de amparo contra el Fuego"] = {
35456,
},
["Arcanum de amparo contra la Escarcha"] = {
35457,
},
["Arcanum de amparo contra las Sombras"] = {
35458,
},
["Furia de los ancianos Zarrapucha"] = {
35460,
},
["Infusión"] = {
35464,
37238,
37290,
40105,
145120,
147882,
147883,
147884,
193619,
194390,
204879,
235271,
238431,
272104,
315453,
326968,
326983,
329328,
329331,
329334,
329337,
332921,
355992,
358242,
359708,
367963,
368182,
369043,
1298243,
},
["C_C_D"] = {
35465,
},
["Semilla de raíces enredadoras de revitalización visual"] = {
35468,
},
["Enjambre de insectos gigante de revitalización visual"] = {
35471,
},
["Rajar vigorosamente"] = {
35473,
36787,
38846,
},
["Tambores de pánico"] = {
35474,
35538,
},
["Tambores de guerra"] = {
35475,
35540,
183113,
183114,
183115,
183138,
183139,
183144,
183159,
183163,
183526,
183527,
183528,
194352,
194367,
258156,
258159,
263593,
263594,
267023,
267031,
310439,
310463,
320001,
320016,
320022,
1306022,
1306048,
1306064,
},
["Tambores de batalla"] = {
35476,
35543,
1249529,
1270850,
},
["Tambores de velocidad"] = {
35477,
35544,
},
["Tambores de restauración"] = {
35478,
35539,
},
["Ilusión temporal"] = {
35479,
108424,
},
["Daño seguro"] = {
35486,
},
["Semilla de Nube de relámpagos de revitalización visual"] = {
35487,
},
["Armadura para pierna de pellejo de cobra"] = {
35488,
35549,
},
["Armadura para pierna de pellejo grieta"] = {
35489,
35555,
},
["Armadura para pierna cobra abisal"] = {
35490,
35554,
},
["Ira furiosa"] = {
35491,
80218,
101195,
273148,
297126,
307128,
320702,
320703,
408835,
},
["Cadena de relámpagos en zigzag"] = {
35493,
38880,
},
["Armadura para pierna grieta abisal"] = {
35495,
35557,
},
["Chorro de agua"] = {
35499,
35735,
37250,
39207,
40141,
47479,
51965,
58873,
76794,
89909,
110262,
117063,
118032,
118081,
131544,
131548,
131800,
131801,
131803,
135029,
138437,
138438,
150504,
154890,
167190,
176028,
181270,
181361,
195528,
195539,
195541,
205232,
213385,
215666,
215692,
219371,
224556,
226838,
231598,
242159,
242168,
242177,
258744,
264392,
271287,
277604,
304849,
396615,
456723,
1258901,
1260073,
1260637,
1268562,
1271458,
1272287,
1281951,
},
["Aura atenuadora Shalassi"] = {
35500,
},
["Portal de la legión"] = {
35501,
59680,
},
["Legion Teleport Target"] = {
35502,
},
["Researcher Arcane Power"] = {
35504,
},
["¡Energizar!"] = {
35506,
80572,
90978,
213674,
216967,
},
["Sobrecarga de energía"] = {
35508,
1232543,
1235545,
1235816,
},
["Darkstalker Transform Visual 01"] = {
35510,
},
["Deflagración de bomba de maná"] = {
35513,
35957,
35958,
84370,
},
["Estasis de Salaadin"] = {
35514,
},
["Tesla de Salaadin"] = {
35515,
},
["Destruir"] = {
35516,
86308,
147478,
167955,
167956,
176407,
180381,
180382,
181151,
237132,
253286,
253755,
253761,
253763,
302601,
302603,
302605,
302606,
305373,
308651,
314758,
322210,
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
352003,
354091,
356647,
359713,
364778,
366542,
367517,
367518,
414650,
434520,
440352,
440360,
472842,
472850,
1221238,
1245955,
1245982,
1246019,
1246029,
1257169,
1257170,
1262733,
1270242,
1270421,
1289909,
1290767,
1291882,
1303549,
1303553,
},
["Canal etéreo (rojo)"] = {
35518,
},
["Refuerzo para armadura contra las Sombras"] = {
35520,
},
["Refuerzo para armadura contra las llamas"] = {
35521,
},
["Refuerzo para armadura contra Escarcha"] = {
35522,
},
["Refuerzo para armadura contra la Naturaleza"] = {
35523,
},
["Refuerzo para armadura Arcano"] = {
35524,
},
["Leotardos de escamas viles encantados"] = {
35525,
},
["Guantes de escamas viles encantados"] = {
35526,
},
["Botas de escamas viles encantadas"] = {
35527,
},
["Botas de flamaescama"] = {
35528,
},
["Leotardos de flamaescama"] = {
35529,
},
["Bolsa de minero reforzada"] = {
35530,
},
["Cinturón de flamaescama"] = {
35531,
},
["Leotardos de uñagrieta encantados"] = {
35532,
},
["Guantes de uñagrieta encantados"] = {
35533,
},
["Botas de uñagrieta encantadas"] = {
35534,
},
["Pantalones antiexplosión"] = {
35535,
},
["Botas antiexplosión"] = {
35536,
},
["Cinturón antiexplosión"] = {
35537,
},
["Floritura fatal"] = {
35546,
35551,
},
["Ecocontaminación"] = {
35556,
},
["Caperuza de escamas de cobra"] = {
35558,
},
["Guantes de escamas de cobra"] = {
35559,
},
["Caperuza de escamas de viento"] = {
35560,
},
["Caperuza de vida primigenia"] = {
35561,
},
["Guantes del toque viviente"] = {
35562,
},
["Guantes destripaviento"] = {
35563,
},
["Yelmo de dragontina viviente"] = {
35564,
},
["Botas de escamas abisales terráneas"] = {
35567,
},
["Guantes de golpe de viento"] = {
35568,
},
["Yelmo de draco abisal"] = {
35572,
},
["Guantes de draco abisal"] = {
35573,
},
["Coraza de escamas abisales gruesa"] = {
35574,
},
["Coraza de escamas abisales de ébano"] = {
35575,
},
["Cinturón de escamas abisales de ébano"] = {
35576,
},
["Brazales de escamas abisales de ébano"] = {
35577,
},
["Overspark"] = {
35579,
},
["Coraza de golpe abisal"] = {
35580,
},
["Cinturón de golpe abisal"] = {
35582,
},
["Brazales de golpe abisal"] = {
35584,
},
["Camisote de halcón del viento"] = {
35585,
},
["Cinturón de halcón del viento"] = {
35587,
},
["Brazales de halcón del viento"] = {
35588,
},
["Jubón de golpe primigenio"] = {
35589,
},
["Cinturón de golpe primigenio"] = {
35590,
},
["Brazales de golpe primigenio"] = {
35591,
},
["Elementales en masa"] = {
35594,
},
["Poder de la Legión"] = {
35596,
175283,
175685,
},
["Cancelar Poder de la Legión"] = {
35597,
},
["Cólera de Socrethar"] = {
35598,
35600,
174959,
174978,
175018,
175023,
175026,
},
["Cólera de Kaylan"] = {
35614,
},
["Trigger Kill Proc"] = {
35621,
},
["Azotar a terroadicto"] = {
35673,
},
["Demoledor de protectorado"] = {
35679,
},
["Estado de energía azul"] = {
35681,
},
["Sobrecarga de conducto"] = {
35682,
},
["Colocación de perturbador del protectorado"] = {
35683,
},
["Sobrechispa de Salaadin"] = {
35684,
},
["Terapia de electrochoque"] = {
35685,
},
["Electrochoque"] = {
35686,
35920,
62522,
454022,
454025,
},
["Mascota pasivo (DND)"] = {
35695,
35697,
},
["Apertura de la prisión de Tyralius"] = {
35707,
},
["White Banish State"] = {
35709,
65772,
},
["Elekk gris"] = {
35710,
},
["Elekk morado"] = {
35711,
},
["Gran elekk verde"] = {
35712,
},
["Gran elekk azul"] = {
35713,
},
["Gran elekk morado"] = {
35714,
},
["Pet Book Graphic"] = {
35720,
},
["Lanzar antorcha"] = {
35724,
42333,
43109,
45276,
45819,
47282,
65048,
67063,
69228,
70151,
72940,
76041,
78574,
79778,
83860,
85600,
95958,
102538,
104506,
114803,
115833,
135312,
142227,
142229,
142251,
151369,
151370,
152353,
152355,
152356,
154626,
155422,
155532,
158225,
167016,
209036,
214114,
214115,
219843,
224735,
224736,
224737,
254058,
257058,
259507,
264890,
265883,
268665,
273646,
273860,
279702,
282532,
283397,
291606,
294481,
296005,
296006,
296007,
296071,
320628,
331621,
339045,
356343,
382747,
393005,
394160,
394162,
430764,
443565,
474393,
1220556,
1227633,
1239721,
},
["Apertura de Cámara de Estasis de El Etereum"] = {
35725,
41267,
},
["Declive arácnido"] = {
35728,
},
["Soltar perturbador de fase"] = {
35734,
},
["Gran Alaseda"] = {
35736,
},
["Detonar cañón vil"] = {
35738,
},
["Cerrar puerta de Legión Ardiente"] = {
35739,
},
["Socrethar Portal Effect"] = {
35741,
},
["Socrethar Return Portal Effect"] = {
35742,
},
["Portal Socrethar"] = {
35743,
35744,
},
["Piedra de Socrethar"] = {
35745,
},
["Desmenuzar tierra"] = {
35750,
140222,
140223,
},
["Hender Fuego"] = {
35751,
},
["Tomar diagnóstico de generador del Ecodomo"] = {
35755,
},
["Legion Crystal Teleport Channel"] = {
35756,
},
["Ultris Destroyed"] = {
35757,
},
["Choque de fuego vil"] = {
35759,
39006,
},
["Ultris Explosion"] = {
35761,
35763,
},
["Prueba de visión de invocación"] = {
35766,
},
["Felfire Line Up"] = {
35770,
},
["Marcar a talbuk subyugado"] = {
35771,
},
["Modulador de campo de energía"] = {
35772,
},
["Elemental de tierra"] = {
35773,
},
["Visión de intoxicación Machacasangre"] = {
35777,
},
["Fuerza de cristal de sangre"] = {
35778,
},
["Invocar perturbador de fase"] = {
35780,
},
["Huevo de arakkoa"] = {
35784,
},
["Perjuicio de huevo de arakkoa"] = {
35788,
},
["Anillo de llamas"] = {
35831,
144567,
144619,
},
["Penetración de hechizos mejorada 39"] = {
35834,
},
["Penetración de hechizos mejorada 51"] = {
35837,
},
["Draenei Spirit Visual"] = {
35841,
},
["Tempestad Arcana"] = {
35843,
35845,
49365,
49366,
302769,
302774,
304471,
},
["Llama fría"] = {
35848,
69138,
69140,
69145,
69146,
69147,
71580,
72701,
72702,
72703,
72704,
72705,
102465,
102466,
},
["Draenei Spirit Visual 2"] = {
35850,
},
["Bola de fuego en cadena"] = {
35853,
96693,
},
["Vapor abisal"] = {
35858,
35859,
35879,
},
["Invocar vapor abisal"] = {
35865,
},
["Rompedor de hechizos"] = {
35871,
36073,
47780,
47781,
194834,
255726,
469895,
1235023,
},
["Marca de los Furia del Sol"] = {
35877,
35878,
},
["Invocar picoazur"] = {
35882,
},
["Fogonazo vil"] = {
35895,
36040,
39139,
39429,
202277,
202278,
220945,
238677,
240349,
240350,
253606,
423465,
423466,
},
["Polilla azul"] = {
35907,
},
["Sigilo vudú"] = {
35908,
},
["Polilla roja"] = {
35909,
},
["Polilla amarilla"] = {
35910,
},
["Polilla blanca"] = {
35911,
},
["Bola de fuego vil"] = {
35913,
36247,
37945,
38269,
38312,
39054,
39058,
40633,
44844,
45025,
46101,
66532,
150652,
178680,
187096,
187221,
188053,
190717,
190738,
193227,
202295,
207451,
215852,
220926,
222196,
235726,
237746,
238984,
239500,
242029,
242385,
242990,
252606,
252614,
253609,
257802,
374743,
423413,
},
["Enfoque astral"] = {
35914,
},
["Armadura de arrabio"] = {
35915,
35916,
79848,
79849,
98255,
183112,
196145,
196147,
},
["Intelecto ígneo"] = {
35917,
},
["Haz soldador"] = {
35919,
52778,
59166,
61998,
413819,
},
["Bengala de energía"] = {
35922,
41266,
},
["Water Bubble Head"] = {
35923,
},
["Flujo de energía"] = {
35924,
35925,
74041,
74045,
82382,
90735,
401357,
401359,
1262719,
1262720,
},
["Pet Book Aura"] = {
35926,
},
["Prisión de agua"] = {
35928,
273218,
},
["Reconstrucción Arcana"] = {
35930,
},
["Flecha de inmolación"] = {
35932,
37154,
37847,
38943,
40872,
82064,
279135,
},
["Escapar de prisión de agua"] = {
35933,
},
["Introducir código final"] = {
35936,
},
["Machaque de las Sombras"] = {
35953,
76590,
85854,
158694,
177952,
288694,
295214,
295215,
296142,
296155,
310780,
422414,
432675,
432743,
446419,
474511,
1251645,
1260200,
},
["Inmolación vil"] = {
35959,
36051,
37628,
39670,
60745,
84469,
105006,
109907,
124470,
150785,
150786,
163808,
169156,
169849,
180330,
180355,
180356,
185306,
193256,
193257,
193259,
201832,
203611,
218765,
222588,
241864,
270480,
414624,
},
["Multihaz de oro de Filospada"] = {
35960,
},
["Multihaz de oro de Filospada (02)"] = {
35961,
},
["Multihaz de oro de Filospada (03)"] = {
35962,
},
["Cortar alas mejorado"] = {
35963,
47168,
},
["Aspecto - efecto de humo"] = {
35994,
},
["Canal Gul'dan"] = {
35996,
},
["Set Rails Flag"] = {
35998,
},
["Carga de distorsión"] = {
35999,
37417,
},
["Haz morado de Filospada (02)"] = {
36000,
},
["Revancha de los caídos"] = {
36003,
},
["Salpicadura de agua"] = {
36005,
67403,
118034,
169858,
213828,
},
["Aura de fuego vil"] = {
36006,
},
["Nacimiento de espíritu de la tierra iracundo"] = {
36015,
},
["Tormenta del Portal Oscuro"] = {
36018,
},
["Maldición de la Mano Destrozada"] = {
36020,
},
["Alma de tierra capturada"] = {
36025,
},
["Prole de dracohalcón dorado"] = {
36027,
},
["Prole de dracohalcón roja"] = {
36028,
},
["Prole de dracohalcón plateado"] = {
36029,
},
["Rama de Rina"] = {
36030,
},
["Prole de dracohalcón azul"] = {
36031,
},
["Carga Arcana"] = {
36032,
67915,
67921,
145433,
163336,
167271,
190427,
192007,
195302,
214268,
231208,
231209,
231513,
262905,
262906,
291329,
297909,
297910,
299968,
371917,
1249851,
1254138,
},
["Luciérnaga"] = {
36034,
},
["Criba elemental"] = {
36035,
},
["Visión de Nube de relámpagos de la rama de Rina"] = {
36037,
},
["Cargar apuntar"] = {
36038,
},
["Cuorevaja"] = {
36041,
88590,
},
["Stationary Infernal Ball"] = {
36055,
},
["Living Grove Defender Lifespan"] = {
36061,
},
["Profesor Dabiri habla"] = {
36064,
},
["Misión de explosión de cañones viles"] = {
36066,
},
["Poder del Rey del Sol"] = {
36070,
},
["Leotardos de tormenta negra"] = {
36074,
},
["Leotardos de plumas salvajes"] = {
36075,
},
["Leotardos de golpe del dragón"] = {
36076,
},
["Coraza de tormenta primigenia"] = {
36077,
},
["Coraza de cristal viviente"] = {
36078,
},
["Coraza de golpe del dragón dorada"] = {
36079,
},
["Kael Gaining Power"] = {
36091,
},
["Kael explota"] = {
36092,
36354,
36373,
36375,
36376,
},
["Golpe de fantasma"] = {
36093,
36094,
239693,
},
["Proc de arma ígnea"] = {
36101,
36635,
50264,
59609,
},
["Arma caliente"] = {
36102,
43928,
50265,
59610,
135236,
},
["Smithery Check"] = {
36103,
},
["Torrente de llamas"] = {
36104,
151887,
151889,
151890,
151892,
184880,
469918,
469919,
469920,
469921,
},
["Invocar defensor de La Arboleda Viviente salvaje"] = {
36105,
},
["Llamar a Tótem de espíritus"] = {
36107,
},
["Earthen Soul Captured Credit"] = {
36108,
},
["Invocar espada bailarina"] = {
36110,
183179,
},
["Rompemundos"] = {
36111,
38006,
177187,
223659,
223660,
223666,
338044,
370512,
},
["Aspecto: alma terránea"] = {
36113,
},
["Aspecto: alma ígnea"] = {
36114,
},
["Alma ígnea capturada"] = {
36115,
},
["Crédito por alma ígnea capturada"] = {
36117,
},
["Leotardos terraforjados"] = {
36122,
},
["Leotardos ventoforjados"] = {
36124,
},
["Hoja terraforjada ligera"] = {
36125,
},
["Hacha cieloforjada ligera"] = {
36126,
},
["Martillo ascuaforjado ligero"] = {
36128,
},
["Coraza terraforjada pesada"] = {
36129,
},
["Camisote Tronaforjado"] = {
36130,
},
["Estoque ventoforjado"] = {
36131,
},
["Mandoble de forja de piedra"] = {
36133,
},
["Hacha Tronaforjado"] = {
36134,
},
["Gran hacha cieloforjada"] = {
36135,
},
["Martillo de guerra lavaforjado"] = {
36136,
},
["Gran martillo terraforjado"] = {
36137,
},
["Aturdimiento con martillo"] = {
36138,
},
["Nexo de almas"] = {
36141,
36153,
180491,
236449,
236454,
236455,
236459,
236464,
236465,
245611,
245612,
306026,
314102,
319770,
1252776,
1252777,
1252787,
1287685,
1287687,
1304032,
1304034,
1307130,
},
["Cadenas de Naberius"] = {
36145,
36146,
},
["Aspecto: aura de vapor"] = {
36151,
},
["Aspecto: alma acuosa"] = {
36169,
},
["Water Soul Captured"] = {
36170,
},
["Water Soul Captured Credit"] = {
36171,
},
["Don de la Oradora del Sino"] = {
36173,
39009,
193164,
193176,
},
["Maldición de la Oradora del Sino"] = {
36174,
39011,
},
["Muñeco"] = {
36177,
49375,
49551,
75045,
77317,
88529,
100269,
120098,
122412,
130525,
133766,
157369,
157370,
157371,
157372,
157373,
157394,
157395,
157396,
157397,
157547,
157568,
157571,
157573,
157993,
157995,
157998,
159690,
159727,
159729,
159730,
159731,
159955,
161418,
162390,
162433,
166409,
167139,
167150,
168219,
169874,
181002,
181003,
181014,
181039,
182857,
186069,
187685,
187691,
187975,
188075,
188469,
189151,
189171,
191697,
192169,
193467,
195657,
196960,
197411,
202849,
205173,
205614,
205667,
205668,
205669,
205670,
205671,
205672,
205711,
205715,
205716,
205982,
207034,
210618,
226924,
226925,
226926,
226928,
227962,
228628,
230206,
236317,
240953,
244411,
244452,
244459,
244492,
244537,
247984,
251474,
252002,
257958,
258795,
259304,
279331,
279334,
279338,
279339,
279343,
279344,
279345,
279346,
279348,
279350,
279351,
279352,
279354,
279355,
279356,
279357,
279417,
279418,
279419,
279420,
279421,
279422,
279424,
279425,
279428,
279429,
279431,
279432,
285509,
288264,
289824,
289825,
289826,
289827,
289828,
289829,
289830,
289831,
289832,
289833,
289835,
289837,
289838,
289839,
289840,
289841,
290192,
290193,
290854,
296338,
296677,
298505,
300167,
306283,
314065,
314184,
319117,
320000,
320598,
342516,
344899,
345732,
346731,
359260,
365628,
368526,
415057,
467422,
474364,
1219647,
1219650,
1220598,
1220612,
1220613,
1222029,
1243085,
1243459,
1289924,
1299200,
},
["Aspecto: ciclón azul"] = {
36178,
},
["Alma de aire capturada"] = {
36181,
},
["Crédito de alma Aery capturada"] = {
36182,
},
["Kael Stunned"] = {
36185,
},
["Máximo poder de Kael"] = {
36187,
},
["Saw Visual"] = {
36193,
76770,
},
["Sierra"] = {
36194,
258946,
},
["Haz abisal puro"] = {
36196,
36197,
36198,
36201,
36290,
36291,
},
["Sierra de fatalidad"] = {
36199,
36200,
36203,
},
["Summon Bonechewer Quest Credit Marker"] = {
36204,
},
["Zarpa flageladora"] = {
36205,
36996,
56705,
60689,
60776,
297728,
314325,
314866,
316830,
316831,
444377,
445819,
1227499,
},
["Llamada a los espíritus"] = {
36206,
398441,
},
["Robar arma"] = {
36207,
36208,
80383,
117488,
140317,
140318,
},
["Equipar arma"] = {
36209,
},
["Barrita de almeja"] = {
36210,
},
["Time Slip"] = {
36212,
},
["Inquina de la Tierra"] = {
36213,
},
["Haz de contención"] = {
36220,
134564,
374020,
},
["Nova de caos"] = {
36225,
36255,
37997,
179057,
183192,
183517,
183521,
185777,
190246,
195440,
199828,
222826,
292224,
344867,
},
["Invocar diablillo vil"] = {
36226,
112866,
173505,
180278,
251206,
},
["Hoja de sierra de cadena"] = {
36228,
},
["Golpe de aire"] = {
36237,
},
["Disparo de cañón vil"] = {
36238,
36242,
39211,
40672,
},
["Marca de golpe de aire"] = {
36239,
},
["Derrumbamiento"] = {
36240,
74985,
74986,
74987,
74990,
81309,
87831,
87841,
87842,
87843,
96935,
97380,
115441,
126531,
126551,
126557,
126567,
127619,
135058,
135059,
135060,
166223,
173191,
173192,
173195,
173196,
175297,
197601,
197602,
197606,
197992,
200700,
200721,
200722,
200724,
202004,
204067,
204068,
208279,
208280,
208281,
214396,
214397,
234144,
234148,
234150,
234246,
258629,
263223,
263228,
264855,
264857,
264858,
277519,
277526,
294995,
294999,
295006,
297266,
297283,
297290,
297293,
314474,
314476,
314481,
355689,
358385,
363800,
386329,
386333,
386335,
398339,
398344,
398345,
398346,
398349,
398350,
398351,
398352,
398353,
398354,
398355,
398356,
398357,
398358,
398359,
398360,
398361,
398362,
398363,
400301,
400839,
401193,
405347,
409000,
409001,
409005,
409009,
414253,
414255,
414257,
414828,
422270,
422271,
422274,
422275,
423081,
423149,
452094,
452098,
452103,
452104,
452105,
452270,
452272,
452274,
452289,
454731,
454746,
454756,
454770,
454772,
463064,
463065,
463066,
463069,
464718,
464719,
1237221,
1301574,
1301575,
1301576,
1301983,
},
["Seducción loca"] = {
36241,
},
["Shoot Tech Gun"] = {
36246,
},
["Robar armadura"] = {
36250,
294301,
301067,
301069,
472906,
1219443,
},
["Golpe de martillo"] = {
36251,
37179,
},
["Llamas de forja vil"] = {
36252,
},
["Llamas químicas"] = {
36253,
},
["Abrazo de El Vacío Abisal"] = {
36256,
},
["Baluarte de los antiguos reyes"] = {
36257,
},
["Furia abrasadora"] = {
36258,
},
["Verdugo corazón de león"] = {
36259,
},
["Filo despiadado de los planos"] = {
36260,
},
["Luna de sangre"] = {
36261,
},
["Golpe del dragón"] = {
36262,
54593,
54594,
106823,
128409,
270872,
398253,
1306761,
1306763,
},
["Heraldo de la tormenta"] = {
36263,
153401,
265282,
},
["Locamente seducido"] = {
36274,
},
["Maldición de vulnerabilidad"] = {
36276,
283431,
},
["Proteico subdual"] = {
36288,
40449,
},
["Escanear"] = {
36296,
290665,
290666,
290673,
},
["Reverberación"] = {
36297,
335598,
341264,
394332,
414242,
},
["Metamorfosis"] = {
36298,
37673,
37768,
37905,
131451,
138033,
138555,
162264,
173685,
181968,
184895,
187827,
189743,
191427,
191428,
192504,
193435,
193502,
193803,
194611,
195449,
196787,
200166,
201453,
202740,
223903,
224282,
225191,
225193,
225195,
225205,
225323,
225852,
225853,
226681,
247121,
260416,
268257,
268353,
320103,
320104,
320645,
321067,
321068,
321259,
321260,
321315,
321316,
321671,
321672,
333390,
333391,
335878,
343774,
343775,
343776,
343777,
343783,
343784,
474670,
1217888,
1227107,
1227109,
1227166,
1227167,
1227176,
1227469,
1227808,
1227870,
1228381,
1231430,
1231453,
1231455,
1231501,
1232552,
1232555,
1232557,
1232558,
1232568,
1232569,
1233004,
1233005,
1233006,
},
["Crecimiento"] = {
36300,
40318,
41953,
128171,
169518,
169520,
169521,
169563,
169568,
169572,
169576,
310739,
373300,
373343,
374015,
398963,
411279,
417251,
1225216,
},
["On Fire"] = {
36301,
89640,
186326,
},
["Summon Honor Hold Gryphon Brigadier South"] = {
36302,
},
["Transformación de infernal"] = {
36304,
},
["Rayo de escáner"] = {
36307,
},
["Pedir escaneado"] = {
36308,
},
["Polvo de disminución de Rina"] = {
36310,
},
["Efecto de escanear suelo"] = {
36311,
},
["Descarga de relámpagos bumerán"] = {
36312,
},
["La presencia del vidente"] = {
36314,
},
["Cinturón de detonación"] = {
36315,
},
["Cinturón del largo camino"] = {
36316,
},
["Botas de detonación"] = {
36317,
},
["Botas del largo camino"] = {
36318,
},
["They Must Burn Bomb Drop (DND)"] = {
36325,
},
["Disparar flecha de Deflagración Arcana"] = {
36327,
},
["Olvidar"] = {
36328,
36433,
36434,
36435,
36436,
36438,
36439,
36441,
},
["Cyrukh Fire Kit"] = {
36329,
},
["Infundir alma infernal"] = {
36330,
},
["Anestesia"] = {
36333,
},
["Lanzar supercohete"] = {
36342,
36628,
},
["They Must Burn Bomb Trigger"] = {
36343,
},
["They Must Burn Bomb Aura"] = {
36344,
},
["Rayo de muerte"] = {
36345,
39196,
63884,
63891,
172101,
},
["Rayo de crecimiento"] = {
36346,
},
["Cinturón de poder natural"] = {
36349,
},
["They Must Burn Bomb Aura (self)"] = {
36350,
},
["Cinturón de sombra profunda"] = {
36351,
},
["Cinturón del águila negra"] = {
36352,
},
["Cinturón de monzón"] = {
36353,
},
["Botas de gracia natural"] = {
36355,
},
["Botas de oscuridad absoluta"] = {
36357,
},
["Botas del halcón carmesí"] = {
36358,
},
["Botas de huracán"] = {
36359,
},
["Falange"] = {
36372,
135764,
287353,
1269311,
1269312,
1269313,
1270116,
1278009,
1292071,
},
["Invocar bengala de humo"] = {
36374,
},
["Spirit Walker Channel"] = {
36378,
},
["Skartax Self Aura I"] = {
36382,
},
["Skartax Purple Beam"] = {
36384,
},
["Cinturón del guardián"] = {
36389,
},
["Cinturón de batalla rojo"] = {
36390,
},
["Botas del protector"] = {
36391,
},
["Botas de caos rojas"] = {
36392,
},
["Visión de invocación de La Forja Muerta"] = {
36393,
},
["Latigazo de lengua"] = {
36398,
36399,
42002,
115778,
220947,
250351,
260614,
275563,
287798,
287874,
360432,
371444,
387245,
433514,
1257845,
1295092,
},
["Huevo de devastador hambriento robado"] = {
36401,
36408,
36418,
},
["Fuego vil en cadena"] = {
36404,
37089,
},
["Aliento doble"] = {
36406,
38361,
38369,
41437,
41438,
144965,
272156,
},
["Cañón activado"] = {
36410,
},
["Invocar puntas abisales"] = {
36412,
},
["Disparos mortales"] = {
36413,
},
["Ráfagas enfocadas"] = {
36414,
36448,
36475,
38985,
38986,
38987,
220951,
220953,
220954,
},
["Mirada Arcana"] = {
36415,
38989,
182894,
220948,
},
["Mirada de las Sombras"] = {
36416,
38990,
104347,
109391,
206983,
220949,
1216093,
},
["Mirada ígnea"] = {
36417,
38988,
220950,
},
["Test Channel"] = {
36431,
359649,
},
["Invisibilidad ebria (rosa)"] = {
36440,
},
["Invertir infusión"] = {
36442,
},
["Agua Conquista del Invierno"] = {
36444,
},
["Haz de control mental de arakkoa de Filospada"] = {
36452,
},
["Temblor de cámara - Magtheridon"] = {
36455,
},
["Fake Swing at Target"] = {
36456,
36802,
36803,
61480,
},
["Ráfaga aleatoria"] = {
36457,
36458,
},
["Transportador ultra-desconsolidador"] = {
36460,
},
["Purificar elemental"] = {
36461,
},
["Tubérculo de Sombraluna"] = {
36462,
},
["Falla inestable"] = {
36463,
245250,
245253,
245257,
267071,
357260,
367655,
367656,
367657,
},
["The Den Mother's Mark"] = {
36464,
},
["División envolvente"] = {
36465,
},
["Invocar prole de devastador"] = {
36467,
},
["Invocar ser de carne parasitario"] = {
36468,
},
["Paliza rápida"] = {
36471,
},
["Consumir Sombras"] = {
36472,
49739,
165601,
165604,
205621,
232975,
267015,
},
["Profanación"] = {
36473,
67778,
67779,
67781,
67782,
67804,
93687,
93688,
93690,
93691,
117399,
117423,
117463,
117464,
117619,
183968,
183969,
184023,
184753,
184867,
187937,
188113,
188123,
188614,
188949,
188950,
189890,
190037,
191068,
196178,
196180,
196181,
219911,
341891,
341892,
341893,
341894,
361404,
365683,
418265,
418266,
},
["Gripe despellejadora"] = {
36474,
},
["Sanación de sangre"] = {
36476,
37487,
},
["Invocar bestia de maná"] = {
36477,
},
["Perturbación mágica"] = {
36478,
308955,
},
["Infusión de velocidad"] = {
36479,
308965,
},
["Campo de protección mental"] = {
36480,
},
["Barrera Arcana"] = {
36481,
163518,
189597,
194124,
194423,
194453,
194538,
194539,
205757,
205758,
205759,
205761,
207199,
210533,
210868,
221553,
224790,
245703,
246674,
262799,
263408,
263506,
264848,
264849,
271181,
271187,
298205,
301404,
301407,
301416,
302611,
308948,
352976,
367784,
378019,
382143,
384046,
385965,
405929,
427479,
427480,
462881,
463905,
1231726,
1243656,
1249667,
1250927,
1258558,
1262564,
},
["Perturbación de armadura"] = {
36482,
308972,
},
["Protección infernal"] = {
36483,
36488,
308968,
},
["Guja"] = {
36500,
36507,
66289,
66900,
70738,
77749,
81253,
84874,
192028,
192092,
192108,
193565,
214163,
216769,
216773,
225944,
288963,
289495,
},
["Encantar escudo"] = {
36503,
},
["Carga de energía"] = {
36506,
},
["Oleada de energía"] = {
36508,
36534,
40465,
41264,
41265,
54559,
54560,
54671,
54672,
179116,
204766,
384686,
384687,
396671,
1237725,
1246457,
},
["Armas encantadas"] = {
36510,
39489,
},
["Energía"] = {
36514,
185188,
281956,
1249561,
1263873,
1263875,
1269657,
1285714,
1287446,
},
["Tocado por las Sombras"] = {
36515,
244055,
264679,
264680,
284556,
453619,
},
["Succión de poder"] = {
36516,
51804,
264130,
334581,
1234441,
1234521,
1234522,
},
["Oleada de sombras"] = {
36517,
36518,
},
["Ráfaga tóxica"] = {
36519,
316832,
316833,
373171,
373189,
406351,
467716,
467719,
467724,
1245413,
1278243,
1298590,
1298592,
1298595,
},
["Prophet Cavrylin Channel"] = {
36520,
},
["Infernal Shadowform + Freeze"] = {
36522,
},
["Collar luminoso"] = {
36523,
},
["Anillo de jade pesado"] = {
36524,
},
["Anillo rojo de destrucción"] = {
36525,
},
["Anillo de diamante de enfoque"] = {
36526,
},
["Estandarte del clan Aguja del Filo"] = {
36532,
},
["Flujo de gravedad"] = {
36533,
114035,
114038,
114047,
114059,
1245871,
},
["Greater Invis (For Fragments of Memory)"] = {
36535,
},
["Grom'tor Assault 01"] = {
36538,
},
["Grom'tor Assault 02"] = {
36539,
},
["Grom'tor Assault 03"] = {
36540,
},
["Maldición de sombras ardientes"] = {
36541,
36543,
40740,
},
["Stars Over Head"] = {
36542,
},
["Dispel Shadowmoon Infernal Invis"] = {
36544,
},
["Flotar ahogado"] = {
36545,
36550,
54440,
},
["Sangre de agujero borboteante"] = {
36546,
},
["Apertura del cofre Coliskar"] = {
36548,
},
["Summon Cauldron Stuff"] = {
36549,
},
["Invocar escarabajos de la caldera"] = {
36552,
},
["PetWait"] = {
36553,
},
["Paso de las Sombras"] = {
36554,
36563,
41176,
45273,
46463,
55965,
55966,
63790,
63793,
66178,
69087,
70431,
72326,
77548,
78638,
79864,
80576,
83598,
90956,
96683,
97668,
97694,
100391,
100546,
112902,
112904,
116593,
116594,
128252,
128681,
128766,
128910,
132647,
132649,
132987,
134921,
137602,
143048,
143050,
143262,
143267,
143285,
144110,
145425,
145426,
165687,
165768,
167422,
174824,
177604,
178056,
179794,
179798,
182604,
188181,
188185,
189677,
193549,
197823,
197867,
201492,
203416,
203419,
203982,
204343,
204635,
204642,
205094,
205095,
209237,
209309,
214992,
225225,
225230,
235980,
237845,
242486,
245002,
252784,
254993,
270312,
270528,
275368,
277298,
277900,
281912,
295677,
296264,
301786,
301867,
305334,
310829,
322797,
329913,
373185,
377996,
381872,
385043,
394932,
394935,
401360,
412839,
412840,
412841,
412842,
412843,
412845,
413049,
413051,
450564,
450566,
459515,
466254,
1217696,
1231106,
1250765,
1255223,
1258490,
1259726,
1278026,
1297361,
},
["Invocar escarabajos malditos"] = {
36555,
},
["Cursed Scarab Periodic"] = {
36556,
},
["Prisión de Ar'tor"] = {
36558,
},
["Cursed Scarab Despawn Timer"] = {
36559,
},
["Cursed Scarab Despawn Periodic"] = {
36561,
},
["Combinación de cristales"] = {
36565,
},
["Lamento de los Altonato: hechizo de Sylvanas"] = {
36568,
},
["Arrastrar cuerpo"] = {
36570,
170638,
},
["Soltar cuerpo"] = {
36571,
317302,
317303,
339359,
1279213,
},
["Visión guía"] = {
36573,
36587,
},
["Error de fase"] = {
36574,
},
["T'chali the Head Freeze State"] = {
36575,
},
["Piel de esquisto"] = {
36576,
396578,
},
["Tormenta de distorsión"] = {
36577,
36580,
},
["Fortuna del tonto"] = {
36578,
},
["Puño cargado"] = {
36582,
36583,
254206,
},
["Polvo alabrillante"] = {
36592,
37175,
},
["Ráfaga de cadáver"] = {
36593,
},
["Arma flameante"] = {
36601,
38804,
},
["Invocar crecimiento espinoso"] = {
36602,
36603,
},
["Crecimiento por los flancos"] = {
36604,
43553,
},
["Carga poderosa"] = {
36606,
37777,
165425,
450961,
455596,
},
["Disparo Arcano cargado"] = {
36608,
38808,
},
["Mordisco dentado"] = {
36612,
204967,
377732,
},
["Aspecto del cazador de espíritus"] = {
36613,
},
["Espíritu cazador"] = {
36620,
},
["Incubación"] = {
36622,
1307407,
1307412,
},
["Zas"] = {
36624,
141139,
},
["Resistencias"] = {
36630,
37637,
},
["Aliento abisal"] = {
36631,
37634,
37672,
37734,
38467,
38468,
38523,
38524,
404456,
404458,
404474,
404499,
410243,
},
["Despierto"] = {
36632,
52875,
65257,
133757,
136702,
168482,
253434,
256049,
353740,
360283,
375476,
392453,
},
["Aparición"] = {
36633,
36634,
1218225,
},
["Doomwalker Temple Attack Visual"] = {
36636,
},
["Escudo Arcano"] = {
36640,
53813,
87251,
109912,
230941,
246001,
249132,
268048,
304788,
352555,
377317,
390625,
1231051,
1231191,
1264674,
1264675,
1270913,
1270914,
},
["Desterrado de Ciudad Shattrath"] = {
36642,
36671,
},
["Shattrath Banish Teleport"] = {
36643,
},
["Ojo invidente"] = {
36644,
219494,
254568,
},
["Toque invidente"] = {
36646,
38815,
},
["Sightless Eye Visual"] = {
36649,
},
["Phase Slip Vulnerability"] = {
36650,
},
["Silbato de tubérculos"] = {
36652,
},
["Aliento vil"] = {
36654,
38813,
44865,
84426,
84466,
160521,
163973,
163974,
164753,
164754,
172588,
172704,
172732,
183720,
187664,
193865,
193868,
197750,
217946,
220490,
229622,
229623,
238616,
238617,
242024,
242025,
247731,
248556,
248639,
248641,
289025,
289026,
395653,
1246182,
1246185,
1246190,
},
["Cuenta de muerte"] = {
36657,
36660,
38818,
38820,
},
["Picadura de cola"] = {
36659,
1227902,
},
["Ogro confuso"] = {
36661,
},
["Explosión de muerte"] = {
36662,
38819,
40736,
92490,
183547,
183556,
296839,
344936,
398206,
1233014,
},
["Tentáculo cuchilla"] = {
36664,
38816,
},
["Toga de llama abisal"] = {
36665,
},
["Cinturón de llama abisal"] = {
36667,
},
["Botas de llama abisal"] = {
36668,
},
["Leotardos sangrevida"] = {
36669,
},
["Cinturón de sangrevida"] = {
36670,
},
["Brazales de sangrevida"] = {
36672,
},
["Aliento de caos"] = {
36677,
296910,
296911,
296912,
299257,
299259,
},
["Invocar espíritu maldito"] = {
36683,
213189,
},
["Paño de las Sombras"] = {
36686,
},
["Haz de control mental de arakkoa de Filospada 02"] = {
36692,
},
["Activador de invocar alma"] = {
36701,
},
["Caballo de guerra ígneo"] = {
36702,
},
["Fuego lunar visual"] = {
36704,
},
["Kael Fase dos"] = {
36709,
},
["Descarga de energía"] = {
36716,
36717,
38828,
38829,
44342,
227457,
254192,
254195,
254198,
254199,
410083,
},
["Fénix"] = {
36723,
44194,
},
["Spirit Particles (red)"] = {
36725,
},
["Floating Skull (DND)"] = {
36727,
},
["Campo de negatrones"] = {
36728,
36729,
38833,
38834,
},
["Golpe de llamas"] = {
36730,
36731,
36735,
44190,
44191,
44192,
46162,
46163,
66190,
71233,
92211,
92212,
92214,
92215,
271467,
271770,
377380,
377390,
456838,
1293441,
1293442,
1293443,
1293444,
},
["Test Whelp Net"] = {
36734,
},
["Desaparición de cazador de espíritus"] = {
36739,
},
["Salva de descarga de relámpagos"] = {
36740,
38839,
52411,
},
["Salva de descarga Sagrada"] = {
36743,
38838,
},
["Entereza de las Sombras"] = {
36746,
},
["Aparición de humo (druida)"] = {
36747,
1280888,
},
["Smoke Spawn-out"] = {
36748,
},
["Robo de alma"] = {
36778,
36782,
152962,
156755,
231146,
231156,
231159,
231160,
231162,
231164,
231181,
231194,
237631,
},
["Void Conduit Target"] = {
36780,
},
["Desaparición del cazador de espíritus"] = {
36781,
},
["Aura entrópica"] = {
36784,
},
["Cargar cañón - (plataforma)"] = {
36785,
},
["Alma helada"] = {
36786,
38843,
},
["Disminuir alma"] = {
36788,
36789,
36791,
38847,
38848,
56035,
},
["Cargar cañón estado 2"] = {
36790,
},
["Cargar cañón estado 3"] = {
36792,
},
["Canal de cañón(DND)"] = {
36795,
},
["Mordedura acídula"] = {
36796,
64638,
214388,
},
["Cargar cañón estado 4"] = {
36800,
},
["Cargar cañón - (puerto)"] = {
36801,
},
["Choque eléctrico"] = {
36804,
53043,
59168,
64918,
64971,
102274,
102330,
128100,
131642,
136712,
136713,
136743,
136744,
136914,
141404,
157542,
160187,
223067,
240169,
244554,
273296,
275528,
305602,
305603,
368434,
414010,
414041,
425512,
430234,
430445,
440406,
450902,
450973,
460608,
460609,
1246206,
},
["Cañón - estado de flotación"] = {
36806,
},
["Enfermedad abrumadora"] = {
36809,
},
["Putrefacción en descomposición"] = {
36810,
},
["Activador de conejo de puerto de cañón Punto 1"] = {
36811,
},
["Invocar campo de negatrones"] = {
36813,
},
["Barrera de choque"] = {
36815,
36822,
46165,
337824,
337825,
},
["Escudo de agua de canal"] = {
36817,
38105,
38106,
},
["Overwhelming Odor"] = {
36823,
36824,
},
["Invocar elemental de agua corrupto"] = {
36826,
},
["Lluvia del infierno"] = {
36829,
38917,
},
["Vindicador vengativo"] = {
36830,
},
["Maldición de los Elementos"] = {
36831,
44332,
79956,
},
["Perturbación Arcana"] = {
36834,
49590,
398983,
398984,
},
["Armadura agonizante"] = {
36836,
},
["Golpe esclavizador"] = {
36838,
38894,
50799,
},
["Veneno incapacitador"] = {
36839,
},
["Maldición de horrores"] = {
36844,
},
["Invocar horror de las Sombras"] = {
36845,
},
["Bomba de maná"] = {
36846,
40940,
244980,
384921,
386181,
386202,
395547,
457521,
463179,
},
["Reflejo exacto"] = {
36847,
36848,
40943,
40944,
55342,
60352,
69936,
69939,
69940,
69941,
74264,
74314,
99063,
109110,
109123,
118216,
118217,
118218,
127877,
127878,
127879,
153493,
159248,
159249,
159252,
159258,
160389,
160390,
164228,
166894,
166895,
166897,
166899,
166901,
166968,
174266,
174267,
174268,
175820,
175851,
183624,
188591,
207169,
207173,
227010,
244309,
244335,
244336,
244337,
244403,
244405,
244406,
244407,
252206,
252212,
252217,
253506,
253508,
260825,
282450,
282451,
282454,
282475,
317120,
321677,
321685,
321686,
321695,
321701,
325393,
328347,
344921,
367422,
367424,
367426,
367659,
384809,
389886,
391033,
396873,
405406,
1259905,
1264098,
1293692,
1293708,
1293709,
1293710,
},
["Seal Sphere"] = {
36849,
},
["Desafío con la espada de Bethod"] = {
36851,
},
["Canal"] = {
36852,
36854,
36856,
36857,
36858,
},
["Desgarro mental"] = {
36859,
36924,
36929,
39017,
39021,
187706,
234401,
268896,
1213273,
},
["Cargar cañón - (auto)"] = {
36860,
},
["Cargar cañón - invocar disparador"] = {
36861,
},
["Castigar"] = {
36863,
38851,
259973,
275334,
275335,
277208,
309776,
},
["Criatura: Invocar etéreo de evento"] = {
36867,
},
["Shoot Def Gun Tech"] = {
36871,
},
["Aturdir para siempre"] = {
36877,
},
["Restos de huesos - haz blanco"] = {
36878,
},
["Crear diamante de maná"] = {
36883,
},
["Evento - Cadena de relámpagos (muerteinstan)"] = {
36884,
},
["Invocar espíritu maléfico Machacasangre"] = {
36885,
},
["Furia llena de maldad"] = {
36886,
},
["Rugido ensordecedor"] = {
36887,
38850,
42398,
49721,
55663,
57495,
58992,
59010,
64189,
174476,
174477,
177756,
178114,
187094,
187095,
209748,
219022,
224703,
270995,
346630,
375446,
400055,
412700,
436676,
436678,
436679,
1256047,
1260752,
1262559,
1275812,
},
["Fantasma arakkoa enfadado"] = {
36888,
},
["Transportador del Área 52"] = {
36890,
},
["Cadena de relámpagos 02"] = {
36896,
},
["División de alma: mal"] = {
36900,
},
["División de alma: bien"] = {
36901,
},
["Cría negra Culto Vermis"] = {
36903,
},
["Canalización de Lashh'an"] = {
36904,
},
["Ataque por la espalda"] = {
36909,
},
["Salto de relámpagos"] = {
36912,
36913,
},
["Maldición de invocador de relámpagos"] = {
36914,
},
["Descarga relampagueante"] = {
36915,
39028,
73958,
77832,
77833,
77836,
77838,
77919,
77939,
77942,
77943,
77944,
78090,
81435,
81436,
81437,
81438,
301504,
301506,
318079,
332606,
332607,
332608,
},
["Maldición de Lanzamagma"] = {
36917,
},
["Puerto de cañón aceptado Punto 1"] = {
36919,
},
["Firma de renuncia"] = {
36923,
},
["Criatura: Invocar etéreo"] = {
36926,
},
["Restos de huesos - haz morado de evento de tumba"] = {
36927,
},
["Invocar 66% Ilusión"] = {
36931,
},
["Invocar 33% Ilusión"] = {
36932,
},
["Visión de Traslación"] = {
36937,
232198,
},
["Transportador de la Estación de Toshley"] = {
36941,
},
["Criatura: cinemático: brillo morado"] = {
36943,
},
["Cólera de Xi'ri"] = {
36944,
},
["Aspecto - Brillo morado - Restos de huesos"] = {
36945,
},
["Alaseda"] = {
36948,
},
["Ogre Building Bunny Summoner 000-B"] = {
36949,
},
["Ogre Building Bunny Curse Visual Large"] = {
36952,
},
["Aspecto - Cadena de relámpagos 02 (muerteinstan)"] = {
36953,
},
["Desgarrador dimensional: Área 52"] = {
36954,
36956,
},
["Transportador ultraseguro: Estación de Toshley"] = {
36955,
36957,
},
["Invocar arma A"] = {
36958,
},
["Invocar arma B"] = {
36959,
},
["Invocar arma C"] = {
36960,
},
["Invocar arma D"] = {
36961,
},
["Invocar arma E"] = {
36962,
},
["Invocar arma F"] = {
36963,
},
["Invocar arma G"] = {
36964,
},
["Arremetida psíquica"] = {
36966,
},
["Saborea la sangre"] = {
36973,
},
["Invocar armas"] = {
36976,
},
["Ogre Building Bunny Summoner 000-C"] = {
36977,
},
["Despawn Kaliri Totem"] = {
37013,
},
["Draco abisal presto"] = {
37015,
},
["Activar Comunicador de la Legión"] = {
37020,
},
["Juguete remoto"] = {
37027,
37029,
},
["Disipar análisis"] = {
37028,
},
["Temperamento caótico"] = {
37030,
37031,
},
["Create Wyrmcult Egg Spawner"] = {
37038,
},
["Destruir infernales del Bastión de la Legión"] = {
37055,
},
["Kill Legion Hold Infernals"] = {
37056,
},
["Whisky Halaani"] = {
37058,
},
["Colocar un puñado de cardos de sangre"] = {
37062,
},
["Cadáver de Trachela"] = {
37065,
},
["Aspecto - Cadena de relámpagos (sencillo)"] = {
37071,
37226,
49762,
},
["Despejar Haz abisal"] = {
37072,
},
["Beber poción de ojo"] = {
37073,
},
["Amplificación de daño: todo"] = {
37075,
},
["Abisal de golpe orbital"] = {
37082,
},
["Lamento de los Altonato: aura de los Altonato"] = {
37090,
},
["Lluvia de huesos"] = {
37091,
37098,
228839,
},
["Ilusión de elfo de sangre"] = {
37092,
37094,
37096,
160331,
},
["Disfraz de elfo de sangre"] = {
37093,
37095,
},
["Disfraz de caja"] = {
37097,
},
["Lament of the Highborne: Ribbon of Souls"] = {
37099,
},
["Deflagración Arcana cargada"] = {
37106,
},
["Control mental de Filospada"] = {
37107,
},
["Cargado con cefirium"] = {
37108,
},
["Potenciar"] = {
37112,
45366,
47257,
79330,
134530,
152917,
153990,
156137,
158638,
159290,
168280,
180266,
190668,
234794,
234931,
247918,
291068,
321930,
322332,
322334,
324397,
324398,
324402,
324403,
324581,
329907,
334634,
335362,
343291,
343292,
343766,
346298,
349900,
350504,
350516,
350524,
350551,
350782,
350783,
350785,
350786,
350787,
350788,
385756,
1228296,
1232521,
1234105,
1234106,
1234110,
1234114,
1234120,
1234121,
1234210,
1242518,
1245552,
1283773,
1283777,
1283788,
},
["Fontana de Vilcano"] = {
37114,
},
["Vilcano"] = {
37115,
},
["Bomba paralizadora"] = {
37118,
},
["Spirit Particles (Spawn)"] = {
37119,
123584,
123585,
},
["Bomba de fragmentación"] = {
37120,
74707,
},
["Recargar"] = {
37121,
66937,
309445,
334485,
337718,
337916,
412189,
430002,
455031,
461796,
1214053,
1214060,
1217666,
1223026,
1242805,
1287475,
1287490,
},
["Marca de muerte"] = {
37125,
37128,
205531,
205616,
205619,
356690,
356692,
356712,
433418,
433421,
455863,
1254686,
1254687,
1254688,
1293340,
},
["Aura de la Muerte"] = {
37131,
285190,
289924,
},
["Géiser ácido"] = {
37134,
37140,
37141,
38739,
38971,
40629,
40630,
41441,
41573,
44431,
},
["Acumulador magnético protovoltaico"] = {
37136,
},
["Bonus de daño Sagrado 40"] = {
37139,
},
["Karazhan: Movimiento de ajedrez de PNJ: ataque cuerpo a cuerpo: elemental de agua conjurado"] = {
37142,
37143,
},
["Karazhan: Movimiento de ajedrez de PNJ: ataque cuerpo a cuerpo: clérigo humano"] = {
37147,
},
["Karazhan: Movimiento de ajedrez de PNJ: ataque cuerpo a cuerpo: conjurador humano"] = {
37149,
},
["Karazhan: Movimiento de ajedrez de PNJ: ataque cuerpo a cuerpo: rey Llane"] = {
37150,
},
["Descuento de Eviscerar y Envenenar"] = {
37166,
},
["Duración de Hacer picadillo aumentada"] = {
37167,
},
["Combo de remate"] = {
37168,
},
["Bonus de daño de Eviscerar y Envenenar"] = {
37169,
},
["Golpe de remate gratis"] = {
37170,
},
["Golpe de gracia"] = {
37171,
135397,
177698,
185838,
194142,
207753,
214003,
231426,
231427,
285193,
317590,
332630,
441423,
441776,
450743,
450749,
462127,
462128,
1233013,
1252994,
},
["Imbuir cristal"] = {
37172,
},
["Penetración de armadura"] = {
37173,
},
["Debilidad percibida"] = {
37174,
},
["Descuento de Consagración"] = {
37180,
},
["Tiempo de reutilización de Defensa recta reducido"] = {
37181,
},
["Destello de Luz aumentado"] = {
37182,
},
["Tiempo de reutilización de Favor divino"] = {
37183,
},
["Rectitud/Verdad aumentados"] = {
37184,
},
["Escudo del honrado aumentado"] = {
37185,
},
["Golpe de cruzado aumentado"] = {
37186,
},
["Sentencia de orden aumentada"] = {
37187,
},
["Sentencia mejorada"] = {
37188,
119750,
405461,
},
["Tiempo de lanzamiento de Luz Sagrada reducido"] = {
37189,
},
["Aura de reprensión aumentada"] = {
37190,
},
["Valor de bloqueo de Escudo Sagrado"] = {
37191,
},
["Coste de Sentencia reducido"] = {
37194,
},
["Sanación en grupo de Sentencia"] = {
37195,
},
["Luz divina"] = {
37196,
135403,
216008,
},
["Daño con hechizos"] = {
37197,
},
["Bendición de Rectitud"] = {
37198,
},
["Control mental de Dertrok"] = {
37199,
},
["Cansis confundido"] = {
37200,
},
["Invocar elemental de Fuego corrupto"] = {
37201,
},
["Invocar elemental de aire corrupto"] = {
37202,
},
["Invocar elemental de tierra corrupto"] = {
37203,
},
["Escudo de tierra de canal"] = {
37204,
38101,
38102,
},
["Escudo de aire de canal"] = {
37205,
38099,
38100,
},
["Escudo de fuego de canal"] = {
37206,
38103,
38104,
},
["Cadena de relámpagos mejorada"] = {
37207,
},
["La decapitadora"] = {
37208,
},
["Escudo de agua mejorado"] = {
37209,
},
["Tótem Fuente de maná mejorado"] = {
37210,
},
["Presteza de la Naturaleza mejorada"] = {
37211,
37292,
},
["Intelecto mejorado"] = {
37212,
79640,
},
["Reducción de coste de maná"] = {
37213,
},
["Energizado"] = {
37214,
38553,
64913,
67696,
67750,
68613,
91733,
116605,
134852,
134889,
140323,
140328,
151226,
171899,
203445,
203447,
214670,
217876,
251137,
252171,
253578,
258745,
263260,
300944,
360054,
362326,
363278,
363279,
370573,
371058,
401019,
407213,
441182,
1234531,
1246554,
1253206,
1287498,
},
["Control de cristal"] = {
37216,
37221,
37320,
37322,
37323,
},
["Karazhan: Movimiento de ajedrez de PNJ: ataque cuerpo a cuerpo: belcebú invocado"] = {
37220,
},
["Fuerza de la tierra mejorada"] = {
37223,
},
["Golpe de tormenta mejorado"] = {
37224,
},
["Oleada de sanación mejorada"] = {
37225,
298690,
},
["Ola de sanación mejorada"] = {
37227,
},
["Descuento de Oleada de sanación"] = {
37228,
},
["Específico de restos de huesos - Cadena de relámpagos (sencillo)"] = {
37229,
},
["Cargado"] = {
37234,
136742,
148296,
149328,
172178,
174407,
253539,
253546,
253547,
253549,
253550,
261838,
277186,
361573,
405826,
429086,
429177,
429384,
446824,
},
["Cyrukh Defeated"] = {
37235,
},
["Pronunciando las palabras de Condenación"] = {
37236,
},
["Descuento de Descarga de relámpagos"] = {
37237,
},
["Oleada de sanación rápida"] = {
37239,
},
["Vigorizado"] = {
37240,
71575,
71577,
92043,
121449,
183916,
216484,
377163,
1249105,
1292191,
},
["Aluvión mejorado"] = {
37241,
1247769,
},
["Volver a ganar maná"] = {
37247,
},
["Power Converters: Electromental Visual"] = {
37248,
},
["Power Converters: Summon Electromental"] = {
37264,
},
["Power Converters: Summon Mini-Electromental"] = {
37278,
},
["Infernal Oversoul's Wrath"] = {
37281,
},
["Agua hirviendo"] = {
37284,
292970,
},
["Interrumpir ritual de invocación"] = {
37285,
},
["Rejuvenecimiento y Esquivar"] = {
37286,
},
["Descuento de cambio de forma"] = {
37287,
},
["Cólera y Fuego estelar mejorados"] = {
37297,
},
["Armadura de oso"] = {
37298,
},
["Agilidad felina"] = {
37299,
},
["Ira de oso"] = {
37306,
},
["Energía felina"] = {
37311,
},
["Portal Exit Effect"] = {
37312,
},
["Bonus de Recrecimiento"] = {
37313,
},
["Bonus de Flor de vida"] = {
37314,
},
["Bonificación de Toque de sanación feral"] = {
37315,
},
["Nutrir"] = {
37316,
50464,
52554,
57765,
59991,
63242,
63556,
66066,
85422,
85425,
85428,
85429,
93332,
227368,
289022,
422090,
423612,
423618,
428004,
1227327,
1258161,
1258323,
},
["Bonificación de Toque de sanación de lechúcico lunar."] = {
37324,
},
["Bonificación de Fuego solar y Fuego lunar"] = {
37327,
},
["Triturar y Lacerar aumentados"] = {
37333,
},
["Abalorio con forma de druida"] = {
37336,
},
["Karazhan: Movimiento de ajedrez de PNJ: ataque cuerpo a cuerpo: necrólito orco"] = {
37337,
},
["¡Prepara este barril de pólvora!"] = {
37338,
},
["Karazhan: Movimiento de ajedrez de PNJ: ataque cuerpo a cuerpo: lobo orco"] = {
37339,
},
["Bendición osuna"] = {
37340,
},
["Bendición felina"] = {
37341,
},
["Bendición Slyvan"] = {
37342,
},
["Bendición lunar"] = {
37343,
75011,
},
["Bendición Cenarion"] = {
37344,
},
["Karazhan: Movimiento de ajedrez de PNJ: ataque cuerpo a cuerpo: orco brujo"] = {
37345,
},
["Convertidor de energía"] = {
37346,
},
["Karazhan: Movimiento de ajedrez de PNJ: ataque cuerpo a cuerpo: Jefe de Guerra Puño Negro"] = {
37348,
},
["Carga"] = {
37359,
44348,
44349,
50347,
71801,
88539,
114208,
115385,
134002,
144904,
155517,
155528,
164636,
164638,
164639,
288016,
303447,
316935,
330359,
342753,
362318,
363094,
374659,
417302,
1222355,
1222479,
1276355,
1276356,
1277148,
1323193,
1323194,
1323195,
},
["Asesino de no-muertos/demonios 150"] = {
37362,
},
["Giro"] = {
37363,
37660,
42562,
42563,
60902,
60916,
66511,
67299,
67345,
86142,
165358,
200912,
204837,
288493,
},
["La marca de Kael'Thas"] = {
37364,
},
["Power Converters: Summon Big Flavor Electromental"] = {
37365,
},
["Karazhan - Ajedrez: Limpiar tablero"] = {
37366,
},
["[DNT] Vortex"] = {
37370,
},
["Summon Base Bunny"] = {
37374,
},
["Regeneración de maná de mascota"] = {
37375,
},
["Semilla de corrupción mejorada"] = {
37376,
},
["Sombra de llamas"] = {
37379,
},
["Sanación de mascota"] = {
37381,
},
["Vínculo de salud"] = {
37382,
1292915,
},
["Death's Door Portal State"] = {
37383,
},
["Espíritu de fuego"] = {
37385,
},
["Resistencia de mascota"] = {
37386,
},
["Usar el teletransportador de la Legión"] = {
37387,
37389,
},
["Mover 2"] = {
37388,
},
["Escáner de frecuencia oscilante"] = {
37390,
37407,
},
["Skettis Corrupted Follower Death"] = {
37391,
},
["Summon Top Bunny Caster"] = {
37392,
},
["Lluvia de Sombras"] = {
37395,
37396,
37397,
37398,
37399,
37400,
37404,
37405,
37409,
37410,
308490,
},
["Arremetida heroica"] = {
37406,
},
["Campo de oscilación"] = {
37408,
},
["Skettis Corrupted Ghosts"] = {
37411,
},
["Shadow Vault"] = {
37412,
},
["Golpe sañoso"] = {
37413,
118326,
165638,
165640,
165642,
173126,
273913,
337178,
423108,
423110,
},
["Reflejo de arma"] = {
37416,
},
["Top Bunny Beam"] = {
37418,
},
["Tic-tac lógico (Dimensius)"] = {
37425,
},
["Invocar presagista del Cuervo"] = {
37426,
},
["Chorro"] = {
37429,
37430,
37431,
37433,
42581,
42582,
42584,
42835,
179503,
263536,
300417,
},
["Resistencia al retardo"] = {
37438,
},
["Reducción de tiempo de reutilización"] = {
37439,
},
["Karazhan - Ajedrez PNJ IA, cronómetro de instantánea"] = {
37440,
},
["Explosión Arcana mejorada"] = {
37441,
},
["Bonus de daño crítico"] = {
37443,
},
["Locura Arcana"] = {
37444,
},
["Ruuan'ok Oracle Transformation"] = {
37446,
},
["Gemas de maná mejoradas"] = {
37447,
61062,
},
["Resucitar"] = {
37449,
50662,
115178,
124546,
157202,
217702,
217703,
244690,
244699,
333033,
384284,
384312,
458697,
458698,
461537,
},
["Alimento de Dimensius"] = {
37450,
},
["Summon Top Bunny Target"] = {
37451,
},
["Abrir la caja fuerte del doctor"] = {
37452,
},
["Sanación"] = {
37455,
175000,
180102,
309416,
312879,
316450,
327196,
350284,
369499,
376678,
385542,
387639,
391421,
410773,
1223190,
1254763,
1270812,
1286146,
1311975,
},
["Lanza Sagrada"] = {
37459,
440220,
440491,
452207,
452243,
},
["Lanza de sombras"] = {
37461,
},
["Explosión elemental"] = {
37462,
74294,
117014,
159544,
344645,
381729,
394150,
394152,
429674,
447427,
463638,
465717,
1295952,
1309818,
},
["Entender lengua de los cuervos"] = {
37466,
37642,
},
["Shadowmoon Ghost Invisibility"] = {
37467,
37497,
},
["Espectróculos"] = {
37468,
37495,
39841,
},
["Detectar susurros"] = {
37473,
},
["Atracción de almas"] = {
37475,
1226468,
1226801,
1226850,
1226852,
1227602,
1227603,
1228050,
1228051,
},
["Tiempo de reutilización de Trampa"] = {
37481,
},
["Debilidad aprovechada"] = {
37482,
},
["Matar mejorado"] = {
37483,
378010,
1252673,
},
["Multidisparo mejorado"] = {
37485,
44292,
},
["Martillo de tormenta"] = {
37489,
38093,
38182,
38279,
49300,
49482,
49485,
51591,
56448,
60930,
62042,
64767,
64909,
82837,
84828,
86918,
87997,
87998,
88530,
88534,
89705,
90145,
93758,
93824,
185574,
185575,
185739,
186294,
186295,
186296,
190218,
224004,
226992,
227555,
259986,
260855,
260856,
265999,
276277,
277790,
277795,
277796,
277797,
1244988,
1244989,
},
["Espiral de las Sombras"] = {
37500,
38084,
474713,
},
["Aullido"] = {
37502,
135241,
175152,
182329,
223972,
228567,
258074,
258167,
274968,
},
["Invocar vermis del más allá"] = {
37503,
},
["Karazhan - Ajedrez PNJ IA, cronómetro de acción"] = {
37504,
},
["Disparo firme mejorado"] = {
37505,
38392,
321018,
},
["Disparos mejorados"] = {
37507,
},
["Poder de disparo"] = {
37508,
},
["Fachada fantasmal"] = {
37509,
},
["Invocar tormenta del Vacío de Cresta Canto"] = {
37510,
},
["Reducción de coste de Grito"] = {
37512,
},
["Cargar mejorado"] = {
37513,
},
["Giro de hojas"] = {
37514,
37515,
52891,
59173,
124532,
127716,
203753,
207709,
247253,
247254,
260066,
},
["Bonus de Revancha"] = {
37516,
},
["Descuento de torbellino"] = {
37518,
},
["Bonus de ira"] = {
37519,
},
["Kaliri Skettis"] = {
37520,
},
["Vesania"] = {
37521,
355243,
355244,
355245,
},
["Valor de bloqueo de Bloquear con escudo"] = {
37522,
},
["Escudo reforzado"] = {
37523,
},
["Carrera de batalla"] = {
37525,
37526,
},
["Bonificación de Golpe mortal y Sed de sangre"] = {
37528,
},
["Vuelta al Bastión de la Legión"] = {
37532,
},
["Descuento de Sed de sangre y Golpe mortal"] = {
37535,
},
["Grito de batalla mejorado"] = {
37536,
},
["Contragolpe"] = {
37537,
51439,
69770,
87751,
225778,
229528,
247778,
247816,
387384,
387385,
1245624,
1266001,
1266002,
},
["Llama estirpe Culto Vermis"] = {
37547,
},
["Marca de Luz"] = {
37555,
37557,
},
["Reducción de coste de Sanación conjunta"] = {
37556,
},
["Rezo de alivio mejorado"] = {
37558,
},
["Renovación"] = {
37563,
108238,
283762,
292628,
408762,
},
["Flexibilidad"] = {
37565,
},
["Terror de traición"] = {
37566,
37567,
39298,
},
["Descuento de sanación"] = {
37568,
37705,
},
["Maligno de las Sombras mejorado"] = {
37570,
382122,
},
["Tortura mental y Punición mejoradas"] = {
37571,
},
["Embate Sagrado"] = {
37572,
251521,
251522,
},
["Modulador de fase temporal"] = {
37573,
},
["Invocar aura de huevo de draco abisal"] = {
37574,
},
["Golpe debilitador"] = {
37577,
37578,
38621,
39135,
41178,
41179,
59695,
126663,
199251,
220933,
269130,
277366,
387290,
456327,
472111,
},
["Cuchilla de truenos"] = {
37581,
139035,
},
["Golpe giratorio"] = {
37582,
37583,
64643,
67037,
141754,
217210,
226667,
259306,
},
["Cólera salvaje"] = {
37587,
},
["Mirada marchitadora"] = {
37589,
},
["Suavizar"] = {
37590,
},
["Neblina ebria"] = {
37591,
91032,
},
["Devolución de sanación"] = {
37594,
},
["Eficacia"] = {
37595,
},
["Bofetada de carne"] = {
37597,
},
["Descuento ofensivo"] = {
37600,
},
["Implacabilidad"] = {
37601,
126489,
250076,
362620,
},
["Replace Lost Spectrecles T1"] = {
37602,
},
["Daño de Palabra de las Sombras: dolor"] = {
37603,
},
["Sádico"] = {
37604,
247544,
247590,
276939,
},
["Golpe con hechizos"] = {
37607,
},
["Bonus de Poder de ataque"] = {
37611,
37617,
37618,
},
["Resolución heroica"] = {
37612,
91965,
},
["C_C_O"] = {
37613,
},
["Invocar cría abisal"] = {
37614,
},
["Babosa tóxica"] = {
37615,
40818,
124807,
},
["Invocar draco abisal adolescente"] = {
37616,
},
["Bonus de poder con hechizos"] = {
37619,
},
["Invocar draco abisal adulto"] = {
37622,
},
["Invocar draco abisal anciano"] = {
37623,
},
["Invocar a Nihil el Desterrado"] = {
37627,
},
["Fundir carne"] = {
37629,
127482,
220944,
},
["Ignición de poder"] = {
37630,
},
["Tromba tóxica"] = {
37631,
37632,
1310357,
},
["Golpe abisal"] = {
37633,
45015,
204841,
207550,
274720,
311551,
313704,
453607,
453614,
453618,
},
["Bendición del Negro"] = {
37635,
},
["Dust Puff"] = {
37645,
},
["Storrmhammer Test"] = {
37646,
},
["Illdari Bane"] = {
37649,
},
["Bonus de reg de maná"] = {
37655,
49622,
},
["Capacitador de relámpagos"] = {
37657,
462862,
},
["Carga eléctrica"] = {
37658,
42372,
61900,
61901,
61902,
73559,
78949,
89202,
95793,
96890,
265552,
265553,
265555,
265798,
265799,
265800,
288511,
297257,
297308,
297311,
297334,
303078,
400879,
},
["Nether Charge Timer"] = {
37670,
},
["Explosión de caos"] = {
37674,
37675,
76674,
76675,
76676,
76681,
175610,
175614,
188063,
193344,
239740,
},
["Silbido insidioso"] = {
37676,
},
["Elixir de Sombras"] = {
37678,
162358,
},
["Canalización de arakkoa (sin duración)"] = {
37679,
},
["Furia de relámpagos"] = {
37681,
56694,
61561,
471525,
},
["Crear poodad"] = {
37688,
},
["Tell dog I just died!"] = {
37689,
},
["Invocar can de guardia vil"] = {
37690,
1269298,
},
["Chorro de sangre falso"] = {
37692,
},
["Apestoso"] = {
37695,
331462,
},
["Top Bunny Beam Test Visual"] = {
37697,
},
["Replace Lost Spectrecles T2"] = {
37700,
},
["Trance de sanación"] = {
37706,
37721,
37722,
37723,
60512,
60513,
60514,
60515,
},
["Keristrasza Kill Credit"] = {
37712,
},
["Alineación demoníaca"] = {
37713,
},
["Vínculo de demonios"] = {
37716,
199374,
199375,
211872,
211873,
215835,
215837,
},
["Make Interactible"] = {
37720,
},
["Toque de la oscuridad"] = {
37727,
66001,
159538,
159539,
159540,
159550,
194007,
245303,
418128,
},
["Armadura profana"] = {
37729,
201653,
},
["Maremoto"] = {
37730,
59627,
59635,
62652,
62653,
62654,
62655,
62934,
62935,
62936,
68249,
73492,
147820,
148519,
148520,
148522,
149187,
149188,
176301,
192753,
192791,
192792,
192793,
192797,
192798,
192801,
192940,
192941,
197219,
233970,
233971,
233976,
233977,
233996,
234186,
234196,
258736,
258738,
275572,
412467,
412469,
440259,
440269,
440271,
},
["Levantar a los muertos"] = {
37743,
215330,
},
["Recrear estado: nadar"] = {
37744,
},
["Humo de pipa de agua"] = {
37746,
},
["Invocar a Teron Sanguino"] = {
37747,
},
["Teron Sanguino"] = {
37748,
},
["Locura acuciante"] = {
37749,
},
["Despejar Locura acuciante"] = {
37750,
},
["Sumergido"] = {
37751,
83705,
96118,
103742,
128269,
139832,
140586,
153892,
154163,
175057,
175123,
177645,
196947,
197226,
209565,
220519,
246256,
258096,
264363,
271121,
299203,
338419,
339193,
448018,
466881,
1224020,
1242557,
1242995,
1256926,
1270559,
},
["En pie"] = {
37752,
41615,
96119,
},
["A través de los ojos de Sanguino"] = {
37754,
},
["Restos de huesos - resurrección cinemática"] = {
37755,
},
["Restos de huesos - invocar espíritu guardián draenei"] = {
37759,
},
["Celador draenei anciano"] = {
37761,
},
["Karazhan: Movimiento de ajedrez de PNJ: Nube de veneno"] = {
37775,
},
["Quest - Teleport: Caverns of Time"] = {
37778,
},
["Sumisión forzada"] = {
37784,
},
["Ira Machacasangre"] = {
37786,
},
["Ajedrez: IA - mirar hacia enemigo cercano"] = {
37787,
},
["Teron Freed"] = {
37789,
},
["Disparo extendido"] = {
37790,
},
["Eliminar seforio"] = {
37793,
59077,
},
["Recluta"] = {
37795,
168412,
168429,
},
["Géiser por turnos"] = {
37796,
},
["Estado de Fuego Arcano"] = {
37797,
37825,
51194,
},
["Runas detonantes"] = {
37798,
},
["Runa detonante"] = {
37799,
43423,
43424,
43425,
},
["Transparencia (50%)"] = {
37800,
44816,
},
["Transparencia (25%)"] = {
37801,
44823,
},
["Transparencia (75%)"] = {
37802,
44822,
},
["Transparencia (100%)"] = {
37803,
},
["Transparencia (0%)"] = {
37804,
},
["Fijar maná a X"] = {
37813,
},
["Sortija de fuerza de bronce"] = {
37818,
},
["Transparencia de fase (75%)"] = {
37820,
},
["Transparencia de fase"] = {
37821,
},
["Search Poo"] = {
37822,
},
["Karazhan: Movimiento de ajedrez de PNJ: Alivio de las Sombras"] = {
37824,
},
["Esfera de magneto repolarizado"] = {
37830,
},
["Anular destierro de Azaloth"] = {
37834,
},
["Pan de especias"] = {
37836,
},
["Aspecto - Cadena de relámpagos especial01 (muerteinstan)"] = {
37842,
},
["Bomba de maná: relámpagos"] = {
37843,
},
["Aspecto - Cadena de relámpagos especial 02 (muerteinstan)"] = {
37848,
},
["Sepultura de agua"] = {
37850,
38023,
38024,
38025,
38028,
38049,
200883,
241360,
241396,
242535,
242545,
},
["Marcar diemetradón de fuego vil superior"] = {
37851,
},
["Explosión de Sepultura de agua"] = {
37852,
},
["Invocar glóbulo de agua"] = {
37854,
37858,
37860,
37861,
},
["Anillo de protección Arcana"] = {
37855,
},
["Control de escórpido Arcano"] = {
37867,
37868,
37892,
37893,
37894,
37895,
},
["Capa de evasión Arcana"] = {
37873,
},
["Bendición de fe"] = {
37877,
},
["Bendición del Bajo Arrabal"] = {
37878,
37879,
37880,
37881,
},
["Brazales de corazón de llamas"] = {
37882,
},
["Guantes de corazón de llamas"] = {
37883,
},
["Jubón de corazón de llamas"] = {
37884,
},
["Arcanum de amparo contra lo cromático"] = {
37889,
},
["Arcanum del desterrado"] = {
37891,
},
["A la infinidad y más allá"] = {
37896,
203710,
},
["Paracaídas"] = {
37897,
44795,
45472,
50550,
50553,
53208,
54168,
54169,
54649,
55001,
61242,
61243,
61302,
61360,
66131,
66154,
66516,
66656,
66657,
68298,
70988,
73429,
74018,
74470,
75740,
79397,
79404,
81793,
85882,
85883,
96038,
96039,
97433,
97443,
105359,
105391,
110660,
124508,
132228,
132408,
133485,
133823,
133926,
143365,
152949,
152952,
166635,
234717,
249221,
250922,
252766,
255020,
261897,
261902,
263953,
264117,
269776,
269779,
271268,
273548,
273550,
275219,
275220,
275281,
275764,
281197,
287573,
287710,
287853,
291252,
292444,
295744,
297091,
297092,
297093,
298832,
305414,
314810,
335723,
335724,
335725,
336242,
350614,
350844,
355133,
365162,
369401,
387699,
399017,
399674,
400544,
405070,
417300,
417876,
417895,
422596,
434741,
434742,
434865,
435868,
435881,
444454,
447113,
454504,
456509,
456797,
459316,
459587,
1223301,
1235237,
1239726,
1249326,
1255175,
1283575,
1290083,
1290887,
},
["Derramar sangre"] = {
37898,
},
["Trampa de luz multiespectral"] = {
37899,
},
["Clavar lanza"] = {
37904,
404841,
},
["Libro de Nombres Viles"] = {
37906,
},
["Kill Credit Greater Diemetradon"] = {
37907,
},
["Puerto de cañón aceptado Punto 0"] = {
37908,
},
["Activador de conejo de puerto de cañón Punto 0"] = {
37913,
},
["Capa Arcana"] = {
37917,
},
["Tenaza de escórpido"] = {
37918,
},
["Desmantelar Arcano"] = {
37919,
},
["Turbo"] = {
37920,
268288,
299153,
299241,
439432,
},
["Despejar Silbido insidioso"] = {
37922,
},
["Campo de limpieza"] = {
37934,
37935,
},
["Carne despellejada"] = {
37937,
},
["Herida flameante"] = {
37941,
},
["Activador de conejo de puerto de cañón Punto Bosque del Cuervo"] = {
37942,
},
["Heridas flameantes"] = {
37944,
},
["Puerto de cañón aceptado Punto Bosque del Cuervo"] = {
37946,
},
["Sangre mutada"] = {
37950,
},
["Activador de conejo de puerto de cañón Punto Cresta Canto"] = {
37954,
},
["Puerto de cañón aceptado Punto Cresta Canto"] = {
37958,
},
["Visión Sagrada"] = {
37959,
},
["Llamar relámpagos (aspecto)"] = {
37964,
},
["Esporas urticantes"] = {
37965,
176812,
176813,
},
["Activador de conejo de puerto de cañón Punto Ruuan"] = {
37970,
},
["Puerto de cañón aceptado Punto Ruuan"] = {
37972,
},
["Golpe enfurecedor"] = {
37974,
188478,
},
["Aturdimiento de tierra"] = {
37982,
},
["Templar hoja de pesadilla Illidari"] = {
37984,
},
["Fuego anciano"] = {
37986,
37988,
},
["Gnome Mercy: Summon Collection of Souls Glowy"] = {
37987,
},
["Tunnel Bore Bone Passive"] = {
37989,
},
["Perforahuesos"] = {
37990,
38886,
},
["Reventahuesos"] = {
37991,
},
["Liquid Blast Visual"] = {
37993,
},
["Golpe perforador"] = {
37998,
55603,
55605,
59022,
59023,
172361,
173849,
242376,
255803,
271333,
279447,
438218,
},
["Fel Flare Up"] = {
37999,
},
["Controlador de atracador vil"] = {
38002,
38003,
38120,
38121,
38122,
38123,
38125,
38126,
38127,
38128,
38129,
38130,
},
["Destruir infernal Forja Muerta"] = {
38004,
38055,
},
["Visual de Vínculo de demonios"] = {
38007,
},
["Sello de sangre"] = {
38008,
41459,
111348,
111351,
},
["Maldición de llamas"] = {
38010,
},
["Karazhan: movimiento de ajedrez: dirección tras mover"] = {
38011,
},
["Garm Wolfbrother: Invisibility"] = {
38012,
},
["Shadow Council Channel"] = {
38014,
},
["Cosmetic - Flare Effect"] = {
38016,
},
["Onda A - 1"] = {
38017,
},
["Fel Reaver Sentinel Tag"] = {
38020,
},
["FRS Quest Credit"] = {
38022,
},
["Escudo viscoso"] = {
38026,
},
["Sangre hirviente"] = {
38027,
50207,
72385,
170991,
184355,
190553,
300976,
},
["Apuñalar"] = {
38029,
101031,
190090,
222230,
241237,
271652,
326460,
329016,
339914,
341862,
443510,
469700,
1283368,
},
["Fuego ceniciento"] = {
38042,
38043,
},
["Pisotón rabioso"] = {
38045,
234454,
},
["Distorsión mental"] = {
38047,
50566,
211932,
309545,
},
["Maldición de Dolor"] = {
38048,
},
["Esposas viles"] = {
38051,
},
["Tune Deathforge Infernal"] = {
38053,
},
["Misiles cohete aleatorios"] = {
38054,
},
["Desgarrar carne"] = {
38056,
40199,
102066,
416743,
},
["Spellcast Omni"] = {
38057,
175055,
},
["Carga sónica"] = {
38059,
39197,
151407,
151429,
151454,
153214,
},
["Llamar Golpe de aire"] = {
38063,
},
["Consumir miedo"] = {
38065,
},
["Marca de guardia"] = {
38067,
},
["Adamantita mercúrica"] = {
38068,
},
["Piedra mercúrica"] = {
38070,
},
["Ser atraído"] = {
38072,
38073,
},
["Tirón"] = {
38074,
395744,
395745,
},
["Deflagración inestable"] = {
38075,
39266,
49948,
65297,
162909,
189553,
212948,
215694,
220318,
283961,
288071,
288072,
346297,
376982,
444023,
444024,
444263,
446197,
456799,
1216406,
},
["Pica de dracoleón"] = {
38076,
},
["Ebon Blade Prisoners: Force Cast from Cage"] = {
38078,
},
["Disfraz enigmático masculino"] = {
38080,
},
["Disfraz enigmático femenino"] = {
38081,
},
["Lanzacohetes"] = {
38083,
60859,
135200,
135206,
},
["Explosión de las Sombras"] = {
38085,
38205,
41078,
49696,
56698,
59013,
59102,
60646,
70866,
83929,
83931,
83975,
83977,
83981,
107787,
109867,
109868,
117628,
117633,
119365,
119366,
176517,
176540,
183864,
187742,
200004,
205103,
225194,
232502,
232510,
232511,
234011,
234018,
234413,
235391,
236233,
236242,
236278,
241049,
241788,
242913,
242914,
251028,
323780,
323782,
323783,
417694,
418284,
427011,
427014,
427015,
427017,
436360,
441800,
441801,
444351,
444364,
444378,
447949,
447950,
448136,
448142,
460686,
461476,
474228,
474229,
474230,
474233,
1253755,
1253757,
1279186,
1279288,
1317993,
},
["Amplificación de daño: Naturaleza"] = {
38086,
38207,
},
["Amplificación de daño: Arcano"] = {
38087,
65043,
},
["Amplificación de daño: Fuego"] = {
38088,
},
["Amplificación de daño: Escarcha"] = {
38089,
},
["Amplificación de daño: Sagrado"] = {
38090,
38206,
},
["Amplificación de daño: físico"] = {
38091,
},
["Amplificación de daño: Sombras"] = {
38092,
},
["Fijar maná a 15%"] = {
38095,
},
["Invocar emboscadores"] = {
38097,
},
["Crear Mina de la Forja Muerta"] = {
38107,
},
["Explosión de mina de la Forja Muerta"] = {
38108,
},
["Barrera mágica"] = {
38112,
324030,
},
["Tótem Piel de piedra"] = {
38115,
78222,
383017,
},
["Llamando al jinete del viento Kor'kron"] = {
38119,
},
["Summon Wave D Mob"] = {
38139,
},
["Fuerza de la muerte"] = {
38155,
},
["Crear disfraz de sobrestante"] = {
38156,
},
["Disfraz de sobrestante"] = {
38157,
},
["Canalización Auchenai (sin duración)"] = {
38159,
},
["Caballeros implacables"] = {
38162,
38164,
},
["Usar llave"] = {
38165,
58925,
171989,
},
["Vista espiritual"] = {
38168,
},
["Servilismo"] = {
38169,
},
["Veleta giratoria abisal"] = {
38170,
},
["Invocar Ráfaga Arcana"] = {
38171,
},
["Invocar espíritu"] = {
38173,
39253,
40266,
52954,
52958,
52959,
71363,
71426,
97123,
105941,
105943,
113658,
120209,
151061,
151063,
154419,
155807,
159542,
159543,
181368,
184374,
216168,
216176,
220018,
237712,
244570,
244571,
244572,
244694,
263475,
263476,
289598,
290223,
460385,
1214950,
1292495,
1294565,
},
["Torques de bronce"] = {
38175,
},
["Red de cría negra"] = {
38177,
},
["Create Wyrmcult Blackwhelp Item"] = {
38178,
},
["Calentar molde"] = {
38202,
},
["Veneno ardiente"] = {
38208,
305898,
305902,
},
["Puerto de cañón aceptado Punto Cresta Canto (sin regs)"] = {
38213,
},
["Abrir rastrillo de hierro pesado"] = {
38214,
},
["Marca de Hydross"] = {
38215,
38216,
38217,
38218,
38231,
40584,
},
["Marca de corrupción"] = {
38219,
38220,
38221,
38222,
38230,
40583,
},
["Quest Credit: Crazed Colossus"] = {
38223,
},
["Illidari Agent Illusion"] = {
38224,
},
["Disfraz Illidari"] = {
38225,
38227,
},
["Tumba de agua"] = {
38235,
45574,
50732,
59261,
},
["Tótem escupefuego"] = {
38236,
410837,
410838,
},
["Nova de agua"] = {
38237,
53277,
110943,
114922,
372495,
397337,
456716,
},
["Fango vil"] = {
38246,
45573,
188517,
188520,
223528,
223535,
223537,
223539,
223540,
234619,
},
["Llamando al jinete de grifos Martillo Salvaje"] = {
38249,
},
["Heart of Fury Siphon"] = {
38250,
},
["Herida degenerativa"] = {
38254,
164479,
194311,
195757,
197147,
220417,
295873,
295874,
295875,
1227017,
1227025,
},
["Pánico periódico"] = {
38257,
},
["Explosión abisal"] = {
38265,
157769,
1230261,
1230263,
1230267,
},
["Abrir el cofre eclipsiano"] = {
38273,
},
["Mirada del traidor"] = {
38277,
},
["La canción de la hoja"] = {
38282,
},
["Destino cumplido"] = {
38284,
},
["Salpicadura de esporas"] = {
38285,
},
["Clear Return State"] = {
38289,
},
["Bendición de Santos"] = {
38290,
38293,
},
["Poder de ataque de mascota aumentado"] = {
38297,
},
["Sanación periódica"] = {
38299,
},
["Cosmetic - Skettis Smoking Effect"] = {
38303,
},
["Tótem de limpieza contraveneno"] = {
38306,
383013,
},
["La oscuridad de la noche"] = {
38307,
123739,
123740,
123742,
123794,
123813,
130013,
},
["Golpe de traslación"] = {
38308,
49961,
130393,
218326,
218333,
220930,
221128,
1284775,
},
["Invocar halcón zancudo eclipsiano"] = {
38311,
},
["Conocimiento olvidado"] = {
38317,
38319,
277269,
413594,
},
["Transformación: cría negra"] = {
38318,
},
["Crítico de reducción de amenaza cuerpo a cuerpo"] = {
38326,
},
["Crítico de reducción de amenaza con hechizos"] = {
38327,
},
["Reducción de amenaza"] = {
38328,
38329,
},
["Bendición de vida"] = {
38332,
224232,
},
["Fecundidad"] = {
38333,
},
["Broche de bendiciones sin fin"] = {
38334,
},
["Colocar incienso ceremonial"] = {
38336,
},
["Invocar ciclón"] = {
38337,
43112,
84537,
92348,
97649,
208037,
},
["Invocar conejo invis para enviar un evento"] = {
38339,
},
["Invocar draco abisal esclavizado"] = {
38341,
},
["Invocar draco abisal de Ruul"] = {
38343,
},
["Encender antorcha del Foso Sangrante"] = {
38345,
},
["Bendición infinita"] = {
38346,
},
["Proc de daño con hechizos crítico"] = {
38347,
},
["Corrientes inestables"] = {
38348,
},
["Bravuconería"] = {
38349,
},
["Proc de sanación crítica"] = {
38350,
},
["Fuerza del oleaje"] = {
38353,
38357,
38358,
76133,
76155,
267977,
276039,
276042,
276047,
276068,
279962,
280402,
280403,
280404,
290586,
428952,
454519,
471862,
471863,
},
["Bufar amenaza a Grulloc"] = {
38360,
},
["Silbato de Bufar"] = {
38362,
},
["Invocar fragmento de tierra iracundo"] = {
38365,
},
["Multi-Toss"] = {
38366,
},
["Double Breath Effect"] = {
38367,
},
["Llamarada vil"] = {
38368,
180618,
182365,
183737,
184298,
184300,
184319,
193663,
193664,
215311,
239522,
239524,
239525,
240458,
},
["Bestia interna"] = {
38373,
50098,
140110,
212668,
212704,
356976,
357140,
},
["Lanzar tridente"] = {
38374,
68173,
69358,
179335,
202206,
210248,
267800,
270972,
284702,
297951,
299791,
302912,
398784,
399979,
455021,
},
["Terror de infinidad"] = {
38387,
},
["Celeridad de Hacer picadillo aumentada"] = {
38388,
},
["Heridas perforadoras y Golpe siniestro"] = {
38389,
},
["Aspecto de la víbora mejorado"] = {
38390,
},
["Descarga de las Sombras mejorada e Incinerar"] = {
38393,
},
["Sanación de daño en el tiempo"] = {
38394,
},
["Succionar esencia"] = {
38395,
40291,
40293,
70299,
75755,
87976,
101140,
101146,
101149,
101384,
137889,
139409,
139590,
139622,
139641,
143582,
174964,
186470,
210684,
244329,
244330,
318319,
318345,
356320,
1248058,
1254694,
},
["Evocación mejorada"] = {
38396,
209820,
211765,
231565,
},
["Bola de Fuego, Descarga de Escarcha y Misiles Arcanos mejorados"] = {
38397,
},
["Daño de Ejecutar aumentado"] = {
38398,
},
["Golpe mortal y Sed de sangre mejorados"] = {
38399,
},
["Embate con escudo mejorado"] = {
38407,
},
["Grito de orden mejorado"] = {
38408,
},
["Coste de Rezo de sanación reducido"] = {
38410,
},
["Sanar mejorado"] = {
38411,
},
["Explosión mental mejorada"] = {
38412,
319899,
},
["Palabra de las Sombras: duración de dolor aumentada"] = {
38413,
},
["Duración de Fuego lunar aumentada"] = {
38414,
},
["Crítico de Fuego estelar"] = {
38415,
},
["Destripar y Mordedura feroz mejorados"] = {
38416,
},
["Tiempo de reutilización de Alivio presto reducido"] = {
38417,
},
["Toque de sanación mejorado"] = {
38420,
},
["Armonización espiritual mejorada"] = {
38421,
},
["Consagración mejorada"] = {
38422,
},
["Martillo de cólera mejorado"] = {
38424,
},
["Destello de Luz mejorado"] = {
38425,
},
["Crítico de Luz Sagrada"] = {
38426,
},
["Proc de regeneración de maná"] = {
38427,
},
["Descuento de choques"] = {
38429,
},
["Poder de tormenta"] = {
38430,
63711,
65134,
284330,
383682,
},
["Invocar esporiélago de las profundidades"] = {
38431,
},
["Ventaja de PA Golpe de tormenta"] = {
38432,
},
["Invocar rondador de las profundidades"] = {
38433,
},
["Descuento de Sanación en cadena"] = {
38434,
},
["Ecos de memoria"] = {
38438,
},
["Colocando carcasa de despellejador Uñarroca"] = {
38439,
},
["Descarga catastrófica"] = {
38441,
},
["Invocación oscura"] = {
38442,
145877,
146326,
181170,
181171,
181172,
181173,
183225,
183519,
183520,
186342,
250510,
250511,
335326,
412348,
412349,
412356,
1306990,
},
["Maestría totémica"] = {
38443,
61692,
},
["Energizar celada"] = {
38444,
},
["Nova de abrasión"] = {
38445,
},
["Infusión abisal"] = {
38446,
38688,
38853,
443888,
443891,
443896,
443903,
443905,
443906,
443907,
444011,
444297,
445941,
454037,
454040,
456811,
456812,
456815,
463936,
},
["Triturar y Destrozar mejorados"] = {
38447,
},
["Máscara de gas jurapenas"] = {
38448,
207743,
},
["Bendición de las Mareas"] = {
38449,
275702,
},
["Poder de Caribdis"] = {
38451,
},
["Poder de Mareavess"] = {
38452,
},
["Amasar menudillos"] = {
38453,
},
["Poder de Sharkkis"] = {
38455,
},
["Autotransparencia"] = {
38457,
},
["Cyclone Water Visual"] = {
38464,
38497,
64958,
},
["Reducción de tiempo de reutilización de Presteza de la Naturaleza"] = {
38466,
38499,
},
["Dark Conclave Ritualist Channel"] = {
38469,
},
["Coraza de guardia salvaje"] = {
38473,
},
["Leotardos de guardia salvaje"] = {
38475,
},
["Yelmo de guardia salvaje"] = {
38476,
},
["Coraza de guardia de hielo"] = {
38477,
},
["Leotardos de guardia de hielo"] = {
38478,
},
["Yelmo de guardia de hielo"] = {
38479,
},
["Interrumpir ritual del cónclave oscuro"] = {
38482,
},
["Summon Wave E Mob"] = {
38494,
},
["Ojo de Grillok"] = {
38495,
},
["Chillido sónico"] = {
38496,
125441,
213600,
241446,
241687,
276884,
312262,
1311581,
},
["Roca ígnea"] = {
38498,
38513,
68591,
70097,
72050,
72051,
96686,
96687,
96688,
96889,
97246,
97247,
100041,
152741,
152742,
152835,
152837,
152843,
152850,
152860,
153058,
153247,
163733,
245188,
245189,
245190,
},
["Shaman Healing Surge Crit Chance"] = {
38501,
},
["Ha comido hace poco"] = {
38502,
46073,
1282987,
},
["El ojo helado"] = {
38503,
},
["El resguardo natural"] = {
38504,
},
["Agro de Foso Sangrante"] = {
38508,
},
["Polvos somníferos de Sablecrín"] = {
38510,
},
["Persuasión"] = {
38511,
1298904,
},
["Probabilidad de golpe crítico con Destello de Luz aumentada"] = {
38522,
},
["Protección de Elune"] = {
38528,
218798,
218804,
},
["Crédito de misión del Ojo de Grillok"] = {
38530,
},
["Atracción"] = {
38540,
187726,
232061,
247026,
},
["Esencia de draco"] = {
38543,
},
["Engañar a marmota"] = {
38544,
},
["Enfrentarse a objetivo aleatorio"] = {
38546,
256432,
},
["Sigilo mejorado"] = {
38552,
184651,
},
["Absorber Ojo de Grillok"] = {
38554,
},
["Soltar esporas"] = {
38571,
},
["Spore Drop Effect"] = {
38573,
},
["Esporas tóxicas"] = {
38574,
38575,
86281,
86282,
86290,
219049,
219231,
219233,
219234,
219235,
240874,
240875,
240877,
240878,
240885,
240886,
240887,
240889,
240891,
456143,
456144,
1234846,
},
["Lord Corruptor Shroud"] = {
38577,
},
["Tótem abrasador corrupto"] = {
38581,
},
["[DND]Charm Rexxar's Rodent"] = {
38586,
},
["Trizar armadura"] = {
38591,
75059,
},
["Spurts and Smoke (green)"] = {
38594,
},
["Invocar diablillo Tormenta Vil"] = {
38597,
},
["Invocar can Tormenta Vil"] = {
38601,
},
["Aura de devoción corrupta"] = {
38603,
},
["Invocar tentadora Tormenta Vil"] = {
38604,
},
["Lanzamiento de bellota"] = {
38605,
},
["Pluma de exorcismo"] = {
38606,
},
["Plumas nacientes atroces - crear pluma de exorcismo"] = {
38612,
},
["Orbe de Grishnath - crear pluma de exorcismo"] = {
38613,
},
["Crear muestra de tela lunar primigenia"] = {
38614,
},
["Ataque Estigma de Escarcha"] = {
38617,
54609,
},
["Proc de Estigma de Escarcha"] = {
38620,
54608,
153614,
},
["Tótem elemental de agua"] = {
38624,
},
["Barril de veneno"] = {
38629,
169586,
},
["Cosmetic Purple Beam"] = {
38632,
},
["Agotamiento abisal"] = {
38637,
38638,
38639,
},
["Destrucción de Fuego"] = {
38648,
},
["Destrucción de Escarcha"] = {
38649,
},
["Champiñón rancio"] = {
38650,
},
["Cronómetro de aparato succionador mágico"] = {
38672,
},
["Create Magic Sucker Device (tm)"] = {
38673,
},
["Magic Sucker Device Despawner, Buttress, Device"] = {
38680,
},
["Magic Sucker Device Despawner, Mob"] = {
38683,
},
["Netherspite Roar"] = {
38684,
},
["Magic Sucker Device Bunny Appearance"] = {
38690,
},
["Magic Sucker Device Despawner, Mob AE"] = {
38691,
},
["Vertex Color Red"] = {
38695,
},
["Vertex Color Purple"] = {
38696,
126362,
},
["Sintonizando"] = {
38707,
},
["Visita demoníaca"] = {
38708,
},
["Spellbind Demon"] = {
38711,
},
["Vulnerabilidad a la Escarcha"] = {
38714,
255425,
283492,
},
["Vulnerabilidad de Fuego"] = {
38715,
181090,
},
["Vulnerabilidad a la Naturaleza"] = {
38717,
255422,
283491,
},
["Poza tóxica"] = {
38718,
},
["Magic Sucker Device Buttress Appearance"] = {
38719,
},
["Magic Sucker Device Channel(dnd)"] = {
38721,
},
["Spellbind Azaloth"] = {
38722,
},
["Magic Sucker Device (Success Visual)"] = {
38724,
},
["Vara de purificación"] = {
38729,
38736,
},
["Bruma refrescante"] = {
38730,
300155,
323629,
},
["Mystery Mask - Activate Legion Obelisk"] = {
38738,
},
["Cuchilla vil"] = {
38742,
184248,
213688,
215923,
215925,
418256,
},
["Hechizo de guardián de tumbas draenei"] = {
38743,
},
["Mystery Mask Send Summon Event"] = {
38744,
},
["Llave de Campamento de Inquina"] = {
38746,
},
["Tomb Guarding Charging"] = {
38751,
},
["Bomba de metralla"] = {
38753,
130413,
270335,
270336,
270338,
270339,
271020,
404949,
404955,
404957,
404959,
404972,
404973,
406725,
408266,
408269,
408281,
412395,
412396,
1253172,
1292687,
},
["Invocar zancasporas"] = {
38755,
},
["Fel Reaver Freeze"] = {
38757,
},
["Fuerza de Neltharaku"] = {
38762,
38775,
},
["Atontar"] = {
38767,
1257121,
1257122,
1257123,
1257755,
1262680,
1262681,
1262683,
1280040,
1286125,
},
["Ira ardiente"] = {
38771,
99233,
99371,
100926,
155620,
232743,
236903,
244713,
307799,
398384,
398385,
427341,
458692,
460278,
460281,
},
["Mina de la Forja Muerta"] = {
38773,
},
["Evergrove Druid Transform Crow"] = {
38776,
},
["Derrumbe de rocas"] = {
38777,
},
["Llamada de espíritu"] = {
38778,
},
["Apertura de la jaula de Velo Skith"] = {
38779,
},
["Tótem Llamada de espíritu"] = {
38780,
},
["Invocar roca viva"] = {
38781,
},
["Señal para druida"] = {
38782,
},
["Salva de rocas"] = {
38783,
374175,
},
["Liberar cadenas de Zuluhed"] = {
38790,
},
["Freeze Anim Interruptible"] = {
38792,
},
["Choque sónico"] = {
38797,
124734,
},
["Green Beam Belly"] = {
38798,
},
["Ogro sediento"] = {
38802,
},
["Tanque mortero teledirigido de juguete"] = {
38842,
},
["Suelo de hechizo"] = {
38857,
},
["Reducción de daño: mágico"] = {
38860,
},
["Tótem colector de orbes"] = {
38862,
},
["Aliento Arcano"] = {
38866,
56272,
56279,
60072,
60903,
61079,
177767,
181443,
186247,
214594,
219029,
219032,
400127,
406345,
1237936,
1237937,
1240884,
},
["Costillitas de Mok'Nathal"] = {
38867,
},
["Serpiente crujiente"] = {
38868,
},
["Elixir gigantesco"] = {
38871,
},
["Bóveda de puntas"] = {
38875,
},
["Invocar a Arcubus"] = {
38877,
},
["Peso en el alma"] = {
38879,
},
["Damaging Tunnel Bore Bone Passive"] = {
38885,
},
["Magic Sucker Device (Despawn Visual)"] = {
38891,
},
["Devorar"] = {
38895,
38979,
89582,
89586,
96911,
97125,
134000,
134005,
134007,
134010,
134012,
136872,
137320,
142636,
142638,
142649,
147948,
147961,
149920,
149921,
150300,
150307,
150915,
150961,
163700,
175599,
188668,
191705,
191707,
191708,
197173,
203256,
211543,
224425,
224429,
229420,
236015,
255421,
255445,
260161,
263562,
263569,
263574,
263579,
263581,
264433,
265724,
272351,
272793,
272794,
272798,
272801,
286524,
287589,
287590,
297852,
311510,
316034,
328772,
333731,
357166,
362579,
364832,
364833,
366190,
366191,
368464,
407647,
407649,
407650,
407703,
409744,
433536,
440904,
447240,
447247,
449290,
1216131,
1217232,
1217240,
1217255,
1217316,
1217610,
1218050,
1227249,
1229038,
1229073,
1229075,
1229076,
1229322,
1229323,
1229525,
1233112,
1233116,
1233147,
1233539,
1234329,
1234331,
1234706,
1236761,
1243372,
1243373,
1243691,
1245243,
1245251,
1245289,
1247176,
1247179,
1247182,
1247651,
1250225,
1252091,
1252092,
1252093,
1252604,
1252609,
1252614,
1252617,
1252618,
1252637,
1254333,
1254341,
1254432,
1254823,
1254829,
1260170,
1260202,
1260210,
1262532,
1262533,
1271288,
1277748,
1277762,
1277764,
1277828,
1277829,
1277835,
1277836,
1288123,
1292443,
1300248,
1300249,
1300404,
1302574,
1302629,
},
["Apertura Arcana"] = {
38898,
190987,
},
["Escudo centelleante"] = {
38905,
40879,
},
["Aliento Arcano en cadena"] = {
38906,
},
["Poción de regeneración vil"] = {
38908,
38962,
},
["Haz verde: mano izquierda"] = {
38909,
},
["Debilidad vil"] = {
38910,
},
["Interferencia mental"] = {
38915,
},
["Inmunidad diplomática"] = {
38916,
239508,
239541,
241969,
},
["Detonar Teletransporte"] = {
38920,
},
["Dolor vil"] = {
38927,
},
["Maná vil"] = {
38929,
},
["Terrokar Free Webbed Creature"] = {
38949,
},
["Terokkar Free Webbed Creature ON QUEST"] = {
38950,
},
["Elixir de fuerza vil"] = {
38954,
38960,
},
["Poción de maná vil"] = {
38961,
},
["Drenaje de gas abisal"] = {
38966,
},
["Fel Reaver Repair"] = {
38968,
},
["Terremoto de esporas"] = {
38976,
},
["Spore Quake Effect"] = {
38977,
},
["Invoca a diablillo de Cresta del Crepúsculo"] = {
38980,
},
["Invocar visita demoníaca"] = {
38991,
},
["[DND]Keg Credit Trigger"] = {
38992,
},
["[DND]Green Eye Grog Credit"] = {
38996,
},
["[DND]Ripe Moonshine Credit"] = {
38997,
},
["[DND]Fermented Seed Beer Credit"] = {
38998,
},
["Derribo con esporas"] = {
39002,
},
["Desafío de la Horda"] = {
39010,
},
["Crear foco de hechizo de cadáver de Gorax"] = {
39012,
},
["Arremetida atrófica"] = {
39015,
},
["Ola de las Sombras"] = {
39016,
215047,
215058,
215089,
221205,
221206,
238650,
238652,
238653,
238654,
238655,
238656,
458873,
458874,
458875,
458876,
1222964,
1222965,
1281552,
1281553,
1281555,
1281557,
1283636,
1283638,
1283783,
},
["Dominación completa"] = {
39019,
},
["Infección inicial"] = {
39032,
},
["Explosión de fuerza"] = {
39039,
76522,
220067,
343225,
1266254,
},
["Abrir arqueta"] = {
39040,
},
["Infección rampante"] = {
39042,
},
["Kick Akuno"] = {
39043,
},
["Parásito de Santuario Serpiente"] = {
39044,
39053,
39057,
},
["Invocar parásito del Santuario Serpiente"] = {
39045,
},
["Galope"] = {
39075,
48768,
52268,
247149,
248456,
473552,
},
["Cristal de sombras profundas"] = {
39094,
},
["Crear máscara de gas de espada vil"] = {
39101,
},
["Activar señal de ánima abisal"] = {
39105,
},
["Summon Honor Hold Gryphon Brigadier North"] = {
39106,
},
["Summon Honor Hold Gryphon Brigadier Forge"] = {
39107,
},
["Summon Honor Hold Gryphon Brigadier Foothill"] = {
39108,
},
["Blue Smoke Spew"] = {
39113,
},
["Inestabilidad elemental"] = {
39114,
407947,
407965,
408095,
409677,
411127,
413162,
},
["Crear la Llave de la tempestad"] = {
39116,
},
["Transformación de Solarian"] = {
39117,
},
["Altar of Shadows Beam"] = {
39124,
},
["Invocar ácaros de bosque"] = {
39130,
},
["Invocar muchos poderes del bosque"] = {
39134,
},
["Drain World Tree Visual"] = {
39140,
},
["Drain World Tree Visual 2"] = {
39141,
},
["They Must Burn Blue Smoke Spewer"] = {
39143,
},
["La marca de Vashj"] = {
39145,
},
["Lanzar botella de zumo de naranja"] = {
39146,
},
["Lanzar botella de alquitrán"] = {
39147,
},
["Throw Blood Bottle"] = {
39148,
},
["Throw Frosty Bottle"] = {
39149,
},
["Lanzar botella al azar"] = {
39150,
39156,
},
["Lanzar 15 botellas"] = {
39151,
},
["Furia oscura"] = {
39153,
145995,
243111,
243113,
243114,
264874,
314309,
},
["Throw Acid Bottle"] = {
39154,
},
["Throw Grape Juice Bottle"] = {
39155,
},
["Ja'y's Stunning Shot"] = {
39157,
},
["Evergrove Druid Transform Druid"] = {
39158,
},
["Botarang"] = {
39159,
39160,
40742,
193829,
400756,
400758,
},
["Drop Totem"] = {
39161,
},
["[DND]Rescue Wyvern"] = {
39163,
},
["Ráfaga de ciclón de plumas"] = {
39166,
40324,
},
["Vertex Color Green"] = {
39168,
89510,
},
["Vertex Color Blue"] = {
39169,
39662,
},
["Golpes malévolos"] = {
39171,
83908,
},
["Restricción 50 m"] = {
39172,
},
["Bloqueador de Rotura de agua en modo de Fuego"] = {
39177,
},
["Rotura de agua"] = {
39178,
},
["Rilak el Redimido"] = {
39179,
},
["Flash Feathery Explosion Visual"] = {
39180,
},
["Cotorrilla"] = {
39181,
},
["Crear reliquia anacoreta"] = {
39183,
},
["Contrición de anacoreta"] = {
39184,
},
["[DND]Trigger Trap"] = {
39185,
},
["Antorcha Sha'tari"] = {
39189,
},
["Enviar venganza"] = {
39190,
},
["Enviar venganza a jugador"] = {
39202,
},
["Fel Spirit Visual"] = {
39205,
},
["Invocar espíritu vil"] = {
39206,
},
["Create Fei Fei Stash"] = {
39216,
},
["Trampa de tambor"] = {
39217,
},
["Baelmon Channeling (no duration)"] = {
39218,
},
["Cañón vil de la Puerta de la Muerte"] = {
39219,
},
["Artillería en el portal de distorsión"] = {
39221,
},
["Lanzallamas antidemonios"] = {
39222,
},
["Llamar a Rexxar"] = {
39223,
},
["Llamar a Sablecrín"] = {
39224,
},
["[DND]Sablemane's Teleport"] = {
39225,
},
["Varita de Soto Eterno"] = {
39226,
},
["Unstable Fel-Imp Transform"] = {
39227,
},
["Brújula Agussian"] = {
39228,
},
["Toque frío"] = {
39230,
},
["Tambor"] = {
39238,
39246,
1279933,
},
["Invocar dragón no-muerto"] = {
39239,
},
["Invocar a Zeppit"] = {
39242,
},
["Conseguir sangre de persecutor de distorsión"] = {
39244,
},
["Invocar a Hai'Shulud"] = {
39248,
},
["Invocar a Bufar"] = {
39251,
},
["Forma de dragón Negro"] = {
39255,
},
["Dustin's Undead Dragon Visual1"] = {
39256,
},
["Dustin's Undead Dragon Visual2"] = {
39257,
},
["Quest - Dustin's Undead Dragon Visual aura"] = {
39259,
},
["Rachas de viento"] = {
39261,
94582,
121282,
121284,
125318,
198134,
199446,
217148,
217149,
217152,
217159,
241776,
284197,
284198,
},
["Invocar a Misha"] = {
39269,
284462,
},
["Invocar can de cólera"] = {
39272,
},
["Transformación de can del Vacío"] = {
39275,
},
["Hellfire - The Exorcism, Barada commands"] = {
39277,
},
["Hellfire - The Exorcism, Barada falters"] = {
39278,
},
["Hellfire - The Exorcism, Jules threatens"] = {
39280,
},
["Death's Door North Warp-Gate Kill Credit Effect"] = {
39281,
},
["Death's Door South Warp-Gate Kill Credit Effect"] = {
39282,
},
["Hellfire - The Exorcism, Jules goes prone"] = {
39283,
},
["Hellfire - The Exorcism, Jules threatens, aura"] = {
39284,
},
["North Warp-Gate Master Kill Credit"] = {
39286,
},
["South Warp-Gate Master Kill Credit"] = {
39287,
},
["Verdugo de Kargath"] = {
39288,
39289,
39290,
},
["Quitar Verdugo de Kargath"] = {
39291,
},
["Hellfire - The Exorcism, Jules goes upright"] = {
39294,
},
["Hellfire - The Exorcism, Jules vomits, aura"] = {
39295,
},
["Hellfire - The Exorcism, Jules vomits"] = {
39296,
},
["Restricción 80 m"] = {
39299,
},
["Quest - The Exorcism Bubbling Slimer"] = {
39300,
},
["Flying Skull (DND)"] = {
39303,
},
["Hellfire - The Exorcism, Jules releases darkness, aura"] = {
39306,
},
["The Exorcism, Flying Skull Despawn"] = {
39307,
},
["Cosmetic A-52 Spotlight"] = {
39312,
},
["Finger of Death Coolup"] = {
39314,
},
["Talbuk de montar cobalto"] = {
39315,
},
["Talbuk de montar oscuro"] = {
39316,
},
["Talbuk de montar plateado"] = {
39317,
},
["Talbuk de montar canela"] = {
39318,
},
["Talbuk de montar blanco"] = {
39319,
},
["The Exorcism, Flying Skull attack"] = {
39320,
},
["Sanar a Barada"] = {
39322,
},
["Fin de la arena"] = {
39328,
},
["Refresco de casco de cohete"] = {
39330,
},
["Sesión de juego"] = {
39331,
},
["Karazhan - Ajedrez, Medivh hace trampas: Mano de Medivh, objetivo Horda"] = {
39338,
},
["Mano de Medivh"] = {
39339,
},
["Karazhan - Ajedrez, Medivh hace trampas: Furia de Medivh, objetivo Horda"] = {
39341,
},
["Karazhan - Chess, Medivh CHEAT: Hand of Medivh, Target Alliance"] = {
39342,
},
["Furia de Medivh"] = {
39343,
39345,
39383,
},
["Karazhan - Ajedrez, Medivh hace trampas: Furia de Medivh, objetivo Alianza"] = {
39344,
},
["Chispa ancestral"] = {
39349,
282620,
282622,
1290635,
},
["Tormenta atronadora"] = {
39365,
282411,
1299270,
1299271,
1299272,
1299273,
1311710,
1311711,
},
["Abalorios de oración"] = {
39371,
},
["Tejido de sombra helado"] = {
39372,
},
["Alivio de sombras"] = {
39373,
150550,
195591,
202440,
},
["[DND]Taunt Visual"] = {
39377,
},
["The Exorcism Lightning Cloud Bunny Visual"] = {
39380,
},
["The Exorcism Lightning Bunny Visual"] = {
39381,
},
["Llamas ardientes"] = {
39384,
90764,
151795,
155401,
233162,
244973,
244975,
326466,
326468,
421641,
441290,
469952,
1290870,
1295928,
1310667,
},
["Restricción 60 m"] = {
39386,
},
["Mover objetivo principal al que tenga mayor nivel de amenaza"] = {
39387,
},
["Board Visual"] = {
39390,
},
["Infección"] = {
39391,
353189,
360590,
},
["Golpe de infección"] = {
39393,
},
["Victory Visual Controller"] = {
39395,
},
["Restricción 100 m"] = {
39396,
},
["Karazhan - Chess: CLEAR BOARD more (DND)"] = {
39398,
},
["Is Square OCCUPIED (DND)"] = {
39399,
},
["Karazhan - Chess: Is Square OCCUPIED aura (DND)"] = {
39400,
},
["GAME OVER (DND)"] = {
39401,
},
["Golpe crítico aumentado 14"] = {
39418,
39433,
39486,
39545,
39548,
39884,
41041,
41561,
41643,
41670,
41772,
41784,
41862,
},
["Carga feral"] = {
39435,
61132,
61138,
79870,
87187,
209340,
257036,
418997,
419059,
},
["Llamas infernales y RdF"] = {
39437,
},
["Aura de la Cruzada"] = {
39438,
39440,
},
["Aura del cruzado"] = {
39439,
39441,
},
["Aura de cólera"] = {
39442,
39443,
1248449,
1248450,
},
["Aura de venganza"] = {
39444,
210323,
210324,
288624,
288638,
},
["Aura de locura"] = {
39446,
},
["Abalanzarse"] = {
39449,
43356,
54272,
55077,
61184,
64399,
65407,
65884,
75008,
83453,
99273,
115555,
116273,
116481,
117700,
119578,
119579,
125094,
125218,
125219,
129325,
129497,
133075,
133076,
144740,
147394,
147649,
147651,
149859,
161222,
161229,
162234,
187077,
187080,
190244,
203895,
206259,
206260,
213149,
215178,
215179,
218954,
218956,
226826,
226828,
233016,
233017,
239507,
241737,
241738,
241739,
241740,
241748,
241759,
241760,
242824,
242831,
244836,
244837,
246062,
250939,
250941,
251737,
251738,
251795,
251796,
252640,
252641,
253982,
253983,
256483,
256484,
256916,
260615,
275009,
275010,
286086,
286087,
294334,
301711,
301712,
307452,
308937,
309762,
309763,
318990,
323744,
327711,
330619,
330621,
339959,
347841,
347842,
350019,
350020,
369422,
369423,
369424,
373636,
374029,
377557,
377579,
393105,
393107,
393116,
393248,
393470,
393471,
393519,
423468,
423470,
444668,
445841,
445850,
446776,
467595,
472695,
1270407,
1314121,
1314122,
1314126,
1314128,
1327662,
},
["Zancaalta"] = {
39450,
},
["Reputación: +500 Bajo Arrabal"] = {
39456,
},
["Reputación: +500 Los Sha'tar"] = {
39457,
},
["Reputación: +500 Expedición de Cenarion"] = {
39460,
},
["Draenita de sombras velada"] = {
39466,
},
["Espesartita de llamas mortal"] = {
39467,
},
["Ojo de noche velado"] = {
39470,
},
["Topacio noble mortal"] = {
39471,
},
["Reputación: +500 El Consorcio"] = {
39474,
},
["Reputación: +500 Vigilantes del Tiempo"] = {
39475,
},
["Reputación: +500 Esporaggar"] = {
39476,
},
["Mala suerte"] = {
39477,
134624,
},
["Llamar a Salandria"] = {
39478,
},
["Llamar a Dornaa"] = {
39479,
},
["Baraja de Bendiciones"] = {
39480,
},
["Baraja de Tormentas"] = {
39481,
},
["Baraja de Furias"] = {
39483,
60404,
},
["Baraja de Locuras"] = {
39484,
},
["Odio de escarabajo de la cripta"] = {
39487,
},
["Poder Arcano anulador"] = {
39488,
},
["Estado de destierro azul/Forma de sombras"] = {
39490,
},
["Eliminar núcleos máculos"] = {
39495,
},
["Eliminar armas encantadas"] = {
39497,
39498,
39499,
39500,
39501,
39502,
39503,
39504,
},
["Golpe crítico aumentado 28"] = {
39509,
},
["Celeridad aumentada 10 p."] = {
39510,
},
["Sociópata"] = {
39511,
},
["OCW Create Blood Elf Orphan Whistle"] = {
39512,
},
["OCW Create Draenei Orphan Whistle"] = {
39513,
},
["Dientes de demosaurio"] = {
39516,
},
["Artimaña Lengua de Ceniza"] = {
39527,
42090,
},
["Rope Beam Base->Chest"] = {
39528,
},
["Explosión de tanque"] = {
39531,
},
["Exilio"] = {
39533,
},
["Invocar furia de tormenta"] = {
39534,
288440,
},
["Invocar espíritu feral"] = {
39535,
},
["Arrasar temp"] = {
39538,
},
["Bendición de O'ros"] = {
39542,
39826,
},
["Ignorado"] = {
39544,
62732,
69137,
226930,
296896,
},
["Sombreador (negro)"] = {
39551,
},
["Sacrificio de Olum"] = {
39552,
},
["Polen de cardo de Mantar"] = {
39558,
},
["OCW - Silvermoon Naaru Channel"] = {
39559,
},
["VIDEO Lobotomy"] = {
39560,
},
["QID 10886"] = {
39564,
},
["Estado en pie"] = {
39565,
},
["Teletransporte a la Sombra de Aran"] = {
39566,
39567,
},
["Cargar ira"] = {
39575,
},
["Vínculo de espíritu"] = {
39578,
139124,
173789,
173790,
197199,
197205,
198600,
263140,
1235070,
1235071,
},
["Luz de tormenta"] = {
39581,
39582,
},
["Cambiar dirección, izquierda"] = {
39583,
},
["Clip de Barrido con ala"] = {
39584,
},
["Invocar tótem Viento furioso"] = {
39586,
},
["Tótem ciclónico"] = {
39589,
151193,
151197,
265967,
},
["Repetidor de El Etereum"] = {
39596,
},
["Ver repetidor de El Etereum"] = {
39597,
},
["Agarrón del Sueño Esmeralda"] = {
39600,
39601,
},
["Espíritu de Clintar"] = {
39606,
},
["OCW Exodar 02 Summon Elementals 01"] = {
39607,
},
["OCW Exodar 02 Summon Elementals 02"] = {
39608,
},
["OCW Exodar 02 Summon Elementals 03"] = {
39611,
},
["OCW Exodar 02 Summon Elementals 04"] = {
39612,
},
["OCW Shattrath Summon Salandria"] = {
39614,
},
["OCW Shattrath Summon Dornaa"] = {
39617,
},
["Hechizo experimental de Brianna"] = {
39618,
},
["Invocar fantasma ogro"] = {
39620,
},
["Elixir de entereza sublime"] = {
39625,
39636,
},
["Elixir terráneo"] = {
39626,
39637,
},
["Elixir de sabiduría draénica"] = {
39627,
39638,
},
["Elixir de piel de hierro"] = {
39628,
39639,
},
["Apertura Cámara de Estasis de El Etereum Alfa"] = {
39629,
},
["Lanzar guja"] = {
39635,
39849,
64664,
64711,
69517,
69519,
120755,
120756,
120761,
121414,
132955,
135551,
135559,
135582,
136062,
185123,
186455,
188667,
189513,
189514,
189519,
189639,
190252,
190253,
190256,
192014,
192027,
193559,
193578,
195441,
196916,
200881,
204157,
204251,
211057,
211058,
211813,
213831,
216775,
216782,
216825,
220897,
224605,
224606,
244996,
244998,
271628,
273608,
273771,
275316,
275317,
285512,
285513,
286330,
289895,
289896,
290294,
337819,
346665,
393035,
424234,
1216595,
1222554,
1222555,
1222565,
1222720,
1222723,
1222967,
1270094,
1270746,
},
["Apertura de Camára de estasis de las Tumbas de Maná"] = {
39640,
},
["Inferno de las Sombras"] = {
39645,
39646,
},
["Invocar malignos de las Sombras"] = {
39649,
41159,
135511,
},
["Estado de destierro azul/Poder arcano"] = {
39650,
},
["Introducción de rodillas de Illidan"] = {
39656,
},
["QID 10977"] = {
39660,
},
["Vista de éter"] = {
39673,
},
["Apertura de la Cámara de Estasis de Shaffar"] = {
39677,
1270569,
},
["Detectar Vista de Kilrogg"] = {
39678,
},
["Invocar el Libro del Cuervo"] = {
39679,
},
["Invisibilidad de Sai'kkal"] = {
39680,
},
["Invocar tonque goblin"] = {
39681,
39682,
},
["Invocar tonque gnómico"] = {
39683,
39684,
},
["Forma de Rokkaram"] = {
39697,
},
["Detección de pulso del Templo Oscuro"] = {
39698,
},
["Regulador de flujo de batalla"] = {
39699,
},
["Probabilidad de golpear con hechizos aumentada 8"] = {
39702,
},
["Espinela carmesí llamativa"] = {
39705,
},
["Espinela carmesí delicada"] = {
39706,
},
["Wolpertinger"] = {
39709,
},
["Espinela carmesí luminosa"] = {
39711,
},
["Ojo de león sutil"] = {
39713,
},
["Espinela carmesí ostentosa"] = {
39714,
},
["Zafiro empíreo sólido"] = {
39715,
},
["Zafiro empíreo chispeante"] = {
39716,
},
["Zafiro empíreo tormentoso"] = {
39718,
},
["Ojo de león liso"] = {
39720,
},
["Zafiro empíreo rígido"] = {
39721,
},
["Ojo de león místico"] = {
39724,
},
["Amatista Cantosombrío soberana"] = {
39727,
},
["Amatista Cantosombrío cambiante"] = {
39728,
},
["Amatista Cantosombrío intemporal"] = {
39731,
},
["Piropiedra con inscripciones"] = {
39733,
},
["Piropiedra pujante"] = {
39734,
},
["Amatista Cantosombrío destellante"] = {
39736,
},
["Amatista Cantosombrío velada"] = {
39737,
},
["Piropiedra mortal"] = {
39738,
},
["Esmeralda de espuma marina regia"] = {
39739,
},
["Esmeralda de espuma marina radiante"] = {
39740,
},
["Amatista Cantosombrío purificada"] = {
39741,
},
["Esmeralda de espuma marina dentada"] = {
39742,
},
["Aumentar vista"] = {
39750,
},
["VIDEO AE Lobotomy"] = {
39758,
},
["Invocar elekk Juraluz"] = {
39782,
},
["Invocar halcón zancudo Arúspice"] = {
39783,
},
["Llamar a gavilán Cenarion"] = {
39793,
},
["Raya abisal de montar verde"] = {
39798,
},
["Raya abisal de montar roja"] = {
39800,
},
["Raya abisal de montar morada"] = {
39801,
},
["Raya abisal de montar plateada"] = {
39802,
},
["Raya abisal de montar azul"] = {
39803,
},
["Inmunidad a daño: Magia"] = {
39804,
},
["Red para gavilanes"] = {
39810,
},
["Inmunidad a daño: Fuego, Escarcha, Sombras, Naturaleza, Arcano"] = {
39811,
},
["Gavilán capturado"] = {
39812,
},
["Invocar múrloc A6"] = {
39813,
},
["Invocar múrloc A7"] = {
39814,
},
["Invocar múrloc A8"] = {
39815,
},
["Invocar múrloc A9"] = {
39816,
},
["Invocar múrloc A10"] = {
39817,
},
["Invocar múrloc B6"] = {
39818,
},
["Invocar múrloc B7"] = {
39819,
},
["Invocar múrloc B8"] = {
39820,
},
["Invocar múrloc B9"] = {
39821,
},
["Invocar múrloc B10"] = {
39822,
},
["OCW TOTE Whisper to Controller"] = {
39823,
},
["OCW Exodar 01 Whisper to Controller"] = {
39825,
},
["OCW Exodar 01 Cast Blessing of O'ros on Controller"] = {
39827,
},
["Luz de los naaru"] = {
39828,
39829,
39831,
39832,
41394,
151257,
183943,
183963,
184395,
189440,
189882,
189883,
189884,
189885,
189886,
189887,
189888,
196985,
222112,
222113,
222117,
222122,
},
["Crear Ojo de Haramad"] = {
39830,
},
["Sombra de vértice negra"] = {
39833,
},
["Vim'gol: Invocar tester de círculo de población A"] = {
39834,
},
["Espinazo de agujas"] = {
39835,
},
["Coz"] = {
39836,
158045,
158046,
181353,
},
["Espinazo empalador"] = {
39837,
69463,
79455,
},
["Invocar origen de gavilán (distante)"] = {
39840,
},
["Lluvia de Fuego (daño)"] = {
39842,
},
["Invocar huevo de kaliri monstruoso"] = {
39843,
},
["Carga explosiva de la Guardia del cielo"] = {
39844,
},
["Nuevo objetivo de glóbulo de agua"] = {
39848,
},
["Vim'gol: Invocar tester de círculo de población B"] = {
39851,
},
["Vim'gol: Invocar tester de círculo de población C"] = {
39852,
},
["Vim'gol: Invocar tester de círculo de población D"] = {
39853,
},
["Vim'gol: Invocar tester de círculo de población E"] = {
39854,
},
["Invocar lágrima de Azzinoth"] = {
39855,
},
["Activador de invocación de lágrima de Azzinoth"] = {
39856,
},
["Canal de invocación de lágrima de Azzinoth"] = {
39857,
},
["Juerguista invernal: draenei hembra"] = {
39858,
},
["Juerguista invernal: draenei macho"] = {
39859,
},
["Juerguista invernal: elfa de sangre"] = {
39860,
},
["Juerguista invernal: elfo de sangre"] = {
39861,
},
["Vim'gol: Invocar grimorio de Vim'gol el Vil"] = {
39862,
},
["Carga de Rizzle"] = {
39865,
41358,
},
["Invocar a Rizzle"] = {
39866,
},
["Copia de Restauración de salud"] = {
39867,
},
["Cólera desenjaulada"] = {
39869,
},
["Fuga de Rizzle"] = {
39871,
},
["Escudo de marea"] = {
39872,
221283,
},
["Retorno de la guja"] = {
39873,
},
["Penetración de hechizos mejorada 30"] = {
39875,
},
["Juerguista invernal: gnomo"] = {
39876,
},
["Juerguista invernal: gnoma"] = {
39877,
},
["Ráfaga de marea"] = {
39878,
224695,
224696,
224697,
224699,
224700,
286998,
305011,
356225,
356260,
397889,
1244650,
1244655,
},
["Esquivar aumentado 12"] = {
39880,
},
["Dar piedra lunar de Furia del Sur"] = {
39886,
},
["Comprobación de jugador de Rizzle"] = {
39887,
},
["Comprobación de jugador periódica (Rizzle)"] = {
39888,
},
["Rizzle se rinde"] = {
39889,
},
["Grulloc: Invocar cofre de calavera de dragón de Grulloc"] = {
39890,
},
["Maggoc: Invocar cofre del tesoro de Maggoc"] = {
39891,
},
["Cableado de fusibles"] = {
39895,
},
["Slaag: Invocar cofre estándar de Slaag"] = {
39898,
},
["Trampa de Rizzle"] = {
39899,
},
["Trampa de Escarcha de Rizzle"] = {
39900,
39902,
},
["Invocar can de guerra de montar"] = {
39906,
},
["Invocar a Carga profunda de Rizzle"] = {
39907,
},
["Explosión ocular"] = {
39908,
40017,
40018,
78027,
184936,
184939,
184940,
224284,
224895,
358302,
359359,
1239510,
1243769,
1243772,
1243774,
1243777,
1246923,
1269800,
},
["Skulloc: Invocar cofre de alma de Skulloc"] = {
39909,
},
["Orden de Aterratrols"] = {
39911,
},
["Liberación de Carga profunda periódica"] = {
39912,
},
["Fervor de Nazgrel"] = {
39913,
},
["Asustar fanstasma Moledor de Almas"] = {
39914,
},
["Carga de Xi'ri"] = {
39915,
},
["Soulgrinder Ghost Transform"] = {
39916,
},
["Soulgrinder Ritual Visual ( in progress)"] = {
39918,
},
["Canal de vigía Elaira"] = {
39919,
},
["Soulgrinder Ritual Visual ( beam)"] = {
39920,
},
["Vim'gol: Haz de pentagrama"] = {
39921,
},
["Rigor virtuoso"] = {
39928,
},
["Haz guarian de Terokkar 1"] = {
39930,
},
["Ojo del testigo"] = {
39932,
},
["Soulgrinder Ritual Visual (bunny)"] = {
39936,
},
["Hogar dulce hogar"] = {
39937,
},
["Guardian Beam TEST 1"] = {
39938,
},
["TEST Guardian Beam 2"] = {
39939,
},
["TEST Guardian Beam 3"] = {
39940,
},
["Soulgrinder Ritual Visual (Shadowform 1)"] = {
39943,
},
["Soulgrinder Ritual Visual (Shadowform 2)"] = {
39944,
},
["Soulgrinder Ritual Visual (Shadowform 3)"] = {
39946,
},
["Soulgrinder Ritual Visual (Shadowform 4)"] = {
39947,
},
["Lanzar espinazo"] = {
39948,
69466,
},
["Trance de ola"] = {
39950,
},
["Soulgrinder Ritual Visual (Shadowform test)"] = {
39951,
},
["Portal de otro mundo"] = {
39952,
},
["Canto de batalla de A'dal"] = {
39953,
},
["Abanico de hojas"] = {
39954,
153757,
189452,
189609,
195783,
246147,
279030,
284945,
289818,
1291385,
},
["Chirrido monstruoso"] = {
39955,
},
["Crear espinazo de Naj'entus"] = {
39956,
},
["Aumentar daño crítico 3%"] = {
39957,
},
["Presteza de fuego celeste"] = {
39958,
39959,
},
["Diamante de tormenta de tierra incansable"] = {
39961,
},
["Diamante de fuego celeste del trueno"] = {
39963,
},
["Granada de Escarcha"] = {
39965,
39973,
},
["Kael'thas derrotado"] = {
39966,
},
["Deflagración de espinazo de agujas"] = {
39968,
},
["Kaliri monstruoso periódico"] = {
39969,
},
["Comprobación de agro de kaliri monstruoso"] = {
39970,
},
["Cebos explosivos helados"] = {
39971,
},
["Monstrous Kaliri Aggro Dummy"] = {
39972,
},
["Soulgrinder Ritual Visual (Smashed)"] = {
39974,
},
["Quitar Espinazo empalador"] = {
39977,
},
["Dios Cuervo invoca haces"] = {
39978,
},
["Legion Ring - Spawn Lightning"] = {
39979,
},
["Barril de cerveza ogra de Filospada"] = {
39980,
},
["Golpe aumentado 20"] = {
39982,
41678,
41679,
41749,
},
["Legion Ring - Charm - North 01 (Possess)"] = {
39985,
},
["Invocar aliado Ala Abisal"] = {
39986,
},
["Descarga de relámpagos roja"] = {
39990,
51802,
},
["Cuatro dragones: aura periódica"] = {
39991,
},
["Objetivo espinazo de agujas"] = {
39992,
},
["Simon Game START timer, (DND)"] = {
39993,
},
["Bajar de Skettis"] = {
39994,
},
["Cuatro dragones: Dummy to Dragon"] = {
39995,
},
["Muñeco 40m"] = {
39996,
},
["Botas de almas encadenadas"] = {
39997,
},
["Cuatro dragones: bajarse"] = {
39998,
},
["Simon Game Button Pressed"] = {
39999,
},
["Grebas de almas encadenadas"] = {
40001,
},
["Guardarrenes de almas encadenadas"] = {
40002,
},
["Mocasines de alma redimida"] = {
40003,
},
["Guardamuñecas de alma redimida"] = {
40004,
},
["Musleras de alma redimida"] = {
40005,
},
["Cincho de alma redimida"] = {
40006,
},
["Eco obsidiano"] = {
40011,
},
["Zapatillas de guarda de almas"] = {
40020,
},
["Brazales de guarda de almas"] = {
40021,
},
["Cuatro dragones: comprobar agro"] = {
40022,
},
["Leotardos de guarda de almas"] = {
40023,
},
["Faja de guarda de almas"] = {
40024,
},
["Fuego demoníaco"] = {
40029,
40030,
224896,
224897,
270481,
1232612,
1232640,
1232641,
1232701,
1232704,
},
["Birth - No Visual (Instant Spawn)"] = {
40031,
},
["Aliento ígneo"] = {
40032,
43207,
90067,
90068,
128468,
128469,
128470,
128471,
164758,
164759,
164791,
164792,
191691,
191696,
236183,
},
["Zuecos de acero de sombras"] = {
40033,
},
["Brazales de acero de sombras"] = {
40034,
},
["Grebas de acero de sombras"] = {
40035,
},
["Faja de acero de sombras"] = {
40036,
},
["Simon Game Pre-game timer"] = {
40041,
},
["Introspección"] = {
40055,
40165,
40166,
40167,
307531,
},
["Cañón vil de derribo: elegir loc"] = {
40056,
},
["Cosmetic - Legion Ring Green Lightning (Thick)"] = {
40057,
},
["Vaso de precipitados detonante"] = {
40059,
},
["Fin de la Noche"] = {
40060,
},
["Simon Game Visual - Good Press"] = {
40063,
},
["Represalia apexis"] = {
40065,
},
["Punzada de relámpagos"] = {
40066,
40067,
40072,
138019,
138067,
138109,
197141,
225089,
},
["Legion Ring - Infernal Transform"] = {
40069,
},
["Cosmetic - Legion Ring Green Matter"] = {
40071,
},
["Fuego antiaéreo vil"] = {
40075,
41603,
},
["Espuela eléctrica"] = {
40076,
},
["Spray debilitador"] = {
40079,
},
["Voz retumbante"] = {
40080,
202743,
},
["Liberar amigo"] = {
40081,
},
["Marca de arponero"] = {
40084,
},
["Enfocado"] = {
40085,
50660,
134080,
134220,
134230,
174719,
194289,
221589,
233959,
267919,
431865,
458322,
458489,
473982,
473984,
},
["Invocar géiser"] = {
40091,
75722,
},
["Invocar canal"] = {
40094,
},
["Invocar a Dios Cuervo"] = {
40098,
},
["Baba inmunda"] = {
40099,
},
["Ola aplastante"] = {
40100,
55909,
57652,
68828,
78802,
79539,
191900,
191902,
191919,
232827,
236549,
240759,
257885,
257887,
257890,
276283,
276289,
1299256,
1299257,
},
["Nova de fango"] = {
40102,
40103,
40104,
228390,
},
["Fusionar"] = {
40106,
54269,
54878,
69889,
125708,
152863,
189060,
189065,
189066,
232991,
451589,
451591,
462941,
},
["Cosmetic - Legion Ring Fel Impact"] = {
40108,
},
["Knockdown Fel Cannon: The Bolt"] = {
40109,
},
["Knockdown Fel Cannon: Trigger"] = {
40110,
},
["Knockdown Fel Cannon: The Aggro bunny"] = {
40111,
},
["Knockdown Fel Cannon: The Aggro Check"] = {
40112,
},
["Knockdown Fel Cannon: The Aggro Check Aura"] = {
40113,
},
["Copia de Tótem emanador de lava"] = {
40116,
},
["Erupción volcánica"] = {
40117,
40276,
151698,
152495,
152499,
152599,
152600,
152601,
152612,
166920,
166940,
166941,
166942,
166943,
176134,
193846,
193849,
300907,
390159,
390230,
392508,
392509,
392510,
392513,
392514,
396741,
396746,
1243604,
1243606,
1243612,
1243622,
1243623,
1244198,
1244200,
1244404,
},
["Géiser volcánico"] = {
40118,
42052,
42055,
193847,
193848,
193861,
405147,
405148,
},
["Knockdown Fel Cannon: The Aggro Burst"] = {
40119,
},
["Forma de vuelo presto (pasivo)"] = {
40121,
40122,
},
["Forma de vuelo presto"] = {
40123,
96563,
97723,
100202,
100203,
100204,
100205,
100537,
},
["Puñetazo de arrabio"] = {
40126,
163762,
163763,
289512,
358466,
},
["Canal de Tranquilidad de Morthis"] = {
40128,
},
["Invocar Elemental de Aire"] = {
40129,
51475,
},
["Copia de Sudario de la muerte"] = {
40131,
},
["Invocar Elemental de Arcano"] = {
40134,
},
["Barco"] = {
40140,
278867,
279481,
},
["Legion Ring - Fel Imp Transform"] = {
40143,
},
["Cosmetic - Legion Ring Green Lightning"] = {
40146,
},
["Torrente de roca"] = {
40147,
},
["ZingTemp"] = {
40152,
},
["Ping de área (fantasma)"] = {
40153,
},
["Hechizo de montura antiguo"] = {
40154,
},
["Esencia de viento"] = {
40156,
273532,
},
["Lanza de Espíritu"] = {
40157,
128192,
128194,
},
["Cosmetic - Visual Shell Shield"] = {
40158,
},
["crystal man visual"] = {
40159,
},
["Lanzar bomba"] = {
40160,
52064,
59059,
69367,
69435,
71024,
84467,
84468,
88264,
89892,
127329,
132995,
146364,
159966,
180034,
180035,
180037,
180094,
184542,
184745,
184746,
194441,
208005,
255431,
265705,
273204,
274201,
275557,
282710,
346683,
346684,
412254,
412258,
412259,
414401,
414422,
414507,
419743,
419867,
465750,
1250502,
1295797,
1317885,
},
["Bombing Run: Explosion Visual"] = {
40162,
},
["Invocar fetiche"] = {
40164,
},
["Simon Game START, red"] = {
40169,
},
["Simon Game START, blue"] = {
40170,
},
["Simon Game START, green"] = {
40171,
},
["Simon Game START, yellow"] = {
40172,
},
["Crear piedra lunar imbuida de esencia"] = {
40173,
},
["Cadenas del Espíritu"] = {
40175,
},
["Simon Game pre-game Begin, blue"] = {
40176,
},
["Simon Game pre-game Begin, green"] = {
40177,
},
["Simon Game pre-game Begin, red"] = {
40178,
},
["Simon Game pre-game Begin, yellow"] = {
40179,
},
["Bombing Run: Summon Bombing Run Target Dummy"] = {
40181,
},
["Bombing Run: Summon Bombing Run Explosion Dummy"] = {
40182,
},
["Alarido paralizante"] = {
40184,
},
["Summon Blossom Move Target"] = {
40186,
},
["Esencia de agua"] = {
40187,
},
["Invocar flor de fatalidad"] = {
40188,
},
["Esencia de tierra"] = {
40189,
},
["Esencia de Fuego"] = {
40190,
397428,
409679,
411289,
411290,
},
["Legion Ring - Knockback"] = {
40191,
},
["Cenizas de Al'ar"] = {
40192,
},
["Bombing Run: Invisibility"] = {
40194,
},
["Bombing Run: See Invisibility"] = {
40195,
},
["Bombing Run: Hunter's Mark"] = {
40196,
},
["Bombing Run: On Quest Accept"] = {
40197,
},
["Bombing Run: On Quest Complete"] = {
40198,
},
["OCW Aeris Landing Whisper to Controller"] = {
40201,
},
["OCW COT Alliance Whisper to Controller 01"] = {
40203,
},
["OCW Sporeggar Whisper to Controller"] = {
40204,
},
["OCW TOTE Whisper to Controller 01"] = {
40205,
},
["OCW Silvermoon Whisper to Controller 01"] = {
40206,
},
["OCW Silvermoon Whisper to Controller 02"] = {
40207,
},
["OCW Silvermoon Whisper to Controller 03"] = {
40208,
},
["Transformación de Draco abisal"] = {
40209,
},
["OCW Silvermoon Whisper to Controller 04"] = {
40210,
},
["Draco abisal Faucedraco"] = {
40212,
},
["OCW COT Horde Whisper to Controller 01"] = {
40213,
},
["Ilusión Faucedraco"] = {
40214,
40215,
40216,
42016,
},
["OCW COT Horde Whisper to Controller 02"] = {
40217,
},
["OCW COT Alliance Whisper to Controller 02"] = {
40218,
},
["Torbellino poderoso"] = {
40219,
},
["Machaque con escudo"] = {
40222,
60897,
60899,
62332,
62420,
151010,
155575,
158658,
203360,
204041,
204311,
204312,
204313,
204319,
241774,
345109,
345188,
345189,
1217857,
},
["Clintar - Periodic Agro"] = {
40223,
},
["Clintar Agro Pulse"] = {
40224,
},
["OCW Auchindoun Whisper to Controller 01"] = {
40233,
},
["OCW Auchindoun Summon Adventurer"] = {
40234,
},
["OCW Auchindoun Summon Portal"] = {
40235,
},
["Protección del halcón"] = {
40237,
},
["Poder Triune"] = {
40238,
},
["Espíritu de águila"] = {
40240,
},
["Velocidad del Halcón"] = {
40241,
},
["Sombras aplastantes"] = {
40243,
131704,
170751,
200026,
200027,
200028,
200066,
200069,
219106,
224613,
224615,
249075,
},
["Simon Game - Visual - Button Push, Blue"] = {
40244,
},
["Simon Game - Visual - Button Push, Green"] = {
40245,
},
["Simon Game - Visual - Button Push, Red"] = {
40246,
},
["Simon Game - Visual - Button Push, Yellow"] = {
40247,
},
["Legion Ring - Fel Hound Transform"] = {
40249,
},
["Duración mejorada"] = {
40250,
},
["Sombra de muerte"] = {
40251,
179864,
179865,
182135,
182137,
182141,
186635,
449638,
449858,
},
["OCW Auchindoun Whisper to Controller 02"] = {
40252,
},
["Llama de arrabio"] = {
40253,
40255,
40263,
40265,
40980,
83508,
94644,
},
["Cosmetic - Legion Ring Immunity"] = {
40254,
},
["Supersalto"] = {
40262,
40493,
40678,
46979,
},
["Venganza espiritual"] = {
40268,
},
["Gafas cacharráticas frenéticas"] = {
40274,
},
["OCW Aeris Landing On Quest Check"] = {
40277,
},
["OCW Not On Quest Override"] = {
40278,
},
["Boss Shadow Portal State"] = {
40280,
},
["Simon Game pre-game Begin, blue aura"] = {
40281,
},
["Inmune a Poseer espíritu"] = {
40282,
},
["Simon Game END, blue"] = {
40283,
},
["Simon Game END, green"] = {
40284,
},
["Simon Game END, red"] = {
40285,
},
["Simon Game END, yellow"] = {
40286,
},
["Simon Game pre-game Begin, green aura"] = {
40287,
},
["Simon Game pre-game Begin, red aura"] = {
40288,
},
["Simon Game pre-game Begin, yellow aura"] = {
40289,
},
["OCW Auchindoun On Quest Check"] = {
40294,
},
["OCW Dark Portal Alliance On Quest Check"] = {
40295,
},
["OCW Exodar 01 On Quest Check"] = {
40296,
},
["OCW COT Alliance On Quest Check"] = {
40297,
},
["OCW Exodar 02 On Quest Check"] = {
40298,
},
["OCW Sporeggar On Quest Check"] = {
40299,
},
["OCW Dark Portal Horde On Quest Check"] = {
40300,
},
["OCW TOTE On Quest Check"] = {
40301,
},
["OCW Silvermoon On Quest Check"] = {
40302,
},
["Hechizo bomba"] = {
40303,
},
["OCW COT Horde On Quest Check"] = {
40304,
},
["Campo de estasis"] = {
40306,
40307,
40835,
40951,
223154,
223160,
224487,
241678,
241679,
241683,
249180,
255119,
255120,
},
["Forma de piedra de espíritu"] = {
40308,
},
["Poseer demonio"] = {
40309,
},
["Vibraciones apexis (Misión)"] = {
40310,
},
["Apexis Emanations (Quest)"] = {
40311,
},
["Esclarecimiento apexis"] = {
40312,
40626,
},
["Legion Ring - Player Force-Cast North 01"] = {
40313,
},
["Salva de espíritu"] = {
40314,
180093,
180098,
182689,
},
["Suertudo"] = {
40319,
40405,
59125,
160454,
259792,
389402,
},
["Ciclón de plumas"] = {
40321,
43120,
97835,
},
["Escudo de espíritu"] = {
40322,
114414,
130679,
256716,
1309105,
1309106,
},
["Golpe de espíritu"] = {
40325,
48423,
59304,
61193,
129883,
1241575,
1241578,
1241587,
},
["Ensamblaje enigmático"] = {
40326,
},
["Atrofia"] = {
40327,
206904,
206909,
},
["Cantata de Vim'gol"] = {
40328,
},
["Sensor de grito de demostración"] = {
40329,
},
["Reducción de daño"] = {
40330,
},
["Nova azul"] = {
40333,
},
["Golpes de las Sombras"] = {
40334,
126209,
166881,
166911,
169042,
169043,
169044,
169063,
169064,
170107,
170981,
170982,
176512,
181261,
181263,
181264,
221196,
222891,
224538,
224539,
1266104,
1292226,
1296035,
1296051,
1296056,
1296057,
},
["Llegada del aventurero"] = {
40337,
},
["Invocar águila"] = {
40338,
273196,
},
["Forzar objetivo a invocar Cuervo"] = {
40339,
},
["Legion Ring - Tractor Beam"] = {
40341,
},
["Marca de los Faucedraco"] = {
40346,
40348,
},
["Talbuk Tagging Credit"] = {
40347,
},
["Peste corruptora"] = {
40349,
40350,
40351,
},
["OCW Auchindoun Whisper to Controller 03"] = {
40352,
},
["Ralentización cuerpo a cuerpo"] = {
40353,
},
["Amplificación de daño: Arcano y Naturaleza"] = {
40355,
},
["Furia de los Faucedraco"] = {
40356,
},
["Legion Ring - Character Invis and Immune"] = {
40357,
},
["Martillo de muerte"] = {
40358,
},
["Simon Game END timer (DND)"] = {
40359,
},
["Dark Portal - Summon Horde Soldier"] = {
40360,
},
["Dark Portal - Summon Alliance Soldier"] = {
40361,
},
["Simon Game START timer, Force Periodic"] = {
40362,
},
["Sendor de Raíces enredadoras"] = {
40364,
},
["Señal al maestro"] = {
40365,
},
["Marca de Anzu"] = {
40366,
},
["Explosión giratoria"] = {
40367,
},
["Vórtice abisal"] = {
40368,
86262,
192421,
},
["Children's Week Force Master to Cast"] = {
40369,
},
["Summon Soldier Trigger (horde)"] = {
40371,
},
["Trigger Creature Special"] = {
40373,
40399,
},
["Legion Ring - Shield Defense Beam"] = {
40380,
},
["Legion Ring - Death Beam"] = {
40381,
},
["Legion Ring - Charm - North 02 (Possess)"] = {
40382,
},
["Legion Ring - Player Force-Cast North 02"] = {
40383,
},
["Simon Game On/Off Switch Clicked (DND) unused"] = {
40384,
},
["Resistencia a Aturdir aumentada +10%"] = {
40386,
},
["Simon Game - Visual - Game Start"] = {
40387,
},
["Signal to Master (Alliance)"] = {
40388,
},
["Descuento de cuervo"] = {
40389,
},
["Summon Soldier Trigger (Alliance)"] = {
40390,
},
["Simon Game - Visual - Game Tick"] = {
40391,
},
["Brasas de Azzinoth"] = {
40393,
244190,
244193,
},
["Llamar a gavilán"] = {
40397,
},
["Demon Transform 2"] = {
40398,
},
["Canal de alma de sombras"] = {
40401,
},
["Meditación profunda"] = {
40402,
193754,
},
["Invocar Maiev"] = {
40403,
},
["Legion Ring - Enter Stage N02"] = {
40404,
},
["Crear moneda de la fortuna"] = {
40406,
},
["Escudo tanque de Illidan"] = {
40407,
},
["Irrompible"] = {
40408,
244292,
244293,
457468,
457473,
},
["Acabar con Maiev"] = {
40409,
},
["Fijado"] = {
40415,
40893,
49029,
140306,
152838,
198162,
202480,
207168,
213205,
218368,
314731,
344767,
344768,
403749,
403778,
412447,
1299209,
1299211,
},
["Ira fijada"] = {
40416,
},
["Rociador de huesos"] = {
40419,
},
["Llamada al rebaño"] = {
40427,
},
["Falla de distorsión"] = {
40433,
211884,
},
["Simon Game - Visual - Level Start"] = {
40436,
},
["Simon Game - Visual - Game Failed"] = {
40437,
},
["Priest Tier 6 Trinket"] = {
40438,
},
["Legion Ring - Stage 1 Failure Instakill"] = {
40439,
},
["Bendición divina"] = {
40440,
},
["Cólera divina"] = {
40441,
41472,
406872,
},
["Druid Tier 6 Trinket"] = {
40442,
},
["Abalorio cuerpo de tanque del Templo Oscuro"] = {
40444,
},
["Bendición de Remulos"] = {
40445,
},
["Canal de alma de Akama"] = {
40447,
},
["Melee Instakill"] = {
40450,
},
["Bendición de Cenarius"] = {
40452,
193127,
194205,
194207,
194240,
238026,
420830,
},
["Asustar"] = {
40454,
221146,
},
["Vigor de protector"] = {
40456,
40464,
244189,
},
["Warrior Tier 6 Trinket"] = {
40458,
},
["Sangre de Fuego"] = {
40459,
},
["Rogue Tier 6 Trinket"] = {
40460,
},
["Legion Ring - Felhound Transform"] = {
40462,
},
["Shaman Tier 6 Trinket"] = {
40463,
},
["Añojo envenenado"] = {
40468,
},
["Paladin Tier 6 Trinket"] = {
40470,
},
["Luz duradera"] = {
40471,
272072,
272073,
},
["Sentencia duradera"] = {
40472,
},
["Defensor Lengua de Ceniza"] = {
40474,
},
["Abalorio cuerpo a cuerpo del Templo Oscuro"] = {
40475,
},
["Invocar hechicero Lengua de Ceniza"] = {
40476,
},
["Golpe enérgico"] = {
40477,
},
["Warlock Tier 6 Trinket"] = {
40478,
},
["Legion Ring - Mo'arg Transform"] = {
40479,
},
["Poder de la Lengua de Ceniza"] = {
40480,
},
["Herida acídula"] = {
40481,
40484,
184846,
184847,
229035,
},
["Mage Tier 6 Trinket"] = {
40482,
},
["Perspicacia de la Lengua de Ceniza"] = {
40483,
},
["Hunter Tier 6 Trinket"] = {
40485,
},
["Eyectar"] = {
40486,
40597,
166001,
185579,
197224,
251541,
264129,
280167,
287515,
288184,
291909,
298764,
298974,
300874,
300929,
301741,
302287,
304096,
304197,
333219,
361385,
363107,
370335,
401690,
464717,
470257,
1221283,
},
["Objetivo mortal"] = {
40487,
165530,
190449,
271854,
271855,
},
["Melee Instakill 2"] = {
40489,
},
["Reacción resonante"] = {
40490,
40942,
40982,
},
["Golpe desconcertante"] = {
40491,
},
["Simon Game, switched ON"] = {
40494,
},
["Simon Game, switched OFF"] = {
40495,
},
["Embate de caos"] = {
40496,
84108,
197599,
},
["Carga de caos"] = {
40497,
},
["Legion Ring - Cancel Character Invis and Immune"] = {
40498,
},
["Simon Game, switched ON, enable Off switch"] = {
40499,
},
["Simon Game - Create Bunny"] = {
40502,
},
["Transferencia de Posesión"] = {
40503,
41962,
},
["Forma de demonio"] = {
40506,
74885,
},
["Cosmetic - Legion Ring - Shivan Stasis"] = {
40507,
},
["Aliento de ácido vil"] = {
40508,
40595,
},
["Cancel Grasp of the Emerald Dream"] = {
40509,
},
["Demon Transform 3"] = {
40510,
},
["Demon Transform 1"] = {
40511,
},
["Simon Game, switched ON, disable Off switch"] = {
40512,
},
["Collar de las profundidades"] = {
40514,
},
["Bajar de draco abisal"] = {
40517,
},
["Encadenar alma"] = {
40520,
170402,
305321,
321005,
321006,
321010,
321952,
},
["Legion Ring - Player Force-Cast North 03"] = {
40521,
},
["Legion Ring - Enter Stage N03"] = {
40522,
},
["Legion Ring - Charm - North 03 (Possess)"] = {
40523,
},
["Invocar a Insidion"] = {
40524,
},
["Granada de Escarcha de Rizzle"] = {
40525,
},
["Imp in a Bottle (say)"] = {
40526,
},
["Diablillo en botella"] = {
40527,
},
["Imp in a Bottle (creature)"] = {
40528,
},
["Picnic"] = {
40530,
},
["Revés de cardo de Mantar"] = {
40532,
},
["Imp in a Bottle (specical case... NOT!)"] = {
40533,
},
["Legion Ring - Beholder Transform"] = {
40534,
},
["Imp in a Bottle (specical case... Rogue)"] = {
40537,
},
["Imp in a Bottle (special case... Rogue Sound)"] = {
40539,
},
["Armadura alabeada"] = {
40542,
54919,
156766,
},
["Crecimiento profano"] = {
40545,
},
["Interrumpir Crecimiento profano"] = {
40547,
},
["Crear foco de cristal cargado"] = {
40548,
},
["Plátanos"] = {
40549,
},
["Lanzar granada periódica"] = {
40553,
},
["Aura de ataque volador"] = {
40557,
},
["Ogrela Transform Buff"] = {
40559,
},
["Arremetida castigadora"] = {
40560,
190300,
339444,
340043,
457854,
},
["Frasco inestable del bandido"] = {
40567,
40577,
40579,
},
["Frasco inestable del anciano"] = {
40568,
40582,
},
["Géiser vil"] = {
40569,
40591,
40593,
179427,
187997,
188000,
197217,
197221,
197374,
197375,
197376,
200680,
200683,
205091,
205092,
218823,
218872,
221178,
221179,
239559,
250266,
250267,
252482,
252483,
},
["Aura de Kronk"] = {
40570,
},
["Frasco inestable de la bestia"] = {
40572,
40580,
},
["Frasco inestable del médico"] = {
40573,
40586,
},
["Sombrilla de picnic"] = {
40574,
},
["Frasco inestable del soldado"] = {
40575,
40587,
},
["Frasco inestable del hechicero"] = {
40576,
40588,
40763,
},
["Tromba oscura"] = {
40585,
133343,
133344,
},
["Granada de Escarcha de Rizzle (auto)"] = {
40590,
},
["Choque de guerra"] = {
40592,
},
["Ira vil"] = {
40594,
40604,
40617,
46787,
184358,
184360,
184363,
241932,
241933,
1214922,
},
["Velocidad de nado (auto)"] = {
40596,
},
["Machaque arqueado vil"] = {
40599,
},
["Furia"] = {
40601,
40845,
67671,
82032,
97235,
98719,
122754,
143734,
144588,
184359,
198010,
226694,
234392,
238595,
243157,
257559,
284267,
288015,
305773,
306942,
350580,
351670,
351672,
},
["Provocar a Gurtogg"] = {
40603,
},
["Cosmetic - Legion Ring - Eredar Pre-Gate Beam"] = {
40605,
},
["Objetivo de Géiser vil"] = {
40606,
},
["Cosmetic - Legion Ring Purple Lightning"] = {
40608,
},
["Willy"] = {
40613,
40619,
40663,
},
["Egbert"] = {
40614,
40669,
40670,
},
["Consumir foco de cristal cargado"] = {
40615,
},
["Ira vil 2"] = {
40616,
},
["Insignificancia"] = {
40618,
},
["Salto negativo"] = {
40622,
},
["Vibraciones apexis"] = {
40623,
},
["Presteza"] = {
40624,
40627,
40628,
118442,
133970,
158689,
158690,
170968,
178650,
191644,
253065,
263975,
275162,
276265,
359016,
424468,
},
["Emanaciones apexis"] = {
40625,
},
["Invocar a Gezzarak la Cazadora"] = {
40632,
},
["Cacahuete"] = {
40634,
},
["Gezzarak Trigger"] = {
40635,
},
["Enfoque de Willy"] = {
40638,
},
["Haz Arcano"] = {
40639,
51021,
178632,
178636,
199802,
200635,
222438,
225826,
247718,
247734,
300297,
300363,
301891,
314394,
374150,
385745,
396545,
398667,
1214224,
1282050,
1282051,
},
["Invocar a Karrog"] = {
40640,
},
["Karrog Trigger"] = {
40641,
},
["Invocar estridador oscuro Akkarai"] = {
40642,
},
["Darkscreecher Akkarai Trigger"] = {
40643,
},
["Invocar a Vakkiz la Furia del Viento"] = {
40644,
},
["Vakkiz the Windrager Trigger"] = {
40645,
},
["Cosmetic - Legion Ring Eredar Lightning"] = {
40646,
},
["Legion Ring - Wrath Hound Transform"] = {
40648,
},
["Barril de café ogro muy fuerte"] = {
40651,
},
["Bengala de la Guardia del cielo"] = {
40655,
40656,
45039,
},
["Llamas ancestrales"] = {
40657,
138015,
391158,
391743,
},
["Vacío de carga de cristal"] = {
40660,
},
["Comprobación de foco de cristal cargado"] = {
40661,
},
["Tiempo de reutilización: criatura especial 1 (60 s)"] = {
40662,
},
["Mostachia"] = {
40667,
40668,
},
["Legion Ring - Fel Cannon Transform"] = {
40673,
},
["Recrear trabajo"] = {
40674,
106508,
327198,
},
["Construir cañón vil portátil"] = {
40675,
},
["Construir cebo de cañón vil portátil"] = {
40676,
},
["Invocar a Alafuria"] = {
40681,
},
["Invocar a Obsidia"] = {
40682,
},
["Vagoneta"] = {
40684,
52406,
266500,
420283,
420284,
423363,
423364,
423365,
423366,
423367,
423509,
423520,
423521,
423527,
423605,
438998,
},
["Golpe de las Sombras"] = {
40685,
66134,
66135,
66379,
82362,
97676,
126210,
169634,
176510,
177117,
186967,
189526,
189537,
189641,
200331,
200333,
200555,
206459,
206460,
222889,
225184,
226091,
243960,
253323,
253324,
255861,
257644,
283442,
313994,
404415,
407796,
407797,
407801,
407856,
408160,
443162,
461814,
1253316,
1254236,
1254935,
1261726,
1264748,
1296054,
1296055,
},
["5% de resistencia al aturdimiento"] = {
40691,
40706,
},
["Transformar babosa superior"] = {
40692,
},
["Jaula"] = {
40693,
40760,
40761,
308290,
},
["Cage Trap - Summon"] = {
40694,
},
["Enjaulado"] = {
40695,
40696,
40697,
40698,
40699,
40700,
40701,
40702,
40703,
40704,
40707,
40708,
40709,
40710,
40711,
40712,
40713,
1270668,
},
["Atontado y confuso"] = {
40714,
},
["Legion Ring - Shield Breach"] = {
40715,
},
["Invocar a Desgarro Oscuro"] = {
40716,
},
["Voluntad del dios arakkoa"] = {
40722,
},
["El Elegido"] = {
40726,
164863,
220803,
220807,
220839,
220840,
},
["Salto helado"] = {
40727,
258675,
258677,
258678,
},
["Aluvión furioso"] = {
40728,
124182,
124183,
124186,
124187,
124192,
200753,
200755,
368406,
368408,
},
["Reflejos realzados"] = {
40729,
64937,
401474,
1292198,
},
["Perro y vago"] = {
40732,
},
["Ethereal Ring Cannon: Cannon Aura"] = {
40734,
},
["Desafiante y enfurecido"] = {
40735,
},
["Legion Ring - Shield Destroyed"] = {
40738,
},
["Sombras ardientes"] = {
40739,
403779,
404722,
404724,
405868,
426734,
426735,
},
["Golpe de caos"] = {
40741,
41964,
162794,
189747,
190220,
193840,
197125,
197639,
199547,
204317,
222031,
222971,
290278,
290281,
290282,
344862,
472561,
472562,
472563,
},
["Infusión de cristal apexis"] = {
40744,
40747,
40748,
40749,
40752,
40753,
40754,
40755,
40756,
40757,
},
["Ethereal Ring Cannon, The Bolt Bunny"] = {
40750,
},
["Ethereal Ring: The Bolt"] = {
40758,
},
["Peon Clear All"] = {
40762,
},
["Coser escamas"] = {
40764,
40765,
40766,
40767,
},
["Autolimpieza shivaísta"] = {
40769,
},
["Aura de Reflejo de hechizos"] = {
40771,
},
["Pellejo de fragmentos"] = {
40773,
},
["Pulsación de aturdimiento"] = {
40774,
},
["Zona de aturdimiento"] = {
40775,
},
["Summon Stun Zone Graphic"] = {
40776,
40783,
},
["Stun Rope Attunement"] = {
40777,
},
["Stun Rope"] = {
40778,
},
["Summon North Stun Rope"] = {
40779,
},
["Summon South Stun Rope"] = {
40780,
},
["Summon East Stun Rope"] = {
40781,
},
["Summon West Stun Rope"] = {
40782,
},
["Invocar trampa de aturdimiento"] = {
40784,
},
["Cannon - Summon Mortar Target"] = {
40786,
},
["Dispárame"] = {
40788,
120678,
121098,
465429,
},
["Zoom -"] = {
40789,
40791,
},
["Target Mark"] = {
40790,
},
["Zoom +"] = {
40792,
40793,
},
["Summon Reticle"] = {
40794,
},
["Knockback Immune Fly"] = {
40795,
},
["Possess Targetting Reticle"] = {
40796,
},
["Summon Cannon"] = {
40797,
},
["PvP Controller"] = {
40798,
},
["Deflagración de perturbación"] = {
40799,
},
["Ethereal Ring: The Bolt Burst"] = {
40801,
},
["Generador de Fortuna de Mingo"] = {
40802,
},
["Látigo de sable"] = {
40810,
40816,
43267,
43268,
43690,
71021,
},
["Aliado Ala Abisal"] = {
40811,
40815,
},
["Instructor de vuelo Faucedraco"] = {
40812,
},
["Invocar botarang"] = {
40814,
},
["Invocar Portal desterrador"] = {
40817,
},
["Throw Dragonmaw Molotov"] = {
40819,
},
["Toque de locura"] = {
40821,
},
["ZoomTemp"] = {
40822,
},
["Chillido interruptor"] = {
40823,
},
["Falla de locura"] = {
40824,
302255,
},
["Destierro"] = {
40825,
116272,
145215,
145217,
145684,
146623,
146823,
147028,
148705,
153954,
153955,
156789,
165845,
199869,
199873,
208877,
337205,
337206,
1227529,
1227549,
1227554,
1227562,
},
["Legion Ring - Eye Stalk Transform"] = {
40826,
},
["Haz pecaminoso"] = {
40827,
81650,
},
["Banish the Demons: Cast Kill Credit on Master"] = {
40828,
},
["Banish the Demons: Banishment Beam Periodic Aura Effect"] = {
40830,
},
["Dragonmaw Flight Instructor Choose Loc"] = {
40831,
},
["Colisión de llamas"] = {
40832,
40836,
40841,
168350,
168352,
171056,
227071,
227094,
227095,
227096,
227100,
227103,
227106,
227107,
227114,
227322,
231431,
231441,
231446,
241268,
},
["Llamas agonizantes"] = {
40834,
40932,
207548,
209252,
},
["Molotov Faucedraco"] = {
40838,
},
["Lanzar pico"] = {
40844,
133627,
},
["Dragonmaw Knockdown: The Aggro Check Aura"] = {
40847,
40984,
40992,
41006,
41014,
41020,
},
["Dragonmaw Knockdown: The Aggro Check"] = {
40848,
40985,
40993,
41007,
41015,
41022,
},
["Banish the Demons: Banishment Periodic Aura"] = {
40849,
},
["Dragonmaw Knockdown: The Aggro Burst"] = {
40850,
40986,
40994,
41008,
41016,
41023,
},
["Contrariado"] = {
40851,
},
["Dragonmaw Knockdown Choose Loc"] = {
40852,
40987,
40995,
41010,
41017,
41024,
},
["Recuperar alma de Akama"] = {
40854,
},
["Expeler alma de Akama"] = {
40855,
},
["Lazo"] = {
40856,
74721,
173686,
174070,
248722,
420910,
420912,
420914,
1218551,
1218555,
},
["Banish the Demons: Banishment Beam Periodic Aura"] = {
40857,
},
["Ethereal Ring, Cannon Visual"] = {
40858,
},
["Haz siniestro"] = {
40859,
},
["Haz inmundo"] = {
40860,
81651,
},
["Haz maligno"] = {
40861,
},
["Periódico pecaminoso"] = {
40862,
},
["Periódico siniestro"] = {
40863,
},
["Aturdimiento punzante"] = {
40864,
},
["Inmundo periódico"] = {
40865,
},
["Maligno periódico"] = {
40866,
},
["Aleatorio periódico"] = {
40867,
},
["Ethereal Ring, Cannon Death Visual, end"] = {
40868,
},
["Atracción fatal"] = {
40869,
40870,
40871,
41001,
175871,
175873,
},
["Veneno destructivo"] = {
40874,
},
["Descarga de fatalidad"] = {
40876,
85692,
138753,
153323,
261020,
356512,
356518,
453616,
1258419,
1258420,
},
["Explosión de fatalidad"] = {
40878,
},
["Aura centelleante: Sombras"] = {
40880,
},
["Aura centelleante: Fuego"] = {
40882,
},
["Aura centelleante: Naturaleza"] = {
40883,
},
["Enraizar"] = {
40885,
75215,
105451,
130924,
130964,
265689,
265690,
265691,
275802,
366704,
437961,
445628,
1226623,
1241153,
1261914,
1263474,
1264171,
1286028,
},
["Crear silbato de relevo"] = {
40886,
},
["Asistir"] = {
40887,
},
["Forzar Asistir"] = {
40888,
},
["Llamar a gavilán de Arthorn"] = {
40889,
},
["Calabaza podrida del Viejo"] = {
40890,
},
["Aura centelleante: Arcano"] = {
40891,
},
["Corlok's Skull Barrage"] = {
40894,
},
["Golpe rápido"] = {
40895,
316995,
429373,
429374,
436463,
469928,
469929,
},
["Aura centelleante: Escarcha"] = {
40896,
},
["Aura centelleante: Sagrado"] = {
40897,
},
["Proc de Fuego vil"] = {
40899,
},
["Corlok's Skull Barrage Knockdown"] = {
40900,
},
["Canal de Recuperar alma de Akama"] = {
40902,
},
["Alma extraída"] = {
40903,
61091,
319537,
},
["Extraer alma"] = {
40904,
61090,
168387,
168388,
168527,
224450,
319521,
319531,
319535,
473959,
473960,
473962,
474114,
474141,
474298,
},
["Oldie's Rotten Pumpkin Knockdown"] = {
40905,
},
["Wrangle Aether Rays: Summon Wrangled Aether Ray"] = {
40907,
},
["Cañón de baba de Trope"] = {
40909,
},
["Wrangle Aether Rays: Character Force Cast"] = {
40917,
},
["Wrangle Aether Rays: Wrangling Rope Channel"] = {
40926,
},
["Canal de Expeler alma de Akama"] = {
40927,
},
["Bola de fuego llameante de Ichman"] = {
40928,
40929,
},
["Grandes bolas de relámpagos de Mulverick"] = {
40930,
40931,
},
["Desmaterializar armadura"] = {
40935,
},
["Llamas Illidari"] = {
40938,
40939,
},
["Devastador del cielo"] = {
40945,
41064,
182337,
},
["Ethereal Ring, Cannon Death Visual, start"] = {
40952,
},
["Summon Shade of Akama Trigger"] = {
40955,
},
["Blade's Edge Terrace Demon Boss Summon 1"] = {
40957,
},
["Blade's Edge Terrace Demon Boss Summon Trigger"] = {
40958,
},
["Blade's Edge Terrace Demon Boss Summon 2"] = {
40959,
},
["Blade's Edge Terrace Demon Boss Summon 3"] = {
40960,
},
["Blade's Edge Terrace Demon Boss Summon 4"] = {
40961,
},
["Blade's Edge Terrace Demon Boss Summon Branch"] = {
40962,
},
["Fel Crystalforge: Create 1 Flask"] = {
40964,
},
["Fel Crystalforge: Create 5 Flasks"] = {
40965,
},
["Invocar protocría domesticada"] = {
40967,
},
["Bash'ir Crystalforge: Create 1 Flask"] = {
40968,
},
["Varita de Escarcha de Malister"] = {
40969,
},
["Bash'ir Crystalforge: Create 5 Flasks"] = {
40970,
},
["Bonus de sanación"] = {
40971,
},
["Nightmare Stone State"] = {
40974,
},
["Babas"] = {
40976,
242324,
},
["Petardos de Feknut"] = {
40978,
},
["Periodic Lightning Zap"] = {
40981,
},
["Cancelar Reacción resonante"] = {
40983,
},
["Stone Lightning Pulse"] = {
40989,
},
["Cuesqui"] = {
40990,
},
["Ethereal Ring - Eat Friend"] = {
40991,
},
["Ilusorio"] = {
40997,
},
["Cleptomanía"] = {
40998,
198100,
},
["Megalomanía"] = {
40999,
357701,
357710,
},
["Paranoia"] = {
41002,
208329,
208332,
233291,
309978,
309980,
315927,
316504,
316541,
316542,
316543,
316544,
316545,
316546,
316550,
316676,
316878,
317293,
317294,
318439,
318440,
318441,
318442,
318443,
318444,
318445,
320346,
320349,
320351,
320352,
320353,
320354,
320355,
320356,
320357,
341777,
341781,
341795,
341801,
341802,
341807,
341810,
341822,
341829,
343426,
343427,
343428,
343429,
343430,
343431,
343432,
343433,
343434,
360418,
360419,
361284,
},
["Terokk Trigger"] = {
41003,
},
["Invocar Terokk"] = {
41004,
},
["Maníaco"] = {
41005,
},
["Narcisismo"] = {
41009,
208349,
},
["Complejo de mártir"] = {
41011,
},
["Pet MountSpecial"] = {
41013,
41019,
},
["BET boss spews, aura"] = {
41028,
},
["BET boss spews, effect"] = {
41029,
},
["Zumo de teropiña enriquecido"] = {
41031,
42207,
},
["Hender"] = {
41032,
60742,
166997,
167006,
167007,
167544,
198496,
203782,
203783,
223473,
224276,
234395,
241484,
253076,
263333,
268091,
350732,
400417,
},
["Carga caótica"] = {
41033,
},
["Absorción de hechizo"] = {
41034,
51250,
},
["Four Dragons: Force Cast - Obsidia"] = {
41035,
},
["Four Dragons: Reagents - Obsidia"] = {
41036,
},
["Reprensión caótica"] = {
41039,
},
["Four Dragons: Force Cast - Rivendark"] = {
41044,
},
["Four Dragons: Reagents - Rivendark"] = {
41045,
},
["Summon Bash'ir Boss East"] = {
41046,
},
["Resonancia de las Sombras"] = {
41047,
41961,
71822,
71891,
71943,
72980,
},
["Four Dragons: Reagents - Furywing"] = {
41049,
},
["Four Dragons: Force Cast - Furywing"] = {
41050,
},
["Four Dragons: Reagents - Insidion"] = {
41051,
},
["Four Dragons: Force Cast - Insidion"] = {
41052,
},
["Hoja giratoria"] = {
41053,
91294,
91295,
121896,
121897,
121898,
122083,
124850,
124851,
127941,
127946,
127949,
198641,
198781,
198782,
327315,
336995,
336996,
337000,
337005,
337037,
338875,
338953,
338956,
338957,
338958,
339052,
339053,
339054,
344549,
344550,
344552,
344553,
344567,
1235113,
},
["Copiar arma"] = {
41054,
41055,
63416,
63418,
209022,
209025,
213029,
216224,
},
["Devolver"] = {
41060,
128033,
201826,
221474,
228539,
240138,
241501,
241504,
241515,
241516,
241517,
},
["Luz caótica"] = {
41063,
},
["¡Fuera de Corona de Hielo!"] = {
41066,
},
["Salpicadura de sangre"] = {
41067,
148356,
167641,
185017,
185167,
185168,
185170,
188852,
188863,
188864,
188870,
257983,
257984,
257985,
257986,
258804,
417596,
},
["Comprobar Levantar muerto"] = {
41073,
},
["Paseo en vagoneta mina abisal"] = {
41075,
},
["Bomba va"] = {
41076,
},
["Teletransporte de Akama"] = {
41077,
},
["Demonio de Sombras Pasivo"] = {
41079,
},
["Consumir alma"] = {
41080,
68858,
68861,
96758,
97248,
178963,
202644,
203794,
204257,
208014,
208015,
210042,
210047,
210049,
210050,
219715,
219729,
219740,
219742,
223474,
228532,
228540,
228542,
228556,
234822,
235985,
247463,
247464,
247465,
247466,
320342,
320343,
328952,
328953,
328959,
328960,
336772,
336779,
337754,
348337,
1223423,
1223628,
1238742,
1238743,
1266301,
},
["Encontrar objetivo"] = {
41081,
71848,
423132,
1299224,
},
["Objetivo encontrado"] = {
41082,
},
["Disparo silenciador"] = {
41084,
42671,
248919,
248920,
},
["Simon Game - Port Bunny Large"] = {
41090,
},
["Tiempo de reutilización de actitud"] = {
41102,
59526,
},
["Aura defensiva"] = {
41105,
},
["Aura rabiosa"] = {
41107,
},
["Invocar a Torkus Jr."] = {
41108,
},
["Periódico - Invocar a Torkus Jr."] = {
41109,
},
["Simon Game pre-game Begin, yellow Large"] = {
41110,
},
["Simon Game pre-game Begin, red Large"] = {
41111,
},
["Simon Game pre-game Begin, green Large"] = {
41112,
},
["Simon Game pre-game Begin, blue Large"] = {
41113,
},
["Invocar demonios de las Sombras"] = {
41117,
},
["Invocar demonio de las Sombras"] = {
41118,
41119,
41120,
},
["Echar una mano"] = {
41121,
149539,
},
["Legion Ring - Shartuul Death"] = {
41122,
},
["Invocar a Bronco"] = {
41123,
},
["Invocación apexis"] = {
41124,
},
["Legion Ring - Dreadmaw Death"] = {
41125,
},
["A través de los ojos de Toranaku"] = {
41128,
},
["Legion Ring - Beholder Death"] = {
41129,
},
["Toranaku - Character Invis and Immune"] = {
41130,
},
["Brazales de acero presto"] = {
41132,
},
["Sobrehombros de acero presto"] = {
41133,
},
["Brazales albacero"] = {
41134,
},
["Sobrehombros albacero"] = {
41135,
},
["Quest - Port Skettis Prisoner - Location 01"] = {
41136,
},
["Simon Game, begin game, solo"] = {
41137,
},
["Quest - Port Skettis Prisoner - Location 02"] = {
41138,
},
["Simon Game, begin game, group"] = {
41139,
},
["Quest - Port Skettis Prisoner - Location 03"] = {
41141,
},
["Aura de terror"] = {
41142,
78494,
78495,
83970,
83971,
268085,
268086,
268088,
272619,
340870,
340872,
},
["Simon Game, begin game, solo (Get Reagents)"] = {
41145,
},
["Simon Game, begin game, group (Get Reagents)"] = {
41146,
},
["Quest - Skettis Prisoner Cage Summon"] = {
41147,
},
["Lanzar daga"] = {
41152,
42772,
59685,
186256,
255887,
1283300,
},
["Simon Game, suppress Mobs"] = {
41153,
},
["Brazales de Vida renovada"] = {
41156,
},
["Hombreras de vida renovada"] = {
41157,
},
["Brazales Golpepresto"] = {
41158,
},
["Sobrehombros Golpepresto"] = {
41160,
},
["Ataduras de reflejos de relámpago"] = {
41161,
},
["Sobrehombros de reflejos de relámpago"] = {
41162,
},
["Ataduras Tierra Viva"] = {
41163,
},
["Sobrehombros Tierra Viva"] = {
41164,
},
["Golpe sónico"] = {
41168,
},
["Tiro esquelético"] = {
41171,
},
["Tiro rápido"] = {
41172,
41173,
48191,
49474,
49475,
71250,
71251,
83013,
83014,
88678,
88679,
96258,
96259,
142475,
142476,
142570,
142571,
162666,
162667,
219659,
219661,
236596,
236598,
236600,
236603,
236672,
},
["Pícaro Lengua de Ceniza"] = {
41175,
},
["Disfraz arakkoa desgastado"] = {
41181,
},
["Lanzamiento de conmoción"] = {
41182,
},
["Brazales de pensamiento ágil"] = {
41205,
},
["Manto de pensamiento ágil"] = {
41206,
},
["Brazaletes Sanapresto"] = {
41207,
},
["Manto Sanapresto"] = {
41208,
},
["Lanzar escudo"] = {
41213,
41214,
43416,
69222,
69241,
121173,
263586,
1281705,
1287838,
1288901,
1289316,
},
["Summon Bash'ir Boss North"] = {
41215,
},
["Summon Bash'ir Boss South"] = {
41216,
},
["Summon Bash'ir Boss West"] = {
41217,
},
["Muerte"] = {
41218,
41220,
50438,
98391,
99430,
110101,
138969,
148480,
164231,
184692,
185536,
191271,
191730,
196888,
205499,
207652,
208394,
208396,
209124,
250622,
251517,
265998,
266001,
274047,
303294,
304953,
312331,
318225,
322494,
322496,
322497,
327095,
332360,
333018,
333445,
339369,
339795,
374489,
374491,
470483,
470501,
1264194,
},
["Bash'ir Landing Boss: Reagent - East"] = {
41219,
},
["Teletransporte de Maiev"] = {
41221,
},
["Bash'ir Landing Boss: Reagent - North"] = {
41222,
},
["Bash'ir Landing Boss: Reagent - South"] = {
41223,
},
["Bash'ir Landing Boss: Reagent - West"] = {
41224,
},
["Bash'ir Landing Boss: Force Cast - East"] = {
41225,
},
["Bash'ir Landing Boss: Force Cast - North"] = {
41226,
},
["Bash'ir Landing Boss: Force Cast - South"] = {
41227,
},
["Bash'ir Landing Boss: Force Cast - West"] = {
41228,
},
["Profecía de sangre"] = {
41230,
41231,
52468,
},
["Teleport Visual Only"] = {
41232,
51347,
64446,
83369,
87459,
164259,
430837,
444737,
},
["Colonia tosca"] = {
41233,
},
["Teletransporte a: Templo Oscuro"] = {
41234,
1248491,
},
["Simon Game - Visual - Level Start Offset"] = {
41235,
},
["Teleport Visual"] = {
41236,
48335,
159040,
167050,
286210,
},
["Foco de cristal cargado"] = {
41237,
},
["Drenado de sangre"] = {
41238,
139707,
139714,
140069,
241716,
251296,
253941,
257182,
274276,
274277,
274278,
274279,
278123,
305525,
306631,
450501,
450504,
461869,
461872,
1297970,
},
["Simon Game - Bad Press"] = {
41241,
},
["Akama Despawn"] = {
41242,
},
["Explosión de alma"] = {
41245,
50992,
199663,
200720,
260162,
260572,
264158,
335720,
356622,
363306,
365824,
365841,
},
["Sufrimiento compartido"] = {
41246,
41247,
72368,
72373,
228852,
324982,
324983,
324988,
325004,
325005,
325038,
325059,
325062,
326454,
332562,
339603,
339606,
339607,
339608,
339684,
339685,
339701,
341941,
345134,
351816,
351825,
355553,
},
["Golpes acuciantes"] = {
41248,
41249,
333600,
333601,
334246,
334247,
1216003,
1216004,
1221130,
1221131,
},
["Bendición de MacSalsafloja"] = {
41250,
},
["Ira de combate"] = {
41251,
},
["Lord Cuervo"] = {
41252,
},
["Teletransporte a las Cavernas del Tiempo: Hyjal"] = {
41255,
},
["Teletransporte al Templo Oscuro"] = {
41256,
},
["Simon Game - Visual - Game Failed (Large)"] = {
41257,
},
["Simon Game, Reward Offset"] = {
41259,
},
["Propósito de Aviana"] = {
41260,
},
["Valor de combate"] = {
41261,
},
["Voluntad de Aviana"] = {
41262,
},
["Valentía de combate"] = {
41263,
},
["Quest - Black Temple - Akama - Door Open"] = {
41268,
},
["Quest - Black Temple - Deathsworn - Door Open"] = {
41269,
},
["Reth'hedron Ground to Air Pulse"] = {
41270,
},
["Quest - Black Temple - Akama - Door Fail"] = {
41271,
},
["Carga de behemoth"] = {
41272,
},
["Perla de inmersión profunda"] = {
41273,
},
["Ethereal Ring, Summon Boss 3 Lieutenant"] = {
41275,
},
["Cometa ígneo"] = {
41277,
},
["Taxi: Avanzada de la Guardia del Cielo a Skettis"] = {
41278,
},
["Taxi - Skettis a Avanzada de la Guardia del Cielo"] = {
41279,
},
["Lanzamiento abisal"] = {
41283,
},
["Impacto abisal"] = {
41284,
},
["Reth'hedron Knockdown: The Aggro Check"] = {
41285,
},
["Reth'hedron Knockdown: The Aggro Burst"] = {
41286,
},
["Reth'hedron Knockdown Choose Loc"] = {
41287,
},
["Ethereal Ring, Signal Flare"] = {
41289,
},
["Cañón de almas"] = {
41291,
},
["Aura de Sufrimiento"] = {
41292,
42017,
303623,
303625,
},
["Ethereal Ring, Signal Flare Burst"] = {
41293,
},
["Esencia de sufrimiento Pasivo"] = {
41296,
41623,
},
["Olvidar sastrería con fuego de hechizo"] = {
41299,
},
["Figurilla tiempo perdido"] = {
41301,
},
["Cosmetic - Bash'ir Spawn Lightning"] = {
41302,
},
["Brebaje azul"] = {
41304,
},
["Brebaje rojo"] = {
41306,
},
["Destructor de korio giroequilibrado"] = {
41307,
},
["Inmune a Raíces/Aturdir/Polimorfia"] = {
41310,
},
["Gafas de la Justiciera 2000"] = {
41311,
},
["Gafas tanquetrónicas"] = {
41312,
},
["Inmune a Miedo/Aturdir/Frenado"] = {
41313,
},
["Gafas de golpe seguro v2.0"] = {
41314,
},
["Gafas Trastormenta"] = {
41315,
},
["Gafas del Replicador viviente"] = {
41316,
},
["Gafas X11 Arremetida mortal"] = {
41317,
},
["Gafas de sol curamaravilla XT40"] = {
41318,
},
["Gafas de la luna de amplificación"] = {
41319,
},
["Gafas holográficas de destrucción"] = {
41320,
},
["Lente de supersanación 4000"] = {
41321,
},
["Blade's Edge - Bash'ir Materialization Beam 01"] = {
41332,
},
["Equivalencia empírea"] = {
41333,
},
["Blade's Edge - Bash'ir Materialization Beam 02"] = {
41335,
},
["Blade's Edge - Bash'ir Materialization Beam 03"] = {
41336,
},
["Aura de inquina"] = {
41337,
},
["Transfusión de amor"] = {
41338,
231303,
},
["Cosmetic - Legion Ring Purple Lightning (Self)"] = {
41339,
},
["Reth'hedron Quest Complete"] = {
41340,
},
["Equilibrio de poder"] = {
41341,
1287063,
1287075,
1287076,
1287096,
1290872,
1290936,
1293956,
1293957,
1293967,
1294229,
1294230,
1294283,
1294284,
},
["Regla compartida"] = {
41342,
41343,
41344,
},
["Lanzamiento venenoso"] = {
41346,
},
["L4 Carga Arcana"] = {
41348,
41349,
},
["Aura de Deseo"] = {
41350,
41352,
},
["Maldición de vitalidad"] = {
41351,
121245,
},
["L1 Carga Arcana"] = {
41357,
41359,
},
["L5 Carga Arcana"] = {
41360,
},
["Hervir de furia"] = {
41364,
41520,
119487,
},
["Blade's Edge - Bash'ir Materialization Beam 00"] = {
41365,
},
["Ira dolorosa"] = {
41369,
},
["Escudo de dolor"] = {
41371,
},
["Maldad"] = {
41376,
41377,
68895,
258913,
354479,
354486,
354510,
354519,
354531,
354532,
354533,
354534,
354626,
354628,
354634,
354636,
354749,
354863,
354864,
354865,
354866,
356974,
356977,
358976,
358977,
358978,
358979,
362096,
364262,
382425,
383852,
},
["Escudo de vida"] = {
41381,
},
["Confusión"] = {
41397,
167440,
},
["Restauración de Xi'ri"] = {
41402,
},
["Demencia"] = {
41404,
41406,
41409,
57496,
57508,
57509,
57510,
57511,
57512,
82812,
95809,
139381,
139382,
150362,
150469,
150471,
150472,
188541,
190669,
194251,
312678,
397527,
466821,
472320,
472440,
472443,
472507,
472518,
472713,
472766,
},
["Luz de Xi'ri"] = {
41405,
},
["Simon Game, Audible Offset"] = {
41407,
},
["Embotado"] = {
41410,
},
["Cambio de capa: forzar lanzamiento"] = {
41411,
},
["Cambio de capa: componente"] = {
41412,
},
["Cambio de capa: crear un cristal apexis"] = {
41413,
},
["Sortija de perla luminosa"] = {
41414,
},
["La perla negra"] = {
41415,
},
["Corona de la Bruja del Mar"] = {
41418,
41419,
},
["Perla jaggal purificada"] = {
41420,
},
["Aturdimiento breve"] = {
41421,
},
["Liberar a Lucille"] = {
41423,
},
["Hipotermia"] = {
41425,
96332,
189185,
212307,
228322,
240132,
},
["Lucille Feed Credit Trigger"] = {
41427,
48981,
},
["Summon Lucille Credit"] = {
41428,
},
["Perla de sombras purificada"] = {
41429,
},
["Escudo de runa"] = {
41431,
48325,
163155,
},
["Hojas gemelas de Azzinoth"] = {
41433,
},
["Las hojas gemelas de Azzinoth"] = {
41434,
41435,
},
["Poción de resistencia a lo Arcano sublime"] = {
41442,
},
["Caldera de Protección contra lo Arcano sublime"] = {
41443,
41458,
},
["Desaparición de raya abisal"] = {
41449,
},
["Bendición de Amparo de hechizos"] = {
41451,
},
["Aura de Resistencia cromática"] = {
41453,
},
["Quest Complete Dragonmaw Raid"] = {
41454,
},
["Ethereal Ring Visual, Lightning Start (DND)"] = {
41457,
},
["Receta: caldera de Protección contra lo Arcano sublime"] = {
41460,
},
["Sentencia de sangre"] = {
41461,
},
["Invocar Guja"] = {
41466,
},
["Punición potenciada"] = {
41471,
97510,
},
["Las bases del juicio"] = {
41473,
},
["Ethereal Ring Visual, Lightning Aura"] = {
41477,
},
["Atenuar magia"] = {
41478,
},
["Invocar esencia de Sufrimiento"] = {
41488,
},
["Poción de resistencia al Fuego sublime"] = {
41489,
},
["Poción de resistencia a la Escarcha sublime"] = {
41490,
},
["Poción de resistencia a la Naturaleza sublime"] = {
41491,
},
["Poción de resistencia a las Sombras sublime"] = {
41492,
},
["Invocar esencia de Deseo"] = {
41493,
},
["Caldera de Protección contra el Fuego sublime"] = {
41494,
41500,
},
["Caldera de Protección contra la Escarcha sublime"] = {
41495,
41501,
},
["Invocar esencia de Inquina"] = {
41496,
},
["Caldera de Protección contra la Naturaleza sublime"] = {
41497,
41502,
},
["Caldera de Protección contra las Sombras sublime"] = {
41498,
41503,
},
["Equilibrio empíreo"] = {
41499,
},
["Receta: caldera de Protección contra el Fuego sublime"] = {
41504,
},
["Receta: caldera de Protección contra la Escarcha sublime"] = {
41505,
},
["Receta: caldera de Protección contra la Naturaleza sublime"] = {
41506,
},
["Receta: caldera de Protección contra las Sombras sublime"] = {
41507,
},
["Draco Ala Abisal ónice"] = {
41513,
},
["Draco Ala Abisal azur"] = {
41514,
},
["Draco Ala Abisal cobalto"] = {
41515,
},
["Draco Ala Abisal morado"] = {
41516,
},
["Draco Ala Abisal veridiana"] = {
41517,
},
["Draco Ala Abisal violeta"] = {
41518,
},
["Marca de Tempestira"] = {
41519,
41526,
41528,
},
["Efecto de Aura de exaltado"] = {
41522,
},
["Aura de Ogri'lar venerado"] = {
41523,
},
["Ethereal Ring Visual, Lightning Aura (Fork)"] = {
41525,
},
["Vuelo del Ala Abisal"] = {
41533,
41540,
},
["Alma esclavizada Pasivo"] = {
41535,
},
["Invocar alma esclavizada"] = {
41537,
41538,
},
["Liberación de alma"] = {
41542,
252544,
256593,
256605,
256723,
256724,
256803,
256805,
257522,
305107,
},
["Invocar riendas (Jorus)"] = {
41543,
},
["Invocar riendas (Malfas)"] = {
41544,
},
["Invocar riendas (Onyxien)"] = {
41546,
},
["Invocar riendas (Suraku)"] = {
41547,
},
["Invocar riendas (Voranaku)"] = {
41548,
},
["Invocar riendas (Zoya)"] = {
41549,
},
["Rayo de perturbación"] = {
41550,
},
["Efecto de Aura de Ogri'lar venerado"] = {
41557,
},
["Olvidar sastrería de tela lunar"] = {
41558,
},
["Olvidar sastrería de tejido de sombra"] = {
41559,
},
["Ethereal Ring Visual, Lightning Jumper (DND)"] = {
41560,
},
["Regeneración de maná aumentada"] = {
41562,
41591,
41659,
41675,
41770,
41775,
41776,
},
["Olvidar maestría en pociones"] = {
41563,
},
["Olvidar maestría en elixires"] = {
41564,
},
["Olvidar maestría en transmutaciones"] = {
41565,
},
["Teletransporte a PNJ Lengua de Ceniza"] = {
41566,
},
["Ethereal Ring Visual, Lightning Jumper Aura"] = {
41567,
},
["Activador de Teletransporte a PNJ Lengua de Ceniza"] = {
41568,
},
["Ethereal Ring, Boss 3 spawn-in"] = {
41569,
},
["Teletransporte al Consejo"] = {
41570,
186905,
},
["Activador de Teletransporte al Consejo"] = {
41571,
},
["Aura de Guardia del cielo venerado"] = {
41574,
},
["Efecto de Aura de Guardia del cielo venerado"] = {
41575,
},
["Fuego Illidari"] = {
41583,
41584,
},
["Brindis de la Fiesta de la cerceza"] = {
41586,
},
["Marca de Vashj"] = {
41588,
309032,
320291,
},
["Llama purificadora"] = {
41589,
118940,
201408,
227435,
227439,
227440,
227441,
227442,
227443,
227448,
227455,
227456,
227458,
227459,
227460,
227475,
228683,
228686,
250823,
250825,
251509,
251510,
251699,
251700,
254651,
254652,
267795,
267802,
267803,
267887,
268173,
268176,
268277,
268392,
268393,
268789,
269921,
269922,
270292,
274192,
286466,
286467,
346976,
346978,
346983,
387317,
393434,
412900,
425261,
425262,
1286776,
1299023,
1299201,
1299208,
1299228,
1299247,
1299249,
1299407,
1300597,
1304640,
1320584,
},
["Canalización de espíritu"] = {
41592,
},
["Aspecto de la llama"] = {
41593,
},
["Aspecto del hielo"] = {
41594,
},
["Aspecto de la sombra"] = {
41595,
},
["Knockdown Felcannon: The Bolt Pair"] = {
41598,
},
["Marca del Sol"] = {
41601,
},
["Poder supremo de Shattrath"] = {
41604,
41611,
},
["Restauración poderosa de Shattrath"] = {
41605,
41610,
},
["Asalto despiadado de Shattrath"] = {
41606,
41608,
},
["Fortificación de Shattrath"] = {
41607,
41609,
},
["Emote Talk Question"] = {
41616,
},
["Red de wolpertinger"] = {
41621,
},
["Crear objeto de wolpertinger aturdido"] = {
41622,
},
["Ira vil 3"] = {
41625,
},
["Destruir espíritu"] = {
41626,
},
["Forma de caos"] = {
41629,
42006,
},
["Celeridad flameante"] = {
41630,
},
["Escalofríos"] = {
41631,
},
["Zancada tenebrosa"] = {
41632,
},
["Crear reemplazo de Tabardo Illidari"] = {
41633,
},
["Intelecto aumentado 06"] = {
41636,
},
["Aguante aumentado 05"] = {
41638,
41639,
41640,
41848,
41849,
41851,
41852,
41853,
41855,
41865,
41866,
41867,
41868,
},
["Esquivar aumentado"] = {
41641,
41642,
41671,
41681,
41726,
41774,
41847,
41864,
},
["Aumentar sanación 11"] = {
41644,
},
["Poder de ataque 10"] = {
41645,
41672,
41733,
41861,
},
["Poder de ataque 26"] = {
41646,
41892,
},
["Poder de ataque 28"] = {
41647,
},
["Aumentar daño con hechizos 71"] = {
41648,
},
["Poder de ataque 40"] = {
41649,
41667,
41689,
41693,
41707,
41711,
41713,
41722,
41755,
41763,
41768,
41796,
41808,
41813,
41832,
41844,
41888,
41895,
41904,
41907,
},
["Golpe aumentado"] = {
41650,
},
["Aumentar daño con hechizos 28"] = {
41651,
},
["Aguante aumentado 20"] = {
41652,
41688,
41691,
41694,
41696,
41699,
41704,
41706,
41712,
41747,
41754,
41756,
41757,
41759,
41761,
41764,
41765,
41767,
41788,
41791,
41794,
41797,
41798,
41801,
41806,
41809,
41886,
41887,
41889,
41896,
41898,
41899,
41901,
41903,
41906,
41908,
},
["Aguante aumentado 15"] = {
41653,
41692,
41700,
41702,
41708,
41710,
41714,
41716,
41786,
41792,
41802,
41804,
41810,
41812,
41814,
41816,
},
["Aumentar daño con hechizos 18"] = {
41657,
41834,
},
["Probabilidad de golpear con hechizos aumentada 16"] = {
41658,
41841,
},
["Armadura aumentada 200"] = {
41661,
41665,
41720,
41727,
41750,
41781,
41840,
41842,
41858,
41881,
41882,
},
["Resistencia al Fuego aumentada 10"] = {
41669,
41871,
},
["Todas las resistencias aumentadas 15"] = {
41673,
41680,
41724,
41826,
},
["Parar aumentado 20"] = {
41674,
41690,
41701,
41717,
41723,
41742,
41769,
41793,
41803,
41817,
},
["Todas las resistencias aumentadas 04"] = {
41677,
},
["Golpe aumentado 10"] = {
41683,
},
["Resistencia a las Sombras aumentada 05"] = {
41685,
},
["Armadura aumentada 10"] = {
41686,
41731,
},
["Agilidad 20"] = {
41695,
},
["Agilidad aumentada 20"] = {
41698,
41758,
41800,
41897,
},
["Aumentar sanación 22"] = {
41718,
},
["Poder de ataque 50"] = {
41719,
71850,
},
["Armadura aumentada 50"] = {
41725,
41873,
},
["Pericia"] = {
41730,
41739,
41874,
61317,
},
["Resistencia a lo Arcano aumentada 05"] = {
41732,
},
["Aumentar daño con hechizos 12"] = {
41734,
41777,
41872,
},
["Armadura calígine aumentada 200"] = {
41738,
},
["Aumentar daño por Naturaleza 7"] = {
41740,
},
["Intelecto aumentado 10"] = {
41741,
41869,
},
["Fuerza aumentada 25"] = {
41743,
},
["Fuerza aumentada 20"] = {
41744,
41846,
},
["Armadura aumentada 150"] = {
41745,
41773,
},
["Esquivar aumentado 20"] = {
41746,
},
["Golpe crítico aumentado 15"] = {
41748,
41877,
},
["Aumentar daño con hechizos 15"] = {
41752,
41875,
41891,
},
["Aguante aumentado 18"] = {
41778,
},
["Armadura aumentada 100"] = {
41779,
},
["Aumentar daño con hechizos 20"] = {
41780,
},
["Aumentar daño con hechizos 47"] = {
41782,
},
["Aumentar sanación 55"] = {
41783,
},
["Fuerza 20"] = {
41790,
},
["Poder de ataque 40 - Forjaluz"] = {
41818,
},
["Poder de ataque 20"] = {
41821,
41831,
},
["Intelecto aumentado 05"] = {
41827,
},
["Aumentar sanación 33"] = {
41830,
41890,
},
["Poder de ataque 40 - Arte sombrío"] = {
41835,
},
["Todas las resistencias aumentadas 10"] = {
41838,
},
["Poder de ataque 14"] = {
41845,
},
["Aumentar daño con hechizos 23 - Elementos"] = {
41856,
},
["Armadura aumentada 20"] = {
41863,
},
["Resistencia a lo Arcano aumentada 10"] = {
41870,
},
["Temple"] = {
41876,
355047,
},
["Golpe aumentado 15"] = {
41878,
51223,
51262,
},
["Aumentar daño con hechizos 23 - Devoción"] = {
41879,
},
["Bloqueo aumentado 10"] = {
41885,
},
["Aumentar daño con hechizos 6"] = {
41894,
},
["Hell Hath a Fury: Hex of Air Knockback"] = {
41909,
},
["Cosmetic - Legion Ring Degrader"] = {
41911,
},
["Maligno de las Sombras parasitario Pasivo"] = {
41913,
},
["Maligno de las Sombras parasitario"] = {
41914,
41917,
},
["Invocar malignos de las Sombras parasitarios"] = {
41915,
},
["Cosmetic - Legion Ring Shield Lightning"] = {
41916,
},
["Cosmetic - Legion Ring Shield Explode"] = {
41918,
},
["Usar jarra de la Fiesta de la Cerveza llena"] = {
41921,
41943,
41944,
41945,
41946,
},
["Autofrenado"] = {
41922,
1216942,
1265925,
1284440,
1285179,
1285193,
1285452,
},
["Transformación de jarra"] = {
41931,
},
["Carga rampante"] = {
41939,
234446,
234451,
267408,
272732,
1240060,
1240108,
1240109,
1240114,
1241360,
1241361,
1241362,
1241363,
},
["Mordisco lacerante"] = {
41940,
148136,
172139,
},
["Volver a jarra"] = {
41942,
},
["Simon Game, Group Reward pre-spell , Apexis Summoning 1"] = {
41952,
},
["Luz corrupta"] = {
41965,
},
["Veneno debilitador"] = {
41978,
43133,
118316,
182717,
182720,
261921,
326092,
353107,
391833,
},
["dd0"] = {
41980,
},
["Rayo de dispersión de elekk"] = {
41985,
},
["Inquina"] = {
41986,
120742,
368399,
449979,
1283289,
},
["Puños de furia"] = {
41989,
41990,
99439,
106853,
113656,
117418,
119014,
120086,
125958,
125960,
126648,
128634,
128635,
165143,
165144,
178345,
203854,
203856,
207376,
209180,
227381,
232055,
242000,
242003,
282293,
282299,
283773,
283778,
306655,
315940,
315941,
330898,
345714,
458575,
458576,
1251001,
1251115,
},
["Vómito"] = {
41995,
42364,
43327,
43391,
69525,
89632,
109911,
120029,
127883,
150247,
159144,
209545,
231305,
231308,
248934,
255051,
267607,
274104,
315850,
328963,
329078,
329139,
377966,
401232,
416143,
},
["Marcador de rango"] = {
41997,
56911,
},
["Eliminar Sombra de muerte"] = {
41999,
},
["Ilustración apexis (DND)"] = {
42004,
},
["Sangre Hirviente"] = {
42005,
},
["Orden del comentarista"] = {
42009,
394683,
},
["Aparición Guardia apocalíptico (DND)"] = {
42010,
},
["Paseo en canoa tauren"] = {
42018,
64119,
},
["Juego Simon – Visual – señal grande de juego"] = {
42019,
},
["Aliviar espíritu"] = {
42025,
90361,
125629,
},
["Elementalista Lengua de Ceniza"] = {
42028,
},
["Vinculador de espíritus Lengua de Ceniza"] = {
42029,
},
["Ola Lengua de Ceniza B"] = {
42035,
},
["Portal de hechizo: rojo"] = {
42042,
},
["Portal de hechizo: morado"] = {
42043,
},
["Portal de hechizo: Sagrado"] = {
42044,
},
["Portal de hechizo: Naturaleza"] = {
42045,
},
["Portal de hechizo: Escarcha"] = {
42046,
},
["Estado de portal jefe Arcano"] = {
42047,
},
["Estado de portal jefe Fuego"] = {
42048,
101580,
},
["Estado de portal jefe Escarcha"] = {
42049,
},
["Estado de portal jefe Naturaleza"] = {
42050,
},
["Estado de portal jefe Sagrado"] = {
42051,
},
["Penetración de hechizos mejorada 23"] = {
42056,
},
["Bien"] = {
42069,
468315,
},
["Ola Lengua de Ceniza A"] = {
42073,
},
["Jinete decapitado - Fire"] = {
42074,
},
["Jinete decapitado - Visualización - Fuego grande"] = {
42075,
},
["Jinete decapitado - extender fuego"] = {
42079,
},
["Jinete decapitado - aparecer fuego"] = {
42080,
},
["Furia de las olas batientes"] = {
42083,
42084,
},
["Jinete decapitado – Tamaño de fuego"] = {
42091,
},
["Jinete decapitado - aparecer fuego, tamaño"] = {
42096,
},
["Jinete decapitado - Actualizar tamaño"] = {
42112,
},
["Jinete decapitado - Fire Extinguish (with missile)"] = {
42114,
},
["Jinete decapitado - Create Fire Node"] = {
42118,
},
["Cámara en primer plano"] = {
42129,
},
["Jinete decapitado - Start Fire"] = {
42132,
},
["Entusiasta de la Fiesta de la Cerveza"] = {
42138,
},
["Jinete decapitado - Start Fire, Periodic Aura"] = {
42140,
},
["Jinete decapitado - Start Fire trail"] = {
42142,
},
["Jinete decapitado - Start Fire Target Test"] = {
42143,
},
["Jinete decapitado - Create Water Bucket"] = {
42144,
},
["Pumpkin Soldier Visual"] = {
42145,
},
["Brewfest Racing Ram Aura [DND]"] = {
42146,
},
["Activador de carnero de carreras de la Fiesta de la Cerveza"] = {
42149,
},
["Brewfest Pickup"] = {
42150,
},
["Jinete decapitado - All Fires Out Test"] = {
42151,
},
["Acelerón de carnero"] = {
42152,
},
["Jinete decapitado - Dim Fire"] = {
42154,
},
["Índice de golpe aumentado 15"] = {
42155,
},
["Gafas de cerveza"] = {
42156,
43944,
},
["Ram - Knockup Trap"] = {
42159,
},
["Ram - Slowdown Trap"] = {
42160,
},
["Ram Slowdown Trap Effect"] = {
42161,
},
["Ram - Knockup Trap Effect"] = {
42165,
},
["Explosión de sangre apestada"] = {
42166,
42167,
},
["Control de abominación descerebrada"] = {
42168,
},
["Polvo reflectante"] = {
42169,
},
["Indicador de evidencia"] = {
42171,
},
["Evidence Marker Invis"] = {
42175,
},
["Jinete decapitado - Invisible Campfire, Create"] = {
42176,
},
["Tambores de alerta"] = {
42177,
136838,
138163,
1237275,
},
["Jinete decapitado - Invisible Campfire, Remove"] = {
42178,
},
["Invocar centinelas Amani'shi"] = {
42179,
42180,
42181,
42182,
42183,
},
["Resistencia a Silencio 10%"] = {
42184,
},
["Brewfest Control Piece"] = {
42185,
},
["Silencio eterno"] = {
42201,
},
["Descubierto"] = {
42203,
133427,
138857,
138954,
139809,
168455,
264786,
264798,
271247,
273372,
331134,
1226632,
1281516,
},
["Residuo de eternidad"] = {
42205,
},
["Protección"] = {
42206,
53763,
74207,
74234,
154592,
182740,
197129,
198011,
223841,
226352,
345402,
361836,
406435,
1223362,
},
["Quest - Plagued Blood Cosmetic + Stun"] = {
42217,
},
["Descubierto (Sub)"] = {
42219,
},
["Almuerzo de Kyle"] = {
42222,
},
["Jinete decapitado - Fire Extinguish (guard)"] = {
42228,
},
["Jinete decapitado - Create Water Bucket (Cosmetic)"] = {
42229,
},
["Jinete decapitado - Fires Out Victory Aura"] = {
42235,
},
["Headless Horseman - Quest Credit, 1"] = {
42242,
},
["¡Propaganda!"] = {
42246,
42734,
},
["Brewfest Sausage A"] = {
42248,
},
["Brewfest Sausage B"] = {
42249,
},
["Brewfest Sausage C"] = {
42250,
},
["Brewfest Sausage D"] = {
42251,
},
["¡Victoria!"] = {
42265,
173881,
395888,
},
["Random Circumference Point Poison"] = {
42266,
42279,
},
["Random Circumference Point Bone"] = {
42267,
80703,
},
["Quest - Mindless Abomination Explosion FX Master"] = {
42268,
},
["Brewfest Barker Trap B"] = {
42269,
},
["Brewfest Barker Trap A"] = {
42271,
},
["Brewfest Barker Trap C"] = {
42272,
},
["Jinete decapitado - Fire, non-growing, onSpawn"] = {
42273,
},
["Random Circumference Point Bone 2"] = {
42274,
},
["Equipo de buceo reparado"] = {
42275,
},
["Invocar calabaza"] = {
42277,
},
["Suicide, No Blood"] = {
42278,
},
["Ciclo vital de calabaza"] = {
42280,
},
["Brotar"] = {
42281,
},
["Invocar restos"] = {
42282,
70828,
85115,
156193,
307761,
},
["Invocar barrica flotante"] = {
42283,
},
["Cuerpo de brote"] = {
42285,
},
["Rescatar restos de naufragio"] = {
42287,
},
["Invocar arcón rescatado"] = {
42288,
},
["Invocar perforador Ancalodo"] = {
42289,
},
["Jinete decapitado - Pumpkin Visual, Pulse"] = {
42290,
},
["Jinete decapitado - Pumpkin Life Cycle Death"] = {
42291,
},
["Abalorio JcJ"] = {
42292,
65547,
97403,
97404,
97979,
283167,
},
["Headless Horseman - Pumpkin Aura"] = {
42294,
},
["Sondeo de la Isla de Alcaz"] = {
42295,
},
["Estofado de trucha"] = {
42296,
},
["Brewfest - Dark Iron Knockback"] = {
42299,
},
["Brewfest - Throw Mug"] = {
42300,
},
["Combinar notas de Tótem Siniestro"] = {
42301,
},
["Festín de pescador"] = {
42302,
},
["Trucha con mantequilla caliente"] = {
42305,
},
["Fiesta de la Cerveza: paliza"] = {
42313,
42434,
},
["Carga elevadora"] = {
42315,
},
["Alcaz Survey Credit"] = {
42316,
},
["Sortear cubo"] = {
42321,
268448,
},
["Dar cubo de agua"] = {
42322,
},
["Abrir jaula Pezuñanegra"] = {
42323,
},
["Brewfest Force Dark Iron Give up"] = {
42324,
},
["Capturar raptor"] = {
42325,
},
["Cubo de agua"] = {
42336,
43646,
114591,
114594,
192335,
},
["Raptor Capture Credit"] = {
42337,
},
["Carnada de raptor"] = {
42338,
},
["El cubo aterriza"] = {
42339,
},
["Lanzar cubo"] = {
42340,
257171,
298791,
313251,
313252,
},
["Retirada Hierro Negro"] = {
42341,
},
["Cosmetic - Flame Patch 0.5"] = {
42344,
},
["Cosmetic - Flame Patch"] = {
42345,
},
["Cosmetic - Flame Patch 2.0"] = {
42346,
},
["Jinete decapitado - Fire Extinguish (just splash)"] = {
42348,
},
["Dar cubo de agua (sin misil)"] = {
42349,
},
["Lanzar cráneo"] = {
42350,
42351,
211975,
255271,
261883,
271205,
276057,
280987,
334786,
},
["Throw Skull Starter"] = {
42352,
},
["Jinete decapitado - Smoke"] = {
42355,
},
["Quemar Puesto Cuernoatroz"] = {
42356,
},
["Salva de hachas"] = {
42357,
42359,
53239,
53240,
},
["Llamas de nacimiento"] = {
42358,
42362,
52793,
},
["Luz naciente"] = {
42360,
52791,
52792,
},
["Dan's Steam Tank Form"] = {
42363,
},
["Traje de múrloc"] = {
42365,
190824,
},
["Break the Blockade: Petrov's Cluster Bombs Instakill"] = {
42366,
},
["Deflagración de tierra"] = {
42373,
85766,
197688,
383754,
406871,
},
["Forma del oso"] = {
42377,
42594,
},
["Throw Skull Event"] = {
42379,
},
["Conflagración de El Jinete"] = {
42381,
},
["Cráneo de vudú"] = {
42383,
},
["Golpe brutal"] = {
42384,
58460,
88188,
107567,
176152,
198259,
270295,
270986,
276712,
276717,
276720,
316981,
317383,
378847,
397014,
451364,
451365,
1257723,
},
["Aura de sondeo de Alcaz"] = {
42385,
},
["Dan's Steam Tank Form (Self)"] = {
42387,
},
["Invocar yema escarlata"] = {
42388,
},
["Poner corona"] = {
42390,
},
["Lanzar alcohol"] = {
42391,
},
["Brewfest - Attack Keg"] = {
42393,
},
["Invocación del Jinete"] = {
42394,
},
["Tajo lacerante"] = {
42395,
},
["Headless Horseman Climax - Send Head"] = {
42399,
},
["Headless Horseman Climax - Head Lands"] = {
42400,
},
["Headless Horseman Climax - Return Head"] = {
42401,
},
["Headless Horseman Climax - Body Regen"] = {
42403,
},
["Proto-Drake Egg: Summon Proto-Whelp"] = {
42404,
},
["Headless Horseman Climax - Command Return Head"] = {
42405,
},
["Bombas de racimo de Petrov"] = {
42406,
},
["Inicio de la Fiesta de la Cerveza"] = {
42407,
},
["Headless Horseman Climax - Head Stun"] = {
42408,
},
["Headless Horseman Climax - Head Repositions"] = {
42409,
},
["Headless Horseman Climax - Command, Head Repositions"] = {
42410,
},
["Tótem de Brogg"] = {
42411,
},
["Lanzar colega"] = {
42412,
},
["Headless Horseman Climax - Head Visual"] = {
42413,
},
["Brewfest - Create Portable Brewfest Keg"] = {
42414,
},
["Apexis Mob Faction Check"] = {
42415,
},
["Redimir cadáver"] = {
42418,
},
["Invocar espíritu Quebrantarrocas"] = {
42421,
},
["Invocar a Manny"] = {
42422,
},
["Brewfest - Daily - Relay Race Accept - DND"] = {
42424,
},
["Plantar estandarte Quebrantarrocas"] = {
42425,
},
["Crear collera de cría abisal"] = {
42426,
},
["Earth Explosion, rumble visual"] = {
42427,
},
["Headless Horseman Climax - Head Is Dead"] = {
42428,
42566,
},
["Headless Horseman Climax - Body Death"] = {
42429,
},
["Criatura: invocar cría abisal"] = {
42431,
},
["Headless Horseman Yell Timer"] = {
42432,
},
["Aliento de Fuego de Ala Incandescente"] = {
42433,
},
["Brewfest - Stun"] = {
42435,
},
["¡Beber!"] = {
42436,
158535,
158584,
},
["Headless Horseman Climax - Enraged Visual"] = {
42438,
},
["Beber de balde"] = {
42440,
},
["Fuego de cañones de Campo Venganza"] = {
42442,
43078,
43079,
},
["Bomba de Fuego Desuelladragones"] = {
42443,
},
["Llamarada de Bomba de Fuego Desuelladragones"] = {
42444,
},
["Brewfest - Dark Iron Signal"] = {
42448,
},
["Llamarada Desuelladragones"] = {
42450,
42460,
},
["Plantar tótem capturado"] = {
42452,
},
["Invocar atacante Hierro Negro"] = {
42453,
},
["Tótem capturado"] = {
42454,
},
["Captured Totem Test Credit"] = {
42455,
},
["Invocar humo de explosión de bloqueo"] = {
42456,
},
["Blockade Explosion Bunny - Water"] = {
42457,
},
["Blockade Explosion Bunny - Fire"] = {
42458,
},
["Tótem capturado periódico"] = {
42464,
},
["Spirit Visual"] = {
42466,
130982,
},
["Invocar fuego de explosión de bloqueo"] = {
42467,
},
["Break the Blockade: Cannon (Cannonball Fire)"] = {
42468,
},
["Ancestro de Encierro Ámbar: fuego"] = {
42469,
},
["Ancestro de Encierro Ámbar: humo"] = {
42470,
},
["Lanzar bomba de Fuego Desuelladragones"] = {
42472,
42473,
42474,
42475,
},
["Guarda protector"] = {
42478,
42479,
42481,
},
["Pasivo de guarda protector"] = {
42480,
},
["Canal de moco"] = {
42483,
},
["Sofocar llamas"] = {
42484,
},
["Fin de canal de moco"] = {
42485,
},
["Crédito de Canal de moco"] = {
42486,
},
["Cargarse moco estando energizado"] = {
42489,
},
["¡Energizado!"] = {
42490,
},
["Energizado periódico"] = {
42491,
},
["Lanzar Energizado"] = {
42492,
},
["Invocar prole de dracohalcón"] = {
42493,
},
["Rugido furioso"] = {
42496,
83710,
159479,
159748,
185350,
200929,
223007,
},
["Brewfest - Dark Iron - Go To New Target"] = {
42498,
},
["L70ETC Earthquake"] = {
42499,
},
["Nube de relámpagos L70ETC"] = {
42500,
},
["L70ETC Rain of Fire"] = {
42501,
},
["Shadow Bolt - Copy"] = {
42502,
},
["Headless Horseman Climax - Head: Pause"] = {
42504,
},
["L70ETC Flare Effect"] = {
42505,
},
["L70ETC Call Lightning OLD"] = {
42507,
},
["Llamar relámpagos L70ETC"] = {
42510,
},
["Invocar aparecido inquieto"] = {
42511,
},
["Witch Hill Information Credit"] = {
42512,
},
["Aplastar alma"] = {
42514,
},
["Jarl Haz"] = {
42515,
},
["Haz a Zelfrax"] = {
42517,
},
["Brewfest - Create Complimentary Brewfest Sampler"] = {
42518,
},
["Invocar a combatiente de Campo Venganza"] = {
42519,
},
["Spirit Drained - Completed"] = {
42520,
},
["Luz de antorcha ruinabruja"] = {
42521,
},
["Brewfest - Throw Brewfest Mug Bounce"] = {
42522,
},
["Spore Visual"] = {
42525,
},
["Crítico cuerpo a cuerpo 14 aumentado"] = {
42528,
},
["Tiene la jarra de Fiesta de la Cerveza"] = {
42533,
},
["Brewfest Chick Chucks Mug"] = {
42535,
},
["Brewfest Request Chick Chuck Mug"] = {
42536,
},
["Brewfest Request Chick Chuck Mug Aura"] = {
42537,
},
["Alerta"] = {
42539,
82851,
149814,
212826,
250221,
300694,
351337,
351818,
377718,
463536,
473359,
1289979,
},
["Creación de disfraz Zul'aman"] = {
42540,
},
["Spirit Drain - In Progress"] = {
42542,
},
["Capa de oscuridad"] = {
42546,
70188,
223896,
1250769,
1250770,
1250825,
},
["Headless Horseman Climax, Body Stage 1"] = {
42547,
},
["Headless Horseman Climax, Body Stage 2"] = {
42548,
},
["Headless Horseman Climax, Body Stage 3"] = {
42549,
},
["Brewfest - Dark Iron - Spawn AoE Small"] = {
42550,
},
["Invocar misil de calabaza"] = {
42552,
},
["Bandera de los Renegados"] = {
42554,
},
["Headless Horseman Climax - Body Regen (removed on death)"] = {
42556,
},
["Corazón de Don Julio"] = {
42558,
},
["Poseer vehículo"] = {
42560,
},
["Antorcha de llama eterna"] = {
42564,
},
["Zanja de llamas"] = {
42565,
65778,
},
["Incinerate Blue Visual"] = {
42567,
},
["Budd Magallenas: lanzar vial"] = {
42570,
},
["Cosmetic - Blue Flame Patch 1.0"] = {
42571,
},
["Headless Horseman Climax Ghost Visual"] = {
42575,
},
["Disparo de cañón"] = {
42576,
42578,
68397,
69399,
69400,
70172,
70173,
72207,
89786,
93728,
93729,
93731,
93732,
102121,
102227,
102228,
111522,
111569,
113719,
130264,
130265,
130583,
143796,
143802,
146389,
146390,
146738,
149445,
149467,
151045,
153124,
154178,
164207,
171044,
171046,
171418,
171950,
171952,
173481,
173574,
173575,
175107,
175108,
175110,
175111,
177310,
177311,
178615,
178616,
180844,
180846,
187256,
230252,
243472,
243473,
249596,
251402,
254543,
255435,
255437,
255438,
255488,
256954,
258810,
258863,
258879,
258987,
260168,
260695,
261591,
261592,
261671,
261693,
261704,
262365,
262366,
263193,
263197,
263198,
263207,
263216,
263399,
263855,
263859,
263860,
263862,
265561,
265562,
267004,
267127,
267129,
267152,
267181,
267789,
268388,
268971,
271743,
271744,
271746,
272036,
272166,
272171,
274697,
274698,
275311,
275747,
276255,
277239,
279717,
279718,
280166,
280382,
280387,
280690,
280695,
282364,
283002,
283215,
283218,
283219,
283272,
283276,
283280,
283404,
284584,
284591,
285207,
285915,
285916,
285917,
285918,
285919,
286508,
286518,
286521,
286531,
288203,
288206,
288207,
294984,
295162,
295536,
295542,
295552,
295639,
295640,
299946,
299947,
300075,
302035,
302098,
302100,
314660,
314708,
403005,
430636,
430967,
435423,
435442,
435449,
435451,
457570,
458846,
471926,
472239,
472244,
1292607,
1292608,
1292618,
1292626,
1292628,
1298923,
},
["Tormenta de energía"] = {
42577,
43983,
},
["Ira de zarpa"] = {
42583,
43149,
43150,
},
["Dark Iron Start Attack, Scare Reveler"] = {
42585,
},
["Cosmetic - Blue Flame Patch 2.0"] = {
42586,
},
["Cuchilla de jinete"] = {
42587,
},
["Rosa de Kailee"] = {
42588,
},
["Sol carmesí"] = {
42589,
},
["Estrella fugaz"] = {
42590,
202445,
224484,
366211,
366213,
420236,
420237,
423017,
424580,
1295133,
},
["Piedra tajadera"] = {
42591,
},
["Sangre de ámbar"] = {
42592,
},
["Faceta de eternidad"] = {
42593,
},
["Calabacino"] = {
42596,
},
["Sumergir mascota"] = {
42598,
},
["Headless Horseman Climax, Head: Periodic"] = {
42603,
},
["Cosmetic - Blue Fireball to Random Target"] = {
42604,
},
["Dark Iron Stop Attack, Normal Reveler"] = {
42605,
},
["Forma del águila"] = {
42606,
},
["Forma del lince"] = {
42607,
},
["Forma del dracohalcón"] = {
42608,
},
["Calabacino siniestro"] = {
42609,
},
["Cosmetic - Blue Flame Patch 0.2"] = {
42610,
},
["Fragmento centelleante pequeño"] = {
42615,
},
["Vertex Color Lt. Blue"] = {
42617,
},
["Invocar elemental de hielo"] = {
42618,
},
["Mission: Eternal Flame: Bunny 01 Kill Credit"] = {
42632,
},
["Mission: Eternal Flame: Bunny 02 Kill Credit"] = {
42633,
},
["Mission: Eternal Flame: Bunny 03 Kill Credit"] = {
42634,
},
["Mission: Eternal Flame: Bunny 04 Kill Credit"] = {
42635,
},
["Headless Horseman - Conflagrate, Periodic Aura"] = {
42637,
},
["Headless Horseman - Conflagrate Target Test"] = {
42638,
},
["Pasta de pescado de Pagle"] = {
42644,
},
["Brewfest - Dark Iron - Marching"] = {
42647,
},
["Ejército de muertos"] = {
42650,
42651,
45486,
45487,
45493,
45494,
49099,
49100,
61382,
61383,
67761,
67762,
183990,
183992,
183995,
205491,
221180,
233112,
245162,
280312,
280313,
280440,
280447,
357890,
357891,
362862,
391802,
418189,
1263406,
1263477,
1263478,
1263480,
1263481,
1276821,
1276823,
1276927,
},
["Transformación de escoba"] = {
42652,
},
["Cosmetic - Budd Nedreck - Throw Vial Rebound"] = {
42654,
},
["Brewfest - Dark Iron - Report Death"] = {
42655,
},
["Cosmetic - Zul'Jin Essence Spawn-in"] = {
42656,
},
["Cosmetic - Zul'Jin Event - Blue Smoke Flare"] = {
42657,
},
["¡Ataca!"] = {
42658,
42767,
42782,
},
["Cosmetic - Zul'Jin Essence"] = {
42659,
},
["Gavis Greyshield Credit"] = {
42660,
},
["Sobrehombros de acerira"] = {
42662,
},
["Invocar máquina topo Hierro Negro"] = {
42665,
43561,
},
["The Shadow Vault: See Vaelen's Invisibility"] = {
42666,
},
["Escoba voladora"] = {
42667,
42673,
},
["Escoba voladora presta"] = {
42668,
42679,
},
["Reemplazar equipo de buceo reparado"] = {
42670,
},
["Holiday - Brewfest - Dark Iron Knockback Target Test"] = {
42674,
},
["Holiday - Brewfest - Dark Iron Knockback Aura"] = {
42676,
},
["Headless Horseman Attack - Victory Event"] = {
42682,
},
["Cadena de adamantita"] = {
42687,
42688,
},
["Paz de Ogri'la"] = {
42691,
},
["Cosmetic - Zul'Aman Climax - Skull Missile"] = {
42694,
},
["Holiday - Brewfest - Dark Iron Knock-down Power-up"] = {
42695,
},
["Maestro borracho"] = {
42696,
},
["¡Peligro! ¡Explosivo!: mena trampa"] = {
42697,
},
["Decremento"] = {
42702,
59397,
256890,
256895,
},
["Dinamita para tontos de Aro de Acero"] = {
42703,
},
["Resurrección de la Plaga"] = {
42704,
42857,
42862,
42863,
},
["Cosmetic - Tiny Blue Fireball to Random Loc"] = {
42706,
},
["Bomba incendiaria"] = {
42707,
256798,
},
["Rugido pasmante"] = {
42708,
59708,
64825,
64944,
185728,
256661,
454905,
},
["Cosmetic - Blue Flame Patch 0.5"] = {
42709,
},
["Teletransporte de Revolcafango a Ventormenta"] = {
42710,
},
["Teletransporte de Ventormenta a Revolcafango"] = {
42711,
},
["Summon Dark Iron Mug Power-Up"] = {
42712,
},
["Brewfest Request Chick Chuck Power-Up"] = {
42713,
},
["Invocar tumba de Escarcha"] = {
42714,
},
["Brewfest Chick Chuck Power-Up"] = {
42715,
},
["Self Root Forever (No Visual)"] = {
42716,
},
["Aparato de buceo"] = {
42717,
},
["Cosmetic - Zul'Aman Quest - Zul'jin Spirit Beam"] = {
42720,
},
["Send Them Packing: On Successful Dummy Spell Kill Credit"] = {
42721,
},
["Machaque oscuro"] = {
42723,
59709,
220115,
220116,
272283,
296718,
296733,
305612,
},
["Panfleto manipulado"] = {
42725,
},
["Cosmetic - Immolation (Whole Body)"] = {
42726,
},
["Rugido espantoso"] = {
42728,
42729,
59734,
61485,
136716,
163771,
321104,
341886,
341887,
390115,
456835,
1222247,
},
["Golpe de desgracia"] = {
42730,
42739,
59735,
59736,
},
["Coselete de merodeador de las Sombras"] = {
42731,
},
["Panfleto A"] = {
42733,
},
["Runa de protección de Njord"] = {
42740,
59616,
},
["¡Animado!"] = {
42741,
},
["Cosmetic - Zul'Aman - Budd - Spirit Particles"] = {
42744,
},
["Aplastar armadura"] = {
42747,
52581,
63355,
64002,
76703,
121185,
196194,
275597,
277307,
357107,
357370,
396599,
1256561,
},
["Hacha de las Sombras"] = {
42748,
42751,
59720,
},
["Tetera de potaje goblin"] = {
42753,
},
["Crear golosinas de calabaza"] = {
42754,
},
["Potaje goblin"] = {
42755,
42760,
},
["Razael Kill Credit"] = {
42756,
},
["Headless Horseman - Force Cast - Create Pumpkin Treats"] = {
42757,
},
["Brewfest - Dark Iron Attack - Keg Marker"] = {
42761,
},
["Crear potaje goblin"] = {
42762,
},
["Silla para pescar"] = {
42766,
},
["Liberar can de peste"] = {
42769,
},
["Headless Horseman - Create Pumpkin Treats Aura"] = {
42774,
},
["Crear golosinas de calabaza (apilable)"] = {
42775,
},
["Tigre espectral"] = {
42776,
},
["Tigre espectral presto"] = {
42777,
},
["Bofetada zumbadora"] = {
42780,
57845,
59606,
},
["Upper Deck - Spectral Tiger Mount"] = {
42781,
},
["Plaguehound Dummy"] = {
42785,
},
["Eco de Ymiron"] = {
42786,
43466,
},
["Alimentar a can de peste"] = {
42788,
},
["Ping Master"] = {
42789,
43393,
44159,
},
["Embelesar can de peste"] = {
42790,
},
["Bandera recién soltada"] = {
42792,
50326,
50327,
},
["Quemar cuerpo"] = {
42793,
169811,
244037,
},
["Holiday - Brewfest - Random Mug Fling"] = {
42794,
},
["Ingvar fingir muerte"] = {
42795,
},
["Transformación de Ingvar"] = {
42796,
},
["Brewfest - Dark Iron - Get Active Number"] = {
42797,
},
["Brewfest - Dark Iron - Get Active Number Aura"] = {
42798,
},
["Lyana Kill Credit"] = {
42799,
},
["Invocar un río de cresas"] = {
42800,
},
["La marca de los Illidari"] = {
42801,
},
["Queen Angerboda's On Reaction 2 Beam"] = {
42808,
},
["Absorción de alma de la Reina Inquinoda"] = {
42809,
},
["Necrolord Cosmetic Purple Glow"] = {
42810,
},
["Teletransportar otros"] = {
42811,
},
["Cohete de Theramore azul"] = {
42813,
},
["Cohete de Theramore amarillo"] = {
42815,
},
["Cohete de Theramore morado"] = {
42816,
},
["Cuerno de clamavermis"] = {
42817,
},
["Headless Horseman - Wisp Flight Port"] = {
42818,
},
["Headless Horseman - Wisp Flight Missile"] = {
42821,
},
["Apertura de jaula de Gjalerbron"] = {
42822,
},
["Headless Horseman - Wisp Invis"] = {
42823,
},
["Resultado: encoger"] = {
42824,
},
["Resultado: partir"] = {
42827,
},
["Resultado: crecer y explotar"] = {
42828,
},
["Llamas caóticas"] = {
42829,
249224,
253092,
254106,
},
["Resultado: crecer"] = {
42830,
},
["Resultado: encoger y extinguir"] = {
42831,
},
["Apertura de Gjalerbron grande"] = {
42836,
},
["Tótem de espíritu (Fuego)"] = {
42837,
},
["Tótem de espíritu (Agua)"] = {
42838,
},
["Headless Horseman - Wisp Port to Horseman"] = {
42839,
},
["Agro Desuelladragones"] = {
42864,
42865,
},
["Lanzar arpón Desuelladragones"] = {
42870,
},
["Cosmetic - Drink Tankard"] = {
42871,
},
["Headless Horseman Climax - Summoning Rhyme"] = {
42878,
},
["Headless Horseman Climax - Summoning Rhyme Aura"] = {
42879,
},
["Cosmetic - Combat Attack 1H"] = {
42880,
44078,
1266199,
},
["Valgarde Broadcast 001"] = {
42881,
},
["Valgarde Broadcast 002"] = {
42882,
},
["Valgarde Broadcast 003"] = {
42883,
},
["Valgarde Broadcast 004"] = {
42884,
},
["Valgarde Broadcast 004-1"] = {
42885,
},
["Valgarde Broadcast 004-2"] = {
42886,
},
["Valgarde Broadcast 004-3"] = {
42887,
},
["Valgarde Broadcast 004-4"] = {
42888,
},
["Cosmetic - Combat Attack 2H"] = {
42889,
},
["Cosmetic - Combat Knockdown Foe"] = {
42895,
},
["Cosmetic - Combat Whirlwind"] = {
42901,
},
["Cosmetic - Combat Attack Offhand"] = {
42902,
},
["Cosmetic - Combat Special Attack 1H"] = {
42903,
44079,
88124,
},
["Cosmetic - Combat Special Attack 2H (Whirlwind SFX)"] = {
42904,
},
["Disparo distorsionado por el tiempo"] = {
42905,
},
["Cosmetic - Combat Shield Block"] = {
42906,
},
["Cosmetic - Combat Shield Bash"] = {
42907,
},
["Cosmetic - Combat Kick"] = {
42908,
80930,
124287,
},
["Headless Horseman Climax - Summoning Rhyme, Shake, Medium"] = {
42909,
},
["Headless Horseman Climax - Summoning Rhyme, Shake, Small"] = {
42910,
},
["Invocar alma en pena"] = {
42912,
397479,
397480,
421088,
421089,
421091,
421092,
421093,
421094,
},
["Dulce de Halloween"] = {
42919,
44436,
},
["¡Arre!"] = {
42924,
75275,
267404,
},
["Carnero enfurruñado"] = {
42936,
},
["Valgarde Broadcast Blocker"] = {
42948,
},
["Teletransporte a El Confín Violeta"] = {
42953,
},
["Crear refrigerio"] = {
42955,
42956,
43988,
74625,
92727,
92739,
92799,
92802,
92805,
92822,
92826,
116130,
116136,
167141,
167143,
176351,
190336,
236768,
428908,
},
["Cosmetic - Combat Knockdown Self"] = {
42963,
79304,
1244554,
},
["Dolor de barriga"] = {
42966,
43049,
217869,
217870,
},
["Deflagración de Fuego"] = {
42967,
171029,
},
["Eliminar arpón Desuelladragones"] = {
42968,
},
["Desaparición de Deflagración"] = {
42969,
},
["Headless Horseman - Burning (Cosmetic)"] = {
42971,
},
["Verdugo"] = {
42974,
42976,
187431,
372261,
445584,
},
["Apertura de jaula de los Desuelladragones"] = {
42981,
},
["Teletransporte de príncipe vampiro"] = {
42982,
},
["Invocar guerrero de Valgarde"] = {
42984,
},
["Carnero: trote"] = {
42992,
},
["Carnero: medio galope"] = {
42993,
},
["Carnero: galope"] = {
42994,
},
["Prisionero de Valgarde libre"] = {
43006,
},
["Autodesaparición"] = {
43014,
168169,
168649,
},
["Invocar mago de Valgarde"] = {
43028,
},
["Invocar sacerdote de Valgarde"] = {
43030,
},
["Invocar paladín de Valgarde"] = {
43032,
},
["Descarga de Escarcha oscura"] = {
43033,
},
["Headless Horseman - Wisp Escape Missile"] = {
43034,
},
["Descarga de Escarcha oscura: Escarcha"] = {
43035,
},
["Desmembrar cadáver"] = {
43036,
},
["Gruesome, But Necessary: Kill Credit"] = {
43037,
},
["Insignia de mando de la Guardia Oeste"] = {
43042,
},
["Catalejo"] = {
43051,
80676,
80681,
83847,
104945,
130432,
133716,
141528,
146005,
155411,
156009,
156011,
159494,
172660,
202133,
220252,
268438,
275706,
277884,
288062,
372457,
396292,
401431,
401432,
401536,
},
["Fatiga de carnero"] = {
43052,
},
["Expeler alma de vampiro"] = {
43053,
},
["Canal de Expeler alma de vampiro"] = {
43054,
},
["Recuperar alma de vampiro"] = {
43055,
},
["Canal de Recuperar alma de vampiro"] = {
43056,
},
["Burn Skorn, Burn!: NW Kill Credit"] = {
43058,
},
["Gruesome, But Necessary: Vrykul On Dismember"] = {
43059,
},
["Ojos del Águila"] = {
43060,
376185,
},
["Burn Skorn, Burn!: NE Kill Credit"] = {
43061,
},
["Burn Skorn, Burn!: SW Kill Credit"] = {
43063,
},
["Eyes of the Eagle: Player Force Cast"] = {
43064,
},
["Burn Skorn, Burn!: Barracks Kill Credit"] = {
43065,
},
["Towers of Certain Doom: NW Kill Credit"] = {
43067,
},
["Sergeant's Flare Effect"] = {
43068,
},
["Torres de muerte segura: fuego de cañón de Skorn"] = {
43069,
},
["Val'kyr Invisibility Type 1"] = {
43070,
},
["Val'kyr Invisibility Type 1 (Detect)"] = {
43071,
},
["Towers of Certain Doom: Tower Caster Instakill"] = {
43072,
},
["Práctica con jarra"] = {
43073,
43126,
},
["Taxi a El Brisaveloz"] = {
43074,
},
["Sentencia de las Val'kyr"] = {
43075,
},
["Marcar cañón"] = {
43076,
},
["Towers of Certain Doom: E Kill Credit"] = {
43077,
},
["Quest - Howling Fjord - Guide Our Sights - FX Master"] = {
43080,
},
["Random Circumference Point Cannon Part 01"] = {
43081,
},
["Random Circumference Point Cannon Part 02"] = {
43082,
},
["Préstamo de catalejo"] = {
43084,
43103,
},
["Cosmetic - Ready Spell Directed State (Frost)"] = {
43085,
},
["Towers of Certain Doom: SW Kill Credit"] = {
43086,
},
["Towers of Certain Doom: SE Kill Credit"] = {
43087,
},
["Pergamino de ascensión vrykul"] = {
43089,
},
["Force Cast Blessed Vial Cleanup DND"] = {
43090,
},
["¡Detén la ascensión!: Invocar alma de Halfdan"] = {
43091,
},
["¡Detén la ascensión!: Destrucción del alma de Halfdan"] = {
43092,
},
["Lanzamiento doloroso"] = {
43093,
},
["Valgarde Prisoner Credit"] = {
43094,
},
["Parálisis progresiva"] = {
43095,
},
["Invocar a todos los jugadores"] = {
43096,
43097,
},
["Teletransporte al centro"] = {
43098,
156806,
411860,
},
["Headless Horseman Climax - Command, Head Requests Body"] = {
43101,
},
["Emblema de Pezuña Invernal"] = {
43102,
},
["Herida profunda"] = {
43104,
270488,
278733,
311744,
314568,
320965,
},
["Headless Horseman Climax - Body Regen (confuse only - removed on death)"] = {
43105,
},
["Brave's Flare Effect"] = {
43106,
},
["Quebrantahuesos"] = {
43108,
170650,
170652,
170658,
171799,
345128,
},
["Invocar espíritu de lobo"] = {
43110,
69390,
147071,
147794,
154438,
},
["Headless Horseman Climax - Command, Body Tells Body to Move"] = {
43111,
},
["Muro de Fuego"] = {
43113,
43114,
91328,
91329,
91337,
91397,
91398,
123961,
},
["Vial de peste"] = {
43115,
},
["Torbellino de jinete"] = {
43116,
43118,
},
["Tormenta"] = {
43121,
136799,
136812,
136826,
148539,
148543,
156515,
156840,
156841,
196870,
196871,
272538,
286452,
286453,
290629,
385909,
396249,
396250,
396251,
434285,
434288,
434289,
1218182,
1218183,
1250268,
},
["Operación: cólera de Skorn: crear insignia"] = {
43122,
},
["¡Skorn debe caer!: Crear muestra"] = {
43123,
},
["Robavida"] = {
43124,
43125,
},
["Carga de raptor"] = {
43128,
},
["Headless Horseman - Speaks"] = {
43129,
},
["Vid espeluznante"] = {
43130,
},
["Vides persistentes"] = {
43131,
},
["Ráfaga de veneno"] = {
43132,
297477,
446700,
458814,
1221714,
},
["Incubar arañitas"] = {
43134,
},
["Moco burbujeante"] = {
43135,
427449,
427559,
},
["Test at Sea Taxi"] = {
43136,
},
["North Fleet Reservist Kill Credit"] = {
43138,
},
["Fingir y ahogarse"] = {
43141,
66419,
},
["Transfigurarse"] = {
43142,
43573,
44054,
},
["Transformación Halazzi"] = {
43143,
43145,
43271,
43272,
43293,
43311,
43615,
},
["Eclosionar todos los huevos"] = {
43144,
},
["Eyes of the Eagle: Send Event to Talonshrike"] = {
43146,
},
["Feather Visual"] = {
43147,
},
["Jinete decapitado – Tamaño de fuego GRANDE"] = {
43148,
},
["Necroseñor: Rayo morado"] = {
43151,
},
["Carrera de lince"] = {
43152,
43153,
120699,
},
["Protector de barril de la Fiesta de la Cerveza"] = {
43156,
},
["Bote de peste de Tillinghast"] = {
43157,
},
["Tiene escopeta de balines"] = {
43158,
},
["Infusión de alma"] = {
43159,
167752,
167770,
167892,
171378,
234141,
317103,
317104,
325665,
329184,
339232,
339243,
339244,
339281,
345805,
345806,
345807,
348407,
348412,
348413,
348414,
348415,
},
["Huevos verdes y crías: Invocar a protocría apestada"] = {
43160,
},
["Spirit Particles (green - Chest)"] = {
43161,
},
["Poison Elemental Impact Visual"] = {
43166,
},
["Brewfest Keg Keeper Redemption"] = {
43168,
},
["Presencia Desuelladragones"] = {
43170,
43171,
},
["Carne apestada de Tillinghast"] = {
43172,
},
["Draconis Gastritis: Kill Credit"] = {
43174,
},
["Draconis Gastritis: Script Effect to Master"] = {
43175,
},
["Estomago molesto"] = {
43176,
87352,
346115,
},
["Draconis Gastritis: Proto-Drake Vomit Effect"] = {
43177,
},
["Plantar estandarte de los Renegados"] = {
43178,
},
["Headless Horseman - Burning (Cosmetic), Base"] = {
43184,
},
["Probar cuerno"] = {
43189,
},
["Apertura de jaula de Oluf"] = {
43190,
},
["Ulf Credit"] = {
43191,
},
["Oric Credit"] = {
43192,
},
["Gunnar Credit"] = {
43193,
},
["Descomponer"] = {
43200,
43201,
381823,
},
["Luz brillante"] = {
43202,
43203,
43235,
133737,
133738,
133739,
133740,
134124,
136121,
139129,
182104,
260475,
321136,
327510,
442168,
},
["Brewfest Keg Keeper Redemption (Force)"] = {
43206,
},
["Remolino de llamas"] = {
43208,
43213,
44090,
198607,
198608,
},
["Dejar carne de carnero"] = {
43209,
},
["Escopeta de balines"] = {
43210,
43211,
},
["Combinar carne de carnero"] = {
43214,
},
["Pilar de Fuego"] = {
43216,
43218,
151601,
151602,
364041,
408611,
408614,
408616,
408619,
},
["Invisibilidad de Ares"] = {
43221,
43222,
43229,
},
["Bendición de reyes superior"] = {
43223,
},
["Servidor de la Luz"] = {
43227,
},
["Guided by the Oathbound QC"] = {
43228,
},
["Servitor Aggro Aura"] = {
43230,
43231,
},
["Invocar can de peste rastreador"] = {
43232,
},
["Quemar estructura"] = {
43233,
},
["Invocar huargo merodeador"] = {
43237,
},
["Desaparición de criatura atrapada"] = {
43239,
},
["Mass Dispel - Cosmetic"] = {
43241,
},
["Celeridad llameante"] = {
43242,
},
["Headless Horseman - Create Water Bucket, Barrel Splash"] = {
43244,
},
["Rugido alarmante"] = {
43249,
53048,
},
["Zul'Aman - Crate Burst"] = {
43255,
},
["Aluvión de lince"] = {
43256,
43257,
43290,
97922,
},
["Cosmetic - Zul'Aman - Dust Cloud"] = {
43258,
},
["Brewfest - Barker Bunny 1"] = {
43259,
},
["Brewfest - Barker Bunny 2"] = {
43260,
},
["Brewfest - Barker Bunny 3"] = {
43261,
},
["Brewfest - Barker Bunny 4"] = {
43262,
},
["Provocación necrófaga"] = {
43263,
},
["Provocación periódica"] = {
43264,
319545,
},
["Guerrero de Gjalerbron: velocidad de montura 100%"] = {
43266,
},
["Invocar gigante de piedra"] = {
43269,
},
["Atar gigante de piedra"] = {
43270,
},
["Bajar de oso"] = {
43274,
},
["Invocar bebé de viuda desgarrada"] = {
43275,
},
["Invocar murciélago Garranegra"] = {
43276,
},
["Invocar huargo colmillo sajante"] = {
43277,
},
["Invocar taumaturgo de runas de Gjalerbron"] = {
43278,
},
["Invocar vigía del sueño de Gjalerbron"] = {
43279,
},
["Invocar a guerrero de Gjalerbron"] = {
43280,
},
["Invocar horror pútrido"] = {
43281,
},
["Invocar a rabioso de Inbjerskorn"] = {
43282,
},
["Invocar a trabajador forestal de Inbjerskorn"] = {
43283,
},
["Invocar a miembro de tribu de Inbjerskorn"] = {
43284,
},
["Invocar a oráculo de Inbjerskorn"] = {
43285,
},
["Usar la Sierrahuesos de Grick"] = {
43286,
},
["Rivenwood Captives: Player On Quest"] = {
43287,
},
["Rivenwood Captives: Player Not On Quest"] = {
43288,
},
["Invocar a explorador de Susurro de Bruma liberado"] = {
43289,
},
["Lanzar botella"] = {
43291,
51661,
68552,
262164,
317675,
317676,
382038,
1215825,
1215826,
1215828,
1215829,
},
["Fallen Combatant Credit"] = {
43297,
},
["¡Ok!"] = {
43300,
},
["Headless Horseman Climax - Heal Body"] = {
43306,
},
["¡Dales un susto de guano!: Invocar a Guano Garranegra"] = {
43307,
},
["Buscar pescado"] = {
43308,
1306122,
},
["Nivel de carnero: neutral"] = {
43310,
},
["Elemental Prison (Cosmetic)"] = {
43312,
},
["Indicador de objetivo"] = {
43313,
45723,
1215672,
},
["Scare the Guano Out of Them!: Firecracker Visual"] = {
43314,
},
["Insulto vrykul"] = {
43315,
},
["Windwarden Channeling"] = {
43320,
},
["Risa de niño humano"] = {
43321,
},
["Set Malacrass Adds"] = {
43322,
},
["Llanto de niño humano"] = {
43323,
},
["Risa de niño orco"] = {
43324,
},
["Arpón de Oluf"] = {
43325,
48282,
},
["Soltar clave antigua"] = {
43326,
},
["Cosmetic - Stun"] = {
43328,
},
["Invocar alma elemental"] = {
43329,
},
["Invocar destino de alma"] = {
43331,
},
["Carnero agotado"] = {
43332,
},
["Disparar peste"] = {
43333,
44005,
72205,
194430,
341775,
},
["Sentencia del sobrestante Val'kyr"] = {
43334,
},
["Colgante de Lurielle"] = {
43340,
49624,
},
["Fjord Sprite Redemption Credit"] = {
43341,
},
["Lluvia de dulces"] = {
43344,
},
["[DND] Brewfest - Quest - Speed Bunny Green"] = {
43345,
},
["[DND] Brewfest - Quest - Speed Bunny Yellow"] = {
43346,
},
["[DND] Brewfest - Quest - Speed Bunny Red"] = {
43347,
},
["Aplastamiento de cabeza"] = {
43348,
259298,
},
["Alma purificadora"] = {
43351,
},
["Núcleo de hielo encantado"] = {
43354,
},
["Vertex Color Grey"] = {
43355,
77131,
},
["Flagelo feral"] = {
43357,
191153,
202045,
440143,
},
["Llamada de la bestia"] = {
43359,
},
["Domesticar"] = {
43361,
341841,
},
["Regla"] = {
43363,
},
["La limpieza: lanzamiento de santuario"] = {
43365,
},
["Vrykul Custom Spell Animation"] = {
43366,
43367,
},
["Haz de cuerda"] = {
43368,
43785,
43834,
46674,
63413,
63605,
66206,
70153,
72664,
73113,
75221,
84167,
84168,
84171,
84172,
87490,
96190,
104884,
115048,
146113,
146126,
150725,
152312,
152315,
152316,
152317,
152876,
155760,
163315,
163610,
163611,
172527,
172528,
172551,
185355,
185356,
194305,
198194,
220958,
226884,
228846,
234103,
234112,
243642,
244114,
244982,
246824,
251711,
253318,
254495,
254764,
255729,
255730,
258144,
259225,
260055,
260733,
261932,
263464,
263704,
265294,
265429,
280571,
302230,
308574,
311829,
337285,
370168,
383663,
383673,
405398,
445314,
446742,
449148,
453241,
453280,
460129,
460130,
1237260,
},
["Disfraz de huargo"] = {
43369,
68347,
},
["Provocación de Gorth"] = {
43370,
},
["Bjorn Kill Credit"] = {
43371,
},
["Llenar frasco"] = {
43373,
43973,
},
["Mezclar sangre"] = {
43374,
43972,
},
["Mezcla de sangre vrykul"] = {
43375,
},
["Mezcla fallida"] = {
43376,
43378,
43970,
},
["Mezcla exitosa"] = {
43377,
},
["La limpieza: crear un disfraz de huargo"] = {
43379,
},
["Mission: Pack Retrieval: Create Apothecary's Pack"] = {
43380,
},
["Spray de peste"] = {
43381,
54495,
},
["Descargas de espíritu"] = {
43382,
43383,
139004,
139005,
140288,
140289,
245384,
245385,
259128,
},
["Spray Credit"] = {
43384,
},
["Plagued Vrykul Dummy"] = {
43385,
},
["Mezcla especial de Peppy"] = {
43386,
},
["Invocar rascacio del Norte"] = {
43387,
},
["Invocar a espía renegado"] = {
43389,
},
["Invocar a sacudidor de Caldemere"] = {
43390,
},
["Montar abominación"] = {
43392,
321913,
},
["Invisibilidad de objetivo"] = {
43396,
45720,
},
["Detectar invisibilidad de objetivo"] = {
43398,
45725,
},
["Plagued Vrykul Force Credit"] = {
43399,
},
["Plagued Vrykul Explode Credit"] = {
43400,
},
["Cosmetic - Blood Explosion Green - Large"] = {
43401,
},
["Bombas de precisión de Martillo de Mena"] = {
43403,
},
["Mission: Plague This!: Orehammer's Precision Bombs Dummy"] = {
43404,
},
["Gossip NPC Appearance - Blood Elf Female, Hallow's End"] = {
43405,
},
["Gossip NPC Appearance - Blood Elf Male, Hallow's End"] = {
43406,
},
["Golpe cortante"] = {
43410,
224667,
260716,
260717,
279039,
284232,
321874,
332836,
429910,
},
["¡Galería de tiro!"] = {
43411,
43469,
43470,
43471,
},
["Lanzar lanza"] = {
43413,
50592,
50593,
51603,
54431,
54617,
55217,
56690,
64041,
75168,
75423,
106556,
115062,
123429,
131891,
132644,
134925,
134926,
136176,
136409,
136984,
136986,
136989,
137058,
137660,
139696,
139697,
139698,
140106,
149394,
164100,
173418,
173419,
182700,
192131,
193113,
197137,
198723,
205748,
211403,
217985,
219608,
238675,
238694,
241452,
241453,
244811,
261124,
262632,
267230,
268794,
270665,
270666,
270971,
273337,
273897,
285335,
286841,
286845,
286846,
286847,
294326,
294327,
318021,
320143,
321570,
346103,
369865,
370976,
370979,
370982,
381280,
385462,
392224,
392737,
392739,
427384,
1214531,
1214532,
},
["Cosmetic - Explosive Charge w AOE Knockback"] = {
43418,
},
["Mission: Plague This!: Kill Credit"] = {
43419,
},
["Paralizado"] = {
43437,
129553,
133309,
163568,
213443,
444018,
},
["Terror de fatalidad"] = {
43439,
},
["Éxito en tutorial de la galería de tiro"] = {
43445,
},
["Efecto de Trampa explosiva"] = {
43446,
80595,
128961,
},
["Trampa con culebras"] = {
43449,
43485,
45145,
57879,
80004,
80007,
128952,
128960,
},
["Brewfest - apple trap - friendly DND"] = {
43450,
},
["Cosmetic - Small White Smoke Flare"] = {
43452,
},
["Resguardo de runa"] = {
43453,
},
["Arremetida casi abrumadora"] = {
43456,
},
["Bola de energía"] = {
43457,
137057,
137212,
1213841,
1270479,
1270481,
1270483,
},
["Secretos de Calavermis"] = {
43458,
},
["Rag Doll Visual"] = {
43463,
},
["Cosmetic - White Smoke"] = {
43467,
94423,
122100,
},
["Secretos de Nafsavar"] = {
43468,
},
["Éxito fácil en la galería de tiro"] = {
43472,
},
["Éxito regular en la galería de tiro"] = {
43473,
},
["Éxito difícil en la galería de tiro"] = {
43474,
},
["Completar misión diaria del Valle de Alterac"] = {
43475,
69160,
69501,
},
["Completar misión diaria del Ojo de la Tormenta"] = {
43477,
69156,
},
["Completar misión diaria de la Garganta Grito de Guerra"] = {
43483,
69158,
69496,
69497,
69498,
},
["Completar misión diaria de la Cuenca de Arathi"] = {
43484,
69153,
69499,
69500,
},
["Invocar guerrero Amani'shi"] = {
43486,
},
["Invocar águila Amani"] = {
43487,
},
["Cólera del Rey Exánime"] = {
43488,
50156,
},
["Control del Rey Exánime"] = {
43489,
},
["Crear el libro de las Runas"] = {
43490,
},
["Brewfest - apple trap - Unfriendly DND"] = {
43492,
},
["Talasita firme"] = {
43493,
},
["Teletransporte a Zul'Aman"] = {
43495,
44985,
},
["Teletransporte a la torre del zepelín de Entrañas"] = {
43496,
},
["Teletransporte a Auberdine"] = {
43497,
},
["Succionar alma"] = {
43498,
43501,
200189,
200242,
346854,
},
["BG Reinforcements - OnDeath Proc Aura"] = {
43504,
},
["Añublo de peste"] = {
43505,
43506,
},
["Magia corrupta"] = {
43507,
43508,
330913,
330920,
331001,
331058,
332140,
335509,
335511,
335536,
},
["Force Dismiss"] = {
43511,
},
["Cosmetic - Ashli's Fireball"] = {
43515,
},
["Garfa"] = {
43517,
429949,
},
["Cosmetic - Ashli's Fireball 01"] = {
43520,
},
["Crear runaoscura"] = {
43521,
},
["Cosmetic - Ashli's Fireball 02"] = {
43525,
},
["Murdis Channel"] = {
43531,
},
["Brewfest - Daily - Relay Race - Force - Summon Ram"] = {
43533,
},
["Working For the Man"] = {
43534,
},
["Relay Race - Delivered Package - DND"] = {
43535,
},
["Despertar espora"] = {
43539,
},
["Cosmetic - Pillar of Fire"] = {
43541,
},
["Invocar a Fangorn"] = {
43542,
},
["Lanzar hielo"] = {
43543,
56099,
},
["Orbe rúnico"] = {
43546,
},
["Tizona de cobre pesada"] = {
43549,
},
["Cosmetic - Zul'Aman - Jar Explosion"] = {
43552,
},
["Invocar crecimiento de hiedra"] = {
43554,
43555,
},
["Maldición del sepulcro"] = {
43556,
},
["Inquina de Gjalerbron"] = {
43560,
},
["Aparición de máquina topo"] = {
43563,
267935,
},
["Captive Stone Giant Kill Credit"] = {
43564,
},
["Runa de mando"] = {
43565,
49859,
},
["Invocar a gigante sometido"] = {
43566,
},
["Trigger Giant Summon"] = {
43567,
},
["Golpe de Escarcha"] = {
43568,
49143,
60951,
66047,
79895,
172742,
213793,
222026,
261211,
283527,
283528,
284226,
303409,
321633,
325464,
330736,
400515,
1305700,
1305762,
},
["Estado de Escarcha"] = {
43570,
325847,
},
["Send Them Packing: On /Raise Emote Dummy to Player"] = {
43572,
},
["Vacío"] = {
43589,
211657,
244624,
286449,
286451,
325967,
450007,
453620,
1223198,
1232175,
1241892,
1244253,
1244254,
1244291,
1244296,
1244319,
1245052,
1253220,
},
["Gemido psíquico"] = {
43590,
420027,
420030,
},
["Mirada fría"] = {
43593,
43594,
43613,
},
["Explosión de viento"] = {
43620,
77500,
85480,
85483,
86193,
87923,
89972,
93106,
115418,
124966,
124981,
127947,
131534,
138698,
164888,
173906,
251333,
251335,
268177,
370141,
370144,
371565,
392318,
393804,
396802,
397329,
436180,
443345,
471594,
1255922,
1255923,
1255925,
1255926,
},
["Perturbación estática"] = {
43622,
44008,
61911,
61912,
63494,
63495,
64641,
1275864,
},
["Gossip NPC Appearance - Draenei Female, Hallow's End"] = {
43623,
},
["Gossip NPC Appearance - Draenei Male, Hallow's End"] = {
43625,
},
["Gossip NPC Appearance - Dwarf Female, Hallow's End"] = {
43626,
},
["Gossip NPC Appearance - Dwarf Male, Hallow's End"] = {
43627,
},
["Gossip NPC Appearance - Gnome Female, Hallow's End"] = {
43628,
},
["Gossip NPC Appearance - Gnome Male, Hallow's End"] = {
43629,
},
["Gossip NPC Appearance - Goblin Female, Hallow's End"] = {
43630,
},
["Gossip NPC Appearance - Goblin Male, Hallow's End"] = {
43631,
},
["Gossip NPC Appearance - Human Female, Hallow's End"] = {
43632,
},
["Gossip NPC Appearance - Human Male, Hallow's End"] = {
43633,
},
["Gossip NPC Appearance - Night Elf Female, Hallow's End"] = {
43634,
},
["Gossip NPC Appearance - Night Elf Male, Hallow's End"] = {
43635,
},
["Gossip NPC Appearance - Orc Female, Hallow's End"] = {
43636,
},
["Gossip NPC Appearance - Orc Male, Hallow's End"] = {
43637,
},
["Gossip NPC Appearance - Tauren Female, Hallow's End"] = {
43638,
},
["Gossip NPC Appearance - Tauren Male, Hallow's End"] = {
43639,
},
["Gossip NPC Appearance - Troll Female, Hallow's End"] = {
43640,
},
["Gossip NPC Appearance - Troll Male, Hallow's End"] = {
43641,
},
["Gossip NPC Appearance - Undead Female, Hallow's End"] = {
43642,
},
["Gossip NPC Appearance - Undead Male, Hallow's End"] = {
43643,
},
["Cosmetic - Spear Throw"] = {
43647,
},
["Tormenta eléctrica"] = {
43648,
43657,
44007,
137300,
137301,
162653,
162657,
162663,
212867,
212872,
212877,
212884,
212885,
384620,
384628,
384644,
394974,
1216443,
1216446,
1225207,
1262566,
1275868,
1286001,
},
["Debilitar alma"] = {
43650,
198961,
200905,
206303,
215936,
215938,
215940,
304164,
312582,
},
["Arco de sobrecarga eléctrica"] = {
43652,
},
["Arco eléctrico"] = {
43653,
43654,
43655,
43656,
43659,
52921,
52924,
105404,
107220,
107222,
107264,
107265,
111205,
111259,
115025,
115026,
115032,
115033,
185973,
195109,
218532,
227269,
227270,
229430,
251524,
251525,
261792,
263607,
459358,
1297778,
1297790,
1305810,
},
["Pulso gráfico de sobrecarga eléctrica"] = {
43658,
},
["Brewfest - Throw Keg - DND"] = {
43660,
},
["Brewfest - Throw Keg - Player - DND"] = {
43662,
},
["Brewfest - Daily - Relay Race - Player - Turn In - DND"] = {
43663,
},
["Marca profana"] = {
43664,
},
["Desactivar runas"] = {
43666,
235052,
278035,
402881,
},
["Holiday - Brewfest - Dark Iron - Get Region - Spawn"] = {
43668,
},
["Holiday - Brewfest - Dark Iron - Get Region - Is ORG"] = {
43669,
},
["Holiday - Brewfest - Dark Iron - Get Region - Is IF"] = {
43670,
},
["Montar sobre vehículo"] = {
43671,
43695,
47020,
47084,
47761,
48754,
49242,
52391,
56687,
57053,
57346,
59119,
60682,
60683,
61421,
61791,
63112,
63151,
63221,
63313,
63314,
63315,
63316,
63344,
63345,
63827,
64138,
64387,
64388,
65403,
65928,
66245,
67373,
67390,
67830,
68372,
68503,
69063,
69284,
69342,
69692,
69747,
70429,
70510,
70640,
72764,
76546,
77419,
77901,
78360,
78667,
78739,
78749,
78752,
78759,
78760,
78762,
78764,
83910,
84361,
84436,
84495,
84499,
84896,
85380,
86826,
87088,
87171,
87338,
87716,
87749,
88066,
88360,
89397,
89731,
89743,
93970,
94507,
94586,
94587,
94654,
94672,
94996,
95727,
95733,
96160,
96209,
96812,
98297,
98360,
98509,
98691,
98750,
98843,
98853,
99099,
99372,
99421,
99444,
101905,
101906,
102717,
103030,
106287,
107049,
107123,
108699,
110257,
113336,
114046,
115019,
115560,
115631,
119940,
120059,
121302,
127740,
127827,
129862,
130210,
130811,
132618,
134145,
137253,
137338,
144706,
144707,
144781,
148764,
149494,
153154,
153749,
154608,
155700,
155702,
160488,
161545,
161567,
161571,
162738,
163906,
164314,
164848,
173372,
173426,
173437,
178671,
178677,
178807,
183363,
183944,
183982,
184568,
188403,
188424,
188533,
188718,
188730,
190262,
190316,
192056,
192550,
198178,
205064,
207433,
211025,
211702,
213173,
215636,
215637,
218009,
218573,
224773,
224979,
225192,
225451,
226759,
227140,
227274,
229435,
232721,
234082,
240676,
243683,
245830,
248547,
250616,
250637,
250673,
251347,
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
256857,
256881,
256929,
257799,
257816,
260342,
261371,
261381,
263610,
263670,
263671,
264320,
264321,
264323,
266183,
266204,
268394,
268757,
443717,
452513,
452803,
459291,
},
["Generador de flechas de adamantita"] = {
43676,
},
["Parado"] = {
43680,
95784,
106187,
186596,
187959,
219003,
249642,
264052,
264304,
269088,
269457,
283153,
},
["Inactivo"] = {
43681,
78726,
94028,
138089,
139352,
139752,
139767,
139769,
219004,
267775,
291256,
295540,
295557,
295558,
295559,
295560,
295561,
296741,
296742,
296743,
403954,
464696,
1311953,
},
["Alpha Worg: On Quest Accept Force Cast"] = {
43682,
},
["Canal de imagen no heroico"] = {
43685,
},
["Quest - Dismiss Plaguehound"] = {
43687,
},
["Oso de guerra Amani"] = {
43688,
55293,
},
["+20% de probabilidad de golpe"] = {
43689,
},
["Canal de imagen heroica"] = {
43691,
49515,
49517,
49519,
49524,
49525,
},
["Comparar runas"] = {
43692,
},
["Image of Megalith Kill Credit"] = {
43693,
},
["Dientecitos"] = {
43697,
142995,
},
["Malaliento"] = {
43698,
142993,
},
["Cebo de sombrero de pesca"] = {
43699,
128587,
},
["Bote de elfo de sangre"] = {
43700,
},
["Control de bote de hielo"] = {
43701,
},
["Montar sobre Speedboat"] = {
43702,
},
["Izquierda"] = {
43703,
261067,
334305,
334372,
1240838,
},
["Centro"] = {
43704,
},
["Derecha"] = {
43705,
261068,
334367,
334373,
1240839,
},
["Sopa de pez calavera"] = {
43707,
},
["General Trigger 1"] = {
43709,
136195,
136683,
141482,
144752,
145317,
147025,
151307,
167447,
199762,
210121,
},
["Remedio diabólico"] = {
43710,
},
["Headless Horseman - Start Fire Target Test (Guard)"] = {
43711,
},
["Locura de mojo"] = {
43712,
},
["Piel endurecida"] = {
43713,
71586,
388825,
465534,
1216757,
},
["Brewfest - Relay Race - Intro - Force - Player to throw- DND"] = {
43714,
},
["Headless Horseman - Start Fire (Guard)"] = {
43715,
},
["Llamada del rabioso"] = {
43716,
},
["Determinación salvaje"] = {
43717,
},
["Estofado de kaliri"] = {
43718,
},
["Aprendiz de envíos"] = {
43719,
},
["Trigger Brewfest Racing Ram - Relay Race - Intro"] = {
43720,
},
["Ilustrado"] = {
43722,
321387,
321388,
321390,
1217242,
},
["Sorpresa diabólica a la parrilla"] = {
43723,
43753,
},
["Sopa espiritual"] = {
43724,
},
["Electrificado"] = {
43730,
64930,
136615,
136691,
136693,
137892,
137895,
137896,
137897,
137901,
138788,
138821,
140139,
200445,
291258,
300952,
303864,
394826,
1216461,
},
["Arrasamiento con relámpagos"] = {
43731,
43733,
134958,
},
["Eliminar maldición Amani"] = {
43732,
},
["Gracia lunar"] = {
43740,
},
["Force Cast Quest - Super Hot Stew"] = {
43746,
},
["Brewfest - Daily - Relay Race - Player - Increase Mount Duration - DND"] = {
43755,
},
["Invocar cofre de talismanes Amani"] = {
43756,
43824,
43825,
43826,
43835,
},
["Costillas de truenos"] = {
43758,
},
["Sangraleta a la parrilla"] = {
43761,
},
["Talbuk con guindillas"] = {
43765,
},
["Mando de máquina voladora"] = {
43767,
},
["Controles de máquina voladora"] = {
43768,
},
["Cohetes"] = {
43769,
49688,
},
["Chuchería para mascotas"] = {
43771,
142205,
},
["Tapitas de Kibler"] = {
43772,
},
["Invocar talega con dinero"] = {
43774,
},
["Vuelo"] = {
43775,
47433,
48602,
49777,
50296,
50345,
52211,
54421,
54422,
55034,
57403,
59553,
60534,
61307,
61453,
106398,
133755,
140013,
152687,
161668,
161778,
162004,
162051,
168257,
189022,
193887,
193888,
224774,
226760,
286471,
286980,
298219,
313606,
315512,
315517,
315569,
333872,
344143,
355218,
359745,
360326,
369331,
369577,
382684,
382758,
382766,
398445,
441656,
441657,
441669,
441671,
441673,
441674,
1224111,
1224112,
1227888,
1243345,
1243421,
1285052,
},
["Muy feliz"] = {
43776,
},
["Channel Cast Directed (no effects)"] = {
43778,
45220,
},
["Pastel de chocolate delicioso"] = {
43779,
},
["Teletransporte a transporte del maestro"] = {
43781,
43784,
},
["Penetración de hechizos 14"] = {
43782,
},
["Engendrar guardia"] = {
43783,
},
["Teletransporte a transporte del taumaturgo"] = {
43786,
},
["Fallo de gancho"] = {
43787,
43788,
},
["Haz de agarre"] = {
43789,
364950,
364951,
364953,
364954,
},
["Sack Visual"] = {
43790,
92373,
},
["Golpe de gancho"] = {
43791,
},
["Cebo de Golpe de gancho"] = {
43792,
},
["Teletransporte a transporte del objetivo"] = {
43794,
43795,
},
["Kill Credit: Deliver Sack"] = {
43796,
43806,
},
["Teletransporte a objetivo"] = {
43797,
43798,
79383,
102818,
222356,
222956,
226068,
231020,
233097,
256734,
},
["Headless Horseman Climax - Body Leaves Combat"] = {
43805,
},
["Cuñete de la Fiesta de la Cerveza"] = {
43808,
},
["Crear cerveza de la Fiesta de la Cerveza"] = {
43809,
100967,
},
["Vermis de escarcha"] = {
43810,
},
["LK Transform"] = {
43811,
},
["Aviso"] = {
43812,
48206,
48366,
48694,
49086,
50065,
103536,
185015,
235767,
260225,
260406,
262185,
265750,
272862,
288906,
288907,
289944,
289945,
296969,
305413,
306541,
306585,
313270,
326155,
332966,
333238,
337377,
370437,
370580,
371319,
371321,
402708,
424625,
425677,
428014,
429431,
429772,
429796,
431526,
432261,
434504,
443836,
446273,
447157,
447239,
447252,
448069,
448072,
453196,
453279,
454706,
454965,
455828,
455862,
459195,
459757,
459918,
460094,
462505,
462506,
1214676,
1217699,
1217843,
1217846,
1217932,
1219120,
1238836,
1257667,
1263664,
1263702,
},
["Eliminar control del vehículo"] = {
43813,
48205,
48367,
48706,
49087,
50068,
},
["Invocar a objetivo 1"] = {
43814,
},
["Invocar a objetivo 2"] = {
43815,
},
["Talismán del flebotomista"] = {
43816,
},
["Asalto enfocado"] = {
43817,
46392,
107850,
107851,
116525,
116990,
206891,
212625,
},
["Talismán de mojo poderoso"] = {
43818,
},
["Lucidez"] = {
43819,
127380,
129041,
129044,
129045,
129050,
129051,
129052,
129053,
129054,
129069,
129070,
137247,
137288,
137323,
137326,
137331,
},
["Talismán del médico brujo"] = {
43820,
},
["Sangre de trol"] = {
43821,
},
["Talismán del defensor enfurecido"] = {
43822,
},
["Piel gruesa"] = {
43823,
71633,
71639,
142107,
282605,
320380,
},
["Agonía de Escarcha"] = {
43827,
189001,
376213,
470122,
},
["Dynamite Bundle Visual"] = {
43828,
},
["Emote State Work (Sheathed)"] = {
43831,
},
["Skorn: Skorn Guardian Aura"] = {
43832,
},
["Aumentar salud"] = {
43833,
218194,
},
["Martillo de poderío recto"] = {
43846,
},
["Cosmetic - Snow Mist Pulse Channel"] = {
43863,
},
["Blue Floating Rune Bunny: Snow Mist Pulse"] = {
43865,
},
["Blue Floating Rune Bunny: Rune Aura"] = {
43866,
},
["Blue Floating Rune Bunny: Channel"] = {
43867,
},
["Blue Floating Rune Bunny: Summon Bunny 02"] = {
43868,
},
["¡Eres un zombi!"] = {
43869,
322502,
},
["Campamento Mur'gul de la Plaga: escudo de fuerza de Fuego morado"] = {
43870,
},
["Haz apestador"] = {
43872,
},
["Carcajada del Jinete decapitado"] = {
43873,
},
["Scourge Mur'gul Camp: Force Shield Arcane Purple x3"] = {
43874,
},
["Bajar de carnero"] = {
43876,
},
["Headless Horseman Climax - OnKill Proc"] = {
43877,
},
["Mando de cristal apestador"] = {
43878,
50133,
},
["Carnero de faena presto de Ramstein"] = {
43880,
},
["Headless Horseman - Horseman Laugh"] = {
43881,
},
["Scourging Crystal Controller Dummy"] = {
43882,
},
["Carnero de carreras de alquiler"] = {
43883,
},
["Headless Horseman - Maniacal Laugh, Maniacal, Delayed 17"] = {
43884,
},
["Headless Horseman - Horseman Laugh, Maniacal"] = {
43885,
},
["Headless Horseman - Maniacal Laugh, Maniacal, Delayed 9"] = {
43886,
},
["Steel Gate Relic Drop-Off Zone Buff"] = {
43889,
},
["Flying Machine Invisibility"] = {
43890,
},
["Drop-Off Periodic"] = {
43891,
},
["Steel Gate Drop Off Check"] = {
43892,
},
["Headless Horseman - Maniacal Laugh, Maniacal, Delayed 8"] = {
43893,
},
["Headless Horseman - Horseman Laugh, Low Key"] = {
43894,
},
["Veneno de Lydell"] = {
43895,
},
["Carnero de la Fiesta de la Cerveza"] = {
43899,
50870,
},
["Carnero de la Fiesta de la Cerveza presto"] = {
43900,
},
["Headless Horseman Shade Visual"] = {
43904,
},
["Cogorza"] = {
43905,
},
["Salió rana"] = {
43906,
},
["Juerguista de la Fiesta de la Cerveza: elfo de sangre"] = {
43907,
},
["Juerguista de la Fiesta de la Cerveza: draenei"] = {
43908,
},
["Juerguista de la Fiesta de la Cerveza: enano"] = {
43909,
},
["Juerguista de la Fiesta de la Cerveza: gnomo"] = {
43910,
},
["Juerguista de la Fiesta de la Cerveza: goblin"] = {
43911,
},
["Juerguista de la Fiesta de la Cerveza: humano"] = {
43912,
},
["Juerguista de la Fiesta de la Cerveza: elfo de la noche"] = {
43913,
},
["Juerguista de la Fiesta de la Cerveza: orco"] = {
43914,
},
["Juerguista de la Fiesta de la Cerveza: tauren"] = {
43915,
},
["Juerguista de la Fiesta de la Cerveza: trol"] = {
43916,
},
["Juerguista de la Fiesta de la Cerveza: no-muerto"] = {
43917,
},
["Cosmetic - Zul'Aman - Seduction Visual"] = {
43919,
},
["Empujar a Mojo"] = {
43923,
},
["Hipogrifo de guerra Cenarion"] = {
43927,
},
["Cauterizar"] = {
43930,
60211,
86949,
87023,
99618,
105565,
105569,
106860,
106886,
106888,
106889,
108840,
109045,
147997,
160097,
174104,
175557,
175558,
175620,
175906,
179735,
284481,
374699,
423131,
1286444,
},
["Giro reducido"] = {
43935,
43936,
},
["Rezo de entereza"] = {
43939,
},
["Valle de Alterac: captura de mina"] = {
43941,
},
["Brewfest Barker Trap D"] = {
43942,
},
["Brewfest Barker Trap E"] = {
43943,
},
["You're a ...! (Effects1)"] = {
43945,
},
["¡Mordedura!"] = {
43948,
322503,
333412,
},
["¡Bandazos!"] = {
43949,
55743,
322779,
},
["¡Arcadas!"] = {
43950,
43953,
43954,
43963,
48318,
51230,
323158,
323160,
},
["Muelehuesos"] = {
43951,
43952,
},
["Bocado fresco de rascacio"] = {
43955,
},
["Root Aura"] = {
43956,
},
["¡Estás infectado!"] = {
43958,
},
["Invocar criador Amani'shi"] = {
43962,
45340,
},
["¡Eres un...!"] = {
43964,
43966,
43967,
43968,
},
["Talismán con plumas"] = {
43969,
},
["¡Infectar!"] = {
43974,
48953,
},
["Cambiar vista"] = {
43975,
43980,
},
["Cañón de arpón vrykul"] = {
43976,
43977,
44216,
44217,
},
["Steelfeather Quest Credit"] = {
43984,
},
["Arpón ígneo"] = {
43986,
43990,
44213,
44214,
49727,
49728,
49756,
},
["Crear mesa de refrigerio"] = {
43987,
120053,
120054,
120055,
120056,
167145,
309495,
309497,
309499,
309500,
309501,
459085,
1284108,
},
["Brewfest Setup Crew - Goblin"] = {
43992,
},
["Muerte por gnomo de vudú"] = {
43995,
98275,
138941,
},
["Lanza ígnea"] = {
43997,
43998,
44282,
44283,
},
["Headless Horseman - Maniacal Laugh, Maniacal, other, Delayed 17"] = {
44000,
},
["Penetración de hechizos mejorada 35"] = {
44001,
},
["Usar cañón de arpón vrykul"] = {
44002,
},
["Juerguista de la Fiesta de la Cerveza: goblin: hembra"] = {
44003,
},
["Juerguista de la Fiesta de la Cerveza: goblin: macho"] = {
44004,
},
["Propulsores"] = {
44009,
49700,
150433,
315642,
316042,
},
["Atrapaestrellas"] = {
44010,
},
["Aterrizar pelota"] = {
44013,
},
["Rebotar pelota"] = {
44014,
},
["Obtener pelota"] = {
44015,
},
["Tiene cabeza de calabaza"] = {
44016,
},
["Reacción de fuerza del Mar del Norte"] = {
44017,
},
["Disfraz de pirata"] = {
44018,
},
["Tener pelota"] = {
44021,
},
["Rastreo de lanzamiento"] = {
44022,
},
["Lanzar pase corto"] = {
44023,
},
["Pase largo"] = {
44024,
},
["Selección de objetivo de lanzamiento (visual)"] = {
44025,
},
["Eliminar selección de objetivo de criatura"] = {
44026,
},
["Lanzar pase largo"] = {
44027,
},
["Selección de objetivo de lanzamiento"] = {
44028,
},
["Vuelve al reino de los espíritus"] = {
44035,
},
["Entereza tremenda"] = {
44055,
55915,
55917,
67596,
84960,
92223,
99714,
99737,
102438,
105144,
126697,
137211,
144129,
},
["Hotfix Me 010"] = {
44056,
},
["Hotfix Me 001"] = {
44057,
},
["Hotfix Me 002"] = {
44058,
},
["Hotfix Me 003"] = {
44059,
},
["Player Farm - Tutorial Complete Criteria Fix"] = {
44060,
},
["Hotfix Me 005"] = {
44061,
},
["Hotfix Me 006"] = {
44062,
},
["Hotfix Me 007"] = {
44063,
},
["Hotfix Me 008"] = {
44064,
},
["Hotfix Me 009"] = {
44065,
},
["Relay Race - Has Portable Keg"] = {
44066,
},
["Marca de proveedor"] = {
44067,
},
["Marca de campamento"] = {
44068,
},
["Ver marca de proveedor"] = {
44069,
},
["Ver marca de campamento"] = {
44070,
},
["Teletransporte a: estancia de Zul'Aman"] = {
44080,
},
["Devolver a falla"] = {
44082,
},
["X"] = {
44084,
},
["Y"] = {
44085,
},
["Z"] = {
44086,
},
["MapID"] = {
44087,
},
["Teletransporte a: fijar Devolver a falla"] = {
44088,
},
["Efecto de portal: Forjaz"] = {
44089,
},
["Vrykul Harpoon QC"] = {
44091,
44092,
44093,
44095,
44126,
44127,
44128,
44129,
},
["Juerguista de la Fiesta de la Cerveza: enano borracho"] = {
44094,
},
["Juerguista de la Fiesta de la Cerveza: goblin borracho"] = {
44096,
},
["\"Bien alimentado\""] = {
44097,
44098,
44099,
44100,
44101,
44102,
44104,
44105,
44106,
65365,
69559,
},
["Bebida de la Fiesta de la Cerveza"] = {
44107,
44109,
44110,
44111,
44112,
44113,
44114,
44115,
44116,
65363,
69560,
69561,
419309,
},
["Invocar destino de la hermana"] = {
44108,
},
["Colocación de estandarte de la Alianza"] = {
44117,
},
["Encantar brazales: plantilla"] = {
44119,
},
["Puños de furia Arcana"] = {
44120,
},
["Drenar chakra"] = {
44121,
},
["Esencia cósmica inferior"] = {
44122,
},
["Esencia cósmica superior"] = {
44123,
},
["Dominación de la Alianza"] = {
44124,
},
["Arco"] = {
44125,
193466,
197431,
197434,
264135,
264138,
264151,
264162,
264163,
267792,
433684,
1215002,
},
["Tótem Elemental de Tierra"] = {
44130,
73903,
},
["Drenar poder"] = {
44131,
44132,
52884,
54314,
54315,
59354,
59355,
272312,
272445,
1241720,
1270267,
},
["Lanzar cohete"] = {
44137,
44138,
46187,
46188,
46567,
53305,
53306,
71590,
71591,
71786,
74311,
74430,
135240,
135536,
135537,
166494,
273417,
286298,
293998,
294011,
294012,
294013,
294014,
294069,
396182,
},
["Surf sobre arpón"] = {
44140,
},
["Flaming State"] = {
44143,
},
["Montar sobre arpón"] = {
44145,
44149,
44162,
44165,
44215,
44247,
},
["Fuego"] = {
44146,
103795,
142950,
151467,
155860,
169011,
177849,
181568,
181569,
186242,
198744,
203648,
219835,
227600,
247451,
255781,
255782,
261845,
262993,
268332,
269441,
271926,
274548,
287493,
290631,
297914,
304483,
305353,
319497,
324283,
350641,
389118,
394527,
394531,
394532,
424439,
424440,
428597,
440928,
441018,
454734,
463244,
1216265,
1226014,
1226017,
1239503,
1247683,
1256136,
1306242,
},
["Reflejo flamígero"] = {
44147,
44148,
},
["Máquina voladora turboalimentada"] = {
44151,
44157,
},
["Embelesar gigante de piedra"] = {
44152,
},
["Máquina voladora"] = {
44153,
44155,
401638,
415693,
415766,
},
["Pring Master"] = {
44156,
},
["Set Reflection ID"] = {
44160,
},
["Invocar espejo de reflejo"] = {
44161,
},
["Refrigerio"] = {
44166,
57070,
57085,
57096,
57098,
57101,
57106,
57110,
57138,
57285,
57287,
57289,
57292,
57324,
57326,
57328,
57331,
57333,
57335,
57338,
57341,
57343,
57344,
57354,
57355,
57357,
57359,
57362,
57364,
57366,
57370,
57372,
57398,
58067,
58467,
58477,
58503,
58648,
59227,
61828,
62351,
64354,
66622,
84353,
92726,
92738,
92798,
92801,
92804,
95197,
104261,
104263,
104266,
104284,
104285,
104286,
104287,
104288,
104289,
104290,
104291,
104292,
104293,
104294,
104295,
104296,
124238,
124239,
124240,
124241,
124242,
124243,
124244,
124245,
124246,
124247,
124248,
124249,
124250,
125073,
125074,
125103,
125105,
125107,
125109,
125114,
125116,
128701,
130359,
130360,
130361,
130362,
130363,
130364,
130365,
130366,
130367,
130368,
130369,
130370,
130371,
130372,
131829,
142273,
142281,
142287,
145266,
145267,
145300,
145301,
145302,
145303,
148720,
148727,
148744,
148745,
148747,
148749,
160506,
160723,
160725,
160727,
160777,
160794,
160828,
160830,
160840,
160846,
160865,
160867,
160869,
160872,
160877,
160879,
160880,
160881,
160884,
160887,
160890,
160894,
160896,
160898,
160901,
160903,
167152,
174061,
174072,
174073,
174074,
174075,
174303,
174304,
174305,
174306,
174307,
174665,
177934,
180751,
180752,
180753,
180754,
180755,
180756,
188536,
188841,
192006,
193397,
201213,
201329,
201331,
201333,
201335,
201349,
225607,
225608,
225609,
225610,
225611,
225613,
225614,
225615,
225616,
225617,
225619,
230058,
232419,
232493,
232494,
257409,
257411,
257414,
257417,
257419,
257421,
257423,
257425,
272818,
286124,
288073,
288076,
294361,
296197,
296200,
296201,
296453,
297042,
297043,
297044,
297045,
297050,
299529,
299932,
299933,
302119,
308431,
308435,
308475,
308489,
308505,
308507,
308510,
308515,
308521,
308526,
382218,
382221,
382222,
382223,
382224,
382225,
382226,
382227,
382228,
382229,
382237,
382239,
382240,
382241,
382242,
382243,
382250,
382252,
382312,
382421,
382422,
383202,
398453,
403012,
426000,
427522,
428639,
428654,
428657,
454087,
454093,
454095,
454149,
454495,
455318,
455368,
456405,
456409,
456968,
457136,
457282,
457286,
457287,
457288,
457289,
457290,
457291,
457292,
457293,
457294,
457295,
457296,
457297,
457298,
457299,
457300,
457303,
461815,
467270,
473166,
1217216,
1219187,
1227060,
1232068,
1232070,
1232246,
1232249,
1232250,
1232251,
1232252,
1232253,
1232256,
1232257,
1232481,
1232483,
1232484,
1232485,
1232486,
1232487,
1232488,
1232489,
1232901,
1232902,
1232903,
1232905,
1232906,
1232907,
1232908,
1232909,
1232910,
1232913,
1232914,
1232915,
1232916,
1232917,
1232919,
1232920,
1232921,
1232925,
1232926,
1232927,
1232928,
1259662,
1269305,
1280485,
1283374,
1305158,
},
["Ride Harpoon Visual"] = {
44167,
},
["Marca de arpón"] = {
44179,
},
["¡Toma calabaza!"] = {
44185,
44212,
},
["Gossip NPC Appearance - All, Brewfest"] = {
44186,
},
["Salva de arpón"] = {
44187,
},
["Lanzamiento de arpón"] = {
44188,
296770,
},
["Plantilla de beneficio de vacaciones"] = {
44193,
},
["Retirada de máquina topo"] = {
44204,
},
["Efecto de Retirada de máquina topo"] = {
44210,
},
["Gravedad cero: teletransporte al centro"] = {
44218,
},
["Gjalerbron Prisoner Soul Relay"] = {
44229,
},
["Invocar gran calabaza iluminada"] = {
44231,
},
["Eliminar vuelo"] = {
44232,
},
["Realimentación de poder"] = {
44233,
47109,
},
["Headless Horseman Climax - Head Visual (other)"] = {
44241,
},
["Loot Large Jack-o'-Lantern"] = {
44242,
},
["Has Large Jack-o'-Lantern LOOT"] = {
44245,
},
["Has LOOTED Large Jack-o'-Lantern"] = {
44246,
},
["Rope Swing Primer"] = {
44248,
},
["Balancear cuerda"] = {
44249,
169310,
},
["Tubo de respiración"] = {
44250,
44258,
44270,
50002,
50003,
},
["Gravity Lapse Beam Visual Periodic"] = {
44251,
},
["Buoy"] = {
44253,
},
["Headless Horseman - Summon Large Jack-o'-Lantern, Missile"] = {
44255,
},
["Diving Helm Ping"] = {
44259,
44260,
},
["Sleeping Giants: Awakening Rod Effect"] = {
44261,
},
["Brewfest - Create Ram Racing Crop"] = {
44262,
44371,
},
["Esfera Arcana Pasivo"] = {
44263,
105216,
},
["Esfera Arcana"] = {
44264,
90698,
170352,
170354,
170355,
},
["Invocar Esfera Arcana"] = {
44265,
90700,
105240,
},
["Oveja muy explosiva"] = {
44276,
44279,
},
["Taxi a la Liga de Expedicionarios"] = {
44280,
},
["Cuerda"] = {
44284,
69701,
69702,
72687,
167927,
167928,
171135,
171935,
208176,
247028,
248882,
250704,
252051,
255794,
259499,
272766,
278172,
285021,
285029,
285031,
301627,
301633,
421490,
421492,
464516,
1233231,
1256548,
1256572,
},
["Raíces enredadoras mejoradas"] = {
44293,
},
["Choques mejorados"] = {
44295,
},
["Alarido psíquico mejorado"] = {
44297,
196699,
},
["Palabra de las Sombras: muerte mejorada"] = {
44298,
},
["Tótem derribador mejorado"] = {
44299,
},
["Golpe de cruzado mejorado"] = {
44300,
383254,
},
["Reduced Blink GCD"] = {
44301,
},
["Reduced Spam Nuke Cast Time"] = {
44302,
},
["Trineo de perros"] = {
44303,
},
["Cebo de cuerda de trineo para perros"] = {
44304,
},
["¡Eres un...! (efectos2)"] = {
44305,
},
["Invocando a huargo de trineo"] = {
44306,
},
["Sensiblería"] = {
44307,
},
["Cuerda de trineo de perros"] = {
44308,
},
["Controlar trineo de perros"] = {
44309,
},
["Quest - LAB - Generic Short Range Flavor Ping"] = {
44310,
},
["Head of the Horseman Invisible"] = {
44312,
},
["Mordedura devastadora"] = {
44313,
396613,
},
["Deflagración vil"] = {
44314,
130900,
158260,
174422,
174729,
179623,
179662,
180432,
181131,
181132,
181134,
181871,
182290,
183868,
186820,
189075,
191101,
192342,
193545,
195884,
197222,
200582,
200600,
215848,
215849,
217522,
217523,
217524,
217525,
217802,
226018,
226491,
229056,
229330,
230484,
230487,
233542,
236566,
237742,
238489,
238490,
239580,
240120,
240381,
241295,
241688,
241689,
241690,
241691,
248624,
248626,
249887,
250268,
250899,
254147,
386609,
389277,
1216572,
1289665,
},
["Vas a llamar a Juan"] = {
44315,
},
["Draco abisal despiadado"] = {
44317,
44744,
},
["Ira de maná"] = {
44320,
44321,
204337,
},
["Invocar energía pura"] = {
44322,
46154,
46159,
},
["Caza de halcón"] = {
44323,
44325,
44327,
44407,
44408,
44412,
44419,
44420,
50019,
},
["Salto"] = {
44324,
47018,
71809,
71811,
72431,
81973,
81976,
81982,
82929,
86215,
86859,
101083,
101517,
101527,
101528,
102337,
107214,
109070,
116572,
143448,
143942,
143950,
143952,
148845,
148878,
148879,
148880,
148882,
148887,
149418,
149419,
154052,
164103,
168479,
178262,
271614,
271629,
275458,
286010,
286057,
286058,
294448,
295952,
306313,
308118,
319597,
319598,
320671,
321049,
321113,
323521,
327390,
327577,
327731,
327732,
328591,
330398,
333835,
337445,
338022,
339420,
339963,
343932,
344415,
346160,
399701,
399702,
406259,
417557,
419202,
427933,
427934,
427945,
427975,
427976,
429281,
429282,
468792,
472675,
472676,
472677,
472678,
1220716,
1227686,
1247082,
1247130,
1256899,
1256900,
1256901,
1256914,
1257818,
1257819,
1257820,
1257821,
1258158,
1258169,
1258170,
1258171,
1258172,
},
["Energía pura Pasivo"] = {
44326,
},
["Realimentación de energía"] = {
44328,
44335,
44339,
},
["Fel Crystal Dummy"] = {
44329,
},
["Asiento de Excelsior"] = {
44330,
},
["Rocas sueltas"] = {
44331,
},
["Juerguista de la Fiesta de la Cerveza: enano macho"] = {
44337,
},
["Juerguista de la Fiesta de la Cerveza: enano hembra"] = {
44338,
},
["Estado Arcano"] = {
44347,
},
["Random Rush Periodic"] = {
44350,
},
["Kyle Radue Taxi"] = {
44351,
},
["Fel Crystal Visual"] = {
44355,
},
["Bajar de carnero: misión"] = {
44358,
},
["Carcaj de mil plumas"] = {
44359,
},
["Aura de fusta para carreras"] = {
44360,
},
["¡Enfréntate a mí!"] = {
44361,
},
["Face StringID - Facing Bunny"] = {
44362,
225923,
},
["Alimentar a falcón de roca"] = {
44363,
},
["Cebo de falcón de roca"] = {
44364,
},
["Howling Fjord - Quest - Predator Dummy - LAB"] = {
44365,
},
["Howling Fjord - Quest - Predator Dummy Periodic"] = {
44366,
},
["Predator Pursuit Dummy"] = {
44367,
},
["Brewfest - Daily - Relay Race Accept - QUEST - DND"] = {
44368,
},
["Paquidermo rosa tamaño pinta"] = {
44369,
},
["Llamada de elekk rosa"] = {
44370,
},
["Brewfest Setup Crew - Dwarf"] = {
44372,
},
["Fel Crystal Cosmetic"] = {
44374,
},
["Influencia de vástago"] = {
44375,
},
["Soltar bengala"] = {
44381,
},
["Disparo de cañón de Fuego"] = {
44382,
},
["Aura de aviso de gigante de tormenta"] = {
44385,
},
["Sonido de aviso de gigante de tormenta"] = {
44386,
},
["Emboscada Desuelladragones"] = {
44387,
},
["Robot de reparación de campo 110G"] = {
44389,
44391,
},
["Explosión de disparo de fuego"] = {
44392,
},
["Infusión de energía"] = {
44406,
467068,
467098,
},
["Jinete decapitado – Barrica de agua recién despojada"] = {
44410,
},
["Haz de cubo"] = {
44411,
},
["Desmayo"] = {
44415,
46025,
86673,
86788,
86825,
91202,
109672,
118261,
134112,
213535,
214644,
214646,
214647,
219694,
251597,
251598,
251600,
286481,
287706,
319678,
319679,
370638,
370641,
400224,
400225,
410812,
410813,
},
["Hurgar"] = {
44422,
440549,
1239352,
1239394,
},
["Remontar"] = {
44423,
50024,
50325,
54170,
56712,
98027,
99321,
100957,
266954,
267153,
283677,
342977,
344995,
367961,
369536,
373646,
381322,
381437,
381553,
393513,
430747,
430833,
441313,
1259709,
},
["Escapar"] = {
44424,
279332,
320359,
373985,
397704,
399304,
400134,
423809,
428451,
428454,
428458,
432012,
1218691,
1248184,
1254830,
},
["Tromba Arcana"] = {
44425,
50273,
50804,
56397,
58456,
59248,
59381,
63934,
64599,
64607,
65799,
74374,
76589,
81013,
87845,
90550,
91622,
93661,
105328,
106723,
133123,
140539,
145437,
146761,
159338,
159339,
163151,
166604,
166617,
170365,
178023,
178024,
178025,
178026,
180739,
183108,
189358,
194548,
199751,
203767,
209106,
210478,
215999,
216901,
216903,
216904,
216906,
224564,
226731,
227662,
228700,
232673,
241128,
241241,
263163,
263578,
270542,
272449,
279546,
289984,
289985,
289986,
289987,
289998,
290000,
290001,
290007,
291318,
295676,
304049,
321529,
337437,
377324,
377325,
377326,
387300,
419165,
450499,
450500,
472785,
473222,
473223,
473226,
473230,
1239671,
1250934,
1250935,
1250936,
1250952,
1284060,
1284061,
1284062,
1284063,
},
["¡Explosión zombi!"] = {
44426,
56528,
322781,
},
["Lunar Festival Cluster Credit Marker"] = {
44429,
},
["Lunar Festival Rocket Credit Marker"] = {
44430,
},
["Estado terrestre de cubo"] = {
44432,
},
["Fregonas y cubos"] = {
44433,
},
["Deflagración de cubo"] = {
44434,
},
["Jabón: pirata del Mar del Norte borracho lanza botella"] = {
44435,
},
["Huevo recogido"] = {
44437,
},
["Sopa de colmipala"] = {
44438,
},
["Pyroblast Clearcasting Driver"] = {
44448,
},
["Peces de arrecife ricos"] = {
44454,
},
["The Way to His Heart...: Character Script Effect Reverse Cast"] = {
44455,
},
["The Way to His Heart...: Summon Attracted Reef Bull"] = {
44456,
},
["Hozzer se alimenta"] = {
44458,
},
["Amor verdadero"] = {
44460,
228233,
},
["The Way to His Heart...: Cast Quest Complete on Master"] = {
44462,
},
["The Way to His Heart...: Quest Complete"] = {
44463,
},
["Ensamblaje Runaférrea"] = {
44464,
44465,
44553,
44554,
44564,
44565,
44602,
44603,
44685,
49984,
49985,
49986,
49988,
49989,
49990,
49991,
49992,
},
["Summon Nether Energy Cube (Ground)"] = {
44466,
},
["Poción de recuperación de buceador"] = {
44467,
},
["Impacto en el suelo de Nube de polvo"] = {
44468,
283149,
427193,
},
["Reina Inquinoda: haz de alma"] = {
44473,
},
["Campo de atenuación de magia"] = {
44475,
456680,
},
["Lanzamiento de guja"] = {
44478,
46028,
49481,
66456,
67034,
77743,
214162,
225945,
255423,
272037,
272038,
279721,
279722,
280460,
282853,
282854,
420746,
1215168,
1295035,
1295048,
1295060,
1309913,
},
["Sello de cólera"] = {
44480,
44481,
45095,
45096,
46030,
46031,
386901,
386905,
386911,
},
["Sentencia de cólera"] = {
44482,
45337,
46033,
},
["Salud poderosa"] = {
44492,
},
["Salto con cohete"] = {
44498,
44608,
44626,
44687,
48030,
69070,
142512,
143312,
177632,
177633,
185366,
257764,
326799,
326804,
408034,
465996,
1216202,
1221050,
},
["Iron Rune Construct Credit 01"] = {
44499,
},
["Holiday - Brewfest - Daily - Relay Race - Create Tickets - DND"] = {
44501,
},
["Iron Rune Construct Flight Visual"] = {
44502,
},
["Bola de Fuego desdichada"] = {
44503,
},
["Descarga de Escarcha desdichada"] = {
44504,
},
["Beber infusión vil"] = {
44505,
},
["Recolector"] = {
44506,
44507,
},
["Versatilidad excepcional"] = {
44510,
74231,
74237,
},
["Escuela de hechizos"] = {
44511,
},
["Crear lingotes de Hierro Negro"] = {
44512,
},
["Asalto superior"] = {
44513,
44575,
60763,
},
["Invocar diablillo Filosol"] = {
44517,
48320,
},
["Armadura vil"] = {
44520,
44977,
79954,
104938,
165735,
386124,
387846,
387847,
418611,
1257302,
},
["Preparación"] = {
44521,
152271,
311891,
361996,
1227656,
1277933,
},
["Rompehielo"] = {
44524,
44525,
},
["Hate Monster (Spar) (30 sec)"] = {
44526,
},
["Entereza superior"] = {
44528,
},
["Puñalada desdichada"] = {
44533,
},
["Golpe desdichado"] = {
44534,
},
["Relámpagos viles"] = {
44536,
44537,
46048,
46049,
46478,
46479,
46480,
66528,
67888,
102361,
180262,
181266,
183271,
183272,
183273,
184436,
184439,
185127,
193738,
193739,
193740,
218338,
218940,
229121,
229122,
229359,
229360,
231526,
239953,
243233,
247439,
247442,
248700,
248769,
},
["Alcohol Hierro Negro"] = {
44540,
},
["Poached"] = {
44541,
},
["Descenso en picado de águila"] = {
44542,
44732,
97315,
},
["Dedos de Escarcha"] = {
44544,
112965,
126084,
},
["Abrazo letal"] = {
44547,
},
["Recopilar datos"] = {
44550,
44610,
},
["Collect Data Credit"] = {
44551,
44611,
},
["Intelecto excepcional"] = {
44555,
},
["Engaño"] = {
44562,
44609,
166878,
202755,
202757,
},
["Bluff Quest Credit"] = {
44563,
44569,
},
["Fel Energy Cosmetic"] = {
44574,
},
["Resguardo de vida"] = {
44576,
44578,
},
["Poder menor"] = {
44582,
},
["Vitalidad superior"] = {
44584,
},
["Armadura excepcional"] = {
44588,
},
["Esquivar excelente"] = {
44591,
74229,
},
["Poder con hechizos excepcional"] = {
44592,
44629,
},
["Finiquiplaga"] = {
44595,
1226491,
1239184,
1239197,
1239201,
1239205,
1259089,
},
["Inyectar veneno"] = {
44599,
46046,
237254,
},
["Veneno inyectado"] = {
44600,
46047,
},
["Brewfest - Relay Race - Intro - Assign Kill Credit"] = {
44601,
},
["Encantamiento de celeridad con hechizos"] = {
44604,
},
["Celeridad con hechizos"] = {
44605,
},
["Detonación superior"] = {
44612,
},
["Caminante del hielo"] = {
44615,
60623,
},
["Control de vuelo"] = {
44617,
44618,
44619,
44620,
44641,
44642,
},
["Matagigantes"] = {
44621,
},
["Superestadísticas"] = {
44623,
},
["Super estadísticas"] = {
44624,
114524,
},
["Armero"] = {
44625,
},
["+4 Todas las estadísticas"] = {
44627,
},
["Salvajismo superior"] = {
44630,
},
["Agilidad excepcional"] = {
44633,
},
["Poder con hechizos superior"] = {
44635,
62948,
},
["Reputación e idioma"] = {
44643,
},
["Aura Runaférrea"] = {
44652,
44653,
},
["Elekk Dispersion Ray - Kill Credit"] = {
44654,
},
["Reno volador"] = {
44655,
44824,
44825,
44827,
},
["Investigación de enano férreo"] = {
44656,
},
["Destruir todos los espíritus"] = {
44659,
},
["KalecgosTransform into Kalec"] = {
44670,
},
["Camera Shake (No Sound)"] = {
44681,
136286,
136289,
},
["Delicate Sound of Thunder Credit"] = {
44682,
},
["Despegar"] = {
44686,
61516,
98737,
139021,
139022,
169803,
282205,
287441,
301177,
1227919,
},
["Fallo del sistema"] = {
44688,
44741,
88853,
},
["Relay Race Accept Hidden Debuff - DND"] = {
44689,
},
["Cebo de Sobrecarga eléctrica"] = {
44735,
},
["Efecto de Salto con cohete"] = {
44737,
},
["Headless Horseman Shade Duration (DND)"] = {
44738,
},
["Coloca estandarte de Kael"] = {
44740,
},
["Hallow's End Candy, Female (DND)"] = {
44742,
},
["Hallow's End Candy, Male (DND)"] = {
44743,
},
["Tractor de cristal"] = {
44749,
},
["Transform Visual (Large)"] = {
44750,
},
["Dragon Skull Test"] = {
44754,
},
["Copos de nieve"] = {
44755,
},
["Camera Shake - Med"] = {
44762,
150209,
},
["Refuerzos de guantes"] = {
44769,
44770,
},
["Vertex Color Yellow"] = {
44772,
},
["Vertex Dark Red"] = {
44773,
},
["Vertex Color Brown"] = {
44774,
},
["Invocar superprotodraco"] = {
44775,
},
["Relámpago de muerte"] = {
44776,
},
["Silencioso pero mortal"] = {
44777,
},
["Prisión de Isuldof"] = {
44778,
},
["Aura de Korf"] = {
44784,
},
["Fengir's Aura"] = {
44785,
},
["Rodin's Aura"] = {
44786,
},
["Rodin's Lightning Bolt (Head)"] = {
44787,
},
["Rodin's Lightning Bolt (Chest)"] = {
44788,
},
["Rodin's Lightning Bolt (L. Hand)"] = {
44789,
},
["Rodin's Lightning Bolt (Base)"] = {
44790,
},
["Rodin's Lightning Bolt (R. Hand)"] = {
44791,
},
["Llamada de los Kvaldir"] = {
44792,
},
["Diamante de fuego celeste caótico"] = {
44794,
},
["+3% de efecto crítico"] = {
44797,
},
["Lanzar pelota"] = {
44798,
188393,
191266,
191274,
191278,
191317,
191429,
191430,
253418,
266135,
279690,
279691,
279693,
366940,
366950,
366951,
366953,
376310,
388323,
396322,
408121,
465265,
465274,
465277,
465301,
465306,
465308,
473390,
1276702,
1277120,
1277128,
},
["Demonic Visual"] = {
44800,
},
["Invisibilidad espectral"] = {
44801,
},
["General Trigger 7 Cone"] = {
44804,
},
["Ira enloquecida"] = {
44806,
44807,
},
["Haz de cristal verde"] = {
44808,
},
["Reino espectral"] = {
44811,
44845,
44852,
46021,
},
["Consumir carnero"] = {
44812,
},
["Comiendo"] = {
44813,
87351,
161715,
215357,
217242,
255474,
255477,
255481,
255778,
255779,
255859,
256394,
263160,
263834,
265362,
267585,
267840,
269655,
270678,
272045,
274636,
274639,
295751,
311325,
315112,
333793,
344208,
405450,
411802,
411803,
416237,
420255,
427853,
427856,
444653,
455289,
1309724,
},
["El corazón congelado de Isuldof"] = {
44814,
},
["Lanzar bala"] = {
44817,
},
["Atrapar bala"] = {
44818,
},
["Hate Monster (Spar Buddy) (>30% Health)"] = {
44819,
},
["Hate Monster (Spar) (<30%)"] = {
44820,
},
["Rebotar pelota en el jugador"] = {
44821,
},
["Furia de la Tormenta"] = {
44826,
55461,
55462,
56277,
76232,
88132,
95723,
204450,
255740,
},
["Autocrecimiento"] = {
44834,
62559,
77354,
139217,
179049,
},
["Interrumpir Amputar"] = {
44835,
},
["Tumbling"] = {
44848,
},
["Snowball Snag"] = {
44849,
},
["Autocrecimiento+Acelerón"] = {
44850,
69020,
},
["Crecimiento apresurado"] = {
44851,
},
["Fuera de fase"] = {
44855,
},
["Dispositivo de fase de Bash'ir"] = {
44856,
},
["Snowball Spray"] = {
44857,
},
["Canal de sangrevil"] = {
44864,
46319,
},
["Explosión espectral"] = {
44866,
44869,
46648,
246442,
},
["Extenuación espectral"] = {
44867,
},
["Haz de maestro de portal de arúspices"] = {
44868,
},
["Efecto de portal: Isla Fuente del Sol"] = {
44870,
},
["Célula de maná de Isla Fuente del Sol al haz de portal"] = {
44871,
},
["Círculo de llamas"] = {
44873,
44874,
46842,
74796,
},
["Completar captura de raptor"] = {
44875,
},
["Force Cast - Portal Effect: Sunwell Isle"] = {
44876,
},
["Maestro de centella viva"] = {
44877,
},
["Centella viva"] = {
44879,
},
["Living Flare Cosmetic"] = {
44880,
},
["Embelesar devastador"] = {
44881,
},
["Estado del encantamiento de devastador Rajaespina"] = {
44882,
},
["Encapsular"] = {
44883,
45063,
45661,
45662,
45665,
},
["Summon Felblaze Pre-visual"] = {
44885,
46350,
},
["Bastón de la Furia de la Tormenta"] = {
44886,
},
["Lluvia"] = {
44933,
},
["Sunwell Portal Quests Flag"] = {
44934,
},
["Exponer raíz de Rajaespina"] = {
44935,
},
["Quest - Fel Siphon Dummy"] = {
44936,
},
["Succión vil"] = {
44937,
133588,
212673,
217104,
220144,
240952,
1289901,
},
["Asalto con rocas"] = {
44938,
44946,
44965,
44966,
58858,
},
["Asalto con cañones"] = {
44939,
45008,
52541,
},
["[DNT] Lovely Fireworks"] = {
44940,
},
["Invocar raíz de Rajaespina"] = {
44941,
},
["Dejar bandera pirata"] = {
44942,
},
["Quest - Living Flare - Unstable"] = {
44943,
},
["Erupción vil"] = {
44944,
197579,
211881,
218621,
223800,
223801,
225084,
225238,
225256,
225258,
225266,
225267,
228896,
228903,
228904,
228905,
230120,
230123,
234346,
238492,
240361,
240494,
241555,
250903,
250906,
251748,
251749,
251750,
314340,
330592,
330608,
330614,
1218093,
1294766,
},
["Figura desapareciendo"] = {
44945,
},
["Quest - Living Flare - Credit"] = {
44947,
},
["Quest - Living Flare Detonator"] = {
44948,
},
["Torbellino de mano izquierda"] = {
44949,
199851,
347362,
385234,
},
["Ropa de invierno verde"] = {
44950,
},
["Botas de invierno"] = {
44953,
},
["Ropa de invierno roja"] = {
44958,
},
["Haz ligador de almas"] = {
44963,
},
["Lanzar asalto con roca"] = {
44967,
},
["Quest - Sunwell Daily - Crystal Ward Credit"] = {
44969,
},
["Refuerzo para armadura de pellejo nudoso grueso"] = {
44970,
},
["Celeridad con arco legendaria"] = {
44972,
},
["Activar resguardo de cristal"] = {
44981,
},
["Capacitador roto"] = {
44986,
},
["Descarga de capacitador"] = {
44993,
52494,
136668,
295168,
295169,
295170,
295182,
295183,
295225,
295226,
295228,
295229,
295396,
295397,
295398,
295399,
299102,
300606,
314684,
1215417,
},
["Autoreparación"] = {
44994,
64383,
},
["Transformar avizor"] = {
44997,
},
["Autolesión"] = {
44998,
},
["Invocar avizor transformado"] = {
44999,
},
["Efecto de Reparar"] = {
45000,
},
["Marcar avizor transformado"] = {
45005,
},
["Converted Sentry Credit"] = {
45009,
},
["Explosión de resguardo"] = {
45012,
45076,
},
["Gran asalto con pistolas"] = {
45013,
},
["Sobrecarga de capacitador"] = {
45014,
},
["Bebida de vacaciones"] = {
45019,
45020,
},
["Sidra de manzana caliente"] = {
45022,
},
["Consunción vil"] = {
45023,
222958,
223056,
223064,
},
["Golpe corruptor"] = {
45029,
},
["Empalar emisario"] = {
45030,
},
["Maldición de agonía ilimitada"] = {
45032,
45034,
45050,
45083,
45084,
45085,
},
["Transformación abisal"] = {
45033,
},
["Crear copos de nieve"] = {
45036,
},
["Teletransportador de la Legión"] = {
45038,
418557,
},
["Trance de batalla"] = {
45040,
148561,
213857,
213858,
280748,
342139,
1262232,
1262233,
1279777,
},
["Perspicacia en combate"] = {
45041,
74002,
},
["Círculo de poder"] = {
45042,
45043,
161333,
161547,
},
["Poder ilimitado"] = {
45044,
260895,
272737,
454391,
454394,
},
["Cebo de asalto con cañón grande"] = {
45045,
},
["Llamas de la fatalidad"] = {
45046,
},
["Poción de alquimista loco"] = {
45051,
45061,
},
["Desdén"] = {
45053,
45354,
332585,
355236,
355238,
355240,
1232507,
},
["Aumentar dolor"] = {
45054,
},
["HolidayRobot Faction Override"] = {
45056,
},
["Maniobras evasivas"] = {
45057,
45058,
50240,
74160,
373549,
377067,
457533,
1251526,
},
["Vasija de los naaru"] = {
45059,
45064,
},
["Felblaze Visual"] = {
45068,
},
["Invocar llamarada vil"] = {
45069,
},
["Botín de Sorlof"] = {
45070,
},
["Quest - Sunwell Daily - Dead Scar Bombing Run"] = {
45071,
},
["Cargas Arcanas"] = {
45072,
},
["Esporiélago diminuto"] = {
45082,
},
["Exalted Shattered Sun Offensive Aura Effect"] = {
45086,
},
["Exalted Shattered Sun Offensive Aura"] = {
45087,
},
["Emissary of Hate Credit"] = {
45088,
},
["Emissary of Despair Credit"] = {
45089,
},
["Emissary of Dread Credit"] = {
45090,
},
["Faction, Spar"] = {
45091,
},
["Sombrilla romántica"] = {
45093,
},
["Picnic romántico"] = {
45094,
45102,
45123,
},
["Cartera de peletero"] = {
45100,
},
["Flecha llameante"] = {
45101,
54381,
54897,
55417,
74944,
82708,
99058,
111700,
111717,
111761,
120512,
120524,
126304,
128913,
135650,
167230,
167699,
177641,
177642,
177644,
224682,
224683,
224684,
254374,
254734,
1225864,
1225865,
1226280,
1226281,
1226621,
},
["Holiday - Love is in the Air - Romantic Picnic Meal Periodic"] = {
45103,
},
["Justa"] = {
45105,
},
["Showdown: Goc Kill Credit"] = {
45106,
},
["Orbe de control múrloc"] = {
45109,
},
["Esclavo Branquia Verde liberado"] = {
45110,
},
["Quest - Sunwell Daily - Ship Bombing Run"] = {
45113,
},
["Holiday - Love is in the Air - Romantic Picnic Meal Particle"] = {
45114,
},
["Quest - Sunwell Daily - Ship Bombing Run Bomb"] = {
45115,
},
["Bolsa de muchos pellejos"] = {
45117,
},
["Holiday - Love is in the Air - Romantic Picnic Near Basket Check"] = {
45119,
},
["Holiday - Love is in the Air - Romantic Picnic Meal Eat Visual"] = {
45120,
},
["Holiday - Love is in the Air - Romantic Picnic Drink Visual"] = {
45121,
},
["Buscando el amor"] = {
45124,
61738,
},
["Gallina cohete"] = {
45125,
45202,
45252,
45255,
},
["Cometa de dragón"] = {
45127,
266210,
},
["Lanzar zepelín de papel"] = {
45129,
65349,
65351,
65357,
281169,
},
["Impacto de lanzar aviónd e papel, zepelín"] = {
45130,
65350,
},
["Crear avión de papel, zepelín"] = {
45131,
},
["Lanzar girocóptero de papel"] = {
45133,
},
["Impacto de lanzar avión de papel, girocóptero"] = {
45134,
},
["Crear avión de papel, girocóptero"] = {
45135,
},
["Crear avión de papel"] = {
45136,
},
["Limpiar armamento de Ata'mal"] = {
45149,
},
["Tajo meteórico"] = {
45150,
88942,
217949,
233484,
},
["[DNT] Firework"] = {
45152,
},
["Lanzar fuegos artificiales"] = {
45153,
104856,
107781,
107782,
107790,
111312,
130734,
280277,
280278,
336211,
469308,
},
["Quest - Lose All Hit"] = {
45173,
},
["Cerdo de oro"] = {
45174,
},
["Cerdo de plata"] = {
45175,
},
["Muerte burlada"] = {
45181,
},
["Burlando a la muerte"] = {
45182,
},
["Ataque Hojalba"] = {
45187,
45188,
45189,
},
["Campo de muestra de línea Ley"] = {
45191,
},
["Hilo de cometa"] = {
45192,
149049,
},
["Invocar dracohalcón"] = {
45193,
270965,
270967,
270968,
},
["Kite - Lightning Strike Kite Aura"] = {
45197,
},
["¡Clóname!"] = {
45204,
126240,
188600,
282453,
321748,
352402,
434650,
1223732,
},
["Copiar arma de mano izquierda"] = {
45205,
45206,
149319,
216225,
},
["Upper Deck - Kite - Lightning Periodic Aura"] = {
45207,
},
["Summon Lightning Bunny"] = {
45208,
},
[".Kite - Lightning Strike Player"] = {
45209,
},
["Trigger 000 (If Summoned Only)"] = {
45211,
},
["Nube de muerte de Brutallus"] = {
45212,
},
["Lightning Stormcloud Visual"] = {
45213,
},
["Destrozar el sol"] = {
45215,
},
["Ritual de poder"] = {
45217,
45218,
},
["Haz de puerta"] = {
45221,
},
["Zul'Aman Object Visual"] = {
45222,
},
["Golpear el gong"] = {
45225,
45226,
},
["Lluvia de meteoritos abisal"] = {
45227,
},
["Pirogénica"] = {
45230,
76158,
76159,
216259,
218637,
248757,
387095,
387096,
},
["Voluntad centrada"] = {
45242,
45243,
426401,
},
["Hojas de las Sombras"] = {
45248,
121471,
245281,
245290,
246329,
246374,
253263,
253264,
253265,
255819,
255846,
255847,
255856,
255857,
255870,
255880,
255881,
255882,
255883,
255884,
255903,
255904,
255905,
255906,
255907,
257702,
258932,
273547,
279043,
1242678,
1242681,
1280918,
},
["Kite -Sky Lightning Strike Kite Aura"] = {
45251,
},
["Summon Sky Lightning Bunny"] = {
45253,
},
["Arremetida desconcertante"] = {
45256,
216246,
216247,
216270,
218262,
},
["Karazhan - Chess - Kill Chest Bunny"] = {
45259,
},
["Karazhan - Chess - Force Player to Kill Bunny"] = {
45260,
},
["Shadow Image Visual"] = {
45263,
},
["Cleaver Bmrglbrm's Whale Dissection"] = {
45264,
},
["Static Disruption Visual"] = {
45265,
61914,
},
["Robot cohete"] = {
45266,
407464,
},
["Enfoque de robot cohete"] = {
45267,
407465,
},
["Caracola del Rey vacía"] = {
45274,
},
["Tiene antorcha llameante"] = {
45275,
},
["Antorcha aterriza"] = {
45277,
},
["Traje de muda del rey Mrgl-Mrgl"] = {
45278,
},
["Winterfin Tadpole Cage Opened - Player Cast"] = {
45279,
},
["Dar antorcha (sin misil)"] = {
45280,
},
["Sobrecarga de Descarga de relámpagos"] = {
45284,
214816,
290405,
290406,
429711,
},
["Sobrecarga de Cadena de relámpagos"] = {
45297,
218558,
290415,
290417,
429654,
},
["Borean Tundra - Valiance Keep Flavor - Queue Global Ping"] = {
45307,
},
["Anclar aquí"] = {
45313,
178822,
1217871,
},
["Antorcha: crear antorcha"] = {
45314,
},
["Surrender... Not!: Cancel Disguise Aura"] = {
45316,
},
["10% pérdida de durabilidad"] = {
45317,
},
["Niebla de los kualdir"] = {
45319,
},
["¡Te has vuelto a infectar!"] = {
45320,
},
["Devolver artefacto vrykul"] = {
45323,
},
["Imbuir con entendimiento"] = {
45324,
},
["Inmovilización"] = {
45334,
},
["Armadura pesada de tonque"] = {
45335,
},
["Sobrecarga eléctrica"] = {
45336,
52341,
52492,
59038,
78999,
391967,
394890,
395273,
395278,
},
["Inciter Trigger Threat Trigger"] = {
45339,
},
["Aura de Llama oscura"] = {
45343,
47300,
},
["Winterfin Tadpole Cage Opened - Cage Cast"] = {
45344,
},
["Llama oscura"] = {
45345,
},
["Tocado por la oscuridad"] = {
45347,
},
["Tocado por las llamas"] = {
45348,
46080,
199197,
244054,
453699,
},
["Quest - Sunwell Daily - Ship Bombing Run Return"] = {
45353,
},
["Item - T7 Melee Trinket Base"] = {
45355,
},
["Inscripción"] = {
45357,
45358,
45359,
45360,
45361,
45363,
86008,
90441,
110417,
113011,
158748,
195115,
264494,
264495,
},
["Escupir fuego"] = {
45369,
128443,
242580,
242581,
373272,
375698,
376399,
390984,
392279,
397625,
397626,
397627,
397628,
397629,
397630,
410843,
410865,
410867,
410869,
},
["Transformación de lady Liadrin"] = {
45372,
},
["Baya de sangre"] = {
45373,
45374,
},
["Aprendiz escriba"] = {
45375,
},
["Oficial escriba"] = {
45376,
},
["Experto escriba"] = {
45377,
},
["Artesano escriba"] = {
45378,
},
["Maestro escriba"] = {
45379,
},
["Gran maestro escriba"] = {
45380,
},
["Pluma de plata"] = {
45381,
},
["Pergamino de aguante"] = {
45382,
},
["Respirar fuego del Festival"] = {
45385,
},
["Demonic Vapor Spawn Trigger"] = {
45388,
},
["Demonic Vapor Beam Visual"] = {
45389,
},
["Ribbon Pole Dancer Check Aura"] = {
45390,
},
["Invocar vapor demoníaco"] = {
45391,
45392,
45410,
},
["Revestimiento de armas bendito"] = {
45395,
},
["Revestimiento de armas recto"] = {
45397,
},
["Demonic Vapor Trail Periodic"] = {
45399,
},
["Invocar muerto llameante"] = {
45400,
},
["Rectitud"] = {
45401,
},
["Vapor demoníaco"] = {
45402,
46931,
},
["Bienaventuranza"] = {
45403,
},
["Despachurrar con el pie"] = {
45404,
},
["Ribbon Pole Dancer Check"] = {
45405,
},
["Holiday - Midsummer, Ribbon Pole Periodic Visual"] = {
45406,
},
["Reveler - Applause/Cheer"] = {
45407,
},
["Reveler Response - Applause/Cheer"] = {
45409,
},
["Vapor demoníaco periódico"] = {
45411,
},
["Calcular lecturas sísmicas"] = {
45414,
},
["Muerto llameante Pasivo"] = {
45415,
},
["Pies de llamas"] = {
45416,
},
["Ducha de flores de verano"] = {
45417,
},
["Danza del Fuego"] = {
45418,
66212,
},
["Envoltura de telarañas Nerub'ar"] = {
45419,
},
["Ribbon Pole Fire Spiral Visual"] = {
45421,
},
["Summon Ribbon Pole Fire Spiral Visual"] = {
45422,
},
["Invocar blandón de llamas bailarinas"] = {
45423,
},
["Blandón de llamas bailarinas"] = {
45426,
},
["Baile de blandones"] = {
45427,
408393,
},
["Perspicacia Arcana"] = {
45431,
293705,
},
["Resguardo de la Luz"] = {
45432,
1272756,
1272769,
},
["Apaga a pisotones la fogata"] = {
45437,
},
["Apertura de Prisión Arcana"] = {
45441,
},
["Despellejar alma"] = {
45442,
47106,
50319,
230367,
306225,
306228,
306311,
306315,
306319,
328414,
358079,
},
["Apaga a pisotones la fogata, evento"] = {
45443,
},
["Bendición de fogata"] = {
45444,
46366,
},
["Invocar prisionero Arcano"] = {
45446,
45448,
},
["Player Force-Cast Summon Arcane Prisoner"] = {
45447,
},
["Rescatar prisionero Arcano"] = {
45449,
},
["Bandera Grito de Guerra"] = {
45450,
168531,
},
["Cosmetic Hearthstone"] = {
45451,
75128,
83889,
101188,
},
["Arcane Prisoner Kill Credit"] = {
45456,
},
["Holiday - Midsummer, Stamp Out Bonfire, Quest Complete"] = {
45458,
},
["Fire Channel Visual"] = {
45461,
},
["Canal de cazador de magos"] = {
45465,
},
["Golpe letal"] = {
45470,
49998,
53639,
71489,
196752,
278223,
282160,
282751,
283525,
283526,
290550,
295906,
},
["[PH] Holiday - Midsummer - Spike - Shake"] = {
45473,
},
["Antorcha de Puñofuria"] = {
45474,
},
["[PH] Holiday - Midsummer - Spike - Summon"] = {
45475,
},
["[PH] Holiday - Midsummer - Defense"] = {
45476,
},
["Salvación de luz"] = {
45478,
},
["Cólera de luz"] = {
45479,
},
["Fuerza de luz"] = {
45480,
},
["Collar de taumaturgo exaltado con La Fuente del Sol"] = {
45481,
46569,
},
["Collar cuerpo a cuerpo de exaltado con La Fuente del Sol"] = {
45482,
},
["Collar de tanque exaltado con Fuente del Sol"] = {
45483,
},
["Collar de sanador exaltado con La Fuente del Sol"] = {
45484,
},
["Agarrar pasajero"] = {
45485,
61178,
98869,
139012,
139715,
177133,
178405,
193710,
},
["Ráfaga de huevos"] = {
45490,
},
["Rayo morado necrótico"] = {
45491,
47848,
145872,
},
["Web Beam"] = {
45497,
66325,
69887,
69986,
},
["Explosión de carga de profundidad de seforio"] = {
45502,
},
["Colocación de carga de profundidad de seforio"] = {
45503,
},
["Liberar espíritu de Kashala"] = {
45504,
},
["Nerub'ar Sinkhole Credit (SW)"] = {
45505,
45506,
},
["Nerub'ar Sinkhole Credit (SE)"] = {
45507,
45508,
},
["Nerub'ar Sinkhole Credit (NW)"] = {
45509,
45510,
},
["Nerub'ar Sinkhole Credit (NE)"] = {
45511,
45512,
},
["Guerrero Grito de Guerra liberado"] = {
45514,
},
["Nerub'ar Web Random Unit"] = {
45515,
45516,
45534,
45535,
},
["Grito de orden"] = {
45517,
78823,
79733,
80983,
82061,
165750,
225998,
277466,
1295671,
},
["Dispel Freed Soldier Debuff"] = {
45522,
},
["Freed Soldier Debuff"] = {
45523,
},
["Mago Grito de Guerra liberado"] = {
45526,
},
["Chamán Grito de Guerra liberado"] = {
45527,
},
["Infección Nerub'ar"] = {
45530,
},
["Escalofrío devorador"] = {
45531,
},
["Liberar a peón Grito de Guerra"] = {
45532,
},
["Completar ritual del ancestro"] = {
45536,
},
["Cosmetic - Lightning Beam Channel"] = {
45537,
},
["Venda de tejido de Escarcha"] = {
45545,
},
["Venda de tejido de Escarcha gruesa"] = {
45546,
},
["Estofado de orca suculento"] = {
45547,
},
["Comida de mamut"] = {
45549,
},
["Filete de colmipala"] = {
45550,
},
["Delicia de gusano"] = {
45551,
},
["Huargo asado"] = {
45552,
},
["Perritos de rinoceronte"] = {
45553,
},
["Gran festín"] = {
45554,
57301,
57337,
},
["Comida de megamamut"] = {
45555,
},
["Filete de colmipala tierno"] = {
45556,
},
["Hamburguesa de gusano especiada"] = {
45557,
},
["Huargo muy quemado"] = {
45558,
},
["Perritos de rinoceronte poderosos"] = {
45559,
},
["Aletarroca ahumado"] = {
45560,
},
["Escamahueso a la parrilla"] = {
45561,
},
["Gobio salteado"] = {
45562,
},
["Pez escorpión a la brasa"] = {
45563,
},
["Salmón ahumado"] = {
45564,
},
["Medusa pochada"] = {
45565,
},
["Colmillo escabechado"] = {
45566,
},
["Pez escorpión del norte pochado"] = {
45567,
},
["Salmón petardo"] = {
45568,
},
["Manta raya al horno"] = {
45569,
},
["Filete de manta imperial"] = {
45570,
},
["Medusa azul picante"] = {
45571,
},
["Tótem de Fuego de Magmoth"] = {
45575,
},
["Cosmetic - New Fire Beam Channel (Mouth)"] = {
45576,
},
["Encadenar espíritu"] = {
45581,
105302,
105304,
},
["Niebla de corrupción"] = {
45582,
45714,
45717,
45726,
45782,
46411,
},
["Lanzar granada gnómica"] = {
45583,
},
["Ametrallar"] = {
45585,
45633,
45635,
86140,
86143,
86144,
149871,
149964,
149965,
195462,
195465,
195467,
195486,
195491,
195495,
395421,
395423,
406110,
406705,
406706,
406784,
423574,
423575,
423669,
423738,
423739,
423741,
424095,
424124,
},
["Trigger Top Strafe"] = {
45586,
86139,
92751,
},
["Descarga de telarañas"] = {
45587,
45588,
431459,
431552,
431645,
434786,
443427,
449251,
449568,
451113,
457183,
457447,
458226,
},
["Caparazón de Ith'rix"] = {
45593,
},
["Primordial de Imperean"] = {
45594,
},
["Boiling Point: Churn On Health Range"] = {
45596,
},
["Boiling Point: Simmer On Health Range"] = {
45597,
},
["Boiling Point: Churn Kill Credit"] = {
45598,
},
["Boiling Point: Simmer Kill Credit"] = {
45599,
},
["Llamada de la alfombra"] = {
45600,
45601,
},
["Volar sobre alfombra mágica"] = {
45602,
45603,
},
["Cancelar Llamada de la alfombra"] = {
45604,
},
["Vision of Air: Kill Credit"] = {
45605,
},
["Fetiche de Kajanishu"] = {
45606,
},
["Kaganishu's Fetish Trigger"] = {
45607,
},
["Rayo de Necrópolis"] = {
45609,
45612,
45613,
45615,
},
["Polen"] = {
45610,
},
["Cadenas Arcanas"] = {
45611,
},
["Sudario de la Plaga"] = {
45614,
},
["Detectar jugador envuelto"] = {
45617,
},
["Trigger Middle Strafe"] = {
45622,
86138,
},
["Trigger Bottom Strafe"] = {
45623,
86136,
92750,
},
["Arcane Chains: Character Force Cast"] = {
45625,
},
["Arcane Chains: Summon Chained Mage Hunter"] = {
45626,
},
["Temple A Credit"] = {
45627,
},
["Temple B Credit"] = {
45628,
},
["Temple C Credit"] = {
45629,
},
["Cadenas Arcanas: dirigir cadenas"] = {
45630,
},
["Cosmetic - Enslave Chains Self"] = {
45631,
},
["Enslaved Arcane Chains: Character Force Cast"] = {
45632,
},
["Aguja neural"] = {
45634,
},
["Niebla de los Kvaldir"] = {
45636,
50203,
54119,
68085,
228967,
231190,
233887,
240172,
},
["Niebla marina"] = {
45637,
49907,
},
["Antorcha de malabarismos"] = {
45638,
},
["Quiebro"] = {
45639,
},
["Vile Like Fire!"] = {
45640,
},
["Flor de Fuego"] = {
45641,
45642,
},
["Cosmetic - Create Engineering Item"] = {
45643,
},
["Juggle Torch (Catch)"] = {
45644,
},
["Abduction: Quest Completion"] = {
45651,
},
["Dejar tótem de la sabia Aeire"] = {
45653,
},
["Purificar la caldera"] = {
45655,
},
["Cauldron Purification (Periodic)"] = {
45656,
},
["Oscuridad de mil almas"] = {
45657,
46605,
238999,
239112,
239129,
239216,
243949,
},
["Llamada de la niebla"] = {
45658,
66308,
145430,
209154,
},
["Lanzar antorcha OLD"] = {
45660,
},
["Géiser de peste"] = {
45663,
},
["Relámpagos de la Legión"] = {
45664,
191472,
},
["Prender cadáver"] = {
45667,
},
["Rayo reductor prototípico ultraavanzado de Ingeniosa"] = {
45668,
51912,
},
["Juggle Torch (Catch, Quest)"] = {
45671,
},
["Encogido"] = {
45672,
45675,
268131,
284168,
289574,
396234,
401074,
465157,
},
["¡Más grande!"] = {
45673,
45674,
1289455,
},
["Juggle Torch (Quest, Missed)"] = {
45676,
},
["Amarillo"] = {
45677,
45678,
243762,
261137,
291527,
},
["Polimorfia: Ingeniosa Piñonflojo"] = {
45683,
45684,
},
["Hah... : Magnataur On Death 2"] = {
45685,
},
["Hah... : Magnataur Kill Credit"] = {
45686,
},
["Juggle Torch (Quest, Missed, Explosion Visual)"] = {
45690,
},
["Hah... : Magnataur On Death 1"] = {
45691,
},
["Usar antorcha colmillarr"] = {
45692,
},
["Antorchas atrapadas"] = {
45693,
},
["Cerveza del capitán Rumsey"] = {
45694,
45695,
},
["Dar antorcha (sin misil, misión)"] = {
45696,
},
["Sedal de veraplata"] = {
45697,
},
["Llamas de fracaso"] = {
45699,
},
["Alzamiento del viejo marinero"] = {
45700,
},
["Impacto de aguja neural"] = {
45702,
},
["Llamada del viejo marinero"] = {
45703,
},
["Naked Caravan Guard - Master Transform"] = {
45713,
},
["Entrenamiento de lanzamiento de antorcha"] = {
45716,
},
["Entrenamiento exisotoso de lanzamiento de antorcha"] = {
45719,
46651,
},
["Tiene antorcha de entrenamiento"] = {
45722,
},
["¡Blandones golpeados!"] = {
45724,
},
["Mostrar globo de sangre"] = {
45727,
},
["Invocar flor de tierra"] = {
45728,
},
["Lanzar flor de tierra"] = {
45729,
},
["Anzuelo afilado"] = {
45731,
},
["Cadenas Arcanas: dirigir cadenas II"] = {
45735,
},
["Visión de Mootoo"] = {
45736,
},
["Dardo de llamas"] = {
45737,
45740,
45741,
},
["Abduction: Quest Complete (Force Cast)"] = {
45739,
},
["Plantar estandarte Grito de Guerra"] = {
45742,
},
["Supremacía de batalla"] = {
45743,
},
["It Was The Orcs, Honest!: Plant Banner Kill Credit"] = {
45744,
},
["Mini pistola Grito de Guerra"] = {
45745,
45747,
},
["Deflagración de Dardo de llamas"] = {
45746,
},
["Soltar mina terrestre Grito de Guerra"] = {
45749,
45751,
45752,
45753,
45754,
45755,
45756,
45757,
},
["Barrera de minas terrestres"] = {
45750,
},
["Disfraz de orco Grito de Guerra"] = {
45759,
45760,
45762,
178305,
178306,
178307,
},
["Fragmentar cristal de Vacío"] = {
45765,
},
["Detonar mina terrestre"] = {
45768,
},
["Radiancia de La Fuente del Sol"] = {
45769,
},
["Infección de la Plaga"] = {
45771,
46708,
},
["Infusión de Sombras"] = {
45772,
71516,
92048,
92050,
170180,
184237,
271814,
292828,
308083,
440626,
1277554,
1293968,
1298490,
},
["Cosmetic - Divine Shield Blue"] = {
45775,
},
["Haz de Salrand"] = {
45777,
},
["Fisión de fuego vil"] = {
45779,
},
["Lanzar detonador de escudo de Berilo"] = {
45780,
},
["Invocar maligno de fuego vil"] = {
45781,
46464,
174750,
},
["Clonar reflejo siniestro"] = {
45785,
},
["Cadenas de angustia"] = {
45788,
332216,
332217,
332223,
332951,
365209,
365212,
365219,
365221,
365222,
366946,
366947,
369808,
},
["Summoning Test Spell"] = {
45789,
},
["Invocar detonador de Berilo"] = {
45791,
},
["Juggle Torch (Other, Slow)"] = {
45792,
},
["Remar"] = {
45795,
},
["Explosión del escudo de Berilo"] = {
45796,
},
["Radiación naranja"] = {
45797,
45857,
},
["Custom 04 State"] = {
45798,
},
["Custom 05 State"] = {
45799,
},
["Custom 08 State"] = {
45800,
},
["Soldado muerto"] = {
45801,
},
["Aberración invocada"] = {
45802,
},
["Custom Impact 06"] = {
45803,
},
["Custom Impact 07"] = {
45804,
},
["Liberar aberración"] = {
45805,
45949,
},
["Juggle Torch (Other, Medium)"] = {
45806,
},
["Apertura de jaula de la Plaga"] = {
45807,
},
["Cadenas de Har'koa"] = {
45808,
51577,
51579,
1261793,
1261794,
1261795,
},
["Invocar arcón de Salrand"] = {
45809,
},
["Cosmetic - Egg State"] = {
45814,
},
["Juggle Torch (Other, Fast)"] = {
45816,
},
["Haz de caldera de peste"] = {
45820,
},
["Maestro de guerra Sangrehielo"] = {
45822,
},
["Maestro de guerra de Torre de la Punta"] = {
45823,
},
["Maestro de guerra del oeste Lobo Gélido"] = {
45824,
},
["Círculo de llamas azules"] = {
45825,
},
["Maestro de guerra del este Lobo Gélido"] = {
45826,
},
["Alguacil de Dun Baldar Norte"] = {
45828,
},
["Alguacil de Dun Baldar Sur"] = {
45829,
},
["Alguacil Piedrahogar"] = {
45830,
},
["Alguacil Ala Gélida"] = {
45831,
},
["Poder del Vuelo Azul"] = {
45833,
224119,
},
["Semillas de purificación de Altamesa"] = {
45834,
},
["Polvo de inhibición de Bixie"] = {
45835,
},
["Invocar draco azul"] = {
45836,
},
["Stop the Plague/There's Something...: Kill Credit"] = {
45837,
},
["Inmune a Poseer draco"] = {
45838,
},
["Venganza del Vuelo Azul"] = {
45839,
},
["Montar en el barco de El Timonel"] = {
45841,
},
["Imprisoned Sorcerer (Quest Invis)"] = {
45842,
},
["Imprisoned Sorcerer (Detect Quest Invis)"] = {
45844,
},
["Canalización de Escarcha"] = {
45846,
75427,
110492,
117435,
176071,
192353,
194346,
258684,
364613,
369405,
374813,
384966,
},
["Escudo del Azul"] = {
45848,
47314,
},
["Camera Shake - Tremor"] = {
45849,
69235,
155371,
},
["Invocaciones de necrófago"] = {
45850,
45861,
},
["Cosmetic - Dragon's Breath"] = {
45852,
},
["Inspeccionar sumideros"] = {
45853,
},
["Prisionero remolcado"] = {
45854,
},
["Nova de gas"] = {
45855,
},
["Aliento: Celeridad"] = {
45856,
49725,
},
["Aliento: Revitalizar"] = {
45860,
},
["Cosmetic - Incinerate to Random Target"] = {
45863,
},
["Misil de alma"] = {
45864,
72585,
285947,
306872,
352700,
},
["Corrosión"] = {
45866,
70749,
70751,
202156,
313461,
406891,
406895,
406902,
406946,
407406,
407413,
407433,
407697,
407714,
407806,
419315,
419358,
434579,
439785,
},
["Relé de alma de Talramas"] = {
45867,
},
["Periodic Random Lightning (20 yd, 1 sec)"] = {
45869,
},
["Estado energético de carga Arcana / de relámpagos"] = {
45870,
},
["Arcane / Lightning Charge Power State (0.1 scale)"] = {
45871,
},
["Montar principal estado"] = {
45873,
},
["Bajar de montura"] = {
45874,
},
["Estampida"] = {
45876,
45901,
46384,
46385,
55218,
55219,
55220,
55221,
59823,
81022,
121818,
130201,
131538,
149957,
150912,
150914,
150917,
150948,
151357,
151358,
151359,
151361,
155247,
155248,
155416,
155531,
165622,
165625,
165631,
165635,
178875,
193923,
193924,
201430,
201591,
201594,
201610,
201631,
229696,
229697,
229698,
234053,
234060,
234488,
234490,
234491,
234496,
263587,
263590,
340416,
362410,
362411,
373347,
383825,
395217,
458365,
458368,
458377,
458384,
458387,
463578,
463579,
463580,
463582,
1250068,
1254944,
1258344,
1258345,
1262010,
1262064,
1262090,
1288472,
1288476,
1301392,
1301395,
},
["Entregar kodo"] = {
45877,
},
["Gemelo realmente malvado"] = {
45878,
},
["Saliente Ámbar a Alto de Berilo"] = {
45883,
},
["Invocar Nube de muerte de Brutallus"] = {
45884,
},
["Agostizo"] = {
45887,
236884,
},
["Enfoque de agostizo"] = {
45888,
},
["Explosión de agostizo"] = {
45889,
},
["Agostizo abrasador"] = {
45890,
},
["Invocar reflejo siniestro"] = {
45891,
},
["Reflejo siniestro"] = {
45892,
330939,
332909,
333979,
339178,
366166,
},
["Clase de reflejo siniestro"] = {
45893,
},
["Perjuicio de daño extra"] = {
45899,
},
["Golpe sangriento"] = {
45902,
52374,
52377,
59130,
60945,
61696,
131895,
220890,
},
["Selector de objetivo de antorcha"] = {
45907,
},
["Escudo de sufrimiento"] = {
45908,
50329,
},
["Bola de fuego de draco mago de guerra"] = {
45913,
},
["Seccionar alma"] = {
45917,
45918,
82215,
82219,
82220,
82255,
116278,
117337,
154803,
190485,
198703,
},
["Eliminar banderas portadas"] = {
45919,
},
["On Getry's Quest"] = {
45924,
},
["Ahune - Summoning Rhyme Aura"] = {
45926,
},
["Invocar amigo"] = {
45927,
},
["Ahune - Summoning Rhyme Spell 1"] = {
45928,
},
["Ahune - Summoning Rhyme Spell 3"] = {
45929,
},
["Ahune - Summoning Rhyme Spell, make bonfire"] = {
45930,
},
["Abrir adorno de Borbogluglú"] = {
45932,
},
["Abrir adorno de Gorgogluglú"] = {
45933,
},
["Maligno oscuro"] = {
45934,
45936,
45943,
45944,
},
["Cosmetic - Chain Lightning (Impact - Self only)"] = {
45935,
45955,
},
["Ahune - Summoning Visual 1"] = {
45937,
},
["Ahune - Summoning Visual 1.5"] = {
45938,
},
["Summon Ahune's Loot"] = {
45939,
},
["Cadenas de la prisión de Evanor"] = {
45940,
},
["Summon Ahune's Loot Missile"] = {
45941,
},
["Invocar a Alluvius"] = {
45942,
},
["Ahune - Slippery Floor"] = {
45945,
},
["¡Te has resbalado!"] = {
45946,
},
["Resbalar"] = {
45947,
110207,
134535,
142752,
301217,
301227,
301611,
301612,
396224,
},
["Capa de petróleo"] = {
45948,
52561,
},
["Minion 1"] = {
45951,
},
["Minion 2"] = {
45952,
},
["Minion 3"] = {
45953,
},
["Escudo de Ahune"] = {
45954,
},
["Señal para la Alianza"] = {
45956,
45958,
},
["Escoltar al desertor de la Alianza"] = {
45957,
45961,
45981,
},
["Tormenta astral"] = {
45959,
},
["Relámpago de vapor abisal"] = {
45960,
},
["Aura de sanguiespora"] = {
45962,
},
["Llamar a desertor de la Alianza"] = {
45963,
45975,
},
["Find Opening Visual"] = {
45964,
},
["Haz de cazafantasmas"] = {
45967,
},
["Plane Spot Taken -> Potential Advance Message"] = {
45968,
},
["Plane Spot Available -> Potential Message"] = {
45969,
},
["Plane Check for Available"] = {
45970,
},
["Cohetes de tierra"] = {
45971,
74284,
131000,
},
["Deflagración de bomba"] = {
45972,
65779,
69370,
166680,
273209,
275558,
},
["Invocar máquina voladora de Las Puertas de Acero"] = {
45973,
},
["Abrir portal"] = {
45976,
45977,
67864,
190586,
190587,
200596,
327154,
327625,
327626,
327627,
327628,
327629,
327630,
327631,
350470,
352404,
413969,
440131,
456358,
473417,
1239175,
1241170,
1247317,
1278761,
1293106,
},
["Invocar invocador de centinela del Vacío"] = {
45978,
},
["Rayo elemental"] = {
45979,
},
["Inyección de transmateria remaldeciente"] = {
45980,
},
["Invocar a padre refugiado"] = {
45982,
},
["Player Force Cast"] = {
45983,
46486,
},
["Manos calientes"] = {
45984,
158548,
256705,
},
["Toque flamígero"] = {
45985,
},
["Asar espora"] = {
45986,
},
["Malestar de sanguiespora"] = {
45987,
},
["Invocar avizor del Vacío"] = {
45988,
},
["Summon Void Sentinel Summoner Visual"] = {
45989,
},
["Recoger petróleo"] = {
45990,
},
["Invocar recolector de aceite"] = {
45991,
},
["Taxi: El Saliente Ámbar a Plataforma del Alto de Berilo"] = {
45992,
},
["Haz de disparo de defendo-tanque"] = {
45993,
},
["Abrir portal periódico"] = {
45994,
},
["Ruina de sanguiespora"] = {
45995,
45997,
46010,
},
["Oscuridad"] = {
45996,
46268,
46269,
109413,
116575,
117701,
137382,
137393,
138682,
138683,
138684,
184674,
184682,
196718,
203130,
203131,
209426,
228383,
232006,
232007,
285477,
288557,
307807,
309906,
311657,
312160,
320420,
336254,
339511,
340334,
347403,
348426,
360163,
360167,
361628,
397309,
397310,
397311,
398130,
398131,
398132,
444413,
457443,
457504,
462021,
1271537,
1271605,
1271606,
1271649,
1271809,
1276793,
1277239,
1279379,
1279380,
},
["Oscuridad periódica"] = {
45998,
},
["Prefecto de oscuridad"] = {
45999,
},
["Invocar maligno oscuro"] = {
46000,
46001,
46002,
46003,
46004,
46005,
46006,
46007,
46263,
},
["Energía negativa"] = {
46008,
46285,
46289,
230329,
},
["Energía negativa periódica"] = {
46009,
46284,
},
["Capa de petróleo (pequeña)"] = {
46011,
},
["Veneno de sanguiespora"] = {
46012,
},
["Invocar a lady Evanor"] = {
46013,
},
["Rayo negro"] = {
46015,
46016,
72735,
},
["Invocar Vibro-Motor"] = {
46017,
},
["Teletransporte a: Reino espectral"] = {
46019,
},
["Teletransporte a: Reino normal"] = {
46020,
},
["Invocar a superviviente de Palanqueta"] = {
46022,
},
["El destornillador ultrasónico"] = {
46023,
},
["Robot Reprogrammed Kill Credit"] = {
46027,
},
["Player Force Cast - 55-D Collect-a-tron"] = {
46032,
},
["Invocar 55-D Recolect-a-trón reprogramado"] = {
46034,
},
["Invocar rabioso"] = {
46037,
46040,
},
["Invocar maga de furia Espada Sombría"] = {
46038,
46039,
},
["Invocar elfos de sangre periódico"] = {
46041,
},
["Invocar guión de elfos de sangre"] = {
46050,
},
["Torch Toss (land)"] = {
46054,
},
["Penetración de hechizos mejorada 43"] = {
46055,
},
["Player Force Cast - Defendo-tank 66D"] = {
46057,
},
["Invocar Defendo-tanque 66D reprogramado"] = {
46058,
},
["Penetración de hechizos mejorada 40"] = {
46060,
},
["Player Force Cast - Scavenge-bot 004-A8"] = {
46062,
},
["Invocar Carroñero-bot 004-A8 reprogramado"] = {
46063,
},
["Saliente Ámbar a Gelidar"] = {
46064,
},
["Player Force Cast - Scavenge-bot 005-B6"] = {
46065,
},
["Invocar Carroñero-bot 005-B6reprogramado"] = {
46066,
},
["Player Force Cast - Sentry Bot 57-K"] = {
46067,
},
["Invocar Avizor-bot 57-K reprogramado"] = {
46068,
},
["Fracaso en instrucción para atrapar antorchas"] = {
46070,
},
["Invocar engendro del Vacío"] = {
46071,
},
["Dejar carnada de lobo"] = {
46072,
},
["Elimina antorchas"] = {
46074,
46084,
},
["Invocar excrementos de lobo"] = {
46075,
},
["Archmage Evanor (Quest Invis)"] = {
46076,
},
["Sudario del Cultor de la Muerte"] = {
46077,
},
["Visión virtuosa"] = {
46078,
},
["Detect Archmage Evanor (Detect Quest Invis)"] = {
46079,
},
["Éxito en instrucción para atrapar antorchas"] = {
46081,
46654,
},
["Juggle Torch (Catch, Quest Accepted)"] = {
46083,
},
["Colocar pellejos falsos"] = {
46085,
},
["Pulso de las Sombras periódico"] = {
46086,
},
["Pulso de las Sombras"] = {
46087,
78649,
78650,
183173,
1231341,
},
["Invocar a refugiado solitario"] = {
46094,
},
["Furia de hechizo"] = {
46102,
},
["Midsummer - Ahune - Summon Minion, Lower"] = {
46103,
},
["¡Atrapado!"] = {
46104,
70296,
70344,
70355,
121970,
125822,
125824,
218191,
276755,
356336,
356340,
378456,
389570,
431950,
441928,
1246301,
1246783,
1246979,
1248772,
1253155,
},
["Torch Toss (Shadow)"] = {
46105,
},
["Gafas de sol curamaravilla XT68"] = {
46106,
},
["Gafas de la Justiciera 3000"] = {
46107,
},
["Lente de supersanación 9000"] = {
46108,
},
["Gafas de la luna de hiperamplificación"] = {
46109,
},
["Gafas armonizadas con lo primigenio"] = {
46110,
},
["Hologafas de aniquilador"] = {
46111,
},
["Gafas con grabados de relámpagos"] = {
46112,
},
["Gafas de golpe seguro v3.0"] = {
46113,
},
["Gafas de proyección de caos"] = {
46114,
},
["Gafas de korio duro"] = {
46115,
},
["Gafas de arremetida mortal cuádruple X44"] = {
46116,
},
["Torch Toss (Shadow), Fast"] = {
46117,
},
["Torch Toss (Shadow), Medium"] = {
46118,
},
["Bendición de DEHTA"] = {
46119,
},
["Torch Toss (Shadow), Slow"] = {
46120,
},
["Torch Toss (Shadow), Self"] = {
46121,
},
["Lazada de poder forjado"] = {
46122,
},
["Anillo de caudal de vida"] = {
46123,
},
["Sortija de korio duro"] = {
46124,
},
["Colgante de fuego solar"] = {
46125,
},
["Amuleto de caudal de vida"] = {
46126,
},
["Gargantilla de korio duro"] = {
46127,
},
["Manijas de fuego solar"] = {
46128,
},
["Manos de Luz eterna"] = {
46129,
},
["Toga de fuego solar"] = {
46130,
},
["Toga de Luz eterna"] = {
46131,
},
["Guanteletes de cuero del sol"] = {
46132,
},
["Guantes del Fénix de flechero"] = {
46133,
},
["Guantes de anochecer inmortal"] = {
46134,
},
["Guantes de escamas caladas de sol"] = {
46135,
},
["Coselete de cuero del sol"] = {
46136,
},
["Abrazo del Fénix"] = {
46137,
},
["Caparazón de sol y sombra"] = {
46138,
},
["Coselete de escamas caladas de sol"] = {
46139,
},
["Guanteletes bendecidos por el sol"] = {
46140,
},
["Puños de batalla de korio duro"] = {
46141,
},
["Coraza bendecida por el sol"] = {
46142,
},
["Minion Missile, Minion 2"] = {
46143,
},
["Placa de batalla de korio duro"] = {
46144,
},
["Bofetada de frío"] = {
46145,
46198,
},
["[PH] Ahune Spanky Hands"] = {
46146,
},
["Karen come"] = {
46147,
},
["Descarga de energía periódica"] = {
46156,
},
["Encendedor de DEHTA"] = {
46157,
46158,
},
["Invocar insignia de piloto"] = {
46166,
},
["Planning for the Future: Create Snowfall Glade Pup Cover"] = {
46167,
},
["Galleta de mascota"] = {
46168,
},
["Hundir los restos de la máquina voladora"] = {
46171,
},
["Minion Missile, Higher"] = {
46176,
},
["Abrir todos los portales"] = {
46177,
},
["Transform Visual Missile"] = {
46178,
46208,
},
["Unstable Living Flare Cosmetic"] = {
46196,
},
["Cohete abisal X-51"] = {
46197,
},
["Cohete abisal X-51 X-TREMO"] = {
46199,
},
["Mammoth Calf Credit"] = {
46200,
},
["Machacar trampa de mamut"] = {
46201,
},
["Máquina de clima goblin"] = {
46203,
},
["Transform Visual Missile Periodic"] = {
46205,
},
["Upper Deck: montura de cohete"] = {
46206,
},
["Invocar Entropius"] = {
46217,
},
["Destrucción ardiente"] = {
46218,
47287,
},
["Sangre animal"] = {
46221,
46222,
},
["Entropius Cosmetic Spawn"] = {
46223,
},
["TempSmite"] = {
46224,
},
["Cosmetic - Huge Explosion - Test"] = {
46225,
},
["Medallón de inmunidad"] = {
46227,
},
["Agujero negro Pasivo"] = {
46228,
},
["Invocar infernal llameante"] = {
46229,
},
["Efecto de Agujero negro"] = {
46230,
},
["Mammoth Calf Escort Credit"] = {
46231,
},
["Llamar a mamut huérfano"] = {
46232,
46233,
},
["Empatía con bestias"] = {
46234,
},
["Black Hole Visual 2"] = {
46235,
},
["Close Opening Visual"] = {
46236,
},
["Retirar mamut huérfano"] = {
46237,
},
["Singularidad"] = {
46238,
171346,
171350,
171355,
186549,
1217454,
1217457,
},
["Acabar con el oso"] = {
46239,
218890,
385556,
385557,
385877,
385878,
},
["Invocar destripador guardia vil"] = {
46241,
},
["Black Hole Summon Visual"] = {
46242,
},
["Invocar libramorte Espada Sombría"] = {
46245,
46246,
},
["Black Hole Summon Visual 2"] = {
46247,
},
["Montar sobre mamut lanudo dominante"] = {
46260,
},
["Zona de Vacío periódica"] = {
46262,
},
["Efecto de Zona de Vacío"] = {
46264,
},
["Void Zone Pre-effect Visual"] = {
46265,
},
["Quemar maná"] = {
46266,
46267,
},
["Invisibilidad de nube Oshu'gun"] = {
46272,
},
["Gafas multifase"] = {
46273,
46808,
},
["Provocación devastador"] = {
46276,
},
["Traer dolor"] = {
46277,
46278,
},
["Tomar lectura multifase"] = {
46281,
},
["Agujero negro"] = {
46282,
62168,
62169,
138601,
138605,
169851,
172610,
183790,
186546,
186547,
229042,
229044,
371919,
371920,
371921,
419754,
419761,
419970,
419989,
420104,
420107,
420184,
1214719,
1222199,
1222274,
1222305,
1224400,
1230169,
1232987,
1233399,
1241228,
1246786,
1247807,
1262283,
1290082,
1296955,
1298741,
},
["Razorthorn Pet Dismiss Heartbeat"] = {
46286,
},
["Defensa infernal"] = {
46287,
},
["Barrido con tentáculo"] = {
46290,
93708,
},
["Aliento cataclísmico"] = {
46292,
},
["Canción de la victoria de K'iru"] = {
46302,
},
["Ira vengadora"] = {
46305,
},
["Crear fragmento Fuego apocalíptico"] = {
46306,
},
["Scrying Orb Kill Credit"] = {
46307,
},
["Find Opening Impact Visual"] = {
46309,
},
["Soltar alabarda de guerra"] = {
46310,
},
["NPC Juggle Torch (Catch)"] = {
46313,
},
["Ahune - Slippery Floor Ambient"] = {
46314,
1249156,
},
["Carga de mamut"] = {
46315,
55982,
390778,
390780,
391735,
392589,
394014,
},
["Rugido atronador"] = {
46316,
127254,
254872,
322093,
},
["Pisotón de mamut"] = {
46317,
55980,
457660,
},
["Captured Totem Credit Master"] = {
46318,
},
["Slippery Floor Ambient Periodic"] = {
46320,
},
["NPC Juggle Torch"] = {
46321,
102882,
102888,
},
["NPC Juggle Torch (Juggling)"] = {
46322,
},
["Captured Totem (Aux)"] = {
46323,
},
["NPC Juggle Torch (No Catch)"] = {
46325,
},
["NPC Juggle Torch II"] = {
46326,
},
["Captured Totem (Aux2)"] = {
46328,
},
["Sunwell Camera Bind Sight"] = {
46330,
},
["Instructor: borrar talentos"] = {
46331,
},
["Midsummer Flame Breath"] = {
46332,
},
["Find Opening Beam End"] = {
46333,
},
["Invocar a Nedar"] = {
46335,
},
["Beam Attack against Ahune"] = {
46336,
},
["Disfraz de cangrejo"] = {
46337,
},
["Invocar a Jenny"] = {
46338,
},
["Disfraz de fogata"] = {
46339,
},
["Cajones portados"] = {
46340,
},
["Find Opening Visual Trigger"] = {
46341,
},
["Soltar cajón"] = {
46342,
},
["Teletransporte a las Cavernas del Tiempo"] = {
46343,
292797,
},
["Find Opening Visual Trigger (Channel)"] = {
46345,
},
["Cebo irresistible"] = {
46346,
48580,
},
["Ralentizar criatura"] = {
46348,
},
["Fundir korio endurecido"] = {
46353,
},
["Trigger Jenny Credit"] = {
46357,
},
["Give Jenny Credit"] = {
46358,
},
["Ice Spear Bunny"] = {
46359,
},
["Rechazar Lanza de hielo"] = {
46360,
},
["Red reforzada"] = {
46361,
},
["Dar botiquín de urgencia"] = {
46362,
},
["Beam Attack against Ahune 2"] = {
46363,
},
["Prisión de Anveena"] = {
46367,
},
["Sonar cuerno Cenarion"] = {
46368,
},
["Ice Spear Object"] = {
46369,
},
["Aura de control de Lanza de hielo"] = {
46371,
},
["Selector de objetivo de Lanza de hielo"] = {
46372,
},
["Windsoul Totem Periodic"] = {
46373,
},
["Aura de Tótem alma de viento"] = {
46374,
},
["Un disfraz inofensivo: misión completada"] = {
46375,
},
["Alma aérea"] = {
46376,
},
["Totem Kill Credit"] = {
46377,
},
["Windsoul Credt"] = {
46378,
},
["Plantar tótem alma de viento"] = {
46379,
},
["Minion Missile, Minion 3"] = {
46382,
},
["Aturdir Cenarion"] = {
46383,
},
["Curar piel de caribú"] = {
46387,
},
["Poderío de la Torre Lobo Gélido Este"] = {
46388,
},
["Poderío Lobo Gélido"] = {
46389,
},
["Honor de los Pico Tormenta"] = {
46390,
46391,
},
["Asalto brutal"] = {
46393,
98507,
201139,
201141,
},
["Bombardeo con hielo"] = {
46396,
46397,
},
["Selector de destinatario de Bombardeo con hielo"] = {
46398,
},
["Transferencia de energía"] = {
46399,
217933,
263336,
263349,
263350,
311264,
311265,
450631,
1236240,
1236243,
1236252,
},
["Arma de vapor"] = {
46400,
},
["Cosmetic - Cannon Impact"] = {
46401,
78227,
},
["Ahune resurge"] = {
46402,
},
["Piedra del alba rápida"] = {
46403,
},
["Talasita fuerte"] = {
46405,
},
["Explosión amarga"] = {
46406,
46887,
60542,
},
["Minion 2 Beam, Self Root"] = {
46408,
},
["Drenaje de energía de Anveena"] = {
46410,
},
["Autoaturdimiento de Ahune"] = {
46416,
},
["Master the Storm: Storm Tempest On Health Range"] = {
46417,
},
["Master the Storm: Storm Tempest Kill Credit"] = {
46418,
},
["Cosmetic - Explosion"] = {
46419,
60081,
64079,
76841,
},
["Event - END"] = {
46420,
},
["Event - Shamans find opening"] = {
46421,
},
["Event - Shamans look for opening"] = {
46422,
},
["Nevado"] = {
46423,
},
["Poder de la tormenta"] = {
46424,
46432,
266162,
266479,
266480,
274824,
285247,
285434,
285435,
304889,
304890,
385793,
},
["Gruñi"] = {
46425,
},
["Chuck"] = {
46426,
},
["Weakness to Lightning: Quest Accept Force Cast"] = {
46429,
},
["Sincronizar salud"] = {
46430,
59413,
},
["Ahune Spank Knockback and Snow"] = {
46433,
},
["Mostrar globo de transporte"] = {
46439,
},
["Destello de oscuridad"] = {
46442,
49668,
59004,
170784,
},
["Weakness to Lightning: Kill Credit Direct to Player"] = {
46443,
},
["Weakness to Lightning: Cast on Master Script Effect"] = {
46444,
},
["Weakness to Lightning: Kill Credit from Pet"] = {
46445,
},
["Weakness to Lightning: Cancel Power of the Storm Aura"] = {
46446,
},
["Portal Effect: Lower Naxxanar"] = {
46447,
},
["Portal Effect: Upper Naxxanar"] = {
46448,
47277,
},
["Portal Effect: Temple City"] = {
46449,
},
["Portal: Naxxanar inferior"] = {
46450,
},
["Portal: Upper Naxxanar (Horde)"] = {
46451,
},
["Portal: Ciudad Templo de En'kilah"] = {
46452,
},
["Escalofrío de granizo"] = {
46458,
46576,
},
["Marca de asesino"] = {
46459,
143480,
145561,
},
["Hailstone Chill, Internal"] = {
46465,
},
["Teletransporte y transformación"] = {
46473,
},
["Sacrificio de Anveena"] = {
46474,
},
["Activar Protector Filosol"] = {
46475,
},
["Protector Filosol activado"] = {
46476,
},
["Rayo de Naxxanar 1"] = {
46477,
},
["Sacudida vírica"] = {
46481,
},
["Rayo de Naxxanar 2"] = {
46482,
},
["Enfermedad volátil"] = {
46483,
46484,
},
["El cazador de almas de la Abuela"] = {
46485,
},
["Invocar alma de gnomo"] = {
46488,
},
["Rayo de Naxxanar 3"] = {
46521,
},
["Ráfaga gélida"] = {
46541,
},
["Aura gélida"] = {
46542,
46885,
236589,
236590,
373817,
395953,
},
["Invocar carro"] = {
46545,
},
["Activar refabricación interdimensional"] = {
46547,
},
["Escalofrío, controlador interno"] = {
46549,
},
["Weakness to Lightning: On Quest Complete"] = {
46550,
},
["Disparo asesino"] = {
46557,
},
["Forma Sagrada"] = {
46565,
248948,
},
["Sacudida de viento"] = {
46568,
138764,
286540,
330389,
385036,
470182,
},
["[DND] Ribbon Pole Dancer XP"] = {
46570,
},
["Quemar grano"] = {
46574,
},
["Invocar grano de Lindeallá"] = {
46575,
},
["Herido"] = {
46577,
77619,
96691,
97424,
119812,
120151,
130763,
130851,
138919,
138920,
145350,
146635,
148128,
155569,
163790,
168215,
170027,
182726,
186049,
189201,
190251,
191344,
191483,
197704,
198115,
200536,
208619,
209720,
214528,
218268,
219413,
224111,
224547,
227009,
229079,
233061,
233537,
233839,
235560,
245970,
246309,
250085,
253801,
255521,
255800,
258141,
261835,
267154,
273873,
279598,
282382,
284887,
284888,
297249,
297945,
298676,
298686,
298687,
300342,
303714,
309890,
310672,
316842,
330726,
336702,
342271,
346304,
350661,
352852,
352980,
355453,
365354,
370226,
373659,
376708,
377142,
377945,
384892,
389956,
400221,
400363,
403831,
405388,
406717,
421805,
423371,
425050,
426863,
429895,
430252,
431433,
432546,
434087,
434094,
439663,
449762,
450011,
450014,
457023,
463181,
464179,
464180,
469737,
471685,
1213275,
1213280,
1225980,
1231078,
1232107,
1232120,
1237385,
1239143,
1241225,
1254652,
1254653,
1254654,
1265409,
1267027,
1277862,
1289046,
1300800,
1300807,
1301648,
1301650,
1303807,
1303841,
},
["Escarcha letal"] = {
46578,
46579,
46629,
46662,
},
["Cosmetic - Eat"] = {
46581,
394615,
},
["Cosmetic - Drink"] = {
46583,
70620,
},
["Casi muerto"] = {
46586,
},
["Ninja Grenade [PH]"] = {
46590,
},
["Semblante heroico"] = {
46591,
},
["Invocar a teniente Ahune"] = {
46592,
},
["Haz y misil de vuelo de fuego fatuo"] = {
46593,
},
["Summon Ice Stone Lieutenant, Trigger"] = {
46595,
},
["Escudo eterno"] = {
46596,
},
["Diamante de tormenta de tierra eterno"] = {
46597,
},
["Ride Vehicle Hardcoded"] = {
46598,
86319,
125095,
125684,
237873,
292280,
305112,
471444,
},
["Prole de fénix"] = {
46599,
179160,
},
["Maná de fuego celeste de ascuas"] = {
46600,
},
["Diamante de fuego celeste de ascuas"] = {
46601,
},
["Forzar misil de vuelo de fuego fatuo"] = {
46603,
},
["Tillinghast's Plague Canister Dummy"] = {
46606,
},
["Arpón para dracos"] = {
46607,
156973,
},
["Sangre de dragón roja"] = {
46620,
},
["Taxi huargo"] = {
46621,
},
["Summon Ahune's Loot, Heroic"] = {
46622,
},
["Summon Ahune's Loot Missile, Heroic"] = {
46623,
},
["Green Tendril Beam"] = {
46624,
},
["Barrido con ala"] = {
46625,
46626,
46627,
373725,
373734,
373737,
},
["Halcón zancudo blanco presto"] = {
46628,
},
["Práctica de lanzamiento de antorcha"] = {
46630,
},
["Montar sobre huargo"] = {
46631,
},
["Romper hielo"] = {
46637,
46638,
47030,
204710,
},
["Player Dummy to Blue Drake"] = {
46641,
},
["5000 oro"] = {
46642,
},
["Guadaña de Escarcha"] = {
46643,
207230,
283556,
372331,
1230930,
1230933,
1237388,
1237652,
},
["Maximizar lealtad y felicidad de la mascota"] = {
46649,
},
["Abrir puerta trasera de Brutallus"] = {
46650,
46652,
},
["Campeón de Grito Infernal"] = {
46655,
46656,
},
["Evacuado de Taunka'le"] = {
46657,
46658,
},
["Llamar a evacuado"] = {
46659,
46667,
},
["Agostador apagado"] = {
46660,
},
["Bola de nieve enorme"] = {
46661,
},
["Acción aleatoria de evacuado"] = {
46663,
46669,
},
["Cosmetic - Portal Beam"] = {
46664,
},
["Nexus Portal Beam"] = {
46665,
},
["¡WIII!"] = {
46668,
98842,
134815,
290058,
290167,
},
["Monstruo de Transborea"] = {
46670,
},
["Capture Trigger"] = {
46673,
},
["Subyugado"] = {
46675,
75039,
150847,
254703,
291289,
339408,
339843,
387244,
436142,
441439,
1289624,
},
["Across Transborea Complete"] = {
46676,
},
["El evacuado llega a Cementerio de Dragones"] = {
46677,
},
["Drake Vomit, Periodic"] = {
46678,
},
["Cosmetic - Low Poly Blue Fire"] = {
46679,
},
["Kebab de oso carbonizado"] = {
46684,
},
["Borean Tundra - Quest - Thassarian Flay"] = {
46685,
},
["Crear acechador de distorsión domesticado"] = {
46686,
},
["Hamburguesa de oso jugosa"] = {
46688,
},
["Crear llama de Lunargenta"] = {
46689,
},
["Crear llama de El Exodar"] = {
46690,
},
["Prole de draco subyugada"] = {
46691,
},
["Desaparición de evacuado"] = {
46692,
},
["Strip Auras"] = {
46693,
84680,
143049,
},
["Separación de alma"] = {
46695,
},
["Entrega de draco"] = {
46696,
},
["Botas cohete Xtremo ligeras"] = {
46697,
},
["No necesita munición"] = {
46699,
},
["Drake Completion Ping"] = {
46702,
},
["Completar Inmolación"] = {
46703,
},
["Bola de Fuego de Raelorasz"] = {
46704,
},
["Destruir a todos los dracos"] = {
46707,
},
["Has Completed all Torch Quests"] = {
46709,
},
["Set Flag: all torch returning quests are complete"] = {
46711,
},
["Transmutar metales"] = {
46713,
},
["Transmutar elementos"] = {
46714,
},
["Transmutar gemas"] = {
46715,
},
["Acechador de distorsión mascota"] = {
46716,
},
["Murciélago mascota"] = {
46717,
},
["Jabalí mascota"] = {
46718,
46758,
},
["Ave carroñera mascota"] = {
46719,
},
["Felino mascota"] = {
46720,
},
["Dracohalcón de mascota"] = {
46721,
},
["Raya abisal mascota"] = {
46722,
},
["Ave rapaz mascota"] = {
46723,
},
["Raptor mascota"] = {
46724,
},
["Devastador mascota"] = {
46725,
},
["Escórpido mascota"] = {
46726,
},
["Serpiente mascota"] = {
46727,
},
["Araña mascota"] = {
46728,
},
["Serpiente alada mascota"] = {
46729,
},
["Lobo mascota"] = {
46730,
325767,
},
["Cosmetic - Punch"] = {
46731,
},
["Comprobación de punción"] = {
46732,
46733,
},
["Spank - Knock To"] = {
46734,
},
["Spank - Force Bunny To Knock You To"] = {
46735,
},
["Tiempo personalizado"] = {
46736,
46737,
46738,
46739,
46740,
},
["Aura de teletransporte"] = {
46750,
231399,
231402,
},
["Borean Tundra - Quest - Transform to Valanar"] = {
46753,
},
["Abrir prisión arcana"] = {
46760,
},
["Faction - Hates Self (10 sec.)"] = {
46761,
},
["Empujar prisión Arcana"] = {
46764,
},
["Cosmetic - Underwater Blood"] = {
46767,
},
["Soldado dormido"] = {
46769,
},
["Fuego líquido de Elune"] = {
46770,
},
["Abrasamiento de llamas"] = {
46771,
},
["Pensando en el futuro: crear cachorro de Claro Avalancha"] = {
46773,
},
["Figurilla: tortuga empírea"] = {
46775,
},
["Figurilla: jabalí de korio"] = {
46776,
},
["Figurilla: serpiente carmesí"] = {
46777,
},
["Figurilla: pantera Cantosombrío"] = {
46778,
},
["Figurilla: albatros de espuma marina"] = {
46779,
},
["Tortuga empírea"] = {
46780,
},
["Jabalí de korio"] = {
46782,
},
["Serpiente carmesí"] = {
46783,
},
["Pantera Cantosombrío"] = {
46784,
},
["Albatros de espuma marina"] = {
46785,
48983,
},
["Disfraz de fantasma de Ahune"] = {
46786,
},
["Enfoque de poder azul"] = {
46789,
},
["Slay Loguhn: Quest Complete"] = {
46791,
},
["Slay Loguhn: Quest Completion Script"] = {
46792,
},
["Activar foco de poder Arcano"] = {
46793,
},
["NPC Appearance - Earthen Ring Alliance"] = {
46794,
},
["NPC Appearance - Earthen Ring Horde"] = {
46795,
},
["Escudo de llamas azules"] = {
46796,
},
["Quest - Borean Tundra - Set Explosives Cart"] = {
46797,
},
["Quest - Borean Tundra - Summon Explosives Cart"] = {
46798,
},
["Quest - Borean Tundra - Summon Explosives Cart - Fire"] = {
46799,
},
["Quest - Borean Tundra - Summon Scourge Burrower"] = {
46800,
},
["Abrir portal de Shattrath"] = {
46801,
},
["Talasita regia"] = {
46803,
},
["Estado de escudo de Fuego Oscuro"] = {
46804,
},
["Debilidad de Malygos"] = {
46805,
},
["Transformación de Madregos"] = {
46806,
},
["Reventar fantasma de Ahune"] = {
46809,
},
["Núcleo helado recibe impacto"] = {
46810,
},
["Apertura de portal"] = {
46811,
318897,
},
["Taxi: Coldarra, Escudo de Tránsito"] = {
46813,
},
["Gelidar a Tránsito"] = {
46814,
},
["Crear el tótem de Issliruk"] = {
46816,
},
["Llamar a Entropius"] = {
46818,
},
["Cuerpo de Entropius"] = {
46819,
},
["Lanzar árbol"] = {
46820,
203400,
1276505,
},
["Llamarada a luz"] = {
46821,
},
["¡Ignición de La Fuente del Sol!"] = {
46822,
71183,
},
["Madregos' End Aura"] = {
46823,
},
["Miga de celadora de las llamas"] = {
46825,
},
["Miga de vigilante de las llamas"] = {
46826,
},
["Bailarín de grandes llamas"] = {
46827,
},
["Blandón de baile, grande"] = {
46828,
},
["Poste de las Cintas Fuegos artificiales y Anillo de llamas"] = {
46829,
},
["Ribbon Pole Firework Launcher Aura, Long"] = {
46830,
},
["Maná venenoso"] = {
46831,
},
["Eclipse súbito"] = {
46832,
},
["Cólera de Elune"] = {
46833,
105073,
105075,
202911,
202912,
202916,
202917,
241243,
},
["Bonus de Recrecimiento por Restauración"] = {
46834,
},
["Ribbon Pole Firework Launcher Aura"] = {
46835,
},
["Muerte pura de Shattrath"] = {
46837,
46838,
},
["Luz cegadora de Shattrath"] = {
46839,
46840,
},
["Huir a la Isla de Quel'Danas"] = {
46841,
},
["Desaparición de esbirro"] = {
46843,
},
["Poste de las Cintas Fuegos artificiales"] = {
46847,
},
["Bengala de Raelorasz"] = {
46849,
},
["Bonus de Choque Sagrado"] = {
46851,
58000,
},
["Poste de las Cintas Música"] = {
46852,
46896,
},
["Malygos en Gelidar"] = {
46853,
},
["Portal de fuego vil"] = {
46875,
},
["Teletransporte a La Cúspide"] = {
46877,
46881,
},
["Ice Spear Knockback Delayer"] = {
46878,
},
["Teletransporte al Sagrario de la Bruja"] = {
46879,
46883,
},
["Teletransporte a la Meseta de La Fuente del Sol"] = {
46880,
46884,
},
["Invocar la botella de Ahune"] = {
46888,
},
["Summon Ahune's 6-Pack"] = {
46889,
},
["Error - Not While Mounted"] = {
46890,
},
["Summon Ahune's Loot, Bottles"] = {
46891,
},
["Summon Ahune's Loot, Heroic, Bottles"] = {
46892,
},
["Impacto de roca"] = {
46895,
47007,
80054,
139281,
},
["Bola de Fuego de Dragón"] = {
46900,
},
["Target Indicator (Cosmetic)"] = {
46901,
},
["Teletransporte de Malygos"] = {
46902,
},
["Stamp Out Bonfire (Art Kit)"] = {
46903,
},
["Light Bonfire (Art Kit)"] = {
46904,
},
["Invocar objeto de colisión"] = {
46905,
132606,
196986,
339261,
366152,
367430,
1271468,
1312653,
1312874,
},
["Haz de Aguja de Flujo"] = {
46906,
},
["Estado de portal vil de jefe"] = {
46907,
},
["Empuñadura de titán"] = {
46917,
49152,
},
["Aliento gélido"] = {
46925,
49888,
170230,
221297,
},
["¡Congelar el aliento!"] = {
46926,
49886,
},
["Cosmetic - Tranquility"] = {
46928,
},
["Llamada de los Frascotaur"] = {
46929,
},
["Cosmetic - Arcane Force Shield (Blue)"] = {
46933,
},
["Cosmetic - Arcane Force Shield (Blue x2)"] = {
46934,
},
["Pescar en el hielo"] = {
46935,
377895,
},
["Comprobar banderas capturadas"] = {
46936,
46937,
},
["Baba de sangre"] = {
46940,
},
["OCW Silvermoon L70ETC Quest Complete NEW"] = {
46956,
},
["Cosmetic - Stun (Permanent)"] = {
46957,
54852,
68352,
68369,
1234700,
},
["Rayo de vermis Arcana"] = {
46960,
},
["Ice Chest Bunny"] = {
46961,
},
["OCW Silvermoon L70ETC Dummy NEW"] = {
46962,
},
["Lanzar camiseta"] = {
46963,
283434,
283451,
285329,
},
["Kill Ice Chest Bunny"] = {
46964,
},
["Force Players to Kill Ice Chest Bunny"] = {
46965,
},
["Estado de destierro morado: aliento"] = {
46967,
},
["Poste de las Cintas Mariposa del solsticio"] = {
46969,
},
["OCW Silvermoon L70ETC On Quest Check"] = {
46970,
},
["Ribbon Pole Ground Flower (Ring)"] = {
46971,
},
["Invocar agostizo de verano"] = {
46972,
},
["OCW Silvermoon L70ETC Cheer"] = {
46974,
},
["Escavar en la nieve"] = {
46976,
46977,
},
["Quest - Borean Tundra - Dusk Taxi"] = {
46978,
},
["Permanecer sumergido"] = {
46981,
},
["Disparo de relámpagos"] = {
46982,
254978,
256007,
260740,
283377,
},
["Cosmetic - Talk - Test"] = {
46990,
},
["Random Circumference Point Tree Trunk"] = {
46992,
},
["Random Circumference Point Tree Leaf"] = {
46993,
},
["Random Circumference Point Small Tree"] = {
46994,
},
["Quest - Tree Explosion FX Master"] = {
46995,
},
["Taunka Invisibility"] = {
46996,
},
["See Taunka Invisibility"] = {
46997,
},
["Dragonblight Invisibility Master"] = {
46998,
},
["Dragonblight Invisibility Detect"] = {
46999,
},
["Emanaciones nocivas"] = {
47002,
162501,
162903,
176371,
176373,
176374,
270030,
441653,
},
["Crear roca"] = {
47003,
133107,
},
["Cohete pirotécnico rojo"] = {
47004,
},
["Boulder Toss Credit"] = {
47009,
},
["Juramento de sangre de la Horda"] = {
47010,
},
["Force Cast Budd Summon"] = {
47011,
},
["Ofrenda de los gigantes"] = {
47012,
},
["Invocar a Budd"] = {
47013,
96605,
},
["Atención de Budd"] = {
47014,
},
["Carnero del Cementerio de Dragones"] = {
47015,
47016,
},
["Transformación de taunka"] = {
47022,
47023,
47024,
},
["Intervalo de atención"] = {
47025,
},
["Budd Dummy 01"] = {
47027,
},
["Enfréntate a mí, taunka"] = {
47028,
},
["Taunka acérrimo"] = {
47029,
},
["Aturdir trol"] = {
47031,
},
["Budd's Sneak"] = {
47032,
},
["Aliado Colmillorrojo"] = {
47033,
},
["Aliado Pataescarcha"] = {
47034,
},
["Inconsciente"] = {
47035,
141985,
180679,
197827,
217749,
217750,
218231,
218298,
234263,
244177,
244180,
244195,
259263,
261652,
268615,
281146,
292268,
322694,
385634,
393433,
395118,
413959,
1269489,
1270354,
},
["Elekk de guerra presto"] = {
47037,
},
["Alma Aery capturada"] = {
47038,
},
["Reconstruir diario"] = {
47039,
},
["Montar jaula"] = {
47042,
},
["Flauta de los antiguos"] = {
47043,
},
["Cosmetic - Confused State Visual (Big)"] = {
47044,
},
["Invocar jaula de cazarrecompensas"] = {
47045,
},
["Piedra de alquimista de guardián"] = {
47046,
},
["Piedra de alquimista de hechicero"] = {
47048,
},
["Piedra de alquimista de redentor"] = {
47049,
},
["Piedra de alquimista de asesino"] = {
47050,
},
["Esmeralda de espuma marina fuerte"] = {
47053,
},
["Esmeralda de espuma marina firme"] = {
47054,
},
["Piropiedra temeraria"] = {
47055,
},
["Ojo de león rápido"] = {
47056,
},
["Seducción ígnea"] = {
47057,
},
["Piedra angular rúnica"] = {
47058,
},
["Moonrest Highborne: Aggro Archer"] = {
47060,
},
["Profecía de la placa de runas"] = {
47062,
47063,
47064,
},
["Cancelar Seducción ígnea"] = {
47065,
},
["Who Are They: Shadowy Initiate Kill Credit"] = {
47068,
},
["Who Are They: Shadowy Laborer Kill Credit"] = {
47069,
},
["Who Are They: Shadowy Advisor Kill Credit"] = {
47070,
},
["Reemplazar Juramento de sangre"] = {
47093,
},
["Rifle the Bodies: Create Mage Hunter Personal Affects"] = {
47096,
},
["Teletransportador de la Aguja de Flujo"] = {
47097,
47324,
47325,
},
["Coacción de Oacha'noa"] = {
47098,
},
["Mordedura Jormungar"] = {
47099,
56103,
},
["Agostizo de verano recibe incienso"] = {
47104,
},
["Dar incienso a agostizo de verano"] = {
47107,
},
["Despejar Realimentación de energía"] = {
47108,
},
["Invocar imagen de Drakuru"] = {
47110,
},
["Crecimiento de agostizo"] = {
47114,
},
["Script Cast Summon Image of Drakuru"] = {
47117,
},
["Visión drakuru"] = {
47118,
47150,
47317,
47406,
50440,
},
["Drakuru (Quest Invis)"] = {
47119,
},
["Invocar fuego fatuo de Ragnaros"] = {
47120,
},
["Strip Detect Drakuru"] = {
47122,
},
["Invocar agostizo del Festival"] = {
47123,
},
["Recrear estado: nadar deprisa"] = {
47127,
},
["Núcleo de vermis de brasas"] = {
47128,
},
["Baliza totémica"] = {
47129,
},
["Desplegar sismógrafo"] = {
47130,
},
["Tótem baliza"] = {
47131,
},
["Quest Complete"] = {
47134,
55616,
65561,
65670,
67149,
67597,
96795,
96846,
115952,
164260,
},
["Moonrest Highborne Beam to Arcanimus"] = {
47137,
},
["Handle: Not on Quest but has Torch Tossing Aura"] = {
47143,
},
["[PH] Teleport: Valgarde -> Menethil"] = {
47144,
},
["[PH] Teleport to Theramore Dock"] = {
47145,
},
["[PH] Teleport: Stormwind -> Valiance Keep"] = {
47146,
},
["[PH] Teleport: Menethil -> Valgarde"] = {
47148,
},
["Script Cast Summon Image of Drakuru 02"] = {
47149,
},
["[PH] Teleport: Valiance Keep -> Stormwind"] = {
47151,
},
["[PH] Teleport: Valiance Keep -> Westguard"] = {
47152,
},
["[PH] Teleport: Westguard -> Valiance Keep"] = {
47153,
},
["¡Machacado!"] = {
47154,
167348,
167357,
167847,
167862,
172129,
172130,
172131,
254876,
330055,
446139,
460430,
460643,
},
["[PH] Teleport: Durotar -> Warsong Hold"] = {
47155,
},
["[PH] Teleport: Warsong Hold -> Durotar"] = {
47156,
},
["[PH] Teleport: Vengeance Landing -> Warsong Hold"] = {
47157,
},
["[PH] Teleport: Warsong Hold -> Vengeance Landing"] = {
47158,
},
["Cebo de Tu'u'gwar"] = {
47159,
},
["[PH] Teleport: Tirisfal -> Vengeance Landing"] = {
47160,
},
["[PH] Teleport: Vengeance Landing -> Tirisfal"] = {
47161,
},
["[PH] Teleport: Unu'pe -> Moa'ki"] = {
47162,
},
["[PH] Teleport: Moa'ki -> Unu'pe"] = {
47163,
},
["[PH] Teleport: Moa'ki -> Kamagua"] = {
47164,
},
["[PH] Teleport: Kamagua -> Moa'ki"] = {
47165,
},
["Convertir recolector de cosecha"] = {
47166,
},
["Invocar a recolector transformado"] = {
47167,
},
["Force Prison (Blue)"] = {
47169,
},
["Empalar Leviroth"] = {
47170,
},
["Brewfest - Dark Iron Attack - Assign Kill Credit"] = {
47171,
},
["Cosmetic - Underwater Blood (no sound)"] = {
47172,
},
["Brewfest - Dark Iron Attack - Intro - Assign Kill Credit"] = {
47173,
},
["Infectar trol de hielo"] = {
47176,
},
["Plague Effect Self"] = {
47178,
},
["Floppy se convierte en el almuerzo"] = {
47184,
},
["Visión espiritual"] = {
47189,
},
["Incienso espiritual de Toalu'u"] = {
47190,
},
["Arrasar con fuego"] = {
47207,
},
["Burninate Kill Credit"] = {
47208,
},
["Escarbar en busca de comida"] = {
47209,
47210,
47211,
},
["Invocar cachorro"] = {
47212,
},
["Invocar liebre pataneve"] = {
47213,
},
["Efecto de Quemar"] = {
47214,
},
["Infusión rúnica"] = {
47215,
48846,
},
["Colmillos penetrantes"] = {
47216,
330391,
392053,
392054,
461850,
},
["Ira espumosa"] = {
47217,
111405,
},
["Autorizado para teletransporte"] = {
47219,
},
["Ribbon Pole Channel Trigger ERROR msg"] = {
47227,
},
["Paracaídas de prácticas de Palanqueta"] = {
47228,
},
["Crear grog oscuro de Mack"] = {
47244,
},
["Zurullo"] = {
47254,
47255,
},
["Carta ardiendo"] = {
47256,
},
["Prisión Anub'ar"] = {
47272,
},
["Prisión de Bruma de Hielo"] = {
47273,
},
["Invocar a Escabroso"] = {
47276,
},
["Portal: Upper Naxxanar (Alliance)"] = {
47278,
},
["Borean Tundra - Quest - Last Rites Credit"] = {
47279,
},
["Cristal luminoso"] = {
47280,
},
["Tsunami de Oacha'noa"] = {
47281,
},
["Smoulder"] = {
47285,
},
["Tragar cerveza"] = {
47290,
},
["Recolectando sangre negra de Yogg-Saron"] = {
47291,
},
["Crear el Ojo de los profetas"] = {
47293,
},
["Invocar arañas dráknidas"] = {
47302,
},
["Invocar a invasor Anub'ar"] = {
47303,
},
["Confalón de batalla Grito de Guerra"] = {
47304,
},
["Cargas explosivas potentes"] = {
47305,
47306,
},
["Strip Detect Drakuru 02"] = {
47308,
},
["Quest - Jormungar Explosion Summon Object"] = {
47309,
47924,
47925,
},
["Desarme de Cerveza Temible"] = {
47310,
},
["Quest - Jormungar Explosion Spell Spawner"] = {
47311,
},
["Invocar carne de jormungar"] = {
47315,
},
["Script Cast Summon Image of Drakuru 03"] = {
47316,
},
["Invocar mamut herido"] = {
47318,
},
["Toss Boulder 2"] = {
47320,
},
["Dragonblight Test Spell 01"] = {
47321,
},
["Generic Dummy - (10y) - LAB"] = {
47323,
},
["Crear objeto: paracaídas de prácticas de Palanqueta"] = {
47326,
},
["TAR Pedestal - Armor, Cloth & Leather"] = {
47327,
},
["¡Golpe directo!"] = {
47328,
},
["Compulsión rúnica"] = {
47329,
},
["Giant Aura (Visual)"] = {
47330,
},
["Tiene cerveza de la Camarera Hierro Negro"] = {
47331,
},
["Toss Boulder 3"] = {
47332,
},
["Enviar primera jarra"] = {
47333,
176346,
},
["Ley Line Beam (no cast kit)"] = {
47334,
},
["Cyclone Impact Visual (Blue)"] = {
47335,
},
["Muerte de manipulador de cristal"] = {
47336,
55801,
55803,
55805,
},
["Invocar a escolta de bombardero de Palanqueta"] = {
47337,
},
["Objetivo de teletransporte de paracaidismo de Palanqueta"] = {
47338,
},
["Enviar segunda jarra"] = {
47339,
},
["Aturdimiento de la Camarera Hierro Negro"] = {
47340,
},
["Pedir segunda jarra"] = {
47344,
},
["Crear cerveza de la Camarera Hierro Negro"] = {
47345,
},
["Campo Arcano"] = {
47346,
},
["TAR Pedestal - Accessories"] = {
47347,
},
["TAR Pedestal - Enchantments"] = {
47348,
},
["TAR Pedestal - Gems"] = {
47349,
},
["TAR Pedestal - General Goods"] = {
47350,
},
["TAR Pedestal - Armor, Mail & Plate"] = {
47351,
},
["TAR Pedestal - Glyph, Cloth & Leather"] = {
47352,
},
["TAR Pedestal - Glyph, Mail & Plate"] = {
47353,
},
["TAR Pedestal - Weapons"] = {
47354,
},
["TAR Pedestal - Arena Organizer"] = {
47355,
},
["TAR Pedestal - Beastmaster"] = {
47356,
},
["TAR Pedestal - Paymaster"] = {
47357,
},
["TAR Pedestal - Teleporter"] = {
47358,
},
["TAR Pedestal - Trainer, Druid"] = {
47359,
},
["TAR Pedestal - Trainer, Hunter"] = {
47360,
},
["TAR Pedestal - Trainer, Mage"] = {
47361,
},
["TAR Pedestal - Trainer, Paladin"] = {
47362,
},
["TAR Pedestal - Trainer, Priest"] = {
47363,
},
["TAR Pedestal - Trainer, Rogue"] = {
47364,
},
["TAR Pedestal - Trainer, Shaman"] = {
47365,
},
["TAR Pedestal - Trainer, Warlock"] = {
47366,
},
["TAR Pedestal - Trainer, Warrior"] = {
47367,
},
["TAR Pedestal - Fight Promoter"] = {
47368,
},
["Aura de control de Enviar jarra"] = {
47369,
},
["Selector de objetivo de Enviar jarra"] = {
47370,
176341,
},
["Cerveza de la Camarera Hierro Negro"] = {
47371,
47376,
},
["Enviar espuma de jarra DESHABILITADO"] = {
47372,
},
["Estado de ritual de chamán del ocaso"] = {
47373,
},
["Anillo de control de foco de línea Ley"] = {
47374,
},
["Invocar a esbirro Cerveza Temible"] = {
47375,
},
["Dark Brewmaiden's Stun (consume brew)"] = {
47377,
},
["Gloria de los ancestros"] = {
47378,
},
["Bendición de Bruma de Hielo"] = {
47379,
},
["Salto Bruma de Hielo"] = {
47380,
},
["Reagent Check (Frozen Mojo)"] = {
47381,
},
["Invocar máquina topo de Thor Modan"] = {
47384,
47385,
},
["Reagent Check (Zim'Bo's Mojo)"] = {
47386,
},
["Invocar a atacante enano férrero"] = {
47387,
},
["Reagent Check (Desperate Mojo)"] = {
47389,
},
["The Focus on the Beach: Ley Line Focus Bunny Beam"] = {
47390,
},
["Información de la línea Ley"] = {
47391,
47473,
47636,
},
["The Focus on the Beach: Quest Complete"] = {
47392,
},
["The Focus on the Beach: Quest Completion Script"] = {
47393,
},
["Bendición de Kurun"] = {
47394,
},
["Icemist Invisibility"] = {
47395,
},
["See Icemist Invisibility"] = {
47396,
},
["Invocar cáscara"] = {
47400,
},
["Apertura de prisión de Bruma de Hielo"] = {
47402,
},
["Strip Detect Drakuru 03"] = {
47403,
},
["Thor Modan Mole Machine (Alt)"] = {
47404,
},
["Script Cast Summon Image of Drakuru 04"] = {
47405,
},
["Direbrew's Disarm (precast)"] = {
47407,
},
["Reagent Check (Sacred Mojo)"] = {
47408,
},
["Direbrew's Disarm (grow)"] = {
47409,
},
["Trigger Thor Modan Mole"] = {
47410,
},
["Direbrew's Disarm (spin)"] = {
47411,
},
["Abriendo prisión Anub'ar"] = {
47412,
},
["Summon Fizzcrank Bomber Flyby 01"] = {
47413,
},
["Summon Fizzcrank Bomber Flyby 02"] = {
47414,
},
["Aliento helado"] = {
47415,
57477,
64640,
64649,
131084,
143773,
154524,
166636,
223084,
374112,
374166,
374169,
374170,
392281,
397048,
415054,
415055,
466560,
},
["Invisibilidad de Agmar"] = {
47417,
47418,
},
["Aliento de vermis de escarcha"] = {
47420,
47421,
174092,
},
["Llamar a jinete de guerra Kor'kron"] = {
47423,
},
["Comandante del aire Kor'kron"] = {
47424,
},
["Frost Wyrm Hunter Visual"] = {
47428,
},
["Indigesto"] = {
47430,
},
["Capturar engendro jormungar"] = {
47431,
},
["Revancha de minero"] = {
47432,
},
["Gran azul"] = {
47434,
47438,
},
["Raspar flema corrosiva"] = {
47435,
},
["Aterrar bestia de añublo"] = {
47441,
63507,
},
["¡Estás embarrilado!"] = {
47442,
51413,
},
["Chillido contagiado"] = {
47443,
47444,
},
["¡Ya no estás embarrilado!"] = {
47445,
},
["Flema corrosiva"] = {
47447,
47611,
238666,
1291405,
1291478,
1293292,
1293295,
1293979,
1294089,
1295193,
},
["Aparición de necrófago resucitado"] = {
47448,
},
["Force Captured Jormungar Spawn"] = {
47451,
},
["Canal de ritual de chamán del ocaso"] = {
47452,
},
["Invocar a luchador de Palanqueta"] = {
47453,
},
["Botiquín de campo"] = {
47454,
},
["Invocar a miembro de tribu colmillarr"] = {
47455,
},
["Worgen Transform Spell"] = {
47456,
},
["Worgen Transform - Male"] = {
47457,
},
["Worgen Transform - Female"] = {
47458,
},
["Estado de escudo de fuerza azul"] = {
47459,
},
["Fizzcrank Pilot - Gett Off Plane"] = {
47460,
},
["Canalizar Tejerrunas"] = {
47463,
},
["Autoaturdimiento de necrófago resucitado"] = {
47466,
},
["Amuleto de control de foco de línea Ley"] = {
47469,
},
["Atop the Woodlands: Ley Line Focus Kill Credit Bunny Beam"] = {
47472,
},
["Estrangular"] = {
47476,
51131,
55314,
55334,
66018,
68265,
91791,
155614,
155615,
155618,
187749,
265639,
320601,
1306144,
},
["Roer"] = {
47481,
91800,
116069,
260563,
263856,
295953,
346848,
},
["Acurrucarse"] = {
47484,
83010,
91838,
384533,
397575,
},
["Mole Machine Port Schedule"] = {
47489,
},
["Siphon Life Visual"] = {
47503,
},
["Summon Mole Machine PoV Bunny"] = {
47512,
},
["Invocar máquina topo"] = {
47514,
62899,
62919,
265404,
267936,
},
["Égida divina"] = {
47515,
47753,
},
["Mole Machine Player Hide and Root"] = {
47521,
},
["Teletransporte de máquina topo a Tragapenas"] = {
47523,
},
["Captar demonios"] = {
47524,
},
["Helada mental"] = {
47528,
53550,
173047,
282151,
283490,
413672,
},
["Corteza de los caminantes"] = {
47530,
},
["Camera Shake - Small"] = {
47533,
105196,
143583,
201797,
203288,
203289,
203746,
},
["Encoger de miedo"] = {
47534,
54196,
72321,
},
["Éxtasis"] = {
47536,
1256849,
1256851,
1256853,
1257067,
1257068,
1257128,
1286687,
1286688,
},
["Penitencia"] = {
47540,
47666,
47750,
47757,
47758,
54518,
54520,
66097,
66098,
69905,
69906,
71139,
163290,
163291,
165721,
171130,
171131,
172098,
172099,
175944,
176067,
176472,
176474,
186499,
186720,
186723,
186724,
196997,
196998,
197419,
198070,
222410,
222411,
222416,
234607,
234611,
241463,
241466,
262878,
262879,
270501,
279093,
279094,
279095,
279096,
279097,
279098,
281469,
284578,
284588,
284593,
284594,
284595,
284596,
286440,
286441,
286461,
315418,
315419,
332737,
1232567,
1232571,
},
["Extraer poder"] = {
47542,
48508,
48627,
118018,
119355,
119360,
119387,
122547,
122551,
124014,
124967,
180185,
196090,
216976,
216977,
216978,
216983,
227503,
227961,
227963,
227973,
227974,
227975,
227976,
229576,
229577,
231522,
231541,
231610,
242734,
269116,
314115,
322541,
332372,
332373,
332376,
332387,
332388,
332403,
332432,
332433,
},
["Prisión congelada"] = {
47543,
47854,
287496,
},
["Utgarde Pinnacle Gauntlet Periodic"] = {
47546,
},
["Utgarde Pinnacle Gauntlet Effect"] = {
47547,
},
["Crear corteza de los caminantes"] = {
47550,
},
["Nube helada"] = {
47563,
47574,
47579,
47593,
47594,
60020,
},
["Potenciar arma de runas"] = {
47568,
89831,
172986,
317230,
358225,
392962,
392963,
1230959,
1231100,
},
["Strengthen the Ancients: On Interact Dummy to Woodlands Walker"] = {
47575,
},
["Dispersión"] = {
47585,
65544,
79811,
120044,
156868,
164444,
165766,
173206,
201250,
201251,
201257,
286894,
289170,
373016,
397275,
397276,
397278,
},
["Congelado"] = {
47589,
47591,
76894,
78177,
79335,
82772,
125234,
127416,
129091,
129092,
129148,
134334,
136892,
143775,
143776,
143777,
149939,
150464,
150465,
150466,
151107,
154817,
159257,
159283,
159350,
165266,
174050,
174955,
180823,
184641,
184799,
187776,
196314,
200354,
202037,
219812,
222538,
236666,
241392,
245530,
251709,
283375,
295807,
298018,
305781,
335952,
353116,
374005,
374118,
374886,
374986,
375659,
384390,
390532,
400554,
440579,
466571,
1244439,
1259638,
1271762,
1271763,
},
["Freezing Cloud Periodic (Left)"] = {
47590,
},
["Freezing Cloud Periodic (Right)"] = {
47592,
},
["Cosmetic - Tecahuna Spirit Beam"] = {
47601,
},
["Invocar al antiguo rey Drakkari"] = {
47602,
},
["Romperrunas de Gavrock"] = {
47604,
},
["Atop the Woodlands: Quest Complete"] = {
47614,
},
["Atop the Woodlands: Quest Completion Script"] = {
47615,
},
["Inocular vida salvaje"] = {
47627,
47628,
},
["Flema de tósigo de Tecahuna"] = {
47629,
},
["Talismán de control de foco de línea Ley"] = {
47634,
},
["The End of the Line: Ley Line Focus Bunny Beam"] = {
47635,
},
["The End of the Line: Quest Complete"] = {
47637,
},
["The End of the Line: Quest Completion Script"] = {
47638,
},
["Spirit Particles (purple), super big"] = {
47651,
},
["Snowfall Elk Credit"] = {
47664,
},
["Arctic Grizzly Credit"] = {
47665,
},
["Despertar a subjefe"] = {
47669,
},
["Despertar a Gortok"] = {
47670,
},
["Aguante poderoso"] = {
47672,
},
["Mover Ligar visión"] = {
47673,
},
["Consola de control de acceso"] = {
47674,
},
["Inoculado recientemente"] = {
47675,
},
["Mole Machine Player Land"] = {
47676,
},
["Jormungar Tunnel Passive"] = {
47677,
},
["Ice Bore Passive"] = {
47678,
},
["Agro de antiguo Drakkari"] = {
47681,
},
["Rune Credit 1"] = {
47682,
},
["Rune Credit 2"] = {
47683,
},
["Rune Credit 3"] = {
47684,
},
["Rune Credit 4"] = {
47685,
},
["Chaotic Rift Visual"] = {
47686,
},
["Chaotic Rift Aura"] = {
47687,
47733,
},
["Ráfaga de energía caótica"] = {
47688,
},
["Summon Mole Machine Minion Summoner"] = {
47690,
},
["Summon Mole Machine Target Picker"] = {
47691,
},
["Invocar ánima Arcana"] = {
47692,
},
["Aparición: relámpago azul"] = {
47693,
},
["Cadenas de cristal"] = {
47698,
50997,
57050,
},
["Corteza de cristal"] = {
47699,
},
["Congelar cristal"] = {
47700,
},
["Tocar gongs"] = {
47701,
},
["Unión profana"] = {
47702,
47703,
50254,
},
["Grand Magus Telestra (Arcane) Visual"] = {
47704,
},
["Grand Magus Telestra (Fire) Visual"] = {
47705,
},
["Grand Magus Telestra (Frost) Visual"] = {
47706,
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
["Telestra Clone Dies (Fire)"] = {
47711,
},
["Telestra Clone Dies (Frost)"] = {
47712,
},
["Telestra Clone Dies (Arcane)"] = {
47713,
},
["Telestra vuelve a aparecer"] = {
47714,
},
["Encantar plantilla"] = {
47715,
},
["Carga Cerveza Temible"] = {
47718,
},
["Extracción de Escarcha"] = {
47722,
47724,
50239,
},
["Pincho de hielo"] = {
47729,
56937,
441380,
441382,
441383,
441385,
},
["Gong Effect"] = {
47730,
},
["Chaotic Rift Summon Aura"] = {
47732,
47742,
},
["Ráfaga de energía caótica cargada"] = {
47737,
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
["Cerrar fallas"] = {
47745,
},
["Maldición de Jin'arrak"] = {
47746,
},
["Cargar fallas"] = {
47747,
},
["Escudo de falla"] = {
47748,
},
["Combinar partes del plano"] = {
47752,
},
["Disciplina de escudo"] = {
47755,
197045,
},
["Pozo de gravedad"] = {
47756,
47765,
79244,
79245,
79249,
79251,
79332,
79333,
83572,
83578,
89496,
92475,
95760,
132965,
175931,
175932,
186085,
225927,
225929,
225938,
246333,
246334,
246335,
246336,
246338,
246339,
249468,
395771,
396051,
396052,
396460,
396477,
396478,
1232394,
1255851,
1255854,
1255855,
1285488,
1285591,
1285594,
1285595,
1285630,
1285936,
1285937,
1285938,
},
["Dark Iron Light Aura, Blue"] = {
47759,
},
["Dark Iron Light Aura, Red"] = {
47760,
},
["Efecto de Pozo de gravedad"] = {
47764,
},
["Cosmetic - Gan'Jo Spirit Beam"] = {
47767,
},
["Headless Horseman Matron Quest Accepted"] = {
47768,
},
["Tirar dados"] = {
47770,
},
["Evento de matrona"] = {
47771,
},
["Headless Horseman - Quest Credit, 2"] = {
47775,
},
["Lanzar los huesos"] = {
47776,
95214,
},
["Quitar nieve"] = {
47778,
},
["Warsong Hold Teleport - Up To Top"] = {
47783,
},
["Warsong Hold Teleport - Down to Ground Level"] = {
47785,
},
["Distinción del Señor Supremo"] = {
47786,
47787,
},
["Espíritu guardián"] = {
47788,
48153,
97983,
122845,
255312,
289623,
289626,
1247928,
},
["Trampa Arcana"] = {
47789,
47790,
199765,
207137,
223784,
223785,
223787,
232986,
232987,
232988,
235914,
235917,
235922,
287411,
1238301,
},
["Lanzar pasajero"] = {
47792,
62324,
195628,
},
["Invocar gólem de guerra"] = {
47794,
},
["Limpieza fría"] = {
47795,
},
["War Golem Charge Credit"] = {
47797,
},
["Invocar restos de momia"] = {
47798,
},
["Cargar gólem de guerra"] = {
47799,
},
["Passenger Proxy Test"] = {
47803,
},
["Rabia impresionante"] = {
47806,
},
["Enfoque de sanación"] = {
47807,
},
["Mina terrestre Grito de Guerra"] = {
47839,
},
["Cosmetic - Purple Ghost Aura"] = {
47840,
},
["Sierra de carne"] = {
47849,
47909,
52054,
52055,
},
["Rayo de la Plaga"] = {
47850,
},
["Ruta de vuelo - Escudo de Tránsito a El Saliente Ámbar"] = {
47851,
},
["Ruta de vuelo - Escudo de Tránsito a Bastión Grito de Guerra"] = {
47852,
},
["Ruta de vuelo - Escudo de Tránsito a la Fortaleza Denuedo"] = {
47853,
},
["Velocidad superior"] = {
47898,
74256,
},
["Supersalud"] = {
47900,
},
["Vitalidad colmillarr"] = {
47901,
},
["Sangre y truenos"] = {
47902,
128206,
128207,
128210,
384277,
},
["Aceite de maná excepcional"] = {
47904,
},
["Invocar gólem de guerra cargado"] = {
47910,
},
["PEM"] = {
47911,
},
["You're a ...! (Parent)"] = {
47912,
},
["You're a...! (NPC)"] = {
47913,
55720,
55721,
55722,
55723,
55724,
55725,
55726,
55727,
},
["Montar sobre el zombi"] = {
47914,
},
["Hacer zombi de peste"] = {
47915,
},
["Combustible"] = {
47916,
99296,
443823,
456429,
456430,
},
["Control de tanque de asedio"] = {
47917,
47963,
},
["Llamar a trituradora de Xink"] = {
47919,
},
["Trituradora de Xink"] = {
47920,
},
["Lanzar hojas serradas"] = {
47921,
},
["Inmunidad de Martillo Furioso"] = {
47922,
},
["Aturdido"] = {
47923,
65918,
78320,
154403,
164106,
167327,
178556,
204833,
206361,
211328,
220876,
238574,
285248,
311225,
311722,
315207,
316482,
322663,
333930,
338719,
365127,
365472,
372162,
375320,
377605,
378144,
382437,
385486,
406276,
421159,
442293,
444416,
448977,
451984,
461005,
463855,
469959,
473338,
1214201,
1215194,
1220897,
1222735,
1222894,
1234701,
1235707,
1236587,
1240079,
1245280,
1254899,
1256130,
1283974,
1287544,
1287582,
1288328,
1289584,
1291560,
1291583,
1293856,
1297796,
1298568,
1304390,
1306221,
},
["You're NOT a ...! (Player)"] = {
47926,
},
["[DND] Force Response - Salute (2. Emote)"] = {
47928,
},
["[DND] Force Response - Salute (1. Target)"] = {
47933,
},
["[DND] Force Response - Salute (0. Aura)"] = {
47934,
},
["Destruir batería"] = {
47935,
},
["Púa de cristal"] = {
47936,
47941,
47942,
47943,
47944,
47947,
57067,
57616,
195320,
201953,
201959,
221312,
394037,
},
["Filo giratorio"] = {
47938,
227463,
227469,
227472,
227473,
285020,
416996,
416998,
417003,
429398,
1240684,
1240709,
},
["Recoger madera"] = {
47939,
66795,
160906,
161011,
275164,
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
140619,
200338,
200551,
200571,
224900,
},
["Rescatar a soldado malherido"] = {
47962,
},
["Equipo de reparación de emergencia"] = {
47966,
291601,
},
["Soldado rescatado"] = {
47967,
47968,
},
["¡Afina!"] = {
47969,
},
["Sangre de Loguhn"] = {
47970,
},
["The Liquid Fire of Elune: Blue Fire"] = {
47972,
},
["Baluarte del Señor de la Guerra"] = {
47975,
},
["Haz de conversión de la Plaga"] = {
47976,
},
["Escoba mágica"] = {
47977,
},
["Abrir jaula de Dun Argol"] = {
47978,
},
["Devolver pasajeros"] = {
47980,
},
["Taxi hipogrifo a Hibergarde"] = {
48013,
},
["Círculo demoníaco"] = {
48018,
60854,
62037,
104163,
149989,
227724,
227725,
227726,
227732,
237249,
268358,
1213640,
},
["Círculo demoníaco: Teletransporte"] = {
48020,
1213645,
1262866,
},
["Cristal de armonización de línea Ley"] = {
48021,
},
["Liberar alma"] = {
48022,
173803,
182355,
327185,
364592,
412592,
413009,
413032,
1314358,
},
["Montura del Jinete decapitado"] = {
48025,
},
["Elekk de guerra negro"] = {
48027,
},
["Reclusive Runemaster Quest Complete"] = {
48028,
},
["Foco de camarera"] = {
48032,
},
["Foco de la Camarera Negra"] = {
48033,
},
["Destruir estructura de Hibergarde"] = {
48034,
48035,
},
["Invocar a La Camarera"] = {
48041,
68270,
101286,
},
["Invocar a La Camarera Negra"] = {
48042,
68271,
101285,
},
["Orb Visual"] = {
48044,
},
["Usar cámara"] = {
48046,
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
["Imbuir ofrenda"] = {
48052,
},
["Frenar"] = {
48053,
99800,
},
["Start Gortok Event"] = {
48055,
},
["Espíritu de competición: participante (efecto)"] = {
48056,
},
["Espíritu de competición: ganador (efecto)"] = {
48057,
},
["Flor de cristal"] = {
48058,
},
["Colocar ofrenda"] = {
48059,
50564,
121172,
179799,
179800,
325839,
325842,
},
["Jin'arrak se alimenta"] = {
48060,
},
["Summon Offering Bunny"] = {
48061,
},
["Disfraz de sobrestante Runaférrea"] = {
48064,
},
["Vaina de semilla"] = {
48082,
},
["Raven Priest Visual"] = {
48083,
},
["Frío intenso"] = {
48094,
48095,
},
["Aliento de Fuego de cristal"] = {
48096,
57091,
},
["Calentamiento"] = {
48107,
158849,
195989,
200981,
201157,
224586,
224588,
308487,
346513,
423896,
},
["¡Buena racha!"] = {
48108,
371924,
},
["Nature's Swiftness Cooldown Reduction (Shaman)"] = {
48109,
},
["Pergamino de intelecto"] = {
48114,
},
["Pergamino de versatilidad"] = {
48116,
},
["Pergamino de regreso"] = {
48129,
48248,
60320,
60321,
60322,
60323,
60324,
60325,
60326,
60327,
60328,
60329,
60330,
60331,
60332,
60333,
60334,
60335,
},
["Respiración venenosa"] = {
48133,
59271,
63226,
63551,
144892,
454831,
454832,
470826,
470827,
1307204,
},
["Salpique de ácido"] = {
48136,
59272,
183401,
183407,
183417,
202447,
202448,
},
["Cannibalize Meat Visual"] = {
48141,
},
["Forgotten Aura"] = {
48143,
},
["Players Won - A - Summon Dark Iron Dwarf Plans"] = {
48145,
},
["Horseman's Conflagration Sound Throttle"] = {
48148,
},
["Horseman's Conflagration Sound"] = {
48149,
},
["Bunny Immolation"] = {
48150,
},
["Guardia cuervo"] = {
48154,
220982,
},
["Espíritu de competición: participante"] = {
48163,
},
["Espíritu de competición: ganador"] = {
48164,
},
["Fuego interno"] = {
48168,
165720,
423539,
423543,
423547,
427346,
427347,
428916,
428932,
429091,
429103,
429158,
429159,
430189,
444608,
1240031,
},
["Bendición de la Luz"] = {
48183,
54323,
71773,
71797,
182235,
182236,
220058,
241712,
286551,
334943,
1263768,
1278136,
1303796,
},
["Canal de Arugal"] = {
48185,
},
["Brewmaiden Despawn Control Aura"] = {
48186,
},
["You're a...! (Player Test #2)"] = {
48187,
},
["Frasco de añublo"] = {
48188,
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
178175,
268452,
268459,
289012,
290224,
323292,
1242597,
1271199,
},
["Fuego recto"] = {
48198,
},
["Encontrar zombi"] = {
48199,
},
["Aura de sanador"] = {
48200,
},
["Lanzar añublo"] = {
48201,
287540,
287541,
287542,
},
["Arugal Hulk Out Channel"] = {
48202,
},
["Kodo entregado"] = {
48203,
48204,
},
["Cerveza amarga"] = {
48208,
68272,
110168,
118256,
},
["Bomba de añublo"] = {
48211,
48212,
69582,
71088,
83021,
289897,
289898,
},
["Fuego de bruja vieja Desuelladragones"] = {
48213,
},
["Recoger muestras de energía"] = {
48218,
},
["Baraja de Pícaros"] = {
48221,
48234,
48235,
48236,
48238,
92241,
},
["Machacar"] = {
48222,
48223,
48224,
49639,
50234,
59330,
64146,
64147,
65038,
65201,
73166,
106382,
106384,
106385,
118573,
118576,
180183,
180184,
187819,
188081,
188887,
192373,
195350,
216348,
220626,
226287,
229024,
235935,
250685,
250686,
251450,
254093,
254094,
257254,
260282,
260508,
266288,
270818,
272348,
272746,
273664,
278193,
283604,
283606,
283609,
283610,
289906,
297301,
303165,
303820,
317027,
326399,
334961,
356888,
358784,
358968,
358969,
372056,
401361,
429021,
435794,
445879,
446131,
446136,
450100,
450101,
450102,
450103,
450104,
455975,
456649,
1213850,
1213852,
1213853,
1213854,
1215267,
1249707,
1258260,
1258264,
1258474,
1266814,
1266957,
1266964,
1266985,
1267026,
1320888,
1320889,
1328843,
},
["Ejecutar prisionero renegado"] = {
48227,
},
["Agarrar esqueleto"] = {
48232,
48285,
},
["Baraja de Espadas"] = {
48239,
48240,
48242,
48244,
92242,
},
["Tajo en la cabeza"] = {
48245,
},
["Bola llameante"] = {
48246,
},
["Tarot misterioso"] = {
48247,
},
["Lanzar cerveza de la Fiesta de la Cerveza"] = {
48249,
},
["Amago arriesgado"] = {
48250,
},
["Prototipo de Aguja neural"] = {
48252,
},
["Impacto de Prototipo de Aguja neural"] = {
48254,
},
["Rugido fulminador"] = {
48256,
59267,
183270,
241962,
253433,
253787,
330118,
},
["Runa de Asvior"] = {
48262,
},
["Veterano de la Tercera Guerra"] = {
48263,
316714,
},
["Runa de Ubbi"] = {
48264,
},
["Avance de la Muerte"] = {
48265,
124285,
245256,
311984,
343257,
441749,
441751,
441752,
},
["Preparativos para el ritual"] = {
48267,
459296,
},
["Contenedor de ratas"] = {
48268,
},
["Invocar a canalizadora ritual 1"] = {
48271,
},
["¡No dejes que se levanten!: Invocar rata"] = {
48272,
},
["Invocar a canalizadora ritual 2"] = {
48274,
},
["Invocar a canalizadora ritual 3"] = {
48275,
},
["Ritual de la espada"] = {
48276,
54148,
54159,
},
["Golpe ritual"] = {
48277,
48331,
59930,
},
["Velocidad de giro"] = {
48279,
},
["Lanzar arpón"] = {
48283,
48642,
51368,
59633,
76881,
99861,
195475,
197751,
209476,
292968,
294434,
298490,
298493,
343058,
354032,
354039,
},
["Lanzar esqueleto"] = {
48284,
},
["Tajo doloroso"] = {
48286,
224701,
},
["Mordedura poderosa"] = {
48287,
59840,
135340,
210575,
270595,
},
["Embate con maza"] = {
48288,
50731,
123649,
},
["Fusta del Embate"] = {
48290,
},
["Putrefacción fétida"] = {
48291,
59300,
193367,
204910,
204911,
228397,
228838,
232408,
},
["Tajo oscuro"] = {
48292,
169621,
193211,
247157,
},
["Cadena de Clamallamas"] = {
48293,
},
["Aterrar"] = {
48294,
48295,
59301,
59302,
193460,
193463,
193465,
193513,
},
["Controlar propagador de añublo"] = {
48296,
},
["Entregar riendas"] = {
48297,
49285,
},
["Fresh Remounts: Plague Spigot"] = {
48298,
},
["Fresh Remounts: Skeletal Warhorse Transform"] = {
48304,
},
["Gossip NPC Appearance - All, Spirit of Competition"] = {
48305,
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
334204,
},
["Haz del Escudo de Tránsito"] = {
48310,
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
["Hyena Stalking Search Periodic"] = {
48314,
},
["Hyena Stalking Search Effect"] = {
48315,
},
["Channel Spirit -> Ymiron"] = {
48316,
},
["Pesadilla"] = {
48319,
96670,
109955,
151174,
162802,
200180,
209769,
209911,
210314,
233168,
373391,
373394,
386648,
},
["Letrina"] = {
48321,
48339,
},
["Indispuesto"] = {
48323,
53017,
335738,
},
["Indispuesto II"] = {
48324,
},
["Invocar a Grom'thar el Portador del Trueno"] = {
48328,
},
["Crear grano ámbar"] = {
48330,
},
["Volverse mono"] = {
48332,
48333,
120210,
120213,
121513,
289050,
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
["Transitus Shield Beam Branch (L to R)"] = {
48344,
},
["Bombas de herrero de asedio"] = {
48345,
},
["A Means to an End: Summon Levine Family Termite"] = {
48346,
},
["Bombard the Ballistae: FX Master"] = {
48347,
},
["Exclamación de emoticono"] = {
48348,
},
["Punto de emoticono"] = {
48349,
},
["Bombard the Ballistae: Ballista Bow"] = {
48351,
},
["Bombard the Ballistae: Ballista Frame"] = {
48352,
},
["Bombard the Ballistae: Ballista Missile"] = {
48353,
},
["Bombard the Ballistae: Ballista Wheel"] = {
48354,
},
["Wintergarde Invisibility Type A"] = {
48355,
},
["See Wintergarde Invisibility"] = {
48356,
},
["Wintergarde Invisibility Type B"] = {
48357,
},
["See Wintergarde Invisibility Type B"] = {
48358,
},
["Pellejo bombona de Tua'kea"] = {
48359,
},
["Daño"] = {
48360,
106550,
250589,
326667,
332133,
},
["Helpless Wintergarde Villager Aggro Aura"] = {
48361,
48362,
},
["Rescatar a habitante"] = {
48363,
},
["Comandante de grifos de Hibergarde"] = {
48365,
},
["Árbol de vida"] = {
48371,
53691,
193180,
},
["Pinchar herida"] = {
48374,
70278,
81087,
175987,
184252,
191231,
222786,
},
["Transitus Shield Beam Branch (R to L)"] = {
48375,
},
["Arremetida con martillo"] = {
48376,
52773,
},
["Efecto pesadilla"] = {
48379,
},
["Fuente de espíritu"] = {
48380,
48381,
59320,
59321,
},
["Gruñido de letrina"] = {
48382,
},
["Crear haz de fuente de espíritu"] = {
48385,
},
["Invocar fuente de espíritu"] = {
48386,
},
["Transitus Shield Beam Impact Center"] = {
48387,
},
["Llamar a grifo de Hibergarde"] = {
48388,
},
["Soltar habitante"] = {
48397,
},
["Zanahoria pinchada en un palo"] = {
48401,
48534,
48556,
},
["Velocidad de cuervo"] = {
48403,
},
["Wintergarde Gryphon Station Marker"] = {
48404,
},
["Espíritu de competición"] = {
48406,
},
["Esencia de competición"] = {
48408,
},
["Detonación de runa"] = {
48416,
48419,
55030,
55031,
62526,
62527,
},
["Strip Detect Drakuru 04"] = {
48417,
},
["Termitas de la familia Levine"] = {
48427,
},
["Lanzar roca de hueso"] = {
48430,
},
["Llamas humeantes"] = {
48454,
48460,
288924,
},
["Agua de fuego de la boticaria"] = {
48455,
},
["Humo de trituradora"] = {
48456,
},
["Chispas de trituradora"] = {
48457,
},
["Shredder Sparks Periodic"] = {
48458,
},
["Shredder Aura"] = {
48471,
},
["Transform - Stabled Pet Appearance"] = {
48478,
},
["Antorcha verdeante"] = {
48481,
},
["Heridas infectadas"] = {
48484,
58180,
172733,
177144,
177335,
177336,
202214,
345208,
345209,
354571,
1259113,
},
["Marinero de cubierta del Embate: cubo de agua"] = {
48490,
},
["Disparar flecha mágica"] = {
48497,
48530,
},
["Transform - Valiance Keep Footman Spectator"] = {
48498,
},
["Eclipse (solar)"] = {
48517,
},
["Eclipse (lunar)"] = {
48518,
},
["Sinner's Folly Fire Bunny: Periodic Fire Aura"] = {
48522,
},
["Montar sobre trituradora"] = {
48533,
60944,
65765,
},
["Cortocircuito"] = {
48548,
51832,
52177,
61513,
65865,
257879,
266031,
266032,
266034,
267068,
267069,
277318,
277334,
277338,
291169,
299822,
300879,
301155,
301158,
361544,
397918,
430120,
474487,
474490,
474492,
1299991,
},
["Cenizas de Vordrassil"] = {
48549,
},
["Invocar espíritu de Ursoc"] = {
48550,
},
["Martillo de tormenta vengativo"] = {
48551,
48552,
48553,
},
["Látigo rompecielos"] = {
48555,
},
["Retroceso"] = {
48558,
138619,
165566,
284516,
370291,
370292,
},
["Shadowfury Visual"] = {
48582,
},
["Golpe pétreo"] = {
48583,
126218,
317877,
419846,
},
["Invocar invocador de espíritu vengador"] = {
48586,
48587,
48588,
48589,
},
["Espíritus vengadores"] = {
48590,
},
["Periodic Heal Full Health Self"] = {
48591,
},
["Invocar espíritu vengador"] = {
48592,
48593,
},
["Invocar a Clamallamas"] = {
48595,
},
["Espíritu muere"] = {
48596,
},
["Ride Flamebringer Cue"] = {
48598,
},
["Runa de vinculación"] = {
48599,
48601,
},
["Montar sobre Clamallamas"] = {
48600,
},
["Hierro de marcar del sumo ejecutor"] = {
48603,
},
["Revolucionar"] = {
48604,
293930,
293938,
299588,
367561,
434415,
446764,
450453,
453617,
468246,
472457,
1260647,
},
["Flamebringer Summon Cue"] = {
48606,
},
["Entregar trituradora"] = {
48610,
},
["Invocar a fantasma Dalronn"] = {
48612,
},
["Invocar fantasma de Skarvald"] = {
48613,
},
["Tortura al torturador: impacto de hierro de marcar del sumo ejecutor"] = {
48614,
},
["Esencia obsidiana"] = {
48616,
},
["Desaparición de trituradora"] = {
48617,
289361,
},
["Log Ride Alliance 01"] = {
48621,
},
["Alliance Log Ride 01 Begin"] = {
48622,
},
["Birth Dead Visual"] = {
48624,
},
["Recolectando mena extraña"] = {
48625,
},
["Summon Gauntlet Mobs Periodic"] = {
48630,
59275,
},
["Summon Ymirjar Warrior - W"] = {
48631,
48632,
},
["Summon Ymirjar Harpooner - W"] = {
48633,
},
["Summon Ymirjar Harpooner - E"] = {
48634,
},
["Summon Ymirjar Witch Doctor - W"] = {
48635,
},
["Summon Ymirjar Witch Doctor - E"] = {
48636,
},
["Launch Harpoon Trigger"] = {
48641,
},
["Pet Toy - Fetch Stick - Change Action Trigger"] = {
48646,
},
["Espejo mágico de alma en pena"] = {
48648,
48679,
},
["Pet Toy - Fetch Stick - Come Here"] = {
48649,
},
["Pet Toy - Fetch Ball- Throw Ball"] = {
48650,
173368,
173388,
173409,
},
["Invocar al caballo de Ducal"] = {
48651,
},
["Ducal's Horse Trigger"] = {
48652,
},
["Horse Trigger - NPC"] = {
48653,
},
["The Perfect Dissemblance: Summon Priest's Footman"] = {
48654,
},
["The Perfect Dissemblance: Summon Player's Footman & Credit Credit"] = {
48655,
},
["Aceite ardiente"] = {
48677,
48764,
125427,
125428,
126528,
132737,
262612,
278119,
295347,
417499,
417500,
464973,
},
["Montar caballo de Ducal"] = {
48678,
},
["Invocar a huargen de Arroyoplata"] = {
48681,
},
["Escape from Silverbrook - Periodic Dummy"] = {
48682,
},
["Escape from Silverbrook Periodic"] = {
48683,
},
["Imbuir poder"] = {
48685,
300968,
},
["Aliento de deflagración sangrienta"] = {
48686,
56840,
},
["The Perfect Dissemblance: Quest Completion Script"] = {
48692,
},
["The Perfect Dissemblance: Quest Completion"] = {
48693,
},
["Estado de imbuir escudo de poder"] = {
48695,
},
["Invocar espíritu de competición"] = {
48704,
},
["Pet Toy - Fetch Stick - Has Stick"] = {
48708,
},
["Spirit of Competition Despawn Control Aura"] = {
48709,
},
["Invocar a explorador de la Alianza liberado"] = {
48710,
},
["Resguardo destructivo"] = {
48711,
},
["Vara de coacción"] = {
48712,
},
["Forzado"] = {
48714,
},
["Invocar esqueleto en llamas"] = {
48715,
},
["Invocar ensamblaje en llamas"] = {
48718,
},
["Correa de cuerda de mascota"] = {
48722,
},
["The Denouncement: Commander Jordan Kill Credit"] = {
48723,
},
["The Denouncement: Commander Jordan On Death"] = {
48724,
},
["The Denouncement: Lead Cannoneer Zierhut Kill Credit"] = {
48725,
},
["The Denouncement: Lead Cannoneer Zierhut On Death"] = {
48726,
},
["The Denouncement: Blacksmith Goodman Kill Credit"] = {
48727,
},
["The Denouncement: Blacksmith Goodman On Death"] = {
48728,
},
["The Denouncement: Stable Master Mercer Kill Credit"] = {
48729,
},
["The Denouncement: Stable Master Mercer On Death"] = {
48730,
},
["Buscabot de Quartoflash"] = {
48731,
},
["Explosión de mina"] = {
48732,
},
["Pulso destructivo"] = {
48733,
},
["Bombardeo destructivo"] = {
48734,
},
["Potencia de Resguardo destructivo"] = {
48735,
},
["Robot de repuesto"] = {
48737,
},
["Apaga a pisotones la runa nigromántica"] = {
48738,
},
["Primer interviniente Aleta Invernal"] = {
48739,
},
["Dejar dinamita"] = {
48740,
},
["Colocando bomba"] = {
48741,
240502,
240697,
342679,
},
["Explosión de Mina de Hibergarde"] = {
48742,
},
["Upper Wintergarde Mine Credit"] = {
48744,
},
["Lower Wintergarde Mine Credit"] = {
48745,
},
["Activar mina superior"] = {
48746,
},
["Activar mina inferior"] = {
48747,
},
["Absorber imagen"] = {
48748,
},
["Alliance Log Ride Begin"] = {
48749,
},
["Imagen de necrólito de las profundidades ardientes"] = {
48750,
},
["Log Ride Alliance 00"] = {
48751,
},
["Pesca de osos"] = {
48752,
224216,
245603,
249045,
},
["A Fall from Grace: Bell Rung Dummy Aura"] = {
48753,
},
["Teleport to Nexus Rings DND"] = {
48755,
},
["A Fall from Grace: Ring Kissed Dummy Aura"] = {
48756,
},
["A Fall from Grace: Summon High Abbot Landgren"] = {
48757,
},
["Invocar objetivo de pesca"] = {
48758,
224214,
},
["A Fall from Grace: Bunny Force Cast"] = {
48759,
},
["Teleport to Coldarra DND"] = {
48760,
},
["Imagen del sacerdote cuervo Escarlata"] = {
48761,
48763,
},
["A Fall from Grace: Scarlet Raven Priest Image - Master"] = {
48762,
},
["A Fall from Grace: Quest Completion"] = {
48765,
},
["A Fall from Grace: Quest Completion Script"] = {
48769,
},
["Visión de Serinar"] = {
48770,
},
["A Fall from Grace: Kill Credit"] = {
48771,
},
["Eliminar disfraz y vista de Serinar"] = {
48772,
},
["A Fall from Grace: High Abbot Ride Vehicle"] = {
48773,
},
["A Fall from Grace: Quest Accept"] = {
48774,
},
["Haz sanador"] = {
48775,
98319,
98320,
98321,
98325,
98326,
98327,
261540,
262631,
},
["Destrero de la muerte de Acherus"] = {
48778,
445194,
},
["Iniciar trituradora"] = {
48779,
},
["Fuego pequeño"] = {
48780,
151561,
174148,
},
["Neltharion's Flame Fire Bunny: Periodic Fire Aura"] = {
48786,
},
["Llama de Neltharion"] = {
48790,
},
["Misil helechil"] = {
48791,
},
["Entereza ligada al hielo"] = {
48792,
58130,
58837,
66023,
292152,
},
["Fern Feeder Missile Effect"] = {
48793,
},
["Lanzar red"] = {
48794,
54997,
66474,
77682,
118558,
122254,
127667,
127668,
133308,
138436,
204790,
213977,
274502,
298559,
343565,
373484,
374860,
385850,
385851,
390883,
390888,
399228,
401380,
1250929,
1258139,
},
["Fern Feeder Visual"] = {
48795,
},
["Wintergarde Invisibility Type C"] = {
48796,
},
["See Wintergarde Invisibility Type C"] = {
48797,
},
["Invisible Stalker Fern Feeder Missile"] = {
48798,
},
["Invisible Stalker Fern Feeder Missile Effect"] = {
48799,
},
["Inyector de sanación rúnica"] = {
48807,
67489,
},
["Muerte vinculante"] = {
48808,
},
["Vida vinculadora"] = {
48809,
},
["Desaparición de alma olvidada"] = {
48811,
},
["Renovar hostigador"] = {
48812,
},
["Kill Credit"] = {
48813,
51111,
52030,
52039,
52220,
52224,
52228,
52253,
52346,
52590,
52675,
52680,
53101,
55960,
59591,
59876,
60040,
60042,
63566,
64096,
64506,
65184,
66028,
66788,
67776,
68331,
68663,
70010,
70582,
70584,
70615,
71012,
71451,
73118,
74898,
75081,
75385,
75515,
76131,
77422,
77550,
77572,
77683,
78014,
78108,
78282,
78304,
78513,
83996,
84187,
84196,
84203,
84345,
84565,
85362,
85363,
85364,
85366,
85595,
85946,
88127,
88241,
88266,
88270,
88617,
88618,
88817,
88818,
89096,
89179,
89193,
89324,
89407,
89563,
89576,
89694,
90430,
91122,
91883,
92273,
92274,
92312,
92327,
92344,
92439,
92611,
93062,
93107,
93694,
94439,
94534,
94671,
97409,
97663,
97929,
97938,
98157,
98436,
98548,
98824,
99065,
102384,
102469,
102725,
102732,
102772,
102786,
102932,
103449,
103746,
103810,
104326,
104902,
104983,
105189,
105675,
106032,
106033,
106482,
106703,
118567,
125462,
142678,
149127,
151734,
151840,
151843,
153416,
153806,
153983,
153984,
153988,
153989,
154332,
154371,
155384,
155820,
156146,
156223,
156285,
156517,
156534,
156544,
156630,
156672,
156684,
156701,
156702,
156762,
156836,
156851,
156903,
157468,
157469,
157470,
157471,
157934,
158610,
159732,
160075,
161430,
161431,
162528,
162885,
162886,
162990,
165211,
165238,
167803,
169852,
176096,
177209,
177210,
177274,
177717,
177718,
180316,
181016,
181256,
181385,
183970,
185154,
185427,
185711,
186259,
186261,
186485,
188445,
188662,
188731,
189528,
189529,
189530,
191680,
197329,
197423,
198244,
198514,
198548,
199643,
199679,
202320,
202322,
202412,
202525,
202529,
202684,
203758,
204252,
204327,
205512,
206723,
207800,
207893,
209825,
209918,
210017,
210019,
210020,
210520,
211567,
211635,
212771,
213381,
216244,
224658,
228873,
228885,
228897,
229085,
229113,
229484,
229551,
229648,
229825,
229972,
229973,
230365,
230380,
230675,
230863,
230864,
230865,
230972,
231247,
231373,
231800,
231906,
232615,
232779,
232888,
233082,
233083,
233084,
233085,
233086,
233088,
233121,
233123,
233156,
233330,
233456,
233483,
234088,
234198,
234215,
234218,
234306,
234520,
234614,
239394,
239488,
240221,
240233,
240601,
242120,
242158,
242986,
243063,
243334,
243344,
243370,
243371,
243381,
243636,
243684,
244023,
244077,
244175,
244178,
244179,
244308,
244500,
244516,
254102,
254836,
254982,
298706,
298994,
357679,
358737,
359007,
359440,
360564,
360773,
360974,
361507,
361534,
361537,
361578,
361617,
361619,
363005,
364457,
364597,
364598,
364600,
364601,
365906,
365917,
369381,
369383,
369825,
369867,
370334,
370809,
372346,
372507,
372673,
372678,
372709,
372732,
372744,
372804,
373653,
373654,
376307,
376309,
377134,
377769,
377975,
384166,
387271,
387345,
387351,
387353,
392816,
395611,
396618,
396725,
397369,
397533,
398262,
398920,
398921,
404143,
405456,
407093,
414290,
414294,
420802,
421525,
426338,
428380,
431604,
433217,
438574,
438575,
447067,
447081,
447110,
456372,
456373,
456374,
456375,
456376,
456377,
456378,
456380,
456381,
456383,
456384,
456385,
456386,
456387,
456388,
1214460,
1214462,
1214925,
1219013,
1219360,
1224907,
1225345,
1225767,
1227170,
1227609,
1228054,
1232985,
1233378,
1237706,
1240873,
1240880,
1241265,
1245684,
1245686,
1245703,
1249396,
1249485,
1249617,
1250310,
1259238,
1260043,
1267119,
1270270,
1280063,
1280922,
1285209,
1285212,
1287692,
1293378,
1295153,
},
["Ver la Puerta de la Muerte"] = {
48814,
},
["Crear elixir de hierba tiniebla"] = {
48828,
},
["Forgotten Peasant Credit"] = {
48829,
},
["Forgotten Rifleman Credit"] = {
48830,
},
["Forgotten Knight Credit"] = {
48831,
},
["Forgotten Captain Credit"] = {
48832,
},
["Renovar infantería"] = {
48845,
},
["Furia feral"] = {
48848,
144865,
324835,
324836,
327144,
327146,
},
["Rugido aterrador"] = {
48849,
59422,
143426,
380730,
1245765,
1254373,
},
["Mordedura vengativa"] = {
48850,
},
["Golpe de tumba"] = {
48851,
48852,
59079,
59080,
},
["Puridad sanadora"] = {
48855,
},
["Tajo múltiple"] = {
48856,
272172,
},
["High Commander Halford Wyrmbane: Westguard Keep to Wintergarde Keep Taxi"] = {
48862,
},
["Hate Monster (Spar Buddy)"] = {
48863,
},
["Aura de los Olvidados"] = {
48864,
},
["Gracia perfumada"] = {
48865,
},
["Canción de Orik"] = {
48866,
},
["Zarandeo enajenado"] = {
48867,
},
["Presteza de Clamacielos"] = {
48868,
48874,
},
["Venganza de Bambina"] = {
48869,
},
["Summon Draknid Spiders Trigger"] = {
48870,
},
["Tajo desgarrador"] = {
48873,
153897,
160092,
166185,
167815,
272106,
272273,
341827,
341833,
369408,
388377,
390194,
396641,
412505,
418624,
1233587,
1290138,
},
["Marca de bestia"] = {
48876,
48877,
59233,
59237,
},
["Tajo penetrante"] = {
48878,
},
["Llave de trituradora reformada"] = {
48881,
},
["Espíritus redimidos"] = {
48882,
},
["Bola de canela de piroexplosión"] = {
48889,
},
["C.H.U.C.H.E.G."] = {
48890,
},
["Caramelo de menta refrescante"] = {
48891,
},
["Caramelo masticable vil"] = {
48892,
},
["Humo azul"] = {
48901,
},
["Runed Giant Run Pulse"] = {
48903,
},
["Runed Giant Run Pulse Effect"] = {
48904,
},
["Who Are They: Cast from Questgiver"] = {
48917,
},
["Sobre muro de geists"] = {
48918,
},
["Salto de muro de geists"] = {
48919,
},
["Mordedura dolorosa"] = {
48920,
173240,
221139,
279362,
300856,
1214068,
},
["Caminar por muro de geists"] = {
48930,
},
["Zhebra presta"] = {
48954,
49322,
},
["Efecto de invocación de Recluta a un amigo"] = {
48955,
},
["Horde Log Ride 01 Begin"] = {
48960,
},
["Log Ride Horde 00"] = {
48961,
},
["Ember Bolt Periodic"] = {
48964,
},
["Llamada del Portaocaso"] = {
48966,
48967,
48968,
48969,
48970,
48971,
48973,
140453,
},
["Descarga de ascuas"] = {
48972,
},
["Quemar cadáver"] = {
48974,
58515,
85555,
136711,
151807,
155377,
155379,
155731,
170933,
180071,
252452,
443881,
},
["Lanzar hoja serrada"] = {
48984,
},
["Sonrisa radiante"] = {
49007,
},
["Asolar"] = {
49020,
56061,
67725,
72360,
137747,
148785,
149312,
159335,
171715,
171716,
185173,
196316,
204042,
222024,
276113,
283520,
283521,
295604,
325461,
445507,
1215568,
1264082,
1264084,
1293553,
1293554,
1293555,
1293556,
1293557,
1293558,
},
["Fauces rabiosas"] = {
49021,
},
["trapdooropen"] = {
49022,
},
["Arma de runa danzante"] = {
49028,
81256,
192566,
377671,
1237032,
1237128,
1264353,
},
["trapdoorclose"] = {
49030,
},
["Self Destruct Effect"] = {
49033,
},
["Exánime nato"] = {
49039,
50397,
287081,
},
["Expulsar maestro"] = {
49057,
},
["Ataque de robot cohete"] = {
49058,
},
["Horde, Hate Monster (Spar Buddy) (>30% Health)"] = {
49059,
},
["Sermón de Hallard"] = {
49061,
49062,
},
["Prender combustible"] = {
49063,
135862,
135868,
135872,
},
["Invocar necrófago gélido"] = {
49068,
},
["Controlar tanque de vapor"] = {
49078,
},
["Invocar nube de humo"] = {
49079,
},
["Inferno rubí"] = {
49080,
49426,
},
["Soltar soldado"] = {
49081,
},
["Aparición de Ametrallar inferno rubí"] = {
49082,
},
["Ruby Inferno Strafe Effect"] = {
49083,
},
["Venture Straggler Credit"] = {
49093,
},
["Experiencia extracorporal"] = {
49097,
},
["Grizzly Hills - Quest - Arugal Teleport Back"] = {
49098,
},
["Invocar cadáver de trol fétido"] = {
49103,
},
["Invocar cadáver descomunal"] = {
49104,
},
["Invocar taumaturgo umbrío resucitado"] = {
49105,
},
["Vehículo: fusible de cabeza explosiva"] = {
49107,
},
["Soltar gnomo"] = {
49109,
},
["Dejar descombobulador de la Plaga"] = {
49114,
},
["Sobrecarga gnoma"] = {
49117,
},
["Gnomoplosión"] = {
49118,
},
["Rayo de Fuego"] = {
49119,
170509,
184699,
246536,
419300,
420234,
421398,
423258,
423649,
423653,
423656,
428886,
1291473,
},
["Plague Wagon Credit"] = {
49122,
},
["Plague Wagon Kill Credit"] = {
49123,
},
["Test Quest Credit - Exit Vehicle Spell"] = {
49124,
},
["Infectar trol"] = {
49125,
},
["Levantar necrófago"] = {
49126,
217050,
217069,
},
["Canal de evento de Arugal"] = {
49128,
},
["Arugal Rotation Channel"] = {
49129,
},
["Arugal Event Invisibility"] = {
49130,
},
["Out of Body Experience Quest Credit"] = {
49131,
},
["Ember Flame (Burning Corpse)"] = {
49132,
},
["Despawn Passengers 2, 3, 4"] = {
49133,
},
["Dardo sedante"] = {
49134,
286378,
465183,
468009,
474272,
1217095,
1292893,
1293370,
1293459,
1293461,
},
["Tatjana Ping"] = {
49135,
},
["Montar sobre caballo de Tatjana"] = {
49138,
},
["Tatjana's Horse Exit Spell"] = {
49159,
},
["Invocar a Tatjana"] = {
49162,
},
["Inestabilidad perpetua"] = {
49163,
459376,
459461,
},
["Licantropía"] = {
49170,
},
["Inestabilidad violenta"] = {
49171,
},
["Espíritu lobo"] = {
49172,
49173,
49180,
},
["Montar sobre cabeza explosiva con propulsión a cohete"] = {
49177,
},
["Invocar a manipulador de cristal"] = {
49179,
},
["Fusible de cabeza explosiva"] = {
49181,
},
["Explosión aullante"] = {
49184,
53536,
61061,
61066,
79896,
107116,
165740,
172750,
237680,
283498,
283501,
310386,
314864,
315937,
316800,
},
["Ametralladora de la Séptima Legión"] = {
49190,
49191,
},
["Draco abisal vengativo"] = {
49193,
},
["Flecha rubí"] = {
49197,
},
["Ruby Arrow Periodic"] = {
49199,
},
["Invocar gárgola"] = {
49206,
52602,
61777,
317250,
1242147,
},
["Defending Wyrmrest Temple: Summon Wyrmrest Defender"] = {
49207,
},
["Aparición de ametrallamiento de Llama de ascuas"] = {
49209,
},
["Ember Flame Strafe Effect"] = {
49210,
},
["Llama de ascuas"] = {
49211,
},
["Defending Wyrmrest Temple: Character Script Cast From Gossip"] = {
49213,
},
["Autodestruir"] = {
49215,
49216,
185149,
},
["Iniciar secuencia de autodestrucción"] = {
49218,
},
["Crear aire eterno"] = {
49234,
},
["Explosión rubí"] = {
49241,
},
["Crear fuego eterno"] = {
49244,
},
["Crear agua eterna"] = {
49245,
},
["Crear sombra eterna"] = {
49246,
},
["Crear vida eterna"] = {
49247,
},
["Crear tierra eterna"] = {
49248,
},
["Desmontar"] = {
49249,
162175,
162570,
164493,
165505,
175755,
215641,
226801,
316404,
371419,
377042,
413418,
442986,
443007,
443012,
473551,
1246642,
1258776,
1294988,
},
["Eyectar cabeza explosiva"] = {
49251,
},
["Fundir cobalto"] = {
49252,
},
["Montura de defensor del Reposo del Dragón"] = {
49256,
},
["Alianza del barco al torpedo"] = {
49257,
},
["Fundir saronita"] = {
49258,
},
["Desaparición de piloto"] = {
49259,
},
["Bajar pasajero"] = {
49261,
50077,
50078,
50079,
50080,
50081,
},
["Warhead Eject Kill Credit"] = {
49262,
},
["Velocidad llameante"] = {
49264,
57092,
66179,
101483,
108843,
116592,
126305,
255718,
307055,
389178,
},
["Colgar zanahoria silvestre"] = {
49266,
},
["Mount Mustang Cue"] = {
49267,
},
["Montar caballo mesteño de las Tierras Altas"] = {
49282,
},
["Pasajero de grifo de Hibergarde"] = {
49288,
},
["Invocar coche de carreras triturador"] = {
49289,
},
["Explosión de torpedo"] = {
49290,
},
["Corrupción rubí"] = {
49292,
101732,
},
["Golpe con el coche de carreras"] = {
49293,
},
["Slam to ME"] = {
49294,
49298,
},
["Golpe de embate"] = {
49296,
},
["Golpe con cohete del coche"] = {
49297,
},
["Racer Slam, find Target"] = {
49299,
},
["Racer Slam Hit Destination"] = {
49302,
},
["Vuelo + velocidad"] = {
49303,
},
["Invocar nigromante gélido"] = {
49304,
},
["Teleport to Boss 1 DND"] = {
49305,
},
["Regeneración de maná total"] = {
49307,
},
["Utgarde Pinnacle Guantlet Reset Check"] = {
49308,
},
["Proximity Mine Visual"] = {
49310,
},
["Proximity Mine Pulse Visual"] = {
49311,
},
["Domesticar colmipala"] = {
49312,
},
["Proximity Mine Area Aura"] = {
49313,
},
["Defensor del Reposo del Dragón invocado"] = {
49314,
},
["Cañón de hielo"] = {
49315,
49316,
},
["Players Won - H - Summon Dark Iron Dwarf Plans"] = {
49318,
},
["Asustar a caballo mesteño de las Tierras Altas"] = {
49319,
},
["Remove Proximity Visual Aura"] = {
49320,
},
["Explosión de mina de proximidad"] = {
49321,
156380,
},
["Highland Mustang Spooking Credit"] = {
49323,
},
["Racer Slam Hit (Timing Missile)"] = {
49324,
},
["Racer Slam, resolve"] = {
49325,
},
["Racer Slam, death scene: Driver"] = {
49326,
},
["Racer Slam, death scene: debris"] = {
49327,
},
["Racer Slam, death scene, Driver Over"] = {
49328,
},
["Invocar agresor necrófago gélido"] = {
49329,
},
["Detonar mina"] = {
49330,
440519,
},
["Cabeza explosiva buscando mina"] = {
49332,
},
["Prisión de hielo"] = {
49333,
69708,
69769,
250898,
454786,
454787,
},
["Cannibalize Visual"] = {
49334,
},
["Wyrmrest Defender version 2: Transform into Dragon form"] = {
49335,
},
["Racer Slam, death scene: car flip"] = {
49336,
},
["Racer Slam, death scene: car flip Parent"] = {
49337,
},
["Racer Slam, death scene: car flip fire"] = {
49338,
},
["Horde Kill Credit Torpedo"] = {
49340,
},
["Frost Breath Strafe"] = {
49343,
99745,
},
["Llamar a draco esmeralda"] = {
49345,
},
["Silla de draco esmeralda"] = {
49346,
},
["Plantar bellota rubí"] = {
49349,
},
["Mando de coche de carreras triturador"] = {
49352,
},
["Racer Slam, death scene: car flip Get Dest"] = {
49353,
},
["Proc de Inestabilidad perpetua"] = {
49355,
},
["Descomponer carne"] = {
49356,
320390,
327548,
327549,
327550,
327551,
},
["Transformación de montura de la Fiesta de la Cerveza"] = {
49357,
},
["Teletransporte a: Rocal"] = {
49358,
},
["Teletransporte a: Theramore"] = {
49359,
292018,
},
["Portal: Theramore"] = {
49360,
121858,
},
["Portal: Rocal"] = {
49361,
121856,
},
["Efecto de Portal: Theramore"] = {
49362,
},
["Efecto de portal: Rocal"] = {
49363,
},
["Volver a la tierra"] = {
49364,
85390,
85454,
85456,
},
["Desestabilizar Santuario de Dragones Azur"] = {
49367,
},
["Racer Slam, death scene, Summon Driver and Flames"] = {
49368,
},
["Wyrmrest Defender: Destabilize Azure Dragonshrine Effect"] = {
49370,
},
["Mística del corazón"] = {
49372,
},
["Kodo de montar de la Fiesta de la Cerveza"] = {
49378,
},
["Gran kodo de la Fiesta de la Cerveza"] = {
49379,
},
["Coche teledirigido (rojo) Mirar y Pacificar"] = {
49384,
},
["Canjeo de vales de la Fiesta de la Cerveza"] = {
49387,
},
["Cabeza explosiva goblin"] = {
49389,
},
["Skeleton Invis"] = {
49399,
},
["Invocar esqueleto de jugador"] = {
49400,
},
["Lanzar bola de nieve"] = {
49404,
56753,
128173,
145361,
175261,
175262,
191476,
275631,
383353,
383354,
385143,
1235404,
},
["Invader Taunt Trigger"] = {
49405,
},
["Invader Taunt Effect"] = {
49406,
},
["Estado de poder Arcano"] = {
49411,
},
["Generic Quest Invisibility 1"] = {
49414,
163465,
382756,
},
["Generic Quest Invisibility 2"] = {
49415,
},
["Generic Quest Invisibility Detection 1"] = {
49416,
},
["Generic Quest Invisibility Detection 2"] = {
49417,
},
["Ride Emerald Drake Que"] = {
49427,
},
["Controlar perro"] = {
49428,
},
["Force Cast Control Dog"] = {
49429,
},
["Skeleton Summon Cue"] = {
49430,
},
["Ride Skeleton Cue"] = {
49433,
},
["Montar sobre esqueleto"] = {
49434,
},
["Racer Slam, death: root and pacify"] = {
49439,
},
["Racer Slam, Slamming"] = {
49440,
},
["Contador de muertes del coche"] = {
49444,
},
["Restablecer contador de muertes"] = {
49446,
},
["Red wolvar"] = {
49453,
},
["Summon Invader A"] = {
49456,
},
["Summon Invader B"] = {
49457,
},
["Summon Invader C"] = {
49458,
},
["Ride Amber Drake Que"] = {
49459,
},
["Silla de montar de draco ámbar"] = {
49460,
},
["Llamar a draco ámbar"] = {
49461,
},
["Llamar a draco rubí"] = {
49462,
},
["Ride Ruby Drake Que"] = {
49463,
},
["Silla de draco rubí"] = {
49464,
},
["Mole Machine Portal Schedule"] = {
49466,
},
["Usar control remoto de Cerveza Temible"] = {
49468,
},
["Summon Mole Machine Hearth PoV Bunny"] = {
49469,
},
["Beber café"] = {
49472,
1224602,
1224604,
},
["Mole Machine Hearth Aura Already Porting"] = {
49476,
},
["Mole Machine Port to Hearth"] = {
49493,
},
["Volver a estar sobrio"] = {
49494,
177784,
217236,
},
["Alliance Kill Credit Torpedo"] = {
49510,
},
["Gryphon Taxi to Stars' Rest"] = {
49511,
},
["Coche teledirigido (cualquiera) Mirar, Vibración"] = {
49516,
},
["Maldición de vida"] = {
49527,
59972,
83562,
},
["Salva de las Sombras"] = {
49528,
59973,
85482,
102992,
148515,
148516,
165418,
222939,
242469,
270930,
270931,
270932,
1305982,
1305983,
},
["Fatalidad súbita"] = {
49530,
81340,
461135,
},
["Ojos de águila"] = {
49546,
},
["Minipistola de Hibergarde"] = {
49547,
},
["Rayo de hielo"] = {
49549,
59211,
299748,
299801,
398874,
},
["Llamar a soldado malherido"] = {
49550,
},
["Agro de necrófago descerebrado"] = {
49552,
49553,
},
["Invocar a soldado malherido"] = {
49554,
},
["Explotar cadáver"] = {
49555,
49618,
59807,
59809,
},
["Recoger a soldado malherido"] = {
49556,
},
["Ping Rifleman"] = {
49557,
},
["Elixir de sangre de huargo"] = {
49559,
},
["Transformación de huargen"] = {
49561,
81908,
84798,
189626,
199240,
199241,
199256,
204638,
249098,
304954,
},
["Mudas de pelo de garfacielo"] = {
49566,
},
["Atracción letal"] = {
49575,
49576,
51399,
53276,
55719,
57602,
57603,
57604,
61094,
64429,
64430,
64431,
66017,
70564,
75814,
79894,
99123,
101397,
101987,
113021,
117757,
117758,
136934,
143403,
143404,
143405,
168562,
168563,
191650,
214455,
228348,
243487,
243912,
246250,
247679,
278284,
282126,
284345,
284346,
311977,
313629,
313636,
313641,
313642,
359098,
361126,
397224,
397225,
397226,
404852,
404854,
463847,
463848,
463849,
464609,
1233502,
1265009,
1265014,
1265314,
},
["El Círculo de la Vida: Invocar a garfacielo reencarnado"] = {
49581,
},
["Comandante de ametralladora"] = {
49584,
},
["Semillas de cólera de la naturaleza"] = {
49587,
},
["Toque de vida"] = {
49617,
},
["That Which Creates Can Also Destroy: Target Banish"] = {
49620,
},
["Efervescencia"] = {
49623,
},
["Bengala de Valiente"] = {
49625,
},
["Bengala de Sargento"] = {
49634,
},
["Trapper Force Reaction"] = {
49640,
},
["Grifo del Embate"] = {
49641,
},
["Riendas de grifo del Embate"] = {
49642,
},
["Runa de guardián"] = {
49643,
},
["Golpe de guardián"] = {
49644,
119843,
},
["Presencia de Yogg Saron"] = {
49646,
},
["Invocar fisura"] = {
49648,
},
["Summon Fissure Effect"] = {
49649,
},
["Fisura"] = {
49656,
76785,
76786,
161596,
161597,
161598,
161600,
161605,
162404,
162406,
192522,
193238,
193355,
213214,
213217,
213219,
248583,
364380,
381405,
381440,
381446,
381454,
381597,
381679,
406484,
},
["Shadow Portal Visual"] = {
49666,
433713,
},
["Explosión de falla"] = {
49667,
83992,
93019,
329256,
329458,
329459,
335013,
355306,
355307,
355308,
362841,
},
["Invocar maligno de las Sombras"] = {
49671,
},
["BOTM - Vendor - Transform - Alliance"] = {
49672,
},
["BOTM - Vendor - Transform - Horde"] = {
49673,
},
["Filacteria de Thel'zan"] = {
49674,
},
["Pisotón pétreo"] = {
49675,
306203,
338863,
},
["Puño pétreo"] = {
49676,
338858,
342425,
342599,
357218,
1237071,
},
["Zapatos para vestido"] = {
49677,
},
["Cadena de arpón"] = {
49679,
49682,
49683,
49684,
},
["Vehículo de luchador de Conquista del Invierno"] = {
49680,
},
["Wintergrasp Vehicle 2"] = {
49681,
},
["Mystery of the Infinite: Script Effect Player Cast Mirror Image"] = {
49686,
},
["Traca de cohetes"] = {
49687,
},
["Cañón frontal"] = {
49691,
49692,
49693,
},
["Invocar filacteria de Thel'zan"] = {
49695,
},
["Infected (Visual Only) (Through Death)"] = {
49702,
},
["Cosmetic: Arcane Barrage"] = {
49705,
},
["Cosmetic: Arcane Barrage Impact"] = {
49706,
},
["Veneno inestable"] = {
49709,
160642,
423522,
1301476,
1301478,
1301481,
1301484,
},
["Proc de arma sombría"] = {
49713,
},
["Napalm"] = {
49714,
49716,
53420,
66186,
66195,
147136,
159100,
159315,
164788,
164789,
164790,
164879,
164882,
168126,
280140,
280142,
},
["Arma oscura"] = {
49715,
},
["Puño de runa"] = {
49717,
},
["Wintergrasp Vehicle (Bomber)"] = {
49719,
},
["Toque helado"] = {
49723,
50349,
52372,
52378,
53549,
55313,
55331,
59011,
59131,
60952,
66021,
67718,
69916,
70589,
70591,
79897,
205030,
},
["Acceso de Thel'zan"] = {
49726,
},
["Puñetazo rúnico"] = {
49729,
52702,
53068,
59151,
64874,
64967,
},
["Ortiga mortal"] = {
49730,
},
["Projections and Plans: Kill Credit"] = {
49731,
},
["Muerte de cucaracha"] = {
49732,
},
["Infected (Visual Only) (Small) (Through Death)"] = {
49733,
},
["Thel'zan Intro Beams"] = {
49734,
},
["Semblante aterrorizador"] = {
49735,
},
["Mixtura experimental"] = {
49736,
},
["BOTM - Fire Brew - Belch Fire Visual"] = {
49737,
},
["Combustión interna"] = {
49738,
266134,
266136,
457787,
457788,
457792,
},
["Llamar a roca"] = {
49742,
},
["Invocar flor de color rubí"] = {
49743,
49744,
49745,
57584,
},
["Summon Ruby Flower Spawner"] = {
49746,
},
["Crear mixtura experimental"] = {
49747,
},
["Arremetida perforadora"] = {
49749,
277116,
},
["Toque de miel"] = {
49750,
},
["Martillo de Rectitud"] = {
49751,
},
["Runa de destrucción"] = {
49753,
49755,
52715,
56036,
56037,
126943,
126944,
126945,
172910,
172912,
175636,
175642,
175899,
204379,
204386,
360312,
360459,
360482,
362504,
},
["Observado"] = {
49754,
304795,
335401,
463658,
},
["BOTM - Woodland Brew - Squirrel Love Aura"] = {
49757,
},
["Granadas goblin de propulsión a cohete"] = {
49760,
49761,
49769,
311205,
},
["Inestabilidad de mixtura experimental"] = {
49763,
},
["BOTM - Woodland Brew - Squirrel Hate"] = {
49764,
},
["Resolución de Fordragón"] = {
49765,
},
["Cámara de larga distancia"] = {
49770,
},
["Control de ametralladora antiaérea"] = {
49771,
49797,
},
["Cower + Fear Visual"] = {
49774,
49775,
},
["Force Master to Autorun"] = {
49776,
},
["BOTM - Flowery Brew - Summon Flowers"] = {
49798,
},
["BOTM - Flowery Brew - Grow"] = {
49801,
},
["Esbirros de Thel'zan"] = {
49808,
49809,
},
["Mina"] = {
49811,
49815,
},
["Mina de aire"] = {
49814,
},
["Bruma de estrangulación"] = {
49816,
67022,
},
["Visión de Zelig"] = {
49817,
},
["Hippy"] = {
49818,
},
["Agonía de Escarcha recubierta"] = {
49820,
},
["Hinchado"] = {
49822,
106549,
},
["BOTM - Bubble Brew - Summon Bubble"] = {
49823,
},
["Arthas convoca a los espíritus"] = {
49824,
49825,
},
["BOTM - Bubble Brew - Bubble Pulse"] = {
49826,
},
["BOTM - Bubble Brew - Bubble Self Aura"] = {
49827,
},
["Aumentar burbuja"] = {
49828,
},
["Frostmourne Cavern Quest Credit"] = {
49829,
},
["BOTM - Bubble Brew - Pop"] = {
49830,
},
["Carga de choque"] = {
49836,
62493,
},
["BOTM - Bubble Brew - Pop Visual"] = {
49837,
},
["Minas de proximidad"] = {
49839,
63016,
63027,
65347,
},
["Lanza de choque"] = {
49840,
219551,
247367,
251032,
},
["Golpe perturbador"] = {
49841,
},
["Mente perturbada"] = {
49842,
},
["Sangre de los ancestros irritada"] = {
49843,
},
["Usando control remoto de Cerveza Temible"] = {
49844,
},
["Llamar a grifón de Valgarde"] = {
49845,
49848,
},
["Mole Machine Port to Grim Guzzler (Portal)"] = {
49846,
},
["Propulsión con cohete"] = {
49847,
79430,
142005,
142015,
142016,
142018,
165445,
},
["Speed Test"] = {
49851,
},
["Apremio"] = {
49857,
},
["Make Bunny Summon Mole Machine"] = {
49858,
},
["BOTM - Belch Brew - Belch Visual"] = {
49860,
},
["Hedor potente"] = {
49862,
},
["Gases"] = {
49864,
158357,
158358,
1230575,
},
["BOTM - Vomit Brew - Vomit Visual"] = {
49867,
},
["¡Vomitado!"] = {
49870,
},
["Runa de reprensión"] = {
49871,
52628,
},
["Autoempalamiento de Leviroth"] = {
49882,
},
["Mystery of the Infinite: Future You's Mirror Image Aura"] = {
49889,
},
["Reloj de arena de eternidad"] = {
49890,
60808,
},
["d"] = {
49891,
},
["Fijar objetivo"] = {
49897,
165008,
},
["Activar brazos robóticos"] = {
49899,
},
["Invocar a atacante Infinito"] = {
49900,
},
["Invocar a destructor Infinito"] = {
49901,
},
["Invocar a cronomago Infinito"] = {
49902,
},
["Invocar a fracturador del Tiempo Infinito"] = {
49905,
60887,
},
["Elekk rosa"] = {
49908,
},
["Colisión de ola"] = {
49922,
78799,
79831,
234654,
257598,
257600,
381521,
},
["Mystery of the Infinite: Future You's Mirror Class Aura"] = {
49925,
},
["Mystery of the Infinite: Summon Future You"] = {
49931,
},
["Maleficio del múrloc"] = {
49935,
},
["Mystery of the Infinite: Force Cast to Player of Summon Future You"] = {
49942,
},
["Strip Master's Aura"] = {
49944,
},
["Láser cortante"] = {
49945,
49947,
49957,
73867,
73873,
144573,
144575,
144576,
144918,
145190,
146001,
148824,
148825,
167118,
167216,
},
["Paja"] = {
49946,
},
["BOTM - Jungle Brew - Jungle Madness Summon Aura"] = {
49949,
},
["BOTM - Jungle Brew - Jungle Madness Summon"] = {
49950,
},
["Invocar a Kurzel"] = {
49952,
},
["BOTM - Jungle Brew - Jungle Madness Summon More"] = {
49954,
},
["Herida abrasadora"] = {
49956,
211756,
},
["Invocar chamán Drakkari"] = {
49958,
},
["Invocar a guardián Drakkari"] = {
49959,
},
["Invocar a un Drakkari aleatorio"] = {
49960,
},
["¡Locura en la jungla!"] = {
49962,
},
["BOTM - Jungle Brew - Jungle Madness Music"] = {
49963,
},
["Comerciante de almas etéreo"] = {
49964,
},
["BOTM - Jungle Brew - Jungle Madness Scared"] = {
49965,
},
["Bofetón"] = {
49966,
316218,
319843,
338005,
345627,
363377,
409281,
415753,
},
["Iron Rune Construct Taxi"] = {
49975,
49976,
},
["Kyle's Test Spell (Internal Only)"] = {
49977,
},
["Agentes patógenos voraces"] = {
49980,
49983,
},
["Portal Effect: Valgarde"] = {
49993,
},
["Portal Effect: Valiance Keep"] = {
49994,
},
["Portal Effect: Vengeance Landing"] = {
49995,
},
["Portal Effect: Warsong Hold"] = {
49996,
},
["Portal Effect: Shattrath Return"] = {
49997,
},
["Juramento de sangre"] = {
50001,
50141,
201340,
201342,
201374,
202351,
202352,
},
["Canoa de Lou"] = {
50004,
50005,
},
["Paseo en arpón Desuelladragones"] = {
50006,
50007,
},
["BOTM - Jungle Brew - Jungle Invisibility Aura"] = {
50008,
},
["Gafas de sol de lujo"] = {
50009,
},
["BOTM - Jungle Brew - Jungle Madness Vision Effect"] = {
50010,
},
["Dragonflayer Harpoon Sounds"] = {
50011,
},
["See Nozdormu Invisibility"] = {
50012,
},
["Invisibilidad de Nozdormu"] = {
50013,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Nozdormu"] = {
50014,
},
["You're a ...! (NPC) Death Scene"] = {
50015,
},
["Handshake Kill Credit"] = {
50016,
},
["Mystery of the Infinite: Hourglass cast See Invis on Master"] = {
50020,
},
["Reemplazar elixir de Drakuru"] = {
50021,
},
["Mystery of the Infinite: Future You's Despawn Timer"] = {
50022,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Farewell"] = {
50023,
},
["Barril de peste"] = {
50025,
57606,
59761,
71526,
71804,
71830,
71867,
84804,
85147,
85846,
89463,
91689,
188508,
282902,
282903,
283636,
283638,
286726,
287558,
301557,
301562,
327178,
327179,
329142,
340439,
340675,
341564,
},
["Babosa de peste"] = {
50026,
57607,
61858,
84802,
84803,
85145,
85146,
85844,
85845,
89461,
89462,
282904,
},
["Arrancar alma"] = {
50027,
},
["Gryphon Taxi to Westguard Keep"] = {
50028,
},
["Soltar momia"] = {
50032,
},
["Scourged Troll Mummy Kill Credit"] = {
50035,
},
["Nexus Energy Cosmetic"] = {
50036,
51518,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Random"] = {
50037,
},
["Ferri de Harry"] = {
50038,
50039,
},
["Potenciar arremetidas"] = {
50044,
50045,
59213,
59214,
},
["Roer hueso"] = {
50046,
},
["Hueso roto"] = {
50047,
},
["BOTM - Jungle Brew - Jungle Gnome Vanish Aura"] = {
50048,
},
["Ethereal Pet Aura OnKill"] = {
50050,
},
["Ethereal Pet Aura"] = {
50051,
},
["Ethereal Pet onSummon"] = {
50052,
},
["Escudo de centrifugadora"] = {
50053,
},
["Pies rápidos"] = {
50054,
201198,
201201,
388809,
450503,
1261543,
},
["Ethereal Pet Aura Remove"] = {
50055,
},
["Estómago de hierro"] = {
50056,
193546,
},
["Mystery of the Infinite: Hourglass of Eternity Visual/Sound Aura"] = {
50057,
},
["Pet OnKill Steal Essence - Get Target"] = {
50059,
},
["Soldado calabaza"] = {
50062,
177946,
},
["Ethereal Pet OnKill Give Token (Missile)"] = {
50063,
},
["Paseo en vehículo de Orf"] = {
50064,
},
["Explosión de calabaza"] = {
50066,
92159,
},
["Ethereal Pet OnKill Give Token"] = {
50067,
},
["Wyrmrest Defender: Flight Aura"] = {
50069,
},
["Invocar soldados calabaza"] = {
50070,
177944,
},
["Invocar misil de soldado calabaza"] = {
50071,
177945,
},
["BOTM - Bubble Brew - Trigger Missile"] = {
50072,
},
["Wyrmrest Defender: Force Player to Ride Wyrmrest Defender"] = {
50073,
},
["Amputar carne"] = {
50075,
},
["Gancho pesado"] = {
50084,
},
["Vínculo de energía"] = {
50087,
50088,
352020,
352547,
},
["Cólera de la miseria"] = {
50089,
59856,
},
["Toque de miseria"] = {
50090,
},
["Púa de hielo"] = {
50094,
54532,
57454,
69134,
141413,
},
["[DND] BOTM - Honey Brew - Rooted"] = {
50095,
},
["Ice Spike Trigger"] = {
50097,
},
["¡Desatar a la bestia!"] = {
50099,
},
["Ethereal Pet OnKill Steal Essence"] = {
50101,
},
["Ulfang: Force Cast Player Eyes of the Eagle"] = {
50102,
},
["Alpha Worg: Quest Completion Script"] = {
50103,
},
["Alpha Worg: Quest Complete"] = {
50104,
},
["Huracán violento"] = {
50105,
},
["Extraer magia"] = {
50131,
50132,
58185,
100394,
100395,
151329,
},
["Teleport - Coldarra, Transitus Shield to Amber Ledge"] = {
50135,
},
["Emerge Visual"] = {
50142,
},
["Purga virtuosa"] = {
50146,
},
["Recuerdos inolvidables"] = {
50153,
},
["Esfera de protección"] = {
50161,
},
["Agro de tanque de combustible"] = {
50162,
},
["Vara del despertar"] = {
50165,
},
["Sangre de huargo"] = {
50166,
},
["La limpieza: Invocar a tu conflicto interior"] = {
50167,
},
["Aletazo"] = {
50169,
227185,
},
["Invocar guardián de elekk rosa"] = {
50180,
},
["Aura de Celeridad Arcana"] = {
50182,
56827,
76591,
},
["Parading Pink Elekk Life Aura"] = {
50186,
},
["Zarandeo salvaje"] = {
50188,
50189,
},
["Bolsa de botánica de Mycah"] = {
50194,
},
["Toque de putrefacción"] = {
50196,
50197,
194982,
},
["Quemadura mágica"] = {
50198,
56860,
},
["Cosmetic - Right Hand Sparkle"] = {
50200,
},
["Spotlight (Small)"] = {
50201,
},
["Mandíbula de acero"] = {
50204,
},
["Hervir sangre"] = {
50205,
},
["Vapor escaldante"] = {
50206,
396877,
},
["Céfiro"] = {
50215,
50216,
84638,
84651,
85734,
85740,
89813,
124087,
124089,
142521,
142525,
142844,
142850,
166778,
166795,
176257,
176263,
177135,
177137,
240954,
374227,
},
["The Cleansing: Script Effect Player Cast Mirror Image"] = {
50217,
},
["La limpieza: Aura de imagen de espejo de tu conflicto interior"] = {
50218,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - Spawn 01"] = {
50219,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - Spawn 02"] = {
50221,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - On Health 50%"] = {
50222,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - On Death"] = {
50223,
},
["Zombie-Vision!"] = {
50224,
},
["Dragonblight Invisiblity"] = {
50225,
50226,
},
["Random Aggro (Taunt)"] = {
50230,
50231,
92111,
92112,
},
["Cólera abrasadora"] = {
50232,
209287,
219548,
254026,
254027,
254028,
254029,
421987,
421992,
422000,
423301,
},
["Spotlight (Scaled to Creature)"] = {
50236,
},
["The Cleansing: Your Inner Turmoil's On Death Cast on Master"] = {
50238,
},
["Cargas evasivas"] = {
50241,
},
["1000001"] = {
50242,
},
["Enseñar idioma"] = {
50243,
},
["Pinchazo"] = {
50245,
},
["1001000"] = {
50246,
},
["Senda de Illidan"] = {
50247,
89733,
},
["Aura evasiva"] = {
50248,
},
["Llamas de la senda de Illidan"] = {
50249,
},
["Extracción de sangre"] = {
50250,
50251,
50252,
374598,
374606,
374609,
454871,
},
["Mártir"] = {
50253,
},
["Lanza envenenada"] = {
50255,
50258,
55521,
58967,
59331,
59334,
60988,
76516,
81249,
197959,
278178,
374221,
427376,
},
["Explosión escaldante"] = {
50257,
},
["Dedos diestros"] = {
50261,
92680,
341311,
378427,
},
["Asalto apresurado"] = {
50262,
},
["Presura del marinero"] = {
50263,
},
["Mmmrrrggglll desmoralizador"] = {
50267,
80522,
},
["Vertido de petróleo"] = {
50269,
295153,
295172,
338873,
},
["Magia estabilizada"] = {
50275,
},
["Tirar jarra"] = {
50276,
},
["Barreled Control Aura"] = {
50278,
},
["Copia de Escudo elemental"] = {
50279,
},
["Capa grasienta"] = {
50280,
},
["Acechador de distorsión negro"] = {
50281,
},
["Lanzar reliquia"] = {
50282,
166145,
354616,
354620,
354637,
354694,
354695,
354701,
},
["Enjambre cegador"] = {
50283,
50284,
},
["Azure Dragon: On Death Force Cast Wyrmrest Defender to Whisper to Controller - Random"] = {
50287,
},
["Argent Crusade, We Are Leaving!: Argent Soldier Quest Credit"] = {
50289,
},
["Fire Upon the Waters: Sail Burning Kill Credit"] = {
50290,
},
["Objetivo de vuelo de águila imperial"] = {
50292,
},
["Telaraña pegajosa"] = {
50295,
246855,
306280,
431612,
446344,
446349,
446365,
},
["Fallo de roca"] = {
50298,
},
["Gran maestro en primeros auxilios"] = {
50299,
},
["Gran maestro herborista"] = {
50301,
},
["Pulverizador de fragmentos"] = {
50302,
57051,
},
["Gripe porcina"] = {
50303,
},
["Brote"] = {
50304,
77575,
196780,
196782,
271558,
271560,
},
["Paliza de patadas"] = {
50306,
50311,
},
["Gran maestro desollador"] = {
50307,
},
["Gran maestro minero"] = {
50309,
},
["Emerge máquina de topo"] = {
50313,
},
["Bola de discoteca"] = {
50314,
50315,
124526,
473080,
},
["Invocar bola de discoteca"] = {
50317,
},
["Demostración de disco volador"] = {
50320,
},
["Instintos de supervivencia"] = {
50322,
61336,
85842,
236156,
236157,
462449,
462472,
462647,
462655,
},
["Hueso afilado"] = {
50323,
},
["Veneno parasitante"] = {
50328,
108211,
174130,
219549,
280716,
283647,
},
["Control de arpón vrykul"] = {
50331,
},
["Aterralelos"] = {
50332,
},
["Gancho de la Plaga"] = {
50335,
71140,
326480,
},
["Arpón Desuelladragones"] = {
50337,
50338,
50339,
},
["Tocar la pesadilla"] = {
50341,
},
["Combinar planos del gólem"] = {
50342,
},
["Comandante Reposo del Dragón"] = {
50343,
},
["Cauce de sueño"] = {
50344,
},
["Furia de llamas"] = {
50348,
50350,
50351,
50353,
50354,
50355,
50357,
},
["Inyectar peste"] = {
50356,
},
["Foso trampa"] = {
50360,
},
["Pudrir armadura"] = {
50361,
137737,
139838,
139839,
139840,
},
["Escudo de roca"] = {
50363,
50364,
169372,
169373,
172038,
175058,
226236,
226237,
257567,
452546,
},
["Mutación de licor etéreo"] = {
50368,
},
["Licor etéreo"] = {
50369,
},
["Golpe de vapor"] = {
50375,
52531,
59141,
66203,
93655,
128408,
147863,
157971,
157974,
157975,
160431,
173169,
216194,
288277,
336394,
336395,
396302,
419771,
},
["Neblina de sanguiespora"] = {
50380,
},
["Cosmetic - Stun (no anim)"] = {
50381,
},
["Despertar a los ancestros"] = {
50382,
50383,
},
["Flesh Construct Test"] = {
50389,
50390,
},
["Psicosis"] = {
50396,
63795,
65301,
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
["Cuchilla de hielo"] = {
50401,
51714,
281425,
},
["Lanzamiento de hueso"] = {
50403,
82625,
115082,
221314,
267672,
372226,
372955,
},
["Trueno forjado"] = {
50405,
},
["Llama engullidora"] = {
50407,
50408,
412872,
},
["Golpe de colmillo"] = {
50410,
147533,
1301405,
},
["Carga de magnatauro"] = {
50413,
52088,
52167,
52169,
},
["Hechizo de muerte"] = {
50415,
331676,
331677,
},
["Arma Congelamiento"] = {
50416,
50484,
61165,
61166,
},
["Esencia de El Etereum diluida"] = {
50425,
},
["Llamar a vencedor del Reposo del Dragón"] = {
50426,
},
["Eslabón de elemental de agua"] = {
50427,
},
["Wyrmrest Vanquisher Dummy"] = {
50428,
50429,
},
["Devorar necrófago"] = {
50430,
50431,
50432,
50437,
},
["Partir tobillos"] = {
50433,
},
["Script Cast Summon Image of Drakuru 05"] = {
50439,
},
["Reagent Check (Survival Mojo)"] = {
50441,
},
["Crystal Spike Pre-visual"] = {
50442,
},
["Nutrición"] = {
50443,
88753,
88754,
388003,
},
["Invocar a Drakuru"] = {
50446,
},
["Descarga tormentosa de Thiassi"] = {
50456,
},
["Zona antimagia"] = {
50461,
50462,
51052,
52893,
52894,
53636,
53637,
79907,
135233,
145629,
162624,
162625,
164065,
164225,
165775,
222791,
332829,
332831,
357030,
361629,
396883,
397303,
397304,
397305,
397306,
397307,
397308,
401390,
401391,
401392,
401393,
},
["Maestro en JcJ en Río Negro"] = {
50467,
},
["Blackriver Kill Credit"] = {
50468,
},
["Ritmo de los caídos"] = {
50470,
52579,
52621,
},
["Escape from Silverbrook Credit Master"] = {
50471,
},
["Soltar guadaña de Antiok"] = {
50472,
},
["Escape from Silverbrook Credit"] = {
50473,
},
["Invocar colección"] = {
50476,
50495,
50496,
},
["Esfera de esencia etérea"] = {
50477,
},
["Impacto de esfera de esencia etérea"] = {
50478,
},
["Empuñadura de titán para escudo"] = {
50483,
},
["Create Disco Ball Visual Object"] = {
50487,
},
["Dismount Passengers 1 & 2"] = {
50491,
},
["Listening to Music CHECK"] = {
50492,
},
["Escuchar música"] = {
50493,
},
["Sudario de relámpagos"] = {
50494,
},
["Alarido de caos"] = {
50497,
50513,
},
["Listening to Music (Parent)"] = {
50499,
},
["Carga de rinoceronte"] = {
50500,
55193,
},
["Cosecha de carne"] = {
50501,
},
["Estado de Oráculo Hablalluvia"] = {
50503,
},
["Zarandeo Arcano"] = {
50504,
226332,
226339,
304475,
1217556,
},
["Retirar gárgola"] = {
50515,
},
["Corsario aterrador"] = {
50517,
215841,
304062,
},
["Draga profunda"] = {
50520,
},
["Pisotón górloc"] = {
50522,
},
["Babosa paralizadora"] = {
50523,
51137,
277106,
277107,
},
["Tromba de fuegos artificiales"] = {
50530,
},
["Gossip NPC Appearance - All, Pirate Day"] = {
50531,
},
["Questgiver Loves Direbrew's Brew"] = {
50532,
},
["Ataque con cola"] = {
50533,
},
["Savia poderosa"] = {
50534,
50535,
50537,
50572,
182567,
425325,
},
["Regüeldo"] = {
50538,
},
["Cosmetic - Parachute Stuck"] = {
50544,
},
["The Focus on the Beach: Ley Line Focus Control Ring Effect"] = {
50546,
},
["Atop the Woodlands: Ley Line Focus Control Amulet Effect"] = {
50547,
},
["The End of the Line: Ley Line Focus Control Talisman Effect"] = {
50548,
},
["Carving Stone Visual"] = {
50549,
},
["Horde Questgiver Takes a drink"] = {
50551,
},
["Horde Questgiver Tries Dire Brew"] = {
50552,
},
["Esculpir piedra"] = {
50554,
50562,
50563,
50568,
50569,
},
["Questgiver Finishes Drinking"] = {
50555,
},
["Montar sobre Wilhelm"] = {
50556,
},
["Grifo a Refugio Pino Ámbar"] = {
50557,
50559,
50629,
},
["Invocar a jinete de guerra de conquista"] = {
50560,
},
["Cuchilla Arcana"] = {
50573,
225096,
252276,
372218,
372222,
},
["Fragmento de hielo"] = {
50578,
55046,
61269,
166869,
169384,
258076,
285253,
290621,
298021,
298246,
348953,
375950,
},
["Esfera congelada"] = {
50579,
50580,
},
["Invocar esferas congeladas"] = {
50583,
50584,
50586,
},
["Roca de hielo"] = {
50588,
52613,
54673,
386222,
386264,
389683,
389900,
406432,
406434,
},
["Invocar a Serfex el Atracador"] = {
50595,
},
["Spirit Particles (purple) + Dead"] = {
50596,
},
["Estalagmitas de hielo"] = {
50597,
},
["Pergamino de intelecto II"] = {
50598,
},
["Pergamino de intelecto III"] = {
50599,
},
["Pergamino de intelecto IV"] = {
50600,
},
["Pergamino de intelecto V"] = {
50601,
},
["Pergamino de intelecto VI"] = {
50602,
},
["Pergamino de intelecto VII"] = {
50603,
},
["Pergamino de intelecto VIII"] = {
50604,
},
["Pergamino de versatilidad II"] = {
50605,
},
["Pergamino de versatilidad III"] = {
50606,
},
["Pergamino de versatilidad IV"] = {
50607,
},
["Pergamino de versatilidad V"] = {
50608,
},
["Pergamino de versatilidad VI"] = {
50609,
},
["Pergamino de versatilidad VII"] = {
50610,
},
["Pergamino de versatilidad VIII"] = {
50611,
},
["Pergamino de aguante II"] = {
50612,
},
["Pergamino de aguante III"] = {
50614,
},
["Pergamino de aguante IV"] = {
50616,
},
["Pergamino de aguante V"] = {
50617,
},
["Pergamino de aguante VI"] = {
50618,
},
["Pergamino de aguante VII"] = {
50619,
},
["Pergamino de aguante VIII"] = {
50620,
},
["Canalizar relámpago"] = {
50626,
50639,
50640,
64768,
99410,
111828,
114588,
134995,
138911,
138912,
140573,
140839,
185633,
199682,
254369,
258205,
262995,
265515,
265673,
269382,
270890,
272175,
314987,
390777,
},
["Montar sobre rinoceronte"] = {
50628,
},
["Eyectar a todos los pasajeros"] = {
50630,
63109,
68576,
99792,
133664,
140641,
158747,
},
["El cervecero Hierro Negro bebe"] = {
50631,
},
["Cadena al plano del agua"] = {
50632,
},
["Crusade Recruit Kill Credit"] = {
50633,
},
["Captain Rupert Kill Credit"] = {
50634,
},
["Rugido atormentado"] = {
50636,
},
["Ruptura de maná"] = {
50637,
50638,
203704,
},
["Chaqueta de jaliscan"] = {
50644,
},
["Pantalones de jaliscan"] = {
50647,
},
["El cervecero Hierro Negro duerme"] = {
50650,
},
["El cervecero Hierro Negro fanfarronea"] = {
50651,
},
["Corte de Escarcha"] = {
50654,
50655,
},
["Cosmetic - Shadow Fissure"] = {
50657,
155854,
},
["Haz de enfoque"] = {
50658,
360155,
360323,
360873,
362870,
},
["Rayo de conversión"] = {
50659,
54491,
69578,
69856,
},
["Resolución debilitada"] = {
50661,
147207,
310562,
331440,
},
["Forzar invocar cruzado Jonathan"] = {
50663,
},
["Invocar cruzado Jonathan"] = {
50664,
},
["Desangrarse"] = {
50665,
50681,
50695,
167596,
222061,
341863,
},
["Jonathan moribundo"] = {
50666,
},
["cruzado muere"] = {
50667,
},
["Quest Credit"] = {
50669,
72934,
73906,
167577,
207140,
207224,
232612,
292030,
302671,
316857,
406300,
426034,
426094,
426130,
426149,
426166,
432018,
432023,
433196,
436874,
},
["Periodic Aura"] = {
50670,
},
["Kill Credit Jonathan 01"] = {
50671,
},
["El Desmoralizador"] = {
50672,
50674,
},
["Forzar invocar cruzado Lamoof"] = {
50673,
},
["Martillo de carne"] = {
50676,
50677,
},
["Invocar al cruzado Lamoof"] = {
50678,
},
["Lamoof moribundo"] = {
50679,
},
["Jonathan Kill Credit"] = {
50680,
},
["Ronquera"] = {
50682,
},
["Kill Credit Lamoof 01"] = {
50683,
},
["Lamoof Kill Credit"] = {
50684,
},
["Golpe de peste"] = {
50688,
52373,
52379,
53694,
54469,
55255,
55321,
56361,
57599,
58839,
58843,
59133,
59985,
60186,
61109,
61600,
67724,
69912,
71924,
79902,
164063,
178277,
222465,
271139,
},
["Presencia de sangre"] = {
50689,
54476,
55212,
},
["Campo inmovilizador"] = {
50690,
},
["Forzar invocar cruzada Josephine"] = {
50691,
},
["Invocar a la cruzada Josephine"] = {
50692,
},
["Josephine moribunda"] = {
50693,
},
["Cervecero lanza jarra"] = {
50696,
},
["Kill Credit Jospehine 01"] = {
50698,
},
["Josephine Kill Credit"] = {
50699,
},
["Lanzar mortero"] = {
50701,
},
["Carga relámpago"] = {
50703,
62279,
62466,
91871,
91872,
93959,
116374,
121689,
123940,
123941,
136495,
138249,
258746,
356746,
},
["Mojo modificado"] = {
50706,
},
["Retirar arma de runa"] = {
50707,
},
["Strip Aura Jonathan 01"] = {
50709,
},
["Strip Aura Jonanthan"] = {
50710,
},
["Strip Aura Josephine 01"] = {
50711,
},
["Strip Aura Josephine"] = {
50712,
},
["Embate implacable"] = {
50713,
50714,
339151,
389977,
444780,
},
["Piel cargada"] = {
50717,
50718,
59276,
59277,
},
["Crear copo de nieve"] = {
50719,
},
["Strip Aura Lamoof"] = {
50722,
},
["Strip Aura Lamoof 01"] = {
50723,
},
["Estado de Oráculo Pavesa"] = {
50726,
},
["Estado de Oráculo Susurraneblina"] = {
50727,
},
["Frenzyheart Chicken: Invisibility"] = {
50734,
},
["Frenzyheart Chicken: See Invisibility"] = {
50735,
},
["Invocar a Guerrero"] = {
50736,
},
["Crear medallón Drakkari"] = {
50737,
},
["Transformación en Don Carlos sin sombrero"] = {
50738,
},
["Bandada de cuervos"] = {
50740,
131637,
131894,
131900,
131951,
131952,
213835,
223952,
232321,
232322,
289738,
289739,
289741,
459759,
459760,
1232993,
},
["Combinar moco"] = {
50741,
50742,
},
["Invocar a Lodoferro"] = {
50747,
},
["Machacar manzana"] = {
50749,
},
["Sanar cuervo"] = {
50750,
223953,
},
["Ride to Post 01"] = {
50751,
},
["Tormenta de Pena"] = {
50752,
59772,
},
["Tranquility Visual"] = {
50753,
},
["Esfera inestable pasiva"] = {
50756,
},
["Pulso de esfera inestable"] = {
50757,
},
["Cronómetro de esfera inestable pasiva"] = {
50758,
},
["Detonar esfera"] = {
50759,
},
["Choque de pena"] = {
50760,
59726,
247948,
},
["Pilar de tragedia"] = {
50761,
59727,
},
["Atracción mágica"] = {
50770,
51336,
},
["Estado de arco de relámpagos"] = {
50771,
},
["Summon Unholy Mount Visual"] = {
50772,
},
["Pisotón atronador"] = {
50774,
56062,
59370,
60925,
68771,
80835,
86089,
118973,
121238,
121239,
173135,
195129,
222016,
240126,
268707,
271582,
276754,
286321,
287973,
303135,
336418,
392406,
396344,
396346,
396347,
455028,
},
["[ph] exploding barrel trigger"] = {
50775,
},
["Iron Sludge Spawn Visual"] = {
50777,
},
["Void Zone Visual"] = {
50778,
64469,
69422,
82397,
178673,
},
["Runa de destino de energía primigenia"] = {
50781,
},
["Energizar núcleos"] = {
50785,
54069,
56251,
59372,
61407,
62136,
},
["Invocar a enano férrero"] = {
50789,
50790,
50791,
50794,
56243,
59860,
},
["Invocar a trogg férreo"] = {
50792,
50793,
59859,
},
["Acceso a Zul'Drak"] = {
50795,
},
["Núcleo de centrifugadora pasivo"] = {
50798,
},
["Invocar moco deforme"] = {
50801,
50802,
50803,
59858,
},
["Centrifuge Core Visual"] = {
50805,
},
["Aceite de murlhígado"] = {
50809,
},
["Curar unidades cercanas"] = {
50817,
},
["Eliminar caverna de susurros de Serinar"] = {
50818,
},
["Eliminar runa de susurros de Serinar"] = {
50820,
},
["Eliminar cámara de susurros de Serinar"] = {
50821,
},
["Invocar enano terráneo"] = {
50824,
50825,
50826,
},
["Agarrón petrificador"] = {
50836,
},
["Anillo de relámpagos"] = {
50840,
50841,
51849,
59848,
59849,
59861,
},
["Hervor de sangre"] = {
50842,
55974,
65658,
92025,
172676,
229102,
282152,
290538,
316634,
331962,
},
["Espejo de sangre"] = {
50844,
50845,
70445,
70450,
70451,
70821,
70837,
70838,
71510,
206977,
221847,
264603,
264609,
264704,
272385,
},
["Daño de Espejo de sangre"] = {
50846,
},
["Atravesar"] = {
50853,
105859,
208224,
208225,
261231,
261232,
266939,
266940,
266941,
266951,
267494,
273301,
277571,
301525,
301530,
301536,
301580,
301581,
323943,
341178,
341185,
429117,
429120,
429124,
429128,
429930,
1239396,
1239405,
1239407,
1305749,
1305752,
1310760,
1310761,
},
["Patada lateral"] = {
50854,
81001,
},
["Blue Sky PvP Master"] = {
50855,
},
["Blue Sky Kill Credit"] = {
50856,
},
["Venture Bay PvP Master"] = {
50857,
},
["Venture Bay Kill Credit"] = {
50858,
},
["Vuelo a Sholazar"] = {
50859,
50860,
50861,
},
["Flight to Sholazar (Taxi)"] = {
50863,
},
["Reloj de arena de eternidad cercana"] = {
50867,
},
["Kodo de la Fiesta de la Cerveza"] = {
50869,
},
["Desgarro salvaje"] = {
50871,
126668,
263854,
},
["Carga sobre montura"] = {
50876,
},
["Rocket (Always Misses)"] = {
50878,
},
["Blood Mirror (Target Picker)"] = {
50883,
},
["Rocket (Hits Target)"] = {
50892,
},
["Valiosos fluidos elementales: Invocar falla de agua"] = {
50893,
},
["Rata de Zul'Drak"] = {
50894,
},
["Choque de relámpagos"] = {
50900,
59852,
62017,
93278,
171727,
178018,
},
["Armadura para pierna de jormungar"] = {
50901,
50964,
},
["Armadura nerubiana para pierna"] = {
50902,
50966,
},
["Sentencia del Embate"] = {
50905,
},
["Sello del Embate"] = {
50907,
50908,
},
["Blood Mirror (Transition Visual)"] = {
50910,
},
["Armadura para pierna de escamas de vermis"] = {
50913,
},
["Validar taxi a Hibergarde"] = {
50914,
},
["Consagración enfurecida"] = {
50915,
},
["Gluttonous Lurkers: Create Basilisk Crystals Cover"] = {
50918,
},
["Crear cristales de basilisco"] = {
50919,
},
["Embate temerario"] = {
50920,
50921,
},
["Descenso en picado sangriento"] = {
50922,
},
["Dash Gash PreSpell"] = {
50923,
},
["Dash Gash ReturnToTank"] = {
50924,
},
["Gluttonous Lurkers: Create Zul'Drak Rat Cover"] = {
50926,
},
["Crear rata de Zul'Drak"] = {
50927,
},
["Rondadores glotones: Invocar a basilisco acechante atiborrado"] = {
50928,
},
["Protección contra las bestias"] = {
50929,
},
["L70ETC Earthquake SMALLER"] = {
50934,
},
["Cuero boreal pesado"] = {
50936,
},
["Coselete de contrahielo"] = {
50938,
},
["Leotardos de contrahielo"] = {
50939,
},
["Hombreras de contrahielo"] = {
50940,
},
["Guantes de contrahielo"] = {
50941,
},
["Botas de contrahielo"] = {
50942,
},
["Cinturón de contrahielo"] = {
50943,
},
["Pechera ártica"] = {
50944,
},
["Leotardos árticos"] = {
50945,
},
["Hombreras árticas"] = {
50946,
},
["Guantes árticos"] = {
50947,
},
["Botas árticas"] = {
50948,
},
["Cinturón ártico"] = {
50949,
},
["Coselete de escamas de escarcha"] = {
50950,
},
["Leotardos de escamas de escarcha"] = {
50951,
},
["Sobrehombros de escamas de escarcha"] = {
50952,
},
["Guantes de escamas de escarcha"] = {
50953,
},
["Botas de escamas de escarcha"] = {
50954,
},
["Cinturón de escamas de escarcha"] = {
50955,
},
["Coselete nerubiano"] = {
50956,
},
["Musleras nerubianas"] = {
50957,
},
["Sobrehombros nerubianos"] = {
50958,
},
["Guantes nerubianos"] = {
50959,
},
["Botas nerubianas"] = {
50960,
},
["Cinturón nerubiano"] = {
50961,
},
["Refuerzo para armadura boreal"] = {
50962,
},
["Refuerzo para armadura boreal pesado"] = {
50963,
},
["Armadura para pierna de pellejo de escarcha"] = {
50965,
60581,
},
["Armadura para pierna de escama de hielo"] = {
50967,
60582,
},
["Mochila de viaje de trampero"] = {
50970,
},
["Bolsa de minero descomunal"] = {
50971,
},
["Sombrero grisáceo"] = {
50972,
55248,
},
["Almete del norte"] = {
50973,
55247,
},
["Sombrero de piel de mapache cómodo"] = {
50974,
55246,
},
["El tirador basto"] = {
50975,
55245,
},
["Burning Throat Aura"] = {
50976,
},
["Portón de la muerte"] = {
50977,
52751,
53822,
57890,
57892,
57910,
57911,
57916,
57917,
175526,
175527,
175528,
175530,
175531,
175532,
175533,
187751,
187753,
190088,
200428,
203485,
203489,
220016,
222995,
225224,
293890,
293891,
316999,
317000,
317464,
326960,
331524,
334644,
334944,
358872,
},
["Golpe colosal"] = {
50978,
151854,
220145,
462974,
466824,
},
["Badanudillos asustado"] = {
50979,
},
["Cataclismo"] = {
50980,
68707,
68953,
80133,
80134,
100761,
102111,
106523,
106527,
106538,
138564,
138565,
152108,
157745,
195815,
237883,
237889,
237933,
237935,
237936,
242943,
},
["Conversión de poder"] = {
50982,
79729,
},
["Oleada titánica"] = {
50983,
},
["Desenterrar"] = {
50984,
105332,
176047,
432262,
},
["Chupito de Sulfuron"] = {
50986,
},
["Teletransporte a Sholazar"] = {
50987,
},
["Mirada del tribunal"] = {
50988,
59870,
},
["Sanguine Spirit Aura"] = {
50993,
},
["Pellejo fortalecido"] = {
50994,
},
["Presencia de sangre potenciada"] = {
50995,
},
["Invocar espíritu sanguino"] = {
50998,
51204,
},
["Materia oscura"] = {
51000,
51001,
51012,
59868,
65025,
248227,
254612,
255514,
255515,
318971,
318972,
318973,
318974,
319259,
1230978,
1230979,
1230988,
1230989,
1230999,
1231003,
1253616,
1256307,
1256308,
1269587,
1269588,
1269589,
},
["Llamar a capitán del anillo azur"] = {
51002,
51006,
51007,
51008,
},
["Invocar objetivo de materia oscura"] = {
51003,
51004,
},
["Moler"] = {
51005,
169106,
189287,
210219,
},
["Desvío de alma"] = {
51009,
51011,
467996,
},
["Cerveza temible"] = {
51010,
},
["Desangrar"] = {
51013,
425748,
1300791,
1300792,
1300793,
1300795,
1300806,
1301035,
1301397,
1313778,
1313783,
1313789,
1315736,
1315737,
},
["Invocar haz Arcano"] = {
51014,
51017,
},
["Random Ingredient Easy Aura"] = {
51015,
},
["Descarga vampírica"] = {
51016,
},
["Vete a buscar nudorraíz"] = {
51018,
},
["Haz Arcano periódico"] = {
51019,
},
["Arcane Beam Spawn Trigger"] = {
51022,
},
["Finklescript"] = {
51023,
},
["Arcane Beam Visual"] = {
51024,
},
["Lanzar ingrediente"] = {
51025,
407047,
1276072,
},
["Crear funda de medallón Drakkari"] = {
51026,
},
["Invocar patrulla aérea de Ventura y Cía."] = {
51036,
},
["Capturar pollo fugitivo"] = {
51037,
},
["Flight to Sholazar Periodic"] = {
51038,
},
["Thassarian Fail Dummy"] = {
51039,
},
["Venture Co. Air Patrol Periodic (Kill Shot)"] = {
51043,
},
["Cohetes de patrulla aérea de Ventura y Cía."] = {
51044,
},
["Comprobar olla"] = {
51046,
},
["Tienes nudorraíz"] = {
51047,
},
["Siguiente ingrediente"] = {
51049,
},
["Invocar a taumaturgo umbrío Runa Oscura"] = {
51050,
},
["Invocar a custodio gólem férreo"] = {
51051,
},
["Amplificar magia"] = {
51054,
59371,
70408,
120828,
120845,
120846,
120847,
},
["Vete a buscar huevos de águila escabechados"] = {
51055,
},
["Tienes huevo de águila escabechado"] = {
51056,
},
["Vete a buscar guano moteado"] = {
51057,
},
["Consigues guano moteado"] = {
51058,
},
["Vete a buscar alas de murciélago mustias"] = {
51059,
},
["Consigues alas de murciélago mustias"] = {
51060,
},
["Ejército esquelético"] = {
51061,
},
["Vete a buscar sidra hidra condimentada"] = {
51062,
},
["Consigues sidra hidra condimentada"] = {
51063,
},
["Vete a buscar dientes de gárgola pulverizados"] = {
51064,
},
["Consigues dientes de gárgola pulverizados"] = {
51065,
},
["Enseñar ninja"] = {
51066,
},
["Vete a buscar gusano de fango"] = {
51067,
},
["Tienes gusano de fango"] = {
51068,
},
["Vete a buscar un huevo de araña pinchuda"] = {
51069,
},
["Tener huevo de araña pinchuda"] = {
51070,
},
["Flight to Sholazar (Missile Warning)"] = {
51071,
},
["Vete a buscar cabeza de arenque peludo"] = {
51072,
},
["Tromba de las Sombras"] = {
51074,
196659,
231443,
231444,
231445,
231447,
232675,
232739,
232740,
232741,
232742,
234452,
254261,
254262,
269056,
272388,
273359,
281190,
281191,
394237,
395758,
395761,
397672,
397673,
397674,
397675,
397676,
397677,
429631,
429651,
440202,
1213791,
1213792,
1213795,
1213804,
1316577,
1316578,
1316702,
1316703,
},
["Tienes cabeza de arenque peludo"] = {
51075,
},
["Flight to Sholazar (Trigger Warning)"] = {
51076,
},
["Vete a buscar transpiración de pirata pútrida"] = {
51077,
},
["Consigues transpiración de pirata pútrida"] = {
51078,
},
["Vete a buscar agua de Corona de Hielo embotellada"] = {
51079,
},
["Consigues agua de Corona de Hielo embotellada"] = {
51080,
},
["Vete a buscar alas de avispa"] = {
51081,
},
["Consigues alas de avispa"] = {
51082,
},
["Vete a buscar mojo prismático"] = {
51083,
},
["Consigues mojo prismático"] = {
51084,
},
["Vete a buscar una garra de raptor"] = {
51085,
},
["Consigues la garra de raptor"] = {
51086,
},
["Vete a buscar grano ámbar"] = {
51087,
},
["Consigues grano ámbar"] = {
51088,
},
["Vete a buscar hielo ardiente"] = {
51089,
},
["Consigues hielo ardiente"] = {
51090,
},
["Vete a buscar garras de dragón reducidas"] = {
51091,
},
["Consigues garras de dragón reducidas"] = {
51092,
},
["Vete a buscar moco de serpiente frío"] = {
51093,
},
["Consigues moco de serpiente frío"] = {
51094,
},
["Vete a buscar mocos de cerdo cristalizados"] = {
51095,
},
["Consigues mocos de cerdo cristalizados"] = {
51096,
},
["Vete a buscar cristales de basilisco machacados"] = {
51097,
},
["Consigues cristales de basilisco machacados"] = {
51098,
},
["Vete a buscar aterratrols"] = {
51100,
},
["Consigues aterratrols"] = {
51101,
},
["Vete a buscar icor de araña congelado"] = {
51102,
},
["Bomba de Escarcha"] = {
51103,
64623,
64624,
64625,
64627,
69845,
69846,
70521,
76682,
266155,
266156,
266158,
314869,
314874,
386781,
386881,
386910,
390612,
390614,
1260171,
1260194,
},
["Consigues icor de araña congelado"] = {
51104,
},
["Random Ingredient Medium"] = {
51105,
},
["Random Ingredient Hard"] = {
51107,
},
["Deflagración Arcana potenciada"] = {
51110,
59377,
},
["Monte Muzzleshot's Invisibility (Mangal)"] = {
51113,
},
["Monte Muzzleshot's Invisibility (Camp)"] = {
51114,
},
["Detect Monte's Invis (Mangal)"] = {
51115,
},
["Detect Monte's Invis (Camp)"] = {
51116,
},
["Acúfenos"] = {
51120,
464518,
},
["Bomba de relojería"] = {
51121,
59376,
65130,
176362,
176363,
176364,
176365,
176366,
176367,
177618,
206615,
206617,
206618,
212845,
294508,
1240097,
1240099,
},
["Golpe de rayo feroz"] = {
51122,
},
["Máquina de matar"] = {
51124,
51128,
438833,
1250715,
},
["Mirada abrasadora"] = {
51125,
51136,
59866,
59867,
188513,
214415,
214419,
214421,
214422,
242711,
247320,
259133,
259136,
308945,
308962,
},
["Nueva Forma de las Sombras"] = {
51126,
55086,
},
["Detonar bomba de relojería"] = {
51132,
},
["Random Ingredient Easy"] = {
51134,
},
["Reanimación apestadora"] = {
51139,
},
["Invocar objetivo de Mirada abrasadora"] = {
51146,
51147,
},
["Lacayo Argenta derrotado: Invocar a lacayo Argenta plagado"] = {
51148,
},
["Invocar a espíritu de coyote"] = {
51149,
},
["Crystal Shatter Visual"] = {
51150,
},
["Dejar cristales Trecho Celestial"] = {
51151,
},
["Random Ingredient Medium Aura"] = {
51154,
},
["Patada de cristal"] = {
51156,
},
["Random Ingredient Hard Aura"] = {
51157,
},
["Cambio de plano"] = {
51162,
153623,
},
["Lanzamadeja enredada"] = {
51165,
},
["Aparición de rayo feroz"] = {
51169,
},
["Asalto enfurecido"] = {
51170,
},
["Coyote Spirit Despawn"] = {
51171,
52173,
},
["De relámpagos a nube"] = {
51172,
},
["A Tangled Skein: Encasing Webs - Effect"] = {
51173,
},
["Invocar cría-Ley"] = {
51175,
},
["Coyote Spirit Depawn Aura"] = {
51176,
},
["Invocar a Goregek el Cazador de Pinocerdas"] = {
51186,
},
["Forcecast Summon Goregek"] = {
51187,
},
["Invocar a Dajik el cazador de avispas"] = {
51188,
},
["Invoca a Zepik el cazador de Gorlok"] = {
51189,
},
["Invocar a Lafoo"] = {
51190,
},
["Invocar a Jaloot"] = {
51191,
},
["Invocar a Moodle"] = {
51192,
},
["Cosmetic - Fire Force Shield (Red)"] = {
51193,
},
["Cosmetic - Low Poly Fire"] = {
51195,
56274,
57931,
},
["Forcecast Summon Dajik"] = {
51196,
},
["Forcecast Summon Zepik"] = {
51197,
},
["Forcecast Summon Lafoo"] = {
51198,
},
["Forcecast Summon Jaloot"] = {
51199,
},
["Forcecast Summon Moodle"] = {
51200,
},
["Cosmetic - Smoking Corpse"] = {
51201,
},
["Matar necrófago"] = {
51202,
},
["Mente corroída"] = {
51203,
},
["Summon Sanguine Spirit onKill"] = {
51205,
},
["Summon Sanguine Spirit (Missile Burst)"] = {
51208,
},
["Usar el incienso de Soo-liloquio"] = {
51210,
},
["Desaparición de espíritus sanguinos"] = {
51212,
},
["Weather Shrine Active Aura"] = {
51213,
},
["Despawn Sanguine Spirit (visual)"] = {
51214,
},
["Desaparición de prisioneros de Valgarde"] = {
51215,
},
["Alchemist's Apprentice Invisbuff"] = {
51216,
},
["Esclavo de Goregek"] = {
51217,
51624,
},
["Kyle's Test Spell 2(Internal Only)"] = {
51220,
},
["Taxi a la Avanzada de la Liga de Expedicionarios"] = {
51221,
},
["Taxi Path Flavor"] = {
51222,
80010,
},
["Invocar raptor"] = {
51224,
},
["Poder de ataque aumentado 30"] = {
51225,
},
["Withered Batwing Kill Credit"] = {
51226,
},
["Muddy Mire Maggot Kill Credit"] = {
51227,
},
["Amberseed Kill Credit"] = {
51228,
},
["Chilled Serpent Mucus Kill Credit"] = {
51229,
},
["Alchemist Finklestein Kill Credit"] = {
51232,
},
["Captain Grondel Kill Credit"] = {
51233,
},
["Frenzyheart Hill Aura"] = {
51234,
},
["Dan's Passenger 1 - Abandon"] = {
51238,
},
["Mistwhisper Refuge Aura"] = {
51239,
},
["ZP - Retch! (Bunny Aura)"] = {
51241,
},
["ZP - Retch! (Bunny)"] = {
51242,
},
["Dejar estandarte"] = {
51247,
70511,
},
["Invocar estandarte de La Cruzada Argenta"] = {
51249,
},
["Dan's Eject All Passengers"] = {
51254,
},
["Smoldering Flames, Giest"] = {
51255,
},
["Cadenas de crocolisco cautivo"] = {
51256,
},
["Invocar crocolisco poseído"] = {
51257,
},
["Forcecast Summon Crocolisk"] = {
51258,
},
["Aviso de límites"] = {
51259,
51272,
56966,
1290514,
},
["Aguante aumentado 25"] = {
51263,
},
["Bendición de Zim'Abwa"] = {
51265,
},
["Pilar de Escarcha"] = {
51271,
167171,
281214,
316849,
},
["Crítico aumentado 15"] = {
51273,
},
["Agilidad aumentada 15"] = {
51274,
},
["Incinerar cadáver"] = {
51276,
},
["Defeated Argent Footman KC"] = {
51279,
},
["Summon Sanguine Spirit (Short Missile Burst)"] = {
51280,
},
["Sanguine Spirit Pre-Aura"] = {
51282,
},
["Sanguine Spirit Pre-Aura2"] = {
51283,
},
["Feed Pet - Visual"] = {
51284,
},
["Golpe sanguino"] = {
51285,
262683,
445791,
},
["Invocar a sirviente de Freya"] = {
51286,
},
["Descarga de caos"] = {
51287,
69576,
77069,
79939,
116858,
135664,
138559,
156975,
161142,
163308,
164846,
170435,
170442,
170446,
178076,
183227,
183346,
185812,
186523,
186947,
189992,
192956,
193022,
196670,
205121,
211571,
213229,
215279,
215409,
216095,
230852,
235951,
243300,
295420,
394244,
394246,
418558,
434589,
474375,
1217169,
1240170,
1257298,
1275781,
},
["Kill Tribunal Add"] = {
51288,
51289,
},
["Sed de alma"] = {
51290,
51291,
51292,
179870,
},
["Gran maestro en pesca"] = {
51293,
64484,
},
["Gran maestro cocinero"] = {
51295,
},
["Gran maestro herrero"] = {
51298,
},
["Gran maestro peletero"] = {
51301,
},
["Gran maestro alquimista"] = {
51303,
},
["Gran maestro ingeniero"] = {
51305,
},
["Voluntad inquebrantable"] = {
51307,
182234,
182496,
182497,
182531,
216693,
216699,
216700,
216701,
216702,
216703,
216704,
216705,
216706,
216707,
217042,
335629,
335635,
384073,
384074,
},
["Gran maestro sastre"] = {
51308,
},
["Gran maestro joyero"] = {
51310,
},
["Gran maestro encantador"] = {
51312,
},
["A Tangled Skein: Summon Broken Plague Sprayer"] = {
51314,
},
["Toque leproso"] = {
51315,
},
["Lobotomizar"] = {
51316,
163615,
},
["Invocar crocolisco enorme"] = {
51317,
},
["Muñeco de Freya"] = {
51318,
},
["Disfraz de helecho de arena"] = {
51319,
},
["Invocar a chamán Vekjik"] = {
51321,
},
["Telarañas"] = {
51322,
157317,
433853,
1266741,
},
["Injured Rainspeaker Quest Countdown"] = {
51323,
},
["Disparar RJR"] = {
51330,
},
["Acertar a manzana"] = {
51331,
},
["Fallo de tiro a manzana"] = {
51332,
},
["Buscar un tesoro"] = {
51333,
},
["Freya Trigger Dummy"] = {
51335,
},
["Injured Oracle Escort Start"] = {
51341,
},
["Summon Critter Test"] = {
51342,
},
["Razorpine's Fear Effect"] = {
51343,
},
["Razorpine's Fear Aura"] = {
51344,
},
["Invocar cofre Drakkari antiguo"] = {
51345,
},
["¡Paliza a Ventura y Cía.!"] = {
51346,
51348,
51351,
51352,
51353,
},
["Brillo de Ventura y Cía."] = {
51349,
51359,
51360,
},
["Sholazar Basin - Freya's Vines"] = {
51354,
},
["Lanzaarpones"] = {
51355,
},
["Vómito vil"] = {
51356,
54340,
146523,
198446,
198499,
198502,
251488,
256851,
1286778,
1286785,
1286869,
1286974,
},
["Invocar araña"] = {
51357,
149990,
183394,
200739,
309984,
1315902,
},
["Deslizarse"] = {
51358,
116552,
229142,
229144,
229148,
230040,
230041,
230042,
230043,
272173,
283275,
360868,
},
["Holy Channeling"] = {
51361,
118247,
148466,
},
["Ola de Naturaleza"] = {
51365,
},
["Miss Apple, Hit Bird"] = {
51366,
},
["Pure Evil: Entangling Roots Visual"] = {
51367,
},
["Señal de caer para estornino"] = {
51369,
},
["Invocar espectro Drakkari"] = {
51370,
},
["Lanzar manzana al suelo"] = {
51371,
},
["Canalizar relámpagos y hielo"] = {
51380,
},
["Lanzar granada"] = {
51381,
62486,
62487,
108298,
114152,
131414,
131415,
156294,
156655,
171720,
174530,
181987,
197699,
197706,
255011,
255248,
},
["Forcecast Summon Huge Crocolisk"] = {
51382,
},
["Arma de runas congelada 2"] = {
51385,
},
["Arma de runas congelada 3"] = {
51386,
},
["Arma de runas congelada 4"] = {
51387,
},
["Arma de runas congelada 5"] = {
51388,
},
["Mal en estado puro: rechazar saronita"] = {
51393,
},
["Diezmar estado"] = {
51394,
},
["Fuerza de vida"] = {
51395,
75026,
},
["Mal en estado puro: mella de Korfax"] = {
51396,
},
["Desenterrar cristal brillante"] = {
51397,
},
["Desenterrar armadura centelleante"] = {
51398,
},
["Desenterrar gema resplandeciente"] = {
51400,
},
["Desenterrar fuente abrillantada"] = {
51401,
},
["Desenterrar tesoro brillante"] = {
51402,
},
["Desaparición de manipuladores de cristal"] = {
51403,
},
["Llave de cristal de ritual"] = {
51404,
},
["Buscando un tesoro"] = {
51405,
290857,
290892,
},
["Digging for Treasure Aura"] = {
51407,
},
["Oso de batalla grande"] = {
51412,
},
["Venomous Breath Aura"] = {
51414,
},
["Aliento venenoso"] = {
51415,
1290171,
1290174,
1293336,
1293337,
1299064,
1299065,
},
["Digging for Treasure Ping"] = {
51420,
},
["Golpe destructivo"] = {
51430,
},
["Liberar poder"] = {
51431,
},
["Invocar a sirviente descerebrado"] = {
51433,
51436,
},
["Invocar a rayador"] = {
51435,
},
["Huesos humeantes"] = {
51437,
51438,
246917,
246918,
289352,
289353,
},
["Desenterrar liebre pletórica"] = {
51441,
},
["Bendición de la liebre pletórica"] = {
51442,
},
["Desenterrar insecto centelleante"] = {
51443,
},
["Brillo de insecto centelleante"] = {
51444,
},
["Check in With Bixie: Fizzcrank Airstrip to Dens of Dying Taxi"] = {
51446,
},
["Forcecast Set Oracle Friendly"] = {
51447,
},
["Oracle Intro Quest Complete"] = {
51448,
},
["Corrupción rúnica"] = {
51460,
51462,
},
["Semblante ligado al hielo"] = {
51461,
53274,
53275,
},
["Furia de los Corazón Frenético"] = {
51469,
},
["Poderío de hierro"] = {
51484,
},
["Piel de tierra"] = {
51489,
},
["Tormenta de truenos"] = {
51490,
52717,
53071,
55825,
57784,
59154,
60010,
71935,
77556,
79797,
80068,
204406,
204408,
205002,
221092,
222883,
227509,
228947,
238515,
252571,
252589,
252590,
252591,
266009,
266012,
266019,
266021,
266053,
266054,
266055,
270760,
281377,
371773,
372532,
385141,
385168,
385311,
397265,
397266,
397267,
1246513,
},
["Golpe inexorable"] = {
51491,
59039,
},
["Puño de hierro"] = {
51494,
134832,
134833,
134859,
},
["Upper Deck - Bear Mount"] = {
51495,
},
["Rayo cincelador"] = {
51496,
59034,
75184,
},
["Llamarada ardiente"] = {
51500,
58579,
86087,
122012,
131781,
183396,
183399,
206224,
228193,
228197,
228200,
247912,
288494,
427247,
},
["Clear Patrol Quests"] = {
51506,
},
["Invocar fragmentizo"] = {
51507,
},
["G.R.A.N.A.D.A. de fiesta"] = {
51508,
51510,
},
["Clear Patrol Quests II"] = {
51509,
},
["Lanzar roca de hielo"] = {
51511,
51590,
54539,
},
["Auspicio de Neltharion"] = {
51512,
},
["Clear Troll Patrol Quests"] = {
51515,
},
["Death Knight Initiate Visual"] = {
51519,
},
["Death Knight Initiate (Male, Human)"] = {
51520,
},
["Death Knight Initiate (Female, Human)"] = {
51534,
},
["Death Knight Initiate (Male, Night Elf)"] = {
51535,
},
["Death Knight Initiate (Female, Night Elf)"] = {
51536,
},
["Death Knight Initiate (Female, Dwarf)"] = {
51537,
},
["Death Knight Initiate (Male, Dwarf)"] = {
51538,
},
["Death Knight Initiate (Male, Gnome)"] = {
51539,
},
["Death Knight Initiate (Female, Gnome)"] = {
51540,
},
["Death Knight Initiate (Male, Draenei)"] = {
51541,
},
["Death Knight Initiate (Female, Draenei)"] = {
51542,
},
["Death Knight Initiate (Male, Orc)"] = {
51543,
},
["Death Knight Initiate (Female, Orc)"] = {
51544,
},
["Death Knight Initiate (Female, Troll)"] = {
51545,
},
["Death Knight Initiate (Male, Troll)"] = {
51546,
},
["Death Knight Initiate (Male, Tauren)"] = {
51547,
},
["Death Knight Initiate (Female, Tauren)"] = {
51548,
},
["Death Knight Initiate (Male, Forsaken)"] = {
51549,
},
["Death Knight Initiate (Female, Forsaken)"] = {
51550,
},
["Death Knight Initiate (Male, Blood Elf)"] = {
51551,
},
["Death Knight Initiate (Female, Blood Elf)"] = {
51552,
},
["Agarrar carne con garras"] = {
51553,
},
["Maremotos"] = {
51564,
53390,
211991,
231785,
412471,
},
["Botas guardaquitina oscuras"] = {
51568,
},
["Leotardos árticos oscuros"] = {
51569,
},
["Pechera ártica oscura"] = {
51570,
},
["Guardamuñecas árticos"] = {
51571,
},
["Yelmo ártico"] = {
51572,
},
["Patrullando"] = {
51573,
237851,
},
["Strip On Patrol Aura"] = {
51580,
},
["[DND] Creature Random Size (0 - 50)"] = {
51583,
},
["Torrente helado"] = {
51584,
209692,
},
["Estado Clamaneblina"] = {
51589,
},
["Coger prole primordial"] = {
51592,
51593,
},
["Invocar prole primordial"] = {
51595,
},
["Cocooned: Player Not On Quest"] = {
51596,
},
["Invocar a cautivo plagado"] = {
51597,
},
["Cocooned: Player On Quest"] = {
51598,
},
["Invocar a lacayo cautivo"] = {
51599,
},
["Capón"] = {
51601,
80146,
91050,
120738,
127433,
133160,
163126,
217490,
220956,
244888,
249864,
316068,
321881,
338004,
342248,
},
["Cadenas de Rhunok"] = {
51606,
51607,
},
["Arresto estático"] = {
51612,
59033,
},
["Sacerdote de Rhunok: Canal a profeta"] = {
51616,
},
["Cosmetic - Arcane Force Shield (Yellow - Chest x1.25)"] = {
51619,
},
["Sombras enfurecidas"] = {
51622,
57854,
},
["Sholazar Guardian Heartbeat"] = {
51623,
},
["Brebaje letal"] = {
51626,
197044,
},
["Estímulo venenoso"] = {
51637,
},
["Elemental Rift: Air Rift Visual"] = {
51638,
},
["Rainspeaker Canopy Aura"] = {
51639,
},
["Taunt Flag Targeting"] = {
51640,
},
["Sparktouched Haven Aura"] = {
51641,
},
["Spearborn Encampment Aura"] = {
51642,
},
["Kartak's Hold Aura"] = {
51643,
},
["Mosswalker Village Aura"] = {
51644,
},
["Skyreach Pillar Aura"] = {
51645,
},
["Invocar tierra congelada"] = {
51648,
},
["Lifeblood Pillar Aura"] = {
51649,
},
["Bristlepine Den Aura"] = {
51650,
},
["Sapphire Hive Aura"] = {
51651,
},
["River's Heart Aura"] = {
51652,
},
["Aura de guardián wolvar"] = {
51653,
},
["Gorloc Guardian Aura"] = {
51654,
},
["BOTM - Create Empty Brew Bottle"] = {
51655,
},
["Mount Mammoth Cue"] = {
51656,
},
["Bandera de Provocar"] = {
51657,
52605,
177735,
177736,
177740,
177741,
177760,
177761,
396061,
396063,
457161,
457165,
1272185,
1272188,
},
["Montar sobre mamut Partecolmillos"] = {
51658,
},
["Colocar arnés"] = {
51659,
},
["Entregar mamut"] = {
51660,
},
["Har'koa at the Altar of Har'koa: Invisibility"] = {
51666,
},
["Acortar"] = {
51667,
197020,
},
["Bridle Channel"] = {
51670,
},
["Embestir"] = {
51678,
54107,
54109,
59730,
60206,
62308,
62345,
67441,
67796,
73740,
78372,
81888,
93492,
142665,
149417,
151686,
160147,
160193,
183922,
212981,
213805,
248780,
256228,
264254,
275568,
279800,
},
["Pisotón elevador"] = {
51681,
1231329,
},
["Asesinato múltiple"] = {
51690,
57840,
57841,
57842,
61851,
133009,
133010,
163287,
163288,
170687,
194364,
305356,
305359,
305360,
307207,
318541,
319107,
385813,
385814,
424556,
424562,
424564,
470786,
474478,
474483,
1235074,
1235097,
1235100,
1248011,
1248012,
1248032,
1248035,
1248065,
1248603,
1249937,
1259915,
1263280,
},
["BOTM - Empty Bottle Throw - Resolve"] = {
51694,
},
["BOTM - Empty Bottle Throw - Impact Creature"] = {
51695,
},
["BOTM - Empty Bottle Throw - Impact Ground"] = {
51697,
},
["Honor entre ladrones"] = {
51699,
198031,
198032,
},
["Acceso al Altar de Quetz'lun"] = {
51715,
},
["Raya abisal pequeña"] = {
51716,
},
["Altar de Quetz'lun: Invocar material para ti"] = {
51717,
},
["Altar of Quetz'lun: Script Effect Player Cast Mirror Image"] = {
51718,
},
["Altar of Quetz'lun: Material You's Mirror Image Aura"] = {
51719,
},
["Dominio de Acherus"] = {
51721,
54055,
},
["Abanico de cuchillos"] = {
51723,
63753,
65955,
67706,
69921,
79584,
79851,
82789,
96098,
97667,
107105,
128044,
133085,
142163,
145422,
148140,
150981,
150982,
156676,
164463,
165755,
173104,
177105,
177119,
178053,
183936,
221515,
226063,
234278,
242485,
267354,
267357,
272380,
273606,
283676,
285005,
286361,
294868,
315951,
326459,
427000,
455907,
458582,
458639,
458654,
464353,
1216641,
1216642,
1247747,
1249931,
1260640,
1260641,
1297429,
1302106,
1302584,
},
["Complete Tenris Mirkblood Quest (TRAP)"] = {
51728,
},
["Bendición de Zim'Torga"] = {
51729,
51749,
},
["Shoot (Hemet Nesingwary)"] = {
51736,
},
["Engalanar hojarruna"] = {
51737,
51762,
51769,
51770,
51771,
},
["Rotar"] = {
51739,
51767,
328158,
328239,
330540,
},
["Efecto de Trampa de inmolación"] = {
51740,
},
["Suicide (No Log)"] = {
51744,
63417,
},
["Indica el ataque a Hemet"] = {
51748,
},
["Alaridos de los muertos"] = {
51750,
193364,
214798,
214817,
},
["Estampi pisa fuerte"] = {
51752,
},
["Domadora de elementos Dagoda: canal de Escarcha"] = {
51754,
},
["Montar sobre Estampi"] = {
51757,
},
["Reflejo de Fuego"] = {
51758,
},
["Invocar y montar a Estampi"] = {
51759,
},
["Lluvia de oscuridad"] = {
51761,
52149,
52152,
52171,
52180,
157772,
157773,
157780,
157785,
178517,
178518,
},
["Reflejo Arcano"] = {
51766,
1297440,
},
["Scourge Invasion Blood Vat Bunny"] = {
51773,
},
["Brewfest - Relay Race - Intro - Fail Quest"] = {
51778,
},
["Descarga de Pirofrío"] = {
51779,
69869,
69984,
70616,
88079,
146762,
164313,
167677,
199219,
431044,
468655,
1295919,
1295925,
},
["Invocar a protector Runa Oscura"] = {
51780,
},
["Rabieta desquiciada"] = {
51781,
51782,
},
["Descarga estática"] = {
51783,
140472,
140474,
140475,
220227,
245745,
270610,
296518,
298675,
298682,
298683,
302384,
303366,
303367,
303370,
342243,
391717,
473983,
474174,
474179,
474189,
1218189,
1219041,
1219504,
1251783,
},
["Golpe espectral"] = {
51786,
72198,
173253,
174540,
224175,
294514,
329466,
1261758,
},
["Descarga mística"] = {
51787,
},
["Alma perdida"] = {
51788,
184646,
195268,
213407,
304043,
333801,
362055,
362342,
362472,
365641,
365650,
365652,
367770,
415007,
},
["Crear trampa de inmolación"] = {
51790,
},
["Wolvar Location Ping"] = {
51791,
},
["Sitio wolvar periódico"] = {
51792,
},
["Gorloc Location Periodic"] = {
51793,
},
["Gorloc Location Ping"] = {
51794,
},
["Shadow Channelling (10 sec)"] = {
51795,
},
["Brewfest - Relay Race - Intro - Quest Complete"] = {
51798,
},
["Intelecto rúnico"] = {
51799,
},
["Poderío de Malygos"] = {
51800,
},
["Crecimiento cristalino"] = {
51805,
196776,
196783,
201165,
309442,
309456,
},
["Flujo de poder"] = {
51806,
385923,
462309,
},
["Portal de Arthas"] = {
51807,
},
["Furia de los azules"] = {
51808,
},
["Comprobación de salud de Brann"] = {
51810,
},
["Complete Tenris Mirkblood Quest (ITEM)"] = {
51812,
},
["Los líderes de Jin’Alai: invocar el tesoro de Chulo el Loco"] = {
51813,
},
["Los líderes de Jin’Alai: invocar el tesoro de Gawanil"] = {
51814,
},
["Los líderes de Jin’Alai: invocar el tesoro de Kutube'sa"] = {
51815,
},
["Tifón"] = {
51817,
55087,
61391,
88074,
88075,
91341,
97636,
97637,
132469,
144205,
162631,
164337,
292155,
292156,
371793,
421636,
421647,
424373,
},
["Zarandeo pujante"] = {
51819,
61514,
},
["Eliminar objetos retenedores"] = {
51822,
},
["Drakuru de la Plaga de Arthas"] = {
51825,
},
["Transformación drakuru"] = {
51834,
},
["Cosmetic - Channel Omni"] = {
51835,
405243,
424449,
},
["Los plátanos caen al suelo"] = {
51836,
},
["La naranja cae al suelo"] = {
51837,
},
["La papaya cae al suelo"] = {
51839,
},
["Desaparición de lanzador de fruta"] = {
51840,
},
["Añublador"] = {
51841,
},
["Chicken Location Ping"] = {
51843,
},
["Force Cast Fruit Drop Trigger"] = {
51844,
},
["Resguardo de Freya"] = {
51845,
62906,
62907,
62947,
},
["Pollo asustado"] = {
51846,
},
["Bendición de la camarera"] = {
51847,
68269,
110167,
},
["Invocar caldera perturbada"] = {
51848,
},
["Murciabadejo vampírico"] = {
51851,
},
["El Ojo de Acherus"] = {
51852,
},
["Hacha de caza de monstruos"] = {
51853,
},
["Descarga de muerte"] = {
51854,
51855,
220101,
264106,
341105,
},
["Siete veces recompensado"] = {
51856,
},
["Cuchilla de Escarcha"] = {
51857,
79093,
79810,
152432,
155289,
159240,
},
["Sifón de Acherus"] = {
51858,
51859,
},
["Breaking Through Jin'Alai: Summon Akil'zon"] = {
51861,
},
["Breaking Through Jin'Alai: Summon Zul'Aman Gods Master"] = {
51862,
},
["Breaking Through Jin'Alai: Quest Complete Force Cast"] = {
51863,
},
["Player Summon Nass"] = {
51864,
},
["Invocar a Nass"] = {
51865,
},
["Dar patada a Nass"] = {
51866,
},
["Nass Say"] = {
51867,
},
["Nass Periodic Say"] = {
51868,
},
["Recoger muestra de pelo"] = {
51870,
},
["Nass Kill Credit"] = {
51871,
},
["Muestra de pelo recogida"] = {
51872,
},
["Gusano de sangre"] = {
51873,
79893,
165763,
196361,
197509,
282186,
},
["Explosión de viento frío"] = {
51877,
191038,
},
["Tajo de hielo"] = {
51878,
},
["Corroer carne"] = {
51879,
55856,
57076,
72728,
347000,
},
["Limpiar espíritu"] = {
51886,
66056,
82341,
103550,
234893,
426213,
440012,
},
["Devolver el Ojo de Acherus"] = {
51887,
52694,
},
["Invocar ojo de Acherus"] = {
51888,
416753,
},
["Quest Accept Summon Nass"] = {
51889,
},
["Vuelo sobre el Ojo de Acherus"] = {
51890,
},
["Pero primero mi descendencia: Invocar a descendiente de Har'koa liberado"] = {
51891,
},
["Eye of Acherus Visual"] = {
51892,
},
["Bigote de Har'koa"] = {
51895,
},
["Chirrido de alma en pena"] = {
51897,
75438,
},
["Llamada de los muertos"] = {
51900,
195585,
195587,
195588,
195589,
202441,
202442,
267958,
267959,
346084,
357205,
},
["Látigo de sueño"] = {
51901,
78921,
249237,
},
["Caos"] = {
51902,
51903,
70802,
288020,
308618,
350960,
387506,
394087,
},
["Invocar necrófagos en la Cruzada Escarlata"] = {
51904,
54522,
},
["Death Knight Rune Weapon Scaling"] = {
51906,
},
["Disparar pinotajo"] = {
51907,
},
["Cosmetic - Shadowstep"] = {
51908,
127511,
137091,
1242215,
},
["Kickin' Nass and Takin' Manes: Quest Complete (Force Cast)"] = {
51909,
},
["Kickin' Nass: Quest Completion"] = {
51910,
},
["Determinación imperecedera"] = {
51915,
180718,
185561,
191239,
1257914,
},
["Undying Resolve (MAKE VISIBLE TO SUMMONER ONLY)"] = {
51916,
},
["Cosmetic Steam Blast"] = {
51920,
},
["Sueño lapso"] = {
51922,
51928,
},
["Eye of Acherus Flight (Boost)"] = {
51923,
},
["Traje de corsario"] = {
51926,
},
["Death_Decay Visual"] = {
51927,
},
["Bloody Explosion (Green)"] = {
51929,
},
["Transformación de trol de la Plaga"] = {
51930,
},
["Lanzar naranja"] = {
51931,
102865,
115678,
121903,
},
["Lanzar plátano"] = {
51932,
110216,
110217,
110220,
110221,
263700,
271645,
370998,
370999,
371043,
374095,
393945,
},
["Lanzar papaya"] = {
51933,
},
["Trigger Throw Orange"] = {
51934,
},
["Trigger Throw Bananas"] = {
51935,
},
["Trigger Throw Papaya"] = {
51936,
},
["Visual Flash"] = {
51939,
},
["Pasos de destilación completados"] = {
51941,
},
["Destilación completada"] = {
51943,
},
["Maniobra evasiva"] = {
51946,
173302,
},
["Margarita Kill Credit"] = {
51949,
},
["Suerte de Hierro Negro"] = {
51952,
},
["Hierba para pipa Hierro Negro"] = {
51953,
},
["Entusiasmado"] = {
51954,
1216212,
1234618,
1293623,
},
["Borrachuzo temible"] = {
51955,
},
["Llamada del guardián de vida"] = {
51957,
},
["Teletransporte a: Zul'Farrak"] = {
51958,
},
["Red para pollos"] = {
51959,
},
["Montura de vermis de escarcha"] = {
51960,
},
["Cobertura de pollo capturado"] = {
51961,
},
["Ofrecer ponche salvaje"] = {
51962,
},
["Incienso de torturador"] = {
51964,
},
["Disfraz de la Plaga"] = {
51966,
52191,
52192,
52842,
},
["Mojo de dios oso ártico"] = {
51967,
},
["An End to the Suffering: Quest Accept/Gossip Option"] = {
51968,
},
["Inestabilidad de disfraz de la Plaga"] = {
51971,
},
["Forge Credit"] = {
51973,
51974,
},
["Town Hall Credit"] = {
51976,
51977,
},
["Baba Jormungar"] = {
51978,
},
["Bastión Escarlata"] = {
51979,
},
["Scarlet Hold Credit"] = {
51980,
},
["Chapel Credit"] = {
51981,
51982,
},
["Ojos que ven en la distancia"] = {
51985,
},
["Sobre caballo bayo"] = {
51986,
391817,
392096,
},
["Rayos y truenos"] = {
51995,
140177,
},
["Sudario"] = {
52006,
195517,
195519,
},
["Mutagén etéreo"] = {
52009,
},
["Disfraz de la Plaga caducando"] = {
52010,
},
["Haz renovador"] = {
52011,
},
["Golpear y gruñir"] = {
52021,
},
["Forma de hierro"] = {
52022,
},
["Invocar cuenco"] = {
52023,
},
["Atraer necrófago"] = {
52037,
},
["Kill Credit Script Effect"] = {
52038,
68330,
78281,
78512,
},
["Freya Conversation Credit"] = {
52045,
},
["Bendición de Zim'Rhuk"] = {
52051,
},
["Misil buscador"] = {
52053,
67192,
260811,
260813,
260815,
260829,
260835,
260836,
260837,
260838,
287575,
287576,
312108,
312109,
312126,
1227441,
1227442,
1228335,
},
["Teletransporte de Sholazar a Un'goro"] = {
52056,
},
["Teletransporte de Un'goro a Sholazar"] = {
52057,
},
["Lanzar hachas"] = {
52059,
65573,
170673,
406962,
},
["Miedo de relámpagos"] = {
52061,
},
["Agotar"] = {
52063,
180177,
383412,
},
["Throw Bomb Periodic Aura"] = {
52065,
},
["La llamada de El Etimidiano"] = {
52066,
52081,
52082,
},
["Aura de Regeneración"] = {
52067,
57056,
},
["Blightguard Trigger Remove Disguise"] = {
52068,
},
["Eliminar disfraz de guardia de añublo"] = {
52069,
},
["Invocar a enano intrépido"] = {
52070,
},
["Ira de muerte"] = {
52071,
},
["Enano entrega naranajas"] = {
52073,
},
["Enano entrega plátanos"] = {
52074,
},
["Inmunidad de conductor de El Etimidiano"] = {
52075,
},
["Enano entrega papaya"] = {
52076,
},
["Llamas humeantes persistentes"] = {
52077,
},
["Trigger Spawn Dwarf"] = {
52078,
},
["Impacto de rayo feroz"] = {
52079,
},
["Partir huesos"] = {
52080,
},
["Cuchillo de Ahunae"] = {
52083,
52090,
},
["Drakuramas Teleport Script 01"] = {
52089,
},
["Drakuramas Teleport 01"] = {
52091,
},
["Carga eléctrica temporal"] = {
52092,
52097,
},
["Cosmetic Teleport Effect"] = {
52096,
199497,
},
["Invocar a rastreador Corazón Frenético"] = {
52100,
},
["Puños ardientes"] = {
52101,
76086,
175593,
272668,
272669,
},
["Gorloc Sleep"] = {
52102,
},
["Stealth Walk Animation"] = {
52103,
},
["Golpe ardiente"] = {
52105,
120939,
402793,
402795,
414489,
},
["Canalizar rayo"] = {
52106,
},
["Gobernadores de Conquista del Invierno"] = {
52108,
},
["Dejar troncos"] = {
52115,
},
["Fragmentos pulsantes"] = {
52117,
52118,
},
["Intensidad de Jaloot"] = {
52119,
},
["Cresa de sangre"] = {
52121,
249251,
},
["Rayo de máquina de sangre"] = {
52122,
},
["Asalto de ensombrecedor del cielo"] = {
52124,
52125,
52147,
},
["Incitar cresas"] = {
52126,
249249,
},
["Arremetida gigantesca"] = {
52139,
},
["Cadenas de Caminamoho"] = {
52140,
},
["Ojo de la Luna Negra"] = {
52141,
132789,
},
["Invocar a víctima Caminamoho"] = {
52142,
},
["Invocar runa explosiva"] = {
52144,
249268,
},
["Runa explosiva"] = {
52145,
180370,
180375,
180377,
180383,
180385,
256924,
256926,
277625,
277626,
},
["Cosmetic - Love"] = {
52148,
62011,
111786,
129486,
372036,
},
["Red de murciélago"] = {
52151,
},
["Cañón automático montado"] = {
52153,
},
["Invocar cosas brillantes"] = {
52156,
},
["Mosswalker Quest Credit"] = {
52157,
},
["Mosswalker Self Ping"] = {
52159,
},
["Rastro correcto"] = {
52160,
},
["Gekgek's Say Trigger"] = {
52161,
},
["Gekgek's Say Periodic"] = {
52162,
},
["Rastro incorrecto"] = {
52163,
},
["Scourge Invasion Blood Machine Beam, Vat"] = {
52164,
},
["Cosmetic - Stun Permanent (no anim)"] = {
52165,
},
["Blood Machine Bunny Dest Machine OnSpawn"] = {
52168,
},
["Saquear a víctima Caminamoho"] = {
52170,
},
["El famoso sombrero de don Carlos"] = {
52172,
},
["Descifrar"] = {
52175,
104581,
123542,
123545,
123602,
283065,
},
["Tumba del Sin Corazón"] = {
52182,
},
["Ataduras de sumisión"] = {
52185,
},
["Noto una alteración: Invocar a gatito de Har'koa"] = {
52186,
},
["I Sense a Disturbance: Character Force Cast From Gossip"] = {
52187,
},
["I Sense a Disturbance: Abandon Vehicle"] = {
52189,
},
["Invocar vehículo de gárgolas"] = {
52190,
},
["Force Cast Scourge Disguise"] = {
52193,
},
["Force Cast Summon Gargoyle"] = {
52194,
},
["Vencedor Razaescarcha"] = {
52196,
},
["Pergamino en cofre"] = {
52198,
},
["Vic's Plane Dummy"] = {
52199,
},
["Invocar máquina voladora de Vic"] = {
52200,
},
["Disparo de Gundam"] = {
52201,
52202,
},
["Vuelo en gárgola: abandonar vehículo"] = {
52203,
},
["Eyectar pasajero 3"] = {
52205,
64631,
94673,
95204,
290115,
},
["Salto magullador de cara"] = {
52206,
52631,
69504,
71164,
83008,
},
["Devorar humanoide"] = {
52207,
52632,
53110,
53111,
69503,
71163,
83007,
},
["Rainspeaker Treasures: Invisibility"] = {
52213,
},
["Rainspeaker Treasures: See Invisibility"] = {
52214,
},
["Kartak and Sparktouched: Invisibility"] = {
52215,
},
["Kartak and Sparktouched: See Invisibility"] = {
52217,
},
["Máquina voladora de Vic"] = {
52218,
},
["El aliento de Har'koa"] = {
52219,
},
["Vacío de la fuente de almas"] = {
52222,
},
["Chapotear"] = {
52223,
},
["Cosmetic - Infected Wounds"] = {
52225,
},
["Aterrizar máquina voladora"] = {
52226,
56793,
},
["Diluir caldera de añublo"] = {
52227,
},
["Infectado por peste"] = {
52230,
},
["Efecto de caldera diluida"] = {
52231,
},
["Invocar a guardia de añublo asustado"] = {
52232,
},
["Teleport Visual (Evil)"] = {
52233,
52235,
},
["Summon Pumpkin Burst Delay"] = {
52236,
},
["Pisotón destrozador"] = {
52237,
59529,
142771,
157291,
157307,
157308,
157310,
157311,
211785,
269674,
275552,
319188,
322978,
445559,
},
["Templar"] = {
52238,
52654,
52661,
308452,
1268828,
},
["Drakuramas Teleport Script 02"] = {
52239,
},
["Drakuramas Teleport 02"] = {
52240,
},
["Dark Banish State"] = {
52241,
},
["Foundation for Revenge: Soul Font Void Channel"] = {
52242,
},
["Orange Radiation, Small"] = {
52243,
},
["Embelesar geist"] = {
52244,
},
["Cosechar cristal de añublo"] = {
52245,
},
["Dan's Passenger 2 - Abandon"] = {
52246,
},
["Seleccionar cristal como objetivo"] = {
52247,
},
["Kill Credit - Blighted Geist"] = {
52248,
},
["Maleficio de Aire de Quetz'lun"] = {
52249,
},
["Maleficio de Quetz'lun"] = {
52250,
},
["Palo de maleficios de Quetz'lun"] = {
52251,
},
["Canalizar embelesar"] = {
52252,
52389,
52487,
53102,
},
["Cohetes aire-aire"] = {
52254,
},
["Motor en llamas"] = {
52255,
},
["Vic's Flying Machine Validate"] = {
52256,
},
["Invocar cristal de añublo recolectado"] = {
52258,
},
["Vic's Flying Machine Aggro Dummy"] = {
52259,
},
["Vic's Flying Machine Aggro Periodic"] = {
52260,
},
["Trampa de cristal de añublo recolectado"] = {
52261,
},
["¡Acorralado y furioso!"] = {
52262,
},
["Caballo robado"] = {
52263,
},
["Entregar caballo robado"] = {
52264,
},
["Repo"] = {
52265,
},
["Llamar al jinete oscuro"] = {
52266,
},
["Desaparición de caballo"] = {
52267,
},
["Ráfaga de relámpagos"] = {
52269,
54916,
137233,
138196,
224128,
},
["Colisión violenta"] = {
52271,
168944,
168959,
168961,
279696,
279697,
},
["Consumir górloc"] = {
52274,
},
["Reino de las Sombras"] = {
52275,
52357,
52359,
52693,
260542,
441868,
1266188,
},
["Invocar a Kartak"] = {
52276,
},
["Invocar destrero de la Muerte"] = {
52277,
52291,
52382,
},
["Maleficio de Fuego de Quetz'lun"] = {
52278,
},
["Hell Hath a Fury: High Priestess Tua-Tua on Burn"] = {
52279,
},
["Destrero desatado"] = {
52280,
},
["Llama del vidente"] = {
52281,
},
["Rugido del Señor de la Guerra"] = {
52283,
},
["Maleficio de Escarcha de Quetz'lun"] = {
52287,
},
["Invocar jinete oscuro de Acherus"] = {
52289,
},
["Elementos dominados"] = {
52290,
},
["Desaparición de jinete oscuro de Acherus"] = {
52294,
},
["DK 1"] = {
52298,
52299,
52300,
52301,
52312,
},
["Hell Hath a Fury: High Priest Hawinni on Frozen"] = {
52303,
},
["Carga furiosa"] = {
52305,
52311,
101025,
138062,
138063,
202224,
202225,
227510,
272646,
364133,
364180,
364183,
364187,
392233,
392235,
392236,
392597,
418637,
418639,
418640,
418642,
419877,
419879,
425029,
425031,
455846,
455848,
455851,
455853,
1242453,
1242543,
},
["Esputo recogido"] = {
52306,
},
["Esputo de hidra"] = {
52307,
},
["Coger muestra de esputo"] = {
52308,
},
["Voluntad de guerrero"] = {
52309,
},
["Iniciar carrera de Destrero de la muerte"] = {
52313,
52360,
},
["Dejar cargas"] = {
52315,
},
["Defender"] = {
52317,
62552,
62719,
64100,
64101,
66482,
142174,
142392,
236018,
260830,
269110,
415971,
415975,
427342,
427359,
},
["Embate de leñador"] = {
52318,
},
["Réquiem de jinete"] = {
52319,
},
["Hell Hath a Fury: Random Circumference Point Ice Chunk"] = {
52320,
},
["Perseverancia de los dioses"] = {
52321,
52323,
},
["Detonar cargas"] = {
52322,
},
["Deflagración de carro de la Plaga"] = {
52324,
},
["Explode Scourgewagon:Roller"] = {
52325,
},
["Abalanzarse a las Sombras"] = {
52327,
},
["Moco maleable"] = {
52328,
70852,
70853,
72295,
72296,
72297,
341879,
341880,
341881,
},
["Explode Scourgewagon:Frame"] = {
52329,
},
["Explode Scourgewagon:Grill"] = {
52330,
},
["Explode Scourgewagon:Wheel"] = {
52332,
},
["Invocar a Soo-brada"] = {
52333,
},
["Rezumar petróleo"] = {
52334,
},
["Soltar Disfraz de la Plaga"] = {
52335,
},
["DK 1 Trigger Missile"] = {
52336,
52337,
},
["Espíritu de Har'koa"] = {
52340,
},
["Mal hirviente"] = {
52342,
},
["Krik'Thir Subboss Aggro Trigger"] = {
52343,
},
["Mal ancestral"] = {
52345,
},
["Facultades de jinete"] = {
52347,
},
["Iniciar carrera"] = {
52348,
293258,
},
["Apoderar"] = {
52349,
52350,
},
["Protección de Quetz'lun"] = {
52351,
},
["Devorar carne"] = {
52352,
52467,
58758,
58762,
70393,
245101,
323696,
330586,
337943,
},
["Script Effect - Creature Capture GUID to Dot Variable"] = {
52353,
},
["Script Effect - Creature Attack GUID from Dot Variable"] = {
52354,
},
["Quest Complete Credit Credit"] = {
52355,
},
["Zarpas prestas"] = {
52358,
},
["Carrera mortal completa"] = {
52361,
},
["Llamada de jinete"] = {
52362,
},
["Llamar a Salanar"] = {
52363,
},
["Teletransportar defensores"] = {
52364,
},
["Split Teleport (Horde) (Boat 1)"] = {
52365,
},
["Ritual de Quetz'lun"] = {
52366,
},
["You Reap What You Sow: Quetz'lun's Ritual 02"] = {
52367,
},
["Detonar explosivos"] = {
52369,
52371,
},
["Periodic Despawn Check"] = {
52370,
},
["Reclamar poder"] = {
52381,
265578,
},
["Cosmetic - Periodic Cower Effect"] = {
52384,
},
["Cosmetic - Periodic Cower"] = {
52385,
},
["You Reap What You Sow: Ritual Bunny Channel"] = {
52388,
},
["Embelesar sirviente de Drakuru"] = {
52390,
},
["Tierra agostada"] = {
52392,
52393,
78904,
84324,
114460,
114461,
114463,
114464,
114465,
126856,
126858,
126859,
126862,
126865,
129243,
146221,
146223,
146225,
146228,
146402,
146404,
151766,
151767,
151775,
194324,
227481,
227482,
247135,
247136,
283833,
283834,
283836,
294563,
294709,
294904,
295664,
296375,
370468,
372820,
372825,
373139,
373152,
402401,
402431,
402437,
402444,
405887,
},
["Enfurecer feroz"] = {
52400,
},
["Fuerza aturdidora"] = {
52402,
},
["Invocar gólem fundido"] = {
52405,
},
["WotLK Prologue Light Beam"] = {
52407,
},
["Explosión de seforio"] = {
52408,
66676,
},
["Destructive Ward Kill Credit"] = {
52409,
},
["Colocar carga de seforio"] = {
52410,
54026,
},
["Darmuk Kill Credit Pulse"] = {
52412,
},
["Darmuk Kill Credit to Master"] = {
52413,
},
["Arrastrar vagoneta"] = {
52414,
52465,
52595,
},
["Llevar seforio"] = {
52415,
52418,
66271,
},
["Invocar vagoneta"] = {
52416,
141550,
141554,
},
["Soltar carga de seforio"] = {
52417,
},
["Desvío"] = {
52419,
52420,
52879,
59181,
92614,
92615,
114274,
128346,
184778,
256711,
},
["Wyrmrest Defender: On Low Health Boss Emote to Controller - Random"] = {
52421,
},
["Zero Tolerance Heartbeat Script"] = {
52422,
},
["Traumatismo craneal"] = {
52425,
},
["Servant of Drakuru Heartbeat Periodic"] = {
52426,
},
["WotLK Prologue Light Beam, minor"] = {
52427,
},
["Force Unit to cast Light Beam, minor"] = {
52428,
},
["Mente alabeada"] = {
52430,
},
["Cuerpo alabeado"] = {
52431,
},
["Golpe de inmolación"] = {
52433,
59530,
},
["Cañón Escarlata"] = {
52435,
},
["Asalto con cañón Escarlata"] = {
52436,
},
["Invocar a enjambrista deslizante"] = {
52438,
52439,
},
["Enjambre"] = {
52440,
56158,
56159,
56281,
157920,
157921,
157936,
214450,
214456,
225202,
310414,
446272,
1266549,
1266553,
},
["Enfriarse"] = {
52441,
52443,
},
["Maestro de cañón Escarñata"] = {
52447,
},
["Summon Skittering Infector Periodic"] = {
52448,
},
["Invocar a infeccioso deslizante"] = {
52449,
52450,
},
["Invocar necrófagos"] = {
52451,
52478,
70612,
102603,
102604,
102607,
306097,
},
["Breaking Through Jin'alai: Summon Jan'Alai"] = {
52452,
},
["Breaking Through Jin'Alai: Summon Halazzi"] = {
52453,
},
["Breaking Through Jin'Alai: Summon Nalorakk"] = {
52454,
},
["Supresión de regeneración de salud de vehículo JcJ"] = {
52455,
},
["Soldados de Drak'aguul"] = {
52457,
},
["Órdenes de Drak'aguul"] = {
52458,
},
["Finalizar ronda"] = {
52459,
},
["Rabia imparable"] = {
52461,
53172,
54356,
},
["Esconderse en vagón de mina"] = {
52462,
52463,
},
["Invocar a minero Escarlata"] = {
52464,
},
["Maldición Drakkari"] = {
52466,
},
["Ofrenda del Cosechador"] = {
52479,
52481,
52482,
},
["Explotar necrófago"] = {
52480,
58825,
},
["Har'koa at Zim'Torga: Invisibility & Mod Scale"] = {
52483,
},
["Zim'Torga: Ver invisibilidad de Har'koa en Zim'Torga"] = {
52484,
},
["Altar of Har'koa: ver invisibilidad de Har'koa en el Altar de Har'koa"] = {
52485,
},
["You Reap What You Sow: Quest Complete Force Cast"] = {
52486,
},
["Embelesar abominación hinchada"] = {
52488,
},
["You Reap What You Sow: Respawn Chain Bunnies"] = {
52489,
},
["Transformación de fantasma de minero Escarlata"] = {
52490,
52505,
},
["Esclarecimiento elemental"] = {
52495,
},
["Flatular"] = {
52497,
59564,
},
["Scarlet Ghoul Counter"] = {
52500,
},
["Empowered Moonkin Aura"] = {
52503,
},
["Presencia de Patafuria"] = {
52507,
},
["Lleno a rebosar"] = {
52508,
52510,
52811,
59576,
59579,
59580,
},
["Ofrenda de Tharon'ja"] = {
52509,
},
["Oracle Faction Tracking Quest"] = {
52511,
},
["Web Wrap - Kill Webs"] = {
52512,
},
["Gothik Ghoul Ping"] = {
52513,
52514,
},
["Wolvar Faction Tracking Quest"] = {
52515,
},
["Lleno a rebosar : hueso"] = {
52516,
},
["Scarlet Ghoul Credit"] = {
52517,
},
["Summon Artruis Quest Complete"] = {
52518,
},
["Necrofaplosión"] = {
52519,
52672,
53278,
53632,
58137,
},
["Explode Abomination:Meat"] = {
52520,
},
["Zurrar a necrófago"] = {
52521,
},
["Hemotoxina"] = {
52522,
52871,
58781,
58782,
354124,
1291471,
},
["Explode Abomination:Bloody Meat"] = {
52523,
},
["Telarañas cegadoras"] = {
52524,
59365,
85826,
},
["Bilis de miseria"] = {
52527,
58810,
245119,
},
["Split Teleport (Horde) (Boat 2)"] = {
52528,
},
["Invocar anguila Nadacieno"] = {
52533,
},
["Fixate Trigger"] = {
52536,
74926,
1285906,
},
["Bola de cañón"] = {
52539,
62244,
89697,
89757,
91788,
95491,
95495,
135337,
135349,
135602,
182227,
184164,
184166,
184168,
185455,
185457,
},
["Forceitem Goregek"] = {
52542,
},
["Forceitem Dajik"] = {
52544,
},
["Forceitem Zepik"] = {
52545,
},
["Iniciar comprobación de muerte"] = {
52546,
},
["Forceitem Lafoo"] = {
52547,
},
["Forceitem Jaloot"] = {
52548,
},
["Forceitem Moodle"] = {
52549,
},
["Sueño wolvar"] = {
52550,
},
["Árbol de vida potenciado"] = {
52553,
},
["Dispel Scarlet Ghoul Credit Counter"] = {
52555,
},
["Invocar a Drostan"] = {
52556,
},
["Force Master to Cast Summon"] = {
52559,
},
["Invocar sangre del dios antiguo"] = {
52560,
},
["Atrapazombis de Arthas"] = {
52562,
},
["Corrupción del dios antiguo"] = {
52564,
82356,
82361,
82363,
},
["Explosión trol"] = {
52565,
105310,
252291,
},
["Quijotes de cobalto"] = {
52567,
},
["Cinturón de cobalto"] = {
52568,
},
["Botas de cobalto"] = {
52569,
},
["Pechera de cobalto"] = {
52570,
},
["Yelmo de cobalto"] = {
52571,
},
["Sobrehombros de cobalto"] = {
52572,
},
["Drostan On Spawn"] = {
52573,
},
["Combustible para la hoguera: explosión de trol"] = {
52575,
},
["Pulso electromagnético"] = {
52576,
54735,
54750,
467559,
1213380,
},
["Explode Troll:Meat"] = {
52578,
},
["Explode Troll:Bloody Meat"] = {
52580,
},
["Flesh Visual"] = {
52582,
},
["Influencia del dios antiguo"] = {
52583,
},
["Influencia de los dioses antiguos"] = {
52584,
},
["Cue Drostan Response Set 1"] = {
52585,
},
["Assign Kill Credit to Master"] = {
52587,
64095,
},
["Escape del grifo esquelético"] = {
52588,
52589,
},
["Forcecast See Chicken Invis"] = {
52591,
},
["Maldición de fatiga"] = {
52592,
59368,
76094,
},
["Fingir muerte de abominación hinchada"] = {
52593,
},
["Forcecast See Treasure Invis"] = {
52594,
},
["Medallón de Mam'toth"] = {
52596,
},
["Capítulo 2"] = {
52597,
277270,
},
["El Bastión de Ébano: Capítulo 2, La Tribuna"] = {
52598,
},
["Fuera de control"] = {
52599,
94754,
109432,
118397,
118399,
128795,
128796,
142149,
152374,
152375,
156738,
156739,
166613,
166614,
218436,
225470,
228160,
232719,
237357,
266308,
266312,
266314,
267186,
267187,
273157,
274142,
274144,
276744,
281599,
281610,
287713,
287714,
287901,
296303,
297458,
327419,
327420,
330262,
335858,
372535,
377810,
382607,
382609,
382612,
382613,
1231030,
},
["Mamut enfurecido"] = {
52600,
},
["Enraged Mammoth: Trample Aura for On Death Kill Credit"] = {
52607,
},
["Lanzar linterna"] = {
52608,
81764,
},
["Bramido voraz"] = {
52610,
1234681,
1235118,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Visual 01"] = {
52614,
},
["Carámbano"] = {
52615,
148012,
148013,
148014,
148015,
148016,
148017,
148018,
148019,
148020,
148021,
148022,
148023,
170225,
170293,
198543,
198545,
214124,
214125,
214126,
214127,
214130,
214752,
214753,
214754,
214755,
214756,
1258082,
1258084,
1258091,
1258109,
1258110,
1271116,
1271126,
1271153,
1271155,
1271163,
1271164,
1271196,
},
["Invocar a cabecilla Drakkari"] = {
52616,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Visual 02"] = {
52617,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Visual 03"] = {
52618,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Glow Visual"] = {
52619,
},
["Drakkari Chieftain Kill Credit"] = {
52620,
},
["Runa de moho"] = {
52622,
},
["Poder rúnico"] = {
52623,
138214,
189096,
195191,
},
["Postcombustión"] = {
52624,
59183,
148579,
279655,
285569,
},
["Espada en cofre"] = {
52625,
},
["Flechazo en la cara"] = {
52627,
},
["Runas de batalla"] = {
52630,
},
["Golpe de Vacío"] = {
52633,
60590,
102598,
186292,
190224,
430157,
472271,
1226803,
1231882,
1240853,
1240854,
1269926,
},
["Escudo de Vacío"] = {
52634,
58813,
102599,
115236,
115240,
132711,
157234,
160312,
165880,
430748,
430754,
430758,
445262,
1231932,
1237689,
1257181,
1264148,
1271770,
},
["Acelerar"] = {
52635,
58820,
209006,
209617,
209618,
220186,
220188,
226067,
260943,
281258,
294701,
314489,
372702,
372703,
},
["Alterar tiempo"] = {
52636,
61084,
102602,
294491,
},
["See Acherus Invisibility"] = {
52637,
},
["Cowardly Peasant Trigger"] = {
52638,
},
["Forzar forja"] = {
52640,
},
["Manteo cargado de manantial"] = {
52641,
},
["Armas romas"] = {
52642,
52643,
59143,
59144,
},
["Alijos embrujados: maestro de maleficios"] = {
52644,
},
["Frigid Breach Area Aura"] = {
52646,
},
["Maleficio de agonía"] = {
52647,
},
["Maleficio de lenguas"] = {
52652,
},
["Quitamaleficios de tiki"] = {
52655,
},
["Cosmetic - Stun Permanent (Freeze Anim)"] = {
52656,
},
["Vórtice temporal"] = {
52657,
58816,
102600,
245089,
374811,
374822,
374836,
374837,
424144,
},
["Sobrecarga estática"] = {
52658,
52659,
53337,
76650,
92067,
92068,
135596,
136036,
191602,
},
["Ola Arcana"] = {
52660,
58817,
102601,
245090,
1239716,
},
["Spark of Ionar Visual"] = {
52662,
},
["Random Lightning Visual"] = {
52663,
56327,
56914,
64785,
},
["Random Lightning Visual Effect"] = {
52664,
56328,
56915,
64784,
449847,
},
["Expulsar enfermedad"] = {
52666,
58824,
},
["Spark of Ionar Visual Trigger"] = {
52667,
59833,
},
["Espada de Yara"] = {
52668,
},
["Ceremonia de derviche tiki"] = {
52669,
},
["Enchanted Tiki Dervish: Enchanted Tiki Dervish Glow Visual"] = {
52670,
},
["Quemar arqueado"] = {
52671,
59834,
},
["Tiki de Drek'Maz"] = {
52673,
},
["Conjuro mágico de Tiri"] = {
52674,
},
["Drakuramas Teleport Script 03"] = {
52676,
},
["Drakuramas Teleport 03"] = {
52677,
},
["Teleporter Scepter Aura"] = {
52678,
},
["Red Radiation"] = {
52679,
54189,
76013,
},
["Voltarus Blight Beam RH"] = {
52681,
},
["Honor Challenge: Summon Challenge Flag Object"] = {
52682,
},
["Necrófago Escarlata"] = {
52683,
},
["Grifo de la Plaga"] = {
52685,
},
["Voltarus Blight Beam LH"] = {
52686,
},
["Bombard the Ballistae: Knockback"] = {
52687,
},
["Voltarus Blight Beam 02"] = {
52688,
},
["Salto de necrófago"] = {
52689,
52690,
},
["Asesinato de jinente"] = {
52692,
},
["Muñeco de vudú"] = {
52695,
122151,
285402,
289948,
},
["Cadenas constrictoras"] = {
52696,
58823,
79589,
139647,
},
["Brebaje especial de Noth"] = {
52697,
},
["Runa de Tordon"] = {
52698,
},
["Fundir runa"] = {
52699,
},
["Relámpago cargado"] = {
52700,
52701,
52710,
64889,
64975,
137542,
140268,
162257,
162261,
162263,
198733,
198734,
202886,
202887,
220569,
220581,
220597,
259744,
266056,
288128,
288129,
303607,
368294,
1219712,
1237033,
1287980,
},
["Tótem avizor cargado"] = {
52703,
},
["Choque avizor"] = {
52705,
},
["Crear caldera de peste"] = {
52706,
},
["See Noth Invisibility"] = {
52707,
},
["Robar carne"] = {
52708,
52709,
52711,
52712,
},
["Tejido de runas"] = {
52713,
},
["Runa revitalizante"] = {
52714,
},
["Aterrorizado"] = {
52716,
133494,
134544,
134863,
135079,
187463,
240278,
274190,
290022,
432663,
466943,
466945,
},
["Cue Drostan Response Set 2"] = {
52725,
},
["Cue Drostan Response Set 3"] = {
52726,
},
["Cue Drostan Response Set 4"] = {
52727,
},
["Cue Drostan Response Set 5"] = {
52728,
},
["Cue Drostan Response Set 6"] = {
52729,
},
["Cue Drostan Response Set 7"] = {
52730,
},
["Cue Drostan Response Set 8"] = {
52731,
},
["Cowardly Citizen Trigger"] = {
52732,
},
["Brazales de almas encadenadas"] = {
52733,
},
["Balanza de Dajik"] = {
52734,
52735,
},
["Vitela de encantamiento"] = {
52739,
},
["Lanzar arma"] = {
52740,
59138,
59259,
135676,
135691,
135878,
138775,
138785,
138793,
138993,
138996,
138999,
139000,
158659,
158660,
158662,
166081,
1263448,
},
["Tintura de Ensalmador Oscuro"] = {
52741,
},
["Guantazo en la cabeza"] = {
52743,
},
["Invocar a Chispa"] = {
52746,
},
["Apetito voraz"] = {
52748,
52749,
326054,
445263,
445264,
445265,
},
["Bala impactante"] = {
52754,
59148,
346832,
},
["Multidisparo de impacto"] = {
52755,
59147,
},
["Invocar silla para pescar de Drostan"] = {
52757,
},
["Flecha penetrante"] = {
52758,
113479,
113559,
113564,
},
["Red con púas"] = {
52761,
146774,
414463,
414464,
414465,
415037,
1250189,
1250191,
},
["Arco soldado"] = {
52762,
52763,
59085,
59086,
59097,
217725,
413818,
},
["Flecha serrada"] = {
52764,
},
["Distorsión temporal"] = {
52766,
80353,
96794,
121546,
145534,
158372,
158382,
162128,
173106,
189359,
227665,
244645,
250240,
252456,
267575,
287925,
342242,
350249,
395980,
397571,
428941,
456662,
456666,
459065,
459070,
459074,
},
["Alcalde Quimby"] = {
52768,
},
["Dispersar"] = {
52770,
83078,
83087,
88097,
88098,
88100,
88101,
106824,
106837,
106838,
123610,
129042,
129043,
233261,
237127,
237129,
237131,
270322,
326890,
},
["Maldición de esfuerzo"] = {
52772,
},
["Renovar acero"] = {
52774,
59160,
},
["Invocar a escolta"] = {
52775,
243696,
},
["Desaparición de Chispa"] = {
52776,
},
["Golpe persuasivo"] = {
52781,
},
["Teletransporte a El Bastión de Ébano"] = {
52782,
},
["Teletransporte a Tierras de la Peste del Este"] = {
52784,
},
["Interrogation Quest Credit"] = {
52794,
},
["Invocar vaina de semilla"] = {
52796,
},
["Interrogatorio"] = {
52805,
52806,
224026,
231637,
250836,
295773,
295775,
295776,
295816,
295826,
295827,
345598,
345989,
346028,
347949,
348350,
353414,
},
["Furia de arrabio"] = {
52812,
60430,
77777,
96917,
103905,
141532,
141534,
388721,
388724,
457803,
458910,
},
["Vientos árticos"] = {
52814,
162319,
162320,
},
["Llave del señor de la guerra Zol'Maz"] = {
52815,
},
["Rampage: Akali Chain Anchor On Disturb"] = {
52816,
},
["Glifo"] = {
52817,
},
["Derrame de añublo"] = {
52822,
},
["Crecimiento de flor de Dalaran"] = {
52828,
},
["Crecimiento de flor de Dalaran: invocar flores"] = {
52832,
},
["Rampage: Akali's Chains - Left Front Paw"] = {
52833,
},
["Rampage: Akali's Chains - Right Front Paw"] = {
52834,
},
["Rampage: Akali's Chains - Right Rear Paw"] = {
52837,
},
["Rampage: Akali's Chains - Left Rear Paw"] = {
52838,
},
["Summon Escort Aura"] = {
52839,
},
["Rampage: Akali's Aura Counter"] = {
52841,
},
["Tinta de resplandor lunar"] = {
52843,
},
["Rampage: Rear Paw Invisible Stun Channel"] = {
52844,
},
["Transformación de montura de la Fiesta de la Cerveza (Cambio de facción)"] = {
52845,
},
["Puerto a Coren"] = {
52850,
},
["Escort Dummy 00"] = {
52851,
},
["Victoria"] = {
52852,
96908,
97121,
106564,
109234,
109382,
144477,
148512,
170975,
178821,
216434,
246910,
247202,
298477,
298566,
298596,
298597,
298656,
298658,
298660,
298662,
298664,
298666,
300497,
300861,
300928,
302285,
304097,
311273,
333428,
333429,
333430,
333433,
404560,
419571,
419582,
419589,
420417,
420431,
420443,
420470,
420471,
420473,
422702,
422703,
422704,
423796,
429790,
429792,
429793,
429794,
429804,
429805,
429806,
429807,
429808,
429809,
429845,
429846,
429847,
429980,
430413,
430414,
431672,
431711,
1221275,
1238518,
1245928,
1266474,
1266475,
1283254,
},
["Wolvar Bowing"] = {
52853,
52854,
},
["Cosmetic - Low Poly Fire (with Sound)"] = {
52855,
71597,
},
["Sumisión"] = {
52859,
323138,
},
["Desenfreno: efecto de drenar poder"] = {
52860,
},
["Devorar viento"] = {
52862,
},
["Teletransporte de traición drakuru"] = {
52863,
},
["Devorar agua"] = {
52864,
},
["Pulso de combate"] = {
52865,
},
["Viento esquilador"] = {
52870,
317258,
},
["Forceitem Xink's Shredder"] = {
52872,
},
["Herida abierta"] = {
52873,
1266488,
},
["Oracle Flip"] = {
52876,
52877,
},
["Contraataque"] = {
52881,
52883,
106522,
213386,
213389,
401296,
},
["Trampa de púas"] = {
52886,
52887,
189222,
189223,
324305,
324343,
331321,
331341,
331349,
331353,
400340,
},
["Disparo envenenado"] = {
52889,
},
["Golpe penetrante"] = {
52890,
91426,
196656,
226783,
315277,
315281,
315282,
320249,
},
["Canción de viento y agua"] = {
52892,
},
["Mitigar hechizos"] = {
52896,
52898,
59176,
59177,
},
["Transformación de Koltira"] = {
52899,
},
["Descarga de truenos"] = {
52905,
52906,
52907,
59167,
151153,
151154,
151160,
390449,
415901,
416557,
416729,
417210,
444407,
444418,
444420,
},
["Desenterrar chinche contrariada"] = {
52917,
},
["Barrera antimagia"] = {
52918,
205725,
205727,
},
["Nube venenosa"] = {
52919,
361343,
361368,
438825,
438826,
438827,
438832,
},
["Aplastar bichos venenosos"] = {
52920,
},
["La penitencia del inquisidor"] = {
52922,
52923,
},
["Punición de Valroth"] = {
52926,
},
["Desenterrar cobertura de chinche contrariada"] = {
52928,
},
["Invocar restos de Valroth"] = {
52929,
},
["Rampage: Quest Complete Force Cast"] = {
52932,
},
["Jaleo: Invocar al maestro de los dioses de Zul'Aman"] = {
52933,
},
["Desenfreno: Invocar a Akil'zon"] = {
52934,
},
["Desenfreno: Invocar a Halazzi"] = {
52935,
},
["Desenfreno: Invocar a Jan'alai"] = {
52936,
},
["Desenfreno: Invocar a Nalorakk"] = {
52937,
},
["Baba acre"] = {
52938,
},
["Vómito de baba acre"] = {
52939,
},
["¡A dormir!"] = {
52940,
},
["Canto de limpieza"] = {
52941,
},
["Ola de choque latente"] = {
52942,
52961,
59836,
59837,
},
["Remolino de relámpagos"] = {
52943,
54429,
61915,
61916,
63482,
63483,
126522,
309666,
461081,
461085,
},
["See Chapel Invisibility"] = {
52950,
},
["Chapel Invisibility"] = {
52951,
},
["Cosmetic - Fire Force Shield Dark State"] = {
52952,
},
["Convocación de profeta de Akali"] = {
52956,
},
["Nova de relámpagos"] = {
52960,
56495,
56502,
57322,
59835,
64216,
65279,
77601,
84544,
136489,
136490,
140574,
140628,
160860,
160863,
220106,
235766,
235874,
270957,
278458,
358131,
},
["Recoger agua Toquesol"] = {
52963,
},
["Frenesí chisposo"] = {
52964,
52965,
52966,
56322,
56323,
56324,
},
["Crear corazón de sangre Toquesol"] = {
52967,
},
["Ira corazón de sangre"] = {
52968,
},
["Diseminación"] = {
52972,
},
["Rugido feroz"] = {
52974,
259913,
285994,
285996,
285998,
290574,
290575,
456146,
},
["Absorción frígida"] = {
52979,
52980,
},
["Ensangrentar la espada de Rejek"] = {
52981,
52992,
},
["Inmunidad de Akali"] = {
52982,
},
["Aturdimiento de Akali"] = {
52989,
},
["Bandera de duelo"] = {
52991,
88371,
192125,
275889,
303758,
1269623,
1277757,
},
["Ritual de aniquilación de Akali"] = {
52993,
},
["Victoria en duelo"] = {
52994,
88372,
},
["¡Duelo!"] = {
52996,
88369,
447171,
},
["Compulsión de Har'koa"] = {
53004,
},
["Glifo de Espinas"] = {
53008,
},
["Convocation at Zol'Heb: Removef Akali's Stun"] = {
53010,
},
["Glifo de robustez salvaje"] = {
53013,
},
["Invocar a Campeón Anub'ar"] = {
53014,
53064,
53090,
53826,
},
["Invocar a nigromante Anub'ar"] = {
53015,
53066,
53092,
53827,
},
["Invocar a maligno de cripta Anub'ar"] = {
53016,
53065,
53091,
53828,
},
["Trabazón con la Tierra"] = {
53019,
56425,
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
["Cuerno de fecundidad"] = {
53020,
},
["Desafío de Har'koa"] = {
53029,
},
["Paracaídas de cruzado"] = {
53031,
},
["Aluvión de garras"] = {
53032,
53033,
76490,
76491,
80365,
80367,
92796,
97776,
97777,
147557,
147558,
147559,
147560,
219858,
219859,
317846,
317847,
454367,
454370,
1320835,
1320837,
},
["Fijar salud aleatoria"] = {
53034,
147532,
},
["Invocar a Campeón Anub'ar periódico"] = {
53035,
},
["Invocar a nigromante Anub'ar periódico"] = {
53036,
},
["Invocar a maligno de cripta Anub'ar periódico"] = {
53037,
},
["Didgeridoo de contemplación"] = {
53038,
},
["Desplegar paracaídas"] = {
53039,
75741,
},
["La ciencia de la mezcla"] = {
53042,
},
["Bramido tempestuoso"] = {
53047,
},
["Aluvión cargado"] = {
53049,
53051,
54025,
61581,
61583,
61584,
},
["Kungaloosh"] = {
53056,
53285,
},
["Esencia cristalina"] = {
53058,
},
["Lanza con punta envenenada"] = {
53059,
54630,
59178,
390245,
413814,
458425,
1283001,
},
["Refugio"] = {
53061,
188058,
197134,
263275,
263276,
263278,
266213,
267048,
267144,
272144,
272564,
291226,
310841,
},
["Dejar árbol"] = {
53063,
},
["Crear poder verdadero de la tempestad"] = {
53067,
},
["Enfoque rúnico"] = {
53069,
59153,
61579,
61596,
139497,
},
["Orden de huargen"] = {
53070,
},
["Sangre de huargen"] = {
53073,
53087,
53088,
53089,
},
["Bomba de pinchos"] = {
53074,
53075,
132712,
132715,
285275,
285276,
285285,
},
["Trampa volátil"] = {
53076,
53079,
334558,
334559,
334561,
334563,
},
["Trampa enredadora"] = {
53077,
53078,
346320,
346323,
346325,
},
["Disfraz de la Cruzada Escarlata"] = {
53081,
53083,
},
["Mini Tyrael"] = {
53082,
},
["Rechazar Trampa volátil"] = {
53084,
},
["Crear empuñadura de Tyrael"] = {
53085,
},
["Disparo de veraplata"] = {
53093,
53193,
},
["Mordedura de huargen infectada"] = {
53094,
53174,
},
["Llamada de huargen"] = {
53095,
},
["Sentencia de Quetz'lun"] = {
53096,
},
["Portal: Acherus"] = {
53097,
},
["Efecto de portal: Acherus"] = {
53098,
53099,
},
["Escort Dummy 01"] = {
53100,
},
["Embelesar trol Sangreañublo"] = {
53103,
},
["Foco de la Plaga"] = {
53104,
},
["Acherus Portal Dummy"] = {
53105,
},
["Champion Reaction Trigger"] = {
53106,
},
["Capítulo 3"] = {
53107,
},
["Dusk Dummy"] = {
53108,
},
["Dusk Enter Dummy"] = {
53109,
},
["Vuelo de vencedor Razaescarcha"] = {
53112,
},
["Descarga de muerte congelada"] = {
53114,
53115,
55414,
},
["Agarrón volador"] = {
53116,
},
["Asalto con balista"] = {
53117,
53118,
},
["Cosmetic Flame Dart"] = {
53119,
},
["Teletransporte a: Dalaran - Rasganorte"] = {
53140,
},
["Efecto de portal: Dalaran"] = {
53141,
},
["Portal: Dalaran - Rasganorte"] = {
53142,
121847,
},
["Cosmetic - Arcane Force Shield Dark State (x2.00)"] = {
53143,
},
["Lanzar explosivos de Ventura y Cía."] = {
53145,
},
["Tienes baba de necrófago"] = {
53146,
},
["Tienes tripas de abominación"] = {
53147,
},
["Tienes cristal de añublo"] = {
53149,
},
["Vete a buscar tripas de abominación"] = {
53150,
},
["Vete a buscar baba de necrófago"] = {
53153,
},
["Vete a buscar cristal de añublo"] = {
53158,
},
["Dancing Rune Weapon Visual"] = {
53160,
},
["Invocar cabeza de vigía de tormenta"] = {
53162,
53171,
},
["Desaparición de criado"] = {
53163,
},
["Casco de vigía de tormenta"] = {
53166,
},
["Montar sobre Rejek"] = {
53170,
},
["Invocar a los Razaescarcha"] = {
53173,
},
["Puertas principales de telaraña"] = {
53177,
},
["Puerta lateral de telaraña"] = {
53185,
},
["Agro a Sasha"] = {
53206,
},
["Disparo de quimera"] = {
53209,
53353,
80012,
171454,
171457,
204304,
342049,
344120,
344121,
},
["Apocalipsis"] = {
53210,
53745,
99232,
183329,
183330,
202618,
202690,
214839,
220143,
256479,
275699,
316961,
343755,
343758,
1252004,
},
["Post-apocalipsis"] = {
53211,
53212,
},
["Vertex Color Pink"] = {
53213,
},
["Asesinato"] = {
53214,
60045,
60046,
60047,
64063,
88812,
179792,
179796,
201345,
223582,
226392,
325395,
333406,
341586,
341587,
341859,
341861,
411073,
411083,
426895,
436867,
436870,
436923,
436934,
436963,
436971,
440650,
442573,
},
["Atracción congelada"] = {
53218,
53219,
},
["Tormenta violenta"] = {
53229,
53250,
},
["Disparos perforadores"] = {
53234,
},
["Energía inestable"] = {
53235,
62217,
62451,
62454,
62865,
62922,
116994,
116997,
227529,
227532,
242894,
247644,
247645,
247646,
295579,
295587,
295613,
350455,
365229,
365255,
420275,
423572,
435813,
438583,
438751,
464980,
1243905,
1262535,
1262536,
},
["Pulverizador de peste"] = {
53236,
},
["Afinar la puntería"] = {
53238,
63468,
260228,
393952,
},
["Eliminar Ofrenda de Tharon'ja"] = {
53242,
},
["Aparición de energía inestable"] = {
53247,
},
["Vigorización"] = {
53253,
53397,
53398,
71881,
71882,
71883,
71884,
71885,
71886,
71887,
71888,
},
["Comprobar restablecimiento"] = {
53255,
},
["Granada de saronita"] = {
53261,
54466,
},
["Bestias exóticas"] = {
53270,
},
["Llamada del amo"] = {
53271,
54216,
62305,
272682,
357148,
384633,
384638,
387788,
387802,
387803,
1224810,
1241871,
},
["Reclamo explosivo"] = {
53273,
},
["Cristal de puño congelado"] = {
53279,
},
["Activador de explosivo volátil"] = {
53281,
},
["Cristal de la tormenta violenta"] = {
53286,
},
["Cristal de energía inestable"] = {
53287,
},
["Vuelo - Onequah a la Brecha de la Luz"] = {
53288,
53289,
},
["Picaduras ponzoñosas"] = {
53295,
53296,
},
["Vuelo - Páramos de Poniente a la Brecha de la Luz"] = {
53310,
53311,
},
["Aparición de cráneo de mascota"] = {
53315,
},
["Calavera fantasmal"] = {
53316,
},
["Machacar telarañas"] = {
53322,
59347,
},
["Auto-oveja"] = {
53325,
},
["Lanzar carnada de lobo"] = {
53326,
},
["Land Flying Machine Credit"] = {
53328,
56794,
},
["Aporrear no-muerto"] = {
53329,
},
["Animar huesos"] = {
53334,
53336,
78122,
78123,
90768,
90769,
466100,
},
["Stormwind Harbor Flight - Peaceful"] = {
53335,
},
["Shoot Primer"] = {
53340,
},
["Runa de cuchilla de hielo"] = {
53343,
332944,
},
["Runa del cruzado caído"] = {
53344,
},
["Asalto con flechas"] = {
53345,
53348,
53349,
},
["Indicador de muertes de Corazón frenético"] = {
53346,
},
["Frenzyheart Kill Credit"] = {
53347,
},
["Niebla extintiva"] = {
53350,
},
["Disparo mortal"] = {
53351,
79525,
79526,
173642,
317004,
319274,
320976,
435162,
435163,
1232550,
},
["Fuerza del Corazón frenético"] = {
53355,
53357,
},
["Etymidian Exit Dummy"] = {
53364,
},
["Fuerza impía"] = {
53365,
},
["Poder de los Magnos"] = {
53371,
53372,
},
["Cerveza fuerte de Cebatruenos"] = {
53373,
},
["Cólera santificada"] = {
53376,
171648,
317866,
326731,
},
["Tormenta divina"] = {
53385,
58127,
66006,
79970,
107107,
111338,
135404,
150674,
162641,
163888,
165744,
167993,
173087,
174333,
183897,
184043,
184857,
210369,
213843,
221720,
224239,
228256,
242701,
267345,
283588,
315943,
357849,
423593,
444705,
1235205,
1246765,
1250819,
1270856,
1272310,
1272311,
1272317,
1272332,
1272333,
1272334,
},
["GPS (Gran Posicionamiento Sistemático)"] = {
53389,
},
["Mezclar fuerza secreta del Corazón Frenético"] = {
53392,
},
["Forceitem Thunderbrew's Hard Ale"] = {
53396,
},
["Nube ácida"] = {
53400,
59419,
86071,
244742,
321225,
321227,
462283,
},
["Vuelo - Zim'Torga a la Brecha de la Luz"] = {
53402,
53404,
},
["Capítulo 4 (Epílogo)"] = {
53405,
},
["Agarrón de telaraña"] = {
53406,
56640,
57731,
59106,
59420,
59421,
202462,
263996,
374713,
374716,
374733,
384991,
416746,
436353,
},
["Anchor Here New"] = {
53415,
},
["Energizar cristal pulido"] = {
53416,
},
["Teletransporte a las Cámaras de Piedra"] = {
53422,
53423,
288106,
},
["Lanzar pelambre de oso"] = {
53425,
},
["Forja de runas"] = {
53428,
53431,
53441,
439568,
},
["Trampa para osos"] = {
53432,
61385,
191031,
191033,
199333,
199337,
199340,
199341,
199343,
203493,
203494,
216143,
220075,
282843,
282845,
},
["Teletransporte a Cavernas del Tiempo: Stratholme"] = {
53435,
53436,
},
["Partedorsales"] = {
53437,
199541,
},
["Incitar horror"] = {
53438,
},
["Destripadora de arcanita"] = {
53440,
57361,
},
["WotLK Prologue Frozen Shade Visual"] = {
53444,
},
["WotLK Prologue Frozen Shade, Summon"] = {
53447,
},
["WotLK Prologue Frozen Shade, Face Player"] = {
53449,
},
["WotLK Prologue Frozen Shade Summon Aura"] = {
53459,
},
["WotLK Prologue Frozen Shade Speech"] = {
53460,
},
["Tinta de medianoche"] = {
53462,
},
["Devolver carne"] = {
53463,
},
["Split Teleport (Alliance) (Boat 1)"] = {
53464,
},
["Split Teleport (Alliance) (Boat 2)"] = {
53465,
},
["Remover caldera"] = {
53466,
54510,
},
["Enjambre parasitante"] = {
53467,
53468,
59430,
59431,
66118,
66125,
66240,
276669,
276671,
450632,
450634,
450636,
450637,
},
["Set Oracle Faction Friendly"] = {
53475,
},
["Rugido de sacrificio"] = {
53480,
67481,
278454,
},
["Sangre de los rinocerontes"] = {
53482,
280069,
},
["Set Wolvar Faction Honored"] = {
53487,
},
["Cabezota"] = {
53490,
63896,
},
["Forcecast Set Wolvar Honored"] = {
53492,
},
["Llamas disparadas"] = {
53496,
},
["Arrinconado"] = {
53497,
161128,
},
["Aparecer"] = {
53500,
54850,
56508,
65982,
66947,
66949,
75764,
76485,
81948,
82185,
93319,
120458,
120475,
134451,
157782,
157825,
157826,
158789,
183438,
196939,
197207,
213457,
214028,
227366,
249364,
253997,
255692,
255888,
257301,
259565,
259812,
264053,
265322,
276688,
316310,
317529,
337265,
337580,
349790,
350519,
350807,
351191,
354607,
355280,
355289,
355791,
357325,
358279,
358745,
358746,
359118,
359147,
359996,
362478,
362485,
363792,
367238,
367390,
370421,
376648,
376717,
388571,
400141,
406252,
406253,
406269,
409109,
412219,
414870,
420196,
426967,
427765,
431366,
432920,
434858,
442532,
445720,
448025,
454219,
454897,
457690,
457692,
457694,
463895,
463904,
463918,
466859,
1216960,
1219377,
1219378,
1232783,
1237370,
1237821,
1237982,
1238820,
1238823,
1242600,
1253944,
1284557,
1284582,
1290810,
1299756,
1300646,
1302034,
1302070,
1302806,
1302866,
1303329,
1303508,
1303510,
1303514,
1303515,
1303516,
1303517,
1303518,
1303522,
1303525,
1304622,
1304686,
1304692,
1304730,
1304732,
1306003,
1306084,
1307027,
1308124,
1308382,
1308612,
1310144,
1311166,
1311567,
1311652,
1311708,
1311784,
1311960,
1312231,
1312246,
1312352,
1312473,
1312480,
1312739,
1312744,
1312751,
1312847,
1315086,
1315735,
1316325,
1317672,
1317691,
1317698,
1317700,
1317706,
1317710,
1318223,
1318224,
1318828,
1318925,
1319338,
1319471,
1319494,
1319495,
1319496,
1319574,
1319599,
1319696,
1319698,
1319699,
1319795,
1319798,
1319799,
1319800,
1319801,
1319802,
1319808,
1320893,
1320985,
1320986,
1320987,
1321109,
1321110,
1321111,
1321533,
1321534,
1321536,
1321537,
1321538,
1321539,
1323712,
1323713,
1323714,
1323715,
1323716,
1323717,
1323718,
1323719,
1323720,
1323721,
1323722,
1323723,
1323724,
1323725,
1323905,
1323906,
1331350,
1331352,
},
["Llamas chisporroteantes"] = {
53504,
},
["Crematoria VO"] = {
53510,
},
["Frozen Shade, Climax Spawn"] = {
53513,
},
["WotLK - Summon Frozen Shade, Climax"] = {
53518,
},
["Alfazaques carroñeros"] = {
53520,
53521,
431734,
461134,
},
["Invocar huesos gélidos"] = {
53525,
},
["Aparición de Púa de hielo"] = {
53539,
},
["Señal de la Luz"] = {
53563,
53651,
53652,
88852,
177168,
177173,
177174,
214926,
295724,
295725,
465402,
1279302,
},
["Frío hambriento"] = {
53570,
61058,
79092,
},
["Infusión de Luz"] = {
53576,
54149,
234281,
235213,
235214,
240218,
241315,
242621,
250389,
253093,
253098,
253099,
356717,
458213,
1230304,
1258661,
1266837,
},
["Martillo del honrado"] = {
53595,
54423,
66867,
66903,
66904,
66905,
88263,
150627,
150628,
171922,
177896,
221647,
249690,
249691,
282073,
317854,
339091,
},
["Invocar dardo Anub'ar"] = {
53599,
},
["Escudo del honrado"] = {
53600,
132403,
264112,
290491,
415091,
420094,
1230795,
1251859,
1270616,
1270617,
},
["Dardo"] = {
53602,
59349,
120142,
120143,
307335,
354760,
},
["Degeneración"] = {
53605,
107558,
},
["La luz del alba"] = {
53606,
53644,
53645,
53658,
},
["Invocar asesino Anub'ar"] = {
53609,
53610,
},
["Anub'ar Assasssin Visual Passive"] = {
53611,
},
["Summon Anub'ar Guardian Trigger"] = {
53613,
},
["Invocar a guardián Anub'ar"] = {
53614,
},
["Invocar a venomante Anub'ar"] = {
53615,
},
["Scourge Aggro Aura"] = {
53623,
53624,
},
["Hero Aggro Aura"] = {
53627,
53628,
},
["Añublo profano"] = {
53640,
53641,
115989,
115994,
460448,
},
["El poder de Mograine"] = {
53642,
58361,
},
["Semilla de fuego"] = {
53649,
357434,
357583,
},
["Aparición de Alexandros Mograine"] = {
53667,
},
["Proc de Colmillos envenenados"] = {
53668,
53703,
},
["Colmillos envenenados"] = {
53669,
53704,
275752,
275753,
276216,
276217,
472525,
472539,
},
["Festín de almas"] = {
53677,
53685,
71203,
181973,
182189,
185274,
188663,
188920,
201468,
207693,
207697,
218280,
256577,
259147,
440861,
444072,
444842,
449706,
450752,
1232310,
1237270,
},
["Resguardo de herborista"] = {
53678,
},
["Carga de Mograine"] = {
53679,
53683,
},
["Reprimenda"] = {
53680,
96231,
134008,
173085,
250288,
277600,
283616,
420090,
451441,
},
["Batalla de Garok"] = {
53681,
},
["Cinturón de la tundra verdeante"] = {
53686,
},
["Almete de la tundra verdeante"] = {
53687,
},
["Botas de la tundra verdeante"] = {
53688,
},
["Brazales de la tundra verdeante"] = {
53689,
},
["Hombreras de la tundra verdeante"] = {
53690,
},
["Vic Dummy"] = {
53697,
},
["Vientos feroces"] = {
53699,
53700,
210934,
210942,
210975,
210976,
210977,
210978,
251069,
268664,
},
["Renacimiento de la Crematoria"] = {
53702,
},
["Carga de Tirion"] = {
53705,
53706,
},
["On Patrol Heartbeat Script"] = {
53707,
},
["Shadow Summon Visual"] = {
53708,
},
["Clear DAILY Patrol SUBQuests 00"] = {
53712,
},
["Clear DAILY Patrol SUBQuests 01"] = {
53713,
},
["Clear DAILY Patrol SUBQuests 02"] = {
53715,
},
["Clear DAILY Patrol SUBQuests 03"] = {
53716,
},
["Derribo de explosión de cadáver"] = {
53730,
},
["Elixir de cólera"] = {
53746,
53841,
},
["Elixir de versatilidad"] = {
53747,
53847,
},
["Fuerza poderosa"] = {
53748,
74254,
},
["Elixir de gurú"] = {
53749,
53848,
},
["Poción de alquimista demente"] = {
53750,
53895,
},
["Elixir de entereza poderosa"] = {
53751,
53898,
},
["Elixir de consistencia inferior"] = {
53752,
53899,
},
["Sueño de pesadilla"] = {
53753,
},
["Frasco de la vermis de escarcha"] = {
53755,
53901,
},
["Inmunidad a Aturdir"] = {
53757,
},
["Frasco de sangrepiedra"] = {
53758,
53902,
},
["Frasco de ira infinita"] = {
53760,
53903,
},
["Indestructible"] = {
53762,
},
["Abrir portal de las Sombras"] = {
53765,
200603,
},
["Scourge Haunt Visual"] = {
53770,
},
["Transmutar: vida eterna en sombra"] = {
53771,
},
["Scourge Haunt Visual, Face Player and give GUID"] = {
53772,
},
["Transmutar: vida eterna en fuego"] = {
53773,
},
["Transmutar: fuego eterno en agua"] = {
53774,
},
["Transmutar: fuego eterno en vida"] = {
53775,
},
["Transmutar: aire eterno en agua"] = {
53776,
},
["Transmutar: aire eterno en tierra"] = {
53777,
},
["Transmutar: sombra eterna en tierra"] = {
53779,
},
["Transmutar: sombra eterna en vida"] = {
53780,
},
["Transmutar: tierra eterna en aire"] = {
53781,
},
["Transmutar: tierra eterna en sombra"] = {
53782,
},
["Transmutar: agua eterna en aire"] = {
53783,
},
["Transmutar: agua eterna en fuego"] = {
53784,
},
["Force player to Summon Scourge Haunt"] = {
53786,
},
["Empacho de pociones"] = {
53787,
96329,
},
["Drake Flag Visual"] = {
53797,
},
["Aceite de pigmeo"] = {
53805,
53806,
53808,
53812,
},
["Injured Oracle Quest Ready"] = {
53807,
},
["Empujar gargantilla embrujada"] = {
53810,
},
["Forcecast Summon Shaman"] = {
53815,
},
["Enseñar: Portón de la muerte"] = {
53821,
58351,
317557,
},
["Ir a Capilla de la Esperanza de la Luz"] = {
53823,
},
["Trigger Response"] = {
53829,
},
["Rubí escarlata llamativo"] = {
53830,
},
["Sangrita llamativa"] = {
53831,
},
["Sangrita delicada"] = {
53832,
},
["Poción de sanación rúnica"] = {
53836,
},
["Poción de maná rúnica"] = {
53837,
},
["Poción de sanación resurgente"] = {
53838,
},
["Poción de maná helada"] = {
53839,
},
["Elixir de agilidad poderosa"] = {
53840,
},
["Cristal de sol sutil"] = {
53843,
},
["Sangrita ostentosa"] = {
53844,
},
["Cristal de sol liso"] = {
53845,
},
["Sangrita luminosa"] = {
53852,
},
["Calcedonia rígida"] = {
53854,
},
["Cristal de sol rápido"] = {
53856,
},
["Cristal de sol místico"] = {
53857,
},
["Cristal de sombras soberano"] = {
53859,
},
["Cristal de sombras cambiante"] = {
53860,
},
["Cristal de sombras destellante"] = {
53861,
},
["Cristal de sombras misterioso"] = {
53865,
},
["Cristal de sombras del defensor"] = {
53869,
},
["Jade oscuro dentado"] = {
53870,
},
["Cristal de sombras de guardián"] = {
53871,
},
["Citrino enorme con inscripciones"] = {
53872,
},
["Cristal de sombras con grabados"] = {
53873,
},
["Citrino enorme de Campeón"] = {
53874,
},
["Citrino enorme rutilante"] = {
53875,
},
["Citrino enorme fiero"] = {
53876,
},
["Citrino enorme mortal"] = {
53877,
},
["Citrino enorme luciente"] = {
53879,
},
["Citrino enorme diestro"] = {
53880,
},
["Citrino enorme pujante"] = {
53882,
},
["Cristal de sombras velado"] = {
53883,
},
["Citrino enorme empecinado"] = {
53884,
},
["Citrino enorme temerario"] = {
53885,
},
["Citrino enorme incondicional"] = {
53891,
},
["Cristal de sombras de precisión"] = {
53892,
},
["Citrino enorme resuelto"] = {
53893,
},
["Cristal de sombras intemporal"] = {
53894,
},
["Poción de pesadillas"] = {
53900,
},
["Poción de rejuvenecimiento potente"] = {
53904,
},
["Poción indestructible"] = {
53905,
},
["Jade oscuro liviano"] = {
53917,
},
["Jade oscuro regio"] = {
53918,
},
["Jade oscuro resistente"] = {
53919,
},
["Jade oscuro fuerte"] = {
53920,
},
["Cristal de sombras purificado"] = {
53921,
},
["Jade oscuro brumoso"] = {
53922,
},
["Jade oscuro de relámpagos"] = {
53923,
},
["Jade oscuro turbio"] = {
53924,
},
["Jade oscuro energizado"] = {
53925,
},
["Jade oscuro radiante"] = {
53932,
},
["Jade oscuro destrozado"] = {
53933,
},
["Calcedonia sólida"] = {
53934,
},
["Poción de Protección contra lo Arcano poderosa"] = {
53936,
},
["Poción de Protección contra la Escarcha poderosa"] = {
53937,
},
["Poción de Protección contra las Sombras poderosa"] = {
53938,
},
["Poción de Protección contra el Fuego poderosa"] = {
53939,
},
["Calcedonia chispeante"] = {
53941,
},
["Poción de Protección contra la Naturaleza poderosa"] = {
53942,
},
["Calcedonia tormentosa"] = {
53943,
},
["Rubí escarlata delicado"] = {
53945,
},
["Rubí escarlata luminoso"] = {
53946,
},
["Brillo del otoño sutil"] = {
53948,
},
["Rubí escarlata ostentoso"] = {
53949,
},
["Rubí escarlata preciso"] = {
53951,
},
["Zafiro celestial sólido"] = {
53952,
},
["Zafiro celestial chispeante"] = {
53954,
},
["Zafiro celestial tormentoso"] = {
53955,
},
["Brillo del otoño pulido"] = {
53957,
},
["Zafiro celestial rígido"] = {
53958,
},
["Brillo del otoño místico"] = {
53960,
},
["Brillo del otoño rápido"] = {
53961,
},
["Ópalo crepuscular soberano"] = {
53962,
},
["Ópalo crepuscular cambiante"] = {
53963,
},
["Ópalo crepuscular intemporal"] = {
53965,
},
["Ópalo crepuscular purificado"] = {
53966,
},
["Ópalo crepuscular misterioso"] = {
53968,
},
["Ópalo crepuscular del defensor"] = {
53972,
},
["Ópalo crepuscular de guardián"] = {
53974,
},
["Topacio monarca con inscripciones"] = {
53975,
},
["Ópalo crepuscular con grabados"] = {
53976,
},
["Topacio monarca de Campeón"] = {
53977,
},
["Topacio monarca rutilante"] = {
53978,
},
["Topacio monarca mortal"] = {
53979,
53988,
},
["Ópalo crepuscular destellante"] = {
53980,
},
["Topacio monarca luciente"] = {
53981,
},
["Topacio monarca pujante"] = {
53984,
},
["Ópalo crepuscular velado"] = {
53985,
},
["Topacio monarca empecinado"] = {
53986,
},
["Topacio monarca temerario"] = {
53987,
},
["Topacio monarca diestro"] = {
53991,
},
["Topacio monarca incondicional"] = {
53993,
},
["Ópalo crepuscular de precisión"] = {
53994,
},
["Esmeralda del bosque dentada"] = {
53996,
},
["Esmeralda del bosque liviana"] = {
53997,
},
["Esmeralda del bosque regia"] = {
53998,
},
["Esmeralda del bosque resistente"] = {
54000,
},
["Esmeralda del bosque fuerte"] = {
54001,
},
["Esmeralda del bosque brumosa"] = {
54003,
},
["Esmeralda del bosque turbia"] = {
54005,
},
["Esmeralda del bosque de relámpagos"] = {
54009,
},
["Esmeralda del bosque energizada"] = {
54011,
},
["Esmeralda del bosque radiante"] = {
54012,
},
["Esmeralda del bosque destrozada"] = {
54014,
},
["Set Oracle Faction Honored"] = {
54015,
},
["Forcecast Set Oracle Honored"] = {
54016,
},
["Sangrita precisa"] = {
54017,
},
["Topacio monarca fiero"] = {
54019,
},
["Transmutar: poderío eterno"] = {
54020,
},
["Topacio monarca resuelto"] = {
54023,
},
["Ebon Hold Spirit Healer Res"] = {
54027,
},
["¡Intruso!"] = {
54028,
54029,
63986,
63987,
63990,
63991,
225512,
225574,
302835,
336498,
},
["Unsummon Scourge Haunt"] = {
54035,
},
["Lanzar recuerdo embrujado"] = {
54039,
},
["[PH] Dalaran Lamp Lighter"] = {
54040,
},
["Eliminar recuerdo embrujado"] = {
54041,
},
["Encender lámpara"] = {
54047,
60535,
223388,
},
["Mordedura de las Sombras"] = {
54049,
138750,
169883,
251423,
270599,
272944,
272945,
278732,
285239,
287974,
313929,
360861,
360874,
387322,
387327,
1217881,
1231356,
1231366,
1293101,
1296896,
},
["Locate Mistwhisper Quest Complete"] = {
54056,
},
["Locate Mosswalker Quest Complete"] = {
54057,
},
["¡Eres un...! (efectos4)"] = {
54059,
},
["Test - Get Attack Power"] = {
54060,
},
["Símbolo de caza de monstruos"] = {
54063,
},
["Forcecast Remove Retainer Items"] = {
54068,
},
["Devolver símbolo de caza de monstruos"] = {
54070,
},
["Daga de caza de monstruos"] = {
54071,
},
["Bola de boxeo pasiva"] = {
54072,
54075,
54077,
54078,
54079,
54080,
},
["Validar taxi a Reposo Estelar"] = {
54076,
},
["Agua bendita de caza de monstruos"] = {
54086,
},
["Lanzar cristal de añublo"] = {
54087,
},
["Soltar disfraz"] = {
54089,
},
["Juego de caza de monstruos"] = {
54092,
},
["Hacerse amigo de vástago azur"] = {
54101,
},
["Invocar esfera etérea"] = {
54102,
54137,
54138,
61337,
61338,
61339,
},
["Niebla de añublo"] = {
54104,
54105,
},
["Llamar vástago azur"] = {
54106,
},
["Dalaran Alliance Guard Teleport Call"] = {
54108,
},
["Summon Target Visual"] = {
54111,
},
["Get the Key: Vaelen's Chains - Left Hand"] = {
54112,
},
["Corazón del fénix"] = {
54114,
55709,
},
["Explosión de cristal de añublo"] = {
54115,
},
["Maná bajo"] = {
54116,
227089,
227091,
},
["Dalaran Alliance Guard Teleport Trap"] = {
54126,
},
["Dalaran Horde Guard Teleport Call"] = {
54128,
},
["Dalaran Horde Guard Teleport Trap"] = {
54129,
},
["Image of Arthas Visual Effect"] = {
54134,
},
["Golpe poderoso"] = {
54135,
130466,
229608,
251897,
330417,
346346,
},
["Infusión de Sangreañublo"] = {
54136,
},
["Power Ball Visual"] = {
54139,
54141,
},
["Transformación de Svala"] = {
54140,
54205,
},
["Svala en transformación de Arthas"] = {
54142,
},
["Tamaño de explorador de la Brigada de los Páramos de Poniente"] = {
54144,
},
["¡Eres un...! (efectos5)"] = {
54145,
},
["¡Eres un...! (efectos6)"] = {
54147,
},
["Pegar puñetazo al chico"] = {
54156,
54157,
},
["¡Eres un...! (efectos7)"] = {
54162,
},
["Invocar jugadores"] = {
54164,
},
["Santuario del hacedor"] = {
54166,
},
["Comprobación de Arrastrar vagoneta"] = {
54173,
},
["Incitar"] = {
54174,
54175,
153923,
186885,
250829,
},
["Fervor de Zepik"] = {
54176,
54177,
},
["Robustez de Goregek"] = {
54178,
54179,
},
["An End to the Suffering: Quest Completion Script"] = {
54182,
},
["An End to the Suffering: Quest Complete"] = {
54183,
},
["Tajo con garra"] = {
54185,
131133,
431640,
},
["Robot cohete de cuerda"] = {
54187,
},
["Lifeblood Dummy"] = {
54190,
},
["Succionar sangrevida"] = {
54191,
},
["Furia de la tierra"] = {
54193,
211541,
},
["Cólera de la tierra"] = {
54195,
},
["Vuelo en clima frío"] = {
54197,
54198,
227026,
},
["Vulnerabilidad de pesadilla"] = {
54199,
},
["Salva de tromba Arcana"] = {
54202,
59483,
},
["Power Ball Damage Trigger"] = {
54207,
59476,
},
["Lanzar cristal de portal"] = {
54209,
},
["Frasco de mojo puro"] = {
54212,
54213,
},
["Enfrentamiento con el Rey Exánime"] = {
54215,
},
["Elixir de fuerza poderosa"] = {
54218,
},
["Elixir de protección"] = {
54220,
},
["Poción de velocidad"] = {
54221,
},
["Poción de magia salvaje"] = {
54222,
},
["Descubrimiento de alquimia"] = {
54225,
},
["Explosión de agua"] = {
54237,
59520,
77571,
84376,
90524,
100598,
148111,
172186,
195378,
226848,
241509,
267969,
268989,
270811,
271568,
299747,
307732,
385293,
388944,
389401,
400078,
400990,
414038,
443596,
449709,
450908,
464509,
},
["Duel Aura Check 01"] = {
54238,
},
["Zarpas de hielo"] = {
54240,
60915,
},
["Basta"] = {
54245,
},
["Muerte de Drakuru"] = {
54248,
},
["Quemadura de lava"] = {
54249,
54251,
59470,
59594,
175294,
},
["Misil calavera drakuru"] = {
54250,
},
["Aparición de calavera de Drakuru"] = {
54253,
},
["Glóbulo de agua"] = {
54258,
54260,
54264,
54265,
54266,
54267,
54268,
},
["Salpique"] = {
54259,
297975,
297976,
297985,
297986,
298238,
298240,
298958,
335674,
},
["Aparición de escrito Argenta"] = {
54270,
},
["Reducción del tiempo de reutilización de Atracción letal"] = {
54271,
},
["Aumentar daño con hechizos de no-muertos 100"] = {
54288,
},
["Asesino de no-muertos 170"] = {
54289,
},
["Disparo de telaraña"] = {
54290,
59362,
86834,
99847,
248552,
},
["WotLK Prologue Dual-plagued Brain Summon Aura"] = {
54295,
},
["Summon Argent Knight (Alliance)"] = {
54296,
},
["WotLK Prologue Dual-plagued Brain, Summon"] = {
54298,
},
["WotLK Prologue Dual-plagued Brain Speech"] = {
54299,
},
["Invocar a matriarca Osoguerra"] = {
54301,
56345,
},
["Argent Knight Despawn Control Aura"] = {
54302,
},
["Force Player Stance"] = {
54304,
},
["Hojas humeantes"] = {
54305,
},
["Burbuja protectora"] = {
54306,
179038,
197875,
299344,
},
["Summon Argent Knight (Horde)"] = {
54307,
},
["Invocar a caballero Argenta"] = {
54308,
},
["Marca de oscuridad"] = {
54309,
54310,
59352,
59353,
},
["Enjambre de escarabajos de la cripta"] = {
54313,
54317,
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
111350,
141553,
141693,
141694,
141712,
147363,
214055,
214056,
372544,
372546,
},
["Unarmed Attack Visual"] = {
54325,
},
["Estandarte de El Alba Argenta"] = {
54329,
54471,
},
["Ride TEST Skater"] = {
54335,
},
["Zuramat Add"] = {
54341,
54351,
},
["Zuramat Add 2"] = {
54342,
54358,
59747,
},
["Empujado al Vacío"] = {
54343,
},
["Golpe marchitador"] = {
54345,
},
["Cosmetic 1h Attack"] = {
54350,
},
["Bocarda de marca \"S\""] = {
54353,
},
["Señuelo explosivo"] = {
54359,
56463,
},
["Detonador a distancia"] = {
54360,
157267,
1296191,
},
["Al Vacío"] = {
54361,
59743,
108968,
118594,
134977,
155524,
157036,
157037,
201382,
207714,
207716,
208438,
278998,
302884,
303852,
309492,
309493,
316662,
},
["Invocar a centinela del Vacío"] = {
54369,
},
["Sybil Force Reaction"] = {
54376,
},
["Grizzly Hills - Pit Fighting Spectator - Say"] = {
54377,
},
["Ráfaga"] = {
54379,
105219,
122532,
125054,
173081,
179579,
193263,
213979,
221209,
221210,
221211,
240443,
243237,
267778,
269002,
309703,
324210,
334335,
336351,
336352,
355798,
355801,
357440,
357450,
366566,
372130,
374569,
375614,
378055,
378057,
388635,
412430,
441005,
454388,
466183,
1217872,
1217884,
1217998,
1248453,
1260682,
1260683,
1260684,
1288455,
1288457,
},
["Copia de Disparar"] = {
54380,
},
["Misil de tiro con arco"] = {
54383,
},
["Disparo medio"] = {
54384,
},
["Vigilancia de Darmuk"] = {
54386,
},
["Level 1 Optic Link"] = {
54393,
},
["Level 2 Optic Link"] = {
54394,
},
["Level 3 Optic Link"] = {
54395,
},
["Vínculo óptico"] = {
54396,
84298,
},
["Baile de Tyrael"] = {
54398,
},
["Muro de agua"] = {
54400,
301109,
301802,
396743,
},
["Rechazar mina terrestre"] = {
54402,
69725,
},
["Piedra de la Plaga"] = {
54403,
},
["Flecha de práctica"] = {
54405,
},
["Muñeco de tiro con arco"] = {
54407,
},
["From Their Corpses, Rise!: Summon Corrupted Scarlet Onslaught"] = {
54415,
},
["Rayo de dolor"] = {
54416,
54438,
59523,
59525,
},
["Rayo de sufrimiento"] = {
54417,
54442,
59524,
},
["Argent Tome Bunny Spawn"] = {
54418,
},
["Sabiduría Argenta"] = {
54419,
},
["Entregar grifo"] = {
54420,
},
["Haz Tronaforjado"] = {
54430,
},
["Sparksocket AA: Aggro Check"] = {
54432,
},
["Espacio aéreo hostil"] = {
54433,
406608,
},
["Sparksocket AA: Periodic Aura"] = {
54434,
},
["Random Circumference Point Feather Brown"] = {
54455,
},
["Random Circumference Point Feather Red"] = {
54456,
},
["Random Circumference Point Feather Blue"] = {
54457,
},
["Disfraz de Brunnhildar"] = {
54461,
},
["Rayo de artífice"] = {
54464,
},
["Embate a cara saltarina"] = {
54468,
},
["Sangre de Sseratus"] = {
54482,
},
["Vigor de Sseratus"] = {
54483,
},
["Invocar serpiente Drakkari"] = {
54484,
},
["Magnetic Pull Alt"] = {
54485,
},
["Ataque con salto"] = {
54487,
56113,
61227,
64953,
84815,
160334,
160335,
164889,
172603,
172604,
172616,
},
["Gloria Argenta"] = {
54492,
},
["Invocar spray de peste"] = {
54496,
},
["Armadura inferior"] = {
54497,
},
["Quest Invisibility 1"] = {
54500,
57744,
65050,
84346,
84762,
171514,
},
["See Quest Invisibility 1"] = {
54502,
57745,
65051,
},
["Quest Invisibility 2"] = {
54503,
65052,
},
["See Quest Invisibility 2"] = {
54504,
65053,
},
["Escudo de peste"] = {
54512,
},
["Invocar protodraco de montar"] = {
54513,
},
["Punta de Escarcha"] = {
54514,
54515,
},
["Asiento de Loken"] = {
54519,
},
["Sudario de oscuridad"] = {
54524,
54525,
59745,
59746,
220110,
220111,
220112,
220113,
275007,
330466,
330467,
339128,
},
["Tormento"] = {
54526,
99253,
99254,
99255,
99256,
99258,
136885,
139550,
142934,
142942,
142983,
169900,
183349,
185245,
186454,
187553,
189963,
196778,
202615,
202634,
202635,
206470,
206472,
206483,
206485,
208109,
213527,
213528,
226269,
233103,
233104,
234406,
235020,
236548,
241858,
249155,
249156,
263037,
267427,
267430,
272890,
280943,
297912,
305907,
305912,
305916,
306197,
306208,
311332,
311368,
311369,
311383,
314026,
314075,
321048,
325121,
329305,
334282,
344908,
344911,
349873,
349893,
349974,
349976,
349977,
350071,
350072,
350073,
350217,
351194,
351580,
351581,
351582,
351583,
352158,
352209,
352631,
352655,
353023,
353087,
353800,
354488,
355909,
356571,
356573,
356576,
356599,
356605,
356695,
358435,
358452,
358524,
362401,
362415,
363710,
363724,
365182,
365183,
365184,
365185,
365436,
370071,
450094,
1245521,
1245522,
1245570,
1245574,
1245576,
},
["Saliva corrosiva"] = {
54527,
84297,
174628,
1295097,
},
["Mina terrestre mejorada"] = {
54536,
},
["Aviso de proximidad de mina terrestre"] = {
54538,
},
["Apertura de baúl de El Embate Escarlata"] = {
54544,
},
["Invocar a asaltante Tronaforjado"] = {
54547,
},
["Tiro con arco vrykul"] = {
54548,
},
["Escudo triangular de cobalto"] = {
54550,
},
["Cinturón de saronita templada"] = {
54551,
},
["Botas de saronita templada"] = {
54552,
},
["Coraza de saronita templada"] = {
54553,
},
["Quijotes de saronita templada"] = {
54554,
},
["Yelmo de saronita templada"] = {
54555,
},
["Sobrehombros de saronita templada"] = {
54556,
},
["Defensor de saronita"] = {
54557,
},
["Vrykul Bowshot Periodic Trigger"] = {
54558,
},
["Self-Immolation and Knockdown (Short)"] = {
54561,
},
["Hachazo"] = {
54565,
130521,
279003,
306389,
319906,
328799,
410526,
461882,
1222853,
},
["Taxi a Brecha de la Muerte"] = {
54567,
54568,
},
["Comprobar actitud"] = {
54569,
54570,
54571,
},
["Enseñar a invocar a Cotorrilla"] = {
54573,
},
["Taxi a El Bastión de Ébano"] = {
54574,
54575,
},
["Forceitem U.D.E.D."] = {
54576,
},
["Lanzar D.E.D.I"] = {
54577,
},
["Death Coil Cosmetic"] = {
54578,
},
["Coagular"] = {
54580,
446255,
},
["Spell Spawner"] = {
54581,
},
["Plasma"] = {
54582,
54583,
},
["Explosivo inestable"] = {
54584,
},
["Runeforging Credit"] = {
54586,
},
["Lurker Spawn Trigger"] = {
54587,
},
["Vientos arremolinados"] = {
54589,
77316,
77321,
77333,
139166,
139167,
139172,
158087,
165513,
201117,
201118,
391380,
},
["Comprobación de forma"] = {
54595,
54596,
54597,
54598,
54599,
54600,
},
["Chained Peasant (LH)"] = {
54602,
},
["Agilidad de serpiente"] = {
54603,
},
["Gadgetzan"] = {
54605,
},
["Presencia persistente de Quetz'lun"] = {
54606,
},
["Chained Peasant (RH)"] = {
54610,
},
["Enseñar a invocar jubling"] = {
54611,
},
["Chained Peasant (Chest)"] = {
54612,
},
["Chained Peasant (Breath)"] = {
54613,
},
["Subastadora a vapor"] = {
54614,
},
["WotLK - Pick up Victim"] = {
54618,
},
["Enseñar a invocar duende dardo"] = {
54619,
},
["Teleport Crystal: Teleport to Dalaran AICast Script"] = {
54620,
},
["Asiento eyectable"] = {
54621,
133037,
169031,
},
["WotLK - Get Picked Up"] = {
54622,
},
["Quest - Mammoth Explosion Summon Object"] = {
54623,
54627,
54628,
},
["WotLK - Pick Me Up!"] = {
54624,
},
["Invocar carne de mamut"] = {
54625,
},
["Enseñar a invocar cachorro de huargo"] = {
54631,
},
["Garras de hielo"] = {
54632,
198364,
198365,
},
["Enseñar a invocar prole de Telabrasada"] = {
54634,
},
["Cambio de fase: asalto de Garm"] = {
54635,
},
["Disparo vrykul aleatorio"] = {
54645,
},
["Quemadura de espíritu"] = {
54647,
54651,
1258502,
1258503,
},
["WotLK - Frost Wyrm - Find Victim"] = {
54656,
},
["Incorpóreo"] = {
54657,
158943,
167012,
179407,
189163,
206566,
408801,
410500,
410501,
410503,
410705,
410708,
410709,
412127,
464370,
464749,
1219457,
1240080,
1259073,
1260502,
1302132,
},
["WotLK - Frost Wyrm - Drop Victim"] = {
54660,
},
["Machacar víctima"] = {
54662,
},
["Tiro con arco vrykul fallado"] = {
54664,
},
["Carga de zapador"] = {
54666,
73457,
82867,
271437,
},
["Zapador... CARGA"] = {
54667,
},
["Abrir prisión de alma"] = {
54669,
},
["Aparición de Transportador"] = {
54674,
},
["Enseñar a invocar gallina de pradera"] = {
54677,
},
["Fuerza bruta"] = {
54678,
179141,
1261046,
1261148,
},
["WotLK - Frost Wyrm - Get Dropped"] = {
54679,
},
["Mordedura monstruosa"] = {
54680,
125096,
269349,
},
["Prender fuego"] = {
54683,
109098,
118103,
186655,
279925,
443594,
},
["Impacto de cohete"] = {
54685,
263519,
263520,
263521,
},
["WotLK - Frost Wyrm - Frost Blast"] = {
54686,
},
["Pies fríos"] = {
54687,
91978,
385701,
385706,
1268671,
1268673,
},
["Enseñar a invocar wolpertinger"] = {
54688,
},
["Aliento de Tormenta de Escarcha"] = {
54689,
92380,
95725,
},
["Cosmetic - Immolation (Whole Body) 6 Sec"] = {
54690,
},
["WotLK - Frost Wyrm - Frost Blast Timer"] = {
54691,
},
["Vrykul Bowshot Missed Visual"] = {
54692,
},
["Garm Attacker Kill Credit"] = {
54693,
},
["Dummy Effect"] = {
54694,
139965,
},
["Item - Death Knight's Anguish Base"] = {
54695,
},
["Herida rezumante"] = {
54697,
388963,
},
["WotLK - Frost Wyrm - Shoot Wurm"] = {
54698,
},
["Teletransporte a El Corazón de Acherus"] = {
54699,
54700,
54742,
54744,
},
["WotLK - Frost Wyrm - Shoot Wurm Timer"] = {
54702,
},
["Rastrear mecánicos"] = {
54705,
},
["Sonic Awareness (DND)"] = {
54707,
},
["MOL-E"] = {
54710,
56472,
},
["Robot chatarra"] = {
54711,
},
["Bomba de cobalto"] = {
54712,
},
["WotLK - Frost Wyrm - Shoot Wurm, Find Loc"] = {
54713,
},
["Golpes mortales"] = {
54715,
54716,
59454,
59455,
418058,
418059,
418060,
418061,
},
["Estado de tormenta de nieve"] = {
54717,
},
["WotLK - Frost Wyrm - Shoot Wurm Anim"] = {
54720,
},
["Teletransporte a Sala de Mando"] = {
54724,
54725,
54745,
54746,
},
["Corcel alado de la Espada de Ébano"] = {
54726,
54727,
54729,
},
["WotLK - Frost Wyrm - Shoot Wurm, find Shooters"] = {
54728,
},
["Generador de PEM"] = {
54736,
},
["Trigger Dust Cloud Impact"] = {
54737,
},
["Estrella de Luz"] = {
54738,
54739,
},
["Dust Cloud Impact (Bigger)"] = {
54740,
},
["Glifo de Recrecimiento"] = {
54743,
},
["Descarga electromagnética"] = {
54751,
},
["WotLK - Frost Wyrm - Shoot Wurm, find Shooters Timer"] = {
54752,
},
["Oso polar blanco"] = {
54753,
},
["Glifo de Cólera"] = {
54756,
},
["Pirocohete"] = {
54757,
},
["Invocar a Colmillo de Hielo"] = {
54768,
150161,
},
["Sierra de huesos"] = {
54770,
54771,
163607,
163608,
233441,
233444,
234550,
248741,
},
["Electromagnetic Pulse (DND)"] = {
54773,
},
["Abandonar vehículo"] = {
54775,
92678,
110911,
112953,
116559,
169643,
182693,
213544,
218832,
219926,
219951,
219952,
250663,
252132,
252301,
253317,
254375,
264313,
266208,
267445,
270238,
270369,
301149,
302598,
305390,
319374,
325934,
332640,
338564,
344248,
394722,
1213659,
1283279,
1304679,
},
["Salpicadura de peste"] = {
54780,
56538,
313176,
},
["Vrykul de escarcha de reacción a la fuerza"] = {
54784,
},
["Icefang Begin Pathing"] = {
54788,
},
["Cinturón de fragmentación"] = {
54793,
},
["Llamas vudú"] = {
54795,
},
["FLAMING Arrow Triggered Effect"] = {
54798,
},
["Frost Giant Kill Credit (Thru Vehicle)"] = {
54799,
},
["Frostworg Kill Credit (Thru Vehicle)"] = {
54804,
},
["Gatillo de poder Arcano"] = {
54806,
},
["Escudo sónico"] = {
54808,
55019,
125001,
},
["Glifo de Destripar"] = {
54818,
},
["Empapado con mojo"] = {
54819,
59461,
},
["Frost Giant Kill Credit 01"] = {
54822,
},
["Frostworg Kill Credit 01"] = {
54823,
},
["Glifo de Fuego lunar"] = {
54829,
},
["Shartuul Kill Credit"] = {
54837,
},
["Espíritu purificado"] = {
54838,
54839,
450805,
450820,
450867,
},
["Condensador de truenos"] = {
54841,
1262635,
},
["Carga de truenos"] = {
54842,
},
["Gafas de rayos X"] = {
54844,
},
["Glifo de Fuego estelar"] = {
54845,
},
["Salva de mojo"] = {
54847,
54849,
59452,
59453,
},
["Invocar aparecer"] = {
54851,
},
["Propulsiones de nitro"] = {
54861,
55004,
55016,
133022,
142568,
},
["Invocar a ensamblaje apestado"] = {
54862,
},
["Marca de la orca"] = {
54872,
},
["Crear llave de la Garganta de Fuego"] = {
54880,
},
["Crear llave del Arcatraz"] = {
54881,
},
["Crear llave Forjatiniebla"] = {
54882,
},
["Crear llave esqueleto"] = {
54883,
},
["Crear llave de Las Salas Arrasadas"] = {
54884,
},
["Crear la llave del maestro"] = {
54885,
},
["Crear llave de Saltatrón 4000"] = {
54886,
},
["Crear el Ojo de Haramad"] = {
54887,
},
["Efecto de aparición de elemental"] = {
54888,
},
["Detonación de explosivo inestable"] = {
54892,
},
["Frost Giant Kill Credit (on Self)"] = {
54893,
},
["Prisón helada"] = {
54894,
55045,
},
["Frostworg Kill Credit (on Self)"] = {
54896,
},
["Flying (DND)"] = {
54898,
112884,
},
["Rechazar 15"] = {
54899,
91593,
},
["Misiles"] = {
54900,
54901,
183426,
324718,
328721,
328722,
328732,
328733,
},
["Traje mecánico ZX-5103"] = {
54903,
},
["Hoja de sierra"] = {
54904,
76764,
164603,
175005,
175006,
286302,
294649,
294663,
307018,
319690,
319822,
324048,
350617,
470149,
},
["Eyectar protodraco"] = {
54906,
},
["Montar sobre Colmillo de Hielo"] = {
54908,
},
["WotLK - Frost Wyrm - Slow following Wyrm"] = {
54914,
},
["WotLK - Frost Wyrm - Slow following Wyrm Timer"] = {
54915,
},
["Yelmo de cobalto claveteado"] = {
54917,
},
["Botas de cobalto claveteadas"] = {
54918,
},
["Salto aéreo"] = {
54932,
139191,
139194,
},
["Arpón Hyldnir"] = {
54933,
},
["Sobrehombros de cobalto claveteados"] = {
54941,
},
["Cosmetic Orange Cloud"] = {
54942,
},
["Pechera de cobalto claveteada"] = {
54944,
},
["Guanteletes de cobalto claveteados"] = {
54945,
},
["Cinturón de cobalto claveteado"] = {
54946,
},
["Quijotes de cobalto claveteados"] = {
54947,
},
["Brazales de cobalto claveteados"] = {
54948,
},
["Yelmo de cobalto con cuernos"] = {
54949,
},
["Alas prestas"] = {
54950,
296128,
},
["Ensartar"] = {
54951,
104936,
115330,
115376,
195512,
195513,
242092,
242093,
249919,
272420,
295766,
299889,
314130,
378757,
384473,
417751,
},
["Protodraco inicial"] = {
54952,
},
["Carga empaladora"] = {
54956,
54958,
59827,
},
["Pisotón temible"] = {
54959,
},
["WotLK - Frost Wyrm - Drop Victim, Damage"] = {
54960,
},
["Cohete"] = {
54961,
150097,
166493,
171948,
195410,
195412,
231293,
286297,
302595,
},
["Bomba que hace tic tac"] = {
54962,
61393,
64068,
104781,
175631,
},
["Célula de energía de teletransportador"] = {
54963,
},
["Invocar y montar un can de escarcha"] = {
54964,
},
["Runa de llamas de Bolthorn"] = {
54965,
54966,
59617,
59618,
},
["WotLK City Attacks Ice Block"] = {
54967,
},
["Llama divina"] = {
54968,
},
["Invocar constrictor"] = {
54969,
270430,
},
["Descarga de tósigo"] = {
54970,
59839,
124955,
305236,
305238,
},
["Crear tabardo de batalla de Arathor"] = {
54971,
},
["Crear tabardo de batalla de los Rapiñadores"] = {
54973,
},
["Crear tabardo de Caballero de sangre"] = {
54974,
},
["Crear tabardo de El Alba Argenta"] = {
54975,
},
["Crear tabardo de la Mano"] = {
54976,
},
["Crear tabardo trofeo verde Illidari"] = {
54977,
},
["Sobrehombros de cobalto reforzado"] = {
54978,
},
["Yelmo de cobalto reforzado"] = {
54979,
},
["Quijotes de cobalto reforzado"] = {
54980,
},
["Pechera de cobalto reforzado"] = {
54981,
},
["Crear tabardo trofeo morado Illidari"] = {
54982,
},
["Heart Beam Visual"] = {
54988,
},
["Cadenas de la Plaga"] = {
54990,
55009,
},
["Enfréntate a mí"] = {
54991,
350231,
350559,
350560,
458214,
},
["Shartuul Kill Credit Script Effect"] = {
54992,
},
["Can de escarcha periódico"] = {
54993,
},
["Invocar a perseguidor Tronaforjado"] = {
54994,
},
["Delicioso jabalí asado"] = {
54995,
},
["Marea de hielo"] = {
54996,
},
["Atuendo de invierno"] = {
55000,
},
["Base de tejido flexible"] = {
55002,
},
["Atuendo de la Fiesta de la Cerveza"] = {
55005,
},
["Crear tabardo del triunfador"] = {
55006,
},
["Crear tabardo del protector"] = {
55008,
},
["Chollo de Lok'lira"] = {
55012,
72914,
},
["Protector de saronita"] = {
55013,
},
["Baluarte de saronita"] = {
55014,
},
["Guanteletes de saronita templada"] = {
55015,
},
["Brazales de saronita templada"] = {
55017,
},
["Conciencia sónica"] = {
55018,
},
["Enfadar al enemigo"] = {
55025,
},
["Frosthound Boss Emote"] = {
55026,
},
["Cronómetro de Enfadar al enemigo"] = {
55027,
},
["Invocar a protodraco liberado"] = {
55028,
},
["Montar sobre protodraco liberado"] = {
55029,
},
["Hyldsmeet Proto-Drake No Rider"] = {
55032,
},
["Desaparición de protodraco de El Encuentro Hyldnir"] = {
55033,
},
["Extintor"] = {
55035,
55037,
80209,
471345,
},
["Frosthound Boss Emote 2"] = {
55036,
},
["Contactar con Brann"] = {
55038,
61122,
},
["Generador de relámpagos gnómico"] = {
55039,
55069,
56469,
},
["Desaparición de maestro de protodracos de El Encuentro Hyldnir"] = {
55042,
},
["Hyldsmeet Proto-Drake No Rider Master"] = {
55043,
},
["Corazón helado: impacto de fragmento de hielo"] = {
55047,
},
["Liberar prisionera Fonbatalla"] = {
55048,
},
["Crush Victim, NPC (DND)"] = {
55051,
},
["Salto de Varian"] = {
55054,
55365,
55367,
},
["Quijotes de saronita luminosos"] = {
55055,
},
["Guanteletes de saronita luminosos"] = {
55056,
},
["Botas de saronita luminosas"] = {
55057,
},
["Coraza de saronita luminosa"] = {
55058,
},
["Paseo a medida"] = {
55059,
},
["Sentencia de árbitro"] = {
55063,
},
["Revenge for the Vargul: Summon Thane Illskar the Damned"] = {
55064,
},
["Torre derribada"] = {
55065,
},
["Flower Power"] = {
55067,
},
["Birujillo"] = {
55068,
61811,
},
["Cultor de las Sombras: haz de humo azul"] = {
55070,
},
["Invocar a Brunnhildar liberada"] = {
55073,
},
["Montar sobre protodraco"] = {
55074,
},
["Ping Proto-Drake"] = {
55075,
},
["Mira solar"] = {
55076,
56470,
},
["Peste de sangre"] = {
55078,
55264,
55322,
55973,
57601,
58840,
58844,
59984,
60950,
61111,
61601,
67722,
69911,
71923,
79901,
164327,
222466,
271140,
282129,
290539,
1235372,
},
["Nova de veneno"] = {
55081,
59842,
68989,
184380,
220267,
267273,
343038,
455892,
1254304,
1254305,
},
["Descenso en picado de ave"] = {
55082,
},
["Abrir grillete"] = {
55083,
103878,
103879,
103880,
},
["Barrica de diversión"] = {
55084,
55088,
414910,
},
["¡Desencadenado!"] = {
55085,
291584,
},
["Montar sobre máquina voladora de Brann"] = {
55089,
56603,
290838,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
