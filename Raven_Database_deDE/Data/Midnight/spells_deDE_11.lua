local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "deDE" then return end

local spells = {
["Locus Walker Convo 4"] = {
243033,
},
["Enter Combat Conversation"] = {
243034,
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
["Sengende Blitze"] = {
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
["Teleport zu den Höhlen des Wehklagens"] = {
243054,
},
["Salzgehärteter Panzer"] = {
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
243076,
243077,
243078,
243080,
243081,
243082,
243083,
243084,
243085,
},
["Wellenereignis abgeschlossen"] = {
243066,
243067,
243068,
},
["Instabile Verbindung"] = {
243069,
},
["Victory Conversation"] = {
243071,
246087,
246088,
},
["Death Conversation"] = {
243072,
329617,
},
["Seismischer Blitzschlag"] = {
243073,
},
["Relikt herstellen"] = {
243074,
},
["Nether Dissolve Out DNT"] = {
243075,
},
["4 Second Can't Talk"] = {
243079,
},
["Friedhofsfährtenleser"] = {
243087,
},
["Detection Aura"] = {
243088,
},
["Shadow of Mephistroth Dissolve Out"] = {
243090,
},
["Schwadronsführer"] = {
243097,
243103,
243105,
},
["AI Test - Skill Marker Aura"] = {
243098,
},
["Erste Schwadron einsetzen"] = {
243099,
},
["Von der Bühne teleportieren"] = {
243101,
243528,
248241,
248242,
},
["Zweite Schwadron einsetzen"] = {
243102,
},
["Dritte Schwadron einsetzen"] = {
243104,
},
["Schwadronsführer - SPAWNS ARE NOT DONE YET, USE AT OWN RISK"] = {
243106,
},
["Bummblüten"] = {
243109,
},
["Rotten Emission Death Aura"] = {
243115,
},
["Haste Test"] = {
243119,
},
["Knüppelschwung"] = {
243124,
243153,
},
["Tomb of Sargeras - Thal'kiel - 01"] = {
243125,
243130,
},
["Blutkanalisierung"] = {
243129,
255549,
256524,
259353,
309029,
309058,
430554,
},
["Verwaiste Teufelsfledermaus"] = {
243136,
},
["Portal Trigger 02 (Red)"] = {
243137,
},
["Fröhliche Füße"] = {
243138,
246050,
},
["Wächterinnenverkleidung"] = {
243139,
},
["Tomb of Sargeras - Thal'kiel - 02"] = {
243141,
243142,
},
["Tomb of Sargeras - Thal'kiel - 03"] = {
243143,
243144,
},
["Tomb of Sargeras - Thal'kiel - 04"] = {
243145,
243146,
},
["Tomb of Sargeras - Thal'kiel - 05"] = {
243147,
243148,
243151,
},
["Pillar Cosmetic"] = {
243149,
},
["Tomb of Sargeras - Thal'kiel - 06"] = {
243150,
},
["Conversation - Wave Start"] = {
243162,
},
["Tomb of Sargeras - Thal'kiel - 07"] = {
243169,
243170,
},
["Tehd's Portal"] = {
243172,
},
["Zerschlagende Schatten"] = {
243173,
},
["Der alte K'zlotec"] = {
243181,
243186,
},
["Hozen Vaulting DNT"] = {
243185,
},
["Anmut des Klingentänzers"] = {
243188,
},
["Entdecktes verlorenes Wissen"] = {
243189,
},
["[DNT] Aluneth - Whispers About Aegwynn"] = {
243191,
243204,
243206,
243250,
243253,
243263,
243268,
},
["Intro Conversation DNT"] = {
243194,
},
["Outro Conversation DNT"] = {
243195,
},
["Gitarre"] = {
243196,
},
["Get Wyrmtongue's Cache Key DNT"] = {
243198,
},
["Odyn"] = {
243199,
},
["Sturmdrache des dämonischen Gladiators"] = {
243201,
},
["Zauberschutz der Legionsrichter"] = {
243202,
},
["Shadow Dome State"] = {
243207,
},
["Halbmondstein"] = {
243208,
},
["Gestohlener Feger"] = {
243209,
243222,
},
["Zornkanone"] = {
243211,
243235,
243437,
},
["Bluttroll beschwören"] = {
243213,
},
["~K'zlotec skalieren"] = {
243216,
},
["World - Send General Trigger 1 To Self - 5s"] = {
243218,
},
["Helyas Verachtung"] = {
243223,
},
["Beförderung - Spieler hat Gegner getötet"] = {
243225,
},
["Beförderung"] = {
243226,
439403,
},
["Elixier des unerreichten Dämonentötens"] = {
243227,
},
["Odyns Ruhm"] = {
243228,
},
["Soldat"] = {
243229,
},
["Offizier"] = {
243230,
},
["Kommandant"] = {
243231,
},
["Teufelsmeteorit"] = {
243232,
},
["Teuflischer Speichel"] = {
243238,
},
["Kill Credit - Activate Drop Pod"] = {
243239,
},
["Banner der Legionsrichter"] = {
243240,
},
["Eine schlüpfrige Romantiksaga"] = {
243244,
},
["Merkwürdiger Dimensionssplitter"] = {
243246,
},
["Fesche Augenklappe"] = {
243247,
},
["Fass mit Augenklappen beschwören"] = {
243248,
},
["~Stylish Eyepatch Tracker~"] = {
243249,
},
["Leicht amüsiert"] = {
243256,
},
["Einigermaßen aufgewühlt"] = {
243258,
},
["Ziemlich erregt"] = {
243259,
},
["Schattenhafter Selbstmord"] = {
243260,
346847,
},
["Komplett gefesselt"] = {
243261,
},
["Elunes Ermächtigung"] = {
243262,
},
["Verdammnisstein"] = {
243265,
320929,
},
["Velens Licht"] = {
243267,
1227286,
},
["Teleport: Azurmythosinsel"] = {
243270,
247215,
247217,
},
["Aegwynn Intro RP"] = {
243273,
},
["Khadgar Spawn Cosmetic"] = {
243274,
},
["Antiserum"] = {
243277,
},
["Knock off all players from Legion Ship"] = {
243278,
243279,
},
["Cosmetic Fel Beam"] = {
243287,
},
["Cosmetic Holy Beam"] = {
243288,
},
["Zorn der Zeiten"] = {
243290,
347490,
},
["Beam Conflict State"] = {
243291,
},
["Teufelsschnitter"] = {
243292,
243293,
243294,
243295,
243296,
243297,
},
["Peitsche der Dominanz"] = {
243298,
},
["Der 13. Geburtstag von WoW"] = {
243305,
},
["Virtos"] = {
243308,
},
["Beförderung - Generäle befördern"] = {
243309,
},
["Zum Exoduspunkt teleportieren"] = {
243310,
254664,
},
["Kriegsfrontgeneral"] = {
243311,
},
["Stage 4 Conversation"] = {
243312,
265211,
},
["Eredargeister nach dem Tod"] = {
243314,
},
["Stage 2 Room 1 Conversation"] = {
243316,
},
["Kostüm: Trogg"] = {
243317,
},
["Bony Xuk Backup DNT"] = {
243318,
},
["Kostüm: Stacheleber"] = {
243319,
},
["Kostüm: Ruhiger mechanischer Yeti"] = {
243321,
},
["Waffe schärfen"] = {
243322,
322749,
322762,
333484,
369521,
},
["Brauner Kampfbär"] = {
243323,
},
["Marke werfen"] = {
243325,
},
["Kriegsansporn"] = {
243327,
},
["Schattengeister"] = {
243329,
243330,
243331,
},
["Post Trash Explosion Effect"] = {
243332,
},
["All Phases [DNT]"] = {
243335,
},
["Portal zum Gefechtsstand"] = {
243337,
243340,
},
["Portal: Gefechtsstand"] = {
243338,
},
["Zum Triumviratsbruch teleportieren"] = {
243339,
},
["Legionsrichter"] = {
243341,
},
["Schiffsglocke"] = {
243342,
},
["Verschmelzender Schrecken"] = {
243346,
},
["Summon Demon"] = {
243354,
243412,
243413,
243414,
243415,
243417,
243418,
243420,
243421,
243422,
243423,
243424,
},
["Arsenal: Ausrüstung der Schwarzen Klinge"] = {
243366,
},
["Arsenal: Ausrüstung der Silbernen Hand"] = {
243367,
},
["Ping Player Aura - 10 seconds DNT"] = {
243368,
},
["Drain Life"] = {
243369,
},
["Larry Test, Lightbloom"] = {
243372,
},
["Leerenspurt"] = {
243392,
276779,
276780,
},
["Test Spell 1"] = {
243394,
},
["Summon Nethershard Mass"] = {
243403,
},
["Schattenreflexion beschwören: Hoffnungslos"] = {
243404,
},
["Nährender Peitscher"] = {
243406,
},
["Schattenreflexion beschwören: Bösartig"] = {
243407,
},
["Schattenreflexion beschwören: Klagen"] = {
243408,
},
["Terrorhornjungtier beschwören"] = {
243426,
274348,
},
["Flammen aus"] = {
243429,
},
["Taeshalachs Griff"] = {
243431,
244675,
245990,
252584,
},
["Terrorhornjungtier"] = {
243432,
243434,
},
["The Beam (DNT)"] = {
243436,
},
["Klares Wasser"] = {
243440,
},
["~Flüsterauslöser"] = {
243441,
243442,
},
["Sicherheitsstoß des Verteidigersteins"] = {
243443,
},
["Terrorhornhüter"] = {
243445,
243446,
243447,
},
["Phase Update Aura"] = {
243449,
},
["Phase Update + Fire Event"] = {
243450,
},
["Faulige Infektion"] = {
243451,
243452,
},
["Terrorhornjungtier anpingen"] = {
243453,
},
["Bug 485783 - Positioner difference depending on caster 7.2"] = {
243457,
},
["Whispers of a Frightened World Phasing"] = {
243462,
},
["~Terrorhorntraining - Fahrzeug beschwören"] = {
243475,
281189,
},
["Chaotische Infusion"] = {
243476,
243483,
330408,
},
["Werbär"] = {
243479,
243595,
},
["Cosmetic Shadow Sky"] = {
243480,
},
["Sholazar Guardian Conversation"] = {
243481,
243482,
},
["Zwielix"] = {
243499,
},
["Shrieking Hellbat Non-Target Aura"] = {
243504,
},
["Präsenz der Leere"] = {
243508,
431239,
434208,
},
["Unentrinnbare Leere"] = {
243511,
},
["Leuchtender Sternensucher"] = {
243512,
},
["Quest Abandon DNT"] = {
243515,
},
["[DNT] General Trigger 53"] = {
243519,
},
["Reiten!"] = {
243520,
},
["Wirbelnder Schatten"] = {
243529,
},
["Quell des Lichts"] = {
243532,
},
["In die Leere blicken"] = {
243535,
},
["Verbleibende Eruption"] = {
243536,
},
["Schwarze Qirajikriegsdrohne erlernen"] = {
243538,
},
["Ausbrechende Kugel"] = {
243542,
},
["Zum Schattenwachenvorstoß teleportieren"] = {
243543,
},
["Rauchenden Wichtel beschwören"] = {
243547,
},
["Fraktion"] = {
243548,
249707,
249751,
253673,
260913,
},
["Der große Stylecheck"] = {
243549,
470923,
},
["Grunzer der Horde"] = {
243551,
281584,
},
["~Speerwurfzielerfassung"] = {
243552,
},
["Heilige Geschosse"] = {
243555,
},
["Objective 3 Complete"] = {
243558,
},
["Überbleibsel der Hoffnung"] = {
243560,
},
["Q:47241 - 47244 Abandon"] = {
243562,
245123,
},
["Idle Actions DNT"] = {
243565,
},
["Cosmetic - Skull Hat DNT"] = {
243567,
},
["Pflanzenkorb tragen"] = {
243569,
243572,
},
["Klebriger Seestern"] = {
243576,
264742,
},
["Seamless Transfer to Broken Shore Scenario"] = {
243582,
},
["Create Speed Trigger"] = {
243583,
},
["Thal'kiel Dungeons - Try Talking"] = {
243585,
243586,
},
["Dungeon Finale Convo"] = {
243591,
},
["Skirmish Test Buff"] = {
243594,
},
["Cancel Aura DNT"] = {
243609,
},
["Tomb Scene [DNT]"] = {
243614,
},
["Popcorn"] = {
243617,
},
["Willkommen in Zuldazar"] = {
243620,
273059,
},
["Verbleibende Hoffnung"] = {
243621,
},
["Verbleibende Bösartigkeit"] = {
243622,
},
["Bösartiger Schwund"] = {
243623,
},
["Verbleibendes Klagen"] = {
243624,
},
["Klagender Griff"] = {
243625,
243626,
},
["Steinchen"] = {
243631,
},
["~Mogurune, visuell"] = {
243633,
250621,
},
["Teleporter Arrival"] = {
243634,
243787,
},
["~Geisterskybox"] = {
243635,
},
["Friedhof untersucht"] = {
243638,
},
["Sisters Intro Conversation"] = {
243640,
},
["Conversation Outro"] = {
243646,
243990,
246499,
249941,
250197,
},
["Nahrung essen"] = {
243647,
254929,
255124,
263557,
441949,
},
["Gefesselter Ur'zul"] = {
243651,
},
["Übles Scheusal"] = {
243652,
},
["Seele ausmerzen"] = {
243653,
},
["Drohende Furcht"] = {
243654,
243670,
},
["Ich werde Euch im Au-hu-hu-ge behalten"] = {
243655,
},
["Hit Stalactite"] = {
243674,
243692,
},
["VPP Glide Mount Test"] = {
243676,
},
["Engel"] = {
243677,
},
["Fackel halten"] = {
243679,
247256,
261692,
261772,
282578,
314644,
318431,
338723,
406084,
424548,
424678,
430245,
},
["Skalierungsmodifikator -25% bis -35%"] = {
243685,
},
["~Backpack Visual~"] = {
243686,
},
["~Quiver Visual~"] = {
243691,
},
["Lesner beschwören"] = {
243695,
},
["Mondkin verstehen"] = {
243697,
},
["Terrorhornkampftraining"] = {
243698,
},
["Knüpp beschwören"] = {
243701,
245271,
},
["Launch Personal Phase Event"] = {
243703,
},
["Anneke Lehmann beschwören"] = {
243704,
},
["Anneke ist in der Nähe"] = {
243706,
},
["Dunkler Griff"] = {
243716,
243717,
252360,
343504,
343509,
343521,
345832,
},
["Arsenal: Kriegsgleven von Azzinoth"] = {
243721,
},
["Schneeblind"] = {
243724,
374658,
396514,
},
["Massenreflexion"] = {
243739,
},
["~Activate Cheat Death Aura"] = {
243748,
},
["Red Statue Aura"] = {
243752,
},
["Blue Statue Aura"] = {
243753,
},
["Yellow Statue Aura"] = {
243754,
},
["Zonenauswahl in Zandalar"] = {
243756,
},
["Interact - Apply/Remove Red"] = {
243758,
243760,
252865,
252866,
},
["Blau"] = {
243761,
261138,
},
["Interact - Apply/Remove Blue"] = {
243763,
243764,
252859,
252860,
},
["Interact - Apply/Remove Yellow"] = {
243768,
252873,
},
["Interact- Apply/Remove Yellow"] = {
243769,
252872,
},
["Orange Aura Bun"] = {
243772,
},
["Green Aura Bun"] = {
243773,
},
["Purple Aura Bun"] = {
243774,
},
["Objective 3 - Ambush"] = {
243776,
},
["~Hopeless Refelection Dissolve Out~"] = {
243778,
},
["Credit - Agatha"] = {
243786,
},
["Verwundung"] = {
243791,
243792,
267064,
},
["Verfluchte Seele"] = {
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
["Springender Venensucher"] = {
243795,
},
["Teufelsvulkanbombe"] = {
243796,
},
["Vulkanausbruch aus geschmolzener Teufelsenergie"] = {
243797,
},
["Kartenmarkierung"] = {
243801,
},
["Kartenmarkierung (100 Meter)"] = {
243802,
},
["Temp Fire Visuals"] = {
243804,
},
["Götzen zerstören"] = {
243807,
},
["Konvoieskorte"] = {
243817,
},
["Zufälliges Lieblingskampfhaustier beschwören"] = {
243819,
},
["Outro Scene (DNT)"] = {
243824,
},
["Hauptmann Langhammer verteidigen"] = {
243826,
},
["Panisches Sprinten"] = {
243830,
},
["Schnelles Wachstum"] = {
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
["Laser Field - L to R"] = {
243834,
},
["Die Tode von Chromie"] = {
243836,
245930,
245947,
},
["Laser Field - Visual"] = {
243837,
246789,
},
["Junges Terrorhorn beschwören"] = {
243840,
},
["Junges Terrorhorn"] = {
243841,
},
["Laser Field"] = {
243842,
},
["Seelenflimmern"] = {
243844,
243845,
},
["~Terrorhorntraining - Teleport beim Verlassen des Fahrzeugs"] = {
243848,
245697,
},
["Spawn Bunny"] = {
243850,
},
["Laser Field - Targeted"] = {
243851,
},
["Verfluchte Seele - anpingen"] = {
243852,
},
["Erster Hinterhalt"] = {
243854,
},
["~Escort Start Trigger~"] = {
243856,
},
["Safe Rune State 02"] = {
243857,
},
["Hazard Rune State 02"] = {
243863,
},
["Neuanfang"] = {
243865,
},
["Hazard Rune State 01"] = {
243866,
},
["Safe Rune State 01"] = {
243868,
},
["Hazard Rune State 03"] = {
243871,
},
["Safe Rune State 03"] = {
243872,
},
["Convo - 1st Ambush"] = {
243873,
},
["Panisch!"] = {
243881,
442436,
},
["Zweiter Hinterhalt"] = {
243882,
},
["Wyvern reiten"] = {
243885,
326310,
},
["Yorrick beschwören"] = {
243887,
},
["Blaues Poolpony"] = {
243888,
347874,
347887,
347891,
},
["Schattenpirscher beschwören"] = {
243890,
248305,
254588,
254589,
254590,
},
["~Gespräch: Kaja eskortieren"] = {
243892,
},
["Auf die Andere Seite"] = {
243894,
243895,
244951,
},
["Schreckenszeckenlarve"] = {
243902,
},
["Nach Andorhal teleportieren"] = {
243905,
},
["Nach Stratholme teleportieren"] = {
243907,
302185,
},
["Zum Hyjal teleportieren"] = {
243908,
},
["Zum Brunnen der Ewigkeit teleportieren"] = {
243911,
246179,
},
["Orangefarbenes Poolpony"] = {
243913,
},
["Grünes Poolpony"] = {
243914,
},
["REUSE ME"] = {
243916,
259865,
293073,
298610,
307198,
356884,
},
["Zum Wyrmruhtempel teleportieren"] = {
243918,
247195,
247992,
},
["Pterrordax"] = {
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
["Fluch der gebundenen Seele"] = {
243924,
},
["Durchgebrannt!"] = {
243926,
},
["Geschwindigkeitsschub des Poolponys"] = {
243933,
},
["Plünderndes Planschen"] = {
243940,
244011,
},
["Niederträchtige Verderbnis"] = {
243941,
},
["Extrahierte geistige Gesundheit"] = {
243942,
},
["Terrorhorn"] = {
243944,
},
["Foliant des zerrinnenden Verstands"] = {
243952,
250998,
},
["Ein mächtiger Pirat"] = {
243955,
},
["Kontrollaura"] = {
243957,
243975,
},
["In Schlaf versetzt"] = {
243958,
},
["Distance Check"] = {
243959,
},
["Allein in der Dunkelheit"] = {
243963,
244326,
336201,
},
["Pein der Flammen"] = {
243967,
243968,
},
["Temp Torment Flame Visual"] = {
243969,
},
["Temp Torment Frost Visual"] = {
243970,
},
["Temp Torment Fel Visual"] = {
243971,
},
["Temp Torment Shadow Visual"] = {
243972,
},
["Pein der Schatten"] = {
243973,
243974,
},
["Pein des Frosts"] = {
243976,
243977,
},
["Pein der Teufelsmagie"] = {
243979,
243980,
},
["Kollabierende Welt"] = {
243983,
243984,
},
["Kill Credit: Moonkin Dance Instructor"] = {
243985,
},
["Kill Credit: Moonkin Moonfire Instructor"] = {
243986,
},
["Kill Credit: Moonkin Naptime Instructor"] = {
243987,
},
["Medaillon des lodernden Zorns"] = {
243988,
243991,
243992,
},
["Enthauptet"] = {
243993,
},
["Verwüster des Lichthimmels"] = {
243994,
243996,
},
["Calmed State"] = {
243995,
},
["Calming Wave Override"] = {
243997,
},
["Test - BJI"] = {
243998,
},
["Teufelssturmfeuer"] = {
244000,
244001,
244004,
},
["Dunkle Eruption"] = {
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
["Markieren..."] = {
244009,
},
["Nottlich beschwören"] = {
244010,
283398,
},
["Grüne Tanzstäbe"] = {
244014,
246229,
},
["Violette Tanzstäbe"] = {
244015,
246218,
246228,
},
["Portal: Xoroth"] = {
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
["Leitender Stein des Propheten"] = {
244018,
},
["Eruptierende Dunkelheit"] = {
244021,
314777,
314792,
314796,
},
["Leerenfürstbegleiter beschwören"] = {
244022,
253698,
},
["Kommandoschiffbombardement"] = {
244030,
244031,
},
["Flammenschnitt"] = {
244033,
244208,
245463,
254654,
256216,
},
["Smaragdgrüner Schattenfang"] = {
244034,
244035,
},
["Nickerchenmeister"] = {
244036,
},
["[DNT] General Trigger 16"] = {
244039,
},
["Markierte Beute"] = {
244042,
244068,
244522,
257156,
322563,
},
["Minenwagen A beschwören"] = {
244045,
},
["Minenwagen B beschwören"] = {
244046,
},
["Minenwagen C beschwören"] = {
244047,
},
["Mine Cart FX"] = {
244048,
},
["Segen des Zerstörers"] = {
244049,
244050,
},
["Ausrüstung erschaffen"] = {
244052,
285433,
},
["Seelenberührt"] = {
244053,
251444,
},
["Schattenberührt"] = {
244055,
264679,
264680,
284556,
453619,
},
["Verderbnis entzünden"] = {
244057,
244471,
},
["Trostloser Blick"] = {
244064,
244441,
244442,
244768,
},
["Wahnsinn des Verräters"] = {
244066,
244067,
},
["Last der Dunkelheit"] = {
244069,
244071,
244679,
254429,
254444,
340691,
340692,
},
["Schattenjäger"] = {
244070,
252105,
},
["Geschmolzene Berührung"] = {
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
["Körperliches Reich"] = {
244074,
},
["Mondfeuerausbilder"] = {
244076,
},
["Tanzlehrer"] = {
244079,
},
["~Kreatur - Terrorhornjungtier beschwören"] = {
244080,
},
["Flimmernde Aura"] = {
244081,
},
["Physical Realm (Cosmetic)"] = {
244087,
},
["Bildwackeleffekte"] = {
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
["Eredar Brute After Death"] = {
244090,
},
["Nekrotischer Griff"] = {
244093,
244094,
244097,
1290032,
},
["Mine Cart FX End"] = {
244096,
},
["Schwere Panzerung"] = {
244101,
},
["Kriegsfronten - Brachland - Tagesverwalter"] = {
244102,
},
["Rifu beschwören"] = {
244104,
},
["Verschlingende Sphäre"] = {
244107,
244115,
244131,
244159,
254403,
},
["~Terrorhorntraining - Kurs zurücksetzen"] = {
244117,
},
["Tyrandes Andenken"] = {
244120,
244134,
},
["~Wurmzustand"] = {
244121,
},
["Kill Credit - Beacon Placed"] = {
244123,
},
["Conversation - Notley Grabbed"] = {
244127,
},
["Portal: Rancora"] = {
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
["Verschlingende Detonation"] = {
244130,
251366,
258013,
},
["Bwu'ja inspiriert"] = {
244140,
},
["Kapsel betreten"] = {
244141,
},
["Feindliche Lüfte"] = {
244143,
},
["Portal: Nathreza"] = {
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
["Zauber erlernen"] = {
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
["Abandon - Q47242"] = {
244167,
244462,
244463,
},
["7.2.5 Raid World Boss Bonus Roll"] = {
244168,
244170,
244171,
244185,
244186,
244187,
},
["Psychische Attacke"] = {
244172,
314077,
},
["Targeting Prox Dummy"] = {
244173,
244181,
},
["Fallschirmjäger"] = {
244174,
},
["Mondkinküken füttern"] = {
244188,
},
["Fraktionsüberbrückung (Violettes Team)"] = {
244192,
},
["Fraktionsüberbrückung (Goldenes Team)"] = {
244196,
},
["Laufgeschwindigkeitsrune"] = {
244198,
468984,
1285615,
},
["Murlocsuppe"] = {
244199,
},
["Nekropole - Bwu'ja beschwören"] = {
244201,
},
["Beruhigende Lilienknospe"] = {
244203,
251122,
},
["Ensemble: Eliteschreckensplattenrüstung des stürmischen Gladiators"] = {
244210,
244211,
},
["Ensemble: Schreckensplattenrüstung des stürmischen Kämpfers"] = {
244212,
244213,
},
["Ensemble: Schreckensplattenrüstung des stürmischen Gladiators"] = {
244214,
244215,
},
["Ensemble: Eliteteufelshautrüstung des stürmischen Gladiators"] = {
244216,
244217,
},
["Ensemble: Teufelshautrüstung des stürmischen Kämpfers"] = {
244218,
244219,
},
["Ensemble: Teufelshautrüstung des stürmischen Gladiators"] = {
244220,
244221,
},
["Ensemble: Elitedrachenlederrüstung des stürmischen Gladiators"] = {
244222,
244223,
},
["Ensemble: Drachenlederrüstung des stürmischen Kämpfers"] = {
244224,
244225,
},
["Ensemble: Drachenlederrüstung des stürmischen Gladiators"] = {
244226,
244227,
},
["Ensemble: Elitekettenrüstung des stürmischen Gladiators"] = {
244228,
244229,
},
["Ensemble: Kettenrüstung des stürmischen Kämpfers"] = {
244230,
244231,
},
["Ensemble: Kettenrüstung des stürmischen Gladiators"] = {
244232,
244233,
},
["Ensemble: Eliteseidenrüstung des stürmischen Gladiators"] = {
244234,
244235,
},
["Ensemble: Seidenrüstung des stürmischen Kämpfers"] = {
244236,
244237,
},
["Ensemble: Seidenrüstung des stürmischen Gladiators"] = {
244238,
244239,
},
["Ensemble: Eliteeisenhautrüstung des stürmischen Gladiators"] = {
244240,
244241,
},
["Ensemble: Eisenhautrüstung des stürmischen Kämpfers"] = {
244242,
244243,
},
["Ensemble: Eisenhautrüstung des stürmischen Gladiators"] = {
244244,
244245,
},
["Ensemble: Eliteschuppenpanzerrüstung des stürmischen Gladiators"] = {
244246,
244247,
},
["Ensemble: Schuppenpanzerrüstung des stürmischen Kämpfers"] = {
244248,
244249,
},
["Ensemble: Schuppenpanzerrüstung des stürmischen Gladiators"] = {
244250,
244251,
},
["Ensemble: Elitesatinrüstung des stürmischen Gladiators"] = {
244252,
244253,
},
["Ensemble: Satinrüstung des stürmischen Kämpfers"] = {
244254,
244255,
},
["Ensemble: Satinrüstung des stürmischen Gladiators"] = {
244256,
244257,
},
["Ensemble: Lederrüstung des stürmischen Kämpfers"] = {
244258,
244259,
},
["Ensemble: Elitelederrüstung des stürmischen Gladiators"] = {
244260,
244261,
},
["Ensemble: Lederrüstung des stürmischen Gladiators"] = {
244262,
244263,
},
["Ensemble: Eliteringpanzerrüstung des stürmischen Gladiators"] = {
244264,
244265,
},
["Ensemble: Ringpanzerrüstung des stürmischen Kämpfers"] = {
244266,
244267,
},
["Ensemble: Ringpanzerrüstung des stürmischen Gladiators"] = {
244268,
244269,
},
["Ensemble: Teufelsgewebte Eliterüstung des stürmischen Gladiators"] = {
244270,
244271,
},
["Ensemble: Teufelsgewebte Rüstung des stürmischen Kämpfers"] = {
244272,
244273,
},
["Ensemble: Teufelsgewebte Rüstung des stürmischen Gladiators"] = {
244274,
244275,
},
["Ensemble: Plattenrüstung des stürmischen Kämpfers"] = {
244276,
244279,
},
["Ensemble: Eliteplattenrüstung des stürmischen Gladiators"] = {
244277,
244278,
},
["Ensemble: Plattenrüstung des stürmischen Gladiators"] = {
244280,
244281,
},
["~Clearing Scene~"] = {
244285,
},
["Unverwüstlich"] = {
244292,
244293,
},
["Velen Escort 2"] = {
244295,
},
["Ordensressourcen gewähren (4000)"] = {
244301,
},
["Convo - 2nd Ambush"] = {
244306,
},
["Zersplitternder Ansturm"] = {
244307,
245718,
245719,
},
["Zu den Todesminen teleportieren"] = {
244311,
},
["Schmiedender Schlag"] = {
244312,
254919,
257978,
},
["Feuermine"] = {
244313,
},
["Mächtiges Portal: Xoroth"] = {
244316,
244318,
244487,
},
["Augen des Schattenjägers"] = {
244324,
},
["Rokhan beschwören"] = {
244325,
262138,
262139,
262140,
285776,
285777,
},
["Flammenhall"] = {
244328,
},
["Ist das Lager umkämpft"] = {
244333,
244702,
244703,
},
["Dritter Hinterhalt"] = {
244334,
},
["Blitzleuchten"] = {
244339,
},
["~Camera Shake~"] = {
244340,
244341,
254270,
254272,
},
["Betrachten"] = {
244342,
258116,
1243844,
},
["Spielzeug werfen"] = {
244343,
296983,
356487,
},
["Taschenkanone"] = {
244345,
},
["~End Trigger~"] = {
244347,
},
["~Begleiterspielzeug - Apportierball - Komm hierher"] = {
244349,
},
["Unbefugtes Betreten"] = {
244350,
262334,
},
["Nekropole - Bwu'ja aufrechterhalten"] = {
244351,
},
["Barriere zerstört"] = {
244380,
},
["Segen von Karabor"] = {
244381,
244386,
},
["Despawn All"] = {
244382,
262561,
272567,
276080,
283351,
},
["Aegis der Flammen"] = {
244383,
246707,
},
["Stechende Dornenranken"] = {
244384,
},
["Gebietsauslöser erschaffen"] = {
244385,
},
["Psychische Narben"] = {
244388,
253306,
253417,
},
["Teufelsinjektion"] = {
244390,
244414,
},
["Barriere bricht"] = {
244394,
245192,
},
["Sengender Beschuss"] = {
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
},
["Dezimierung"] = {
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
["_JKL - Copy in place example"] = {
244409,
},
["~Trainingskurs-Finale"] = {
244413,
},
["Teufelslache"] = {
244415,
},
["~Terrorhorntraining - Kurs abgeschlossen"] = {
244417,
},
["Chaosimpuls"] = {
244418,
244419,
244420,
257972,
257973,
257974,
257976,
257977,
},
["Umbralverschiebung"] = {
244433,
247576,
253819,
253825,
253826,
274665,
1290152,
},
["Dreispitz"] = {
244440,
},
["Flammenbogen"] = {
244443,
244714,
},
["~Terrorhorntraining - Auren aktualisieren"] = {
244446,
},
["Plattform: Nexus"] = {
244450,
},
["Plattform: Xoroth"] = {
244454,
244455,
251144,
},
["Credit - Captain Read"] = {
244456,
},
["Interacting with Wardkeeper Malo"] = {
244461,
},
["Feindschnitter 50"] = {
244466,
},
["Entzündet"] = {
244473,
248815,
413488,
},
["Weggeschickt"] = {
244474,
},
["Seelenentschlossenheit"] = {
244475,
244619,
244633,
244634,
244637,
},
["Null Touch (DEPRECATED)"] = {
244478,
},
["Null Palm (DEPRECATED)"] = {
244479,
244483,
244503,
},
["Credit - Quartermaster Notley"] = {
244482,
},
["Credit - Ensign Yorrick"] = {
244484,
},
["Credit - Lieutenant Mace"] = {
244485,
},
["~Terrorhorntraining - Abgeschlossen"] = {
244491,
},
["Mondgeküsstes Gegengift"] = {
244493,
244495,
244496,
247409,
},
["Grid Test"] = {
244498,
},
["Kill Credit - Training Course Complete"] = {
244499,
},
["Manapaffs Verbindung: Westfall"] = {
244502,
},
["Manapaffs Verbindung: Höhlen des Wehklagens"] = {
244506,
},
["Schwesternschaft der Sargerei"] = {
244509,
},
["Beruhigende Welle"] = {
244510,
},
["Plattform: Rancora"] = {
244512,
244515,
251145,
},
["Plattform: Nathreza"] = {
244513,
245055,
245060,
251146,
},
["Leereninfiziert"] = {
244519,
251649,
296692,
300204,
304166,
307279,
1306868,
},
["Convo - Walk Through Gate"] = {
244520,
},
["~Vis Prevention~"] = {
244521,
},
["Vis Prevention - Cancel"] = {
244523,
},
["Zeremonielle Trommel"] = {
244524,
244527,
244528,
},
["~Rastakhan Begrüßung"] = {
244534,
258384,
},
["~Gespräch: Annäherung an Rastakhans Thron"] = {
244535,
},
["Stachelfrucht beschwören"] = {
244545,
},
["Mortal Strike Test"] = {
244546,
},
["Chromie"] = {
244549,
},
["Die Zukunft!"] = {
244550,
},
["Segen von Akunda - TEMPORÄR"] = {
244553,
},
["Tod des Seelenrückstands"] = {
244558,
},
["Q: 47248 Accepted"] = {
244564,
},
["Q: 47248 Objective"] = {
244565,
},
["Q: 47248 Chipped Urn"] = {
244566,
},
["Q: 47248 Weathered"] = {
244567,
},
["~Liebe muss sterben abgeschlossen"] = {
244568,
244569,
},
["Geistertrommel"] = {
244573,
},
["Cosmetic - Raptor Plushie Hat DNT"] = {
244577,
},
["Leerenschlick"] = {
244588,
1251533,
1251534,
},
["Trostloser Pfad"] = {
244589,
244767,
244825,
244831,
244833,
},
["Geschmolzene heiße Teufelsenergie"] = {
244590,
},
["Credit - Escape into Gol Inath"] = {
244592,
},
["Entzogene Seele"] = {
244595,
244600,
244615,
319537,
},
["Dunkler Ausstoß"] = {
244599,
249994,
291416,
358241,
1290434,
},
["Verdichtete Leere"] = {
244602,
246139,
282524,
1277350,
},
["Coalesced Void Spawn In"] = {
244603,
},
["Ryuli - Clone Prevention Aura"] = {
244604,
},
["Ryuli Area Trigger Aura"] = {
244605,
},
["[DNT] - Credit Ritualists Dead"] = {
244606,
},
["Geist beschwören - Trommelschlag"] = {
244609,
},
["DEBUG"] = {
244611,
},
["Ewige Flammen"] = {
244612,
244613,
244661,
244664,
245153,
245211,
245277,
},
["Schild aktivieren"] = {
244617,
371127,
},
["Leerenenergie entfesseln"] = {
244618,
},
["Stangenwaffe aufrecht halten"] = {
244622,
},
["Seelenermächtigung"] = {
244629,
327022,
327139,
338411,
338525,
338924,
338928,
344991,
347054,
347055,
347058,
353744,
353745,
356854,
356855,
},
["Brennende Schmerzen"] = {
244631,
452406,
453286,
},
["Balsam auftragen"] = {
244636,
},
["Fixate Phase Aura"] = {
244646,
},
["Klagegeist beschwören"] = {
244652,
244654,
244655,
257680,
},
["Maske von Gee'dae"] = {
244658,
},
["Legion Cruiser Cosmetic"] = {
244660,
},
["Send Event: Alleria Appears"] = {
244662,
},
["Calming Crystal Draenei Spawn"] = {
244666,
},
["Boss DEBUG Script"] = {
244669,
},
["Sicht von Gee'dae"] = {
244671,
},
["Verlangsamende Sande"] = {
244672,
244707,
244726,
377838,
},
["Alleria Peers into the Void"] = {
244673,
250677,
},
["Debug Weather"] = {
244674,
},
["Transportportal"] = {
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
["Meteorschwarm"] = {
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
["Lodernder Knall"] = {
244681,
245021,
},
["[DNT] - Credit Talk To Tokka"] = {
244683,
},
["[DNT] - Credit Talk To Javani"] = {
244685,
},
["Taeshalachtechnik"] = {
244688,
256208,
},
["Kill Credit - Inspect Abandoned Altar"] = {
244691,
},
["Welle der Flamme"] = {
244693,
244718,
244736,
247158,
254257,
},
["Anpeilen"] = {
244696,
},
["Energiegewinn"] = {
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
["Kill Credit - Inspect Naaru Figurine"] = {
244698,
},
["Teleport To Scenario DNT"] = {
244700,
},
["Kill Credit - Inspect Wall Scrawling"] = {
244701,
248862,
},
["Calming Beam Helper Version"] = {
244708,
},
["Lichtgeschmiedete Batterie beschwören"] = {
244710,
255314,
255315,
},
["Spektrale Pterrorschwinge"] = {
244712,
},
["Q: 47250 Accepted"] = {
244715,
244723,
},
["Mächtiges Portal: Rancora"] = {
244717,
246081,
246082,
},
["~Kil'jaeden Outro~"] = {
244719,
246240,
},
["KI-Zauber - Aufschließen"] = {
244720,
244727,
244873,
244876,
},
["Umbralejektion"] = {
244731,
244732,
1269408,
1270212,
1272074,
1286735,
1286736,
1286737,
},
["Pein von Khaz'goroth"] = {
244733,
250333,
259066,
},
["TBC Timewalking RAID Marker"] = {
244735,
},
["Durchbohrendes Licht"] = {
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
["Pein von Norgannon"] = {
244740,
250334,
259069,
},
["Zo'bal betreten"] = {
244741,
},
["Drekal ist in der Nähe"] = {
244746,
},
["Drekal beschwören"] = {
244747,
248832,
},
["Schattenjagd"] = {
244749,
246658,
},
["Heulende Dunkelheit"] = {
244751,
245538,
},
["Flug nach Zul'jan"] = {
244752,
269365,
},
["Arkhaans Gebete"] = {
244754,
244755,
244757,
244759,
244760,
244822,
},
["Pein von Golganneth"] = {
244756,
249793,
259070,
},
["~Gespräch mit Gallywix & Nathanos - Zocalo"] = {
244765,
},
["Seelengebunden - Anfang"] = {
244766,
},
["Umbraltentakel"] = {
244769,
1263537,
1263538,
1263539,
1268722,
},
["Summon Tentacle Immunity"] = {
244771,
},
["Remove Summon Tentacle Immunity"] = {
244772,
},
["Schnappendes Schlitzen"] = {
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
["Hungernde Gleve"] = {
244785,
257938,
},
["7.0 Dungeon - Cathedral of Eternal Night - Bonus Roll Prompt - Boss 04"] = {
244786,
},
["Weiter Scherenhieb"] = {
244787,
270846,
275078,
276775,
450509,
1239601,
},
["~Rokhans sprechender Kopf"] = {
244788,
},
["Terrorhorntraining - Fahrzeug verlassen - Controller anpingen"] = {
244791,
},
["Taeshalachs brennender Wille"] = {
244792,
},
["~\"Der nächste Schritt\" bei Abbruch"] = {
244796,
},
["Jungtiere unterwegs"] = {
244797,
},
["Schwärzendes Inferno"] = {
244798,
244801,
},
["~Animationsersatz - Neuer Betrunkener"] = {
244807,
},
["Everybody Scream AoE Dummy"] = {
244815,
},
["Warpfeld"] = {
244821,
244824,
},
["Teufelsmiasma"] = {
244826,
},
["Netherböe"] = {
244834,
},
["Pulsierende Leere"] = {
244841,
244842,
244843,
428428,
469963,
469964,
472681,
1262521,
1262522,
},
["Lodernde Fackel"] = {
244846,
},
["8.0 Town Crier - Offhand Scroll"] = {
244848,
274049,
},
["8.0 Town Crier - Offhand Scroll Open"] = {
244851,
274048,
},
["Ätzende Detonation"] = {
244853,
244864,
329748,
},
["8.0 Carry Barrel New Anim"] = {
244863,
},
["Knockdown Area Trigger Ping Creator"] = {
244865,
},
["Knockdown Area Trigger"] = {
244866,
},
["8.0 Carry Sack New Anim"] = {
244867,
},
["Scrubbing Floor (w/ brush + bubbles)"] = {
244868,
},
["Q47529 Abandon"] = {
244871,
},
["8.0 Carry Crate New Anim"] = {
244874,
303500,
},
["Verderbte Aegis"] = {
244894,
254022,
},
["Visionen der Dunkelheit"] = {
244895,
},
["Ritual der Zurückgelassenen"] = {
244896,
252462,
},
["Update Interactions DNT"] = {
244897,
},
["Tötet mich"] = {
244898,
},
["Präzisionsschuss"] = {
244900,
428377,
},
["Katalysierende Präsenz"] = {
244901,
244903,
},
["Teufelsschildemitter"] = {
244902,
255140,
},
["Teufelsschild aktivieren"] = {
244907,
},
["Dunkles Ableben"] = {
244911,
244913,
244917,
},
["Essenz aussaugen"] = {
244915,
244918,
246805,
},
["Leerengeißel"] = {
244916,
248733,
255284,
},
["Gespräch: Auf in die Dünen"] = {
244919,
246649,
246651,
246652,
246665,
},
["Hellfire Rune Visual"] = {
244921,
},
["Umbral Lasher Base Visual"] = {
244924,
},
["Teufelsseidennetz"] = {
244926,
244942,
244946,
244948,
244949,
244952,
},
["Leerenkrümmung"] = {
244934,
244940,
1242840,
1282348,
},
["Verstärkte Tentakel beschwören"] = {
244943,
245037,
},
["Pyromantin beschwören"] = {
244944,
},
["Großer Auftritt"] = {
244950,
330708,
330709,
454769,
},
["Klagender Wall"] = {
244953,
244954,
244955,
245001,
},
["Verstärkungszähler"] = {
244958,
},
["Die Schlängelnden Ebenen"] = {
244960,
244961,
},
["Seele geht weiter"] = {
244963,
},
["Wagen zerren"] = {
244964,
},
["Leerenkern"] = {
244965,
1282247,
1282248,
1282250,
},
["Schattenverzehrung"] = {
244966,
},
["Leerenkern beschwören"] = {
244967,
},
["Der Dunkelheit nachgeben"] = {
244968,
},
["Der Leere hingegeben"] = {
244970,
},
["Seelenkugel"] = {
244977,
250944,
1291520,
},
["Seele absorbiert"] = {
244978,
},
["Mounting Check Aura"] = {
244981,
},
["~PvP-Talente aktivieren"] = {
244983,
},
["Azerite Credit"] = {
244990,
},
["Plant Bomb Trigger"] = {
244995,
246354,
246355,
246356,
},
["Kill Bat Trigger"] = {
244997,
},
["~Plant Bomb Override~"] = {
245003,
},
["~Void Tentacle Proc~"] = {
245006,
},
["Glitschige Schale"] = {
245009,
245012,
},
["Seele der Schattenklinge"] = {
245011,
247509,
},
["Gleichgewicht des Braumeisters"] = {
245013,
},
["Latente Eruption"] = {
245014,
245018,
},
["Wahl des Loas von Nazmir"] = {
245019,
},
["Brennender Überrest"] = {
245022,
245023,
},
["Vernichtendes Feuer"] = {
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
["Aufziehende Leere"] = {
245028,
249346,
1266823,
},
["Powerakkorde"] = {
245031,
245032,
245140,
},
["Aus den Socken"] = {
245034,
},
["Blood Dissolve In"] = {
245044,
324504,
},
["Verstärkter dunkler Schlag"] = {
245045,
},
["Cosmetic - Raptor Eating - DNT"] = {
245047,
},
["Greif heilen"] = {
245048,
},
["Codebuch der Armee des Lichts erschaffen"] = {
245051,
},
["Den Schatten rufen"] = {
245052,
245054,
},
["Zweite Nachricht erschaffen"] = {
245053,
},
["Dunkle Zerstörung"] = {
245059,
245064,
341865,
},
["Gelegenheitsfan"] = {
245063,
},
["Echter Fan"] = {
245065,
},
["Hardcore-Fan"] = {
245066,
},
["Vollgestopft"] = {
245068,
247783,
335367,
467924,
467925,
1240377,
1285031,
},
["Zehrende Düsternis"] = {
245075,
},
["Versehrende Schatten"] = {
245077,
245100,
245149,
245151,
},
["Portal: Der Schwarze Tempel"] = {
245079,
245111,
245173,
245411,
},
["Wagen der Straßenkinder freigeben"] = {
245084,
},
["Water Boss Cosmetic"] = {
245091,
},
["Verstaubt"] = {
245092,
},
["Dämonische Welle"] = {
245095,
},
["Größter Fan"] = {
245102,
},
["Benebelnde Schatten"] = {
245104,
245118,
},
["Stagediving"] = {
245105,
246701,
246702,
},
["[DNT]Conversation - Post Fight With Jhasan"] = {
245110,
},
["[DNT] - Credit Rescue Mutumba"] = {
245112,
},
["Ekelblut"] = {
245114,
},
["Ekelhafter Ausbruch"] = {
245115,
},
["Nachricht erhalten"] = {
245120,
},
["Entropische Druckwelle"] = {
245121,
246638,
253290,
1269378,
},
["Abandon - Q47241 - 47244"] = {
245122,
},
["Kanonenwahl"] = {
245124,
},
["Transform Invisible Cannon"] = {
245125,
},
["Erhebt Euch, Antaen"] = {
245132,
},
["Sandbeschuss"] = {
245141,
},
["Zem'lans verfluchter Schatz"] = {
245147,
},
["In die Menge"] = {
245148,
},
["Yeaaaah!"] = {
245152,
},
["Oooooh yeah!"] = {
245154,
},
["Uuuaaaaaah!"] = {
245155,
},
["Ewigbrennendes Licht"] = {
245157,
},
["Kill Credit TK Lahzarrun"] = {
245158,
},
["Entropische Mine"] = {
245159,
245161,
245304,
257262,
},
["Bass"] = {
245160,
},
["Erdrückende Düsternis"] = {
245163,
245240,
},
["Fragment der Verzweiflung"] = {
245164,
245165,
245177,
1261647,
},
["Reflektierender Schild 2"] = {
245170,
},
["Set Vignette Record Override Points DNT"] = {
245171,
},
["Disruptorsignal beschwören"] = {
245174,
255147,
},
["Leerenriss öffnen"] = {
245176,
},
["Intro Convo DNT"] = {
245182,
},
["Auf dem Wyrmruhtempel"] = {
245183,
},
["Crash Targeting Aura"] = {
245187,
},
["Glitschige Schale herstellen"] = {
245195,
},
["Void Tendrils 01"] = {
245197,
},
["Void Tendrils 02"] = {
245198,
},
["Sonnenfeuersturzflug"] = {
245199,
251219,
},
["~Ping Mace~"] = {
245201,
},
["Void Tendrils 03"] = {
245202,
},
["Void Tendrils 04"] = {
245203,
},
["Leerendezimierung"] = {
245206,
},
["Zweihandangriff"] = {
245207,
},
["Send Portal Open Event"] = {
245209,
},
["Dummy Ping Boss"] = {
245210,
},
["Boss Stalker Transform"] = {
245212,
},
["Q: 47248 Battered"] = {
245214,
},
["Crash Targeting Aura (No Players)"] = {
245216,
},
["Q: 47248 Broken Urn"] = {
245217,
},
["Q: 47248 Dusty Urn"] = {
245220,
},
["Cannon Shield State"] = {
245222,
},
["Q: 47248 Waterlogged"] = {
245223,
},
["Oberbefehl"] = {
245227,
245229,
},
["Seelengebunden - Mambu"] = {
245232,
},
["Seelengebunden - Gee'dae"] = {
245233,
},
["Aus der Leere"] = {
245235,
245236,
247911,
},
["Void Despair Visual Aura"] = {
245238,
},
["Überrest der Qual"] = {
245241,
245242,
245244,
249057,
249058,
},
["Dunkle Resonanz"] = {
245246,
245247,
245487,
307357,
343089,
},
["Leerenwandeln abbrechen"] = {
245248,
253034,
},
["Teekränzchen"] = {
245251,
268504,
339166,
339167,
1229293,
},
["Kill Credit: Any Cannon Destroyed"] = {
245252,
255261,
255262,
},
["Tödliche Blässe"] = {
245255,
},
["Zorn des Propheten"] = {
245262,
246222,
},
["Ernten..."] = {
245269,
},
["~Mace Vis Controller~"] = {
245273,
},
["~Mace Vis Controller Cancel~"] = {
245274,
},
["Leerenfalle"] = {
245278,
245873,
246027,
470698,
},
["Credit - Crossbows Active"] = {
245279,
},
["Leerenkollaps"] = {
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
["Chromie RP: All Convos Done"] = {
245283,
},
["Spitzhacke"] = {
245284,
268499,
277865,
},
["Mächtige Vernichtung"] = {
245287,
245288,
245354,
},
["Mächtige Dezimierung"] = {
245294,
},
["Schatten kochen"] = {
245295,
255223,
},
["Event - Guards Attack"] = {
245297,
},
["Sengender Sturm"] = {
245301,
246014,
254653,
256225,
},
["Create Arena Trigger"] = {
245306,
265940,
},
["Sturm der Finsternis"] = {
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
["Misstrauisch"] = {
245308,
309746,
338580,
354061,
},
["Tee einschenken"] = {
245309,
},
["GDI Pedestal - Cloth Vendor"] = {
245311,
},
["Q: 47248 Ancient Urn"] = {
245313,
},
["Q: 47248 Guranteed Urn"] = {
245318,
},
["Gehängt"] = {
245319,
},
["GDI Pedestal - Leather Vendor"] = {
245320,
},
["GDI Pedestal - Mail Vendor"] = {
245321,
},
["GDI Pedestal - Plate Vendor"] = {
245322,
},
["GDI Pedestal - Trinket Vendor"] = {
245323,
},
["GDI Pedestal - Accessories Vendor"] = {
245324,
},
["GDI Pedestal - Legendary Vendor"] = {
245326,
},
["Fettes Brett"] = {
245327,
},
["Netherverschiebung"] = {
245332,
1223426,
},
["Totstellen erschaffen"] = {
245333,
312607,
337684,
},
["Teufelskugelschild"] = {
245334,
},
["Heiliges Bombardement"] = {
245335,
245336,
},
["GDI Pedestal - Relic Vendor"] = {
245339,
},
["GDI Pedestal - General Vendor"] = {
245340,
},
["GDI Pedestal - Enchants Vendor"] = {
245341,
},
["Feed Moonkin Hatchling (Visual)"] = {
245342,
},
["Feed Moonkin Hatchling (Visual - Poo)"] = {
245345,
},
["Titanische Konzentration"] = {
245346,
245704,
245825,
251086,
},
["Titanischer Impuls"] = {
245348,
245349,
},
["Ancient Troll Spirit - Visual"] = {
245352,
},
["GDI Pedestal - Tier Vendor"] = {
245353,
},
["~Kopfjäger Jo: Nachspiel"] = {
245356,
},
["Wachsende Verzweiflung"] = {
245360,
245362,
329619,
329623,
336182,
},
["Leerenbrunnen"] = {
245361,
245365,
245373,
},
["Großes Sperrfeuer"] = {
245366,
245368,
},
["Glühwürmchen sammeln"] = {
245367,
246096,
340097,
},
["Banner für Schildhand"] = {
245369,
},
["Der Sinistre Grat"] = {
245370,
245371,
250546,
250547,
},
["Artefaktmodifizierung für Zeitwanderungen"] = {
245372,
},
["Blood Spirit Cosmetic Spell with Hover"] = {
245374,
},
["Mojostrahl"] = {
245375,
},
["Mojobarrierenstrahl"] = {
245378,
},
["Auslöser in der Nähe eines Boots"] = {
245380,
},
["Finns zielsicherer Schuss"] = {
245381,
245619,
},
["Naarutrauer"] = {
245393,
245396,
248535,
1254256,
},
["Zum Angriff markieren!"] = {
245398,
},
["Angriff!"] = {
245399,
245400,
277702,
292151,
292154,
354339,
382431,
392274,
392290,
392428,
392431,
392433,
432511,
444424,
1233584,
1259633,
1262291,
},
["Credit - Captain Denholm"] = {
245401,
},
["Conversation - Enter Drustvar"] = {
245407,
},
["~Trainingscontroller beschwören"] = {
245427,
},
["Patch - Mod Aura Vision - Quest Zone-Specific 1"] = {
245428,
},
["Maintain Controller Bunny"] = {
245429,
},
["Kanalisierter Zauber (Vorlage)"] = {
245430,
},
["Flick steht"] = {
245432,
},
["~Kampf-1-Eingangstor beschwören"] = {
245433,
},
["Cancel Aura and Update Phase"] = {
245434,
},
["~Kampf-1-Eingangstor öffnen"] = {
245435,
},
["~Kampf-1-Ausgangstor beschwören"] = {
245436,
},
["Schiffssignal"] = {
245437,
},
["Prayer of Healing (Sarah's Precast Missile Test)"] = {
245438,
245448,
},
["Void Rift State"] = {
245439,
},
["~Billboard RP~"] = {
245441,
},
["Conversation - Billboard"] = {
245443,
},
["Höllenturm 1"] = {
245447,
},
["Teufelssaurier beschwören"] = {
245450,
267282,
},
["Prayer of Mending"] = {
245451,
245452,
245453,
},
["~Trainingskurs - Teufelssaurier & Treiber anpingen"] = {
245454,
},
["Frostfalle werfen"] = {
245456,
245457,
},
["~Treiber 1 beschwören"] = {
245460,
},
["~Finaltreiber beschwören"] = {
245461,
},
["~Treiber 3 beschwören"] = {
245462,
},
["Opfer an Froschloa darbieten"] = {
245464,
},
["Zulsan suchen"] = {
245465,
},
["Zulsan beschworen"] = {
245466,
},
["Geistermaske"] = {
245469,
248675,
},
["Sandhaufen"] = {
245476,
280298,
280357,
280414,
280471,
},
["Schlag des Sturms"] = {
245479,
388979,
388980,
389812,
},
["Aegwynn Intro Conversation"] = {
245480,
},
["Dunkle Experimente"] = {
245483,
252680,
252681,
252683,
252684,
252685,
},
["[DNT] Frog Loa Offering Event Tracking Aura"] = {
245488,
},
["~Shadow Dissolve In (Slow)"] = {
245490,
},
["Glühwürmchen freilassen"] = {
245491,
},
["~GDI Pedestal - Keystone Vendor"] = {
245492,
},
["Astralstrahl"] = {
245493,
461141,
1227305,
1227306,
1245450,
},
["Opfergabe fehlgeschlagen"] = {
245494,
},
["Trigger Remove Stack of Throw Meat"] = {
245496,
},
["Trigger Remove Stack of Release Glowflies"] = {
245497,
},
["Abfeuern"] = {
245500,
253633,
277023,
279907,
281167,
282400,
451565,
463087,
},
["Drachensturzflug"] = {
245501,
245503,
},
["Remove Stack of Offering Event Aura"] = {
245502,
},
["Heulende Schatten"] = {
245504,
249212,
},
["Blitz gefangen"] = {
245507,
},
["Infernal Tower Visual"] = {
245508,
},
["Verderbende Leere"] = {
245510,
246591,
246592,
249077,
254614,
284395,
},
["Umbralermächtigung"] = {
245512,
245517,
245519,
1229084,
},
["Auswurf der Dezimiererkanone"] = {
245515,
},
["Begegnung zurücksetzen"] = {
245516,
},
["Update Phase - Delay 10s"] = {
245521,
},
["Entropischer Nebel"] = {
245522,
254613,
1232287,
},
["Auswurf der Vernichterkanone"] = {
245527,
},
["[DNT] Trigger Remove Meat"] = {
245528,
},
["[DNT] Trigger Remove Flies"] = {
245529,
},
["Update Phase - SendEvent + UpdatePhase"] = {
245531,
},
["Cosmetic Transform"] = {
245534,
253847,
253853,
},
["Lichaura"] = {
245535,
},
["Eskorte freigeben"] = {
245536,
},
["Seelenkristall schmieden"] = {
245537,
},
["~Chromie Interact OK"] = {
245539,
},
["Teufelsanpassung"] = {
245542,
},
["~GDI Pedestal - Teleport NPC"] = {
245545,
},
["50.000 Gold"] = {
245547,
},
["~GDI Pedestal - Gold Vendor"] = {
245548,
},
["[DNT] Summon a Bunch of Glowflies"] = {
245553,
},
["[DNT] Trigger Throw Meat Visual"] = {
245554,
},
["[DNT] Throw Meat Visual"] = {
245555,
},
["~Kampf-1-Ausgangstor öffnen"] = {
245560,
},
["Aggressiver Stoß"] = {
245561,
},
["Warteschlange für Zeitwanderung: Der Schwarze Tempel"] = {
245562,
},
["Verspielter Biss"] = {
245563,
},
["Lesner zerschmettern"] = {
245564,
},
["~Kampf-1-Eingangstor schließen"] = {
245567,
},
["Krokuun"] = {
245568,
245569,
},
["Lichtgeschmiedetes Signal - Ankunft"] = {
245570,
},
["Andere zerschmettern"] = {
245576,
},
["Schreckenslordaura"] = {
245577,
},
["Satyraura"] = {
245578,
},
["Leerengottaura"] = {
245579,
},
["~Spielercharakter Aura überprüfen"] = {
245580,
},
["Flammen von Taeshalach"] = {
245581,
245582,
245583,
},
["Teleport: Rückkehr nach Karazhan"] = {
245588,
},
["~Kampf-1-Ausgangstor schließen"] = {
245589,
},
["Energetisches Zerfetzen"] = {
245591,
},
["AI Regen / Crit"] = {
245594,
264071,
281824,
284397,
292578,
292657,
292758,
292780,
295235,
295334,
296952,
297414,
430526,
},
["Pyresoul Rune Visual"] = {
245596,
},
["Brandseelenkanone"] = {
245598,
},
["Implosionskollaps"] = {
245599,
245602,
},
["Beschleunigte Aggression"] = {
245600,
247750,
247760,
247902,
247904,
},
["Umbralblitz"] = {
245601,
249350,
254621,
1275583,
},
["Entschlossenheit des Drachen"] = {
245604,
},
["Chronocharisma - Passiv"] = {
245607,
},
["Deckungszauber"] = {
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
296098,
296427,
307173,
314705,
},
["Broken Shore Treasure Daily [DNT]"] = {
245609,
},
["Münzen der Luft"] = {
245616,
245645,
},
["Insel abgeschlossen"] = {
245618,
},
["~Spinnenabstieg von Decke"] = {
245624,
},
["Wirbelnder Säbel"] = {
245627,
245629,
245630,
245634,
246486,
},
["Ungezügelte Flamme"] = {
245631,
245632,
246060,
},
["Cosmetic - Question Mark White"] = {
245633,
},
["Violettes Allianzteam"] = {
245635,
},
["Entsühnt"] = {
245637,
},
["Harte Schale"] = {
245638,
265133,
},
["Shuriken-Combo"] = {
245639,
245640,
},
["Caster Revamp - Cast Sweep"] = {
245646,
},
["Leerenrage"] = {
245647,
245648,
245649,
245650,
245651,
},
["Schlangen in einer Kiste"] = {
245654,
},
["Leerenbogen"] = {
245655,
245656,
426283,
430805,
1233305,
},
["Tafel platzieren"] = {
245666,
245667,
245668,
245669,
245670,
},
["Flammen von Khaz'goroth"] = {
245671,
245674,
245937,
},
["Caster Revamp - Cast Curse"] = {
245675,
},
["Caster Revamp - Cast Strong"] = {
245676,
},
["Caster Revamp - Cast Strong Up"] = {
245679,
},
["Ensemble: Managetränktes Ornat"] = {
245680,
},
["Caster Revamp - Cast Strong Out"] = {
245681,
},
["Caster Revamp - Cast Twist Up"] = {
245682,
},
["Ensemble: Gewand des Obsidianpirschers"] = {
245683,
},
["Ensemble: Der'izurüstung"] = {
245684,
},
["Ensemble: Rechtschaffene Kampfplatte"] = {
245685,
},
["Modisch!"] = {
245686,
},
["Dunkler Schatten"] = {
245687,
443346,
443352,
443362,
},
["~Zerbrechbare Barriere 1 beschwören"] = {
245695,
},
["Door Visuals"] = {
245696,
249432,
},
["Legion Assault Scenario Quest Reset [DNT]"] = {
245699,
245700,
245701,
245702,
},
["~Terrorhorntraining - Fahrzeug verlassen"] = {
245711,
},
["Gabelblitz"] = {
245712,
274027,
327865,
428331,
1296719,
},
["Infusionen aufheben"] = {
245713,
},
["~Zerbrechbare Barriere 2 beschwören"] = {
245714,
},
["Barriere öffnen"] = {
245716,
245717,
},
["Dunkle Wunde"] = {
245722,
254582,
},
["Himmelsjäger von Sturmwind"] = {
245723,
},
["Abfangjäger von Orgrimmar"] = {
245725,
},
["~Dump Auras"] = {
245726,
},
["Modenotfall"] = {
245730,
},
["Camera: Test - IGC"] = {
245732,
},
["~Terrorhorntraining - Quest löschen"] = {
245733,
},
["Dunkles Verwelken"] = {
245735,
},
["Leerenverwunden"] = {
245736,
254583,
260199,
274242,
277525,
309894,
309997,
317021,
},
["Schick!"] = {
245743,
},
["Inkrot Transmog Test Spell"] = {
245755,
},
["Nomis Snacks"] = {
245760,
},
["Nomi Snacks Visual"] = {
245761,
},
["Essenz der Lebensbinderin"] = {
245764,
253875,
},
["Leerenkollision"] = {
245766,
245773,
},
["Dunkler Durchbruch"] = {
245774,
245775,
},
["Startlinienfeuerwerk"] = {
245776,
},
["Pod Spawn Transition Cosmetic Missile"] = {
245777,
245785,
},
["Umbraleffusion"] = {
245778,
245780,
},
["Brandung des Lebens"] = {
245781,
245782,
245786,
253874,
254506,
255079,
},
["Dunkle Verschiebung"] = {
245783,
245784,
245789,
254070,
254071,
254072,
},
["Gehärtete Verteidigung"] = {
245788,
},
["Pod Retreat Transition Cosmetic Missile"] = {
245791,
245793,
},
["Leerenharpune"] = {
245795,
245796,
245797,
},
["Verheerende Dunkelheit"] = {
245800,
245801,
245802,
245803,
245806,
},
["Schriftrolle des Leerrufers"] = {
245805,
},
["Umbralflankierung"] = {
245819,
245820,
245821,
245829,
245837,
247245,
247246,
},
["Unentrinnbarer Alptraum"] = {
245822,
},
["Sean's Test Spell"] = {
245828,
},
["Macht des Froschloas"] = {
245831,
245832,
265126,
265128,
},
["Abspringen"] = {
245833,
259715,
265670,
274956,
432172,
},
["Broken Shore Nether Portal onDeath [DNT]"] = {
245834,
245846,
},
["Immunität während Umbralflankierung"] = {
245840,
},
["Caster Revamp - Warlock Ready"] = {
245841,
},
["Caster Revamp - Mage Ready"] = {
245843,
},
["Ticker-Timer"] = {
245845,
},
["Ticker-Timer abbrechen"] = {
245847,
},
["Caster Revamp - Druid Ready"] = {
245848,
},
["Caster Revamp - Shaman Ready"] = {
245849,
},
["Quest am Smaragddrachenschrein starten"] = {
245850,
},
["Bauchschmettern"] = {
245852,
245855,
},
["Caster Revamp - Priest1 Ready"] = {
245853,
},
["Caster Revamp - Priest2 Ready"] = {
245854,
},
["Alptraumfänger"] = {
245863,
245865,
},
["Quest starten: Giftzahnrufer Sk'eth"] = {
245867,
},
["Dunkler Sprung"] = {
245875,
245880,
245886,
273657,
273658,
324842,
324849,
1215313,
},
["Wrack der Goldkelch"] = {
245876,
245878,
},
["Planetary Shift"] = {
245881,
245887,
},
["Gift verströmen"] = {
245883,
},
["Stromschlaghieb"] = {
245884,
},
["The Libation's Landing - Abandon"] = {
245893,
},
["Omniteufelskanalisierung"] = {
245899,
248706,
},
["Norgannons spektrales Heer"] = {
245904,
245906,
245908,
245909,
245910,
245921,
246366,
},
["Geschmolzene Überreste"] = {
245905,
245916,
},
["Flammenschöpfung"] = {
245911,
},
["Flammen an"] = {
245912,
},
["Isoliert"] = {
245914,
},
["Punktgenauer Sprung"] = {
245925,
245929,
245974,
245976,
},
["Großer Stoß"] = {
245932,
245936,
245986,
247155,
},
["Wut von Golganneth"] = {
245933,
246488,
246489,
246739,
246763,
246769,
246770,
246772,
258065,
260806,
},
["Kruuls Entschlossenheit"] = {
245941,
},
["Lausiger Fallschirm"] = {
245942,
245943,
},
["Broken Shore Nether Portal Daily [DNT]"] = {
245944,
},
["Rasche Dekompression"] = {
245946,
245950,
245954,
},
["~World Boss Damage Reduction"] = {
245948,
},
["Tollkühner Abstieg"] = {
245952,
},
["Mächtigen Funken beschwören"] = {
245955,
245956,
245957,
},
["Empowered Ember Cosmetics"] = {
245958,
},
["Teleport Disconnected Highmountain Scenario Player"] = {
245959,
},
["Mächtige lohende Eruption"] = {
245960,
},
["[DNT] General Trigger 1 If Quest Complete"] = {
245961,
},
["~Red Dragonshrine Gossip Complete"] = {
245962,
},
["~Black Dragonshrine Gossip Complete"] = {
245963,
},
["~Green Dragonshrine Gossip Complete"] = {
245964,
},
["~Blue Dragonshrine Gossip Complete"] = {
245965,
},
["Illusion bannen"] = {
245966,
312596,
312616,
312701,
312716,
315737,
321213,
321435,
351205,
},
["Wackelige Planke"] = {
245968,
279979,
279980,
279982,
279985,
},
["Tasse Wasser"] = {
245972,
},
["Zwei Tassen Wasser"] = {
245975,
},
["Streckenposten"] = {
245979,
245980,
1279528,
},
["Hunted Phase Aura"] = {
245982,
},
["Dunkler Schleier"] = {
245985,
260237,
325476,
335141,
335142,
1282588,
},
["Gründlich polieren"] = {
245988,
},
["Versengendes Feuer"] = {
245993,
245994,
245995,
246036,
},
["Arkankugelabwehr"] = {
246005,
},
["Aus der Teufelsmacht"] = {
246009,
},
["Arcane Orb Volleyball 1"] = {
246010,
},
["Arcane Orb Volleyball 2"] = {
246011,
},
["Umbralschleier entfernen"] = {
246013,
},
["Geplünderte Beute beschwören"] = {
246015,
},
["Geplünderte Beute, visuell"] = {
246017,
246018,
246020,
},
["Zerbrochene Flasche"] = {
246021,
279087,
},
["8.0 Town Crier - Bell and Scroll"] = {
246022,
},
["~Trainingskurs - Teufelssaurier anpingen"] = {
246024,
},
["Unwiderlegbare Wahrheit"] = {
246025,
},
["~Terrorhornkampftraining - Immunität"] = {
246028,
},
["Kristallmatrix"] = {
246031,
},
["Geisterrune"] = {
246033,
},
["[DNT] General Trigger 99"] = {
246040,
262416,
1244115,
},
["Generisch - Selbst sofort töten - Blutig"] = {
246041,
},
["Kill Credit Speak to Romuul"] = {
246044,
},
["Kill Credit Vindicator's Stone History"] = {
246045,
},
["Essenzverzehr"] = {
246047,
247784,
273396,
},
["Sargeras' Segen"] = {
246057,
},
["Eredar Spirit Death State"] = {
246059,
},
["Preisgeldbeutel - Splat"] = {
246061,
},
["Preisgeldbeutel - Der Bär und die Jungfrau hehr"] = {
246064,
},
["Brutale Fauna"] = {
246066,
},
["Preisgeldbeutel - Der ganz große Knaller"] = {
246067,
},
["Preisgeldbeutel - Ty'thar"] = {
246068,
},
["Torfeuerwerk"] = {
246069,
1279765,
},
["Ziellinienfeuerwerk"] = {
246070,
},
["Preisgeldbeutel - Grinsezahn"] = {
246071,
},
["Katastrophale Implosion"] = {
246075,
},
["Artillerieaufbau"] = {
246076,
},
["Artillerie beschwören"] = {
246078,
272111,
},
["Preisgeldbeutel - Opa Brummelflüte"] = {
246080,
},
["Power Word: Radiance (Sarah's Precast Missile Test)"] = {
246097,
},
["Teufelsschieferanker"] = {
246098,
247700,
},
["Preisgeldbeutel - Mecha-Bruce"] = {
246099,
},
["Preisgeldbeutel - Planschi & Platschi"] = {
246100,
},
["Reverse Ride ARTILLERY SPECIAL"] = {
246101,
},
["Mit Artillerie fahren"] = {
246102,
},
["Preisgeldbeutel - Ro-Shambo"] = {
246104,
},
["Preisgeldbeutel - Blingtron 3000"] = {
246106,
},
["Felslate Anchor - Cancel Aura"] = {
246107,
},
["Preisgeldbeutel - Mingus Diggs"] = {
246108,
},
["Kamera teleportieren"] = {
246109,
},
["Sprengmunition"] = {
246111,
},
["Strauß halten"] = {
246112,
},
["Naga Credit Dummy"] = {
246114,
},
["Wut des Wildtiers"] = {
246116,
1277711,
},
["Preisgeldbeutel - Blinder Held"] = {
246119,
},
["~Item - Hunter T20 Beast Mastery 2P Bonus Driver"] = {
246126,
},
["Tödlicher Wirbel"] = {
246127,
},
["Gottesstrahl"] = {
246130,
},
["Hand der Nichtigkeit"] = {
246133,
246134,
246135,
246136,
259980,
259982,
259984,
1268916,
},
["Beam Down"] = {
246141,
246866,
},
["Cover Spell - Delay Event"] = {
246142,
},
["Kill Credit - Event"] = {
246143,
},
["Cluster Bomb"] = {
246144,
},
["Einstallen"] = {
246145,
},
["Mächtiges Portal: Nathreza"] = {
246154,
246157,
},
["Streuexplosion"] = {
246156,
},
["Teufelsfledermausschwarm"] = {
246160,
},
["Blick der Zerstörung"] = {
246161,
246162,
246171,
},
["Leylinienblitz"] = {
246169,
},
["Macht von Argus"] = {
246172,
},
["Widerwärtiger Zorn"] = {
246173,
},
["Durchgebrannter Kristall"] = {
246174,
246184,
},
["Teufelseruptionskanalisierung"] = {
246176,
},
["Zu Königin Azsharas Thron teleportieren"] = {
246178,
},
["Ping Artillery - Cluster"] = {
246181,
},
["Durchgebrannt"] = {
246185,
246897,
246965,
254391,
296080,
301491,
303540,
331927,
331933,
},
["Goldhauervisionen"] = {
246186,
263442,
},
["Fel Dissolve In"] = {
246187,
256583,
1242137,
1245632,
},
["Zu Kil'jaeden teleportieren"] = {
246189,
},
["Schnitter der Todestöne"] = {
246191,
},
["Resonierende Todestöne"] = {
246193,
},
["Ping Artillery - AP"] = {
246200,
},
["Munition laden"] = {
246201,
246311,
},
["Azeritverstärkte Granate"] = {
246203,
},
["Ätzendes Netz"] = {
246208,
249211,
},
["Strafende Flamme"] = {
246209,
},
["Fluch der Todesschlinge"] = {
246210,
},
["Kreischen des Grufthauchs"] = {
246211,
},
["Preisgeldbeutel - Klump"] = {
246212,
},
["Heiliges Sperrfeuer"] = {
246213,
246214,
246219,
246254,
},
["Echo des Auftritts"] = {
246215,
246216,
},
["Grobathan Credit Dummy"] = {
246217,
},
["~Item - Mage T20 Arcane 4P Bonus"] = {
246225,
},
["Wasser beschwören"] = {
246232,
},
["Alleria Wave Event Starter Conversation"] = {
246234,
},
["Edelkostüm: Xavius"] = {
246237,
},
["Naxxy Cosmetic"] = {
246238,
246239,
},
["Pferderumpfkostüm"] = {
246241,
},
["Pferdekopfkostüm"] = {
246242,
},
["Höllenturm 2"] = {
246252,
},
["Glanzschuppenfisch"] = {
246253,
},
["Profit-o-mat"] = {
246255,
248446,
259503,
259504,
301935,
},
["Argus Dungeon Wave Event Portal Visual Marker"] = {
246258,
},
["Ping Artillery - Default"] = {
246259,
},
["Gefrorene Eruption"] = {
246265,
},
["Quest für PvP-Rauferei"] = {
246267,
306738,
306739,
1286457,
},
["Artillery - Switch to Seat 2"] = {
246268,
},
["Chromies Gestalt"] = {
246269,
},
["Zem'lans ewiger Fluch"] = {
246270,
248425,
254366,
},
["Artillery - Switch to Seat 3"] = {
246271,
},
["Schrecken Uroks"] = {
246275,
},
["Wir werden angegriffen!"] = {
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
["Grog schwenken"] = {
246282,
},
["Kanonen von Zeb'ahari"] = {
246285,
},
["Hearthbox"] = {
246289,
246351,
},
["Deck-o-matik"] = {
246290,
},
["Entropische Leere"] = {
246291,
246295,
246299,
246306,
},
["Verbesserte Kartenpackung"] = {
246292,
},
["Spielbrett vorbereiten"] = {
246293,
271807,
},
["Einpacken"] = {
246294,
},
["Teufelszorn"] = {
246296,
246297,
},
["Partie spielen"] = {
246308,
246343,
},
["Tiefe Wunde"] = {
246312,
311744,
314568,
320965,
},
["Artillerie der Paraxis"] = {
246313,
246315,
248836,
252510,
},
["Essenz vergiften"] = {
246316,
},
["Negationsklinge"] = {
246317,
252695,
},
["Seelensauger ENTFERNT"] = {
246320,
},
["Verhext ENTFERNT"] = {
246322,
},
["KI-Zauber - Öffnen"] = {
246323,
},
["Entropische Kraft"] = {
246324,
246326,
},
["Fluch des Schrumpfens"] = {
246325,
},
["Immerwährende Tanzstäbe"] = {
246327,
},
["Nebelwogen"] = {
246328,
},
["Nethereruption"] = {
246340,
1271479,
1295237,
1295243,
},
["Whisper all players"] = {
246342,
},
["Tod eines Titanen"] = {
246344,
},
["Besitzer gewinnt"] = {
246346,
},
["Gast gewinnt"] = {
246347,
},
["Kill Credit: Hakasi rescued"] = {
246349,
},
["Alle beschworenen Kreaturen entfernen und Auren aktualisieren"] = {
246352,
},
["Auto Shot"] = {
246353,
262545,
},
["Kill Credit: Mekaru rescued"] = {
246358,
},
["Kill Credit: Kinaki rescued"] = {
246359,
},
["Kill Credit: Nisha rescued"] = {
246361,
},
["Arcane Shot"] = {
246362,
},
["Hunter's Sight (Hunter Found)"] = {
246363,
},
["Jägersicht"] = {
246364,
},
["Hunter's Sight (Hunter Missing)"] = {
246365,
},
["Seite aus Rakeras Notizbuch"] = {
246378,
},
["Netz zerreißen"] = {
246388,
328317,
},
["Spielzeugwaffenset"] = {
246407,
246413,
},
["Skelettschlaf"] = {
246409,
},
["Eredunschriftrolle"] = {
246415,
},
["Teufelsherzband"] = {
246421,
248011,
248019,
248022,
248023,
255222,
},
["Das perfekte Geschenk"] = {
246422,
},
["List des Entweihers"] = {
246423,
},
["Varimathras' Hunger"] = {
246424,
},
["Leibwächter und Verteidigerstein aktivieren"] = {
246431,
},
["Warn Players of Fragment of Despair"] = {
246435,
249905,
},
["Drumstick werfen"] = {
246438,
},
["Volcano Camera Shake - 4 sec"] = {
246439,
},
["8.0 Wheelbarrow New Anim"] = {
246441,
},
["Abkürzung aktivieren"] = {
246443,
},
["Spinnling zerquetschen, Aura"] = {
246448,
},
["Knisternder Schlag"] = {
246450,
274108,
},
["Ticker geht"] = {
246452,
},
["Q47599 Abandon"] = {
246453,
},
["Von Qual getrieben"] = {
246454,
246455,
247141,
},
["Q 47597 Abandon"] = {
246456,
},
["Handbemalte Kriegsmaske"] = {
246457,
},
["Schreckensreflexion beschwören"] = {
246461,
},
["Schreckensreflexionen befehligen"] = {
246463,
},
["Schreckensstrom"] = {
246464,
406342,
406343,
406344,
},
["Schreckensreflexionen"] = {
246466,
},
["Q47601 Accepted - NPC 1"] = {
246468,
},
["Q47601 Accepted - NPC 2"] = {
246469,
},
["Q47601 Accepted - NPC 3"] = {
246470,
},
["Leerenflucht"] = {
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
["Dump Auras - Current Complete"] = {
246477,
},
["Musik"] = {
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
["Q47601 Accepted - NPC 4"] = {
246480,
},
["Q47601 Accepted - NPC 5"] = {
246484,
},
["Q47601 Accepted"] = {
246485,
247967,
247969,
247970,
247971,
},
["Vielseitig begabt"] = {
246487,
},
["Hardened Shell (Red Visual)"] = {
246491,
},
["Hardened Shell (Blue Visual)"] = {
246492,
},
["Hardened Shell (Green Visual)"] = {
246493,
},
["Herzbrunnenziel aktivieren"] = {
246494,
},
["Image Cosmetics"] = {
246495,
},
["Flame State"] = {
246496,
},
["Hochfahren"] = {
246504,
1234105,
1234106,
1234110,
1234114,
1234120,
1234121,
1234210,
1245552,
1283773,
1283777,
1283788,
},
["Häscher herbeirufen"] = {
246511,
},
["Nethersignal"] = {
246514,
},
["Destroy 7ER Inn Medium"] = {
246515,
},
["Apokalypseprotokoll"] = {
246516,
},
["~Sabotage - Forscher der Horde beschwören"] = {
246517,
},
["~Sabotage - Vermesser der Allianz beschwören"] = {
246518,
},
["Bußfertig"] = {
246519,
341421,
},
["Tortollanische Wachenhaltung"] = {
246529,
},
["Füße bewegen"] = {
246546,
},
["Schwere Eisenpanzerung"] = {
246547,
},
["Elektrokinetisches Verteidigungsraster"] = {
246548,
},
["KI Kriegshymnenschlucht - Einheit hat Flaggen-KI, braucht Aura"] = {
246549,
},
["Experimentelles Alchemiereagenz"] = {
246551,
246553,
},
["Blitzabsorptionskapsel"] = {
246554,
},
["Militärsprengstoff"] = {
246556,
246557,
},
["Geringer Adrenalinrausch"] = {
246558,
},
["Flicks Begrüßung"] = {
246565,
},
["KI-Zauber - Trinken"] = {
246577,
},
["Gitarrist"] = {
246583,
},
["Bassist"] = {
246584,
},
["Drummer"] = {
246585,
},
["Sänger"] = {
246586,
},
["Skelett schläft beim Erschaffen"] = {
246588,
},
["Leerenklingen"] = {
246590,
},
["Fokussierte Elemente"] = {
246594,
},
["Urteil des Lichts"] = {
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
["Apokalyptischer Beschuss"] = {
246599,
246629,
246634,
250533,
251911,
},
["Entropic Mine Radius Cosmetic"] = {
246601,
},
["Skelettverblassen"] = {
246622,
},
["Ping Rune - Despawn"] = {
246627,
},
["Cancel All Auras"] = {
246628,
353819,
},
["Wir werden schon wieder angegriffen!"] = {
246635,
246636,
246637,
248753,
248754,
},
["Field Evaluation - Abandon"] = {
246639,
},
["Die Endlosen Hallen"] = {
246640,
247796,
},
["Dunkler Splitter"] = {
246641,
246653,
254618,
254619,
419936,
},
["In der Tiefe"] = {
246642,
},
["Void Tear Visual"] = {
246643,
},
["Sträflingspass"] = {
246644,
},
["Sethrakimperium"] = {
246647,
},
["Titanische Kugel"] = {
246648,
},
["Timeraura - Chromie-Szenario"] = {
246650,
},
["Titanische Explosion"] = {
246656,
},
["Vernichtungsschlag"] = {
246666,
303206,
},
["Packende Leere"] = {
246669,
246672,
246673,
246684,
},
["Teleport Players to Argus Vindicaar on Abandon"] = {
246683,
},
["Sauroliskenplatzer"] = {
246694,
},
["Summon Mobile Area Trigger (R to L)"] = {
246695,
},
["Caster Revamp - Cast Race"] = {
246696,
},
["Negierendes Brandmal"] = {
246697,
},
["Karotten tragen"] = {
246699,
},
["Laser Field - Area Trigger Visual"] = {
246700,
},
["Rüben tragen"] = {
246703,
},
["Lichtschild beschwören"] = {
246709,
248515,
},
["Etwas Starkes"] = {
246710,
},
["Coras Raketenrucksack"] = {
246712,
246716,
247445,
},
["Dünenschwingenausbruch"] = {
246713,
},
["Summon Mobile Area Trigger (L to R)"] = {
246718,
},
["Abheben!"] = {
246719,
},
["Blast Off! DNT"] = {
246720,
},
["Summon Mobile Area Trigger (F to B)"] = {
246721,
},
["Raketengetriebene Granaten"] = {
246722,
246723,
},
["Heftige Reaktion"] = {
246724,
260231,
},
["Etwas rumort"] = {
246725,
},
["Raketenrucksackrückkehr"] = {
246727,
255387,
},
["Summon Mobile Area Trigger (B to F)"] = {
246728,
},
["Katermittel"] = {
246730,
},
["Item - Shaman T20 Restoration 2P Bonus Dummy Crit Marker"] = {
246733,
},
["Artefakt sammeln"] = {
246734,
},
["König Rastakhan"] = {
246736,
246737,
},
["Yakfleisch tragen"] = {
246738,
291074,
},
["Wasser tragen"] = {
246740,
},
["South Rocks Phase"] = {
246741,
},
["North Rocks Phase"] = {
246742,
},
["East Rocks Phase"] = {
246743,
},
["West Rocks Phase"] = {
246744,
},
["Läuterer"] = {
246745,
},
["Diabolische Bombe"] = {
246746,
246754,
246779,
248214,
},
["Stabilisierte Essenz"] = {
246747,
},
["Kritisch aufgedreht"] = {
246749,
},
["Durchdringende Pein"] = {
246751,
},
["Arkane Todeskugel"] = {
246752,
},
["Schneide des Vergessens"] = {
246765,
336037,
},
["Adrenalin in den Adern"] = {
246766,
},
["Erhebt Euch, Rastakhan"] = {
246768,
246781,
246782,
},
["Geisterregen"] = {
246771,
},
["Chaosgedanken"] = {
246774,
},
["Kugel der Abwehr"] = {
246775,
},
["Kleinere blutige Explosion"] = {
246777,
246838,
258108,
},
["Ping Start Rune"] = {
246778,
},
["Tanz des Streckenpostens"] = {
246780,
},
["Zauberschutze deaktivieren"] = {
246783,
},
["Leichter Schneefall"] = {
246784,
281429,
},
["Door Visual"] = {
246786,
332242,
333058,
},
["Kosmetische Fliegen"] = {
246790,
},
["Starker Schneefall"] = {
246791,
},
["Zerrütter"] = {
246793,
246798,
246833,
246840,
255617,
},
["Starker Regen"] = {
246795,
},
["Leichter Ascheregen"] = {
246796,
},
["Starker Ascheregen"] = {
246797,
},
["~Item - Warrior T20 Arms 2P Bonus Target Finder"] = {
246799,
},
["Ort"] = {
246803,
},
["Kugel jonglieren (Sonstiges, langsam)"] = {
246810,
},
["Kugel jonglieren (Sonstiges, mittel)"] = {
246811,
},
["Kugel jonglieren (Sonstiges, schnell)"] = {
246812,
},
["Kugel werfen (Schatten), schnell"] = {
246813,
},
["Kugel werfen (Schatten), mittel"] = {
246814,
},
["Kugel werfen (Schatten), langsam"] = {
246815,
},
["Kugel werfen (Schatten), selbst"] = {
246816,
},
["Kugel jonglieren (selbst)"] = {
246817,
},
["Zeitverzerrte Abzeichen"] = {
246818,
},
["Ruf bei Chromie"] = {
246819,
246827,
246828,
},
["Scene: Out Like Flynn Jailbreak"] = {
246821,
},
["Kugel jonglieren (Fangen)"] = {
246823,
},
["Warfronts Prototype - Troops Spawner"] = {
246825,
},
["Reißzähne der Bronzenen"] = {
246830,
},
["Schuppenhaut der Bronzenen"] = {
246831,
},
["Schwingen der Bronzenen"] = {
246832,
},
["Gunst der Bronzenen"] = {
246835,
},
["Boss-Emote"] = {
246841,
313353,
314393,
330998,
401691,
},
["Priesterrettung"] = {
246842,
},
["~Platschendes Ertrinken"] = {
246844,
},
["Standort einnehmen"] = {
246845,
246979,
246986,
246993,
247010,
},
["Anziehende Zerstörung"] = {
246848,
247159,
},
["Move Alleria Area Trigger"] = {
246858,
},
["Wellenrissgeschoss"] = {
246859,
246860,
246861,
1262304,
1266430,
},
["Tanz des Streckenpostens (linke Hand)"] = {
246862,
},
["Streckenposten (linke Hand)"] = {
246864,
},
["Erwecken..."] = {
246868,
246877,
},
["Juggle Sphere (Missed, Explosion Visual)"] = {
246873,
},
["Gequälter Geist erscheint"] = {
246875,
},
["Saprish Calls in Reinforcements 01"] = {
246876,
},
["Saprish Calls in Reinforcements 02"] = {
246878,
},
["Saprish Calls in Reinforcements 03"] = {
246879,
},
["Saprish erscheint"] = {
246880,
},
["Mindcraft"] = {
246882,
},
["Eiswallexplosion"] = {
246883,
},
["Legion Ship - Large"] = {
246885,
},
["Chaotischer Riss"] = {
246887,
246898,
302256,
350394,
1280051,
1280054,
1280055,
1280224,
},
["Sprengstofffass"] = {
246893,
1232846,
},
["Trigger Nearby Rounds"] = {
246894,
},
["Hochexplosive Verwüstergeschosse"] = {
246895,
},
["Scheinwerfer aktivieren"] = {
246899,
},
["Dunkler Ausbruch"] = {
246900,
316538,
},
["Create Ground Target"] = {
246901,
},
["Uralte Bindung"] = {
246902,
},
["Flammen anziehen"] = {
246903,
},
["Schwelendes Verwunden"] = {
246904,
289355,
},
["Channel Spotlight Ground Target"] = {
246905,
},
["Inside Rift Boundary"] = {
246906,
},
["Verflucht"] = {
246908,
246932,
247182,
248423,
248917,
258625,
262911,
262912,
278677,
288023,
341767,
341770,
1283470,
1283474,
1309980,
},
["Bindung: Xoroth"] = {
246911,
},
["Verkalkte Axt"] = {
246912,
246914,
},
["Leerenphasenverschiebung"] = {
246913,
},
["Fade to Black - 2 Seconds - Client Scene"] = {
246915,
},
["Durchtrennte Bindung"] = {
246916,
246927,
246930,
},
["Durchgebrannte Dezimierung"] = {
246919,
246920,
},
["Kevin's Test Spell"] = {
246921,
},
["Leerenkerker"] = {
246922,
},
["Eyecraft"] = {
246924,
},
["Bindung: Rancora"] = {
246925,
},
["Bindung: Nathreza"] = {
246929,
},
["~Beschwörung aufrechterhalten: Finns Gefängnisausbruch"] = {
246931,
},
["~Finns Wächter beschwören"] = {
246933,
255486,
},
["Open Lock - Current Target"] = {
246934,
280003,
},
["Zum Hintereingang von Neltharions Hort teleportieren"] = {
246936,
},
["Teleport: Hintereingang von Neltharions Hort"] = {
246937,
},
["Wave Event - Upper Nether Gate"] = {
246953,
},
["Wave Event - Lower Nether Gate"] = {
246954,
},
["Wave Event - Lower Void Breach"] = {
246955,
},
["Wave Event - Upper Void Breach"] = {
246956,
},
["Wave Event - Ruined Overlook"] = {
246957,
},
["Wave Event - Template Foundation"] = {
246958,
},
["Zu Navarrogg teleportieren"] = {
246961,
},
["Schreckliches Tempo"] = {
246962,
428387,
428389,
},
["Widerwärtige Dornen"] = {
246966,
247008,
},
["Uroks Verschlingen"] = {
246967,
},
["Glyphe 'Schwebende Splitter'"] = {
246972,
246984,
},
["Heiliges Richturteil"] = {
246973,
253806,
},
["Glyphe 'Funkensplitter'"] = {
246975,
246982,
},
["Warn the Tribes Kill Credit"] = {
246977,
},
["~Time Dragon Port In"] = {
246980,
},
["Funkensplitter"] = {
246981,
},
["Schwebende Splitter"] = {
246983,
},
["Dämonenwunden"] = {
246989,
},
["Larry Test Shake"] = {
246991,
},
["Riesiger Einschlag"] = {
246994,
},
["Meister der Ghule"] = {
246995,
},
["Glyphe 'Teufelsberührte Splitter'"] = {
246997,
246999,
},
["Teufelsberührte Splitter"] = {
246998,
},
["Summon TEST"] = {
247000,
},
["Das Rennen muss weitergehen!"] = {
247005,
},
["Caster Revamp - Cast Shaman"] = {
247011,
},
["Caster Revamp - Cast Mage"] = {
247013,
},
["Caster Revamp - Cast Druid"] = {
247015,
},
["Caster Revamp - Cast Priest"] = {
247016,
},
["Andenkenschachtel"] = {
247020,
247021,
247022,
247023,
247024,
247025,
},
["Caster Revamp - Cast Priest Forward"] = {
247029,
},
["Phasenaura"] = {
247030,
429852,
},
["Accept TH"] = {
247035,
247132,
249010,
249018,
249022,
249025,
249026,
249028,
249030,
249032,
249034,
249036,
249038,
249040,
249042,
249988,
250125,
253441,
253444,
253446,
253449,
253451,
253453,
253456,
253458,
253460,
253462,
253464,
253466,
253468,
253470,
253472,
253474,
253476,
253478,
253480,
253482,
253484,
253486,
253488,
253490,
253492,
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
["Complete TH"] = {
247036,
247134,
249011,
249019,
249023,
249024,
249027,
249029,
249031,
249033,
249035,
249037,
249039,
249041,
249043,
250126,
253442,
253445,
253447,
253450,
253452,
253454,
253455,
253457,
253459,
253461,
253463,
253465,
253467,
253469,
253471,
253473,
253475,
253477,
253479,
253481,
253483,
253485,
253487,
253489,
253491,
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
["Caster Revamp - Cast Warlock"] = {
247037,
},
["Wahnsinnige Raserei"] = {
247038,
},
["Frostfamiliar"] = {
247042,
257933,
},
["~Fluchtbootinteraktion"] = {
247045,
},
["Ghost State V2 (Purple)"] = {
247046,
},
["Bombe tragen"] = {
247050,
454619,
464637,
1279688,
},
["Bombe scharf machen"] = {
247056,
},
["Reverse Cast Threat"] = {
247058,
},
["Schwefelleitfeuer"] = {
247063,
},
["Explodiert!"] = {
247068,
265131,
},
["Riss betreten"] = {
247069,
313923,
355666,
},
["Skalierungsmodifikator 50%"] = {
247070,
},
["Hebt mich auf!"] = {
247072,
247080,
},
["Verscheuchen"] = {
247073,
395049,
},
["Verstärkter Flammenschnitt"] = {
247079,
255058,
},
["Goblin ausspucken"] = {
247081,
},
["Chromie - Player Periodic Aura"] = {
247086,
},
["Dragon Crash Passive"] = {
247089,
247090,
},
["Katalysiert"] = {
247091,
},
["Accelerated Aggression Passive"] = {
247092,
},
["Dragon's Determination Passive"] = {
247093,
},
["Vom Glück begünstigt"] = {
247094,
247689,
},
["Vom Riss teleportieren"] = {
247095,
247203,
247234,
},
["Rapid Recovery Passive"] = {
247096,
247097,
},
["Chrono Charisma Passive"] = {
247099,
},
["Insight Passive"] = {
247101,
},
["Zeit anhalten - Passiv"] = {
247102,
247103,
},
["Acceleration Passive"] = {
247104,
247105,
},
["Manipulate Time Passive"] = {
247107,
},
["Yakfleisch beschwören"] = {
247109,
},
["Blessing of the Bronze Dragonflight Passive"] = {
247111,
},
["Speer des Todes"] = {
247119,
},
["Listiges Murmeltier"] = {
247123,
},
["Zeit angehalten"] = {
247125,
248586,
418718,
},
["Zeit manipulieren"] = {
247128,
},
["Tigeraugengebräu"] = {
247483,
248643,
248646,
248689,
1261703,
1261724,
1261844,
1261849,
},
["Modernisierung der Nachschublinien Azeroths"] = {
247129,
},
["Create Crystal + Kill Credit"] = {
247137,
},
["Dunkles Beil"] = {
247138,
},
["Zwiesprache gehalten"] = {
247139,
},
["Allererster Chronosplitter abgeschlossen"] = {
247144,
},
["Seele offenbaren"] = {
247148,
},
["Ambient Scene - Frog Lair"] = {
247150,
},
["Schlüssel erhalten"] = {
247151,
},
["Leitfeuer erhalten"] = {
247152,
},
["Mondstein erhalten"] = {
247153,
},
["Dokumente erhalten"] = {
247154,
},
["Flagge verbrennen"] = {
247156,
},
["Jobber Kill Credit"] = {
247160,
},
["Anchoring Crystal Kill Credit"] = {
247161,
},
["Leichnam auflösen"] = {
247163,
},
["Rift Closing Conversation"] = {
247164,
},
["Exit Camera Shake Periodic"] = {
247165,
247166,
},
["Cosmetic Rift Closing Missile"] = {
247168,
},
["Spotlight Ground Bunny"] = {
247170,
},
["Hammer platziert"] = {
247171,
},
["Tränen platziert"] = {
247172,
},
["Gezeitenstein platziert"] = {
247173,
},
["Animalischer Ansturm"] = {
247183,
247186,
},
["Utensilien halten"] = {
247184,
247185,
},
["8.0 Blowdart Anim Replacement"] = {
247187,
},
["Wiedererringen von Shalamayne"] = {
247188,
},
["Kil'jaedens Offensive"] = {
247190,
},
["Überlebenshelfer für Kalimdor"] = {
247191,
},
["Öffnung des Grabmals"] = {
247192,
},
["Trank des monströsen Wachstums"] = {
247193,
},
["Konfrontation des Betrügers"] = {
247194,
},
["Trankmeister"] = {
247198,
},
["Hanzabus Verschwinden"] = {
247199,
},
["Hanzabus Verschwinden entfernen"] = {
247200,
},
["Falle überladen"] = {
247206,
},
["Aimed Shot"] = {
247208,
},
["Kalimdor, auf den Spuren der Erdenmutter"] = {
247212,
},
["Blood Troll Army Scene"] = {
247216,
},
["Wütende Attacke"] = {
247218,
1251714,
},
["Maske: Kieferloser Seuchenrocker"] = {
247219,
},
["Maske: Seuchenrockerirokese"] = {
247220,
},
["Maske: Seuchenrockerromero"] = {
247221,
},
["Maske: Elektrobienenstock des Seuchenrockers"] = {
247222,
},
["Maske: Düsteres Grinsen des Seuchenrockers"] = {
247223,
},
["Maske: Bittere Wunden des Seuchenrockers"] = {
247224,
},
["Maske: Devlynn Styx"] = {
247225,
},
["Leerer Geist"] = {
247226,
},
["Feldzug Azeroth"] = {
247227,
},
["Getaway Boat Conversation 01"] = {
247230,
},
["Aufklärungsschiff der Legion"] = {
247233,
250380,
},
["Von der Legion entdeckt"] = {
247235,
},
["Erfolgsbeschwörung"] = {
247238,
},
["Alphatier: Frosch"] = {
247242,
},
["In Lagernähe"] = {
247243,
247906,
},
["Kate's test spell"] = {
247248,
},
["Druckpunkt"] = {
247255,
278577,
337482,
393053,
},
["Instabile Phiolen"] = {
247257,
247283,
247307,
},
["~Hatch Mythic Egg Cover"] = {
247258,
},
["Beschwören..."] = {
247259,
},
["[DNT] Reverse Cast Ride Seat 1 (Mutumba)"] = {
247263,
},
["Zurück an die Arbeit"] = {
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
256100,
257504,
259061,
},
["Gehen"] = {
247268,
398149,
1220994,
1231458,
1247949,
1248469,
1249458,
1329899,
},
["Scene: Out Like Flynn Getaway Boat"] = {
247271,
},
["Getaway Boat Conversation 02"] = {
247275,
},
["Wird geöffnet..."] = {
247277,
257819,
311691,
311692,
311716,
382212,
},
["Miniboss Kill Credit"] = {
247278,
},
["Warn Players of Missed Unchecked Rage"] = {
247281,
},
["Turalyon beschwören"] = {
247282,
},
["Lauererhieb"] = {
247284,
},
["Beschwörung aufrechterhalten"] = {
247287,
284103,
307986,
307991,
307993,
307995,
307997,
307999,
317523,
439074,
},
["Steigen"] = {
247291,
},
["Kriechender Schlick"] = {
247292,
247306,
},
["Kimbul beschwören, visuell"] = {
247293,
247304,
},
["Schlammbedeckter Schädel"] = {
247294,
},
["Schlammbedecktes Messer"] = {
247301,
},
["Schlammbedeckter Knochen"] = {
247302,
},
["Uraltes Mojo"] = {
247309,
},
["Vunanju beschwören, visuell"] = {
247311,
},
["Kill Credit Search Arcatraz"] = {
247313,
},
["~Absorb Avoidable Damage"] = {
247317,
},
["Rote Kugel"] = {
247321,
},
["Blaue Kugel"] = {
247322,
},
["Gelbe Kugel"] = {
247323,
},
["Violette Kugel"] = {
247324,
},
["Grüne Kugel"] = {
247326,
},
["Leichter Galopp"] = {
247327,
248455,
},
["Verfluchte Wildtiere"] = {
247328,
},
["Ur'zul beschwören"] = {
247329,
247374,
252303,
252458,
268001,
},
["Blaue Rune"] = {
247331,
},
["Rote Rune"] = {
247333,
},
["Gelbe Rune"] = {
247334,
},
["Violette Rune"] = {
247335,
},
["Grüne Rune"] = {
247336,
},
["Red Orb Phase"] = {
247338,
},
["Blue Orb Phase"] = {
247339,
},
["Green Orb Phase"] = {
247340,
},
["Purple Orb Phase"] = {
247341,
},
["Yellow Orb Phase"] = {
247342,
},
["Red Rune Phase"] = {
247343,
},
["Blue Rune Phase"] = {
247344,
},
["Green Rune Phase"] = {
247345,
},
["Purple Rune Phase"] = {
247346,
},
["Yellow Rune Phase"] = {
247347,
},
["In den letzten Raum teleportieren"] = {
247348,
},
["Main Room North"] = {
247350,
},
["Main Room South"] = {
247351,
},
["Main Room East"] = {
247352,
},
["Main Room West"] = {
247353,
},
["Auf die Trommeln hau'n"] = {
247356,
247359,
247538,
247562,
},
["Chronosplitter entfesseln"] = {
247357,
247364,
247365,
247366,
},
["Teleport: Das Arkankonservatorium"] = {
247363,
},
["Impulsgranate"] = {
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
["Stasistür versiegeln"] = {
247377,
},
["Statische Schockentladung"] = {
247378,
},
["Schlummerodem"] = {
247379,
247382,
247389,
},
["Schreckenszeckeninfektion"] = {
247383,
},
["Send Event: Meet Velen Complete"] = {
247385,
},
["Mächtige Impulsgranate"] = {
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
["Speerstich"] = {
247394,
},
["Permanent Feign Death (Submerged Anim)"] = {
247399,
},
["Versengende Präsenz"] = {
247401,
247411,
},
["Luzider Alptraum"] = {
247402,
},
["~Show Chronoportals POI"] = {
247405,
},
["Hyjal geräumt"] = {
247406,
},
["Stratholme geräumt"] = {
247407,
},
["Brunnen der Ewigkeit geräumt"] = {
247408,
},
["Zitadelle"] = {
247434,
},
["Randalls Boot"] = {
247435,
},
["Ekel"] = {
247441,
},
["Groteske Brut"] = {
247443,
247447,
247497,
247498,
247499,
},
["Aktive Spule"] = {
247446,
},
["Dunkelmond-Minizeppelin"] = {
247448,
},
["Verseuchungsgas"] = {
247450,
247569,
249013,
282199,
282242,
282614,
},
["Bergbauaffe"] = {
247452,
},
["Kapitänshut"] = {
247462,
},
["[DNT] Summon Frog Loa for Death Ritual"] = {
247470,
},
["Hut stehlen"] = {
247471,
},
["Seefahrerhut"] = {
247472,
},
["Grubenratte"] = {
247474,
},
["Zurück zu den Fröschen"] = {
247475,
247478,
247482,
},
["Abgeschlossen"] = {
247476,
364848,
1286799,
1286803,
1290785,
1290786,
},
["Xenedar"] = {
247479,
},
["Anrempeln"] = {
247481,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 01"] = {
247484,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 02"] = {
247485,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 03"] = {
247486,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Loot - Boss 04"] = {
247487,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 01"] = {
247488,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 02"] = {
247489,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 03"] = {
247490,
},
["7.0 Dungeon - Seat of the Triumverate - Bonus Roll Prompt - Boss 04"] = {
247491,
},
["Säen"] = {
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
["Bedrohung entfernen"] = {
247500,
248097,
267725,
395114,
},
["Meine Bedrohung entfernen"] = {
247501,
247504,
354207,
},
["Räucherwerk platzieren"] = {
247502,
261418,
267183,
267184,
355202,
400696,
},
["Seele des Erzdruiden"] = {
247503,
247505,
247506,
247507,
247508,
},
["Mörser aufbauen"] = {
247514,
},
["Herzensbruch"] = {
247517,
449447,
},
["Seele des Todesgebieters"] = {
247518,
247523,
247524,
247525,
},
["Große Sprünge machen"] = {
247519,
},
["Seele des Rächers"] = {
247520,
247521,
247786,
},
["Beschwörungsbuch"] = {
247522,
},
["Dump Auras Lite"] = {
247527,
},
["Taelias Wächter beschwören"] = {
247528,
265766,
277352,
},
["Seele des Meisterjägers"] = {
247529,
247530,
247531,
247533,
},
["~Beschwörung aufrechterhalten: Besichtigung mit Taelia"] = {
247532,
},
["Auf die Trommeln hau'n - Trommelschlag"] = {
247539,
},
["Leerenelf"] = {
247541,
262062,
},
["Umschlingende Borke"] = {
247543,
},
["Sadistin"] = {
247544,
247590,
},
["Vision von Rastakhan"] = {
247545,
},
["Betörender Charme"] = {
247549,
247551,
},
["Schlafkanister"] = {
247552,
254244,
255029,
257196,
},
["Seele des Erzmagiers"] = {
247553,
247554,
247555,
247556,
},
["Seele des Großmeisters"] = {
247558,
247559,
247560,
247561,
},
["Schlafgas"] = {
247565,
1295851,
1295877,
},
["Seele des Hochlords"] = {
247566,
247578,
247579,
247580,
},
["Totems aktivieren"] = {
247581,
247789,
247790,
},
["Hub Tour Conversation 01"] = {
247583,
},
["Saaten des Chaos"] = {
247585,
247586,
247588,
247589,
247592,
},
["Holy Word: Chastise"] = {
247587,
},
["Seele des Hohepriesters"] = {
247591,
247593,
247594,
247595,
},
["Seele des Scharfsehers"] = {
247598,
247600,
247601,
247602,
},
["Seele des Netherfürsten"] = {
247603,
247605,
247607,
247608,
},
["Nach Minenarbeitern sehen"] = {
247606,
},
["Seele des Schlachtenfürsten"] = {
247610,
247611,
247612,
247618,
},
["Vantusrune: Antorus, der Brennende Thron"] = {
247614,
247615,
247616,
247617,
},
["Lichtblutelixier"] = {
247619,
247620,
247622,
247625,
252258,
},
["Debug Wave Portal Teleport"] = {
247626,
},
["Ensemble: Edelgarderobe des Chronosehers"] = {
247627,
},
["Ensemble: Rissvernarbte Gewänder"] = {
247628,
},
["Ensemble: Kettenrüstung des Epochenwächters"] = {
247629,
},
["Ensemble: Plattenrüstung des Zeitwächters"] = {
247630,
},
["Todesfeld"] = {
247632,
247635,
},
["Eredar Spirit Death State (Large)"] = {
247636,
},
["~Aufgabe am Fährhafen abgeschlossen"] = {
247639,
},
["Aschenwindverkleidung"] = {
247642,
247648,
266248,
266466,
},
["Unsteter Riss"] = {
247643,
},
["Schatten von Azeroth"] = {
247647,
},
["Überwältigen und fassen"] = {
247651,
},
["Hub Tour Conversation 02"] = {
247652,
},
["Tödliche Gewalt"] = {
247653,
355479,
355480,
355487,
},
["Legionsportal erschaffen"] = {
247654,
},
["Hub Tour Conversation 03"] = {
247655,
},
["Bluttroll kannibalisiert"] = {
247656,
},
["General Trigger 1 to Spider"] = {
247660,
},
["Charred Boulder Spawn"] = {
247661,
},
["Hub Tour Conversation 00"] = {
247663,
},
["Song spielen"] = {
247666,
308656,
},
["Song abbrechen"] = {
247667,
},
["~Besichtigung, Gespräch auf der Fähre"] = {
247669,
},
["Fehlriss erschaffen"] = {
247670,
},
["Rift Completion Tracking"] = {
247671,
},
["Fehlriss aufwerten"] = {
247672,
},
["Aura der Abrechnung"] = {
247675,
},
["Bluttroll isst Knochen"] = {
247682,
},
["Tränen der Naaru"] = {
247686,
247688,
247690,
247691,
},
["Andenkenkontinuum"] = {
247692,
247693,
},
["Astraler Alchemistenstein"] = {
247694,
247695,
247696,
247697,
},
["Transmutieren: Ursargerit"] = {
247701,
},
["Geladene Schüsse"] = {
247704,
247707,
247711,
247716,
247727,
248254,
248968,
},
["Schulterblick"] = {
247705,
273994,
},
["Client Scene"] = {
247706,
250914,
255921,
255979,
257835,
260407,
262196,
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
398147,
398148,
},
["Empyriumbrustplatte"] = {
247710,
247713,
247714,
248870,
},
["Crystal State"] = {
247715,
},
["Gravitationsverringerungspantoffeln"] = {
247717,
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
247732,
},
["Aura der Inbrünstigen"] = {
247735,
},
["Segen der Inbrünstigen"] = {
247736,
},
["Alptraumfänger erschaffen"] = {
247738,
},
["Alterac Valley Mob Scaling Aura"] = {
247743,
307483,
},
["Wurmlochgenerator: Argus"] = {
247744,
},
["Arrive in Andorhal Conversation B"] = {
247747,
},
["~Aufgabe in der Bank abgeschlossen"] = {
247748,
},
["~Besichtigung, Gespräch in der Bank"] = {
247749,
},
["Empyriumkrone des Kosmos"] = {
247751,
247754,
247755,
},
["~Aufgabe beim Flugmeister abgeschlossen"] = {
247752,
},
["~Besichtigung, Gespräch mit dem Flugmeister"] = {
247753,
},
["Empyriumkrone der Tiefen"] = {
247756,
247757,
247758,
},
["Lauft für Gnomeregan"] = {
247759,
247768,
},
["Massensondierung von Empyrium"] = {
247761,
},
["Empyriumkrone der Elemente"] = {
247762,
247763,
247764,
},
["Empyriumkrone der Titanen"] = {
247765,
247766,
247767,
},
["Chronocharisma"] = {
247769,
247770,
},
["Tödlicher Tiefenchemirin"] = {
247771,
},
["Spiegelnder Luxosphän"] = {
247772,
},
["Meisterlicher Argulit"] = {
247773,
},
["Vielseitiger Labradorit"] = {
247774,
},
["Verbleibende Präsenz"] = {
247787,
},
["Verweilender Äther"] = {
247788,
},
["Teufelssaurier befreien"] = {
247794,
},
["Froschgespräch 1"] = {
247797,
},
["Absorb Avoidable Damage (Raid)"] = {
247798,
},
["Cancel Absorb Avoidable Damage (Raid)"] = {
247799,
},
["Infernalische Schulterschützer"] = {
247800,
247801,
247802,
},
["Infernalische Schiftung"] = {
247803,
247804,
247805,
},
["Froschgespräch 2"] = {
247806,
},
["Lichtgewirkte Bundhosen"] = {
247807,
247808,
247809,
},
["Froschgespräch abgeschlossen"] = {
247810,
},
["Shoak gestochen"] = {
247811,
},
["Astralwinde"] = {
247812,
247813,
247814,
247827,
},
["Kräuterkundetechnik: Astralwinde (Rang 1)"] = {
247815,
},
["Kräuterkundetechnik: Astralwinde (Rang 2)"] = {
247817,
},
["Kräuterkundetechnik: Astralwinde (Rang 3)"] = {
247818,
},
["Jubelwelle"] = {
247821,
1279763,
1279764,
1279768,
1279769,
},
["~Aufgabe, Taverne zu betreten, abgeschlossen"] = {
247828,
},
["Großen Risswächter beschwören"] = {
247831,
},
["Astral Glory - Heal Effect"] = {
247833,
},
["Leerenbindung"] = {
247835,
316635,
462661,
1255390,
1269545,
},
["Argus Dungeon Portal Visual"] = {
247840,
},
["Infernalisches Leder"] = {
247842,
247843,
247844,
},
["Kürschnertechnik: Infernalisches Leder (Rang 1)"] = {
247845,
},
["Kürschnertechnik: Infernalisches Leder (Rang 2)"] = {
247846,
},
["Kürschnertechnik: Infernalisches Leder (Rang 3)"] = {
247847,
},
["Empyriumvorkommen"] = {
247848,
247849,
247850,
},
["Empyriumflöz"] = {
247851,
247852,
247853,
},
["Abbauverfahren: Empyriumvorkommen"] = {
247854,
247855,
247856,
},
["Abbauverfahren: Empyriumflöz"] = {
247857,
247858,
247859,
},
["Warrior Skyjumped"] = {
247860,
},
["Massenmahlung - Astralwinden"] = {
247861,
},
["Rezept: Massenmahlung - Astralwinden"] = {
247862,
},
["Cosmetic Blood Channel"] = {
247863,
},
["Blutfolter"] = {
247864,
},
["Gesundheits-% festlegen (Nutzt Überschreibungspunkte) (Keine Gesundheitsregeneration)"] = {
247866,
},
["Check for Unbound Rifts/Cast Dark Torrent"] = {
247870,
},
["Untersuchen..."] = {
247874,
251293,
263729,
282953,
282954,
282955,
303574,
305512,
305516,
305667,
310140,
371783,
429832,
463465,
},
["Kochrezept zusammensetzen"] = {
247875,
},
["Krabbenfalle"] = {
247876,
247882,
394272,
},
["Leerentrennung"] = {
247878,
},
["Familiar ermächtigen"] = {
247879,
},
["Eroberungspunkt"] = {
247883,
247884,
},
["Zum Obsidiandrachenschrein teleportieren"] = {
247885,
},
["Zum Azurdrachenschrein teleportieren"] = {
247887,
},
["Tanz der Nebel"] = {
247891,
},
["~Besichtigung, Gespräch im Gasthaus"] = {
247894,
},
["Kaja beschwören"] = {
247900,
256629,
258379,
},
["Schwelschlag"] = {
247901,
247908,
},
["Schwindende Leeren beschwören"] = {
247909,
},
["Islands Health And Damage Increase"] = {
247910,
},
["Schildbeschwörer"] = {
247919,
},
["Lura Phase Picker"] = {
247920,
},
["Umbralkadenz"] = {
247930,
},
["Play Scene - Goroth Intro"] = {
247931,
},
["Abenteuerreiseziele von Kalimdor"] = {
247933,
},
["Reiseführer für die Östlichen Königreiche"] = {
247936,
},
["Void Decimation Scene"] = {
247942,
},
["Kummerschock"] = {
247948,
},
["Rissteleport"] = {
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
["Jal'ayas Kannibalismus"] = {
247952,
},
["Annehmen"] = {
247958,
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
359006,
},
["Q47601 - Newt maintain"] = {
247968,
},
["Bereich anpingen"] = {
247972,
253944,
254142,
254145,
256030,
256601,
},
["Beschwörung abbrechen"] = {
247973,
247974,
247975,
247976,
247977,
352272,
363900,
365363,
365364,
365589,
387696,
1215860,
1225124,
1226346,
1269362,
},
["Wahl: Hochbergtauren"] = {
247978,
},
["Wahl: Nachtgeborene"] = {
247980,
},
["Gespräch: Randall ist in Bewegung"] = {
247981,
},
["Verbündeten wählen"] = {
247982,
251726,
},
["Kill Credit: Warguard Rakera"] = {
247986,
248498,
},
["Lichtgeschmiedetes Signal - Aufbruch"] = {
247987,
},
["Hierher, Schweinchen"] = {
247991,
},
["Managetarnter Halsreif"] = {
248012,
},
["Protzige Manakette"] = {
248013,
},
["Manageschmiedete Sorgenkette"] = {
248014,
},
["Eleganter Manazopf"] = {
248015,
},
["Medaillon der magischen Erinnerungen"] = {
248016,
},
["Filigranes Chronometer"] = {
248017,
},
["Managrafische Karte"] = {
248018,
},
["Chromie Leash/Teleporter"] = {
248024,
},
["Bronzenen Protowelpen beschwören"] = {
248025,
},
["Expertise der tiefgrünen Sphäre"] = {
248026,
},
["Schwelendes Herz"] = {
248029,
},
["Karma des Chamäleons"] = {
248034,
},
["Pforte ins Nirgendwo"] = {
248035,
},
["Flammen der Tiefe"] = {
248036,
},
["Innerer Lichtschein"] = {
248037,
},
["Geistaura der Tortaka"] = {
248038,
},
["Geisterstrahl"] = {
248039,
248041,
248042,
248043,
256804,
283417,
1250059,
1304586,
},
["Sturmbräus letzter Atemzug"] = {
248044,
},
["Läuterungsprotokoll"] = {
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
["Essenz aufspalten"] = {
248049,
248232,
266067,
266068,
266069,
266080,
},
["War-Adept Essence Visual"] = {
248052,
},
["Vulkanische Hülle"] = {
248053,
453493,
},
["Segen von Pa'ku"] = {
248054,
259241,
},
["Dunkler Vorstoß"] = {
248055,
248057,
248059,
248060,
254598,
254600,
},
["8.0 Wheelbarrow New Anim (Vehicle)"] = {
248056,
},
["Finns Pistole"] = {
248062,
248082,
248115,
274574,
420187,
},
["Segen von Torcali"] = {
248063,
},
["Rifts Exit Point Storage"] = {
248064,
},
["Verderbnis des Seelenschinders"] = {
248066,
},
["Großer Schwung"] = {
248067,
248071,
254601,
},
["Mächtige Schrapnellexplosion"] = {
248070,
248076,
248077,
248079,
248080,
248094,
248309,
},
["Chaostheorie"] = {
248072,
337551,
389687,
390195,
},
["Umarmung des Vergessens"] = {
248074,
},
["Herzbrunnen deaktivieren"] = {
248078,
},
["Kopfputz des Ungetüms"] = {
248081,
},
["Die Parselzunge"] = {
248084,
248085,
},
["Segen von Gonk"] = {
248086,
},
["Schnelligkeit der Windläufer"] = {
248087,
248088,
281297,
},
["Umhang des unsichtbaren Raubtiers"] = {
248089,
248212,
},
["~Fass, visuell"] = {
248090,
},
["König der Gruben"] = {
248092,
},
["Netherbeschwörung"] = {
248093,
},
["Nahkampfleutnant beschwören"] = {
248095,
},
["Zaubernden Leutnant beschwören"] = {
248096,
},
["'Arkanbeschuss' löst 'Arkane Kugel' aus"] = {
248098,
},
["Gebändigter Höllenbestienkern"] = {
248099,
248146,
},
["Zerschmetterte Fragmente von Sindragosa"] = {
248100,
248176,
},
["Der Wind weht"] = {
248101,
281452,
},
["Säulen des innersten Lichts"] = {
248102,
281291,
},
["Bann des scharlachroten Inquisitors"] = {
248103,
248289,
},
["Tapferkeit der Horde"] = {
248104,
},
["Die leere Krone"] = {
248106,
248201,
281492,
},
["Der Fluch der Ruhelosigkeit"] = {
248107,
281493,
},
["Send Event Delay"] = {
248108,
},
["Der erste Tote"] = {
248110,
248210,
},
["Sturmrufer des Aszendenten"] = {
248111,
},
["Der Meister der Ernte"] = {
248113,
},
["Ararats Blutspiegel"] = {
248117,
},
["Das Auge des großen Sturms"] = {
248118,
},
["Todeskreischer"] = {
248119,
},
["Berserker der Valarjar"] = {
248120,
},
["Ritual bannen"] = {
248123,
248125,
},
["Loa opfern"] = {
248124,
},
["Verdunkeltes Überbleibsel"] = {
248128,
248129,
248130,
1262060,
1262097,
},
["ANIM TEST"] = {
248131,
248991,
248992,
248993,
},
["Stir Anim Test"] = {
248132,
},
["Stygischer Angriff"] = {
248133,
331689,
356204,
356205,
356206,
356207,
},
["Fesseln von Rezan"] = {
248134,
248135,
},
["Gratpirscher beschwören"] = {
248136,
},
["Sharpen Anim Test"] = {
248138,
},
["Pour Anim Test"] = {
248140,
},
["Boden zerbersten"] = {
248141,
},
["Auge des Wirbelsturms"] = {
248142,
248145,
},
["Near Wave Event Aura"] = {
248143,
},
["Wave Marker Aura Tall"] = {
248144,
},
["Eruptierender Höllenbestienkern"] = {
248147,
},
["Erleben"] = {
248160,
249810,
249916,
255198,
275581,
},
["Rezan reiten"] = {
248162,
},
["Strahlendes Mondlicht"] = {
248163,
394121,
},
["Rezan befreien"] = {
248164,
272998,
},
["Todeskegel"] = {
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
["Todesnebel"] = {
248167,
248290,
266981,
266982,
342052,
342582,
371202,
},
["Magmagewalt"] = {
248168,
248169,
470647,
470648,
},
["Schwelende Klaue"] = {
248170,
248171,
},
["Drachenfangschlächter"] = {
248172,
248173,
},
["Zorn des Frostwyrms"] = {
248177,
408368,
},
["Berserkerwut der Valarjar"] = {
248179,
},
["Rezan"] = {
248180,
},
["Dunkles Schinden"] = {
248184,
254577,
},
["Profane Aura"] = {
248187,
},
["Vindikaarziel aktivieren"] = {
248188,
},
["~Gespräch mit Rezan und Rastakhan"] = {
248189,
},
["Inseln"] = {
248191,
259547,
273902,
286094,
286491,
298511,
},
["Credit - fetish interact"] = {
248192,
},
["Schriftrolle des Infernos"] = {
248193,
253210,
},
["Düsenantriebe"] = {
248194,
248995,
},
["Kil'jaeden Farclip Aura"] = {
248197,
},
["Steintöter"] = {
248198,
},
["Dämonenschneide"] = {
248199,
},
["Nagelring"] = {
248200,
470627,
},
["Tomb of Sargeras - Spirit of Netrezaar - 2"] = {
248202,
},
["Tanzmusik"] = {
248203,
248207,
},
["In Nähe des Hafens"] = {
248204,
},
["Wiedervereinen"] = {
248205,
},
["Tomb of Sargeras - Spirit of Netrezaar"] = {
248206,
},
["Gespräch: Wiedervereint"] = {
248213,
},
["Update Phase Shift Zone Aura"] = {
248216,
452571,
474395,
1245303,
1245706,
},
["Schriftrolle der Weisung"] = {
248217,
256812,
},
["Waffen des Hundemeisters"] = {
248218,
470629,
},
["Herz der Leere"] = {
248219,
248296,
449880,
449887,
},
["Führungsspur für Tortollaner"] = {
248220,
},
["Dunkle Rückkopplung"] = {
248221,
270374,
},
["Sprungplattform"] = {
248222,
361924,
361925,
361937,
378306,
378390,
386209,
386213,
388481,
1214633,
1214635,
1214639,
1214648,
1239212,
},
["PH - Teleport to Foundry"] = {
248234,
248235,
},
["Dunkle Verwicklung"] = {
248239,
248249,
254606,
},
["Nie alternden Bronzedrachen beschwören"] = {
248240,
},
["Morastnebel"] = {
248243,
},
["Wählt das Urteil des Lichts"] = {
248244,
},
["Teufelsherzband auswählen"] = {
248245,
},
["Mehr Punkte"] = {
248246,
},
["Weniger Punkte"] = {
248247,
},
["Sporen tragen"] = {
248248,
},
["Infernolandung"] = {
248250,
255472,
},
["Infernoraketen"] = {
248252,
248255,
},
["Feuerspucker"] = {
248256,
},
["Blutfaust"] = {
248257,
470637,
},
["General Trigger 22 to Self"] = {
248258,
},
["Barkeepers Pulle"] = {
248260,
470631,
},
["Häscher der Schädelesse"] = {
248262,
},
["Keris von Zul'Serak"] = {
248264,
},
["Die grausame Hand von Timmy"] = {
248265,
},
["Fäuste der Verdammten"] = {
248266,
},
["Gespenstersense"] = {
248267,
},
["Klinge des Elenden"] = {
248269,
},
["Ertränkende Wasser"] = {
248270,
278817,
},
["Lichtgeschmiedete Kriegspanzerung beschwören"] = {
248272,
248273,
250436,
255492,
},
["Galganns Feuerhammer"] = {
248274,
},
["Giftspucker"] = {
248276,
1286333,
1286334,
1286339,
1286340,
},
["Hakenklaue"] = {
248277,
},
["Urteilsschlag"] = {
248291,
248292,
249981,
249993,
250433,
250889,
},
["Die Alabasterlady"] = {
248295,
335928,
},
["Cosmetic Acid Spit"] = {
248299,
},
["Kin'garoth Energize Periodic"] = {
248303,
248316,
},
["Wilde Beschwörung"] = {
248304,
254592,
281218,
401131,
},
["Himmelsflosse beschwören"] = {
248306,
},
["Sphärenjäger beschwören"] = {
248307,
467807,
1242534,
},
["Eier zerstören"] = {
248310,
1302953,
},
["Seelenseuchenkugel"] = {
248317,
},
["Explosion des blühenden Pilzes"] = {
248318,
},
["Consume Energy 100%"] = {
248319,
},
["Conversation - Mayor's Bulletin"] = {
248322,
},
["Credit - Farmer's Journal"] = {
248323,
},
["Credit  - Ava's Note"] = {
248324,
},
["Credit - Rancher's Letter"] = {
248325,
},
["Ställe bauen"] = {
248331,
248337,
248341,
248378,
248379,
248380,
},
["Kriegsfrontbefehlsleiste"] = {
248343,
},
["Pilz tragen"] = {
248344,
313155,
},
["Talisman des Propheten"] = {
248345,
252295,
},
["Zeichen des Zweiten"] = {
248362,
},
["PPLP Active"] = {
248363,
},
["Teufelsschneise"] = {
248365,
248795,
248796,
250151,
250170,
},
["Eisen"] = {
248366,
259942,
260801,
261664,
282542,
282546,
},
["Einhüllende Verdammnis"] = {
248370,
},
["Nagaspeer"] = {
248371,
},
["Credit - Charm Removed"] = {
248372,
},
["Seuchenkugel"] = {
248376,
},
["Kaufen"] = {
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
["Rezept: Lichtblutelixier"] = {
248381,
},
["Gegenstandsstufe festlegen"] = {
248384,
248385,
248386,
248387,
254483,
},
["Seelenseuche"] = {
248396,
},
["Alptraumfänger benutzen"] = {
248398,
},
["Rezept: Tränen der Naaru"] = {
248402,
},
["Rezept: Astraler Alchemistenstein"] = {
248403,
},
["Instabile Falle"] = {
248411,
248412,
248413,
254595,
254596,
254597,
},
["~Charm Visual~"] = {
248415,
},
["~Active Charm Visual~"] = {
248416,
},
["Pour Hold Anim Test"] = {
248418,
},
["Zerfetztes Teufelsherzband"] = {
248419,
},
["~Witch Circle Visual~"] = {
248420,
},
["Schriftrolle des Infernos benutzen..."] = {
248421,
},
["Im Feuer verbrennen"] = {
248422,
},
["Auf Pferd reiten"] = {
248426,
248440,
},
["Generisches Feuer, auflösen"] = {
248427,
},
["Credit - Eastern Effigy"] = {
248428,
},
["Credit - Southern Effigy"] = {
248429,
},
["Credit - Western Effigy"] = {
248430,
},
["Stratholme Intro Scene"] = {
248435,
},
["Schriftrolle der Wunderheilung"] = {
248438,
},
["Bilder der Verdammnis"] = {
248442,
248444,
},
["Raffinesse des Waldläufers"] = {
248443,
408518,
408579,
},
["Erschaffung"] = {
248447,
},
["Andorhal Intro Scene"] = {
248448,
},
["Hyjal Intro Scene"] = {
248449,
},
["Well of Eternity Intro Scene"] = {
248450,
},
["Open L'ura's Door Conversation"] = {
248451,
},
["Door Barrier Visual"] = {
248453,
},
["Schritt"] = {
248454,
322703,
341581,
348309,
},
["Credit - Lesser Effigy"] = {
248462,
},
["Xe'ra führen"] = {
248463,
},
["Feuerwerk von Donnerfels"] = {
248464,
},
["~Herrin Ssin Intro"] = {
248465,
},
["Festtagsfeuerwerk"] = {
248469,
308211,
1252155,
},
["Flucht zum Trübsumpf"] = {
248470,
},
["Cosmetic - Kneel and Channel"] = {
248472,
305529,
},
["Schlachtfeldkenntnisse"] = {
248473,
},
["Todesfluch"] = {
248476,
255674,
271231,
271919,
278242,
},
["Teleport: Reich des Todes (fingiert)"] = {
248477,
248560,
},
["Teufelshunger"] = {
248479,
469898,
},
["Saphrishs Stab beschwören"] = {
248480,
1266451,
},
["Blick von Saphrishs Stab"] = {
248481,
},
["~Sprungmarkierung beschwören"] = {
248482,
},
["Dreadlord Spawn"] = {
248493,
},
["Schriftrolle der Illusion"] = {
248495,
},
["Himmel des Alten Gottes"] = {
248514,
},
["Ableiten"] = {
248518,
248519,
},
["Talgath erscheint"] = {
248520,
},
["Schattenhafte Illusion, visuell"] = {
248524,
},
["Gestalt des Gral"] = {
248527,
},
["Tödlicher Schwimmer"] = {
248528,
},
["Haigestalt abbrechen"] = {
248530,
265418,
265556,
345123,
},
["Opfergabe für Gral"] = {
248534,
},
["_JKL - AI Behavior Tree Test"] = {
248536,
},
["Zur Vindikaar teleportieren"] = {
248543,
250329,
251898,
251906,
251907,
258297,
258298,
418549,
419500,
423208,
},
["Die Ankunft"] = {
248544,
257565,
},
["Klickbare Questbox beschwören"] = {
248548,
248549,
},
["Flugscheibe der Legion"] = {
248550,
},
["Kryptatäuscher beschwören"] = {
248551,
},
["Teleport: Fallhafen"] = {
248554,
248561,
265251,
},
["Reverse Cast Chromie Ride"] = {
248555,
},
["Auf Böttcher reiten"] = {
248559,
},
["Spire of Woe Trigger"] = {
248564,
},
["Kill Credit: Any Spire Dismantled"] = {
248565,
},
["Truhe voller Gold"] = {
248568,
248571,
248573,
},
["Boost 2.0 - Immune Damage - Cast Visual"] = {
248570,
},
["Kummervoller Stoß"] = {
248572,
},
["Step 2 Start Conversation"] = {
248574,
},
["Warfront Cleanup"] = {
248575,
},
["~Ebenhorn, Alter Gott unterworfen~"] = {
248576,
249007,
},
["Step 3 Start Conversation"] = {
248577,
},
["Step 3 End Conversation"] = {
248578,
},
["Boost 2.0 - Healer - Trigger Heal Event"] = {
248581,
},
["Pläne: Teufelsschieferanker"] = {
248582,
},
["Krubbs Panzer"] = {
248584,
},
["Pläne: Empyriumbrustplatte"] = {
248589,
},
["Bindende Wasser"] = {
248596,
273276,
},
["Bauplan: Gravitationsverringerungspantoffeln"] = {
248600,
},
["Gebundenen Gezeitenelementar beschwören"] = {
248605,
272257,
278986,
},
["Nach Bösewichten suchen"] = {
248607,
248608,
248611,
267844,
},
["Holy Beam (Base to Base)"] = {
248610,
},
["Talgath Conversation"] = {
248614,
},
["Velen Flashback: Sargeras Appears to the Triumvirate"] = {
248615,
248617,
},
["Despawn Personal Phase"] = {
248618,
254370,
279110,
281308,
284079,
285750,
294169,
295156,
295611,
296680,
298541,
309824,
325979,
325980,
325993,
326578,
326591,
326592,
340029,
343583,
346996,
353002,
364970,
365083,
367020,
407400,
430781,
},
["Spin Up Personal Phase"] = {
248619,
},
["Dem Tode geweiht"] = {
248621,
248622,
},
["Letztes Gebet"] = {
248628,
},
["Die Truppe ist wieder beisammen"] = {
248630,
},
["Raketenflug aus dem Zertrümmerten Übergang"] = {
248633,
},
["Molch baut Rakete auf"] = {
248634,
},
["Rakete enthüllen"] = {
248635,
},
["Auslese"] = {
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
["Q47596 Turn-in"] = {
248647,
248649,
},
["Tigeraugengebräu!"] = {
248648,
},
["Bauplan: Wurmlochgenerator: Argus"] = {
248661,
},
["Grenja Skull: Gossip Option 1"] = {
248666,
},
["Inbrunst des Lichts"] = {
248667,
},
["Azeritgeysir"] = {
248668,
291100,
291102,
},
["Unbändige Qual"] = {
248669,
248671,
},
["TEST Ride Vehicle"] = {
248670,
},
["Grenja Skull: Gossip Option 2"] = {
248673,
},
["~Azerit-Eroberungspunkt beschwören~"] = {
248674,
},
["Grenja Skull: Gossip Option 3"] = {
248677,
},
["Grenja Skull: Gossip Option 4"] = {
248678,
},
["Volni Skull: Gossip Option 1"] = {
248680,
},
["Volni Skull: Gossip Option 2"] = {
248681,
},
["Volni Skull: Gossip Option 3"] = {
248682,
},
["Volni Skull: Gossip Option 4"] = {
248683,
},
["Man'zul Skull: Gossip Option 1"] = {
248684,
},
["Man'zul Skull: Gossip Option 2"] = {
248685,
},
["Man'zul Skull: Gossip Option 3"] = {
248686,
},
["Man'zul Skull: Gossip Option 4"] = {
248687,
},
["Azerit aktivieren"] = {
248688,
305698,
},
["Talgath Encounter End"] = {
248692,
248693,
},
["Lied des Meeres"] = {
248694,
248695,
289971,
289974,
289975,
1240083,
1249457,
},
["~Aufgabe abgeschlossen: Schuss auf Fass"] = {
248699,
},
["Auf Esel reiten"] = {
248703,
},
["~Gespräch zum Schießen auf das Fass"] = {
248704,
},
["~Earthquake Camera Shake"] = {
248719,
},
["_JKL - Behavior Tree - Apply Marker Aura - X"] = {
248723,
},
["Echos der Verdammnis"] = {
248725,
248732,
248740,
248835,
},
["_JKL - Behavior Tree - Cancel Marker Aura - X"] = {
248726,
},
["7.3 Argus Dungeon - Void Brute Mythic Image"] = {
248727,
},
["Fass mit Fischen"] = {
248728,
344110,
410949,
},
["Brennender Ruf"] = {
248729,
},
["Die Sirenenlied: Abspielen der Szene erzwingen"] = {
248731,
},
["In den Seilen"] = {
248734,
},
["Ewiges Zwielicht"] = {
248736,
},
["The Siren's Call: Teleport 2"] = {
248738,
},
["Warn Players of Eternal Twilight"] = {
248742,
},
["Nara Wildmane Credit"] = {
248746,
},
["Kador Cloudsong Credit"] = {
248751,
},
["Muster: Lichtgewirkte Bundhosen (Rang 1)"] = {
248752,
},
["Diebischer Schachzug"] = {
248762,
},
["Tarnung der Vindikaar"] = {
248778,
248820,
},
["Schleier der arkanen Echos"] = {
248779,
250832,
251491,
251492,
254809,
},
["Speer der Verdammnis"] = {
248789,
248861,
},
["Liste mit Vorlagen: Juwelierskunst von Argus"] = {
248792,
},
["Aponi Brightmane Credit"] = {
248793,
},
["Liste mit Vorlagen: Kronen von Argus"] = {
248797,
},
["Liste mit Mustern: Lederverarbeitung von Argus"] = {
248798,
},
["Kreuzfahrerrausch"] = {
248802,
248803,
249982,
},
["Die Haibraut anpingen"] = {
248805,
},
["Applaus"] = {
248806,
452458,
452461,
452471,
1266754,
},
["Zwiebeln schneiden"] = {
248808,
250130,
},
["Nickel beschwören"] = {
248809,
},
["Permanent Feign Death (Stun, Untrackable, Force Var 0)"] = {
248811,
},
["Eligible for Personal Phase"] = {
248816,
254937,
},
["Verzehrende Stille"] = {
248818,
},
["Jagdhund"] = {
248828,
1319857,
},
["Spawn Event 1 Check"] = {
248834,
},
["Bananen der Unsichtbarkeit"] = {
248838,
283930,
},
["Klon erschaffen"] = {
248840,
},
["Ruf zum Licht"] = {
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
["Tormeisterschaft"] = {
248855,
},
["Wasser der Vision"] = {
248858,
},
["Empyriumnieten"] = {
248864,
},
["Cosmetic - Ball On Horn DNT"] = {
248866,
},
["Empyriumbrustpanzer"] = {
248867,
},
["Cosmetic - Flowers On Head DNT"] = {
248868,
},
["Empyriumrückenplatte"] = {
248869,
},
["Prototype Gravitational Reduction Slippers - Cover"] = {
248872,
},
["Prototyp von Gravitationsverringerungspantoffeln"] = {
248873,
248874,
248875,
},
["Pantoffeln kalibrieren"] = {
248876,
248877,
},
["Prototype Gravitational Reduction Slippers - Jump 01"] = {
248879,
},
["Prototype Gravitational Reduction Slippers - Jump 02"] = {
248880,
},
["Prototype Gravitational Reduction Slippers - Jump 03"] = {
248881,
},
["Ranzen tragen"] = {
248886,
},
["Kritische Verwandlung"] = {
248888,
},
["Hinfortwarpen"] = {
248893,
},
["Holy Fade In with Light Beam (Spawn)"] = {
248895,
},
["Zum Rückrufsignal teleportieren"] = {
248899,
},
["A Harsh Mistress - Clear Auras"] = {
248903,
},
["Ermächtigungstrank"] = {
248905,
248921,
},
["A Harsh Mistress - Text Aura 01"] = {
248907,
},
["A Harsh Mistress - Text Aura 02"] = {
248908,
},
["Enstraas Gerböl"] = {
248914,
},
["Destroy Mats - Abandon - Empyrial Breastplate"] = {
248916,
},
["Sturmberührt"] = {
248918,
257773,
371581,
388935,
389544,
389592,
389608,
},
["Segen des Himmelsrufers"] = {
248922,
257730,
},
["~Client-Szene abspielen~"] = {
248923,
258631,
258633,
},
["Feeding Dinos DNT"] = {
248924,
},
["~Teleport: Fahrzeug verlassen~"] = {
248935,
249937,
249939,
},
["Voodoo der Freiheit"] = {
248936,
},
["Empyriumreif"] = {
248937,
},
["Empyriumhesselitfassung"] = {
248938,
},
["Empyriumolivinfassung"] = {
248939,
},
["Empyriumkrone"] = {
248940,
},
["Destroy Mats - Abandon - Empyrial Crown"] = {
248943,
},
["Weinen"] = {
248944,
410374,
463987,
463989,
463991,
},
["Bodenrisse"] = {
248946,
288423,
436356,
},
["Heilige Gestalt"] = {
248948,
},
["Versengte Leiche"] = {
248949,
288492,
},
["Horde Spawner"] = {
248950,
},
["Grant Light's Judgment Trigger"] = {
248952,
},
["Teufelsherzband gewähren"] = {
248953,
},
["Play Client Scene"] = {
248955,
281154,
},
["Periodic"] = {
248957,
},
["Mitternacht"] = {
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
["Beißende Insekten"] = {
248961,
},
["Animation Test - Cauldron"] = {
248963,
},
["Zerschmettern..."] = {
248964,
313950,
},
["Abandon Scenario - Felwing Ledge"] = {
248966,
},
["Abandon Scenario - Dispersion of the Discs"] = {
248967,
},
["Abandon Scenario - Stirring in the Shadows"] = {
248969,
},
["Argustrupp - Teufelszerschlagene rekrutieren"] = {
248970,
},
["Abandon Scenario - Throne of the Four Winds"] = {
248971,
},
["Argustrupp - Leerenzerschlagenen rekrutieren"] = {
248972,
},
["Abandon Scenario - Trial of Rage"] = {
248973,
},
["Argustrupp - Armee des Lichts rekrutieren"] = {
248974,
},
["Animation Test - Sharpening Stone"] = {
248975,
},
["Animation Test - Jar Hold"] = {
248977,
},
["Teufelszerschlagener"] = {
248978,
248979,
},
["Leerenzerschlagene"] = {
248980,
248981,
},
["Armee des Lichts"] = {
248982,
248983,
},
["Ruf zum Licht auswählen"] = {
248996,
},
["Ruf zum Licht gewähren"] = {
248997,
},
["Animation Test - Troll Wheelbarrow"] = {
248998,
},
["Tarnvorrichtung der Vindikaar auswählen"] = {
248999,
},
["Tarnvorrichtung der Vindikaar gewähren"] = {
249000,
},
["Teleportersignal der Vindikaar gewähren"] = {
249001,
},
["Teleportersignal der Vindikaar auswählen"] = {
249002,
},
["Lichtgeschmiedete Kriegspanzerung auswählen"] = {
249003,
},
["Lichtgeschmiedete Kriegspanzerung gewähren"] = {
249004,
},
["Tür erschaffen"] = {
249005,
249915,
249950,
},
["Große Verschiebung"] = {
249009,
},
["Zwiebel erschaffen"] = {
249012,
},
["Rückkopplung - Besudelte Schritte"] = {
249014,
},
["Rückkopplung - Brennende Glut"] = {
249015,
},
["Rückkopplung - Anvisiert"] = {
249016,
},
["Rückkopplung - Arkane Singularität"] = {
249017,
},
["Aufdeckungsaura"] = {
249044,
307393,
436330,
},
["Bear Fishing"] = {
249045,
},
["Placed Kill Credit"] = {
249046,
249938,
250116,
258232,
258613,
},
["Apocalypse Blast Trigger"] = {
249048,
},
["+2 Siegpunkte!"] = {
249049,
},
["+1 Siegespunkt!"] = {
249050,
},
["+16 Siegpunkte!"] = {
249051,
},
["+12 Siegpunkte!"] = {
249052,
},
["Ermächtigung - Gelb"] = {
249053,
249907,
},
["Ermächtigung - Rot"] = {
249054,
249908,
},
["Ermächtigung - Grün"] = {
249055,
249909,
},
["Ermächtigung - Blau"] = {
249056,
249910,
},
["Aura abbrechen und Phasenverschiebung aktualisieren"] = {
249059,
},
["Area Trigger - On Enter Cast Spell On Area Trigger Creator (Only Own Summons)"] = {
249061,
},
["Area Trigger - On Leave Cast Spell On Area Trigger Creator (Only Own Summons)"] = {
249062,
},
["Lasst es raus"] = {
249063,
256204,
},
["7.3 Test (Area Trigger Range Check Summons) - ELM"] = {
249064,
},
["Frösche gefangen"] = {
249076,
},
["Dunkles Verdorren"] = {
249080,
},
["Instabiler Übergang"] = {
249082,
},
["Mit Getreuem von Zul sprechen"] = {
249083,
277176,
277177,
},
["Botenbestie"] = {
249092,
249093,
},
["Teleporter"] = {
249094,
1224523,
1230515,
1230526,
1230527,
1264244,
1264261,
1264267,
},
["Skalierungsmodifikator +40%"] = {
249096,
1271264,
},
["Battle Suit Cosmetic Field of Fire"] = {
249099,
249100,
},
["Credit - Onion Looted"] = {
249102,
},
["Die Tore durchbrechen"] = {
249106,
249107,
},
["Blutfliegen freilassen"] = {
249108,
250131,
},
["Gift verabreichen"] = {
249110,
250132,
},
["Boss Fell Reaver Approach"] = {
249111,
249112,
},
["Schwaches Bannen"] = {
249115,
},
["Teufelshäscherboss besiegt"] = {
249117,
},
["Drain Sapped Voidlord Cosmetic"] = {
249120,
},
["Besiegelter Untergang"] = {
249121,
467900,
},
["Boss Portal Keeper Approach"] = {
249124,
},
["Portalhüterboss besiegt"] = {
249125,
},
["Krankheitsschild"] = {
249129,
},
["Famished Broken Cannibalize Ooze Cosmetic"] = {
249133,
},
["Boss Hounds Approach"] = {
249145,
249424,
},
["Bosshunde besiegt"] = {
249147,
},
["Boss War Council Approach"] = {
249152,
},
["Kriegsratboss besiegt"] = {
249154,
},
["Testing 01"] = {
249166,
},
["Ladung angebracht"] = {
249197,
249524,
},
["Troll Forest Cafe: Area Trigger Rain F/X"] = {
249199,
},
["Boss Eonar Approach"] = {
249247,
},
["Brennender Riss"] = {
249252,
249253,
249254,
},
["Konter"] = {
249279,
249821,
253683,
255342,
385256,
},
["Dämonenkämpfer beschwören"] = {
249280,
},
["Verschlingende Auslöschung"] = {
249293,
},
["Void Sludge Screen Effect"] = {
249294,
},
["Eonars Verwandlung"] = {
249296,
},
["Flammen der Neuerschaffung"] = {
249297,
249303,
249418,
},
["Wahnsinniger Stoß"] = {
249298,
},
["Lichtgeschmiedeten Kämpfer beschwören"] = {
249321,
255706,
},
["Abstimmung - Gelb"] = {
249323,
},
["Abstimmung - Rot"] = {
249324,
},
["Abstimmung - Grün"] = {
249325,
},
["Abstimmung - Blau"] = {
249326,
},
["Waffenkammerschlüssel neu schmieden"] = {
249330,
},
["Astrale Wachen beschwören"] = {
249335,
249336,
},
["Planetare Verschiebung"] = {
249347,
},
["Fahrtgeschwindigkeit"] = {
249352,
},
["Gespenstermodus"] = {
249359,
249362,
},
["Bandagieren..."] = {
249366,
},
["Eonarboss gerettet"] = {
249373,
},
["Kriegsvorräte"] = {
249376,
249378,
},
["Cosmetic Heal Channel"] = {
249402,
},
["Flügel 1 gesäubert"] = {
249441,
249674,
},
["Waffenkammertür geöffnet"] = {
249444,
},
["Waffenkammer des Triumvirats aufschließen"] = {
249446,
},
["Abflug der Vindikaar"] = {
249454,
},
["Ankunft der Vindikaar"] = {
249456,
},
["Verwüstungsausbruch"] = {
249458,
},
["Fragment Cosmetic Cover"] = {
249470,
},
["Hart Backbord!"] = {
249489,
},
["Hart Steuerbord!"] = {
249490,
},
["Volle Fahrt voraus!"] = {
249491,
},
["Korvette von Kul Tiras"] = {
249498,
},
["Shadow State"] = {
249500,
},
["Generisch - Stadtanzeige - Mit Passanten reden (Selbst anvisieren)"] = {
249526,
},
["Demoliert"] = {
249535,
356039,
447513,
},
["Antrieb"] = {
249536,
383676,
383677,
393939,
},
["Diabolische Demolierung"] = {
249539,
249541,
},
["Sprengwucht"] = {
249543,
249544,
249547,
249549,
},
["Schiff verlassen"] = {
249568,
},
["Landung"] = {
249569,
286372,
350452,
375670,
400894,
},
["Backbordkanonen, Feuer!"] = {
249592,
},
["Steuerbordkanonen, Feuer!"] = {
249594,
},
["Fel State"] = {
249595,
},
["Eruptive Essenz"] = {
249629,
},
["Generisch - Stadt-NSC - Arbeiter - Bedürfnis hervorrufen - Ladung zur Ablage tragen, selbst"] = {
249650,
},
["Siegel der Waffenkammer"] = {
249655,
},
["Die Waffenkammer öffnen"] = {
249656,
},
["Heiliger Brunnen"] = {
249676,
249677,
250707,
},
["Schallende Dezimierung"] = {
249680,
249686,
249724,
},
["Generisch - Stadt-NSC - Arbeiter - Bedürfnis entfernen - Ladung zur Ablage tragen, selbst"] = {
249683,
},
["Sitz wechseln"] = {
249695,
},
["Nahrungsmittel zerkleinern"] = {
249697,
},
["Fraktion zurücksetzen"] = {
249708,
253674,
260915,
},
["Machterfüllter Lichtschild"] = {
249715,
},
["Propeller"] = {
249716,
249725,
},
["Band der Pein"] = {
249755,
},
["Boss Bounty Hunter Approach"] = {
249794,
},
["Boss Engineer Approach"] = {
249802,
},
["Kommandantin Atalaa getötet"] = {
249805,
},
["Ingenieurboss besiegt"] = {
249807,
},
["Fratze des Titaten"] = {
249863,
},
["Angriffsaura"] = {
249865,
},
["Sieger"] = {
249868,
255320,
255335,
369809,
369810,
412514,
},
["Eseltritt"] = {
249869,
},
["Die Mikronax"] = {
249870,
249889,
},
["Sengende Klauen"] = {
249875,
249876,
404939,
404942,
},
["Brandheiße Welle"] = {
249877,
249878,
249879,
249880,
249881,
249882,
},
["Die Mikronax - Fokussierung"] = {
249888,
},
["Heilige Vergeltung"] = {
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
["Holy Retribution Cosmetic"] = {
249898,
249899,
},
["~Zerbrechbare Barriere 3 beschwören"] = {
249906,
},
["~Trainingskurs - Controller anpingen"] = {
249911,
},
["Waffenverbesserung"] = {
249920,
},
["Teufelsleck"] = {
249922,
},
["Hexendoktormaske"] = {
249925,
},
["Seelenbrut"] = {
249926,
},
["Seelenknechtung"] = {
249943,
},
["~Dissolve Out~"] = {
249944,
},
["Start the Shadowguard Assault Conversation"] = {
249945,
},
["Dunkle Emanation"] = {
249946,
},
["Destroy the Wall, Start the Assault"] = {
249952,
},
["Urobliterum"] = {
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
["Despawn Saprish's Staff"] = {
249967,
},
["Heilige Waffe"] = {
249976,
432472,
432502,
432616,
432757,
441590,
},
["Lodernder Himmel"] = {
249984,
270758,
},
["Keine Azeritrückstände"] = {
249986,
},
["Alleria Initial Conversation"] = {
249987,
},
["Macht der Loa"] = {
249990,
1314933,
},
["Raketengetriebene Rakete"] = {
249991,
},
["Wassernado"] = {
249992,
257864,
387732,
389745,
},
["Irre Geschwindigkeit"] = {
249998,
},
["Leeching Power Step 02 Convo"] = {
249999,
},
["Alleria Describes L'ura Conversation"] = {
250011,
},
["Echos von Shadra"] = {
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
["Leeching Power Intro Convo"] = {
250014,
},
["Leeching Power Step 03 Convo"] = {
250015,
},
["Leeching Power Step Outro Convo"] = {
250016,
},
["Start Final Argus Dungeon Scene (No Cutscene)"] = {
250018,
},
["Alleria Transforms Conversation (No Cutscene)"] = {
250019,
},
["Start Final Argus Dungeon Scene (With Cutscene)"] = {
250021,
},
["Gegenzaubertalisman"] = {
250023,
},
["Alleria Transforms Conversation (With Cutscene) Pt 1"] = {
250024,
},
["Alleria Transforms Conversation (With Cutscene) Pt 2"] = {
250025,
},
["Flame Conversation"] = {
250026,
},
["Allerias Leerengestalt"] = {
250027,
},
["Determine Argus Dungeon Ending"] = {
250029,
},
["Blut aussaugen"] = {
250031,
},
["Arsenal: Lichtgeschmiedete Waffen"] = {
250032,
},
["VT"] = {
250035,
},
["Schattenhafte Überreste"] = {
250036,
263098,
},
["ADRPVT Ended"] = {
250038,
},
["Wehrlos"] = {
250044,
360415,
},
["Kopie anfertigen"] = {
250052,
250054,
250056,
250058,
},
["~Festgesetzt"] = {
250061,
},
["~Nicht festgesetzt"] = {
250062,
},
["Kajoshs Schriftrollenweisung"] = {
250082,
},
["Credit - Lucille Waycrest"] = {
250087,
},
["Sprengladung"] = {
250090,
271451,
329598,
},
["Kanonenkugelläufer"] = {
250091,
},
["Buch der Toten"] = {
250092,
},
["Aman'thuls Machenschaften"] = {
250095,
250097,
},
["~Ping Reade~"] = {
250098,
},
["Conversation - Area Secured"] = {
250099,
},
["Wache aktiviert"] = {
250100,
},
["Skelettschwung"] = {
250102,
},
["Credit - Villager 01 Questioned"] = {
250105,
},
["Credit - Villager 02 Questioned"] = {
250106,
},
["Credit - Villager 03 Questioned"] = {
250107,
},
["Credit - Villager 04 Questioned"] = {
250108,
},
["Credit - Villager 05 Questioned"] = {
250109,
},
["Credit - Villager Questioned"] = {
250110,
},
["Lo'gwush der Tapfere"] = {
250115,
},
["Abheben! - Einschlag"] = {
250117,
},
["~Ping Lucille~"] = {
250118,
},
["~Tell Rebecca to Move to Loc C~"] = {
250119,
},
["Marked Shot"] = {
250121,
250133,
},
["Hunter's Mark"] = {
250124,
},
["Krag'was Berührung"] = {
250127,
259947,
},
["Krag'was Berührung bannen"] = {
250134,
},
["Vulnerable"] = {
250137,
},
["Besudelte Schritte"] = {
250139,
250140,
314361,
314363,
314364,
},
["Azeritgranate"] = {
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
["Vantusrune: Aggramar"] = {
250143,
250144,
},
["Vantusrune: Argus, der Zerrütter"] = {
250145,
250146,
},
["Vantusrune: Kin'garoth"] = {
250147,
250148,
},
["Vantusrune: Eonar die Lebensbinderin"] = {
250149,
250150,
},
["Vantusrune: Weltenbrecher der Garothi"] = {
250152,
250153,
},
["Blutbeutel"] = {
250154,
},
["Vantusrune: Teufelshunde des Sargeras"] = {
250155,
250156,
},
["Vantusrune: Imonar der Seelenjäger"] = {
250157,
250158,
},
["Vantusrune: Portalhüterin Hasabel"] = {
250159,
250160,
},
["Vantusrune: Zirkel der Shivarra"] = {
250162,
250163,
},
["Vantusrune: Varimathras"] = {
250164,
250165,
},
["Vantusrune: Kriegsrat"] = {
250166,
250167,
},
["Velen Flashback: Escape from Argus"] = {
250174,
254671,
},
["Lichtgeschmiedeter Sprengsatz"] = {
250175,
250176,
},
["Despawn Velen"] = {
250178,
},
["Leerenriss verstärken"] = {
250182,
250185,
251115,
251116,
},
["Verheerender Strahl"] = {
250183,
250186,
253000,
},
["Max Energy"] = {
250189,
},
["Totem der Wiederbelebung"] = {
250190,
252720,
252726,
252728,
253626,
},
["Böser Voodoo"] = {
250192,
255960,
255967,
255968,
255970,
255971,
255972,
272618,
},
["Fragment"] = {
250193,
260258,
302447,
302448,
302449,
302451,
302461,
302463,
303176,
303177,
448610,
},
["Brennende Blutbestie beschwören"] = {
250198,
},
["Ohrwurm sammeln"] = {
250199,
},
["Vom Feuer verbrannt"] = {
250201,
},
["Das Kind von Licht und Schatten"] = {
250203,
254677,
1270272,
},
["Herbeiwarpen abgeschlossen"] = {
250204,
},
["Bursting Shot"] = {
250205,
250206,
250207,
},
["Seelentotem"] = {
250210,
255642,
},
["Astralfall"] = {
250225,
250226,
250228,
},
["Seelenanker"] = {
250229,
256675,
259537,
},
["Event - Onions Cut"] = {
250231,
},
["Event - Flies Released"] = {
250232,
},
["Event - Toxin Given"] = {
250233,
},
["Vernichtungsstrahl"] = {
250234,
250235,
250236,
250237,
250239,
250242,
250248,
250249,
252459,
295939,
296043,
303246,
1223740,
1223743,
1223749,
1223750,
1223751,
},
["Kleine Verhexung: Saurid"] = {
250238,
},
["Rapider Verfall"] = {
250241,
250694,
250696,
250697,
},
["Machtverschiebung"] = {
250244,
314791,
325130,
337435,
382440,
382445,
440344,
},
["Schwindende Kräfte"] = {
250246,
427626,
},
["Void Portal Channel"] = {
250250,
},
["Temporale Vorausahnung"] = {
250252,
250253,
252488,
},
["~WaffeBereit~"] = {
250254,
},
["Mächtige Schocklanze"] = {
250255,
},
["Mächtige Elektrifizierung"] = {
250256,
250257,
},
["Toxischer Sprung"] = {
250258,
250259,
250708,
395961,
395963,
395964,
},
["~Transformation: Drache zu Humanoid~"] = {
250260,
},
["Fallen lassen!"] = {
250261,
267134,
},
["Brandendes Blut"] = {
250262,
250263,
},
["Gestohlene Schriftrollen"] = {
250265,
},
["Generic Energize 50 Energy"] = {
250274,
},
["Schildkrötenei"] = {
250276,
},
["Vergiftete Blasrohrpfeile"] = {
250278,
},
["Beschädigter Anzug"] = {
250279,
250286,
},
["Giftbenetzter Pfeil"] = {
250280,
267934,
},
["Schriftrolle der Illusion: Strolch"] = {
250284,
250337,
},
["Giftinduzierter Schrecken"] = {
250285,
},
["Kürzlich vergiftet"] = {
250291,
},
["Abklingzeit von 'Urteil des Lichts'"] = {
250300,
},
["~Prüfen, ob beide Quests abgeschlossen sind"] = {
250304,
},
["~Quest markieren~"] = {
250307,
251520,
},
["Blutbeutel fallen lassen"] = {
250308,
250310,
},
["Lichtgeschmiedeten befreien"] = {
250325,
},
["Lichtgeschmiedete Verbündete"] = {
250327,
250336,
250339,
250341,
},
["Pein von Aman'thul"] = {
250335,
252479,
259068,
},
["Geisterzombie beschwören"] = {
250338,
},
["Nature Dissolve Out DNT"] = {
250344,
},
["Anhänger Bwonsamdis"] = {
250354,
},
["Staub zu Staub"] = {
250355,
},
["NSC verbrennt Leichname"] = {
250358,
},
["Wasserblitzfontäne"] = {
250359,
},
["Welle der Massenheilung"] = {
250360,
},
["Teleport zur Vindikaar"] = {
250362,
250365,
250367,
},
["Höhlenbewohner"] = {
250364,
},
["Toxischer Gestank"] = {
250368,
259572,
301826,
301850,
},
["Siechende Übelkeit"] = {
250372,
259574,
},
["Lichtherz"] = {
250383,
},
["Refraktionshülle"] = {
250386,
252207,
252208,
},
["Ohrwürmer beschwören"] = {
250387,
},
["Whirlwind"] = {
250392,
250395,
},
["Katzensprungansturm"] = {
250396,
250397,
250398,
250399,
},
["Test Armor"] = {
250400,
},
["7.3 Follower Equipment - Argus - Felbroken - More Than 16"] = {
250401,
},
["7.3 Follower Equipment - Argus - Felbroken - All Missions"] = {
250402,
},
["7.3 Follower Equipment - Argus - Felbroken - Hazards"] = {
250403,
},
["7.3 Follower Equipment - Argus - Voidscarred - Less Than 16"] = {
250405,
},
["7.3 Follower Equipment - Argus - Voidscarred - Mission Duration"] = {
250406,
},
["7.3 Follower Equipment - Argus - Voidscarred - Spells"] = {
250407,
},
["7.3 Follower Equipment - Argus - Lightforged - Less Than 16"] = {
250408,
},
["7.3 Follower Equipment - Argus - Lightforged - More Than 16"] = {
250409,
},
["7.3 Follower Equipment - Argus - Lightforged - All Missions"] = {
250410,
},
["7.3 Follower Equipment - Argus - Lightforged - Mission Duration"] = {
250413,
},
["7.3 Follower Equipment - Argus - Lightforged - Minions"] = {
250414,
},
["7.3 Follower Equipment - Argus - Legendary - Success/Duration"] = {
250415,
},
["7.3 Follower Equipment - Argus - Legendary - Less Than 16/Minion"] = {
250416,
},
["7.3 Follower Equipment - Argus - Legendary - Less Than 16/Spell"] = {
250417,
},
["7.3 Follower Equipment - Argus - Legendary - More Than 16/Minion"] = {
250418,
},
["7.3 Follower Equipment - Argus - Legendary - More Than 16/Hazard"] = {
250419,
},
["7.3 Follower Equipment - Argus - Legendary - All Missions/Spell"] = {
250420,
},
["7.3 Follower Equipment - Argus - Legendary - All Missions/Hazard"] = {
250421,
},
["Rohes Fleisch"] = {
250426,
294947,
},
["Zerstörte Panzerung"] = {
250427,
},
["Betrunkenenanimation"] = {
250429,
},
["Matrixbefeuerung"] = {
250430,
},
["Matrix Bunny"] = {
250431,
},
["Kreuzfahrersprung"] = {
250434,
251484,
251485,
251691,
},
["Lichtgeschmiedete Kriegspanzerung aktiviert"] = {
250437,
},
["Nahrung verzehren"] = {
250438,
250439,
250493,
},
["Frozen Orb"] = {
250440,
250441,
},
["Blutverwandlung"] = {
250451,
258080,
},
["Blutkommunikation"] = {
250465,
},
["A Colorful Key - Kill Credit - Blue Gem"] = {
250468,
},
["A Colorful Key - Kill Credit - Red Gem"] = {
250469,
},
["A Colorful Key - Kill Credit - Green Gem"] = {
250470,
},
["A Colorful Key - Kill Credit - Orange Gem"] = {
250471,
},
["A Colorful Key - Kill Credit - Purple Gem"] = {
250472,
},
["A Colorful Key - Kill Credit - Yellow Gem"] = {
250473,
},
["Buff Ground Visual"] = {
250476,
},
["Stachelkachel"] = {
250477,
250478,
250479,
},
["Mogufallen"] = {
250480,
},
["~Erhöhung von Heilung und Schaden auf der Insel"] = {
250483,
},
["Matrix nehmen und Urteil des Lichts aktivieren"] = {
250492,
251548,
},
["AI Avoidance Stalker"] = {
250496,
},
["Taxi Node"] = {
250498,
},
["[DNT] Q: 47696 General Trigger 1"] = {
250506,
},
["[DNT] Q: 47696 General Trigger 2"] = {
250508,
},
["Dunkle Herbeirufung"] = {
250510,
250511,
412348,
412349,
412356,
},
["AI Cast - Blue Gem"] = {
250512,
},
["AI Cast - Green Gem"] = {
250513,
},
["AI Cast - Orange Gem"] = {
250514,
},
["AI Cast - Purple Gem"] = {
250515,
},
["AI Cast - Red Gem"] = {
250516,
},
["AI Cast - Yellow Gem"] = {
250517,
},
["Landungserschütterung"] = {
250519,
250520,
},
["Blitzerschütterung"] = {
250521,
},
["Voidstream Visual"] = {
250522,
},
["Gelber Strahl"] = {
250525,
},
["Orangefarbener Strahl"] = {
250526,
},
["Geisteressenz"] = {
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
["Lichtgeschmiedeten beschwören"] = {
250531,
},
["Lichschild"] = {
250532,
419539,
},
["Letzter Strahl"] = {
250534,
},
["~Animationsersatz - Sirenenplatz"] = {
250535,
},
["Class Hall - Brawlers - Fight 04 - Clear Overmax Reward Credit"] = {
250536,
},
["Class Hall - Brawlers - Fight 03 - Clear Overmax Reward Credit"] = {
250537,
},
["Class Hall - Brawlers - Fight 02 - Clear Overmax Reward Credit"] = {
250538,
},
["Class Hall - Brawlers - Fight 01 - Clear Overmax Reward Credit"] = {
250539,
},
["Class Hall - Brawlers - Intro - Clear Reward Credit"] = {
250540,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 01"] = {
250541,
},
["[DNT] Q: 47696 General Trigger 3"] = {
250542,
},
["Lugeias Lied"] = {
250543,
},
["Lich anstupsen"] = {
250544,
},
["Teach Taxi Node: Vindicaar 1"] = {
250545,
},
["Players Cast Ending"] = {
250553,
},
["Bwonsamdis Ritual"] = {
250560,
},
["Fackel anzünden..."] = {
250572,
},
["Verblüffendes Brüllen"] = {
250573,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 02"] = {
250574,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 03"] = {
250575,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 04"] = {
250576,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 05"] = {
250577,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 06"] = {
250578,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 07"] = {
250579,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 08"] = {
250580,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 09"] = {
250581,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 10"] = {
250582,
},
["7.3 Raid Antorus - Bonus Roll Loot - Boss 11"] = {
250583,
},
["Stasiskanalisierung"] = {
250584,
251046,
},
["Toxische Lache"] = {
250585,
263922,
263927,
300867,
320072,
345407,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 01"] = {
250588,
},
["Irdene Blitze"] = {
250593,
},
["Cosmetic - Emote Eat (Blood)"] = {
250594,
},
["Kampfräucherwerk"] = {
250595,
250596,
250597,
250599,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 02"] = {
250598,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 03"] = {
250600,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 04"] = {
250601,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 05"] = {
250602,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 06"] = {
250603,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 07"] = {
250604,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 08"] = {
250605,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 09"] = {
250606,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 10"] = {
250607,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 11"] = {
250608,
},
["Kill Credit: Chronicler Arnlek (H)"] = {
250612,
},
["Placeholder Pacing Quest"] = {
250614,
250615,
},
["Summon Turalyon and Event Validation"] = {
250620,
},
["Seelenkollaps"] = {
250624,
346878,
346879,
},
["Phylakteriumsexplosion"] = {
250626,
},
["Validated Quest Accept"] = {
250633,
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
["Kondensierte Flamme"] = {
250634,
250676,
253082,
},
["Black Hole Channel"] = {
250635,
},
["Fahrzeug besteigen - Fahrt 001"] = {
250636,
},
["Periodic Void Missile"] = {
250640,
250643,
250644,
254745,
254746,
},
["Salbe des Häuptlings"] = {
250647,
251088,
},
["Berührung des Kosmos"] = {
250648,
},
["Void Orb Channel"] = {
250649,
},
["Encounter Start"] = {
250650,
},
["General Trigger 1:  Chronicler Arnlek (H)"] = {
250651,
},
["Void Affliction Channel"] = {
250654,
},
["Xibala Spawned DNT"] = {
250657,
},
["~Xibala Spielercharakter anpingen"] = {
250659,
},
["Geisterhafte Heimsuchung"] = {
250665,
255281,
255364,
255468,
},
["Etwas regt sich"] = {
250687,
250688,
250689,
250690,
},
["Gebündelte Macht"] = {
250692,
250740,
250753,
250756,
250759,
250761,
},
["Arkane Ansammlung"] = {
250693,
378074,
},
["Arrival at Wing 03"] = {
250695,
},
["Heiligen Bereich betreten"] = {
250698,
},
["Aggramar Boss Approach"] = {
250700,
250728,
},
["Pyrox Trigger Aura"] = {
250705,
},
["~Beschwörungsauslöser"] = {
250710,
},
["Belebte Sphäre"] = {
250715,
250716,
250717,
255731,
255732,
},
["Quell des Bandes der Seelen"] = {
250719,
256668,
},
["Flugpunkt lehren: Das Krokullager"] = {
250720,
},
["Schwelender Riss"] = {
250722,
},
["Check World State"] = {
250731,
251553,
},
["Grabblütensalbe"] = {
250733,
},
["Geographie aufnehmen"] = {
250734,
},
["Blutgesättigter Krogg"] = {
250735,
},
["Grabblütensalbe auftragen"] = {
250736,
},
["Vorlage kopieren"] = {
250738,
460992,
},
["Grabesvision"] = {
250741,
},
["Force Cast Copy Appearance"] = {
250743,
},
["Suchscheinwerfer"] = {
250744,
},
["Sealed Void Cache Visual"] = {
250745,
},
["Shadow Pounce Achievement Effect"] = {
250747,
},
["Kosmisches Starren"] = {
250752,
250755,
250757,
250758,
250763,
250824,
250900,
250912,
},
["Entfesselter Schlick"] = {
250764,
},
["Schröpfende Leere"] = {
250765,
250896,
251498,
},
["Lache aus reiner Leere"] = {
250766,
},
["Leerenentzug"] = {
250767,
451311,
451963,
451964,
},
["L'uras Flüstern"] = {
250768,
},
["Apfel halten"] = {
250769,
311114,
},
["Explosivmunition"] = {
250771,
250772,
250773,
305672,
305674,
305708,
305717,
305718,
312119,
312121,
312260,
},
["Chadwick Paxton der Verlassene blutet"] = {
250778,
},
["Matrixsignalverbindung benutzen"] = {
250779,
},
["Chadwick zusammenflicken"] = {
250780,
254820,
},
["L'uras Wort"] = {
250781,
},
["Beine einsammeln..."] = {
250782,
},
["Exothermer Riss"] = {
250789,
},
["Alleria befreit sich"] = {
250791,
},
["Windläufers Entschlossenheit"] = {
250792,
250794,
},
["Prüfen, ob alle Quests abgeschlossen sind"] = {
250795,
},
["Annähern an Varimathras"] = {
250797,
},
["~Leerenelf-Freischaltungsszenario starten~"] = {
250798,
},
["Seelenstrahleinschlag"] = {
250799,
},
["Pyroklastischer Ausbruch"] = {
250800,
250805,
250807,
250808,
250818,
252790,
},
["Bosszirkel besiegt"] = {
250806,
},
["~Leerenkugel visuell~"] = {
250809,
},
["~Enter Ruins Talking Head~"] = {
250810,
},
["Hirnsauger"] = {
250811,
},
["Fliege fressen"] = {
250812,
},
["Hammer und Nagel halten"] = {
250817,
362776,
},
["Aufbrechen..."] = {
250819,
252030,
},
["Ansteigender Druck"] = {
250820,
},
["Läuternde Flamme"] = {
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
387317,
393434,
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
["Angestachelt"] = {
250826,
250828,
},
["Teufelsherz von Argus"] = {
250827,
251493,
251494,
254810,
},
["Teleportersignal der Vindikaar"] = {
250831,
},
["Current Complete Talking Head"] = {
250833,
},
["Stellt Euch vor"] = {
250837,
},
["Completion Event"] = {
250838,
},
["Current Complete Delay"] = {
250839,
},
["Completion Event Delay"] = {
250842,
250843,
},
["Himmelsruferedelstein"] = {
250845,
250849,
250996,
251020,
254999,
},
["Verdampft"] = {
250847,
},
["Zerstörtes Schiff"] = {
250851,
},
["Abstürzendes Schiff"] = {
250852,
},
["Höhlenleuchten"] = {
250854,
},
["Weidenmann beschwören"] = {
250858,
251555,
},
["~Range Check Area Trigger~"] = {
250861,
},
["~Summon Joan escort NPC~"] = {
250862,
},
["Tollkühnes Stampfen"] = {
250863,
250868,
290543,
290544,
},
["Hinterhalt 1"] = {
250864,
},
["Gunst des Meeres"] = {
250865,
250866,
255452,
},
["Teufelsfeuerschmettern"] = {
250869,
290545,
},
["Heiltrank der Küste"] = {
250870,
252382,
252383,
252384,
},
["Manatrank der Küste"] = {
250871,
252385,
252386,
252387,
},
["Verjüngungstrank der Küste"] = {
250872,
252388,
252389,
252390,
},
["~Phase Exclusion Aura~"] = {
250874,
258437,
},
["~Phase Exclusion Aura Cancel~"] = {
250875,
},
["Wasserzauber"] = {
250876,
},
["Vindikaar"] = {
250877,
},
["Trank der Leichtfüßigkeit"] = {
250878,
252394,
252395,
252396,
},
["Netherlichtstärkung"] = {
250879,
},
["Teufelsschockbombardement"] = {
250880,
250885,
250887,
250888,
290546,
290547,
290548,
290549,
},
["Soul Beam Visible DNT"] = {
250881,
},
["Cancel Aura: Soul Beam Visible DNT"] = {
250882,
},
["Kill Credit - Crest of Knowledge"] = {
250884,
},
["Ruderboot fahren"] = {
250886,
},
["Vindicaar Goes Gold"] = {
250890,
250892,
},
["Hinterhalt 2"] = {
250894,
},
["~PH Wicker Man Transform~"] = {
250902,
},
["Blutiger Sprung"] = {
250904,
250909,
},
["Flugpunkt lehren: Schicksalspass"] = {
250905,
},
["Ruf des Leerenpirschers"] = {
250908,
250966,
251035,
},
["Liebeskrank"] = {
250911,
330509,
},
["Raketenfallschirm"] = {
250917,
250921,
361929,
},
["Bursting Dreadflame"] = {
250918,
250919,
},
["Teufelsschlammimmunität"] = {
250924,
},
["Zerreißendes Schmettern"] = {
250925,
251276,
285250,
385762,
386259,
386462,
386665,
386666,
387635,
407125,
},
["Umgebung"] = {
250928,
250930,
344937,
},
["Wirbelnde Teufelsmacht"] = {
250929,
},
["Makel des Blutgottes"] = {
250932,
},
["Großer Feuerbrand"] = {
250933,
},
["Rostige Klauen"] = {
250937,
250938,
},
["~Ruderbootfahrt abbrechen"] = {
250940,
},
["Überladener Himmelsruferedelstein"] = {
250942,
250959,
250995,
},
["~Ruder halten des Ziels abbrechen"] = {
250945,
},
["Anzeige: Ich bin ein Kleintier"] = {
250946,
},
["Sofort töten: Kleintier"] = {
250948,
},
["Richturteilsblitz"] = {
250949,
},
["Übler Ausstoß"] = {
250950,
269813,
269836,
269838,
269842,
269843,
},
["Sensenklingen"] = {
250951,
250953,
},
["Anhaltende Essenz"] = {
250954,
},
["Trank der Verhüllung"] = {
250956,
250960,
252400,
252401,
252402,
},
["Empfangen"] = {
250958,
265502,
},
["Schreckensschmettern"] = {
250961,
250962,
311023,
314883,
},
["Überwältigender Schlaghagel"] = {
250963,
250964,
254431,
254432,
},
["Zauber umkehren: Richturteilsblitz"] = {
250965,
},
["Introduction Conversation"] = {
250967,
250968,
250969,
250970,
250973,
250974,
250975,
250976,
250977,
250978,
250979,
250980,
250981,
250982,
250983,
250984,
250986,
250987,
250988,
250989,
250990,
250991,
250992,
250993,
251003,
251004,
251005,
251006,
251010,
251011,
251012,
251013,
251014,
251015,
251016,
},
["Basis errichten"] = {
250994,
},
["Vor Himmelsruferedelstein warnen"] = {
250997,
},
["Rüstung verstärken"] = {
250999,
472273,
},
["Ritualkreis ziehen"] = {
251002,
327859,
},
["Step Advance Conversation"] = {
251008,
},
["Credit - Cairn interact"] = {
251019,
},
["Fisch liefern"] = {
251025,
},
["Verbrennendes Schnappen"] = {
251026,
},
["Finns Fläschchen"] = {
251027,
},
["Ausbrechende Schatten"] = {
251033,
257238,
257240,
257484,
},
["Summon Lightforged Combatant Battleground"] = {
251036,
},
["~Finns Eskorte beschwören"] = {
251037,
},
["~Leerenastralen erschaffen~"] = {
251038,
},
["Reißender Schwung"] = {
251040,
254320,
270458,
},
["Teleport: Die Vindikaar"] = {
251041,
},
["Schreckensansturm"] = {
251042,
251043,
},
["Explosive Teufelsrune"] = {
251047,
251048,
},
["Schweineherz"] = {
251049,
},
["Explosionen"] = {
251052,
251060,
},
["~Tunnelteleport"] = {
251053,
251054,
251055,
251056,
},
["Eiternde Klauen"] = {
251058,
},
["Finn wirft Fläschchen"] = {
251065,
},
["Verwandlung: Talbuk"] = {
251073,
},
["Zorn der Großlektorin"] = {
251075,
251103,
251111,
},
["Lichtkreis"] = {
251076,
251077,
348540,
1229377,
1256029,
},
["Dunkle Visionen"] = {
251083,
},
["Zutaten vermahlen"] = {
251087,
},
["Herunterstürzen"] = {
251089,
282245,
283394,
287796,
287797,
321035,
321036,
321090,
},
["Bombardement anordnen"] = {
251091,
},
["Violetter Pfad"] = {
251095,
},
["Orangefarbener Pfad"] = {
251097,
},
["Grüner Pfad"] = {
251098,
},
["Eruptierender Spalt"] = {
251100,
},
["Violetter Pfad mit Katzenspuren"] = {
251101,
},
["Antorischer Umhang"] = {
251104,
},
["Antorische Brustplatte"] = {
251105,
},
["Auf die Trommeln hau'n - Ritual"] = {
251106,
},
["Antorische Schultern"] = {
251107,
},
["Antorischer Helm"] = {
251108,
},
["Antorische Gamaschen"] = {
251109,
},
["Antorische Stulpen"] = {
251110,
},
["Bombe legen"] = {
251112,
251174,
251175,
342679,
},
["Call of the Void Stalker"] = {
251121,
},
["Absorbierte Sporen"] = {
251123,
},
["Arkanetisches Reißen"] = {
251125,
},
["Gletschersphäre"] = {
251128,
251130,
},
["Gerechter Schild"] = {
251133,
251134,
},
["Leerensturm der Leerenelfen"] = {
251139,
262605,
},
["Meeresnebeltrank"] = {
251143,
252397,
252398,
252399,
},
["Klinge des Hochexarchen"] = {
251150,
268742,
268753,
343088,
},
["Sporenhalm"] = {
251153,
},
["Teufelswelle"] = {
251155,
251156,
},
["Verheerender Hieb"] = {
251159,
},
["Teufelskreuzschlag"] = {
251160,
422396,
432774,
},
["Teufelsdolchfächer"] = {
251161,
},
["Instabile Tränke"] = {
251163,
251164,
},
["Abwärtsschlag"] = {
251166,
316954,
},
["Überschreiben"] = {
251167,
267009,
338480,
397828,
397829,
397835,
397836,
397837,
397839,
397840,
397841,
397845,
406532,
461552,
461554,
461564,
461565,
461566,
461567,
461624,
461626,
461627,
1224291,
},
["Knisternde Teufelsmacht"] = {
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
["8.0 Nazmir Hand-off - Summons Aura"] = {
251183,
},
["Beschwörung aufrechterhalten: Rokhan"] = {
251184,
251236,
},
["Sprungschmetterhieb"] = {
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
["Werftexplosion"] = {
251189,
},
["Geisterhai"] = {
251191,
},
["Entfesselt das Licht"] = {
251192,
},
["Sorvos State"] = {
251193,
},
["Beschwörung aufrechterhalten: Jo'chunga"] = {
251195,
256335,
},
["Narez beschwören"] = {
251196,
},
["Beschwörung aufrechterhalten: Bwu'ja"] = {
251197,
},
["Beschwörung aufrechterhalten: Narez"] = {
251200,
},
["Beschwörung aufrechterhalten: Zel'duk"] = {
251201,
},
["Zel'duk beschwören"] = {
251202,
},
["Cosmetic - Demonic Circle (scale x2; Visual in Front)"] = {
251204,
},
["Rebecca sagen, dass sie sich zur Eskorte auf den Pfad begeben soll"] = {
251207,
},
["~Leerenelfen, Leergeistportal visuell~"] = {
251208,
},
["Fischerboottotem"] = {
251211,
251216,
},
["~Rissboss erschaffen~"] = {
251212,
},
["Rokhan anstupsen"] = {
251221,
},
["Instabiler Teufelskristall"] = {
251225,
251233,
},
["Baldrazar Intro Convo"] = {
251227,
},
["Konstrukt reanimieren"] = {
251229,
251237,
},
["Stahlhauttrank"] = {
251231,
252334,
252335,
252336,
},
["Rokhanbeschwörung abbrechen"] = {
251239,
},
["Aura abbrechen: Kleintieranzeige"] = {
251241,
},
["Schreckliche Inspiration"] = {
251245,
},
["Derber Schlag"] = {
251246,
},
["Seelentresor zerstören"] = {
251249,
},
["Keulas Helfer"] = {
251253,
251257,
},
["Festmahl der Fische"] = {
251254,
251258,
},
["Pterrordax erschrecken"] = {
251262,
251263,
},
["Teufelspyrolyse"] = {
251265,
251266,
},
["Alpakafütterungspfeife"] = {
251267,
},
["Geisterhaftes Trollkind - Abgeschlossen"] = {
251270,
},
["Entsetzlicher Pterrorschrei"] = {
251274,
},
["Kreischender Pterrordax"] = {
251275,
262764,
},
["Verderbte Klingen"] = {
251279,
251280,
251281,
251282,
},
["Kommt zu mir"] = {
251283,
},
["Gehorcht"] = {
251284,
},
["Pfeil (verfehlt)"] = {
251287,
},
["Sezahjins zuverlässiger Geierbogen"] = {
251288,
},
["Kupfermünze nehmen"] = {
251289,
251297,
},
["Corbyn beschwören"] = {
251291,
},
["Klauenhände"] = {
251292,
},
["Kupfermünze geben"] = {
251294,
},
["Labyrinth"] = {
251301,
251304,
},
["Kolossaler Rückschlag"] = {
251302,
330461,
338362,
},
["Transmutieren: Kräuter zu Erz"] = {
251305,
},
["Transmutieren: Kräuter zu Stoff"] = {
251306,
},
["Transmutieren: Erz zu Edelsteinen"] = {
251311,
},
["Tiefenlichtsmaragd"] = {
251315,
},
["Trank der Bluteruption"] = {
251316,
252341,
252342,
252343,
265514,
},
["Herrschaftsstrahl"] = {
251317,
251318,
251319,
},
["Gestalt des großen Adlers"] = {
251320,
},
["Sickernde Säure"] = {
251324,
251325,
},
["Teer spucken"] = {
251329,
},
["Öliger Klatscher"] = {
251330,
},
["Dämmerungsschlag"] = {
251337,
251338,
251339,
},
["Finns Fernrohr"] = {
251342,
280097,
},
["Blutgestalt"] = {
251344,
254119,
},
["_JKL - EF test"] = {
251351,
},
["Fokussierende Macht"] = {
251356,
},
["Gehässiger Hieb"] = {
251358,
316192,
},
["Schattenhafter Geist, visuell, verärgert"] = {
251361,
},
["Gebäude errichten"] = {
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
["Stab des frostigen Höhlenbewohners"] = {
251364,
253085,
253705,
265287,
265693,
265694,
265695,
},
["Rekrutieren"] = {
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
275953,
276694,
281419,
281432,
306433,
351895,
351905,
},
["Teleport A - Start"] = {
251367,
},
["Teleport B - Demontiertes Portal"] = {
251368,
},
["Teleport C - Abbild von Saprish"] = {
251369,
},
["Teleport D - Leerenschmiede"] = {
251370,
},
["Seaweed Credit"] = {
251371,
},
["Viererschlag"] = {
251386,
251399,
},
["Unheilvoller Strahl"] = {
251388,
},
["~Alter Gott löst sich auf"] = {
251389,
},
["Tür zerstören"] = {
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
["~Finaltor beschwören"] = {
251397,
},
["~Finaltor schließen"] = {
251398,
},
["Sense tragen"] = {
251400,
},
["Unkontrollierbar"] = {
251401,
},
["Agony"] = {
251404,
},
["Bündel tragen"] = {
251405,
},
["Corruption"] = {
251406,
},
["Kill Credit: Peon"] = {
251415,
},
["Fear"] = {
251419,
},
["Peon beschwören"] = {
251420,
258411,
},
["Summon Felhunter"] = {
251422,
},
["Shadow Bite"] = {
251423,
},
["Legion Ship Invasion Spawn"] = {
251446,
},
["Verderbendes Maul"] = {
251447,
254760,
},
["Ensemble: Polierte Rüstung des Triumvirats"] = {
251449,
},
["Ensemble: Lichtgewebtes Ornat des Triumvirats"] = {
251451,
},
["Grubenschlacke"] = {
251452,
251455,
251456,
251457,
},
["Ensemble: Sterlingkettenpanzer des Triumvirats"] = {
251453,
},
["Ensemble: Ehrwürdige Kampfplatte des Triumvirats"] = {
251454,
},
["Abyssischer Klammergriff"] = {
251458,
442422,
},
["Leerenpirschen"] = {
251459,
251461,
},
["~Trainingskurs - Teufelssaurier & Finaltreiber anpingen"] = {
251460,
},
["Trümmer werfen"] = {
251462,
378017,
378030,
378043,
},
["Matrixkristall der Vindikaar"] = {
251463,
255529,
},
["Credit - Evelyn Pare"] = {
251464,
},
["Hölleninfusion"] = {
251466,
},
["Druidenverwandlung, visuell"] = {
251471,
},
["Complete Scenario / Teleport To Deliverance Point"] = {
251472,
},
["Brennendes Spalten"] = {
251473,
1264093,
},
["Restriction Aura [DNT]"] = {
251474,
282270,
},
["Vindicaar Destroys Door"] = {
251475,
},
["Peon anpingen"] = {
251480,
267591,
267650,
267674,
},
["Üble Galle"] = {
251488,
256851,
281720,
281721,
1286778,
1286785,
1286869,
1286974,
},
["Schützender Schild"] = {
251501,
},
["Unstable Affliction"] = {
251502,
},
["Lebenskraft absorbieren"] = {
251503,
268180,
},
["Gebäude ausbauen"] = {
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
["Heiliger Ansturm"] = {
251521,
251522,
259772,
259773,
},
["Spell Lock"] = {
251523,
251922,
},
["Bogenblitzschlag"] = {
251524,
251525,
261792,
263607,
},
["Healthstone"] = {
251527,
},
["Drain Soul"] = {
251528,
},
["Arkanetischer Rückschlag"] = {
251529,
},
["Send Event - Vindicaar Destroys Door"] = {
251530,
},
["Göttliche Faust"] = {
251532,
269919,
},
["Befreiten Geist des Jägers beschwören"] = {
251536,
},
["Sar'jun rufen"] = {
251537,
},
["Gabe des Raumgängers"] = {
251538,
251539,
251543,
251561,
},
["Anti-Ausstieg"] = {
251540,
},
["Aussteigen"] = {
251541,
264129,
280167,
464717,
1221283,
},
["Passagieren sagen, sie sollen das Fahrzeug verlassen"] = {
251544,
},
["Credit - Wicker Burned"] = {
251545,
},
["Wärme der Kohlenpfanne"] = {
251547,
},
["~Hunter Phase Exclusion Aura~"] = {
251551,
},
["~Hunter Phase Exclusion Aura Cancel~"] = {
251552,
},
["Kill Credit - Dangerous Dino"] = {
251554,
},
["~Phase Exclusion~"] = {
251556,
253002,
253872,
254186,
254939,
259526,
},
["~Cancel Phase Exclusion~"] = {
251557,
253003,
254179,
254187,
254940,
259528,
},
["~Ping Wicker Man~"] = {
251558,
},
["Sur'jans Greifhaken"] = {
251559,
},
["Current Complete Conversation"] = {
251560,
},
["Lähmende Kälte"] = {
251563,
251564,
397644,
397700,
397729,
397730,
397761,
},
["Violettes Team"] = {
251567,
251578,
},
["Aura des Schwindens"] = {
251568,
},
["Rechtschaffene Stärkung"] = {
251569,
441090,
441091,
441092,
441093,
},
["Seelenbombendetonation"] = {
251571,
},
["Seelenexplosionsdetonation"] = {
251572,
},
["~Priest Phase Exclusion Aura~"] = {
251573,
},
["~Priest Phase Exclusion Aura Cancel~"] = {
251574,
},
["~Tell Mercy to Move to Loc B~"] = {
251576,
},
["Violettes Hordeteam"] = {
251579,
},
["Cosmetic - Infected Corpse"] = {
251583,
},
["Totem verbrennen"] = {
251584,
},
["Schatteninfusion"] = {
251587,
292828,
},
["Göttliche Salve"] = {
251590,
251591,
251593,
},
["Gespenstischer Blitz"] = {
251601,
},
["Brennt, Auflösen"] = {
251602,
},
["Anbeten"] = {
251603,
307003,
337359,
},
["Infizierter Leichnam"] = {
251604,
},
["Brennender infizierter Leichnam"] = {
251607,
},
["Velens Stab"] = {
251608,
},
["Wiesel beschwören"] = {
251610,
},
["Seelen entziehen"] = {
251615,
251663,
336347,
336348,
418617,
},
["Blutbindung"] = {
251616,
254017,
337957,
337960,
1267028,
1267032,
1267044,
1277365,
},
["Uroks Gebietsauslöser"] = {
251629,
},
["Ritus der Bindung"] = {
251630,
},
["Göttlicher Schmettersprung"] = {
251631,
},
["Sengende Macht"] = {
251636,
251914,
254457,
},
["Urok anstupsen"] = {
251639,
},
["Astralheiltrank"] = {
251645,
251646,
251651,
251658,
},
["Weidenmann verlassen"] = {
251647,
251648,
},
["Lotis Totem"] = {
251650,
251652,
251685,
272027,
},
["~Wicker Man Eject~"] = {
251653,
251655,
251669,
},
["Update Zone Auras and Phase Shift - 1 Second Delay"] = {
251654,
},
["Verderbende Rune"] = {
251656,
},
["Sur'jans Macht"] = {
251664,
},
["Check if part 1 quests have all been accepted"] = {
251670,
255816,
},
["Insigne der Großen Armee"] = {
251671,
251977,
},
["Zorn der Großen Armee"] = {
251673,
251926,
},
["Zorn der Ältesten"] = {
251683,
407245,
407249,
407251,
407258,
},
["Leerenschmiede aktiv"] = {
251686,
251688,
},
["Prüfen, ob alle Quests des 1. Teils abgeschlossen wurden"] = {
251687,
},
["Zorn der Matrone"] = {
251689,
251690,
},
["Azeritpulverfass"] = {
251693,
251694,
251695,
280820,
280821,
280833,
},
["Zornblitz"] = {
251703,
},
["Teufelsanfall"] = {
251706,
},
["Training Course - Ping Finale Handler - Bait Event"] = {
251710,
},
["Teerauswurf"] = {
251714,
251715,
251716,
},
["Pa'kubegleiter"] = {
251717,
},
["Schlickstoß"] = {
251718,
},
["Zauber zurücksetzen"] = {
251720,
},
["Wahl: Leerenelfen"] = {
251724,
},
["Wahl: Lichtgeschmiedete Draenei"] = {
251725,
},
["Uralter Zauberschutz"] = {
251727,
},
["Uralter Segen"] = {
251728,
251729,
},
["Teufelskugeln"] = {
251731,
251732,
251733,
251734,
},
["Winde der Qual"] = {
251739,
251740,
},
["Drückende Finsternis"] = {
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
1248709,
1270255,
},
["Massenteufelseruption"] = {
251745,
251747,
},
["Schwingenfürst Ata"] = {
251746,
252916,
257179,
289965,
289967,
},
["Item - Hunter T21 Survival 2P Bonus"] = {
251751,
},
["Item - Hunter T21 Survival 4P Bonus"] = {
251752,
},
["Item - Hunter T21 Marksmanship 4P Bonus"] = {
251753,
},
["Item - Hunter T21 Marksmanship 2P Bonus"] = {
251754,
},
["Item - Hunter T21 Beast Mastery 2P Bonus"] = {
251755,
},
["Item - Hunter T21 Beast Mastery 4P Bonus"] = {
251756,
},
["Item - Shaman T21 Elemental 2P Bonus"] = {
251757,
},
["Item - Shaman T21 Elemental 4P Bonus"] = {
251758,
},
["Schreckenssense"] = {
251759,
251763,
251766,
251768,
},
["Ausblutertod"] = {
251760,
251775,
251784,
},
["Item - Shaman T21 Enhancement 4P Bonus"] = {
251761,
},
["Item - Shaman T21 Enhancement 2P Bonus"] = {
251762,
},
["Item - Shaman T21 Restoration 2P Bonus"] = {
251764,
},
["Item - Shaman T21 Restoration 4P Bonus"] = {
251765,
},
["Item - Demon Hunter T21 Havoc 2P Bonus"] = {
251767,
},
["Item - Demon Hunter T21 Havoc 4P Bonus"] = {
251769,
},
["Item - Demon Hunter T21 Vengeance 2P Bonus"] = {
251770,
},
["Instabile Lava"] = {
251772,
251773,
251916,
252649,
},
["Item - Demon Hunter T21 Vengeance 4P Bonus"] = {
251774,
},
["Item - Rogue T21 Assassination 2P Bonus"] = {
251776,
},
["Item - Rogue T21 Assassination 4P Bonus"] = {
251777,
},
["Item - Rogue T21 Outlaw 2P Bonus"] = {
251778,
},
["Schneide der Auslöschung"] = {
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
["Blutige Lache"] = {
251781,
251782,
252019,
252024,
},
["Item - Rogue T21 Outlaw 4P Bonus"] = {
251783,
},
["Item - Rogue T21 Subtlety 2P Bonus"] = {
251785,
},
["Kriegspanzerung steuern"] = {
251786,
251807,
},
["Item - Rogue T21 Subtlety 4P Bonus"] = {
251788,
},
["Item - Druid  T21 Feral 2P Bonus"] = {
251789,
},
["Item - Druid  T21 Feral 4P Bonus"] = {
251790,
},
["Item - Druid  T21 Guardian 2P Bonus"] = {
251791,
},
["Item - Druid  T21 Guardian 4P Bonus"] = {
251792,
},
["Flugpunkt lehren: Xenedar"] = {
251793,
},
["Todesrage"] = {
251797,
},
["Zerfetzendes Wirbeln"] = {
251798,
251799,
},
["Item - Druid  T21 Balance 2P Bonus"] = {
251803,
},
["Klippensteigerreitbock"] = {
251804,
},
["Zerstören..."] = {
251805,
1301132,
},
["Item - Druid  T21 Balance 4P Bonus"] = {
251809,
},
["Kummer"] = {
251810,
},
["Bluttrolltarnung"] = {
251811,
},
["Weisheit der Großen Armee"] = {
251812,
251930,
},
["Item - Druid  T21 Restoration 2P Bonus"] = {
251813,
},
["Item - Druid  T21 Restoration 4P Bonus"] = {
251814,
},
["Dringlichkeit der Großen Armee"] = {
251817,
251929,
},
["~Breakable WALean 02 (Female Only, No Weapon Flip)"] = {
251818,
},
["~Breakable WALean 02 (Female Only)"] = {
251819,
},
["~Breakable WALean 01"] = {
251820,
},
["Item - Monk T21 Windwalker 2P Bonus"] = {
251821,
},
["Item - Monk T21 Windwalker 4P Bonus"] = {
251823,
},
["Item - Monk T21 Mistweaver 2P Bonus"] = {
251825,
},
["Item - Monk T21 Mistweaver 4P Bonus"] = {
251826,
},
["Lichtkanone"] = {
251827,
251828,
},
["Item - Monk T21 Brewmaster 2P Bonus"] = {
251829,
},
["Item - Monk T21 Brewmaster 4P Bonus"] = {
251830,
},
["Item - Priest T21 Holy 2P Bonus"] = {
251831,
},
["Transmutieren: Expulsom"] = {
251832,
},
["Fläschchen der Ströme"] = {
251836,
252348,
252349,
252350,
},
["Fläschchen der unendlichen Tiefe"] = {
251837,
252351,
252352,
252353,
},
["Fläschchen des weiten Horizonts"] = {
251838,
252354,
252355,
252356,
},
["Fläschchen des Tiefensogs"] = {
251839,
252357,
252358,
252359,
},
["Item - Priest T21 Holy 4P Bonus"] = {
251842,
},
["Item - Priest T21 Discipline 2P Bonus"] = {
251843,
},
["Item - Priest T21 Discipline 4P Bonus"] = {
251844,
},
["Item - Priest T21 Shadow 2P Bonus"] = {
251845,
},
["Item - Priest T21 Shadow 4P Bonus"] = {
251846,
},
["Item - Warlock T21 Affliction 2P Bonus"] = {
251847,
},
["Item - Warlock T21 Affliction 4P Bonus"] = {
251849,
},
["Item - Warlock T21 Demonology 2P Bonus"] = {
251851,
},
["Item - Warlock T21 Demonology 4P Bonus"] = {
251852,
},
["~Breakable WASit"] = {
251853,
},
["Item - Warlock T21 Destruction 2P Bonus"] = {
251854,
},
["Item - Warlock T21 Destruction 4P Bonus"] = {
251855,
},
["~Breakable WAGuardStand 01"] = {
251856,
},
["Item - Mage T21 Fire 2P Bonus"] = {
251857,
},
["Item - Mage T21 Fire 4P Bonus"] = {
251858,
},
["Item - Mage T21 Frost 2P Bonus"] = {
251859,
},
["Item - Mage T21 Frost 4P Bonus"] = {
251860,
},
["Item - Mage T21 Arcane 2P Bonus"] = {
251861,
},
["Item - Mage T21 Arcane 4P Bonus"] = {
251862,
},
["Item - Paladin T21 Holy 2P Bonus"] = {
251863,
},
["~Breakable WAGuardStand 01 (Casual Head)"] = {
251864,
},
["Item - Paladin T21 Holy 4P Bonus"] = {
251865,
},
["Item - Paladin T21 Retribution 2P Bonus"] = {
251867,
},
["Item - Paladin T21 Retribution 4P Bonus"] = {
251868,
},
["Item - Paladin T21 Protection 2P Bonus"] = {
251869,
},
["Item - Paladin T21 Protection 4P Bonus"] = {
251870,
},
["Item - Death Knight T21 Unholy 2P Bonus"] = {
251871,
},
["Item - Death Knight T21 Unholy 4P Bonus"] = {
251872,
},
["Item - Death Knight T21 Frost 2P Bonus"] = {
251873,
},
["Hinaufteleportieren"] = {
251874,
366840,
367288,
},
["Item - Death Knight T21 Frost 4P Bonus"] = {
251875,
},
["Item - Death Knight T21 Blood 2P Bonus"] = {
251876,
},
["Item - Death Knight T21 Blood 4P Bonus"] = {
251877,
},
["Item - Warrior T21 Arms 2P Bonus"] = {
251878,
},
["Item - Warrior T21 Arms 4P Bonus"] = {
251879,
},
["Item - Warrior T21 Fury 2P Bonus"] = {
251880,
},
["Item - Warrior T21 Fury 4P Bonus"] = {
251881,
},
["Item - Warrior T21 Protection 2P Bonus"] = {
251882,
251883,
},
["Feuerverzaubert"] = {
251888,
251917,
},
["Feurige Freisetzung"] = {
251890,
251891,
252575,
},
["Teufelschitin"] = {
251892,
251893,
},
["Brennende Schritte"] = {
251896,
251900,
251918,
474231,
474234,
474235,
},
["Totem des Scharfsehers"] = {
251899,
},
["Geschmolzene Lava"] = {
251901,
252735,
},
["Rückkehr zur Terrasse"] = {
251903,
},
["Distelrankensetzling"] = {
251905,
},
["~Nachtgeborenen-Freischaltungsszenario starten~"] = {
251908,
},
["Nahende Apokalypse"] = {
251910,
253054,
},
["Sengende Rune"] = {
251915,
},
["Sengende Runen"] = {
251919,
},
["Feurige Mörser"] = {
251924,
251931,
251933,
},
["Instabile Portale"] = {
251925,
},
["Winde von Kareth"] = {
251927,
251928,
251938,
251939,
},
["Weltquests des Versteinerten Walds"] = {
251934,
},
["Nova der Eiseskälte"] = {
251940,
},
["Gefrorene Rüstung"] = {
251941,
},
["Bollwerk der Flamme"] = {
251946,
255587,
},
["Hammergeschmiedet"] = {
251949,
251952,
},
["Stimme von Pa'ku"] = {
251954,
251956,
251978,
},
["Auge der Hunde"] = {
251963,
255768,
255769,
},
["Selbstschaden (90%)"] = {
251965,
},
["Schreckensseuche"] = {
251966,
252063,
273402,
273403,
273404,
1240996,
1242564,
},
["Auge von Shatug"] = {
251967,
256718,
},
["Auge von F'harg"] = {
251968,
256719,
},
["Soldat retten"] = {
251973,
},
["Flammenumringt"] = {
251974,
},
["Soldat schleppen"] = {
251976,
},
["Triefendes Gift"] = {
251980,
1300603,
1300605,
},
["Azeritkanonenkugel tragen"] = {
251982,
},
["Ashvane Cannon Visual"] = {
251983,
},
["Beute angreifen"] = {
251988,
},
["Teufelssplitterexplosion"] = {
251995,
},
["Werkstatt"] = {
251998,
274619,
282599,
285162,
},
["Teufelsgeschoss"] = {
251999,
252000,
},
["Eonar Cosmetic Wisp"] = {
252003,
},
["Infiziertes Wildtier"] = {
252004,
},
["Skelettinfektion"] = {
252006,
},
["Teufelsausströmungen"] = {
252010,
252011,
},
["Zusammengetrieben"] = {
252012,
},
["~Boss erschaffen"] = {
252015,
},
["~Ritualstein - Gebietsauslöser"] = {
252016,
},
["Ermächtigendes Ritual"] = {
252020,
252028,
252047,
},
["Eonar Cosmetic Fireflies"] = {
252021,
},
["Zem'lans Avatar"] = {
252022,
},
["Zwillingsteufelsstrahlen"] = {
252023,
},
["Hunde wechseln"] = {
252025,
252074,
252075,
255770,
255771,
},
["Prüfen, ob alle Quests des 2. Teils abgeschlossen wurden"] = {
252026,
},
["Sporenhalm verzehren"] = {
252029,
},
["Succor"] = {
252031,
},
["Streuschlag"] = {
252035,
252123,
260495,
},
["Majestätisches Gebrüll"] = {
252037,
},
["Träne des Souveräns"] = {
252038,
},
["Eonar Cosmetic Bird"] = {
252039,
},
["Prüfen, ob alle Quests des 3. Teils abgeschlossen wurden"] = {
252043,
},
["Kräftigender Pilz"] = {
252048,
252050,
252052,
},
["Lähmende Explosion"] = {
252057,
},
["Gebrochenes Seelenfragment"] = {
252060,
},
["Gebrochene Essenz"] = {
252061,
252062,
},
["Läuterndes Feuer"] = {
252066,
1312161,
1312290,
},
["7.3 Rifts - Blood - Blood Vial Stalker"] = {
252068,
},
["Cosmetic - Interactable"] = {
252082,
},
["Heilige Ranken"] = {
252083,
252084,
252085,
252086,
252093,
},
["Lichtgeschwindigkeit"] = {
252088,
},
["Quintett herstellen"] = {
252089,
},
["Rascheln"] = {
252092,
},
["Entblößte Flanke"] = {
252094,
459861,
459864,
},
["Zum Gnadenstoß ansetzen"] = {
252095,
},
["Wärmende Feuerstelle"] = {
252096,
},
["Void Stream Effect"] = {
252102,
252104,
},
["Chaoszerschmettern"] = {
252106,
},
["Luftabwehrfeuer"] = {
252107,
},
["Schattenfragment"] = {
252108,
},
["Blutopfer an Zem'lan"] = {
252110,
},
["Sporengefüllt"] = {
252113,
},
["Zielgerichteter Fokus"] = {
252118,
},
["Sporenlache"] = {
252119,
252120,
252289,
},
["Wahnsinnerweckende Sporen"] = {
252121,
252122,
252338,
},
["KI-Zauber - Blutopfer für Zem'lan"] = {
252124,
},
["Red Rune State"] = {
252125,
},
["Check if part 2 quests have been accepted"] = {
252127,
},
["Hinunterstoßen"] = {
252128,
},
["Blue Rune State"] = {
252133,
},
["Sporenbeladen"] = {
252135,
},
["Edge of Obliteration Warning Vis"] = {
252136,
},
["Teufelserzürnt"] = {
252137,
},
["Kraft der Erde"] = {
252141,
},
["Erdschocküberladung"] = {
252143,
381725,
},
["Managebundenen Familiar beschwören"] = {
252145,
},
["Familiar überladen"] = {
252146,
252147,
},
["Entblößte Elemente"] = {
252151,
260694,
269808,
},
["Ritualtrance"] = {
252155,
252156,
},
["Fledermaus beschwören"] = {
252163,
},
["Zorn des Verräters"] = {
252165,
},
["Kill Credit: Northeastern Foothold"] = {
252167,
},
["Kill Credit: Southern Foothold"] = {
252168,
},
["Sporen verzehren"] = {
252173,
},
["Energiegeladene Ranke"] = {
252176,
252183,
},
["Sporenhalm verderben"] = {
252177,
},
["Arkanetischer Zauberschutz"] = {
252178,
},
["Gespenstischer Schlag"] = {
252181,
},
["Kristallines Verteidigungsraster"] = {
252184,
252186,
252187,
252188,
},
["Arkanetischer Blitz"] = {
252189,
},
["Taxi Node: Conservatory of the Arcane"] = {
252192,
},
["Lichtgeschmiedetes Signal: Arkankonservatorium"] = {
252193,
},
["Lichtgeschmiedetes Signal: Einkehr des Propheten"] = {
252194,
},
["Taxi Node: Prophet's Reflection"] = {
252195,
},
["Lichtgeschmiedetes Signal: Schattenwachenvorstoß"] = {
252196,
},
["Taxi Node: Shadowguard Incursion"] = {
252197,
},
["Großer Magierzauberschutz"] = {
252198,
},
["Lichtgeschmiedetes Signal: Triumviratsbruch"] = {
252199,
},
["Taxi Node: Triumvirate's End"] = {
252200,
},
["Lichtgeschmiedetes Signal: Das Krokullager"] = {
252201,
},
["Lichtgeschmiedetes Signal: Schicksalspass"] = {
252203,
},
["Mystisches Trommelfeuer"] = {
252204,
252205,
},
["Stahlwaffen"] = {
252214,
},
["Tigerspurt"] = {
252216,
},
["Taxi Node: City Center"] = {
252219,
254089,
},
["Lichtgeschmiedetes Signal: Stadtzentrum"] = {
252220,
},
["Azeritkanonenkugel"] = {
252230,
252231,
},
["Ignore Snare Effects"] = {
252235,
},
["~Azeritkanonenkugel aufzehren"] = {
252238,
},
["Uroks Stampfen"] = {
252239,
},
["Feuer ziehen"] = {
252241,
},
["Matrix auswählen"] = {
252243,
},
["Flammendekoriert"] = {
252244,
},
["Offensivmatrix"] = {
252245,
252247,
},
["~Neutrale Reaktion erzwingen"] = {
252246,
},
["Teach Taxi Node: Hope's Landing"] = {
252251,
},
["Teach Taxi Node: Northeastern Camp"] = {
252252,
},
["Teach Taxi Node: Southern Camp"] = {
252253,
},
["Carry Bomb"] = {
252260,
},
["Bebender Stachel"] = {
252261,
375033,
378040,
381610,
},
["Bebender Boden"] = {
252262,
257624,
257625,
375021,
376267,
376268,
378028,
378037,
},
["Frostboden"] = {
252265,
252266,
282410,
282414,
341919,
341920,
341922,
341923,
},
["Seltsamer Geruch"] = {
252275,
},
["Virulente Gifte"] = {
252277,
381543,
},
["Schnelligkeit des Wesirs"] = {
252278,
},
["Große Nova"] = {
252279,
},
["Unbeständige Seele"] = {
252280,
},
["Entfesselte Familiare"] = {
252281,
252282,
},
["Geschärfte Säbel"] = {
252285,
},
["Enthüllendes Heulen"] = {
252286,
},
["Reverse Cast Ride Ashvane Cannon"] = {
252287,
},
["Aschenwindkanone reiten"] = {
252288,
},
["Anhalten"] = {
252290,
},
["Reforging Armory Key Trigger"] = {
252293,
},
["Gespräch: Wagen fährt ab"] = {
252294,
},
["Bluttrolltarnung erschaffen"] = {
252296,
},
["Vorräte von Aschenwind & Co. zerstört"] = {
252298,
},
["Gespräch: Jorak konfrontiert"] = {
252299,
},
["~Niederstoßen, Gebietsauslöser"] = {
252305,
},
["Gespräch: Jorak entdeckt"] = {
252306,
},
["TEST  - Dripping Wet"] = {
252307,
},
["Test - Decal Wet"] = {
252308,
},
["Gespenstisches Schmettern"] = {
252311,
252312,
252313,
334923,
},
["Energiebresche"] = {
252315,
252316,
252317,
},
["Teach Taxi Node: Stygian Wake"] = {
252319,
},
["Credit Pulse- Stuck in P Phase"] = {
252325,
},
["Doug Test - Dancing Blade"] = {
252326,
},
["Bloody Channel Cosmetic"] = {
252327,
},
["Kreuzschlag"] = {
252329,
329764,
329765,
},
["Teuflische Klinge"] = {
252330,
},
["Trank der Erfrischung"] = {
252337,
252339,
252340,
252753,
},
["Trank des drohenden Todes"] = {
252344,
252345,
252346,
269853,
271292,
},
["Leerenheulen"] = {
252347,
252775,
1217171,
1244917,
1245058,
1245059,
1245070,
1245301,
1245302,
1285374,
1285375,
},
["Endlose Tinktur des erneuerten Kampfgeists"] = {
252361,
252362,
252363,
265476,
265477,
},
["Immunisierung"] = {
252364,
433290,
},
["Alchemistenstein der Sirene"] = {
252368,
252369,
252370,
},
["Endlose Tinktur der bruchstückhaften Macht"] = {
252376,
252377,
252378,
},
["Wallender Alchemistenstein"] = {
252379,
252380,
252381,
},
["Demitris Destillat der Täuschung"] = {
252391,
252392,
252393,
},
["Zum Straßenjungen teleportieren"] = {
252404,
},
["Flussknospe"] = {
252405,
252406,
252407,
},
["Sternmoos"] = {
252408,
252409,
252410,
},
["Akundas Biss"] = {
252411,
252412,
252413,
},
["Dunkler Handflächenstoß"] = {
252414,
},
["Winterkuss"] = {
252415,
252416,
252417,
},
["Sirenenpollen"] = {
252418,
252419,
252420,
},
["Meeresstängel"] = {
252421,
252422,
252423,
},
["Ankerkraut"] = {
252424,
252425,
252426,
},
["Kräuterkundetechnik: Flussknospe (Rang 1)"] = {
252427,
},
["Kräuterkundetechnik: Flussknospe (Rang 2)"] = {
252428,
},
["Kräuterkundetechnik: Flussknospe (Rang 3)"] = {
252429,
},
["Kräuterkundetechnik: Sternmoos (Rang 1)"] = {
252430,
},
["Kräuterkundetechnik: Sternmoos (Rang 2)"] = {
252431,
},
["Kräuterkundetechnik: Sternmoos (Rang 3)"] = {
252432,
},
["Kräuterkundetechnik: Akundas Biss (Rang 1)"] = {
252433,
},
["Kräuterkundetechnik: Akundas Biss (Rang 2)"] = {
252434,
},
["Kräuterkundetechnik: Akundas Biss (Rang 3)"] = {
252435,
},
["Kräuterkundetechnik: Winterkuss (Rang 1)"] = {
252436,
},
["Kräuterkundetechnik: Winterkuss (Rang 2)"] = {
252437,
},
["Kräuterkundetechnik: Winterkuss (Rang 3)"] = {
252439,
},
["Kräuterkundetechnik: Sirenenpollen (Rang 1)"] = {
252440,
},
["Kräuterkundetechnik: Sirenenpollen (Rang 2)"] = {
252441,
},
["Kräuterkundetechnik: Sirenenpollen (Rang 3)"] = {
252442,
},
["Kräuterkundetechnik: Meeresstängel (Rang 1)"] = {
252443,
},
["Kräuterkundetechnik: Meeresstängel (Rang 2)"] = {
252444,
},
["Kräuterkundetechnik: Meeresstängel (Rang 3)"] = {
252445,
},
["Kräuterkundetechnik: Ankerkraut (Rang 1)"] = {
252446,
},
["Kräuterkundetechnik: Ankerkraut (Rang 2)"] = {
252447,
},
["Kräuterkundetechnik: Ankerkraut (Rang 3)"] = {
252448,
},
["Cosmetic - Chef's Hat visual for Troggs"] = {
252449,
},
["Schmetternder Ausbruch"] = {
252450,
252451,
252453,
},
["Zelotenschlag"] = {
252454,
},
["Teufelsfaust"] = {
252460,
},
["Schlag des Teufelsjägers"] = {
252461,
},
["Teufelszerschlagung"] = {
252463,
},
["Cosmetic Fade In"] = {
252464,
},
["Spalten des Henkers"] = {
252465,
},
["Strahlender Ausbruch"] = {
252468,
252469,
1223414,
1225621,
},
["Bunker Call Down"] = {
252471,
},
["Umbralknirschen"] = {
252474,
},
["Schreckensblitz"] = {
252476,
266460,
288966,
288970,
289972,
289973,
338923,
461843,
461844,
1307184,
},
["Bewegung"] = {
252477,
275871,
319693,
330076,
330078,
334371,
1256196,
},
["AI Cast - Moving"] = {
252478,
330066,
},
["Tethered Goods Visual (Barrel)"] = {
252480,
},
["Seilstrahl von Kul Tiras"] = {
252481,
252554,
},
["Angeleinte Waren"] = {
252484,
},
["Permanentes Totstellen (Blutlache und Fliegen, keine Animation)"] = {
252486,
},
["Zeitparadoxon"] = {
252487,
},
["Synchronizität"] = {
252490,
},
["Angriff starten"] = {
252493,
},
["Zur Hoffnungslandung zurückkehren"] = {
252494,
},
["Cancel Piloting Aura"] = {
252495,
},
["Enter Antorus Credit"] = {
252497,
},
["Säurekugel"] = {
252498,
326020,
326021,
326022,
},
["Säureinfusion"] = {
252501,
},
["Die Paraxis"] = {
252508,
},
["Blick des Titanen"] = {
252514,
252515,
},
["Die Scheiben von Norgannon"] = {
252516,
},
["Das Fledermausritual"] = {
252517,
252780,
},
["Schwelenden Riss aktivieren"] = {
252518,
},
["Leerenschuss"] = {
252519,
470747,
470750,
1220965,
1220966,
1233772,
1260724,
},
["Dunkle Klaue"] = {
252521,
278919,
397931,
},
["Exothermen Riss aktivieren"] = {
252522,
},
["Life Cosmetic Spell"] = {
252523,
},
["Make Interactible Area"] = {
252525,
},
["Verborgene Quest"] = {
252527,
},
["Leerenjammer"] = {
252529,
},
["Umbralgriff"] = {
252534,
1235397,
},
["Abandon - Sneaking into Shaldra'mah"] = {
252535,
252853,
252855,
},
["Tethered Goods Visual (Pool Pony)"] = {
252537,
},
["Umbralvortex"] = {
252539,
252556,
1259772,
1259777,
1259779,
1264309,
},
["Feldflasche füllen"] = {
252541,
276940,
},
["Laubbläser"] = {
252542,
},
["Licht von Absolarn"] = {
252543,
252545,
252546,
252547,
},
["Tethered Goods Visual (Crate)"] = {
252548,
},
["Flammen von Ruvaraad"] = {
252549,
252550,
252551,
252552,
256415,
},
["Tethered Goods Visual (Bobber)"] = {
252553,
},
["~Angeleinte Waren abgeschlossen"] = {
252558,
},
["Kräuter halten"] = {
252561,
},
["Innereien halten"] = {
252562,
},
["Weidenruten halten"] = {
252564,
},
["~Angeleinte Waren gezogen - Fass"] = {
252565,
},
["Knochen halten"] = {
252566,
316095,
},
["Thun'kas Bindung"] = {
252567,
},
["Schriftrollen halten"] = {
252568,
472786,
},
["Übergang vorüber"] = {
252570,
},
["Obst halten"] = {
252572,
},
["Weltquests von Krokuun"] = {
252573,
},
["Weltquests der Nath'raxasfestung"] = {
252574,
},
["Weltquests der Antorischen Ödnis"] = {
252576,
},
["Zerstörerischer Windstoß"] = {
252577,
391115,
},
["Luftschwall"] = {
252580,
},
["Sprengenden Elementar beschwören"] = {
252581,
},
["Faszinieren"] = {
252582,
},
["Greifen rufen"] = {
252583,
},
["Force Cast: Summon Tethered Barrel"] = {
252587,
},
["~Gespräch mit Hexfürst Raal"] = {
252588,
},
["Beschwören: Zappelnder Fisch"] = {
252592,
},
["Flopping Fish Visual"] = {
252594,
},
["Zardrax' Segen"] = {
252597,
252601,
},
["Emil Norwinsen beschwören"] = {
252598,
},
["Emil ist in der Nähe"] = {
252599,
},
["Blutige Geburt"] = {
252603,
266269,
},
["Zardrax' Verehrung"] = {
252605,
},
["Zur Sentinax fliegen"] = {
252613,
},
["Kosmisches Signal"] = {
252616,
},
["Blutermächtigung"] = {
252618,
253682,
261517,
271577,
271578,
},
["Unruhige Energie"] = {
252625,
1214947,
1215040,
},
["Totem niederschlagen"] = {
252627,
},
["Teleport: Sitz des Triumvirats"] = {
252631,
},
["Weltquests von Eredath"] = {
252632,
},
["Opfergaben entfernen"] = {
252633,
},
["Prügeln"] = {
252635,
},
["Kriegsrudel"] = {
252636,
252638,
275792,
},
["~Angeleinte Waren gezogen - Poolpony"] = {
252639,
},
["~Ponyhüpfer"] = {
252642,
},
["Force Cast: Pony Bounce"] = {
252643,
},
["Zardrax ermächtigen"] = {
252644,
},
["~Angeleinte Waren gezogen - Kiste"] = {
252645,
},
["Force Cast: Summon Crate Contents"] = {
252646,
},
["Terrie - Decal Test - For Engineering"] = {
252647,
},
["~Beschwören: Kisteninhalt"] = {
252650,
},
["~Angeleinte Waren gezogen - Schwimmer"] = {
252652,
},
["~Beschwören: Krabbe"] = {
252653,
},
["Götterstrahl beschwören"] = {
252655,
},
["Anbeter ermächtigen"] = {
252658,
},
["Unheimlicher Anfall"] = {
252659,
},
["Giftbenetzte Klinge"] = {
252661,
252666,
265119,
1239237,
1289263,
},
["Zorn von Argus"] = {
252663,
},
["Credit - Offering Given"] = {
252667,
},
["Wut des Eredar"] = {
252668,
252669,
},
["Offering - Entrails"] = {
252671,
},
["Brennende Iris"] = {
252672,
},
["Offering - Wicker"] = {
252675,
},
["Terrie - Decal Test - For Engineering (Blendadd)"] = {
252676,
},
["Offering - Bones"] = {
252677,
},
["Offering - Fruit"] = {
252678,
},
["Offering - Herbs"] = {
252679,
},
["Offering - Grain"] = {
252682,
},
["Offering - Scrolls"] = {
252686,
},
["Giftzahnschlitzer"] = {
252687,
},
["Saurolisken reiten"] = {
252688,
},
["Entflammbares Pech"] = {
252690,
252691,
},
["Lauerstoß"] = {
252692,
265678,
},
["Trommeln"] = {
252693,
287992,
1301398,
1301402,
1315981,
},
["Blutsammlung"] = {
252696,
254762,
261751,
},
["Giftiges Sumpfgas"] = {
252697,
281034,
},
["Risskollabierung"] = {
252699,
},
["Totemblutschwall"] = {
252700,
},
["Kolossaler Haken"] = {
252701,
},
["Zerkleinern"] = {
252705,
},
["Hexe ermächtigen"] = {
252706,
},
["Kosmischer Strahl"] = {
252707,
252729,
},
["Leerenschwall"] = {
252708,
260269,
260270,
260272,
260273,
303563,
},
["Dunkles Zerhäckseln"] = {
252709,
},
["Leerenleitung"] = {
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
},
["Skeletthaufen verbrennen"] = {
252718,
},
["Lebenszeichen spüren"] = {
252719,
},
["Dunkles Schmettern"] = {
252721,
441792,
},
["Schattenentladung"] = {
252722,
326837,
},
["6FX-Lagerfeuer"] = {
252723,
},
["Schubkarre voll Mojo"] = {
252724,
},
["Lichtaegis"] = {
252725,
},
["Lodernde Aegis"] = {
252727,
374812,
374839,
374842,
374846,
375046,
377165,
377170,
377172,
377174,
377175,
377176,
377185,
377186,
392626,
392666,
},
["Schattengesten"] = {
252732,
257945,
},
["~Schlaf der Ehrenwache"] = {
252737,
},
["Umbralschlitzen"] = {
252738,
},
["Gezackte Dunkelheit"] = {
252748,
455104,
},
["Beharrlichkeit"] = {
252749,
300573,
300575,
300576,
300577,
308443,
312927,
312928,
362479,
},
["Eliteraubtier"] = {
252752,
255984,
1223813,
1277025,
},
["Sumbers Totem"] = {
252754,
},
["Weltquests von Kil'jaedens Terrasse"] = {
252755,
},
["Talon Firing at Battle Suit Cosmetic"] = {
252756,
252759,
},
["Wahl des Loas"] = {
252757,
},
["Weltquests im Westen von Eredath"] = {
252761,
},
["Gonk wählen"] = {
252763,
279561,
},
["Pa'ku wählen"] = {
252764,
279560,
},
["Sonnenwende"] = {
252767,
343647,
343648,
},
["Dunkles Knabbern"] = {
252772,
},
["Dunkler Angriff"] = {
252773,
252774,
},
["Feuerbändigerin"] = {
252778,
},
["Dunkler Kollaps"] = {
252779,
306876,
361463,
},
["Instabile Verhexung"] = {
252781,
252845,
279118,
},
["Zardrax zurückweisen"] = {
252782,
},
["Knirschen"] = {
252783,
320655,
330636,
389572,
393609,
460977,
471185,
1295398,
},
["Ping: Elementar zum Wassertotem"] = {
252786,
},
["Battle Suit Cosmetic Bombardment"] = {
252787,
252789,
252791,
252792,
},
["Jo'chunga spricht"] = {
252788,
},
["Schocklicht"] = {
252799,
252801,
},
["Jo'chunga erledigt"] = {
252800,
},
["Jo'chunga folgen"] = {
252802,
},
["Voodoo schwächen"] = {
252804,
252829,
},
["Eifer des Lichts"] = {
252827,
252828,
},
["Elementar wiederherstellen"] = {
252831,
},
["Event - Wickerite Chant"] = {
252836,
},
["Zardrax' Spiegelbild"] = {
252840,
},
["Zardrax' Projektionen"] = {
252842,
},
["Spiegelbilder beschwören"] = {
252843,
252851,
252852,
315111,
},
["Lichtschein"] = {
252844,
252850,
252854,
455100,
},
["Schneller Sprint"] = {
252847,
},
["Strahlender Fokus"] = {
252848,
454558,
454559,
454560,
454782,
463108,
},
["Zeichen des Konsuls"] = {
252858,
},
["Zeichen des Gelehrten"] = {
252863,
},
["Erneuernde Wasser"] = {
252868,
},
["Zeichen des Erweckers"] = {
252869,
},
["Larve aufsammeln"] = {
252871,
449228,
},
["Zufallsauswahl für Stärkungseffekte"] = {
252876,
},
["Von Bienen bedeckt!"] = {
252877,
},
["Battle Suit Firing at Talon Cosmetic"] = {
252878,
252880,
},
["Credit - Edwin Saved"] = {
252881,
},
["Faust des Verteidigers"] = {
252885,
},
["Chaotische Finsternis"] = {
252888,
252896,
252897,
},
["Aura der blauen Statue"] = {
252902,
},
["Aura der roten Statue"] = {
252903,
},
["Aura der gelben Statue"] = {
252904,
},
["Spiegelbild beschwören"] = {
252908,
315121,
315122,
315123,
315124,
315125,
},
["Auren abwerfen"] = {
252910,
},
["Geisterhafte Projektion"] = {
252911,
1250975,
1285430,
},
["Spiegelbild zerstört"] = {
252913,
},
["Experimentelles Tröpfchen"] = {
252914,
},
["Finstere Sorgen"] = {
252922,
},
["Giftstoß"] = {
252923,
},
["Herunterrufen"] = {
252924,
},
["Übelriechende Mixtur"] = {
252925,
},
["Flammen von Antorus"] = {
252926,
},
["Alchemistische Infusion"] = {
252927,
},
["Thal'kiel's Conversation"] = {
252928,
},
["Hingabe des Zirkels"] = {
252929,
},
["~Schlange, kosmetisch"] = {
252930,
},
["Argus - Thal'kiel - 01"] = {
252935,
252937,
},
["Gequälte Agonie"] = {
252938,
256807,
},
["Thun'kas Falle"] = {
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
["Aus der Leere verbannen"] = {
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
["Kriegsraptor"] = {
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
254913,
254914,
254915,
254916,
254917,
254918,
254921,
254922,
254923,
254925,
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
["Amethystfarbener Ruinprescher"] = {
253004,
},
["Beryllfarbener Ruinprescher"] = {
253005,
},
["Rotgelber Ruinprescher"] = {
253006,
},
["Himmelblauer Ruinprescher"] = {
253007,
},
["Umbrabrauner Ruinprescher"] = {
253008,
},
["KI-Zauber - Thun'ka den Verdorrer beschwören"] = {
253009,
},
["Schrein entweihen"] = {
253010,
253029,
},
["Allerias Reaktion aktivieren"] = {
253013,
},
["Wut des Gul'dan"] = {
253014,
257926,
},
["Präsenz des Kommandanten"] = {
253015,
253023,
315168,
315309,
},
["Bevorstehende Unausweichlichkeit"] = {
253026,
},
["Blutsuchendes Schlitzen"] = {
253028,
},
["Harpunenstoß"] = {
253030,
},
["Gruppe des Beschwörers beitreten"] = {
253031,
},
["Relikt erschaffen"] = {
253033,
254785,
254786,
254787,
254788,
254789,
254790,
254791,
254792,
254793,
254794,
},
["Pterrordax rufen"] = {
253041,
281048,
},
["Übungsansturm"] = {
253044,
},
["Thun'ka preisen"] = {
253045,
},
["Gehäutet"] = {
253046,
},
["~Freeing RP~"] = {
253047,
},
["~Kolossauslöser"] = {
253053,
253067,
253091,
},
["Wahnsinniger Chaosläufer"] = {
253058,
},
["Battle Suit Firing at Fel Reaver Cosmetic"] = {
253060,
253062,
253066,
},
["Sternensalve"] = {
253061,
1265826,
},
["KI-Zauber - Zwiesprache halten"] = {
253063,
253766,
},
["Geierbogen"] = {
253064,
},
["Desasterprophezeiung"] = {
253068,
},
["Im Schoß des Lichts"] = {
253070,
253073,
},
["Grausames Spalten"] = {
253079,
},
["Rosa reiten"] = {
253086,
290230,
},
["Antorischer Schattenhund"] = {
253087,
},
["Antorischer Aschenhund"] = {
253088,
},
["Dämonischer Aufprall"] = {
253089,
},
["Neu entfacht"] = {
253101,
},
["Rückkehr nach Dazar'alor"] = {
253104,
},
["Farbenprächtiger Manarochen"] = {
253106,
},
["Glimmernder Manarochen"] = {
253107,
},
["Teufelsschimmermanarochen"] = {
253108,
},
["Schillernder Manarochen"] = {
253109,
},
["Monelitgehärtete Hufplatten"] = {
253110,
267557,
267558,
286015,
286016,
},
["Monelitgehärtete Steigbügel"] = {
253112,
267559,
267560,
286017,
286018,
},
["Monelitgehärteter Schild"] = {
253113,
},
["Sturmstahlschild"] = {
253116,
253117,
253118,
},
["Verstärkte Gürtung"] = {
253119,
332618,
},
["Magnetischer Diskombobulator"] = {
253122,
},
["Monelitgehärteter Entersäbel"] = {
253125,
},
["9.0 Blacksmithing - Modified Crafting Reagent 02"] = {
253129,
},
["Monelitgehärteter Deckstampfer"] = {
253132,
},
["Monelitgehärtetes Claymore"] = {
253135,
},
["Monelitgehärtetes Messer"] = {
253138,
},
["Monelitgehärtete Stangenwaffe"] = {
253141,
},
["Zauberklinge des ehrenhaften Kämpfers"] = {
253144,
253149,
256786,
},
["Khaz'gorischer Schmiedehammer"] = {
253145,
},
["Präzisionsgesinnungswandler"] = {
253150,
253151,
253152,
},
["Sturmstahldolch"] = {
253156,
253157,
253158,
},
["Sturmstahlspeer"] = {
253159,
253160,
253161,
},
["Monelitgehärtete Brustplatte"] = {
253162,
},
["Monelitgehärtete Stiefel"] = {
253165,
},
["Monelitgehärtete Stulpen"] = {
253168,
},
["Monelitgehärteter Helm"] = {
253171,
},
["Monelitgehärtete Schienbeinschützer"] = {
253174,
},
["Monelitgehärtete Schulterstücke"] = {
253177,
},
["Monelitgehärteter Taillenschutz"] = {
253180,
},
["Monelitgehärtete Armschützer"] = {
253183,
},
["Sturmstahlbeinschützer"] = {
253186,
},
["Machtgetränkte Sturmstahlbeinschützer"] = {
253187,
},
["Verzierte Sturmstahlbeinschützer"] = {
253188,
},
["Pakt der Shivarra"] = {
253189,
253203,
},
["Sturmstahlgürtung"] = {
253190,
},
["Machtgetränkte Sturmstahlgürtung"] = {
253191,
},
["Verzierte Sturmstahlgürtung"] = {
253192,
},
["Tore schließen"] = {
253198,
253199,
},
["Gnomische Telebombe"] = {
253200,
},
["~Khaz'gorischer Hammer - Reparieren"] = {
253201,
},
["Himmelsklaue verärgern"] = {
253204,
},
["Khaz'gorian Hammer - Aura (DNT)"] = {
253205,
296048,
},
["Priesterin anpingen"] = {
253208,
253209,
253212,
},
["Flamme verschlingen"] = {
253211,
444088,
444089,
445495,
},
["Kampfanzuglandung"] = {
253214,
253832,
},
["Pyroblitz"] = {
253217,
},
["Bildnis verstärken"] = {
253223,
},
["Im Gebäude"] = {
253226,
},
["Anziehen"] = {
253231,
258649,
},
["Alleria Void Elf Cast Transform"] = {
253233,
253234,
},
["Majo beschwören"] = {
253237,
},
["Gnadenloser Ansturm"] = {
253239,
253279,
344956,
344957,
409983,
},
["Check if part 2 quests have all been completed"] = {
253241,
},
["Prototyp eines Personaldezimierers"] = {
253242,
253243,
255629,
},
["Joma beschwören"] = {
253247,
},
["Legionsbombardierung"] = {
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
["Einholen"] = {
253249,
253270,
454445,
1216089,
1287241,
},
["Apply Matrix Core Cover Spell"] = {
253250,
},
["Remove Matrix Core Cover Spell"] = {
253252,
},
["Arktische Welle"] = {
253257,
420171,
},
["Zurückstrahlende Vitalität"] = {
253258,
},
["Reif der Legion"] = {
253259,
253260,
},
["Eifer der Legion"] = {
253261,
},
["Verstand erweitern"] = {
253262,
},
["Rupturing Singularity Stalker Visual"] = {
253267,
},
["Energieschleife"] = {
253268,
253269,
},
["Furcht vor Poz'ga"] = {
253271,
253272,
},
["Schlüsselstein von Tarratus"] = {
253282,
255924,
256046,
256092,
},
["Fisch geben"] = {
253283,
454448,
},
["Erfrischende Agonie"] = {
253284,
255980,
255981,
},
["Zeitverständnis des Hochvaters"] = {
253285,
253287,
253288,
255932,
},
["Akzeptieren"] = {
253289,
},
["~Majo reitet Pferd"] = {
253294,
},
["Fahrzeug besteigen - Fahrt 002"] = {
253298,
},
["Schnelldenker"] = {
253299,
},
["Teleport Visuals"] = {
253303,
},
["Verderbnis von Shatug"] = {
253304,
253307,
},
["Flammen von F'harg"] = {
253305,
253308,
},
["Feuerminen"] = {
253310,
253320,
253321,
253322,
256025,
},
["~Harpunenstoß visuell"] = {
253319,
},
["Echo von Gorshalach"] = {
253326,
253327,
255672,
256647,
},
["Gorshalachs Vermächtnis"] = {
253329,
255673,
255987,
},
["Schild des Verteidigers"] = {
253331,
},
["Monelitvorkommen"] = {
253333,
253334,
253335,
},
["Sturmsilbervorkommen"] = {
253336,
253337,
253338,
},
["Platinvorkommen"] = {
253339,
253340,
253341,
},
["Monelitflöz"] = {
253342,
253343,
253344,
},
["Sturmsilberflöz"] = {
253345,
253346,
253347,
},
["Abbauverfahren: Monelitvorkommen (Rang 1)"] = {
253349,
},
["Abbauverfahren: Monelitvorkommen (Rang 2)"] = {
253350,
},
["Abbauverfahren: Monelitvorkommen (Rang 3)"] = {
253351,
},
["Abbauverfahren: Sturmsilbervorkommen (Rang 1)"] = {
253352,
},
["Abbauverfahren: Sturmsilbervorkommen (Rang 2)"] = {
253353,
},
["Abbauverfahren: Sturmsilbervorkommen (Rang 3)"] = {
253354,
},
["Abbauverfahren: Platinvorkommen (Rang 1)"] = {
253355,
},
["Abbauverfahren: Platinvorkommen (Rang 2)"] = {
253356,
},
["Abbauverfahren: Platinvorkommen (Rang 3)"] = {
253357,
},
["Abbauverfahren: Monelitflöz (Rang 1)"] = {
253358,
},
["Abbauverfahren: Monelitflöz (Rang 2)"] = {
253359,
},
["Abbauverfahren: Monelitflöz (Rang 3)"] = {
253360,
},
["Abbauverfahren: Sturmsilberflöz (Rang 1)"] = {
253361,
},
["Abbauverfahren: Sturmsilberflöz (Rang 2)"] = {
253362,
},
["Abbauverfahren: Sturmsilberflöz (Rang 3)"] = {
253363,
},
["Ausrüstung von Krokuun"] = {
253365,
},
["Mantel der Vernichtung"] = {
253367,
390270,
390271,
},
["Missionen von Krokuun"] = {
253368,
},
["Ausrüstung von Eredath"] = {
253369,
},
["Missionen von Eredath"] = {
253370,
},
["Rotfelsdamm bauen"] = {
253373,
},
["Teleport: Teufelshunde des Sargeras"] = {
253374,
},
["Lichtgeschmiedete Ausrüstung"] = {
253375,
},
["Lichtgeschmiedete Missionen"] = {
253376,
},
["Teleport: Kriegsrat"] = {
253377,
},
["Teleport: Portalhüterin Hasabel"] = {
253378,
},
["Teleport: Eonar"] = {
253379,
},
["Teleport: Imonar der Seelenjäger"] = {
253380,
},
["Runenmeister"] = {
253381,
},
["Kriegsveteran"] = {
253382,
},
["Beschwerte Klinge"] = {
253383,
347227,
},
["Abschlachten"] = {
253384,
1258602,
},
["Psychische Attacke abbrechen"] = {
253386,
},
["Fluch von Jani"] = {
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
["Der Große"] = {
253394,
253395,
268258,
268259,
275637,
406527,
406557,
},
["Draufhauen"] = {
253396,
446024,
449347,
},
["Zwiesprache mit Jani halten"] = {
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
["Nokano beißen"] = {
253398,
},
["Todeskaskade"] = {
253401,
253402,
253403,
253404,
},
["Titanenessenz entziehen"] = {
253405,
},
["Zerstört"] = {
253406,
278478,
377941,
390443,
438437,
459443,
},
["Lichtgeschmiedetes Signal: Die Zertrümmerten Felder"] = {
253409,
},
["Lichtgeschmiedetes Signal: Antorische Ödnis"] = {
253410,
},
["Eonar Cosmetic Globe"] = {
253411,
},
["Lichtgeschmiedetes Signal: Halt des Lichts"] = {
253412,
},
["Lichtgeschmiedetes Signal: Das Verhüllte Lager"] = {
253413,
},
["Curse of Jani Wrap Up"] = {
253414,
253415,
268292,
268293,
},
["Holoprojektor"] = {
253416,
253435,
},
["~Hund für Fangen anpingen"] = {
253419,
},
["Teleport: Kin'garoth"] = {
253421,
},
["Teleport: Zirkel der Shivarra"] = {
253422,
},
["Teleport: Varimathras"] = {
253423,
},
["Teleport: Aggramar"] = {
253424,
},
["Teleport: Argus, der Zerrütter"] = {
253425,
},
["Cancel Aggramar Boss Approach"] = {
253426,
},
["Kill Credit: Meerah"] = {
253427,
265470,
},
["Eiserner Wall"] = {
253428,
},
["Explosiver Impuls"] = {
253429,
253520,
253538,
},
["Massenverderbnis"] = {
253431,
},
["Träumer"] = {
253432,
},
["Erwacht"] = {
253434,
256049,
392453,
},
["Erhörtes Gebet"] = {
253437,
314270,
391387,
394289,
},
["Cosmetic Life Beam"] = {
253438,
},
["Portalgenerator des Netherwandlers erschaffen"] = {
253439,
},
["Todbringende Schatten"] = {
253440,
},
["Ewige Hoffnung"] = {
253443,
},
["Nebel der Gelassenheit"] = {
253448,
},
["~Bolas werfen, visuell"] = {
253495,
},
["~Markierung: Ich bin ein Spielercharakter, folgt mir~"] = {
253496,
},
["Lord Kenninger beschwören"] = {
253497,
},
["Stil"] = {
253498,
},
["~Zwiesprache mit Jani bereinigen"] = {
253499,
262170,
262921,
262955,
262956,
262973,
262974,
262979,
262981,
262999,
},
["Böttcher beschwören"] = {
253500,
284350,
},
["Kenninger ist in der Nähe"] = {
253501,
},
["Schlaghagel des Assassinen"] = {
253502,
},
["_JKL - Mirror Player Visual Test"] = {
253503,
},
["Kriegsrudelermächtigung"] = {
253507,
},
["Heilendes Wort"] = {
253512,
253517,
},
["Sechsmäuliger Biss"] = {
253516,
},
["Troggschlaf"] = {
253518,
},
["Heroic Leap"] = {
253519,
253521,
},
["Leben herbeirufen"] = {
253522,
},
["Teleport: Antorus, der Brennende Thron"] = {
253524,
},
["Wachenhieb"] = {
253527,
},
["Wall des Verteidigers"] = {
253528,
253535,
},
["~Zauber 'Böttcher reiten' umkehren"] = {
253529,
},
["Verderbnisziel beschwören - Kriegsseite"] = {
253533,
},
["Höllenbombardement"] = {
253537,
253541,
253542,
253543,
253559,
253560,
253561,
},
["Beladen"] = {
253539,
253546,
253547,
253549,
253550,
},
["~Pferdeshow, Meisteraura"] = {
253540,
},
["Bwonsamdis Mantel"] = {
253544,
253548,
},
["Mächtige Verdammnis"] = {
253545,
253554,
},
["~Gnollzielpunkte"] = {
253551,
253591,
},
["General Trigger 22"] = {
253556,
},
["General Trigger 33"] = {
253557,
},
["General Trigger 44"] = {
253558,
},
["Verdammnisstern"] = {
253563,
253568,
253571,
},
["Bella beschwören"] = {
253565,
253720,
},
["Sporenkappe tragen"] = {
253566,
},
["Handel"] = {
253567,
},
["Titanisches Machtpartikel"] = {
253569,
253580,
},
["Class Interaction"] = {
253572,
},
["Spore Stalk Interaction"] = {
253573,
},
["Ranishurollen"] = {
253574,
262456,
},
["Regeneratives Fell"] = {
253575,
},
["Akolythengeist beschwören"] = {
253576,
},
["Verderbnisziel beschwören - Seite des Zaubernden"] = {
253577,
},
["Chiblitz"] = {
253581,
},
["Copy Cosmetic Life Beam"] = {
253585,
},
["Joraks Opfergabe"] = {
253587,
},
["Fulminante Detonation"] = {
253588,
303885,
303886,
},
["Hologramm erschaffen"] = {
253589,
},
["Eiskalter Tod"] = {
253590,
},
["Erbarmungsloser Angriff"] = {
253593,
253594,
253595,
253597,
281043,
},
["Maguras Verscheiden"] = {
253596,
},
["Teufelserfüllung"] = {
253602,
},
["Achievement Trigger"] = {
253604,
},
["Argus Dungeon WQ Dungeon Creature Intro 01"] = {
253608,
},
["Argus Dungeon WQ Dungeon Creature Intro 02"] = {
253615,
},
["Argus Dungeon WQ Dungeon Creature Intro 03"] = {
253616,
},
["Argus Dungeon WQ Dungeon Rift Intro 01"] = {
253617,
},
["Argus Dungeon WQ Dungeon Rift Intro 02"] = {
253618,
},
["Argus Dungeon WQ Dungeon Creature Outro 01"] = {
253619,
},
["Argus Dungeon WQ Dungeon Creature Outro 02"] = {
253620,
},
["Argus Dungeon WQ Dungeon Creature Outro 03"] = {
253621,
},
["Argus Dungeon WQ Dungeon Rift Outro 01"] = {
253622,
},
["Argus Dungeon WQ Dungeon Rift Outro 02"] = {
253623,
},
["Dummy - Can Fite"] = {
253630,
253635,
},
["Teleport für Marsch der Legion"] = {
253636,
},
["Violette Zauberschwinge"] = {
253639,
},
["Hanging Fiend Trigger"] = {
253642,
253732,
},
["~Freischaltungsszenario starten~"] = {
253643,
253751,
255266,
273325,
},
["Spielercharaktere zur Oberfläche von Eredath teleportieren"] = {
253646,
254212,
254899,
},
["Unheimliche Finger"] = {
253656,
},
["Unheimliches Gefühl"] = {
253657,
},
["Lightly Roasted Cleanup"] = {
253658,
},
["~Show beginnen"] = {
253659,
},
["Gallzahnknirscher"] = {
253660,
},
["Purpurroter Geiferschlund"] = {
253661,
},
["Säurespucker"] = {
253662,
},
["Spalt schließen"] = {
253663,
364952,
},
["Summon P Vis Vehicle"] = {
253668,
255337,
},
["Despawn Ping"] = {
253670,
275248,
405791,
},
["Mundgeruch"] = {
253679,
},
["Donnernd"] = {
253694,
375907,
375908,
375909,
395250,
395253,
396363,
396402,
396414,
396428,
396429,
397359,
397398,
1250726,
},
["Glyphe der Folter"] = {
253699,
},
["Knochenkletterer"] = {
253702,
},
["Verdammnisbringer verbannen"] = {
253706,
253707,
253727,
},
["Bindungen der Folter"] = {
253708,
},
["Schlüpfrig"] = {
253709,
253710,
253713,
257833,
257949,
315607,
315608,
315609,
318684,
318689,
},
["Teichnesselqualle"] = {
253711,
},
["Feige"] = {
253714,
253723,
253873,
259911,
263115,
},
["Credit - Supplies Recovered"] = {
253716,
},
["Credit - Barrel Recovered"] = {
253717,
},
["Credit - Lockbox Recovered"] = {
253718,
},
["Credit - Bucket Recovered"] = {
253719,
},
["Bollwerk des Juju"] = {
253721,
258653,
268931,
},
["~Punktestand von Reiter erfassen"] = {
253722,
},
["~Gnollziel beschwören"] = {
253726,
},
["Neuerschaffungsmodul"] = {
253729,
256389,
},
["Frostunterkühlung"] = {
253730,
256537,
},
["Rückblick"] = {
253733,
},
["Dimensionssprung"] = {
253736,
253737,
253739,
254063,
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
["~Massenbeschwörung von Gnollzielen"] = {
253746,
},
["Kieselwurf"] = {
253749,
},
["Angstgefühl"] = {
253752,
253753,
253757,
253759,
258018,
},
["Kugel des Lebens"] = {
253754,
254155,
254156,
254157,
254158,
},
["Gesprächsblockierung"] = {
253762,
},
["000"] = {
253764,
},
["Doug Test - Reorigination Module"] = {
253769,
},
["Akunda spricht"] = {
253770,
},
["Steuerung aktiv 1"] = {
253775,
},
["Steuerung inaktiv 1"] = {
253779,
},
["Steuerung aktiv 2"] = {
253780,
},
["Steuerung aktiv 3"] = {
253781,
},
["Steuerung inaktiv 2"] = {
253782,
},
["Steuerung inaktiv 3"] = {
253783,
},
["Wyrmzungensammlerverkleidung"] = {
253784,
},
["Zäh"] = {
253785,
},
["Klitzetron"] = {
253788,
},
["Verworfenes Experiment"] = {
253790,
},
["Leerenklaue"] = {
253793,
253797,
467908,
},
["Permanentes Totstellen (Auf dem Boden sitzen, nicht aufspürbar, immun)"] = {
253798,
},
["Klapperrachen"] = {
253799,
},
["Leerenjäger"] = {
253802,
1215372,
},
["Fluss des Blutes"] = {
253803,
},
["Zwielichtgelegeschwester"] = {
253805,
},
["Umarmung der Leere"] = {
253807,
253808,
312933,
432781,
432799,
432903,
435041,
438848,
445902,
449625,
456468,
},
["Gebundener Strom"] = {
253809,
},
["Gesichtsloser Diener"] = {
253813,
},
["Sturmrufen"] = {
253815,
},
["Zephyrprinz"] = {
253816,
},
["Lüftchen"] = {
253818,
},
["Sengender Schock"] = {
253827,
269889,
269891,
},
["Kampfanzug anfordern"] = {
253829,
253830,
253935,
253936,
},
["Brutzel-Brutzel"] = {
253831,
},
["7.3 Follower Equipment - Argus - Felbroken - Less Than 16"] = {
253837,
},
["7.3 Follower Equipment - Argus - Felbroken - Minions"] = {
253838,
},
["7.3 Follower Equipment - Argus - Felbroken - Mission Duration"] = {
253839,
},
["7.3 Follower Equipment - Argus - Felbroken - Spell"] = {
253840,
},
["7.3 Follower Equipment - Argus - Lightforged - Hazards"] = {
253841,
},
["7.3 Follower Equipment - Argus - Lightforged - Spells"] = {
253842,
},
["7.3 Follower Equipment - Argus - Voidscarred - All Missions"] = {
253843,
},
["7.3 Follower Equipment - Argus - Voidscarred - Hazards"] = {
253844,
},
["7.3 Follower Equipment - Argus - Voidscarred - Minions"] = {
253845,
},
["7.3 Follower Equipment - Argus - Voidscarred - More Than 16"] = {
253846,
},
["Ende des Zwielichts"] = {
253849,
253850,
},
["Schlachthorn des Berges"] = {
253855,
253908,
272923,
},
["Kill Credit: Enter The Eternal Spring"] = {
253856,
},
["Champion des Wettfressens"] = {
253860,
},
["Beschuldigen"] = {
253861,
253864,
323164,
331299,
},
["König Mampf-Mampf"] = {
253863,
},
["FALSCH"] = {
253869,
},
["Langzahn wählen"] = {
253870,
},
["Portalgenerator reparieren"] = {
253871,
},
["G'huuns Berührung"] = {
253876,
262972,
},
["Wellenbruch wählen"] = {
253878,
},
["Vernichtender Atem"] = {
253880,
},
["Khaz'goroths Geist"] = {
253881,
},
["Dissolve In/Out Test"] = {
253883,
},
["Geschenk des Himmels"] = {
253884,
257313,
258646,
},
["Entkräftendes Sperrfeuer"] = {
253888,
253890,
253891,
},
["Geschenk des Meeres"] = {
253889,
257306,
258647,
},
["Wellenbruch stirbt"] = {
253892,
},
["Gestohlene Ranishumaske"] = {
253893,
},
["Insigne des Argusvorstoßes"] = {
253894,
253895,
1249746,
},
["Insigne der Armee des Lichts"] = {
253896,
253897,
1249734,
},
["Langzahn stirbt"] = {
253899,
},
["Stärke des Meeres"] = {
253901,
},
["Stärke des Himmels"] = {
253903,
},
["Rebellischer Akkordarbeiter, Aura"] = {
253904,
},
["Akkordarbeiter auslösen"] = {
253905,
254077,
},
["Vermindernde Salve"] = {
253907,
},
["Teleport zu Vishax' Schiff"] = {
253910,
},
["Teleport von Vishax' Schiff"] = {
253911,
},
["Loderhund"] = {
253916,
},
["Aschenwebereremit"] = {
253918,
},
["Fauna vernichten"] = {
253919,
253920,
253922,
253923,
253943,
253945,
253946,
253959,
},
["Woger"] = {
253924,
},
["Infernalische Pyroklaue"] = {
253925,
},
["Gesichtsloser Gedankenpeitscher"] = {
253926,
},
["Instabiles Tentakel"] = {
253928,
},
["Amalgam der Zerstörung"] = {
253929,
},
["Leerenleuchtfeuer"] = {
253930,
},
["Rückkehr in die Dunkelheit"] = {
253933,
253934,
},
["Signal der Arguskrokul"] = {
253938,
},
["Dunkler Sabber"] = {
253939,
253940,
253942,
253948,
},
["Aufdecken"] = {
253947,
254382,
263655,
312732,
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
["Aman'thuls Geist"] = {
253949,
},
["Norgannons Geist"] = {
253950,
},
["Golganneths Geist"] = {
253951,
},
["Kill Credit: Trial Passed"] = {
253954,
},
["Der Brennende Thron"] = {
253955,
},
["Cosmetic - Water Beam Channel (with Anim)"] = {
253961,
},
["Ziege töten"] = {
253962,
},
["Rumhängen"] = {
253963,
},
["Eonar Cosmetic Flower Growth"] = {
253964,
},
["Yetitod"] = {
253965,
},
["Spektralsprung"] = {
253966,
253967,
253968,
},
["Weidenritual"] = {
253970,
},
["Furchterregendes Geheul"] = {
253971,
},
["Instabiler Portalemitter"] = {
253977,
253992,
},
["Catalyzed - Speed Test"] = {
253980,
},
["~Bookcase Visual~"] = {
253981,
},
["Maske des Ranishufressers"] = {
253986,
},
["Übles Schmettern"] = {
253987,
},
["Staub aufwirbeln"] = {
253988,
253989,
269184,
308966,
330405,
391627,
},
["König Mampf-Mampf füttern"] = {
253998,
254010,
},
["Spielercharaktere vor Nethereruption warnen"] = {
253999,
},
["Vergifteter Stich"] = {
254011,
356442,
},
["Haustierteleport in die Kanalisation von Dalaran"] = {
254013,
},
["Geschoss abbrechen"] = {
254019,
},
["Finsterer Schleier"] = {
254020,
254021,
},
["Ranishuschwärmer beschwören"] = {
254023,
},
["Kill Credit: Trolls Questioned"] = {
254025,
},
["Sengende Wut"] = {
254026,
254027,
254028,
254029,
},
["Scheusalknochen erschaffen"] = {
254030,
},
["Ur'zulknochen erschaffen"] = {
254031,
},
["Welle der Vergeltung"] = {
254032,
254034,
254035,
254036,
254038,
284488,
},
["Wichtelknochen erschaffen"] = {
254033,
},
["Knochenbildnis erschaffen"] = {
254037,
},
["Schriftrolle des heiligen Ansturms"] = {
254039,
254040,
},
["Crack Shot!"] = {
254048,
},
["Spielzeugboot der Vrykul schnitzen"] = {
254050,
},
["Heiligen Ansturm unterbrechen"] = {
254051,
},
["Hauer zerbrechen"] = {
254053,
},
["Truthguard Area Trigger"] = {
254055,
},
["Rübenmuffin"] = {
254059,
},
["Muffins für alle!"] = {
254060,
254061,
},
["Saprish (Winterhauch)"] = {
254068,
},
["Glorreicher Teufelszermalmer"] = {
254069,
},
["Open Door"] = {
254073,
},
["Varimathras (Winterhauch)"] = {
254076,
},
["Disgusting Feast Spawn Visual"] = {
254078,
},
["Umbralmalmen"] = {
254079,
254091,
254092,
272478,
272485,
272488,
},
["Augarirune"] = {
254086,
},
["Gespräch: Anweisungen"] = {
254087,
283228,
},
["Gespräch: Zombies"] = {
254088,
},
["~Blutverklebtes Fell pushen"] = {
254090,
},
["Tentakelbasis"] = {
254095,
271955,
},
["Mother Rosula Hint Area"] = {
254098,
},
["~Zeppelinziel beschwören"] = {
254103,
281187,
},
["Fläschchen mit vergiftetem Mojo"] = {
254104,
},
["Widerliches Festmahl erschaffen"] = {
254105,
},
["Schachtel voller leerenverseuchter Wesen"] = {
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
["Widerliches Festmahl platzieren"] = {
254108,
},
["Widerliches Festmahl probieren"] = {
254109,
},
["Netherlichttiegel"] = {
254111,
},
["Kill Credit: Ranah"] = {
254120,
},
["Dungeon: Sitz des Triumvirats"] = {
254121,
},
["Wolke der Verwirrung"] = {
254122,
254125,
},
["~Elementare spawnen"] = {
254124,
},
["Maintain Summon - Alleria"] = {
254126,
},
["Zauber abbrechen"] = {
254127,
279105,
389006,
},
["Versiegelte Schriftrolle"] = {
254129,
},
["Eindringling entfernen"] = {
254130,
254131,
},
["Pod Passenger Cover"] = {
254132,
},
["Summon Mythic Bats Periodic"] = {
254133,
},
["Vergiftetes Mojo"] = {
254134,
},
["Eier aufbrechen lassen"] = {
254136,
260902,
271053,
295602,
296792,
},
["Ranishuschwärmer als Anhänger beschwören"] = {
254138,
},
["Bedrohungsliste anpingen"] = {
254139,
256031,
},
["Hohepriesterin Zenja"] = {
254140,
},
["Ping Arkhaan"] = {
254146,
255192,
},
["Futter auf der Flucht"] = {
254152,
},
["Gehäuteter Grizzly"] = {
254159,
},
["Überladener Schleier der arkanen Echos"] = {
254161,
},
["Lifebinder Construct Visual"] = {
254167,
},
["Luzilla beschwören"] = {
254171,
},
["Agent des Allsehenden"] = {
254174,
},
["Peitsche der Bestrafung"] = {
254176,
254178,
},
["Schriftrolle der Verbrennung"] = {
254180,
254184,
254726,
267321,
279534,
},
["Versengte Haut"] = {
254181,
254183,
},
["Schriftrolle der Reinigung"] = {
254185,
},
["Blutritualexplosion"] = {
254189,
},
["Bereichsauslöser für weinenden Engel"] = {
254191,
},
["Verstrickter Trogg"] = {
254193,
},
["Schielauge"] = {
254196,
},
["Verwaistes Marsuul"] = {
254197,
},
["Angeseilt"] = {
254203,
275757,
275758,
372280,
},
["~Troggzugschaden"] = {
254205,
},
["Blutgriff"] = {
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
["Gefallenen versorgen"] = {
254208,
},
["Drag Trogg Damage Periodic"] = {
254209,
},
["Segen der Rechtschaffenen"] = {
254210,
},
["Übles Schnappen"] = {
254211,
},
["Schleimiger Sprung"] = {
254213,
254215,
254216,
},
["Außer Sicht"] = {
254214,
353846,
382799,
412223,
1254758,
1254824,
},
["Defensive Gegenmaßnahmen"] = {
254219,
254221,
297133,
299428,
300996,
303941,
},
["Fel Dissolve Out"] = {
254220,
257307,
1242968,
},
["Hinrichtungsaufschub ausgesetzt"] = {
254223,
},
["Lichtbrut"] = {
254224,
254226,
398342,
},
["Glyphe 'Lichtbrut'"] = {
254225,
254227,
},
["Leerenekel"] = {
254230,
254232,
254234,
398364,
1244618,
1244619,
},
["Glyphe 'Leerenekel'"] = {
254231,
254233,
},
["Glyphe 'Dunkle Absolution'"] = {
254236,
254238,
},
["Dunkle Absolution"] = {
254237,
},
["Segen der Titanen"] = {
254239,
},
["Kristalllagerfeuer"] = {
254240,
},
["Brennende Klaue"] = {
254243,
254700,
},
["Entschlossen"] = {
254250,
288021,
315544,
315545,
315546,
320257,
},
["Torga beschwören"] = {
254254,
},
["Teufelsklauenmarsuul"] = {
254255,
},
["Gesegneter Teufelszermalmer"] = {
254258,
},
["Rachsüchtiger Teufelszermalmer"] = {
254259,
},
["Karghufruinprescher"] = {
254260,
},
["Schreckensraserei"] = {
254263,
},
["Teufelsentropie"] = {
254265,
},
["Unersättlicher Schrei"] = {
254266,
},
["Teufelspeitscher"] = {
254271,
},
["PTR End Game Cheat"] = {
254274,
},
["Abzug"] = {
254275,
254277,
},
["Geiferndes Maul"] = {
254278,
440869,
},
["Rasiermessermaul"] = {
254280,
256715,
277309,
453947,
},
["Mojokrug"] = {
254283,
},
["Check if part 5 quests have been accepted"] = {
254284,
},
["Zuschnappende Viper"] = {
254285,
},
["Entkräftende Schatten"] = {
254286,
408042,
},
["Teufelsfeuerabstieg"] = {
254292,
},
["Zahme Himmelsflosse"] = {
254295,
},
["Teufelsverdorbene Himmelsflosse"] = {
254296,
},
["Klammernde Manifestation"] = {
254297,
},
["Grabende Eiterlarve"] = {
254298,
},
["Fahrzeug besteigen - Fahrt 003"] = {
254300,
},
["Check if part 6 quests have been accepted"] = {
254305,
},
["Stärke des Berges"] = {
254308,
437068,
},
["Schutz der Augari"] = {
254310,
},
["Titans Assemble Movie"] = {
254311,
},
["Event - Frostmange Engaged"] = {
254313,
},
["Aggramarboss besiegt"] = {
254315,
},
["~Spinnengespräch"] = {
254321,
},
["~Soul Transfer Cosmetic~"] = {
254322,
},
["Teufelsbeil"] = {
254323,
},
["Check if part 7 quests have been accepted"] = {
254324,
},
["Schlag des Beobachters"] = {
254325,
},
["Todesbarriere"] = {
254326,
},
["Abwehrschilde"] = {
254327,
254331,
254494,
},
["Weihetotem platziert"] = {
254330,
},
["Reinheit des Lichts"] = {
254332,
},
["~Turmfeuer visuell"] = {
254336,
},
["Auf Hir'eek springen"] = {
254343,
},
["Seelenstein eines Dämons"] = {
254344,
},
["Nathrezimfoliant der Manipulation"] = {
254346,
},
["Play Scene: Vindicaar Shoots Wall"] = {
254355,
},
["Ju'ngo, Gebietsauslöser"] = {
254357,
},
["Ju'ngo anstupsen"] = {
254358,
},
["Berührung des Blutgottes"] = {
254359,
},
["Add Spawn"] = {
254363,
},
["Gesprungener Kontrolledelstein für den Radinax"] = {
254365,
},
["Ju'ngo explodiert"] = {
254367,
},
["Radinax reiten"] = {
254372,
},
["Pfieser Pfeiler"] = {
254376,
},
["Laserschuss"] = {
254377,
254378,
267896,
267897,
275450,
275451,
275737,
275738,
},
["Learn Explore Argus"] = {
254390,
},
["Arguserkunder"] = {
254392,
1262734,
},
["Dunkelheit entfesseln"] = {
254394,
474104,
474107,
474123,
474519,
1214628,
1214631,
},
["Grabblüte"] = {
254395,
},
["Schriftrolle der ewigen Rückkehr"] = {
254396,
268031,
},
["Teufelsknallmikroartillerie"] = {
254397,
},
["Torga werden"] = {
254401,
},
["Ewige Rückkehr"] = {
254404,
},
["Würfel der Entdeckung"] = {
254405,
254406,
},
["~Major Corrupting Circle Credit~"] = {
254407,
},
["Junger Torga werden"] = {
254408,
},
["Ausbildungsamulett der Man'ari"] = {
254409,
},
["Wind Shear"] = {
254410,
},
["Purge"] = {
254411,
},
["Hex"] = {
254412,
},
["Healing Tide Totem"] = {
254413,
},
["Ghost Wolf"] = {
254414,
},
["Earthbind Totem"] = {
254415,
},
["Grounding Totem"] = {
254416,
},
["Earth Shield"] = {
254417,
254425,
},
["Healing Surge"] = {
254418,
},
["Riptide"] = {
254419,
},
["Purify Spirit"] = {
254420,
},
["Healing Wave"] = {
254421,
},
["Healing Stream Totem"] = {
254422,
255017,
},
["Chain Heal"] = {
254423,
},
["Lava Burst"] = {
254424,
},
["Ping Elemental Spawn"] = {
254426,
},
["~Grave Vision Transition~"] = {
254433,
},
["7.3 Raid World Boss Bonus Roll"] = {
254434,
254436,
254438,
254440,
254442,
254445,
},
["7.3 Raid World Boss - Bonus Roll Prompt"] = {
254435,
254437,
254439,
254441,
254443,
254446,
},
["Yell Passed Points 0"] = {
254447,
356498,
},
["Teufelsfeuerzauberschutz"] = {
254448,
},
["Unersättliche Feuersbrunst"] = {
254451,
254452,
254455,
254458,
254459,
254460,
254461,
},
["Flugpfeife verbessert"] = {
254462,
},
["Besudelte Lache"] = {
254463,
},
["Zaumzeug des tapferen Streitrosses"] = {
254465,
254466,
},
["Zaumzeug des rachsüchtigen Streitrosses"] = {
254467,
254468,
},
["Zaumzeug des wachsamen Streitrosses"] = {
254469,
254470,
},
["Zaumzeug des goldenen Streitrosses"] = {
254475,
254476,
},
["Verbrennende Teufelsmacht"] = {
254477,
254478,
},
["Rote Rune der Kraft"] = {
254481,
},
["Gestohlene Beute"] = {
254484,
},
["Blaue Rune der Kraft"] = {
254485,
},
["Gelbe Rune der Kraft"] = {
254486,
},
["Violette Rune der Kraft"] = {
254487,
},
["Grüne Rune der Kraft"] = {
254488,
},
["Orangefarbene Rune der Kraft"] = {
254489,
},
["Flucht aus Hir'eeks Höhle"] = {
254490,
},
["~Minor Corrupting Circle Credit~"] = {
254492,
},
["Entweihter Anbeter Bwonsamdis"] = {
254493,
},
["Fürchterlicher Sprung"] = {
254496,
254500,
254501,
254502,
},
["1Raid Transition 01"] = {
254498,
},
["Raid Transition 02"] = {
254499,
},
["Lichtsphäre werfen"] = {
254503,
},
["Lichtsphäre zurückbringen"] = {
254504,
},
["Nach Zo'bal zurückkehren"] = {
254505,
},
["Barrierengenerator"] = {
254513,
},
["Zwergenkanone"] = {
254516,
},
["Flamearc (Engine Test)"] = {
254517,
},
["Gleißender Sand"] = {
254519,
},
["Sicht des Allsehenden"] = {
254533,
254541,
},
["Großer gesegneter Verband"] = {
254534,
254535,
},
["Feindgebiet"] = {
254536,
},
["Zerschmettertes Lichtschwert"] = {
254537,
},
["Aufgestiegener Verteidiger"] = {
254539,
},
["7.3 Raid - Antorus - Push Loot - Boss 11"] = {
254540,
},
["7.3 Raid - Antorus - Push Loot - Boss 05"] = {
254542,
},
["Sonnenglut"] = {
254544,
1256237,
1256244,
1256271,
1256315,
},
["Turbotalbuk"] = {
254545,
},
["Bildnis zertrümmern"] = {
254551,
},
["Todesfluch abbrechen"] = {
254558,
255675,
271509,
278243,
},
["Conversation: Fire!"] = {
254561,
},
["Conversation: Assassins Spotted"] = {
254563,
},
["Summon Whisper Stalker"] = {
254569,
},
["Schlachtbestie reiten"] = {
254571,
254832,
},
["~Murlocschildhut"] = {
254572,
},
["Sühne des Propheten"] = {
254573,
},
["Siegel des Erwachens"] = {
254576,
},
["Segen des Standhaften"] = {
254584,
254591,
},
["+6 Angelfertigkeit"] = {
254605,
},
["Uralte Angelschnur"] = {
254607,
},
["Event Throttle"] = {
254627,
},
["Credit - Feed Burned"] = {
254647,
},
["Approach Varimathras"] = {
254650,
},
["Zur Beobachterwarte teleportieren"] = {
254665,
},
["Von der Beobachterwarte teleportieren"] = {
254666,
254669,
},
["Portal zur Beobachterwarte"] = {
254667,
},
["Gespräch: Letztes Mal, auf Eredath"] = {
254668,
},
["Zerquetschtes Dämonenauge"] = {
254670,
},
["Pet Cosmetic"] = {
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
254829,
255032,
255390,
255391,
256642,
256643,
260472,
260613,
},
["Manifestation freisetzen"] = {
254694,
},
["Endlose Feuersbrunst"] = {
254695,
},
["Unterjochten Verbannten beschwören"] = {
254704,
},
["Segen des Lichtjüngers"] = {
254706,
254707,
},
["Shield Bash Summoned Combatant"] = {
254708,
},
["Kern extrahieren"] = {
254710,
},
["Abwärtsstoß"] = {
254711,
317894,
},
["Trickrauch"] = {
254716,
},
["Novafehlfunktion"] = {
254718,
254719,
},
["Seelenbesudelte Kobra beschwören"] = {
254721,
},
["Kristall einstimmen"] = {
254722,
},
["Ansturmfehlfunktion"] = {
254725,
},
["Finsteres Peitschen"] = {
254727,
254728,
254732,
254733,
260256,
},
["~Baine Visuals"] = {
254729,
},
["Murmeln des Reichs"] = {
254730,
},
["Cosmetic - Yellow Crystal Cosmetic Aura"] = {
254737,
},
["Frisches Talbukfleisch"] = {
254742,
},
["Offene Felsen"] = {
254743,
},
["Leerenfreisetzung"] = {
254744,
1278148,
},
["Rebellischer Wichtel"] = {
254749,
},
["T.E.E.-Abfangjäger"] = {
254752,
},
["S.F.E. Interceptor Passive"] = {
254753,
},
["~Backpack Credit~"] = {
254754,
},
["~Journal Found Credit~"] = {
254755,
},
["Kommunikationskugel der Legion"] = {
254756,
},
["Uuna"] = {
254763,
260548,
260576,
260578,
262319,
},
["Argus Intro"] = {
254765,
},
["Xe'ras Rückkehr"] = {
254766,
},
["Krokulspitzhacke"] = {
254767,
},
["Alleria's Encounter"] = {
254768,
},
["~Tell Marcus to Move to Loc B~"] = {
254770,
},
["Mächtiger Schallender Schlag"] = {
254795,
},
["Mächtige Diabolische Bombe"] = {
254796,
},
["Mächtiger Zerrütter"] = {
254797,
},
["COSMETIC - Arcane Dissolve Out"] = {
254799,
1244360,
},
["Feuerlache"] = {
254802,
269155,
269402,
},
["Credit - Trap Sprung"] = {
254804,
},
["Krächz"] = {
254811,
},
["Königliche Meerfeder"] = {
254812,
},
["Haihappen beschwören"] = {
254813,
},
["T'paartos befreien"] = {
254814,
254817,
254819,
255084,
255085,
},
["Immunen Spielercharakter auf AN setzen"] = {
254815,
},
["Fleischfetz' Hauer"] = {
254818,
},
["~Reliktelementare spawnen"] = {
254821,
},
["~Relikt spawnen"] = {
254822,
},
["Kampf verlassen"] = {
254823,
290601,
319523,
},
["Verschlingende Seelen"] = {
254824,
},
["Dampfende Schildkrötensuppe"] = {
254825,
},
["Schwarzflosseneintopf"] = {
254826,
},
["Schnappertofusuppe"] = {
254827,
},
["Dampfende Frühlingsrollen"] = {
254828,
},
["Brutzelndes Steak"] = {
254833,
},
["Gedämpfte Krabbe"] = {
254834,
},
["Geschmorter Jadelachs"] = {
254835,
},
["Gewürzte Rippchen"] = {
254837,
},
["Küstenmelone"] = {
254839,
},
["Gegrillter Zitronenfisch"] = {
254840,
},
["Reis mit gebratenen Zwiebeln"] = {
254841,
},
["Reis nach Fischerart"] = {
254842,
},
["Pandarische Teigtaschen"] = {
254844,
},
["Wildgeflügel am Spieß"] = {
254845,
},
["Gebackener Matschflosser"] = {
254846,
},
["Fischburger"] = {
254849,
},
["Kernlandmais"] = {
254851,
},
["Nudeln \"Jadedrache\""] = {
254852,
},
["Eimer voll Muscheln"] = {
254853,
},
["Tintenfischhappen"] = {
254856,
},
["Larvenkebab"] = {
254857,
},
["Schabe am Spieß"] = {
254859,
},
["Tausendfüßler mit Geleedecke"] = {
254861,
},
["Gebackenes Schalentier"] = {
254862,
},
["Probierteller der Sethrak"] = {
254863,
},
["Kebabturm der Sethrak"] = {
254865,
},
["Gut durchgereifter Cheddar"] = {
254867,
},
["Pfannenfjarnpilze"] = {
254868,
},
["Rindersteakplatte"] = {
254870,
},
["Donnernder Wille"] = {
254871,
},
["Rekrut der Eisenfluträuber"] = {
254873,
},
["Leeren Humpen halten"] = {
254878,
267324,
},
["Humpen mit ätzendem Grog"] = {
254879,
},
["Lieblingsdessert des Kapitäns"] = {
254881,
},
["Räucherwurstplatte"] = {
254882,
},
["Delikater Käse und Wein"] = {
254883,
},
["Mischsalat"] = {
254884,
},
["Tropische Nussmischung"] = {
254885,
},
["Frischer Fang"] = {
254886,
384842,
384847,
384848,
385492,
},
["Meliertes Sichelfischpaar"] = {
254887,
},
["Glanzaugenbarsch"] = {
254888,
},
["Halbgegessener Rotlachs"] = {
254889,
},
["Rotpanzertatar"] = {
254890,
},
["Eimer voll Köder"] = {
254891,
},
["Käseplatte mit Früchten"] = {
254892,
},
["Halbgegessener Hippogryphenschenkel"] = {
254893,
},
["Hühnerfleischplatte mit Äpfeln"] = {
254894,
},
["Saftiges Tomahawk-Steak"] = {
254896,
},
["Mushanrippchen"] = {
254897,
},
["Küstensnack"] = {
254898,
},
["Schlachtzug - Aluneth - 01"] = {
254902,
254903,
},
["Geisterobelisken revitalisieren"] = {
254904,
},
["Schlachtzug - Aluneth - 02"] = {
254905,
254909,
},
["Schlachtzug - Aluneth - 03"] = {
254906,
254910,
},
["Schlachtzug - Aluneth - 04"] = {
254907,
254911,
},
["Schlachtzug - Aluneth - 05"] = {
254908,
254912,
},
["Dreifachbiss"] = {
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
["Verfluchter Wurstverkäufer"] = {
254930,
},
["Mög'n die Geister über Euch wachen"] = {
254931,
255728,
},
["Moosbeerenbusch"] = {
254936,
},
["Behelfsmäßiges Seil"] = {
254941,
},
["Seilschlinge"] = {
254942,
254949,
254950,
254951,
254954,
254955,
},
["Versteinerte Knochen"] = {
254945,
},
["Gewaltiges T-Rex-Skelett, Selbstmord"] = {
254947,
},
["Kamerawackeln"] = {
254952,
268949,
1277928,
1295013,
},
["Seelengeschmiedetes Konstrukt"] = {
254958,
254973,
},
["~Münzenspritzer~"] = {
254960,
},
["Giftiger Pfeil"] = {
254962,
256480,
453887,
},
["~Verzögerungsaura"] = {
254968,
},
["Taschendiebstahlmeisterschaft"] = {
254975,
},
["Blitzkugel"] = {
254976,
254985,
254986,
254987,
254988,
254989,
258209,
259325,
471323,
471333,
471337,
},
["Taschenflugmaschine"] = {
254977,
},
["Blitzschuss"] = {
254978,
256007,
260740,
283377,
},
["Spawn Skeleton - NOT USED"] = {
254984,
},
["Arenabonusbelohnung"] = {
254990,
255025,
},
["Testing"] = {
254997,
},
["Die alte Rotana"] = {
254998,
271238,
},
["Erinnerung von Zem'lan"] = {
255000,
255027,
},
["Dreifachstechen"] = {
255009,
},
["Schlängelhaut"] = {
255012,
},
["~Carry Crate Cosmetic~"] = {
255013,
},
["Credit - Jar Found"] = {
255014,
},
["Grounding Totem Effect"] = {
255016,
},
["Healing Stream"] = {
255018,
},
["Healing Tide"] = {
255021,
},
["Bildnis verbrennen"] = {
255030,
255031,
255033,
255036,
},
["Kräuterkunde von Kul Tiras"] = {
255035,
265833,
},
["Bergbau von Kul Tiras"] = {
255040,
265852,
},
["~Hologrammifizieren (Blau, 70% Alpha, kein Einblenden)~"] = {
255042,
},
["Flame Shock"] = {
255043,
},
["Mondraserei"] = {
255046,
},
["Zardrax' Ruf"] = {
255052,
},
["Verstärkter Willensbrecher"] = {
255059,
255060,
},
["Verstärkter sengender Sturm"] = {
255061,
255062,
255063,
},
["Kürschnerei von Kul Tiras"] = {
255065,
265870,
},
["Vermessung von Kul Tiras"] = {
255066,
},
["Ruhebeschleunigung"] = {
255067,
255068,
267495,
},
["Schnelleres Herstellen"] = {
255069,
},
["Handwerkskunst von Kul Tiras"] = {
255070,
},
["Siegel des kritischen Trefferwerts"] = {
255071,
255086,
255094,
},
["Siegel des Tempos"] = {
255072,
255087,
255095,
},
["Siegel der Meisterschaft"] = {
255073,
255088,
255096,
},
["Pakt des kritischen Trefferwerts"] = {
255075,
255090,
255098,
},
["Pakt des Tempos"] = {
255076,
255091,
255099,
},
["Pakt der Meisterschaft"] = {
255077,
255092,
255100,
},
["Pakt der Vielseitigkeit"] = {
255078,
255093,
255101,
},
["~Phase Prereq~"] = {
255080,
261927,
},
["External Link Aura"] = {
255081,
},
["Zardrax' Verschwinden"] = {
255083,
},
["Paraxis nähert sich"] = {
255102,
},
["Küstenwoge"] = {
255103,
255104,
255105,
255148,
267537,
},
["9.0 Blacksmithing - Modified Crafting Reagent 03"] = {
255106,
},
["9.0 Blacksmithing - Modified Crafting Reagent 04"] = {
255107,
},
["Ausdauer des Wanderers"] = {
255114,
},
["Gewährt Macht"] = {
255121,
255125,
},
["Orange"] = {
255126,
291528,
466242,
},
["Strom der Elemente"] = {
255129,
255130,
255131,
255150,
267685,
},
["KI-Zauber - Knochenhaufen von Zem'lan"] = {
255133,
},
["Flucht des Riesenwachstums"] = {
255135,
},
["Seelengeschwindigkeit ENTFERNT"] = {
255138,
},
["Rekrut der Verdammten"] = {
255139,
},
["Sturmkraftschlag"] = {
255141,
255142,
255143,
255151,
267612,
},
["Trennende Schläge"] = {
255144,
255146,
277312,
277315,
},
["Augaritruhe öffnen"] = {
255145,
},
["Schlachtfeld: Das Bluttor"] = {
255154,
},
["Fahrzeugeinheiten anpingen"] = {
255156,
},
["Infernovoodoo entfernen"] = {
255174,
},
["Lichtschmieden"] = {
255191,
},
["Schutztüren"] = {
255193,
},
["~Ping Adds~"] = {
255195,
},
["Piratenkönig Zem'lan"] = {
255196,
},
["Avatar von Aggramar"] = {
255199,
},
["Aggramars Opfer"] = {
255201,
},
["Jamboya opfern"] = {
255202,
},
["Blutsammlung, Zardrax ermächtigen"] = {
255204,
},
["8.0 Carry Log"] = {
255205,
},
["Battle Scene Static"] = {
255219,
},
["Blut saugen"] = {
255220,
474341,
474343,
1295229,
},
["Gabe der Königin"] = {
255227,
278082,
},
["Reflektierende Haut"] = {
255229,
387528,
387529,
},
["Argus Outro"] = {
255233,
255235,
},
["Ross beschwören"] = {
255236,
},
["Give Kill Credit"] = {
255238,
257755,
276022,
},
["Schnoddergroggerjogger"] = {
255243,
},
["Explodierende Aura"] = {
255250,
},
["B.R.U.T.Z.L."] = {
255251,
255252,
255392,
255393,
255394,
},
["Fledermauszauber"] = {
255253,
255269,
255297,
},
["Links rudern"] = {
255263,
},
["Battle Scene War Council Alive"] = {
255264,
},
["Pirat (Zweispitz, blau)"] = {
255267,
},
["Projektion des Phylakteriums"] = {
255268,
},
["Spirit of Redemption"] = {
255270,
255274,
},
["Quartiermeister Tulmac"] = {
255272,
},
["Piratenkapitän (Blau)"] = {
255273,
},
["Pirat (Augenklappe)"] = {
255275,
},
["Kannibalische Wut"] = {
255276,
},
["Pirat (Augenklappe, links)"] = {
255277,
},
["Kel'vax auflösen"] = {
255278,
},
["Schleuderwirbel"] = {
255279,
255282,
255307,
255308,
337351,
337352,
},
["Erster Maat der Piraten (Blau)"] = {
255280,
},
["Battle Scene War Council Defeated"] = {
255287,
},
["Battle Scene Portal Keeper Defeated"] = {
255291,
},
["Piratenschild halten"] = {
255292,
},
["An Bwonsamdi gebunden"] = {
255293,
},
["Anhänger Bwonsamdis, auflösen"] = {
255295,
},
["Fliegender Rundumtritt"] = {
255300,
255303,
255305,
},
["Aman'thul Energy Controller"] = {
255306,
},
["Guardian Spirit"] = {
255312,
},
["Beschleunigter Seuchenverbreiter"] = {
255318,
255319,
},
["Self Combat Ping"] = {
255333,
255334,
255340,
},
["Block Ping"] = {
255338,
},
["Grapple Ping"] = {
255339,
},
["KI-Zauber - Sumbers Totem"] = {
255346,
},
["Krug"] = {
255351,
},
["Holy Word: Sanctify"] = {
255352,
},
["Holy Word: Serenity"] = {
255354,
},
["Cone of Cold"] = {
255360,
},
["Spellsteal"] = {
255361,
},
["Sound"] = {
255362,
334416,
371041,
378212,
},
["Uralte vertrocknete Knochen"] = {
255365,
255444,
},
["Sethrak - Kampfbereit"] = {
255367,
},
["Dolly beschwören"] = {
255368,
},
["Dolly ist in der Nähe"] = {
255369,
},
["Nahkampfangriff der Sethrak"] = {
255370,
},
["Furchterregende Fratze"] = {
255371,
282521,
},
["Dot beschwören"] = {
255376,
},
["Dot ist in der Nähe"] = {
255377,
},
["Verwelkende Berührung"] = {
255378,
318833,
318865,
340849,
340852,
340854,
340860,
1215600,
},
["~Pirate Crew Hippo"] = {
255382,
},
["Murloctikimaske"] = {
255383,
},
["Sethrak, Nahkampfangriff, Sparring"] = {
255385,
},
["Ferrinys Raketenrucksack"] = {
255388,
255389,
},
["Thermobeschleunigter Seuchenverbreiter"] = {
255395,
255396,
255397,
},
["Organische Diskombobulierungsgranate"] = {
255407,
255408,
255409,
},
["Auf den Weidenmann schießen"] = {
255416,
},
["~Aura für Bizmos berstendes Bombenbündel"] = {
255417,
},
["Körperliche Verwundbarkeit"] = {
255418,
},
["Heiligverwundbarkeit"] = {
255419,
283476,
},
["Kriegsstampfen"] = {
255424,
},
["Frostverwundbarkeit"] = {
255425,
283492,
},
["~Shoot Wickerman Trigger~"] = {
255426,
},
["Schattenverwundbarkeit"] = {
255430,
283493,
330725,
},
["Arkanverwundbarkeit"] = {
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
["Sägezähne"] = {
255434,
454587,
},
["Grogmeister"] = {
255443,
},
["Blut verderben"] = {
255446,
256892,
257320,
},
["Credit - large Cairn interact"] = {
255450,
},
["Elemental Cosmetic Channel"] = {
255451,
},
["Präzise abgestimmter Sturmstahlvernichter"] = {
255457,
255458,
255459,
},
["Rebellischer Schlag"] = {
255461,
},
["~Türsteher Gebietsauslöser"] = {
255462,
},
["Rausschmiss"] = {
255463,
},
["~Chat Emote Passed Points 0 @ Target"] = {
255466,
},
["Huschenden Spinnling zertreten"] = {
255469,
403230,
},
["Blutbrut"] = {
255470,
263794,
263808,
263809,
1266133,
},
["Bluterschaffung"] = {
255471,
},
["Interdimensionales Begleiterrepositorium"] = {
255473,
256080,
256082,
256084,
},
["Klingen des Ewigen"] = {
255478,
},
["Blutgeboren"] = {
255479,
},
["~Beschwörung aufrechterhalten: Finns Wächter"] = {
255485,
},
["~Finns Wächter anpingen"] = {
255487,
},
["Credit - Egg sac interact"] = {
255489,
},
["~Markierung: Ich bin ein Spielercharakter~"] = {
255490,
},
["XA-1000 Wellengleiter"] = {
255491,
256073,
256074,
256075,
},
["~Zufällige Laufgeschwindigkeit~"] = {
255494,
},
["Tageszeit"] = {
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
["Schwert des Kosmos"] = {
255496,
},
["Wasserbeschuss"] = {
255499,
429766,
429768,
},
["Zombieinteraktion"] = {
255501,
},
["Larry VFX Test"] = {
255507,
},
["Fackelausbruch"] = {
255508,
},
["~Eierschlupf spawnen"] = {
255509,
},
["Große Invasionspunkte"] = {
255510,
},
["Bwonsamdis Präsenz"] = {
255512,
341843,
},
["Die Ruinen von Zo'bal"] = {
255519,
},
["Void Channelling"] = {
255522,
},
["Kel'vax' Tod"] = {
255524,
},
["Tonikum verabreichen"] = {
255525,
},
["Guter Golem"] = {
255527,
},
["Sengende Bindung"] = {
255528,
255530,
},
["Schlechter Golem"] = {
255531,
},
["Zardrax' Macht ausgestoßen"] = {
255532,
},
["Hineinteleportieren, visuell"] = {
255534,
},
["Glitzernde Alteisenmuskete"] = {
255538,
255539,
},
["Windkanalisierung"] = {
255540,
375329,
},
["Check For Players [DNT]"] = {
255547,
},
["Seil durchtrennen"] = {
255548,
},
["Schweres Seil"] = {
255561,
255562,
255563,
255564,
272520,
272840,
284448,
},
["Rasender Ansturm"] = {
255567,
265541,
357512,
},
["Peitschender Schwanz"] = {
255569,
},
["Kill Credit: Sprecht mit Vorrik"] = {
255570,
},
["In den Weidenmann einsteigen"] = {
255578,
255621,
},
["Vergoldete Krallen"] = {
255579,
255581,
},
["Geschmolzenes Gold"] = {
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
["Schädelpfeife der Rastari"] = {
255588,
256090,
263018,
263597,
263598,
},
["~Monokel erschaffen"] = {
255590,
},
["Himmel und Meer"] = {
255594,
},
["Temp"] = {
255596,
},
["Barrikade zerstört"] = {
255598,
},
["Moderbiss"] = {
255599,
},
["~Boss Emote Passed Points 0 @ Target"] = {
255600,
},
["Isolierter Schlag"] = {
255609,
},
["Mungobiss"] = {
255616,
259387,
265888,
265893,
282222,
},
["Blitzstrom"] = {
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
["Blutbesudelter Goldkessel"] = {
255619,
255842,
},
["Eitrige Eruption"] = {
255620,
255626,
},
["Emote benutzen"] = {
255623,
},
["~Despawn Clone~"] = {
255624,
},
["Zorn des Lei Shen"] = {
255625,
},
["Verdichteter Donner"] = {
255631,
},
["Salbe benutzen"] = {
255633,
},
["Golganneths Wut"] = {
255646,
255648,
255683,
255684,
256674,
},
["Schmiede des Lichts"] = {
255650,
259930,
},
["Heilige Vorsehung"] = {
255651,
},
["Abrechnung des Lichts"] = {
255652,
256896,
},
["Aufs Geweih nehmen"] = {
255654,
255723,
},
["Stolz des Eisenhorns"] = {
255655,
},
["Nichts verkommen lassen"] = {
255656,
258851,
},
["Kann fliehen"] = {
255657,
414042,
},
["Bergsteiger"] = {
255658,
},
["Unverwüstliche Zähigkeit"] = {
255659,
},
["Not macht erfinderisch"] = {
255661,
},
["Uralte Geschichten"] = {
255663,
},
["Magische Affinität"] = {
255665,
},
["Astrale Verbindung"] = {
255667,
},
["Nachtkühle"] = {
255668,
},
["Entropische Umarmung"] = {
255669,
256374,
259756,
259760,
470224,
1270087,
},
["Übernatürliche Gelassenheit"] = {
255670,
},
["Jägerfokus -40%"] = {
255677,
},
["Zerreißender Ton"] = {
255680,
},
["Credit - Seething Cache"] = {
255681,
},
["String-ID anpingen"] = {
255682,
277229,
277230,
277231,
},
["Kraftvoller Schwall"] = {
255687,
},
["Spell Vis Debug"] = {
255694,
},
["Seefester Hengst"] = {
255695,
},
["Goldbesetzter Ravasaurus"] = {
255696,
},
["Würmer ausstoßen"] = {
255697,
},
["Sandstürmerexplosion"] = {
255698,
},
["Törtel"] = {
255702,
},
["Sandstürmer beschwören"] = {
255703,
},
["7.3.5 Nightborne - Void Creep Trail (RKS)"] = {
255704,
},
["Credit - Wicker Man Charmed"] = {
255707,
},
["Angestachelten Sandstürmer erschaffen"] = {
255708,
},
["Der Voodoo"] = {
255717,
},
["Gedankensauger beschwören"] = {
255721,
},
["Niederknien und heilen"] = {
255727,
272673,
307389,
},
["Fahrer zwingen, auf Sitz 2 zu wechseln"] = {
255734,
296351,
},
["Schwarmspritzer"] = {
255735,
312484,
},
["Brennende Reflexion"] = {
255737,
255738,
},
["Cosmetic - Vile Corruption"] = {
255739,
257894,
257896,
257898,
257907,
257909,
257910,
},
["Brutalität der Legion"] = {
255742,
},
["Entweihung bannen"] = {
255743,
},
["Bosheit der Legion"] = {
255744,
},
["Giftige Kralle"] = {
255745,
255750,
},
["Fahrer zwingen, das Fahrzeug zu verlassen"] = {
255748,
},
["Ride Hozen Hang Bunny"] = {
255749,
},
["Klagender Strom"] = {
255751,
255752,
255753,
},
["Flammender Feger"] = {
255755,
},
["Cosmetic - WASit02 and Drink Breakable"] = {
255756,
},
["Cosmetic - Vile Corruption Burst"] = {
255757,
},
["Najaspucke"] = {
255759,
},
["Zerstörerischer Tornado"] = {
255763,
255764,
},
["Herbeirufung des Donners"] = {
255765,
},
["G'huuns Griff"] = {
255767,
},
["Bauholz herstellen +50"] = {
255774,
},
["Flammender Ansturm"] = {
255780,
263244,
419196,
419203,
},
["Eisen herstellen +50"] = {
255786,
},
["Geschundener Leichnam"] = {
255789,
255791,
255961,
255963,
290737,
},
["GM - Hidden"] = {
255792,
},
["Phönixerneuerung"] = {
255797,
255798,
},
["Verankere mich"] = {
255801,
},
["Necropolis Ghost Scene"] = {
255807,
},
["Sirenenwähler"] = {
255808,
},
["Sog"] = {
255809,
1285641,
1285646,
1285779,
},
["Reißendes Zermalmen"] = {
255814,
270845,
319145,
472196,
1295737,
},
["0"] = {
255818,
463715,
463724,
},
["Rage des Fanatikers"] = {
255824,
},
["Elementarvision"] = {
255825,
},
["Rakeras Notizbuch"] = {
255829,
},
["Astrale Rüstung"] = {
255840,
},
["Bollwerk der Sonne"] = {
255841,
},
["G'huun anstupsen"] = {
255850,
},
["Torga schlachten"] = {
255853,
},
["Nullification Totem Periodic"] = {
255862,
},
["Nullifikationstotem"] = {
255863,
255876,
},
["Brannon beschwören"] = {
255864,
},
["Kroggverschlingen"] = {
255865,
1229945,
},
["Nullification Totem Aura Credit"] = {
255866,
},
["Auslöser A"] = {
255871,
},
["Auslöser B"] = {
255872,
},
["Auslöser C"] = {
255873,
},
["Kill Credit: Tortollan Freed"] = {
255874,
},
["Düngen"] = {
255875,
},
["Kill Credit: Ranishu Food"] = {
255877,
},
["Leere verbannen"] = {
255879,
},
["~Koloa Käfig akzeptieren"] = {
255885,
},
["Chronist 1"] = {
255892,
},
["Vergiftete Klauen"] = {
255894,
255895,
450441,
450442,
},
["Chronisten 1 entfernen"] = {
255896,
},
["Gefangener der Sethrak"] = {
255900,
255902,
},
["Stechende Verwundbarkeit"] = {
255909,
},
["Gegengift benutzen"] = {
255911,
},
["Wache 1"] = {
255912,
},
["Wache 1 entfernen"] = {
255913,
},
["Wache 2"] = {
255922,
},
["Wache 2 entfernen"] = {
255923,
},
["Ritualvoodoo"] = {
255934,
255943,
258727,
},
["Kosmische Macht"] = {
255935,
364821,
431125,
1226232,
1242255,
1242261,
1258761,
},
["Gürtelverzauberung: Schreckenshologrammprojektor"] = {
255936,
269205,
},
["Gürtelverzauberung: Ellbogenfreiheit"] = {
255940,
269208,
},
["Illidans Botschaft"] = {
255942,
},
["Personal Clone Despawn"] = {
255944,
255950,
},
["Drekal freilassen"] = {
255947,
},
["Klar zum Entern"] = {
255952,
258773,
268718,
},
["Ellbogenfreiheit"] = {
255974,
},
["Schmuckstück stehlen"] = {
255977,
288630,
337356,
1259737,
},
["Bleiches Starren"] = {
255978,
265346,
},
["Schädel platzieren"] = {
255997,
},
["Übles Bombardement"] = {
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
["Bluttrollverwandlung"] = {
256002,
256004,
256024,
276772,
},
["Blutjägergift"] = {
256003,
},
["Illidans Kristall"] = {
256006,
256012,
256015,
},
["Elektroschocker zur Reittiermotivierung"] = {
256008,
256070,
256071,
256072,
},
["Glutflammenkugel"] = {
256009,
256019,
256022,
},
["Anim Replacement: 1H to 1H Pierce"] = {
256013,
},
["Übler Überzug"] = {
256016,
257274,
278994,
},
["Gespräch: Herz von Sethraliss"] = {
256027,
},
["Ankunft der Flotte"] = {
256032,
256033,
256081,
},
["Freude!"] = {
256043,
},
["Gebietsauslöser"] = {
256048,
306441,
306442,
306937,
306938,
312089,
366492,
},
["~Kotauslöser"] = {
256052,
},
["Azeritfußbombe"] = {
256054,
},
["Kreuzzündung"] = {
256057,
256078,
256079,
256083,
265161,
},
["Vampirischer Entzug"] = {
256058,
330387,
},
["Räuber der Horde"] = {
256063,
281590,
},
["AI Cast - Goldtusk Visions"] = {
256093,
},
["AI Cast - Goldtusk Visions (After Quest)"] = {
256094,
},
["Schamane der Horde"] = {
256097,
281589,
},
["Viceroy Nezhar Death Transform [DNT]"] = {
256104,
},
["Azeritpulverschuss"] = {
256106,
256107,
},
["Speerspitzenschuss"] = {
256108,
},
["PH Goblin Hovercraft (Blue)"] = {
256121,
},
["Xiwyllag-Flugfahrboot"] = {
256123,
},
["PH Goblin Hovercraft (Red)"] = {
256124,
},
["PH Goblin Hovercraft (Green)"] = {
256125,
},
["Pfiffblütenausbruch"] = {
256127,
},
["Kiste tragen (Zandalari) mit Hinknien"] = {
256129,
},
["Carry Crate Stack (Zandalari) With Kneeling"] = {
256130,
},
["Motor mit Turbolader"] = {
256132,
},
["Trank der Gespensterschnelligkeit"] = {
256133,
307501,
},
["Trank der Seelenreinheit"] = {
256134,
307199,
},
["~Permanent Feign Death (Drowned Anim Kit)"] = {
256136,
},
["Jo'chunga nicht sehen"] = {
256139,
},
["Jo'chunga nicht sehen abbrechen"] = {
256140,
},
["Gespräch: Konfrontiert Jakra'zet"] = {
256141,
},
["Mit Honig bedeckt"] = {
256142,
},
["Blutansturm"] = {
256144,
292344,
},
["Tarnung bannen"] = {
256150,
256152,
256168,
},
["Stationärer Umkleider"] = {
256153,
256154,
256155,
256156,
},
["Drekal konfrontiert"] = {
256157,
},
["Fass tragen (Zandalari) mit Hinknien"] = {
256160,
},
["Loderndes Azerit"] = {
256163,
256493,
270882,
},
["Blendungspulver"] = {
256165,
291490,
1253884,
1253888,
},
["Klingenwache Tarkaj beschwören"] = {
256166,
},
["KI-Zauber - Wasser geben"] = {
256173,
},
["Freilassen..."] = {
256174,
258544,
408028,
},
["Verbände anbieten"] = {
256175,
},
["KI-Zauber - Bandagen geben"] = {
256176,
},
["KI-Zauber - Essen geben"] = {
256178,
},
["Bett anbieten"] = {
256179,
},
["KI-Zauber - Bett anbieten"] = {
256180,
},
["Einziehbarer Haken"] = {
256188,
},
["Des Toten letzter Krug"] = {
256190,
},
["Ziegenmilch"] = {
256192,
},
["Ziegenmilch im Schädelbecher"] = {
256195,
},
["~Leerenhände, kosmetisch"] = {
256197,
},
["Azeritgeschosse: Brand"] = {
256198,
},
["Azeritgeschosse: Explosiv"] = {
256199,
},
["Herzstoppergift"] = {
256200,
256211,
256474,
263116,
472895,
},
["Jetpack"] = {
256205,
322353,
326791,
326793,
329046,
329047,
448487,
},
["Explosivgeschosse"] = {
256207,
256227,
},
["Unsauberer Esser"] = {
256210,
},
["Fass abwerfen"] = {
256212,
},
["Fußbombenwerfer"] = {
256213,
256214,
269493,
269496,
},
["Massenmahlung - Flussknospe"] = {
256217,
},
["Massenmahlung - Sternmoos"] = {
256218,
},
["Massenmahlung - Akundas Biss"] = {
256219,
},
["Massenmahlung - Winterkuss"] = {
256220,
},
["Massenmahlung - Sirenenpollen"] = {
256221,
},
["Blöken"] = {
256222,
275569,
},
["Massenmahlung - Meeresstängel"] = {
256223,
},
["Kodex des stillen Gemüts"] = {
256229,
256230,
256232,
256233,
256234,
},
["Foliant des stillen Gemüts"] = {
256231,
256235,
256236,
256237,
},
["Dunkelmond-Karte des Krieges"] = {
256245,
256246,
278527,
},
["Graviertes Gefäß des Mystizismus"] = {
256247,
256248,
256249,
},
["Viridiumstab des Eifers"] = {
256253,
},
["Granatstab der Intuition"] = {
256254,
},
["Laribolstab des Eifers"] = {
256255,
256256,
256257,
},
["Scharlachdiamantstab der Intuition"] = {
256258,
256259,
256260,
},
["Verhexter Blick"] = {
256274,
},
["Vertrag: Prachtmeeradmiralität"] = {
256275,
256276,
256277,
256434,
},
["Vertrag: Der Glutorden"] = {
256278,
256279,
256280,
256451,
},
["Vertrag: Die Sturmwacht"] = {
256281,
256282,
256283,
256452,
},
["Vertrag: Zandalariimperium"] = {
256284,
256285,
256286,
256453,
},
["Vertrag: Talanjis Expedition"] = {
256287,
256288,
256289,
256455,
},
["Vertrag: Voldunai"] = {
256290,
256291,
256293,
256456,
},
["Vertrag: Tortollanische Sucher"] = {
256294,
256295,
256296,
256459,
},
["Vertrag: Champions von Azeroth"] = {
256297,
256298,
256299,
256460,
},
["Lana'thels blutiger Federkiel"] = {
256301,
},
["Vantusrune: Uldir"] = {
256302,
256303,
256304,
256305,
},
["Massenmahlung - Ankerkraut"] = {
256308,
},
["Gesundheitsschnitt"] = {
256309,
},
["Schriftrolle des Kenterns"] = {
256310,
},
["Dorniger Schlag"] = {
256314,
},
["Hir'eeks Zorn"] = {
256316,
256328,
256530,
256531,
256917,
},
["Instabile Trommel"] = {
256317,
256318,
256319,
},
["Gehärteter Bauch"] = {
256320,
256670,
},
["Rasieren"] = {
256323,
},
["Prüfen, ob Q48800 und Q49078 abgeschlossen sind"] = {
256326,
},
["Der Coup"] = {
256332,
256345,
279079,
279082,
},
["Spitzer Panzer"] = {
256339,
256340,
},
["In Blutlache"] = {
256341,
},
["Jo'chunga anstupsen"] = {
256348,
},
["Hir'eek reiten"] = {
256352,
256353,
},
["Große Dinofikation"] = {
256354,
},
["Boshaftes Zubeißen"] = {
256355,
392006,
444972,
465820,
},
["Haiwurf"] = {
256358,
256420,
256424,
256477,
256584,
},
["~Aufgabe abgeschlossen: Drink trinken"] = {
256360,
},
["Schlag mit Biss"] = {
256363,
},
["Auf rechtem Hai reiten"] = {
256368,
},
["~Hir'eek Diving Vehicle"] = {
256373,
},
["Geringe Dinofikation"] = {
256384,
},
["Die Tempelhöfe"] = {
256385,
256386,
},
["Verfluchter Huf"] = {
256387,
288502,
},
["Initialisierungssequenz"] = {
256388,
256397,
258029,
},
["Conversation: The Keepers' Keys"] = {
256392,
270489,
},
["Neuerschaffungsimpuls"] = {
256393,
256396,
},
["Lebensspendende Wurzeln"] = {
256398,
269902,
},
["Verdorrende Wurzeln"] = {
256399,
},
["Hir'eek reiten abbrechen"] = {
256400,
},
["Auf linkem Hai reiten"] = {
256402,
},
["Haitornado"] = {
256405,
256546,
},
["Schrecklicher Aberglaube"] = {
256407,
},
["Essenzwechsel"] = {
256408,
},
["Hai reiten"] = {
256410,
},
["Blutprobe"] = {
256411,
},
["Arsenalforschung"] = {
256413,
283318,
285243,
},
["~Check Player Possessed Aura (Hexxed Sight)~"] = {
256414,
},
["\"Testen\""] = {
256416,
},
["~Check Player Possessed Aura (Unnerving Howl)~"] = {
256417,
},
["~Check Player Possessed Aura (Pallid Glare)~"] = {
256418,
},
["~Check Player Possessed Aura (Cursed Hoof)~"] = {
256419,
},
["Sauroliskengift"] = {
256421,
},
["Stahlwaffenaufwertung"] = {
256433,
},
["Conversation: Singing"] = {
256435,
},
["Summon Shadow Trigger"] = {
256436,
},
["Habutu"] = {
256437,
},
["Zolani"] = {
256438,
},
["Verbinden"] = {
256440,
275684,
1234208,
1290665,
},
["Festgebunden"] = {
256441,
262096,
},
["Stahlrüstungsaufwertung"] = {
256449,
},
["Fesselschuss"] = {
256450,
256465,
262101,
},
["Stahlrüstung"] = {
256454,
264740,
},
["Flügelschlagen"] = {
256469,
},
["Trigger Golganneth Ability"] = {
256471,
},
["Blasrohr"] = {
256478,
},
["Kaulquappe erschrecken"] = {
256481,
},
["Frischer Fisch"] = {
256489,
256490,
256494,
256588,
256706,
},
["Fortbewegungsmittel nutzen (Seil)"] = {
256491,
},
["Blutschrecken"] = {
256497,
256548,
262171,
},
["Kyanitring"] = {
256501,
272230,
},
["Wuff-wuff"] = {
256506,
},
["Solsteinring"] = {
256507,
272226,
},
["Goldberyllring"] = {
256508,
272227,
},
["Kubilinring"] = {
256509,
272228,
},
["Bernsteinflammenring"] = {
256510,
256514,
256515,
},
["Eulenaugenring"] = {
256511,
256516,
256517,
},
["Gezeitenamethystring"] = {
256512,
256518,
256519,
},
["Königsquarzring"] = {
256513,
256520,
256521,
},
["Frederfall"] = {
256527,
256528,
},
["Gespräch: Verzögerungsaura"] = {
256533,
},
["Fallen auf Jo'chunga, Gespräch"] = {
256534,
},
["Vorgetäuschtes Kauern"] = {
256540,
256547,
256549,
},
["Ende allen Seins"] = {
256544,
314610,
1287477,
},
["Zappelhai"] = {
256550,
256551,
256552,
256553,
256555,
},
["Jo'Chunga anstupsen für Highlight"] = {
256554,
},
["Blutlache verlassen"] = {
256556,
},
["Jo'Chunga anstupsen, um Highlight zu entfernen"] = {
256557,
},
["Finished Gryphon Dummy"] = {
256558,
},
["Von Hir'eek gefressen"] = {
256560,
},
["Frostschocküberladung"] = {
256561,
},
["Hir'eek frisst das Opfer"] = {
256562,
},
["Blutsputum"] = {
256563,
},
["Greifenfahrzeug beschwören"] = {
256566,
256729,
},
["Death Fog Warning Visual"] = {
256570,
},
["In Spawned WMO"] = {
256571,
},
["Mal der Verdammten"] = {
256573,
350505,
350837,
351376,
},
["Schweinszylinder"] = {
256574,
},
["Schweinsbrille"] = {
256576,
},
["Seelenmahl"] = {
256577,
259147,
},
["Vorsichtig ablegen"] = {
256578,
348496,
},
["Ranishus Flucht"] = {
256580,
},
["Stampf!"] = {
256581,
441012,
448351,
472345,
1233454,
},
["Schweinsmütze"] = {
256582,
},
["reuseme"] = {
256596,
268707,
268727,
296744,
},
["Schweinegürtel"] = {
256598,
},
["Kernschuss"] = {
256600,
},
["_JKL - Favorites Auto Add Test"] = {
256602,
},
["Drustskeletthelm"] = {
256604,
},
["Knochenhaufen"] = {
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
1276357,
1276498,
1276502,
1276504,
1276506,
1276510,
1278748,
1278749,
1278994,
},
["~Kanone reiten"] = {
256609,
},
["Massensondierung von Monelit"] = {
256611,
},
["Massensondierung von Sturmsilber"] = {
256613,
},
["Schockstab"] = {
256615,
261688,
261794,
},
["Zahnbrecher"] = {
256616,
},
["Harpune der Sturmtakler"] = {
256617,
256618,
},
["Hauende Klaue"] = {
256619,
256620,
270120,
275085,
288517,
},
["Massensondierung von Platin"] = {
256622,
},
["Schlabberklopper"] = {
256627,
},
["Kaja ist in der Nähe"] = {
256628,
258378,
280395,
},
["Rakera beschwören"] = {
256630,
},
["Rakera ist in der Nähe"] = {
256631,
280396,
},
["Reanimierter Raptor"] = {
256633,
257525,
},
["~KI-Controller - Bedarf entfernen"] = {
256646,
},
["Loaverderbnis"] = {
256652,
},
["Jomubu nicht sehen"] = {
256654,
},
["Jomubu nicht sehen abbrechen"] = {
256655,
},
["Seelenfängertotem"] = {
256659,
256725,
},
["Seelenentzug anpingen"] = {
256662,
},
["Seelenlose Hülle"] = {
256665,
319435,
},
["Outrigger Harpoon Dummy"] = {
256669,
260493,
260494,
},
["Kenzou beschwören"] = {
256672,
},
["Hängendes Schwein"] = {
256677,
},
["Summon Tacha NOT USED"] = {
256680,
},
["Umi beschwören"] = {
256684,
},
["Tödlicher Solstein"] = {
256689,
},
["Vielseitiger Kyanit"] = {
256690,
},
["Kantiges Viridium"] = {
256691,
},
["Meisterlicher Kubilin"] = {
256692,
},
["Treibender Granat"] = {
256693,
},
["Vielseitiger Königsquarz"] = {
256695,
},
["Tödliche Bernsteinflamme"] = {
256696,
},
["Meisterlicher Gezeitenamethyst"] = {
256698,
},
["Spiegelndes Eulenauge"] = {
256699,
},
["Krakenauge der Stärke"] = {
256700,
},
["Krakenauge der Beweglichkeit"] = {
256701,
},
["Krakenauge der Intelligenz"] = {
256702,
},
["Fokus des Juwelenhammers"] = {
256703,
},
["Singender Stahl"] = {
256709,
},
["Brennendes Arsenal"] = {
256710,
265688,
},
["Go"] = {
256712,
},
["Move"] = {
256713,
},
["Uralte Vision"] = {
256714,
},
["Sonnenbrunnen (Leere)"] = {
256717,
256876,
256877,
},
["String-ID der Beschwörung anpingen"] = {
256721,
},
["Uralte Vision, Ketzer"] = {
256722,
},
["Conversation: Friends"] = {
256726,
},
["Ping String ID NOT USED"] = {
256727,
},
["Conversation: That's Mine!"] = {
256728,
},
["Phylakterium bergen"] = {
256733,
},
["Piken"] = {
256738,
279508,
292181,
292191,
292192,
294932,
326640,
326643,
326664,
},
["Rauer Lederharnisch"] = {
256739,
256790,
286019,
286021,
},
["Trommeln des Mahlstroms"] = {
256740,
256791,
},
["Fokussierkristall"] = {
256741,
256743,
256744,
256746,
256747,
461257,
},
["Schimmerschuppentauchanzug"] = {
256742,
256792,
},
["Schimmerschuppentauchhelm"] = {
256745,
256793,
},
["Raue Ledertreter"] = {
256748,
},
["Raue Lederweste"] = {
256749,
},
["Raue Lederstulpen"] = {
256750,
},
["Rauer Lederhelm"] = {
256751,
},
["Raue Ledergamaschen"] = {
256752,
},
["Schattenverschwinden"] = {
256753,
264928,
},
["Raue Lederschulterstücke"] = {
256754,
},
["Rauer Ledertaillenschutz"] = {
256755,
},
["Raue Lederarmschützer"] = {
256756,
},
["Schimmerschuppenarmschützer"] = {
256757,
},
["Schimmerschuppentaillenschutz"] = {
256758,
},
["Schimmerschuppenschulterstücke"] = {
256759,
},
["Schimmerschuppengamaschen"] = {
256760,
},
["Schimmerschuppenhelm"] = {
256761,
},
["Schimmerschuppenstulpen"] = {
256762,
},
["Schimmerschuppenweste"] = {
256763,
},
["Schimmerschuppentreter"] = {
256764,
},
["Gehärtete Sturmstiefel"] = {
256765,
},
["Machtgetränkte Sturmstiefel"] = {
256766,
},
["Verzierte Sturmstiefel"] = {
256767,
},
["Gehärtete Sturmgamaschen"] = {
256768,
},
["Machtgetränkte Sturmgamaschen"] = {
256769,
},
["Verzierte Sturmgamaschen"] = {
256770,
},
["Nebelschuppenstiefel"] = {
256771,
},
["Machtgetränkte Nebelschuppenstiefel"] = {
256772,
},
["Verzierte Nebelschuppenstiefel"] = {
256773,
},
["Nebelschuppengamaschen"] = {
256774,
},
["Machtgetränkte Nebelschuppengamaschen"] = {
256775,
},
["Verzierte Nebelschuppengamaschen"] = {
256776,
},
["Schimmerschuppenschläger"] = {
256777,
},
["Rauer Ledercestus"] = {
256778,
},
["Nebelschuppenschlagring"] = {
256779,
256780,
256781,
},
["Gehärteter Sturmschlagring"] = {
256782,
256783,
256784,
},
["Konstrukt bedienen"] = {
256785,
272690,
},
["Doppelbogen der Küste"] = {
256787,
256788,
256789,
},
["Geschwungene Diamantahle"] = {
256794,
},
["Gespräch: Entdeckung"] = {
256795,
},
["Tod anpingen"] = {
256797,
},
["Überleben 8 - Flankenangriff"] = {
256802,
},
["Schattenerscheinen (Sehr langsam)"] = {
256808,
},
["Enthüllender Blick"] = {
256811,
370223,
370754,
371042,
397215,
},
["Fass mit ätzendem Grog"] = {
256813,
},
["Mal des Pantheons"] = {
256814,
257233,
},
["Mal von Aggramar"] = {
256815,
},
["Himmlisches Bollwerk"] = {
256816,
},
["Mal von Aman'thul"] = {
256817,
},
["Hauch von Erleuchtung"] = {
256818,
},
["Mal von Golganneth"] = {
256819,
256821,
},
["Wütender Sturm"] = {
256820,
257286,
358041,
358049,
1235623,
1235625,
1235635,
1235638,
1235641,
1270809,
1296649,
},
["Mal von Eonar"] = {
256822,
256824,
},
["Smaragdblüte"] = {
256823,
257442,
257503,
355913,
355916,
365261,
367979,
373766,
},
["Mal von Khaz'goroth"] = {
256825,
},
["Flamme des Weltenschmieders"] = {
256826,
257244,
},
["Mal von Norgannon"] = {
256827,
},
["Sturm des Wissens"] = {
256828,
},
["Blick des Pantheons"] = {
256829,
},
["Pfad der Titanen"] = {
256830,
},
["Aggramars Seelenstärke"] = {
256831,
},
["Aman'thuls Pracht"] = {
256832,
},
["Golganneths donnernde Wut"] = {
256833,
257430,
257671,
},
["Eonars tiefgrüne Umarmung"] = {
256834,
257470,
257471,
257472,
257473,
257474,
257475,
},
["Khaz'goroths Schmiedeschlag"] = {
256835,
},
["Norgannons Befehl"] = {
256836,
},
["Keula verlassen"] = {
256837,
},
["Golem: Geist beschwören"] = {
256841,
},
["~Bedürfnis zuordnen"] = {
256843,
},
["Golem: Geisterbeschwörung zur Bedrohungsliste"] = {
256845,
},
["Blattschuss"] = {
256846,
},
["Jo'chunga reitet mit"] = {
256847,
},
["Resauration"] = {
256849,
256850,
},
["Hinunterfallen"] = {
256852,
},
["Neutrale Einsatztafel"] = {
256856,
},
["Jo'chunga zum Erscheinen anpingen"] = {
256858,
},
["Golem beleben"] = {
256859,
256860,
286256,
},
["Jo'chunga erscheint auf Hir'eek"] = {
256861,
},
["Keulas Ruf"] = {
256862,
},
["Sicherer Fahrzeugfall"] = {
256863,
},
["Zermürbender Blitz"] = {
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
["Eisenhinterhalt"] = {
256866,
257270,
},
["Schlagkräftig"] = {
256867,
273681,
381885,
},
["Zermürbende Salve"] = {
256871,
265876,
},
["Seelenfluch"] = {
256874,
},
["Kauernder Flüchtling"] = {
256883,
},
["Runenmal"] = {
256885,
256887,
264104,
264105,
354926,
354927,
354928,
357046,
1224801,
1224842,
1224845,
1225787,
1225792,
1225796,
1268925,
},
["Schriftrolle der Verschollenen"] = {
256886,
},
["Schlemmen"] = {
256888,
273717,
396959,
417308,
1217217,
},
["Hungernde Seele beschwören"] = {
256891,
},
["Hungernde Seele"] = {
256894,
},
["Klammernde Kiefer"] = {
256897,
256928,
},
["Todeshüterin Chala beschwören"] = {
256898,
},
["Helm halten"] = {
256902,
257943,
290261,
359486,
},
["Kisten werfen"] = {
256911,
256967,
},
["Dornige Klinge"] = {
256913,
256914,
},
["Hammerhai"] = {
256918,
},
["Runenverzierte Klinge"] = {
256921,
256922,
},
["Sägezahnhai"] = {
256923,
},
["Dornhund beschwören"] = {
256930,
},
["Boss Tak beschwören"] = {
256933,
},
["Boss Tak ist in der Nähe"] = {
256934,
},
["Notizen machen"] = {
256935,
298877,
314224,
315292,
343476,
422585,
422586,
422587,
422591,
422593,
422670,
422671,
422672,
422787,
422788,
422789,
422790,
422791,
422792,
473322,
473325,
474260,
474672,
},
["Dornenwache beschwören"] = {
256936,
},
["Krolusk füttern"] = {
256943,
},
["Pantheon Intro Movie"] = {
256945,
},
["~Void Boss Dissolve In~"] = {
256946,
},
["Räumlicher Riss"] = {
256948,
257034,
257040,
1247312,
1297867,
},
["Verrottende Berührung"] = {
256951,
265881,
318312,
339046,
},
["Glutflamme"] = {
256953,
256955,
257016,
},
["Bad Voodoo - Dummy"] = {
256956,
},
["Wasserdichter Schild"] = {
256957,
257069,
},
["Modernder Verfall"] = {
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
["Dornensperrfeuer"] = {
256962,
256964,
256965,
265760,
265761,
},
["Schriftrolle des Tiefkühlens"] = {
256966,
},
["Schriftrolle der Beflügelung"] = {
256968,
},
["Meister der Tiere stirbt"] = {
256972,
},
["Tier stirbt"] = {
256974,
},
["Gebändigte Seele tragen"] = {
256975,
},
["Pulverschuss"] = {
256979,
274830,
},
["Verängstigtes Stampfen"] = {
256981,
256983,
256991,
256992,
256995,
256996,
262606,
},
["Ladung sammeln"] = {
256985,
},
["Seele wiederhergestellt"] = {
256987,
},
["Spirit Cosmetic Spell with Hover Lower Body"] = {
256988,
},
["Sprungansturmslandung"] = {
256989,
},
["Hau ruck!"] = {
257000,
257001,
257002,
257003,
257039,
257041,
257067,
257087,
257089,
257098,
},
["Weinende Seele"] = {
257010,
265878,
},
["Cosmetic Dead Hanging"] = {
257012,
},
["Splitterstachel"] = {
257015,
257017,
257020,
265757,
265758,
265759,
},
["Cosmetic Dead Hanging While Kneeling"] = {
257018,
},
["Cosmetic Dead Drowned (Drowned Frozen) (DNT)"] = {
257022,
},
["Schreckensmal"] = {
257024,
257026,
265879,
265880,
},
["~Inselinitialisierung"] = {
257025,
},
["Luntenzünder"] = {
257028,
257033,
258634,
259273,
271839,
271840,
},
["Cosmetic Dead While Chanting"] = {
257029,
},
["Schwelender Schrecken"] = {
257030,
265882,
1251813,
},
["Ruf des Schreckens"] = {
257032,
},
["Magen herausschneiden"] = {
257035,
},
["Speckiger Ansturm"] = {
257037,
257038,
},
["Wilde Bindung"] = {
257042,
257043,
},
["Regen des Verfalls"] = {
257046,
257047,
257051,
257060,
257061,
},
["Jähzorniges Hacken"] = {
257054,
},
["Larry Bug Test"] = {
257057,
},
["Verfallender Boden"] = {
257065,
},
["Bewaffnung"] = {
257068,
262327,
263052,
263053,
},
["Die Schwachen beherrschen"] = {
257070,
257072,
},
["Dagger Foot Cosmetic"] = {
257071,
},
["Stachelgoliath beschwören"] = {
257085,
},
["Eins überziehen"] = {
257088,
},
["Widerwärtiger Gestank"] = {
257090,
257094,
},
["Gischtvernebelte Leinensandalen"] = {
257095,
},
["Gischtvernebelte Leinenfäustlinge"] = {
257096,
},
["Gischtvernebelte Leinenkapuze"] = {
257097,
},
["Gischtvernebelte Leinenhosen"] = {
257099,
},
["Spaltender Klatscher"] = {
257100,
},
["Gischtvernebelte Leinenschiftung"] = {
257101,
},
["Gischtvernebelter Leinengürtel"] = {
257102,
},
["Gischtvernebelte Leinenarmschienen"] = {
257103,
},
["Gischtvernebelte Leinenrobe"] = {
257104,
},
["Gischtvernebelter Leinenumhang"] = {
257107,
},
["Bestickter Tiefseeumhang"] = {
257114,
257115,
257116,
},
["Glückszahl Sieben"] = {
257117,
},
["Bestickte Tiefseehandschuhe"] = {
257118,
},
["Machtgetränkte Tiefseehandschuhe"] = {
257120,
},
["Verzierte Tiefseehandschuhe"] = {
257121,
},
["Bestickte Tiefseebundhosen"] = {
257122,
},
["Machtgetränkte Tiefseebundhosen"] = {
257123,
},
["Verzierte Tiefseebundhosen"] = {
257124,
},
["Tiefseebeutel"] = {
257125,
257126,
257127,
},
["Bestickter Tiefseebeutel"] = {
257128,
257129,
257130,
},
["Schlachtflagge: Geist der Freiheit"] = {
257131,
257132,
257133,
274827,
},
["Schlachtflagge: Phalanxverteidigung"] = {
257134,
257135,
257136,
274836,
},
["Schlachtflagge: Ansporn"] = {
257137,
257138,
257139,
},
["REUSE ME (DNT)"] = {
257140,
282541,
282721,
283036,
283037,
283096,
290660,
},
["Pet - Hot Air Balloon (DNT)"] = {
257141,
},
["Ma'n bisschen Mojo"] = {
257142,
},
["Irdener Halt"] = {
257143,
275821,
387657,
},
["Leder sammeln"] = {
257146,
257147,
257148,
},
["Schuppen sammeln"] = {
257149,
257150,
257151,
},
["Knochen sammeln"] = {
257152,
257153,
257154,
},
["Kürschnertechnik: Leder sammeln (Rang 1)"] = {
257155,
},
["Kürschnertechnik: Leder sammeln (Rang 2)"] = {
257158,
},
["Kürschnertechnik: Leder sammeln (Rang 3)"] = {
257159,
},
["Kürschnertechnik: Knochen sammeln (Rang 1)"] = {
257162,
},
["Kürschnertechnik: Knochen sammeln (Rang 2)"] = {
257163,
},
["Kürschnertechnik: Knochen sammeln (Rang 3)"] = {
257164,
},
["Kürschnertechnik: Schuppen sammeln (Rang 1)"] = {
257165,
},
["Kürschnertechnik: Schuppen sammeln (Rang 2)"] = {
257166,
},
["Kürschnertechnik: Schuppen sammeln (Rang 3)"] = {
257167,
},
["Verfluchter Schnitt"] = {
257168,
},
["Wildes Sturmgewitter"] = {
257170,
275775,
},
["Update Phase Shift and Zone Auras and Despawn Summons"] = {
257177,
},
["Reittier ist tot"] = {
257180,
},
["Holzfällerwächter beschwören"] = {
257194,
257198,
281891,
281892,
},
["Geladene Explosionen"] = {
257197,
},
["Lavakernbombe"] = {
257199,
257201,
257202,
257211,
},
["Schmutziges Pferdekostüm"] = {
257204,
257205,
},
["Heilige Einäscherung"] = {
257206,
},
["Klabauti beschwören"] = {
257207,
},
["Check if all quests are accepted (DNT)"] = {
257210,
},
["Khaz'goroths Energieleiste"] = {
257213,
},
["Titanenschmieden"] = {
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
["Titanengeschmiedet"] = {
257215,
},
["Scheuchen"] = {
257217,
279313,
295626,
1219657,
1262675,
},
["Tasche"] = {
257219,
},
["Sturzflugansturm"] = {
257221,
257222,
257224,
},
["Gezackte Fangzähne"] = {
257223,
260455,
314870,
314871,
},
["Dornige Klaue"] = {
257225,
264140,
277395,
},
["Zeecha ist tot"] = {
257227,
257245,
},
["Dornige Explosion"] = {
257228,
},
["Macht ihn nieder!"] = {
257229,
257230,
},
["Ausbrechende Flammen"] = {
257236,
257239,
257485,
381476,
},
["Norgannons Feuerball"] = {
257241,
},
["Norgannons Frostblitz"] = {
257242,
},
["Norgannons arkane Geschosse"] = {
257243,
},
["Talanji läuft weg"] = {
257248,
257249,
},
["Dornenpelz"] = {
257250,
257251,
278173,
278174,
417868,
},
["Play Chapter 1 Movie (DNT)"] = {
257255,
},
["Wirbelwindsäbel"] = {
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
["Schreckensgebrüll"] = {
257275,
325549,
1252406,
1305775,
},
["Zerschlagen"] = {
257279,
},
["Hunter Focus -40%"] = {
257280,
},
["Geheimnisvolles Flüstern"] = {
257290,
},
["Ara füttern"] = {
257294,
},
["Wolf frisst"] = {
257295,
},
["Gequälter Zorn"] = {
257296,
},
["Dornformen"] = {
257297,
272285,
},
["Aimed Sjot"] = {
257311,
257312,
},
["Schwarzpulverbombe"] = {
257314,
257315,
},
["Über die Planke!"] = {
257316,
},
["Zardrax' Griff"] = {
257319,
},
["~Die Dazar'ai abgeschlossen"] = {
257323,
},
["Blutschmettern"] = {
257326,
},
["Erweckte Essenz"] = {
257327,
},
["Seelenwache"] = {
257328,
274458,
274459,
314797,
},
["Ihr wurdet gewarnt"] = {
257329,
257331,
257335,
262038,
},
["Schockende Klaue"] = {
257333,
257337,
267551,
275102,
1217294,
1217295,
1217296,
},
["Reh frisst"] = {
257341,
},
["Unerschrockener Schlag"] = {
257345,
},
["Dorniger Ausbruch"] = {
257351,
},
["Seelenschmutz"] = {
257359,
},
["none"] = {
257368,
},
["Seelenschmutzsalve"] = {
257385,
},
["Geschlossen"] = {
257386,
},
["~Bogen halten, Status"] = {
257389,
},
["Verrottender Boden"] = {
257390,
257393,
277649,
277650,
},
["Spitzes Schmettern"] = {
257396,
},
["Heilbalsam"] = {
257397,
},
["Golemzorn"] = {
257400,
257401,
},
["Gezinkte Würfel: Alle Mann!"] = {
257402,
},
["Haken verschwinden lassen"] = {
257406,
257439,
},
["Brutale Rückhand"] = {
257412,
257426,
},
["Jetpackflammen"] = {
257416,
448491,
1219172,
},
["Dorniger Wurfspeer"] = {
257429,
},
["Alle Mann!"] = {
257435,
},
["Umklammerung der Verdammten"] = {
257438,
323827,
},
["Sethrak - Bewachen"] = {
257441,
},
["Ateenas Rache"] = {
257443,
257445,
},
["Tiefgrüne Umarmung"] = {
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
["Jocastas Rache"] = {
257447,
257449,
},
["Am Haken"] = {
257452,
257459,
269032,
321768,
371314,
374184,
},
["Frackingtotem"] = {
257455,
257480,
257481,
258475,
268204,
268206,
},
["Pterrordax befreit"] = {
257456,
},
["Fischgräten werfen"] = {
257457,
},
["Gezinkte Würfel: Kriegsgaleere"] = {
257458,
},
["Feurige Trümmer"] = {
257460,
347935,
},
["Sethrak - Kampfbereit, Boss"] = {
257463,
},
["Pterrordaxjunges beschwören"] = {
257466,
},
["Seelenstarren"] = {
257467,
257468,
257489,
},
["Edelstein ermächtigen"] = {
257469,
257486,
257487,
},
["Verkrusteter Panzer"] = {
257477,
},
["Geladener Speerwurf"] = {
257490,
257492,
257493,
},
["Schwertwasserwirbel"] = {
257491,
257494,
},
["Blasenbarriere"] = {
257496,
},
["Waldwächter"] = {
257499,
1217474,
1217484,
},
["Großes Heulen"] = {
257502,
},
["Cosmetic - WASit02 and Fish Breakable"] = {
257507,
280186,
},
["Rakjani freilassen"] = {
257509,
266203,
},
["Unterwerfung des Himmelsrufers"] = {
257512,
},
["Alle Knochenhaufen finden"] = {
257513,
},
["Ruhelose Knochen"] = {
257515,
},
["Verdorbener Schlag"] = {
257518,
257519,
},
["Fressender Hase"] = {
257529,
},
["Norgannons heilige Pein"] = {
257532,
},
["Norgannons Wut"] = {
257533,
},
["Norgannons Schattenblitz"] = {
257534,
},
["Stacheleberfalle"] = {
257539,
},
["Gezackter Schnitt"] = {
257543,
257544,
},
["Cosmetic - Boar Eating"] = {
257545,
},
["Nachkommen von Rakjan beschwören"] = {
257547,
},
["Tödliches Heulen"] = {
257548,
358635,
},
["Felsiger Schlag"] = {
257549,
},
["Client Scene Start"] = {
257550,
264095,
264346,
},
["Client Scene Aura Cancel"] = {
257551,
},
["Irdener Schlag"] = {
257552,
352671,
420125,
},
["Wirbelnder Stein"] = {
257553,
},
["Zuhauen"] = {
257556,
},
["[NOT USED] Summon Hatchling (Orange)"] = {
257557,
},
["[NOT USED] Summon Black Hatchling"] = {
257560,
},
["[NOT USED] Summon Hatchling (Brown)"] = {
257562,
},
["Tainted Guardian Idle (DNT)"] = {
257566,
},
["Kosmetische Aura"] = {
257568,
},
["Skeletttod"] = {
257569,
257573,
257574,
257576,
},
["Add All Players in 300 yards to Tap List (Dead or Alive)"] = {
257581,
},
["Wütender Blick"] = {
257582,
271526,
},
["Die Flucht von Argus"] = {
257586,
},
["Entscheidung des Triumvirats"] = {
257587,
},
["Windläufers Sicht"] = {
257589,
},
["Irdene Belebung"] = {
257590,
257592,
},
["Geschenk der Krone"] = {
257591,
},
["Erdwüter rufen"] = {
257593,
},
["Erdwüter erschaffen"] = {
257595,
},
["Azeritinfusion"] = {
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
["Pterrordax gerettet"] = {
257599,
},
["Perculias seltsamer Papagei"] = {
257603,
},
["Chauds Streitwagen"] = {
257604,
},
["Argus' Beschwörung"] = {
257605,
},
["Argus' Abgang"] = {
257606,
},
["Emporstoßen"] = {
257608,
257612,
257615,
257617,
259717,
259718,
259720,
268070,
270438,
272511,
272756,
273615,
274213,
280568,
396286,
396288,
408092,
410295,
410296,
410297,
410298,
431620,
1219253,
1219254,
1219255,
1219257,
1306008,
1306011,
1306015,
1306052,
1306329,
},
["Heimsuchender Ausstoß"] = {
257610,
257611,
257613,
257614,
257643,
},
["Gekonnte Schüsse"] = {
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
["Hexendoktor hat gesprochen"] = {
257623,
},
["Irdenes Zerschlagen"] = {
257629,
},
["Staubausstoß"] = {
257640,
},
["Beschwörungen anpingen: Rakjans Bombenlauf beenden"] = {
257646,
},
["Wilder Haken"] = {
257647,
293580,
341349,
},
["Grog fallen lassen"] = {
257648,
257699,
},
["Erstickender Rauch"] = {
257651,
},
["Geerdete Wut"] = {
257659,
257660,
257661,
},
["Fahrzeug von Rakjan dem Ungebrochenen beschwören"] = {
257668,
},
["~Zerbrechbarer WAHammer 01"] = {
257669,
390427,
},
["G'huuns Zorn"] = {
257670,
},
["Larry Test Heal"] = {
257672,
},
["Schleime erschaffen"] = {
257681,
376463,
},
["~Schleimerzeuger anpingen"] = {
257682,
},
["Tikimaske"] = {
257685,
277065,
},
["~Venriks Kauern-Emote sehen"] = {
257686,
},
["~Venriks Kauern-Emote"] = {
257687,
},
["Tikiinferno"] = {
257689,
257692,
258421,
279247,
279249,
},
["SymbolA"] = {
257695,
},
["SymbolB"] = {
257696,
},
["SymbolC"] = {
257697,
},
["Hat Humpen mit ätzendem Grog fallen gelassen"] = {
257698,
},
["Nach Atal'Dazar teleportieren"] = {
257700,
},
["Nach Freihafen teleportieren"] = {
257701,
},
["Dissertationsseiten zu Eberhauern"] = {
257706,
},
["Ätzender Grogspritzer"] = {
257708,
},
["8.0 Blacksmithing"] = {
257709,
},
["8.0 Blacksmithing - Teach"] = {
257710,
},
["Zeremonielle Knochensäge"] = {
257715,
},
["Uralter runengebundener Foliant"] = {
257716,
},
["Ausweidungssichel"] = {
257717,
},
["Gezackte Klinge der Drust"] = {
257718,
},
["Ritualfetisch"] = {
257719,
},
["Vase von Akun'Jar"] = {
257720,
},
["Urne des Übergangs"] = {
257721,
},
["Götze von Rezan"] = {
257722,
},
["Hochapothekerkapuze"] = {
257723,
},
["Voodoomaske von Bwonsamdi"] = {
257724,
},
["Den Schleier durchbrech'n"] = {
257731,
},
["Raouls \"Notvorrat\""] = {
257734,
},
["Unter den Tisch"] = {
257735,
},
["Donnernde Sturmböe"] = {
257736,
257737,
},
["Blinde Wut"] = {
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
["Greifschuss"] = {
257745,
257746,
261222,
261233,
},
["Geliehene S.E.L.F.I.E.-Kamera"] = {
257750,
262333,
},
["Diplomatie: Amani"] = {
257758,
},
["Phiole mit wildem Mojo"] = {
257770,
},
["~Wicker Man Idle~"] = {
257771,
},
["Seuchenschritt"] = {
257774,
257775,
},
["Verkrüppelnde Klinge"] = {
257777,
},
["Gespensterstoß"] = {
257778,
257781,
},
["Diplomatie: Sandwüter"] = {
257779,
},
["Es wird hässlich"] = {
257780,
},
["Mojo des Gespensterstoßes"] = {
257782,
},
["Blitzende Dolche"] = {
257785,
263019,
263020,
265503,
},
["Arena von Freihafen, persönliche Phase"] = {
257786,
},
["Heulende Furcht"] = {
257791,
422959,
449455,
},
["Disabled Portal Visual"] = {
257792,
},
["Bootsfahrt, Troll beschwören"] = {
257794,
},
["Vampirisches Gebräu"] = {
257798,
},
["Schwertwasserornat"] = {
257800,
},
["Despawn Freehold Arena Personal Phase"] = {
257801,
},
["Giftiger Kiefer"] = {
257804,
257805,
},
["Azshara"] = {
257809,
},
["Boot vorbereiten"] = {
257811,
},
["Gefangenen freilassen"] = {
257814,
265644,
326925,
1259069,
1264901,
},
["Piratenpakt"] = {
257821,
},
["[DNT] Summon Ungo"] = {
257822,
},
["[DNT] Despawn Cauldron + WD"] = {
257824,
},
["[DNT] Summon Cauldron"] = {
257825,
257838,
257844,
},
["Motivierender Schrei"] = {
257827,
273633,
},
["~Beutearena, Runde 1 Intro"] = {
257830,
282337,
282338,
282339,
282340,
282341,
282342,
},
["Greifen..."] = {
257831,
},
["Quiek!"] = {
257832,
},
["Worshipper Empower (DNT)"] = {
257836,
},
["Losbinden"] = {
257837,
413109,
},
["[DNT] Summon Iri"] = {
257839,
},
["General Trigger - 132 - Self"] = {
257843,
},
["[DNT] Summon Kor"] = {
257845,
},
["~Beutearena, Runde 2 Intro"] = {
257850,
},
["~Permanent Feign Death (Sleep Anim Kit + Stun) (No Movement)"] = {
257852,
},
["Hexenkanalisierung"] = {
257853,
262055,
266050,
},
["Sargeras' Wut"] = {
257869,
},
["Bootsphase"] = {
257873,
},
["Skelette erzürnen"] = {
257874,
},
["Nichtsnutziger, dreckiger, niederträchtiger Süßigkeitendieb!"] = {
257875,
},
["~Beutearena, Runde 4 Intro"] = {
257876,
},
["Tapferer Stoß"] = {
257878,
322281,
},
["Wasserausbruch"] = {
257882,
257883,
257884,
395167,
395168,
395169,
},
["Salzige Lache"] = {
257886,
279959,
},
["~Breakable WAHammer 01"] = {
257888,
},
["Fluchtgreif beschwören"] = {
257897,
},
["Schmerzhafte Motivation"] = {
257899,
},
["Panzerpraller"] = {
257900,
257901,
257902,
257904,
257905,
257906,
},
["Geölte Klinge"] = {
257908,
1214712,
},
["Entfesselte Wut"] = {
257911,
284883,
297925,
297929,
297931,
297936,
1240025,
1240027,
},
["Geist der Mutter"] = {
257912,
},
["Bildnis zerstören"] = {
257913,
1257871,
1257903,
},
["Schwein aufsammeln"] = {
257915,
257917,
},
["Tapfere Verteidigung"] = {
257916,
},
["Urne der Stimmen"] = {
257918,
277739,
277740,
},
["Teufelsfackel"] = {
257920,
257921,
},
["~Breakable WAScrubbing 01"] = {
257925,
314020,
},
["Sargeras' Furcht"] = {
257931,
258739,
},
["~Harlan, Würfel, Bossflüstern 01"] = {
257934,
},
["~Harlan, Würfel, Bossflüstern 02"] = {
257935,
},
["Ruf der Matriarchin"] = {
257936,
257951,
261467,
261475,
},
["~Harlan, Würfel, Bossflüstern 03"] = {
257937,
},
["~Harlan, Würfel, Bossflüstern 04"] = {
257940,
},
["Jagdfieber"] = {
257944,
257946,
312365,
1265051,
},
["Kill Credit: Voice"] = {
257953,
},
["Kill Credit: Eyes"] = {
257954,
},
["Fel Reaver Hover"] = {
257955,
},
["Tikimaske (Zandalari)"] = {
257957,
258061,
},
["Ketten von Sargeras"] = {
257961,
},
["Urteil des Sargeras"] = {
257966,
257987,
258088,
},
["Death Titan Floating in Space Visual"] = {
257967,
},
["Hydrieren"] = {
257982,
431683,
1279690,
1280336,
1283404,
},
["Vereiteln"] = {
257988,
},
["Leder erschaffen"] = {
257993,
},
["Kettenrüstung erschaffen"] = {
257994,
},
["Plattenrüstung erschaffen"] = {
257995,
},
["Zuvembidunst"] = {
257998,
259060,
},
["Zum Sonnenbrunnenportal teleportieren"] = {
257999,
},
["Zerschmetterte Bande"] = {
258000,
},
["Pfützen suchen"] = {
258002,
},
["Blutrote Lache"] = {
258003,
258004,
294667,
294669,
},
["Fury Subsides"] = {
258006,
},
["Apokalypsemodul"] = {
258007,
258206,
258207,
},
["Fahrstuhlaudio"] = {
258008,
},
["Tiefen durchgraben"] = {
258009,
258010,
258011,
},
["Bootsfahrt, Skeletttroll beschwören"] = {
258019,
},
["Lichtgeschmiedeter Teufelszermalmer"] = {
258022,
},
["Eiterschwingennest zerfällt"] = {
258023,
},
["Kollektive Bestrafung"] = {
258026,
258027,
258782,
258783,
},
["Doug Test - Undesaturate Aura"] = {
258028,
},
["Apokalypsezone"] = {
258030,
258034,
258035,
},
["AI Whisper Points 0 @ Target"] = {
258031,
314967,
},
["Energy Fill [DNT]"] = {
258032,
265249,
276280,
},
["Energy Drain [DNT]"] = {
258033,
265250,
274558,
274561,
},
["Apokalypseimpuls"] = {
258037,
258038,
},
["Todessense"] = {
258039,
},
["Argus P1 Energy Controller"] = {
258041,
},
["Argus P2 Energy Controller"] = {
258042,
},
["Berstende Seele"] = {
258043,
},
["Argus P4 Energy Controller"] = {
258044,
},
["Blood Troll Dive (DNT)"] = {
258048,
},
["Bootsfahrt, Fledermausreiter beschwören"] = {
258049,
},
["Hübschifiziert"] = {
258053,
},
["Salzwasserwirbel"] = {
258054,
},
["~Aalaggro anpingen"] = {
258056,
},
["Kill Credit: Zul"] = {
258057,
},
["Donnerhuf des Hochbergs"] = {
258060,
},
["Hanzabus Mojofetisch"] = {
258062,
},
["Ein Tribut für den Tod"] = {
258063,
},
["Bootsfahrt, Talanji beschwören"] = {
258064,
},
["Talanjis Zorn"] = {
258066,
},
["Trigger Talanji Death Beam (DNT)"] = {
258067,
},
["Sargeras' Blick"] = {
258068,
},
["Wut schwindet"] = {
258069,
},
["Juckender Biss"] = {
258075,
260016,
},
["Bildnisstrahl"] = {
258077,
},
["Schauderhaftes Brüllen"] = {
258078,
259854,
},
["Heftiges Zubeißen"] = {
258079,
326909,
},
["Cosmetic - Ready Thrown Anim Kit"] = {
258081,
},
["Mythic P1 Cleanup"] = {
258083,
},
["Gespräch: Geheilt"] = {
258091,
},
["Feuermojo"] = {
258092,
},
["Vol'jambas Atem"] = {
258094,
},
["Augen von Vol'jamba"] = {
258097,
258799,
},
["Todesspirale"] = {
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
["Argus Mythic Transform"] = {
258104,
},
["Vol'jambas Auge"] = {
258105,
258106,
258109,
},
["Leere Kapsel"] = {
258122,
},
["Detonationswarnung"] = {
258123,
},
["~Effigy Knockback Event~"] = {
258127,
},
["8FX-Freudenfeuer (mit Ton)"] = {
258131,
},
["Peitscherangriff"] = {
258132,
},
["Dunkelschritt"] = {
258133,
389424,
391642,
420886,
1286169,
1286173,
},
["Behelfsmäßige Klinge"] = {
258134,
},
["Entziehender Griff"] = {
258136,
258137,
258140,
},
["Sandstoß"] = {
258138,
281318,
},
["Meereswasserblitz"] = {
258142,
},
["Phase Prereq - Helena's House"] = {
258145,
},
["Salzschlag"] = {
258150,
271046,
},
["Wässrige Kuppel"] = {
258153,
},
["Taz'dingo!"] = {
258154,
265319,
},
["Pencil In Ear - Gnome - Cosmetic"] = {
258161,
},
["Gespräch: Wagen bereit"] = {
258163,
},
["Bebsand"] = {
258169,
258170,
258171,
258173,
258174,
},
["Schotternova"] = {
258175,
258196,
258211,
},
["Blood Troll Missile (DNT)"] = {
258176,
},
["Grit Nova"] = {
258178,
},
["Zwillingsäxte"] = {
258183,
258184,
265323,
265324,
265332,
265341,
},
["~Zauber auslösen"] = {
258185,
},
["Schmetterndes Spalten"] = {
258186,
},
["Erdfraktur"] = {
258188,
},
["Zorn des Phönix"] = {
258189,
258191,
260427,
},
["Hut der Eisenfluträuber"] = {
258192,
},
["Generisch - Dämonenerschaffer, volle Heilung"] = {
258193,
},
["Credit - Cyril White"] = {
258198,
},
["Pfählstacheln"] = {
258200,
258201,
258204,
277415,
},
["Geröll"] = {
258202,
},
["Landmine"] = {
258210,
305083,
},
["Zu Hir'eek springen"] = {
258213,
258217,
259111,
},
["Zala'mar spricht - 01"] = {
258214,
},
["Saft werfen"] = {
258223,
},
["Mine werfen"] = {
258224,
258305,
285356,
472633,
},
["Gipfelzauberschutz"] = {
258225,
},
["Beschwerter Handschuh"] = {
258230,
},
["Betäubungsstachelpfeil"] = {
258235,
258236,
259226,
261567,
},
["Steinrausch"] = {
258237,
},
["Zala'mar spricht - 02"] = {
258238,
},
["Digging Through The Past - Deliver Book Credit"] = {
258239,
},
["Breakable WAHammer 01"] = {
258240,
260439,
},
["Hierher, Junge!"] = {
258242,
259592,
},
["combat test"] = {
258243,
},
["Zala'mar spricht - 03"] = {
258244,
},
["Besudelten Wächter unterwerfen"] = {
258246,
},
["Sitzt"] = {
258247,
466036,
1214251,
1215874,
},
["KI-Zauber - Waffe: Schwerter geben"] = {
258248,
},
["KI-Zauber - Helm geben"] = {
258251,
},
["KI-Zauber - Banner geben"] = {
258253,
},
["Schlüsselträger"] = {
258254,
},
["Ausbruch übler Verderbnis"] = {
258255,
},
["Quest Credit - The Sea Shrine - Investigate"] = {
258263,
},
["Nisha ist in der Nähe"] = {
258265,
309504,
},
["Nisha Guardian Spawn - Equipment Check"] = {
258267,
},
["Hat Schwerter"] = {
258271,
},
["Pistol Shot - Kul Tiran Axe Spell Visual"] = {
258274,
},
["Hat Stab"] = {
258275,
},
["Has Scythe"] = {
258276,
},
["Hat Helm"] = {
258277,
},
["Zähflüssige Stachelabwehr"] = {
258278,
},
["Hat Banner"] = {
258279,
},
["Klein Tika beschwören"] = {
258280,
274202,
},
["Nishawächter - Helm"] = {
258281,
},
["~Beschwörung aufrechterhalten - Klein Tika"] = {
258282,
},
["~Raptorenbaby anpingen - Quest abgeschlossen"] = {
258283,
},
["Nishawächter - Banner"] = {
258284,
},
["Phase Prereq - Tea Party"] = {
258286,
},
["KI-Zauber - Waffe geben: Stab"] = {
258287,
},
["AI Cast - Give Weapon: Sethrak Scythe"] = {
258289,
},
["Kill Credit (DNT)"] = {
258293,
1288339,
258294,
258307,
264807,
268043,
288122,
288123,
288287,
289210,
289938,
320090,
321013,
321341,
321668,
323023,
324465,
324491,
331681,
332813,
332925,
333328,
334085,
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
["NICHT INS GESICHT"] = {
258295,
258296,
259375,
272143,
},
["Fischadler rufen"] = {
258299,
},
["Spielt Fangen"] = {
258301,
258330,
258331,
258332,
},
["~Tika verschwinden lassen"] = {
258302,
},
["Natal'hakatas Wegbeschreibung"] = {
258308,
},
["Bwonsamdi Final Convo (DNT)"] = {
258311,
},
["Johann beschwören"] = {
258312,
},
["Kill Credit Loti"] = {
258314,
},
["Zum Szenario teleportieren"] = {
258315,
294631,
304327,
},
["Arm halten"] = {
258316,
},
["Taktischer Schild"] = {
258317,
},
["Opened Bwonsamdi's Gate (DNT)"] = {
258319,
313730,
},
["Bein halten"] = {
258320,
},
["Dreckige Klinge"] = {
258321,
},
["Quest Credit - Jewel of the Tides - Talk to Salton"] = {
258322,
},
["Sea Shrine - Glow Effect"] = {
258325,
},
["Wutentfachende Dämpfe"] = {
258329,
},
["Schlüsselbund von Freihafen"] = {
258333,
},
["Abbrechen - Verfolgte Quests entfernen"] = {
258335,
},
["Betäubendes Fass"] = {
258337,
258338,
258874,
258875,
258878,
},
["Eisiger Schneeball"] = {
258342,
},
["Gorilla schläft beim Erschaffen"] = {
258343,
},
["~Reverse Cast Ride Vehicle"] = {
258344,
},
["Event - Witch Trial Started"] = {
258345,
},
["Port to End Scene Location"] = {
258348,
},
["~Teleport, verschwinden lassen"] = {
258351,
},
["~Kampfende Gespräch"] = {
258353,
},
["Blitzstrahl"] = {
258355,
258356,
},
["Despawn Tortollan Summons"] = {
258358,
},
["Holz werfen"] = {
258362,
443803,
443804,
},
["Schrotthaufen"] = {
258365,
},
["Cosmetic Blood Horror"] = {
258367,
258368,
},
["Death Titan Test"] = {
258369,
},
["Griff des Zerrütters"] = {
258373,
258375,
},
["Trick Shots Aimed Shot Targeting"] = {
258374,
},
["Trick Shots Rapid Fire Targeting"] = {
258376,
},
["Quest Credit - The Violet Shrine - Investigate"] = {
258377,
},
["Rakera entdeckt"] = {
258380,
},
["Gespräch: Rakera entdeckt"] = {
258382,
},
["_JKL - Live Update Test 01"] = {
258385,
},
["Abgehärtete Verteidigung"] = {
258387,
},
["~Fotografenzustand~"] = {
258389,
258395,
258396,
},
["Werksvorarbeiter"] = {
258391,
},
["Rüstungsfetzen"] = {
258393,
258397,
261713,
},
["Kill Credit - Armor Scraps - Normal"] = {
258394,
},
["Bootsfahrt, T-Rex beschwören"] = {
258400,
},
["Blutbeschuss"] = {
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
["~Wicker Man Aura~"] = {
258402,
},
["_JKL - SQL - Difficulty"] = {
258407,
},
["General Trigger 4"] = {
258414,
321878,
},
["Primordiumschlüssel"] = {
258417,
},
["Bluttrollfledermaus beschwören"] = {
258426,
},
["Die Träumer, Verliebten und ich"] = {
258428,
},
["Trigger Talanji Take a Breather (DNT)"] = {
258438,
},
["Bootsfahrt, Bluthexe Cazex beschwören"] = {
258439,
},
["Letzten T-Rex beschwören"] = {
258440,
258460,
},
["Trigger Talanji Trigger Finale (DNT)"] = {
258443,
},
["~Quest Backup~"] = {
258444,
258445,
},
["Kill Credit - Armor Scraps - Knights"] = {
258446,
},
["Kill Credit - Armor Scraps - Riflemen"] = {
258447,
},
["Kill Credit - Armor Scraps - Harthan Lightblade"] = {
258448,
},
["Kill Credit - Armor Scraps - Delen Brightwood"] = {
258449,
},
["~Escort Phase Exclusion Aura Cancel~"] = {
258450,
},
["~Tell Joan to Start Escort~"] = {
258451,
},
["Kürzlich versteinert"] = {
258453,
},
["Truppenproduktion"] = {
258456,
},
["Despawn Blood Troll Ambusher Summons"] = {
258457,
},
["Despawn All Riverboat Summons"] = {
258458,
},
["Phasenverschiebung aktualisieren - 25 Sek. Verzögerung"] = {
258459,
},
["Quest Credit - The Storm Shrine - Investigate"] = {
258461,
},
["Akunda befreit"] = {
258462,
281152,
},
["Warteschlange für Zeitwanderung: Ulduar"] = {
258464,
},
["Abgetrennte Gliedmaße"] = {
258465,
258466,
},
["Insel"] = {
258467,
},
["Erinnern"] = {
258470,
258471,
262729,
262730,
283185,
283803,
367551,
1281915,
},
["Gespräch: Rakera erinnert sich"] = {
258476,
},
["Nördliches Brachland"] = {
258477,
},
["Eschental"] = {
258479,
258553,
},
["Elemente unterwerfen"] = {
258480,
},
["Steinkrallengebirge"] = {
258481,
258555,
},
["Südliches Brachland"] = {
258482,
258557,
},
["Desolace"] = {
258483,
258558,
},
["Tausend Nadeln"] = {
258484,
258559,
},
["Feralas"] = {
258485,
258560,
},
["Düstermarschen"] = {
258486,
258561,
},
["Tanaris"] = {
258487,
258562,
},
["Teufelswald"] = {
258488,
258563,
1288386,
},
["Winterquell"] = {
258489,
258564,
},
["Krater von Un'Goro"] = {
258490,
258565,
},
["Silithus"] = {
258491,
258566,
},
["Silberwald"] = {
258492,
},
["Geisterlande"] = {
258493,
},
["Vorgebirge des Hügellands"] = {
258495,
},
["Arathihochland"] = {
258497,
258567,
},
["Nördliches Schlingendorntal"] = {
258498,
258568,
},
["Hinterland"] = {
258499,
258569,
},
["Schlingendornkap"] = {
258500,
258570,
},
["Westliche Pestländer"] = {
258501,
258571,
},
["Sümpfe des Elends"] = {
258502,
258572,
},
["Ödland"] = {
258503,
258573,
},
["Sengende Schlucht"] = {
258504,
258574,
},
["Verwüstete Lande"] = {
258505,
258575,
},
["Brennende Steppe"] = {
258508,
258576,
},
["Die Östlichen Pestländer"] = {
258509,
258577,
},
["Höllenfeuerhalbinsel"] = {
258510,
258578,
},
["Zangarmarschen"] = {
258511,
258579,
},
["Wälder von Terokkar"] = {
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
["Schergrat"] = {
258514,
258582,
},
["Schattenmondtal"] = {
258516,
258584,
258604,
455234,
},
["Drachenöde"] = {
258519,
258587,
},
["Grizzlyhügel"] = {
258520,
258588,
455238,
},
["Zul'Drak"] = {
258521,
258589,
},
["Hyjal"] = {
258526,
258593,
455229,
},
["Vashj'ir"] = {
258527,
258594,
},
["Tiefenheim"] = {
258528,
258595,
},
["Uldum"] = {
258529,
258596,
455232,
},
["Schattenhochland"] = {
258530,
258597,
300078,
300079,
455233,
1219112,
},
["Jadewald"] = {
258531,
258598,
450734,
},
["Tal der Vier Winde"] = {
258532,
258599,
455553,
},
["Krasarangwildnis"] = {
258533,
258600,
},
["Kun-Lai-Gipfel"] = {
258534,
258601,
451776,
},
["Tonlongsteppe"] = {
258535,
258602,
},
["Schreckensöde"] = {
258536,
258603,
},
["Frostfeuergrat"] = {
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
["Spitzen von Arak"] = {
258540,
258607,
},
["Nekrotische Explosion"] = {
258543,
315907,
},
["Exit Barge Phase (DNT)"] = {
258545,
258547,
},
["Gespräch: Jakra'zets Plan"] = {
258546,
},
["Dunkelküste"] = {
258548,
285803,
285804,
285805,
288172,
288174,
290266,
290268,
},
["Westfall"] = {
258549,
},
["Loch Modan"] = {
258550,
},
["Blutmythosinsel"] = {
258551,
},
["Rotkammgebirge"] = {
258552,
},
["Dämmerwald"] = {
258554,
1263003,
},
["Sumpfland"] = {
258556,
},
["Rekrutierglocke"] = {
258609,
},
["Magiekanalisierung"] = {
258616,
},
["Quest Credit - Shrine of the Sands - Investigate"] = {
258619,
},
["Quest Credit - The Shrine of Nature - Investigate"] = {
258620,
},
["Quest Credit - The Crimson Shrine - Investigate"] = {
258621,
},
["Resonantes Erdbeben"] = {
258622,
258628,
471894,
1213143,
},
["Prisoner Intro Conversation"] = {
258623,
},
["~Gefangener Outro Gespräch"] = {
258624,
},
["Resonierendes Nachbeben"] = {
258627,
},
["Gletschertanz"] = {
258636,
258637,
},
["Verzaubertes Gezeitenwasser"] = {
258638,
},
["Kanalisationsfalle"] = {
258639,
},
["Quest Credit - Not All That Glitters - First Objective"] = {
258641,
},
["Rückkopplungsüberladung"] = {
258643,
},
["Superheilung"] = {
258644,
},
["Rubellite - Swim Speed Bonus +5% (DNT)"] = {
258645,
},
["Saurolisk befreien"] = {
258655,
},
["Sarah's Second Spell Test"] = {
258658,
},
["Fire Channel Test"] = {
258659,
},
["Forschung"] = {
258665,
404647,
404658,
},
["Kletterring"] = {
258668,
258669,
259768,
},
["Cosmetic Red Gem - Aura"] = {
258671,
},
["Cosmetic Green Gem - Aura"] = {
258679,
},
["REUSEME"] = {
258680,
259249,
259534,
372720,
372752,
372867,
372889,
},
["Cosmetic Blue Gem - Aura"] = {
258682,
},
["Jeremy's Test Spell"] = {
258688,
258813,
},
["Geistverzerrung"] = {
258689,
259075,
259228,
},
["Fleisch hacken"] = {
258691,
},
["Backup Credit - Find Edwin"] = {
258692,
},
["Backup Credit - Save  Edwin"] = {
258693,
},
["~Reset Ping~"] = {
258694,
258708,
259789,
261929,
},
["Belebendes Eis"] = {
258697,
},
["Holz beschwören"] = {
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
["Area Death (Non-Players)"] = {
258702,
},
["Verderbtes Gold"] = {
258703,
258709,
277072,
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
["Backup Credit - Save  Edwin, Again"] = {
258710,
},
["Aquablitz"] = {
258713,
},
["Kratzi retten"] = {
258717,
},
["Gekratzt!"] = {
258718,
},
["~Riesiges Juwel - Kosmetisch"] = {
258720,
},
["Hängender Schweinsfetisch"] = {
258721,
},
["Groteske Lache"] = {
258723,
},
["Fahrzeugproduktion"] = {
258728,
},
["Hintergrundfilter"] = {
258730,
},
["Macht des Sargeras"] = {
258731,
},
["Militärpfeife"] = {
258737,
261734,
},
["Bandagiert"] = {
258742,
},
["Blitzaufladung"] = {
258746,
434432,
434439,
434466,
457347,
457352,
},
["Feuerlandefilter"] = {
258749,
258820,
},
["Frostgramfilter"] = {
258750,
258818,
},
["Shafilter"] = {
258751,
258819,
},
["Zwielichtfilter"] = {
258752,
258815,
},
["~ReadyUnarmed"] = {
258753,
},
["Stups"] = {
258756,
},
["Paddel werfen"] = {
258757,
},
["Green Jewel - Bunny - Cosmetic"] = {
258759,
},
["Blue Jewel - Bunny - Cosmetic"] = {
258760,
},
["Cosmetic - Ground Smoke Blue (50% scale)"] = {
258761,
},
["Red Jewel - Bunny - Cosmetic"] = {
258762,
},
["Baine herbeirufen"] = {
258763,
258764,
285361,
},
["~Gewölbeedelstein - Blauer Strahl"] = {
258765,
},
["~Gewölbeedelstein - Grüner Strahl"] = {
258766,
},
["~Gewölbeedelstein - Roter Strahl"] = {
258767,
},
["Teilendes Schlitzen"] = {
258768,
},
["Zertrümmerter Smaragd"] = {
258774,
},
["Zertrümmerter Saphir"] = {
258775,
},
["Meeresfontäne"] = {
258777,
258778,
258779,
},
["~Erste 3 Schreine abgeschlossen - Samuel RP"] = {
258784,
},
["Popcorneinschlag"] = {
258786,
},
["Holzfällerkleidung"] = {
258788,
259335,
259337,
259338,
},
["Taelia beschwören"] = {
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
["Pike beschwören"] = {
258790,
264664,
264784,
283298,
},
["Cosmetic - Reading Book, Standing"] = {
258793,
273259,
389531,
393603,
397765,
},
["Regenerativer Eisblock"] = {
258794,
},
["Leuchtkäfer"] = {
258796,
258797,
},
["Vorlage: Fokus des Juwelenhammers"] = {
258800,
},
["Ektoschlag"] = {
258802,
},
["Argusfilter"] = {
258803,
258811,
258817,
},
["Voodoonebel"] = {
258806,
},
["Blubbernder Kessel"] = {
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
["Ihr habt ihn!"] = {
258812,
},
["Da'jul's Fire Stance (DNT)"] = {
258816,
},
["Testing Testing 123"] = {
258821,
},
["Schneide der Vernichtung"] = {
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
["Entrissene Seele"] = {
258836,
258837,
258839,
258939,
260899,
},
["Seelenreißende Sense"] = {
258838,
},
["Cosmetic Dead Drowned (DNT)"] = {
258840,
434531,
},
["Cosmetic Blood Melt Away (DNT)"] = {
258842,
},
["GENERIC - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
258843,
290609,
397462,
409843,
411364,
430251,
430944,
452761,
453579,
454480,
1236771,
1238692,
1245559,
1245893,
1261541,
1269821,
1288320,
1288340,
1291833,
1317512,
},
["Verfallener Kessel"] = {
258844,
},
["Manasäbler der Nachtgeborenen"] = {
258845,
},
["Set Threat -1 [DNT]"] = {
258847,
263146,
},
["Alter Taucherhelm"] = {
258852,
},
["Geister aufräumen"] = {
258853,
},
["Quest Credit - The Missing Chapter - Search for Clues"] = {
258856,
},
["Essenzbruch"] = {
258860,
279013,
320338,
1245759,
},
["Übersetzung erschaffen"] = {
258861,
},
["Zerschmettertes Konstrukt durchsuchen"] = {
258862,
},
["Taktischer Beschuss"] = {
258864,
265624,
},
["Intervention des Propheten"] = {
258870,
},
["Sitzen und reden"] = {
258872,
},
["Der Vollstrecker des Häuptlings"] = {
258880,
258884,
},
["Spur des Ruins"] = {
258881,
258883,
},
["Trauern"] = {
258882,
352426,
393984,
},
["Fangzahn von Gahz'rilla"] = {
258885,
},
["Teufelskreis"] = {
258887,
371999,
372015,
372019,
1214887,
1214890,
},
["~Outro Conversation"] = {
258895,
258937,
259119,
},
["Biss von Serra'kis"] = {
258896,
},
["Erstochen"] = {
258898,
258900,
258912,
1249336,
},
["Durchdringende Kugel"] = {
258901,
},
["P0-W3R-Verstärkerplattform"] = {
258902,
258910,
},
["Eirich"] = {
258904,
},
["Ups."] = {
258909,
},
["Innere Flammen"] = {
258935,
258938,
329422,
329423,
},
["Leutnant Morgenlicht beschwören"] = {
258940,
263740,
},
["Beschwörungen aufrechterhalten"] = {
258941,
263741,
263759,
263768,
274729,
275696,
283608,
298086,
305503,
305958,
325456,
343589,
1286170,
1286185,
1286422,
1286424,
1287926,
1287939,
},
["Die Hand von Antu'sul"] = {
258942,
258943,
},
["Kill Credit: Entranced Soldiers rescued"] = {
258944,
},
["Fetzsäge"] = {
258946,
},
["First 3 Shrines Complete - Seshuli RP (DNT)"] = {
258947,
},
["~Maskeninteraktion 1"] = {
258952,
258961,
},
["~Maskeninteraktion 2"] = {
258953,
258962,
},
["Dunkelwassertalwar"] = {
258954,
},
["~Maskeninteraktion 3"] = {
258955,
258963,
},
["Bruder Pike beschwören"] = {
258958,
269633,
272446,
},
["~Anpingen abbrechen"] = {
258959,
},
["Cosmetic State Effects"] = {
258964,
},
["(TEST) Legion Blacksmithing"] = {
258965,
},
["(TEST) Legion Blacksmith"] = {
258966,
},
["Nimmersatts Spaltbeil"] = {
258969,
},
["Azeritkatalysator"] = {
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
["Stechviper"] = {
258972,
},
["JKL - Missile Test"] = {
258975,
},
["Diabolisches Schlitzmesser"] = {
258976,
},
["Unbarmherzige Klinge"] = {
258978,
},
["Teufelsklinge des Blutfluchs"] = {
258981,
},
["Spezialauftrag"] = {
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
["Schneidenstulpen"] = {
258984,
},
["Gatorbissaxt"] = {
258989,
},
["Klaue von Celebras"] = {
259003,
},
["Prinzessin Theradras' Szepter"] = {
259004,
},
["Klinge der ewigen Dunkelheit"] = {
259005,
},
["Kaltwutdolch"] = {
259007,
},
["Peitsche des Satyrs"] = {
259008,
},
["Schlag der Hydra"] = {
259009,
},
["~Zerstörtes Tor Ankunft, Flüstern von Boss"] = {
259021,
},
["Pike anpingen"] = {
259024,
},
["Cancel Avatar of Aggramar"] = {
259033,
},
["Cosmetic - Osprey in Mouth"] = {
259034,
},
["Wassereimer weiterreichen"] = {
259036,
},
["Halt"] = {
259038,
357070,
},
["~Visuell: Zupacken"] = {
259039,
},
["Leichnam beschwören"] = {
259040,
347053,
},
["Jangalars Voodoototem platzieren"] = {
259041,
},
["Flugpunkt lehren: K3, Sturmgipfel"] = {
259042,
},
["Glutsalve"] = {
259043,
},
["Trostloser Glockenschlag"] = {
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
["Tore erreicht"] = {
259045,
},
["~Kiste tragen (männlicher Troll)"] = {
259046,
259050,
},
["Hat Seele"] = {
259048,
277758,
277762,
284212,
325662,
340489,
},
["~Waffe schärfen (männlicher Troll)"] = {
259051,
},
["~Water Dissolve Out"] = {
259053,
1253646,
},
["Wassereinschlag"] = {
259054,
278761,
417301,
451052,
},
["Kanone tragen"] = {
259056,
},
["Nehmen"] = {
259057,
267328,
329193,
361728,
361814,
361821,
361827,
420810,
},
["Entfernen"] = {
259059,
262217,
262218,
276923,
305476,
306360,
392342,
412220,
417934,
432925,
434634,
449262,
453348,
459442,
464275,
471157,
1237887,
1248676,
1253508,
1288868,
},
["Forward Thrust"] = {
259065,
},
["Bonus Roll 3.0"] = {
259072,
},
["Bataillonsarbeiter beschwören"] = {
259073,
},
["Kanone ergreifen"] = {
259076,
},
["Entzünden..."] = {
259082,
275677,
},
["Holzfäller"] = {
259083,
259340,
1266232,
},
["Reap Soul"] = {
259088,
},
["Kriegsfront-NSC"] = {
259089,
277207,
277209,
277210,
277211,
277214,
},
["~Zuldazar Finale"] = {
259090,
},
["Zuldazar Finale - Final Stage"] = {
259091,
},
["Kill Credit: Evidence collected"] = {
259093,
},
["Teleport nach Lordaeron"] = {
259094,
},
["Zufällige Gesundheit festlegen, 30-50%"] = {
259095,
},
["COSMETIC - Bonfire (DNT)"] = {
259096,
280981,
},
["Trickreiches Ausweichen"] = {
259099,
259102,
},
["Hex und hopp!"] = {
259103,
259107,
259108,
259109,
},
["Bringing Hexy Back"] = {
259112,
259113,
259114,
259115,
},
["Tikimaskentod"] = {
259116,
},
["Gespräch: Rikal reagiert"] = {
259117,
},
["Portal nach Donnertotem"] = {
259122,
},
["Tödlich verderbt"] = {
259123,
},
["Tikiflamme"] = {
259127,
259130,
},
["Heavyweight [DNT]"] = {
259134,
},
["Kristallzerstörung"] = {
259135,
},
["Kanone platzieren"] = {
259137,
},
["~DEBUG - Get Cursor Loc"] = {
259142,
},
["Wachstumsumkehr"] = {
259143,
},
["Schrumpfen..."] = {
259144,
},
["Ruf des Abgrunds"] = {
259148,
264595,
264940,
446079,
446080,
446081,
464931,
},
["Getränk halten"] = {
259149,
},
["Aufschließen..."] = {
259152,
370789,
370881,
},
["Boost 2.0 [Dämonenjäger|Verwüstung] - Abklingzeit für 'Augenstrahl' zur Übung festsetzen"] = {
259153,
},
["In Wut versetzen..."] = {
259154,
},
["Leutnant Bauer beschwören"] = {
259155,
},
["Spezialist Weneke beschwören"] = {
259156,
},
["Bauer ist in der Nähe"] = {
259157,
},
["Wembley ist in der Nähe"] = {
259158,
},
["Verbündete beschwören"] = {
259159,
},
["Hauersturm"] = {
259160,
},
["Geschwindigkeit von Gonk"] = {
259161,
},
["Tödliche Kugel"] = {
259162,
},
["Explosive Landung"] = {
259163,
},
["Bereit zum Rudern"] = {
259164,
},
["Mysterifiziert"] = {
259167,
259229,
281670,
},
["Credit - Witch Stuff  Destroyed"] = {
259169,
},
["Credit - Carved Stone Clue One"] = {
259170,
},
["Credit - Carved Stone Clue Two"] = {
259171,
},
["Credit - Carved Stone Clue Three"] = {
259172,
},
["Harpune der Zeth'jir"] = {
259173,
259276,
259305,
259312,
259314,
259316,
},
["Zeichentisch"] = {
259175,
},
["Kriegsfürst Zul-ka getötet"] = {
259177,
},
["Atal'Dazar"] = {
259178,
},
["Rekrutierung"] = {
259179,
},
["Boost 2.0 [Dämonenjäger|Verwüstung] - Fortgeschrittener Kampf B - Beobachter"] = {
259181,
},
["Kill Credit: Urn"] = {
259183,
259211,
},
["Kill Credit: Potion"] = {
259184,
},
["Kill Credit: Gong"] = {
259185,
},
["Kill Credit: Urn 2"] = {
259192,
},
["Gezeitenkris erbeutet"] = {
259193,
},
["Feuermojo absorbieren"] = {
259194,
},
["Abgründiges Leuchtfeuer erbeutet"] = {
259196,
},
["Mantel des Wellenrufers erbeutet"] = {
259197,
},
["Kill Credit: Kraken slain"] = {
259198,
},
["Alle Seelen geborgen"] = {
259199,
},
["Credit - Carved Stone Clue Four"] = {
259200,
},
["Sternenverfluchter Leerenschreiter"] = {
259202,
1272855,
},
["Mantel des Wellenrufers"] = {
259203,
259475,
},
["Alle Anker zerstört"] = {
259204,
},
["Geist des Goldes"] = {
259205,
},
["Lady Sturmsang getötet"] = {
259206,
},
["Seele geborgen"] = {
259207,
331146,
},
["Anker zerstört"] = {
259208,
},
["Geist des Goldes beschwören"] = {
259209,
},
["Constellar Combat Checker"] = {
259210,
},
["Hengst der Admiralität"] = {
259213,
},
["Despawn Summons and Update Phase"] = {
259215,
},
["Vol'Jamba Phasing"] = {
259221,
},
["Auf Har'leena reiten"] = {
259223,
},
["Set Health 10% (DNT)"] = {
259227,
1261556,
},
["Voodoobarriere"] = {
259233,
},
["Jin'Tikis Fetisch"] = {
259234,
},
["Steinrunengefängnis"] = {
259236,
},
["Titan Keeper Malfunction (DNT)"] = {
259237,
},
["Dummy Poof"] = {
259240,
},
["8.0 Carry Barrel New Anim (Upper Body Anim Kit)"] = {
259244,
},
["_JKL - WoS Visual Test"] = {
259245,
},
["~Void Rift Incoming Visual"] = {
259248,
},
["Credit - Recruit Inducted"] = {
259251,
},
["Ding!"] = {
259253,
},
["Credit - Captain Cleardawn"] = {
259256,
},
["Credit - Ensign Mace"] = {
259257,
},
["Credit - Ensign Sterntide"] = {
259258,
},
["Credit - Lieutenant Yorrick"] = {
259259,
},
["Credit - Falconter Notley"] = {
259260,
},
["Frostiger Klauenhieb"] = {
259264,
},
["Blood Absorb (DNT)"] = {
259265,
},
["Blood Infuse (DNT)"] = {
259266,
},
["Alles leuchtet!"] = {
259267,
259287,
259289,
},
["Pterrordax beschwören"] = {
259268,
},
["~Taxi-Aura bereinigen"] = {
259269,
},
["Flankenangriff"] = {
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
["~Leave Area RP~"] = {
259274,
},
["PRINT ALL INCOMING SPELL DAMAGE"] = {
259280,
},
["Anzeige: Spielerziel"] = {
259286,
},
["General Trigger 7"] = {
259288,
270111,
270112,
},
["Verzögerter Auswurf"] = {
259292,
},
["Abscheulicher Biss"] = {
259296,
},
["Credit - Notes Taken"] = {
259297,
},
["Kopfschmettern"] = {
259298,
},
["Eine Handvoll Stacheln"] = {
259300,
},
["Weiter Schwung"] = {
259302,
295492,
295493,
316855,
344935,
446462,
},
["Allerias Rissstrahl"] = {
259307,
},
["Arkaner Rissstrahl"] = {
259308,
},
["~Zauber 'Kanone der Wachkuppe reiten' umkehren"] = {
259310,
},
["~Kanone der Wachkuppe reiten"] = {
259311,
},
["Gefräßige Wut"] = {
259313,
1294002,
},
["Feuerrissstrahl"] = {
259317,
},
["Abyssische Macht"] = {
259318,
1284226,
1284227,
1284228,
1284229,
1284246,
},
["Harpunenangriffe"] = {
259319,
},
["Zonenauras aktualisieren"] = {
259321,
305124,
306576,
344330,
407339,
},
["Eisige Faust"] = {
259323,
},
["Azeritformation"] = {
259326,
},
["Blutrünstiger Wirbel"] = {
259328,
},
["Gefrierender Strom"] = {
259329,
259352,
},
["Sandzone"] = {
259330,
413329,
413332,
},
["Tarnung"] = {
259332,
428125,
},
["Vorlage: Lana'thels blutiger Federkiel"] = {
259346,
},
["Samuel bemerkt"] = {
259347,
},
["Befehle an Samuel"] = {
259348,
},
["Pike nach Hause schicken"] = {
259351,
},
["~Bruder Pike abbrechen"] = {
259354,
},
["Credit - Ritual Circle"] = {
259356,
},
["Schlachtstandarte der Prachtmeers"] = {
259357,
259360,
},
["~Lana'thels blutiger Federkiel - Inventarbuff"] = {
259358,
},
["Steine erwecken"] = {
259359,
},
["~Raptorenbaby anpingen - Leichnam des Häuptlings entdecken"] = {
259371,
},
["Kill Credit - Rescue Tika"] = {
259372,
},
["Teleport: Telogrusriss"] = {
259377,
},
["Fischkopf werfen"] = {
259378,
},
["Schlag der Kommandantin"] = {
259380,
},
["Check if part 2 quests have been accepted (DNT)"] = {
259381,
},
["Muschelschlitzer"] = {
259382,
303215,
},
["Bezwungene Klauen von Yogg-Saron"] = {
259384,
282121,
},
["Gezeitenerwachen"] = {
259386,
259576,
},
["Zorn des Mungos"] = {
259388,
282223,
1252708,
},
["Chakrams"] = {
259391,
259396,
259398,
260420,
267605,
267617,
267666,
},
["Don't See Second Titan Keeper (DNT)"] = {
259392,
},
["Cancel Don't See Second Titan Keeper (DNT)"] = {
259393,
},
["Check if part 2 quests have been completed (DNT)"] = {
259394,
},
["Shu-Zen, der göttliche Wächter"] = {
259395,
},
["Credit - Cellar Explored"] = {
259401,
},
["~Spatial Rift - HIDER"] = {
259407,
},
["Kombüsenbankett"] = {
259409,
259418,
259419,
259420,
},
["Üppiger Kapitänsschmaus"] = {
259410,
259421,
259422,
259423,
},
["Kul Tiramisu"] = {
259411,
259412,
259413,
},
["Honigglasierte Keulen"] = {
259414,
259415,
259416,
},
["Rabenbeerkuchen"] = {
259424,
259425,
259426,
},
["Sumpffisch mit Fritten"] = {
259427,
259428,
259429,
},
["Gegrillter Wels"] = {
259430,
259431,
259432,
},
["Gewürzte Lende"] = {
259433,
259434,
259435,
},
["Loakuchen"] = {
259436,
259437,
259438,
},
["Matrosenpastete"] = {
259439,
259440,
259441,
},
["Mon'Dazi"] = {
259442,
259443,
259444,
},
["Würziger Schnapper"] = {
259445,
259446,
259447,
},
["Titanenblaster"] = {
259461,
259677,
},
["T-Rex-Explosion"] = {
259463,
},
["T-Rex Explode - BONE MISSILE (DNT)"] = {
259464,
},
["T-Rex Explode - Spawn Bones (DNT)"] = {
259466,
},
["Gonks Geschenk"] = {
259473,
},
["Sengendes Reagenz"] = {
259474,
280497,
},
["Gezeitenkris"] = {
259476,
265333,
265336,
265749,
},
["Abgründiges Leuchtfeuer"] = {
259477,
264859,
264864,
264868,
265601,
},
["Pa'kus Geschenk"] = {
259480,
},
["Verbündeter Käpt'n"] = {
259481,
},
["Verhüllte Essenz"] = {
259488,
},
["Fettige Fleischstücke"] = {
259494,
259498,
},
["Lauffeuerbombe"] = {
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
["Essenzfreigabe"] = {
259497,
},
["Ornat präsentieren"] = {
259502,
259515,
274958,
278549,
},
["SICHERHEITSKONTROLLE"] = {
259506,
},
["Titan Conversation (DNT)"] = {
259508,
},
["Köder herstellen"] = {
259509,
389867,
389986,
},
["Wächter der Quelle"] = {
259510,
275263,
},
["Liedstein"] = {
259513,
260814,
},
["Liedstein anzeigen"] = {
259514,
259518,
},
["Portal verstärken"] = {
259517,
},
["Üble Klauen"] = {
259519,
472327,
},
["Holzfällerei"] = {
259520,
259521,
272102,
272103,
290604,
290606,
},
["Das Kriegsrudel"] = {
259522,
259567,
259755,
263514,
263518,
},
["Versiegeln"] = {
259527,
395479,
395484,
395485,
395494,
395500,
473270,
1247800,
},
["Event - Cleardawn Leaves"] = {
259530,
},
["Geist des Loas"] = {
259535,
},
["Hineinteleportieren bei der Ankunft"] = {
259544,
},
["Opfern..."] = {
259546,
},
["Gral beschwören"] = {
259548,
},
["Haralds Angelstuhl"] = {
259549,
259566,
},
["Mächtiger Haken"] = {
259551,
},
["Teleport: Geisterlande"] = {
259553,
},
["Bloodbound Ledger - Kill Credit"] = {
259555,
},
["Schatten ergründen"] = {
259562,
266115,
283105,
301168,
},
["Teleport to outside of Temple (DNT)"] = {
259563,
},
["Client Scene Start (DNT)"] = {
259564,
262199,
262205,
281409,
335769,
},
["Schild des Titanenhüters"] = {
259570,
},
["Blood Troll Army Scene (DNT)"] = {
259571,
},
["Titan Hezrel Ride (STM)"] = {
259577,
},
["Argus Mythic Heal"] = {
259581,
},
["Ballistisches Exkrement"] = {
259582,
},
["Belagerungsaufstellung"] = {
259585,
},
["Versengendes Lauffeuer"] = {
259587,
},
["Bloodbound Ledger - Missile - Left Hand - SCS"] = {
259588,
},
["Angenommen"] = {
259589,
282727,
},
["Azsharas Zorn"] = {
259590,
1234392,
1234393,
1234394,
1234395,
1234396,
},
["Bloodbound Ledger - Missile - Right Hand - SCS"] = {
259591,
},
["Los, such!"] = {
259593,
},
["Auslöser: Selbst und Beschwörungen"] = {
259596,
},
["Bemannt die Kanonen"] = {
259605,
259607,
},
["Blutige Apokalypse"] = {
259610,
},
["Hezrels Schutz"] = {
259611,
},
["Urkunde der Opferung"] = {
259612,
259624,
259628,
},
["Gefangenendilemma"] = {
259614,
260263,
266463,
266465,
266472,
267601,
},
["Belagerungsangriff"] = {
259615,
259619,
264290,
264301,
270875,
270876,
274125,
},
["Warn about Bloody Apocalypse (DNT)"] = {
259617,
},
["Grausames Reißen"] = {
259618,
},
["Endlose Fäule"] = {
259621,
259727,
259830,
259845,
273055,
273056,
277732,
280567,
},
["Pingulingschlittenfahrt"] = {
259622,
281133,
},
["Ateena Kill Credit (DNT)"] = {
259629,
},
["Glücksmoment"] = {
259630,
},
["~Pingulingschlitten überschreiben"] = {
259631,
},
["Rastakhans Gunst"] = {
259654,
},
["Falloff (Dest)"] = {
259655,
259656,
},
["Federfuß' fabulöses Fallen"] = {
259658,
},
["Falloff (Target)"] = {
259659,
},
["Falloff (Target) Effect"] = {
259660,
},
["Meteor (Aura)"] = {
259661,
259662,
},
["Wächter beschwören - Avatar der Opferung"] = {
259663,
},
["Avatar der Opferung"] = {
259664,
},
["Blutvertrag: Opferung"] = {
259665,
259666,
},
["Summon Talanji to ride Hezrel (DNT)"] = {
259667,
},
["Sporenkapseldetonation"] = {
259668,
},
["Von Schnee verlangsamt"] = {
259669,
},
["Soak (Dest)"] = {
259670,
259671,
259672,
259673,
},
["Soak (Dest) Fail"] = {
259674,
},
["Soak (Dest) Effect"] = {
259675,
},
["Soak (Dest) Missile"] = {
259676,
},
["Kite Beam (Highmountain, Triangle)"] = {
259680,
},
["Kite Beam (Highmountain, Eagle)"] = {
259681,
},
["Macht verleihen..."] = {
259684,
},
["Start Personal Phase (DNT)"] = {
259685,
},
["Carry Crate (Horde) With Kneeling"] = {
259686,
},
["Yetijagd"] = {
259687,
},
["Honigrausch"] = {
259688,
},
["~Yetijagd abbrechen"] = {
259689,
},
["Grals Segen"] = {
259690,
262556,
299760,
299761,
299763,
299765,
299775,
299782,
},
["Obst zuwerfen"] = {
259698,
},
["~Teleportieren zum Pingulingschlittenfahrt-Start"] = {
259699,
},
["Karawanenbrutosaurus"] = {
259705,
},
["Hund anpingen"] = {
259713,
},
["Zersetzende Sporen"] = {
259714,
273226,
324883,
},
["Grals Schauer"] = {
259722,
},
["Bindungskreis zerstören"] = {
259726,
263864,
},
["Schieben"] = {
259729,
302668,
302676,
317354,
345848,
359132,
362165,
362166,
372998,
373002,
429733,
429969,
443076,
},
["Verfaulende Ernte"] = {
259732,
259888,
},
["Berserker erwecken"] = {
259733,
},
["Blitzender Sprung"] = {
259734,
259736,
},
["Verstopfte Ohren"] = {
259737,
},
["Zone Aura - Screen Effect - Pen and Ink"] = {
259738,
},
["Steinklauen"] = {
259739,
343159,
},
["Grüner Sumpfhüpfer"] = {
259740,
},
["Honigrückenernterin"] = {
259741,
},
["Schriftrolle der Hand des Schicksals"] = {
259742,
259876,
263714,
},
["Black Slime - Aggro Visual"] = {
259743,
},
["Festungstor"] = {
259745,
},
["Aufwärtshaken des Schicksals"] = {
259747,
259770,
},
["Black Ink - Aggro Player"] = {
259748,
},
["Lei Shens Vermächtnis"] = {
259750,
259753,
},
["Stein des Schicksals"] = {
259752,
},
["Panischen Stacheleber beschwören"] = {
259757,
},
["Dart"] = {
259758,
},
["Schere des Schicksals"] = {
259759,
},
["Wetzstein"] = {
259761,
448794,
},
["Client Scene - Intro - Setup"] = {
259762,
},
["Papier des Schicksals"] = {
259764,
259818,
},
["~Void Dissolve Out"] = {
259767,
},
["Ruft die Hand des Schicksals"] = {
259769,
},
["Knisternder Blitzschlag"] = {
259774,
},
["Instabile Detonation"] = {
259776,
259780,
},
["Göttlicher Schlag"] = {
259777,
259778,
259782,
},
["Gunst des Schicksals"] = {
259779,
259781,
},
["Rune 01 - Cosmetic"] = {
259790,
},
["[DNT] Data Analysis"] = {
259791,
259813,
260112,
267615,
},
["Erfrischung des Schicksals"] = {
259794,
},
["Scheuerbürste"] = {
259795,
},
["~Glückstag (Aura entfernen)"] = {
259796,
},
["~Verdammt (Aura entfernen)"] = {
259797,
},
["Honigdurchtränkt"] = {
259798,
},
["[DNT] Entered Central Platform"] = {
259799,
},
["Rune 02 - Cosmetic"] = {
259803,
},
["Rune 03 - Cosmetic"] = {
259804,
},
["Rune 04 - Cosmetic"] = {
259805,
},
["Feuerflasche der Vulpera"] = {
259806,
259807,
259814,
259949,
259950,
},
["Trigger Hand of Fate to Stop (DNT)"] = {
259808,
},
["Hand of Fate Appear (DNT)"] = {
259809,
},
["Beschwörung aufrechterhalten: Hubert"] = {
259810,
},
["Hand of Fate Vanish (DNT)"] = {
259811,
},
["Conjured Ancient Trample (DNT)"] = {
259815,
},
["Krug tragen"] = {
259816,
},
["Himmelstöterballiste"] = {
259819,
286399,
},
["Behutsam durchsuchen"] = {
259820,
260035,
268805,
},
["Krug halten"] = {
259822,
333191,
},
["Schlitzende Klaue"] = {
259825,
},
["Kill Credit - Dirt Pile"] = {
259826,
},
["Ritual Complete - Kill Credit"] = {
259828,
},
["Massive Gleve"] = {
259832,
277373,
},
["~Pa'kus Ankündigung"] = {
259834,
},
["~Gespräch mit Rezan"] = {
259835,
},
["Rune aktiviert"] = {
259838,
},
["Blutige Kugel"] = {
259839,
},
["Alchemistisches Feuer erschaffen"] = {
259841,
},
["S.E.L.F.I.E Pose (Blood Elf Male)"] = {
259842,
},
["Zurück zur Oberfläche teleportieren"] = {
259843,
},
["Flex Pose (Blood Elf Female)"] = {
259844,
},
["Dissipate (DNT)"] = {
259847,
337933,
},
["Verätzung"] = {
259852,
259853,
259856,
},
["Zerrender Biss"] = {
259855,
},
["Lyco beschwören"] = {
259860,
},
["~Sporenkapsel von Bossfähigkeit getroffen"] = {
259862,
},
["Rohes Hühnchen"] = {
259863,
259866,
259871,
259881,
259882,
},
["Verlorenes Selbstvertrauen"] = {
259869,
322818,
},
["Auslöser: Salpeter entfernen"] = {
259877,
},
["Salpeter hinzufügen"] = {
259878,
},
["Alchemistisches Feuer erschaffen fehlgeschlagen"] = {
259879,
},
["Falkenforst-Alchemisten-Minispiel, Verfolgungsaura"] = {
259884,
},
["Summender Schwarm"] = {
259885,
259886,
},
["Stapel von Verfolgungsaura des Falkenforst-Alchemisten-Minispiels entfernen"] = {
259887,
},
["Head Cosmetic - Idej"] = {
259889,
},
["Kern installieren"] = {
259890,
473406,
1216649,
},
["Röstfeuer"] = {
259893,
259894,
259896,
259897,
273270,
},
["Auslöser: Herdblume entfernen"] = {
259902,
},
["Soße versprühen"] = {
259903,
259912,
},
["Herdblume hinzufügen"] = {
259905,
},
["Petra Hartke beschwören"] = {
259908,
},
["Eskortiert Petra Hartke"] = {
259909,
},
["Auslöser: Schwefel entfernen"] = {
259910,
},
["Schwefel hinzufügen"] = {
259914,
},
["Flüchtiges Harz hinzufügen"] = {
259915,
},
["Auslöser: Flüchtiges Harz entfernen"] = {
259916,
},
["~Fegeraura abbrechen"] = {
259917,
},
["Carry Plate (Taco) With Work - Zandalari Female"] = {
259920,
},
["Carry Plate (Pepper) With Work - Zandalari Female"] = {
259922,
},
["Peons rekrutieren"] = {
259923,
},
["Warteschlange für die Schlacht um Stromgarde"] = {
259925,
275149,
},
["~Eskorte von Petra abbrechen"] = {
259926,
},
["Soßenziel anpingen"] = {
259927,
},
["Zusammenmischen"] = {
259929,
279940,
427179,
464885,
464887,
464889,
},
["Köstliches Hühnchen"] = {
259932,
},
["Falknereibefehle"] = {
259934,
},
["Falknereibefehle abbrechen"] = {
259935,
},
["Köstliches Hühnchen beschwören"] = {
259936,
},
["Wilhelm kontrollieren"] = {
259937,
},
["Stahlstiefel"] = {
259939,
},
["Treibgasbrand"] = {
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
["Feuerflasche werfen"] = {
259941,
},
["Aufsteigen"] = {
259945,
1289903,
1289904,
1289939,
1289940,
1289947,
1289948,
1309739,
},
["Void Summons (DNT)"] = {
259951,
263065,
},
["Knochengeschoss"] = {
259952,
},
["Vollständig gesättigt"] = {
259953,
},
["Carry Bottle (Monkey) With Work - Zandalari Female"] = {
259954,
},
["Carry Bottle (Skull) With Work - Zandalari Female"] = {
259955,
},
["GROSSE Sporenkapseldetonation"] = {
259958,
},
["Wilhelm reizen"] = {
259961,
},
["Verfluchter Falke, Gebietsauslöser"] = {
259962,
},
["Wilhelm angreifen"] = {
259963,
},
["Falken auswerfen"] = {
259967,
},
["Sporenkapselstrahl"] = {
259968,
},
["Krogglingvalidierung"] = {
259969,
},
["Urok Fake Devour (DNT)"] = {
259970,
},
["Drum (Goblin Male)"] = {
259972,
},
["Bestrafen"] = {
259973,
275334,
275335,
277208,
309776,
},
["Drum (Zandalari Male)"] = {
259974,
},
["Urok Chewing (DNT)"] = {
259976,
},
["Keine Tricks!"] = {
259977,
},
["Flammender Strom"] = {
259978,
259981,
259985,
},
["Greifenbeschwörung"] = {
259988,
},
["Dreadtick Burst (DNT)"] = {
259989,
259991,
260003,
267941,
},
["Aufschlussreicher Schlag"] = {
259990,
},
["Statische Blitze"] = {
259993,
260015,
},
["Krallensturm"] = {
259994,
},
["Krogglingbindung"] = {
259996,
},
["Ruf der Sandkönigin"] = {
260001,
},
["Buchbindung"] = {
260002,
260004,
260358,
},
["~Trommel (weiblicher Orc)"] = {
260005,
},
["Hirnerschütterer"] = {
260009,
},
["Cosmetic - SitHigh and Drink Breakable (Zandalari Bottle)"] = {
260010,
265886,
},
["Spionagebericht des SI:7"] = {
260012,
},
["Vulnerable to Hungering Souls"] = {
260022,
},
["Auslöser: Salpeter, visuell"] = {
260027,
},
["Auslöser: Herdblume, visuell"] = {
260028,
},
["Auslöser: Schwefel, visuell"] = {
260029,
},
["Auslöser: Flüchtiges Harz, visuell"] = {
260030,
},
["Herdblume werfen, visuell"] = {
260038,
},
["Don't See New Corpses - (DNT)"] = {
260041,
},
["Cancel Don't See New Corpses - (DNT)"] = {
260042,
},
["Brandnetz"] = {
260043,
},
["Rebellisches Brüllen"] = {
260047,
},
["Brush With Death - Begin Scene A"] = {
260049,
},
["Palmblatt halten"] = {
260050,
},
["Entropische Kaskade"] = {
260051,
260056,
},
["Teufelsschneide"] = {
260059,
260063,
260092,
},
["Schreckenszeckeninsektizid"] = {
260060,
},
["Dreadtick Bomb (DNT)"] = {
260061,
},
["Boshaftes Zerfleischen"] = {
260067,
260266,
267108,
272237,
},
["Wut des Rudels"] = {
260069,
},
["Weisheit der Himmel"] = {
260070,
},
["Schwefel werfen - visuell"] = {
260071,
},
["Pa'kus Segen"] = {
260072,
},
["Salpeter werfen - visuell"] = {
260076,
},
["Flüchtiges Harz werfen - visuell"] = {
260077,
},
["Krogglingruf"] = {
260078,
},
["Dreadtick Bomb Pull (DNT)"] = {
260080,
260081,
},
["Brühender Blitz"] = {
260089,
304821,
449824,
},
["Armbrustbolzen"] = {
260094,
260095,
260144,
},
["Verfluchter Armbrustschütze, Gebietsauslöser"] = {
260097,
},
["Reißende Raserei"] = {
260100,
260101,
},
["Geladene Kanonenkugeln"] = {
260104,
260106,
},
["Geschosse in der Nähe auslösen"] = {
260105,
},
["Sur'jan Not Geared (DNT)"] = {
260107,
},
["Sur'jan Left Shoulder (DNT)"] = {
260108,
},
["Sur'jan Both Shoulders (DNT)"] = {
260109,
},
["Sur'jan Fully Geared (DNT)"] = {
260110,
},
["Honigbeflecktes Notizbuch"] = {
260114,
},
["Brush With Death - Cancel Scene"] = {
260115,
},
["Brush With Death - Cancel Scene - Targeted"] = {
260116,
},
["~Verzauberter Stift - Fahrzeug"] = {
260117,
},
["Brush With Death - Begin Scene C"] = {
260118,
},
["Brush With Death - Slow Speed"] = {
260119,
},
["Drustvar-Intro"] = {
260120,
260121,
},
["~Death Realm Phase Out"] = {
260122,
},
["Check if part 3 quests have all been accepted"] = {
260124,
},
["Gluttonous Honey Slime Credit Pulse"] = {
260125,
260126,
},
["Mead Barrel Credit"] = {
260127,
},
["Höhlenwarnung"] = {
260128,
},
["Schillernde Perle"] = {
260130,
299098,
},
["Gehängter, Aura"] = {
260133,
},
["Rasiert"] = {
260134,
},
["Hirnmoder"] = {
260145,
},
["Unansehnliche Perle"] = {
260146,
},
["Belagerung vorüber, Morgenlicht zum Bürgermeister"] = {
260150,
},
["Sitzen und trinken"] = {
260152,
},
["Bewaffnet und bereit"] = {
260153,
260167,
276149,
},
["Check if part 2 quests have all been accepted (DNT)"] = {
260155,
},
["Sagt Morgenlicht, einen Klon zu erstellen und dann zu Punkt B zu gehen"] = {
260156,
},
["Heiliger Raum"] = {
260157,
},
["Feuer einstellen"] = {
260158,
},
["Manisches Schlitzen"] = {
260163,
},
["Apfelschimmel"] = {
260172,
},
["Nebelgraues Streitross"] = {
260173,
},
["Verängstigtes Packmuli"] = {
260174,
},
["Prachtmeerpferd 2"] = {
260176,
},
["Brush With Death - Rune 01 Credit"] = {
260178,
},
["Brush With Death - Rune 02 Credit"] = {
260179,
},
["Brush With Death - Rune 03 Credit"] = {
260180,
},
["Brush With Death - Begin Scene B"] = {
260181,
},
["Brush With Death - Eject Player"] = {
260187,
},
["Ermächtigung der Jambani"] = {
260188,
263558,
},
["Konfiguration: Bohrer"] = {
260189,
},
["Konfiguration: Kampf"] = {
260190,
},
["Leerenbrand"] = {
260191,
260337,
1266404,
1266413,
},
["Brush With Death - Quest Abandon"] = {
260192,
},
["Schmetterbohrer"] = {
260193,
260194,
260202,
261657,
270926,
271456,
},
["Loa Dissolve In (DNT)"] = {
260195,
},
["Leerenbiss"] = {
260196,
},
["Unvermeidliches Schicksal"] = {
260197,
},
["Loa Dissolve Out (DNT)"] = {
260198,
},
["Anrufung der Loa"] = {
260203,
274920,
430682,
},
["Summon Torga (DNT)"] = {
260204,
},
["Voodooblick"] = {
260205,
},
["Tell player to summon Torga (DNT)"] = {
260206,
},
["Summon Krag'wa  (DNT)"] = {
260207,
},
["Summon Hir'eek  (DNT)"] = {
260208,
},
["Summon Bwonsamdi  (DNT)"] = {
260209,
},
["Tell player to summon Krag'wa  (DNT)"] = {
260210,
},
["Tell player to summon Hir'eek  (DNT)"] = {
260211,
},
["Tell player to summon Bwonsamdi  (DNT)"] = {
260212,
},
["Siechende Leere"] = {
260215,
424961,
424966,
1270371,
1287810,
1287812,
},
["Brug beschwören"] = {
260219,
},
["Guerillataktiken"] = {
260221,
264332,
},
["Anzeige"] = {
260225,
260406,
262185,
272862,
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
424625,
425677,
428014,
429431,
429772,
429796,
431526,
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
1217699,
1217843,
1217846,
1217932,
1219120,
1263664,
1263702,
},
["Instabile Mixtur"] = {
260230,
},
["Hydrabiss"] = {
260241,
282907,
282908,
},
["Training Dummy - Zandalari Mask 01"] = {
260245,
},
["Training Dummy - Night Elf Mask"] = {
260250,
290181,
},
["Training Dummy - Orc Mask"] = {
260251,
},
["Training Dummy - Zandalari Mask 02"] = {
260252,
},
["Training Dummy - Troll Female Mask"] = {
260253,
281565,
},
["Training Dummy - Troll Male Mask"] = {
260254,
290182,
},
["Lauert..."] = {
260255,
260261,
},
["Arcane Cosmetic"] = {
260259,
},
["~Weidenbestie, Vignettenstart"] = {
260260,
260296,
},
["Wahnsinniger Schwung"] = {
260265,
},
["M.O.J.O.-Wahnsinn"] = {
260277,
},
["Goldfield's War Cleanup"] = {
260278,
},
["Maschinenkanone"] = {
260279,
260280,
266171,
266172,
1214798,
1214809,
1214813,
1225115,
},
["Cosmetic - Sit + Sleep Zzz"] = {
260284,
},
["Speerspitze"] = {
260285,
260286,
381653,
381654,
381657,
460852,
471536,
1280140,
},
["Einschnitt"] = {
260291,
},
["Nadelfächer"] = {
260293,
},
["Arktische Bola"] = {
260297,
390231,
390232,
},
["Meister der Treffsicherheit"] = {
260309,
269576,
},
["Spell Training Test"] = {
260314,
},
["Alphakanone"] = {
260318,
260323,
1214799,
1214819,
1216794,
1216795,
},
["~Weidenbestie, Vignette zurücksetzen"] = {
260319,
},
["Kriegsdruidin Loti"] = {
260328,
262083,
},
["Mal des Kriegsrudels"] = {
260329,
262084,
},
["Raubvögel"] = {
260331,
},
["Munitionsentzündung"] = {
260335,
260336,
260338,
260339,
},
["Kill Credit: Weapon Looted"] = {
260345,
},
["Flinkwind"] = {
260347,
},
["Test Targeting Spell"] = {
260350,
},
["Blutzecke beschwören"] = {
260353,
260768,
},
["Neutralisierende Singularität"] = {
260354,
260359,
260374,
260378,
},
["Mal der Bansheekönigin"] = {
260356,
},
["Geschosseinschlagseffekt"] = {
260357,
},
["Buch der Blitzbindung - Visuell"] = {
260361,
},
["Bindendes Feld"] = {
260363,
260370,
},
["Krallensatz"] = {
260365,
260366,
265528,
},
["Optimierung"] = {
260367,
342076,
},
["Blutzecke beschwören - Tobsuchtsanfall"] = {
260368,
},
["Durchbruchschuss"] = {
260372,
273647,
289386,
289391,
465939,
},
["Dynamit halten"] = {
260377,
},
["Schlüssel des Kriegstrikes"] = {
260379,
},
["Azeritermächtigung"] = {
260380,
268539,
268632,
275507,
275511,
280769,
},
["Schnellziehen"] = {
260381,
260382,
459794,
473380,
1279347,
},
["Sturmtakler reizen"] = {
260383,
},
["Umformen"] = {
260384,
},
["Silas' Sphere of Transmutation (DNT)"] = {
260385,
},
["Von der Fähre springen"] = {
260388,
},
["Larve beschwören - Tobsuchtsanfall"] = {
260390,
},
["Larve beschwören"] = {
260391,
260411,
},
["Barricade Credit"] = {
260392,
},
["Tödliche Schüsse"] = {
260393,
260395,
269502,
},
["Lumber Credit"] = {
260394,
},
["Cosmetic - Hanging Skull"] = {
260396,
},
["Cosmetic - SitGround and Talk Breakable"] = {
260397,
},
["Cosmetic - Sit and Talk Breakable Effect"] = {
260398,
},
["Cosmetic - WASit01 and Talk Breakable"] = {
260399,
435509,
},
["Doppelpack"] = {
260402,
473370,
},
["Silas' Sphäre der Transmutation"] = {
260403,
},
["Schießbefehl"] = {
260404,
},
["Ende der Ansprache"] = {
260408,
263478,
},
["Versauerte Charge"] = {
260410,
260428,
},
["Goblinpionier"] = {
260413,
},
["Zuhörer fortschicken"] = {
260417,
},
["Larve vernichten"] = {
260418,
},
["Kabumm!"] = {
260419,
407701,
407715,
407838,
407839,
419629,
419630,
419631,
419632,
448666,
448681,
},
["Automatischen Angriff überschreiben"] = {
260422,
305739,
305740,
308613,
320724,
320732,
354295,
355796,
390757,
390761,
471484,
},
["Chakramgeschoss"] = {
260426,
267933,
279797,
},
["Hektischer Ansturm"] = {
260430,
},
["Leere schleudern"] = {
260432,
260434,
313279,
},
["Cosmetic - SitLow and Drink Breakable (Zandalari Bottle)"] = {
260433,
280988,
},
["Urinstinkte"] = {
260440,
265952,
279806,
279807,
279810,
},
["Larve beschwören - Ladung"] = {
260441,
},
["Urinstinkt: Wildheit"] = {
260442,
267104,
},
["Urinstinkt: Schnelligkeit"] = {
260443,
267133,
},
["Large Fetish Credit"] = {
260444,
},
["Small Fetish Credit"] = {
260445,
281299,
},
["Blutzecke beschwören - Ladung"] = {
260446,
},
["Fragmente von Uul"] = {
260448,
260449,
260451,
},
["Cosmetic - SitLow and Throw Seeds Breakable (Zandalari Sack)"] = {
260450,
},
["Cosmetic - Sit and Throw Seeds Breakable Effect"] = {
260452,
},
["Tentakel von Uul"] = {
260459,
260460,
260461,
260467,
},
["Berührung von Uul"] = {
260463,
},
["Ausbrechende Dunkelheit"] = {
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
["Destroying Circle Credit"] = {
260469,
},
["Cosmetic - SpecialUnarmed (With Target)"] = {
260470,
},
["Cosmetic - AttackUnarmed (With Target)"] = {
260471,
340726,
},
["Schriftrollenlieferung"] = {
260473,
},
["Rundschlag"] = {
260480,
},
["Unverwundbarkeitstotem beschwören"] = {
260482,
},
["Sauridenzauberschutz beschwören"] = {
260485,
},
["Ewige Flamme beschwören"] = {
260486,
},
["Flüsternde Irrwische beschwören"] = {
260487,
},
["AI Cast - Collecting"] = {
260489,
},
["Das ist kein Azerit!"] = {
260490,
},
["Questgeber zum Gehen anweisen"] = {
260492,
},
["Blood Tick Spawn Visual"] = {
260496,
},
["Portal analysieren"] = {
260497,
303795,
303874,
},
["Breakable WAStandEat 01"] = {
260503,
},
["Gischtschuss"] = {
260505,
260511,
260513,
},
["Die Schlacht um die Blutfeuerschlucht - Start"] = {
260507,
},
["Kill Credit: Defend the Hatching Egg"] = {
260510,
},
["Besorgtes Kind beschwören"] = {
260514,
},
["~Beschwörung aufrechterhalten: Besorgtes Kind"] = {
260515,
},
["~Beschwörung abbrechen: Besorgtes Kind"] = {
260517,
},
["Otto beschwören"] = {
260518,
},
["Otto ist in der Nähe"] = {
260519,
},
["~Dämonenerschaffer anpingen"] = {
260521,
},
["Otto ist unruhig"] = {
260523,
},
["Schockierende Entladung"] = {
260527,
264012,
264013,
266778,
},
["~Blitzableiter kosmetisch"] = {
260528,
},
["~Blitzableiter anvisieren"] = {
260529,
},
["Fischige Hände"] = {
260537,
},
["Gyneths Berührung"] = {
260539,
260546,
},
["~Blitzableitersteuerung"] = {
260540,
},
["Brennendes Gestrüpp"] = {
260541,
260547,
},
["Nuu"] = {
260543,
},
["Zauberstab"] = {
260544,
},
["Krone"] = {
260545,
},
["Sturmbarriere"] = {
260549,
337293,
337299,
382289,
382290,
1314519,
},
["Schattenstampfen"] = {
260550,
419624,
474206,
1239770,
},
["Seelendornen"] = {
260551,
267907,
267911,
267912,
},
["Soul Thorns (DEPRECATED)"] = {
260552,
260553,
260554,
},
["Interagierbar"] = {
260565,
},
["Verwandlung: Feuertotem"] = {
260571,
},
["~Honigbeflecktes Notizbuch entdeckt"] = {
260574,
260583,
},
["Voodoomasken beschwören"] = {
260577,
260579,
260580,
260581,
},
["Battle of Bloodfire Ravine - Start Event"] = {
260584,
},
["Schädlingsbekämpfung"] = {
260586,
},
["Blutpfropfen"] = {
260587,
260588,
},
["Hymne der Bindung"] = {
260589,
260595,
260596,
},
["Landarbeiter steuern"] = {
260590,
},
["Wilhelm als Fortbewegungsmittel nutzen"] = {
260591,
},
["~Honigbedeckten Stiefel entdeckt"] = {
260592,
260594,
},
["Zandalarisches Abbildamulett"] = {
260593,
},
["Kill Credit: Speak with Chronicler Kugro"] = {
260597,
},
["Abgründiger Zorn"] = {
260598,
},
["~Beschwörung abbrechen auf Erschaffer"] = {
260600,
},
["Erkundungsmarker"] = {
260601,
290484,
},
["~Honigbeflecktes Notizbuch entfernen"] = {
260603,
},
["Reaktiver Katalysator"] = {
260607,
260608,
260609,
},
["Gedankenbenebelndes Extrakt"] = {
260616,
260617,
},
["Schlamm werfen"] = {
260618,
1284660,
},
["Set Self to Phase"] = {
260620,
270767,
301743,
},
["Cosmetic - Parrot Pirate Hat"] = {
260621,
},
["Gallespeier"] = {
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
["Bürgermeister, Phasenausschlussaura"] = {
260656,
},
["Bürgermeister, Phasenausschlussaura beenden"] = {
260657,
},
["Seelenlösungsmittel"] = {
260672,
260673,
260674,
260675,
},
["~Brille auf Gorilla"] = {
260676,
},
["Alchemisten zum Gehen anweisen"] = {
260680,
},
["Cosmetic Explosion - Casting the First Stone"] = {
260682,
},
["Knochenbeben"] = {
260683,
},
["Toxische Mixtur"] = {
260684,
271845,
271846,
271849,
315807,
},
["G'huuns Verderbnis"] = {
260685,
},
["Kampfping"] = {
260689,
260690,
311553,
311554,
431854,
436276,
459361,
},
["Helfen"] = {
260693,
322064,
342888,
343954,
350208,
351499,
352978,
361223,
377375,
410174,
410175,
430254,
430626,
449764,
1224314,
},
["Dornenblitz"] = {
260697,
260701,
},
["Instabiles Runenmal"] = {
260702,
260703,
},
["Seelenfresserzustand"] = {
260704,
},
["Welle 0 - Stapel"] = {
260711,
},
["Spawn Wave 1"] = {
260715,
284791,
},
["Tradition des Hochbergs"] = {
260718,
},
["Welle 1 - Stapel"] = {
260719,
},
["Spawn Wave 2"] = {
260721,
},
["Kaja'mitermächtigung"] = {
260722,
260865,
260868,
260877,
261432,
262045,
287171,
},
["Tradition der Shal'dorei"] = {
260723,
},
["Tradition der Ren'dorei"] = {
260724,
},
["Tradition der Lichtgeschmiedeten"] = {
260725,
},
["Uuna Campfire Periodic"] = {
260726,
260727,
260730,
},
["Cosmetic Explosion - Ocular Extracts"] = {
260729,
},
["Cosmetic Explosion - Changing the Scenery"] = {
260731,
},
["Eichhörnchen freilassen"] = {
260732,
},
["Cosmetic Effects - Elric Whalgrene"] = {
260736,
260739,
},
["Cosmetic Effects - Smoky"] = {
260737,
},
["Azeritrückstände"] = {
260738,
273413,
282921,
282980,
282981,
282982,
298499,
},
["Spitze Nesseln"] = {
260741,
},
["Skalierungsmodifikator 130%"] = {
260742,
},
["Sterbliche Form"] = {
260750,
265067,
281706,
},
["Wütender Stockwächter"] = {
260751,
},
["Attack1H>Parry [DNT]"] = {
260752,
450618,
1216534,
1284955,
},
["Cosmetic - CombatAbility1H01 (Target Parry)"] = {
260754,
},
["Cosmetic - CombatAbility1H01Off (With Target)"] = {
260755,
},
["Cosmetic - CombatAbility1HBig01 (With Target)"] = {
260756,
},
["Strauchblase - Beute"] = {
260757,
},
["Jinson gerettet"] = {
260759,
260761,
},
["Metamorphose - Phase 2"] = {
260766,
},
["Metamorphose - Phase 3"] = {
260767,
},
["Transmut.: Strauch zu Blase"] = {
260770,
},
["Unfehlbarer Schuss"] = {
260771,
},
["Übles Ritual"] = {
260773,
},
["~Globus verschwinden lassen"] = {
260774,
},
["Geistermal"] = {
260775,
},
["~Busch verstecken"] = {
260776,
},
["Hängende Spinne"] = {
260777,
260778,
320532,
328118,
372846,
413182,
413184,
},
["Kill Credit: Find Jinson"] = {
260781,
260784,
},
["Bienenschwarm"] = {
260787,
308609,
},
["Jinson beschwören"] = {
260788,
},
["Lagerfeuer löschen"] = {
260794,
},
["Kokon zerbrechen"] = {
260795,
},
["Soul Eater Actionset"] = {
260796,
261121,
},
["Friedliebenden Gorilla befreien"] = {
260797,
262099,
},
["Sternschuss"] = {
260799,
282766,
},
["Bienenkönigin ehrenhalber"] = {
260800,
},
["~Eisenvorkommen - Medium"] = {
260803,
},
["Fokussierungsiris"] = {
260805,
370843,
370844,
1232411,
1232412,
1244514,
1250185,
},
["Phase aktualisieren"] = {
260807,
},
["Nachlassende Aura"] = {
260808,
260810,
},
["Blutzecke beschwören - Atem"] = {
260809,
},
["Larve beschwören - Atem"] = {
260812,
},
["Nicht mehr Bienenkönigin ehrenhalber"] = {
260818,
},
["Drohung des Verteidigers"] = {
260824,
},
["Bedienpult"] = {
260832,
},
["Totem auflösen"] = {
260833,
},
["Wachsamer Schlag"] = {
260834,
289642,
},
["Schicke Stiefel!"] = {
260841,
},
["[DND] Adventure Calls Flagging"] = {
260842,
},
["Begießen"] = {
260843,
},
["Liedstein kanalisieren"] = {
260844,
},
["Liedstein untersuchen"] = {
260845,
},
["Liedstein halten"] = {
260846,
},
["Todespilz einsammeln"] = {
260849,
},
["Liedstein zerstören"] = {
260850,
},
["~Begießen - Deckungszauber"] = {
260851,
},
["Iris beanspruchen"] = {
260852,
},
["Iris fallen lassen"] = {
260853,
260854,
},
["Tsunga befreien"] = {
260858,
},
["Bat Scene Static (DNT)"] = {
260860,
264222,
},
["Die Schlacht um die Blutfeuerschlucht - Weicherer Übergang"] = {
260864,
},
["Teleport: Schleier des Schicksals, 1. Insel"] = {
260866,
260867,
},
["Verirrten Bauer beschwören"] = {
260869,
261841,
},
["~Beschwörung aufrechterhalten: Verirrter Bauer"] = {
260870,
261842,
},
["~Beschwörung abbrechen: Verirrter Bauer"] = {
260871,
261843,
},
["Minenarbeiter beschwören"] = {
260872,
280496,
},
["Vulkanische Wut"] = {
260876,
},
["Eilementar"] = {
260887,
},
["Leerenunterdrückung"] = {
260888,
470126,
},
["Schleichende Fäulnis"] = {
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
["Unbegrenzte Macht"] = {
260895,
272737,
454391,
454394,
},
["Leerenboden untersuchen"] = {
260898,
},
["Seelenmanipulation"] = {
260900,
260907,
260923,
260926,
},
["Slow Test"] = {
260909,
},
["Hex Grid"] = {
260911,
},
["Cool bleiben!"] = {
260918,
260950,
261103,
},
["Stahlsturm"] = {
260924,
},
["~Kerze zurück"] = {
260927,
},
["~Kosmetisch - Pingulingschlittenstieben"] = {
260945,
},
["Uunas Finale"] = {
260947,
261160,
261161,
261188,
},
["~Kosmetisch - Geschoss"] = {
260948,
},
["Eiserner Blick"] = {
260953,
260954,
},
["Zauberwirkermaske"] = {
260975,
},
["Kopflaterne"] = {
260980,
},
["Versenkungsladung - Maschinenraum"] = {
260981,
},
["Zermürbende Furcht"] = {
260982,
},
["Stinkender Stiefel"] = {
260988,
},
["Den Donner bringen"] = {
260990,
},
["Ravasaurusreiten"] = {
260992,
},
["~Kosmetisch - Gefrorene Kugel"] = {
260996,
},
["Stinkender Schleim"] = {
261003,
},
["Nechala"] = {
261005,
261006,
},
["~Ravasaurusrennen - Sprungüberschreibung"] = {
261019,
},
["Zan'ya greift an!"] = {
261024,
},
["Hell leuchtende Kerze"] = {
261025,
261189,
},
["Inkarnation des Leids"] = {
261026,
},
["Wundersamer Wirbel"] = {
261028,
},
["Stiefel beschwören"] = {
261030,
},
["Videosequenz"] = {
261031,
265351,
315716,
316231,
},
["Stinkexplosion"] = {
261033,
261036,
},
["Genervt"] = {
261037,
302895,
326761,
338796,
},
["Der Sturm kommt"] = {
261040,
},
["Hektisches Graben"] = {
261043,
261054,
},
["Entferntes Starren"] = {
261055,
},
["Leon beschwören"] = {
261058,
261155,
},
["Up"] = {
261065,
},
["Down"] = {
261066,
},
["Left"] = {
261067,
},
["Right"] = {
261068,
},
["Fürchterlicher Gestank"] = {
261082,
261083,
},
["Hurrikansturz"] = {
261088,
261092,
261107,
261167,
261186,
},
["Das Torcanata"] = {
261089,
},
["Oberdeck erreichen - Phase 2"] = {
261094,
},
["Ungezieferparade"] = {
261095,
261099,
},
["Ungeziefer beschwören"] = {
261096,
261098,
},
["Credit - Chest Looted"] = {
261097,
261229,
267259,
},
["Zum Hinterhaltszenario teleportieren (Allianz)"] = {
261105,
},
["Henkerschlinge"] = {
261106,
261108,
261428,
},
["Ersatzspeere"] = {
261116,
},
["Fantastisches Phantom"] = {
261117,
},
["Versenkungsladung - Hauptwaffe"] = {
261119,
},
["Torcanata"] = {
261133,
279269,
},
["Grün"] = {
261139,
},
["Auf Fledermaus aufsteigen"] = {
261145,
},
["Jagdnetz"] = {
261148,
261150,
},
["Die Jagd ist eröffnet"] = {
261149,
},
["Todeswall"] = {
261156,
261158,
274232,
290686,
1299379,
},
["Flamme von Torcali"] = {
261157,
},
["Versenkungsladung - Befehlsstand"] = {
261159,
},
["Berserkerschlag"] = {
261163,
},
["Auslöschung der Gnome"] = {
261164,
261740,
},
["Ende des Fledermausritts"] = {
261176,
},
["Knisternder Frost"] = {
261183,
},
["Armee der gefrorenen Toten"] = {
261194,
261197,
},
["Herzhafter Grog"] = {
261196,
},
["Dämonenerschaffer beschwören"] = {
261202,
},
["Schimmernde Stöße"] = {
261216,
261218,
},
["Giftiges Erbrechen"] = {
261217,
},
["Auserlesene Ausweidung"] = {
261219,
},
["Goblintrupp, zum Angriff!"] = {
261223,
},
["Goblintrupp - Roxie"] = {
261224,
},
["Goblintrupp - Bloxie"] = {
261225,
},
["Goblintrupp - Loxie"] = {
261226,
},
["Robuste Spitzhacke"] = {
261227,
},
["Geisterfährtenleser"] = {
261228,
1290382,
},
["Greifhakengewehr"] = {
261230,
261244,
},
["Kosmetisch - Greifhakengewehr"] = {
261240,
},
["Stellarrefraktion"] = {
261247,
261255,
},
["Blaue Stellarrefraktion"] = {
261248,
},
["Grüne Stellarrefraktion"] = {
261249,
},
["Rote Stellarrefraktion"] = {
261250,
},
["Gelbe Stellarrefraktion"] = {
261251,
},
["Runder Stellarrefraktor"] = {
261252,
},
["Eckiger Stellarrefraktor"] = {
261253,
},
["Gezackter Stellarrefraktor"] = {
261254,
},
["Azeritdetektor"] = {
261256,
},
["Seelenrüstung"] = {
261264,
271590,
},
["Eisenborkenschild"] = {
261265,
},
["Fläschchen Hibbel-Mojo"] = {
261269,
261271,
},
["Reverse General Trigger 9"] = {
261281,
289891,
291941,
},
["~Torcanata Kontrollpunkt 01"] = {
261300,
},
["~Torcanata Kontrollpunkt 02"] = {
261303,
},
["~Torcanata Kontrollpunkt 03"] = {
261304,
},
["~Torcanata Kontrollpunkt 04"] = {
261305,
},
["~Torcanata Kontrollpunkt 05"] = {
261306,
},
["Zubeißen für die Wissenschaft"] = {
261313,
},
["TORCANATA!"] = {
261315,
},
["Uunas Lichtstrahl"] = {
261316,
},
["Fusionsstoß"] = {
261331,
},
["Uunas Auslöser"] = {
261332,
261333,
261334,
261335,
261336,
261338,
261339,
261340,
},
["Einsatztafel"] = {
261341,
},
["Fusionskern verlassen"] = {
261345,
261738,
261775,
316691,
316694,
316705,
},
["Verlorenes Katzenspielzeug"] = {
261361,
261362,
},
["Schnurren"] = {
261364,
},
["Manakratzer"] = {
261365,
},
["Ominöse Kugel"] = {
261370,
},
["Analyseimpuls"] = {
261378,
},
["Das Schwarmbewusstsein"] = {
261395,
261400,
},
["Vereintes Schwarmbewusstsein"] = {
261396,
292555,
},
["Fireball"] = {
261403,
433855,
433856,
433858,
},
["Despawn Shroom"] = {
261404,
},
["Pilz verbergen"] = {
261405,
},
["Fiery Blaze"] = {
261406,
},
["Umarmung"] = {
261407,
},
["Transmutationssteine"] = {
261416,
261594,
},
["Update Gorilla Gorge Phase"] = {
261419,
},
["Larve erschaffen"] = {
261422,
},
["Spiritueller Verjüngungstrank"] = {
261423,
307194,
354568,
354706,
},
["Trank des versteckten Geistes"] = {
261424,
},
["Liebesvoodoo"] = {
261425,
},
["Blutfeuerschlucht - Talanji"] = {
261426,
},
["Talanji an der Blutfeuerschlucht"] = {
261427,
},
["Silberbolzen"] = {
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
["Kroggbestätigung"] = {
261430,
},
["Boshafter Kriegsbasilisk"] = {
261433,
261434,
},
["Liebesvoodoo - Deckungszauber"] = {
261436,
},
["Mecha-Mogul Mk2"] = {
261437,
274621,
},
["Zehrender Treffer"] = {
261438,
},
["Virulenter Erreger"] = {
261439,
261440,
261441,
},
["Silberintarsie"] = {
261442,
},
["Versilberter Schlag"] = {
261443,
},
["Cosmetic - SitGround and Drink Breakable (Tankard)"] = {
261444,
},
["Schmerzblitz"] = {
261445,
268281,
},
["Vitalitätstransfer"] = {
261446,
267953,
},
["Eitrige Vitalität"] = {
261447,
},
["Kosmetischer Funke"] = {
261457,
261458,
},
["Kosmetische Resonanz"] = {
261459,
261460,
261489,
},
["Kosmetische Transformation"] = {
261461,
},
["Create Area Trigger - Transformation Credit"] = {
261462,
261566,
},
["Rezept: Silas' Sphäre der Transmutation"] = {
261463,
},
["Erstes Kaja'mitdampfventil"] = {
261469,
},
["Hexenschuss"] = {
261479,
262094,
},
["Silberschrapnell"] = {
261482,
261483,
263231,
},
["Falkenforst - Erzählstundenaura"] = {
261484,
},
["Talanji beschwören - Hafentour"] = {
261485,
},
["Talanji ist in der Nähe"] = {
261486,
},
["Minenlore fahren"] = {
261487,
270834,
},
["Allgemeiner Auslöser 6 für Selbst"] = {
261490,
},
["Segen der Hingabe"] = {
261492,
},
["Um Hilfe bitten"] = {
261499,
},
["Q: 50138 Talanji anpingen - 3"] = {
261500,
},
["Interact - Doodad & Creature Test - Quest Complete Spell"] = {
261501,
},
["Interact - Doodad & Creature Test - Quest Complete Display Spell 01"] = {
261502,
},
["Q: 50138 Talanji anpingen - 2"] = {
261503,
},
["Interact - Doodad & Creature Test - Quest Complete Display Spell 02"] = {
261504,
},
["Q: 50138 Talanji anpingen - 1"] = {
261505,
},
["Heftiger Schuss"] = {
261507,
261787,
},
["Umklammerung"] = {
261509,
261512,
281472,
},
["Bluttrollseilstrahl"] = {
261513,
},
["G-Schützturm"] = {
261516,
},
["Käfigfall"] = {
261520,
},
["G-Schützturm-Treffer"] = {
261526,
},
["~Client-Szene"] = {
261530,
261637,
261852,
261853,
},
["Heilungsbot"] = {
261531,
},
["Vorsichtig kratzen"] = {
261533,
261534,
},
["Fass werfen (Zandalari)"] = {
261535,
},
["~Metfass auslösen"] = {
261537,
},
["Fass tragen (Zandalari)"] = {
261538,
},
["Talanji, Erläuterung"] = {
261541,
261549,
265711,
},
["Frischer Minzatem"] = {
261542,
311103,
},
["Leere Phiole herstellen"] = {
261543,
},
["Leere Phiole zerstören"] = {
261544,
},
["Schleim sammeln"] = {
261545,
335123,
1218530,
},
["~Schleim sammeln, Aktivierung"] = {
261546,
},
["Geistige Stille"] = {
261547,
},
["Schreckensheulen"] = {
261552,
261560,
261718,
},
["Schaum sammeln"] = {
261554,
261555,
},
["Gravibombe 3000"] = {
261556,
261561,
261562,
261623,
261788,
},
["Kosmetisch - Hoch sitzen und sprechen - Zerbrechlich"] = {
261557,
},
["Welle Kolosse beschwören"] = {
261559,
},
["Dorfbewohner anpingen"] = {
261569,
263649,
},
["Clear Tracking Quests"] = {
261573,
261643,
271851,
273248,
273938,
273939,
273940,
326081,
},
["Kondensierte Essenz"] = {
261575,
261597,
261600,
278224,
278225,
},
["Wassereimer tragen"] = {
261577,
417326,
},
["Spielzeug auf Golem"] = {
261590,
},
["Kosmetisch verschwinden lassen"] = {
261596,
},
["~Einfache 200 Bedrohung"] = {
261599,
262207,
},
["Stanzpfeife"] = {
261602,
},
["Plumpsklofeuer"] = {
261603,
},
["Zehrende Geister"] = {
261605,
261630,
261632,
},
["Käfigknacker"] = {
261606,
},
["Training Dummy - Ogre Male Mask"] = {
261607,
},
["Sprenggranaten"] = {
261608,
261609,
261611,
},
["Ihr macht das toll!"] = {
261613,
357646,
},
["Eilsendung"] = {
261616,
390599,
1230335,
},
["Stanzpfeife überprüfen"] = {
261617,
},
["Kosmetisch - Pandarisches Buch lesen (Zandalari)"] = {
261619,
},
["Honigkick"] = {
261620,
},
["Hologram-ify (Purple, 90% Alpha, No Fade In)"] = {
261627,
},
["Griff des Zwielichts"] = {
261629,
},
["Schneidestrahl"] = {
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
["Sucherschuss"] = {
261634,
261640,
261649,
},
["Steinschildtrank"] = {
261635,
},
["Pterrordax füttern"] = {
261639,
261647,
},
["Arachnobombe 2.0"] = {
261648,
261790,
},
["Einsatztafel der Allianz"] = {
261654,
},
["Einsatztafel der Horde"] = {
261655,
},
["Wollusttrank"] = {
261656,
},
["Sethrakritual"] = {
261661,
},
["Gestohlenes Azerit erschaffen"] = {
261663,
},
["Leerenunterdrückung 2"] = {
261666,
},
["Flugfackler zerschmettert"] = {
261668,
},
["Dunkle Woge"] = {
261669,
261670,
261672,
261674,
261675,
1295603,
1295606,
},
["Stygischer Mahlstrom"] = {
261679,
261680,
261681,
},
["Rauchgranate werfen"] = {
261695,
},
["Airship Cannon Blast Cosmetic Effect"] = {
261696,
},
["Kaskadierender Blitzimpuls"] = {
261697,
261793,
},
["Validated Completion Event"] = {
261698,
},
["Stachelfrucht"] = {
261699,
},
["Kosmetische Betäubung"] = {
261700,
},
["Würgevortex"] = {
261701,
261770,
261771,
},
["Mail Sorting Credit Small"] = {
261702,
},
["Mail Sorting Credit Large"] = {
261703,
},
["Fleischwagen"] = {
261705,
281554,
},
["Zandalarispeerwurf"] = {
261709,
},
["Seuchenkanister"] = {
261723,
261724,
},
["Bienenvergrößerungsfeld"] = {
261727,
261733,
261800,
},
["Flammenwerfer-\"Regeneration\""] = {
261728,
},
["Signalleuchtfeuer setzen"] = {
261729,
261736,
},
["Schaufelschlitzer"] = {
261730,
},
["Sägewehr"] = {
261731,
},
["Blendender Sand"] = {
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
["Scheuernder Sand"] = {
261735,
272655,
274207,
278711,
387217,
1299241,
1310302,
},
["Xplodiumsprengsatz"] = {
261739,
261741,
261743,
},
["Wogende Gezeiten"] = {
261742,
},
["~Abseilstrickaura"] = {
261744,
},
["Cala Strategize Kill Credit"] = {
261749,
},
["Jangalar Strategize Kill Credit"] = {
261750,
},
["Totheslasor"] = {
261752,
},
["Poor Defenseless Person"] = {
261754,
261757,
},
["Silithidenminidrohne"] = {
261755,
},
["Sitting + Fishing"] = {
261761,
266042,
281526,
},
["Einsatztafeln verfolgen"] = {
261764,
},
["Sprengsätze platzieren"] = {
261765,
273176,
273177,
},
["Innere Stärke"] = {
261767,
261769,
272347,
},
["Schleier des Loas"] = {
261768,
},
["Outrage"] = {
261778,
},
["Kill Credit - Essence of Storms - POI Boss"] = {
261781,
},
["Tarnung des Schlangenpirschers"] = {
261782,
},
["[PH] Temporary Boss Emote"] = {
261784,
407193,
1237119,
1237183,
},
["Schürfer antreiben"] = {
261785,
},
["Giftiger Fangzahn"] = {
261798,
},
["Niederen Luftelementar beschwören"] = {
261799,
},
["Cosmetic - Water Splash on Landing Interrupt (Large)"] = {
261802,
},
["Hir'eek - Switch to Seat 3"] = {
261803,
},
["Hir'eeks Wurf"] = {
261805,
},
["Evakuieren!"] = {
261807,
261808,
283805,
283970,
308046,
},
["Der Pakt des Falkners"] = {
261809,
},
["Gewinnungsschlag"] = {
261811,
},
["Leonard rufen"] = {
261812,
},
["Erhabenen Luftelementar beschwören"] = {
261813,
},
["Großen Luftelementar beschwören"] = {
261814,
},
["Niederen Sandelementar beschwören"] = {
261815,
},
["Erhabenen Sandelementar beschwören"] = {
261816,
},
["Großen Sandelementar beschwören"] = {
261817,
},
["Eye of Aman'thul Credit"] = {
261818,
},
["Zufallseffekt: Ich trage ein Amulett"] = {
261819,
},
["Aura: Ich trage ein Amulett"] = {
261820,
},
["Heugabelstoß"] = {
261823,
},
["Säbelschnitt"] = {
261827,
277399,
},
["Starke Deckung"] = {
261828,
},
["Zustand: Grüne Kugel"] = {
261831,
},
["Anmut des Falken"] = {
261834,
},
["Pfeife geben"] = {
261837,
},
["Wilhelm ist verletzt"] = {
261839,
},
["Erkundung abgeschlossen"] = {
261844,
},
["Tod der Bienenkönigin"] = {
261847,
},
["Barrikaden zerstört"] = {
261849,
},
["Mail Sorting Credit Mythic"] = {
261855,
},
["Windrufen"] = {
261858,
},
["Lied des Schicksals"] = {
261859,
},
["Schneidender Schlag"] = {
261861,
},
["KI-Zauber - Hungrigen Pterrordax beschwören - Außerhalb der Stadt"] = {
261862,
},
["KI-Zauber - Hungrigen Pterrordax beschwören - In der Stadt"] = {
261863,
},
["Pilzatem"] = {
261864,
415253,
},
["Rasender Rausch"] = {
261867,
266209,
},
["Kleine Spende geben"] = {
261869,
},
["Mittlere Spende geben"] = {
261870,
},
["Große Spende geben"] = {
261871,
},
["Falle werfen"] = {
261874,
261878,
276006,
287210,
377852,
},
["KI-Zauber - Kleine Spende"] = {
261875,
},
["KI-Zauber - Mittlere Spende"] = {
261876,
},
["KI-Zauber - Große Spende"] = {
261877,
},
["Stahlkieferfalle"] = {
261882,
},
["Cage Open Credit"] = {
261885,
},
["Sanft drücken"] = {
261890,
261891,
},
["Abreibung"] = {
261894,
},
["In Honig eingeschlossen"] = {
261895,
},
["Verletzung vortäuschen"] = {
261896,
},
["Honig zertrümmern"] = {
261898,
},
["Voodooaggressionsformel"] = {
261899,
},
["Key Obtained Credit"] = {
261903,
},
["Panzer verstärken"] = {
261904,
},
["Kosmetisch - Kroggschlaf"] = {
261905,
},
["Bestienklauen"] = {
261907,
261924,
},
["Honigschleimphiole herstellen"] = {
261908,
},
["Schneidender Hieb"] = {
261910,
},
["Azeroth-Skalierungsaura"] = {
261912,
},
["Blitzschnelle Reflexe"] = {
261917,
},
["Cosmetic - Stage Fire"] = {
261918,
},
["Cosmetic - Stage Spotlight"] = {
261923,
},
["Durch Voodoo in Wut versetzt..."] = {
261926,
},
["Huiteco beschwören"] = {
261930,
261937,
},
["Huiteco entfernen"] = {
261931,
},
["Huitecos Aura abbrechen"] = {
261933,
},
["Tanzfläche des großen Stylechecks"] = {
261935,
},
["Scheinwerfer des großen Stylechecks"] = {
261938,
},
["Flammen des großen Stylechecks"] = {
261939,
},
["Sprungansturmpunkt"] = {
261940,
272747,
},
["Vergammeltes Fleisch"] = {
261942,
261945,
384953,
384961,
384974,
},
["Cosmetic - SitGround - Lower Body Anim Kit - Breakable"] = {
261943,
},
["Selbst anpingen"] = {
261944,
364242,
419373,
424043,
441851,
453346,
1288334,
},
["Credit - Ballaster Rescued"] = {
261946,
},
["Faust des Weißen Tigers"] = {
261947,
261977,
261978,
},
["Silithidenansturm"] = {
261949,
261950,
261958,
261959,
},
["Krogggift"] = {
261951,
},
["Schnuckie aufheben"] = {
261952,
},
["Brutaler Wirbelwind"] = {
261962,
},
["Cosmetic - In Love Heart State (No Sound)"] = {
261964,
},
["Cosmetic - ArtBowLoop - Full Body No Head Anim Kit - Breakable"] = {
261965,
},
["Cosmetic - SitMed and Laugh Breakable"] = {
261969,
},
["Cosmetic - Sit and Laugh Breakable Effect"] = {
261970,
},
["Ausrüstung geben"] = {
261972,
},
["Wilde Hiebe"] = {
261973,
},
["Gezackte Mandibel"] = {
261976,
264209,
264210,
},
["Schnuckie"] = {
261981,
1224434,
},
["Wildheit des Rudels"] = {
261983,
},
["Arbeitender Schmied"] = {
261985,
},
["Else anpingen"] = {
261987,
},
["~Effektive Werbung: Fehlschlag-Gespräch"] = {
261990,
},
["~Spielercharakter-Anzeige"] = {
261992,
},
["Silithus Airships Quest Invisibility 27"] = {
261999,
},
["Gerissenheit des Rudels"] = {
262001,
},
["Köder im Wasser"] = {
262003,
},
["~'Besänftigen' abbrechen"] = {
262005,
},
["Voller Harpunen"] = {
262008,
},
["Feindseligen Bürger beschwören"] = {
262010,
},
["Boots Obtained Credit"] = {
262012,
},
["Gauntlet Obtained Credit"] = {
262013,
},
["Sword Obtained Credit"] = {
262015,
},
["Fettflinte"] = {
262019,
267980,
280455,
463777,
463780,
},
["Curiass Obtained Credit"] = {
262020,
},
["Hexenschuss halten"] = {
262021,
},
["Protodrache des gefürchteten Gladiators"] = {
262022,
},
["Protodrache des düsteren Gladiators"] = {
262023,
},
["Protodrache des berüchtigten Gladiators"] = {
262024,
},
["Bleicher Protodrache des Gladiators"] = {
262025,
},
["Grüner Protodrache des Gladiators"] = {
262026,
},
["Protodrache des verderbten Gladiators"] = {
262027,
},
["Goldener Protodrache des Gladiators"] = {
262028,
},
["Out of Bounds - 02 - Summon Visual: You Were Warned"] = {
262033,
},
["Kaja'mitentzug"] = {
262036,
},
["Credit - Gun Looted"] = {
262037,
},
["~Taeliaklon verschwinden lassen"] = {
262039,
},
["8.0 Carry Hay"] = {
262042,
},
["Tektonische Neuanpassung"] = {
262047,
},
["Wels treten"] = {
262049,
},
["Event Delay"] = {
262050,
262051,
262052,
262053,
},
["Handkanone"] = {
262058,
271440,
277290,
398632,
},
["~Süßwassereinsiedler Verfolgungsaura"] = {
262059,
},
["Hat einen Fisch gefangen"] = {
262060,
},
["Nachtgeborener"] = {
262061,
},
["Hochbergtauren"] = {
262063,
},
["Lichtgeschmiedeter Draenei"] = {
262064,
},
["Aufgeladener Schild"] = {
262066,
263628,
1227275,
},
["~TH-Gespräch erschaffen"] = {
262068,
309810,
},
["Bewegung über ballistische Flugbahn"] = {
262069,
262070,
},
["Nasenbluten"] = {
262076,
},
["Kopf platzieren"] = {
262077,
},
["Totemverbindung"] = {
262081,
},
["Körperliche Rekonstruktion"] = {
262082,
},
["Unerforschtes Gebiet"] = {
262086,
262087,
262088,
262141,
284674,
292374,
292375,
},
["P0-W3R-Verstärkerplattform verlassen"] = {
262091,
},
["Dämpfe einatmen"] = {
262092,
},
["Fleisch zerteilen"] = {
262093,
262095,
},
["Essenz der Stürme"] = {
262103,
287111,
},
["Herz fassen"] = {
262104,
},
["Verbündete anpingen"] = {
262106,
},
["Verbannung aus dem Reich des Todes"] = {
262109,
262148,
},
["Meisterschaft: Tiefe Wunden"] = {
262111,
},
["Rufen des Sturms"] = {
262113,
262116,
262184,
},
["~Quest Bienchen summ herum abgeschlossen"] = {
262118,
},
["Schwerer Illusionsstaub"] = {
262119,
},
["Leichter Illusionsstaub"] = {
262120,
},
["Zusammengebunden"] = {
262121,
},
["Beschworene verschwinden lassen und Aktualisierungsphase"] = {
262123,
},
["Kosmetisch - Brutosaurusliebe"] = {
262124,
},
["Murloctreiber"] = {
262126,
},
["Kroggknurren"] = {
262129,
},
["Crawg Reposition 1"] = {
262130,
},
["Todesröcheln"] = {
262131,
},
["Amaka gefressen"] = {
262132,
},
["Kroggsprungboss"] = {
262133,
262134,
262135,
262137,
},
["Kroggs befreien"] = {
262136,
},
["Gefräßige Klauen"] = {
262142,
262143,
1306333,
1306335,
1306338,
1306341,
1306342,
},
["Gespräch beenden"] = {
262160,
},
["Andere sehen"] = {
262163,
},
["Dissolve Out"] = {
262165,
},
["Blutschwärmer beschwören"] = {
262167,
},
["Spektraler Wolfsbiss"] = {
262168,
277059,
},
["Wyvern beschwören"] = {
262172,
262183,
},
["Bedienstetenpause"] = {
262175,
},
["In den Sturm"] = {
262177,
},
["Zylinder"] = {
262182,
455574,
1305997,
},
["Jani Cache 01 - Wrap Up 01"] = {
262193,
262961,
266145,
},
["Schriftrolle der Heilung"] = {
262194,
},
["Stiefel der Geschwindigkeit"] = {
262195,
},
["Hartnäckigkeit des Rudels"] = {
262197,
},
["Hammers - Forgemaster Zak'aal"] = {
262201,
},
["Communing with Jani Clean-up"] = {
262203,
262410,
262564,
262919,
262934,
262935,
266166,
266168,
266194,
266196,
266284,
268284,
},
["Gigantische Liebe"] = {
262204,
},
["Interaktionswechsel"] = {
262209,
},
["Rezans Zorn"] = {
262210,
},
["Blutbeschwörungen"] = {
262212,
262214,
262215,
},
["Zerquetschende Tentakel"] = {
262216,
},
["Blutbefehl"] = {
262219,
},
["Talanjiphasenwechsel"] = {
262223,
262224,
},
["Gedankenraubfluch"] = {
262229,
},
["Vom Licht geblendet"] = {
262250,
341701,
345263,
1230926,
},
["Hauender Schrecken"] = {
262255,
262256,
},
["Gekochtes Fleisch"] = {
262257,
},
["Wandlungsserum"] = {
262259,
263066,
466901,
},
["Honigelementar"] = {
262261,
},
["Flüchtiges Blut"] = {
262263,
273652,
274413,
1225044,
1225046,
1226528,
},
["Cosmetic - Cowering with Seagull on Head"] = {
262264,
262267,
},
["Ätzende Verbindung"] = {
262266,
262268,
262270,
1214735,
1214736,
1214737,
},
["Alleria Creates Rift"] = {
262272,
},
["Tophat"] = {
262273,
},
["Heftiges Hauen"] = {
262274,
262277,
},
["Was ich von Euch halte"] = {
262275,
},
["Gezeitenvitalität"] = {
262276,
},
["Verhext"] = {
262278,
264840,
272229,
1255268,
},
["Mörser von Burg Stromgarde"] = {
262279,
262884,
275761,
},
["Erschütterungsgranate"] = {
262282,
262284,
262287,
271793,
271794,
281621,
463785,
463786,
463790,
463796,
},
["Schockwellenstampfer"] = {
262288,
},
["Fauliges Erbrechen"] = {
262291,
262292,
},
["Schimärenenergiesteuerung"] = {
262293,
},
["Credit: First Statue"] = {
262294,
},
["Credit: Second Statue"] = {
262295,
},
["Credit: Third Statue"] = {
262296,
},
["Lastkrogg"] = {
262297,
},
["Cosmetic - Alpha State 75% (Allow While Dead)"] = {
262298,
},
["Credit: First Statue Totem"] = {
262299,
},
["Credit: Second Statue Totem"] = {
262300,
},
["Credit: Third Statue Totem"] = {
262301,
},
["Cosmetic - Explode, then Burn (Small)"] = {
262302,
},
["Credit - Flask of Viscous Mojo"] = {
262306,
},
["Zum Sucheraußenposten teleportieren"] = {
262312,
},
["Stinkendes Miasma"] = {
262313,
274408,
274409,
},
["Fäulnisanfall"] = {
262314,
274417,
},
["Dreckige Klingen"] = {
262316,
262326,
277223,
277224,
},
["Himmelsraptorfeder drücken"] = {
262320,
},
["Rehbalg drücken"] = {
262321,
},
["Ritual  Fetish Credit One"] = {
262322,
},
["Ritual  Fetish Credit Two"] = {
262323,
},
["Teilzeitsturmrufer"] = {
262324,
},
["Ritual  Fetish Credit Three"] = {
262325,
},
["Talanji Credit"] = {
262328,
},
["Verklingen des Sturms"] = {
262329,
},
["Sturmgepeitscht"] = {
262330,
291576,
},
["Baines Helm"] = {
262331,
},
["Blutpirschen"] = {
262336,
262343,
},
["Letzte Frage - Informationen raushämmern"] = {
262344,
},
["Statikimpuls"] = {
262347,
300494,
434604,
434611,
434612,
},
["Verderbendes Totem"] = {
262351,
},
["Skydive Blackout Area Trigger Marker"] = {
262358,
},
["No Falling Damage"] = {
262359,
},
["Verführerische Essenz"] = {
262364,
},
["Suche nach reifen Kapseln"] = {
262368,
},
["Verderbnis verschlingen"] = {
262370,
},
["Mine Detection - Fixating"] = {
262372,
275097,
},
["Säulenfragmente beschwören"] = {
262373,
},
["Säulenfragmentgeschoss"] = {
262374,
},
["Verwüster fahren"] = {
262376,
265117,
},
["Ranzige Raserei"] = {
262378,
},
["Mine Detection - Emerge"] = {
262380,
},
["Fragmente verschwinden lassen"] = {
262381,
},
["Kriechermine absetzen"] = {
262382,
262383,
262384,
},
["Azeritrückstoß"] = {
262385,
},
["Groteskes Festmahl"] = {
262390,
262393,
262411,
},
["Schattenkanalisierung V2"] = {
262394,
286727,
},
["Give Ashton Potion Credit"] = {
262403,
},
["Blick der Unterbrechung"] = {
262407,
262408,
},
["Thumper Thump - Small Add"] = {
262415,
},
["Cosmetic - Spellcast (With Target)"] = {
262427,
},
["Cosmetic - MountSpecial (With Target)"] = {
262428,
},
["Metstrahl"] = {
262429,
267465,
},
["Senkrechtstarter"] = {
262430,
262435,
262436,
},
["Ensemble: Geistesqualgewandung"] = {
262431,
},
["Ensemble: Tundratrotzrüstung"] = {
262432,
},
["Ensemble: Gewand der Purpurschildwache"] = {
262433,
},
["Ensemble: Goldrückenplatte"] = {
262434,
},
["JKL - Overwrite test"] = {
262437,
},
["Sprache: Shalassisch"] = {
262439,
},
["Zandalaribootsdienst nutzen"] = {
262441,
},
["Das Postamt"] = {
262442,
},
["Rums des Stampfers"] = {
262444,
},
["Stinkbomben tragen"] = {
262445,
},
["Voodookessel"] = {
262446,
},
["Voodoo Cauldron Kill Credit"] = {
262447,
},
["Zielkreis"] = {
262448,
},
["Rastakhan verschwinden lassen"] = {
262450,
262598,
},
["Rastakhan Gebietsauslöser"] = {
262451,
262599,
},
["Sprache: Thalassisch (Allianz)"] = {
262454,
},
["Thumper Thump - Despawn Bunny"] = {
262455,
},
["Flugzeuggeräusch bei Versorgungsgüterabwurf"] = {
262457,
},
["Tot"] = {
262458,
265629,
405307,
408284,
415697,
440307,
456679,
},
["Big Hunter Mon Wrap Up"] = {
262459,
262460,
},
["Rastakhans Sichtaura"] = {
262461,
},
["Rastakhans Sichtaura abbrechen"] = {
262462,
},
["FLAMMENWERFER!"] = {
262463,
262471,
},
["Knall-o-mat-Splitterbombe"] = {
262464,
262469,
262470,
},
["Geziefervernichter"] = {
262465,
269305,
},
["Tragbarer Bunker der Raunacken"] = {
262467,
262578,
262585,
},
["Kleinen Wurm beschwören"] = {
262468,
},
["Wurm erschaffen"] = {
262474,
262475,
},
["Boot nach: Schreckensperle"] = {
262476,
278239,
},
["Mugambala, bitte melden"] = {
262477,
278394,
},
["Bunny Dust Cosmetic"] = {
262478,
},
["Schreckensperle validieren"] = {
262479,
},
["Rastari validieren"] = {
262480,
},
["Rastari verlassen"] = {
262481,
},
["Schreckensperle verlassen"] = {
262482,
},
["Jarkadiax' Blick"] = {
262492,
262549,
},
["Cosmetic - Stink Bomb 30 sec (RMV)"] = {
262495,
},
["Sur'jans heilige Rüstung"] = {
262496,
},
["Sur'jans Ritualdolch"] = {
262498,
262519,
},
["Azerite Captured - Alliance Cosmetic FX"] = {
262508,
},
["Azeritherzsucher"] = {
262510,
262513,
262515,
262516,
281534,
},
["Azerite Captured - Horde Cosmetic FX"] = {
262512,
},
["Erfahrener Ausguck"] = {
262518,
},
["Slumbewohner anpingen"] = {
262520,
},
["Automatischer Sprengstoffauswerfer"] = {
262523,
},
["Sprengstoff auswerfen"] = {
262524,
296959,
296973,
},
["Slumbewohner beschwören"] = {
262527,
},
["[NOT USED] AI Cast - Summon Gonk Vehicle - In Lair of Gonk"] = {
262528,
},
["[NOT USED] Accompany Gonk"] = {
262529,
262842,
},
["Falken starten lassen"] = {
262530,
262553,
263339,
263340,
263355,
},
["Falken halten"] = {
262531,
262532,
262626,
263337,
263342,
},
["_JKL - Revert Test"] = {
262533,
},
["Schwarzlochbombe"] = {
262534,
262535,
262536,
262601,
},
["Falken beschwören"] = {
262550,
313620,
},
["Ankylodongestalt"] = {
262551,
},
["Säbelhauergestalt"] = {
262552,
287362,
},
["Rastakhan beschwören"] = {
262555,
274243,
279795,
279796,
279808,
},
["Spotthaltung"] = {
262560,
},
["Gral geht"] = {
262562,
},
["Schwebende Blase"] = {
262566,
},
["Hut des Trollhändlers"] = {
262567,
262583,
},
["Seemannsgarn: Haken beschwören"] = {
262570,
262651,
262704,
},
["Bailey beschwören"] = {
262572,
},
["Seil abbrechen"] = {
262576,
453125,
},
["Hasen werfen"] = {
262579,
262584,
262586,
},
["Duellbeginn!"] = {
262581,
262754,
},
["Geistheilung kanalisieren - Brodelnde Küste"] = {
262582,
},
["Tragbaren Bunker der Raunacken verlassen"] = {
262587,
},
["Antäuschen"] = {
262590,
262785,
},
["Karawanenbrutosaurus beißen"] = {
262592,
},
["Hängender Hase"] = {
262595,
},
["Ping Units 03"] = {
262596,
},
["Zerrissene Rüstung"] = {
262600,
},
["Obere Spiere halten"] = {
262602,
},
["Duellaura abbrechen"] = {
262603,
},
["Zephyriumstrahl"] = {
262607,
262616,
},
["Löscht..."] = {
262609,
},
["Beschwertes Netz"] = {
262610,
276096,
358642,
},
["Ölbombe"] = {
262611,
262615,
},
["Kreuzfahrerschild"] = {
262617,
},
["Zephyrschlag"] = {
262619,
262621,
},
["Beschwörung aufrechterhalten: Mankrik"] = {
262620,
},
["Beschwörung abbrechen: Mankrik"] = {
262623,
},
["Elementargeister"] = {
262624,
262629,
262717,
},
["Säurephiole"] = {
262625,
284273,
},
["'Zwilling' beschwören"] = {
262633,
},
["Silithusepilog der Allianz"] = {
262638,
},
["Silithusepilog der Horde"] = {
262640,
},
["Passagier absetzen"] = {
262643,
},
["Erste Duellvorbereitungen"] = {
262645,
},
["Hut des Händlers stehlen"] = {
262646,
},
["Bubble Visual"] = {
262650,
},
["Seemannsgarn: Haken verschwinden lassen"] = {
262654,
},
["Pterrordaxgestalt"] = {
262657,
265524,
},
["The Great Hat Robbery Wrap Up"] = {
262659,
262660,
},
["Ralf beschwören"] = {
262662,
262864,
},
["Zurückgedrängt"] = {
262664,
262726,
},
["Burning Adrenaline"] = {
262666,
},
["Gebrüll"] = {
262668,
274299,
316853,
466716,
1266759,
},
["Hotte beschwören"] = {
262672,
},
["Kielholen"] = {
262673,
262674,
262677,
262678,
278540,
},
["Psychische Qualen"] = {
262682,
262685,
262693,
},
["Tollkühner Stoß"] = {
262684,
},
["BomBot 9000"] = {
262688,
262702,
},
["Großes Finale"] = {
262695,
262853,
472293,
472294,
},
["IGC - Suppress Transform Test"] = {
262698,
},
["Ralf ist in der Nähe"] = {
262705,
},
["Hotte ist in der Nähe"] = {
262706,
},
["Dinas Lockvogelrückzug"] = {
262707,
},
["Seemannsgarn: Schnur beschwören"] = {
262709,
262710,
},
["[NOT USED] Summon Gonk"] = {
262711,
},
["Go Fishin' Credit"] = {
262712,
},
["Ormhun Captured - Cosmetic Aura"] = {
262715,
},
["Spross von Gonk 1 beschwören"] = {
262716,
},
["Spross von Gonk 2 beschwören"] = {
262718,
},
["Schattenattacke"] = {
262719,
277468,
277523,
},
["Duellanten anpingen"] = {
262720,
},
["Anvil Captured - Cosmetic Aura"] = {
262721,
},
["Zephyriumstatikkette"] = {
262722,
262725,
},
["Seemannsgarn: Schnur verschwinden lassen"] = {
262724,
275262,
},
["Stacheleber entdecken"] = {
262731,
},
["Kill Credit: Vajera the Huntress"] = {
262734,
},
["Cosmetic - Sleep - Lower Body Anim Kit - Breakable"] = {
262738,
},
["Verwüster reparieren"] = {
262740,
262747,
},
["[NOT USED] Summon Blessed Hatchling 1"] = {
262741,
},
["[NOT USED] Summon Blessed Hatchling 2"] = {
262742,
},
["[NOT USED] Summon Blessed Hatchling 3"] = {
262743,
},
["Kill Credit: Place Egg"] = {
262745,
262795,
},
["[NOT USED] Raptors Defend Zajera"] = {
262746,
},
["Azeriteroberungspunkt beschwören"] = {
262748,
262749,
},
["Großer Schraubenschlüssel"] = {
262753,
262781,
285196,
285197,
},
["Generic - Heart over Head Cast"] = {
262755,
},
["Keine Erfahrung"] = {
262759,
292242,
},
["Bergbaukappe"] = {
262763,
},
["Cancel Aura - Pterrordax Hatchling"] = {
262765,
262821,
},
["Die Bewohner alamieren"] = {
262768,
},
["Junges anpingen"] = {
262770,
},
["Bluttrollkriegssklaven versklaven"] = {
262776,
},
["Aus dem Gleichgewicht!"] = {
262777,
},
["Letzten Platz anpingen"] = {
262778,
},
["Gewehr ausrüsten"] = {
262784,
1220876,
},
["[NOT USED] Ping Gonk - Time To Rampage"] = {
262786,
},
["Mountain of Fish Created Credit"] = {
262787,
},
["Blasenkopf"] = {
262790,
},
["Gedankenpeitsche"] = {
262794,
1215916,
},
["Ormhun ausgewählt"] = {
262796,
},
["Gonk Buff + Vehicle Area Trigger"] = {
262797,
},
["Amboss ausgewählt"] = {
262798,
},
["Egelkugel"] = {
262804,
262811,
262908,
262937,
262940,
268884,
},
["Gonkrückstoß"] = {
262805,
},
["Akolythin Mali"] = {
262806,
262807,
},
["Einsam: Zurück ins Nest"] = {
262808,
},
["Harry beschwören"] = {
262812,
},
["Kill Credit: Invading Headhunter"] = {
262813,
},
["Björn beschwören"] = {
262814,
},
["Karla beschwören"] = {
262815,
},
["Dino füttern"] = {
262816,
266016,
266089,
},
["Fischfutter beschwören"] = {
262817,
},
["Allgemeine Questunsichtbarkeitsentdeckung 1"] = {
262822,
},
["Gardisten beschwören"] = {
262825,
269454,
},
["Gardisten anpingen"] = {
262826,
262830,
},
["Fischregen"] = {
262827,
262828,
},
["Duellanten für das Finale anpingen"] = {
262829,
},
["Mankrik sieht Pooka"] = {
262831,
},
["Der große Hutraub - Abbruch"] = {
262832,
},
["Pa'ku retten"] = {
262834,
},
["Mankriks Reise auslösen"] = {
262836,
},
["[NOT USED] Ping Gonk - Boss is Dead"] = {
262843,
},
["General Trigger to Rain of Fish"] = {
262844,
},
["Buchnado beschwören"] = {
262855,
},
["Wirbelwindbewegung befehlen"] = {
262857,
262873,
262874,
267072,
},
["Alliance Wins Point FX"] = {
262858,
311051,
},
["Horde Wins Point FX"] = {
262859,
311040,
},
["Verbesserte heilige Pein"] = {
262861,
},
["Speisen und Getränke halten"] = {
262862,
},
["Update Phases On Expire"] = {
262867,
},
["Kolosserschaffung"] = {
262868,
262870,
},
["Kill Credit Delay"] = {
262877,
262882,
387268,
},
["Auswerfen"] = {
262883,
275232,
275733,
275735,
275749,
},
["Bestienhaut"] = {
262885,
},
["Den Sack zumachen"] = {
262887,
262909,
275235,
},
["Federkielwurf"] = {
262890,
},
["Anvil Chosen - Quest Complete"] = {
262891,
},
["Anvil Chosen - Clear Quest"] = {
262893,
},
["Papierwurf"] = {
262894,
},
["Seemannsgarn: Senkblei beschwören"] = {
262895,
262914,
},
["Bereit zum Springen"] = {
262896,
},
["Mpf"] = {
262897,
262913,
},
["Seemannsgarn: Senkblei verschwinden lassen"] = {
262899,
278774,
},
["Mpf Mpf"] = {
262900,
262901,
},
["Imkerhofwächter beim Tod anpingen"] = {
262915,
},
["Jani Cache 04 - Wrap Up 01"] = {
262922,
},
["No Movement Spell Aura"] = {
262923,
},
["Anselm bei der Hofentdeckung anpingen"] = {
262927,
},
["Regenerative Schuppen"] = {
262929,
},
["Jani Cache 05 - Wrap Up 01"] = {
262936,
},
["Giftsprung"] = {
262938,
262939,
},
["Giftabschaum"] = {
262941,
262942,
},
["No Arc Blade Spell Aura"] = {
262943,
},
["Rums"] = {
262944,
},
["Flut rufen"] = {
262945,
262953,
262957,
262959,
},
["Legendären Gegenstand synthetisieren"] = {
262946,
},
["Azeritinjektion"] = {
262947,
},
["Berührung"] = {
262948,
},
["Phase Shift - Shrine of Shadra - Clean Up"] = {
262949,
},
["Yazmaphase"] = {
262950,
},
["Shadras Todesröcheln"] = {
262951,
262952,
},
["Kuss der Eiterschwinge"] = {
262960,
},
["Cosmetic - Explosive Timer"] = {
262967,
},
["Cosmetic - Dynamite Fuse"] = {
262969,
},
["Jani Cache 02 - Wrap Up 01"] = {
262975,
266170,
},
["Blutbarriere"] = {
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
["Jani Cache 03 - Wrap Up 01"] = {
262982,
266199,
},
["Beschwört eine antagonistische Enzyklopädie."] = {
262985,
},
["Beseeltes Zauberbuch beschwören"] = {
262986,
},
["Cosmetic - Grilling"] = {
262988,
},
["Azeritdurchströmtes Dynamit"] = {
262990,
263796,
},
["Seitenwirbel"] = {
262994,
},
["Animated Spellbook - Totem - Aura"] = {
262996,
},
["Ping Ancel on Gluttonous Slime"] = {
263001,
},
["Klassische Schmiedekunst"] = {
263004,
},
["Schmiedekunst der Scherbenwelt"] = {
263005,
264436,
264437,
},
["Schmiedekunst von Nordend"] = {
263006,
264438,
264439,
},
["Schmiedekunst des Kataklysmus"] = {
263007,
264440,
264441,
},
["Schmiedekunst von Pandaria"] = {
263008,
264442,
264443,
},
["Schmiedekunst der Verheerten Inseln"] = {
263010,
264446,
264447,
},
["Listen to Ashton Credit"] = {
263011,
},
["Tell Baby Torga to Despawn (DNT)"] = {
263012,
},
["Holding Baby Torga (DNT)"] = {
263013,
289936,
},
["Münze tragen"] = {
263014,
},
["Training Dummy - Darkspear Troll Mask 01"] = {
263015,
},
["Training Dummy - Darkspear Troll Mask 02"] = {
263016,
},
["Training Dummy - Darkspear Troll Mask 03"] = {
263017,
},
["Einfallsreichtum des Insassen"] = {
263022,
},
["Animated Spellbook - Whirlwind - Area Trigger"] = {
263023,
},
["Münze tragen entfernen"] = {
263024,
},
["Taking the Loa Road Wrap Up"] = {
263025,
263026,
},
["Verdammnisblick"] = {
263027,
312118,
},
["Sarah Buff Test"] = {
263028,
},
["Cancel Sweeper Aura"] = {
263031,
},
["Gespräch: Erster Erdhaufen entfernt"] = {
263034,
},
["Cosmetic - MountSpecial (With AOE Target)"] = {
263035,
},
["Pfiffblütennest zerfällt"] = {
263036,
},
["Blutpeitscher füttern"] = {
263042,
},
["Stinkbomben entfernen"] = {
263050,
},
["Void Summon (DNT)"] = {
263051,
},
["Void Dissolve Out W/ Special Script to make invis (DNT)"] = {
263054,
},
["Cosmetic - Plant in Mouth"] = {
263057,
},
["Explosives Totem des Zorns"] = {
263067,
263083,
},
["Cosmetic Teleport"] = {
263071,
263072,
},
["Void Pull (DNT)"] = {
263075,
},
["Schild tragen"] = {
263076,
263582,
390590,
1219240,
},
["Gedankensklave"] = {
263077,
269691,
273401,
277498,
},
["Cosmetic Spirit Channel"] = {
263078,
263079,
263081,
263121,
},
["Cosmetic Boss Channel"] = {
263082,
},
["Feuerstrahl kanalisieren"] = {
263084,
},
["Alchemieexperiment"] = {
263086,
264309,
},
["Titanenmanipulator"] = {
263088,
},
["Stiefel tragen"] = {
263090,
},
["Stiefellos"] = {
263097,
},
["Create Scene"] = {
263099,
263101,
345167,
345177,
},
["Schweißbrenner"] = {
263103,
263105,
466906,
466907,
},
["Nesingwarys Stiefel stehlen"] = {
263104,
},
["Zauberfoliant der Anderen Seite"] = {
263111,
},
["Schriftrollen tragen"] = {
263118,
303321,
310753,
328845,
},
["Cosmetic - Unarmed Drumming - Breakable"] = {
263119,
},
["Jägerspeer"] = {
263120,
},
["Sandwüterspeerwurf"] = {
263122,
},
["Tentakel rufen"] = {
263123,
263124,
417683,
},
["Wogende Dunkelheit"] = {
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
["[NOT USED] Summon Rhan'ka"] = {
263130,
},
["Hezrel's mount ride (DNT)"] = {
263133,
267567,
},
["Meisterschaft: Geistbande"] = {
263135,
459722,
459726,
},
["Riesenbanane (Rechte Hand)"] = {
263136,
},
["Zulsan's Skull (Head)"] = {
263137,
},
["Hezrel Slam Onto Ground (DNT)"] = {
263147,
},
["Gefesselten Geist befreien"] = {
263158,
},
["Nightfallen Hunger Update"] = {
263159,
},
["Steinstacheltotem"] = {
263173,
263174,
},
["Großa Jägamacka - Abbrechen"] = {
263175,
},
["Stein tragen"] = {
263184,
263203,
298319,
409788,
},
["Flanker's Advantage [NYI]"] = {
263186,
},
["Enter Briarback Kraul Credit"] = {
263192,
},
["Abbauhagel"] = {
263199,
263211,
},
["Steinlanze"] = {
263202,
271579,
1215934,
1215943,
},
["Geistiges Erwachen"] = {
263204,
392051,
392066,
1270375,
},
["Zutritt verweigert"] = {
263205,
},
["Benebelnder Pfeil"] = {
263206,
277356,
},
["[NOT USED] Ping Rhan'ka Guardian"] = {
263210,
263273,
},
["Ride Goblin Pummeler (DNT)"] = {
263213,
},
["Tektonische Barriere"] = {
263215,
},
["Gefängnis der verfluchten Münze"] = {
263219,
},
["Mal des Blutgottes"] = {
263224,
},
["Sandstachelnest zerfällt"] = {
263232,
},
["Bogenklinge"] = {
263234,
},
["Blutschmaus"] = {
263235,
263236,
263295,
263801,
263803,
280426,
391386,
391389,
433537,
433825,
433827,
433828,
465275,
1308607,
1308610,
1308698,
},
["Schwebende Schriftrolle"] = {
263241,
},
["Andenken drücken"] = {
263251,
},
["Die Flucht aus Sturmwind - Szenariostart"] = {
263252,
342623,
},
["Leitfähig"] = {
263256,
263371,
263374,
304063,
},
["Schieferspucke"] = {
263262,
},
["Kopf einziehen"] = {
263272,
1235022,
},
["Drust King's Shadow kill credit"] = {
263279,
},
["Cosmetic - Cower Breakable"] = {
263280,
},
["Ausborgen"] = {
263282,
},
["Phönixexplosion"] = {
263285,
264404,
},
["Palmwedel halten"] = {
263286,
},
["Geist freigelassen"] = {
263291,
},
["Weidenbestie beschwören"] = {
263293,
263294,
263299,
},
["Order Blast (DNT)"] = {
263301,
263306,
264650,
284391,
288100,
289154,
289158,
338000,
},
["A.M.O.D. verlassen"] = {
263302,
},
["Mech verlassen"] = {
263303,
264649,
264744,
},
["Gespräch: Wüstengeschichte"] = {
263305,
},
["Gedankenbenebelndes Gerede"] = {
263307,
},
["Credit - Cage Opened"] = {
263308,
},
["Ereignis senden - Rhan'ka springt aus seinem Versteck hervor"] = {
263311,
},
["Adler reiten"] = {
263312,
273183,
276831,
276910,
1258004,
},
["Wogende Masse"] = {
263320,
263321,
263326,
271953,
},
["Questgeber aus dem südlichen Wald zum Gehen anweisen"] = {
263322,
},
["Zertrümmerter Honig"] = {
263324,
},
["Gespräch: Tempel gesichtet"] = {
263327,
},
["Sven Robertson befreien"] = {
263329,
},
["Gefesselten Schwall beschwören"] = {
263331,
},
["~Death Realm Phase In"] = {
263332,
},
["Falknerei"] = {
263343,
},
["Gewaltiger Schuss"] = {
263345,
365680,
365681,
365682,
369184,
369268,
},
["Dunkle Leere"] = {
263346,
391450,
},
["Alarm Bot Location Ping location"] = {
263348,
},
["Hexenfluch"] = {
263352,
},
["Feuern..."] = {
263353,
},
["Signal an die Kanonen"] = {
263356,
},
["Zirkel der Elemente"] = {
263357,
275109,
},
["Hitzedarstellung"] = {
263359,
},
["Allgemeiner Auslöser 3 für aktuelles Ziel"] = {
263363,
},
["Allgemeiner Auslöser 6 für aktuelles Ziel"] = {
263364,
},
["Das Hallen des Donners"] = {
263365,
},
["Ereignis senden - Geister erschaffen"] = {
263366,
},
["Schauriges Erbrechen"] = {
263367,
263380,
263384,
},
["Ressource"] = {
263369,
1284946,
},
["Energiematrix"] = {
263372,
263418,
263420,
263426,
263433,
274174,
274559,
274566,
},
["Energiematrix abliefern"] = {
263373,
},
["Unterbrechbar, stehendes Schrubben 01"] = {
263379,
},
["Alarmimpuls des Alarmbots"] = {
263381,
266996,
},
["Kill Credit: Padlock"] = {
263382,
},
["Teleport: Verlies"] = {
263386,
269934,
},
["Bogensprung"] = {
263389,
263391,
263424,
263425,
263432,
263751,
274322,
274342,
283182,
283183,
283184,
},
["Kill Credit: Gate"] = {
263392,
},
["Hornwurf"] = {
263398,
375058,
},
["Weiterlesen"] = {
263400,
},
["Feuerstock"] = {
263401,
267517,
},
["Credit - Cannon Fired"] = {
263402,
},
["Feuerstockeinschlag"] = {
263403,
},
["Wabernder Kokon - Veraltet"] = {
263407,
},
["Cosmetic - Hold Mug Kul Tiras Tankard"] = {
263410,
369877,
},
["Hellbrauner Stein"] = {
263411,
},
["Energiematrix werfen"] = {
263416,
},
["Heuschreckenschwarm, Spielercharakter-Zähler"] = {
263422,
},
["Beinbiss"] = {
263423,
},
["Heuschrecken erschaffen"] = {
263428,
263430,
263431,
},
["Cosmetic - Drink Bamboo Mug"] = {
263434,
},
["Unvollkommene Physiologie"] = {
263436,
273214,
},
["Cosmetic - Eat Sethrak Kebab (Worm)"] = {
263438,
},
["Elektrischer Kern"] = {
263445,
263448,
},
["Dummy anpingen"] = {
263451,
},
["Cosmetic - WAHang01 Breakable - With Dead"] = {
263460,
},
["Chain Beam + Shackles"] = {
263464,
},
["Questzauber"] = {
263465,
},
["Grant Wrex Found Credit"] = {
263466,
},
["Geopferte Seele"] = {
263469,
},
["Rex beschwören"] = {
263470,
},
["Water Shield (DNT)"] = {
263479,
},
["Kreatur beschwören"] = {
263480,
263486,
},
["Neuerschaffungsexplosion"] = {
263482,
263503,
263504,
267761,
269439,
273251,
281444,
},
["Kleintier beschwören (Hase)"] = {
263488,
},
["Monster beschwören (Honigschleim)"] = {
263490,
},
["Mod Scale -60%"] = {
263498,
},
["Leitung aktivieren"] = {
263499,
},
["Schattenbrunnen, visuell"] = {
263500,
},
["Informationen sammeln"] = {
263505,
1230233,
},
["Wellenbiegung"] = {
263509,
},
["6FX Small Fire Purple (Base)"] = {
263515,
},
["Screen Shake + Knockdown"] = {
263516,
},
["Kill Credit + Update Interactions"] = {
263517,
},
["Raketeneinschlag"] = {
263519,
263520,
263521,
},
["Mit Kanalisationsrohr interagieren"] = {
263522,
263523,
263524,
},
["Die Goldene Stadt"] = {
263525,
263526,
291619,
},
["Curve Ball (DNT)"] = {
263528,
},
["Kaventsmann"] = {
263529,
},
["Bot AI Follow Advert"] = {
263532,
305743,
306160,
307245,
},
["Pfeilschneller Ansturm"] = {
263533,
},
["Stärkende Strömung"] = {
263534,
263541,
269641,
269642,
},
["Seelenschutzzauber"] = {
263535,
310588,
364591,
1250096,
},
["Tinte sammeln"] = {
263538,
263543,
},
["Donner herbeirufen"] = {
263540,
263544,
263563,
263600,
263603,
},
["Schaulustige des Terrorhorntrainings"] = {
263547,
},
["Tinte greifen"] = {
263548,
},
["Blutmaskenbegleiter beschwören"] = {
263549,
},
["Mod Scale -75%"] = {
263551,
},
["Quallen verschwinden lassen"] = {
263559,
},
["Schnelles Ross"] = {
263560,
},
["Kann herangezogen werden"] = {
263568,
},
["Untötbar"] = {
263570,
263572,
},
["Essen nehmen"] = {
263584,
420252,
420315,
},
["Erdrückende Stampede"] = {
263588,
270823,
},
["Verfaultes Essen"] = {
263592,
268287,
356482,
359222,
},
["Verfluchter Hieb"] = {
263596,
},
["Verzweifelte Maßnahmen"] = {
263601,
300088,
458718,
},
["Hexenschmetterer"] = {
263604,
},
["Auf Kodo steigen"] = {
263606,
},
["Hinterhalt!"] = {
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
["Kriegskodo beschwören"] = {
263609,
},
["Anim Override"] = {
263611,
263612,
},
["Privileg des Königs"] = {
263613,
263615,
},
["Gespräch: Raal vs. Loti"] = {
263614,
263625,
},
["Wütender Wolf"] = {
263616,
263618,
263620,
},
["Himmelsruferedelstein zusammenfügen"] = {
263619,
267376,
},
["Asche von Theramore"] = {
263623,
},
["Maskentod"] = {
263624,
},
["Update Phase Shift and Zone Aura"] = {
263631,
344473,
},
["Avatar der Wüste"] = {
263633,
263851,
},
["Essen fallen lassen"] = {
263634,
},
["Wäscheleine"] = {
263635,
263636,
263637,
},
["General Defensive Passive - Cloth"] = {
263643,
281832,
288257,
290092,
},
["General Defensive Passive - Plate"] = {
263644,
281825,
288261,
290476,
290533,
},
["Verfaultes Essen beseitigen"] = {
263645,
},
["Hexenfluch: Molch"] = {
263652,
},
["Wallendes Blut"] = {
263657,
263659,
263667,
263669,
263688,
265385,
277155,
310788,
310793,
319005,
319006,
},
["Kill Credit: Gem Collected"] = {
263663,
},
["Hexengabe: Vortrefflichkeit"] = {
263664,
264815,
},
["Create Totem + Kill Credit"] = {
263666,
},
["Atemgerät"] = {
263673,
},
["Sulthis' Tafel Nr. 1"] = {
263674,
},
["Nährstoffe"] = {
263675,
},
["Sulthis' Tafel Nr. 2"] = {
263676,
},
["Sulthis' Tafel Nr. 3"] = {
263677,
},
["Sulthis' Tafel Nr. 4"] = {
263678,
},
["Sulthis' Tafel"] = {
263680,
},
["Pflanzliches Heilmittel"] = {
263681,
},
["Clear Quests"] = {
263683,
},
["Bananenwurfmuster Alpha"] = {
263684,
},
["Erstickendes Gift"] = {
263685,
},
["Zehrende Krankheit"] = {
263690,
},
["Gorillawissenschaft"] = {
263696,
263699,
263702,
},
["Create Whistle + Kill Credit"] = {
263697,
},
["Terrorhorn der Zandalari"] = {
263707,
},
["Hexengabe: Seelenstärke"] = {
263708,
264811,
},
["Kanäle verlassen"] = {
263709,
},
["Schriftrolle der Hand des Schicksals abbrechen"] = {
263710,
},
["Hexenfluch: Trunkenheit"] = {
263721,
264812,
},
["Summon Enraged Water Elemental (DNT)"] = {
263730,
},
["Summon Tortollan Monster  (DNT)"] = {
263733,
},
["Poke Tortollan Summoner (DNT)"] = {
263734,
},
["Cancel Check if all quests are accepted (DNT)"] = {
263747,
263749,
},
["Geschoss erschaffen"] = {
263748,
263755,
311348,
311349,
},
["Talanjis Barriere"] = {
263750,
},
["Müll erschaffen"] = {
263753,
},
["Meister Eschtal beschwören"] = {
263760,
},
["Immunisierungspfeil"] = {
263762,
},
["Lehrling Martin Nezz beschwören"] = {
263767,
},
["Rotating Ring"] = {
263769,
},
["Ringkopf"] = {
263770,
},
["Kiste halten"] = {
263771,
299356,
407149,
},
["Einschüchternde Präsenz"] = {
263781,
288641,
288642,
288644,
288653,
288654,
310392,
},
["AI Cast - Sethrak Cannon"] = {
263782,
},
["General Defensive Passive - Mail"] = {
263784,
281829,
284216,
290393,
295529,
},
["Ominöses Brüllen"] = {
263789,
},
["Reichweite der Ahnen"] = {
263790,
382732,
},
["Blitzverbrennung"] = {
263792,
},
["Honey Bear Vignette Chest Credit"] = {
263793,
},
["Sturmauge"] = {
263795,
372963,
387620,
1235836,
1235840,
1239315,
},
["Control Demolisher Kill Credit"] = {
263798,
},
["Death Realm Phase In"] = {
263802,
},
["Create Dart + Kill Credit"] = {
263810,
264406,
},
["Medizinischer Umschlag"] = {
263811,
},
["Pfeilhagel"] = {
263814,
472537,
472546,
472548,
472556,
472567,
472570,
472632,
472634,
472668,
474668,
474669,
474671,
474686,
1216449,
1216450,
1216451,
1216454,
1279950,
1279967,
1280012,
1297810,
1297811,
1297812,
},
["Verringerter Haltbarkeitsverlust"] = {
263815,
},
["Keine Nudel mehr"] = {
263816,
},
["Kräftige Schwingen"] = {
263818,
},
["Kriegstrike beschwören"] = {
263820,
},
["Handlungsunfähig"] = {
263822,
329508,
465696,
1225131,
1225842,
1301391,
},
["Aufgeblähte Explosion"] = {
263824,
},
["AI Cast - Sethrak Banner (DNT)"] = {
263825,
},
["Kriegsbanner verbrennen"] = {
263827,
},
["Dorp - Visual Passive"] = {
263828,
},
["Azerite  Beam Channel"] = {
263830,
},
["Hexengabe: Rage"] = {
263831,
264814,
},
["Hexengabe: Aufgepeppt"] = {
263833,
264813,
},
["Todessprecher erschaffen"] = {
263835,
},
["Rasender Biss"] = {
263840,
303183,
359668,
},
["Credit - Journal Read"] = {
263842,
263849,
},
["General Defensive Passive - Leather"] = {
263843,
281831,
288254,
288259,
288260,
290270,
},
["Weidendienerbodenfalle"] = {
263844,
},
["AI Cast - Sethrak Supplies (DNT)"] = {
263847,
},
["Schuppenschild"] = {
263865,
},
["Obsidianhaut"] = {
263867,
306005,
306070,
314803,
314907,
315198,
316651,
},
["Borsten aufstellen"] = {
263869,
},
["Wille der Königin"] = {
263872,
},
["AI Cast - Krolusk Feed"] = {
263875,
},
["Collecting NOT USED"] = {
263876,
},
["Drachenlist"] = {
263887,
},
["Rasender Schlag"] = {
263889,
263893,
470250,
},
["Am Boden halten"] = {
263894,
272896,
272897,
},
["Waldmurmeltier"] = {
263897,
},
["Cancel Holding Down (DNT)"] = {
263898,
},
["Gezacktes Kratzen"] = {
263899,
},
["Schnelligkeit der Schlange"] = {
263904,
},
["Markierendes Spalten"] = {
263905,
},
["Schrecken des Krals"] = {
263906,
},
["Cosmetic - ChannelCastDirected Breakable"] = {
263907,
},
["Azeritbestäubte Klinge"] = {
263909,
263919,
},
["Kill Credit - Writings"] = {
263913,
},
["Blight Visual 1"] = {
263918,
},
["Schroff"] = {
263920,
263921,
},
["Weidendienerbereitschaftsfalle"] = {
263923,
},
["Dornige Wurzeln"] = {
263929,
263930,
263931,
263932,
},
["Send Event: Stage Complete"] = {
263935,
263936,
},
["Silberrücken"] = {
263938,
263939,
},
["Lebendige Wasser"] = {
263944,
},
["Eingewebten Holzfäller beschwören"] = {
263955,
},
["Instabile Energien"] = {
263956,
},
["Haditoxin"] = {
263957,
},
["Schlangenknäuel"] = {
263958,
263964,
1290029,
1290030,
1290031,
},
["Seelensalve"] = {
263959,
335783,
},
["Schutzkerzen"] = {
263961,
264027,
},
["Hallender Schutz"] = {
263962,
269279,
270568,
},
["Healing Zalu'To (DNT)"] = {
263967,
},
["Zalu'To Injured (DNT)"] = {
263969,
},
["O'no beschwören"] = {
263973,
},
["O'no verschwinden lassen"] = {
263974,
},
["Latent Fire Power (DNT)"] = {
263976,
},
["Azeritverstärkt"] = {
263978,
270813,
271993,
275765,
295050,
296706,
298725,
298732,
302866,
},
["Vereinigung"] = {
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
["Toxinwelle"] = {
263982,
263983,
263985,
263986,
263988,
},
["Elementarwirbel"] = {
263984,
268953,
268954,
268955,
268956,
270667,
},
["Hört meinen Ruf"] = {
263987,
271681,
271685,
271686,
443444,
},
["Ihren Zorn beschwören"] = {
263990,
},
["Theoretische Mathematik"] = {
263991,
},
["Verlagern"] = {
263992,
263997,
264298,
264300,
347427,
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
["Credit - East Gate Opened"] = {
263993,
},
["Credit - South Gate Opened"] = {
263994,
},
["Credit - West Gate Opened"] = {
263995,
},
["Netzgriff"] = {
263996,
374713,
374716,
374733,
384991,
416746,
436353,
},
["Beschäftigt"] = {
263998,
273302,
286945,
286975,
},
["François"] = {
264001,
},
["Beflügelte Beweglichkeit"] = {
264360,
},
["Cosmetic - UseStanding (Sethrak Crystal) Breakable"] = {
264005,
},
["Dunkle Gabe"] = {
264006,
1242952,
},
["Seelenreise"] = {
264007,
},
["Zandalar Finale Scenario Launch"] = {
264009,
},
["Skeleton Freeze State"] = {
264011,
},
["Wasserfall"] = {
264014,
375250,
375274,
375275,
403529,
456274,
456277,
456280,
458452,
},
["Fließender Strom"] = {
264015,
264016,
271313,
454526,
454528,
454529,
454530,
454531,
},
["Stiefel anwenden"] = {
264018,
},
["Summon Zul'Ajin (DNT)"] = {
264020,
264021,
264231,
},
["Niuzaos Seelenstärke"] = {
264022,
264023,
},
["Gezeitenkapsel"] = {
264025,
268280,
},
["Beschwörung aufrechterhalten - O'no"] = {
264030,
},
["Sanitäterbot"] = {
264031,
},
["Krabbelnder Schwarm"] = {
264032,
264033,
264039,
279732,
},
["Rufen"] = {
264034,
264035,
337100,
388633,
388997,
435227,
454697,
454698,
454701,
},
["Zauber 'Wilhelm reiten' umkehren"] = {
264037,
},
["Entwurzelte Dornen"] = {
264040,
},
["Rückzug mit schattenhafter Attrappe"] = {
264045,
},
["Stabilisator für Magmaelementare"] = {
264046,
},
["Überprüfen"] = {
264048,
323586,
326953,
327044,
327861,
355690,
383378,
384104,
388416,
416077,
437024,
444765,
444766,
1262934,
1262938,
},
["Infizierter Dorn"] = {
264050,
},
["Magmaelementar freigeben"] = {
264051,
},
["AI Cast - Spy on Korthek"] = {
264054,
},
["Mächtiger Karawanenbrutosaurus"] = {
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
["Axtraserei"] = {
264070,
264074,
264075,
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
["Schreckenspeitsche"] = {
264078,
},
["Cosmetic - Thorn State"] = {
264079,
},
["Mysteriöse Schriftrolle"] = {
264081,
265708,
},
["Hornschlitzer"] = {
264084,
},
["Höllenflammen"] = {
264090,
264275,
},
["Überjustierte Corgibrille"] = {
264091,
},
["Kill Credit: Korthek Meeting"] = {
264093,
},
["Waffenspezialist"] = {
264096,
},
["Skelett, gefrorener Zustand"] = {
264097,
},
["Kräftiger Kopfstoß"] = {
264098,
},
["Feuerwelle"] = {
264099,
264282,
369025,
395557,
395558,
},
["Speed + Transform"] = {
264100,
},
["Anschwellender Ansturm"] = {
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
["Feuerverstärkter Fetisch"] = {
264107,
264120,
264142,
},
["Verdunkelte Klinge"] = {
264110,
264111,
},
["Flammen der Vorväter"] = {
264113,
},
["Elektrisches Knistern"] = {
264121,
},
["Ich bin eine Kobra"] = {
264124,
},
["Bezaubern"] = {
264127,
264204,
279366,
281875,
1242467,
1242485,
},
["Event - First Witch"] = {
264128,
},
["Hexe töten"] = {
264132,
264133,
},
["Event - Second Witch"] = {
264134,
},
["Event - Third Witch"] = {
264136,
},
["Im Kampf mit Spielercharakteren"] = {
264139,
},
["Terrorhorn besiegt"] = {
264143,
264157,
},
["Abgründige Bindung"] = {
264147,
264148,
},
["Schriftrolle der Aufzeichnung"] = {
264149,
},
["Phasenausschluss"] = {
264152,
},
["_JKL - Scaling Damage Test"] = {
264154,
},
["Cancel Phase Exclusion"] = {
264156,
},
["Verrottender Atem"] = {
264159,
1215738,
},
["(TEST) Legion Engineering"] = {
264160,
264161,
},
["Dinomantie: Terrorhorn"] = {
264164,
},
["Persönliche Klone verschwinden lassen"] = {
264165,
333776,
},
["Burnt (DNT)"] = {
264167,
},
["Undead  Transform (DNT)"] = {
264168,
},
["Hofszene"] = {
264169,
264171,
},
["Verbrannte Seele"] = {
264170,
},
["Dämonischer Kern"] = {
264173,
267102,
270171,
270176,
},
["Tödlicher Hexenblitz"] = {
264174,
},
["Summon Jin'Tiki  (DNT)"] = {
264175,
},
["Summon Zalu'To (DNT)"] = {
264176,
264228,
},
["Summon Jin'Tiki (DNT)"] = {
264179,
264229,
},
["Summon Zalu'To  (DNT)"] = {
264180,
},
["Kein Saft"] = {
264181,
},
["Ätzende Wasser"] = {
264187,
},
["Segen von Kimbul"] = {
264189,
},
["(TEST) Pandaria Engineering"] = {
264190,
264191,
},
["Ride Raptor (DNT)"] = {
264193,
},
["Geifernde Kiefer"] = {
264195,
},
["Im Rhythmus"] = {
264198,
272733,
407404,
407405,
461797,
},
["Abprallender Wurf"] = {
264199,
272402,
},
["Ping Lumberjack"] = {
264203,
},
["Zandalar Finale Ambient Scene"] = {
264207,
},
["Alchemie der Scherbenwelt"] = {
264213,
264214,
},
["Schwächungstrank"] = {
264216,
264217,
264218,
},
["Alchemie von Nordend"] = {
264220,
264221,
},
["Den alten K'zlotec reiten"] = {
264223,
264610,
264839,
},
["Lauffeuerschlag"] = {
264224,
264225,
264226,
},
["Cancel All Summons (DNT)"] = {
264227,
264237,
264242,
267568,
270574,
271803,
283180,
283262,
283342,
283400,
283402,
283897,
284756,
285234,
285748,
286111,
287859,
287864,
287867,
288233,
288252,
288255,
288355,
288628,
288664,
288707,
289173,
289969,
289970,
292635,
294028,
298000,
298005,
300729,
305071,
321993,
321994,
322077,
344257,
345379,
345380,
350842,
376336,
376337,
377403,
1226349,
1230294,
},
["[NOT USED] NYI Sethrin Saps OOC Target"] = {
264230,
},
["Alchemie des Kataklysmus"] = {
264243,
264244,
},
["Alchemie von Pandaria"] = {
264245,
264246,
},
["Alchemie von Draenor"] = {
264247,
264248,
},
["Alchemie der Verheerten Inseln"] = {
264250,
264251,
},
["Alchemie von Kul Tiras"] = {
264255,
264256,
},
["Schleimige Detonation"] = {
264257,
},
["Phasenverschiebung und Interaktionen aktualisieren"] = {
264261,
1290177,
},
["Trank des Kampfgeschicks"] = {
264276,
},
["Cosmetic - Combat Attack 2HL 02"] = {
264278,
},
["Cosmetic - Sethrak Cleave 2HL - With Impact"] = {
264279,
},
["Force Player Into Seat 4 (DNT)"] = {
264287,
283230,
},
["Force Player Into Seat 1 (DNT)"] = {
264289,
},
["Conversation: Julwaba Found"] = {
264295,
},
["Cosmetic - Sleep"] = {
264296,
1225513,
},
["Ebertaxi"] = {
264303,
},
["Wilde Rückhand"] = {
264305,
},
["Gespräch: Unwahrscheinliche Verbündete"] = {
264308,
},
["Ablenkung platzieren"] = {
264310,
},
["Tödliche Schlussfolgerung"] = {
264311,
},
["Hordeattentäter"] = {
264314,
},
["Board Vehicle"] = {
264319,
286659,
},
["Ping Raimond on Quest Complete"] = {
264322,
},
["Stacheliges Eis"] = {
264324,
},
["Summon Invisible Bunny (DNT)"] = {
264329,
},
["Schildkrötenschmettern"] = {
264333,
},
["Versehrt"] = {
264335,
},
["Cosmetic - Attack1H (Target CombatWound)"] = {
264336,
},
["Cosmetic - Attack2H (Target CombatWound)"] = {
264337,
},
["Cosmetic - SitGround and Use - Breakable"] = {
264338,
281130,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab, Right Hand)"] = {
264339,
},
["Teleport: Start Loc"] = {
264340,
},
["Ping Prisoner"] = {
264341,
271978,
272022,
},
["Sethrak - Sack tragen"] = {
264342,
},
["Kill Credit: Korthek Market"] = {
264347,
},
["Tigerschwanzfeger"] = {
264348,
},
["Arkane Balance"] = {
264351,
264352,
264353,
286027,
},
["Thrakne Guardian Spawn - Give Staff to Self"] = {
264356,
},
["[NOT USED] Ping Rak'jani Hatchling Guardian"] = {
264357,
},
["Inoras sprechender Kopf"] = {
264358,
},
["Bewegliche Barriere"] = {
264359,
},
["Irrwischcredit"] = {
264366,
},
["Gelegeempathie"] = {
264368,
},
["Client Scene Start: Korthek Floating"] = {
264370,
},
["Kill Credit: Korthek Spire"] = {
264373,
},
["Kill Credit: West Spire"] = {
264374,
},
["Seele fragmentieren"] = {
264378,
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
["Entflammte Wandfackel"] = {
264379,
264389,
},
["Kill Credit: East Spire"] = {
264380,
},
["Fragmente aufzehren"] = {
264384,
264385,
},
["Verwundbar (+200%) durch Kommandantenfähigkeiten (Begegnung 3; versteckt)"] = {
264386,
},
["Aufgezehrtes Seelenfragment"] = {
264387,
},
["Hopfig im Abgang"] = {
264394,
264398,
264399,
264403,
},
["Spektraltalisman"] = {
264396,
},
["Kraftvolles Entziehen"] = {
264397,
},
["Panzerschmettern"] = {
264400,
},
["Im Fass gereift"] = {
264401,
264465,
308346,
},
["Westspitzenblitz"] = {
264405,
},
["Soldat der Horde"] = {
264408,
},
["Zielsuchender Sprengsatz"] = {
264411,
264456,
264476,
},
["Allianzattentäter"] = {
264415,
},
["Soldat der Allianz"] = {
264420,
},
["Cancel Aura: Nullification Barrier"] = {
264423,
},
["Ostspitzenblitz"] = {
264426,
},
["Fixierungscontroller: Krieger der Qiraji"] = {
264428,
264701,
},
["Offensiver Zauber"] = {
264429,
},
["Monelitrüstung"] = {
264430,
264519,
},
["Monelitwaffen"] = {
264431,
264514,
},
["Schmiedekunst von Kul Tiras"] = {
264448,
264449,
},
["Sturmsilberwaffen"] = {
264450,
264513,
},
["Sturmsilberrüstung"] = {
264451,
264517,
},
["Platinrüstung"] = {
264452,
264516,
},
["Platinwaffen"] = {
264453,
264515,
},
["Verzauberkunst der Scherbenwelt"] = {
264460,
264461,
},
["Verzauberkunst von Nordend"] = {
264462,
264463,
},
["Verzauberkunst des Kataklysmus"] = {
264464,
264466,
},
["Verzauberkunst von Pandaria"] = {
264467,
264468,
},
["Verzauberkunst von Draenor"] = {
264469,
264470,
},
["Verzauberkunst der Verheerten Inseln"] = {
264471,
264472,
},
["Verzauberkunst von Kul Tiras"] = {
264473,
264474,
},
["Griff aus den Tiefen"] = {
264477,
264522,
264526,
},
["Ingenieurskunst der Scherbenwelt"] = {
264479,
264480,
},
["Ingenieurskunst von Nordend"] = {
264481,
264482,
},
["Ingenieurskunst des Kataklysmus"] = {
264483,
264484,
},
["Ingenieurskunst von Pandaria"] = {
264485,
264486,
},
["Ingenieurskunst von Draenor"] = {
264487,
264488,
},
["Malak befreien"] = {
264489,
},
["Ingenieurskunst der Verheerten Inseln"] = {
264490,
264491,
},
["Ingenieurskunst von Kul Tiras"] = {
264492,
264493,
},
["Inschriftenkunde der Scherbenwelt"] = {
264496,
264497,
},
["Inschriftenkunde von Nordend"] = {
264498,
264499,
},
["Inschriftenkunde des Kataklysmus"] = {
264500,
264501,
},
["Inschriftenkunde von Pandaria"] = {
264502,
264503,
},
["Inschriftenkunde von Draenor"] = {
264504,
264505,
},
["Inschriftenkunde der Verheerten Inseln"] = {
264506,
264507,
},
["Inschriftenkunde von Kul Tiras"] = {
264508,
264509,
},
["Unregelmäßige Rückkopplung"] = {
264511,
264512,
},
["[NOT USED] Ping Sethrin + Thrakne Guardians"] = {
264518,
},
["Trennende Schlange"] = {
264520,
},
["Ping Raimond on Quest Start"] = {
264523,
},
["Dematerialisierter Rotspektrum-Hochleistungs-Nachtsicht-Erweiterer"] = {
264524,
},
["Schrapnellfalle"] = {
264525,
264527,
264529,
264531,
},
["Kriechtentakel"] = {
264528,
264530,
264552,
268165,
268166,
268168,
},
["Juwelierskunst der Scherbenwelt"] = {
264534,
264535,
},
["Juwelierskunst von Nordend"] = {
264537,
264538,
},
["Juwelierskunst des Kataklysmus"] = {
264539,
264541,
},
["Juwelierskunst von Pandaria"] = {
264542,
264543,
},
["Juwelierskunst der Verheerten Inseln"] = {
264546,
264547,
},
["Juwelierskunst von Kul Tiras"] = {
264548,
264549,
},
["Zerschmetternder Splitter"] = {
264550,
264551,
},
["Attack1H>CombatWound [DNT]"] = {
264554,
391582,
1262593,
},
["Sethrak - 1h Combat Ready (DNT)"] = {
264555,
},
["Reißender Schlag"] = {
264556,
330457,
},
["Junges füttern"] = {
264559,
},
["Erstickendes Meerwasser"] = {
264560,
264703,
264714,
264773,
266920,
268194,
268196,
},
["Stadtausrufer"] = {
264567,
},
["Qiraji Warrior Fixate Controller"] = {
264570,
},
["Sethrak Cannon Aura"] = {
264575,
},
["Lederverarbeitung der Scherbenwelt"] = {
264579,
264580,
},
["Lederverarbeitung von Nordend"] = {
264581,
264582,
},
["Lederverarbeitung des Kataklysmus"] = {
264583,
264584,
},
["Lederverarbeitung von Pandaria"] = {
264585,
264586,
},
["Lederverarbeitung der Verheerten Inseln"] = {
264590,
264591,
},
["Lederverarbeitung von Kul Tiras"] = {
264592,
264593,
},
["Feuerblitzexplosion"] = {
264598,
},
["Bedienen"] = {
264605,
358002,
1213673,
1213680,
1213683,
},
["Freihafener Wachmacher"] = {
264608,
264715,
265056,
},
["Ping Event"] = {
264615,
265378,
317720,
},
["Schneiderei der Scherbenwelt"] = {
264618,
264619,
},
["Schneiderei von Nordend"] = {
264620,
264621,
},
["Schneiderei des Kataklysmus"] = {
264622,
264623,
},
["Schneiderei von Pandaria"] = {
264624,
264625,
},
["Schneiderei der Verheerten Inseln"] = {
264628,
264629,
},
["Schneiderei von Kul Tiras"] = {
264630,
264631,
},
["Klassische Kochkunst"] = {
264632,
},
["Kochkunst der Scherbenwelt"] = {
264634,
264635,
},
["Kochkunst von Nordend"] = {
264636,
264637,
},
["Kochkunst des Kataklysmus"] = {
264638,
264639,
},
["Kochkunst von Pandaria"] = {
264640,
264641,
},
["Kochkunst von Draenor"] = {
264642,
264643,
},
["Kochkunst der Verheerten Inseln"] = {
264644,
264645,
},
["Kochkunst von Kul Tiras"] = {
264646,
264647,
},
["Client Scene - Spire Lightning"] = {
264653,
},
["Siechender Klumpen"] = {
264655,
},
["Wegfindung"] = {
264656,
},
["Zerschmetternde Gezeiten"] = {
264657,
264658,
},
["Schiffe kommen in den Dungeon"] = {
264659,
},
["Faulige Verbände"] = {
264660,
264661,
},
["Durst des Raubtiers"] = {
264663,
284301,
1213511,
1215617,
1220714,
},
["Herz des Waldes"] = {
264665,
264666,
},
["Kreis des Lebens"] = {
264668,
387228,
},
["Faulige Mandibeln"] = {
264669,
264670,
},
["Don't Fixate Me Aura"] = {
264671,
},
["Uraltes Arkana"] = {
264672,
264673,
304048,
},
["~Szenenbeginn, Client: Kortheks Sturz"] = {
264674,
},
["Feuersucher"] = {
264675,
264676,
},
["Entfesselte Gerechtigkeit"] = {
264677,
264685,
264687,
},
["Schiff kommt in den Dungeon"] = {
264678,
},
["Kräftiges Stampfen"] = {
264686,
},
["Aufspießender Hauer"] = {
264688,
},
["8.0 Town Crier - Offhand Goblin Wanted Poster"] = {
264692,
},
["Fauliger Ausstoß"] = {
264693,
264694,
264697,
264698,
264712,
268231,
},
["Timerleiste"] = {
264699,
},
["Gehärtete Schuppen"] = {
264705,
393453,
396571,
441180,
},
["Spiegelnde Schuppen"] = {
264706,
},
["Wuchsereignis"] = {
264708,
},
["Krag'wa"] = {
264709,
274970,
},
["Toxische Klauen"] = {
264711,
264713,
},
["Armor Visual - Grunt - Rank 1"] = {
264720,
},
["Alles verschlingen"] = {
264730,
264734,
},
["Geladene Gleve"] = {
264736,
264745,
},
["Eye Beam Stalker Transform"] = {
264738,
264865,
},
["Kriegsfähigkeit"] = {
264739,
},
["Ride AFMOD (DNT)"] = {
264743,
},
["Bluttriefendes Festmahl"] = {
264747,
264753,
264757,
},
["Channel Lightning From Staff - DO NOT USE"] = {
264748,
},
["Heilungssalve des A.F.M.O.D."] = {
264754,
},
["Niederstrecken"] = {
264755,
},
["Ping String ID"] = {
264756,
271308,
272101,
273039,
274370,
275321,
280495,
287516,
},
["Event - Inquisitors Charge"] = {
264758,
},
["Kriegsrolle der Intelligenz"] = {
264760,
264766,
},
["Kriegsrolle des Schlachtrufs"] = {
264761,
264767,
},
["Funkenschritt"] = {
264763,
264765,
267287,
},
["Kriegsrolle der Seelenstärke"] = {
264764,
264769,
},
["Genn trifft ein"] = {
264770,
264771,
264772,
},
["Ultramarinblaue Tinte"] = {
264776,
},
["Blutrote Tinte"] = {
264777,
},
["Grünliche Tinte"] = {
264778,
},
["Segen von Akunda"] = {
264780,
265774,
265775,
265776,
272329,
},
["Im Ganzen verschlingen"] = {
264794,
274105,
274106,
303895,
},
["Ping Drone"] = {
264806,
318297,
},
["A.F.M.O.D. zurücklassen"] = {
264810,
},
["General Proc Aura"] = {
264817,
281826,
},
["Hexengabe: Alle Werte erhöht (Auswahl)"] = {
264819,
},
["Hexengabe: Aufgepeppt (Auswahl)"] = {
264821,
},
["Hexenfluch: Schaden (Auswahl)"] = {
264823,
},
["Ensemble: Beschützerplattenrüstung der Sha'tar"] = {
264826,
},
["Hexenfluch: Träger Zorn (Auswahl)"] = {
264827,
},
["Hexenfluch: Trunkenheit (Auswahl)"] = {
264828,
},
["Armor Visual - Grunt - Rank 2"] = {
264832,
},
["Armor Visual - Grunt - Rank 3"] = {
264833,
},
["Kill Credit: Krag'wa"] = {
264834,
},
["Ensemble: Schlachtrüstung der Frostwölfe"] = {
264835,
},
["Bindender Talisman"] = {
264836,
264860,
},
["Ensemble: Zeremonielle Gewandung von Karabor"] = {
264837,
},
["Combat Player Damage Check"] = {
264841,
},
["Pa'ku reiten"] = {
264845,
},
["Westspitze aktiv"] = {
264861,
},
["Ostspitze aktiv"] = {
264862,
},
["Blitz einblenden"] = {
264866,
},
["Übelriechenden Tank halten"] = {
264870,
},
["Testing Gunpowder (DNT)"] = {
264872,
},
["Cleanup Enraging Vapors"] = {
264873,
},
["Crow's Nest Scope (DND)"] = {
264876,
},
["Zielfernrohr des Ausgucks"] = {
264877,
264878,
264960,
264961,
264962,
},
["Knochenschreckenbau"] = {
264879,
},
["Statischer Tod"] = {
264881,
},
["Dummy Aura: Small Fire"] = {
264882,
},
["Lesser Healing Potion (Not For Combat)"] = {
264883,
},
["Dummy Aura: Medium Fire"] = {
264884,
},
["Dummy Aura: Short Vertical Fire"] = {
264885,
},
["Lorash beschwören"] = {
264886,
264887,
275297,
},
["Gewaltsame Liquidation"] = {
264893,
264906,
264907,
},
["Magnetischer Münzsammler"] = {
264894,
},
["Knochenschrecken"] = {
264895,
},
["Entsetzliche Fratze"] = {
264896,
1255584,
},
["Offene Widerspenstigkeit"] = {
264897,
},
["Jump To Dest"] = {
264901,
},
["Tosende Wasser"] = {
264903,
264911,
264912,
264913,
264941,
264943,
265030,
},
["Knochenschrecken beschwören"] = {
264905,
},
["Eingefrorene Konten"] = {
264909,
},
["Ferkel absetzen"] = {
264910,
},
["Trigger Raimond Conversation"] = {
264914,
264915,
},
["Spiralblitz"] = {
264917,
},
["Gerettet"] = {
264920,
350963,
},
["Talanjis Visionsmojo"] = {
264922,
},
["Blutmojo"] = {
264924,
},
["Moxi Schlossdreher beschwören"] = {
264925,
264926,
},
["Water Dissolve In"] = {
264929,
},
["Tentakel vernichten"] = {
264930,
},
["Bediensteten herbeirufen"] = {
264931,
264936,
},
["Don't Stalk me - Complete"] = {
264935,
267122,
},
["Cosmetic - Dragon Stomp"] = {
264937,
},
["AI Aggro VO Tag"] = {
264939,
},
["Sethrakbogen"] = {
264946,
},
["Grausiges Schlitzen"] = {
264947,
},
["Consume Servant Ping"] = {
264948,
},
["Cosmetic Titan Spark"] = {
264950,
},
["Titanenfunke"] = {
264954,
265061,
266470,
267019,
},
["Monelitzielfernrohr des Eifers"] = {
264957,
264959,
264964,
264966,
264967,
},
["Monelite Scope of Alacrity (DND)"] = {
264958,
},
["Order Vehicle to Eject All Passengers"] = {
264963,
},
["Ping Flynn Guardian 3"] = {
264965,
},
["Schmerz unterdrücken"] = {
264968,
},
["Old God FX"] = {
264974,
264976,
269587,
269618,
274647,
},
["Rückblendeneffekt"] = {
264975,
265459,
},
["Soldatenbeistand"] = {
264982,
},
["Human Corpse Visual"] = {
264983,
265068,
},
["Gebet der Loa: Barriere"] = {
264994,
283977,
287465,
287466,
287581,
},
["Feurige Kriegsaxt"] = {
265000,
},
["Sturzwelle"] = {
265001,
1306861,
},
["Diener verschlingen"] = {
265002,
},
["Dämmerwaldstab"] = {
265003,
},
["Wohlgenährt"] = {
265005,
},
["Signal Gryphons Credit"] = {
265008,
},
["Geyser Cosmetic"] = {
265012,
},
["Armor Visual - Axe Thrower - Rank 3"] = {
265017,
},
["Armor Visual - Axe Thrower - Rank 2"] = {
265022,
},
["Archeus"] = {
265025,
},
["Armor Visual - Axe Thrower - Rank 1"] = {
265026,
},
["Phytoklinge"] = {
265027,
},
["Armor Visual - Tauren Warrior - Rank 1"] = {
265033,
},
["Runenverzierte Dunkelklinge"] = {
265034,
},
["Trank brauen"] = {
265035,
265060,
265063,
265064,
},
["Klaue des Schattenbeschwörers"] = {
265036,
},
["Armor Visual - Tauren Warrior - Rank 2"] = {
265038,
},
["Armor Visual - Tauren Warrior - Rank 3"] = {
265039,
},
["Ziel für konzentriertes Feuer"] = {
265040,
},
["Krustentier herbeirufen"] = {
265044,
265048,
265050,
},
["Kochendheiße Kugeln"] = {
265045,
265047,
265049,
},
["Seegleiter"] = {
265051,
},
["Beuteschimmer"] = {
265052,
265054,
},
["Botanführer bestimmen"] = {
265053,
},
["Blumen halten"] = {
265055,
426918,
443809,
},
["Blutende Mondsichel"] = {
265057,
},
["Talisman der Knechtschaft"] = {
265062,
},
["Grimmklaue"] = {
265066,
},
["Schwarze Bedrohung"] = {
265071,
},
["Der Ziggler"] = {
265072,
},
["Silithidenzerfetzer"] = {
265073,
},
["Geflüster aus der Tiefe"] = {
265077,
},
["Shonis Entwaffnungswerkzeug"] = {
265078,
},
["Greifenreitersturmhammer"] = {
265079,
},
["Linkens Meisterschwert"] = {
265082,
},
["Freihafener Selbstvertrauensstärker"] = {
265085,
265086,
265088,
},
["Incendiary Ammunition (DND)"] = {
265090,
},
["G'huuns Gabe"] = {
265091,
265160,
},
["Flammen des dunklen Propheten"] = {
265093,
265115,
265120,
265121,
265122,
},
["Frost-Laced Ammunition (DND)"] = {
265094,
},
["Frostversetzte Munition"] = {
265095,
265096,
265100,
265101,
265102,
},
["Verzauberter Zwielichtzauberstab"] = {
265105,
},
["Umbralzauberstab des Verzauberers"] = {
265106,
},
["Zauberszepter des Verzauberers"] = {
265110,
265111,
265112,
},
["World PvP Currency"] = {
265114,
},
["Instabiler temporaler Zeitverschieber"] = {
265116,
283914,
283915,
283916,
348479,
},
["RP Trigger"] = {
265118,
},
["Pillar FX"] = {
265123,
},
["Coin Missile 3"] = {
265125,
},
["Anhaltende Infektion"] = {
265127,
281080,
},
["Omegavektor"] = {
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
["Explosionsbereit"] = {
265132,
},
["Moxi Bomb Comment"] = {
265134,
},
["Teleport: Brennadam"] = {
265136,
},
["Wach-Es Untersuchungsmodus"] = {
265141,
},
["Cosmetic - Mine Armed"] = {
265142,
},
["Winterböe"] = {
265146,
396447,
},
["Würgemantel"] = {
265150,
},
["Herzlos"] = {
265152,
},
["Ping Area"] = {
265155,
},
["Francesco Test - Aura"] = {
265156,
},
["Verhängnisbringer"] = {
265162,
},
["Add Warp In Cosmetic"] = {
265164,
},
["Freihafener Ätzbräu"] = {
265168,
265171,
278467,
},
["Knochenfrosthammer"] = {
265176,
},
["Evolvierendes Gebrechen"] = {
265178,
},
["Dämonischen Tyrannen beschwören"] = {
265187,
},
["Summon Shredder Reset Cooldown"] = {
265188,
},
["[DNT] Send Event - RTC Complete"] = {
265191,
},
["Clear Weapons"] = {
265195,
},
["Blutkugel beschwören"] = {
265196,
},
["Normalität"] = {
265197,
},
["Periodic Shield Beam"] = {
265198,
},
["Dummy Aura: Large Fire"] = {
265200,
},
["Dummy Aura: Smoke Cloud"] = {
265201,
},
["Segenswort: Erlösung"] = {
265202,
},
["Kill Credit Rock Wall"] = {
265203,
},
["Moxis Sprengstoff"] = {
265204,
},
["Immununterdrückung"] = {
265206,
},
["Stormwind Burning"] = {
265207,
},
["Heranwachsen"] = {
265208,
265209,
265212,
265215,
266077,
},
["Flug mit Pa'ku"] = {
265210,
},
["Stage 5 Conversation"] = {
265213,
},
["Stage 7 Conversation"] = {
265214,
},
["Zandalar Finale Scenario - Opening Scene"] = {
265216,
},
["Verflüssigen"] = {
265217,
277765,
321786,
321813,
321814,
321815,
436799,
436800,
440899,
440900,
450518,
452395,
453608,
453609,
},
["Alarmbot beschwören"] = {
265218,
265411,
},
["Mageneinrenkungstrank"] = {
265219,
},
["Macht des Drustkönigs"] = {
265220,
},
["Feuerblut"] = {
265221,
265226,
273104,
},
["Massenproduktion"] = {
265222,
},
["Untertage"] = {
265223,
},
["Flammengestählt"] = {
265224,
},
["Whisper Threat List Points0"] = {
265228,
},
["Schimmernder Platinkriegshammer"] = {
265230,
},
["Bauchbrecher"] = {
265233,
},
["Hameyas Töter"] = {
265234,
},
["Giftspeier"] = {
265238,
},
["Tell Cleardawn to Move to Gol Osigr"] = {
265242,
},
["Stage 1"] = {
265244,
},
["Teleport: Sturmsangtal"] = {
265247,
},
["Quel'Serrar"] = {
265255,
},
["Moxi Magnet comment"] = {
265257,
},
["Schmuddelbart retten"] = {
265262,
},
["AI Cast - Pterrodax Egg"] = {
265263,
},
["Sprinterschwert"] = {
265266,
},
["Bluttransfusion"] = {
265267,
272463,
1301672,
1301677,
},
["Kanalisationsschleim"] = {
265271,
},
["Dämonenfeuersalve"] = {
265279,
},
["Blutgeysir"] = {
265281,
265370,
265928,
277438,
},
["Klinge der Unendlichkeit"] = {
265285,
1226216,
1227671,
1227672,
1227675,
1227677,
},
["Helm Visual"] = {
265286,
265289,
},
["Windreiter"] = {
265288,
265290,
376246,
},
["Liquefy Cancel Cosmetic"] = {
265291,
281103,
},
["[NOT USED] Summon Kiro Guardian"] = {
265298,
265505,
265526,
},
["[NOT USED] Summon Nisha Guardian"] = {
265302,
265500,
},
["Setzling beschwören"] = {
265304,
},
["Blume des Bösen herbeirufen"] = {
265305,
},
["Angesengter Vis'kag der Blutvergießer"] = {
265310,
},
["Schreckenspiratenhut"] = {
265313,
},
["Kugel"] = {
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
1218076,
1218077,
1232134,
1303580,
1303583,
},
["Schimmerndes Quel'Serrar"] = {
265317,
},
["Brüniertes Quel'Serrar"] = {
265327,
},
["Wrath of Azshara Object"] = {
265329,
},
["Von Pflichten entbinden"] = {
265330,
},
["Getemperter Vis'kag der Blutvergießer"] = {
265331,
},
["Schnauzenhieb"] = {
265337,
},
["Wichtelschwarm"] = {
265339,
434474,
434476,
434479,
},
["Entweihtes Begräbnis"] = {
265342,
},
["Krötenplage"] = {
265352,
265354,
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
["K'thir beschwören"] = {
265355,
},
["Tiefenpfuhlverderbnis reinigen"] = {
265356,
},
["Aufwühlender Betrug"] = {
265358,
265360,
265361,
265363,
265369,
265402,
265437,
281473,
},
["Pestzunge"] = {
265364,
},
["Verdammter Schlitzer"] = {
265365,
},
["Sandstrahlen"] = {
265367,
275364,
279464,
279465,
},
["Beherzte Verteidigung"] = {
265368,
},
["Freigelassen"] = {
265373,
272117,
289188,
302489,
},
["Kimbuls Krallenhieb"] = {
265375,
},
["Hakenschlinge"] = {
265377,
1266374,
1266378,
1266381,
},
["Hier drüben!"] = {
265379,
},
["8.0 Drustvar - Corlain - Summon Winston (Vehicle) - Blow Whistle - Audio"] = {
265380,
},
["Marching Death Trigger"] = {
265381,
},
["Gebet der Loa: Regeneration"] = {
265382,
265647,
},
["Winterwinde"] = {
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
["Tod bedingt Leben"] = {
265384,
},
["Zone der Schmerzen"] = {
265386,
},
["Rituelles Opfer"] = {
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
["Opferhaltung"] = {
265389,
},
["Schrott werfen"] = {
265390,
461315,
474438,
1243275,
},
["Fleischrandale"] = {
265391,
265392,
265393,
},
["Eiskältefallen"] = {
265394,
},
["Warfront NPC"] = {
265395,
265398,
265399,
265400,
266161,
279514,
},
["Betäubt."] = {
265396,
333930,
382437,
},
["Laute Glocke"] = {
265407,
345553,
},
["Versteinerte Weidenrute"] = {
265409,
265413,
292823,
292824,
},
["Schwarzfausts Verdammnisklinge"] = {
265414,
292975,
},
["Schwarzfausts Verdammnissäge"] = {
265416,
},
["Nagajagd"] = {
265417,
265564,
268597,
273574,
},
["Trübklinge von Shahram"] = {
265419,
292991,
},
["Tropfende Weide"] = {
265420,
265421,
},
["Pläne beschafft"] = {
265424,
},
["Haiangriff"] = {
265430,
},
["Add Shield Block Flat"] = {
265432,
},
["Verkümmernder Fluch"] = {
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
["Stinkendes Fleisch"] = {
265438,
},
["Tinktur der bruchstückhaften Macht"] = {
265440,
},
["Scatter Shot Protection Aura"] = {
265441,
},
["Tinktur der Ströme"] = {
265442,
},
["Tinktur der unendlichen Tiefe"] = {
265443,
},
["Tinktur des weiten Horizonts"] = {
265444,
},
["Tinktur des Tiefensogs"] = {
265446,
},
["Schlangenbeschwörung"] = {
265447,
268008,
},
["Permanent Feign Death On Spawn"] = {
265448,
},
["Kind clonen"] = {
265453,
},
["Credit - Ring Looted"] = {
265457,
},
["In Ketten"] = {
265458,
285764,
},
["Sprache: Gnomenbinär"] = {
265460,
},
["Sprache: Goblinbinär"] = {
265461,
},
["Sprache: Kalimag"] = {
265462,
},
["Sprache: Mondkin"] = {
265463,
},
["Sprache: Nerglisch"] = {
265464,
},
["Sprache: Shath'Yar"] = {
265465,
},
["Sprache: Waldgeistsprache"] = {
265466,
},
["Sprache: Zombie"] = {
265467,
},
["Rak'jan Ride (DNT)"] = {
265471,
265472,
265548,
273976,
273985,
},
["Modsprache: Shath'Yar"] = {
265473,
},
["Leiche fressen"] = {
265474,
},
["Blitzverzaubert"] = {
265475,
265480,
},
["Großer Rückstoß"] = {
265481,
},
["Kind läuft weg"] = {
265483,
},
["Moxis Explosion"] = {
265484,
},
["Button Trigger"] = {
265485,
340508,
},
["Kinderabgrenzung"] = {
265486,
280904,
},
["Despawn Kid Ping"] = {
265492,
},
["Ping Trigger Target"] = {
265494,
268863,
},
["Dornenform"] = {
265501,
},
["[NOT USED] Summon Vorrik Guardian"] = {
265507,
},
["Ätzende Zorndämpfe"] = {
265508,
},
["Müll fressen"] = {
265509,
},
["Geistentzug"] = {
265511,
337705,
337709,
1294760,
},
["Credit - Ceremony Observed"] = {
265513,
},
["Nach Zandalar"] = {
265516,
265517,
},
["Griff des Abgrunds"] = {
265518,
265520,
265521,
},
["Raptorgestalt"] = {
265522,
271899,
283966,
285889,
},
["Totem des Geistentzugs beschwören"] = {
265523,
},
["Terrorhorngestalt"] = {
265527,
284018,
},
["Blutschlund"] = {
265533,
},
["Faulige Galle"] = {
265537,
265538,
265540,
265542,
},
["Stab1"] = {
265545,
},
["Stab2"] = {
265546,
},
["HitReact1"] = {
265547,
},
["Rak'jan Ride, Clear (DNT)"] = {
265549,
273981,
},
["Ping Summons (DNT)"] = {
265550,
284557,
1226332,
},
["Vorriks Sperrfeuer"] = {
265551,
},
["Elektrorausch"] = {
265552,
265553,
265555,
},
["Summon Hatchling Questgiver [NOT USED]"] = {
265565,
},
["Kollisionsansturm"] = {
265566,
368032,
368034,
368048,
368060,
},
["Dunkles Omen"] = {
265568,
265625,
},
["HitReact2"] = {
265571,
},
["AttackMelee1"] = {
265572,
},
["AttackCast1"] = {
265573,
},
["Vergangenheit offenbaren"] = {
265576,
},
["Blasenblitz"] = {
265581,
440501,
440502,
},
["Blasenbeschuss"] = {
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
["Greifende Klaue"] = {
265583,
},
["Chamäleonshaut"] = {
265585,
},
["Placeholder IGC"] = {
265586,
265587,
},
["Abandon WQ"] = {
265588,
265589,
265590,
265592,
},
["Ätherisch"] = {
265591,
284311,
384443,
},
["Zielmarkierer"] = {
265593,
1215672,
},
["Scenario Start FTB"] = {
265595,
342622,
},
["Conversation: Temple Arrival"] = {
265599,
},
["Cosmetic: Reclaiming Spear"] = {
265600,
},
["Akunda"] = {
265605,
265623,
272212,
272214,
272215,
},
["Credit - Carved Stone Clue Five"] = {
265606,
},
["Junge herbeirufen"] = {
265613,
265616,
},
["Eisiger Ansturm"] = {
265614,
265615,
1230272,
1230273,
},
["Zackenschlag"] = {
265618,
},
["Ertränkende Tiefe"] = {
265621,
265634,
265681,
},
["Wassergeschosse"] = {
265626,
},
["Summon Vorrik (DNT)"] = {
265628,
},
["Mastiffseuche"] = {
265630,
},
["Victory1"] = {
265631,
},
["Rak'jan Ride, Clear, No teleport  (DNT)"] = {
265632,
},
["Leichenverwandlung"] = {
265635,
},
["Knochenschmetterhieb"] = {
265636,
265638,
},
["Victory2"] = {
265637,
},
["Leiche auflösen"] = {
265640,
},
["Aufräumer beschwören"] = {
265641,
},
["Verseuchtes Knirschen"] = {
265642,
},
["Interaktion mit Maokkas Kiste"] = {
265643,
},
["Kill Credit: Ask Pa'ku for Help"] = {
265645,
},
["Wille des Verderbers"] = {
265646,
},
["Passphrase"] = {
265652,
265756,
},
["Ziel schröpfen"] = {
265653,
},
["Negationsgriff"] = {
265654,
265667,
},
["Krag'was Macht"] = {
265655,
265657,
},
["Spion beschwören"] = {
265659,
307330,
},
["Verderbnispakt"] = {
265662,
},
["Fauliger Schlick"] = {
265663,
265665,
},
["Der Aufräumer kommt!"] = {
265671,
},
["Orb of Corruption Area Trigger"] = {
265672,
},
["Wachstumsleiste"] = {
265674,
265746,
265762,
265768,
268244,
275583,
275593,
275605,
},
["Varigg - Visual Passive"] = {
265675,
},
["[DNT] WQ: 50786 General Trigger 3"] = {
265676,
},
["Pfeilschnelle Dolche"] = {
265679,
329916,
389245,
},
["Giftiger Nebel"] = {
265680,
265682,
325836,
326574,
326629,
327100,
},
["Wurzeln"] = {
265689,
265690,
265691,
275802,
},
["Flag Quest and Add Rep"] = {
265692,
265710,
},
["Azeritenergie"] = {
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
["Blocker Aura"] = {
265714,
280066,
314028,
314986,
330360,
345050,
352921,
354327,
356509,
374966,
383482,
},
["Gezeitenblutaufprall"] = {
265717,
},
["7.3.5 Boost 110 - Artifact Quest Credit Per Spec [DNT]"] = {
265719,
265727,
265996,
282728,
},
["Nether Test"] = {
265728,
},
["Granatenwirbel"] = {
265729,
265730,
265733,
265734,
265744,
},
["Mod Scale 115%"] = {
265731,
},
["Vorriks Reittier"] = {
265732,
},
["Verderbnisimpuls"] = {
265736,
265738,
265740,
429028,
},
["Death Realm Phase Out"] = {
265739,
},
["Seelenessenz entziehen"] = {
265741,
},
["Goliathessenz entziehen"] = {
265743,
},
["_JKL - item expansion test"] = {
265745,
},
["[DNT] WQ: 50613 General Trigger 1"] = {
265747,
},
["Verwüstergeschütz"] = {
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
["Zurückgeholte Kugel"] = {
265755,
},
["Gold speien"] = {
265773,
290421,
1306736,
1312104,
},
["Details für Goliathentzug"] = {
265777,
265778,
265779,
},
["Schlangenböe"] = {
265781,
1296536,
1311987,
1311988,
},
["Azeritpräsenz"] = {
265782,
288187,
},
["Behelfsmäßigen Käfig öffnen"] = {
265784,
},
["Ping Crestfallen Villager"] = {
265785,
},
["Ping Nisha Guardian"] = {
265786,
},
["Alchemie von Zandalar"] = {
265787,
265788,
},
["Steinkreaturen erwecken"] = {
265790,
},
["Blauer Sandsturm"] = {
265794,
},
["Captured Villager Channeled Beam"] = {
265797,
},
["Auflösen des Sturms"] = {
265801,
},
["Schmiedekunst von Zandalar"] = {
265803,
265804,
},
["Verzauberkunst von Zandalar"] = {
265805,
265806,
},
["Ingenieurskunst von Zandalar"] = {
265807,
265808,
},
["Inschriftenkunde von Zandalar"] = {
265809,
265810,
},
["Juwelierskunst von Zandalar"] = {
265811,
265812,
},
["Lederverarbeitung von Zandalar"] = {
265813,
265814,
},
["Schneiderei von Zandalar"] = {
265815,
265816,
},
["Kochkunst von Zandalar"] = {
265817,
265818,
},
["Kräuterkunde der Scherbenwelt"] = {
265822,
},
["Kräuterkunde von Nordend"] = {
265824,
},
["Kräuterkunde des Kataklysmus"] = {
265826,
},
["Kräuterkunde von Pandaria"] = {
265828,
},
["Kräuterkunde von Draenor"] = {
265830,
},
["Kräuterkunde von Zandalar"] = {
265836,
267458,
},
["Bergbau der Scherbenwelt"] = {
265840,
},
["Bergbau von Nordend"] = {
265842,
},
["Bergbau des Kataklysmus"] = {
265844,
},
["Bergbau von Pandaria"] = {
265846,
},
["Bergbau von Draenor"] = {
265848,
},
["Bergbau von Zandalar"] = {
265854,
267482,
},
["Kürschnerei der Scherbenwelt"] = {
265858,
},
["Kürschnerei von Nordend"] = {
265860,
},
["Kürschnerei des Kataklysmus"] = {
265862,
},
["Kürschnerei von Pandaria"] = {
265864,
},
["Kürschnerei von Draenor"] = {
265866,
},
["Kürschnerei von Zandalar"] = {
265872,
267486,
},
["Generic - Spawn Alpha (10%)"] = {
265873,
},
["Kapitän ermächtigen"] = {
265874,
},
["Spy Transform"] = {
265875,
},
["Mörser aufstellen"] = {
265884,
},
["Fackelschlag"] = {
265889,
},
["Zeth'jir Cannon Aura"] = {
265890,
},
["Ausgeweidet"] = {
265891,
267032,
},
["Korthek Finale Scene (DNT)"] = {
265894,
},
["Blood Stain Credit"] = {
265897,
},
["Instantly Despawn Personal Phase (DNT)"] = {
265899,
},
["Teleport for Korthek Scene (DNT)"] = {
265902,
},
["An Bord gehen"] = {
265904,
269221,
273850,
277194,
278047,
283196,
286328,
289785,
},
["Emote to Player: Stand var 1"] = {
265907,
},
["Ladung entfesseln"] = {
265911,
1293475,
},
["Ladung ansammeln"] = {
265912,
1293464,
1310739,
},
["Client Scene: Exposing Ashvane"] = {
265916,
},
["Client Scene Complete/Cancel"] = {
265917,
},
["Ruf des Mammons"] = {
265923,
},
["Vulperabanner"] = {
265929,
},
["Xiwyllag-Flugfahrboot erstellen"] = {
265935,
},
["Fisch anbieten"] = {
265936,
},
["Monelitverstärktes Chassis"] = {
265937,
},
["9.0 Blacksmithing - Crafted Reagent 05"] = {
265938,
},
["9.0 Blacksmithing - Crafted Reagent 06"] = {
265939,
},
["Lähmende Unterkühlung"] = {
265942,
},
["Credit - Flowers Placed"] = {
265944,
},
["Rituelle Bandagen"] = {
265946,
},
["Ping Hatchling"] = {
265947,
},
["Gezackt"] = {
265948,
},
["Gezackte Teufelssaurierzähne"] = {
265950,
},
["Credit - Speak to Lord Waycrest"] = {
265951,
},
["Goldenes Händchen"] = {
265953,
265954,
},
["Ping Roarke on Quest Accept"] = {
265955,
},
["Auf offener Straße"] = {
265960,
},
["Cosmetic - Attack2H (Target CombatWound - Emote)"] = {
265961,
},
["Energieniveau"] = {
265970,
265971,
265972,
366484,
},
["Induktion"] = {
265974,
265975,
1290531,
1291817,
1309525,
},
["Blitzspitze"] = {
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
["Galvanisieren"] = {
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
["Energiekern"] = {
265989,
313104,
313106,
313107,
},
["Glanz"] = {
265991,
},
["Absorbing Lifeforce (DNT)"] = {
265993,
},
["Maden erschaffen"] = {
265997,
266003,
278437,
278438,
},
["Gestohlener Donner"] = {
266000,
},
["Schmutz versprühen"] = {
266004,
266006,
},
["Azerite Test Missile Chest"] = {
266007,
},
["Graben..."] = {
266014,
},
["Berührung des Voodoo"] = {
266018,
280926,
},
["Chaosfunke"] = {
266022,
325427,
326386,
},
["Widerlicher Geruch"] = {
266033,
},
["Hanging Corpse Visual"] = {
266038,
},
["Abwassereruption"] = {
266039,
266043,
266044,
},
["Motivierendes Heulen"] = {
266047,
},
["Hanging Corpse Rope Visual"] = {
266051,
},
["Schildkrötenschrei"] = {
266052,
},
["Decaying Corpse Visual"] = {
266057,
266084,
},
["Grabschleicher"] = {
266058,
},
["Charged Bolt Protection Aura"] = {
266060,
},
["Kleiner Rückstoß"] = {
266061,
352831,
},
["Reset Ping"] = {
266062,
266138,
280243,
319442,
},
["Schattenhaftes Abbild"] = {
266073,
},
["Fisch platzieren"] = {
266075,
},
["Metallschrott beschwören"] = {
266078,
},
["Credit - Lady Waycrest Found"] = {
266085,
},
["Schädel halten"] = {
266088,
},
["Leichenwürmer erschaffen"] = {
266090,
},
["Current Eat Target Tracker"] = {
266092,
},
["Jump Nearby Random"] = {
266093,
},
["Add 700 Rep"] = {
266094,
},
["Angreifer fortschicken"] = {
266096,
},
["Bogen abfeuern"] = {
266097,
275719,
392232,
392287,
392740,
392741,
1272991,
1295106,
},
["Rauchende Ladung vernichten"] = {
266098,
},
["Ping Barricade Guard"] = {
266100,
},
["Schlaf in der Hängematte"] = {
266101,
},
["Taxi to the Golden Throne"] = {
266110,
},
["Waffensammeln"] = {
266111,
},
["Seifenblasen"] = {
266112,
390894,
},
["Whispering Horror Spawn Cosmetics"] = {
266113,
},
["Stein spucken"] = {
266114,
266965,
},
["Extraheiße Fackel"] = {
266117,
},
["Vortexbarriere"] = {
266119,
266290,
266292,
},
["Zwiesprache mit Jani bereinigen"] = {
266125,
266126,
},
["Ablenkendes Geflüster"] = {
266127,
},
["Schatten hervorbringen"] = {
266130,
},
["Credit - Assassin Boss Killed"] = {
266131,
},
["Um Ei kümmern"] = {
266133,
},
["Cosmetic - Goblin with a Flamethrower"] = {
266140,
},
["Kriegsrufer"] = {
266143,
},
["Rope Channel (current target, Chest caster, base target)"] = {
266148,
},
["Azerite Test Missile Bar"] = {
266149,
},
["Gespenstischer Strahl"] = {
266150,
291406,
},
["Ketten zerbrechen"] = {
266160,
266300,
272393,
272396,
272398,
272399,
},
["Überschäumende Macht"] = {
266163,
279634,
281853,
282474,
284517,
284518,
},
["Schnee räumen"] = {
266169,
},
["Auslaugen"] = {
266173,
267237,
},
["Schreckensessenz"] = {
266181,
266184,
272829,
},
["Kreuzfeuerraketen"] = {
266182,
266186,
284269,
284270,
},
["Alchemistisches Feuer"] = {
266188,
266198,
266211,
},
["Schutzaura von 'Kreuzfeuerraketen'"] = {
266193,
},
["Rope Channel (current target, Chest caster, Chest target)"] = {
266195,
},
["Rope Aura (current target, Chest caster, Chest target)"] = {
266197,
},
["AI Cast - Vorrik Release"] = {
266202,
},
["Kul Tiras: Tiragarde Sound; Region: Prison - Sodden Depths - Bloody Explosion Breath"] = {
266205,
},
["Alchemistisches Feuer bereitstellen"] = {
266214,
266217,
266219,
},
["Alle löschen"] = {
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
["Positive Ping"] = {
266222,
267086,
},
["Avatar von Sethraliss"] = {
266223,
1301347,
1302942,
},
["Zurück zum Horst teleportieren"] = {
266224,
267094,
},
["Finsterer Blitz"] = {
266225,
270464,
},
["Duellantengilde"] = {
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
["Durchgedrehter Zombieraptor"] = {
266229,
},
["Abspalteraxt"] = {
266231,
},
["Entkräftende Rückhand"] = {
266237,
266240,
266241,
},
["Gräber ausheben"] = {
266244,
266247,
266250,
266251,
},
["Completion Ping"] = {
266246,
266254,
272583,
},
["Vergessene Signallampe"] = {
266249,
},
["Regelmäßiges Energetisieren"] = {
266255,
415092,
1233969,
},
["Sklaventreiber beschwören"] = {
266258,
266260,
266264,
266266,
},
["Mangelndes Vertrauen"] = {
266259,
},
["Rauer Wind"] = {
266261,
},
["Negative Area Trigger Visual"] = {
266262,
},
["Drust King Portal Visual"] = {
266263,
},
["Rasende Umarmung"] = {
266265,
},
["Ping Pterro"] = {
266268,
266270,
267088,
267091,
},
["Farming Stimulator Cleanup"] = {
266271,
},
["Friendly Unit Monitor"] = {
266282,
},
["Netzsturm"] = {
266287,
266289,
266293,
},
["Ende des Hüters"] = {
266294,
},
["Cosmetic - Goblin Supply Pile"] = {
266295,
},
["Zurück zum Anfang"] = {
266296,
266297,
267113,
267114,
274187,
1303438,
},
["Saurid à la Surprise aufgeben"] = {
266303,
},
["Tell Cleardawn and Webb to Move to Ashton"] = {
266305,
},
["Warn Players of Alchemical Fire"] = {
266307,
},
["Patentierter Bilgewasserflammenwerfer"] = {
266310,
266313,
},
["Erschöpfte Seele"] = {
266316,
},
["Bogenfeld"] = {
266318,
},
["Acquire Alchemist Phase Exclusion Aura"] = {
266456,
},
["Stoß der Todesberührung"] = {
266457,
},
["Acquire Alchemist Phase Exclusion Aura Cancel"] = {
266458,
},
["Azeritabsorbierung"] = {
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
["Ping Sezahjin"] = {
266462,
},
["Kanonenschlag"] = {
266464,
},
["Knochenauswuchs beschwören"] = {
266468,
},
["Todeslinse"] = {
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
["Schwarm beschwören"] = {
266476,
266477,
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
["Fähigkeit: Schwarm beschwören"] = {
266481,
},
["Kochmütze klauen"] = {
266484,
},
["Infusion: Kampfkraft"] = {
266486,
},
["Explain to Ashton Credit"] = {
266487,
},
["Infusion: Intelligenz"] = {
266488,
},
["Infusion: Seelenstärke"] = {
266490,
},
["Essenz des Sturms"] = {
266491,
},
["Ashton spoken to Credit"] = {
266492,
},
["Einstampfen"] = {
266495,
},
["Infusion: Weisheit"] = {
266496,
},
["Wisp Visual"] = {
266497,
},
["Minenlore"] = {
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
["Mächtiger Seelensplitter"] = {
266504,
},
["Reißklaue"] = {
266505,
289848,
374865,
396476,
1258136,
},
["Seelensplitter zurücksetzen"] = {
266507,
},
["Aufladung verbrauchen"] = {
266512,
},
["Blitzableitersteuerung"] = {
266513,
},
["Koordinierter Angriff"] = {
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
["Spawn Silithid Warrior"] = {
266913,
},
["Prachtmeerstreitross beschwören"] = {
266914,
},
["Saurid Surprise Wrap Up"] = {
266915,
266916,
},
["Doug Test - Rep Bar"] = {
266919,
},
["Wildheit im Blut"] = {
266921,
},
["Halbstarkes Reittier"] = {
266922,
},
["Galvanisiert"] = {
266923,
},
["Schlickflügelalbatros"] = {
266925,
},
["Elektroschocküberladung"] = {
266927,
},
["Ben'jin kann nicht markiert werden"] = {
266928,
},
["Totem Tell Player To Create Area Trigger"] = {
266930,
},
["Boah!"] = {
266931,
},
["Azeritkugeln"] = {
266936,
279955,
279956,
279958,
},
["Aufgespürt!"] = {
266938,
},
["Durchstürmen"] = {
266939,
266940,
266941,
266951,
267494,
429117,
429120,
429124,
429128,
429930,
1305749,
1305752,
1310760,
1310761,
},
["Gestohlener Blitz"] = {
266945,
},
["Brutaler Sprung"] = {
266946,
266947,
342124,
342125,
342126,
},
["Ornat der Schwarzzahnvandalen"] = {
266950,
},
["Ornat der Bilgeratten"] = {
266952,
},
["Kriminellen tragen"] = {
266955,
},
["Tell Cleardawn to go back to Mayor"] = {
266956,
},
["Blood Gate Cinematic"] = {
266958,
266959,
},
["Making Alchemical Fire Failed: Jumping"] = {
266960,
},
["Saurid Quest Invisibility 1"] = {
266961,
},
["Geruchsphiole"] = {
266966,
267232,
},
["Sturmerfüllt"] = {
266980,
278583,
},
["Blutspieß beschwören"] = {
266983,
},
["Am Tau ziehen"] = {
266984,
},
["Statue umgeworfen"] = {
266987,
266997,
},
["Statuenstrahl"] = {
266990,
},
["Reverse Cast Statue Beam"] = {
266991,
},
["Brawl Intro Conversation"] = {
266995,
281338,
},
["Rissklinge"] = {
267005,
},
["Cosmetic - SitGround and Cry Breakable"] = {
267006,
},
["Cry (Upper Body) Breakable Effect"] = {
267007,
},
["Lahmes Pferd"] = {
267011,
},
["Statuentreffer"] = {
267012,
},
["Feign Death With Reverse Death AnimKit After"] = {
267016,
},
["Event - Treadward Appears"] = {
267017,
268000,
},
["Power Bar Test"] = {
267021,
},
["Tierfalle"] = {
267025,
267042,
},
["Riesenblume"] = {
267026,
267043,
},
["Helle Laterne"] = {
267028,
267044,
},
["Leuchtender Samen"] = {
267029,
267040,
},
["Schwere Kiste"] = {
267030,
267041,
286791,
},
["Geflüster der Macht"] = {
267034,
267037,
},
["Abhusten"] = {
267035,
},
["Es wurde geklopft"] = {
267036,
267073,
267074,
267075,
267076,
267078,
267679,
267681,
},
["Halbstarken beschwören"] = {
267046,
},
["Kluftsplitter"] = {
267052,
},
["Schattenhafte Säbel"] = {
267054,
270565,
},
["Shadowy Sabers - Visual"] = {
267056,
},
["Void Creature - Whirlwind - Area Trigger"] = {
267061,
},
["Failure: Aura Removal Delay"] = {
267062,
},
["Failure: Aura Cancellation"] = {
267063,
},
["Leerenekel beschwören"] = {
267065,
},
["Instabilen Riss öffnen"] = {
267067,
},
["Heart of Azeroth Scene (DNT)"] = {
267070,
268798,
},
["G'huuns Verseuchung"] = {
267080,
267103,
274723,
274725,
},
["Gezeitenkartenset"] = {
267081,
276135,
},
["Zur Arena gehen"] = {
267082,
},
["Sturmböenkartenset"] = {
267083,
276123,
},
["Minigame Failure Visual"] = {
267084,
},
["Tiefenkartenset"] = {
267085,
276176,
},
["Blockadenkartenset"] = {
267087,
276202,
},
["Ping Sub"] = {
267093,
},
["Ping Vulpera Boss Fight Allies - End Fight"] = {
267106,
},
["Macht wiederhergestellt"] = {
267107,
},
["Garnison errichten: Zandalar"] = {
267109,
},
["Feuersprung"] = {
267115,
},
["Fußspuren"] = {
267119,
},
["Näher"] = {
267128,
},
["Hammer halten"] = {
267132,
279952,
1265374,
1312024,
},
["Flasche treten"] = {
267135,
},
["Roboschreiter beschwören"] = {
267136,
},
["Münzenfontäne"] = {
267138,
},
["Pterogefährt beschwören"] = {
267142,
},
["Raal und Ata beschwören"] = {
267143,
},
["Raals Aura"] = {
267147,
267148,
267149,
},
["Abtrünnigen gefunden"] = {
267150,
},
["Instabile Entladung"] = {
267156,
277511,
450731,
1285388,
1285446,
},
["Dunkle Inspiration"] = {
267157,
274264,
},
["Tückischer Schlund"] = {
267170,
270569,
},
["Dämonische Stärke"] = {
267171,
},
["Abschlussping"] = {
267173,
},
["Hai tot"] = {
267174,
},
["Tortollan Child Reaction"] = {
267175,
},
["SCS - SQL"] = {
267176,
},
["Winziger Elementar im Glas"] = {
267177,
},
["Münzenfontänengeschoss"] = {
267185,
},
["Tigerzorn"] = {
267188,
267254,
},
["~Zauberwirker der Anub'ar, kosmetischen Strahl beschwören"] = {
267191,
},
["Spawn Nerubian Caster"] = {
267192,
278194,
278196,
},
["Explodierendes rotes Fass"] = {
267193,
272708,
},
["Kanone beschwören"] = {
267200,
268169,
268201,
},
["Gischtvernebelter Leinenverband"] = {
267201,
},
["Tiefseebandage"] = {
267202,
},
["Eiterplagenbomber"] = {
267211,
267212,
267213,
282248,
},
["Geopferte Seelen"] = {
267214,
272591,
},
["Dämonisches Aufzehren"] = {
267215,
267971,
267972,
},
["Validate Isle 1 Complete"] = {
267219,
},
["Kneel/Use Standing Channel"] = {
267221,
},
["Beruhigende Bezauberung"] = {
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
["Schriftrolle einsammeln"] = {
267240,
},
["8.0 Carry Planks"] = {
267243,
},
["Zandalar Forever - Closing Scene"] = {
267245,
267247,
283883,
289366,
},
["Despawn Silithid Warrior"] = {
267249,
},
["Luftschiffbombardement"] = {
267250,
267289,
267378,
},
["Azerit werfen"] = {
267252,
},
["Erdwall"] = {
267256,
},
["Beute fallen lassen"] = {
267265,
330710,
330719,
330731,
330791,
331113,
331919,
},
["Kua'fon"] = {
267270,
301841,
},
["Janis Flüstern"] = {
267272,
},
["Terrorwolf der Mag'har"] = {
267274,
},
["Wagenhindernis"] = {
267281,
281615,
},
["Hindernis getroffen"] = {
267286,
},
["Zum Start teleportieren"] = {
267294,
342669,
},
["Geisterhund beschwören"] = {
267296,
},
["FTB"] = {
267297,
},
["Rückkehr der Flotte"] = {
267298,
},
["Abgrund rufen"] = {
267299,
267304,
267306,
},
["Plankenhindernis"] = {
267307,
},
["Abgründige Eruption"] = {
267310,
267311,
},
["Macht der Leere"] = {
267312,
1241715,
},
["Meisterschaft: Urteil des Hochlords"] = {
267316,
},
["Nazmir Template Fix"] = {
267317,
},
["Kahn von Kul Tiras"] = {
267320,
},
["Holzstapelhindernis"] = {
267323,
},
["Gezinkter Würfel - Meisterschaft"] = {
267325,
267326,
},
["Gezinkter Würfel - Tempo"] = {
267327,
267329,
},
["Gezinkter Würfel - Kritischer Trefferwert"] = {
267330,
267331,
},
["Harlans schmierige Würfel"] = {
267337,
274835,
},
["Schriftrolle der Verbrennung abbrechen"] = {
267338,
},
["Priscillas Schuss"] = {
267339,
},
["Fallen lassen"] = {
267343,
268304,
346202,
361520,
361527,
363134,
363158,
372454,
391985,
393390,
},
["Vorriks Bollwerk"] = {
267347,
},
["Vorriks Zorn"] = {
267349,
},
["Bilgerattengebräu"] = {
267351,
281357,
},
["Fasshindernis"] = {
267355,
281617,
},
["Partylöwen der Bilgeratten"] = {
267358,
},
["Umklammerung der Versunkenen Stadt"] = {
267360,
267425,
267442,
267444,
267542,
274556,
278209,
},
["Vorriks Aufladung"] = {
267361,
},
["Verschleierte Zwiesprache"] = {
267362,
},
["[NOT USED] Lightning Orb Collector"] = {
267366,
},
["Stille der Loa"] = {
267369,
},
["Umarmung des Waldes"] = {
267374,
},
["Klebriger Honig"] = {
267375,
267379,
267399,
438980,
438997,
439003,
439005,
},
["Ruhestein von Zuldazar"] = {
267381,
},
["Abbild von Lord Sturmsang"] = {
267384,
},
["~Interagieren (Kortheks Krolusk beschwören)"] = {
267386,
},
["Bettelbecher halten"] = {
267387,
},
["Witch Doctor Summon Visual"] = {
267388,
},
["Zeit zu kämpfen!"] = {
267389,
},
["Headhunter Summon Visual"] = {
267394,
},
["Berserker Summon Visual"] = {
267395,
},
["Cosmetic Pistol"] = {
267396,
},
["Pavise (DNT)"] = {
267400,
},
["Highlander (DNT)"] = {
267401,
},
["Bösartige Giftdrüse"] = {
267402,
},
["AOE Knockback + Eject All Passengers"] = {
267403,
},
["Haymaker  (DNT)"] = {
267405,
},
["AOE Knockback"] = {
267411,
279950,
},
["Cosmetic Missile Transform"] = {
267413,
},
["Ziel zu sich selbst teleportieren"] = {
267414,
267415,
319517,
},
["Kill Credit to Tap List"] = {
267416,
},
["Schubkarre voll Kohlköpfe"] = {
267417,
281626,
},
["Kill Credit AOE"] = {
267420,
},
["Jangalars Ben'jinschutz beschwören"] = {
267421,
},
["Boss 1 Assist"] = {
267422,
},
["Cradle Baby"] = {
267424,
},
["Cradle Cat"] = {
267426,
},
["Cradle Basket"] = {
267429,
},
["Brutosauruskanalisierung"] = {
267431,
},
["Mech aktivieren"] = {
267433,
1213893,
},
["Send Witches on their way"] = {
267436,
},
["Boss 2 Assist"] = {
267437,
},
["~Jangalars Projektion von Maka'fon beschwören"] = {
267440,
},
["Gezackte Axt"] = {
267441,
407120,
456653,
},
["Mech reiten"] = {
267443,
},
["Waycrest Manor - Horde Intro RP"] = {
267446,
},
["JKL - Grow"] = {
267450,
},
["Ride Battle Krolusk - Player (Reverse Cast)"] = {
267451,
},
["Schlachtkrolusk"] = {
267456,
272731,
},
["Waycrest Manor - Alliance Intro RP Part 01"] = {
267460,
},
["Licht des Beschützers"] = {
267461,
},
["Verrottende Eruption"] = {
267462,
},
["Zu Tode geschockt"] = {
267463,
},
["Waycrest Manor - Alliance Intro RP Part 02"] = {
267469,
},
["Entfesselte Funken"] = {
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
["Summon Debris Pile (PH)"] = {
267475,
},
["\"X\" markiert die Stelle"] = {
267481,
333403,
},
["Destruction FX"] = {
267485,
},
["Eisige Reflexion"] = {
267487,
267488,
},
["Vermessung von Zandalar"] = {
267490,
},
["Berserker Assist Teleport"] = {
267491,
},
["Metdusche"] = {
267492,
267507,
},
["Richtung anzeigen"] = {
267497,
324798,
324800,
},
["Handwerkskunst von Zandalar"] = {
267498,
},
["Cancel Elemental Aura"] = {
267502,
},
["Tausend Mäuler"] = {
267509,
278827,
278830,
278834,
},
["Waycrest Manor - First Boss Defeated (Alliance)"] = {
267510,
},
["Waycrest Manor - First Boss Defeated (Horde)"] = {
267512,
},
["Waycrest Manor - Second Boss Defeated (Alliance)"] = {
267514,
},
["Waycrest Manor - Second Boss Defeated (Horde)"] = {
267516,
},
["Waycrest Manor - Third Boss Defeated (Alliance)"] = {
267518,
},
["Hexendoktorunterstützung: Teleport"] = {
267519,
273050,
},
["Waycrest Manor - Third Boss Defeated (Both)"] = {
267520,
},
["Schneidende Woge"] = {
267522,
267523,
},
["Die Versunkene Stadt"] = {
267524,
267525,
},
["Cosmetic - WABound01 (With Shackles) Breakable"] = {
267527,
462839,
},
["Ladung verwenden"] = {
267529,
},
["Segen der Natur"] = {
267530,
343043,
343047,
343048,
},
["Schnitterstrudel"] = {
267531,
267533,
272374,
272377,
272397,
},
["Honigklauen"] = {
267532,
},
["Erstarrt"] = {
267534,
},
["Korthek's Lightning Aura"] = {
267536,
},
["Fortschritt überprüfen"] = {
267538,
},
["Kill Credit to Player"] = {
267539,
267540,
275739,
275750,
278461,
327938,
327939,
340862,
345221,
1242144,
1242145,
},
["Kul Tiran Cannon Visual"] = {
267541,
},
["Berappen"] = {
267546,
},
["Knapp bei Kasse"] = {
267547,
},
["Sog des Leviathans"] = {
267548,
},
["Hornissenschwarm"] = {
267550,
},
["Erschreckend göttliche Präsenz"] = {
267552,
268275,
},
["Pollenraserei"] = {
267553,
},
["_JKL - Item Enchantment Test"] = {
267554,
},
["_JKL - Item Enchantment Test - Enchantment A"] = {
267555,
},
["Munition beschaffen"] = {
267561,
},
["Schredder"] = {
267562,
351976,
},
["Lager der Sanitäter"] = {
267563,
},
["Gnomenmagier"] = {
267564,
},
["Kanonenkugeln"] = {
267565,
},
["Shredder Credit"] = {
267566,
},
["Waycrest Manor - Waycrests Defeated (Horde)"] = {
267595,
267609,
},
["Disc Boss Phase One Token Dummy"] = {
267596,
},
["Waycrest Manor - Waycrests Defeated (Alliance)"] = {
267597,
},
["Disc Boss Default Token Dummy"] = {
267599,
},
["Disc Boss Phase Mythic  Token Dummy"] = {
267600,
},
["Abgeschlossener Erfolg"] = {
267613,
270325,
333096,
1276229,
},
["Macht verleihender Ast"] = {
267614,
},
["Scheuernder Schleim"] = {
267616,
},
["Flüssigkeiten entziehen"] = {
267618,
334748,
334749,
338690,
},
["Teleport: Silithus"] = {
267619,
269799,
453374,
},
["Göttliche Rache"] = {
267620,
267621,
267975,
},
["AI Cast - Destroy Suppression Gate"] = {
267623,
},
["Unterdrückungstor zerstören"] = {
267624,
},
["Surging Darkness Energy Bar"] = {
267625,
267629,
},
["Eschenmal"] = {
267627,
},
["~Kronsteiganwesen - Gorak Tuls Ankunft"] = {
267628,
},
["Magnis Weltquests"] = {
267630,
},
["Kill Credit: Iron"] = {
267632,
275921,
},
["Entreißen"] = {
267633,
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
["Gesalzener Panzer"] = {
267634,
},
["~Nazmir-Intro abgeschlossen"] = {
267635,
},
["Sturmritual"] = {
267636,
267640,
267644,
271037,
},
["~Schattenhaftes Portal - visuell"] = {
267638,
},
["Verderbnis verbrennen"] = {
267639,
1311956,
},
["Schattenhaften Riss beschwören"] = {
267641,
},
["Orgelgeschosse"] = {
267643,
267646,
},
["Schattenhafter Splitter"] = {
267645,
},
["Azerit absorbieren"] = {
267647,
268335,
269702,
269704,
277418,
284236,
313657,
},
["Knollig tritt dem Kampf bei"] = {
267651,
267652,
},
["Grix arbeitet an der Schmiede"] = {
267653,
},
["Fungumantentod"] = {
267654,
},
["Unreine Ansteckung"] = {
267657,
267659,
267660,
},
["Grix arbeitet am Amboss"] = {
267658,
281608,
},
["Peon rufen"] = {
267661,
474284,
},
["Eisenvorkommen"] = {
267662,
},
["Portal: Zuldazar"] = {
267663,
268778,
271204,
299895,
},
["Lebensgeschwindigkeit"] = {
267665,
},
["Knolligs Ansturm"] = {
267668,
267670,
},
["Kosmetische Geschossverwandlung"] = {
267669,
},
["Winde des Krieges"] = {
267671,
269214,
270675,
},
["~Nazmirvorlagenreparatur"] = {
267673,
},
["Dornenklauen"] = {
267676,
},
["Blendende Nebel"] = {
267682,
},
["Azeritadern"] = {
267683,
270673,
270674,
283311,
},
["~Jagdendegespräch"] = {
267689,
},
["Riesenschlurferei"] = {
267690,
},
["~Priscillas sprechender Kopf 1"] = {
267691,
},
["~Priscillas sprechender Kopf 2"] = {
267692,
},
["~Priscillas sprechender Kopf 3"] = {
267693,
},
["Waycrest Manor - Lady Waycrest Approach Conversation"] = {
267694,
},
["Kanonenkugeln tragen"] = {
267695,
273601,
275815,
},
["Waycrest Manor - Gorak Tul Defeated"] = {
267696,
},
["Arena Leash Area Trigger 100 yds / 80 yds"] = {
267699,
},
["G'huuns Blick"] = {
267700,
275160,
},
["Leinenschutz"] = {
267701,
},
["Bestatten"] = {
267702,
267707,
271555,
271556,
271569,
},
["~Klonk Credit"] = {
267703,
},
["~Fixi Credit"] = {
267704,
},
["~Kai Credit"] = {
267705,
},
["~Klaus Credit"] = {
267706,
},
["Sarg öffnen"] = {
267758,
271290,
1316958,
1316960,
},
["~Warnung: Distanzschutz"] = {
267760,
},
["Schreckliche Axt"] = {
267762,
},
["Elende Absonderung"] = {
267763,
},
["Rütteln"] = {
267764,
},
["Flugpunkt lehren: Fähre - Der Osthafen"] = {
267765,
},
["~Brackish Void Base Cosmetic"] = {
267766,
},
["Mumifizierungsritual"] = {
267770,
267834,
},
["Eisenlager"] = {
267773,
282551,
},
["~Schattennova, Timer hinzufügen"] = {
267776,
267777,
},
["Arena Leash Area Trigger 70 yds / 50 yds"] = {
267779,
},
["Arkanes Tempogeschoss"] = {
267780,
},
["Xun Xun Question Credit"] = {
267781,
},
["Überschäumende Essenz"] = {
267784,
281186,
},
["Grässlicher Schuss"] = {
267786,
},
["Sterilisierender Schlag"] = {
267787,
},
["Azeritverderbnis"] = {
267788,
267921,
268351,
271960,
272044,
272174,
275981,
276067,
},
["Ruderboot von Kul Tiras"] = {
267794,
270468,
271202,
277551,
},
["Feuriger Schuss"] = {
267796,
},
["Selbstzerstörungswarnung"] = {
267804,
},
["Bot AI Regroup Advert"] = {
267808,
},
["Verteidigungsraster"] = {
267810,
267821,
267831,
267832,
267833,
279687,
279692,
},
["Cosmetic Dark Etching"] = {
267811,
267812,
},
["Blutwirt"] = {
267813,
268099,
268103,
},
["Bewohner des ersten Raums"] = {
267814,
},
["Finstere Entschlossenheit"] = {
267815,
267816,
268074,
269507,
},
["Bewohner des zweiten Raumes"] = {
267817,
},
["Schneidender Ausbruch"] = {
267818,
},
["Bewohner des dritten Raumes"] = {
267819,
},
["Nahjeens Lied"] = {
267822,
},
["Azeritwunde"] = {
267823,
285629,
},
["Seele vernarben"] = {
267824,
},
["Cosmetic - WAHang01 (With Shackles) Breakable"] = {
267827,
},
["Zauljinflasche"] = {
267828,
},
["Segen des Orkans"] = {
267830,
},
["Schlüsselsteinkarte festlegen: Finsterherzdickicht"] = {
267835,
1237297,
},
["Gegenwind"] = {
267836,
267838,
267841,
267842,
387627,
387793,
389495,
391382,
395501,
395624,
395725,
395736,
395742,
},
["Höhlenrückstoß"] = {
267837,
},
["Als \"Schlecht\" markieren"] = {
267843,
1316988,
},
["Schlüsselsteinkarte festlegen: Rabenwehr"] = {
267846,
},
["Schlüsselsteinkarte festlegen: Kathedrale der Ewigen Nacht"] = {
267847,
},
["Schlüsselsteinkarte festlegen: Hof der Sterne"] = {
267848,
},
["Schlüsselsteinkarte festlegen: Auge Azsharas"] = {
267849,
},
["Schlüsselsteinkarte festlegen: Hallen der Tapferkeit"] = {
267850,
},
["Schlüsselsteinkarte festlegen: Seelenschlund"] = {
267851,
},
["Schlüsselsteinkarte festlegen: Unteres Karazhan"] = {
267852,
},
["Schlüsselsteinkarte festlegen: Oberes Karazhan"] = {
267853,
},
["Schlüsselsteinkarte festlegen: Sitz des Triumvirats"] = {
267854,
},
["Schlüsselsteinkarte festlegen: Arkus"] = {
267855,
},
["Schlüsselsteinkarte festlegen: Verlies der Wächterinnen"] = {
267856,
},
["Schlüsselsteinstufe festlegen: 15"] = {
267857,
},
["Schlüsselsteinstufe festlegen: 16"] = {
267858,
},
["Schlüsselsteinstufe festlegen: 17"] = {
267860,
},
["Schlüsselsteinstufe festlegen: 18"] = {
267861,
},
["Schlüsselsteinstufe festlegen: 19"] = {
267862,
},
["Schlüsselsteinstufe festlegen: 20"] = {
267863,
},
["Schlüsselsteinstufe festlegen: 21"] = {
267864,
},
["Schlüsselsteinstufe festlegen: 22"] = {
267865,
},
["Schlüsselsteinstufe festlegen: 23"] = {
267866,
},
["Schlüsselsteinstufe festlegen: 24"] = {
267867,
},
["Schlüsselsteinstufe festlegen: 25"] = {
267868,
},
["Schlüsselsteinstufe festlegen: 26"] = {
267869,
},
["Schlüsselsteinstufe festlegen: 27"] = {
267870,
},
["Schlüsselsteinstufe festlegen: 28"] = {
267871,
},
["Schlüsselsteinstufe festlegen: 29"] = {
267872,
},
["Schlüsselsteinstufe festlegen: 30"] = {
267873,
},
["Geborgener Helm"] = {
267876,
},
["Portal: Boralus"] = {
267877,
268969,
281400,
288621,
299651,
},
["Unterwegs"] = {
267879,
413832,
418261,
418264,
424382,
1250026,
},
["Wundenbinder"] = {
267880,
269085,
270677,
},
["Konzentrierte Heilung"] = {
267882,
272258,
272260,
},
["Retter"] = {
267883,
269108,
270679,
441149,
441150,
441151,
},
["Kräftigende Kühle"] = {
267884,
272275,
272276,
272428,
272436,
},
["Flüchtige Erholung"] = {
267886,
272570,
272572,
289362,
},
["Schnelligkeitszauberschutz"] = {
267888,
267890,
267891,
267902,
},
["Gesegnete Omen"] = {
267889,
271818,
271843,
280052,
},
["Synergetisches Wachstum"] = {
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
["Ping Bilgewater"] = {
267893,
},
["Hinderndes Spalten"] = {
267899,
},
["Dynamite Trigger"] = {
267900,
},
["Segen der Eisenflanke"] = {
267901,
},
["Verstärkungszauberschutz"] = {
267903,
267904,
267905,
267952,
268186,
272001,
272002,
},
["Zombie Appear (DNT)"] = {
267906,
267908,
267909,
267910,
},
["Herz von Azeroth"] = {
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
["Schwarznessel aussaugen"] = {
267917,
267918,
},
["Ewige Ruhe"] = {
267924,
},
["Lederrückenschriftrolle"] = {
267925,
},
["Esst mich!"] = {
267926,
267929,
435132,
435134,
1282210,
},
["Alpha Flagging Area Trigger Script"] = {
267927,
},
["Stab"] = {
267928,
},
["Defensive Zauberschutze"] = {
267931,
},
["Ablegen der Fähre"] = {
267932,
},
["Cosmetic Lord Waycrest Knockdown"] = {
267937,
},
["Ping Miranda"] = {
267939,
},
["Urok Dreadtick Burst (DNT)"] = {
267940,
},
["Verteidigung neu starten"] = {
267957,
},
["Nächster Windtunnel: Osten"] = {
267967,
},
["Nächster Windtunnel: Westen"] = {
267968,
},
["Verknüpfte Essenz"] = {
267979,
},
["Schützende Aura"] = {
267981,
},
["Schützender Blick"] = {
267982,
},
["Prinz Malchezaar beschwören"] = {
267986,
},
["Satyr der Illidari beschwören"] = {
267987,
},
["Bösartigen Höllenhund beschwören"] = {
267988,
},
["Augen von Gul'dan beschwören"] = {
267989,
},
["Schrecken der Leere beschwören"] = {
267991,
},
["Eiterplage beschwören"] = {
267992,
},
["Schattenhund beschwören"] = {
267996,
455465,
},
["Netherportalauflösung"] = {
268002,
272443,
281311,
},
["Mauer erklettern"] = {
268003,
},
["Reißender Stoß"] = {
268007,
303501,
375937,
442442,
},
["Aufsammelbares Eisenlager"] = {
268026,
},
["Heilende Strömung"] = {
268030,
},
["Krag'wa den Schrecklichen verlassen"] = {
268032,
},
["Korb auf dem Arm wiegen"] = {
268034,
268057,
268058,
268060,
268083,
},
["Nachhaltige Sporenkapseln"] = {
268035,
268062,
268068,
278708,
},
["Schlüsselsteinaffix hinzufügen: Tyrannisch"] = {
268036,
},
["Schlüsselsteinaffix hinzufügen: Verstärkt"] = {
268037,
},
["Schlüsselsteinaffix hinzufügen: Wimmelnd"] = {
268038,
},
["Schlüsselsteinaffix hinzufügen: Vulkanisch"] = {
268039,
},
["Schlüsselsteinaffix hinzufügen: Launisch"] = {
268040,
},
["Schlüsselsteinaffix hinzufügen: Wütend"] = {
268041,
},
["Schlüsselsteinaffix hinzufügen: Nekrotisch"] = {
268042,
},
["Brennende Seelen"] = {
268045,
268047,
},
["Schlüsselsteinaffix hinzufügen: Anstachelnd"] = {
268049,
},
["Anker der Bindung"] = {
268050,
268059,
},
["Schlüsselsteinaffix hinzufügen: Schrecklich"] = {
268051,
},
["Schlüsselsteinaffix hinzufügen: Blutig"] = {
268052,
},
["Schlüsselsteinaffix hinzufügen: Bebend"] = {
268053,
},
["Schlüsselsteinaffix hinzufügen: Explosiv"] = {
268055,
},
["Schlüsselsteinaffix hinzufügen: Platzend"] = {
268056,
},
["Teleport nach Nazmir"] = {
268064,
274186,
},
["Cancel Summons (DNT)"] = {
268066,
284562,
284607,
287445,
287452,
},
["Torgas Geist aufrechterhalten"] = {
268069,
},
["Tell Cesi to Move into Cove"] = {
268073,
},
["Aura der Gleichgültigkeit"] = {
268077,
268080,
},
["Tilgende Läuterung"] = {
268089,
268095,
269051,
269057,
279200,
},
["Fehler - Zu viel Eisen"] = {
268096,
},
["Fehler - Kein Eisen zum Aufsammeln"] = {
268101,
},
["Aura der Dornen"] = {
268122,
268125,
268126,
},
["X-P100D"] = {
268128,
268282,
},
["Erfrischende Kaja'Cola"] = {
268129,
268130,
},
["Schwindende Kraft"] = {
268140,
268144,
},
["Cleanup Rope Cannnon"] = {
268153,
},
["Carry Treasure Chest (Zandalari, Iron)"] = {
268158,
},
["Taukanone"] = {
268167,
},
["Rituelle Qual"] = {
268170,
268672,
},
["Quälendes Ritual"] = {
268171,
268673,
},
["Carry Gold Nugget (Large)"] = {
268172,
},
["Tentakel der Verderbnis"] = {
268174,
},
["Leerhäscher"] = {
268175,
},
["Windschwall"] = {
268177,
373201,
1246211,
},
["Carry Statue (Mogu Golden)"] = {
268179,
},
["Geringer Schnelligkeitszauberschutz"] = {
268183,
268184,
},
["Eisgekühlte Schorle"] = {
268185,
280604,
1214776,
},
["Orkanwinde"] = {
268187,
268188,
400142,
1288864,
1288869,
1288873,
1288874,
1288885,
1289754,
1289755,
1289756,
1289758,
1289761,
1310720,
1311805,
1311808,
},
["Salzige Seepocke"] = {
268191,
},
["Windritual"] = {
268195,
274440,
297981,
298006,
},
["Salzige Kaskade"] = {
268197,
},
["Festsitzende Verderbnis"] = {
268198,
},
["Grüne Eier ausbrüten"] = {
268199,
},
["Braune Eier ausbrüten"] = {
268200,
},
["Schriftrollen lesen"] = {
268205,
},
["Finsteres Portal"] = {
268208,
},
["Vision der Vergangenheit bezeugen"] = {
268209,
268369,
268370,
268371,
},
["Geringer Verstärkungszauberschutz"] = {
268211,
268212,
},
["General Trigger 'A\" (Self and Summons - 50 Yds)"] = {
268213,
},
["Fleisch aufschlitzen"] = {
268214,
303162,
},
["Steinkette"] = {
268215,
},
["Im Sand buddeln"] = {
268225,
},
["Carry Treasure Chest (Zandalari, Gold)"] = {
268227,
},
["Purpurroter Hieb"] = {
268230,
},
["Aufnahmeort"] = {
268232,
},
["Elektrisierender Schock"] = {
268233,
},
["Gallexplosion"] = {
268234,
},
["Brieffledermaus der Nazmani"] = {
268235,
268410,
},
["Schiffbrechersturm"] = {
268236,
268239,
268242,
},
["Anbrüllen"] = {
268240,
1214144,
1214213,
},
["Erster Maat Jamboya"] = {
268241,
},
["Verteidigungsstrahl von Uldir"] = {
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
["Außenbereich"] = {
268247,
268269,
},
["Summon Stalker that Pings Summoner"] = {
268249,
},
["Phase 2"] = {
268251,
466706,
1224404,
1224405,
1272966,
1273446,
1280127,
1293480,
1293481,
},
["Quest markieren"] = {
268254,
275710,
431124,
431126,
431127,
431130,
1248019,
},
["Spross von G'huun beschwören"] = {
268262,
268266,
268268,
271813,
},
["Große Azeritwunde"] = {
268267,
},
["Schmerzakkord"] = {
268271,
268278,
},
["Wracking Bolt Ping"] = {
268272,
},
["Tiefenschmettern"] = {
268273,
268276,
268279,
1283139,
},
["Verdorbenes Essen werfen"] = {
268274,
},
["Kraft der Reinheit"] = {
268286,
},
["Turboboost"] = {
268288,
299153,
299241,
439432,
},
["Erkennungsmarke bergen"] = {
268295,
},
["Rüstmeister beißen"] = {
268297,
},
["Start Wave Event"] = {
268302,
},
["Husch!"] = {
268303,
407808,
445247,
1262849,
},
["Disharmonisches Solo"] = {
268306,
268307,
268308,
},
["Ewige Dunkelheit"] = {
268309,
},
["Segen der Sturmbeschwörerin"] = {
268311,
268314,
281651,
},
["Wechselnde Verkleidung"] = {
268312,
274305,
},
["Raptorenschlund"] = {
268313,
},
["Honigklecks"] = {
268316,
},
["Geist zerreißen"] = {
268317,
},
["Berührung der Ertrunkenen"] = {
268322,
312537,
},
["Hummelflug"] = {
268330,
268331,
268333,
268334,
417848,
},
["Cosmetic - WAHang01 (With Shackles + Chain) Breakable"] = {
268342,
},
["Kristallstasis"] = {
268343,
},
["Azeritunterdrückung"] = {
268345,
},
["Sprungrückzug"] = {
268346,
269036,
272418,
},
["Maßband"] = {
268349,
},
["Zorn der See"] = {
268350,
391445,
391449,
461785,
461789,
},
["NLC Game Object Test"] = {
268360,
},
["Minensprengladung"] = {
268361,
268362,
268363,
268364,
268365,
280454,
418807,
418808,
},
["Fliegen?"] = {
268372,
},
["Fliegen ist schwer"] = {
268374,
},
["Gedanken spüren"] = {
268375,
},
["Brann beschwören"] = {
268376,
268377,
285073,
},
["Dark Young Summon Cosmetics"] = {
268381,
},
["Tentacle  Summon Cosmetics"] = {
268382,
},
["Ping Dread Captain"] = {
268383,
},
["Abandon Quest: Out Like Flynn"] = {
268384,
},
["Ansteckende Überreste"] = {
268385,
268387,
},
["Extraktor aktivieren"] = {
268389,
285835,
285853,
},
["Cleanup Water Bucket"] = {
268390,
},
["Mentalangriff"] = {
268391,
296537,
},
["Sandfischen"] = {
268395,
},
["Reverse Cast Ride Vehicle, Seat 3"] = {
268396,
},
["Template Secondary Stat Proc"] = {
268399,
},
["Template Secondary Stat Buff"] = {
268400,
},
["Template Primary Stat Proc"] = {
268401,
},
["Template Primary Stat Buff"] = {
268402,
},
["Landefahrzeug fahren"] = {
268407,
272323,
},
["Schrumpfschuss der Handkanone"] = {
268409,
},
["Schrumpfschuss"] = {
268411,
},
["Sandstrahler"] = {
268422,
},
["Landefahrzeugausstieg"] = {
268425,
},
["Vehicle - Switch to Seat 7"] = {
268426,
},
["Wiebke beschwören"] = {
268430,
},
["Azeritverstärkung"] = {
268435,
270658,
270659,
},
["Sturmschlägerarmbrust"] = {
268436,
},
["Teilnahmsloses Antlitz"] = {
268437,
270117,
270654,
},
["Wohltuende Vibrationen"] = {
268439,
},
["Resonierendes Elementarherz"] = {
268441,
},
["Range Check Prevention"] = {
268442,
},
["Notfallreparaturprotokoll"] = {
268444,
1214708,
},
["Verweilender Blitz"] = {
268450,
},
["Welle 1 starten"] = {
268451,
},
["Shrapnel Ping"] = {
268457,
272604,
},
["Abenteuerlust"] = {
268462,
},
["Hunger auf Schätze"] = {
268464,
},
["Besessenheitsblitz"] = {
268465,
268470,
268486,
},
["Bräudurst"] = {
268468,
},
["Keulas Abschied"] = {
269311,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 01"] = {
268471,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 01"] = {
268472,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 02"] = {
268476,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 02"] = {
268477,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 03"] = {
268478,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 03"] = {
268479,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Loot - Boss 04"] = {
268480,
},
["8.0 Dungeon - Atal'Dazar (City of Gold Exterior) - Bonus Roll Prompt - Boss 04"] = {
268481,
},
["Eskortenziele beschwören"] = {
268482,
},
["Baumstamm werfen"] = {
268483,
},
["Maske ausrüsten"] = {
268485,
},
["Alter Knochenbeißer"] = {
268490,
},
["Bei Karawane mitfahren"] = {
268492,
},
["Instabiler Trank"] = {
268494,
284059,
},
["Sturmsaat des Ältesten"] = {
268503,
273936,
},
["Böenwindspiel"] = {
268506,
268518,
},
["Machthandel"] = {
268507,
268519,
},
["Relikt der Schöpfer"] = {
268508,
268520,
},
["Schlammplatscher"] = {
268509,
268526,
},
["Sirenenmelodie"] = {
268512,
268528,
},
["Beamter"] = {
268514,
},
["Schreckensspore"] = {
268516,
268524,
},
["Trollschreck"] = {
268521,
},
["Tangling des Primalisten"] = {
268522,
325687,
},
["An nichts fehlen"] = {
268533,
268534,
},
["Prämiert"] = {
268535,
268536,
},
["Belichtung"] = {
268546,
268547,
},
["Stolz des Greifen"] = {
268550,
},
["Lebender Ölkanister"] = {
268553,
268554,
},
["Leuchtender Honigtopf"] = {
268557,
268558,
},
["Rikals Ritualperlen"] = {
268566,
268567,
},
["Flucht verhindern"] = {
268582,
},
["Benutzbare Info"] = {
268585,
},
["Klingenkata"] = {
268586,
268587,
268589,
268590,
268591,
269503,
1303205,
},
["Sprungansturmziel"] = {
268593,
281430,
281431,
285890,
351891,
355946,
355952,
1245709,
},
["Langschreiter"] = {
268594,
270621,
270653,
},
["Bollwerk der Massen"] = {
268595,
270655,
270656,
270657,
309366,
},
["Edelsteinhaut"] = {
268596,
270576,
270579,
},
["Vampirgeschwindigkeit"] = {
268599,
269238,
269239,
270652,
434028,
434029,
},
["Autarkie"] = {
268600,
270660,
270661,
309352,
},
["Sicht des Meisters"] = {
268602,
268603,
},
["Goblinkatalysator"] = {
268607,
},
["PH Crit Buff - Nazmir"] = {
268608,
},
["Potenzmanipulator"] = {
268609,
268610,
},
["Gallenzahngift"] = {
268611,
},
["Schlummerkäferfluch"] = {
268612,
},
["Parafliegenmagie"] = {
268613,
},
["Voodooschwall"] = {
268616,
268617,
},
["Diemetradonraserei"] = {
268619,
268620,
},
["PH Verse Buff - Zuldazar"] = {
268621,
268622,
},
["Haifischbiss"] = {
268623,
268624,
},
["Rauchbombe des Bewohners des ersten Raums"] = {
268625,
},
["Bohrer beschwören"] = {
268626,
},
["Rote Königin in Raum Eins"] = {
268631,
},
["Rauchbombe des Bewohners des zweiten Raums"] = {
268634,
},
["Rauchbombe des Bewohners des dritten Raums"] = {
268636,
},
["Red Queen - Room Two"] = {
268637,
284587,
},
["Red Queen - Room Three"] = {
268638,
284592,
},
["Kampfprüfung fehlgeschlagen"] = {
268639,
},
["Kampfprüfung"] = {
268640,
},
["Ranishuschwarmschuss"] = {
268642,
269038,
},
["Kampfprüfung bestanden"] = {
268644,
},
["Wave 2 Start"] = {
268646,
},
["Ranishuschwarm"] = {
268647,
},
["Flammenlicht"] = {
268648,
},
["Kanu verbrennen"] = {
268666,
},
["Portal in die Weiten"] = {
268674,
268685,
},
["Wave 3 Start"] = {
268675,
},
["Sandangelrute"] = {
268692,
},
["Zul offenbaren"] = {
268693,
268738,
},
["Schwarzes Schaf beschwören"] = {
268694,
},
["Hyäne füttern"] = {
268695,
268802,
},
["Leckerli anbieten"] = {
268696,
354098,
417648,
},
["Cancel Summon: Black Sheep"] = {
268697,
},
["Schießpulver erschaffen"] = {
268698,
},
["Hub Tour Conversation 04"] = {
268699,
},
["Trigger Dive Bomb"] = {
268711,
},
["Bombenbeutel"] = {
268712,
268713,
271171,
},
["Mit Jamboyas Boot fahren"] = {
268716,
268881,
},
["NOT USED"] = {
268719,
272714,
276704,
276706,
306207,
319936,
319939,
323410,
325023,
327890,
327892,
327894,
339972,
340112,
340116,
423037,
438768,
460616,
},
["Jamboyas Boot"] = {
268720,
},
["Seat 1 Jamboya's Boat"] = {
268726,
268729,
},
["Summon First Mate Jamboya Guardian"] = {
268731,
},
["Send Event - Pirates Swim to Boat"] = {
268733,
},
["Hordenangriff"] = {
268750,
275098,
},
["Wiebke entfernen"] = {
268751,
},
["Tote voraus"] = {
268756,
268758,
268769,
},
["Conversation: Enter Harbormaster's Office"] = {
268759,
},
["_JKL - Spawn Spell Test"] = {
268760,
},
["Wirbelnder Strom"] = {
268768,
268779,
},
["Vom Schiff springen"] = {
268770,
},
["Fernrohr des Schreckenskapitäns"] = {
268771,
},
["Despawn Victoria & Taelia"] = {
268773,
},
["Instabile Munition"] = {
268774,
268963,
268976,
268986,
268995,
269015,
},
["Schlachtrüstung der Amani"] = {
268776,
},
["Portal: Halle der Zwiesprache"] = {
268780,
},
["Schaufeln"] = {
268782,
419874,
419881,
1261280,
},
["Kapitän vom Schiff werfen"] = {
268784,
},
["Transmutieren: Feind zu Glibber"] = {
268791,
268797,
},
["Getreidesack tragen"] = {
268799,
279563,
1232067,
},
["Scharfer Fangzahn"] = {
268803,
268816,
},
["Conversation: First Dirt Pile Removed"] = {
268806,
},
["Spiritueller Hammer"] = {
268807,
268809,
268813,
268825,
},
["Instabile Mutation"] = {
268810,
408788,
409876,
},
["Drustvar Dungeon WQ Controller"] = {
268814,
},
["Mit Azerit angereichertes Blut"] = {
268815,
},
["Azeritkanalisierung"] = {
268817,
},
["Schnelles Schlitzen"] = {
268818,
320989,
321001,
323786,
},
["Aura der Ängstlichkeit"] = {
268819,
},
["Leap 01"] = {
268820,
},
["Waycrest Manor - WQ Conversation 01 (Alliance)"] = {
268823,
},
["Waycrest Manor - WQ Conversation 02 (Alliance)"] = {
268824,
},
["Verjüngender Odem"] = {
268826,
268848,
269498,
},
["Waycrest Manor - WQ Conversation 03 (Alliance)"] = {
268827,
},
["Blut meiner Feinde"] = {
268828,
268836,
},
["Waycrest Manor - WQ Conversation 01 (Horde)"] = {
268829,
},
["Waycrest Manor - WQ Conversation 02 (Horde)"] = {
268832,
},
["Conversation: Cyrus Scene"] = {
268834,
},
["Waycrest Manor - WQ Conversation 03 (Horde)"] = {
268835,
},
["Dunkles Leiden"] = {
268837,
},
["Dynamitrucksack"] = {
268838,
},
["Gemolken"] = {
268840,
},
["Temp Phase Aura (DNT)"] = {
268841,
},
["Ziegenbock erwischt!"] = {
268845,
},
["Echoklinge"] = {
268846,
473261,
},
["Taelia entfernen"] = {
268847,
},
["Vielseitige Navigation"] = {
268852,
268854,
268855,
268856,
268878,
268879,
},
["Verderbter Blutklon"] = {
268853,
268871,
268875,
279675,
279694,
},
["Schneller Flügel"] = {
268857,
268873,
},
["Waycrest Manor - WQ Conversation 03 Outro (Horde)"] = {
268859,
},
["Waycrest Manor - WQ Conversation 03 Outro (Alliance)"] = {
268860,
},
["Visual Test Dummy"] = {
268862,
},
["Waycrest Manor - WQ Conversation 02 Outro (Horde)"] = {
268864,
},
["Energiekanone"] = {
268865,
268872,
},
["Waycrest Manor - WQ Conversation 02 Outro (Alliance)"] = {
268866,
},
["Knopfauslöser"] = {
268867,
362860,
},
["Ping Jamboya Guardian"] = {
268868,
},
["Waycrest Manor - WQ Conversation 01 Outro (Horde)"] = {
268869,
},
["Waycrest Manor - WQ Conversation 01 Outro (Alliance)"] = {
268870,
},
["Bridge FX"] = {
268874,
},
["Brücke"] = {
268876,
},
["Stimulierter Geist"] = {
268880,
},
["Jamboya's Treasure (On Boat)"] = {
268882,
},
["Flötenspiel"] = {
268883,
268885,
333270,
409872,
},
["Markerschütterndes Brüllen"] = {
268886,
275175,
275177,
276691,
},
["Schnelle Navigation"] = {
268887,
268888,
268893,
268894,
268895,
268897,
},
["Maries Paket abgeholt"] = {
268889,
},
["Meisterliche Navigation"] = {
268898,
268899,
268900,
268901,
268902,
268903,
},
["Tödliche Navigation"] = {
268904,
268905,
268906,
268907,
268908,
268909,
},
["Unbeirrbare Navigation"] = {
268910,
268911,
268912,
268913,
268914,
268915,
},
["Ersten Maat Jamboya beschwören"] = {
268920,
274170,
},
["Schatz aufheben"] = {
268929,
},
["Bebensprung"] = {
268932,
268936,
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
1303323,
1303324,
1303325,
1303326,
1303327,
1303328,
},
["First Mate Jamboya Spawn - Treasure Check"] = {
268937,
},
["Quartermaster Tulmac Spawn - Treasure Check"] = {
268939,
},
["Jukanga the Snitch Spawn - Treasure Check"] = {
268941,
},
["Gunner Bosanya Spawn - Treasure Check"] = {
268943,
},
["Quartiermeister Tulmac beschwören"] = {
268946,
274181,
},
["Rückseite verteidigen"] = {
268947,
},
["Kanonierin Bosanya beschwören"] = {
268957,
274185,
},
["Jukanga die Petze beschwören"] = {
268961,
274183,
},
["_BUG - Revert Across Schemas With Clobber"] = {
268964,
},
["Gischtvernebeltes Leinennetz"] = {
268965,
268982,
},
["Tiefseenetz mit Haken"] = {
268966,
268983,
},
["Irdene Klaue"] = {
268967,
268970,
268974,
},
["Carry Gold Nugget (Large) - Anim Kit Upper Body"] = {
268968,
},
["Regelmäßiger Effekt des Seelenerntertotems"] = {
268977,
269074,
},
["Seelenerntertotem"] = {
268980,
269060,
269084,
},
["Kanonensequenz"] = {
268981,
286326,
286387,
},
["Fleischtrank"] = {
268985,
},
["Eingang des Letztwindlagers"] = {
268992,
},
["Skelette schließen sich Vulpera an"] = {
268997,
},
["Entflammte Seele"] = {
268998,
},
["Unheilfeuerzweig"] = {
268999,
},
["Links verteidigen"] = {
269000,
},
["Rechts verteidigen"] = {
269004,
},
["Kanone kontrollieren"] = {
269008,
},
["Elektrischer Meuteprügel"] = {
269009,
},
["Elektroschockwelle"] = {
269011,
},
["Fleisch beschwören"] = {
269013,
269018,
269019,
269020,
269024,
269025,
269026,
269027,
},
["Defend Active Aura"] = {
269016,
},
["Kristallisierter Honig"] = {
269017,
},
["Erwecken der Leere"] = {
269021,
269094,
269095,
269097,
},
["Spritzer beim Erschaffen eines Raptors"] = {
269023,
},
["Wächteraura von Carsten"] = {
269028,
},
["Alle Mann von Deck!"] = {
269029,
449365,
449368,
},
["Wächteraura von Genn"] = {
269030,
},
["Schwere Munition"] = {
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
378910,
441960,
441990,
442362,
442421,
442440,
442452,
442531,
464212,
},
["Spielerklon"] = {
269041,
269042,
361669,
},
["Beansprucht"] = {
269043,
269626,
272575,
273024,
},
["Experimentelle Brühe"] = {
269045,
376193,
},
["Sandexplosion"] = {
269049,
296432,
},
["Find Cyrus Objective Complete"] = {
269054,
},
["Dazar Pre-fight Visual"] = {
269055,
},
["Zul in Schattengestalt"] = {
269058,
},
["Jamboya's Treasure (On Land)"] = {
269059,
},
["Monelitdietrich"] = {
269062,
269064,
},
["Schriftrolle des Entriegelns"] = {
269063,
269065,
280493,
},
["Goldgetränkte Mumie"] = {
269066,
},
["Bomb-samdis Mojobombe"] = {
269068,
269069,
},
["Geistermumie"] = {
269071,
269075,
},
["Viq'Goths Zorn"] = {
269073,
277527,
277528,
277529,
277534,
277535,
277537,
},
["Zul->Dazar Shadow Channel"] = {
269077,
},
["Einberufen"] = {
269083,
282559,
289954,
},
["Leerenpeitschengeschoss"] = {
269098,
},
["Rute der Gezeiten"] = {
269101,
269102,
269277,
269307,
276701,
278788,
},
["Explosive Leere"] = {
269104,
314612,
},
["Quest Bang - Zone Choice Map"] = {
269105,
274053,
1235365,
},
["Scouting Map - Choice Complete"] = {
269106,
},
["Orb of Corruption Soak Visual"] = {
269113,
269114,
269117,
},
["Cosmetic Missile Transform (Lady Waycrest)"] = {
269118,
},
["Armbrust auf Ziel feuern"] = {
269119,
325571,
346414,
350952,
361912,
458730,
},
["Miniaturisierter Plasmaschild"] = {
269120,
},
["Cosmetic Beguiled"] = {
269121,
},
["Gürtelverzauberung: Miniaturisierter Plasmaschild"] = {
269123,
269126,
},
["Spitzhacke werfen"] = {
269125,
269127,
460288,
460289,
460290,
},
["Cosmetic Beguiling Villager Channel"] = {
269128,
},
["Angesammelte Ladung"] = {
269129,
1215774,
},
["Uralter Geistbeuger"] = {
269131,
269309,
},
["Bonebeak Egg Trigger"] = {
269141,
},
["Adam's Clone Test"] = {
269147,
},
["Ruf der Gefallenen von Stromgarde"] = {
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
["Heuballen tragen"] = {
269149,
},
["Cosmetic - Lloyd with Leonard"] = {
269150,
},
["Cosmetic Witch Frog Usage"] = {
269151,
},
["Nach Vol'dun reisen"] = {
269154,
273827,
},
["Fadenseemine"] = {
269156,
},
["Zuls Animationsstatus"] = {
269157,
},
["Summon Slide Bunny"] = {
269160,
},
["Zackenhacken"] = {
269169,
293089,
},
["Cosmetic - Osprey Take-Off"] = {
269175,
},
["Ping Eggs"] = {
269178,
},
["Portal Effect: Zuldazar"] = {
269181,
271203,
292890,
},
["Titanentranslokator"] = {
269183,
295439,
318381,
318384,
},
["Schreckenshologrammprojektor"] = {
269186,
},
["Client Scene: A Nation Divided"] = {
269191,
},
["Grunzer beschwören"] = {
269197,
},
["Axtwerfer beschwören"] = {
269198,
},
["Schamanen beschwören"] = {
269199,
278964,
},
["Räuber auf Wolf beschwören"] = {
269200,
},
["Käfer erschaffen"] = {
269202,
},
["Feuerwerfer"] = {
269206,
269486,
},
["Cosmetic Cut Up"] = {
269213,
},
["Abandon - 51170"] = {
269215,
},
["Cosmetic Cooking Fire"] = {
269216,
},
["Rakataka füttern"] = {
269219,
269223,
},
["Gallywix beschwören"] = {
269224,
},
["Glimmendes Sternmoos"] = {
269229,
271196,
},
["Jagdsprung"] = {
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
["Blitz erfüllen"] = {
269234,
269237,
},
["Rowing (Right)"] = {
269236,
269240,
},
["Ergebt Euch der Leere"] = {
269242,
},
["Rechtschaffene Bastion"] = {
269245,
},
["Rowing (Left)"] = {
269246,
},
["Andre Zaren"] = {
269263,
},
["Andre Zaren abbrechen"] = {
269264,
},
["Vantusrune: Taloc"] = {
269268,
269276,
},
["Vantusrune: MUTTER"] = {
269269,
269405,
},
["Vantusrune: Zek'voz"] = {
269270,
269407,
},
["Vantusrune: Fauliger Verschlinger"] = {
269271,
269408,
},
["Vantusrune: Vectis"] = {
269272,
269409,
},
["Vantusrune: Zul"] = {
269273,
269411,
},
["Vantusrune: Mythrax"] = {
269274,
269412,
},
["Vantusrune: G'huun"] = {
269275,
269413,
},
["Panik!"] = {
269278,
411635,
},
["Jünger von Vol'zith"] = {
269289,
},
["In Bärenfalle gefangen"] = {
269290,
},
["Blutfratzen"] = {
269291,
269292,
},
["Cosmetic - Trap Armed"] = {
269294,
},
["Shared Event"] = {
269296,
},
["Säbelrassler"] = {
269297,
438036,
},
["Öl versprühen"] = {
269304,
269306,
331140,
331143,
331158,
331159,
},
["Verunreinigung"] = {
269308,
270627,
},
["Pferd"] = {
269316,
},
["Reitwolf beschwören"] = {
269317,
},
["Ölbedeckt"] = {
269319,
292860,
346523,
},
["Flug zum Altar der Fäulnis"] = {
269323,
},
["Quest Credit AOE Backup"] = {
269326,
269327,
},
["Treant beschwören"] = {
269333,
},
["Doug Test - Client Scene Test"] = {
269337,
},
["Cancel - Keula's Helper"] = {
269339,
},
["Die Gelegenheit beim Schopfe packen"] = {
269343,
},
["Trike beschwören"] = {
269348,
},
["Alle beschwören"] = {
269350,
},
["Kohlenpfanne"] = {
269353,
},
["Wächteraura des Trikes"] = {
269354,
},
["Wächteraura von Etrigg"] = {
269356,
},
["Wächteraura von Gallywix"] = {
269358,
},
["Tod durch Säureatem"] = {
269359,
},
["Floor FX"] = {
269362,
269363,
},
["Cosmetic Rotten Feast"] = {
269364,
},
["Festmahl verschlingen"] = {
269367,
},
["Tödliches Brüllen"] = {
269369,
334708,
},
["Mit Messern jonglieren"] = {
269370,
},
["Festmahlpings für Raal"] = {
269371,
},
["Witch Boss Dead Phase Exclusion Aura Cancel"] = {
269374,
},
["Witch Boss Dead Phase Exclusion Aura"] = {
269375,
},
["Stachelmustersteuerung"] = {
269377,
},
["Lange Nacht"] = {
269379,
269380,
270611,
389781,
},
["Bridge Creation FX"] = {
269388,
},
["Flammenbedeckt"] = {
269397,
390914,
},
["Trägt Festmahl"] = {
269398,
},
["Gähnendes Tor"] = {
269399,
269419,
},
["Festmahl platzieren"] = {
269400,
},
["Manning a Cannon"] = {
269403,
},
["Feast Ping Revelers"] = {
269404,
},
["Cleanup Event"] = {
269410,
},
["Dampfzischer"] = {
269417,
},
["Verderbtes läutern"] = {
269418,
},
["Plattenstulpen des ehrenhaften Kämpfers"] = {
269421,
269422,
269423,
},
["Plattenstiefel des ehrenhaften Kämpfers"] = {
269424,
269425,
269426,
},
["Vakuumwirbel"] = {
269427,
},
["Fire Puddle - UNUSED"] = {
269428,
},
["Gryphon Ride Periodic Energize Trigger"] = {
269436,
},
["Gryphon Grip Periodic Controller Aura"] = {
269437,
},
["Gryphon Ride Grip Aura"] = {
269438,
},
["Auge von Sethraliss"] = {
269443,
1225647,
1225650,
1225651,
},
["Plattenbeinschützer des ehrenhaften Kämpfers"] = {
269444,
269446,
269447,
},
["Bocken"] = {
269445,
},
["Plattentaillenschutz des ehrenhaften Kämpfers"] = {
269448,
269449,
269450,
},
["Plattenarmschützer des ehrenhaften Kämpfers"] = {
269451,
269452,
269453,
},
["Energiematrix einsammeln"] = {
269455,
},
["Schild des ehrenhaften Kämpfers"] = {
269458,
269459,
269460,
},
["Entersäbel des ehrenhaften Kämpfers"] = {
269464,
269465,
269466,
},
["Deckstampfer des ehrenhaften Kämpfers"] = {
269470,
269471,
269472,
},
["Zorn des ehrenhaften Kämpfers"] = {
269476,
269477,
269478,
},
["Stangenwaffe des ehrenhaften Kämpfers"] = {
269479,
269480,
269481,
},
["Flatterlingkescher"] = {
269482,
277376,
277396,
277402,
277433,
278562,
},
["Herd"] = {
269483,
},
["Verwandlung: Pflanze"] = {
269485,
271013,
},
["Sporen geben"] = {
269491,
335876,
},
["Zügel anziehen"] = {
269492,
368621,
},
["Kanone zerstört"] = {
269494,
},
["Jangalars Projektion von Maka'fon beschwören"] = {
269497,
},
["Dschungelnetzopfer befreit"] = {
269499,
},
["Conversation and Summons"] = {
269500,
},
["Explosive Ratte"] = {
269501,
},
["Ledertreter des ehrenhaften Kämpfers"] = {
269516,
269517,
269518,
},
["Lederstulpen des ehrenhaften Kämpfers"] = {
269519,
269520,
269521,
},
["Ledergamaschen des ehrenhaften Kämpfers"] = {
269522,
269523,
269524,
},
["Ledertaillenschutz des ehrenhaften Kämpfers"] = {
269525,
269526,
269527,
},
["Lederarmschützer des ehrenhaften Kämpfers"] = {
269528,
269529,
269530,
},
["Kettentreter des ehrenhaften Kämpfers"] = {
269531,
269532,
269533,
},
["Kettenstulpen des ehrenhaften Kämpfers"] = {
269534,
269535,
269536,
},
["Kettengamaschen des ehrenhaften Kämpfers"] = {
269537,
269538,
269539,
},
["Kettentaillenschutz des ehrenhaften Kämpfers"] = {
269540,
269541,
269542,
},
["Kettenarmschützer des ehrenhaften Kämpfers"] = {
269543,
269544,
269545,
},
["Bogen des ehrenhaften Kämpfers"] = {
269552,
269553,
269554,
},
["Mutter aller Qualen"] = {
269555,
},
["Schießerei"] = {
269557,
},
["Federleichter Zauberfaden"] = {
269558,
279184,
},
["Diskreter Zauberfaden"] = {
269559,
279183,
},
["Landminenexplosion"] = {
269560,
278944,
},
["Bindungen des Schicksals"] = {
269561,
270649,
270650,
},
["Zu Gorak Tul teleportieren"] = {
269562,
},
["Dazars Gesundheitsprozentsatz"] = {
269563,
},
["Kriegstrike"] = {
269564,
269868,
},
["Holzexplosion (kleiner)"] = {
269565,
},
["Weg der Heilung"] = {
269567,
},
["Anmut des Hetzers"] = {
269570,
},
["Aus Kul Tiranischem Becher trinken"] = {
269572,
281876,
},
["Zum Orgelraum teleportieren"] = {
269573,
},
["Abandon Q:51229"] = {
269574,
},
["Dunkeleisenelementarist beschwören"] = {
269575,
},
["Katze wiegen"] = {
269579,
},
["Anker lichten!"] = {
269580,
},
["Kill Credit: Report to Anduin"] = {
269581,
},
["Placeholder: Vision of Sailor's Memory"] = {
269582,
},
["Goblin beschwören"] = {
269584,
},
["Larven zerstampfen"] = {
269586,
269589,
274726,
274727,
},
["Ersatzteile"] = {
269588,
269948,
334524,
334550,
334611,
340751,
},
["Meteoritenleuchten"] = {
269590,
269594,
270647,
},
["Satinumhang des ehrenhaften Kämpfers"] = {
269596,
269597,
269598,
},
["Satinstiefel des ehrenhaften Kämpfers"] = {
269599,
269600,
269601,
},
["Satinfäustlinge des ehrenhaften Kämpfers"] = {
269602,
269603,
269604,
},
["Satinhose des ehrenhaften Kämpfers"] = {
269605,
269606,
269607,
},
["Satingürtel des ehrenhaften Kämpfers"] = {
269608,
269609,
269610,
},
["Satinarmschienen des ehrenhaften Kämpfers"] = {
269611,
269612,
269613,
},
["Die Erlösenden Winde verlassen"] = {
269614,
},
["Zul Summon Visual"] = {
269619,
269623,
},
["Zwiebel ernten"] = {
269620,
},
["Kräftigendes Gebräu"] = {
269621,
269622,
270639,
},
["Azeritexplosion"] = {
269630,
269631,
271748,
271751,
271753,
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
283718,
298207,
},
["Elende Verwandlung"] = {
269643,
269645,
},
["Anker lichten"] = {
269646,
},
["Morgenlicht und Nezz in den Wald schicken"] = {
269653,
},
["Frische Kekse"] = {
269654,
270676,
},
["Erregerbombe"] = {
269676,
},
["Azerite - Poor Loot"] = {
269685,
},
["Player Force Cast - Azerite Poor Loot"] = {
269687,
270333,
},
["Krötenregen"] = {
269688,
269689,
1257155,
1257156,
1257158,
1257160,
},
["Tödliche Verbindung"] = {
269692,
},
["Azerite - Rare Loot"] = {
269694,
},
["Azerite - Poor Loot, Current Target"] = {
269695,
},
["Azerite - Uncommon Loot"] = {
269697,
},
["Ölalarm"] = {
269699,
},
["Ping Golems"] = {
269705,
281046,
281047,
},
["Azerite - Common Loot, Current Target"] = {
269707,
},
["\"Magischer\" Staub"] = {
269708,
},
["Azerite - Uncommon Loot, Current Target"] = {
269709,
},
["Azerite - Rare Loot, Current Target"] = {
269710,
},
["Kellerzuflucht"] = {
269714,
},
["Zauberszepter des ehrenhaften Kämpfers"] = {
269715,
269716,
269719,
},
["PH Crit Buff - Zuldazar 2"] = {
269717,
269718,
},
["Diskombobulator des ehrenhaften Kämpfers"] = {
269724,
269725,
269726,
},
["Sturmstahlvernichter des ehrenhaften Kämpfers"] = {
269727,
269728,
269729,
},
["Teleport nach teleportieren"] = {
269730,
},
["Intuitionsstab des ehrenhaften Kämpfers"] = {
269734,
269735,
269736,
},
["Alpharaubtier"] = {
269737,
},
["Event - Spawn Villagers"] = {
269738,
},
["Geätztes Gefäß des ehrenhaften Kämpfers"] = {
269740,
269741,
269742,
},
["Säubern"] = {
269743,
303509,
355046,
404056,
406949,
406951,
419747,
420363,
445071,
446761,
467219,
1271602,
},
["Bienen beschwören!"] = {
269749,
},
["Aromatic Pollen - Dummy Kill Credit"] = {
269750,
},
["Öliges Aufsammeln"] = {
269758,
},
["Kalter Wirbel"] = {
269763,
269764,
269768,
},
["Samuel Willem beschwören"] = {
269765,
272447,
},
["Bewaffnete Eskorte"] = {
269772,
},
["Vom Schiff teleportieren"] = {
269775,
281460,
},
["Verseuchende Injektion"] = {
269780,
},
["Kaja'mitschub"] = {
269783,
285475,
285476,
},
["Blutwelle"] = {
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
["Seelenerschütternder Blick"] = {
269797,
269798,
278665,
278795,
},
["Pestmausern"] = {
269800,
},
["Öliger Sandschnabelpfeifer"] = {
269801,
},
["Keine Lauffeuerabklingzeit"] = {
269802,
},
["No Wildfire Cooldown Proc Trigger"] = {
269804,
},
["Explosive Verderbnis"] = {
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
["Aufbruch nach Lordaeron - Warteschlange"] = {
269807,
},
["Portal: Belagerung von Lordaeron"] = {
269811,
},
["Wicker Army Client Scene Aura"] = {
269812,
},
["Cancel Grip Checker"] = {
269814,
},
["Schildkrötenblase"] = {
269815,
270826,
},
["Donnerndes Zerschmettern"] = {
269816,
},
["Azerite Empowerment - Finish"] = {
269818,
},
["Regelmäßiges Erbrechen"] = {
269819,
},
["Player Force Cast - Azerite Poor Loot, Demon Creator"] = {
269820,
},
["Azerite - Poor Loot from Empowerment"] = {
269821,
},
["Wuchttrank"] = {
269825,
},
["Conversation: Nisha's Bargain"] = {
269826,
},
["Teleport: Thalyssra"] = {
269829,
276290,
},
["Toxischer Schlick"] = {
269831,
458835,
},
["Schattenskelett"] = {
269832,
},
["Haltleiste abbrechen"] = {
269835,
},
["Schneller Stich"] = {
269837,
381683,
381692,
},
["Keksequest begonnen"] = {
269839,
},
["Kekse halten"] = {
269841,
},
["Gehärtetes Eisen"] = {
269851,
},
["Segen der Tiefe"] = {
269854,
},
["Scrap Helper (DO NOT DISPLAY)"] = {
269857,
},
["Verschrottungsabgleich"] = {
269858,
},
["Zu Jaina teleportieren"] = {
269865,
288627,
},
["Weidenhund beschwören"] = {
269867,
},
["Cosmetic - Vulpera Mining"] = {
269870,
},
["Modify Keystone: Time Trial 3"] = {
269873,
},
["Modify Keystone: Time Trial 2"] = {
269874,
},
["Modify Keystone: Time Trial 1"] = {
269875,
},
["Schlüsselsteinkarte festlegen: Neltharions Hort"] = {
269876,
},
["Azerite Empowerment - Finish, Cosmetic Only"] = {
269877,
},
["Eisige Sporen"] = {
269878,
269881,
269892,
},
["Überwältigender Stoß"] = {
269882,
274511,
},
["Ungezügelte Macht von Zem'lan"] = {
269883,
269884,
},
["Rückstände der Boshaftigkeit"] = {
269885,
269886,
},
["Kochzeit"] = {
269887,
269888,
},
["Schwungschlag"] = {
269890,
},
["Sporenpflücker"] = {
269895,
},
["Embryonische Stärke"] = {
269896,
},
["Eins mit dem Meer"] = {
269904,
271584,
},
["Zul Trash Event State"] = {
269905,
},
["Fungusblüte"] = {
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
["Vergammelnder Pilz"] = {
269909,
269913,
269915,
},
["Gefrierglubscher"] = {
269910,
269912,
},
["Warme Milch trinken"] = {
269920,
270466,
},
["Vertikalverschiebung"] = {
269925,
276722,
},
["Heftiger Wind"] = {
269926,
452221,
},
["Wachsame Verteidigung"] = {
269928,
1257546,
},
["Mutterchaos"] = {
269929,
280982,
},
["Terrorflammenelementar beschwören"] = {
269930,
},
["Windstoßschlitzer"] = {
269931,
269932,
1296541,
},
["Brennadam Square Phasing"] = {
269933,
},
["Terrorflamme"] = {
269939,
269940,
},
["Fisch am Stiel"] = {
269944,
},
["Ping Hartman"] = {
269946,
},
["Send General Trigger 90"] = {
269953,
270109,
},
["Hut A Credit"] = {
269959,
},
["Hut B Credit"] = {
269961,
},
["Hut C Credit"] = {
269962,
},
["Hut D Credit"] = {
269963,
},
["Hut E Credit"] = {
269964,
},
["Grube der Verzweiflung"] = {
269965,
273434,
276031,
},
["Teleskop zusammenbauen"] = {
269971,
},
["Hexsalve"] = {
269972,
},
["Ersatzteile greifen"] = {
269974,
},
["Destroy Boat Ping"] = {
269982,
},
["Ersatzteile loslassen"] = {
269983,
},
["Kyanitlasergroßmacher"] = {
269985,
269987,
269989,
269991,
269992,
},
["Kanone greifen"] = {
269993,
},
["Kanone loslassen"] = {
269995,
269997,
},
["Unterdrückungsknall"] = {
270002,
270003,
},
["Kisha fixieren"] = {
270004,
},
["Meeresstängelstrunk"] = {
270011,
},
["Verteidigungsbeschuss"] = {
270012,
282755,
288753,
},
["Kanoneneinschlag"] = {
270013,
436216,
},
["Teleport nach Zuldazar"] = {
270014,
275049,
279510,
285575,
1321389,
},
["Inhibitoren freisetzen"] = {
270016,
},
["Vollstreckender Stoß"] = {
270017,
},
["Rolle der Verbrennung"] = {
270019,
},
["Mehlbombe"] = {
270020,
},
["Psionischer Impuls"] = {
270024,
426905,
},
["Witch FX"] = {
270027,
270401,
},
["Funkenspur"] = {
270039,
1222936,
},
["Trampelnder Sprung"] = {
270040,
270043,
275374,
275375,
},
["Summon Spark Bunny"] = {
270041,
},
["Quest abbrechen: Lady Katherines Urteil"] = {
270046,
},
["Kanonenzählung"] = {
270048,
},
["AI Cast - Give Shield"] = {
270055,
},
["Kampfgezeichnete Verstärkung"] = {
270058,
317065,
},
["Hat Schild"] = {
270060,
},
["Verborgene Klingen"] = {
270061,
270070,
280718,
},
["Kill Credit: Helmet Found"] = {
270072,
},
["Kill Credit: Banner Found"] = {
270074,
},
["Kill Credit: Shield Found"] = {
270076,
},
["Aufwachen in Tol Dagor"] = {
270081,
281057,
281332,
},
["Gezackte Äxte"] = {
270084,
},
["Rechtsklick"] = {
270101,
},
["Verrottende Spore erschaffen"] = {
270104,
},
["Fixierung der verrottenden Spore"] = {
270107,
},
["Verrottende Spore"] = {
270108,
},
["Cosmetic - SitMed and Drink Breakable (Zandalari Bottle)"] = {
270114,
},
["Abklingzeit der Totenglocke"] = {
270115,
},
["Verrottender Tod"] = {
270116,
},
["Überdurchschnittlich klug"] = {
270118,
},
["Durchforsten"] = {
270119,
473996,
473997,
},
["Rollende Köpfe"] = {
270124,
},
["Bleigeschoss"] = {
270125,
},
["Schwere Rückhand"] = {
270132,
271448,
277295,
},
["Überwältigende Ladung"] = {
270137,
},
["Scharfes Auge"] = {
270143,
366489,
},
["General PVP Damaged Aura"] = {
270144,
},
["Ping Raven"] = {
270147,
},
["Schreckenswuchs"] = {
270148,
},
["Door FX"] = {
270154,
},
["Verdorrendes Herz"] = {
270157,
272468,
},
["Seelensäule"] = {
270158,
270159,
},
["Ratten auspacken"] = {
270163,
},
["The Siren's Call: Teleport 1"] = {
270164,
},
["Gefräßigen Barsch beschwören"] = {
270172,
},
["Umbralwucht"] = {
270173,
316578,
340519,
340524,
340526,
340527,
340750,
},
["Die Sirenenlied: Szene abspielen"] = {
270175,
280060,
},
["Magni heranteleportieren"] = {
270180,
},
["Feuerzünder"] = {
270188,
},
["Einhundert Schläge"] = {
270190,
270191,
},
["Portal Effect: Silithus"] = {
270192,
278490,
},
["Portal: Silithus"] = {
270193,
305296,
},
["Winderuption"] = {
270194,
},
["Blasentotem"] = {
270195,
270366,
273256,
273358,
297723,
297742,
297902,
},
["Elementarbindungen"] = {
270196,
297713,
},
["Schuss aus nächster Nähe"] = {
270197,
289575,
298017,
},
["Mikrojetpack GG-118"] = {
270198,
296420,
296426,
},
["Miniaturisierer"] = {
270209,
428792,
},
["Rattenphobie"] = {
270211,
},
["No NPC Damage Below 75%"] = {
270214,
},
["No NPC Damage Below 50%"] = {
270216,
},
["No NPC Damage Below 25%"] = {
270217,
1299008,
},
["Blut auflösen"] = {
270218,
281563,
},
["Doppelhieb"] = {
270219,
270220,
1294571,
1294572,
1302194,
},
["No NPC Damage Below 5%"] = {
270221,
281961,
},
["Blutverheerer"] = {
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
["Nisha anpingen"] = {
270228,
},
["Mit Wagen fahren"] = {
270229,
319356,
375603,
1235621,
},
["Magni Communication"] = {
270230,
},
["Übler Zauberschutz"] = {
270235,
270236,
298020,
},
["Samuel Willem wegbeschwören"] = {
270240,
},
["Taelia wegbeschwören"] = {
270242,
},
["Bruder Pike wegbeschwören"] = {
270243,
},
["Schattenverwunden"] = {
270244,
},
["Bohrer reiten"] = {
270268,
},
["Kosmetischer stationärer Umkleider"] = {
270274,
},
["Conversation: Friends in Strange Places"] = {
270275,
},
["Läuterungsstrahl"] = {
270284,
270289,
270293,
},
["Verseuchte Erde"] = {
270286,
270287,
},
["Hexenbodeneffekte"] = {
270291,
},
["Erstochen und geisterhaft"] = {
270294,
},
["Interdimensional Companion Repository Cosmetic"] = {
270307,
},
["Bärenhologramm beschwören"] = {
270309,
},
["Stehschleife"] = {
270311,
},
["Azeritgeschoss"] = {
270313,
},
["Azeritvorwirkung"] = {
270314,
},
["Federkielregen"] = {
270316,
270435,
},
["Seemine beschwören"] = {
270317,
270319,
},
["Verbreiten"] = {
270322,
},
["Pheromonbombe"] = {
270323,
270327,
270329,
270332,
271015,
},
["Schlangenfresser"] = {
270324,
1287653,
1287677,
1287680,
1287681,
},
["Lingering Azerite Credit"] = {
270328,
},
["Katzenhologramm beschwören"] = {
270344,
},
["Wolfshologramm beschwören"] = {
270345,
},
["Raptorhologramm beschwören"] = {
270346,
},
["Hühnermechhologramm beschwören"] = {
270347,
},
["Totenglocke zerstören"] = {
270350,
},
["Schock durch Akundas Biss"] = {
270357,
},
["Distanzierender Stoß"] = {
270358,
270359,
},
["Bohrer schwingen"] = {
270364,
},
["Versengende Kraft"] = {
270367,
},
["Feueriger Faustschlag"] = {
270371,
},
["Ananaspizza"] = {
270372,
},
["Goblinfleischwolf"] = {
270375,
270376,
},
["Zerschlagender Stoß"] = {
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
},
["Wirbelnde Spitzhacke"] = {
270379,
271441,
},
["Zul Pre Boss 2 Convo"] = {
270382,
},
["Ai'twen beschwören"] = {
270384,
270389,
},
["Lichtkristall"] = {
270387,
270390,
297224,
297227,
297259,
},
["Summon Ai'twen, Reset"] = {
270391,
},
["Play RTC: SSC"] = {
270393,
},
["Dornbeere"] = {
270394,
270395,
},
["Prisoner Wagon Visual"] = {
270396,
},
["Geisterwasser"] = {
270397,
270398,
297862,
297873,
297903,
},
["Entfesselte Wurzeln"] = {
270399,
297595,
},
["Bernphiole"] = {
270402,
270403,
},
["Messerscharfe Blätter"] = {
270404,
},
["Dunkler Spiegel"] = {
270413,
},
["Arkanspiegel"] = {
270417,
},
["Feuergranate"] = {
270418,
270423,
},
["Tempelverteidigung begonnen"] = {
270420,
},
["An Land"] = {
270426,
},
["Todesphase"] = {
270429,
297169,
},
["Drescher beschwören"] = {
270432,
270433,
},
["Explosive Mixtur"] = {
270439,
271844,
},
["Winter's Kiss - Quest Kill Credit"] = {
270441,
},
["Nahrhafte Mixtur"] = {
270442,
277288,
},
["Verderbender Biss"] = {
270443,
270454,
},
["Kill Credit: Speak to James"] = {
270446,
},
["Wachsende Verderbnis"] = {
270447,
},
["Stoß der Inquisitorin"] = {
270448,
},
["Plasmaentladung"] = {
270449,
271222,
271224,
271225,
278887,
278888,
278889,
},
["Schreckensspalten"] = {
270451,
278935,
},
["Omnihexenkanalisierung"] = {
270452,
},
["Steineruption"] = {
270460,
273772,
273773,
273774,
369368,
377394,
387045,
},
["Seismische Kraft"] = {
270461,
375011,
375015,
378053,
378058,
},
["Reifbedeckte Reißzähne"] = {
270465,
},
["Frostiges Heulen"] = {
270467,
275040,
},
["Entkäftende Berührung"] = {
270469,
},
["Zauber der Zul'jinstatue"] = {
270470,
},
["Fußsoldat beschwören"] = {
270472,
},
["Gezackte Pfeilspitzen"] = {
270473,
418009,
},
["Geistergeschoss"] = {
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
["Mächtiger Stoß"] = {
270478,
},
["Verheerender Vorstoß"] = {
270482,
270485,
},
["Gezackter Stahl"] = {
270486,
},
["Trennende Klinge"] = {
270487,
},
["Toter Fisch"] = {
270491,
386758,
386769,
},
["Winterkuss - Wechseln"] = {
270512,
},
["Azeritstrom"] = {
270513,
302799,
302800,
},
["Seismischer Aufruhr"] = {
270514,
334338,
334498,
334500,
337595,
342569,
460364,
},
["Azeritbeschuss"] = {
270515,
271707,
271933,
271934,
456896,
456897,
456977,
457044,
},
["Fallschirmjäger erschaffen"] = {
270518,
},
["Move Ashton to proper phase"] = {
270519,
},
["Akundas Biss - Wechseln"] = {
270521,
},
["Akunda's Bite - Quest Kill Credit"] = {
270522,
},
["51402 Outro"] = {
270523,
},
["Schlag auf den Kopf"] = {
270524,
},
["Gerdts Ruhestein"] = {
270525,
},
["Portal Effect: Kul'tiras"] = {
270530,
},
["Magnis Intro"] = {
270534,
270541,
274757,
},
["Klinge in Azeroth rammen"] = {
270537,
},
["Knacken"] = {
270539,
370545,
375310,
1260304,
},
["Buchnado"] = {
270540,
277520,
},
["Verfluchter Biss"] = {
270546,
},
["Boshafter Kriegsgrollhuf"] = {
270560,
},
["Widder der Dunkelschmiede beschwören"] = {
270562,
},
["Tentakel auftauchen lassen"] = {
270563,
308349,
316347,
316348,
},
["Widder der Dämmerschmiede beschwören"] = {
270564,
},
["Sich lüftender Schleier"] = {
270566,
270567,
},
["Botbrecherbomben verbinden"] = {
270570,
},
["Zonenauswahl für Stützpunkt in Zandalar"] = {
270571,
},
["Seeminenwurf"] = {
270572,
},
["Maintain Summon Talanji's Ride (DNT)"] = {
270573,
},
["Wolftorrad"] = {
270575,
},
["Winterkussgefrierung"] = {
270577,
},
["Unterwasserblasen"] = {
270578,
},
["Greif für Ritt pingen"] = {
270580,
},
["Breiter Biss"] = {
270582,
},
["Champion von Azeroth"] = {
270583,
270584,
270586,
270643,
280710,
280712,
280713,
},
["Setzling von Akundas Biss einpflanzen"] = {
270585,
},
["Verbleibende Verteidigungszeit"] = {
270587,
},
["Leeres Heulen"] = {
270589,
},
["Rumpfbruch"] = {
270590,
},
["Verseuchte Entladung"] = {
270593,
},
["Stachelige Blätter"] = {
270594,
},
["Verdunkelte Reißzähne"] = {
270597,
305469,
},
["Toxischer Schlund"] = {
270598,
270600,
},
["Giving Back to Nature: Summon Starving Hornet"] = {
270602,
},
["Verwüster beschwören"] = {
270605,
277454,
279586,
300735,
},
["Szene abspielen: Jainas Prozession"] = {
270608,
},
["Des Todes Ernte"] = {
270609,
},
["Toki Talk Intro"] = {
270612,
},
["Die Sturmwacht"] = {
270616,
},
["Psionischer Schock"] = {
270620,
},
["Erdrückende Umarmung"] = {
270623,
270624,
270626,
280485,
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
["Zauberbenutzeroberfläche für Ai'twen beschwören"] = {
270629,
},
["Global - 2h Ready"] = {
270630,
},
["Eingebettete Kristalle"] = {
270631,
},
["Eingebetteter Kristall"] = {
270632,
270633,
},
["Ai'twens volle Ausrüstung beschwören"] = {
270636,
},
["Besudeltes Gezeitenwasser"] = {
270644,
270645,
270646,
},
["Ai'twens halbe Ausrüstung beschwören"] = {
270664,
},
["Arkandresche"] = {
270669,
270670,
270671,
},
["Hexenritual"] = {
270672,
},
["Read Scroll + Talk"] = {
270680,
},
["Boot nach: Atal'Gral"] = {
270681,
278197,
},
["Boot nach: Hafen"] = {
270683,
},
["Azeritsplitter"] = {
270684,
302816,
302819,
},
["Typhus"] = {
270686,
},
["Entrance Teleport"] = {
270687,
},
["Elevator Teleport"] = {
270688,
},
["Mythrax Teleport"] = {
270689,
},
["G'huun Teleport"] = {
270690,
},
["Freundlichen Trollgeist erschaffen"] = {
270691,
},
["Zul Despawn Cosmetic Trash"] = {
270692,
},
["Giftige Stechklinge"] = {
270698,
271329,
},
["Schrecken beschwören"] = {
270700,
328368,
},
["Geisterwirbel"] = {
270704,
270718,
},
["Gefrorene Welle"] = {
270705,
288504,
},
["Seelengebundene Armee"] = {
270707,
270708,
270709,
},
["Curse-bound Soul Cosmetic"] = {
270710,
},
["Gefräßige Bussarde"] = {
270711,
},
["Bussard beschwören"] = {
270713,
270714,
},
["Will of the Corruptor Beam"] = {
270717,
},
["Auf Boot"] = {
270719,
},
["Nach Xibala teleportieren"] = {
270721,
},
["Ping Buzzards"] = {
270724,
},
["Lagerwaren"] = {
270727,
},
["Negationskugel"] = {
270756,
},
["Seelenedelstein des Netzwebers"] = {
270809,
270810,
270812,
270827,
270867,
},
["Hydroeruption"] = {
270814,
},
["Wellenmacht"] = {
270815,
},
["Winterböenschlag"] = {
270816,
},
["Piratentracht"] = {
270820,
},
["Schwertwasserkorsar"] = {
270824,
},
["Vom Tod angezogen"] = {
270829,
},
["Giftdorn"] = {
270831,
},
["Schildkrötenblasenexplosion"] = {
270832,
},
["Fanatischer Stoß"] = {
270833,
},
["Scharfe Fangzähne"] = {
270836,
},
["Bilgeratte"] = {
270837,
},
["Dissolve FX"] = {
270841,
},
["Lorenunfall"] = {
270842,
459589,
},
["Pearl FX"] = {
270843,
},
["Eisenfluträuber"] = {
270844,
},
["Giftbehafteter Speer"] = {
270865,
},
["Juwelenbesetzter Kneifer"] = {
270866,
},
["Bleibendes Gift"] = {
270868,
270869,
440193,
463428,
},
["Juwelenbesetzt"] = {
270870,
},
["Brüchige Kruste"] = {
270871,
270877,
270879,
},
["Caster Cosmetic"] = {
270873,
},
["Burg Stromgarde bombardieren"] = {
270874,
},
["Schwarzzahnvandale"] = {
270881,
},
["Akundas Biss (aufgeladen)"] = {
270885,
},
["Blitz kanalisieren"] = {
270890,
},
["Textabklingzeit der Totenglocke"] = {
270900,
},
["Unheilige Besserung"] = {
270901,
},
["Hadals Nautilus"] = {
270908,
270910,
270921,
},
["Seelen binden"] = {
270920,
284276,
284280,
297020,
297021,
1231130,
},
["Salzmuschel"] = {
270933,
},
["Seetangdarbringung"] = {
270934,
},
["Mächtiger Badabumm"] = {
270935,
},
["In der Nähe der Höhle"] = {
270936,
},
["R.A.D.A.R."] = {
270938,
270939,
270949,
},
["Tür verbergen"] = {
270953,
},
["Nisha"] = {
270955,
},
["Phasing: Broken Tusk"] = {
270966,
},
["In Flammen geboren"] = {
270969,
},
["Rankenstoß"] = {
270970,
1290485,
},
["Manisches Gegacker"] = {
270975,
},
["Vergammelte Absonderung"] = {
270977,
270978,
},
["Drachenfalkenflammen"] = {
270980,
270981,
},
["Kodokriegsbestie"] = {
270983,
270984,
},
["Boomerang Test"] = {
270985,
},
["Echo des Rufs"] = {
270991,
},
["Als Pirat verkleiden"] = {
270994,
},
["Ölleck"] = {
270996,
},
["Seeminenkette der Venture Co."] = {
271000,
},
["Vergiftete Axt"] = {
271001,
},
["Botsplitterbombe"] = {
271002,
271011,
},
["Raketenlandungsszene"] = {
271003,
},
["Raketenlandungsszene - Teleport"] = {
271004,
},
["Verjüngender Strom"] = {
271006,
271010,
},
["Schattenwirbel"] = {
271007,
271008,
299472,
323927,
323928,
324072,
324108,
348749,
},
["Pestrufers Sterbefix"] = {
271012,
271018,
279403,
},
["Lauffeuerinfusion"] = {
271014,
271615,
460198,
},
["Wespen beschwören"] = {
271019,
},
["Kill Credit: Loot Potion"] = {
271021,
},
["Plätze wechseln"] = {
271022,
285924,
286475,
287043,
287348,
287834,
322434,
322448,
322456,
322739,
322747,
322748,
333256,
348940,
348944,
348949,
1238809,
1238813,
1238828,
1238829,
1238830,
1238831,
1238832,
1238833,
1238835,
1238837,
},
["Geist des Luchses"] = {
271024,
},
["Heiltotem"] = {
271026,
},
["Luchsfuror"] = {
271036,
271043,
},
["Teleport to Gorak Tul Area Trigger"] = {
271039,
},
["Teleport to Basement Area Trigger"] = {
271040,
},
["Seemine aktiviert"] = {
271041,
},
["Im Stehen essen"] = {
271042,
},
["Passagier"] = {
271044,
},
["Geheimer Tunnel"] = {
271051,
271056,
},
["Fangzähne der verknüpften Essenz"] = {
271054,
271058,
},
["Credit - Cairn Kill"] = {
271062,
},
["Carry Scroll Case"] = {
271063,
},
["Cosmetic Crossbow Shot"] = {
271068,
},
["In der Nähe des Wagens"] = {
271069,
},
["Muschel des dunklen Flüsterns"] = {
271071,
271072,
},
["Gesalzene Wunde"] = {
271077,
},
["Cosmetic Focusing Iris Look"] = {
271079,
},
["Cosmetic Organ Missile Transform"] = {
271080,
},
["Sturmsangs Erlass"] = {
271083,
},
["Cosmetic - Human Male Kul Tiran Spyglass"] = {
271087,
},
["Reinigender Brunnen"] = {
271094,
},
["Zusätzliche Gegner auf Schwierigkeitsgrad 'Mythisch' beschwören"] = {
271099,
},
["Rezans glänzendes Auge"] = {
271102,
271103,
},
["Das Auge des Schlächters"] = {
271104,
271105,
},
["Goldglanz"] = {
271107,
},
["Anstechen"] = {
271108,
271114,
271186,
272378,
1215411,
},
["Zünder der Brandmagierin"] = {
271115,
271117,
},
["Felsbrocken abwerfen"] = {
271138,
},
["Flucht der Drust"] = {
271144,
},
["Raubein eskortieren"] = {
271157,
},
["Zertrümmernder Impuls"] = {
271163,
286388,
},
["Verderbnis versprühen"] = {
271172,
},
["Schildkrötenschliddern"] = {
271177,
271179,
},
["Piratenkapitän (grün)"] = {
271188,
},
["Piratenkapitän (grau)"] = {
271189,
},
["Kanonenkugelwerfer von Kul Tiras"] = {
271190,
271191,
271194,
271197,
},
["Unaussprechliche Präsenz"] = {
271193,
275724,
},
["Carry Book Stack"] = {
271195,
},
["Große Explosion"] = {
271199,
348750,
397440,
411092,
463024,
},
["Quartiermeister/Bootsmann der Piraten"] = {
271200,
},
["Meisterkanonier der Piraten"] = {
271201,
},
["Systemüberbrückung"] = {
271207,
},
["Portaleffekt: Kul Tiras"] = {
271208,
},
["Pirat (Bandana, rot)"] = {
271209,
},
["Portal: Kul Tiras"] = {
271210,
282609,
},
["Pirat (Bandana, schwarz)"] = {
271212,
},
["Treibstoff komplett nachfüllen"] = {
271218,
},
["Unterbrecht mich nicht"] = {
271221,
},
["Talanji bannt die Barriere"] = {
271226,
},
["Pirat (Bandana, blau)"] = {
271228,
},
["Reinigender Gesang"] = {
271229,
},
["Schließkiste"] = {
271230,
},
["Verstärker für 'Berührung des Todes'"] = {
271232,
271233,
},
["Client Scene: Cyrus and Genn"] = {
271234,
},
["Set Phase"] = {
271239,
273047,
273063,
},
["Effigy Credit"] = {
271248,
272430,
},
["Meisterverhexung"] = {
271249,
},
["Enttarnt!"] = {
271250,
271316,
},
["Kill Credit + Knockback Explosion"] = {
271251,
},
["Bestialisches Ritual"] = {
271255,
},
["Ungewissheit"] = {
271258,
271260,
271263,
271266,
271267,
},
["Vorlage stapelbarer Azeritmacht"] = {
271259,
271261,
271262,
},
["AI Cast - Ringing"] = {
271264,
317241,
},
["Trollen"] = {
271265,
277350,
277351,
277354,
277355,
},
["Zackenstoß"] = {
271272,
315711,
1247058,
},
["Zallestrasza bitten zu beginnen"] = {
271275,
},
["Wasserbarriere"] = {
271276,
277769,
391793,
400077,
},
["QA Visual Debug Enchant"] = {
271277,
},
["Alle raus!"] = {
271280,
271284,
271311,
271312,
271860,
271861,
271862,
271863,
},
["Verlorenes Relikt"] = {
271281,
},
["Verfluchter Schwung"] = {
271283,
},
["Goldener Stoß"] = {
271285,
},
["Schatzhieb"] = {
271286,
},
["Gefräßige Krabbe beschwören"] = {
271289,
},
["Fließende Ströme"] = {
271293,
271294,
271330,
329817,
},
["Blutkeule"] = {
271296,
271519,
271636,
271714,
271811,
},
["Teleport ins Sturmsangtal"] = {
271304,
},
["Cosmetic - SitGround and Drink Breakable (Zandalari Bottle)"] = {
271307,
},
["Cosmetic - Teaching from a Book"] = {
271317,
272187,
292924,
},
["Sturmsoldatenkragen"] = {
271318,
},
["Bewegung!"] = {
271320,
},
["Jump 01"] = {
271321,
271322,
271323,
271324,
},
["Jump 02"] = {
271325,
271326,
271327,
271328,
},
["Shadowy Ghost Visual - Sound"] = {
271331,
},
["Cosmetic - Taking Notes"] = {
271334,
397499,
424726,
},
["Tentakelstachel"] = {
271335,
271336,
271339,
271481,
},
["Cosmetic - Reading over Table"] = {
271364,
},
["Ruheschutz"] = {
271365,
271366,
},
["Cancel Aura: Blind Eye"] = {
271368,
},
["Ruheschild"] = {
271370,
292182,
},
["Fehlfunktion!"] = {
271372,
271380,
271382,
271385,
271390,
271786,
271787,
271801,
299436,
1213474,
},
["Ratztunks großer roter Knopf"] = {
271374,
271376,
286603,
358833,
},
["Blumenstrauß"] = {
271377,
},
["Panzerspiel"] = {
271379,
},
["Kill Credit: Question Sister Adrianna"] = {
271383,
},
["Kill Credit: Question Brother Darrel"] = {
271386,
},
["Kill Credit: Question Sister Celicia"] = {
271387,
},
["Kill Credit: Question Brother Alen"] = {
271388,
},
["Schreckensausstoß"] = {
271389,
271392,
},
["Travel to Monastery Kill Credit"] = {
271391,
},
["Pulver verstreuen"] = {
271399,
},
["PvP Supply Drop Open"] = {
271400,
},
["Travel to Stormsong Kill Credit"] = {
271402,
},
["Wedding Gift Credit"] = {
271403,
},
["PvP Supply Drop Open - Alliance Wins (Drustvar)"] = {
271404,
},
["Sintflutartiger Regen"] = {
271409,
271410,
271412,
271416,
},
["Letzte Kraft"] = {
271411,
},
["PvP Supply Drop Open - Horde Wins (Drustvar)"] = {
271427,
},
["Energiepeitsche"] = {
271428,
},
["Spawn Neutral Crate On Ground"] = {
271429,
},
["Testgeschoss"] = {
271430,
271432,
415884,
},
["Ruhezeit"] = {
271431,
271433,
},
["Tick, Tick, Tick"] = {
271435,
289033,
392434,
},
["Spawn Air Drop (Crate with Parachute)"] = {
271436,
},
["Schaufelklatscher"] = {
271442,
273604,
},
["Bergbaulaser"] = {
271445,
},
["Abwärtshieb"] = {
271449,
277294,
},
["Auswählen"] = {
271450,
},
["Credit - All Offerings"] = {
271461,
},
["Vermoderte Voodoopuppe"] = {
271462,
271465,
271468,
},
["Darbringungsmarkierung platzieren"] = {
271463,
},
["Leuchtende Barriere"] = {
271466,
},
["Handkanone abfeuern"] = {
271480,
271766,
},
["Fackel der Aufseherin"] = {
271488,
},
["Beunruhigender Blick"] = {
271489,
},
["Botbrecherbombe erschaffen"] = {
271490,
},
["Gegenstand erstellen: Anhänger"] = {
271499,
274735,
},
["Ernteschwung"] = {
271508,
},
["Skalierung nach Spieleranzahl"] = {
271511,
271533,
271620,
},
["Cosmetic - Carry Sail Canvas"] = {
271518,
},
["Shul-Nagruth Tentacle Visuals"] = {
271520,
},
["Flug ins Sturmsangtal"] = {
271530,
},
["Meisterschaft: Gnade"] = {
271534,
},
["Seeminenketten zerstören"] = {
271535,
},
["Kristalliner Panzer"] = {
271536,
271537,
271538,
271539,
},
["Ablative Abschirmung"] = {
271540,
271542,
271543,
271544,
},
["Seuchensichere Gasmaske"] = {
271541,
},
["Kill Credit: Blockade Cleared"] = {
271549,
},
["Schimmernde Zuflucht"] = {
271557,
271559,
},
["Auftrieb"] = {
271558,
271560,
296648,
},
["Wehklagen"] = {
271561,
271562,
1252796,
},
["Balsamierungsflüssigkeit"] = {
271563,
1306083,
},
["Siechende Flüssigkeit"] = {
271564,
},
["Flüssigkeit verschütten"] = {
271565,
271566,
},
["Ölarbeiterbombe"] = {
271567,
},
["Interaktionen aktualisieren - Aktuelles Ziel"] = {
271573,
},
["Wilder Panzer"] = {
271574,
271575,
},
["Cosmetic - Pest Remover Fireball Always misses"] = {
271576,
},
["Schwarzpulver Spezial"] = {
271583,
},
["Na'logo muss wandern"] = {
271587,
273013,
273014,
273015,
273016,
273017,
276195,
},
["Na'logo beschwören"] = {
271589,
},
["Queue for Islands (Heroic Difficulty)"] = {
271591,
271592,
},
["Queue for Islands (Mythic Difficulty)"] = {
271593,
271594,
},
["Send Event - Quests Accepted - Shealds"] = {
271597,
},
["Golden Serpent Emerge State"] = {
271598,
},
["Na'logo verschwinden lassen"] = {
271599,
279626,
},
["Vorwärts bewegen"] = {
271600,
272080,
},
["Nach rechts wenden (30)"] = {
271603,
},
["Nach links wenden (30)"] = {
271604,
},
["Nach rechts wenden (45)"] = {
271606,
},
["Nach links wenden (45)"] = {
271607,
},
["Strahlschriftrolle"] = {
271608,
271781,
271938,
292149,
},
["Tentakeleruption"] = {
271609,
},
["Kämpfer von Kul Tiras beschwören"] = {
271610,
},
["Los, Na'logo!"] = {
271611,
271760,
},
["Hüpfer"] = {
271614,
271629,
274306,
275458,
308118,
367666,
368648,
432581,
432582,
432600,
1269907,
1269913,
1269947,
},
["Credit - Northern Effigy"] = {
271619,
},
["Kleines Feuer ausbreiten"] = {
271621,
},
["Vertikales Feuer ausbreiten"] = {
271622,
},
["Mittelgroßes Feuer ausbreiten"] = {
271623,
},
["Zeichnen"] = {
271626,
271630,
},
["Lady Kronsteigs Spieluhr"] = {
271631,
271683,
},
["Dummy Aura: Tar Puddle"] = {
271635,
},
["Frostelementare beschwören"] = {
271637,
271638,
271641,
271643,
271644,
},
["Shul-Nagruth Eye Tentacle Visuals"] = {
271639,
},
["Dunkle Offenbarung"] = {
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
["Dunkeleisenkernhund"] = {
271646,
},
["World - Meteor Unsoaked Visual (Self, Until Cancelled)"] = {
271647,
},
["Dummy Aura: Fire Low Area"] = {
271650,
},
["Schlange"] = {
272054,
272070,
272085,
272086,
296796,
1305941,
1305942,
},
["World - Meteor Soaked Visual (Self, Until Cancelled)"] = {
271651,
},
["Visiert mich nicht an"] = {
271653,
},
["Tod des Schlunds von Shul-Nagruth"] = {
271654,
},
["Teufelsschwimmer"] = {
271655,
},
["Angeln der Scherbenwelt"] = {
271656,
271657,
},
["Angeln von Nordend"] = {
271658,
271659,
},
["Angeln des Kataklysmus"] = {
271660,
271661,
},
["Angeln von Pandaria"] = {
271662,
271663,
},
["Krebs"] = {
271666,
},
["Fischschwarm"] = {
271667,
},
["Dissonanter Akkord"] = {
271671,
},
["Angeln von Kul Tiras"] = {
271675,
271719,
},
["Angeln von Zandalar"] = {
271677,
271720,
},
["Dummy Aura: Smoldering Fire"] = {
271680,
},
["Harmonischer Akkord"] = {
271682,
},
["Dummy Aura: Tall Vertical Fire"] = {
271687,
},
["Seefahrerdublone"] = {
271688,
},
["Dummy Aura: Smoke Plume 2x"] = {
271690,
},
["Hai"] = {
271697,
},
["Fehlschlag - Position zurücksetzen"] = {
271699,
},
["Teerfeuer"] = {
271703,
},
["Holzpferd reiten"] = {
271704,
},
["Tieing a Prisoner Cosmetic"] = {
271706,
},
["Dunkler Voodoo"] = {
271712,
},
["Elementarschmettern"] = {
271713,
391304,
},
["Instabiler Ausstoß"] = {
271715,
271716,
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
1285633,
1285634,
1285635,
},
["Jaina Talking Head"] = {
271717,
271718,
},
["Dissolve In"] = {
271721,
336481,
336553,
358125,
1223872,
},
["Ratztunks fahrbaren Untersatz klauen"] = {
271722,
},
["Tjostangriff"] = {
271723,
},
["Setzling herausziehen"] = {
271725,
},
["Setzling herausgezogen"] = {
271727,
},
["Keule aufheben"] = {
271728,
271729,
271864,
271885,
},
["Vollbremsung"] = {
271730,
407831,
407837,
407840,
},
["Gegenstand schieben"] = {
271733,
},
["Ölgeysir"] = {
271735,
},
["Conversation: Nisha Arrives"] = {
271736,
},
["Kriegsmaschine kapern"] = {
271738,
},
["Zallestrasza befehlen, sich zu verwandeln"] = {
271739,
},
["Ping Dragon for Ride"] = {
271742,
},
["Brennadam Square Tank Phasing"] = {
271745,
},
["Return Home END Aura"] = {
271750,
},
["Himmelsschlag"] = {
271754,
},
["Beute schleppen"] = {
271755,
},
["Essenz des Flugmeisters"] = {
271756,
},
["Azeritatem"] = {
271757,
},
["Laser wiederaufladen"] = {
271758,
},
["Raketenreserven"] = {
271761,
},
["Wiedergekäutes spucken"] = {
271762,
275611,
},
["Frostfangzähne"] = {
271765,
},
["Kiste"] = {
271767,
271773,
},
["Tobsuchtsenergieleiste"] = {
271771,
271775,
},
["Azeritschmettern"] = {
271779,
275456,
},
["Münzen werfen"] = {
271784,
271785,
271796,
1217286,
},
["Wachschutz"] = {
271789,
},
["Zalazanes Geist beschwören"] = {
271791,
271792,
},
["Vol'jins Gleve"] = {
271795,
275713,
},
["Schlachtfeldreparatur"] = {
271797,
271800,
},
["Zwacken"] = {
271799,
},
["Sturmsilber verhütten"] = {
271802,
},
["Rez'okuns Schuss"] = {
271804,
271805,
},
["Blanke Messer"] = {
271806,
},
["Klagendes Crescendo"] = {
271808,
},
["Verarbeiten"] = {
271809,
},
["Hymne der Hoffnung"] = {
271810,
},
["Sirenenschlag"] = {
271812,
},
["Treibstoff nachfüllen"] = {
271819,
},
["Großes Schwert"] = {
271821,
},
["Aktion 4"] = {
271825,
},
["Aktion 5"] = {
271826,
},
["Wegstecken"] = {
271827,
376113,
},
["Wahl: Zuldazar"] = {
271828,
},
["Wahl: Vol'dun"] = {
271829,
},
["Wahl: Nazmir"] = {
271830,
},
["Vom Boot springen"] = {
271838,
273578,
273581,
},
["Stacheldickblattsaft"] = {
271847,
},
["Return Home Remove END Aura"] = {
271848,
},
["Credit - Ferry Taken"] = {
271850,
},
["Summon Ai'twen, Exit End"] = {
271853,
},
["Pay to Win"] = {
271859,
271867,
},
["Fluch der Domina"] = {
271870,
},
["Sturmsilberbarren segnen"] = {
271871,
274894,
},
["Knochengeistaura"] = {
271872,
},
["Münzmagnet"] = {
271874,
271898,
271903,
271904,
271905,
474665,
1217533,
1217551,
},
["Bestie entfesseln"] = {
271883,
},
["Seitenhieb"] = {
271886,
},
["Abgründiger Beschuss"] = {
271887,
271888,
271891,
},
["Blutstatik"] = {
271890,
271894,
271895,
272582,
},
["Eskorte beenden"] = {
271892,
},
["Cosmetic - SitGround + UseStanding (Sethrak Crystal) Breakable"] = {
271897,
},
["Send Event - Quests Accepted - Maokka"] = {
271900,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab)"] = {
271901,
},
["Taunt Talanji Target"] = {
271908,
},
["Taunt Thalyssra Target"] = {
271909,
},
["Taunt Rokhan Target"] = {
271910,
},
["Taunt Sansa Target"] = {
271911,
},
["Taunt Nathanos Target"] = {
271912,
},
["Taunt Malcolm Target"] = {
271913,
},
["Donnernova"] = {
271914,
},
["Teleport: Thros"] = {
271921,
1285987,
},
["Azeritkanone"] = {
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
["Frostiges Schicksal"] = {
271927,
},
["Witch Power FX"] = {
271928,
},
["Dummy Frost Aura"] = {
271929,
},
["Selbstzerstörung bereit"] = {
271932,
},
["War Machine Cleanup"] = {
271935,
},
["Erkennungsmarken aufheben"] = {
271936,
},
["Erkennungsmarke zuweisen"] = {
271937,
},
["Brückenkopf"] = {
271940,
292060,
},
["Ende"] = {
271942,
293630,
},
["Surging Darkness VO"] = {
271943,
},
["Leave Combat VO"] = {
271945,
},
["Schatzbeutel beschwören"] = {
271947,
},
["Kill Player VO"] = {
271949,
271950,
},
["Hinterhalt - Rexxar"] = {
271951,
},
["Defeated VO"] = {
271957,
},
["Kanonenziel markieren"] = {
271958,
},
["Aggro VO"] = {
271959,
271961,
},
["Dreadbite Cover Spell"] = {
271970,
},
["Schildkröten beschwören"] = {
271972,
292075,
},
["Rezans Wille"] = {
271975,
271976,
},
["Wille der Bansheekönigin"] = {
271981,
271982,
},
["Zeit umkehren"] = {
271984,
369719,
},
["Ruf der Loa"] = {
271985,
271987,
},
["Angeltagebuch"] = {
271990,
},
["Rosafarbenes Vulperakind beschwören"] = {
271995,
},
["Rotes Vulperakind beschwören"] = {
271996,
},
["Orangefarbenes Vulperakind beschwören"] = {
271997,
},
["Weißes Vulperakind beschwören"] = {
271998,
},
["Schildkröte verschlingen"] = {
272003,
272050,
292201,
292277,
292850,
},
["Zorn der Vulpera"] = {
272007,
},
["Spawn Crabs"] = {
272010,
},
["Dämonenzähne"] = {
272013,
},
["Lache der Dunkelheit"] = {
272014,
272015,
272024,
273360,
273361,
1309385,
},
["In Dunkelheit gezogen"] = {
272018,
274387,
},
["'Schatzbeutel beschwören' aktivieren"] = {
272020,
},
["Corruptor's Pact Previs and Whisper"] = {
272023,
},
["Abstürzen"] = {
272028,
},
["Send Event - Vorrik Runs to Rakjan Peak"] = {
272029,
},
["Sicherheitsfallschirm"] = {
272031,
},
["8.0 Town Crier - Just Scroll"] = {
272039,
},
["Post Boss 3 Cinematic"] = {
272049,
},
["Check if quests have all been accepted"] = {
272051,
},
["Ankunda's Bite Charging 1"] = {
272052,
},
["Ankunda's Bite Charging 2"] = {
272053,
},
["Synthetische AZ3-R1-T-Augengläser"] = {
272056,
272057,
272058,
},
["Zahnradgetriebene AZ3-R1-T-Schutzbrille"] = {
272059,
272060,
272061,
},
["Bionische AZ3-R1-T-Zweistärkenbrille"] = {
272062,
272063,
272064,
},
["Orthogonale AZ3-R1-T-Optik"] = {
272065,
272066,
272067,
},
["Rezans Gebrüll"] = {
272071,
},
["Anhaltendes Licht"] = {
272072,
272073,
},
["Void Wail Previs"] = {
272074,
},
["Moving"] = {
272075,
},
["Coin Missile 1"] = {
272078,
},
["Drunk Cosmetic"] = {
272079,
},
["Nach links bewegen"] = {
272081,
292057,
346940,
},
["Nach rechts bewegen"] = {
272082,
292058,
346938,
},
["Gesegnetes Banner"] = {
272084,
272099,
1269411,
1269412,
1269416,
},
["Harter Schlag"] = {
272098,
},
["Carrying Lumber"] = {
272105,
},
["Käpt'n Glubschauge beschwören"] = {
272108,
272194,
},
["Send Event - Quests Completed - Moxie"] = {
272112,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
