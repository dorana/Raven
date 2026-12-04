local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "itIT" then return end

local spells = {
["Calcio Puntato"] = {
61133,
222476,
223396,
255996,
256624,
257056,
427667,
427669,
427671,
466665,
1214096,
1214120,
1214122,
1218370,
1224287,
1224289,
1235283,
1248683,
1294785,
1294795,
1294796,
1294878,
1302101,
1302102,
},
["Taglio Frenetico"] = {
61143,
260163,
},
["Pioggia di Braci"] = {
61145,
61147,
61149,
61150,
61153,
232574,
232634,
236921,
236929,
236934,
},
["Summon Airship, Long"] = {
61151,
61152,
},
["Create Strand of the Ancients Mark of Honor (Loser)"] = {
61159,
},
["Create Strand of the Ancients Mark of Honor (WInner)"] = {
61160,
},
["Assalto Avvolgente"] = {
61162,
},
["Aura di Preparazione di Grinfiagelo"] = {
61169,
},
["Spegnimento Fuoco"] = {
61172,
78369,
115882,
119443,
},
["Tentativo di Estinguere il Fuoco"] = {
61173,
},
["Bombardiere Ucciso"] = {
61176,
},
["Periodic Proto-Landing Z"] = {
61179,
},
["Inizia Approccio Z"] = {
61180,
},
["Sovraccarico Morbo"] = {
61181,
},
["Repulsione"] = {
61182,
138454,
138471,
206860,
214022,
216682,
217808,
439527,
468561,
1245888,
1250968,
1263528,
1269902,
1332069,
1332070,
},
["Scarica di Velocità - Permanente"] = {
61183,
},
["Morso Congelato"] = {
61185,
61186,
},
["Stun (Permanent)"] = {
61204,
74653,
157416,
},
["Cooldown: Creature Special 1 (7s)"] = {
61207,
},
["Fjorn's Anvil - Quest Invisibility 3"] = {
61208,
},
["Fjorn's Anvil - See Quest Invisibility 3"] = {
61209,
},
["Align Disk Aggro"] = {
61210,
},
["Grido di Ghiaccio"] = {
61211,
61881,
},
["Complete Strand of the Ancients Daily Quest"] = {
61213,
},
["Snorri Casts - See Quest Invisibility 3"] = {
61218,
},
["Snorri See Invis Delay"] = {
61226,
},
["Grifone Nevoso Corazzato"] = {
61229,
},
["Viverna dei Venti Blu Corazzata"] = {
61230,
},
["Portal Opened Visual"] = {
61236,
},
["Evocazione: Artiglio dei Cieli della Lega dei Draghi"] = {
61240,
},
["Cavalca Artiglio dei Cieli della Lega dei Draghi (Periodico)"] = {
61244,
},
["Cavalca Artiglio dei Cieli della Lega dei Draghi"] = {
61245,
},
["Pozione Intravenosa di Cura"] = {
61247,
61263,
},
["Potenza di Tenebron"] = {
61248,
},
["Riduzione Tempo di Recupero di Strangolamento"] = {
61250,
},
["Potenza di Vesperon"] = {
61251,
},
["Menomazione Dannosa"] = {
61252,
},
["In un bombardiere"] = {
61253,
},
["Volontà di Sartharion"] = {
61254,
},
["Riduzione Tempo di Recupero della Trappola"] = {
61255,
},
["Rigenerazione del Focus Aumentata"] = {
61256,
},
["Potenza Runica da Immobilizzazione/Rallentamento"] = {
61257,
},
["Rientro Runico"] = {
61258,
},
["Quest Credit to Player - War Machine"] = {
61259,
},
["Rigenerazione della Salute Intravenosa"] = {
61267,
},
["Sequenza Esplosioni Macchina da Guerra"] = {
61270,
},
["Arcanum del Gladiatore Selvaggio"] = {
61271,
},
["Nemesi del Gran Signore"] = {
61280,
},
["Ordini di Volo"] = {
61281,
},
["Missione compiuta"] = {
61282,
},
["World Generic Dismount/Cancel Shapeshift"] = {
61286,
105381,
},
["Scriptcast Drake-Summon"] = {
61287,
},
["Scopa in Prestito"] = {
61289,
},
["[DND] Has a Borrowed Broom"] = {
61292,
},
["Proto-Draco Verde"] = {
61294,
},
["Marea Benefica"] = {
61295,
66053,
75367,
90399,
90914,
130824,
175564,
175565,
175925,
217924,
224687,
231725,
237918,
237920,
241892,
254419,
460436,
},
["Intelletto di Dalaran DND"] = {
61296,
},
["NPC Cloak"] = {
61297,
68604,
},
["Svela"] = {
61298,
68608,
},
["Tempo di Recupero Globale"] = {
61304,
337502,
},
["Distintivo d'Encomio del Kirin Tor"] = {
61306,
},
["Distintivo d'Encomio della Lega dei Draghi"] = {
61308,
},
["Distintivo d'Encomio della Crociata d'Argento"] = {
61311,
},
["Distintivo d'Encomio della Spada d'Ebano"] = {
61312,
420223,
},
["Caricatore di Razzi d'Emergenza"] = {
61313,
},
["Quest Credit 8346"] = {
61314,
},
["Danni di Sferzata Lavica Aumentati"] = {
61318,
},
["Jokkum Scriptcast"] = {
61319,
},
["Generic Quest Invisibility Detection 1 ON TARGET"] = {
61320,
},
["Item - Holy Shock Increased Healing"] = {
61322,
},
["Scudo del Virtuoso Danneggiante"] = {
61323,
},
["Getto di Lava Aumentato"] = {
61325,
},
["Forcecast Brann Phase Removal"] = {
61327,
},
["Efficienza Mancina"] = {
61329,
},
["Scintilla Gigante dell'Elmo"] = {
61333,
},
["Scintilla Super Gigante dell'Elmo"] = {
61334,
},
["Disenchant Visual"] = {
61335,
},
["Birra dei Cuorferoce"] = {
61340,
},
["Inside Cloak Dome 2 (DND)"] = {
61342,
},
["Forcecast World Phase 2"] = {
61347,
},
["Falchetto"] = {
61348,
},
["Falchetto Bianco"] = {
61349,
},
["Cucciolo di Proto-Draco"] = {
61350,
},
["Cucciolo di Cobra"] = {
61351,
},
["Sometimes Heal on Your Crits"] = {
61356,
},
["Pengu"] = {
61357,
},
["Infra-green Vision, Visual Only (DND)"] = {
61358,
},
["Lightning Teleport"] = {
61361,
},
["Creazione Frammento Semprefreddo"] = {
61363,
},
["[DND] Smoke Trail"] = {
61364,
},
["Infra-green Turbine (DND)"] = {
61366,
},
["Waiting for Airship, Visual"] = {
61372,
},
["Bomber Granted (DND)"] = {
61373,
},
["Waiting for Airship, Horde, Self (DND)"] = {
61377,
},
["[DND] Dalaran - Book_Dwarf_01 Visual"] = {
61378,
},
["Frantumazione Caricata"] = {
61380,
209495,
224570,
297254,
297256,
297430,
400777,
405825,
408403,
},
["Ice Missile State"] = {
61392,
},
["Vedi Primer della Lancia di Hodir"] = {
61395,
},
["[DND] Dalaran - Book Return"] = {
61397,
},
["Wear Winter Veil Hat, Green (DND)"] = {
61398,
},
["Wear Winter Veil Hat, Red (DND)"] = {
61399,
},
["Wear Winter Veil Hat, Red, Self (DND)"] = {
61400,
},
["Wear Winter Veil Hat, Green, Self (DND)"] = {
61401,
},
["[DND] Dalaran - Book_Human_01 Visual"] = {
61403,
},
["[DND] Dalaran - Book_Human_03 Visual"] = {
61404,
},
["[DND] Dalaran - Book_Human_04 Visual"] = {
61405,
},
["[DND] Dalaran - Book_Troll_02 Visual"] = {
61406,
},
["Insegna Abilità"] = {
61414,
},
["Cascata di Petali d'Ebano"] = {
61415,
},
["Uccidi Guardiani"] = {
61416,
},
["Effetto del Portale: Parlatorio Violaceo"] = {
61419,
134619,
},
["Effetto del Portale: Cittadella Violacea"] = {
61420,
},
["Fonditura"] = {
61422,
88424,
312692,
332413,
1253079,
},
["Mammut del Viaggiatore della Tundra"] = {
61424,
61425,
61447,
},
["Spirito Infinito"] = {
61426,
},
["Velocità Infinita"] = {
61427,
247108,
247110,
},
["Potenza Infinita"] = {
61428,
139189,
342370,
1232454,
1250552,
1250717,
1250750,
1250751,
1250753,
1250757,
1250760,
1252790,
1257586,
},
["[DND] Dalaran - Pet Despawn"] = {
61430,
},
["[DND] Dalaran - No Pets Aura"] = {
61431,
},
["[DND] Dalaran - Pet Despawn Delay Aura"] = {
61432,
},
["Battito del Cuore di Nass"] = {
61438,
},
["Chiedi a Hakmud di Andarsene"] = {
61440,
},
["Chiedi a Gnimo di Andarsene"] = {
61441,
},
["Chiedi a Drix di Andarsene"] = {
61449,
},
["Chiedi a Mojodishu di Andarsene"] = {
61450,
},
["Zombi Muore"] = {
61454,
},
["Evil Teleport Visual Only"] = {
61456,
100927,
},
["Famiglio del Kirin Tor"] = {
61457,
61472,
61478,
61479,
61486,
},
["Saurfang Slow Down (DND)"] = {
61458,
},
["Gran Mammut da Guerra Nero"] = {
61465,
61466,
61467,
},
["Mirino Rifrangente Diamantato"] = {
61468,
61471,
},
["ZP - Effects - Dispel Mechanics (DND)"] = {
61473,
},
["Increased Frost Resist 20"] = {
61477,
},
["Tatjana Dummy"] = {
61484,
},
["Tirion's Gambit Event Credit"] = {
61487,
},
["Copia di Accedi alla Console di Comando"] = {
61488,
},
["Sanguepiaga Sparizione di Drakuru"] = {
61492,
},
["Primo Soccorso DND"] = {
61493,
94355,
},
["Sono una Torretta DND"] = {
61497,
},
["Sono uno Scudo DND"] = {
61498,
},
["Sono un Lanciatore DND"] = {
61499,
},
["Turbo Vehicle (DND)"] = {
61511,
},
["Jettison Passenger (DND)"] = {
61523,
},
["Teletrasporta l'Inseguitore"] = {
61524,
61537,
},
["Evocazione: Budd FAMIGLIO"] = {
61544,
},
["Force Cast Budd PET Summon"] = {
61545,
},
["Assalto della Chiave Meccanica"] = {
61552,
},
["Frantumazione Alata"] = {
61554,
},
["Intrico Cristallino"] = {
61555,
},
["Intrico"] = {
61556,
},
["Evocazione: Intrico Cristallino"] = {
61564,
},
["Spiriti dei Perduti"] = {
61571,
},
["Stendardo dell'Alleanza"] = {
61573,
87214,
133808,
134107,
178686,
178691,
178692,
178693,
1246074,
},
["Stendardo dell'Orda"] = {
61574,
70535,
79064,
81679,
82259,
86591,
87093,
133801,
134106,
135871,
178685,
178687,
178688,
178689,
193926,
270445,
1246072,
},
["Furiamartello"] = {
61575,
61576,
},
["Lightning Marker Visual"] = {
61585,
},
["Lightning Marker Visual Effect"] = {
61586,
},
["Pestilenza Vivente"] = {
61587,
},
["Piaga Infetta"] = {
61589,
82768,
82769,
},
["Anima Demoniaca"] = {
61595,
449614,
449801,
449811,
450510,
1239715,
},
["Lancio Ascia DND"] = {
61602,
},
["Bombardiere di Harry"] = {
61604,
61605,
},
["Marchio del Sangue"] = {
61606,
61607,
206940,
206945,
224044,
224057,
253553,
305822,
1284503,
1284505,
1284506,
},
["Rimuovi Tormento del Crepuscolo"] = {
61608,
},
["Vipera Feroce"] = {
61609,
},
["Reame Parallelo"] = {
61611,
},
["Evocazione: il Tuo Corpo"] = {
61612,
},
["Resurrezione di Gan'jo"] = {
61613,
},
["Evocazione: Tabitha"] = {
61615,
},
["Evocazione: Mordichiappe"] = {
61616,
},
["Bagliore Intenso"] = {
61617,
},
["Tentacoli"] = {
61618,
61619,
1278771,
},
["Cuore Sanguinante"] = {
61620,
},
["Arthas 2"] = {
61622,
},
["Arthas 3"] = {
61625,
},
["Arthas 2 Forcecast"] = {
61626,
},
["Arthas 3 Forcecast"] = {
61627,
},
["Sincronizza Nave con Torretta"] = {
61629,
},
["Potenza Magica Migliorata 26"] = {
61633,
},
["Teleport To Zone In"] = {
61637,
},
["Velocità Veicolo del Prestatore"] = {
61646,
},
["Tiro con l'Arco DND"] = {
61647,
},
["Aspetto del Camaleonte"] = {
61648,
210757,
},
["[DND] Dalaran Well Teleport Aura"] = {
61652,
},
["Sparizione Fenditura"] = {
61665,
},
["Gloria del Crociato"] = {
61671,
},
["Z Check"] = {
61678,
},
["Sguardo Rabbioso"] = {
61695,
},
["Spazzata dell'Uovo di Nobiluova"] = {
61699,
},
["Punti Onore +150"] = {
61700,
},
["Camminata Circospetta"] = {
61704,
},
["Summon Noblegarden Bunny Waypoint"] = {
61706,
},
["Battito del Cuore di Malmortis"] = {
61707,
},
["Evocazione: Coniglio di Nobiluova"] = {
61708,
},
["Summon Noblegarden Bunny Aura"] = {
61709,
},
["Summon Noblegarden Bunny Visual"] = {
61710,
},
["Summon Noblegarden Bunny Controller"] = {
61712,
},
["Summon Noblegarden Bunny Shimmer"] = {
61713,
},
["Costume da Coniglio"] = {
61716,
},
["Ramo in Fiore"] = {
61717,
},
["Posa Uovo di Nobiluova"] = {
61718,
},
["Aura Uovo di Nobiluova Deposizione di Nobiluova"] = {
61719,
},
["Meditazione Recente"] = {
61720,
},
["Nature Portal State"] = {
61722,
},
["Spring Rabbit Periodic"] = {
61723,
},
["Salto del Coniglio Primaverile"] = {
61724,
},
["Coniglio Primaverile"] = {
61725,
},
["Coniglio Primaverile Vagante"] = {
61726,
},
["Evocazione: Coniglietto"] = {
61727,
},
["Coniglio Primaverile Innamorato"] = {
61728,
},
["Minaccia Proc"] = {
61732,
61733,
94466,
94467,
},
["Coniglio di Nobiluova"] = {
61734,
227113,
},
["Disilluso"] = {
61735,
},
["Evocazione: Fiori del Coniglietto"] = {
61736,
},
["Illidan Kill Credit"] = {
61748,
},
["Illidan Kill Credit Master"] = {
61752,
},
["Salta per Prendere la Locazione del Maestro"] = {
61753,
},
["Creazione Frammento Onirico"] = {
61755,
},
["Richiamo del Tacchino"] = {
61767,
},
["Tacchino Inizia a Bruciare"] = {
61768,
},
["Tacchino in Fiamme"] = {
61769,
},
["Summon Plump Turkey Bunny"] = {
61771,
},
["Summon Plump Turkey Bunny Aura"] = {
61772,
},
["Tacchino Paffuto"] = {
61773,
},
["Portata di Giudizio Aumentata"] = {
61776,
},
["Artigli Mietitori"] = {
61778,
459925,
},
["Revenge for the Vargul: Challenge Issued Kill Credit"] = {
61779,
},
["Piume di Tacchino"] = {
61781,
},
["Abbuffati di Tacchino"] = {
61784,
},
["Abbuffati di Salsa di Mirtilli"] = {
61785,
},
["Abbuffati di Patate Dolci"] = {
61786,
},
["Abbuffati di Torta di Zucca"] = {
61787,
},
["Abbuffati di Ripieno di Pan Speziato"] = {
61788,
},
["Passa un Vassoio"] = {
61789,
},
["Teletrasporto di Skadi"] = {
61790,
},
["Vassoio di Salsa di Mirtilli"] = {
61793,
},
["Vassoio di Torta di Zucca"] = {
61794,
},
["Vassoio di Ripieno di Pan Speziato"] = {
61795,
},
["Vassoio di Tacchino"] = {
61796,
},
["Vassoio di Patate Dolci"] = {
61797,
},
["Può Mangiare - Mirtilli"] = {
61798,
},
["Può Mangiare - Torta"] = {
61799,
},
["Può Mangiare - Pan Speziato"] = {
61800,
},
["Può Mangiare - Tacchino"] = {
61801,
},
["Può Mangiare - Patate Dolci"] = {
61802,
},
["PBTable onSpawn"] = {
61803,
},
["Portata di Salsa di Mirtilli"] = {
61804,
61833,
},
["Portata di Torta di Zucca"] = {
61805,
61838,
},
["Portata di Ripieno di Pan Speziato"] = {
61806,
61836,
},
["Portata di Tacchino"] = {
61807,
61835,
},
["Portata di Patate Dolci"] = {
61808,
61837,
},
["Corsa all'Uovo!"] = {
61810,
},
["Freddo"] = {
61811,
154662,
},
["Dozing Aura Delay"] = {
61812,
},
["Sazio di Tacchino"] = {
61813,
66291,
},
["Inconigliato!"] = {
61815,
},
["Colpa mia"] = {
61817,
},
["Manabottato!"] = {
61819,
61834,
},
["Uovo Decorato"] = {
61820,
1216789,
},
["On Plate - Cranberries, Throw Visual"] = {
61821,
},
["On Plate - Turkey, Throw Visual"] = {
61822,
},
["On Plate - Stuffing, Throw Visual"] = {
61823,
},
["On Plate - Sweet Potatoes, Throw Visual"] = {
61824,
},
["On Plate - Pie, Throw Visual"] = {
61825,
},
["On Plate - Eat Visual"] = {
61826,
},
["Rifle the Bodies: Create Magehunter Personal Effects Cover"] = {
61832,
},
["Porzioni di Salsa di Mirtilli"] = {
61841,
},
["Porzioni di Tacchino"] = {
61842,
},
["Porzioni di Ripieno di Pan Speziato"] = {
61843,
},
["Porzioni di Patate Dolci"] = {
61844,
},
["Porzioni di Torta di Zucca"] = {
61845,
},
["Spirito della Condivisione"] = {
61849,
388435,
388436,
388437,
388438,
388439,
388440,
},
["Cucciolo d'Orso della Blizzard"] = {
61853,
61854,
61855,
},
["Guinzaglio Rosso per Mascotte"] = {
61856,
},
["Guinzaglio di Apollo"] = {
61857,
},
["Resilienza PvP Arena 1"] = {
61860,
61861,
},
["Spara con la Carabina"] = {
61862,
61866,
61880,
65577,
67532,
67533,
},
["Controllo Impresa"] = {
61863,
72706,
72830,
72888,
94756,
99763,
101091,
124356,
124979,
125625,
125724,
134232,
139051,
139264,
148305,
356231,
389036,
392312,
451880,
1233487,
1276226,
1280939,
},
["Sfera Fiammeggiante"] = {
61864,
61865,
62697,
66878,
},
["[PH] Squirt Gun"] = {
61868,
},
["Fradicio"] = {
61870,
76721,
82762,
107801,
171061,
215887,
228013,
228209,
231770,
240455,
241511,
283779,
296693,
298107,
299152,
387359,
1282404,
1307352,
},
["Defend the Tree!: Summon Shade of Shadumbra"] = {
61872,
},
["È primavera, ci s'innamora"] = {
61875,
},
["Tentacoli Fulminanti"] = {
61883,
61884,
61886,
61887,
63485,
63486,
76366,
76855,
},
["Residuo Crepuscolare"] = {
61885,
},
["Potenza Opprimente"] = {
61888,
64637,
90551,
136913,
137553,
189540,
189541,
201464,
211836,
211848,
211851,
211856,
211857,
211858,
211859,
211860,
211865,
211866,
211868,
211869,
211934,
245404,
266180,
271705,
271711,
314826,
353242,
389011,
425017,
425018,
425022,
462813,
1228502,
1228506,
1228510,
1270330,
},
["Alto Voltaggio"] = {
61890,
61892,
63498,
63525,
63526,
260890,
338131,
378257,
378258,
461248,
461524,
461525,
1220977,
1220979,
1220985,
},
["Spirit Particles (green - Base)"] = {
61894,
},
["Bivalve dal Guscio Morbido"] = {
61898,
},
["Reazione Forzata 1"] = {
61899,
88235,
},
["Pugno della Fusione"] = {
61903,
63493,
},
["Random Aggro Periodic (5 sec)"] = {
61906,
},
["Random Aggro Effect"] = {
61907,
},
["Random Aggro Periodic (10 sec)"] = {
61910,
},
["Static Disruption Visual"] = {
61914,
},
["On Plate - Cranberries, Throw Visual, Bounce"] = {
61925,
},
["On Plate - Pie, Throw Visual, Bounce"] = {
61926,
},
["On Plate - Stuffing, Throw Visual, Bounce"] = {
61927,
},
["On Plate - Turkey, Throw Visual, Bounce"] = {
61928,
},
["On Plate - Sweet Potatoes, Throw Visual, Bounce"] = {
61929,
},
["Visione del Tacchino"] = {
61931,
},
["Lightning Channel Pre-fight Visual"] = {
61942,
},
["Flash Freeze Summon"] = {
61970,
61989,
},
["Permanent Feign Death (Drowned + Stunned)"] = {
61971,
},
["Usa Cornucopia"] = {
61972,
},
["Runa del Potere"] = {
61973,
61974,
61975,
63513,
64320,
116011,
116014,
162112,
162113,
163299,
163301,
178775,
178776,
183158,
230249,
342130,
342172,
},
["isDead Check"] = {
61976,
},
["Vestito Elegante"] = {
61980,
403604,
},
["Asteroide"] = {
61984,
61985,
},
["Piccolo Cerbiatto"] = {
61991,
},
["Improved Corruption and Immolate (Updated)"] = {
61992,
},
["Traslazione Migliorata"] = {
61995,
1244340,
},
["Dragofalco Blu"] = {
61996,
},
["Dragofalco Rosso"] = {
61997,
},
["Rianima Alleato"] = {
61999,
461621,
},
["Stinker Periodic"] = {
62000,
},
["Stinker Passive"] = {
62001,
},
["Puzzetta in Amore"] = {
62002,
},
["Black Hole Spawn Visual"] = {
62003,
},
["Puzzetta col Cuore Infranto"] = {
62004,
},
["Richiamo per Tacchini"] = {
62012,
},
["Cosmetic - Heartbroken"] = {
62013,
},
["Tracciatore del Tacchino"] = {
62014,
},
["[PH] Kill Counter Visual"] = {
62015,
},
["Carica Sfera"] = {
62016,
},
["Runa dell'Evocazione"] = {
62019,
62020,
62273,
215189,
236460,
236461,
236468,
236469,
236705,
236773,
},
["[PH] Kill Counter Visual Max"] = {
62021,
},
["Respiro Profondo"] = {
62022,
282499,
290289,
339793,
339794,
},
["Schiocca Nocche"] = {
62023,
},
["Stiracchia i muscoli"] = {
62024,
},
["Test of Strength 4"] = {
62025,
},
["Test of Strength Building"] = {
62026,
},
["Test of Strength Channel"] = {
62027,
},
["Test of Strength End Prerequisite"] = {
62028,
},
["Polmoni Pieni!"] = {
62029,
},
["Soffio Pietrificante"] = {
62030,
63980,
80942,
164913,
164914,
164949,
164950,
173175,
173176,
176470,
176473,
192269,
192270,
216065,
325030,
325031,
452926,
},
["Nocche Schioccate!"] = {
62031,
},
["Muscoli stiracchiati"] = {
62032,
},
["Pupazzo Verde Piccino"] = {
62040,
},
["Festività - Impresa Evocazione Uovo di Nobiluova di Nobiluova"] = {
62041,
},
["Midsummer - Ahune - DIES, Achievement"] = {
62043,
},
["Torta di Zucca"] = {
62044,
66036,
},
["Stracotto di Tacchino"] = {
62045,
66037,
},
["Creazione Tacchino Intero"] = {
62047,
},
["Falco della Rovina degli Illidari"] = {
62048,
},
["Salsa di Mirtilli"] = {
62049,
66035,
},
["Ripieno di Pan Speziato"] = {
62050,
66038,
},
["Patata Dolce Candita"] = {
62051,
66034,
},
["Lightning Elemental Passive"] = {
62052,
63492,
},
["Pelle Fragile"] = {
62055,
},
["Presa Rocciosa"] = {
62056,
62166,
63981,
63985,
64290,
64292,
84593,
},
["Schianto Runico"] = {
62057,
62058,
62465,
},
["Holiday Mount Aura"] = {
62059,
},
["Cavalcatura Festiva"] = {
62061,
},
["Cavalcatura Festiva della Festa della Birra"] = {
62062,
},
["Controllo Torre"] = {
62064,
},
["Evocazione: Mulo Fedele"] = {
62067,
},
["Scare the Guano Out of Them!: Cast Spell 1 On Target's Master"] = {
62068,
},
["Test of Strength Result Anim"] = {
62072,
},
["Test of Strength Firework, small"] = {
62074,
},
["Test of Strength Firework, medium"] = {
62075,
},
["Mulo da Soma"] = {
62076,
255379,
371978,
},
["Test of Strength Firework, large"] = {
62077,
},
["Distruzione Bracciali"] = {
62081,
},
["Bunny Firework Aura, large"] = {
62082,
},
["Bunny Firework Aura, medium"] = {
62083,
},
["Bunny Firework Aura, small"] = {
62084,
},
["Prova di Forza"] = {
62085,
},
["Test of Strength, Channel Firework, large"] = {
62086,
},
["Ingegno dell'Infiltrato"] = {
62088,
},
["Scarpe Lucide"] = {
62089,
},
["Creazione Mazzo d'Erba Benedetta"] = {
62090,
},
["Usa Erba Benedetta"] = {
62092,
},
["Coaxing the Spirits: Thundris Windweaver's spirit 1"] = {
62094,
},
["Spruzzo dell'Oracolo"] = {
62103,
},
["Cerbottana di To'kini"] = {
62105,
},
["Tails Up: Summon Female Frost Leopard"] = {
62108,
},
["Tails Up: Aura"] = {
62109,
},
["Tails Up: Gender Master"] = {
62110,
},
["Dolce Sorpresa"] = {
62112,
},
["Campione di Carcassa d'Orso Putrida"] = {
62113,
},
["Flusso di Conoscenza"] = {
62114,
},
["Forza dei Titani"] = {
62115,
},
["Tails Up: Summon Female Icepaw Bear"] = {
62116,
},
["Tails Up: Force Leopard Summon"] = {
62117,
},
["Tails Up: Force Bear Summon"] = {
62118,
},
["Imposizione della Sfida"] = {
62124,
210487,
221710,
247956,
420095,
},
["Soffia nel Corno della Furia Elementale"] = {
62125,
},
["Force Cast Horn of Elemental Fury"] = {
62128,
},
["Stelle"] = {
62134,
},
["Teletrasporto: Fortezza Violacea"] = {
62138,
62139,
205394,
},
["Captive Animal: Force Cast from Cage"] = {
62141,
},
["Apertura Gabbia per Animali"] = {
62143,
},
["Captive Animal: Dummy from Player"] = {
62144,
},
["Convincere gli Spiriti: Spirito di Thundris Brigliavento 2"] = {
62145,
},
["Valore Risoluto"] = {
62146,
},
["Difesa del Tocco Ghiacciato"] = {
62147,
},
["Convincere gli Spiriti: Spirito di Thundris Brigliavento 3"] = {
62149,
},
["Convincere gli Spiriti: Spirito della Sentinella Elissa Brezzastella 1"] = {
62150,
},
["Convincere gli Spiriti: Spirito della Sentinella Elissa Brezzastella 2"] = {
62151,
},
["Convincere gli Spiriti: Spirito della Sentinella Elissa Brezzastella 3"] = {
62152,
},
["Convincere gli Spiriti: Spirito di Taldan 1"] = {
62153,
},
["Convincere gli Spiriti: Spirito di Taldan 2"] = {
62154,
},
["Convincere gli Spiriti: Spirito di Taldan 3"] = {
62155,
},
["Convincere gli Spiriti: Spirito di Caylais Lunapiuma 1"] = {
62156,
},
["Gargoyle Pellepietrosa"] = {
62157,
333118,
},
["Runa del Gargoyle Pellepietrosa"] = {
62158,
},
["Convincere gli Spiriti: Spirito di Caylais Lunapiuma 2"] = {
62159,
},
["Convincere gli Spiriti: Spirito di Caylais Lunapiuma 3"] = {
62160,
},
["Three Hammers to Break: Villain Aura"] = {
62164,
},
["Valida Trasporto per Venefica"] = {
62167,
},
["Purple New Instance Portal State"] = {
62170,
},
["[DND] Darkmoon Cannon Target Area Aura A"] = {
62171,
},
["E Spara da Quel Cannone!"] = {
62172,
},
["[DND] Darkmoon Cannon Target Area Aura B"] = {
62174,
},
["Bel colpo!"] = {
62175,
},
["Stivali Squarciavento"] = {
62176,
},
["Gambiere Squarciavento"] = {
62177,
},
["Darkmoon Cannon Target Area Aura C"] = {
62178,
},
["Tiro Scarso!"] = {
62179,
},
["[DND] Landing Result!"] = {
62180,
},
["Completo Formale Primaverile"] = {
62181,
},
["Activate Lightning Orb Periodic"] = {
62184,
},
["Black Hole Trigger"] = {
62185,
1290069,
},
["Globo del Fulmine Carico"] = {
62186,
},
["Meta!"] = {
62187,
},
["Evocazione: Buco Nero"] = {
62189,
},
["Call Down the Thunder: Spirit Passenger Aura"] = {
62191,
},
["Cosmetic - Ribbon Trail State Visual"] = {
62192,
101511,
105561,
110643,
120522,
},
["Call Down the Thunder: Spirit Channel"] = {
62193,
},
["Call Down the Thunder: Spirit Explosion"] = {
62194,
},
["Call Down the Thunder: Vortex Bunny Whirlwind"] = {
62197,
},
["Placca di Titanio"] = {
62201,
62202,
},
["Raggio di Sole Instabile"] = {
62207,
62211,
62216,
62221,
62243,
62449,
62450,
62866,
62868,
62921,
64088,
},
["Fotosintesi"] = {
62209,
274902,
278185,
278186,
278188,
},
["Nome Specchio"] = {
62214,
143241,
143242,
},
["Eruzioni di Mana"] = {
62215,
},
["Rimuovi Fulmine Continuo"] = {
62222,
},
["Bunny Firework Aura, controller"] = {
62223,
},
["Fune del Vortice"] = {
62232,
},
["Detonazione Fulminante Instabile"] = {
62238,
},
["Flusso Frondachiara"] = {
62239,
62251,
62252,
62262,
},
["Fenice Infuocata"] = {
62240,
62920,
64087,
165287,
165288,
1253367,
1254329,
1254330,
1254332,
1281876,
},
["Campo della Paralisi"] = {
62241,
63540,
},
["Prisma Ghiacciato"] = {
62242,
},
["Palla di Cannone!"] = {
62244,
},
["Brightleaf Flux CD"] = {
62255,
},
["Guardia Titanica"] = {
62257,
},
["Cooldown: Creature Special 1 (2s)"] = {
62258,
},
["Brightleaf Flux CD 2"] = {
62260,
},
["[DND] Tonk Target Tracker"] = {
62264,
},
["Tracciatore Bersagli del Carro Giocattolo"] = {
62265,
},
["Trigger 3 Adds"] = {
62266,
},
["Runa Mortale"] = {
62269,
63490,
},
["Visori Amplificatori"] = {
62271,
},
["Scintilla di Raelorasz"] = {
62272,
},
["Radici di Ferro"] = {
62275,
62282,
62283,
62284,
62438,
62439,
62861,
62862,
62929,
62930,
63598,
64229,
},
["Guaina di Fulmini"] = {
62276,
454792,
},
["Caricatore Globo del Fulmine"] = {
62278,
},
["Tonk Target Participant"] = {
62280,
},
["Sciame di Spine"] = {
62285,
62931,
63239,
63552,
64060,
64071,
64072,
64073,
},
["Pece"] = {
62286,
62287,
111731,
111732,
111733,
111734,
111735,
115613,
377695,
377703,
},
["Pece (Passivo)"] = {
62288,
},
["Call Down the Thunder: Spirit Channel Effect"] = {
62291,
},
["Frantumazione Cosmica"] = {
62293,
62295,
62301,
62304,
62311,
64596,
64597,
64598,
252630,
252634,
366689,
1253764,
},
["Spotlight (Red)"] = {
62296,
},
["Furia di Hodir"] = {
62297,
62533,
},
["Dummy Attack"] = {
62298,
},
["Incremento di Velocità"] = {
62299,
66720,
80794,
87851,
91381,
91387,
98332,
218778,
283309,
348518,
361593,
370445,
421807,
422826,
464478,
466291,
466427,
1258763,
},
["Cosmic Smash Visual State"] = {
62300,
},
["Utilizzo Veicolo (scala con l'equipaggiamento)"] = {
62309,
62455,
65030,
65031,
},
["Call Down the Thunder: Vortex Beam"] = {
62313,
},
["Cosmetic - Abolish Magic (visual only)"] = {
62314,
},
["Tiro Lacerante"] = {
62318,
217200,
246152,
284228,
284253,
284254,
284255,
284257,
284258,
325234,
420474,
1282660,
1302769,
},
["Aura di Velocità"] = {
62320,
221741,
221744,
},
["Scudo Runico"] = {
62321,
62529,
227594,
227595,
227596,
227597,
227598,
346057,
346097,
},
["Assalto Runico"] = {
62322,
210764,
274773,
316239,
},
["Arpionata"] = {
62323,
355179,
355282,
355283,
472490,
},
["Fulmine Runico"] = {
62327,
62445,
199770,
199823,
},
["Guarigione Runica"] = {
62328,
62446,
},
["Schianto di Scudo"] = {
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
["Aura Arpionata"] = {
62336,
},
["Corteccia Pietrificata"] = {
62337,
62379,
62933,
164713,
},
["Barriera Runica"] = {
62338,
280010,
280132,
287976,
287978,
},
["Passeggero Caricato"] = {
62340,
},
["Lancia Sonica"] = {
62342,
80555,
},
["Pugni di Roccia"] = {
62344,
162348,
162349,
394157,
394158,
394159,
456438,
},
["Scatto di Vapore"] = {
62346,
62355,
64871,
64872,
67797,
67798,
160194,
160195,
183923,
248783,
},
["Black Hole Target Visual"] = {
62348,
},
["Tartara di Worg"] = {
62350,
},
["Fusione"] = {
62373,
62530,
62531,
64902,
64969,
99875,
100265,
140896,
145132,
145765,
155223,
155224,
155225,
228795,
228820,
228821,
252713,
297835,
313019,
334970,
334984,
372538,
389878,
393995,
1221530,
1235402,
1241414,
1269376,
1283267,
},
["Inseguito"] = {
62374,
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
["Ariete"] = {
62376,
130769,
156643,
156646,
371244,
394312,
394313,
},
["Fili delle Marionette 1"] = {
62377,
},
["Fili delle Marionette 2"] = {
62378,
},
["Iscrizione Superiore del Gladiatore"] = {
62384,
},
["Essenza di Frondachiara"] = {
62385,
62968,
65585,
65761,
},
["Essenza di Scorzapietra"] = {
62386,
65590,
},
["Essenza di Ramoduro"] = {
62387,
62713,
65586,
},
["Portata del Teletrasporto"] = {
62388,
},
["Evocazione: Globo del Fulmine"] = {
62391,
267356,
},
["Distruzione Fulminante"] = {
62392,
62393,
},
["Sfiato delle Fiamme"] = {
62396,
63847,
144464,
148828,
148875,
167706,
173612,
173615,
177291,
179898,
191288,
280113,
460903,
460904,
460916,
},
["Aura of Celerity Visual"] = {
62398,
},
["Circuito Sovraccarico"] = {
62399,
},
["Raffica di Missili"] = {
62400,
62401,
77477,
224018,
276997,
276998,
276999,
277000,
284175,
303156,
1253007,
1253008,
1253009,
1253010,
},
["Fiamma Rovente"] = {
62402,
76246,
76247,
77840,
77966,
77974,
77982,
78384,
78385,
183089,
183090,
185502,
185503,
262405,
455875,
},
["Explosive Decoy 2,0"] = {
62405,
},
["Olio Etereo"] = {
62408,
62409,
},
["Elisir del Cammino Acquatico"] = {
62410,
},
["Alimenta le Fiamme"] = {
62412,
102522,
178456,
},
["Pulisci le Candele d'Accensione"] = {
62416,
},
["Regola gli Ingranaggi"] = {
62419,
},
["Pulisci le Candele d'Accensione!"] = {
62422,
},
["Alimenta le Fiamme!"] = {
62423,
},
["Cambia gli Ingranaggi!"] = {
62424,
},
["Trasferisci Pressione ai Sistemi Bellici"] = {
62425,
},
["Trasferisci Pressione alle Ruote"] = {
62426,
},
["Caricato sulla Catapulta"] = {
62427,
},
["Caricamento sulla Catapulta"] = {
62428,
64414,
},
["Assorbimento Fuoco"] = {
62430,
76068,
81196,
},
["Avvia il Motore"] = {
62432,
62472,
},
["Guida di Ingegneria di Demolizioni"] = {
62433,
},
["Esci da Modalità Aiuto"] = {
62434,
},
["Efficienza del Motore"] = {
62435,
},
["Radici di Ferro Rafforzate"] = {
62440,
63601,
},
["Protezioni di Terra"] = {
62447,
62448,
},
["Creazione Collare di Gelino"] = {
62456,
},
["Schegge Congelanti"] = {
62457,
65370,
69425,
92203,
93527,
93532,
93535,
93542,
93543,
198544,
336591,
336593,
336600,
336603,
336879,
336880,
336881,
},
["Potenza Runica Bonus"] = {
62458,
},
["Potenza Runica delle Catene di Ghiaccio"] = {
62459,
},
["Cumulo di Neve"] = {
62463,
389794,
389823,
389831,
390171,
398721,
398722,
398734,
398735,
398736,
398737,
398738,
398739,
433364,
433365,
433373,
433374,
433375,
433376,
433377,
433378,
1234314,
1235841,
1266178,
1266193,
},
["Area Sicura"] = {
62464,
65705,
88350,
},
["Potenza Esaurita"] = {
62467,
},
["Tuono Assordante"] = {
62470,
},
["Velocità Aumentata"] = {
62471,
},
["Ricarica Munizioni"] = {
62473,
67538,
133496,
},
["Arresto dei Sistemi"] = {
62475,
},
["Colpi Congelati"] = {
62478,
62867,
63511,
63512,
64544,
64545,
},
["Aggancio Cassa"] = {
62479,
62482,
67387,
183458,
},
["Granate"] = {
62480,
62481,
},
["Canalizzazione Essenza di Scorzapietra"] = {
62483,
65589,
},
["Canalizzazione Essenza di Ramoduro"] = {
62484,
65588,
},
["Canalizzazione Essenza di Frondachiara"] = {
62485,
65587,
},
["Attivazione Costrutto"] = {
62488,
63850,
},
["Pirite Blu"] = {
62489,
68605,
},
["Lancio Barile di Pirite"] = {
62490,
},
["Alberello di Teldrassil"] = {
62491,
62498,
62499,
62504,
},
["Granata Folgorante"] = {
62492,
62645,
244722,
244729,
244737,
},
["Pirite Liquida"] = {
62494,
62496,
},
["Afferrabile"] = {
62495,
},
["Final Flame Quest Complete"] = {
62497,
},
["sdfds"] = {
62500,
},
["Frantuma Baule"] = {
62501,
62502,
65272,
},
["Tiro dell'Arpione"] = {
62505,
62509,
63524,
63657,
63658,
63659,
},
["Bottiglia di Fuocobrado"] = {
62506,
},
["Tocco del Dominio"] = {
62507,
62565,
},
["Cucciolo di Dun Morogh"] = {
62508,
},
["Nottola di Tirisfal"] = {
62510,
62545,
62547,
},
["Of Their Own Design: Bathran's Corpse Fire"] = {
62511,
},
["Pelo di Braccaluna"] = {
62512,
},
["Scorpione di Durotar"] = {
62513,
62679,
},
["Robosveglia"] = {
62514,
},
["Force Moonstalker Hair Dummy"] = {
62515,
},
["Agnello di Elwynn"] = {
62516,
62703,
62704,
},
["Presenza di Elune"] = {
62517,
},
["Elune's Presence Dummy"] = {
62518,
},
["Sintonia con la Natura"] = {
62519,
210590,
},
["Riduzione 25 Dosi di Sintonia con la Natura"] = {
62521,
},
["Riduzione 2 Dosi di Sintonia con la Natura"] = {
62524,
},
["Riduzione 10 Dosi di Sintonia con la Natura"] = {
62525,
},
["Tocco di Eonar"] = {
62528,
62892,
},
["Presa del Conservatore"] = {
62532,
},
["Harpoon Shot Dummy"] = {
62534,
},
["Bacio della Rana"] = {
62536,
},
["Amore della Rana"] = {
62537,
},
["Healthy Spore Visual"] = {
62538,
},
["Espelli Passeggero 2"] = {
62539,
64630,
90124,
},
["Utilizzo Veicolo (Corda)"] = {
62540,
},
["Potenti Feromoni"] = {
62541,
64321,
},
["Cucciolo di Mulgore"] = {
62542,
62585,
62586,
},
["Trasformazione dell'Ancella del Lago di Legno Secco"] = {
62550,
445881,
},
["Evocazione: Spada di Legno Secco"] = {
62554,
},
["Crostaceo del Lido degli Antichi"] = {
62561,
62587,
62588,
},
["Fiorellino della Valle di Ammen"] = {
62562,
},
["Scopa Incantata"] = {
62564,
62570,
62571,
384789,
1215346,
1218618,
1230097,
},
["[DND] Scourge Minion Effect"] = {
62567,
},
["Evocazione: Dono di Eonar"] = {
62568,
62869,
},
["Dono di Eonar"] = {
62572,
64185,
92916,
},
["Lancia Bloccata"] = {
62573,
},
["Balsamo per Labbra Antiverruche"] = {
62574,
445525,
},
["Spaccascudi"] = {
62575,
62626,
64342,
64590,
64595,
64686,
65147,
66480,
68504,
125492,
125493,
125506,
125507,
},
["Lifebinder's Gift Visual"] = {
62579,
},
["Verruche!"] = {
62581,
},
["Healthy Spore Summon - NW"] = {
62582,
},
["Cura della Protezione della Vita"] = {
62584,
},
["Furia della Natura"] = {
62589,
62590,
63570,
63571,
65455,
154058,
179119,
179120,
215099,
219275,
248083,
248521,
248522,
354161,
354163,
364931,
370695,
370701,
370704,
381655,
423719,
1214234,
},
["Creature - Healthy Spore Summon (NE)"] = {
62591,
},
["Creature - Healthy Spore Summon (SE)"] = {
62592,
},
["Creature - Healthy Spore Summon (SW)"] = {
62593,
},
["Vessillo del Campione di Roccavento"] = {
62594,
62727,
62728,
},
["Vessillo dell'Aspirante di Roccavento"] = {
62595,
},
["Vessillo del Valoroso di Roccavento"] = {
62596,
},
["Lancia della Driade"] = {
62599,
},
["Lancio in Posizione!"] = {
62607,
387155,
},
["Scudiero d'Argento"] = {
62609,
258663,
},
["Puntura dello Scorpione di Durotar"] = {
62610,
},
["Evocazione: Ippogrifo Scriptato"] = {
62616,
},
["Forcecast Summon Scripted Hippogryph"] = {
62617,
},
["Parola del Potere: Barriera"] = {
62618,
81782,
204756,
204760,
},
["Feromoni"] = {
62619,
122835,
123092,
123100,
123109,
123118,
123808,
128573,
129815,
129817,
130662,
357145,
357149,
},
["Piedistallo - Istruttore, Cavaliere della Morte"] = {
62621,
},
["TAR Pedestal - Runeforge"] = {
62622,
},
["Raggio di Sole"] = {
62623,
62872,
64201,
78808,
122780,
122782,
122789,
333570,
1255931,
1255932,
1255933,
1255934,
},
["Distruzione Rifornimenti"] = {
62624,
133406,
171860,
282782,
},
["NPC Hit Buffs"] = {
62627,
},
["Dono Cortese"] = {
62629,
},
["NPC - Fight Timer Expire Trigger"] = {
62638,
},
["Visuale Pianta Sferzante della Tempesta"] = {
62639,
},
["Visuale Pianta Sferzante della Tempesta 2"] = {
62640,
},
["Random Lightning Visual Arc Up v2,0"] = {
62641,
},
["Random Lightning Visual Arc Up Effect"] = {
62642,
},
["Catene"] = {
62646,
76484,
88797,
158208,
158210,
158212,
158213,
171401,
184656,
241787,
241803,
246367,
248226,
248627,
248690,
255910,
267947,
286374,
286375,
287512,
287514,
292910,
294160,
298148,
298158,
298213,
298215,
308228,
308229,
316081,
317648,
318024,
318192,
319991,
324505,
326933,
330877,
331010,
334216,
334223,
334252,
334254,
344207,
346089,
346090,
346091,
346092,
346093,
346094,
347493,
347500,
351696,
370868,
370872,
370873,
376032,
},
["Keeper Active"] = {
62647,
},
["Sferzata Fulminante"] = {
62648,
62939,
87762,
87765,
88963,
131788,
132293,
132297,
139771,
},
["Fermezza del Gelo"] = {
62650,
},
["Carica Schivata"] = {
62656,
},
["Tournament - Quest - Charge Dummy Hit"] = {
62658,
},
["Eruzione Oscura"] = {
62662,
65769,
175763,
184098,
244006,
248642,
254194,
254200,
254202,
254204,
270340,
270341,
296751,
296753,
296754,
304316,
304321,
361553,
361633,
456712,
456713,
456715,
1295603,
1295606,
},
["Corteccia Indurita"] = {
62663,
62664,
64190,
64191,
337656,
},
["Vulnerabile!"] = {
62665,
62891,
},
["Alliance: See Scout Thaelrid's Invisibility"] = {
62667,
},
["Scout Thaelrid: Invisibility Quest Zone-Specific 1"] = {
62668,
},
["Resilienza della Natura"] = {
62670,
},
["Velocità d'Inventiva"] = {
62671,
},
["Tournament - Quest - Block Dummy Hit"] = {
62672,
},
["Tournament - Quest - Special Attack Dummy Hit"] = {
62673,
},
["Meccanopulcino"] = {
62674,
62675,
62676,
},
["[DND] Scourge Lt. Aura"] = {
62677,
},
["Evocazione: Alleati della Natura"] = {
62678,
62873,
65626,
},
["Getti di Fiamme"] = {
62680,
62681,
63472,
175576,
175577,
175579,
177554,
278115,
308939,
},
["Detonazione della Carica di Profondità"] = {
62682,
},
["Murloc Kill Credit"] = {
62683,
},
["Conto alla Rovescia della Carica di Profondità"] = {
62684,
},
["Evocazione: Ondata - 1 Nemico"] = {
62685,
},
["Evocazione: Ondata - 3 Nemici"] = {
62686,
},
["Evocazione: Effetto Ondata - 10 Nemici"] = {
62687,
},
["Evocazione: Ondata - 10 Nemici"] = {
62688,
},
["Murloc Aggro Pulse"] = {
62689,
},
["Tiro del Difensore di Mor'shan"] = {
62691,
},
["Aura della Disperazione"] = {
62692,
64848,
365235,
365636,
},
["Forcecast Bind Sight"] = {
62694,
},
["Vincola Visione a Carica di Profondità"] = {
62695,
},
["Stato Lancio Arpione"] = {
62696,
},
["[DND] Mount force Master to End Duel"] = {
62698,
},
["Lupo della Foresta di Elwynn"] = {
62701,
},
["Furia della Tempesta"] = {
62702,
75945,
78630,
157375,
157382,
157384,
267003,
269005,
292225,
334175,
382098,
388424,
388425,
396006,
1239375,
1310784,
},
["Contrattacco!"] = {
62709,
},
["Strong Guy Sundering Thrust Aura"] = {
62710,
},
["Visuale di Evocazione: Rossa"] = {
62715,
},
["Paiolo Vulcanico"] = {
62717,
63477,
65720,
65722,
65723,
},
["White Banish State Large"] = {
62718,
},
["Green Banish State Large"] = {
62720,
},
["Tournament - Mounted Melee - GOSSIP - Initiate Combat"] = {
62722,
},
["Mounted Melee Victory"] = {
62724,
62770,
62771,
62995,
62996,
63049,
63516,
63596,
},
["Tournament - Mounted Melee - MOUNT IS DEAD - End Combat"] = {
62726,
},
["Evocazione: Carica di Profondità"] = {
62730,
},
["Indurimento"] = {
62733,
67727,
67741,
79840,
82839,
270444,
378420,
381721,
1218053,
1227478,
1248317,
1270890,
},
["Stendardo di Roccavento"] = {
62736,
},
["Stendardi di Forgiardente"] = {
62737,
},
["Stendardo di Sen'jin"] = {
62738,
},
["Stendardo di Darnassus"] = {
62739,
},
["Stendardo di Exodar"] = {
62740,
},
["Stendardo di Gnomeregan"] = {
62741,
},
["Stendardo di Orgrimmar"] = {
62742,
},
["Stendardo di Sepulcra"] = {
62743,
},
["Stendardo di Lunargenta"] = {
62744,
},
["Stendardo di Picco del Tuono"] = {
62745,
},
["Peone d'Argento"] = {
62746,
258683,
258685,
},
["Muro di Fuoco del Cervo"] = {
62756,
},
["Modificatore Costo in Focus Attacco di Base"] = {
62762,
},
["Spezza Maledizione del Ghiaccio"] = {
62767,
},
["Creazione Insegna dei Cieli Estivi"] = {
62768,
},
["Creazione Insegna dei Fuochi Estivi"] = {
62769,
},
["Evocazione: Spirito di Gorat"] = {
62772,
},
["Evocazione: Gran Destriero del Torneo"] = {
62774,
},
["Eccesso d'Ira"] = {
62775,
62776,
99362,
103953,
103955,
155221,
155222,
155520,
162275,
185733,
185734,
195388,
195392,
195394,
241590,
241591,
241592,
248330,
260333,
260334,
281936,
281940,
328910,
328929,
355432,
1214254,
1225227,
1259020,
1276165,
},
["Lancio Giavellotto"] = {
62778,
77663,
215106,
311792,
317875,
317876,
319411,
319924,
322143,
324309,
342500,
351082,
351185,
364955,
373924,
},
["Evocazione: Montone del Torneo"] = {
62779,
},
["Evocazione: Tecnostruzzo del Torneo"] = {
62780,
},
["Evocazione: Elekk del Torneo"] = {
62781,
},
["Evocazione: Fiera della Notte del Torneo"] = {
62782,
},
["Evocazione: Lupo del Torneo"] = {
62783,
},
["Evocazione: Raptor del Torneo"] = {
62784,
},
["Evocazione: Kodo del Torneo"] = {
62785,
},
["Evocazione: Zampalesta del Torneo"] = {
62786,
},
["Evocazione: Cavallo da Guerra del Torneo"] = {
62787,
},
["Ciuffo di Pelo di Cerbiatta Chiazzata"] = {
62788,
},
["Sovraccarico Cardiaco"] = {
62789,
},
["Globo di Energia"] = {
62790,
62826,
132809,
},
["Tiro di Gorat"] = {
62792,
},
["Arpionato"] = {
62794,
153701,
259821,
259823,
295171,
},
["Sbilanciato"] = {
62798,
62799,
301163,
301164,
318071,
346038,
},
["Clear Spirit Quests"] = {
62802,
},
["Ritual Bond Quest Complete"] = {
62803,
},
["Comandante della Squadra di Sentinelle"] = {
62805,
},
["Mulinello"] = {
62806,
},
["Luce Stellare"] = {
62807,
87854,
411017,
411018,
411019,
1238333,
},
["Tiro Impatto Pozza delle Fiamme"] = {
62811,
},
["Val'anyr, Martello degli Antichi Re"] = {
62812,
64415,
},
["Filo Molle"] = {
62813,
},
["Evocazione: Elendilad"] = {
62814,
},
["Evocazione di Elendilad: Script"] = {
62815,
},
["AI Cast Evocazione: Elendilad"] = {
62816,
},
["Mantello di Cenarius"] = {
62817,
},
["Fuoco Scoppiettante"] = {
62819,
62821,
},
["Apertura Gabbia del Torturatore"] = {
62820,
},
["Evocazione: Fuoco Scoppiettante"] = {
62823,
},
["Start Escort: Force Cast from Shatterspear Cage"] = {
62824,
},
["Start Escort: Dummy from Player"] = {
62825,
},
["Ricarica Robot"] = {
62828,
62831,
62835,
},
["A Squad of Your Own: Summon Sentinels"] = {
62830,
},
["Riparazione di Scarto"] = {
62832,
},
["Pesce Combattente"] = {
62833,
},
["Boom!"] = {
62834,
189724,
},
["Infusione Scorie"] = {
62836,
63536,
},
["Respect for the Fallen: Create Feero's Holy Hammer Cover"] = {
62837,
},
["Respect for the Fallen: Create Feero's Holy Hammer"] = {
62838,
},
["Respect for the Fallen: Create The Purifier's Prayer Book Cover"] = {
62839,
},
["Contatore Carica"] = {
62846,
64454,
},
["NPC Appearance - Valiant 02"] = {
62847,
},
["Lasher Revive Visual"] = {
62848,
},
["Lasher Water Revive Visual"] = {
62849,
},
["Infondi Sangue"] = {
62850,
},
["Storm Lasher Revive Visual"] = {
62851,
},
["NPC Appearance - Champion 01"] = {
62852,
},
["Lancia Equipaggiata"] = {
62853,
},
["Ascia da Boscaiolo"] = {
62854,
},
["Boscaiolo in Azione"] = {
62855,
63995,
259520,
259521,
272102,
272103,
290604,
290606,
},
["Felino a Molla"] = {
62857,
75648,
},
["Dinah Dummy Spell"] = {
62858,
},
["Evocazione: Fiera della Notte Posseduta"] = {
62860,
64405,
64406,
64407,
65150,
65151,
66158,
},
["Respect for the Fallen: Warning Dummy Aura"] = {
62864,
},
["Attivazione Missile Dono di Eonar"] = {
62870,
},
["Duello su Cavalcatura"] = {
62875,
},
["Flash Freeze Initial Aggro Hodir"] = {
62878,
62879,
},
["Raggio Connettore"] = {
62881,
},
["MAZZATA!"] = {
62882,
62886,
62913,
},
["MANROVESCIO!"] = {
62883,
62887,
},
["PARATA!"] = {
62884,
},
["Cavalca Zannabruta"] = {
62885,
62896,
},
["CONTRATTACCO!"] = {
62888,
62889,
},
["Ride Brutusk Kill Credit"] = {
62890,
},
["Blue Skybeam"] = {
62893,
63769,
},
["Red Skybeam"] = {
62894,
63772,
},
["Green Skybeam"] = {
62895,
63771,
64117,
},
["Lightning Skybeam"] = {
62897,
63773,
},
["Beam Target State"] = {
62898,
62914,
114581,
127658,
},
["Inferno di Mimiron"] = {
62909,
62910,
},
["Evocazione: Nano Scagliafusa"] = {
62916,
},
["Cosmetic - Entangling Roots Visual"] = {
62923,
262737,
334361,
},
["Evocazione: Nano del Ferro Guardiano"] = {
62926,
63135,
},
["Diamante Nero Prismatico"] = {
62941,
},
["Fortificazione delle Rune"] = {
62942,
},
["Wind-Up Train Wrecker"] = {
62943,
},
["Spaccatreni a Molla"] = {
62949,
},
["Freya - Evocazione: Baule"] = {
62950,
62952,
62953,
62954,
62955,
62956,
62957,
62958,
},
["Aura di Evocazione: Zannabruta"] = {
62966,
},
["Glifo - Cometa Arcana"] = {
62971,
},
["IN GUARDIA!"] = {
62972,
},
["Attacco con la Spada Giocattolo"] = {
62973,
},
["Onda Sonica"] = {
62974,
184244,
377697,
},
["Pilastro di Fulmini"] = {
62976,
63238,
140118,
},
["Evocazione: Guardiano"] = {
62978,
62979,
63031,
75937,
144973,
301974,
301976,
302619,
302640,
307988,
307989,
307990,
307992,
307994,
307996,
307998,
317522,
318879,
1287927,
1287940,
},
["Protect Caravan Quest Complete"] = {
62980,
},
["Preparato Imbevuto di Luce"] = {
62981,
},
["Sguardo Mortale"] = {
62983,
},
["Rastrelliera Giocattolo"] = {
62985,
},
["Cosmetic Left Hand Chain"] = {
62988,
},
["Tournament - Mounted Melee - DISMOUNT sanctuary - End Combat"] = {
62989,
},
["Taglio Albero"] = {
62990,
64605,
210574,
210586,
},
["Colpito!"] = {
62991,
65576,
67531,
146743,
330055,
},
["Cosmetic Right Hand Chain"] = {
62992,
},
["Sconfitta con la Spada Giocattolo"] = {
62994,
},
["Detonazione di Plasma"] = {
62997,
64529,
64542,
},
["Stordimento del Flagello"] = {
62999,
},
["Calpestamento del Flagello"] = {
63000,
63001,
},
["[DND] NPC Slow"] = {
63004,
},
["Sfidante"] = {
63005,
241963,
241965,
},
["Feromoni Aggreganti"] = {
63006,
},
["Feromoni Guardiani"] = {
63007,
},
["Peon Dummy 00"] = {
63011,
},
["Releaser Pheromone"] = {
63012,
},
["Disloca Radici"] = {
63013,
63017,
63019,
63044,
},
["Astranaar Bound: Character Force Cast From Gossip"] = {
63020,
},
["Cavalca Fiera della Notte verso Astranaar"] = {
63021,
},
["Astranaar Bound: Summon Avana's Nightsaber"] = {
63022,
},
["Bomba Gravitazionale"] = {
63024,
63025,
64233,
64234,
209869,
209870,
209871,
227738,
227739,
227741,
235061,
1224429,
},
["Summon Aspirant Test NPC"] = {
63026,
},
["Forza Incantesimo"] = {
63028,
63127,
63171,
63172,
63174,
63175,
153685,
154069,
159184,
262030,
},
["Bollore Minaccioso"] = {
63030,
267309,
},
["Personaggio su Cavalcatura da Torneo"] = {
63034,
},
["Rimozione Aura di Cavalcatura"] = {
63035,
},
["Assalto a Razzo"] = {
63036,
63041,
63681,
64064,
64402,
65034,
},
["Stretta Mortale"] = {
63037,
},
["Raffica Oscura"] = {
63038,
252372,
445809,
445812,
445813,
445838,
445846,
452914,
459246,
459248,
459250,
459251,
1241583,
1274846,
1297891,
1297934,
1297937,
1297941,
},
["Bersaglio Lancio Evocazione: Legna"] = {
63040,
},
["Evocazione: Legna"] = {
63043,
258700,
258701,
259599,
259600,
259601,
260638,
260640,
260642,
270701,
270702,
270703,
279145,
287383,
287384,
},
["Mortaio dell'Arpione"] = {
63045,
},
["Effetto del Mortaio dell'Arpione"] = {
63046,
},
["Sferzata del Guardiano"] = {
63047,
63550,
},
["Cosmetic - Loot Sparkles"] = {
63048,
92376,
111640,
159992,
464044,
},
["Sanità Mentale"] = {
63050,
63786,
287740,
307831,
308997,
316295,
317324,
318335,
318336,
},
["Furtività dell'Inseguitore di Valtetra"] = {
63051,
},
["Evocazione: Inseguitore di Valtetra"] = {
63052,
},
["Quest Credit - Trigger - Aspirant"] = {
63053,
},
["Genera Lorien"] = {
63054,
},
["Impollinazione"] = {
63059,
153958,
153965,
153968,
327334,
367181,
},
["Quest Credit - Trigger - 01"] = {
63060,
63597,
},
["Quest Credit - Trigger - 02"] = {
63061,
},
["Quest Credit - Trigger - 03"] = {
63062,
},
["Quest Credit - Trigger - 04"] = {
63063,
},
["Quest Credit - Trigger - 05"] = {
63064,
},
["Indaga Tomba"] = {
63070,
},
["Serpent Artifact Credit"] = {
63071,
},
["Sandal Artifact Credit"] = {
63073,
},
["Liberty Artifact Credit"] = {
63074,
},
["Tablet Artifact Credit"] = {
63075,
},
["Evocazione: Vapori di Saronite"] = {
63081,
},
["Vincola Vita"] = {
63082,
63559,
},
["Fiera della Notte di Avana: Abbandono Veicolo"] = {
63083,
},
["Ominous Cloud Visual"] = {
63084,
},
["Vincolo della Vita Spezzato"] = {
63085,
},
["Frecce nel Petto"] = {
63088,
},
["Saronite Fog Visual"] = {
63096,
},
["Fiera della Notte di Luara: Abbandono Veicolo"] = {
63098,
},
["Astranaar Bound: Summon Luara's Nightsaber"] = {
63099,
},
["Cavalca Fiera della Notte verso Accampamento di Maestra"] = {
63100,
},
["Sentinel Luara: Character Force Cast From Gossip"] = {
63101,
},
["Validate Player"] = {
63103,
63104,
63105,
},
["Army of the Dead (Spawn)"] = {
63107,
},
["Gorka Dummy 00"] = {
63110,
},
["Lancia del Gelo"] = {
63111,
63562,
},
["Evocazione: Nani del Ferro"] = {
63114,
63115,
63116,
63968,
63969,
63970,
},
["Blocco!"] = {
63119,
64192,
},
["Cerca Maloric"] = {
63125,
63126,
},
["Scudo di Livello 1"] = {
63130,
},
["Scudo di Livello 2"] = {
63131,
},
["Scudo di Livello 3"] = {
63132,
},
["Rimuovi Cariche"] = {
63133,
},
["Benedizione di Sara"] = {
63134,
63745,
},
["Abbraccio dell'Inverno"] = {
63136,
63564,
},
["Summon Valiant Test"] = {
63137,
63173,
},
["Zelo di Sara"] = {
63138,
63747,
},
["Summon Champion Test"] = {
63144,
63176,
},
["Evocazione: Animus di Saronite"] = {
63145,
},
["Incapacitate Maloric (Player)"] = {
63146,
},
["Collera di Sara"] = {
63147,
63744,
},
["Terra Violenta"] = {
63149,
63547,
172347,
},
["A Helping Hand: Abandon Vehicle"] = {
63153,
},
["Fessura di Terra"] = {
63154,
63157,
63548,
},
["Evocazione: Gorka"] = {
63155,
},
["Ground Fissure Trigger"] = {
63159,
},
["A Helping Hand: Summon Palanaar's Elekk"] = {
63160,
},
["A Helping Hand: Character Force Cast From Gossip"] = {
63161,
},
["Evocazione: Zannabruta II"] = {
63162,
},
["Applicazione Briglia"] = {
63163,
},
["Cavalca Elekk verso Cantaselva"] = {
63164,
},
["Maestria del Sarto"] = {
63166,
},
["AI Cast Evocazione: Gorka Brutusk"] = {
63168,
},
["Giunture Pietrificate"] = {
63169,
63549,
},
["Bersaglio Lancia Evocazione: Gorka"] = {
63170,
},
["Famiglio - Chimera"] = {
63177,
},
["Famiglio - Segugio del Nucleo"] = {
63178,
},
["Famiglio - Gigantosauro"] = {
63179,
},
["Famiglio - Rinoceronte"] = {
63180,
},
["Teletrasporto Ulduar Disabilitato"] = {
63181,
63265,
},
["Lama Incantata di Titanacciaio"] = {
63182,
},
["Famiglio - Silitide"] = {
63183,
},
["Famiglio - Bestia Eterea"] = {
63184,
},
["Famiglio - Verme"] = {
63185,
},
["Cintura dei Titani"] = {
63187,
},
["Stivali a Piastre del Signore della Battaglia"] = {
63188,
},
["Cinturone a Piastre della Rettitudine"] = {
63189,
},
["Stivaletti del Destino"] = {
63190,
},
["Cinturone a Piastre Indistruttibile"] = {
63191,
},
["Stivalacci Chiodati Venditori di Morte"] = {
63192,
},
["TAR Pedestal - Lexicon of Power"] = {
63193,
63478,
},
["Cintura dei Draghi"] = {
63194,
},
["Stivali di Scaglie Viventi"] = {
63195,
},
["Cintura Blu del Caos"] = {
63196,
},
["Stivali Solidi Fulminanti"] = {
63197,
},
["Cintura Fresca di Cimitero"] = {
63198,
},
["Calzature del Silenzio"] = {
63199,
},
["Cintura della Vita Polare"] = {
63200,
},
["Stivali del Vigore Invernale"] = {
63201,
},
["Cavalca Zannabruta II"] = {
63202,
},
["Fascia dell'Antico Potere"] = {
63203,
},
["Pianelle del Cantamagie"] = {
63204,
},
["Fascione dell'Alba Bianca"] = {
63205,
},
["Stivali del Salvatore"] = {
63206,
},
["Force Master Ride Brutusk 02"] = {
63207,
},
["Gorka Cavalca"] = {
63208,
},
["Gorka Cavalca Zannabruta"] = {
63209,
},
["Riduzione Danni del Flagello"] = {
63214,
},
["Evocazione: Gran Destriero della Campagna"] = {
63215,
},
["In Sella"] = {
63216,
65487,
65493,
65671,
66777,
66786,
69328,
69330,
73896,
74166,
75935,
75943,
78633,
96561,
96609,
96745,
116548,
116669,
118666,
133256,
151421,
161197,
164013,
169650,
182572,
212966,
227584,
243520,
244457,
261963,
270265,
274475,
294913,
312098,
316321,
325294,
325861,
340018,
346949,
352560,
356307,
362462,
363912,
368518,
369169,
375097,
375372,
429598,
431926,
1229466,
},
["Destriero di Roccavento"] = {
63232,
},
["Necrocuzione"] = {
63233,
},
["Evocazione: Gran Destriero di Roccavento"] = {
63234,
},
["Fiamma Divoratrice"] = {
63236,
63308,
64704,
64709,
64733,
64734,
448105,
},
["Spine di Duradice"] = {
63240,
63553,
},
["Tsunami Vivente"] = {
63247,
63568,
},
["Furia del Giostriere"] = {
63250,
},
["Gloria del Giostriere"] = {
63251,
},
["Carica Esplosiva da Pesca"] = {
63255,
},
["Pesca Esplosiva"] = {
63257,
63496,
63497,
},
["Rimuovi Sfidante"] = {
63258,
},
["Rimuovi Sfidante PNG"] = {
63260,
},
["NPC - Fight Timer"] = {
63261,
},
["Tiro di Gorka"] = {
63262,
},
["Gorka Periodic"] = {
63263,
},
["Glifo - Camuffamento"] = {
63268,
64260,
},
["Raffica Laser P3Wx2"] = {
63274,
63293,
63297,
63300,
64042,
66490,
},
["Marchio del Senzavolto"] = {
63276,
63278,
440588,
},
["Assailant Periodic Bowshot"] = {
63281,
},
["Tiro dell'Assalitore"] = {
63282,
63383,
},
["Pozzo di Sanità"] = {
63288,
64169,
64170,
},
["Freya Dummy Yellow"] = {
63292,
},
["Freya Dummy Blue"] = {
63294,
},
["Freya Dummy Green"] = {
63295,
},
["Rigenera Energia"] = {
63299,
},
["Amo"] = {
63301,
140542,
},
["Rappresaglia Torva"] = {
63305,
64039,
},
["Tiro Multiplo di Gorka"] = {
63306,
},
["Zaino Razzo"] = {
63307,
63341,
68645,
68721,
69188,
69193,
72359,
73077,
77814,
77816,
110054,
146572,
177614,
177615,
269585,
287989,
361245,
383331,
1213208,
},
["Glifo - Esilio Cremisi"] = {
63312,
64250,
},
["Foskimus il Gladiatore"] = {
63318,
75936,
},
["Saronite Animus Formation Visual"] = {
63319,
},
["Vapori di Saronite"] = {
63322,
63323,
63337,
63338,
},
["Saldatura"] = {
63339,
63340,
295982,
295984,
},
["Focused Eyebeam Summon Trigger"] = {
63342,
},
["Evocazione: Raggio Concentrato"] = {
63343,
63701,
},
["Raggio Concentrato Periodico"] = {
63347,
63977,
},
["Focused Eyebeam Visual Trigger (Kologarn)"] = {
63348,
},
["Focused Eyebeam Visual"] = {
63352,
},
["Giustizia"] = {
63353,
181624,
181708,
181710,
181711,
},
["Schianto dall'Alto"] = {
63356,
64003,
79580,
88482,
90063,
147095,
148240,
155299,
155300,
155301,
158631,
173190,
175765,
224689,
224694,
266998,
304202,
337714,
369751,
376472,
1248475,
},
["Esplosione Polverosa"] = {
63360,
84509,
85543,
88622,
115996,
155278,
277357,
},
["Boss del Flagello 01 Vittoria"] = {
63361,
},
["Boss del Flagello 02 Vittoria"] = {
63362,
},
["Boss del Flagello 03 Vittoria"] = {
63363,
},
["Barriera di Saronite"] = {
63364,
},
["Boss del Flagello 01 Vittoria - Lascia Oggetto"] = {
63365,
},
["Boss del Flagello 02 Vittoria - Lascia Oggetto"] = {
63366,
},
["Boss del Flagello 03 Vittoria - Lascia Oggetto"] = {
63367,
},
["Visuale Raggio Concentrato Periodico"] = {
63369,
},
["Creazione Spada Giocattolo"] = {
63380,
63384,
},
["Scalpello dei Goblin"] = {
63381,
},
["Scarica Rapida"] = {
63382,
63387,
64019,
64531,
64532,
64840,
64841,
},
["Fai Esplodere Blocco di Pietra"] = {
63385,
},
["Evocazione: Blocco di Pietra Piccolo"] = {
63386,
},
["Danni Fisici Aumentati"] = {
63391,
},
["Lancio Pezzi di Roccia"] = {
63392,
},
["Gorka Kill Credit"] = {
63393,
},
["Vessillo dell'Aspirante di Gnomeregan"] = {
63394,
},
["Vessillo del Valoroso di Gnomeregan"] = {
63395,
},
["Vessillo del Campione di Gnomeregan"] = {
63396,
63442,
63452,
},
["Vessillo dell'Aspirante di Sen'jin"] = {
63397,
},
["Vessillo del Valoroso di Sen'jin"] = {
63398,
},
["Vessillo del Campione di Sen'jin"] = {
63399,
63446,
63448,
},
["Vessillo dell'Aspirante di Lunargenta"] = {
63401,
66358,
},
["Vessillo del Valoroso di Lunargenta"] = {
63402,
},
["Vessillo del Campione di Lunargenta"] = {
63403,
63438,
63455,
},
["Vessillo dell'Aspirante di Darnassus"] = {
63404,
},
["Vessillo del Valoroso di Darnassus"] = {
63405,
},
["Vessillo del Campione di Darnassus"] = {
63406,
63443,
63449,
},
["Cosmetic - Death & Decay (death knight visual only)"] = {
63407,
},
["Caricamento"] = {
63414,
155180,
155181,
205032,
332156,
332157,
332170,
365925,
469917,
1238250,
1238251,
1238252,
1238256,
1238257,
1238258,
1238259,
1300670,
},
["Veicolo Danneggiato"] = {
63415,
},
["Oscurità Profonda"] = {
63420,
},
["Vessillo dell'Aspirante di Exodar"] = {
63421,
},
["Vessillo del Valoroso di Exodar"] = {
63422,
},
["Vessillo del Campione di Exodar"] = {
63423,
63439,
63450,
},
["Gorka Ping Assalitori"] = {
63424,
},
["Vessillo dell'Aspirante di Forgiardente"] = {
63425,
},
["Vessillo del Valoroso di Forgiardente"] = {
63426,
},
["Vessillo del Campione di Forgiardente"] = {
63427,
63440,
63453,
},
["Vessillo dell'Aspirante di Sepulcra"] = {
63428,
},
["Vessillo del Valoroso di Sepulcra"] = {
63429,
},
["Vessillo del Campione di Sepulcra"] = {
63430,
63441,
63451,
},
["Vessillo dell'Aspirante di Orgrimmar"] = {
63431,
},
["Vessillo del Valoroso di Orgrimmar"] = {
63432,
},
["Vessillo del Campione di Orgrimmar"] = {
63433,
63444,
63454,
},
["Vessillo dell'Aspirante di Picco del Tuono"] = {
63434,
},
["Vessillo del Valoroso di Picco del Tuono"] = {
63435,
},
["Vessillo del Campione di Picco del Tuono"] = {
63436,
63445,
63456,
},
["Tocco di Pengoro"] = {
63459,
},
["Combatant Tracker"] = {
63462,
},
["Bandiera dell'Idoneità al Torneo dell'Alleanza"] = {
63463,
},
["Bandiera dell'Idoneità al Torneo dell'Orda"] = {
63464,
},
["Rilascia Idoneità al Torneo dell'Alleanza"] = {
63465,
},
["Rilascia Idoneità al Torneo dell'Orda"] = {
63466,
},
["Creazione Chiazza di Sangue"] = {
63471,
303492,
},
["Vessillo del Valoroso della Crociata d'Argento"] = {
63500,
},
["Vessillo del Campione della Crociata d'Argento"] = {
63501,
},
["Throw Boulder, Low"] = {
63508,
},
["Tiro dei Troncorotto"] = {
63509,
},
["Quest Credit - Trigger - Valiant"] = {
63515,
},
["Segatronchi dei Cantaguerra"] = {
63517,
},
["Piazzamento Bandiera del Campione dell'Alleanza"] = {
63518,
},
["Piazzamento Bandiera del Campione dell'Orda"] = {
63519,
},
["Lama Segatronchi dei Cantaguerra"] = {
63520,
},
["Tiro del Difensore Troncorotto"] = {
63522,
},
["Tiro del Balestriere di Valtetra"] = {
63523,
},
["Evocazione: Sfera Carica"] = {
63527,
},
["Ondata Tempestosa"] = {
63533,
},
["Sfera Carica"] = {
63537,
},
["Explosives Shredding: Shredder Return Kill Credit"] = {
63555,
},
["Fel Fire Cosmetic"] = {
63558,
187743,
},
["Trasformazione Oscura"] = {
63560,
70895,
70900,
180805,
325554,
344955,
1233448,
1235391,
1306626,
1306636,
1306637,
},
["Aspirazione Vilfuoco"] = {
63565,
},
["Schianto dall'Alto a Una Mano"] = {
63573,
64006,
},
["Protezione dell'Anima"] = {
63574,
78500,
78501,
310588,
364591,
1250096,
},
["Scia di Fumo"] = {
63575,
},
["Chaotic Rift Aggro Effect"] = {
63576,
},
["Chaotic Rift Aggro Proc"] = {
63577,
},
["Chiusura Portale"] = {
63578,
178481,
178482,
186272,
233382,
233383,
236505,
240522,
295931,
},
["Gnarl's Bough Dummy"] = {
63579,
},
["Desolazione"] = {
63583,
66800,
66801,
66802,
66803,
236494,
310323,
310324,
310325,
315906,
327982,
327992,
329455,
329574,
362427,
365033,
365034,
365035,
369932,
1270946,
1270947,
1270948,
1270949,
1270951,
1270952,
1270953,
1270954,
},
["Saluto del Felino a Molla"] = {
63599,
},
["Explosives Shredding: Horde Explosives Call for Help"] = {
63600,
},
["Colpisci con una Chiave Meccanica!"] = {
63603,
},
["Camicia Attillata Viola Epica"] = {
63604,
},
["Vessillo dell'Aspirante della Crociata d'Argento"] = {
63606,
},
["Vessillo dell'Aspirante dei Cavalieri della Spada d'Ebano"] = {
63607,
},
["Vessillo del Valoroso dei Cavalieri della Spada d'Ebano"] = {
63608,
},
["Vessillo del Campione dei Cavalieri della Spada d'Ebano"] = {
63609,
},
["Marchio Folgorante"] = {
63610,
63612,
63673,
63674,
},
["Devastarmatura"] = {
63615,
63616,
162930,
176721,
185197,
},
["Verme dell'Ombra"] = {
63619,
63620,
},
["Apprendi una Seconda Specializzazione Talenti"] = {
63624,
},
["Uccisione Istantanea Braccio di Kologarn"] = {
63628,
},
["Danni Braccio Morto Kologarn"] = {
63629,
63979,
},
["Eruzione Vendicativa"] = {
63630,
},
["Raptor Lanciascura"] = {
63635,
},
["Montone di Forgiardente"] = {
63636,
},
["Fiera della Notte Darnassiana"] = {
63637,
},
["Tecnostruzzo di Gnomeregan"] = {
63638,
},
["Elekk di Exodar"] = {
63639,
},
["Lupo di Orgrimmar"] = {
63640,
},
["Kodo di Picco del Tuono"] = {
63641,
},
["Zampalesta di Lunargenta"] = {
63642,
},
["Cavallo da Guerra dei Reietti"] = {
63643,
},
["Specializzazione Secondaria"] = {
63644,
},
["Specializzazione Primaria"] = {
63645,
},
["Revert to One Talent Specialization"] = {
63651,
},
["Arcane Explosion Visual (Massive)"] = {
63660,
},
["Evocazione: Gran Destriero del Torneo d'Argento"] = {
63663,
},
["Evocazione: Nerodestriero del Torneo"] = {
63664,
},
["Focused Eyebeam Visual 2"] = {
63676,
},
["Earthliving Visual"] = {
63678,
},
["Apprendi Alterna Specializzazione Talenti"] = {
63680,
},
["Combinazione Spiriti Incontaminati"] = {
63682,
},
["The Forest Heart: See Invisibility - Alliance"] = {
63683,
},
["The Forest Heart: See Invisibility - Horde"] = {
63684,
},
["Cosmetic - Seed of Corruption State"] = {
63686,
},
["Cosmetic - Pestilence State"] = {
63687,
},
["The Forest Heart: Invisibility - Alliance"] = {
63688,
},
["Sfera di Plasma"] = {
63689,
64535,
65647,
65648,
218520,
223243,
},
["NPC Juggle Ball"] = {
63692,
},
["NPC Juggle Ball (Catch)"] = {
63693,
},
["NPC Juggle Ball (Juggling)"] = {
63694,
},
["NPC Juggle Ball (No Catch)"] = {
63695,
},
["NPC Juggle Ball II"] = {
63696,
},
["Raccolta del Cuore della Foresta"] = {
63697,
},
["Purificazione del Cuore della Foresta"] = {
63698,
},
["Fornisci Abilità Meccaniche"] = {
63699,
},
["Focused Eyebeam Visual Right Eye"] = {
63702,
},
["Ondata del Vuoto"] = {
63703,
63705,
260474,
446086,
},
["Camuffamento da Imp"] = {
63704,
},
["Impara Attivazione della tua Specializzazione Primaria"] = {
63706,
},
["Impara Attivazione della tua Specializzazione Secondaria"] = {
63707,
},
["Evocazione: Bestia del Vuoto"] = {
63708,
},
["Aggro Creator"] = {
63709,
92902,
},
["Barriera del Vuoto"] = {
63710,
76959,
170163,
245254,
263848,
286943,
448329,
473405,
1224644,
1225381,
1235807,
1236563,
1265996,
1286012,
1296423,
},
["Feticcio di Sen'jin"] = {
63712,
},
["Urlo di Pietra"] = {
63716,
63720,
64004,
64005,
},
["Throw Boulder, Phase 2"] = {
63719,
},
["Pacificazione Personale"] = {
63726,
109148,
},
["Accuratezza Minore"] = {
63729,
},
["Elisir dell'Accuratezza Minore"] = {
63732,
},
["Provvidenza"] = {
63733,
},
["Drappo di Seta di Ragno"] = {
63742,
},
["Amuleto del Verosguardo"] = {
63743,
},
["Accuratezza Inferiore"] = {
63746,
},
["Torcia ad Alta Potenza"] = {
63750,
},
["Bellezza"] = {
63751,
182311,
},
["Low Sanity Screen Effect"] = {
63752,
},
["Protezione del Dominio Mentale"] = {
63759,
},
["Target Search A"] = {
63761,
},
["Target Search B"] = {
63762,
},
["Target Search C"] = {
63763,
},
["Target Search D"] = {
63764,
},
["Spazzata di Braccio"] = {
63766,
63983,
},
["Robobomba"] = {
63767,
63801,
63811,
1246575,
1246722,
},
["New Auberdine: See Quest Invis 1"] = {
63776,
},
["New Auberdine: See Quest Invis 2"] = {
63777,
},
["Mist's Edge: See Quest Invis 1"] = {
63780,
},
["Cliffspring Hollow: See Quest Invis 1"] = {
63781,
},
["Forest Heart Bunny Invis"] = {
63787,
},
["Visuale Onda d'Urto"] = {
63788,
},
["Evocazione: Zampalesta del Torneo (Aspirante)"] = {
63791,
},
["Evocazione: Destriero del Torneo (Aspirante)"] = {
63792,
},
["Testa di Mimiron"] = {
63796,
},
["Lancio Sangue"] = {
63797,
},
["Evocazione: Vrykul del Ferro"] = {
63798,
},
["Spirit Particles (green) - 20 Seconds"] = {
63799,
},
["Legame Cerebrale"] = {
63802,
63803,
63804,
},
["Forest Heart Kill Credit"] = {
63810,
},
["Argent Crusade Hand Pennant"] = {
63814,
},
["Fragore"] = {
63818,
116345,
128050,
128053,
164002,
164060,
171385,
171386,
175464,
175468,
175542,
175544,
175545,
175573,
175835,
175913,
199290,
199292,
215390,
215391,
256568,
256569,
286520,
286526,
286532,
286534,
286536,
286548,
286549,
287038,
291078,
297261,
297262,
411601,
415474,
415475,
456249,
456250,
470186,
},
["Evocazione: Scartobot"] = {
63819,
64398,
64426,
64427,
300937,
},
["Evocazione: Scrap Bot Trigger"] = {
63820,
64425,
},
["Macerie Cadenti"] = {
63821,
64001,
332551,
332552,
332572,
332660,
332679,
341103,
341190,
341192,
341193,
347766,
347767,
347768,
415506,
415537,
1283351,
1283353,
1283355,
1283357,
1283360,
1286885,
1297940,
1297942,
1297943,
},
["New Auberdine: See Quest Invis 3"] = {
63822,
},
["Invito al Torneo d'Argento"] = {
63823,
},
["Argent Tournament Invitation (Effect)"] = {
63824,
},
["Affondo Fendente"] = {
63825,
},
["Setting a Slobberfang Trap"] = {
63828,
},
["Lancio Polvere di Segnalazione"] = {
63829,
},
["Malattia della Mente"] = {
63830,
63881,
},
["Distintivo d'Encomio di Darnassus"] = {
63832,
},
["Distintivo d'Encomio di Exodar"] = {
63833,
},
["Distintivo d'Encomio di Gnomeregan"] = {
63834,
},
["Distintivo d'Encomio di Forgiardente"] = {
63835,
},
["Distintivo d'Encomio di Roccavento"] = {
63836,
},
["Distintivo d'Encomio di Orgrimmar"] = {
63837,
},
["Distintivo d'Encomio di Sen'jin"] = {
63838,
},
["Distintivo d'Encomio di Lunargenta"] = {
63839,
},
["Distintivo d'Encomio di Picco del Tuono"] = {
63840,
},
["Distintivo d'Encomio di Sepulcra"] = {
63841,
},
["Evocazione: Getto Vile"] = {
63842,
},
["Script Cast Summon Getto Vile"] = {
63843,
},
["Ippogrifo d'Argento"] = {
63844,
},
["Creazione Lancia"] = {
63845,
63914,
63915,
63916,
63917,
63918,
63919,
63920,
63921,
63922,
63923,
63931,
64682,
},
["Braccio della Legge"] = {
63846,
},
["Cuore Esposto"] = {
63849,
},
["Veicolo Cardiaco"] = {
63852,
},
["Catene della Legge"] = {
63861,
},
["Death Ray Warning Visual"] = {
63882,
256570,
},
["Raggio della Morte Periodico"] = {
63883,
},
["Death Ray Damage Visual"] = {
63886,
},
["Visuale Origine Raggio della Morte"] = {
63893,
},
["Barriera Ombrosa"] = {
63894,
64775,
373607,
},
["Trasformazione Fase 3"] = {
63895,
},
["Camuffamento"] = {
63899,
121308,
165703,
165708,
202080,
202096,
259332,
406607,
1244216,
1244219,
1256125,
1266604,
},
["Trample Aura Offtime"] = {
63909,
},
["Aura di Calpestamento"] = {
63910,
},
["Sacca di Smeraldo"] = {
63924,
},
["Brazier Bunny Flare"] = {
63936,
},
["Corruzione di Rivafosca"] = {
63939,
63940,
},
["Evocazione: Krokk"] = {
63942,
},
["Esilio Cremisi"] = {
63943,
},
["Force Cast Summon Krokk"] = {
63946,
},
["Cura del Dono di Eonar"] = {
63947,
},
["Proto-Draco Ferroso"] = {
63956,
},
["Stone Grip Enter Visual Spell"] = {
63962,
},
["Proto-Draco Rugginoso"] = {
63963,
},
["Sfera Infuocata"] = {
63964,
63971,
},
["NPC Appearance - Champion 02"] = {
63965,
},
["NPC Appearance - Valiant 03"] = {
63966,
},
["Resilienza PvP Migliorata 50"] = {
63972,
},
["Tempra Migliorata 75"] = {
63973,
},
["Esplosione di Pietra"] = {
63978,
175162,
394800,
},
["Odio a Zero"] = {
63984,
96735,
},
["Stanza dell'Illusione"] = {
63988,
},
["Teletrasporto: Illusione di Roccavento"] = {
63989,
},
["Teletrasporto: Stanza Principale"] = {
63992,
},
["Cancel Illusion Room Aura"] = {
63993,
},
["Bowman Shot, Phase 2"] = {
63994,
},
["Eruzione Lunare"] = {
63996,
},
["Teletrasporto: Stanza dell'Illusione"] = {
63997,
},
["Teletrasporto: Illusione della Corona di Ghiaccio"] = {
63998,
},
["Quest Phase 1"] = {
64000,
65471,
},
["Stopping the Rituals: See Invisibility - Alliance"] = {
64007,
},
["Demon Duty: See Invisibility - Horde"] = {
64008,
},
["Stopping the Rituals: Invisibility - Alliance"] = {
64009,
},
["Indefinibile"] = {
64010,
64013,
},
["Demon Duty: Invisibility - Horde"] = {
64011,
},
["Tentacolo Rivelato"] = {
64012,
},
["Teletrasporto: Campo Base della Spedizione"] = {
64014,
},
["Zona del Vuoto del Tentacolo"] = {
64017,
64384,
},
["Teletrasporto: Conservatorio"] = {
64024,
},
["Teletrasporto: Sale dell'Intelletto"] = {
64025,
},
["Teletrasporto: Sale dell'Inverno"] = {
64026,
},
["Teletrasporto: Discesa nella Follia"] = {
64027,
},
["Teletrasporto: Forgia Colossale"] = {
64028,
},
["Teletrasporto: Passaggio Infranto"] = {
64029,
},
["Teletrasporto: Anticamera"] = {
64030,
186903,
},
["Teletrasporto: Cantiere di Demolizione"] = {
64031,
},
["Teletrasporto: Campi di Formazione"] = {
64032,
},
["Evocazione: Spirito Quercia Arrabbiato"] = {
64040,
},
["Respinta di Eruzione Lunare"] = {
64043,
},
["Scudo della Mente"] = {
64045,
},
["Luna Nuova"] = {
64046,
64047,
64048,
64049,
64052,
202767,
202787,
214842,
274281,
373253,
419393,
},
["Evocatore in Blocco di Pietra"] = {
64050,
},
["Rituali della Luna Nuova"] = {
64051,
},
["Tomo del Crepuscolo"] = {
64053,
},
["Impepata di Bivalve"] = {
64054,
64081,
},
["Summon Stone Thrower Bunny"] = {
64055,
},
["Pazzia Indotta"] = {
64059,
},
["NPC Clear Combatant"] = {
64065,
},
["Eguaglia Salute"] = {
64066,
64069,
},
["Darkshore - DGK - Green Disease Visual"] = {
64070,
},
["Lancio Minerale Maledetto"] = {
64074,
},
["Summon Felfire Projectile Bunny"] = {
64075,
},
["[DND] Defend Aura (04 seconds)"] = {
64076,
},
["Cura Cavalcatura"] = {
64077,
66483,
},
["Cosmetic - Fel Flame Patch 0.25"] = {
64078,
},
["Tiro di Vilfuoco"] = {
64080,
232897,
233733,
233753,
},
["Emote State: Joust Ready"] = {
64082,
},
["Ping Demolitore"] = {
64083,
},
["Impatto Vilmissile"] = {
64084,
},
["Cosmetic - Fel Flame Patch 2.0"] = {
64086,
},
["Impulso di Vilfuoco"] = {
64089,
},
["Insegna Percorso di Trasporto per Cuorifiume"] = {
64090,
},
["Fel Immolation - Phased Elves"] = {
64091,
},
["Phased Elf Suicide"] = {
64092,
},
["Main Hand Return Visual"] = {
64097,
},
["Fel Immolation - Phased Ancients"] = {
64099,
},
["Quest Credit - Trigger - Dummy - 01"] = {
64104,
},
["Assign Ancient Credit to Master"] = {
64105,
},
["Ancient Kill Credit"] = {
64106,
},
["Quest Credit - Trigger - Dummy - 02"] = {
64107,
},
["Fel Fire Flame Effect"] = {
64108,
},
["Fel Fire Periodic"] = {
64109,
},
["Fel Immolation Dummy - Phased Ancients"] = {
64110,
},
["Fel Fire Flame Effect, Huge"] = {
64111,
},
["Jeran Lockwood Credit"] = {
64113,
},
["Rugan Steelbelly Credit"] = {
64114,
},
["Valis Windchaser Credit"] = {
64115,
},
["Pelliccia di Orsocardo"] = {
64116,
},
["Cancel Imp Disguise"] = {
64118,
},
["Torso Disattivato"] = {
64120,
},
["Penetrazione Magica Migliorata 55"] = {
64121,
},
["Esplosione del Buco Nero"] = {
64122,
65108,
},
["Penetrazione Magica Migliorata 59"] = {
64124,
},
["Stritolamento"] = {
64125,
64126,
76026,
76038,
95463,
220601,
258058,
},
["Anima e Corpo"] = {
64129,
65081,
224098,
441470,
},
["Penetrazione Magica Migliorata 31"] = {
64130,
},
["Tentacolo Costrittore"] = {
64132,
64133,
},
["Stato Buco Nero"] = {
64135,
},
["Tentacolo Frantumatore"] = {
64139,
},
["Mazzo superiore - Crea Spada Giocattolo"] = {
64142,
},
["Tentacolo Corruttore"] = {
64143,
},
["Potenza Ridotta"] = {
64145,
64148,
},
["Piaga Nera"] = {
64153,
64155,
203592,
},
["Apatia"] = {
64156,
129793,
390668,
390669,
},
["Maledizione della Rovina"] = {
64157,
69969,
70144,
75017,
169030,
223337,
223358,
229716,
265412,
1217973,
1258414,
1294782,
1294789,
},
["Guardiano Immortale"] = {
64158,
},
["Sguardo Lunatico"] = {
64163,
64164,
64167,
64168,
},
["Death Animation"] = {
64165,
},
["Estinzione Vita Globale"] = {
64166,
},
["Tempesta Titanica"] = {
64171,
64172,
},
["Illusione Infranta"] = {
64173,
65238,
},
["Sguardo Vigile di Hodir"] = {
64174,
},
["Sparizione Drachi"] = {
64183,
},
["Tra le Fauci del Dio Antico"] = {
64184,
},
["Scudo della Tempesta"] = {
64187,
386223,
386224,
386225,
386226,
},
["Cure Dimezzate"] = {
64188,
},
["Crepacuore"] = {
64193,
65737,
},
["Distruzione Tavolo da Lavoro 1"] = {
64194,
},
["Distruzione Tavolo da Lavoro 2"] = {
64196,
},
["Distruzione Tavolo da Lavoro"] = {
64197,
},
["Trance Silvestre"] = {
64198,
},
["Bivalve Acquascura Gigante"] = {
64202,
},
["Prova Bersaglio in Mischia"] = {
64204,
},
["Scintilla della Vita"] = {
64210,
},
["Prova Bersaglio a Distanza"] = {
64211,
},
["Prova Bersaglio Carica"] = {
64212,
},
["Sovraccaricato"] = {
64217,
111007,
116989,
117204,
117220,
117228,
117877,
117878,
136295,
136322,
136694,
139397,
140025,
167817,
211970,
231249,
288251,
308762,
338744,
338756,
392055,
392128,
396827,
405827,
414197,
419254,
1216544,
1223114,
1223165,
},
["Detonazione Sovraccaricata"] = {
64219,
},
["[DND] Defend Aura (08 seconds)"] = {
64220,
},
["[DND] Defend Aura (06 seconds)"] = {
64221,
},
["[DND] Defend Aura (07 seconds)"] = {
64222,
},
["[DND] Defend Aura (10 seconds)"] = {
64223,
},
["Assorbimento Presa Rocciosa"] = {
64224,
64225,
},
["Caricamento Statico"] = {
64227,
64236,
},
["Kadrak verso Troncorotto"] = {
64231,
},
["Evocazione: Zannabruta III"] = {
64239,
},
["Evocazione: Kadrak"] = {
64240,
},
["Quest Phase 2"] = {
64241,
64504,
},
["Rimozione Visione dello Spirito"] = {
64242,
},
["Tempo Gossip Kadrak"] = {
64243,
},
["Withering Thicket: See Quest Invis 1"] = {
64245,
},
["Force Master Ride Brutusk 03"] = {
64264,
},
["Cavalca Zannabruta III"] = {
64265,
},
["Canalizzazione Ologramma di Freya"] = {
64269,
},
["Kadrak Cavalca"] = {
64272,
},
["Kadrak Cavalca Zannabruta"] = {
64293,
},
["Chiama Ent Avvizzito"] = {
64306,
},
["Libro della Maestria dei Glifi"] = {
64323,
},
["Canalizzazione Ologramma di Sif"] = {
64324,
},
["Tiro Speciale di Zannabruta"] = {
64325,
},
["Tiro di Zannabruta"] = {
64326,
},
["Catena di Fulmini di Zannabruta"] = {
64327,
},
["Benedizione dell'Orsocardo"] = {
64329,
},
["Famiglio - Orso"] = {
64330,
},
["Famiglio - Granchio"] = {
64331,
},
["Famiglio - Crocolisco"] = {
64332,
},
["Famiglio - Gorilla"] = {
64333,
},
["Famiglio - Falena"] = {
64334,
},
["Famiglio - Iena"] = {
64335,
},
["Famiglio - Sporofago"] = {
64336,
},
["Famiglio - Zampalunga"] = {
64337,
},
["Famiglio - Vespa"] = {
64338,
},
["Famiglio - Tartaruga"] = {
64339,
},
["Benedizione del Braccaluna"] = {
64340,
},
["Benedizione del Cervo"] = {
64341,
192074,
},
["Sforzi Combinati"] = {
64347,
},
["Impulso Manuale"] = {
64348,
64352,
64536,
64537,
},
["Robot Costruttore XS-001"] = {
64351,
},
["Medusa in Gelatina"] = {
64358,
},
["Legame Rituale"] = {
64359,
},
["Brain Hurt Visual"] = {
64361,
},
["Nube del Legame Rituale"] = {
64362,
},
["Pesce Fantasma"] = {
64366,
},
["Algalon Event Beam"] = {
64367,
},
["Forza del Branco"] = {
64369,
64381,
171114,
178149,
178150,
189715,
199184,
199186,
200922,
260057,
341222,
341223,
359768,
364230,
364232,
364233,
365338,
},
["Armistizio"] = {
64373,
},
["Agguato Selvaggio"] = {
64374,
64666,
},
["Squarciacarne"] = {
64375,
64667,
128533,
128538,
138410,
138411,
175167,
296060,
1253739,
},
["Lancio del Barile"] = {
64376,
64377,
106847,
106848,
116886,
116887,
118275,
121253,
121255,
123063,
128847,
165148,
172780,
202482,
202484,
209152,
242686,
279954,
317495,
330911,
333354,
333356,
432228,
432229,
471139,
471141,
},
["Lancio Frantumante"] = {
64380,
64382,
65940,
65941,
79883,
84817,
372399,
394352,
},
["Rotazione"] = {
64385,
191917,
213361,
290247,
290267,
308596,
328158,
328239,
330540,
},
["Detonazione Avvistatrice"] = {
64389,
64392,
64678,
64679,
},
["Despawn Black Hole"] = {
64391,
},
["Mimiron Sleep Visual"] = {
64393,
64394,
},
["Assalto Quantico"] = {
64395,
64592,
},
["Sciame Miagolante"] = {
64396,
},
["Evocazione: Guardiano Miagolante"] = {
64397,
},
["Verme Luminescente"] = {
64401,
},
["Forcecast Summon Nightsaber"] = {
64403,
64408,
64409,
64410,
65152,
65153,
66159,
},
["Cooldown: Creature Special 2 (20s)"] = {
64404,
136951,
},
["Benedizione dei Re Antichi"] = {
64411,
186515,
},
["Pugno Fasico"] = {
64412,
64417,
},
["Protezione dei Re Antichi"] = {
64413,
181075,
},
["Teletrasporto Visuale Portale"] = {
64416,
},
["Pugno Fasico Alfa"] = {
64421,
64428,
64434,
64435,
},
["Strillo Sonico"] = {
64422,
64688,
136751,
151964,
152750,
258347,
266106,
344348,
},
["Sfera Infuocata - Speciale"] = {
64433,
},
["Nucleo Magnetico"] = {
64436,
64444,
},
["Aura di Freccia Infuocata"] = {
64437,
},
["Effetto Nucleo Magnetico"] = {
64438,
},
["Guardialama"] = {
64440,
64441,
64442,
129754,
442715,
},
["Big Bang"] = {
64443,
64584,
222761,
},
["Rimozione Personaggio dalla Fase"] = {
64445,
},
["Attivazione Difensore Ferino"] = {
64447,
64449,
},
["Activate Feral Defender Summon Trigger"] = {
64448,
},
["Evocazione: Materia Oscura Sguinzagliata"] = {
64450,
},
["Essenza Ferina"] = {
64455,
},
["Feral Essence Application Removal"] = {
64456,
},
["Essenza Ferina Penetrante"] = {
64457,
64458,
64459,
64675,
64676,
},
["Permanent Feign Death (No Anim) (Root)"] = {
64461,
},
["Drowned State"] = {
64462,
77564,
117509,
},
["Despawn Assault Bots"] = {
64463,
},
["Faro dell'Ombra"] = {
64465,
},
["Void Zone Visual"] = {
64469,
178673,
},
["Evocazione: Void Zone Visual"] = {
64470,
},
["Generic Dummy (Self-Target)"] = {
64471,
},
["Forza del Creatore"] = {
64473,
64474,
64475,
},
["Lancio Macigno di Zannabruta"] = {
64477,
},
["Agguato Ferino"] = {
64478,
64669,
},
["Shadow Paws"] = {
64479,
},
["Sparizione in Acqua"] = {
64480,
},
["Probabilità di Critico Ridotta 100%"] = {
64481,
},
["Torre della Vita"] = {
64482,
},
["Ascesa al Paradiso"] = {
64487,
},
["Unphase Timer"] = {
64488,
},
["Scatto Ferino"] = {
64489,
64496,
64674,
74566,
76492,
},
["Trasformazione Cavaliere Nero"] = {
64490,
},
["Generato di Recente"] = {
64497,
72954,
},
["Trasformazione Cavaliere Nero 2"] = {
64498,
},
["Segnala al Gran Destriero d'Argento"] = {
64500,
},
["Force Cast Signal to Argent Charger"] = {
64501,
},
["Acqua"] = {
64502,
64503,
134614,
230770,
272831,
401084,
},
["Scudo Oscuro"] = {
64505,
211096,
301117,
352823,
407779,
},
["Contatore Spaccascudi"] = {
64507,
},
["Evocazione: MAG"] = {
64508,
},
["Codice di Risposta Alfa"] = {
64510,
64581,
1290194,
1290195,
},
["Immunità: Maledizione"] = {
64515,
},
["Mount Scale 135%"] = {
64523,
},
["Dischi di Platino della Battaglia"] = {
64524,
},
["Dischi di Platino della Magia"] = {
64525,
},
["Mount Scale 115%"] = {
64526,
},
["Dischi di Platino della Rapidità"] = {
64527,
},
["Ghiaccio Sciolto"] = {
64528,
64540,
64543,
137421,
},
["Verifica Personaggi"] = {
64547,
70331,
70332,
109022,
109035,
168926,
169071,
225848,
312056,
312057,
337599,
},
["Difesa dei Lanciarotta"] = {
64549,
},
["Freccia Infrangiscudi"] = {
64550,
},
["[DND] Defend Aura (05 seconds)"] = {
64553,
},
["Follia Periodica"] = {
64554,
64555,
},
["Ultima Difesa dei Lanciarotta"] = {
64557,
},
["Lancio Secchio d'Acqua"] = {
64558,
64732,
113949,
130754,
160170,
163060,
217784,
258656,
},
["Evocazione: Flames Spread Trigger"] = {
64562,
},
["Evocazione: Flames Initial"] = {
64563,
64567,
},
["Evocazione: Flames Spread"] = {
64564,
},
["Astranaar's Burning!: Smoke"] = {
64565,
},
["Riserva di Sangue"] = {
64568,
64569,
},
["Soppressore delle Fiamme"] = {
64570,
65192,
},
["Succhiasangue"] = {
64571,
64579,
70855,
206931,
214976,
291338,
314980,
458687,
1295537,
1295546,
},
["Astranaar's Burning!: See Invisibility 01"] = {
64572,
},
["Astranaar's Burning!: Invisibility"] = {
64573,
},
["Astranaar's Burning!: See Invisibility 02"] = {
64574,
},
["Taxi - Splintertree to Zoramgar"] = {
64575,
},
["Court of Bones Phase Shift"] = {
64576,
},
["Troncorotto verso Zoram'gar"] = {
64577,
},
["Return Fire: Quest Complete"] = {
64578,
},
["Algalon Event Beam Climax"] = {
64580,
},
["Modalità d'Emergenza"] = {
64582,
65101,
},
["Corte delle Ossa"] = {
64583,
},
["Bomba della Natura"] = {
64587,
64600,
64604,
64606,
64648,
64650,
},
["Fumo del Braciere"] = {
64601,
},
["Evocazione: Protettore Vendicativo Posseduto"] = {
64602,
},
["Forcecast Summon Vengeful Protector"] = {
64603,
},
["Evocazione: Focus di Quercia di Valtetra"] = {
64608,
},
["Evocazione: Quercia di Valtetra"] = {
64609,
},
["Espelli Passeggero 4"] = {
64614,
64632,
},
["Particelle del Mucchio di Neve"] = {
64615,
},
["Sirena Assordante"] = {
64616,
84151,
},
["Ricerca Fuoco"] = {
64617,
64618,
},
["Evocazione: Fire Bot Trigger"] = {
64620,
},
["Evocazione: Robopompiere"] = {
64621,
64622,
},
["Espelli Passeggero 5"] = {
64633,
71767,
},
["Espelli Passeggero 6"] = {
64634,
},
["Espelli Passeggero 7"] = {
64635,
},
["Espelli Passeggero 8"] = {
64636,
},
["Scudo dello Spettro dell'Inverno"] = {
64644,
},
["Saggezza Corrotta"] = {
64646,
},
["Cecità Nevosa"] = {
64647,
64654,
},
["Probabilità di Parata Ridotta 100%"] = {
64651,
},
["Cavallo da Guerra Scheletrico Blu"] = {
64656,
},
["Kodo Bianco"] = {
64657,
},
["Devasauro Malapelle"] = {
64659,
},
["Kit di Primo Soccorso"] = {
64660,
400397,
},
["Viverna dei Venti Prestata"] = {
64665,
64761,
64762,
},
["Lancio Bomba di Fuoco"] = {
64671,
},
["Throw Fire Bomb Periodic Aura"] = {
64672,
},
["Laser Concentrato"] = {
64683,
64684,
64685,
64687,
64691,
86956,
87115,
},
["Visuale Laser Concentrato"] = {
64690,
},
["Stritolato a Morte"] = {
64702,
64708,
},
["Evocazione: Costrutto Meccanico"] = {
64703,
},
["Scaglia dei Destini"] = {
64707,
},
["Tremore dello Schianto dall'Alto"] = {
64710,
64715,
},
["Fiamma Vivente"] = {
64712,
101320,
101321,
101322,
101323,
361469,
361500,
361509,
364664,
369398,
370260,
370262,
377277,
383880,
385757,
390389,
399787,
401382,
412551,
418108,
421806,
421820,
421821,
421887,
423904,
424490,
424508,
428500,
428652,
430803,
430806,
430817,
},
["Fiamme dei Cieli"] = {
64713,
64714,
},
["[DND] ReadyJoust Pose Aura"] = {
64718,
},
["Emanazione delle Fiamme"] = {
64720,
64721,
},
["Focused Eyebeam Immune Mechanic"] = {
64722,
},
["[DND] ReadyJoust Pose Effect"] = {
64723,
},
["Venti Surriscaldati"] = {
64724,
64737,
64746,
66277,
66278,
76157,
},
["Girocollo con Smeraldi"] = {
64725,
},
["Amuleto con Zaffiro Celestiale"] = {
64726,
},
["Vera del Mana Runica"] = {
64727,
},
["Anello con Sigillo Scarlatto"] = {
64728,
},
["Drappo Guardiagelo"] = {
64729,
},
["Mantello della Neve Cremisi"] = {
64730,
},
["Tartaruga di Mare"] = {
64731,
},
["Item - Death Knight T8 Melee 2P Bonus"] = {
64735,
},
["Item - Death Knight T8 Melee 4P Bonus"] = {
64736,
},
["Icona della Fede"] = {
64738,
64739,
},
["Tramortimento d'Energia"] = {
64740,
64747,
64863,
64876,
413813,
},
["Canto di Pandora"] = {
64741,
64742,
},
["Item - Death Knight T8 Tank 2P Bonus"] = {
64744,
},
["Item - Death Knight T8 Tank 4P Bonus"] = {
64745,
64748,
},
["Torna ad Astranaar!"] = {
64750,
},
["Dissoluzione Cavalcatura del Prestatore"] = {
64751,
},
["Item - Druid T8 Feral 2P Bonus"] = {
64752,
},
["Kologarn Arm Respawn Visual"] = {
64753,
},
["Item - Druid T8 Feral 4P Bonus"] = {
64754,
},
["Item - Druid T8 Restoration 2P Bonus"] = {
64756,
},
["Item - Druid T8 Restoration 4P Bonus"] = {
64760,
},
["Cuore di Ferro"] = {
64763,
192450,
369684,
391395,
},
["Cuore del Generale"] = {
64764,
64765,
},
["Raffica Laser"] = {
64766,
64769,
},
["Danneggiato"] = {
64770,
67323,
123818,
141340,
278402,
284433,
292841,
295519,
295520,
295524,
295525,
295526,
295528,
296738,
296739,
296740,
304473,
359696,
364440,
405319,
1282767,
1295794,
},
["Fusione dell'Armatura"] = {
64771,
64821,
78127,
78128,
},
["Coda della Cometa"] = {
64772,
64786,
},
["Trasformazione Sif"] = {
64778,
},
["Balzo Caricato"] = {
64779,
64781,
64788,
64822,
},
["[DND] Joust Music"] = {
64780,
},
["Trasporto - da Entrata di Azshara a Bastione di Mor'shan"] = {
64782,
},
["Dispositivo di Dislocazione"] = {
64783,
},
["[DND] Herald Music"] = {
64787,
},
["Azshara Entrance to Mor'Shan Ramparts Taxi Spell"] = {
64789,
},
["Sangue del Dio Antico"] = {
64790,
64792,
},
["[DND] No Music"] = {
64794,
64857,
},
["[DND] Dalaran -> Argent Tournament"] = {
64795,
},
["[DND] NPC Whisper"] = {
64798,
},
["Pietra dell'Ira"] = {
64800,
},
["Fine Controllo Robobomba Murloc"] = {
64802,
},
["Sconfitto Darnassus"] = {
64805,
},
["[DND] NPC Whisper - Balance"] = {
64806,
},
["[DND] NPC Whisper - Lance"] = {
64807,
},
["Sconfitto Exodar"] = {
64808,
},
["Sconfitto Gnomeregan"] = {
64809,
},
["Sconfitto Forgiardente"] = {
64810,
},
["Sconfitto Orgrimmar"] = {
64811,
},
["Sconfitto Sen'jin"] = {
64812,
},
["Sconfitto Lunargenta"] = {
64813,
},
["Sconfitto Roccavento"] = {
64814,
},
["Sconfitto Picco del Tuono"] = {
64815,
},
["Sconfitto Sepulcra"] = {
64816,
},
["Item - Druid T8 Balance 2P Bonus"] = {
64818,
},
["Item - Druid T8 Balance 4P Bonus"] = {
64824,
},
["[DND] No Music - Trigger"] = {
64826,
},
["Murloc Kill Credit (Force spell to player)"] = {
64827,
},
["Threat Wipe Test"] = {
64828,
},
["[DND] Bested Trigger Gnomeregan"] = {
64830,
},
["[DND] Bested Trigger Darnassus"] = {
64831,
},
["[DND] Bested Trigger Ironforge"] = {
64832,
},
["[DND] Bested Trigger Orgrimmar"] = {
64833,
},
["[DND] Bested Trigger Sen'jin"] = {
64834,
},
["[DND] Bested Trigger Silvermoon"] = {
64835,
},
["[DND] Bested Trigger Stormwind"] = {
64836,
},
["[DND] Bested Trigger Thunder Bluff"] = {
64837,
},
["[DND] Bested Trigger Exodar"] = {
64838,
},
["[DND] Bested Trigger Undercity"] = {
64839,
},
["Pugni delle Fiamme"] = {
64842,
87859,
87874,
87896,
87897,
169804,
175341,
175345,
246907,
},
["Inno Divino"] = {
64843,
64844,
70619,
125562,
131773,
282667,
282668,
},
["Getti di Fiamme Runici"] = {
64847,
64988,
},
["Runa Fiammante"] = {
64851,
64852,
64989,
64990,
},
["Evocazione: Aura dell'Assassino"] = {
64853,
},
["Item - Hunter T8 2P Bonus"] = {
64854,
},
["Item - Hunter T8 4P Bonus"] = {
64860,
},
["Colpi di Precisione"] = {
64861,
},
["Evocazione: Assassino"] = {
64862,
196329,
196407,
231604,
231620,
233221,
233235,
233236,
238646,
348745,
349921,
350062,
350064,
},
["Esplosione Runica"] = {
64864,
64945,
204351,
469131,
},
["Incisione della Runa Fiammante"] = {
64865,
64946,
},
["Flaming Rune Stalker Periodic Trigger"] = {
64866,
64947,
},
["Item - Mage T8 2P Bonus"] = {
64867,
},
["Pratica"] = {
64868,
372353,
408413,
},
["Item - Mage T8 4P Bonus"] = {
64869,
},
["Pugno Fermo"] = {
64877,
},
["Item - Paladin T8 Retribution 2P Bonus"] = {
64878,
},
["Item - Paladin T8 Retribution 4P Bonus"] = {
64879,
},
["[DND] Squire Shut Off"] = {
64880,
},
["Item - Paladin T8 Protection 2P Bonus"] = {
64881,
},
["Item - Paladin T8 Protection 4P Bonus"] = {
64882,
},
["[DND] Bested Any Fireworks"] = {
64885,
},
["[DND] Squire Cry"] = {
64886,
},
["[DND] Squire Laugh"] = {
64887,
},
["Item - Paladin T8 Holy 2P Bonus"] = {
64890,
},
["Guarigione Sacra"] = {
64891,
196779,
196781,
391154,
391156,
},
["[DND] Bested Argent Crusade"] = {
64892,
},
["[DND] Bested Trigger Argent Crusade"] = {
64893,
},
["Pianto del Bambino Orco"] = {
64894,
},
["Item - Paladin T8 Holy 4P Bonus"] = {
64895,
},
["[DND] Player Lost  - Trigger"] = {
64896,
},
["Fusione del Metallo"] = {
64897,
64968,
223068,
},
["Uccisione Istantanea Aracnopode"] = {
64898,
64900,
},
["Simbolo di Speranza"] = {
64901,
265144,
},
["Fusione del Fulmine"] = {
64903,
64970,
},
["Item - Priest T8 Shadow 2P Bonus"] = {
64906,
},
["Mente Contorta"] = {
64907,
},
["Item - Priest T8 Shadow 4P Bonus"] = {
64908,
},
["Item - Priest T8 Healer 2P Bonus"] = {
64910,
},
["Potenza Disciplinata"] = {
64911,
},
["Item - Priest T8 Healer 4P Bonus"] = {
64912,
},
["Item - Rogue T8 2P Bonus"] = {
64914,
},
["Item - Rogue T8 4P Bonus"] = {
64915,
},
["Item - Shaman T8 Enhancement 2P Bonus"] = {
64916,
},
["Item - Shaman T8 Enhancement 4P Bonus"] = {
64917,
},
["Item - Shaman T8 Restoration 2P Bonus"] = {
64921,
},
["Item - Shaman T8 Restoration 4P Bonus"] = {
64922,
},
["Evocazione: Bomba Murloc Posseduto"] = {
64923,
},
["Forcecast Summon Murloc Bomb"] = {
64924,
},
["Item - Shaman T8 Elemental 2P Bonus"] = {
64925,
},
["Dragone del Gelo del Gladiatore Letale"] = {
64927,
},
["Item - Shaman T8 Elemental 4P Bonus"] = {
64928,
},
["Item - Warlock T8 2P Bonus"] = {
64931,
},
["Item - Warlock T8 4P Bonus"] = {
64932,
},
["Item - Warrior T8 Protection 2P Bonus"] = {
64933,
},
["Item - Warrior T8 Protection 4P Bonus"] = {
64934,
64936,
},
["Item - Warrior T8 Melee 2P Bonus"] = {
64938,
},
["Item - Warrior T8 Melee 4P Bonus"] = {
64939,
},
["Cosmetic - Lightning Cloud Low"] = {
64965,
},
["Torretta di Ghiaccio"] = {
64966,
},
["Campo Fulminante"] = {
64972,
132724,
132731,
136717,
136718,
137376,
137990,
138003,
309747,
378459,
378460,
},
["Cavallo Scheletrico Nero"] = {
64977,
},
["Evocazione: Tentacolo Dominato Casuale"] = {
64981,
282131,
},
["Evocazione: Tentacolo Frantumatore Dominato"] = {
64982,
},
["Evocazione: Tentacolo Costrittore Dominato"] = {
64983,
},
["Evocazione: Tentacolo Corruttore Dominato"] = {
64984,
},
["A Cavallo del Fulmine"] = {
64986,
204357,
263821,
289874,
390397,
427337,
1257319,
},
["Evocazione: Azeroth"] = {
64994,
97460,
},
["Berserk VO Trigger"] = {
64995,
},
["Reorigination"] = {
64996,
},
["Arrival"] = {
64997,
},
["Ispirazione Meteorica"] = {
64999,
65000,
},
["Treccia di Capelli d'Orco"] = {
65001,
},
["Ricordo di Sif"] = {
65002,
},
["Ricordi d'Amore"] = {
65003,
},
["Alacrità degli Elementi"] = {
65004,
65005,
},
["Occhio della Madre della Stirpe"] = {
65006,
65007,
},
["Risucchio Energetico"] = {
65008,
117707,
181500,
181502,
181503,
212103,
292461,
292462,
1219204,
1219217,
},
["Cavalca Thessera"] = {
65009,
65423,
},
["Ribasso Magico"] = {
65010,
91171,
},
["Pietra della Fornace"] = {
65011,
},
["Sigillo Reale di Re Llane"] = {
65012,
},
["Infusione di Pirite"] = {
65013,
65014,
},
["Credito Deforestazione"] = {
65015,
},
["Impresa Alito di Fuoco"] = {
65016,
},
["Generic Quest Invisibility \"4,\" Quest"] = {
65017,
},
["Generic Quest Invisibility Detection 0 (DND)"] = {
65018,
},
["Pietra Runica di Mjolnir"] = {
65019,
65020,
},
["New Auberdine: See Quest Invis 4"] = {
65021,
},
["[DND] Master Ends Duel"] = {
65022,
},
["Concentrazione dello Sciame Miagolante"] = {
65029,
},
["Aura Bombabot XE-321"] = {
65032,
},
["Squartamento della Costrizione"] = {
65033,
},
["Veleno Acido"] = {
65035,
},
["[DND] Create Tournament Brew"] = {
65036,
},
["[DND] Toss Tournament Brew"] = {
65039,
},
["Fuoco Non Tanto Amico"] = {
65040,
},
["[DND] Tournament Brew Aura"] = {
65041,
},
["Teletrasporto: Prigione di Yogg-Saron"] = {
65042,
},
["Avvizzino"] = {
65046,
},
["Lighthouse Credit"] = {
65054,
},
["Magni Statue Credit"] = {
65055,
},
["Malfurion Visit Credit"] = {
65056,
},
["Ratchet Docks Credit"] = {
65057,
},
["Cairne Pyre Credit"] = {
65058,
},
["Sylvanas Visit Credit"] = {
65059,
},
["Dardo Crepuscolare"] = {
65060,
78129,
84883,
103776,
103777,
186975,
343118,
343120,
343121,
},
["Teletrasporto: Tram di Ulduar"] = {
65061,
},
["Sbarramento di Smeraldo"] = {
65063,
},
["Matrice di Difesa"] = {
65070,
154916,
245259,
252242,
263868,
346579,
348080,
348081,
350419,
350827,
354682,
354686,
368021,
412737,
412738,
448230,
},
["Incatenati alle Stalle"] = {
65072,
},
["Compattatore di Rifiuti"] = {
65073,
65106,
466336,
466337,
467109,
467132,
467135,
},
["Torre delle Fiamme"] = {
65075,
},
["Torre delle Tempeste"] = {
65076,
},
["Torre del Gelo"] = {
65077,
65079,
},
["Compattato"] = {
65078,
65105,
},
["Pezzo di Metallo Tagliente"] = {
65080,
65104,
},
["Spezzare le Catene"] = {
65086,
266160,
266300,
272393,
272396,
272398,
272399,
},
["Salvage Saws Visual"] = {
65087,
},
["Lama Rotante Scartobot"] = {
65088,
},
["Sawblades Sound Periodic Effect"] = {
65093,
},
["Sawblades Sound Periodic"] = {
65094,
},
["Respinta dell'Ascensore"] = {
65096,
65100,
},
["Thunder Peak: Invisibility - Alliance"] = {
65097,
},
["Thunder Peak: See Invisibility - Alliance"] = {
65098,
},
["Schiera Lame da Recupero"] = {
65099,
},
["Kill All Constructs"] = {
65109,
},
["Construct Hittin' Ya"] = {
65110,
65111,
},
["Incantesimo Cono"] = {
65112,
},
["Dono della Terra"] = {
65115,
65132,
162894,
162895,
},
["Attenzione: Chiusura della Volta di Archavon"] = {
65124,
},
["Darkshore Wisp Sparkle"] = {
65127,
},
["Dead Target Missile Bug"] = {
65131,
},
["Evocazione: Incursore Lanciarotta"] = {
65136,
},
["Malygos Periodic Aura"] = {
65137,
},
["Evocazione: Keristrasza"] = {
65138,
},
["Cavalca Keristrasza"] = {
65140,
},
["Generic Phase Shift 1"] = {
65141,
},
["Shatterspear Pass: See Quest Invis 1"] = {
65144,
},
["Shatterspear Pass: See Quest Invis 2"] = {
65145,
},
["Creazione Seme della Terra"] = {
65154,
},
["Trasformazione Fase 2"] = {
65157,
},
["Strengthened Iron Roots Summon Effect"] = {
65158,
},
["Strengthened Iron Roots Summon Trigger"] = {
65159,
},
["Iron Roots Summon Effect"] = {
65160,
},
["Iron Roots Summon Trigger"] = {
65161,
},
["Player Ride Keristrasza"] = {
65162,
},
["Portale del Crepuscolo"] = {
65164,
95012,
95013,
95014,
95209,
95210,
98094,
98109,
},
["[DND] Combatant Stun Aura"] = {
65165,
},
["Put Out The Fire: Summon Freezing Surger"] = {
65171,
},
["Thunder Peak: Invisibility - Horde"] = {
65175,
},
["Thunder Peak: See Invisibility - Horde"] = {
65176,
},
["[DND] Trigger End Combat"] = {
65177,
},
["Elementale Dirompente Ghiacciato"] = {
65178,
},
["Shatterspear Pass: Quest Invisibility 1"] = {
65180,
},
["Phase Shift 1: Shatterspear Pass"] = {
65181,
},
["Evocazione: Cucciolo di Malapelle"] = {
65183,
},
["Red Dragon Fireball Periodic"] = {
65185,
},
["Vortex: Summon Whirling Vortex"] = {
65186,
},
["Vortice Turbinante"] = {
65187,
},
["Protezione di Rivafosca"] = {
65188,
},
["[DND] Defend Aura (09 seconds)"] = {
65190,
},
["Consumato"] = {
65191,
85261,
100932,
146179,
245024,
250464,
352628,
389068,
392362,
406991,
445794,
445795,
453865,
453938,
453939,
453940,
459285,
459286,
459419,
459428,
1263995,
1263997,
1271301,
1299588,
},
["Protetto dalla Consunzione"] = {
65193,
},
["Defend the Tree!: Character Script Cast From Gossip"] = {
65194,
},
["Creazione Olio Sferzanebbia"] = {
65196,
},
["Nutrimento Cucciolo di Malapelle"] = {
65200,
65258,
65265,
},
["Ghostly Cosmetic"] = {
65202,
188272,
287328,
288296,
290508,
290565,
291175,
291176,
291177,
317493,
326088,
332899,
414412,
429079,
474318,
1295163,
},
["Lancio Olio"] = {
65203,
125413,
125415,
},
["Bestia Scatenata"] = {
65204,
},
["Matrice di Destabilizzazione"] = {
65206,
65210,
},
["Distruzione del Manufatto"] = {
65207,
},
["Sfiorimento Periodico"] = {
65212,
},
["Aura di Lancia Olio"] = {
65213,
},
["Immolazione Signorile"] = {
65214,
},
["Pirocombustione Infernale"] = {
65215,
},
["Vendetta del Vortice"] = {
65216,
},
["Evocazione: Raggio del Faro"] = {
65217,
},
["Rimuovi Fuochi"] = {
65224,
65229,
65354,
},
["Fulmine dal Cielo"] = {
65231,
},
["Ritorno al Vortice"] = {
65233,
},
["Vortex: Whirling Vortex Ride Up & Down Aura"] = {
65234,
},
["Teletrasporto in Salvo"] = {
65235,
220882,
303045,
303046,
303049,
303050,
339535,
450411,
1287043,
1287044,
},
["Charges Remaining: Summon Satchel Charge A"] = {
65236,
},
["Vortex: Lord Magmathar Kill Credit"] = {
65237,
},
["Davvero Ben Nutrito"] = {
65247,
},
["Mari Agitati"] = {
65249,
257073,
257079,
257084,
257265,
},
["Tunnel Spaziotemporale"] = {
65250,
67833,
163830,
},
["Worm Hole Trigger"] = {
65251,
},
["Mistura della Rabbia Infinita"] = {
65252,
},
["Mistura del Dragone del Gelo"] = {
65253,
},
["Mistura di Mojo Puro"] = {
65254,
},
["Mistura del Sangue di Pietra"] = {
65255,
},
["Apparizione di Yoth'al"] = {
65259,
},
["Minaccia Yoth'al"] = {
65261,
},
["Adeguamento Equipaggiamento"] = {
65266,
65635,
65636,
66666,
66667,
66668,
87852,
91401,
},
["Costruzione"] = {
65273,
65275,
188126,
188127,
188128,
188129,
188130,
188131,
188132,
188133,
188134,
188135,
188136,
188137,
188138,
188139,
188140,
188141,
188142,
188143,
188145,
188146,
189327,
189328,
189329,
189330,
189331,
189332,
189333,
189334,
189335,
189336,
189337,
189338,
189339,
189340,
189341,
189342,
189343,
189344,
189345,
189346,
189347,
189348,
189349,
189350,
189351,
189352,
189353,
189354,
189355,
189356,
189365,
189366,
189367,
189368,
189369,
189370,
189371,
189372,
189373,
189374,
189376,
189377,
189378,
189379,
189380,
189381,
189382,
189383,
189384,
189385,
189388,
189390,
189391,
189392,
189393,
189394,
189395,
189396,
189397,
189398,
189399,
189400,
189401,
189402,
189403,
189404,
189405,
189406,
189407,
189408,
189409,
189410,
189411,
189412,
189413,
189414,
189415,
189416,
189417,
189418,
190713,
191189,
191190,
191191,
191942,
191981,
387946,
387959,
387961,
388000,
388001,
388002,
1271420,
1272118,
1272129,
1272131,
1272135,
1285756,
1293012,
},
["Nuvola di Costruzione"] = {
65274,
},
["Ustione"] = {
65280,
146006,
194365,
196232,
214906,
244091,
245097,
411118,
424595,
1214695,
1220867,
},
["Ricerca del Manufatto"] = {
65300,
},
["Venomhide Raptor Daily Counter"] = {
65302,
},
["Equipaggia Lanciafiamme"] = {
65303,
},
["Ritorno Ricerca Manufatto"] = {
65305,
},
["Evocazione: Pila del Tesoro Sepolto"] = {
65306,
},
["Titan's Terminal Quest Complete"] = {
65310,
},
["Supermassive Fail"] = {
65311,
},
["Black Hole Credit"] = {
65312,
},
["Cosmetic - Polymorph Impact Visual"] = {
65313,
},
["In the Hands of the Perverse: See Invisibility Quest 2"] = {
65314,
},
["In the Hands of the Perverse: See Invisibility Quest 1"] = {
65315,
},
["In the Hands of the Perverse: Quest Invisibility 1"] = {
65316,
},
["In the Hands of the Perverse: Quest Invisibility 2"] = {
65317,
},
["In the Hands of the Perverse: See Invisibility Switch 1"] = {
65318,
},
["In the Hands of the Perverse: See Invisibility Switch 2"] = {
65319,
},
["Taxi - Zoramgar to Hellscream's Watch"] = {
65320,
},
["Zoram'gar verso Presidio di Malogrido"] = {
65321,
},
["Utilizzo Veicolo Braccia di Kologarn"] = {
65343,
},
["Consumato dal Manufatto"] = {
65344,
},
["Mina di Prossimità"] = {
65345,
65346,
156379,
167311,
},
["Unbound Fire Elemental Visual"] = {
65348,
},
["Chiama Orfano degli Oracoli"] = {
65352,
},
["Chiama Orfano dei Volvar"] = {
65353,
},
["Nebbia Divoratrice"] = {
65356,
},
["Gatto Calico"] = {
65358,
},
["Fischietto dell'Orfano degli Oracoli"] = {
65359,
},
["Fischietto dell'Orfano dei Volvar"] = {
65360,
},
["Evocazione: Totem del Sollievo Energizzato"] = {
65361,
},
["Conchiglia Occupata"] = {
65364,
},
["Elementale Residuo del Fuoco"] = {
65366,
65367,
65368,
},
["Elementale Furioso del Fuoco"] = {
65369,
},
["Face Nearest Player"] = {
65371,
},
["Evocazione: Ippogrifo Posseduto del Bosco dell'Antico"] = {
65372,
},
["Proteggi la Fauna Selvatica"] = {
65373,
},
["Matron Aria Credit"] = {
65374,
},
["Grizzlemaw Credit"] = {
65378,
65379,
},
["Cucciolo Curioso di Oracolo"] = {
65381,
},
["Cucciolo Curioso di Volvar"] = {
65382,
},
["Mount Hippogryph Cue"] = {
65383,
},
["Cavalca Ippogrifo del Bosco"] = {
65384,
},
["Decollo dell'Ippogrifo"] = {
65385,
},
["Onore ai Morti"] = {
65386,
65495,
},
["Bronze Dragonsrhine Credit"] = {
65391,
},
["Bronze Dragonshrine Credit"] = {
65392,
},
["Fiori dei Morti"] = {
65393,
},
["Ping Primo Passeggero"] = {
65394,
187543,
},
["Ombra di Shadumbra"] = {
65396,
},
["Eye of the Vortex - Detect Quest Invisibility 1"] = {
65397,
},
["Eye of the Vortex - Detect Quest Invisibility 2"] = {
65398,
},
["Eye of the Vortex - Detect Quest Invisibility 3"] = {
65399,
},
["Coma Culinario"] = {
65400,
},
["Force Player to Summon Mount"] = {
65401,
},
["Torna al Rifugio di Legnovivo!"] = {
65404,
},
["Defend the Tree!: Shade of Shadumbra's Involuntary Exit Teleport"] = {
65405,
},
["Dono della Dea"] = {
65408,
},
["Nell'Incubo"] = {
65409,
},
["Defend the Tree!: Shade of Shadumbra's Low Health Boss Emote"] = {
65413,
},
["Esplosione del Demolitore Cantaguerra"] = {
65417,
},
["Force Cast Ride Thessera (Cave)"] = {
65424,
},
["Eye of the Vortex - Detect Quest Invisibility 4"] = {
65425,
},
["A Caccia"] = {
65426,
162497,
323639,
323802,
323996,
333762,
333883,
337431,
338069,
345335,
345396,
345422,
345423,
346230,
346853,
348302,
353711,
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
1241102,
1241120,
1241123,
1241124,
1241147,
1241154,
1241311,
1241319,
1245835,
1246167,
1246168,
1246169,
1247734,
1252509,
1252535,
1256780,
1262568,
1271711,
1292592,
1292597,
1292609,
1301674,
1305801,
1305802,
1305805,
1305808,
},
["Evocazione: Gran Oracolo Soo-Roo"] = {
65428,
},
["Esplosione del Manufatto"] = {
65429,
},
["Evocazione: Anziano Kekek"] = {
65430,
},
["Dan's Change Vehicle"] = {
65431,
},
["Tentacolo Sotterraneo: Base Effect"] = {
65432,
},
["Lancio Esplosivo di Strimpello"] = {
65433,
65550,
},
["Submerge & Despawn"] = {
65434,
},
["Ricostruzione del Manufatto"] = {
65435,
},
["Elekk Rosa Piccolo"] = {
65436,
65437,
},
["Esplosione del Carro Danneggiato"] = {
65438,
},
["Dragone del Gelo del Gladiatore Furioso"] = {
65439,
},
["Explode Wagon:Beam"] = {
65440,
},
["Remove See Invis"] = {
65445,
99671,
},
["Tentacolo Sotterraneo: Constrict Cover"] = {
65447,
},
["Tentacolo Sotterraneo: Constrict Ride Vehicle"] = {
65448,
},
["Master's Glaive Intelligence Credit"] = {
65449,
65463,
},
["Costrizione"] = {
65450,
71816,
77311,
78340,
139642,
139643,
139886,
151800,
324359,
324364,
362397,
367198,
368732,
395466,
395482,
1292452,
},
["Utilizzo Telecomando del Minizeppelin"] = {
65451,
},
["Abbraccio del Vento"] = {
65453,
},
["Pane dei Morti"] = {
65454,
},
["Explode Demon Trigger"] = {
65456,
},
["Rimpicciolimento Esplosione Demone"] = {
65457,
},
["Defend the Tree!: Shade of Shadumbra's Boss Emote Controller"] = {
65458,
},
["Candela Spirituale"] = {
65459,
65460,
},
["Veicolo Scoppianaar"] = {
65461,
},
["Conto alla Rovescia Rimpicciolimento Esplosione Demone"] = {
65462,
},
["Defend the Tree!: Shade of Shadumbra's Involuntary Exit Teleport Controller"] = {
65464,
},
["Defend the Tree!: Quest Completion - Exit Shade of Shadumbra"] = {
65465,
},
["Cavalca Kodo da Soma"] = {
65466,
},
["Explode Demon Trigger Countdown"] = {
65467,
},
["Cavalca Viverna dei Venti"] = {
65469,
69329,
},
["Force Master Ride Wind Rider"] = {
65470,
},
["Ritorno alla Base!"] = {
65481,
167193,
169295,
},
["Drop From Phase"] = {
65484,
},
["Mount Caravan Kodo Cue (Part 01)"] = {
65485,
},
["Evocazione: Kodo Parte 1"] = {
65486,
},
["Lancio Esplosivo"] = {
65489,
117631,
},
["Armato e Pericoloso"] = {
65491,
},
["Chiama un Kodo da Soma"] = {
65494,
},
["Evocazione: Incursore Chiomaguzza Arrabbiato"] = {
65496,
},
["Missione Individua Invisibilità 3"] = {
65497,
},
["See Invis Quest Aura"] = {
65498,
},
["Invisibilità Missione 3"] = {
65499,
},
["Evocazione: Compagno di Giochi Pinnafredda"] = {
65500,
},
["Evocazione: Compagno di Giochi di Nevealta"] = {
65501,
},
["Playmates Credit"] = {
65502,
65503,
},
["Constellation Phase Trigger"] = {
65508,
},
["Effetto Fase Costellazione"] = {
65509,
},
["Gossip NPC Appearance - Brewfest"] = {
65511,
},
["Ping Orfano degli Oracoli"] = {
65512,
},
["Ping Orfano dei Volvar"] = {
65513,
},
["Purifica Lacrima di Elune"] = {
65514,
},
["Krolg's Hut: Area Applied Force Reaction"] = {
65515,
},
["Evocazione: Cacciatrice Sentinella"] = {
65517,
},
["Cosmetic - Moonfire Visual (Impact Only - Large)"] = {
65518,
},
["A Trip to the Moonwell: Cleanse Elune's Tear 02"] = {
65519,
},
["Aspetto PNG Parlante - Grande Inverno"] = {
65522,
},
["Aspetto PNG Parlante - Standard"] = {
65523,
},
["Aspetto PNG Parlante - Celebrazione della Luna"] = {
65524,
},
["Aspetto PNG Parlante - Veglia delle Ombre"] = {
65525,
},
["Aspetto PNG Parlante - Mezza Estate"] = {
65526,
},
["Aspetto PNG Parlante - Spirito della Competizione"] = {
65527,
},
["Aspetto PNG Parlante - Giorno dei Pirati"] = {
65528,
},
["Aspetto PNG Parlante - Giorno dei Morti"] = {
65529,
},
["Sentinel Kill Credit"] = {
65530,
},
["Alexstrasza Credit"] = {
65531,
65532,
},
["Fare il Morto"] = {
65535,
},
["Thrower Kill Credit"] = {
65537,
},
["Evocazione: Lanciatore"] = {
65538,
},
["Ping Lanciatore"] = {
65539,
},
["Ban'ethil Barrow Den: See Quest Invis 1"] = {
65548,
},
["Ban'ethil Barrow Den: See Quest Invis 2"] = {
65549,
},
["Impatto di Scoppianaar"] = {
65551,
},
["CSA Dummy Effect Self 2"] = {
65552,
},
["CSA Dummy Effect Self 3"] = {
65553,
},
["CSA Dummy Effect Self 4"] = {
65554,
},
["CSA Dummy Effect Self 5"] = {
65555,
},
["Dismount Caravan Kodo Cue (Part 01)"] = {
65557,
},
["Guiding Mist Visual"] = {
65558,
},
["Evocazione: Nebbia Guida"] = {
65560,
},
["AICast Summon Guiding Mist"] = {
65562,
},
["CSA Dummy Effect Self 6"] = {
65563,
},
["Great One Credit"] = {
65564,
},
["Hemet Credit"] = {
65565,
},
["Summon Blastraaar Bunny"] = {
65568,
},
["Tentacolo Sotterraneo: Constrict Cover vs. PNG"] = {
65569,
},
["Offerta di Cristallo"] = {
65571,
},
["Gossip NPC - Sanctuary Check"] = {
65572,
},
["Colpito nell'Occhio!"] = {
65578,
},
["Fai Atterrare Thessera"] = {
65579,
},
["Rete di Grol'dom"] = {
65580,
},
["Intrappolato nella Rete"] = {
65581,
},
["Possesso Carabina ad Aria Compressa"] = {
65582,
},
["Remove Phase"] = {
65583,
},
["Crescita della Natura"] = {
65584,
},
["[DND] Pellet Point Visual"] = {
65592,
},
["[DND] Pellet Points Visual Max"] = {
65593,
},
["Annulla Presa Rocciosa"] = {
65594,
},
["Evocazione: Chiomaguzza Legato"] = {
65595,
},
["Fune per Chiomaguzza Legato"] = {
65596,
},
["Bomba Luminosa"] = {
65598,
425576,
425592,
425602,
425607,
425652,
433135,
},
["Prendi un Chiomaguzza Legato"] = {
65599,
},
["Chiomaguzza a Strascico"] = {
65601,
},
["Vendetta di Elune"] = {
65602,
241238,
},
["Consegna Chiomaguzza Legato"] = {
65603,
},
["Evocazione: Alleato della Natura"] = {
65604,
},
["Seme Esplosivo"] = {
65605,
65624,
},
["Cura Lunare"] = {
65606,
},
["Occhiali Fantabirra"] = {
65607,
},
["Razormane Dragging Aura"] = {
65608,
},
["w"] = {
65609,
},
["Razormane Dragging Trigger"] = {
65610,
},
["Lancio Pupazzo"] = {
65611,
65613,
65614,
},
["Cuore Corrotto"] = {
65615,
300435,
396046,
425461,
},
["Tieni Pupazzo"] = {
65616,
},
["Hold Ragdoll State"] = {
65617,
},
["Chiedimi"] = {
65618,
},
["Calciami"] = {
65619,
},
["Fammi il Solletico"] = {
65621,
},
["Verga di Dartol"] = {
65622,
65752,
},
["Inchinati"] = {
65623,
},
["Santo"] = {
65628,
},
["Spregevole"] = {
65629,
},
["Visuale di Stato Pioggia di Stelle"] = {
65630,
74265,
},
["Soleggiato"] = {
65631,
},
["Visuale di Eclissi"] = {
65632,
},
["Visuale di Lancio Arcano"] = {
65633,
},
["Charm Break Hardcoded"] = {
65634,
},
["Elekk Rosso Grande"] = {
65637,
},
["Fiera della Luna Rapida"] = {
65638,
},
["Zampalesta Rosso Rapido"] = {
65639,
},
["Destriero Grigio Rapido"] = {
65640,
},
["Kodo Dorato Grande"] = {
65641,
},
["Turbostruzzo"] = {
65642,
},
["Montone Violaceo Rapido"] = {
65643,
},
["Raptor Viola Rapido"] = {
65644,
},
["Cavallo da Guerra Scheletrico Bianco"] = {
65645,
},
["Lupo Bordeaux Rapido"] = {
65646,
},
["Bomba Puzzolente del Burlone"] = {
65649,
},
["Tiro della Sentinella di Astranaar"] = {
65650,
},
["Attivatore della Bomba Puzzolente"] = {
65652,
},
["Missile della Bomba Puzzolente"] = {
65653,
},
["Evocazione: Doomchucker"] = {
65655,
},
["Evocazione: Ombra del Kaldorei"] = {
65656,
65668,
65672,
65674,
65676,
},
["Forcecast Summon Shade of the Kaldorei"] = {
65657,
65678,
65679,
65680,
65681,
},
["Nessun vessillo"] = {
65659,
},
["Evocazione: Kodo Parte 2"] = {
65662,
},
["Call a Pack Kodo 2"] = {
65663,
},
["Venomhide Raptor 1,25"] = {
65664,
},
["Venomhide Raptor 1,50"] = {
65665,
},
["Venomhide Raptor 1,75"] = {
65666,
},
["Mount Caravan Kodo Cue (Part 02)"] = {
65669,
},
["Carburante da Guerra Blu"] = {
65673,
},
["Piena"] = {
65675,
65677,
},
["Robot da Guerra"] = {
65682,
},
["Carburante da Guerra Rosso"] = {
65683,
},
["Essenza Nera"] = {
65684,
},
["[DND] Warbot Lightning"] = {
65685,
65718,
},
["Essenza Bianca"] = {
65686,
},
["[DND] Warbot - Periodic Aura -  Lightning - Red"] = {
65687,
},
["Interruzione di Flooz"] = {
65688,
},
["[DND] Warbot - Periodic Aura - Lightning Blue"] = {
65689,
},
["[DND] Warbot - Periodic Trigger - Blue"] = {
65690,
},
["[DND] Warbot - Periodic Aura - Blue"] = {
65691,
},
["Evocazione: Buttafuori delle Lame Ardenti"] = {
65692,
96513,
96786,
},
["[DND] Warbot - Trigger - Move To Battle-Bot"] = {
65693,
},
["[DND] Warbot Melee"] = {
65694,
},
["Dismount Caravan Kodo Cue (Part 02)"] = {
65695,
},
["Summon Chase Target"] = {
65696,
65701,
96783,
96784,
96938,
96939,
},
["The Skunkworks/Silverwind Refuge: See Invisibility - Alliance"] = {
65697,
},
["[DND] Warbot - Periodic Aura - Red"] = {
65698,
},
["[DND] Warbot - Periodic Trigger - Red"] = {
65699,
},
["Flooz Test"] = {
65700,
},
["Summon Chase Targets Cue"] = {
65702,
96782,
},
["[DND] Warbot Suicide"] = {
65703,
},
["Colpo in Faccia"] = {
65704,
96792,
131090,
},
["Impatto di Flooz"] = {
65706,
},
["[DND] Warbot Damage Self"] = {
65707,
},
["Attack Cue"] = {
65708,
70865,
96785,
115559,
},
["Bolyun's Camp: Invisibility 01"] = {
65709,
},
["Bolyun's Camp: Invisibility 02"] = {
65710,
},
["Aura di Essenza Bianca"] = {
65712,
},
["Hit Raider in the Face"] = {
65713,
},
["Bolyun's Camp: See Invisibility 01"] = {
65714,
},
["Bolyun's Camp: See Invisibility 02"] = {
65715,
},
["In a Bind: See Invisibility Switch 1"] = {
65716,
},
["In a Bind: See Invisibility Switch 2"] = {
65717,
},
["Nero Potenziato"] = {
65724,
},
["Esplosione DND"] = {
65725,
74461,
74463,
},
["Ashenvale Assassin Invis"] = {
65726,
},
["The Shrine of Aessina: Quest Phase Shift I"] = {
65727,
},
["Effetto del Portale: Penisola del Fuoco Infernale, Alleanza"] = {
65728,
},
["Effetto del Portale: Penisola del Fuoco Infernale, Orda"] = {
65729,
},
["The Last Stand: Quest Complete"] = {
65731,
},
["The Shrine of Aessina: See Invisibility 01"] = {
65732,
},
["The Last Stand: Invisibility 01"] = {
65733,
},
["Cosmetic - Blacksmith Smoke (Chest)"] = {
65734,
},
["Circospezione dell'Assassino"] = {
65736,
},
["Jinx's Goggles Dummy Aura"] = {
65738,
},
["Raggio Individua-Elfi di Malocchio"] = {
65739,
},
["Wellspring Hovel: See Quest Invis 1"] = {
65742,
},
["Mazzo superiore - Gallina Cavalcabile"] = {
65744,
},
["Sentiero di Cenarius"] = {
65745,
174063,
211370,
},
["Bianco Potenziato"] = {
65748,
},
["Evocazione: Occhi di Tonga"] = {
65751,
},
["Occhi di Tonga"] = {
65753,
},
["[DND] Warbot Attack Aura"] = {
65755,
},
["True Power of the Rod: See Invisibility 3 - Alliance"] = {
65756,
},
["True Power of the Rod: Character Force Cast From Gossip"] = {
65757,
},
["True Power of the Rod: Quest Invisibility 3"] = {
65758,
},
["Inizia Sei la Bomba!"] = {
65759,
},
["Evocazione: Segatronchi Ricondizionato"] = {
65760,
},
["Artigli Super Affilati"] = {
65762,
},
["Evocazione: Spirito di Tonga"] = {
65763,
},
["Force Master Ride Shredder"] = {
65764,
},
["Eruzione Bianca"] = {
65766,
65767,
1251616,
1251621,
},
["Eruzione Nera"] = {
65768,
1289225,
1289226,
1289231,
1289244,
1289254,
},
["Summon Ashenvale Guardian 00"] = {
65770,
},
["Thunderhead Summit Quest Start"] = {
65771,
},
["Thunderhead Summit Quest Credit"] = {
65773,
},
["Scarabeo dello Sciame"] = {
65774,
},
["Mandibole Acide"] = {
65775,
},
["Esplosione della Bomba"] = {
65779,
69370,
166680,
},
["Gomma da Masticare Rosa"] = {
65780,
},
["Pink Gumball Effect"] = {
65781,
},
["Creazione Gomma da Masticare Rosa"] = {
65782,
},
["Pignatta Ogre"] = {
65783,
},
["In Viaggio"] = {
65784,
413832,
418261,
418264,
424382,
1250026,
},
["Generic Eject All Passengers"] = {
65785,
},
["Lancio Lama Rotante"] = {
65786,
67212,
143265,
143266,
143291,
143329,
144028,
164071,
164583,
171970,
1218412,
1218413,
},
["Mucchio di Caramelle"] = {
65788,
1262890,
},
["Sfera Bianca (Passivo)"] = {
65794,
66312,
},
["Bianco Scatenato"] = {
65795,
},
["Sfera Nera (Passivo)"] = {
65796,
66314,
},
["Stordimento del Segatronchi"] = {
65803,
},
["Evocazione: Arcieri di Valtetra 00"] = {
65805,
},
["Tiro dell'Arciere di Valtetra"] = {
65806,
},
["Nero Scatenato"] = {
65808,
},
["Essenza Bianca - Effetto 2"] = {
65811,
},
["Effetto Pioggia di Stelle"] = {
65822,
},
["Evocazione: Arcieri di Valtetra 01"] = {
65823,
},
["Evocazione: Arcieri di Valtetra 02"] = {
65824,
},
["Airport Banner Neutral Click"] = {
65825,
},
["Docks Banner Neutral Click"] = {
65826,
},
["Essenza Nera - Effetto 2"] = {
65827,
},
["Impeto di Velocità"] = {
65828,
},
["Summon Ashenvale Guardian 01"] = {
65829,
},
["Summon Ashenvale Archers 03"] = {
65830,
},
["Bomb Condition: Excellent"] = {
65831,
65898,
},
["Bomb Condition: 80%"] = {
65832,
},
["Bomb Condition: 60%"] = {
65833,
},
["Bomb Condition: 40%"] = {
65834,
},
["Bomb Condition: Critical"] = {
65835,
},
["Incantesimo di Uscita del Segatronchi Ricondizionato"] = {
65836,
},
["Sferzata del Viticcio"] = {
65837,
231454,
362934,
},
["Master Dummy 80%"] = {
65838,
},
["Master Dummy 60%"] = {
65839,
},
["Master Dummy 40%"] = {
65840,
},
["Master Dummy 20%"] = {
65841,
},
["Spore Disgustose"] = {
65842,
},
["Evocazione: Arcieri di Valtetra 04"] = {
65844,
},
["Evocazione: Arcieri di Valtetra 05"] = {
65845,
},
["Evocazione: Guardiano di Valtetra 02"] = {
65846,
},
["Evocazione: Guardiano di Valtetra 03"] = {
65847,
},
["Evocazione: Guardiano di Valtetra 04"] = {
65848,
},
["Utilizzo Coltura Fungina"] = {
65849,
},
["Evocazione: Arcieri di Valtetra 06"] = {
65850,
},
["Evocazione: Arcieri di Valtetra 07"] = {
65851,
},
["Evocazione: Guardiano di Valtetra 05"] = {
65852,
},
["Evocazione: Guardiano di Valtetra 06"] = {
65853,
},
["Sciame d'Insetti"] = {
65855,
83017,
114506,
114512,
114515,
118073,
125010,
131272,
131273,
131274,
131275,
165154,
182907,
210507,
215169,
247076,
353652,
415462,
},
["Scudo Bianco"] = {
65858,
},
["Permagelo"] = {
65872,
65882,
66185,
66193,
68786,
70326,
86081,
86082,
207200,
341932,
341933,
372736,
372739,
421173,
461089,
},
["Autorespinta"] = {
65873,
105528,
117525,
287141,
348481,
},
["Scudo Nero"] = {
65874,
117697,
219646,
},
["Patto Gemello"] = {
65875,
65876,
},
["Potenza Gemella"] = {
65879,
65916,
},
["Trappola Gelida"] = {
65880,
72215,
72216,
80018,
128951,
162059,
162062,
162065,
162066,
162080,
165769,
245459,
},
["Bomba Curativa"] = {
65886,
69361,
69554,
88394,
88395,
},
["Ripara Bomba"] = {
65887,
},
["Evocazione: Arcieri di Valtetra 08"] = {
65888,
},
["Evocazione: Arcieri di Valtetra 09"] = {
65889,
},
["Evocazione: Arcieri di Valtetra 10"] = {
65890,
},
["Evocazione: Arcieri di Valtetra 11"] = {
65891,
},
["Evocazione: Arcieri di Valtetra 12"] = {
65892,
},
["Evocazione: Arcieri di Valtetra 13"] = {
65893,
},
["Evocazione: Guardiano di Valtetra 07"] = {
65894,
},
["Evocazione: Guardiano di Valtetra 08"] = {
65895,
},
["Evocazione: Guardiano di Valtetra 09"] = {
65896,
},
["Evocazione: Guardiano di Valtetra 10"] = {
65897,
},
["Master Dummy Healed"] = {
65899,
},
["Evocazione: Guardiano di Valtetra 11"] = {
65900,
},
["Evocazione: Guardiano di Valtetra 12"] = {
65901,
},
["Evocazione: Guardiano di Valtetra 13"] = {
65902,
},
["Evocazione: Guardiano di Valtetra 14"] = {
65903,
},
["Evocazione: Arcieri di Valtetra 14"] = {
65904,
},
["Evocazione: Arcieri di Valtetra 15"] = {
65905,
},
["Evocazione: Arcieri di Valtetra 16"] = {
65906,
},
["Evocazione: Guardiano di Valtetra 15"] = {
65907,
},
["Evocazione: Guardiano di Valtetra 16"] = {
65908,
},
["Evocazione: Guardiano di Valtetra 17"] = {
65909,
},
["Evocazione: Guardiano di Valtetra 18"] = {
65910,
},
["Attivazione Abilità Veicolo"] = {
65911,
},
["Chiaro di Luna"] = {
65912,
66164,
102479,
260478,
299283,
425004,
425006,
},
["Disattivazione Segatronchi"] = {
65914,
155553,
281974,
},
["Remove Player Aura"] = {
65915,
},
["Gallo Magico"] = {
65917,
66122,
66123,
66124,
},
["Spuntoni Inseguitori"] = {
65920,
65921,
65922,
65923,
66169,
66170,
66181,
67470,
},
["Assalto Implacabile"] = {
65925,
120672,
143261,
195336,
195338,
278662,
278670,
},
["Stordimento della Carica"] = {
65929,
},
["Face Nearest Player 2"] = {
65933,
},
["Creature - Emote - Belch"] = {
65937,
},
["Zoom 15"] = {
65942,
},
["Zoom 30"] = {
65944,
},
["Zoom 5"] = {
65945,
},
["Rapidità della Val'kyr"] = {
65949,
},
["Tocco Bianco"] = {
65950,
},
["Evocazione: Segugio del Sangue di Gilneas"] = {
65953,
},
["Esperienza"] = {
65964,
71188,
163079,
180419,
225517,
255249,
347495,
347496,
347497,
347498,
347499,
357445,
357447,
357448,
362986,
372463,
372464,
372466,
372924,
373417,
373418,
373419,
373420,
386816,
1270182,
},
["Mansuetudine + Paura"] = {
65965,
},
["Bamm Megabomb: Shooting - Cosmetic"] = {
65977,
},
["Arma della Lingua di Fuoco"] = {
65979,
78150,
78273,
160098,
160099,
318038,
319778,
334294,
420257,
420281,
1265363,
},
["Immersione Anub'arak"] = {
65981,
},
["Attrazione Mareale"] = {
65984,
286991,
},
["Permanent Feign Death (Root Silence Pacify)"] = {
65985,
},
["Arma del Maelstrom"] = {
65986,
65988,
78152,
78153,
159513,
187880,
187881,
187890,
295547,
295548,
344179,
412692,
420263,
420266,
467442,
1219440,
},
["Distruzione Samoflago"] = {
65996,
},
["VOLUNTARY Exit Spell"] = {
65999,
},
["Tocco Nero"] = {
66001,
159538,
159539,
159540,
159550,
194007,
418128,
},
["Teletrasportato Personalmente"] = {
66002,
},
["Imposizione della Protezione"] = {
66009,
87772,
150630,
151703,
},
["Fendente Ghiacciato"] = {
66012,
},
["Freddo Penetrante"] = {
66013,
372648,
378919,
},
["Assorbimento Corruzione"] = {
66015,
},
["Detonazione Mina del Segatronchi"] = {
66016,
},
["Morte Esplosiva"] = {
66022,
150218,
},
["Rete Segatronchi"] = {
66024,
},
["Aura Morte Esplosiva"] = {
66025,
},
["Brucia Rete"] = {
66026,
},
["Forcecast Vengeance of Elune"] = {
66027,
},
["Grugny"] = {
66030,
67370,
},
["Knockback Self 5"] = {
66033,
},
["Apertura Porta Sbarrata dell'Eremo"] = {
66039,
},
["Forcecast Summon Gilnean Bloodhound"] = {
66040,
},
["Vortice Bianco"] = {
66046,
66048,
},
["Cosmetic - Fire Breath"] = {
66049,
},
["Luppoli Nanici Freschi"] = {
66050,
},
["Luppoli dei Goblin Freschi"] = {
66051,
},
["Luppoli della Festa della Birra Freschi"] = {
66052,
},
["Vortice Nero"] = {
66058,
66059,
341363,
341461,
341523,
341524,
},
["Creature Special 2 Dummy Cooldown"] = {
66061,
},
["Aculeo Gemello"] = {
66069,
66075,
},
["Stretta della Natura"] = {
66071,
170856,
247563,
},
["Val'kyr Twins Hittin' Ya"] = {
66072,
66073,
},
["Effetto del Portale: Penisola del Fuoco Infernale - Fallito - Livello Troppo Basso"] = {
66074,
},
["Attivatore Evocazione: Proiettile"] = {
66077,
},
["Effetto di Evocazione: Proiettile Bianco"] = {
66078,
},
["Aura Guardiana Cacciatrice"] = {
66080,
},
["Effetto Guardiana Cacciatrice"] = {
66082,
},
["Frecce del Fulmine"] = {
66083,
66084,
66085,
66095,
},
["Ippogrifo del Patto d'Argento"] = {
66087,
},
["Dragofalco dei Predatori del Sole"] = {
66088,
},
["Destriero Quel'dorei"] = {
66090,
},
["Zampalesta dei Predatori del Sole"] = {
66091,
},
["Dragoserpe Scintillante"] = {
66096,
66101,
66102,
},
["Rocket Scouting: Summon Short Range Goblin Probe"] = {
66106,
},
["Effetto di Evocazione: Proiettile Nero"] = {
66107,
},
["Guida Sonda a Corto Raggio dei Goblin"] = {
66108,
},
["Rocket Scouting: Rocket Blast"] = {
66110,
},
["Imposizione della Libertà"] = {
66115,
},
["Tieni Chiave"] = {
66119,
},
["Create Warsong Mark of Honor (Tie)"] = {
66126,
},
["Up, Up & Away!: Kill Credit + Explosion"] = {
66127,
},
["Frenesia del Ragno"] = {
66128,
66129,
},
["Forcecast Summon Sentinel Huntress"] = {
66130,
},
["Empatia Gemella"] = {
66132,
66133,
},
["Goblin Escape Pods: Summons Controller"] = {
66136,
},
["Goblin Escape Pods: Summon Live Goblin Survivor"] = {
66137,
},
["Goblin Escape Pods: Summon Dead Goblin Survivor"] = {
66138,
},
["Creature - Ogre - Wear Pirate Hat (DGK)"] = {
66139,
},
["Attivazione Evocazione: Proiettile Bianco"] = {
66140,
},
["Attivazione Evocazione: Proiettile Nero"] = {
66141,
},
["Bomb-Throwing Monkey: Cosmetic Throw Bomb"] = {
66142,
},
["Do it Yourself: Cat's Mark - Sudsy"] = {
66146,
},
["Bullet Controller Periodic"] = {
66149,
},
["Bullet Controller Summon Periodicc Effect Light"] = {
66150,
},
["Bullet Controller Summon Effect Dark"] = {
66151,
},
["Bullet Controller Summon Periodic Trigger Light"] = {
66152,
},
["Bullet Controller Summon Periodic Trigger Dark"] = {
66153,
},
["Creazione Progetti della Nave"] = {
66155,
},
["Difensore Onorevole"] = {
66157,
68652,
},
["Vengeance of Elune Water Visual"] = {
66163,
},
["Cancel Vengeance of Elune"] = {
66166,
},
["Marionetta Macabra"] = {
66175,
},
["Spezza Manette"] = {
66176,
},
["Runa Costante"] = {
66187,
},
["Assalto della Morte (Mano Secondaria)"] = {
66188,
283547,
},
["Pre-Assalto"] = {
66189,
},
["Activation Trigger"] = {
66194,
},
["Assalto del Gelo (Mano Secondaria)"] = {
66196,
283530,
},
["Fiamma della Legione"] = {
66197,
66199,
66200,
66201,
66877,
175507,
175512,
184289,
184290,
457430,
457431,
},
["Disintegrazione (Mano Secondaria)"] = {
66198,
283522,
1264083,
},
["Dai il Segnale dei Pirati"] = {
66204,
},
["Immunity Trigger"] = {
66205,
},
["Livello"] = {
66208,
},
["Tocco di Jaraxxus"] = {
66209,
},
["Maledizione del Fatuo"] = {
66210,
66211,
},
["Fregio dei Lupi Bianchi"] = {
66213,
66214,
},
["Evocazione: Fuoco degli Alberi"] = {
66219,
66225,
},
["Timer di Malocchio"] = {
66220,
},
["Riavvio di Malocchio"] = {
66221,
},
["Affievolimento"] = {
66222,
207108,
319125,
319717,
323438,
323488,
352780,
390302,
411568,
411569,
},
["Ammutinamento Completato"] = {
66226,
},
["Vedi Portale del Pilastro di Fuoco"] = {
66234,
},
["Incenerimento della Carne"] = {
66237,
66243,
},
["Teletrasporto: Torneo d'Argento"] = {
66238,
},
["Stendardo della Crociata d'Argento"] = {
66241,
},
["Inferno Bruciante"] = {
66242,
},
["Frammenti di Macigno"] = {
66247,
},
["Boulder Bash"] = {
66249,
},
["Passa il Tacchino"] = {
66250,
},
["Eruzione Infernale"] = {
66252,
66253,
66255,
66258,
100749,
207881,
207883,
207887,
211457,
248253,
410020,
411647,
},
["Evocazione: Ciclone del Fuoco"] = {
66254,
},
["Canalizzazione Occhio"] = {
66256,
},
["Colpo d'Arco"] = {
66257,
206051,
326800,
},
["Passa il Ripieno di Pan Speziato"] = {
66259,
},
["Passa la Torta di Zucca"] = {
66260,
},
["Passa la Salsa di Mirtilli"] = {
66261,
},
["Passa le Patate Dolci"] = {
66262,
},
["Portale Fatuo"] = {
66263,
66264,
66269,
104625,
104648,
150795,
150796,
150797,
155062,
182802,
186951,
190502,
224363,
233246,
233247,
267217,
267218,
303980,
303981,
303982,
303986,
303987,
418544,
1245168,
1251809,
1251814,
1256205,
},
["Bombe di Nitronite"] = {
66265,
},
["Autoincremento di Velocità"] = {
66267,
},
["Piazzamento Bomba di Nitronite"] = {
66268,
},
["Posizionamento Trappola per Raptor"] = {
66280,
},
["Aculeo del Dolore Rotante"] = {
66281,
66283,
66285,
66316,
68727,
},
["Strillo della Trappola per Raptor"] = {
66282,
},
["Riempi la Trappola per Raptor"] = {
66286,
},
["Signora del Dolore - Veicolo"] = {
66287,
},
["Sazio di Patate Dolci"] = {
66292,
},
["Sazio di Ripieno di Pan Speziato"] = {
66293,
},
["Sazio di Torta di Zucca"] = {
66294,
},
["Sazio di Salsa di Mirtilli"] = {
66295,
},
["Clacson"] = {
66298,
1219600,
1219601,
1219602,
1219603,
1219604,
},
["Radio"] = {
66299,
},
["Dacci Dentro"] = {
66300,
},
["Rolling with my Homies: Hot Rod - Knockback"] = {
66301,
},
["Costume da Pellegrino"] = {
66303,
},
["Cappello del Pellegrino"] = {
66304,
},
["Fulminatore della Goblincintura Tutto-In-1"] = {
66306,
},
["Risvegliato di Recente"] = {
66311,
},
["[DND] Spawn Grow"] = {
66321,
102754,
},
["Fourth and Goal: Summon Deathwing"] = {
66322,
},
["Buca Nerubiana"] = {
66324,
},
["Lord Jaraxxus Hittin' Ya Effect"] = {
66326,
},
["Lord Jaraxxus Hittin' Ya"] = {
66327,
},
["Send Local Event 21959 to Stonetalon Spider"] = {
66329,
},
["Urto Sbilanciante"] = {
66330,
},
["Scavaterra Nerubiano"] = {
66332,
66333,
},
["Bacio della Signora"] = {
66334,
66335,
66336,
66359,
66425,
},
["Occhio di Zul Regale"] = {
66338,
},
["Evocazione: Scarabeo"] = {
66339,
66340,
82188,
82190,
310660,
},
["Salto sulla Mano"] = {
66342,
},
["Spectator - Force Chant"] = {
66345,
66348,
66349,
66350,
66352,
66353,
66354,
66355,
66356,
66357,
},
["Vessillo di Lunargenta"] = {
66360,
},
["Vessillo della Crociata d'Argento"] = {
66361,
},
["Vessillo di Exodar"] = {
66362,
},
["Vessillo di Forgiardente"] = {
66363,
},
["Vessillo della Spada d'Ebano"] = {
66364,
},
["Vessillo di Sepulcra"] = {
66365,
},
["Vessillo di Gnomeregan"] = {
66366,
},
["Vessillo di Roccavento"] = {
66367,
},
["Vessillo di Darnassus"] = {
66368,
},
["Vessillo di Orgrimmar"] = {
66369,
},
["Vessillo di Picco del Tuono"] = {
66370,
},
["Vessillo di Sen'jin"] = {
66371,
},
["[DND] Pass The Cranberries Achievement"] = {
66372,
},
["[DND] Pass The Turkey Achievement"] = {
66373,
},
["[DND] Pass The Pie Achievement"] = {
66374,
},
["[DND] Pass The Stuffing Achievement"] = {
66375,
},
["[DND] Pass The Sweet Potatoes Achievement"] = {
66376,
},
["Fendente Shivan"] = {
66378,
},
["[DND] Argent Raid - Spectator - Force Response - Salute"] = {
66382,
66383,
},
["[DND] Argent Raid - Spectator - Force Response - Cheer"] = {
66384,
66385,
},
["[DND] Argent Raid - Spectator - Force Response - Rude"] = {
66386,
66387,
},
["Leggi l'Estrema Unzione"] = {
66390,
},
["Spectator - FX - Trigger - Fireworks - Orc"] = {
66391,
},
["Razzomobile"] = {
66392,
},
["Spassandosela con gli Amici - Evocazione: Razzomobile"] = {
66393,
},
["Argent Raid - Fireworks - Red"] = {
66400,
},
["Spectator - FX - Trigger - Fireworks - Human"] = {
66401,
},
["Argent Raid - Fireworks - Blue"] = {
66402,
},
["Rolling with my Homies: Invisibility 01 - \"Ace\""] = {
66403,
},
["Rolling with my Homies: Invisibility 02 - \"Gobber\""] = {
66404,
},
["Rolling with my Homies: Invisibility 03 - \"Izzy\""] = {
66405,
},
["Neboldizzato!"] = {
66406,
},
["Percosse"] = {
66408,
},
["Argent Raid - Spectator - Master - FX - Fireworks"] = {
66409,
},
["Argent Raid - Spectator - Master - FX - Cheer"] = {
66410,
},
["Evocazione: Proxy Tualiq"] = {
66411,
},
["Evocazione: Spirito di Tualiq"] = {
66412,
},
["Evocazione: Grifone del Torneo d'Argento"] = {
66413,
},
["Attack Me Periodic Aura"] = {
66416,
96781,
115599,
154970,
156403,
},
["Argent Raid - Spectator - Master - FX - Salute"] = {
66417,
},
["Argent Raid - Spectator - Master - FX - Rude"] = {
66420,
},
["Attack Me Cue"] = {
66421,
96780,
115598,
154969,
156402,
},
["Argent Raid - Spectator - Master - FX - Chant"] = {
66423,
66457,
66677,
},
["Appena Salito"] = {
66424,
96809,
115633,
},
["Attacker Just Left"] = {
66426,
},
["Occhio di Zul Stabile"] = {
66428,
},
["Occhio di Zul Svelto"] = {
66429,
},
["Occhio di Zul Scheggiato"] = {
66431,
},
["Pietracupa Eterna"] = {
66432,
},
["Occhio di Zul Vigoroso"] = {
66434,
},
["Occhio di Zul Nebbioso"] = {
66435,
},
["Occhio di Zul Fulmineo"] = {
66439,
},
["Occhio di Zul Radioso"] = {
66441,
},
["Occhio di Zul Energizzato"] = {
66442,
},
["Occhio di Zul Infranto"] = {
66443,
},
["Occhio di Zul Torbido"] = {
66445,
},
["Rubino Cardinale Brillante"] = {
66446,
},
["Rubino Cardinale Ardito"] = {
66447,
},
["Rubino Cardinale Delicato"] = {
66448,
},
["Rubino Cardinale Preciso"] = {
66450,
},
["Ambra Regale Scaltra"] = {
66452,
},
["Rubino Cardinale Sfolgorante"] = {
66453,
},
["Argent Raid - Spectator - Master - FX - Confetti"] = {
66460,
},
["Argent Raid - Spectator - Master - FX - Random All"] = {
66461,
},
["Personaggio su Cavalcatura Volante da Torneo"] = {
66475,
},
["Gran Menu del Ringraziamento"] = {
66476,
66486,
},
["Banchetto"] = {
66477,
115642,
115643,
133493,
159953,
159954,
160744,
175216,
201599,
201600,
207073,
236497,
236574,
236575,
256888,
259451,
259459,
273717,
289535,
290464,
297058,
298777,
300661,
300663,
308457,
308460,
313309,
313312,
377897,
396959,
417308,
437093,
450523,
451937,
455403,
455404,
1217217,
1217241,
1217247,
1217252,
1262511,
1269223,
},
["Evocazione: Predone Forgiatuono"] = {
66491,
},
["Trivella dei Plasmatuoni"] = {
66492,
},
["Vilsequenza"] = {
66493,
66494,
66519,
84390,
84391,
84392,
181188,
181190,
181193,
186554,
190080,
190081,
190083,
190086,
},
["Inferno Vile"] = {
66495,
66496,
189813,
189814,
189815,
213860,
213861,
213862,
371761,
371762,
1223720,
1223725,
1225567,
1228238,
1228242,
1228243,
1228278,
1233007,
1233008,
1233009,
1233010,
1239260,
1239269,
1245384,
},
["Zircone Ieratico Solido"] = {
66497,
},
["Zircone Ieratico Sfavillante"] = {
66498,
},
["Zircone Ieratico Tempestoso"] = {
66499,
},
["Zircone Ieratico Rigido"] = {
66501,
},
["Ambra Regale Liscia"] = {
66502,
},
["Ambra Regale Mistica"] = {
66505,
},
["Ambra Regale Rapida"] = {
66506,
},
["Kraken Spawn Count"] = {
66507,
},
["Reset Cleanup"] = {
66508,
},
["Evocazione: Jormungar del Profondo"] = {
66510,
},
["Batti il Tamburo"] = {
66512,
},
["Attivatore Inferno Vile"] = {
66517,
},
["Cannone della Cannoniera"] = {
66518,
66529,
66655,
},
["Tigre di Giada"] = {
66520,
},
["Vedi Mucchi di Neve dell'Alleanza"] = {
66522,
},
["Vedi Mucchi di Neve dell'Orda"] = {
66523,
},
["Apertura Gabbia Nera"] = {
66531,
},
["Vilfolgore"] = {
66533,
187459,
220187,
222265,
238645,
242730,
},
["Evocazione: Ricordo"] = {
66543,
66545,
66691,
66692,
66694,
66695,
66696,
66697,
66698,
66699,
66700,
66701,
66702,
66703,
66704,
66705,
66706,
66707,
66708,
66709,
66710,
66711,
66712,
66713,
66714,
66715,
},
["Aura Gialla"] = {
66544,
344829,
},
["Confessione"] = {
66547,
66680,
126123,
197708,
233652,
233679,
234364,
},
["Incubo Vivente"] = {
66552,
96757,
183404,
200243,
210068,
221057,
313274,
1253461,
1253462,
1253488,
1253491,
1254168,
},
["Pietracupa Assoluta"] = {
66554,
},
["Pietracupa Purificata"] = {
66556,
},
["Pietracupa Mutevole"] = {
66557,
},
["Pietracupa del Difensore"] = {
66560,
},
["Pietracupa del Guardiano"] = {
66561,
},
["Pietracupa Misteriosa"] = {
66562,
},
["Ametrina Incisa"] = {
66567,
},
["Ametrina Mortale"] = {
66568,
},
["Ametrina Possente"] = {
66569,
},
["Pietracupa Velata"] = {
66570,
},
["Ametrina Caparbia"] = {
66571,
},
["Pietracupa Intagliata"] = {
66572,
},
["Pietracupa Scintillante"] = {
66573,
},
["Ametrina Sprezzante"] = {
66574,
},
["Pietracupa Accurata"] = {
66576,
},
["Ametrina del Campione"] = {
66579,
},
["Ametrina Animosa"] = {
66581,
},
["Ametrina Risplendente"] = {
66582,
},
["Ametrina Feroce"] = {
66583,
},
["Ametrina Abile"] = {
66584,
},
["Ametrina Lucente"] = {
66585,
},
["Ametrina Risoluta"] = {
66586,
},
["Lancia Fiammeggiante"] = {
66588,
75314,
99695,
116942,
225912,
242360,
277939,
299419,
401119,
401400,
401401,
401407,
401452,
405686,
405835,
405849,
409749,
427290,
427294,
427318,
427321,
},
["Creazione Occhiali Fantabirra"] = {
66592,
},
["Spassandosela con gli Amici - Evocazione: Asso"] = {
66597,
},
["Kraken Death Tooth Explosion"] = {
66598,
},
["Spassandosela con gli Amici - Evocazione: Gobber"] = {
66599,
},
["Spassandosela con gli Amici - Evocazione: Izzy"] = {
66600,
},
["Aura Blu"] = {
66601,
103053,
1216797,
},
["Aura Rossa"] = {
66602,
1216796,
},
["Gossip NPC Appearance - All, Argent Raid Spectator, Crusader"] = {
66603,
},
["Bucaniere degli Acqualorda"] = {
66606,
70016,
70065,
},
["Argent Raid - Spectator - NPC Pennant"] = {
66608,
},
["Rolling with my Homies: Hot Rod - Exit Spell"] = {
66611,
},
["Ombre del Passato"] = {
66619,
},
["Ferite Antiche"] = {
66620,
},
["Evocazione: l'Evocanebbie"] = {
66621,
},
["Aura Nuvola"] = {
66625,
},
["Alliance Gunship Portal Click"] = {
66629,
},
["Portale per la Cannoniera dell'Alleanza"] = {
66630,
66634,
},
["Rabbia Crescente"] = {
66636,
119622,
119637,
136323,
136324,
333069,
342728,
451033,
456112,
456113,
},
["Portale per la Cannoniera dell'Orda"] = {
66637,
66640,
},
["Horde Gunship Portal Click"] = {
66638,
},
["Bussa alla Porta"] = {
66639,
},
["Corno da Guerra dei Kvaldir"] = {
66642,
},
["Spassandosela con gli Amici - Rievocazione: Asso"] = {
66644,
},
["Spassandosela con gli Amici - Rievocazione: Gobber"] = {
66645,
},
["Spassandosela con gli Amici - Rievocazione: Izzy"] = {
66646,
},
["Argent Dungeon - Summon Champion - 01"] = {
66654,
},
["Trasmutazione: Ametrina"] = {
66658,
66891,
},
["Trasmutazione: Rubino Cardinale"] = {
66659,
66887,
},
["Trasmutazione: Ambra Regale"] = {
66660,
66892,
},
["Mostra lo Stendardo Catturato"] = {
66661,
},
["Trasmutazione: Pietracupa"] = {
66662,
66890,
},
["Trasmutazione: Zircone Ieratico"] = {
66663,
66888,
},
["Trasmutazione: Occhio di Zul"] = {
66664,
66784,
},
["Bomba di Nitronite Gigante"] = {
66669,
},
["Argent Dungeon - Summon Champion - 02"] = {
66671,
},
["Esplosione della Bomba di Nitronite Gigante"] = {
66672,
},
["Argent Dungeon - Summon Champion - 03"] = {
66673,
},
["Piazzamento Bomba di Nitronite Gigante"] = {
66674,
},
["Effetto Generazione Memoria"] = {
66675,
},
["Brace Fiammeggiante"] = {
66681,
66682,
66684,
66690,
},
["Schianto Massiccio"] = {
66683,
88253,
88287,
182359,
235581,
271832,
},
["Quarry Banner Neutral Click"] = {
66686,
},
["Oil Rig Banner Neutral Click"] = {
66687,
},
["Soffio Artico"] = {
66688,
66689,
72847,
72848,
},
["Argent Raid - HERALD - Announce Player"] = {
66716,
},
["Kraken Spear Quest Credit"] = {
66717,
},
["Argent Raid - HERALD - Pulse"] = {
66718,
},
["Benedizione di Pace"] = {
66719,
},
["Furia Bruciante"] = {
66721,
66895,
147703,
195813,
390404,
417561,
417633,
},
["Trading Up: Summon Spiny Raptor Egg - Master"] = {
66723,
},
["Guida di Sassy"] = {
66724,
},
["Pugni Meteorici"] = {
66725,
66765,
66808,
66809,
},
["Trading Up: Summon Spiny Raptor Egg"] = {
66726,
},
["Cluster Cluck: Wild Clucker Loot FX"] = {
66727,
},
["Circle the Wagons, Er... Boats: Fire Cannon - Effect"] = {
66728,
},
["Gelo Intenso"] = {
66731,
431103,
},
["Salto Arretrato"] = {
66733,
},
["Punto"] = {
66735,
},
["Evocazione: Kvaldir Arrabbiato"] = {
66737,
},
["Evocazione: Mako dei Mari del Nord"] = {
66738,
},
["Evocazione: Squalo Tigre dei Mari del Nord"] = {
66739,
},
["Evocazione: Squalo Blu dei Mari del Nord"] = {
66740,
},
["Interiora nell'Acqua"] = {
66741,
456116,
},
["Prendi Interiora"] = {
66742,
},
["Scarica Ghiacciata"] = {
66743,
69168,
69169,
161816,
224692,
246265,
381588,
},
["Make Player Destroy Totems"] = {
66744,
},
["Summon Frost Burst Bunny"] = {
66746,
},
["Totem del Circolo della Terra"] = {
66747,
},
["Aura di Gelo Intenso"] = {
66748,
},
["Suolo Congelato"] = {
66757,
},
["Frastornamento Sbilanciante"] = {
66758,
},
["Scudo del Cavaliere Nero"] = {
66763,
},
["Eye of Frost Beam Dummy 01"] = {
66764,
},
["Magia Sguinzagliata"] = {
66769,
93556,
204204,
},
["Testata Feroce"] = {
66770,
},
["Earthquake Camera Shake"] = {
66772,
73238,
211965,
245935,
246247,
248719,
},
["Make Player Summon Shredder"] = {
66775,
},
["The New You: Create Macaroons"] = {
66779,
},
["The New You: Create Shiny Bling"] = {
66780,
},
["The New You: Create Hip New Outfit"] = {
66781,
},
["The New You: Create Cool Shades"] = {
66782,
},
["Black Knight's Grave Credit"] = {
66785,
},
["Guida Segatronchi"] = {
66787,
},
["Sputo di Fuoco"] = {
66796,
70356,
90076,
90077,
130389,
376399,
390984,
392279,
407389,
407390,
407391,
413692,
413693,
1216848,
1249236,
1249237,
1249238,
1256811,
1264136,
1266739,
1266745,
1294633,
},
["Spinta della Morte"] = {
66797,
},
["Tregua della Morte"] = {
66798,
67731,
67745,
},
["[DND] Argent Dungeon - Attack Herald - 03 - Feign Death"] = {
66804,
},
["Argent Raid - Spectator - Master - FX - Bunny - Random Target, Spell"] = {
66810,
},
["Argent Raid - Spectator - Master - FX - Bunny Aura - Random Target, Spell"] = {
66812,
},
["Vomito Fuso"] = {
66820,
66821,
98032,
98043,
387960,
395079,
395080,
395082,
395084,
395086,
395094,
},
["Evocazione: Cecchino"] = {
66822,
},
["Tossina Paralizzante"] = {
66823,
305974,
},
["Morso Paralizzante"] = {
66824,
144519,
162986,
257478,
259880,
384575,
384577,
384579,
},
["Portale Arcano"] = {
66827,
215317,
215654,
215684,
215696,
215700,
215888,
215889,
215890,
215893,
215895,
305030,
387427,
387452,
387463,
387465,
387487,
387501,
400934,
},
["Uber Spell Controller"] = {
66829,
},
["Evocazione: Worgen Vorace"] = {
66836,
},
["Chiamata Elementale"] = {
66842,
89631,
147815,
172830,
267060,
383011,
},
["Chiamata Ancestrale"] = {
66843,
443450,
445624,
447206,
447244,
449468,
450511,
451031,
451137,
467646,
},
["Chiamata Spirituale"] = {
66844,
},
["Cavallo da Guerra Scheletrico Ocra"] = {
66846,
},
["Fiera dell'Alba Striata"] = {
66847,
},
["Summon Ravenous Worgen (Alternate Side)"] = {
66849,
},
["Attivazione Lame"] = {
66852,
},
["Gilneas Prison - Periodic Dummy"] = {
66853,
},
["Close Escort: Summon Stone Trogg Rockmagus"] = {
66854,
},
["Vedi Mucchi di Neve dell'Alleanza 2"] = {
66855,
},
["Canale di Evocazione: Kraken"] = {
66857,
},
["Fourth and Goal: Deathwing's Attack"] = {
66858,
},
["Quest Start Cue"] = {
66859,
66898,
66939,
},
["Salto d'Energia"] = {
66860,
},
["Forcecast Energy Jump"] = {
66861,
},
["Radiosità"] = {
66862,
66935,
90311,
126640,
129981,
129982,
443534,
454785,
455393,
1282458,
1296323,
1296324,
1296325,
1296326,
1296327,
1296328,
1296331,
1296332,
1296333,
1296334,
1296361,
1296362,
1296363,
1296398,
1333182,
},
["Bile Bruciante"] = {
66869,
66870,
1294163,
1294177,
1294178,
1294182,
1294185,
1294187,
1294191,
1294192,
1295950,
},
["Morso Bruciante"] = {
66879,
239523,
270280,
289484,
329424,
1290218,
},
["Pozza di Melma"] = {
66881,
66882,
66883,
223571,
223574,
223601,
226205,
},
["Quest Phase - Defend the Gates"] = {
66886,
},
["Lanciagranate"] = {
66893,
229993,
229994,
234683,
280359,
280361,
280362,
},
["Gilneas Prison Periodic"] = {
66894,
},
["Danni da Granata"] = {
66896,
},
["Attivazione Granate"] = {
66897,
},
["Gunship Portal Click"] = {
66899,
131469,
131603,
},
["Spruzzo Paralizzante"] = {
66901,
},
["Spruzzo Bruciante"] = {
66902,
},
["Gran Destriero d'Argento"] = {
66906,
},
["Cavallo da Guerra d'Argento"] = {
66907,
67466,
},
["Completo Elegante da Festa"] = {
66908,
},
["Bollicine"] = {
66909,
75042,
110188,
168831,
288677,
301975,
401322,
415131,
424674,
},
["Secchio"] = {
66910,
75044,
93236,
},
["Ballo"] = {
66911,
75046,
102295,
146573,
147696,
175065,
195831,
241843,
243089,
305757,
307537,
328592,
333836,
343933,
357452,
433086,
454570,
1266758,
},
["Fuochi d'Artificio"] = {
66912,
75048,
100817,
124556,
127933,
146574,
146577,
146578,
234725,
268127,
347905,
347906,
347907,
347908,
347909,
469313,
470907,
1231271,
1252111,
1279934,
1284966,
1305730,
},
["Antipasti"] = {
66913,
75050,
},
["Gilneas - Quest - Gilneas Prison Periodic Forcecast"] = {
66914,
},
["Con le Unghie e con i Denti Completa"] = {
66915,
},
["Festaiolo Felice"] = {
66916,
},
["Life Of The Party: Fireworks - Blue"] = {
66917,
},
["Life of the Party: Fireworks - Green"] = {
66918,
},
["Life of the Party: Fireworks - Red"] = {
66919,
},
["Generazione Cucciolo di Malapelle"] = {
66924,
},
["Summon Ravenous Worgen (Alternate Side 2)"] = {
66925,
},
["Venomhide Raptor Spawn Check"] = {
66926,
},
["Life Of The Party: Outfit - Female"] = {
66927,
},
["Life of the Party: Outfit - Male"] = {
66928,
},
["Life of the Party: Paparazzi"] = {
66929,
},
["Life of the Party: Summon Disco Ball"] = {
66930,
},
["Life of the Party: Summon Bucket"] = {
66931,
},
["Rimozione Aura"] = {
66932,
78311,
105105,
105288,
105670,
114267,
151821,
154357,
156202,
247286,
265627,
266503,
275035,
277759,
280397,
280399,
280558,
296353,
298547,
305013,
308024,
311923,
316589,
317287,
322361,
322524,
325150,
325659,
350727,
360348,
367900,
382213,
391253,
396438,
1231769,
1259611,
},
["Attivazione Cura"] = {
66938,
},
["Check Questgiver State"] = {
66942,
96109,
},
["Check Questgiver Periodic"] = {
66943,
96021,
},
["Assalto Acre"] = {
66954,
},
["Alliance Keep Banner Neutral Click"] = {
66955,
},
["Horde Keep Banner Neutral Click"] = {
66957,
},
["Visuale di Suolo Brulicante"] = {
66969,
68302,
},
["Life of the Party: Outfit - Secondary"] = {
66985,
},
["Argent Dungeon - Get Player Count"] = {
66986,
},
["Elmetto dei Pigmei"] = {
66987,
},
["Quest Phase - Victory Aura"] = {
66993,
},
["Kraken Death Tooth Explosion - Create Tooth"] = {
66994,
},
["Waltz Right In: Beam to Right Hand"] = {
66999,
},
["Evocazione: Cavallo di Crowley"] = {
67001,
82992,
},
["Iniziazione Evocazione: di Crowley"] = {
67002,
},
["Summon Crowley (Mounted)"] = {
67003,
},
["Evocazione: Forzata di Crowley"] = {
67004,
},
["Evocazione: un'Ombra"] = {
67005,
},
["Bug Ruba Incantesimo"] = {
67007,
},
["Tonico del Nord"] = {
67019,
105618,
},
["Lancio Cocktail Super Esplosivo"] = {
67020,
},
["Trascinamento Goblin"] = {
67032,
69619,
91695,
},
["Complete Isle of Conquest Daily quest"] = {
67033,
},
["Attivatore 1"] = {
67036,
},
["Argent Squire/Gruntling - Mounting Check - Aura"] = {
67039,
},
["Dark Ritualist Channel"] = {
67040,
},
["Robbing Hoods: Create Stolen Loot"] = {
67041,
},
["Raccolta o Lancia"] = {
67053,
},
["Aura Cavalcatura di Furien"] = {
67054,
},
["Evocazione: Cavalcatura di Furien"] = {
67055,
},
["Applica Pony d'Argento"] = {
67056,
},
["Padrone Cavalca Cavalcatura di Furien"] = {
67058,
},
["Cavalca Cavalcatura di Furien"] = {
67062,
},
["Tonaca di Stoffalunare Reale"] = {
67064,
67144,
},
["Bracciali di Stoffalunare Reale"] = {
67065,
67147,
},
["Tonaca di Merlino"] = {
67066,
67146,
},
["Bracciali del Mago Ingioiellati"] = {
67079,
67145,
},
["Pettorale Corazzato Nerubiano Stregato"] = {
67080,
67136,
},
["Bracciali di Chitina Nera"] = {
67081,
67137,
},
["Pettorale Corazzato di Scaglie di Drago del Crociato"] = {
67082,
67138,
},
["Bracciali di Scaglie di Drago del Crociato"] = {
67083,
67143,
},
["Vesti dell'Eclissi Lunare"] = {
67084,
67140,
},
["Bracciali Foderati di Lunascura"] = {
67085,
67141,
},
["Corazza dell'Anatema del Cavaliere"] = {
67086,
67142,
},
["Bracciali della Morte Veloce"] = {
67087,
67139,
},
["Pettorale Corazzato del Cavaliere Bianco"] = {
67091,
67130,
},
["Bracciali Spezzalame di Saronite"] = {
67092,
67131,
},
["Corazza di Titanio"] = {
67093,
67132,
},
["Polsiere con Aculei di Titanio"] = {
67094,
67133,
},
["Pettorale Corazzato di Forgiasole"] = {
67095,
67134,
},
["Bracciali di Forgiasole"] = {
67096,
67135,
},
["Cosmetic - Immolation (Area)"] = {
67112,
},
["Item - Death Knight T9 Melee 2P Bonus"] = {
67115,
},
["Vigore Empio"] = {
67117,
91107,
196263,
316977,
316978,
428921,
},
["Item - Death Knight T9 Melee 4P Bonus"] = {
67118,
},
["Item - Death Knight T9 Tank 2P Bonus"] = {
67119,
},
["Item - Death Knight T9 Tank 4P Bonus"] = {
67120,
},
["Item - Druid T9 Feral 2P Bonus"] = {
67121,
},
["Firework Effect 1"] = {
67122,
},
["Item - Druid T9 Feral 4P Bonus"] = {
67123,
},
["Fuoco d'Artificio Esplosivo 2"] = {
67124,
},
["Item - Druid T9 Balance 2P Bonus (Moonfire)"] = {
67125,
},
["Item - Druid T9 Balance 4P Bonus (Starfire)"] = {
67126,
},
["Item - Druid T9 Restoration 2P Bonus (Healing Touch)"] = {
67127,
},
["Item - Druid T9 Restoration 4P Bonus (Rejuvenation)"] = {
67128,
},
["Item - Hunter T9 2P Bonus"] = {
67150,
},
["Item - Hunter T9 4P Bonus (Steady Shot)"] = {
67151,
},
["Item - Mage T9 2P Bonus"] = {
67164,
},
["Item - Mage T9 4P Bonus (Fireball, Frostbolt, Frostfire Bolt, and Arcane Blast)"] = {
67185,
},
["Item - Paladin T9 Tank 2P Bonus"] = {
67186,
},
["Item - Paladin T9 Tank 4P Bonus"] = {
67187,
},
["Item - Paladin T9 Retribution 2P Bonus (Righteous Vengeance)"] = {
67188,
},
["Item - Paladin T9 Retribution 4P Bonus (Judgment)"] = {
67189,
},
["Item - Paladin T9 Holy 2P Bonus (Avenging Wrath)"] = {
67190,
},
["Item - Paladin T9 Holy 4P Bonus (Flash of Light)"] = {
67191,
},
["Item - Priest T9 Shadow 2P Bonus (Vampiric Touch)"] = {
67193,
},
["Fontana della Luce"] = {
67194,
71864,
71866,
102405,
},
["Salva di Lame"] = {
67195,
67199,
67200,
77744,
77745,
77751,
148962,
148963,
214164,
214165,
214166,
},
["Pioggia di Luce"] = {
67196,
67197,
102406,
102407,
125604,
1240098,
1240100,
1240152,
1260602,
1260603,
1260612,
},
["Item - Priest T9 Shadow 4P Bonus (Mind Flay)"] = {
67198,
},
["Item - Priest T9 Healing 2P Bonus (Prayer of Mending)"] = {
67201,
},
["Item - Priest T9 Healing 4P Bonus (Divine Aegis and Empowered Renew)"] = {
67202,
},
["Item - Rogue T9 2P Bonus (Rupture)"] = {
67209,
},
["Item - Rogue T9 4P Bonus (Hemorrhage, Sinister Strike, Backstab, and Mutilate)"] = {
67211,
},
["Pugno Esplosivo"] = {
67219,
},
["Item - Shaman T9 Enhancement 2P Bonus (Stormstrike)"] = {
67220,
},
["Item - Shaman T9 Enhancment 4P Bonus (Stormstrike)"] = {
67221,
},
["Item - Shaman T9 Restoration 2P Bonus (Riptide)"] = {
67225,
},
["Item - Shaman T9 Restoration 4P Bonus (Chain Heal)"] = {
67226,
},
["Item - Shaman T9 Elemental 2P Bonus (Flame Shock)"] = {
67227,
},
["Item - Shaman T9 Elemental 4P Bonus (Lava Burst)"] = {
67228,
},
["Item - Warlock T9 2P Bonus"] = {
67230,
},
["Item - Warlock T9 4P Bonus (Immolate, Corruption, and Unstable Affliction)"] = {
67231,
},
["Stare al Gioco"] = {
67232,
},
["Scarica di Colpi"] = {
67233,
76729,
76730,
244625,
244626,
244627,
257257,
},
["Item - Warrior T9 Melee 2P Bonus (Berserker Stance and Battle Stance)"] = {
67234,
},
["Create The Violet Hold Key"] = {
67253,
},
["Meditazione Finale"] = {
67255,
},
["Item - Warrior T9 Melee 4P Bonus (Bonus Crit)"] = {
67268,
},
["Item - Warrior T9 Tank 2P Bonus (Taunt)"] = {
67269,
},
["Item - Warrior T9 Tank 4P Bonus (Shield Block)"] = {
67273,
},
["Evocazione: Cavalcatura di Furien II"] = {
67277,
},
["Effetto Cannone dei Ribelli"] = {
67278,
},
["Cannone dei Ribelli"] = {
67279,
},
["Lancio del Pugnale"] = {
67280,
177093,
369781,
},
["Suicide Dummy Spell"] = {
67285,
},
["Dentro la Cava di Piemontano"] = {
67286,
},
["Notifica Esplosivi"] = {
67287,
},
["Evocazione: Dragofalco II"] = {
67293,
},
["Sparami"] = {
67294,
465429,
},
["Argent Dungeon - Summon Champion Retainer Wave"] = {
67295,
},
["Boat Fire"] = {
67302,
},
["Padrone Cavalca Cavalcatura di Furien II"] = {
67321,
},
["Saldatore a Raggio dei Goblin"] = {
67324,
67325,
67326,
},
["Stanco"] = {
67334,
67401,
68852,
276919,
283321,
1287968,
},
["Gunship Fall Teleport"] = {
67335,
},
["Dragone del Gelo del Gladiatore Implacabile"] = {
67336,
},
["Elune Cathedral Kill Credit"] = {
67342,
},
["Elune Temple Kill Credit"] = {
67343,
},
["Elune Sanctuary Kill Credit"] = {
67344,
},
["Argent Dungeon - Champion - NPC Pennant Selector"] = {
67347,
},
["Non Muoverti"] = {
67348,
},
["Subisci Colpo"] = {
67349,
},
["Evocazione: Josiah"] = {
67350,
},
["Focused Eyebeam Dummy Buff"] = {
67351,
},
["Force Cast Summon Josiah"] = {
67352,
},
["Trascina Verso"] = {
67357,
99020,
},
["Porta di Fuoco"] = {
67359,
},
["Ricarnificazione"] = {
67362,
67367,
},
["Archibugio Gauss C-14"] = {
67366,
},
["Peone Banchiere"] = {
67368,
68849,
},
["Focus di Grugny"] = {
67369,
},
["Aggancio Pirite"] = {
67372,
},
["Scudiero Stanco"] = {
67374,
},
["Scudiero Postino"] = {
67376,
},
["Scudiero Mercante"] = {
67377,
},
["Espelli Passeggero"] = {
67393,
78643,
},
["Argent Dungeon - Summon Boss 4"] = {
67396,
},
["Scatto dello Zergling"] = {
67397,
},
["Zergling Periodico"] = {
67398,
1224658,
1224660,
1224664,
},
["Zergling Passivo"] = {
67399,
1224659,
1224661,
1224663,
},
["Attacco dello Zergling"] = {
67400,
1224656,
1224665,
},
["Spremi Meloni"] = {
67402,
},
["Riflesso di Elune"] = {
67404,
68708,
},
["Elune Palace Kill Credit"] = {
67405,
},
["Disciple of Elune Invisibility Q1"] = {
67406,
},
["Salto del Guardingo Zannacremisi"] = {
67408,
},
["Vortice Sinuoso"] = {
67409,
},
["Evocazione: Vortice Sinuoso"] = {
67410,
},
["Aspirazione dello Spirito"] = {
67411,
1239739,
1239740,
1299316,
1299317,
},
["Vortice Ventoso"] = {
67412,
128716,
128717,
393809,
393812,
393819,
393823,
463170,
},
["Miniraptor"] = {
67413,
},
["Prole Degenere"] = {
67414,
},
["Prole di Gundrak"] = {
67415,
},
["Cucciolo Saltante"] = {
67416,
},
["Prole d'Ossidiana"] = {
67417,
},
["Cucciolo di Devasauro"] = {
67418,
},
["Cucciolo di Boccaguzza"] = {
67419,
},
["Prole Razzashi"] = {
67420,
},
["Vortice Burrascoso"] = {
67421,
},
["Vortice Minaccioso"] = {
67422,
},
["Vortice Eruttante"] = {
67423,
},
["Raptor Famiglio"] = {
67424,
67426,
},
["Vortice Ribollente"] = {
67425,
},
["Leaping Hatchling Jump"] = {
67427,
},
["Leaping Hatchling Periodic"] = {
67428,
},
["Leaping Hatchling Wander"] = {
67429,
},
["Leaping Hatchling Jump to Master"] = {
67430,
},
["Quest Kill Credit"] = {
67431,
},
["Creazione Gemma del Vortice"] = {
67432,
},
["Goblin Escape Pods: Trade Prince Controller Aura"] = {
67433,
},
["Guinzaglio"] = {
67434,
75237,
234094,
240111,
},
["Cappello Imbrogliatore di Buttafuori di Hobart"] = {
67435,
},
["Sabotaggio degli Esplosivi"] = {
67438,
},
["Iron Ingot Cleanup"] = {
67464,
},
["Iron Ingot Cleanup Master"] = {
67465,
},
["Force Player to Get Rid of Ingots"] = {
67467,
},
["Vomito da Ubriaco"] = {
67468,
},
["Invisibilità Cavaliere Nero"] = {
67469,
},
["Individua Invisibilità Cavaliere Nero"] = {
67471,
},
["Attrezzi da Rapina"] = {
67476,
},
["[DND] Herald Face Black Knight"] = {
67482,
},
["The Great Bank Heist: Summon Bunny Vehicle"] = {
67488,
},
["Cassaforte Scassinata!"] = {
67492,
},
["The Great Bank Heist: Power Correct"] = {
67493,
},
["The Great Bank Heist: Power Incorrect"] = {
67494,
},
["The Great Bank Heist: Bunny - Drill Aura"] = {
67495,
},
["The Great Bank Heist: Bunny - Explosives Aura"] = {
67496,
},
["The Great Bank Heist: Bunny - Listen Aura"] = {
67497,
},
["The Great Bank Heist: Bunny - Lockpick Aura"] = {
67498,
},
["The Great Bank Heist: Bunny - G-Ray Aura"] = {
67499,
},
["Creazione Gemma del Vortice Furioso"] = {
67500,
},
["Evocazione: Vortice Furente"] = {
67501,
},
["Timer"] = {
67502,
104949,
104981,
105130,
105279,
105596,
114428,
116423,
125753,
128422,
128423,
141557,
141577,
141578,
141579,
141580,
141581,
141582,
141583,
141584,
141585,
141586,
141588,
141589,
141590,
142039,
142087,
142088,
153405,
154131,
167159,
317440,
373661,
373670,
373671,
373672,
373845,
376975,
376981,
412302,
412303,
412304,
412305,
412306,
412307,
412308,
412309,
412412,
412673,
468673,
1250658,
},
["Valore del Ribelle"] = {
67503,
},
["Evocazione: Vortice Furente Veicolo"] = {
67504,
},
["Vortice Furente"] = {
67505,
},
["Tempo scaduto!"] = {
67506,
},
["Petardi Esplosivi"] = {
67508,
},
["Padrone Cavalca Vortice Furente"] = {
67509,
},
["Cavalca Vortice Furente"] = {
67510,
},
["Trivella di Kaja'mite"] = {
67522,
},
["Vampafiamma"] = {
67523,
101476,
101477,
392451,
392452,
392457,
},
["Orecchioscopio"] = {
67524,
},
["Grimaldello Totale"] = {
67525,
},
["Incredibile Raggio-G"] = {
67526,
},
["Pantera d'Onice"] = {
67527,
},
["Maleficio di Guarigione"] = {
67534,
67535,
},
["Trova Anello di Kalytha"] = {
67536,
},
["Sfera del Gelo"] = {
67539,
},
["Lancio Rotolante"] = {
67546,
67550,
67560,
67730,
67821,
},
["Azzera Essenza della Val'kyr"] = {
67547,
},
["Black Hole State (Black Knight grave)"] = {
67549,
},
["Argent Raid - Spectator - Master - FX - Salute (Random Player)"] = {
67551,
},
["Cascata di Petali"] = {
67554,
},
["The Great Bank Heist: Vault Interact"] = {
67555,
},
["Cappello da Chef"] = {
67556,
91154,
266304,
266454,
275060,
321173,
344100,
409057,
},
["Disabled Argent Teleport"] = {
67565,
67566,
},
["Evocazione: Allieva Ispettrice Goblin"] = {
67569,
},
["Scorta Ispettore"] = {
67570,
},
["Survey the Land Quest Start"] = {
67571,
},
["Fine Vortice"] = {
67572,
},
["Inseguimento di Anub'arak"] = {
67574,
},
["Risucchio dello Spirito"] = {
67576,
137125,
137128,
138872,
265511,
337705,
337709,
1294760,
},
["Granata Accecante"] = {
67578,
},
["The Great Bank Heist: Vehicle Exit Spell"] = {
67579,
},
["Evocazione: Ombra dell'Odio"] = {
67581,
},
["Rilevamento Nord"] = {
67582,
},
["Rilevamento Ovest"] = {
67583,
},
["Rilevazione Est"] = {
67584,
},
["Rilevamento Nord Completato"] = {
67585,
},
["Rilevamento Ovest Completato"] = {
67586,
},
["Rilevamento Est Completato"] = {
67587,
},
["Rilevamento in Corso"] = {
67588,
339962,
339985,
344039,
344050,
},
["Impulso di Rilevamento"] = {
67589,
},
["Benedizione di Sferzalama"] = {
67591,
},
["Respinta Periodica"] = {
67601,
99908,
351069,
},
["Respinta del Vortice Furente"] = {
67605,
},
["Monile da Difensore Colosseo 5"] = {
67653,
},
["Mana Mana"] = {
67666,
},
["Monile da Guaritore Colosseo 5"] = {
67667,
},
["Potenza Inafferrabile"] = {
67669,
71579,
},
["Monile da Incantatore Colosseo 5"] = {
67670,
},
["Monile da Mischia Colosseo 5"] = {
67672,
},
["Gate Phase"] = {
67673,
},
["Bombe Kaboom"] = {
67682,
},
["Fluidità"] = {
67683,
91173,
115173,
138002,
166354,
174440,
186138,
209534,
340087,
383032,
},
["Ospitalità"] = {
67684,
311316,
317040,
},
["Difficoltà Meccaniche"] = {
67685,
},
["Mi ha Smelmato"] = {
67687,
},
["Armeggio Meccanico"] = {
67688,
208428,
210922,
},
["Ritorno Fantasma"] = {
67689,
},
["Smoke (scale x2.00)"] = {
67690,
},
["Rasserenamento"] = {
67692,
},
["Cavaliere Nero - Resurrezione"] = {
67693,
},
["Tattiche Difensive"] = {
67694,
},
["Replace Phase Mod"] = {
67697,
},
["Item - Coliseum 25 Normal Healer Trinket"] = {
67698,
},
["Item - Coliseum 25 Normal Melee Trinket"] = {
67702,
},
["Eletto"] = {
67703,
67708,
67772,
67773,
219882,
219883,
219884,
},
["Ricordi dei Morti"] = {
67704,
},
["Rianima Cadavere: Arelas Chiarastella"] = {
67705,
},
["Rigenera Vortice"] = {
67707,
},
["Item - Coliseum 25 Normal Caster Trinket"] = {
67712,
},
["Granulo delle Fiamme"] = {
67713,
343230,
},
["Pilastro di Fiamme"] = {
67714,
67760,
77970,
77971,
77973,
77995,
77998,
78006,
78010,
78017,
151623,
151626,
164546,
171110,
171111,
},
["Rianima Cadavere: Jaeren Giurasole"] = {
67715,
},
["In Sintonia con Kalytha"] = {
67717,
},
["Intensificazione"] = {
67723,
67739,
239676,
239695,
239696,
239698,
239699,
239700,
239701,
239702,
239703,
239704,
239705,
239706,
239707,
239708,
239709,
239710,
239711,
239712,
239713,
239714,
239715,
239716,
239719,
239720,
239722,
239723,
239724,
239725,
239726,
239727,
239728,
239729,
239730,
239731,
239732,
239733,
},
["Potenza Intensificata"] = {
67726,
67740,
},
["Armatura Indurita"] = {
67728,
67742,
},
["Distruzione Chiazze di Gelo"] = {
67732,
},
["Offri Sacrificio"] = {
67733,
},
["Cosmetic - Blue Beam Channel"] = {
67734,
},
["Volatilità"] = {
67735,
67743,
325959,
325961,
369089,
369090,
369091,
},
["Crescita Furiosa"] = {
67737,
67746,
165213,
169486,
1271799,
},
["Furia Crescente"] = {
67738,
67747,
136010,
137502,
167148,
195944,
195945,
1271687,
1271783,
1271788,
1271796,
},
["Distruzione Veicolo"] = {
67748,
},
["Item - Coliseum 25 Heroic Healer Trinket"] = {
67752,
},
["Item - Coliseum 25 Heroic Caster Trinket"] = {
67758,
},
["Frammento delle Fiamme"] = {
67759,
},
["Force Cast - Summon Crowley's Horse"] = {
67766,
},
["Donazione Divina"] = {
67768,
},
["Fumo del Braciere di Elune"] = {
67770,
},
["Item - Coliseum 25 Heroic Melee Trinket"] = {
67771,
},
["Varco Dimensionale: K3"] = {
67775,
67790,
},
["Crowley's Detect Invisibility"] = {
67784,
},
["Rituale della Guerra di Elune"] = {
67785,
},
["Offerta della Sciabola dei Satiri"] = {
67786,
},
["Dardo di Elune"] = {
67787,
},
["Impatto Missile di Elune"] = {
67788,
},
["Fase - Missione Specifico per Zona 04"] = {
67789,
},
["Metamorfosi: Insetto"] = {
67794,
},
["Cintura Gravitazionale"] = {
67795,
},
["Schiaccia Insetto"] = {
67800,
},
["Attacca Guardingo"] = {
67805,
},
["Combattimento Mentale"] = {
67806,
},
["Evocazione: Mastino di Gilneas"] = {
67807,
},
["Morso della Morte"] = {
67808,
67820,
},
["Ottusità"] = {
67809,
},
["Battaglia Mentale"] = {
67810,
79674,
79675,
},
["Dino Meat Credit"] = {
67817,
},
["Silithid Meat Credit"] = {
67818,
},
["Silithid Egg Credit"] = {
67819,
},
["Evocazione: Scarafaggio"] = {
67822,
},
["Marchio della Morte"] = {
67823,
137619,
140149,
143218,
156096,
168261,
168275,
168347,
173099,
183828,
187622,
188876,
189003,
190120,
190529,
190533,
205531,
205616,
205619,
355070,
356690,
356692,
356712,
1293340,
},
["Cappello Pensante Gnomesco"] = {
67824,
},
["Alfred"] = {
67826,
68067,
},
["Dummy Riding Aura"] = {
67828,
},
["Missile a Teschio Sbiancato"] = {
67831,
},
["Evocazione: Nido d'Avvoltoio"] = {
67832,
},
["Tundra Boreale"] = {
67834,
258517,
258585,
},
["Bacino di Sholazar"] = {
67835,
258522,
258590,
},
["Corona di Ghiaccio"] = {
67836,
258524,
258592,
385135,
455239,
},
["Cime Tempestose"] = {
67837,
258523,
258591,
455241,
},
["Fiordo Echeggiante"] = {
67838,
258518,
258586,
},
["Elmo del Controllo Mentale"] = {
67840,
},
["Raggio dello Spirito"] = {
67841,
248039,
248041,
248042,
248043,
283417,
},
["Evocazione: Assistente Arcano Personale"] = {
67842,
},
["Forcecast Summon Personal Arcane Assistant"] = {
67843,
},
["Goblin Escape Pods: Summon Trade Prince Gallywix"] = {
67845,
},
["[DND] Salute Trag"] = {
67846,
},
["Quest Phase 01"] = {
67851,
},
["Quest Phase 02"] = {
67852,
},
["Quest Phase 03"] = {
67853,
},
["Quest Phase 04"] = {
67854,
},
["Bussata"] = {
67869,
430982,
431653,
431656,
431658,
},
["Ira Vivente"] = {
67887,
},
["Piazzamento Uovo di Avvoltoio"] = {
67893,
94215,
},
["Evocazione: Uovo di Avvoltoio"] = {
67894,
},
["Despawn Early Adoption Bunny"] = {
67895,
},
["Despawn Player KC Bunny"] = {
67897,
},
["Evocazione: Avvoltoio"] = {
67904,
},
["Completa Protezione Animali"] = {
67911,
},
["Early Adoption Kill Credit"] = {
67912,
},
["Evocazione: Basilisco Morsoduro"] = {
67913,
},
["Summon Mortar bunny"] = {
67914,
},
["Missile del Mortaio"] = {
67916,
},
["Banane alla Nitroglicerina"] = {
67917,
},
["[DND] NPC - Check Target Aura"] = {
67918,
},
["Banane Esplosive"] = {
67919,
},
["Generatore di Tunnel Spaziotemporali: Nordania"] = {
67920,
},
["Evocazione: Carica Arcana"] = {
67922,
},
["Punta Raffica di Mortaio"] = {
67923,
},
["Cosmetic - Enslave Chains Self New (Lord Jaraxxus)"] = {
67924,
},
["Impulso di Rilevazione Arcano"] = {
67926,
},
["Pietra Ardente"] = {
67927,
},
["Danni da Mortaio"] = {
67928,
},
["Evocazione: Pezzo di Basalto Animato"] = {
67950,
},
["Summon Besalt Bunny"] = {
67960,
67961,
67962,
},
["Resistenza Disperata"] = {
67963,
},
["Besalt Bunny Spell Spawner"] = {
67964,
},
["Lancio Sacerdote"] = {
68007,
},
["Evocazione: Riflettore"] = {
68041,
},
["Inizia Tour di Korrah"] = {
68045,
},
["Evocazione: Ippogrifo di Korrah"] = {
68046,
},
["Evol Fingers: Shadow Bolt - Cosmetic"] = {
68047,
},
["Fango Persistente"] = {
68048,
},
["Padrone Cavalca Cavalcatura di Korrah"] = {
68049,
},
["Cavalca Cavalcatura di Korrah"] = {
68050,
},
["Arrivederci di Alfred"] = {
68052,
},
["Fizz Lighter: Fireball - Cosmetic"] = {
68053,
},
["Appuntamento Urgente"] = {
68054,
},
["Lupo dell'Orda Rapido"] = {
68056,
},
["Destriero dell'Alleanza Rapido"] = {
68057,
},
["Evocazione: Iena Zampadura Affamata"] = {
68058,
},
["Miner Troubles: Summon Frightened Miner"] = {
68059,
},
["Miner Troubles: Despawn Frightened Miner"] = {
68060,
},
["Miner Troubles: Quest Accept"] = {
68061,
},
["Miner Troubles: Frightened Miner Controller Aura"] = {
68062,
},
["Miner Troubles: Quest Complete"] = {
68063,
},
["Miner Troubles: Summon Ore Cart"] = {
68064,
},
["Miner Troubles: Ore Cart Transform"] = {
68065,
},
["Miner Troubles: New Miner from Gossip"] = {
68069,
},
["Summon Citizen and Worgen"] = {
68070,
80281,
},
["Miner Troubles: Whisper to Controller on Combat Return"] = {
68071,
},
["Miner Troubles: Summon Chunk of Kaja'mite"] = {
68072,
},
["Miner Troubles: Chunk of Kaja'mite Ride Ore Cart on Spawn"] = {
68074,
},
["Riparazione Cannone"] = {
68077,
68078,
124801,
124810,
},
["Creazione Costume da Naga"] = {
68079,
},
["Anomalia"] = {
68080,
378966,
1263441,
},
["Sotterranei"] = {
68081,
},
["Usa Mortaio!"] = {
68083,
},
["Azzera Tocco Bianco/Nero della Val'kyr"] = {
68084,
},
["Travestimento da Naga"] = {
68086,
68165,
68167,
},
["Cittadino Normale"] = {
68087,
},
["Respiro del Naga"] = {
68121,
},
["Miner Troubles: Ore Cart Chain"] = {
68122,
},
["Evocazione: Spezzabarche"] = {
68129,
},
["Assalto del Tuono"] = {
68163,
374185,
374214,
374215,
374216,
374217,
374218,
374219,
374220,
374761,
374767,
374772,
376668,
376669,
376829,
377078,
377080,
397923,
},
["Glifo - Assalto del Tuono"] = {
68164,
68166,
115942,
},
["Aura Tridente Lamesalmastre"] = {
68171,
},
["Benedizione di Neptulon"] = {
68174,
},
["Servant Kill Credit"] = {
68175,
},
["Servant Kill Credit - Female"] = {
68176,
},
["Tocco del Naga"] = {
68177,
},
["Class Training Credit Effect"] = {
68179,
},
["Class Training Credit Periodic"] = {
68180,
},
["Aura Bastone Lamesalmastre"] = {
68181,
},
["Frantuma Detriti"] = {
68182,
},
["Guardiatempesta"] = {
68185,
416686,
},
["Scarabeo di Anub'arak Impresa 10"] = {
68186,
},
["Cavallo da Guerra Bianco del Crociato"] = {
68187,
},
["Cavallo da Guerra Nero del Crociato"] = {
68188,
},
["Essenza del Ghiaccio"] = {
68189,
},
["Esplosione Detriti"] = {
68191,
279236,
},
["Frammentazione Detriti 00"] = {
68192,
},
["Distruzione Floor Knockup"] = {
68193,
},
["Impresa Eadric"] = {
68197,
},
["Frammentazione Detriti 01"] = {
68199,
},
["Frammentazione Detriti 02"] = {
68200,
},
["Creazione Tavoletta di Neptulon"] = {
68201,
},
["Evocazione: Frammento di Tavoletta 01"] = {
68202,
},
["Evocazione: Frammento di Tavoletta 02"] = {
68203,
},
["Evocazione: Frammento di Tavoletta 03"] = {
68204,
},
["Evocazione: Frammento di Tavoletta 04"] = {
68205,
},
["Impresa Confessore"] = {
68206,
},
["Togli Travestimento da Naga"] = {
68210,
},
["Tagliaerba"] = {
68211,
68212,
68213,
68824,
},
["Weed Whacker: Channel Beam"] = {
68214,
},
["Weed Whacker: Despawn Weed Whacker Channel Bunny"] = {
68215,
},
["Weed Whacker: Summon Weed Whacker Channel Bunny"] = {
68216,
},
["Weed Whacker: Weed Whacker Channel Bunny Ride Character on Spawn"] = {
68217,
},
["Con le Unghie e con i Denti"] = {
68218,
},
["Salvataggio Krennan"] = {
68219,
68228,
},
["Monta Idronis"] = {
68220,
},
["Evocazione: Cavallo di Mantogrigio"] = {
68221,
},
["Evocazione: Idronis"] = {
68222,
},
["Vehicle Enter Dummy - LAB"] = {
68223,
},
["Padrone Cavalca Sire Idronis"] = {
68224,
},
["Cavalca Idronis"] = {
68225,
},
["Weed Whacker: Plant Burst"] = {
68226,
},
["Weed Whacker: Plant Burst Controller"] = {
68227,
},
["Missione Individua Invisibilità 1"] = {
68229,
84761,
89366,
},
["Capturing The Unknown: Bunny 1 Invis & State Visual"] = {
68231,
},
["Forcecast Summon Greymane's Horse"] = {
68232,
},
["Evocazione: Anima Piangente"] = {
68233,
},
["Forcecast Mastiff"] = {
68234,
},
["Effetto Cannone Dirottato"] = {
68236,
},
["Cosmetic - Caster Dummy Attack 1H"] = {
68241,
},
["Fase - Missione Specifico per Zona 1"] = {
68243,
70889,
},
["Idle .5 sec"] = {
68245,
},
["De-leet Naga"] = {
68247,
},
["Missile d'Acqua"] = {
68250,
396783,
},
["+10 Tutti gli Attributi"] = {
68251,
},
["Lacrima d'Incubo"] = {
68253,
},
["Goblin Escape Pods: Thermohydratic Flippers Visual"] = {
68256,
},
["Don't Go Into The Light!: Dummy back to the Doc"] = {
68257,
},
["Pinne Termoidriche"] = {
68258,
},
["Attack 1H plus Aggro"] = {
68259,
68262,
},
["Script Invis Detect"] = {
68261,
},
["Strangle Vine: Strangle Cover"] = {
68264,
},
["Strangle Vine: Strangle Ride Vehicle"] = {
68267,
},
["Cosmetic - Arcane Force Shield (Green)"] = {
68268,
},
["Fuoco Cattivo"] = {
68278,
},
["Capturing The Unknown: AICast to Player"] = {
68279,
},
["SCK Scattolampo"] = {
68280,
68281,
},
["Weed Whacker: Summon Orc Hunter 01"] = {
68286,
},
["Weed Whacker: Summon Orc Hunter 02"] = {
68287,
},
["Weed Whacker: Quest Complete"] = {
68289,
},
["Infestazione di Sanguisughe"] = {
68290,
},
["Creazione Sanguisuga Sanguinosa"] = {
68291,
},
["Evocazione: Sanguisuga Sanguinosa"] = {
68292,
},
["Rivestimento di Sangue della Sanguisuga"] = {
68293,
},
["Strangle Vine: Entangling Roots Visual"] = {
68295,
},
["Capturing The Unknown: KTC Snapflash Effect"] = {
68296,
},
["Evocazione: Mistura dei Kodo"] = {
68304,
},
["Infrared = Infradead: SI:7 Assassin Aura"] = {
68322,
},
["Attira Kodo Rabbioso"] = {
68324,
},
["Trasforma Kodo Malconcio"] = {
68325,
},
["Infrared = Infradead: Heat Signature Aura - Humanoid (80%)"] = {
68327,
},
["Portale per Dalaran"] = {
68328,
71512,
},
["DanTeleport"] = {
68329,
},
["Scorda l'Ingegneria degli Gnomi"] = {
68333,
},
["Scorda l'Ingegneria dei Goblin"] = {
68334,
},
["Infrared = Infradead: Summon Orc Scout"] = {
68336,
},
["Infrared = Infradead: Despawn Orc Scout"] = {
68337,
},
["Esploratore Orco"] = {
68338,
},
["Infrared = Infradead: Quest Accept"] = {
68344,
},
["Infrared = Infradead: Quest Complete"] = {
68345,
},
["Infrared = Infradead: New Orc Scout from Gossip"] = {
68346,
},
["Evocazione: Trasporto del Laboratorio Automatizzato"] = {
68348,
},
["Capturing The Unknown: Remove See Invis 1"] = {
68349,
},
["Cast Venomhide Counter"] = {
68350,
},
["Serpente Crepuscolare del Profondo"] = {
68351,
},
["Evocazione: Tumulo Fertile"] = {
68353,
},
["Evocazione: Focus Tumulo Fertile"] = {
68354,
},
["Ondata del Nucleo"] = {
68356,
},
["Destroyed Vehicle Achievement"] = {
68357,
},
["Feed Meat Visual"] = {
68358,
95967,
},
["Feed Silithid Egg Visual"] = {
68359,
},
["Feed Silithid Meat Visual"] = {
68360,
},
["Driving Credit"] = {
68362,
68363,
68364,
68365,
},
["Bomb Credit"] = {
68366,
68367,
},
["Accensione Luci"] = {
68368,
},
["Evocazione: Nucleo di Azsharite"] = {
68370,
},
["Infrared = Infradead: Orc Scout on Despawn or Death"] = {
68371,
},
["Evocazione: Hobgoblin"] = {
68374,
},
["Spingimi"] = {
68375,
},
["Occhiali a Infrarossi"] = {
68376,
69303,
77396,
77397,
78049,
78050,
396079,
},
["Trasporto Bomba di Nitronite Gigante"] = {
68377,
},
["Core Delivery Quest Credit"] = {
68379,
},
["Surriscaldamento"] = {
68380,
69487,
69488,
86633,
214141,
218228,
218229,
220280,
298571,
299085,
373087,
373614,
375801,
375802,
408509,
412636,
426897,
466753,
1271177,
1271335,
},
["Evocazione: Cavalcatura Centauro Kolkar"] = {
68381,
},
["Evocazione: Centauro Kolkar"] = {
68382,
},
["Padrone Cavalca Centauro Kolkar"] = {
68383,
},
["Cavalca Centauro Kolkar"] = {
68384,
},
["Pianta Lancia"] = {
68385,
386825,
},
["Precious Cargo: Quest Accept"] = {
68386,
},
["Girocottero!"] = {
68387,
},
["Lancialame di Astranaar"] = {
68388,
},
["Periodic Overheat"] = {
68389,
},
["Immersione Scavaterra"] = {
68394,
},
["Instakill Dark Val'kyr"] = {
68400,
},
["Instakill Light Val'kyr"] = {
68401,
},
["Aura State Vulnerable"] = {
68402,
},
["Aura State Raid Encounter"] = {
68403,
},
["Meet Me Up Top: Quest Accept"] = {
68407,
},
["Warchief's Revenge: Quest Accept"] = {
68408,
},
["Warchief's Revenge: To the Wild Overlook Aura"] = {
68409,
},
["Assorbimento Elementale dell'Acqua"] = {
68411,
},
["Absorb Water Elemental Credit"] = {
68412,
},
["Spugna!"] = {
68413,
},
["Spear Kill Credit"] = {
68414,
},
["Rabbia Corrotta"] = {
68415,
},
["Wrapping Paper - Dummy Spell"] = {
68417,
},
["Empty Wrapper - Dummy Spell"] = {
68418,
},
["Absorb Water Elemental Channel"] = {
68419,
},
["Reazione Forzata Magram"] = {
68420,
},
["Meet Me Up Top: Quest Phase Controller Aura"] = {
68421,
},
["Evocazione: Signore dell'Acqua Cocente"] = {
68422,
},
["Portale di Wilfred"] = {
68424,
},
["Meet Me Up Top: Quest Complete"] = {
68425,
},
["Ciclone degli Elementi"] = {
68436,
},
["Warchief's Revenge: On Quest Abandon"] = {
68438,
},
["Warchief's Revenge: On NPC Goal Complete"] = {
68439,
},
["Inginocchiamento"] = {
68442,
101394,
114045,
115368,
120415,
125920,
142479,
152029,
153964,
185585,
194836,
216481,
234219,
234220,
234221,
311758,
312008,
313220,
317228,
317229,
325061,
343497,
343499,
350625,
350627,
429175,
1235420,
1264544,
1279134,
},
["Elusività Ebbra"] = {
68443,
101293,
127967,
},
["Spirito della Tempesta"] = {
68451,
363668,
364473,
411100,
},
["Spirito dei Mari"] = {
68452,
},
["Tremori del Cataclisma"] = {
68454,
},
["Reazione Forzata Gelkis"] = {
68455,
},
["Cannone del Forte"] = {
68458,
},
["Lurking Spider Forcecast"] = {
68468,
},
["Evocazione: Ragno Guardingo"] = {
68469,
},
["[ph] Looking for Love"] = {
68470,
68471,
},
["[ph] Perfume In Love"] = {
68472,
},
["Rimozione Lancia"] = {
68474,
71462,
117924,
295734,
295735,
330307,
401004,
401006,
401007,
401012,
401034,
404144,
406814,
},
["Reazione Forzata Gelkis 4"] = {
68475,
},
["Missione Maraudon Individua Invisibilità 1"] = {
68477,
},
["Aura Periodica Profumo"] = {
68478,
},
["Aura Periodica Colonia"] = {
68479,
},
["Fase - Missione Specifico per Zona 05"] = {
68480,
},
["Fase - Missione Specifico per Zona 06"] = {
68481,
},
["Fase - Missione Specifico per Zona 07"] = {
68482,
},
["Fase - Missione Specifico per Zona 08"] = {
68483,
},
["Warchief's Revenge: Rope Ladder A"] = {
68488,
},
["Warchief's Revenge: Rope Ladder B"] = {
68489,
},
["Distruzione Reliquie Corrotte"] = {
68490,
},
["Evocazione: Assassino Reietto"] = {
68491,
},
["Forcecast Summon Forsaken Assassin"] = {
68492,
},
["[ph] Exotic Perfume"] = {
68494,
},
["Minaccia Proiettile"] = {
68497,
},
["Decollo di OOX"] = {
68499,
},
["Intervento da tergo"] = {
68502,
},
["[ph] Exotic Cologne"] = {
68513,
},
["Scarabeo di Anub'arak Impresa 25"] = {
68515,
},
["[DND] Summon Bunny"] = {
68516,
},
["Domina Demone"] = {
68524,
},
["Ammaliamento Sire Azrethoc"] = {
68525,
},
["Immune al Profumo"] = {
68529,
},
["Immune all'Acqua di Colonia"] = {
68530,
},
["Cappello Magico Scuro"] = {
68531,
},
["Dressed to Impress Credit Force Cast"] = {
68536,
},
["Dressed to Impress Credit"] = {
68537,
},
["Dressed to Impress Force Cast Aura"] = {
68543,
},
["Grido di Sire Azrethoc"] = {
68545,
},
["Torcia dell'Ombra"] = {
68548,
232504,
},
["Effetto di Torcia dell'Ombra"] = {
68549,
},
["Dan's Clear Vehicle"] = {
68550,
},
["Scudo del Vendicatore di Dan"] = {
68551,
},
["Aura Cavalcatura di Karnum"] = {
68553,
},
["Evocazione: Cavalcatura di Karnum"] = {
68554,
},
["Barilotto Piazzato"] = {
68555,
},
["Padrone Cavalca Cavalcatura di Karnum"] = {
68556,
},
["Cavalca Cavalcatura di Karnum"] = {
68557,
},
["Gilneas - Quest - Abomination Kill Me"] = {
68558,
},
["Gilneas - Horrid Abomination Explosion"] = {
68560,
},
["Generic Dummy  - (Infinite) - LAB"] = {
68561,
},
["Lancio Mistura"] = {
68564,
338147,
338148,
},
["Impatto della Mistura"] = {
68568,
},
["Siren Kill Credit"] = {
68570,
},
["Cosmetic - Green Radiation (Whole Body)"] = {
68571,
},
["Vola verso Casa"] = {
68577,
},
["Forza della Segale"] = {
68578,
},
["Aura Bombardamento della Cavalcatura di Karnum"] = {
68579,
},
["Salto d'Energia 2"] = {
68583,
},
["Forcecast Energy Jump 2"] = {
68584,
},
["Esplosione del Gigante del Mare"] = {
68585,
},
["Profumo Attraente"] = {
68589,
68641,
237391,
242022,
1239302,
1239349,
},
["Difesa del Campione"] = {
68595,
},
["Gilneas - Quest - Save James"] = {
68596,
},
["Gilneas - Quest - Save Cynthia"] = {
68597,
},
["Gilneas - Quest - Save Ashley"] = {
68598,
},
["Vehicle Exit Dummy (Seat 2) - LAB"] = {
68599,
},
["Stendi il Macchinista"] = {
68600,
},
["Evocazione: Deflagrazione Arcana"] = {
68601,
},
["Aura di Deflagrazione Arcana"] = {
68603,
},
["Attivatore Deflagrazione Arcana"] = {
68606,
},
["Spruzzo di Profumo Attraente"] = {
68607,
},
["[DND] Summon Love is in the Air Add"] = {
68610,
},
["Puntamento Deflagrazione Arcana"] = {
68612,
},
["Goccia Concentrata di Acqua di Colonia Irresistibile"] = {
68614,
68934,
},
["Argent Raid - Spectator - Alliance Cheer"] = {
68616,
},
["Argent Raid - Spectator - Horde Cheer"] = {
68617,
},
["Rimozione Travestimento da Naga"] = {
68619,
},
["Maledizione dei Worgen"] = {
68630,
68631,
69123,
69587,
},
["Evocazione: Godfrey Personale"] = {
68632,
},
["Evocazione: Krennan Personale"] = {
68633,
},
["Evocazione: Mantogrigio Personale"] = {
68634,
},
["Forcecast Summon Personal Godfrey"] = {
68635,
},
["Forcecast Summon Personal Greymane"] = {
68636,
},
["Forcecast Summon Personal Krennan"] = {
68637,
},
["Fine Intro dei Worgen"] = {
68638,
68643,
},
["Forcecast Worgen Intro Completion"] = {
68639,
},
["Immunità a Incatenamento/Stordimento"] = {
68642,
},
["[DND] Love is in the Air Boss Validate Area"] = {
68644,
},
["Fire Puzzle Credit"] = {
68648,
},
["Frost Puzzle Credit"] = {
68649,
},
["Arcane Puzzle Credit"] = {
68650,
},
["Shadow Puzzle Credit"] = {
68651,
},
["Mucchio di Carne Mangiato"] = {
68654,
},
["Force Player to Get Rid of Meat"] = {
68655,
},
["Secret of Azsharite Kill Credit"] = {
68656,
},
["Lancio Spararete"] = {
68658,
},
["Folgorami"] = {
68661,
},
["Pistola Folgoratrice"] = {
68664,
80881,
},
["Destabilizzazione"] = {
68665,
123059,
132226,
157657,
163466,
263902,
334688,
334695,
351091,
351092,
352886,
359688,
369631,
369632,
372632,
394644,
394648,
408805,
413070,
1219731,
},
["Forcecast Energized"] = {
68666,
},
["Eruzione d'Adrenalina"] = {
68667,
344782,
1265359,
1265560,
},
["Chiamata Rinforzi"] = {
68668,
158701,
},
["Evocazione: Mazzuolatore"] = {
68673,
68674,
68679,
},
["Evocazione: Cercavento"] = {
68675,
},
["Ritorno all'Ordine"] = {
68676,
},
["Evocazione: Centauro Comandante"] = {
68677,
},
["Richiesta di Cure"] = {
68680,
},
["Arcane Puzzle Credit Forcecast"] = {
68681,
},
["Richiama Mastini d'Attacco"] = {
68682,
},
["Aura della Pietra del Gelo"] = {
68688,
},
["Aura Cavalca Cavalcatura di Jankie"] = {
68689,
},
["Aura della Pietra del Fuoco"] = {
68690,
},
["Aura della Pietra dell'Ombra"] = {
68691,
},
["Evocazione: Cavalcatura di Jankie"] = {
68693,
},
["Vedi Portale dell'Ombra"] = {
68694,
},
["Vedi Portale del Fuoco"] = {
68695,
},
["Vedi Portale del Gelo"] = {
68696,
},
["Portale del Gelo"] = {
68697,
},
["Portale del Fuoco"] = {
68698,
1301470,
},
["Padrone Cavalca Cavalcatura di Jankie"] = {
68700,
},
["Cavalca Cavalcatura di Jankie"] = {
68701,
},
["Odori Persistenti"] = {
68704,
},
["Azsharite Experiment 01 Kill Credit"] = {
68705,
},
["Melkins' Dummy"] = {
68706,
},
["Forcecast Cataclysm I"] = {
68709,
69027,
},
["Riduzionamento"] = {
68710,
},
["Reazione Forzata Magram 4"] = {
68713,
},
["Reazione Forzata Zona Magram"] = {
68714,
},
["Reazione Forzata Zona Magram 4"] = {
68715,
},
["Raffineria"] = {
68719,
68722,
},
["Cava"] = {
68720,
68723,
},
["Reazione Forzata Zona Gelkis"] = {
68724,
},
["Reazione Forzata Zona Gelkis 4"] = {
68725,
},
["In Sella a un Ratto"] = {
68726,
},
["Fretta"] = {
68728,
419748,
},
["Evocazione: Aura del Centauro"] = {
68729,
},
["Annegamento"] = {
68730,
89662,
235866,
241362,
264427,
428171,
},
["Rescue Drowning Victim Dummy"] = {
68731,
},
["Agogridon Kill Credit"] = {
68734,
},
["Salvataggio Sorvegliante Morente"] = {
68735,
},
["Salvataggio Miliziano Morente"] = {
68736,
},
["Save Drowning Militia Effect"] = {
68737,
68738,
},
["Drowning Militia Dummy"] = {
68739,
},
["Drowning Vehicle Exit Dummy"] = {
68740,
68741,
},
["Interact Dummy"] = {
68742,
68743,
142439,
443158,
1259454,
},
["Fall to Death Portal"] = {
68744,
},
["De-Riduzione"] = {
68745,
289571,
},
["Passo Pesante"] = {
68746,
144596,
315413,
388844,
388857,
466865,
469303,
1214690,
1237659,
},
["Giant Forcecast"] = {
68747,
},
["Forcecast Unleashed Magic"] = {
68748,
},
["Quest Phase 05"] = {
68750,
},
["[PH] Love is in the Air Boss Perfume Periodic"] = {
68751,
},
["Suona Campanello"] = {
68752,
},
["Buzzer Forcecast"] = {
68765,
},
["Aquilone dei Tuskarr"] = {
68767,
},
["Stallone Bianco Piccolo"] = {
68768,
},
["Raptor d'Avorio Piccolo"] = {
68769,
},
["Morte ad Agogridon (Completata)"] = {
68770,
},
["Forgiatura della Lama Congelata"] = {
68774,
},
["Ondata Gelida"] = {
68778,
405412,
405415,
405416,
},
["Elmo Vocale del Raptor"] = {
68779,
},
["Visione Congelata"] = {
68780,
68781,
},
["Forgiatura della Mazza Congelata"] = {
68785,
},
["Evocazione: Tuonassalto Rivendicata"] = {
68787,
},
["Lancio Saronite"] = {
68788,
68789,
1261281,
1261282,
1261286,
1261292,
1261294,
1261295,
1261299,
1261335,
1262049,
1272183,
1272761,
1272776,
1278303,
},
["Roccia di Saronite"] = {
68792,
68794,
68795,
},
["Flagello della Magia"] = {
68793,
},
["Player Opens Raptor Cage"] = {
68796,
},
["Soulguard Channel"] = {
68797,
},
["Goccia Concentrata di Profumo Attraente"] = {
68798,
68927,
},
["Lancio Profumo"] = {
68799,
450783,
450784,
450791,
},
["Contatore Alito del Drago"] = {
68800,
},
["Raptor Cage: Cue from Player"] = {
68801,
},
["Up, Up & Away!: Summon Sling Rocket - Character"] = {
68804,
},
["Razzofionda"] = {
68805,
},
["Up, Up & Away!: Force Cast from Rocket Sling"] = {
68806,
},
["Cucciolo di Tigre Spettrale"] = {
68810,
},
["Up, Up & Away!: Force Cast from Sling Rocket"] = {
68813,
},
["Up, Up & Away!: Quest Accept"] = {
68815,
},
["Periodically Spew Blood from Mouth"] = {
68816,
},
["Up, Up & Away!: Summon Sling Rocket - Trade Prince Gallywix"] = {
68817,
},
["Up, Up & Away!: Force Cast from Trade Prince Gallywix"] = {
68819,
},
["Pozzo delle Anime"] = {
68820,
68853,
68854,
68863,
158798,
167291,
167296,
167305,
182149,
195092,
203380,
206507,
206939,
208536,
208803,
227719,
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
["Reazione a Catena"] = {
68821,
195418,
195419,
278309,
278310,
},
["Cue from Rocket to Player"] = {
68822,
},
["Cue from Player to Raptors"] = {
68823,
},
["Orc Scout: Threat"] = {
68830,
},
["Soulguard Channel Beam02"] = {
68834,
},
["Totem Instabile delle Fiamme"] = {
68835,
},
["Cancel Player Vehicle Aura"] = {
68836,
},
["Soul Channeling Impact"] = {
68837,
},
["Warchief's Revenge: Rope Ladder A - Cover"] = {
68838,
},
["Corruzione Anima"] = {
68839,
200674,
296295,
387121,
387130,
392269,
392305,
},
["Warchief's Revenge: Rope Ladder B - Cover"] = {
68840,
},
["Lancio Acqua di Colonia"] = {
68841,
},
["Elementale Instabile Rilasciato!"] = {
68842,
68880,
68901,
68919,
},
["Castigo del Fuoco Instabile"] = {
68843,
},
["Periodically Play Attack Anim"] = {
68845,
},
["Trazione dell'Anima Corrotta"] = {
68846,
},
["Esplosione del Fuoco Instabile"] = {
68847,
},
["Stordimento da Atterramento"] = {
68848,
318834,
412571,
412572,
412573,
456598,
459258,
464209,
464765,
1213820,
1226807,
1264166,
1276838,
1277454,
},
["Peone Postino"] = {
68850,
},
["Peone Mercante"] = {
68851,
},
["Visuale Anima Pozzo delle Anime"] = {
68855,
126262,
200521,
},
["Summon Mini Elemental - Fire"] = {
68856,
},
["Effetto Visuale Periodico Pozzo delle Anime"] = {
68857,
68859,
68860,
200522,
200523,
200524,
},
["Visuale Esilio Viola"] = {
68862,
},
["Ricucitura"] = {
68864,
239197,
},
["Accensione Candela"] = {
68865,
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
448620,
1266697,
},
["Tempesta dell'Anima"] = {
68870,
68872,
68886,
68896,
68897,
68898,
68904,
68905,
68906,
68907,
68921,
68925,
69008,
330716,
330720,
341913,
341914,
357986,
357987,
1303552,
1303554,
1303555,
},
["Anime Lamentose"] = {
68871,
68873,
68875,
68876,
68899,
68912,
236072,
236075,
242609,
},
["Totem Instabile del Flusso Vitale"] = {
68874,
},
["Summon Mini Elemental - Air"] = {
68877,
},
["Summon Mini Elemental - Water"] = {
68878,
},
["Castigo dell'Acqua Instabile"] = {
68879,
},
["Esplosione dell'Acqua Instabile"] = {
68881,
},
["Silenzio, Sciocchi!"] = {
68884,
},
["Urlo del Moicano"] = {
68885,
},
["Evocazione: Moicano Elfo della Notte"] = {
68887,
},
["Totem Instabile della Pelle di Pietra"] = {
68891,
},
["Limite Moicano"] = {
68892,
},
["Summon Mini Elemental - Earth"] = {
68894,
},
["Castigo della Terra Instabile"] = {
68900,
},
["Esplosione della Terra Instabile"] = {
68902,
},
["Raduna Cavallo"] = {
68903,
},
["Lega Cavallo"] = {
68908,
},
["Totem Instabile dell'Ira dell'Aria"] = {
68910,
},
["Evocazione: Gurgll"] = {
68911,
},
["Castigo dell'Aria Instabile"] = {
68915,
},
["Mountain Horse Dummy"] = {
68916,
},
["Mountain Horse Credit"] = {
68917,
},
["Forcecast Player to Taunt Bulldozer"] = {
68918,
},
["Capturing The Unknown: See Invis Area Master"] = {
68920,
},
["Esplosione d'Aria Instabile"] = {
68922,
},
["Margene Arrabbiata"] = {
68923,
},
["Trasformazione Druido"] = {
68929,
226046,
},
["Progenie di Onyxia"] = {
68930,
},
["Attivatore Periodico Trasformazione Druido"] = {
68931,
68977,
},
["Totem dell'Ira dell'Aria"] = {
68933,
},
["It's A Town-In-A-Box: Town-In-A-Box Plunger - Effect 1"] = {
68935,
},
["Capturing The Unknown: Remove See Invis 2"] = {
68936,
},
["Capturing The Unknown: Remove See Invis 4"] = {
68937,
},
["It's A Town-In-A-Box: Town-In-A-Box Plunger - Cover"] = {
68938,
},
["Anime Sguinzagliate"] = {
68939,
68967,
68979,
},
["Canalizzazione della Fune"] = {
68940,
108102,
},
["Capturing The Unknown: Remove See Invis 3"] = {
68943,
},
["Bulldozer Exorcism Kill Credit"] = {
68944,
},
["Ritorno all'Accampamento"] = {
68945,
},
["Acqua di Colonia Irresistibile"] = {
68946,
68947,
},
["Spruzzo di Acqua di Colonia Irresistibile"] = {
68948,
},
["Cataclysm Forcecast"] = {
68954,
},
["Reazione Instabile"] = {
68957,
181365,
181370,
181371,
240884,
252172,
252174,
252185,
461763,
461766,
},
["Incendio dell'Arma"] = {
68959,
68960,
124086,
124090,
},
["[DND] Lingering Fumes Targetting (starter)"] = {
68965,
},
["[DND] Love is in the Air Boss Trigger Vial Bunny"] = {
68966,
},
["Evocazione: Guardia della Tana"] = {
68968,
},
["Argent Tournament Alliance Event Counter"] = {
68971,
},
["To The Cliffs: Quest Accept"] = {
68973,
},
["In Sella a Bastia"] = {
68974,
73531,
},
["Malevolenza"] = {
68975,
121580,
154439,
154440,
154442,
154922,
226447,
342377,
350427,
350469,
355151,
355166,
356521,
356523,
430014,
442708,
442726,
443371,
446285,
474724,
},
["Aberrazione"] = {
68976,
},
["Specializzazione: Scuoiatura"] = {
68978,
},
["Inverno Spietato"] = {
68981,
68983,
69780,
69781,
72259,
163326,
163327,
184637,
184639,
196770,
196771,
211793,
283559,
283560,
283561,
284349,
284352,
316794,
362542,
362543,
362545,
391934,
391946,
417338,
417350,
417411,
417416,
417419,
459189,
459190,
459191,
1233152,
1240264,
1240265,
1240266,
1243159,
},
["Detonazione Fantasma"] = {
68982,
},
["Evocazione: Costrutto Arcano"] = {
68990,
109367,
220981,
223651,
},
["Scatto Oscuro"] = {
68992,
149236,
149237,
149238,
149239,
149240,
160476,
160481,
160498,
197478,
197484,
279042,
1227558,
1238708,
1238709,
1255625,
1255626,
},
["Pozzo di Luce Instabile"] = {
68993,
},
["Scorticato Vivo"] = {
68995,
84560,
},
["Doppia Forma"] = {
68996,
},
["Luce Scatenata"] = {
68997,
68999,
177264,
264652,
264654,
334447,
},
["Caos Arcano"] = {
68998,
371688,
384249,
398939,
398940,
398977,
406854,
406858,
406859,
406860,
406862,
406864,
406865,
},
["Argent Tournament Horde Event Counter"] = {
69000,
},
["Draghetto di Onyxia"] = {
69002,
69004,
69005,
69006,
},
["[DND] Argent Tournament - Event Controller - Alliance"] = {
69003,
},
["[DND] Argent Tournament - Event Controller - Horde"] = {
69007,
},
["Sbarramento Esplosivo"] = {
69009,
69011,
69012,
69015,
69019,
69263,
79567,
79655,
432332,
432333,
432334,
432419,
433361,
1252410,
},
["Quasi Morto!"] = {
69010,
},
["Don't Go Into The Light!: Quest Complete"] = {
69013,
},
["Teletrasporto Cadavere"] = {
69016,
147534,
147536,
340847,
345378,
},
["Globo Esplosivo"] = {
69017,
219462,
219464,
240445,
243542,
249439,
},
["Don't Go Into The Light!: Summon Doc Zapnozzle"] = {
69018,
},
["Calcio Vigoroso"] = {
69021,
126277,
},
["Defibrillatore"] = {
69022,
},
["Anima Riflettente"] = {
69023,
69034,
69048,
69051,
},
["Rifiuto Tossico"] = {
69024,
70274,
83019,
315900,
315904,
316247,
316249,
316252,
316253,
},
["Eye of Frost Beam Dummy 02"] = {
69025,
},
["Eye of Frost Beam Dummy 03"] = {
69026,
},
["Confusione Tattica"] = {
69029,
},
["Val'kyr Target Search"] = {
69030,
},
["Aura Raggio Occhio del Gelo 01"] = {
69032,
},
["Aura Raggio Occhio del Gelo 02"] = {
69033,
},
["Aura Raggio Occhio del Gelo 03"] = {
69036,
},
["Evocazione: Val'kyr"] = {
69037,
71843,
71844,
84162,
198179,
198526,
198527,
198528,
198530,
274599,
355051,
459155,
459156,
459157,
459179,
},
["[DND] Love is in the Air Boss Trigger Vial Bunny B"] = {
69038,
},
["[DND] Holiday - Love is in the Air Boss - Bunny Lockdown"] = {
69039,
},
["Don't Go Into The Light!: Initial Placement Teleport"] = {
69040,
},
["Raffica di Razzi"] = {
69041,
72587,
81529,
84763,
87226,
121961,
153251,
153253,
176624,
188719,
197016,
197017,
212772,
223431,
223432,
271731,
271732,
271734,
271737,
271763,
280154,
286295,
294103,
294111,
294112,
294128,
301517,
301526,
301532,
301549,
301550,
439617,
439618,
439622,
466421,
466434,
466437,
466438,
470977,
470978,
472867,
473277,
473279,
473550,
473553,
473556,
473557,
473558,
474052,
474064,
1216113,
1216416,
1216417,
1216455,
1216460,
1216525,
1216526,
1216531,
1216661,
1220490,
1286917,
},
["Il Tempo è Denaro"] = {
69042,
1225537,
1225540,
1225542,
},
["Don't Go Into The Light!: Despawn Doc Zapnozzle"] = {
69043,
},
["Ottimi Affari"] = {
69044,
},
["Specializzazione: Alchimia"] = {
69045,
},
["Richiamo Hobgoblin"] = {
69046,
77534,
},
["Travestimento da Ambasciatore"] = {
69054,
},
["Taglio d'Ossa"] = {
69055,
85736,
},
["Manto delle Rune"] = {
69056,
},
["Cimitero di Aculei Ossei"] = {
69057,
73142,
165842,
273088,
273089,
273090,
},
["Dardo d'Ombrogelo"] = {
69058,
1294811,
1294815,
},
["Amico degli Zannanera"] = {
69059,
},
["Cancel Friend Aura"] = {
69064,
},
["Impalato"] = {
69065,
156743,
166765,
175020,
262285,
282772,
283073,
294571,
350940,
384260,
436348,
445864,
449857,
450172,
451572,
1253879,
1265842,
1266621,
},
["Tempesta d'Ossa"] = {
69075,
69076,
170775,
194844,
196528,
196545,
264700,
273384,
285267,
285268,
285269,
300667,
306141,
306513,
315178,
315180,
315543,
320196,
320197,
329865,
331223,
331224,
332567,
343411,
357480,
400413,
1256874,
1256876,
1305698,
1305699,
1305764,
1305765,
},
["Fase - Missione Specifico per Zona 09"] = {
69077,
},
["Fase - Missione Specifico per Zona 10"] = {
69078,
},
["Meet Me Up Top: Summon The Warchief"] = {
69079,
},
["Sventagliata d'Ossa"] = {
69080,
96871,
96874,
96875,
},
["Precious Cargo: Force Cast from Gyrochoppa"] = {
69081,
},
["Rimozione Essenza del Ghiaccio"] = {
69084,
},
["Don't Go Into The Light!: Force Cast from Doc to Character"] = {
69085,
},
["Don't Go Into The Light!: Dummy from Character to Geargrinder Fajardo"] = {
69086,
},
["Sfera di Ghiaccio"] = {
69090,
},
["Impulso di Ghiaccio"] = {
69091,
69092,
69099,
},
["Lancio Barilotto"] = {
69094,
329083,
},
["[DND] Argent Tournament - Event Controller Tirion - Alliance"] = {
69095,
},
["[DND] Argent Tournament - Event Controller Tirion - Horde"] = {
69096,
},
["[DND] Love is in the Air Boss Register Aggro"] = {
69097,
},
["[DND] Love is in the Air Boss Remove Aggro"] = {
69098,
},
["[DND] Love is in the Air Boss Trigger Add Spawn"] = {
69101,
},
["Evocazione: Sfera di Ghiaccio"] = {
69103,
69104,
},
["Visuale Orrore delle Anime"] = {
69105,
69663,
},
["Aura di Furia Omicida"] = {
69106,
77546,
},
["Killing Spree Invis Aura"] = {
69107,
},
["Scarica di Ghiaccio"] = {
69108,
206921,
213796,
213807,
},
["Ice Burst Target Search"] = {
69109,
69110,
},
["Sorvegliante Morente di Mantogrigio Salvato"] = {
69112,
},
["Attivatore Scarica delle Fiamme"] = {
69114,
},
["Idle .25 sec - Explode"] = {
69118,
},
["Idle .75 sec - Explode"] = {
69119,
69302,
},
["Idle 1 sec - Explode"] = {
69120,
71428,
},
["Idle .5 sec - Explode"] = {
69122,
69301,
},
["Oscurità Colante"] = {
69124,
},
["Morbo Gassoso"] = {
69125,
69126,
69152,
69154,
69157,
69159,
69161,
69162,
69163,
69164,
},
["Gelo del Trono"] = {
69127,
},
["Scoppio"] = {
69129,
173032,
193219,
},
["Debilitazione dell'Anima"] = {
69131,
},
["Letargia"] = {
69133,
81075,
138949,
181494,
181495,
243398,
248320,
265427,
287825,
326868,
},
["Barriera del Crepuscolo"] = {
69135,
1237105,
1252788,
1266578,
1287957,
},
["Spiteful Apparition Visual"] = {
69136,
69658,
},
["Evocazione: Malicion"] = {
69143,
},
["Canalizzazione del Fulmine"] = {
69149,
71043,
74742,
82872,
220594,
237593,
},
["Aura di Soffio di Ghiaccio"] = {
69150,
},
["Affondo Vigoroso"] = {
69155,
126955,
},
["Inala Morbo"] = {
69165,
},
["Morbo Inalato"] = {
69166,
},
["Potenza Empia"] = {
69167,
93686,
93730,
1250742,
},
["Aura di Scarica Ghiacciata"] = {
69170,
},
["Low Plague Blight Visual Cancel"] = {
69171,
},
["Marchio del Supremo"] = {
69172,
69189,
69190,
},
["Reflection Window Beam Visual"] = {
69174,
},
["Tendi Corda 01"] = {
69177,
},
["Evocazione: Kalecgos"] = {
69178,
98069,
98435,
98573,
99884,
},
["Punte di Ghiaccio"] = {
69184,
76876,
132980,
141416,
},
["Pistola a Rampino"] = {
69185,
181347,
181349,
181351,
181364,
181369,
181453,
182292,
182293,
182295,
182297,
182298,
182467,
182469,
182470,
182471,
182478,
182487,
182488,
182489,
182490,
182491,
182492,
182546,
182547,
182548,
182549,
182550,
182551,
182648,
182649,
182650,
182651,
182652,
182653,
182941,
182943,
183015,
214101,
215225,
215226,
215227,
215228,
232931,
324297,
324298,
347339,
},
["Corda Nera"] = {
69186,
},
["Armatura Gelida Chiodata"] = {
69187,
},
["Sono una Lancia"] = {
69191,
},
["Scarica Razzo"] = {
69192,
},
["Force Player to Tighten Grapple Cable"] = {
69194,
},
["Morbo Intenso"] = {
69195,
},
["In Magazzino"] = {
69196,
143975,
163149,
},
["Visuale Spirito Furente"] = {
69197,
69198,
},
["Attivazione Punte di Ghiaccio"] = {
69199,
},
["Spirito Furente"] = {
69200,
69201,
},
["Lente Criomatica 16"] = {
69202,
69230,
},
["Famiglio Addormentato"] = {
69204,
69205,
79328,
184620,
},
["Scala Edificio"] = {
69213,
69214,
69215,
},
["[DND] Holdiay - Love is in the Air - Boss - Table Appear"] = {
69216,
},
["Apertura Gabbia del Crepuscolo"] = {
69217,
},
["[DND] Holiday - Love is in the Air - Summon Table"] = {
69218,
},
["Twilight Prisoner: Dummy from Player"] = {
69219,
},
["Twilight Prisoner: Force Cast from Cage"] = {
69220,
},
["Evocazione: Riflessi"] = {
69223,
},
["Force Player to Tower 01"] = {
69224,
},
["Force Player to Tower 02"] = {
69225,
},
["Force Player to Tower 03"] = {
69226,
},
["Detonazione Gelida"] = {
69232,
69233,
69238,
71376,
71377,
71380,
160085,
160089,
160090,
216296,
216304,
394705,
394706,
1271074,
},
["Camera Shake - Tremor"] = {
69235,
155371,
},
["Aura di Visione di Thrall 00"] = {
69236,
},
["Gas Vile"] = {
69240,
69244,
69248,
71307,
72270,
72272,
72274,
72276,
212338,
282161,
318913,
318919,
323750,
},
["Grido dell'Anima"] = {
69242,
},
["Creazione Granata Moicana"] = {
69243,
},
["Calaverna"] = {
69245,
69246,
312839,
},
["Teletrasporto della Visione di Thrall"] = {
69247,
},
["Tendi Corda 02"] = {
69249,
},
["Force Player to Launch Grapple Sequence"] = {
69250,
},
["Maledizione del Padrone Worgen"] = {
69251,
},
["Evocazione: Scintille"] = {
69253,
237040,
237041,
237042,
237043,
237044,
},
["Viaggio in Carrozza"] = {
69254,
317513,
},
["Evocazione: Cavallo di Montagna Rapido"] = {
69255,
},
["Forcecast Summon Swift Mountain Horse"] = {
69256,
},
["Gilneas Test Telescope"] = {
69257,
},
["Forcecast Gilneas Telescope"] = {
69258,
},
["Aura di Visione di Thrall 02"] = {
69259,
},
["Aura di Visione di Thrall 01"] = {
69260,
},
["Rifornimenti Militari"] = {
69261,
},
["Riparo Rifornimenti Militari"] = {
69262,
},
["Arma Esplosivi"] = {
69265,
},
["Evocazione: Visione Veicolo"] = {
69266,
77379,
},
["Force Master Ride Bunny"] = {
69267,
77418,
},
["Stringa Aura di Visione"] = {
69268,
77405,
},
["Lingua: Goblin"] = {
69269,
},
["Lingua: Gilneano"] = {
69270,
},
["Teletrasporto di Ritorno della Visione di Thrall"] = {
69271,
},
["Prepara Paracadute"] = {
69272,
},
["Marchio di Zannabrina"] = {
69275,
},
["Spora di Gas"] = {
69278,
69279,
},
["Carica del Mortaio"] = {
69280,
},
["Impatto del Mortaio"] = {
69281,
},
["Geronimo!"] = {
69282,
},
["Non entrare nella Luce!: Maestro"] = {
69283,
},
["Raggio Invisibile"] = {
69289,
86341,
86424,
86822,
91553,
93476,
},
["Vaccinato"] = {
69291,
81227,
403021,
},
["Player AI Cast Beam"] = {
69292,
},
["Salto dalla Torre"] = {
69295,
},
["Invasion Camera"] = {
69296,
69297,
},
["Annulla Resistente al Morbo"] = {
69298,
},
["Frozen Prison Shatter"] = {
69299,
},
["Rendi Lucius Vulnerabile"] = {
69300,
},
["Master Send Event 01"] = {
69306,
},
["Send Event 01"] = {
69307,
},
["Evocazione: P.E. Parancus"] = {
69309,
69598,
88384,
},
["Bengala di Segnalazione della Squadra Gob"] = {
69310,
},
["Evocazione: Asdrubal"] = {
69311,
69596,
88382,
},
["Evocazione: Tripla G"] = {
69312,
69597,
88383,
156846,
245677,
},
["Evocazione: Murlock"] = {
69313,
69595,
88380,
},
["Evocazione: Schiaffo"] = {
69314,
69594,
88381,
157191,
245931,
},
["Muori in un Fuoco"] = {
69315,
},
["Grit: Rifle Ready"] = {
69317,
88397,
},
["Grit: Rifle Unready"] = {
69318,
88396,
},
["Salute Dimezzata"] = {
69319,
},
["Patch: Rifle Ready"] = {
69320,
88390,
},
["Patch: Rifle Unready"] = {
69321,
88389,
},
["Gob Squad: Rifle Hold"] = {
69322,
88403,
},
["Gob Squad: Rifle Unready"] = {
69323,
88402,
},
["Forma Spirituale"] = {
69324,
96568,
96642,
180665,
180822,
349869,
352446,
352749,
353232,
355708,
355789,
360799,
360907,
},
["Distruzione Cocente"] = {
69325,
69326,
371034,
},
["Maestro Invia Evento 02"] = {
69331,
},
["Invia Evento 02"] = {
69332,
},
["Invia Evento 03"] = {
69333,
},
["Invia Evento 04"] = {
69334,
},
["Invia Evento 05"] = {
69335,
},
["Ignora Incantesimo Squadra Gob"] = {
69336,
},
["Maestro Invia Evento 03"] = {
69337,
},
["Maestro Invia Evento 04"] = {
69338,
},
["Maestro Invia Evento 05"] = {
69339,
},
["Evocazione: Spirito dell'Aquila"] = {
69340,
},
["Barca dell'Amore"] = {
69341,
227150,
227155,
394194,
},
["Invia Evento 06"] = {
69343,
},
["Maestro Invia Evento 06"] = {
69344,
},
["Canale di Thrall"] = {
69345,
},
["Random Idle Trigger"] = {
69346,
88387,
},
["Potenza Negromantica"] = {
69347,
69753,
},
["\"Go For Cover\" Trigger"] = {
69348,
88400,
},
["\"Fall In\" Trigger"] = {
69349,
88404,
},
["Romantico"] = {
69352,
},
["Al Riparo!"] = {
69353,
88379,
184238,
190739,
1270561,
},
["Focalizzazione!"] = {
69354,
88843,
},
["Bomba Pronta"] = {
69356,
},
["Granata di Azsharite"] = {
69368,
88408,
},
["Evocazione: Barca dell'Amore"] = {
69371,
70846,
70863,
},
["Scelta della Strada"] = {
69372,
},
["Parabola Infuocata"] = {
69375,
88392,
},
["Proiettile Fumogeno"] = {
69376,
88385,
},
["Benedizione dei Re Dimenticati"] = {
69378,
72586,
},
["Random Agro Trigger"] = {
69379,
88388,
},
["Ticker Bomb Event Trigger"] = {
69380,
},
["Favore della Luce"] = {
69382,
166781,
},
["Fame Oscura"] = {
69383,
69384,
217138,
},
["Pergamena Runica della Fermezza"] = {
69385,
},
["Tamburi dei Re Dimenticati"] = {
69386,
},
["Tamburi della Selva"] = {
69388,
78164,
},
["Evocazione: Lupo Spiritico"] = {
69390,
},
["Benedizione Oscura"] = {
69391,
76061,
150244,
150265,
},
["Tentacolo contro Grembul"] = {
69394,
},
["Draco di Onyxia"] = {
69395,
},
["Cavalca Tentacolo A"] = {
69396,
},
["Squarcio dell'Anima"] = {
69397,
69398,
190670,
220893,
330880,
410598,
410615,
410616,
},
["Detonazione dell'Incenerimento"] = {
69401,
69402,
70174,
70175,
202290,
233220,
254256,
270370,
423467,
},
["Cavalca Tentacolo B"] = {
69407,
},
["Tentacolo contro Belindah"] = {
69408,
},
["Mietitura dell'Anima"] = {
69409,
69410,
154514,
160674,
288311,
303909,
343294,
343295,
362771,
362772,
362773,
362774,
362775,
362777,
448229,
459495,
459496,
469180,
1241521,
},
["Evocazione: Attaccante Naga"] = {
69411,
},
["Frantumazione Abissale"] = {
69412,
182289,
185764,
206886,
206887,
238648,
238649,
251969,
251971,
314943,
1246803,
},
["Respinta del Tentacolo"] = {
69414,
84566,
},
["Schiaffo del Tentacolo"] = {
69415,
175619,
228731,
231295,
231296,
231298,
245005,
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
["Pietra Runica Esplosiva"] = {
69417,
392393,
},
["Aura dei Resti della Pietra Runica"] = {
69418,
},
["Evocazione: Tuonassalto Rinforzata"] = {
69419,
},
["Spitelash Runestone Credit"] = {
69432,
},
["Usa Catapulta dei Reietti"] = {
69434,
},
["Cuore di Arkkoroc"] = {
69437,
},
["Soddisfazione Campione"] = {
69438,
},
["Annulla Trasporto Cuore di Arkkoroc"] = {
69440,
},
["Spruzzo di Profumo"] = {
69445,
},
["Cucciolo di Segugio del Nucleo"] = {
69452,
},
["Percussione Tamburo"] = {
69453,
},
["Soggiogamento"] = {
69456,
77653,
248040,
254731,
310586,
311775,
311848,
330931,
330938,
330948,
1239762,
1255671,
1255672,
},
["Player Cast Tentacle Summon"] = {
69457,
},
["Evocazione: Tentacolo"] = {
69459,
104972,
105535,
},
["Player Ride Tentacle"] = {
69460,
},
["Creazione Spina Impalante"] = {
69465,
},
["Risucchio del Calore"] = {
69470,
69471,
},
["Impatto della Spina Impalante"] = {
69481,
},
["Regolamento di Conti Oscuro"] = {
69482,
69483,
},
["Fase - Missione Specifico per Zona 11"] = {
69484,
},
["Fase - Missione Specifico per Zona 12"] = {
69485,
},
["Fase - Missione Specifico per Zona 13"] = {
69486,
},
["Campione di Cioccolato"] = {
69489,
},
["Aura di Oscurità"] = {
69490,
69491,
71110,
93717,
93718,
93719,
},
["Cosmetic - Billowing Smoke Cloud"] = {
69494,
},
["Collezionista Ammaliante"] = {
69510,
},
["Amuleto Fortunato"] = {
69511,
},
["Loaned Flying Mound Linked Aura (DND)"] = {
69512,
},
["Final Confrontation: Out of Bounds Exit Controller"] = {
69513,
},
["Evocazione: Non Morto"] = {
69516,
},
["Incantesimo Entrata Tentacolo"] = {
69518,
},
["Saronite"] = {
69521,
},
["Summon Submerge Bunny"] = {
69522,
},
["Ride Submerge Bunny"] = {
69523,
},
["Submerge Bunny Phase - Alliance"] = {
69524,
},
["Dardo d'Ombra Potenziato"] = {
69528,
},
["Tributo degli Elfi del Sangue a Grommash"] = {
69530,
},
["Creazione Braccialetto Portafortuna Amoroso"] = {
69531,
},
["Tributo dei Draenei a Uther"] = {
69533,
},
["Evocazione: Cavalcatura"] = {
69534,
164049,
213960,
270237,
270239,
1220959,
},
["Cucciolo di Grifone"] = {
69535,
},
["Cucciolo di Viverna dei Venti"] = {
69536,
},
["Combinazione Piccola Melma"] = {
69537,
69538,
},
["Tigre Zipao"] = {
69539,
},
["Evocazione: Melma Grande"] = {
69540,
},
["Monaco Pandaren"] = {
69541,
69800,
},
["Trigger Throw Pants"] = {
69542,
},
["Trigger Throw Shirt"] = {
69543,
},
["Trigger Throw Unmentionables"] = {
69544,
},
["Man Down Trigger"] = {
69546,
},
["Trigger Throw Water"] = {
69548,
},
["Teletrasporto al Maestro"] = {
69550,
88378,
},
["Teleport to Master (Min Range)"] = {
69551,
},
["Combinazione Melma Grande"] = {
69552,
69553,
},
["Battito Maestro della Squadra Gob"] = {
69555,
88401,
},
["Attivatore Sparizione"] = {
69556,
88406,
128058,
},
["Despawn Trigger from Master"] = {
69557,
88405,
},
["Melma Instabile"] = {
69558,
},
["Spruzzo di Acqua di Colonia"] = {
69563,
},
["Badilato!"] = {
69572,
},
["Taglio Arcuato"] = {
69579,
},
["Carne Pustolosa"] = {
69581,
198547,
1242011,
},
["Teletrasporto: Valormok"] = {
69588,
},
["Evocazione: Immagine di Andorel"] = {
69589,
},
["Force Player to Summon Andorel"] = {
69590,
},
["Danni Magici Migliorati 222"] = {
69599,
},
["Lancio Pantaloni"] = {
69600,
},
["Lancio Innominabili"] = {
69601,
},
["Posizione Congelata"] = {
69609,
},
["Combinazione Beneficio Melma Grande"] = {
69610,
69611,
69617,
},
["Detonazione Superficie-Superficie"] = {
69612,
},
["Lancio Acqua"] = {
69614,
170668,
183769,
192336,
192337,
322891,
331255,
361921,
365330,
365433,
399513,
399682,
399683,
399686,
399698,
399703,
401112,
451050,
},
["Esplosione del Bombardamento"] = {
69618,
196034,
},
["Impatto Macigno"] = {
69620,
},
["Goblin Shatter Cue"] = {
69621,
},
["Player Voluntarily Ejects From Craft"] = {
69623,
},
["Evocazione: Sacerdote Aviotrasportato"] = {
69624,
},
["Sapore del Sangue"] = {
69634,
73858,
124318,
124326,
206333,
213738,
340682,
372011,
372012,
384665,
1285598,
},
["Aura dell'Estintore"] = {
69635,
},
["Genera Ghoul Furente"] = {
69636,
},
["Risen Witch Doctor Spawn"] = {
69639,
},
["Gryphon/Wyvern Pet - Mounting Check Aura"] = {
69641,
368791,
1310138,
1310261,
1310294,
},
["Attivatore Melma Instabile"] = {
69644,
},
["Risolutezza Disperata"] = {
69647,
},
["Reclama Aree Edificabili sulla Spiaggia"] = {
69648,
},
["Spruzzo d'Acqua (Personale)"] = {
69657,
188229,
},
["Evocation (Visual Only)"] = {
69659,
377714,
},
["Pece Ardente"] = {
69660,
70374,
70383,
70397,
70403,
71030,
71335,
71339,
122259,
148181,
148184,
148208,
155426,
191678,
191684,
191687,
205420,
206280,
206281,
206307,
206350,
206376,
215944,
215985,
266279,
266280,
266281,
377824,
377825,
1259257,
},
["Force Player to Summon Labgoblin"] = {
69661,
},
["Bucato di Aquanos"] = {
69664,
377715,
},
["Travestimento dei Predatori del Sole"] = {
69672,
70973,
70974,
},
["Travestimento del Patto d'Argento"] = {
69673,
70971,
70972,
},
["Infezione Mutata"] = {
69674,
69706,
70003,
70004,
70005,
70006,
70090,
},
["Cosmetic - Alpha State 50%"] = {
69676,
},
["Piccolo K.T."] = {
69677,
},
["Artiglieria Pesante"] = {
69678,
69679,
70609,
71371,
108010,
},
["Piccola Detonazione del Gelo"] = {
69681,
},
["Focus del Piccolo K.T."] = {
69682,
},
["Lil' K.T. Passive"] = {
69683,
},
["Phase Shift 1: Forlorn Ridge"] = {
69684,
},
["Forcecast Phase Shift 1: Forlorn Ridge"] = {
69685,
},
["Raptorsitter"] = {
69704,
},
["Sotto Zero"] = {
69705,
},
["Sguinzaglia Raptor"] = {
69707,
},
["Danni Magici Migliorati 250"] = {
69709,
},
["Mulgore Quilboar Cage Invisibility Cancel"] = {
69721,
},
["Creazione Antiche Lame Forgiate dai Draghi"] = {
69722,
},
["Lich Pet Aura OnKill"] = {
69731,
},
["Lich Pet Aura"] = {
69732,
},
["Cura Cauterizzante"] = {
69733,
69734,
284973,
285026,
405116,
},
["Lich Pet OnSummon"] = {
69735,
},
["Lich Pet Aura Remove"] = {
69736,
},
["Shiny Shard of the Scale - Equip Effect"] = {
69739,
},
["LTF"] = {
69743,
},
["Generatore del Campo di Invisibilità"] = {
69744,
135158,
},
["General Trigger 2 to Vehicle"] = {
69745,
},
["General Trigger 1 From Passenger 2"] = {
69748,
},
["Shiny Shard of the Scale Heal Targeter"] = {
69749,
},
["Melma Radiante Debole"] = {
69750,
69751,
},
["Individua Invisibilità Missione 3"] = {
69752,
69915,
73205,
75334,
77669,
77698,
77933,
78040,
79498,
82335,
83906,
85077,
88514,
88653,
88703,
90907,
92479,
92901,
97743,
100467,
},
["Purified Shard of the Scale Heal Targeter"] = {
69754,
},
["Purified Shard of the Scale - Equip Effect"] = {
69755,
},
["Imbracatura da Guerra"] = {
69756,
146989,
190732,
193918,
244142,
},
["Distintivo d'Encomio dei Figli di Hodir"] = {
69757,
},
["Melma Radiante"] = {
69760,
69761,
},
["Magia Svincolata"] = {
69762,
},
["Annulla Stordimento"] = {
69763,
69764,
69765,
70200,
},
["Instabilità"] = {
69766,
72059,
122928,
122930,
123697,
130078,
130977,
133096,
145951,
153714,
171937,
172383,
177051,
180456,
180603,
181362,
203027,
213670,
213673,
216472,
217705,
220156,
227250,
227251,
229971,
236496,
237720,
244638,
246892,
264869,
288014,
302210,
302216,
333558,
346296,
362447,
362584,
375509,
378125,
388631,
443847,
443854,
474006,
1228208,
1242994,
1256785,
1256786,
1273104,
1273124,
1273302,
1273303,
1290225,
1296702,
1303019,
1303027,
1303031,
},
["Evocazione: Muro di Ghiaccio"] = {
69767,
69768,
},
["Creazione Fuoco d'Artificio Perpetuo Viola"] = {
69773,
},
["Creazione Idolo di Ogre Scolpito"] = {
69777,
},
["Marea di Melma"] = {
69782,
69783,
69785,
69788,
69789,
69796,
69797,
69798,
69799,
69801,
69802,
},
["Distruzione Muro"] = {
69784,
70224,
70225,
137517,
},
["Terminale Sud della Razzovia verso Città Goblin"] = {
69791,
},
["Force Player Ride Submerge Bunny"] = {
69792,
},
["Force Cast Ride Gyrocopter"] = {
69793,
},
["Evocazione: Girocottero"] = {
69794,
92676,
93054,
157260,
157876,
276249,
277238,
280606,
299855,
383484,
383741,
},
["Attivatore Marea di Melma"] = {
69795,
},
["Twilight Dragon Trigger"] = {
69803,
},
["Forcecast Twilight Dragon Trigger"] = {
69804,
},
["Stendardo da Battaglia della Spaccacieli"] = {
69808,
},
["Stendardo da Battaglia Kor'kron"] = {
69809,
141394,
},
["Evocazione: uno Stendardo da Battaglia della Spaccacieli"] = {
69810,
},
["Evocazione: uno Stendardo da Battaglia Kor'kron"] = {
69811,
},
["Morte?"] = {
69812,
},
["Gas Fighter: Gas Stream"] = {
69813,
},
["Forcecast Fall to Death Port"] = {
69814,
},
["Evocazione: Ghoul Furente"] = {
69817,
69818,
},
["Evocazione: Kodo dei Campioni del Sole"] = {
69820,
},
["Gas Fighter: Gas Hose"] = {
69821,
},
["Cancel Fake Death"] = {
69825,
},
["Evocazione: Gran Kodo dei Campioni del Sole"] = {
69826,
},
["Imboscata dei Totem Truce!"] = {
69827,
69834,
},
["Clone delle Sale dei Riflessi"] = {
69828,
69837,
},
["Esplosione di Melma Instabile"] = {
69832,
69833,
69839,
},
["Evocazione: Abominio Goffo"] = {
69835,
},
["Evocazione: Taumaturgo Risorto"] = {
69836,
},
["Riforgiatura della Quel'Delar"] = {
69838,
},
["Evocazione: Esplosione di Melma Instabile"] = {
69840,
},
["Soffio di Fuocogelo"] = {
69841,
150101,
150102,
284911,
},
["Puntamento delle Sale dei Riflessi"] = {
69843,
},
["Vertex Color Rosso Brillante"] = {
69844,
},
["Trasformazione di Kalecgos in Kalec"] = {
69852,
234026,
},
["Malicion Kill Credit"] = {
69853,
},
["Evocazione: Crocolisco delle Paludi"] = {
69854,
},
["Cura Montanaro Ferito"] = {
69855,
},
["Provoca Arthas"] = {
69857,
},
["Stendardo di Koroth Abbattuto"] = {
69858,
},
["Crucible of Souls Visual"] = {
69859,
},
["Halls of Reflection Ghost Visual"] = {
69861,
},
["Esca d'Ombra"] = {
69862,
185385,
201885,
201892,
},
["Sotto l'Ombra Minacciosa"] = {
69863,
},
["Bocciolo delle Savane"] = {
69867,
},
["Ride Vehicle [TEST]"] = {
69870,
},
["Flusso della Piaga"] = {
69871,
},
["Forcecast Shadow Summoning"] = {
69872,
},
["Cosmetic - Combat Attack 1H (Impact)"] = {
69873,
},
["Rivendicato"] = {
69874,
},
["Warbringer NPC Appearance - Orgrimmar"] = {
69875,
},
["Alliance Brigadier General Transform (Stormwind)"] = {
69877,
},
["Evocazione: Vite"] = {
69878,
154810,
},
["Evocazione: Missile dell'Anima Piangente"] = {
69881,
},
["Consuma Ombra"] = {
69883,
},
["Aura di Consuma Ombra"] = {
69884,
},
["Indebolito"] = {
69885,
252730,
336060,
346361,
1221402,
},
["Salta sull'Unità"] = {
69886,
82435,
},
["Cancel Frost Credit Application"] = {
69888,
},
["Copia Arma (Nessuna Minaccia)"] = {
69891,
69893,
153698,
},
["Copia Arma Secondaria (Nessuna Minaccia)"] = {
69892,
69896,
},
["Lancio Manufatto Inestimabile"] = {
69897,
104959,
201175,
201176,
434659,
434661,
434662,
},
["Canale della Catena Arcana"] = {
69907,
},
["Suicide (No Log) - Halls of Reflection"] = {
69908,
},
["Tempra Quel'Delar"] = {
69922,
},
["Nonsense Trigger"] = {
69928,
88391,
},
["Flusso dello Spirito"] = {
69929,
258712,
},
["Assalto Bieco"] = {
69933,
},
["Forcecast Nonsense Trigger"] = {
69935,
},
["Visuale Immagine Speculare"] = {
69940,
},
["Phase Normal + Dungeon Encounter 1"] = {
69942,
108333,
},
["Forcecast Summon Gurgll"] = {
69943,
},
["Creazione Bengala di Segnalazione della Squadra Gob"] = {
69944,
},
["Forcecast Gob Squad Flare"] = {
69945,
},
["Evocazione: Girocottero Militare"] = {
69946,
},
["Evocazione: Roccetta Basaltica"] = {
69947,
},
["Forcecast Ruins of Nordressa Invs Update"] = {
69950,
},
["Battito del Cuore dell'Assistente Arcano"] = {
69951,
},
["Vedi Portale della Torre"] = {
69952,
93380,
},
["Portale della Torre"] = {
69953,
},
["Apertura Portale del Mago"] = {
69954,
168623,
196603,
},
["Sparizione Anime Piangenti"] = {
69955,
},
["Ritorno della Quel'Delar Temprata"] = {
69956,
},
["Glifo - Assalto del Flagello"] = {
69961,
},
["Evocazione: Quel'Delar Maligna"] = {
69966,
},
["Severità Necessaria - Evocazione: Squalo degli Spargifumo 000"] = {
69971,
},
["Severità Necessaria - Evocazione: Squalo degli Spargifumo 001"] = {
69976,
},
["Severità Necessaria - Evocazione: Squalo degli Spargifumo 002"] = {
69977,
},
["Severità Necessaria - Evocazione: Squalo degli Spargifumo 003"] = {
69978,
},
["Severità Necessaria - Evocazione: Squalo degli Spargifumo 004"] = {
69979,
},
["Severità Necessaria - Evocazione: Squalo degli Spargifumo 005"] = {
69980,
},
["Severità Necessaria - Evocazione: Squalo degli Spargifumo 006"] = {
69981,
},
["Severità Necessaria - Evocazione: Squalo degli Spargifumo 007"] = {
69982,
},
["Necessary Roughness: Despawn Summoned Steamwheedle Sharks"] = {
69987,
},
["Fourth and Goal: Deathwing Sound 4"] = {
69988,
},
["Necessary Roughness: On Quest Aura"] = {
69990,
},
["Trolling for Information: Troll Trigger Aura"] = {
69991,
},
["Lancio Pallabomba"] = {
69992,
69993,
256213,
256214,
269493,
269496,
},
["Acume"] = {
69994,
429007,
444109,
453445,
},
["Trolling for Information: Frostmane Soothsayer Speech Trigger"] = {
69995,
},
["Pergamena Runica dell'Acume"] = {
69996,
},
["Proc Colpo Verde Abominio"] = {
70001,
},
["Effetto Colpo Verde Abominio"] = {
70002,
},
["Soothsayer Kill Credit SE"] = {
70007,
},
["Soothsayer Kill Credit SW"] = {
70008,
},
["Soothsayer Kill Credit W"] = {
70009,
},
["Consegna Armi Confiscate"] = {
70011,
},
["Redento"] = {
70012,
290792,
},
["Costrizione di Quel'Delar"] = {
70013,
},
["Necessary Roughness: Summon Bilgewater Buccaneer"] = {
70015,
},
["Fuoco del Cannoniere"] = {
70017,
70021,
70246,
110254,
110255,
},
["Ridimensiona la Collina"] = {
70018,
70019,
70020,
70024,
70025,
70026,
},
["Visuale Puntamento Bomba del Gelo"] = {
70022,
},
["Squalama"] = {
70027,
},
["Preparare i Bagagli - Completamento Missione"] = {
70032,
},
["Pack Your Bags: Summon Milo's Gyrocopter"] = {
70035,
},
["Usa Girocottero di Milo"] = {
70036,
},
["Grande Imbracatura da Guerra"] = {
70038,
},
["See Coldridge Tunnel Rocks - See Quest Invis 1"] = {
70042,
},
["See Milo Geartwinge - See Quest Invis 2"] = {
70044,
},
["Milo Geartwinge Invisibility - Quest Invis 2"] = {
70045,
},
["A Trip to Ironforge - Quest Complete"] = {
70046,
},
["Follow That Gyro-Copter - Quest Start"] = {
70047,
},
["[DND] Lich Pet"] = {
70049,
70050,
},
["Calcia Pallabomba"] = {
70051,
70052,
},
["Rinascita del Campione"] = {
70053,
},
["ID Fazione: Orda"] = {
70056,
70059,
70060,
},
["ID Fazione: Alleanza"] = {
70057,
70058,
70061,
1219330,
},
["Fourth And Goal: Signal Back to Shredder"] = {
70062,
},
["Furia di Gelidanima"] = {
70063,
72350,
72351,
},
["Uccisione Rovo"] = {
70064,
},
["Evocazione: Tentacolo Rovotagliente"] = {
70066,
},
["Attivatore Periodico Marea di Melma"] = {
70069,
},
["Trolling for Information: Quest Complete"] = {
70071,
},
["Trolling for Information: Quest Start"] = {
70072,
},
["Spruzzo Chimico"] = {
70074,
227376,
452160,
},
["Fourth and Goal: Summon Bilgewater Buccaneer"] = {
70075,
},
["Carezza della Morte"] = {
70078,
195292,
282128,
285213,
288415,
290540,
290557,
391877,
391885,
},
["Annullamento Attivatore Periodico Marea di Melma"] = {
70079,
},
["Ciclone di Fuoco"] = {
70085,
87508,
237591,
428986,
},
["Fourth and Goal: Cat's Mark Aura & Invis"] = {
70086,
},
["Imposta Salute (100%)"] = {
70088,
},
["Non Morte"] = {
70089,
444633,
444634,
},
["Effetto Ciclone di Fuoco"] = {
70091,
},
["Attivatore Schiavo"] = {
70098,
},
["Aura Attivatore Schiavo"] = {
70099,
},
["Slave Formation Trigger"] = {
70100,
},
["Evocazione: Ciclone di Fuoco"] = {
70101,
},
["Fire Cyclone Fear"] = {
70102,
},
["Teletrasporto: Nave Nemica"] = {
70104,
},
["Fase - Missione Specifico per Zona 05 - BS"] = {
70105,
},
["Freddo nelle Ossa"] = {
70106,
137085,
144216,
200202,
210268,
342736,
342744,
386855,
},
["Gelo Permanente"] = {
70107,
70109,
170225,
170293,
370898,
381773,
431145,
},
["Acid Ground Cloud Visual (Purple)"] = {
70108,
},
["Effetto Script Bacio della Signora"] = {
70110,
},
["Dusty Aura"] = {
70111,
},
["Permanent Feign Death (On Fire)"] = {
70112,
},
["Sprint - No Visual"] = {
70113,
314103,
},
["Aura di Minaccia 1%"] = {
70115,
74500,
79233,
},
["Presa Gelida"] = {
70117,
70122,
160332,
},
["Controllo Assenti"] = {
70119,
},
["Sul Ponte della Spaccacieli"] = {
70120,
},
["Sul Ponte del Martello di Orgrim"] = {
70121,
},
["Freddo Feroce"] = {
70123,
},
["Caccia alla Giraffa"] = {
70124,
},
["Faro del Gelo"] = {
70126,
92307,
},
["Folata Mistica"] = {
70127,
70128,
},
["Caccia alla Preda"] = {
70129,
334610,
383693,
},
["Tormenta Potenziata"] = {
70130,
70131,
70132,
},
["Lama Avvelenata"] = {
70133,
164460,
170689,
177940,
177943,
412236,
412245,
},
["Vehicle Test"] = {
70143,
},
["Class Credit Effect"] = {
70146,
},
["Dun Morogh - Coldridge Valley - Class Credit Periodic"] = {
70147,
},
["Dun Morogh - Coldridge Valley - Class Credit Forcecast"] = {
70148,
},
["Player Opens Bristleback Cage"] = {
70149,
},
["Lancio Torcia (Attacco 1 Mano)"] = {
70152,
124200,
},
["Cinghiale da Guerra Cavalcabile"] = {
70154,
},
["Soffia Corno della Sfida"] = {
70155,
},
["Evocazione: Piromane Mantotergo"] = {
70156,
},
["Bottiglia Verde"] = {
70158,
71630,
71702,
71826,
},
["Bottiglia Arancione"] = {
70160,
71627,
71703,
71827,
},
["DIFESA MINORE"] = {
70163,
},
["Evocazione: Cinghiale d'Assalto Mantotergo"] = {
70165,
},
["Muro Protettivo Impenetrabile"] = {
70166,
},
["Force Player to Summon Boar"] = {
70167,
},
["Spruzzo di Vomito"] = {
70169,
70176,
},
["Polvere DND"] = {
70179,
},
["Friendly NPC Defensive Spell"] = {
70187,
},
["Analisi della Fragranza dell'Aria"] = {
70192,
},
["Quel'Delar Phase Shift"] = {
70193,
},
["Vincolo Oscuro"] = {
70194,
139358,
180796,
246943,
246944,
246945,
274646,
329326,
329431,
440031,
443532,
},
["Buco Portatile"] = {
70195,
},
["Lancia Impalante"] = {
70196,
71443,
122220,
122224,
126415,
191927,
191946,
191975,
191977,
192094,
193183,
268796,
1302943,
1302944,
1302945,
1302946,
1302948,
},
["447: Force Cast Overloaded Generator Master"] = {
70197,
},
["447: Summon Overloaded Generator"] = {
70198,
},
["Ritirata Accecante"] = {
70199,
},
["Val'kyr"] = {
70203,
126695,
278107,
},
["Doma Cinghiale"] = {
70214,
},
["Dilatazione Gassosa"] = {
70215,
70672,
},
["Tame Boar Trigger"] = {
70216,
},
["Stordimento Doma Cinghiale"] = {
70217,
},
["Rete per Cinghiali"] = {
70218,
},
["Puntamento in Mischia"] = {
70219,
70222,
70294,
70295,
},
["447: Despawn Overloaded Generator"] = {
70220,
},
["Evocazione: Cinghiale Chiomaguzza"] = {
70221,
},
["447: Overloaded Generator Master"] = {
70223,
},
["447: Overloaded Generator Visual"] = {
70226,
},
["Sangue Potenziato"] = {
70227,
70232,
70304,
70320,
70711,
141484,
141504,
},
["Profumo \"Vittoria\""] = {
70233,
},
["Profumo \"Incantatrice\""] = {
70234,
},
["Profumo \"Per Sempre\""] = {
70235,
},
["447: Stove Leak Visual"] = {
70236,
},
["447: Force Cast Stove Leak Master"] = {
70238,
},
["447: Stove Leak Master"] = {
70239,
},
["447: Despawn Stove Leak"] = {
70240,
},
["447: Summon Stove Leak"] = {
70241,
},
["Colonia \"Bravado\""] = {
70242,
},
["Colonia \"Maliziosa\""] = {
70243,
},
["Colonia \"Erudizione Magica\""] = {
70244,
},
["447: Force Cast Smoldering Precast Bed Master"] = {
70245,
},
["447: Smoldering Bed Master"] = {
70247,
},
["447: Despawn Smoldering Bed"] = {
70248,
},
["447: Summon Smoldering Bed"] = {
70249,
},
["447: Smoldering Bed Visual"] = {
70250,
},
["447: Smoldering Bed Precast Master"] = {
70251,
},
["447: Summon Gasbot"] = {
70252,
},
["447: AICast Gasbot Master"] = {
70253,
},
["447: Gasbot Master"] = {
70254,
},
["447: Despawn Gasbot"] = {
70255,
},
["447: Gasbot Gas Stream"] = {
70256,
},
["447: Gasbot Explosion"] = {
70259,
},
["447: Gasbot Scriptcast to Character"] = {
70260,
},
["Validazione"] = {
70261,
70364,
70505,
73301,
73328,
73329,
},
["447: Explosion + Fire"] = {
70262,
},
["Cattura della Bandiera"] = {
70263,
70365,
70506,
401576,
},
["Thalorien Dawnseeker Credit"] = {
70265,
},
["Provoca Ghoul Invasori"] = {
70266,
},
["Provoca Incursori delle Cripte"] = {
70267,
},
["447: Claims Adjuster Quest Invis 1"] = {
70268,
},
["Mantello di Catenaccio"] = {
70287,
},
["Effetto Aumento di Livello - Rosso"] = {
70288,
},
["Trappola del Teppista delle Industrie F.lli Corona"] = {
70289,
},
["Chiamata del Teppista delle Industrie F.lli Corona"] = {
70290,
},
["Gelalama"] = {
70291,
70305,
70306,
71323,
71325,
},
["Assalto Glaciale"] = {
70292,
71316,
279854,
279855,
279856,
378947,
379024,
379029,
},
["Controllo del Globo - Attivazione"] = {
70293,
},
["Catturato!"] = {
70296,
70344,
70355,
248883,
352160,
353109,
353229,
353480,
370823,
1214221,
1224385,
},
["Difesa del Punto"] = {
70297,
73321,
350088,
350153,
362482,
},
["Whirlwind Visual (Quel'Delar)"] = {
70300,
},
["Evocazione: Alleanza"] = {
70301,
180924,
181906,
181909,
},
["Fango Accecante"] = {
70302,
},
["Attaccami"] = {
70303,
73317,
115532,
116344,
116418,
116458,
136411,
183507,
211013,
234280,
240004,
},
["Evocazione: 4 Alleanza"] = {
70307,
},
["Trasformazione Mutata"] = {
70308,
70311,
70402,
70405,
71503,
},
["Lancio Squartante"] = {
70309,
174500,
204201,
204207,
204209,
214433,
},
["Horde Defense Credit"] = {
70310,
},
["Ricattura"] = {
70312,
70315,
},
["Gabbia Cerebrale"] = {
70313,
},
["Vai Via"] = {
70314,
73316,
},
["Life Savings: Hand Over the Keys"] = {
70318,
},
["Life Savings: Force Cast Summon the Hot Rod"] = {
70319,
},
["Life Savings: Summon the Hot Rod"] = {
70321,
},
["Life Savings: Hot Rod Skid"] = {
70325,
},
["Life Savings: Hot Rod - Knockback Trigger"] = {
70329,
},
["Life Savings: Hot Rod - Knockback"] = {
70330,
},
["Piaga Necrotica"] = {
70337,
70338,
},
["Friendly Boss Damage Mod"] = {
70339,
},
["Furia del Leone"] = {
70340,
},
["Pozzanghera di Melma"] = {
70341,
70342,
70343,
70346,
160343,
160348,
221115,
221116,
221119,
221121,
331083,
},
["Accumulatore Crescita"] = {
70345,
91861,
94639,
119937,
143463,
},
["Zaino Razzo Usabile"] = {
70348,
},
["Evocazione: Barile"] = {
70349,
122167,
262672,
369354,
},
["Portatore del Barile"] = {
70350,
},
["Esperimento Instabile"] = {
70351,
},
["Variabile della Melma"] = {
70352,
},
["Variabile del Gas"] = {
70353,
},
["Salvataggio Abitante Schiavizzato"] = {
70354,
},
["Effetto dello Sputo di Fuoco"] = {
70357,
},
["Evocazione: Braccianti Ghoul"] = {
70358,
70359,
},
["Divora Melma"] = {
70360,
},
["Forgia di Mograine"] = {
70366,
},
["Fiamma di Forgia Blu"] = {
70367,
},
["Underwater Walking Effect"] = {
70368,
},
["Evocazione: Orrore Abominevole"] = {
70372,
191759,
},
["Potenza Prosciugata Veicolo Abominio"] = {
70385,
},
["Life Savings: Rope Ladder - Cover"] = {
70389,
},
["Life Savings: Rope Ladder"] = {
70390,
},
["Marchio Nero"] = {
70392,
142037,
257004,
257005,
},
["Fendente del Ghoul"] = {
70396,
},
["Corruzione dell'Invocatore Infernale"] = {
70401,
70424,
},
["Coccarda d'Eccellenza"] = {
70404,
72968,
},
["Gates of Mulgore Kill Credit"] = {
70406,
},
["Metamorfosi: Ragno"] = {
70410,
72106,
},
["Visuale a Volo d'Uccello"] = {
70411,
},
["Trombone"] = {
70413,
},
["Trasformazione Invisibile"] = {
70414,
282527,
430713,
},
["Cosmetic - Flame Patch 0.5 (WhileDead)"] = {
70415,
},
["The New You: Create Shiny Bling Cover"] = {
70417,
},
["Puntamento a Distanza"] = {
70418,
70419,
},
["Creazione Spirito del Tauren"] = {
70420,
},
["Maledizione Vampirica"] = {
70423,
},
["Strisciatore dell'Incubo"] = {
70427,
},
["Tramortimento di Sangue"] = {
70432,
},
["Assalto Empio"] = {
70437,
207289,
},
["Sussurro Incursione Trasformazione Mutata"] = {
70438,
},
["Adder Subtraction: Create Enervated Adder Cover"] = {
70441,
},
["Creazione Vipera Indebolita"] = {
70442,
},
["Teleport Players on Reset"] = {
70446,
71284,
},
["Adesivo della Melma Volatile"] = {
70447,
},
["Scatto Vampirico"] = {
70449,
},
["Incantamento Gelido"] = {
70452,
},
["Aura Collegata Eruzione di Melma"] = {
70453,
},
["The New You: Create Cool Shades Cover"] = {
70454,
},
["The New You: Create Hip New Outfit Cover"] = {
70455,
},
["Ricerca Periodica Eruzione di Melma"] = {
70457,
},
["Semi Curativi"] = {
70458,
},
["Effetto Ricerca Eruzione di Melma"] = {
70459,
},
["Getti di Fiammafredda"] = {
70460,
99286,
},
["Trappola di Fiammafredda"] = {
70461,
},
["Cosmetic - Owlkin Frenzy"] = {
70462,
},
["Raffica di Lance di Ghiaccio"] = {
70464,
},
["Raggio di Luce del Pozzo Solare"] = {
70466,
},
["Raggio della Forgia di Mograine"] = {
70471,
},
["A Bazillion Macaroons?!: Fiery Boulder"] = {
70472,
},
["A Bazillion Macaroons?!: Summon Fiery Boulder Caster"] = {
70473,
},
["Aura del Raggio di Luce del Pozzo Solare"] = {
70474,
},
["Sciame d'Insetti Gigante"] = {
70475,
},
["Esegui Rito Funebre"] = {
70476,
},
["Purificazione della Quel'Delar"] = {
70477,
70548,
},
["Kaja'Cola"] = {
70478,
70483,
165312,
165334,
201134,
462426,
466393,
466394,
466396,
},
["Evocazione: Insetti Appestati"] = {
70484,
},
["Salta in un Luogo Casuale"] = {
70485,
},
["Kaja'Cola: Lancia Vuoto"] = {
70486,
},
["Visuale Scudo Sacro"] = {
70491,
},
["Eruzione di Melma"] = {
70492,
},
["Ira della Quel'Delar"] = {
70493,
},
["Cosmetic - Explosion, Shadow"] = {
70494,
74348,
},
["Evocazione: Vile Spirits Effect"] = {
70497,
70499,
},
["Spiriti Vili"] = {
70498,
},
["Evocazione: Vile Spirits Visual Periodic"] = {
70500,
},
["Vile Spirit Move Target Search"] = {
70501,
},
["Vile Spirit Damage Target Search"] = {
70502,
70534,
},
["Aura della Lama dell'Ombra"] = {
70504,
},
["Summon Shadow's Edge Bunny"] = {
70508,
},
["Esplosione Blu"] = {
70509,
296209,
},
["Conseguenza Gelida"] = {
70518,
},
["Conseguenza Gelida 2"] = {
70520,
},
["Intontimento di Lunacupa"] = {
70523,
},
["Chiamata di Jaina"] = {
70525,
70527,
70623,
},
["Summon Axe Bunny"] = {
70526,
},
["Maestro Evocazione: Ascia"] = {
70528,
},
["Evocazione: Ascia Lama dell'Ombra"] = {
70529,
},
["Protezione Raggio Melma Volatile"] = {
70530,
},
["Evocazione: Cavalcatura di Elsarossa"] = {
70531,
},
["Summon Bloodhilt's Vanguard (Front)"] = {
70532,
},
["Summon Bloodhilt's Vanguard (Rear)"] = {
70533,
},
["Allarme dello Spirito"] = {
70536,
70545,
70546,
70547,
},
["Elusione Rinvigorimento"] = {
70538,
},
["Melma Rigurgitata"] = {
70539,
},
["Fendente Mutato"] = {
70542,
},
["Impronte Floreali"] = {
70544,
},
["Gambiere della Morte Intrecciata"] = {
70550,
},
["Stivali di Mortefredda"] = {
70551,
},
["Gambiere di Fontemagica"] = {
70552,
},
["Grancalzari della Consacrazione"] = {
70553,
},
["Pantaloni della Natura Incontenibile"] = {
70554,
},
["Stivali Benedetti Cenariani"] = {
70555,
},
["Gambiere Lamardita"] = {
70556,
},
["Calzature della Morte Imminente"] = {
70557,
},
["Gambiere Infuse di Fulmini"] = {
70558,
},
["Stivali della Terranima"] = {
70559,
},
["Gambali Foderati Draconici Scheggiaossa"] = {
70560,
},
["Stivali Solidi Rocciosi"] = {
70561,
},
["Kilt Corazzato d'Acciaio Puro"] = {
70562,
},
["Stivali Protettori della Vita"] = {
70563,
},
["Gambali Corazzati della Morte Dolorosa"] = {
70565,
},
["Tritaossa dell'Inferno di Ghiaccio"] = {
70566,
},
["Pilastri del Vigore"] = {
70567,
},
["Stivali della Rappresaglia Reale"] = {
70568,
},
["Force Player to Summon Wolf"] = {
70570,
},
["Visuale Zona Sacra"] = {
70571,
},
["Presa dell'Agonia"] = {
70572,
133325,
191030,
},
["Caramella Cuoricino"] = {
70574,
70575,
70576,
70577,
70578,
70579,
70580,
70581,
},
["Stordimento del Re dei Lich"] = {
70583,
},
["Evento Lancio"] = {
70585,
70587,
},
["Lancio Quel'Delar"] = {
70586,
70700,
},
["Re dei Lich Respingi Martello"] = {
70590,
},
["Faglia dell'Incubo"] = {
70593,
},
["Dardo di Mortegelida"] = {
70594,
70599,
},
["Lancio della Vendetta della Luce"] = {
70595,
},
["Palla di Fuoco Fallita"] = {
70597,
},
["Furia di Sindragosa"] = {
70598,
70608,
171686,
190778,
224399,
},
["Evocazione: Vendetta della Luce"] = {
70603,
},
["Vendetta della Luce"] = {
70606,
166184,
251079,
251080,
288631,
1251666,
1251667,
1251669,
1251670,
1251671,
1253867,
1253868,
1253869,
1253870,
1253871,
},
["Teletrasporto Fallito"] = {
70607,
},
["Periodic Event Fail Check"] = {
70610,
},
["Controllo del Fallimento dell'Evento"] = {
70611,
},
["Carlino Carino"] = {
70613,
},
["AoD Special"] = {
70614,
},
["Failed Invis"] = {
70621,
},
["Gar'dul è al comando"] = {
70622,
},
["Elsarossa è al comando"] = {
70624,
},
["Conseguenza Gelida - Morte Apparente"] = {
70630,
},
["Agita Torcia"] = {
70631,
},
["Spruzzo Sbudellante"] = {
70633,
},
["Chiamata di Sylvanas"] = {
70636,
70638,
70639,
70642,
},
["Make Uninteractible"] = {
70637,
},
["Capturing The Unknown: Player's Bind Sight"] = {
70641,
},
["Zap Vegard Bunny"] = {
70643,
},
["Evocazione: Vegard"] = {
70644,
},
["Catene d'Ombra"] = {
70645,
118783,
148820,
148821,
158714,
158721,
175292,
},
["Love - Create Snivel's Ledger"] = {
70646,
},
["Creazione Corredo da Collezionista di Portafortuna Amorosi"] = {
70648,
},
["Capturing The Unknown: Player's Screen Effect"] = {
70649,
},
["Item - Death Knight T10 Tank 2P Bonus"] = {
70650,
},
["Raggio del Portale del Fuoco"] = {
70651,
},
["Item - Death Knight T10 Tank 4P Bonus"] = {
70652,
},
["Lich King Zap Player"] = {
70653,
},
["Item - Death Knight T10 Melee 2P Bonus"] = {
70655,
},
["Item - Death Knight T10 Melee 4P Bonus"] = {
70656,
},
["Vantaggio"] = {
70657,
353566,
385380,
385382,
386611,
},
["Item - Druid T10 Restoration 2P Bonus"] = {
70658,
},
["Strumento del Piacere Gnomesco"] = {
70660,
},
["Capturing The Unknown: See Invis Target Bunny 1"] = {
70661,
},
["Cosmetic - Portal, Shadow"] = {
70662,
},
["Item - Druid T10 Restoration 4P Bonus (Rejuvenation)"] = {
70664,
},
["Generazione Anima"] = {
70665,
},
["Anima Imprigionata"] = {
70666,
72611,
},
["Suono Generazione Gelidanima"] = {
70667,
},
["Rot Worm Spawn"] = {
70668,
},
["Marciume Prosciugante"] = {
70671,
70710,
},
["Sparizione Re dei Lich"] = {
70673,
},
["Forza Vampirica"] = {
70674,
70677,
408356,
},
["Rot Worm Spawner"] = {
70675,
70676,
},
["Capturing The Unknown: See Invis Target Bunny 2"] = {
70678,
},
["Sparizione Anima"] = {
70679,
341626,
341633,
344948,
},
["Capturing The Unknown: See Invis Target Bunny 3"] = {
70680,
},
["Capturing The Unknown: See Invis Target Bunny 4"] = {
70681,
},
["Missile del Crogiolo delle Anime"] = {
70682,
},
["Raggio del Portale del Gelo"] = {
70684,
},
["Raggio del Portale dell'Ombra"] = {
70685,
},
["Capturing The Unknown: Bunny 2 Invis & State Visual"] = {
70686,
},
["Capturing The Unknown: Bunny 3 Invis & State Visual"] = {
70687,
},
["Capturing The Unknown: Bunny 4 Invis & State Visual"] = {
70688,
},
["Aura Sparizione Anima"] = {
70689,
},
["Scudo del Re dei Lich"] = {
70692,
},
["Sparizione Uther"] = {
70693,
},
["Dominio della Fossa di Guerra"] = {
70694,
70697,
},
["Fase - Missione Specifico per Zona 14"] = {
70695,
},
["Fase - Missione Specifico per Zona 15"] = {
70696,
},
["Volontà della Quel'Delar"] = {
70698,
},
["Cosmetic Drowned State (Drowned Anim)"] = {
70699,
},
["Espulsione Gassosa"] = {
70701,
},
["Colonna del Gelo"] = {
70702,
70704,
70715,
},
["Set Quel'Delar World State"] = {
70703,
},
["Stendardo delle Lame Ardenti"] = {
70705,
162270,
295037,
},
["Effetto Aumento di Livello - Rosso - Gigante"] = {
70706,
},
["Visuale Furia del Vento"] = {
70707,
},
["Effetto Aumento di Livello - Blu - Grande"] = {
70708,
},
["Rimozione Zaino Razzo"] = {
70713,
},
["Armatura Glaciale"] = {
70714,
214589,
},
["Macigno Fiammeggiante"] = {
70717,
},
["Item - Druid T10 Balance 2P Bonus"] = {
70718,
},
["Essenza del Catturato"] = {
70719,
70720,
73035,
73036,
},
["Presagio di Rovina"] = {
70721,
},
["Item - Druid T10 Balance 4P Bonus"] = {
70723,
},
["Item - Druid T10 Feral 2P Bonus"] = {
70724,
},
["Item - Druid T10 Feral 4P Bonus"] = {
70726,
},
["Item - Hunter T10 2P Bonus"] = {
70727,
},
["Item - Hunter T10 4P Bonus"] = {
70730,
},
["Scudo di Vegard 2"] = {
70731,
},
["Sbarramento di Lancialame"] = {
70732,
},
["Lancio Lame"] = {
70735,
70736,
70741,
70742,
84875,
84876,
135491,
},
["Vegard Evocazione: Ghoul"] = {
70737,
},
["Allarme del Geist"] = {
70739,
70740,
},
["AoD Special - Vegard"] = {
70743,
},
["Getto Acido"] = {
70744,
158807,
158834,
160255,
160256,
},
["Ping Ghoul Summoner"] = {
70745,
},
["Teletrasporto per il Pozzo Solare"] = {
70746,
},
["Doppia Coppia"] = {
70747,
},
["Item - Mage T10 4P Bonus"] = {
70748,
},
["Item - Mage T10 2P Bonus"] = {
70752,
},
["Item - Paladin T10 Holy 2P Bonus"] = {
70755,
},
["Item - Paladin T10 Holy 4P Bonus"] = {
70756,
},
["Santità"] = {
70757,
},
["Item - Paladin T10 Protection 2P Bonus"] = {
70758,
},
["Asserzione"] = {
70760,
196633,
},
["Item - Paladin T10 Protection 4P Bonus"] = {
70761,
},
["Item - Paladin T10 Retribution 4P Bonus"] = {
70762,
},
["Visuale Portale del Sogno"] = {
70763,
71304,
},
["Costume del Cittadino"] = {
70764,
71084,
71315,
71368,
73104,
73809,
73810,
73811,
73812,
73813,
73814,
73815,
73922,
73923,
73924,
73925,
73927,
73928,
73929,
73930,
73931,
73932,
73933,
73934,
73935,
73936,
73937,
73938,
73939,
73940,
73941,
73942,
},
["Item - Paladin T10 Retribution 2P Bonus"] = {
70765,
},
["Stato del Sogno"] = {
70766,
},
["Manto dell'Occulto"] = {
70768,
},
["Tempesta Divina!"] = {
70769,
},
["Item - Priest T10 Healer 2P Bonus"] = {
70770,
},
["Biglietto Amoroso"] = {
70771,
70774,
70777,
70779,
},
["Cura Benedetta"] = {
70772,
},
["Teletrasporto: Martello della Luce"] = {
70781,
236243,
},
["Tocco del Ghoul"] = {
70782,
},
["Ping Light's Vengeance"] = {
70784,
},
["Visuale Bomba Sacra"] = {
70785,
},
["Esplosione della Bomba Sacra"] = {
70786,
},
["Aura Sacra"] = {
70788,
},
["Aura Zap Ghoul"] = {
70789,
},
["Zap Ghoul"] = {
70790,
},
["Timer Aura Sacra"] = {
70791,
},
["Uccidi Vegard"] = {
70792,
},
["Force Reaction 0 to Friendly, Force Reaction"] = {
70793,
},
["Effetto di Trappola Congelante"] = {
70794,
},
["Evocazione: Esploratrice Oscura"] = {
70795,
},
["Talismano di Belysra"] = {
70797,
},
["Item - Priest T10 Healer 4P Bonus"] = {
70798,
},
["Item - Priest T10 Shadow 2P Bonus"] = {
70800,
},
["Item - Priest T10 Shadow 4P Bonus"] = {
70801,
},
["Baraonda"] = {
70802,
308618,
350960,
},
["Item - Rogue T10 4P Bonus"] = {
70803,
},
["Item - Rogue T10 2P Bonus"] = {
70805,
},
["Correnti Rapide"] = {
70806,
298311,
298341,
304910,
},
["Item - Shaman T10 Restoration 2P Bonus"] = {
70807,
},
["Item - Shaman T10 Restoration 4P Bonus"] = {
70808,
},
["Guarigione a Catena"] = {
70809,
},
["Item - Shaman T10 Elemental 2P Bonus"] = {
70811,
},
["Protezione Dilatazione Gassosa"] = {
70812,
},
["Item - Shaman T10 Elemental 4P Bonus"] = {
70817,
},
["Morte di Vegard"] = {
70822,
},
["Evocazione: Resti"] = {
70828,
156193,
307761,
},
["Rabbia Elementale"] = {
70829,
400473,
},
["Item - Shaman T10 Enhancement 2P Bonus"] = {
70830,
},
["Potenza del Maelstrom"] = {
70831,
},
["Item - Shaman T10 Enhancement 4P Bonus"] = {
70832,
},
["Salvaguardia dell'Esploratrice Oscura"] = {
70833,
},
["Item - Warlock T10 2P Bonus"] = {
70839,
},
["Menti Contorte"] = {
70840,
},
["Item - Warlock T10 4P Bonus"] = {
70841,
},
["Barriera di Mana"] = {
70842,
87299,
104221,
190472,
},
["Item - Warrior T10 Protection 2P Bonus"] = {
70843,
},
["Item - Warrior T10 Protection 4P Bonus"] = {
70844,
},
["Item - Warrior T10 Melee 4P Bonus"] = {
70847,
},
["Missile della Quel'Delar"] = {
70848,
},
["Carica Extra!"] = {
70849,
},
["Poltiglia Malleabile"] = {
70852,
70853,
72295,
72296,
72297,
341879,
341880,
341881,
},
["Item - Warrior T10 Melee 2P Bonus"] = {
70854,
},
["Teletrasporto: Oratorio dei Dannati"] = {
70856,
},
["Teletrasporto: Bastione dei Teschi"] = {
70857,
},
["Teletrasporto: Loggia dell'Araldo della Morte"] = {
70858,
},
["Teletrasporto: Bastioni Superiori"] = {
70859,
},
["Teletrasporto: Trono di Ghiaccio"] = {
70860,
202645,
205923,
236244,
},
["Teletrasporto: Antro di Sindragosa"] = {
70861,
},
["Evocazione: Scheletro di Vegard"] = {
70862,
},
["Vendetta di Vegard"] = {
70864,
},
["Essenza della Regina del Sangue"] = {
70867,
70871,
70872,
70879,
70949,
70950,
433925,
},
["Vigore di Smeraldo"] = {
70873,
},
["Richiamo dei Grinfiarossa"] = {
70874,
},
["Aura del Cucciolo di Grinfiarossa"] = {
70875,
},
["Nube del Sogno"] = {
70876,
},
["Sete di Sangue Furiosa"] = {
70877,
72151,
72649,
202792,
205175,
434075,
},
["Inseguitore Spruzzo Volto Melma"] = {
70881,
},
["Attivatore Evocazione: Spruzzo Melmoso"] = {
70882,
},
["Evocazione: Spruzzo Melmoso"] = {
70883,
},
["Scuola del Famiglio"] = {
70884,
},
["Sete di Vegard"] = {
70886,
},
["Force Player to Cast Chain"] = {
70887,
},
["Catene del Lancia Arpione"] = {
70888,
},
["Evocazione: Amico Troll"] = {
70892,
},
["Evocazione: Vendetta della Luce II"] = {
70894,
},
["Potenziamento Oscuro"] = {
70896,
70901,
93747,
185448,
209323,
209329,
211947,
227731,
251321,
252596,
272279,
427151,
427152,
},
["Martirio Oscuro"] = {
70897,
70903,
71236,
},
["Evocazione: Raptor Nominato"] = {
70898,
},
["Aura Guardiana Raptor Nominato"] = {
70899,
},
["Evocazione: Aura Raptor Nominato"] = {
70902,
},
["Detonazione di Mortegelida"] = {
70905,
70906,
357652,
357653,
},
["Atterraggio di Fortuna"] = {
70910,
122457,
156537,
198150,
199242,
231977,
275777,
371315,
},
["Piaga Indomabile"] = {
70911,
},
["Evocazione: Timer: Suppresser"] = {
70912,
},
["Evocazione: Timer: Blazing Skeleton"] = {
70913,
},
["Evocazione: Timer: Blistering Zombie"] = {
70914,
},
["Evocazione: Timer: Gluttonous Abomination"] = {
70915,
},
["Evocazione: Timer: Risen Archmage"] = {
70916,
},
["Ricerca Periodica Piaga Indomabile"] = {
70917,
},
["Lancio Corda del Raptor"] = {
70918,
},
["Tensione Corda del Raptor"] = {
70919,
},
["Effetto Ricerca Piaga Indomabile"] = {
70920,
},
["Evocazione: Abominio Ingordo"] = {
70921,
70922,
},
["Frenesia Incontrollabile"] = {
70923,
70924,
202804,
},
["Cavalca Raptor Nominato"] = {
70925,
},
["Forcecast Ride Named Raptor"] = {
70926,
},
["Corda del Raptor"] = {
70927,
},
["Regina del Sangue Lana'thel - Controllo Mentale su me"] = {
70931,
},
["Evocazione: Scheletro Fiammeggiante"] = {
70932,
70933,
},
["Invocazione del Sangue"] = {
70934,
70952,
70981,
70982,
70983,
71582,
71596,
},
["Evocazione: Soppressore"] = {
70935,
70936,
},
["Annulla Tutti Disturbi di Stato"] = {
70939,
88067,
118444,
130421,
132215,
132245,
},
["Raptor Turn-in Credit"] = {
70941,
},
["Getto di Lava Vivente"] = {
70942,
},
["Raptor Lasso Credit"] = {
70943,
},
["Forcecast Raptor Summon Aura"] = {
70944,
},
["Morso Vampirico"] = {
70946,
71726,
71837,
202805,
258825,
367375,
474237,
},
["Cosmetic - Flies (Chest)"] = {
70951,
},
["Debilitazione della Piaga"] = {
70953,
},
["Cosmetic - Flies (Head)"] = {
70954,
},
["Protezione Passaggio Piaga Indomabile"] = {
70955,
},
["Cosmetic - Flies (Chest & Head)"] = {
70956,
},
["Mahka"] = {
70957,
},
["Evocazione: Fanatico Rianimato"] = {
70958,
},
["Mastica Schizzi di Sangue"] = {
70959,
},
["Raffica d'Ossa"] = {
70960,
91419,
91420,
},
["Ossa Frantumate"] = {
70961,
70963,
},
["Evocazione: Proselita Rianimato"] = {
70962,
},
["Respinta 50 No Log"] = {
70966,
},
["Evocazione: Vendetta della Luce III"] = {
70967,
},
["Love Scene Trigger 01"] = {
70968,
},
["Scudo del Martello"] = {
70970,
},
["Force Player to Summon Mahka"] = {
70976,
},
["Evocazione: Mankrik"] = {
70977,
96590,
262622,
},
["Force Player to Summon Mankrik"] = {
70978,
},
["Manto di Dolore"] = {
70985,
70986,
203033,
203035,
203057,
1256683,
},
["Trasformazione di Kalecgos"] = {
70993,
98612,
382168,
382169,
382172,
382175,
1238361,
},
["Presenza dei Caduti Oscuri"] = {
70994,
70995,
71952,
},
["Sample Quest Credit"] = {
71002,
},
["Tocco di Vegard"] = {
71003,
71040,
},
["Creazione Spruzzo di Profumo"] = {
71004,
},
["Creazione Spruzzo di Acqua di Colonia"] = {
71005,
},
["Creazione Campione di Cioccolato"] = {
71006,
},
["Pungiglione"] = {
71007,
313608,
},
["Evocazione: Braccatore Tal'doren"] = {
71008,
},
["Forcecast Summon Tal'doren Tracker"] = {
71011,
},
["Love Scene Start Trigger"] = {
71016,
},
["Force Player to Start Love Scene"] = {
71017,
},
["Ritirata Tracciatori"] = {
71018,
},
["Patimento"] = {
71023,
142989,
143919,
259921,
259928,
},
["Ramo di Specializzazione (Grado 1)"] = {
71026,
},
["Ramo di Specializzazione (Grado 2)"] = {
71027,
},
["Ramo di Specializzazione (Grado 3)"] = {
71028,
},
["Detonazione Glaciale"] = {
71029,
368640,
369017,
369018,
424120,
448347,
449015,
},
["Evocazione: Zombi Pustoloso"] = {
71031,
71032,
},
["Calma del Novizio"] = {
71033,
},
["Troll Introduction Tracking Quest"] = {
71035,
},
["Evocazione: Tobias"] = {
71036,
72470,
},
["Zuni Lvl 1 Trigger"] = {
71037,
},
["Tank Marker"] = {
71038,
71039,
},
["Disertore di Istanze"] = {
71041,
144075,
},
["Forcecast Summon Tobias"] = {
71042,
72471,
},
["Evocazione: Brulicatore Silitide"] = {
71059,
},
["Corno di Tal'doren"] = {
71061,
},
["Force Player to Summon Silithid Swarmer"] = {
71062,
},
["Force Player to Summon Silithid Grub"] = {
71063,
},
["Tiki Target Visual 1"] = {
71064,
},
["Tiki Target Visual 2"] = {
71065,
},
["Tiki Target Visual 3"] = {
71066,
},
["Saronite Riforgiata"] = {
71067,
},
["Execute GCD Reduced"] = {
71069,
},
["Invocation of Blood (V) Missile"] = {
71070,
},
["Slam GCD Reduced"] = {
71072,
},
["Invocazione del Sangue (V) Muovi"] = {
71075,
},
["Evocazione: Arcimago Risorto"] = {
71076,
71078,
},
["Schianto di Coda"] = {
71077,
},
["Invocazione del Sangue (K) Muovi"] = {
71079,
},
["Invocazione del Sangue (K) Missile"] = {
71080,
},
["Invocazione del Sangue (T) Missile"] = {
71081,
},
["Invocazione del Sangue (T) Muovi"] = {
71082,
},
["Vuoto di Mana"] = {
71085,
71086,
71179,
105034,
105505,
105530,
105534,
105536,
108222,
108223,
108224,
388863,
388866,
388868,
},
["Rosa Amorosa"] = {
71087,
275539,
},
["Pus Ribollente"] = {
71089,
},
["It's A Town-In-A-Box: Town-In-A-Box Plunger - Effect 2"] = {
71091,
},
["Birra Ingigantente di Ezra Grimm"] = {
71092,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 01"] = {
71093,
},
["It's A Town-In-A-Box: Dalaran ForgeArms SmokeFX"] = {
71094,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 02"] = {
71095,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 03"] = {
71096,
},
["It's A Town-In-A-Box: Summon Smoke Bunny 04"] = {
71097,
},
["Spruzzo Scombussolante"] = {
71103,
},
["Risveglio Zombi Appestati"] = {
71159,
},
["Fetore della Piaga"] = {
71160,
71805,
},
["Illuminazione Divina"] = {
71166,
269243,
},
["Bramosia Insoddisfatta"] = {
71168,
},
["Destino dell'Ombra"] = {
71169,
},
["Fuochi d'Artificio Controllati a Distanza"] = {
71170,
},
["Modello del Pozzo Solare"] = {
71171,
},
["Fammi un Boccale"] = {
71185,
},
["Rabbia del Vagasogni"] = {
71189,
},
["Veterano"] = {
71193,
84655,
163080,
198173,
},
["Élite"] = {
71195,
396395,
},
["Fuga del Sogno"] = {
71196,
},
["Pozzo di Tal'doren"] = {
71200,
},
["Esperienza Bellica"] = {
71201,
},
["Tocco dell'Irrilevanza"] = {
71204,
},
["Genera Cassa"] = {
71207,
},
["Sabotaggio"] = {
71225,
107093,
107094,
107119,
107268,
107291,
110097,
111260,
113645,
142565,
149511,
152744,
153064,
158148,
165603,
184565,
194808,
194809,
211643,
246520,
252164,
281102,
282358,
283320,
283376,
284061,
286402,
288860,
288864,
431845,
439981,
440060,
440061,
440062,
440064,
440066,
440067,
440068,
442595,
},
["Testa di Formaggio"] = {
71230,
},
["Mograine Forge Gossip"] = {
71231,
},
["Agguato Selvatico"] = {
71232,
},
["Determinazione del Proselita"] = {
71234,
},
["Determinazione del Fanatico"] = {
71235,
},
["Maledizione del Torpore"] = {
71237,
247552,
254244,
255029,
257196,
},
["Guida Lancialame"] = {
71238,
},
["Ricordi Ancestrali"] = {
71239,
},
["Morte Bersaglio Tiki"] = {
71240,
},
["Summon Zuni (Lvl 1)"] = {
71241,
91404,
},
["Presenza del Signore della Guerra"] = {
71244,
},
["Sopprimi Sussurri"] = {
71248,
},
["Bomba di Gas Soffocante"] = {
71255,
},
["Assalto della Barbarie"] = {
71257,
},
["Attivatore Periodico Bomba di Gas Soffocante"] = {
71259,
},
["Ombre Ronzanti"] = {
71264,
71265,
71266,
71267,
71268,
71277,
71861,
72985,
182801,
238501,
},
["Gelo Artico"] = {
71270,
71271,
139841,
139842,
139843,
139844,
},
["Evocazione: Bomba di Gas Soffocante (Dest)"] = {
71273,
},
["Globo Congelato"] = {
71274,
71285,
71286,
72067,
72068,
72081,
72082,
72091,
72092,
72093,
72094,
82736,
84714,
84721,
92267,
92269,
92270,
92302,
92303,
95883,
99250,
136564,
165443,
165501,
195643,
198149,
250440,
250441,
289308,
327137,
361372,
362625,
397645,
397646,
397709,
397710,
397711,
397712,
1313402,
1313448,
1322163,
1322164,
},
["Evocazione: Bomba di Gas Soffocante (Est)"] = {
71275,
},
["Evocazione: Bomba di Gas Soffocante (Ovest)"] = {
71276,
},
["Gas Soffocante"] = {
71278,
139469,
139470,
139477,
279195,
279196,
279197,
302139,
325526,
368858,
368859,
369762,
369763,
},
["Esplosione di Gas Soffocante"] = {
71279,
},
["Attivatore Periodico Esplosione Bomba di Gas Soffocante"] = {
71280,
},
["Slave Trigger Closest"] = {
71281,
},
["Forcecaster Slave Trigger"] = {
71291,
},
["Evocazione: Portale del Sogno"] = {
71301,
71305,
72220,
72223,
72224,
72225,
},
["Evocazione: Caduto Ymirjar"] = {
71302,
},
["Evocazione: Ymirjar"] = {
71303,
},
["Venti Contorti"] = {
71306,
},
["Krick Kill Credit"] = {
71308,
},
["Attira la Lama dell'Ombra"] = {
71310,
},
["Caladis Brightspear Invisibility"] = {
71311,
},
["Myralion Sunblaze Invisibility"] = {
71312,
},
["See Caladis Brightspear Invis"] = {
71313,
},
["See Myralion Sunblaze Invis"] = {
71314,
},
["Tempo di Recupero della Spedizione"] = {
71328,
},
["Cosmetic - Blacksmith Smoke (World)"] = {
71333,
},
["Generazione Seme di Pianta Sferzante"] = {
71334,
},
["Patto dei Caduti Oscuri"] = {
71336,
71340,
71341,
71390,
},
["Attacco Dirompente"] = {
71337,
1243018,
1243063,
},
["Spezzacuori X-45"] = {
71342,
},
["Cattura Seme di Pianta Sferzante"] = {
71349,
},
["Start Halls of Reflection Quest"] = {
71351,
71542,
},
["Escaping Arthas Kill Credit"] = {
71352,
},
["Capture Lasher Seed Effect"] = {
71353,
},
["Esperienza del Cimelio Bonus +5%"] = {
71354,
},
["Trading Up: Wild Clucker Egg Visual"] = {
71355,
},
["Comanda Draghetto"] = {
71357,
},
["Evocazione: Petalorosso Giovani"] = {
71358,
},
["Invisible Channel Beam"] = {
71359,
74345,
76883,
156095,
224413,
},
["Un'Goro Lasher Death Effect"] = {
71360,
},
["Lasher Pack Death Effect"] = {
71364,
},
["Congelamento Guardie"] = {
71365,
},
["Nuotare nella Pece"] = {
71366,
},
["Lakkari Tar Pit Slow Swim Trigger Aura"] = {
71374,
},
["Visuale Raccordo Morbo Gassoso"] = {
71379,
},
["Aura Temporizzata dell'Ascia di Mograine"] = {
71385,
},
["Stocco dei Patrioti Gilneani"] = {
71388,
},
["Disarma Mograine"] = {
71389,
},
["Lich King Whisper Event"] = {
71391,
},
["LK Whisper Suppression Aura"] = {
71392,
},
["Rabbia del Caduto"] = {
71396,
216272,
},
["Item - Icecrown 25 Emblem Melee Trinket"] = {
71397,
},
["Escortee Speed 6->10"] = {
71398,
},
["Escortee Speed 6->13"] = {
71399,
},
["Rabbia Gelida"] = {
71401,
71541,
},
["Item - Icecrown 10 Normal Melee Trinket"] = {
71402,
},
["Difetti Fatali"] = {
71403,
},
["Item - Icecrown Dungeon Melee Trinket"] = {
71404,
},
["Condensatore della Furia"] = {
71406,
71545,
348249,
},
["E-Mi Verso il Gorilla più Vicino"] = {
71407,
},
["Cosmetic - Conjure Item Visual State"] = {
71408,
},
["Cosmetic - Deterrence Visual State"] = {
71409,
},
["Cosmetic - Steam Tank Idle Sound"] = {
71411,
},
["Evocazione: Melma Verde"] = {
71412,
71413,
},
["Evocazione: Melma Arancione"] = {
71414,
71415,
},
["The Biggest Egg Ever: Mechachicken's Rocket Barrage Aura Trigger"] = {
71416,
},
["The Biggest Egg Ever: Mechachicken's Rocket Barrage Aura Effect"] = {
71417,
},
["Escortee Speed 6->6"] = {
71418,
},
["Cosmetic - Fel Reaver Idle Sound"] = {
71419,
},
["Apertura Noce di Cocco"] = {
71421,
},
["The Biggest Egg Ever: Summon The Biggest Egg Ever Visual Bunny"] = {
71422,
},
["The Biggest Egg Ever: Mechachicken Overload"] = {
71423,
},
["Attivatore Pozzanghera di Melma"] = {
71424,
},
["Attivatore Evocazione: Pozzanghera di Melma 1"] = {
71425,
},
["Raggio Energizzato"] = {
71431,
},
["Granulo della Furia"] = {
71432,
348251,
},
["Furia Manifesta"] = {
71433,
71434,
348252,
432563,
},
["+10 Competenza in Pesca"] = {
71435,
95243,
128586,
174472,
},
["Effetto Aumento di Livello - Rosso - Grande"] = {
71437,
},
["Attivatore Suicidio Esplosione di Melma Instabile"] = {
71441,
},
["Evocazione: Gracchiolo"] = {
71442,
},
["Dardo di Sangue Crepuscolare"] = {
71445,
71446,
71471,
71818,
341878,
},
["Esplosione del Dardo di Sangue"] = {
71447,
341877,
},
["Force Player to Summon Druid Trainer"] = {
71448,
},
["Evocazione: Istruttore dei Druidi"] = {
71449,
},
["Uniforme da Corriere delle Industrie F.lli Corona"] = {
71450,
},
["Impulso Ricerca Damigella"] = {
71452,
},
["Saving Damsels: Quest Accept"] = {
71453,
},
["Forcecast Class Credit Aura"] = {
71454,
79137,
},
["Corri!"] = {
71455,
},
["Damsel Vision - See Invis 1"] = {
71456,
},
["Damsel Invisibility - Quest Invis 1"] = {
71457,
},
["Evocazione: Maximillian 1"] = {
71458,
},
["Contrabbando Industrie F.lli Corona"] = {
71459,
},
["Killing Dragons: Quest Accept"] = {
71460,
},
["Praying to the Spirits: Quest Accept"] = {
71461,
},
["Scudo Vacuo"] = {
71463,
},
["Eruzione Divina"] = {
71464,
71465,
},
["Getto Vacuo"] = {
71468,
},
["Aura Ricerca Damigella"] = {
71470,
},
["Evocazione: Visuale del Veicolo"] = {
71472,
},
["Forza dei Taunka"] = {
71484,
71561,
},
["Agilità dei Vrykul"] = {
71485,
71556,
},
["Potenza dei Taunka"] = {
71486,
71558,
449281,
},
["Mira dei Nani del Ferro"] = {
71491,
71559,
449282,
},
["Velocità dei Vrykul"] = {
71492,
71560,
449278,
},
["Evocazione: Tara e Doreen"] = {
71493,
},
["Detonazione Vendicativa"] = {
71494,
71544,
131034,
258441,
258442,
},
["Force Player to Summon Explosion View"] = {
71496,
},
["Teletrasporto e Rimuovi Aura"] = {
71497,
},
["See Maximillian - See Quest Invis 2"] = {
71498,
},
["Maximillian Invisiblity - Quest Invis 2"] = {
71499,
},
["Aura Guardiano di Maximillian a Un'Goro"] = {
71502,
},
["Aura Immagine Speculare"] = {
71505,
76757,
79483,
84259,
84286,
85912,
86270,
86784,
87671,
88630,
90746,
91428,
91712,
93996,
97283,
97579,
97651,
98067,
98581,
100856,
111232,
147365,
179401,
179402,
179403,
207669,
287843,
310787,
},
["Evocazione: Sosia"] = {
71506,
},
["Estremamente Profumato"] = {
71507,
},
["Recentemente Analizzato"] = {
71508,
},
["Soldato della Battaglia per Gilneas"] = {
71511,
72069,
309714,
},
["Force Player to Cast Mirror Image"] = {
71513,
74317,
88631,
100857,
},
["Unholy Infusion Credit"] = {
71518,
},
["Item - Icecrown 25 Normal Melee Trinket"] = {
71519,
},
["Impulso di Estremamente Profumato"] = {
71520,
},
["Rifornimenti dei F.lli Corona"] = {
71522,
71539,
},
["Lancio del Barile di Piaga"] = {
71526,
71804,
71867,
219983,
220849,
},
["Finding Sylvanas Credit"] = {
71536,
},
["Finding Jaina Credit"] = {
71538,
},
["Item - Icecrown 10 Heroic Melee Trinket"] = {
71540,
},
["Schiaffeggia Ringo"] = {
71543,
},
["Item - Icecrown 25 Heroic Melee Trinket"] = {
71562,
},
["Precisione Mortale"] = {
71563,
71564,
381542,
},
["Item - Icecrown Dungeon Healer Trinket"] = {
71567,
},
["Urgenza"] = {
71568,
207355,
208416,
431045,
},
["Fermezza Aumentata"] = {
71569,
},
["Potenza Accudita"] = {
71570,
71572,
},
["Item - Icecrown 10 Normal Caster Trinket"] = {
71571,
},
["Item - Icecrown 10 Heroic Caster Trinket"] = {
71573,
},
["Item - Icecrown 10 Normal Tank Trinket"] = {
71576,
},
["Item - Icecrown 10 Heroic Tank Trinket"] = {
71578,
},
["Icecrown - Reputation Ring - Caster Path"] = {
71581,
},
["Icecrown - Reputation Ring - Caster Path - Clear Others"] = {
71583,
},
["Item - Icecrown 25 Emblem Healer Trinket"] = {
71585,
},
["Zaino dell'Ammorbatore"] = {
71589,
71856,
71869,
89285,
89286,
250088,
},
["Cosmetic - Explosion (Chemical Wagon)"] = {
71599,
},
["Eruzione di Potenza"] = {
71600,
71643,
250245,
353234,
353237,
353279,
353280,
356972,
},
["Item - Icecrown 25 Normal Caster Trinket 1 Base"] = {
71602,
},
["Forza Mutata"] = {
71603,
71604,
},
["Item - Icecrown 25 Normal Caster Trinket 2"] = {
71606,
},
["Rilascio della Luce"] = {
71607,
71646,
},
["The Biggest Egg Ever: Egg Fountain"] = {
71608,
},
["Eco della Luce"] = {
71610,
71641,
1252844,
1252850,
1252851,
1252854,
1252855,
1252899,
1252907,
1256319,
1256320,
},
["Item - Icecrown 25 Normal Healer Trinket 2"] = {
71611,
},
["Evocazione: Visione di Charlga"] = {
71612,
},
["Gas Lacrimogeno"] = {
71615,
71617,
71618,
257363,
257371,
257398,
268022,
271269,
271270,
463554,
463939,
472041,
1213476,
1217282,
1217283,
},
["Faglia dell'Incubo Sigillata"] = {
71619,
},
["Annullamento Gas Lacrimogeno"] = {
71620,
},
["Creazione Mistura"] = {
71621,
71704,
},
["Fendente Delirante"] = {
71623,
72261,
72264,
},
["Damsel by the Shore Kill Credit"] = {
71629,
},
["Distruzione Beni dell'Elfo del Sangue"] = {
71632,
},
["Item - Icecrown 25 Normal Tank Trinket 1"] = {
71634,
},
["Difesa di Dalaran"] = {
71635,
71638,
},
["Item - Icecrown 25 Heroic Caster Trinket 2"] = {
71637,
},
["Item - Icecrown 25 Heroic Tank Trinket 1"] = {
71640,
},
["Item - Icecrown 25 Heroic Healer Trinket 2"] = {
71642,
},
["Item - Icecrown 25 Heroic Caster Trinket 1 Base"] = {
71645,
},
["Meccanosqualo a Vapore"] = {
71648,
71661,
},
["Damsel in the Cliffs Kill Credit"] = {
71649,
},
["Icecrown - Reputation Ring - Melee Path"] = {
71650,
},
["Icecrown - Reputation Ring - Melee Path - Clear Others"] = {
71651,
},
["Icecrown - Reputation Ring - Tank Path - Clear Others"] = {
71652,
},
["Icecrown - Reputation Ring - Tank Path"] = {
71653,
},
["Icecrown - Reputation Ring - Healer Path - Clear Others"] = {
71654,
},
["Icecrown - Reputation Ring - Healer Path"] = {
71655,
},
["Parlato con Mankrik"] = {
71656,
},
["Raffica di Uova Letale"] = {
71657,
},
["Raffica di Uova Esplosive"] = {
71658,
},
["Raggio Laser"] = {
71659,
212529,
},
["A Goblin In Shark's Clothing: Mechashark X-Steam Controller"] = {
71662,
},
["A Goblin In Shark's Clothing: Mechashark X-Steam's Visual Aura"] = {
71663,
},
["A Goblin In Shark's Clothing: Mechashark X-Steam's Above Water Controller"] = {
71664,
},
["Asfissia"] = {
71665,
88175,
93422,
93423,
93424,
108194,
126872,
147853,
221562,
222183,
285266,
452733,
457934,
457937,
457959,
457975,
1250129,
1250130,
1250131,
1250132,
1250133,
},
["Uccidi Gracchiolo"] = {
71682,
},
["Damsel of the North Kill Credit"] = {
71683,
},
["Scovafossili 3000"] = {
71684,
},
["A Goblin In Shark's Clothing: Involuntary Exit - Effect"] = {
71685,
},
["Generic Quest Invisibility 1 Cancel (SELF)"] = {
71689,
},
["A Goblin In Shark's Clothing: Involuntary Exit - Master"] = {
71690,
},
["Pescatore"] = {
71692,
},
["Purifica Mutazione"] = {
71693,
},
["Sussurro Incursione Purifica Mutazione"] = {
71694,
},
["Nightmare Mass Kill Tracker"] = {
71695,
},
["Nightmare Mass Killed Aura"] = {
71696,
},
["Scava Osso Enorme di Dinosauro"] = {
71697,
},
["Nightmare Mass Aura Cancel"] = {
71701,
},
["Evocazione: Falco da Guerra"] = {
71705,
},
["Visuale Proiettile di Fiamme"] = {
71706,
},
["Bengala Potenziato"] = {
71708,
245364,
245392,
245415,
245416,
245417,
246037,
246051,
246052,
246053,
246054,
246055,
246056,
},
["Proiettile di Fiamme Periodica"] = {
71709,
},
["Evocazione: Maximillian 2"] = {
71710,
},
["Evocazione: Abominio di Gray"] = {
71711,
},
["Evocazione: Snivel"] = {
71712,
71744,
71751,
71762,
71763,
71765,
},
["Controllando la Banca"] = {
71713,
71759,
},
["Razzo di Snivel"] = {
71715,
},
["Impulso Ricerca Furia Fumante"] = {
71716,
},
["Aura Ricerca Furia Fumante"] = {
71717,
},
["Evocazione: Proiettile di Fiamme"] = {
71719,
72041,
},
["Steam Fury Prayer Kill Credit"] = {
71720,
},
["Maestro delle Radici"] = {
71722,
},
["Attivatore Prigioniero Tauren"] = {
71724,
},
["Nube Infetta dei Reietti"] = {
71732,
},
["Banca Controllata"] = {
71734,
},
["A Goblin In Shark's Clothing: Don't Jump"] = {
71735,
},
["Casa d'Aste Controllata"] = {
71739,
},
["Barbiere Controllato"] = {
71742,
},
["Controllando la Casa d'Aste"] = {
71745,
71760,
},
["A Goblin In Shark's Clothing: Leaving Dire Strait Warning"] = {
71749,
},
["Accecato!"] = {
71750,
},
["Controllando il Barbiere"] = {
71752,
71758,
},
["Volontà Piegata"] = {
71753,
71754,
150813,
225003,
},
["Bomba Intelligente"] = {
71755,
},
["Proiettile di Fiamme Proc"] = {
71756,
},
["Malato"] = {
71764,
83885,
89491,
101864,
215406,
255503,
386720,
},
["Phase Shift 1: Echo Isles"] = {
71768,
},
["Protezione Difensore Incantesimo Melma"] = {
71770,
},
["Un'Goro Pit Bunny - Instakill Dinosaur"] = {
71771,
},
["Turbinio del Dardo di Sangue"] = {
71772,
71899,
},
["Lancio Carne"] = {
71775,
81252,
110356,
143825,
145860,
213137,
245489,
320589,
325469,
326745,
334747,
336158,
338653,
338939,
368414,
384415,
384416,
1273082,
1273083,
1291387,
},
["Snivel Rustrocket Invisibility"] = {
71776,
},
["See Snivel Rustrocket Invis"] = {
71777,
},
["Martello del Tradimento"] = {
71784,
},
["Teletrasporto Giovane Colosso"] = {
71790,
},
["Esplosione di Veleno"] = {
71791,
97516,
166066,
1286873,
1308947,
},
["Trasformazione Colosso Gorishi Giovane"] = {
71794,
},
["Gorishi Fledgling Colossus Kill Credit"] = {
71795,
},
["Ricerca del Drago di Maximillian"] = {
71798,
},
["Carica di Maximillian"] = {
71799,
},
["Aura Ricerca Drago di Maximillian"] = {
71800,
},
["Vashj'elan Siren: Water Cosmetic"] = {
71802,
},
["Scintille Splendenti"] = {
71806,
71807,
341957,
341958,
},
["Rubinetto della Melma"] = {
71808,
},
["Dragone del Gelo del Gladiatore Infuriato"] = {
71810,
},
["Strano Tentacolo: Constrict Ride Vehicle"] = {
71813,
},
["Strano Tentacolo: Constrict Cover"] = {
71814,
},
["Lancia dell'Ombra Potenziata"] = {
71815,
},
["Transizione Fase Cosmetica Raggio Arancione"] = {
71823,
},
["Transizione Fase Cosmetica Raggio Verde"] = {
71825,
},
["Plague Barrel Transform"] = {
71830,
},
["Image of Nozdormu Transform (DO NOT TRANSLATE)"] = {
71832,
},
["Aura Diemetradonte Illusorio 2"] = {
71833,
},
["Item - Icecrown 25 Normal Ranged Weapon Proc"] = {
71835,
},
["Item - Icecrown 25 Heroic Ranged Weapon Proc"] = {
71836,
},
["Melmina Tossica"] = {
71840,
},
["Item - Icecrown 25 Normal Caster Weapon Proc"] = {
71845,
},
["Item - Icecrown 25 Heroic Caster Weapon Proc"] = {
71846,
},
["Attacco Ammazzanimale"] = {
71847,
},
["Ammazzanimale"] = {
71849,
},
["Potenza Magica Migliorata"] = {
71851,
71852,
71853,
71860,
},
["Melmina Tossica - Crescita"] = {
71854,
},
["Bilgewater Cartel Represent: Force Cast"] = {
71855,
},
["Stendardo del Cartello degli Acqualorda"] = {
71857,
1218159,
},
["Potenza d'Attacco 150"] = {
71858,
},
["Disabled Icecrown Teleport"] = {
71862,
},
["Teletrasporto Corona di Ghiaccio Disabilitato"] = {
71863,
},
["Item - Icecrown 25 Normal Healer Weapon Proc"] = {
71865,
},
["Item - Icecrown 25 Heroic Healer Weapon Proc"] = {
71868,
},
["Item - Icecrown 25 Normal Tank Weapon Proc"] = {
71871,
},
["Item - Icecrown 25 Heroic Tank Weapon Proc"] = {
71873,
},
["Melmina Tossica - Divora"] = {
71874,
},
["Tocco Necrotico"] = {
71875,
71877,
71879,
309566,
309567,
315088,
322879,
360261,
},
["Item - Icecrown 25 Normal Slow Melee Weapon Proc"] = {
71876,
},
["Item - Icecrown 25 Heroic Slow Melee Weapon Proc"] = {
71878,
},
["Item - Icecrown 25 Normal Dagger Proc"] = {
71880,
},
["Item - Icecrown 25 Heroic Dagger Proc"] = {
71892,
},
["Trincapozioni"] = {
71893,
},
["Visuale Trasformazione Barile di Piaga"] = {
71895,
},
["Offerte Funebri"] = {
71898,
},
["Item - Shadowmourne Legendary"] = {
71903,
},
["Flagello del Caos"] = {
71904,
73422,
355829,
356043,
356046,
357349,
359396,
359435,
359436,
359437,
},
["Frammento d'Anima"] = {
71905,
104756,
104759,
123171,
190257,
247054,
281592,
296967,
296981,
297017,
328957,
345802,
345803,
357275,
},
["Strano Tentacolo: Base Effect"] = {
71910,
},
["Pony Gonfiabile Irresistibile"] = {
71914,
},
["Evocazione: Boscaiolo del Bastione dell'Onore"] = {
71915,
},
["Irresistible Pool Pony: Naga Hatchling Proximity Control - Master"] = {
71917,
},
["Irresistible Pool Pony: Summon Naga Hatchling 02"] = {
71918,
},
["Irresistible Pool Pony: Summon Naga Hatchling 01"] = {
71919,
},
["Balzo Ferino"] = {
71921,
82828,
100872,
236448,
},
["Annulla Parlato con Mankrik"] = {
71922,
},
["Nube dell'Incubo"] = {
71939,
71970,
373370,
373371,
373380,
373388,
},
["Incubi Contorti"] = {
71940,
71941,
},
["Vortice della Folgore"] = {
71944,
71945,
72037,
72633,
},
["Incubi"] = {
71946,
122770,
122775,
122777,
191641,
191642,
193069,
200177,
205661,
205662,
209709,
209905,
214712,
221791,
224502,
311124,
311772,
331902,
331903,
},
["Visuale Maschera Antigas (Viola)"] = {
71947,
},
["Copia Danni"] = {
71948,
87230,
125458,
130211,
179505,
180331,
},
["Visuale Sete di Sangue Furiosa"] = {
71949,
},
["Aura della Radiosità"] = {
71953,
288541,
288543,
},
["Campione Sacro"] = {
71954,
},
["Attacchi Concentrati"] = {
71955,
},
["Pioggia Rigenerante"] = {
71956,
},
["Raschiatura Pece"] = {
71969,
71978,
},
["Proc Colpo"] = {
71971,
},
["Effetto Colpo"] = {
71972,
},
["Sputo della Serpe"] = {
71973,
142772,
},
["Protezione del Serpente"] = {
71974,
142770,
210856,
247568,
247570,
258215,
344727,
344729,
1292499,
1297029,
1297030,
1317601,
},
["Evocazione: Portale dell'Incubo"] = {
71977,
71987,
72480,
72481,
72482,
72483,
},
["Visuale Portale dell'Incubo (Pre-effetto)"] = {
71986,
},
["Odori Vili"] = {
71988,
},
["Un'Goro Pit Bunny Aura"] = {
71989,
},
["Affinità dell'Ombra"] = {
71990,
},
["Un'Goro Pit Bunny - Quest Credit"] = {
71991,
},
["Force Player to Summon Lumberjack"] = {
71992,
},
["Martello Congelato"] = {
71993,
72122,
},
["Visuale Portale dell'Incubo"] = {
71994,
},
["Evocazione: Manifestazione"] = {
71996,
},
["Force Player Add Summons"] = {
71997,
},
["Ruins of Vashj'elan: See Ace Quest Invis 1"] = {
71999,
},
["Player Fortress"] = {
72000,
},
["Surrender Or Else!: Quest Accept"] = {
72001,
},
["Effetto Cannone di Pietrardente"] = {
72009,
},
["Cannone di Pietrardente"] = {
72013,
},
["Incubo Bianco"] = {
72034,
278541,
372452,
},
["Surrender Or Else!: Kill Credit"] = {
72035,
},
["Visuale Incubo Bianco"] = {
72036,
},
["Vortice della Folgore Potenziato"] = {
72038,
72039,
},
["Evocazione: Fiamme Potenziate"] = {
72040,
},
["Evocazione: Mucchio di Terra Sospetto"] = {
72042,
},
["Diluvio dell'Ombra"] = {
72044,
},
["Torrente Congelato"] = {
72045,
},
["Summon Channel Bunny"] = {
72046,
},
["Bomba Cinetica"] = {
72052,
72053,
72080,
},
["Visuale Bomba Cinetica"] = {
72054,
},
["Scudo d'Assorbimento"] = {
72055,
},
["Evocazione: Manifestation AICast"] = {
72056,
},
["Surrender Or Else!: Summon Ace"] = {
72058,
},
["Manto di Protezione"] = {
72065,
},
["Manto di Difesa Magica"] = {
72066,
},
["Sistema Feticcio Territoriale"] = {
72070,
},
["Feticcio Territoriale"] = {
72072,
},
["Surrender Or Else!: Summon Naga Hatchlings"] = {
72073,
},
["Surrender Or Else!: Faceless of the Deep - Beam Effect"] = {
72076,
},
["Surrender Or Else!: Goblin Banner Aura"] = {
72077,
},
["Pulizia BFGC"] = {
72078,
},
["Frozen Orb Health Periodic"] = {
72079,
},
["Minaccia Casuale"] = {
72084,
83878,
150211,
150212,
},
["Arrendetevi o...: Sparizione Evocazioni"] = {
72085,
},
["Surrender Or Else!: Summons Master"] = {
72086,
},
["Respinta della Bomba Cinetica"] = {
72087,
},
["Terreno Ghiacciato"] = {
72090,
134341,
134694,
139875,
139877,
139909,
139922,
163409,
215182,
215323,
216310,
246264,
261172,
261174,
300715,
300961,
303473,
303518,
303567,
335960,
336389,
345631,
353143,
353144,
372053,
372055,
372545,
374466,
385169,
387149,
387150,
388175,
394783,
395317,
1233786,
1306353,
},
["Visuale Lancio Globo di Sangue"] = {
72099,
},
["Visuale Stato Globo di Sangue"] = {
72100,
},
["Genn Vs Sylvanas"] = {
72107,
},
["Scudo della Banshee"] = {
72112,
},
["Lamento della Regina Banshee"] = {
72113,
},
["Liam Sylvanas Dummy"] = {
72115,
},
["Spara a Liam"] = {
72116,
},
["Un'Goro Pylon Beam Effect - West"] = {
72117,
},
["Surrender Or Else!: Faceless of the Deep - Freeze Anim"] = {
72126,
},
["Un'Goro: Titan Vision (See Invis 03)"] = {
72127,
},
["Un'Goro: Titan Vision (See Invis 03) (5 sec duration)"] = {
72128,
},
["Un'Goro: Titan Invisibility (Invis 03)"] = {
72129,
},
["Visuale Attivazione Spirito"] = {
72130,
},
["Rimozione Sangue Potenziato"] = {
72131,
},
["Dolore e Sofferenza"] = {
72133,
74115,
74116,
74117,
93581,
93605,
93608,
93609,
390689,
1215094,
},
["Minaccia Sanguebieco"] = {
72135,
},
["Sanguebieco Periodico"] = {
72136,
},
["Un'Goro Pylon Cosmetic - West"] = {
72138,
},
["Un'Goro Pylon Cosmetic - North"] = {
72139,
},
["Un'Goro Pylon Beam Effect - North"] = {
72140,
},
["Un'Goro Pylon Beam Effect - East"] = {
72141,
},
["Un'Goro Pylon Cosmetic - East"] = {
72142,
},
["Residuo di Morbo Arancione"] = {
72144,
},
["Residuo di Morbo Verde"] = {
72145,
},
["Quest - J.D. Collie - Any Pylon Quest Completed"] = {
72150,
},
["Quest - J.D. Collie - Any Pylon Quest Completed Forcecast"] = {
72152,
},
["Sete Placata"] = {
72154,
183848,
},
["Raccolta Esemplare di Morbo"] = {
72155,
},
["Petalorosso Illusorio"] = {
72156,
},
["Quest Phase 06"] = {
72157,
},
["The Shaper's Terrace - Portal to Terrace Effect"] = {
72158,
},
["La Terrazza del Modellatore - Portale per la Terrazza"] = {
72159,
},
["La Terrazza del Modellatore - Effetto Portale per l'Accampamento dei Grant"] = {
72160,
},
["La Terrazza del Modellatore - Portale per l'Accampamento dei Grant"] = {
72161,
},
["Torna da Nablya"] = {
72165,
},
["Ever Watching From Above - Bloodpetal Aura"] = {
72168,
},
["Chiama Bestia di Sangue"] = {
72172,
72173,
72356,
72357,
72358,
},
["Pterrordattilo Illusorio"] = {
72174,
},
["Ever Watching From Above - Pterrordax Teleport Effect"] = {
72175,
},
["Legame Sanguigno"] = {
72176,
72178,
72195,
72202,
276091,
355761,
355767,
355768,
355769,
355804,
357347,
359395,
359420,
359421,
359422,
},
["Pteroscatto"] = {
72177,
},
["Ever Watching From Above - Pterrordax Aura"] = {
72179,
},
["Aggro Nearest Slave"] = {
72180,
},
["Gorilla Illusorio"] = {
72181,
},
["Ever Watching From Above - Gorilla Teleport Effect"] = {
72182,
},
["Conoscenza del Gorilla"] = {
72183,
},
["Conoscenza del Pestatore"] = {
72184,
},
["Conoscenza del Tuonatore"] = {
72185,
},
["Ever Watching From Above - Gorilla Kill Credit"] = {
72186,
},
["Ever Watching From Above - Gorilla Aura"] = {
72187,
},
["Diemetradonte Illusorio"] = {
72189,
},
["Umanoidi Morsi"] = {
72190,
},
["Ever Watching From Above - Diemetradon Teleport Effect"] = {
72191,
},
["Ever Watching From Above - Diemetradon Kill Credit"] = {
72192,
},
["Ever Watching From Above - Pterrordax Kill Credit"] = {
72193,
},
["Ever Watching From Above - Diemetradon Aura"] = {
72197,
},
["Rabbia Torturata"] = {
72203,
257296,
},
["Jump Charge Unit"] = {
72204,
82101,
86212,
124388,
124497,
305768,
},
["Raggio della Forgia di Mograine II"] = {
72209,
},
["Summon Shadowmourne Bunny"] = {
72212,
},
["Ascia Tenebranima"] = {
72213,
},
["Dilatazione Gastrica"] = {
72214,
72219,
72231,
212383,
},
["Aura di Trappola Gelida"] = {
72217,
80019,
},
["Fortuna degli Audaci"] = {
72221,
},
["Freccia Maledetta"] = {
72222,
},
["Esplosione Gastrica"] = {
72227,
},
["Spirito Indebolito"] = {
72232,
191995,
},
["Evocazione: Generale Urlaguerra"] = {
72236,
},
["Ever Watching From Above - Bloodpetal Objective Complete Effect"] = {
72237,
},
["Evocazione: Sylvanas"] = {
72238,
85150,
85864,
186524,
186551,
186563,
366540,
},
["Evocazione: Maestro"] = {
72239,
167419,
},
["Eliminatore C.A."] = {
72240,
},
["Ever Watching From Above - Bloodpetal Teleport Effect"] = {
72241,
},
["Zero Energia + Zero Rigenerazione"] = {
72242,
},
["Free The Captives: Summon Oomlot Shaman"] = {
72243,
},
["Tromba di Ithis"] = {
72244,
},
["Evocazione: Crenshaw"] = {
72245,
},
["Bomba di Ferro"] = {
72246,
72247,
159386,
168404,
168406,
},
["Discarded Supplies Call For Help Forcecast"] = {
72248,
},
["Fuoco dei Mari"] = {
72250,
},
["Marchio del Campione Caduto"] = {
72254,
72255,
72256,
72260,
72293,
},
["Rimozione Marchio del Campione Caduto"] = {
72257,
},
["Tiro di Ghiaccio"] = {
72268,
},
["Attivatore Gas Vile"] = {
72285,
},
["Invincibile"] = {
72286,
},
["Evocazione: Attivatore Gas Vile"] = {
72287,
},
["Frost Infusion Quest Credit"] = {
72289,
},
["Lama Infusa di Gelo"] = {
72290,
},
["Infusione del Gelo"] = {
72292,
371887,
372565,
372568,
373727,
386046,
1308625,
},
["Cibo Rifugiati"] = {
72294,
},
["Evocazione: Poltiglia Malleabile"] = {
72298,
},
["Attivatore Evocazione: Poltiglia Malleabile"] = {
72299,
},
["Visuale Raggio di Sangue Gamba Destra"] = {
72301,
},
["Visuale Raggio di Sangue Gamba Sinistra"] = {
72302,
},
["Visuale Raggio di Sangue Mano Sinistra"] = {
72303,
},
["Visuale Raggio di Sangue Mano Destra"] = {
72304,
},
["Sbarramento delle Anime"] = {
72305,
255982,
271031,
271033,
271034,
271038,
275448,
287535,
287548,
287556,
1277099,
1280307,
1292384,
1292391,
},
["Visuale Dardo di Sangue Crepuscolare"] = {
72313,
},
["Circolo di Distruzione"] = {
72320,
},
["BFGC - Attempt to Start"] = {
72328,
},
["Lancio del Pugnale Avvelenato"] = {
72333,
},
["Impatto Consegna a Razzo"] = {
72337,
},
["Lancio Razzo di Salvataggio"] = {
72339,
},
["Teleport Players on Victory"] = {
72340,
186426,
},
["Creatura Allucinatoria"] = {
72341,
},
["Allucinazione"] = {
72342,
72343,
72344,
150693,
150694,
150695,
150696,
154137,
154219,
154260,
154280,
188821,
188828,
188879,
188880,
188882,
201765,
203140,
220140,
245050,
400160,
},
["Lock Players and Tap Chest"] = {
72346,
72347,
},
["Evocazione: Scialuppa di Salvataggio a Razzo"] = {
72348,
},
["[BFGC] Completo"] = {
72349,
},
["Liam Slain Dummy"] = {
72361,
},
["Pozzo della Corruzione"] = {
72362,
},
["Carne Corrotta"] = {
72363,
},
["Rocket Rescue Pack Blastoff"] = {
72364,
75710,
},
["Potenza del Sangue"] = {
72370,
72371,
},
["Terenas Menethil"] = {
72372,
},
["Zaino Razzo Attivato"] = {
72374,
},
["Segnala Bersaglio"] = {
72375,
},
["Esplosione di Sangue"] = {
72378,
72379,
72380,
224056,
257252,
276936,
276938,
276958,
323544,
332335,
454008,
1277694,
},
["Potere della Tartaruga"] = {
72381,
125343,
125349,
},
["Canale Potere della Tartaruga"] = {
72382,
},
["Tocco Corrotto"] = {
72383,
149207,
149209,
185494,
206019,
206020,
318785,
318788,
318875,
318880,
},
["Sparizione Reietti"] = {
72384,
},
["Minaccia Banshee"] = {
72386,
},
["Banshee Periodico"] = {
72387,
},
["Sulla Piattaforma di Osservazione"] = {
72388,
},
["Vana Speranza"] = {
72390,
72391,
72393,
72395,
72396,
72397,
},
["Lancio Inverso Cavalca Tartaruga"] = {
72394,
},
["Gelidanima Rotta"] = {
72398,
72399,
72405,
},
["Nome Immagine Speculare Trasformazione Mutata"] = {
72401,
72402,
},
["Evocazione: Gelidanima Rotta"] = {
72406,
72407,
73017,
73021,
74081,
},
["Runa del Sangue"] = {
72408,
72409,
72410,
1233480,
1233572,
},
["Shadowmourne Quest Accept"] = {
72411,
},
["Campione Forgiato dal Gelo"] = {
72412,
},
["Item - Icecrown Reputation Ring Melee"] = {
72413,
},
["Difensore Forgiato dal Gelo"] = {
72414,
},
["Item - Icecrown Reputation Ring Tank Trigger"] = {
72415,
},
["Saggio Forgiato dal Gelo"] = {
72416,
},
["Item - Icecrown Reputation Ring Caster Trigger"] = {
72417,
},
["Conoscenza Gelida"] = {
72418,
},
["Item - Icecrown Reputation Ring Healer Trigger"] = {
72419,
},
["Evocazione: Terenas"] = {
72420,
},
["Assalto Vibrante"] = {
72422,
},
["Resurrezione di Massa"] = {
72423,
72429,
113134,
151170,
212036,
360447,
398418,
398427,
461532,
1215250,
},
["Infusione Vitale"] = {
72424,
72465,
315603,
315668,
326683,
356188,
385940,
397354,
},
["Disperazione Incombente"] = {
72426,
119583,
},
["Dolore Indicibile"] = {
72428,
75590,
76497,
119584,
},
["Orrore Profanatore"] = {
72435,
341945,
},
["Puntamento Dummy Dilatazione Gassosa"] = {
72437,
},
["Piaga Mutata"] = {
72451,
72454,
72745,
},
["Conservazione dell'Anima"] = {
72466,
},
["Evocazione: Alexandros"] = {
72468,
},
["Genera Alexandros"] = {
72469,
},
["Pipistrello Cavalcabile Catturato"] = {
72472,
},
["Vola Indietro"] = {
72473,
72849,
},
["HFS General Dummy"] = {
72474,
},
["HFS General Dummy Forcecast"] = {
72475,
},
["AI Cast HFS Master"] = {
72476,
},
["Evocazione: Spiriti"] = {
72478,
115148,
},
["Evocazione: E-Mi 01 Lenta"] = {
72514,
},
["A-Me 01 Escort Quest Credit"] = {
72515,
},
["Evocazione: E-Mi 01 Media"] = {
72516,
},
["Evocazione: E-Mi 01 Veloce"] = {
72517,
},
["Chiamata di Aiuto per Rifornimenti Abbandonati"] = {
72519,
},
["Lancio Rum Incendiario"] = {
72520,
},
["Visuale Bassa Tenebranima"] = {
72521,
},
["Visuale Alta Tenebranima"] = {
72523,
},
["Evocazione: Veicolo Pimento"] = {
72524,
},
["Ghiaccio Assassino"] = {
72531,
},
["Bandiere dell'Ufficiale"] = {
72534,
},
["Richiamo di Megs"] = {
72547,
},
["Terenas Loses Inside"] = {
72572,
},
["Free The Captives: Dummy to Goblin On Death"] = {
72580,
},
["Body And Soul: Summon Yngwie's Corpse"] = {
72592,
},
["Ripristina Anima"] = {
72595,
73650,
},
["Evocazione: Grifone dei Custodi del Nord"] = {
72596,
72609,
},
["Trascinamento Corpo di Yngwie"] = {
72599,
},
["Force Cast Summon Gryphon"] = {
72600,
72610,
},
["Evocazione: Regina dei Gigantosauri"] = {
72601,
},
["Attivatore Periodico Raffica di Razzi"] = {
72602,
},
["Body And Soul: Send Spawn Event"] = {
72604,
},
["Body And Soul: AICast Throw Yngwie's Body"] = {
72605,
},
["Fornisci Armatura"] = {
72612,
},
["Teletrasporto per Naxxramas - Uscita di Saffiron"] = {
72613,
},
["Body And Soul: Blue Flame"] = {
72614,
},
["Lancio Armatura di Maximillian"] = {
72616,
},
["Teletrasporto per Naxxramas - Entrata di Saffiron"] = {
72617,
},
["Rimozione Piaga Mutata"] = {
72618,
},
["Update Pimento's Spells"] = {
72626,
},
["Area Antimagia (Piccola)"] = {
72628,
},
["Pozzo delle Anime (Piccolo)"] = {
72630,
},
["Body And Soul: Yngwie's Body Dragging Aura"] = {
72631,
},
["Body And Soul: Yngwie's Body Dragging Trigger"] = {
72632,
},
["Body And Soul: Yngwie's Body Dragging Aura Offtime"] = {
72634,
},
["Body And Soul: Throw Yngwie's Body"] = {
72642,
},
["Body And Soul: AICast Send Spawn Event"] = {
72643,
},
["Body And Soul: Yngwie's Body Transform"] = {
72646,
},
["Body And Soul: Yngwie's Body - Master"] = {
72652,
},
["Attivatore Periodico Raffica Seghettata"] = {
72653,
},
["Raffica Seghettata"] = {
72654,
},
["Anima e Corpo: Sparizione Evocazioni"] = {
72655,
},
["Body And Soul: Character Force Cast From Gossip"] = {
72656,
},
["Body And Soul: Create Yngwie's Body"] = {
72658,
},
["Lancio Carne di Iena"] = {
72659,
},
["Pirati Ardenti"] = {
72660,
},
["Generazione Esca Silitide"] = {
72661,
},
["Missione Fase 07"] = {
72676,
},
["Evocazione: Silitide Catturato"] = {
72677,
},
["Force Player to Summon Captured Silithid"] = {
72678,
},
["Anima Mietuta"] = {
72679,
73028,
158800,
158974,
209087,
},
["Cattura Silitide"] = {
72681,
},
["Aggiorna Aure Cattedrale"] = {
72683,
},
["Uccisione Carne da Cannone"] = {
72685,
},
["Rope Ladder - Port Side - Forcecast"] = {
72686,
80692,
},
["Scala di Corda - Babordo"] = {
72689,
80693,
},
["Rope Ladder - Starboard Side - Forcecast"] = {
72690,
},
["Scala di Corda - Tribordo"] = {
72691,
},
["Sono una Barca a Remi (Respiro)"] = {
72692,
},
["Town-In-A-Box: Under Attack: Fire Cannon - NPC"] = {
72695,
},
["Sono una Barca a Remi (Testa)"] = {
72697,
},
["Charge Target Dest (No Log)"] = {
72700,
107981,
183537,
},
["Evocazione: Spezzamaree"] = {
72707,
},
["Carica dello Spezzamaree"] = {
72709,
},
["Barca a Remi Affonda"] = {
72710,
},
["Evocazione: Anime"] = {
72711,
273081,
273082,
273083,
273084,
273085,
1289040,
},
["Aura Generazione Falric/Marwyn"] = {
72712,
},
["Pelle Resistente"] = {
72723,
},
["Immunità di Valithria"] = {
72724,
},
["Sparizione Gelidanima"] = {
72726,
},
["Cosmetic - Plague Strike State - Green"] = {
72727,
},
["Equipaggiamento Gelidanima"] = {
72729,
},
["Controllo del Brulicatore"] = {
72736,
},
["Spara con il Cannone"] = {
72741,
},
["Tempo di Recupero di Volontà dei Reietti"] = {
72752,
},
["Impatto del Cannone dei Custodi del Nord"] = {
72755,
},
["PvP - Racial + PvP Trinket Shared Trigger (DPS + Tanks)"] = {
72757,
},
["Force Player to Ride Rocket Rescue Vehicle"] = {
72759,
},
["General Trigger 1 (Target Summoner)"] = {
72760,
},
["Gilneas - Viaggio in Carrozza"] = {
72761,
},
["Rocket Rescue Boat Entry Trigger"] = {
72765,
},
["Scia di Feromoni"] = {
72766,
123106,
123120,
},
["Evocazione: Carrozza"] = {
72767,
},
["Odore del Sangue"] = {
72769,
72771,
81690,
123857,
124389,
124390,
124434,
125478,
126063,
158712,
158713,
169752,
188504,
193532,
196801,
196828,
196838,
198800,
210663,
210664,
213887,
213888,
270588,
277679,
277731,
285564,
285646,
322871,
342794,
374030,
381799,
394080,
1265355,
1265399,
1310378,
1310428,
1310433,
1310434,
},
["Abracadavere!"] = {
72770,
},
["Evocazione: Cavallo di Montagna Grosso"] = {
72772,
},
["Forcecast Summon Stout Mountain Horse"] = {
72773,
},
["Gilneas - Tal'doren - Summon Lorna"] = {
72774,
},
["Gilneas - Tal'doren - Summon Godfrey"] = {
72775,
},
["Gilneas - Tal'doren - Summon Greymane"] = {
72776,
},
["Tal'doren Master"] = {
72777,
},
["Cosmetic - Plague Strike State - Red"] = {
72778,
},
["Completamento Ultimo Baluardo"] = {
72788,
72799,
},
["Learn Worgen Racials 1"] = {
72792,
},
["Dominatore della Progenie del Gelo Glaciale"] = {
72807,
},
["Dominatore della Progenie del Gelo Insanguinato"] = {
72808,
},
["Tal'doren Event Cleanup"] = {
72818,
},
["Lorna Pings Crowley"] = {
72819,
},
["Forcecast Lorna Pings Crowley"] = {
72820,
},
["Godfrey Pings Crowley"] = {
72821,
},
["Forcecast Godfrey Pings Crowley"] = {
72822,
},
["Greymane Pings Crowley"] = {
72823,
},
["Forcecast Greymane Pings Crowley"] = {
72824,
},
["Forcecast Tal'doren Cleanup"] = {
72825,
},
["Forcecast Tal'doren Master"] = {
72829,
},
["Esperimento Volatile"] = {
72840,
},
["B.C. Eliminator: Fire Cannon - Cover"] = {
72844,
},
["Elusione della piaga"] = {
72846,
},
["Colloca le Offerte Consacrate"] = {
72853,
},
["Apprendi la Doppia Forma"] = {
72857,
},
["Cosmetic - Stun (no Head Swirl)"] = {
72866,
388097,
},
["Morso Worgen"] = {
72870,
},
["Bandiere"] = {
72880,
},
["Infezione Recente"] = {
72884,
},
["Zombies vs. Super Booster Rocket Boots: Damage - Trigger"] = {
72885,
},
["Zombies vs. Super Booster Rocket Boots: Damage - Effect"] = {
72886,
},
["Stivali Razzo Superpotenziati"] = {
72887,
72891,
},
["Zombies vs. Super Booster Rocket Boots: Summon Spell"] = {
72889,
},
["Arma da Campo di Paxton"] = {
72894,
},
["Spari con il Cannone"] = {
72896,
},
["Zombies vs. Super Booster Rocket Boots: AICast on Enter Seat"] = {
72897,
},
["Start Halls of Reflection Quest AE"] = {
72900,
},
["Forcecast Fire Cannon"] = {
72909,
},
["Cerimonia Teletrasporto Arthas"] = {
72915,
},
["Lancio dello Scudo di Maximillian"] = {
72916,
},
["Aura Curativa di Maximillian"] = {
72917,
},
["Impresa"] = {
72928,
72959,
128545,
158942,
171631,
186489,
186493,
216968,
229676,
232699,
232700,
253750,
254759,
298316,
314181,
328808,
392838,
1223307,
},
["Trasformazione Zombi"] = {
72935,
},
["Three Little Pygmies: Summon Goblin Zombie - Oystein Nord"] = {
72936,
},
["Three Little Pygmies: Summon Goblin Zombie - Oystein Sor"] = {
72937,
},
["Three Little Pygmies: Summon Goblin Zombie - Oystein Ost"] = {
72938,
},
["Three Little Pygmies: Turtle Power"] = {
72939,
},
["Three Little Pygmies: Soul Missile"] = {
72941,
},
["Cosmetic - Explode, then Burn"] = {
72942,
317961,
},
["Zombies vs. Super Booster Rocket Boots: New Boots from Gossip"] = {
72948,
},
["Evocazione: Orco Bruciante"] = {
72950,
},
["Force Player to Summon Rocket Rescue Boat"] = {
72956,
},
["Chiamata dello Zannapiatta"] = {
72957,
},
["Verme Marcio"] = {
72962,
},
["Morso Mangiacarne"] = {
72967,
},
["Rocket Boot Boost: Destroy Quest Accept"] = {
72970,
},
["Stivali Razzo Infusi di Polverina Divertente"] = {
72971,
74028,
},
["Brulicatore Controllato Mentalmente"] = {
72976,
},
["Force Player to Summon Mind-Controlled Swarmer"] = {
72977,
},
["Rilascia Gridoatroce"] = {
72978,
178663,
},
["Force Player to Cast Event"] = {
72979,
},
["Completo da Ogre Restaurato"] = {
72984,
},
["Generic Gossip Trigger"] = {
72990,
},
["Volcanoth!: Earthquake"] = {
72993,
},
["Lama dell'Ombra"] = {
72995,
413523,
},
["Force Player to cast Generic Gossip Trigger"] = {
72997,
},
["Volcanoth!: Bootzooka - Extra FX"] = {
73000,
},
["BFGC - Teletrasporto Locazione 1"] = {
73002,
},
["BFGC - Teletrasporto Locazione 2"] = {
73006,
},
["BFGC - Teletrasporto Locazione 3"] = {
73007,
},
["BFGC - Teletrasporto Locazione 4"] = {
73008,
},
["BFGC - Teletrasporto Locazione 5"] = {
73009,
},
["BFGC - Teletrasporto Locazione 6"] = {
73010,
},
["BFGC - Teletrasporto Locazione 7"] = {
73011,
},
["Teletrasporto per l'Azione"] = {
73012,
},
["Impeto del Gelo"] = {
73014,
},
["Volcanoth!: Cosmetic Flame Breath"] = {
73016,
},
["Rogue Class Crit/Dodge Debuff"] = {
73059,
},
["Volcanoth!: Kill Credit"] = {
73060,
},
["Missione Fase 08"] = {
73065,
},
["Scarpzooka"] = {
73066,
},
["Lancio Bocconcino"] = {
73068,
},
["Esortazione Terrificante"] = {
73070,
434151,
458478,
},
["Provoca Morbosus"] = {
73075,
},
["Visuale Teletrasporto Stanza di Gelidanima"] = {
73078,
},
["Volcanoth!: Fire Jet"] = {
73080,
},
["Rilascia Radiageigatron"] = {
73082,
},
["Evocazione: Lilian Voss"] = {
73084,
91874,
202758,
202837,
},
["Evocazione: Flagello di Albamorta"] = {
73085,
},
["Evocazione: Non Morto Casuale"] = {
73086,
},
["Morte Imminente!"] = {
73090,
},
["Canalizzazione Natura"] = {
73093,
232985,
262736,
275766,
417505,
419440,
464010,
},
["Respiro Vulcanico"] = {
73097,
},
["Scarlet Cannibalize Tracking Aura"] = {
73099,
},
["Scarlet Cannibalize Spacer Aura"] = {
73101,
},
["Old Friends: Summon Flying Bomber"] = {
73105,
},
["Deathknell - Class Credit Periodic"] = {
73106,
},
["Deathknell - Class Credit Forcecast"] = {
73107,
},
["Guinzaglio per Murloc"] = {
73108,
95847,
},
["Evocazione: Saltatore Pinnainfame Catturato"] = {
73109,
},
["Summon Puddlejumper: Force Cast"] = {
73110,
},
["Old Friends: Giant Fireball Bunny State - Trigger"] = {
73111,
},
["Old Friends: Sassy Yell 02"] = {
73112,
},
["Volcanoth!: Flying Bomber's Rope Ladder"] = {
73116,
},
["Volcanoth!: Imminent Death Area Controller"] = {
73125,
},
["Old Friends: Summon Giant Fireball Bunny"] = {
73127,
},
["Summon Zuni (Lvl 4) Aura"] = {
73130,
},
["Summon Zuni (Lvl 4)"] = {
73131,
},
["Aura Guardiana di Zuni"] = {
73132,
},
["Girino Spaventato"] = {
73133,
},
["Aura Girino Spaventato"] = {
73134,
},
["Old Friends: Quest Accept & Bind"] = {
73135,
},
["Evocazione: Vite con Esplosione del Terreno"] = {
73136,
},
["Macchina Volante di Sassy"] = {
73137,
},
["Bastonpruno"] = {
73141,
},
["Old Friends: Flying Bomber's Rope Ladder"] = {
73149,
},
["Evocazione: Infiltrato Worgen"] = {
73150,
},
["Rune Verdi"] = {
73151,
},
["Vecchi Amici: Sparizione Evocazioni"] = {
73153,
},
["Volcanoth!: Dummy to Sassy Hardwrench"] = {
73156,
},
["Fumo Visione di Vol'jin"] = {
73158,
},
["Riproduci Filmato"] = {
73159,
93477,
107000,
110112,
226860,
226866,
226867,
228642,
228643,
228644,
},
["Vigilanza"] = {
73162,
114030,
122710,
253738,
253877,
253879,
253882,
253885,
253886,
253887,
355989,
355991,
454679,
454680,
},
["Cosmetic - Corpse Explosion"] = {
73163,
251295,
},
["Tap Valanar"] = {
73164,
73165,
},
["Worgen Infiltrator - Summon Stealth Trail"] = {
73167,
},
["Riti della Visione"] = {
73169,
},
["Attivatore Periodico Gas Lacrimogeno"] = {
73170,
},
["Old Friends: Area Trigger 1 Bunny to Character"] = {
73171,
},
["Old Friends: Giant Fireball Bunny Fiery End"] = {
73172,
},
["Call of the Shoveltusk <DND>"] = {
73175,
73176,
},
["Summon Worgen Dust Bunny"] = {
73179,
},
["Evocazione: Ombra di Agamand"] = {
73180,
},
["Old Friends: Giant Fireball Bunny State - Visual 01"] = {
73181,
},
["Old Friends: Giant Fireball Bunny State - Visual 02"] = {
73182,
},
["Summon Shadow of Agamand - Force Cast"] = {
73183,
},
["Summon Shadow of Agamand (NPC Version)"] = {
73184,
},
["Vecchi Amici: Urlo di Sassy 03"] = {
73185,
},
["Old Friends: Area Trigger 2 Bunny to Character"] = {
73186,
},
["Old Friends: Area Trigger 3 Bunny to Character"] = {
73187,
},
["Vecchi Amici: Urlo di Sassy 04"] = {
73188,
},
["Old Friends: Flying Bomber's On Fire"] = {
73191,
},
["Old Friends: Flying Bomber's Smoking"] = {
73192,
},
["Volcanoth!: Volcanoth Dead Explosion"] = {
73193,
},
["Volcanoth!: Summon Volcanoth Dead Explosion Bunny"] = {
73194,
},
["Old Friends: Area Trigger 4 Bunny to Character"] = {
73195,
},
["Vecchi Amici: Urlo di Sassy 05"] = {
73196,
},
["Old Friends: Area Trigger 5 Bunny to Character"] = {
73197,
},
["Vecchi Amici: Urlo di Sassy 06"] = {
73198,
},
["Giocattoli - Esplosivi Silitidi"] = {
73199,
},
["Vecchi Amici: Urlo di Sassy 07"] = {
73200,
},
["Old Friends: Area Trigger 6 Bunny to Character"] = {
73201,
},
["Old Friends: Bomber Speed Up"] = {
73203,
},
["Reazione Forzata Silitide"] = {
73204,
},
["Individua Invisibilità Missione 4"] = {
73206,
82336,
84190,
85311,
88516,
88654,
92549,
97744,
},
["Percepisci Feromoni"] = {
73207,
},
["Evocazione: Straziatore Grinfiarossa Posseduto"] = {
73208,
},
["Forcecast Summon Bloodtalon Thrasher"] = {
73209,
},
["Mostra Specchio"] = {
73210,
},
["Detonazione Silitide"] = {
73211,
},
["Emote - Shout (No Sheath)"] = {
73213,
},
["Teletrasporto: Narain Veravite"] = {
73214,
},
["Hazzali Hive Credit Spell"] = {
73215,
},
["Old Friends: Area Trigger 7 Bunny to Character"] = {
73216,
},
["Vecchi Amici: Urlo di Sassy 08"] = {
73217,
},
["Emote - Sit (No Sheath)"] = {
73220,
},
["Corniola Ardita"] = {
73222,
},
["Corniola Delicata"] = {
73223,
},
["Corniola Sfolgorante"] = {
73224,
},
["Corniola Brillante"] = {
73225,
},
["Corniola Precisa"] = {
73226,
},
["Zefirite Solida"] = {
73227,
},
["Zefirite Sfavillante"] = {
73228,
},
["Zefirite Tempestosa"] = {
73229,
},
["Zefirite Rigida"] = {
73230,
},
["Alicite Scaltra"] = {
73231,
},
["Alicite Liscia"] = {
73232,
},
["Alicite Mistica"] = {
73233,
},
["Alicite Rapida"] = {
73234,
},
["Attivatore Terremoto"] = {
73235,
},
["Alicite Fratturata"] = {
73239,
},
["Pietra Notturna Assoluta"] = {
73240,
},
["Pietra Notturna Mutevole"] = {
73241,
},
["Pietra Notturna del Difensore"] = {
73242,
},
["Pietra Notturna Eterna"] = {
73243,
},
["Pietra Notturna del Guardiano"] = {
73244,
},
["Pietra Notturna Purificata"] = {
73245,
},
["Pietra Notturna Intagliata"] = {
73246,
},
["Pietra Notturna Scintillante"] = {
73247,
},
["Pietra Notturna Astiosa"] = {
73248,
},
["Pietra Notturna Velata"] = {
73249,
},
["Pietra Notturna Accurata"] = {
73250,
},
["Impatto della Bomba Distruggipirati"] = {
73256,
},
["Bomba Distruggipirati"] = {
73257,
},
["Essonite Lucida"] = {
73258,
},
["Essonite Risoluta"] = {
73259,
},
["Essonite Incisa"] = {
73260,
},
["Essonite Mortale"] = {
73262,
},
["Essonite Possente"] = {
73263,
},
["Essonite Feroce"] = {
73264,
},
["Essonite Abile"] = {
73265,
},
["Essonite Sprezzante"] = {
73266,
},
["Essonite Esperta"] = {
73267,
},
["Essonite Capace"] = {
73268,
},
["Essonite Eccellente"] = {
73269,
},
["Essonite Astuta"] = {
73270,
},
["Essonite Affilata"] = {
73271,
},
["Diaspro Regale"] = {
73272,
},
["Diaspro Svelto"] = {
73273,
},
["Diaspro Scheggiato"] = {
73274,
},
["Diaspro Penetrante"] = {
73275,
},
["Diaspro Stabile"] = {
73276,
},
["Diaspro Vigoroso"] = {
73277,
},
["Diaspro Fulmineo"] = {
73278,
},
["Diaspro Poderoso"] = {
73279,
},
["Diaspro Zen"] = {
73280,
},
["Diaspro del Sensei"] = {
73281,
},
["Rifle Stand"] = {
73282,
},
["Creature Sparkle Vision Aura"] = {
73283,
},
["Creature Sparkles"] = {
73284,
},
["Fucile in Spalla"] = {
73285,
279951,
},
["Fucile Pronto"] = {
73286,
73911,
279953,
},
["Piazzamento Candela del Richiamo"] = {
73287,
},
["Idle .1 sec"] = {
73289,
},
["Ripara Statuetta - Pantera Demoniaca"] = {
73290,
},
["Esplosione di Grugnotonante"] = {
73293,
},
["Raggio Energetico del Fuoco dei Mari"] = {
73294,
},
["Evocazione: Aura Manifestazione"] = {
73295,
},
["Distruzione Fuoco dei Mari"] = {
73296,
},
["Scarica Congelante"] = {
73297,
321893,
},
["Rigenerazione Mana Folle"] = {
73299,
},
["Summon Zuni (Lvl 2)"] = {
73302,
},
["Summon Zuni (Lvl 2) Forcecast"] = {
73303,
},
["Shadowy Aura"] = {
73304,
},
["Shadowy Aura - Uber"] = {
73305,
},
["Summon Lilian Voss (Guardian)"] = {
73306,
},
["Esplosione Cerebrale di Lilian"] = {
73307,
},
["Salto dell'Ombra di Lilian"] = {
73308,
407583,
},
["Presa Mortale di Lilian"] = {
73309,
407584,
},
["Alliance Defense Credit"] = {
73310,
},
["Evocazione: Orda"] = {
73311,
180923,
181907,
181910,
241211,
284196,
},
["Evocazione: 4 Orda"] = {
73312,
},
["Nerodestriero Cremisi"] = {
73313,
},
["Evocazione: Scialuppa di Salvataggio a Razzo dell'Alleanza"] = {
73314,
},
["Force Player to Summon Rocket Rescue Boat A"] = {
73315,
},
["Illustre Gran Maestro Orefice"] = {
73319,
},
["Illusione dei Nani del Gelo"] = {
73320,
},
["Effetto Aumento di Livello - Blu"] = {
73322,
},
["Portale: Dalaran"] = {
73324,
135253,
181008,
200186,
209812,
215151,
230156,
396418,
},
["Balzo della Fede"] = {
73325,
92832,
92833,
95751,
97640,
97817,
173133,
335355,
335373,
335389,
336471,
346428,
346429,
384975,
440206,
441464,
441467,
441471,
441472,
449003,
},
["Insegna dell'Araldo della Luce"] = {
73326,
},
["Repel The Paratroopers: Summon Alliance Paratrooper"] = {
73327,
},
["Emote - Question (No Sheath)"] = {
73330,
},
["Lamento degli Alti Nobili"] = {
73331,
73332,
73333,
},
["Richiamo di Vanira"] = {
73334,
},
["Rubino Infernale Ardito"] = {
73335,
},
["Rubino Infernale Delicato"] = {
73336,
},
["Rubino Infernale Sfolgorante"] = {
73337,
},
["Rubino Infernale Brillante"] = {
73338,
},
["Rubino Infernale Preciso"] = {
73339,
},
["Zaffiro Oceanico Solido"] = {
73340,
},
["Zaffiro Oceanico Sfavillante"] = {
73341,
},
["Zaffiro Oceanico Tempestoso"] = {
73343,
},
["Zaffiro Oceanico Rigido"] = {
73344,
},
["Ambra Pregiata Scaltra"] = {
73345,
},
["Ambra Pregiata Liscia"] = {
73346,
},
["Ambra Pregiata Mistica"] = {
73347,
},
["Ambra Pregiata Rapida"] = {
73348,
},
["Ambra Pregiata Fratturata"] = {
73349,
},
["Occhio Demoniaco Assoluto"] = {
73350,
},
["Occhio Demoniaco Mutevole"] = {
73351,
},
["Occhio Demoniaco del Difensore"] = {
73352,
},
["Occhio Demoniaco Eterno"] = {
73353,
},
["Occhio Demoniaco del Guardiano"] = {
73354,
},
["Occhio Demoniaco Purificato"] = {
73355,
},
["Occhio Demoniaco Intagliato"] = {
73356,
},
["Occhio Demoniaco Scintillante"] = {
73357,
},
["Occhio Demoniaco Astioso"] = {
73358,
},
["Occhio Demoniaco Velato"] = {
73359,
},
["Occhio Demoniaco Accurato"] = {
73360,
},
["Topazio Ardente Lucido"] = {
73361,
},
["Topazio Ardente Risoluto"] = {
73362,
},
["Cosmetic - Parachute (Visual Only - Underwater Cancel)"] = {
73363,
},
["Topazio Ardente Inciso"] = {
73364,
},
["Topazio Ardente Mortale"] = {
73365,
},
["Topazio Ardente Possente"] = {
73366,
},
["Topazio Ardente Feroce"] = {
73367,
},
["Topazio Ardente Abile"] = {
73368,
},
["Topazio Ardente Sprezzante"] = {
73369,
},
["Topazio Ardente Esperto"] = {
73370,
},
["Topazio Ardente Capace"] = {
73371,
},
["Topazio Ardente Eccellente"] = {
73372,
},
["Topazio Ardente Astuto"] = {
73373,
},
["Topazio Ardente Affilato"] = {
73374,
},
["Smeraldo Onirico Regale"] = {
73375,
},
["Smeraldo Onirico Svelto"] = {
73376,
},
["Smeraldo Onirico Scheggiato"] = {
73377,
},
["Smeraldo Onirico Penetrante"] = {
73378,
},
["Smeraldo Onirico Stabile"] = {
73379,
},
["Smeraldo Onirico Vigoroso"] = {
73380,
},
["Smeraldo Onirico Fulmineo"] = {
73381,
},
["Smeraldo Onirico Poderoso"] = {
73382,
},
["Smeraldo Onirico Zen"] = {
73383,
},
["Smeraldo Onirico del Sensei"] = {
73384,
},
["Io Sono la Legge"] = {
73385,
},
["Arresto"] = {
73387,
304945,
304947,
330845,
},
["Repel The Paratroopers: Shoot - Cover"] = {
73388,
},
["Repel The Paratroopers: Counter"] = {
73390,
},
["Cosmetic - Alpha State 100%"] = {
73391,
},
["Totem del Fiume di Mana"] = {
73393,
},
["Fiume di Mana"] = {
73394,
},
["Occhio di Chimera Ardito"] = {
73396,
},
["Occhio di Chimera Delicato"] = {
73397,
},
["Occhio di Chimera Sfolgorante"] = {
73398,
},
["Occhio di Chimera Brillante"] = {
73399,
},
["Occhio di Chimera Preciso"] = {
73400,
},
["Occhio di Chimera Solido"] = {
73401,
},
["Occhio di Chimera Sfavillante"] = {
73402,
},
["Occhio di Chimera Tempestoso"] = {
73403,
},
["Occhio di Chimera Rigido"] = {
73404,
},
["Occhio di Chimera Scaltro"] = {
73405,
},
["Occhio di Chimera Liscio"] = {
73406,
},
["Occhio di Chimera Mistico"] = {
73407,
},
["Occhio di Chimera Rapido"] = {
73408,
},
["Occhio di Chimera Fratturato"] = {
73409,
},
["Non Mancare!"] = {
73411,
},
["Mine Disposal, The Goblin Way: See Invisibility 01"] = {
73415,
},
["Sacchetto di Granate"] = {
73417,
},
["L'Ambasciatore Gaines è in Ostaggio"] = {
73418,
},
["L'Ambasciatore Gaines è Libero"] = {
73419,
},
["Mine Disposal, The Goblin Way: Satchel of Grenades - Effect"] = {
73425,
},
["See Invis 1"] = {
73426,
},
["Orgoglio di Kezan"] = {
73427,
},
["The Pride Of Kezan: Leaving Area Warning"] = {
73428,
},
["The Pride Of Kezan: Summon the Pride of Kezan"] = {
73430,
},
["The Pride Of Kezan: Force Cast Summon Bomber From Gossip"] = {
73431,
},
["Cicatrice dell'Anima"] = {
73432,
},
["Evocazione: Oracolo Minore Pinnainfame Catturato"] = {
73433,
},
["Summon Minor Oracle: Force Cast"] = {
73434,
},
["Individua Invisibilità Missione 01"] = {
73437,
},
["Individua Invisibilità Missione 02"] = {
73438,
},
["Speckle Invisibility"] = {
73439,
},
["Sparky Invisibility"] = {
73440,
},
["Evocazione: Disinfestatore Catturato"] = {
73441,
},
["Baluardo per Brill"] = {
73442,
},
["Sanders Hanging"] = {
73443,
},
["Sanders Foot Noose"] = {
73444,
},
["The Pride Of Kezan: Flight Speed Aura"] = {
73446,
},
["Catene della Sottomissione"] = {
73447,
73448,
73449,
185970,
185972,
},
["Riposo"] = {
73450,
94019,
103959,
126364,
129985,
260861,
368841,
421448,
427525,
427560,
430202,
1224911,
1273314,
1285174,
},
["Salto dell'Ombra di Lilian - Evento"] = {
73453,
},
["The Pride Of Kezan: Parachute - Master"] = {
73455,
},
["Addomesticamento Pipistrello Vampirico del Vespro"] = {
73458,
73461,
},
["Addomesticamento Orso Appestato"] = {
73459,
73462,
},
["Addomesticamento Ragno Telanotte Malvagio"] = {
73460,
73463,
},
["Diamante Spirito Tenebroso Lesto"] = {
73464,
},
["Diamante Spirito Tenebroso Caotico"] = {
73465,
},
["Diamante Spirito Tenebroso Tonificante"] = {
73466,
},
["Diamante Spirito Tenebroso Perpetuo"] = {
73467,
},
["Diamante Spirito Tenebroso Austero"] = {
73468,
},
["Diamante Spirito Tenebroso Fulgente"] = {
73469,
},
["Diamante Spirito Tenebroso Cinereo"] = {
73470,
},
["Diamante Spirito Tenebroso Rivitalizzante"] = {
73471,
},
["Diamante Spirito Tenebroso Distruttivo"] = {
73472,
},
["Diamante Spirito Tenebroso Potente"] = {
73473,
},
["Diamante Spirito Tenebroso Enigmatico"] = {
73474,
},
["Diamante Spirito Tenebroso Impassibile"] = {
73475,
},
["Diamante Spirito Tenebroso Misero"] = {
73476,
},
["Razzi Canaglia"] = {
73477,
},
["Prisma Infuocato"] = {
73478,
},
["Stretta alla Gola di Lilian"] = {
73479,
},
["The Pride Of Kezan: Gnomeregan Stealth Fighter On Fire"] = {
73481,
},
["Camuffamento da Barile"] = {
73482,
},
["The Pride Of Kezan: Pride of Kezan - Smoking"] = {
73490,
},
["The Pride Of Kezan: Pride of Kezan - On Fire"] = {
73493,
},
["Anello con Diaspro"] = {
73494,
},
["Anello d'Essonite"] = {
73495,
},
["Pendente d'Alicite"] = {
73496,
},
["Girocollo di Pietra Notturna"] = {
73497,
},
["Vera delle Lame"] = {
73498,
},
["Bivalve Abissale"] = {
73500,
},
["Trasformazione della Val'kyr"] = {
73501,
},
["Anello degli Elementi Combattenti"] = {
73502,
},
["Vera di Moebius d'Elementio"] = {
73503,
},
["Girocollo d'Elementio Attorcigliato"] = {
73504,
},
["Occhio delle Molte Morti"] = {
73505,
},
["Custode d'Elementio"] = {
73506,
},
["Raggio della Pietra Notturna"] = {
73507,
},
["Scoppiombrale"] = {
73510,
1231479,
},
["Scarico di Vapore"] = {
73511,
},
["Rivestimento Carro Lupo"] = {
73512,
},
["Fulmine Conico"] = {
73515,
74088,
76518,
76519,
76635,
77614,
},
["Siege Tank Scraping Effect"] = {
73516,
},
["Teletrasporto: Granstrippo"] = {
73517,
},
["Hyjal Intro Flight"] = {
73518,
},
["Hyjal Intro Port"] = {
73519,
},
["Anello del Distruttore d'Elementio"] = {
73520,
},
["Medaglione d'Elementio Ardente"] = {
73521,
},
["Re dei Cinghiali"] = {
73522,
},
["Rigor Mortis"] = {
73523,
357165,
1258619,
1258638,
1258640,
1315562,
},
["Resurrezione Val'kyr"] = {
73524,
},
["Trappola dell'Ombra"] = {
73525,
73529,
73530,
74282,
215724,
215727,
215732,
282584,
},
["Biancospino è Stato Ucciso"] = {
73526,
},
["Esplosione Folgorante"] = {
73527,
174499,
199686,
199687,
271148,
275384,
471303,
},
["Biancospino è Vivo"] = {
73528,
},
["Let's Ride: Quest Accept"] = {
73532,
},
["Uccisione Strega del Mare"] = {
73534,
},
["Evocazione: Trappola dell'Ombra"] = {
73539,
73540,
},
["Pantera Demoniaca"] = {
73549,
},
["Guardiano Terrigeno"] = {
73550,
},
["Serpente Ingioiellato"] = {
73551,
},
["Gufo Onirico"] = {
73552,
},
["Lost Isles Mail Bird: Mail Bag - Throw"] = {
73554,
},
["Mailbox Bunny: Find Lost Isles Mail Bird"] = {
73557,
},
["Lost Isles Mail Bird: Mail Bag - Hold"] = {
73558,
},
["Lost Isles Mail Bird: Aura Timer"] = {
73561,
},
["Maledizione della Carne"] = {
73562,
},
["Rivestimento dell'Aeroplano"] = {
73563,
},
["Cosmetic - Stun (Permanent - Head Swirl Only)"] = {
73566,
},
["Kaja'Cola Gives You IDEAS! (TM): See Quest Dungeon Set 2.0 Invisibility"] = {
73568,
},
["Gallywix Labor Mine: Earthquake Trigger"] = {
73569,
},
["Gallywix Labor Mine: Earthquake Camera Shake"] = {
73570,
},
["Summon Zuni (Lvl 4) Forcecast"] = {
73571,
},
["Spirito Bomba"] = {
73572,
134592,
134600,
134609,
134610,
},
["Guida Macchina Volante di Trecciadoppia"] = {
73573,
},
["Force Player to Mount Flying Machine"] = {
73575,
},
["Evocazione: Macchina Volante di Trecciadoppia"] = {
73577,
},
["Force Player to Summon Twinbraid's Flying Machine"] = {
73578,
},
["Evocazione: Spirito Bomba"] = {
73579,
73581,
74299,
74300,
74302,
},
["Resisti!"] = {
73580,
74739,
86332,
},
["Trigger Vile Spirit (Inside, Heroic)"] = {
73582,
},
["Kaja'Cola Zero-Uno"] = {
73583,
73599,
73605,
171388,
},
["Fjorn's Anvil - See Quest Invisibility 3 (On Summoner)"] = {
73586,
},
["Esplosione Ala Sinistra"] = {
73587,
},
["Esplosione Ala Destra"] = {
73588,
},
["Vol'jin Speak Credit"] = {
73589,
},
["Cancel Flight Aura"] = {
73590,
},
["Flying Mission Kill Credit"] = {
73591,
},
["Quest Phase - Bael'dun is Burning"] = {
73592,
},
["Libera le Loro Menti : Individua Invisibilità Missione 01 - Asso"] = {
73593,
},
["Libera le Loro Menti : Individua Invisibilità Missione 02 - Izzy"] = {
73595,
},
["Libera le Loro Menti : Individua Invisibilità Missione 03 - Gobber"] = {
73597,
},
["Vittima dello Schianto della Macchina Volante"] = {
73600,
},
["Libera le Loro Menti - Evocazione: Asso"] = {
73601,
},
["Libera le Loro Menti: Asso Liberato"] = {
73602,
},
["Kaja'Cola Gives You IDEAS! (TM): Summon Assistant Greely"] = {
73603,
},
["Kaja'Cola Gives You IDEAS! (TM): Quest Complete"] = {
73604,
},
["Gallywix Labor Mine: See Invis & Summon Controller"] = {
73606,
},
["Kaja'Cola Gives You IDEAS! (TM): On First Summons Of Assistant Greely"] = {
73607,
},
["Libera le Loro Menti - Rievocazione: Asso"] = {
73608,
},
["Libera le Loro Menti - Evocazione: Izzy"] = {
73609,
},
["Libera le Loro Menti - Rievocazione: Izzy"] = {
73610,
},
["Libera le Loro Menti - Evocazione: Gobber"] = {
73611,
},
["Libera le Loro Menti - Rievocazione: Gobber"] = {
73612,
},
["Libera le Loro Menti: Izzy Liberata"] = {
73613,
},
["Libera le Loro Menti: Gobber Liberato"] = {
73614,
},
["Kaja'Cola Gives You IDEAS! (TM): Despawn Assistant Greely"] = {
73615,
},
["Kaja'Cola Gives You IDEAS! (TM): Summon Assistant Greely Controller"] = {
73616,
},
["Intimorito"] = {
73617,
164504,
262341,
328434,
},
["Polvere Stellare"] = {
73619,
73622,
102173,
145236,
225390,
},
["Punte di Corniola"] = {
73620,
},
["Tirapugni Ingioiellato"] = {
73621,
},
["Occhiali da Sole con Strass"] = {
73623,
},
["Monocolo di Zaffiro dell'Orefice"] = {
73624,
73626,
},
["Monocolo di Rubino dell'Orefice"] = {
73625,
},
["Monocolo d'Ambra dell'Orefice"] = {
73627,
},
["Cosmetic - Billowing Smoke Cloud (Large)"] = {
73628,
},
["Evocazione: Elekk dell'Esarca"] = {
73629,
120123,
},
["Evocazione: Grande Elekk dell'Esarca"] = {
73630,
250373,
},
["Kaja'Cola Gives You IDEAS! (TM): Dummy To Assistant Greely"] = {
73631,
},
["Gallywix Labor Mine: Despawn Summoned Friends"] = {
73632,
},
["Libera le Loro Menti: Controllore Asso"] = {
73633,
},
["Libera le Loro Menti: Sparizione Asso"] = {
73634,
},
["Libera le Loro Menti: Controllore Izzy"] = {
73635,
},
["Libera le Loro Menti: Sparizione Izzy"] = {
73636,
},
["Libera le Loro Menti - Evocazione: Controllore Gobber"] = {
73637,
},
["Libera le Loro Menti: Sparizione Gobber"] = {
73638,
},
["Statuetta - Re dei Cinghiali"] = {
73639,
},
["Statuetta - Pantera Demoniaca"] = {
73640,
},
["Statuetta - Custode della Terra"] = {
73641,
},
["Statuetta - Serpente Ingioiellato"] = {
73642,
},
["Statuetta - Gufo Onirico"] = {
73643,
},
["Kaja'Cola Gives You IDEAS! (TM): Resummon Assistant Greely"] = {
73648,
},
["Mietianime"] = {
73654,
73823,
388317,
1262563,
1262567,
},
["Globo del Sole"] = {
73658,
},
["Valley of Trials - Class Credit Periodic"] = {
73661,
},
["Valley of Trials - Class Credit Forcecast"] = {
73662,
},
["Emergency Fire Cue"] = {
73664,
},
["Polvere Stellare n. 2"] = {
73667,
},
["Guardia Antincendio d'Emergenza"] = {
73668,
},
["Cosmetic - Eat Meat (no sparkles)"] = {
73669,
},
["Inferno di Bael'dun"] = {
73670,
},
["Totem dell'Estrazione del Veleno"] = {
73673,
73674,
},
["Aura dei Detriti Ardenti"] = {
73677,
},
["Evocazione: Lupo Cavalcabile di Durotar"] = {
73678,
},
["Scavo tra i Detriti"] = {
73679,
},
["Scarica della Vita"] = {
73685,
},
["From Passenger - Eject All Passengers"] = {
73690,
},
["Summon Northwatch Caravan A"] = {
73691,
},
["Pugni Fusi"] = {
73692,
101865,
101866,
101867,
126908,
126909,
126910,
224521,
224522,
407508,
407509,
},
["Fendente Elettrico"] = {
73693,
99931,
270205,
280570,
},
["Runa della Guarigione"] = {
73695,
89548,
89549,
198934,
198936,
372591,
},
["Fenditura del Vuoto"] = {
73698,
73699,
145856,
185043,
212418,
222131,
222153,
232692,
241675,
241677,
242833,
242960,
243062,
253035,
305244,
305339,
427315,
},
["Infusione del Vuoto"] = {
73700,
77461,
77470,
161578,
207048,
207058,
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
["Piede Marino"] = {
73701,
74516,
75966,
76377,
86672,
99828,
194615,
},
["Pietra dell'Anima di Scoppiaombra"] = {
73702,
},
["Throw It On The Ground!: Summon Blastshadow's Soulstone Chest"] = {
73703,
},
["Cosmetic - Soulstone Resurrection"] = {
73704,
},
["Injured Razor Hill Grunt - Cancel Feign Death"] = {
73705,
},
["Throw It On The Ground!: Dummy To Assistant Greely"] = {
73711,
},
["Arthas Court of Bones Exit Dummy"] = {
73712,
},
["Refresh Zone Auras Court of Bones"] = {
73714,
},
["Leave Submerge Bunny"] = {
73716,
},
["Conduttività"] = {
73718,
139508,
298591,
298592,
298593,
1270723,
},
["See Frazzlecraz Cave-In"] = {
73720,
},
["Tempeste Crescenti"] = {
73721,
73722,
77518,
77544,
77545,
77557,
198299,
218552,
218553,
218557,
218563,
},
["Throw It On The Ground!: Blastshadow On Death"] = {
73723,
},
["[DND] Test Cheer"] = {
73725,
},
["Teletrasporto Personaggio Alleanza"] = {
73727,
},
["Teletrasporto Personaggio Orda"] = {
73728,
},
["Drowned Screen Effect"] = {
73734,
78846,
79042,
},
["Strip Intro Invis"] = {
73735,
},
["Evocazione: Carovana dei Custodi del Nord B"] = {
73736,
},
["Evocazione: Carovana dei Custodi del Nord C"] = {
73737,
},
["Ping Questgiver"] = {
73738,
272675,
},
["Force Player Into Phase"] = {
73739,
},
["Summon Telescope 01 (Raggaran)"] = {
73741,
},
["Evocazione: Aereo da Ricognizione"] = {
73742,
},
["Wild Mine Cart Ride: Get Into The Mine Cart Trigger"] = {
73744,
},
["Wild Mine Cart Ride: Get Into The Mine Cart Effect"] = {
73745,
},
["Wild Mine Cart Ride: Summon Mine Cart"] = {
73746,
},
["Guida Carrello Minerario"] = {
73747,
86626,
261487,
},
["Force Cast Summon Survey Craft"] = {
73748,
},
["Evento Invia Generazione Naga"] = {
73749,
},
["Wild Mine Cart Ride: Exit - Master"] = {
73755,
},
["Missione Fase 09"] = {
73756,
},
["Water Walk Splash Visual"] = {
73758,
},
["Wild Mine Cart Ride: Quest Accept"] = {
73759,
},
["Colpo Naga"] = {
73760,
},
["Icecrown Player Power Increase Primer"] = {
73761,
},
["Evocazione: Telescopio 02 (Tekla)"] = {
73763,
},
["Evocazione: Telescopio 03 (Misha)"] = {
73764,
},
["Evocazione: Telescopio 04 (Zen'Taji)"] = {
73765,
},
["Wild Mine Cart Ride: Abandon Quest Check"] = {
73766,
},
["Wild Mine Cart Ride: Mine Cart Sound 01"] = {
73767,
},
["Wild Mine Cart Ride: Mine Cart Sound 02"] = {
73768,
},
["[DND] Salute Quest Valid"] = {
73770,
},
["[DND] Salute Quest Credit"] = {
73771,
},
["Cannocchiale di Thonk"] = {
73817,
},
["[DND] Dance Quest Valid"] = {
73829,
},
["[DND] Dance Quest Credit"] = {
73830,
},
["[DND] Roar Quest Valid"] = {
73831,
},
["[DND] Roar Quest Credit"] = {
73832,
},
["[DND] Cheer Quest Credit"] = {
73833,
},
["[DND] Cheer Quest Valid"] = {
73834,
},
["[DND] Test Salute"] = {
73835,
},
["[DND] Test Roar"] = {
73836,
},
["[DND] Test Dance"] = {
73837,
},
["Release The Valves: Dummy to Bunny"] = {
73838,
},
["Cosmetic - Water Steam Impact (Forward Pitch 90 degrees)"] = {
73839,
},
["Evocazione: Lupo"] = {
73840,
78519,
153723,
164384,
164398,
},
["Caccia"] = {
73841,
115959,
159148,
159153,
202576,
202579,
202656,
470468,
1245050,
1245054,
1252457,
1253219,
},
["Ricompensa Reputazione - Uccisione del Boss"] = {
73843,
101620,
},
["Evocazione: Folletto del Tocco Solare"] = {
73847,
},
["Evocazione: Spiritello del Tocco Solare"] = {
73848,
},
["Shredder Shutdown: Steamwheedle Shark On Death"] = {
73852,
},
["Visuale Anello delle Fiamme 2"] = {
73853,
},
["Evocazione: Mastini da guerra"] = {
73854,
},
["Pestone sul Cranio"] = {
73855,
},
["Malattia Sfigurante"] = {
73865,
},
["Kodo Stordimento Lupo"] = {
73866,
},
["Zoccoli Fragorosi"] = {
73868,
},
["KTC Oil Bot: Cutting Laser Cosmetic Periodic"] = {
73871,
},
["Assalto del Sole"] = {
73872,
73874,
309295,
},
["Avvolto dalle Fiamme"] = {
73876,
251974,
},
["Boss Hittin' Ya"] = {
73878,
73879,
91333,
91334,
183870,
},
["[DND] Test Stop Dance"] = {
73886,
},
["Good-bye, Sweet Oil: Summon Explosion Controller Bunny"] = {
73888,
},
["Dono dello Spirito dell'Aria"] = {
73889,
},
["Good-bye, Sweet Oil: Explosions 02"] = {
73890,
},
["Good-bye, Sweet Oil: Explosions 03"] = {
73891,
},
["Grosso Pulsante Rosso"] = {
73892,
275549,
283388,
283392,
283393,
283890,
287792,
},
["Good-bye, Sweet Oil: See Quest Invisibility"] = {
73893,
},
["Good-bye, Sweet Oil: See Invis Controller"] = {
73894,
},
["Pelo di Lo'shall"] = {
73897,
},
["Durotar Gothic - Lok'lub"] = {
73898,
},
["Assalto Primordiale"] = {
73899,
79926,
136037,
161256,
171422,
},
["Good-bye, Sweet Oil: Explosion Check"] = {
73900,
},
["Durotar Gothic - Krella"] = {
73901,
},
["Good-bye, Sweet Oil: Explosions 01"] = {
73904,
},
["Good-bye, Sweet Oil: Character Camera Shake"] = {
73905,
},
["Guscio di Lumaca"] = {
73907,
134434,
},
["Gail's Flirt Effect"] = {
73908,
},
["Gail's Flirt Aura"] = {
73909,
},
["Attivatore Adeguamento Equipaggiamento"] = {
73917,
},
["Fardello del Crepuscolo"] = {
73918,
},
["Durotar Quest Invis 1 - Wolf and Kodos"] = {
73919,
},
["Pioggia Curativa"] = {
73920,
73921,
83504,
83505,
132763,
142923,
142924,
166387,
166388,
215729,
215730,
456366,
456770,
1297697,
1298679,
1307888,
},
["Escape Velocity: Cage"] = {
73926,
},
["Motivazione"] = {
73943,
73952,
73953,
74035,
74046,
74062,
74071,
74080,
75078,
75086,
75088,
81754,
90095,
91036,
1293623,
},
["Teletrasporto: Colosso Ovest"] = {
73944,
},
["Imbragatura Sauro"] = {
73945,
},
["Liberazione Schiavi"] = {
73946,
177922,
222235,
},
["Escape Velocity: On Interact"] = {
73947,
},
["Escape Velocity: Rockets"] = {
73948,
},
["Teletrasporto: Accampamento"] = {
73949,
1219666,
},
["Lift Drowned Thunder Lizard - Target"] = {
73950,
},
["Lift Drowned Thunder Lizard - Effect"] = {
73951,
},
["Convinto DND"] = {
73954,
73955,
73960,
75075,
75106,
75107,
},
["Award Ysondre Kill Credit"] = {
73956,
},
["Evocazione: Rifornimenti del Crepuscolo"] = {
73959,
},
["Icecrown - Reputation Ring - Strength Path"] = {
73961,
},
["Tossina Accecante"] = {
73963,
},
["Escape Velocity: Create Single-Stage Booster Rockets"] = {
73966,
},
["Escape Velocity: Character Force Cast From Gossip"] = {
73967,
},
["Summon Hookshot Vehicle (Ground)"] = {
73969,
},
["Abborda Veicolo Arpionato"] = {
73970,
},
["Evocazione: Provveditore del Crepuscolo"] = {
73971,
},
["Cerca un Provveditore"] = {
73972,
},
["Indicatore Posizione Poster"] = {
73973,
74144,
},
["Vegliante Naz'jar"] = {
73974,
77565,
78264,
},
["Soffio Ammorbante"] = {
73976,
93589,
},
["Benedizione di Dadanga"] = {
73978,
},
["Ricerca di Manufatti"] = {
73979,
74642,
74643,
74644,
74645,
74646,
74647,
},
["[DND] Random Talk"] = {
73980,
73985,
},
["Sì"] = {
73982,
283978,
283985,
283996,
284008,
284043,
284045,
422093,
464027,
464028,
464029,
},
["No"] = {
73983,
283980,
283986,
283997,
284009,
284044,
284046,
422095,
464035,
464037,
464038,
},
["Addestramento Mentale"] = {
73984,
73996,
},
["Profondo Shock"] = {
73987,
},
["Evocazione: Lama Kor'kron"] = {
73988,
},
["La Divisa da Calciobomba Definitiva"] = {
73989,
},
["Spazzata Kor'kron"] = {
73990,
},
["Final Confrontation: On Interact - Summon"] = {
73991,
},
["Teletrasporto per Strada 01"] = {
73992,
},
["The Slave Pits: See Quest Invisibility 01"] = {
73993,
},
["Goal"] = {
73994,
},
["Risposta Evasiva"] = {
73995,
},
["Incursione Rabbiosa"] = {
73997,
74670,
74675,
155866,
179886,
179889,
179897,
185240,
185242,
190627,
190628,
236839,
238330,
238331,
238332,
238333,
},
["Contatto Illegale"] = {
73998,
},
["Equipaggiamento Tossico"] = {
73999,
},
["Scarica Equipaggiamento Tossico"] = {
74000,
},
["Pronta Difesa"] = {
74001,
},
["Rimpicciolimento"] = {
74003,
79129,
},
["Sei Licenziato"] = {
74004,
},
["Flusso di Introiti"] = {
74005,
},
["Final Confrontation: Trade Prince Gallywix - Revenue Stream - Visual"] = {
74006,
},
["Avviso Fuori dall'Area!"] = {
74007,
1242508,
},
["Rispondi alla Domanda!"] = {
74008,
74009,
},
["Risposta Sì Corretta"] = {
74010,
},
["Risposta Sì Sbagliata"] = {
74011,
},
["Risposta No Corretta"] = {
74012,
},
["Risposta No Sbagliata"] = {
74013,
},
["Final Confrontation: Ultimate Footbomb Uniform - Voluntary Exit - Effect"] = {
74014,
},
["Final Confrontation: Ultimate Footbomb Uniform - Voluntary Exit - Master"] = {
74015,
},
["Final Confrontation: Ultimate Footbomb Uniform - Involuntary Exit - Master"] = {
74016,
},
["Final Confrontation: Ultimate Footbomb Uniform - Involuntary Exit - Effect"] = {
74017,
},
["Rimozione Mano di Fizzle"] = {
74024,
},
["Missione Fase 10"] = {
74025,
},
["Warchief's Emissary: Teleport & Bind to Orgrimmar"] = {
74029,
},
["Raptor Cavalcabile"] = {
74030,
},
["Messaggio per Faucisaure: Evocazione Raptor"] = {
74031,
},
["Messaggio per Faucisaure: Missione Accettata"] = {
74032,
},
["Affissione Manifesto"] = {
74033,
74098,
},
["Motivato"] = {
74034,
197495,
257956,
334470,
376051,
},
["Evocazione: Flusso Energetico"] = {
74042,
82385,
90739,
},
["Visuale Flusso Energetico"] = {
74043,
},
["Flusso Energetico Periodico"] = {
74044,
},
["Attivatore Generazione Flusso Energetico"] = {
74047,
82377,
90741,
},
["Water Window Jump Through Visual"] = {
74048,
},
["Emissario del Capoguerra: Accetta Missione"] = {
74049,
},
["Emissario del Capoguerra - Evocazione: Goblin Catturato 000"] = {
74050,
},
["Emissario del Capoguerra - Evocazione: Goblin Catturato 001"] = {
74051,
},
["Emissario del Capoguerra - Evocazione: Goblin Catturato 002"] = {
74052,
},
["Emissario del Capoguerra - Evocazione: Goblin Catturato 003"] = {
74053,
},
["Emissario del Capoguerra - Evocazione: Goblin Catturato 004"] = {
74054,
},
["Emissario del Capoguerra - Evocazione: Goblin Catturato 005"] = {
74055,
},
["Emissario del Capoguerra - Evocazione: Goblin Catturato 006"] = {
74056,
},
["Emissario del Capoguerra - Evocazione: Goblin Catturato 007"] = {
74057,
},
["Emissario del Capoguerra - Evocazione: Goblin Catturato 008"] = {
74058,
},
["Emissario del Capoguerra - Evocazione: Goblin Catturato 009"] = {
74059,
},
["Gli Occhi di Lycanthoth"] = {
74060,
},
["Miasma del Terrore"] = {
74061,
},
["Warchief's Emissary: Abandon Quest Check"] = {
74064,
},
["Warchief's Emissary: Despawn Captured Goblins"] = {
74065,
},
["Congelato!"] = {
74066,
},
["Tentacolo contro Samir"] = {
74067,
},
["Cavalca Tentacolo D"] = {
74068,
},
["Spawn Invisibility Aura"] = {
74069,
},
["Volcano: Fiery Boulder - South"] = {
74070,
},
["Volcano: Fiery Boulder - West"] = {
74072,
},
["Occhio Vigile della Recluta"] = {
74073,
},
["Aspirazione della Piaga"] = {
74074,
},
["Incenso Acceso"] = {
74075,
435883,
},
["Volcano: Fiery Boulder - North"] = {
74076,
},
["Evocazione: Spirito di Lo'gosh"] = {
74077,
74475,
},
["Evocazione: Spirito di Goldrinn"] = {
74078,
74474,
},
["Benedizione Elementale"] = {
74079,
75341,
},
["Wolf God Validation"] = {
74083,
},
["Force Player to Summon Wolf God"] = {
74084,
},
["Volcano: Fiery Boulder - East"] = {
74085,
},
["Distruzione Anima"] = {
74086,
},
["Stordimento Recluta"] = {
74087,
},
["Richiamo Recluta"] = {
74089,
},
["Uccidi Tutti i Personaggi"] = {
74090,
},
["Sacrario di Goldrinn Sopraffatto"] = {
74091,
},
["EI Phase"] = {
74092,
},
["Cancella Fase - Missione Specifico per Zona 16"] = {
74093,
},
["Cancella Fase - Missione Specifico per Zona 17"] = {
74094,
},
["Cancella Fase - Missione Specifico per Zona 18"] = {
74095,
},
["Cancella Fase - Missione Specifico per Zona 19"] = {
74096,
},
["Cancella Fase - Missione Specifico per Zona 20"] = {
74097,
},
["Evocazione: Cittadino di Orgrimmar"] = {
74099,
},
["Life Savings: Teleport & Bind to the Lost Isles"] = {
74100,
},
["Volcanoth!: Quest Complete"] = {
74103,
},
["Venti del Sole"] = {
74104,
74105,
74106,
74107,
74108,
74109,
309705,
309706,
425548,
425564,
425568,
},
["[DND] Create Motivateatron"] = {
74111,
},
["Volcanoth!: Quest Abandoned Bind"] = {
74113,
},
["Summon Poster Visual"] = {
74120,
74819,
},
["Spruzzo Corrosivo"] = {
74122,
81635,
81636,
87393,
125825,
125845,
219349,
276890,
276898,
421975,
421976,
421979,
},
["Creator Spell Test - Trigger 1"] = {
74124,
},
["Cosmetic - Purple Portal Glow"] = {
74127,
185040,
},
["Cavalca Tentacolo E"] = {
74130,
},
["Tentacolo contro Adarrah"] = {
74131,
},
["Maestria"] = {
74132,
74226,
74238,
104338,
114585,
165485,
165535,
165824,
},
["Velo del Cielo"] = {
74133,
74372,
74373,
79370,
},
["Pioggia Astrale"] = {
74134,
74135,
74365,
74366,
74370,
74371,
},
["Supernova"] = {
74136,
74137,
76670,
99112,
146815,
154135,
157980,
226739,
244598,
244601,
372373,
395196,
395199,
395201,
424139,
424140,
424146,
424180,
424376,
424377,
426015,
426016,
429162,
429164,
429169,
429170,
429171,
432957,
1232948,
1232973,
1232978,
1232986,
1253066,
1253069,
1253071,
},
["Evocazione: il Figlio di Smolderos"] = {
74138,
},
["Cavalca Tentacolo F"] = {
74139,
},
["Tentacolo contro Mack"] = {
74140,
},
["Quest Invisibility Detection 123 KELP FOREST"] = {
74141,
},
["Nutrimento del Figlio di Smolderos"] = {
74142,
},
["Piccolo Grande Soffio delle Fiamme"] = {
74143,
76665,
},
["Missione Foresta di Alg'thar Individua Invisibilità 1"] = {
74145,
},
["Missione Foresta di Alg'thar Individua Invisibilità 2"] = {
74146,
},
["Missione Foresta di Alg'thar Individua Invisibilità 3"] = {
74147,
},
["Effettua Discorso"] = {
74148,
74219,
74222,
},
["Visuale del Cielo Stellato"] = {
74149,
},
["Bolla d'Aria"] = {
74151,
75746,
77825,
428690,
430239,
465541,
1306514,
1306516,
},
["Discorso Eseguito"] = {
74154,
74155,
74156,
},
["Gamba Sinistra"] = {
74157,
},
["Gorloc Morto"] = {
74158,
},
["Gamba Destra"] = {
74159,
},
["Figlio di Smolderos nutrito"] = {
74161,
},
["Macellazione del Robomacellaio"] = {
74168,
},
["Cluster Cluck: Create Remote Control Fireworks"] = {
74171,
},
["Cluster Cluck: Character Force Cast From Gossip"] = {
74172,
},
["Schiera Robomacellaio"] = {
74175,
},
["Evocazione: Robomacellaio su Cadavere"] = {
74176,
},
["Cluster Cluck: Remote Control Fireworks Visual"] = {
74177,
},
["Lancia di Fuoco Crepuscolare Equipaggiata"] = {
74180,
},
["Shoot Credit"] = {
74184,
},
["Risposta al Fuoco"] = {
74185,
},
["Essenza Celestiale Superiore"] = {
74186,
},
["Essenza Celestiale Inferiore"] = {
74187,
},
["Creazione Frammento Divino"] = {
74188,
},
["Vitalità della Terra"] = {
74189,
},
["+7 Tutti gli Attributi"] = {
74190,
},
["Attributi Vigorosi"] = {
74191,
},
["Potenza Inferiore"] = {
74192,
},
["Evocazione: Carro"] = {
74203,
74204,
74205,
170370,
},
["Creazione Teletrasporto DND"] = {
74206,
},
["Distruzione Elementali"] = {
74208,
},
["Riascolta Discorso"] = {
74209,
},
["Forza Eccezionale"] = {
74212,
104390,
130749,
},
["Armatura Vigorosa"] = {
74214,
},
["Celerità Superiore"] = {
74220,
74239,
104407,
104416,
104417,
},
["Cantacuore"] = {
74224,
74225,
},
["Creazione Oggetto Robomacellaio"] = {
74227,
},
["Force Player to Create Butcherbot"] = {
74228,
},
["Nube Cerebrale"] = {
74233,
},
["Torrente di Potere"] = {
74241,
74242,
},
["Calcaventi"] = {
74243,
74244,
76534,
76557,
183480,
},
["Colpo Critico Superiore"] = {
74247,
74248,
},
["+8 Tutti gli Attributi"] = {
74249,
},
["Attributi Impareggiabili"] = {
74250,
},
["Passo dell'Assassino"] = {
74252,
},
["Calcalava"] = {
74253,
},
["Maestria Superiore"] = {
74255,
},
["Recupero Manufatto"] = {
74257,
},
["Illustre Gran Maestro Incantatore"] = {
74259,
},
["Servitore Liberato"] = {
74260,
},
["Immagine Speculare O"] = {
74261,
},
["Immagine Speculare E"] = {
74262,
},
["Immagine Speculare N"] = {
74263,
},
["Mana Shield State Visual"] = {
74266,
},
["Camuffamento del Culto"] = {
74267,
92240,
},
["Track Archaeology Chests"] = {
74268,
},
["Crogiolo del Fuoco"] = {
74269,
},
["In Frostmourne Room"] = {
74276,
},
["Aura dei Razzi Terra-Terra"] = {
74283,
},
["Applica aura dei Razzi Terra-Terra"] = {
74285,
74286,
},
["Aura di Fuoco"] = {
74287,
187257,
233958,
298616,
},
["Aura della Terra"] = {
74288,
},
["Adds State Visual"] = {
74289,
},
["Aura dell'Aria"] = {
74290,
},
["Evocazione: Bombardiere GT"] = {
74291,
},
["Potenziamento del Crepuscolo"] = {
74292,
86724,
373179,
},
["Convalida Fuoco"] = {
74293,
},
["Conchiglia a Spirale"] = {
74298,
76350,
},
["Esplosione dell'Immagine"] = {
74301,
},
["Reimposta tutte le Aure Elementali"] = {
74303,
},
["Convalida Terra"] = {
74304,
},
["Convalida Aria"] = {
74305,
},
["Anticarro"] = {
74307,
74749,
459627,
465865,
474061,
},
["Convalida Acqua"] = {
74308,
},
["Torcia di Shandris"] = {
74309,
},
["GT Phase"] = {
74310,
},
["Sentiero Astrale"] = {
74312,
108271,
263786,
292158,
},
["Impatto dei Razzi Terra-Terra"] = {
74313,
},
["Evocazione: Illusione dell'Occhio del Crepuscolo"] = {
74315,
},
["Visuale Esplosione Sentiero Astrale"] = {
74331,
74333,
},
["Force Player to Summon Eye of Twilight"] = {
74334,
},
["Sono un Amo"] = {
74344,
},
["Seguito da Kristoff"] = {
74351,
},
["Ali dei Dannati"] = {
74352,
},
["Famiglio Astrale NE"] = {
74353,
},
["Famiglio Astrale NO"] = {
74354,
},
["Chiamata Celestiale"] = {
74355,
74362,
74364,
115948,
116094,
},
["Adds State Visual (orb)"] = {
74356,
},
["Rilevazione Indicatore Posizione Manifesto"] = {
74357,
74358,
},
["Kristoff è Appeso alla Catena"] = {
74360,
},
["Evocazione: Val'kyr Periodico"] = {
74361,
},
["Famiglio Astrale N"] = {
74363,
},
["Force Player to Summon Kristoff"] = {
74368,
},
["Raggio di Fiamme"] = {
74369,
},
["Raggio d'Acqua"] = {
74375,
299749,
299800,
304221,
367557,
368149,
368172,
368308,
436053,
},
["Trigger Spell: Kristoff Escapes"] = {
74376,
},
["Force Player to Trigger Kristoff Escape"] = {
74377,
},
["Cancel Kristoff Aura"] = {
74378,
94522,
},
["Raggio Fulminante"] = {
74380,
80409,
145743,
145971,
258355,
258356,
},
["Astral Rain Controller Spell"] = {
74381,
},
["Mana Shield Controller Spell"] = {
74382,
},
["Astral Familiar Controller Spell"] = {
74383,
},
["Trance Spirituale"] = {
74386,
},
["Trigger Spell: Attacked by Ogre"] = {
74387,
},
["Trigger Spell: Discover Apocrypha"] = {
74388,
},
["Force Player to Trigger Ogre Comment"] = {
74389,
},
["Force Player to Trigger Apocrypha Comment"] = {
74390,
},
["Afflizione Lavica"] = {
74394,
82641,
179192,
179193,
179197,
},
["Evocazione: Invocatore delle Fiamme"] = {
74398,
},
["Cosmetic - Balance of Nature Impact"] = {
74408,
},
["Chiusura Portale del Sogno"] = {
74409,
},
["Arena - Periodic Aura"] = {
74410,
},
["Battleground - Dampening"] = {
74411,
},
["Richiamo d'Emergenza"] = {
74412,
75510,
75553,
},
["Cattura Anima Gordok"] = {
74415,
},
["Autobolla"] = {
74416,
},
["Evocazione: Elementale Furente del Fuoco"] = {
74418,
},
["Cosmetic - Storm Cloud Base"] = {
74419,
},
["Lancio Missile"] = {
74420,
74421,
74422,
107828,
148939,
381789,
},
["Evocazione: Elementale Furente della Tempesta"] = {
74423,
74773,
},
["Force Cast Summon Raging Fire Elemental"] = {
74424,
},
["Cosmetic - Lightning Strike"] = {
74425,
221102,
},
["Hover - Force Animation"] = {
74426,
},
["Post-Sea Monster Phase Binding"] = {
74427,
},
["Cosmetic - Ready Spell Directed State (Nature)"] = {
74428,
},
["Bolla di Mack"] = {
74432,
},
["Trasformazione in Vello da Incantatore"] = {
74433,
},
["Evocazione: Bolla di Mack"] = {
74435,
},
["Ragnaros"] = {
74436,
},
["Forcecast Summon Ragnaros"] = {
74437,
},
["Bolla di Samir"] = {
74442,
},
["Evocazione: Samir"] = {
74443,
},
["Cancel Empowered Aura"] = {
74444,
},
["Val'kyr Carry"] = {
74445,
},
["Ysondre Invisibility Detection 1"] = {
74447,
},
["Bolla di Adarrah"] = {
74448,
},
["Evocazione: Adarrah"] = {
74449,
86751,
},
["Evocazione: Tonaca da Recluta"] = {
74451,
88001,
},
["Faro delle Fiamme"] = {
74453,
},
["Scudo di Potenza XL-1"] = {
74458,
},
["Briny Ripper Quest Invisibility Detection 4567"] = {
74459,
},
["Aura Non Interagibile"] = {
74460,
},
["Invis Soldiers"] = {
74462,
},
["Camera Shake"] = {
74464,
94955,
101106,
151230,
151232,
151239,
151240,
244340,
244341,
252041,
254270,
254272,
254952,
},
["Evocazione: Rocce Cadenti"] = {
74465,
74545,
},
["Raging Fire Elemental Invisibility"] = {
74466,
},
["Detect Raging Fire Elemental Invisibility"] = {
74467,
},
["Aura Furia della Folgore 01"] = {
74468,
},
["Aura Furia della Folgore 02"] = {
74469,
},
["Zaino Paracadute"] = {
74471,
91835,
94210,
130888,
251403,
},
["Paura della Guardia"] = {
74472,
},
["Parla"] = {
74473,
74548,
74549,
74913,
75234,
85192,
86781,
149738,
205580,
205581,
205582,
205584,
205585,
274798,
300085,
},
["Invis Adarrah"] = {
74476,
},
["Invis Samir"] = {
74477,
},
["Invis Mack"] = {
74478,
},
["Missione Individua Invisibilità 4567"] = {
74480,
},
["Vedi Adarrah"] = {
74481,
},
["Vedi Mack"] = {
74482,
},
["Vedi Samir CAVE"] = {
74483,
},
["Vedi Soldati"] = {
74484,
},
["Trasformazione del Cristallo"] = {
74485,
},
["Trasmetti Messaggio del Cristallo"] = {
74486,
},
["Forza Lumaca Spiraguscio"] = {
74489,
},
["Messaggero del Giorno del Giudizio"] = {
74491,
86619,
},
["Green Braid Channel"] = {
74492,
},
["Cuoio Selvaggio"] = {
74493,
84950,
},
["Trance"] = {
74494,
1240179,
1332072,
1332073,
},
["MultiAttack Test"] = {
74499,
},
["Tattiche Brillanti"] = {
74501,
74719,
},
["Marchio Indebolente"] = {
74502,
74505,
},
["Guardia del Chirurgo Generale"] = {
74503,
},
["Val'kyr Carry (CAN CAST CHECK)"] = {
74506,
},
["Potenza Aspirata"] = {
74507,
},
["Facing Channel"] = {
74508,
116351,
},
["Ondata Repulsiva"] = {
74509,
},
["Evocazione: Clone"] = {
74511,
91538,
93976,
94243,
94273,
94537,
94573,
97244,
97631,
98068,
98572,
99810,
99872,
102494,
105973,
146727,
171732,
301620,
429713,
452115,
1220968,
1224778,
},
["Nutrimento con Bacche"] = {
74513,
},
["Identifica l'Infiltrato"] = {
74514,
},
["Forcecast Spot Infiltrator"] = {
74515,
},
["Illustre Gran Maestro Minatore"] = {
74518,
},
["Illustre Gran Maestro Erbalista"] = {
74520,
},
["Illustre Gran Maestro Scuoiatore"] = {
74523,
},
["Fondi Pirio"] = {
74529,
},
["Fondi Elementio"] = {
74530,
},
["Scoppio Crepuscolare"] = {
74533,
76194,
78121,
82723,
86369,
86371,
87947,
89280,
99148,
99393,
104504,
107583,
294707,
295667,
295738,
295895,
295896,
300657,
300681,
302386,
},
["Evocazione: Esca Abissale"] = {
74534,
},
["Hyjal In Fiamme"] = {
74535,
},
["Fune dell'Esca Abissale"] = {
74536,
},
["Zanne Velenifere"] = {
74538,
},
["Abyssal Ray Trigger"] = {
74539,
},
["Abyssal Ray Trigger Aura"] = {
74540,
},
["Fendente Serrato"] = {
74542,
87395,
128051,
131203,
143327,
143328,
145370,
145381,
155701,
277517,
277518,
1258207,
},
["Aura Suolo Colonna di Fuoco"] = {
74543,
},
["Pinne Idrodinamiche"] = {
74546,
},
["Enorme Esplosione"] = {
74550,
},
["Evocazione: Brace Ardente"] = {
74551,
},
["Evocazione: Elementale della Roccia"] = {
74552,
},
["Benda di Telardente"] = {
74556,
},
["Benda Pesante di Telardente"] = {
74557,
},
["Benda Densa di Telardente"] = {
74558,
88893,
},
["Illustre Gran Maestro in Primo Soccorso"] = {
74560,
},
["Evocazione: Spirito dell'Acqua"] = {
74561,
103163,
103538,
104017,
105891,
108983,
},
["Combustione Ardente"] = {
74562,
74607,
74610,
},
["Visuale Guinzaglio per Murloc"] = {
74563,
74568,
},
["\"Evocazione:\" Albero"] = {
74565,
},
["Marchio della Combustione"] = {
74567,
},
["Abyssal Ride Rope, Hanging Behind"] = {
74570,
},
["Benedizione di Ysondre"] = {
74572,
},
["Ride Seat, Behind Starting"] = {
74573,
},
["Forcecast Abyssal Ride"] = {
74574,
},
["Dardo dell'Incubo"] = {
74578,
189984,
200185,
204808,
206920,
212834,
222110,
225899,
247009,
425873,
},
["Forcecast Ride Rope"] = {
74580,
},
["Crisi d'Identità"] = {
74589,
},
["Explosion, Nature (3.0)"] = {
74605,
},
["Evocazione: Cavalluccio Marino Abissale"] = {
74609,
},
["Inizio Evento Orda Sermone del Crepuscolo"] = {
74611,
},
["Inizio Evento Alleanza Sermone del Crepuscolo"] = {
74614,
},
["Fiamme del Crepuscolo"] = {
74616,
75466,
75473,
75931,
75932,
75938,
75939,
86199,
86228,
86585,
95822,
105572,
105579,
105580,
105605,
105607,
105610,
105611,
105612,
105613,
105614,
105615,
105652,
105653,
105654,
105655,
105656,
105657,
105659,
105661,
105662,
105663,
105700,
105703,
105705,
105817,
108049,
108050,
108051,
108053,
108076,
109681,
109682,
109703,
109704,
302387,
302388,
302390,
},
["Fiamma Blu"] = {
74617,
190596,
267209,
},
["Salvataggio"] = {
74618,
74654,
75140,
155123,
186268,
187558,
188842,
189686,
190238,
193939,
194116,
200385,
208125,
208126,
210119,
210250,
210328,
220835,
220844,
220845,
230375,
230475,
233663,
235185,
239447,
239487,
242632,
243720,
244682,
245423,
245673,
252077,
254276,
255799,
258695,
259492,
263220,
264816,
265300,
265906,
266943,
267051,
268296,
270377,
272373,
272477,
272734,
272883,
273129,
273138,
273168,
273186,
273619,
273712,
278796,
278828,
278829,
278832,
278839,
278843,
278845,
278846,
278852,
278854,
278855,
278856,
283839,
283939,
284021,
284672,
286382,
286773,
288657,
297706,
308075,
308076,
310141,
310591,
311331,
321938,
327057,
328166,
330987,
334646,
337763,
350281,
354450,
354852,
355169,
355997,
358089,
358094,
359909,
363254,
367294,
367877,
370237,
370409,
370412,
370665,
370666,
370667,
371595,
374286,
374756,
374777,
383420,
383502,
383739,
386239,
387512,
389563,
397277,
400634,
411226,
415156,
415161,
418157,
420217,
421148,
425654,
429234,
431277,
431281,
431282,
431538,
435208,
439831,
443523,
448793,
452189,
455967,
459352,
464657,
468627,
471537,
473584,
474449,
1214622,
1216691,
1226248,
1227849,
1237051,
1257535,
1257553,
1257944,
1285812,
1286608,
1288510,
1288924,
1291579,
1309764,
},
["Evocazione: Tutto Abissale"] = {
74619,
},
["Durak's Shield Visual"] = {
74621,
},
["Forcecast Abyssal Ride Rope"] = {
74628,
},
["Combustione Periodica"] = {
74629,
},
["Visuale Anello delle Fiamme"] = {
74632,
},
["Assedio Terrestre"] = {
74634,
74636,
},
["Assalto Meteorico"] = {
74637,
74641,
74648,
74712,
74713,
74717,
74718,
98500,
98517,
171017,
171018,
171152,
171154,
171156,
396406,
396439,
396455,
396463,
396552,
396891,
},
["Evocazione: Assedio Terrestre"] = {
74639,
},
["Attivatore Evocazione: Assedio Terrestre"] = {
74640,
},
["Vai Dritto"] = {
74652,
},
["Teletrasporto: Colosso Est"] = {
74655,
},
["Teletrasporto: Riposo del Sognatore"] = {
74656,
},
["Canalizzazione dello Scudo di Durak"] = {
74662,
},
["Accompagna Cerbiatto"] = {
74663,
},
["Cerbiatto Ferito Salvato o Ucciso"] = {
74664,
},
["Abyssal Ride Rope, Hanging Close"] = {
74665,
},
["Abyssal Ride Rope, Hanging On Top"] = {
74666,
},
["Durak's Shield Transform Stage2"] = {
74667,
},
["Attivatore Evocazione: Blitz"] = {
74668,
},
["Evocazione: Incursione Rabbiosa"] = {
74669,
},
["Controllo Velocità"] = {
74671,
},
["Event Success"] = {
74672,
},
["Evento Fallito"] = {
74673,
},
["Richiamo dell'Ippogrifo"] = {
74674,
},
["Io sono una Lanterna"] = {
74676,
},
["Vincoli di Tyrus"] = {
74677,
74678,
},
["Hold Tight Warning (Speed)"] = {
74679,
},
["Canalizza Flusso"] = {
74697,
},
["Malizia di Modgud"] = {
74699,
90170,
},
["Ritorno alla Scogliera Abissale"] = {
74700,
},
["Evocazione: Salva Erunak"] = {
74701,
},
["Forcecast Erunak Rescue"] = {
74702,
},
["Forcecast Abyssal Lure"] = {
74704,
},
["Invis Special Soldier"] = {
74705,
},
["Vedi Soldato Speciale"] = {
74706,
},
["Missione Individua Invisibilità 45678"] = {
74708,
},
["Force Cast Huge Explosion"] = {
74710,
},
["Abyssal Ride Rope, Connecting Hands"] = {
74711,
},
["Lazo"] = {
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
["Cornonero Convinto"] = {
74722,
},
["Evocazione: Scintille di Fiamma Indomabili"] = {
74723,
},
["Evocazione: Bracconiere dell'Orda"] = {
74727,
},
["Force Player to Summon Horde Poacher"] = {
74728,
},
["Gemito Frondoso"] = {
74729,
74737,
},
["Ride Seat, Behind Holding"] = {
74731,
},
["Forcecast - Summon Unbound Flamesparks"] = {
74732,
},
["Ride Seat, Left Swimming"] = {
74733,
},
["Ride Seat, Right Swimming"] = {
74734,
},
["Gnomoconfidenza"] = {
74735,
},
["Soffio del Draco del Vento"] = {
74736,
},
["Richiamo del Fuoco Fatuo"] = {
74738,
},
["Virata a Sinistra"] = {
74740,
},
["Virata a Destra"] = {
74741,
},
["Ride Seat, Behind Swimming"] = {
74743,
},
["Forcecast Ride Seat, Behind Swimming"] = {
74748,
},
["Richiamo del Treant"] = {
74756,
},
["Pollard AOE Kill Credit"] = {
74757,
},
["Track Rotation"] = {
74758,
138525,
},
["Bottiglia di Grog"] = {
74759,
75541,
75542,
},
["Evocazione: un Signore dell'Inferno Soggiogato"] = {
74760,
},
["Cancel Pollard See Invis"] = {
74761,
},
["Asservimento"] = {
74763,
116838,
126261,
151697,
250592,
258854,
263344,
263362,
275300,
308179,
315257,
423256,
434722,
434723,
},
["Bomba Radiologica"] = {
74764,
},
["Evento Velocità"] = {
74765,
},
["Grande Freccia Blu"] = {
74767,
80185,
87864,
},
["Taglio Crepuscolare"] = {
74768,
74769,
},
["Controllo a Sinistra"] = {
74770,
},
["Controllo a Destra"] = {
74771,
},
["Detonazione della Tempesta"] = {
74772,
85979,
85980,
147056,
220378,
220379,
220384,
278080,
319930,
375459,
388433,
390287,
392381,
394802,
395531,
395831,
400382,
436249,
436251,
436252,
470466,
},
["Force Cast Summon Raging Storm Elemental"] = {
74774,
},
["Stato del Frammento Stellare"] = {
74780,
},
["Urlo Rallentante"] = {
74781,
},
["Shallow's End Invisibility Detection 1"] = {
74783,
},
["Lancio della Chiave Meccanica"] = {
74785,
315101,
},
["Esplosione del Terreno e Lava"] = {
74787,
},
["Anello di Fuoco"] = {
74788,
74825,
119541,
119544,
119549,
119567,
119573,
119590,
353082,
353084,
353102,
353103,
},
["GT Over Phase"] = {
74789,
},
["Folgore Stellare"] = {
74791,
},
["Perdita della Presa"] = {
74794,
},
["Marchio della Consunzione"] = {
74795,
},
["Bomba di Vernice"] = {
74797,
},
["[DND] Quest Credit"] = {
74801,
75389,
96830,
96944,
97371,
97507,
97508,
97738,
97813,
120324,
120875,
412719,
},
["Consunzione Periodica"] = {
74803,
},
["Evocazione: Verinias"] = {
74804,
},
["Verinias Visual Transform"] = {
74805,
},
["Soffio Oscuro"] = {
74806,
248301,
248302,
252769,
252770,
254074,
254075,
1294280,
},
["Reame del Crepuscolo"] = {
74807,
},
["Sfasamento Crepuscolare"] = {
74808,
},
["Evocazione: Portale del Crepuscolo"] = {
74809,
86287,
86288,
86289,
},
["Abbandono Reame del Crepuscolo"] = {
74812,
},
["Evocazione: Cittadino di Roccavento"] = {
74820,
},
["Consistenza"] = {
74826,
74827,
74828,
74829,
74830,
74831,
74832,
74833,
74834,
74835,
74836,
},
["Malattia di Modgud"] = {
74837,
},
["Avanti con l'Odio"] = {
74840,
},
["Forcecast Hate"] = {
74841,
},
["Coprimantello di Gnomeregan"] = {
74842,
},
["Evocazione: Inseguitore del Profondo Vashj'ir"] = {
74843,
},
["Evocazione: AICast Naga"] = {
74844,
},
["Evocazione: Aura Naga"] = {
74845,
74995,
},
["Ferita Sanguinante"] = {
74846,
113855,
135528,
200103,
231999,
296777,
326298,
},
["Coprimantello di Orgrimmar"] = {
74847,
},
["Phase Shift 2: Intro Cave"] = {
74848,
},
["Phase Shift 3: Intro Cave"] = {
74849,
},
["Phase Shift 1: Intro Cave"] = {
74850,
},
["Aura del Ciclone di Fuoco"] = {
74851,
},
["Ippogrifo Fiammeggiante"] = {
74854,
74855,
74856,
},
["Forcecast Phase Shift 3: Intro Cave"] = {
74857,
},
["Forcecast Phase Shift 2: Intro Cave"] = {
74858,
},
["Evocazione: Skardyn"] = {
74859,
428281,
453049,
453054,
453259,
},
["Summon Vashj'ir Fathom-Stalker (for NPC)"] = {
74861,
},
["Tyrus Cornonero è Prigioniero"] = {
74862,
},
["Dono del Loa"] = {
74865,
75169,
},
["Catene di Fandral"] = {
74866,
76236,
},
["Enslave Gronn (Cosmetico)"] = {
74867,
74884,
},
["Evocazione: Pollard"] = {
74874,
},
["Bolla di Pollard"] = {
74877,
},
["Aura Vincola Visione di Pollard"] = {
74879,
},
["Liberazione Tyrus Cornonero"] = {
74882,
},
["Liberazione Cornonero"] = {
74883,
},
["Vincola Visione a Pollard"] = {
74886,
},
["Attivatore Murloc"] = {
74889,
76890,
},
["Statua Istantanea"] = {
74890,
75055,
75058,
75731,
},
["Player Summon Pollard Aura"] = {
74891,
},
["Forcecast Summon Blackhorn"] = {
74892,
},
["Evocazione: Naga di Pollard"] = {
74893,
},
["Evocazione: Fandral"] = {
74894,
},
["Previsione Evocazione: Fandral"] = {
74895,
},
["Cavalca Naga"] = {
74896,
75035,
},
["Cancel Zone Aura"] = {
74897,
},
["A Goblin In Shark's Clothing: On 50 Pct Health Boss Emote to Controller"] = {
74899,
},
["Emote - Attack Unarmed"] = {
74900,
100853,
1232785,
},
["Trascinamento Naga Morto"] = {
74901,
},
["Punting Season: Elemental Knockback"] = {
74902,
},
["Sintonizza"] = {
74903,
},
["Cattura Rana di Sen'jin"] = {
74904,
74905,
},
["Falange Personale"] = {
74908,
74914,
223584,
},
["Colpi Imprecisi"] = {
74909,
},
["Io sono una Scala"] = {
74915,
},
["Final Confrontation: Quest Complete"] = {
74916,
},
["Spy Frog State"] = {
74917,
},
["Rinoceronte Bianco Lanoso"] = {
74918,
},
["Scalata dell'Albero"] = {
74920,
97363,
97427,
},
["Sali"] = {
74922,
93483,
},
["Warchief's Emissary: Character Force Cast From Gossip"] = {
74924,
},
["[DND] Bat Transform"] = {
74929,
},
["Scudo della Luce"] = {
74930,
74938,
76573,
80747,
83697,
83698,
150762,
192018,
192022,
192035,
228162,
228270,
228272,
249711,
252832,
252973,
441127,
441132,
},
["[DND] Tiger Transform"] = {
74931,
},
["Gelotto"] = {
74932,
},
["Ispira!"] = {
74934,
},
["Esorta!"] = {
74935,
},
["Asseconda!"] = {
74937,
},
["Aura Raggelante di Gelotto"] = {
74939,
},
["Sali sull'Albero 01"] = {
74940,
},
["Raffica di Frecce Infuocate"] = {
74945,
},
["Attivatore Periodico Raffica di Frecce Infuocate"] = {
74946,
},
["Scendi"] = {
74947,
74974,
75070,
},
["Discorso del Crepuscolo"] = {
74948,
},
["Rimuovi Aura di Scalata dell'Albero"] = {
74949,
97364,
},
["Aura di Raggelamento di Gelotto"] = {
74957,
},
["Raggelamento"] = {
74960,
375967,
375969,
375970,
1285583,
},
["Discordia"] = {
74963,
365903,
},
["Rotolo di Telardente"] = {
74964,
},
["Evocazione: Granchio"] = {
74965,
252653,
296431,
361043,
373504,
},
["Ping"] = {
74966,
98073,
110166,
114391,
120510,
120602,
120603,
133482,
144353,
155683,
159713,
166339,
171579,
187018,
190305,
190320,
191491,
191922,
192080,
192137,
193182,
193438,
194156,
194254,
194276,
194309,
194460,
194502,
194893,
194928,
195438,
195554,
195790,
195840,
197004,
197085,
197086,
197236,
197351,
197768,
198264,
198302,
198328,
198366,
198556,
198561,
198568,
198579,
198584,
199029,
199106,
199487,
199893,
199908,
199964,
200231,
201306,
201388,
203290,
206791,
209369,
210090,
210190,
210740,
210741,
212607,
212715,
214043,
218222,
218248,
218528,
218586,
219105,
219431,
220545,
220853,
221271,
225647,
225672,
233800,
234087,
237745,
239506,
239509,
239510,
239983,
240182,
241448,
241685,
241686,
242744,
243927,
243938,
244008,
244110,
244344,
244744,
244870,
244905,
245511,
245901,
246572,
246732,
246847,
247449,
248027,
250045,
250046,
250935,
250936,
251209,
251268,
251489,
251507,
252292,
253958,
254056,
254057,
254085,
254141,
254368,
254553,
254555,
254698,
255699,
256029,
256045,
256131,
256463,
256648,
257064,
257203,
258005,
258164,
258716,
258991,
259030,
259062,
259063,
259166,
259262,
259460,
259465,
259657,
259775,
260453,
261532,
261980,
262186,
262345,
263091,
263195,
263283,
263565,
263580,
263965,
263966,
264413,
265260,
265617,
265620,
265622,
265718,
266917,
267826,
268228,
268238,
268354,
268386,
268560,
268785,
268786,
268787,
269852,
272607,
272608,
275238,
275307,
275308,
276668,
278166,
278228,
279528,
281968,
281969,
281970,
281971,
282148,
283212,
283286,
283287,
283293,
283294,
283300,
283301,
283302,
283303,
283304,
283305,
283712,
283713,
283714,
283715,
283716,
283717,
283721,
283723,
283724,
283726,
283727,
283728,
283729,
283730,
283731,
283732,
283733,
283734,
283735,
283737,
283738,
283739,
283742,
283743,
283746,
283747,
283748,
283749,
283750,
283751,
283753,
283754,
283755,
284096,
284166,
285963,
286528,
287205,
287625,
290077,
290078,
290079,
290080,
291321,
291785,
292193,
292647,
292960,
294207,
294447,
294531,
295994,
296109,
298003,
299097,
299270,
299786,
299787,
300520,
300521,
300837,
300930,
305354,
305355,
305511,
305520,
306491,
306496,
306497,
306522,
306570,
306612,
307900,
308563,
308918,
309691,
310009,
310342,
311602,
311645,
311652,
311656,
311661,
311664,
311666,
311667,
311668,
311954,
315064,
318411,
318412,
318414,
318415,
318416,
318417,
318422,
319604,
319677,
320745,
321971,
329718,
331684,
331740,
332622,
332623,
332624,
332625,
333013,
333036,
334088,
335281,
335380,
335385,
335386,
336466,
343586,
343587,
343639,
360234,
360238,
364508,
364559,
364712,
364877,
365447,
385338,
388543,
392267,
398924,
405913,
},
["Generic Mod Aura Vision - Quest Zone-Specific 01"] = {
74967,
},
["Generic Mod Aura Vision - Quest Zone-Specific 02"] = {
74968,
},
["Evocazione: Rana Sintonizzata"] = {
74970,
},
["Red Flare State"] = {
74971,
},
["Brumagrigia"] = {
74972,
},
["Scippo"] = {
74975,
},
["Ruggito Disorientante"] = {
74976,
377707,
},
["Via, rane, via!"] = {
74977,
},
["Echo Isles: Unlearned Spy Frog Taxi"] = {
74978,
},
["Spy Frog Invisibility"] = {
74980,
},
["Doppia Lama"] = {
74981,
},
["See Spy Frog Invisibility"] = {
74982,
},
["Sguardo Pietrificante"] = {
74983,
86581,
86676,
140248,
200429,
200431,
220963,
257626,
257628,
258390,
263841,
270410,
373521,
374719,
392425,
392432,
461886,
461891,
},
["Urto Possente"] = {
74984,
136855,
147638,
147641,
206355,
216000,
227363,
227586,
228669,
228670,
322740,
382832,
434761,
449922,
454523,
1236559,
1236560,
1242270,
},
["Subdue Naga - TRIGGERED"] = {
74988,
},
["Evocazione: Antico Piumaluna"] = {
74989,
},
["Force Player to Summon Ancient"] = {
74991,
},
["Evocazione: Metatroll"] = {
74992,
},
["Evocazione: Granchio delle Sabbie Bianco"] = {
74997,
},
["Varietà Armata"] = {
75000,
},
["Scatto Guizzante"] = {
75002,
80585,
121190,
131942,
160072,
200396,
237564,
244991,
},
["Evocazione: Murena Dentaguzzo"] = {
75003,
},
["Pinzata"] = {
75004,
118140,
120468,
186054,
186055,
214053,
217394,
222180,
243563,
256065,
259462,
271295,
271482,
271483,
276165,
276771,
297584,
345669,
389255,
445704,
445705,
445745,
445746,
468672,
468677,
472323,
},
["Sottometti Naga"] = {
75005,
},
["Evocazione: Metatroll 2"] = {
75006,
},
["Intralciato"] = {
75007,
75198,
79482,
130636,
206057,
293721,
453267,
453285,
453289,
453302,
453303,
},
["Evocazione: Granchio delle Sabbie Boss"] = {
75009,
},
["Saminbo's Totem Kill Credit"] = {
75010,
},
["Immersione del Totem di Sambino"] = {
75013,
},
["Ululato della Follia"] = {
75014,
},
["Maledizione delle Ombre"] = {
75015,
284256,
},
["Suolo Profanato"] = {
75016,
117986,
117988,
117989,
118091,
143959,
143960,
143961,
144357,
237710,
237715,
306726,
306750,
306752,
306828,
314565,
1298457,
1298460,
1298462,
1298466,
1298591,
1298684,
1307210,
1307211,
1307212,
1307213,
1314196,
},
["Giullare di Zalazane"] = {
75018,
75496,
},
["Ira del Crepuscolo"] = {
75019,
75020,
},
["Sguardo Prismatico"] = {
75021,
},
["Io sono un Trampolino"] = {
75022,
},
["Scatto delle Fiamme"] = {
75024,
75025,
248368,
248369,
},
["Effetto d'Entrata di Bwonsamdi"] = {
75028,
},
["Force Player Ride Naga"] = {
75030,
},
["Totem Modificato Vicino"] = {
75036,
},
["Forza Oggetto Totem della Terra Casuale"] = {
75037,
},
["Animazione del Congelamento"] = {
75038,
},
["Tiki Warrior Glow Visual"] = {
75041,
},
["Effetto di Attivazione del Guerriero Tiki"] = {
75053,
},
["Corruzione dell'Ombra"] = {
75054,
},
["Impalamento Atroce"] = {
75056,
75057,
199026,
358623,
358627,
358630,
358631,
},
["Concentrazione Critica"] = {
75060,
191328,
215107,
372013,
},
["Sapore della Corruzione"] = {
75061,
},
["Divisione Crepuscolare"] = {
75063,
},
["Strattone alle Briglie"] = {
75067,
},
["Effetto Mira"] = {
75071,
},
["Ping Inferno"] = {
75072,
},
["Volontario"] = {
75076,
},
["Calore Bruciante"] = {
75077,
75083,
77768,
82301,
92934,
369006,
421639,
},
["Dono di Bwonsamdi"] = {
75080,
272122,
277237,
278296,
284446,
284568,
285981,
288189,
289169,
290373,
},
["Tamburi della Guerra di Vol'jin"] = {
75082,
75102,
},
["Boon of Bwonsamdi - Force Cast"] = {
75085,
},
["Forza Oggetto Totem del Vincolo Terrestre di Sambino"] = {
75087,
},
["Effetti della Scalata dell'Albero"] = {
75092,
},
["Forza Oggetto Totem dell'Artiglio di Pietra di Sambino"] = {
75093,
},
["Forza Oggetto Totem della Pelle di Pietra di Sambino"] = {
75094,
},
["Forza Oggetto Totem della Forza della Terra di Sambino"] = {
75095,
},
["Evocazione: Spirito Tempestoso"] = {
75096,
},
["Waltz Right In: Mook Disguise"] = {
75098,
},
["Scudo di Zalazane"] = {
75099,
75223,
75497,
},
["Vortice di Toshe"] = {
75104,
},
["Resti di Zalazane"] = {
75105,
},
["Evocazione: Bwonsamdi"] = {
75108,
244684,
254160,
254165,
272644,
},
["Toshe's Vortex Trigger"] = {
75109,
},
["RC Car (Blue) Look and Pacify"] = {
75110,
},
["Telecomando del Meccanorazzo Blu"] = {
75111,
},
["Evocazione: Vortice di Toshe"] = {
75112,
},
["Rimbalzo dell'Orso"] = {
75119,
},
["Life of the Party: PC - Bubbly"] = {
75122,
},
["Life of the Party: PC - Dance"] = {
75123,
},
["Life of the Party: PC - Hors D'Oeuvres"] = {
75124,
},
["Tempesta Tagliente"] = {
75125,
75126,
93372,
93373,
125301,
125310,
125312,
125325,
125327,
166748,
166849,
358496,
358501,
},
["Kill Frostmourne Players"] = {
75127,
},
["Pietra del Ritorno Cosmetica"] = {
75128,
1220723,
},
["Kezan Citizen on Bleachers: Throw Kaja'Cola Can"] = {
75133,
},
["Robottino Spaziale a Molla Blu"] = {
75134,
},
["Pupazzo Blu Piccino"] = {
75135,
},
["Portale Etereo"] = {
75136,
},
["Lancio dell'Orso"] = {
75139,
97395,
},
["Sogno di Celaria"] = {
75141,
},
["Sogno di Rocciafonda"] = {
75142,
},
["Sogno di Hyjal"] = {
75144,
},
["Sogno di Ragnaros"] = {
75145,
},
["Sogno di Azshara"] = {
75146,
},
["Spirito della Tigre"] = {
75147,
},
["Rete di Telardente"] = {
75148,
75247,
},
["Ornamento Magico Spettrale"] = {
75149,
75255,
},
["Ornamento Magico Spettrale Potente"] = {
75150,
75310,
},
["Ornamento Magico Incantato"] = {
75151,
75250,
},
["Ornamento Magico Incantato Potente"] = {
75152,
75309,
},
["Detonazione di Spore"] = {
75153,
172728,
1291886,
1292539,
},
["Illustre Gran Maestro Sarto"] = {
75157,
},
["Squarcio Sanguinario"] = {
75160,
204659,
204660,
},
["Graffio Rotante"] = {
75161,
},
["Aura dello Spirito della Tigre"] = {
75165,
},
["Spirit of the Tiger Aura (Rider)"] = {
75166,
},
["Rimuovi Spirito della Tigre"] = {
75167,
},
["Manto della Matriarca"] = {
75179,
},
["Detect QZS 3"] = {
75180,
},
["Evocazione: Zen'tabra"] = {
75181,
142430,
212691,
},
["Force Cast Summon Zen'tabra"] = {
75182,
},
["Tessuto di Telardente Disfatto"] = {
75183,
},
["Zen'tabra"] = {
75185,
},
["Force Cast Spirit of the Tiger"] = {
75186,
},
["Evocazione: Tigre Matriarca"] = {
75187,
},
["Force Cast Summon Tiger Matriarch"] = {
75188,
},
["Cavalca Tartaruga di Mare"] = {
75189,
},
["Ping Zen'tabra"] = {
75195,
},
["Force Cast Ping Zen'tabra"] = {
75196,
},
["Zen'tabra Credit"] = {
75197,
},
["Sparizione Tartaruga"] = {
75200,
},
["Domatore delle Fiamme"] = {
75206,
},
["Cavalluccio Marino di Vashj'ir"] = {
75207,
},
["Creazione Cassa Insegna"] = {
75209,
},
["Erunak's Meatstick Visual"] = {
75210,
},
["Spazzafiamme"] = {
75211,
87373,
},
["Controller Summon Zen'tabra Trigger"] = {
75212,
},
["Boss Emote & No Summon Aura"] = {
75213,
},
["Tiki Mask Visual 01"] = {
75214,
},
["[DND] Travel Transform"] = {
75216,
},
["Erunak's Meatstick Ping"] = {
75217,
},
["Invocazione delle Fiamme"] = {
75218,
75222,
75232,
75233,
93777,
93778,
93779,
},
["Visuale Maschera Tiki 02"] = {
75219,
75229,
},
["Visuale Maschera Tiki 03"] = {
75220,
75230,
},
["Increased Mod Detected Range"] = {
75224,
76651,
},
["Invocazione dell'Ombrofuoco"] = {
75225,
448013,
448028,
},
["Cuore d'Amore - Generico"] = {
75226,
176795,
281108,
},
["Evocazione: Cinghiale del Fuoco"] = {
75227,
},
["Visuale Maschera Tiki 01"] = {
75228,
},
["Ombrofuoco Invocato"] = {
75235,
},
["Meatstick Transform"] = {
75236,
},
["Nova d'Ombrofuoco"] = {
75238,
169035,
169036,
203346,
222575,
222576,
410139,
},
["Snuffle Cue"] = {
75239,
},
["Urto Risonante"] = {
75241,
360213,
},
["Phase - Quest Zone-Specific 9 - Emerald Dream"] = {
75243,
},
["Taglio"] = {
75244,
130524,
132966,
158083,
167895,
167896,
167897,
168383,
168598,
168641,
170371,
185497,
189067,
213301,
219181,
252705,
258409,
258657,
260058,
261044,
264755,
282784,
289597,
289638,
290434,
290755,
294183,
298580,
323015,
323019,
325589,
327194,
341889,
341931,
357082,
374519,
387238,
392465,
395028,
398911,
406765,
428679,
431147,
450830,
455148,
1215092,
1217079,
1223617,
1232311,
1236626,
1239450,
1243821,
1253926,
1253941,
1253959,
1253964,
1254039,
1255461,
1260819,
1279104,
1323252,
1328940,
1332548,
},
["Dardo d'Ombra Ardente"] = {
75245,
75246,
},
["Cintura di Seta Mortale"] = {
75248,
},
["Bracciali di Seta Mortale"] = {
75249,
},
["Spallacci di Seta Mortale"] = {
75251,
},
["Stivali di Seta Mortale"] = {
75252,
},
["Guanti di Seta Mortale"] = {
75253,
},
["Gambiere di Seta Mortale"] = {
75254,
},
["Copricapo di Seta Mortale"] = {
75256,
},
["Tonaca di Seta Mortale"] = {
75257,
},
["Cintura del Curaspirito"] = {
75258,
},
["Bracciali del Curaspirito"] = {
75259,
},
["Spallacci del Curaspirito"] = {
75260,
},
["Stivali del Curaspirito"] = {
75261,
},
["Guanti del Curaspirito"] = {
75262,
},
["Gambiere del Curaspirito"] = {
75263,
},
["Sacca di Telardente"] = {
75264,
},
["Sacca Ultraterrena"] = {
75265,
},
["Copricapo del Curaspirito"] = {
75266,
},
["Tonaca del Curaspirito"] = {
75267,
},
["Sacca della Spedizione di Hyjal"] = {
75268,
},
["Cintura di Stoffardente Malvagia"] = {
75269,
},
["Bracciali di Telardente Malvagi"] = {
75270,
},
["Spazzata Squarciante"] = {
75271,
147646,
158453,
244835,
251794,
340619,
373947,
1312026,
},
["Crepuscolo Colante"] = {
75274,
75317,
75318,
104534,
104537,
},
["Aura Timer della Tartaruga"] = {
75276,
},
["Scaduto Timer della Tartaruga"] = {
75277,
},
["Evocazione: Squalo"] = {
75278,
196950,
278136,
},
["Attacco Tartaruga"] = {
75279,
},
["Radiazione Rossa Ampia"] = {
75280,
},
["Summon Turtle Death Bunny"] = {
75281,
},
["Cavalca Squalo"] = {
75282,
},
["Sangue di Tartaruga"] = {
75283,
},
["Summon Vashj'ir Fathom-Stalker (for QGs)"] = {
75284,
},
["Area Remove Phase 3 and Invis 3"] = {
75286,
},
["Veste da Camera Nera di Telardente"] = {
75288,
},
["Cilindro d'Alta Società"] = {
75289,
},
["Bracciali di Stoffardente Malvagi"] = {
75290,
},
["Spallacci di Telardente Malvagi"] = {
75291,
},
["Spallacci di Stoffardente Malvagi"] = {
75292,
},
["Cintura di Telardente Malvagia"] = {
75293,
},
["Stivali di Stoffardente Malvagi"] = {
75294,
},
["Guanti di Telardente Malvagi"] = {
75295,
},
["Guanti di Stoffardente Malvagi"] = {
75296,
},
["Stivali di Telardente Malvagi"] = {
75297,
},
["Cintura delle Profondità"] = {
75298,
},
["Cintura Senza Sogni"] = {
75299,
},
["Brachette degli Incubi Svaniti"] = {
75300,
},
["Brache dell'Ascensione di Fuoco"] = {
75301,
},
["Pantaloni di Stoffardente Malvagi"] = {
75302,
},
["Tonaca di Stoffardente Malvagia"] = {
75303,
},
["Copricapo di Stoffardente Malvagio"] = {
75304,
},
["Tonaca di Telardente Malvagia"] = {
75305,
},
["Copricapo di Telardente Malvagio"] = {
75306,
},
["Pantaloni di Telardente Malvagi"] = {
75307,
},
["Sacca dell'Illusione"] = {
75308,
},
["Tsunami"] = {
75311,
76045,
76560,
76567,
89183,
},
["Respinta Tsunami"] = {
75312,
},
["Suona Gong Rituale"] = {
75313,
},
["Omen Event Credit"] = {
75319,
},
["Fiamma di Valiona"] = {
75321,
},
["Inno Risonante"] = {
75322,
75323,
},
["Targeted Remove from Phase 3"] = {
75324,
},
["Two If By Boat: Force Cast from Gossip - Horde"] = {
75325,
},
["Two If By Boat: Force Cast from Gossip - Alliance"] = {
75326,
},
["Levitazione della Voce degli Spiriti"] = {
75333,
},
["Two If By Boat: Summon Water Explorer"] = {
75335,
},
["Esploratore dell'Acqua"] = {
75337,
},
["Spuntone Terreno"] = {
75339,
76603,
77975,
80117,
89398,
90302,
90625,
94974,
95729,
160165,
160166,
167055,
167056,
248360,
248361,
270431,
275184,
275188,
275194,
275242,
364023,
375411,
393458,
394978,
394980,
394981,
394986,
457336,
1261264,
1284020,
},
["Pozza dell'Incubo"] = {
75340,
303818,
303819,
303956,
303958,
},
["Lancia da Caccia di Toshe"] = {
75342,
},
["Evocazione: Palloncino di Sambino"] = {
75345,
},
["Gonfia Palloncino"] = {
75346,
},
["Ombre Torpide"] = {
75348,
75350,
75351,
},
["Dente di Gnaws"] = {
75352,
},
["Frammento di Tartaruga"] = {
75353,
},
["Ululato Orribile"] = {
75355,
84813,
452440,
452441,
452442,
467639,
},
["Cazzotti"] = {
75356,
394019,
},
["Two If By Boat: Summon Water Traveler"] = {
75357,
},
["Viaggiatore dell'Acqua"] = {
75358,
},
["Brandy Invecchiato"] = {
75359,
},
["Taglio da Spadaccino"] = {
75361,
255614,
},
["Stoccata Rugginosa"] = {
75363,
82595,
},
["Bel Bada Boom"] = {
75364,
},
["Danni Periodici delle Ossa di Bwonsamdi"] = {
75373,
},
["Bwonsamdi Bones Periodic Fear"] = {
75374,
},
["Pezzi di Tartaruga 01"] = {
75375,
},
["Pezzi di Tartaruga 02"] = {
75376,
},
["Carica di Bwonsamdi"] = {
75377,
},
["Visuale Rintanamento"] = {
75379,
95319,
202496,
},
["Parrrlamentiamo!"] = {
75380,
},
["Saminbo's Air Balloon Kill Credit"] = {
75386,
},
["Tappeto di Telaluna Piccino"] = {
75387,
},
["Taglio Rugginoso"] = {
75388,
},
["Creazione Esca per Squali"] = {
75390,
},
["Evocazione: Esca per Squali"] = {
75393,
},
["Esca per Gnaws"] = {
75394,
},
["Legnata"] = {
75395,
82599,
148313,
148315,
151788,
151789,
151791,
253712,
458661,
},
["Rimuovi Penalità"] = {
75396,
},
["Addestramento d'Agilità"] = {
75397,
},
["Credito Istruttore Fiammeggiante"] = {
75398,
},
["Evocazione: Squalo Assetato di Sangue"] = {
75399,
},
["Esca per squali"] = {
75400,
},
["Force Creator Ping Bunny"] = {
75401,
},
["Master Ping Sack"] = {
75402,
},
["Sack Ping Shark"] = {
75403,
},
["Fall to Death Aura"] = {
75404,
},
["Squalo verso Aura Sacco"] = {
75405,
},
["Sacco Cavalca Squalo"] = {
75406,
},
["Squalo verso Aura Creatore"] = {
75407,
},
["Creatore Cavalca Squalo"] = {
75408,
},
["Svolta a Sinistra"] = {
75409,
193392,
259933,
271602,
},
["Risalita"] = {
75410,
166712,
218204,
321218,
321262,
334012,
341851,
370388,
383869,
383870,
383897,
383898,
389496,
393580,
416828,
1289903,
1289904,
1289939,
1289940,
1289947,
1289948,
1309739,
},
["Gira a destra"] = {
75411,
},
["Urlo dell'Adunata"] = {
75414,
75415,
407124,
},
["Adunata"] = {
75416,
87761,
93954,
165551,
165570,
226071,
238576,
240005,
336166,
350831,
433115,
463931,
1217475,
1224481,
1225919,
1263289,
},
["Mounting Check"] = {
75420,
},
["Echo Isles: Unlearned Troll Recruit Taxi"] = {
75421,
},
["Echo Isles: Unlearned Troll Battle Taxi"] = {
75422,
},
["Ossa di Bwonsamdi"] = {
75425,
},
["Aura delle Ossa di Bwonsamdi"] = {
75426,
},
["Spaccacranio"] = {
75428,
75543,
95324,
95326,
153470,
160690,
211810,
270526,
271880,
279191,
300296,
369790,
369791,
369792,
448854,
468578,
1280158,
},
["Spawn Invisibility Aura (QZS 2)"] = {
75433,
},
["See Sen'jin Frog Invis"] = {
75434,
},
["Catene della Sofferenza"] = {
75437,
75441,
75464,
75539,
82189,
82192,
82196,
95301,
95302,
95311,
95313,
95314,
95315,
},
["Tiro Nero"] = {
75439,
140339,
192398,
1213305,
1213313,
},
["Discesa"] = {
75443,
98851,
99097,
99442,
168001,
168107,
169272,
169275,
169278,
169322,
172643,
186672,
198413,
198420,
218107,
240576,
259715,
330923,
330924,
342919,
342921,
342923,
377135,
426657,
445591,
1289889,
1289891,
1289937,
1289938,
1289945,
1289946,
},
["Stivale di Bwonsamdi"] = {
75448,
},
["Punti Onore +16"] = {
75450,
},
["Forza Fascio della Fune"] = {
75451,
},
["Raggio della Fune 2"] = {
75452,
},
["Cosmetic - Arcane Force Shield (Blue - large)"] = {
75454,
},
["Item - Chamber of Aspects 25 Melee Trinket"] = {
75455,
},
["Crepuscolo Penetrante"] = {
75456,
75458,
},
["Item - Chamber of Aspects 25 Heroic Melee Trinket"] = {
75457,
},
["Eject Visual Only!"] = {
75459,
},
["Evocazione: Scarabeo Ingioiellato"] = {
75462,
},
["Rintanamento dello Scarabeo"] = {
75463,
},
["Item - Chamber of Aspects 25 Nuker Trinket"] = {
75465,
},
["Aura Timer Squalo"] = {
75467,
},
["Corrotto"] = {
75468,
77468,
79773,
79774,
129866,
129913,
150397,
199198,
201988,
232350,
232357,
232358,
232364,
287042,
307274,
307283,
309624,
312640,
315681,
315897,
316232,
318555,
338452,
427764,
463598,
472941,
473313,
1300808,
},
["Guardiafuoco Attivato"] = {
75470,
},
["Guardiafuoco Difeso"] = {
75471,
},
["Lancio Inverso Creatore Cavalca Squalo"] = {
75472,
},
["Item - Chamber of Aspects 25 Heroic Nuker Trinket"] = {
75474,
},
["Item - Chamber of Aspects 25 Tank Trinket"] = {
75475,
},
["Manto del Vespro"] = {
75476,
75483,
251334,
},
["Sveltezza Scagliosa"] = {
75477,
75480,
},
["Evocazione: Araldo delle Ceneri"] = {
75478,
},
["Spirit Vision Kill Credit"] = {
75479,
},
["Item - Chamber of Aspects 25 Heroic Tank Trinket"] = {
75481,
},
["Evocazione: Spirito del Chiaroveggente Gadra"] = {
75482,
},
["Puro Genio"] = {
75487,
},
["Rabbia dell'Ogre"] = {
75488,
},
["Cobra"] = {
75489,
},
["Occhi del Crepuscolo"] = {
75490,
75495,
},
["Tempesta di Sabbia"] = {
75491,
93470,
93471,
93472,
93473,
136894,
136895,
136899,
144082,
196144,
239391,
239392,
252264,
257157,
257495,
257564,
257570,
257571,
257572,
257580,
270759,
273853,
273858,
273866,
273868,
273870,
301065,
301521,
301523,
301528,
301535,
301542,
301543,
301544,
306507,
306508,
381973,
381974,
385925,
1237671,
1237672,
1246351,
1246355,
1248321,
},
["Visione Spirituale 2"] = {
75492,
},
["Rinnovamento Crepuscolare"] = {
75493,
75494,
},
["Visuale Lancia di Ghiaccio"] = {
75498,
},
["Timer Esca per Squali"] = {
75499,
},
["Scaduto Timer Squalo"] = {
75500,
},
["Evocazione: Tartaruga Esca per Squali"] = {
75501,
},
["Shark Bait Master Notice"] = {
75502,
},
["Wounded Turtle Ping"] = {
75503,
},
["Force Cast Ride Shark"] = {
75504,
},
["Cancel Screen Effect"] = {
75505,
},
["Blocca Visuale Camera"] = {
75508,
75512,
},
["Guarigione Crepuscolare"] = {
75509,
},
["Permanent Feign Death (Drowned State)"] = {
75511,
},
["Spawn Invisibility Aura (QZM)"] = {
75513,
},
["See Celebration Invisibility"] = {
75514,
},
["Evocazione: Camera"] = {
75516,
97635,
97718,
98065,
98567,
102493,
102805,
105971,
},
["Esplosione di Ptah"] = {
75519,
},
["Corruzione del Crepuscolo"] = {
75520,
75566,
75569,
76188,
107852,
107864,
373065,
},
["Evocazione: Orrore delle Polveri"] = {
75521,
},
["Dead Naga Kill Credit"] = {
75522,
},
["Arrivo alla Destinazione del Naga Morto"] = {
75523,
},
["Boss Emote"] = {
75524,
82943,
82947,
121254,
122133,
122182,
209873,
216346,
227515,
246841,
250485,
},
["Create Greyscale Hatchling Cover"] = {
75525,
},
["Create Greyscale Hatchling"] = {
75526,
},
["Tocco Infestato"] = {
75527,
},
["Anima Torturata"] = {
75528,
200831,
250709,
},
["Agile Concentrazione"] = {
75529,
},
["Orgoglio di Gnomeregan"] = {
75531,
},
["Orgoglio dei Lanciascura"] = {
75532,
},
["Astuzia Volpina"] = {
75533,
},
["Lascia Esca"] = {
75535,
},
["Sono un Mucchio di Carne"] = {
75537,
},
["Abyssal Ride Kill Credit"] = {
75538,
},
["Sabbie Mobili"] = {
75546,
75547,
75548,
89396,
89648,
136521,
136851,
136860,
136861,
137572,
137698,
137699,
137700,
137756,
137757,
137759,
137760,
137761,
137762,
137763,
137764,
137765,
137800,
137801,
137802,
137803,
137804,
137805,
137806,
192040,
192041,
192042,
192043,
192046,
192047,
192053,
261906,
261909,
261914,
261915,
},
["Bar Fight!: Throw Bottle of Grog - Alliance"] = {
75551,
},
["Bar Fight!: Throw Bottle of Grog - Horde"] = {
75552,
},
["Ascendenza delle Fiamme"] = {
75554,
75567,
},
["Detonazione di Lava"] = {
75556,
173514,
173516,
173517,
173518,
173529,
173530,
176332,
176333,
176334,
176335,
176336,
176338,
176345,
176767,
176768,
178176,
178177,
178179,
178180,
280041,
394344,
394346,
394361,
445781,
452252,
454767,
454807,
454808,
454809,
},
["Assalto Ascendente"] = {
75557,
335197,
335215,
335261,
335267,
342957,
},
["Bar Fight!: Throw Turkey Leg - Alliance"] = {
75558,
},
["Bar Fight!: Throw Turkey Leg - Horde"] = {
75559,
},
["Consegna Razzo di Salvataggio"] = {
75560,
75635,
},
["Bomba Antipirata"] = {
75561,
},
["Lancio Globo d'Acqua"] = {
75564,
228982,
},
["Recupero Carapace"] = {
75570,
},
["Swarming Serpent Trap Credit"] = {
75574,
},
["Swarming Serpent Trap Credit (Final)"] = {
75575,
},
["Force Player to Take Shell Fragment"] = {
75576,
},
["Targeted Remove See Invis 1"] = {
75578,
},
["Barca: Avviso di Allontanamento"] = {
75579,
},
["Sparizione Palloncino"] = {
75581,
},
["Resa dei Conti Divina"] = {
75591,
75592,
},
["Spezza Magnetite"] = {
75594,
},
["Wrangling a Silithid Turn-In"] = {
75595,
},
["Tappeto Volante Gelato"] = {
75596,
75597,
},
["Cannons: Water Cannonball"] = {
75598,
},
["Muro Cremisi"] = {
75599,
},
["Rocket Rescue Faction Check"] = {
75600,
},
["Sbarramento Crepuscolare"] = {
75601,
107286,
107287,
107439,
107501,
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
["Io sono una Catena Grande e Grossa"] = {
75602,
},
["Assalto della Nemesi"] = {
75603,
75604,
},
["See Tortolla Chain 01"] = {
75605,
},
["See Tortolla Chain 02"] = {
75606,
},
["Forcecast Grip Loss"] = {
75607,
},
["Supplica in Ginocchio"] = {
75608,
},
["Rovina Sgretolata"] = {
75609,
},
["Evoluzione"] = {
75610,
75697,
136209,
139144,
174069,
174454,
174455,
174456,
174457,
315827,
315829,
454986,
454987,
1306385,
1306386,
1311508,
},
["Esplosione del Crepuscolo"] = {
75611,
77623,
77624,
78950,
84207,
},
["Drago Celestiale"] = {
75613,
},
["Destriero Celestiale"] = {
75614,
},
["Cancel Chain 01 Invisibility"] = {
75615,
},
["Cancel Chain 02 Invisibility"] = {
75616,
},
["Postura Omega"] = {
75622,
75623,
77106,
},
["Crescita Energizzante"] = {
75624,
89124,
},
["Evocazione: Tiranno del Crepuscolo"] = {
75625,
},
["Force Player to Summon Dominator"] = {
75626,
},
["Casco da Immersione della Turbochiatta"] = {
75627,
75651,
},
["Schiusura"] = {
75629,
133700,
133702,
133752,
134336,
134812,
137534,
138905,
198239,
198242,
219533,
219535,
237751,
240319,
241560,
241561,
246850,
254135,
255506,
256610,
298112,
298117,
318351,
368035,
368037,
368039,
},
["Evocazione: una Tartarughina"] = {
75630,
},
["Bar Fight!: Throw Bottle of Grog - Rizzle Brassbolts & Zamek"] = {
75631,
},
["Big Water Bubbles Aura"] = {
75632,
144352,
245506,
},
["Phase 1 Intro Aura"] = {
75633,
},
["Periodic Trigger Phase Aura"] = {
75634,
},
["Volo del Draco di Smeraldo"] = {
75639,
},
["Evocazione: Corruttore"] = {
75640,
},
["Cucina Estrema"] = {
75643,
},
["Prosciuga Essenza"] = {
75645,
104905,
104906,
108610,
173356,
174740,
176701,
176859,
184672,
240314,
},
["Ride Submerge Bunny Seat 2"] = {
75647,
},
["Essenza di Alafatua"] = {
75649,
75650,
75653,
75654,
},
["In The Outhouse: Summon Drag Master Miglen - Alliance"] = {
75652,
},
["Evocazione: Inseguitore Ciclone d'Ombra"] = {
75655,
},
["Shadow Gale Trigger"] = {
75656,
},
["Ciclone d'Ombra"] = {
75664,
75692,
75694,
449939,
449983,
449985,
450001,
450006,
450021,
450022,
450645,
461513,
462996,
},
["Consumo Energia Vitale"] = {
75665,
75718,
75725,
75818,
79766,
79767,
79768,
80968,
},
["Entrata del Secondo Portale Fiammeggiante"] = {
75667,
},
["Spazzata Aerea"] = {
75668,
75669,
},
["Trovami il Tentacolo"] = {
75670,
},
["Lancio Inverso Creatore Cavalca Tentacolo"] = {
75671,
},
["Find My Submerge Bunny"] = {
75672,
},
["Find My Submerge Bunny 2"] = {
75673,
},
["Force Player Ride Submerge Bunny 2"] = {
75674,
},
["Shadow Gale Trigger Run Speed Trigger"] = {
75675,
},
["Wave 0: Intro"] = {
75679,
},
["Evocazione: Assalitore Naga"] = {
75680,
},
["Ping Guardia"] = {
75682,
},
["Alta Marea"] = {
75683,
157154,
288675,
409259,
428155,
},
["Trazione Impalante"] = {
75684,
75685,
75686,
79583,
82742,
82745,
92072,
121747,
121754,
},
["Visuale Baccello di Semi"] = {
75687,
},
["Palanchino del Pirata"] = {
75689,
},
["Manifestazione d'Acqua"] = {
75690,
90440,
90444,
90461,
90471,
90479,
90484,
90489,
90495,
90497,
120519,
120520,
120521,
120556,
124648,
124650,
124651,
124652,
127896,
139149,
139158,
139159,
139165,
140809,
270925,
375422,
388941,
397446,
1261283,
1261284,
},
["Creazione Lancia di Fuoco"] = {
75691,
},
["Coprimantello dei Lanciascura"] = {
75693,
},
["Tridente Rotante"] = {
75698,
76619,
},
["Spore Nocive"] = {
75702,
320179,
320180,
320182,
324118,
333136,
341993,
342022,
1215628,
1215630,
1215636,
},
["Ondata 1"] = {
75703,
401014,
},
["Evocazione: Corruttore Senzavolto"] = {
75704,
},
["Cazzotto Naga"] = {
75705,
75891,
},
["Raggio Fatuo Periodico"] = {
75706,
},
["In The Outhouse: Summon Rugfizzle - Horde"] = {
75707,
},
["Ride Submerge Bunny Seat 3"] = {
75711,
},
["Evocazione: Uovo del Crepuscolo"] = {
75723,
},
["Semi della Discordia"] = {
75724,
},
["Evocazione: Erunak"] = {
75726,
77963,
},
["Timer - 005.0 Seconds"] = {
75727,
},
["Giostrare Attacco in Avanti"] = {
75728,
},
["In volo su un Guardiano"] = {
75729,
88606,
88612,
},
["Zaino-Razzo d'Emergenza"] = {
75730,
},
["Evoluzione del Crepuscolo"] = {
75732,
},
["Dardo di Lava"] = {
75733,
76110,
76128,
76171,
81531,
81561,
87710,
98981,
147060,
188618,
206427,
371618,
383231,
383866,
388177,
396925,
397386,
406566,
419388,
422037,
426834,
427037,
427059,
458688,
1228176,
1255883,
1289194,
},
["Trova Naga"] = {
75734,
},
["Lancio Inverso Getto di Lava"] = {
75735,
},
["Espulsione d'Emergenza"] = {
75736,
},
["Evocazione: Pallone Salvataggio a Razzo"] = {
75737,
76107,
},
["Force Player to Summon Rocket Rescue Balloon"] = {
75738,
},
["Espulsione Megs o Kelsey"] = {
75742,
},
["Summon Naga Death Bunny"] = {
75743,
},
["Esplosione Naga"] = {
75744,
},
["Underwater Explosion Visual"] = {
75745,
},
["Paracadute (Aggiustato)"] = {
75747,
},
["Force Player Bubble Vehicle"] = {
75750,
},
["Bubble Self - Intro"] = {
75751,
},
["Cancel Rocket Pack Aura"] = {
75752,
},
["Zaino-Razzo d'Emergenza Xtreme"] = {
75753,
},
["Espulsione d'Emergenza Estrema"] = {
75754,
},
["Timer Blackout"] = {
75757,
},
["Risveglio dalla Morte"] = {
75759,
84356,
98387,
102931,
105280,
122344,
},
["Musica DND"] = {
75760,
75765,
75767,
75782,
},
["Detonazione di Bolle"] = {
75761,
79765,
114965,
114966,
126923,
220422,
227420,
227434,
256458,
267793,
267806,
304907,
304908,
389257,
389279,
},
["Guarigione Ombrale"] = {
75763,
79467,
},
["No Musica DND"] = {
75766,
75783,
},
["Bocciolo di Petalorosso"] = {
75768,
},
["Bloodpetal Bloom State"] = {
75770,
},
["Arma Bruciante"] = {
75772,
75773,
},
["Evocazione: Bocciolo di Petalorosso"] = {
75774,
},
["Lancio Ingranaggi"] = {
75775,
279260,
},
["Dummy Spell for Targeting"] = {
75776,
75794,
},
["Intro Invis"] = {
75777,
},
["[DND] Marker"] = {
75779,
},
["Individua Invisibilità Missione 1 DND"] = {
75780,
},
["Rimozione Aura Cavalcatura"] = {
75781,
},
["Colpo Debilitante"] = {
75789,
472111,
},
["Crescita Sfrenata"] = {
75790,
173116,
173132,
182762,
182763,
182764,
210827,
210835,
219248,
266103,
266105,
278515,
338434,
338455,
344783,
390127,
394032,
394033,
404521,
441483,
441487,
},
["Corpo Debilitato"] = {
75792,
},
["Evocazione: Germoglio di Petalorosso"] = {
75795,
},
["In volo su un Guardiano [In combattimento]"] = {
75803,
},
["Giostrare Attacco in Avanti [In combattimento]"] = {
75804,
},
["Risolvi Combattimento"] = {
75805,
},
["Water Window Break Visual"] = {
75808,
},
["Scudo degli Incubi"] = {
75809,
},
["Brian's 4.0 Taxi Start Spell"] = {
75812,
},
["Aura dell'Accelerazione"] = {
75817,
},
["Cannons: Speedbarge Cannonball"] = {
75819,
},
["Incubi Manifestati"] = {
75820,
},
["Incubo Manifestato"] = {
75821,
},
["Visuale Incubo Manifestato"] = {
75822,
},
["Scagnozzi Pronti"] = {
75824,
},
["Creazione Copertura di Scaglie di Naga"] = {
75828,
},
["Creazione Scaglia di Naga Primeva"] = {
75832,
},
["Cannone del Gelo"] = {
75833,
},
["Iniziati Pronti"] = {
75834,
},
["Ondata 2"] = {
75836,
401015,
},
["Armatura d'Argentovivo"] = {
75842,
75854,
},
["Visuale Poltiglia Malleabile"] = {
75845,
},
["Armatura d'Argentovivo Surriscaldata"] = {
75846,
76015,
},
["Nuvola di Profumo di Anemone"] = {
75850,
},
["Imboscata Pirata Principale"] = {
75856,
},
["Alliance Pay It Forward See Inv"] = {
75857,
},
["Imboscata Pirata"] = {
75858,
},
["Pirate Accuracy Increasing: Summon River Boat"] = {
75859,
},
["Barca"] = {
75860,
75912,
76003,
76025,
76203,
76204,
278867,
279481,
},
["Ombre del Vincolo"] = {
75861,
79466,
},
["Rimuovi Sogni/Incubi"] = {
75863,
},
["Zona Naturale delle Viti"] = {
75864,
},
["Attivatore Palla di Fuoco"] = {
75865,
},
["Cavalca Vite"] = {
75867,
},
["Estrattore per Anemoni"] = {
75868,
},
["Vashj'ir Intro Frastornato"] = {
75869,
},
["Kelp Forest Invis Swap 2-3"] = {
75870,
},
["Aura Fiammeggiante"] = {
75885,
75886,
},
["Risveglio Fiamme"] = {
75888,
375428,
375429,
376922,
384118,
},
["Evocazione: Esploratore Zin'jatar"] = {
75890,
},
["Evocazione: Taylor [P-5]"] = {
75892,
},
["Evocazione: Erunak [P-5]"] = {
75893,
},
["Evocazione: Soldato 1 [P-5]"] = {
75894,
},
["Evocazione: Soldato 2 [P-5]"] = {
75895,
},
["Evocazione: Soldato 3 [P-5]"] = {
75896,
},
["Evocazione: Soldato 4 [P-5]"] = {
75897,
},
["Evocazione: Soldato 5 [P-5]"] = {
75898,
},
["Evocazione: Soldato 6 [P-5]"] = {
75899,
},
["Enter Fight Phase Aura"] = {
75900,
},
["Phase 5 Aura - Briny Cutter and Honor's Tomb"] = {
75901,
},
["Evocazione: Naga 00"] = {
75904,
},
["Forza Creatore Evocazione: Naga"] = {
75905,
77878,
},
["Piccolo XT"] = {
75906,
},
["Fendente Arcuato"] = {
75907,
231564,
233018,
235916,
},
["Circle the Wagons, Er... Boats: I Am a Rowboat (Head)"] = {
75908,
},
["Circle the Wagons, Er... Boats: I Am a Rowboat (Breath)"] = {
75909,
},
["Circle the Wagons, Er... Boats: Rowboat Sinks"] = {
75910,
},
["Oblio"] = {
75911,
297983,
360180,
362319,
364528,
364531,
368962,
368963,
368964,
370133,
370134,
401951,
401952,
405291,
405293,
406436,
407222,
410086,
410636,
417537,
1229325,
1229326,
1229327,
1230666,
1249077,
},
["Io sono un Macigno Fiammeggiante"] = {
75916,
},
["Taylor Tag Naga"] = {
75917,
},
["Evocazione: Pesce Guardiano dell'Anemone"] = {
75918,
},
["Pesce Guardiano dell'Anemone"] = {
75919,
},
["Rimuovi Intervento Divino"] = {
75920,
},
["Taylor Ping Companions"] = {
75921,
},
["Pietra Rovente"] = {
75922,
},
["Facing Saver"] = {
75925,
},
["Taylor Ping Companions 01"] = {
75927,
},
["Attivatore Fiamme del Crepuscolo"] = {
75928,
86194,
},
["Scatto Subacqueo"] = {
75929,
},
["Twilight Flames Primer"] = {
75933,
},
["Blood Guzzle"] = {
75941,
},
["Illusione Vudù"] = {
75942,
},
["Fuoco e Fiamme"] = {
75946,
194678,
194680,
196222,
},
["Razzo da Viaggio X-53"] = {
75953,
75973,
},
["Tiro Avvolgente"] = {
75961,
},
["Briny Cutter Invis Self"] = {
75963,
},
["Turbine Audace"] = {
75968,
75969,
},
["Kelp Forest Quest Invisibility Detection Erunak"] = {
75974,
},
["Invis Erunak"] = {
75975,
},
["Circle the Wagons, Er... Boats: Summon River Boat"] = {
75976,
},
["Salvataggio Aereo"] = {
75978,
},
["In Attesa di Salvataggio"] = {
75981,
},
["Rimozione Aura Cavalcatura con Salvataggio"] = {
75982,
},
["Crescita dell'Eden"] = {
75988,
98142,
},
["Imbollato"] = {
75989,
133658,
420503,
424675,
430912,
1306837,
1307022,
},
["Rocket Rescue Balloon Armed!"] = {
75990,
},
["Zaino Razzo d'Emergenza"] = {
75991,
162896,
162897,
},
["Infiorescenza"] = {
75994,
184879,
185019,
197721,
262590,
262785,
373628,
420557,
422615,
422819,
423195,
428112,
429087,
429127,
429150,
429178,
430524,
430525,
1261079,
},
["[DND]Talk"] = {
75996,
},
["Spore Fungine"] = {
76001,
80564,
173137,
173139,
174704,
174706,
277536,
277547,
443808,
1271141,
1271145,
1271146,
1271147,
1271149,
},
["Metallo Bruciante"] = {
76002,
},
["Assorbimento Terra"] = {
76004,
76005,
},
["Cosmetic - Fire Pillar"] = {
76006,
},
["Esplosione Ardente"] = {
76010,
87822,
99977,
102562,
110261,
110263,
},
["Linea d'Aria"] = {
76011,
},
["Ondata di Uova"] = {
76012,
},
["Scudo di Roccia Scheggiato"] = {
76014,
},
["Fulmini di Erunak"] = {
76016,
},
["Ulthok Intro Visual State"] = {
76017,
},
["Ulthok Intro Visual Impact"] = {
76018,
},
["Ulthok Intro Visual Ceiling Impact"] = {
76021,
},
["Rocce Scheggiate"] = {
76022,
},
["Transfer Phase 5-6"] = {
76024,
},
["Assorbimento Acqua"] = {
76029,
},
["Applica Sostanze Chimiche degli Anemoni"] = {
76033,
},
["Lame Infuse d'Acqua"] = {
76036,
},
["Phase 6 Aura - Briny Cutter and Honor's Tomb"] = {
76039,
},
["Re-Breather"] = {
76040,
},
["Evocazione: Squalo Martello Oceanico"] = {
76042,
},
["Fendente Spinoso"] = {
76044,
},
["Fessura Oscura"] = {
76047,
76066,
76085,
91371,
91375,
},
["Piccolo XT DND"] = {
76069,
76071,
76079,
76092,
76096,
76098,
76099,
76114,
76116,
},
["Ciclone Indomabile"] = {
76080,
76081,
},
["Thunderdrome Event Fail"] = {
76082,
},
["Basta Infastidirmi"] = {
76091,
},
["Ferita Bruciante"] = {
76093,
99399,
99401,
100526,
201080,
224602,
346278,
346279,
391189,
391191,
394904,
394906,
397113,
1222970,
},
["Assorbimento Fulmine"] = {
76095,
},
["Forcecast Shark Summon"] = {
76106,
},
["Pirate Ambush Force Cast"] = {
76115,
},
["Cosmetic - Ice Deep Freeze (visual + root and freeze animation)"] = {
76117,
},
["Scatto Vorace"] = {
76118,
},
["Trasporto Orso"] = {
76119,
},
["Liberati dell'Orso"] = {
76120,
},
["Aura Evocazione: Rapitore"] = {
76121,
77902,
},
["Evocazione: Rapitore"] = {
76122,
77990,
81526,
},
["Forza Creatore Utilizza Rapitore"] = {
76123,
},
["Trova Rapitore"] = {
76124,
},
["Lancio Inverso Cavalcabile"] = {
76125,
79269,
84682,
90326,
90428,
91550,
93647,
},
["Creatore Evocazione: Salva Erunak 02"] = {
76126,
},
["Evocazione: Salva Erunak 02"] = {
76127,
},
["Quest Invisibility Detection 1 - Shallow's End"] = {
76129,
},
["See Invis Prevention"] = {
76130,
},
["Treetop Spell Bar Update"] = {
76132,
97400,
},
["Sudore Acre"] = {
76136,
76137,
},
["Gronn Knockback (Cosmetico)"] = {
76138,
},
["Potenziato a fuoco"] = {
76139,
},
["Avvolto"] = {
76140,
84599,
},
["Ritorno dell'Orso"] = {
76141,
},
["Potenziato a terra"] = {
76142,
},
["Salute Bassa"] = {
76143,
89084,
220512,
220573,
},
["Rigenerazione della Terra"] = {
76144,
},
["Potenziato a vento"] = {
76145,
},
["Potenziato ad acqua"] = {
76148,
},
["Schizzo Rinfrescante"] = {
76149,
},
["Trasformazione Taylor"] = {
76152,
},
["Dispersione delle Fiamme"] = {
76160,
},
["Pirate Accuracy Increasing: Eject - Jump Charge Dest"] = {
76161,
},
["Entrata del Primo Portale Fiammeggiante"] = {
76162,
},
["Ombra di Obsidius"] = {
76164,
},
["Assalto Ardente"] = {
76165,
76166,
120939,
129564,
244899,
326455,
402793,
402795,
414489,
1249530,
},
["Dispetto"] = {
76167,
},
["Fibbia d'Ebanacciaio"] = {
76168,
76439,
},
["Apertura Gabbia dell'Orda"] = {
76172,
},
["Obsidio a Spirale"] = {
76178,
},
["Bracciali d'Obsidio Indurito"] = {
76179,
},
["Guanti Lunghi d'Obsidio Indurito"] = {
76180,
},
["Cintura d'Obsidio Indurito"] = {
76181,
},
["Stivali d'Obsidio Indurito"] = {
76182,
},
["Totem di Vol'jin"] = {
76183,
},
["Raggi Alfa"] = {
76184,
76904,
76907,
76912,
76956,
91205,
},
["Colpo Roccioso"] = {
76185,
},
["Riduzione dei Danni 99%"] = {
76187,
101386,
},
["Velo Crepuscolare"] = {
76189,
76190,
},
["Attivatore Periodico Scoppio Crepuscolare"] = {
76192,
},
["Evocazione: Naga Morto Personale"] = {
76193,
},
["Inferno Fiammeggiante"] = {
76195,
76217,
92153,
92154,
357179,
357181,
357182,
357183,
405665,
408097,
408201,
},
["Trasporto - Vashj'ir - Brumafonda -> Marea d'Argento"] = {
76197,
},
["Trasporto - Vashj'ir - Marea d'Argento -> Covo dei Contrabbandieri"] = {
76198,
},
["Furia del Lupo"] = {
76201,
97498,
97605,
},
["Frantumazione Sismica"] = {
76202,
82264,
186674,
424888,
454875,
454889,
454891,
},
["Soffio del Draco del Mistico delle Fiamme di Smeraldo"] = {
76205,
},
["Mindbender Player Vehicle Aura"] = {
76206,
},
["Evocazione: Vendetta dell'Antico Destra"] = {
76208,
},
["Evocazione: Vendetta dell'Antico Sinistra"] = {
76209,
},
["Evocazione: Mistico delle Fiamme di Smeraldo"] = {
76212,
},
["Self Stun - 6 seconds"] = {
76216,
},
["Artiglio Spettrale"] = {
76218,
131689,
},
["Short Invis Detection 1"] = {
76219,
},
["Canalizzazione Barriera"] = {
76221,
},
["Visuale Controllo Mentale"] = {
76222,
},
["Muro di Fiamme"] = {
76223,
99243,
123965,
123966,
374927,
391614,
404083,
421944,
},
["Vedi Invisibile (Normale)"] = {
76226,
},
["Invis (Normal)"] = {
76227,
},
["Invis (Special)"] = {
76228,
},
["Vedi Invisibile (Speciale)"] = {
76229,
},
["Nebbia Mentale"] = {
76230,
76231,
76234,
181396,
181397,
245094,
245099,
246318,
273612,
315677,
},
["Rabbia della Terra"] = {
76233,
95724,
},
["Fandral Creator Aura"] = {
76237,
},
["Ping Ysera 1"] = {
76238,
},
["Ping Ysera 2"] = {
76239,
},
["Ping Ysera 0"] = {
76240,
},
["Distruzione Nucleo"] = {
76241,
},
["Reanimated Abomination Script"] = {
76244,
},
["Area Restrict Abom"] = {
76245,
},
["Blamplosione"] = {
76248,
},
["Competenza nelle Armi"] = {
76249,
76290,
76292,
76294,
76296,
76297,
76298,
76299,
76300,
76301,
106902,
202783,
352372,
},
["Competenza nelle Armature"] = {
76250,
76268,
76271,
76272,
76273,
76275,
76276,
76277,
76279,
76282,
106904,
202782,
366522,
},
["Gelo di Corona di Ghiaccio"] = {
76251,
76253,
76395,
77812,
77813,
},
["Lingue"] = {
76252,
79738,
79739,
79740,
79741,
79742,
79743,
79744,
79746,
79747,
79748,
79749,
131701,
143368,
143369,
262438,
262486,
273105,
274743,
292489,
292495,
312766,
312769,
362633,
362634,
443602,
443603,
1238201,
1238202,
},
["Naga Perimeter Alarm Visual (Floor)"] = {
76256,
},
["Spallacci d'Obsidio Indurito"] = {
76258,
},
["Gambali Foderati d'Obsidio Indurito"] = {
76259,
},
["Elmo d'Obsidio Indurito"] = {
76260,
},
["Pettorale Corazzato d'Obsidio Indurito"] = {
76261,
},
["Bracciali d'Acciaio Rosso"] = {
76262,
},
["Guanti Lunghi d'Acciaio Rosso"] = {
76263,
},
["Cintura d'Acciaio Rosso"] = {
76264,
},
["Stivali d'Acciaio Rosso"] = {
76265,
},
["Spallacci d'Acciaio Rosso"] = {
76266,
},
["Gambali Foderati d'Acciaio Rosso"] = {
76267,
},
["Elmo d'Acciaio Rosso"] = {
76269,
},
["Pettorale Corazzato d'Acciaio Rosso"] = {
76270,
},
["Minaccia della Cassa di Rifornimenti"] = {
76278,
},
["Bracciali dei Forgiatuono"] = {
76280,
},
["Guanti Lunghi dei Forgiatuono"] = {
76281,
},
["Cintura dei Forgiatuono"] = {
76283,
},
["Dummy Channel"] = {
76284,
145757,
},
["Stivali dei Forgiatuono"] = {
76285,
},
["Spallacci dei Forgiatuono"] = {
76286,
},
["Gambali Foderati dei Forgiatuono"] = {
76287,
},
["Elmo dei Forgiatuono"] = {
76288,
},
["Pettorale Corazzato dei Forgiatuono"] = {
76289,
},
["Scudo d'Obsidio Indurito"] = {
76291,
},
["Scudo dei Forgiatuono"] = {
76293,
},
["Muro di Pietra"] = {
76295,
156864,
156931,
156939,
156940,
156946,
156969,
156970,
157008,
157010,
157011,
157012,
161146,
162392,
},
["Evocazione: Avvistatore Azsh'ir"] = {
76302,
},
["Protezione Crepuscolare"] = {
76303,
},
["Forcecast Naga Sentry Summon"] = {
76304,
},
["Respiro di Adarrah"] = {
76305,
76306,
},
["Assorbimento Magia"] = {
76307,
76308,
},
["Totally Generic Dummy"] = {
76309,
},
["Player See Adarrah"] = {
76310,
},
["Evocazione: Abitante delle Terre del Fuoco"] = {
76311,
},
["Spaccaterra"] = {
76312,
128067,
250453,
261677,
263114,
270411,
270414,
277310,
277311,
289585,
289586,
319292,
375685,
389113,
389117,
389133,
397639,
397641,
397643,
408995,
408996,
418119,
433216,
435018,
435020,
435021,
435022,
435023,
435024,
435025,
443499,
443500,
456254,
456256,
468626,
1239768,
},
["Player Summon Adarrah"] = {
76313,
},
["Scudo Crepuscolare Ardente"] = {
76314,
},
["Evocazione: Abitante di Celaria"] = {
76315,
},
["Evocazione: Abitante di Rocciafonda"] = {
76316,
},
["Player See Adarrah CAVE"] = {
76317,
},
["See Adarrah CAVE"] = {
76318,
},
["Elmetto Speciale"] = {
76321,
94186,
},
["Evocazione: Forziere di Pugnobrace"] = {
76322,
},
["Vedi Samir"] = {
76326,
},
["Fiamma Corrotta"] = {
76332,
},
["Samir Salvo"] = {
76333,
},
["Cooking - Cosmetic"] = {
76334,
},
["Corruzione Bruciante"] = {
76335,
},
["Forza Conchiglia a Spirale"] = {
76337,
},
["Evocazione: Globo del Sole"] = {
76338,
80352,
},
["Agonia Inarrestabile"] = {
76339,
76341,
},
["Distorsione Arcana"] = {
76340,
79446,
163289,
163297,
},
["Evocazione: Mack"] = {
76342,
},
["Samir Ping Mack"] = {
76343,
},
["Perdita d'Acqua"] = {
76345,
76347,
},
["Mack Cavalca Samir"] = {
76346,
},
["Samir Trascina la Fune di Mack"] = {
76348,
},
["Io sono un Portale Bianco"] = {
76349,
},
["Benedizione del Sole"] = {
76352,
76355,
272785,
},
["Portale per Fauci dell'Abisso"] = {
76353,
},
["Infrared = Infradead: Heat Signature Aura - Beast"] = {
76354,
},
["Infrared = Infradead: Heat Signature Aura - Humanoid (120%)"] = {
76356,
},
["Ram Horn Skull Visual"] = {
76357,
},
["Vampata di Helios"] = {
76359,
},
["Crescita di Corruzione Instabile"] = {
76362,
},
["Ondata di Corruzione"] = {
76363,
270373,
270385,
270386,
270428,
273477,
273480,
275703,
395843,
395846,
395848,
395849,
},
["Evocazione: Ariete dei Mantorosso"] = {
76364,
},
["QID 13913 Complete"] = {
76365,
},
["Infrared = Infradead: Heat Signature Aura - Beast (50%)"] = {
76367,
},
["High Overseer Bloodmane's Stranglehold"] = {
76368,
},
["Dardo d'Ombrofuoco"] = {
76369,
182172,
311622,
420575,
447966,
},
["Crepuscolo Deforme"] = {
76370,
76373,
},
["Infrared = Infradead: Heat Signature Aura - Humanoid (175%)"] = {
76371,
},
["Evocazione: Meteora"] = {
76375,
87694,
87698,
87709,
87807,
},
["Assisti Campione"] = {
76376,
},
["Trasformazione Interiora"] = {
76381,
},
["Esca per Orca"] = {
76382,
},
["Aura Lava Bruciante"] = {
76386,
},
["Quiet the Cannons: Holdfast Cannon Cosmetic Fire"] = {
76387,
},
["Evocazione: Orca"] = {
76390,
},
["Fendente Arcano"] = {
76392,
206641,
211428,
231461,
252276,
372218,
372222,
1231222,
1231224,
1235368,
1235408,
},
["Fango Legato"] = {
76393,
},
["Maledizione della Stirpe Azzurra"] = {
76394,
},
["Orca Ping Bait"] = {
76396,
},
["Player See UNLIT Bonfire"] = {
76398,
},
["Carica Cremisi"] = {
76404,
},
["Uscita del Primo Portale Fiammeggiante"] = {
76405,
},
["Onda d'Urto Cremisi"] = {
76409,
},
["Attivatore Tritacarne Dizzy"] = {
76414,
},
["Corno di Cenarius"] = {
76421,
},
["Generic Threat"] = {
76422,
},
["Rabbia dei Taunka"] = {
76423,
},
["Raffica Statica"] = {
76429,
137162,
172672,
241216,
241229,
},
["Rasoio del Decapitatore"] = {
76433,
},
["Daga Geloforgiata"] = {
76434,
},
["Pugnale Forgiato nel Fuoco"] = {
76435,
},
["Martello della Forza della Vita"] = {
76436,
},
["Spadone del Boia d'Obsidio"] = {
76437,
},
["Chiave Universale d'Obsidio"] = {
76438,
94574,
},
["Chiodatura di Pirio per Scudo"] = {
76440,
92436,
92437,
},
["Chiodatura d'Elementio per Scudo"] = {
76441,
92432,
92433,
},
["Catena per Arma di Pirio"] = {
76442,
93448,
},
["Usbergo d'Elementio Indurito"] = {
76443,
},
["Cinturone d'Elementio Indurito"] = {
76444,
},
["Corazza Mortale d'Elementio"] = {
76445,
},
["Cinturone della Pena d'Elementio"] = {
76446,
},
["Corazza Foderata d'Elementio Leggero"] = {
76447,
},
["Cintura d'Elementio Leggero"] = {
76448,
},
["Lama Incantata d'Elementio"] = {
76449,
},
["Martello d'Elementio"] = {
76450,
},
["Falce d'Elementio"] = {
76451,
},
["Rompiossa d'Elementio"] = {
76452,
},
["Daga d'Elementio"] = {
76453,
},
["Scudo della Terra d'Elementio"] = {
76454,
},
["Scudo della Tempesta d'Elementio"] = {
76455,
},
["Bracciali di Pirio Malvagi"] = {
76456,
},
["Guanti Lunghi di Pirio Malvagi"] = {
76457,
},
["Cintura di Pirio Malvagia"] = {
76458,
},
["Stivali di Pirio Malvagi"] = {
76459,
},
["Spallacci di Pirio Malvagi"] = {
76461,
},
["Gambali Foderati di Pirio Malvagi"] = {
76462,
},
["Elmo di Pirio Malvagio"] = {
76463,
},
["Pettorale Corazzato di Pirio Malvagio"] = {
76464,
},
["Bracciali di Pirio Preziosi Malvagi"] = {
76465,
},
["Guanti Lunghi di Pirio Preziosi Malvagi"] = {
76466,
},
["Cintura di Pirio Preziosa Malvagia"] = {
76467,
},
["Stivali di Pirio Preziosi Malvagi"] = {
76468,
},
["Spallacci di Pirio Preziosi Malvagi"] = {
76469,
},
["Gambali Foderati di Pirio Preziosi Malvagi"] = {
76470,
},
["Elmo di Pirio Prezioso Malvagio"] = {
76471,
},
["Pettorale Corazzato di Pirio Prezioso Malvagio"] = {
76472,
},
["Guisarma d'Obsidio"] = {
76474,
},
["Creazione Zanna"] = {
76477,
76482,
},
["Mazzata Incendiaria"] = {
76478,
},
["Gnomofono"] = {
76479,
80689,
},
["Player See Adarrah's Chest"] = {
76483,
},
["Mazzata Selvaggia"] = {
76487,
},
["Tesoro Finto"] = {
76488,
},
["Imboscata del Crematore"] = {
76493,
},
["Evocazione: Incursore Kerr"] = {
76496,
},
["Uccidi il Maestro"] = {
76498,
76499,
},
["Vedi Harrison"] = {
76501,
},
["Lama Cercacuore"] = {
76502,
},
["Player See Lit Bonfire"] = {
76503,
},
["Lancio Barile"] = {
76505,
109488,
109489,
109490,
118273,
119855,
119857,
120457,
120508,
121966,
121967,
122541,
130269,
131406,
131851,
155437,
156282,
203574,
334334,
434376,
448442,
1235366,
1235367,
1237849,
1240344,
1240351,
},
["Perforazione Sfregio"] = {
76507,
},
["Quest Complete Aura"] = {
76513,
},
["Fiamme Disorientanti"] = {
76514,
},
["Ping Samir"] = {
76515,
},
["Eruzione di Fuoco"] = {
76517,
157467,
161914,
161915,
162088,
163421,
163423,
170460,
170463,
179154,
376783,
394652,
413005,
413060,
454837,
},
["Cono di Fulmini"] = {
76521,
},
["Assalto Alfa"] = {
76523,
81212,
148910,
},
["Turbinio Atroce"] = {
76524,
126907,
126912,
},
["Spina di Gahz'rilla"] = {
76525,
},
["Summon Gahz'rilla Spike Bunny"] = {
76527,
},
["Respinta della Spina di Gahz'rilla"] = {
76528,
},
["Evocazione: Ritardo della Respinta della Punta di Gahz'rilla"] = {
76529,
},
["Scelta del Bersaglio della Spina di Gahz'rilla"] = {
76530,
},
["Venti di Aviana"] = {
76531,
},
["Fiato Congelante"] = {
76533,
},
["Creazione Spuntino Marino Incantato"] = {
76536,
},
["Player See Mack"] = {
76538,
},
["Catene della Bomba"] = {
76541,
76542,
76543,
76544,
76545,
},
["Invis Conscious Mack"] = {
76548,
},
["Lancio Spuntino Marino"] = {
76550,
},
["Summon Gahz'rilla Spike Bunny Trigger"] = {
76553,
},
["Piazzamento Teschio di Draco"] = {
76559,
},
["Assalto Gravitazionale"] = {
76561,
},
["Windwalk Stalker Transform"] = {
76562,
},
["Evocazione: Incursore Azsh'ir"] = {
76563,
},
["Lancio Minerale di Ferro"] = {
76565,
76566,
96420,
},
["Ghiacciaio di Gahz'rilla"] = {
76568,
},
["Evocazione: Naga Reinforcement Ping"] = {
76569,
},
["Evocazione: Aura Rinforzi Naga"] = {
76570,
},
["Lancio Corto"] = {
76572,
},
["Sangue dell'Evoluto"] = {
76574,
76575,
},
["Pulisci Minerale Evocato"] = {
76576,
},
["Benedizione di Azshara"] = {
76580,
},
["Visceri di Granchio"] = {
76581,
},
["Nelle Miniere"] = {
76585,
76586,
},
["Evocazione: Squalo Tigre Vorace"] = {
76587,
},
["Frantumazione d'Ombra"] = {
76590,
158694,
237892,
237893,
237894,
237895,
237896,
237901,
237902,
288694,
295214,
295215,
296142,
296155,
310780,
422414,
432675,
432743,
474511,
},
["Pestaterra"] = {
76593,
93767,
93768,
106807,
106808,
128963,
128965,
128966,
136901,
140245,
142640,
144776,
154749,
154757,
154764,
166977,
170905,
176615,
177605,
178623,
180461,
180464,
220395,
220396,
244986,
244987,
265966,
270527,
298531,
298534,
314326,
320028,
320408,
320409,
320530,
320531,
320544,
373637,
377583,
377584,
377586,
394777,
425974,
1215102,
1215103,
1234586,
},
["Portale: Hyjal"] = {
76597,
},
["Effetto del Portale: Hyjal"] = {
76598,
},
["Attivazione Fari"] = {
76599,
},
["Disabilita Fari"] = {
76600,
},
["Summon Spinning Trident Bunny"] = {
76602,
},
["Squarcio del Vuoto"] = {
76604,
76609,
151004,
151005,
151013,
164907,
199598,
224723,
244621,
244667,
245086,
245592,
251034,
251478,
254620,
293931,
305142,
310832,
315746,
316439,
317588,
408422,
408425,
408429,
408431,
408435,
426913,
430696,
430828,
447187,
447202,
447205,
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
1252089,
1263440,
1263484,
1263492,
1263494,
1265823,
1270906,
1281549,
1281550,
1281551,
},
["Bunny Ride Vehicle"] = {
76605,
},
["Disabilita Raggi del Faro S"] = {
76606,
},
["Tamburi della Divinità Tartaruga"] = {
76607,
},
["Disabilita Raggi del Faro D"] = {
76608,
},
["Maestria: Frammenti di Ghiaccio"] = {
76613,
321684,
},
["Sfinimento del Calore"] = {
76617,
1281873,
1281874,
},
["Detonazione Azzurra"] = {
76620,
403601,
403602,
},
["Evocazione: Corruzione Instabile"] = {
76623,
},
["Meatstick Rope Beam"] = {
76624,
},
["Evocazione: Corruzioni Instabili"] = {
76625,
},
["Evocazione: Visione Distorta"] = {
76626,
76673,
},
["Conjure Twisted Visage Trigger Missile"] = {
76627,
},
["Bava Lavica"] = {
76628,
},
["Detect: Quest Invis Default"] = {
76629,
},
["Rivela: Zona Invisibilità Missione 1"] = {
76630,
80695,
81299,
83232,
89275,
91067,
92285,
},
["Apply Quest Invis Default"] = {
76631,
78285,
},
["Freeze Solid Missile Visual"] = {
76632,
},
["Applica Zona Invisibilità Missione 1"] = {
76633,
78284,
80694,
80698,
83231,
89274,
90826,
92284,
},
["[PH] Teleport: Hyjal"] = {
76637,
},
["[PH] Teleport: Vashj'ir - Alliance"] = {
76638,
},
["[PH] Teleport: Vashj'ir - Horde"] = {
76639,
},
["[PH] Teleport: Vashj'ir - Alliance Port"] = {
76640,
},
["Player See Facedown Mack"] = {
76641,
},
["Ferita da Morso Spaventosa"] = {
76642,
},
["Congeda Globo dell'Ascesa"] = {
76643,
},
["Creazione Medaglione di Dama Ga-Ga"] = {
76644,
},
["Evocazione: Aerostato Personale"] = {
76645,
78347,
78352,
},
["Guida Aerostato"] = {
76646,
95187,
95247,
},
["Guida Palloncino Goblin"] = {
76647,
},
["Balloon Kill Credit"] = {
76648,
},
["Aronus Custom Ride"] = {
76649,
},
["Doom's Vigil - Update Zone Auras"] = {
76652,
},
["Ping Jarod"] = {
76653,
},
["Evocazione: Jarod Cantombroso"] = {
76654,
},
["Evocazione: Elementalista Ortell"] = {
76655,
},
["Maestria: Signore delle Bestie"] = {
76657,
},
["Carica Malvagia"] = {
76664,
154531,
154532,
154575,
454728,
454730,
454737,
},
["Illustre Gran Maestro Fabbro"] = {
76667,
},
["Maestria: Baluardo Divino"] = {
76671,
317907,
},
["Salto di Tobias"] = {
76678,
},
["Fiamma del Disarmo"] = {
76679,
},
["Calore Fiammeggiante"] = {
76683,
78136,
99125,
99126,
99128,
99129,
99144,
99145,
100459,
100460,
401862,
402357,
402370,
402499,
402617,
406307,
406728,
407111,
1244188,
1244189,
},
["Combustione del Caos"] = {
76684,
77128,
214907,
},
["Crepuscolo Potenziato"] = {
76685,
76692,
76693,
},
["Ping Cavalli di Montagna"] = {
76689,
},
["Forcecast Ping Mountain Horses"] = {
76690,
},
["Rilascia Esca"] = {
76694,
},
["Lancio Inverso Cavalca Esca"] = {
76695,
76744,
},
["Esca Vincola Visione"] = {
76696,
},
["Timer Evocazione: Gnaws"] = {
76697,
},
["Seduto"] = {
76701,
80612,
89279,
265579,
268930,
268934,
1282505,
},
["Evocazione: Gnaws"] = {
76707,
},
["Haunted: Summon Spirit of Tony Two-Tusk"] = {
76708,
},
["Ping Gnaws' Bait"] = {
76709,
},
["Mente Incatenata"] = {
76711,
315624,
451761,
},
["Ping Gnaws"] = {
76712,
},
["Ping Gnaws' Bait 01"] = {
76713,
},
["Nightmare Portal Visual"] = {
76714,
},
["Detonazione Ingannevole"] = {
76715,
},
["Raffica Finale"] = {
76718,
},
["Offerta"] = {
76724,
259140,
259141,
278730,
349015,
389152,
394242,
1241512,
1241828,
1241829,
1273321,
},
["Bait Bunny Explosion"] = {
76731,
},
["Scintille a Catena"] = {
76732,
},
["Dente di Gnaws 00"] = {
76736,
},
["Dente di Gnaws 01"] = {
76738,
},
["Dente di Gnaws 02"] = {
76739,
},
["Ferita di Combattimento Critica"] = {
76740,
},
["Evocazione: Cacciatrice Catturata"] = {
76742,
},
["Luce di Aviana"] = {
76743,
},
["Osserva Gnaws"] = {
76745,
},
["Evocazione: Trinciaorrori"] = {
76746,
},
["Gnaws Kill Credit Teleport See Invis"] = {
76747,
},
["Piedi Alati"] = {
76748,
},
["Evocazione: Ferfavilla"] = {
76749,
},
["Bocca Sanguinosa di Gnaws"] = {
76750,
},
["With a Little Help...: Rope Ladder A - Cover"] = {
76751,
},
["With a Little Help...: Rope Ladder A"] = {
76752,
},
["Aura Autoclone"] = {
76753,
},
["Script Effect Player Cast Mirror Image"] = {
76754,
79484,
84261,
},
["With a Little Help...: Rope Ladder B - Cover"] = {
76755,
},
["With a Little Help...: Rope Ladder B"] = {
76756,
},
["Haunted: Ribbon of Souls"] = {
76758,
},
["Chiamata di Blaithe"] = {
76759,
},
["Vedi Denti di Gnaws"] = {
76761,
},
["Condotto delle Fiamme"] = {
76766,
76768,
},
["Malalama"] = {
76771,
76772,
},
["Azjentus Ping 000"] = {
76773,
},
["Azjentus BM Say 000"] = {
76774,
},
["Azjentus Ping 000 (Master)"] = {
76775,
},
["Pantano Nocivo"] = {
76776,
77217,
77218,
},
["Azjentus Ping 001"] = {
76777,
},
["Azjentus Ping 001 (Master)"] = {
76778,
},
["Schianto Roccioso"] = {
76779,
76782,
},
["Canalizza Portale del Caos"] = {
76784,
},
["Visione Affascinante"] = {
76787,
},
["Intensità della Vegliante"] = {
76788,
},
["Copertura Intensità della Vegliante"] = {
76789,
},
["Scudo di Bolle"] = {
76790,
76793,
84507,
106563,
106720,
128708,
147333,
147340,
147450,
181372,
196031,
200884,
224717,
242533,
275865,
304217,
382125,
456721,
},
["Luce dell'Uovo di Aviana"] = {
76791,
},
["Pelle Pietrificata"] = {
76792,
},
["Fissaggio Catena"] = {
76795,
},
["Visione Affascinante Parte 02"] = {
76796,
},
["Geyser Concentrato"] = {
76797,
76798,
},
["Force Player Ride Player-Bait"] = {
76799,
},
["Ride Player-Bait"] = {
76800,
},
["Evocazione: Draco del Crepuscolo"] = {
76802,
},
["Maestria: Assassino Potente"] = {
76803,
319473,
},
["Maestria: Doppio Attacco"] = {
76806,
},
["Maestria: Carnefice"] = {
76808,
},
["Interiora di Bruco"] = {
76814,
},
["Soffio del Crepuscolo"] = {
76817,
78143,
82876,
86819,
90083,
92627,
93544,
104230,
104373,
104374,
104375,
104376,
105858,
110212,
275995,
295681,
296480,
296481,
302363,
307020,
307297,
316588,
1237905,
},
["Force Player Summon Gnaws II"] = {
76818,
},
["Evocazione: Gnaws II"] = {
76819,
},
["Carcass Collection: Wildlife Loot Sparkles"] = {
76821,
},
["Incantamento di Fuoco"] = {
76822,
409683,
},
["Incantamento di Ghiaccio"] = {
76823,
},
["Imboscata di Thisalee"] = {
76835,
},
["Ping Player-Bait"] = {
76839,
},
["Ping Gnaws II"] = {
76840,
},
["Gnaws Chomp Periodic"] = {
76842,
},
["Morso di Gnaws"] = {
76844,
},
["Stordimento di Attrazione Magnetica"] = {
76848,
},
["Effetto Scintillante"] = {
76850,
},
["Scintilla d'Acciaio"] = {
76851,
76852,
},
["Ride Bait Bunny"] = {
76853,
},
["Force Player Ride Gnaws II"] = {
76854,
},
["Maestria: Furia Insaziabile"] = {
76856,
},
["Maestria: Blocco Critico"] = {
76857,
},
["Lancio Magnetico"] = {
76860,
76872,
78181,
156464,
156465,
156466,
},
["Carne Indebolita"] = {
76861,
},
["Aura di Trasformazione di Thisalee"] = {
76863,
},
["Summon Harpoon Aura Bunny"] = {
76864,
},
["Seme del Caos"] = {
76865,
76870,
76874,
76888,
221317,
221326,
221336,
221337,
221382,
},
["Harpoon Aura Bunny Periodic"] = {
76866,
},
["Aura Arpione"] = {
76867,
},
["In Ostaggio"] = {
76868,
239225,
},
["Bastone dell'Anima"] = {
76873,
},
["Canalizzazione Danza dell'Ombra"] = {
76877,
},
["Timer Riscaldamento Morso di Gnaws"] = {
76878,
},
["Arpione per Gnaws"] = {
76882,
},
["Invis Passenger"] = {
76884,
},
["The Mad Magus: Fireball - Cosmetic"] = {
76885,
},
["The Mad Magus: Frostbolt - Cosmetic"] = {
76886,
},
["Raggio Ghiacciato"] = {
76889,
77055,
78178,
78179,
},
["Affondo a Serpentina"] = {
76892,
},
["Impatto Colossale"] = {
76895,
},
["Teletrasporto di Sanguinite"] = {
76896,
76897,
78923,
78924,
95274,
},
["Forza Manrovescio"] = {
76898,
},
["Assalto Minaccioso"] = {
76901,
144527,
},
["Prigione Antimagia"] = {
76903,
},
["Gnaws II Eject - Clear Auras"] = {
76911,
},
["Evocazione: Signor P"] = {
76919,
},
["Evocazione: Alice"] = {
76920,
},
["Dissolvi Minerale"] = {
76958,
},
["Tornado Selvaggio"] = {
76963,
76992,
76993,
},
["Richiama Grosso Papà"] = {
76966,
},
["Controlla Grosso Papà"] = {
76967,
},
["Ingranaggi del Riciclatore"] = {
76973,
},
["Cosmetic - Water Steam Impact"] = {
76974,
},
["Il Mago Pazzo: Trasformazione di Johnson \"l'Impavido\""] = {
76988,
},
["Bloody Explosion (HUGE)"] = {
76989,
},
["The Mad Magus: On Soul Stick"] = {
76990,
},
["Spear Bunny Transform"] = {
76991,
},
["Death Cue"] = {
76994,
},
["Sonic Tear Periodic"] = {
76995,
},
["Gnaws Cancel Periodic"] = {
76996,
},
["Sparizione Alice"] = {
76997,
},
["Force Death Cue"] = {
76998,
},
["Squarcio Sonico"] = {
76999,
77850,
},
["Aura Conclusione Gnaws"] = {
77000,
},
["Divoranima"] = {
77001,
78312,
},
["Release Cue"] = {
77002,
},
["Force Release Cue"] = {
77003,
},
["Gnaws II Kill Credit"] = {
77004,
},
["Gnaws Corpse See Invis"] = {
77005,
},
["Sussurra a Grosso Papà"] = {
77006,
77008,
},
["Elven Device Activation Ping"] = {
77007,
},
["Battlemaiden Controller Bunny Ping"] = {
77009,
},
["Visione della Vegliante Naz'jar"] = {
77010,
},
["The Mad Magus: Resurrection"] = {
77011,
},
["Elemental Sprite Aura, Fire"] = {
77012,
},
["Individua Invisibilità Missione 6, Magia"] = {
77013,
},
["Anima di Tirth il Mago Pazzo"] = {
77014,
96000,
},
["Raschietto di Incendicite"] = {
77020,
},
["Regno del Caos"] = {
77023,
77024,
77026,
77030,
77053,
77059,
77060,
77061,
77213,
1237721,
1240126,
},
["Abilità Vegliante 1"] = {
77035,
},
["Abilità Vegliante 2"] = {
77036,
},
["Abilità Vegliante 3"] = {
77037,
},
["Abilità Vegliante 1.5"] = {
77038,
78099,
},
["Abilità Vegliante Master"] = {
77039,
},
["Vedi Scheletro di Harrison"] = {
77040,
},
["Evocazione: Marion Piumafosca"] = {
77041,
},
["Forma del Corvo della Tempesta"] = {
77042,
},
["Forza Evocazione: Marion"] = {
77043,
},
["Box Vehicle Trigger Aura"] = {
77044,
},
["Box Vehicle Trigger Spell"] = {
77049,
},
["Sparizione Passeggeri"] = {
77050,
115318,
143553,
211704,
},
["Evocazione: Scatola"] = {
77052,
},
["Incontra Thisalee nel Sacrario"] = {
77063,
},
["Tower Beam"] = {
77064,
},
["Porta Subacquea"] = {
77070,
},
["Thal'darah Grove Phase Shift"] = {
77078,
},
["Richiama Acciaio Blu"] = {
77079,
77301,
},
["Frusta!"] = {
77080,
},
["Underwater Doorway (Small)"] = {
77081,
},
["Stasi Dolorosa"] = {
77085,
},
["Fuoco di Mortaio"] = {
77091,
77101,
},
["Evocazione: Ostruttore dei Seguaci dell'Ombra N"] = {
77092,
},
["Evocazione: Ostruttore dei Seguaci dell'Ombra NO"] = {
77115,
},
["Evocazione: Ostruttore dei Seguaci dell'Ombra SO"] = {
77116,
},
["Omega Stance Grow Stacker"] = {
77117,
},
["Evocazione: Ostruttore dei Seguaci dell'Ombra SE"] = {
77118,
},
["Omega Stance Grow Effect"] = {
77119,
},
["Evocazione: Ostruttore dei Seguaci dell'Ombra NE"] = {
77120,
},
["Omega Stance Spider Trigger"] = {
77121,
},
["Omega Stance Spider Area Visual"] = {
77126,
},
["Omega Stance Spider Effect"] = {
77127,
},
["Rituale Interrotto"] = {
77129,
87026,
87142,
181690,
1226492,
},
["Purificazione Spirituale"] = {
77130,
173153,
210263,
210266,
213654,
254420,
262350,
267598,
},
["Vedi Profeta di Porcellana"] = {
77132,
},
["Omega Stance Stalker Visual"] = {
77137,
},
["Evocazione: Corpo di Loramus"] = {
77159,
},
["Dardo dei Nembi"] = {
77160,
292643,
295811,
},
["Aura Trasformazione Pirata Non Morente"] = {
77192,
},
["Aura Trasformazione Ufficiale Non Morto"] = {
77193,
},
["Aura di Trasformazione di Harrison"] = {
77195,
},
["Vedi Profeta di Peltro"] = {
77207,
},
["Aura Rituale di Loramus"] = {
77211,
},
["Raggio Occhio Rituale Loramus"] = {
77214,
},
["Maestria: Afflizioni Potenziate"] = {
77215,
},
["Maestria: Maestro Demonologo"] = {
77219,
},
["Maestria: Energie Caotiche"] = {
77220,
},
["Maestria: Elementi Potenziati"] = {
77223,
},
["Piastre Rinforzate"] = {
77224,
154907,
297166,
342849,
382939,
},
["Maestria: Guarigione Profonda"] = {
77226,
},
["Cosmetic - Lightning Storm Cloud 2"] = {
77227,
},
["Visuale"] = {
77229,
239453,
239944,
244538,
292930,
297933,
306443,
306939,
306950,
306951,
337389,
458527,
458528,
458529,
458530,
458531,
458532,
458533,
458534,
458535,
458536,
458537,
458539,
458540,
458541,
458542,
458544,
458547,
458548,
458550,
458551,
458552,
458553,
458554,
458555,
458556,
458557,
458558,
458559,
458560,
458561,
458563,
458564,
458565,
458566,
458567,
458568,
458569,
458570,
458571,
1244323,
1244352,
1244358,
1244363,
1244368,
1244369,
1244370,
1244371,
1258068,
1258632,
},
["Ondata Rocciosa"] = {
77234,
167054,
},
["Galak Stormer: Lightning Channeling & Lightning Storm Cloud 2"] = {
77236,
},
["Armatura Volante"] = {
77237,
},
["Pugni Caricati"] = {
77238,
156759,
156764,
326562,
338638,
338966,
454191,
},
["Inferno Furente"] = {
77241,
77262,
391479,
391520,
391544,
391550,
391551,
391552,
391555,
392119,
394415,
394416,
397713,
397718,
405659,
417634,
419330,
419343,
419352,
420866,
420867,
422548,
426994,
426995,
426996,
429557,
429560,
429568,
},
["Quest Complete - The Altar of Storms"] = {
77250,
},
["Eruzione Lavica"] = {
77273,
97317,
396178,
396179,
396180,
406581,
},
["Martello di Peltro"] = {
77275,
},
["Piedi Caldi"] = {
77276,
77277,
393004,
},
["Punto Caldo"] = {
77278,
77279,
77280,
},
["Pewter Pounder Quest Completion"] = {
77281,
},
["Vedi Harrison Finale"] = {
77282,
},
["Battlemaiden Vision 1 Kill Credit"] = {
77283,
},
["Battlemaiden Vision 2 Kill Credit"] = {
77284,
},
["Battlemaiden Vision 3 Kill Credit"] = {
77285,
},
["Aura del Campo di Mantello d'Ombra"] = {
77286,
},
["Return Player to First Vision Point"] = {
77287,
},
["Mantello d'Ombra Disattivato"] = {
77288,
},
["Transform Bunny Ping - On First Vision"] = {
77289,
},
["Transform Bunny Ping - On Second Vision"] = {
77290,
},
["Transform Bunny Ping - On Third Vision"] = {
77291,
},
["Lama della Vegliante Naz'jar"] = {
77292,
},
["Forcecast Summon Battlemaiden, Vision 1"] = {
77293,
},
["Evocazione: Prole di Sethria"] = {
77294,
},
["Corredo da Calco Rudimentale"] = {
77295,
},
["Creazione Calco Confuso"] = {
77296,
},
["Creazione Calco Strappato"] = {
77297,
},
["Creazione Calco Macchiato"] = {
77298,
},
["Creazione Calco Imbrattato"] = {
77299,
},
["Fuciliere Spara"] = {
77300,
},
["Prigione degli Alti Nobili"] = {
77303,
77304,
77305,
77306,
77307,
},
["Evocazione: Uovo di Aviana"] = {
77308,
},
["Evocazione: Thisalee all'Uovo"] = {
77309,
},
["Pezzi di Tartaruga 00"] = {
77310,
},
["Evocazione: Dragoide"] = {
77312,
},
["Rifornimenti di Munizioni"] = {
77313,
},
["Incenerimento Totem"] = {
77314,
},
["Evocazione: Druidi per Salvare l'Uovo"] = {
77319,
},
["Evocazione: Raggio da Bombardamento dell'Alleanza"] = {
77322,
},
["Evocazione: Salva Thunk"] = {
77324,
},
["Forcecast Ruins Assault Alliance"] = {
77325,
},
["Evocazione: Salva Rendel"] = {
77326,
},
["Vera di Zoccolo Spezzato"] = {
77327,
},
["Abbandono Scatola"] = {
77329,
459063,
},
["Esplosivo Improvvisato"] = {
77330,
277289,
},
["Sconvolgimento di Hexamacchia"] = {
77332,
},
["Vincolo della Bolla"] = {
77335,
77336,
77339,
},
["Effetto Evocazione: Vincolo della Bolla"] = {
77337,
},
["Attivatore Evocazione: Vincolo della Bolla"] = {
77338,
},
["Bombing Run Finished, Near Side"] = {
77340,
},
["Bubble Bound Instakill"] = {
77341,
},
["Bombing Run Finished, Far Side"] = {
77342,
},
["Forcecast Bombing Run Complete, Near Side"] = {
77343,
},
["Forcecast Bombing Run Complete, Far Side"] = {
77344,
},
["Invocazione Tempestosa"] = {
77345,
193755,
208621,
393079,
393083,
393087,
471706,
},
["Razzo di Segnalazione"] = {
77346,
},
["Bomba d'Acqua"] = {
77347,
77349,
77350,
77351,
82699,
82700,
145206,
145208,
405555,
405619,
},
["Stato di Oscurità"] = {
77348,
77458,
},
["Evocazione: Montonante"] = {
77352,
},
["Trasformazione Drago"] = {
77355,
77358,
109232,
},
["Phase Shift 4: Ruins of Vashj'ir"] = {
77359,
},
["Colto sul Fatto!"] = {
77360,
},
["Portal-Sentry Trigger Aura"] = {
77361,
},
["Scorta d'Aria"] = {
77362,
},
["Portal-Sentry Validation Aura"] = {
77363,
},
["Esame in corso"] = {
77364,
},
["Gimme Shelter! Kill Credit"] = {
77365,
},
["Benedizione del Parlaonde"] = {
77367,
77368,
381946,
},
["Trasformazione Battok"] = {
77369,
},
["Risolutezza del Cacciatore di Demoni"] = {
77371,
},
["Gancio Demoniaco di Loramus"] = {
77372,
},
["Colpo Possente"] = {
77373,
181394,
185409,
270022,
271371,
271484,
275366,
275654,
276164,
296691,
347210,
445706,
445741,
455022,
471760,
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
["Veggenza"] = {
77375,
86382,
292080,
292081,
1223482,
1231326,
1248122,
},
["Teletrasporto della Visione di Erunak"] = {
77376,
},
["Teletrasporto di Ritorno della Visione di Erunak"] = {
77377,
},
["Aura di Visione di Erunak 01"] = {
77378,
},
["Pugnale di Pietra"] = {
77380,
},
["Trasferisci Anima"] = {
77382,
},
["Defend the Drill: Oil Drilling Rig Visual/Sound Aura Master"] = {
77383,
},
["Impianto di Trivellazione Vicino"] = {
77384,
},
["Defend the Drill: Summon Galak Mauler"] = {
77385,
},
["Defend the Drill: Summon Galak Stormer"] = {
77386,
},
["Defend the Drill: Summon Galak Wrangler"] = {
77387,
},
["Stordimento Loramus Demone"] = {
77388,
},
["Lancio del Sasso"] = {
77389,
},
["Allestisci un Impianto di Trivellazione"] = {
77390,
},
["Tempo Restante al Pompaggio"] = {
77391,
},
["Uovo Rilucente"] = {
77392,
},
["Lanciatore di Personale Ultrasicuro"] = {
77393,
},
["Una Preghiera per Aviana"] = {
77394,
},
["Traccia di Calore"] = {
77395,
},
["Rescue Injured Soldier Credit"] = {
77398,
},
["Defend the Drill: Big Gusher"] = {
77401,
},
["Incontra l'Uovo di Aviana nel Sacrario"] = {
77402,
},
["Incontra Aviana nel Sacrario"] = {
77403,
},
["Paracadute AUI Gnomesco"] = {
77404,
77436,
},
["Disfatta di Loramus"] = {
77406,
},
["Quest Credit: Leave No Man Behind"] = {
77408,
},
["Non Lasciare Indietro Nessuno"] = {
77412,
199037,
199038,
},
["Scoop Sand"] = {
77414,
},
["Toss Dirt"] = {
77415,
},
["Piazzamento Dinamite"] = {
77416,
},
["Raccolta Granito Carbonizzato"] = {
77420,
},
["See Pollard P2"] = {
77421,
},
["See Pollard Q2"] = {
77423,
},
["Prepararsi al Pranzo!"] = {
77424,
},
["Evocazione: Servitore Ardente"] = {
77426,
},
["Evocazione: Erunak a Brumafonda"] = {
77429,
},
["Evocazione: Moanah a Brumafonda"] = {
77430,
},
["Force Cast Deploy-a-tron"] = {
77431,
},
["Evocazione: Rendel a Brumafonda"] = {
77432,
},
["Completamento Speleologia"] = {
77433,
},
["Go Blow that Horn: Whrrrl's Lightning"] = {
77435,
},
["Protocollo di Distruzione"] = {
77437,
},
["Rendel Force Player Summon Totem"] = {
77439,
},
["Evocazione: Totem"] = {
77440,
118293,
118294,
118295,
118296,
374057,
375065,
},
["Focus"] = {
77442,
185077,
239920,
1245392,
1245393,
1245418,
1249563,
1283147,
1287662,
1310124,
},
["Strip See Invis"] = {
77444,
103108,
129615,
147215,
},
["See Deepmist Grotto Q3"] = {
77445,
},
["Player Cast See Invis Q3 - ALLIANCE"] = {
77446,
},
["Evocazione: Pollard a Brumafonda"] = {
77447,
},
["Player Cast Pollard Summon"] = {
77448,
},
["Sovraccarico Getto di Lava"] = {
77451,
285466,
290424,
290427,
},
["Corruzione di Sargeras"] = {
77452,
77469,
},
["Evocazione: Ingannatore Illusorio"] = {
77453,
},
["Rockpool Rope Beam Tigger"] = {
77454,
},
["Rockpool Rope Beam R"] = {
77455,
},
["Funi Pozzaroccia"] = {
77456,
},
["Luci Accecanti"] = {
77457,
196810,
},
["Missile State"] = {
77463,
},
["Getto del Vuoto"] = {
77475,
153320,
170111,
186128,
186129,
186130,
280056,
294638,
294639,
294640,
315919,
317695,
318525,
318532,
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
["Evocazione: Cassa dei Fiottorosso"] = {
77476,
},
["Evocazione: Girino Pozzaroccia"] = {
77480,
},
["Evocazione: Murloc Pozzaroccia"] = {
77481,
},
["Maestria: Eco di Luce"] = {
77485,
},
["Maestria: Follia"] = {
77486,
},
["Eco di Luce"] = {
77489,
1242991,
1243021,
1243022,
1245974,
},
["Aura Bruciante di Nordu"] = {
77490,
},
["Maestria: Artigli Affilati"] = {
77493,
},
["Maestria: Armonia"] = {
77495,
},
["Respiro di Al'Akir"] = {
77496,
77497,
77498,
},
["Gnaws Death Anim Aura"] = {
77499,
},
["Pietrificato"] = {
77502,
93560,
118562,
155506,
164955,
170141,
170164,
176475,
177061,
177481,
181106,
182832,
186616,
192322,
195597,
203774,
204738,
204844,
204848,
204849,
210338,
216101,
220234,
223996,
224028,
245139,
247699,
247819,
257627,
258452,
304886,
309709,
325032,
334616,
401490,
452913,
1231872,
1288891,
},
["Occhiata Pietrificante"] = {
77503,
},
["Aura di Minaccia di Grundig"] = {
77506,
77507,
},
["Aggiungi uova"] = {
77509,
},
["Aggiungi Coscia di Montone"] = {
77510,
},
["Aggiungi Formaggio"] = {
77511,
},
["Lo SFRIGOLIO"] = {
77512,
},
["Maestria: Scudo del Sangue"] = {
77513,
},
["Maestria: Cuore Gelido"] = {
77514,
},
["Maestria: Lama dell'Oscurità"] = {
77515,
1250728,
},
["Tossina Sprezzante"] = {
77517,
},
["Incontra Hamuul al Sacrario di Malorne"] = {
77519,
},
["Incontra Hamuul alla Selva di Aessina"] = {
77520,
},
["Force Reaction: Grimtotem Friendly"] = {
77521,
},
["Bloodwash Crate Visual"] = {
77523,
},
["Trasformazione: Leone (Guerriero)"] = {
77524,
},
["Trasformazione: Maestro"] = {
77525,
},
["Rifornimento Armi"] = {
77526,
},
["Zelo Rinnovato!"] = {
77527,
77528,
},
["Totem Truce Bruciante"] = {
77529,
},
["Lascia Cassa del Generale dell'Orda"] = {
77530,
},
["Visuale Accampamento Aparaje"] = {
77532,
},
["Scudo del Sangue"] = {
77535,
179364,
259620,
262190,
262211,
263217,
265139,
266230,
276540,
277999,
292345,
},
["False Idols: Idol to Bunny"] = {
77542,
},
["The Future of the Rockpool: Quest Launch"] = {
77549,
},
["Aura del Mar delle Insidie"] = {
77551,
},
["Evocazione: Tuono Incatenato"] = {
77553,
},
["Nespirah Channel Beam"] = {
77554,
},
["Assalto Sanguinario"] = {
77558,
87359,
135396,
175105,
186729,
235832,
241070,
262750,
},
["Flaming"] = {
77559,
},
["Abandoned Bloodwash Crate Kill Credit"] = {
77563,
},
["Forcecast Summon Battlemaiden, Vision 2"] = {
77566,
},
["Marchio dei Magram"] = {
77567,
},
["Aberrazioni Liberate"] = {
77569,
92703,
92704,
},
["Rituale del Sangue"] = {
77573,
80761,
136374,
136376,
158078,
158079,
159722,
159724,
164870,
165663,
180486,
187299,
187395,
187410,
202013,
215070,
215073,
215075,
215079,
215083,
215119,
248300,
253221,
254014,
254956,
261922,
265031,
268264,
268265,
274466,
277813,
277814,
279011,
279012,
279886,
},
["Evocazione: Veicolo Galleggiante"] = {
77574,
},
["Soffio Roccioso"] = {
77576,
93559,
96127,
96134,
156844,
156845,
156852,
163816,
173180,
173181,
174615,
174617,
254843,
270408,
330453,
346866,
374192,
},
["Evocazione: Aessina"] = {
77577,
},
["Save the Sentinel: Captured Feralas Sentinel's Anim & Invis"] = {
77578,
},
["The Brave and the Bold: Captured Freewind Brave's Anim & Invis"] = {
77579,
},
["Rituale dell'Amuleto"] = {
77581,
},
["Save the Sentinel: Captured Feralas Sentinel On Interact"] = {
77583,
},
["The Brave and the Bold: Captured Freewind Brave On Interact"] = {
77584,
},
["Sovraccarico della Pompa"] = {
77585,
},
["Esplosione d'Olio"] = {
77586,
77587,
77588,
},
["Return Player to Second Vision Point"] = {
77590,
},
["Visuale Infusione del Vuoto"] = {
77591,
77592,
},
["Rivitalizzazione!"] = {
77593,
},
["Force Player to Summon Aessina"] = {
77594,
},
["Force Player to Summon Float Bunny"] = {
77595,
},
["Lacrime di Cenarius"] = {
77597,
},
["Remove Hyjal Burning Phase"] = {
77598,
},
["Valida Taxi per Presidio di Thal'darah"] = {
77599,
},
["Taxi per Presidio di Thal'darah"] = {
77600,
},
["Melma Debilitante"] = {
77602,
77615,
77948,
92910,
},
["Fiorellino Estirpato"] = {
77603,
77604,
},
["Simulacro Oscuro"] = {
77606,
77608,
77616,
94984,
},
["Portale del Caos"] = {
77607,
},
["Schianto Echeggiante"] = {
77611,
77709,
78168,
},
["Modulazione"] = {
77612,
},
["Desiderio Bruciante"] = {
77617,
77625,
},
["Evocazione: Granchio Cercafondo"] = {
77621,
},
["Dardo Sopprimente"] = {
77626,
},
["Evocazione: Servitore Bruciante"] = {
77627,
},
["Salvataggio Giovane Druido"] = {
77628,
},
["Discesa Giovane Druido"] = {
77629,
},
["Comandante degli Ippogrifi di Thal'darah"] = {
77630,
},
["Fischietto dell'Ippogrifo di Thal'darah"] = {
77631,
},
["Evocazione: Duarn"] = {
77632,
},
["Fathom-Lord Zin'jatar Credit"] = {
77633,
},
["Overseer Idra'kess Credit"] = {
77634,
},
["Lady Sira'kess Credit"] = {
77635,
},
["Esplosione Nucleare"] = {
77636,
78187,
84321,
103119,
133259,
325468,
},
["Fumo Nucleare"] = {
77637,
},
["Evocazione: Ippogrifo di Thal'darah"] = {
77638,
},
["Kvaldir Exectuion Ping"] = {
77641,
},
["Stendardo del Martello del Crepuscolo"] = {
77642,
},
["Fuoco del Crepuscolo"] = {
77643,
},
["Ping Bunny"] = {
77644,
122816,
407668,
429526,
},
["Vilsangue"] = {
77645,
80174,
180248,
215284,
245114,
431146,
},
["Cavalca l'Ippogrifo di Thal'darah"] = {
77648,
},
["Green Braid Channel (Duarn)"] = {
77651,
},
["Espelli Bomba"] = {
77660,
},
["Entrata del Terzo Portale Fiammeggiante"] = {
77662,
},
["Lancio Fune"] = {
77664,
398591,
},
["Phase Shift 5: Ruins of Vashj'ir"] = {
77665,
},
["Turbinio di Fuoco"] = {
77666,
77670,
361451,
362178,
397207,
397208,
397714,
397715,
397716,
397717,
421469,
421470,
427343,
427344,
427348,
428999,
431777,
432746,
432748,
432750,
443931,
443935,
443936,
443937,
},
["Pietrafiato"] = {
77671,
},
["Impulso Risonante"] = {
77672,
77675,
92526,
92530,
121491,
121492,
121503,
121515,
121516,
121530,
121531,
121539,
121540,
128460,
128461,
147976,
147979,
286840,
},
["Evocazione: Impulso Risonante"] = {
77673,
},
["Impulso Risonante - Attivatore Periodico"] = {
77674,
},
["Ready Thrown w/ Javelin"] = {
77677,
},
["Autoimprigionamento"] = {
77678,
},
["Detonazione Incandescente"] = {
77679,
294292,
294548,
294550,
355736,
355737,
355738,
371786,
381292,
383347,
388371,
412560,
419248,
},
["Summon Imprisoned Soldier 000"] = {
77680,
},
["Force Player Summon Imprisoned Soldier 000"] = {
77681,
},
["Cattura Granchio Cercafondo"] = {
77684,
},
["Force Player Summon Imprisoned Soldier 001"] = {
77685,
},
["Evocazione: Soldato Imprigionato 001"] = {
77686,
},
["Force Player Summon Imprisoned Soldier 002"] = {
77687,
},
["Evocazione: Soldato Imprigionato 002"] = {
77688,
},
["Vomito di Lava"] = {
77689,
77690,
77839,
99335,
99336,
99868,
153494,
153498,
153513,
175259,
213778,
},
["Dummy Spacer Aura - 0.5 Second"] = {
77691,
},
["Force Player Summon Imprisoned Soldier 003"] = {
77696,
},
["Evocazione: Soldato Imprigionato 003"] = {
77697,
},
["Getto di Magma"] = {
77703,
152598,
382563,
382564,
390974,
392125,
392126,
403578,
403579,
403583,
470210,
1228152,
1254719,
},
["Evocazione: Soldato Imprigionato 004"] = {
77704,
},
["Force Player Summon Imprisoned Soldier 004"] = {
77705,
},
["Aura Pallone di Salvataggio"] = {
77706,
},
["Aura Rosso Sangue"] = {
77707,
},
["Force Player Summon Imprisoned Soldier 005"] = {
77708,
},
["Evocazione: Soldato Imprigionato 005"] = {
77710,
},
["Evocazione: Soldato Imprigionato 006"] = {
77713,
},
["Force Player Summon Imprisoned Soldier 006"] = {
77714,
},
["Vertigine"] = {
77717,
173586,
},
["Evocazione: Aggressore Idra'kess"] = {
77719,
},
["Trama d'Ombra"] = {
77721,
90673,
90674,
90678,
186686,
},
["Frusta del Vuoto"] = {
77722,
},
["Evocazione: Soldato Imprigionato 007"] = {
77723,
},
["Force Player Summon Imprisoned Soldier 007"] = {
77724,
},
["Evocazione: Figlio di Tortolla"] = {
77725,
},
["Evocazione: Soldato Imprigionato 008"] = {
77726,
},
["Force Player Summon Imprisoned Soldier 008"] = {
77727,
},
["Evocazione: Soldato Imprigionato 009"] = {
77728,
},
["Force Player to Summon Child of Tortolla"] = {
77729,
},
["Force Player Summon Imprisoned Soldier 009"] = {
77730,
},
["Evocazione: Soldato Imprigionato 010"] = {
77732,
},
["Force Player Summon Imprisoned Soldier 010"] = {
77733,
},
["Evocazione: Soldato Imprigionato 011"] = {
77734,
},
["Force Player Summon Imprisoned Soldier 011"] = {
77735,
},
["Potere della Tartaruga!"] = {
77736,
},
["Evocazione: Soldato Imprigionato 012"] = {
77737,
},
["Force Player Summon Imprisoned Soldier 012"] = {
77738,
},
["Evocazione: Soldato Imprigionato 013"] = {
77739,
},
["Force Player Summon Imprisoned Soldier 013"] = {
77740,
},
["Bengala d'Emergenza"] = {
77741,
342909,
342910,
},
["Nemesis Crystal Red Glow Effect"] = {
77742,
},
["Evocazione: Aggressore Idra'kess - 50% Impatto"] = {
77750,
},
["Analisi del Cristallo di Nemesis"] = {
77753,
},
["Force Player to Examine Nemesis Crystal"] = {
77754,
},
["Eruzione di Lava"] = {
77756,
77762,
100549,
102131,
148204,
174928,
394607,
394614,
394616,
394623,
449556,
},
["Scavaterra Sabbiargento"] = {
77759,
},
["Gelo Pungente"] = {
77760,
77763,
207072,
362059,
362060,
373678,
373679,
373681,
388924,
},
["Ruggito Impetuoso"] = {
77761,
77764,
106898,
259168,
441493,
441497,
441498,
},
["Guscio di Tortolla"] = {
77770,
77775,
},
["Evocazione: Lancialame Darnassiano"] = {
77771,
77772,
},
["Furtività dell'Incursore Mantogelido"] = {
77780,
},
["Fiamme Soniche"] = {
77782,
78864,
78945,
},
["Quasi Feroce"] = {
77783,
},
["Immortal Coil Quest Invisibility Detection 1"] = {
77784,
},
["Rimozione Aura Tartaruga"] = {
77785,
},
["Fiamme Logoranti"] = {
77786,
100505,
100506,
126033,
134394,
134395,
134396,
134981,
134982,
358013,
358017,
358018,
358042,
358070,
},
["Respiro Sabbioso"] = {
77788,
77791,
346612,
},
["Rogo di Palude"] = {
77789,
},
["Immmortal Coil See Invisibility Erunak"] = {
77790,
},
["Amberstill Defense Credit"] = {
77792,
},
["Uscita del Terzo Portale Fiammeggiante"] = {
77802,
},
["Forcecast: Summon Deepseeker Crab"] = {
77804,
},
["Collare del Mastino"] = {
77807,
},
["Catene del Mastino"] = {
77809,
},
["Spiaccicamento Uova"] = {
77810,
},
["Uscita del Secondo Portale Fiammeggiante"] = {
77815,
},
["Consegna Runa del Ritorno"] = {
77819,
},
["Runa del Ritorno"] = {
77820,
},
["Estrazione Manufatti"] = {
77821,
},
["Vedi Guerrieri Che Annegano"] = {
77822,
},
["Vedi Soldati Che Annegano"] = {
77823,
},
["Generic Quest Invisibility D 2.0"] = {
77824,
},
["Soffio d'Ombrofuoco"] = {
77826,
213607,
213608,
216006,
405829,
405830,
406368,
406369,
410223,
410225,
418468,
418469,
420994,
421925,
448564,
448566,
449443,
449494,
1291519,
},
["Cue Fandral to Despawn"] = {
77828,
},
["Trogg Sleep"] = {
77831,
},
["Forcecast Summon Idra'kess Ambusher - Master"] = {
77834,
},
["Horde Pay It Forward See Inv"] = {
77835,
},
["Missione dell'Orda Individua Invisibilità 2"] = {
77837,
},
["Sfera Impenetrabile"] = {
77841,
},
["Determinazione Incrinata"] = {
77843,
},
["Evocazione: Vagone Krom'gar"] = {
77847,
},
["A bordo del Vagone Krom'gar"] = {
77848,
},
["General Trigger 1 to Vehicle"] = {
77849,
128871,
},
["Grunt Krom'gar"] = {
77851,
},
["Individua Invisibilità Missione 4, Missione"] = {
77852,
77860,
},
["Completamento Missione: 25945"] = {
77853,
},
["Cosmetic - Dark Channeling (State Effect, Non-Channeled)"] = {
77854,
},
["Cosmetic - Arcane Channeling (State Effect, Non-Channeled)"] = {
77855,
},
["Those Aren't Masks: Create Merciless Head"] = {
77856,
},
["Trasformazione Nazgrim"] = {
77857,
},
["Immortal Coil Invis Swap 2-3"] = {
77858,
},
["Immortal Coil Quest Invisibility Detection 3"] = {
77859,
},
["See Quest Invis 5"] = {
77861,
85339,
88234,
90342,
90528,
90747,
91952,
92358,
92550,
94445,
95477,
97745,
98540,
102393,
102873,
104083,
104567,
106196,
108914,
109303,
110477,
114897,
127435,
},
["Cancel See Invis Jorlan"] = {
77862,
},
["Generic Quest Invisibility \"5,\" Dungeon Set 2.0"] = {
77863,
},
["Enter Fight Phase Aura HORDE"] = {
77864,
},
["Evocazione: Nazgrim [P-7]"] = {
77865,
},
["Evocazione: Erunak [P-7]"] = {
77866,
},
["Evocazione: Guerriero 1 [P-7]"] = {
77867,
},
["Evocazione: Guerriero 2 [P-7]"] = {
77868,
},
["Evocazione: Guerriero 3 [P-7]"] = {
77869,
},
["Evocazione: Guerriero 4 [P-7]"] = {
77870,
},
["Evocazione: Guerriero 5 [P-7]"] = {
77871,
},
["Phase 8 Aura - Immortal Coil and Legion's Fate"] = {
77872,
},
["Phase 7 Aura - Immortal Coil and Legion's Fate"] = {
77873,
},
["Immortal Coil Invis Self"] = {
77874,
},
["Nazgrim Ping Companions"] = {
77875,
},
["Nazgrim Tag Naga"] = {
77877,
},
["Evocazione: Naga 01"] = {
77879,
},
["Summon Nespirah Abscess (East)"] = {
77880,
},
["Evocazione: Esploratore Azsh'ir"] = {
77882,
},
["Nazgrim Ping Companions 01"] = {
77883,
},
["Flusso d'Acqua"] = {
77885,
131948,
131950,
},
["Summon Nespirah Abscess (North)"] = {
77886,
},
["Summon Nespirah Abscess (Northeast)"] = {
77887,
},
["Summon Nespirah Abscess (Northwest)"] = {
77888,
},
["Summon Nespirah Abscess (South)"] = {
77890,
},
["Summon Nespirah Abscess (Southeast)"] = {
77891,
},
["Summon Nespirah Abscess (Southwest)"] = {
77892,
},
["Summon Nespirah Abscess (West)"] = {
77893,
},
["Respiro di Azshara"] = {
77894,
},
["Bubble and Abscess Summon - Master"] = {
77895,
},
["Rimozione Accumulo Sfera Impenetrabile"] = {
77897,
},
["Remove Impenetrable Sphere Stack - Forcecast"] = {
77899,
},
["Transfer Phase 7-8"] = {
77903,
},
["Visuale Spuntone"] = {
77904,
83480,
},
["Evocazione: Tomba Congelata"] = {
77906,
},
["Auto Impalamento"] = {
77907,
},
["Freeze Anim (Ready 1H)"] = {
77910,
},
["Red Radiation (Small)"] = {
77911,
},
["Rimedio"] = {
77912,
},
["Agita Arpione"] = {
77913,
},
["Individua Invisibilità Missione 6"] = {
77914,
85817,
90436,
90726,
92275,
94703,
97746,
98541,
},
["Summon Escape Seahorse (Horde)"] = {
77915,
},
["Selettore Calderone"] = {
77916,
},
["Tempesta di Fulmini"] = {
77918,
79047,
81562,
105465,
105467,
118003,
118004,
118005,
118007,
118008,
118040,
118053,
118054,
118055,
118064,
118077,
120562,
136192,
137260,
137261,
137283,
137313,
137966,
138187,
138234,
138299,
139982,
140549,
140551,
140553,
140554,
140555,
140560,
140774,
140775,
140808,
140811,
140819,
163724,
205467,
205475,
205476,
205520,
213079,
213087,
213088,
213093,
238620,
240171,
240173,
240176,
245137,
276258,
276260,
276262,
302722,
302733,
302734,
302736,
307308,
307311,
308176,
372136,
372138,
372144,
376182,
377760,
377762,
382173,
382174,
392486,
392488,
392572,
396986,
404707,
404708,
404709,
404710,
404712,
404715,
447926,
447927,
447929,
447930,
1286948,
1296942,
},
["Summon Escape Seahorse (Alliance)"] = {
77920,
},
["Assalto Salmastro"] = {
77921,
},
["See Quest Invis 5, D Set 2.0"] = {
77923,
78042,
},
["Lancio Bottiglia Rossa"] = {
77925,
77928,
},
["Summon Escape Seahorse (Master)"] = {
77927,
},
["Visuale Catena"] = {
77929,
77940,
79025,
79026,
79573,
85851,
178080,
},
["Phase Shift 6: Ruins of Vashj'ir"] = {
77930,
},
["Phase Shift 7: Ruins of Vashj'ir"] = {
77931,
},
["Lancio Bottiglia Blu"] = {
77932,
77934,
},
["Vessillo dell'Alleanza"] = {
77935,
},
["Evocazione: Erunak (Nespirah)"] = {
77936,
},
["Lancio Bottiglia Verde"] = {
77937,
77938,
},
["Forcecast Summon Erunak (Nespirah)"] = {
77945,
},
["Generic Quest Invisibility \"6,\" Shaman Spirit"] = {
77947,
},
["Vessillo dell'Orda"] = {
77951,
},
["Forcecast Summon Duarn/Erunak"] = {
77958,
},
["Evocazione: Granchio Cercafondo II"] = {
77959,
},
["Morso dell'Orca"] = {
77962,
},
["Fiamma Rovente - Effetto Missile"] = {
77967,
},
["Parassita di Lava"] = {
77969,
78019,
78020,
78936,
},
["\"Ammazzaelfi\""] = {
77979,
},
["Temporary Player Invisibility"] = {
77980,
},
["Cancel Temp Invis"] = {
77981,
},
["Gioco DND"] = {
77984,
77999,
78000,
78001,
78002,
78003,
},
["Put It On: Teleport - Alliance"] = {
77986,
},
["Catalizzatore di Crescita"] = {
77987,
},
["Put It On: Summon Merciless One in Control of You"] = {
77988,
},
["Aura Manufatto"] = {
77989,
},
["Servitori Liberati"] = {
77991,
},
["Put It On: Merciless One Controlled You's Mirror Image Aura"] = {
77996,
},
["Creatore Evocazione: Salva Erunak P8"] = {
77997,
},
["Spietato"] = {
78004,
265006,
},
["Evocazione: Salva Erunak P8"] = {
78005,
},
["Evocazione: Salva Thunk P8"] = {
78007,
},
["Put It On: Summon Merciless One Controlled You"] = {
78008,
},
["Evocazione: Salva Rendel P8"] = {
78009,
},
["Pacco di Fiasco"] = {
78012,
},
["Fiamma Fragorosa"] = {
78018,
78023,
78272,
78540,
78545,
78554,
78555,
78970,
78971,
78995,
78998,
294865,
294867,
294869,
},
["Put It On: Summon Engineer Hexascrub"] = {
78021,
},
["Put It On: Summon Fiasco Sizzlegrin"] = {
78022,
},
["Visuale Fiamma Fragorosa"] = {
78024,
},
["Dun Morogh - Unlearned Flight to Ironforge Airfield"] = {
78025,
},
["Attivatore Palla di Fuoco Sonica"] = {
78030,
},
["Force Cast Begin Flight to Airfield"] = {
78035,
},
["See Gurrok P1"] = {
78036,
},
["Cosmetic - Strangulate State"] = {
78037,
},
["Individua Invisibilità Missione 4 (Missione)"] = {
78041,
},
["Individua Invisibilità Missione 6, Spirito Sciamanico"] = {
78044,
},
["See Gurrok Q1"] = {
78045,
},
["Esca"] = {
78047,
81945,
216209,
295794,
296017,
300479,
309001,
321826,
377850,
440553,
440562,
1249626,
1280043,
1281413,
1283696,
},
["Evocazione: Raggio da Bombardamento dell'Orda"] = {
78051,
},
["Pulisci Occhiali a Infrarossi"] = {
78052,
},
["Forcecast Ruins Assault Horde"] = {
78053,
},
["Sergente Krom'gar"] = {
78054,
},
["See Quest Invis 7, Brew of the Month"] = {
78055,
},
["Generic Quest Invisibility \"7,\"  Brew of the Month"] = {
78056,
},
["Completamento Speleologia - ORDA"] = {
78063,
},
["Evocazione: Moanah a Brumafonda - ORDA"] = {
78065,
},
["Player Cast Gurrok Summon"] = {
78067,
},
["Evocazione: Gurrok a Brumafonda"] = {
78070,
},
["Soffio Sonico"] = {
78075,
78098,
78100,
},
["Strip See Invis Gurrok"] = {
78076,
},
["Evocazione: Rendel a Brumafonda ORDA"] = {
78077,
},
["See Pollard Q4"] = {
78078,
},
["See Gurrok D2"] = {
78079,
},
["Player Cast See Invis Q3 - HORDE"] = {
78080,
},
["Complete Battle for Gilneas Daily quest"] = {
78081,
78082,
},
["Put It On: Summon Jorlan Trueblade"] = {
78083,
},
["Put It On: Summon Bloodguard Toldrek"] = {
78084,
},
["Put It On: Summon Lieutenant \"Foxy\" Topper"] = {
78085,
},
["Put It On: Summon Sergeant Gertrude"] = {
78086,
},
["Cosmetic - Cower (Upper Body) Anim Kit"] = {
78087,
160138,
217783,
},
["Evocazione: Soffio Sonico"] = {
78091,
},
["Tracciamento"] = {
78092,
99826,
178842,
251599,
291859,
291929,
291971,
291978,
324610,
375338,
397741,
404923,
406605,
423477,
453592,
474095,
},
["Spaccature di Magma"] = {
78094,
78095,
78124,
78194,
93018,
93022,
125394,
133608,
},
["Infezione Parassitica"] = {
78097,
78941,
},
["Red Streaks Firework (Do Not Log)"] = {
78102,
},
["Yellow Rose Firework (Do Not Log)"] = {
78103,
},
["Blue Firework (Do Not Log)"] = {
78104,
},
["Green Firework (Do Not Log)"] = {
78105,
},
["Purple Firework (Do Not Log)"] = {
78106,
},
["Teletrasporto: Rut'theran"] = {
78107,
},
["Evocazione: Invasore Ferroscuro"] = {
78109,
},
["Intoccabile"] = {
78111,
126646,
295277,
295278,
328544,
},
["Put It On: Teleport - Horde"] = {
78112,
},
["Onda d'Urto Crepuscolare"] = {
78113,
79565,
100016,
},
["Carica del Crepuscolo"] = {
78114,
86584,
},
["Palla di Fuoco Sonica"] = {
78115,
},
["Vedi Soldati Imprigionati"] = {
78118,
},
["Vedi Guerrieri Imprigionati"] = {
78119,
},
["Full Power No Regen"] = {
78120,
},
["Scudo Fiammeggiante"] = {
78125,
101484,
},
["Fiammata Potenziata"] = {
78133,
78134,
78135,
},
["Armatura Fiammeggiante"] = {
78137,
247083,
},
["Fessura del Crepuscolo"] = {
78160,
93546,
},
["Potenziamento d'Armatura Selvaggio Pesante"] = {
78166,
78437,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 00"] = {
78167,
},
["Protezioni Strinate"] = {
78169,
78419,
},
["Protezioni del Crepuscolo"] = {
78170,
78420,
},
["Protezioni di Scaglie di Drago"] = {
78171,
78477,
},
["Protezioni di Scaglianera"] = {
78172,
78478,
},
["Emote State Hold Rifle"] = {
78174,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 02"] = {
78182,
},
["Incidi Carne"] = {
78184,
},
["Force Player Summon Imprisoned Warrior 000"] = {
78185,
},
["Esca per Mordicchio"] = {
78186,
},
["Evocazione: Soldato Imprigionato 000"] = {
78188,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 04"] = {
78190,
},
["Cattura Mordicchio"] = {
78191,
},
["Cosmetic - Deepholm Rock"] = {
78193,
},
["Chiama Meteora"] = {
78196,
},
["Armatura Liquefatta"] = {
78199,
},
["Zero Assoluto"] = {
78201,
78206,
78208,
78223,
206585,
258660,
334692,
334693,
372456,
372458,
372990,
373004,
375450,
377047,
377048,
377233,
377237,
387838,
387880,
387928,
388008,
396722,
},
["Intro 1 Transform Visual"] = {
78205,
},
["Alito di Fuoco Fragoroso"] = {
78207,
78221,
78353,
78354,
78503,
},
["Impatto Meteorico"] = {
78209,
87701,
99287,
99558,
182580,
212380,
},
["Force Player Summon Imprisoned Warrior 001"] = {
78210,
},
["Canalizzazione di Fusione dell'Armatura"] = {
78211,
79536,
},
["Evocazione: Guerriero Imprigionato 001"] = {
78212,
},
["Evocazione: Alito di Fuoco Fragoroso"] = {
78213,
},
["Force Player Summon Imprisoned Warrior 002"] = {
78214,
},
["Evocazione: Guerriero Imprigionato 002"] = {
78215,
},
["Effetto Bolla"] = {
78216,
392725,
},
["Attivatore Accumulo di Velocità"] = {
78217,
},
["Effetto Accumulo di Velocità"] = {
78218,
},
["Bagliore Granchio"] = {
78224,
},
["Esplosione Acida"] = {
78225,
136219,
136220,
136856,
441080,
441083,
441084,
442111,
460092,
460782,
},
["Twilight Birthflame Channeling"] = {
78226,
},
["Alito di Fuoco Fragoroso - Lancio Invertito"] = {
78230,
},
["Force Player Summon Imprisoned Warrior 003"] = {
78231,
},
["Evocazione: Guerriero Imprigionato 003"] = {
78232,
},
["Evocazione: Guerriero Imprigionato 004"] = {
78233,
},
["Evocazione: Guerriero Imprigionato 005"] = {
78234,
},
["Evocazione: Guerriero Imprigionato 006"] = {
78235,
},
["Evocazione: Guerriero Imprigionato 007"] = {
78236,
},
["Evocazione: Guerriero Imprigionato 008"] = {
78237,
},
["Evocazione: Guerriero Imprigionato 009"] = {
78238,
},
["Evocazione: Guerriero Imprigionato 010"] = {
78239,
},
["Evocazione: Guerriero Imprigionato 011"] = {
78240,
},
["Evocazione: Guerriero Imprigionato 012"] = {
78241,
},
["Evocazione: Guerriero Imprigionato 013"] = {
78242,
},
["Precisione Crepuscolare"] = {
78243,
},
["Force Player Summon Imprisoned Warrior 004"] = {
78246,
},
["Force Player Summon Imprisoned Warrior 005"] = {
78247,
},
["Force Player Summon Imprisoned Warrior 006"] = {
78248,
},
["Force Player Summon Imprisoned Warrior 007"] = {
78249,
},
["Force Player Summon Imprisoned Warrior 008"] = {
78250,
},
["Force Player Summon Imprisoned Warrior 009"] = {
78251,
},
["Force Player Summon Imprisoned Warrior 010"] = {
78252,
},
["Force Player Summon Imprisoned Warrior 011"] = {
78253,
},
["Force Player Summon Imprisoned Warrior 012"] = {
78254,
},
["Force Player Summon Imprisoned Warrior 013"] = {
78255,
},
["Richiama Grande Papà"] = {
78256,
},
["Controlla Grande Papà"] = {
78257,
},
["Sussurra a Grande Papà"] = {
78258,
78259,
},
["Evocazione: Signor D"] = {
78260,
},
["Return Player to Final Vision Point"] = {
78262,
},
["Phase Shift 3: Que'Dormir Terrace"] = {
78263,
},
["Forcecast Summon Battlemaiden, Vision 3"] = {
78265,
},
["Sira'kess Tide Priestess Orders Credit"] = {
78266,
},
["Fathom-Caller Azrajar Orders Credit"] = {
78267,
},
["Naz'jar Honor Guard Orders Credit"] = {
78268,
},
["Quest Credit: That's Why They Call Them Peons"] = {
78269,
},
["Evocazione: Pensatore Kvaldir"] = {
78270,
},
["Phase Shift 1 Kelp Forest and Holding Pens"] = {
78271,
},
["Creature - Flametongue Weapon Proc"] = {
78275,
},
["Casco da Immersione"] = {
78276,
113175,
119689,
203260,
262788,
264846,
276114,
1213473,
},
["Evocazione: Bombanguilla"] = {
78277,
78514,
},
["Attrazione Anguilla"] = {
78278,
78511,
},
["Bombanguilla"] = {
78279,
78516,
},
["Evocazione: Oskar Cantascava"] = {
78283,
},
["Controlla Artiglieria Pesante Goblin"] = {
78286,
},
["Dominio Creatura"] = {
78287,
294156,
},
["Dominate Great Shark - TRIGGERED"] = {
78288,
},
["Force Player Ride Shark"] = {
78289,
},
["Cavalca Squalo Grande"] = {
78290,
},
["Aura del Bombardiere di Forgiardente"] = {
78291,
},
["Bombardamento a Tappeto!"] = {
78292,
122160,
122207,
124439,
132935,
132938,
132939,
132940,
141440,
141441,
176297,
271438,
275545,
275546,
1262561,
},
["Mangia Naga"] = {
78296,
},
["Ritorno in Salvo"] = {
78297,
},
["Aura Esca per Squali"] = {
78300,
},
["Attivatore Attacco dello Squalo"] = {
78301,
},
["Mangiami!"] = {
78302,
267926,
267929,
435132,
435134,
1282210,
},
["Incantesimo Mangia Naga"] = {
78303,
},
["Kill Credit to Target's Master"] = {
78305,
},
["Legionario Krom'gar"] = {
78306,
78310,
},
["Quest Check Aura"] = {
78307,
},
["Attivazione Aura Ritorno"] = {
78308,
},
["Controllo del Grado Militare Krom'gar"] = {
78309,
},
["More Blood for the Depths: Wavespeaker Valoren's Shark Pushback"] = {
78313,
},
["Saluti in Sella"] = {
78314,
},
["Frustali"] = {
78315,
},
["Frustato!"] = {
78317,
78327,
},
["Transfer Phase 2-1"] = {
78319,
},
["Phase Shift 8: Quel'Dormir Terrace"] = {
78322,
},
["Phase Shift 9: Quel'Dormir Terrace"] = {
78323,
},
["Phase Shift 10: Quel'Dormir Terrace"] = {
78324,
},
["Free Wil'hai: Wil'hai Break Free Check"] = {
78326,
},
["Forcecast Phase Shift 9: Quel'Dormir Terrace"] = {
78329,
},
["Forcecast Phase Shift 10: Quel'Dormir Terrace"] = {
78330,
},
["Battlemaiden Final Phase Master"] = {
78332,
},
["Free Wil'hai: Tentacle Horror - Constrict Cover"] = {
78333,
},
["Penalità del Coboldo Soggiogato"] = {
78334,
},
["Dispel Subdued Kobold Counter"] = {
78335,
},
["Potenza Vudù"] = {
78336,
78337,
78338,
258950,
},
["Tentacle Horror: Constrict Ride Vehicle"] = {
78339,
},
["Soffia Corno da Guerra dei Coboldi"] = {
78341,
},
["Clearing the Defiled: Defile Me Aura"] = {
78342,
},
["Clearing the Defiled: Corruption from Below Beam"] = {
78343,
},
["Clearing the Defiled: Defiled Visual"] = {
78344,
},
["Campione Krom'gar"] = {
78345,
78346,
},
["Bomba a Gas Naturale"] = {
78348,
78349,
},
["Vedi Spie dell'Alleanza"] = {
78350,
},
["Visuale Spia dell'Alleanza"] = {
78351,
},
["Burning Bomber State"] = {
78357,
},
["Clearing the Defiled: Corruption from Below Bolt Visual"] = {
78361,
},
["Dilaniamento Letale"] = {
78362,
},
["Attrezzatura Antincendio"] = {
78363,
},
["Totem di Confinamento di Erunak"] = {
78365,
},
["Into the Totem: Dummy to Totem on Death"] = {
78366,
},
["Into the Totem: Erunak's Confinement Totem Area Aura - Trigger"] = {
78368,
},
["Evocazione: Demolitore Krom'gar"] = {
78374,
},
["Potenziamento d'Armatura Selvaggio"] = {
78379,
},
["Mantello Selvaggio"] = {
78380,
},
["Mini Thor"] = {
78381,
},
["Cosmetic - Searing Flame"] = {
78382,
},
["Cosmetic - Searing Flame Missile Effect"] = {
78383,
},
["Visuale Fiamma Rovente"] = {
78387,
},
["Bracciali dello Tsunami"] = {
78388,
},
["Aduna Difensori dell'Aerodromo"] = {
78389,
},
["Pesce Nascosto"] = {
78392,
},
["Cintura dello Tsunami"] = {
78396,
},
["Rete Ignifuga"] = {
78397,
},
["Bracciali del Marchio Oscuro"] = {
78398,
},
["Guanti del Marchio Oscuro"] = {
78399,
},
["Bracciali Rinforzati dal Vento"] = {
78400,
},
["Guanti Rinforzati dal Vento"] = {
78401,
},
["Bracciali di Guscio Tagliente"] = {
78402,
},
["Eccesso d'Ira Fuso"] = {
78403,
},
["Spallacci di Guscio Tagliente"] = {
78404,
},
["Mantello di Scaglie Indurite"] = {
78405,
},
["Guanti dello Tsunami"] = {
78406,
},
["Stivali del Marchio Oscuro"] = {
78407,
},
["Stivali Rinforzati dal Vento"] = {
78408,
},
["Stivali di Guscio Tagliente"] = {
78409,
},
["Stivali dello Tsunami"] = {
78410,
},
["Spallacci del Marchio Oscuro"] = {
78411,
},
["Cintura Rinforzata dal Vento"] = {
78413,
},
["Guanti di Guscio Tagliente"] = {
78414,
},
["Spallacci dello Tsunami"] = {
78415,
},
["Cintura del Marchio Oscuro"] = {
78416,
},
["Spallacci Rinforzati dal Vento"] = {
78417,
},
["Cintura di Guscio Tagliente"] = {
78418,
},
["Corazza Foderata dello Tsunami"] = {
78423,
},
["Elmo del Marchio Oscuro"] = {
78424,
},
["Gambiere Rinforzate dal Vento"] = {
78425,
},
["Elmo di Guscio Tagliente"] = {
78426,
},
["Gambiere dello Tsunami"] = {
78427,
},
["Corazza Foderata del Marchio Oscuro"] = {
78428,
},
["Armatura Rinforzata dal Vento"] = {
78429,
},
["Gambiere di Guscio Tagliente"] = {
78430,
},
["Alito di Fuoco Fragoroso - Fuoco Periodico"] = {
78431,
},
["Elmo dello Tsunami"] = {
78432,
},
["Gambiere del Marchio Oscuro"] = {
78433,
},
["Elmo Rinforzato dal Vento"] = {
78434,
},
["Maglia di Guscio Tagliente"] = {
78435,
},
["Cuoio Selvaggio Pesante"] = {
78436,
},
["Mantello delle Bestie"] = {
78438,
},
["Mantello della Guerra"] = {
78439,
},
["Bracciali di Dragonpelle Malvagi"] = {
78444,
},
["Cintura di Dragonpelle Malvagia"] = {
78445,
},
["Bracciali di Cuoio Malvagi"] = {
78446,
},
["Guanti di Cuoio Malvagi"] = {
78447,
},
["Bracciali di Scaglianera Malvagi"] = {
78448,
},
["Guanti di Scaglianera Malvagi"] = {
78449,
},
["Bracciali di Scaglie di Drago Malvagi"] = {
78450,
},
["Spallacci di Scaglie di Drago Malvagi"] = {
78451,
},
["Guanti di Dragonpelle Malvagi"] = {
78452,
},
["Stivali di Dragonpelle Malvagi"] = {
78453,
},
["Stivali di Cuoio Malvagi"] = {
78454,
},
["Spallacci di Cuoio Malvagi"] = {
78455,
},
["Stivali di Scaglianera Malvagi"] = {
78456,
},
["Cintura di Scaglianera Malvagia"] = {
78457,
},
["Stivali di Scaglie di Drago Malvagi"] = {
78458,
},
["Guanti di Scaglie di Drago Malvagi"] = {
78459,
},
["Cinturone Fulminante"] = {
78460,
},
["Cintura dei Sospiri Malvagia"] = {
78461,
},
["Fascia di Cuoio Tempestoso"] = {
78462,
},
["Cintura a Coste di Vipera"] = {
78463,
},
["Spallacci di Dragonpelle Malvagi"] = {
78464,
},
["Lure Stalk Visual"] = {
78466,
},
["Armatura di Dragonpelle Malvagia"] = {
78467,
},
["Cintura di Cuoio Malvagia"] = {
78468,
},
["Elmo di Cuoio Malvagio"] = {
78469,
},
["Spallacci di Scaglianera Malvagi"] = {
78470,
},
["Gambali di Scaglianera Malvagi"] = {
78471,
},
["Cintura di Scaglie di Drago Malvagia"] = {
78473,
},
["Elmo di Scaglie di Drago Malvagio"] = {
78474,
},
["Mantello del Rasoio Tagliente"] = {
78475,
},
["Mantello di Scaglie di Drago del Crepuscolo"] = {
78476,
},
["Gambali di Dragonpelle Malvagi"] = {
78479,
},
["Elmo di Dragonpelle Malvagio"] = {
78480,
},
["Armatura di Cuoio Malvagia"] = {
78481,
},
["Gambali di Cuoio Malvagi"] = {
78482,
},
["Armatura di Scaglianera Malvagia"] = {
78483,
},
["Elmo di Scaglianera Malvagio"] = {
78484,
},
["Gambali di Scaglie di Drago Malvagi"] = {
78485,
},
["Armatura di Scaglie di Drago Malvagia"] = {
78486,
},
["Corazza Foderata della Furia della Natura"] = {
78487,
},
["Cotta dell'Assassino"] = {
78488,
},
["Corazza Foderata di Scaglie del Crepuscolo"] = {
78489,
},
["Giubba dell'Ammazzadraghi"] = {
78490,
},
["Chiamata del Draghetto"] = {
78491,
},
["Bombe Martello di Ferro"] = {
78499,
},
["Dun Morogh: Unlearned Airfield Taxi"] = {
78510,
},
["Vortice delle Sabbie"] = {
78515,
79109,
79399,
79441,
79447,
83096,
83097,
93570,
173390,
306516,
306517,
},
["Cliffwalker Post Phase Quest 05"] = {
78517,
},
["Cliffwalker Post Phase Quest 06"] = {
78518,
},
["Evocazione: Spezzaossa Kvaldir"] = {
78520,
},
["Forcecast Summon Kvaldir Bonesnapper"] = {
78522,
},
["Into the Totem: Erunak's Confinement Totem Area Aura - Effect"] = {
78523,
},
["Transfer Phase 1-2"] = {
78525,
},
["Battaglia per Gilneas"] = {
78528,
},
["Generale Krom'gar"] = {
78529,
},
["Teletrasporto: Vortice delle Sabbie"] = {
78531,
},
["... It Will Come: Energy Fountain Visual"] = {
78532,
},
["... It Will Come: Ground Rumble Visual"] = {
78541,
},
["Estrazione Olio"] = {
78547,
},
["... It Will Come: Ground Rift"] = {
78552,
},
["Missili Oscuri"] = {
78556,
},
["Foraggio"] = {
78557,
78558,
129508,
149463,
176797,
233827,
233828,
},
["Extract Oil Effect"] = {
78559,
},
["... It Will Come: Quest Accept Visual"] = {
78571,
},
["Rendi Trasparente"] = {
78572,
93403,
},
["Fuoco del Cavalca Rupe"] = {
78573,
},
["Freccia Sputafuoco"] = {
78587,
},
["The Perfect Fuel: Mix Logic"] = {
78598,
},
["Attivatore Modulazione Fiamma Accecante"] = {
78603,
},
["... It Will Come: Ick'thys Beam Controller"] = {
78604,
},
["... It Will Come: Ick'thys Beam Visual"] = {
78605,
},
["... It Will Come: Ground Rumble Earthquake"] = {
78607,
},
["Cosmetic - Billowing Smoke Cloud (5 sec)"] = {
78608,
},
["Cosmetic - Billowing Smoke Cloud (1 sec)"] = {
78609,
},
["Cosmetic - Burn (1 sec)"] = {
78610,
},
["Lazo per Cavalluccio Marino"] = {
78612,
},
["Our Aquatic Neigh-bors: Seahorse Transform"] = {
78615,
},
["Our Aquatic Neigh-bors: Thresher Transform"] = {
78616,
},
["Figli di Alamorte"] = {
78619,
78620,
80785,
80787,
},
["Raffica d'Ombrofuoco"] = {
78621,
406366,
},
["Temporary Aura Phase Quest 01"] = {
78626,
},
["Olio Pietrificante"] = {
78627,
78639,
78640,
80486,
},
["Arresta"] = {
78628,
},
["Corsia Preferenziale"] = {
78631,
78632,
},
["Saranno Famosi"] = {
78634,
78635,
},
["Perp Walk Pulse"] = {
78641,
},
["Credit for Arresting Slaghammer"] = {
78642,
},
["Totem Torvo"] = {
78648,
},
["Soffocamento Garrosh"] = {
78666,
84749,
},
["Cavalca Garrosh"] = {
78668,
},
["Archeologia"] = {
78670,
88961,
89718,
89719,
89720,
89721,
89722,
110393,
158762,
195127,
278910,
},
["Quest Complete Cliffwalker Finale"] = {
78671,
},
["Ironforge: Unlearned Loch Modan Taxi"] = {
78672,
},
["Aggancio"] = {
78673,
220764,
220769,
220772,
220775,
252871,
317093,
317243,
317244,
317543,
472970,
473006,
473007,
473008,
},
["Cometa Arcana"] = {
78674,
98994,
98995,
99118,
123330,
162627,
164087,
197626,
213797,
292659,
1236640,
1236917,
1264677,
1271222,
},
["Fascio Solare"] = {
78675,
81261,
97547,
129888,
129889,
129891,
165282,
165283,
165286,
177454,
295521,
295532,
295533,
300660,
300678,
300682,
311930,
313030,
420231,
420235,
421399,
421934,
421935,
421936,
422955,
422957,
1244290,
1264225,
1264226,
1264227,
},
["Cliffwalker Post Phase Quest 07"] = {
78676,
},
["Adunata d'Ossa"] = {
78679,
78682,
78684,
},
["Dun Morogh - Unlearned Flight to Gol'Bolar Quarry"] = {
78680,
},
["Effetti del Mini Giostriere Blu"] = {
78681,
},
["Mini Giostriere Blu"] = {
78683,
},
["Mini Giostriere Dorato"] = {
78685,
},
["Effetti del Mini Giostriere Dorato"] = {
78686,
},
["Unplug L'ghorek: Water Beam to Ogres"] = {
78688,
},
["Unplug L'ghorek: Water Beam to Tentacle"] = {
78689,
},
["Update Cathedral Auras and Sanctuary"] = {
78690,
},
["Toxic Sludge Visual 1"] = {
78691,
},
["Intro 4 Lift Off Anim Kit"] = {
78692,
},
["The Undershell: Earthquake"] = {
78694,
},
["Bandiera Rigor Mortis"] = {
78695,
},
["Ricarica Controllore"] = {
78696,
},
["Motori Zeppelin Goblin"] = {
78701,
},
["Forma Fantasma"] = {
78703,
78837,
},
["Urlo Minaccioso"] = {
78710,
81753,
91034,
350922,
},
["L'ghorek: Ascendant Light Beam"] = {
78715,
},
["Communing with the Ancient: L'ghorek's Brain Activity"] = {
78716,
},
["Individua Invisibilità Missione 8"] = {
78717,
83069,
83071,
85315,
97748,
98989,
},
["Generic Quest Invisibility 8"] = {
78718,
},
["Forcecast Spirit Trance"] = {
78720,
},
["Respinta di Budd"] = {
78721,
},
["Risucchio Energetico Consiglio"] = {
78725,
},
["Camuffamento da Spietato"] = {
78729,
},
["Intro 5A Start Fight Proc"] = {
78730,
},
["Selettore Generazione"] = {
78731,
},
["Gorgo"] = {
78732,
78733,
125564,
125566,
167206,
167207,
167208,
167210,
168214,
168226,
168228,
168229,
276957,
394439,
394467,
394475,
394477,
424516,
456889,
456893,
1286672,
1286674,
1287249,
1291223,
1291224,
1291495,
1291496,
1291507,
1293110,
1293111,
1293112,
1293113,
},
["Attivazione"] = {
78740,
78741,
118212,
147814,
158367,
163966,
165430,
170517,
170734,
173741,
179491,
179537,
192644,
203356,
207281,
207791,
207792,
213850,
216047,
220037,
229027,
229032,
229575,
229694,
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
249972,
250718,
251359,
253052,
255679,
256667,
260036,
263971,
266232,
266233,
266234,
266235,
266245,
266252,
266253,
266256,
266257,
267589,
270010,
270054,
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
298542,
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
322999,
324649,
324713,
325341,
326089,
327895,
327912,
329535,
329546,
330426,
330427,
330432,
334099,
334267,
335664,
337259,
337529,
339419,
339485,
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
352830,
353449,
355419,
355676,
359228,
359244,
359930,
360910,
361212,
361753,
362219,
362525,
363752,
363754,
365986,
365987,
368633,
368777,
370576,
374417,
374591,
374913,
376735,
383510,
383526,
383893,
383894,
384448,
386198,
389353,
390961,
392577,
398092,
398709,
400982,
401363,
401475,
402701,
402702,
408296,
411397,
411401,
411402,
414310,
414311,
414343,
422263,
429955,
430331,
432034,
432094,
434044,
434222,
441376,
443459,
446145,
456426,
461425,
464046,
466709,
466718,
466726,
467383,
467385,
470918,
472247,
1219620,
1221144,
1223730,
1224803,
1224806,
1224807,
1227524,
1229425,
1230146,
1230147,
1230150,
1230154,
1232433,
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
1240587,
1240588,
1240767,
1240768,
1241431,
1247306,
1247307,
1247318,
1247319,
1247320,
1247321,
1247655,
1249106,
1250409,
1250416,
1251282,
1253199,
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
1276940,
1277566,
1277567,
1281880,
1281881,
1281882,
1286596,
1288478,
1288951,
1289427,
1297586,
1299606,
1310572,
},
["Raggio di Bolle"] = {
78742,
78743,
78744,
93500,
93501,
96996,
96997,
101683,
101684,
},
["Controller Recharge Periodic Trigger"] = {
78745,
},
["Mano di Azshara"] = {
78747,
78748,
},
["Intro 2 Stalker Transform"] = {
78750,
},
["Intro 3 Shrink Aura"] = {
78753,
},
["Schiaffo del Tentacolo 01"] = {
78758,
},
["Runestones of Binding: Candidate Beam"] = {
78766,
},
["Runestones of Binding: Compelled Elemental Beam"] = {
78767,
},
["Runestones of Binding: Elemental Summoning In"] = {
78768,
},
["Ascend No More!: Ancient Conduit Bunny Explosion"] = {
78771,
},
["Runestones of Binding: Compelled Elemental Transform 1"] = {
78774,
},
["Cosmetic - Fire Force Shield (Blue)"] = {
78775,
},
["Pozione Enigmatica"] = {
78778,
80487,
},
["Toxic Sludge Visual 2"] = {
78779,
},
["Ping Soldiers (Jump Off Ship)"] = {
78782,
},
["Toxic Sludge Visual 3"] = {
78783,
},
["Evocazione: Re Varian Wrynn"] = {
78786,
78794,
},
["Evocazione: Zep 1"] = {
78787,
},
["King Wrynn Response Trigger"] = {
78803,
78804,
78805,
},
["Sedile della Formazione di Zeppelin 7"] = {
78806,
},
["Ardente"] = {
78810,
101089,
101092,
101093,
148430,
148468,
162973,
186505,
186510,
251445,
254384,
},
["Granata di Salice McKittrick"] = {
78811,
79059,
},
["Evocazione: Zep 2"] = {
78818,
},
["Evocazione: Zep 3"] = {
78819,
},
["Evocazione: Zep 4"] = {
78820,
},
["Siluro"] = {
78824,
78825,
94827,
95659,
130396,
130721,
131284,
131458,
133728,
133730,
133941,
157601,
157603,
287202,
},
["Evocazione: Naga"] = {
78829,
177764,
178006,
178714,
},
["Vomito Proiettile"] = {
78830,
},
["Cancel Wrynn Aura"] = {
78833,
},
["Freccia Infuocata (Colpito)"] = {
78834,
},
["Scudo di Punte d'Elementio"] = {
78835,
78859,
94660,
95333,
95334,
95336,
},
["Freccia Infuocata (Mancato)"] = {
78836,
},
["Freccia Esplosiva di Enohar"] = {
78838,
},
["Massacro Oscuro"] = {
78839,
1245032,
1245033,
1245034,
1245035,
1245036,
1245037,
1245038,
1245039,
1245171,
1245203,
1246204,
1290002,
},
["Timer Massacro Oscuro"] = {
78840,
},
["Grande Flotta Aerea FX"] = {
78843,
},
["Small Air Fleet FX - Left"] = {
78844,
},
["Summon Drowned Gilnean Spirit (Male)"] = {
78847,
},
["Summon Drowned Gilnean Spirit (Female)"] = {
78848,
},
["Summon Drowned Gilnean Spirit (Master)"] = {
78849,
},
["Ascend No More!: Channel to Twilight Candidate Flavor"] = {
78850,
},
["Sabbie Soffocanti"] = {
78851,
138742,
},
["Chiama Gran Destriero di Roccavento"] = {
78852,
},
["Volo dello Spirito di Gilneas Annegato"] = {
78853,
},
["Forza Gran Destriero di Roccavento"] = {
78854,
},
["Portatore della Bandiera di Roccavento"] = {
78855,
240406,
},
["Scala di Corda"] = {
78856,
137626,
150850,
182883,
182889,
182890,
182891,
182892,
183711,
265903,
269225,
273849,
277196,
278048,
281151,
284680,
286327,
287427,
288444,
289784,
317555,
},
["Rope Ladder Forcecast"] = {
78857,
137627,
},
["Irradiated Technician State"] = {
78858,
},
["Small Air Fleet FX - Right"] = {
78860,
},
["Impulso Crepuscolare Periodico"] = {
78861,
92957,
},
["Impulso Crepuscolare"] = {
78862,
92958,
},
["Abyssal Breach Event Phase 10 - Alliance"] = {
78863,
},
["Aerodromo di Garrosh FX"] = {
78865,
},
["Trasmutazione: Elementi Viventi"] = {
78866,
},
["Goggles on Forehead State"] = {
78874,
},
["Fendente Guizzante"] = {
78894,
83622,
90905,
96437,
132247,
208192,
},
["Infusione Glaciale"] = {
78895,
82666,
},
["Fuoco Infuso"] = {
78896,
},
["Troppo Rumore!"] = {
78897,
},
["Attivatore Devastazione"] = {
78898,
},
["Kit di Primo Soccorso di Gus"] = {
78899,
},
["Cosmetic - Worshipping Anim Kit"] = {
78900,
},
["Cura dell'Inserviente Goblin"] = {
78901,
},
["Effetto di Terra Bruciata"] = {
78902,
},
["Spinning Out of Control State"] = {
78905,
},
["Inserviente Goblin"] = {
78906,
},
["Spezza Concentrazione Incantesimo"] = {
78909,
},
["Virata Evasiva della Flotta Aerea"] = {
78911,
},
["Amorevoli Cure dell'Infermiera Goblin"] = {
78920,
},
["Evocazione: Infermiera Goblin"] = {
78922,
},
["Pugno del Pollo"] = {
78925,
324683,
},
["Cure dell'Infermiera Goblin"] = {
78929,
},
["Occhiali da Sole di Horatio"] = {
78935,
},
["Vomito Infetto"] = {
78937,
},
["Baluardo d'Elementio"] = {
78939,
95331,
196153,
1228492,
1230226,
1230277,
1230278,
1230293,
1230311,
1230615,
},
["Ascend No More!: Twilight Candidate Transform into Ascendant"] = {
78942,
},
["Teleport (Alliance Sub)"] = {
78947,
},
["Teleport (Horde Sub)"] = {
78948,
},
["Twilight Extermination: Attuned Runestone of Binding - Summon Possessed Torrent"] = {
78952,
},
["Cosmetic - Twilight Breath"] = {
78954,
},
["Torrente"] = {
78955,
124935,
195525,
197805,
198495,
200072,
201991,
201992,
220390,
220391,
220394,
228514,
267096,
267101,
267105,
267110,
267111,
267112,
275848,
275849,
275970,
275976,
275978,
368452,
368453,
1264307,
},
["Torna da L'ghorek!"] = {
78956,
},
["Resonating Clash Air Clear"] = {
78958,
},
["Cosmetic - Combat Attack 1H (Thrust)"] = {
78959,
},
["Impatto Ferita"] = {
78960,
},
["Impatto Critico Ferita"] = {
78961,
},
["Incantesimo di Cura dell'Infermiera Goblin"] = {
78962,
},
["Aura Curativa dell'Infermiera Goblin"] = {
78963,
},
["Tocco Delicato"] = {
78965,
},
["Fiamma Fragorosa - Lancio Invertito"] = {
78967,
},
["Rovina d'Acqua"] = {
78968,
79019,
1241853,
},
["Accumulo di Velocità"] = {
78969,
},
["Feeling Crabby?: Create Canal Crab Cover"] = {
78974,
},
["Feeling Crabby?: Create Canal Crab"] = {
78975,
},
["Twilight Extermination: Twilight Devotee to Ascendant Missile"] = {
78977,
},
["Sacca di Pelle Corrotta"] = {
78978,
},
["Zampa di Cacciatore Furtivo Rotta"] = {
78979,
},
["Impasto di Cervello di Stridente"] = {
78980,
},
["Mescolanza Demoniaca"] = {
78981,
78983,
},
["Ricettacolo Demoniaco"] = {
78982,
78984,
},
["Spezza Torpore di Marl"] = {
78985,
},
["Scudo di Marl"] = {
78986,
},
["Cosmetic - Neptulon Summon"] = {
78997,
},
["Frammento Sismico"] = {
79002,
79009,
79015,
79021,
86856,
86858,
86860,
86862,
86863,
},
["Abyssal Breach Event Phase 20 - Alliance"] = {
79003,
},
["Momento di Vulnerabilità"] = {
79010,
79011,
},
["Recupero Accelerato"] = {
79012,
},
["Seismic Shard Targeting"] = {
79013,
80511,
},
["Carica di Frammento Sismico"] = {
79014,
},
["Essiccazione"] = {
79020,
143566,
211156,
267626,
},
["Misura di Sicurezza: Incenerimento"] = {
79023,
79035,
},
["Salto dal Trampolino"] = {
79024,
79040,
79043,
79044,
79046,
},
["Fase - Missione Specifico per Zona 21"] = {
79041,
},
["Pietra Runica del Vincolo Attivata"] = {
79045,
},
["Wavespeaker Post Vision 1 Trigger"] = {
79048,
},
["The Amulet of Grol: Summon Grol"] = {
79049,
},
["Scudo Energetico"] = {
79050,
82858,
133154,
262412,
466299,
1236134,
1236278,
1236993,
1241241,
},
["Player Summon Naga Aura"] = {
79051,
81375,
},
["Personaggio Evocazione: Naga"] = {
79053,
},
["Sense Demons Visual"] = {
79083,
},
["Energia Indomabile"] = {
79084,
285420,
},
["Frammenti della Terra"] = {
79088,
81563,
84931,
84934,
84935,
84945,
159079,
159080,
},
["Ira di Neptulon"] = {
79091,
},
["Lame Irrequiete"] = {
79096,
},
["Cattive Acque"] = {
79111,
},
["Oscurità Antica"] = {
79113,
79115,
},
["Bastone Vagabondo"] = {
79116,
145536,
},
["Totem della Contrazione di Valoren"] = {
79127,
},
["Ferite Avvelenate"] = {
79134,
},
["Effetto Esplosione Gelida"] = {
79138,
},
["Free Wil'hai: Shrinkage Beam"] = {
79139,
},
["Ritorsione"] = {
79140,
256495,
},
["Cosmetic - Abyssal Summoning (Caster)"] = {
79142,
},
["Carrello del Vagabondo"] = {
79143,
},
["Cosmetic - Abyssal Summoning (Target)"] = {
79144,
},
["Cosmetic - Abyssal Summoning (Summon)"] = {
79145,
},
["Abisso Eterno"] = {
79149,
},
["Corrupted Body"] = {
79155,
},
["Royal Guard - Attention Stance"] = {
79157,
},
["Cosmetic - Carry Rifle at attention"] = {
79158,
},
["Rimozione Esplosione Gelida"] = {
79159,
},
["Stivali Ali"] = {
79160,
79161,
79162,
79167,
},
["Boom Boots Bunny Aura"] = {
79163,
},
["Ping Taylor"] = {
79164,
},
["Boom Boots Bunny Scale"] = {
79166,
},
["Aggro Hobo"] = {
79168,
},
["Evocazione: Saccheggiatore Ladruncolo"] = {
79169,
79170,
79171,
79172,
79173,
},
["Spruzzo di Sabbia"] = {
79174,
152258,
181183,
196127,
196129,
386993,
392285,
395174,
},
["Taglia e Affetta"] = {
79175,
79176,
131560,
131568,
131569,
131571,
131585,
133056,
133057,
163414,
163581,
164588,
164593,
164595,
262308,
263313,
299768,
337214,
383873,
383877,
449768,
},
["Informazioni di Hobo"] = {
79177,
79178,
79179,
79181,
79182,
79183,
79184,
},
["Death Cue Start"] = {
79180,
},
["Cue Thisalee String ID Change"] = {
79185,
},
["Release Cue Start"] = {
79186,
},
["Tiro Multiplo d'Ombra"] = {
79187,
},
["Quest Complete: The Spirits of Golakka Hot Springs"] = {
79188,
},
["Manto delle Ombre"] = {
79192,
},
["Evocazione: Fedele"] = {
79193,
79196,
79199,
79200,
79201,
},
["Chiamata della Fratellanza"] = {
79202,
},
["Affumicato"] = {
79203,
},
["Salta dalla Piattaforma"] = {
79205,
},
["Grazia dello Spiritista"] = {
79206,
412180,
441615,
441617,
441619,
441620,
},
["Radiation Bomb State"] = {
79212,
},
["Detonazione Acquatica"] = {
79222,
},
["Spruzzo Stordente"] = {
79223,
},
["Benedizione di Sira'kess"] = {
79226,
},
["Op: Gnomeregan Recap Credit"] = {
79227,
},
["Ruggito di Neptulon"] = {
79228,
},
["Submarine Ship Phase Group"] = {
79230,
},
["Phase Shift 16: The Verne"] = {
79231,
},
["Inno di Sira'kess"] = {
79232,
},
["Fiamma Grande"] = {
79235,
},
["Fiamma Piccola"] = {
79236,
},
["Boarding Sub Kill Credit"] = {
79237,
83107,
},
["Sub Cavern Kill Credit"] = {
79238,
83106,
},
["Sposta le Forze dell'Alleanza a Terra"] = {
79239,
},
["Forcecast Move Alliance Occupants to Land"] = {
79240,
},
["Sposta le Forze dell'Orda a Terra"] = {
79241,
},
["Forcecast Move Horde Occupants to Land"] = {
79242,
},
["Contraerea"] = {
79247,
87985,
94069,
146488,
147514,
148524,
276150,
276151,
276248,
451006,
451781,
},
["Ricerca Personaggio"] = {
79248,
},
["Sandbag Visual [DND]"] = {
79252,
},
["Stolen Explosives State"] = {
79253,
},
["Evocazione: Casa di Lou"] = {
79262,
},
["Evocazione: Glubtok"] = {
79263,
79762,
},
["Evocazione: Figura Ombrosa"] = {
79265,
79551,
79552,
167449,
234957,
},
["Impatto della Contraerea"] = {
79266,
},
["Evocazione: Veicolo Naga Congelato"] = {
79267,
},
["Ping Naga"] = {
79271,
},
["Frantumazione del Ghiaccio dei Naga"] = {
79272,
81037,
},
["Sparizione Attori di Venacava"] = {
79273,
},
["Forza Sparizione Attori di Venacava"] = {
79274,
},
["Quest Credit: Jangolode Event"] = {
79275,
},
["Crawfish Creole: Create Muddy Crawfish Cover"] = {
79276,
},
["Crawfish Creole: Create Muddy Crawfish"] = {
79277,
},
["Attivatore Generale 1: Figura"] = {
79278,
79279,
},
["Attivatore Generale 2: Figura"] = {
79281,
79283,
},
["Attivatore Generale 3: Figura"] = {
79284,
79285,
},
["Attivatore Generale 4: Figura"] = {
79287,
79288,
},
["Attivatore Generale 1: Glubtok"] = {
79290,
79291,
},
["Attivatore Generale 2: Glubtok"] = {
79292,
79293,
},
["Attivatore Generale 3: Glubtok"] = {
79294,
79295,
},
["Attivatore Generale 4: Glubtok"] = {
79297,
79298,
},
["Attivatore Generale 5: Glubtok"] = {
79299,
79300,
},
["Predominio"] = {
79318,
94211,
95900,
1252846,
1252848,
1252860,
1252861,
1260216,
1260217,
1273084,
1273085,
1273086,
1281780,
1281783,
},
["Schiaffo del Drago"] = {
79320,
79321,
},
["Libera la Mente"] = {
79323,
98932,
145111,
145112,
},
["Punto!"] = {
79324,
372312,
376311,
396323,
},
["Naga Freeze Visual"] = {
79325,
},
["Zeppelin di Garrosh a Fuoco"] = {
79331,
},
["Conch Launch"] = {
79337,
},
["Braci Esplosive"] = {
79339,
79347,
},
["Evocazione: Pozzo Gravitazionale"] = {
79340,
},
["Detect Quest Invis 2"] = {
79341,
},
["Applica Zona Invisibilità Missione 2"] = {
79343,
80671,
80697,
80699,
83738,
89276,
90827,
92286,
},
["Cosmetic - Mage Shattershield"] = {
79344,
},
["Strip See Quest Invis 01/Apply Quest Invis 02"] = {
79346,
},
["Naga Freeze Visual 01"] = {
79348,
},
["Naga Freeze Visual 02"] = {
79349,
},
["Naga Freeze Visual 03"] = {
79350,
},
["Presa di Forza"] = {
79351,
79354,
79357,
79358,
79359,
180727,
180729,
},
["Ombra della Vigliaccheria"] = {
79353,
79355,
80963,
},
["Melma Brulicante"] = {
79356,
},
["Summon Camera Bunny"] = {
79360,
82257,
83027,
84294,
84672,
85330,
86268,
86792,
87684,
91539,
93464,
93941,
93982,
94052,
94134,
94189,
94238,
94270,
94536,
94572,
97261,
},
["Fenice del Crepuscolo"] = {
79361,
},
["Muco di Pelleviscida"] = {
79362,
},
["AOE Summon Player Camera"] = {
79363,
},
["Reverse Cast Ride Camera Bunny"] = {
79364,
},
["Ride Camera"] = {
79365,
},
["Water Portal State"] = {
79366,
},
["Palla di Cannone Pronta"] = {
79367,
134062,
},
["Teletrasporto Evento Vashj'ir"] = {
79369,
},
["Flat Spin State"] = {
79371,
},
["Shoe Head"] = {
79372,
},
["Motori Zeppelin Goblin - Vite Piatta Attiva"] = {
79373,
},
["Net Summon Effect"] = {
79375,
},
["Uccisione Istantanea Rete"] = {
79378,
},
["Rockpool Rope Beam L"] = {
79380,
},
["Rethiel's Bloom"] = {
79382,
},
["Contusione del Mare"] = {
79384,
},
["Eruzione Tossica"] = {
79391,
175719,
175720,
175722,
175731,
175742,
395987,
395988,
1224114,
1296567,
},
["Brushfire Flashpoint Control"] = {
79392,
},
["Crescita Spazzafuoco"] = {
79393,
},
["Morso del Pesce"] = {
79395,
},
["Aura Bruciatura Spazzafuoco"] = {
79396,
},
["Nube di Limo"] = {
79398,
},
["Veleno Scagliasalmastra"] = {
79400,
},
["Brushfire Check Valid Location"] = {
79401,
},
["Tamburi degli Zannatorta"] = {
79402,
},
["Evocazione: Spazzafuoco"] = {
79405,
},
["Vincolo Perlaceo"] = {
79409,
79410,
},
["Acque Sporche"] = {
79411,
128027,
128028,
},
["Evocazione: Multibot"] = {
79412,
},
["Luccichio Segreto"] = {
79413,
},
["Tocco Fragile"] = {
79414,
},
["Aura del Multibot"] = {
79415,
},
["Aura Periodica del Multibot"] = {
79416,
},
["Morso Tossico"] = {
79417,
172377,
172378,
260307,
1216320,
},
["Lancio Paracadute"] = {
79418,
94154,
370219,
374817,
},
["Force Cast Evocazione: Multi-Bot"] = {
79419,
},
["Sparizione Pozza Tossica"] = {
79421,
},
["Toxic Pool Credit to Master"] = {
79422,
},
["Colpi del Mietitore"] = {
79423,
79425,
},
["Ripulisci Pozza Tossica"] = {
79424,
},
["Scatto Frenetico"] = {
79426,
311074,
311081,
311084,
390207,
390355,
390496,
390502,
390531,
390537,
390593,
391739,
},
["Dall'Abisso"] = {
79427,
230227,
},
["Portaparacadute"] = {
79428,
},
["Totem della Resistenza Elementale"] = {
79429,
},
["Totem della Lingua di Fuoco"] = {
79431,
},
["Sparizione Multibot GS-9x"] = {
79435,
},
["Risveglio Golem Mietitore"] = {
79436,
},
["Staccamembra"] = {
79442,
87471,
124835,
},
["Passo nella Sabbia"] = {
79443,
1243007,
},
["Impatto Corporeo"] = {
79448,
79449,
80180,
80184,
97198,
97199,
97252,
118650,
118651,
127342,
140199,
140202,
153395,
153686,
154175,
154785,
155747,
155962,
155984,
156892,
159646,
176738,
303687,
303689,
},
["Offerta Stufato delle Marche Occidentali"] = {
79450,
},
["Pancia Piena"] = {
79451,
215365,
377087,
437114,
},
["Canalizzazione dell'Ombra con Bolla"] = {
79452,
},
["Boccale Nanico"] = {
79453,
},
["Emote - Magmaw Lava Splash"] = {
79461,
},
["Elisir Fantasma"] = {
79468,
80477,
},
["Tonico della Scorza d'Acciaio"] = {
79469,
80719,
92729,
},
["Tonico della Mente Draconica"] = {
79470,
80720,
92730,
},
["Tonico dei Venti"] = {
79471,
80721,
92725,
},
["Tonico della Forza Titanica"] = {
79472,
80723,
92731,
},
["Explosive Bonding Compound: Rock Flayer Visual"] = {
79473,
},
["Elisir dei Naga"] = {
79474,
80480,
},
["Armatura Terrigena"] = {
79475,
358231,
},
["Potenza Vulcanica"] = {
79476,
},
["Elisir del Cobra"] = {
79477,
80484,
},
["Forza Oggetto Lama della Vegliante Naz'jar"] = {
79478,
},
["Assalto dell'Incisore"] = {
79479,
},
["Elisir della Terra Profonda"] = {
79480,
80488,
},
["Accuratezza Impossibile"] = {
79481,
},
["Camera Vehicle Ping Clone"] = {
79485,
},
["Ali di Akil'darah"] = {
79486,
79496,
83482,
},
["Scudo Impazzito"] = {
79487,
},
["Applica Zona Invisibilità Missione 0"] = {
79488,
},
["Individua Invisibilità Missione 0"] = {
79489,
},
["Morso Malato"] = {
79490,
265642,
369818,
440996,
1270791,
},
["Clone Bunny Transform"] = {
79491,
},
["Brushfire Summon Flashpoint"] = {
79492,
},
["Teleport to Clone Bunny"] = {
79493,
},
["Forza Bengala d'Emergenza"] = {
79494,
},
["Reverse Cast Teleport to Bunny"] = {
79495,
},
["Applica Zona Invisibilità Missione 3"] = {
79497,
80815,
83988,
89956,
90828,
92288,
},
["Controllo Akil'darah"] = {
79500,
},
["Summon Clone Bunny"] = {
79502,
},
["Emote Talk"] = {
79506,
},
["Vigore dei Kvaldir"] = {
79507,
},
["Raggio di Neptulon 00"] = {
79511,
},
["Torcia Tiki"] = {
79513,
96810,
96822,
},
["Phase Shift 19: Abyssal Breach"] = {
79514,
},
["Gamba Rotta"] = {
79517,
122786,
123500,
163685,
},
["Terrore Opprimente"] = {
79518,
83229,
308100,
308101,
308192,
},
["Raggio di Naz'jar 00"] = {
79519,
},
["Mirino di Kearnen"] = {
79520,
},
["Attacco di Neptulon Schianto d'Ombra"] = {
79521,
},
["Fuoco Cecchino Proc"] = {
79522,
},
["Fuoco Cecchino"] = {
79523,
},
["Corrupted Body (Self)"] = {
79527,
79898,
},
["Applica Zona Invisibilità Missione Magica"] = {
79531,
},
["Dispersion Visual"] = {
79532,
},
["Dispersion Bomb Visual"] = {
79533,
},
["Quest Credit: 26290"] = {
79534,
},
["Neptulon v Naz'jar Spell Effect"] = {
79535,
},
["Fune Strangolante"] = {
79537,
},
["Lancio Inverso Cavalca Naga"] = {
79538,
},
["Sovraccarico Psionico"] = {
79544,
},
["Ispezione"] = {
79545,
154390,
220521,
243391,
244342,
248712,
254961,
254964,
254965,
254969,
258116,
261760,
272150,
305145,
324122,
324123,
324515,
324604,
324762,
330057,
330059,
330774,
331913,
333717,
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
395870,
396032,
407514,
410145,
410189,
412632,
414269,
414276,
425209,
434291,
443244,
465561,
471327,
472790,
1213851,
1226498,
1226691,
1229291,
1229748,
1235090,
1235093,
1235095,
1240410,
1245378,
1245439,
1246358,
1264570,
1264617,
1280536,
1286960,
1293906,
},
["Attacco con Ancora!"] = {
79546,
},
["Catena dell'Ancora"] = {
79547,
186346,
346547,
},
["Evocazione: Ancora"] = {
79548,
},
["Apply Quest Invis Dungeon Set 2.0"] = {
79549,
},
["Detect Quest Invis Dungeon Set 2.0"] = {
79550,
},
["Stendardo della Fratellanza"] = {
79553,
},
["Schiaffo Ittico"] = {
79554,
115040,
131702,
},
["Sparizione Figura Ombrosa"] = {
79555,
},
["Lancio Ittico"] = {
79556,
216486,
225322,
368413,
},
["Cancel Shadow Figure Summon Aura"] = {
79557,
},
["Bioluminescenza"] = {
79558,
128094,
276896,
276913,
277449,
291111,
292133,
292200,
292426,
295260,
301968,
},
["Luce Scaglialucente"] = {
79559,
},
["Smania di Sangue"] = {
79561,
1247193,
},
["Palla di Fuoco Crepuscolare"] = {
79564,
100015,
105555,
105556,
294222,
},
["Disciplina"] = {
79568,
89568,
148462,
199704,
419835,
419839,
419852,
420561,
},
["Il Demolitore non è un granché"] = {
79569,
},
["Segnala al Demolitore Catturato"] = {
79570,
},
["Lancia"] = {
79572,
191903,
192021,
271882,
359233,
359257,
361324,
365281,
368951,
369351,
374859,
398860,
398887,
},
["Sbuffo Arrabbiato"] = {
79581,
},
["Barriera"] = {
79582,
170146,
170150,
170663,
170665,
231705,
254866,
257318,
286103,
286104,
286163,
300531,
300532,
313319,
372821,
373018,
376458,
417319,
424108,
1226439,
1229008,
1229016,
1249573,
1319315,
1319322,
},
["Chiamata del Serpente"] = {
79585,
},
["Vision of the Past (Ride Aura)"] = {
79587,
},
["Creazione Copertura del Ragnetto Brulicante"] = {
79588,
},
["Teletrasporto: Ingresso delle Miniere della Morte"] = {
79590,
},
["Creazione Ragnetto Brulicante"] = {
79591,
},
["Evocazione: Famiglio"] = {
79593,
79594,
79595,
79596,
79597,
79598,
79599,
79600,
79601,
79602,
79603,
107924,
117782,
143601,
153724,
156647,
159268,
159269,
159270,
159271,
159272,
159273,
159274,
159275,
159584,
178622,
189444,
196616,
216120,
259084,
259085,
259086,
259087,
272652,
274905,
274907,
275255,
294659,
294662,
298535,
298536,
312338,
312339,
314013,
339559,
450464,
464086,
1227416,
1230110,
},
["Evocazione: Sottomarino - Alleanza"] = {
79605,
},
["Bagno Venefico"] = {
79607,
126227,
1289620,
1289622,
1289623,
1300576,
1303316,
1303318,
1303319,
},
["Intro Sottomarina"] = {
79612,
},
["Generatore Energetico"] = {
79624,
79626,
79628,
79629,
233855,
470071,
470072,
470073,
470074,
470075,
},
["Veleno Sangue Mortale"] = {
79625,
80479,
},
["Scatto del Draconide"] = {
79630,
},
["Velocità Vigorosa"] = {
79632,
},
["Agilità dei Tol'vir"] = {
79633,
},
["Sangue di Golem"] = {
79634,
},
["Elisir del Maestro"] = {
79635,
80497,
},
["Nessuna Caduta Attutita"] = {
79636,
},
["Forza Potenziata"] = {
79638,
},
["Agilità Potenziata"] = {
79639,
},
["Intelletto Potenziato"] = {
79640,
},
["Evocazione: Sottomarino - Orda"] = {
79641,
},
["Teleport Alliance Camera Vehicle"] = {
79642,
82258,
},
["Mount Camera Bunny"] = {
79644,
},
["Summon Submarine Camera Bunny"] = {
79647,
},
["Cucciolo di Codafrusta: Evocazione: Cucciolo di Codafrusta"] = {
79648,
},
["Teletrasporto: Sub"] = {
79649,
},
["A Lashtail Hatchling: Hatchling Guardian Aura"] = {
79651,
},
["Force Player Summon Camera"] = {
79652,
},
["Creazione Mappa"] = {
79653,
},
["A Lashtail Hatchling: Periodic Aura"] = {
79656,
},
["Parla con lo Spirito Caduto"] = {
79657,
79658,
79699,
79700,
},
["A Lashtail Hatchling: Approach Murloc Meat"] = {
79659,
},
["A Lashtail Hatchling: Charge Murloc"] = {
79660,
},
["A Lashtail Hatchling: Eat Murloc Kill Credit"] = {
79661,
},
["A Lashtail Hatchling: Eat Murloc Visual Aura"] = {
79662,
},
["Evocazione: Gryan Mantoforte"] = {
79663,
},
["Evocazione: Horatio Laine"] = {
79664,
},
["Evocazione: Speranza Saldean"] = {
79665,
},
["Evocazione: Investigatore di Roccavento 01"] = {
79666,
},
["Evocazione: Investigatore di Roccavento 02"] = {
79667,
},
["Evocazione: Capitano Danuvin"] = {
79668,
},
["Evocazione: Esploratore Galiaan"] = {
79669,
},
["Evocazione: Ghignotruce"] = {
79670,
},
["Sparizione Attori ROB"] = {
79672,
},
["Bolle Sottomarine"] = {
79676,
},
["Update Phase Shift (Player)"] = {
79677,
255157,
},
["A Lashtail Hatchling: Troll Skull in Mouth Visual"] = {
79678,
},
["Evocazione: Tutti gli Attori"] = {
79679,
},
["Run Action Set"] = {
79680,
},
["A Lashtail Hatchling: Skull Bunny Calls Players"] = {
79681,
},
["Controllo del Famiglio"] = {
79682,
93321,
93322,
},
["A Lashtail Hatchling: Approach Skull Pile"] = {
79685,
},
["A Lashtail Hatchling: Troll Skull in Mouth Visual (Spawn)"] = {
79686,
},
["Rampino d'Elementio"] = {
79688,
},
["Tunnel Passivo"] = {
79690,
82786,
84862,
},
["Trigger Powder Keg Explosions"] = {
79695,
},
["A Lashtail Hatchling: Approach Buried Fetish (H)"] = {
79696,
},
["See Frostmane Hold Invis"] = {
79701,
},
["A Lashtail Hatchling: Fetish in Mouth Visual (H)"] = {
79702,
},
["Spawn Smoke (Defias Blackguard)"] = {
79705,
},
["A Lashtail Hatchling: Dig Visual"] = {
79706,
},
["Evocazione: Guardia Nera dei Defias"] = {
79708,
79712,
},
["Trasformazione di Vanessa"] = {
79709,
},
["Annientatore Arcano"] = {
79710,
},
["Pre-Submarine Intro"] = {
79713,
},
["A Lashtail Hatchling: Create Fetish (H)"] = {
79714,
},
["Proclamazione del Circolo della Terra"] = {
79715,
},
["Obiettivo Localizzato"] = {
79719,
208197,
},
["Salta dalla Gabbia"] = {
79720,
},
["Risoluzione Bravi Ragazzi"] = {
79723,
79795,
},
["Risolto"] = {
79724,
167469,
171967,
181555,
214139,
290020,
},
["Prigione dell'Ombra di Massima Sicurezza"] = {
79725,
},
["A Lashtail Hatchling: Approach Gan'zulah's Face"] = {
79734,
},
["Energia Convertita"] = {
79735,
},
["Earthguard Relieved Credit"] = {
79736,
},
["Generic Eject All Passengers - Always Allow"] = {
79737,
},
["Trasformazione in Umano di Ghignotruce"] = {
79745,
},
["Distruzione Tecnoragno"] = {
79751,
},
["Goblin Appeso a Qualcosa"] = {
79752,
},
["Vanessa VanCleef TriggerSelf"] = {
79755,
},
["Goblin che Trasporta una Cassa di Metallo"] = {
79756,
},
["Attivatore Gigante Inciampato"] = {
79757,
},
["Quest Credit: Defias Finale Event"] = {
79758,
},
["Evocazione: Helix"] = {
79763,
},
["Gigante Inciampato"] = {
79764,
},
["Bloodlord Mandokir: Mandokir's Pose"] = {
79769,
},
["Bloodlord Mandokir: Nimboya's Pose"] = {
79770,
},
["Evocazione: Sentinella Guardiaterra"] = {
79775,
},
["Cannone Pesante"] = {
79776,
79777,
458048,
458050,
458854,
},
["Attivatore Lancio Torcia"] = {
79779,
},
["Cosmetic - Cauldron Explosion"] = {
79780,
},
["Acceca Sentinella"] = {
79781,
},
["Globo della Corruzione"] = {
79782,
227903,
227906,
227920,
227921,
227926,
227930,
227938,
227939,
228382,
228592,
228593,
229119,
231180,
232497,
234637,
265677,
265783,
267234,
267239,
267334,
},
["Bloodlord Mandokir: Summon Mandokir Running (H)"] = {
79783,
},
["Cucciolo di Codafrusta: Evocazione: Cucciolo (Mandokir)"] = {
79784,
},
["Attivatore Generale: 1 Gryan"] = {
79785,
},
["Attivatore Generale: 1 Hope"] = {
79786,
},
["Attivatore Generale: 1 Ripsnarl"] = {
79787,
},
["Attivatore Generale: 1 Horatio"] = {
79788,
},
["Attivatore Generale: 10 Guardie Nere"] = {
79789,
},
["Attivatore Generale: 2 Gryan"] = {
79790,
},
["Attivatore Generale: 10 Heliz"] = {
79791,
},
["Attivatore Generale: 10 Ripsnarl"] = {
79792,
},
["Attivatore Generale 10: Glubtok"] = {
79793,
},
["Attivatore Generale: 10 Hope"] = {
79794,
},
["Soffocamento Monorokk"] = {
79796,
},
["Raggio del Rampino d'Elementio"] = {
79798,
},
["Balzo di Monorokk"] = {
79799,
},
["Piroetta Gigante Inciampato Stordito"] = {
79800,
},
["Ongolongo - Chain Visual"] = {
79806,
79807,
},
["Inizio Spazzafuoco"] = {
79813,
},
["Visione Mentale di Zul'gurub"] = {
79821,
},
["Evocazione: Fungo Instabile"] = {
79825,
},
["[DND] War Harness Visual 03"] = {
79827,
},
["Carica Ferina (Felino)"] = {
79830,
},
["[DND] War Harness Visual 02"] = {
79832,
},
["See Raptor: Summon Raptor"] = {
79834,
},
["Scudo Pregno di Veleno"] = {
79835,
},
["Catene Bastarde"] = {
79836,
85866,
},
["Lucido da Scarpe"] = {
79837,
192930,
},
["See Raptor: Summon Mandokir"] = {
79838,
},
["See Raptor: Forcecast Summon Mandokir"] = {
79839,
},
["Goblin che Porta una Sparachiodi"] = {
79841,
},
["Imposing Confrontation Credit"] = {
79843,
},
["Goblin che Usa una Sparachiodi"] = {
79844,
},
["See Raptor: Teleport In"] = {
79845,
},
["See Raptor: Forcecast Teleport Out"] = {
79861,
},
["Phase 20 to Normal"] = {
79867,
},
["Ongo'longo Spacca!"] = {
79875,
},
["Elettroconduttore"] = {
79888,
79889,
},
["Scudo Instabile"] = {
79900,
79910,
207188,
},
["Folgore Statica"] = {
79908,
79911,
79912,
84546,
84547,
84553,
84554,
84555,
84556,
87873,
93267,
107099,
135680,
135695,
135703,
136813,
151681,
151683,
151684,
161204,
161205,
204655,
204656,
204657,
255830,
255831,
263257,
284118,
300492,
366538,
},
["Trasporto Samoflago"] = {
79919,
},
["Salute Condivisa"] = {
79920,
114711,
115667,
115729,
117189,
117190,
144224,
144225,
161041,
161042,
167090,
167091,
167093,
167094,
172386,
172387,
172450,
172452,
173769,
173770,
173771,
173772,
185508,
185524,
185525,
185534,
185535,
186366,
212403,
212404,
228748,
228750,
229009,
229010,
235215,
235216,
235878,
235879,
236963,
236964,
245260,
245261,
248884,
248885,
282895,
282896,
309723,
335927,
365991,
365995,
365997,
370200,
370201,
420088,
467056,
467057,
470653,
470654,
},
["Cerca Ramovile"] = {
79929,
},
["Defeat Crushcog Credit"] = {
79931,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 06"] = {
79935,
},
["Colpisci Smoot"] = {
79936,
},
["Evocazione: Samoflago"] = {
79948,
},
["Be Raptor: Summon Raptor 1"] = {
79952,
},
["Be Raptor: Forcecast Teleport In (Master)"] = {
79953,
},
["Legame delle Anime"] = {
79957,
108415,
108446,
108447,
150297,
186144,
190614,
203409,
203436,
244051,
249929,
281541,
281542,
422994,
},
["Sigillo della Rettitudine"] = {
79962,
81454,
130433,
130434,
283682,
343110,
343111,
},
["Aura di Concentrazione"] = {
79963,
81455,
},
["Sigillo della Verità"] = {
79972,
165745,
},
["Controllo Mentale di Zul'gurub"] = {
79975,
},
["Evocazione: Elementale Guardiaterra"] = {
79983,
},
["Visuale di Guardiacolle"] = {
80005,
},
["Summon Earthguard Elementalist (Reporting)"] = {
80008,
},
["Pregno di Veleno"] = {
80011,
},
["Tiro della Chimera - Serpente"] = {
80013,
},
["Espelli Veleno"] = {
80014,
},
["Mordi Rete"] = {
80022,
},
["A Sangue Freddo"] = {
80028,
466860,
1215218,
1218318,
1229338,
},
["Taglio Fiammeggiante"] = {
80031,
163662,
163664,
163665,
163668,
163669,
163670,
173828,
173829,
173830,
384597,
397011,
407544,
407547,
},
["Rabbia Vendicativa"] = {
80035,
327155,
},
["Eruzione di Magma"] = {
80038,
80039,
80052,
150764,
150776,
150777,
150783,
150784,
162296,
162297,
162340,
375890,
383061,
389357,
389366,
389368,
389390,
389725,
392019,
395349,
426778,
426782,
445048,
},
["Sporco Brulicante"] = {
80040,
92788,
192297,
264867,
276684,
318836,
322788,
1220973,
1221160,
1247035,
},
["Fuocherello"] = {
80046,
193401,
},
["Lascia Teschio"] = {
80049,
},
["Protocollo Velenoso"] = {
80053,
80085,
},
["Scarica Crepuscolare"] = {
80058,
106415,
},
["Deepholm - Mornorokk Event - Chain"] = {
80069,
},
["Fuoco d'Artificio a Strisce Rosso (Nessun Incantesimo)"] = {
80072,
},
["Bone Cyclone Impact"] = {
80073,
},
["Rete di Filaferro"] = {
80074,
},
["Furto Cibo dei Raptor"] = {
80080,
},
["Be Raptor: Create Burning Twig"] = {
80083,
},
["Bomba di Veleno"] = {
80086,
80089,
80092,
124777,
124778,
124787,
192660,
255544,
255545,
255546,
266129,
266142,
266144,
340564,
340565,
340566,
419666,
1257178,
1257271,
1257272,
1257273,
},
["Lancio Dado 01"] = {
80087,
},
["Teletrasporto: Caverne di Roccianera"] = {
80088,
80090,
},
["Lancio Dado 02"] = {
80091,
},
["Pozzanghera di Veleno"] = {
80095,
80097,
96796,
107114,
295360,
},
["Cannone di Meccatork"] = {
80098,
},
["Urlo DND"] = {
80099,
80100,
80104,
80105,
80106,
},
["Bersaglio"] = {
80101,
80147,
80197,
105285,
149505,
149506,
149507,
149508,
149509,
336132,
1292917,
1292918,
},
["[DND] Ping Mekkatorque"] = {
80107,
},
["Rametto Ardente"] = {
80108,
},
["Esagerazione"] = {
80109,
91951,
},
["Missili di Meccatork"] = {
80110,
},
["Be Raptor: Create Gurubashi Skull"] = {
80111,
},
["Rockling Chain, Left Hand"] = {
80112,
},
["Rockling Chain, Right Hand"] = {
80113,
},
["Teschio dei Gurubashi"] = {
80114,
},
["Radiazione di Meccatork"] = {
80115,
80165,
80172,
},
["Rockling Chain, Main"] = {
80116,
},
["Be Raptor: Teleport In 1"] = {
80119,
},
["Be Raptor: Teleport In 2"] = {
80120,
},
["Be Raptor: Teleport In 3"] = {
80121,
},
["Be Raptor: Teleport In 4"] = {
80122,
},
["Be Raptor: Summon Raptor 2"] = {
80123,
},
["Be Raptor: Summon Raptor 3"] = {
80124,
},
["Be Raptor: Summon Raptor 4"] = {
80125,
},
["Goblin che Trasporta una Cassa dell'Orda"] = {
80126,
},
["Be Raptor: Teleport In (Master)"] = {
80131,
},
["Oscurità Incontenibile"] = {
80132,
},
["Presa Penetrante"] = {
80145,
80155,
},
["Raggio di Meccatork"] = {
80148,
},
["Bomba Chimica"] = {
80157,
80159,
463829,
463830,
},
["Perdita Equilibrio"] = {
80160,
152556,
},
["Nuvola Chimica"] = {
80161,
80162,
80163,
80164,
},
["Cosmetic - Zap!"] = {
80170,
},
["Cosmetic - Zap! Right Hand"] = {
80171,
},
["Incendio nel Vigneto"] = {
80175,
80187,
},
["Emote State Stun (half speed)"] = {
80181,
},
["Aggro Nearby Targets"] = {
80189,
80196,
},
["Be Raptor: Jindo Blast 2"] = {
80191,
},
["Be Raptor: Jindo Blast 3"] = {
80192,
},
["Be Raptor: Ride Vehicle Seat 2"] = {
80193,
},
["Be Raptor: Ride Vehicle Seat 3"] = {
80194,
},
["Manichetta"] = {
80198,
89716,
430811,
430816,
430820,
432079,
},
["Acqua Nebulizzata"] = {
80199,
80208,
96028,
96029,
140814,
189827,
189828,
},
["Raggio sul Bersaglio"] = {
80201,
},
["Spazzata Furiosa"] = {
80206,
80340,
100875,
122735,
164634,
},
["Sacchetto di Cibo dei Raptor"] = {
80210,
},
["Teletrasporto di Senzanome"] = {
80211,
128798,
301012,
301063,
},
["Ventolordo"] = {
80215,
},
["Autosilenziamento"] = {
80217,
},
["Missione Fase 2"] = {
80219,
},
["Meccatork-Danno!"] = {
80220,
},
["Pressione"] = {
80223,
100322,
172087,
363070,
367027,
367030,
367031,
367032,
},
["Phase 2 Intro Aura"] = {
80224,
},
["Periodic Trigger Phase Aura (2)"] = {
80225,
},
["Aura Guardiano del Palloncino di Sambino"] = {
80226,
},
["Trascinamento Fune Naga Morto"] = {
80227,
},
["Rapidità Demoniaca"] = {
80228,
80229,
},
["Corno degli Antichi"] = {
80230,
},
["Taxi - Thunder Bluff to Orgrimmar"] = {
80231,
},
["Trasmutazione: Diamante Spirito Tenebroso"] = {
80237,
},
["Calamità"] = {
80240,
335174,
361682,
361683,
361684,
361688,
361693,
361852,
361854,
365070,
365071,
372290,
372299,
412822,
412823,
412824,
412825,
412826,
412827,
},
["Tentacle Knockback (H)"] = {
80241,
},
["Evocazione: Ippogrifo di Piumaluna"] = {
80242,
},
["Trasmutazione: Veroro"] = {
80243,
},
["Trasmutazione: Lingotto di Pirio"] = {
80244,
},
["Trasmutazione: Rubino Infernale"] = {
80245,
},
["Trasmutazione: Zaffiro Oceanico"] = {
80246,
},
["Trasmutazione: Ambra Pregiata"] = {
80247,
},
["Trasmutazione: Occhio Demoniaco"] = {
80248,
},
["Player Cast Tentacle Summon HORDE"] = {
80249,
},
["Trasmutazione: Topazio Ardente"] = {
80250,
},
["Trasmutazione: Smeraldo Onirico"] = {
80251,
},
["Evocazione: Tentacolo ORDA"] = {
80253,
},
["Trovami il Tentacolo ORDA"] = {
80254,
},
["Teletrasporto: Rocciafonda"] = {
80256,
80262,
84513,
84515,
},
["Tentacolo contro Turgore"] = {
80257,
},
["Cavalca Tentacolo A ORDA"] = {
80258,
},
["Tentacolo contro Kurzel"] = {
80259,
},
["Cavalca Tentacolo B ORDA"] = {
80260,
},
["Schiaffo del Tentacolo ORDA"] = {
80261,
},
["Pozione della Ricerca di Tesori"] = {
80263,
80726,
},
["Pozione dell'Illusione"] = {
80265,
80269,
},
["Camuffamento Talrendis"] = {
80266,
},
["Respinta del Tentacolo ORDA"] = {
80267,
},
["Salta dal Ponte"] = {
80273,
},
["Cosmetic - Troll Talking"] = {
80274,
},
["The Universal Key: Create Opened Mosh'Ogg Bounty"] = {
80277,
},
["Salta dalla Sporgenza"] = {
80300,
},
["Salta su Karsh"] = {
80303,
},
["Salta sui Trivellatori"] = {
80305,
},
["Salta su Obsidius"] = {
80320,
},
["Cavalca Draco"] = {
80343,
103989,
108582,
149852,
149885,
210463,
},
["Dardo di Fuoco Vile"] = {
80344,
104318,
138747,
150688,
191434,
247423,
334591,
464893,
1296875,
},
["Spezza Catena"] = {
80351,
},
["Spiazzamento Temporale"] = {
80354,
99952,
99959,
167541,
167582,
178802,
178803,
220070,
220071,
288293,
383031,
435472,
435476,
},
["Bombing Run Protection Trigger"] = {
80364,
},
["Bombing Run Protection Effect"] = {
80366,
},
["Annulla Potere della Stirpe"] = {
80373,
},
["Ultrasafe Personnel Launcher State"] = {
80381,
},
["Stufato del Poveruomo"] = {
80384,
},
["Rompi Fasci di Cristalli di Giada"] = {
80389,
},
["Ispeziona Cannoniere Ucciso"] = {
80393,
},
["Illusione"] = {
80396,
94632,
131784,
133119,
150036,
150054,
150077,
},
["Trasformazione Perforatore Evocato"] = {
80407,
},
["Creazione Composto Cicatrizzante Esplosivo"] = {
80410,
},
["Evocazione: Guardiano del Vespro del Crepuscolo"] = {
80412,
},
["Applicazione Composto"] = {
80413,
},
["Trasformazione Tock Mollapazza"] = {
80414,
},
["Apply and Flash Dry: Explosive Bonding Compound Visual"] = {
80417,
},
["Force Cast Ghoul Threat"] = {
80434,
},
["Ispeziona Frammento di Guscio"] = {
80436,
},
["Take Him to the Earthcaller: Quest Accept"] = {
80439,
},
["Take Him to the Earthcaller: Resummon Flint Oremantle"] = {
80441,
},
["Flint Mantodoro"] = {
80442,
},
["Ispeziona il Capitano Spezzateste"] = {
80446,
},
["Rilevamento"] = {
80451,
261856,
371888,
456829,
456848,
456852,
464597,
},
["Detonazione di Ghiaia"] = {
80453,
},
["Composizione di Cristalli di Giada"] = {
80462,
},
["On /Wave Emote to Stolen Ram"] = {
80464,
},
["Uccisione Istantanea"] = {
80468,
99316,
101333,
102133,
118443,
190345,
195625,
213303,
233218,
419503,
420645,
456976,
474307,
1228328,
1290726,
},
["Rituale di Shadra"] = {
80469,
},
["White Braid Channel"] = {
80470,
83481,
},
["Pozione della Forza"] = {
80471,
},
["Tonico della Salute"] = {
80473,
},
["Shadra Chopped - Goo Visual Green"] = {
80474,
},
["Marchio degli Zampaumida"] = {
80475,
},
["Esplosione (Tempo Lancio)"] = {
80476,
},
["Pozione dell'Armatura Terrigena"] = {
80478,
},
["Pozione della Potenza Vulcanica"] = {
80481,
},
["Pozione della Concentrazione"] = {
80482,
},
["Canalizzazione Recupero Nebbia Bianca"] = {
80485,
},
["Canalizzazione Espulsione Nebbia Bianca"] = {
80489,
},
["Pozione Vigorosa del Rinvigorimento"] = {
80490,
},
["Elisir dell'Accuratezza Impossibile"] = {
80491,
},
["Elisir Prismatico"] = {
80492,
134873,
},
["Elisir della Velocità Vigorosa"] = {
80493,
},
["Pozione Mitica di Mana"] = {
80494,
},
["Pozione dei Tol'vir"] = {
80495,
},
["Pozione del Sangue di Golem"] = {
80496,
},
["Pozione Mitica di Cura"] = {
80498,
},
["Rospo Selvaggio!"] = {
80499,
},
["Pietra Alchemica Possente"] = {
80508,
},
["Lancio Sudicio"] = {
80512,
83012,
104717,
},
["Frenesia Imperitura"] = {
80514,
80515,
88616,
},
["Tentacle vs Samir (H)"] = {
80516,
},
["Tentacle vs Adarra (H)"] = {
80517,
},
["Tentacle vs Mack (H)"] = {
80518,
},
["Ride Tentacle D (H)"] = {
80519,
},
["Ride Tentacle E (H)"] = {
80520,
},
["Ride Tentacle F (H)"] = {
80521,
},
["Guida in Stato di Ebbrezza"] = {
80523,
},
["Evocazione: Composizione di Cristalli di Giada"] = {
80524,
},
["Aura Squalo Martello Oceanico"] = {
80526,
},
["Be Raptor: Alert Troll"] = {
80528,
},
["Be Raptor: Aggro Troll"] = {
80529,
},
["Be Raptor: Threat Aura"] = {
80530,
},
["Conto alla Rovescia dell'Esplosione Gnomesca"] = {
80531,
},
["Perforazione Armatura"] = {
80532,
424414,
},
["Be Raptor: Player Invisibility"] = {
80533,
},
["Verme Esca"] = {
80534,
1250067,
1250232,
},
["Cosmetic - FlyWalkbackwards"] = {
80545,
},
["Detonazione di Bile"] = {
80546,
},
["Designer Notes"] = {
80554,
80556,
80558,
},
["Filo delle Fiamme"] = {
80561,
},
["Evocazione: Contaminazione Vivente"] = {
80562,
},
["Frattura della Terra"] = {
80563,
83714,
83736,
84175,
153600,
153632,
153636,
153637,
},
["Taxi - Hammerfall to Revantusk"] = {
80568,
},
["Imitazione"] = {
80569,
80570,
420814,
446885,
},
["Mind Fog Mirror Visual"] = {
80581,
80582,
80583,
},
["Polvere Base di Kor"] = {
80584,
},
["Raffica della Lama Rocciosa"] = {
80586,
80590,
},
["Urto e Frantumazione"] = {
80597,
213208,
},
["Evocazione: Sfidante Gurubashi"] = {
80598,
82594,
},
["Rotolo e Rimbalzo - Oh Sono un Barile"] = {
80599,
},
["Urto di Fiamma"] = {
80600,
81064,
99530,
404203,
404208,
404223,
425045,
},
["Gurubashi Challenge: Set Spell Template"] = {
80603,
},
["Fendente Malvagio"] = {
80606,
394263,
394264,
394265,
432120,
432220,
},
["Passo delle Fiamme"] = {
80607,
},
["Evocazione: Ciottolo"] = {
80608,
80665,
92939,
},
["Propulsione Acquatica"] = {
80610,
},
["Visuale Fantasma Blu"] = {
80611,
},
["Urto Devastante"] = {
80613,
126232,
131046,
139378,
166032,
182866,
182868,
194500,
218305,
224440,
224513,
225249,
228388,
232202,
232203,
254877,
313967,
329909,
343072,
372701,
395402,
395404,
395407,
417945,
1230619,
1230621,
1230634,
1231887,
1231890,
1231893,
},
["Bandiera della Sfida dei Gurubashi"] = {
80614,
},
["Sfiletta Persico Reale"] = {
80615,
},
["Acido Muriatico"] = {
80616,
},
["Spazzata Colossale"] = {
80618,
236387,
},
["Espulsione Nebbia Bianca"] = {
80619,
},
["Recupero Nebbia Bianca"] = {
80620,
},
["Potere Rubato"] = {
80627,
211529,
211530,
211583,
211592,
214936,
241010,
273680,
363609,
363611,
387602,
387603,
387604,
387605,
448305,
},
["Grifone di Accelerazione di Brazie"] = {
80628,
},
["Accelerazione Cavalcatura Volante"] = {
80629,
},
["Schiaffo del Tentacolo 01 ORDA"] = {
80630,
},
["Cuore Freddo"] = {
80631,
235599,
248397,
248406,
281208,
281209,
281210,
358109,
},
["Utilizzo Veicolo Avanguardia"] = {
80632,
},
["Uccisione Mor'norokk"] = {
80633,
},
["Finzione"] = {
80636,
},
["Tocco Rovente"] = {
80638,
259829,
269644,
304820,
402824,
404694,
404703,
},
["Nelle Fucine"] = {
80640,
},
["Faretra di Keeshan"] = {
80642,
},
["Stalattite"] = {
80643,
80647,
80650,
80654,
80656,
81027,
81028,
81035,
133360,
133385,
133387,
133388,
133572,
133638,
238027,
238302,
451892,
1233017,
1233018,
1233019,
1233020,
1233021,
1233022,
},
["Sangue di Pietra"] = {
80655,
280475,
1240171,
1240227,
1332071,
},
["Sharpbeak Taxi - Camp to Jintha'Alor"] = {
80657,
},
["Evocazione: Stendardo"] = {
80658,
},
["Acido di Diaspro"] = {
80659,
80660,
},
["Stonefather's Boon: Stonefather's Banner Visual"] = {
80664,
},
["Aura Guardiana di Ciottolo"] = {
80666,
92613,
},
["Aura Evocazione: Ciottolo"] = {
80667,
},
["Dono del Padre Roccia"] = {
80668,
},
["Stonefather's Boon: Banner Hits Ground"] = {
80669,
},
["Stonefather's Boon: Stonefather's Banner - Cover"] = {
80670,
},
["Rivela: Zona Invisibilità Missione 2"] = {
80672,
80696,
83739,
89277,
91068,
92287,
},
["Battlemaiden Backup Quest Credit"] = {
80674,
},
["Reagente della Frana"] = {
80675,
},
["Submerge Bunny Phase - Horde"] = {
80677,
},
["Evocazione: Bramarocce di Diaspro"] = {
80678,
},
["Submerge Bunny Entrance - Master"] = {
80679,
},
["Pebble Crystal Event Credit"] = {
80680,
},
["Forcecast Summon Jaspertip Crystal-gorger"] = {
80686,
},
["Evento Invia Generazione Naga ORDA"] = {
80687,
},
["Script Evento Naga"] = {
80688,
},
["Beccotonante"] = {
80690,
84071,
218230,
},
["Ping Passengers"] = {
80691,
},
["Evocazione: Trasporto Riva"] = {
80700,
},
["Sangue Ovunque"] = {
80701,
},
["Controlla Ettin"] = {
80702,
80704,
},
["Deepholm - Interrogation Event - Chain"] = {
80706,
},
["Sparizione Ettin"] = {
80707,
},
["Evocazione: Servi del Vento"] = {
80708,
80709,
80710,
80711,
80712,
},
["Forcecast Wind Servants"] = {
80713,
80714,
},
["Shore Transport - Forcecast"] = {
80717,
},
["Fardello della Corona"] = {
80718,
80722,
},
["Pozione di Rocciafonda"] = {
80725,
},
["Sentenza d'Esecuzione"] = {
80727,
80728,
80729,
80736,
80738,
85176,
127314,
127324,
163250,
280483,
280484,
280486,
280492,
343527,
356759,
356766,
386579,
386581,
386593,
386594,
386595,
386596,
386597,
386598,
387113,
387200,
387212,
404745,
406919,
1234189,
1248983,
1248985,
1248994,
1249008,
1249024,
1249066,
1249067,
1249122,
1249123,
1249127,
1250839,
1260251,
1276368,
1276386,
1280159,
1283763,
},
["Illustre Gran Maestro Alchimista"] = {
80732,
},
["Remo in Mano"] = {
80733,
81534,
},
["Evocazione: Trasporto Nave"] = {
80737,
},
["Solleva Macigno Enorme"] = {
80739,
},
["Ship Transport - Forcecast"] = {
80742,
},
["Bomba della Pancia di Orgus"] = {
80746,
},
["Decollo della Razzovia"] = {
80749,
97256,
},
["Evocazione: Trasporto della Razzovia"] = {
80751,
80793,
80822,
80840,
80865,
80866,
80867,
80896,
80897,
80898,
80899,
80900,
80901,
80902,
80903,
80904,
80905,
80906,
80907,
80908,
},
["Departure Aura, Org Exchange"] = {
80752,
},
["Brucia Shadra"] = {
80753,
},
["Disfatta di Bartholomew"] = {
80754,
},
["Taglia Shadra"] = {
80755,
},
["Colpo Mortale Serrabullona"] = {
80756,
},
["Disarciona Bersaglio"] = {
80757,
85894,
},
["Torta Fangosa delle Marche Occidentali"] = {
80760,
},
["Spirito di Forgiarabbia"] = {
80762,
},
["Spirito di Cormartello"] = {
80763,
},
["Spirito di Pugnofuso"] = {
80764,
},
["Spirito di Thaurissan"] = {
80766,
},
["Spirito di Stellaferrea"] = {
80767,
},
["Spirito di Forgiafuria"] = {
80768,
},
["Spirito di Forgiascura"] = {
80769,
},
["Spirito di Occhioardente"] = {
80770,
},
["Departure Aura, South End"] = {
80774,
},
["Departure Aura, Gallywix Exchange"] = {
80775,
},
["Departure Aura, North Exchange"] = {
80777,
},
["Departure Aura, North End"] = {
80779,
},
["Sfama Beccolesto Addestrato"] = {
80782,
},
["[DND] Summon Technician"] = {
80783,
80823,
},
["Shatter Them!: Summon Deadly Crystalgazer"] = {
80784,
},
["Evocazione: il Negoziatore"] = {
80786,
},
["Scorta Negoziatore"] = {
80788,
},
["Ali di Hir'eek"] = {
80789,
},
["Force Player to Summon Negotiator"] = {
80790,
},
["Backdoor Dealings: Ride Bat"] = {
80791,
},
["Backdoor Dealings: Reverse Cast Ride Bat"] = {
80792,
},
["Velocità Ridotta"] = {
80795,
},
["Forcecast Speed Boost"] = {
80796,
},
["Generica Invisibilità Missione 5"] = {
80797,
},
["Fenditura Lavica"] = {
80798,
80803,
},
["Forcecast Slow Speed"] = {
80799,
},
["Pozza di Lava"] = {
80801,
90391,
90406,
90754,
93519,
93547,
93682,
93721,
94340,
98378,
98712,
123967,
145621,
145622,
153523,
229402,
370034,
370036,
370042,
370049,
393562,
393563,
396748,
401368,
401374,
404848,
412199,
447917,
449337,
454810,
458662,
464198,
},
["Backdoor Dealings: Wings of Hir'eek Cosmetic 1"] = {
80802,
},
["Utilizzo Veicolo della Razzovia"] = {
80804,
},
["Backdoor Dealings: Wings of Hir'eek Cosmetic 2"] = {
80805,
},
["Cosmetic - Alpha State 0%"] = {
80808,
168396,
228258,
272648,
305449,
},
["Force Cue: Medicine Man"] = {
80809,
},
["Cue Comment: Medicine Man"] = {
80810,
},
["Backdoor Dealings: Summon Zanzil"] = {
80811,
},
["Backdoor Dealings: Summon Jin'do"] = {
80812,
},
["Backdoor Dealings: Forcecast Summon Trolls"] = {
80813,
},
["Backdoor Dealings: Force Summon Wings of Hir'eek and Credit"] = {
80814,
},
["Applica Zona Invisibilità Missione 4"] = {
80816,
84183,
90117,
90829,
92290,
},
["Rivela: Zona Invisibilità Missione 3"] = {
80817,
83989,
89957,
91069,
92289,
},
["Rivela: Zona Invisibilità Missione 4"] = {
80818,
84184,
90115,
91070,
92291,
},
["Passo Boschivo"] = {
80820,
},
["Tronco della Foresta"] = {
80821,
},
["Cue Comment: Long Life"] = {
80825,
},
["Cue Comment: Warchief"] = {
80826,
},
["Force Cue: Long Life"] = {
80827,
},
["Force Cue: Warchief"] = {
80828,
},
["Through the Troll Hole: Portal to ZG"] = {
80830,
},
["Cue: Spawn Warchief"] = {
80832,
},
["Force Cue: Spawn Warchief"] = {
80833,
},
["Apprendista Archeologo"] = {
80836,
},
["High Priestess Jeklik: Jeklik Dead Visual"] = {
80837,
},
["High Priestess Jeklik: Jeklik Healing Visual"] = {
80838,
},
["Aura del Segreto di Zanzil"] = {
80839,
},
["High Priestess Jeklik: AOE Credit"] = {
80841,
},
["Evocazione: Mor'ghor"] = {
80842,
},
["Raggio Lunare"] = {
80843,
82109,
145312,
204066,
204069,
236171,
240529,
240532,
414613,
1270292,
},
["High Priestess Jeklik: Troll Explosion"] = {
80844,
},
["High Priestess Jeklik: Bone"] = {
80845,
},
["High Priestess Jeklik: Meat"] = {
80846,
},
["High Priestess Jeklik: Bloody Meat"] = {
80847,
},
["Levitazione Iperaccelerata"] = {
80848,
},
["Aura di Esplosione del Razzo"] = {
80851,
},
["Generic Quest Invisibility 10"] = {
80852,
},
["High Priestess Jeklik: Zanzil Teleport 05"] = {
80853,
},
["High Priestess Jeklik: Teleport Jeklik"] = {
80854,
},
["Ammo Cart Rockets"] = {
80855,
},
["Elisir di Zanzil"] = {
80856,
80924,
81073,
83864,
83867,
},
["Bagliore (Cosmetico) Arancione"] = {
80857,
},
["Evocazione: Sgherro di Mor'ghor 1"] = {
80858,
},
["Evocazione: Sgherro di Mor'ghor 2"] = {
80859,
},
["Force Player to Summon Warchief"] = {
80862,
},
["Cooldown: Creature Special 2 (25s)"] = {
80864,
136938,
},
["Esca dell'Occhio di Cervo"] = {
80868,
},
["Raggio Levitante Iperaccelerato"] = {
80869,
},
["Dono di Thaurissan"] = {
80871,
},
["Dono di Occhioardente"] = {
80872,
},
["Dono di Forgiascura"] = {
80873,
},
["Dono di Forgiafuria"] = {
80874,
},
["Dono di Stellaferrea"] = {
80875,
},
["Dono di Pugnofuso"] = {
80876,
},
["Dono di Cormartello"] = {
80877,
},
["Dono di Forgiarabbia"] = {
80878,
},
["High Priestess Jeklik: Zanzil Threat"] = {
80880,
},
["High Priestess Jeklik: Zanzil Teleport 04"] = {
80882,
},
["High Priestess Jeklik: Zanzil Teleport 03"] = {
80883,
},
["High Priestess Jeklik: Zanzil Teleport 02"] = {
80884,
},
["High Priestess Jeklik: Zanzil Teleport 01"] = {
80885,
},
["Liberazione Danforth"] = {
80887,
},
["High Priestess Jeklik: Force Face Jeklik"] = {
80888,
},
["Evocazione: Messner"] = {
80893,
},
["Frammenti di Cristallo"] = {
80895,
80912,
80913,
92116,
92117,
92122,
159030,
159031,
160284,
160285,
178515,
178516,
194209,
216981,
216987,
216990,
220603,
220604,
220605,
220607,
220609,
220611,
1259409,
1259413,
},
["Cue Mor'Ghor Negotiations"] = {
80909,
},
["Force Cue: Mor'ghor Start"] = {
80910,
},
["Plunging Into Zul'gurub: Portal to Venoxis"] = {
80914,
},
["Bava di Lumaca"] = {
80917,
},
["Frammento di Cristallo"] = {
80919,
81015,
92150,
92165,
92176,
203191,
203212,
1246085,
1246093,
1246095,
1246096,
1246097,
1246098,
},
["High Priest Venoxis: Force Face Venoxis"] = {
80923,
},
["Aura della Squadra di Crestarossa"] = {
80925,
},
["Trogg Shield State"] = {
80928,
},
["Marchia Padrone come Non Evocato"] = {
80929,
290238,
},
["Gran Sacerdote Venoxis: Visuale Venoxis Morto"] = {
80931,
},
["Gran Sacerdote Venoxis: Visuale Venoxis Curato"] = {
80932,
},
["Gran Sacerdote Venoxis: Teletrasporto di Zanzil 01"] = {
80934,
},
["Gran Sacerdote Venoxis: Teletrasporto di Zanzil 02"] = {
80935,
},
["Gran Sacerdote Venoxis: Teletrasporto di Zanzil 03"] = {
80936,
},
["Gran Sacerdote Venoxis: Teletrasporto di Zanzil 04"] = {
80937,
},
["Gran Sacerdote Venoxis: Teletrasporto di Zanzil 05"] = {
80938,
},
["Gran Sacerdote Venoxis: Teletrasporto di Venoxis"] = {
80939,
},
["Evocazione: Jorgensen"] = {
80940,
81447,
81552,
},
["Evocazione: Krakauer"] = {
80941,
},
["Evocazione: Danforth"] = {
80943,
},
["Scagliafungo"] = {
80944,
},
["Pipistrello Pietrificato"] = {
80945,
80952,
},
["Evocazione: Ippogrifo di Piumaluna - Ritorno"] = {
80946,
},
["Sfilettatore di Razgar"] = {
80948,
},
["Aerostato di Serrabullona"] = {
80949,
},
["Rimozione Aura del Negoziatore"] = {
80950,
},
["Scatto Tonante"] = {
80953,
80954,
80957,
},
["Gran Sacerdote Venoxis: Teletrasporto Fuori"] = {
80955,
},
["Gran Sacerdote Venoxis - Evocazione: Veicolo di Soccorso"] = {
80956,
},
["Gigante Pietrificato"] = {
80958,
},
["High Priest Venoxis: Forcecast Summon Rescue Vehicle"] = {
80960,
},
["Gran Sacerdote Venoxis - Evocazione: Malefica"] = {
80961,
},
["Uccidi Scorpena Dorata"] = {
80962,
},
["Maledizione dei Legashi"] = {
80966,
},
["Feticcio di Chabal"] = {
80985,
},
["Sbarramento delle Fiamme"] = {
80986,
80993,
80996,
},
["Applicazione Primo Soccorso"] = {
80987,
},
["Richiamo del Drago Fatato"] = {
80989,
},
["Evocazione: Sabotatore"] = {
80994,
386119,
386125,
386126,
386320,
386747,
386748,
394943,
},
["Richiamo del Gigante di Montagna"] = {
80995,
},
["Riunione"] = {
81000,
248205,
},
["Rabbia di Jin'do"] = {
81002,
},
["Applica Zona Invisibilità Missione 5"] = {
81003,
84240,
90119,
92292,
},
["Rivela: Zona Invisibilità Missione 5"] = {
81004,
84241,
86749,
90116,
92293,
},
["Hadouken"] = {
81005,
},
["Ombrofiamma"] = {
81007,
},
["Applica Zona Invisibilità Missione 6"] = {
81009,
84449,
},
["Rivela: Zona Invisibilità Missione 6"] = {
81010,
84450,
},
["Presa di Jin'do"] = {
81011,
},
["Gran Sacerdote Venoxis: Teletrasporto di Jin'do"] = {
81012,
},
["Calcio del Drago Fiammeggiante"] = {
81014,
},
["Applica Zona Invisibilità Missione 7"] = {
81018,
84684,
},
["Rivela: Zona Invisibilità Missione 7"] = {
81019,
84685,
},
["Gigante Pietrificato 2"] = {
81025,
},
["Spruzzo Marino"] = {
81026,
},
["Scintilla d'Ombrofiamma"] = {
81031,
},
["Individua Invisibilità Missione 10"] = {
81032,
83936,
84891,
85088,
85355,
85484,
85805,
85808,
86835,
87006,
87176,
87424,
87468,
87690,
87820,
88144,
88475,
88582,
89536,
89699,
90836,
96876,
96878,
98538,
102368,
149130,
149131,
151349,
348618,
},
["Esplosione Tossica"] = {
81039,
96489,
126330,
},
["Stato Trasporto Sacco"] = {
81041,
},
["Taglio di Rasoio"] = {
81043,
135892,
},
["Pinzata Rapida"] = {
81045,
81046,
},
["Combustione Bollente"] = {
81049,
},
["Assalto Rovente"] = {
81050,
164364,
192087,
268429,
470635,
},
["Assalto Laser"] = {
81063,
81065,
81066,
81067,
144456,
},
["Rituale di Tarak"] = {
81071,
},
["Detonazione Echeggiante"] = {
81072,
344740,
1309148,
1309150,
1309151,
},
["Lascia Elisir di Zanzil"] = {
81078,
},
["Applica Zona Invisibilità Missione 8"] = {
81079,
84705,
},
["Rivela: Zona Invisibilità Missione 8"] = {
81080,
84706,
},
["Catene della Crudeltà"] = {
81081,
81085,
},
["Trogg Mushroom Shield, Red (Arm)"] = {
81083,
},
["Trogg Mushroom Shield, White (Arm)"] = {
81084,
},
["Trogg Mushroom Shield, White (Back)"] = {
81086,
},
["Nebbia Rossa"] = {
81095,
81096,
84510,
214638,
302455,
1265789,
},
["Presa dei Titani: Furia Ossessionata"] = {
81099,
},
["Vello di Ferro"] = {
81122,
192081,
201629,
231070,
292601,
389157,
426512,
},
["Camera Transform - Vashj'ir Submarine"] = {
81124,
},
["Teletrasporto Visuale Veicolo"] = {
81129,
},
["Squarcio Terrestre"] = {
81133,
},
["Flagello Cremisi"] = {
81136,
81141,
},
["Battlefront Triage: Loot FX"] = {
81154,
},
["Trasmissione della Squadra Baker"] = {
81155,
},
["Chains A Lightning"] = {
81158,
},
["Chains A Steel"] = {
81159,
},
["Summon HORDE Submarine Camera Bunny"] = {
81160,
},
["Maestro Trasmissione della Compagnia Baker"] = {
81161,
},
["Ordini Fiammeggianti"] = {
81171,
81186,
81188,
87578,
87579,
87582,
176753,
},
["Flame's Orders Stalker Visual"] = {
81172,
},
["Chains B Steel"] = {
81174,
},
["Chains B Lightning"] = {
81175,
},
["Chains C Steel"] = {
81176,
},
["Chains C Lightning"] = {
81177,
},
["Nebbia della Memoria"] = {
81178,
},
["Peso Piuma"] = {
81179,
1262242,
1262260,
1262634,
},
["Evocazione: Zaela"] = {
81180,
},
["Evocazione: Gorthul"] = {
81182,
},
["Trono di Nefarius"] = {
81183,
},
["Braciere Nanico"] = {
81184,
},
["Teletrasporto: Trono delle Maree"] = {
81185,
81187,
426132,
426464,
},
["Cue Zaela to Approach"] = {
81189,
},
["Force Cue: Zaela Approach"] = {
81190,
},
["Angoscia Inarrestabile"] = {
81193,
122832,
},
["Distruzione Fiammeggiante"] = {
81194,
81527,
81528,
82131,
82132,
82133,
82722,
218642,
218650,
218654,
248763,
248765,
248766,
},
["Cue Zaela Quest Completion Comment"] = {
81197,
},
["Giustizia Elettrica"] = {
81198,
81272,
88427,
126350,
189509,
206642,
206647,
267013,
267278,
267521,
267526,
291132,
},
["Illustre Gran Maestro Conciatore"] = {
81200,
},
["Applica Zona Invisibilità Missione 9"] = {
81201,
84710,
},
["Rivela: Zona Invisibilità Missione 9"] = {
81202,
84711,
},
["Sono un finto Maestro di Volo"] = {
81204,
281877,
291836,
},
["Marchio dei Raspalegno"] = {
81211,
},
["Controllo Millhouse"] = {
81213,
},
["Draghetto Cieco"] = {
81214,
},
["Crescita Elementale"] = {
81215,
},
["Offuscamento"] = {
81216,
177566,
195450,
198589,
202818,
202819,
212800,
292222,
},
["Pozione in Mano"] = {
81217,
},
["Miscela Speciale di Tigule"] = {
81220,
},
["Applica Mistura"] = {
81221,
},
["Lorvarius' Whirly-wind, Clean"] = {
81222,
},
["Lorvarius' Whirly-wind, Red"] = {
81223,
},
["Tossina di Silitide"] = {
81224,
},
["Lorvarius' Whirly-wind, Summoned Clean"] = {
81225,
},
["Aura Guardiana dei Venti Turbinosi"] = {
81226,
},
["Rigenerazione delle Rune"] = {
81229,
193486,
197892,
},
["Porta Rotta"] = {
81232,
},
["Absorb Fire Reverse Cast"] = {
81233,
},
["Banda di Keeshan"] = {
81234,
},
["Ring Wyrm Knockback"] = {
81235,
},
["Ring Wyrm Charge"] = {
81237,
},
["Cosmetic - State Dead"] = {
81238,
},
["Applica Zona Invisibilità Missione 10"] = {
81240,
81242,
84938,
96314,
},
["Rivela: Zona Invisibilità Missione 10"] = {
81241,
81255,
84937,
},
["Evocazione: Barca di Keeshan"] = {
81243,
},
["Orco che Trasporta Tronchi"] = {
81245,
},
["Cosmetic - Desecration"] = {
81247,
},
["Cosmetic - Desecration (scale x0.5)"] = {
81250,
},
["Riverboat Trigger 01"] = {
81257,
},
["Riverboat Trigger 02"] = {
81258,
},
["Motore della Barca di Messner"] = {
81260,
},
["Efflorescenza"] = {
81262,
81269,
145205,
220184,
228952,
429570,
429573,
429575,
1232285,
},
["Riverboat Trigger 03"] = {
81263,
},
["Riverboat Trigger 04"] = {
81264,
},
["Riverboat Quest Credit"] = {
81265,
},
["Applica Zona Invisibilità Missione 11"] = {
81266,
85038,
},
["Rivela: Zona Invisibilità Missione 11"] = {
81267,
85039,
},
["Update Player Aura"] = {
81270,
},
["Pozione al Fianco"] = {
81271,
},
["Diavolo di Sabbia"] = {
81276,
270018,
},
["Scarica di Sangue"] = {
81280,
139146,
269795,
269907,
269908,
269911,
269916,
269924,
272941,
272942,
278637,
278641,
462267,
463897,
464604,
464605,
464610,
464612,
464615,
464616,
1248711,
1248714,
},
["Crescita Fungina"] = {
81281,
154560,
154561,
164717,
174532,
174533,
174534,
178951,
287402,
414091,
452699,
452702,
1242750,
1242753,
1242758,
1280213,
1295745,
1299484,
1299485,
1299486,
},
["Carne"] = {
81284,
331411,
},
["Chiama Lunascura"] = {
81293,
},
["Martellamento"] = {
81295,
81296,
123974,
170615,
170618,
179367,
179368,
183101,
183211,
209229,
210205,
210206,
329839,
329844,
329853,
1275843,
1309608,
},
["Sciame di Ragni"] = {
81302,
440387,
},
["Evoluzione Fungina"] = {
81304,
159666,
159692,
159702,
159715,
},
["Raffica di Rocce"] = {
81305,
81306,
},
["Evocazione: Orrore Fungino"] = {
81307,
},
["Forcecast Summon Fungal Horror"] = {
81308,
},
["Getting In With the Bloodsail: Set Bloodsail Faction Friendly"] = {
81310,
},
["A me Sembra un Pirata Tauren: Sacrificio di Bossy"] = {
81311,
},
["A me Sembra un Pirata Tauren: Morte di Bossy"] = {
81313,
},
["A me Sembra un Pirata Tauren: Crea Cappello"] = {
81315,
},
["Esplosione del Tombofungo"] = {
81318,
},
["Esplosione del Bombafungo"] = {
81319,
},
["Lancio Bombafungo"] = {
81320,
},
["A me Sembra un Pirata Tauren: Guida Veicolo Sedile 1"] = {
81321,
},
["A me Sembra un Pirata Tauren: Guida Veicolo Sedile 2"] = {
81322,
},
["A me Sembra un Pirata Tauren: Cambio al 1"] = {
81323,
},
["A me Sembra un Pirata Tauren: Cambio al 2"] = {
81324,
},
["Quest - Kick Seahorn's Head"] = {
81329,
},
["Vigore delle Distese Ghiacciate"] = {
81333,
343252,
},
["CustomSpell03"] = {
81341,
212632,
},
["Piazzamento Nitronite"] = {
81342,
81365,
82585,
},
["Close Escort: Earthen Catapult - FX Master"] = {
81344,
},
["Attrezzatura da Campo della Compagnia Bravo"] = {
81345,
81373,
81462,
82580,
82587,
},
["Swabbing Duty: Summon Stain"] = {
81346,
},
["Swabbing Duty: Summon Controller"] = {
81347,
},
["Pulizia del Ponte"] = {
81349,
},
["Tremito del Pilastro"] = {
81350,
},
["Trogg Caduto"] = {
81352,
},
["Swabbing Duty: Mop Stain"] = {
81353,
},
["Hunter's Mark Aura"] = {
81355,
},
["Swabbing Duty: Credit"] = {
81357,
},
["Lovarius Return Ping"] = {
81359,
},
["Rockcandy Escort Credit"] = {
81360,
},
["Esplosione Sottomarina 00"] = {
81364,
},
["Creazione Distrazione"] = {
81367,
211036,
},
["Ping Carrozza"] = {
81368,
},
["Distraction Visual"] = {
81370,
},
["Cloroformio"] = {
81371,
81372,
82579,
},
["Veleno della Viverna"] = {
81376,
},
["Phase 21 - HORDE Neptulon Event"] = {
81377,
},
["Assalto in Salto"] = {
81378,
},
["Martello del Dolore"] = {
81419,
},
["Salto 1"] = {
81421,
},
["Salto 2"] = {
81422,
405463,
},
["Salto 3"] = {
81423,
405464,
},
["Forcecast Gunship Jump 01"] = {
81424,
},
["Forcecast Gunship Jump 02"] = {
81425,
},
["Retorica"] = {
81427,
},
["Melodia della Persuasione"] = {
81428,
},
["Cuore di Ghiaccio"] = {
81430,
108839,
209707,
209721,
287460,
287461,
288424,
288425,
288426,
289220,
289221,
356364,
1246982,
1246984,
},
["Evocazione: Trasporto Superficie-Superficie"] = {
81432,
},
["The Bane of Many a Pirate: Summon Lime Thief"] = {
81443,
},
["Ping Mountaineer"] = {
81446,
},
["Sparizione Jorgensen"] = {
81458,
},
["Tempesta di Polvere"] = {
81463,
81508,
107675,
107677,
107682,
319554,
340831,
340832,
412387,
412388,
412390,
412391,
},
["Generic Quest Invisibility 1 (Break on Combat)"] = {
81464,
},
["Teletrasporto Ninja"] = {
81465,
},
["Effetto Teletrasporto Ninja"] = {
81466,
},
["Intuizione di Occhio di Falco"] = {
81471,
},
["I Nostri Nemici Mortali: Evocazione: Occhio di Falco"] = {
81490,
},
["Speed Boost, Improved"] = {
81492,
},
["Slow Speed, Improved"] = {
81494,
},
["Applica Zona Invisibilità Missione 12"] = {
81496,
85089,
},
["Rivela: Zona Invisibilità Missione 12"] = {
81497,
85090,
95468,
},
["Our Mortal Enemies: Dead-Eye Area Aura"] = {
81498,
},
["Our Mortal Enemies: Cancel Dead-Eye Area Aura"] = {
81501,
},
["Strumento Poltiglia"] = {
81503,
},
["Spruzzo di Poltiglia"] = {
81504,
298904,
301760,
},
["Lancio del Segatronchi di Supporto"] = {
81505,
},
["Fuoco!"] = {
81506,
81541,
125611,
132971,
133364,
141844,
141845,
141846,
143219,
143220,
143222,
277963,
279654,
313286,
411227,
434051,
434114,
442363,
442364,
443908,
443909,
1214601,
1216521,
},
["Fire! Effect"] = {
81507,
},
["Cosmetic - Loot Sparkles (Mod Aura Vision 2)"] = {
81509,
},
["Pronti..."] = {
81513,
},
["Mira..."] = {
81514,
},
["Apertura del Recinto"] = {
81515,
},
["Onyxia Start Fight 1 Periodic"] = {
81516,
},
["Onyxia Start Fight 2 Effect"] = {
81517,
},
["Frantumazione del Ghiaccio dei Nazgrim"] = {
81520,
},
["Frantumazione dei Frammenti di Ghiaccio 00"] = {
81522,
},
["Frantumazione dei Frammenti di Ghiaccio 01"] = {
81523,
},
["Ol' Blasty: Credit"] = {
81524,
},
["Marchio Naga di Erunak"] = {
81525,
},
["Folgore Terrena"] = {
81530,
},
["Periodically Refresh Naga Aura"] = {
81533,
},
["Evocazione: Gruppo di Dolceroccia"] = {
81535,
},
["Attivatore Periodico Fiammata"] = {
81536,
82136,
82182,
},
["Nave da Attacco dei Velerosse"] = {
81537,
},
["Aura Guardiana del Dolceroccia"] = {
81539,
},
["Effetto Fuoco!"] = {
81540,
},
["Cloroformio Usato"] = {
81544,
},
["Distrazione Usata"] = {
81545,
},
["Rockcandy Completion Ping"] = {
81546,
},
["Camuffamento Usato"] = {
81547,
},
["Mod Aura Vision, Quest Zone-Specific 01"] = {
81548,
91870,
92551,
94623,
},
["Respect for the Fallen: Loot FX - Feero Ironhand"] = {
81550,
},
["Cancel Camouflage"] = {
81554,
},
["Cosmetic - Tree Fire 2 (With Sound)"] = {
81555,
},
["Ordini dell'Ombra"] = {
81556,
81557,
81558,
87574,
87575,
87583,
},
["Shadow's Orders Stalker Visual"] = {
81559,
},
["Phase 21 to Normal"] = {
81564,
},
["Absorb Shadow Reverse Cast"] = {
81565,
},
["Assorbimento Ombra"] = {
81566,
},
["Torna a Riva"] = {
81570,
},
["Ombre Scatenate"] = {
81571,
194093,
325594,
377814,
},
["Ombre Potenziate"] = {
81572,
145180,
407088,
},
["Soffio Fragoroso"] = {
81573,
},
["Applica Zona Invisibilità Missione 13"] = {
81580,
85319,
},
["Rivela: Zona Invisibilità Missione 13"] = {
81581,
85320,
},
["Nefarian Phase 2 Health Aura"] = {
81582,
},
["Applica Zona Invisibilità Missione 14"] = {
81583,
85368,
},
["Rivela: Zona Invisibilità Missione 14"] = {
81584,
85369,
},
["Lancio Osso"] = {
81586,
202104,
238552,
238553,
260136,
279786,
279791,
370598,
1229728,
1229729,
},
["Render's Valley Camera"] = {
81607,
},
["Rete del Trogg della Pietra"] = {
81608,
},
["Naz'jar Camera Bunny Beam"] = {
81610,
},
["Evocazione: Proselita della Corruzione"] = {
81611,
81618,
81628,
82712,
82713,
},
["Evocazione: Guerriero delle Fauci di Drago"] = {
81612,
81647,
},
["Reverse Cast Ride Camera Bunny (Seat 2)"] = {
81616,
84311,
},
["Ride Camera - Seat 2"] = {
81617,
84687,
98709,
},
["Render's Valley Camera (Ride Aura)"] = {
81619,
},
["Detonation Quest Credit"] = {
81620,
},
["Teletrasporto: Canyon di Ventoscisto"] = {
81621,
},
["Close Escort: Summon Earthen Catapult"] = {
81622,
},
["Making Mutiny: Trigger 1"] = {
81623,
},
["Guerriero delle Fauci di Drago"] = {
81624,
},
["Veleno Viscoso"] = {
81630,
},
["Render's Valley Explosion (BIG)"] = {
81631,
},
["Raffica di Cristallo"] = {
81634,
81637,
81638,
86881,
92012,
216300,
216306,
216308,
1298266,
1298267,
1298268,
},
["Render's Valley Explosion (NUKE)"] = {
81639,
},
["Making Mutiny: Trigger 2"] = {
81640,
},
["Raggio di Neptulon 01"] = {
81641,
},
["Turbinio della Polvere"] = {
81642,
81643,
81644,
81646,
81652,
81673,
83856,
83857,
134556,
359829,
},
["Sciamano delle Fauci di Drago"] = {
81645,
},
["Force Cue: Summon Warrior Male"] = {
81649,
},
["Mantotergo"] = {
81653,
},
["Tiro Goffo"] = {
81654,
},
["Visuale Smokey"] = {
81663,
},
["Dominion Determine Farthest Portal Stalker"] = {
81664,
},
["Evocazione: Inseguitore del Dominio (N)"] = {
81665,
},
["Force Cue: Summon Warrior Female"] = {
81676,
},
["Evocazione: Sciamano delle Fauci di Drago"] = {
81684,
81686,
},
["Impatto Corruttore"] = {
81685,
81689,
},
["Force Cue: Summon Shaman Male"] = {
81687,
},
["Force Cue: Summon Shaman Female"] = {
81688,
},
["Cornospino"] = {
81691,
},
["Guerriero delle Fauci di Drago Rilasciato o Ucciso"] = {
81692,
},
["Sciamano delle Fauci di Drago Rilasciato o Ucciso"] = {
81693,
},
["Brashtide Crew: Transform John"] = {
81696,
},
["Brashtide Crew: Transform Shawn"] = {
81697,
},
["Brashtide Crew: Transform Mary"] = {
81698,
},
["Brashtide Crew: Transform Back to Human"] = {
81699,
},
["Arcangelo"] = {
81700,
84594,
197862,
},
["Soluzione Abbronzante"] = {
81702,
81704,
},
["Tanning Solution Periodic Trigger"] = {
81703,
},
["Fendente Scotennante"] = {
81705,
},
["Rabbia Venefica"] = {
81706,
},
["Dominion Portal Beam"] = {
81709,
},
["Frattura"] = {
81710,
81711,
146744,
146899,
146901,
146906,
147200,
147201,
147202,
147203,
148513,
148514,
163208,
163209,
163214,
170892,
170893,
170894,
191435,
193505,
198752,
198891,
225919,
225921,
227202,
263642,
370763,
385331,
398447,
398448,
398449,
398450,
398451,
400381,
427361,
1222337,
1222365,
1241833,
1241837,
1241856,
1241908,
1241940,
1241999,
1242224,
1242257,
},
["Visuale Messaggero del Giorno del Giudizio"] = {
81712,
81718,
81719,
81721,
81723,
81726,
81727,
81728,
81729,
81731,
81732,
81733,
81734,
81735,
81736,
81737,
81738,
81739,
81740,
81741,
},
["Depravazione"] = {
81713,
},
["Occhiali Bio-Ottici Rinforzati"] = {
81714,
},
["Occhiali Bio-Ottici Specializzati"] = {
81715,
},
["Occhiali Bio-Ottici Letali"] = {
81716,
},
["Generica Invisibilità Missione 14"] = {
81717,
86877,
},
["Occhiali Bio-Ottici Energizzati"] = {
81720,
},
["Occhiali Bio-Ottici Agili"] = {
81722,
},
["Occhiali Bio-Ottici Mimetizzanti"] = {
81724,
},
["Occhiali Bio-Ottici Leggeri"] = {
81725,
},
["Missione Generica Individua Invisibilità 14"] = {
81742,
},
["Doublerum: Apply Phase Aura with Boom"] = {
81743,
},
["Orda"] = {
81744,
193864,
195838,
244530,
245597,
285861,
},
["Evocazione: Inseguitore del Dominio (E)"] = {
81745,
},
["Evocazione: Inseguitore del Dominio (S)"] = {
81746,
},
["Evocazione: Inseguitore del Dominio (O)"] = {
81747,
},
["Alleanza"] = {
81748,
193863,
195843,
227577,
244529,
273398,
279099,
285860,
},
["Espiazione"] = {
81749,
81751,
94472,
194384,
195178,
292010,
292011,
331836,
346703,
451513,
451577,
451769,
},
["Attivatore Portale del Dominio"] = {
81752,
},
["Sangue Versato del Dio Antico"] = {
81757,
81761,
81771,
},
["Cosmetic Rope"] = {
81759,
87926,
},
["Fiamma della Lanterna"] = {
81767,
},
["Worgen Combat Transform FX"] = {
81768,
108142,
},
["Suono Disturbato"] = {
81769,
},
["Pietra del Tuono"] = {
81770,
},
["Straordinari"] = {
81772,
},
["Esplosione Finale"] = {
81774,
96283,
},
["Morso Corrotto"] = {
81775,
81777,
102224,
102226,
260147,
},
["Apertura Protezione di Ilgalar"] = {
81776,
},
["Trial of the Crypt: Set Argent Dawn Faction To Min Revered"] = {
81778,
},
["Evocazione: Viverna"] = {
81779,
262172,
262183,
},
["Force Cast Summon Wyvern"] = {
81780,
},
["Damsel's Bad Luck: Summon Boarding Bunny"] = {
81783,
},
["Damsel's Bad Luck: Summon Disembarking Bunny"] = {
81784,
},
["Damsel's Bad Luck: Force Board"] = {
81785,
},
["Damsel's Bad Luck: Force Disembark"] = {
81786,
},
["Damsel's Bad Luck: Rope Visual"] = {
81787,
},
["Damsel's Bad Luck: Force Rope"] = {
81788,
},
["Damsel's Bad Luck: Cancel Rope"] = {
81789,
},
["Per Gilneas!"] = {
81790,
},
["Doane Credit"] = {
81791,
},
["Rivela: Zona Invisibilità Missione 15"] = {
81794,
85513,
},
["Applica Zona Invisibilità Missione 15"] = {
81795,
85514,
},
["Teletrasporto (Pavimento Sinistra)"] = {
81796,
},
["Teletrasporto (Pavimento Destra)"] = {
81798,
},
["Teletrasporto (Balconata Destra)"] = {
81799,
},
["Teletrasporto (Balconata Sinistra)"] = {
81800,
},
["Carica Travolgente"] = {
81801,
81816,
81828,
270137,
},
["Rivela: Zona Invisibilità Missione 16"] = {
81804,
85598,
},
["Applica Zona Invisibilità Missione 16"] = {
81805,
81806,
85599,
},
["Evocazione: Carro d'Assedio della Compagnia Bravo"] = {
81808,
},
["Earth Beam"] = {
81810,
},
["Evocazione: Aura Timer Spirito del Chiaroveggente Gadra"] = {
81811,
},
["Visione Spirituale 3"] = {
81812,
},
["Cono Rendi Interattivo"] = {
81813,
},
["AoBB: Cannon Fire NE 01"] = {
81815,
},
["AoBB: Cannon Fire NE 02"] = {
81818,
},
["AoBB: Cannon Fire NE 03"] = {
81819,
},
["Reverse Cast Ride Camera Bunny (Seat 3)"] = {
81820,
84301,
},
["AoBB: Cannon Fire NW 01"] = {
81821,
},
["AoBB: Cannon Fire NW 02"] = {
81822,
},
["AoBB: Cannon Fire NW 03"] = {
81823,
},
["Ride Camera - Seat 3"] = {
81824,
84780,
98707,
},
["AoBB: Cannon Fire SW 01"] = {
81825,
},
["AoBB: Cannon Fire SW 02"] = {
81826,
},
["AoBB: Cannon Fire SW 03"] = {
81827,
},
["Corruzione: Debilitante"] = {
81829,
81831,
82235,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 08"] = {
81832,
},
["AoBB: Cannon Fire from Cape"] = {
81833,
},
["Face Random Direction"] = {
81834,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 10"] = {
81835,
},
["Corruzione: Accelerata"] = {
81836,
81943,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 12"] = {
81837,
},
["Teletrasporto Carica Travolgente"] = {
81838,
81839,
81864,
},
["Guida Sottomarino"] = {
81849,
279130,
279131,
287151,
},
["Fendente del Corno Marino"] = {
81850,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 15"] = {
81859,
},
["Alliance Submarine Camera Tracking Beam"] = {
81860,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 17"] = {
81862,
},
["Anim Kit Replacement"] = {
81865,
},
["Horde Submarine Camera Tracking Beam"] = {
81867,
},
["Evocazione: Ippogrifo"] = {
81877,
203004,
203034,
219844,
222257,
222258,
222259,
222260,
229743,
279480,
285745,
311750,
337767,
},
["Kill Credit Blackrock Invader"] = {
81878,
},
["Update Interactions"] = {
81882,
94482,
95926,
107829,
111845,
125433,
134730,
161006,
186527,
187114,
228471,
},
["The Final Voyage of the Brashtide: Summon Wind Rider"] = {
81883,
},
["Final Voyage of the Brashtide: Explosives Impact"] = {
81885,
},
["Lancio Bombe a Mano"] = {
81886,
},
["Torna alla Baia del Bottino"] = {
81887,
},
["Summon Camera Channel Test Case"] = {
81889,
},
["Final Voyage of the Brashtide: Force AoBB Phase"] = {
81890,
},
["Final Voyage of the Brashtide: Strip AoBB Phase Aura"] = {
81891,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 19"] = {
81892,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 21"] = {
81893,
},
["Final Voyage of the Brashtide: Explosives Effect"] = {
81895,
},
["Incantesimo di Uscita della Viverna"] = {
81896,
},
["Applica Zona Invisibilità Missione 17"] = {
81897,
},
["Rivela: Zona Invisibilità Missione 17"] = {
81898,
},
["Bloodsail's End: Summon Explosion 01"] = {
81909,
},
["Bloodsail's End: Huge Explosion"] = {
81912,
},
["Bloodsail's End: Summon Explosion 02"] = {
81916,
},
["Bloodsail's End: Summon Explosion 03"] = {
81918,
},
["Bloodsail's End: Summon Explosion 04"] = {
81920,
},
["Bloodsail's End: Summon Explosion 05"] = {
81921,
},
["Bloodsail's End: Summon Explosion 06"] = {
81922,
},
["Bloodsail's End: Summon Explosion 07"] = {
81923,
},
["Bloodsail's End: Summon Explosion 08"] = {
81924,
},
["Bloodsail's End: Summon Explosion 09"] = {
81925,
},
["Bloodsail's End: Summon Explosion 10"] = {
81926,
},
["Sedia 2"] = {
81927,
236859,
},
["Force Cast Seat 2"] = {
81928,
},
["Mirino a Raggi X Gnomesco"] = {
81932,
84428,
},
["Mirino Professionale R19"] = {
81933,
84408,
},
["Kit Rimozione Sistema di Sicurezza"] = {
81934,
84410,
},
["Distruttore di Mondi Personale"] = {
81937,
84412,
},
["Furia del Paradiso"] = {
81939,
81940,
81941,
81942,
},
["Mossa Vudù"] = {
81944,
},
["Pugno Stordente"] = {
81949,
81957,
115734,
},
["Summon Personal Guardian (Friendly)"] = {
81950,
},
["Reverse Cast Ride - Seat 2"] = {
81951,
},
["Usa Veicolo Sottomarino da Inseguimento - Sedile 2"] = {
81952,
},
["Evocazione: Fiammascura"] = {
81953,
82097,
},
["Scudo di Terra Corrotto"] = {
81954,
},
["Showdown Phase Shift"] = {
81955,
},
["Cosmetic - Panic Arms"] = {
81959,
},
["Bloodsail's End: Summon Explosion Self"] = {
81963,
},
["Free Wil'hai: Shrunken Tentacle Horror - Constrict Cover"] = {
81965,
},
["Fune 1"] = {
81974,
},
["Bloodsail's End: Stun Self"] = {
81981,
},
["Bloodsail's End: Spacer Aura"] = {
81986,
},
["Bloodsail's End: Teleport"] = {
81991,
},
["Fune 2"] = {
81992,
},
["Summon Personal Guardian (Keeshan)"] = {
82002,
82091,
},
["Summon Personal Guardian (Messner)"] = {
82004,
82090,
},
["Summon Personal Guardian (Jorgensen)"] = {
82005,
82089,
},
["Summon Personal Guardian (Danforth)"] = {
82007,
82088,
},
["Summon Personal Guardian (Krakauer)"] = {
82008,
82087,
},
["Scontro Finale"] = {
82010,
82086,
238684,
},
["Alta Classe"] = {
82020,
},
["Player Summon Naga HORDE"] = {
82021,
},
["Final Confrontation: Ultimate Footbomb Uniform Aura 01"] = {
82022,
},
["Final Confrontation: Ultimate Footbomb Uniform Aura 02"] = {
82023,
},
["Taking Care of Business: Sassy's Incentive"] = {
82025,
},
["Bloodsail's End: Summon Yell"] = {
82026,
},
["Close Escort: Summon Needlerock Pummeller"] = {
82027,
},
["Juju Vudù"] = {
82028,
},
["Chiama Stalvan"] = {
82029,
},
["Vil Ragamania"] = {
82033,
},
["Something that Burns: Summon Magmatooth"] = {
82043,
},
["Totem del Fuoco di Minadoro"] = {
82044,
},
["Catapulta Terrigena"] = {
82046,
82261,
},
["Vertex Color Nero (100%)"] = {
82047,
},
["Colpo di Mor'ghor"] = {
82048,
82049,
82050,
},
["Bloodsail's End: Summon Wind Rider"] = {
82051,
},
["Bloodsail's End: Sleeping"] = {
82054,
},
["Evocazione: Oliver Harris"] = {
82055,
},
["Evocazione: Jitters"] = {
82056,
},
["Evocazione: Ghigliottina"] = {
82057,
},
["Ampolla di Harris"] = {
82058,
294343,
},
["Applica Zona Invisibilità Missione 18"] = {
82059,
},
["Rivela: Zona Invisibilità Missione 18"] = {
82060,
},
["Trasmissione della Compagnia Bravo"] = {
82065,
},
["Chiama Fiammascura"] = {
82066,
},
["Trasformazione di Fiammascura"] = {
82067,
},
["Fiammascura"] = {
82068,
82069,
},
["Tritacarne Attacca - Visuale Fuoco"] = {
82071,
},
["Fiammascura Sconfitto"] = {
82077,
},
["Rimuovi Aura di Fiammascura"] = {
82092,
},
["Evocazione: Veicolo Periscopio"] = {
82093,
},
["Trigger to Keeshan"] = {
82095,
},
["Darkblaze Kill Credit"] = {
82096,
},
["Cavalca Fiammascura"] = {
82098,
},
["Applica Zona Invisibilità Missione 19"] = {
82099,
},
["Rivela: Zona Invisibilità Missione 19"] = {
82100,
},
["Earth Shake"] = {
82102,
},
["Sub Camera Beam"] = {
82103,
},
["Marchio di Shandris"] = {
82108,
},
["Colonna della Rovina Fiammeggiante"] = {
82119,
},
["Shadra Taunt Aura"] = {
82121,
},
["Pulsazione Provocazione"] = {
82122,
},
["Corruzione: Mutante"] = {
82125,
82167,
},
["Chiamata di Aiuto"] = {
82137,
158590,
173233,
299784,
299903,
330039,
338471,
},
["Evocazione: Invocatore della Terra Torunscar"] = {
82138,
},
["Therazane Ping 000"] = {
82141,
},
["Therazane Ping 000, Master"] = {
82142,
},
["Therazane Ping 001"] = {
82143,
},
["Therazane Ping 001, Master"] = {
82144,
},
["Therazane Ping 002"] = {
82145,
},
["Therazane Ping 002, Master"] = {
82146,
},
["Therazane Ping 003"] = {
82147,
},
["Therazane Ping 003, Master"] = {
82148,
},
["Therazane Ping 004"] = {
82149,
},
["Therazane Ping 004, Master"] = {
82150,
},
["Therazane Ping 005"] = {
82152,
},
["Therazane Ping 005, Master"] = {
82153,
},
["Therazane Ping 006"] = {
82154,
},
["Therazane Ping 006, Master"] = {
82155,
},
["Therazane Ping 007"] = {
82156,
},
["Therazane Ping 007, Master"] = {
82157,
},
["Therazane Ping 008"] = {
82159,
},
["Therazane Ping 008, Master"] = {
82160,
},
["Therazane Ping 009"] = {
82161,
},
["Therazane Ping 009, Master"] = {
82162,
},
["Therazane Ping 010"] = {
82164,
},
["Therazane Ping 010, Master"] = {
82165,
},
["Ancorato"] = {
82166,
262924,
262925,
262930,
269509,
269649,
274885,
279091,
336153,
336154,
},
["Preghiera della Dea della Luna"] = {
82169,
88813,
1270773,
},
["Corruzione: Totale"] = {
82170,
82193,
},
["Risposta di Elune"] = {
82171,
1270774,
},
["Effetto della Risposta di Elune"] = {
82172,
},
["Mascotte Meccanica Disarmata"] = {
82173,
84413,
},
["Tonico Fiammeggiante"] = {
82178,
},
["Iniettore Spinale di Cura"] = {
82184,
82200,
},
["Ingollatore di Mana Z50"] = {
82186,
},
["Nuvola di Incenso Mitigante"] = {
82194,
82198,
82199,
},
["Gemito dell'Oscurità"] = {
82195,
82197,
82203,
82425,
82533,
},
["Incursione Squarciante"] = {
82202,
391308,
},
["Giovane Ingegnere Rampante"] = {
82204,
},
["Dardi Esplosivi"] = {
82207,
},
["Stone Dragon Attack Me Ping"] = {
82208,
},
["Reazione Trasferimento Minaccia Incenso Mitigante"] = {
82211,
},
["Spared From Madness: Summon Berrin"] = {
82212,
},
["Spared From Madness: Summon Junis"] = {
82213,
},
["Spared From Madness: Summon Osborn"] = {
82214,
},
["Stone Drake Ping Master"] = {
82222,
},
["Teletrasporto: Campo dei Ribelli"] = {
82223,
},
["Brandello d'Anima"] = {
82224,
96962,
97131,
137641,
137643,
137645,
137670,
184178,
264387,
264944,
265024,
},
["Frantumazione Lamadogre"] = {
82228,
82247,
82248,
82249,
82250,
},
["Naz'jar contro Sub 00"] = {
82229,
},
["Force Player to Summon Guillotine"] = {
82231,
},
["Generic Quest Invisibility 1 Cancel (CURRENT TARGET)"] = {
82232,
},
["A Lashtail Hatchling: Approach Basilisk Meat"] = {
82233,
},
["Force Player to Summon Oliver Harris"] = {
82234,
},
["Force Player to Summon Jitters"] = {
82236,
},
["Cambio Aggiornamento Fase"] = {
82238,
1285945,
1299477,
},
["Chapter III Phase Shift Aura"] = {
82239,
},
["Camera Transform - Vashj'ir - Naz'jar vs Submarine"] = {
82251,
},
["Colpisci Cristallo Echeggiante"] = {
82260,
},
["Soffoca Jitters"] = {
82262,
},
["Anime Intrecciate"] = {
82263,
},
["Duskwood - Choked By Sven"] = {
82266,
},
["Evocazione: Emerine"] = {
82269,
},
["Strip See Quest Invis 1"] = {
82270,
},
["Summon Zaela Finale and Update Invis"] = {
82273,
},
["Evocazione: Finale di Krogg"] = {
82274,
},
["Generic - Dummy to Demon Creator"] = {
82279,
},
["Update Phase Shift and Summon NPCs"] = {
82283,
},
["Stasi Elementale"] = {
82285,
},
["Cry For The Moon - Regain Quest Invis Detection"] = {
82286,
},
["Raffreddato"] = {
82287,
141371,
},
["Raven Hill Questgiver Vision (Quest 01)"] = {
82288,
},
["Raven Hill Questgiver Vision (Quest 02)"] = {
82289,
},
["Player Cues Garrosh 01"] = {
82290,
},
["Player Cues Garrosh 02"] = {
82291,
},
["Force Garrosh Cue 01"] = {
82292,
},
["Cry For The Moon Quest Invis - Accept Cancel"] = {
82293,
},
["Uso Catapulta"] = {
82294,
124017,
},
["Morte del Draco Volante"] = {
82295,
},
["Force Garrosh Cue 02"] = {
82296,
},
["Pietra del Tuono Esplosiva"] = {
82297,
},
["Keep Them off the Front: Fire Catapult - NPC A"] = {
82298,
},
["Sangue Putrido"] = {
82299,
82337,
263225,
263227,
263334,
269301,
269303,
300965,
},
["Alliance Sub Camera Bunny Beam"] = {
82302,
},
["Reverse Cast Ride - Seat 2 - Generic"] = {
82315,
},
["Utilizzo Veicolo - Sedile 2 - Lancio Invertito da Generico"] = {
82316,
},
["A Lashtail Hatchling: Approach Buried Fetish (A)"] = {
82323,
},
["A Lashtail Hatchling: Create Fetish (A)"] = {
82324,
},
["Cue Dragonmaw Minions to Despawn"] = {
82325,
},
["A Lashtail Hatchling: Fetish in Mouth Visual (A)"] = {
82328,
},
["Teletrasporto (Terra)"] = {
82329,
},
["Teletrasporto (Aria)"] = {
82330,
},
["Teletrasporto (Fuoco)"] = {
82331,
},
["Teletrasporto (Acqua)"] = {
82332,
},
["Sangue Imputridito"] = {
82333,
},
["Orco che Trasporta un Blocco di Pietra"] = {
82334,
},
["Bloodlord Mandokir: Summon Mandokir Running (A)"] = {
82340,
},
["Generica Invisibilità Missione 4"] = {
82343,
},
["Unisci Salute"] = {
82344,
},
["Keep Them off the Front: Fire Catapult - NPC B"] = {
82351,
},
["Aspirazione dell'Ombra"] = {
82354,
82355,
136319,
136987,
138312,
138313,
294119,
295312,
},
["Visuale Corruzione del Dio Antico"] = {
82356,
},
["Felicità"] = {
82357,
291561,
},
["Generica Invisibilità Missione 6"] = {
82358,
},
["Disattivato"] = {
82360,
88348,
91732,
156538,
210257,
241358,
245357,
247196,
267367,
274503,
305671,
326926,
332673,
350270,
397498,
397723,
397891,
397895,
462043,
1216492,
1236921,
1236978,
1294737,
},
["Respiro Subacqueo"] = {
82367,
86482,
222105,
},
["Frantumazione Gelida"] = {
82376,
222282,
},
["Fangoso"] = {
82383,
1222245,
1287579,
},
["Minaccia Bersagli Vicini"] = {
82390,
82391,
},
["Arresto Cardiaco"] = {
82393,
},
["Post-Sub Drown Effect"] = {
82398,
},
["See Raptor: Teleport Out A"] = {
82399,
},
["Trasferimento all'Evento di Neptulon - Alleanza"] = {
82400,
},
["See Raptor: Teleport Out H"] = {
82401,
},
["Calamitato!"] = {
82403,
},
["See Raptor: Teleport Out Master"] = {
82404,
},
["Cosmetic - Chain Lightning (single)(long pre-cast)"] = {
82405,
},
["Scudo Rovesciato"] = {
82406,
},
["Scossa Dolorosa"] = {
82407,
127333,
},
["Raggio Debilitante"] = {
82411,
155505,
324744,
346257,
364030,
369983,
},
["Creazioni Oscure"] = {
82414,
82433,
},
["Ondata Indebolente"] = {
82415,
},
["Flying Drake Death, Ground"] = {
82418,
},
["Post-Sub Drown Effect (Alliance)"] = {
82440,
},
["Teleport Alliance Camera Vehicle 01"] = {
82449,
},
["Portale per Orgrimmar delle Fauci di Drago"] = {
82450,
},
["Trasforma Tentacolo dell'Occhio"] = {
82451,
},
["Evocazione: Visuale"] = {
82452,
93318,
},
["Therazane Audience Credit"] = {
82453,
},
["Visuale Portale per Orgrimmar"] = {
82454,
},
["Evocazione: Barca"] = {
82457,
208631,
258829,
262443,
270682,
271790,
287708,
},
["Sprout No More: Ground Eruption then Despawn Aura"] = {
82458,
},
["Celebrazione del Porto delle Fauci di Drago"] = {
82472,
},
["Visibilità del Portale delle Fauci di Drago"] = {
82477,
},
["Above My Pay Grade: Taxi Flight"] = {
82501,
},
["Volo: Scavi della Lega degli Esploratori"] = {
82504,
},
["Cinquanta Vergate"] = {
82506,
},
["Detonazione di Cho"] = {
82518,
86028,
},
["Cinque Vergate"] = {
82522,
},
["Detonazione di Gall"] = {
82523,
86029,
},
["Furia di Cho'gall"] = {
82524,
86027,
},
["Cosmetic - Earth Channel (Omni w/World effects)"] = {
82526,
},
["Bolle Sottomarine Laterali"] = {
82527,
},
["Detonazione Pietrificante"] = {
82528,
82534,
},
["Face Random Player"] = {
82530,
82532,
},
["Oscurità Avvolgente"] = {
82531,
92754,
92787,
125760,
220308,
287876,
404171,
404173,
404176,
455793,
1226844,
1244997,
1264505,
1264522,
},
["Sprout No More: Summon War Guardian"] = {
82535,
},
["Guardiano da Guerra"] = {
82537,
},
["Feticcio di Maywiki"] = {
82540,
},
["Pietà del Crepuscolo"] = {
82548,
},
["Evocazione: Zoltrik + Draco"] = {
82553,
},
["Aura del Macigno"] = {
82555,
82556,
},
["Camera Channel Beam"] = {
82557,
},
["Canyon Ettin Spawn Spell"] = {
82558,
},
["Canyon Ettin Despawns"] = {
82561,
},
["Strappacarne"] = {
82563,
442615,
1226037,
},
["Solleva Macigno"] = {
82566,
},
["Generic Guardian Aura, Trigger 98"] = {
82568,
},
["Famiglio - Aspetta"] = {
82569,
},
["Famiglio - Segui"] = {
82570,
},
["Cosmetic - Shaman Rocks"] = {
82571,
},
["Trappola del Crepuscolo Nord"] = {
82572,
},
["Trappola del Crepuscolo Ovest"] = {
82573,
},
["Trappola del Crepuscolo Sud"] = {
82574,
},
["Trappola del Crepuscolo Est"] = {
82575,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
