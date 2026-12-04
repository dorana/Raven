local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Boost 2.0 [Mage|Frost] - On Ice Lance With Fingers of Frost"] = {
215880,
},
["Boost 2.0 [Mage|Frost] - Watch for Fingers of Frost"] = {
215881,
},
["Teufelseruption kosmetisch"] = {
215882,
},
["Permanentes Totstellen (verbrannt v2)"] = {
215899,
},
["Unstete Energie"] = {
215908,
451303,
},
["Düstere Langlebigkeit"] = {
215911,
},
["Enthüllendes Echo"] = {
215912,
},
["Conversation - Vethir Flavor"] = {
215914,
},
["Gebietsauslöser: Der Wahrheitshüter"] = {
215919,
227258,
364956,
},
["Orik Treuherz aufsuchen"] = {
215922,
215924,
},
["Travard aufsuchen"] = {
215926,
215927,
},
["Gefräßiger Ansturm"] = {
215928,
215931,
266935,
304204,
304206,
318370,
318371,
467105,
467106,
},
["Efrina aufsuchen"] = {
215930,
215932,
},
["Tahu aufsuchen"] = {
215933,
215934,
},
["Zauberstabfunke"] = {
215937,
},
["Kosmetisch - Heiliges Leuchten"] = {
215939,
},
["Wächteraura des Zauberstabfunkens"] = {
215947,
},
["Beschwören: Zauberstabfunke 1"] = {
215948,
},
["Beschwören: Zauberstabfunke 2"] = {
215953,
},
["Beschwören: Zauberstabfunke 3"] = {
215954,
},
["Pfad der Valarjar"] = {
215964,
215965,
216010,
216011,
216012,
216013,
216014,
216015,
},
["Doppelstrahl"] = {
215961,
359947,
},
["Betört"] = {
215966,
234268,
253996,
258951,
267825,
471086,
1214598,
1253318,
},
["Boost 2.0 [Mage|Frost] - Frost Nova Refunder"] = {
215968,
},
["Heftiger Blutschwall"] = {
215975,
},
["Aasalptraum"] = {
215973,
},
["Bereichsauslöser für Selia"] = {
215981,
},
["Geist des Erlösers"] = {
215982,
217941,
},
["Bereichsauslöser für Quin'el"] = {
215983,
},
["Bereichsauslöser für Coura"] = {
215984,
},
["Keine Funkenerschaffung"] = {
215991,
},
["Manastich"] = {
235984,
},
["In Verdorrten verwandeln"] = {
215994,
},
["Odyns Blick"] = {
215997,
},
["Beschwören: Zauberstabfunke 4"] = {
216017,
},
["Kleidung des Murlocpapas"] = {
216018,
},
["Kleidung der Murlocmama"] = {
216021,
},
["Orbythstrahl"] = {
216022,
},
["Heilige Barriere"] = {
216023,
249365,
262248,
281780,
400608,
428691,
441897,
},
["Netherzone"] = {
216026,
465283,
},
["Eilige Verfolgung"] = {
216028,
},
["Portal zum Gipfel der Ruhe"] = {
216029,
312010,
},
["Champion: Belath Dämmerklinge"] = {
216031,
},
["Gegenstandsaura"] = {
230167,
},
["Schrei der Gequälten"] = {
216044,
},
["Guviena beschwören"] = {
216056,
216057,
},
["Erzmagier Vargoth beschwören"] = {
216060,
},
["Schatten des Suchers"] = {
216068,
216069,
216070,
216091,
216103,
},
["Reißende Wut"] = {
216072,
216073,
},
["Set Quest Credit for Brother's Trail"] = {
216077,
},
["Startgebietmarkierung (A)"] = {
216078,
},
["Erzmagier Vargoth ist in der Nähe"] = {
216080,
},
["Mechanisches Bombeneichhörnchen"] = {
216092,
216093,
320793,
},
["Tobendes Zerschmettern"] = {
216088,
},
["Ritssyn Flammengroll"] = {
216089,
},
["Bereich säubern"] = {
216112,
},
["Phin Ping - Bad Pile"] = {
216119,
},
["Anrufung des Lichts"] = {
216122,
},
["Tödlicher Hauch"] = {
216123,
216155,
216177,
},
["Blutverderbnis"] = {
252600,
253579,
255045,
255705,
262987,
},
["Hüllensucher"] = {
216133,
},
["Federtanz"] = {
216198,
216205,
},
["Feurige Natur"] = {
216152,
},
["Eredarzwillinge"] = {
216153,
216156,
216162,
},
["Lady Sacrolash"] = {
216157,
},
["Großhexenmeisterin Alythess"] = {
216160,
},
["Aura: Seelenstein der Nachtgeborenen nutzbar"] = {
216166,
},
["Unsichtbarkeitsprüfung"] = {
216171,
},
["Meisterhafte Schläge"] = {
216172,
},
["Rettungsfahrzeug für Teufelsfledermaus beschwören"] = {
216174,
225306,
},
["Su Hees Aufdeckung"] = {
216179,
},
["Energieblutung"] = {
216184,
216185,
},
["Pulsierende Kristalle beschwören"] = {
216193,
},
["Lockvogel"] = {
216209,
440553,
440562,
},
["Conversation - Vydhar Flavor"] = {
216211,
},
["Flug zur Volltrefferhütte"] = {
216213,
216216,
},
["Ritualfokus"] = {
216530,
216534,
},
["Zeichen der Macht"] = {
216228,
},
["Muster: Kriegsbalgmaske (Rang 2)"] = {
216231,
},
["Muster: Kriegsbalghandschuhe (Rang 2)"] = {
216232,
},
["Muster: Kriegsbalghose (Rang 2)"] = {
216233,
},
["Muster: Kampfschwurhandschutz (Rang 2)"] = {
216234,
},
["Muster: Kampfschwurkriegshelm (Rang 2)"] = {
216235,
},
["Muster: Kampfschwurgamaschen (Rang 2)"] = {
216236,
},
["Kristallmacht"] = {
216248,
216252,
},
["In Flammen gebunden"] = {
216256,
216257,
221429,
221430,
},
["Client-seitige Spur"] = {
216258,
221806,
344517,
},
["Tiefes Nachsinnen"] = {
216268,
},
["Berechtigungsaura"] = {
216269,
},
["Wildes Schlitzen"] = {
216273,
225466,
255931,
390864,
473640,
},
["Der Tod vieler"] = {
216274,
},
["Conversation: Champion Kira"] = {
216275,
},
["Steinchen beschwören"] = {
216297,
},
["Splitter beschwören"] = {
216298,
},
["Essenzrausch"] = {
409899,
},
["Seelenstein der Nachtgeborenen"] = {
216307,
235223,
},
["Essen im Sitzen"] = {
216322,
262289,
},
["Kreuzzug der Vergeltung"] = {
394088,
},
["Kartoffeleintopf"] = {
216334,
},
["Legion Invasion Spawn Cosmetic"] = {
216335,
},
["Quest zurücksetzen"] = {
216336,
241751,
},
["Vergeltung der Natur"] = {
216340,
},
["Runenschnitzen"] = {
216341,
268207,
268210,
288097,
469379,
},
["Rippchen"] = {
216354,
},
["Arkanes Bombardement"] = {
291230,
352556,
424951,
458423,
458438,
458439,
458444,
},
["Dem Wasser entsprungen"] = {
216355,
},
["Leave for Broken Shore Client Scene"] = {
216356,
},
["Rune ätzen"] = {
216357,
216358,
},
["Aufsteigendes Inferno"] = {
216359,
216369,
},
["Mythisch: GP-Überschussjustierung"] = {
216362,
},
["Beschwörung aufrechterhalten: Phin"] = {
216364,
},
["Explodierende Balliste"] = {
216365,
},
["Rückstrom der Erde"] = {
216366,
},
["Ewige Bindung: Regelmäßig"] = {
216370,
},
["Schlacht um die Exodar starten"] = {
216378,
220513,
},
["Kathra'natir Cosmetic Beam"] = {
216381,
},
["Trägt zwei Fässer"] = {
216397,
217943,
},
["Elend"] = {
216412,
238558,
362189,
362190,
},
["Arkanes Verbannen"] = {
216414,
},
["Conversation: Yalia Yells"] = {
216415,
},
["Disziplinpriesterzauberleiste"] = {
216416,
},
["Heiligpriesterzauberleiste"] = {
216419,
},
["Fass tragen - Rechter Arm"] = {
216439,
},
["Fass tragen - Linker Arm"] = {
216440,
},
["Etrigg beschwören"] = {
216443,
233790,
269222,
277385,
277386,
305920,
},
["Aura von Etrigg abbrechen"] = {
216447,
},
["Einzigartige Bewegung: Spur des listigen Wichtels"] = {
216454,
},
["Salzblase"] = {
216460,
216462,
297324,
297335,
297338,
297398,
297402,
303276,
},
["Splitterinstabilität"] = {
216457,
},
["Gepeinigte Seele erschaffen"] = {
216459,
},
["Tiefenlichtangler"] = {
216461,
216487,
216489,
216490,
216491,
216492,
},
["Splitterteilung"] = {
216466,
},
["Emote - Geschlossene Hände"] = {
216469,
},
["Conversation: Emmarel End Speech"] = {
216477,
218560,
},
["Schwur"] = {
216483,
216502,
},
["Dalton beschwören"] = {
216497,
},
["Aura von Dalton abbrechen"] = {
216503,
},
["Cosmetic - Kathra Beam State"] = {
216505,
},
["Visueller Test - Dämonologieschädel"] = {
216524,
},
["Ein letztes Angebot: Kil'jaeden beschwören"] = {
216525,
},
["Ein letztes Angebot: Portal beschwören"] = {
216532,
},
["Ein letztes Angebot: Portalrunen"] = {
216533,
},
["Generic - Earthquake Camera Shake - 4 sec - Only Seen By Caster"] = {
216537,
},
["Cosmetic - Demonic Circle - Teleport Visual [Spawn]"] = {
216540,
},
["Cosmetic - Demonic Circle - Teleport Visual"] = {
216563,
},
["Unerwartete Besucher: Caria & Varedis gehen"] = {
216609,
},
["Aura des tanzenden Fuchses"] = {
216982,
},
["Die Invasion von Niskara: Teleportation zum Szenario auf Niskara - Altruis-Version"] = {
216677,
},
["The Invasion of Niskara: Scenario Start Client-Side Scene"] = {
216678,
},
["Steuerkonsole aktivieren"] = {
216679,
232566,
232591,
},
["Die Invasion von Niskara: Teleportation zum Szenario auf Niskara - Kayn-Version"] = {
216680,
},
["Ende der Nacht"] = {
339341,
},
["Eiskristall"] = {
216696,
},
["Totstellen und ins Leben zurückkehren"] = {
216709,
},
["Gepeinigte Seele aufzehren"] = {
216714,
},
["Ring der Schatten"] = {
216725,
216728,
},
["Überschüssige Macht"] = {
216746,
459275,
459276,
459282,
459320,
},
["Verdorrten Exilanten beschwören"] = {
216747,
219220,
223091,
223745,
},
["Verdorrten Berserker beschwören"] = {
216750,
},
["Verdorrten Manawüter beschwören"] = {
216752,
},
["Verdorrten Zauberseher beschwören"] = {
216753,
},
["Dunkle Welle"] = {
216756,
216866,
234685,
235047,
235048,
235049,
235050,
},
["Energieausstoß"] = {
216765,
216766,
216770,
216771,
216772,
386077,
386338,
},
["Gespenst"] = {
216764,
},
["Legertha, kosmetisch"] = {
216778,
},
["Anhänger: Loren Sturmhuf"] = {
216785,
},
["Anhänger: Rexxar"] = {
216787,
273025,
},
["Anhängerin: Bestienmeisterin Hilaire"] = {
216788,
},
["Anhängerin: Addie Zischmoor"] = {
216789,
},
["Anhänger: Hemet Nesingwary"] = {
216790,
},
["Anhänger: Jäger Blake"] = {
216791,
},
["Ping Citizen"] = {
216792,
334278,
},
["Anhänger: Halduron Wolkenglanz"] = {
216793,
},
["Phin Ping - Check House"] = {
216795,
},
["Fanatiker verschlingen"] = {
216797,
216826,
},
["Gleven zurückrufen"] = {
216799,
},
["Ei stehlen"] = {
216800,
216809,
216811,
},
["Abgeschlossen: Rätsel des Landes"] = {
216801,
216840,
},
["Tückischer Sprung"] = {
216808,
},
["Spirituelle Projektion"] = {
216816,
},
["Ashildir gefangen"] = {
216818,
},
["Konstrukt beschwören"] = {
216835,
252240,
313731,
365779,
},
["Gespräch - Horde, Saurfang - Flug"] = {
216838,
},
["Rätsel abgeschlossen"] = {
216839,
},
["Abgeschlossen: Rätsel der Blume"] = {
216841,
216842,
},
["Tür eintreten"] = {
216844,
217035,
},
["Abgeschlossen: Rätsel der Reinheit"] = {
216845,
216846,
},
["Erderschütternde Keule"] = {
216847,
},
["Teuflischer Seelenstein der Nachtgeborenen"] = {
216848,
},
["Heilige Pflicht"] = {
216853,
},
["Heuschrecke verschlingen"] = {
216854,
},
["Vom Licht behütet"] = {
216855,
},
["Aura: Vargoth Wächterentfernung"] = {
216858,
},
["Fungusverwirrung"] = {
216859,
},
["Richturteile des Reinen"] = {
216860,
217848,
355858,
},
["Credit - Ritualstein zerstört"] = {
216863,
},
["Aethril absorbieren"] = {
216865,
},
["Fliegenfresser ergreifen"] = {
216874,
},
["Avatar der Schatten"] = {
216885,
216887,
216888,
},
["Gespräch - Allianz, Danath - Flug"] = {
216892,
},
["Macht des Lichts"] = {
216894,
},
["Leerenauflösung rein"] = {
216900,
252489,
297330,
},
["Timed Damage"] = {
216902,
},
["Mrlglr-Liebe"] = {
216905,
},
["Weltverschlingende Kraft"] = {
217039,
},
["Welle des Schreckens"] = {
216911,
249246,
358972,
358994,
358995,
},
["7.0 Artifacts - Monk - Wyrmtounge - Carrying Grain"] = {
216921,
},
["Getreide fallenlassen"] = {
216922,
},
["Anhängerin: Julia Celeste"] = {
216923,
},
["Anhängerin: Delas Mondfang"] = {
216924,
},
["Anhänger: Arator der Erlöser"] = {
216925,
},
["Anhänger: Lothraxion"] = {
216926,
},
["Die Invasion von Niskara: Fliegen"] = {
216927,
},
["Kommandant der Verdorrten - Chaosmodus"] = {
216937,
},
["Kommandant der Verdorrten - Folgemodus"] = {
216938,
},
["Folgt mir!"] = {
216942,
},
["Chaos!"] = {
216943,
216958,
317773,
317789,
319564,
},
["Nightborne Civilian Trust [DNT]"] = {
216949,
},
["Sänftenträgerkostüm"] = {
216951,
228113,
},
["Kill Credit: Requesting Reinforcements"] = {
216954,
},
["Kill Credit: Farstriders"] = {
216955,
},
["Kill Credit: Rexxar"] = {
216956,
},
["Träger vorn rechts"] = {
216959,
},
["Teufelshundnestling"] = {
216962,
224201,
},
["Elementare Resonanz"] = {
216964,
216970,
1258895,
},
["Violette Energieleiste"] = {
216966,
},
["Silgryn, Übergang, Wächteraura"] = {
216971,
},
["Credit - Gottkönigszene"] = {
216973,
},
["Conversation: Vereesa Help"] = {
216975,
},
["Conversation - Havi's Task"] = {
216979,
},
["Sänfte beschwören"] = {
216980,
},
["Auge der Leere auflösen"] = {
216984,
},
["Die Invasion von Niskara: Übergang ins Schwarze"] = {
216986,
},
["Instabile Energie absorbieren"] = {
216998,
381574,
},
["Bestialisches Würgen"] = {
217002,
217007,
},
["Schlummernebel"] = {
217003,
217018,
249235,
249239,
356984,
},
["Res Timer"] = {
217004,
},
["Opfer"] = {
217005,
},
["Teufelsplosion"] = {
217013,
},
["Zu Kyrtos' Unterschlupf teleportieren"] = {
217015,
},
["Verstärkte Sinne"] = {
217016,
},
["Schlummer"] = {
229596,
},
["Beeinträchtigte Sinne"] = {
217021,
},
["Hornbewehrtes Aufspießen"] = {
217023,
},
["Verärgerte Menge rufen"] = {
217028,
},
["Gespenstisches Verschwinden"] = {
217038,
},
["Schattenillusion"] = {
217044,
249242,
},
["Cosmetic - Kathra Explosion"] = {
217047,
},
["Manafrucht zerstampfen"] = {
217056,
217057,
217062,
},
["Richturteilschlag"] = {
217058,
},
["Intro-Skybox"] = {
217061,
},
["Seelenstein der Nachtgeborenen aktivieren"] = {
217063,
},
["Kummervolles Schnappen"] = {
217066,
},
["AI Cast - Empowered Runestone"] = {
217072,
},
["Heuschrecke sammeln"] = {
217074,
},
["Mächtiger Runenstein"] = {
217077,
},
["Ruhmreiche Todesstöße"] = {
217078,
},
["Unsichtbare Kanalisierung"] = {
217084,
382195,
},
["Schlummerschutz"] = {
217086,
},
["Durchbohrendes Zustechen"] = {
217091,
},
["Kennt Eure Beute"] = {
217094,
},
["Hungerzorn"] = {
217095,
},
["Schillern"] = {
217096,
370821,
},
["The Invasion of Niskara: Step 01 - Summon Artillery Vehicle"] = {
217100,
},
["Teuflische Lebenskraft"] = {
217101,
},
["Teufelshammerartillerie"] = {
217102,
},
["Seepocke tragen"] = {
217103,
},
["The Invasion of Niskara: Step 01 - Channel at Artillery Vehicle Facing Target"] = {
217105,
},
["Kriechender Nebel"] = {
217125,
},
["Cosmetic - Daze (Head Swirl, Looping)"] = {
217120,
},
["Alptraumdornen"] = {
217124,
},
["Kreuzfahrer verwandeln"] = {
217133,
},
["Vorbereitung auf Beschaffungsszenario für Furorkrieger"] = {
217143,
},
["Spiel beginnen"] = {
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
["The Invasion of Niskara: Step 01 - Legion Devastator - Fel Cannon Cast"] = {
217147,
},
["Foliant der Illusionen: Azeroth"] = {
217637,
},
["Mondgleiten"] = {
217155,
},
["The Invasion of Niskara: Step 01 - Legion Devastator - Fel Cannon Effect"] = {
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
},
["Reißwunde"] = {
217157,
311122,
313674,
},
["Gezackte Waffen"] = {
217158,
},
["Harpunensperrfeuer"] = {
217160,
246286,
276198,
276252,
},
["Arkane Zurechtweisung"] = {
217161,
},
["Spiel zurücksetzen"] = {
217162,
218511,
},
["Traumlaubverderbnis"] = {
217164,
},
["Entwirren"] = {
275240,
463125,
466282,
1266024,
},
["Erschaffen, kosmetisch"] = {
217166,
217191,
217250,
346697,
},
["Kennt Eure Beute - Mechanisch"] = {
217168,
},
["Mechanikjäger"] = {
217170,
},
["Foliant der Illusionen: Scherbenwelt"] = {
217641,
},
["Foliant der Illusionen: Nordend"] = {
217644,
},
["Foliant der Illusionen: Kataklysmus"] = {
217645,
},
["Foliant der Illusionen: Elementarlords"] = {
217649,
},
["Foliant der Illusionen: Pandaria"] = {
217650,
},
["Verdorrten ergreifen"] = {
217179,
220642,
220646,
220648,
},
["Ularogg Cosmetic"] = {
217181,
},
["Windstrom"] = {
217197,
},
["Nicht verstärkten Arkwein herstellen"] = {
217189,
223149,
},
["Vintner Iltheux Fruit Stomp Start Conversation"] = {
217192,
},
["Mauer klopfen"] = {
217193,
217195,
},
["Weinprobe..."] = {
217194,
},
["Nectar Credit"] = {
217199,
},
["Draught Credit"] = {
217201,
},
["Trauben zerstampfen"] = {
217202,
},
["Schattenfrucht hinzufügen"] = {
217203,
},
["Geläutertes Wasser hinzufügen"] = {
217204,
},
["Nachtlilie hinzufügen"] = {
217205,
},
["Reines Wasser hinzufügen"] = {
217213,
},
["Reines Wasser hinzufügen - Erster Schritt"] = {
217214,
},
["Extrem süß"] = {
217215,
},
["Getreide hinzufügen"] = {
217216,
},
["Getreide hinzufügen - Erster Schritt"] = {
217217,
},
["Müffelndes Gebräu hinzufügen"] = {
217219,
},
["Müffelndes Gebräu hinzufügen - Erster Schritt"] = {
217220,
},
["Laterne mit Macht erfüllen"] = {
217223,
217231,
217275,
},
["Bananen hinzufügen"] = {
217224,
},
["Bananen hinzufügen - Erster Schritt"] = {
217225,
},
["Sauer!"] = {
217232,
403401,
403411,
411804,
},
["Intro Jump"] = {
217233,
217234,
},
["Conversation - Helya"] = {
217241,
},
["Monkey King - General Trigger 49"] = {
217244,
},
["Fehlschlagaura"] = {
217247,
},
["Credit: Reines Wasser"] = {
217248,
},
["Reines Wasser hinzugefügt"] = {
217251,
},
["Fail - Timeout Failure Text"] = {
217252,
},
["Reiner Wasserdampf"] = {
217256,
},
["Teleportieren - Schwarzsteinübergang"] = {
217259,
},
["Distelblatt - Traumlaub hochhalten"] = {
217268,
},
["Die Verheerte Küste betreten - Allianz"] = {
217273,
},
["Fail - Monkey King Says Random Failure Text"] = {
217274,
},
["Getreide"] = {
217278,
},
["Credit: Getreide"] = {
217280,
},
["Arkweinherstellung fehlgeschlagen"] = {
217281,
},
["Getreide hinzugefügt"] = {
217282,
},
["Ettin greift Gebäude an"] = {
217284,
},
["Müffelndes Gebräu"] = {
217286,
},
["Credit: Müffelndes Gebräu"] = {
217287,
},
["Müffelnder Gebräudampf"] = {
217288,
},
["Thassarian"] = {
217289,
},
["Müffelndes Gebräu hinzugefügt"] = {
217290,
},
["Margoss' Ruf"] = {
217291,
219392,
},
["Stapel von 'Trauben zerstampfen' entfernen"] = {
217292,
223159,
},
["Banane"] = {
217294,
},
["Credit: Banane"] = {
217295,
},
["Banane hinzugefügt"] = {
217296,
},
["Herausforderung des Affenkönigs - Hauptteil"] = {
217297,
},
["Ereignis - Guarm mampft"] = {
217298,
},
["Affenkönig beschwören - Meister"] = {
217302,
},
["Guarm mampft"] = {
217303,
},
["Anhänger: Meryl Teufelssturm"] = {
217305,
},
["Kennt Eure Beute - Wildtiere"] = {
217306,
},
["Wildtierjäger"] = {
217307,
},
["Kennt Eure Beute - Dämonen"] = {
217308,
},
["Margaux beschwören"] = {
217309,
},
["Anhänger: Erzmagier Vargoth"] = {
217310,
},
["Kennt Eure Beute - Drachen"] = {
217312,
},
["Drachenjäger"] = {
217313,
},
["Kennt Eure Beute - Elementare"] = {
217314,
},
["Elementarjäger"] = {
217315,
},
["Kennt Eure Beute - Riesen"] = {
217316,
},
["Riesenjäger"] = {
217317,
},
["Kennt Eure Beute - Untote"] = {
217318,
},
["Untoter Jäger"] = {
217319,
},
["Kennt Eure Beute - Humanoide"] = {
217320,
},
["Brauenergieanzeige"] = {
217321,
},
["Humanoidenjäger"] = {
217322,
},
["Auslöser: Stapel von 'Trauben zerstampfen' entfernen"] = {
217323,
},
["Auslöser: Schattenfrucht entfernen"] = {
217327,
},
["Auslöser: Geläutertes Wasser entfernen"] = {
217328,
},
["Auslöser: Nachtlilie entfernen"] = {
217329,
},
["Vorräte geben"] = {
217330,
218166,
},
["Brauen beendet"] = {
217331,
},
["Brauen beendet - Aura"] = {
217332,
},
["Q:42868 abbrechen"] = {
217333,
},
["Brauenergieanzeige auffüllen"] = {
217334,
},
["Brauenergieanzeige absenken"] = {
217336,
217346,
},
["Brauenergieanzeige zurücksetzen"] = {
217337,
},
["Fehlschlag: Wirken erzwingen"] = {
217339,
},
["Widerliche Spinnweben"] = {
434828,
439205,
},
["Apata als Begleiter für den Flug zum Hochberg beschwören"] = {
217343,
},
["Teleportieren - Angreiferstartposition"] = {
217350,
},
["Teleportieren - Verteidigerstartposition"] = {
217351,
},
["Arkane Fehlfunktion"] = {
217354,
},
["Allgemeiner Auslöser 50"] = {
217356,
},
["Ashildir: Reichweitenauslöser"] = {
217358,
},
["Aging Chamber Kill Credit"] = {
217359,
},
["Teleporterschalter öffnen, visuell"] = {
217366,
},
["Ping Margaux 1"] = {
217367,
},
["Überwältigender Alptraum"] = {
217368,
},
["Ping Margaux 2"] = {
217370,
},
["Orchard Kill Credit"] = {
217371,
},
["Ping Margaux 3"] = {
217372,
},
["Distribution Kill Credit"] = {
217374,
},
["Overwhelming Nightmare Visual"] = {
217375,
},
["Die letzte Botschaft"] = {
217378,
217379,
217528,
217566,
217567,
217569,
217570,
},
["Stachelsprung"] = {
217385,
1256458,
1259110,
1289606,
1289607,
},
["Seelengeschosse"] = {
217386,
233447,
},
["The Invasion of Niskara: Step 01 - Legion Devastator - Fel Cannon PC Effect"] = {
217393,
},
["Conversation: Muradin"] = {
217395,
217396,
217397,
217399,
217403,
217404,
217415,
217531,
217533,
217536,
217539,
217544,
217550,
217557,
217558,
217560,
217561,
217568,
217571,
217573,
217574,
},
["Fisch halten"] = {
217400,
267970,
375027,
396228,
},
["Conversation: Falstad"] = {
217411,
217564,
217565,
},
["Arkaner Wirbel"] = {
225091,
225094,
225095,
},
["Teufelsorkan"] = {
217421,
217424,
217729,
217730,
},
["Alterungskammerbeschleunigung"] = {
217437,
217438,
},
["Tak-Taks Drachen beschwören (Blackout-Taxi)"] = {
217441,
},
["Flug nach Pandaria"] = {
217442,
217444,
},
["Ruhe anwenden - Spielercharakter ist in Ruhebereich"] = {
217443,
},
["Test - Aktuelles Objektziel"] = {
217445,
},
["Elya-Phase"] = {
217472,
217619,
},
["Blick des Sphärenwächters Collidus"] = {
226902,
},
["Hatis Heulen"] = {
217475,
217477,
217503,
},
["Schattenfrucht werfen, visuell"] = {
217476,
},
["Teufelsunterwerfung"] = {
217480,
},
["Geläutertes Wasser werfen, visuell"] = {
217482,
},
["Silberjasmin werfen, visuell"] = {
217485,
},
["Teufelsfelsmystiker beschwören"] = {
217486,
217487,
},
["Teufelsfelsbestienzähmer beschwören"] = {
217488,
},
["Tosender Orkan"] = {
217491,
217556,
217562,
217575,
},
["Strahl abstimmen: Blau"] = {
217492,
},
["Spiel beenden"] = {
217493,
217972,
272069,
},
["Brennende Rüstung"] = {
334417,
},
["Fragment des Kerkers des Verräters"] = {
217500,
},
["Wichtlicht"] = {
217507,
},
["Fixierung"] = {
217508,
},
["The Invasion of Niskara: Step 01 - Summon Fel Bat Rescue Vehicle"] = {
217513,
},
["Säulen des Dunklen Portals"] = {
217551,
337096,
},
["The Invasion of Niskara: Step 01 - Felbat Rescue Exit Seat Spell"] = {
217520,
},
["Suramar Demon Reaction Ping - Demon"] = {
217538,
},
["Steindrache befreit"] = {
217547,
},
["Positioner Child Test"] = {
217552,
},
["Chaotischer Teufelsstoß"] = {
223428,
},
["Uralte Wut: Feuer"] = {
217563,
},
["Vorfahre der Bluttotems kosmetisch"] = {
217572,
},
["The Final Message: Abandon Quest"] = {
217576,
},
["Gequälter Schlag"] = {
217620,
217629,
},
["Brackklinge"] = {
217582,
217584,
217587,
217588,
},
["Arkane Qual"] = {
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
["Lieferung erstellen - Trupp - Hexenmeister - Akolyth - Herbeirufer der Schwarzen Ernte"] = {
217592,
},
["Trupp aufstellen - Hexenmeister - A - Herbeirufer der Schwarzen Ernte"] = {
217594,
},
["Rätsel abgeschlossen - Aufrechterhalten"] = {
217606,
},
["Braumeister - Allgemeiner Auslöser 50"] = {
217608,
},
["Teleportation zum Allianzpirscher"] = {
217614,
228799,
290398,
},
["Nachtbrunnenquell - Geschoss"] = {
217616,
},
["Zum Tempel der Jadeschlange reisen"] = {
217618,
},
["Credit - Schild untersucht"] = {
217623,
},
["Elya-Verwandlung"] = {
217632,
},
["Ovyds Winterhülle"] = {
217647,
},
["Nightwell Font - Kill Credit"] = {
217636,
},
["Energie sammeln"] = {
217640,
218813,
232379,
253407,
311274,
353288,
355049,
1228108,
1228140,
},
["Erde wiederbeleben"] = {
217648,
},
["Kleine Leykristalle"] = {
217652,
},
["Szenario - Sommerblatt beschwören 1a"] = {
217659,
},
["Elya Bücher A"] = {
217664,
},
["Elya Bücher B"] = {
217665,
},
["Szenario - Sommerblatt beschwören 2"] = {
217666,
},
["Szenario - Affenkönig beschwören 1a"] = {
217667,
},
["Szenario - Affenkönig beschwören 2"] = {
217669,
},
["Infuse Arcwine Kill Credit"] = {
217672,
},
["Ping Daglop - Questgiver"] = {
217678,
},
["The Invasion of Niskara: Step 02 - Demon Hunters Jump"] = {
217680,
},
["Herbeirufer der Schwarzen Ernte"] = {
217682,
217683,
217684,
224291,
224292,
224293,
},
["Würstchen werfen, Einschlag"] = {
217686,
},
["Credit - Schild untersucht (Verzögerung)"] = {
217696,
},
["Spion der Nachtgeborenen beschwören"] = {
217698,
},
["Opalschimmernder Wächter"] = {
217700,
},
["Rendezvouseffekt"] = {
217706,
},
["Kugelhölle starten"] = {
217709,
217711,
217712,
217713,
217714,
},
["Tomb of Sargeras VFX"] = {
217717,
},
["Schildpirscher beschwören"] = {
217718,
},
["Kugelhölle beenden"] = {
217720,
},
["_JKL - Transform Test 2"] = {
217722,
},
["Orbitales Bombardement"] = {
217734,
217736,
222182,
},
["Umhang der Teufelsflammen"] = {
217741,
},
["Trägt Eier"] = {
217743,
},
["Abreisen"] = {
217751,
221360,
},
["Unteroffizierin der Nachtgeborenen beschwören"] = {
217753,
},
["Teufelsmotor"] = {
217754,
225713,
226226,
235783,
240062,
241764,
241769,
},
["Leutnant Piet beschwören"] = {
217755,
},
["Sprechender Kopf von Elvire"] = {
217757,
},
["Sprechender Kopf von Oculeth"] = {
217758,
},
["Vineyard Teleport and Kill Credit"] = {
217759,
},
["Knotenpunktszene abspielen: Kapitel 1"] = {
217760,
},
["Arkwein teilen"] = {
217761,
},
["Formel: Foliant der Illusionen: Elementarlords"] = {
217762,
},
["Insektenschocker"] = {
217763,
338119,
},
["Lorcans wilder Fusel"] = {
217764,
},
["The Invasion of Niskara: Step 02 - Altruis/Kayn Give the Order Private Conversation"] = {
217767,
},
["Credit: Bestechung von Arluin/Mana verbraucht"] = {
217772,
},
["Kommandozentrale der Legion: Rauchfahne des Motors"] = {
217773,
},
["Gedanken verschlingen"] = {
217777,
217778,
},
["Phasenupdate"] = {
217781,
259239,
332832,
},
["Auf Teufelsfledermaus springen"] = {
217798,
},
["Julia Celeste beschwören"] = {
217799,
224350,
},
["Niskarische Teufelsfledermaus ohne Reiter, regelmäßig"] = {
217811,
},
["Das Schicksal Hodirs"] = {
217812,
},
["Fu Zan"] = {
217813,
},
["Machterfüllter Sprung"] = {
217815,
218028,
1285695,
},
["Wave Event Start Ready"] = {
217816,
},
["Wave Event Conversation"] = {
217817,
},
["Effekte erschaffen"] = {
217822,
339293,
},
["Aufheben, Gesprächsauslöser"] = {
217829,
},
["Uralte Wut: Frost"] = {
217831,
},
["Die Prüfung im Tempel - Abbrechen"] = {
217833,
},
["Uralte Wut: Arkan"] = {
217834,
},
["Phiole mit Nachtbrunnenenergie erschaffen"] = {
217843,
},
["Credit für Aufheben von Arkwein"] = {
217845,
},
["Kill Credit: Survival Failed"] = {
217847,
},
["Geisterrudel"] = {
217850,
226888,
},
["The Trial at the Temple - Abandon"] = {
217862,
217863,
217864,
},
["Zellenblock 3-5x1 aktivieren"] = {
217865,
},
["Zellentür öffnen"] = {
217881,
},
["Ruder halten"] = {
217882,
217910,
245690,
250943,
278111,
},
["Legendäre Macht, Aura der Unterdrückung"] = {
217883,
},
["Aeosera Hidden"] = {
217885,
},
["Clear Aeosera Aura"] = {
217886,
},
["Grenzenlose Quintessenz"] = {
218277,
222542,
},
["Rohe Energien"] = {
305361,
},
["Nobundos Ritual"] = {
217896,
},
["Erbauen..."] = {
217898,
},
["Rudern beginnen"] = {
217904,
},
["Rudern beenden"] = {
217906,
},
["Exit Taxi"] = {
217915,
},
["Ping Rowboat"] = {
217918,
},
["Eisiger Komet"] = {
217920,
},
["Reißender Strom"] = {
302153,
302170,
1254251,
},
["Höllenstampfen"] = {
217931,
248506,
},
["Indikator für 'Außer Reichweite'"] = {
217932,
228413,
},
["Quest aktualisieren, Extradaten"] = {
217935,
},
["Fässer abladen"] = {
217944,
},
["Fass nach links abladen"] = {
217945,
},
["Flasche zerstören"] = {
217960,
},
["Die Teufelshammer rufen"] = {
217961,
219975,
},
["Kill Credit: New Blood"] = {
217962,
},
["Die Invasion von Niskara: Strahl der Teufelshammer - Kanalisierung"] = {
217963,
},
["Fossiles Ei"] = {
217964,
},
["The Invasion of Niskara: Step 05 - Call in the Fel Hammer - Part 2"] = {
217965,
},
["Wächtererschaffungszauber"] = {
217971,
},
["Meerschaumkokon"] = {
217976,
},
["Niederknien und kauern"] = {
217977,
},
["Spire Visual Bunny State"] = {
217980,
235533,
},
["Verteidiger zusammenrufen"] = {
217984,
},
["Quälende Infektion"] = {
217990,
},
["The Invasion of Niskara: Step 06 - Kil'jaeden Base FX & Damaging Area Trigger"] = {
217988,
},
["Wardens: Intro Conversation"] = {
217999,
},
["Retrieve Chest 01"] = {
218002,
},
["Arkanopuls"] = {
299580,
299581,
},
["Velen, Interaktionsattrappe"] = {
218007,
},
["Fass nach rechts abladen"] = {
218008,
},
["Wardens: Outro Conversation"] = {
218010,
},
["Kristalline Resonanz"] = {
218020,
218021,
},
["Berühmte Klingen"] = {
218022,
},
["Ehre des Helden"] = {
218023,
218029,
218036,
218084,
218086,
328583,
328584,
},
["Die Invasion von Niskara: Teufelshammerstrahl - Effekt"] = {
218052,
},
["Portal: Die Violette Festung"] = {
218398,
},
["Giftiger Spinnling beschworen, beschworene Spinne erschaffen"] = {
218073,
},
["Riesenschmettern"] = {
218077,
},
["Ambienteleichnam Ankererschaffung"] = {
218079,
},
["Ettinwurf, kosmetisch"] = {
218080,
},
["Mondklinge"] = {
218081,
218085,
},
["Truhe einsammeln"] = {
218088,
},
["Reiner Alptraum"] = {
218108,
},
["Schlag des Wächters"] = {
218109,
},
["Hackfleisch"] = {
218111,
218167,
},
["Aufseherunsichtbarkeit entdecken"] = {
218116,
},
["Todesaura der Karawaneneskorte"] = {
218120,
},
["Deepholm Fly In Intro Scene"] = {
218125,
},
["Truhe abrufen 02"] = {
218129,
},
["Arkane Kräftigung"] = {
218136,
},
["Truhe abrufen 03"] = {
218139,
},
["Conversation - Gryphon Argument"] = {
218147,
},
["Solarkollaps"] = {
218152,
223734,
},
["Pilgerschaft"] = {
218156,
},
["Überirdische Pose"] = {
218158,
},
["Mehlsack"] = {
218171,
},
["Spawn - Replace 2H with 2HL"] = {
218176,
},
["Großes Richturteil"] = {
218178,
},
["Weiterführende Ausbildung"] = {
218182,
218185,
218186,
},
["Alte Bärenfalle"] = {
218188,
},
["Der Kollaps: Teleportation zurück zum Eingang"] = {
218193,
},
["Berserkerhelm von Ondry'el"] = {
218196,
},
["Dämonenspinne"] = {
218202,
},
["Frostsperrfeuer"] = {
264969,
264987,
264989,
264991,
264992,
264999,
449873,
1280104,
1280115,
1280117,
1310307,
},
["Finna Bjornsdottir beschwören"] = {
218210,
},
["Finna Torbjornsdottir ist in der Nähe"] = {
218211,
},
["Linke Wache beschwören"] = {
218212,
},
["Rechte Wache beschwören"] = {
218213,
},
["Ragnvald Drachenson beschwören"] = {
218214,
},
["Wachen beschwören"] = {
218215,
},
["Ragnvald Drachenson ist in der Nähe"] = {
218216,
},
["Energie entfesseln"] = {
439491,
439492,
439493,
439494,
},
["Aura: Finna Wächteraktionen"] = {
218221,
},
["Aura: Ragnvald Wächteraktionen"] = {
218223,
},
["Sturmschnabel beschwören"] = {
218227,
223171,
274146,
},
["Greifhakenseileffekt"] = {
218242,
219382,
219388,
414440,
},
["The Invasion of Niskara: Step 07 - Scenario End Client-Side Scene"] = {
218243,
},
["The Invasion of Niskara: Step 05 - Everyone Step Back"] = {
218244,
},
["Arktischer Strom"] = {
218245,
},
["Flrgl Drgl Drgl Grgl"] = {
218250,
218251,
},
["Maske des arkanistischen Furors"] = {
218257,
},
["Meteorschmettern"] = {
218258,
},
["Linsen von Zauberseher Dellian"] = {
218260,
},
["Conversation - Portal Destroyed"] = {
218265,
},
["Die Invasion von Niskara: Wärter der Teufelsseele, Seelengefängnis - Geschoss"] = {
218266,
},
["Conversation - Last Portal Destroyed"] = {
218267,
},
["Sternenruferscheibe"] = {
218269,
},
["Conversation - Skovald Defeated"] = {
218272,
},
["Verdorrten Sternenrufer beschwören"] = {
218276,
},
["Boost 2.0 [Druid|Feral] - Advanced Combat A - Watcher"] = {
218282,
},
["Boost 2.0 [Druid|Feral] - Advanced Combat B - Watcher"] = {
218283,
},
["Conversation - Havi Transform"] = {
218288,
},
["Entsetzten Bürger absichern"] = {
218296,
},
["Flugroute"] = {
218299,
218950,
351457,
},
["Create Shipment - Troop - Shaman - B - Greater Elementals"] = {
218300,
},
["Build Troop - Shaman - Greater Elementals"] = {
218301,
},
["Create Shipment - Troop - Shaman - Geomancers"] = {
218302,
},
["Build Troop - Shaman A - Geomancers"] = {
218303,
},
["Parasitäre Fessel"] = {
218357,
219259,
219278,
},
["Geringer Elementar"] = {
218306,
218307,
218308,
},
["Blendende Klingen"] = {
218309,
},
["Großer Elementar"] = {
218313,
218314,
218315,
},
["Conversation Complete"] = {
218316,
218318,
228511,
},
["Teufelsrunenkanalisierung"] = {
218319,
},
["Ping Celestos"] = {
218320,
},
["The Invasion of Niskara: Step 07 - Teleport to the Fel Hammer"] = {
218323,
},
["In Flammen aufgehen"] = {
218325,
},
["Bekanntmachung an Grell"] = {
218328,
},
["Kill Credit: Shadow Council Information"] = {
218330,
},
["Erdenrufer"] = {
218331,
218332,
218334,
},
["Aszendent"] = {
218339,
218340,
218341,
},
["Parasitäres Fixieren"] = {
218342,
},
["Teufelsfledermausnachrichten"] = {
218347,
},
["Teufelsmagisch gebunden"] = {
218354,
248659,
252624,
},
["Schleier der Nacht"] = {
218351,
457063,
},
["Green Braid Channel 2"] = {
218355,
},
["Legionsschmettern"] = {
218359,
},
["Fragment von Argus"] = {
218361,
218509,
248653,
248655,
},
["The Invasion of Niskara: Step 07 - Malevolence Reply for Teleport TH Private Conversation"] = {
218365,
},
["The Invasion of Niskara: Step 07 - Altruis/Kayn Call for Teleport Private Conversation"] = {
218366,
},
["Fluch des verwachsenen Baums"] = {
218367,
},
["Floß visuell, Fischfass, schattenhaft"] = {
218370,
},
["Alynrus' Angelfloß"] = {
218371,
},
["The Invasion of Niskara: Step 07 - Illidari Teleport Out Visual"] = {
218372,
},
["Artifact Upgrade Transition Test - 1 - Windwalker"] = {
218373,
},
["Artifact Upgrade Transition Test - 2 - Brewmaster"] = {
218374,
},
["Artifact Upgrade Transition Test - 3 - Frost DK"] = {
218376,
},
["Val'sharah - Fall of the Awakened Scene - Wrap Up Event"] = {
218378,
},
["Lurauras Gabe"] = {
218379,
},
["Schamanenklassenhalle nach Silithus"] = {
218380,
},
["Silithus zur Schamanenklassenhalle"] = {
218381,
},
["Rauren, kosmetisch, singen"] = {
218383,
},
["Bissraserei"] = {
218385,
218401,
},
["Ruf des Lichts"] = {
218391,
218392,
},
["Kasernentür"] = {
218393,
},
["Mit Mylra nach Tiefenheim reisen"] = {
218394,
},
["Force Player to Cast Deepholm Fly In Intro Scene"] = {
218395,
},
["Trennender Schuss"] = {
218399,
218417,
},
["Force Player to Cancel Fade to Black"] = {
218400,
},
["Boost 2.0 [Monk|Wind] - Advanced Combat A - Watcher"] = {
218402,
},
["Boost 2.0 [Monk|Wind] - Advanced Combat B - Watcher"] = {
218403,
},
["Panik in den Straßen"] = {
218405,
},
["Leeres Gefäß"] = {
218411,
},
["Essenz kanalisieren"] = {
218414,
},
["Prismadings"] = {
218418,
},
["Conversation: Khadgar Speech"] = {
218421,
},
["Teufelsgeschundener Leichnam"] = {
218423,
229744,
229745,
},
["Kontrolliertes Chaos"] = {
218447,
1276816,
},
["Ysera nach ihrem Verderben"] = {
218440,
},
["Schützender Vortex"] = {
218441,
},
["Flight Intro Complete - Cue Thrall"] = {
218443,
},
["Sänfte anhalten"] = {
218445,
},
["Sprungansturm von der Sänfte"] = {
218446,
},
["Gebändigt"] = {
218452,
294354,
316323,
377613,
},
["Retrieve Chest 04"] = {
218455,
},
["Retrieve Chest 05"] = {
218458,
},
["Retrieve Chest 06"] = {
218460,
},
["Retrieve Chest 07"] = {
218462,
},
["Retrieve Chest 08"] = {
218465,
},
["Retrieve Chest 09"] = {
218468,
},
["Retrieve Chest 10"] = {
218471,
},
["Retrieve Chest 11"] = {
218473,
},
["Retrieve Chest 12"] = {
218475,
},
["Retrieve Chest 13"] = {
218478,
},
["Retrieve Chest 14"] = {
218480,
},
["Retrieve Chest 15"] = {
218482,
},
["Retrieve Chest 16"] = {
218485,
},
["Retrieve Chest 17"] = {
218487,
},
["Retrieve Chest 18"] = {
218489,
},
["Portal: Der Hochberg"] = {
218490,
},
["Bereit zur Interaktion"] = {
218491,
361205,
},
["Kaserne verschwinden lassen"] = {
218493,
},
["Jeremy's LFG Dungeon Teleport"] = {
218495,
},
["Kaserne zerstören"] = {
218496,
227775,
},
["Gefangener Strandläufer"] = {
218497,
},
["Große Sprünge: Teleportation zur Kommandozentrale @ Teufelsseelenbastion"] = {
218499,
},
["Rekursive Schläge"] = {
218502,
218503,
218508,
225736,
225739,
},
["Raubtierhafter Sprung"] = {
218514,
218515,
},
["Legionsabbild"] = {
218517,
},
["Improvisierte Balliste zerstören"] = {
218518,
},
["Ambossschlag"] = {
218524,
408533,
410264,
},
["Geomant"] = {
218525,
218526,
218527,
},
["Out of Bounds Trigger"] = {
218530,
},
["Dark Storm Cosmetic"] = {
218536,
221588,
221600,
},
["Out of Bounds Teleport Cosmetic"] = {
218544,
},
["Jergoshs Gestalt"] = {
218545,
},
["Todesritter - Mograine"] = {
218547,
218550,
},
["Todesritter - Ordensformation"] = {
218548,
},
["Schmetternde Wasser"] = {
218556,
268029,
287521,
287524,
440296,
},
["Seelenhaut"] = {
218565,
218567,
},
["Teufelshaut"] = {
218566,
},
["Verdammnis, verdoppelt"] = {
218571,
218572,
},
["Kanthors letztes Gefecht"] = {
218578,
},
["Blasenbetäubung"] = {
218579,
218582,
},
["Aeosera Rescue Conversation"] = {
218590,
},
["Bat - General Trigger 5 to Passengers"] = {
218591,
},
["Fluch des verwachsenen Baums entfernen"] = {
218593,
},
["Schwere Kette"] = {
218597,
},
["Fledermaussicht"] = {
218598,
},
["Bat - General Trigger 10 to Boss"] = {
218600,
},
["Manasammlerstrahl"] = {
218601,
},
["Zorn der Bärenfells"] = {
218602,
218803,
311736,
},
["Nebel des Risses von Aln"] = {
218606,
},
["Tigerkrallen"] = {
218607,
},
["Schwimmerteleportation"] = {
218611,
225595,
290399,
290401,
},
["Den Dämon füttern"] = {
218612,
},
["Turm zerstört 1"] = {
218618,
224901,
224902,
},
["Turm zerstört 2"] = {
218619,
224903,
224904,
},
["Tak-Taks Drachen beschwören"] = {
218623,
},
["Stage 2 Scene"] = {
218626,
},
["[DND]"] = {
218628,
},
["Rakeesh befehligt Diener"] = {
218634,
},
["Stage 2 Far Sight"] = {
218636,
224983,
},
["Zerstörende Flammen"] = {
218651,
248767,
},
["Scharfschützen"] = {
218646,
218647,
218648,
},
["Lieferung erstellen - Trupp - Jäger - Schützen"] = {
218653,
},
["Trupp aufstellen - Jäger - Schützen"] = {
218655,
},
["Verkohltes Fleisch"] = {
264002,
336639,
336640,
},
["Last, But Not Least: Quest Accept Private Conversation"] = {
218658,
},
["Lieferung erstellen - Trupp - Jäger - Waldläufer"] = {
218661,
},
["Trupp aufstellen - Jäger - Waldläufer"] = {
218662,
},
["Fährtenleser"] = {
218663,
218664,
218665,
371510,
425702,
},
["Waldläufer"] = {
218666,
218667,
218668,
385695,
},
["Verkohlt"] = {
413904,
467454,
},
["Champion: Garona die Halborcin"] = {
218670,
},
["Lavawellen"] = {
218674,
248761,
},
["Champion: Allari die Seelenfresserin"] = {
218681,
},
["Champion: Jace Düsterweber"] = {
218682,
},
["Teufelsstachelausbruch"] = {
218683,
},
["Arkangolem"] = {
218692,
218693,
218694,
},
["Lieferung erstellen - Truppe - Magier - Arkangolems"] = {
218695,
},
["Truppe aufstellen - Magier - Arkangolems"] = {
218696,
},
["Lehrling"] = {
218699,
218700,
218701,
},
["Beschwörer"] = {
218702,
218703,
218704,
},
["Lieferung erstellen - Truppe - Magier - Beschwörer"] = {
218705,
},
["Truppe aufstellen - Magier - Beschwörer"] = {
218706,
},
["Aeosera als Reittier beschwören"] = {
218707,
},
["Gedeckter Tisch"] = {
218708,
},
["Lieferung erstellen - Truppe - Druide - Treants"] = {
218709,
},
["Truppe aufstellen - Druide - Treants"] = {
218710,
},
["Natürliche Lebensweise"] = {
218711,
},
["Aeoseras Aura abbrechen"] = {
218712,
},
["Treant"] = {
218716,
218717,
218718,
},
["Dryade"] = {
218719,
218720,
218721,
},
["Hüter des Hains"] = {
218722,
218723,
218724,
},
["Lieferung erstellen - Truppe - Paladin - Phalanx der Silbernen Hand"] = {
218725,
},
["Truppe aufstellen - Paladin - Phalanx der Silbernen Hand"] = {
218726,
},
["Lieferung erstellen - Truppe - Paladin - Templer der Silbernen Hand"] = {
218727,
},
["Truppe aufstellen - Paladin - Templer der Silbernen Hand"] = {
218728,
},
["Knappe der Silbernen Hand"] = {
218729,
218730,
218731,
},
["Phalanx der Silbernen Hand"] = {
218732,
218733,
218734,
},
["Champion der Silbernen Hand"] = {
218738,
218739,
218740,
},
["Create Shipment - Troop - Warrior - Stormforged Valajar"] = {
218742,
},
["Truppe aufstellen - Krieger - Sturmgeschmiedeter der Valarjar"] = {
218743,
},
["Create Shipment - Troop - Warrior - Valkyra Shieldmaiden"] = {
218744,
},
["I Am the Slayer!: Kill Credit & Send Event to Salute"] = {
218745,
},
["Build Troop - Warrior - Valkyra Shieldmaiden"] = {
218746,
},
["I Am the Slayer!: Private Conversation"] = {
218754,
},
["Nexuskammerausgang"] = {
218764,
},
["Teufelsschmieden"] = {
218770,
218771,
218775,
218776,
218777,
221900,
221901,
221902,
},
["Schriftrollen von Meitre"] = {
218773,
},
["Zum Einsammeln bereit"] = {
218779,
},
["Aspiranten der Valarjar"] = {
218781,
218782,
218783,
},
["Sturmgeschmiedeter der Valarjar"] = {
218784,
218785,
218786,
},
["Schildmaid"] = {
218787,
218788,
218789,
},
["Schildmaid der Valkyra"] = {
218790,
218791,
218792,
},
["Blutschweiß"] = {
218799,
},
["Fiery Visual"] = {
218802,
},
["Elunes Erlösung"] = {
218805,
},
["Ruf der Nacht"] = {
218820,
218821,
220249,
220250,
220251,
},
["_JKL - Pause Idle Animation"] = {
218808,
},
["Terrorfledermaus beschwören"] = {
218810,
218811,
},
["Sturmsprung"] = {
218814,
},
["Reitgroßhirsch der Sturmkuppe"] = {
218815,
},
["Leylinienknoten"] = {
218817,
},
["Dragon Attack Conversation"] = {
218818,
},
["Leyenergie sammeln"] = {
218819,
218830,
},
["Blick der Val'kyr"] = {
218822,
218834,
218835,
218836,
218850,
218877,
},
["Gerichtskampf"] = {
218826,
},
["Leyenergie bereits gesammelt"] = {
218827,
},
["Alle Leylinienknoten aktivieren"] = {
218828,
},
["Force Player to Play Dragon Attack Conversation"] = {
218833,
},
["Alle Leylinienknoten deaktivieren"] = {
218839,
},
["Boost 2.0 [DeathKnight|Unholy] - Advanced Combat A - Watcher"] = {
218840,
},
["Boost 2.0 [DeathKnight|Unholy] - Advanced Combat B - Watcher"] = {
218841,
},
["Illusionen aktivieren"] = {
218843,
218848,
},
["Tür öffnen"] = {
218846,
218863,
218864,
218865,
218867,
218868,
222329,
230980,
286415,
340866,
1257218,
1257219,
},
["Energie voll"] = {
218847,
},
["Needlerock Wrapup Conversation"] = {
218849,
},
["Cosmetic Arrival"] = {
218852,
},
["Boost 2.0 - Player Death Fake"] = {
218854,
},
["Gewitteransturm"] = {
218855,
218856,
218857,
},
["Hellseherei"] = {
218869,
},
["Kill Credit - Objective Complete"] = {
218870,
},
["Hellseherei beenden"] = {
218873,
},
["Chen Sturmbräu"] = {
218874,
218876,
},
["Hellsehen"] = {
218879,
218942,
321374,
1223477,
1230351,
1231326,
},
["Open Door FX"] = {
218881,
},
["Trigger - Monkey King Summon"] = {
218882,
},
["Trigger - Summerpetal Summon"] = {
218883,
},
["Bärenstark"] = {
218890,
},
["Reitkriegsbär der Sturmkuppe"] = {
218891,
},
["Verschlüsselte Nachricht lesen"] = {
218893,
},
["Bodenreittier für PvP-Abenteuer"] = {
218901,
},
["Fokussierte Kriegsanstrengungen"] = {
218904,
},
["Lieferung erstellen - Trupp - Dämonenjäger - Myrmidone der Naga"] = {
218905,
},
["Trupp aufstellen - Dämonenjäger - Myrmidone der Naga"] = {
218906,
},
["Überschwang"] = {
375542,
},
["Lieferung erstellen - Trupp - Dämonenjäger - Zorn der Illidari"] = {
218908,
},
["Trupp aufstellen - Dämonenjäger - Zorn der Illidari"] = {
218909,
},
["Rollfass"] = {
218911,
218920,
1256058,
},
["Krieger der Aschenzungen"] = {
218914,
218915,
218916,
},
["Myrmidone der Naga"] = {
218917,
218918,
218919,
298291,
},
["Adept der Illidari"] = {
218921,
218922,
218923,
},
["Ending Conversation"] = {
218929,
},
["Mächtige Chaosnova"] = {
218930,
219824,
219846,
},
["Klingen des Frosts"] = {
218931,
},
["Zwillingsklingen des Betrügers"] = {
218932,
218933,
218936,
},
["Leystation letzter Strahl"] = {
218935,
},
["Dreschflegel"] = {
218943,
240854,
240862,
},
["Illusorische Falle"] = {
218944,
218948,
223311,
},
["Timirgos initialisieren"] = {
218945,
},
["Timirgos entfernen"] = {
218946,
},
["Warm Up Deepholm Scenario"] = {
218949,
},
["A Time to Reflect Kill Credit"] = {
218952,
},
["Leystationsstrahl hoch"] = {
218957,
},
["Sturmkralle"] = {
218964,
},
["Mylunes Melodie"] = {
218965,
219192,
},
["Ghule erwecken"] = {
218968,
},
["Mylunes Melodie - Kleintiere beschwören"] = {
218976,
},
["Glyphe 'Blutrote Hülle'"] = {
218979,
},
["Fragiles Gemälde"] = {
218986,
},
["Eichenherz, Geräusche des automatischen Angriffs"] = {
218987,
218993,
},
["Glyphe 'Eiskalte Hülle'"] = {
218989,
},
["Flugreittier für PvP-Abenteuer"] = {
218994,
},
["Conversation - D-Block Intro"] = {
218995,
},
["Ghule erwecken - Aura"] = {
219005,
},
["Flammenriss"] = {
219056,
238146,
242983,
243045,
390715,
394832,
423874,
423884,
1280875,
},
["Schafssteckenverwandlung"] = {
219021,
},
["Resolute Rüstung"] = {
219024,
},
["Verwundbare Rüstung"] = {
219025,
},
["Leerensogportal"] = {
219036,
},
["Mütterliche Umarmung"] = {
227351,
},
["Den Wellenskorn nach: Abbrechen"] = {
219050,
228622,
},
["Wall Hook Visual"] = {
219063,
},
["Artilleriefahrzeug nutzen"] = {
219066,
},
["Augenstrahlpirscher beschwören"] = {
219067,
219074,
},
["FEUER!"] = {
219072,
219080,
},
["Drehsalve"] = {
219081,
},
["Mylune's Melody - AoE Critter Check"] = {
219082,
},
["Zur Höhle teleportieren"] = {
219086,
},
["An Land teleportieren"] = {
219089,
},
["Glyphe 'Waldpfad'"] = {
219093,
},
["Kraft erhöhen"] = {
219096,
},
["Feuerkraft verringern"] = {
219097,
},
["Mylune's Melody - AoE Critter Despawn"] = {
219099,
},
["Klingenschild"] = {
219115,
219122,
},
["Cosmetic Portal Visual"] = {
219124,
},
["Artillerieziel"] = {
219127,
},
["Überwältigender Rundumschlag"] = {
219128,
222469,
},
["Artillerieziel entfernen"] = {
219130,
},
["Ansammlung der Anmut"] = {
219136,
},
["Kranich verschlingen"] = {
219137,
},
["Teufelskristall aktivieren"] = {
219144,
},
["Plunderwurf"] = {
219146,
},
["Mal'Dreth anziehen"] = {
219148,
},
["Kobold Scavenger Cosmetic"] = {
219149,
},
["Grimms Maske"] = {
219150,
221071,
},
["Ghule"] = {
219154,
219155,
219156,
},
["Erfolgsverfolger"] = {
219163,
},
["Lieferung erstellen - Truppe - Todesritter - Spuke"] = {
219168,
},
["Truppe aufstellen - Todesritter - Spuke"] = {
219169,
},
["Lieferung erstellen - Truppe - Todesritter - Verheerer der Schwarzen Klinge"] = {
219170,
},
["Truppe aufstellen - Todesritter - Verheerer der Schwarzen Klinge"] = {
219172,
},
["Glyphe 'Alpharudel'"] = {
219183,
},
["Alpharudel"] = {
378745,
378747,
},
["Ritter der Schwarzen Klinge"] = {
219185,
219186,
219187,
},
["Champions der Schwarzen Klinge"] = {
219188,
219189,
219191,
},
["Klauenschmettern"] = {
278371,
456257,
456258,
},
["Glitzerndes Geschoss"] = {
219200,
219204,
219205,
219206,
219207,
277464,
},
["Gewehre halten"] = {
219208,
},
["Smaragdgrüner Sturmangriff"] = {
219210,
219261,
},
["Bewahrer Remulos beschwören"] = {
219211,
},
["Glyphe 'Kleintierverhexung'"] = {
219213,
},
["Velen befehligt die Erwählten des Lichts"] = {
219224,
},
["The Raven's Eye: Chat Emote from Quest Accept Conversation"] = {
219225,
},
["Goldmünze"] = {
219232,
1214649,
},
["Goldmünzenbogen"] = {
219236,
},
["Blutiges Abprallen"] = {
219237,
219239,
219240,
219242,
},
["Geschwärzte Klinge"] = {
219238,
},
["Schattendouble"] = {
219251,
},
["Feld"] = {
219246,
219250,
219262,
251308,
251313,
272134,
272971,
},
["Helmaura"] = {
219273,
},
["Chaosfixierung"] = {
219274,
},
["Linke Schulter"] = {
219276,
},
["Rechte Schulter"] = {
219277,
},
["Aufgerüstet!"] = {
219279,
434522,
},
["Scenario Start Conversation"] = {
219280,
},
["Ziel erreicht"] = {
219295,
225461,
230336,
251307,
},
["Aufgerüsteter Tierführer"] = {
219298,
},
["Diebe"] = {
219300,
219301,
219302,
},
["Banditen der Defias"] = {
219303,
219304,
219305,
},
["Verbissener Ansturm"] = {
219307,
241792,
241793,
},
["Aktualisierung für Velen-Missionsziel"] = {
219309,
},
["Kürzlich Taran Zhu beschworen"] = {
219311,
},
["Helmaurageschoss"] = {
219312,
},
["Lieferung erstellen - Truppe - Schurke - Diebe der Defias"] = {
219313,
},
["Truppe aufstellen - Schurke - Diebe der Defias"] = {
219314,
},
["Linke Schulter Aurageschoss"] = {
219317,
},
["Rechte Schulter Aurageschoss"] = {
219318,
},
["Duellanten"] = {
219319,
219320,
219321,
},
["Piraten"] = {
219322,
219324,
219326,
},
["Lieferung erstellen - Truppe - Schurke - Duellanten"] = {
219330,
},
["Truppe aufstellen - Schurke - Duellanten"] = {
219332,
},
["Schwarzgeld"] = {
219337,
},
["Teleport: Baradinfestung"] = {
219338,
},
["Kugelhöllenfeld"] = {
219342,
},
["7.0 - Class Hall - All - Armaments"] = {
219343,
},
["Knochennager"] = {
219346,
219347,
},
["Mutterinstinkt"] = {
219370,
},
["Die Adler rufen"] = {
219376,
219377,
219380,
},
["Eye of Dalaran Visual"] = {
219391,
},
["Tapferkeit des Kommandanten"] = {
219410,
219565,
219567,
219568,
219634,
219650,
},
["Dimensionszerfetzer"] = {
219415,
457025,
},
["Fausthieb"] = {
219416,
},
["Mal des Bestrafers"] = {
219427,
219428,
219429,
219433,
},
["The Raven's Eye: Private Conversation"] = {
219438,
},
["Pflanzen"] = {
219448,
223210,
223213,
226504,
226505,
268950,
290794,
293884,
319376,
370892,
406701,
430930,
430934,
},
["Explosive Kugel"] = {
219462,
249439,
},
["Splittermaidkanalisierung"] = {
219465,
},
["Eternal Unrest: Ghost Spawn Visual"] = {
219473,
},
["Straßenkehrer"] = {
219475,
219477,
219482,
219483,
219496,
},
["Winterhauchwegwerfkleidung"] = {
219485,
222368,
},
["Illusionen explodieren, Gebietsauslöser"] = {
219489,
},
["Illusionäre Selbstsprengung"] = {
219491,
},
["Cosmetic Exit"] = {
219499,
},
["Cosmetic Arrival No Portal"] = {
219500,
},
["Deepholm Fly-In - Cancel Scene"] = {
219501,
},
["Versammlung der Traumweber: Abbrechen"] = {
219508,
},
["Glyphe 'Knisternder Ochsenblitz'"] = {
219510,
},
["Artifact Upgrade Transition Test - 4 - Arms Warrior"] = {
219516,
},
["Rakeesh reagiert auf Portale"] = {
219517,
219667,
},
["Wichteln ist wichtig"] = {
219519,
},
["Dämonenversklavten Zornfürsten beschwören"] = {
219541,
219576,
},
["Giftige Krallen"] = {
255754,
},
["Arluins Begrüßung, Phase"] = {
219526,
},
["Lichtsäule"] = {
219538,
},
["Alptraumklumpen werfen"] = {
219539,
219545,
219566,
},
["Arluin Abschlussdialog"] = {
219543,
},
["Arluin Startdialog"] = {
219547,
},
["Niskara - Odyn - Sprechender Kopf 01"] = {
219550,
},
["Conversation - Aegis Turn-In"] = {
219552,
},
["Quälendes Gestrüpp"] = {
219554,
219579,
},
["Glyphe 'Yu'lons Anmut'"] = {
219557,
},
["Yu'lons Anmut"] = {
414131,
},
["Suche nach Timirgos"] = {
219564,
},
["Plunder werfen"] = {
219569,
223179,
241914,
294035,
294298,
337354,
432540,
440551,
1291933,
1291934,
1291935,
1306014,
1306127,
1306137,
1306145,
},
["Attrappenaura für Abbild von Mimiron"] = {
219570,
},
["Schattensabber"] = {
219577,
},
["Der da gehört mir!"] = {
219578,
219590,
219637,
219640,
219652,
},
["Ewige Unruhe: Seelengeschoss 02"] = {
219581,
},
["Ewige Unruhe: Seelengeschoss 01"] = {
219582,
},
["Legion Invader Spawn Visual (Crash to Ground)"] = {
219584,
},
["Effekt des versengten Troggs"] = {
219587,
},
["Fundamentaler Kollaps"] = {
219591,
219600,
},
["Mimironquests freischalten"] = {
219599,
},
["Schneepflug"] = {
219601,
219602,
219610,
219612,
219625,
},
["Valarjar Dungeon Boss Reputation"] = {
219605,
},
["Troggs versengen"] = {
219606,
},
["Highmountain Tribe Dungeon Boss Reputation"] = {
219607,
},
["Wardens Dungeon Boss Reputation"] = {
219609,
},
["Leyinfusion"] = {
219611,
219836,
},
["Raxnäheaura"] = {
219613,
},
["Außer Kontrolle!"] = {
219614,
219623,
219628,
219629,
},
["Boost 2.0 [All] - On Talk to Paragon"] = {
219615,
},
["Lieferung erstellen - Trupp - Hexenmeister - Wichtel - Wichtel, Einweisung"] = {
219621,
},
["Experimenteller Trank"] = {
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
["Die Lunte entzünden"] = {
268412,
428464,
441545,
},
["KA-0S-Raketen"] = {
219838,
},
["Untergang!"] = {
219642,
},
["UUUUUNTERGAAAAANG!!!!!"] = {
219649,
},
["Ulduar Final Boss Conversation"] = {
219658,
},
["Teile geben"] = {
219662,
},
["Heroische Waffen"] = {
219663,
222351,
},
["Essenztauscher geben"] = {
219664,
},
["Gebändigte Verderbnis"] = {
219665,
},
["Sprengladung anbringen"] = {
219666,
338866,
},
["Addie Zischmoor"] = {
219671,
},
["Kristallzustand"] = {
219672,
},
["Glyphe 'Blendgranate'"] = {
219678,
},
["Augenaura abbrechen"] = {
219684,
},
["Cosmetic Nightborne Small Arcane Bomb"] = {
219685,
},
["Alptraumkristall beschwören"] = {
219695,
},
["Eredar Sorcerer Vehicle Visual"] = {
219696,
},
["Emmarels Beschuss"] = {
219699,
},
["Emmarel Schattenwächter beschwören"] = {
219700,
},
["Deciphering the Letter: Client-Side Scene"] = {
219701,
},
["Schwestern beschwören"] = {
219703,
219704,
},
["Dämonisches Portal nach Dalaran"] = {
219705,
221318,
},
["Conversation - End Scenario"] = {
219706,
219927,
},
["Legion Invader Spawn Visual (Sisters)"] = {
219709,
},
["Abgabe eines verwitterten Artefakts"] = {
219710,
},
["Verdunkelte Erde"] = {
219717,
},
["Griff des Horrors"] = {
219719,
219720,
},
["Ein wenig Lauscherei"] = {
219722,
},
["Kampagne: Einweisung - Trupps aufgestellt"] = {
219728,
},
["Trupp aufstellen - Hexenmeister - Wichtel, Einweisung"] = {
219732,
},
["Ansturm der Natur"] = {
219733,
219734,
},
["Lieferung erstellen - Truppe - Schamane - B - Geringe Elementare, Einweisung"] = {
219743,
},
["Glyphe 'Manaberührte Seelen'"] = {
219744,
},
["Truppe aufstellen - Schamane - Geringe Elementare, Einweisung"] = {
219745,
},
["Conversation: Helcular"] = {
219747,
219749,
219750,
219751,
219752,
219753,
219754,
219755,
220299,
220300,
220301,
220302,
220303,
220305,
220307,
220309,
220310,
220311,
220312,
220313,
220314,
220315,
220316,
220317,
},
["Anhängerin: Calia Menethil"] = {
219756,
},
["Anhängerin: Hohepriesterin Ishanah"] = {
219757,
},
["Anhänger: Zabra Hexx"] = {
219758,
},
["Anhängerin: Yalia Weisenwisper"] = {
219759,
},
["Anhänger: Lichtbrut"] = {
219761,
},
["Anhängerin: Mariella Ward"] = {
219762,
},
["Anhängerin: Natalie Seline"] = {
219763,
},
["Anhänger: Alonsus Faol"] = {
219764,
},
["Lieferung erstellen - Truppe - Mönch - Niuzao - Ochseninitianden"] = {
219765,
},
["Truppe aufstellen - Schüler von Niuzao - Ochseninitianden, Einweisung"] = {
219766,
},
["Talwandler-Gespräch 2"] = {
219768,
},
["Talwandler-Gespräch 3"] = {
219769,
},
["Talwandler-Gespräch 4"] = {
219770,
},
["Talwandler-Gespräch 1"] = {
219771,
},
["Lieferung erstellen - Truppe - Krieger - Streiter der Valarjar, Einweisung"] = {
219776,
},
["Truppe aufstellen - Krieger - Streiter der Valarjar, Einweisung"] = {
219777,
},
["Talwandler beschwören"] = {
219778,
},
["Marsch der Verdammten"] = {
280011,
280143,
280149,
363116,
363133,
1316728,
1316797,
},
["Immunität gegen den Marsch der Verdammten"] = {
219780,
},
["Lieferung erstellen - Truppe - Schurke - Banditen, Einweisung"] = {
219781,
},
["Truppe aufstellen - Schurke - Banditen, Einweisung"] = {
219782,
},
["Lieferung erstellen - Truppe - Paladin - Knappen der Silbernen Hand, Einweisung"] = {
219783,
},
["Truppe aufstellen - Paladin - Knappen der Silbernen Hand, Einweisung"] = {
219784,
},
["Lieferung erstellen - Truppe - Magier - Wasserelementare, Einweisung"] = {
219787,
},
["Truppe aufstellen - Magier - Wasserelementare, Einweisung"] = {
219789,
},
["Lieferung erstellen - Trupp - Jäger - Bogenschützen, Einweisung"] = {
219790,
},
["Trupp aufstellen - Jäger - Bogenschützen, Einweisung"] = {
219791,
},
["Lieferung erstellen - Truppe - Druide - Treants, Einweisung"] = {
219792,
},
["Truppe aufstellen - Druide - Treants, Einweisung"] = {
219793,
},
["Schattenflug"] = {
219794,
219795,
},
["Lieferung erstellen - Trupp - Dämonenjäger - Krieger der Aschenzungen, Einweisung"] = {
219796,
},
["Trupp aufstellen - Dämonenjäger - Krieger der Aschenzungen, Einweisung"] = {
219797,
},
["Lieferung erstellen - Truppe - Todesritter - Ghule, Einweisung"] = {
219801,
},
["Truppe aufstellen - Todesritter - Ghule, Einweisung"] = {
219802,
},
["Grabstein"] = {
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
["Leysteine absorbieren"] = {
219813,
},
["Bombe mit kurzer Lunte"] = {
219817,
219997,
220000,
},
["Bootsbereichauslöser"] = {
219822,
},
["Cosmetic Nightborne Large Arcane Bomb"] = {
219825,
},
["Ich bin auf einem Boot!"] = {
219828,
},
["Warlock Scepter Scene"] = {
219829,
},
["Aufstieg des geläuterten Geists"] = {
219857,
},
["Aufwertungen"] = {
219866,
281376,
},
["Opfer finden"] = {
219867,
},
["Opfer gefunden"] = {
219868,
},
["Kill Credit: Listened to Gul'dan"] = {
219870,
},
["Zum Opfer springen"] = {
219872,
},
["Aura der Andacht"] = {
219873,
},
["Flug zum Finale"] = {
219877,
219917,
},
["Akolyth"] = {
219878,
219879,
219880,
},
["Traumsamen pflanzen"] = {
219881,
},
["Paragon"] = {
219882,
219883,
219884,
},
["Lieferung erstellen - Truppe - Priester - Paragons"] = {
219886,
},
["Truppe aufstellen - Priester - Paragons"] = {
219887,
},
["Lieferung erstellen - Truppe - Priester - Akolythen, Einweisung"] = {
219888,
},
["Truppe aufstellen - Priester - Akolythen, Einweisung"] = {
219889,
},
["Zelot"] = {
219896,
219897,
219898,
},
["Dunkler Zelot"] = {
219899,
219900,
219901,
},
["Lieferung erstellen - Truppe - Priester - Dunkle Zeloten"] = {
219903,
},
["Truppe aufstellen - Priester - Dunkle Zeloten"] = {
219905,
},
["Aura der Entweihung"] = {
219909,
},
["[DND] Leave"] = {
219912,
223913,
272703,
272781,
},
["Abandon Quest - Dest Warlock - Ritual Ruination"] = {
219918,
219919,
},
["Überlastung der Portale"] = {
219920,
219923,
},
["Gemüse werfen"] = {
219921,
},
["Gemüse werfen Fahrzeug"] = {
219922,
},
["Gemüseeinschlag"] = {
219924,
},
["Spritzender Eintopf"] = {
219925,
},
["Gemüse halten"] = {
219928,
},
["Gemüse halten abbrechen"] = {
219931,
},
["Krabben werfen Fahrzeug"] = {
219933,
},
["Krabbe werfen"] = {
219935,
},
["Krabbeneinschlag"] = {
219936,
},
["Krabbe halten"] = {
219937,
},
["Krabbe halten abbrechen"] = {
219938,
},
["Talwandler-Gespräch 5"] = {
219942,
},
["Getreide werfen Fahrzeug"] = {
219945,
},
["Herzhaftes Getreide werfen"] = {
219946,
},
["Getreideeinschlag"] = {
219947,
},
["Getreide halten"] = {
219948,
252563,
},
["Getreide halten abbrechen"] = {
219949,
},
["Beschwörung aufrechterhalten: Talwandler"] = {
219953,
},
["Ping Valewalker 1"] = {
219954,
},
["Ysera Malfurion Conversation"] = {
219955,
},
["Ping Valewalker 2"] = {
219956,
},
["Ressourcen gewähren"] = {
219962,
},
["Gebrochener Verstand"] = {
219963,
},
["Quest starten: Mutter Ozram"] = {
219969,
},
["Artefaktwissensforschung"] = {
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
["Verkohltes Medaillon aufzehren"] = {
219977,
},
["Teufelspyroschlag"] = {
219980,
},
["Wirken erzwingen: Teufelspyroschlag"] = {
219981,
},
["Elender Krallenhieb"] = {
219987,
},
["Kanonier Dargal beschwören"] = {
219989,
220009,
228199,
},
["Kommandant Jarod Schattensang beschwören"] = {
219993,
219994,
220055,
220056,
226685,
226686,
},
["Cosmetic Cannibalize"] = {
219996,
},
["Chronistin"] = {
219998,
},
["Statische Feldfallen platzieren"] = {
220002,
220003,
},
["Arkanabstimmung"] = {
220004,
},
["Frostabstimmung"] = {
220007,
411649,
},
["Magische Blase"] = {
220014,
},
["Nullmagiebarriere"] = {
220015,
},
["Schwebende Flugblase"] = {
220019,
228185,
},
["Iadreth Ping - In Combat"] = {
220020,
},
["Bankett der Schattenseite"] = {
220025,
},
["Die Magie des Flugs"] = {
220023,
},
["'Jace beschworen' abbrechen"] = {
220028,
},
["Explosion (Langstrecke)"] = {
220029,
},
["Explosion (Mittelstrecke)"] = {
220030,
},
["Explosion (Kurzstrecke)"] = {
220031,
},
["Iadreth Ping - Banter"] = {
220033,
},
["Arkanes Artefakt bergen"] = {
220034,
},
["Arkanes Artefakt"] = {
220035,
},
["Ziege frisst"] = {
220036,
},
["Conversation: Communication Orbs"] = {
220038,
},
["Barriere wiederherstellen"] = {
220039,
},
["Strombarriere"] = {
220041,
},
["Drogbar Fishing Vendor Cosmetic"] = {
220042,
},
["Barrierenauren entfernen"] = {
220054,
},
["Jarod und Reittier beschwören"] = {
220057,
},
["Abbild von Khadgar"] = {
220061,
},
["Verstärkte Illusion"] = {
220063,
},
["Artefaktherzschlag am Verwitterten Strand"] = {
220068,
},
["Verwittertes Artefakt"] = {
220069,
},
["Die Statue erwacht"] = {
220072,
},
["Leerenschleim"] = {
1246983,
},
["Ping Boros"] = {
220077,
},
["Zauberbrechen"] = {
220081,
},
["Donnerhallen"] = {
358638,
},
["Conversation - Rogers Walk"] = {
220090,
220091,
},
["Frostermächtigung"] = {
220092,
},
["Feuerermächtigung"] = {
220093,
},
["Mehrfachschussdeckung"] = {
220096,
},
["Emmarel Shadewarden AoE Dummy"] = {
220099,
},
["Rattenhengstharnisch"] = {
220124,
220218,
},
["Erzmagierin Moderas Unterstützung"] = {
220126,
},
["Knisterndes Sturmgewitter"] = {
220130,
},
["Zünder"] = {
220131,
},
["Ereignis - Dragoner salutieren"] = {
220142,
},
["Spiralschlitzen"] = {
220148,
},
["Eine brennende Ablenkung: Spengstofftimer"] = {
220149,
},
["Schallwelle"] = {
220150,
220152,
220154,
220155,
220157,
229221,
231710,
300628,
},
["Kreischender Sprung"] = {
220163,
220167,
},
["Champion: Valeera Sanguinar"] = {
220172,
},
["Kreuzverschiebung"] = {
220175,
},
["Bedeckung der Schatten"] = {
220180,
},
["Flitzer beschwören"] = {
220182,
},
["Nobundos Hilferuf"] = {
220183,
},
["Losloslos!"] = {
220185,
322447,
},
["Nythendra Zielaura"] = {
220189,
},
["Kreuzschlitzen"] = {
220204,
},
["Arktisches Schmettern"] = {
220199,
},
["Parachute Pack Visual"] = {
220202,
},
["Nobundointeraktion"] = {
220206,
},
["Zurückspulen"] = {
421554,
436146,
436147,
436149,
442583,
},
["Rattenhengstharnische"] = {
220208,
},
["Bedrohungsstärkung"] = {
220209,
1283720,
},
["Heir Kill Credit W/Validator"] = {
220223,
},
["Heir Kill Credit - Force Cast"] = {
220224,
},
["Glyphe 'Teufelsschwingen'"] = {
220225,
220228,
},
["Teufelsschwingen"] = {
231981,
},
["Glyphe 'Teufelsfeinde'"] = {
220240,
},
["Glyphe 'Schattenfeinde'"] = {
220244,
},
["Play Scene: Cenarius Lost"] = {
220254,
},
["Nightmare Dissolve - Cenarius Scene"] = {
220270,
},
["Conversation - Sylvanas Walk"] = {
220271,
220290,
},
["A Burning Distraction: Client-Side Scene"] = {
220272,
227076,
},
["Sylvanas spricht"] = {
220274,
},
["Sylvanas spricht nicht mehr"] = {
220275,
},
["Strandgutpirscher beschwören"] = {
220277,
},
["Glyphe 'Brandeilig'"] = {
220279,
},
["Jeder-gegen-Jeden-PvP"] = {
220282,
},
["Rogue Sprint Drop Smoke Periodic"] = {
220284,
},
["Fraktionstreiber"] = {
220286,
},
["Murlocgedankenkontrolle"] = {
220292,
},
["Yalia retten"] = {
220294,
},
["Strandgut"] = {
220295,
},
["Ereignis - Segelriss redet"] = {
220296,
},
["Xuen Ruins Intro Conversation 01"] = {
220319,
},
["Xuen Ruins Intro Conversation 02"] = {
220320,
},
["Xuen Ruins Intro Conversation 03"] = {
220321,
},
["Xuen Ruins Intro Conversation 04"] = {
220322,
},
["Xuen Ruins Intro Conversation 05"] = {
220323,
},
["Käfig zernagen"] = {
220326,
},
["Herabstürzende Krallen"] = {
220332,
220333,
220336,
},
["Teufelsenergiebarrierenaura"] = {
220334,
220353,
},
["Bonusziele zurücksetzen"] = {
220345,
220466,
375900,
},
["Gezackte Trümmer"] = {
220352,
},
["Skarns Tod"] = {
220355,
},
["Mal des Kranichs"] = {
220357,
228287,
},
["Wirbelschläge"] = {
220358,
},
["Der gefangene Meisterspion: Taoshi beschwören"] = {
220359,
},
["Taoshi"] = {
220360,
},
["AI Cast - Cursed Coins"] = {
220363,
},
["Fluch des Höllenschlunds"] = {
220366,
},
["Doppelklaue"] = {
220372,
220376,
1271635,
1271636,
1271657,
},
["Bringgut kosmetisch"] = {
220373,
},
["Dämonisches Portal zu Krasus' Landeplatz"] = {
220374,
},
["Bonusziele auf 0 zurücksetzen"] = {
220375,
},
["Anwachsende Brut"] = {
220377,
220386,
220416,
},
["7.0 - Class Hall - All - Seal of Fate"] = {
220380,
},
["Bringgut kosmetischer Radius"] = {
220382,
},
["Wogenden Knochenschleim beschwören"] = {
220385,
},
["Kalec trifft ein"] = {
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
["Ruf des Kapitäns"] = {
220399,
220400,
220401,
220402,
220406,
},
["Strom der Verderbnis"] = {
220403,
},
["Verkatert"] = {
220404,
},
["Puzzlebox"] = {
220407,
},
["Der gefangene Meisterspion: 'Verschwinden'-Abklingzeit bereinigen"] = {
220408,
},
["Helyas Segen"] = {
220409,
220411,
220414,
277062,
277063,
356892,
},
["Puzzelt"] = {
220410,
},
["Bolawerfer reiten"] = {
220413,
},
["Spaltende Klauen"] = {
220418,
},
["Questbeginn"] = {
220423,
400524,
},
["Boost 2.0 - Healer - Cleanse Infantry Special"] = {
220424,
},
["Boost 2.0 - Cleanse Me"] = {
220425,
},
["Klauenhämmern"] = {
220426,
},
["Besatzung inspirieren"] = {
220428,
220431,
},
["Beschwörungsschlüssel aktivieren"] = {
220430,
},
["Seltenen Dämon beschwören"] = {
220432,
},
["Magierringnetzwerk"] = {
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
["Schädelbrechende Prügel"] = {
220436,
},
["Wegspülen"] = {
220437,
227790,
289550,
289551,
289553,
},
["Welle der Schatten"] = {
245083,
329845,
},
["Kristallines Schrapnell"] = {
220445,
220523,
},
["Kill Credit: Velen's Vision"] = {
220446,
},
["Interrogation Ping Aura"] = {
220448,
},
["Anpassen"] = {
220454,
264702,
274073,
274075,
274076,
274079,
},
["Velens Vision"] = {
220461,
},
["Licht erwecken"] = {
220473,
220898,
220905,
},
["Beulenrücken"] = {
220475,
220476,
220477,
},
["Warm Up Tiger Temple Scenario"] = {
220479,
},
["Todesstreitross der Schwarzen Klinge"] = {
220480,
},
["Destabilisierte Kugel"] = {
220482,
220498,
220502,
},
["Nazgrims Todesstreitross"] = {
220484,
},
["Pissed Off Dragon"] = {
220486,
},
["Trollbanns Todesstreitross"] = {
220488,
},
["Weißsträhnes Todesstreitross"] = {
220489,
},
["Mograines Todesstreitross"] = {
220491,
},
["Happy Dragon"] = {
220496,
},
["Nobundos letztes Gefecht gescheitert"] = {
220503,
},
["Streitross der Silbernen Hand"] = {
220504,
220507,
281296,
},
["Kodo der Silbernen Hand"] = {
220505,
},
["Elekk der Silbernen Hand"] = {
220506,
},
["Bluttotemsatteldecke"] = {
233046,
},
["Zerschlagener mit geringer Gesundheit"] = {
220512,
220573,
},
["Krosus (Winterhauch)"] = {
220518,
290339,
290341,
290342,
290343,
290345,
290349,
290443,
},
["Rogers spricht"] = {
220527,
},
["Auf einen Kampf aus: Teufelsstrahl"] = {
220528,
},
["Ziel getroffen"] = {
220529,
220531,
},
["Biss des Doppelfangzahns"] = {
220530,
},
["Senken"] = {
220532,
224433,
},
["Unersättlicher Biss"] = {
220534,
},
["Mixturen animieren"] = {
220535,
},
["Rogers spricht stopp"] = {
220536,
},
["Gebräupfütze erschaffen"] = {
220537,
},
["Gebräuelementar beschwören"] = {
220544,
},
["Insatiable Bristlefur Cosmetic"] = {
220546,
},
["Druid Root - Ground"] = {
220554,
},
["Manasäbler reiten"] = {
220556,
225401,
},
["Druid Root - Flying Target"] = {
220557,
},
["Eis beschwören"] = {
220571,
251562,
},
["Heilerblick für niedrige Gesundheit"] = {
220574,
},
["Schattenfall"] = {
220575,
220576,
220578,
1231378,
1231379,
},
["Cosmetic Use Standing"] = {
220577,
},
["Cosmetic Kneel Down to Stand Up"] = {
220579,
},
["Dominanz beweisen"] = {
220580,
},
["Splitterblitz"] = {
220583,
},
["Fauliges Geschoss"] = {
243463,
},
["Auf einen Kampf aus: Teleportation zum Ausgang der Kanalisation"] = {
220588,
},
["Für Ben"] = {
220589,
},
["Speak Timer 01"] = {
220590,
},
["Speak Timer 02"] = {
220591,
},
["Puzzlebox öffnen"] = {
220592,
},
["Versteckte Vorlage freischalten - Schurke, Kampf"] = {
220593,
},
["Su'esh beschwören"] = {
220595,
220614,
},
["Pre-Launch - Funeral - Stormwind - Fly 3"] = {
220598,
},
["Giftausstoß"] = {
220606,
220608,
220613,
},
["Geisterwachtphase laden"] = {
220619,
},
["Paladinhammer"] = {
220620,
},
["Instantly Despawn Personal Phase - Hunter"] = {
220621,
},
["Verrottungsschlag"] = {
313213,
330697,
373912,
373915,
373917,
},
["Dämon verschlingen"] = {
220624,
221254,
},
["Sterndeuter Etraeus"] = {
220629,
220630,
},
["Steinerner Schild"] = {
220631,
},
["Aluriel die Zauberklinge"] = {
220633,
220634,
},
["Wächterstampfen"] = {
220635,
},
["Ausrottungsstrahl"] = {
220641,
},
["Deckung für Schneefeders Sturmangriff"] = {
220643,
},
["Selbst für immer betäuben - Betäubungsemote"] = {
220649,
},
["Strahlpirscher beschwören"] = {
220654,
},
["Ping Guardian"] = {
220659,
},
["Rauchpulver"] = {
257793,
},
["Kalecgos' Wut"] = {
220680,
220906,
},
["Aparter Adliger"] = {
220697,
},
["Valeeras taktischer Trank"] = {
220698,
},
["Taoshis eiliges Elixier"] = {
220700,
},
["Tobendes Rasen"] = {
220702,
220725,
287510,
},
["Tess' bewegliches Bräu"] = {
220711,
},
["Jorachs Kampfmixtur"] = {
220714,
},
["Garonas geschicktes Gemisch"] = {
220722,
},
["Brennender Speichel"] = {
220728,
237056,
},
["Tethys' endloser Energietrank"] = {
220730,
},
["Versteckte Vorlage freischalten - Todesritter, Blut"] = {
220737,
},
["Versteckte Vorlage freischalten - Todesritter, Frost"] = {
220740,
},
["Versteckte Vorlage freischalten - Todesritter, Unheilig"] = {
220742,
},
["Versteckte Vorlage freischalten - Dämonenjäger, Verwüstung"] = {
220744,
},
["Versteckte Vorlage freischalten - Dämonenjäger, Rache"] = {
220745,
},
["Versteckte Vorlage freischalten - Druide, Gleichgewicht"] = {
220747,
},
["Versteckte Vorlage freischalten - Druide, Wildheit"] = {
220748,
},
["Versteckte Vorlage freischalten - Druide, Wächter"] = {
220749,
},
["Versteckte Vorlage freischalten - Druide, Wiederherstellung"] = {
220750,
},
["Versteckte Vorlage freischalten - Jäger, Tierherrschaft"] = {
220751,
},
["Versteckte Vorlage freischalten - Jäger, Treffsicherheit"] = {
220752,
},
["Versteckte Vorlage freischalten - Jäger, Überlebenskunst"] = {
220753,
},
["Versteckte Vorlage freischalten - Magier, Arkan"] = {
220754,
},
["Versteckte Vorlage freischalten - Magier, Feuer"] = {
220755,
},
["Versteckte Vorlage freischalten - Magier, Frost"] = {
220756,
},
["Versteckte Vorlage freischalten - Mönch, Braumeister"] = {
220757,
},
["Versteckte Vorlage freischalten - Mönch, Nebelwirker"] = {
220758,
},
["Versteckte Vorlage freischalten - Mönch, Windläufer"] = {
220759,
},
["Versteckte Vorlage freischalten - Paladin, Heilig"] = {
220760,
},
["Versteckte Vorlage freischalten - Paladin, Schutz"] = {
220761,
},
["Versteckte Vorlage freischalten - Paladin, Vergeltung"] = {
220762,
},
["Heroischer Zusatzgegnerspawn"] = {
220763,
220788,
},
["Hakenseil"] = {
220764,
220769,
220772,
220775,
},
["Versteckte Vorlage freischalten - Priester, Disziplin"] = {
220766,
},
["Versteckte Vorlage freischalten - Priester, Heilig"] = {
220768,
},
["Versteckte Vorlage freischalten - Priester, Schatten"] = {
220770,
},
["Versteckte Vorlage freischalten - Schurke, Meucheln"] = {
220771,
},
["Versteckte Vorlage freischalten - Schurke, Täuschung"] = {
220773,
},
["Versteckte Vorlage freischalten - Schamane, Elementar"] = {
220774,
},
["Versteckte Vorlage freischalten - Schamane, Verstärkung"] = {
220776,
},
["Versteckte Vorlage freischalten - Schamane, Wiederherstellung"] = {
220777,
},
["Versteckte Vorlage freischalten - Hexenmeister, Gebrechen"] = {
220778,
},
["Versteckte Vorlage freischalten - Hexenmeister, Dämonologie"] = {
220779,
},
["Versteckte Vorlage freischalten - Hexenmeister, Zerstörung"] = {
220780,
},
["Versteckte Vorlage freischalten - Krieger, Waffen"] = {
220781,
},
["Versteckte Vorlage freischalten - Krieger, Furor"] = {
220782,
},
["Versteckte Vorlage freischalten - Krieger, Schutz"] = {
220783,
},
["Gestohlener Foliant der Artefaktüberlieferung"] = {
220784,
},
["Doppelzermalmen"] = {
220786,
1267082,
},
["Teleport: Der Teufelsfeuervorstoß"] = {
220787,
},
["Segen des Adlergeists aktiviert"] = {
220789,
},
["7.0 World Quests - Launch Faction Quest Unlock"] = {
220790,
},
["Kill Credit: Eagle Blessing"] = {
220791,
},
["Wacht des Lichts"] = {
220792,
220887,
},
["Decal für 'Gesegneter Boden' beschwören"] = {
220793,
},
["Aponi beschwören"] = {
220794,
},
["Emmarel Shadewarden Snowfeather AoE Dummy"] = {
220796,
},
["Krosus - Haustierhüter"] = {
220799,
220802,
220848,
222702,
},
["Der Auserwählte"] = {
220803,
220807,
220839,
220840,
},
["Eisige Hand"] = {
220817,
},
["Glyphe 'Erschreckende Metamorphose'"] = {
220831,
},
["Wacht"] = {
220842,
220843,
},
["Talixae Flammenkranz (Winterhauch)"] = {
220861,
},
["König Klafterbart (Winterhauch)"] = {
220862,
},
["Verdächtiger Kasten"] = {
220865,
},
["Geistgestalt verlassen"] = {
220869,
},
["Geisterschwingengestalt beschwören"] = {
220870,
220900,
226290,
},
["Illysanna Rabenkrone (Winterhauch)"] = {
220873,
},
["Irrwisch des Lichts"] = {
220880,
},
["Licht entfesseln"] = {
220881,
},
["Sylvanas Attack Conversation - Intro 03"] = {
220884,
},
["Sylvanas Attack Conversation - Outro 02"] = {
220885,
},
["Sylvanas Attack Conversation - Outro 03"] = {
220886,
},
["Greymane Attack Conversation - Intro 03"] = {
220888,
},
["Greymane Attack Conversation - Outro 03"] = {
220889,
},
["Teleport + Apply Illusion"] = {
220891,
},
["Zur Taverne teleportieren"] = {
220892,
},
["Vorbereitung auf Beschaffungsszenario für Überlebensjäger"] = {
220899,
},
["Guardian Stomp Cosmetic Sound"] = {
220902,
},
["Donneraan spawnen"] = {
220904,
},
["Donneraan despawnen"] = {
220909,
},
["Monstrosität ausbrüten"] = {
220921,
},
["Tierbegleiter"] = {
220923,
267116,
},
["Tierbegleiter - Misha"] = {
220927,
},
["Tierbegleiter - Leokk"] = {
220929,
},
["Informationen der Legion"] = {
220935,
},
["Dolche bestreichen"] = {
220940,
},
["Conversation: Save Arator"] = {
220960,
},
["Conversation: Save Delas"] = {
220962,
},
["Versteinerte Gelenke"] = {
220969,
},
["Insekt beschwören"] = {
220978,
},
["Teufelsauswurf"] = {
220979,
},
["Runde 1, Kampf!: Hecktiefs Wächteraura"] = {
220988,
},
["Entscheidende Stimme"] = {
220991,
220992,
},
["Arkanist Shal'iman - Stufe 3"] = {
220993,
},
["Arkavellus - Stufe 3"] = {
220994,
},
["Brogozog - Stufe 3"] = {
220995,
},
["Hauptmann Volo'ren - Stufe 3"] = {
220996,
},
["Verdammnislord Kazrok - Stufe 3"] = {
220997,
},
["Höllenbestienfürst - Stufe 3"] = {
220998,
},
["Inquisitor Tivos - Stufe 3"] = {
220999,
},
["Normantis der Entthronte - Stufe 3"] = {
221000,
},
["Syphonus - Stufe 3"] = {
221001,
},
["Vorthax - Stufe 3"] = {
221002,
},
["Kriegshetzer Mox'na - Stufe 3"] = {
221003,
},
["Bodash der Hamsterer - Stufe 3"] = {
221004,
},
["Verschlingende Finsternis - Stufe 3"] = {
221005,
},
["Gurbog der Klopper - Stufe 3"] = {
221006,
},
["Shara Teufelshauch - Stufe 3"] = {
221007,
},
["Egyl der Ausdauernde - Stufe 3"] = {
221008,
},
["Fathnyr - Stufe 3"] = {
221009,
},
["Glimar Eisenfaust - Stufe 3"] = {
221010,
},
["Hannval der Schlächter - Stufe 3"] = {
221011,
},
["Isel der Hammer - Stufe 3"] = {
221012,
},
["Der Namenlose König - Stufe 3"] = {
221013,
},
["Than Irglov - Stufe 3"] = {
221014,
},
["Tiptog der Verlorene - Stufe 3"] = {
221015,
},
["Urgev der Schinder - Stufe 3"] = {
221016,
},
["Brutmutter Shu'malis - Stufe 3"] = {
221017,
},
["Cyrilline - Stufe 3"] = {
221018,
},
["Sanaar - Stufe 3"] = {
221019,
},
["Vis'ileth - Stufe 3"] = {
221020,
},
["Kiranys Abendwisper - Stufe 3"] = {
221021,
},
["Perrexx - Stufe 3"] = {
221022,
},
["Skul'vrax - Stufe 3"] = {
221023,
},
["Theryssia - Stufe 3"] = {
221024,
},
["Thondrax - Stufe 3"] = {
221025,
},
["Schildhandhaken"] = {
221026,
},
["Instabiler Verfall"] = {
221030,
},
["Straßensau Ult"] = {
221031,
},
["Eitriger Schwarm"] = {
221035,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 01"] = {
221037,
},
["Straßensauhakenmal"] = {
221038,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 02"] = {
221039,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 03"] = {
221040,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 04"] = {
221041,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 05"] = {
221042,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 06"] = {
221044,
},
["7.0 Raid Nightmare Bonus Roll Loot - Boss 07"] = {
221045,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 01"] = {
221046,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 02"] = {
221047,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 03"] = {
221048,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 04"] = {
221049,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 05"] = {
221050,
},
["Greifhakensprung"] = {
221051,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 06"] = {
221052,
},
["7.0 Raid Nightmare - Bonus Roll Prompt - Boss 07"] = {
221053,
},
["Straßensauhaken beschwören"] = {
221054,
},
["Straßensauhakenzug"] = {
221055,
},
["Straßensauhakenkette"] = {
221056,
221060,
},
["Straßensauhakenkraft"] = {
221058,
},
["Straßensauhaken umgekehrt"] = {
221061,
},
["Hammerschmettern"] = {
221069,
266933,
266962,
272188,
},
["Schildschutz"] = {
221070,
},
["Grimms Schuss"] = {
221075,
},
["Schusswaffen fallenlassen"] = {
221082,
221083,
221084,
},
["Cosmetic - Human Male Kneeling + Spyglass"] = {
221085,
},
["Cosmetic Eat Cake"] = {
221086,
},
["Im Schutz der Dunkelheit: Teleportation nach Sturmwind"] = {
221088,
},
["Cosmetic Drink Wine"] = {
221091,
},
["Menagerie Finale Cosmetic Phase"] = {
221099,
},
["Cosmetic Arcane Rune Base"] = {
221101,
},
["Winziger illusionärer Nachtgeborenentänzer"] = {
221103,
},
["Winzige illusionäre Nachtgeborenentänzerin"] = {
221104,
},
["Randril beschwören"] = {
221118,
},
["Schleimerschaffung"] = {
221123,
},
["Schleim-Add beschwören"] = {
221124,
},
["Startet die Rückkehr der Legion"] = {
221136,
225763,
},
["Legion Pre-Launch Patch Quest Launch"] = {
221137,
},
["Saepher beschwören"] = {
221138,
},
["Velen zu O'ros"] = {
221150,
},
["Die Leere komprimieren"] = {
221162,
},
["Quests aktiviert für Waffenvorlage"] = {
221161,
},
["Stampfender Sprung"] = {
221163,
221165,
},
["Manastoß"] = {
221166,
},
["Helgarquest verfügbar"] = {
221168,
},
["Flügel schlagen"] = {
221186,
},
["Seuchenmords Tagebuch Gebietsauslöser"] = {
221190,
221195,
},
["Ymiron Geplauder Credit"] = {
221201,
},
["Leinenauslöser"] = {
221203,
221248,
},
["Ich bin Adelees Stab"] = {
221207,
},
["Ich bin Adelees Tagebuch"] = {
221214,
},
["Buch wiederherstellen"] = {
221224,
221229,
},
["Wiederherstellen"] = {
221230,
322074,
322076,
322078,
325143,
360473,
401350,
401354,
403301,
403302,
409326,
409331,
409346,
409348,
},
["Arcanist Rescue Kill Credit"] = {
221233,
},
["Portalsicherheitsgleiter geben"] = {
221234,
},
["Spalterschmettern"] = {
301818,
},
["Quest abgeschlossen"] = {
221245,
221253,
221255,
221262,
221265,
232623,
247289,
261514,
295484,
302646,
320815,
321033,
342884,
344543,
344972,
345266,
347486,
347487,
348033,
348034,
348035,
348036,
348037,
348038,
},
["Clue 02 Conversation"] = {
221252,
},
["AI Cast"] = {
221256,
251360,
286075,
291551,
292582,
292957,
315621,
315632,
334306,
341334,
},
["Jubel!"] = {
221257,
311926,
},
["Applaus!"] = {
221258,
311927,
},
["Zeitfluxus"] = {
299146,
299147,
299458,
305818,
305820,
310068,
310069,
395062,
395065,
395066,
395068,
395069,
408950,
413580,
417477,
417478,
417479,
},
["Kistenverwandlung"] = {
221264,
},
["Nobundo abschalten"] = {
221266,
},
["Hauptmann auswählen"] = {
221272,
},
["Su'esh Begrüßungsauslöser"] = {
221273,
},
["Abtrünnigen retten"] = {
221274,
},
["Su'esh Abenteuer Ausgangs-Port"] = {
221275,
},
["Nobundo starten"] = {
221276,
},
["Nach Schild rufen"] = {
221277,
},
["Tierbegleiter - Grummel"] = {
221278,
},
["Cosmetic - Arcane Lightning"] = {
221279,
},
["Tierbegleiter - Geist"] = {
221280,
},
["Kill Credit: Onslaught Apostate"] = {
221281,
},
["Geheimnisse der Kirin Tor"] = {
221282,
221321,
},
["Instantly Despawn Personal Phase - Warlock - Tomb of Sargeras"] = {
221286,
},
["Nach Angriff rufen"] = {
221288,
},
["Brauenergieanzeige zurücksetzen - Selbst"] = {
221291,
},
["Kiste schleudern"] = {
221293,
1259129,
},
["Tree FX Torrent"] = {
221294,
},
["O'ros explodiert"] = {
221301,
},
["Leokks Einsicht"] = {
221310,
221332,
},
["Der Betrüger: Greifhakenziel, Interaktion 01"] = {
221311,
},
["Knochenwurf"] = {
221314,
267672,
372226,
372955,
},
["Apokalyptische Ermächtigung"] = {
221315,
221334,
},
["Der Betrüger: 1. Greifhakenziel, Interaktion 02"] = {
221316,
},
["Chaossaat"] = {
221317,
221326,
221336,
221337,
221382,
},
["Nachtbrunnenentzug"] = {
221319,
},
["Baumeffekt, Manasturmknistern"] = {
221320,
},
["Phantomflammenhöllenbestie beschwören"] = {
221323,
},
["Derbes Brüllen"] = {
221328,
},
["Mariella beschwören"] = {
221330,
},
["Mariella ist in der Nähe"] = {
221331,
},
["Säulenschmettern"] = {
221338,
},
["Der Betrüger: Questannahme"] = {
221342,
},
["Auf sie mit Gebrüll!"] = {
221348,
221350,
},
["Flankenschnitt"] = {
221352,
},
["Quälendes Brüllen"] = {
221355,
},
["Conversation: War Council"] = {
221359,
},
["Mit Delas sprechen"] = {
221361,
},
["Rundmachen"] = {
221362,
},
["Hinabgeworfen"] = {
221364,
},
["Hungriger Bär"] = {
221365,
221367,
},
["Cancel Conversation: War Council"] = {
221366,
},
["Su'esh Ping - Done"] = {
221369,
},
["Der Betrüger: SI:7 - Unteilbare persönliche Phase"] = {
221370,
},
["Malfurion Ping - Poof"] = {
221373,
},
["Malfurion Ping - Satyr 2"] = {
221374,
},
["Malfurion Ping - Dead Druid"] = {
221375,
},
["Satyr beschwören"] = {
221379,
},
["Schneidender Schlaghagel"] = {
221383,
221384,
},
["Gesucht: Tot!"] = {
221385,
},
["Skovald erhebt sich"] = {
221387,
221390,
221576,
},
["Klippengängeraspekt"] = {
221392,
},
["Conversation - End of Nightmare Raid Shadow Priest"] = {
221393,
},
["Hauptmann ausgewählt"] = {
221396,
222957,
},
["Infernal Spawn Cosmetics"] = {
221410,
240367,
},
["Spektralen Mörser beschwören"] = {
221411,
},
["Froscharmee"] = {
221412,
},
["Sturmworgaspekt"] = {
221413,
},
["Sturmhirschaspekt"] = {
221415,
},
["Kriegsbärenaspekt"] = {
221416,
},
["Conversation - Monk Upgrade"] = {
221417,
},
["UNUSED - Summon Shadow Dagger History Bunny"] = {
221426,
},
["Bat Ping - Return"] = {
221428,
},
["Ruf des Eises"] = {
373818,
},
["Im Schutz der Dunkelheit/Der Betrüger: Scharfschützen des SI:7 beschwören"] = {
221448,
},
["Tyrande nähert sich Shala'nir"] = {
221449,
},
["Erstes Ziel, Annäherung (nur Malfurion)"] = {
221450,
},
["UNUSED - Shadow Dagger History - Bunny Talks"] = {
221451,
},
["Erstes Ziel abgeschlossen"] = {
221452,
},
["Erstes Ziel, Ausgang"] = {
221453,
},
["Viertes Ziel abgeschlossen - A"] = {
221454,
},
["Viertes Ziel abgeschlossen - H"] = {
221455,
},
["Zweites Ziel abgeschlossen"] = {
221456,
},
["Zweites Ziel, Ausgang"] = {
221457,
},
["Drittes Ziel abgeschlossen"] = {
221458,
},
["Chaotische Energien"] = {
221460,
221464,
221465,
},
["Malfurion Ping - Satyr 1"] = {
221466,
},
["Conversation - Death Knight Upgrade"] = {
221469,
},
["Conversation - DH - Altruis Upgrade"] = {
221470,
},
["Conversation - DH - Kayn Upgrade"] = {
221471,
},
["Conversation - Druid Upgrade"] = {
221473,
},
["Artefakt-EP"] = {
221475,
},
["Der Betrüger: SI:7-Heckenschützenschuss 01"] = {
221479,
},
["Der Betrüger: SI:7-Heckenschützenschuss 02"] = {
221480,
},
["Der Betrüger: Strohballen - 01. Interagieren, Ansturm"] = {
221481,
},
["Der Betrüger: Strohballen - 02. Gebietsauslöser"] = {
221482,
},
["Versteckt & geschützt"] = {
221483,
},
["Zauberwirken"] = {
221485,
},
["Hypnotisierende Seerose"] = {
221492,
},
["Ruf der Flammen"] = {
251411,
251412,
251413,
},
["Conversation - Hunter Upgrade"] = {
221494,
},
["Conversation - Mage Upgrade"] = {
221495,
},
["Vanessa van Cleef"] = {
221497,
},
["Conversation - Paladin Upgrade"] = {
221498,
},
["Conversation - Priest Upgrade"] = {
221499,
},
["Conversation - Rogue Upgrade"] = {
221500,
},
["Conversation - Shaman Upgrade"] = {
221501,
},
["Conversation - Warlock Upgrade"] = {
221503,
},
["Conversation - Warrior Upgrade"] = {
221505,
},
["Der Betrüger: 2. Greifhakenziel, Interaktion 02"] = {
221506,
},
["Der Betrüger: Verstohlenheitsaufdeckungskreis der Stadtwache von Sturmwind"] = {
221508,
},
["Zur Himmelsfeste zurückkehren"] = {
221509,
231348,
},
["Teleport: Der Netherlichttempel"] = {
221513,
},
["Niskara - Hymdall - Sprechender Kopf 01"] = {
221517,
},
["Herz von Zin-Azshari"] = {
221520,
},
["Spielmannkanalisierung"] = {
221522,
},
["Von Nagaz gefangen"] = {
221523,
},
["Zwiesprache mit den Sternen"] = {
221529,
},
["Verzauberungsgeist"] = {
221530,
221531,
221532,
221537,
221538,
221539,
221555,
},
["Item - 7.0 Order Hall - Strength - Class Set - 6P Bonus"] = {
221533,
},
["Item - 7.0 Order Hall - Intellect - Class Set - 6P Bonus"] = {
221534,
},
["Item - 7.0 Order Hall - Agility - Class Set - 6P Bonus"] = {
221535,
},
["Umleiten"] = {
221541,
221542,
},
["Arkblitz"] = {
221552,
},
["Deckungszauber für Fassrolle"] = {
221559,
},
["Konstrukte aktivieren"] = {
221560,
221612,
},
["Summon Shadow Dagger General Bunny"] = {
221565,
},
["General Trigger 1 to Shadow Dagger Bunny"] = {
221569,
},
["Warpschild aufladen"] = {
221572,
},
["Warpschild"] = {
221573,
},
["Kill Credit: Queen Bretta"] = {
221574,
},
["Quest markieren - Baumzustand 02"] = {
221575,
},
["Quest markieren - Baumzustand 03"] = {
221578,
},
["Smaragdring-Erfolg vollständig"] = {
221583,
},
["Herabstürzender Himmel"] = {
221584,
},
["Smaragdwinde"] = {
221631,
421027,
},
["General Trigger 2 to Shadow Dagger Bunny"] = {
221590,
},
["Quest markieren - Baumzustand 04"] = {
221593,
},
["UNUSED - Shadow Dagger Kill - Attempt Buff"] = {
221594,
},
["Sturmkuppenklippengänger"] = {
221595,
},
["Mal des Erben"] = {
221598,
},
["Markieren: Paladin Streitross-Reittier"] = {
221601,
},
["General Trigger 3 to Shadow Dagger Bunny"] = {
221607,
},
["Heroische Kräftigung"] = {
221615,
221616,
},
["Heroische Seelenstärke"] = {
221617,
221618,
223338,
},
["Erfolg fehlgeschlagen Aura"] = {
221619,
},
["Macht des Todesgebieters"] = {
221620,
221621,
},
["Echte Schurkenfreunde"] = {
221622,
},
["Markieren: Todesritter Schreckensross-Reittier"] = {
221623,
},
["Verteidiger Boros"] = {
221626,
},
["Reißender Geysir"] = {
221627,
221629,
},
["Teufelseifer"] = {
221632,
221633,
},
["Smaragdene Kräftigung"] = {
221636,
221637,
},
["Smaragdene Inbrunst"] = {
221638,
221639,
},
["Bewegungsgeschwindigkeits-Stärkungszauber"] = {
221640,
},
["Wildheit des Meisterjägers"] = {
221642,
221643,
},
["Weisheit des Großmeisters"] = {
221651,
221652,
},
["Zorn des Verteidigers"] = {
221657,
},
["Mana zurücksetzen"] = {
221658,
},
["Begierde des Schattenpirschers"] = {
221662,
221663,
},
["Mana ausstoßen"] = {
221666,
226019,
226077,
226080,
},
["Zorn des Netherfürsten"] = {
221667,
221668,
},
["Hand von Odyn"] = {
221669,
221670,
},
["Kriegsbär der Sturmkuppe"] = {
221671,
},
["Großhirsch der Sturmkuppe"] = {
221672,
},
["Sturmkuppenworg"] = {
221673,
},
["Himmelsschadens-Stärkungszauber"] = {
221674,
},
["Essenz sammeln"] = {
221675,
229681,
},
["Beruhigende Wasser"] = {
221677,
221678,
273018,
293865,
293911,
298265,
400975,
},
["Gesundheits-Stärkungszauber"] = {
221679,
},
["Blubberbauch"] = {
221686,
},
["Arkanregen"] = {
221687,
221693,
},
["Blasen-Stärkungszauber"] = {
221689,
},
["Silbrige Salbe"] = {
221691,
221692,
},
["Passagierteleportation nach Vashj'ir"] = {
221700,
},
["Konstrukt detonieren"] = {
221702,
},
["Stärke des Verteidigers"] = {
221707,
},
["Schrecken des Verteidigers"] = {
221708,
},
["Gyrokopter-Soundeffekte"] = {
221709,
},
["Arator der Erlöser"] = {
221714,
},
["7.0 Stormheim - Nashal's Watch - Achievement Trigger - TSH"] = {
221718,
},
["Erlöser"] = {
221722,
},
["Eiersack platzen lassen"] = {
221726,
223438,
},
["Schattendolchdungeons - Versuchs mit Reden"] = {
221735,
},
["Monstrosität"] = {
221737,
224831,
},
["Flagge 1"] = {
221740,
},
["Richtender Blick"] = {
221742,
226912,
},
["Wirbelnder Rausch"] = {
221749,
},
["Gewölbe seltener Gegenstand, Schriftrolle anzeigen"] = {
221750,
},
["Gewölbe seltener Gegenstand, Kiste anzeigen"] = {
221751,
},
["Teleportation"] = {
221753,
},
["Aktuelles Ziel anpingen"] = {
221755,
243891,
},
["Weißsträhne beschwören"] = {
221756,
444251,
454389,
},
["Dunkler Marsch"] = {
221757,
221761,
},
["Federstich"] = {
221759,
},
["Der Betrüger: Dämonische Teleportation 02"] = {
221760,
},
["Trollbann beschwören"] = {
221762,
444254,
454390,
},
["Eiserne Klauen"] = {
221773,
},
["Blutrünstige Affinität"] = {
221775,
},
["Der Betrüger: Rückkehrteleportation nach Dalaran"] = {
221776,
},
["Champion: Taoshi"] = {
221778,
},
["Champion: Meister Mathias Shaw"] = {
221779,
},
["Unterdrücken des Kampfgefährten"] = {
221782,
228953,
},
["Legende erschaffen"] = {
221788,
},
["AI Cast - Incanting"] = {
221789,
},
["Heilige Knochen"] = {
221790,
221793,
},
["Die Helarjar sind aufgetaucht"] = {
221794,
221795,
},
["Garona die Halborcin beschwören"] = {
221798,
},
["Einschlag der arkanen Explosion"] = {
221801,
},
["Flagge 2"] = {
221810,
},
["Seuchenschwarm"] = {
326136,
},
["Flagge 3"] = {
221813,
},
["Flagge 4"] = {
221814,
},
["Flagge 5"] = {
221817,
},
["Conversation: D"] = {
221818,
},
["Conversation: E"] = {
221819,
},
["Wächterschwingen"] = {
221820,
},
["Flagge A"] = {
221821,
},
["Flagge B"] = {
221822,
},
["Flagge C"] = {
221823,
},
["Flagge D"] = {
221824,
},
["Flagge E"] = {
221825,
},
["Flagge F"] = {
221826,
},
["Flagge G"] = {
221827,
},
["Flagge H"] = {
221828,
},
["Shadowy Ghost Visual, Bright"] = {
221829,
},
["Überladener Schuss"] = {
221831,
221833,
},
["Zustellung"] = {
221834,
311516,
322138,
},
["Mykologie des Alptraums"] = {
221835,
},
["Leerenschatten"] = {
221836,
},
["Erunaks Blase"] = {
221840,
},
["Licht des Wahrheitshüters"] = {
221841,
},
["Phase/Auren von Spielercharakter aktualisieren"] = {
221842,
1218007,
},
["Schattenfänge"] = {
221856,
},
["Quest Return Conversation"] = {
221858,
},
["Kristalline Schatten"] = {
221862,
},
["Fixierung der windenden Schatten"] = {
221877,
},
["Gespräch: B"] = {
221881,
},
["Atem von Thal'kiel"] = {
221882,
},
["Arme verschränkt"] = {
221884,
},
["Schurkengewölbe-Quest löschen"] = {
221896,
},
["Kaiserliche Ankunft"] = {
221898,
},
["Fahrzeugaura abbrechen"] = {
221899,
221905,
1224709,
},
["Verwitterter Strand Bevölkerungszähler"] = {
221904,
},
["Gespräch: Paladin erscheint"] = {
221910,
},
["Heiliger Übervorzauber"] = {
221911,
},
["Rakeesh verspottet Velen"] = {
221995,
},
["Kosmetisch - Mondbrunnen visuell Zustand"] = {
221996,
},
["Brut des Sturms töten"] = {
221999,
222000,
},
["Schnauben"] = {
222002,
222011,
},
["Verbissenheit"] = {
222005,
222006,
385427,
},
["Wuchten"] = {
222012,
},
["Alptraumhaftes Sekret"] = {
222027,
},
["Lieferung abholen"] = {
222033,
},
["Dunkle Abschirmung, Verhinderungsaura"] = {
222034,
},
["Raserei der Königin"] = {
222038,
},
["Blitzermächtigung"] = {
222041,
},
["Lehrlingsverstohlenheit"] = {
222044,
},
["Spinnenei"] = {
222045,
222047,
1216760,
1216762,
1216763,
},
["Ermächtigung erbitten"] = {
222048,
},
["Teufelsverbrannt"] = {
222051,
},
["Boden weihen"] = {
222053,
233797,
234687,
440126,
},
["Lauft!"] = {
222054,
246541,
471242,
},
["Netzläufer"] = {
222063,
},
["Flagge I"] = {
222064,
},
["Zu Atem kommen"] = {
222066,
},
["Flagge J"] = {
222067,
},
["Zabra Hexx"] = {
222071,
},
["Teufelsweber, kosmetisch"] = {
222073,
},
["Kopfüber hängen"] = {
222077,
222093,
250549,
255159,
255160,
},
["Sol"] = {
222081,
},
["Alonsus Faol"] = {
222094,
222095,
},
["Spielercharakter prügelt sich"] = {
222097,
},
["Saat der Flamme"] = {
423261,
424978,
425403,
},
["Unterwasseratmungs-Stärkungszauber"] = {
222105,
},
["Wasserwandel-Stärkungszauber"] = {
222106,
},
["Blitz des Himmels"] = {
222109,
225992,
},
["Kräftigende Pollen"] = {
252056,
},
["Alptraumnebel"] = {
222115,
},
["Gut erholt - Verfolgungsaura"] = {
222119,
},
["Schrecklicher Nebel"] = {
222121,
223016,
287994,
},
["Abandon Quest - Dest Warlock - Scenario"] = {
222123,
},
["Kosmetisch - Schlaf-Zzz"] = {
222124,
367386,
},
["Bodenaura - Heilig"] = {
222127,
},
["Geheimdienstinformationen des SI:7"] = {
222129,
222132,
222147,
223309,
223310,
223360,
},
["Phase 2, Gespräch"] = {
222130,
},
["Phase 3, Gespräch"] = {
222133,
},
["Phase 4, Gespräch"] = {
222134,
},
["Verwitterter Strand Bevölkerungszähler, Urteil"] = {
222135,
},
["Entfesselten Nagaelementar beschwören"] = {
222139,
},
["Statusrune - Heilig"] = {
222144,
},
["Herbeirufung erbitten"] = {
222146,
},
["Gespräch: Arator retten"] = {
222154,
},
["Glitzerkuppel - Heilig"] = {
222158,
},
["Teufelsauflösung rein & zufällige Skalierung (90-120)"] = {
222159,
},
["Ke'lorin freigeschaltet"] = {
222160,
225691,
},
["Arkanist Ke'lorin Stärkungszauberauslöser erschaffen"] = {
222163,
},
["Schreckliche Tentakel"] = {
222166,
},
["Schreckliches Zerschmettern"] = {
222168,
},
["Gespräch: G"] = {
222170,
222767,
},
["Il'gynoths Todesflüstern"] = {
222173,
},
["Tod aus den Schatten"] = {
222177,
},
["Silberne Hand Animationsersatz-Set"] = {
222181,
},
["Drachenbombe"] = {
222185,
},
["Wichtellegion rufen"] = {
222186,
222188,
222195,
},
["Dorn"] = {
222199,
222213,
},
["Begnadigung des Geistheilers"] = {
222201,
},
["Portalbeschwörungseffekt"] = {
222203,
},
["Mal des Thassarian"] = {
222204,
222205,
222226,
222245,
222308,
222313,
},
["Im Bossraum"] = {
222210,
},
["Klingenstürmer regelmäßige Überprüfung"] = {
222214,
},
["Eintreffen der Vrykul"] = {
222220,
},
["Hargals Einschlag"] = {
222221,
},
["Befruchten"] = {
222433,
223104,
},
["Ausstoßen"] = {
403270,
403427,
463247,
463248,
470259,
},
["Klar Schiff machen"] = {
222228,
222232,
},
["Teufelsvernichter erschaffen"] = {
222234,
},
["Ping Hurt Murlocs"] = {
222248,
},
["Blingtrons Partyportation"] = {
222249,
},
["Unterbrechendes Brüllen"] = {
222250,
342135,
},
["Die Invasion von Niskara: Schritt 07 - Kil'jaeden verschwinden lassen"] = {
222254,
},
["Raketenfischen-Credit"] = {
222261,
},
["Grimmige Entschlossenheit"] = {
222278,
},
["Rachsüchtigkeit"] = {
227747,
},
["Stille Präsenz"] = {
222294,
},
["Gänzlich verschlungen"] = {
222302,
},
["Segen"] = {
227727,
227728,
333946,
340421,
455059,
},
["Morgenlicht"] = {
222277,
},
["Nest treten"] = {
222281,
269109,
367358,
367407,
367408,
367409,
},
["Zielt auf die Augen"] = {
222288,
},
["Au! Meine Augen!"] = {
222289,
},
["Krabbenbegleiter beschwören"] = {
222290,
},
["7.0 - Class Hall - Tech Tree - Death Knight - WQ Nuke"] = {
222296,
},
["Anim Override - FlyAttackUnarmed -> AttackUnarmed"] = {
222297,
},
["Verwandlungs-Proc - Azsuna"] = {
222298,
},
["Aluneth Dungeonflüstern, 2-Stunden-Timer"] = {
222299,
},
["Runenverrücktheit"] = {
222300,
},
["Abtritt der Vrykul"] = {
222303,
},
["Sprecht mit Liadrin"] = {
222307,
},
["Aura kurz - Violett"] = {
222309,
},
["O'ros' Teufelsvernichtung"] = {
222310,
},
["Gespräch - DH - Wähler"] = {
222314,
},
["Helgars Axt fallenlassen"] = {
222316,
},
["Leerenausrichtung"] = {
222319,
282913,
},
["Teleport: Meredil"] = {
222327,
},
["Velen heilt O'ros"] = {
222328,
},
["Axt verschwinden lassen"] = {
222332,
},
["Verwandlungs-Proc - Hochberg"] = {
222337,
},
["Verwandlungs-Proc - Val'sharah"] = {
222339,
242115,
},
["Heilung des Mahlstroms"] = {
222342,
},
["Murlocschlag"] = {
222343,
},
["Verwandlungs-Proc - Sturmheim"] = {
222344,
},
["Verwandlungs-Proc - Suramar"] = {
222347,
},
["Instabiles Schaf beschwören"] = {
222349,
222352,
},
["Kayn beschwören"] = {
222353,
},
["Siegel von Rabenholdt"] = {
222357,
222717,
},
["Festtagskostüme"] = {
222360,
},
["Schwarzes Schaf?"] = {
222361,
},
["Hargals letzter Sprung"] = {
222363,
},
["\"Langsamer Fall\"-Stärkungszauber"] = {
222364,
},
["Koltira Todesweber beschwören"] = {
222366,
},
["Set: Die Wut der Erde"] = {
222369,
},
["Gift sammeln"] = {
222371,
222413,
222415,
222470,
408046,
408066,
},
["Reiter verschwinden lassen"] = {
222373,
},
["Lothraxion: Teufelskette"] = {
222376,
222377,
},
["Währungserhöhung - Shal'Aran versorgen"] = {
222380,
},
["Währungserhöhung - Die Bürde des Talwandlers"] = {
222381,
},
["Währungserhöhung - Thalyssras Heimstatt"] = {
222383,
},
["Währungserhöhung - So wird's gemacht: Arkwein"] = {
222384,
},
["Währungserhöhung - Ein Zeichen setzen"] = {
222385,
264454,
},
["Linse der Gezeiten"] = {
222386,
},
["7.0 - Class Hall - Tech Tree - Warlock - WQ Nuke"] = {
222391,
},
["Ätzender Biss"] = {
263863,
},
["Aluneth Dalaranflüstern (Stimme)"] = {
222395,
},
["Aluneth Dalaranbunny beschwören"] = {
222398,
},
["Murloc treten"] = {
222400,
},
["Aluneth Dalaranflüstern Kontrolle"] = {
222401,
},
["Aluneth Dalaranflüstern Vierstundentimer"] = {
222412,
},
["KI-Zauber - Starren"] = {
222420,
},
["In Panik!"] = {
325426,
371842,
406326,
424650,
1234800,
1236609,
1251885,
1265020,
1286549,
},
["Aluneth allgemeines Flüstern Einstundentimer"] = {
222423,
},
["Portalisieren"] = {
222425,
},
["Aluneth Manaflüstern (Stimme)"] = {
222426,
},
["Aluneth Manabunny beschwören"] = {
222427,
},
["Furcht auf Trolle wirken"] = {
222428,
},
["Aluneth Unsichtbarkeitsflüstern (Stimme)"] = {
222430,
},
["Aluneth Unsichtbarkeitsbunny beschwören"] = {
222431,
},
["Unsichtbarer Pfad"] = {
222432,
},
["Boost 2.0 [Todesritter|Unheilig] - bei 'Geißelstoß' mit 'Schwärende Wunde'"] = {
222434,
},
["7.0 - Class Hall - Tech Tree - Mage  - WQ Nuke"] = {
222436,
},
["Boost 2.0 [Todesritter|Unheilig] - Grundlegender Kampf - Schwärende Wunde/Geißelstoß - Beobachter"] = {
222437,
},
["Brutlinge beschwören"] = {
222445,
222449,
},
["Made erschaffen"] = {
222450,
},
["Weichmachendes Stampfen"] = {
222467,
},
["Immuner Spielercharakter"] = {
222468,
},
["Zutreten"] = {
222476,
223396,
255996,
256624,
257056,
},
["Seebeben"] = {
222482,
222483,
},
["Besudelndes Schlitzen"] = {
396325,
},
["Spielercharaktere vor Seebeben warnen"] = {
222486,
},
["Rudelverhalten"] = {
222489,
222490,
222492,
392248,
452157,
472358,
},
["Gespräch: Den Fremden befreien"] = {
222497,
},
["Stählerne Blitze"] = {
222502,
222503,
},
["Ruf der Meere"] = {
222504,
},
["Rakeesh betritt den Vernichter"] = {
222505,
222506,
},
["Flüchtiger Ausfluss"] = {
222507,
222510,
},
["Wilde Raserei"] = {
222509,
274837,
274838,
412269,
412271,
412279,
1236671,
},
["Legionsinvasion erschaffen, kosmetisch"] = {
222514,
},
["Schafspawnereignis senden"] = {
222516,
225670,
},
["Segen des geläuterten Urtums"] = {
222517,
},
["Segen des geläuterten Irrwischs"] = {
222518,
},
["Segen der geläuterten Schwester"] = {
222519,
},
["Vorladen T-Rex Weltquest Phase"] = {
222521,
},
["Intro von Rakeesh"] = {
222522,
},
["Entkräftendes Auge beschwören"] = {
222523,
},
["Explosiver Geysir"] = {
222524,
222530,
},
["Erholungsteleportation von Il'gynoth"] = {
222531,
},
["Klassenprüfer"] = {
222534,
222613,
},
["Teufelskondensator"] = {
222554,
},
["Teleport: Anwesen der Lunastres"] = {
222545,
},
["Teleport: Der Paradeplatz"] = {
222546,
},
["Teleport: Tel'anor"] = {
222547,
},
["Teleport: Mondwache"] = {
222548,
},
["Teleport: Sanktum der Ordnung"] = {
222549,
229237,
},
["Teleport: Teufelsseelenbastion"] = {
222550,
},
["7.0 - Class Hall - Tech Tree - Paladin - WQ Nuke"] = {
222574,
},
["7.0 - Class Hall - Priest - Tech Tree - Prayer of Fortitude"] = {
222577,
},
["7.0 - Class Hall - Tech Tree - Warrior  - WQ Nuke"] = {
222579,
},
["7.0 - Class Hall - Tech Tree - Demon Hunter  - WQ Nuke"] = {
222580,
},
["Gabe der Wächterinnen"] = {
222583,
},
["Bedrohung 5000%"] = {
222584,
},
["Bedrohung 10000%"] = {
222585,
},
["Heilungsdeckung"] = {
222586,
},
["Verjüngungsdeckung"] = {
222587,
},
["Glevenanimationsersatz"] = {
222589,
},
["Set: Die zehn Stürme"] = {
222590,
},
["Essenzkugel"] = {
222591,
222592,
222597,
332191,
},
["Set: Sturmrufer"] = {
222598,
},
["Revil gespawnt"] = {
222599,
},
["Aluneth Essensflüstern (Stimme)"] = {
222601,
},
["Aluneth Essensbunny beschwören"] = {
222602,
},
["Der Erdspalter"] = {
222603,
},
["Lieferung erstellen - Truppe - Druide - Urtum des Krieges"] = {
222606,
},
["Urtum des Krieges"] = {
222607,
},
["Truppe aufstellen - Urtum des Krieges"] = {
222608,
},
["Aluneth Zauberraubflüstern (Stimme)"] = {
222609,
},
["Aluneth Zauberraubbunny beschwören"] = {
222610,
},
["Aluneth Portalflüstern (Stimme)"] = {
222611,
},
["Aluneth Portalbunny beschwören"] = {
222612,
},
["Set: Zyklon"] = {
222614,
},
["Knopf ein"] = {
222616,
},
["Champions des Ordens erscheinen"] = {
222618,
},
["Blutvorhut"] = {
222619,
222621,
},
["Summon Blood Knight (Left 1)"] = {
222624,
},
["Verstärktes Rollen"] = {
222625,
},
["Summon Blood Knight (Left 2)"] = {
222626,
},
["Summon Blood Knight (Right 1)"] = {
222627,
},
["Summon Blood Knight (Right 2)"] = {
222628,
},
["Doomhammer Pings Guards"] = {
222632,
},
["Credit Check"] = {
222633,
},
["Set: Verheerung"] = {
222635,
},
["Schicksalshammer Hauptstädteaura"] = {
222638,
},
["Set: Himmelsdonner"] = {
222639,
},
["Zielerfassung des Rattenfängers"] = {
222640,
},
["Bezauberung des Rattenfängers"] = {
228512,
},
["[DND]Threat"] = {
222642,
},
["Set: Heldenhafter Erdspalter"] = {
222643,
},
["Lebenskraft der Natur"] = {
222644,
},
["Set: Tapferkeit des Weltenbrechers"] = {
222645,
},
["Anhänger des Lichts"] = {
222646,
},
["Set: Nobundos Eroberung"] = {
222647,
},
["Tugenden des Lichts"] = {
222648,
},
["Summon Thal'kiel General Bunny"] = {
222651,
},
["General Trigger 2 to Thal'kiel Bunny"] = {
222653,
},
["Set: Thralls Eroberung"] = {
222654,
},
["Set: Frosthexe"] = {
222655,
},
["Kampfzeitregler"] = {
222657,
222666,
223012,
},
["Thal'kiel-Dungeons - Versucht's mit Reden"] = {
222659,
},
["Summon Thal'kiel History Bunny"] = {
222660,
228387,
},
["Sichel von Elune visuell"] = {
222661,
},
["Stärkungszauber des Rattenfängers"] = {
222664,
},
["Wahnsinn aufzehren"] = {
222665,
},
["Zeitüberschreitung des Kampfes"] = {
222668,
222669,
},
["Barschauslöser"] = {
222684,
},
["Schattenverbindung"] = {
432847,
},
["Tur Wutpranke"] = {
222696,
222697,
222752,
222762,
222763,
},
["Thalyssra beschwören"] = {
222712,
228697,
229263,
300640,
301778,
301781,
},
["Traumgespräch 1"] = {
222713,
},
["Traumgespräch 2"] = {
222714,
},
["Xavius-Intro"] = {
222726,
},
["Baum wachsen lassen"] = {
294252,
418094,
},
["Ehre verleihen"] = {
222730,
275379,
275473,
299649,
1262703,
1270835,
},
["Gespräch - Azsuna Wichtel"] = {
222733,
},
["Gespräch - Azsuna Leerwandler"] = {
222735,
},
["Gespräch - Azsuna Sukkubus"] = {
222741,
},
["Teufelsvernichter bei Kampfbeginn"] = {
222744,
},
["Gespräch - Azsuna"] = {
222746,
},
["Rakeeshs Tod"] = {
222748,
},
["Thal'kiels Gespräch"] = {
222749,
222825,
222844,
222869,
222899,
222921,
239576,
},
["Portal: Der Netherlichttempel"] = {
222754,
},
["Set: Gewänder des Cenarius"] = {
222759,
},
["Brandheiße Dämpfe"] = {
222764,
},
["Set: Sturmgrimms Gewänder"] = {
222766,
},
["Schreckliches Trauma"] = {
222771,
},
["Unglücksbärchi"] = {
222772,
},
["Geladener Schleim"] = {
222774,
222788,
},
["Alptraumhaftes Brüllen"] = {
222776,
},
["Set: Gewandung der Genesis"] = {
222777,
},
["Zum Netherlichttempel zurückkehren"] = {
222779,
},
["Gewandung des Traumwandlers"] = {
222780,
},
["Set: Malorne"] = {
222792,
},
["Schreckensriposte"] = {
222794,
},
["Conversation - Azsuna Felguard"] = {
222800,
},
["Komm und schneck sie dir"] = {
222801,
},
["Rakeesh flieht"] = {
222803,
},
["Gespräch - Azsuna Shivarra"] = {
222804,
},
["Rakeesh stirbt"] = {
222805,
},
["Gespräch - Azsuna Terrorwache"] = {
222806,
},
["Gespräch - Azsuna Leerenfürst"] = {
222808,
},
["Gespräch - Azsuna Beobachter"] = {
222811,
},
["Set: Nordrassil"] = {
222812,
},
["Set: Donnerherz"] = {
222815,
},
["Teufelspirscher frisst, kosmetisch"] = {
222818,
},
["Von Teufelsmagie verzehrt"] = {
222819,
},
["Blinki eingefangen"] = {
222823,
},
["Dvalen Eisenrune"] = {
222828,
},
["Kosmetischer Schwefel"] = {
222830,
},
["Set: Heldenhafter Traumwandler"] = {
222831,
},
["Turbax eingefangen"] = {
222832,
},
["Gespräch - Hochberg Wichtel"] = {
222833,
},
["Gespräch - Hochberg Leerwandler"] = {
222834,
},
["Gespräch - Hochberg Sukkubus"] = {
222835,
},
["Conversation - Highmountain Felguard"] = {
222836,
},
["Gespräch - Hochberg Shivarra"] = {
222837,
},
["Gespräch - Hochberg Terrorwache"] = {
222838,
},
["Gespräch - Hochberg Leerenfürst"] = {
222839,
},
["Gespräch - Hochberg Beobachter"] = {
222840,
},
["Akamas Schemen beschwören"] = {
222841,
},
["Gespräch - Hochberg"] = {
222843,
},
["Peitschenschnapper eingefangen"] = {
222845,
},
["Fetzi eingefangen"] = {
222846,
},
["Schleimi eingefangen"] = {
222847,
},
["Leimi eingefangen"] = {
222848,
},
["Gespräch: Finale"] = {
222849,
},
["Gespräch - Sturmheim Wichtel"] = {
222850,
},
["Segen des Wiederverwerters"] = {
222854,
},
["Segen des Manasuchers"] = {
222855,
},
["Segen des Blutjägers"] = {
222856,
},
["Feiner Tarnstoff"] = {
222857,
},
["Todesritter betäubt"] = {
222858,
},
["Gespräch - Sturmheim Leerwandler"] = {
222860,
},
["Gespräch - Sturmheim Sukkubus"] = {
222861,
},
["Conversation - Stormheim Felguard"] = {
222862,
},
["Gespräch - Sturmheim Shivarra"] = {
222864,
},
["Gespräch - Sturmheim Terrorwache"] = {
222865,
},
["Gespräch - Sturmheim Leerenfürst"] = {
222866,
},
["Gespräch - Sturmheim Beobachter"] = {
222867,
},
["Gespräch - Sturmheim"] = {
222868,
},
["_JKL - Healer Damage Me"] = {
222870,
},
["Set: Tapferkeitsornat des Nachtweisen"] = {
222878,
},
["Alptraumteufelssaurier"] = {
222879,
},
["Infernoblitz"] = {
222880,
},
["Gespräch - Val'sharah - Wichtel"] = {
222882,
},
["Gespräch - Val'sharah - Leerwandler"] = {
222884,
},
["Gespräch - Val'sharah - Sukkubus"] = {
222885,
},
["Conversation - Val'sharah Felguard"] = {
222886,
},
["Gespräch - Val'sharah - Shivarra"] = {
222887,
},
["Gespräch - Val'sharah - Terrorwache"] = {
222888,
},
["Gespräch - Val'sharah - Leerenfürst"] = {
222890,
},
["Gespräch - Val'sharah - Beobachter"] = {
222893,
},
["Gespräch - Val'sharah"] = {
222894,
},
["Set: Malfurions Eroberung"] = {
222896,
},
["Gespräch - Suramar Wichtel"] = {
222901,
},
["Spielmann, passiv"] = {
222904,
},
["Spielmann, regelmäßig"] = {
222905,
},
["Rakeesh zieht in den Kampf"] = {
222908,
},
["Schreckenslordteleport"] = {
222909,
222910,
},
["Gespräch - Suramar Leerwandler"] = {
222911,
},
["Mod Scale 175%"] = {
309994,
},
["Regenbogending"] = {
222913,
},
["Gespräch - Suramar Sukkubus"] = {
222914,
},
["Conversation - Suramar Felguard"] = {
222915,
},
["Gespräch - Suramar Shivarra"] = {
222916,
},
["Gespräch - Suramar Terrorwache"] = {
222917,
},
["Gespräch - Suramar Leerenfürst"] = {
222918,
},
["Gespräch - Suramar Beobachter"] = {
222919,
},
["Gespräch - Suramar"] = {
222920,
},
["Set: Runentotems Eroberung"] = {
222922,
},
["Set: Peitschergewirktes Ornat"] = {
222923,
},
["Titanenschlag"] = {
222926,
},
["Tanz des Todes"] = {
222928,
222952,
},
["Winde des Nordens"] = {
222931,
222936,
},
["Hodirs Blitzeis"] = {
222933,
},
["Ein Szenenwechsel"] = {
222937,
},
["Hauptmann sichtbar machen"] = {
222949,
},
["Velen und Rakesh"] = {
222953,
},
["Verbesserter telemantischer Signalgeber 1 (Versammlungshalle)"] = {
222959,
},
["Set: Rüstung des Riesenjägers"] = {
222960,
},
["Kill Credit: \"Leying Lines: 02\""] = {
222961,
},
["Kill Credit: \"Leying Lines: Moonwhisper Gulch\""] = {
222962,
},
["Kill Credit: \"Leying Lines: 05\""] = {
222963,
},
["Belath Dämmerklinge beschwören"] = {
222965,
},
["Verbesserter telemantischer Signalgeber 2 (Basar)"] = {
222966,
},
["Verbesserter telemantischer Signalgeber 3 (Wacht)"] = {
222968,
},
["Set: Rüstung des Drachenjägers"] = {
222969,
},
["Set: Gewand des Hetzers"] = {
222970,
},
["Rüstung des Gruftpirschers"] = {
222972,
},
["Set: Rüstung des Dämonenwandlers"] = {
222974,
},
["General Trigger 1 to Thal'kiel Bunny"] = {
222975,
228385,
},
["Set: Rüstung des Dimensionswandlers"] = {
222976,
},
["Verbesserter telemantischer Signalgeber"] = {
222982,
223070,
223078,
},
["Set: Rüstung des Gronnjägers"] = {
222979,
},
["Set: Schlachtrüstung des heldenhaften Gruftpirschers"] = {
222980,
},
["Set: Geißeljägerschlachtrüstung der Tapferkeit"] = {
222989,
},
["Set: Windläufers Schlachtrüstung der Eroberung"] = {
222990,
},
["Set: Windläufers Jagdtracht der Eroberung"] = {
222991,
},
["Set: Blutjägerschlachtrüstung der Ahn'Kahar"] = {
222993,
},
["Flächeneffektattrappe"] = {
222994,
},
["Winde sammeln"] = {
222998,
222999,
223000,
},
["Gespräch: Gallywix"] = {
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
["Langsam wachsender schwarzer Lotus"] = {
223002,
},
["Elender Hinterhalt"] = {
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
["Giftiger Dolch"] = {
223010,
},
["Ekelhafter Rülpser"] = {
226976,
},
["Seltsames Wachstum rufen"] = {
223019,
},
["Im Schutz der Dunkelheit: Quest annehmen"] = {
223025,
},
["Pestilenzauslöser"] = {
223032,
},
["Der Betrüger: Die Alte Kaserne - Unteilbare persönliche Phase"] = {
223035,
},
["Spielercharaktere betreten die Mondlichtung"] = {
223040,
},
["Meryl beschwören"] = {
223042,
224331,
},
["Check for Two Vargoths"] = {
223043,
},
["Staff Vargoth Active"] = {
223044,
},
["Meryl anpingen"] = {
223046,
224337,
},
["Vargoth and Vargoth Conversation"] = {
223053,
},
["Meryl geklont"] = {
223059,
},
["Spielercharaktere anflüstern"] = {
223063,
},
["Plündert die Höhle: Schatzkiste geplündert"] = {
223095,
},
["Meryl gespawnt"] = {
223102,
},
["Leeren-Bunny"] = {
223113,
},
["Lasst die Hunde los"] = {
223115,
223116,
223118,
},
["Wut der Titanen"] = {
223133,
},
["Thorims kolossale Macht"] = {
223135,
},
["Mutters strafendes Händchen"] = {
223136,
223137,
},
["Schreckenslordtod"] = {
223141,
},
["NPCs 2. Wahl verbergen"] = {
223142,
},
["Graddoc beschwören"] = {
223144,
225442,
225444,
},
["Irrwischafter Leerenzustand"] = {
223145,
},
["Kosmetische Introhaltung des Bosses"] = {
223146,
},
["Margaux Fruchtstampfen Gespräch beginnen"] = {
223150,
},
["Freigeist der Stelleris befragen"] = {
223151,
},
["Erderschütternde Schockwelle"] = {
223155,
},
["Set: Ornat des Arkanisten"] = {
223156,
},
["Kosmetischer Teufelsblitz"] = {
223157,
},
["Boss nutzt Fortbewegungsmittel"] = {
223162,
},
["Set: Ornat des Netherwinds"] = {
223168,
},
["Ein Festmahl für den Jarl"] = {
223172,
223174,
},
["Freiwild"] = {
223176,
},
["Gabe von Smariss"] = {
223178,
},
["Gabe von Lethon"] = {
223180,
},
["Gabe von Taerar"] = {
223181,
},
["Glevenspalten"] = {
223182,
},
["Set: Frostfeuerornat"] = {
223183,
},
["Set: Ornat der Aldor"] = {
223186,
},
["Set: Ornat von Tirisfal"] = {
223187,
},
["Set: Ornat des Gewittersturms"] = {
223188,
},
["Set: Heldenhaftes Frostfeuergewand"] = {
223189,
},
["O'ros' Wiedergeburt"] = {
223190,
},
["Set: Tapferkeitsgewand der Kirin Tor"] = {
223191,
},
["Set: Khadgars Ornat der Eroberung"] = {
223192,
},
["Set: Sonnenwanderers Ornat der Eroberung"] = {
223194,
},
["Set: Ornat des Blutmagiers"] = {
223195,
},
["Zeitstoppaura"] = {
223207,
},
["O'ros' Todeseffekt"] = {
223208,
},
["Bepflanzter Erdhaufen 1 - Trackingaura"] = {
223211,
},
["Bepflanzter Erdhaufen 2 - Trackingaura"] = {
223212,
},
["Zum Riss teleportieren"] = {
223217,
223237,
225811,
247087,
247213,
247232,
},
["Brauhaus"] = {
223218,
},
["Set: Rüstung der Gerechtigkeit"] = {
223231,
},
["Set: Rüstung des Richturteils"] = {
223238,
},
["Rüstung der Erlösung"] = {
223247,
},
["Set: Rüstung des Rechtsprechers"] = {
223252,
},
["Set: Kristallgeschmiedete Rüstung"] = {
223255,
},
["Set: Lichtbringer"] = {
223262,
},
["Set: Heldenhafte Rüstung der Erlösung"] = {
223263,
},
["Suramar Portalsäuleneffekt"] = {
223264,
225997,
},
["Set: Aegis der Tapferkeit"] = {
223265,
},
["Set: Turalyons Eroberung"] = {
223266,
},
["Set: Liadrins Eroberung"] = {
223267,
},
["Set: Gewand des Lichts"] = {
223268,
},
["Runenzeichnen: Arkan 01"] = {
223278,
},
["Runenzeichnen: Arkan 02"] = {
223279,
},
["Runenzeichnen: Arkan 03"] = {
223280,
},
["Runenzeichnen: Arkan 04"] = {
223281,
},
["Runenzeichnen: Feuer 01"] = {
223282,
},
["Runenzeichnen: Feuer 02"] = {
223283,
},
["Runenzeichnen: Feuer 03"] = {
223284,
},
["Runenzeichnen: Feuer 04"] = {
223285,
},
["Runenzeichnen: Frost 01"] = {
223286,
},
["Runenzeichnen: Frost 02"] = {
223287,
},
["Runenzeichnen: Frost 03"] = {
223288,
},
["Runenzeichnen: Frost 04"] = {
223289,
},
["Zwickzanges Klinge"] = {
223290,
},
["Knochen suchen"] = {
223305,
},
["Zuversicht verleihen"] = {
343618,
},
["Meteorspalten"] = {
359812,
360378,
},
["Auftritt der Illidari: Die Shivarra - Sevis Leuchtflamme opfern 03"] = {
223315,
},
["Haugut"] = {
223317,
},
["Absorbiert Essenz"] = {
223322,
223451,
},
["Nördlichen Vermessungspylon aktivieren"] = {
223324,
},
["Westlichen Vermessungspylon aktivieren"] = {
223325,
},
["Östlichen Vermessungspylon aktivieren"] = {
223326,
},
["Südlichen Vermessungspylon aktivieren"] = {
223327,
},
["Nachtsüchtiger Hunger Update"] = {
223334,
},
["Gast von Odyn"] = {
223335,
},
["Frucht verzehren Dummy"] = {
223340,
},
["Rückkehrquest starten"] = {
223342,
},
["Frucht in der Hand"] = {
223343,
},
["Verzauberter Stift, regelmäßig"] = {
223345,
},
["Verzauberter Stift, passiv"] = {
223346,
},
["Geheilt"] = {
223347,
},
["Blase nach Vashj'ir beschwören"] = {
223348,
},
["Blasenziel bestimmen"] = {
223353,
},
["Schleimige Galle"] = {
223357,
223361,
},
["Khadgars Signalgeber beschwören"] = {
223356,
},
["Erunaks Blase nach Vashj'ir beschwören"] = {
223369,
},
["Teleportlinsenverwandlung"] = {
223370,
},
["Planted Dirt Random Plant 1 Aura"] = {
223375,
223453,
},
["Planted Dirt Random Plant 2 Aura"] = {
223376,
223454,
},
["Planted Dirt Random Plant 3 Aura"] = {
223377,
223456,
},
["Planted Dirt Random Plant 4 Aura"] = {
223378,
223457,
},
["Planted Dirt Random Plant 5 Aura"] = {
223379,
223458,
},
["Planted Dirt Random Plant 6 Aura"] = {
223380,
223459,
},
["Schrecklicher Zorn"] = {
334128,
},
["Planted Dirt Random Plant 7 Aura"] = {
223382,
223460,
},
["Planted Dirt Rare  Plant 8 Aura"] = {
223383,
223461,
},
["Planted Dirt Rare  Plant 9 Aura"] = {
223384,
223462,
},
["Planted Dirt Rare  Plant 10 Aura"] = {
223385,
},
["Lampe entzünden"] = {
223388,
},
["Besudelte Blutblüte"] = {
223400,
},
["Alle markieren"] = {
223405,
},
["7.0 Artifacts - 2nd and 3rd Artifact Failsafe"] = {
223406,
},
["Alptraumenergie"] = {
223408,
223410,
223482,
224200,
},
["Teleportationsnexus"] = {
223413,
},
["Kosmetischer Alptraum, schattenhafte Erscheinung"] = {
223416,
},
["Schreckensgeist beschwören"] = {
223417,
},
["Schlemmerplatte"] = {
223418,
},
["Schreckensvorstoß"] = {
223419,
223504,
},
["Rumpelschmettern"] = {
223420,
},
["Blutspur"] = {
223426,
223520,
1284567,
},
["Lodernder Sprung"] = {
1298300,
1298301,
},
["Set: Gewänder der Prophezeiung"] = {
223436,
},
["Zu viel gefeiert"] = {
223439,
},
["Set: Gewänder der Erhabenheit"] = {
223448,
},
["Gewänder des Glaubens"] = {
223449,
},
["Helya Gespräch - Nach Helheim für Furorkrieger"] = {
223464,
},
["Set: Wiedergeburt"] = {
223465,
},
["Set: Avatar"] = {
223466,
},
["Set: Absolution"] = {
223467,
},
["Set: Glaube"] = {
223468,
},
["Set: Weihe"] = {
223469,
},
["Set: Velens Eroberung"] = {
223470,
},
["Set: Zabras Eroberung"] = {
223471,
},
["Set: Purpurroter Akolyth"] = {
223472,
},
["Würdigen"] = {
223475,
},
["Atiesh, visuell"] = {
223476,
224007,
},
["Set: Der Nachtmeuchler"] = {
223477,
},
["Becher erheben"] = {
223478,
},
["Beleidigung"] = {
223479,
225659,
},
["Set: Blutfangrüstung"] = {
223480,
},
["Set: Rüstung der Knochensense"] = {
223481,
},
["Set: Rüstung der Netherklinge"] = {
223483,
},
["Set: Rüstung des Todeshauchs"] = {
223484,
},
["Set: Rüstung des Schlächters"] = {
223485,
},
["Set: Schlachtrüstung der heldenhaften Knochensense"] = {
223486,
},
["Set: Tapferkeitsschlachtrüstung der Schreckensklinge"] = {
223487,
},
["Totem des tragenden Windes"] = {
223491,
},
["Set: Van Cleefs Schlachtrüstung der Eroberung"] = {
223492,
},
["Atiesh zu Khadgar"] = {
223494,
},
["Set: Garonas Schlachtrüstung der Eroberung"] = {
223495,
},
["Set: Schlachtrüstung der Schattenklinge"] = {
223496,
},
["Khadgars Greif beschwören"] = {
223501,
},
["Handzettel"] = {
223505,
241997,
},
["Schreckenseinschlag"] = {
223506,
},
["Brulfaustgötze"] = {
223507,
},
["IAAD"] = {
223508,
224003,
},
["Irrwisch"] = {
223509,
223510,
276240,
1265882,
},
["Schlickkriechen"] = {
223511,
},
["Verderbnis verbreiten"] = {
223519,
},
["Ordenshalle der Druiden - Pflanzbereich 1 geplündert"] = {
223523,
},
["Oreth der Grässliche - Stufe 3"] = {
223524,
},
["Belagerungsmeister Aedrin - Stufe 3"] = {
223525,
},
["Wächter Thor'el - Stufe 3"] = {
223526,
},
["Mal'Dreth der Verderber - Stufe 3"] = {
223527,
},
["Cadraeus - Stufe 3"] = {
223529,
},
["Apotheker Faldren - Stufe 3"] = {
223530,
},
["Magister Phaedris - Stufe 3"] = {
223531,
},
["Leutnant Strathmar - Stufe 3"] = {
223532,
},
["Hertha Grimmdottir - Stufe 3"] = {
223533,
},
["Shal'an - Stufe 3"] = {
223534,
},
["Verbreitet Alptraum"] = {
223541,
},
["Ordenshalle der Druiden - Pflanzbereich 2 geplündert"] = {
223542,
},
["Zorn der Vrykul"] = {
223543,
},
["Set: Teufelsherzroben"] = {
223544,
},
["Rabenwehr, Tageszeit"] = {
223545,
},
["Set: Roben der Nemesis"] = {
223546,
},
["Set: Roben des Verdammnisrufers"] = {
223547,
},
["Roben des verseuchten Herzens"] = {
223548,
},
["Arkflamme werfen"] = {
223556,
},
["Set: Gewandung des Herzens der Leere"] = {
223550,
},
["Set: Gewandung des Verderbers"] = {
223551,
},
["Set: Gewandung der Boshaftigkeit"] = {
223552,
},
["Set: Gewand des heldenhaften verseuchten Herzens"] = {
223553,
},
["Set: Tapferkeit des Todesbringers"] = {
223554,
},
["Set: Kel'Thuzads Ornat der Eroberung"] = {
223555,
},
["Set: Gul'dans Ornat der Eroberung"] = {
223558,
},
["Set: Ornat des dunklen Zirkels"] = {
223560,
},
["Spielercharakter beschwören"] = {
223562,
340520,
},
["Free Kayn & Altruis: New"] = {
223563,
},
["Nussknacker"] = {
223564,
},
["Kreischer"] = {
223565,
},
["Torch TEST"] = {
223566,
},
["Fläschchen Arkflamme herbeibeschwören"] = {
223570,
},
["Boshafter Kriegselekk"] = {
279150,
},
["Finna, persönliche Phalanx"] = {
223580,
},
["Wachsender Pilz"] = {
223581,
},
["Finna kürzlich beschworen"] = {
223583,
},
["Verdorrte Präsenz"] = {
223599,
},
["Bucheintragung: Kobold A"] = {
223604,
},
["Bucheintragung: Kobold B"] = {
223605,
},
["Bucheintragung: Kobold C"] = {
223606,
},
["Bucheintragung: Skrog A"] = {
223607,
},
["Bucheintragung: Skrog B"] = {
223608,
},
["Bucheintragung: Skrog C"] = {
223609,
},
["Bucheintragung: Drache A"] = {
223610,
},
["Bucheintragung: Drache B"] = {
223611,
},
["Bucheintragung: Drache C"] = {
223612,
},
["Legionsschild"] = {
223626,
},
["Arkanes Konstrukt, Spawn-Effekt"] = {
223629,
},
["Hypnotisierende Seerose werfen"] = {
223631,
},
["Lichtgebundenes Objekt schmettern, visuell"] = {
223638,
},
["Teufelsklumpen"] = {
223640,
223644,
223645,
},
["Hetzender Schleim"] = {
223671,
},
["Auf Grund laufen"] = {
223656,
223663,
},
["Haltet Gul'dan auf: Quest annehmen"] = {
223661,
},
["Kein Verlassen"] = {
223664,
},
["Zauber umkehren: Aufdecken"] = {
223672,
},
["'Heiliger Zorn' abbrechen"] = {
223683,
},
["Arkanleiste abbrechen"] = {
223684,
},
["Hafenanwohner anpingen"] = {
223696,
},
["Verdorrte Existenz"] = {
223698,
223702,
},
["Set: Schlachtrüstung der Macht"] = {
223700,
},
["Grausiges Spalten"] = {
223704,
324323,
},
["Set: Schlachtrüstung des Zorns"] = {
223705,
},
["Instabiler Manasplitter"] = {
223707,
},
["Set: Schlachtrüstung des Eroberers"] = {
223709,
},
["Platzender Schleim"] = {
223710,
223714,
223716,
},
["Set: Schlachtrüstung des Schreckenspanzers"] = {
223711,
},
["Set: Rüstung des Feldherren"] = {
223717,
},
["Kosmetischer Todeszustand"] = {
223721,
},
["Astschmettern"] = {
223731,
},
["Kosmetisch - Trägt Korb 1"] = {
223738,
},
["Set: Rüstung des Zerstörers"] = {
223739,
},
["Kosmetisch - Trägt Korb 2"] = {
223741,
},
["Set: Ansturm"] = {
223743,
},
["Verdorrten Schlurfer beschwören"] = {
223744,
},
["Set: Heldenhafter Schreckenspanzer"] = {
223746,
},
["Feurig, visuell"] = {
223748,
},
["Set: Tapferkeit des Blockadenbrechers"] = {
223749,
},
["Erdbebenkamerawackler 3 Sek."] = {
223751,
},
["Set: Wrynns Eroberung"] = {
223752,
},
["Set: Höllschreis Eroberung"] = {
223759,
},
["Set: Ymirjarfürst"] = {
223760,
},
["Erhöhter Schaden"] = {
223761,
},
["Boost 2.0 [Alle] - Nach Haustier suchen"] = {
223763,
},
["Set: Gewänder des Mysteriums"] = {
223765,
},
["Aufwertung 2.0 [Alle] - Nach Gift suchen"] = {
223767,
},
["Häufchen werfen"] = {
223769,
},
["Set: Schlachtrüstung des Rächers"] = {
223770,
},
["Set: Gewänder des Orakels"] = {
223771,
},
["Set: Umarmung des Todesboten"] = {
223772,
},
["In einem Buch"] = {
223773,
223774,
},
["Detonation der arkanen Falle"] = {
223786,
232990,
},
["Dunkle Gedanken"] = {
223802,
223994,
1240388,
},
["Legionsangriffe"] = {
223803,
224043,
},
["Dimensionsreisen für Fortgeschrittene"] = {
223806,
223807,
223808,
223809,
223810,
223811,
223812,
},
["Quest Credit: Legionsangriffe"] = {
223813,
},
["Göttliche Bestimmung"] = {
223817,
408459,
},
["Fuchs beruhigen"] = {
223825,
},
["Ast des Arcan'dor"] = {
223827,
223845,
223871,
},
["Tracking Quest - Stormheim Teleport"] = {
223834,
},
["Tracking Quest - Azsuna Teleport"] = {
223835,
},
["Tracking Quest - Val'sharah  Teleport"] = {
223836,
},
["Tracking Quest - Suramar Teleport"] = {
223837,
},
["Archäologieprojekt"] = {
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
["Betörter Verdorrter fortgeschritten"] = {
223847,
},
["Fortgeschrittener Aura-Timer für verdorrten Wächter"] = {
223862,
},
["Azuregos beschworen"] = {
223863,
},
["Azuregos beschworen abbrechen"] = {
223864,
},
["Pirscher beschwören kosmetische Aura"] = {
223870,
},
["Assassinen rufen"] = {
223924,
223925,
223926,
},
["Verbündeten verwandeln"] = {
223892,
223943,
},
["Der Dunkelheit anheimfallen"] = {
223898,
},
["Illusionäre Tarnung"] = {
223901,
223931,
339508,
339509,
339515,
345391,
},
["Azuregos' Kanalisierung"] = {
223908,
},
["Schwacher Geist"] = {
223915,
},
["Schädel der Man'ari Wanderungsaura"] = {
223917,
},
["Verderbtes Totem"] = {
223918,
},
["Ritual der Verdammnis"] = {
1223521,
1224070,
},
["Höhlenlicht"] = {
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
["Seele auflösen"] = {
223932,
},
["Schwankende Loyalität"] = {
223934,
},
["Verbündeter der Dunkelheit"] = {
223935,
},
["Spielercharakter anpingen"] = {
223936,
241599,
247496,
250017,
},
["Trilliax' Tod, kosmetisch"] = {
223945,
},
["Halstrennerschlag"] = {
223948,
},
["Schlickausbruch"] = {
223955,
223958,
},
["Flug nach Acherus"] = {
223962,
},
["Kill Credit: \"The Fox and the Hound, Part 2, Defend Fox\""] = {
223969,
},
["Kill Credit: \"The Fox and the Hound, Part 2, Confront Fox Starter\""] = {
223970,
},
["Schnelligkeit des Jägers"] = {
223971,
247145,
},
["[DND] Resume Step Pointer"] = {
223973,
},
["Blick der Verdammten"] = {
223974,
},
["Kosmetisch - Buch lesen"] = {
223977,
1224600,
},
["Set: Heldenhafter Geißelerbe"] = {
223981,
},
["Set: Dunkle Runen der Tapferkeit"] = {
223982,
},
["Set: Thassarians Eroberung"] = {
223983,
},
["Set: Koltiras Eroberung"] = {
223984,
},
["Set: Geißelfürst"] = {
223986,
},
["Set: Magmaplatten"] = {
223988,
},
["Set: Elementiumtodesplatten"] = {
223989,
},
["Set: Nekrotische Knochenplatten"] = {
223990,
},
["Bedrohung 1 - 15 Meter"] = {
223991,
},
["Set: Verlorene Katakomben"] = {
223992,
},
["Set: Allesverschlingender Schlund"] = {
223993,
},
["Set: Zyklopischer Schrecken"] = {
223995,
},
["Gespräch: Quest beendet"] = {
224002,
},
["Bedrohung 1 - 40 Meter"] = {
224006,
},
["Set: Roter Kranich"] = {
224011,
},
["Feuerzauberset"] = {
224012,
},
["Sonnenrenner beschwören"] = {
224013,
},
["Set: Heilige sieben Siegel"] = {
224014,
},
["Animkit - Knien und streicheln"] = {
224016,
},
["Set: Stoischer Blick"] = {
224017,
},
["Auge des Hurrikans"] = {
224019,
},
["T19-Set für Dämonenjäger"] = {
224022,
},
["Verhör"] = {
224026,
345989,
347949,
353414,
},
["Virinya freigeschaltet"] = {
224027,
225693,
},
["Tempomantin Virinya erschaffen Stärkungszauber Auslöser"] = {
224029,
},
["Anmut des Tempomanten"] = {
224030,
},
["100% Schadensverringerung"] = {
224031,
},
["Verwandlungstimer"] = {
224032,
},
["Ovin freigeschaltet"] = {
224045,
225696,
},
["Flammenwirker Ovin erschaffen Stärkungszauber Auslöser"] = {
224046,
},
["Krosus taucht unter"] = {
224051,
},
["Kosmetisch - Wächterinnenhöhlenlicht (Skalierung x0,15)"] = {
224052,
},
["Kosmetisch - Orangefarbenes Wächterinnenhöhlenlicht (Skalierung x0,50)"] = {
224054,
},
["Teufelssaurierstampede"] = {
224060,
224061,
},
["Leichnam plündern"] = {
224063,
},
["Welle des Blutes"] = {
224067,
224070,
249259,
249264,
},
["Tapferkeit des Weltenbrechers"] = {
224068,
},
["Kerzenlicht"] = {
224071,
449487,
464059,
},
["Teufelssaurierbiss"] = {
224074,
},
["Ungeziefer vernichten"] = {
224083,
},
["Ungeziefer exterminieren"] = {
224084,
},
["Lichtgebundenes Objekt entdeckt"] = {
224097,
},
["Macht der Reiter"] = {
224099,
224100,
224101,
224104,
},
["Velen legt Rakeesh ab"] = {
224102,
},
["Klarheit der Vision"] = {
224106,
},
["Aufnehmen"] = {
224108,
272686,
468174,
},
["Persönliche Phase sofort verschwinden lassen - Hexenmeister - Darrowehr"] = {
224110,
},
["Würstchen am Spieß"] = {
224113,
369912,
462641,
},
["Blitzexplosion Bereitschaftsaura"] = {
224117,
},
["Blitzexplosionskontrolle"] = {
224118,
},
["Leyatem"] = {
224120,
},
["Blitzexplosionsaura"] = {
224121,
},
["Eisige Schneide"] = {
247240,
},
["Rote Fontäne"] = {
224129,
},
["Zauberschutze, Siegel und die Lebensart der Nachtgeborenen"] = {
224130,
},
["Gießen, kosmetisch"] = {
224131,
},
["Verzerrte Runenbindungen"] = {
224132,
},
["Wildheitsaura"] = {
224134,
224581,
224587,
224597,
224628,
224636,
},
["Fließende Nebel"] = {
224141,
224142,
},
["Schnelle Jagd"] = {
224143,
},
["Persönliche Phase sofort verschwinden lassen - Frostmagier"] = {
224152,
},
["Flugroute gewähren"] = {
224156,
},
["Absorbiert Macht"] = {
224159,
224360,
},
["Neugieriger Manasäbler freigeschaltet"] = {
224163,
225698,
},
["Muskelkraft des Ettin"] = {
224165,
224167,
},
["Sänfte anpingen"] = {
224168,
},
["Infusion des Meisterjägers"] = {
224170,
224172,
224173,
},
["Höllenbestie erschaffen, kosmetisch"] = {
224174,
},
["Wildes Umherlaufen"] = {
224176,
},
["Persönliche Phase sofort verschwinden lassen - Heiligpaladin"] = {
224180,
},
["Quest starten - Ein vergessener Feind"] = {
224183,
224220,
},
["Quest starten - Augen des Drachen"] = {
224184,
224221,
},
["Kaltarra Questgeber Backup"] = {
224185,
},
["Warpwandeln"] = {
224186,
224187,
},
["Leylinienmeisterschaft"] = {
224189,
224565,
},
["Truppenlieferung - Erschaffung unterdrücken"] = {
224190,
},
["Rabenkrones Vermächtnis starten"] = {
224191,
},
["Motte"] = {
224192,
},
["Wolkenschlange"] = {
224195,
},
["Qualle"] = {
224198,
271669,
299587,
299613,
},
["Manakätzchen"] = {
224202,
261366,
261367,
261368,
261369,
},
["Traumpfadgeist"] = {
224203,
224207,
},
["Fisch"] = {
224208,
},
["Segen der Einäscherung"] = {
224210,
},
["Quest starten - Bändigung des heiligen Feuers"] = {
224212,
},
["Quest starten - Entfesselte Gerechtigkeit"] = {
224213,
},
["Angelziel beschwören"] = {
224214,
},
["Quest starten - Die Nexuskammer"] = {
224215,
224224,
},
["Quest starten - Bändigung des Arkanen"] = {
224222,
},
["Quest starten - Entfesselte Arkanenergie"] = {
224223,
},
["Segen des Berges"] = {
224226,
},
["Segen der Schnelligkeit"] = {
224228,
},
["Talfurions Wirken"] = {
224231,
},
["Rebgarten-Minispiel, Verfolgungsaura"] = {
224237,
},
["Stapel von Verfolgungsaura des Rebgarten-Minispiels entfernen"] = {
224238,
},
["7.0 Order Campaign - Dalaran Aura"] = {
224240,
},
["Schattenritzen"] = {
224241,
},
["Rückkehr zur Teufelshammer: Asha Rabenruf 02 - Beschwören"] = {
224244,
},
["Den Feind verfolgen A"] = {
224245,
},
["Danica die Erlöserin beschwören"] = {
224250,
},
["Den Feind verfolgen B"] = {
224251,
},
["Den Feind verfolgen C"] = {
224252,
},
["Kosmetisch: Arkanbeschuss, Einschlag"] = {
224254,
},
["Rückkehr zur Teufelshammer: Questannahme 01"] = {
224255,
},
["Golemaktivierung"] = {
224256,
},
["Puckschuss"] = {
224265,
},
["Leerensaat"] = {
224269,
},
["Erhabener"] = {
224270,
224271,
224272,
},
["Kill Credit: Meet Khadgar in Karazhan"] = {
224275,
},
["Schattendämonen"] = {
224277,
},
["Cosmetic Dissolve - Farthing"] = {
224283,
},
["Rückkehr zur Kammer der Schatten: Valeera Sanguinar 02 - Beschwören"] = {
224286,
},
["Rückkehr zur Kammer der Schatten: Quest annehmen 01"] = {
224288,
},
["Abandon Quest - Priest - Light and Void"] = {
224295,
},
["Nachtenergie"] = {
224299,
224303,
},
["Unvollendetes Totem"] = {
228494,
},
["Taxipfad"] = {
224318,
308187,
323773,
},
["Wichtelbeschwörungen"] = {
224319,
235119,
},
["Schildschlag!"] = {
224324,
},
["Cosmetic Arc Well Look"] = {
224325,
},
["Akolythen beschwören"] = {
224338,
},
["Vermummten Priester beschwören"] = {
224339,
},
["Dämmerwache mit Macht erfüllen"] = {
224348,
},
["Quest abbrechen"] = {
224352,
230405,
261584,
261585,
262779,
262780,
262792,
263166,
270990,
272387,
273171,
274630,
275694,
290324,
290326,
290327,
290329,
290330,
290331,
300148,
301724,
313456,
316619,
316683,
319969,
321682,
324924,
344683,
344684,
345038,
346563,
346567,
346765,
356887,
456343,
1293188,
1293284,
},
["Dienerfähigkeit, Butler, Ausruf 02"] = {
224355,
},
["Nächte abbrechen"] = {
224357,
},
["PvE-Vorlage vorladen, persönliche Phase"] = {
224367,
},
["Persönliche Phase der PvE-Vorlage sofort verschwinden lassen"] = {
224368,
},
["Dienerfähigkeit, Manie, Ausruf 01"] = {
224386,
},
["Vorlage: Ulthalesh"] = {
224395,
224396,
224405,
224651,
224652,
224653,
228646,
},
["Gespräch: TEST"] = {
224400,
},
["Verstärkt mich - Warpwandeln"] = {
224404,
},
["Paddlernudelsuppe"] = {
224406,
},
["Gegrillter Gamalost und Arkussuppe"] = {
224407,
},
["Fischstäbchen"] = {
224408,
},
["Hirschmett im Maismantel"] = {
224409,
},
["Würzige Winzerhefepaste auf Toast"] = {
224410,
},
["Käseüberbackenes Röstbrot"] = {
224411,
},
["Unsichtbarer Kanalisierungsstrahl"] = {
224413,
390451,
423227,
},
["Verstärkt mich - Leylinienmeisterschaft 01"] = {
224414,
},
["Verstärkt mich - Leylinienmeisterschaft 02"] = {
224415,
},
["Verstärkt mich - Leylinienmeisterschaft 03"] = {
224416,
},
["Verstärkt mich - Leylinienmeisterschaft 04"] = {
224417,
},
["Verstärkt mich - Leylinienmeisterschaft 05"] = {
224418,
},
["Verstärkt mich - Leylinienmeisterschaft 06"] = {
224419,
},
["Verstärkt mich - Leylinienmeisterschaft 07"] = {
224420,
},
["Verstärkt mich - Leylinienmeisterschaft 08"] = {
224421,
},
["Vantusrunen unterdrücken"] = {
224422,
},
["Uralte Axt"] = {
224426,
224427,
},
["Uralte Klinge"] = {
224428,
},
["Kosmetische Nutzung, Standschleife"] = {
224439,
},
["Fraktionswechsel"] = {
224443,
},
["Brutling beschwören"] = {
224445,
},
["Saugen"] = {
255725,
},
["Giftspeien"] = {
224464,
},
["Energieaura"] = {
224470,
},
["Energieaurazustand 02"] = {
224472,
},
["Aus dem Tausendwintersee teleportieren"] = {
224517,
},
["Glevenangriff"] = {
224518,
},
["Teleportieren - AFK"] = {
224520,
},
["Eiserne Verteidiger anpingen"] = {
224545,
},
["Worgen Conversation"] = {
224546,
},
["Himmelsbrandmal"] = {
224560,
},
["Manawyrm ermächtigen"] = {
224562,
},
["Erhitzungswarnung"] = {
224592,
},
["Dämonischer Spurt"] = {
224596,
},
["Kriegsgleve L"] = {
224622,
224623,
},
["Himmelskrachen"] = {
224632,
},
["Heraufwogendes Stampfen"] = {
224646,
},
["Titel aktualisieren"] = {
224648,
},
["Astrologe der Nachtgeborenen beobachtet Planeten"] = {
224655,
},
["Teufelsfeuergeschoss"] = {
232897,
233733,
233753,
},
["Ruf der Brut"] = {
224661,
438877,
438879,
438883,
},
["Toxin des boshaften Spinnlings"] = {
224663,
},
["Teleport: Falanaar"] = {
224669,
},
["Teleport: Das Mondsichelforum"] = {
224670,
},
["Teleport: Die Zwielichtrebgärten"] = {
224674,
},
["Ranzana anpingen"] = {
224676,
},
["Kosmetisch - Betäubung (Permanent - nur Kopfwirbel, am Scheitel angebracht)"] = {
224686,
},
["Blaue Fontäne"] = {
224690,
},
["Grüne Fontäne"] = {
224691,
323568,
1216108,
},
["Frostfontäne"] = {
224692,
381588,
},
["Pfeilschnelles Schlitzen"] = {
224698,
329516,
},
["Strandgut schleudern"] = {
224707,
224709,
},
["Lavabrunnenfontäne"] = {
224710,
},
["Dummy Ailen Ping"] = {
224714,
},
["Kavallerieangriff"] = {
224732,
},
["Credit: Bestechung von Arluin/Mana verbraucht 2"] = {
224742,
},
["Analysieren"] = {
261376,
261377,
273257,
},
["Raubvogel"] = {
224764,
},
["Zauberschutz der Ersten Arkanistin"] = {
224772,
},
["Ruf des Scharfrichters"] = {
224776,
224778,
224779,
},
["Skelett anpingen"] = {
224780,
},
["Kalecgos geht"] = {
224784,
},
["Daglopritt visuell"] = {
224785,
},
["Aura: Abklingzeit Verhört"] = {
224789,
},
["Arkanes Leuchten"] = {
224792,
},
["Stasis des Herz des Lichts"] = {
224793,
224802,
},
["Himmelskalb, passiv"] = {
224796,
},
["Himmelskalb, regelmäßig"] = {
224797,
},
["Astralatem"] = {
387401,
},
["Für die Horde!"] = {
251500,
261586,
264299,
289061,
425747,
472305,
},
["Nachtgeborener liest Buch, kosmetisch"] = {
224814,
},
["Rasendes Stampfen"] = {
224817,
},
["Brunnentauchgang"] = {
224820,
},
["Phase 1 - Kristallhinweis"] = {
224822,
},
["Eindämmungsfeld"] = {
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
1258595,
},
["Erde beschwören"] = {
224826,
},
["Verstärkt mich - Zauberschutz der Ersten Arkanistin"] = {
224828,
},
["Ritual des Scharfrichters"] = {
224834,
224835,
224844,
},
["Den Sturm rufen"] = {
224842,
224846,
224847,
224848,
246243,
376046,
376097,
376332,
381305,
},
["Manakugel, visuell"] = {
224840,
},
["Anmut des Meeres"] = {
224841,
},
["Illidari Stand Summoned Demon Hunters: Teleport Visual"] = {
224843,
},
["Raptorverwandlung"] = {
224845,
},
["Netherkerker"] = {
224851,
224853,
224855,
224872,
},
["Elementarraptorverwandlung"] = {
224854,
428470,
},
["Schattenhafter Geistererscheinungszustand, blau"] = {
224864,
264067,
},
["Nach Un'Goro teleportieren"] = {
224877,
},
["Nach Donnerfels teleportieren"] = {
224878,
291609,
},
["Zum Smaragdgrünen Traumpfad teleportieren"] = {
224879,
294044,
},
["Zu den Grizzlyhügeln teleportieren"] = {
224880,
},
["Arkanes Kanalisierungsgeschoss"] = {
224885,
},
["Trol'kalars Spalten"] = {
224888,
},
["Aus Un'Goro teleportieren"] = {
224889,
225589,
},
["Aus Donnerfels teleportieren"] = {
224891,
},
["Aus dem Smaragdgrünen Traumpfad teleportieren"] = {
224893,
},
["Aus den Grizzlyhügeln teleportieren"] = {
224894,
},
["Azgalors Einführungsgebrüll"] = {
224899,
},
["Turm zerstört 3"] = {
224905,
},
["Gespräch bei Azgalors Landung"] = {
224906,
},
["Teufelsmeteorschwarm"] = {
224908,
224912,
},
["Gespräch bei Azgalors Kampf"] = {
224909,
},
["Gespräch bei Azgalor auf 25%"] = {
224910,
},
["Gespräch bei Azgalors Tod"] = {
224911,
},
["Warteschlange für die Ummauerte Stadt"] = {
224915,
},
["Warteschlange für das Arkane Sanktum"] = {
224916,
},
["Warteschlange für den Kaiserstieg"] = {
224917,
},
["Warteschlange für die Erzraffinerie"] = {
224918,
},
["Warteschlange für die Schwarze Schmiede"] = {
224919,
},
["Warteschlange für die Eiserne Fertigung"] = {
224920,
},
["Warteschlange für Schwarzfausts Schmelztiegel"] = {
224921,
},
["Warteschlange für die Höllenbresche"] = {
224922,
},
["Warteschlange für die Hallen des Blutes"] = {
224923,
},
["Warteschlange für die Bastion der Schatten"] = {
224924,
},
["Warteschlange für die Höhe des Zerstörers"] = {
224925,
},
["Warteschlange für das Schwarze Tor"] = {
224926,
},
["Schamanen des Irdenen Rings beschwören"] = {
224927,
},
["Kopfjäger der Dunkelspeere beschwören"] = {
224928,
},
["Auslöser für Il'gynoths Rückstoß"] = {
224929,
},
["Il'gynoths Rückstoß"] = {
224930,
},
["Illidan beschwören"] = {
224931,
224932,
226792,
},
["Korallenrücken reiten"] = {
224935,
},
["Verderbter Machtkristall"] = {
224936,
},
["CHANGE FINAL WORLD TAB LOC TO 1220 Aus Rabenkrones Vermächtnis teleportieren"] = {
224940,
},
["An der Schwelle des Todes"] = {
224941,
},
["Wille der Legion"] = {
224944,
},
["Gespräch am Klippenfuß"] = {
224945,
},
["Gespräch: Zu Sylvanas"] = {
224946,
},
["Szene Phase 2"] = {
224947,
},
["Portalankunftsgespräch"] = {
224948,
},
["Gespräch zum Kristallhinweis von Thrall"] = {
224950,
},
["Gespräch am Phasenende"] = {
224951,
},
["Kriegerhelden von Donnerfels beschwören"] = {
224952,
},
["Dunkle Waldläufer beschwören"] = {
224954,
},
["Höllenfeuerkanonen, regelmäßig 1"] = {
224956,
},
["Höllenfeuerkanonen, regelmäßig 2"] = {
224958,
},
["Höllenfeuerkanonen, regelmäßig 3"] = {
224960,
},
["Unendlicher Abgrund"] = {
224976,
},
["Gleven"] = {
224980,
225197,
226365,
289465,
},
["Teufelsstarren"] = {
224982,
248486,
},
["Echo von Falanaar"] = {
224986,
224987,
},
["Warteschlange für das Szenario im Arkus"] = {
224994,
},
["Szene Phase 3 abgeschlossen"] = {
224996,
},
["Szene Phase 3"] = {
224998,
},
["Spinnenwurf"] = {
452227,
},
["Spinne"] = {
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
["Unter Deck"] = {
225004,
},
["Aluneth is Hostile Aura"] = {
225015,
},
["Spinnen!"] = {
225017,
},
["Aegwynns Kristalle der Bindung"] = {
225020,
225027,
225028,
225030,
},
["Insekten schocken"] = {
225024,
},
["Platziert die uralte Schriftrolle von Meitre"] = {
225023,
225025,
225026,
},
["Verstok beschwören"] = {
225029,
},
["Beschwörung aufrechterhalten: Iadreth"] = {
225034,
},
["Alptraummakel"] = {
225048,
},
["Illidan Test Spell 01"] = {
225054,
},
["Baumbeben"] = {
225058,
},
["Champion: Marin Noggenfogger"] = {
225061,
},
["Baumsturm 1"] = {
225063,
},
["Baumsturm 2"] = {
225064,
},
["Baumsturm 3"] = {
225065,
},
["Baumsturmauren anwenden"] = {
225066,
},
["Mit Lebensessenz erfüllen"] = {
225068,
},
["Gespräch bei Krosus auf 75%"] = {
225069,
},
["Gespräch bei Krosus auf 50%"] = {
225070,
},
["Gespräch bei Krosus auf 25%"] = {
225071,
},
["Vorbereitung auf Beschaffungsszenario für Schutzkrieger"] = {
225072,
},
["Spielerbenutzeroberfläche sperren"] = {
225074,
},
["Gedankenleere"] = {
225076,
},
["Champion: Flottenadmiral Tethys"] = {
225077,
},
["Vorbereitung auf Beschaffungsszenario für Waffenkrieger"] = {
225086,
},
["Champion: Lord Rabenholdt"] = {
225088,
},
["Aura: Hodir Hochbewegung 1"] = {
225090,
},
["Umarmung der Aspekte"] = {
225092,
},
["Horde Aggro Area Trigger Large"] = {
225098,
},
["Allianzaggro-Gebietsauslöser, groß"] = {
225099,
},
["Teuflischer Teleport"] = {
225103,
},
["Gespräch zu Krosus' Tod"] = {
225106,
},
["Quest löschen"] = {
225108,
225113,
233096,
378000,
409235,
1234949,
1248080,
},
["Gespräch zu Phase 5: Schlucht"] = {
225109,
},
["Gespräch mit Tyrande"] = {
225111,
},
["Tyrande anpingen 0"] = {
225112,
},
["Himmelssprung nach Val'sharah"] = {
225114,
225115,
},
["_JKL - SQL Reference"] = {
225121,
},
["Kristalline Schockwelle"] = {
225716,
1233411,
1233416,
1243721,
1279371,
},
["Accelerando"] = {
225719,
},
["Köstlicher Kuchen!"] = {
225723,
231290,
},
["Arkaner Hieb"] = {
385343,
},
["Gelassenheit des Nachtbrunnens"] = {
225724,
},
["Voraussicht"] = {
342968,
345324,
345345,
350124,
350135,
384861,
384862,
384863,
384864,
384865,
},
["Perfider Pakt"] = {
225774,
},
["Die Verheerte Küste betreten - Horde"] = {
225143,
},
["Die Verheerte Küste betreten"] = {
225144,
},
["Ablegen zur Verheerten Küste, Client-Szene"] = {
225147,
},
["Einführungsszene"] = {
225150,
228719,
},
["Alles oder nichts: Oculeth-Teleportation"] = {
225154,
},
["Questannahme: Alles oder nichts"] = {
225159,
},
["Himmelssprung nach Azsuna"] = {
225162,
225163,
},
["Feuerhunde beschwören"] = {
225164,
225165,
225174,
225175,
},
["Teufelsloheneruption"] = {
225166,
225169,
225171,
},
["Feuerlord beschwören"] = {
225172,
225178,
},
["Growing Egg Sac Cosmetic"] = {
225204,
225259,
},
["Unerschütterlicher Angriff"] = {
225207,
225208,
},
["Abandon Quest - Grommash Pre-Launch"] = {
225209,
},
["Immunität - Arkan"] = {
225210,
},
["Vehicle Boot Spell - Cancel Immunity"] = {
225211,
},
["Auslöser: Schattenfrucht, visuell"] = {
225213,
},
["Auslöser: Geläutertes Wasser, visuell"] = {
225216,
},
["Auslöser: Nachtlilie, visuell"] = {
225217,
},
["Dunkler Mehrfachschuss"] = {
225218,
},
["Himmelssprung nach Sturmheim"] = {
225219,
225220,
},
["Tückischer Schnitt"] = {
225222,
},
["Raketen!"] = {
225228,
225229,
},
["Himmelssprung nach Suramar"] = {
225232,
225233,
},
["Letztes Gespräch"] = {
225234,
225236,
225242,
277266,
},
["Gespräch: Welle 1 tot"] = {
225239,
},
["Turbospalten"] = {
225240,
225241,
},
["Überprüfung für die Bestechung von Arluin"] = {
225244,
225245,
},
["Leylinienknoten in der Nähe aktivieren"] = {
225246,
},
["Prüfung der Nährung von Theryn"] = {
225248,
},
["Aluneth Freed Explosion"] = {
225253,
},
["Manaverbrauch für KI-Zauber"] = {
225257,
},
["Giftigen Spinnling beschwören"] = {
225260,
225261,
225262,
},
["Manaverbrauch für KI-Zauber 2"] = {
225264,
},
["KI-Zauber 'Theryn nähren'"] = {
225265,
},
["Lied der Flamme"] = {
1228226,
},
["Zauber zum freiwilligen Fahrzeugausstieg - Immunität abbrechen"] = {
225293,
},
["Aura abbrechen: Energie sammeln"] = {
225299,
},
["Warlock Tomb Scene"] = {
225301,
},
["Tomb of Sargeras: Fell Off Teleport Back"] = {
225303,
},
["Schreiben"] = {
225305,
},
["Tiefer Schlitzer"] = {
225309,
225310,
225312,
},
["Cosmetic - Chaos Portal"] = {
225314,
},
["Adler Flugknotenpunkte lehren"] = {
225315,
},
["Wut des Drachen"] = {
225324,
225325,
},
["Schuppi gefangen"] = {
225326,
},
["Schuppi vom Fisch getroffen"] = {
225327,
},
["Trost im Licht"] = {
225328,
},
["Auserwählter, visuell"] = {
225330,
},
["Beschwörung aufrechterhalten: Thalyssras Wächter 01"] = {
225331,
},
["Thalyssras Wächter beschwören 01"] = {
225332,
},
["Arluins Wächter beschwören 01"] = {
225333,
},
["Beschwörung aufrechterhalten: Arluins Wächter 01"] = {
225334,
},
["Illidan Sturmgrimm"] = {
225336,
},
["Arluin 01, Gebietsauslöser"] = {
225337,
},
["Thalyssra 01, Gebietsauslöser"] = {
225338,
},
["Safety in the Shadows"] = {
225339,
},
["Blinde Augen"] = {
225342,
},
["Ausgelaugter Leichnam"] = {
225345,
},
["Auren abbrechen beenden"] = {
225350,
},
["Buchaura 1"] = {
225351,
},
["Buchaura 2"] = {
225352,
225353,
},
["Max Moon Guard Rep"] = {
225354,
},
["Bedrohliches Brüllen"] = {
225358,
},
["Echoaura 1"] = {
225359,
},
["Echoaura 2"] = {
225360,
225361,
},
["Energieverfolger für erste Vogelverwandlung"] = {
225364,
},
["Benommenheit nicht möglich"] = {
225367,
},
["Barrierenaura 1"] = {
225369,
},
["Barrierenaura 2"] = {
225370,
225371,
},
["Energieverfolger für Vogelverwandlung"] = {
225375,
},
["Zauber für Spinnenverwandlung"] = {
225376,
},
["Phase 02: Wächter rennen zur Tür"] = {
225377,
225378,
},
["Blut spucken"] = {
225379,
225380,
225381,
225382,
225383,
225384,
225385,
},
["Zauber für Vogelverwandlung"] = {
225386,
},
["Energieverfolger für Spinnenverwandlung"] = {
225387,
},
["Grünes Teufelslicht"] = {
225392,
},
["Skyjumping - Vehicle State Done - JMC"] = {
225394,
},
["Platzieren..."] = {
225402,
449461,
1283828,
},
["Blinzelopfer anpingen"] = {
225403,
},
["Delas' Schwur"] = {
225421,
},
["Magisches Plüschtier"] = {
225422,
},
["Erhebt Euch, Paladin"] = {
225423,
225426,
},
["Ziel von Raserei suchen"] = {
225424,
},
["Hungernde Raserei"] = {
225425,
225509,
225511,
},
["Selbstbetäubung + visuell"] = {
225431,
},
["Verheerende Winde, kosmetisch"] = {
225437,
225438,
225439,
225441,
},
["Zeitecho-Wartezustand - Arkanetischer Ring"] = {
225471,
},
["Kosmetischer Kannibalismus"] = {
225476,
},
["Alles brennt!"] = {
225479,
},
["Magische Schriftrolle"] = {
225480,
},
["Erbittertes Zerfetzen"] = {
225484,
},
["Zielausschließende Aura"] = {
225486,
},
["Magisches Buch"] = {
225491,
},
["Szenario im Tempel von Elune starten"] = {
225492,
},
["Llorian freigeschaltet"] = {
225493,
227086,
},
["Zeitecho-Wartezustand - Delphurische Strahlen"] = {
225494,
},
["Artifact Lootable"] = {
225496,
},
["Verderbte Infusion"] = {
225497,
225503,
},
["Can Cast Bad Ritual"] = {
225498,
},
["Conversation - Warrior Havi Intro"] = {
225499,
},
["Dämonenangriff, Clientszene"] = {
225500,
225644,
226700,
226847,
},
["Kanonenkugeln-Szene"] = {
225502,
},
["Cancel Wounds All Around"] = {
225504,
},
["Zeitecho, Wartestatus - Permeliative Folter"] = {
225507,
},
["Zeitecho, Wartestatus - Epocherische Kugel"] = {
225508,
},
["Wachsamer Schuss"] = {
225510,
},
["Glyphe 'Herbstliches Wachstum'"] = {
233059,
},
["Rasereipirscher beschwören"] = {
225566,
},
["Ehrenmedaille"] = {
393075,
432163,
},
["Teleportlinsenverwandlung KLEIN"] = {
225569,
},
["Stalker Ping Hungerer"] = {
225570,
},
["Beschwörung des Schafs fehlgeschlagen"] = {
225572,
},
["Champion: Thassarian"] = {
225575,
},
["Grat der Lachenden Winde"] = {
225576,
},
["Champion: Nazgrim"] = {
225577,
},
["Aus dem Nachtbrunnen trinken"] = {
225579,
},
["Champion: Koltira"] = {
225580,
},
["Sturmgebräu: Abbrechen"] = {
225581,
},
["Suramarportalverhinderung 04"] = {
225584,
},
["Champion: Thoras Trollbann"] = {
225587,
},
["Vorrangiges Ziel"] = {
225591,
1242343,
},
["Zum Hordenpirscher teleportieren"] = {
225594,
228798,
290400,
},
["Magischer Stuhl"] = {
225612,
},
["Writhing Egg Sac Ping"] = {
225618,
},
["Credit markieren: Aerodel"] = {
225625,
},
["Todesrittersockel"] = {
225626,
},
["Aerodel beschwören"] = {
225628,
},
["E.M.P. platzieren"] = {
225629,
},
["EMP, visueller Zustand"] = {
225630,
225631,
225632,
226022,
},
["Sprecht mit Allari"] = {
225648,
},
["Rabenwehrrandale - Hinausteleportieren, Tor"] = {
225651,
},
["Schatz"] = {
225652,
257826,
},
["Grüße"] = {
225656,
},
["Bedrohen"] = {
225657,
271017,
272475,
272497,
1221560,
1231084,
1246747,
1277595,
1290628,
1327579,
},
["Gnom bedrohen"] = {
225658,
},
["Heldenfähigkeit"] = {
225660,
},
["Cancel Finale Cutscene"] = {
225661,
},
["Glitzerfell"] = {
225664,
},
["Suramarportalverhinderung 05"] = {
225666,
},
["Wuuuusch!"] = {
225668,
},
["Zauber umkehren, Roc-Auslöser (DÄMONENERZEUGER)"] = {
225671,
},
["Suramarportalverhinderung 06"] = {
225674,
},
["Halunken der Nachtgeborenen nähren"] = {
225677,
225690,
},
["Markierung"] = {
225681,
229939,
278475,
285955,
345080,
423422,
423444,
423450,
423454,
},
["Seht, eine Waffe der Ahnen"] = {
225684,
},
["Nichts zu sehen"] = {
225685,
},
["Druid Weapon Reaction"] = {
225686,
},
["Scythe Chat"] = {
225689,
},
["Champion: Hochinquisitorin Weißsträhne"] = {
225692,
},
["Claws of Ursoc Chat"] = {
225694,
},
["Fänge von Ashamane"] = {
225695,
225709,
},
["G'hanir Chat"] = {
225697,
225714,
},
["Champion: Moderdarm"] = {
225701,
},
["Dämon bändigen"] = {
225702,
},
["Champion: Amal'thazad"] = {
225703,
},
["Champion: Darion Mograine"] = {
225705,
},
["Kosmetisch - Wichtel beschwören"] = {
225706,
},
["Ursocs Klauen"] = {
225707,
},
["Ruf des Ascher"] = {
225708,
},
["Zeitecho, Wartestatus - Konflexive Explosion"] = {
225711,
},
["Zeitecho, Wartestatus - Übergreifende Singularität"] = {
225712,
},
["Wächtereule aktivieren"] = {
225728,
463466,
},
["Frostverzauberung"] = {
225729,
},
["Arkane Verzauberung"] = {
225730,
},
["Squirkys Blase"] = {
225740,
},
["Entfernung von Squirkys Blase"] = {
225741,
},
["Exit Portal Convo"] = {
225742,
},
["Legionsportal von Niskara"] = {
225745,
},
["Zum Kriegsspeer teleportieren"] = {
225747,
},
["Zum Sturmschild teleportieren"] = {
225748,
},
["Wild auf den Kampf"] = {
225750,
225751,
},
["Squirky - Passiv"] = {
225755,
},
["Squirky, Ziel suchen"] = {
225756,
},
["Squirky anvisiert"] = {
225757,
},
["Ysera, visuell"] = {
225758,
},
["Sicherer Ausgangsteleporter"] = {
225759,
226060,
274682,
275024,
},
["Ebenhorn, Fass verlassen"] = {
225760,
},
["Verteidigungsmatrix freigeschaltet"] = {
225773,
225775,
},
["Teuflischer Lohn"] = {
225776,
},
["Arbeiter-Intro, Ebenhorn-Gespräch"] = {
225779,
},
["Zaubersplitter"] = {
225780,
},
["Kosmetische Kanalisierung"] = {
225782,
1267034,
},
["Kosmetische Kanalisierung, visuell"] = {
225783,
},
["Verbündetenangriff 01"] = {
225785,
},
["Verbündetenangriff 02"] = {
225786,
225789,
225791,
225793,
},
["Zeichen des Kriegers"] = {
225787,
},
["Verbündetenangriff 03"] = {
225792,
},
["Ebenhorn geht"] = {
225794,
},
["Säulen der Nacht"] = {
225805,
225806,
},
["Arkanwäsche"] = {
225820,
},
["Kitz verscheuchen"] = {
225827,
253715,
},
["Nachtschimmerirrwisch"] = {
225836,
},
["Wachtraum"] = {
225835,
225838,
225839,
278958,
392221,
392223,
},
["Wo Arthas seinen Vater tötete"] = {
225841,
},
["Manasturmeffekte - Tornado"] = {
225842,
},
["Manasturmeffekte - Knistern"] = {
225844,
},
["Nach Spielern suchen"] = {
225848,
312056,
312057,
},
["Send Reset Event"] = {
225849,
},
["Illidan stürzt zu Boden"] = {
225850,
},
["Aktive Fähigkeit der Leiste hinzufügen"] = {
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
["Arrival Event"] = {
225918,
},
["Teleport: Altar des Kron"] = {
225920,
},
["Cosmetic - Chef's Hat visual for Hozen"] = {
225922,
},
["Ausrichtung StringID - Ausrichtungsbunny"] = {
225923,
},
["_JKL - Global Player Test"] = {
225924,
},
["Arru - Stufe 3"] = {
225930,
},
["Borstenschlund - Stufe 3"] = {
225931,
},
["Krähenschropf der Hungrige - Stufe 3"] = {
225932,
},
["Spirituelle Infusion"] = {
225934,
},
["Sekhan - Stufe 3"] = {
225935,
},
["Schlummer - Stufe 3"] = {
225936,
},
["Iris, kosmetisch"] = {
225937,
},
["Majestätisches Urhorn - Stufe 3"] = {
225941,
},
["In den Smaragdgrünen Traum teleportieren"] = {
225949,
},
["Cosmetic - Secret Weapon Channeling"] = {
225950,
},
["Kosmetisches Geisterbeckenaussehen"] = {
225952,
},
["Xavius' Teleportation in den Smaragdgrünen Traum"] = {
225954,
},
["Tracking Quest - W2 - Dalaran - Talked to Khadgar"] = {
225957,
},
["Abbrechen - Quest löschen"] = {
225959,
226345,
232282,
},
["KI-Zauber - Vargoths Rückzugsort, magisches Buch"] = {
225961,
},
["Blutrünstiger Sprung"] = {
225962,
225963,
},
["Arrived at Odyn's Forge"] = {
225964,
},
["Squirky-Beschwörungsbunny"] = {
225965,
},
["7.0 - Class Hall - All - Armaments - Hunter"] = {
225966,
},
["7.0 - Class Hall - All - Armaments - Death Knight"] = {
225967,
},
["7.0 - Class Hall - All - Armaments - Demon Hunter"] = {
225968,
},
["7.0 - Class Hall - All - Armaments - Druid"] = {
225969,
},
["7.0 - Class Hall - All - Armaments - Mage"] = {
225970,
},
["7.0 - Class Hall - All - Armaments - Monk"] = {
225971,
},
["7.0 - Class Hall - All - Armaments - Paladin"] = {
225972,
},
["7.0 - Class Hall - All - Armaments - Priest"] = {
225974,
},
["7.0 - Class Hall - All - Armaments - Rogue"] = {
225975,
},
["7.0 - Class Hall - All - Armaments - Shaman"] = {
225977,
},
["7.0 - Class Hall - All - Armaments - Warlock"] = {
225978,
},
["7.0 - Class Hall - All - Armaments - Warrior"] = {
225979,
},
["7.0 - Class Hall - All - Seal of Fate - Death Knight"] = {
225980,
},
["7.0 - Class Hall - All - Seal of Fate - Demon Hunter"] = {
225981,
},
["7.0 - Class Hall - All - Seal of Fate - Druid"] = {
225982,
},
["7.0 - Class Hall - All - Seal of Fate - Hunter"] = {
225983,
},
["7.0 - Class Hall - All - Seal of Fate - Mage"] = {
225984,
},
["7.0 - Class Hall - All - Seal of Fate - Monk"] = {
225985,
},
["7.0 - Class Hall - All - Seal of Fate - Paladin"] = {
225986,
},
["7.0 - Class Hall - All - Seal of Fate - Priest"] = {
225987,
},
["7.0 - Class Hall - All - Seal of Fate - Rogue"] = {
225988,
},
["7.0 - Class Hall - All - Seal of Fate - Shaman"] = {
225989,
},
["7.0 - Class Hall - All - Seal of Fate - Warlock"] = {
225990,
},
["7.0 - Class Hall - All - Seal of Fate - Warrior"] = {
225991,
},
["Verlassen des Vorstoßes"] = {
225993,
},
["Aus dem Zirkel entfernt"] = {
225994,
},
["Himmelskalb, passiv 2"] = {
225996,
},
["Evakuieren"] = {
226000,
250404,
278684,
278753,
279114,
279116,
290514,
290515,
319079,
319295,
319760,
434244,
434245,
1239742,
},
["Himmelskalb, passiv 2 - Entfernung"] = {
226001,
},
["Energieschub testen"] = {
226004,
},
["Kosmetischer Leyzauberschutz, visuell"] = {
226007,
},
["Ausgang des Tempels der Jadeschlange"] = {
226008,
},
["Elerethe Intro Convo"] = {
226009,
},
["Terrormoor - Stufe 3"] = {
226010,
},
["Grauschatten - Stufe 3"] = {
226011,
},
["Sehsei - Stufe 3"] = {
226012,
},
["Bahagar - Stufe 3"] = {
226013,
},
["Arkaner Rückruf"] = {
226016,
},
["Erste Druidenverwandlung"] = {
226017,
},
["Schild der Magi"] = {
226023,
226024,
},
["Druidengestalt"] = {
226025,
},
["Arkane Verteidigung"] = {
226033,
},
["Holy Fire Aura - Cosmetic"] = {
226035,
},
["Questunsichtbarkeit 1 sehen"] = {
226041,
},
["Voice of Thunder - Abandon Teleport"] = {
226042,
},
["Voice of Thunder - Abandon"] = {
226043,
},
["Symmetrie der Shivarra"] = {
226318,
},
["Druidenverwandlung"] = {
226046,
},
["Hammer in the Deep - Abandon"] = {
226049,
},
["Hammer in the Deep - Abandon Teleport"] = {
226050,
},
["Brennende Plattenrüstung des Weltenbrechers"] = {
226053,
},
["Schädel der Hingerichteten"] = {
226054,
},
["Interaktionsradius aufheben - 15 Meter"] = {
226058,
},
["Wardens: Outro Conversation (Humanoid)"] = {
226059,
},
["Bogenschmettern"] = {
226061,
},
["Die Elemente unterstützen"] = {
226064,
},
["Dickichtvertreibung"] = {
226074,
},
["Wandelnde Alpträume"] = {
226075,
1313565,
},
["Bodenschmetteraura gestatten"] = {
226086,
},
["Zephyriumladung platzieren - Horde"] = {
226090,
},
["Arluin-Interaktion"] = {
226092,
},
["Zephyriumladung platzieren - Allianz"] = {
226094,
},
["Heroische Waffen: Paladin"] = {
226101,
},
["Leichte Schuppenhandschuhe"] = {
226105,
},
["Leichte Schuppenarmschienen"] = {
226106,
},
["Leichter Schuppengürtel"] = {
226107,
},
["Leichtes Schuppenwams"] = {
226108,
},
["Leichte Schuppenstiefel"] = {
226109,
},
["Schamanische Treter"] = {
226110,
},
["Leichte Schuppenhosen"] = {
226111,
},
["Kettenhalsberge"] = {
226112,
},
["Kettenstiefel"] = {
226113,
},
["Knisternde Schuppenbrustplatte"] = {
226114,
},
["Blaue Kettengamaschen"] = {
226115,
},
["Kettenarmschienen"] = {
226116,
},
["Kettengamaschen"] = {
226117,
},
["Kettenstulpen"] = {
226118,
},
["Kettengürtel"] = {
226119,
},
["Geisterschuppenschulterklappen"] = {
226120,
},
["Kettenschulterstücke"] = {
226121,
},
["Elementarhandschutz"] = {
226122,
},
["Schwere Schuppenstulpen"] = {
226123,
},
["Schwere Schuppenwickel"] = {
226124,
},
["Geisterschuppenkniehosen"] = {
226125,
},
["Schwere Schuppenhosen"] = {
226126,
},
["Geisterschuppenhüftgurt"] = {
226127,
},
["Schweres Schuppenhemd"] = {
226128,
},
["Schwere Schuppenschulterstücke"] = {
226129,
},
["Geisterschuppenwams"] = {
226130,
},
["Geisterschuppenhandschuhe"] = {
226131,
},
["Schwerer Schuppengürtel"] = {
226132,
},
["Geisterschuppenwickel"] = {
226133,
},
["Schwere Schuppenstiefel"] = {
226134,
},
["Schwere Schuppenkapuze"] = {
226135,
},
["Geisterschuppenreif"] = {
226136,
},
["Geisterschuppenstiefel"] = {
226137,
},
["Give Demon Stone to Player"] = {
226138,
},
["Familiar umschmieden"] = {
226140,
},
["Gespräch: Bildet Truppe A aus"] = {
226143,
},
["Ley Infusion Ping"] = {
226152,
},
["Boost 2.0 [Hunter|Beast] - Pacify Pet"] = {
226154,
},
["Boost 2.0 - [InfanterieSpezial] - Kampf verlassen forcieren"] = {
226155,
},
["Mal des Mondgeistes"] = {
226156,
226157,
226158,
},
["Maximalreparatur"] = {
226159,
},
["Ankunft in Meredil"] = {
226160,
226161,
},
["Das vermisste Gefäß: Abbrechen"] = {
226162,
},
["Spirituelle Infusion, Deckung"] = {
226163,
},
["Spiritual Infusion Ping"] = {
226164,
},
["Statik"] = {
253866,
264785,
},
["Volle Breitseite"] = {
226166,
226167,
226168,
},
["Omegadraht erschaffen"] = {
226171,
},
["Kill Credit: Lord Maxwell Tyrosus"] = {
226173,
},
["Forceitem Owlcat Feather"] = {
226176,
},
["Entfesselter Strom"] = {
226181,
226195,
226196,
},
["Roll Trigger"] = {
226179,
226418,
},
["Xavius' Energieschub, Phase 1"] = {
226184,
},
["Xavius' Energieschub, Phase 3"] = {
226185,
},
["Kosmetische Nagawaffenständerform"] = {
226188,
},
["Arkus-Szenario, Finale: Betretet Shal'Aran"] = {
226189,
},
["7.0 Paladin Order Hall Cosmetic - See World Quest Nuke Templar"] = {
226190,
},
["Xavius' Energieschub, Start"] = {
226192,
},
["Xavius' Energieschub, Phase 2"] = {
226193,
},
["Gewundene Tiefe"] = {
226194,
},
["Khadgars Kopf beschwören"] = {
226201,
226202,
},
["Kosmetisch - Große arkane Explosion"] = {
226204,
},
["Dunkles Miasma"] = {
226207,
335699,
335711,
337180,
},
["Kampfgefährte - Abbrechen"] = {
226208,
},
["Überrennen, Aura abbrechen"] = {
226213,
},
["Manifestieren"] = {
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
["Forceitem First Book"] = {
226223,
},
["Forceitem Reward Book"] = {
226224,
},
["Instabile Resonanz"] = {
1228446,
},
["Kodex des ruhigen Gemüts"] = {
226234,
},
["Stefan Frostbart - Rückstoß"] = {
226235,
},
["Felsschild, visuell"] = {
226238,
226239,
226240,
},
["Verdammnis!!!"] = {
226243,
},
["Stefan Frostbart zurückstoßen"] = {
226247,
},
["Himmelshorn"] = {
226252,
226255,
226260,
226268,
},
["Schneefederaura abbrechen"] = {
226253,
},
["Tracking Quest - W2 - Dalaran - Talked to Brann"] = {
226254,
},
["Suramar Portalsäuleneffekt (Bootshaus)"] = {
226261,
},
["Xe'ra-Skybox"] = {
226265,
},
["Die letzte Botschaft: Heiliger Strahl"] = {
226266,
},
["Mächtiger Sauereientferner"] = {
226270,
},
["Kodex der Befehlsgewalt: Ketten"] = {
226272,
},
["Dämonenversklavten Manasäbler befreien"] = {
226280,
226289,
},
["KI-Zauber - Teufelsportal"] = {
226282,
},
["1.000.000 Belagerungsschaden"] = {
226283,
},
["Teleportieren - Allianz"] = {
226284,
},
["Teleportieren - Horde"] = {
226286,
},
["7.0 Demon Hunter Order Hall Cosmetic - See World Quest Nuke Core"] = {
226288,
},
["Banshee-Lichtpunkt"] = {
226299,
},
["Leysteinverderbnis"] = {
226307,
},
["Begleiter - Hirsch"] = {
226308,
},
["Aufgeladenes Modul"] = {
226461,
},
["Adlergeistgestalt"] = {
226319,
},
["Seelenflamme der Stärkung"] = {
226323,
},
["Seelenflamme des Eifers"] = {
226333,
},
["Seelenflamme der Einsicht"] = {
226334,
},
["Seelenflamme der Verjüngung"] = {
226335,
},
["Seelenflamme der Geißelung"] = {
226336,
},
["Dämonenjägerstärkungszauber 6"] = {
226330,
},
["Dämonenjägerimplementierung 6"] = {
226337,
},
["Dämonenjägerimplementierung 7"] = {
226338,
},
["Dämonenjäger-Stärkungszauber 7"] = {
226341,
},
["Pfadfinder der Verheerten Inseln"] = {
226342,
233368,
329288,
},
["Kosmetisch: Nachtgeborene, Goober, visuell"] = {
226343,
},
["Steinzerschmettern"] = {
226347,
},
["Staubiger Stiefel, Credit"] = {
226348,
},
["Hirschtod"] = {
226356,
},
["Flucht aus der Menagerie, Credit"] = {
226358,
},
["7.0 Paladin Order Hall Cosmetic - See World Quest Nuke - Shipment State"] = {
226360,
},
["Tracking Quest - W2 - Dalaran - Jaina Leaves"] = {
226363,
},
["Schattenhafter Geist, visuell"] = {
226366,
250638,
251383,
259678,
},
["Teufelsverätzte Gleven"] = {
226367,
226454,
},
["Hält die Tränen von Elune"] = {
226373,
},
["In die Großen Dunklen Weiten"] = {
226374,
226375,
},
["Begleiter - Mechanisch"] = {
226391,
},
["Begleiter - Hydra"] = {
226395,
},
["Begleiter - Rylak"] = {
226397,
},
["Begleiter - Flussbestie"] = {
226398,
},
["Begleiter - Terrorhorn"] = {
226399,
},
["Begleiter - Grollhuf"] = {
226400,
},
["Dalaran-Szene, Skybox - Legion"] = {
226402,
},
["Dalaran-Szene, Skybox - Auflösen"] = {
226403,
},
["Gluthieb"] = {
226406,
315740,
},
["Nachtfeuer"] = {
357451,
422535,
},
["Cancel Priest Breadcrumb"] = {
226410,
226413,
},
["Opfer beschwören"] = {
226411,
},
["Ebenhorn, Gewölbetür-Gespräch"] = {
226416,
},
["Portal zum Frostfeuergrat vorbereitet"] = {
226417,
},
["Schatztruhenortentdeckung"] = {
226419,
},
["Geschmolzener Boden"] = {
369117,
},
["Böswilligkeit des verderbten Irrwischs"] = {
226446,
},
["Astralprojektion"] = {
226448,
},
["KI-Zauber - Alptraumkristall"] = {
226449,
},
["Einspannen"] = {
373493,
},
["Kosmetisch: Nachtgeborene, Goober, visuell (Geschlossen)"] = {
226453,
},
["Leymeißeln"] = {
226455,
},
["KI-Zauber - Infernowasser"] = {
226456,
},
["Arkanschocker"] = {
226458,
226460,
},
["Infernowasser"] = {
226478,
},
["Blutiges Sekret"] = {
226489,
},
["Teufelsverätzte Gleve 2"] = {
226501,
},
["Client-seitige Szene abspielen: Broxigar haut zu"] = {
226502,
},
["Unsichtbarer Schutz: Abbrechen"] = {
226507,
},
["Mahlzeit teleportieren"] = {
226508,
},
["Feinde aus Luft: Abbrechen"] = {
226509,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Loot - Boss 01"] = {
226523,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Loot - Boss 02"] = {
226524,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Loot - Boss 03"] = {
226525,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Loot - Boss 04"] = {
226526,
},
["DIEB!"] = {
226527,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Loot - Boss 01"] = {
226533,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Loot - Boss 02"] = {
226535,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Loot - Boss 03"] = {
226536,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Loot - Boss 04"] = {
226538,
},
["Mahlzeit, visuell"] = {
226540,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Loot - Boss 01"] = {
226550,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Loot - Boss 02"] = {
226552,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Loot - Boss 03"] = {
226553,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 05"] = {
226555,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 02"] = {
226557,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 03"] = {
226558,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 04"] = {
226560,
},
["Fleischverwandlung"] = {
226562,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Loot - Boss 01"] = {
226564,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 01"] = {
226565,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 02"] = {
226566,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 03"] = {
226567,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 04"] = {
226568,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Loot - Boss 05"] = {
226569,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Loot - Boss 01"] = {
226570,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Loot - Boss 02"] = {
226571,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Loot - Boss 03"] = {
226572,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Loot - Boss 01"] = {
226573,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Loot - Boss 02"] = {
226574,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Loot - Boss 03"] = {
226575,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Loot - Boss 04"] = {
226576,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 01"] = {
226577,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 02"] = {
226578,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 03"] = {
226579,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 04"] = {
226580,
},
["7.0 Dungeon - The Arcway - Bonus Roll Loot - Boss 05"] = {
226581,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 01"] = {
226582,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 02"] = {
226583,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 03"] = {
226584,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 04"] = {
226585,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Loot - Boss 05"] = {
226586,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 01"] = {
226587,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 02"] = {
226588,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 03"] = {
226589,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 04"] = {
226590,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 05"] = {
226591,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 06"] = {
226592,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 07"] = {
226593,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Loot - Boss 08"] = {
226594,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Prompt - Boss 01"] = {
226595,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Prompt - Boss 02"] = {
226599,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Prompt - Boss 03"] = {
226600,
},
["7.0 Dungeon - Black Rook Hold - Bonus Roll Prompt - Boss 04"] = {
226603,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Prompt - Boss 01"] = {
226605,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Prompt - Boss 02"] = {
226607,
},
["7.0 Dungeon - Court of Stars - Bonus Roll Prompt - Boss 03"] = {
226608,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Prompt - Boss 01"] = {
226610,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Prompt - Boss 02"] = {
226611,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Prompt - Boss 03"] = {
226613,
},
["7.0 Dungeon - Darkheart Thicket - Bonus Roll Prompt - Boss 04"] = {
226615,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 01"] = {
226618,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 02"] = {
226619,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 03"] = {
226621,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 04"] = {
226622,
},
["7.0 Dungeon - Eye of Azshara - Bonus Roll Prompt - Boss 05"] = {
226624,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 05"] = {
226625,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 02"] = {
226626,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 03"] = {
226627,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 04"] = {
226629,
},
["7.0 Dungeon - Halls of Valor - Bonus Roll Prompt - Boss 01"] = {
226636,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Prompt - Boss 01"] = {
226637,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Prompt - Boss 02"] = {
226638,
},
["7.0 Dungeon - Maw of Souls - Bonus Roll Prompt - Boss 03"] = {
226639,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Prompt - Boss 01"] = {
226640,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Prompt - Boss 02"] = {
226641,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Prompt - Boss 03"] = {
226642,
},
["7.0 Dungeon - Neltharion's Lair - Bonus Roll Prompt - Boss 04"] = {
226643,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 01"] = {
226644,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 02"] = {
226645,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 03"] = {
226646,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 04"] = {
226647,
},
["7.0 Dungeon - The Arcway - Bonus Roll Prompt - Boss 05"] = {
226648,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 01"] = {
226649,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 02"] = {
226652,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 03"] = {
226653,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 04"] = {
226654,
},
["7.0 Dungeon - Vault of the Wardens - Bonus Roll Prompt - Boss 05"] = {
226655,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 01"] = {
226656,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 02"] = {
226657,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 03"] = {
226658,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 04"] = {
226659,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 05"] = {
226660,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 06"] = {
226661,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 07"] = {
226662,
},
["7.0 Dungeon - Violet Hold - Bonus Roll Prompt - Boss 08"] = {
226663,
},
["Fokussierte Teufelsmacht"] = {
226668,
},
["Kill Credit: Prophet Velen"] = {
226669,
},
["Dienerverwandlung"] = {
226677,
},
["Selbst teleportieren - Nur visuell"] = {
226678,
},
["Teufelsfinger"] = {
226680,
},
["Zusammenstoßen"] = {
226689,
226695,
247996,
247997,
261527,
298587,
298588,
472834,
},
["Demon High Alert Ping"] = {
226697,
},
["Auf einer Mission"] = {
226701,
},
["Kurzes Ziel A sehen"] = {
226702,
},
["Kurzes Ziel B sehen"] = {
226703,
},
["Kurzes Ziel C sehen"] = {
226704,
},
["Kurzen Schalter sehen"] = {
226705,
},
["Großes Ziel A sehen"] = {
226706,
},
["Großes Ziel B sehen"] = {
226707,
},
["Großes Ziel C sehen"] = {
226708,
},
["Großen Schalter sehen"] = {
226709,
},
["Mit Sylvanas sprechen"] = {
226711,
},
["Broxigar den Roten beschwören"] = {
226712,
226714,
},
["Bumper Ping"] = {
226715,
},
["Allgemeiner Auslöser 1 für Selbst"] = {
226721,
},
["Khadglobusantwort"] = {
226723,
},
["Ettinwut"] = {
226737,
},
["Kill Credit: Plan Made"] = {
226758,
},
["Frisches Blut: Abbrechen"] = {
226762,
},
["Portal stabilisieren"] = {
234818,
235023,
352411,
},
["Knaufstoß"] = {
226770,
},
["Allgemein - 2 Sek. Einblendung"] = {
226777,
},
["Cosmetic Knockback"] = {
226781,
1228475,
},
["Leiterritt"] = {
226789,
},
["Flügelbrecher"] = {
226794,
226796,
233229,
},
["Despawn Greathoof"] = {
226800,
},
["Aus den Großen Dunklen Weiten zurückgekehrt"] = {
226811,
},
["Reinhardtschild"] = {
226825,
},
["Conversation - Mograine Intro"] = {
226844,
},
["Das Blut unseres Gegners: Abbrechen"] = {
226849,
},
["Wo ein Wille ist, ist auch ein Weg: Abbrechen"] = {
226850,
},
["Spurensuche: Abbrechen"] = {
226851,
},
["Enthüllung des Grubenlords abgeschlossen"] = {
226853,
},
["Enthüllung des Grubenlords"] = {
226854,
228117,
},
["Leylinienzuleitung von Shal'Aran"] = {
226856,
},
["Arkweinconnaisseur"] = {
226857,
},
["Kill Credit: Dreadlord"] = {
226858,
},
["Kill Credit: Pit Lord"] = {
226859,
},
["Thrall and Demon Trash Talk"] = {
226861,
},
["Arkane Verstärkung"] = {
226862,
},
["Force Player to Start Trash Talk"] = {
226864,
},
["Berührung des Arcan'dor"] = {
226865,
},
["Durants Manafläschchen"] = {
226869,
},
["Drachenverwandlung abbrechen"] = {
226871,
},
["Xe'ras Ruf"] = {
226875,
226878,
},
["Harpoon Kill Credit"] = {
226883,
},
["Thrall Waxes"] = {
226886,
},
["Force Player to Start Thrall Waxing"] = {
226887,
},
["Bugfix"] = {
226904,
},
["Kill Credit: Campfire"] = {
226913,
},
["Forceitem Dalaran Hearhstone"] = {
226914,
},
["Kill Credit: Sword"] = {
226915,
},
["Kill Credit: Statue"] = {
226916,
},
["Erunak and Adelee Talk About Scepter"] = {
226917,
},
["Bettlägrige Meryl"] = {
226918,
},
["Kampfgefährte - Passive Bonusstärkungszauber abbrechen"] = {
226919,
},
["Energieschock"] = {
226931,
241639,
241642,
242699,
},
["Gespräch: Khadgar - Verzögerung"] = {
226933,
},
["Grabenlauf"] = {
226938,
},
["Uraltes Mana plündern"] = {
226941,
226945,
226946,
},
["Seltsame Energie"] = {
226944,
},
["Cosmetic - Drink Mug"] = {
226952,
},
["Xe'ras Anrufung"] = {
226956,
226962,
226964,
226968,
226973,
228309,
},
["Uralte Erinnerung"] = {
226957,
226961,
226965,
226969,
226972,
},
["Visionen des Dunklen Titanen"] = {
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
["Dämonische Wildheit"] = {
226991,
},
["Boost 2.0 [Druid|Balance] - Wait for Moonfire"] = {
227003,
},
["Boost 2.0 [Druid|Balance] - Wait for Solar Wrath Astral Power"] = {
227012,
},
["Leyfunke"] = {
227023,
},
["Foliant des ruhigen Gemüts"] = {
227041,
},
["Illidan Auto Attack"] = {
227044,
},
["Portal reparieren"] = {
227048,
227050,
},
["Ablegen zur Verheerten Küste, Warteschlange"] = {
227058,
},
["Akolythen der Mondwache beschwören"] = {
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
["IGC Sarg spell test"] = {
227065,
},
["Teufelsbeherrschung"] = {
227072,
474380,
},
["Mondfall"] = {
227083,
},
["Manaüberprüfer"] = {
227090,
},
["Sturmgrimm"] = {
227102,
},
["Faint Arcane Echo Visual"] = {
227109,
},
["Blinking Arcane Echo Visual"] = {
227110,
},
["Pulsing Arcane Echo Visual"] = {
227111,
},
["7.0 Raid World Boss Bonus Roll"] = {
227117,
227118,
227119,
227120,
227121,
227122,
227123,
227124,
227125,
227126,
227127,
},
["7.0 Raid World Boss - Bonus Roll Prompt"] = {
227128,
227129,
227130,
227131,
227132,
227133,
227134,
227135,
227136,
227137,
227138,
},
["Funk-lig"] = {
227149,
},
["Periodic Trigger Dummy"] = {
227152,
227163,
227552,
},
["Zorn des Kosmos"] = {
227154,
},
["Kriegsfalke"] = {
227160,
},
["[DNT] Cosmetic - Heart State - Love Canoe"] = {
227166,
},
["Alodi beschwören"] = {
227167,
},
["Boost 2.0 [Shaman|Enh] - Advanced Combat B - Watcher"] = {
227175,
},
["Boost 2.0 [Druid|Balance] - Advanced Combat B - Watcher"] = {
227176,
},
["Ryan's Test Aura"] = {
227182,
},
["Flossenklatscher"] = {
227185,
332500,
},
["[NICHT VERWENDET]Genau die richtige Waffe: Micro in der Höhle in Ozeanus' Bucht"] = {
227204,
},
["Stage 04 Complete"] = {
227205,
},
["Zweites Portal geöffnet"] = {
227210,
},
["Zorn des Kosmos einsetzen"] = {
227211,
},
["Children's Week - Magni Conv"] = {
227222,
},
["Grommash Hold Invisibility"] = {
227223,
},
["Children's Week - Sylvanas Conv"] = {
227224,
},
["Belagerungsbrechen"] = {
227237,
227328,
},
["Teleport - treppauf"] = {
227244,
227245,
},
["Teleport - treppab"] = {
227246,
227247,
},
["Segacediverschleierungsaura"] = {
227248,
},
["Segacediverschleierungsfeld erschaffen"] = {
227249,
},
["Schnelles Aufsitzen"] = {
227252,
},
["Kommandant der Verdorrten"] = {
227261,
},
["Abandon Quest - Karazhan Pre-Launch"] = {
227271,
},
["Override Interact Radius - 4 Yards"] = {
227273,
},
["Kosmetisch: Gwindelzauberstab"] = {
227276,
},
["Nachtkugel beschwören"] = {
227282,
227283,
},
["Macht verschmelzen"] = {
227297,
230210,
230212,
230225,
},
["Weltquests"] = {
227303,
273743,
273746,
304905,
304906,
338946,
344241,
},
["DNT - Rudaux's Dance Floor"] = {
227309,
},
["Ravencrest Advances"] = {
227311,
},
["Gestörte Energie"] = {
227312,
},
["Giftige Klinge"] = {
227319,
},
["Mackay Feuerbart beschwören"] = {
227324,
},
["Maßlosigkeit"] = {
227327,
227330,
264004,
},
["Pfeife des Flugmeisters"] = {
227334,
227343,
272863,
299200,
299319,
},
["Cosmetic Quest Highlight [INTERNAL ONLY]"] = {
227335,
},
["Reiterlos"] = {
227338,
},
["Thalanor beschwören"] = {
227342,
},
["Herrliche Magie"] = {
227346,
227347,
227538,
232235,
},
["[DNT] Perma Stunned Till Death"] = {
227355,
},
["Capturing the Gateway: Abandon"] = {
227357,
},
["Spektraler Sturmangriff"] = {
227365,
227367,
227587,
306818,
306823,
},
["Mod Scale +10% [DNT]"] = {
227369,
},
["Encounter Bounds Aura (Broken Room)"] = {
227371,
},
["Quest Launch: Suramar Breadcrumb"] = {
227373,
},
["Tödlich an Bord"] = {
227389,
227390,
},
["Die Münze"] = {
227392,
227395,
},
["Oberste Karte"] = {
227393,
227396,
},
["Volle Hand"] = {
227394,
227397,
},
["Frei und schwerelos"] = {
227406,
227444,
227447,
},
["Odyn Energy Controller - Holy"] = {
227407,
},
["Neues Wachstum"] = {
227408,
},
["Wundersames Strahlen"] = {
227410,
},
["Odyn Energy Controller - Thunder"] = {
227411,
},
["Schwingen des geflügelten Assistenten"] = {
227450,
},
["Manaschlinger aufladen"] = {
227451,
232066,
},
["Wirbelnde Schneide"] = {
227463,
227469,
227472,
227473,
285020,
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
["Ungebundenes Mana absorbieren"] = {
227466,
},
["[DNT] Kill Credit - Prot Ritual Complete"] = {
227470,
},
["Abgesessen"] = {
227474,
269318,
1295040,
},
["Vandros Intro Conversation"] = {
227476,
},
["Kerzenhut"] = {
227497,
},
["Macht sammeln"] = {
227963,
229576,
},
["Dienstmädchengewand"] = {
227505,
},
["Mehrköpfig"] = {
227512,
227642,
},
["Blitzende Fangzähne"] = {
227514,
256390,
256391,
269624,
269625,
270651,
},
["Boost 2.0 - Abandon broken shore 3b quest"] = {
227516,
},
["Boost 2.0 - Flag intro quests 1 and 2 complete"] = {
227517,
},
["Energievakuum"] = {
227523,
},
["Teleport from Lost Wisp [DNT]"] = {
227533,
},
["Bestätigungsdialog für Beschaffungsspezialisierung"] = {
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
["[DNT] Kill Credit - Allaris Killed"] = {
227537,
},
["Buff Cover H"] = {
227540,
},
["Teuflischer Zorn"] = {
386601,
386702,
},
["Foliant des klaren Geistes"] = {
227563,
},
["Kodex des klaren Geistes"] = {
227565,
227569,
},
["Odem des Wächters"] = {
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
["Warn Players of Magic Magnificent"] = {
227589,
},
["Runischer Schild"] = {
346057,
346097,
},
["Vorbereitung auf grundlegende Fähigkeit"] = {
227599,
},
["Unterbrechung"] = {
227601,
287410,
324694,
1273410,
},
["Intermission end"] = {
227603,
},
["Unbegrenzt"] = {
227613,
},
["Karazhan Naughty Opera Enters Combat"] = {
227619,
},
["Schutz der Dunkelheit"] = {
227635,
357419,
},
["Berittener Schlag"] = {
227636,
272523,
},
["Eiserner Wirbelwind"] = {
227637,
227643,
227646,
227651,
},
["Stampftritt"] = {
227638,
},
["Lichtgebunden"] = {
227829,
},
["_JKL - SQL Helper"] = {
227668,
},
["Arkaner Flug"] = {
227671,
},
["Jarod Dummy [DNT]"] = {
227708,
},
["Broxigar Dummy [DNT]"] = {
227710,
},
["Ruf des Rates"] = {
227740,
},
["Spy Followed Credit"] = {
227748,
},
["Mod Scale 0%"] = {
227770,
},
["Global - Replace Stand With Ready1h (Spawn)"] = {
227771,
},
["Global - Replace Stand With Ready2h (Spawn)"] = {
227772,
},
["Global - Replace Stand With Ready Rifle (Spawn)"] = {
227773,
},
["Global - Replace Stand With Ready Bow (Spawn)"] = {
227774,
},
["Tor zerstören"] = {
227788,
},
["Stage 2 Teleport"] = {
227791,
227792,
},
["Execution Scene"] = {
227801,
227803,
},
["Sturm der Gerechtigkeit"] = {
227802,
232250,
},
["Lichtspeerimmunität"] = {
227815,
},
["Hastiger Ansturm"] = {
227816,
227833,
228344,
229480,
},
["Ping Crone"] = {
227819,
},
["Besen reiten"] = {
227821,
},
["Garderobenwechsel"] = {
227844,
227845,
227846,
},
["Already Has Artifact"] = {
227842,
227849,
262852,
},
["Artefaktwissen"] = {
227850,
238562,
},
["Teleport Dalaran Scene Viewed"] = {
227857,
},
["Legion Launch Day - Auto Teleport"] = {
227858,
227859,
228934,
228968,
228969,
},
["Play Teleport Dalaran Scene"] = {
227861,
},
["7.1 Opera Naughty Intro Conversation"] = {
227864,
},
["Odyn Intro Completed"] = {
227865,
},
["Pre-Launch Khadgar State"] = {
227866,
},
["Kochexperiment - Silbermakrele"] = {
227867,
},
["In einem flüchtigen Augenblick"] = {
227871,
319651,
},
["Geisterhafte Läuterung"] = {
227872,
},
["Fallen Steeds: Abandon"] = {
227873,
},
["Unholy Attainment: Abandon"] = {
227874,
},
["Legion Launch Patch Quest Launch"] = {
227875,
258792,
265316,
281351,
},
["Winde"] = {
227878,
},
["Working with the Wardens: Abandon"] = {
227879,
},
["Preparations for Invasion: Abandon"] = {
227880,
},
["Sprung in den Kampf"] = {
227882,
228688,
},
["Brüllender Sprung"] = {
227883,
227894,
227902,
229350,
},
["Reverser"] = {
227884,
},
["Awakening the Light: Abandon"] = {
227885,
},
["Power Tap Whisper"] = {
227888,
},
["Throwing SI:7 Off the Trail: Abandon"] = {
227890,
},
["Where in the World is Mathias?: Abandon"] = {
227893,
},
["Return to the Firelands: Abandon"] = {
227895,
},
["Empowering the Soul: Abandon"] = {
227897,
},
["Kessel machen Leute"] = {
227898,
},
["Der gefallene Löwe"] = {
227899,
},
["Geisterfalle"] = {
227900,
227908,
227909,
227960,
228685,
228691,
228692,
228693,
232685,
244322,
244323,
1287156,
},
["Preparing for War: Abandon"] = {
227901,
},
["Das Schicksal der Horde"] = {
227911,
},
["Freya's Spring: Abandon"] = {
227916,
},
["Reißerische Reime"] = {
227917,
},
["Im Rampenlicht"] = {
227931,
312926,
},
["Clear Temporary Effects"] = {
227936,
},
["Skip Broken Shore Introduction"] = {
227951,
227952,
},
["Eintrittskarte entwerten"] = {
227965,
},
["Ätzwasseratem"] = {
228851,
},
["Despawn Volatile Energy"] = {
227968,
},
["Summon Khadgar's Upgraded Servant 1"] = {
227969,
},
["Summon Khadgar's Upgraded Servant 2"] = {
227971,
},
["Büchersturm"] = {
227978,
334686,
334716,
334720,
},
["General Trigger 1 (AE)"] = {
227979,
301348,
},
["Übereifriger Bewunderer"] = {
227983,
},
["Rüstung verbeulen"] = {
227985,
},
["Sterntaler"] = {
227999,
228000,
228008,
228009,
},
["Summon Khadgar's Upgraded Servant 3"] = {
228002,
},
["Milde Gabe"] = {
228010,
228017,
},
["Völlig bankrott"] = {
228014,
},
["Essensreste"] = {
228015,
},
["Bindung der Valarjar"] = {
228016,
228018,
229469,
229529,
229530,
},
["Nebelinfusion"] = {
228021,
},
["Macht der Val'kyr"] = {
228022,
},
["Macht der Valarjar"] = {
228024,
},
["Already Has Key"] = {
228031,
},
["Kugel der Korrosion"] = {
228057,
228059,
228061,
},
["Aura: Hodir Thorim Room Entry"] = {
228071,
},
["Aura: Hodir Thorim Room Exit"] = {
228072,
},
["Reanimation"] = {
228104,
234199,
323753,
323892,
328977,
346631,
},
["Ausgetrocknet"] = {
228105,
},
["Warnung: Anarchie"] = {
228116,
1306585,
},
["[DNT] Suramar Nightborn At Attention"] = {
228118,
228119,
231655,
},
["Warm Up Seamless Scenario"] = {
228122,
228123,
228124,
228126,
228129,
},
["Nebelzauberer"] = {
228125,
231736,
231852,
232327,
},
["Dungeonvorbereitung"] = {
228128,
},
["Start Boss 2 Intro Conversation"] = {
228134,
},
["Gunst des Nethers"] = {
228138,
},
["Beräuchert"] = {
228142,
},
["Niemandsland"] = {
228157,
},
["Im Depot"] = {
228158,
},
["Auf dem Grimmgleis"] = {
228159,
},
["Immer feste druff"] = {
228164,
},
["Blase"] = {
228168,
255565,
255566,
260660,
260662,
262642,
267642,
273275,
273290,
276122,
281962,
299628,
397391,
397392,
427096,
427772,
429435,
430246,
452748,
469817,
469821,
1217493,
1225808,
},
["(DNT) Tyrande Talks to Elothir 1"] = {
228169,
},
["Teleport from Destiny Unfulfilled"] = {
228170,
},
["Wait 3 Seconds then Phase Shift"] = {
228172,
},
["Cosmetic - Alpha State 75%"] = {
228176,
},
["[DNT] Check for Shadow Artifact"] = {
228179,
},
["Warden Tower PvP Flag"] = {
228181,
},
["Kill Credit: Ancient Mana Node"] = {
228183,
},
["Growing Egg Sac Cosmetic [DO NOT TRANSLATE]"] = {
228192,
},
["In den Kampf gerufen!"] = {
228194,
},
["Von der Leine gelassen"] = {
228201,
},
["Manawahrsagestein erschaffen"] = {
228203,
},
["Arena Starting Area Marker"] = {
228212,
},
["Eins auswischen"] = {
228213,
228221,
232165,
},
["Geschützte Energie"] = {
228217,
},
["Zauberblocker"] = {
228219,
},
["Heißer Feger"] = {
1263476,
1263491,
},
["7FX Nightborne Arcane Portal State"] = {
228230,
},
["Summon Shadow Dagger General  Bunny"] = {
228236,
},
["Vorbereitung auf spezielle Fähigkeit"] = {
228237,
},
["Verfluchter Griff"] = {
263928,
},
["Runic Brand - Clean Up"] = {
228242,
},
["Rehgar Intro [DNT]"] = {
228263,
},
["Seelenausstoß"] = {
1253909,
1279514,
},
["Mae Stance Cosmetic"] = {
228268,
},
["Probe sammeln"] = {
401397,
},
["Phase 1 - Stormforged Periodic"] = {
228296,
},
["Phase 1 - Draw Power Periodic"] = {
228297,
},
["Heilender Nether"] = {
228304,
},
["Unnachgiebige Verwundung"] = {
228305,
},
["'Pfadfinder der Verheerten Inseln' erlernen"] = {
228311,
233367,
},
["Regen der Leere"] = {
228314,
},
["Nahe Kohlenpfanne"] = {
228317,
},
["Unstete Ladung"] = {
228328,
228331,
283570,
287642,
291184,
291185,
368969,
},
["Feuer ergreifen"] = {
228341,
228359,
},
["Arcane Dissolve In"] = {
228343,
},
["Verfolgungsaura abbrechen"] = {
228351,
232891,
},
["Winterkälte"] = {
371776,
385305,
},
["Atem der Angst"] = {
228370,
},
["Nebel von Helheim"] = {
228372,
},
["Schatzleiche"] = {
228375,
228392,
},
["Anker"] = {
228376,
258873,
259397,
273694,
280993,
283380,
436334,
},
["Glyphe 'Krachender Donner'"] = {
228378,
},
["Bind Spirit Res"] = {
228393,
},
["Mal des schweren Balgs"] = {
228398,
228399,
},
["Mal der uralten Priesterin"] = {
228400,
228401,
},
["Ping Felguard Marauders"] = {
228412,
},
["Arcane Font FX - Medium"] = {
228420,
},
["Spell Override: First Arcanist's Token"] = {
228427,
},
["Anstürmender Stoß"] = {
228431,
},
["Cosmetic: Nightborne Omni Cast"] = {
228432,
},
["The Imposter: Hay Bale - 03. Hay Bale Explosion"] = {
228433,
},
["Chain used aura"] = {
228434,
},
["Altar Area Dummy"] = {
228435,
},
["Stabilisierte Energie"] = {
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
["Melandrus' Signet"] = {
233001,
233005,
},
["Brysngamen, Halsring von Helheim"] = {
228464,
},
["Bjorns Instinkte"] = {
228465,
},
["Good Tile Passed (DNT)"] = {
228480,
},
["Log Visual"] = {
228482,
},
["Flammendes Dämonenherz"] = {
228489,
},
["Schattenhaftes Dämonenherz"] = {
228490,
},
["Manipulierendes Dämonenherz"] = {
228491,
},
["Flüsterndes Dämonenherz"] = {
228492,
},
["Gewaltiges Dämonenherz"] = {
228493,
},
["Zorn der Nachtgeborenen"] = {
228495,
},
["Conversation: Hakkar Appears"] = {
228506,
},
["Conversation: Hakkar Attacks"] = {
228510,
},
["Zauberschutz sichern"] = {
228517,
},
["Ankerschmettern"] = {
228519,
230997,
283190,
},
["Bezirzen"] = {
228526,
},
["Ysera Corruption Movie"] = {
228531,
},
["Mal von Aquaos"] = {
228538,
},
["Verwandelte Gestalt"] = {
228545,
},
["Reform Visual"] = {
228558,
272405,
},
["Reform Visual State 1"] = {
228568,
},
["Reform Visual State 2"] = {
228569,
},
["Hingerissen"] = {
228576,
},
["Einhüllende Macht"] = {
228577,
},
["Angelockt"] = {
228578,
228607,
334772,
},
["Sylendra Talking Head"] = {
228586,
},
["Saving Foreman Oslow: Despawn Subdued Ettin on Kill Credit [DNT]"] = {
228623,
},
["Phase Prereq"] = {
228629,
},
["Summon Karazhan Upside Down Trash Vehicle"] = {
228677,
},
["IGC_Movie_test"] = {
228679,
},
["Dämon befragt"] = {
228682,
},
["Instabiler Schaum"] = {
228824,
},
["Gnome Male Mask"] = {
228689,
},
["PvP Rules Enabled for Dummy"] = {
228695,
},
["Kodex des Krieges"] = {
228696,
},
["Lichtkugel der Kaldorei"] = {
228704,
228705,
},
["Cosemtic Phase Aura"] = {
228706,
},
["Return to the Black Temple: Play Movie"] = {
228721,
298916,
},
["AICast Dye Fabric [DNT]"] = {
228732,
},
["Spear Transition - Holy"] = {
228734,
},
["Spear Transition - Thunder"] = {
228740,
},
["Goblindüsenbausatz"] = {
228764,
},
["Goblindüsen"] = {
228765,
286109,
},
["Bürgern auflauern"] = {
228771,
},
["Zivilisten schocken"] = {
228774,
},
["Create Conversation: Valewalker's Burden Outro"] = {
228777,
},
["Immun gegen alles"] = {
228779,
326701,
},
["Fließende Macht"] = {
228789,
270638,
270640,
385923,
400836,
462309,
},
["Lunte"] = {
228795,
228820,
228821,
1264332,
1264335,
},
["Greifendes Tentakel"] = {
228797,
228828,
229334,
},
["Warp In FX"] = {
228802,
},
["Kanonenschuss!"] = {
228812,
228815,
},
["Luntenfeuer"] = {
228816,
228822,
228823,
1264333,
1264334,
},
["Wille des Bergkönigs"] = {
228825,
},
["Angriiiiiiiiff!"] = {
228826,
228827,
1264243,
},
["Brennende Knochen"] = {
228830,
},
["Gezackte Splitter"] = {
228834,
},
["Raserei des Worgen"] = {
228850,
},
["Elchlauf"] = {
228855,
228856,
228857,
228860,
228866,
},
["Managenerator aktiv"] = {
228861,
},
["Hauptschild aktiv"] = {
228865,
},
["Aneinandergekettet"] = {
228876,
312383,
324194,
},
["An vorderster Front"] = {
228878,
},
["Unheilige Abrechnung"] = {
228884,
},
["_JKL - DEBUG - Print Success"] = {
228888,
},
["Area Trigger Controller"] = {
228907,
366145,
366146,
366147,
},
["Signalgeber untersuchen"] = {
228908,
228989,
228990,
},
["Permanent Feign Death (Burned, Partial HP, Fel)"] = {
228909,
},
["Sturmgeschmiedeter Speer"] = {
228932,
},
["Vase einsammeln"] = {
228922,
229000,
},
["Cage Release Ping"] = {
228926,
},
["Clue 3"] = {
228939,
},
["Verfügbar"] = {
228943,
1247553,
},
["Seelenfragment beschwören"] = {
228950,
},
["Nachtgeborenengondel beschwören"] = {
228951,
},
["Thalyssra Transition Guardian Aura"] = {
228954,
},
["Todesschrei des Traumläufers"] = {
228965,
},
["Oculeths Nachricht"] = {
228966,
},
["Evan O'Shivers - Burnt Aura"] = {
228970,
},
["Gate Siege - Cutscene"] = {
228972,
},
["Coldmist Stalker Spawn"] = {
228976,
},
["Coldmist Stalker Web Spawn"] = {
228980,
},
["Wyrmzunge frisst Fleisch"] = {
228997,
228999,
},
["Cancel Maintain Summon: Thalyssra"] = {
229001,
},
["Cancel Maintain Summon: Arluin"] = {
229002,
},
["Transformation: Belagerungsmeisterin Mar'tak"] = {
229008,
},
["Targeting - Being Fixated"] = {
229011,
},
["Transformation: Kormrok"] = {
229014,
},
["Bootsfahrt der Nachtgeborenen"] = {
229015,
},
["An Elven Problem Completion Conversation"] = {
229017,
229073,
},
["Zweihandpaddel bereit"] = {
229019,
},
["Glutschild"] = {
229025,
},
["Transformation: Kilrogg Totauge"] = {
229033,
},
["Warm Up Suramar Siege Scenario"] = {
229034,
},
["Transformation: Gurtogg Siedeblut"] = {
229036,
},
["Transformation: Tyrannin Velhari"] = {
229040,
},
["Machtgetränkte seidengewebte Tasche"] = {
229062,
},
["Transformation: Xhul'horac"] = {
229046,
},
["Transformation: Mannoroth"] = {
229057,
},
["Transformation: Archimonde"] = {
229058,
},
["Bootsfahrt"] = {
229059,
229549,
257788,
257789,
},
["Funkel beschwören"] = {
229065,
455039,
455040,
},
["Cancel Aura: Carry Oculeth"] = {
229067,
},
["A Familiar Face Accept Conversation"] = {
229069,
},
["Medivhs Echo"] = {
229074,
234508,
234820,
},
["Medivhs Präsenz"] = {
229077,
},
["Wyrmzunge metzelt"] = {
229080,
229081,
},
["Arkwein werfen"] = {
229082,
},
["Structure Credit"] = {
229088,
},
["Niederträchtige Seele"] = {
1286653,
},
["Funkel wiederbeleben"] = {
229111,
229143,
229146,
},
["BUG - Immune: Knockback causing grey cast bars"] = {
229118,
},
["Überspannen"] = {
229120,
229123,
229124,
229125,
229127,
270535,
},
["Gate Siege - Aftermath Scene"] = {
229128,
},
["Flutschi getötet"] = {
229130,
},
["Flutschi beschwören"] = {
229131,
},
["Interaktion mit Medivh"] = {
229132,
},
["Kürzlich fixiert"] = {
229135,
},
["Flutschi"] = {
229141,
},
["Flutschen"] = {
229142,
229144,
229148,
},
["Hinsetzen"] = {
229152,
},
["Schlag zwölf"] = {
229154,
279070,
},
["Send Jailer Event"] = {
229155,
},
["Transformation: Blutschatten"] = {
229167,
},
["Test for Players"] = {
229168,
229169,
},
["Transformation: Teufelslord Zakuun"] = {
229172,
},
["Abräumersalve"] = {
229173,
},
["Vantusrune: Odyn"] = {
229186,
},
["Vantusrune: Guarm"] = {
229187,
},
["Vantusrune: Helya"] = {
229188,
},
["Invertierter Arkanymo"] = {
229190,
},
["Legion Portal Credit"] = {
229191,
},
["Nagrand Crowd Reaction Trigger"] = {
229193,
229194,
},
["Teleport zum SNG-Dungeon: Auge der Ewigkeit"] = {
229196,
},
["Nagrand Low Health Cooldown Aura"] = {
229205,
},
["Withered Dissolve In"] = {
229208,
301810,
},
["Arena von Nagrand - Kriegshymnenteam"] = {
229211,
},
["Arena von Nagrand - Frostwolfteam"] = {
229212,
},
["Tanzfläche elektrisieren"] = {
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
["FLAME CRASH NEXT"] = {
229216,
},
["SOULSEVER NEXT"] = {
229219,
},
["Abandon Quest - Suramar Finale Scenario"] = {
229222,
},
["Belagerung abgeschlossen"] = {
229224,
},
["Void Dissolve Out"] = {
229225,
270699,
276692,
277050,
328572,
},
["Verwandlung des Schreckens der Nacht"] = {
229226,
},
["Hologramm"] = {
229229,
231696,
237741,
250664,
275498,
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
["Cosmetic - Stunned State"] = {
229230,
},
["Erinnerung identifizieren"] = {
229233,
229234,
229235,
},
["Mysteriöse runengebundene Schriftrolle"] = {
229239,
229240,
229268,
229274,
229440,
230391,
230394,
},
["Befehl: Teufelsstrahl"] = {
229242,
},
["Fel Beam Visual"] = {
229245,
229246,
},
["Dreadmaw Cosmetic"] = {
229257,
229259,
},
["Moroes"] = {
229260,
},
["Präsenz der Ersten Arkanistin"] = {
229266,
},
["Erfüllte Gedanken"] = {
229267,
},
["Versammeln"] = {
229270,
},
["Snobold Cosmetic"] = {
229271,
229272,
},
["Magma Rageling Cosmetic"] = {
229275,
229276,
},
["Winter Rageling Cosmetic"] = {
229277,
229278,
},
["Runeforged Servitor Cosmetic"] = {
229280,
229281,
229282,
},
["Befehl: Bombardement"] = {
229284,
},
["Springerzug"] = {
229298,
229562,
229564,
229565,
},
["Zugriff gewährt"] = {
229299,
1280667,
},
["Unsichtbarkeit der Arkanistin"] = {
229301,
229881,
},
["Untote erwecken"] = {
229302,
},
["Boneshard Cosmetic"] = {
229303,
229304,
},
["Explosion des Managenerators"] = {
229306,
},
["Blightbreath Cosmetic"] = {
229309,
229310,
},
["Drudge Ghoul Cosmetic"] = {
229311,
229312,
},
["Stardust Cosmetic"] = {
229314,
229315,
},
["Tanzt mal dazu"] = {
229323,
229405,
229513,
},
["Horizontal Dummy"] = {
229325,
},
["Vertical Dummy"] = {
229326,
},
["Turmzug"] = {
229567,
229569,
229570,
},
["Upper Promenade Thalyssra Ping"] = {
229340,
},
["City Entrance Thalyssra Ping"] = {
229341,
},
["Terrace of Order Thalyssra Ping"] = {
229342,
},
["Artisan's Gallery Thalyssra Ping"] = {
229343,
},
["Bazaar Thalyssra Ping"] = {
229344,
},
["Waning Crescent Thalyssra Ping"] = {
229345,
},
["Zugang erhalten"] = {
229348,
},
["Make Dazzle Visible"] = {
229351,
},
["Vogelfütterung"] = {
229353,
},
["Dazzle Fixate"] = {
229357,
},
["Teleport: Leuchtturm"] = {
229361,
},
["Siege Scenario Wrap Up Scene"] = {
229362,
},
["Khadgar and Oculeth Banter"] = {
229368,
},
["Teleportation von Andaris"] = {
229369,
},
["Läuferzug"] = {
229544,
229546,
229557,
229558,
229560,
229561,
},
["Prismatische Scheibe des Erzmagiers"] = {
229376,
241854,
287982,
},
["Lichtsucher des Hohepriesters"] = {
229377,
240981,
},
["Ban-Lu, Begleiter des Großmeisters"] = {
240963,
},
["Treuer Wolfsfalke des Meisterjägers"] = {
239829,
},
["Giftbrutbezwinger des Todesgebieters"] = {
241411,
},
["Blutrünstiger Kriegswyrm des Schlachtenfürsten"] = {
241491,
},
["TEMP Vashj'ir Intro Workaround"] = {
229390,
},
["Rando Conversation 01"] = {
229391,
},
["Cosmetic - Teleport"] = {
229397,
231577,
238689,
460889,
1214985,
1286511,
},
["7.X - Fix boosted characters who abandon Broken Shore"] = {
229399,
},
["Energieschild von Andaris"] = {
229401,
229885,
},
["Samen der Zerstörung werfen"] = {
229403,
229406,
229412,
},
["Sturmknall"] = {
381512,
381514,
},
["Das Aussehen annehmen"] = {
229414,
234765,
},
["Triumph des Herausforderers"] = {
229415,
229416,
229418,
229907,
229932,
229970,
234764,
},
["Teufelsabgerichteter Kreischer des Rächers"] = {
229417,
241856,
},
["Hunger, Hunger!"] = {
229419,
},
["Kill Credit - Secured Breach"] = {
229421,
},
["Königlicher Schlitzer"] = {
229427,
229429,
229574,
},
["Flug zum Thorimshorn"] = {
229431,
},
["Teleport: Hafen der Astravar"] = {
229432,
},
["Verzauberte Wolke"] = {
229433,
463615,
463617,
463618,
},
["Rebellischen Bürger bewaffnen"] = {
229434,
},
["Teleport: Zurück nach Shal'Aran"] = {
229436,
},
["Kill Credit - Spoke with Valtrois"] = {
229437,
},
["Schachfigur"] = {
229442,
229470,
},
["Pandaren getötet"] = {
229447,
},
["Huln Flashback: Summon Vehicle TEST"] = {
229448,
},
["Teleport from Huln Flashback TEST"] = {
229449,
},
["Player Cart Wins"] = {
229450,
235816,
},
["Gegnerkarren gewinnt"] = {
229452,
},
["Wolke reiten"] = {
229453,
},
["Kühlbräurikscha ziehen"] = {
229460,
229464,
229497,
},
["Tanzduell"] = {
229465,
},
["Kühlbräurikscha blockieren"] = {
229475,
229476,
},
["Mythic: Call Add"] = {
229478,
},
["Nightborne Weaponry - Staff"] = {
229488,
},
["Adel"] = {
229489,
458027,
464941,
464942,
},
["Hofstaat des Königs"] = {
229490,
229493,
},
["Braumeistertritt"] = {
229491,
229492,
},
["Teleport: Der Purpursalon"] = {
229500,
},
["Zwergenstolz"] = {
229518,
229519,
230363,
},
["Kill Credit: Talk to Kalec"] = {
229520,
},
["Kill Credit: Talk to Meryl"] = {
229521,
},
["Despawn Bird Clone"] = {
229523,
},
["Kill Credit: Talk to Ari"] = {
229525,
},
["'Mechanische Einheiten aufspüren' erlernen"] = {
229536,
},
["Wein platzieren"] = {
229537,
},
["Grog halten"] = {
229539,
},
["Boss Aura"] = {
229540,
},
["Grog einschenken"] = {
229542,
229547,
},
["Nightborne Weaponry - Spellbreaker"] = {
229543,
},
["Zum Leuchtturm teleportieren"] = {
229548,
229550,
},
["Archaeology Trap - Highborne - Quest"] = {
229553,
},
["Grog geben"] = {
229554,
},
["Wütenden Felsgeist beschwören"] = {
229555,
},
["Brett leeren"] = {
229566,
},
["Figuren bewegen"] = {
229572,
},
["Steile Moves"] = {
229573,
229578,
229586,
},
["Spöttisches Gelächter"] = {
229585,
},
["Zaudern"] = {
229589,
},
["Dämonischer Effekt"] = {
229590,
},
["Portalverwandlung"] = {
229598,
},
["Hitzköpfig"] = {
229621,
},
["Rebellen der Nachtgeborenen beschwören"] = {
229624,
},
["Rebellen der Nachtsüchtigen beschwören"] = {
229627,
},
["Rebellenausbildung"] = {
229643,
},
["Energieportal"] = {
229650,
229651,
},
["Frostfeuer"] = {
229652,
},
["Kill Credit - Big Talk Done"] = {
229653,
},
["Lehrlingshut"] = {
229654,
},
["Odyn Achievement - Purple Tell"] = {
229656,
},
["Flusspferdestärke"] = {
229657,
},
["Odyn Achievement - Red Tell"] = {
229658,
},
["Odyn Achievement - Yellow Tell"] = {
229659,
},
["Odyn Achievement - Blue Tell"] = {
229660,
},
["Odyn Achievement - Green Tell"] = {
229661,
},
["Anzünden"] = {
229662,
237552,
243470,
255343,
319047,
324972,
324973,
324974,
324975,
324976,
324977,
324978,
376963,
391586,
400829,
418485,
418488,
1226758,
1226761,
1228430,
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
1269492,
1287865,
1303345,
1315946,
},
["Lehrlingsmantel"] = {
229663,
},
["Lehrlingsrobe"] = {
229664,
},
["Roben verbrennen"] = {
229666,
230961,
230963,
},
["Telemantischer Schutz"] = {
229667,
},
["Remove Dummy Aura"] = {
229675,
},
["Übermütige Feuertaufe"] = {
229679,
229680,
229683,
229943,
229949,
},
["Fransenfederküken"] = {
229687,
237356,
237359,
},
["Ping Medivh"] = {
229688,
},
["Giftzahn"] = {
328339,
1282281,
1282283,
1282287,
1299187,
},
["Nightborne Arcane Beam (Cosmetic)"] = {
229695,
},
["Ausbrütendes Fransenfederküken"] = {
229699,
},
["Spawn Hologram"] = {
229702,
},
["Weinhaus retten"] = {
229707,
229708,
},
["Kürschnereispritzer"] = {
229710,
},
["Anhänger: Moroes"] = {
229712,
},
["Essenz verfolgen"] = {
229713,
},
["Güter teleportieren"] = {
229718,
},
["Player Choice"] = {
229720,
},
["Nahkampf-DPS"] = {
229721,
},
["Wirkungsbereich"] = {
229722,
},
["End Ritual Ping"] = {
229724,
},
["Waffen stehlen"] = {
229725,
},
["Dummy Ping - Vignette 1"] = {
229727,
},
["Ritual 1 Complete Ping"] = {
229728,
},
["Ritual 2 Complete Ping"] = {
229729,
},
["Käse platzieren"] = {
229732,
},
["Explodierender Dämonenschlag"] = {
229733,
},
["Rippchenbraten platzieren"] = {
229734,
},
["Sonny/Wes getötet"] = {
229736,
},
["Sternenkaskade"] = {
1271206,
},
["Teufelsfeuertor"] = {
229742,
245590,
},
["Erdenergie kanalisieren"] = {
229748,
},
["Schlachtzugstürschild"] = {
229749,
},
["Verstärkter Arkusschild"] = {
229750,
},
["General Zeonar Spawn"] = {
229752,
},
["Portal aufladen"] = {
229753,
},
["Teleport: Violette Zitadelle"] = {
229754,
},
["Zauberwarnung"] = {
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
["Trolling Them - Kill Credit"] = {
229765,
},
["Fehlerhafte Programmierung"] = {
229768,
229769,
229770,
229821,
},
["Schattenerfüllter Edelstein"] = {
229771,
},
["Feuererfüllter Edelstein"] = {
229772,
},
["Arkanerfüllter Edelstein"] = {
229773,
},
["Freiwillige Stadtwache"] = {
229774,
231163,
231193,
},
["Frosterfüllter Edelstein"] = {
229777,
},
["Himmelssprung nach Helheim"] = {
236618,
},
["Aura: 7.2 Helheim"] = {
229810,
},
["Schatten aktiviert"] = {
229815,
},
["Schmierexplosion"] = {
229816,
},
["Feuer aktiviert"] = {
229817,
},
["Arkan aktiviert"] = {
229818,
},
["Frost aktiviert"] = {
229819,
},
["Splitternde Kiste"] = {
229820,
229966,
},
["Wilder Wille"] = {
229822,
},
["Boost 2.0 [Mage|Frost] - Watch for Flurry and  Brainfreeze"] = {
229823,
},
["Boost 2.0 [Mage|Frost] - On Flurry with Brainfreeze"] = {
229824,
},
["Multischuss"] = {
229826,
229876,
},
["Flüchtling retten"] = {
229827,
229909,
229916,
229919,
},
["Geschosse erschaffen"] = {
229828,
},
["Flug zur Rabenwehr"] = {
229829,
},
["Wein platziert"] = {
229830,
},
["Fleisch platziert"] = {
229831,
234066,
},
["Käse platziert"] = {
229832,
},
["Ölverschmiert"] = {
229835,
229867,
},
["Schmierflüssigkeit"] = {
229869,
229870,
},
["Große rote Strahlen"] = {
229871,
229872,
},
["Refugee Tracker Aura"] = {
229839,
},
["Cancel One Refugee Tracker Aura"] = {
229840,
},
["Rätsel fehlgeschlagen"] = {
229841,
},
["Moroes Intro"] = {
229842,
},
["Wirbeltritt"] = {
229843,
},
["Flug hoch auf die Rabenwehr"] = {
229844,
},
["Flugabwehrkanonen"] = {
229845,
229846,
},
["Moroes Ability Callout Coat Check"] = {
229847,
229848,
},
["Moroes Ability Callout Ghastly Purge"] = {
229849,
229850,
},
["Sturm, Erde, Feuer"] = {
229853,
229855,
229856,
236177,
236178,
236179,
},
["Moment des Zen"] = {
229866,
},
["Zensphäre"] = {
229878,
229884,
},
["Los, los, los!"] = {
229882,
},
["Springende Klaue"] = {
229888,
229890,
},
["Fragment zerstört"] = {
229894,
},
["Warnendes Krächzen"] = {
229895,
},
["Waffe beschwören"] = {
229903,
},
["Rauferei: Kriegshymnenkeilerei"] = {
229908,
},
["Khadgar ist da!"] = {
229913,
229914,
},
["Temporale Verteidigung"] = {
229920,
},
["Lunelli Earth/Wind Channel"] = {
229922,
},
["Reißende Krallen"] = {
229923,
263852,
1245565,
},
["Energie kanalisieren"] = {
301476,
301478,
301749,
301752,
1293867,
1303967,
},
["Energy Tracker"] = {
229929,
282737,
282745,
282747,
282749,
282752,
286645,
},
["Teleport: Back to Post Siege Khadgar"] = {
229931,
},
["Versengte Spitzen"] = {
229934,
},
["Progression Conversation"] = {
229935,
},
["Zeichen platzieren"] = {
229941,
},
["Oculeth-Spezial"] = {
229942,
},
["Zwischen Zeiten"] = {
229958,
},
["Aufgewühlter Geist"] = {
229961,
},
["Von Khadgar beschützt"] = {
229964,
},
["Schild beschwören"] = {
229965,
354894,
},
["Gebt die Kugel weiter!"] = {
229977,
229978,
},
["\"Mutters Befehle\" abgeschlossen"] = {
229979,
},
["General Trigger 10 to Khadgar"] = {
229981,
},
["Legionskonsole"] = {
229982,
229986,
},
["Kugel weitergegeben"] = {
229987,
},
["Helyas Horn"] = {
233883,
233975,
233980,
233984,
240186,
},
["Nebel rufen"] = {
229999,
279731,
},
["Gefangene rufen"] = {
230000,
230106,
},
["Check for Active Shield"] = {
230006,
},
["Teufelsverschlingung"] = {
230009,
},
["Time Check"] = {
230049,
},
["Gefangene aus dem Boot werfen"] = {
230014,
},
["Kostenlose Zeppelinfahrten"] = {
230018,
},
["Gratisgetränke!"] = {
230023,
},
["Gratistränke!"] = {
230025,
},
["Geistheiler der Kampfgilde"] = {
230027,
},
["Finanzpartizipationsanregung"] = {
230029,
},
["Dienerglocke läuten"] = {
230030,
},
["Zufällige Kämpfe"] = {
230033,
},
["Arrival Conversation"] = {
230037,
},
["Dummy Ping Silgryn and Kal"] = {
230051,
},
["Falkosaurierraserei"] = {
230059,
},
["Bootsruder"] = {
230062,
},
["Gefangenen Nachtgeborenen beschwören"] = {
230071,
230099,
},
["Schneefederjunges"] = {
230073,
230433,
},
["Düsterschnabeljunges"] = {
230074,
230434,
},
["Scharfkrallenjunges"] = {
230075,
230435,
},
["Blutstarrerjunges"] = {
230076,
230437,
},
["Invasionsziel abgeschlossen"] = {
230077,
},
["Nullifikation"] = {
230083,
230094,
230098,
230115,
},
["Riss stabilisieren"] = {
230086,
230089,
230258,
},
["Neu gestärkt"] = {
230087,
},
["Phasenbereich im Schreininneren"] = {
230092,
},
["Teufelskristall beschwören"] = {
230093,
230111,
230112,
230192,
},
["[DNT] Cosmetic - Heart State - Love Canoe - Periodic"] = {
230095,
},
["Schneefederjunges erlernen"] = {
230100,
},
["Gänzlich gesättigt"] = {
230102,
230103,
230104,
230105,
},
["Rettungsgondel beschwören"] = {
230107,
},
["Scharfkrallenjunges erlernen"] = {
230108,
},
["Düsterschnabeljunges erlernen"] = {
230109,
},
["Blutstarrerjunges erlernen"] = {
230110,
},
["Apprentice Aggro"] = {
230113,
},
["Helden von Ogerwatch getötet"] = {
230116,
},
["Ping Crystal"] = {
230117,
},
["Teleport: Karazhan"] = {
230118,
373515,
},
["Portal aktiviert"] = {
230119,
},
["Wächterfamiliar"] = {
230166,
},
["Garrote - Silence"] = {
230122,
280322,
},
["Wardens: Intro Conversation (Falcosaurs)"] = {
230126,
},
["Wardens: Outro Conversation (Falcosaurs)"] = {
230137,
},
["Überraschen"] = {
230138,
1222228,
},
["Hydraschuss"] = {
230139,
230143,
232753,
240427,
242997,
},
["Persönliche Phase vorladen"] = {
230145,
473639,
},
["Persönliche Phase schließen"] = {
230147,
},
["Treuer Bediensteter"] = {
230155,
},
["Dunkle Wasser"] = {
1240091,
},
["Hausputz"] = {
230199,
},
["Falkosaurierschlaf"] = {
230200,
},
["Hexagon-Zauber-FX"] = {
230204,
},
["Kill Credit: Portal Activated"] = {
230205,
},
["Item Aura"] = {
230207,
230211,
},
["Teuflische Macht"] = {
230217,
},
["Spielt HexSweeper"] = {
230220,
},
["No Falcosaur Quest Aura"] = {
230230,
},
["Kämpfergold"] = {
230231,
},
["General Trigger 1 On Falcosaur"] = {
230233,
},
["General Trigger 2 On Falcosaur"] = {
230234,
},
["General Trigger 3 On Falcosaur"] = {
230235,
},
["Kill Credit: Nightborne Prisoner"] = {
230243,
},
["Seelen verschmelzen"] = {
230247,
},
["Börse des Herausforderers"] = {
230250,
},
["Wounded Druid - Credit Aura"] = {
230253,
},
["Wounded Druid - Kill Credit"] = {
230256,
},
["Teuflische Wirkung"] = {
230269,
},
["Schlingendornblitzer"] = {
230272,
},
["Finstere Tiefe"] = {
230274,
240274,
},
["Leylinienmanipulation"] = {
230275,
},
["Legion Spawn"] = {
230280,
},
["Intro Conversation Cover"] = {
230283,
230428,
231364,
},
["Outro Conversation Cover"] = {
230284,
230432,
231368,
},
["Tank"] = {
230287,
},
["TEST KMS"] = {
230290,
},
["Stellagosa Taxi"] = {
230291,
},
["Energiefelder aktivieren"] = {
230293,
230453,
230454,
230455,
230456,
},
["Distanz-DPS"] = {
230322,
},
["Dualer Boss"] = {
230326,
},
["Negativenergiefeld"] = {
230328,
},
["Return to Start Position"] = {
230334,
},
["Ping Ship"] = {
230337,
},
["Zielenergiefeld"] = {
230338,
},
["Krachender Komet"] = {
230339,
232254,
233024,
244580,
244581,
},
["Hybrid"] = {
230340,
},
["Talon's Vengeance Intro Complete"] = {
230349,
},
["Boss RP Convo Cover"] = {
230353,
},
["Set Self to Battleship Phase"] = {
230354,
},
["Fire RP Conversation"] = {
230355,
},
["Donnernder Schock"] = {
230360,
},
["Vehicle Seat Cosmetic"] = {
230361,
},
["Arkzaun"] = {
230371,
231968,
231969,
},
["Sprungantrieb"] = {
230373,
230374,
},
["HexSweeper-Spielfeld"] = {
230378,
},
["Mal der Beute"] = {
282208,
282209,
1231992,
},
["Erfolgreiche Jagd"] = {
230382,
},
["Gejagt"] = {
230383,
284586,
313193,
315043,
346188,
431332,
1225784,
1235035,
1237918,
1250947,
1293476,
1296161,
},
["Zehrender Hunger"] = {
230384,
230855,
230920,
234459,
234661,
467239,
},
["Phloems Mantel"] = {
230388,
},
["Mantel erschaffen"] = {
230395,
230447,
},
["End Quest"] = {
230407,
230900,
},
["Weltquests der Helarjar"] = {
230408,
},
["Runebearer Spawn"] = {
230415,
},
["Legion Invasion Spawn (Imp)"] = {
230417,
},
["Nebeltalsprung"] = {
230424,
230425,
},
["Höllenstachel"] = {
230439,
233019,
233050,
233055,
233514,
241872,
},
["Kontrollpunkt"] = {
230440,
272975,
1285728,
},
["Verheerender Feger"] = {
230442,
},
["Ping Withered"] = {
230445,
231699,
},
["Kleiner Fehlschlag"] = {
230446,
},
["Lehrling anpingen"] = {
230457,
},
["Beginnt eine Runde HexSweeper"] = {
230460,
},
["Dunkelspeer schmieden"] = {
230470,
},
["Kill Credit: Fel Energy expended"] = {
230473,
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
357754,
359465,
366093,
366094,
366095,
366096,
366806,
366807,
366808,
366809,
399940,
400630,
400632,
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
["Raethas' Robe"] = {
230478,
},
["Langboot"] = {
230479,
230480,
230481,
230483,
},
["Grollender Schlag"] = {
230482,
},
["Grollender Boden"] = {
230488,
406026,
},
["Teufelskristall zerstören"] = {
230489,
},
["Lobos' Hut"] = {
230498,
},
["Segen der Läuterung"] = {
230499,
},
["Boost 2.0 - Default Talent Driver"] = {
230503,
},
["Gefangener Drache"] = {
230506,
},
["Prahlerische Kanalisierung"] = {
230507,
},
[""] = {
348199,
348203,
348228,
348229,
348230,
348263,
348264,
348306,
348310,
348352,
348388,
348393,
348394,
348441,
348636,
348693,
348696,
348751,
348831,
353816,
369150,
399322,
399714,
399715,
421179,
421180,
421801,
430341,
430347,
430484,
237678,
237679,
238571,
238600,
240207,
240375,
241942,
278838,
280230,
303635,
303637,
303638,
303639,
303640,
303641,
303642,
303643,
303645,
303646,
303647,
303648,
303649,
303650,
303652,
303653,
303654,
303655,
303656,
303658,
303659,
303660,
303661,
303662,
303663,
303664,
303665,
303666,
303667,
303668,
303669,
303670,
303671,
303711,
303745,
303768,
303771,
303773,
303774,
303775,
303776,
303787,
303798,
303804,
303858,
305028,
306226,
306281,
309529,
319501,
319534,
348107,
348163,
348181,
348186,
348193,
348196,
348198,
},
["Teufelskanone zerstören"] = {
230670,
242721,
},
["Teufelsseelenexperimente"] = {
230671,
},
["Verdorrten beschwören"] = {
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
["7.0 Professions - Fishing - Drop Fish"] = {
230773,
},
["Runde beginnen"] = {
230842,
230884,
230891,
},
["Experiment beginnen"] = {
230843,
230969,
},
["Schmuckstück des prahlerischen Knappen"] = {
230846,
},
["Schmuckstück des prahlerischen Grunzers"] = {
230847,
},
["Hut erschaffen"] = {
230849,
},
["Spiel abbrechen"] = {
230858,
278472,
},
["Experiment 1 Aura"] = {
230868,
},
["Experiment 2 Aura"] = {
230870,
},
["Experiment 3 Aura"] = {
230871,
},
["Torm Attack Door 2h"] = {
230873,
},
["Richtiges Fass ausgewählt"] = {
230877,
},
["Falsches Fass ausgewählt"] = {
230878,
},
["Torm Attack Door 1h"] = {
230880,
},
["Fass auswählen"] = {
230882,
},
["Fortgeschrittene Experimente"] = {
230883,
},
["Auf einer Quest"] = {
230893,
231640,
},
["Prahlerisches Pony"] = {
230894,
},
["Runde erfolgreich"] = {
230902,
},
["Prahlerischer Wolf"] = {
230904,
},
["Spiel abgeschlossen"] = {
230907,
231959,
231960,
231961,
231962,
},
["Despawn Board"] = {
230908,
},
["Runde fehlgeschlagen"] = {
230910,
},
["Conversation: Enter Survey Area"] = {
230918,
},
["Conversation: Survey Complete"] = {
230919,
},
["Credit - Apprentice Questioned"] = {
230921,
},
["Conversation: Experiments Complete"] = {
230922,
},
["Bonuszeit"] = {
230923,
350441,
},
["Credit - Kyla Questioned"] = {
230924,
},
["Credit - Elaine Questioned"] = {
230925,
},
["Credit - Girrum Questioned"] = {
230926,
},
["Credit - Ku'ash Questioned"] = {
230927,
},
["Credit - Wix Questioned"] = {
230928,
},
["Credit - Kimzi Questioned"] = {
230929,
},
["Credit - Neal Questioned"] = {
230930,
},
["Orb"] = {
230932,
},
["Kristalle deaktivieren"] = {
230937,
},
["Book"] = {
230940,
},
["Muh"] = {
230942,
},
["Diener herbeirufen"] = {
274255,
274256,
},
["Manasonde"] = {
230948,
},
["Prereq - Xylem's Tower"] = {
230952,
},
["Leyblitz"] = {
230953,
},
["Bullenhorn"] = {
230957,
},
["Ketten der Verbannung"] = {
230958,
231147,
231155,
231157,
231158,
},
["Das geheime Kuhlevel"] = {
230964,
230965,
},
["Permanent Feign Death (Burned, Fel, Drowned AnimKit)"] = {
230967,
},
["Schatten verbannen"] = {
230968,
232750,
},
["Teufelswiderstand"] = {
230970,
},
["Temporaler Eifer"] = {
252472,
},
["Xylem kanalisiert"] = {
230977,
},
["Summon Portal to Cow Level"] = {
230979,
},
["Dummy Aura: ON A BOAT"] = {
230985,
},
["Steigt ein"] = {
230986,
},
["Credit - Xylem Escapes"] = {
230991,
},
["Schattennetz"] = {
230994,
230995,
230996,
231632,
},
["Vase des Meisters"] = {
231000,
},
["Cosmetic Shadow Wrap Spawn Spell"] = {
231001,
},
["Stachelklauen"] = {
231003,
},
["Ping Summons"] = {
231010,
286676,
311221,
312444,
314499,
322241,
364093,
386929,
386932,
},
["Drop Coin"] = {
231012,
},
["Verdorrtenausbilder"] = {
231014,
},
["Zauberwähler"] = {
231045,
},
["Analysiert Leyenergie"] = {
231062,
},
["Blitzartige Reflexe"] = {
231065,
},
["Widerstandsfähige Verdorrte beschwören"] = {
231090,
231093,
},
["Souls of the Damned Driver"] = {
231100,
},
["Dämonenjägereinstieg"] = {
231104,
},
["Schätze der Verheerten Küste"] = {
231115,
},
["Teufelsschildaura"] = {
231145,
},
["Kreaturenteufelsschild"] = {
231153,
},
["Geringe Teufelsstrahlung"] = {
231186,
},
["Teufelsfeuerkanone"] = {
231187,
231189,
231216,
231217,
231218,
231219,
231220,
231221,
},
["Matriarchin bandagieren"] = {
231191,
231197,
231198,
231199,
},
["Eindringling beschwören"] = {
231192,
},
["Vorzauber für Teleport"] = {
231202,
237661,
361505,
},
["Arkaner Rausch"] = {
297910,
},
["Mondrunenstatus"] = {
231210,
231236,
231239,
},
["Schattenrunenstatus"] = {
231211,
231235,
231238,
},
["Teufelsentzug"] = {
231212,
231232,
231234,
234437,
},
["Kaskadenschläge"] = {
231222,
231514,
},
["Rune anpingen"] = {
231224,
243860,
},
["Runenverschiebung"] = {
231227,
231237,
231246,
243858,
243864,
243867,
},
["TEMP - CHANGE ME"] = {
231241,
},
["Stärkende Beschwörung"] = {
231248,
},
["Arkaner Meteor"] = {
231254,
},
["Hat Diener"] = {
231259,
},
["Conversation: Quest Complete"] = {
231268,
},
["Nebel des Krieges"] = {
231275,
239469,
284312,
286851,
301197,
354076,
},
["Accept Cover"] = {
231289,
},
["Ping Arluelle"] = {
231292,
},
["Thalyssra and Arluelle Conversation"] = {
231294,
},
["Werkzeugkasten"] = {
231302,
},
["Seele des zweiten Gesichts"] = {
231306,
},
["Despawn Pet"] = {
231313,
},
["Arkanetische Peitschenschläge"] = {
231314,
},
["Instakill Self"] = {
231320,
},
["Kopter"] = {
231322,
},
["Foliant"] = {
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
["Lochkarte beschaffen"] = {
231326,
},
["Schaltpultexplosion"] = {
231330,
231528,
},
["Teufelsversenkung"] = {
231336,
},
["Nachtbrunnenentladung"] = {
231352,
},
["Strahlendes Echo"] = {
445722,
450146,
450147,
450372,
450377,
450382,
450386,
450388,
450390,
450392,
},
["Valarjar verwandeln"] = {
231360,
231451,
},
["Breaking Out: Hidden Kill Credits to Player on Login Area-Assigned Aura"] = {
231371,
},
["Schildwachenschlag"] = {
231381,
278214,
278215,
424217,
424241,
},
["Göttliche Vergeltung"] = {
406155,
},
["Göttlicher Blitz"] = {
251614,
},
["Tentakelschlag aktivieren"] = {
231386,
},
["Soul Shield Prevention Aura"] = {
231387,
232760,
},
["_JKL - test merge"] = {
231389,
},
["Bindung trennen"] = {
231391,
},
["Brennende Eruption"] = {
233025,
},
["Teleportationsaura"] = {
231399,
231402,
},
["Teleport: Die Immermondterrasse"] = {
231400,
231401,
},
["Versklavte Seele"] = {
231409,
},
["Kleiner Zauber des Lebens"] = {
1239922,
},
["Kleiner Zauber der Trägheit"] = {
1239917,
},
["Zauber der Stärke"] = {
1239915,
},
["Zauber der Geschicklichkeit"] = {
1239913,
},
["Larry Soul"] = {
231425,
},
["Mörderisches Omen der Schattenklinge"] = {
240982,
},
["Goldenes Streitross des Hochlords"] = {
241853,
},
["Mondschwingengestalt des Erzdruiden"] = {
241857,
243612,
243616,
243619,
243719,
},
["Wütender Sturm des Scharfsehers"] = {
241852,
},
["Trotzender Schlag"] = {
231448,
},
["Rüstungsvorschau: Gold"] = {
231449,
},
["Strahlenbeschuss"] = {
231452,
},
["Pfeiler des Kummers zerstören"] = {
231457,
},
["Arkanospalten"] = {
231461,
},
["Harvester Spawn"] = {
231490,
},
["Spire of Woe - Damage Effect"] = {
231492,
231517,
},
["Seele versklaven"] = {
231497,
233874,
240235,
},
["Strahl des Pfeilers des Kummers"] = {
231498,
231516,
},
["Riesenzauber der Schlange"] = {
1239909,
},
["Riesenzauber des Unerschütterlichen"] = {
1239903,
},
["Bombe platzieren"] = {
231508,
240502,
240697,
},
["Boost Experience - Gryphon Safety Timer"] = {
231511,
},
["Boost Experience - Gryphon Safety Timer - Teleport"] = {
231515,
},
["Dunkle Kanalisierung"] = {
231519,
323589,
326410,
329105,
329208,
330430,
341935,
},
["Conversation: Nerus Appears"] = {
231520,
},
["Armor Cosmetic Spawn-In"] = {
231521,
},
["Violetter Prallball"] = {
231529,
},
["Rune der Folter"] = {
231531,
},
["Legion Invasion Spawn"] = {
231533,
1241366,
},
["Rune neutralisieren"] = {
231534,
},
["Temp Cutscene"] = {
231536,
234237,
326547,
326550,
},
["Force Reaction Demons"] = {
231537,
},
["Licht der Besserung"] = {
231542,
},
["Long Range Trigger"] = {
231557,
},
["Helyatosis"] = {
231561,
235130,
},
["Progress Update"] = {
231566,
},
["Kro'nak Appears"] = {
231569,
},
["Atem des Drachen"] = {
231572,
231573,
231574,
231575,
},
["Statuenhaft"] = {
231576,
231591,
231597,
231599,
285948,
},
["Zum SNG-Dungeon teleportieren"] = {
231585,
232526,
232536,
233379,
233380,
234517,
306975,
324186,
337212,
361511,
},
["Victoire Intro Conversation"] = {
231593,
},
["Opfergabe platzieren"] = {
231600,
1239490,
},
["AI Cast - Placing Offering"] = {
231601,
},
["Assassinen beschwören"] = {
231604,
231620,
233221,
233235,
233236,
238646,
348745,
349921,
349922,
350062,
350064,
},
["Ch 5 Intro Event Complete"] = {
231607,
231693,
},
["Moose Round-Up Area Trigger Entered"] = {
231608,
231609,
},
["Cosmetic - lift off"] = {
231613,
},
["Karam beschwören"] = {
231614,
231615,
},
["Karam freigeben"] = {
231616,
},
["Slowfall Area Trigger"] = {
231617,
},
["Verborgene Bedrohungen"] = {
231621,
},
["Shot Taken Marker"] = {
231624,
},
["Sound Wave Trigger"] = {
231625,
},
["Horn des Frostwyrms"] = {
231629,
},
["Bassdusche! (Welle)"] = {
231631,
},
["Essenzborn"] = {
353937,
},
["Treffer"] = {
231636,
466992,
},
["Befragen"] = {
231637,
295773,
295775,
295776,
1244409,
1244418,
},
["Manifest erschaffen"] = {
231641,
},
["Drop the Bass! Trigger"] = {
231643,
},
["Leben simulieren"] = {
231734,
233144,
},
["Dunk Range Trigger"] = {
231650,
},
["Korbleger"] = {
231651,
},
["[DNT] Harbor Nightborne At Attention"] = {
231654,
},
["Long Range Override"] = {
231658,
},
["Dunk Range Override"] = {
231660,
},
["Bassdusche!"] = {
231662,
},
["Leben entwerfen"] = {
231664,
231936,
231983,
232008,
232009,
},
["Rozzeleth ist in der Nähe"] = {
231666,
},
["Verbessertes Sprinten"] = {
231691,
},
["RP gesehen"] = {
231697,
},
["Aufsteigende Seelen, kosmetisch"] = {
231700,
},
["Feuerelemente"] = {
231704,
},
["Ari Event"] = {
231706,
},
["Arcane Beam (Cosmetic)"] = {
231707,
235204,
236337,
},
["Sound Wave Passive"] = {
231711,
},
["Drop the Bass! Passive"] = {
231713,
},
["Überschüssige Feuerenergie"] = {
231717,
237279,
},
["Abgestumpfte Nerven"] = {
231719,
},
["Seherkugel der Dämmerwache untersuchen"] = {
231720,
},
["Simuliertes Leben"] = {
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
["Assassinenboss beschwören"] = {
231728,
},
["Desorientierender Rauch"] = {
231730,
},
["Ping Karam - Assassin Boss"] = {
231733,
},
["Ping Karam - Run to Broken Shore"] = {
231739,
},
["Zum Mondtiegel teleportieren"] = {
231740,
},
["Nightborne Soulstone Fel - Imprisoned"] = {
231745,
},
["Arkane Winde"] = {
231747,
231759,
},
["Flehen"] = {
231748,
},
["Erwartet das Urteil"] = {
231751,
},
["Remind Player"] = {
231758,
},
["Runen bannen"] = {
231761,
},
["Portal Effect: The Broken Shore"] = {
231763,
},
["Präzisionssensoren"] = {
231764,
},
["Vernichtender Biss"] = {
231772,
},
["Blackfeather Messenger Kill Credit"] = {
231776,
},
["Dämonenwut"] = {
474197,
1223533,
},
["Fleischklops Hunger"] = {
231779,
231782,
},
["Teufelsschwingenschwarm"] = {
231781,
},
["Tötungsphase"] = {
231783,
244525,
},
["Korbwurf"] = {
231789,
},
["Feuerwelle 01"] = {
231797,
},
["kill credit"] = {
231798,
},
["Ly'leth Message 1"] = {
231801,
},
["Ly'leth Message 2"] = {
231802,
},
["Ly'leth Message 3"] = {
231803,
},
["Ly'leth Message 4"] = {
231804,
},
["Feuerwelle 02"] = {
231805,
},
["Feuerwelle 03"] = {
231806,
},
["Feuerwelle 04"] = {
231807,
},
["Feuerwelle 05"] = {
231808,
},
["Erinnerungsentzug"] = {
231810,
},
["Summon Fire Elemental - Wave 01"] = {
231812,
},
["Grüner Prallball"] = {
231813,
},
["Orangefarbener Prallball"] = {
231814,
},
["Kultist ertrinkt"] = {
231815,
},
["Kultist zieht"] = {
231816,
},
["Summon Effect"] = {
231818,
},
["Judgment Awaits: Creature Invis"] = {
231819,
},
["Levia Location Credit"] = {
231820,
},
["Levia Information  Credit"] = {
231821,
},
["Heiligkanalisierung"] = {
231825,
245688,
248351,
279250,
301178,
315366,
319931,
468602,
},
["Ping Karam - Run to 3rd Loc"] = {
231826,
},
["Klinge des Zorns"] = {
281178,
},
["Arkane Bombe platzieren"] = {
231839,
231840,
},
["Kunst des Krieges"] = {
231843,
},
["Guarms Kauknochen"] = {
231846,
235900,
},
["Edelstein verwenden"] = {
231849,
},
["Dimensionssturz"] = {
231851,
},
["Teleport - Violet Citadel"] = {
231855,
},
["Teufelsnebel"] = {
231856,
237872,
},
["Teleport - Twisting Nether"] = {
231857,
237663,
},
["Aktivierter Edelstein"] = {
231864,
232268,
232269,
232270,
},
["Verdorrtenschutz"] = {
231866,
},
["Unangenehmes Aussickern"] = {
231867,
231875,
231879,
},
["Böse Bindung"] = {
231869,
},
["Knochen fallen lassen"] = {
231874,
231913,
232036,
235737,
},
["Dispersing Fire Energy - Fire Beam"] = {
231877,
},
["Teleport - New Dalaran"] = {
231880,
},
["Teleport - Broken Shore"] = {
231882,
},
["Fire Wave 01 - Missile 01"] = {
231891,
},
["Fire Wave 01 - Missile 02"] = {
231892,
},
["Fire Wave 01 - Missile 03"] = {
231893,
},
["Fire Wave 01 - Missile 04"] = {
231894,
},
["Teufelswahnverwandlung"] = {
231897,
},
["Fire Disc - Uninteractible Effect"] = {
231898,
},
["Stimmungsschwankungen"] = {
231903,
231905,
},
["Fleischklopshieb"] = {
231908,
},
["'Feuerelemente' abbrechen"] = {
231909,
},
["Permanent Feign Death (Arcane Burned v2)"] = {
231918,
},
["Landminenschild"] = {
231919,
},
["Okularimplantate"] = {
231921,
},
["Summon Fire Elemental - Wave 02"] = {
231922,
},
["Fire Wave 02 - Missile 01"] = {
231923,
},
["Dämon teleportieren"] = {
231927,
465783,
},
["Funkensprühend"] = {
231940,
231965,
},
["Portal ermächtigen"] = {
231942,
334994,
353540,
358684,
},
["Disruptor platzieren"] = {
231944,
},
["Schwacher Lichtbogen"] = {
231945,
},
["Ausgewogener Lichtbogen"] = {
231946,
},
["Starker Lichtbogen"] = {
231947,
},
["Azsuna 03 - Update"] = {
231949,
},
["Arinor Appears"] = {
231951,
},
["7.1.5 Class Hall - Brawlers - Fight One Success - Kill Credit"] = {
231964,
},
["Feuerscheibe beschwören"] = {
231972,
},
["Frostscheibe beschwören"] = {
231973,
},
["Arkanscheibe beschwören"] = {
231974,
},
["Arkanbarriere der Erfrischung"] = {
231982,
},
["Teufelssteinanhänger"] = {
231984,
},
["Arkanelemente"] = {
231986,
},
["Arcane Disc - Uninteractible Effect"] = {
231987,
},
["'Arkanelemente' abbrechen"] = {
231988,
},
["Heilige Zerstörung"] = {
231989,
232001,
},
["Frostelemente"] = {
231992,
},
["Frost Disc - Uninteractible Effect"] = {
231993,
},
["'Frostelemente' abbrechen"] = {
231994,
},
["Glyphe 'Getreues Ross'"] = {
231996,
},
["Gezackte Abreibung"] = {
231998,
},
["'Leben entwerfen' abbrechen"] = {
232005,
},
["Summon Fire Elemental - Wave 03"] = {
232011,
},
["Summon Fire Elemental - Wave 04"] = {
232012,
},
["Flug nach Mardum"] = {
232013,
},
["Fire Wave 03 - Missile 01"] = {
232014,
},
["Fire Wave 03 - Missile 02"] = {
232015,
},
["Fire Wave 03 - Missile 03"] = {
232016,
},
["Fire Wave 04 - Missile 01"] = {
232018,
},
["Fire Wave 04 - Missile 02"] = {
232019,
},
["Summon Fire Elemental - Wave 05"] = {
232022,
},
["Fire Wave 05 - Missile 01"] = {
232024,
},
["Umhang der flimmernden Runen"] = {
232025,
},
["Frostwelle 01"] = {
232029,
},
["Frostwelle 02"] = {
232030,
},
["Frostwelle 03"] = {
232031,
},
["Frostwelle 04"] = {
232032,
},
["Frostwelle 05"] = {
232033,
},
["Überschüssige Frostenergie"] = {
232034,
237283,
},
["Hochschleuderfeld"] = {
232041,
245081,
},
["Zersplitternder Knochen"] = {
232048,
232050,
},
["Seuchengriff"] = {
232051,
232052,
232053,
},
["Energiewall"] = {
232058,
},
["Energieboden"] = {
232059,
},
["Heilige Ermächtigung"] = {
232067,
},
["Befreiter Geist"] = {
232069,
},
["Abgelegtes Buch"] = {
232070,
},
["Übertrieben großes Buch"] = {
232071,
},
["Kill Credit: Legion Portal Closed"] = {
232078,
},
["Terrie - Decal Test"] = {
232081,
},
["Leyimpulssignal aktivieren"] = {
232082,
},
["Ablegen"] = {
232083,
439772,
1214626,
1218638,
1280594,
1280599,
1280623,
1280653,
1280654,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 01"] = {
232088,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 02"] = {
232089,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 03"] = {
232090,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 04"] = {
232091,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 05"] = {
232092,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 06"] = {
232093,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 07"] = {
232094,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 08"] = {
232095,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 09"] = {
232096,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 10"] = {
232097,
},
["7.1 Dungeon - Karazhan - Bonus Roll Loot - Boss 11"] = {
232098,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 01"] = {
232099,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 02"] = {
232100,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 03"] = {
232101,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 04"] = {
232102,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 05"] = {
232103,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 06"] = {
232104,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 07"] = {
232105,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 08"] = {
232106,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 09"] = {
232107,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 10"] = {
232108,
},
["7.1 Dungeon - Karazhan - Bonus Roll Prompt - Boss 11"] = {
232109,
},
["Find Dash Target"] = {
232110,
},
["Portal in die Feuerlande"] = {
232116,
232119,
232120,
},
["Current Complete Thalyssra Ping"] = {
232117,
},
["Crown Visual"] = {
232122,
},
["Hydmall Aggro VO"] = {
232131,
},
["Hyrja Aggro VO"] = {
232132,
},
["Transformation: Dämonisch"] = {
232133,
232140,
},
["Blutiger Hieb"] = {
232135,
254268,
292179,
},
["Gleißende Gabeln"] = {
232137,
232142,
232144,
},
["Spawn Rockcrawler Spider"] = {
232138,
},
["Summon Frost Elemental - Wave 01"] = {
232139,
},
["Frost Wave 01 - Missile 01"] = {
232141,
},
["Dämonische Sinne"] = {
232143,
},
["Frost Wave 01 - Missile 02"] = {
232145,
},
["Frost Wave 01 - Missile 03"] = {
232146,
},
["Frost Wave 01 - Missile 04"] = {
232147,
},
["Frost Wave 01 - Missile 05"] = {
232148,
},
["Frost Wave 01 - Missile 06"] = {
232149,
},
["Kara Kazham!"] = {
232153,
232154,
},
["Library Phase Area Trigger"] = {
232155,
},
["Spektraldienst"] = {
232156,
},
["Scanner Beam"] = {
232159,
},
["Sentry Beam"] = {
232160,
232180,
232415,
232421,
},
["Start Conversation: Fel Hammer in Trouble"] = {
232164,
},
["AI Cast - Illidari Gateway"] = {
232171,
},
["Waning Refuge Complete Conversation"] = {
232179,
},
["Investigate Ritual Credit"] = {
232181,
},
["Unersättlicher Schlund"] = {
232183,
232184,
},
["Investigate Levia Notes Credit"] = {
232187,
},
["Investigate Succubi Book Credit"] = {
232188,
},
["Crystal Wave Event Credit"] = {
232189,
},
["_JKL - Targeting Test"] = {
232190,
},
["Befehlsgebrüll"] = {
232192,
239425,
239426,
239427,
448847,
1300220,
1300229,
1300245,
},
["Berserkertrampeln"] = {
232197,
232224,
},
["Blink Visual"] = {
232198,
},
["Teleport: Oculeths Testkammer"] = {
232201,
},
["Gezeitenheiler beschwören"] = {
232204,
},
["Despawn Frost Elementals - Wave 01"] = {
232205,
},
["Würdig"] = {
232214,
356415,
},
["Soul Beam"] = {
232216,
232239,
232645,
},
["Soul Beam Trap"] = {
232218,
},
["Instabilen Riss schließen"] = {
232228,
},
["Geistverwundung"] = {
1273097,
},
["Vergraben"] = {
232238,
275166,
},
["Seele dominieren"] = {
232246,
},
["Zwölfsaitige Gitarre"] = {
232247,
232596,
232597,
232598,
232599,
},
["Ausbruch: Explosion im Gefängnis der Illidari"] = {
232248,
},
["Bösen Verdorrten beschwören"] = {
232251,
},
["Dinoansturm"] = {
232252,
232261,
232267,
1259083,
1259085,
},
["Beschwörer zwingen, böse Verdorrte zu beschwören"] = {
232253,
},
["Titanenessenz"] = {
232255,
232258,
258040,
},
["7.1 Suramar Chapter Quests"] = {
232262,
},
["Find Target Behind Player"] = {
232263,
},
["Dash Buff"] = {
232266,
},
["Motorisiertes Zahnrad im Uhrzeigersinn"] = {
232276,
},
["Zahnrad gegen Uhrzeigersinn"] = {
232280,
},
["Zu Elisande teleportieren"] = {
232284,
},
["Zahnrad im Uhrzeigersinn"] = {
232283,
},
["Dinotaumel"] = {
232285,
},
["Zu Kammern teleportieren"] = {
232287,
},
["Zu Gul'dan teleportieren"] = {
232292,
},
["Dinodickkopf"] = {
232293,
},
["Zum Auge der Ewigkeit reisen"] = {
232296,
},
["Speak with Kalec Credit"] = {
232298,
},
["Sichtweite"] = {
232299,
},
["Sichtweite abbrechen"] = {
232300,
},
["Prüfung der Auserwählten"] = {
232301,
},
["~Fel Dissolve In~"] = {
232302,
235664,
237765,
},
["Azsuna 04 - Update"] = {
232303,
},
["Innen"] = {
232304,
327177,
330891,
},
["Abyssisches Zermalmen"] = {
232305,
232306,
},
["Conversation - Felsoul Experiments Intro"] = {
232311,
},
["Conversation: Nerus Champion"] = {
232312,
},
["Conversation - Felsoul Experiments Final"] = {
232313,
},
["V.O Controller"] = {
232314,
},
["Gate Siege - Intro"] = {
232328,
},
["Gate Siege - Intro, Clean Up"] = {
232329,
},
["Summon Frost Elemental - Wave 02"] = {
232335,
},
["Frost Wave 02 - Missile 01"] = {
232336,
},
["Frost Wave 02 - Missile 02"] = {
232337,
},
["Frost Wave 02 - Missile 03"] = {
232338,
},
["Frost Wave 02 - Missile 04"] = {
232339,
},
["Totem des heilenden Baches"] = {
232343,
232383,
},
["Totem des Schutzes"] = {
232344,
232377,
},
["Totem der Belebung"] = {
232345,
232387,
},
["Kor'vas beschwören"] = {
232347,
},
["Kor'vas Blutdorn ist nahe"] = {
232348,
},
["Totem der Wildheit"] = {
232349,
232380,
},
["Vandel beschwören"] = {
232351,
},
["Lady S'theno"] = {
232353,
235506,
235507,
235508,
235509,
},
["Magmafaust"] = {
298969,
298971,
338331,
},
["Dunkle Reflexion"] = {
232388,
232390,
324094,
},
["Astrale Harmonie"] = {
232378,
},
["Guarms Lieblingsknochen"] = {
232391,
232393,
},
["Battle Camera"] = {
232392,
},
["Summon Wave Event Controller"] = {
232395,
},
["Skybox der Legion"] = {
232407,
},
["Chaotisches Zornross des Netherfürsten"] = {
232412,
241851,
},
["Leylinien stören"] = {
232413,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 01"] = {
232424,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 02"] = {
232426,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 03"] = {
232427,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 04"] = {
232428,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 05"] = {
232429,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 06"] = {
232430,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 07"] = {
232431,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 08"] = {
232432,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 09"] = {
232433,
},
["7.0 Raid Nighthold - Bonus Roll Loot - Boss 10"] = {
232434,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 01"] = {
232436,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 02"] = {
232437,
},
["First Aid - Crumpled Note Credit"] = {
232792,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 03"] = {
232438,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 04"] = {
232439,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 05"] = {
232440,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 06"] = {
232441,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 07"] = {
232442,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 08"] = {
232443,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 09"] = {
232444,
},
["7.0 Raid Nighthold - Bonus Roll Prompt - Boss 10"] = {
232445,
},
["Verderbtes Axion"] = {
232449,
232452,
},
["Nahtlose Instanz verlassen"] = {
232456,
},
["Teleport: Die Nachtfestung"] = {
262338,
265577,
},
["Minerva beschwören"] = {
232458,
236456,
},
["Mutter anpingen"] = {
232459,
},
["Minerva ist nahe"] = {
232460,
},
["Schwebende Scheibe des Lehrlings"] = {
232461,
},
["7.1 Raid Trial of Valor - Bonus Roll Loot - Boss 01"] = {
232462,
},
["7.1 Raid Trial of Valor - Bonus Roll Loot - Boss 02"] = {
232463,
},
["7.1 Raid Trial of Valor - Bonus Roll Loot - Boss 03"] = {
232464,
},
["7.1 Raid Trial of Valor - Bonus Roll Prompt - Boss 01"] = {
232466,
},
["7.1 Raid Trial of Valor - Bonus Roll Prompt - Boss 02"] = {
232467,
},
["7.1 Raid Trial of Valor - Bonus Roll Prompt - Boss 03"] = {
232468,
},
["Teleport: Schlachtzugseingang"] = {
232470,
},
["Nighthold Conversation"] = {
232475,
},
["Play Scene 1"] = {
232480,
232486,
},
["Cancel Auras and Clean Up"] = {
232481,
},
["Camera 01 Aura - Graveyard"] = {
232487,
},
["Camera 02 Aura - North Road"] = {
232489,
},
["Switch Camera"] = {
232490,
232524,
},
["Brian's LFG Dungeon Teleport"] = {
232492,
},
["Missile Area Trigger"] = {
232503,
},
["Schattenfackel beschwören"] = {
232505,
},
["Shadow Torch Area Trigger"] = {
232506,
},
["Schattenfackeln suchen"] = {
232507,
},
["Missile Charge to Torch"] = {
232509,
},
["Play Scene 2"] = {
232515,
232516,
},
["Daumyr erwecken"] = {
232517,
236415,
},
["Timerleiste abbrechen"] = {
232518,
},
["Get Player Unit"] = {
232522,
233508,
234363,
},
["Sterbende Sterne"] = {
232546,
410544,
410559,
},
["Astromancer Stars Pre-Combat Visual [DO NOT TRANSLATE]"] = {
232550,
},
["Teleport from Ship [DNT]"] = {
232558,
234203,
},
["Backup if Quest Complete"] = {
232560,
},
["Minerva reitet auf der Brutmutter"] = {
232561,
},
["Play Scene 3"] = {
232562,
232563,
},
["Skyfire Deck Gun Check"] = {
232564,
},
["Force Cast: Skyfire Deck Gun Check"] = {
232565,
},
["Fire Wave 01 - Missile 05"] = {
232567,
},
["Fire Wave 01 - Missile 06"] = {
232568,
},
["Sengender Strahl"] = {
236885,
355495,
355496,
1253539,
1253540,
},
["Glutregen"] = {
232574,
},
["Türschloss"] = {
232575,
},
["Invigorating Totem Channel Visual"] = {
232577,
},
["Totem of Ferocity Channel Visual"] = {
232578,
},
["Warding Totem Channel Visual"] = {
232579,
},
["Odynteleport"] = {
232580,
232581,
},
["Auserwähltenteleport"] = {
232582,
232583,
},
["Play Scene 4"] = {
232589,
232590,
},
["Startklar"] = {
232595,
},
["Quests der 2. Woche forcieren"] = {
232603,
},
["Quests der 3. Woche forcieren"] = {
232604,
},
["Illidan Spawn Visual Helheim"] = {
232611,
},
["Soul Prism Visual"] = {
232616,
},
["Sichtbarkeit von Kor'vas auf dem Balkon"] = {
232619,
},
["Kor'vas on Balcony Visibility - Cancel Aura"] = {
232620,
},
["Seelensplitter manipulieren"] = {
232626,
232627,
},
["Anhänger: Lady S'theno"] = {
232628,
},
["Pet Battle Dungeon: Wailing Caverns"] = {
232629,
},
["Dimension Fall Mid Fall"] = {
232630,
},
["Scenario: Wailing Critters"] = {
232631,
},
["Rain of Embers - Area Creator"] = {
232638,
},
["Maskerade: Manasäbler"] = {
232641,
},
["Manasäblerverkleidung des Arkanisten"] = {
232644,
},
["Seelensplitterbetäubung"] = {
232651,
232655,
},
["Paranoid"] = {
233292,
290021,
},
["Eine Nacht in Karazhan"] = {
232663,
},
["Schleichende Schatten"] = {
232664,
},
["Titel: Rektor"] = {
232676,
},
["Ghost Equipment Cosmetic"] = {
232686,
},
["Ping Soul Well 0"] = {
232688,
},
["Ping Soul Well 1"] = {
232689,
},
["Ping Soul Well 2"] = {
232690,
},
["Ping Soul Well 3"] = {
232691,
},
["Ping Soul Well 4"] = {
232693,
},
["Ping Soul Well 5"] = {
232694,
},
["Ghost Beam Cosmetic"] = {
232695,
232715,
232716,
250528,
250625,
},
["Zum Hof teleportieren"] = {
232703,
},
["Zu den Katakomben teleportieren"] = {
232705,
},
["Verwandlung - Kriegshäuptling"] = {
232710,
},
["Verwandlung - Nekrolyth"] = {
232711,
},
["Verwandlung - Hexenmeister"] = {
232712,
},
["Verwandlung - Wolf"] = {
232713,
},
["Vrykulboss reitet auf Drache"] = {
232714,
},
["Schneidender Tornado"] = {
232723,
232732,
234548,
234809,
234821,
},
["Fire Wave 03 - Missile 04"] = {
232734,
},
["Fire Wave 03 - Missile 05"] = {
232735,
},
["Fire Wave 03 - Missile 06"] = {
232736,
},
["Fire Wave 03 - Missile 07"] = {
232737,
},
["Fire Wave 03 - Missile 08"] = {
232738,
},
["Verschlingender Schlund"] = {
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
["Ossunet beschwören"] = {
232756,
},
["Vellius rufen"] = {
232757,
},
["Seelenschild senken"] = {
232763,
},
["Kill Credit - Entered Breach Portal"] = {
232766,
},
["Masquerade Completed - Criteria Check"] = {
232768,
},
["Geborgener Teufelsstein"] = {
232778,
232815,
232817,
},
["First Aid - Singed Note Credit"] = {
232783,
},
["First Aid - Singed Letter Credit"] = {
232784,
},
["First Aid - Singed Plea Credit"] = {
232785,
},
["First Aid - Fevered Note Credit"] = {
232786,
},
["First Aid - Fevered Letter Credit"] = {
232787,
},
["First Aid - Fevered Plea Credit"] = {
232788,
},
["First Aid - Fevered Prayer Credit"] = {
232789,
},
["First Aid - Fevered Request Credit"] = {
232790,
},
["First Aid - Crumpled Letter Credit"] = {
232791,
},
["First Aid - Crumpled Request Credit"] = {
232793,
},
["First Aid - Bloody Letter Credit"] = {
232794,
},
["First Aid - Bloody Note Credit"] = {
232795,
},
["First Aid - Bloody Plea Credit"] = {
232796,
},
["First Aid - Bloody Prayer Credit"] = {
232797,
},
["First Aid - Bloody Request Credit"] = {
232799,
},
["Teufelssteinaura"] = {
232813,
},
["7.0 Raid Nighthold - Determination Line Push Loot - Boss 06"] = {
232816,
},
["Ich nehme dich!"] = {
232828,
232831,
},
["Erscheinen von Hati zurücksetzen"] = {
232830,
},
["Seltsames Schillern"] = {
232847,
},
["Gib's Fäustchen"] = {
232854,
},
["Sichere Landung"] = {
232856,
338335,
},
["Complete Flight - Speak Trigger"] = {
232862,
},
["Flug abschließen"] = {
232863,
232864,
},
["Clear Power Meter - Self"] = {
232865,
},
["Knacker"] = {
232871,
},
["Summon Fel Creep Area Triggers"] = {
232869,
},
["Teleport: Verheerte Küste"] = {
232870,
},
["7.1 Raid Trial of Valor - Artifact Power - Boss 01"] = {
232873,
},
["Flare Gun - Aura"] = {
232874,
232875,
},
["Niuzaos Essenz"] = {
232876,
232877,
},
["Knacker wegschicken"] = {
232878,
},
["Wall Area Trigger"] = {
232887,
},
["[DND] Cleanup"] = {
232895,
252318,
},
["Screen Effect - Saturated"] = {
232900,
},
["Screen Effect - Night Vision"] = {
232901,
},
["Besudelnde Tinte"] = {
232902,
232903,
232918,
233302,
234178,
},
["Kor'vas verstecken"] = {
232904,
},
["Start Conversation: Stormstout Brewery in Trouble"] = {
232906,
},
["Schneefallwolke"] = {
232907,
},
["Schneefallwolke (groß)"] = {
232908,
},
["Flug zur Brauerei Sturmbräu"] = {
232910,
},
["[DNT] Arluelle Interact"] = {
232911,
},
["Ekelhafte Tinte"] = {
232919,
},
["Generische rote Winterhauchmütze"] = {
232920,
},
["Reist auf dem Drachen zur Brauerei Sturmbräu"] = {
232926,
},
["Boost 2.0 [Hunter|Survival] - Watcher"] = {
232927,
},
["Summon Tak-Tak's Kite (TO Stormstout Brewery Scenario)"] = {
232928,
},
["Set Spell Template"] = {
232953,
},
["Something's Not Quite Right Cleanup"] = {
232976,
},
["Ätzende Larve zertreten"] = {
232981,
},
["Brewfest Hat"] = {
232983,
},
["Cosmetic Nature Cast"] = {
232989,
},
["Cosmetic - Magic Channel Omni"] = {
232992,
},
["Draw Power - Mythic - Clean Up"] = {
233002,
},
["Teufelsflammenaura"] = {
251414,
},
["Pandarenfassbinder beschwören"] = {
233014,
},
["Temp Fel Shader"] = {
233026,
},
["Leichenverwahrung"] = {
233033,
},
["7.1 PTR Only Suramar Catchup"] = {
233032,
},
["Fel-loc"] = {
233034,
233040,
233041,
233114,
237547,
},
["Fel-loc Hunter"] = {
233039,
},
["Murgulis beschwören"] = {
233047,
233049,
},
["Brauereitürexplosion"] = {
233051,
},
["[DNT] Quest Fix for Broken Warlock Dest Artifacts"] = {
233056,
},
["Höllisches Brennen"] = {
233078,
},
["Fel-loc Hunter Flying"] = {
233063,
},
["Raue Rüstung"] = {
233071,
},
["Besudelter Kabeljau"] = {
233072,
},
["Tainted Cod Area Check"] = {
233073,
},
["Hide Ward A"] = {
233076,
},
["Ward Visual"] = {
233077,
},
["Almai anpingen"] = {
233079,
},
["Fackelt sie ab!"] = {
233080,
},
["Goroth Spawn Aura"] = {
233081,
},
["Eye of Aman'thul Ward Tracing"] = {
233087,
},
["Legion Explode Spawn"] = {
233089,
},
["Spawn Aura"] = {
233090,
308571,
},
["Schattenwort"] = {
233095,
},
["Ungetestetes Heilmittel"] = {
233099,
233100,
233105,
233106,
},
["Fisch entdeckt"] = {
233109,
},
["Murlocnahrung fallen lassen"] = {
233115,
233116,
},
["Unstete Mahnung"] = {
233117,
},
["Malfurion reitet auf Malorne"] = {
233118,
},
["Verbrennt besudelten Kabeljau"] = {
233120,
},
["Zemorath Appears"] = {
233125,
},
["Kampfhaustiertransformation"] = {
233130,
},
["Augen des Triumvirates"] = {
233136,
},
["Sturmgebraut"] = {
233137,
},
["Archäologische Quests"] = {
233138,
233149,
},
["Light Beams"] = {
233143,
},
["Geheimer Ausgangsteleporter"] = {
233151,
233152,
},
["Ping Naga Brute"] = {
233157,
},
["Spawn Timer"] = {
233166,
},
["Mage - Follower Visibility Aura"] = {
233169,
},
["Verstand brechen"] = {
233171,
233174,
233186,
233187,
233212,
},
["Brauerin Almai beschwören"] = {
233172,
},
["Brauerin Almai"] = {
233173,
},
["Ping Almai - Upstairs 1"] = {
233178,
},
["Borstig"] = {
233179,
},
["Ping Almai - Upstairs 2"] = {
233180,
},
["Ping Almai - Downstairs 1"] = {
233181,
},
["Ping Almai - Downstairs 2"] = {
233182,
},
["Ping Almai - Stage 3 Door"] = {
233183,
},
["Ping Almai - Stage 3 Ready to Exit"] = {
233184,
},
["Brut von Gzzaj"] = {
233185,
233197,
233198,
233199,
},
["Trinkt Sturmgebräu"] = {
233188,
},
["Ping Almai - Stage 3 Start"] = {
233189,
},
["Schattenverblassen"] = {
234705,
239454,
},
["Sigryn beschwören"] = {
233207,
233208,
240397,
240503,
},
["Ping Almai - Stage 4 Start"] = {
233215,
},
["Skovalds Erbe"] = {
233222,
},
["Gossip Option 1 Aura"] = {
233223,
},
["Horrorjagd"] = {
233224,
233225,
233227,
236110,
236111,
},
["Assassinennetz"] = {
233230,
},
["Balkonsprung"] = {
233233,
233238,
},
["Bewaffnet!"] = {
233239,
},
["Demon Spawn"] = {
233240,
},
["Sturmgebräu trinken"] = {
233241,
},
["Ein temporärer Waffenstillstand"] = {
233251,
236683,
},
["Summon Fire Elemental Add - Wave 05"] = {
233252,
},
["Fire Add - Wave 05 - Missile 01"] = {
233253,
},
["Fire Add - Wave 05 - Missile 02"] = {
233254,
},
["Fire Add - Wave 05 - Missile 03"] = {
233255,
},
["Fire Add - Wave 05 - Missile 04"] = {
233256,
},
["Fire Add - Wave 05 - Missile 05"] = {
233257,
},
["Fire Add - Wave 05 - Missile 06"] = {
233258,
},
["Fire Add - Wave 05 - Missile 07"] = {
233259,
},
["Fire Add - Wave 05 - Missile 08"] = {
233260,
},
["Bändigen"] = {
233261,
237131,
363307,
370656,
1259245,
},
["Credit - Talk to Priestess"] = {
233262,
},
["Avianas Anmut"] = {
233265,
},
["Schwefelregen"] = {
233266,
238587,
238659,
},
["Uninteractable Aura - Fire Boss"] = {
233267,
},
["Zerschmetternder Stern"] = {
233269,
233272,
233274,
233279,
233289,
233290,
235943,
},
["Screen Effect - Red"] = {
233271,
},
["Glyphe 'Zwielichtwachstum'"] = {
233275,
},
["Screen Effect - B&W"] = {
233276,
},
["Zerschmetternde Nova"] = {
304230,
},
["Gleiter"] = {
233286,
233287,
384739,
387566,
401643,
},
["Fire Disc - Dissolve In"] = {
233300,
},
["Rissöffnung"] = {
233303,
1264465,
1264496,
},
["Lahme Grooves"] = {
233307,
233309,
},
["Screen Effect Cover"] = {
233311,
},
["Bizarres Ungetüm"] = {
233313,
},
["Screen Effect - Pen & Ink"] = {
233320,
},
["Screen Effect - Nether"] = {
233321,
},
["Screen Effect - Death"] = {
233322,
},
["Screen Effect - Yellow"] = {
233323,
},
["Screen Effect - Purple"] = {
233326,
},
["Screen Effect - Icy"] = {
233327,
},
["Repetierablenkungsvorrichtung"] = {
233329,
},
["Conversation - Enter Vault"] = {
233336,
},
["Vis Controller"] = {
233338,
},
["Vis Controller Cancel"] = {
233339,
},
["Ist tatsächlich Druide"] = {
233340,
},
["Ping Almai - Stage 5 Trigger 1"] = {
233341,
},
["Despawn Clones"] = {
233347,
269293,
278263,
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
},
["Dispel Aura - Fire"] = {
233349,
},
["Quest Check"] = {
233350,
233352,
},
["Dispel Aura - Arcane"] = {
233351,
},
["Dispel Aura - Frost"] = {
233353,
},
["Conversation - Eyir RP"] = {
233354,
233846,
233847,
},
["Sigryn - Run and Kneel"] = {
233355,
},
["Sigryn - Clear RP"] = {
233356,
},
["Sigryn - Exit Vault"] = {
233357,
},
["Computer neu starten"] = {
233369,
},
["Löchriges Schießpulverfass"] = {
233370,
},
["Blick von Aman'thul"] = {
233373,
233375,
233377,
233378,
},
["Phase Prereq - Runeseer"] = {
233381,
},
["Bizarres Pferd"] = {
233392,
},
["Mythischer Schutz"] = {
233393,
},
["Übermächtige Runenwaffe"] = {
233394,
},
["Vogul'dans Wut"] = {
233398,
},
["Dämonischen Boden entfernen"] = {
233399,
239147,
},
["Teufelsschlaghagel"] = {
233407,
251322,
465607,
},
["Der letzte Tanz"] = {
233412,
},
["Gebräuexplosion"] = {
233415,
233416,
},
["Knochensense"] = {
233420,
233423,
},
["Überschüssige Arkanenergie"] = {
233424,
237271,
},
["Kill Phase - Runeseer"] = {
233427,
},
["Eisige Schläge"] = {
233429,
233548,
233553,
},
["Unerträgliche Qual"] = {
233430,
243324,
},
["Verknöcherte Stacheln"] = {
233431,
233432,
233435,
},
["Phase Prereq - Drekirjar"] = {
233437,
},
["[DNT] Feltotem Cosmetics"] = {
233439,
},
["Blitzeinschlagsrauch"] = {
233440,
233442,
},
["Kalec Talking Head - First Wave Complete"] = {
233445,
},
["Dunkle Reformation"] = {
233449,
},
["Minerva auslösen"] = {
233450,
237673,
},
["Fass Sturmgebräu beschwören"] = {
233452,
},
["Fass Sturmgebräu"] = {
233453,
235818,
237331,
},
["Kill Phase - Drekirjar"] = {
233454,
},
["Battle Pet Companion Resummon"] = {
233470,
233471,
},
["Zorn des Kruul"] = {
233472,
237381,
237382,
},
["Todesszenario"] = {
233480,
233501,
233793,
234400,
},
["Kill Credit: Talk to Maximillian"] = {
233491,
},
["Kill Credit: Kneel to Maximillian"] = {
233493,
},
["Mists Timewalking Marker"] = {
233840,
},
["Motorgeneratoren überladen"] = {
233505,
},
["Teleport - Xylem's Tower"] = {
233510,
},
["Conversation: Become Champion"] = {
233513,
},
["Teleport In Visual"] = {
233522,
},
["Durchtränkender Schlamm"] = {
233526,
},
["Jetzt wird's richtig schräg"] = {
233527,
233536,
},
["Conversation - Part II"] = {
233528,
},
["Macht zurückgegeben"] = {
233531,
233533,
233552,
},
["Cancel Aura Stack (Override Points)"] = {
233532,
},
["Sirenenruf"] = {
233535,
},
["Buch halten"] = {
233538,
338341,
},
["BÄÄÄMM"] = {
233546,
},
["Pylonen aktivieren"] = {
233555,
240614,
},
["Noromonde Appears"] = {
233557,
},
["Schlafenden Klon beschwören"] = {
233561,
},
["Spieler klonen"] = {
233562,
255571,
255572,
255573,
262594,
342876,
},
["Manawurzel auftragen"] = {
233571,
},
["Frost Wave 01 - Missile 07"] = {
233574,
},
["Frost Wave 01 - Missile 08"] = {
233575,
},
["Frost Wave 01 - Missile 09"] = {
233576,
},
["Fesselnde Flammen"] = {
233581,
},
["Neues Questziel"] = {
233587,
239329,
},
["Immunität gegen 'Panik hervorrufen'"] = {
233600,
},
["Item Visual - Katoom's Mask"] = {
233616,
},
["Souls For The Soulstone: Soulstone Ping"] = {
233619,
},
["Seelen für den Seelenstein: Seelengeschoss"] = {
233622,
},
["Tess ist in der Nähe"] = {
233627,
},
["Tess beschwören"] = {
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
["Lilian beschwören"] = {
233638,
273875,
},
["Lilian ist in der Nähe"] = {
233639,
},
["Sauberfegen"] = {
233640,
401071,
401072,
},
["Kommandant der Legionsrichter"] = {
233641,
},
["Broken Shore Assistance Proc"] = {
233642,
},
["Credit - Torvald Found"] = {
233646,
},
["Gestehen"] = {
234364,
},
["Cosmetic - Fel Ball Channeling"] = {
233661,
},
["Eisige Barriere"] = {
398187,
},
["Flug hinunter von der Rabenwehr"] = {
233668,
},
["Dinnerparty"] = {
233669,
233671,
233676,
},
["Verwundbar durch Feuer"] = {
233672,
},
["Wächter nach oben auf die Rampe"] = {
233678,
},
["Teleport auflösen"] = {
233684,
},
["Override Energy Bar Color"] = {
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
["Summon Small Frost Elemental - Wave 03"] = {
233686,
},
["Frost Wave 03 - Missile 01"] = {
233687,
},
["Summon Big Frost Elemental - Wave 03"] = {
233688,
},
["Frost Wave 03 - Missile 02"] = {
233689,
},
["Frost Wave 03 - Missile 03"] = {
233691,
},
["Frost Wave 03 - Missile 04"] = {
233692,
},
["Frost Wave 03 - Missile 05"] = {
233694,
},
["Frost Wave 03 - Missile 06"] = {
233695,
},
["Summon Big Frost Elemental - Wave 04"] = {
233711,
},
["Summon Small Frost Elemental - Wave 04"] = {
233712,
},
["Frost Wave 04 - Missile 01"] = {
233713,
},
["Frost Wave 04 - Missile 02"] = {
233714,
},
["Frost Wave 04 - Missile 03"] = {
233715,
},
["Frost Wave 04 - Missile 04"] = {
233716,
},
["Frost Wave 04 - Missile 05"] = {
233717,
},
["Frost Wave 04 - Missile 06"] = {
233718,
},
["Frost Wave 04 - Missile 07"] = {
233720,
},
["Frost Wave 04 - Missile 08"] = {
233721,
},
["Sprung zu den Hallen der Tapferkeit"] = {
233729,
233730,
},
["Eyirs Führung"] = {
233731,
233869,
},
["Transformation: Königin"] = {
233735,
233745,
},
["Selbstzerstörungscode A"] = {
233736,
},
["Selbstzerstörungscode B"] = {
233738,
},
["Auslöserfehlfunktion"] = {
233749,
},
["Eisenfederrüstung"] = {
233752,
},
["Himmlischer Wächter"] = {
233754,
234081,
},
["Greifhakenwerfer"] = {
233759,
},
["Summon Big Frost Elemental - Wave 05"] = {
233761,
},
["Frost Wave 05 - Large Missile"] = {
233762,
},
["Furor des Frosts beschwören"] = {
233763,
},
["Summon Small Frost Elemental - Wave 05"] = {
233764,
},
["Meister der Nebel"] = {
233765,
233766,
233954,
},
["Frost Wave 05 - Small Missile - North"] = {
233767,
},
["Frost Wave 05 - Small Missile - South"] = {
233768,
},
["Frost Wave 05 - Small Missile - East"] = {
233769,
},
["Frost Wave 05 - Small Missile - West"] = {
233770,
},
["Funken des Frosts beschwören"] = {
233771,
},
["Summon Final Boss - Wave 05"] = {
233772,
},
["Frost Wave 05 - Missile 01"] = {
233773,
},
["Entbändigen"] = {
233774,
},
["Löchriges Schießpulverfass entfernen"] = {
233775,
},
["Teufelsfeuerangriff"] = {
233778,
240517,
240819,
240823,
252502,
252503,
},
["Conversation - Bloodtotem Shout"] = {
233779,
},
["Champions: Summon Vehicle TEST"] = {
233781,
},
["Kill Credit -  Encountered Final Boss Outside [DNT]"] = {
233789,
},
["Lord Darius beschwören"] = {
233791,
},
["Kill Credit: Rally the Troops"] = {
233802,
234540,
234541,
},
["Fire Add - Wave 05 - Return Missile"] = {
233803,
},
["Teleport to Dual Boss Scenario [DNT]"] = {
233804,
},
["Fire Boss - Reform"] = {
233806,
},
["Angriffsbarriere"] = {
233807,
233809,
264330,
264331,
},
["Teleport to Dual Boss Scenario Free [DNT]"] = {
233808,
361510,
},
["Trashy Cosmetic"] = {
233813,
233815,
233819,
},
["Leylinie"] = {
233817,
1307428,
},
["_JKL - Transform suppression test"] = {
233818,
},
["Tomb Raid Music Controller"] = {
233824,
},
["Wurzelsuche"] = {
233827,
233828,
},
["Manawurzel"] = {
233829,
},
["Brennendes Nest"] = {
233833,
},
["Maximillian von Nordhain"] = {
233834,
233972,
234868,
234870,
234871,
234872,
},
["General Trigger 99 to Navarroggs"] = {
233836,
},
["[DNT]Teleport: To Navarrogg"] = {
233837,
},
["Leylinienfraktur"] = {
233841,
},
["Müll"] = {
233842,
1253980,
},
["Klone in die Höhle"] = {
233843,
},
["Transform - Sigryn Normal"] = {
233848,
},
["Etrigg"] = {
233853,
234904,
234905,
234906,
234908,
},
["Lord Darius Crowley"] = {
233854,
},
["Säuberungsprotokoll"] = {
234755,
241008,
316972,
},
["Etrigg gerettet"] = {
233857,
},
["Falkosauriernestexplosion"] = {
233858,
},
["Tarnung aufdecken"] = {
233859,
},
["Credit - Sigryn"] = {
233860,
},
["Zimtpfötchenhut"] = {
233861,
},
["Verstärkter Drachenodem"] = {
233871,
233880,
},
["Entsenden"] = {
233864,
},
["Sprung zur Kammer von Eyir"] = {
233866,
233867,
},
["[DNT] Kill Credit - Dual Boss Scenario Complete"] = {
233870,
},
["Conversation - End RP"] = {
233876,
},
["Bindender Strahl"] = {
233878,
},
["[DNT]Teleport: Out of Dual Boss Scenario"] = {
233879,
},
["Hinweis: Feuerscheibe"] = {
233884,
},
["Priest Mount Scenario"] = {
233888,
},
["Kvaldir beschwören"] = {
233891,
240175,
},
["Berserker der Kvaldir"] = {
233892,
},
["Lord Darius gerettet"] = {
233896,
},
["Geschützter Boden"] = {
233897,
},
["Squish Roach Aura"] = {
233898,
},
["Kakerlake zerstampfen"] = {
233899,
},
["Modriger Balg von Nythendra"] = {
233902,
},
["Kalec Talking Head - Second Fire Wave Complete"] = {
233904,
},
["Kalec Talking Head - Fourth Fire Wave Complete"] = {
233905,
},
["Kalec Talking Head - Second Frost Wave Complete"] = {
233906,
},
["Kalec Talking Head - Fourth Frost Wave Complete"] = {
233907,
},
["Kalec Talking Head - Second Arcane Wave Complete"] = {
233908,
},
["Kalec Talking Head - Fourth Arcane Wave Complete"] = {
233909,
},
["Summon Arcane Elemental - Wave 01"] = {
233910,
},
["Arcane Wave 01 - Missile 01"] = {
233911,
},
["Arcane Wave 01"] = {
233912,
},
["Arcane Wave 02"] = {
233913,
},
["Arcane Wave 03"] = {
233914,
},
["Arcane Wave 04"] = {
233915,
},
["Arcane Wave 05"] = {
233916,
},
["Arcane Wave 01 - Missile 02"] = {
233918,
},
["Arcane Wave 01 - Missile 03"] = {
233919,
},
["Arcane Wave 01 - Missile 04"] = {
233920,
},
["Arcane Wave 01 - Missile 05"] = {
233921,
},
["Arcane Wave 01 - Missile 06"] = {
233922,
},
["Summon Arcane Elemental - Wave 02"] = {
233927,
},
["Arcane Wave 02 - Missile 01"] = {
233928,
},
["Summon Arcane Elemental - Wave 03 - Small"] = {
233929,
},
["Summon Arcane Elemental - Wave 03 - Big"] = {
233930,
},
["Arcane Wave 03 - Missile 01"] = {
233931,
},
["Arcane Wave 03 - Missile 02"] = {
233932,
},
["Arcane Wave 03 - Missile 03"] = {
233933,
},
["Arcane Wave 03 - Missile 04"] = {
233934,
},
["Arcane Wave 03 - Missile 05"] = {
233935,
},
["Summon Arcane Elemental - Wave 04"] = {
233936,
},
["Arcane Wave 04 - Missile 01"] = {
233937,
},
["Arcane Wave 04 - Missile 02"] = {
233938,
},
["Summon Arcane Elemental - Wave 05"] = {
233939,
},
["Arcane Wave 05 - Missile 01"] = {
233940,
},
["Beherrschung des Arkanen"] = {
233941,
},
["Beherrschung des Feuers"] = {
233942,
},
["Beherrschung des Frosts"] = {
233943,
},
["Teleport: Tausend Nadeln"] = {
233947,
},
["Auflösung des Lichtgefängnisses"] = {
233948,
},
["Kvaldir rufen"] = {
233949,
233967,
233969,
234652,
240177,
},
["Lektion erteilen"] = {
233951,
},
["Feueraura"] = {
233958,
298616,
},
["Ermächtigt"] = {
233960,
237937,
239398,
239399,
244945,
245237,
249095,
250049,
263591,
263720,
272617,
276968,
306287,
314165,
316882,
319809,
322337,
325091,
339345,
346709,
354757,
404530,
407429,
407543,
463210,
1228303,
1242177,
1247181,
},
["Ermächtigung der Matrix"] = {
233961,
},
["Ehrenwache beschwören"] = {
233968,
},
["Zur Marsch teleportieren"] = {
233982,
233985,
233988,
238581,
},
["Scene: Mephistroth Arrives"] = {
233986,
},
["Ping Kvaldir"] = {
233987,
233990,
233991,
},
["Schlüssel beschwören"] = {
233989,
440808,
440811,
},
["Portale destabilisieren"] = {
233993,
},
["Kalec Talking Head - First Disc Complete"] = {
233998,
},
["Kalec Talking Head - Two Discs Complete"] = {
233999,
},
["Kalec Talking Head - All Discs Complete"] = {
234000,
},
["Verbleibende Konzentration"] = {
234002,
},
["Resonating Energy - Cosmetic Aura 01"] = {
234004,
},
["Berührung von Sargeras"] = {
240834,
240840,
},
["Resonating Energy - Cosmetic Aura 02"] = {
234010,
},
["Entschlossener Angriff"] = {
234016,
234039,
234128,
240789,
},
["Resonating Energy - Cosmetic - Send Event"] = {
234017,
},
["Nether Beam"] = {
234019,
234323,
},
["Arkanen Transportdiskus erschaffen"] = {
234020,
},
["Anketten"] = {
234022,
234023,
317081,
317094,
},
["Player Force Cast - Summon Mount"] = {
234027,
},
["Gunst Odyns"] = {
234030,
},
["Arena Low Health Cooldown Aura"] = {
234031,
},
["Blade's Edge Arena Reaction Trigger"] = {
234032,
},
["Blade's Edge Arena Game Event"] = {
234033,
},
["Feurigen Transportdiskus erschaffen"] = {
234035,
},
["Frostigen Transportdiskus erschaffen"] = {
234036,
},
["Zur Ordenshalle der Magier reisen"] = {
234037,
},
["Das Auge von Odyn ist auf Euch"] = {
234040,
},
["Avatar Odyns"] = {
234043,
234044,
},
["Kill Credit -  Found Marshlands [DNT]"] = {
234056,
},
["Entfesseltes Chaos"] = {
234057,
239482,
275147,
347461,
347462,
},
["Verbündeter Odyns"] = {
234070,
},
["Realitätsfraktur"] = {
234085,
234090,
235413,
235471,
},
["Sturmgeschmiedeter Sprung"] = {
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
["Konfrontiert"] = {
234095,
},
["Cancel Ride Vehicle"] = {
234101,
},
["Vom Reittier stoßen"] = {
234105,
},
["Gestachelte Zurechtweisung"] = {
234108,
},
["Schande"] = {
282115,
},
["Bürde der Macht"] = {
234119,
234121,
234327,
451035,
451049,
},
["Teleport zur Verheerten Küste"] = {
234123,
},
["Nach Stratholme reisen"] = {
234130,
},
["Nach Hause laufen"] = {
234132,
},
["Teufelsbetäubung"] = {
234136,
},
["AI Cast AoE"] = {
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
413834,
413896,
413900,
428461,
428785,
428793,
430475,
445785,
1233799,
1233818,
1233820,
1233878,
1253645,
1258596,
1258854,
1258863,
1266559,
1266988,
1286838,
1308373,
1308374,
1308397,
1321603,
1326068,
},
["Schlachtzug: Gul'dan-Outro"] = {
234147,
},
["Kann nicht interagieren"] = {
234151,
},
["Pop Slime Aura"] = {
234156,
},
["Shwayder Test"] = {
234159,
234164,
},
["Normale Phase"] = {
234160,
},
["Set Target to Normal Phase"] = {
234166,
},
["Schwarzsegelschiff beschwören"] = {
234173,
234174,
234201,
},
["Teleport vom Schwarzsegelschiff"] = {
234176,
},
["Azsuna 01 - Update"] = {
234183,
},
["Sammelruf der Valarjar"] = {
234187,
},
["Aus dem Wasser"] = {
234190,
},
["Verschonung"] = {
355459,
},
["7.2 Broken Shore - Hub - Mage - Flavor - Hammer NPC (JAK)"] = {
234197,
},
["Hippogryph reiten"] = {
234200,
234209,
332635,
},
["_JKL - Test Visual Placer"] = {
234202,
},
["7.2 Class Hall - Maximillian of Northshire - Acquisition - Kickoff Mail"] = {
234211,
234212,
},
["Dummy String ID"] = {
234223,
},
["Energie überladen"] = {
234224,
239157,
},
["Knappe, Peonklasse"] = {
234227,
},
["Kill Credit: Squires Training Progress - 5"] = {
234228,
},
["Ping Beholder"] = {
234232,
},
["Katzgar"] = {
234234,
},
["Felforge Laborer Pick"] = {
234238,
},
["Zuckerrausch"] = {
234243,
306449,
306795,
306797,
},
["Brann Response"] = {
234255,
},
["Überladener Verdammnisstein"] = {
234258,
234260,
},
["Anhänger: Maximillian von Nordhain"] = {
234259,
},
["Plattform verlassen"] = {
234261,
234262,
},
["Geschmolzene Rüstung"] = {
242217,
},
["Anhänger: Almai"] = {
234265,
},
["Zyklonsturm"] = {
234266,
234272,
},
["Reist auf dem Drachen zur Verheerten Küste"] = {
234273,
},
["Summon Tak-Tak's Kite (TO Broken Shore)"] = {
234274,
},
["Berufungszustand"] = {
234276,
},
["Holy Ground Effect"] = {
234277,
234279,
},
["Dunkle Vision"] = {
234288,
},
["Seelenmesser"] = {
338088,
},
["Ping Warlock"] = {
234296,
},
["Faust der Gerechtigkeit"] = {
234299,
},
["Conversation: Revealed"] = {
234304,
},
["Grizzlysprung"] = {
234305,
234361,
234365,
234371,
},
["Dunkle Besessenheit"] = {
234312,
333360,
},
["Klau-strophobie"] = {
234313,
},
["Summon Guardian - Vindicator Dran'aan"] = {
234321,
},
["Verteidiger Dran'aan"] = {
234322,
},
["Szenario abgeschlossen"] = {
263948,
263949,
263950,
342657,
1286378,
},
["Fel Centrum Cosmetic"] = {
234331,
},
["Summon Guardian - Fiona Stormwell"] = {
234333,
},
["Summon Guardian - Vindicator Edhri"] = {
234334,
},
["Summon Guardian - Kralgon Lightbeard"] = {
234335,
},
["Summon Guardian - Phillip Stormwell"] = {
234336,
},
["Summon Guardian - Thelsia Oakthorn"] = {
234337,
},
["Summon Guardian - Rasean Lightfall"] = {
234338,
},
["Summon Guardian - Alawa Wisebrace"] = {
234339,
},
["Summon Guardian - Guldek Stoneshield"] = {
234340,
},
["Summon Guardian - Nalenn Heartreaver"] = {
234341,
},
["Summon Guardian - Melhen Lightfury"] = {
234342,
},
["Summon Guardian - Tayen Steelhide"] = {
234343,
},
["Alawa Weisenstark"] = {
234344,
},
["Fiona Sturmquell"] = {
234345,
},
["VPP Phasing"] = {
234347,
},
["Teufelseruption - Geschoss"] = {
234348,
234381,
},
["Guldek Steinschild"] = {
234349,
},
["Kralgon Lichtbart"] = {
234350,
},
["Lava Periodic Dummy"] = {
234351,
},
["Melhen Lichtzorn"] = {
234352,
},
["Nalenn Herzhäscher"] = {
234353,
},
["Phillip Sturmquell"] = {
234354,
},
["Rasean Lichtsturz"] = {
234355,
},
["Tayen Stahlpelz"] = {
234356,
},
["Thelsia Eichdorn"] = {
234357,
},
["Verteidigerin Edhri"] = {
234358,
},
["Illidans Blick"] = {
234359,
234393,
},
["Teufelseruption - Einschlagszone"] = {
234366,
234367,
234368,
},
["Fiona Sturmquell freigeben"] = {
234372,
},
["Kralgon Lichtbart freigeben"] = {
234373,
},
["Phillip Sturmquell freigeben"] = {
234374,
},
["Thelsia Eichdorn freigeben"] = {
234375,
},
["Verteidiger Dran'aan freigeben"] = {
234376,
},
["Verteidigerin Edhri freigeben"] = {
234377,
},
["Gefräßige Fixierung"] = {
234378,
234379,
},
["Fel Periodic Trigger"] = {
234380,
234383,
234386,
},
["Lava Periodic Missile"] = {
234384,
234387,
},
["Erholen"] = {
378146,
413961,
},
["Cosmetic - Earth Beam"] = {
234403,
},
["Cosmetic - Earth Elemental Channel"] = {
234412,
377808,
},
["Cosmetic - Water Elemental Channel"] = {
234414,
},
["Talentwechsel ermöglichen"] = {
234415,
},
["Regen des Zerstörers"] = {
236674,
241036,
241039,
241040,
},
["Zum Knappen ernannt"] = {
234419,
},
["Bürger von Suramar befreien"] = {
234420,
},
["Fragendes Starren"] = {
234425,
234426,
234427,
},
["Cosmetic - Healing"] = {
234429,
437712,
},
["Cosmetic - Water Beam Channel"] = {
234431,
},
["Cosmetic - Earth Beam Channel"] = {
234433,
},
["[DNT] Kill Credit - Fel Worm Egg"] = {
234435,
},
["Cosmetic - Fire Beam Channel"] = {
234436,
240108,
},
["Kill Credit: Squires Training Progress - 10"] = {
234438,
},
["Kill Credit: Squires Training Progress - 20"] = {
234439,
},
["Kill Credit: Squires Training - Level Up To Apprentice"] = {
234442,
},
["Kill Credit: Squires Training - Level Up To Journeyman"] = {
234443,
},
["Kill Credit: Squires Training - Level Up To First"] = {
234444,
},
["Bootfahren"] = {
1261791,
1261792,
},
["Knappe, Lehrlingsklasse"] = {
234455,
},
["Knappe, Gesellenklasse"] = {
234456,
},
["Knappenausbildung"] = {
234457,
},
["Bootstag"] = {
234458,
},
["Boating Visual"] = {
234460,
},
["Velen Visual"] = {
234462,
},
["Bebender Stoß"] = {
234472,
234473,
},
["Infernal Spike Protection Aura"] = {
234475,
},
["Alawa Weisenstark freigeben"] = {
234477,
},
["Guldek Steinschild freigeben"] = {
234478,
},
["Melhen Lichtzorn freigeben"] = {
234479,
},
["Nalenn Herzhäscher freigeben"] = {
234480,
},
["Rasean Lichtsturz freigeben"] = {
234481,
},
["Tayen Stahlpelz freigeben"] = {
234482,
},
["Schrotflintengebrüll"] = {
234489,
234492,
},
["Dämonisches Verhör"] = {
234498,
},
["Launch Val'sharah DS Scenario"] = {
234499,
},
["Fel Spawn"] = {
234516,
},
["Teufelsfledermaus beschwören (zum Grabmal des Sargeras)"] = {
234519,
},
["Knappe, Oberklasse"] = {
234522,
},
["Keep Ups Credit"] = {
234524,
},
["NSC-Teufelsfledermaus beschwören (zum Grabmal des Sargeras)"] = {
234525,
},
["In der Luft halten"] = {
234526,
},
["Activate Spawngroup"] = {
234530,
},
["Truppen sammeln"] = {
234538,
241055,
241056,
},
["Wahl: Schurke"] = {
234551,
},
["Wahl: Magier"] = {
234553,
},
["Cancel: Summon Felbat (To Tomb of Sargeras)"] = {
234554,
},
["Wahl: Krieger"] = {
234557,
},
["Wahl: Priester"] = {
234558,
},
["Inselheiltrank"] = {
234564,
},
["Moon Area Trigger"] = {
234565,
},
["Flugscheibe der Rakeeshi"] = {
234567,
234569,
234745,
},
["Cosmetic - Path of Cenarius"] = {
234568,
421896,
},
["Wahl: Paladin"] = {
234570,
},
["Cosmetic Arcane Channel"] = {
234572,
},
["Cosmetic Portal Look"] = {
234574,
},
["Unbeleyvable Cleanup"] = {
234575,
},
["Wahl: Schamane"] = {
234576,
},
["Cosmetic Arcane Wall Visual"] = {
234577,
303979,
},
["Wahl: Dämonenjäger"] = {
234578,
},
["Rune Visual (Rux)"] = {
234579,
},
["Permanent Feign Death (Desaturate, Fel Dissolve)"] = {
234586,
},
["Moon Area Trigger Waning"] = {
234587,
},
["Geduldiger Scharfschütze"] = {
234588,
234610,
},
["Rune Visual (Zrul)"] = {
234589,
},
["Rune Visual (Talar)"] = {
234591,
},
["Transport"] = {
234592,
245787,
268991,
269037,
269046,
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
388628,
392568,
},
["Rune Visual (Dregla)"] = {
234594,
},
["Wahl: Druide"] = {
234596,
},
["Abklingzeit alle"] = {
234597,
},
["Gravierter Glücksbringer"] = {
234598,
},
["Wahl: Jäger"] = {
234599,
},
["Wahl: Mönch"] = {
234600,
},
["Strickleiter hochklettern"] = {
234602,
},
["Wahl: Hexenmeister"] = {
234603,
},
["Wahl: Todesritter"] = {
234604,
},
["7.1 Tavern District Peaceful Phase"] = {
234608,
},
["7.1 Tavern District Attack Phase"] = {
234609,
},
["Felreaver Test Phase"] = {
234612,
},
["Rune Visual (Taam)"] = {
234613,
},
["Rune Visual (Cyiq)"] = {
234615,
},
["Latch Fel Reaver"] = {
234616,
234624,
234625,
234627,
234640,
},
["Rune Visual (Xiur)"] = {
234617,
},
["Rune Visual (Igannok)"] = {
234618,
},
["Teufelsenergieentladung"] = {
234628,
234629,
234630,
234635,
234655,
},
["Zeit zum Spielen!"] = {
234638,
},
["Welpen freilassen"] = {
387051,
},
["Adopted Puppies Despawn"] = {
234641,
},
["Azeritgewinn"] = {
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
["In der Nähe eines Boots"] = {
234645,
},
["Knochenstachelfalle"] = {
234646,
},
["Mogukryptateleport"] = {
234649,
250613,
},
["Quest beginnen"] = {
234651,
270517,
336364,
345901,
},
["Play Scene - Val'sharah Legion Ship"] = {
234656,
243430,
243545,
},
["Moon Area Trigger Darkside"] = {
234657,
},
["Aura: Guardian Removal"] = {
234658,
236227,
},
["Moon Area Trigger Darkside Waning"] = {
234659,
},
["Die helle Seite des Mondes"] = {
234664,
},
["Artefaktbonus freischalten"] = {
234667,
234681,
},
["Die Gabe erhalten"] = {
234670,
234679,
},
["Door Effect - Cosmetic"] = {
234671,
},
["Netherstampfen"] = {
234672,
234673,
},
["Cancel/Complete Scene - Artifact Trait Unlock"] = {
234684,
},
["Anhänger: Etrigg/Darius"] = {
234688,
},
["Schattenbruch"] = {
322566,
322571,
},
["Val'sharah Assault - Conversation"] = {
234697,
},
["Play Scene - Maximillian Artifact Unlock"] = {
234706,
},
["Teufelsfall"] = {
234718,
},
["Vorhutslager"] = {
234719,
234727,
235088,
},
["Regatta"] = {
234720,
234721,
},
["Bootsparty!"] = {
234722,
},
["Cooler Bootstrick"] = {
234726,
},
["Bemerkbar machen"] = {
234730,
},
["Wasserbombe für festliche Anlässe"] = {
234731,
},
["Ausgeliehenes Rauchpulver"] = {
234734,
234778,
234779,
},
["Relativ verstohlen"] = {
234736,
},
["Ritual Effects Aura"] = {
234737,
},
["Flugscheibe"] = {
234740,
238602,
},
["Explosiver Selbstmord"] = {
234741,
243257,
258148,
1217195,
},
["Portal Effect: Crimson Thicket"] = {
234743,
},
["Massiv"] = {
234758,
456648,
459050,
459054,
459059,
472185,
1232624,
},
["Scharfe Krallen"] = {
234761,
},
["Knochiger Panzer"] = {
234763,
},
["Holy Ritual - Cosmetic"] = {
234772,
},
["Credit - Wand Shop"] = {
234773,
},
["Holy Ritual - Cosmetic (Short Cast)"] = {
234782,
},
["Anhängerverwaltung"] = {
234787,
},
["Feger beschwören"] = {
234788,
234789,
259901,
},
["Zu mir!"] = {
234795,
234796,
},
["Bifrost Visual"] = {
234799,
},
["Skyjump Cosmetic"] = {
234800,
},
["Portal Spawn"] = {
234803,
},
["Teufelsenergieentzug"] = {
234806,
},
["Quälende Augen"] = {
234810,
234811,
},
["Düstere Einsamkeit"] = {
234819,
},
["Wave Event Tracker"] = {
234828,
},
["Wave Event Start"] = {
234829,
},
["Teleport: Ballon"] = {
234831,
},
["Wave Event Complete"] = {
234840,
},
["Skelette erheben sich"] = {
234860,
},
["Jarod Climb Tower Conversation"] = {
234861,
},
["Jarod Eliminate Lieutenant Conversation"] = {
234863,
},
["Cenarius Ship Transport Conversation"] = {
234865,
},
["Cosmetic - Lightning Paw"] = {
234866,
},
["Funke des Dunklen Titanen"] = {
234873,
239309,
242883,
},
["Nekrotischer Entzug"] = {
234874,
324797,
1288013,
},
["Inquisitor beschwören"] = {
234888,
},
["Zorn der Schöpfer"] = {
235014,
237339,
},
["Aktivieren: Zrul"] = {
234900,
},
["Deaktivieren: Zrul"] = {
234902,
},
["Cosmetic Fel Centrum Channel"] = {
234903,
},
["Darius Crowley"] = {
234913,
234914,
234915,
234916,
},
["Ballon rufen: Uldum"] = {
234937,
},
["Kranich anlocken"] = {
234938,
},
["Cosmetic Fiery Brand"] = {
234939,
},
["Wartet auf einen Ballon"] = {
234941,
},
["Balloon: Find Players"] = {
234944,
},
["Ballon besteigen"] = {
234947,
},
["Auflauern"] = {
234955,
260046,
265941,
1235091,
},
["Schattenhafte Gestalt beschwören"] = {
234957,
},
["Turmschild für Szenario"] = {
234958,
},
["Rüpelhaftes Verhalten"] = {
234965,
},
["Zauberstab der Bannung"] = {
243043,
},
["Aktivieren: Talar"] = {
234967,
},
["Deaktivieren: Talar"] = {
234968,
},
["Aktivieren: Rux"] = {
234969,
},
["Deaktivieren: Rux"] = {
234970,
},
["Aktivieren: Dregla"] = {
234971,
},
["Deaktivieren: Dregla"] = {
234972,
},
["Aktivieren: Taam"] = {
234973,
},
["Deaktivieren: Taam"] = {
234974,
},
["Aktivieren: Cyiq"] = {
234975,
},
["Deaktivieren: Cyiq"] = {
234976,
},
["Aktivieren: Xiur"] = {
234977,
},
["Deaktivieren: Xiur"] = {
234978,
},
["Aktivieren: Igannok"] = {
234979,
},
["Deaktivieren: Igannok"] = {
234980,
},
["Leave Scenario - Exit Portal"] = {
234986,
},
["Ballon rufen: Suramar"] = {
234993,
},
["Intro zur Verheerten Küste starten"] = {
234997,
243588,
},
["Eiserner Schutz"] = {
235006,
},
["Verstärkter Dämonensklave"] = {
235004,
},
["Skelettboss beschwören"] = {
235005,
},
["Preis des Fortschritts"] = {
235012,
},
["Skeleton Boss Summon - 02"] = {
235013,
},
["Birne benutzen"] = {
235016,
},
["Initiative des Meisterassassinen"] = {
235027,
},
["Titanisches Bollwerk"] = {
236069,
413024,
413026,
413027,
},
["Syaith beschwören"] = {
235030,
},
["Leihdämonin"] = {
235031,
},
["Controller anpingen"] = {
235034,
},
["Ritual fehlgeschlagen"] = {
235036,
311898,
},
["Klappriger Wächter"] = {
235037,
254702,
},
["Kiste schieben"] = {
235038,
},
["Rudeltaktiken"] = {
235043,
260224,
367510,
367511,
469766,
469771,
},
["AI Cast - Placing"] = {
235044,
},
["Ritualrücksetzung"] = {
235045,
},
["Der kaiserliche Kondensator"] = {
235054,
337291,
393039,
},
["Heilige Kanalisierung"] = {
235056,
428789,
1227023,
1270886,
},
["Zerreißende Singularität"] = {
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
["Fressender Teufelshund"] = {
235068,
235069,
},
["SCHIFFSLASER"] = {
235073,
235075,
},
["Schiffsbombardement"] = {
235076,
},
["Warn Players of Fel Bombardment"] = {
235086,
},
["Fel Bomber Cosmetic Visual"] = {
235087,
},
["Mortal Strike"] = {
235090,
},
["Schattenhafte Energien"] = {
235091,
},
["Play Scene - Stormheim Legion Ship"] = {
235096,
},
["Ballon rufen: Sturmheim"] = {
235098,
},
["Cosmetic Spawn - Shadow Portal In"] = {
235104,
281474,
},
["Spirituelle Barriere"] = {
235113,
235620,
235732,
235734,
},
["Portal Effect: The Dalaran Spire"] = {
235118,
},
["Angriff der Legion"] = {
235122,
},
["Spawn Fhambar"] = {
235126,
},
["Ballon rufen: Hochberg"] = {
235127,
},
["Vehicle Talk 1"] = {
235128,
},
["Ballon rufen: Azsuna"] = {
235131,
},
["Teleport: Faronaar"] = {
235132,
},
["Ballon rufen: Kristallsangwald"] = {
235136,
},
["Geist - Hang on Wall"] = {
235143,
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
["Ship to Tower Escape"] = {
235154,
},
["Mächtiger Aderlass"] = {
235157,
},
["Ballon rufen: Nagrand"] = {
235158,
},
["Teufelskristallfragment"] = {
235168,
},
["Eskorte tief fortsetzen"] = {
235172,
},
["1st Stop Trigger"] = {
235177,
},
["2nd Stop Trigger"] = {
235178,
},
["3rd Stop Trigger"] = {
235179,
},
["Fhambar beschwören"] = {
235180,
235181,
},
["Fhambar freigeben"] = {
235182,
},
["Manasäbler beschwören"] = {
235183,
},
["Teufelsermächtigt"] = {
235186,
239495,
},
["Ausgelaugte Teufelskristalle"] = {
235187,
},
["Untersuchung der Verheerten Küste: Abbrechen"] = {
235190,
},
["Knirsch knirsch knirsch"] = {
235192,
235193,
},
["Teleport to Healer Scenario Free [DNT]"] = {
235194,
361508,
},
["Nightborne Soulstone Fel - Shielded - Large"] = {
235195,
},
["Sarah Test Beam"] = {
235196,
},
["Spuk beschwören"] = {
235197,
},
["Aura Test"] = {
284904,
346687,
370268,
},
["Fshoo wächst"] = {
235202,
},
["Levia in Ketten gelegt"] = {
235211,
},
["Spukbeschwörungsgeschoss"] = {
235217,
},
["Blutsog"] = {
287594,
287661,
429613,
},
["Event - Spawn Imp Mother"] = {
235225,
},
["Arming Dalaran Trigger"] = {
235226,
},
["Illusion zerbrochen"] = {
235229,
},
["Teufelsböe"] = {
235237,
},
["Direkter Schaden"] = {
235231,
},
["Raemien verschwindet"] = {
235234,
},
["Schattenstich"] = {
455937,
},
["Anhänger: Aelthalyste"] = {
235243,
},
["Streng riechender Trüffel"] = {
235264,
},
["Lunargeist"] = {
235268,
},
["Lunargeist (Katze)"] = {
235270,
},
["Überrest der Hoffnung"] = {
235272,
235301,
248739,
332401,
},
["Anhänger: Aethas Sonnenhäscher"] = {
235274,
},
["Dreifach verstärkt"] = {
235275,
},
["Dunkler Zustand"] = {
235277,
},
["Schattenzonenzustand"] = {
235278,
},
["Anhänger: Thisalee"] = {
235279,
},
["Spukboss beschwören"] = {
235280,
},
["Geist Boss Summon - 02"] = {
235281,
},
["Anhänger: Nerus Mondfang"] = {
235283,
},
["Shadowfiend Spawn"] = {
235284,
},
["Zombie Boss Summon - 02"] = {
235287,
},
["Zombieboss beschwören"] = {
235288,
},
["Im Schattenreich"] = {
235289,
},
["Amboss & Daube"] = {
235299,
236605,
386937,
},
["Anhänger: Kanrethad Schwarzhaupt"] = {
235302,
},
["Knochensammlung"] = {
235303,
},
["Anhänger: Nachtjägerin Syrenne"] = {
235304,
},
["Gezackte Knochenflügel"] = {
235306,
235307,
},
["Shadowspawn Spawn Aura"] = {
235312,
},
["Murgli beschwören"] = {
235315,
},
["Anhänger: Minerva"] = {
235318,
},
["Heilige Kuppel"] = {
235319,
},
["Summon Guardian - Grayson Shadowbreaker"] = {
235320,
},
["Lord Grayson Schattenbruch"] = {
235321,
},
["Birbit beschwören"] = {
235322,
},
["Schopper beschwören"] = {
235323,
},
["Gribbl beschwören"] = {
235324,
},
["Blubbel beschwören"] = {
235325,
},
["Bluup beschwören"] = {
235326,
},
["Flatsch beschwören"] = {
235327,
},
["Salzi beschwören"] = {
235328,
},
["Lrmrgrmr beschwören"] = {
235329,
},
["Schnischnaschuppi beschwören"] = {
235330,
},
["Schäumchen beschwören"] = {
235331,
},
["Schmurky beschwören"] = {
235332,
},
["Zupfer beschwören"] = {
235333,
},
["Platsch beschwören"] = {
235334,
},
["Sputz beschwören"] = {
235335,
},
["Kiemchen beschwören"] = {
235336,
},
["Loco beschwören"] = {
235337,
},
["Glr-Glr beschwören"] = {
235338,
},
["Plitschi beschwören"] = {
235339,
},
["Tim beschwören"] = {
235340,
},
["Steve beschwören"] = {
235341,
},
["Piks beschwören"] = {
235342,
},
["Murky Jr. beschwören"] = {
235343,
},
["Berbert beschwören"] = {
235344,
},
["Bjorrgl beschwören"] = {
235345,
},
["Ariel beschwören"] = {
235346,
},
["Lalla beschwören"] = {
235347,
},
["Korall beschwören"] = {
235348,
},
["Glrglia beschwören"] = {
235349,
},
["Muschel beschwören"] = {
235350,
},
["Patschi beschwören"] = {
235351,
},
["Grrlgmr beschwören"] = {
235352,
},
["Schenkenportal"] = {
235372,
},
["Kanrethad Schwarzhaupt"] = {
235386,
235387,
235388,
235389,
},
["Magatha Grimmtotem"] = {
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
["PreCombat Moon Trigger"] = {
235401,
},
["Tess Graumähne"] = {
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
["Teleport to Being Strangled [DNT]"] = {
235412,
},
["Anhänger: Magatha"] = {
235414,
},
["Grayson Schattenbruch freigeben"] = {
235415,
},
["Dismiss Summon Grayson - Spawn Grayson 02"] = {
235416,
},
["Kuratorseelenfragment"] = {
235417,
},
["Seelenfragment aus den Gästezimmern"] = {
235418,
},
["Seelenfragment aus dem Bankettsaal"] = {
235419,
},
["Teufelsmunition"] = {
235420,
},
["Seelenfragment aus den Bedienstetenunterkünften"] = {
235421,
},
["Seelenfragment aus dem Opernsaal"] = {
235422,
},
["Teufelswutstrahl"] = {
235561,
235566,
},
["Anim Replacement - Idle -> Stun"] = {
235427,
},
["Wikingerhut"] = {
235430,
},
["Borstennackeneber"] = {
235431,
},
["Titenfischhut"] = {
235432,
},
["Shadow Effect - Skeleton Pile - Cosmetic"] = {
235433,
},
["Schnurrbart"] = {
235434,
},
["Manawurzelsalbe"] = {
235436,
},
["Dämonisch infiziert"] = {
235438,
235504,
235517,
},
["Riss öffnen"] = {
235456,
235457,
240906,
329461,
329462,
329463,
329464,
337001,
337008,
337010,
337012,
345031,
348402,
352472,
352493,
367528,
416882,
},
["Nerus Mondfang"] = {
235451,
235452,
235454,
235455,
},
["Arkane Kanalisierung 2"] = {
235453,
},
["Legionfall Mender Spawn"] = {
235459,
},
["Almai"] = {
235464,
235465,
235466,
235467,
},
["Anhänger: Lilian oder Tess"] = {
235468,
},
["Steal Aegis RP Finale"] = {
241384,
},
["Fragment of Creation Cosmetic"] = {
235477,
},
["Earth Dust Cloud, Small"] = {
235478,
},
["Fragment of Obliteration Cosmetic"] = {
235479,
},
["PH - Soul Fragments Reduce Cooldown of Empower Wards"] = {
235480,
},
["Felszahnheuler"] = {
235483,
},
["Verbessertes Zwischen die Augen"] = {
235484,
},
["Der Große Akazamzarak"] = {
235488,
235489,
235490,
235491,
},
["Aethas Sonnenhäscher"] = {
235492,
235493,
235494,
235495,
236219,
},
["Nachtjägerin Syrenne"] = {
235496,
235497,
235498,
235499,
},
["Blutschnabelfalke"] = {
235505,
},
["Minerva Rabenkummer"] = {
235513,
235514,
235515,
235516,
},
["Fragment Pop Cover"] = {
235521,
},
["Shaman in the Hub"] = {
235522,
},
["[DNT] Kill Credit - Healer Scenario Complete"] = {
235526,
},
["Teleport - Imp Mother's Den"] = {
235527,
237660,
},
["Titanische Ermächtigung"] = {
315793,
316451,
372719,
384999,
},
["Mächtiger Funke"] = {
297831,
297832,
297851,
301947,
301949,
},
["Druid in the Hub"] = {
235530,
},
["Dämonenversklavter Streuner"] = {
235531,
},
["Dämonenversklavter Eber"] = {
235532,
},
["Hunter in the Hub"] = {
235535,
},
["Rogue in the Hub"] = {
235537,
},
["Kraft des Dämons"] = {
1250230,
},
["Fliegende Flucht"] = {
235541,
},
["Undead Respawn Cosmetic"] = {
235544,
},
["Fragment of Creation Explosion (Cosmetic)"] = {
235554,
},
["Fragment of Obliteration Explosion (Cosmetic)"] = {
235555,
},
["Teleport to Healer Scenario [DNT]"] = {
235557,
},
["Hämostase"] = {
235559,
273947,
},
["Schattenmähne beschwören"] = {
235563,
},
["Geschirr platzieren"] = {
235564,
},
["Schattenmähne bändigen"] = {
235565,
},
["Grayson platziert das Weihwasser"] = {
235567,
},
["Hammer der Schöpfung"] = {
241624,
241635,
},
["Creature: Epic Flight Form (NE)"] = {
235571,
},
["Hammer der Auslöschung"] = {
241634,
241636,
250793,
},
["7.1.5 Test Bonus Roll Prompt"] = {
235574,
235575,
},
["7.1.5 Test Bonus Roll Loot"] = {
235576,
},
["Griff aus den Weiten"] = {
443031,
443042,
},
["Hippogryphentaxi beschwören"] = {
235579,
},
["Hand aus den Weiten"] = {
235580,
235602,
235607,
235609,
235619,
237562,
},
["Schwertaura"] = {
235582,
},
["[DNT]Teleport: To Shadowsong"] = {
235584,
},
["Wunderheiler"] = {
235587,
},
["Abgeben"] = {
235588,
},
["Geisterpräsenz"] = {
235589,
235629,
},
["Körperliche Ebene"] = {
235590,
},
["Eisiges Herz"] = {
299848,
},
["Death Knight  in the Hub"] = {
235598,
},
["Delas' Urteil"] = {
235600,
},
["Monk  in the Hub"] = {
235601,
},
["Paladin in the Hub"] = {
235604,
},
["Mage in the Hub"] = {
235606,
},
["Warrior in the Hub"] = {
235608,
},
["Demon Hunter in the Hub"] = {
235610,
},
["Warlock in the Hub"] = {
235611,
},
["Sprungansturm zur Plattform"] = {
235613,
},
["Keine Rüstung"] = {
235615,
235961,
},
["TEMP TELEPORT"] = {
235616,
},
["Cenarius Ship Evac Conversation"] = {
235618,
},
["Geisterebene"] = {
235621,
239003,
},
["Schlüssel"] = {
265256,
277864,
334269,
339458,
341337,
344640,
},
["Auferstehen"] = {
235628,
},
["Schleier der Weiten"] = {
235631,
},
["AI Brain - AI Advert - Add Advertisement - Allow Dupes (Override Points)"] = {
235640,
},
["Wütende Sprünge"] = {
235641,
235642,
},
["Kill Credit: Relics collected"] = {
235648,
},
["~Fade to Black To Transition~"] = {
235649,
263421,
},
["Boshaftes Gift"] = {
235652,
},
["Anpassung: Gifthaut"] = {
235654,
},
["Anpassung: Adrenalin"] = {
235655,
},
["Anpassung: Bebende Schritte"] = {
235656,
},
["Anpassung: Sporen"] = {
235658,
},
["Anpassung: Ätzendes Blut"] = {
235659,
},
["Anpassung: Chronometrische Instabilität"] = {
235660,
},
["Explodierender Hase!"] = {
235683,
},
["Spawn-in Stalker Visual"] = {
235674,
},
["Explosive Sporen"] = {
235675,
235676,
1291881,
1291884,
1291895,
1291900,
},
["Cenarius' Gabe"] = {
235680,
235682,
235685,
235686,
},
["Stormheim Assault - Conversation"] = {
235687,
235690,
238607,
},
["Wählt eine Karte!"] = {
235688,
},
["Artefaktschlag"] = {
235710,
},
["Gyrostabilisierung"] = {
235712,
},
["Ruinenarchäologe"] = {
235720,
},
["Der Mantel des Alphas"] = {
247993,
},
["Schmiedeassistent"] = {
235723,
},
["Launch Stormheim DS Scenario"] = {
235724,
},
["S'theno anpingen"] = {
235729,
},
["Segen des Konstrukteurs"] = {
237293,
},
["Send Event: Fel Hammer in Trouble"] = {
235733,
},
["Advert: I'm a Player"] = {
235738,
},
["Invisible Channel"] = {
235739,
},
["Sturzflug auf die Erde"] = {
235740,
},
["Complete Bombing Scene 2"] = {
235743,
},
["Complete Bombing Scene"] = {
235744,
},
["Schockblitz"] = {
463800,
470056,
470064,
470129,
474712,
},
["Holzschmettern"] = {
235751,
},
["Runenrücksetzungs-Tracker"] = {
235760,
},
["Kommandozentrale beschwören"] = {
235763,
},
["Tavernenaccessoire"] = {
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
["Bauplan: Reaves' aufladbare Batterie"] = {
235779,
},
["Regenschauer"] = {
235781,
},
["Teuflischer Griff"] = {
235784,
},
["Gasige Teufelsenergie"] = {
235791,
},
["Wave Started"] = {
235793,
},
["Gabe des Tierpflegers"] = {
235795,
},
["In Teufelsbrand gesetzt"] = {
235819,
},
["Cosmetic Legion Console Screen"] = {
235821,
},
["Start Wave 01"] = {
235822,
},
["Portal Trigger 01"] = {
235827,
243458,
},
["Aderlassstoß"] = {
235832,
241070,
},
["Zielsicherer Schuss"] = {
235837,
241066,
270506,
367502,
367522,
},
["Alexius besiegt"] = {
235848,
},
["Teufelsgebrechen"] = {
235851,
},
["Essenzfragmente"] = {
235859,
236061,
250500,
},
["Start Wave 02"] = {
235862,
},
["Start Wave 03"] = {
235863,
},
["Open Portal 04"] = {
235864,
},
["Schattenbeschwörung"] = {
245020,
},
["Lilian Response"] = {
235872,
236005,
},
["Demon Ship Point Marker"] = {
235880,
},
["Portal Trigger 02"] = {
235881,
},
["Portal Trigger 03"] = {
235882,
243140,
},
["Portal Trigger 04"] = {
235883,
},
["Rudel rufen"] = {
235886,
235887,
235888,
},
["Ursprung der Illidari"] = {
235893,
},
["Arkaner Schwebebereich"] = {
235895,
},
["Trank des Fleischschmelzens"] = {
235896,
},
["Glaube der Bruderschaft"] = {
235897,
235898,
},
["Guard Points Driver"] = {
235902,
},
["Dämonische Inspiration"] = {
235908,
235909,
},
["Drogbar Weights - Bicep Curl"] = {
235911,
},
["Drogbar Weights - Overhead Press"] = {
235912,
},
["Wahnsinnige Schläge"] = {
235926,
235928,
},
["Zu den Hallen der Tapferkeit reisen"] = {
235929,
1277827,
},
["Geflüster"] = {
235930,
235931,
306128,
306132,
306138,
},
["Barrel Ride Ping"] = {
235936,
},
["Oberster Befehlshaber"] = {
235941,
},
["Moder verzehren"] = {
235942,
},
["Ausgeburten beschwören"] = {
235948,
235949,
},
["Zorn der Sonne"] = {
235953,
235954,
235955,
},
["Teufelsschlinge"] = {
235957,
235958,
235962,
},
["Abtrennen"] = {
235964,
247687,
356923,
432585,
1299680,
1299682,
1299684,
1299703,
1301681,
1301690,
1312811,
1312812,
},
["Zerschmetternder Schrei"] = {
238418,
255776,
},
["Zu den Hallen der Tapferkeit"] = {
235971,
235972,
},
["Teufelsblutfuror"] = {
235977,
},
["Cosmetic Portal Channel"] = {
235981,
235987,
},
["Fel Bombardment - Projectile"] = {
235986,
},
["Schmerzensschreie"] = {
235988,
236065,
238570,
1243811,
1243813,
1243819,
1255898,
},
["Kil'jaedens brennender Wunsch"] = {
237665,
},
["Giftsalve"] = {
235993,
235995,
235996,
460008,
1291480,
1298253,
},
["Cosmetic Fel Orb"] = {
235994,
},
["Dieser Typ ist 'ne Schildkröte"] = {
235997,
},
["Damrul Fight - Scene"] = {
236004,
},
["Die Hallen der Tapferkeit"] = {
236006,
},
["Client Scene - Fade In/Out"] = {
236007,
259864,
343478,
},
["Damrul Fight - Setup"] = {
236009,
},
["Malornes Schnelligkeit"] = {
236012,
236147,
},
["Kostenloser VIP-Raum"] = {
236013,
},
["Damrul teleportieren"] = {
236017,
},
["Stärke der Wildnis"] = {
236019,
236440,
236716,
289045,
},
["Wilde Wunde"] = {
236020,
236021,
444697,
444702,
458067,
},
["Damrul Fight - Begin Fighting"] = {
236022,
},
["Rasendes Zerfleddern"] = {
236025,
236026,
},
["Damrul besiegt"] = {
236028,
},
["Cosmetic - Player Move To"] = {
236029,
383923,
},
["Omanawkwa Fight - Scene"] = {
236030,
},
["Omanawkwa Fight - Setup"] = {
236031,
},
["Omanawkwa Fight - Begin Fighting"] = {
236032,
},
["Omanawkwa besiegt"] = {
236043,
},
["Asrea besiegt"] = {
236044,
},
["Asrea Fight - Scene"] = {
236045,
},
["Asrea Fight - Setup"] = {
236046,
},
["Asrea Fight - Begin Fighting"] = {
236047,
},
["Damrul herausgefordert"] = {
236048,
},
["Omanawkwa herausgefordert"] = {
236049,
},
["Larve"] = {
236054,
236055,
236057,
},
["Conversation Intro"] = {
236056,
243645,
243989,
246498,
249020,
249940,
250196,
},
["Teufelsenergie nutzen"] = {
236059,
},
["Cosmetic Drake Channel"] = {
236063,
236064,
},
["Moment der Klarsicht"] = {
236068,
307530,
360428,
},
["Üble Pollen"] = {
236070,
236071,
},
["Schattensangs Unterstützung"] = {
236078,
236079,
},
["Ship Spawned"] = {
236082,
},
["Asche zu Staub"] = {
383283,
},
["Broken Shore Intro Conversation"] = {
236107,
},
["Kristallranke"] = {
236108,
},
["Play Scene - Stormheim Legion Ship Spawn"] = {
236109,
},
["Körperlose Teleportation"] = {
236115,
236224,
},
["Cosmetic Rune Channel"] = {
236116,
236117,
},
["Cosmetic Fel Sparks"] = {
236118,
237390,
},
["Ranke aufladen"] = {
236119,
},
["Ranke verschlingen"] = {
236120,
236124,
},
["Cosmetic Altar Channel"] = {
236121,
236122,
},
["Cosmetic Fel Lightning Orb"] = {
236123,
},
["Conversation - Ready for Assault"] = {
236125,
},
["Ranke beschwören"] = {
236126,
236127,
},
["Energiegeladene Sporen"] = {
236128,
},
["Neu starten"] = {
236132,
236134,
423795,
},
["Teufelsverderbt"] = {
250631,
},
["Jeremy's Flight Aura"] = {
236139,
},
["Häscherexplosion"] = {
236141,
},
["Meisterlicher Gestaltwandler"] = {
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
["Erwischt"] = {
236145,
},
["Kleiners Haken"] = {
236146,
236159,
},
["Beflügelndes Gebrüll"] = {
236148,
},
["Cosmetic Periodic Fel Scorch"] = {
236149,
236151,
},
["Rasender Zorn"] = {
236153,
236665,
273148,
},
["[DNT] Kill Credit - Entered Heroes' Rest"] = {
236166,
},
["Cosmetic Fel Cannon Channel"] = {
236168,
236169,
},
["Mondstrahl des Knotenpunkts"] = {
236171,
},
["Lehren der Raumzeit"] = {
236176,
},
["Dämonische Infusion"] = {
236189,
},
["Pterodaktylus beschwören"] = {
236192,
},
["_JKL - Local Game Event Test"] = {
236195,
},
["Galle spucken"] = {
236210,
236211,
242468,
242566,
},
["Ergebenheit des Erweckers"] = {
236200,
},
["Preisgeldbeutel - Ash'katzuum"] = {
236201,
},
["Preisgeldbeutel - Beatbox"] = {
236202,
},
["Preisgeldbeutel - Eine Möwe"] = {
236203,
},
["Preisgeldbeutel - Bruce"] = {
236205,
},
["Preisgeldbeutel - Blutgeweih"] = {
236206,
},
["Preisgeldbeutel - Unguloxx"] = {
236207,
},
["Preisgeldbeutel - Hexos"] = {
236208,
},
["~Verfügbar machen"] = {
236209,
},
["Asrea herausgefordert"] = {
236212,
},
["Todeswächter"] = {
236213,
},
["Triceratops beschwören"] = {
236214,
},
["~Einheitensammelimpuls"] = {
236216,
},
["Aethas Sonnenhäscher beschwören"] = {
236218,
},
["Seelen umwandeln"] = {
236228,
252689,
},
["Urschrei"] = {
236230,
},
["Launch Scenario"] = {
236232,
236350,
},
["Brute Reveal"] = {
236234,
},
["Seelenfäule"] = {
323718,
323733,
337444,
1251828,
},
["Schild des Beschützers"] = {
236240,
},
["Teleport zum Hammer des Lichts"] = {
236243,
},
["Bug 485783 - Positioner difference depending on caster"] = {
236246,
},
["Stufenskalierung"] = {
236254,
},
["Shadowsong Runs Off"] = {
236265,
},
["Chaosinfusion"] = {
236272,
},
["Verwüster"] = {
236279,
236282,
458006,
458008,
},
["Belacs Gefangener"] = {
236283,
},
["Odyn Talking Head - Damrul Defeated"] = {
236286,
},
["Odyn Talking Head - Omanawkwa Defeated"] = {
236287,
},
["Odyn Talking Head - Asrea Defeated"] = {
236288,
},
["Odyn Talking Head - Final Fight 01"] = {
236289,
},
["Odyn Talking Head - Final Fight 02"] = {
236290,
},
["Odyn Talking Head - Final Fight 03"] = {
236291,
},
["Hrefna Fight - Scene"] = {
236292,
},
["Hrefna Fight - Setup"] = {
236293,
},
["Hrefna Fight - Begin Fighting"] = {
236294,
},
["Thyri besiegt"] = {
236295,
},
["Teergrube"] = {
236297,
},
["Körperloser Schuss"] = {
236304,
236305,
237570,
},
["Verheerender Sturm"] = {
236308,
424597,
},
["AI Cast - Dalaran Spire Crystal"] = {
236313,
},
["Sickern"] = {
236314,
236315,
236316,
},
["Krisenkit für Ballonfahrerassistenten"] = {
236318,
236323,
},
["Zur Ordenshalle der Krieger reisen"] = {
236319,
},
["Corporeal Ghost (Mount)"] = {
236324,
},
["Astrale Verwundbarkeit"] = {
236330,
},
["Teer absorbieren"] = {
236335,
236339,
243931,
},
["Teer härten"] = {
236336,
},
["Kochender Teer"] = {
236338,
},
["Säblersprung"] = {
236344,
236345,
},
["Raus mit Schnottz"] = {
236346,
236349,
236371,
},
["Gebundene Essenz"] = {
236351,
238580,
238585,
},
["Unbeeindruckt"] = {
236352,
},
["Flammen von Xoroth"] = {
429657,
},
["Quell von Elune"] = {
236357,
},
["Teerschlag"] = {
236358,
},
["Im Teer eingeschlossen"] = {
236360,
},
["Teufelsfäule beschwören"] = {
236362,
},
["Leidgeplagtes Heulen"] = {
241597,
},
["Intro Briefing"] = {
236382,
236383,
},
["Kolossaler Hieb"] = {
236387,
},
["Avatar von Eyir"] = {
238434,
},
["Letzte Runde"] = {
236391,
236392,
242684,
468942,
468945,
468949,
},
["Raise Daumyr Spawn"] = {
236416,
},
["Fundbüro: Hüte"] = {
236417,
},
["Aegwynns Zauberschutz"] = {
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
["Create Shipment - Troop - Mage - Guardians"] = {
236443,
},
["Build Troop - Mage Guardian"] = {
236444,
},
["Knochenschürze des Schlächters"] = {
236446,
},
["Lord Commander Alexius Spawn Taunt Conversation"] = {
236451,
},
["Rache des Hausmeisters"] = {
236452,
},
["Cosmetic - Starfall State Channel"] = {
236462,
},
["Stormheim Scenario In Phase 2"] = {
236463,
},
["Perlmuschel"] = {
236467,
265135,
},
["Ausgeburt des Alptraums"] = {
236470,
},
["Ballon rufen: Tal der Vier Winde"] = {
236472,
},
["Start des Todesballs"] = {
236473,
},
["Klagende Reflexion"] = {
236475,
252715,
},
["Teufelsfeuersprung"] = {
236476,
},
["Eichenherz' Holzkopf"] = {
236479,
},
["Glevensturm"] = {
239378,
239379,
239381,
239382,
239383,
239384,
239385,
239386,
1235255,
1235257,
1264586,
1264588,
1264589,
1264630,
},
["Portal Trigger Finale"] = {
236481,
},
["Ride Freed Drake & Set Phase"] = {
236485,
},
["Mächtige Dämonenseele"] = {
236492,
},
["Dämonenessenz"] = {
236493,
},
["Blendender Glanz"] = {
236499,
},
["Gezeitenbringer"] = {
236501,
236502,
},
["Dämonenessenzabsorber"] = {
236503,
},
["Exitus"] = {
236673,
236678,
242620,
449634,
},
["Knochenkäfigrüstung"] = {
236513,
},
["Mondbrand"] = {
236518,
},
["Giftige Sporen"] = {
308279,
373761,
},
["Entsteinern"] = {
236525,
},
["Welle der Dunkelheit"] = {
334243,
},
["Zwielichtgleve"] = {
236529,
237561,
},
["Mod Scale +25%"] = {
236530,
327601,
},
["Schiff in Brand setzen"] = {
236531,
},
["Sack mit Bergungsgut"] = {
236535,
},
["Kill Credit: Power Source"] = {
236536,
},
["Sack mit Bergungsgut fallen lassen"] = {
236538,
},
["Cosmetic Stormheim Portal Look"] = {
236539,
},
["Mondgleve"] = {
236547,
282269,
282271,
286274,
},
["Entkörperlichen"] = {
236550,
},
["Elementarsturm"] = {
236558,
392768,
},
["Cosmetic - Army of the Dead Channel"] = {
236565,
240012,
},
["Ansturm der Wächterin"] = {
236569,
236609,
},
["Schattenhafte Klingen"] = {
236573,
236577,
236591,
236593,
238460,
239422,
241588,
242004,
},
["Erkennen von Dämonenseelen"] = {
236578,
},
["_JKL - Collect Game Objects"] = {
236621,
},
["Himmelssprung zur Verheerten Küste"] = {
236624,
241928,
241931,
},
["Doldendetonation"] = {
240839,
},
["Schatztranslokation"] = {
236629,
},
["Teleport: Mahlstrom"] = {
236635,
},
["Dämonifiziert"] = {
236636,
},
["Neutral"] = {
236637,
244531,
},
["Wyrmzungenverwandlung"] = {
236638,
},
["Teufelszertrümmern"] = {
236642,
},
["Gold"] = {
236648,
246829,
308005,
415567,
466240,
1216292,
1216293,
},
["Violett"] = {
236649,
},
["Seelenkrümmung"] = {
236658,
},
["Dämonifizieren"] = {
236661,
},
["Verwandelt mich"] = {
236664,
},
["Mogumagie"] = {
236667,
},
["Fledermaus herunterschießen"] = {
236676,
},
["Bis auf die Knochen"] = {
236686,
1249279,
1327339,
},
["Fragment of Creation Cosmetic Missile"] = {
236690,
},
["Dummy - Interrogate"] = {
236691,
},
["Open Portal 05"] = {
236692,
},
["Cosmetic - Warlock Summon Channeling"] = {
236693,
},
["Mondkralle rufen"] = {
236694,
},
["Portal Trigger 05"] = {
236695,
},
["Gestört"] = {
236707,
375467,
375474,
387248,
1287574,
},
["Fragment of Obliteration Cosmetic Missile"] = {
236708,
},
["Lunarsperrfeuer"] = {
236726,
},
["Kill Credit: \"The Fox and the Hound, Part 3, Calm the Fox\""] = {
236718,
},
["Opened Power Up"] = {
236721,
},
["Gabe des Kaisers"] = {
236722,
},
["Inspizieren"] = {
236729,
},
["Ritualbedrohung"] = {
236734,
},
["Blade's Edge Arena King VO Cooldown Aura"] = {
236744,
},
["Bare Bones - Bolt"] = {
236749,
},
["Wurfwaffe halten"] = {
236750,
},
["Bare Bones - Ground Bolt"] = {
236755,
},
["Credit - Huntsman Questioned"] = {
236764,
},
["Credit - Priestess Questioned"] = {
236765,
},
["Credit - Watcher Questioned"] = {
236767,
},
["Silver Hand Knight Blessing of Kings Trigger"] = {
236774,
},
["Transition to Battlefield"] = {
236778,
},
["Cake Explosion 01"] = {
236781,
},
["Cake Explosion 02"] = {
236782,
},
["Meat Explosion 01"] = {
236784,
},
["Meat Explosion 02"] = {
236786,
},
["7.2 Class Hall - Maximillian of Northshire - Aqcuisition - 03 - Force Completion"] = {
236797,
},
["Verseuchte Zombies beschwören"] = {
236803,
236805,
},
["Nicht nehmen Kerze!"] = {
236804,
236844,
1291938,
},
["Sangria à la Sargeras"] = {
236821,
396592,
},
["Stahlhufs Schild"] = {
236828,
238039,
},
["Stahlhufschmettern"] = {
236829,
236830,
236831,
},
["Pfad von Eyir"] = {
238465,
},
["Sonnenansturm"] = {
1265151,
1265155,
1265163,
1265172,
1265192,
1265262,
1265292,
},
["Cosmetic Fel Bomb"] = {
236852,
236853,
236865,
},
["Seat 1"] = {
236858,
},
["Sky Jump 01"] = {
236866,
236867,
},
["Sky Jump 02"] = {
236868,
236869,
},
["Sky Jump 03"] = {
236870,
236871,
},
["Sky Jump 04"] = {
236872,
236873,
},
["Klump"] = {
236886,
236894,
236932,
},
["Flämmlinge beschwören"] = {
236889,
236891,
236892,
},
["Cosmetic Fel Lightning Channel (Self)"] = {
236902,
},
["Knisternde Macht"] = {
236907,
236909,
},
["Hochdribbeln"] = {
236923,
},
["Runterdribbeln"] = {
236924,
},
["Ball im Spiel"] = {
236926,
},
["Capture Point 1"] = {
236931,
},
["Volltreffer!"] = {
236945,
419840,
419841,
1217769,
1217798,
1218033,
1218612,
},
["Chaoswurf"] = {
236947,
},
["Weitreichender Speer"] = {
236948,
236972,
238448,
238451,
238453,
378950,
},
["Finstere Fangzähne"] = {
236952,
},
["Von der Allianz kontrolliertes Gebiet"] = {
236968,
},
["Capture Point 2"] = {
236976,
},
["Sweeping Spear - Visual"] = {
236990,
},
["Haustierkampfdungeon: Todesminen"] = {
237003,
},
["Mod Scale 90-100%"] = {
237007,
322791,
345408,
372691,
},
["7.2 Broken Shore - Buildings - Mage Tower - Set Tracking Currency to 0"] = {
237065,
},
["Zurückschicken"] = {
237066,
273482,
374292,
},
["Schiff der Brennenden Legion"] = {
237072,
},
["Mystische Vitalität"] = {
237076,
},
["Post sortieren"] = {
237081,
261854,
},
["Beenden"] = {
237082,
1266472,
},
["Launch Azsuna DS Scenario"] = {
237126,
},
["Forschung verfügbar"] = {
237128,
237133,
237387,
237389,
},
["7.2 Broken Shore - Buildings - Enable Mage Tower Buff for Player"] = {
237135,
},
["General Trigger 19 (Target Self and Summons)"] = {
237136,
},
["Kundig"] = {
237137,
},
["NONE"] = {
237140,
240978,
240983,
240984,
240990,
},
["Fledermausraserei"] = {
237172,
},
["Auferstandener Späher"] = {
237177,
237185,
},
["In Panik"] = {
333215,
},
["Schüchterne Blicke"] = {
237180,
237181,
},
["Auferstandener Magier"] = {
237184,
},
["Auferstandene Bogenschützin"] = {
237186,
},
["Blade Dance: Cosmetic Attacks"] = {
237195,
},
["Illidari Reinforcements: Hearbeat Ping"] = {
237214,
},
["Spawn with Stun (Until Cancelled) w/ Stun Anim"] = {
237219,
},
["Kristall ernten"] = {
237240,
237241,
},
["Geernteter Kristall"] = {
237242,
},
["Verpestete Winde"] = {
237247,
},
["Arcane Boss - Missile"] = {
237269,
},
["Arkanboss beschwören"] = {
237272,
},
["Pulverisierender Knüppel"] = {
237276,
},
["Fire Boss - Missile"] = {
237278,
},
["Schreckensrossportal"] = {
237280,
},
["Frostboss beschwören"] = {
237281,
},
["Frost Boss - Missile"] = {
237282,
},
["Melee Override [DNT]"] = {
237284,
},
["Hyena Mount White (PH)"] = {
237285,
},
["Zügel der Onyxkriegshyäne"] = {
288378,
},
["Vorräte tragen"] = {
237292,
369548,
369550,
369835,
1239428,
},
["Complete Artifact Research (Do not Localize)"] = {
237310,
237311,
237313,
237314,
237315,
237316,
237317,
237318,
237319,
237321,
237322,
237323,
},
["Create Artifact Knowledge Shipment - Hunter (Do Not Localize)"] = {
237329,
},
["Goroth aufladen"] = {
237333,
},
["Barrel Ride Achievement Credit"] = {
237348,
},
["Create Artifact Knowledge Shipment - Death Knight (Do Not Localize)"] = {
237358,
},
["Create Artifact Knowledge Shipment - Demon Hunter (Do Not Localize)"] = {
237360,
},
["Create Artifact Knowledge Shipment - Druid (Do Not Localize)"] = {
237361,
},
["Create Artifact Knowledge Shipment - Mage (Do Not Localize)"] = {
237362,
},
["Create Artifact Knowledge Shipment - Monk  (Do Not Localize)"] = {
237363,
},
["Create Artifact Knowledge Shipment - Paladin (Do Not Localize)"] = {
237364,
},
["Create Artifact Knowledge Shipment - Priest (Do Not Localize)"] = {
237365,
},
["Create Artifact Knowledge Shipment - Rogue (Do Not Localize)"] = {
237366,
},
["Create Artifact Knowledge Shipment - Shaman (Do Not Localize)"] = {
237367,
},
["Create Artifact Knowledge Shipment - Warlock (Do Not Localize)"] = {
237368,
},
["Create Artifact Knowledge Shipment - Warrior (Do Not Localize)"] = {
237369,
},
["Complete Artifact Knowledge Shipments - Master (Do Not Localize)"] = {
237374,
},
["Cosmetic Construct Channel"] = {
237378,
},
["Cosmetic Crystal Channel"] = {
237380,
},
["AI Cast - Destroying"] = {
237385,
},
["Cosmetic Ley-Powered Crystal Channel"] = {
237392,
},
["Himmelszauberschutzaura der Kirin Tor"] = {
237553,
},
["Mod Scale -25%"] = {
237554,
},
["FX Test - Terrie - EdgeFade Hack"] = {
237555,
},
["Hunter Mount Scenario"] = {
237559,
},
["Brandheißer Regen"] = {
237566,
237567,
},
["Ausführung des Rituals"] = {
237572,
},
["Fel Burn (Cosmetic)"] = {
237579,
},
["Credit - Bloodbringer Gossip"] = {
237580,
},
["Fel Blood - Cosmetic"] = {
237586,
},
["Earth Cyclone Visual"] = {
237592,
},
["Sengende Verwundung"] = {
240293,
240294,
245858,
245859,
1253950,
1253953,
1255208,
1255348,
1257701,
1257721,
1257722,
1257736,
1278803,
1278866,
1278878,
},
["Scared Cosmetic"] = {
237597,
},
["Print Threat Per Target Periodic"] = {
237598,
},
["Light Ray Sound Bunny"] = {
237604,
},
["Himmelshornschutz"] = {
237606,
},
["Gebräuträger"] = {
237608,
},
["Kriegsadler rufen"] = {
237609,
},
["Brauer der Brauerei Sturmbräu beschwören"] = {
237610,
237612,
237614,
},
["Brauer der Brauerei Sturmbräu"] = {
237611,
237613,
237615,
},
["Ping Passenger"] = {
237617,
303754,
307171,
350753,
366464,
444988,
},
["Brauer 1 anpingen"] = {
237619,
},
["Brauer 2 anpingen"] = {
237620,
},
["Brauer 3 anpingen"] = {
237621,
},
["Teleport to God Queen Scenario [DNT]"] = {
237622,
237664,
241107,
},
["~Template Spell~"] = {
237625,
},
["Dummy Ping Defender"] = {
237626,
},
["Cosmetic Fireball"] = {
237639,
},
["Cosmetic Pyroblast"] = {
237640,
},
["Cosmetic Fire Blast"] = {
237641,
},
["Cosmetic Meteor"] = {
237642,
},
["Cosmetic Arcane Blast"] = {
237643,
},
["Cosmetic Arcane Barrage"] = {
237644,
},
["Cosmetic Arcane Missile (Missile)"] = {
237645,
},
["Cosmetic Arcane Missile (Channel)"] = {
237646,
},
["Cosmetic Arcane Orb"] = {
237647,
},
["7.2 Scenario - Azsuna - Fel Fireball Stalker Cosmetic - RZN"] = {
237648,
},
["Cosmetic Frostbolt"] = {
237649,
},
["Cosmetic Ice Lance"] = {
237650,
},
["Cosmetic Flurry"] = {
237651,
},
["~Generate Fel Imps Gauntlet~"] = {
237653,
},
["Große Teufelsstrahlung"] = {
237655,
},
["Tödliche Teufelsstrahlung"] = {
237656,
},
["~resuse~"] = {
237659,
},
["Fel Fire Ejector 3-Piece Cosmetic"] = {
237667,
},
["Magieramalgam"] = {
237668,
},
["An Knochen binden"] = {
237669,
},
["Teufelsfeuerausstoß"] = {
237672,
},
["Ping Almai - WI"] = {
237682,
},
["Fel-Fire Ejector Controller"] = {
237684,
},
["Thorims Flamme tragen"] = {
237685,
},
["~Hold Vertical~"] = {
237686,
},
["~Fenryr Eating State~"] = {
237687,
},
["Gobbo"] = {
237693,
},
["BS World Quest Mode"] = {
237707,
},
["~Odyn Beer State~"] = {
237709,
},
["Arkane Blendgranate"] = {
237721,
},
["Ping Almai - Balcony 1"] = {
237719,
},
["Spöttischer Blick"] = {
237726,
},
["Dunkle Schwingen"] = {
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
["~Sound~"] = {
237731,
},
["Verteidigung des Hochbergs"] = {
237734,
},
["~Launch Scenario~"] = {
237735,
},
["Hotmogu"] = {
237738,
},
["Reset"] = {
237747,
261064,
},
["Daumyrgefährt beschwören"] = {
237749,
237885,
},
["~Farondis Assist Blue Drakes Conversation~"] = {
237750,
237753,
},
["~Farondis Orders Extraction Conversation~"] = {
237754,
},
["~Xeritas Stage 4 Orders Felweaver Conversation~"] = {
237756,
},
["~Xeritas Stage 5 Taunts Party Conversation~"] = {
237757,
},
["~Shadow Dissolve In~"] = {
237758,
244331,
},
["Sturzflugattacke"] = {
237762,
237763,
},
["Teleport: Beschwörungsplattform"] = {
237767,
},
["~Ping Construct~"] = {
237783,
},
["Vantusrune: Der gefallene Avatar"] = {
237795,
},
["Vantusrune: Goroth"] = {
237796,
},
["Vantusrune: Die Schwestern des Mondes"] = {
237797,
},
["Vantusrune: Wachsame Maid"] = {
237798,
},
["Vantusrune: Harjatan"] = {
237799,
},
["Vantusrune: Kil'jaeden"] = {
237800,
},
["Vantusrune: Herrin Sassz'ine"] = {
237801,
},
["Vantusrune: Die trostlose Heerschar"] = {
237802,
},
["Vantusrune: Die dämonische Inquisition"] = {
237803,
},
["Ping Almai - Boss Dead"] = {
237835,
},
["Almai, Wächter entfernen"] = {
237836,
},
["~Vrykul Beer State~"] = {
237837,
},
["Auf Goldrinn fixiert"] = {
237839,
},
["Szenario: Die Todesminen"] = {
237840,
},
["Blauer Geist"] = {
237848,
},
["Patrouillieren"] = {
237851,
},
["Ogermagierturm"] = {
237852,
},
["Deckkanonen"] = {
243589,
},
["~Wrath Dialog Delay~"] = {
237856,
},
["Client Scene: All NPCs Cheer"] = {
237858,
},
["Entfernt alle Gestaltwandlungen, Verwandlungen und Spiegelbilder und lässt Euch dann aufsitzen."] = {
237859,
},
["~Ride Vehicle Hardcoded~"] = {
237873,
},
["General Trigger 1 to Self"] = {
237874,
},
["Spöttischer Ansturm"] = {
237891,
238462,
238469,
},
["Beruhigter Geist"] = {
237897,
},
["Daumyrs Zorn"] = {
237898,
237899,
237905,
237906,
},
["Verderbnisschild"] = {
237907,
},
["Runische Detonation"] = {
239021,
},
["\"We Ride!\" Complete Dummy"] = {
237916,
},
["Verfolgen"] = {
237938,
},
["Festgesetzt"] = {
237939,
362352,
472005,
},
["Client Scene: All NPCs Cheer IGC"] = {
237944,
},
["Blut des Vaters"] = {
237945,
},
["Wissen der Ahnen"] = {
237949,
},
["Drogbargötze"] = {
237951,
237953,
237954,
},
["Fallschadensverringerung"] = {
237956,
274236,
},
["Vorfahre der Stahlhufs"] = {
237974,
237976,
237992,
238022,
238023,
238025,
},
["Seltene Verstärkung"] = {
237993,
},
["Schäbiger Kopfknacker"] = {
237995,
},
["Leichte Kopfnuss"] = {
237997,
},
["~Illidari Reinforcements: Hearbeat Ping~"] = {
237999,
},
["Spirit Visual State"] = {
238002,
238663,
},
["Vehicle Dummy 1"] = {
238007,
},
["Vehicle Dummy 2"] = {
238008,
},
["Minerva reitet auf Daumyr für Bomberangriff"] = {
238009,
},
["Schamanen der Flussmähnen beschwören"] = {
238013,
},
["Kugel der Tapferkeit"] = {
238014,
238017,
238019,
238020,
243584,
},
["Warn Players of Force Nova"] = {
238016,
},
["Himmelshornadler bereit"] = {
238034,
},
["Mor'zuls Kanalisierung"] = {
238036,
},
["Aasfestmahl"] = {
238042,
},
["Runenfrost"] = {
238043,
},
["Peitsche der Schatten"] = {
238044,
},
["Große Augen"] = {
238045,
},
["Anhaltende Tortur"] = {
238046,
},
["Licht des Abendsterns"] = {
238047,
},
["Hauende Klauen"] = {
238048,
},
["Funkelndes Mondlicht"] = {
238049,
},
["Ewige Wiederherstellung"] = {
238050,
},
["Schlängelnde Schlangen"] = {
238051,
},
["Unfehlbare Pfeile"] = {
238052,
},
["Kiefer des Mungos"] = {
238053,
},
["Aegwynns Intensität"] = {
238054,
},
["Vorzündung"] = {
238055,
},
["Obsidianlanze"] = {
238056,
},
["Gebräu der Dunkelheit"] = {
238057,
},
["Ranken der Belebung"] = {
238058,
},
["Gespaltene Persönlichkeit"] = {
238059,
316528,
316529,
316536,
316600,
},
["Tyrs Großzügigkeit"] = {
238060,
},
["Heilige Aegis"] = {
238061,
385515,
},
["Rechtschaffenes Urteil"] = {
238062,
238996,
267610,
},
["Nachsicht"] = {
238063,
},
["Umarmung der Naaru"] = {
238064,
},
["Geisterhaftes Dunkel"] = {
238065,
},
["Würger"] = {
238066,
},
["Säbelmetrie"] = {
238067,
},
["Schwachstelle"] = {
238068,
},
["Elementare Destabilisierung"] = {
238069,
},
["Zerschmetternder Hammer"] = {
238070,
},
["Gezeitenwandler"] = {
238071,
},
["Aussortieren"] = {
238072,
},
["Linke Hand der Dunkelheit"] = {
238073,
238998,
},
["Sturm der Schwerter"] = {
238075,
261581,
261583,
385512,
388903,
439601,
},
["Impuls der Schlacht"] = {
238076,
},
["Bastion der Aspekte"] = {
238077,
},
["Runische Kälte"] = {
238079,
},
["Herold des Todes"] = {
238080,
},
["Ausbrechende Seelen"] = {
238082,
243160,
},
["Mondzyklus"] = {
238083,
239952,
},
["Ashamanes Wut"] = {
238084,
240670,
},
["Fleischweben"] = {
238085,
},
["Frühlingsfreude"] = {
238086,
240484,
},
["Donnerhieb"] = {
238087,
},
["Krallenbund"] = {
238089,
},
["Aluneths Habsucht"] = {
238090,
},
["Wärme des Phönix"] = {
238091,
240671,
},
["Gefrierender Regen"] = {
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
["Gebraute Abwehr"] = {
238093,
},
["Überschwänglicher Nebel"] = {
238094,
},
["Meister der Kombinationen"] = {
238095,
240672,
},
["Verteidiger der Wahrheit"] = {
238097,
240059,
},
["Segen des Aschenbringers"] = {
238098,
},
["Tyrannei der Schmerzen"] = {
238099,
},
["Engelsgnade"] = {
238100,
},
["Trübe Mixtur"] = {
238102,
240523,
},
["Lebenskraft der Schreckensklingen"] = {
238103,
},
["Anschwellender Mahlstrom"] = {
238105,
381707,
},
["Wind der Veränderung"] = {
238106,
},
["Finstere Saat"] = {
238108,
},
["Kiefer der Schatten"] = {
238109,
},
["Unendliches Chaos"] = {
238110,
387522,
},
["Seele des Gemetzels"] = {
238111,
240432,
},
["Eidblut"] = {
238112,
},
["Schimmernde Schuppen"] = {
238113,
392622,
},
["Seelentrinker"] = {
238114,
240558,
294332,
294333,
295005,
},
["Thronbrecher"] = {
238115,
},
["Schwarze Klauen"] = {
238116,
},
["Chaotische Attacke"] = {
238117,
},
["Flammende Seele"] = {
238118,
},
["Zirkadiane Herbeirufung"] = {
238119,
},
["Gebrechlichkeit des Blutvergießers"] = {
238120,
},
["Tatzensprung"] = {
238121,
},
["Tief verwurzelt"] = {
238122,
},
["Kobrakommandant"] = {
238123,
243042,
},
["Zyklonstoß"] = {
238124,
},
["Echos von Ohn'ara"] = {
238125,
},
["Raum und Zeit"] = {
238126,
},
["Funkenflug"] = {
238127,
},
["Gletschereruption"] = {
238128,
384972,
384976,
},
["Kleiner Schluck"] = {
238129,
383764,
388505,
},
["Flüstern von Shaohao"] = {
238130,
},
["Heilige Morgendämmerung"] = {
238132,
243174,
},
["Gesegneter Kämpfer"] = {
238133,
242869,
},
["Urteil: Unwürdig"] = {
238134,
332804,
377744,
},
["Ewige Barriere"] = {
238135,
},
["Kosmische Welle"] = {
238136,
},
["Peitsche des Wahnsinns"] = {
238137,
},
["Finsterer Kreislauf"] = {
238138,
},
["Gezinkte Würfel"] = {
238139,
240837,
256170,
256171,
1216708,
},
["Seismischer Sturm"] = {
238141,
},
["Peitschende Flammen"] = {
238142,
},
["Tiefe Gewässer"] = {
238143,
295530,
295531,
295570,
1284945,
1284952,
},
["Thal'kiels Aszendenz"] = {
238145,
},
["Präzision des Scharfrichters"] = {
238147,
242188,
262128,
272867,
272870,
386633,
386634,
},
["Ruhm und Tod"] = {
238148,
},
["Neltharions Donner"] = {
238149,
},
["Gegenstand erstellen"] = {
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
["Pylon Beam"] = {
238244,
},
["Wildes Hauen"] = {
238250,
240635,
256882,
256884,
259165,
357508,
357509,
409128,
1264355,
1264359,
},
["Greifende Kette"] = {
238253,
},
["Schwieriges Terrain"] = {
369336,
369337,
},
["Besänftigten Hochgeborenengeist beschwören"] = {
238301,
},
["~Mod Scale 100%~"] = {
238309,
},
["Lukratives Vorkommen beschwören"] = {
238314,
238404,
},
["Hochgeborenenverwandlung"] = {
238317,
},
["Haustierkampfdungeon: Gnomeregan"] = {
238324,
285637,
286154,
},
["White Banish State - No Sound"] = {
238325,
},
["Pylonstrahl"] = {
238335,
240630,
},
["Verstörten Hochgeborenengeist beschwören"] = {
238409,
238411,
238412,
238414,
},
["Player Cover Aura"] = {
238413,
},
["Massengrab beschwören"] = {
238415,
},
["Tagebuch beschwören"] = {
238421,
},
["Stämme des Hochbergs"] = {
238423,
},
["Player Cover Aura - Heal Ping"] = {
238425,
281997,
},
["Anfordern"] = {
238427,
461044,
},
["Cinematics Test Lighting"] = {
238433,
},
["Megatritt"] = {
238437,
},
["Player Cover Aura - Resurrect Ping"] = {
238438,
},
["Sukkuben beschwören"] = {
238439,
238440,
238441,
},
["Reanimierten Grubenlord beschwören"] = {
238447,
},
["Schädel eines Grubenlords beschwören"] = {
238456,
},
["Horn beschwören"] = {
238457,
},
["Seelenrückstände"] = {
238459,
},
["Rune der Tapferkeit"] = {
238466,
},
["Licht des Traumwebers"] = {
238467,
},
["~AK~"] = {
238474,
},
["Wundersame Bibliothek"] = {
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
["In die Schattenlande"] = {
238478,
},
["Teufelsross beschwören"] = {
238481,
},
["Einführung abgeschlossen"] = {
238491,
},
["Dämonische Knoten beschwören"] = {
238494,
238495,
238496,
},
["Siegel der Dämmerlilie"] = {
238497,
238507,
238508,
},
["Arcane Dissolve Out"] = {
238504,
255976,
256395,
256543,
},
["~Resistance Dissolve In~"] = {
238506,
},
["Wyrmzungentruhe werfen"] = {
238520,
238522,
},
["Mal des Widerstands"] = {
238521,
},
["Zum Teufelsschwingengrat reisen"] = {
238529,
},
["Raum krümmen"] = {
238532,
},
["Absorbiert Elunes Macht"] = {
238533,
},
["~Launch Highmountain DS Scenario~"] = {
238536,
},
["~Warm Up Shine of Aviana Scenario~"] = {
238539,
},
["Uralte Manasplitter"] = {
238541,
238542,
},
["Fixierung des Eingegrabenen Wurms"] = {
238544,
},
["Blanches Geist, Spawn-out"] = {
238545,
},
["Teufelsross stehlen"] = {
238547,
},
["Artifact Research Note Looted"] = {
238548,
},
["~Begin Phase 2~"] = {
238549,
},
["~Summon Intro War Eagle~"] = {
238554,
},
["[DNT] Activate Hidden Artifact Forge"] = {
238556,
},
["Conversation - Part I"] = {
238557,
},
["Beringter Hals"] = {
238561,
},
["~Guardian RP Aura~"] = {
238564,
},
["Bat Handler - Chain Wild Felwing"] = {
238567,
},
["Geistesqual"] = {
316711,
316713,
},
["Hasserfüllter Schlag"] = {
238586,
253613,
},
["Schlitzende Klinge"] = {
238594,
253610,
},
["Gyrokoptertaxi"] = {
238596,
},
["Sprung 01"] = {
238597,
238638,
},
["Sprung 02"] = {
238599,
},
["Gepackt"] = {
238603,
346909,
350569,
350665,
430209,
},
["Vethirs Begrüßung"] = {
238604,
},
["Final Kill Credit"] = {
238608,
},
["Mount Wild Felwing - Safe"] = {
238609,
},
["Scenario Complete Credit"] = {
238610,
},
["Zur Teufelshammer reisen"] = {
238611,
},
["First Kill Credit"] = {
238612,
},
["Second Kill Credit"] = {
238613,
},
["Regelmäßige Blutung"] = {
238614,
238615,
},
["Wolfsfalken begrüßen"] = {
238625,
},
["Doug Test - new Spell"] = {
238631,
},
["Die Nacht durchfeiern"] = {
238633,
238635,
},
["Cosmetic Drogbar Fist Blocker"] = {
238634,
},
["Cosmetic Nature Cast (Instant)"] = {
238636,
},
["Ryanna anpingen"] = {
238644,
},
["Wildbrut"] = {
238664,
238665,
238670,
238671,
},
["Flucht vor Tugar"] = {
238667,
},
["Fel Arcane Beam (Cosmetic)"] = {
238672,
},
["Wilde Winde"] = {
238676,
238680,
241755,
338318,
357896,
357903,
357907,
357908,
385748,
390288,
428907,
},
["Aktualisieren"] = {
238683,
243478,
398395,
398411,
398415,
398417,
398422,
398423,
398437,
431791,
},
["Letzter Kampf"] = {
238684,
},
["Speer der Rache"] = {
238690,
},
["Sprengladung platzieren"] = {
238699,
},
["Thisalee ist nahe"] = {
238702,
239119,
239202,
},
["Eingegrabenen Wurm transformieren"] = {
238703,
},
["Staubige Taschen"] = {
238986,
},
["Players In Instance Check"] = {
238987,
346150,
},
["Unzähmbar"] = {
238989,
},
["Gezackte Dornen"] = {
238990,
},
["Vrykulzorn"] = {
238992,
},
["~Death FX~"] = {
238993,
},
["Priest Hover Test"] = {
238997,
},
["Arkane Biologie"] = {
239000,
243307,
},
["Körperlich"] = {
239002,
464371,
},
["Dissonanz"] = {
239014,
239015,
288572,
312855,
409126,
},
["Kriegsadler des gefangenen Tauren beschwören"] = {
239009,
},
["8.0 Prototype - Despawn Ecology Controller"] = {
239011,
},
["RShwayder Test 01"] = {
239012,
},
["Lichtgeschmiedete Kriegspanzerung"] = {
250830,
251486,
251487,
254808,
},
["Seelenblässe"] = {
239016,
239978,
},
["Legionsschiff zerstören"] = {
239017,
241543,
241682,
},
["Guardian Cosmetics"] = {
239018,
},
["Thisalee anpingen - Questgeber"] = {
239019,
239127,
},
["Speer im Rücken"] = {
239020,
},
["Illidan Cosmetic Combat"] = {
239024,
243271,
},
["Einigkeit der Legionsrichter"] = {
239042,
242583,
242584,
242586,
243096,
},
["Gaben für Aviana platziert"] = {
239044,
},
["Lasan Stage 0 Intro Conversation"] = {
239045,
},
["~Mayla Stage 2 Assistant Request Conversation~"] = {
239046,
},
["Aura: Bereit für Portal"] = {
239051,
},
["Spinnenruf"] = {
239052,
239053,
},
["Zertreten"] = {
239054,
},
["Stomp - Credit"] = {
239055,
},
["Teufelsbindung"] = {
239056,
363299,
363301,
},
["~Doom Guard LT Ambush Convo~"] = {
239059,
},
["Teufelsnebel nicht sichtbar"] = {
239060,
},
["\"Einsamer Wolf\" angenommen"] = {
239061,
},
["~Lasan & Mayla Stage 5 Escort Conversation~"] = {
239066,
},
["Fragmentexplosion"] = {
239068,
},
["~Lasan, Mayla & Commander Stage 9 Eliminate Conversation~"] = {
239073,
},
["Kill Credit: Spotter Location"] = {
239087,
},
["Riesenhut"] = {
239090,
},
["~Lasan & Mayla Stage 6 Review Orders Conversation~"] = {
239091,
},
["_JKL - Async"] = {
239092,
},
["Spontane Schöpfung erschaffen"] = {
239105,
},
["Dämonenboss töten"] = {
239108,
},
["Spontane Auslöschung erschaffen"] = {
239111,
},
["Highmountain Assault - Conversation"] = {
239115,
},
["~Lasan Stage 10 Escape Conversation~"] = {
239116,
},
["Questbeobachtung für Schatzjagd"] = {
239121,
},
["_JKL - Async Test"] = {
239122,
},
["Portalausruf"] = {
239123,
},
["Conversation - Arax'ath TH"] = {
239124,
},
["Return Trigger"] = {
239125,
},
["Goldrinnausruf"] = {
239126,
},
["Zum Himmelswall reisen"] = {
239128,
},
["_JKL - Async Setup"] = {
239133,
},
["~Lasan Stage 6 Leaves Conversation~"] = {
239134,
},
["Gequälte Eruption"] = {
239136,
},
["Teufelsessenz"] = {
239137,
},
["Teufelsessenzaufwertung"] = {
239138,
},
["Thisalee kehrt zum Schrein zurück"] = {
239148,
239241,
},
["Spontane Fragmentierung"] = {
239159,
},
["~Fel Dissolve Out~"] = {
239160,
},
["Buch auswählen"] = {
239165,
},
["\"Vorstoß der Natur\" angenommen"] = {
239170,
},
["Geschmolzene Teufelsenergie"] = {
240363,
241556,
250907,
},
["Apply Moonglade Combat Phase"] = {
239174,
},
["Extrahieren"] = {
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
435110,
1219044,
1219046,
},
["Cosmetic Fire Patch Visual"] = {
239182,
},
["Fetten"] = {
468258,
},
["Lauernde Dunkelheit"] = {
457056,
457273,
},
["Teuflische Einäscherung"] = {
239213,
},
["Blendender Blick"] = {
239232,
},
["Donneraans Schutz"] = {
239222,
},
["Geiselnahme"] = {
239225,
},
["Create Shipment - Troop - Warrior - Strike Force"] = {
239228,
},
["Build Troop - Warrior - Strike Force"] = {
239229,
},
["In Sicherheit fliegen"] = {
239231,
},
["Fokussierte Zerstörung"] = {
239236,
239237,
},
["Cosmetic Whirlwind"] = {
239239,
},
["Platform Jump - East > North"] = {
239240,
},
["Platform Jump - North > East"] = {
239252,
},
["Platform Jump - East > South"] = {
239257,
},
["Platform Jump - North > West"] = {
239258,
},
["Platform Jump - West > North"] = {
239259,
},
["Platform Jump - West > South"] = {
239260,
},
["Platform Jump - South > West"] = {
239261,
},
["Platform Jump - South > East"] = {
239262,
},
["Platform Jump - Land Cosmetic"] = {
239263,
},
["Giftsturm"] = {
239265,
239269,
1309418,
},
["Aquakles"] = {
239270,
298290,
310557,
1328463,
},
["Create Shipment - Troop - Death Knight - Ebon Knight Frostreavers"] = {
239273,
},
["Build Troop - Death Knight - Ebon Knight Frostreavers"] = {
239274,
},
["Schreckensteufelsfeuer"] = {
239275,
},
["Klebrige Spinnweben"] = {
239278,
239281,
},
["Kill Credit: Fire"] = {
239289,
},
["Karlas Verwandlung"] = {
239299,
},
["Zu Aquakles zurückkehren"] = {
239300,
298308,
},
["Teleport: Akazamzaraks Hut"] = {
239303,
},
["\"Zurück zum Hain\" angenommen"] = {
239311,
},
["Create Shipment - Troop - Demon Hunter - Shivarra"] = {
239312,
},
["Build Troop - Demon Hunter - Shivarra"] = {
239313,
},
["Create Shipment - Troop - Druid - Dreamgrove Wardens"] = {
239318,
},
["Build Troop - Druid - Dreamgrove Wardens"] = {
239319,
},
["Create Shipment - Troop - Hunter - Nightborne Hunters"] = {
239321,
},
["Build Troop - Hunter - Nightborne Hunters"] = {
239322,
},
["Create Shipment - Troop - Monk - Masters of Serentiy"] = {
239324,
},
["Build Troop - Monk - Masters of Serenity"] = {
239325,
},
["Seelentrichter von Helyas Horn"] = {
239328,
},
["Teufelsfiltration"] = {
239331,
},
["Läuternde Präsenz"] = {
239336,
},
["Champion beschwören"] = {
239341,
239346,
},
["Daglop beschwören"] = {
239342,
},
["Infazzar ist entflohen"] = {
239345,
},
["Seltsame Teufelsenergie"] = {
239351,
},
["Shoulder Demon - Clean-Up"] = {
239354,
},
["Gambler Intro Conversation"] = {
239355,
},
["Championfütterung"] = {
239356,
},
["Aberrant Light Cosmetic"] = {
239359,
},
["Aberrance Pop Cover"] = {
239360,
},
["Aberrant Fel Cosmetic"] = {
239361,
},
["Köstlicher Stärkungsfisch"] = {
239369,
239388,
239393,
239403,
},
["Schneller Spektralhippogryph"] = {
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
["~Cast Shadow Elune Spell~"] = {
239372,
},
["Create Shipment - Troop - Shaman - Earthen Ring Protectors"] = {
239373,
},
["Build Troop - Shaman - Earthen Ring Protectors"] = {
239374,
},
["Create Shipment - Troop - Warlock - Felguard Demons"] = {
239376,
},
["Build Troop - Warlock - Felguard Demons"] = {
239377,
},
["Vom uralten Splitter gebunden"] = {
239380,
239437,
},
["Eimer fallen lassen"] = {
239389,
239410,
},
["Uralter Splitter der Bindung"] = {
239390,
},
["~20% Buff~"] = {
239395,
},
["~10% Mitigation Buff~"] = {
239396,
},
["~Warm Up You Can't Take the Sky from Me Scenario~"] = {
239400,
},
["Stechender Vortex"] = {
239406,
240919,
240920,
242482,
},
["Heilender Schwall"] = {
239404,
239455,
239456,
},
["Celumbra, Dichotomie der Nacht"] = {
239412,
},
["Ewiges Refugium der Schildwache"] = {
239413,
241846,
},
["Träger der Weisheit"] = {
239414,
242066,
},
["Rethus unerschöpflicher Mut"] = {
239415,
242597,
242599,
242601,
},
["Thunderaan Kill Credit"] = {
239416,
},
["Schwarze Winde"] = {
242002,
242008,
},
["Finale Events"] = {
239421,
},
["Schreckenshai"] = {
239423,
239424,
239430,
239434,
239435,
239436,
},
["Auslöschendes Schmettern"] = {
251921,
},
["Cosmetic - Giant Demonic Circle"] = {
239440,
},
["Portal nach Acherus"] = {
239443,
239445,
},
["Portalklang"] = {
239449,
},
["Orkan des Frosts"] = {
239450,
},
["Lindernde Winde"] = {
239457,
261525,
},
["Eimer zerstören"] = {
239463,
},
["Hide Player Scene"] = {
239464,
278009,
285779,
},
["Unerklärliches Gefühl"] = {
239465,
},
["Sandstorm Cyclone - Random"] = {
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
["Iceburg Scene"] = {
239480,
},
["Eisige Spektralität"] = {
239481,
},
["Kamera greifen"] = {
239483,
},
["Illidan erscheint"] = {
239484,
},
["Illidan verschwindet"] = {
239485,
},
["~Wolf  Eating~"] = {
239490,
},
["Scenario Quest Available"] = {
239493,
},
["~Permanent Feign Death (Burned, Fel)~"] = {
239512,
241337,
},
["Lethecus Kill Credit"] = {
239516,
},
["Reaction Aura"] = {
239517,
},
["~Bronze Dragon Conversation~"] = {
239518,
},
["Send Event - Distressed NPC"] = {
239521,
},
["General Trigger 1 to Jarod"] = {
239542,
},
["Controlled Chaos Visual"] = {
239551,
239552,
239553,
},
["~Red Dragon Conversation 2~"] = {
239555,
},
["~Death Knight Mount Scenario 1~"] = {
239557,
},
["Schattenkrallenhieb"] = {
1235497,
1235584,
1235585,
1235586,
1265352,
},
["~Death Knight Mount Scenario 1 Exit~"] = {
239571,
},
["Mit Thisalee treffen"] = {
239572,
},
["Blocker"] = {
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
["Conversation - Broken Shore 1"] = {
239585,
},
["Conversation - Broken Shore 2"] = {
239588,
},
["Conversation - Broken Shore 3"] = {
239593,
},
["Conversation - Broken Shore 4"] = {
239594,
},
["Legion 7.2 Patch Quest Launch"] = {
239624,
},
["Conversation - Broken Shore 5"] = {
239626,
},
["Conversation - Broken Shore 6"] = {
239627,
},
["Conversation - Broken Shore 7"] = {
239628,
},
["Conversation - Broken Shore 8"] = {
239629,
},
["Conversation - Broken Shore 9"] = {
239630,
},
["Erlöste Essenz"] = {
239638,
},
["Bosses - Energy Regen"] = {
239643,
},
["Teufelsschätze"] = {
239645,
},
["Epischer Jäger"] = {
239647,
},
["Streitkräfte des Ordens"] = {
239648,
},
["Leystoß"] = {
239654,
239655,
411625,
},
["Mephistroth besiegt"] = {
239658,
},
["Send Demonology Warlock Mephistroth Defeated Event"] = {
239659,
},
["Grimmtotem beschwören"] = {
239662,
239664,
239678,
239679,
239680,
},
["Seelendetonation"] = {
256899,
},
["Ruf des Rudels"] = {
239669,
239671,
},
["Irrwischexplosion"] = {
239672,
},
["Im Trüben fischen"] = {
239673,
},
["Intensivierung"] = {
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
["~Gambler Flavor Conversation~"] = {
239682,
239683,
239684,
239685,
239686,
},
["Tasche werfen"] = {
239690,
},
["Legionslager infiltriert"] = {
239691,
239692,
},
["Lebenstrichter"] = {
239768,
239771,
},
["Seelenwickel"] = {
239697,
},
["Schwingen der Freiheit"] = {
239737,
239738,
},
["Dunkles Mal"] = {
239824,
239825,
239828,
},
["Kil'jaeden besiegt"] = {
239747,
239763,
},
["Send Demonology - Kil'jaeden Defeated Event"] = {
239748,
},
["Brodelnde Teufelsenergie"] = {
239754,
239755,
239788,
239789,
239791,
239792,
239793,
239794,
249969,
},
["~Axe React~"] = {
239758,
},
["Send Blood DK - Kil'jaeden Defeated Event"] = {
239764,
},
["Violette Qirajikriegsdrohne"] = {
239769,
},
["Schwarze Qirajikriegsdrohne"] = {
239770,
},
["Seeheiler der Kvaldir"] = {
239777,
},
["'Lebenstrichter' nicht wirken"] = {
239779,
},
["Großer Rundumschlag"] = {
239782,
},
["Trash Add - Summon Cosmetic"] = {
239784,
},
["Unheilige Belebung"] = {
239786,
},
["Zephire der Verjüngung"] = {
239787,
},
["Instabile Knochenfäule"] = {
239790,
},
["Cosmetic - Bird in Mouth"] = {
239799,
},
["~Orbcaster Channel~"] = {
239800,
},
["Carry Bag"] = {
239803,
},
["~Altar Ping~"] = {
239805,
},
["Gebannt"] = {
239809,
},
["~Death Knight Mount Scenario 2~"] = {
239820,
},
["Zerfetzte Teufelsfledermausflügel"] = {
245779,
246465,
},
["Ich hau dich!"] = {
239827,
239830,
},
["Outro-Gespräch"] = {
239842,
263493,
263531,
264044,
264183,
270247,
270254,
270256,
277369,
277371,
},
["Intro"] = {
239847,
1226841,
1281808,
1281978,
},
["'Heilender Schwall' abbrechen"] = {
239881,
},
["Segen des Donneraan"] = {
239882,
},
["Teufels- und Froststrahl"] = {
239883,
},
["Arcane Channeling"] = {
239886,
239888,
},
["Teufels- und Luftstrahl"] = {
239892,
},
["Teufels- und Feuerstrahl"] = {
239893,
},
["Ho-zen-Stabsprung"] = {
239897,
},
["Höllische Aura"] = {
239898,
},
["Stärkungsgebräu"] = {
239899,
},
["Wilde Untote beschwören"] = {
239900,
239901,
},
["Intro Beam"] = {
239903,
239904,
},
["Sprungstab der Ho-zen"] = {
242065,
},
["Tropfende Klinge"] = {
239907,
239915,
},
["Gletscher-Skybox"] = {
239911,
},
["Cutscene"] = {
239912,
260706,
260707,
},
["~Central Stalker Aura~"] = {
239913,
239914,
},
["Verborgene Wyrmzungentruhe geplündert"] = {
239916,
},
["Teufelseindämmungsprotokoll"] = {
239917,
239925,
239985,
239986,
},
["7.2 Broken Shore - Buildings - Mage Tower - Unlock Kill Credit"] = {
239922,
},
["~Cancel Drenched Aura~"] = {
239926,
},
["~Cancel Intro Aura (Right)~"] = {
239929,
},
["Teufelsklauen"] = {
239931,
239932,
245509,
},
["Uralter Schrein"] = {
239933,
},
["Uralte Stärke"] = {
239934,
},
["Uralte Weisheit"] = {
239936,
},
["Uralte Winde"] = {
239937,
},
["~Cancel Intro Aura (Left)~"] = {
239938,
},
["Uralte Macht"] = {
239939,
377590,
377591,
377738,
441969,
469994,
},
["~Burrowed Worm Chase Timer~"] = {
239942,
},
["~Skybox~"] = {
239944,
},
["PvP Rune Random Visual"] = {
239945,
242756,
},
["Play Scene - Mage Tower Unlocked"] = {
239949,
},
["7.2 Broken Shore - Buildings - Mage Tower - Unlock Kill Credit and Cinematic"] = {
239955,
},
["Play Scene - Command Center Unlocked"] = {
239956,
},
["Donneraans Zyklon"] = {
239957,
242401,
242402,
242403,
242404,
242405,
242406,
242407,
},
["Cosmetic Cyclone"] = {
239958,
},
["~Moontalon Dissolve In~"] = {
239960,
},
["7.2 Broken Shore - Buildings - Nether Disruptor - Unlock Kill Credit and Play Scene"] = {
239961,
},
["Play Scene - Nether Disruptor Unlocked"] = {
239962,
},
["Kriegsanstrengungen"] = {
239966,
},
["Wohlgesinntes Schicksal"] = {
239968,
},
["Zur Retterklippe teleportieren"] = {
239973,
244591,
},
["~Draconic Secrets Accept Conversation~"] = {
239979,
},
["~All Dragons Done Conversation~"] = {
239980,
},
["~Personal Clone Prevention Aura~"] = {
239981,
239982,
},
["DEBUG - Output PvP Template"] = {
239984,
},
["Codex Read  Kill Credit"] = {
239987,
},
["Frostwyrm herbeirufen"] = {
239989,
},
["Reitbaren Aleifir beschwören"] = {
239994,
},
["Reitbaren Hrafsir beschwören"] = {
239996,
},
["Reitbaren Erilar beschwören"] = {
239997,
},
["Mystische Rune"] = {
239998,
},
["~Codex Read Conversation"] = {
239999,
},
["Teleport Back to Order Hall - Shaman"] = {
240001,
},
["Cosmetic Fire Orb State"] = {
240002,
},
["Ride Stage 2 Bombing Drake"] = {
240003,
},
["~Attack Me~"] = {
240004,
},
["pattymack - Test - Hunter - Cobra Shot"] = {
240007,
},
["Angst des Teufelsfledermausjungen"] = {
240008,
},
["Xeritas' Schild"] = {
240016,
},
["7.2 Broken Shore - Buildings - Activation Buff - Manager"] = {
240022,
},
["Magatha beschwören"] = {
240023,
},
["AI Test - Nearby Unit Tracker"] = {
240025,
},
["Bug - Area Trigger Server Crash"] = {
240026,
},
["Throw Boulder- Damage"] = {
240027,
},
["Magatha ist in der Nähe"] = {
240030,
},
["Play Scene - Azsuna  Legion Ship"] = {
240031,
},
["Multi-Shot"] = {
240038,
},
["7.2 PVP Weekly Quest - Bonus Roll Loot - Arena (2v2)"] = {
240041,
},
["7.2 PVP Weekly Quest - Bonus Roll Prompt - Arena (2v2)"] = {
240042,
},
["Leyströmung"] = {
240043,
},
["Cosmetic Bone Shield"] = {
240046,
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
["~Turn Gold Light On~"] = {
240055,
},
["~Shadow Crash Lockout~"] = {
240067,
},
["Trigger Self and Summons 1"] = {
240068,
365884,
},
["Trigger Self and Summons 2"] = {
240069,
},
["Trigger Self and Summons 3"] = {
240070,
},
["Der Angesehene"] = {
240072,
},
["Sorgfältiger Schuss"] = {
240075,
},
["Trigger Self and Summons 4"] = {
240076,
},
["Trigger Self and Summons 5"] = {
240077,
397504,
},
["Trigger Self and Summons 6"] = {
240078,
391578,
},
["Trigger Self and Summons 7"] = {
240079,
},
["PattyMack - Test - Shoot"] = {
240080,
},
["Trigger Self and Summons 8"] = {
240082,
},
["Webstuhl der anmutigen Königin benutzen"] = {
240092,
},
["Der Verdammnisstein"] = {
240093,
240142,
},
["Sternengewebe und Schattenstoff herstellen"] = {
241430,
},
["Chaosvisionen"] = {
240104,
},
["~Leash~"] = {
240111,
},
["Play Scene - Highmountain Legion Ship"] = {
240118,
},
["Teufelsbombe werfen"] = {
240119,
},
["Champion freigeben"] = {
240122,
},
["Antaens Reaktion"] = {
240124,
},
["Irrwisch einfangen"] = {
240125,
},
["~Follower Join Party~"] = {
240128,
},
["Schattenbrandmal"] = {
297054,
319305,
},
["Staub"] = {
240139,
240140,
240141,
246032,
},
["Magni Conversation"] = {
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
["Magni Communication Crystal"] = {
240146,
},
["~Seamless Transfer to Broken Shore Scenario"] = {
240161,
240189,
},
["~Warm Up Transfer to Broken Shore Scenario"] = {
240162,
},
["Wunden heilen"] = {
325222,
372247,
392743,
},
["Trigger Self and Summons 10"] = {
240174,
},
["Colossus Smash"] = {
240184,
},
["Verdammnissteinüberladung"] = {
240185,
},
["Trigger Self and Summons 11"] = {
240187,
},
["Intimidating Shout"] = {
240190,
},
["Elunes Anmut"] = {
240192,
241002,
},
["Execute"] = {
240193,
},
["Hamstring"] = {
240196,
},
["Disengage"] = {
240197,
},
["Pummel"] = {
240198,
},
["Dämonenversklavten Geist beschwören"] = {
240201,
},
["Bladestorm"] = {
240203,
240204,
},
["Daumyr reiten"] = {
240211,
},
["Squelch Fel Reaver Warning Sound"] = {
240214,
},
["Loa Visual - Gold"] = {
240215,
},
["~Something's Fishy (HIDDEN)"] = {
240223,
},
["Hruls Behausung benutzen"] = {
240234,
},
["Play Scene: Village Intro"] = {
240239,
},
["Transformation: Roter Drache"] = {
240244,
},
["Aegwynn's Ward Visual"] = {
240255,
249136,
249161,
},
["~Sanctum Infiltrated Conversation"] = {
240260,
},
["Cosmetic Water Entrance"] = {
240261,
},
["Iceburg Scene Kill Credit"] = {
240267,
},
["Leichnam tragen"] = {
240286,
},
["Kill Credit - Ancient Pylon"] = {
240287,
250216,
},
["~Capture Owl Response"] = {
240290,
},
["~Stormheim 03 - Update"] = {
240296,
},
["~Raid: Gul'dan Outro"] = {
240316,
},
["Schwächende Seele"] = {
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
["Drachenmassaker"] = {
240318,
},
["Ensemble: Kampfplatte der Silbernen Hand"] = {
240328,
},
["~Titanic Anomaly Spawn"] = {
240330,
240351,
},
["General Trigger 4 to Self"] = {
240334,
},
["Tötet alle zusätzlichen Schläger der Naga"] = {
240336,
},
["General Trigger 5 to Self"] = {
240338,
},
["Starter Area Trigger"] = {
240341,
},
["Lower Area Trigger"] = {
240342,
},
["~Ping Mythic Eggs Controller"] = {
240343,
},
["Upper Area Trigger"] = {
240344,
},
["Hatch Red Mythic Egg"] = {
240345,
},
["Wegfliegen"] = {
240346,
242654,
347576,
420197,
},
["Warn Players of Hatching Eggs"] = {
240347,
},
["Kill Credit - Shield Power Crystal"] = {
240355,
},
["Hatch Mythic Red Murloc Tadpole"] = {
240360,
},
["Krabbe erschaffen"] = {
240362,
298684,
},
["Beschützt das Junge"] = {
240369,
240370,
},
["Kill Legionfall Cosmetic"] = {
240371,
240373,
},
["Weihwasser geben"] = {
240372,
},
["Erschaffung einer verstörenden Vision"] = {
240374,
},
["Erfolg abgeschlossen"] = {
240382,
355284,
},
["Firmamentsteinaura benutzen"] = {
240383,
},
["Arne's Test Pet Summon"] = {
240385,
},
["Celeaaura benutzen"] = {
240387,
},
["Learn Arne's Test Pet"] = {
240388,
},
["Herbeiwarpen"] = {
240389,
241767,
246888,
246896,
247214,
248891,
},
["Vrykulhorn"] = {
240391,
},
["Escort Trigger 01"] = {
240399,
},
["Funkelnd"] = {
240402,
287945,
},
["Generic Retrigger"] = {
240405,
},
["Escort Trigger 02"] = {
240409,
},
["Signaleinschlag"] = {
240425,
},
["Tehds Seelenstein"] = {
240426,
},
["Ankunft der Armee des Lichts"] = {
240434,
},
["Meeresfrüchtebuffet"] = {
240435,
},
["Monstrosität beschwören"] = {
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
1266486,
},
["Warn Players of Incoming Murloc Adds"] = {
240440,
},
["Bereit, zum Legionsschiff zu fliegen"] = {
240452,
240610,
},
["Berserkerstärkungseffekt, visuell"] = {
240461,
},
["Geschwindigkeitsstärkungseffekt, visuell"] = {
240462,
},
["Nahrungsstärkungszauber, visuell"] = {
240463,
},
["Flugpunkt lehren: Vindikaar"] = {
240469,
},
["Ei-Plodierer"] = {
240472,
240490,
243660,
},
["Flight Path: Exodar -> Broken Village"] = {
240474,
},
["~Launch Broken Shore Intro"] = {
240476,
},
["Blubberwasser"] = {
240480,
},
["Wasserrutsche benutzen"] = {
240482,
},
["Cosmetic - Archimonde Fel Orb State"] = {
240486,
},
["Wasserrutsche"] = {
240488,
},
["Ping Passing Villagers"] = {
240492,
},
["Ping Passing Villagers - 2"] = {
240493,
},
["Teufelsenergie verschlingen"] = {
240495,
},
["Zurück an den Absender"] = {
240496,
240499,
1270067,
1270068,
},
["Energie aufnehmen"] = {
240497,
250497,
252042,
261351,
261356,
261357,
261358,
},
["Ping Passing Villagers - 3"] = {
240500,
},
["Flight Path: Broken Village -> Exodar"] = {
240506,
},
["Wyrmzunge frei Haus"] = {
240507,
240520,
},
["Zunehmen"] = {
240526,
},
["Bingo!"] = {
240527,
240530,
240531,
240535,
240536,
240537,
240538,
},
["Abnehmen"] = {
240528,
},
["Mondlichtstrahl"] = {
240529,
},
["Megastrahl"] = {
240533,
},
["~Generic - Spawn Alpha (70%)~"] = {
240534,
},
["Manabomben erhalten"] = {
240541,
},
["Vernichter: Mal des Jägers"] = {
240542,
},
["Megastrahlexplosion"] = {
240544,
},
["Velens Schutzschild"] = {
240545,
},
["Kill Credit: \"Whispers of a Frightened World\""] = {
240546,
},
["Whispers of a Frightened World Push"] = {
240549,
},
["Magni Sholazar Conversation"] = {
240552,
},
["~Feet Aura for Ely~"] = {
240553,
},
["~North Barrens 4.x - DGK - Quest Caravan \"Crossroads Caravan Pickup\" - Hold Rifle (ELM)~"] = {
240565,
},
["Concussive Shot"] = {
240566,
},
["Kill Command"] = {
240567,
240568,
},
["Counter Shot"] = {
240569,
},
["Call Pet"] = {
240570,
},
["Freezing Trap"] = {
240571,
240572,
},
["Ärgernis"] = {
240584,
},
["Marken abgeben"] = {
240590,
240730,
240731,
240732,
240733,
240734,
320244,
},
["Ilyssia von den Wassern"] = {
240593,
},
["Ban-Lu Intro"] = {
240596,
},
["Unstable Portal State Visual"] = {
240600,
},
["Ins Innere des Shado-Pan-Klosters teleportieren"] = {
240602,
},
["Zur Mitte des Kommandoschiffs teleportieren"] = {
240603,
},
["Netherportal schließen"] = {
240605,
},
["Conversation: Player Arrives in Stormwind Throne Room"] = {
240612,
},
["Verärgerte Füße"] = {
240621,
},
["Ausstoß des Zorns"] = {
240624,
},
["Segen von Rezan"] = {
240625,
271726,
},
["Schlägerstampfen"] = {
240627,
},
["Schlägerbrüllen"] = {
240632,
},
["Teuflischer Regen"] = {
248326,
248332,
250554,
},
["7.2 Raid - Tomb of Sargeras - Push Loot - Boss 09"] = {
240639,
},
["Der Schatten der Sentinax"] = {
240640,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 01"] = {
240641,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 02"] = {
240643,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 03"] = {
240644,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 04"] = {
240645,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 05"] = {
240646,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 06"] = {
240647,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 07"] = {
240648,
},
["~Ping (20y Radius)~"] = {
240649,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 08"] = {
240650,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Loot - Boss 09"] = {
240651,
},
["~Expulsion of Anger - Small Missiles~"] = {
240654,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 01"] = {
240655,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 02"] = {
240656,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 03"] = {
240657,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 04"] = {
240658,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 05"] = {
240659,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 06"] = {
240660,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 07"] = {
240661,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 08"] = {
240662,
},
["7.2 Raid - Tomb of Sargeras - Bonus Roll Prompt - Boss 09"] = {
240663,
},
["Bomben nehmen"] = {
240664,
412247,
},
["~Expulsion of Anger - Big Missile~"] = {
240665,
},
["~Expulsion of Anger - Summon Sha~"] = {
240666,
},
["~Cancel Angry Feet Stacks~"] = {
240667,
},
["Kämpfer der Legionsrichter beschwören"] = {
240668,
},
["~Ping Summoner~"] = {
240669,
},
["Akule Flusshorn"] = {
240677,
},
["Wichtlus"] = {
240678,
},
["Hüterin Raynae"] = {
240679,
},
["Sha'leth"] = {
240680,
},
["Corbyn"] = {
240681,
},
["Ping Brute"] = {
240682,
},
["Brute Visuals"] = {
240683,
},
["~Footprint 1~"] = {
240684,
},
["7.2 Broken Shore - Buildings - Enable Command Center Buff for Player"] = {
240685,
},
["7.2 Broken Shore - Buildings - Enable Nether Disruptor Buff for Player"] = {
240686,
},
["Aegwynns Falle"] = {
240700,
240704,
240705,
240822,
240825,
},
["~Footprint 2~"] = {
240691,
},
["~Footprint 4~"] = {
240693,
},
["~Footprint 3~"] = {
240694,
},
["Zwiesprache mit dem Wasser"] = {
240695,
},
["~Bird Summoned Khadgar Conversation~"] = {
240699,
},
["~Dungeon Intro Convo~"] = {
240707,
},
["~Warn Players of Incoming Murlocs~"] = {
240724,
},
["Immunität gegen 'Aquäusausbruch'"] = {
240726,
},
["Verwandlungsbombe"] = {
418591,
418717,
},
["Tektonischer Furor"] = {
240740,
},
["Seelenmaschinenexplosion"] = {
240741,
},
["Lasttier"] = {
240743,
297181,
},
["~Dungeon Steps 3 Intro Convo~"] = {
240747,
},
["~Dungeon Maiev Steps Outro Convo~"] = {
240749,
},
["Kill Eredar"] = {
240762,
},
["Saat von Xoroth"] = {
240830,
240831,
},
["Warn Players of Incoming Naga"] = {
240765,
},
["Heiliger Hieb"] = {
240768,
},
["Warn Fixated Player"] = {
240771,
246440,
},
["Vernichter: Aufladen"] = {
240772,
},
["~Plant FeederBotanist RP~"] = {
240773,
240779,
240787,
},
["Vernichter: Entladen"] = {
240775,
241791,
},
["pattymack - test - Hunter - Aimed Shot"] = {
240776,
},
["xxOLD -Beast of Burden"] = {
240778,
},
["~Master Bu Finale~"] = {
240783,
240785,
},
["~Periodic Aura~"] = {
240788,
},
["~Cage Release Ping~"] = {
240791,
},
["Immunität gegen 'Entschlossener Angriff'"] = {
240792,
255483,
},
["~Assault Quest Started~"] = {
240795,
},
["Citadel -> Nexus Teleport"] = {
240796,
},
["Nexus -> Citadel Teleport"] = {
240797,
},
["~Stage 5 - Illidan's Arrival~"] = {
240805,
},
["~Stage 2 - Secure the Beach~"] = {
240807,
},
["~Stage 3 - Take Deliverance Point~"] = {
240808,
},
["~Stage 3 - Boss Start~"] = {
240809,
},
["~Stage 4 - Start~"] = {
240810,
},
["~Stage 4 - Maiev/Velen Arrive~"] = {
240811,
},
["~Stage 4 - Arganoth 1~"] = {
240812,
},
["~Stage 4 - Arganoth 2~"] = {
240813,
},
["~Stage 4 - Arganoth 50%~"] = {
240814,
},
["~Stage 4 - Arganoth Death~"] = {
240815,
},
["~Stage 4 - Arganoth Combat Start~"] = {
240816,
},
["~Stage 6 - Gate~"] = {
240817,
},
["Vernichter: Beschwören"] = {
240818,
241820,
241825,
249047,
},
["~Stage 7 - Arcane Bomb Intro~"] = {
240820,
},
["Verhinderung"] = {
240821,
},
["~Stage 7 - Raven Arrival~"] = {
240826,
},
["Odyns Hammer"] = {
240828,
240861,
},
["~Stage 8 - Mephistroth Start~"] = {
240833,
},
["~Stage 8 - Get Ready~"] = {
240835,
},
["~Stage 3 - Boss Dead~"] = {
240838,
},
["~Stage 3 - End~"] = {
240841,
},
["~Trollhändler anpingen"] = {
240844,
},
["~Trollhändler sehen"] = {
240845,
},
["Spritzer"] = {
335674,
},
["Vernichtungszone der Sentinax"] = {
240852,
240865,
},
["Meister Bu"] = {
240853,
},
["Wyrmtongue  RP"] = {
240859,
},
["~Imp Book RP~"] = {
240864,
240892,
240905,
},
["Faulige Mixtur"] = {
240868,
240869,
},
["Übergang vom Hafen von Sturmwind nach Boralus"] = {
240872,
240873,
240876,
240881,
269767,
293939,
293941,
},
["~Update Phase Shift and Interactions~"] = {
240879,
240882,
},
["Instabiler Katalysator"] = {
240880,
240883,
281514,
281515,
281516,
281517,
},
["Lichtsturz"] = {
240893,
240925,
241000,
},
["~Master Bu Snow~"] = {
240896,
},
["Erwacht!"] = {
259594,
},
["Vernichter: Stapel"] = {
240898,
},
["Velen Conversation 01"] = {
240899,
},
["Velen Conversation 02"] = {
240900,
},
["Velen Conversation 03"] = {
240901,
},
["~Gespräch mit Jakra'zet"] = {
240902,
},
["Vernichter: Stapel erhöhen"] = {
240904,
},
["Armageddonhagel"] = {
240916,
},
["~Lunar Ghost Trash Mount~"] = {
240917,
},
["~Umbra Ghost Trash Mount~"] = {
240918,
},
["Dämonischer Wuchs"] = {
240926,
240927,
},
["~Trail of Ban-Lu Quest Accept~"] = {
240929,
240930,
240931,
},
["~Kill Phase - Xylem's Tower~"] = {
240932,
},
["Blutschlag"] = {
240937,
240939,
},
["Cosmetic - Velen Phase Transition"] = {
240938,
},
["Master Bu Intro Kill Credit"] = {
240940,
},
["Geister offenbaren"] = {
240941,
},
["~Monk Finale Cinematic~"] = {
240942,
},
["~Dungeon Steps 3 Outro Convo~"] = {
240949,
},
["Cobra Shot"] = {
240950,
},
["'Gehärtete Schale' entfernen"] = {
240957,
},
["Andrew Test"] = {
240959,
},
["Conversation Test"] = {
240960,
370266,
370671,
},
["Start Event"] = {
240961,
},
["~Teleport nach der Bootsfahrt"] = {
240964,
},
["Schäumende Teufelsenergie"] = {
240965,
},
["Elektroport"] = {
240967,
},
["Schildaura"] = {
240968,
},
["Kill Self and Ping Shield"] = {
240975,
},
["Angesehen"] = {
240979,
},
["Verstärkte Zügel"] = {
240985,
241540,
},
["Würdige Champions"] = {
240986,
},
["Gut vorbereitet"] = {
240987,
},
["Schwer verstärkt"] = {
240989,
},
["~Domatrax Dissolve In~"] = {
241001,
},
["Sha freisetzen"] = {
241003,
241061,
},
["~In Bounds Checker~"] = {
241012,
},
["Legion 7.3 Patch Quest Launch"] = {
241013,
246048,
},
["Schattenpfeilhagel"] = {
241014,
243389,
253235,
253510,
},
["Tauren der Flussmähnen beschwören"] = {
241016,
241017,
},
["Seelenstärke der Schwarzen Klinge"] = {
241018,
},
["Nagaverwandlung"] = {
241022,
},
["Holy Precast Base"] = {
241026,
},
["Trostlosigkeit des Mondes"] = {
241027,
241028,
},
["~Carousel Ride Cheer - Stop~"] = {
241035,
},
["Trommel einsammeln"] = {
241046,
},
["Wildheit der Schwarzen Klinge"] = {
241047,
},
["Gerissenheit der Schwarzen Klinge"] = {
241050,
},
["Sternensperrfeuer"] = {
241058,
241060,
},
["~Release Sha - Summon Sha~"] = {
241063,
},
["Golden Retriever"] = {
241072,
},
["Grubenkreatur"] = {
241081,
},
["Illidans Flug"] = {
241089,
},
["Wildheit der Illidari"] = {
241090,
},
["Widerstandskraft der Illidari"] = {
241091,
},
["Mondschlag"] = {
241097,
241104,
},
["Glanz des Zirkels des Cenarius"] = {
241099,
},
["Wildheit des Zirkels des Cenarius"] = {
241100,
},
["Seelenstärke des Zirkels des Cenarius"] = {
241101,
},
["Anmut des Zirkels des Cenarius"] = {
241102,
},
["~Avatar Transition VO~"] = {
241103,
},
["Durchbohrende Harpune"] = {
241108,
241116,
271893,
},
["Band des Unsichtbaren Pfads"] = {
241110,
},
["Cosmetic Facing Channel"] = {
241112,
},
["Scharfsinn des Unsichtbaren Pfads"] = {
241114,
},
["Wildheit des Unsichtbaren Pfads"] = {
241115,
},
["Echo beschwören"] = {
241119,
},
["Intensität der Tirisgarde"] = {
241121,
},
["Instabilität der Tirisgarde"] = {
241124,
},
["Eiseskälte der Tirisgarde"] = {
241125,
},
["Portal zum Hochberg"] = {
241129,
},
["Standhaftigkeit des Verheerten Tempels"] = {
241131,
},
["Nebel des Verheerten Tempels"] = {
241134,
},
["Wildheit des Verheerten Tempels"] = {
241136,
},
["Portal nach Val'sharah"] = {
241139,
429286,
433025,
},
["Portal nach Sturmheim"] = {
241140,
417836,
},
["~Echo Trash~"] = {
241141,
},
["Portal nach Suramar"] = {
241142,
259125,
1234254,
},
["Licht der Silbernen Hand"] = {
241145,
},
["Bollwerk der Silbernen Hand"] = {
241146,
},
["Wildheit der Silbernen Hand"] = {
241147,
},
["Wille der Konklave"] = {
241148,
},
["Licht der Konklave"] = {
241149,
},
["Dunkelheit der Konklave"] = {
241150,
},
["Stille der Ungekrönten"] = {
241152,
},
["Draufgängertum der Ungekrönten"] = {
241153,
},
["Schatten der Ungekrönten"] = {
241154,
},
["Umbralzerstörung"] = {
241168,
424065,
},
["Lunarbombe"] = {
241171,
},
["Astraler Sprung"] = {
241174,
},
["Großes Spalten"] = {
303453,
},
["Griff des Grubenkönigs"] = {
241185,
241194,
},
["Erwählten des Lichts verstecken"] = {
241188,
},
["Teufelszone"] = {
241190,
},
["~Fade In~"] = {
241195,
},
["Audienz beim König"] = {
241199,
273061,
},
["Kraft des Irdenen Rings"] = {
241202,
},
["Macht des Irdenen Rings"] = {
241203,
},
["Echo des Irdenen Rings"] = {
241205,
},
["Daumyrs Verwandlung"] = {
241209,
},
["Pre-Finale Intro Conversation"] = {
241210,
},
["Horde herbeirufen"] = {
241211,
284196,
},
["Statische Kugel"] = {
241215,
265482,
303375,
},
["Play Scene: Exodar Arrives"] = {
241217,
},
["Machterfüllter Teufelsschlag"] = {
241242,
241244,
241250,
241255,
241256,
},
["Heimrufen"] = {
241236,
},
["Rache der Elune"] = {
241238,
},
["~Flag Garrison Dog Quest~"] = {
241239,
},
["Mgarglgargl"] = {
241240,
},
["Schwärme der Schwarzen Ernte"] = {
241252,
},
["Flammen der Schwarzen Ernte"] = {
241253,
},
["Zerrüttung der Schwarzen Ernte"] = {
241257,
},
["Einberufungsbonus"] = {
241260,
},
["Schockböe"] = {
241263,
241285,
},
["Waffen der Valarjar"] = {
241264,
},
["Rally Visual"] = {
241266,
},
["Schutz der Valarjar"] = {
241270,
},
["Champion: Der Große Akazamzarak"] = {
241277,
},
["Akazamzarak zum Schweigen bringen"] = {
241282,
241493,
},
["Akazamzarak sprechen lassen"] = {
241283,
},
["Naxxramas-Herausforderung"] = {
241296,
},
["Notfallplan"] = {
241302,
241303,
247966,
406869,
},
["Blitze schleudern"] = {
241306,
},
["Zeichen des Ersten"] = {
241318,
},
["~Set Daumyr to Phase~"] = {
241319,
},
["Essenz des Roten"] = {
241321,
241341,
241359,
241383,
241412,
},
["Luis' Test Spell"] = {
241322,
},
["Falsches Spalten"] = {
241323,
},
["Cosmetic Mini Lightning Storm"] = {
241327,
},
["Exterminators: Searchlight Visual"] = {
241328,
},
["Exterminators: Area Trigger Aura"] = {
241333,
},
["Dichotomie der Nacht"] = {
242600,
},
["~Cancel Tracking Aura~"] = {
241335,
},
["Vernichter: Warnung"] = {
241338,
},
["Ohrenbetäubendes Geheul"] = {
241347,
},
["~Quest Tracker~"] = {
241349,
},
["~Clear Quest Tracker~"] = {
241350,
},
["Cover Spell - Kill Credit"] = {
241352,
},
["Asrea teleportieren"] = {
241356,
},
["~Encounter End Bug~"] = {
241357,
},
["~Grand Fin-ale Achievement Aura~"] = {
241361,
},
["Unholde beschwören"] = {
241364,
},
["Hammer Placed VO"] = {
241365,
241366,
},
["Quälender Schlag"] = {
241385,
360284,
362711,
366629,
366631,
},
["Tears Placed VO"] = {
241368,
241370,
},
["Tidestone Placed VO"] = {
241372,
241373,
},
["All Pillars Placed VO"] = {
241376,
241378,
},
["Return To Aegwynn VO"] = {
241380,
},
["Naga Wing Intro VO"] = {
241386,
},
["Night Elf Wing VO"] = {
241388,
},
["Leben zu Tod"] = {
241389,
241391,
1258906,
},
["Stalactite swirly visual"] = {
241395,
},
["Sentinax Portal Visual"] = {
241397,
},
["Laser der Sentinax"] = {
241399,
241400,
241403,
241404,
241405,
241406,
241407,
},
["Teleport to"] = {
241402,
241410,
},
["Odyn Talking Head - Final Fight 04"] = {
241408,
},
["Dämonenbrut"] = {
241409,
251298,
},
["Wut des Ältesten"] = {
241415,
241416,
},
["Sentinax Portal Dissolve In"] = {
241418,
},
["Sentinax Portal Dissolve In: Boss"] = {
241419,
},
["Tiefloc"] = {
241420,
},
["Brennender Speer"] = {
241422,
},
["Golganneths Gezeitenstein"] = {
241423,
},
["Kill all Active Murlocs"] = {
241425,
},
["Nether Disruptor Dissolve In"] = {
241426,
},
["Segen der Erdenmutter"] = {
241427,
241428,
},
["Phase 02: Die brennenden Horden"] = {
241435,
},
["Schallstoßschlag"] = {
241436,
},
["Phase 01: Der Marsch der Teufelswache"] = {
241437,
},
["Velen Escort 1"] = {
241443,
},
["~Permanent Feign Death (Frozen)~"] = {
241444,
},
["Segen von Eyir"] = {
241450,
241451,
},
["Auf nach Argus!"] = {
243785,
},
["Haltung annehmen"] = {
241457,
474053,
},
["Arkanermächtigung"] = {
241460,
241462,
},
["Unstable Nether Portal Activated"] = {
241467,
},
["Teufelsfeuerbrocken"] = {
241473,
241477,
},
["Tiefer Riss"] = {
241474,
},
["Dampfelementar"] = {
241478,
},
["7.2 Broken Shore - Buildings - Activation Buff - Nether Disruptor - Seal Your Fate - Day 2 - Trackin"] = {
241482,
},
["Rückkehr nach Acherus"] = {
241483,
},
["Den großen Stylecheck beginnen"] = {
241487,
},
["Brimstone Infernal Spawn Aura"] = {
241488,
},
["7.2 Broken Shore - Buildings - Activation Buff - Nether Disruptor - Seal Your Fate - Day 3 - Trackin"] = {
241489,
},
["7.2 Broken Shore - Buildings - Activation Buff - Nether Disruptor - Seal Your Fate - Day 1 - Trackin"] = {
241490,
},
["Teufelssturmriss"] = {
241499,
241500,
},
["Haftendes Fragment"] = {
241510,
},
["Ring anstecken"] = {
241519,
},
["Frenzy Check"] = {
241520,
},
["Crystal Spike Check"] = {
241522,
},
["Objective Complete: Lady Katherine's Court"] = {
241525,
},
["Nach Tol Dagor teleportieren"] = {
241526,
},
["Den Himmel nehmt Ihr mir nicht"] = {
241539,
241541,
},
["Norgabbons Totem"] = {
241542,
241553,
},
["Leerenpfeil"] = {
306756,
306861,
},
["Holy Dissolve Out"] = {
241547,
245626,
},
["Flight Path: Exodar -> Darkfall Ridge"] = {
241548,
},
["Flight Path: Darkfall Ridge -> Exodar"] = {
241550,
},
["Ruf des Nethers"] = {
241551,
},
["Hatch Blue Mythic Egg"] = {
241558,
},
["Hatch Green Mythic Eggs"] = {
241559,
},
["Hatch Mythic Blue Murloc Tadpole"] = {
241562,
},
["Hatch Mythic Green Murloc Tadpole"] = {
241563,
},
["Uraltes Wissen aufnehmen"] = {
241575,
245143,
245144,
245145,
245146,
},
["Player Detected"] = {
241571,
247177,
247178,
},
["Aufdeckung durch Suchscheinwerfer"] = {
241572,
},
["Triefnass"] = {
241573,
241574,
},
["Spiritueller Quell"] = {
241576,
241577,
},
["Summon Wave 1"] = {
241578,
},
["Spießrutenlauf zurücksetzen"] = {
241579,
},
["Start Wave 2"] = {
241580,
},
["Summon Krokul 1"] = {
241581,
},
["Start Wave 3"] = {
241582,
},
["Start Wave 4"] = {
241583,
},
["Summon Void Broken 1"] = {
241584,
},
["Summon Wave 4"] = {
241585,
},
["Spießrutenlauf abgeschlossen"] = {
241586,
},
["Tobsuchtsanfall"] = {
241590,
241591,
241592,
248330,
260333,
260334,
328910,
328929,
355432,
1214254,
1225227,
1259020,
1276165,
},
["Bleifüße"] = {
241595,
},
["Uninteractible Check"] = {
241596,
},
["Sickly Fixate"] = {
241600,
},
["Ping Cultist"] = {
241601,
241602,
},
["Cosmetic - Velen's Staff"] = {
241605,
},
["Sengende Präsenz"] = {
251801,
},
["Summon Wave 2"] = {
241614,
},
["Summon Krokul 2"] = {
241615,
},
["Summon Krokul 3"] = {
241616,
},
["Summon Void Broken 2"] = {
241617,
},
["Summon Wave 3"] = {
241618,
},
["Velen Channel 1"] = {
241621,
},
["Velen Channel 2"] = {
241628,
},
["Velen Channel 3"] = {
241630,
},
["Velen Channel 4"] = {
241631,
},
["Dichtes Wasser"] = {
241637,
},
["Signalfeuer beschwören"] = {
241647,
248612,
},
["Soul Portal Spawn"] = {
241648,
},
["Traumvortex"] = {
241649,
},
["Azsuna Scenario Commander Defeated Credit"] = {
241650,
},
["Val'sharah Scenario Commander Defeated Credit"] = {
241651,
},
["Highmountain Scenario Commander Defeated Credit"] = {
241652,
},
["Stormheim Scenario Commander Defeated Credit"] = {
241653,
},
["Glyphe 'Schattensukkubus'"] = {
241658,
},
["Portal zu Alturus' Sanktum"] = {
241659,
},
["Portal nach Karazhan"] = {
241660,
},
["Brut von Senegos"] = {
241670,
241684,
},
["Alturus Credit"] = {
241692,
},
["Schutz des Hofstaats"] = {
241695,
},
["Event Start"] = {
241696,
},
["Arkane Rückkopplung"] = {
241711,
},
["Spontaneous Fragmentation Fixate"] = {
241713,
241727,
},
["Tri-Disc of Frost - Cosmetic"] = {
241715,
},
["PTR Flying Cheat"] = {
241726,
},
["Lasan & Mayla Stage 5 Escort Conversation pt 2"] = {
241730,
},
["Heroic Trigger Mistress Speaking to Naga"] = {
241736,
},
["Harjatan Introduction Conversation"] = {
241744,
},
["Trigger Mistress Speaking on Harjatan Death"] = {
241745,
},
["Dresanoth versteckt sich"] = {
241747,
241777,
},
["Mondschwingeneule"] = {
241754,
},
["Holy Fade In (Spawn)"] = {
241756,
},
["Exterminator Brute Spawn"] = {
241757,
},
["Flugroute zur Verheerten Küste"] = {
241761,
},
["Jadekugel"] = {
241762,
241770,
},
["Unnatürliches Geheul"] = {
241772,
251341,
},
["Lanze der Valkyra"] = {
241779,
241783,
241800,
241802,
},
["Alleria beschwören"] = {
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
["Post Gauntlet RP"] = {
241789,
},
["Ping Clones"] = {
241805,
312135,
},
["[DNT] Nazmir Trail Beacon Visual"] = {
241806,
},
["Leerenriss beschwören"] = {
241812,
},
["Geist des Wolfsfalken"] = {
241813,
},
["Wolfhawk Finale Visual"] = {
241814,
241816,
},
["Dresanoth Appearance"] = {
241815,
},
["Mephistroth Dissolve In"] = {
241817,
},
["Step 3 Conversation"] = {
241818,
},
["Step 5 Conversation"] = {
241819,
},
["Console Scene Active"] = {
241823,
},
["Talanjis Führung"] = {
241824,
241827,
242590,
},
["Talanji eskortieren"] = {
241830,
241832,
257091,
},
["Roben vor dem Wettbewerb"] = {
241834,
},
["Celumbras Sternenlicht"] = {
241835,
},
["Celumbras Schatten"] = {
241836,
},
["Valkyra Aspirant Spawn"] = {
241839,
},
["Auf der Bühne"] = {
241844,
243100,
243530,
},
["Valkyra"] = {
241847,
},
["Zur Bühne links teleportieren"] = {
241848,
},
["Valkyra Aspirant Leave"] = {
241850,
},
["Zur Bühne rechts teleportieren"] = {
241865,
},
["Knochenkracher"] = {
241867,
},
["Abstimmen: Kandidat A"] = {
241868,
},
["Abstimmen: Kandidat B"] = {
241870,
},
["Eiserner Huf"] = {
241882,
241883,
258801,
},
["Flüsternde Leere"] = {
241884,
},
["Abstimmen!"] = {
241886,
},
["Chaoshorn"] = {
241890,
},
["Chaosross"] = {
241891,
},
["Schamane der Flussmähnen"] = {
241895,
},
["Machtdemonstration"] = {
241898,
241899,
241906,
241908,
339818,
339825,
385842,
385843,
},
["Shadowsoul Warning Visual"] = {
241905,
},
["Auge der Kirin Tor"] = {
241910,
},
["Auswahlkreis: Links"] = {
241912,
},
["Auswahlkreis: Rechts"] = {
241913,
},
["Dummy - Hanging Broken"] = {
241916,
},
["Nexus -> Eonar"] = {
241922,
},
["Eonar -> Nexus"] = {
241923,
},
["Owen Test Aura"] = {
241926,
},
["Wächterin"] = {
241927,
241929,
241930,
},
["Battle for Azsuna Complete"] = {
241938,
},
["Eier injizieren"] = {
241939,
241940,
},
["Brutlingexplosion"] = {
241941,
241944,
},
["Engineer -> Shivan"] = {
241948,
},
["Shivan -> Engineer"] = {
241949,
},
["Riese erwacht!"] = {
241957,
},
["Arcane Visual"] = {
241967,
275470,
275472,
275475,
},
["Antigravitation"] = {
241971,
1226703,
},
["Teufelskanone"] = {
241974,
241975,
241977,
},
["~Herausforderer - Aufräumen"] = {
241976,
},
["Maschinen auf volle Kraft"] = {
241978,
},
["Sprengladung detonieren"] = {
241984,
},
["Transportdiskus"] = {
241993,
},
["7.2 Broken Shore - Buildings - Activation Buff - Mage Tower - Knowledgeable - On Loot Effect"] = {
241995,
},
["7.2 Broken Shore - Buildings - Activation Buff - Mage Tower - Knowledgeable - On Loot Create Item"] = {
241996,
},
["Teleport Players to TK Arcatraz"] = {
241998,
},
["Teleport Players to Argus Vindicaar"] = {
241999,
254282,
},
["Item - Death Knight T20 Blood 2P Bonus"] = {
242001,
},
["Unsterblicher Chistoß"] = {
242007,
242011,
},
["Item - Death Knight T20 Blood 4P Bonus"] = {
242009,
},
["Grabwärter"] = {
242010,
},
["Kill Phase - Outcast"] = {
242020,
243155,
},
["In krampfendes Ei verwandeln"] = {
242027,
},
["In triefendes Ei verwandeln"] = {
242030,
},
["In kränkliches Ei verwandeln"] = {
242031,
},
["Steinstarren"] = {
242038,
242042,
},
["Aura des krampfenden Eis"] = {
242039,
},
["Aura des triefenden Eis"] = {
242040,
},
["Aura des kränkliches Eis"] = {
242041,
},
["Credit - Jarl Velbrand"] = {
242045,
},
["Player Taxi"] = {
242053,
},
["Runenermächtigt"] = {
242057,
},
["Item - Death Knight T20 Frost 2P Bonus"] = {
242058,
},
["Demon Bloodhound Master Search"] = {
242059,
},
["Fel Blood - Steam Effect"] = {
242060,
},
["Item - Death Knight T20 Frost 4P Bonus"] = {
242063,
},
["Item - Death Knight T20 Unholy 2P Bonus"] = {
242064,
},
["Cosmetic - Shadow Portal"] = {
242067,
},
["Chaosblick"] = {
242077,
},
["Geistereulengestalt"] = {
242070,
242072,
242105,
242110,
},
["Fel Bat Flight - Intro"] = {
242079,
},
["Fel Bat Flight - Outro"] = {
242080,
},
["Oro's Overlook 7.2: Event Start"] = {
242082,
},
["NPC Taxi Effect"] = {
242083,
},
["Linker Kandidat"] = {
242086,
},
["Rechter Kandidat"] = {
242087,
},
["Laser State"] = {
242089,
},
["Zur Mitte der Bühne teleportieren"] = {
242091,
},
["~Aegis Safety Clear~"] = {
242097,
},
["Scenario End"] = {
242101,
},
["Verdammnisfeuerschlag"] = {
242102,
},
["Luis - Test 01"] = {
242104,
},
["Luis' Test Spell - Eyes"] = {
242106,
},
["Titelkarte"] = {
242127,
},
["Verteidigerstein nehmen"] = {
242143,
},
["Legion Ship Visual"] = {
242144,
242333,
},
["Erster Platz"] = {
242146,
},
["Zweiter Platz"] = {
242147,
},
["Dritter Platz"] = {
242148,
},
["Trostpreis"] = {
242149,
},
["~Daglop Ride Vehicle~"] = {
242163,
},
["Spawn Ambush"] = {
242169,
},
["Weltquests der Verheerten Küste"] = {
242180,
},
["Cenarius Fel Centrum Conversation"] = {
242198,
},
["Naturinfusion"] = {
242199,
},
["Cenarius Taunt Legion Conversation"] = {
242200,
},
["Höllenhaut"] = {
242209,
},
["Item - Death Knight T20 Unholy 4P Bonus"] = {
242225,
},
["Item - Demon Hunter T20 Havoc 2P Bonus"] = {
242226,
},
["Item - Demon Hunter T20 Havoc 4P Bonus"] = {
242227,
},
["Item - Demon Hunter T20 Vengeance 2P Bonus"] = {
242228,
},
["Item - Demon Hunter T20 Vengeance 4P Bonus"] = {
242229,
},
["Siegel der Vielseitigkeit"] = {
255089,
},
["Item - Druid T20 Balance 2P Bonus"] = {
242231,
},
["Item - Druid T20 Balance 4P Bonus"] = {
242233,
},
["Item - Druid T20 Feral 2P Bonus"] = {
242234,
},
["Item - Druid T20 Feral 4P Bonus"] = {
242235,
},
["Item - Druid T20 Guardian 2P Bonus"] = {
242236,
},
["Item - Druid T20 Guardian 4P Bonus"] = {
242237,
},
["Item - Druid T20 Restoration 2P Bonus"] = {
242238,
},
["Item - Hunter T20 Beast Mastery 2P Bonus"] = {
242239,
},
["Item - Hunter T20 Beast Mastery 4P Bonus"] = {
242240,
},
["Item - Hunter T20 Marksmanship 4P Bonus"] = {
242241,
242242,
},
["Gezielt kritisch"] = {
242243,
},
["Item - Hunter T20 Survival 2P Bonus"] = {
242244,
},
["Item - Hunter T20 Survival 4P Bonus"] = {
242245,
},
["~Item - Mage T20 Arcane 2P Bonus~"] = {
242246,
},
["Item - Mage T20 Arcane 2P Bonus"] = {
242248,
},
["Item - Mage T20 Fire 2P Bonus"] = {
242249,
},
["Item - Mage T20 Fire 4P Bonus"] = {
242250,
},
["Item - Mage T20 Frost 2P Bonus"] = {
242252,
},
["Item - Mage T20 Frost 4P Bonus"] = {
242254,
},
["Item - Monk T20 Brewmaster 2P Bonus"] = {
242255,
},
["Item - Monk T20 Brewmaster 4P Bonus"] = {
242256,
},
["Item - Monk T20 Mistweaver 2P Bonus"] = {
242257,
},
["Item - Monk T20 Mistweaver 4P Bonus"] = {
242258,
},
["Item - Monk T20 Windwalker 2P Bonus"] = {
242259,
},
["Item - Monk T20 Windwalker 4P Bonus"] = {
242260,
},
["Item - Paladin T20 Holy 2P Bonus"] = {
242261,
},
["Item - Paladin T20 Holy 4P Bonus"] = {
242262,
},
["Item - Paladin T20 Protection 2P Bonus"] = {
242263,
},
["Item - Paladin T20 Protection 4P Bonus"] = {
242264,
},
["Item - Paladin T20 Retribution 2P Bonus"] = {
242266,
},
["Item - Paladin T20 Retribution 4P Bonus"] = {
242267,
},
["Item - Priest T20 Discipline 2P Bonus"] = {
242268,
},
["Item - Priest T20 Discipline 4P Bonus"] = {
242269,
},
["Item - Priest T20 Holy 2P Bonus"] = {
242270,
},
["Item - Priest T20 Holy 4P Bonus"] = {
242271,
},
["Item - Priest T20 Shadow 2P Bonus"] = {
242272,
},
["Item - Priest T20 Shadow 4P Bonus"] = {
242273,
},
["Item - Rogue T20 Assassination 4P Bonus"] = {
242274,
},
["Item - Rogue T20 Assassination 2P Bonus"] = {
242275,
},
["Item - Rogue T20 Outlaw 2P Bonus"] = {
242276,
},
["Item - Rogue T20 Outlaw 4P Bonus"] = {
242278,
},
["Item - Rogue T20 Subtlety 2P Bonus"] = {
242279,
},
["Item - Rogue T20 Subtlety 4P Bonus"] = {
242280,
},
["Item - Shaman T20 Elemental 2P Bonus"] = {
242281,
},
["Item - Shaman T20 Elemental 4P Bonus"] = {
242282,
},
["Item - Shaman T20 Enhancement 2P Bonus"] = {
242283,
},
["Item - Shaman T20 Enhancement 4P Bonus"] = {
242285,
},
["Krachender Blitz"] = {
242286,
},
["Item - Shaman T20 Restoration 2P Bonus"] = {
242287,
},
["Item - Shaman T20 Restoration 4P Bonus"] = {
242288,
},
["Item - Warlock T20 Affliction 2P Bonus"] = {
242290,
},
["Item - Warlock T20 Affliction 4P Bonus"] = {
242291,
},
["Item - Warlock T20 Demonology 2P Bonus"] = {
242293,
},
["Item - Warlock T20 Demonology 4P Bonus"] = {
242294,
},
["Item - Warlock T20 Destruction 2P Bonus"] = {
242295,
},
["Item - Warlock T20 Destruction 4P Bonus"] = {
242296,
},
["~Item - Warrior T20 Arms 4P Bonus"] = {
242297,
},
["~Item - Warrior T20 Arms 2P Bonus"] = {
242298,
},
["Item - Warrior T20 Fury 2P Bonus"] = {
242299,
},
["Wutdurst"] = {
242300,
},
["Item - Warrior T20 Fury 4P Bonus"] = {
242301,
},
["Item - Warrior T20 Protection 2P Bonus"] = {
242302,
},
["Schutzwut"] = {
242303,
},
["Exodargerätsattrappe aktivieren"] = {
242310,
},
["Item - Druid T20 Restoration 4P Bonus"] = {
242313,
},
["Schrecklicher Ansturm"] = {
242326,
242328,
242329,
242330,
},
["Creature - Acceleration"] = {
242331,
242332,
},
["Backup Kill Credit"] = {
242341,
377977,
},
["Lodernde Teilung"] = {
242358,
},
["[DNT] General Trigger 1"] = {
242361,
},
["[DNT] General Trigger 10"] = {
242362,
},
["[DNT] General Trigger 15"] = {
242363,
},
["[DNT] General Trigger 25"] = {
242364,
},
["Earthmother Totems Visual"] = {
242369,
},
["Cosmetic Tornado"] = {
242371,
},
["Torando Flight - Intro"] = {
242372,
},
["Item - Warrior T20 Protection 4P Bonus"] = {
242373,
},
["Thunderaan Talking Head - Intro"] = {
242374,
},
["Kil'jaeden Take Off Sound"] = {
242377,
},
["Highmountain Scene Visual"] = {
242380,
},
["Cosmetic - Void Shader"] = {
242383,
281446,
},
["Schattenphase"] = {
242392,
},
["Flammenbarriere"] = {
426990,
467655,
467657,
},
["Leerenerschöpfung"] = {
242397,
},
["Brawl Quest Marker"] = {
242399,
},
["Expel Shadows Ended Convo"] = {
242456,
},
["Expel Shadows Started Convo 01"] = {
242457,
},
["Schatten verströmen"] = {
242475,
},
["Teufelsblütenöl"] = {
242477,
},
["Overspark Talking Head"] = {
242483,
242484,
},
["Vergiftender Stoß"] = {
257436,
},
["Bestätigung"] = {
242522,
310190,
311572,
313504,
313505,
372077,
372094,
},
["Schrecken aus der Tiefe"] = {
251526,
270625,
275621,
279897,
279901,
1233592,
1234397,
},
["Welpen retten"] = {
242529,
},
["[DNT] General Trigger 30"] = {
242531,
},
["[DNT] General Trigger 35"] = {
242532,
},
["Endloser Hunger"] = {
287664,
287665,
287668,
287669,
287674,
297294,
362581,
362582,
},
["[DNT] General Trigger 40"] = {
242537,
},
["Horde Flag Glow Visual"] = {
242539,
},
["Solarinfusion"] = {
305930,
},
["Fel-touched Herb Cosmetic"] = {
242546,
},
["Leerentribut"] = {
242547,
},
["Rechtschaffener Donner"] = {
242548,
},
["Teufelsfokus"] = {
1215355,
1215360,
1215387,
1215388,
},
["Blutgefängnis"] = {
242552,
},
["Bodenziele aufstellen"] = {
242559,
242787,
},
["Alliance Flag Glow Visual"] = {
242562,
},
["[DNT] General Trigger 50"] = {
242567,
},
["Kill Credit - Examine Crystal"] = {
242579,
},
["Dämonenflucht"] = {
252309,
},
["Sprechende Köpfe von Arkhaan"] = {
242596,
},
["Fragment der Kraft"] = {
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
["Bollwerk der Anmut"] = {
242618,
},
["Sickly Fixate Hidden Aura"] = {
242631,
},
["Stolen Warriors Visible"] = {
242634,
},
["Stärke des Willens"] = {
242642,
},
["Überwältigende Qual"] = {
242641,
},
["Tröpfeln"] = {
242652,
},
["Raus"] = {
242656,
},
["Last Call Aura"] = {
242657,
242658,
},
["Zur Arenamitte teleportieren"] = {
242659,
},
["Verblassende Seelen"] = {
242661,
},
["Vollschleimen"] = {
242664,
242665,
242671,
242672,
242678,
},
["Ring der Ehre"] = {
242667,
},
["Cosmetic - Memory Crystal State"] = {
242681,
},
["Summon Talanji's Ride (DNT)"] = {
242682,
},
["Reverse Cast Ride Seat 1 (Talanji)"] = {
242683,
},
["Manifestation bannen"] = {
255460,
},
["Leereneffusion"] = {
242691,
242692,
},
["Gedankenschnitt"] = {
282384,
302979,
},
["[DNT] General Trigger 55"] = {
242706,
},
["Geflüster des Schattens"] = {
242707,
},
["Finsteres Starren"] = {
242708,
242709,
242713,
},
["Beschwörung von Arkhaan"] = {
242716,
},
["Beschwörung von Alleria"] = {
242718,
},
["Cover Spell - Arkhaan's Plan"] = {
242719,
},
["Rasche Verstärkung"] = {
242722,
},
["Stoßtrupps"] = {
242725,
242731,
242732,
242736,
242737,
242738,
},
["König Anduin"] = {
242726,
},
["Krallenschlitzer"] = {
242735,
263144,
271873,
386107,
450451,
455305,
},
["In Brand gesetzt"] = {
242745,
},
["Zielort: Oberfläche von Argus"] = {
242746,
244805,
},
["Schultern entfernen"] = {
242748,
},
["Helm entfernen"] = {
242749,
353385,
},
["Schild entfernen"] = {
242750,
},
["Schläger der Teufelswache"] = {
242751,
242752,
242753,
},
["Großer Schild des Rächers"] = {
242754,
},
["Spawn Cosmetic"] = {
242755,
253695,
253756,
275412,
420106,
},
["Schwerfälliges Schmettern"] = {
357108,
429108,
429180,
},
["Beschützer des Irdenen Rings"] = {
242761,
242762,
242763,
},
["Rabenholdtassassinen"] = {
242764,
242765,
242766,
},
["Üble Wurzeln"] = {
242779,
},
["Wave 1 Event"] = {
242773,
},
["Wave 2 Event"] = {
242774,
},
["Wave 3 Event"] = {
242775,
},
["Vermummter Priester"] = {
242776,
242777,
242778,
},
["Kreuzfahrer der Silbernen Hand"] = {
242781,
242782,
242783,
},
["Zielort: Eredath"] = {
242784,
244809,
},
["Meister der Ruhe"] = {
242789,
242790,
242791,
},
["Wächter der Kirin Tor"] = {
242793,
242794,
242795,
},
["Jägerinnen der Nachtgeborenen"] = {
242802,
242803,
242804,
},
["Illusion: Dämonische Tyrannei"] = {
242835,
},
["Wächter des Hains der Träume"] = {
242807,
242809,
242810,
},
["Zielort: Weltenkern"] = {
242808,
244810,
},
["Quest Accept Conversation"] = {
242814,
},
["Eintausend Hiebe"] = {
242815,
242816,
},
["Frosthäscher der Schwarzen Klinge"] = {
242817,
242819,
242820,
},
["Escort Conversation 1"] = {
242818,
},
["Escort Conversation 2"] = {
242821,
},
["Escort Conversation 3"] = {
242822,
},
["Fatales Hauen"] = {
242828,
},
["Ping Alleria"] = {
242829,
},
["Marsch des Raben"] = {
242843,
242844,
},
["Leerenermächtigt"] = {
242846,
424259,
},
["Battle for Highmountain Complete"] = {
242849,
},
["Battle for Val'sharah Complete"] = {
242850,
},
["Leerenwahnsinnig"] = {
242853,
},
["Credit - Torvald Killed"] = {
242865,
},
["Kurieren"] = {
242870,
},
["Criteria Complete Conversation"] = {
242871,
243541,
246939,
},
["Sentinax Cooldown"] = {
242872,
},
["Blutfontäne"] = {
242877,
},
["AI Test - Ability Test"] = {
242888,
},
["Kil'jaden Intro Conversation"] = {
242902,
},
["Bogenzorn"] = {
242903,
},
["Infernal Cosmetics"] = {
242907,
},
["Drumsticks"] = {
242908,
},
["Versengender Strahl"] = {
242918,
454861,
},
["Hazards: Storm Visual"] = {
242919,
248407,
},
["Virulenter Dolchfächer"] = {
242926,
},
["Mikrofon"] = {
242932,
},
["Verkleidet"] = {
242933,
276773,
293965,
294042,
294047,
308079,
349098,
373785,
413258,
1218508,
},
["Update Phase Shift (Self) and Zone Aura (Self)"] = {
242941,
},
["Murlocmeute"] = {
242945,
242946,
},
["Kanrethad Power Bar"] = {
242947,
},
["Kanrethad Energize Aura"] = {
242948,
242949,
},
["Holy Beam Visual"] = {
242959,
},
["PvP Brawl Quest"] = {
242961,
243673,
},
["Eins mit der Leere"] = {
242962,
242963,
},
["7.2 Raid World Boss Bonus Roll"] = {
242965,
242966,
242967,
242968,
},
["7.2 Raid World Boss - Bonus Roll Prompt"] = {
242969,
242970,
242971,
242972,
},
["Teufelssturmblitzschlag"] = {
242974,
242979,
},
["Untertasse entfernt"] = {
242976,
242977,
},
["Blutverflucht"] = {
242988,
},
["Dark Solitude Safety Clear"] = {
242991,
},
["Fäulnisnebel"] = {
243004,
},
["Bau abschließen"] = {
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
243343,
},
["Allerias Umarmung"] = {
243019,
243020,
245314,
253055,
253056,
253057,
},
["Locus Walker Convo 1"] = {
243026,
},
["[DNT] Spawn Holograms"] = {
243030,
},
["Locus Walker Convo 2"] = {
243031,
},
["Locus Walker Convo 3"] = {
243032,
},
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
["Portal Trigger 02 (Red)"] = {
243137,
},
["Fröhliche Füße"] = {
243138,
246050,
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
["Odyn"] = {
243199,
},
["Zauberschutz der Legionsrichter"] = {
243202,
},
["Shadow Dome State"] = {
243207,
},
["Gestohlener Feger"] = {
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
["Beförderung - Spieler hat Gegner getötet"] = {
243225,
},
["Beförderung"] = {
243226,
439403,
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
["Kill Credit - Activate Drop Pod"] = {
243239,
},
["Eine schlüpfrige Romantiksaga"] = {
243244,
},
["Fesche Augenklappe"] = {
243247,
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
320929,
},
["Velens Licht"] = {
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
},
["Beam Conflict State"] = {
243291,
},
["Teufelsschnitter"] = {
243292,
243295,
243296,
243297,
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
["Bony Xuk Backup DNT"] = {
243318,
},
["Waffe schärfen"] = {
243322,
333484,
369521,
},
["Brauner Kampfbär"] = {
243323,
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
["Ping Player Aura - 10 seconds DNT"] = {
243368,
},
["Larry Test, Lightbloom"] = {
243372,
},
["Leerenspurt"] = {
243392,
276779,
276780,
},
["Summon Nethershard Mass"] = {
243403,
},
["Terrorhornjungtier beschwören"] = {
243426,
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
["Shrieking Hellbat Non-Target Aura"] = {
243504,
},
["Präsenz der Leere"] = {
243508,
431239,
434208,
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
["Quell des Lichts"] = {
243532,
},
["In die Leere blicken"] = {
243535,
},
["Schwarze Qirajikriegsdrohne erlernen"] = {
243538,
},
["Zum Schattenwachenvorstoß teleportieren"] = {
243543,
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
["Willkommen in Zuldazar"] = {
243620,
273059,
},
["Klagender Griff"] = {
243626,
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
441949,
},
["Seele ausmerzen"] = {
243653,
},
["VPP Glide Mount Test"] = {
243676,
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
343509,
343521,
345832,
},
["Schneeblind"] = {
243724,
374658,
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
["Teufelsvulkanbombe"] = {
243796,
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
347528,
353787,
353832,
353833,
353834,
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
["Seelenflimmern"] = {
243844,
243845,
},
["~Terrorhorntraining - Teleport beim Verlassen des Fahrzeugs"] = {
243848,
245697,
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
356884,
},
["Zum Wyrmruhtempel teleportieren"] = {
243918,
247195,
247992,
},
["Pterrordax"] = {
262818,
1266370,
},
["Fluch der gebundenen Seele"] = {
243924,
},
["Durchgebrannt!"] = {
243926,
},
["Kontrollaura"] = {
243957,
},
["In Schlaf versetzt"] = {
243958,
},
["Distance Check"] = {
243959,
},
["Allein in der Dunkelheit"] = {
244326,
336201,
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
["Kill Credit: Moonkin Dance Instructor"] = {
243985,
},
["Kill Credit: Moonkin Moonfire Instructor"] = {
243986,
},
["Kill Credit: Moonkin Naptime Instructor"] = {
243987,
},
["Enthauptet"] = {
243993,
},
["Calmed State"] = {
243995,
},
["Dunkle Eruption"] = {
296753,
},
["Markieren..."] = {
244009,
},
["Nottlich beschwören"] = {
244010,
283398,
},
["Violette Tanzstäbe"] = {
246218,
},
["Portal: Xoroth"] = {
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
["Eruptierende Dunkelheit"] = {
314777,
},
["Leerenfürstbegleiter beschwören"] = {
244022,
253698,
},
["Kommandoschiffbombardement"] = {
244031,
},
["Flammenschnitt"] = {
244208,
},
["Nickerchenmeister"] = {
244036,
},
["[DNT] General Trigger 16"] = {
244039,
},
["Markierte Beute"] = {
244522,
257156,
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
["Seelenberührt"] = {
244053,
251444,
},
["Schattenberührt"] = {
284556,
453619,
},
["Verderbnis entzünden"] = {
244471,
},
["Trostloser Blick"] = {
244064,
244441,
244768,
},
["Wahnsinn des Verräters"] = {
244067,
},
["Last der Dunkelheit"] = {
244069,
244071,
244679,
254429,
254444,
340691,
},
["Geschmolzene Berührung"] = {
244072,
244084,
244086,
244095,
249119,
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
244159,
},
["~Terrorhorntraining - Kurs zurücksetzen"] = {
244117,
},
["Tyrandes Andenken"] = {
244120,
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
244730,
248539,
254510,
254511,
257941,
},
["Verschlingende Detonation"] = {
251366,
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
248537,
254514,
254515,
257942,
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
["Targeting Prox Dummy"] = {
244173,
244181,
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
["Nekropole - Bwu'ja beschwören"] = {
244201,
},
["Beruhigende Lilienknospe"] = {
244203,
251122,
},
["~Clearing Scene~"] = {
244285,
},
["Unverwüstlich"] = {
244293,
},
["Velen Escort 2"] = {
244295,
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
["Despawn All"] = {
244382,
262561,
272567,
276080,
283351,
},
["Stechende Dornenranken"] = {
244384,
},
["Gebietsauslöser erschaffen"] = {
244385,
},
["Psychische Narben"] = {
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
246360,
246368,
246369,
454868,
},
["Dezimierung"] = {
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
257976,
257977,
},
["Umbralverschiebung"] = {
247576,
274665,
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
["Entzündet"] = {
248815,
413488,
},
["Weggeschickt"] = {
244474,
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
1251533,
1251534,
},
["Trostloser Pfad"] = {
244589,
244831,
},
["Credit - Escape into Gol Inath"] = {
244592,
},
["Entzogene Seele"] = {
319537,
},
["Dunkler Ausstoß"] = {
249994,
291416,
358241,
1290434,
},
["Verdichtete Leere"] = {
244602,
246139,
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
245211,
245277,
},
["Schild aktivieren"] = {
244617,
371127,
},
["Stangenwaffe aufrecht halten"] = {
244622,
},
["Seelenermächtigung"] = {
338924,
347054,
347055,
347058,
353744,
356854,
},
["Brennende Schmerzen"] = {
452406,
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
244687,
244692,
244706,
245485,
245486,
246192,
246194,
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
["Q: 47250 Accepted"] = {
244715,
244723,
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
1272074,
1286735,
1286736,
},
["Pein von Khaz'goroth"] = {
244733,
250333,
259066,
},
["Durchbohrendes Licht"] = {
244738,
254303,
254312,
278236,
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
["Netherböe"] = {
244834,
},
["Pulsierende Leere"] = {
244841,
244842,
244843,
428428,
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
244864,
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
["Teufelsschildemitter"] = {
244902,
255140,
},
["Teufelsschild aktivieren"] = {
244907,
},
["Essenz aussaugen"] = {
244918,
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
244942,
244946,
244948,
},
["Leerenkrümmung"] = {
244934,
244940,
1242840,
1282348,
},
["Verstärkte Tentakel beschwören"] = {
244943,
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
},
["Gleichgewicht des Braumeisters"] = {
245013,
},
["Wahl des Loas von Nazmir"] = {
245019,
},
["Vernichtendes Feuer"] = {
245292,
466990,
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
335367,
467925,
1240377,
1285031,
},
["Versehrende Schatten"] = {
245077,
245151,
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
["Größter Fan"] = {
245102,
},
["Benebelnde Schatten"] = {
245104,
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
["Nachricht erhalten"] = {
245120,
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
245240,
},
["Fragment der Verzweiflung"] = {
245164,
245165,
1261647,
},
["Set Vignette Record Override Points DNT"] = {
245171,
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
["Crash Targeting Aura (No Players)"] = {
245216,
},
["Cannon Shield State"] = {
245222,
},
["Oberbefehl"] = {
245227,
245229,
},
["Seelengebunden - Mambu"] = {
245232,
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
249057,
},
["Dunkle Resonanz"] = {
245246,
307357,
},
["Leerenwandeln abbrechen"] = {
245248,
253034,
},
["Teekränzchen"] = {
245251,
339166,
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
309466,
309771,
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
245288,
},
["Mächtige Dezimierung"] = {
245294,
},
["Event - Guards Attack"] = {
245297,
},
["Create Arena Trigger"] = {
245306,
265940,
},
["Sturm der Finsternis"] = {
252861,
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
["Auslöser in der Nähe eines Boots"] = {
245380,
},
["Naarutrauer"] = {
245393,
248535,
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
388979,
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
["Blitz gefangen"] = {
245507,
},
["Infernal Tower Visual"] = {
245508,
},
["Verderbende Leere"] = {
246591,
284395,
},
["Umbralermächtigung"] = {
245512,
245519,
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
307173,
314705,
},
["Broken Shore Treasure Daily [DNT]"] = {
245609,
},
["Münzen der Luft"] = {
245645,
},
["Insel abgeschlossen"] = {
245618,
},
["~Spinnenabstieg von Decke"] = {
245624,
},
["Wirbelnder Säbel"] = {
245630,
246486,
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
["Leerenrage"] = {
245647,
},
["Schlangen in einer Kiste"] = {
245654,
},
["Leerenbogen"] = {
245655,
},
["Tafel platzieren"] = {
245666,
245667,
245668,
245669,
245670,
},
["Dunkler Schatten"] = {
245687,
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
["~Dump Auras"] = {
245726,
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
},
["Schick!"] = {
245743,
},
["Nomi Snacks Visual"] = {
245761,
},
["Essenz der Lebensbinderin"] = {
245764,
253875,
},
["Leerenkollision"] = {
245773,
},
["Dunkler Durchbruch"] = {
245774,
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
},
["Verheerende Dunkelheit"] = {
245800,
245801,
245802,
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
["Ticker-Timer"] = {
245845,
},
["Ticker-Timer abbrechen"] = {
245847,
},
["Quest am Smaragddrachenschrein starten"] = {
245850,
},
["Bauchschmettern"] = {
245852,
245855,
},
["Quest starten: Giftzahnrufer Sk'eth"] = {
245867,
},
["Dunkler Sprung"] = {
273657,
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
},
["Punktgenauer Sprung"] = {
245925,
245929,
245974,
245976,
},
["Großer Stoß"] = {
245932,
245986,
},
["Wut von Golganneth"] = {
245933,
246488,
246739,
246769,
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
["Teleport Disconnected Highmountain Scenario Player"] = {
245959,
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
260237,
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
246135,
259982,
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
["Teufelsfledermausschwarm"] = {
246160,
},
["Blick der Zerstörung"] = {
246171,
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
},
["Goldhauervisionen"] = {
246186,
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
["Ping Artillery - AP"] = {
246200,
},
["Azeritverstärkte Granate"] = {
246203,
},
["Preisgeldbeutel - Klump"] = {
246212,
},
["Heiliges Sperrfeuer"] = {
246214,
246219,
246254,
},
["Echo des Auftritts"] = {
246215,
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
["Naxxy Cosmetic"] = {
246238,
246239,
},
["Höllenturm 2"] = {
246252,
},
["Profit-o-mat"] = {
246255,
259503,
259504,
},
["Argus Dungeon Wave Event Portal Visual Marker"] = {
246258,
},
["Ping Artillery - Default"] = {
246259,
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
["Kanonen von Zeb'ahari"] = {
246285,
},
["Deck-o-matik"] = {
246290,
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
311744,
314568,
320965,
},
["Artillerie der Paraxis"] = {
246313,
248836,
},
["Negationsklinge"] = {
246317,
},
["KI-Zauber - Öffnen"] = {
246323,
},
["Entropische Kraft"] = {
246324,
},
["Nebelwogen"] = {
246328,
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
["Hunter's Sight (Hunter Found)"] = {
246363,
},
["Jägersicht"] = {
246364,
},
["Hunter's Sight (Hunter Missing)"] = {
246365,
},
["Netz zerreißen"] = {
246388,
328317,
},
["Skelettschlaf"] = {
246409,
},
["Eredunschriftrolle"] = {
246415,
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
1232918,
},
["Dump Auras - Current Complete"] = {
246477,
},
["Musik"] = {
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
["Hochfahren"] = {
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
246553,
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
["Fokussierte Elemente"] = {
246594,
},
["Urteil des Lichts"] = {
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
["Apokalyptischer Beschuss"] = {
246599,
246629,
250533,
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
246653,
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
["Coras Raketenrucksack"] = {
246712,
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
["Heftige Reaktion"] = {
246724,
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
248214,
},
["Stabilisierte Essenz"] = {
246747,
},
["Kritisch aufgedreht"] = {
246749,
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
["Scene: Out Like Flynn Jailbreak"] = {
246821,
},
["Kugel jonglieren (Fangen)"] = {
246823,
},
["Warfronts Prototype - Troops Spawner"] = {
246825,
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
},
["Sprengstofffass"] = {
246893,
1232846,
},
["Trigger Nearby Rounds"] = {
246894,
},
["Scheinwerfer aktivieren"] = {
246899,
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
341770,
1283470,
1283474,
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
["Durchgebrannte Dezimierung"] = {
246919,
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
},
["Uroks Verschlingen"] = {
246967,
},
["Glyphe 'Schwebende Splitter'"] = {
246972,
},
["Heiliges Richturteil"] = {
246973,
253806,
},
["Glyphe 'Funkensplitter'"] = {
246975,
},
["Warn the Tribes Kill Credit"] = {
246977,
},
["~Time Dragon Port In"] = {
246980,
},
["Dämonenwunden"] = {
246989,
},
["Riesiger Einschlag"] = {
246994,
},
["Glyphe 'Teufelsberührte Splitter'"] = {
246997,
},
["Summon TEST"] = {
247000,
},
["Das Rennen muss weitergehen!"] = {
247005,
},
["Andenkenschachtel"] = {
247020,
247021,
247022,
247023,
247024,
247025,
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
["Wahnsinnige Raserei"] = {
247038,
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
["Explodiert!"] = {
265131,
},
["Riss betreten"] = {
247069,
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
["Zeit angehalten"] = {
247125,
248586,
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
["Druckpunkt"] = {
247255,
337482,
393053,
},
["Instabile Phiolen"] = {
247257,
247283,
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
247397,
247668,
248223,
},
["Stasistür versiegeln"] = {
247377,
},
["Schlummerodem"] = {
247379,
247382,
},
["Schreckenszeckeninfektion"] = {
247383,
},
["Mächtige Impulsgranate"] = {
247398,
247400,
248154,
248155,
248156,
},
["Speerstich"] = {
247394,
},
["Permanent Feign Death (Submerged Anim)"] = {
247399,
},
["Versengende Präsenz"] = {
247401,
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
["Ekel"] = {
247441,
},
["Aktive Spule"] = {
247446,
},
["Verseuchungsgas"] = {
247450,
247569,
249013,
282199,
282242,
282614,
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
261418,
267183,
267184,
355202,
400696,
},
["Mörser aufbauen"] = {
247514,
},
["Herzensbruch"] = {
449447,
},
["Große Sprünge machen"] = {
247519,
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
["Schlafgas"] = {
1295851,
1295877,
},
["Totems aktivieren"] = {
247581,
247789,
247790,
},
["Hub Tour Conversation 01"] = {
247583,
},
["Nach Minenarbeitern sehen"] = {
247606,
},
["Debug Wave Portal Teleport"] = {
247626,
},
["Eredar Spirit Death State (Large)"] = {
247636,
},
["~Aufgabe am Fährhafen abgeschlossen"] = {
247639,
},
["Aschenwindverkleidung"] = {
266248,
266466,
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
["Bluttroll isst Knochen"] = {
247682,
},
["Andenkenkontinuum"] = {
247692,
247693,
},
["Astraler Alchemistenstein"] = {
247697,
},
["Geladene Schüsse"] = {
247704,
247707,
247711,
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
248870,
},
["Crystal State"] = {
247715,
},
["Gravitationsverringerungspantoffeln"] = {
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
["Arrive in Andorhal Conversation B"] = {
247747,
},
["~Aufgabe in der Bank abgeschlossen"] = {
247748,
},
["~Besichtigung, Gespräch in der Bank"] = {
247749,
},
["~Aufgabe beim Flugmeister abgeschlossen"] = {
247752,
},
["~Besichtigung, Gespräch mit dem Flugmeister"] = {
247753,
},
["Lauft für Gnomeregan"] = {
247759,
247768,
},
["Chronocharisma"] = {
247769,
247770,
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
["Froschgespräch 2"] = {
247806,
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
["Krabbenfalle"] = {
247882,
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
["Chromie Leash/Teleporter"] = {
248024,
},
["Expertise der tiefgrünen Sphäre"] = {
248026,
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
["Läuterungsprotokoll"] = {
248048,
258020,
354742,
456948,
456952,
456986,
},
["Essenz aufspalten"] = {
248049,
248232,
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
},
["Dunkler Vorstoß"] = {
248055,
248059,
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
["Mächtige Schrapnellexplosion"] = {
248076,
248077,
248079,
248080,
248309,
},
["Chaostheorie"] = {
389687,
390195,
},
["Herzbrunnen deaktivieren"] = {
248078,
},
["Die Parselzunge"] = {
248085,
},
["Segen von Gonk"] = {
248086,
},
["Schnelligkeit der Windläufer"] = {
248088,
},
["Umhang des unsichtbaren Raubtiers"] = {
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
["Zerschmetterte Fragmente von Sindragosa"] = {
248176,
},
["Bann des scharlachroten Inquisitors"] = {
248289,
},
["Tapferkeit der Horde"] = {
248104,
},
["Die leere Krone"] = {
248201,
},
["Send Event Delay"] = {
248108,
},
["Der erste Tote"] = {
248210,
},
["Todeskreischer"] = {
248119,
},
["Ritual bannen"] = {
248123,
248125,
},
["Verdunkeltes Überbleibsel"] = {
248128,
248129,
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
331689,
356206,
356207,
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
["Rezan befreien"] = {
248164,
272998,
},
["Todeskegel"] = {
364644,
},
["Todesnebel"] = {
266981,
},
["Drachenfangschlächter"] = {
248172,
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
259547,
286094,
286491,
298511,
},
["Credit - fetish interact"] = {
248192,
},
["Schriftrolle des Infernos"] = {
253210,
},
["Düsenantriebe"] = {
248194,
248995,
},
["Kil'jaeden Farclip Aura"] = {
248197,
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
["Herz der Leere"] = {
449880,
},
["Führungsspur für Tortollaner"] = {
248220,
},
["Dunkle Rückkopplung"] = {
248221,
},
["Sprungplattform"] = {
248222,
361924,
361925,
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
["Morastnebel"] = {
248243,
},
["Wählt das Urteil des Lichts"] = {
248244,
},
["Mehr Punkte"] = {
248246,
},
["Weniger Punkte"] = {
248247,
},
["Infernolandung"] = {
248250,
255472,
},
["General Trigger 22 to Self"] = {
248258,
},
["Ertränkende Wasser"] = {
248270,
},
["Lichtgeschmiedete Kriegspanzerung beschwören"] = {
248272,
248273,
255492,
},
["Die Alabasterlady"] = {
335928,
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
["Zeichen des Zweiten"] = {
248362,
},
["PPLP Active"] = {
248363,
},
["Teufelsschneise"] = {
248365,
250151,
250170,
},
["Eisen"] = {
248366,
259942,
260801,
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
["Himmel des Alten Gottes"] = {
248514,
},
["Ableiten"] = {
248518,
},
["Talgath erscheint"] = {
248520,
},
["Schattenhafte Illusion, visuell"] = {
248524,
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
["Zur Vindikaar teleportieren"] = {
248543,
250329,
251898,
251906,
251907,
258297,
258298,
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
315832,
316037,
316077,
329395,
351686,
453056,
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
289974,
289975,
1240083,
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
248835,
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
["Schleier der arkanen Echos"] = {
250832,
251491,
251492,
254809,
},
["Speer der Verdammnis"] = {
248789,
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
},
["A Harsh Mistress - Text Aura 01"] = {
248907,
},
["A Harsh Mistress - Text Aura 02"] = {
248908,
},
["Destroy Mats - Abandon - Empyrial Breastplate"] = {
248916,
},
["Sturmberührt"] = {
371581,
388935,
389544,
389592,
389608,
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
["Abandon Scenario - Throne of the Four Winds"] = {
248971,
},
["Abandon Scenario - Trial of Rage"] = {
248973,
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
["Ruf zum Licht gewähren"] = {
248997,
},
["Animation Test - Troll Wheelbarrow"] = {
248998,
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
["Rückkopplung - Brennende Glut"] = {
249015,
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
["Ladung angebracht"] = {
249197,
249524,
},
["Boss Eonar Approach"] = {
249247,
},
["Brennender Riss"] = {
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
["Eonars Verwandlung"] = {
249296,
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
["Abflug der Vindikaar"] = {
249454,
},
["Ankunft der Vindikaar"] = {
249456,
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
["Sprengwucht"] = {
249544,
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
["Generisch - Stadt-NSC - Arbeiter - Bedürfnis hervorrufen - Ladung zur Ablage tragen, selbst"] = {
249650,
},
["Siegel der Waffenkammer"] = {
249655,
},
["Die Waffenkammer öffnen"] = {
249656,
},
["Schallende Dezimierung"] = {
249680,
249686,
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
["Propeller"] = {
249716,
249725,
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
249889,
},
["Sengende Klauen"] = {
249875,
},
["Brandheiße Welle"] = {
249880,
249881,
},
["Die Mikronax - Fokussierung"] = {
249888,
},
["Heilige Vergeltung"] = {
249897,
250366,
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
["~Dissolve Out~"] = {
249944,
},
["Start the Shadowguard Assault Conversation"] = {
249945,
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
1314933,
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
250020,
256116,
257066,
257074,
257291,
258611,
263092,
263094,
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
["VT"] = {
250035,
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
259947,
},
["Krag'was Berührung bannen"] = {
250134,
},
["Vulnerable"] = {
250137,
},
["Besudelte Schritte"] = {
314361,
314364,
},
["Azeritgranate"] = {
250141,
258672,
274680,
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
250186,
253000,
},
["Max Energy"] = {
250189,
},
["Totem der Wiederbelebung"] = {
253626,
},
["Fragment"] = {
302447,
302448,
302449,
302451,
302461,
302463,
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
252459,
},
["Rapider Verfall"] = {
250694,
250696,
250697,
},
["Machtverschiebung"] = {
250244,
337435,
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
["Toxischer Sprung"] = {
250708,
395961,
},
["~Transformation: Drache zu Humanoid~"] = {
250260,
},
["Fallen lassen!"] = {
250261,
267134,
},
["Gestohlene Schriftrollen"] = {
250265,
},
["Generic Energize 50 Energy"] = {
250274,
},
["Vergiftete Blasrohrpfeile"] = {
250278,
},
["Beschädigter Anzug"] = {
250279,
250286,
},
["Schriftrolle der Illusion: Strolch"] = {
250284,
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
["Teleport zur Vindikaar"] = {
250362,
250365,
250367,
},
["Höhlenbewohner"] = {
250364,
},
["Toxischer Gestank"] = {
301826,
},
["Lichtherz"] = {
250383,
},
["Refraktionshülle"] = {
250386,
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
["Rohes Fleisch"] = {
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
["Lichtgeschmiedete Kriegspanzerung aktiviert"] = {
250437,
},
["Nahrung verzehren"] = {
250438,
250439,
250493,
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
},
["Mogufallen"] = {
250480,
},
["~Erhöhung von Heilung und Schaden auf der Insel"] = {
250483,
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
["Gelber Strahl"] = {
250525,
},
["Orangefarbener Strahl"] = {
250526,
},
["Geisteressenz"] = {
450595,
450596,
1233447,
1284646,
1293072,
1293091,
},
["Lichschild"] = {
250532,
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
263922,
300867,
},
["7.3 Raid Antorus - Bonus Roll Prompt - Boss 01"] = {
250588,
},
["Cosmetic - Emote Eat (Blood)"] = {
250594,
},
["Kampfräucherwerk"] = {
250595,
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
251088,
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
["Arkane Ansammlung"] = {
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
250717,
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
["Kosmisches Starren"] = {
250752,
250755,
250757,
250758,
250763,
250824,
250900,
},
["Entfesselter Schlick"] = {
250764,
},
["Schröpfende Leere"] = {
251498,
},
["Leerenentzug"] = {
451311,
},
["Apfel halten"] = {
250769,
311114,
},
["Explosivmunition"] = {
250771,
250772,
305674,
305717,
305718,
},
["Chadwick Paxton der Verlassene blutet"] = {
250778,
},
["Chadwick zusammenflicken"] = {
250780,
254820,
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
250805,
250807,
250808,
},
["Bosszirkel besiegt"] = {
250806,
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
["Läuternde Flamme"] = {
267795,
267802,
268173,
268176,
268392,
268393,
268789,
274192,
1286776,
1299023,
1299201,
1299208,
1299228,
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
["Heiltrank der Küste"] = {
252382,
252383,
},
["Manatrank der Küste"] = {
252385,
252386,
},
["Verjüngungstrank der Küste"] = {
252388,
252389,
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
252394,
252395,
},
["Netherlichtstärkung"] = {
250879,
},
["Teufelsschockbombardement"] = {
250880,
250887,
250888,
290546,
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
["Teufelsschlammimmunität"] = {
250924,
},
["Zerreißendes Schmettern"] = {
251276,
285250,
407125,
},
["Umgebung"] = {
250928,
250930,
344937,
},
["Makel des Blutgottes"] = {
250932,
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
269836,
269842,
},
["Sensenklingen"] = {
250951,
250953,
},
["Anhaltende Essenz"] = {
250954,
},
["Trank der Verhüllung"] = {
250960,
252400,
252401,
},
["Empfangen"] = {
250958,
265502,
},
["Schreckensschmettern"] = {
250961,
250962,
},
["Überwältigender Schlaghagel"] = {
250963,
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
["Violetter Pfad mit Katzenspuren"] = {
251101,
},
["Auf die Trommeln hau'n - Ritual"] = {
251106,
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
["Gletschersphäre"] = {
251128,
},
["Gerechter Schild"] = {
251133,
},
["Leerensturm der Leerenelfen"] = {
251139,
262605,
},
["Meeresnebeltrank"] = {
252397,
252398,
},
["Sporenhalm"] = {
251153,
},
["Teufelswelle"] = {
251155,
},
["Instabile Tränke"] = {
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
252334,
252335,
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
["Pterrordax erschrecken"] = {
251262,
251263,
},
["Teufelspyrolyse"] = {
251265,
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
["Kupfermünze nehmen"] = {
251289,
251297,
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
["Trank der Bluteruption"] = {
252341,
252342,
265514,
},
["Herrschaftsstrahl"] = {
251317,
251318,
},
["Gestalt des großen Adlers"] = {
251320,
},
["Sickernde Säure"] = {
251324,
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
["Bündel tragen"] = {
251405,
},
["Kill Credit: Peon"] = {
251415,
},
["Peon beschwören"] = {
251420,
258411,
},
["Legion Ship Invasion Spawn"] = {
251446,
},
["Grubenschlacke"] = {
251452,
251455,
251456,
},
["Abyssischer Klammergriff"] = {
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
["Druidenverwandlung, visuell"] = {
251471,
},
["Complete Scenario / Teleport To Deliverance Point"] = {
251472,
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
1286778,
1286869,
1286974,
},
["Schützender Schild"] = {
251501,
},
["Lebenskraft absorbieren"] = {
251503,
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
259772,
259773,
},
["Bogenblitzschlag"] = {
251524,
},
["Healthstone"] = {
251527,
},
["Arkanetischer Rückschlag"] = {
251529,
},
["Send Event - Vindicaar Destroys Door"] = {
251530,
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
["Current Complete Conversation"] = {
251560,
},
["Lähmende Kälte"] = {
251563,
},
["Violettes Team"] = {
251567,
251578,
},
["Aura des Schwindens"] = {
251568,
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
["Göttliche Salve"] = {
251590,
251591,
251593,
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
},
["Blutbindung"] = {
251616,
254017,
337957,
1267028,
1267044,
},
["Ritus der Bindung"] = {
251630,
},
["Sengende Macht"] = {
254457,
},
["Urok anstupsen"] = {
251639,
},
["Weidenmann verlassen"] = {
251647,
251648,
},
["Lotis Totem"] = {
251650,
251652,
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
["Sur'jans Macht"] = {
251664,
},
["Check if part 1 quests have all been accepted"] = {
251670,
255816,
},
["Insigne der Großen Armee"] = {
251671,
},
["Zorn der Großen Armee"] = {
251673,
251926,
},
["Zorn der Ältesten"] = {
407245,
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
},
["Azeritpulverfass"] = {
251693,
251694,
280820,
280821,
280833,
},
["Training Course - Ping Finale Handler - Bait Event"] = {
251710,
},
["Teerauswurf"] = {
251714,
251715,
},
["Pa'kubegleiter"] = {
251717,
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
251729,
},
["Teufelskugeln"] = {
251731,
251732,
},
["Winde der Qual"] = {
251739,
},
["Drückende Finsternis"] = {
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
252348,
252349,
},
["Fläschchen der unendlichen Tiefe"] = {
252351,
252352,
},
["Fläschchen des weiten Horizonts"] = {
252354,
252355,
},
["Fläschchen des Tiefensogs"] = {
252357,
252358,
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
251891,
},
["Teufelschitin"] = {
251892,
},
["Brennende Schritte"] = {
251896,
251900,
251918,
474231,
},
["Totem des Scharfsehers"] = {
251899,
},
["Geschmolzene Lava"] = {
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
["Sengende Runen"] = {
251919,
},
["Feurige Mörser"] = {
251924,
251931,
},
["Winde von Kareth"] = {
251927,
251928,
251939,
},
["Weltquests des Versteinerten Walds"] = {
251934,
},
["Stimme von Pa'ku"] = {
251956,
251978,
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
},
["Ashvane Cannon Visual"] = {
251983,
},
["Beute angreifen"] = {
251988,
},
["Werkstatt"] = {
251998,
274619,
282599,
285162,
},
["Teufelsgeschoss"] = {
251999,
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
["Hunde wechseln"] = {
252025,
252074,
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
252052,
},
["Gebrochenes Seelenfragment"] = {
252060,
},
["Läuterndes Feuer"] = {
1312161,
},
["7.3 Rifts - Blood - Blood Vial Stalker"] = {
252068,
},
["Cosmetic - Interactable"] = {
252082,
},
["Heilige Ranken"] = {
252083,
252085,
252086,
},
["Rascheln"] = {
252092,
},
["Entblößte Flanke"] = {
252094,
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
["Managebundenen Familiar beschwören"] = {
252145,
},
["Familiar überladen"] = {
252146,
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
["Energiegeladene Ranke"] = {
252176,
252183,
},
["Sporenhalm verderben"] = {
252177,
},
["Kristallines Verteidigungsraster"] = {
252184,
252186,
252187,
252188,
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
["Offensivmatrix"] = {
252245,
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
["Bebender Boden"] = {
252262,
257624,
375021,
376267,
378037,
},
["Frostboden"] = {
282410,
341920,
341923,
},
["Seltsamer Geruch"] = {
252275,
},
["Virulente Gifte"] = {
381543,
},
["Unbeständige Seele"] = {
252280,
},
["Entfesselte Familiare"] = {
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
["Anhalten"] = {
252290,
},
["Reforging Armory Key Trigger"] = {
252293,
},
["Gespräch: Wagen fährt ab"] = {
252294,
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
},
["Energiebresche"] = {
252315,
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
["Trank der Erfrischung"] = {
252337,
252339,
},
["Trank des drohenden Todes"] = {
252344,
252345,
},
["Endlose Tinktur des erneuerten Kampfgeists"] = {
252361,
252362,
265476,
},
["Immunisierung"] = {
252364,
433290,
},
["Alchemistenstein der Sirene"] = {
252368,
252369,
},
["Endlose Tinktur der bruchstückhaften Macht"] = {
252376,
252377,
},
["Wallender Alchemistenstein"] = {
252379,
252380,
},
["Demitris Destillat der Täuschung"] = {
252391,
252392,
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
252453,
},
["Zelotenschlag"] = {
252454,
},
["Schlag des Teufelsjägers"] = {
252461,
},
["Cosmetic Fade In"] = {
252464,
},
["Spalten des Henkers"] = {
252465,
},
["Bunker Call Down"] = {
252471,
},
["Schreckensblitz"] = {
288966,
288970,
289973,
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
},
["Säureinfusion"] = {
252501,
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
470747,
470750,
1220965,
1220966,
1233772,
1260724,
},
["Exothermen Riss aktivieren"] = {
252522,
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
1259772,
1259779,
},
["Laubbläser"] = {
252542,
},
["Licht von Absolarn"] = {
252543,
252546,
252547,
},
["Tethered Goods Visual (Crate)"] = {
252548,
},
["Flammen von Ruvaraad"] = {
252549,
252551,
252552,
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
["Blutermächtigung"] = {
252618,
253682,
261517,
271577,
271578,
},
["Unruhige Energie"] = {
1214947,
1215040,
},
["Totem niederschlagen"] = {
252627,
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
["Credit - Offering Given"] = {
252667,
},
["Offering - Entrails"] = {
252671,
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
["Lauerstoß"] = {
252692,
265678,
},
["Trommeln"] = {
252693,
287992,
1301398,
1315981,
},
["Blutsammlung"] = {
252696,
254762,
261751,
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
["Leerenschwall"] = {
260269,
260272,
260273,
},
["Leerenleitung"] = {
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
["Lebenszeichen spüren"] = {
252719,
},
["6FX-Lagerfeuer"] = {
252723,
},
["Schubkarre voll Mojo"] = {
252724,
},
["Lodernde Aegis"] = {
374839,
374842,
377165,
377170,
377172,
377175,
377186,
392626,
},
["Schattengesten"] = {
252732,
257945,
},
["~Schlaf der Ehrenwache"] = {
252737,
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
},
["Eliteraubtier"] = {
252752,
255984,
1223813,
1277025,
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
["Dunkler Angriff"] = {
252773,
},
["Feuerbändigerin"] = {
252778,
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
["Jo'chunga erledigt"] = {
252800,
},
["Jo'chunga folgen"] = {
252802,
},
["Voodoo schwächen"] = {
252829,
},
["Eifer des Lichts"] = {
252827,
252828,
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
455100,
},
["Schneller Sprint"] = {
252847,
},
["Strahlender Fokus"] = {
252848,
454559,
454560,
454782,
},
["Zeichen des Konsuls"] = {
252858,
},
["Zeichen des Gelehrten"] = {
252863,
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
["Chaotische Finsternis"] = {
252888,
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
["Herunterrufen"] = {
252924,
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
["KI-Zauber - Thun'ka den Verdorrer beschwören"] = {
253009,
},
["Schrein entweihen"] = {
253010,
},
["Allerias Reaktion aktivieren"] = {
253013,
},
["Wut des Gul'dan"] = {
253014,
257926,
},
["Präsenz des Kommandanten"] = {
315168,
315309,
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
["Battle Suit Firing at Fel Reaver Cosmetic"] = {
253060,
253062,
253066,
},
["KI-Zauber - Zwiesprache halten"] = {
253063,
253766,
},
["Geierbogen"] = {
253064,
},
["Grausames Spalten"] = {
253079,
},
["Rosa reiten"] = {
253086,
290230,
},
["Neu entfacht"] = {
253101,
},
["Rückkehr nach Dazar'alor"] = {
253104,
},
["Monelitgehärtete Hufplatten"] = {
253110,
267557,
286015,
},
["Monelitgehärtete Steigbügel"] = {
253112,
267559,
286017,
286018,
},
["Monelitgehärteter Schild"] = {
253113,
},
["Sturmstahlschild"] = {
253116,
253117,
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
256786,
},
["Präzisionsgesinnungswandler"] = {
253150,
253151,
},
["Sturmstahldolch"] = {
253156,
253157,
},
["Sturmstahlspeer"] = {
253159,
253160,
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
["Sturmstahlgürtung"] = {
253190,
},
["Tore schließen"] = {
253199,
},
["Himmelsklaue verärgern"] = {
253204,
},
["Khaz'gorian Hammer - Aura (DNT)"] = {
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
},
["Kampfanzuglandung"] = {
253214,
253832,
},
["Pyroblitz"] = {
253217,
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
["Joma beschwören"] = {
253247,
},
["Legionsbombardierung"] = {
256327,
},
["Einholen"] = {
253249,
253270,
454445,
1216089,
1287241,
},
["Arktische Welle"] = {
253257,
420171,
},
["Reif der Legion"] = {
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
["Furcht vor Poz'ga"] = {
253271,
253272,
},
["Fisch geben"] = {
253283,
454448,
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
["Feuerminen"] = {
253320,
256025,
},
["~Harpunenstoß visuell"] = {
253319,
},
["Gorshalachs Vermächtnis"] = {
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
390270,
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
["Lichtgeschmiedete Ausrüstung"] = {
253375,
},
["Lichtgeschmiedete Missionen"] = {
253376,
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
["Erhörtes Gebet"] = {
253437,
314270,
391387,
394289,
},
["Portalgenerator des Netherwandlers erschaffen"] = {
253439,
},
["Ewige Hoffnung"] = {
253443,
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
["_JKL - Mirror Player Visual Test"] = {
253503,
},
["Kriegsrudelermächtigung"] = {
253507,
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
253568,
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
["Joraks Opfergabe"] = {
253587,
},
["Hologramm erschaffen"] = {
253589,
},
["Erbarmungsloser Angriff"] = {
253593,
253594,
281043,
},
["Maguras Verscheiden"] = {
253596,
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
["Lightly Roasted Cleanup"] = {
253658,
},
["~Show beginnen"] = {
253659,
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
["Donnernd"] = {
253694,
396363,
396402,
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
318684,
318689,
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
["Zäh"] = {
253785,
},
["Leerenklaue"] = {
467908,
},
["Permanentes Totstellen (Auf dem Boden sitzen, nicht aufspürbar, immun)"] = {
253798,
},
["Leerenjäger"] = {
1215372,
},
["Fluss des Blutes"] = {
253803,
},
["Umarmung der Leere"] = {
312933,
435041,
445902,
449625,
456468,
},
["Sturmrufen"] = {
253815,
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
["Ende des Zwielichts"] = {
253849,
253850,
},
["Schlachthorn des Berges"] = {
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
["G'huuns Berührung"] = {
253876,
262972,
},
["Wellenbruch wählen"] = {
253878,
},
["Dissolve In/Out Test"] = {
253883,
},
["Entkräftendes Sperrfeuer"] = {
253890,
253891,
},
["Geschenk des Meeres"] = {
257306,
},
["Wellenbruch stirbt"] = {
253892,
},
["Gestohlene Ranishumaske"] = {
253893,
},
["Langzahn stirbt"] = {
253899,
},
["Rebellischer Akkordarbeiter, Aura"] = {
253904,
},
["Akkordarbeiter auslösen"] = {
253905,
254077,
},
["Teleport zu Vishax' Schiff"] = {
253910,
},
["Teleport von Vishax' Schiff"] = {
253911,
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
["Rückkehr in die Dunkelheit"] = {
253933,
253934,
},
["Dunkler Sabber"] = {
253939,
253940,
},
["Aufdecken"] = {
253947,
254382,
263655,
312732,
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
["Weidenritual"] = {
253970,
},
["Furchterregendes Geheul"] = {
253971,
},
["Instabiler Portalemitter"] = {
253992,
},
["~Bookcase Visual~"] = {
253981,
},
["Maske des Ranishufressers"] = {
253986,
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
254010,
},
["Spielercharaktere vor Nethereruption warnen"] = {
253999,
},
["Haustierteleport in die Kanalisation von Dalaran"] = {
254013,
},
["Geschoss abbrechen"] = {
254019,
},
["Finsterer Schleier"] = {
254020,
},
["Ranishuschwärmer beschwören"] = {
254023,
},
["Kill Credit: Trolls Questioned"] = {
254025,
},
["Sengende Wut"] = {
254027,
254028,
},
["Scheusalknochen erschaffen"] = {
254030,
},
["Ur'zulknochen erschaffen"] = {
254031,
},
["Welle der Vergeltung"] = {
254036,
},
["Wichtelknochen erschaffen"] = {
254033,
},
["Knochenbildnis erschaffen"] = {
254037,
},
["Crack Shot!"] = {
254048,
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
["Schachtel voller leerenverseuchter Wesen"] = {
254110,
254112,
254113,
254114,
254115,
254116,
254117,
254118,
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
["Lifebinder Construct Visual"] = {
254167,
},
["Luzilla beschwören"] = {
254171,
},
["Schriftrolle der Verbrennung"] = {
254184,
254726,
267321,
279534,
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
["Außer Sicht"] = {
254214,
353846,
382799,
412223,
1254758,
1254824,
},
["Fel Dissolve Out"] = {
254220,
257307,
1242968,
},
["Hinrichtungsaufschub ausgesetzt"] = {
254223,
},
["Glyphe 'Lichtbrut'"] = {
254225,
},
["Leerenekel"] = {
1244618,
1244619,
},
["Glyphe 'Leerenekel'"] = {
254233,
},
["Glyphe 'Dunkle Absolution'"] = {
254236,
},
["Segen der Titanen"] = {
254239,
},
["Entschlossen"] = {
254250,
288021,
320257,
},
["Torga beschwören"] = {
254254,
},
["Unersättlicher Schrei"] = {
254266,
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
408042,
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
["Check if part 7 quests have been accepted"] = {
254324,
},
["Schlag des Beobachters"] = {
254325,
},
["Todesbarriere"] = {
254326,
},
["Weihetotem platziert"] = {
254330,
},
["~Turmfeuer visuell"] = {
254336,
},
["Auf Hir'eek springen"] = {
254343,
},
["Play Scene: Vindicaar Shoots Wall"] = {
254355,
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
["Ju'ngo explodiert"] = {
254367,
},
["Laserschuss"] = {
254377,
254378,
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
474107,
},
["Grabblüte"] = {
254395,
},
["Schriftrolle der ewigen Rückkehr"] = {
268031,
},
["Torga werden"] = {
254401,
},
["Ewige Rückkehr"] = {
254404,
},
["Würfel der Entdeckung"] = {
254406,
},
["~Major Corrupting Circle Credit~"] = {
254407,
},
["Junger Torga werden"] = {
254408,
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
["Flugpfeife verbessert"] = {
254462,
},
["Besudelte Lache"] = {
254463,
},
["Zaumzeug des tapferen Streitrosses"] = {
254465,
},
["Zaumzeug des rachsüchtigen Streitrosses"] = {
254467,
},
["Zaumzeug des wachsamen Streitrosses"] = {
254469,
},
["Zaumzeug des goldenen Streitrosses"] = {
254475,
},
["Gestohlene Beute"] = {
254484,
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
["Lichtsphäre zurückbringen"] = {
254504,
},
["Nach Zo'bal zurückkehren"] = {
254505,
},
["Zwergenkanone"] = {
254516,
},
["Gleißender Sand"] = {
254519,
},
["Feindgebiet"] = {
254536,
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
1256237,
1256244,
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
254591,
},
["+6 Angelfertigkeit"] = {
254605,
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
["Gespräch: Letztes Mal, auf Eredath"] = {
254668,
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
["Unterjochten Verbannten beschwören"] = {
254704,
},
["Segen des Lichtjüngers"] = {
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
},
["Seelenbesudelte Kobra beschwören"] = {
254721,
},
["Kristall einstimmen"] = {
254722,
},
["Finsteres Peitschen"] = {
254727,
254732,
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
["Offene Felsen"] = {
254743,
},
["Leerenfreisetzung"] = {
254744,
1278148,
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
["Uuna"] = {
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
["T'paartos befreien"] = {
254819,
255084,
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
["Donnernder Wille"] = {
254871,
},
["Leeren Humpen halten"] = {
254878,
267324,
},
["Frischer Fang"] = {
384842,
384847,
384848,
385492,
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
330676,
330677,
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
254973,
},
["~Münzenspritzer~"] = {
254960,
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
471323,
471333,
471337,
},
["Taschenflugmaschine"] = {
254977,
},
["Blitzschuss"] = {
260740,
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
["Bildnis verbrennen"] = {
255031,
255033,
255036,
},
["Kräuterkunde von Kul Tiras"] = {
265833,
},
["Bergbau von Kul Tiras"] = {
265852,
},
["~Hologrammifizieren (Blau, 70% Alpha, kein Einblenden)~"] = {
255042,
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
["Kürschnerei von Kul Tiras"] = {
265870,
},
["Ruhebeschleunigung"] = {
255067,
},
["Schnelleres Herstellen"] = {
255069,
},
["Siegel des kritischen Trefferwerts"] = {
255086,
},
["Siegel des Tempos"] = {
255087,
},
["Siegel der Meisterschaft"] = {
255088,
},
["Pakt des kritischen Trefferwerts"] = {
255090,
},
["Pakt des Tempos"] = {
255091,
},
["Pakt der Meisterschaft"] = {
255092,
},
["Pakt der Vielseitigkeit"] = {
255093,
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
255104,
255148,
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
255125,
},
["Orange"] = {
291528,
466242,
},
["Strom der Elemente"] = {
255130,
255150,
267685,
},
["KI-Zauber - Knochenhaufen von Zem'lan"] = {
255133,
},
["Sturmkraftschlag"] = {
255142,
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
1295229,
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
255392,
255393,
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
282521,
},
["Dot beschwören"] = {
255376,
},
["Dot ist in der Nähe"] = {
255377,
},
["Verwelkende Berührung"] = {
318865,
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
255389,
},
["Thermobeschleunigter Seuchenverbreiter"] = {
255395,
255396,
},
["Organische Diskombobulierungsgranate"] = {
255407,
255408,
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
},
["Arkanverwundbarkeit"] = {
255433,
283494,
303673,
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
},
["Interdimensionales Begleiterrepositorium"] = {
256080,
256082,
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
256073,
256074,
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
["Zombieinteraktion"] = {
255501,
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
["Guter Golem"] = {
255527,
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
255583,
255584,
255591,
265915,
377017,
1218157,
1310759,
},
["Schädelpfeife der Rastari"] = {
256090,
263018,
263597,
263598,
},
["~Monokel erschaffen"] = {
255590,
},
["Temp"] = {
255596,
},
["Barrikade zerstört"] = {
255598,
},
["~Boss Emote Passed Points 0 @ Target"] = {
255600,
},
["Mungobiss"] = {
255616,
259387,
265888,
282222,
},
["Blitzstrom"] = {
255618,
444034,
444044,
444123,
464868,
1214322,
1238691,
},
["Blutbesudelter Goldkessel"] = {
255619,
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
["Salbe benutzen"] = {
255633,
},
["Schmiede des Lichts"] = {
255650,
},
["Abrechnung des Lichts"] = {
255652,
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
["Würmer ausstoßen"] = {
255697,
},
["Sandstürmer beschwören"] = {
255703,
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
["Cosmetic - WASit02 and Drink Breakable"] = {
255756,
},
["Cosmetic - Vile Corruption Burst"] = {
255757,
},
["Najaspucke"] = {
255759,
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
463715,
463724,
},
["Rage des Fanatikers"] = {
255824,
},
["Rakeras Notizbuch"] = {
255829,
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
["Kill Credit: Ranishu Food"] = {
255877,
},
["~Koloa Käfig akzeptieren"] = {
255885,
},
["Chronist 1"] = {
255892,
},
["Vergiftete Klauen"] = {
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
["Kosmische Macht"] = {
364821,
431125,
1226232,
1242255,
1242261,
1258761,
},
["Gürtelverzauberung: Schreckenshologrammprojektor"] = {
269205,
},
["Gürtelverzauberung: Ellbogenfreiheit"] = {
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
},
["Ellbogenfreiheit"] = {
255974,
},
["Schmuckstück stehlen"] = {
255977,
288630,
337356,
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
["Illidans Kristall"] = {
256006,
256012,
256015,
},
["Elektroschocker zur Reittiermotivierung"] = {
256070,
256071,
},
["Anim Replacement: 1H to 1H Pierce"] = {
256013,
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
["Kreuzzündung"] = {
256057,
256078,
256079,
265161,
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
256107,
},
["Speerspitzenschuss"] = {
256108,
},
["PH Goblin Hovercraft (Blue)"] = {
256121,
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
["Trank der Gespensterschnelligkeit"] = {
256133,
},
["Trank der Seelenreinheit"] = {
256134,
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
256154,
256155,
},
["Drekal konfrontiert"] = {
256157,
},
["Fass tragen (Zandalari) mit Hinknien"] = {
256160,
},
["Loderndes Azerit"] = {
256493,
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
256474,
263116,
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
256214,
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
256232,
256233,
},
["Foliant des stillen Gemüts"] = {
256231,
256235,
256236,
},
["Dunkelmond-Karte des Krieges"] = {
256245,
278527,
},
["Graviertes Gefäß des Mystizismus"] = {
256247,
256248,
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
},
["Scharlachdiamantstab der Intuition"] = {
256258,
256259,
},
["Verhexter Blick"] = {
256274,
},
["Vertrag: Prachtmeeradmiralität"] = {
256275,
},
["Vertrag: Der Glutorden"] = {
256278,
},
["Vertrag: Die Sturmwacht"] = {
256281,
},
["Vertrag: Zandalariimperium"] = {
256284,
},
["Vertrag: Talanjis Expedition"] = {
256287,
},
["Vertrag: Voldunai"] = {
256290,
},
["Vertrag: Tortollanische Sucher"] = {
256294,
},
["Vertrag: Champions von Azeroth"] = {
256297,
},
["Lana'thels blutiger Federkiel"] = {
256301,
},
["Massenmahlung - Ankerkraut"] = {
256308,
},
["Gesundheitsschnitt"] = {
256309,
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
["Initialisierungssequenz"] = {
256388,
258029,
},
["Conversation: The Keepers' Keys"] = {
256392,
270489,
},
["Lebensspendende Wurzeln"] = {
269902,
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
["Hai reiten"] = {
256410,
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
["Blutschrecken"] = {
256548,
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
},
["Eulenaugenring"] = {
256511,
256516,
},
["Gezeitenamethystring"] = {
256512,
256518,
},
["Königsquarzring"] = {
256513,
256520,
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
1287477,
},
["Zappelhai"] = {
256550,
256551,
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
["Hir'eek frisst das Opfer"] = {
256562,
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
["Drustskeletthelm"] = {
256604,
},
["Knochenhaufen"] = {
256606,
256608,
256634,
256708,
256720,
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
["Jomubu nicht sehen"] = {
256654,
},
["Jomubu nicht sehen abbrechen"] = {
256655,
},
["Seelenfängertotem"] = {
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
["Singender Stahl"] = {
256709,
},
["Brennendes Arsenal"] = {
265688,
},
["Go"] = {
256712,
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
292181,
292191,
292192,
294932,
326640,
326643,
326664,
},
["Rauer Lederharnisch"] = {
256790,
},
["Trommeln des Mahlstroms"] = {
256791,
},
["Fokussierkristall"] = {
256741,
256743,
256744,
256746,
256747,
},
["Schimmerschuppentauchanzug"] = {
256792,
},
["Schimmerschuppentauchhelm"] = {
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
["Gehärtete Sturmgamaschen"] = {
256768,
},
["Nebelschuppenstiefel"] = {
256771,
},
["Nebelschuppengamaschen"] = {
256774,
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
},
["Gehärteter Sturmschlagring"] = {
256782,
256783,
},
["Konstrukt bedienen"] = {
256785,
272690,
},
["Doppelbogen der Küste"] = {
256787,
256788,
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
257233,
},
["Himmlisches Bollwerk"] = {
256816,
},
["Hauch von Erleuchtung"] = {
256818,
},
["Wütender Sturm"] = {
1235623,
1235625,
1235638,
1270809,
1296649,
},
["Smaragdblüte"] = {
257503,
365261,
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
["Eisenhinterhalt"] = {
256866,
257270,
},
["Schlagkräftig"] = {
256867,
273681,
381885,
},
["Kauernder Flüchtling"] = {
256883,
},
["Runenmal"] = {
354926,
354927,
354928,
357046,
1224842,
1224845,
1225787,
1268925,
},
["Schlemmen"] = {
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
["Glutflamme"] = {
256953,
257016,
},
["Bad Voodoo - Dummy"] = {
256956,
},
["Wasserdichter Schild"] = {
256957,
},
["Modernder Verfall"] = {
258722,
258724,
258725,
258726,
},
["Dornensperrfeuer"] = {
256962,
256964,
256965,
265760,
265761,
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
257002,
257003,
257039,
257041,
257087,
257089,
257098,
},
["Cosmetic Dead Hanging"] = {
257012,
},
["Splitterstachel"] = {
257017,
257020,
265757,
265758,
},
["Cosmetic Dead Hanging While Kneeling"] = {
257018,
},
["Cosmetic Dead Drowned (Drowned Frozen) (DNT)"] = {
257022,
},
["~Inselinitialisierung"] = {
257025,
},
["Luntenzünder"] = {
259273,
271839,
271840,
},
["Cosmetic Dead While Chanting"] = {
257029,
},
["Ruf des Schreckens"] = {
257032,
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
257047,
257060,
257061,
},
["Jähzorniges Hacken"] = {
257054,
},
["Larry Bug Test"] = {
257057,
},
["Bewaffnung"] = {
257068,
262327,
263052,
263053,
},
["Die Schwachen beherrschen"] = {
257070,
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
},
["Bestickte Tiefseehandschuhe"] = {
257118,
},
["Bestickte Tiefseebundhosen"] = {
257122,
},
["Tiefseebeutel"] = {
257125,
257126,
},
["Schlachtflagge: Geist der Freiheit"] = {
257131,
257132,
},
["Schlachtflagge: Phalanxverteidigung"] = {
257134,
257135,
},
["Schlachtflagge: Ansporn"] = {
257137,
257138,
},
["REUSE ME (DNT)"] = {
257140,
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
257201,
257202,
},
["Schmutziges Pferdekostüm"] = {
257204,
257205,
},
["Heilige Einäscherung"] = {
257206,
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
},
["Play Chapter 1 Movie (DNT)"] = {
257255,
},
["Wirbelwindsäbel"] = {
257269,
413139,
413140,
413143,
413147,
413149,
},
["Schreckensgebrüll"] = {
257275,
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
["Wolf frisst"] = {
257295,
},
["Schwarzpulverbombe"] = {
257314,
},
["~Die Dazar'ai abgeschlossen"] = {
257323,
},
["Blutschmettern"] = {
257326,
},
["Seelenwache"] = {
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
1217295,
},
["Reh frisst"] = {
257341,
},
["Unerschrockener Schlag"] = {
257345,
},
["Geschlossen"] = {
257386,
},
["~Bogen halten, Status"] = {
257389,
},
["Spitzes Schmettern"] = {
257396,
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
["Sethrak - Bewachen"] = {
257441,
},
["Tiefgrüne Umarmung"] = {
1242514,
},
["Am Haken"] = {
257452,
257459,
269032,
321768,
371314,
374184,
},
["Pterrordax befreit"] = {
257456,
},
["Fischgräten werfen"] = {
257457,
},
["Sethrak - Kampfbereit, Boss"] = {
257463,
},
["Pterrordaxjunges beschwören"] = {
257466,
},
["Seelenstarren"] = {
257467,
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
257492,
257493,
},
["Schwertwasserwirbel"] = {
257494,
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
},
["Fressender Hase"] = {
257529,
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
["Erdwüter erschaffen"] = {
257595,
},
["Azeritinfusion"] = {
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
["Pterrordax gerettet"] = {
257599,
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
259717,
259718,
259720,
272511,
274213,
280568,
410295,
410296,
410297,
410298,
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
},
["Gekonnte Schüsse"] = {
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
["Hexendoktor hat gesprochen"] = {
257623,
},
["Irdenes Zerschlagen"] = {
257629,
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
["Hat Humpen mit ätzendem Grog fallen gelassen"] = {
257698,
},
["Dissertationsseiten zu Eberhauern"] = {
257706,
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
["Unter den Tisch"] = {
257735,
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
261233,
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
322281,
},
["Wasserausbruch"] = {
257884,
395168,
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
257904,
257905,
257906,
},
["Entfesselte Wut"] = {
284883,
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
["Death Titan Floating in Space Visual"] = {
257967,
},
["Hydrieren"] = {
257982,
431683,
1279690,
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
["Pfützen suchen"] = {
258002,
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
258010,
258011,
},
["Bootsfahrt, Skeletttroll beschwören"] = {
258019,
},
["Eiterschwingennest zerfällt"] = {
258023,
},
["Doug Test - Undesaturate Aura"] = {
258028,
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
["~Aalaggro anpingen"] = {
258056,
},
["Kill Credit: Zul"] = {
258057,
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
["Argus Mythic Transform"] = {
258104,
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
["Phase Prereq - Helena's House"] = {
258145,
},
["Salzschlag"] = {
271046,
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
},
["Hut der Eisenfluträuber"] = {
258192,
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
["Hat Banner"] = {
258279,
},
["Klein Tika beschwören"] = {
258280,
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
268043,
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
363281,
374266,
375409,
376602,
377275,
377424,
377529,
381898,
382011,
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
403837,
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
["Gorilla schläft beim Erschaffen"] = {
258343,
},
["~Reverse Cast Ride Vehicle"] = {
258344,
},
["Event - Witch Trial Started"] = {
258345,
},
["~Teleport, verschwinden lassen"] = {
258351,
},
["~Kampfende Gespräch"] = {
258353,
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
323156,
},
["~Wicker Man Aura~"] = {
258402,
},
["General Trigger 4"] = {
258414,
321878,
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
["Prisoner Intro Conversation"] = {
258623,
},
["~Gefangener Outro Gespräch"] = {
258624,
},
["Quest Credit - Not All That Glitters - First Objective"] = {
258641,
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
372720,
372752,
},
["Cosmetic Blue Gem - Aura"] = {
258682,
},
["Jeremy's Test Spell"] = {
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
277072,
},
["Backup Credit - Save  Edwin, Again"] = {
258710,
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
261734,
},
["Bandagiert"] = {
258742,
},
["Blitzaufladung"] = {
258746,
434439,
457347,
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
["Leuchtkäfer"] = {
258796,
258797,
},
["Vorlage: Fokus des Juwelenhammers"] = {
258800,
},
["Argusfilter"] = {
258803,
258811,
258817,
},
["Blubbernder Kessel"] = {
1285455,
1288466,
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
328899,
329613,
},
["Entrissene Seele"] = {
258836,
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
},
["Trauern"] = {
258882,
393984,
},
["Teufelskreis"] = {
258887,
371999,
1214887,
1214890,
},
["~Outro Conversation"] = {
258895,
258937,
259119,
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
},
["Ups."] = {
258909,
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
258943,
},
["Kill Credit: Entranced Soldiers rescued"] = {
258944,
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
["Azeritkatalysator"] = {
258971,
258973,
258983,
},
["JKL - Missile Test"] = {
258975,
},
["Unbarmherzige Klinge"] = {
258978,
},
["Spezialauftrag"] = {
258997,
259058,
259067,
259078,
259080,
259081,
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
["Flugpunkt lehren: K3, Sturmgipfel"] = {
259042,
},
["Trostloser Glockenschlag"] = {
270297,
270298,
270299,
277747,
278062,
279222,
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
["Ruf des Abgrunds"] = {
259148,
264595,
264940,
446079,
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
["Jin'Tikis Fetisch"] = {
259234,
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
["Blood Absorb (DNT)"] = {
259265,
},
["Blood Infuse (DNT)"] = {
259266,
},
["Alles leuchtet!"] = {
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
},
["Harpunenangriffe"] = {
259319,
},
["Zonenauras aktualisieren"] = {
259321,
306576,
344330,
407339,
},
["Azeritformation"] = {
259326,
},
["Blutrünstiger Wirbel"] = {
259328,
},
["Gefrierender Strom"] = {
259352,
},
["Sandzone"] = {
259330,
},
["Tarnung"] = {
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
259360,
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
["Credit - Cellar Explored"] = {
259401,
},
["~Spatial Rift - HIDER"] = {
259407,
},
["Kombüsenbankett"] = {
259418,
259419,
},
["Üppiger Kapitänsschmaus"] = {
259421,
},
["Kul Tiramisu"] = {
259411,
259412,
},
["Honigglasierte Keulen"] = {
259414,
259415,
},
["Rabenbeerkuchen"] = {
259424,
259425,
},
["Sumpffisch mit Fritten"] = {
259427,
259428,
},
["Gegrillter Wels"] = {
259430,
259431,
},
["Gewürzte Lende"] = {
259433,
259434,
},
["Loakuchen"] = {
259436,
259437,
},
["Matrosenpastete"] = {
259439,
259440,
},
["Mon'Dazi"] = {
259442,
259443,
},
["Würziger Schnapper"] = {
259445,
259446,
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
["Gezeitenkris"] = {
259476,
265336,
},
["Abgründiges Leuchtfeuer"] = {
259477,
264864,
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
265163,
282214,
282216,
390382,
1253171,
},
["Ornat präsentieren"] = {
259515,
274958,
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
395479,
395484,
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
["Bloodbound Ledger - Kill Credit"] = {
259555,
},
["Schatten ergründen"] = {
259562,
266115,
283105,
301168,
},
["Client Scene Start (DNT)"] = {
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
["Belagerungsaufstellung"] = {
259585,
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
["Hezrels Schutz"] = {
259611,
},
["Urkunde der Opferung"] = {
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
264290,
270875,
274125,
},
["Warn about Bloody Apocalypse (DNT)"] = {
259617,
},
["Grausames Reißen"] = {
259618,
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
},
["Wächter beschwören - Avatar der Opferung"] = {
259663,
},
["Blutvertrag: Opferung"] = {
259665,
259666,
},
["Summon Talanji to ride Hezrel (DNT)"] = {
259667,
},
["Von Schnee verlangsamt"] = {
259669,
},
["Soak (Dest)"] = {
259671,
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
["Berserker erwecken"] = {
259733,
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
["Stein des Schicksals"] = {
259752,
},
["Panischen Stacheleber beschwören"] = {
259757,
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
["Instabile Detonation"] = {
259780,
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
259814,
259949,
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
["Zerrender Biss"] = {
259855,
},
["~Sporenkapsel von Bossfähigkeit getroffen"] = {
259862,
},
["Rohes Hühnchen"] = {
259863,
259866,
259871,
259881,
},
["Verlorenes Selbstvertrauen"] = {
259869,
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
273270,
},
["Auslöser: Herdblume entfernen"] = {
259902,
},
["Soße versprühen"] = {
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
["Stahlstiefel"] = {
259939,
},
["Treibgasbrand"] = {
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
["Carry Bottle (Monkey) With Work - Zandalari Female"] = {
259954,
},
["Carry Bottle (Skull) With Work - Zandalari Female"] = {
259955,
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
["Flammender Strom"] = {
259978,
259981,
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
["Cosmetic - SitHigh and Drink Breakable (Zandalari Bottle)"] = {
260010,
265886,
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
},
["Teufelsschneide"] = {
260059,
260063,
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
["Schwefel werfen - visuell"] = {
260071,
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
["Konfiguration: Bohrer"] = {
260189,
},
["Konfiguration: Kampf"] = {
260190,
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
1270371,
},
["Brug beschwören"] = {
260219,
},
["Guerillataktiken"] = {
260221,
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
["~Weidenbestie, Vignettenstart"] = {
260260,
260296,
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
},
["Meister der Treffsicherheit"] = {
260309,
269576,
},
["Spell Training Test"] = {
260314,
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
260359,
},
["Geschosseinschlagseffekt"] = {
260357,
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
["Schießbefehl"] = {
260404,
},
["Ende der Ansprache"] = {
260408,
263478,
},
["Versauerte Charge"] = {
260428,
},
["Goblinpionier"] = {
260413,
},
["Zuhörer fortschicken"] = {
260417,
},
["Kabumm!"] = {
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
},
["Cosmetic - SitLow and Drink Breakable (Zandalari Bottle)"] = {
260433,
280988,
},
["Urinstinkte"] = {
260440,
265952,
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
["Ausbrechende Dunkelheit"] = {
260465,
260504,
1214634,
1214638,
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
["AI Cast - Collecting"] = {
260489,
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
["~Blitzableiter kosmetisch"] = {
260528,
},
["~Blitzableiter anvisieren"] = {
260529,
},
["Fischige Hände"] = {
260537,
},
["~Blitzableitersteuerung"] = {
260540,
},
["Brennendes Gestrüpp"] = {
260541,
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
337293,
1314519,
},
["Schattenstampfen"] = {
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
["Battle of Bloodfire Ravine - Start Event"] = {
260584,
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
},
["Gedankenbenebelndes Extrakt"] = {
260616,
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
320651,
326746,
},
["Bürgermeister, Phasenausschlussaura"] = {
260656,
},
["Bürgermeister, Phasenausschlussaura beenden"] = {
260657,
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
271845,
315807,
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
["Geistermal"] = {
260775,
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
},
["Bienenkönigin ehrenhalber"] = {
260800,
},
["~Eisenvorkommen - Medium"] = {
260803,
},
["Fokussierungsiris"] = {
260805,
},
["Phase aktualisieren"] = {
260807,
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
["Leerenunterdrückung"] = {
260888,
470126,
},
["Schleichende Fäulnis"] = {
260889,
260891,
260894,
261496,
},
["Unbegrenzte Macht"] = {
260895,
272737,
},
["Seelenmanipulation"] = {
260907,
260923,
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
["Ungeziefer beschwören"] = {
261096,
261098,
},
["Credit - Chest Looted"] = {
261097,
261229,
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
["Auserlesene Ausweidung"] = {
261219,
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
["Schnurren"] = {
261364,
},
["Manakratzer"] = {
261365,
},
["Analyseimpuls"] = {
261378,
},
["Das Schwarmbewusstsein"] = {
261400,
},
["Vereintes Schwarmbewusstsein"] = {
261396,
292555,
},
["Despawn Shroom"] = {
261404,
},
["Pilz verbergen"] = {
261405,
},
["Umarmung"] = {
261407,
},
["Update Gorilla Gorge Phase"] = {
261419,
},
["Larve erschaffen"] = {
261422,
},
["Spiritueller Verjüngungstrank"] = {
261423,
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
["Liebesvoodoo - Deckungszauber"] = {
261436,
},
["Virulenter Erreger"] = {
261439,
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
270834,
},
["Allgemeiner Auslöser 6 für Selbst"] = {
261490,
},
["Um Hilfe bitten"] = {
261499,
},
["Q: 50138 Talanji anpingen - 3"] = {
261500,
},
["Q: 50138 Talanji anpingen - 2"] = {
261503,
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
["~Client-Szene"] = {
261530,
261637,
261852,
261853,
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
1218530,
},
["Geistige Stille"] = {
261547,
},
["Schreckensheulen"] = {
261560,
261718,
},
["Schaum sammeln"] = {
261554,
261555,
},
["Gravibombe 3000"] = {
261623,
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
["Plumpsklofeuer"] = {
261603,
},
["Zehrende Geister"] = {
261630,
},
["Käfigknacker"] = {
261606,
},
["Training Dummy - Ogre Male Mask"] = {
261607,
},
["Sprenggranaten"] = {
261609,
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
["Hologram-ify (Purple, 90% Alpha, No Fade In)"] = {
261627,
},
["Schneidestrahl"] = {
295904,
1226680,
},
["Sucherschuss"] = {
261649,
},
["Steinschildtrank"] = {
261635,
},
["Pterrordax füttern"] = {
261639,
261647,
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
261672,
},
["Stygischer Mahlstrom"] = {
261680,
261681,
},
["Airship Cannon Blast Cosmetic Effect"] = {
261696,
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
},
["Scheuernder Sand"] = {
261735,
274207,
278711,
1299241,
1310302,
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
["Poor Defenseless Person"] = {
261754,
261757,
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
["Rasender Rausch"] = {
261867,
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
["Sprungansturmpunkt"] = {
261940,
272747,
},
["Vergammeltes Fleisch"] = {
261942,
261945,
384953,
384961,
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
["Out of Bounds - 02 - Summon Visual: You Were Warned"] = {
262033,
},
["Kaja'mitentzug"] = {
262036,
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
},
["~Quest Bienchen summ herum abgeschlossen"] = {
262118,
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
["Wyvern beschwören"] = {
262172,
262183,
},
["Bedienstetenpause"] = {
262175,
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
["Honigelementar"] = {
262261,
},
["Flüchtiges Blut"] = {
1225044,
1225046,
1226528,
},
["Cosmetic - Cowering with Seagull on Head"] = {
262264,
262267,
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
264840,
272229,
1255268,
},
["Mörser von Burg Stromgarde"] = {
275761,
},
["Erschütterungsgranate"] = {
271793,
},
["Schockwellenstampfer"] = {
262288,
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
["Stinkendes Miasma"] = {
274409,
},
["Fäulnisanfall"] = {
274417,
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
291576,
},
["Baines Helm"] = {
262331,
},
["Letzte Frage - Informationen raushämmern"] = {
262344,
},
["Statikimpuls"] = {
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
262436,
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
["Geziefervernichter"] = {
262465,
},
["Tragbarer Bunker der Raunacken"] = {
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
},
["Cosmetic - Stink Bomb 30 sec (RMV)"] = {
262495,
},
["Sur'jans heilige Rüstung"] = {
262496,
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
["Falken beschwören"] = {
262550,
313620,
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
["Beschwertes Netz"] = {
262610,
276096,
358642,
},
["Ölbombe"] = {
262611,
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
262678,
278540,
},
["Tollkühner Stoß"] = {
262684,
},
["Großes Finale"] = {
262695,
262853,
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
277468,
},
["Duellanten anpingen"] = {
262720,
},
["Anvil Captured - Cosmetic Aura"] = {
262721,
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
["Ormhun ausgewählt"] = {
262796,
},
["Gonk Buff + Vehicle Area Trigger"] = {
262797,
},
["Amboss ausgewählt"] = {
262798,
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
["Wirbelwindbewegung befehlen"] = {
262857,
262873,
262874,
267072,
},
["Alliance Wins Point FX"] = {
311051,
},
["Horde Wins Point FX"] = {
311040,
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
275733,
275735,
},
["Bestienhaut"] = {
262885,
},
["Den Sack zumachen"] = {
262887,
262909,
275235,
},
["Anvil Chosen - Quest Complete"] = {
262891,
},
["Anvil Chosen - Clear Quest"] = {
262893,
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
["Anselm bei der Hofentdeckung anpingen"] = {
262927,
},
["Jani Cache 05 - Wrap Up 01"] = {
262936,
},
["Giftsprung"] = {
262938,
262939,
},
["Rums"] = {
262944,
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
269281,
322766,
323482,
},
["Jani Cache 03 - Wrap Up 01"] = {
262982,
266199,
},
["Cosmetic - Grilling"] = {
262988,
},
["Azeritdurchströmtes Dynamit"] = {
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
268916,
297822,
297875,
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
["Großa Jägamacka - Abbrechen"] = {
263175,
},
["Stein tragen"] = {
263184,
263203,
298319,
409788,
},
["Enter Briarback Kraul Credit"] = {
263192,
},
["Abbauhagel"] = {
263199,
263211,
},
["Steinlanze"] = {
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
["[NOT USED] Ping Rhan'ka Guardian"] = {
263210,
263273,
},
["Ride Goblin Pummeler (DNT)"] = {
263213,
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
["Blutschmaus"] = {
263801,
391386,
391389,
433537,
433825,
433827,
433828,
465275,
1308607,
1308698,
},
["Andenken drücken"] = {
263251,
},
["Die Flucht aus Sturmwind - Szenariostart"] = {
263252,
342623,
},
["Leitfähig"] = {
304063,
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
["Ereignis senden - Geister erschaffen"] = {
263366,
},
["Schauriges Erbrechen"] = {
263380,
263384,
},
["Ressource"] = {
263369,
1284946,
},
["Energiematrix"] = {
263418,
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
["Credit - Cannon Fired"] = {
263402,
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
273214,
},
["Cosmetic - Eat Sethrak Kebab (Worm)"] = {
263438,
},
["Elektrischer Kern"] = {
263445,
},
["Dummy anpingen"] = {
263451,
},
["Cosmetic - WAHang01 Breakable - With Dead"] = {
263460,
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
263504,
267761,
269439,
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
364591,
1250096,
},
["Tinte sammeln"] = {
263543,
},
["Donner herbeirufen"] = {
263600,
263603,
},
["Schaulustige des Terrorhorntrainings"] = {
263547,
},
["Tinte greifen"] = {
263548,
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
["Verzweifelte Maßnahmen"] = {
263601,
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
["Wallendes Blut"] = {
263688,
265385,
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
["Meister Eschtal beschwören"] = {
263760,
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
288642,
288644,
288653,
288654,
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
387620,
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
315198,
},
["Borsten aufstellen"] = {
263869,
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
272896,
272897,
},
["Gezacktes Kratzen"] = {
263899,
},
["Schnelligkeit der Schlange"] = {
263904,
},
["Schrecken des Krals"] = {
263906,
},
["Cosmetic - ChannelCastDirected Breakable"] = {
263907,
},
["Kill Credit - Writings"] = {
263913,
},
["Schroff"] = {
263920,
263921,
},
["Weidendienerbereitschaftsfalle"] = {
263923,
},
["Dornige Wurzeln"] = {
263930,
263931,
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
["Instabile Energien"] = {
263956,
},
["Schlangenknäuel"] = {
1290029,
1290030,
1290031,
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
298725,
298732,
},
["Vereinigung"] = {
263980,
450529,
469101,
1257987,
},
["Toxinwelle"] = {
263985,
263986,
},
["Elementarwirbel"] = {
270667,
},
["Hört meinen Ruf"] = {
271681,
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
417952,
417954,
418021,
418022,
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
374713,
374716,
374733,
384991,
416746,
},
["Beschäftigt"] = {
263998,
273302,
286945,
286975,
},
["Beflügelte Beweglichkeit"] = {
264360,
},
["Cosmetic - UseStanding (Sethrak Crystal) Breakable"] = {
264005,
},
["Zandalar Finale Scenario Launch"] = {
264009,
},
["Skeleton Freeze State"] = {
264011,
},
["Wasserfall"] = {
264014,
403529,
},
["Fließender Strom"] = {
264016,
271313,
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
["Beschwörung aufrechterhalten - O'no"] = {
264030,
},
["Krabbelnder Schwarm"] = {
264032,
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
["Rückzug mit schattenhafter Attrappe"] = {
264045,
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
["Magmaelementar freigeben"] = {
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
["Cosmetic - Thorn State"] = {
264079,
},
["Mysteriöse Schriftrolle"] = {
264081,
},
["Hornschlitzer"] = {
264084,
},
["Höllenflammen"] = {
264090,
264275,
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
},
["Speed + Transform"] = {
264100,
},
["Anschwellender Ansturm"] = {
264102,
274260,
274261,
313169,
462234,
462235,
462236,
462237,
},
["Feuerverstärkter Fetisch"] = {
264107,
264142,
},
["Verdunkelte Klinge"] = {
264110,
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
["Phasenausschluss"] = {
264152,
},
["_JKL - Scaling Damage Test"] = {
264154,
},
["Cancel Phase Exclusion"] = {
264156,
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
["Phasenverschiebung und Interaktionen aktualisieren"] = {
264261,
1290177,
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
335768,
335794,
335801,
336856,
350022,
350023,
350030,
350033,
350035,
353986,
353987,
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
264399,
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
264522,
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
264512,
},
["[NOT USED] Ping Sethrin + Thrakne Guardians"] = {
264518,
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
},
["Kriechtentakel"] = {
264528,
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
["Erstickendes Meerwasser"] = {
264703,
264714,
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
["Wegfindung"] = {
264656,
},
["Schiffe kommen in den Dungeon"] = {
264659,
},
["Faulige Verbände"] = {
264660,
},
["Durst des Raubtiers"] = {
264663,
284301,
},
["Kreis des Lebens"] = {
387228,
},
["Faulige Mandibeln"] = {
264669,
},
["Don't Fixate Me Aura"] = {
264671,
},
["~Szenenbeginn, Client: Kortheks Sturz"] = {
264674,
},
["Entfesselte Gerechtigkeit"] = {
264677,
264685,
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
264697,
},
["Timerleiste"] = {
264699,
},
["Gehärtete Schuppen"] = {
264705,
393453,
396571,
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
264713,
},
["Armor Visual - Grunt - Rank 1"] = {
264720,
},
["Alles verschlingen"] = {
264730,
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
},
["Channel Lightning From Staff - DO NOT USE"] = {
264748,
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
264766,
},
["Kriegsrolle des Schlachtrufs"] = {
264767,
},
["Funkenschritt"] = {
264765,
267287,
},
["Kriegsrolle der Seelenstärke"] = {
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
["Bindender Talisman"] = {
264836,
264860,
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
["Crow's Nest Scope (DND)"] = {
264876,
},
["Zielfernrohr des Ausgucks"] = {
264878,
264960,
264961,
},
["Knochenschreckenbau"] = {
264879,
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
["Knochenschrecken"] = {
264895,
},
["Entsetzliche Fratze"] = {
1255584,
},
["Offene Widerspenstigkeit"] = {
264897,
},
["Jump To Dest"] = {
264901,
},
["Tosende Wasser"] = {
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
264915,
},
["Gerettet"] = {
264920,
350963,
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
265061,
266470,
267019,
},
["Monelitzielfernrohr des Eifers"] = {
264957,
264964,
264966,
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
287466,
287581,
},
["Sturzwelle"] = {
1306861,
},
["Diener verschlingen"] = {
265002,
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
["Armor Visual - Axe Thrower - Rank 1"] = {
265026,
},
["Armor Visual - Tauren Warrior - Rank 1"] = {
265033,
},
["Trank brauen"] = {
265035,
265063,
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
["Talisman der Knechtschaft"] = {
265062,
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
265120,
265121,
265122,
},
["Frost-Laced Ammunition (DND)"] = {
265094,
},
["Frostversetzte Munition"] = {
265100,
265101,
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
},
["World PvP Currency"] = {
265114,
},
["Instabiler temporaler Zeitverschieber"] = {
283914,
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
["Explosionsbereit"] = {
265132,
},
["Moxi Bomb Comment"] = {
265134,
},
["Teleport: Brennadam"] = {
265136,
},
["Cosmetic - Mine Armed"] = {
265142,
},
["Winterböe"] = {
265146,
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
["Add Warp In Cosmetic"] = {
265164,
},
["Freihafener Ätzbräu"] = {
265168,
265171,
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
["Moxis Sprengstoff"] = {
265204,
},
["Stormwind Burning"] = {
265207,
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
321786,
321813,
321814,
321815,
440900,
452395,
},
["Alarmbot beschwören"] = {
265218,
265411,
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
["Tell Cleardawn to Move to Gol Osigr"] = {
265242,
},
["Stage 1"] = {
265244,
},
["Teleport: Sturmsangtal"] = {
265247,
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
["Bluttransfusion"] = {
265267,
272463,
1301672,
1301677,
},
["Kanalisationsschleim"] = {
265271,
},
["Klinge der Unendlichkeit"] = {
1226216,
1227671,
1227672,
1227675,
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
["Wrath of Azshara Object"] = {
265329,
},
["Von Pflichten entbinden"] = {
265330,
},
["Schnauzenhieb"] = {
265337,
},
["Wichtelschwarm"] = {
434474,
434476,
434479,
},
["Entweihtes Begräbnis"] = {
265342,
},
["Krötenplage"] = {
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
265402,
265437,
},
["Sandstrahlen"] = {
265367,
275364,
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
["Marching Death Trigger"] = {
265381,
},
["Gebet der Loa: Regeneration"] = {
265382,
},
["Winterwinde"] = {
265383,
},
["Tod bedingt Leben"] = {
265384,
},
["Zone der Schmerzen"] = {
265386,
},
["Rituelles Opfer"] = {
265387,
279968,
279972,
279974,
1259785,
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
},
["Versteinerte Weidenrute"] = {
265413,
},
["Schwarzfausts Verdammnisklinge"] = {
265414,
},
["Nagajagd"] = {
265417,
265564,
268597,
273574,
},
["Trübklinge von Shahram"] = {
265419,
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
["Permanent Feign Death On Spawn"] = {
265448,
},
["Kind clonen"] = {
265453,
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
["Müll fressen"] = {
265509,
},
["Geistentzug"] = {
337705,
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
},
["Raptorgestalt"] = {
283966,
},
["Terrorhorngestalt"] = {
284018,
},
["Blutschlund"] = {
265533,
},
["Faulige Galle"] = {
265537,
265538,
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
["Blasenbeschuss"] = {
445412,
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
["Ertränkende Tiefe"] = {
265621,
265634,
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
["Interaktion mit Maokkas Kiste"] = {
265643,
},
["Kill Credit: Ask Pa'ku for Help"] = {
265645,
},
["Passphrase"] = {
265652,
265756,
},
["Ziel schröpfen"] = {
265653,
},
["Negationsgriff"] = {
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
["Der Aufräumer kommt!"] = {
265671,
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
265682,
325836,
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
265744,
},
["Vorriks Reittier"] = {
265732,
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
267172,
279516,
279517,
280324,
280325,
288289,
},
["Zurückgeholte Kugel"] = {
265755,
},
["Gold speien"] = {
1306736,
},
["Details für Goliathentzug"] = {
265777,
265778,
265779,
},
["Azeritpräsenz"] = {
265782,
288187,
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
["Ladung ansammeln"] = {
265912,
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
["Fisch anbieten"] = {
265936,
},
["9.0 Blacksmithing - Crafted Reagent 05"] = {
265938,
},
["9.0 Blacksmithing - Crafted Reagent 06"] = {
265939,
},
["Credit - Flowers Placed"] = {
265944,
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
1290378,
1291597,
1291618,
1309413,
1309426,
1309488,
1309491,
},
["Energiekern"] = {
265989,
313104,
313106,
313107,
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
["Azerite Test Missile Chest"] = {
266007,
},
["Graben..."] = {
266014,
},
["Chaosfunke"] = {
266022,
},
["Widerlicher Geruch"] = {
266033,
},
["Hanging Corpse Visual"] = {
266038,
},
["Abwassereruption"] = {
266043,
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
["Charged Bolt Protection Aura"] = {
266060,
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
272829,
},
["Kreuzfeuerraketen"] = {
266182,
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
["Regelmäßiges Energetisieren"] = {
266255,
415092,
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
["Erschöpfte Seele"] = {
266316,
},
["Acquire Alchemist Phase Exclusion Aura"] = {
266456,
},
["Acquire Alchemist Phase Exclusion Aura Cancel"] = {
266458,
},
["Azeritabsorbierung"] = {
266461,
267655,
284977,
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
266478,
266482,
266485,
266489,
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
["Essenz des Sturms"] = {
266491,
},
["Ashton spoken to Credit"] = {
266492,
},
["Einstampfen"] = {
266495,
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
["Blitzableitersteuerung"] = {
266513,
},
["Koordinierter Angriff"] = {
266779,
360969,
361735,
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
["Halbstarkes Reittier"] = {
266922,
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
279955,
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
["Sturmerfüllt"] = {
266980,
278583,
},
["Am Tau ziehen"] = {
266984,
},
["Statue umgeworfen"] = {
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
["Schattenhafte Säbel"] = {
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
["Heart of Azeroth Scene (DNT)"] = {
267070,
268798,
},
["G'huuns Verseuchung"] = {
267080,
267103,
},
["Zur Arena gehen"] = {
267082,
},
["Minigame Failure Visual"] = {
267084,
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
["Dunkle Inspiration"] = {
267157,
274264,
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
301841,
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
["Plankenhindernis"] = {
267307,
},
["Macht der Leere"] = {
267312,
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
["Harlans schmierige Würfel"] = {
267337,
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
361527,
372454,
},
["Vorriks Bollwerk"] = {
267347,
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
267425,
267442,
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
267379,
438980,
438997,
439003,
439005,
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
["Waycrest Manor - Horde Intro RP"] = {
267446,
},
["JKL - Grow"] = {
267450,
},
["Ride Battle Krolusk - Player (Reverse Cast)"] = {
267451,
},
["Waycrest Manor - Alliance Intro RP Part 01"] = {
267460,
},
["Zu Tode geschockt"] = {
267463,
},
["Waycrest Manor - Alliance Intro RP Part 02"] = {
267469,
},
["Entfesselte Funken"] = {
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
["Berserker Assist Teleport"] = {
267491,
},
["Metdusche"] = {
267507,
},
["Richtung anzeigen"] = {
267497,
324798,
324800,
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
["Schnitterstrudel"] = {
267531,
272377,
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
["Waycrest Manor - Waycrests Defeated (Alliance)"] = {
267597,
},
["Abgeschlossener Erfolg"] = {
267613,
270325,
1276229,
},
["Macht verleihender Ast"] = {
267614,
},
["Teleport: Silithus"] = {
269799,
453374,
},
["AI Cast - Destroy Suppression Gate"] = {
267623,
},
["Unterdrückungstor zerstören"] = {
267624,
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
452096,
452100,
},
["~Nazmir-Intro abgeschlossen"] = {
267635,
},
["Sturmritual"] = {
267644,
},
["~Schattenhaftes Portal - visuell"] = {
267638,
},
["Orgelgeschosse"] = {
267643,
267646,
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
["Knolligs Ansturm"] = {
267668,
267670,
},
["Kosmetische Geschossverwandlung"] = {
267669,
},
["Winde des Krieges"] = {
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
270673,
270674,
283311,
},
["~Jagdendegespräch"] = {
267689,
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
["Rütteln"] = {
267764,
},
["Flugpunkt lehren: Fähre - Der Osthafen"] = {
267765,
},
["~Brackish Void Base Cosmetic"] = {
267766,
},
["Eisenlager"] = {
267773,
282551,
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
["Bot AI Regroup Advert"] = {
267808,
},
["Verteidigungsraster"] = {
267810,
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
268099,
268103,
},
["Bewohner des ersten Raums"] = {
267814,
},
["Finstere Entschlossenheit"] = {
268074,
269507,
},
["Bewohner des zweiten Raumes"] = {
267817,
},
["Bewohner des dritten Raumes"] = {
267819,
},
["Nahjeens Lied"] = {
267822,
},
["Azeritwunde"] = {
285629,
},
["Cosmetic - WAHang01 (With Shackles) Breakable"] = {
267827,
},
["Zauljinflasche"] = {
267828,
},
["Schlüsselsteinkarte festlegen: Finsterherzdickicht"] = {
1237297,
},
["Gegenwind"] = {
267836,
267842,
387793,
389495,
},
["Höhlenrückstoß"] = {
267837,
},
["Als \"Schlecht\" markieren"] = {
267843,
1316988,
},
["Geborgener Helm"] = {
267876,
},
["Unterwegs"] = {
413832,
418261,
418264,
424382,
},
["Wundenbinder"] = {
270677,
},
["Konzentrierte Heilung"] = {
272258,
},
["Retter"] = {
270679,
},
["Kräftigende Kühle"] = {
272275,
},
["Flüchtige Erholung"] = {
272570,
272572,
289362,
},
["Schnelligkeitszauberschutz"] = {
267902,
},
["Gesegnete Omen"] = {
271818,
},
["Synergetisches Wachstum"] = {
272087,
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
},
["Zombie Appear (DNT)"] = {
267906,
267908,
267909,
267910,
},
["Herz von Azeroth"] = {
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
["Brennende Seelen"] = {
268045,
268047,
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
["Tell Cesi to Move into Cove"] = {
268073,
},
["Aura der Gleichgültigkeit"] = {
268077,
268080,
},
["Tilgende Läuterung"] = {
268089,
269051,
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
["Leerhäscher"] = {
268175,
},
["Carry Statue (Mogu Golden)"] = {
268179,
},
["Windritual"] = {
268195,
274440,
297981,
298006,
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
268369,
268371,
},
["General Trigger 'A\" (Self and Summons - 50 Yds)"] = {
268213,
},
["Fleisch aufschlitzen"] = {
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
["Brieffledermaus der Nazmani"] = {
268235,
268410,
},
["Schiffbrechersturm"] = {
268236,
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
431130,
1248019,
},
["Spross von G'huun beschwören"] = {
268262,
268266,
268268,
271813,
},
["Wracking Bolt Ping"] = {
268272,
},
["Tiefenschmettern"] = {
268279,
},
["Kraft der Reinheit"] = {
268286,
},
["Turboboost"] = {
268288,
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
},
["Wechselnde Verkleidung"] = {
268312,
274305,
},
["Raptorenschlund"] = {
268313,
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
["Sprungrückzug"] = {
269036,
272418,
},
["Maßband"] = {
268349,
},
["Zorn der See"] = {
268350,
},
["NLC Game Object Test"] = {
268360,
},
["Fliegen?"] = {
268372,
},
["Fliegen ist schwer"] = {
268374,
},
["Brann beschwören"] = {
268376,
268377,
285073,
},
["Ping Dread Captain"] = {
268383,
},
["Abandon Quest: Out Like Flynn"] = {
268384,
},
["Ansteckende Überreste"] = {
268385,
},
["Extraktor aktivieren"] = {
268389,
285835,
285853,
},
["Mentalangriff"] = {
296537,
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
["Range Check Prevention"] = {
268442,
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
["Böenwindspiel"] = {
268518,
},
["Machthandel"] = {
268519,
},
["Relikt der Schöpfer"] = {
268520,
},
["Trollschreck"] = {
268521,
},
["Tangling des Primalisten"] = {
268522,
},
["An nichts fehlen"] = {
268534,
},
["Prämiert"] = {
268536,
},
["Belichtung"] = {
268547,
},
["Leuchtender Honigtopf"] = {
268558,
},
["Rikals Ritualperlen"] = {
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
},
["Goblinkatalysator"] = {
268607,
},
["Potenzmanipulator"] = {
268609,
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
},
["Diemetradonraserei"] = {
268619,
},
["PH Verse Buff - Zuldazar"] = {
268622,
},
["Haifischbiss"] = {
268623,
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
},
["Mit Jamboyas Boot fahren"] = {
268716,
268881,
},
["NOT USED"] = {
272714,
276706,
319936,
319939,
323410,
325023,
327890,
327892,
327894,
339972,
340112,
438768,
460616,
},
["Jamboyas Boot"] = {
268720,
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
["Conversation: Enter Harbormaster's Office"] = {
268759,
},
["Wirbelnder Strom"] = {
268779,
},
["Vom Schiff springen"] = {
268770,
},
["Despawn Victoria & Taelia"] = {
268773,
},
["Instabile Munition"] = {
268963,
268976,
268986,
268995,
},
["Schlachtrüstung der Amani"] = {
268776,
},
["Schaufeln"] = {
268782,
419874,
1261280,
},
["Kapitän vom Schiff werfen"] = {
268784,
},
["Getreidesack tragen"] = {
268799,
279563,
1232067,
},
["Scharfer Fangzahn"] = {
268803,
},
["Conversation: First Dirt Pile Removed"] = {
268806,
},
["Spiritueller Hammer"] = {
268807,
268809,
268813,
},
["Instabile Mutation"] = {
409876,
},
["Drustvar Dungeon WQ Controller"] = {
268814,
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
268854,
268855,
268856,
268878,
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
268895,
},
["Maries Paket abgeholt"] = {
268889,
},
["Meisterliche Navigation"] = {
268898,
268899,
268900,
268902,
},
["Tödliche Navigation"] = {
268904,
268905,
268906,
268908,
},
["Unbeirrbare Navigation"] = {
268910,
268911,
268912,
268914,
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
["Gischtvernebeltes Leinennetz"] = {
268982,
},
["Tiefseenetz mit Haken"] = {
268983,
},
["Irdene Klaue"] = {
268967,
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
269060,
269084,
},
["Kanonensequenz"] = {
268981,
286326,
286387,
},
["Eingang des Letztwindlagers"] = {
268992,
},
["Skelette schließen sich Vulpera an"] = {
268997,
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
269094,
269095,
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
},
["Wächteraura von Genn"] = {
269030,
},
["Schwere Munition"] = {
273710,
273715,
378910,
441960,
441990,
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
269064,
},
["Schriftrolle des Entriegelns"] = {
269063,
269065,
},
["Viq'Goths Zorn"] = {
269073,
277528,
277529,
277534,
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
["Cosmetic Beguiled"] = {
269121,
},
["Gürtelverzauberung: Miniaturisierter Plasmaschild"] = {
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
["Rowing (Right)"] = {
269236,
269240,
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
346523,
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
["Trägt Festmahl"] = {
269398,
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
["Plattenstulpen des ehrenhaften Kämpfers"] = {
269421,
},
["Plattenstiefel des ehrenhaften Kämpfers"] = {
269424,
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
},
["Bocken"] = {
269445,
},
["Plattentaillenschutz des ehrenhaften Kämpfers"] = {
269448,
},
["Plattenarmschützer des ehrenhaften Kämpfers"] = {
269451,
},
["Schild des ehrenhaften Kämpfers"] = {
269458,
},
["Entersäbel des ehrenhaften Kämpfers"] = {
269464,
},
["Deckstampfer des ehrenhaften Kämpfers"] = {
269470,
},
["Zorn des ehrenhaften Kämpfers"] = {
269476,
},
["Stangenwaffe des ehrenhaften Kämpfers"] = {
269479,
},
["Flatterlingkescher"] = {
269482,
277376,
277402,
277433,
278562,
},
["Herd"] = {
269483,
},
["Sporen geben"] = {
269491,
335876,
},
["Zügel anziehen"] = {
269492,
368621,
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
},
["Lederstulpen des ehrenhaften Kämpfers"] = {
269519,
},
["Ledergamaschen des ehrenhaften Kämpfers"] = {
269522,
},
["Ledertaillenschutz des ehrenhaften Kämpfers"] = {
269525,
},
["Lederarmschützer des ehrenhaften Kämpfers"] = {
269528,
},
["Kettentreter des ehrenhaften Kämpfers"] = {
269531,
},
["Kettenstulpen des ehrenhaften Kämpfers"] = {
269534,
},
["Kettengamaschen des ehrenhaften Kämpfers"] = {
269537,
},
["Kettentaillenschutz des ehrenhaften Kämpfers"] = {
269540,
},
["Kettenarmschützer des ehrenhaften Kämpfers"] = {
269543,
},
["Bogen des ehrenhaften Kämpfers"] = {
269552,
},
["Mutter aller Qualen"] = {
269555,
},
["Schießerei"] = {
269557,
},
["Federleichter Zauberfaden"] = {
279184,
},
["Diskreter Zauberfaden"] = {
269559,
279183,
},
["Bindungen des Schicksals"] = {
269561,
270649,
270650,
},
["Zu Gorak Tul teleportieren"] = {
269562,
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
269594,
270647,
},
["Satinumhang des ehrenhaften Kämpfers"] = {
269596,
},
["Satinstiefel des ehrenhaften Kämpfers"] = {
269599,
},
["Satinfäustlinge des ehrenhaften Kämpfers"] = {
269602,
},
["Satinhose des ehrenhaften Kämpfers"] = {
269605,
},
["Satingürtel des ehrenhaften Kämpfers"] = {
269608,
},
["Satinarmschienen des ehrenhaften Kämpfers"] = {
269611,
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
272736,
274734,
281441,
281451,
281458,
283211,
283362,
283384,
283718,
298207,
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
1257155,
1257156,
1257158,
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
},
["PH Crit Buff - Zuldazar 2"] = {
269717,
},
["Diskombobulator des ehrenhaften Kämpfers"] = {
269724,
},
["Sturmstahlvernichter des ehrenhaften Kämpfers"] = {
269727,
},
["Teleport nach teleportieren"] = {
269730,
},
["Intuitionsstab des ehrenhaften Kämpfers"] = {
269734,
},
["Alpharaubtier"] = {
269737,
},
["Event - Spawn Villagers"] = {
269738,
},
["Geätztes Gefäß des ehrenhaften Kämpfers"] = {
269740,
},
["Säubern"] = {
269743,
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
["Kaja'mitschub"] = {
269783,
285476,
},
["Blutwelle"] = {
274040,
274050,
1225117,
1225146,
1225156,
1226527,
},
["Seelenerschütternder Blick"] = {
269797,
},
["Keine Lauffeuerabklingzeit"] = {
269802,
},
["No Wildfire Cooldown Proc Trigger"] = {
269804,
},
["Explosive Verderbnis"] = {
269805,
275756,
275759,
275781,
277082,
},
["Aufbruch nach Lordaeron - Warteschlange"] = {
269807,
},
["Wicker Army Client Scene Aura"] = {
269812,
},
["Cancel Grip Checker"] = {
269814,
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
["Conversation: Nisha's Bargain"] = {
269826,
},
["Teleport: Thalyssra"] = {
269829,
276290,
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
["Überwältigender Stoß"] = {
269882,
274511,
},
["Ungezügelte Macht von Zem'lan"] = {
269883,
},
["Rückstände der Boshaftigkeit"] = {
269885,
},
["Kochzeit"] = {
269887,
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
["Vergammelnder Pilz"] = {
269909,
269913,
},
["Warme Milch trinken"] = {
269920,
270466,
},
["Wachsame Verteidigung"] = {
269928,
1257546,
},
["Mutterchaos"] = {
269929,
280982,
},
["Brennadam Square Phasing"] = {
269933,
},
["Terrorflamme"] = {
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
["Hut D Credit"] = {
269963,
},
["Hut E Credit"] = {
269964,
},
["Grube der Verzweiflung"] = {
269965,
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
["Verteidigungsbeschuss"] = {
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
["Door FX"] = {
270154,
},
["Seelensäule"] = {
270158,
270159,
},
["The Siren's Call: Teleport 1"] = {
270164,
},
["Gefräßigen Barsch beschwören"] = {
270172,
},
["Die Sirenenlied: Szene abspielen"] = {
270175,
280060,
},
["Magni heranteleportieren"] = {
270180,
},
["Einhundert Schläge"] = {
270190,
270191,
},
["Portal Effect: Silithus"] = {
270192,
278490,
},
["Blasentotem"] = {
273358,
297902,
},
["Elementarbindungen"] = {
297713,
},
["Schuss aus nächster Nähe"] = {
298017,
},
["Mikrojetpack GG-118"] = {
270198,
296420,
296426,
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
375603,
1235621,
},
["Magni Communication"] = {
270230,
},
["Übler Zauberschutz"] = {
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
["Pheromonbombe"] = {
270327,
271015,
},
["Schlangenfresser"] = {
270324,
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
["Distanzierender Stoß"] = {
270358,
270359,
},
["Bohrer schwingen"] = {
270364,
},
["Goblinfleischwolf"] = {
270375,
270376,
},
["Zerschlagender Stoß"] = {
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
297227,
297259,
},
["Summon Ai'twen, Reset"] = {
270391,
},
["Play RTC: SSC"] = {
270393,
},
["Prisoner Wagon Visual"] = {
270396,
},
["Geisterwasser"] = {
297903,
},
["Entfesselte Wurzeln"] = {
297595,
},
["Messerscharfe Blätter"] = {
270404,
},
["Feuergranate"] = {
270418,
},
["Tempelverteidigung begonnen"] = {
270420,
},
["An Land"] = {
270426,
},
["Todesphase"] = {
297169,
},
["Winter's Kiss - Quest Kill Credit"] = {
270441,
},
["Nahrhafte Mixtur"] = {
270442,
277288,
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
["Omnihexenkanalisierung"] = {
270452,
},
["Steineruption"] = {
273772,
273773,
377394,
387045,
},
["Seismische Kraft"] = {
375015,
378053,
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
386758,
386769,
},
["Winterkuss - Wechseln"] = {
270512,
},
["Seismischer Aufruhr"] = {
270514,
334338,
334498,
337595,
342569,
},
["Azeritbeschuss"] = {
456896,
456897,
456977,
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
["Tentakel auftauchen lassen"] = {
308349,
316347,
316348,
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
280712,
280713,
},
["Verbleibende Verteidigungszeit"] = {
270587,
},
["Rumpfbruch"] = {
270590,
},
["Stachelige Blätter"] = {
270594,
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
["Toki Talk Intro"] = {
270612,
},
["Die Sturmwacht"] = {
270616,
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
270645,
270646,
},
["Ai'twens halbe Ausrüstung beschwören"] = {
270664,
},
["Arkandresche"] = {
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
["Zul Despawn Cosmetic Trash"] = {
270692,
},
["Giftige Stechklinge"] = {
270698,
271329,
},
["Schrecken beschwören"] = {
270700,
},
["Geisterwirbel"] = {
270718,
},
["Gefrorene Welle"] = {
288504,
},
["Seelengebundene Armee"] = {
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
["Ping Buzzards"] = {
270724,
},
["Lagerwaren"] = {
270727,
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
["Juwelenbesetzter Kneifer"] = {
270866,
},
["Bleibendes Gift"] = {
270869,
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
["Blitz kanalisieren"] = {
270890,
},
["Textabklingzeit der Totenglocke"] = {
270900,
},
["Seelen binden"] = {
284276,
284280,
297020,
297021,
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
},
["Kodokriegsbestie"] = {
270983,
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
324108,
348749,
},
["Pestrufers Sterbefix"] = {
271018,
},
["Lauffeuerinfusion"] = {
271014,
271615,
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
["Cosmetic - Human Male Kul Tiran Spyglass"] = {
271087,
},
["Reinigender Brunnen"] = {
271094,
},
["Rezans glänzendes Auge"] = {
271102,
271103,
},
["Das Auge des Schlächters"] = {
271105,
},
["Anstechen"] = {
271108,
271114,
271186,
272378,
1215411,
},
["Felsbrocken abwerfen"] = {
271138,
},
["Raubein eskortieren"] = {
271157,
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
277769,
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
271519,
271636,
271714,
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
271410,
271416,
},
["PvP Supply Drop Open - Horde Wins (Drustvar)"] = {
271427,
},
["Spawn Neutral Crate On Ground"] = {
271429,
},
["Testgeschoss"] = {
415884,
},
["Ruhezeit"] = {
271431,
},
["Spawn Air Drop (Crate with Parachute)"] = {
271436,
},
["Schaufelklatscher"] = {
271442,
273604,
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
["Darbringungsmarkierung platzieren"] = {
271463,
},
["Handkanone abfeuern"] = {
271766,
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
["Kristalliner Panzer"] = {
271537,
271538,
271539,
},
["Ablative Abschirmung"] = {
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
271559,
},
["Auftrieb"] = {
271558,
271560,
},
["Wehklagen"] = {
1252796,
},
["Balsamierungsflüssigkeit"] = {
271563,
1306083,
},
["Flüssigkeit verschütten"] = {
271566,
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
["Dummy Aura: Tar Puddle"] = {
271635,
},
["Shul-Nagruth Eye Tentacle Visuals"] = {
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
["Holzpferd reiten"] = {
271704,
},
["Tieing a Prisoner Cosmetic"] = {
271706,
},
["Elementarschmettern"] = {
391304,
},
["Instabiler Ausstoß"] = {
334191,
336408,
336413,
336467,
339257,
1226111,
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
["Kiste"] = {
271767,
271773,
},
["Tobsuchtsenergieleiste"] = {
271771,
},
["Azeritschmettern"] = {
271779,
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
["Schlachtfeldreparatur"] = {
271797,
271800,
},
["Zwacken"] = {
271799,
},
["Blanke Messer"] = {
271806,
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
1217551,
},
["Bestie entfesseln"] = {
271883,
},
["Seitenhieb"] = {
271886,
},
["Abgründiger Beschuss"] = {
271888,
},
["Blutstatik"] = {
271890,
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
["Teleport: Thros"] = {
271921,
1285987,
},
["Azeritkanone"] = {
273378,
277750,
282689,
284398,
284576,
286917,
304191,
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
["Lache der Dunkelheit"] = {
272024,
273360,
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
},
["Zahnradgetriebene AZ3-R1-T-Schutzbrille"] = {
272059,
},
["Bionische AZ3-R1-T-Zweistärkenbrille"] = {
272062,
},
["Orthogonale AZ3-R1-T-Optik"] = {
272065,
},
["Anhaltendes Licht"] = {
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
["Verlorene Seele freilassen"] = {
272116,
},
["Gunst von Gonk"] = {
272118,
277236,
},
["Gunst von Pa'ku"] = {
272119,
277124,
285976,
},
["Segen des Banners"] = {
272120,
},
["Gunst von Akunda"] = {
272121,
277146,
},
["Gunst von Bwonsamdi"] = {
272122,
277237,
278296,
285981,
},
["Gunst von Kimbul"] = {
272123,
277163,
285978,
},
["Drachenfrucht"] = {
272124,
},
["Dämpfer magischer Störungen"] = {
280732,
280733,
280734,
},
["Gunst von Krag'wa"] = {
272128,
277119,
278297,
285979,
},
["Aufbruch nach Lordaeron"] = {
272129,
272130,
},
["Game Object Position Finder"] = {
272135,
},
["Eisensalve"] = {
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
["Kanone reiten"] = {
272137,
},
["Reverse Ride Cannon SPECIAL"] = {
272138,
},
["Mythische Eier aktivieren"] = {
272139,
},
["Verschleierte Sicht"] = {
272145,
},
["Despawn Brother Alen"] = {
272152,
},
["AI Cast - Drain Power"] = {
272153,
},
["Send Event: Start Boss Fight"] = {
272154,
272155,
},
["Credit Dummy"] = {
272169,
},
["Mehrfachschlitzer"] = {
272172,
},
["Rutschsprung"] = {
272173,
},
["Der Weg is' frei"] = {
272185,
},
["Azeritentladung"] = {
272190,
272191,
274310,
277317,
277345,
285237,
},
["Gefräßiger Biss"] = {
272192,
},
["Shrink and regrow (2.5 sec)"] = {
272195,
},
["Rachsüchtigen Geist beschwören"] = {
272201,
},
["Investigation Target Visual"] = {
272204,
272217,
272218,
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
["Knolle ziehen"] = {
272207,
},
["Knolle entwurzelt"] = {
272209,
},
["Fragwürdige Knolle"] = {
272211,
},
["Farmhand Ping"] = {
272223,
},
["AI Cast - Unlocking Cage"] = {
272224,
},
["Aufsperren"] = {
272225,
352846,
403008,
},
["Nest beschützen"] = {
272235,
},
["Schlund der Tiefe"] = {
272243,
},
["Havarie"] = {
272245,
},
["Rollende Fangzähne"] = {
272249,
},
["Zitternde Erde"] = {
272250,
272255,
},
["Zwergengroll"] = {
272259,
},
["Zorn der Kriegsmatrone"] = {
272266,
},
["Dunkle Essenz"] = {
272277,
},
["Gehärteter Sturmbalg"] = {
272278,
},
["Raus aus der Kanone"] = {
272286,
},
["Unerwünschte Erinnerung"] = {
272287,
272371,
},
["Kopfgeld ausgesetzt"] = {
272295,
272296,
},
["Cosmetic - Guard Stance while Walking"] = {
272298,
273268,
275258,
},
["Rakjan der Ungebrochene"] = {
272299,
273979,
},
["Zu Rakjans Spitze zurückkehren"] = {
272300,
273983,
280980,
},
["Vorriks Ansturm"] = {
272305,
},
["Kill Credit: Burn Stockpiles"] = {
272306,
},
["Sethrak Missiles (Spiral Vortex)"] = {
272307,
},
["Sethrak Explosion (Final Barrier Death)"] = {
272308,
},
["Gegenstände erstellen"] = {
272309,
},
["Siegel des unerbittlichen Schicksals"] = {
272311,
272314,
},
["Zuls Zorn"] = {
272313,
},
["Trank schlucken"] = {
272315,
},
["Zur Leviathanspanne teleportieren"] = {
272316,
},
["Dragon RP Flight Exclusion Aura"] = {
272317,
},
["Dragon RP Flight Exclusion Aura Cancel"] = {
272318,
},
["Send Event - Vorrik Gets Charged Up"] = {
272319,
},
["Kill Credit: Meijani Protected"] = {
272321,
},
["Conversation: Akunda's Blessing"] = {
272330,
},
["Tragen abbrechen"] = {
272334,
},
["Zersplitterte Erinnerung"] = {
272339,
},
["Post Boss 3 Convo"] = {
272340,
},
["Azerit ablassen"] = {
272349,
},
["Fäuste des Belagerungsbrechers"] = {
272353,
},
["Überquellende Macht"] = {
272360,
405069,
405189,
405191,
1223650,
1223651,
1223663,
1225204,
1232112,
1232473,
1251892,
1252936,
},
["Seelenrückgewinnung"] = {
272365,
},
["Zallestrasza bitten, die Kanalisierung zu beenden"] = {
272372,
},
["Ankunda's Bite Charging 0"] = {
272381,
},
["In der Warteschlange"] = {
272386,
},
["Kanone halten"] = {
272389,
},
["Kriegskroggs beschwören"] = {
272390,
272391,
},
["Kriegskroggs rufen"] = {
272392,
},
["Die Vergessene Höhle"] = {
272395,
},
["Kill Credit: Jamil"] = {
272400,
},
["Kill Credit: Jol"] = {
272401,
},
["Bwonsamdis Schatten"] = {
272403,
},
["Neuformungszustand"] = {
272406,
272408,
},
["Harpune einholen"] = {
272412,
272413,
272416,
},
["Akunda's Bite Spawn Dummy Visual"] = {
272414,
},
["Despawn Bwonsamdi and Torga Summons"] = {
272417,
272833,
},
["Oben an den Aufzug teleportieren"] = {
272419,
281598,
284953,
},
["Artillerieaufklärer"] = {
304913,
},
["Bund von Arathor beschwören"] = {
272423,
272424,
},
["Kugeltötung"] = {
272431,
},
["Überkopfangriff"] = {
272432,
403573,
403612,
403734,
},
["Teufelsbiss"] = {
272435,
},
["Schredderklinge"] = {
272437,
272444,
},
["Vielgesichtiger Biss"] = {
272439,
},
["Bestickter Tiefseesatin"] = {
272440,
},
["Questgeber beschwören"] = {
272448,
},
["Leitende Klingen"] = {
272452,
272453,
},
["Goal (Kelp)"] = {
272459,
},
["Knochiger Aufwärtshaken"] = {
272461,
},
["Undurchsichtige Sande"] = {
272462,
272464,
},
["Kroluskreittier beschwören"] = {
272465,
},
["Ruf des Giftzahns"] = {
272473,
272474,
},
["AE Credit"] = {
272479,
},
["Wurzelattacke"] = {
272486,
272489,
272490,
},
["Hexengespenst rufen"] = {
272494,
272500,
},
["Barrikade beseitigen"] = {
272499,
272509,
272514,
},
["Return Home START Aura"] = {
272501,
},
["Return Home Remove START Aura"] = {
272503,
},
["Kräuterkundefalle - Schiffswrackteile"] = {
272510,
},
["Kill Credit: Pull Lever"] = {
272515,
},
["Kill Credit: Get Dressed"] = {
272517,
},
["Blutroter Biss"] = {
272518,
},
["Credit Conversation"] = {
272519,
},
["Fail Conversation"] = {
272521,
},
["Aus Aufzug aussteigen"] = {
272524,
},
["Zerlegbar"] = {
272529,
323964,
},
["Zerlegt"] = {
272530,
302019,
313781,
},
["Köder werfen"] = {
272531,
272534,
272548,
295793,
451854,
},
["'Als \"Schlecht\" markieren' abbrechen"] = {
272532,
},
["Unnatürliche Dunkelheit"] = {
272537,
},
["Regensturm"] = {
272538,
},
["Rakeras Schild"] = {
272545,
},
["Bananenraserei"] = {
272546,
272547,
274936,
274941,
274942,
275132,
},
["Aura: Can Click Pot"] = {
272549,
},
["Aura: Can Click Small Bowls"] = {
272550,
},
["Aura: Can Click Powder"] = {
272551,
},
["Aura: Can Click Sea Urchin Brine"] = {
272552,
},
["Aura: Can Click Scroll"] = {
272553,
},
["Kill Credit: Big Jar"] = {
272555,
},
["Bronhavn-Szene"] = {
272556,
},
["Kill Credit: Scroll"] = {
272557,
},
["Kill Credit: Spices"] = {
272558,
},
["Kill Credit: Urchin Brine"] = {
272559,
},
["Kill Credit: Pot"] = {
272560,
},
["Jol beschwören"] = {
272561,
},
["Cosmetic - WAHang01 Breakable - With Shackles"] = {
272562,
},
["Jamil beschwören"] = {
272563,
},
["Toki Talk Leave End"] = {
272565,
},
["Klingenblüte"] = {
278883,
},
["Flüchtiger Treibstoff"] = {
272568,
273199,
444355,
},
["Köder fressen"] = {
272569,
},
["Trigger Lilian"] = {
272573,
},
["Kroggbiss"] = {
272576,
},
["Signalisieren"] = {
272578,
272580,
},
["Entzündlicher Treibstoff"] = {
272584,
277735,
},
["Biss des Stahls"] = {
272585,
},
["Sea Mine Toss Activate"] = {
272589,
},
["A Ping"] = {
272595,
},
["B Ping"] = {
272596,
},
["Quest 51696 abbrechen"] = {
272597,
},
["Sea Mine Activate Remove Aura"] = {
272598,
},
["Criteria 1 Complete"] = {
272599,
},
["Criteria 2 Complete"] = {
272600,
},
["Criteria 3 Complete"] = {
272601,
},
["Criteria 4 Complete"] = {
272602,
},
["Criteria 5 Complete"] = {
272603,
},
["Reverse Cast Ride Vehicle, Seat 2 (Do Not Face)"] = {
272606,
},
["Unerträglicher Blick"] = {
272635,
272653,
},
["Auf Transportschiff"] = {
272623,
},
["Toki Talk Leave Early"] = {
272624,
},
["Tortollanerkind beschwören"] = {
272629,
272630,
},
["Zermalmendes Prügeln"] = {
272631,
},
["Teleport nach Tiragarde"] = {
272636,
274191,
},
["Kiro beschwören"] = {
272637,
317991,
},
["Cosmetic - Alpha State 20%"] = {
272638,
},
["Cosmetic - Alpha State 30%"] = {
272639,
},
["Cosmetic - Alpha State 35%"] = {
272640,
},
["Cosmetic - Alpha State 15%"] = {
272641,
275236,
},
["Hühnertritt"] = {
272645,
},
["Das Schlachtenglück wenden"] = {
272649,
272650,
},
["Begleiter kommandieren"] = {
272651,
},
["Bilge Rat Party Intro Conversation"] = {
272660,
281340,
},
["Spielercharaktere vor 'Seelenernte' warnen"] = {
272661,
},
["Eisenhaken"] = {
272662,
454546,
},
["Blood Clone Cosmetic"] = {
272663,
340292,
},
["Burning Soul Cosmetic Visual"] = {
272666,
},
["Blood Clone Cosmetic Death"] = {
272667,
},
["Hemet Nesingwary"] = {
272671,
},
["'Begleiter kommandieren' überschreiben"] = {
272676,
},
["Zähigkeit des Bären"] = {
272679,
388035,
392956,
},
["Blutdampf"] = {
272680,
},
["Tiefe Schnitte"] = {
272685,
1267216,
},
["Rastakhans Geist beschwören"] = {
272687,
},
["Geist wiederherstellen"] = {
272688,
272694,
},
["Blutholzverwüster verlassen"] = {
272691,
272692,
},
["[DNT] Flight to Leave Boost Scenario"] = {
272701,
},
["Cancel Aura: Rastakhan's Spirit"] = {
272702,
},
["Voodoorache beschwören"] = {
272706,
},
["Auf Krolusk steigen"] = {
272715,
},
["Gezackte Kiefer"] = {
272726,
},
["Eisige Zitadelle"] = {
272719,
272721,
272723,
},
["Start Conversation - Kiro Mount"] = {
272720,
},
["Bei Vorriks Zuflucht angekommen"] = {
272727,
},
["Interact (Summon Battle Krolusk WAT)"] = {
272729,
},
["Ride WAT Battle Krolusk - Player (Reverse Cast)"] = {
272730,
},
["Schwärende Verdammnis"] = {
272739,
272741,
},
["Kill Credit: Kiro In Camp"] = {
272740,
},
["Lauffeuerstreubombe"] = {
272743,
272744,
272760,
336896,
336900,
},
["Urzeitliche Wut"] = {
272748,
272749,
272753,
},
["Dornen beschwören"] = {
272752,
},
["Boss Emote + Screen Shake"] = {
272754,
},
["Herzblut"] = {
272762,
272763,
272764,
},
["Sarg beschwören"] = {
272765,
278170,
278171,
},
["Consumer Servant Ping"] = {
272768,
},
["Trigger Attack Me"] = {
272769,
272849,
},
["8.0 Underrot Dungeon - Sporecaller Zancha -  Achievement Add Visual"] = {
272773,
},
["Sonnentotem"] = {
272779,
272784,
},
["Loot Bag"] = {
272789,
},
["Kochendes Bräu"] = {
272797,
},
["Entweihte beschwören"] = {
272800,
272803,
},
["Verteidiger von Arathor beschwören"] = {
272808,
},
["Armbrustschützen von Arathor beschwören"] = {
272809,
},
["Getreuen von Arathor beschwören"] = {
272810,
},
["AI Cast - Repairing"] = {
272812,
272814,
320085,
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
["Ohrenbetäubender Aufprall"] = {
272825,
279006,
339415,
383613,
},
["Loaschlag"] = {
272826,
},
["Zähflüssiger Sabber"] = {
272828,
},
["Send Event - Rhan'ka Runs Into Dead Man's Pass"] = {
272832,
},
["Send Event - Rhan'ka Runs into Dead Man's Pass"] = {
272835,
},
["Die Schwachen niedertrampeln"] = {
272837,
272838,
},
["Soul Count - First Check"] = {
272839,
},
["Armbrustschützen der Entweihten beschwören"] = {
272841,
},
["Fußsoldaten der Entweihten beschwören"] = {
272842,
},
["Schattenpriester der Entweihten beschwören"] = {
272843,
},
["Send Event - Rhan'ka Runs out of Dead Man's Pass"] = {
272845,
},
["\"Die Herrin der Lügen\" annehmen"] = {
272846,
},
["Trigger Prototype Shredder"] = {
272850,
},
["Schredder bedienen"] = {
272851,
283035,
288616,
},
["Aufseher rufen"] = {
272852,
272854,
},
["Minenarbeiter befreien"] = {
272855,
},
["Cosmetic Thin Man Begging"] = {
272860,
},
["Kumpel rufen"] = {
272861,
},
["Klinge aus tausendfach gefaltetem Stahl"] = {
272864,
272865,
456790,
456791,
},
["Streifende Sterne"] = {
272872,
},
["Anweisungsanzeige - Links"] = {
272876,
},
["Anweisungsanzeige - Vorwärts"] = {
272878,
},
["Anweisungsanzeige - Rechts"] = {
272879,
},
["Anweisungsanzeige - Schießen"] = {
272882,
},
["Angezapftes Fass"] = {
272884,
272900,
},
["Anweisungsanzeige - Löschen"] = {
272886,
},
["Annäherung an Gonk"] = {
272889,
},
["Zermürbende Brillanz"] = {
272892,
},
["Kettenschuss"] = {
272902,
272905,
},
["Gewehr plündern"] = {
272907,
},
["Geteilte Kraft"] = {
272908,
},
["Bremsen"] = {
272910,
372217,
},
["Set Post-Fight Phase"] = {
272912,
},
["Jungleweb Victim Freed (Reverse Cast)"] = {
272914,
},
["Credit - Alliance  Stuff  Destroyed"] = {
272918,
},
["Slow Fall + Safe Fall"] = {
272921,
310963,
348053,
},
["Blutrülpser"] = {
273666,
273668,
273678,
},
["Flammen des Eifers"] = {
272933,
272934,
},
["Summon Stalker"] = {
272939,
},
["Warteschlange für Inseln (PvP)"] = {
272946,
272947,
},
["Rammelvolles Haus"] = {
272948,
272949,
},
["PvP"] = {
272950,
},
["Effect"] = {
272951,
},
["Regelmäßig"] = {
272952,
328005,
328759,
331360,
336104,
1236817,
},
["Zulsan's Skull (On Scorpid)"] = {
272953,
},
["Schatzrätsel aktivieren"] = {
272954,
},
["Gebündeltes Eis"] = {
272969,
272970,
},
["Bollwerk des Lichts"] = {
272977,
},
["Eruptionsgewitter"] = {
272980,
272981,
},
["Blasenfalle"] = {
354625,
},
["Schmerz genießen"] = {
272985,
272986,
343011,
343014,
1265857,
},
["Die Schwestern auf den Weg schicken"] = {
272984,
},
["Großes Schlangentotem"] = {
272988,
285172,
},
["8.0 Carry Cannon Ball"] = {
272990,
},
["Zündende Zunge"] = {
273005,
273006,
},
["Mogurunenwand"] = {
273020,
},
["Doug Test - Akunda"] = {
273021,
},
["Azerit"] = {
273023,
273459,
273460,
283255,
},
["Atem des Märtyrers"] = {
273032,
273034,
},
["Beschworenen Kämpfer töten"] = {
273037,
365893,
},
["Violette Mogurune"] = {
273041,
},
["Letzten Befehl löschen"] = {
273042,
},
["Treibstoff sammeln"] = {
273043,
273044,
},
["Schredderbeschwörung aufrechterhalten"] = {
273049,
},
["Berserkerunterstützung: Teleport"] = {
273051,
},
["Headhunter Assist Visual"] = {
273052,
273053,
},
["Boss besiegt, auflösen"] = {
273054,
},
["Frühstücksbuffet"] = {
273057,
},
["Goldhauergast"] = {
273058,
},
["Ritualzauber"] = {
273060,
},
["Zolani beschwören"] = {
273064,
},
["Rezan beschwören"] = {
273065,
},
["Deckung: Alle beschwören"] = {
273066,
},
["Rude Ping to Zallestrasza"] = {
273067,
},
["Zallestrasza Stuns Rude DK"] = {
273068,
},
["Ping Units 01"] = {
273069,
},
["Ping Units 02"] = {
273070,
},
["Schatzjäger beschwören"] = {
273071,
273072,
273079,
273080,
273091,
273092,
},
["Auf den Schwanz achten"] = {
273073,
},
["Ritual Effects"] = {
273087,
},
["Non DK Finale Ping to Zallestrasza"] = {
273094,
},
["8.0 Carry Large Chest"] = {
273097,
},
["8.0 Carry Two Chest Stack"] = {
273098,
},
["Zahnloser Ede, Kommentar"] = {
273099,
},
["Hacki die Häckslerin, Kommentar"] = {
273100,
},
["Balduin die Spürnase, Kommentar"] = {
273101,
},
["Moxi, Schatz der Eisenfluträuber, Kommentar"] = {
273102,
},
["Eisernes Erwachen"] = {
273103,
},
["Hidden Tracking Explosive Aura"] = {
273106,
},
["RowStand- Right  (DNT)"] = {
273107,
},
["RowStand- Left  (DNT)"] = {
273108,
},
["~Energieleiste kosmetisch"] = {
273111,
},
["Ermächtigtes Blutsimulakrum"] = {
273114,
274411,
},
["Distance Test"] = {
273117,
},
["Kratertotem"] = {
273118,
},
["Friedlich"] = {
273126,
},
["Abandon Q:51696"] = {
273127,
273128,
},
["Inspirierende Flamme"] = {
273130,
},
["Verjüngende Anmut"] = {
273131,
},
["UINUSED"] = {
273132,
},
["Aalstromschlag"] = {
273133,
},
["Stärkende Auren"] = {
273134,
},
["Schild des Königs"] = {
273139,
},
["Heilender Hammer"] = {
273142,
},
["Teleport: Die Unerforschte Insel"] = {
273144,
273688,
},
["Sengklingen"] = {
273145,
},
["Rezans Furor"] = {
273153,
273792,
273794,
281834,
429229,
429233,
},
["Rezans Befehl"] = {
273154,
},
["Frei"] = {
273161,
},
["Archaeology Test FX"] = {
273162,
},
["Gesegneter Sprung"] = {
273164,
273170,
273174,
},
["Teleport: Warteschlange für Kriegsfront der Horde"] = {
273166,
},
["Rescue NOT USED"] = {
273168,
},
["Automatischer Abschluss"] = {
273169,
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
["Wütendes Blut"] = {
273172,
},
["Cosmetic - SitGround (With Shackles) Breakable"] = {
273175,
},
["Abschorfen"] = {
273197,
275686,
},
["Garona Sheathe"] = {
273190,
273201,
},
["Schütteln"] = {
273193,
289539,
307743,
317511,
428780,
428783,
428784,
},
["Hanging Cosmetic"] = {
273194,
},
["Adler beschwören"] = {
273196,
},
["Sound Spell Template"] = {
273200,
},
["Wave Wall Creation"] = {
273202,
},
["Freier Himmel"] = {
273216,
},
["Mitfühlende Lebenskraft"] = {
273217,
},
["Blasenbefreiung"] = {
273219,
},
["Wildblut"] = {
273220,
},
["Zonenauswahl für Stützpunkt in Kul Tiras"] = {
273227,
},
["Wahl: Der Tiragardesund"] = {
273228,
},
["Wahl: Drustvar"] = {
273229,
},
["Wahl: Das Sturmsangtal"] = {
273230,
},
["Wildes Starren"] = {
273232,
343311,
343312,
},
["Höllische Rüstung"] = {
273237,
273238,
320331,
},
["Funkenwall"] = {
273241,
273242,
273252,
},
["Claim Embassy - Cancel Scene"] = {
273246,
347126,
},
["Funkenwälle"] = {
273249,
},
["Hungriger Schlund"] = {
273254,
273255,
},
["Duellteleport"] = {
273260,
273269,
274374,
277819,
277820,
277821,
},
["Totes Huhn"] = {
273261,
},
["Dunst der Wut"] = {
273263,
273264,
},
["Instabile Kapseln"] = {
273271,
273285,
287928,
},
["Polarisiertes Feld"] = {
273272,
273274,
1311792,
},
["Tierbegleiter beschwören"] = {
273277,
},
["Nazmir Melee Add Energy Controller"] = {
273281,
},
["Latentes Gift"] = {
273284,
273286,
},
["Annähern"] = {
273287,
311756,
355114,
1262747,
1294585,
1294587,
1294588,
},
["Pochender Impuls"] = {
273288,
},
["Technik des Sonnenaufgangs"] = {
273292,
273298,
273299,
275673,
},
["'Falscher Fuffziger' abbrechen"] = {
273303,
},
["Ride Bubble Bunny"] = {
273305,
},
["Bubble Bunny"] = {
273306,
},
["Wohl und Wehe"] = {
390786,
},
["Activate Object - Custom0"] = {
273317,
},
["Activate Object - Custom1"] = {
273318,
},
["Hirnsturm"] = {
273327,
273330,
288460,
},
["Überquellende Nebel"] = {
273334,
273348,
388511,
388512,
388513,
},
["Vorheizen"] = {
273332,
273333,
},
["No Siege Tower Target"] = {
273336,
},
["Ungezähmte Wildheit"] = {
273339,
372943,
},
["Wilde Krallen"] = {
273340,
},
["Remove ImmunePC"] = {
273342,
},
["Meisterhafte Instinkte"] = {
273349,
},
["Griff des Winters"] = {
273347,
},
["Linkes Auge aktivieren"] = {
273351,
},
["Rechtes Auge aktivieren"] = {
273352,
},
["Koordinierte Wiederherstellung"] = {
273353,
},
["Arkanes Abfangen"] = {
273356,
},
["Macht des Mondes"] = {
273389,
273390,
},
["Eruptionstotem"] = {
273373,
273377,
},
["Jaina and Zul RTC"] = {
273374,
273375,
},
["Herz von Azeroth heilen"] = {
273376,
},
["Claim Embassy - Thalyssra"] = {
273380,
},
["Errichten"] = {
273381,
273382,
},
["Trigger Goblins"] = {
273383,
},
["Vorschau auf Zandalar"] = {
273387,
273603,
},
["Drachenschwingenbindungen"] = {
273392,
},
["Teleport ins Sturmsangtal zur Meereswacht"] = {
273408,
279495,
279579,
},
["Rache der Nacht"] = {
273419,
273424,
},
["Ölfässer sammeln"] = {
273427,
},
["Azerite Residue Credit"] = {
273441,
},
["Hut des Trollhändlers entfernen"] = {
273447,
},
["Mulchender Schlag"] = {
273450,
},
["Stählerner Sturm"] = {
273454,
273455,
382953,
},
["Defekter Elektroschock"] = {
273457,
},
["Kanu beschwören"] = {
273458,
},
["Erschütternde Hiebe"] = {
273468,
273469,
387624,
387625,
389975,
},
["Schraubenschlüssel"] = {
273471,
413733,
1216845,
},
["Ausmerzung"] = {
337071,
339371,
383344,
},
["Zufälliges Schrumpfen"] = {
273474,
},
["Macht des Windes"] = {
273484,
273535,
},
["Power of Wind (DNT)"] = {
273487,
},
["Leerenessenz aktivieren"] = {
273494,
},
["Auslöschungsschlag"] = {
273675,
},
["Cosmetic Candle Rune"] = {
273497,
},
["Erfrischende Sporen"] = {
273498,
273500,
},
["Raging Tornado (DNT)"] = {
273503,
},
["Elementar reiten"] = {
273518,
273519,
},
["Unausweichliches Ableben"] = {
273522,
334319,
363466,
364452,
364453,
},
["Umbralohe"] = {
273524,
405798,
},
["Grabungsschlag"] = {
273527,
273534,
273566,
1233144,
1233159,
1233184,
},
["Orcpeon: Schleichen"] = {
273528,
},
["Untertauchen nach 'Grabungsschlag'"] = {
273531,
},
["Brennender Zauberschutz"] = {
273533,
},
["Abgründiges Portal"] = {
273544,
273587,
277607,
277608,
314032,
},
["Sekrettransfusion"] = {
273556,
},
["Ölsammlung"] = {
273562,
},
["Großer Sack mit Azerit"] = {
273564,
},
["Töten"] = {
273567,
318147,
318204,
327772,
327774,
355269,
442424,
470483,
470501,
},
["Mit Blut betrieben"] = {
273568,
},
["Verdreschen"] = {
273569,
},
["Rasende Hiebe"] = {
273570,
273577,
},
["Standard Shot - Loaded"] = {
273571,
},
["Cluster Shot - Loaded"] = {
273573,
},
["Azerit tragen"] = {
273583,
},
["Wächterkobrajunges beschwören"] = {
273600,
},
["Knochengräber"] = {
273605,
},
["Schlag der Schildwache"] = {
273610,
},
["Islands Scene - Horde Start"] = {
273613,
},
["Teleport: Zuldazar"] = {
273617,
274051,
278127,
281344,
281350,
281352,
},
["Islands Scene - Horde End"] = {
273618,
},
["Rotmaw Cosmetic Spawn in Burrow"] = {
273620,
},
["Rotmaw Cosmetic Spawn in Burrow Cancel"] = {
273621,
},
["Die Macht is' unsa!"] = {
273690,
273691,
},
["Energie aufzehren"] = {
273628,
},
["Horde Intro Conversation"] = {
273629,
},
["Horde Outro Conversation"] = {
273631,
},
["Hölzerner Schlaghammer"] = {
273634,
},
["Guardian Self Ping"] = {
273635,
},
["Alliance Outro Conversation"] = {
273636,
},
["Alliance Intro Conversation"] = {
273637,
},
["Rakete zum Grabhügelfriedhof"] = {
273645,
},
["Dornenfontäne"] = {
273650,
301940,
},
["Seismischer Sprung"] = {
273654,
273656,
320789,
1215242,
},
["Leiche"] = {
273655,
273659,
},
["Parasitäre Anhaftung"] = {
273667,
},
["Kill Credit: Tend Plants"] = {
273669,
},
["Krogg beschwören"] = {
273670,
273687,
274791,
},
["AI Cast - Watering"] = {
273679,
},
["Durchtriebene Intrigen"] = {
273684,
273685,
273703,
},
["Brennende Spinnen"] = {
273689,
273693,
273698,
},
["Bloodthirsty Crawg Spawn Vis"] = {
273692,
},
["Teleport: Boralus"] = {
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
["Islands Scene - Alliance Start"] = {
273696,
},
["Islands Scene - Alliance End"] = {
273697,
},
["Lord Waycrest Dummy Absorb"] = {
273699,
},
["Gießen"] = {
273700,
274500,
1242776,
1253015,
},
["Zusätzlichen Nahkampfgegner beschwören"] = {
273707,
273708,
},
["Nazmani Crusher Spawn Vis"] = {
273711,
},
["Gunst der Stunde!"] = {
273714,
},
["Zisternenexplosion"] = {
273725,
273726,
273729,
273730,
273737,
273738,
},
["Inselexpeditionen"] = {
273741,
},
["Self Destruct Check"] = {
273744,
},
["Update Player Phase/Auras After 3 Sec"] = {
273752,
},
["Drustvar Credit"] = {
273758,
},
["Tiragarde Credit"] = {
273759,
},
["Stormsong Credit"] = {
273760,
},
["Zuldazar Credit"] = {
273761,
},
["Nazmir Credit"] = {
273762,
},
["Vol'dun Credit"] = {
273763,
},
["Leerenquell"] = {
273780,
277591,
},
["Leerenabsorption"] = {
273783,
273786,
273788,
},
["Ping Nathanos"] = {
273795,
273796,
285189,
289249,
},
["Maokkas Schnitzarbeit"] = {
273798,
},
["Aus dem Gebäude teleportieren"] = {
273804,
273805,
273806,
273807,
273808,
276698,
281840,
},
["Blasrohr der Sethrak"] = {
273812,
},
["Anhänger: Falstad Wildhammer"] = {
273814,
},
["Unkenurne"] = {
273815,
},
["Anhänger: Arkanistin Valtrois"] = {
273816,
},
["Intaktes Terrorhornjungtier"] = {
273817,
},
["Spross von Rezan"] = {
273818,
273821,
273828,
},
["Schröpfendes Totem"] = {
273819,
},
["Cancel Aura: Maintain Lost Farmer (CAM)"] = {
273820,
},
["Nathanos beschwören"] = {
273822,
277445,
289953,
},
["Nathanos ist in der Nähe"] = {
273824,
},
["Geheimnisse der Tiefe"] = {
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
["Schmutzige Transfusion"] = {
273835,
},
["Seelentresor"] = {
273851,
},
["Tanz der Toten"] = {
273852,
},
["Zusammengeflickter Wiedergänger"] = {
273854,
},
["Fetisch des gequälten Geistes"] = {
273855,
},
["Nazmani Bloodhexer Spawn Vis"] = {
273861,
},
["Zusätzlichen Zaubergegner beschwören"] = {
273862,
273863,
},
["Geladene Spitze"] = {
273864,
},
["Schredderklauen"] = {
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
["Stein beschwören"] = {
273876,
},
["Trackingquests löschen"] = {
273885,
273886,
273888,
},
["Ruf des Blutes"] = {
273889,
273893,
274098,
274099,
274119,
274122,
},
["Summon Nathanos and Trigger"] = {
273895,
},
["Dornenhieb"] = {
273900,
},
["Fläschchen des zurückgelassenen Gebräus erschaffen"] = {
273903,
},
["Stahlklauenfallen"] = {
273904,
},
["Stahlklauenfalle"] = {
273905,
273908,
273909,
},
["Lightning Visual 1"] = {
273906,
},
["Water Visual 1"] = {
273912,
},
["Die Andere Seite"] = {
273917,
},
["Exit Jamboya Boat Early"] = {
273923,
277514,
},
["Cosmetic - Perched Pterrordax"] = {
273924,
},
["Hindernder Haken"] = {
273930,
},
["Anhänger: Schattenjäger Ty'jin"] = {
273931,
},
["Rezeptschritt"] = {
273932,
},
["Gut einfetten"] = {
273934,
},
["Disarm Cosmetic"] = {
273943,
},
["Leerensalve"] = {
1230903,
1242171,
},
["Alchemische Toleranz"] = {
273956,
},
["Blutbadspritzer"] = {
273958,
273961,
277089,
277090,
},
["Eischnee schlagen"] = {
273960,
273962,
},
["Ein Schuss Vanille"] = {
273963,
},
["Mehlstaubwolke"] = {
273967,
273968,
},
["Milch quirlen"] = {
273969,
},
["Anhänger: Hobart Wurfhammer"] = {
273971,
},
["Anhänger: Magister Umbric"] = {
273972,
},
["Anhänger: John J. Keeshan"] = {
273973,
},
["Wille des Loas"] = {
273974,
},
["Kristallbrechen"] = {
273986,
315146,
352836,
},
["Zähler hinzufügen"] = {
273990,
},
["Geschwindigkeit der Geister"] = {
273992,
},
["Ich gehe angeln"] = {
273993,
},
["Kristallaura"] = {
273998,
315145,
},
["Firestick Cosmetic"] = {
273999,
},
["Eisenfluträuber rufen"] = {
274002,
},
["Geschmolzene Größe"] = {
274003,
},
["Curse of Jani Clean-up"] = {
274010,
274011,
},
["Anhänger: Kelsey Stahlfunken"] = {
274013,
},
["Anhänger: Lilian Voss"] = {
274015,
},
["Flammeneruption"] = {
274022,
413361,
},
["Ping Summons: End Rakjan WQ"] = {
274026,
},
["Treffsicherer Schrumpfstrahl"] = {
274031,
},
["Trigger Blood Wave"] = {
274033,
274039,
},
["Cosmetic - Tidesage Book"] = {
274046,
},
["Lady's Fate Reset on Abandon"] = {
274058,
},
["Ripp-Zapp"] = {
274059,
},
["Der Schachzug des Königs"] = {
274060,
},
["Monströses Brüllen"] = {
274065,
303192,
399024,
1262497,
},
["The King's Gambit - Abandon"] = {
274066,
},
["Taloc Barrier Visual"] = {
274067,
},
["Eisige Ansteckung"] = {
274071,
},
["Kaktusstich"] = {
274077,
},
["Eitermacht"] = {
274373,
},
["Blutzecke verschwinden lassen"] = {
274082,
},
["Klingenwirbelwind"] = {
274090,
},
["Mushroom Visual Aura"] = {
274091,
294496,
347529,
},
["Cosmetic Self - Roll -> Run"] = {
274096,
},
["Loaenergie"] = {
274097,
},
["Belagerungsmaschinenaufstellung"] = {
274101,
},
["Hordenwahl"] = {
274107,
},
["Leitfähige Kugeln"] = {
274110,
274111,
},
["Gleiter abwerfen"] = {
274116,
274139,
274189,
},
["Belagerungskanonenbombardement"] = {
274117,
279478,
},
["Tod des Meerespriesters"] = {
274130,
},
["Schwarzzahnblutwein anbieten"] = {
274131,
},
["Fahlhain Hell anbieten"] = {
274132,
},
["Mildenhallmet anbieten"] = {
274133,
},
["Hakenkapschnaps anbieten"] = {
274134,
},
["Brennadamer Apfelbranntwein anbieten"] = {
274135,
},
["Bitteren Finsterwurzelwodka anbieten"] = {
274136,
},
["\"Aurora Borealis\" anbieten"] = {
274137,
},
["Schaumigen Majorskaffee anbieten"] = {
274138,
},
["Trübes Wasser"] = {
274152,
},
["Wasserschritt"] = {
274154,
274157,
274159,
276907,
276908,
},
["Beschlagener Gürtel des Terrorhorns"] = {
274162,
},
["Im Boot fahren (Horde)"] = {
274161,
},
["Kontrollierende Wasser"] = {
274163,
274164,
},
["Leitung deaktivieren"] = {
274166,
},
["Bevorstehende Dunkelheit"] = {
274169,
},
["Earth Visual 1"] = {
274171,
},
["Earth Visual 2"] = {
274173,
},
["Sturmfeder beschwören"] = {
274176,
274178,
},
["Nature Visual 1"] = {
274177,
},
["Permanent Feign Death (Blood Pool)"] = {
274182,
},
["Nature Visual 2"] = {
274188,
},
["Weltquestboot (Horde)"] = {
274193,
},
["Boat Ride (Exit)"] = {
274194,
274497,
},
["Wasserbomben abwerfen"] = {
274197,
},
["Zul P1 Energy Controller"] = {
274198,
},
["Zul Override Display Power"] = {
274199,
},
["Sturmfeders Zauber-UI beschwören"] = {
274200,
1250311,
1290940,
},
["Sturmfeder beschwören, zurücksetzen"] = {
274204,
1250312,
1290942,
},
["Erschöpfte Energie"] = {
274205,
},
["Depth Charges (On Boat)"] = {
274211,
},
["Depth Charges (On Land)"] = {
274214,
},
["Ornat des Rückenwinds"] = {
274216,
},
["Tücke der Seeschwestern"] = {
274218,
},
["Gewand des Giftbisses"] = {
274219,
},
["Getrennter Loa"] = {
274221,
},
["Validierung abgeschlossen"] = {
274222,
274223,
},
["Ranishus Abgang"] = {
274224,
},
["Rüstung des Donnergrollens"] = {
274225,
},
["Statischer Blitz"] = {
1227639,
1227641,
1227642,
1227778,
1227793,
},
["Rastakhans Eskortensteuerung"] = {
274227,
},
["Sandsturmplatte"] = {
274233,
},
["Auf dem Ranishu reiten"] = {
274238,
},
["Rasende Kampfplatte"] = {
274239,
},
["Ungezügelte Raserei"] = {
451276,
},
["The King's Gambit - Clean up"] = {
274241,
},
["Kill Credit: Vision of Sailor's Memory"] = {
274244,
},
["Verderbte Leere"] = {
274247,
},
["Storm Feather Return Home Aura"] = {
274250,
},
["Storm Feather Return Home Remove Aura"] = {
274251,
},
["Statischer Ausstoß"] = {
274258,
},
["Thorns Visual 1"] = {
274263,
},
["Essenz von Rakera"] = {
274266,
},
["Essenz von Kaja"] = {
274267,
},
["Thorns Visual 1 Target"] = {
274268,
},
["Essenz von Vorrik"] = {
274269,
},
["Blutwellen"] = {
274270,
},
["Lilians Beute"] = {
274273,
},
["Eber reiten"] = {
274275,
},
["Aggro Ping"] = {
274286,
373732,
373749,
373755,
373758,
},
["Blutiger Zauberschutz"] = {
274288,
274301,
},
["Azerit formen"] = {
274300,
274319,
},
["Fire Visual Pygmy 1"] = {
274303,
},
["Fire Visual Pygmy 2"] = {
274304,
},
["8.0 Nazmir - Uldir Raid Exterior - Fog Creature - Cosmetic"] = {
274307,
},
["Fußsoldaten beschwören"] = {
274308,
},
["Blutiger Verheerer"] = {
274309,
274312,
274313,
274314,
},
["Scharfschützen beschwören"] = {
274316,
},
["Priester beschwören"] = {
274317,
},
["Ritter beschwören"] = {
274320,
},
["Blut verspritzen"] = {
465856,
465859,
},
["Auf Rakete reiten"] = {
274332,
274510,
},
["Loakampf"] = {
274335,
},
["Ping Nest"] = {
274340,
},
["Seelentreiber"] = {
274344,
274345,
274346,
389711,
391234,
},
["Leerenwirkung des Gezeitenweisen"] = {
274347,
},
["Ihr seid als Nächstes dran!"] = {
274350,
390925,
},
["Rezans Raserei"] = {
274351,
274352,
},
["Eikceps beschwören"] = {
274427,
},
["Kanonenziel"] = {
274354,
},
["Ausbrechendes Blut"] = {
274358,
},
["Requiem des Abgrunds"] = {
274359,
274364,
274365,
274367,
},
["Salzwasserschild"] = {
274360,
},
["Fear Trigger"] = {
274361,
},
["Ausgebrochenes Blut"] = {
274363,
},
["Sanktum"] = {
274366,
274368,
274369,
},
["Maries frischgebackene Kekse"] = {
274375,
274376,
},
["Fiese Tricks"] = {
274377,
314599,
},
["Unheimlicher Schutz"] = {
274379,
1284604,
1324100,
},
["Rattenfallen"] = {
274383,
274384,
274386,
274389,
295942,
295943,
295944,
295945,
},
["Sonnenflamme"] = {
274398,
420238,
428673,
},
["Duellantensprint"] = {
274400,
281074,
1214778,
1214779,
1214784,
},
["Halford beschwören"] = {
274402,
},
["Water Visual 2"] = {
274403,
},
["Water Visual 2 Target"] = {
274404,
},
["Water Visual 3"] = {
274405,
},
["Flame Cosmetic"] = {
274407,
},
["Erhebende Sande"] = {
274410,
},
["Cast Spell - Return to Shore"] = {
274415,
274504,
},
["Dschungelfuror"] = {
274425,
274426,
},
["Idejs Tod"] = {
274428,
},
["Leerenbodenrisse"] = {
274439,
},
["Totentanz"] = {
274442,
274443,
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
390713,
393969,
459567,
459572,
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
["Unfehlbare Sicht"] = {
274445,
274446,
274447,
386876,
386877,
386878,
474738,
},
["Get Threat List and Gain Power"] = {
274449,
},
["Betrinken"] = {
274451,
274469,
},
["Hält eine Schere"] = {
274457,
},
["Die Herzkammer"] = {
274461,
},
["Freischaltungsszenario starten"] = {
274462,
279743,
279815,
},
["Zul Test Aura"] = {
274468,
},
["Trash Chute Visual State"] = {
274470,
},
["Nervige Schädlinge"] = {
274473,
},
["Auf Fledermaus reiten"] = {
274474,
},
["Skelettraptor beschwören"] = {
274478,
},
["Servants of the Darkness: Huln Highmountain Transform while in Vehicle for Voice"] = {
274479,
},
["Skelettraptor"] = {
274480,
},
["Minions of the Darkness: Oenia Skyhorn Transform while in Vehicle for Voice"] = {
274481,
},
["Roll Dash UNUSED"] = {
274482,
},
["Water Visual 4"] = {
274489,
},
["Ride Boat (Alliance)"] = {
274492,
},
["World Quest Boat (Alliance)"] = {
274495,
},
["Peitscherimbiss"] = {
274498,
},
["Zum Fressen gern!"] = {
274499,
},
["Unteroffizier Elkmar beschwören"] = {
274506,
},
["Gefreiten James beschwören"] = {
274508,
},
["Mutated Mass Cast Slow"] = {
274517,
},
["Warchief's Command: Thousand Needles!: Horde - Unlearned Taxi Orgrimmar --> Mudsprocket"] = {
274518,
},
["Corruption Pod Death Visual"] = {
274519,
},
["Cosmetic, Mining State"] = {
274524,
},
["Dynamite - Override Aura"] = {
274528,
},
["Flamethrower - Override Aura"] = {
274529,
},
["Dynamite - Cancel Override Aura"] = {
274531,
},
["Flamethrower - Cancel Override Aura"] = {
274532,
},
["Ihr schmeckt eklig!"] = {
274533,
},
["Warchief's Command: Tanaris!: Horde - Unlearned Taxi Orgrimmar --> Gadgetzan"] = {
274538,
},
["Sprache der Alten"] = {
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
274676,
287588,
287591,
287592,
1213826,
1267080,
1267081,
},
["Pflanzenexplosion!"] = {
274541,
},
["Ekliger Bis"] = {
274555,
},
["INTERNAL BOT - 30 Sec Drain"] = {
274557,
},
["Münzen fallen lassen"] = {
274572,
},
["Schockstart"] = {
274579,
},
["Dotted Circle Cosmetic"] = {
274580,
323745,
323747,
},
["Warchief's Command: Un'Goro Crater!: Horde - Unlearned Taxi Orgrimmar --> Marshal's Stand"] = {
274581,
},
["Sturmgewitterstoß"] = {
274583,
274585,
},
["Sprintrolle"] = {
274584,
},
["Stärkende Nebel"] = {
274586,
},
["Absturzprotokoll"] = {
274587,
274588,
288949,
288950,
},
["Warchief's Command: Silithus!: Horde - Unlearned Taxi Orgrimmar --> Cenarion Hold"] = {
274589,
},
["Peitscherzerstörung"] = {
274592,
},
["Ehre erweisen"] = {
274595,
381256,
},
["Meisterlicher Feuerschlag"] = {
274597,
274598,
},
["Trollkanu"] = {
274600,
274602,
279476,
290634,
290635,
292912,
},
["Valkyr beschwören"] = {
274601,
},
["Vengeance for Vol'jin - Wrap Up 01"] = {
274604,
},
["Rückstoß von Talocs Blutschild"] = {
274607,
283842,
},
["Im Tod verbunden"] = {
274611,
},
["Vengeance for Vol'jin - Wrap Up 02a: Summon Talanji"] = {
274613,
},
["Vengeance for Vol'jin - Wrap Up 02b: Summon Rokhan"] = {
274614,
},
["Segen des Offiziers der Gezeitenweisen"] = {
274615,
274618,
},
["In Verlassenen verwandeln"] = {
274626,
},
["Azeritkiste tragen"] = {
274627,
},
["Geringer Segen der Eisenflanke"] = {
274631,
},
["Schmiedeforschung"] = {
274637,
},
["Rasende Explosion"] = {
274645,
274648,
},
["Cosmetic Wind State"] = {
274649,
},
["Spielercharakterdetektor"] = {
274651,
330005,
335911,
458456,
1216816,
1306371,
1322282,
},
["Schwarzer Kabelstrahl"] = {
274671,
},
["Eiserner Wall - Aufgeben"] = {
274684,
},
["Symbol der Angst"] = {
274685,
},
["Beine machen"] = {
274692,
274694,
274695,
274696,
},
["Ort erraten"] = {
274699,
},
["Staubspur"] = {
274702,
},
["Lektrisches Aufladen"] = {
274704,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab, Left Hand)"] = {
274705,
},
["Vorriks Stab (rechte Hand)"] = {
274706,
},
["Ping Summons: End Ranishu Control"] = {
274707,
},
["Gestohlener Himmelsruferstab"] = {
274708,
},
["Himmelsruferstoß"] = {
274709,
},
["Leere entfesseln"] = {
274710,
274711,
},
["Ruf der Königin"] = {
274715,
},
["Cosmetic - Water Channel (Stormsage)"] = {
274717,
281119,
},
["Breaking Chains (VISUAL)"] = {
274718,
},
["Schleier der Geheimnisse"] = {
274719,
},
["Fährenpass"] = {
274724,
},
["Arthur Handelswind beschwören"] = {
274728,
},
["Blood Corruption Cosmetic"] = {
274732,
},
["Dunkle Ankunft"] = {
274733,
},
["Moxi Grogtok death comment"] = {
274736,
},
["Grinsen des Lachenden Schädels"] = {
274739,
},
["Eifer der Brennenden Klinge"] = {
274740,
},
["Wildheit des Frostwolfs"] = {
274741,
},
["Macht des Schwarzfelsklans"] = {
274742,
},
["Send Earl-E Home"] = {
274745,
},
["Fassbrecherbombe"] = {
278654,
},
["Gedankensicht abbrechen"] = {
274759,
},
["Rumvernichtungsexplosion"] = {
274770,
},
["Massive Klaue"] = {
274772,
330455,
},
["Mit Stock piksen"] = {
274779,
},
["8.0 Nazmir - Zone Finale - Blood Clone Threat"] = {
274781,
},
["Shandris beschwören"] = {
274783,
274931,
276790,
286084,
286085,
302530,
302531,
},
["Nishas Sprengstoff"] = {
274788,
},
["Handelswind fortschicken"] = {
274789,
},
["Feuer benutzen"] = {
274793,
},
["Aufmerksamkeit"] = {
274800,
353845,
},
["Warchief's Command: Dustwallow Marsh!: Horde - Unlearned Taxi Orgrimmar --> Brackenwall Village"] = {
274808,
},
["Wohltuender Halt"] = {
274819,
},
["Trägt die Asche von Vol'jin"] = {
274821,
},
["Geist der Freiheit"] = {
274826,
},
["Ruf der Könige"] = {
274831,
},
["Azurethos' Wut"] = {
274839,
274841,
},
["Vision: Der Pakt"] = {
274843,
},
["Vision: Die Horde"] = {
274844,
},
["Vision: Der Kriegshäuptling"] = {
274845,
},
["Verankert - Rückkehrteleportation"] = {
274846,
},
["Warchief's Command: Southern Barrens!: Horde - Unlearned Taxi Orgrimmar --> Malaka'jin"] = {
274848,
},
["Vol'jins Prozession"] = {
274850,
283061,
283062,
},
["Meister Gadrin"] = {
274851,
},
["Prinzessin Talanji"] = {
274852,
},
["Petrify Bomb Bunny Visual"] = {
274853,
},
["Vision: The Bargain - Clean Up"] = {
274855,
},
["Vision: The Horde - Clean Up"] = {
274856,
},
["Vision: The Warchief - Clean Up"] = {
274857,
},
["Zerschmetterndes Schleudern"] = {
274860,
274861,
274862,
274890,
},
["Gletscherodem"] = {
274891,
393417,
393443,
},
["Permafroststachel"] = {
274896,
},
["Teleport: Abgrund"] = {
274897,
},
["Krag'wa beschwören"] = {
274898,
274899,
},
["Despawn Permafrost Spikes"] = {
274903,
},
["Aufziehender Nebel"] = {
274909,
},
["Toothless Eddard comment nedly"] = {
274915,
},
["Allianzunterstützung"] = {
274919,
},
["Hält einen Apfel"] = {
274923,
},
["Despawn Sheep"] = {
274927,
},
["Endloser Abgrund"] = {
274928,
274929,
},
["Bombe - Verwandlung"] = {
274930,
},
["Kill Shredder Aura"] = {
274934,
274962,
281066,
},
["Zufallsbeschwörer"] = {
274935,
},
["Bedrohungsgenerator"] = {
274938,
},
["Außenpostenportal"] = {
274940,
},
["Cosmetic - Boat Target"] = {
274943,
},
["Krag'was Hilfe"] = {
274944,
},
["Chef's Hat - TEST"] = {
274945,
},
["Krag'wa reiten"] = {
274946,
},
["Mit Operation Adel beginnen"] = {
274947,
},
["Ping Night Elf Refugee RP"] = {
274959,
},
["In Kürze!"] = {
274960,
},
["Permafrost Spike Visual"] = {
274961,
},
["Ausschöpfen"] = {
274963,
274964,
},
["Fester Zauberfaden"] = {
279182,
},
["Pyroxidationstransfer"] = {
274975,
},
["Heilkugel"] = {
274978,
274980,
274982,
},
["Kampfunterbrechung"] = {
274987,
},
["Blut ermächtigen"] = {
274994,
},
["Katherine beschwören"] = {
274995,
274996,
277984,
277985,
},
["Armor Visual - Shaman - Rank 1"] = {
274997,
},
["Armor Visual - Shaman - Rank 2"] = {
275001,
},
["Kul Tiras Arena VO Cooldown Aura"] = {
275002,
},
["Rum erbrechen"] = {
275003,
},
["Armor Visual - Shaman - Rank 3"] = {
275005,
},
["Ping Gilnean Refugee RP"] = {
275016,
},
["Hält eine Pistole"] = {
275018,
},
["Shadow Channelling V2"] = {
275020,
},
["Greif reiten"] = {
275021,
},
["Unkontrollierter Ansturm"] = {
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
},
["Monströses Zubeißen"] = {
275026,
},
["Geronnene Verderbnis"] = {
275027,
275061,
},
["Void Portal (Caster Summon)"] = {
275028,
},
["Activate Summon Swarm"] = {
275030,
},
["Deactivate Summon Swarm"] = {
275031,
},
["8.0 Carry Barrel - Hozen"] = {
275033,
},
["Bestialisches Heulen"] = {
275034,
333929,
1223079,
},
["Eisige Klaue"] = {
1294851,
1294852,
},
["Bwonsamdis Zorneskraft"] = {
275046,
},
["Bwonsamdis Wort"] = {
275047,
301757,
},
["Jünger des Abgrunds"] = {
275050,
275116,
},
["Krag'was Zorn"] = {
282633,
282635,
282636,
282683,
284709,
},
["Teleport: Raubhafen"] = {
275058,
},
["Steinblüte"] = {
275059,
},
["Blutwallung"] = {
275065,
},
["Ultrasicheres elektrisches Alpakalasso"] = {
275071,
275073,
},
["Heilende Essenz"] = {
275083,
},
["Schildwachenunterstützung"] = {
275093,
1282344,
},
["Ziel zuwenden"] = {
275101,
},
["Generate Event"] = {
275104,
275106,
287332,
},
["Vugthuth Cosmetic Skirt"] = {
275108,
},
["General Trigger 66"] = {
275117,
},
["General Trigger 88"] = {
275119,
},
["Fläschchen der Unsichtbarkeit"] = {
276676,
276702,
280850,
280863,
280864,
280871,
},
["Really Go Fishin' Credit"] = {
275125,
},
["Vampirische Unsichtbarkeit"] = {
275127,
280355,
},
["Bär mit Fisch"] = {
275128,
},
["Pfeilschnelle Harli"] = {
275131,
},
["General Trigger 89"] = {
275134,
},
["General Trigger 90"] = {
275136,
},
["Flicka beschwören"] = {
275139,
275202,
280616,
},
["Armor Visual - Footman - Rank 1"] = {
275141,
},
["Armor Visual - Footman - Rank 2"] = {
275142,
},
["Armor Visual - Footman - Rank 3"] = {
275143,
},
["Jainas Videosequenz"] = {
275145,
275146,
281359,
281361,
},
["Allianzwahl"] = {
275150,
285975,
},
["Ruf von Zujothgul"] = {
275348,
275349,
},
["Ping Jaina"] = {
275167,
},
["Bohr, Baby, bohr! (Hinauf)"] = {
275169,
},
["Bohr, Baby, bohr! (Hinunter)"] = {
275176,
},
["Steiniges Spucken"] = {
275178,
},
["Glitzerndes Spucken"] = {
275179,
275181,
},
["Sandiges Spucken"] = {
275183,
},
["Malfurions Rückkehr"] = {
275185,
},
["Ping Night Elf Refugee RP (Bank)"] = {
275187,
},
["Armor Visual - Knight - Rank 1"] = {
275206,
},
["Armor Visual - Knight - Rank 2"] = {
275207,
},
["Armor Visual - Knight - Rank 3"] = {
275208,
},
["Carry Crate"] = {
275211,
284050,
284903,
},
["Halbierender Schlag"] = {
275212,
},
["Vampirische Barriere"] = {
275214,
},
["Vampirischer Ausbruch"] = {
275221,
275674,
280340,
},
["Cosmetic - SitHigh and Drink Breakable (Tankard)"] = {
275224,
},
["Armor Visual - Rifleman - Rank 1"] = {
275225,
},
["Armor Visual - Rifleman - Rank 2"] = {
275226,
},
["Armor Visual - Rifleman - Rank 3"] = {
275227,
},
["Cosmetic - Eel Submerged"] = {
275229,
},
["Dorfbewohner befreien"] = {
275237,
},
["Dornenkäfig"] = {
275241,
},
["Countdown to Despawn"] = {
275247,
},
["Fire Visual Yaungol 1"] = {
275249,
},
["Summon Void Elf - Rogue"] = {
275250,
},
["Summon Void Elf - Hunter"] = {
275251,
},
["Summon Void Elf - Priest"] = {
275252,
},
["Death Visual"] = {
275253,
275380,
},
["Azerit fallen lassen"] = {
275257,
},
["Armor Visual - Priest - Rank 1"] = {
275259,
},
["Armor Visual - Priest - Rank 2"] = {
275260,
},
["Armor Visual - Priest - Rank 3"] = {
275261,
},
["Treibstoff"] = {
275264,
},
["Fire Visual Yaungol 2"] = {
275267,
},
["Shadow Visual Mogu 1"] = {
275268,
},
["Auflösung"] = {
275271,
279492,
312518,
312520,
1266147,
},
["Spore Credit"] = {
275272,
},
["Bunny - Void"] = {
275273,
},
["Ride Void Portal  Bunny"] = {
275274,
},
["Teleport nach Atal'Dazar"] = {
275277,
293667,
},
["Azerit einsammeln"] = {
275278,
},
["Sammeln..."] = {
275279,
275280,
278722,
278723,
311733,
311734,
312965,
312966,
377887,
401199,
438781,
1295768,
1295784,
1295787,
},
["Leerenportal geöffnet"] = {
275282,
},
["Cosmetic - Void Hands + UseStanding"] = {
275283,
},
["Teleport nach Xibala"] = {
275287,
280214,
},
["Ankunft in Atal'Dazar"] = {
275288,
},
["Carry Treasure Chest (Zandalari, Gold) - Goblin"] = {
275293,
},
["Delaryn beschwören"] = {
275294,
},
["Zum Lustschloss teleportieren"] = {
275299,
},
["Gallywix gefunden"] = {
275303,
},
["Summon Gallywix's Hobgoblin (Wild)"] = {
275304,
},
["Summon Gallywix (Wild)"] = {
275305,
},
["Losbinden..."] = {
275306,
281256,
281257,
},
["Versuchen, Harlans Schließkassette zu öffnen"] = {
275309,
},
["Magister Umbric beschwören"] = {
275312,
},
["Winde der Natur"] = {
275322,
275323,
},
["Muschel entfernen"] = {
275331,
},
["Muscheln schieben"] = {
275332,
},
["Dummy Interact"] = {
275333,
},
["Starre Panzerung"] = {
275351,
275352,
275354,
},
["Donnernder Tobsuchtsanfall"] = {
275363,
275365,
},
["Kaskadierende Katastrophe"] = {
275376,
275378,
},
["Echo der Elementare"] = {
462864,
},
["Blitzleiter"] = {
275389,
275391,
318065,
},
["Ping Night Elf Refugee RP (Tavern)"] = {
275392,
},
["Explosives Potenzial"] = {
275398,
388827,
1246030,
1246032,
},
["8.0 Raid World Boss Bonus Roll"] = {
275396,
275399,
275400,
275401,
275402,
275403,
275404,
275405,
},
["Aura des Abgrunds"] = {
275397,
},
["8.0 Raid World Boss - Bonus Roll Prompt"] = {
275407,
275408,
275409,
275411,
275413,
275414,
275415,
275416,
},
["Brennpunkt"] = {
275429,
387259,
387263,
},
["Niederer Ghul"] = {
1242998,
1255830,
},
["Erhöhte Blockchance"] = {
275434,
},
["Carry Drink Tray"] = {
275437,
275444,
278078,
281012,
},
["Vulkanisches Heulen"] = {
275453,
275455,
},
["Unersättlicher Toter"] = {
275460,
},
["Fleischbestienfalle"] = {
275464,
275465,
},
["Fleischbestie beschwören"] = {
275467,
308209,
327207,
},
["Inneres Licht"] = {
342809,
342813,
344009,
},
["Auslösen"] = {
275479,
},
["Schriftrolle"] = {
275480,
275628,
},
["Trollwaldcafe: Zandalarische Maskenaugen"] = {
275482,
},
["Überraschung!"] = {
275486,
318791,
318859,
318873,
320566,
},
["G'huuns Fäulnis"] = {
275487,
},
["Cosmetic - Water Splash on Landing Interrupt (Small)"] = {
275508,
},
["Orbitale Präzision"] = {
275509,
275514,
275517,
},
["World PvP - New Bounty Horde Sound Only"] = {
275512,
},
["World PvP - New Bounty Alliance Sound Only"] = {
275513,
},
["Nach Blutelementar"] = {
275515,
275516,
},
["Spawn Bwonsamdi"] = {
275522,
},
["Kleiderpanne"] = {
275524,
275565,
},
["Präsenz von Bwonsamdi"] = {
275525,
},
["Machtprobe"] = {
275531,
275532,
275540,
385008,
385009,
385012,
385013,
},
["Kostümreste"] = {
275530,
},
["Ping Night Elf Refugee RP (Auction House)"] = {
275535,
},
["Summon Gyrocopter Vehicle"] = {
275538,
},
["Tiefe der Schatten"] = {
451308,
},
["Kommunikationskanal kalibrieren"] = {
275547,
},
["Instrumentenausrichtung bestätigen"] = {
275548,
},
["Großer roter Knopf"] = {
275549,
283388,
283392,
283393,
283890,
287792,
},
["Delfinitive Fortbewegung"] = {
275550,
},
["General Trigger 3 to Vehicle"] = {
275551,
},
["Geisterruf"] = {
275555,
},
["G'huuns Geflüster"] = {
275556,
},
["Szene: Vol'dun explodiert"] = {
275559,
},
["Loderndes Adrenalin"] = {
275560,
},
["Hüpfen"] = {
275564,
287804,
355450,
415845,
415846,
437116,
438678,
438680,
},
["Taube Hände"] = {
275566,
},
["Bindungskristallschock"] = {
275567,
},
["Keeshan - Hold  Rifle"] = {
275575,
},
["Bis an die Zähne bewaffnet"] = {
275576,
},
["Earth Visual 3"] = {
275578,
},
["Fire Visual Ogre 1"] = {
275579,
},
["Void FX"] = {
275580,
275586,
},
["Ping Umbric - Ready To Leave"] = {
275582,
},
["Krötengeschoss"] = {
275585,
},
["Eintritt in die Leere"] = {
275587,
280944,
},
["Zur Erlösenden Winde teleportieren"] = {
275590,
},
["Cosmetic - Ready Rifle Upper (Breakable)"] = {
275595,
},
["\"Aufgestiegen\""] = {
275598,
},
["Gebish Hebelbot beschwören"] = {
275599,
},
["Trigger Whale Shark Attack"] = {
275600,
},
["Kill Credit: Kua'fon"] = {
275601,
},
["Gebetslitanei"] = {
391209,
},
["Deadliest Cache: Desummon Sinker"] = {
275603,
281336,
},
["Reiner Schrecken"] = {
275607,
},
["Grasen"] = {
275610,
},
["Blase werfen"] = {
275615,
},
["Troll Forest Cafe: Lightning & Thunder"] = {
275618,
},
["Deadliest Cache: Summon Finale"] = {
275622,
},
["Szene: Guzberts Rückkehr"] = {
275625,
},
["Atem des Schreins"] = {
275630,
275640,
275646,
275660,
275661,
275662,
275666,
},
["Pulverisierende Schläge"] = {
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
["_JKL - Scaling Test"] = {
275635,
},
["Blätter werfen"] = {
275641,
},
["Feuerball werfen"] = {
275649,
},
["Cosmetic - Stand and Drink Breakable (Tankard)"] = {
275652,
},
["Steiniger Wurf"] = {
275665,
},
["Gewaltiges Brüllen"] = {
275671,
},
["Lever Test"] = {
275676,
},
["Gestohlene Truhe"] = {
275679,
},
["Felsbrockenschmettern"] = {
275680,
},
["Ungezügelte Wut"] = {
275681,
},
["Eroberungspunkte verleihen"] = {
275682,
},
["Ping Night Elf Refugee RP (Landscaper Ed)"] = {
275683,
},
["Ziegentritt"] = {
275688,
},
["Wahnsinnserweckende Träume"] = {
275717,
275718,
},
["Sturmherztaxi beschwören"] = {
275691,
278168,
},
["Finn Schönwind beschwören"] = {
275695,
283812,
283813,
430243,
430244,
},
["Kürbis wachsen lassen"] = {
275714,
},
["Teleporter aktivieren"] = {
275721,
310196,
},
["Play Scene: Arrival at Daelin's Gate"] = {
275723,
275728,
},
["Deadliest Cache: Desummon Finale"] = {
275730,
},
["Raketenstiefel NX-01 \"Himmelsspringer\""] = {
275731,
},
["Kürbis halten"] = {
275732,
},
["Cosmetic - House Smoke"] = {
275734,
},
["Ausrichtungskanalisierung"] = {
275736,
1226628,
},
["Sturmherz beschwören"] = {
275741,
},
["Giftiger Strahl"] = {
1288231,
1288236,
},
["Sichel"] = {
275746,
},
["Lähmender Fangzahn"] = {
275748,
},
["Überprüfen, ob Ingrids Quest abgeschlossen ist"] = {
275751,
},
["Vergiftete Fangzähne"] = {
275752,
276217,
},
["Rocket Boots: Smoke & Ground Effect"] = {
275763,
},
["Huschender Schwarm"] = {
275772,
},
["Sethrak Missiles (Spiral Vortex - FINAL EXPLOSION)"] = {
275780,
},
["Laute auf dem Rücken"] = {
275785,
},
["Ping Night Elf Refugee RP (Farmer Wollerton)"] = {
275787,
},
["Boon of Gonk: Hearbeat Ping"] = {
275788,
},
["Krag'was Mojo"] = {
275790,
},
["Krag'was Mojo abbrechen"] = {
275791,
},
["Geschmolzene Aura"] = {
275797,
345521,
},
["Teleport: Burg Prachtmeer"] = {
275801,
},
["Anstachelnder Schrei"] = {
275826,
},
["Raketenstiefel NX-02 \"Himmelsspringer\""] = {
275827,
},
["Cosmetic - Smoking Feet"] = {
275830,
},
["Ping Questgivers"] = {
275833,
},
["Brennende Giftbeschichtung"] = {
275835,
},
["Cosmetic - SitHigh and Cheer/Applaud/Shout Breakable"] = {
275842,
},
["Gezeitenzornschock"] = {
275843,
},
["Cosmetic - SitHigh and Cheer/Applaud/Shout Effect"] = {
275845,
},
["Summon Spirit Vehicle"] = {
275851,
},
["Mörser von Ar'gorok"] = {
275852,
275870,
},
["Winde von Pa'ku"] = {
275857,
286408,
},
["Verstärkte Panzerung"] = {
275864,
275867,
382939,
1220894,
},
["Energy Bar Cosmetics"] = {
275872,
},
["Raketenstiefel: Codas Raketen"] = {
275875,
},
["Unbekanntes Gerät"] = {
275876,
},
["Zandalari Mask 01"] = {
275878,
},
["Sit + Hold Sign"] = {
275879,
},
["Schneidender Wind"] = {
275880,
},
["Ping Flynn, Reached Chest"] = {
275890,
},
["Duell aufgeben"] = {
275891,
},
["Kimbuls verwunden"] = {
275895,
},
["Verdeckte Klinge"] = {
279752,
279754,
},
["Simon konfrontiert"] = {
275902,
},
["Leiche gefunden"] = {
275904,
},
["Gekrümmte Klauen"] = {
275908,
275909,
},
["Ping Flynn, Take Chest"] = {
275910,
},
["Turbotrüffel"] = {
275911,
},
["Ping Undead Refugee RP"] = {
275912,
},
["Pakt mit Bwonsamdi"] = {
275915,
275916,
},
["Door Click Prevention"] = {
275920,
},
["Umarmung der Sinistren"] = {
275926,
},
["Gezackter Wirbelwind"] = {
275927,
275993,
},
["Entsetzlicher Verfall"] = {
275930,
},
["Brodelnde Macht"] = {
275935,
275936,
},
["Raubhafen zum Flaggschiff"] = {
275954,
},
["Raubhafen zum Schiff"] = {
275955,
},
["Flaggschiff nach Raubhafen"] = {
275956,
},
["Schiff nach Raubhafen"] = {
275957,
},
["Schiff zum Flaggschiff"] = {
275958,
},
["Flaggschiff zum Schiff"] = {
275959,
},
["Knochen spucken"] = {
275960,
},
["Spawn Scaling"] = {
275961,
},
["Erdspucke"] = {
275962,
},
["Armor Visual - Raider - Rank 1"] = {
275963,
},
["Armor Visual - Raider - Rank 2"] = {
275964,
},
["Armor Visual - Raider - Rank 3"] = {
275965,
},
["Rauchiger Rülpser"] = {
275967,
},
["Nebelspitzen"] = {
280386,
388682,
},
["Giftiger Rauch"] = {
275982,
275985,
},
["Schwingenschlag"] = {
335853,
396350,
},
["Auto-Complete"] = {
275988,
278037,
283830,
},
["Überschwänglicher Katalysator"] = {
275992,
},
["Nature Visual 3 - Grow Flowers Nearby"] = {
276001,
},
["Nature Visual 3 - Target"] = {
276002,
},
["Nature Visual 4 - Flower Footsteps"] = {
276004,
},
["Nature Visual 5 - Petals"] = {
276005,
},
["Missbilligen"] = {
276007,
276027,
},
["Dampfgeysir"] = {
276008,
276011,
276015,
},
["Verheerende Salve"] = {
276010,
276016,
276017,
276035,
},
["Eisenbeißer"] = {
276026,
410973,
410978,
410980,
410981,
},
["Verdammnisbote"] = {
276023,
},
["Wilde Krallenhiebe"] = {
276036,
283900,
283901,
},
["Rasselnde Knochen"] = {
276037,
276038,
},
["Dekadenz"] = {
276040,
},
["Gezeitenbrecher beschwören"] = {
276045,
},
["Losrütteln"] = {
276046,
276053,
276055,
},
["Trollschädel"] = {
276066,
276089,
},
["Nature Visual 6 - Nature Missiles"] = {
276069,
},
["Nature Visual 6 - Target"] = {
276070,
},
["Schädel apportieren"] = {
276071,
334812,
344717,
},
["Vergifteter Draht"] = {
276076,
},
["Trollschädel beschwören"] = {
276074,
},
["Pterrordaxjungtier beschwören"] = {
276078,
},
["Arcane Visual - Moonkin"] = {
276085,
276086,
276101,
},
["Wünschelstein"] = {
276090,
276168,
276169,
276170,
281396,
281398,
},
["Schneehügel"] = {
276092,
1237804,
},
["Blutige Präsenz"] = {
276093,
276094,
},
["Schlitzende Dolche"] = {
276099,
},
["Miterleben"] = {
276103,
276106,
276107,
312218,
},
["Will of the Corruptor Cosmetic"] = {
276115,
},
["Die wahre Anführerin von Zandalar"] = {
276119,
},
["Glyphe 'Einfache Fluggestalt'"] = {
281323,
},
["Ass der Sturmböen"] = {
276124,
},
["Zwei der Sturmböen"] = {
276125,
},
["Drei der Sturmböen"] = {
276126,
},
["Vier der Sturmböen"] = {
276127,
},
["Fünf der Sturmböen"] = {
276128,
},
["Sechs der Sturmböen"] = {
276129,
},
["Sieben der Sturmböen"] = {
276130,
},
["Acht der Sturmböen"] = {
276131,
},
["Ping Taelia for Ride"] = {
276133,
},
["Area Trigger Suppression"] = {
276134,
},
["Ass der Gezeiten"] = {
276136,
},
["Zwei der Gezeiten"] = {
276137,
},
["Drei der Gezeiten"] = {
276138,
},
["Vier der Gezeiten"] = {
276139,
},
["Fünf der Gezeiten"] = {
276140,
},
["Sechs der Gezeiten"] = {
276141,
},
["Sieben der Gezeiten"] = {
276142,
},
["Acht der Gezeiten"] = {
276143,
},
["Rejuvenating Tides (KILL THIS DNT)"] = {
276145,
},
["Aufgehende Sonne"] = {
276153,
276154,
},
["Zerklüftete Borke"] = {
276156,
276157,
},
["Goggle Cosmetic"] = {
276158,
},
["Distance Triggers"] = {
276171,
},
["Carrying Rug"] = {
276172,
},
["Fern bleiben"] = {
276173,
276174,
296988,
296992,
334819,
334820,
},
["Schädel nehmen"] = {
276175,
334821,
},
["Ass der Tiefen"] = {
276187,
},
["Zwei der Tiefen"] = {
276188,
},
["Drei der Tiefen"] = {
276189,
},
["Vier der Tiefen"] = {
276190,
},
["Fünf der Tiefen"] = {
276191,
},
["Sechs der Tiefen"] = {
276192,
},
["Sieben der Tiefen"] = {
276193,
},
["Acht der Tiefen"] = {
276194,
},
["Eis anbieten"] = {
276201,
},
["Kohl werfen"] = {
276203,
277335,
331465,
331472,
},
["Ass der Blockaden"] = {
276204,
},
["Zwei der Blockaden"] = {
276205,
},
["Drei der Blockaden"] = {
276206,
},
["Vier der Blockaden"] = {
276207,
},
["Fünf der Blockaden"] = {
276208,
},
["Sechs der Blockaden"] = {
276209,
},
["Sieben der Blockaden"] = {
276210,
},
["Acht der Blockaden"] = {
276211,
},
["Gebräu werfen"] = {
276213,
305963,
1238359,
},
["Flinkschwinge reiten"] = {
276220,
276221,
276906,
276909,
277173,
277175,
280789,
280790,
280791,
280792,
},
["Ride Swiftwing (DNT)"] = {
276222,
281079,
},
["Hordeboot"] = {
276232,
},
["Kann Kelsey nicht sehen"] = {
276235,
},
["Kann Keeshan nicht sehen"] = {
276236,
},
["Flussmuschelfleisch"] = {
276237,
},
["Kann Kelsey nicht sehen abbrechen"] = {
276238,
276951,
},
["Kann Keeshan nicht sehen abbrechen"] = {
276239,
},
["Rowing (Right, Undead Male)"] = {
276241,
},
["Rowing (Left, Undead Male)"] = {
276242,
},
["Event"] = {
276251,
281395,
298250,
},
["TESTING"] = {
276253,
},
["Cannon Shot - Aura"] = {
276254,
},
["Sturmbalgbeutel"] = {
276256,
},
["Herausziehen"] = {
276257,
1266106,
},
["Tintenfischtentakelstrahl"] = {
276261,
},
["Tintenfischplatscher"] = {
276264,
},
["Squid Pull Complete"] = {
276267,
},
["Umhauen"] = {
276268,
312884,
},
["Search offices credit"] = {
276275,
},
["Ping Flynn, Show Contract"] = {
276279,
276295,
276296,
},
["Wirbelndes Schmettern"] = {
276292,
360875,
},
["Vertrag lesen"] = {
276293,
276298,
},
["Kalmarrettung"] = {
276300,
},
["Gedankenversunken"] = {
276304,
},
["Vertrag gründlich durchlesen"] = {
276305,
},
["Vertrag überfliegen"] = {
276306,
},
["Überfliegen"] = {
276307,
},
["Ping Flynn, 03 Accepted"] = {
276310,
},
["Teleport to Jaina (Self)"] = {
276311,
294917,
},
["Carry Treasure Chest (TreasureChest01HD)"] = {
276320,
},
["Falsche Dokumente platzieren"] = {
276423,
},
["Ping Nightborne"] = {
276430,
},
["Despawn Loh"] = {
276437,
},
["Abyssische Rückstände"] = {
276440,
},
["8.0 Islands - Questgiver - Royston - Volatile Cure-all"] = {
276443,
},
["8.0 Islands - Questgiver - Royston - Key"] = {
276444,
},
["8.0 Islands - Questgiver - Royston - Pickaxe"] = {
276445,
},
["8.0 Islands - Questgiver - Royston - Knife"] = {
276446,
},
["8.0 Islands - Questgiver - Royston - Runestone"] = {
276447,
},
["8.0 Islands - Questgiver - Royston - Shovel"] = {
276448,
},
["8.0 Islands - Questgiver - Royston - Torch"] = {
276449,
},
["8.0 Islands - Questgiver - Aerin - Volatile Cure-all"] = {
276450,
},
["8.0 Islands - Questgiver - Aerin - Generic Aid"] = {
276451,
},
["8.0 Islands - Questgiver - Aerin - Key"] = {
276452,
},
["8.0 Islands - Questgiver - Aerin - Pickaxe"] = {
276453,
},
["8.0 Islands - Questgiver - Aerin - Knife"] = {
276454,
},
["8.0 Islands - Questgiver - Aerin - Runestone"] = {
276455,
},
["8.0 Islands - Questgiver - Aerin - Shovel"] = {
276456,
},
["8.0 Islands - Questgiver - Aerin - Torch"] = {
276457,
},
["8.0 Islands - Questgiver - Arwan - Volatile Cure-all"] = {
276458,
},
["8.0 Islands - Questgiver - Arwan - Generic Aid"] = {
276459,
},
["8.0 Islands - Questgiver - Arwan - Key"] = {
276460,
},
["8.0 Islands - Questgiver - Arwan - Pickaxe"] = {
276461,
},
["8.0 Islands - Questgiver - Arwan - Knife"] = {
276462,
},
["8.0 Islands - Questgiver - Arwan - Runestone"] = {
276463,
},
["8.0 Islands - Questgiver - Arwan - Shovel"] = {
276464,
},
["8.0 Islands - Questgiver - Arwan - Torch"] = {
276465,
},
["8.0 Islands - Questgiver - Brunold - Volatile Cure-all"] = {
276466,
},
["8.0 Islands - Questgiver - Brunold - Generic Aid"] = {
276467,
},
["8.0 Islands - Questgiver - Brunold - Key"] = {
276468,
},
["8.0 Islands - Questgiver - Brunold - Pickaxe"] = {
276469,
},
["8.0 Islands - Questgiver - Brunold - Knife"] = {
276470,
},
["8.0 Islands - Questgiver - Brunold - Runestone"] = {
276471,
},
["8.0 Islands - Questgiver - Brunold - Shovel"] = {
276472,
},
["8.0 Islands - Questgiver - Brunold - Torch"] = {
276473,
},
["8.0 Islands - Questgiver - Burgle - Volatile Cure-all"] = {
276474,
},
["8.0 Islands - Questgiver - Burgle - Generic Aid"] = {
276475,
},
["8.0 Islands - Questgiver - Burgle - Key"] = {
276476,
},
["8.0 Islands - Questgiver - Burgle - Pickaxe"] = {
276477,
},
["8.0 Islands - Questgiver - Burgle - Knife"] = {
276478,
},
["8.0 Islands - Questgiver - Burgle - Runestone"] = {
276479,
},
["8.0 Islands - Questgiver - Burgle - Shovel"] = {
276480,
},
["8.0 Islands - Questgiver - Burgle - Torch"] = {
276481,
},
["8.0 Islands - Questgiver - Deshi - Volatile Cure-all"] = {
276482,
},
["8.0 Islands - Questgiver - Deshi - Generic Aid"] = {
276483,
},
["8.0 Islands - Questgiver - Deshi - Key"] = {
276484,
},
["8.0 Islands - Questgiver - Deshi - Pickaxe"] = {
276485,
},
["8.0 Islands - Questgiver - Deshi - Knife"] = {
276486,
},
["8.0 Islands - Questgiver - Deshi - Runestone"] = {
276487,
},
["8.0 Islands - Questgiver - Deshi - Shovel"] = {
276488,
},
["8.0 Islands - Questgiver - Deshi - Torch"] = {
276489,
},
["8.0 Islands - Questgiver - Flickerwick - Volatile Cure-all"] = {
276490,
},
["8.0 Islands - Questgiver - Flickerwick - Generic Aid"] = {
276491,
},
["8.0 Islands - Questgiver - Flickerwick - Key"] = {
276492,
},
["8.0 Islands - Questgiver - Flickerwick - Pickaxe"] = {
276493,
},
["8.0 Islands - Questgiver - Flickerwick - Knife"] = {
276494,
},
["8.0 Islands - Questgiver - Flickerwick - Runestone"] = {
276495,
},
["8.0 Islands - Questgiver - Flickerwick - Shovel"] = {
276496,
},
["8.0 Islands - Questgiver - Flickerwick - Torch"] = {
276497,
},
["8.0 Islands - Questgiver - Frankie - Volatile Cure-all"] = {
276498,
},
["8.0 Islands - Questgiver - Frankie - Generic Aid"] = {
276499,
},
["8.0 Islands - Questgiver - Frankie - Key"] = {
276500,
},
["8.0 Islands - Questgiver - Frankie - Pickaxe"] = {
276501,
},
["8.0 Islands - Questgiver - Frankie - Knife"] = {
276502,
},
["8.0 Islands - Questgiver - Frankie - Runestone"] = {
276503,
},
["8.0 Islands - Questgiver - Frankie - Shovel"] = {
276504,
},
["8.0 Islands - Questgiver - Frankie - Torch"] = {
276505,
},
["8.0 Islands - Questgiver - Gimzy - Volatile Cure-all"] = {
276506,
},
["8.0 Islands - Questgiver - Gimzy - Generic Aid"] = {
276507,
},
["8.0 Islands - Questgiver - Gimzy - Key"] = {
276508,
},
["8.0 Islands - Questgiver - Gimzy - Pickaxe"] = {
276509,
},
["8.0 Islands - Questgiver - Gimzy - Knife"] = {
276510,
},
["8.0 Islands - Questgiver - Gimzy - Runestone"] = {
276511,
},
["8.0 Islands - Questgiver - Gimzy - Shovel"] = {
276512,
},
["8.0 Islands - Questgiver - Gimzy - Torch"] = {
276513,
},
["8.0 Islands - Questgiver - Gregg - Volatile Cure-all"] = {
276514,
},
["8.0 Islands - Questgiver - Gregg - Generic Aid"] = {
276515,
},
["8.0 Islands - Questgiver - Gregg - Key"] = {
276516,
},
["8.0 Islands - Questgiver - Gregg - Pickaxe"] = {
276517,
},
["8.0 Islands - Questgiver - Gregg - Knife"] = {
276518,
},
["8.0 Islands - Questgiver - Gregg - Runestone"] = {
276519,
},
["8.0 Islands - Questgiver - Gregg - Shovel"] = {
276520,
},
["8.0 Islands - Questgiver - Gregg - Torch"] = {
276521,
},
["Pre-Bridge Visual"] = {
276522,
},
["8.0 Islands - Questgiver - Grubby - Volatile Cure-all"] = {
276523,
},
["8.0 Islands - Questgiver - Grubby - Generic Aid"] = {
276524,
},
["8.0 Islands - Questgiver - Grubby - Key"] = {
276525,
},
["8.0 Islands - Questgiver - Grubby - Pickaxe"] = {
276526,
},
["8.0 Islands - Questgiver - Grubby - Knife"] = {
276527,
},
["8.0 Islands - Questgiver - Grubby - Runestone"] = {
276528,
},
["8.0 Islands - Questgiver - Grubby - Shovel"] = {
276529,
},
["8.0 Islands - Questgiver - Grubby - Torch"] = {
276530,
},
["8.0 Islands - Questgiver - Karyn - Volatile Cure-all"] = {
276531,
},
["8.0 Islands - Questgiver - Karyn - Generic Aid"] = {
276532,
},
["8.0 Islands - Questgiver - Karyn - Key"] = {
276533,
},
["8.0 Islands - Questgiver - Karyn - Pickaxe"] = {
276534,
},
["8.0 Islands - Questgiver - Karyn - Knife"] = {
276535,
},
["8.0 Islands - Questgiver - Karyn - Runestone"] = {
276536,
},
["8.0 Islands - Questgiver - Karyn - Shovel"] = {
276537,
},
["8.0 Islands - Questgiver - Karyn - Torch"] = {
276538,
},
["8.0 Islands - Questgiver - Longpaws - Volatile Cure-all"] = {
276541,
},
["8.0 Islands - Questgiver - Longpaws - Generic Aid"] = {
276542,
},
["8.0 Islands - Questgiver - Longpaws - Key"] = {
276543,
},
["8.0 Islands - Questgiver - Longpaws - Pickaxe"] = {
276544,
},
["8.0 Islands - Questgiver - Longpaws - Knife"] = {
276545,
},
["8.0 Islands - Questgiver - Longpaws - Runestone"] = {
276546,
},
["8.0 Islands - Questgiver - Longpaws - Shovel"] = {
276547,
},
["8.0 Islands - Questgiver - Longpaws - Torch"] = {
276548,
},
["8.0 Islands - Questgiver - Manape - Volatile Cure-all"] = {
276549,
},
["8.0 Islands - Questgiver - Manape - Generic Aid"] = {
276550,
},
["8.0 Islands - Questgiver - Manape - Key"] = {
276551,
},
["8.0 Islands - Questgiver - Manape - Pickaxe"] = {
276552,
},
["8.0 Islands - Questgiver - Manape - Knife"] = {
276553,
},
["8.0 Islands - Questgiver - Manape - Runestone"] = {
276554,
},
["8.0 Islands - Questgiver - Manape - Shovel"] = {
276555,
},
["8.0 Islands - Questgiver - Manape - Torch"] = {
276556,
},
["8.0 Islands - Questgiver - Nizhoni - Volatile Cure-all"] = {
276557,
},
["8.0 Islands - Questgiver - Nizhoni - Generic Aid"] = {
276558,
},
["8.0 Islands - Questgiver - Nizhoni - Key"] = {
276559,
},
["8.0 Islands - Questgiver - Nizhoni - Pickaxe"] = {
276560,
},
["8.0 Islands - Questgiver - Nizhoni - Knife"] = {
276561,
},
["8.0 Islands - Questgiver - Nizhoni - Runestone"] = {
276562,
},
["8.0 Islands - Questgiver - Nizhoni - Shovel"] = {
276563,
},
["8.0 Islands - Questgiver - Nizhoni - Torch"] = {
276564,
},
["8.0 Islands - Questgiver - Old Li - Volatile Cure-all"] = {
276565,
},
["8.0 Islands - Questgiver - Old Li - Generic Aid"] = {
276566,
},
["8.0 Islands - Questgiver - Old Li - Key"] = {
276567,
},
["8.0 Islands - Questgiver - Old Li - Pickaxe"] = {
276570,
},
["8.0 Islands - Questgiver - Old Li - Knife"] = {
276571,
},
["8.0 Islands - Questgiver - Old Li - Runestone"] = {
276572,
},
["8.0 Islands - Questgiver - Old Li - Shovel"] = {
276573,
},
["8.0 Islands - Questgiver - Old Li - Torch"] = {
276574,
},
["8.0 Islands - Questgiver - Spooner - Volatile Cure-all"] = {
276575,
},
["8.0 Islands - Questgiver - Spooner - Generic Aid"] = {
276576,
},
["8.0 Islands - Questgiver - Spooner - Key"] = {
276577,
},
["8.0 Islands - Questgiver - Spooner - Pickaxe"] = {
276578,
},
["8.0 Islands - Questgiver - Spooner - Knife"] = {
276579,
},
["8.0 Islands - Questgiver - Spooner - Runestone"] = {
276580,
},
["8.0 Islands - Questgiver - Spooner - Shovel"] = {
276581,
},
["8.0 Islands - Questgiver - Spooner - Torch"] = {
276582,
},
["8.0 Islands - Questgiver - Sylvester - Volatile Cure-all"] = {
276583,
},
["8.0 Islands - Questgiver - Sylvester - Generic Aid"] = {
276584,
},
["8.0 Islands - Questgiver - Sylvester - Key"] = {
276585,
},
["8.0 Islands - Questgiver - Sylvester - Pickaxe"] = {
276586,
},
["8.0 Islands - Questgiver - Sylvester - Knife"] = {
276587,
},
["8.0 Islands - Questgiver - Sylvester - Runestone"] = {
276588,
},
["8.0 Islands - Questgiver - Sylvester - Shovel"] = {
276589,
},
["8.0 Islands - Questgiver - Sylvester - Torch"] = {
276590,
},
["8.0 Islands - Questgiver - Taz'anga - Volatile Cure-all"] = {
276591,
},
["8.0 Islands - Questgiver - Taz'anga - Generic Aid"] = {
276592,
},
["8.0 Islands - Questgiver - Taz'anga - Key"] = {
276593,
},
["8.0 Islands - Questgiver - Taz'anga - Pickaxe"] = {
276594,
},
["8.0 Islands - Questgiver - Taz'anga - Knife"] = {
276595,
},
["8.0 Islands - Questgiver - Taz'anga - Runestone"] = {
276596,
},
["8.0 Islands - Questgiver - Taz'anga - Shovel"] = {
276597,
},
["8.0 Islands - Questgiver - Taz'anga - Torch"] = {
276598,
},
["8.0 Islands - Questgiver - Tinny - Volatile Cure-all"] = {
276599,
},
["8.0 Islands - Questgiver - Tinny - Generic Aid"] = {
276600,
},
["8.0 Islands - Questgiver - Tinny - Key"] = {
276601,
},
["8.0 Islands - Questgiver - Tinny - Pickaxe"] = {
276602,
},
["8.0 Islands - Questgiver - Tinny - Knife"] = {
276603,
},
["8.0 Islands - Questgiver - Tinny - Runestone"] = {
276604,
},
["8.0 Islands - Questgiver - Tinny - Shovel"] = {
276605,
},
["8.0 Islands - Questgiver - Tinny - Torch"] = {
276606,
},
["8.0 Islands - Questgiver - Tweets - Volatile Cure-all"] = {
276607,
},
["8.0 Islands - Questgiver - Tweets - Generic Aid"] = {
276608,
},
["8.0 Islands - Questgiver - Tweets - Key"] = {
276609,
},
["8.0 Islands - Questgiver - Tweets - Pickaxe"] = {
276610,
},
["8.0 Islands - Questgiver - Tweets - Knife"] = {
276611,
},
["8.0 Islands - Questgiver - Tweets - Runestone"] = {
276612,
},
["8.0 Islands - Questgiver - Tweets - Shovel"] = {
276613,
},
["8.0 Islands - Questgiver - Tweets - Torch"] = {
276614,
},
["8.0 Islands - Questgiver - Two-Socks - Volatile Cure-all"] = {
276615,
},
["8.0 Islands - Questgiver - Two-Socks - Generic Aid"] = {
276616,
},
["8.0 Islands - Questgiver - Two-Socks - Key"] = {
276617,
},
["8.0 Islands - Questgiver - Two-Socks - Pickaxe"] = {
276618,
},
["8.0 Islands - Questgiver - Two-Socks - Knife"] = {
276619,
},
["8.0 Islands - Questgiver - Two-Socks - Runestone"] = {
276620,
},
["8.0 Islands - Questgiver - Two-Socks - Shovel"] = {
276621,
},
["8.0 Islands - Questgiver - Two-Socks - Torch"] = {
276622,
},
["8.0 Islands - Questgiver - Valero - Volatile Cure-all"] = {
276623,
},
["8.0 Islands - Questgiver - Valero - Generic Aid"] = {
276624,
},
["8.0 Islands - Questgiver - Valero - Key"] = {
276625,
},
["8.0 Islands - Questgiver - Valero - Pickaxe"] = {
276626,
},
["8.0 Islands - Questgiver - Valero - Knife"] = {
276627,
},
["8.0 Islands - Questgiver - Valero - Runestone"] = {
276628,
},
["8.0 Islands - Questgiver - Valero - Shovel"] = {
276629,
},
["8.0 Islands - Questgiver - Valero - Torch"] = {
276630,
},
["8.0 Islands - Questgiver - Vizio - Volatile Cure-all"] = {
276631,
},
["8.0 Islands - Questgiver - Vizio - Generic Aid"] = {
276632,
},
["8.0 Islands - Questgiver - Vizio - Key"] = {
276633,
},
["8.0 Islands - Questgiver - Vizio - Pickaxe"] = {
276634,
},
["8.0 Islands - Questgiver - Vizio - Knife"] = {
276635,
},
["8.0 Islands - Questgiver - Vizio - Runestone"] = {
276636,
},
["8.0 Islands - Questgiver - Vizio - Shovel"] = {
276637,
},
["8.0 Islands - Questgiver - Vizio - Torch"] = {
276638,
},
["Alliance Intro Convo"] = {
276639,
},
["8.0 Islands - Questgiver - Yuke - Volatile Cure-all"] = {
276640,
},
["8.0 Islands - Questgiver - Yuke - Generic Aid"] = {
276641,
},
["8.0 Islands - Questgiver - Yuke - Key"] = {
276642,
},
["8.0 Islands - Questgiver - Yuke - Pickaxe"] = {
276643,
},
["8.0 Islands - Questgiver - Yuke - Knife"] = {
276644,
},
["8.0 Islands - Questgiver - Yuke - Runestone"] = {
276645,
},
["8.0 Islands - Questgiver - Yuke - Shovel"] = {
276646,
},
["8.0 Islands - Questgiver - Yuke - Torch"] = {
276647,
},
["Test Override"] = {
276649,
},
["Alliance Boss 01 Defeated Convo"] = {
276650,
},
["Alliance Boss 02 Approach Convo"] = {
276651,
},
["Alliance Boss 02 Defeated Convo"] = {
276652,
},
["Alliance Boss 03 Approach Convo"] = {
276656,
},
["Bombardement von Stromgarde"] = {
276658,
276715,
},
["Alliance Boss 03 Defeated Convo"] = {
276660,
281342,
281353,
},
["Alliance Boss 04 Approach Convo"] = {
276665,
},
["Alliance Boss 04 Defeated Convo 01"] = {
276666,
},
["Hat Sturmwoge"] = {
276673,
281450,
281454,
},
["Tintenfisch auf mir explodiert"] = {
276678,
},
["Dreckexplosion"] = {
276683,
436179,
},
["Vol'jins blutige Gleve"] = {
276686,
},
["Bürger von Fallhafen läutern"] = {
276687,
},
["Niederknien und Wasserheilung"] = {
276690,
},
["Ein klarer Kopf"] = {
276693,
},
["Grenzen"] = {
276697,
},
["Ritt auf Flinkschwinge"] = {
276700,
278321,
},
["Pa'ku lacht"] = {
276703,
},
["Kontrollpunkte"] = {
276705,
},
["Ping Dark Iron"] = {
276708,
},
["Checkpoint"] = {
276709,
328615,
377625,
377626,
},
["Brutale Hiebe"] = {
276710,
302209,
302211,
453788,
453790,
453792,
},
["Feiern"] = {
276711,
423788,
423790,
},
["Cosmetic - Alpha State 15% With Stealth"] = {
276713,
279802,
},
["Swiftwing - Exit Vehicle"] = {
276714,
},
["No Phase"] = {
276723,
},
["Träge"] = {
276725,
314838,
319522,
398267,
401329,
404657,
},
["Horde Intro Convo"] = {
276730,
},
["Horde Boss 01 Approach Convo"] = {
276731,
},
["Horde Boss 01 Defeated Convo"] = {
276732,
},
["Horde Boss 02 Approach Convo"] = {
276733,
},
["Horde Boss 02 Defeated Convo"] = {
276734,
},
["Horde Boss 03 Approach Convo"] = {
276736,
},
["Horde Boss 03 Defeated Convo"] = {
276737,
},
["Horde Boss 04 Approach Convo"] = {
276738,
},
["Horde Boss 04 Defeated Convo"] = {
276739,
},
["Teleport zum Großen Meer"] = {
276740,
277510,
},
["Titanische Wut"] = {
394329,
},
["Flinkschwinge beschwören"] = {
276752,
277452,
278338,
279726,
},
["Ping Self - 1. Intro"] = {
276753,
},
["Nach Affe schlagen"] = {
276757,
},
["Nach Affen schlagen"] = {
276758,
},
["Lavasturm"] = {
276762,
376774,
408583,
408585,
},
["Verschlungene Leere"] = {
1228003,
1322634,
},
["Lasst uns mal quatschen"] = {
276770,
},
["Falstad beschwören"] = {
276782,
},
["Piratenkämpfer beschwören"] = {
276786,
},
["Bogenentladung"] = {
276794,
276795,
276825,
276833,
276836,
},
["Summon Gryphon Rider 1"] = {
276792,
},
["Weg damit"] = {
276797,
336795,
393514,
},
["Summon Gryphon Rider 2"] = {
276798,
},
["Summon Gryphon Rider 3"] = {
276800,
},
["Summon Gryphon Rider 4"] = {
276802,
},
["Primitiver Bumerang"] = {
276804,
276810,
},
["Finstersporenpilz"] = {
276805,
276814,
},
["Kraftdistel"] = {
276806,
276813,
},
["Primitives Netz"] = {
276807,
276811,
},
["Schwerer Fels"] = {
276808,
276812,
},
["Primitiver Speer"] = {
276809,
276815,
},
["Tiefes Gewässer"] = {
276816,
313173,
313186,
},
["Generic Ping to Self"] = {
342313,
372251,
372252,
372253,
372255,
1244495,
},
["Stirnlampe aus"] = {
276819,
287239,
},
["Swiftwing Abilities - Empty"] = {
276820,
},
["Stirnlampe"] = {
276821,
287238,
},
["Zum Ziel bewegen"] = {
276822,
},
["Kill Credit: Tap List"] = {
276823,
},
["POW-R Amp Platform Visual Passive"] = {
276828,
},
["Rückkehr nach Boralus"] = {
276830,
278273,
},
["Ping Lordaeron Scenario RP (Child)"] = {
276832,
},
["Gnomischer Tarnkappenfallschirm"] = {
276835,
},
["Armee der Verdammten"] = {
276837,
392161,
},
["Rettungsfallschirm"] = {
276838,
339156,
},
["Versilberte Waffen"] = {
276840,
276846,
276852,
},
["Swiftwing Abilities - Go to Crimson Squall"] = {
276841,
},
["Swiftwing Abilities - Return + Drops"] = {
276842,
},
["Swiftwing Abilities - Bombing Run"] = {
276844,
},
["Alliance World Quest #2 Intro Convo"] = {
276845,
},
["Horde World Quest #2 Intro Convo"] = {
276847,
},
["Alliance World Quest #2 Outro Convo"] = {
276848,
},
["Horde World Quest #2 Outro Convo"] = {
276849,
},
["Robogoblinverteidigung"] = {
276851,
},
["Ping Genn and Katherine, Suggest Flynn"] = {
276856,
},
["Erntedrescher"] = {
276858,
281384,
},
["Foliant von Asche und Silber"] = {
276859,
276891,
},
["Alliance World Quest #1 Intro Convo"] = {
276864,
},
["Alliance World Quest #1 Outro Convo"] = {
276865,
},
["Horde World Quest #1 Intro Convo"] = {
276866,
},
["Horde World Quest #1 Outro Convo"] = {
276867,
},
["Alliance World Quest #3 Intro Convo"] = {
276869,
},
["Alliance World Quest #3 Outro Convo"] = {
276870,
},
["Horde World Quest #3 Intro Convo"] = {
276872,
},
["Horde World Quest #3 Outro Convo"] = {
276874,
},
["Schreckensschlitzer"] = {
276876,
307082,
307084,
1257920,
},
["Kraft des Inquisitors"] = {
276880,
277080,
},
["Add 2000 Rep"] = {
276881,
},
["Add 1000 Rep"] = {
276883,
},
["Add 100 Rep"] = {
276885,
},
["Add 200 Rep"] = {
276886,
},
["Bernblitz"] = {
304376,
},
["Zelling beschwören"] = {
276895,
284460,
},
["Zelling ist in der Nähe"] = {
276897,
},
["Unter Wasser"] = {
276916,
},
["Belastet"] = {
276919,
},
["Summon Swiftwing - Extra Action Button"] = {
276920,
},
["Falstad signalisieren"] = {
276935,
},
["Sadistisch"] = {
276939,
},
["Ride Swiftwing - Player (Reverse Cast)"] = {
276942,
},
["Vergebliche Mühen"] = {
276943,
},
["Feldflasche erstellen"] = {
276947,
},
["Kann Halford nicht sehen"] = {
276949,
},
["Leere Feldflasche erstellen"] = {
276952,
},
["Angststarre"] = {
276953,
},
["Feldflasche löschen"] = {
276956,
},
["Cannon Barrage w/ Shot FX"] = {
276960,
},
["Zu Blut werden"] = {
276962,
},
["Notfallgleiter"] = {
276964,
276967,
},
["Aufwallende Zuversicht"] = {
276969,
},
["Mystischer Kessel"] = {
276971,
276975,
},
["Ping Self - 2. Before Shandris Leaves"] = {
276978,
},
["Ritual des Entriegelns"] = {
276980,
},
["Chest Exclusion Aura"] = {
276981,
},
["Swiftwing Abilities - Empty (Cancel)"] = {
276982,
},
["Zerquetschende Welle"] = {
276984,
276985,
276986,
276988,
},
["Chest Exclusion Aura Cancel"] = {
276987,
},
["Chest Exclusion Aura Cancel and Update"] = {
276990,
},
["Indicator Aura"] = {
277002,
},
["Der Vorhang öffnet sich"] = {
277013,
},
["Die Klagelied"] = {
277018,
},
["Swiftwing Abilities - Go To Banshee's Wail"] = {
277019,
},
["Swiftwing Abilities - Escort (Cancel)"] = {
277021,
},
["Boost 2.0 [Priest|Discipline] - On Atonement Heal"] = {
277024,
},
["Water Trail (Cosmetic)"] = {
277028,
},
["Cancel Chair Aura"] = {
277033,
},
["See Dark Iron Dwarves Running In"] = {
277051,
},
["Ping Self - 3. Need Banshee's Wail"] = {
277052,
},
["Halford Wyrmbann beschwören"] = {
277053,
277054,
},
["Platzendes Geschwür beschwören"] = {
277057,
277071,
},
["Cancel Ping Halford Aura"] = {
277067,
},
["Kann Halford auf dem unteren Deck nicht sehen"] = {
277068,
},
["Speed Trail (Cosmetic)"] = {
277078,
277687,
},
["Ping Katherine, RP"] = {
277095,
},
["Cosmetic - Reciting a Spell"] = {
277096,
433541,
},
["Überprüfung ob Karpfen im Wasser ist"] = {
277110,
},
["Rückgratstoß"] = {
277114,
},
["Rot Slime Cosmetic"] = {
277117,
},
["Lebender Befall"] = {
277131,
},
["Tiefseetauchen"] = {
277129,
279891,
},
["Abstiegsanimationsersatz"] = {
277136,
},
["Sickernde Fäulnis"] = {
277147,
},
["Cosmetic - Corrupting the Waters"] = {
277156,
},
["Halford beschwören abbrechen"] = {
277159,
},
["Getreuen von Zul anpingen"] = {
277160,
284337,
},
["Absitzen und teleportieren"] = {
277168,
277172,
277174,
277184,
},
["Ride Old K'zlotech (Force Cast 05)"] = {
277178,
},
["Finn und Taelia anpingen, RP"] = {
277180,
},
["Wilder Hammer"] = {
277188,
},
["Strahlende Nova"] = {
430226,
},
["Gewehr im Anschlag"] = {
277198,
279937,
279953,
},
["Ping Orphan"] = {
277200,
},
["Fläschchen der Unsichtbarkeit abbrechen"] = {
277205,
},
["Wildschnellen"] = {
277212,
},
["Herr Nett aufgeben"] = {
277213,
},
["Vignettensymbol festlegen"] = {
277217,
277222,
},
["Living Infection Death Cosmetic"] = {
277219,
},
["Living Infection Self Damage"] = {
277220,
},
["Zauberschlag"] = {
277221,
},
["Nerviges Leuchten"] = {
277227,
},
["Der Verderbnis anheimgefallen"] = {
277232,
},
["Blutkugelsprungaufladung"] = {
277240,
},
["Robuster Taucherhelm"] = {
277241,
279190,
},
["Symbiont von G'huun"] = {
277242,
277261,
277264,
277566,
},
["Summon Pursuit 2"] = {
277243,
},
["Tell Player to Summon Pursuit"] = {
277244,
},
["Nazmir Raid Blood Orb Cosmetic Visual"] = {
277246,
},
["Pike & Taelia beschwören"] = {
277256,
277257,
277263,
},
["Explosion 1"] = {
277258,
},
["Explosion 2"] = {
277262,
},
["Explosion 3"] = {
277265,
},
["Explosion 4"] = {
277267,
},
["Kapitel 2"] = {
277270,
},
["Schattenhafte Zerstörung"] = {
277275,
317545,
},
["Natürliche Vernichtung"] = {
277276,
},
["Solarzerstörung"] = {
277278,
},
["Arkanetische Zerstörung"] = {
277280,
},
["Auf Gartensense lehnen"] = {
277283,
},
["Behelfsmäßiger Sprengstoff"] = {
277289,
},
["Rostiges Messer"] = {
277301,
},
["Springender Hammer"] = {
277305,
},
["Bodenaufbrecher"] = {
277310,
277311,
289585,
289586,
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
["Gelbes Leuchten"] = {
277331,
},
["Ping Undead Refugee RP (Auction House)"] = {
277333,
},
["Totes kosmetisches Element"] = {
277337,
},
["Von der Crew gejagt"] = {
277341,
},
["Entlastung"] = {
277343,
341067,
341078,
342504,
342507,
},
["Geringe Azeritentladung"] = {
277344,
},
["Ping Undead Refugee RP (Cleft of Shadows)"] = {
277346,
},
["Wirbelndes Gift"] = {
1306298,
1306306,
},
["Bücher untersuchen"] = {
277348,
},
["Ping Undead Refugee RP (Valley of Spirits)"] = {
277349,
},
["Dreck beschwören"] = {
277360,
},
["Persönlicher Anker"] = {
277362,
277406,
},
["Trap Triggered"] = {
277367,
319446,
354273,
},
["Aufgewirbelter Staub"] = {
277372,
},
["Ride Trap - Demon Creator (Reverse Cast)"] = {
277374,
},
["Quest Cleared"] = {
277378,
277379,
277381,
277382,
},
["Azeritbombe"] = {
277387,
277390,
277686,
277946,
281161,
},
["Geya'rah beschwören"] = {
277388,
277389,
},
["Zauberschmettern"] = {
277391,
},
["Schattenbindungspfeile"] = {
277392,
},
["Zielsuchender Ansturm"] = {
277397,
277403,
277404,
277405,
},
["Summon Pursuit 1"] = {
277398,
},
["Azeritgeschoss absorbieren"] = {
277401,
278690,
278701,
287807,
},
["Azeritgeschossabsorbierung"] = {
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
["Durchbohrende Azeritstacheln"] = {
277414,
277417,
},
["Zenbaros Notiz"] = {
277416,
},
["Ping Wartime Cities RP (Father/Son)"] = {
277420,
},
["Trapped! (Cancel)"] = {
277421,
},
["Hochexplosive Rumsalve"] = {
277422,
277423,
},
["Jägergift"] = {
277424,
},
["Azeritschuss"] = {
277441,
299723,
},
["Gorak Tuls Schemen"] = {
277443,
},
["Summon Bunny Trap"] = {
277444,
},
["Rebellion"] = {
277447,
},
["Azeritgeschütz"] = {
277450,
277465,
},
["Überstunden!"] = {
277451,
1213139,
1213656,
},
["Kopfgeldobjekt beschwören"] = {
277453,
277456,
},
["Baa'l"] = {
278060,
278061,
},
["Heldenfluch"] = {
277463,
},
["Luft produzieren"] = {
277467,
},
["Fleischhieb"] = {
277475,
277477,
},
["Trennungsbeschädigung"] = {
277476,
},
["Schmetternder Sprung"] = {
1239651,
1239652,
},
["Wuchern"] = {
277488,
277492,
277493,
277494,
277503,
277555,
},
["Credit - Speak to Ulfar"] = {
277489,
},
["Credit - Ulfar Defended"] = {
277490,
},
["Verkrüppelnder Stoß"] = {
277491,
},
["Zauberspruch"] = {
277497,
},
["Schmetterschocks"] = {
277501,
277507,
1239653,
1239659,
},
["Ping Self - 4. Rescue Trapped Player"] = {
277502,
},
["Summon Falstad (Rescue)"] = {
277504,
},
["Final Scene"] = {
277512,
},
["Überraschungsschlag"] = {
277515,
},
["Kronsteigs Vermächtnis"] = {
277522,
},
["Flügel berühren"] = {
277531,
},
["8.0 Raid - Uldir - Push Loot - Boss 02"] = {
277539,
},
["Conversation - Hammer Throw"] = {
277543,
},
["Lunte entzünden!"] = {
277549,
277550,
289588,
289591,
},
["Large Add Warp In Cosmetic"] = {
277557,
},
["Alchemistische Erschöpfung"] = {
277558,
},
["Boss Warp In Cosmetic"] = {
277559,
},
["Ping Brother Pike to move"] = {
277561,
},
["Landungsboot"] = {
277563,
},
["Cosmetic - Stun Permanent (Freeze Anim - other, Do Not Face)"] = {
277565,
},
["Blutrünstiges Verwunden"] = {
277569,
},
["Männlicher Vrykulschild"] = {
277570,
449827,
},
["Mörderische Salve"] = {
277577,
277579,
},
["Chilischärfe"] = {
277583,
},
["Blutausstoß"] = {
277589,
277590,
},
["Bebender Stampfer"] = {
277599,
277734,
295741,
295742,
},
["Runenstein schieben"] = {
277609,
},
["Water Wall (Caster Only)"] = {
277612,
},
["Wurfhammerbeschuss"] = {
277617,
},
["Kill Credit: Defend Spies"] = {
277619,
277620,
},
["Die Axt im Walde"] = {
277622,
277627,
277629,
277707,
277709,
},
["Ping Brother Pike 09/10 Quest Accept RP"] = {
277624,
},
["Holz verbrennen"] = {
277628,
},
["Kobrabiss"] = {
277634,
277635,
},
["Gefasst machen"] = {
278122,
278124,
},
["Unendlicher Zorn"] = {
278130,
278134,
},
["Seismische Welle"] = {
278495,
278497,
278506,
358970,
425027,
},
["Mächtiger Platzhalter"] = {
277641,
},
["Hereinbrechendes Chaos"] = {
277705,
277706,
387355,
417234,
},
["Ruhige Hand"] = {
277957,
277959,
1243494,
1249432,
},
["Blitzschnelle Krallen"] = {
277966,
277969,
},
["Überlaufende Küsten"] = {
278077,
383222,
},
["Cancel Conversations"] = {
277662,
},
["Eistunnel"] = {
277902,
277904,
},
["Resonanz der Ahnen"] = {
277926,
277942,
277943,
},
["Cancel Conversation"] = {
277668,
278199,
278203,
278393,
279590,
280369,
280370,
280371,
280452,
280942,
281418,
299913,
320642,
335397,
337177,
345174,
353941,
},
["Schneller Rundumtritt"] = {
278707,
278710,
},
["Vergangenheit ertränken"] = {
277670,
277924,
281255,
},
["Synapsenschock"] = {
277958,
277960,
},
["Summoned NPC for Ritual"] = {
277672,
},
["Brigantenblitz"] = {
277723,
277724,
277725,
},
["Void Tentacle Cosmetic Base"] = {
277677,
},
["Ewiges Licht"] = {
1249233,
},
["MOTHER Trash Start"] = {
277688,
},
["Glockenschlag"] = {
277689,
278483,
281716,
},
["MOTHER Trash End"] = {
277690,
},
["Pre Faceless Devourer"] = {
277691,
277693,
},
["Pre Zul"] = {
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
["Pre Blood Elemental"] = {
277699,
},
["Eiserner Lichtsucher"] = {
277704,
},
["Swiftwing Abilities - Start Bombing Run"] = {
277710,
},
["Ritualgewand"] = {
277712,
},
["Wasserschlauch"] = {
277713,
430816,
430820,
432079,
},
["Swiftwing Abilities - Bombing Run (Cancel Both)"] = {
277716,
},
["Ping Self - 5. Need Bombing Run"] = {
277718,
},
["Ping Self - 6. Do Default Path"] = {
277722,
},
["Lost Sailor Visual"] = {
277736,
},
["Cosmetic - Hold Tray"] = {
277738,
},
["Ruhestein nach Sturmwind"] = {
277745,
},
["Mother Override Display Power"] = {
277746,
},
["Licht auf dem Wasser"] = {
277749,
278064,
},
["Vielleicht doch nicht so übel"] = {
277753,
},
["Wille des Drachenhäschers"] = {
277755,
277756,
},
["Geschwindigkeitsstärkungseffekt"] = {
277757,
},
["Kill Credit: Crimson Gale Fire"] = {
277761,
},
["Large Fire (Cosmetic)"] = {
277763,
281157,
},
["Small Fire (Cosmetic)"] = {
277766,
},
["Smoldering Fire (Cosmetic)"] = {
277771,
},
["Löwenaspekt"] = {
277773,
},
["Urzeitlicher Schleim"] = {
277775,
},
["Habichtaspekt"] = {
277776,
},
["Theropodenaspekt"] = {
277777,
},
["Champion"] = {
277789,
278584,
283792,
},
["Tatzenhieb"] = {
277794,
},
["End Bombing Run - Go to Crimson Gale"] = {
277798,
},
["Brüllen des Rudels"] = {
277799,
},
["Send Event - Shandris Runs Into Cabin"] = {
277815,
},
["Wilde Klingen"] = {
277817,
277818,
},
["Arktische Kugel"] = {
277824,
},
["Raureifüberzogene Dolche"] = {
277829,
},
["Messer"] = {
277866,
279413,
282785,
},
["Eisiges Gift"] = {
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
["Löffler"] = {
277876,
},
["Royston"] = {
277877,
},
["Zinno"] = {
277878,
},
["Twitti"] = {
277879,
},
["Gimzy"] = {
277880,
},
["Fritz"] = {
277881,
355261,
},
["TwoSocks"] = {
277882,
},
["Karyn"] = {
277883,
},
["Schmuddelbart"] = {
277885,
},
["Sylvester"] = {
277886,
},
["Deshi"] = {
277887,
},
["Flackerkerz"] = {
277888,
},
["Gurgel"] = {
277889,
},
["Vizio"] = {
277890,
},
["Gregg"] = {
277891,
},
["Der alte Li"] = {
277892,
},
["Yuke"] = {
277893,
},
["Langkralle"] = {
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
["Increased Auto Attack Crit"] = {
277903,
},
["Belohnung der Nachsicht"] = {
277906,
},
["Bewegungszone"] = {
277908,
277919,
},
["Belagerungsmaschine beschwören"] = {
277910,
279618,
303496,
},
["Carry Azerite Chuck"] = {
277918,
279682,
},
["War Supply Chest Looted Credit"] = {
277923,
},
["Shurikentornado"] = {
277925,
1264764,
},
["Blocker: Do Not Spawn Additional Vampires For Me Yet"] = {
277927,
},
["8.0 Stormsong - Aura [DNT] - 00 - (MDE)"] = {
277929,
},
["Fettered Sea Jelly"] = {
277930,
},
["Topf mit Schildkrötensuppe"] = {
277931,
},
["8.0 Stormsong - Aura [DNT] - 03 - (MDE)"] = {
277932,
},
["8.0 Carry Two Rag Dolls"] = {
277933,
},
["Sabertron Activate"] = {
277934,
},
["8.0 Stormsong - AOE Effect [DNT] - 01- (MDE)"] = {
277935,
},
["Soap Bubbles"] = {
277936,
},
["8.0 Stormsong - AOE Effect [DNT] - 03- (MDE)"] = {
277937,
},
["Lumpenpuppen"] = {
277940,
},
["8.0 Carry Crab Trap"] = {
277941,
},
["Sturmherz"] = {
277945,
444325,
444326,
},
["Unerträgliche Bürde"] = {
277971,
},
["Disc Boss Achievement Tester"] = {
277978,
277979,
277988,
},
["Cosmetic - Blood Channel (Breakable)"] = {
277983,
},
["Summon Achievement Yogg-Saron Puzzle Box"] = {
277987,
},
["San'layn beschwören"] = {
277993,
},
["Puzzlebox des Yogg-Saron aktivieren"] = {
278000,
278001,
},
["Erfolg für den Fauligen Verschlinger gewähren"] = {
278002,
},
["Fetid Devourer Achievement Checker"] = {
278003,
},
["Gejagt von den San'layn"] = {
278004,
},
["Send Event: Galeheart Arrives"] = {
278005,
},
["Light on the Waters, ping RP"] = {
278011,
},
["Unterdrückungsfeuer"] = {
278012,
},
["Cosmetic - Combat Dummy Pirate Hat"] = {
278013,
},
["Cancel Aura: Hide Player Scene"] = {
278015,
},
["Ritualgewand abbrechen"] = {
278016,
},
["Direktverkabelter Servoarm"] = {
278017,
},
["Override Display Power"] = {
278021,
279748,
279749,
310957,
310958,
317552,
324062,
324185,
327013,
391554,
407698,
},
["Helm absetzen"] = {
278025,
},
["Rune 01 Activated"] = {
278030,
},
["Rune 02 Activated"] = {
278031,
},
["Cosmetic - Raider Dummy Pirate Hat"] = {
278032,
},
["Rune 03 Activated"] = {
278033,
},
["Rune 04 Activated"] = {
278034,
},
["8.0 Carry Cannonball New Anim"] = {
278036,
},
["Boot nach Schicksalsend"] = {
278041,
},
["Magnis Abwehr"] = {
278042,
435178,
},
["Credit - Effigy Placed"] = {
278043,
},
["Lichtgebundene Ankunft"] = {
278046,
},
["Death Catch-All"] = {
278050,
278051,
},
["Aktionsgruppe"] = {
278054,
},
["Aufgeladene Blutformerkugel"] = {
278055,
},
["Raketenstiefel"] = {
278058,
291588,
292586,
457424,
},
["Titanische Überladung"] = {
278070,
},
["Dreven Personal Phase"] = {
278071,
},
["Blitzbiss"] = {
1290797,
},
["Rune 01 State Toggle"] = {
278073,
},
["Rune 02 State Toggle"] = {
278083,
},
["Rune 03 State Toggle"] = {
278084,
},
["Rune 04 State Toggle"] = {
278085,
},
["TEST - Always Clear Sky - Debug Mode"] = {
278091,
},
["Credit - Activated First Rune"] = {
278097,
},
["Credit - Puzzle Failed Lots"] = {
278098,
},
["TEST - Always Storm Sky - Debug Mode"] = {
278099,
},
["Glyphe 'Val'kyr' entfernen"] = {
278114,
},
["Glyphe 'Val'kyr' erlernen"] = {
278116,
},
["Verdunkelte Herzkammer"] = {
278129,
283760,
},
["Sturmstahlsäbel"] = {
278131,
278132,
},
["Sturmhammerhieb"] = {
278137,
278189,
278191,
},
["Staubwolke des persönlichen Ankers"] = {
278141,
},
["Frenetische Raserei"] = {
278144,
},
["Frenetischer Schlag"] = {
278148,
},
["Schwerer Huf"] = {
278149,
},
["Verbleibende Macht von Xalzaix"] = {
278155,
},
["Xalzaix' Starren"] = {
279924,
293822,
},
["G'huuns bezwungenes Tentakel"] = {
278163,
279667,
},
["Search Area Credit"] = {
278162,
},
["Boot von Schicksalsend"] = {
278165,
},
["Dornenklaue"] = {
278175,
},
["Boot nach: Zeb'ahari"] = {
278187,
},
["Schutz der San'layn"] = {
278208,
},
["Flug der San'layn"] = {
278211,
},
["Schwerer Stoß"] = {
278213,
},
["Zügel"] = {
278216,
285621,
286334,
},
["Führen"] = {
278217,
},
["Leerenruf"] = {
307376,
},
["Check Bobber"] = {
278221,
},
["Ping Self - 7. Need Crimson Gale"] = {
278240,
},
["Die Blutschwall"] = {
278245,
},
["Alliance Boss 04 Defeated Convo 02"] = {
278247,
},
["Klingenblattsturm"] = {
278249,
},
["Event - Taelia Arrives"] = {
278250,
},
["Segen des Ewigen Lichts"] = {
278254,
},
["Ping Self - 8. Boss Is Dead"] = {
278256,
},
["Dummy Will of the Corruptor Expires"] = {
278262,
},
["Dead Pig to Villager - Cosmetic Explosion"] = {
278266,
},
["Fire Dissolve In"] = {
278268,
},
["Twittis Flugzeug"] = {
278269,
},
["Civilian Jump into Water"] = {
278270,
},
["Civilian Gets Eaten by Shark"] = {
278274,
},
["Teleport to the Wind's Redemption (Fly In)"] = {
278277,
},
["Bwonsamdi wählen"] = {
278278,
},
["Krag'wa wählen"] = {
278282,
},
["Spieler aus dem Dungeon teleportieren"] = {
278283,
},
["Schrecken der Tiefe"] = {
313231,
},
["Krauloks Stärke"] = {
278288,
},
["Abyssische Beschwörungen"] = {
278289,
278294,
},
["Walk Replacement"] = {
278291,
},
["Verfaulter Mais"] = {
278292,
},
["Irdenen Boten beschwören"] = {
278293,
278315,
},
["Teleport Horde Players Out of Dungeon"] = {
278298,
},
["Verfaulte Kartoffel"] = {
278299,
},
["Verfaulter Apfel"] = {
278300,
312264,
312310,
313135,
},
["Verfaulter Kürbis"] = {
278301,
},
["Verfaulte Orange"] = {
278302,
},
["Verfaulte Melone"] = {
278304,
},
["Verfaulter Knoblauch"] = {
278305,
},
["Verfaulte Steckrübe"] = {
278306,
},
["Verfaulter Speisekürbis"] = {
278307,
},
["Verfaulte Banane"] = {
278308,
},
["Grabmahl"] = {
278316,
},
["Goblinkapitänsruf"] = {
278319,
},
["Mit Affen bedeckt"] = {
278320,
},
["Jagdspeer"] = {
278323,
},
["Leerenschub"] = {
312712,
1221908,
},
["[DNT] Jen's Flavor Spell"] = {
278344,
278345,
278346,
278347,
278349,
278351,
278353,
278354,
278355,
278357,
278687,
278688,
278689,
278691,
278692,
278693,
278694,
278695,
278696,
},
["Bluthass"] = {
278359,
},
["Licht dimmen"] = {
278369,
},
["Schwarz wie Pech"] = {
278373,
},
["Erhöhte Skrupellosigkeit"] = {
278377,
},
["Dunkle Intensität"] = {
278379,
},
["Seegewitter"] = {
278381,
},
["Kaltherzige Instinkte"] = {
278388,
},
["Boot nach: Xibala"] = {
278391,
},
["Beschwörung"] = {
278392,
},
["Boot nach: Hafen von Zuldazar"] = {
278395,
},
["Arterientrennung"] = {
278396,
},
["Warlock - Demonology - Shadow Dissolve In FX"] = {
278398,
},
["Schredder zum Start teleportieren"] = {
278399,
},
["Teleport to the Great Sea (Backup)"] = {
278404,
279728,
},
["Ping Luci to Move"] = {
278405,
},
["Weather - Heavy Rain (Unique)"] = {
278408,
},
["Trügerischer Hieb"] = {
278409,
},
["Monelitfischfinder"] = {
278413,
},
["Gischtvernebeltes Leinen mit Haken"] = {
278414,
},
["Sturmsilbersporen"] = {
278415,
},
["Magnetische Spitzhacke"] = {
278416,
},
["Platinwetzstein"] = {
278417,
},
["Entzauberungsrute"] = {
278418,
},
["Kaleidoskopische Linse"] = {
278419,
},
["Trank des Kräutersuchers"] = {
278420,
},
["Verlegte Begräbnisopfergabe"] = {
278421,
},
["Fass mit blutroter Tinte"] = {
278422,
},
["Bernsteinschlachthorn"] = {
278423,
},
["Ping Luci and Cleardawn"] = {
278424,
},
["Geziefervernichter einsammeln"] = {
278425,
},
["Ping Luci for Cleanup"] = {
278426,
},
["Chemikernotizen"] = {
278428,
},
["Parasitisch"] = {
278431,
},
["Endlose Leere"] = {
278442,
278473,
278477,
},
["Kimbul wählen"] = {
278446,
278797,
},
["Akunda wählen"] = {
278447,
278471,
},
["Lightning FX"] = {
278455,
},
["Zauberschutz kanalisieren"] = {
278457,
},
["Bildnisrekonstruktion"] = {
278476,
},
["Ewige Runenwaffe"] = {
278534,
278543,
},
["Killerfrost"] = {
278603,
},
["Knochen der Verdammten"] = {
279502,
279503,
},
["Durstige Klingen"] = {
278729,
278736,
},
["Cosmetic - Sit (WASit01) - Kmart"] = {
278498,
},
["Augen voll Wut"] = {
279442,
},
["Kreis der Bindung"] = {
278766,
278769,
389718,
},
["Aufstiegsritual"] = {
278503,
},
["Mondschrapnell"] = {
415169,
},
["Chirurgenhände"] = {
278508,
},
["Spritzende Schnitte"] = {
279468,
279471,
},
["Blutige Regeneration"] = {
279536,
279537,
},
["Mitternachtslachs"] = {
278517,
},
["Kaja'Cola nehmen"] = {
278518,
},
["Deadliest Cache: Summon Hook"] = {
278520,
},
["Deadliest Cache: Summon Line"] = {
278521,
},
["Deadliest Cache: Summon Sinker"] = {
278522,
},
["Extrastarke Kaja'Cola"] = {
278524,
},
["Extrastarke Kaja'Cola werfen"] = {
278525,
278526,
},
["Schnellnachladen"] = {
431156,
},
["Überleben der Wildnis"] = {
279589,
},
["Aufdringlich nah"] = {
279591,
279593,
},
["Elektrisierender Funke"] = {
279080,
279081,
},
["Doppeleinäscherung"] = {
279084,
},
["Flammende Gedanken"] = {
383499,
},
["Weißer Tod"] = {
285369,
},
["Die Sandbar"] = {
278545,
},
["Carrying War Trike Battery"] = {
278547,
},
["Seelenfetisch"] = {
278556,
278563,
278567,
},
["Alle Mann an Deck!"] = {
278552,
278555,
1239350,
1239859,
},
["Niuzaos Training"] = {
278767,
383714,
383733,
},
["Beulen und Geschwüre"] = {
278570,
},
["Schlüpfrige Fußarbeit"] = {
279605,
387046,
387047,
},
["Schwache Arme"] = {
278572,
},
["Stahlkappenstiefel"] = {
278575,
},
["Erhobene Geister"] = {
279603,
388551,
},
["Mit Süßigkeiten bestechen"] = {
278578,
},
["Blutgrätsche"] = {
278579,
278621,
278644,
},
["Meridianschläge"] = {
391330,
},
["Tooltip Test"] = {
278588,
},
["Enterkralle"] = {
278601,
},
["Anbrechender Morgen"] = {
1253363,
1253370,
},
["Segelnder Schild"] = {
378457,
},
["Ping Treasure Chest"] = {
278606,
},
["Transform - Druid Bear Form - Night Elf"] = {
278608,
},
["Inspirierender Tatendrang"] = {
393022,
},
["Cosmetic - Stand and Drink Breakable (Meat)"] = {
278613,
},
["Personal Clone Desummon"] = {
278616,
280853,
},
["Cosmetic - Eat Loop, Breakable"] = {
278620,
},
["[DNT] AOE Force Cast"] = {
278623,
278624,
278625,
278626,
278627,
278630,
278631,
278632,
278633,
278634,
278635,
278636,
278638,
278639,
321167,
},
["Taloc Override Display Power"] = {
278647,
},
["Gunst von Jani"] = {
278650,
},
["Rote Karte"] = {
278660,
278669,
278673,
},
["Verborgenes Ersticken"] = {
279703,
385478,
394664,
},
["Federdrang"] = {
278672,
278679,
331047,
331048,
},
["Karl-Jan schlagen"] = {
278674,
},
["Verlorenes Paradies"] = {
278962,
},
["Schnoddergrog"] = {
278678,
},
["Der erste Tanz"] = {
278981,
382505,
470677,
470678,
},
["Naturgegebene Harmonie"] = {
279027,
281823,
443442,
},
["Profane Stärke"] = {
278698,
},
["Zandalar Arena VO Cooldown Aura"] = {
278700,
},
["Abyssische Woge"] = {
278704,
},
["Abscheuliche Verfassung"] = {
278714,
},
["Sprudelnde Geister"] = {
279504,
288384,
462383,
},
["Schnellaufladung"] = {
278716,
},
["Pressure Point (Passive)"] = {
278718,
},
["Plötzlicher Ausbruch"] = {
1260209,
},
["Erfolg fehlgeschlagen"] = {
278726,
},
["Schreckliche Berufung"] = {
279650,
},
["Geziefervernichter überschreiben"] = {
278728,
},
["Opfer darbringen"] = {
278730,
1273321,
},
["Sonarecho"] = {
278731,
},
["Scharfe Klinge"] = {
278734,
312415,
318001,
},
["Dämonischer Meteor"] = {
387396,
},
["Verbotenes Wissen"] = {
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
["Mehlbombe überschreiben"] = {
278739,
},
["Sirenengesang"] = {
278744,
},
["Tobende Verwüstung"] = {
387569,
},
["Chaotisches Inferno"] = {
279672,
279673,
},
["Herr des Krieges"] = {
279202,
279203,
},
["Verstärktes Herz von Azeroth"] = {
278756,
},
["Tollkühner Wirbel"] = {
279632,
283810,
293104,
293105,
1279954,
},
["Überschreiben mit Bienenpheromonen"] = {
278759,
},
["Herzlose Repressalien"] = {
278991,
278999,
},
["Eiserne Festung"] = {
279141,
279142,
},
["Ping Nigel to Appear"] = {
278768,
},
["Zandalar Arena Reaction Trigger - Low Health"] = {
278770,
},
["Zandalar Arena Reaction Trigger"] = {
278771,
},
["Reaktionsauslöser für Arena - niedrige Gesundheit"] = {
278775,
},
["Reaktionsauslöser für Arena"] = {
278776,
},
["Koralle untersuchen"] = {
278778,
},
["Tiefer Schluck"] = {
278779,
},
["Gnomische Drehvorrichtung"] = {
278780,
279275,
},
["Blut gurgeln"] = {
278781,
},
["Bienenpheromone sammeln"] = {
278782,
},
["Dynamit einsammeln"] = {
278791,
},
["Seelendorn töten"] = {
278792,
},
["Alle Azerothszenenzauber abbrechen"] = {
278793,
},
["Ping Amaki Trolls"] = {
278798,
},
["Befehl des Pilzkönigs"] = {
278802,
},
["Projektor aktivieren"] = {
278800,
278801,
403791,
403815,
403819,
403821,
403823,
403824,
},
["Vergiftetes Wasser"] = {
278811,
},
["Anmut des Löwen"] = {
278812,
},
["Schweres Netz"] = {
278822,
},
["Pfadfinder von Battle for Azeroth"] = {
278833,
281576,
},
["Blutige Eruption"] = {
278848,
278850,
278857,
},
["Buch signieren"] = {
278858,
},
["Kälte der Runen"] = {
278862,
},
["Gezeitenblutreaktion"] = {
278863,
},
["Turbogetrieben"] = {
278865,
},
["Aufschlitzen und Aufspießen"] = {
278866,
},
["Milchkanne überschreiben"] = {
278892,
},
["Kräuterkundefalle - Sirenendorn - Allianz"] = {
278896,
},
["Blutkäfer beschwören"] = {
278899,
},
["Kräuterkundefalle - Sirenendorn - Horde"] = {
278900,
},
["Pfeilmacherfedern"] = {
278930,
},
["Fein gezackter Zahn"] = {
278909,
},
["Archäologie von Battle for Azeroth"] = {
278912,
},
["Heymans Ruhestein"] = {
278916,
278949,
},
["Send Pike Event"] = {
278921,
},
["Piña Trolada anbieten"] = {
278922,
},
["Wellenhammer anbieten"] = {
278923,
},
["Bwonzombie anbieten"] = {
278924,
},
["Zuls Gin anbieten"] = {
278925,
},
["Kul Tiras Arena Crowd Boos (Sound Only)"] = {
278926,
},
["Mojo'ito anbieten"] = {
278928,
},
["Janisaft anbieten"] = {
278929,
},
["Amani Mule anbieten"] = {
278932,
},
["Kul Tiras Arena Crowd Cheers (Sound Only)"] = {
278937,
305253,
},
["Boshafte Illusion"] = {
278938,
278995,
},
["Statischer Pilz"] = {
278939,
},
["Schwerer Prankenhieb"] = {
278947,
},
["Sprungklauen"] = {
278948,
278950,
},
["Ausgelöscht"] = {
278959,
},
["Lightning Dissolve Out"] = {
278965,
283844,
},
["Geflügelter Ansturm"] = {
278967,
},
["Jainas Verschwinden"] = {
278970,
278983,
278984,
},
["Erschreckende Präsenz"] = {
278972,
278974,
},
["Ins Horn stoßen"] = {
278987,
280120,
351894,
},
["Blutige Rage"] = {
278990,
},
["Anhänger: Shandris Mondfeder"] = {
278996,
},
["Teleport + Abandon"] = {
279018,
},
["Zauberin beschwören"] = {
279025,
280244,
280273,
280275,
},
["Naturgegebene Harmonie: Feuer"] = {
279028,
},
["Naturgegebene Harmonie: Frost"] = {
279029,
},
["Treibstoffschwall"] = {
279032,
292902,
},
["Naturgegebene Harmonie: Natur"] = {
279033,
},
["Flagge am Kanu von Zem'lan"] = {
279038,
},
["G6-Raketen!"] = {
279040,
279041,
},
["Elitereparaturdrohen S3"] = {
279044,
},
["World Quest Boat (Empty)"] = {
279046,
},
["Auslöser für Arena - niedrige Gesundheit, sterbend"] = {
279047,
},
["Reitara beschwören"] = {
279049,
300175,
},
["Ship Enters Dungeon 2"] = {
279050,
},
["Fläschchen der Unsichtbarkeit entfernen"] = {
279053,
},
["Hervortretendes Rohöl"] = {
279055,
279064,
},
["Humpenhieb"] = {
279060,
303467,
305027,
},
["Lauscht dem Rhythmus der Musik"] = {
279069,
279074,
279075,
281789,
291109,
291116,
},
["Von Akunda entzündetes Feuer"] = {
279077,
},
["Schädel des Reisenden"] = {
281781,
281782,
281783,
281784,
281785,
281787,
281788,
},
["Auf dem Zocalo"] = {
279085,
},
["Gefangener Loa"] = {
279086,
},
["Die Handwerkerterrasse"] = {
279088,
},
["Anfang vom Ende"] = {
279089,
},
["Ist Allianz"] = {
279099,
},
["Vorrik in Höhle anzeigen"] = {
279102,
},
["Pterrordax retten"] = {
279103,
},
["Verstohlenheit verlassen"] = {
279104,
},
["Cancel/Start Conversation"] = {
279108,
},
["Despawn (with Delay)"] = {
279109,
332271,
},
["Deckmatrosen beschwören"] = {
279111,
287763,
},
["Reitelekk"] = {
279119,
},
["Sprengkörper beschwören"] = {
279120,
},
["Skybox Aura"] = {
279122,
},
["Phasing"] = {
279123,
279124,
},
["Mit U-Boot fahren"] = {
279130,
279131,
},
["Lautstarkes Trompeten"] = {
279139,
279144,
},
["Kriegselekk beschwören"] = {
279148,
},
["Deadliest Cache: Desummon Vehicle"] = {
279149,
},
["Kampftrank der Intelligenz"] = {
279162,
279163,
},
["Kampftrank der Beweglichkeit"] = {
279159,
279160,
},
["Kampftrank der Stärke"] = {
279168,
279169,
},
["Kampftrank der Ausdauer"] = {
279165,
279166,
},
["Crawg Eating"] = {
279156,
},
["Heymans Unterschlupf"] = {
279158,
},
["Blutsport"] = {
279193,
279194,
},
["Die Belagerung von Boralus"] = {
279174,
},
["Eisenkiste beschwören"] = {
279175,
279176,
},
["Achtung!"] = {
279177,
290901,
290904,
},
["Die Königsruh"] = {
279178,
},
["Lasst die Vergangenheit sterben"] = {
279198,
},
["Schraubschlag"] = {
279199,
473691,
},
["Verfluchter Verhexer"] = {
372390,
},
["Torgas Taverne"] = {
279229,
},
["Mehr Wumms"] = {
279235,
},
["Explosionstrümmer"] = {
279236,
},
["Geißel von Zem'lan"] = {
279324,
},
["Champion der Vulpera"] = {
279327,
},
["Dünenreiter"] = {
279328,
},
["Bei der Macht der Loa!"] = {
279251,
280779,
},
["Hitzestrahlung"] = {
279252,
},
["Kalzifizierter Panzer"] = {
279254,
},
["The Coup, Replay"] = {
279255,
},
["Zandalar Forever - Closing Scene, Replay"] = {
279256,
},
["Schimmernder Schiefer"] = {
279259,
},
["Blood Gate Cinematic, Replay"] = {
279261,
},
["Replay Blood Troll Threat"] = {
279263,
},
["Flag Rosaline Story"] = {
279265,
279798,
279799,
},
["Netztür öffnen"] = {
279271,
},
["Durchstechender Finger"] = {
279272,
},
["Pterrordaxzähmen leicht gemacht"] = {
279273,
},
["Paku'ai"] = {
279274,
},
["[DNT] Boralus Conversation"] = {
279281,
},
["[DNT]  Pride of Azshara Aura"] = {
279282,
284179,
},
["[DNT] Cosmetic - Falconer Aura"] = {
279283,
281023,
},
["[DNT] Cosmetic - Chimney Sweep"] = {
279284,
281055,
281056,
},
["[DNT] Kill Credit"] = {
279285,
289440,
294736,
294737,
294738,
294911,
294925,
295270,
300386,
307546,
308760,
312447,
315379,
315791,
316955,
317311,
320152,
321298,
321439,
325714,
329708,
332740,
335800,
335874,
347103,
347104,
347105,
347115,
347116,
347117,
347118,
347119,
347120,
347121,
347122,
347123,
347124,
347125,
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
["[DNT] Cancel Aura"] = {
279286,
289656,
305424,
306240,
306446,
313760,
317597,
325581,
331534,
333661,
337608,
338028,
339488,
340367,
340370,
340795,
342775,
347714,
351873,
356478,
369000,
369001,
369002,
369003,
369004,
398537,
399990,
424525,
426549,
452275,
455513,
458883,
465472,
467483,
467982,
471614,
472048,
1216917,
1226695,
1226938,
1239365,
1268740,
1270374,
1270388,
1270389,
1270390,
1272291,
1284812,
1288755,
1290693,
1291711,
1291864,
1293595,
1294047,
1295194,
1296171,
1300592,
1302387,
1315463,
1318911,
},
["[DNT] Large Boat Jump"] = {
279287,
281560,
},
["[DNT] Cancel Thresher Aura"] = {
279288,
},
["[DNT] Set Proudmoore Admiralty to Friendly"] = {
279289,
},
["[DNT] Area Trigger 3"] = {
279290,
},
["[DNT] Flavor Spell"] = {
279291,
279292,
345037,
},
["[DNT] Cosmetic - Paintbrush in Mouth"] = {
279293,
},
["[DNT] Aura Test"] = {
279300,
},
["Furor des Frostwyrms"] = {
279306,
279307,
1229418,
1229441,
1256635,
1256655,
},
["Torcanataeinstellung"] = {
279304,
},
["Rein in den Ranishuranzen"] = {
279305,
279310,
},
["Dornsprechermondschein"] = {
279308,
},
["Das Leben findet einen Weg... ins Jenseits!"] = {
279309,
},
["Spionfänger der 7. Legion"] = {
279311,
},
["Pilzernte"] = {
279314,
},
["Spionfänger der Zandalari"] = {
279315,
279377,
279378,
279380,
},
["In Stein gemeißelt, in Blut geschrieben"] = {
279316,
},
["Völlig außer Hand und Band"] = {
279317,
279376,
},
["Rache wird am besten schnell serviert"] = {
279318,
279375,
},
["Keine Zeit für die Apokalypse"] = {
279319,
279374,
},
["Eine kurze Ruhepause"] = {
279320,
},
["Verbeugt Euch vor Euren Meistern"] = {
279321,
},
["Esst Euer Gemüse"] = {
279322,
},
["Erfahrener Sandangler"] = {
279323,
},
["Vorriks Champion"] = {
279325,
},
["Flag Ancel Chat"] = {
279326,
},
["Wüstenplünderer"] = {
279329,
},
["Cleverer Einsatz mechanischen Sprengstoffs"] = {
279330,
},
["These Hills Sing"] = {
279333,
},
["Trüffeltombola"] = {
279335,
},
["Fliegenschwarm"] = {
279336,
},
["Die finstere Essenz des Erfolgs"] = {
279337,
},
["Teleport nach Stromgarde"] = {
279340,
279518,
279519,
285403,
285404,
},
["Ersthelfer"] = {
279341,
},
["Kurz vor dem Zusammenbruch"] = {
279342,
296921,
},
["+20 Ingenieurskunst von Zandalar"] = {
279349,
},
["Ein großes Ding will Weile haben"] = {
279353,
},
["Feuerwerk in Freihafen"] = {
279358,
},
["Legenden der Gezeitenweisen"] = {
279360,
},
["Unehrenhafte Entlassung"] = {
279364,
},
["Seemannsgarn"] = {
279369,
},
["Ich bin Säbeltron"] = {
279373,
},
["Glänzend!"] = {
279379,
},
["Unbehagliches Gefühl"] = {
279381,
},
["Teleport nach Ar'gorok"] = {
279382,
279499,
279500,
285379,
285380,
},
["NPC Ping"] = {
279383,
279384,
279385,
279386,
279571,
279599,
279698,
279710,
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
["Gorak Tul Exit [DNT]"] = {
279388,
},
["Ersatzzauber"] = {
279389,
279390,
279391,
279392,
279393,
279394,
279395,
},
["Backup Spell [DNT]"] = {
279396,
289658,
289659,
289660,
289661,
289875,
290835,
290864,
290871,
343462,
343463,
343464,
343465,
343466,
343467,
344621,
358665,
358666,
358667,
358670,
358671,
358672,
358673,
358674,
396940,
396941,
400068,
426816,
426861,
},
["Flag Icon Unlock"] = {
279398,
},
["Uralter Balg"] = {
279399,
279400,
},
["Hart"] = {
279411,
},
["Besänftigende Melodie"] = {
279412,
},
["Kriegsfront: Die Schlacht um Stromgarde"] = {
279414,
279443,
},
["Schlachtmesser"] = {
279416,
},
["Erfahrener Soldat"] = {
279423,
},
["Erderschütterndes Zertrümmern"] = {
279438,
279439,
},
["Quest Launch"] = {
410292,
},
["Durchstoß"] = {
279447,
320249,
},
["Zur Verantwortung ziehen"] = {
279448,
},
["Kamerablitz"] = {
279451,
},
["Verlorene Flöte"] = {
279458,
},
["Verwirrende Fratze"] = {
279463,
},
["Salzige Stöße"] = {
279470,
279472,
},
["Zeitstörung"] = {
279482,
},
["Rückblende"] = {
360819,
365972,
369285,
369483,
},
["Bluttrollbedrohung erneut abspielen"] = {
279493,
},
["Launch Unlock Scenario"] = {
279496,
},
["Eine Hexe!"] = {
279509,
279545,
},
["Teleport nach Boralus"] = {
279520,
},
["Blutnebel"] = {
279525,
1263743,
},
["Genn"] = {
279530,
},
["Unterwasserspaziergang"] = {
279535,
381321,
},
["Salzwasserspritzer"] = {
279542,
},
["Ankerstoß"] = {
279544,
},
["Shadow Visual State"] = {
279551,
},
["Verflochtene Mähne"] = {
279555,
340605,
384721,
},
["Königsklinge"] = {
279554,
},
["Feuer in der Nähe"] = {
279562,
},
["Client-Szene abspielen"] = {
279570,
},
["Befreit"] = {
279573,
285868,
},
["Drehende Klingen"] = {
279582,
279584,
},
["Blooming Star Moss Visual (DNT)"] = {
279583,
280159,
},
["Blooming Star Moss Credit (DNT)"] = {
279587,
},
["Ar'gorok bombardieren"] = {
279612,
},
["Zwillingsmonde"] = {
279620,
281847,
},
["Portaleffekt: Astranaar"] = {
279623,
},
["Barstand"] = {
279639,
281819,
},
["Lebhafter Geist"] = {
279646,
279648,
289335,
},
["Nazmir Raid - Disc Boss - Temp Teleport"] = {
279644,
},
["Szene abspielen"] = {
279645,
358532,
362977,
366397,
366414,
},
["Wusch"] = {
279658,
},
["Azeritbrocken tragen"] = {
279668,
},
["Zerschreddern"] = {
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
["Winter's Kiss Cluster Credit (DNT)"] = {
279679,
},
["Winter's Kiss Cluster Visual (DNT)"] = {
279681,
},
["Innig geliebt - Haustier"] = {
279683,
},
["Laserpointer"] = {
279711,
279713,
312050,
340811,
},
["Teleport to the Wind's Redemption (Fly In Backup)"] = {
279727,
},
["Elementarwächter beschwören"] = {
279730,
279755,
279756,
279757,
},
["Bereitmachen für die Schlacht!"] = {
279737,
290165,
},
["Energy Gain [DNT]"] = {
279747,
},
["Maulwurfmaschine verlassen"] = {
279753,
288162,
},
["Beute des gefürchteten Gladiators"] = {
279772,
},
["Beute des gefürchteten Duellanten"] = {
279773,
281083,
281087,
281091,
281804,
},
["Beute des gefürchteten Rivalen"] = {
279774,
281085,
281089,
281093,
281802,
},
["Beute des gefürchteten Herausforderers"] = {
279775,
281084,
281088,
281092,
281803,
},
["Hainpflege"] = {
279779,
},
["Blocker [DNT]"] = {
279781,
279785,
397871,
397875,
399743,
411421,
419396,
},
["Knochenschleudern"] = {
279791,
},
["Glevenschwung"] = {
279788,
},
["Quest abbrechen: Tauziehen"] = {
279789,
},
["Beute des gefürchteten Kämpfers"] = {
279790,
281086,
281090,
281094,
281801,
},
["Stärker rammen"] = {
279803,
},
["Räuber der Wildhämmer"] = {
279817,
},
["Knolle beschwören"] = {
279820,
},
["Greifenreiter"] = {
279823,
},
["Eruptives Potenzial"] = {
279830,
},
["Donk beschwören"] = {
279834,
},
["War Campaign Auto-Launch"] = {
279835,
279836,
279837,
279838,
279839,
279840,
279841,
279842,
279844,
},
["Tot stellen"] = {
443622,
},
["Baum des Lebens beschwören"] = {
279849,
281466,
281467,
281518,
281519,
},
["Gletschereinschlag"] = {
279855,
},
["Oberkommandant"] = {
279879,
279884,
279885,
305599,
},
["Kurbeltuffs Gebräu"] = {
279888,
},
["Rückkehr zur Meereswand"] = {
279892,
},
["Launch Underwater Quests"] = {
279894,
},
["Weidengestalt"] = {
279903,
},
["Fläschchen der Unsichtbarkeit verleihen"] = {
279905,
},
["8.0 Carry Small Turtle"] = {
279906,
},
["Bruchlandung"] = {
279912,
1281745,
},
["Handflächenschläge"] = {
279921,
279922,
392970,
392972,
392973,
},
["Szenario beenden"] = {
279919,
279920,
292438,
},
["Erdenband"] = {
279927,
},
["Sporonite Bomb Achievement Credit"] = {
279931,
},
["Discordant Cadenza Trigger Aura"] = {
279933,
},
["Gerade richtig"] = {
279935,
},
["Fahrstuhlhöhe"] = {
279936,
},
["Ambossthan beschwören"] = {
279938,
279939,
},
["Formel entwickeln"] = {
279944,
},
["Kleiner Freund"] = {
279945,
},
["Geschäftsverhandlungen"] = {
279946,
},
["Gewehr geschultert"] = {
279951,
},
["Unten an den Aufzug teleportieren"] = {
279964,
},
["Giftige Fäule"] = {
279994,
},
["Herz verstärken"] = {
279969,
279970,
279971,
295708,
304787,
},
["Leerer Futtersack"] = {
279984,
},
["Magischen Spaßstein werfen"] = {
279995,
},
["Verstärkung des Herzens"] = {
280083,
280087,
280100,
280150,
280153,
280156,
280424,
},
["Herz von Azeroth verstärken"] = {
294718,
},
["Kul Tiras: Skip Intro"] = {
279998,
},
["Wappnen"] = {
280001,
1281377,
1310319,
},
["Ritual durchführen"] = {
280004,
280067,
280068,
},
["Ritual durchführen: Schritt 1"] = {
280005,
},
["Ritual durchführen: Schritt 2"] = {
280006,
},
["Flammengehärteter Beschlag"] = {
280009,
},
["In Deckung gehen"] = {
280014,
280169,
280170,
},
["Geht an sein Bein"] = {
280016,
280182,
280184,
280187,
},
["Magie abwenden"] = {
280018,
},
["Cancel Shredder Summon"] = {
280019,
},
["Mantel der Verhüllung"] = {
280020,
},
["Rudelgefühl"] = {
280021,
280203,
},
["Ruhmreicher Moment"] = {
280023,
280209,
280210,
311206,
311207,
311209,
},
["Weichklopfaura"] = {
280030,
},
["Remove Brutosaur Food and Grant Kill Credit"] = {
280038,
280054,
280055,
},
["Abseilstrick - Hoch"] = {
280042,
},
["Rappelling Rope Beam"] = {
280043,
},
["Snake Statue [DNT]"] = {
280045,
},
["Kiste aufschließen"] = {
280046,
},
["Echo der Zeit"] = {
280057,
281224,
281225,
281629,
},
["Faulige Gliedmaße"] = {
297580,
},
["Eiserner Stern der Kor'kron"] = {
280076,
},
["Glockenschlag stoppen"] = {
280077,
},
["Laterne stoppen"] = {
280078,
},
["Blut stoppen"] = {
280079,
},
["Zurückgelassenes Signet"] = {
280081,
},
["Val'kyrgestalt"] = {
280082,
},
["Gong der Bleichborken"] = {
280086,
},
["Gegenstandsstufe des Herzens von Azeroth erhöhen"] = {
280094,
295720,
},
["Zu Talanjis Tadel teleportieren"] = {
280096,
},
["Ping Vulpera Boss Fight Allies - Start Fight"] = {
280099,
},
["Kelsey trifft ein"] = {
280103,
},
["Verfolgungszauber"] = {
280105,
},
["Seelenbindernebel"] = {
297160,
},
["Quest"] = {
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
385659,
385660,
385662,
385666,
385667,
385668,
385669,
385670,
385671,
385672,
385674,
385675,
385676,
385677,
385678,
385679,
385680,
385682,
385683,
385684,
385685,
385686,
385687,
385688,
385689,
385690,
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
426020,
426021,
426022,
426023,
426024,
426025,
444381,
444382,
444383,
444385,
444386,
444387,
444388,
444389,
444390,
444391,
444392,
444393,
444394,
444395,
444396,
444397,
444398,
444399,
444400,
444402,
444403,
444404,
444405,
444406,
456530,
466688,
466689,
466690,
466691,
471806,
471807,
471808,
471809,
},
["Weggeworfener Zellenschlüssel"] = {
280118,
280124,
},
["Kriegsmaschinen"] = {
280125,
},
["Kriegsbeil vergraben"] = {
280128,
280211,
280212,
},
["8.0 Fishmonger - Fish and Scroll"] = {
280129,
},
["Dressierter Falke"] = {
280130,
},
["Kelsey beschwören"] = {
280131,
311852,
},
["Eiserne Schwingen"] = {
280135,
280136,
},
["Sethrakkanone beschwören"] = {
280145,
},
["Dünenschreiter"] = {
280151,
},
["Herzbannschriftrolle"] = {
280152,
280158,
},
["Council of Captains Intro Conversation"] = {
280162,
},
["Streubombenhagel"] = {
280163,
280662,
280663,
},
["Weidentalisman"] = {
280164,
280171,
289319,
289320,
289327,
},
["Rumspringende irritierende Pyrosäge"] = {
280168,
},
["Automatischer Selbstkauterisierer"] = {
280172,
},
["Synaptischer Funkenkompensator"] = {
280174,
},
["Relationsnormalisierungsskalierer"] = {
280178,
},
["Wrack erschaffen"] = {
280179,
280180,
},
["Persönlicher Absorb-o-Tron"] = {
280181,
280660,
280661,
},
["Cosmetic - SitGround and Drink Breakable (Vulpera Gourd)"] = {
280194,
},
["Teleport zu Grals Ruf"] = {
280215,
},
["Azerit an sich nehmen"] = {
280216,
},
["Neue Auswahl für azeritverstärkten Gegenstand"] = {
280220,
},
["Teleport zum Hafen von Boralus"] = {
280222,
},
["Sauberen Vogel beschwören"] = {
280225,
},
["Teleport zum Hafen von Zandalar"] = {
280228,
289902,
293685,
},
["Sauberer Vogel"] = {
280239,
},
["Verbesserter wütender Schlag"] = {
280270,
383854,
},
["Hexenwurst"] = {
280271,
},
["Belebende Aura"] = {
280279,
},
["Dolch im Rücken"] = {
280285,
280286,
},
["Irrwisch freisetzen"] = {
280297,
},
["Sailor Interact"] = {
280300,
},
["Send Event - Meerah + Kiro Leave Vorrik's Sanctum"] = {
280305,
},
["Irrwisch auslöschen"] = {
280309,
},
["Finsterer Biss"] = {
280311,
},
["Council of Captains Outro Conversation"] = {
280314,
280341,
280342,
},
["Nathaniel Test FullScreen FX"] = {
280316,
},
["Explodinator 5000"] = {
280327,
280328,
},
["Vulpera Kid - Helmet"] = {
280349,
},
["Conversation: Into the Dunes"] = {
280354,
},
["Geisterhafte Besessenheit"] = {
280360,
},
["Geisterhafte Besessenheit austreiben"] = {
280364,
},
["Waffenbruder"] = {
280366,
280376,
417887,
},
["Kill Credit: Event Complete"] = {
280374,
},
["Akunda's Bite Cluster Credit (DNT)"] = {
280377,
},
["Akunda's Bite Cluster Visual (DNT)"] = {
280379,
},
["Donnernder Einschlag"] = {
280383,
420966,
},
["Druck aufbauen"] = {
280385,
},
["Geisterhafter Besessenheitsstrahl"] = {
280388,
},
["Cosmetic - Void Tendrils"] = {
280390,
},
["Ein \"Tirisch Kuler\" Tanz"] = {
280401,
280535,
280537,
280538,
},
["Blutritus"] = {
280408,
280409,
},
["Rudelansporn"] = {
280411,
280412,
280413,
},
["Tradition der Mag'har"] = {
280416,
},
["Tradition der Dunkeleisenzwerge"] = {
280417,
},
["Azeritsalve"] = {
280437,
280613,
288145,
303351,
},
["Schwarzen Amboss reparieren"] = {
280420,
},
["Erdrückende Angst"] = {
281439,
},
["Ghulmonster"] = {
280428,
},
["Wirbelnde Sande"] = {
280432,
280433,
1221161,
1221164,
1221165,
},
["Herz von Azeroth entfesseln"] = {
280431,
},
["Fluch des Drustkönigs"] = {
280434,
280435,
280445,
},
["Ping Cogbutton"] = {
280438,
},
["Schiff am Horizont"] = {
280448,
280449,
},
["Schlittern mit Stil"] = {
280456,
},
["Frostiger Freistil"] = {
280457,
},
["Flutsch und weg"] = {
280458,
},
["Teleport to the Wind's Redemption (Deck)"] = {
280459,
},
["Sphäre der Harmonie"] = {
280461,
280490,
},
["Trägt Gleve"] = {
280464,
},
["Energie einstellen"] = {
280465,
},
["Trainingslauf"] = {
280466,
},
["Last Stand: Krennan Aranas Guardian Aura - Bug fix WOW8-28953"] = {
280468,
},
["Benötigt die Klagelied"] = {
280477,
},
["Energie auf 0 setzen"] = {
280479,
},
["Quest RP"] = {
280480,
},
["Deck abheben"] = {
280487,
},
["Durchstechende Gleve"] = {
280488,
},
["Zähler für Wagenrennen"] = {
280498,
},
["Drag Race Credit"] = {
280499,
},
["Umbrics Erscheinung"] = {
280511,
},
["Lichtverschmelzung"] = {
280513,
},
["Geballte Ladung"] = {
280515,
},
["World - Generic (Cut to Black - 5 seconds)"] = {
280527,
},
["Kul Tiranischen Becher halten"] = {
280529,
},
["Umbrics Teleport"] = {
280536,
},
["Verstärkter Balg"] = {
280541,
},
["Leichtfußeinlegesohle"] = {
280542,
},
["Gefalteter Stahlbeschlag"] = {
280543,
},
["Federgetriebene Stacheln"] = {
280544,
280545,
},
["Verzauberte Runen"] = {
280546,
},
["Regenbogenmuschelanhänger"] = {
280547,
},
["Gegner in der Nähe angreifen"] = {
280548,
},
["Leistungsfähigkeit vom Fass"] = {
280549,
},
["Gesundheit festlegen (Zufällig 30%-55%)"] = {
280552,
},
["Robuste Rüstungsplatten"] = {
280553,
},
["Archiv der Titanen"] = {
280708,
280709,
},
["Lasermatrix"] = {
280702,
280703,
280706,
},
["Abyssal Scepter Preview"] = {
280562,
},
["Energiefarben überschreiben"] = {
280563,
},
["Hackordnung"] = {
280564,
},
["Schmierige Beute"] = {
280566,
281850,
281852,
281986,
},
["Neuerschaffungsfeld"] = {
280573,
281237,
},
["Flugfacklertod"] = {
280575,
280576,
280589,
},
["Ruhm im Kampf"] = {
280778,
280780,
},
["Credit - Bloodfly"] = {
280578,
},
["Vergeltungsfuror"] = {
280785,
280787,
280788,
},
["Geballte Macht"] = {
280848,
},
["Vereinter Wille"] = {
280830,
280837,
},
["Schlachtfeldfokus"] = {
280816,
280817,
282724,
},
["Flaschen werfen"] = {
280585,
280586,
},
["Fackel entzündet"] = {
280588,
280590,
280591,
},
["Alle Fackeln entzündet"] = {
280592,
281061,
},
["Fackel umschalten"] = {
280593,
280594,
280595,
281039,
},
["Sylvanas' Entschlossenheit"] = {
280806,
280809,
280810,
},
["Gezeitenweisen beschwören"] = {
280599,
280600,
},
["Schleudersitz!"] = {
280602,
296308,
387989,
471468,
1304110,
},
["Schnellflutung"] = {
280614,
280615,
},
["Macht des Befreiers"] = {
280851,
280852,
},
["Letzte Gabe"] = {
280860,
280861,
280862,
},
["Gemeinsam stärker"] = {
280865,
},
["Vereint stehen"] = {
280856,
280858,
},
["Schlachtfeldpräzision"] = {
280854,
280855,
282720,
},
["Anduins Hingabe"] = {
280872,
280874,
280876,
},
["Zitterpflanze"] = {
280635,
},
["Dreckopolis Spezial"] = {
280639,
},
["Grünrotzherzstopper"] = {
280640,
},
["Vision der Zeit"] = {
280641,
},
["Normalisierungsverringerung"] = {
280653,
},
["Normalisierungserhöhung"] = {
280654,
},
["9.0 Blacksmithing - Crafted Reagent 08"] = {
280657,
},
["G.E.S.U.N.D."] = {
280658,
},
["9.0 Blacksmithing - Crafted Reagent 07"] = {
280659,
},
["Lunarkanalisierung"] = {
280664,
},
["Harbor Cannon Fire Cosmetic"] = {
280665,
280666,
280995,
},
["Harbor Azerite Cannon Fire Cosmetic"] = {
280667,
280668,
281013,
},
["Azerite Kill Credit"] = {
280669,
},
["Barbarische Eisenhalsberge"] = {
280671,
},
["Abwehrhaltung"] = {
280675,
},
["Dungeon Intro"] = {
280680,
280685,
},
["Boss 3 Defeated"] = {
280681,
280686,
},
["Boss 4 Intro"] = {
280682,
280687,
},
["Boss 3 Intro"] = {
280683,
280688,
},
["Boss 4 Defeated"] = {
280684,
280689,
},
["INTERNAL BOT - 2 Minute Drain"] = {
280701,
},
["Verborgene Shuriken"] = {
280717,
},
["Geheimtechnik"] = {
280719,
280720,
281786,
282480,
},
["Hearthy raus"] = {
280726,
},
["Legion Legendary - Reduces Damage Taken"] = {
280738,
},
["Legion Legendary - Increase Healing Done"] = {
280739,
},
["Legion Legendary - Reduce Damage Taken and Increase Damage Done"] = {
280741,
},
["Backup Spell"] = {
280758,
},
["Belagerungsbrecher"] = {
280772,
280773,
},
["Riding Transport"] = {
280781,
},
["Anbringen..."] = {
280825,
},
["Bergen..."] = {
280834,
},
["Sabotieren..."] = {
280835,
},
["Macht der Orcs"] = {
280841,
},
["Macht der Trolle"] = {
280842,
},
["Macht der Tauren"] = {
280843,
},
["Macht der Sin'dorei"] = {
280845,
},
["Spinning Dazar'alor Disk Scene"] = {
280857,
},
["Stärke der Menschen"] = {
280866,
},
["Stärke der Nachtelfen"] = {
280867,
},
["Stärke der Zwerge"] = {
280868,
},
["Stärke der Draenei"] = {
280869,
},
["Stärke der Gnome"] = {
280870,
},
["Legend'n der Loa"] = {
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
["Inv"] = {
280903,
},
["Enter Mole Machine"] = {
280928,
},
["Barrage Of Many Bombs - Random (DNT)"] = {
280983,
},
["Entschuldigung, Kumpel"] = {
280985,
281414,
},
["[DNT] Gryphon Ride"] = {
280989,
},
["Taloc Effects [DNT]"] = {
281003,
},
["Last Chance at Humanity: Despawn Personal Summons - Extended fix for WOW8-28953 [DNT]"] = {
281009,
},
["[DNT] Azerite Powder Keg"] = {
281011,
},
["[DNT] Keg Drop"] = {
281021,
281022,
},
["Abklingende Wut"] = {
281038,
},
["Launch Quest (DNT)"] = {
281050,
1242034,
},
["[DNT] Fallhaven Scene"] = {
281051,
281070,
281071,
},
["Überspringen"] = {
281052,
281550,
281553,
},
["[DNT] Raptari Rider"] = {
281054,
281060,
},
["Despawn Personal Phase: Out Like Flynn"] = {
281062,
},
["[DNT] Brannon is Near"] = {
281072,
},
["Signalfeuer des Seefahrers"] = {
281073,
281082,
281097,
},
["Benutzt den großen Talisman der Kontrolle"] = {
281095,
},
["[DNT] Return to Play Area"] = {
281111,
281112,
341769,
341772,
342199,
342200,
},
["[DNT] Reset Ping"] = {
281113,
281212,
328163,
387567,
},
["Kontrolle der Allianz"] = {
281114,
281115,
},
["Kontrolle der Horde"] = {
281116,
281117,
},
["Mole Machine DNT"] = {
281124,
},
["[DNT] Revenant Inactive"] = {
281127,
},
["Piratendublone"] = {
281128,
290479,
},
["Hezrel Message to Talanji (DNT)"] = {
281132,
},
["Azerite Wound (DNT)"] = {
281136,
},
["Foolish Endeavors: Quest Abandon [DNT]"] = {
281137,
},
["[DNT]Cancel Cannon Aura"] = {
281138,
},
["Empfindliche Spielkarten"] = {
281139,
},
["[DNT] Move Quest Abandoned"] = {
281142,
},
["[DNT] Shell Game Match Sound"] = {
281147,
},
["Ettin - Client Scene - DNT"] = {
281148,
},
["Schiffsexplosionen"] = {
281155,
281156,
281163,
},
["PvP Supply Drop Open - Horde Wins"] = {
281158,
},
["PvP Supply Drop Open - Alliance Wins"] = {
281159,
},
["[DNT] Event - Winston Fly In - TSH"] = {
281162,
},
["8.0 PVP - End of Rated Match - Bonus Roll Prompt - Dread Gladiator's Gear"] = {
281164,
285666,
285668,
},
["8.0 PVP - End of Rated Match - Bonus Roll - Dread Gladiator's Gear"] = {
281166,
285665,
285667,
},
["Throw Paper Zeppelin"] = {
281169,
},
["Mission Improbable: Krokk Guardian Aura"] = {
281172,
},
["Dornsprecher beschwören"] = {
281173,
},
["[DNT] Norwington Aura"] = {
281175,
},
["Beschützer des Hochbergs beschwören"] = {
281176,
},
["G'huuns Qualen"] = {
281181,
},
["Quest Complete: Loaded For Bear"] = {
281183,
},
["Azerite Wound Force Cast (DNT)"] = {
281185,
},
["Packpferd beschwören"] = {
281192,
281193,
},
["Glorreiche Standarte"] = {
281215,
281216,
412524,
},
["[DNT] Ping Witches"] = {
281198,
},
["Force Low LOD (Do Not Translate, No Display)"] = {
281206,
},
["Lil' Siege Tower Focus (DNT)"] = {
281221,
},
["Lil' Siege Tower (DNT)"] = {
281222,
},
["Cosmetic - On Fire (DNT)"] = {
281226,
},
["Bananenvorrat"] = {
281227,
},
["Karren mit Entersäbeln"] = {
281228,
},
["Schwarzzahngebräu"] = {
281229,
},
["Harlans Festmahl"] = {
281230,
},
["Lil' War Machine Focus (DNT)"] = {
281233,
},
["Lil' War Machine (DNT)"] = {
281234,
},
["[DNT] Transition"] = {
281235,
432571,
444002,
},
["Lil' Siege Tower Pet Death (DNT)"] = {
281236,
},
["Schnelle Landung"] = {
281240,
281413,
},
["Exotisches Aroma"] = {
281241,
},
["Suicide (DNT)"] = {
281243,
},
["[DNT] Use Abilities Check"] = {
281244,
},
["[DNT] Use Abilities Allowed"] = {
281245,
},
["Geister entfernen"] = {
281246,
340509,
},
["[DNT] Cancel Abilities Allowed Aura"] = {
281250,
},
["Can't See Falstad (DNT)"] = {
281251,
281252,
},
["Test Spell Token - Enchantment (DNT)"] = {
281260,
},
["Ölofen der Yaungol"] = {
281286,
},
["Szene abspielen: Piraten fliehen auch"] = {
281292,
},
["[DNT] The Secret Weapon"] = {
281294,
},
["Perfekt gereifte Banane ernten"] = {
281306,
},
["Preload Personal Phase"] = {
281307,
},
["[DNT] Blood Gate Cinematic"] = {
281321,
},
["Cancel Client Scene (DNT)"] = {
281322,
},
["Handelswindstärke"] = {
281329,
},
["Szene: Auf und davon mit Finn - Fluchtboot"] = {
281331,
},
["Deadliest Cache: Hide Sinker"] = {
281333,
},
["In Water"] = {
281334,
},
["Conversation: Post Movie (Tides of War)"] = {
281343,
},
["Trash Event Outro Conversation"] = {
281345,
281346,
},
["Fan beschwören"] = {
281360,
281367,
281368,
},
["Achievement Complete [DNT]"] = {
281363,
315703,
315704,
315705,
315706,
315707,
315708,
316199,
316201,
316202,
316203,
316204,
316205,
316206,
316207,
316208,
316209,
316332,
316333,
317515,
317516,
317517,
317518,
317519,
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
["On Jaina's Ship"] = {
281378,
},
["Cleanup: Loaded For Bear"] = {
281379,
},
["Farmhand Cleanup"] = {
281380,
},
["[DNT] Alpha State 0%"] = {
281387,
},
["In harten Zeiten"] = {
281390,
},
["Drustecho"] = {
281392,
},
["Portal Effect: Boralus"] = {
281405,
283145,
},
["Portal Effect: Dazar'alor"] = {
281406,
},
["Battleboar Cleanup"] = {
281408,
},
["Brug überprüfen"] = {
281417,
},
["[DNT] Phase"] = {
281435,
410914,
410915,
411025,
411028,
411032,
411034,
411043,
411044,
411148,
411151,
465784,
1224557,
1245120,
1245138,
1253532,
1265126,
1265349,
1283800,
},
["[DNT] Area Trigger 2"] = {
281436,
},
["[DNT] Area Trigger 1"] = {
281437,
},
["[DNT] Cancel Aura - Phase"] = {
281443,
},
["Nothing"] = {
281447,
},
["Gutmütige Geister"] = {
281470,
},
["[DNT] Validated Quest Accept"] = {
281471,
},
["[DNT] Send Event Summon Boat"] = {
281477,
},
["[DNT] Malfurion Arrival"] = {
281478,
},
["[DNT] Boat to Fate's End Exclusion Aura"] = {
281480,
},
["[DNT] Boat to Fate's End Exclusion Aura Cancel and Update"] = {
281481,
},
["Client Scene - DNT"] = {
281485,
281486,
281505,
},
["[DNT] Escape Fate's End"] = {
281487,
},
["[DNT] Clear Quest"] = {
281489,
1247659,
1251769,
1252221,
},
["Nächstes Kleintier anvisieren"] = {
281502,
},
["Uldir Control Node - 01"] = {
281523,
},
["Uldir Control Node - 02"] = {
281524,
},
["Uldir Control Node - 03"] = {
281525,
},
["[DNT] Viq'Goth Attack Scene"] = {
281533,
},
["Sprechender Kopf"] = {
281535,
281536,
1232168,
1232306,
1232307,
1232308,
},
["[DNT] Trogg Attack Scene"] = {
281537,
},
["[DNT] Trogg Defeat Scene"] = {
281538,
},
["[DNT] Play RTC: SLC"] = {
281540,
281612,
},
["Nicht umkämpft"] = {
281561,
},
["[DNT] The Start of Something Good"] = {
281569,
},
["Elric Whalgrene Spawn (DNT)"] = {
281571,
},
["[DNT] Carrying Azerite"] = {
281572,
},
["[DNT] Interact"] = {
281575,
283855,
283857,
283858,
285447,
285449,
285450,
286153,
432693,
432862,
434322,
434325,
434327,
434330,
434627,
434628,
434630,
454561,
454562,
454563,
454565,
454566,
455218,
455355,
455358,
455365,
461454,
462497,
1307011,
1307260,
},
["Lehrt die Fähigkeit 'Pfadfinder von Battle for Azeroth'."] = {
281577,
284751,
},
["Blood Screen Effect"] = {
281578,
},
["Clear the Deck"] = {
281579,
},
["Start Shell Game [DNT]"] = {
281580,
},
["Hinzufügen"] = {
281581,
336124,
417162,
417164,
417165,
417169,
1256170,
1283695,
},
["Grunzer rekrutieren"] = {
281582,
},
["Nazmir Stairs Scene"] = {
281583,
},
["BFA Launch Patch Magni Quest Launch"] = {
281585,
},
["Axtwerfer der Horde"] = {
281594,
281596,
},
["Die Show ist vorbei!"] = {
281601,
281602,
281603,
},
["Ping Priscilla Outro"] = {
281622,
},
["Carry Goat (DNT)"] = {
281628,
},
["Drop Goat (DNT)"] = {
281630,
281631,
},
["Schankkellner"] = {
281632,
},
["Anduin Throne Sit"] = {
281643,
},
["Kampfgeborene Essenz"] = {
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
["[DNT] Send Event"] = {
281650,
287587,
289504,
299684,
299691,
305376,
311606,
315059,
318302,
318304,
320710,
320722,
320744,
321151,
321798,
330501,
330535,
332288,
333034,
333195,
333308,
333664,
333849,
334024,
335201,
335781,
340789,
343865,
343879,
343920,
344377,
346473,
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
["Fußsoldat der Allianz"] = {
281653,
281656,
},
["Scharfschütze der Allianz"] = {
281658,
281660,
},
["Priester der Allianz"] = {
281662,
281664,
},
["Trupps rekrutieren"] = {
281669,
},
["[DNT] Finale Summons"] = {
281674,
281675,
281676,
281678,
281679,
281682,
281684,
281685,
281686,
281688,
281805,
},
["Cosmetic Scene - Ships Attacking Daelin's Gate"] = {
281681,
},
["Attrappe der Silbernen Hand"] = {
281695,
},
["Zul Jump Pad Visual [DNT]"] = {
281703,
},
["Kriegsgezeichnete Essenz"] = {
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
},
["Force Cast Fail State Spells [DNT]"] = {
281710,
},
["Schnitt des Todes"] = {
281711,
},
["Rastlosigkeit"] = {
281736,
281738,
281739,
281744,
},
["Flask of Invisibility (DNT)"] = {
281790,
},
["Play Music (DNT)"] = {
281793,
290710,
290713,
290715,
290716,
291105,
294681,
318226,
318229,
318230,
318231,
318232,
359038,
369013,
373278,
388457,
407783,
413384,
413389,
413390,
425238,
464260,
},
["\"Cities in Dust\" Quest Accept [DNT]"] = {
281811,
},
["Under Cover of Darkness/The Imposter: Mod Stealth Level [DNT]"] = {
281836,
},
["Handelswinde"] = {
281842,
281843,
281844,
},
["Bwonsamdis Freudentag"] = {
281848,
},
["Root & Ignore Gravity [DNT]"] = {
281855,
},
["Bounds"] = {
281859,
},
["Boulder"] = {
281860,
281861,
281862,
281863,
},
["[DNT] Death Trigger"] = {
281867,
281869,
},
["7.0 Artifacts - Warlock Order Formation - Start Scenario - Backup Area Trigger Teleport [DNT]"] = {
281868,
},
["Pfeife des Flugmeisters verbessern: Kriegsfronten"] = {
281872,
},
["Blood Troll Cannibalize (DNT)"] = {
281885,
},
["_JKL - Mod Stat Test [DNL]"] = {
281896,
},
["Grizzeks Raketensprung"] = {
281901,
281902,
281917,
281920,
281921,
281922,
},
["Azeritsprengladung"] = {
281906,
454437,
454438,
},
["Taunt Proc Aura"] = {
281908,
},
["Geheimer Fisch"] = {
345099,
},
["Mörderische Hiebe"] = {
281913,
281914,
},
["Warteschlange für die Dunkelküste"] = {
281915,
},
["Schatten der Jagd"] = {
281919,
},
["Superheroische Landung"] = {
281923,
},
["Zeppelin brennt"] = {
281924,
},
["Wetter klären"] = {
281929,
},
["Tödlicher Hinterhalt"] = {
281932,
},
["Gereizter Affe"] = {
281938,
},
["Chibo tragen"] = {
281941,
281945,
},
["Manierliche Tollkühnheit"] = {
281942,
},
["Botstörer"] = {
281944,
281947,
286455,
290091,
},
["Chibo loslassen"] = {
281946,
},
["Zivilisierte Ohrfeige"] = {
281950,
},
["Köder der hundert Klafter"] = {
293394,
},
["Pterrordaxsturzflug"] = {
281954,
289674,
},
["FX - Test - Mind Blast + Stun (5 sec)"] = {
281958,
},
["Kombinierte Macht"] = {
281959,
},
["Giftiger Kugelfisch"] = {
281964,
281976,
281977,
281988,
},
["Landmine deaktivieren"] = {
281966,
},
["Schredder deaktivieren"] = {
281974,
},
["Verlockende Flammen"] = {
281980,
281981,
281982,
281989,
281995,
},
["Piranhado"] = {
281983,
281984,
281985,
281990,
},
["Chibo verletzt"] = {
281994,
},
["Heilungswucht"] = {
281998,
284505,
},
["[DNT] Despawn and Slow Fall"] = {
282006,
282008,
},
["Zurück in den Kampf"] = {
282015,
},
["Liebe fliegt durch die Luft"] = {
282024,
},
["Nebenhandstoß"] = {
282028,
},
["Niuzaos eiserner Huf"] = {
282029,
},
["Schlag der Hundert Fäuste"] = {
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
["Feuer im Nebel"] = {
282031,
288639,
},
["Ring der Feindseligkeit"] = {
282032,
284146,
284656,
284668,
},
["Jadeschlange"] = {
282033,
284157,
284159,
290721,
},
["Feuerballwurf"] = {
282034,
},
["Lodernder Phönix"] = {
282040,
},
["Geisterreflexionen"] = {
282048,
284173,
284174,
284425,
284426,
284427,
284428,
},
["Entblößen"] = {
282050,
282085,
432965,
435401,
438845,
},
["Nicht entblößt"] = {
282070,
},
["Rechtschaffener Hammer"] = {
282073,
},
["Philip Carter Tracey - Send Event"] = {
282075,
},
["Pakt der Loa"] = {
282079,
282080,
},
["Bestialische Combo"] = {
282082,
289556,
},
["Bestialischer Schlag"] = {
282083,
283078,
},
["BUMM-O-MAT 9000"] = {
282086,
282123,
282125,
286694,
377676,
383995,
383996,
},
["Hammer der Rache"] = {
282092,
282097,
282108,
},
["Geschenk des Windes"] = {
282098,
288305,
290570,
},
["Schwindhose"] = {
282099,
282100,
282101,
282102,
282103,
},
["Pa'kus Zorn"] = {
282107,
282118,
282827,
283690,
},
["Helden verkörpern: Seuchenritter"] = {
282111,
},
["Infiltrieren"] = {
303381,
303398,
327354,
360337,
440319,
457883,
461166,
},
["Alternativkraft wiederherstellen"] = {
282120,
},
["Monströser Wutanfall"] = {
282122,
},
["Carry Sack (Peasant)"] = {
282130,
},
["Scharfe Augen"] = {
282133,
303372,
323554,
362738,
},
["Animalischer Moschus"] = {
282137,
},
["Unwiderstehliches Angebot"] = {
282138,
},
["Blähung"] = {
282141,
},
["Verführerisches Versprechen"] = {
282145,
},
["Seuchenfäule"] = {
282146,
329112,
341565,
},
["Notfallevakuierung"] = {
282150,
},
["Sprengkanone"] = {
283004,
287851,
287890,
288166,
289928,
290502,
290704,
352906,
363483,
},
["Göttlicher Belagerungsbrecher"] = {
282154,
},
["Gonks Zorn"] = {
282155,
282830,
290700,
},
["Leerenstein"] = {
282158,
284684,
284716,
285885,
286764,
286765,
286766,
287240,
},
["Orkanrufer"] = {
282162,
284569,
284597,
285884,
286748,
286749,
286750,
287233,
},
["Satinarmschienen des düsteren Kämpfers"] = {
282164,
},
["Satingürtel des düsteren Kämpfers"] = {
282168,
},
["Dreizack der Tiefsee"] = {
282171,
284768,
284769,
285883,
286688,
286689,
286690,
287237,
},
["WA Carry Log Stack (Upper Body Anim Kit)"] = {
282172,
1230804,
},
["Schildwache der Kaldorei"] = {
282173,
282274,
},
["Satinhose des düsteren Kämpfers"] = {
282175,
},
["Hallendes Schmettern"] = {
282179,
282180,
289055,
311116,
363884,
363934,
372971,
372973,
},
["Seuchenbomben sabotieren"] = {
282189,
},
["Megatomare Zielsuchrakete"] = {
282190,
282212,
282213,
},
["Satinfäustlinge des düsteren Kämpfers"] = {
282191,
},
["Satinstiefel des düsteren Kämpfers"] = {
282194,
},
["Seuchenbombe tragen"] = {
282197,
282232,
313308,
},
["Trank der Gezeiten"] = {
282198,
},
["Abomination In Combat Spells"] = {
282201,
},
["Satinumhang des düsteren Kämpfers"] = {
282204,
},
["Ausgebrannt"] = {
282207,
},
["Trank des Orkans"] = {
282219,
},
["Pandaria Human Peasant Box Carry"] = {
282221,
},
["Trank der Stürme"] = {
282224,
},
["Grant Abomination In Combat Spells"] = {
282226,
},
["Abomination Out of Combat Spells"] = {
282231,
},
["Nachtflutharpune"] = {
282234,
282239,
282240,
},
["Affenreizer 3000"] = {
282236,
282243,
282247,
},
["WA Carry Bomb Thunder Hold New Peasant"] = {
282237,
},
["Seuchenbombenwurf"] = {
282238,
},
["Minenwagen schieben"] = {
282244,
},
["Bogenschütze der Kaldorei"] = {
282251,
282267,
},
["Jäger der Kaldorei"] = {
282253,
282273,
},
["Druide des Zweigs"] = {
282256,
282272,
},
["Alchemist der Verlassenen"] = {
282258,
282279,
},
["Lanzer der Verlassenen"] = {
282260,
282280,
},
["Todeswache der Verlassenen"] = {
282262,
282282,
},
["Meisterschütze der Verlassenen"] = {
282265,
282283,
},
["Keeper of the Grove Out of Combat Spells"] = {
282266,
},
["Keeper of the Grove In Combat Spells"] = {
282268,
},
["Bogen des düsteren Kämpfers"] = {
282277,
},
["Helden verkörpern: Hüter des Hains"] = {
282284,
},
["Kettenarmschützer des düsteren Kämpfers"] = {
282287,
},
["Kettentaillenschutz des düsteren Kämpfers"] = {
282290,
},
["Nachtflutsphäre"] = {
282295,
},
["Abominable Enrage Ready"] = {
282297,
},
["Schimäre der Kaldorei beschwören"] = {
282300,
},
["Schimäre der Kaldorei"] = {
282304,
},
["Kettengamaschen des düsteren Kämpfers"] = {
282302,
},
["Kettenstulpen des düsteren Kämpfers"] = {
282306,
},
["Kettentreter des düsteren Kämpfers"] = {
282309,
},
["Lederarmschützer des düsteren Kämpfers"] = {
282312,
},
["Ledertaillenschutz des düsteren Kämpfers"] = {
282318,
},
["Ledergamaschen des düsteren Kämpfers"] = {
282321,
},
["Lederstulpen des düsteren Kämpfers"] = {
282324,
},
["Ledertreter des düsteren Kämpfers"] = {
282327,
},
["Beutel mit Rauchbomben"] = {
282333,
282350,
},
["Meeresriesengestalt"] = {
282336,
287619,
},
["Intuitionsstab des düsteren Kämpfers"] = {
282343,
},
["Grunzerwächter"] = {
282348,
},
["Abomination: Summon Vehicle"] = {
282355,
},
["Druckentlastung"] = {
282362,
473245,
},
["Prachtmeergreif beschwören"] = {
282366,
282369,
},
["Proudmore Gryphon - Exit at Ship"] = {
282367,
},
["Helden verkörpern: Monstrosität"] = {
282374,
},
["Proudmore Gryphon - Exit at Target"] = {
282375,
},
["Cosmetic - Ice Bridge"] = {
282376,
},
["Wütender Affe"] = {
282379,
},
["Rabiater Affe"] = {
282380,
},
["Schildwachengleve"] = {
282381,
284213,
290163,
290164,
290174,
},
["Nagahexengestalt"] = {
282383,
},
["Makruragestalt"] = {
282385,
287686,
},
["Piratenkrebsgestalt"] = {
282387,
287613,
},
["Jägerin"] = {
282388,
},
["Servoklauen"] = {
282393,
282394,
},
["Eisen beisteuern"] = {
282396,
282455,
282457,
282461,
282492,
282501,
282529,
282971,
},
["Holz beisteuern"] = {
282397,
282456,
282458,
282462,
282496,
282503,
282531,
282972,
},
["Totenglocke"] = {
282399,
},
["Gnomischer Energieschild"] = {
282401,
},
["Funkenimpuls"] = {
282406,
284283,
},
["Combat Phase Aura"] = {
282421,
353039,
},
["Sturmschuppen"] = {
283687,
},
["Reifer Grünkohl"] = {
282426,
},
["Lecker Gemüse"] = {
282429,
},
["Erdrückende Zweifel"] = {
327474,
336581,
},
["Aufschlitzende Klaue"] = {
282444,
289560,
},
["Truppen ausbilden"] = {
282445,
284910,
},
["Kimbuls Zorn"] = {
282446,
282447,
282597,
282834,
283500,
283508,
283691,
290617,
},
["Bombenbot mit kurzer Lunte beschwören"] = {
282554,
282555,
282556,
},
["Shadowy Ghost Visual State, Purple"] = {
282464,
299145,
},
["Voodooentladung"] = {
282467,
282468,
282469,
},
["Greif der Schaumkrone beschwören"] = {
282470,
282600,
},
["Wavecrest Gryphon - Exit at Target"] = {
282472,
282601,
290064,
},
["Altar der Alten"] = {
282478,
282849,
},
["Speere"] = {
282481,
1288800,
1293620,
},
["Chronobeschleunigung"] = {
282482,
},
["Glevenschleuder beschwören"] = {
282490,
},
["Truppen requirieren"] = {
282494,
},
["Ping Assassin"] = {
282504,
},
["Temporaler Rückruf"] = {
282505,
},
["Miranda's Test Aura"] = {
282512,
},
["Zeitportal"] = {
282513,
411957,
1220764,
},
["Gestalt aus den Weiten"] = {
287817,
},
["Gespenst des Todes"] = {
282523,
282526,
},
["Erfindet!"] = {
282525,
282539,
},
["Unsichtbare Verwandlung"] = {
282527,
430713,
},
["Todeserfüllung"] = {
282533,
},
["Synchronous Thread - Mend Rift - Effect"] = {
282534,
294228,
},
["Verkörperung des Todes"] = {
282540,
},
["Tödliches Schmettern"] = {
282543,
282544,
},
["Iron Stores - Can Collect"] = {
282550,
},
["Arsenal"] = {
282557,
285157,
},
["Machtversprechen"] = {
316762,
316772,
},
["Erste-Hilfe-Verbände verlernen - Schneiderei nicht vorhanden"] = {
282563,
},
["Erste-Hilfe-Gegengifte verlernen - Alchemie nicht vorhanden"] = {
282564,
},
["Mondsüchtig"] = {
282574,
},
["Belagerungskanone beschwören"] = {
282575,
318237,
},
["Wood Stores - Can Collect"] = {
282576,
},
["Ressourcenlager"] = {
282577,
},
["Error - Too Much Wood"] = {
282579,
},
["Summon Siege Cannon - Aura"] = {
282580,
},
["Error - No Wood to Collect"] = {
282581,
},
["Feuerschein"] = {
282583,
},
["Delormis Glitzern"] = {
282587,
},
["Summon Siege Cannon - Aura - Cancel"] = {
282593,
},
["Cosmetic - ChannelCastDirected Breakable (With Arcane)"] = {
282595,
},
["Altar"] = {
282598,
285156,
},
["Seuchenbombenbeschuss"] = {
282602,
282612,
},
["Unbeständiges Azeritleuchtfeuer"] = {
282604,
},
["Luffaschwamm mit Federn verlernen - Schneiderei nicht vorhanden"] = {
282606,
},
["Baum des Alters"] = {
282607,
},
["Baum der Ewigkeit"] = {
282608,
},
["Unheimliche Offenbarung"] = {
282623,
},
["Unbeständige Azeritexplosion"] = {
282624,
},
["Unvollständige Gestalt"] = {
361934,
362020,
},
["Leuchteule"] = {
282662,
282663,
},
["Gear Pile Effect"] = {
282665,
},
["Unlearn Inscription Recipes - Draenor Inscription Not Learned (DNT)"] = {
282677,
},
["Galopp des Hains"] = {
282687,
},
["Dreizack wiederherstellen"] = {
282688,
},
["Azeritbrand"] = {
282691,
},
["Synchronous Thread - Mend Rift - Visual"] = {
282697,
},
["Blitz schleudern"] = {
282700,
},
["Soldaten rekrutieren"] = {
282701,
282704,
},
["Void Stone Combat Area"] = {
282705,
},
["Breathe Deep Marker Buff"] = {
282707,
},
["Krachbumms Ballon beschwören"] = {
282708,
},
["Piratenunterschlupf"] = {
282711,
},
["In den Dolch"] = {
282717,
},
["Portal nehmen"] = {
282722,
282987,
},
["100% Bedrohungsreduktion"] = {
282723,
},
["Taxi Path Test"] = {
282725,
},
["Kriegsbanner der Horde halten"] = {
282732,
299384,
},
["Breathe Deep Marker Periodic"] = {
282733,
},
["Breathe Deep Marker Search"] = {
282734,
},
["Seuchenüberzug"] = {
282735,
},
["Loas Zorn"] = {
282736,
},
["Umklammerung der Leere"] = {
283156,
283665,
284734,
286769,
},
["Zanchul Seance Phase"] = {
282739,
},
["Local Transportation - Boralus [DNT]"] = {
282740,
},
["Umbralhülle"] = {
295179,
1258176,
},
["Local Transportation - Zuldazar [DNT]"] = {
282744,
},
["Gewebe der Zeit"] = {
282746,
},
["Obhut der Tiefe"] = {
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
["Feendrachenfähigkeiten außerhalb des Kampfes"] = {
282754,
},
["Helden verkörpern: Feendrache"] = {
282756,
},
["Feendrachenfähigkeiten im Kampf"] = {
282757,
},
["Altar Combat Area"] = {
282758,
},
["Kriegsbanner der Horde (klein)"] = {
282759,
},
["Bomben bereit"] = {
282760,
},
["Bomben weg"] = {
282761,
282762,
},
["Betäubung des inaktiven Golems"] = {
282764,
},
["Gezeitenhüter neu verzaubern"] = {
282765,
},
["Gezeitenhüter verzaubern"] = {
282769,
},
["Nagahaut"] = {
298466,
300797,
300800,
301076,
},
["Panzerschuss"] = {
282776,
},
["Cover Spell"] = {
282783,
282791,
283571,
283763,
283879,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Special Visual)"] = {
282787,
},
["Trigger Pa'ku's Wrath"] = {
282789,
},
["Loa Wrath Controller"] = {
282792,
},
["Trigger Akunda's Wrath"] = {
282793,
},
["Allheilmittel verabreichen"] = {
282794,
},
["Unbeständiges Allheilmittel"] = {
282796,
287420,
},
["Defender - Has Discovered Attacker's Portal Camp"] = {
282797,
},
["Flug der Feen"] = {
282799,
},
["Platinpanzerung"] = {
282801,
},
["Geätztes Gefäß des düsteren Kämpfers"] = {
282803,
},
["Diskombobulator des düsteren Kämpfers"] = {
282806,
},
["Sturmstahlvernichter des düsteren Kämpfers"] = {
282809,
},
["Abgetrennte Qual"] = {
282812,
282813,
282814,
},
["Fire - large Cosmetic"] = {
282821,
},
["Pa'ku beschwören"] = {
282822,
},
["Schrei der Gefallenen"] = {
282823,
286211,
286212,
286213,
},
["Gestohlener Tarner 55"] = {
282824,
},
["Kriechermine beschwören"] = {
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
470541,
470547,
470558,
470559,
},
["Tempolauf"] = {
282832,
},
["[REUSE ME] MTMM"] = {
282836,
},
["Crawler Mine - Abandon Vehicle"] = {
282837,
285734,
},
["Glevenschleuder bauen"] = {
282838,
},
["Pfeife des Kul Tiranischen Waisenkindes"] = {
282840,
},
["Arktische Rüstung"] = {
287282,
287284,
287418,
},
["Akundazauberer beschwören"] = {
282846,
},
["Harpoon Launcher - Naga Visual"] = {
282848,
},
["Attacker - Has Gone Through Portal"] = {
282850,
},
["Zauberszepter des düsteren Kämpfers"] = {
282851,
},
["Darktide Cannon Death"] = {
282852,
},
["Summon Crawler Mine - Aura"] = {
282856,
},
["Stangenwaffe des düsteren Kämpfers"] = {
282859,
},
["Zorn des düsteren Kämpfers"] = {
282862,
},
["Zauberklinge des düsteren Kämpfers"] = {
282865,
},
["Deckstampfer des düsteren Kämpfers"] = {
282868,
},
["Entersäbel des düsteren Kämpfers"] = {
282871,
},
["Glevenbombardement"] = {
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
["Schild des düsteren Kämpfers"] = {
282876,
},
["Minenstopper"] = {
282888,
},
["Plattenarmschützer des düsteren Kämpfers"] = {
282889,
},
["Summon Crawler Mine - Aura - Bridge Approach"] = {
282897,
},
["Portal verfügbar"] = {
282899,
},
["Carry Stone"] = {
282906,
},
["Capture Point Credit"] = {
282911,
334875,
},
["Relikt der Antike"] = {
282912,
283157,
},
["Sturmausrichtung"] = {
282915,
},
["Ozeanausrichtung"] = {
282916,
},
["Volltanken!"] = {
282917,
},
["Dori'thur beschwören"] = {
282919,
282920,
},
["Trigger Gonk's  Wrath"] = {
282922,
},
["Nicht anfassen"] = {
282924,
},
["Dori'thur abbrechen"] = {
282925,
},
["Flavor Spell"] = {
282928,
},
["Azerit zerbrechen"] = {
282929,
282933,
282956,
282958,
282959,
282960,
282961,
},
["Beispiel"] = {
363587,
},
["Zeitweberin Delormi beschwören"] = {
282931,
},
["Zeitweberin Delormi in der Nähe"] = {
282932,
},
["Trigger Kimbul's  Wrath"] = {
282937,
283523,
},
["Azerittruhe beschwören"] = {
282941,
},
["Saboteur in der Nähe"] = {
282951,
},
["Findefix 2000"] = {
282957,
},
["Spionaufdeckung aktiv"] = {
282967,
},
["Freisetzung des Ozeans"] = {
282968,
},
["Kisten tragen"] = {
282973,
454194,
470659,
470660,
},
["Üb3r-Schrauber"] = {
282975,
},
["Zeitaura"] = {
282977,
},
["Always Fail Aura"] = {
282984,
},
["Goblinhöllenmaschine beschwören"] = {
282988,
},
["Goblin Hellion - Exit at Target"] = {
282989,
},
["Reitfledermaus beschwören"] = {
282990,
},
["Rolf Seefink beschwören"] = {
282991,
282992,
},
["Russell den Barden beschwören"] = {
282993,
282994,
},
["Harmonische Salve"] = {
282995,
282996,
},
["Erna Mühlfurt beschwören"] = {
282997,
282998,
},
["Anim Replacement - New Drunk"] = {
282999,
},
["Ravasaurusleine"] = {
283000,
},
["On Deck Cosmetic"] = {
283003,
},
["Rekonfigurierten Umgebungssicherer beschwören"] = {
283007,
},
["Pfützenstampfer"] = {
283017,
},
["Salzwasserfontäne"] = {
283024,
},
["Trigger On Deck Cosmetic"] = {
283028,
283029,
283030,
283031,
284600,
284603,
},
["Store Combat Area"] = {
283034,
},
["Trigger Infinite Shade of Delormi Exit"] = {
283047,
},
["Helene Pohl beschwören"] = {
283057,
283058,
},
["Unholy Aura"] = {
283060,
},
["Entschlüsseln"] = {
283065,
},
["Phasing Aura"] = {
283068,
283937,
},
["Zeitriss beschwören"] = {
283074,
},
["Meeressalzschild"] = {
283080,
},
["Kanoniere befehligen"] = {
283082,
283083,
},
["Wartende Kanoniere der Horde"] = {
283084,
},
["Increase Size - Cosmetic"] = {
283095,
426033,
449967,
},
["Üb3r-Modul: Bombenbots mit kurzer Lunte"] = {
283399,
},
["Zeitweberin Delormis Kanalisierung"] = {
283099,
},
["Holding Treasure Sack + Pirate Flag (Vulpera Male)"] = {
283103,
},
["Mechexplosion"] = {
283113,
},
["Brutzelbüchse der Venture Co."] = {
283118,
},
["Helden verkörpern: Banshee"] = {
283121,
},
["Banshee Out of Combat Spells"] = {
283122,
},
["Banshee In Combat Spells"] = {
283123,
},
["Tödliches Klagen"] = {
286919,
286920,
},
["Azeritbombe platzieren"] = {
283128,
},
["Zeitportalerhöhung"] = {
283131,
},
["Zeitportalverringerung"] = {
283132,
},
["Relikt Macht verleihen"] = {
283139,
},
["Magnetarm"] = {
283143,
283146,
283551,
295699,
305278,
305281,
},
["An Deck"] = {
283144,
},
["Gequälter Elan"] = {
283147,
},
["Gyrokopter der Allianz beschwören"] = {
283148,
283162,
},
["Auf Schimäre aufsitzen"] = {
283150,
},
["Alliance Gyro Copter - Exit at Target"] = {
283158,
},
["Küken beschwören"] = {
283159,
},
["Greifenküken reiten"] = {
283160,
},
["Riesenkrabbe"] = {
283161,
283164,
},
["Maschinengewehr des Flussboots"] = {
283165,
283166,
},
["Zeitweberin Delormis Vorportalkanalisierung: Höhlen der Zeit"] = {
283168,
},
["Ping Timeweaver Delormi - Activate Channel"] = {
283169,
},
["Ping Timeweaver Delormi - Deactivate Channel"] = {
283170,
},
["Misha reiten"] = {
283171,
283172,
},
["Summon Rexxar  (DNT)"] = {
283175,
},
["Summon Zelling   (DNT)"] = {
283176,
},
["Zeitweberin Delormis 3-Sekunden-Kanalisierung"] = {
283177,
},
["Ride Misha  (DNT)"] = {
283178,
},
["Hand voller Äxte"] = {
283186,
283203,
283205,
},
["Bottichbombe"] = {
283188,
},
["Verbrauchte Maische"] = {
283192,
286161,
},
["Kill Credit: Declaration Witnessed"] = {
283194,
},
["Gespräch: Absichtserklärung"] = {
283195,
},
["Gespräch abbrechen: Absichtserklärung"] = {
283198,
},
["Schockkühlen"] = {
286117,
},
["Frachtseil"] = {
283200,
283201,
283204,
},
["Verlassen"] = {
283202,
284794,
284795,
287486,
302724,
351305,
351406,
351477,
351844,
351945,
352350,
354806,
363652,
363653,
370684,
370685,
387078,
392327,
404786,
404798,
407845,
440945,
447223,
457935,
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
1282067,
1285790,
1285792,
},
["Azerite Missile Blast (DNT)"] = {
283210,
},
["Fokussierte Azeritexplosion"] = {
283213,
283214,
283220,
283221,
},
["Wachsame Haltung"] = {
283216,
},
["Violette Flamme halten"] = {
283217,
284718,
},
["Anspornender Schrei!"] = {
283222,
283223,
305509,
305510,
},
["Helden verkörpern: Dryade"] = {
283225,
},
["Dryadenfähigkeiten außerhalb des Kampfes"] = {
283226,
},
["Dryadenfähigkeiten im Kampf"] = {
283227,
},
["Hand der See"] = {
283235,
284525,
},
["Plattentaillenschutz des düsteren Kämpfers"] = {
283239,
},
["Plattenbeinschützer des düsteren Kämpfers"] = {
283242,
},
["Plattenstulpen des düsteren Kämpfers"] = {
283245,
},
["Anims: Stand/Run/Fly/Swim/Walk/Sprint -> Hover"] = {
283246,
},
["Plattenstiefel des düsteren Kämpfers"] = {
283249,
},
["Gespräch: Im Streik"] = {
283253,
},
["Boot zur Angelpunktwerft"] = {
283254,
283607,
},
["Hexendoktorkanalisierung"] = {
283256,
},
["Geistwandlerkanalisierung"] = {
283257,
},
["Unheimliche Krabbe"] = {
283261,
},
["Rp Credit"] = {
283263,
289993,
290041,
290098,
290202,
290252,
290306,
290309,
291568,
291955,
294591,
},
["Rp Event Trigger"] = {
283265,
287646,
},
["Exit Iron Star (Teleport)"] = {
283267,
},
["Fähigkeiten des eisernen Sterns"] = {
283268,
},
["Seance - Zanchul"] = {
283269,
283270,
},
["Apply Phase"] = {
283273,
283533,
284299,
284461,
290887,
293978,
293979,
293981,
356700,
},
["Ermächtigung der Natur"] = {
283277,
},
["Ruf der Natur"] = {
283278,
283279,
286445,
},
["Cosmetic - Sethrak Wear Radar Dish Helm"] = {
283281,
},
["Kanalisierung der Hexpriesterin"] = {
283283,
},
["Berater Belgrum beschwören"] = {
283284,
},
["Taxi Nodes"] = {
283288,
},
["Beschwörung von Berater Belgrum aufrechterhalten"] = {
283289,
},
["Throw Fight Credit"] = {
283292,
},
["Enable Aura (DNT)"] = {
283295,
283296,
283297,
283387,
283389,
287789,
},
["Abgerichteten Pterrordax beschwören"] = {
283313,
283317,
},
["Gut gerüstet"] = {
283315,
},
["Kronenkrabbe"] = {
283316,
},
["Boatride Credit"] = {
283319,
},
["G.M.O.D. fahren"] = {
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
["Quantensturm"] = {
283323,
283344,
},
["Hinauf!"] = {
283327,
301912,
369954,
370397,
},
["Wasserflug"] = {
283328,
283346,
283357,
},
["Pfeil erhalten"] = {
283329,
},
["Beutel des Prüglers"] = {
283330,
},
["Flug nach Drustvar"] = {
283331,
292469,
},
["Iron Star Area Trigger - Damage"] = {
283332,
},
["Gunst der Lordadmiralin"] = {
283339,
},
["Player Credit Aura"] = {
283343,
316670,
},
["Drachenfalken reiten"] = {
283348,
285614,
},
["Blatt im Wind"] = {
283349,
},
["Preisgeldbeutel - GG Ingenieurskunst GmbH"] = {
283354,
},
["Preisgeldbeutel - Lord Sylysthrel"] = {
283364,
},
["Preisgeldbeutel - Xan-Sallish"] = {
283365,
},
["Inquisitor Nottlich"] = {
283366,
},
["Herz der Dornen"] = {
283370,
},
["Void Monster Visual"] = {
283369,
},
["Mishas Ansturm"] = {
283373,
283641,
},
["Azeritstampfer"] = {
283374,
283382,
283385,
},
["Augustus Adler beschwören"] = {
283378,
283379,
},
["Azeritmassaker"] = {
283395,
283396,
},
["Üb3r-Modul: Üb3rwächt3r Mk. X8.0"] = {
283401,
},
["Üb3r-Modul: Üb3r-aufgemotzte Zielattrappe"] = {
283403,
},
["Aviash - Exit at Target"] = {
283415,
290088,
},
["Teleport zu Madorans Arbeitszimmer"] = {
283416,
},
["Teleport zur Altstadt von Eisenschmiede"] = {
283418,
},
["Maximaler Schub"] = {
283421,
283422,
283565,
283593,
},
["Send Trigger 42"] = {
283428,
},
["Ingenieurskompetenz"] = {
283430,
},
["T-Shirt verschießen"] = {
283434,
283451,
285329,
},
["Seuchenverwundbarkeit"] = {
283495,
},
["Konfiszierter Goblinschraubenschlüssel"] = {
283502,
},
["Gequälte Geister"] = {
391284,
},
["Infinite Delormi Exit Visual"] = {
283519,
},
["Übergang des ewigen Drachenschwarms"] = {
283531,
},
["Elchgestalt"] = {
283536,
},
["Vogelgestalt"] = {
283537,
},
["Robbengestalt"] = {
283539,
},
["Kanalisierung von Delormi der Unendlichen"] = {
283545,
},
["Unvermeidliches Ende"] = {
283548,
},
["Frontal Area Trigger"] = {
283549,
290295,
},
["Kanalisierung von Delormi der Unendlichen (3 Sek.)"] = {
283550,
},
["Fluch des Todes"] = {
283552,
283554,
},
["Frost Nova Credit"] = {
283575,
},
["Time Portal Despawn"] = {
283577,
},
["Clone Jaina Passenger"] = {
283581,
},
["frost nova cosmetic"] = {
283591,
},
["Gyrokopter steuern"] = {
283594,
283599,
386968,
},
["Jaina zur Bootsfahrt beschwören"] = {
283603,
},
["Segelnder Papierdrachen"] = {
283613,
},
["Check if part 4 quests have all been accepted"] = {
283615,
},
["Pfeife des Zandalariwaisenkindes"] = {
283620,
},
["Sparring Ping"] = {
283622,
283632,
},
["Federgetriebener Flipper"] = {
283653,
},
["Gefedertes Schmettern"] = {
283654,
283657,
291327,
},
["_JKL - SQL Helper 2"] = {
283656,
},
["Kreuzfahrer der Dunkelschmiede beschwören"] = {
283663,
},
["Gesalbte Jüngerin beschwören"] = {
283664,
},
["Alle Einheiten greifen an"] = {
283666,
},
["Blutroter Sturm"] = {
283668,
1247227,
},
["Ruf der Schimäre"] = {
283683,
283684,
},
["Akundas Zorn"] = {
283692,
},
["Schneller flattern"] = {
283688,
289072,
},
["Teleport Ulduar"] = {
283696,
},
["Makarischer Tiefensog"] = {
283701,
},
["Summon Targets"] = {
283704,
283707,
283725,
283758,
},
["Peon zweiten Grades"] = {
283705,
},
["Chefpeon"] = {
283710,
},
["Leitender Peon"] = {
283711,
},
["Cosmetic - MountFlightIdle"] = {
283756,
},
["Peonschlupfwinkel"] = {
283761,
},
["Kanone bemannen"] = {
283765,
},
["Von Arthas angekettet"] = {
283767,
},
["Sturmfontäne"] = {
283769,
283793,
283794,
},
["Kill Credit: Spirit of Vol'jin"] = {
283785,
},
["Black-out"] = {
283786,
284602,
},
["Schemen"] = {
283790,
335317,
1264692,
},
["Geist von Vol'jin"] = {
283791,
283797,
283902,
284773,
284774,
285366,
285368,
287950,
},
["Licht des Champions"] = {
283795,
},
["Baine Bluthuf"] = {
283798,
},
["Ping Self - Explode"] = {
283800,
},
["Cosmetic Time Bubble"] = {
283801,
},
["Ping Time Bubble - Deactivate"] = {
283802,
},
["Decrowned"] = {
283806,
},
["Schwarzkörperstrahlung"] = {
283809,
},
["Leeroy Jenkins beschwören"] = {
283814,
283815,
},
["[DNT] Catch-All Completion"] = {
283816,
},
["Visual Aura"] = {
283819,
283835,
},
["AzerMEK Prototype Out of Combat Spells"] = {
283823,
},
["Helden verkörpern: AzerMEK-Prototyp"] = {
283824,
},
["AzerMEK Prototype In Combat Spells"] = {
283825,
},
["Experimentelle Fortbewegung"] = {
283826,
},
["Urtum erwecken"] = {
283827,
},
["Nanoverbrennung"] = {
283838,
},
["Reset Quest"] = {
283843,
},
["Gefangenen der Allianz beschwören"] = {
283847,
283848,
},
["Lithia Mech [DNT]"] = {
283849,
283850,
},
["General Trigger 1 to Dori'thur"] = {
283860,
},
["Cancel Maintain Summons"] = {
283861,
290071,
},
["Waldsterben"] = {
283877,
288660,
},
["Lochfraß"] = {
283880,
},
["Mekkadrill beschwören"] = {
283885,
311853,
},
["Force Player Into Seat 3 (DNT)"] = {
283887,
283888,
},
["Kanonenverdampfung"] = {
283893,
},
["Entzauberung unterbrochen"] = {
283896,
},
["Spirit of Vol'jin - Clean Up"] = {
283898,
},
["Xal Talk 01"] = {
283906,
},
["Shadowy Ghost Visual State, Blue"] = {
283907,
294848,
},
["Xal rufen"] = {
283908,
},
["Pfeife des Flugmeisters verbessern: Kriegsfront der Dunkelküste"] = {
283919,
285261,
},
["Schale tragen"] = {
283920,
},
["Lanzensturm"] = {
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
["Summon Sef Iwen Escort (DNT)"] = {
283927,
},
["Jaina Prachtmeer verteidigen"] = {
283931,
},
["Defending Jaina Proudmoore"] = {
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
["Summon Exploding Magmite Dummy Spell"] = {
283954,
},
["Explodierendes Magmit beschwören"] = {
283956,
},
["Gefangenen der Horde beschwören"] = {
283963,
283964,
},
["Hold Disenchantable Item (DNT)"] = {
283967,
283968,
},
["Scenario Teleport"] = {
283975,
},
["Wettschein"] = {
283982,
},
["Gestohlene Versorgungsgüter"] = {
283983,
},
["Blutgetränkter Zylinder"] = {
283984,
},
["Dreiecksbeziehung"] = {
283987,
291791,
},
["Vertuschung"] = {
283988,
291792,
},
["Hoch verschuldet"] = {
283989,
291793,
},
["Lord Sylysthrel"] = {
283990,
},
["Thrall"] = {
283991,
},
["Großer Beutel mit Seelen"] = {
283993,
},
["Düstere Schriftrolle"] = {
283994,
},
["Unterschriebenes Geständnis"] = {
283995,
},
["Talanji bannen"] = {
283998,
},
["Herz"] = {
284000,
291795,
},
["Hut"] = {
284001,
291796,
421635,
},
["Höchstbietender"] = {
284002,
},
["Lichkönig"] = {
284003,
},
["Unsichtbares Schattenmonster"] = {
284004,
},
["Juwelenbesetztes Schwert"] = {
284005,
},
["Halb verzehrtes Bernsteinsamenbrötchen"] = {
284006,
},
["Rote Kleiderfasern"] = {
284007,
},
["Spion der Allianz"] = {
284010,
},
["Langeweile"] = {
284012,
291800,
417892,
},
["Brutosaurusgestalt"] = {
284013,
},
["Fälschung"] = {
284014,
291801,
},
["Schnabelsaurusgestalt"] = {
284015,
},
["Fade to Black and Teleport"] = {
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
["Ladendiebstahl"] = {
284017,
291802,
},
["Zeppelinspucken"] = {
284020,
},
["Grubenboss Buxdotzel"] = {
284022,
},
["Schattenmeister Skrizzik"] = {
284023,
},
["Libbiara Seuchenflucht"] = {
284024,
},
["Aussage"] = {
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
},
["Ich weiß nicht"] = {
284026,
291807,
},
["Funkenbot anfordern"] = {
284042,
284049,
287691,
288410,
},
["Fire Lob Aura"] = {
284054,
},
["Play RTC: [TSW] Tyrande's Denial Credit"] = {
284056,
},
["Play RTC: [TSW] Tyrande's Denial"] = {
284057,
},
["Ancient Drust Relic Visual (DNT)"] = {
284060,
},
["In den Schatten wandeln"] = {
284063,
},
["Wurzeln der Natur"] = {
284071,
284109,
284110,
284122,
},
["Im Fass verstecken"] = {
284080,
},
["Rubinstrahl"] = {
284081,
284105,
284422,
},
["AzerMEK-Strahl"] = {
284082,
284127,
284128,
284133,
},
["Nicht mehr versteckt"] = {
284085,
},
["Wasserboden"] = {
284086,
},
["Erfolgreiche Abwehr"] = {
284089,
},
["Verderbnis des Sonnenbrunnens"] = {
284090,
},
["Tradition der Zandalari"] = {
284091,
294134,
},
["Send Event - Recruit Ignis"] = {
284092,
},
["Tradition von Kul Tiras"] = {
284093,
294135,
},
["Blick der Loa"] = {
284098,
},
["Prozess"] = {
284099,
291770,
},
["Talanji beschwören"] = {
284104,
285363,
},
["Wurzeln beschwören"] = {
284111,
},
["Lithia Respawn Event [DNT]"] = {
284114,
},
["Gespräch: Kommandant Mokor"] = {
284115,
},
["Gespräch: Klingenwache Sonji"] = {
284119,
},
["Donnernder Knall"] = {
284120,
},
["Ping Spell"] = {
284124,
},
["Lithia Clear Mechs [DNT]"] = {
284125,
},
["AzerMEK Beam Channeling"] = {
284129,
},
["Quest Credit: Bitterstone Quarry Captured"] = {
284130,
},
["Wagen"] = {
284132,
315368,
},
["Beute des düsteren Herausforderers"] = {
284134,
284136,
284137,
284138,
284139,
},
["Targeted by AzerMEK Beam"] = {
284140,
},
["Kali - Cone Area Test Spell"] = {
284142,
},
["Schatz öffnen"] = {
284143,
},
["Schwere Schubdüsen"] = {
284145,
},
["Glitzerzeug!"] = {
284147,
284148,
},
["Zersplitterte Erinnerung beschwören"] = {
284150,
},
["Quest Credit: Gloomtide Strand Captured"] = {
284156,
},
["Fade Out + In (Until Canceled)"] = {
284160,
409090,
461977,
},
["Voltaic Flash Visual"] = {
284161,
},
["Voltaischer Blitz"] = {
284262,
288938,
288968,
},
["Genn Leaves War Room"] = {
284170,
},
["Kill AzerMEK Beam Endpoint"] = {
284172,
},
["Zeppelinexplosion"] = {
284178,
},
["Ping Kimbul"] = {
284181,
},
["Abschreckender Hieb"] = {
284185,
},
["Kill Credit: Roles Collect"] = {
284186,
},
["Quests löschen"] = {
284187,
311763,
323458,
},
["Bilgeratte für einen Tag"] = {
284195,
},
["Bilgerattenbanner"] = {
284199,
284343,
459996,
},
["Beute des düsteren Kämpfers"] = {
284207,
284208,
284209,
284210,
284211,
},
["Wächteraura von Azala"] = {
284229,
},
["Wächteraura von Liam"] = {
284230,
},
["Gonk Event 01"] = {
284231,
},
["Gonk Event 02"] = {
284233,
},
["Gonk Event 03"] = {
284234,
},
["Klettern"] = {
284235,
287428,
288445,
291200,
299545,
311726,
311727,
311731,
334234,
334242,
337589,
347549,
365311,
388277,
398273,
417664,
417670,
440041,
449796,
449802,
465806,
465814,
466610,
466611,
466613,
468800,
1215418,
1293627,
1293642,
1293645,
1293648,
1297639,
},
["Kill Credit: Wine Delivered"] = {
284237,
},
["Nomis Wein"] = {
284238,
},
["Leiche schleudern"] = {
284241,
284242,
284246,
284247,
},
["Weinglas"] = {
284243,
345895,
},
["Opening Statements Conversation"] = {
284244,
291828,
},
["Bwonsamdis Handel"] = {
284245,
289422,
289424,
},
["Teleport LFG Dungeon"] = {
284249,
},
["[DNT] Capper RTC"] = {
284250,
284252,
289960,
289961,
292606,
292607,
293785,
293798,
294484,
},
["Brynja beschwören"] = {
284261,
284413,
286656,
},
["Sausendes Sägeblatt"] = {
284263,
285028,
285047,
285050,
285055,
285056,
285058,
285134,
},
["Jungen Torga tragen"] = {
284265,
},
["Cancel Summon Brynja"] = {
284272,
},
["Vorrik beschwören"] = {
284274,
},
["Vertrag: 7. Legion"] = {
284292,
},
["Vertrag: Die Eidgebundenen"] = {
284295,
},
["Embody Hero Dummy Aura"] = {
284278,
},
["Gespräch: Willkommen"] = {
284281,
},
["Zweiten Begleiter beschwören"] = {
284284,
287972,
292140,
292142,
414256,
419167,
451888,
},
["On Ship A"] = {
284286,
},
["On Ship B"] = {
284287,
},
["Sethraliss beschwören"] = {
284300,
},
["Sturmpeische"] = {
284302,
284305,
},
["Inspirierender Ansturm"] = {
284308,
286193,
287870,
460033,
},
["Bilgerattenraserei"] = {
284309,
},
["Kein Fallschaden"] = {
284310,
351342,
397777,
},
["Kill Credit - Body Exhumed (DNT)"] = {
284314,
},
["Cooking: Impossible Drop Flag When Stunned Trigger"] = {
284315,
},
["Sturm klären"] = {
284317,
},
["Beute des düsteren Rivalen"] = {
284318,
284319,
284320,
284321,
284322,
},
["Beute des düsteren Duellanten"] = {
284323,
284324,
284325,
284326,
284327,
},
["Beute der düsteren Elite"] = {
284328,
},
["Kill Event"] = {
284329,
},
["Heavy Ash + Embers"] = {
284331,
},
["Inspiring Charge - End"] = {
284336,
286203,
287875,
},
["Jani beschwören"] = {
284339,
},
["Überreste läutern"] = {
284340,
},
["Leuchtende rote Augen"] = {
284344,
},
["Kein Ziehen"] = {
284348,
},
["Brynja befehligen"] = {
284351,
286658,
286667,
},
["Dunkle Waldläufer erwecken"] = {
284353,
284364,
284386,
284387,
291133,
291135,
},
["Murlocbergbau"] = {
284355,
284356,
},
["Akundas Worte"] = {
284358,
299653,
},
["Meeressturm"] = {
284360,
284361,
284367,
284370,
},
["Invisible Man Transform Cancel"] = {
284368,
},
["Dust Puff (DNT)"] = {
284372,
},
["Präsenz des Todes"] = {
284376,
},
["Bwonsamdis Energetisierung"] = {
284380,
},
["Night Warrior Skybox"] = {
284382,
290853,
},
["Versuchung des Meeres"] = {
284383,
289160,
289178,
},
["Crescent Moon Skybox"] = {
284385,
291501,
},
["Verlockendes Lied"] = {
284404,
284405,
284406,
284410,
284616,
},
["Untergang des Meeres"] = {
284407,
},
["Runenmachtkern verzaubern"] = {
284415,
},
["Sengender Boden"] = {
425438,
},
["Frostkugel beschwören"] = {
284435,
},
["Seal of Reckoning Generate Stack"] = {
284437,
},
["Vol'jins Tod"] = {
284444,
},
["Bwonsamdis Segen"] = {
284446,
284568,
288189,
290373,
},
["Teleport nach Loch Modan"] = {
284452,
},
["Reich des Todes"] = {
284455,
},
["Unterstützung hoch drei"] = {
284456,
},
["Entfesselte Elemente"] = {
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
["Entfesselte Erde"] = {
398883,
398941,
},
["Siegel der Vergeltung"] = {
377053,
1302139,
},
["Geistervortex"] = {
284475,
284478,
284479,
},
["Void Stone Combat Area End"] = {
284477,
},
["Ernter befreien"] = {
284482,
},
["Chatter"] = {
284483,
},
["Loa Wrath Controller (Mythic)"] = {
284484,
},
["Zum Reich des Todes teleportieren"] = {
284486,
},
["Grüner Schild"] = {
284487,
},
["Trigger Krag'wa's Wrath"] = {
284490,
},
["Grünen Schild deaktivieren"] = {
284491,
},
["Trigger Bwonsamdi's Wrath"] = {
284492,
284690,
},
["Cancel Death Phase"] = {
284494,
},
["Spawn Nugg/Jussho"] = {
284497,
},
["Mass Teleport Effect"] = {
284498,
},
["Cosmetic - Void Base"] = {
284499,
},
["Bolzenspucker"] = {
284501,
284503,
292691,
},
["Xals Ende"] = {
284504,
},
["Reparaturprotokoll"] = {
284507,
286309,
},
["Roten Schild deaktivieren"] = {
284509,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 2 - Ping"] = {
284510,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 1 - Ping"] = {
284515,
},
["Beschleunigter Puls"] = {
1266845,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 3 - Ping"] = {
284520,
},
["Geisterausstoß"] = {
284521,
},
["Woodland Poison Notify Caster"] = {
284523,
},
["End Multi-Sided Strike"] = {
284526,
},
["Diamant des unbeirrbaren Beschützers"] = {
284527,
},
["Ruf des blendenden Glaubens"] = {
284528,
},
["Violetten Schild deaktivieren"] = {
284534,
},
["Phantom der Vergeltung beschwören"] = {
284540,
},
["Phantom der Wut beschwören"] = {
284542,
},
["Phantom des Gemetzels beschwören"] = {
284543,
},
["Phantom der Zerstörung beschwören"] = {
284544,
284545,
},
["Erschöpfter Diamant"] = {
284546,
},
["Sonnenbollwerk"] = {
284548,
284552,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 1 - Ping for Last Question"] = {
284550,
},
["Gelber Schild"] = {
284551,
},
["Gelben Schild deaktivieren"] = {
284553,
},
["Blauer Schild"] = {
284555,
},
["Amethyst des Schattenkönigs"] = {
284558,
},
["Blauen Schild deaktivieren"] = {
284560,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 2 - Ping for Last Question"] = {
284564,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 3 - Ping for Last Question"] = {
284566,
},
["Orangefarbener Schild"] = {
284570,
},
["Play Scene, Lightforged Support (DNT)"] = {
284571,
},
["Orangefarbenen Schild deaktivieren"] = {
284572,
},
["Für Anasterian!"] = {
284579,
},
["Trigger Aura"] = {
284580,
284581,
435417,
},
["Red Queen - Room One"] = {
284585,
},
["Wilder Azeritschuss"] = {
284589,
289994,
},
["Azeritbombardierung"] = {
284590,
},
["Macht aufgeben"] = {
284598,
},
["Sorgfältig entzaubern"] = {
284604,
},
["Black-out Conversation"] = {
284605,
},
["Ping Quest Complete (DNT)"] = {
284606,
},
["Geist erwecken"] = {
284608,
369346,
},
["Rubin des fokussierten Animus"] = {
284611,
},
["Fokussierter Animus"] = {
284614,
284624,
},
["Rumpelerde"] = {
284623,
},
["Hände frei"] = {
284626,
},
["Drustrelikt entzaubern"] = {
284627,
285279,
285506,
},
["Xal verlässt Dolch"] = {
284629,
},
["Dreizack platzieren"] = {
284634,
},
["Krone platzieren"] = {
284635,
},
["Stein platzieren"] = {
284636,
},
["Harpunenkanone bemannen"] = {
284637,
},
["A'lars Flammen"] = {
284639,
},
["Return with Bombs Credit"] = {
284641,
},
["Leerer Dolch"] = {
284646,
},
["Aura of Krag'wa"] = {
284650,
284655,
},
["Ash'alah beschwören"] = {
284649,
285209,
},
["Test Team Up 1"] = {
284651,
},
["Luftschiffkampf"] = {
284652,
288147,
289607,
289889,
},
["Test Team Up 2"] = {
284653,
284654,
},
["Stand Aside Trigger"] = {
284659,
},
["COSMETIC - Bonfire W/ Smoke  (2.0, Low Performance) (DNT)"] = {
284660,
},
["Siegel der Läuterung"] = {
286537,
},
["Bwonsamdis Zorn"] = {
284663,
284666,
284673,
284687,
},
["Summon Rideable Ship A Pterrordax"] = {
284665,
},
["Zwergenstarkbier erschaffen"] = {
284667,
},
["Phönixsturm"] = {
284669,
},
["Cancel Summon Wisp"] = {
284670,
},
["Ping Sira"] = {
285188,
286729,
},
["Meteorsprung"] = {
284686,
284715,
293439,
296039,
},
["Summon Rideable Ship B Pterrordax"] = {
284689,
},
["Random Explosions (DNT)"] = {
284692,
284693,
},
["Endless Tincture of Fractional Power (DNT)"] = {
284696,
},
["Surging Alchemist Stone (DNT)"] = {
284697,
},
["Nagabanner"] = {
284698,
},
["Verstärkte Steingestalt"] = {
284699,
284913,
285650,
},
["Bombardierungssteuerung"] = {
284714,
284717,
},
["Crystal Aura"] = {
284731,
},
["Summon Lumberjack (DNT)"] = {
284732,
},
["Verheerende Axt"] = {
284740,
284781,
290955,
},
["Schemen erschaffen"] = {
284743,
284745,
358767,
},
["Nekrotischer Überfluss"] = {
284748,
284749,
285252,
},
["Shade Small Spawn"] = {
284754,
},
["Cancel Personal Phase (DNT)"] = {
284757,
324428,
},
["Nanocombustion Notify Caster"] = {
284758,
},
["Katastrophale Fluten"] = {
284760,
288696,
},
["Gezeitenmacht"] = {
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
["Gesprächsabklingzeit"] = {
284775,
},
["Crackling Power Cosmetic Beam"] = {
284782,
},
["Katapult beschwören"] = {
284783,
},
["Altar der Stürme"] = {
284792,
},
["Gütiges Strahlen!"] = {
284798,
},
["Derek Proudmoore Revived (DNT)"] = {
284800,
},
["Strahlende Aura"] = {
284802,
},
["Protolagenoptimierte Titanenrüstung"] = {
284811,
},
["G.M.O.D. verlassen"] = {
284813,
},
["Smaragd der irdenen Wurzeln"] = {
284814,
},
["Seuchenkatapult der Verlassenen bauen"] = {
284819,
},
["Death Convo"] = {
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
["Eskortiert Sef Iwen"] = {
284829,
},
["Leaves Combat Convo"] = {
284836,
284838,
284839,
284841,
284845,
},
["Activation Area Aura"] = {
284842,
},
["Ability Callout Gift of Wind Convo 01"] = {
284847,
},
["Ability Callout Gift of Wind Convo 02"] = {
284848,
},
["Seuchenbombardement"] = {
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
["Große Gezeitenmacht"] = {
284864,
},
["Tidepriest Soul Visual"] = {
284867,
289247,
},
["Nebelwand"] = {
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
["Teleport To Jaina Fight"] = {
284876,
},
["Ability Callout Thundering Storm Convo 03"] = {
284878,
},
["Ship Controller"] = {
284880,
},
["Opal der entfesselten Wut"] = {
284881,
},
["Geisterhafte Sicht"] = {
284884,
},
["Selbststutzende Hecke"] = {
284885,
292332,
292333,
292985,
294954,
},
["Leerenring"] = {
284892,
},
["Sira Threat 1"] = {
284893,
},
["Sira Threat 2"] = {
284894,
},
["Sira Threat 3"] = {
284895,
},
["Larry, der erste Ruftyp"] = {
284896,
},
["Sira's Glaive Swipe Visual"] = {
284899,
},
["Deep Horde - Rep Dude Reputation 1"] = {
284900,
},
["Avatar des Leidens"] = {
284901,
284902,
284909,
},
["Uraltes Metal tragen"] = {
284908,
},
["Meteorschritt"] = {
284960,
},
["Nazjatar Rep Dude 1 - XP Bar"] = {
284916,
},
["Translocation Pedestal Visual (Brackish Orb)"] = {
284931,
},
["Massenleiden"] = {
284935,
284936,
},
["Kerker der Wächterin"] = {
284946,
284947,
284948,
284949,
315383,
},
["Maievs Gleve"] = {
284951,
284952,
},
["Toter Papagei"] = {
284954,
},
["Flüssiges Metall tragen"] = {
284955,
},
["Führung für Maiev"] = {
284956,
},
["Dem Leiden ein Ende"] = {
284957,
},
["Schatten verlassen"] = {
284962,
284963,
},
["Vol'jin Escorted"] = {
284964,
},
["Zum Aufzug teleportieren"] = {
284967,
},
["Kill Credit: Delaryn's Body Found"] = {
284969,
},
["Lantern Aura"] = {
284970,
284980,
},
["Purified Shard of the Scale - Equip Effect - New Version 8.1"] = {
284971,
},
["Kill Credit: Level Up Training"] = {
284972,
285068,
},
["Stufenaufstieg: Ausbildung abgeschlossen"] = {
284974,
285067,
},
["Kill Credit: Training Skill - Normal Wildlife"] = {
284981,
},
["Blight Trigger"] = {
284985,
285011,
},
["Laminaria an Standort bewegen"] = {
284993,
},
["Zombiestaub"] = {
284994,
284995,
292269,
},
["Larry, der erste Ruftyp, ist in der Nähe"] = {
284996,
},
["Seetangwickelfäuste"] = {
284997,
285378,
},
["Schmieden!"] = {
284999,
285001,
},
["Seetangwickel"] = {
285002,
},
["Zombiestaubtotem"] = {
285003,
},
["Erlebt Erinnerungen"] = {
285004,
},
["Larry Rep Dude 1 - Interact Credit"] = {
285008,
},
["Signal an Nathanos"] = {
285012,
285013,
},
["Münzregen"] = {
285014,
285027,
285046,
405493,
405616,
405617,
},
["Cancel Signal Nathanos"] = {
285016,
},
["Zorn der Tiefe"] = {
285017,
285070,
285071,
285072,
288061,
288109,
288113,
},
["Shiny Shard of the Scale - Equip Effect - New Version 8.1"] = {
285023,
},
["Larry Rep Dude 2 - Interact Credit"] = {
285033,
},
["Larry, der zweite Ruftyp"] = {
285035,
},
["Larry, der zweite Ruftyp, ist in der Nähe"] = {
285036,
},
["Cancel Auras (DNT)"] = {
353496,
354014,
354301,
363285,
},
["Ungeweihtes Sturmsilbererz herstellen"] = {
285051,
},
["Schweigt, Sterbliche!"] = {
285057,
},
["Erstaunt"] = {
285059,
},
["N'Zoths Geschenk"] = {
285061,
},
["Geschenk überreicht"] = {
285062,
},
["Nazjatar Rep Dude 2 - XP Bar"] = {
285065,
},
["Beschwörung von Brann aufrechterhalten"] = {
285076,
},
["Verbesserte Tiefseebundhosen"] = {
285077,
},
["Verbesserte Tiefseehandschuhe"] = {
285078,
},
["Verbesserte Nebelschuppenstiefel"] = {
285079,
},
["Verbesserte Nebelschuppenbeinschützer"] = {
285080,
},
["Verbesserte Sturmstahlgürtung"] = {
285081,
},
["Verbesserte Sturmstahlbeinschützer"] = {
285082,
},
["Verbesserte Sturmstiefel"] = {
285083,
},
["Verbesserte Sturmgamaschen"] = {
285084,
},
["Meeresflut"] = {
285118,
287900,
288258,
290692,
290694,
},
["Pechschwärze zurücksetzen"] = {
285137,
},
["Feindflipper"] = {
285150,
285152,
285153,
},
["Haupthaus"] = {
285159,
},
["Hochburg"] = {
285160,
},
["Festung"] = {
285161,
316605,
},
["Tidal Empowerment Dummy"] = {
285164,
285174,
},
["Objective Complete - Incursions"] = {
285170,
},
["Riss des Vergessens"] = {
285180,
285210,
285225,
},
["Abnehmbare Sägeblätter"] = {
285191,
},
["Schlingendes Dorngestrüpp werfen"] = {
285219,
285220,
285870,
286149,
286172,
289329,
},
["Minenleger"] = {
285199,
},
["Macht des Häuptlings"] = {
285208,
285216,
},
["Lyana beschwören"] = {
285211,
285238,
285262,
285337,
285338,
285935,
285936,
},
["Ash'alah reiten"] = {
285217,
},
["Seele eingesammelt"] = {
285222,
},
["Kill Credit: Training Skill - Large Wildlife"] = {
285235,
},
["Cleansing"] = {
285240,
},
["Orckopf halten"] = {
285260,
},
["Kill Credit: Training Skill - Normal Naga"] = {
285263,
},
["Kill Credit: Training Skill - Large  Naga"] = {
285264,
},
["Kill Credit: Training Skill - Normal Ghost"] = {
285265,
},
["Clean me!"] = {
285273,
},
["Geschenk entfernt"] = {
285278,
297664,
},
["Throw Orc Head"] = {
285282,
},
["Gallywix' Fluchtrucksack"] = {
285283,
285284,
285286,
285287,
285288,
285289,
},
["Spawn Orc Head"] = {
285291,
},
["Frostfluten"] = {
285302,
285305,
},
["G.P.G. aktivieren"] = {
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
["Den Weg erleuchten"] = {
285295,
285486,
285937,
460269,
},
["Ready to Use the Lantern"] = {
285296,
},
["Wo er fiel"] = {
285298,
},
["Bwonsamdi konfrontieren"] = {
285300,
},
["Embassy Credit"] = {
285303,
285317,
},
["Order Army (DNT)"] = {
285304,
288863,
289217,
},
["Order Fleet (DNT)"] = {
285306,
},
["Launch Next Quest"] = {
285308,
},
["Rakeras Armee"] = {
285309,
},
["Schleier des Flüsterns"] = {
285310,
292590,
292594,
},
["Cancel G.P.G. Aura"] = {
285315,
285316,
},
["Schocksturm"] = {
285321,
},
["Order Flyers (DNT)"] = {
285320,
},
["Überreste ausgegraben"] = {
285327,
},
["Kali - Test Channel"] = {
285328,
},
["Zandalariflieger"] = {
285336,
},
["Mysteriöser Nebel"] = {
285341,
},
["Energiewelle"] = {
285342,
285348,
},
["Trank der Vermenschlichung"] = {
285429,
287431,
290426,
290429,
290685,
},
["Unerträgliche Augen von N'Zoth"] = {
285932,
285951,
286110,
295737,
},
["Feuerplage"] = {
285346,
285347,
285355,
290212,
},
["Sturmesheulen"] = {
287144,
},
["Play RTC: [TNW] Tyrande's Darkening Event"] = {
285352,
},
["Play RTC: [TNW] Tyrande's Darkening"] = {
285354,
291099,
},
["Talanjis Hilfe"] = {
285358,
},
["Zenit der Weißen Dame"] = {
285360,
},
["Talanji & Baine"] = {
285364,
287935,
},
["Summon Talanji Ride (DNT)"] = {
285365,
288348,
288354,
288668,
},
["Electric Wake Freezing Tidepool Absorb Visual"] = {
285371,
},
["K.4.M.P.F.-Mine"] = {
285377,
1215072,
1216432,
1216433,
},
["Urzorn"] = {
285381,
468881,
},
["Seetangumwicklung"] = {
285382,
},
["Baine & Talanji entlassen"] = {
285387,
},
["Baine & Talanji abbrechen"] = {
285389,
},
["Elektromagnetisches Feld"] = {
285391,
285888,
291142,
291143,
291144,
291145,
},
["Die Val'kyr konfrontieren"] = {
285392,
285395,
},
["Vol'jin abbrechen"] = {
285396,
},
["Voodooverbindung"] = {
285397,
285401,
},
["Oblivion Sphere Exploit Stop"] = {
285398,
285399,
},
["[DNT] GY's test spell"] = {
285400,
},
["Energized Remnant Visual"] = {
285419,
},
["Bwonsamdis Schwarzes Tor"] = {
285421,
285422,
285439,
285480,
},
["Energiegeladener Überrest beschwören"] = {
285425,
},
["Feuer aus dem Nebel"] = {
285428,
},
["Heroische Mönchsfähigkeit"] = {
285430,
},
["\"Versteckte\" Flammenkanone"] = {
285437,
285440,
294977,
},
["Versteinerndes Sternenlicht"] = {
285442,
},
["N'Zoths Geschenk: Obskurität"] = {
285446,
285457,
285461,
285462,
285465,
285467,
},
["Ring des Eises"] = {
288213,
305501,
},
["Gefrorener Schwall"] = {
285472,
},
["T-Shirt-Kanone"] = {
285473,
285474,
},
["Wildheit der Skrog"] = {
285483,
},
["Laterne bereit"] = {
285487,
285938,
},
["Macht des Schwarzschlunds"] = {
285490,
},
["Lichkönig konfrontieren"] = {
285491,
285492,
287930,
},
["Nächste Quest starten"] = {
285493,
286592,
287178,
},
["Mondgestreift"] = {
285496,
},
["Gurubashistolz"] = {
285500,
},
["Focusing Ruby Visual"] = {
285502,
},
["Arcane Amethyst Visual"] = {
285505,
},
["Monstrositätenleine"] = {
285510,
},
["Balliste bemannen"] = {
285511,
1234739,
1237386,
1238884,
1238885,
},
["\"Dead of Night\" Begin"] = {
285517,
},
["\"The Dead of Night\" Text Cooldown"] = {
285518,
},
["Vantusrune: Champion des Lichts"] = {
285535,
285553,
},
["Vantusrune: Grong"] = {
285536,
285554,
},
["Vantusrune: Jadefeuermeister"] = {
285537,
285555,
289195,
289196,
},
["Vantusrune: Opulenz"] = {
285538,
285556,
},
["Vantusrune: Konklave der Auserwählten"] = {
285539,
285557,
},
["Vantusrune: König Rastakhan"] = {
285540,
285558,
},
["Vantusrune: Hochtüftler Mekkadrill"] = {
285541,
285559,
},
["Vantusrune: Sturmwallblockade"] = {
285542,
285560,
},
["Vantusrune: Lady Jaina Prachtmeer"] = {
285543,
285561,
},
["Unbegreiflicher Schrecken"] = {
285713,
},
["Shed-Ling"] = {
285568,
286187,
},
["Welkender Schuss"] = {
285570,
285866,
},
["\"The Dead of Night\" Start"] = {
285571,
},
["Feinde umreißen"] = {
285573,
285574,
},
["Tritt des aufsteigenden Shed-Ling"] = {
285579,
},
["Teleport zur Schatzkammer der Zandalari"] = {
285580,
},
["Heroischer Hüpfer"] = {
285581,
},
["_JKL - Test Confirmation Prompt"] = {
285583,
},
["Schild eines männlichen Vargul"] = {
285589,
},
["Siegel von Bwonsamdi"] = {
285590,
285592,
286664,
286669,
286695,
291156,
},
["Ghost Trap Stealth (DNT)"] = {
285593,
},
["Dunkles Erwachen"] = {
285599,
285807,
286784,
},
["Invis Self"] = {
285601,
},
["Umbralfesseln"] = {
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
["Großgemacht"] = {
285622,
285841,
285999,
286179,
286230,
287425,
287430,
},
["Val'kyrritual"] = {
285625,
},
["Beschützt das Val'kyrritual"] = {
285626,
285627,
},
["Alle Rituale der Val'kyr abbrechen"] = {
285633,
},
["Geister von Xuen"] = {
285645,
285647,
286497,
287015,
287016,
},
["Cancel Auras Clean Up"] = {
285648,
291585,
},
["Ausbuddeln"] = {
285655,
286242,
286244,
286245,
},
["Bedrohung vom anderen Boot entfernen"] = {
285656,
},
["Affenreizerkern"] = {
285658,
285661,
},
["Kill Credit: Val'kyr Ritual Defended"] = {
285664,
},
["Zurechtstutzer"] = {
285673,
},
["Quizla Sitting On Post (Goblin Female)"] = {
285675,
},
["Reinigende Dunkelheit"] = {
285677,
},
["Junger Dolchkopfhai"] = {
285678,
},
["Aufheizen!"] = {
285682,
},
["Hai treten"] = {
285684,
},
["Periodic Energy Check"] = {
285692,
},
["Statische Unsichtbarkeitsmatrix"] = {
285693,
285731,
},
["Säurebomberzauber"] = {
285695,
},
["Ancient Drust Ash Visual (DNT)"] = {
285698,
},
["[DNT] Cosmetic Bruto Passengers"] = {
285705,
},
["Scharlachheringsköder"] = {
285895,
},
["AI Buff Watcher"] = {
285707,
},
["[DNT] Crowd Scene"] = {
285710,
},
["Translocation Pedestal Visual (Arcane Orb)"] = {
285714,
},
["Cancel Acid Bomber Spells"] = {
285715,
},
["Grain Sack Visual"] = {
285723,
},
["Splitter von Vesara"] = {
285729,
},
["Sprengladungen vorbereiten"] = {
285725,
289951,
289952,
},
["Cosmetic - Lava Geyser"] = {
285733,
},
["Cosmetic - Lava Bubble"] = {
285735,
},
["Sengende Finsternis"] = {
285738,
285812,
},
["Exit Iron Star (No Teleport)"] = {
285740,
},
["Podest aktivieren"] = {
285744,
},
["\"Dark Ranger Round-up\" Text Cooldown"] = {
285746,
},
["Shift Phase"] = {
285747,
287024,
287056,
292143,
309818,
350756,
417553,
},
["Talanji sitzt ab"] = {
285749,
},
["Fire Ship to Ship Cannons Checker"] = {
285751,
285754,
},
["Play IGC: [TOD] Terror of Darkshore"] = {
285752,
286006,
},
["Cosmetic - Boss Submerged"] = {
285753,
},
["Flucht aus Tol Dagor"] = {
285755,
},
["Wächterinnengleve"] = {
285765,
285766,
285791,
285794,
287048,
},
["8.0 Raid - Uldir - Reorigination Array - Boss Killed Credit"] = {
285767,
},
["Warn Players of Release Seal (Retribution) - Frida"] = {
285768,
},
["Warn Players of Release Seal (Reckoning) - Frida"] = {
285769,
},
["Warn Players of Blinding Faith"] = {
285771,
},
["Usha Hohlauge beschwören"] = {
285772,
285778,
},
["Conversation: Megs and Morton's Plan"] = {
285781,
},
["Prachtmeer werden"] = {
285783,
285796,
286083,
},
["Goblinsucher"] = {
285784,
},
["Temp Kill Credit"] = {
285785,
},
["Goblintruppaufdeckung"] = {
285786,
285787,
285788,
285789,
},
["Angriffsbefehle"] = {
285790,
},
["Fließgeschwindigkeitskontrolle"] = {
285797,
},
["Avatartöter"] = {
285798,
},
["Zielflagge"] = {
285800,
285801,
286098,
286099,
},
["Marker Flag Ping"] = {
285802,
},
["Azeritextraktor"] = {
285806,
285848,
},
["Goblinpikser"] = {
285809,
285824,
},
["Hervorlocken"] = {
285810,
331999,
1298904,
},
["Extraktor platzieren"] = {
285811,
285850,
},
["Unsterblichen Wächter rufen"] = {
285820,
286165,
},
["Real Big Power: Cosmetic Phase"] = {
285830,
},
["Azerit extrahieren"] = {
285836,
285837,
285854,
285856,
},
["Kampfgeist des Anführers"] = {
285838,
},
["Jump Starting"] = {
285839,
},
["Wachen in der Nähe"] = {
285847,
285849,
285851,
285852,
285872,
},
["Schwächender Tritt"] = {
285855,
286486,
},
["Hoher Tritt"] = {
285857,
},
["Grongs Grotte"] = {
285863,
},
["AMMOD steuern"] = {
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
["Maiev's Melee Range"] = {
285869,
},
["Grong ist in der Nähe"] = {
285876,
},
["Gedankentilgung"] = {
287931,
},
["Credit - Soul Absorbed"] = {
285886,
},
["Soul Energy Big Fill"] = {
285887,
},
["Xal'atath genährt"] = {
285896,
},
["Vantusrune: Die rastlose Kabale"] = {
285897,
285900,
},
["Vantusrune: Uu'nat, Vorbote der Leere"] = {
285898,
285901,
},
["Hide Boat Ride NPCs"] = {
285899,
},
["Teleport Pad"] = {
285905,
},
["[DNT] Ping"] = {
285906,
285908,
299183,
305775,
368423,
368561,
368562,
368873,
369027,
369315,
369430,
369464,
396946,
396947,
396949,
396950,
396951,
396952,
396953,
396955,
396956,
412039,
418511,
419080,
420352,
421477,
423553,
424971,
428989,
434746,
435212,
435463,
435542,
441719,
441787,
442203,
443647,
445953,
445954,
445956,
456615,
456917,
457350,
457647,
457649,
459661,
459862,
463757,
467845,
467846,
467847,
468505,
468533,
469581,
1214365,
1214366,
1214942,
1221924,
1222885,
1225659,
1227021,
1227067,
1237914,
1238927,
1250911,
1254045,
1254068,
1254069,
1254091,
1256538,
1256539,
1256797,
1258859,
1260238,
1266334,
1266672,
1279702,
1300522,
1300700,
1300726,
1302389,
1306078,
},
["Segen der Nachtkriegerin"] = {
285907,
290834,
},
["Blight Visual"] = {
285909,
},
["Kill Credit + Teleport"] = {
285912,
},
["Telaamon Duel"] = {
285913,
},
["Ermüdete Haltung"] = {
285920,
285922,
},
["Überkopfkaventsmann"] = {
285921,
},
["Water Channel Omni"] = {
285934,
},
["Air Channel Omni"] = {
285946,
},
["Soul Missile (DNT)"] = {
285947,
},
["Fire Channel Omni"] = {
285952,
288781,
},
["Spottkennzeichnung"] = {
285956,
},
["Horde Crate Visual"] = {
285957,
},
["Magenbitter"] = {
285959,
290186,
},
["Grong beschwören"] = {
285960,
287170,
},
["Exit (DNT)"] = {
285961,
285992,
290204,
290205,
290206,
},
["Dust Cloud Impact (Massive)"] = {
285967,
},
["WIP Trap Announce"] = {
285969,
},
["Armee der Zandalari"] = {
285970,
},
["Zerschmetterte Borke"] = {
285971,
},
["Dauerfeuer mit Sprengkanone"] = {
285972,
},
["Earth Channel Omni"] = {
285977,
},
["Kill Credit: Hopper Phase Survived"] = {
285983,
},
["Shared - Arena - On Match End - Both Teams"] = {
285984,
},
["Shared - Arena - On Match End - Winning Team"] = {
285985,
},
["Shared - Arena - On Match End - Losing Team"] = {
285986,
},
["Worship Cosmetic"] = {
285987,
285988,
},
["Grong"] = {
285990,
286216,
286365,
},
["Finish Ride (DNT)"] = {
285991,
},
["Geister des Goldes"] = {
285995,
},
["Outpost Upgrade: Zul'jan Ruins"] = {
286005,
},
["Schlagt mich!"] = {
286023,
287398,
287406,
290477,
295586,
296337,
},
["Gold kanalisieren"] = {
286026,
},
["Goldschlag"] = {
286033,
286035,
286038,
286039,
286040,
},
["WIP Dire Bat Escape Emote"] = {
286036,
},
["Stun Bot High Energy Warning Visual"] = {
286041,
},
["Sanguinated Feast Bunny Cosmetic"] = {
286049,
},
["Ein schmerzhaftes Maß an Schaden"] = {
286059,
},
["Sprecht"] = {
286065,
286140,
},
["Heroes Active Aura"] = {
286076,
},
["Kein Prachtmeer mehr"] = {
286078,
286151,
},
["Manapaffs Verbindung: Gnomeregan"] = {
286079,
},
["Tol Dagor betreten"] = {
286080,
},
["WIP Stand and Defend Emote"] = {
286088,
},
["Umbric beschwören"] = {
286093,
},
["Summon Kelsey in Tank"] = {
286095,
286097,
},
["Summon Umbric"] = {
286096,
},
["Talk to Warden"] = {
286100,
},
["Marker Reached"] = {
286101,
},
["Waiting"] = {
286102,
},
["Manipulation!"] = {
286105,
},
["Summons Dismount (DNT)"] = {
286112,
},
["Quest Credit: Lornesta Mine Captured"] = {
286113,
288234,
},
["Conversation: Reach the Marker"] = {
286115,
},
["Orange Visual"] = {
286116,
},
["Conversation: Test Intelligence"] = {
286118,
},
["Schatten entfernen"] = {
286119,
436130,
1218018,
1218019,
},
["Kill Credit: Marker Reached"] = {
286120,
},
["Replizierende Schatten"] = {
286130,
382506,
},
["Conversation: Test Strength"] = {
286128,
},
["Warte"] = {
286129,
289603,
},
["Barriere beenden"] = {
286132,
},
["Barrier Spawn Spell"] = {
286133,
286137,
287759,
},
["Bonuswurf für Schlachtfelder"] = {
286134,
},
["Kann sich verwandeln"] = {
286136,
290258,
},
["Fähigkeiten aktualisieren"] = {
286141,
},
["N'Zoths Berührung"] = {
286146,
},
["Sehmarkierung"] = {
286150,
},
["Orangefarbener Schraubenschlüssel"] = {
286152,
},
["Conversation: Testing Complete"] = {
286155,
},
["Teleportplattform"] = {
286160,
286162,
286200,
397264,
1213592,
1213609,
},
["Holding Treasure Sack + Pirate Flag (Kul Tiran Skinny Male)"] = {
286173,
},
["Banner der Nebelfockfreibeuter"] = {
286177,
},
["Kalibrieren"] = {
440722,
440726,
440727,
458102,
460961,
1232058,
1232059,
1232060,
},
["Kill Credit: Core Calibrated"] = {
286188,
},
["Violettes Huhn"] = {
286192,
},
["Megabetäubung"] = {
286194,
},
["Purple Visual"] = {
286195,
},
["Nebelfockraserei"] = {
286196,
},
["Banneraura"] = {
286197,
},
["Use GPG Target Mirror Image"] = {
286198,
286205,
286238,
286240,
},
["Use GPG 1 Target Mirror Image"] = {
286199,
286239,
286243,
},
["Use GPG Target Visual"] = {
286201,
286237,
286241,
},
["Schwebender Geist"] = {
286202,
},
["Green Visual"] = {
286214,
},
["Grüne Feder"] = {
286215,
},
["Yellow Visual"] = {
286217,
},
["Gelbe Schraube"] = {
286219,
},
["Großmachen"] = {
286220,
286228,
286248,
},
["Blue Visual"] = {
286223,
},
["Blaues Zahnrad"] = {
286226,
},
["Erlass des Lichts"] = {
286231,
395605,
},
["PvP Flag - Alliance Cosmetic"] = {
286233,
},
["PvP Flag - Horde Cosmetic"] = {
286234,
},
["Ghost Trap Activated (DNT)"] = {
286236,
},
["Conversation: Marker Reached"] = {
286246,
},
["Waiting: Not Recommended"] = {
286251,
},
["Conversation: Not Recommended"] = {
286252,
},
["Conversation: Noted"] = {
286253,
},
["Waiting: Noted"] = {
286254,
},
["Teleport: Sef Iwens Sanktum"] = {
286255,
},
["Nebelfockfreibeuter für einen Tag"] = {
286257,
},
["Nebelfockfreibeuter beschwören"] = {
286258,
},
["Shield Generator Spawn Visual"] = {
286259,
},
["Lantern Target Visual Mirror Image"] = {
286261,
286264,
286286,
},
["Lantern Target Visual"] = {
286265,
286266,
286287,
286288,
},
["Käpt'n Kräcker"] = {
286268,
},
["Conversation: He's Big!"] = {
286273,
},
["Nebelfocksalve"] = {
286280,
},
["Shield Generator Killed Debuff"] = {
286282,
},
["Shield Generator Killed Debuff Tester"] = {
286283,
},
["Kill Shield Generator"] = {
286285,
},
["Gesundheitsverfolgung für Opulenz"] = {
286291,
},
["AI Cast - Cannon Barrage"] = {
286293,
},
["Überzeugender Schlag"] = {
286305,
},
["Sylvanas verabschiedet sich"] = {
286308,
},
["Summon Mole Machine 01"] = {
286311,
},
["Summon Mole Machine 02"] = {
286312,
},
["Bomberprototyp fliegen"] = {
286323,
},
["Signal an die Kanoniere"] = {
286332,
},
["Schutzwall des Gladiators"] = {
286342,
288756,
293809,
},
["Waiting: Enough for Now"] = {
286352,
},
["Verängstigt!"] = {
286363,
},
["Ruf aus der Leere"] = {
286371,
287124,
},
["Kälte des Todes"] = {
1252813,
},
["Scroll Visual"] = {
286376,
},
["Fleischpastete mit Honig"] = {
286381,
},
["Himmlische Macht"] = {
286392,
326732,
1272376,
},
["Ernter beschwören"] = {
286398,
},
["Jaina bei 70% Gesundheit"] = {
286411,
287968,
},
["Ping Mortar"] = {
286413,
},
["Kill Shield Generator Instakill and Visual"] = {
286417,
},
["Cancel Personal Phase"] = {
286419,
286456,
},
["Steuerbordenterkommando"] = {
286421,
},
["Driver Visual"] = {
286422,
},
["Nekrotischer Kern"] = {
286431,
286433,
},
["Wirbelnder Jadesturm"] = {
286436,
},
["Ozean"] = {
286442,
286444,
},
["Wut des Lichts"] = {
415731,
415735,
415736,
},
["Nekrotische Combo"] = {
286450,
289568,
},
["Conversation: Abort!"] = {
286460,
},
["Bot mit Energie versorgen"] = {
286462,
286463,
286720,
286722,
},
["Schildgeneratoren anfordern"] = {
286465,
},
["Energetischer Schlag"] = {
286473,
},
["Feders"] = {
302954,
},
["Stun Bot Death Visual"] = {
286479,
},
["Conversation: Enough for Now"] = {
286485,
},
["Verwandte Seelen"] = {
286487,
},
["Kanonenschuss beschwören"] = {
286506,
},
["Verheerender Axtwirbel"] = {
286509,
},
["Quest angenommen"] = {
286515,
},
["Fort Daelin Assassination Phasing"] = {
286522,
},
["Check if quests accepted (DNT)"] = {
286530,
286933,
305995,
306109,
325586,
},
["Conversation: My Choice"] = {
286535,
},
["Gezeitenpriesterseele beschwören"] = {
286544,
},
["Gezeitenpriesterinnenseele beschwören"] = {
286545,
},
["Sauberer Biss"] = {
286546,
},
["Transmutieren: Kräuter zu Ankerkraut"] = {
286547,
},
["Verhaut mich!"] = {
286553,
},
["Light's Judgment (DNT)"] = {
286557,
},
["Talanjis Zephir"] = {
286564,
286566,
},
["Störende Schemen"] = {
286567,
},
["Talanjis Bannung"] = {
286568,
},
["Hordemusik der Kriegshymnenschlucht"] = {
286572,
},
["Nichts Persönliches"] = {
286579,
},
["Allianzmusik der Kriegshymnenschlucht"] = {
286575,
},
["Scepter Swapped Credit"] = {
286578,
},
["Rennt um Euer Leben!"] = {
286583,
},
["Vorbereitungsmusik"] = {
286584,
},
["Chi-Jis Tanz"] = {
286586,
325201,
438439,
},
["Cancel Fog (DNT)"] = {
286591,
},
["Zuldazar Attack (DNT)"] = {
286594,
},
["Gigavoltladung"] = {
286597,
},
["AI Cast - Gyrocopter Bomb"] = {
286598,
},
["Signal an Gyrokopterpiloten"] = {
286599,
},
["Hide Rakera (DNT)"] = {
286600,
288673,
},
["Hide Talanji (DNT)"] = {
286601,
},
["Hide Rokhan (DNT)"] = {
286602,
288670,
},
["Grappling Hook Rope Effect"] = {
286604,
286620,
},
["Reißende Woge"] = {
286606,
286618,
286619,
286626,
286627,
286629,
287571,
},
["Cancel Hide Rakera (DNT)"] = {
286607,
},
["Cancel Hide Talanji (DNT)"] = {
286608,
},
["Cancel Hide Rokhan (DNT)"] = {
286609,
},
["Cancel Raptor Summon (DNT)"] = {
286610,
},
["Trigger Raal"] = {
286611,
},
["Mole Machine Cosmetics"] = {
286614,
},
["Ride Raal's Pterrordax (DNT)"] = {
286628,
286632,
},
["Blutverdünnung"] = {
286630,
},
["Blutwiederaufbau"] = {
286631,
},
["Cancel Pterrordax Summon (DNT)"] = {
286634,
},
["Portalkanalisierung: Exodar"] = {
286636,
},
["Relikte der Macht"] = {
286638,
286639,
286642,
286643,
},
["Send Event: Flying Machine Arrives"] = {
286640,
},
["Play Blood Moon Cinematic"] = {
286641,
},
["Blutanrufung"] = {
286644,
},
["Blutthermozersetzung"] = {
286647,
},
["Vorwärts stoßen"] = {
286648,
299114,
473844,
},
["Blutchromatografie"] = {
286649,
},
["Blutrekalibierung"] = {
286651,
},
["Bluttransformation"] = {
286652,
},
["Blutveränderung"] = {
286654,
},
["Trainned Pterrordax - Exit at Target"] = {
286655,
290081,
},
["Scenario Complete"] = {
286662,
299154,
},
["Wipe Teleport"] = {
286663,
288396,
288397,
},
["Blutexpulsion"] = {
286665,
},
["Rübe werfen"] = {
286682,
},
["Speisekürbis werfen"] = {
286683,
},
["Anrufung von Elune"] = {
286687,
286691,
},
["Energiekern erschaffen"] = {
286702,
286712,
},
["Omninaturkanalisierung"] = {
286705,
},
["Portalkanalisierung: Pandaria"] = {
286709,
},
["Entflügler X-52"] = {
286710,
286711,
286713,
},
["Ruby Visual"] = {
286715,
},
["Opal Visual"] = {
286716,
},
["Cosmetic - Gnome w/ Gun"] = {
286717,
},
["Schankmaid despawn"] = {
286718,
},
["Emerald Visual"] = {
286721,
},
["Topaz Visual"] = {
286723,
},
["Erweckter Geist"] = {
286724,
},
["Mekkatorque Phase Token Dummy"] = {
286728,
},
["Cosmetic - Black Smoke + Fire"] = {
286730,
},
["Vorgetäuschter Angriff"] = {
286734,
},
["Antimanipulationsprotokoll"] = {
286735,
},
["Glutzorn"] = {
286737,
},
["Zum Ufer fahren"] = {
286738,
},
["Segen des Glutordens"] = {
286739,
},
["Nekrotisches Schmettern"] = {
1257856,
},
["Mondkanalisierung"] = {
286743,
},
["Ping Dissenter: Reason"] = {
286759,
},
["Ping Dissenter: Threaten"] = {
286760,
},
["Ping Dissenter: Attack"] = {
286761,
},
["Kill Credit: Zocalo Dissenter"] = {
286762,
},
["Zorn der Nachtkriegerin"] = {
286777,
289156,
289157,
289159,
},
["Freikommen"] = {
286778,
303675,
341409,
341410,
417462,
453499,
1223090,
1224419,
1290613,
},
["Regelmäßiger Kistenwurf"] = {
286781,
},
["Bwefya befehligen"] = {
286782,
},
["Azeritmunition"] = {
286783,
286800,
286890,
286918,
},
["Quest überprüfen"] = {
286785,
},
["Cancel Conversation (DNT)"] = {
286787,
287458,
287479,
},
["Verseuchte Klinge"] = {
286802,
286803,
},
["Braunpfotenheilung"] = {
286804,
},
["Diamond Visual"] = {
286806,
},
["Warteschlange für den Dunkelstamm"] = {
286808,
},
["Sapphire Visual"] = {
286812,
},
["Warteschlange für die gepeinigten Wächter"] = {
286813,
},
["Warteschlange für den Riss von Aln"] = {
286814,
},
["Warteschlange für die Bogenaquädukte"] = {
286815,
},
["Warteschlange für das Königliche Athenaeum"] = {
286816,
},
["Warteschlange für die Nachtspitze"] = {
286817,
},
["Warteschlange für den Aufstieg des Verräters"] = {
286818,
},
["Warteschlange für die Prüfung der Tapferkeit"] = {
286819,
},
["Warteschlange für die Tore der Hölle"] = {
286820,
},
["Warteschlange für die Klagenden Hallen"] = {
286822,
},
["Warteschlange für die Kammer des Avatars"] = {
286823,
},
["Warteschlange für den Sturz des Betrügers"] = {
286824,
},
["Cosmetic - Blue Smoke"] = {
286825,
},
["Warteschlange für die Lichtbresche"] = {
286826,
},
["Warteschlange für den Verbotenen Abstieg"] = {
286827,
},
["Warteschlange für den Hoffnungsbruch"] = {
286828,
},
["Warteschlange für den Sitz des Pantheons"] = {
286829,
},
["Amethyst Visual"] = {
286831,
},
["Höllische Ketten"] = {
286834,
},
["Gespräch: Beschwerde"] = {
286839,
},
["Warteschlange für die Schlacht um die Dunkelküste"] = {
286850,
},
["Reist zur Dunkelküste"] = {
286852,
},
["Interact (Summon Bon Voyage 6000)"] = {
286853,
286891,
},
["Goblin Rocket - Player (Reverse Cast)"] = {
286858,
},
["Gespräch abbrechen: Beschwerde"] = {
286859,
},
["Resonanzkaskade"] = {
286861,
286888,
368754,
368884,
},
["Wallende bionische Zweistärkenbrille"] = {
286864,
},
["Wallende zahnradgetriebene Schutzbrille"] = {
286867,
},
["Wallende orthogonale Optik"] = {
286870,
},
["Wallende synthetische Augengläser"] = {
286873,
},
["Kanonade"] = {
286876,
286885,
286892,
},
["Force React: Terrace of the Chosen"] = {
286879,
},
["Kill Credit: Prelate Kaj'ra"] = {
286893,
},
["Kill Credit: Terrace Priest"] = {
286895,
},
["Kill Credit: Terrace Dissenter"] = {
286896,
},
["Flammenphiole"] = {
286898,
},
["Elementarfokus"] = {
286899,
},
["Instabiler Geysir"] = {
286902,
286903,
298106,
},
["Waffe auslösen"] = {
286908,
},
["Omnileerenkanalisierung"] = {
286909,
286910,
},
["Interagieren (Pozziks experimentellen Bomber beschwören)"] = {
286912,
},
["Drew Test"] = {
358608,
},
["Gezeitenalchemistenstein"] = {
286921,
},
["Kapitän Hartford"] = {
286924,
},
["Pozzik's Bomber - Player (Reverse Cast)"] = {
286925,
},
["Elementar beherrschen"] = {
286927,
290658,
},
["Selten"] = {
286928,
396396,
},
["Pterrordax Fly to String ID Point"] = {
286929,
},
["Verlorene Erinnerung"] = {
286930,
286937,
286939,
286941,
287003,
},
["Seltene Elite"] = {
286931,
},
["Warn Players of Release Seal (Retribution) - Ra'wani"] = {
286934,
},
["Warn Players of Release Seal (Reckoning) - Ra'wani"] = {
286935,
},
["Paladin Dummy Retribution Warning"] = {
286936,
},
["Paladin Dummy Reckoning Warning"] = {
286938,
},
["Warmachine Cosmetics"] = {
286940,
},
["Mittlere Explosion"] = {
286942,
},
["Tradition der Bronzebarts"] = {
286946,
290845,
},
["Tradition der Sin'dorei"] = {
286948,
290839,
},
["Tektonischer Donner"] = {
286967,
286976,
},
["Rp Start Credit"] = {
286950,
290135,
},
["Rp Done Credit"] = {
286951,
297056,
298340,
},
["Spitze Stacheln"] = {
286953,
290480,
},
["Titanenmurloc"] = {
286955,
},
["Elementarregeneration"] = {
286956,
},
["Teleport to Darkshore"] = {
286957,
286958,
286959,
286960,
286961,
286962,
},
["Wasserelementar befehligen"] = {
286970,
},
["Lost Memory 1"] = {
286977,
},
["Omnibot Aura"] = {
286982,
},
["Water Gun Aura"] = {
286983,
},
["Lost Memory 2"] = {
286984,
},
["Lost Memory 3"] = {
286985,
},
["Lost Memory 4"] = {
286986,
},
["Army Leaves (DNT)"] = {
286990,
},
["Gezeitenfaust"] = {
286997,
296546,
296566,
},
["Cargo Bot Aura"] = {
287001,
},
["Fehlschlag!"] = {
287005,
},
["Finish Water Fight (DNT)"] = {
287006,
},
["Cancel Water Elemental Summon (DNT)"] = {
287007,
287219,
288903,
288912,
289946,
289947,
},
["Bombenwurf"] = {
287021,
},
["Spawn Shield Visual"] = {
287025,
},
["Münzenschwung"] = {
287037,
405491,
},
["Die Leere leiten"] = {
287050,
},
["Tempestions Wetter"] = {
287051,
},
["Xuens Zorn"] = {
287062,
287063,
396166,
396167,
396168,
440833,
},
["Schwarze Pfeile"] = {
287069,
},
["Abreise von Tol Dagor"] = {
287065,
1216229,
1217895,
},
["Macht ansammeln"] = {
287070,
},
["Flüssiges Gold"] = {
1218155,
1303397,
},
["Befehl von Xal'atath"] = {
287076,
},
["Mitglied der Bürgerwehr"] = {
287079,
},
["Frostriss"] = {
287084,
1287337,
1287343,
1306285,
},
["Holz platzieren"] = {
287085,
},
["Ghost Trap Periodic Search (DNT)"] = {
287086,
},
["Seide platzieren"] = {
287088,
},
["Runenmachtkern platzieren"] = {
287089,
},
["Schlachtbestie kontrollieren"] = {
287090,
287091,
305069,
},
["Irrwisch inspirieren"] = {
287092,
},
["Fatale Folgen"] = {
287097,
},
["Jägernetz"] = {
287094,
},
["Bär zähmen"] = {
287095,
},
["Charmoffensive"] = {
287104,
287105,
287106,
},
["Warn Players of Ire of the Deep - Laminaria"] = {
287107,
},
["Schrecken des Todes"] = {
287109,
287116,
},
["Fehlkalkulierter Teleport"] = {
287114,
},
["Notreparatur"] = {
287118,
362308,
430128,
430148,
432837,
1218295,
},
["[DNT] Visibility Aura - Talanji"] = {
287121,
},
["Golem Assembly FX (DNT)"] = {
287123,
},
["[DNT] Cancel Vis + Send eVent"] = {
287128,
},
["[DNT] Kill Credit, Despawn Clones, Cancel Conversation"] = {
287131,
},
["Vehicle Riding Aura"] = {
287132,
},
["Leihtaucherhelm"] = {
287137,
356076,
},
["Cannon Aura"] = {
287138,
},
["Recht auf sicheres Geleit"] = {
287146,
},
["[DNT] Pa'ku Priest Blessing"] = {
287149,
},
["Bomberprototypgeschütz"] = {
287150,
287157,
438302,
},
["U-Boot steuern"] = {
287151,
},
["[DNT] Akunda Priest Blessing"] = {
287153,
},
["[DNT] Bwonsamdi Priest Blessing"] = {
287154,
},
["[DNT] Krag'wa Priest Blessing"] = {
287155,
},
["[DNT] Kimbul Priest Blessing"] = {
287156,
},
["[DNT] Gonk Priest Blessing"] = {
287158,
},
["King Rastakhan P1 -> P2 Conversation"] = {
287165,
},
["Proudmore Gryphon - Exit at End"] = {
287166,
},
["Explosion des Munitionsgestells"] = {
287168,
},
["Voodooverstärkung"] = {
287173,
287182,
},
["Finish Blood Gate Fight (DNT)"] = {
287176,
},
["Zwiesprache mit dem Wind"] = {
287177,
},
["Cancel Battlebeast (DNT)"] = {
287180,
},
["Interact (Summon Pozzik's Experimental Bomber)"] = {
287186,
},
["Portalkanalisierung: Shattrath"] = {
287187,
288540,
},
["Backbordenterkommando"] = {
287188,
},
["Portalkanalisierung: Azsuna"] = {
287193,
288451,
},
["Absolutionskampfbereich"] = {
287195,
},
["Generic Pointer Arrow"] = {
287196,
},
["Fußsoldatwächter"] = {
287197,
},
["Feuertorpedo"] = {
287201,
},
["Credit - Highborne Relic Destroyed"] = {
287206,
},
["Golem Assembled Event (DNT)"] = {
287211,
},
["Pollen-Coated Swarm Cosmetic"] = {
287212,
},
["The Hunt for Sylvanas: Tobias Mistmantle Guardian Aura"] = {
287217,
},
["A.M.O.D.-Artilleriefeuer"] = {
287228,
},
["Helm der Kontrolle"] = {
287231,
},
["Wasserverdünnung"] = {
287234,
},
["Wasserwiederaufbau"] = {
287235,
},
["Waffenprototypen"] = {
287246,
},
["Wavecrest Gryphon - Exit at End"] = {
287249,
},
["Gebundener Yeti"] = {
287252,
},
["Lichtschimmer"] = {
287269,
414593,
},
["Wasseranrufung"] = {
287270,
},
["Wasserchromatografie"] = {
287271,
},
["Wasserrekalibierung"] = {
287272,
},
["Wassertransformation"] = {
287273,
},
["Wasserveränderung"] = {
287274,
},
["Cosmetic - Gnomish Mind Control Cap"] = {
287278,
},
["Wasserthermozersetzung"] = {
287279,
},
["Entrüstung des Frostwelpen"] = {
287303,
287331,
287334,
377251,
},
["Phiole der Vertuschung"] = {
287288,
},
["Clone Ping Nearby Clones - Cancel Ritual Beams"] = {
287290,
},
["Sehnen nach dem Ende"] = {
287291,
287292,
},
["Aufziehen"] = {
465120,
465127,
465128,
466715,
469675,
469917,
},
["N'Zoths Reich"] = {
287298,
},
["Macht der Fluten"] = {
287302,
},
["Blutmond abspielen"] = {
287304,
},
["Clone Ping Nearby Clones - Despawn Bunny"] = {
287306,
},
["Twilight Reagent Visual"] = {
287311,
},
["Spielerüberwachung für Belagerung"] = {
287315,
},
["Cancel Horde cannoneers (DNT)"] = {
287317,
},
["Summon: Tiki Army (Bunny)"] = {
287318,
},
["Auf Kampfrausch hören"] = {
287323,
287324,
1246381,
1246383,
1246465,
1246467,
},
["Tiki Army - Reverse Cast Ride Aura (Ritual)"] = {
287327,
},
["Verteidigungsrakete"] = {
287329,
287335,
},
["Unausweichliches Ende"] = {
287333,
288576,
454434,
},
["Teleport zum Beschwörer"] = {
287344,
},
["Kriechermine - Fahrzeug verlassen"] = {
287345,
},
["Tikiarmee"] = {
287346,
},
["Cancel Vehicle Auras + Teleport"] = {
287351,
290147,
},
["Tikiarmee beschwören (Maske der Geister)"] = {
287352,
},
["Befallener Grunzer"] = {
287358,
},
["Tikiarmee beschwören (Maske der Schatten)"] = {
287359,
},
["Tikiarmee beschwören (Maske der Macht)"] = {
287361,
},
["Schattenschnitt"] = {
361057,
362653,
362654,
},
["Macht der Unterdrückung"] = {
287370,
},
["Bastion der Macht"] = {
287378,
287379,
},
["Ressourcen beschwören"] = {
287382,
287532,
287533,
287534,
},
["Eisen beschwören"] = {
287387,
287388,
287389,
287390,
},
["Abscheuliche Rune"] = {
287391,
},
["Placeholder RTC Announce"] = {
287399,
287407,
287416,
352290,
352291,
355478,
},
["AI - High Value Target"] = {
287400,
},
["Peon befehligen"] = {
287401,
287403,
},
["Panzerbrechender Raketenwerfer"] = {
287408,
},
["Maske der Schatten"] = {
287409,
},
["Portalkanalisierung: Boralus"] = {
287413,
},
["Läuternde Rune"] = {
287414,
},
["Fallen Soldier Visual"] = {
287415,
},
["Leerentunnel"] = {
287423,
},
["Maske der Geister"] = {
287429,
},
["Portalkanalisierung: Silbermond"] = {
287432,
},
["Chaotische Verschiebung"] = {
287438,
290369,
291146,
},
["Trank des offenbarenden Auges"] = {
287447,
},
["Change Seats (DNT)"] = {
287451,
},
["Maske der Macht"] = {
287462,
},
["Maintain Phase"] = {
287463,
},
["Minen befehligen"] = {
287464,
470564,
},
["Elunes Schatten"] = {
287468,
287471,
},
["Gebet für die Gefallenen"] = {
287469,
},
["Portalkanalisierung: Zandalar"] = {
287470,
},
["Vorräte abgegeben"] = {
287474,
287572,
},
["Vorräte abgeworfen"] = {
287475,
287477,
287483,
},
["Horde Cannoneers Firing (DNT)"] = {
287488,
},
["Vorräte 1"] = {
287491,
},
["Vorräte 2"] = {
287492,
},
["Formel: Iwens Verzauberungsrute"] = {
287499,
},
["Vorräte 3"] = {
287500,
},
["Vorräte 4"] = {
287501,
},
["Vorräte 5"] = {
287502,
},
["Alphatiger"] = {
287503,
287504,
},
["Winderwecker"] = {
287506,
290500,
290501,
357633,
},
["Unnatürliche Woge"] = {
287511,
},
["Versengte Rinde"] = {
287520,
},
["Sprengstoffbündel"] = {
287530,
},
["Gezeitenzorn beschwören"] = {
287536,
},
["Verseuchter Morast"] = {
287539,
288483,
},
["Seuchenwurf"] = {
287541,
287542,
},
["Seuchling beschwören"] = {
287551,
287552,
287553,
},
["Water FX"] = {
287567,
},
["[DNT] Despawn Personal Phase"] = {
287569,
321872,
350823,
362570,
397728,
},
["Test Reputation"] = {
287570,
},
["Goblinlandung"] = {
287574,
},
["Peon entlassen"] = {
287578,
289253,
289275,
},
["Seiten geben"] = {
287579,
},
["[DNT] Preload Personal Phase"] = {
287583,
},
["Blutkugel"] = {
287593,
},
["V-1337-Wächter beschwören"] = {
287595,
},
["Deckmatrose befehligen"] = {
287596,
287597,
},
["Gyrokopterketten"] = {
287598,
},
["Druckpunkte"] = {
287599,
450432,
457389,
},
["Spinnenpanzer fahren"] = {
287600,
},
["Selbstzerstörung des Raketenwerfers"] = {
287601,
},
["Bollwerk der Urtume"] = {
287605,
},
["Fulminante Furorfäuste"] = {
287606,
},
["Selbstzerstörungszielfindung des Raketenwerfers"] = {
287607,
},
["Entwurzelt"] = {
287608,
},
["Überragende Gnomeningenieurskunst"] = {
287614,
},
["Niuzaos Pfad"] = {
287615,
287616,
287623,
},
["Warten auf Niuzao"] = {
287617,
},
["Kommentar von Xal'atath"] = {
287620,
},
["Gezähmten Ravasaurus beschwören"] = {
287621,
},
["Frostgriff"] = {
1292206,
1297953,
},
["Tree Regrowth Phase One"] = {
287627,
},
["Azeritvakuumierer"] = {
287630,
287690,
},
["Apothekermixtur"] = {
287633,
},
["Schienenschuss"] = {
287632,
287666,
},
["Chaossplitter"] = {
287656,
287658,
287660,
387386,
387390,
},
["Ping Jaina to Start RP Leaving Docks"] = {
287641,
},
["Rp Depart Event Trigger for Okri and Taelia"] = {
287647,
},
["Echoklingen"] = {
287650,
287653,
},
["Vision von N'Zoth betreten"] = {
287655,
287991,
294620,
294651,
302608,
305200,
},
["Turbofäuste"] = {
287681,
},
["Nagagestalt"] = {
287684,
},
["Zekhan beschwören"] = {
287694,
287698,
},
["Credit - Fuel Full"] = {
287695,
},
["Souveräne Strategie"] = {
287700,
287701,
},
["Heftiger Regen"] = {
287702,
},
["Schmugglerboot besteigen"] = {
287704,
},
["Schnellende Schüsse"] = {
287711,
287715,
336869,
391559,
391561,
},
["Mitfahrgelegenheit"] = {
287709,
1290873,
},
["[DNT] Clear All"] = {
287716,
287726,
287728,
287738,
287753,
292340,
294506,
295562,
310671,
421184,
422663,
429470,
435279,
},
["Todeswehr"] = {
287719,
287722,
287723,
352950,
352951,
352952,
354527,
},
["[DNT] Summon Prey of Krag'wa"] = {
287725,
},
["[DNT] Summon Talanji"] = {
287727,
},
["[DNT] Summon Spawn 01"] = {
287734,
},
["[DNT] Summon Spawn 02"] = {
287735,
},
["[DNT] Summon Spawn 03"] = {
287736,
},
["[DNT] Summon Spawn 04"] = {
287737,
},
["Cosmetic - Lamp Post Aura"] = {
287741,
287743,
287746,
},
["Geistige Gesundheit - Energieleiste"] = {
287742,
319942,
321135,
321140,
321398,
},
["[DNT] Frog Tracker"] = {
287744,
},
["Machtsphäre"] = {
287747,
},
["[DNT] Completion Ping"] = {
287748,
287936,
294399,
339764,
1284362,
},
["[DNT] Summon Controller"] = {
287752,
1318237,
1318242,
1318252,
1318253,
1318254,
1318273,
1318274,
1318275,
},
["[DNT] Summon Start"] = {
287754,
},
["Rider Visual"] = {
287755,
},
["Troggverwandlung"] = {
287756,
287758,
290530,
},
["Donneraans Zorn"] = {
287801,
287802,
},
["N'Zoths Aufmerksamkeit"] = {
287769,
301125,
},
["Schadensumkehr"] = {
342928,
372163,
372204,
372215,
},
["Arkanpulsar"] = {
287784,
287790,
305179,
},
["Antiker Ankhtalisman"] = {
287777,
287778,
287786,
},
["Cosmetic Sparks"] = {
287776,
288139,
288154,
292560,
339898,
},
["Blitzritual"] = {
287779,
287783,
},
["Eisbrückenüberquerung"] = {
287782,
},
["Objective Complete - Incursions (Update Auras/Phase)"] = {
287785,
},
["Goblinische Treibstoffpumpe"] = {
287787,
},
["Goblingewehr"] = {
287791,
466973,
466974,
},
["Alleskönner"] = {
287805,
287808,
287809,
287810,
287811,
},
["Maulwurfmaschine infizieren"] = {
287812,
},
["Rumpf durchbrechen"] = {
287814,
288268,
},
["Kampf oder Flucht"] = {
287821,
287827,
},
["Krag'was Wille"] = {
287819,
},
["[DNT] Periodic Decrease Scale"] = {
287820,
},
["Gedankenschrecken"] = {
287828,
},
["[DNT] Transition Visual"] = {
287823,
287892,
287893,
287894,
312423,
},
["[DNT] Fade From Black"] = {
287824,
300473,
},
["[DNT] Mod Scale -10% Stacking"] = {
287826,
},
["Geheimer Aufguss"] = {
287830,
388491,
388496,
},
["Behelfsmäßige Handkanone"] = {
287868,
},
["Marker Flag Visual"] = {
287839,
288474,
},
["Bwonsamdis Pakt"] = {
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
["Spiegelbild umkehren"] = {
287844,
310783,
},
["Goblinraketen"] = {
287847,
289280,
},
["Meggakanone"] = {
287854,
287855,
287881,
},
["Abschließen"] = {
287862,
290379,
290382,
290384,
290386,
290388,
290390,
1298544,
1299083,
},
["Valtrois' Gesten"] = {
287865,
287866,
},
["Schrein der Schatten"] = {
287869,
},
["Voldunaibanner"] = {
287871,
},
["Todesriss"] = {
287872,
288048,
289893,
319126,
360704,
},
["Voldunairaserei"] = {
287873,
},
["Belagerung!"] = {
287878,
},
["[DNT] Combat Ping"] = {
287879,
305676,
},
["[DNT] Dummy Ping Periodic"] = {
287880,
},
["Storm's Empowerment Dummy"] = {
287883,
287884,
},
["GMOD Damaged - (STM)"] = {
287886,
287888,
},
["Große Sturmmacht"] = {
287889,
},
["Abfackeln!"] = {
287895,
},
["Knopf drücken"] = {
287897,
287899,
353088,
467162,
},
["Klingenhieb"] = {
287926,
},
["Explodierende Schafe rufen"] = {
287929,
},
["Vulpera für einen Tag"] = {
287932,
},
["Vulpera beschwören"] = {
287933,
},
["Salbe der Natur"] = {
287940,
},
["Mächtige Winde"] = {
287939,
287941,
287946,
},
["[DNT] Talanji Force Cast"] = {
287944,
},
["Ultimative Vergeltung"] = {
287947,
290786,
355614,
},
["[DNT] Credit Delay"] = {
287949,
},
["[DNT] Kill Credit + Ping Talanji"] = {
287951,
},
["[DNT] Windwrap State"] = {
287969,
},
["Staubteufel beschwören"] = {
287971,
},
["Fahrzeug abbrechen"] = {
287975,
},
["AI Cast - Dousing Totem"] = {
287977,
},
["Löschtotem"] = {
287979,
},
["Ping Rosaline to Start RP Leaving landing"] = {
287980,
},
["Rp Depart Event Trigger for NPCs by Rosaline"] = {
287981,
},
["Onus Wurzeln"] = {
287983,
},
["Löschende Ströme"] = {
287984,
},
["Gelassenes Wachstum"] = {
287986,
},
["Warn Players of Catastrophic Tides- Laminaria"] = {
287987,
},
["Babyraptor der Zandalari"] = {
287996,
},
["Aufgestiegen"] = {
287998,
296484,
},
["Ping Plumeria Freed"] = {
288001,
},
["N'Zoths Flüstern"] = {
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
["Aviah - Exit at End"] = {
288007,
},
["Korsarenauswahl"] = {
288013,
},
["Tödlich"] = {
288017,
},
["Zauberhaft"] = {
288018,
},
["Klagend"] = {
288019,
},
["Chaotisch"] = {
288020,
},
["Diamantbarriere"] = {
288024,
295643,
},
["Spielercharakter betritt Dungeon"] = {
288025,
},
["Wildbeerenbrot"] = {
288027,
288028,
},
["Würziges Steak mit Kartoffeln"] = {
288030,
288032,
},
["A Frozen Path Through Time: On Aura Removed Start Quest"] = {
288031,
},
["Magie verschlingen - Begleiterzauber"] = {
288035,
},
["Cosmetic - Chef's Hat visual for Ghoul"] = {
288036,
},
["Markiertes Ziel"] = {
288037,
288038,
},
["Wogender Elementar"] = {
288045,
},
["Zaubersperre - Begleiterzauber"] = {
288047,
},
["Wirbelnder Wassertropfen"] = {
288052,
},
["Ungezügelte Wildheit"] = {
288060,
389603,
},
["Ire of the Deep Targeting Aura (No Players)"] = {
288069,
},
["Kalter Stahl, heißes Blut"] = {
288084,
288085,
288087,
383959,
383978,
},
["Chaosmeteor"] = {
288081,
288082,
},
["Rastakhans heller Raum"] = {
288088,
},
["Selbst verstecken"] = {
288089,
},
["Rastakhans dunkler Raum"] = {
288092,
},
["Sandsturmelementar beschwören"] = {
288093,
},
["Seucheneruption"] = {
289163,
},
["Zum Unterbrechungsort blinzeln"] = {
288096,
},
["COSMETIC - Bonfire W/ Smoke  (1.0, Low Performance) (DNT)"] = {
288107,
},
["Fesselwurzeln"] = {
288108,
},
["Ire of the Deep Orb Visual"] = {
288110,
},
["Icecrown Arrival Aura"] = {
288112,
},
["Sengender Schnabel"] = {
466064,
1283541,
},
["Schnelle Auffassungsgabe"] = {
288125,
},
["Cosmetic - ChannelCastOmni Breakable (Mage - Fire)"] = {
288130,
},
["Funkenbot deaktivieren"] = {
288132,
},
["Cosmetic - ChannelCastOmni Breakable (Warlock - Fire)"] = {
288134,
},
["Jailor of the Damned - Abandon"] = {
288135,
},
["Cosmetic - ChannelCastOmni Breakable (Shaman - Lightning)"] = {
288136,
},
["On the Strider (DNT)"] = {
288137,
},
["A Burning Path Through Time: On Aura Removed Start Quest"] = {
288138,
},
["Pterrordax - Exit at End"] = {
288140,
},
["Drachenklauen"] = {
288149,
},
["Geprüft"] = {
288151,
342264,
},
["Laterne platzieren"] = {
288155,
288157,
288512,
},
["R.A.G.E."] = {
288156,
288286,
288295,
290048,
290722,
290723,
},
["Azeritschwäche"] = {
288159,
},
["Remove All Visuals"] = {
288160,
},
["Passiv"] = {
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
["Abandon Quest (DNT)"] = {
288163,
339501,
343773,
344209,
},
["Ausgerüstete Kanonen"] = {
288168,
},
["Eisige Welle"] = {
288170,
},
["Wechselhafter Trank"] = {
288176,
},
["Trank der Haltbarkeit"] = {
288182,
},
["Ausstieg"] = {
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
470257,
},
["Unbewaffnet mit Mönchoffensive ersetzen"] = {
288185,
},
["Mal des Sturms"] = {
288190,
288192,
},
["Mal der See"] = {
288191,
288195,
},
["Bwonsamdis Handel erfüllt"] = {
288194,
},
["Kanone nicht mehr bemannen"] = {
288208,
},
["Todesriten"] = {
288217,
328362,
},
["A Shattered Path Through Time: On Aura Removed Start Quest"] = {
288222,
},
["Talk to Jaina Credit"] = {
288224,
},
["A Shrouded Path Through Time: On Aura Removed Start Quest"] = {
288225,
},
["Sprengstoff aushändigen"] = {
288236,
},
["Spawn of Laminaria Controller"] = {
288245,
},
["Kupferbolz Spezial"] = {
288272,
},
["Dampfleck"] = {
288271,
},
["Erzmagierin des Eises"] = {
288274,
},
["Kriegsbeute"] = {
288275,
1276106,
},
["Volle Kraft voraus"] = {
288279,
309018,
},
["Arktischer Boden"] = {
288408,
288409,
288510,
},
["Lose Platte"] = {
288299,
},
["Berstende Knochen"] = {
288306,
288316,
288318,
377640,
},
["Dämonenerschaffer zwingen, auf mir zu reiten"] = {
288310,
430386,
1287920,
},
["Seuchenverbreiter"] = {
288314,
},
["Teleporter reparieren"] = {
288326,
354878,
356547,
},
["Kimbuls messerscharfe Kralle"] = {
288330,
288332,
288333,
},
["Kaz' rostiger Gorenanlocker"] = {
288335,
},
["Goren beschwören"] = {
288336,
},
["Gletscherstrahl"] = {
288347,
288400,
300083,
},
["Gorenhaufen!"] = {
288346,
},
["Summon Rokhan  Ride (DNT)"] = {
288349,
},
["Cancel Hide Talanji  (DNT)"] = {
288350,
},
["Cancel Hide Rokhan  (DNT)"] = {
288351,
},
["Play Scene - Shen-zin Su"] = {
288353,
},
["Kriecherminenbegleiter beschwören"] = {
288357,
},
["WQ05 Aura: Is In Quest Area"] = {
288361,
},
["Kupferbolz Spezial bereit"] = {
288362,
},
["Water Check"] = {
288369,
288370,
},
["Umbralverwüstung"] = {
288381,
288382,
},
["Arkanmagie"] = {
288398,
288399,
},
["Fähigkeitsausruf Korsar auf Backbordseite"] = {
288401,
},
["Citizen Brigade - Orc Mask"] = {
288402,
},
["Gnomische Treibstoffpumpe"] = {
288404,
},
["Ability Callout Corsair on the Port Side"] = {
288405,
},
["Ability Callout Corsair on the Starboard Side"] = {
288406,
288407,
},
["Jump Starting (DNT)"] = {
288413,
},
["Magus der Toten"] = {
390196,
},
["Ice Wall Sound Bunny [DNT]"] = {
288418,
291183,
},
["Cosmetic - ChannelCastOmni Breakable (Shaman - Shadow Spirits)"] = {
288427,
},
["Verdammnisseele beschwören"] = {
288435,
},
["Play Zandalari Transport IGC"] = {
288436,
},
["Rakera's Army (DNT)"] = {
288437,
},
["Geistige Gesundheit festlegen"] = {
288439,
},
["Eismeteor"] = {
288479,
288484,
},
["Doomsoul - Reverse Cast Ride Aura"] = {
288442,
},
["Jaina RP Intro"] = {
288447,
},
["Kelsey in Panzer beschwören"] = {
288448,
},
["Exit Doomsoul (Teleport)"] = {
288450,
},
["Gunst der Stunde"] = {
288455,
394745,
},
["Doomsoul Spells (Launch)"] = {
288453,
},
["Doomsoul Spells (In Air)"] = {
288454,
},
["Wahnsinn: Verängstigt"] = {
288457,
},
["Player Proxy"] = {
288458,
288461,
288465,
288467,
290414,
290420,
291596,
291597,
307275,
312085,
312086,
},
["Portalkanalisierung: Ashran"] = {
288462,
},
["Hochgeborenengeist beschwören"] = {
288463,
288464,
},
["Ping Teammate"] = {
288469,
},
["Despawn Player Proxy"] = {
288470,
},
["Schlüsselstaub"] = {
288472,
},
["Entfesselt die Verdammnisseele!"] = {
288478,
},
["Lichtbeschuss"] = {
288481,
312631,
312632,
455905,
459194,
1254706,
1266210,
1266212,
1266223,
1271228,
},
["Holz geben"] = {
288490,
},
["Flammenausstoß"] = {
288491,
},
["Quintin Cosmetic Cast"] = {
288498,
},
["Doomsoul Area Trigger"] = {
288508,
},
["Beute schieben"] = {
288513,
291208,
297222,
297226,
297263,
319986,
319988,
319989,
327197,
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
["Cancel: Doomsoul Spells (Launch)"] = {
288514,
},
["Ravasaurierfressen"] = {
288528,
288680,
},
["Explosion der Verdammnisseele"] = {
288519,
288547,
288678,
},
["Geschmolzener Goblinkern"] = {
288520,
},
["Death FX"] = {
288542,
288556,
},
["Leerenbeherrscht"] = {
288550,
},
["Wahnsinn: Benebelt"] = {
288559,
},
["Leidet an Wahnsinn"] = {
288566,
},
["Ritual beenden"] = {
288567,
323946,
323947,
324050,
},
["Cancel: Doomsoul Spells (In Air)"] = {
288568,
},
["Primitive Intuition"] = {
288571,
288573,
},
["Ping \"Where Hope Dies\" Actors"] = {
288574,
},
["Talanji Talks (DNT)"] = {
288577,
},
["Summon Storm Feather Gyrphon - Exit"] = {
288578,
},
["Janis Gunst"] = {
288579,
288614,
},
["Tribut finden"] = {
288580,
288593,
},
["Herzen"] = {
288594,
288607,
},
["Arcane Harpoon Visual Effect [DNT]"] = {
288596,
},
["Späherkarte der 7. Legion"] = {
288605,
},
["Späherkarte der Eidgebundenen"] = {
288608,
},
["Aspekt von Jani"] = {
288610,
288632,
},
["Jani Laugh"] = {
288611,
},
["Jani accept tribute"] = {
288612,
},
["Carrying Munitions  Ready to Toss"] = {
288615,
},
["Tribute Received Tracker"] = {
288620,
},
["Carrying Munitions Status"] = {
288622,
},
["Tribut werfen"] = {
288625,
},
["Tribut tragen"] = {
288626,
},
["Glanz der Morgendämmerung"] = {
288636,
392958,
392959,
},
["Teil zwei"] = {
288643,
},
["Stun Bot No Rider Visual"] = {
288646,
},
["Doomsoul Restart (Teleport)"] = {
288648,
},
["Leerenkonstrukt"] = {
288649,
},
["Läuterung der Loa"] = {
288650,
},
["Harpunenkanone nicht mehr bemannen"] = {
288655,
},
["Zersplitternde Lanze"] = {
288665,
288799,
337124,
},
["Sprühnebel"] = {
288669,
},
["Mekkatorque Death Effects"] = {
288672,
},
["[DNT] Carry Barrel"] = {
288674,
344821,
},
["Blasen schrubben"] = {
288677,
},
["Kartoffel schälen"] = {
288679,
},
["Greif zum Handelswindmarkt"] = {
288683,
},
["Create Conversation: Ask about Shipwright"] = {
288687,
},
["Leerengeformten Ravaraurus beschwören"] = {
288690,
},
["\"Spell Components\" Complete"] = {
288691,
},
["Goblin Hellion - Exit during Flight"] = {
288695,
},
["Mekkadrill totstellen"] = {
288708,
},
["Fledermaus besteigen"] = {
288709,
},
["Blink to Intermission Spot Center"] = {
288713,
},
["Army Moving (DNT)"] = {
288730,
},
["Dissolve On Death"] = {
288732,
},
["Unfassbarkeit"] = {
288733,
},
["Wütenden Irrwisch beschwören"] = {
288737,
288738,
},
["Springender Fels"] = {
288739,
288741,
},
["Cancel All Scenes (DNT)"] = {
288743,
288866,
288879,
289218,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
