local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Wort des Rückrufs Anderer"] = {
4,
},
["Selbstmord"] = {
116325,
117455,
},
["Manasauger"] = {
14,
},
["Große Selbstheilung"] = {
24,
},
["Betäuben"] = {
131030,
},
["Selbst binden (TEST)"] = {
26,
},
["Unsichtbarkeit"] = {
391028,
},
["Verwandlung"] = {
173613,
181483,
181698,
181699,
189172,
206406,
334111,
360313,
1247629,
1264209,
},
["Feuerball"] = {
115324,
115325,
},
["Essen"] = {
267631,
},
["Verbannen"] = {
177306,
},
["Katzengestalt"] = {
1276743,
1276807,
},
["Rückzug"] = {
309322,
317259,
},
["Wirbelwind"] = {
223153,
1285976,
1285977,
},
["Höllenfeuer"] = {
1316454,
1316455,
1316456,
},
["Tötung"] = {
467059,
},
["Raserei"] = {
117752,
169504,
1292035,
1310722,
},
["Entzünden"] = {
285455,
},
["Öffnen"] = {
242078,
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
["Teleportieren"] = {
47754,
115237,
143313,
211120,
211450,
211454,
211584,
211593,
217272,
226889,
226890,
237355,
292670,
321979,
322069,
322070,
345292,
430310,
430313,
430314,
430316,
461381,
1294898,
},
["Detonieren"] = {
117241,
},
["Schleichen"] = {
289748,
},
["Explosion"] = {
100626,
100627,
105380,
187545,
},
["Trampeln"] = {
163174,
},
["Sturzflug"] = {
188556,
188694,
},
["Furcht"] = {
246277,
},
["Seelenstein"] = {
201060,
},
["Zermalmen"] = {
48222,
48223,
},
["Windstoß"] = {
76147,
},
["Duell"] = {
62863,
},
["Wille der Verlassenen"] = {
412757,
},
["Flammen"] = {
424110,
},
["Blitzschlag"] = {
147804,
356745,
},
["Verfluchtes Blut"] = {
314206,
},
["Falle"] = {
1265545,
},
["Phasenverschiebung"] = {
1284352,
},
["Hinterhalt"] = {
271093,
271116,
},
["Mondfeuer"] = {
428545,
},
["Energetisieren"] = {
142645,
},
["Schriftrolle lesen"] = {
1264575,
},
["Sandsturm"] = {
274234,
},
["Arkanschlag"] = {
231899,
231902,
},
["Schweben"] = {
429473,
},
["Nach Gnomeregan teleportieren"] = {
288098,
},
["Portal: Orgrimmar"] = {
345469,
},
["Fixieren"] = {
330967,
},
["Arkane Macht"] = {
225055,
},
["Fackel"] = {
281204,
},
["Klingenwirbel"] = {
331851,
},
["Heiliges Feuer"] = {
1309090,
},
["Schlaghagel"] = {
420955,
},
["Heiltrank trinken"] = {
129130,
415444,
},
["Eitrige Galle"] = {
338681,
},
["Schattengestalt"] = {
284439,
},
["Widerhallenden Schädel herstellen"] = {
17269,
},
["Knochenstaub herstellen"] = {
17270,
},
["Totenerweckung"] = {
257846,
},
["Schattenportal"] = {
282718,
297663,
},
["Feuersbrunst"] = {
120161,
},
["Dummy Spell"] = {
1287396,
},
["Fokus"] = {
77442,
},
["Einfangen"] = {
334950,
336121,
},
["Gezielter Schuss"] = {
131024,
},
["Rückstoß"] = {
239315,
261481,
},
["Ansturm"] = {
287039,
},
["Staubfeld"] = {
48329,
},
["Bluttrinker"] = {
259195,
259222,
},
["Meteor"] = {
120194,
120195,
},
["Gleißendes Licht"] = {
138811,
},
["Energieschub"] = {
337889,
},
["Seelensplitter herstellen"] = {
24827,
},
["Flammenwerfer"] = {
133377,
133618,
417851,
},
["Rakete abfeuern"] = {
135536,
135537,
294011,
294012,
294013,
294014,
},
["Arkaner Strom"] = {
297592,
},
["Zeit anhalten"] = {
246058,
},
["Sirenenlied"] = {
186969,
},
["Zorn der Gerechtigkeit"] = {
150626,
169368,
},
["Alptraumkreatur"] = {
418110,
},
["Leerenschlag"] = {
433974,
},
["Willensbrecher"] = {
227670,
},
["Kraftwoge"] = {
137550,
},
["Magnetische Anziehung"] = {
120111,
},
["Sprung"] = {
226923,
},
["Einatmen"] = {
122852,
},
["Heiliger Boden"] = {
320737,
345059,
345062,
},
["Verprügeln"] = {
347210,
},
["Nach Dalaran teleportieren"] = {
206277,
},
["Klingentanz"] = {
104995,
194257,
1241260,
},
["Kreischen"] = {
1251461,
},
["Reparieren"] = {
1241817,
},
["Speerwurf"] = {
351185,
},
["Vergiften"] = {
276245,
},
["Arkanes Tempo"] = {
383997,
},
["Windzorn"] = {
163084,
},
["Raumkrümmung"] = {
1281444,
},
["Essenz verzehren"] = {
284891,
},
["Nach Silbermond teleportieren"] = {
255827,
},
["Erde erschüttern"] = {
150292,
150294,
150295,
},
["Verlagerung"] = {
360868,
},
["Gravitationsverlust"] = {
241902,
},
["Schattensicht"] = {
34709,
225649,
422392,
},
["Brüllen"] = {
1264632,
},
["Wasserfontäne"] = {
131548,
},
["Macht der Legion"] = {
221808,
},
["Fackel werfen"] = {
142251,
},
["Arkaner Sturm"] = {
1227785,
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
["Zeitverschiebung"] = {
296644,
348432,
},
["Metamorphose"] = {
138033,
},
["Schattenschritt"] = {
296264,
},
["Spiegelbild"] = {
391033,
},
["Aufladen"] = {
369100,
},
["Mal des Todes"] = {
433421,
},
["Heilen"] = {
120962,
},
["Rausch"] = {
88539,
},
["Wirbel"] = {
37363,
42563,
},
["Schwärende Wunde"] = {
1227025,
},
["Verschlingen"] = {
38979,
354890,
},
["Totem platzieren"] = {
158194,
},
["Verbannung"] = {
116272,
},
["Geisterschild"] = {
130679,
},
["Bomben"] = {
119342,
},
["Entdeckt"] = {
1226632,
},
["Kanonenschuss"] = {
283218,
},
["Strahlendes Licht"] = {
449686,
449720,
},
["Maulwurfmaschine"] = {
390156,
},
["Fahrzeug benutzen"] = {
137253,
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
305367,
305386,
305389,
307416,
308606,
308607,
308608,
333644,
334764,
},
["Blitzschock"] = {
386031,
},
["Feuer"] = {
454734,
},
["Springen"] = {
214666,
},
["Flucht"] = {
279332,
},
["Teufelsblitzschlag"] = {
183272,
193739,
},
["Camera Shake - Tremor"] = {
69235,
155371,
},
["Stampede"] = {
151358,
},
["Macht des Sturms"] = {
385793,
},
["Überwältigt"] = {
1266468,
},
["Kürzlich geimpft"] = {
47675,
},
["Maulwurfmaschine landet"] = {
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
["Summon Telestra Clones"] = {
47710,
},
["Telestra Spawns Back In"] = {
47714,
},
["Gong Effect"] = {
47730,
},
["Tanz des Todesritters"] = {
47739,
},
["Schattenwelt"] = {
47740,
},
["Schattenkreatur"] = {
47741,
47749,
},
["Jin'arraks Wut"] = {
47744,
},
["Dunkeleisen Lichtaura, Blau"] = {
47759,
},
["Dunkeleisen Lichtaura, Rot"] = {
47760,
},
["Headless Horseman Matron Quest Accepted"] = {
47768,
},
["Matron Event"] = {
47771,
},
["Auszeichnung des Oberanführers"] = {
47786,
47787,
},
["Charge War Golem"] = {
47799,
},
["Landmine der Kriegshymnen"] = {
47839,
},
["Cosmetic - Purple Ghost Aura"] = {
47840,
},
["Geißelstrahl"] = {
47850,
},
["EMP"] = {
47911,
},
["You're a ...! (Parent)"] = {
47912,
},
["Zombiereiten"] = {
47914,
},
["Verpesteten Zombie erschaffen"] = {
47915,
},
["Benzin"] = {
47916,
},
["Belagerungspanzersteuerung"] = {
47963,
},
["[DND] Force Response - Salute (0. Aura)"] = {
47934,
},
["Kristallstachel"] = {
47936,
47941,
47942,
47943,
47947,
47958,
57082,
57083,
},
["Cosmetic - Acid Burn"] = {
47946,
241314,
},
["Kristallstachel beschwören"] = {
47954,
47955,
47956,
47957,
57077,
57078,
57080,
57081,
},
["Soldat gerettet"] = {
47967,
47968,
},
["Bollwerk des Kriegsherrn"] = {
47975,
},
["Geißelwandlungsstrahl"] = {
47976,
},
["Hippogryphentaxi nach Wintergarde"] = {
48013,
},
["Struktur von Wintergarde zerstören"] = {
48034,
48035,
},
["Orb Visual"] = {
48044,
},
["Iron Dwarf Snapshot Credit"] = {
48047,
},
["Kugelkanalisierung"] = {
48048,
},
["You're a ...! (Effects3)"] = {
48050,
},
["Kampfgeist: Teilnehmer"] = {
48056,
48163,
},
["Kampfgeist: Gewinner"] = {
48057,
48164,
},
["Opfergabe darbieten"] = {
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
["Arugal Channel"] = {
48185,
},
["You're a ...! (Player Test #2 possess me)"] = {
48192,
},
["Jin'arrak Kill Credit"] = {
48194,
},
["Smaragdpeitscher taucht auf"] = {
48195,
},
["Verseucht"] = {
48196,
},
["Healer Aura"] = {
48200,
},
["Arugal Hulk Out Channel"] = {
48202,
},
["Kodo abgeliefert"] = {
48203,
48204,
},
["Skelett ergreifen"] = {
48285,
},
["Skelett werfen"] = {
48284,
},
["Geist wählen"] = {
48306,
},
["Channel Ymiron -> Spirit"] = {
48307,
},
["King Spirit 01 Visual"] = {
48308,
},
["Infektion heilen"] = {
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
["Plumpsklo"] = {
48321,
48339,
48340,
},
["Unpässlich"] = {
48323,
53017,
},
["Indisponiert"] = {
48324,
48341,
},
["Bernsteinsamen erschaffen"] = {
48330,
},
["Affenstark!"] = {
48333,
},
["Turs Ketten"] = {
48334,
48398,
48399,
},
["Stöhnen"] = {
48343,
},
["Helpless Wintergarde Villager Aggro Aura"] = {
48361,
48362,
},
["Plumpsklo stöhnt"] = {
48382,
},
["Infizierte Wunden"] = {
354571,
},
["Kill Credit"] = {
284843,
287454,
1219013,
},
["Auslöschen"] = {
358640,
},
["Angriff des Raketenbots"] = {
49058,
},
["Starke Instabilität"] = {
49171,
},
["Gryphon Taxi to Stars' Rest"] = {
49511,
},
["Eisige Berührung"] = {
70589,
70591,
},
["Raketennachbrenner"] = {
142005,
142018,
},
["Greifentaxi zur Westwacht"] = {
50028,
},
["Astrale Likörmutation"] = {
50368,
},
["Riding Trainer Advertisement"] = {
50398,
},
["Riding Trainer Advertisement Effect"] = {
50399,
67109,
67110,
67111,
},
["Crystal Spike Pre-visual"] = {
50442,
},
["Wilhelm reiten"] = {
50556,
},
["Wildes Verwunden"] = {
50871,
},
["Rocket (Hits Target)"] = {
50892,
},
["Kyle's Test Spell 2(Internal Only)"] = {
51220,
},
["Hochwerfen"] = {
52063,
},
["Der Ruf des Etymidian"] = {
52081,
},
["Elementarmeisterschaft"] = {
52290,
},
["Verteidigen"] = {
415971,
415975,
},
["Abkühlen"] = {
398845,
},
["Wildes Brüllen"] = {
52610,
62071,
},
["Runenmacht"] = {
138214,
195191,
},
["Voodoopuppe"] = {
122151,
},
["Antimagische Barriere"] = {
205727,
},
["Blitznova"] = {
57322,
140574,
},
["Remove Haunted Memento"] = {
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
230352,
},
["Tyraeltanz"] = {
54398,
},
["Wirbelnde Winde"] = {
160948,
},
["Feuerwerk von Dalaran"] = {
243501,
},
["Erbrechen"] = {
237600,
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
["Verängstigt"] = {
290022,
},
["Überlebenswille"] = {
137551,
},
["Griff der Dunkelheit"] = {
151313,
},
["Portalkollaps"] = {
1226741,
},
["Nekrotischer Stoß"] = {
115803,
},
["Tentakel"] = {
269430,
285205,
},
["Mit Truthahn voll"] = {
61813,
},
["Pet Sit"] = {
61853,
},
["Versteinernder Atem"] = {
216065,
},
["Schössling von Teldrassil"] = {
62499,
62504,
},
["Lanciert!"] = {
387155,
},
["Selbstfurcht"] = {
68326,
},
["Bind Sight to Depth Charge"] = {
62695,
},
["Berittenes Duell"] = {
62875,
},
["Wächter beschwören"] = {
213210,
},
["Erfüllen"] = {
315696,
},
["Force Cast"] = {
112962,
},
["Einladung zum Argentumturnier"] = {
63823,
},
["Argent Tournament Invitation (Effect)"] = {
63824,
},
["Geschwächt"] = {
376834,
},
["Versuchen, Ziel im Nahkampf anzugreifen"] = {
64204,
},
["Versuchen, Ziel im Distanzkampf anzugreifen"] = {
64211,
},
["Versuchen, Ziel anzustürmen"] = {
64212,
},
["Stärke des Rudels"] = {
359768,
},
["Magnetfeld"] = {
120099,
120100,
120102,
120118,
120119,
},
["Verheerender Sprung"] = {
420961,
},
["Quest Complete"] = {
206864,
},
["[DND] Explosion"] = {
65725,
},
["Knockback Self"] = {
348481,
},
["Heilungsbombe"] = {
65886,
},
["Hupen"] = {
1219600,
1219601,
1219602,
1219603,
1219604,
},
["Strahlen"] = {
460972,
},
["Venomhide Raptor Spawn Check"] = {
66926,
},
["Klingensalve"] = {
325082,
},
["Entwurzeln"] = {
1244325,
},
["C-14 Gaussgewehr"] = {
67366,
},
["Zergling Attack"] = {
67400,
},
["Erinnerung der Toten"] = {
67704,
},
["Donnerschlag"] = {
399605,
},
["Läuten"] = {
307434,
317238,
351673,
351724,
351726,
351727,
351729,
351730,
351731,
351732,
},
["Instabile Luftnova"] = {
68922,
},
["Welpling von Onyxia"] = {
69006,
},
["Create Impaling Spine"] = {
105151,
},
["Rehabilitiert"] = {
70012,
},
["[DND] Dustfall"] = {
70179,
},
["Harte Landung"] = {
70910,
},
["Sabotage"] = {
107268,
},
["Gefrorene Kugel"] = {
327137,
},
["Erstickendes Gas"] = {
279197,
},
["Schaden kopieren"] = {
125458,
},
["Schneesturm"] = {
373198,
},
["Geister beschwören"] = {
311515,
},
["Erfolg"] = {
383655,
},
["Jagen"] = {
106476,
106865,
118961,
},
["Miasma des Schreckens"] = {
74061,
},
["Camera Shake"] = {
151232,
151239,
151240,
},
["Kritalltransformation"] = {
74485,
},
["Retten"] = {
370237,
386239,
},
["Sturmstoß"] = {
220379,
},
["Bind Sight to Pollard"] = {
74886,
},
["Ping"] = {
120510,
120602,
120603,
133482,
166339,
},
["Desorientierendes Gebrüll"] = {
377707,
},
["Erdstachel"] = {
381361,
},
["Zusammenruf"] = {
336166,
},
["Verderbt"] = {
463598,
},
["Brian's 4.0 Taxi Start Spell"] = {
75812,
},
["Irdene Wiederherstellung"] = {
76144,
},
["Erfrischender Spritzer"] = {
76149,
},
["Observe Gnaws"] = {
76745,
},
["Untersuchen"] = {
187307,
228933,
},
["Rockpool Rope Beam R"] = {
77455,
},
["Taxi to Thal'darah Overlook"] = {
77600,
},
["Teuflischer Einfluss"] = {
233482,
233994,
233995,
234402,
237733,
240368,
},
["Seil werfen"] = {
373068,
383055,
},
["Nemesis Crystal Red Glow Effect"] = {
77742,
},
["Nemesis Crystal Examination"] = {
77753,
},
["Rockpool Rope Beam L"] = {
79380,
},
["Rethiel's Bloom"] = {
79382,
},
["Bodycheck"] = {
127342,
},
["Barriere"] = {
1226439,
},
["Ongolongo - Chain Visual"] = {
79806,
79807,
},
["Zerquetschen"] = {
317175,
},
["Roter Nebel"] = {
302455,
},
["Blutschwall"] = {
269907,
},
["Feuer!"] = {
125611,
1214601,
1216521,
},
["Cosmetic Rope"] = {
81759,
87926,
},
["Update Phase Shift"] = {
384178,
},
["Gefroren"] = {
154817,
},
["Kampftraining"] = {
323071,
},
["[DND] Branching Death"] = {
84592,
},
["Raid Marker 1"] = {
84996,
},
["Raid Marker 2"] = {
84997,
},
["Raid Marker 3"] = {
84998,
},
["Raid Marker 4"] = {
84999,
},
["Raid Marker 5"] = {
85000,
},
["Harrison's Rope Beam"] = {
85051,
},
["Dust Explosion"] = {
133874,
138970,
},
["Harrison's Rope Beam 01"] = {
85316,
94020,
},
["Harrison's Rope Beam 02"] = {
85323,
94021,
},
["Fiona's Left Hand Rope"] = {
85610,
},
["Fiona's Right Hand Rope"] = {
85611,
},
["Observe Gnaws 02"] = {
86437,
},
["Einsammeln"] = {
314724,
361757,
},
["Gefangen"] = {
305926,
},
["Astralgestalt"] = {
296497,
},
["Kollabierender Stern"] = {
1244886,
},
["Holz"] = {
261665,
},
["[DNT] Cancel"] = {
1239921,
1240087,
1241607,
},
["Wirbelnde Klingen"] = {
105856,
},
["Ernten"] = {
1301139,
1301140,
},
["Machine Gun Impact"] = {
93479,
},
["Kampfbereit"] = {
210418,
287000,
427241,
},
["Hammer!"] = {
89442,
},
["Rostbergmöwe"] = {
90268,
},
["Gürteltierjunges"] = {
96452,
},
["Windtunnel"] = {
373173,
},
["Fuchswelpe"] = {
93698,
},
["Flammenwerferstrahl"] = {
91101,
},
["Verehren"] = {
91317,
},
["Abandon Vehicle"] = {
116559,
},
["Cosmetic - Multicolor Ghost Aura"] = {
93853,
},
["Camera Shake - Demon Creator"] = {
94157,
},
["Draenei beschwören"] = {
94400,
},
["Ride Vehicle"] = {
120059,
164314,
276783,
276788,
276789,
276796,
276799,
276801,
286660,
},
["Manatrank trinken"] = {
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
["Bwembas Hilfe"] = {
96613,
},
["Suchen"] = {
265602,
265608,
265609,
265611,
265612,
1226635,
},
["Giftentzug"] = {
1302078,
},
["Netz der Brennenden Klinge"] = {
96661,
},
["[ph] Bwemba Cleanse Serpent Poison Credit"] = {
97295,
},
["Aschenweberkokon"] = {
97503,
97535,
97539,
},
["Gefangenen Druiden des Hyjal beschwören"] = {
97518,
97986,
},
["Schattenwächter beschwören"] = {
97561,
},
["Ketten des Wächters"] = {
97586,
97994,
97996,
},
["Feuerpeitscher beschwören"] = {
98144,
98212,
98220,
98298,
},
["Stickranke beschwören"] = {
98217,
},
["Blutraserei"] = {
265069,
},
["Tarecgosa Immolation"] = {
98271,
98425,
},
["Avrilla beschwören"] = {
98299,
},
["Wiederbelebten Baum beschwören"] = {
98372,
},
["Essenz von Tarecgosa"] = {
100169,
},
["Kollabierender Fels"] = {
127256,
},
["Summon Burnt Tree Controller"] = {
99227,
},
["Hungrig"] = {
333726,
},
["Grom'gol Defender - Failed"] = {
99420,
},
["Glitzern"] = {
274744,
296259,
354839,
},
["Erlaubnis"] = {
306614,
306671,
306674,
},
["Test Spell"] = {
199342,
},
["Malfurions Saat"] = {
100490,
},
["Pracht der Natur"] = {
100494,
},
["Malfurions Gabe"] = {
100507,
},
["Samen des Wachenden Baumes beschwören"] = {
100510,
},
["Den Wachenden Samen pflanzen"] = {
100603,
},
["Rickets Rakete"] = {
100607,
},
["Grausige Trophäe"] = {
100776,
},
["Verwandeln"] = {
261830,
},
["Cosmetic Rope Beam"] = {
103109,
119901,
119959,
},
["An Windfur (Boss Fight summon)"] = {
103715,
},
["Strom des Frosts"] = {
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
["Elementarkraft"] = {
154458,
},
["Tanzender Stahl"] = {
272026,
},
["[DND] Spooky Ghost Aura"] = {
105202,
},
["Kiste öffnen"] = {
134337,
},
["Frightened Winds Offtime Aura"] = {
105678,
},
["Theramorestandarte"] = {
105690,
},
["Rocket Radio"] = {
105724,
},
["Sprung der Shado-Pan"] = {
115414,
115415,
115416,
},
["Verbeugung der Shado-Pan"] = {
106046,
106211,
119054,
119060,
},
["Anduin beschwören"] = {
106077,
113825,
133981,
133992,
135168,
},
["Hydrolanzenspritzer"] = {
106216,
},
["Parierhaltung"] = {
106844,
},
["Shan Jitong Kill Credit"] = {
106557,
},
["Wirbelnder Stahl"] = {
106699,
},
["Chi schleudern"] = {
106825,
},
["Trötenkröte"] = {
106845,
},
["AICast: Bottle Toad"] = {
106846,
},
["Sha-Verderbnis"] = {
127887,
},
["Pick a Player"] = {
107097,
},
["Energie entziehen"] = {
228342,
},
["The Golden Dream: Teleport"] = {
107972,
},
["Die Reißleine ziehen"] = {
108689,
},
["Spiegelbilder"] = {
109126,
118220,
},
["Placeholder"] = {
461147,
461148,
},
["Shado-pan Vanish"] = {
115410,
},
["Schnappen"] = {
142996,
},
["Sentinel Vision"] = {
110623,
},
["Klingen des Lichts"] = {
112955,
},
["Feuer frei!"] = {
111530,
},
["Reset Dog"] = {
111674,
},
["Schattenhaft"] = {
120767,
},
["Dämonisches Tor"] = {
130935,
207944,
210230,
},
["Ungerüstet"] = {
113969,
113970,
},
["Nach Gegnern suchen"] = {
113384,
},
["Geheul der Verzweiflung"] = {
113998,
},
["Arbeiten"] = {
255134,
},
["Ruf der Verzweiflung"] = {
114849,
},
["Daggin bezaubern"] = {
114894,
},
["Leichenhaufen"] = {
334182,
},
["Zorn der Natur"] = {
1245149,
},
["Player Farm - Plot 1 Harvest Cooldown"] = {
115641,
},
["Player Farm - Plot 2 Harvest Cooldown"] = {
115645,
},
["Moshpit"] = {
115674,
},
["Spirituelle Umklammerung"] = {
116158,
},
["Voodoopuppen"] = {
115999,
116000,
},
["Experienced Guide Despawn Trigger"] = {
116024,
},
["Despawn Experiended Guide"] = {
116025,
},
["Übergetreten"] = {
116161,
},
["Übertreten"] = {
116166,
116195,
},
["Geistertotem beschwören"] = {
116964,
},
["Am seidenen Faden"] = {
116227,
121475,
},
["Seele trennen"] = {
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
["Trollsprengstoff"] = {
116545,
},
["Trollansturm"] = {
116606,
116607,
},
["Festhalten"] = {
357003,
371801,
400210,
406852,
},
["Übergang in das Geisterreich"] = {
116827,
122180,
122181,
},
["In die Geisterwelt gezogen"] = {
117002,
},
["Spirituelle Anregung"] = {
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
["Schwache Seele"] = {
117723,
},
["Übertritt"] = {
117730,
},
["Summon Shadow Kick"] = {
117883,
117884,
},
["Troll Door Smasher Recoil"] = {
117985,
},
["Voodooschaden"] = {
118058,
118059,
},
["Teich der Harmonie"] = {
118369,
},
["Quest - Kiun-Lai Summit - Give Explosives"] = {
118245,
},
["Cosmetic - Red Ghost Aura"] = {
118265,
},
["Abbrechen"] = {
473419,
},
["Totem beschwören"] = {
118293,
118294,
118295,
118296,
},
["Endstation"] = {
118469,
},
["Cannoneer Spawn"] = {
118511,
},
["Giant Growth - 500%"] = {
118652,
141920,
},
["Activate a Clan Leader"] = {
119475,
},
["Entfesselter Zorn"] = {
354049,
},
["Initialize Clan Leaders Encounter"] = {
119501,
},
["Rivalisierenden Klan angreifen"] = {
119533,
},
["Chaos hervorrufen"] = {
119679,
},
["Tower Interact"] = {
119854,
},
["Quilen Pounce Targeting"] = {
119957,
},
["Wirbelnder Derwisch"] = {
119981,
119982,
120063,
},
["Furchtsam"] = {
218958,
},
["Staubexplosion"] = {
298776,
327169,
393856,
440704,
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
["Fass leeren"] = {
120448,
},
["Trockengelaufen"] = {
120450,
},
["Schockwellenziel auswählen"] = {
120499,
},
["Seelenrückkehr"] = {
120715,
},
["Drachengewehr der Shado-Pan"] = {
120964,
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
["Gesundheit kopieren"] = {
122074,
},
["Proc on Any Harmful Hit"] = {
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
["Abschwächung"] = {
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
123721,
123722,
127834,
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
["Schallschutz"] = {
122706,
122707,
},
["Kraft und Schwung"] = {
122713,
},
["Create Noise Cancelling Area Trigger"] = {
122731,
},
["Konvertieren"] = {
122740,
123119,
},
["Ausatmen"] = {
122761,
},
["Räuspern"] = {
122933,
},
["Schalldämpfer"] = {
122970,
},
["Mogu'shan Palace - Loot Jade Quilen"] = {
123206,
},
["Mogu'shan Palace - Achievement - Jade Quilen Looted"] = {
123207,
},
["Mogu'shan Palace - Achievement - Jade Quilen Summon"] = {
123208,
},
["Referee Aura"] = {
123209,
},
["Aktualisierung für Weltstatus"] = {
123210,
},
["Summon Jade Quilen for Looting"] = {
123224,
},
["Streit"] = {
123251,
123253,
},
["Ambush Quest Credit"] = {
123337,
},
["Cancel Aura"] = {
285941,
298547,
},
["Blutschläge"] = {
123421,
},
["Test"] = {
303089,
303094,
306308,
321184,
395073,
395384,
430146,
453805,
1213284,
1260213,
},
["Wirbelsturmrüstung"] = {
123491,
},
["Unsterbliche Hingabe"] = {
123502,
},
["Letzte Momente"] = {
123619,
},
["Eifriger Ansturm"] = {
123638,
},
["Summon Sonic Rings - Three Spokes"] = {
123719,
},
["Pheromone der Leidenschaft"] = {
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
191450,
},
["Mogu'shan Palace - Achievement - Jade Quilen - Success"] = {
124352,
},
["Sonic Pulse Visual"] = {
124668,
},
["Summon Sonic Pulse"] = {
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
["Zielen!"] = {
125609,
},
["Ruk-Ruks Rakete"] = {
125613,
},
["test"] = {
244059,
},
["Heart of Fear - Zor'lok - Achievement - Loot Bug"] = {
125784,
},
["Eifriger Parasit"] = {
125785,
},
["Auf Euch"] = {
125836,
},
["Affe im Gesicht!"] = {
125929,
},
["Artefakt aktivieren"] = {
126022,
},
["Schwelende Ruine"] = {
126287,
126296,
},
["Mantisflügel"] = {
127498,
},
["Teleport (DNT)"] = {
1259832,
1259834,
},
["Seitenschnitt"] = {
126887,
},
["Donnerndes Gebrüll"] = {
127254,
},
["Jadetreffer"] = {
127258,
},
["Jadestampfer"] = {
127259,
},
["Pick Shock Therapy Target"] = {
127279,
},
["Sha-Vortex"] = {
127336,
},
["Sha der Lanze"] = {
127339,
},
["Erzürnte Fixierung"] = {
127340,
},
["Gallelache"] = {
127343,
},
["Jemanden zum Heilen auswählen"] = {
127383,
},
["Mantiskäfig aufbrechen"] = {
127400,
},
["Urtümlicher Ruf"] = {
127414,
},
["Tür durchbrechen"] = {
127419,
127420,
127421,
},
["Echo von Zor'lok"] = {
127496,
},
["Echo"] = {
127545,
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
["Dröhnen"] = {
128053,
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
["[DNT]Paoquin Hollow - Zijin Hollowfly spawn spell"] = {
129011,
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
["Artilleriefeuer"] = {
130495,
130496,
},
["Sprung ins Getümmel"] = {
130528,
},
["Verletzt"] = {
168215,
},
["forcecast"] = {
130921,
},
["make the crane do something"] = {
130922,
},
["Dämonisches Tor (Teleport)"] = {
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
["Haibiss"] = {
131109,
223968,
},
["[DNT] Shark Attack"] = {
131111,
},
["Blutwahnsinnig"] = {
378063,
},
["Congealed Terror Visual"] = {
131348,
},
["Rot"] = {
131687,
},
["Staubnova"] = {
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
["Goblinischer Raketenbeschuss"] = {
133223,
},
["Schattenhaftes Unheil"] = {
133341,
},
["Placeholder Spell"] = {
133665,
133666,
133667,
133668,
133669,
},
["Schwermetall"] = {
448416,
},
["Splitterschuss"] = {
246158,
},
["Sarannha beschwören"] = {
135119,
135126,
135198,
135208,
},
["Avartu beschwören"] = {
135135,
},
["Ishi beschwören"] = {
135212,
135214,
},
["Wilde Ranke beschwören"] = {
135410,
},
["Brutaler Sturmangriff"] = {
135429,
},
["Update Phases"] = {
294488,
368681,
},
["Schlechter Atem"] = {
142994,
},
["Rauschende Winde"] = {
385154,
},
["Bern bezaubern"] = {
135641,
},
["Mishka bezaubern"] = {
135642,
},
["Sully bezaubern"] = {
135653,
},
["Großes Belobigungsabzeichen der Klaxxi"] = {
275036,
},
["Berthas Mörsersalve"] = {
135833,
},
["Portal nach Darnassus öffnen"] = {
135888,
},
["Segenswort: Strafe"] = {
135925,
},
["Entfesselte Macht"] = {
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
["Kromthar bezaubern"] = {
135968,
},
["Nieti bezaubern"] = {
136078,
},
["Kiryn bezaubern"] = {
136079,
},
["Shokia bezaubern"] = {
136080,
},
["QA Test - Push Loot - Force Mailer"] = {
136651,
},
["Basilisk beschwören"] = {
361074,
},
["Test Spell 2"] = {
256466,
},
["Cosmetic - Ghost Aura"] = {
137135,
137321,
137549,
137649,
151033,
},
["Kopfschmerz"] = {
1251622,
},
["Cosmetic - Buried Aura"] = {
137322,
},
["Passagiere skalieren"] = {
137324,
137325,
},
["Cosmetic - Turn Invisible"] = {
137358,
},
["Cosmetic - Soul Harvest"] = {
137383,
},
["Deaktivieren"] = {
292785,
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
["Schmiedefeuer"] = {
210347,
},
["Point of Light Visual"] = {
138725,
},
["Brilliant Light Visual"] = {
138807,
},
["Entdeckt!"] = {
168455,
},
["Cosmetic - Red Pool"] = {
139088,
180573,
},
["Blutpfütze"] = {
151080,
153018,
},
["Banner des Mantisreiches"] = {
139775,
},
["Hydragröße"] = {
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
["Steinspalter"] = {
140486,
},
["Portal zur Insel des Donners öffnen"] = {
140491,
140492,
},
["Glocke läuten"] = {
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
["Totem der Fernsicht"] = {
155101,
},
["Umherirren"] = {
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
["Verfluchte Würfel werfen"] = {
142061,
},
["Schutzschild"] = {
225399,
},
["Clear Dice Debuff"] = {
142467,
},
["Phönixfalkenatem"] = {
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
["Nachbeben"] = {
210712,
},
["Anvisiert"] = {
303152,
},
["Spawn Dragon Turtle Boss"] = {
144055,
},
["Stalker Clean-up Effect"] = {
144219,
},
["Obsidiankäfig"] = {
144603,
144621,
},
["[DND] Moon Moon Dance"] = {
144764,
},
["Ogerinspiration"] = {
145021,
},
["Launch Quest - Frostfire Ridge - Kill Guttra Wolfchew (JP3)"] = {
146579,
},
["Canhs Schatz"] = {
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
["Trophäe des Riesentöters"] = {
147753,
},
["Eid des Feuerhüters"] = {
148387,
},
["Teleport"] = {
150542,
279101,
280879,
280892,
280893,
288745,
303465,
332379,
333864,
356475,
356835,
358376,
368885,
369214,
1297332,
},
["Raketenangriff"] = {
283905,
298427,
298754,
298763,
302234,
302235,
456725,
},
["Glitzer"] = {
1237894,
},
["Türexplosion"] = {
148964,
},
["Pet Roar (Zao)"] = {
149281,
},
["Shadowmoon Valley - Foreling Forest - Free Drainei event - (Jp3)"] = {
149604,
},
["Flankieren"] = {
1311848,
1311849,
},
["Erde schleudern"] = {
150076,
},
["Flammen schleudern"] = {
150078,
},
["Blink"] = {
150429,
},
["Sprengkörper platzieren"] = {
156329,
156360,
156361,
156362,
156364,
},
["Stacheleberkrieger"] = {
150591,
150592,
150593,
},
["Rankennetz"] = {
150712,
},
["Leerenportal"] = {
261615,
1255858,
},
["Shrink Cast"] = {
150814,
},
["Shadowmoon Valley 6.0 - Iron Horde - Trigger Summon Scouts finale in the Iron Horde area (JP3)"] = {
150835,
},
["Graben"] = {
324216,
},
["Mod Scale 70-130%"] = {
151051,
},
["Frischer Kadaver"] = {
151064,
151121,
},
["Knochentrophäe"] = {
151073,
151078,
},
["Erschaffen"] = {
265296,
330539,
},
["Jagahari schließt sich an"] = {
151736,
},
["Jagahari Responds: Quest accepted Bully Beatdown (JP3)"] = {
151793,
},
["Jagahari Responds: Objective Completed- Spikey Shield (JP3)"] = {
151798,
},
["Kette ziehen"] = {
151806,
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
["Wühler schließt sich an"] = {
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
["Trophäe des Gronnjägers"] = {
152512,
},
["Y'kish Responds: Greatscar Intro- (JP3)"] = {
152554,
},
["Tracking Quest Complete - Greatscar Intro"] = {
152565,
},
["Schildexplosionstritt"] = {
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
["Todeswindungen"] = {
272796,
},
["Mod Scale 135-150%"] = {
152765,
},
["Mod Scale 65-80%"] = {
152790,
},
["Send Event"] = {
204322,
204323,
204325,
204326,
229505,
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
["Send Sah'rhee Spawn Event"] = {
152900,
},
["Bissattacke"] = {
152972,
},
["Dampfkraft"] = {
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
["Y'kish schließt sich der Gruppe an"] = {
153171,
},
["Cosmetic - Mini Dark Portal Shader"] = {
153219,
},
["Dark Portal Toy Summon Logic"] = {
153223,
},
["Weich"] = {
153270,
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
["Bewaffnet"] = {
291154,
291557,
},
["State Applicator"] = {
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
["Sklavenhalsband entfernen"] = {
155083,
},
["Bergbauvorräte zerstören"] = {
155218,
},
["Sprungansturm"] = {
190741,
},
["Abandon Quest"] = {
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
},
["Schwarzfelserz verbrauchen"] = {
155862,
},
["Borisari Quest Accept"] = {
155863,
},
["Mod Scale 10-30%"] = {
156328,
},
["Cosmetic"] = {
1249175,
},
["UNUSED"] = {
316431,
},
["Ritual abgeschlossen"] = {
158202,
},
["Flammenbinder verwandeln"] = {
158214,
},
["Send Event to Drek'Thar"] = {
158222,
},
["Cosmetic - Scary Ghost Form Aura"] = {
158254,
},
["Play Scene: End"] = {
158257,
},
["Allow Interact with Great Rylak"] = {
158359,
},
["Flammenwellen"] = {
424918,
},
["Jagd"] = {
202579,
},
["Rexxar wirft Goblin"] = {
159351,
},
["Cosmetic - 6.0 Invasion Ghost Form Aura"] = {
159471,
},
["Geisterschwinge freigeben"] = {
159553,
},
["Rexxars Horn"] = {
159559,
},
["Haratha freigeben"] = {
159578,
},
["Dreckige Ratten angenommen"] = {
159789,
},
["Accept Quest \"Downsizing the Darktide\""] = {
159941,
},
["Reißender Hieb"] = {
1227756,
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
["Follower 001"] = {
160471,
},
["Dummy Spell - Accept Plant the Flag"] = {
160611,
},
["Mod Scale 140%"] = {
160758,
},
["Shadowmoon Opening"] = {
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
["Kettenstrahl"] = {
226422,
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
["Schlammfrösche freigeben"] = {
162262,
},
["Katapulte markieren"] = {
162376,
},
["Mod Scale -50%"] = {
162428,
},
["Mod Scale -70%"] = {
162457,
},
["Trigger Multi Spells - Loola's Love Complete"] = {
162471,
},
["Garnison: Angelhütte"] = {
162524,
},
["Dummy- Bloom Trap"] = {
162987,
},
["Trigger Multi Spells - Paralyzed Herbalist"] = {
163115,
},
["Ritual Circle Credit A"] = {
163551,
},
["Genesaurierkampf starten"] = {
163579,
},
["Ritual Circle Credit B"] = {
163648,
},
["Ritual Circle Credit C"] = {
163649,
},
["Reverse Cast Launch NPC Pet Battle"] = {
163778,
},
["Einstürzendes Dach"] = {
163891,
},
["Shadows of Sketts: Complete"] = {
164046,
},
["Cancel Summons"] = {
164098,
},
["Feuerbombe platzieren"] = {
164385,
},
["Garnison: Mine"] = {
164500,
},
["Force Cast - Kill Credit - Baros Runs to Barracks"] = {
164562,
},
["Ponykanone"] = {
164607,
},
["Debug - Garrison - NPC Takes Break - Remove Break Aura"] = {
164748,
},
["Klauenwache von Terokkar beschwören"] = {
164875,
},
["Spielerwahl"] = {
305226,
},
["Garnison: Kräutergarten"] = {
165077,
},
["Mod Scale -20%"] = {
165091,
},
["Mit der Leere Zwiesprache halten"] = {
1248060,
},
["Spore zerstören"] = {
165990,
},
["Polymorph"] = {
166060,
181752,
185255,
246597,
255349,
255350,
259150,
},
["Nieti - Fahrzeug fahren"] = {
166064,
},
["Trigger Multi Spells- Summoned Rylak - Quest Accept - Q34354"] = {
166912,
},
["Schäbige Eisenmünzen"] = {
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
["Gerissenheit des Rylaks"] = {
167165,
},
["Stahlhaken"] = {
167252,
},
["Firefly Scene"] = {
167611,
},
["Macht"] = {
289670,
289671,
289752,
289758,
289763,
289764,
},
["Kakerlakenszene"] = {
168145,
},
["Truhe"] = {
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
["Ultraheftiger Energiehandschuh"] = {
168538,
},
["Start Converstion: Thorn vs Burning Blade Assassin 001"] = {
168585,
},
["Force Cast - Summon Burning Blade Assassin 003"] = {
168830,
},
["Trigger Multi Spells - Cancel Dummy Auras - Abandon Q36160 (Every Rose has its Thorn)"] = {
169055,
},
["Samenpfleger Tomen - Verkauf"] = {
169213,
},
["Die abenteuerlustige Desi und Pug"] = {
169353,
},
["Platzieren"] = {
411849,
},
["Spawn Check"] = {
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
["Maulwurfmaschine betreten"] = {
169974,
176641,
398460,
},
["Verschlingende Leere"] = {
1228182,
},
["Gespräch beginnen"] = {
1219014,
},
["Abandon Quest - Dirty Rats (Darktide Roost)"] = {
170768,
},
["Leerenatem"] = {
1283430,
},
["Die Leere"] = {
400659,
},
["[DND] Embedded Gold Icon"] = {
171242,
},
["Kuriertes Fortbewegungsmittel"] = {
171356,
},
["Das Auge von Aman'thul"] = {
171458,
},
["Schlachtzugmarkierung 6"] = {
171555,
},
["Schlachtzugmarkierung 7"] = {
171556,
},
["Schlachtzugmarkierung 8"] = {
171557,
},
["Leerenritual"] = {
1214717,
},
["Zu Boden geworfen"] = {
297911,
},
["Ausradieren"] = {
184592,
},
["Garrison Attack - Max Level Quest"] = {
172806,
},
["Roben - Field Cook - Conversation"] = {
173041,
},
["Elodor Elder Dinner - Conversation"] = {
173171,
},
["Aktivieren"] = {
291222,
411401,
422263,
1247306,
1247319,
1247321,
1263994,
1264474,
1266459,
1288951,
},
["Wiederherstellungstrank trinken"] = {
173848,
},
["Waygate Credit"] = {
173932,
},
["Bebende Stampede"] = {
174797,
},
["Unused"] = {
194092,
247820,
},
["Garrison - Reset Guard Race"] = {
174977,
},
["Tick"] = {
274430,
},
["Jewelcrafting Quest Reward Amounts"] = {
176844,
},
["Pfeife herstellen"] = {
177251,
177252,
177253,
177254,
177255,
177256,
},
["Camera Shake - Large"] = {
209055,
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
["Quest Complete - Tracking Quest - See Closed Chest - Horde - Garrison Attack"] = {
178136,
},
["Trigger Multi Spells - Accept Quest - The Stolen Heart"] = {
178146,
},
["Krabbe essen"] = {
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
["Geisterflammen"] = {
251131,
},
["Zorn des Aschenbringers"] = {
184323,
},
["Blinzelbooster"] = {
179823,
},
["Blutwoge"] = {
438824,
},
["Legionsinvasion"] = {
384666,
},
["Cosmetic - Bloody Ghost Aura"] = {
180576,
},
["Tracking Quest Complete- Aggramar's Vault"] = {
180896,
},
["Tracking Quest Cleared- Aggramar's Vault"] = {
180900,
},
["Flug zur Verheerten Küste"] = {
233134,
233518,
233953,
},
["Malfurion beschwören"] = {
181853,
},
["Elothir beschwören"] = {
181855,
},
["Kode Stahlklaue beschwören"] = {
181856,
},
["Summon Ysera Event Bunny"] = {
181857,
},
["Nyandra beschwören"] = {
181879,
},
["Testzauber"] = {
182100,
242495,
},
["Helyas Laterne zerstören"] = {
182107,
},
["An Guarm vorbeischleichen: Kvaldirverkleidung entfernen"] = {
182109,
},
["Teufelsraserei"] = {
237307,
},
["Cosmetic - Drum Stick Hand Visual"] = {
182278,
},
["Soul Searching: Force Cast - Clone Target"] = {
182586,
},
["Kniet vor Helya"] = {
182599,
},
["Magie aufzehren"] = {
182657,
},
["Licht"] = {
426766,
},
["Steinblutansturm"] = {
182871,
},
["Infektiöse Larven beschwören"] = {
183087,
},
["Ruf des Orkans"] = {
183065,
191761,
},
["Weltstatus auf Invasionstyp setzen"] = {
183215,
},
["Legionsportal beschwören"] = {
183217,
183340,
},
["Einheit der Legion erschaffen"] = {
183219,
},
["Sensor platzieren"] = {
183320,
190825,
},
["Teufelspirscher beschwören"] = {
208759,
},
["Nachtschatten sehen"] = {
183613,
},
["Verderbende Flammen"] = {
419903,
},
["Kill Credit - Quest:Knocking on Valhalla's Door"] = {
183687,
},
["Zufälligen Invasionsdämon beschwören (klein)"] = {
183770,
},
["Mod Scale -17 to -23%"] = {
183953,
},
["Flug nach Dalaran"] = {
212077,
},
["Seelenfänger"] = {
1290327,
1290627,
1290630,
},
["Soul Orb - Despawn"] = {
184509,
},
["Begleitertanz"] = {
184513,
},
["Pet Use"] = {
184514,
},
["Pet Special"] = {
184515,
},
["Despawn Area Trigger"] = {
184666,
},
["Fass"] = {
271182,
},
["ForceCast - Clone Demon Creator"] = {
184772,
},
["Mod Damage % Done +100% (All Magic Schools)"] = {
184868,
},
["7.0 Artifact Treasure - Altar - Prayer Master"] = {
184961,
},
["Force Cast - Kneel Before Helira"] = {
185211,
},
["Fel Wall Prop Breaking - Earth"] = {
185273,
},
["Seilstrahl"] = {
308574,
},
["Fel Wall Prop Breaking - Holy"] = {
185418,
190929,
},
["Teufelsberührt"] = {
1293510,
1293546,
},
["Phönix beschwören"] = {
361535,
361536,
},
["DEBUG - 25 Demon Points"] = {
186212,
},
["Mod Scale 50-150%"] = {
186243,
1264218,
},
["Tracking Quest - Complete Quest \"God King Intro\""] = {
186498,
},
["Lighting Storm - Aggramar's Vault \"Quest Accepted\""] = {
186670,
},
["Forcecast - Summon Hawk (Holder of Giant Eyes)"] = {
186784,
},
["Seilrutsche"] = {
363673,
363926,
},
["Zwiesprache halten"] = {
327943,
327944,
327945,
},
["Kill Credit - Cleansing the Fountain"] = {
187192,
},
["Garnison: Werft - Stufe 2"] = {
187787,
},
["Garnison: Werft - Stufe 3"] = {
187788,
},
["Xhul'horac Spawn Visual"] = {
187836,
},
["End Scene"] = {
239499,
},
["Klingensplitter"] = {
209718,
},
["Mod Scale 125%"] = {
188236,
},
["Sturmgewitteraufladung"] = {
188372,
},
["Hologramm von Rabenkrone beschwören"] = {
188412,
},
["Aura von 'Jarod beschwören' bannen"] = {
188509,
232600,
},
["Totem des Sturms - Feuersog"] = {
188653,
},
["Aufheben"] = {
383927,
386974,
},
["Schatzsuche"] = {
363925,
},
["Quest: Wiedervereinigung der Schattensangs - Maiev beschwören"] = {
188954,
},
["Quest: Wiedervereinigung der Schattensangs - Jarod beschwören"] = {
188955,
},
["Verbesserte Logistik"] = {
189189,
},
["De-Generierung"] = {
189427,
},
["Wird nicht vom Explosivspeer anvisiert"] = {
189496,
189765,
},
["Erdwoge"] = {
189797,
},
["Himmelssprung"] = {
231166,
},
["Zur Werft teleportieren"] = {
189842,
189843,
},
["Vignette (Die Wildnis erhebt sich) - Stärkungszauber erhalten"] = {
189866,
},
["Standing Beside Train [INTERNAL ONLY]"] = {
189954,
},
["Mit Schildkröte anfreunden"] = {
190210,
},
["Psi-Schockwelle"] = {
190764,
},
["The Blades of the Fallen Prince Scene End"] = {
190794,
},
["Fauststoß der Drogbar"] = {
190980,
},
["Schlotternächte aktivieren"] = {
191036,
},
["Winterhauchfest aktivieren"] = {
191040,
},
["Festtage deaktivieren"] = {
191041,
},
["Giant Growth - 200%"] = {
191749,
},
["Mod Scale 200%"] = {
191779,
},
["7.0 Dalaran - Angry Dog"] = {
191828,
},
["Zobelkralle erschaffen"] = {
192045,
},
["Eintopf rühren"] = {
192176,
},
["Helyas Dominanz"] = {
192395,
},
["Cancel Aura - Holding Charon's Key"] = {
192685,
},
["Meisterschlag"] = {
192967,
},
["Thalyssra ermächtigen"] = {
193045,
},
["Silgryn nähren"] = {
193130,
},
["Silgryn ermächtigen"] = {
193133,
},
["What spell number are we on?"] = {
193181,
},
["Template - Cone AoE Weapon % Damage"] = {
193343,
},
["Nightmare Flight Test"] = {
193517,
},
["Mount Vehicle"] = {
193555,
},
["Römms!"] = {
193697,
},
["Mod Scale -80%"] = {
194145,
},
["Interdimensionaler Spiegel"] = {
194292,
},
["Krähenfüße"] = {
1315057,
},
["Arkanes Konstrukt reaktivieren"] = {
194290,
},
["Durchfluten"] = {
332921,
},
["Murky Slime Start"] = {
194394,
},
["Saylannas Infusion entfernen"] = {
194422,
},
["Leyaffinität entfernen"] = {
194542,
},
["Mana Siphon Controller"] = {
194870,
},
["Aufziehender Sturm"] = {
376117,
},
["Leylichtbinder - Rot"] = {
195384,
},
["Leylichtbinder - Orange"] = {
195385,
},
["Entschärfte Schatztruhenfalle"] = {
195492,
},
["Entschärfte Schatztruhe"] = {
195641,
},
["Nächste Schatztruhe"] = {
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
["Letzte Schatztruhe"] = {
195680,
},
["Doppelsprung"] = {
205354,
},
["Portalexplosion"] = {
196084,
},
["Läuternde Macht"] = {
318465,
},
["Taschenfreund verbrauchen"] = {
196089,
},
["Kontrolle übernehmen"] = {
203438,
},
["Beschwörungseffekt"] = {
199249,
},
["Mod Scale 85-100%"] = {
196285,
},
["Starlight Focus Visual"] = {
196527,
},
["Khadgars Zauberstab"] = {
196952,
},
["CSA Test Spell"] = {
197320,
},
["Stürmisches Wetter"] = {
197420,
200699,
},
["Einmannarmee"] = {
333672,
},
["Aufgewühltes Wasser"] = {
358298,
},
["Fokussierter Gegenzauber"] = {
197913,
},
["Intro Conversation"] = {
198227,
216102,
},
["Ping Vorgos For Liftoff"] = {
198746,
},
["Flug nach Sturmheim"] = {
207807,
},
["Reaves-Modul: Wurmlochgeneratormodus"] = {
200161,
},
["Reaves-Modul: Reparaturmodus"] = {
200158,
},
["Reaves-Modul: Feuerwerkmodus"] = {
200160,
},
["Reaves-Modul: Snackautomatmodus"] = {
200157,
},
["Reaves-Modul: Blingmodus"] = {
200155,
},
["Reaves-Modul: Gesteuerter Kampfmodus"] = {
200162,
},
["Arkane Rune"] = {
254082,
},
["Larry Temp"] = {
199995,
},
["Feuerwerkmodus"] = {
367411,
},
["Snackautomatmodus"] = {
367415,
},
["Blingmodus"] = {
367412,
},
["Collect Credit: Animal Bits"] = {
200563,
},
["Weapon Trail Test"] = {
200577,
},
["Mit Ardonu sprechen"] = {
200581,
},
["Spider Scene"] = {
200735,
},
["Dummy Interact Initiate- Nightfallen Valendrel"] = {
200890,
},
["Flag Tracking Quest: Dorion Fed"] = {
201068,
},
["Boost 2.0 [Mage] - Area Trigger - Short Cooldowns"] = {
230771,
},
["Boost 2.0 - SendEvent - Enable Area trigger"] = {
201083,
},
["Leerensicht"] = {
302419,
},
["Oculeth ermächtigen"] = {
201451,
},
["Piratenjubel"] = {
201461,
},
["Klinge des Schwarzen Imperiums"] = {
285297,
291288,
},
["Cancel Aura - Headgun Goggles"] = {
201982,
},
["Kill Credit: Toryl Found"] = {
202186,
},
["Astrale Vereinigung"] = {
450599,
},
["Boost 2.0 - Teleport Into Dungeon"] = {
202392,
},
["Mod Scale 150%"] = {
202427,
},
["Toryl Random Lines Event"] = {
202547,
},
["Boost 2.0 - SendEvent - Spawn Wave 2"] = {
203010,
},
["Boost 2.0 - SendEvent - Spawn Wave 3"] = {
203012,
},
["Boost 2.0 - SendEvent - Spawn Wave 4"] = {
203013,
},
["Tückische Klauen"] = {
203242,
},
["Dummy Manafiend Interact"] = {
203347,
},
["Mal bannen"] = {
471499,
},
["Manafokussierer verschwinden lassen"] = {
203572,
},
["Vergiftete Äpfel"] = {
203573,
},
["Rasche Frühlingsreife"] = {
428937,
},
["Illusionen bannen"] = {
203887,
217756,
},
["Aufspüren"] = {
203759,
},
["Passagier in der Kanone von Jandvik auswerfen"] = {
203781,
},
["Despawn Dummy"] = {
203841,
},
["Meister der Bürger von Jandvik beschwören"] = {
203908,
},
["Arenateleport"] = {
203911,
},
["Meister der Krieger von Jandvik beschwören"] = {
203934,
},
["Outro Conversation"] = {
212419,
216104,
216742,
},
["_JKL - push action set to player"] = {
204038,
},
["Trigger Brandolf Comment"] = {
204055,
},
["Valtrois ermächtigen"] = {
204178,
},
["Balliste demontieren"] = {
204214,
},
["Event - Spawn Portals"] = {
204249,
},
["Aquatische Affinität"] = {
204388,
},
["Zusammenkunft der Natur"] = {
204542,
},
["Fallenrune erschaffen"] = {
204575,
},
["Dummy Ping"] = {
204721,
},
["Zyklon"] = {
1327112,
},
["KI-Zauber"] = {
342225,
342567,
},
["_JKL - Multiple Resource Type"] = {
205019,
},
["Halsreif der Dominanz"] = {
205061,
},
["Zur Volltrefferhütte fliegen"] = {
205366,
},
["Steuern"] = {
385340,
},
["Stärkungszauber des Aspiranten entfernen"] = {
205586,
},
["Balliste repariert"] = {
205837,
},
["Ballista Spawn Effect"] = {
205845,
},
["TEST Missile IMPACT"] = {
205889,
},
["Selbsttätige Pulverfassexplosion"] = {
206205,
},
["Remove Powder Keg Aura"] = {
206217,
},
["Verderbende Verwüstung"] = {
206362,
},
["Quest Credit: Derelict Powder Keg"] = {
206568,
},
["Clear Tracking Quest: Where's Our Wine?"] = {
206606,
},
["Flag Tracking Quest: Where's Our Wine?"] = {
206670,
},
["'Heiliger Zorn' kanalisieren"] = {
207099,
},
["Teleport: Turm der Violetten Zitadelle (unten) - Totenwinde"] = {
207371,
},
["Teleport: Turm der Violetten Zitadelle (oben) - Totenwinde"] = {
207374,
},
["Harpunenschlag"] = {
207500,
},
["Aufräumen"] = {
1240460,
},
["Sterbend"] = {
436198,
},
["Malfurion Kill Credit"] = {
208446,
},
["Wille der Natur"] = {
208707,
},
["Blutige Raserei"] = {
209037,
},
["Entmutigt"] = {
460927,
},
["Periodic Skeleton Summon 2"] = {
209557,
},
["Teleport nach Ulduar"] = {
292589,
},
["Deaktiviert"] = {
241358,
247196,
},
["Unvorbereitet"] = {
210421,
},
["Klingenschwinge"] = {
210553,
},
["Flug zum Tempel der Stürme"] = {
211653,
},
["Braumeisterausrüstung"] = {
211973,
},
["Leerenphantom beschwören"] = {
212870,
},
["Haustierbett"] = {
299578,
},
["Maskerade entfernen"] = {
213462,
226740,
},
["Conversation"] = {
278238,
281693,
281697,
1229004,
},
["Arkane Monstrosität beschwören"] = {
213885,
},
["Translokation"] = {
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
["Elch reiten"] = {
214322,
},
["Mod Scale 90-110%"] = {
214567,
},
["Teufelsgriff und Teleportation"] = {
214719,
},
["Sturmwind betreten"] = {
214723,
},
["Quest annehmen: Die Bürde des Talwandlers"] = {
215021,
},
["Boost 2.0 - Creatre - Pyroblast Caster - Spawn Actions"] = {
215305,
},
["Die Violette Festung betreten"] = {
215687,
},
["Aura abbrechen"] = {
243156,
1231769,
},
["_JKL - Aciton Set Focus Bug"] = {
215998,
},
["Sengende Auflösung"] = {
216227,
},
["Bis zum Ende"] = {
216293,
},
["Schändliche Entweihung"] = {
216408,
},
["Thistleleaf Cluster Guard - Conversation"] = {
217293,
},
["Stomp Fruit Success Dialog Trigger"] = {
217506,
223158,
},
["Weinkarawaneneskorte beschwören"] = {
218159,
},
["Further Training: Kill Credit"] = {
218179,
218180,
218181,
},
["Haken brechen"] = {
219203,
},
["Cosmetic - Water Splash on Landing Interrupt 02 - Splash"] = {
220362,
},
["Straßensauschuss"] = {
221027,
},
["Straßensau Ult"] = {
221032,
},
["Grimms Schuss"] = {
221076,
},
["Wiederherstellen"] = {
339329,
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
343959,
344099,
},
["Quest annehmen: Zeit der Veränderung"] = {
221339,
},
["Hargals Axt des Klingensturms"] = {
222331,
},
["In das Gjallarhorn stoßen"] = {
222701,
},
["Den Netherlichttempel betreten"] = {
222727,
},
["Mod Scale 175%"] = {
222912,
242845,
},
["Quest abbrechen"] = {
398160,
398163,
398164,
398165,
398166,
},
["Elekk nehmen"] = {
224398,
},
["Raptor nehmen"] = {
224402,
},
["Murloc nehmen"] = {
225687,
},
["Joels Transportport"] = {
226065,
},
["Leyinfusion, Deckung"] = {
226147,
},
["Zusammenstoßen"] = {
463316,
},
["Manastrahl"] = {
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
["Blase"] = {
258478,
429437,
},
["Arcane Dissolve In"] = {
1278930,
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
["Bootsfahrt"] = {
229061,
},
["Wütende Verdorrte beschwören"] = {
229158,
229203,
},
["Teleport - Cloud Puzzle"] = {
229462,
},
["Camera Shake Test"] = {
229873,
},
["Kameraschütteltest"] = {
229874,
},
["Fliegt zur Rabenwehr"] = {
229879,
},
["Check for Active Shield"] = {
230004,
230053,
},
["Teufelsverschlingung"] = {
230008,
},
["Time Check"] = {
230010,
},
["Teufelspanzerung"] = {
230289,
},
[""] = {
230508,
414785,
269039,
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
["Gebietsauslöser des Teufelsfeuers"] = {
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
["Hungernde Verdorrte beschwören"] = {
230840,
230841,
},
["Area Trigger Visual - Twilight's Hammer Vertical Portal Persistent"] = {
231276,
},
["Elisandeteleport"] = {
231470,
},
["Schneesalve"] = {
231487,
},
["Befragen"] = {
295816,
295826,
295827,
},
["Teufelsnebel"] = {
240907,
},
["Kleine Zeitelementare beschwören"] = {
232193,
232194,
},
["D'Bynn"] = {
233541,
236560,
},
["Ermächtigt"] = {
1301201,
},
["Bootfahren"] = {
1261691,
},
["Ordenshalle wählen"] = {
234552,
},
["Knochenstachelfalle"] = {
244908,
},
["Taxi"] = {
337456,
397463,
},
["Schattenkuppel"] = {
235294,
},
["Fliegende Flucht"] = {
235540,
},
["Sturzflug auf die Erde"] = {
235741,
},
["Teufelsverderbt"] = {
236137,
239088,
239444,
},
["Sonnenhäscher"] = {
236182,
},
["~Kriecherlager - alle getötet"] = {
236267,
},
["Welle der Dunkelheit"] = {
334187,
},
["Cosmetic - Army of the Dead - 2 - Periodic Effect"] = {
236570,
},
["Gold"] = {
384520,
},
["Beenden"] = {
1285472,
},
["Drake Barrier Visual"] = {
237248,
},
["Außer Rand und Band"] = {
237357,
},
["Planarriss"] = {
237370,
},
["Cosmetic - Red Ghost Aura State"] = {
237904,
},
["7.2 Broken Shore: zto - Drogbar Fists (RKS)"] = {
238426,
},
["Horse Race Portal Visual"] = {
238525,
},
["Doug test - new spell for visuals"] = {
238632,
},
["Teufelsessenzaufwertung"] = {
239139,
239140,
239141,
},
["Abklingzeit der Kampagne"] = {
239972,
},
["Broken Shore - Cosmetic - Army of the Dead - 2 - Periodic Effect"] = {
240011,
},
["~Enter Broken Shore Scenario"] = {
240156,
},
["~Blinding Rage - Light Fog"] = {
240241,
},
["~Blinding Rage - Medium Fog"] = {
240242,
},
["~Blinding Rage - Heavy Fog"] = {
240243,
},
["Cosmetic - Vision Orb State"] = {
240392,
},
["AI Gulch"] = {
240424,
},
["Monstrosität beschwören"] = {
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
["Großes Spalten"] = {
241179,
},
["Rekonstitutionsmatrix aktivieren"] = {
241512,
},
["Mod Scale -40% to -60%"] = {
241643,
},
["_JKL - Search Test word1word2"] = {
241707,
},
["Cosmetic - Nightmare State"] = {
241782,
245004,
},
["Gewissenslast"] = {
424856,
},
["Schatten bannen"] = {
242695,
},
["~Zonenauswahl in Kul Tiras"] = {
242771,
},
["Get Wyrmtongue's Cache Key DNT"] = {
243198,
},
["~Mogurune, visuell"] = {
243633,
250621,
},
["Spawn Bunny"] = {
243850,
},
["Pterrordax"] = {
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
["Terrorhorn"] = {
243944,
},
["Zauber erlernen"] = {
435312,
},
["_JKL - Copy in place example"] = {
244409,
},
["Verstärkte Tentakel beschwören"] = {
245037,
},
["Deckungszauber"] = {
296427,
},
["Camera: Test - IGC"] = {
245732,
},
["Inkrot Transmog Test Spell"] = {
245755,
},
["Dunkle Verschiebung"] = {
245789,
},
["Munition laden"] = {
246201,
246311,
},
["Schrecken Uroks"] = {
246275,
},
["Flame State"] = {
246496,
},
["Gehen"] = {
398149,
},
["Send Event: Meet Velen Complete"] = {
247385,
},
["Randalls Boot"] = {
247435,
},
["Räucherwerk platzieren"] = {
247502,
},
["Beschwörung abbrechen"] = {
365589,
},
["Eisen"] = {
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
["Schiff verlassen"] = {
249568,
},
["Fel State"] = {
249595,
},
["Voidstream Visual"] = {
250522,
},
["Belebte Sphäre"] = {
250716,
255731,
},
["Shadow Pounce Achievement Effect"] = {
250747,
},
["~Leerenkugel visuell~"] = {
250809,
},
["Läuternde Flamme"] = {
286467,
},
["Finns Fläschchen"] = {
251027,
},
["Uroks Gebietsauslöser"] = {
251629,
},
["Zauber zurücksetzen"] = {
251720,
},
["Alchemistische Infusion"] = {
252927,
},
["Legionsbombardierung"] = {
255713,
257364,
},
["Erwacht"] = {
392453,
},
["Segen der Rechtschaffenen"] = {
254210,
},
["Ju'ngo, Gebietsauslöser"] = {
254357,
},
["Dunkelheit entfesseln"] = {
474519,
},
["T'paartos befreien"] = {
254817,
},
["Larry VFX Test"] = {
255507,
},
["Blitzstrom"] = {
444057,
},
["Sandstürmerexplosion"] = {
255698,
},
["7.3.5 Nightborne - Void Creep Trail (RKS)"] = {
255704,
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
["Azeritinfusion"] = {
275806,
275812,
275819,
},
["Emporstoßen"] = {
273615,
},
["Nach Atal'Dazar teleportieren"] = {
257700,
},
["Nach Freihafen teleportieren"] = {
257701,
},
["Hexenkanalisierung"] = {
266050,
},
["Zum Sonnenbrunnenportal teleportieren"] = {
257999,
},
["Talanjis Zorn"] = {
258066,
},
["Generisch - Dämonenerschaffer, volle Heilung"] = {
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
["Port to End Scene Location"] = {
258348,
},
["Rüstungsfetzen"] = {
261713,
},
["Nekrotische Explosion"] = {
315907,
},
["Kanalisationsfalle"] = {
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
["Blitzaufladung"] = {
434466,
},
["Tödliche Kugel"] = {
259162,
},
["Client Scene Start (DNT)"] = {
259564,
},
["Endlose Fäule"] = {
273056,
},
["Start Personal Phase (DNT)"] = {
259685,
},
["Vollständig gesättigt"] = {
259953,
},
["Larve vernichten"] = {
260418,
},
["Helfen"] = {
410174,
},
["Skalierungsmodifikator 130%"] = {
260742,
},
["Goblintrupp, zum Angriff!"] = {
261223,
},
["Minenlore fahren"] = {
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
["Silithidenansturm"] = {
261959,
},
["Köder im Wasser"] = {
262003,
},
["JKL - Overwrite test"] = {
262437,
},
["Flugzeuggeräusch bei Versorgungsgüterabwurf"] = {
262457,
},
["_JKL - Revert Test"] = {
262533,
},
["Schwebende Schriftrolle"] = {
263241,
},
["Feuerstockeinschlag"] = {
263403,
},
["Seelenschutzzauber"] = {
310588,
},
["Avatar der Wüste"] = {
263633,
263851,
},
["Müll erschaffen"] = {
263753,
},
["Waldmurmeltier"] = {
263897,
},
["Eingewebten Holzfäller beschwören"] = {
263955,
},
["Azeritverstärkt"] = {
275765,
295050,
296706,
302866,
},
["Ablenkung platzieren"] = {
264310,
},
["Irrwischcredit"] = {
264366,
},
["Offensiver Zauber"] = {
264429,
},
["Cleanup Enraging Vapors"] = {
264873,
},
["Trank brauen"] = {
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
["Metallschrott beschwören"] = {
266078,
},
["Ketten zerbrechen"] = {
266160,
266300,
272393,
272396,
272398,
272399,
},
["Azeritabsorbierung"] = {
278126,
284976,
284978,
},
["Statue umgeworfen"] = {
266987,
},
["Fallen lassen"] = {
361520,
363134,
363158,
391985,
393390,
},
["Vorriks Zorn"] = {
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
["Fungumantentod"] = {
267654,
},
["Tilgende Läuterung"] = {
269057,
},
["Cleanup Water Bucket"] = {
268390,
},
["Bei Karawane mitfahren"] = {
268492,
},
["_JKL - Spawn Spell Test"] = {
268760,
},
["Wirbelnder Strom"] = {
268768,
},
["_BUG - Revert Across Schemas With Clobber"] = {
268964,
},
["Flug zum Altar der Fäulnis"] = {
269323,
},
["Dazars Gesundheitsprozentsatz"] = {
269563,
},
["Azeritexplosion"] = {
283405,
},
["Blutwelle"] = {
462268,
},
["Meeresstängelstrunk"] = {
270011,
},
["Mit Wagen fahren"] = {
270229,
},
["Geistergeschoss"] = {
270476,
},
["Freundlichen Trollgeist erschaffen"] = {
270691,
},
["Akundas Biss (aufgeladen)"] = {
270885,
},
["Zusätzliche Gegner auf Schwierigkeitsgrad 'Mythisch' beschwören"] = {
271099,
},
["Seeminenketten zerstören"] = {
271535,
},
["Aktion 4"] = {
271825,
},
["Aktion 5"] = {
271826,
},
["Mod Scale -23%"] = {
272359,
},
["Überkopfangriff"] = {
403787,
},
["Haihappens Schale aufgenommen"] = {
272722,
},
["Haihappens Futter aufgenommen"] = {
272725,
},
["Janis Herausforderung fehlgeschlagen"] = {
273156,
},
["Das Messer drehen"] = {
285436,
},
["Ping Nathanos"] = {
285245,
},
["_JKL - Stamp Test"] = {
273989,
},
["Leckerli-zu-Leckerli-Sprung"] = {
274078,
},
["Siege Trigger"] = {
274114,
279613,
},
["Ungezügelte Raserei"] = {
274240,
},
["Zul Phase Transition DJ Entry"] = {
274401,
},
["Tack"] = {
274431,
},
["Ferndeaktivierungsprotokoll"] = {
274616,
},
["Ungeweihtes Sturmsilbererz sammeln"] = {
274691,
},
["P3 Transition Visual"] = {
275151,
275152,
275153,
},
["Opfergabe der Leere"] = {
275213,
},
["Schädel erschaffen"] = {
276065,
334787,
},
["Generic Ping to Self"] = {
276818,
336798,
},
["Belastung"] = {
277034,
},
["Belastung entfernen"] = {
277268,
},
["Schwall des Lebens"] = {
286276,
},
["Schleier des Arkanisten"] = {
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
281118,
},
["Erstes Fragment gefunden"] = {
279021,
},
["Zweites Fragment gefunden"] = {
279022,
},
["Drittes Fragment gefunden"] = {
279023,
},
["Viertes Fragment gefunden"] = {
279024,
},
["Phasing"] = {
279125,
279126,
279127,
279128,
},
["Geißel von Zem'lan"] = {
279237,
},
["Champion der Vulpera"] = {
279238,
},
["Dünenreiter"] = {
279239,
279240,
279241,
279242,
},
["Aus dem Leben eines Loas"] = {
279257,
},
["Tauchbartour"] = {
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
["Herz von Azeroth verstärken"] = {
279991,
280026,
280029,
284183,
},
["Firelands Lava Visual DNT"] = {
280090,
},
["Gegenstandsstufe des Herzens von Azeroth erhöhen"] = {
295717,
},
["Verfolgungsmarkierung"] = {
1260255,
},
["Ping Summons - Abandon Bombing Run"] = {
280836,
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
["Portal Effect: Dazar'alor"] = {
283546,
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
["Köder der hundert Klafter"] = {
281953,
},
["Erics Test"] = {
282000,
},
["Dreizack der Tiefsee"] = {
283088,
},
["Cleanup Smoke Bombs"] = {
282335,
},
["Erfindet!"] = {
282591,
},
["Ozeanrelikt finden"] = {
282698,
282712,
282714,
},
["Trümmer animieren"] = {
282767,
},
["Our War Continues Kill Credit"] = {
282948,
},
["Brief übergeben"] = {
282950,
},
["Portal Effect: Suramar Jeweled Estate"] = {
283001,
},
["Portal Effect: Northrend Bronze Dragonshrine"] = {
283081,
},
["Dreizackkopfstück"] = {
284416,
},
["Dreizackschaft"] = {
284417,
},
["Verlassen"] = {
460640,
472431,
1217012,
},
["Fokussierte Azeritexplosion"] = {
283224,
},
["frost nova cosmetic"] = {
283589,
},
["Aufrechterhaltene Beschwörungen entfernen"] = {
283605,
},
["Leerenstein gefunden"] = {
283669,
},
["Paint Sprayers - Green"] = {
284248,
},
["Xal'atath, Klinge des Schwarzen Imperiums"] = {
284289,
},
["Akundas Worte"] = {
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
["Bolzenspucker"] = {
292692,
297952,
},
["Sonnenbollwerk"] = {
284547,
},
["Arcane Teleport Beacon"] = {
284612,
284617,
284619,
},
["A'lars Flammen"] = {
284638,
284640,
},
["A'lar beschwören"] = {
284648,
},
["Ping Sira"] = {
284677,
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
["Xal'atath platzieren"] = {
285862,
},
["Starboard Boarding Party Spawn"] = {
286470,
},
["Verwandte Seelen"] = {
286488,
},
["Ritt auf der Rakete"] = {
286860,
},
["Bomberstart"] = {
286863,
},
["Fahrt in Pozziks Bomber"] = {
286926,
},
["Teleport zum Flugzeugträger"] = {
286952,
},
["Autopilot"] = {
286964,
313079,
},
["Out of Bounds! (Teleport)"] = {
286966,
},
["Out of Bounds (Warning)"] = {
286968,
},
["Out of Bounds! (Periodic - Warning)"] = {
286969,
344602,
344631,
344649,
},
["Cancel: On Autopilot"] = {
286972,
},
["Pozzik's Bomber Visuals"] = {
287002,
},
["Cancel: Ready To Fight"] = {
287011,
},
["Gyrocopter Pilot - Male 01"] = {
287035,
305608,
},
["Grong reiten"] = {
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
["Seuchengasexplosion"] = {
287236,
},
["Tiki Army - Ride Aura (Ritual)"] = {
287326,
},
["Teleport in die Hallen des Steins"] = {
288106,
},
["Doomsoul - Ride Aura"] = {
288446,
},
["Doomsoul Visuals"] = {
288480,
},
["Lichtbeschuss"] = {
312633,
},
["Doomsoul Visuals (Ritual)"] = {
288489,
},
["Beute schieben"] = {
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
["Xal'atath erweckt"] = {
289161,
},
["[DNT] - Flavor Spell 9"] = {
303150,
},
["Lichtkäfig"] = {
289747,
},
["Zuldazar Reuse Spell 06"] = {
289795,
},
["Schildprotokoll"] = {
289817,
},
["Schnellfeuer!"] = {
289845,
},
["Elitepilot von Gnomeregan"] = {
290039,
},
["Abandon Quest (No Teleport)"] = {
290153,
},
["Kampfbotstörer"] = {
290465,
},
["Uralte Schreinbeschwörung"] = {
290503,
},
["Uraltes Machtpartikel"] = {
290518,
},
["Blitzschocker 5000"] = {
290592,
290628,
296296,
},
["Instabile Wumme"] = {
290651,
293083,
},
["Waffe 4"] = {
290612,
},
["Botneuauflader"] = {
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
["Orckampf zurücksetzen"] = {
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
["Apply 1 Parts < 10"] = {
290877,
},
["Apply 10 Parts (Spawn)"] = {
290893,
},
["Apply 10 Parts (Restock)"] = {
290894,
},
["Jenkins' Kampf zurücksetzen"] = {
290914,
},
["[DNT] Cancel Vehicle"] = {
422607,
},
["3 Ersatzteile erschaffen"] = {
291195,
},
["8.1.5 Magni - Open Sesame"] = {
291199,
},
["8.1.5 Magni - Activate Consoles"] = {
291206,
},
["Amboss gewähren"] = {
291312,
},
["Goldhaufen"] = {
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
["Konsolenaktivierungsreaktion"] = {
292265,
},
["Brush With Death - Trial Canceled"] = {
292276,
},
["Teilchenbeschleuniger"] = {
292366,
297944,
},
["Start Conversation: Zandalari Start Accept"] = {
292535,
},
["Destroy Items (DNT)"] = {
292656,
},
["Rickets Speziallieferung"] = {
293066,
293069,
466453,
},
["Geistige Gesundheit verloren"] = {
292681,
},
["Cleanup Migration"] = {
292812,
},
["Portal Effect: Fate's End"] = {
292834,
},
["Kill Credit - Drum of the Maelstrom"] = {
292959,
},
["[DNT] Flag Tracking Quest"] = {
367037,
406027,
},
["Spieler Bälge geben"] = {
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
["Verdammnisplatte"] = {
293867,
},
["Glevehr"] = {
294108,
},
["Farbfleck"] = {
294205,
295370,
},
["Batterieentladung prüfen"] = {
294233,
},
["Sicherheitsturm aktivieren"] = {
294235,
},
["\"The Stuff Dreams Are Made Of\" Clean Up"] = {
294586,
},
["Verbündete gerufen"] = {
294851,
},
["Auf der Flucht"] = {
294974,
},
["Fluchtblockade"] = {
294975,
},
["Das Tiegelende"] = {
294997,
},
["Nullifizierertransportrelais"] = {
295207,
},
["Müll werfen"] = {
324150,
},
["Phantomschmerz"] = {
295527,
},
["Cancel Golem Ritual Aura (DNT)"] = {
295468,
},
["~Mod Scale -20%"] = {
295566,
},
["Truhen debuggen"] = {
295631,
},
["Summon Bag of Cloth (DNT)"] = {
295880,
},
["Transportmittel benutzen"] = {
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
["Dunkler Impuls"] = {
437476,
},
["Totem reinigen"] = {
296265,
},
["Krabbe beschwören"] = {
361043,
373504,
},
["~Greasemonkey Skysneaker Ride"] = {
296463,
},
["Korallenstruktur"] = {
299689,
},
["Cancel Cleansing Shards Aura"] = {
296618,
},
["Teslaspulenverteidigungssystem"] = {
296731,
},
["Gegenstandsaufwertung"] = {
296758,
297032,
306008,
306011,
306012,
},
["Niuzao beschwören"] = {
296818,
},
["Geht an einen anderen Ort"] = {
297011,
},
["Energiekernbauplan erschaffen"] = {
297068,
},
["Donnerexplosion"] = {
297457,
},
["Intensive Flammen"] = {
297539,
},
["Cast Ice [DNT]"] = {
297583,
},
["Aufrechterhalten der Beschwörungen abbrechen"] = {
298091,
},
["~Untalent Raid"] = {
298243,
},
["~Symmetry Ride"] = {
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
["Sprühfarbe - Orange"] = {
298469,
},
["Sprühfarbe - Blau"] = {
298471,
},
["Müllwurfeinschlag"] = {
298483,
},
["Katapult zerstören"] = {
298501,
},
["Save Baine Credit [DNT]"] = {
298638,
},
["Ätzende Eruption"] = {
462555,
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
["Prügelpanzer"] = {
299209,
},
["Vision der Leere"] = {
299218,
299227,
299278,
},
["Cosmetic - Void Conduit Influence"] = {
299244,
},
["Krokodil"] = {
299618,
},
["Nefarian"] = {
299660,
},
["Wellentanz"] = {
299826,
},
["Großer Platscher"] = {
458166,
},
["[DNT] Credit - Objective Complete"] = {
315449,
},
["Ohren aufsperren"] = {
299908,
},
["Belagerung"] = {
302450,
},
["Luftgefüllte Blase"] = {
299997,
},
["Kandelaber"] = {
300093,
},
["Animafluss"] = {
300112,
},
["Taxipfad folgen"] = {
300246,
301203,
},
["[DNT] Remove Item"] = {
381600,
381895,
381941,
382462,
},
["Scott Test Interactible Conditions"] = {
301202,
},
["Umhang aufwerten"] = {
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
["Das Doppeltor"] = {
301595,
},
["Abbild von Azshara"] = {
301597,
},
["Jake Test Interactible Conditions"] = {
301631,
},
["~Mod Scale 120%"] = {
301651,
},
["Seen Horde (DNT)"] = {
301707,
},
["Cosmetic Fire (Structure)"] = {
301908,
},
["Münzen spucken"] = {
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
["OOX-Bomber/MG steuern"] = {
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
["Luftunterdrückung"] = {
303151,
},
["Plopp!"] = {
303327,
},
["Azeritwaffen ausrüsten"] = {
303464,
},
["Zankfetts Röster"] = {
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
["Eiplatzierung"] = {
303962,
},
["Heranwachsender Zoatroid"] = {
303965,
},
["Lebensquallität"] = {
303966,
},
["Schattenspaltung"] = {
342134,
},
["Ping [DNT]"] = {
1238022,
},
["Beute eintauschen"] = {
304596,
304597,
304598,
},
["Schnappdrachen beschwören"] = {
361078,
},
["Soundtest Bag Open Sound Only"] = {
305279,
},
["Bootsicherheitsteleport"] = {
305310,
},
["Zurechtweisung der Anklägerin"] = {
305987,
},
["Rückkehr zum Tor"] = {
306170,
306182,
},
["[DNT] Start Conversation"] = {
422647,
},
["Doug Test - Enter Jailers Tower At Level X"] = {
306543,
},
["Hammer erschaffen"] = {
306762,
},
["Animasammler"] = {
306882,
},
["Turm des Kerkermeisters: Teleport auf Ebene 5"] = {
307184,
},
["Turm des Kerkermeisters: Teleport auf Ebene 10"] = {
307188,
},
["Turm des Kerkermeisters: Teleport auf Ebene 15"] = {
307190,
},
["Turm des Kerkermeisters: Teleport auf Ebene 20"] = {
307191,
},
["Stonehead Pickup + Throw Outside"] = {
307296,
},
["Fallen"] = {
307313,
351341,
351345,
358299,
},
["Stonehead Pickup + Throw Inside"] = {
307323,
307346,
},
["Stonehead Pickup + Hold"] = {
307325,
},
["Illusionäre Projektion"] = {
307725,
},
["Warnhorn"] = {
307912,
},
["~Archon Fragment - Spawn Enemies"] = {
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
["Knochen rekonstituieren"] = {
308057,
},
["Teekanne tragen"] = {
308049,
},
["Pilze vernichten"] = {
308126,
},
["Dämonen beschwören"] = {
308310,
},
["Teleport zur Nekropole"] = {
315789,
},
["Wahnsinnsfetzen"] = {
308675,
},
["Seelenanker aktivieren"] = {
308714,
308740,
},
["Monströse Anstrengung"] = {
327000,
},
["Geistlose Schläge"] = {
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
["Animieren"] = {
317355,
},
["Verstohlenheit abbrechen"] = {
309972,
},
["Inquisitor Sorin jagen"] = {
310240,
},
["Maintain Summon Temel: Inquisitor 1 [DNT]"] = {
310244,
},
["Inquisitor Petre jagen"] = {
310256,
},
["Maintain Summon Temel: Inquisitor 2 [DNT]"] = {
310257,
},
["Inquisitorin Otilia jagen"] = {
310261,
},
["Maintain Summon Temel: Inquisitor 3 [DNT]"] = {
310262,
},
["Inquisitor Traian jagen"] = {
310266,
},
["Maintain Summon Temel: Inquisitor 4 [DNT]"] = {
310267,
},
["Hochinquisitorin Gabi jagen"] = {
310272,
},
["Maintain Summon Temel: Inquisitor 5 [DNT]"] = {
310273,
},
["Hochinquisitorin Radu jagen"] = {
310278,
},
["Maintain Summon Temel: Inquisitor 6 [DNT]"] = {
310279,
},
["Hochinquisitorin Magda jagen"] = {
310283,
},
["Maintain Summon Temel: Inquisitor 7 [DNT]"] = {
310284,
},
["Hochinquisitor Dacian jagen"] = {
310290,
},
["Maintain Summon Temel: Inquisitor 8 [DNT]"] = {
310291,
},
["Großinquisitor Nicu jagen"] = {
310295,
},
["Maintain Summon Temel: Inquisitor 9 [DNT]"] = {
310297,
},
["Großinquisitorin Aurica jagen"] = {
310303,
},
["Maintain Summon Temel: Inquisitor 10 [DNT]"] = {
310304,
},
["Monstrosität - Auswählen"] = {
310429,
},
["533L3N-F4LL3"] = {
343987,
},
["Cosmetic - Ardenweald Druid State [DNT]"] = {
310590,
},
["Toxischer Boden"] = {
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
["Erinnerung betrachten"] = {
315330,
},
["Vomitiv"] = {
310979,
},
["[DNT] Unused"] = {
321983,
375702,
},
["Mit Anima bestäuben"] = {
313090,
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
["Zufällige Furcht"] = {
312207,
},
["Control Location - Reset 1"] = {
312314,
},
["Cosmetic - Wear Blindfold"] = {
312719,
},
["[DNT] Eject"] = {
312823,
},
["Verbotene Folianten tragen"] = {
312993,
},
["Verbotene Folianten fallen lassen"] = {
312997,
},
["Ping Self - At Library [DNT]"] = {
313005,
},
["Abgeworfenen Kokon platziert"] = {
313013,
},
["Bezeugt"] = {
313043,
},
["Animakanister tragen"] = {
340656,
},
["Schlundflammen"] = {
313296,
},
["Goblintretminendrohne"] = {
313467,
},
["Ogerverwandlung"] = {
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
["Schlundstein platzieren"] = {
314004,
},
["Maskiert"] = {
314025,
},
["Animatransfer"] = {
324418,
},
["Nekrotisches Ritual"] = {
314144,
316979,
325406,
325408,
326249,
},
["Zweck des Schlundsteins entdeckt"] = {
314146,
314362,
321824,
},
["\"Versucht, nicht zu explodieren\" abgebrochen"] = {
314178,
},
["[DNT] Hold Mawstone"] = {
314210,
},
["Alle \"Versucht, nicht zu explodieren\"-Mechaniken abbrechen"] = {
314354,
},
["Drakas Anleitung"] = {
314465,
314641,
},
["Enter Dungeon (DNT)"] = {
314521,
},
["Kael'thas' Überzeugung"] = {
314613,
314637,
},
["[DNT] Credit - 10% Defended"] = {
314674,
},
["Cosmetic - Drust Spectral Form"] = {
314761,
},
["Kokon der Träumerin gebunden"] = {
315016,
},
["Visionsform"] = {
315052,
315053,
315110,
},
["Erinnerung"] = {
434318,
442980,
443034,
443060,
1304189,
},
["Ende des Traums betreten"] = {
315155,
},
["Bibliotheksverteidigung"] = {
315166,
},
["Ende des Traums verlassen"] = {
315160,
},
["Knochenauswuchs"] = {
323055,
},
["Den Tempel angreifen"] = {
315345,
},
["Ping Ysera"] = {
315348,
},
["Das Ende des Traums beenden"] = {
315422,
},
["Zauber der Transportation"] = {
320466,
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
["Emeni bewegt sich"] = {
316033,
},
["Grimmschatten abbrechen"] = {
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
["Nekrotische Absorption"] = {
317017,
},
["Die Schlacht um Tirna Glayn betreten"] = {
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
["Schleppt Mephiles"] = {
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
["Den Pfad der Gesamtheit betreten"] = {
318008,
},
["Herz tragen"] = {
318066,
},
["Herz werfen"] = {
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
["Ascheelementar beschwören"] = {
319419,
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
["~Fist of Krengaath Unlurk FX"] = {
319148,
},
["Summon Ash Elemental Add Unlurk FX"] = {
319272,
},
["~Summon Ash Elemental Broadcast Local Push Data"] = {
319307,
},
["Glimmerbestäubung"] = {
319308,
},
["Kill Credit: End of the Road"] = {
319312,
},
["Cosmetic - Slime Cauldron"] = {
319502,
},
["Vorsichtiges Häuten"] = {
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
["Schlüssel aufheben"] = {
355288,
355290,
355293,
},
["Trümmer entfernen"] = {
320426,
},
["Leuchtspur"] = {
320427,
},
["Slime Siphon - Spawn Nodules"] = {
320633,
},
["Portal Down Visual"] = {
320684,
},
["Xav"] = {
320695,
},
["[DNT] Relocation"] = {
320977,
},
["Bombenbola"] = {
330555,
},
["Vollfressen"] = {
321402,
},
["Flugpunkt lehren"] = {
321839,
},
["Blendrauch"] = {
321986,
},
["Tubbins' Teekanne"] = {
322057,
},
["Mograines Gerechtigkeit"] = {
322704,
322705,
},
["Tor von Zolramus"] = {
334907,
},
["Beschaulichkeit suchen"] = {
322989,
},
["In Gedanken versinken"] = {
323004,
},
["Teesorten diskutieren"] = {
323005,
},
["Aroma genießen"] = {
323007,
},
["Segenslicht"] = {
323070,
},
["Urteil: Stolz"] = {
323170,
},
["Right Answer [DNT]"] = {
323172,
},
["Urteil: Grausamkeit"] = {
323179,
},
["Urteil: Feigheit"] = {
323181,
},
["Urteil: Gier"] = {
323183,
},
["Urteil: Scheinheiligkeit"] = {
323185,
},
["Cancel: Accused Aura [DNT]"] = {
323196,
},
["Jake Test Spell [DNT]"] = {
323460,
},
["Triefen"] = {
462327,
462332,
468485,
},
["Essensschlacht!"] = {
323562,
323574,
},
["Spielerwahl 1"] = {
323754,
},
["Waffe plündern"] = {
323956,
},
["Cosmetic - Cursed Ardenweald Druid State"] = {
324042,
},
["Färbung"] = {
324084,
353614,
},
["Auf Euer Wohl!"] = {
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
["Geschichte der Verlorenen Sibylle"] = {
324554,
},
["Teleport to Mad Duke's Parlor [DNT]"] = {
324558,
},
["Theotars Geschichte"] = {
324573,
},
["Vulcas Geschichte"] = {
324576,
},
["Geschichte von Gubbins und Tubbins"] = {
324582,
347809,
},
["Stampedenansturm"] = {
324913,
},
["Schmelztiegel der Seelen"] = {
325487,
},
["Send Gossip Event"] = {
325864,
326300,
336505,
},
["Schleim werfen"] = {
325946,
},
["Giftlinge"] = {
325977,
},
["[DNT] Create Conversation"] = {
1296482,
},
["Cancel Curse [DNT]"] = {
326116,
},
["Quest 4 beginnen"] = {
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
["Kaltfront"] = {
413292,
1316445,
1316446,
1316447,
},
["[DNT] Cauldron Escort"] = {
328597,
},
["Mondbeere gefolgt"] = {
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
["Fertige Runenklinge"] = {
328115,
},
["Trigger Portal Cosmetics A"] = {
328237,
},
["Seelenflut"] = {
328323,
328377,
328378,
},
["Runenklinge schmieden"] = {
328427,
},
["Glühende Ansprache"] = {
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
["Schatten sammeln abbrechen"] = {
328999,
},
["Cancel Distance Check Aura"] = {
329070,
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
["Theotars Teeservice"] = {
329473,
},
["Theotars Teetablett halten"] = {
329474,
},
["Theotars Trinkspruchkelch"] = {
329568,
},
["Trigger Portal Cosmetics C"] = {
329828,
},
["[DNT] Test"] = {
449362,
},
["Transport zur Bastion"] = {
344960,
},
["Transport nach Maldraxxus"] = {
344961,
},
["Transport zum Ardenwald"] = {
344962,
370341,
},
["Transport nach Revendreth"] = {
344963,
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
["Wildsamenträger"] = {
330984,
},
["Visual"] = {
371101,
371291,
436657,
},
["Klein Eddie"] = {
331438,
},
["Geisterwiege entfernen"] = {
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
["Erstes Spielzeug gefunden"] = {
331857,
},
["Zweites Spielzeug gefunden"] = {
331858,
},
["Drittes Spielzeug gefunden"] = {
331859,
},
["Viertes Spielzeug gefunden"] = {
331860,
},
["Fünftes Spielzeug gefunden"] = {
331861,
},
["Sechstes Spielzeug gefunden"] = {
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
["Abbrechen: alles"] = {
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
["Mondbeerenflügel"] = {
332434,
},
["Patrol: Proc [DNT]"] = {
332565,
},
["Zorn des Ernters"] = {
332891,
},
["Cosmetic - Slime Party Hat and Cake"] = {
333140,
},
["Cosmetic - Necromancer Party Hat"] = {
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
["Tanzen üben"] = {
333410,
},
["Bump Random Dancer [DNT]"] = {
333539,
},
["Alptraumranken"] = {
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
["Barsch tragen"] = {
333952,
},
["Ping Self - In Water [DNT]"] = {
333954,
},
["Teleport: Cleaner Vehicle [DNT]"] = {
333971,
},
["Gormling tragen"] = {
333992,
},
["Ping Self - In Crate [DNT]"] = {
333995,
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
["Irdenes Zermalmen"] = {
407590,
},
["Ta'sarans Falle"] = {
334588,
},
["Schwer zu findende Feentruhe"] = {
334627,
},
["Cosmetic - Drust Soul Shade"] = {
334958,
},
["Gespräch zur Paktauswahl starten"] = {
335029,
},
["Rucksack erschaffen"] = {
335131,
},
["Geld her!"] = {
336113,
},
["Tubbins' Glücksteekanne"] = {
336325,
},
["[DNT] Dummy Ping"] = {
450814,
},
["Förmliche Teekanne"] = {
336676,
336689,
},
["Choose Teapot [DNT]"] = {
336686,
},
["Kopiert mich"] = {
337615,
},
["Gefahren ausgesetzt"] = {
344742,
},
["On Spawn, Ardenweald Soul Shader [DNT]"] = {
338310,
},
["Arbeitsmaterial erbeutet"] = {
338675,
},
["Schlammlache"] = {
338870,
},
["Vortragen"] = {
338915,
},
["Test - Set Kyrian"] = {
339431,
},
["Test - Set None"] = {
339432,
},
["Test - Set Necrolord"] = {
339433,
},
["Test - Set Night Fae"] = {
339434,
},
["On Spawn, Revendreth Soul Shader [DNT]"] = {
339915,
},
["Fungusauftrieb"] = {
340178,
},
["Cancel anchoring rune barrier [dnt]"] = {
340298,
},
["Xy'mox, Phasenübergang"] = {
340558,
},
["Kael'thas Dummy Data"] = {
341241,
},
["[DNT] Otherside Broker Boss Achievement Visuals"] = {
341281,
},
["Wurfbereit"] = {
341464,
},
["Ich will hoch geworfen werden!"] = {
341465,
},
["Ich will niedrig geworfen werden!"] = {
341466,
},
["Ich will nach links geworfen werden!"] = {
341467,
},
["Ich will nach rechts geworfen werden!"] = {
341468,
},
["Verzauberter Sonnenschirm"] = {
341469,
},
["Durch die Luft segeln"] = {
341470,
},
["Dank der Befreiten"] = {
342276,
},
["Random Thing Happens (DNT)"] = {
342548,
},
["Cancel Shift Phase only [DNT]"] = {
342551,
},
["Kaal wegstoßen, Teil 0 v2"] = {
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
["Außerhalb der Begrenzung (Warnung)"] = {
344601,
344652,
428935,
449230,
},
["Adel verpflichtet"] = {
345199,
},
["Seelen freilassen"] = {
1314358,
},
["Visual Effect [DNT]"] = {
345731,
},
["Pet Mount Special"] = {
346408,
},
["Glocke reparieren"] = {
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
["Repaired: Bell 01 [DNT]"] = {
346749,
},
["Reaktives Schleimfleisch"] = {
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
["Stanikos beschwören"] = {
347196,
},
["Zusammengeflickte Faust"] = {
347209,
},
["Sylvanas"] = {
353660,
355148,
},
["Tiere freilassen"] = {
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
["Windpfeifhaken"] = {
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
["Schlacht um den Ardenwald beenden"] = {
349960,
359263,
},
["Schlacht um den Ardenwald verlassen"] = {
349961,
},
["Schlacht um den Ardenwald betreten"] = {
349973,
351736,
},
["Cosmetic - Slime Helmet"] = {
350125,
},
["Skyjas Treue"] = {
350472,
356066,
356067,
356068,
},
["[DNT] Ceremony Trigger"] = {
350619,
},
["Flug zur Himmelsfeste"] = {
350751,
},
["Zur Exoramas teleportieren"] = {
350874,
},
["Zur Oberfläche teleportieren"] = {
350876,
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
["Tubbins kommt zur Rettung!"] = {
351935,
},
["Webstuhl der Schicksale"] = {
352991,
},
["Teeschubkarre"] = {
352228,
},
["Soulbind Trait [DNT]"] = {
352247,
},
["Temels Mission"] = {
352299,
},
["Al'dalils Sprungangriff"] = {
352416,
},
["Voll ausgewachsen"] = {
352543,
352712,
352713,
352714,
352715,
352716,
352717,
},
["Schlammlingkleidung"] = {
352870,
},
["[DNT] Kill Credit: Infected"] = {
353222,
},
["Tooltip"] = {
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
["Überlastet"] = {
353464,
},
["Choofas Spritztour"] = {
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
["Portaldeckungszauber"] = {
354220,
},
["[DNT] Spawn"] = {
468477,
},
["Fallengelassener Seelenkerker"] = {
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
["Riss durchqueren"] = {
1216723,
},
["Postraumtürexplosion"] = {
354939,
},
["Laufschmettern"] = {
355186,
},
["Überladende Kraft"] = {
355364,
},
["Schlundgebundene Schäkel"] = {
357843,
},
["Neuausrichtungspuffer"] = {
355607,
},
["Cancel Everything [DNT]"] = {
368807,
368808,
},
["Wildling zähmen"] = {
356137,
},
["Verwünschungsschäkel"] = {
356568,
},
["Angriffsvorräte eskortieren"] = {
356670,
},
["[DNT] Area Trigger Visual"] = {
409390,
410347,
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
["Den Angriff verstärken"] = {
357487,
357488,
357490,
},
["So'leah Health Threshold [DNT]"] = {
357693,
},
["Schatzschnüfflergromit"] = {
357939,
359012,
},
["Wellenreiten"] = {
358147,
358246,
},
["[DNT] Flame Vent Trigger Visuals"] = {
358202,
},
["Arvillowellenjäger"] = {
358251,
},
["Mi Obet"] = {
364813,
},
["Dungeonkompendiumsmarken"] = {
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
["Blitzender Fang"] = {
358726,
},
["[DNT] Hexagon Movement 10 - Summon"] = {
359017,
},
["Aufwertungsland, Szenarioschritt"] = {
359163,
},
["Progeniumwolke"] = {
359212,
},
["[DND] Ride Vehicle"] = {
359810,
363302,
},
["Progenitorbot steuern"] = {
359826,
},
["Hand erschaffen"] = {
361239,
},
["Firims Portal"] = {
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
["Standort ausspähen"] = {
360962,
366319,
366320,
366321,
366322,
},
["Salamander beschwören"] = {
361068,
389552,
},
["Flussbestie beschwören"] = {
361075,
},
["Hydra beschwören"] = {
361076,
},
["Nacktschnecke beschwören"] = {
361077,
},
["Zitterstachel beschwören"] = {
361079,
},
["Zitterstacheln beschwören"] = {
361125,
},
["Feuerraben beschwören"] = {
361538,
361540,
390337,
},
["Schnecke beschwören"] = {
361541,
361543,
},
["Magmammut beschwören"] = {
361545,
361547,
390330,
},
["Aufmerksamer Pocopoc"] = {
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
["Automatischer Greifhaken"] = {
367105,
},
["Entschlossenheit des Gladiators"] = {
366220,
366221,
366236,
},
["Mächtiges Wissen"] = {
369008,
},
["Die Pocopocverteidigung"] = {
362784,
362865,
},
["Lightning Pools Visual"] = {
362971,
},
["Unterstützungskoroutine aktiviert"] = {
362993,
},
["Luftschiff"] = {
453847,
},
["[DND] Cancel Auras"] = {
363380,
},
["Sprungverhinderung"] = {
363456,
},
["Schneckenhausschmettern"] = {
363729,
},
["[DNT] Override Trigger"] = {
363820,
},
["Gereifter Arbeiter"] = {
363836,
363838,
},
["[DNT] Geyser Trigger"] = {
364104,
},
["Wachsender Hass"] = {
364648,
},
["10.0 The Forbidden Reach - Raszageth the Storm-Eater Trigger 002 (Visual)"] = {
365059,
},
["Fire Rifle Periodically [DNT]"] = {
365435,
},
["Neltharions Befehl beobachtet"] = {
365506,
},
["Seltsames Artefakt"] = {
1222222,
},
["Den Prototyp prüfen"] = {
365977,
},
["[DNT] Teleport Trigger"] = {
365983,
},
["[DNT] Visual"] = {
437364,
},
["Terrestrischen Knotenpunkt 02 gelernt"] = {
366577,
},
["Unberechenbar"] = {
366682,
},
["[DNT] Search"] = {
366717,
},
["Ermächtigender Strahl"] = {
366798,
},
["Vorwärts springen"] = {
367328,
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
["Magische Ausgräber werfen"] = {
368253,
},
["Magische Ausgrabung"] = {
368256,
382012,
},
["Gnollmonarchen entlassen"] = {
368285,
},
["Schmerzhafte Erinnerung"] = {
432892,
},
["Zerspringen des Geomentarnachwachsens"] = {
368343,
},
["Gnollmonarchen entlassen, auf Reittier"] = {
368505,
},
["Geführte Flugtour!"] = {
368606,
},
["Zu Krev'rel teleportieren"] = {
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
["Winde von Ohn'ahra"] = {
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
["Schwursteinfragment"] = {
369773,
},
["Obsidianschmiede"] = {
369783,
},
["Obsidianschwurstein"] = {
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
["Salamander rufen"] = {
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
["Fallschirm werfen"] = {
370219,
},
["Untersuchungsfernrohr benutzen"] = {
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
["Portal zu den Smaragdgärten"] = {
370352,
},
["Beruhigender Trank"] = {
370376,
371502,
},
["Weises Räucherwerk"] = {
371234,
371250,
},
["Ergiebige Blüte"] = {
429215,
},
["Schweben!"] = {
370906,
},
["Create Gnawbone Armaments [DNT]"] = {
371088,
},
["Ei in Eintopf tauchen"] = {
371285,
},
["[DNT] Cancel Screechflight Disguise"] = {
396082,
},
["End Climb [DNT]"] = {
371431,
},
["Fischsprung"] = {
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
["Ei macht bumm"] = {
372333,
},
["[DNT] Barrier Argument + Kill Credit"] = {
372351,
},
["Geoscanner Test [DNS]"] = {
372758,
},
["Steine werfen"] = {
372908,
383057,
},
["Seilpeitscher"] = {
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
["Sammlungsboss erschaffen"] = {
374069,
},
["[DNT] Ice Wyrm Avoidance Vis"] = {
374079,
},
["[DNT] Bound Shader"] = {
374589,
},
["Gefrorener Nebel"] = {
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
["Bronzeportal"] = {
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
["Wütender Wirbelsturm"] = {
375770,
},
["Teleport to Conservatory Outpost [DNT]"] = {
376451,
},
["Windfiend Summoning Trigger Visual"] = {
376462,
},
["Forscherbanner der Kräuterkunde"] = {
387229,
387249,
387251,
},
["Forscherbanner der Geologie"] = {
387909,
387933,
387934,
},
["Immunität gegen 'Schneeblind'"] = {
376830,
},
["[DNT]Lasher Emerge and Submerge Cosmetic"] = {
377049,
},
["Cower From Lightning [DNT]"] = {
377110,
},
["Drachenritt"] = {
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
["Toddy weiß, was an der zentralen Stasiskonsole zu tun ist"] = {
377196,
},
["Bubble Stasis Failure [DNT]"] = {
377211,
},
["Aufwerten"] = {
385392,
385394,
385395,
385396,
},
["Flammendekoration"] = {
394405,
394409,
397346,
},
["Manische Trauerfackel"] = {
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
["Traumprojektion"] = {
377913,
},
["Vorrat des Handwerkerkonsortiums"] = {
377621,
},
["Geerdete Stöße"] = {
377661,
},
["Sesam, öffne dich"] = {
377698,
},
["Blasenstasis wiederaufgenommen"] = {
377817,
},
["Goldrausch"] = {
378206,
},
["Has Orb [DNT]"] = {
378252,
},
["Protodrachen locken"] = {
378253,
},
["Fixieren entfernen"] = {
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
["Haephestas Hacke werfen"] = {
382013,
},
["[DNT] Spectral Camera"] = {
382047,
},
["Götze des reinen Verfalls"] = {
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
["Spiel abgeschlossen!"] = {
383662,
},
["[DNT]Titan Ward Ball Kill Credit 2"] = {
383713,
},
["[DNT]Titan Ward Ball Kill Credit 3"] = {
383715,
},
["Ein Weilchen bleiben"] = {
384091,
400902,
404337,
410989,
417802,
441114,
453613,
},
["Ablative Barriere"] = {
389726,
},
["Smoky poof - area vfx [DNT]"] = {
384334,
},
["Urflamme"] = {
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
["Alchemistenschatz stoßen"] = {
384806,
},
["Ersticken I aufheben"] = {
384934,
},
["Tisch umwerfen"] = {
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
["Jungtier befördern"] = {
386805,
},
["Blasentreiber"] = {
387188,
},
["Ping-Kommentar"] = {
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
["Spieltest: Nach Valdrakken teleportieren"] = {
388916,
},
["Salamanther rufen"] = {
388977,
},
["Kill Credit: Power Core Fully Attuned"] = {
389012,
},
["Energiekern vollständig abgestimmt"] = {
389023,
},
["Ottuk Ping [DNT]"] = {
389145,
},
["Gugel des Feuerspuckers"] = {
389173,
},
["[DNT] Spirit Form"] = {
389485,
},
["Illusionszweig: Geschmolzen"] = {
389777,
},
["Irideusfragment"] = {
389785,
},
["[DNT] Risen Heroes Weapon Kill Credit"] = {
389901,
},
["Rastet mit Eurem Falken"] = {
390285,
},
["Aufbrechende Erde"] = {
412370,
},
["Ritualstein des Monarchen"] = {
390638,
390652,
390829,
390830,
390863,
390866,
390884,
390887,
},
["Azurblaues Feuerwerk"] = {
390641,
},
["Flammenschuppentarasek"] = {
390716,
},
["Örtlicher Blizzard"] = {
391038,
},
["Fetzige Tuskarrparty"] = {
391067,
391069,
391070,
391071,
391072,
391073,
391074,
},
["Fetzige Tuskarrfischparty"] = {
391053,
},
["Oberste Anrufung"] = {
391132,
},
["Obsidianwelpe"] = {
391334,
},
["[DNT] Kill Credit - Rebellious Cliffs WQ"] = {
391173,
},
["Billiges Zentaurenkostüm"] = {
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
["Schroffis Ansturm"] = {
392011,
},
["Instabile arkane Zelle"] = {
392148,
},
["[DNT] Despawn Aura"] = {
392154,
433387,
},
["[DNT] Pushed Snowball"] = {
392155,
},
["[DNT] Controller 2 hour timer"] = {
392604,
},
["Perform Actionset [DNT]"] = {
392676,
},
["Heilungseffekt"] = {
392746,
},
["[DND] Cancel Not Valid for Storms"] = {
393423,
},
["Ausguck der Abgewetzten Drachenschuppe"] = {
393468,
},
["Zum Deck zurückkehren"] = {
393469,
393477,
},
["Ausguck der Draufgängerischen Drachenschuppe"] = {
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
["Schleime ausstoßen"] = {
394666,
394668,
394691,
},
["Ewig"] = {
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
["Flammenschuppenhauptmann"] = {
396039,
},
["Sonne tanken"] = {
396170,
},
["Forscherbanner"] = {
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
["Scharf gemacht"] = {
396653,
441767,
453441,
1294843,
},
["[DNT] Reward Baby Turtle"] = {
396747,
},
["Gefrorene Quelle"] = {
396804,
},
["[DNT] Fire Cloud Area Trigger Spell Visual"] = {
396852,
},
["[DNT] Cutting Winds Trigger Visual"] = {
397018,
},
["Hyänenfutter werfen"] = {
397042,
},
["Walknochenspeer"] = {
397065,
397066,
},
["Tee der Ahnen"] = {
397069,
},
["Jagdpfeife"] = {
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
["Burg Frostwolf betreten"] = {
397489,
},
["Emberthal Guardian Cancel"] = {
397731,
398706,
},
["[DNT] Kill Credit to Party"] = {
397760,
},
["Schatzkammer betreten"] = {
397822,
},
["Schatzkammer verlassen"] = {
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
["Tiefer graben"] = {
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
["Neuland beginnen"] = {
400637,
},
["Neuland verlassen"] = {
400638,
},
["Neuland abschließen"] = {
400639,
},
["Gewölbe betreten"] = {
400675,
400689,
},
["Tüfteleisicherung"] = {
400743,
},
["Dem Drachenschuppenteam anschließen"] = {
401369,
},
["Start Dig: Puzzle 23 [DNT]"] = {
401413,
410209,
},
["Schneehaufen"] = {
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
["Schriftrollensammlung"] = {
403407,
},
["Ritual beginnen"] = {
403555,
},
["Kostüm"] = {
403597,
},
["10.1 - Ch01 - B1 - Abandon Spell"] = {
404179,
},
["[DNT] Move Wrathion to Endpoint"] = {
404489,
},
["Niffengeruch entfernen"] = {
404511,
},
["Urzeitliche Steine"] = {
404861,
},
["[DNT] Move Sabellian to Endpoint"] = {
404633,
},
["Hart Backbord"] = {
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
["Abklingzeit von 'Schockdrosselnder Seeleninhalierer'"] = {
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
["Arkaner Spalter"] = {
405306,
},
["Vorwärtsbeschleunigung"] = {
405723,
},
["Taming the Elderwing [DNT]"] = {
405858,
},
["Mit Amythora trainieren"] = {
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
["Traumeruption"] = {
433850,
1246652,
},
["[DNT] Ping Sabellian - First Djaradin Freed"] = {
406402,
},
["Feuerprimalist kanalisiert"] = {
412185,
412191,
412198,
},
["[DND] Grab Nearest Handhold"] = {
406866,
},
["Zeitwege"] = {
415803,
},
["[DNT] Bolster"] = {
407134,
},
["Teleport to Safety [DNT]"] = {
407186,
},
["Flammendes Aufwogen"] = {
407577,
},
["[DNT]Center Conduit Activate Visual"] = {
407824,
},
["Erics Kamera"] = {
407901,
},
["Wallender Sporenmantel"] = {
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
["Glutthalverteidiger"] = {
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
["'Vorwärtsschub' auf Aktionsleiste legen"] = {
410627,
},
["'Aufstieg gen Himmel' auf Aktionsleiste legen"] = {
410630,
},
["'Wirbelnder Ansturm' auf Aktionsleiste legen"] = {
410632,
},
["'Bronzenes Zeitschloss' auf Aktionsleiste legen"] = {
410633,
},
["'Flugstopp' auf Aktionsleiste legen"] = {
410634,
},
["Tore der Garnison"] = {
410801,
},
["Madam Shadow's Grimoire Cancel [DNT]"] = {
410957,
},
["[DNT] Eject Self"] = {
411037,
},
["Titanische Wissensmatrix beschwören"] = {
411293,
},
["Kieselstaub"] = {
411484,
},
["Eye of Kilrogg Cancel [DNT]"] = {
411567,
},
["Teufelskristallwurf"] = {
411571,
},
["Flaggenhöhlengutschein erworben"] = {
411572,
},
["[DNT] Stinkende Wolke"] = {
411598,
},
["Schrecklicher Gestank"] = {
411600,
},
["Flammender Ring der Protzigkeit"] = {
411827,
411831,
411833,
411846,
},
["[DNT] Stink Cloud"] = {
411963,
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
["Unreinheitenläuterungsstrahl"] = {
412301,
},
["Unreinheitenläuterer"] = {
412315,
},
["Himmelskäpt'n Kragg"] = {
412329,
},
["[DNT] Cancel Convo"] = {
412384,
412392,
412439,
},
["Subjugate Cancel [DNT]"] = {
412458,
},
["Strahlendes Überbleibsel beisteuern"] = {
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
["Schattenflammenrestesack"] = {
412880,
},
["Großer Schattenflammenrestesack"] = {
412881,
},
["Knochen und Fleisch"] = {
412916,
},
["In den Wolken verirrt"] = {
413167,
},
["Hepp!"] = {
413702,
},
["Flammen-Umwandlung"] = {
413840,
420056,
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
["Zeitwegekonflux"] = {
414216,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger - Org"] = {
414232,
},
["[DNT] Thorny Vine Visual"] = {
414596,
},
["Verteidigung des Baums"] = {
415512,
},
["Event Push [DNT]"] = {
1265401,
},
["Kreatur der Träume"] = {
416811,
420351,
424811,
429610,
434250,
},
["[DNT] Test Force Equip"] = {
416997,
},
["Wassereimer-Bereinigung"] = {
417331,
},
["[DNT] Cancel Scene"] = {
417398,
},
["NAK Test Spell 6 [DNT]"] = {
417804,
},
["Geist der Zusammenarbeit"] = {
417805,
},
["Traumverschiebung"] = {
417809,
},
["Eine vorhersehbare Freundschaft"] = {
417815,
},
["Leben verstärken"] = {
418012,
},
["Baum beschwören"] = {
418040,
418044,
418048,
424045,
},
["Temporales Schlupfloch"] = {
418102,
},
["[DNT] Final conversation complete"] = {
418409,
},
["[DNT] Gnolls Defeated"] = {
418594,
},
["A beisteuern"] = {
418634,
418646,
418648,
},
["B beisteuern"] = {
418660,
418661,
418662,
},
["C beisteuern"] = {
418663,
418664,
418665,
},
["D beisteuern"] = {
418666,
418669,
418672,
},
["E beisteuern"] = {
418667,
418670,
418673,
},
["F beisteuern"] = {
418668,
418671,
418674,
418675,
},
["Grenzwert"] = {
418683,
430849,
},
["G beisteuern"] = {
418728,
418734,
418737,
},
["H beisteuern"] = {
418788,
418800,
418801,
},
["Zeitverlorenes Artefakt"] = {
419187,
},
["Planetarer Absturz"] = {
419507,
},
["Schmelze"] = {
419326,
},
["Mutige Blase"] = {
420589,
},
["Chaotischer Ausbruch"] = {
419292,
419370,
},
["[DNT] Remove 1 stack"] = {
419311,
},
["Ersatzbrille"] = {
419376,
},
["[DNT] Done"] = {
444992,
457884,
},
["Folianten platzieren"] = {
419967,
},
["Mittagessen packen"] = {
420132,
},
["[DNT] Despawn"] = {
454196,
},
["Wirbelndes Siegel"] = {
420492,
},
["Inkarnation: Mondkin"] = {
420540,
},
["[DNT] Druid Totem Energy Release - COSMETIC"] = {
420607,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Fertilizer Complete Credit"] = {
420704,
},
["Sporensegler rufen"] = {
420777,
420778,
},
["Tiefenankunft"] = {
420786,
},
["[DNT] 10.2.0 Mount Unlock - Q3 - Scene Watch Phasing 1. Cover/Delay Spell"] = {
421103,
},
["[DNT] Depart Tyrhold"] = {
421123,
},
["I beisteuern"] = {
421124,
421125,
421126,
},
["J beisteuern"] = {
421129,
421130,
421132,
},
["K beisteuern"] = {
421139,
421144,
421157,
},
["L beisteuern"] = {
421150,
421151,
421154,
},
["M beisteuern"] = {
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
["Ansturm von Tyrs Wache"] = {
421314,
},
["[DNT] Edge Area Trigger Visual"] = {
421504,
},
["Transition Info Dummy"] = {
421528,
},
["Phiole mit Mondbrunnenwasser"] = {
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
["Zweiten Plan besprechen"] = {
421678,
},
["Elisandes Zeitwegflucht"] = {
421680,
},
["Lilian guardian trigger"] = {
421885,
},
["Flammender Baum"] = {
424089,
},
["[DNT] AdvFlyDown"] = {
421943,
},
["Capture Point Timer [DNT]"] = {
421980,
},
["Zutat ablegen"] = {
422418,
422433,
422435,
},
["Rain Bubble Interact [DNT]"] = {
422194,
},
["Teleportal"] = {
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
},
["[DNT] Repairing The Bellows Cover"] = {
422281,
},
["Orangenwurzel halten"] = {
422391,
},
["Wildes Grünzeug halten"] = {
422425,
},
["Feuriger Urahne"] = {
424313,
},
["Machterfüllte Feder"] = {
422509,
422510,
425095,
},
["N beisteuern"] = {
423229,
423232,
423233,
},
["P beisteuern"] = {
423307,
423308,
423309,
424004,
},
["O beisteuern"] = {
423310,
423311,
423312,
430030,
430032,
},
["[DNT] Heal Flower Visual"] = {
423565,
},
["Kunstschuss"] = {
423703,
424254,
},
["Wachspfütze"] = {
423931,
},
["Straffe Schattenbindung"] = {
424812,
424830,
424832,
},
["Q beisteuern"] = {
423998,
424001,
},
["[DNT]Area Trigger Visuals - Green Column of Light"] = {
424059,
},
["Traumkralle beschwören"] = {
424705,
424707,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Remove Corrupting Flames"] = {
424722,
},
["Schnapper rufen"] = {
424789,
424790,
},
["Wildeste Träume"] = {
424848,
},
["Dämonischer Schrecken"] = {
424849,
},
["Verheerende Träume"] = {
424850,
427407,
},
["Elementare Weissagung"] = {
424851,
},
["Kalimdors Hartnäckigkeit"] = {
424853,
},
["Traumbergung"] = {
424854,
425127,
},
["Unterweltträume"] = {
424855,
},
["[DNT] Dream Surge Diminishing Returns Reset"] = {
425342,
},
["Gefallene Feder"] = {
425657,
},
["'Kräfte sammeln' auf Aktionsleiste legen"] = {
425783,
},
["Collision Warning Trigger"] = {
425786,
},
["Test: Zieldeckungszauber"] = {
426170,
},
["Gezeiten von Kul Tiras"] = {
426274,
},
["Wildsegen von Zandalar"] = {
426276,
},
["Geflüster aus Nordend"] = {
426279,
},
["Licht der Östlichen Königreiche"] = {
426280,
},
["Spuren des Nachtbrunnens"] = {
426281,
},
["Gewürzmeister der Pandaren"] = {
426282,
},
["[DNT] Send Local Event"] = {
426499,
430757,
},
["10.2 Raid - Dream - Critter - Firelands Moth - JZM"] = {
426807,
},
["Schwarmraserei"] = {
427035,
},
["[DNT] Fungarian Mind Rot"] = {
427094,
},
["Flammenumwandlung"] = {
427135,
},
["[DNT] Platform Portal Visual"] = {
427246,
},
["[DNT] Lightning Aura"] = {
427264,
},
["Natürlicher Halt"] = {
427324,
},
["Schattenfusion"] = {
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
["Treants des Mondes"] = {
428544,
},
["Kraft der Natur"] = {
428859,
428866,
449001,
},
["Verlassen der Superblüte"] = {
428931,
},
["[DNT] Special Attack Enable Aura"] = {
429094,
},
["Haltbarkeit der Natur"] = {
429227,
},
["[DNT] Replay Conversation"] = {
429236,
463898,
},
["Ausdehnung"] = {
429399,
},
["Segen der Dryade"] = {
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
["Sengende Schreie"] = {
430444,
},
["[DNT] Rubble Spawn Trigger"] = {
430145,
},
["[DNT] Bone Pile Spawn Trigger"] = {
430233,
},
["Cancel Auras [DNT]"] = {
1234704,
1240477,
},
["[DNT] Knockback on Spawn"] = {
430997,
},
["[DNT] Credit"] = {
1286312,
},
["Wasserpfadanweisungen"] = {
431824,
},
["Segen des Lampenanzünders"] = {
431963,
},
["Entenverkleidung"] = {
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
["Testalchemiekategorie"] = {
432817,
},
["Kristallisierung"] = {
433666,
433667,
433668,
433670,
433673,
},
["Traumwoge"] = {
433831,
},
["Crystal Cover Just for Spell FX [DNT]"] = {
433876,
},
["Macht des Traumes"] = {
434220,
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
["Gunst der Sturmkrähen"] = {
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
["Serum der zügellosen Kampfeslust"] = {
435487,
},
["Phiolengurt"] = {
435496,
},
["[DNT] Kill Credit Throw Honey"] = {
435561,
},
["Bergriesenspritzer"] = {
436273,
},
["Glühwürmchen vertreiben"] = {
436591,
},
["Zet-Zet untersucht Energiekammer"] = {
436716,
},
["<DNT> Spawn Portal"] = {
436755,
},
["[DNT] Brew Pick Ups"] = {
436846,
},
["Formation"] = {
436997,
},
["Inaktiver Blasphemit"] = {
437034,
},
["Teleportationsfinale"] = {
437038,
},
["Verzierung"] = {
437127,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Quest Accept Conversation"] = {
437536,
},
["Kreatur mit einer String-ID in Eurer Nähe anpingen"] = {
437548,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 1"] = {
437588,
},
["Zet-Zet ZZ untersucht Rohrraum"] = {
437667,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Pipe Room Conversation"] = {
437672,
},
["Wächterabbrüche"] = {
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
["Klasse - Todesritter - Beschwören - Blutbestie"] = {
439193,
},
["Abandon ZZ Vehicle and Return [DNT]"] = {
439402,
},
["Sturmreiter rufen"] = {
439433,
},
["Verschlingende Rückstände"] = {
439569,
},
["Mit Vanathia sprechen"] = {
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
["Stärkende Pheromone"] = {
441015,
},
["Ranzige Pheromone"] = {
441019,
441021,
},
["[DNT]Send Event - Ping Kalecgos and Cindrethresh to Walk"] = {
441102,
},
["<DNT> Start Private Conversation"] = {
441509,
},
["Unvergessene Flusspfote"] = {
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
["Zufälliger Ausgang in der Nähe"] = {
442361,
},
["Grimmwebenkäfig"] = {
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
["Ungebunden"] = {
1227956,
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
["Schattenball verlassen"] = {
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
["Plumpe Schnappklaue"] = {
447969,
},
["Portal nach Lorenhall"] = {
474404,
},
["Unheimliches Ungeheuer"] = {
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
["Irdeneneigentum aufheben"] = {
449150,
},
["Dagran - To Shadowvein - Quest Accept"] = {
449241,
},
["[DNT] Spy Trail"] = {
449408,
},
["Sprungbereit"] = {
449538,
},
["[DNT] 11.0 Z1 - Guarding Against Quest Cheaters (RPS)"] = {
449688,
},
["Brutstätte"] = {
473232,
},
["Feuriger Fels"] = {
450741,
450742,
450744,
},
["[DNT] Grant Kill Credit"] = {
457355,
},
["Geschenkgetümmel"] = {
452188,
},
["Dunkles Ungetüm"] = {
451417,
},
["Abyssalleitungen"] = {
451802,
},
["Seltener Tiefenschlüssel des Konvents der Tiefen erworben"] = {
451846,
},
["Zet-Zet startet Energiekammer neu"] = {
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
["Mal des Auslöschers"] = {
454673,
454677,
},
["Strahlende Akkorde"] = {
454043,
},
["[DNT] Lava Pit Visual"] = {
454284,
},
["Skardynschwarm - Bodenaufprall des Sprungangriffs"] = {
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
["Faden nehmen"] = {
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
["Visionsgestalt"] = {
456478,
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
["Wasserkugeln spucken"] = {
457565,
},
["11.0 Z1 - Max Level - Spell - TEST (RPS)"] = {
458495,
},
["Egg Swell (DNT)"] = {
458906,
},
["Kiste zurücklassen"] = {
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
["Klettern abbrechen"] = {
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
["Teleport to Station [DNT]"] = {
460650,
},
["Teleport to Undermine [DNT]"] = {
461277,
},
["Create Pamphlet [DNT]"] = {
461445,
},
["Handzettel lesen"] = {
461448,
},
["Funke der Vermächtnisse"] = {
462005,
},
["Frostsplitterbolzen"] = {
462006,
},
["[DNT][DNT] Remove Mail Aura"] = {
462013,
},
["Stachelbolzen"] = {
462017,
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
["Klein-Docht"] = {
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
["Felsbeleber"] = {
463623,
463947,
1216896,
},
["Sichtgrenze"] = {
463508,
},
["Fragmentierte Zeit"] = {
464041,
},
["Abschlusszauber für \"Die schönen Dinge im Leben\""] = {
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
["Elektromagnetische Sortierung"] = {
464589,
465453,
},
["Fortsetzen"] = {
1285473,
},
["[DNT] Burning Oil"] = {
464977,
},
["Blutzehnt"] = {
1306727,
},
["Daten einstellen"] = {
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
["Animasauger"] = {
465336,
1221227,
1249897,
1249905,
},
["[DNT]Ping Alveria to Fight"] = {
466645,
},
["Zur Schauderhöhle beitragen"] = {
465565,
},
["Zum Abfluss beitragen"] = {
465572,
},
["Zum Versunkenen Hort beitragen"] = {
465574,
},
["[DNT][DNT] Rep with Flynn"] = {
465673,
},
["Elende Hyäne beschwören"] = {
465711,
},
["Leichenvogel beschwören"] = {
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
["Nach dem Rechten sehen"] = {
466433,
},
["[ph] Detonate Bomb"] = {
466497,
},
["[DNT]Cancel Faerin Summon After Fight"] = {
466705,
},
["Alter Gott"] = {
466712,
467277,
467284,
472348,
1237902,
},
["[DNT] Push Loot: Decoded Notes"] = {
467039,
},
["Experimenteller Flugsack"] = {
467295,
},
["N.U.K.U.L.A.R.-Zielmarkierer"] = {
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
["Prallvoll"] = {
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
["Zu viel Rummel..."] = {
469662,
},
["[DNT] Blood Stain Visual"] = {
469826,
},
["Give Lime [DNT]"] = {
469973,
},
["Flohbad"] = {
470238,
},
["Hummeln im Hintern!"] = {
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
["Goblinischer Mechanokern"] = {
470674,
},
["<DNT> Knockback"] = {
470751,
},
["Abschluss der Quest"] = {
471360,
},
["Drohne verschwinden lassen"] = {
471410,
},
["[DNT] Ambush Jump"] = {
471540,
},
["Phasentauchen"] = {
1232207,
},
["Xal'ataths Blick"] = {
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
["Himmelsbeschuss"] = {
472881,
1214831,
},
["[DNT] Biker Weapons Destroyed Kill Credit"] = {
471639,
},
["Mod Scale 95-105%"] = {
471891,
},
["[DNT] Ping Bargus"] = {
472690,
},
["[DNT][DNT] Desolace Credit Check"] = {
472205,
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
["Pheromonzerstäuber"] = {
473352,
474033,
},
["Portal nach Westfall"] = {
473366,
},
["Minenfeld"] = {
473415,
},
["Konsole einschalten - KIzauber"] = {
473749,
},
["Macht verwenden - KIzauber"] = {
473783,
},
["Leerenverteidigungsmatrix platzieren"] = {
473917,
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
["Einsamer Begleiter"] = {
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
["Spirituelle Präsenz"] = {
1213779,
1213780,
1250990,
1265128,
},
["Ausfrieren"] = {
1214015,
},
["Learn Warband Scene Test"] = {
1214228,
},
["Arthas Transform [DNT]"] = {
1214456,
},
["Mechanokernverstärker"] = {
1216035,
1216036,
},
["Push Test (DNT)"] = {
1215069,
},
["RTC - Cancel All Player Actions (DNT)"] = {
1215070,
},
["Hydrierte Mooswolle"] = {
1215759,
},
["Megamagnetisieren"] = {
1216504,
},
["Glück"] = {
1233389,
1233573,
},
["Lüftungsstrahlen"] = {
1216286,
1216397,
},
["[DNT] Party Zone Visual - White"] = {
1216715,
},
["[DNT] Oil Canister Soak Visual"] = {
1216736,
},
["[DNT] Party Zone Visual - Rainbow"] = {
1216766,
},
["Leerenpulsar"] = {
1216821,
},
["Etriggs Erinnerungen"] = {
1217534,
},
["Ausstoßzone"] = {
1224082,
},
["[DNT] Ballista Missiles"] = {
1218602,
},
["Die Oasenanzeige"] = {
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
["Protokoll: Reinigen"] = {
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
["Rasende Schwünge"] = {
1311850,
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
["Zerglingangriff"] = {
1224656,
1224665,
},
["Zerglingansturm"] = {
1224657,
},
["Atemanzeige"] = {
1224700,
1271613,
1271614,
1271615,
1289396,
},
["Bereich auswählen"] = {
1225400,
},
["Phasenkrümmung"] = {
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
["Visionenwandeln"] = {
1280882,
},
["Abgrundfischen"] = {
1225598,
},
["[DNT] Kid Reading Map"] = {
1225959,
},
["Verschlingender Schleim"] = {
1225974,
1303526,
},
["Titanische Vision"] = {
1226323,
1226328,
1226338,
},
["[DNT] Q02ab Turn In Event"] = {
1227027,
},
["Leona anpingen - Roman'ta besiegt"] = {
1227575,
},
["Mod Scale 200-300%"] = {
1227630,
},
["Cancel combat target (DNT)"] = {
1227646,
},
["Rückhandziel-Pirscher"] = {
1227698,
},
["Prey Hunt Meter - Periodic Aura [DNT]"] = {
1227769,
1230202,
1231637,
},
["Invasionen aus dem Jenseits"] = {
1227786,
},
["Keine Herausforderung"] = {
1227787,
},
["Ritualauswirkungen"] = {
1227951,
1227952,
1227953,
},
["Prey Hunt Meter - Proc Trigger [DNT]"] = {
1228514,
1230259,
1231643,
},
["Prismatische Fokusiris"] = {
1252411,
},
["Event send if Condition Met and Cancel Timepiece Aura [DNT]"] = {
1230591,
},
["Nullbombe - Überschreiben"] = {
1230622,
},
["Mod Scale 105-130%"] = {
1231038,
},
["Ungebundene Energie"] = {
1231043,
},
["Enemy Aura Test"] = {
1231089,
},
["Ping the Void Elf for Credit and Clone Scene"] = {
1232319,
},
["Kal'shin"] = {
1232635,
},
["Arathor anweisen, Leerenelf zu unterstützen"] = {
1232531,
},
["Gestohlene Technik wiederbeschaffen"] = {
1232984,
},
["Dateninformationssicherungsbehältnis"] = {
1233261,
},
["Test Spell (BJS)"] = {
1233420,
},
["Holzverarbeitung"] = {
1233580,
},
["Beeren tauschen"] = {
1233612,
},
["Wind Visual"] = {
1233875,
},
["Haustier anlocken, Deckung geben"] = {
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
["Einfallsreiche Maßnahmen"] = {
1235067,
},
["Complete Q08 (DNT)"] = {
1235051,
},
["Marine"] = {
1235081,
},
["Cancel All Scenario Auras [DNT]"] = {
1235285,
},
["[DNT] Ccsmetic Fire"] = {
1235695,
},
["Ätherischer Pylon"] = {
1235778,
1235835,
},
["Verteidigungen platzieren"] = {
1236096,
1236113,
1236114,
1236117,
},
["Tracking Quest (DNT)"] = {
1236533,
},
["Übersprießen"] = {
1237200,
},
["[DNT] Phased Souls"] = {
1237927,
},
["Captured Cultist (DNT)"] = {
1239163,
},
["Spielzeug erlernen: Echo des Xal'atath, Klinge des Schwarzen Imperiums"] = {
1239110,
},
["Chromatische Eruption"] = {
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
["Ätherplatte"] = {
1241382,
},
["Flackernder Torteleport"] = {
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
["Weist Arator an, von Quests zurückzukehren"] = {
1242544,
},
["[DNT] Reuse Me"] = {
1242624,
},
["Segen: Handel des Sieges"] = {
1273359,
},
["Segen: Handel der Jagd"] = {
1273360,
},
["Segen: Handel des Feuers"] = {
1273361,
},
["Segen: Handel des Krieges"] = {
1273362,
},
["Phasenanschluss"] = {
1243437,
1243438,
1243439,
1243441,
1243442,
1243444,
1243445,
1250106,
},
["Barrikade"] = {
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
["[DNT] Luke Test AT Create"] = {
1244968,
},
["[DNT] Ping Blooming Corpse"] = {
1245133,
},
["Improvisierter arkaner Sprengsatz"] = {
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
["Quälendes Extrakt"] = {
1252451,
},
["Push Action Set to Mechagnome Visitor"] = {
1246311,
},
["Dream Burst - Periodic [DNT]"] = {
1246650,
},
["Geisterblumentee"] = {
1246776,
},
["Erschütternder Pfeil"] = {
1247197,
},
["Von der Natur beschützt"] = {
1247255,
},
["Trommel der erneuerten Bande"] = {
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
["Glücksmünze"] = {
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
["Voller Zitteraale"] = {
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
["Was für Zwischendurch"] = {
1250723,
},
["Währung"] = {
1251296,
1251591,
1254073,
},
["Cancel {DNT}"] = {
1251117,
},
["Verteidigungsproben"] = {
1251344,
},
["Russulas Vision"] = {
1251679,
},
["Leersteinabschirmung"] = {
1252022,
},
["Folianten freigeben"] = {
1252088,
},
["Ping RP (DNT)"] = {
1252113,
1269293,
1269295,
1269299,
1271670,
},
["Biologischer Sauger"] = {
1252799,
},
["Sheris lachender Rosé"] = {
1253300,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Circle Visual"] = {
1254047,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide - Circle Visual"] = {
1254049,
},
["Singularitätseinbruch"] = {
1254159,
},
["Beerensammeln"] = {
1254962,
},
["Flammenprojektion"] = {
1255547,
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
["Nullwelle"] = {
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
["Aln'sharans Geschenk"] = {
1256801,
},
["Glücksbringersammeln"] = {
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
["Glücksbringerbelohnung"] = {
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
["Kleinod des Provosten"] = {
1260809,
1260815,
},
["Leona anpingen - Reißer besiegt"] = {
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
["Blutblüten beimengen"] = {
1262104,
},
["Decorating Mode (DNT)"] = {
1263381,
},
["Sanft leuchtende Saat"] = {
1263648,
},
["Mysteriös"] = {
1263918,
},
["Cosmetic - Unicorn Bunny"] = {
1264081,
},
["Nalorakks Hilfe"] = {
1264172,
1266573,
1266574,
},
["Vehicle Touchdown [DNT]"] = {
1264313,
},
["Ruf gewähren"] = {
1264371,
},
["[DNT] Chest Looted Event"] = {
1264814,
},
["Lochzerstörung"] = {
1265978,
},
["12.0 Devourer - LLS - Q06 - Leona Returns Conversation + Scene"] = {
1266259,
},
["Skybridge Air Defense (DNT)"] = {
1266276,
1266277,
},
["Aus dem Verstecken & Fangen-Trainingsturm teleportieren"] = {
1266422,
},
["Zum Verstecken & Fangen-Trainingsturm teleportieren"] = {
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
["Akil'zons Hilfe"] = {
1266613,
},
["Jan'alais Hilfe"] = {
1266615,
},
["[DNT] Ping Child"] = {
1266639,
},
["Sonnenbrunnenei"] = {
1266795,
},
["Atem von Jan'alai"] = {
1269342,
1273039,
1275803,
1306269,
},
["[DNT] Teleporting"] = {
1267156,
},
["Optische Aura des Sprungs"] = {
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
["Stellarvortex"] = {
1272603,
},
["Leerensturmproviant"] = {
1272997,
},
["Endspielgrundlagen"] = {
1272998,
},
["Mod Scale 90-110% + Illusion Cosmetic"] = {
1273079,
},
["Erbstücke von Atal'Aman: Köcher"] = {
1273365,
},
["Räucherwerk aufheben"] = {
1276079,
},
["Schub des Siegreichen"] = {
1276175,
},
["Schub des Lauerers"] = {
1276176,
},
["Schub des Berserkers"] = {
1276180,
},
["12.0 [DNT] OLD (JKP)"] = {
1276290,
},
["[DNT] Anu'shalla, Shadow's Guidance Unlocked"] = {
1276806,
},
["Giftiger Niederschlag"] = {
1277665,
1277666,
},
["Lindormis Rat"] = {
1284818,
},
["(DNT) Post Arcantina TLS Event"] = {
1278760,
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
["Blumenfunken"] = {
1280273,
},
["[DNT] Build Hex Brazier"] = {
1280303,
},
["Toxischer Erguss"] = {
1291497,
},
["[DNT] On Complete"] = {
1280920,
},
["[DNT] Ping Ambush"] = {
1281122,
},
["Teleport zum Hort der Meister"] = {
1281818,
1281819,
},
["Housing - Area Trigger Visuals - Medium Plot"] = {
1282351,
},
["Brunnen der Schattenschlangen"] = {
1283829,
},
["Brunnen der Feuerschlangen"] = {
1283830,
},
["Brunnen der Blutschlangen"] = {
1283831,
},
["[DNT] Collected one lost animal"] = {
1285004,
},
["[DNT] Remove collected one lost animal aura"] = {
1285009,
},
["Untersucht"] = {
1285677,
},
["Gespenster beschwören"] = {
1285973,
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
["In Sicherheit teleportieren abbrechen"] = {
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
["Zufälliger Name"] = {
1287698,
},
["Nachbarschaftshändler"] = {
1287729,
1287783,
},
["Zwillinge"] = {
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
["Giftige Barriere"] = {
1289294,
},
["Locate Prey Cancel [DNT]"] = {
1289418,
1329160,
},
["[DNT] Aol'ggin to Tekkan - After Wave"] = {
1289525,
},
["[DNT] Area Visuals"] = {
1290391,
1290461,
1290465,
},
["[DNT] Void Creature Portal Pointer"] = {
1290781,
},
["Durchdringender Frost"] = {
1297952,
},
["Gewaltiger Bums"] = {
1311871,
},
["Sprungkappenfeld"] = {
1297800,
},
["[DNT] PushLoot + Cancel Participation Aura"] = {
1292676,
1299108,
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
["[DNT] Ping Target"] = {
1294956,
},
["Auge"] = {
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
["Dunduns seltsame Form"] = {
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
["Energetisierter Speichel"] = {
1300400,
},
["Gasthausveranstalter"] = {
1301172,
},
["Ätzender Kodex"] = {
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
["Ensemble: Stoffrüstung des toxischen Kriegstreibers"] = {
1305268,
},
["Ensemble: Lederrüstung des toxischen Kriegstreibers"] = {
1305269,
},
["Ensemble: Kettenrüstung des toxischen Kriegstreibers"] = {
1305270,
},
["Ensemble: Plattenrüstung des toxischen Kriegstreibers"] = {
1305271,
},
["Reichweite des Skalierungsmodifikators"] = {
1306263,
},
["Naj'kulas Amulett"] = {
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
["Verfluchen!"] = {
1308503,
},
["Belebende Kälte"] = {
1308624,
},
["Riesenwuchs - 300%"] = {
1308642,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Character - Final Boss Kill"] = {
1309365,
},
["Szenen abbrechen"] = {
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
