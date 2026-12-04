local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "deDE" then return end

local spells = {
["Hüter der Stürme"] = {
214440,
},
["Dämonisches Portal beschwören"] = {
214442,
},
["Conversation - TH - Door Instructions Stage 2"] = {
214446,
},
["Reißende Hörner"] = {
214448,
214453,
},
["Erstickende Flammen"] = {
214449,
214459,
},
["Umschlingende Alpträume"] = {
214454,
214460,
214462,
214463,
214505,
},
["Herzzerreißendes Blöken"] = {
214461,
},
["Conversation - Alodi Talk - Dogs - JMC"] = {
214465,
},
["Conversation - Alodi Talk - Upper Area - JMC"] = {
214466,
},
["Conversation - Alodi Talk - Cliff - JMC"] = {
214467,
},
["Auf dem Sturmverwüsteten Pfad wandeln"] = {
214468,
},
["Ping Raging Tempests"] = {
214470,
},
["Wuchtiges Stampfen"] = {
214472,
},
["Conversation - TH - Enter Arachnid Section Stage 5"] = {
214474,
},
["Flammende Bola"] = {
214476,
214479,
220467,
220468,
},
["Strahlender Leykristall"] = {
214482,
},
["Kordel von Maiev der Mondpriesterin"] = {
214484,
},
["Energize (Longer, DNT)"] = {
214487,
},
["Alptraum verschlingen"] = {
214488,
214490,
},
["Verwehrende Anomalie"] = {
214489,
214491,
},
["Alptraumseelen"] = {
214497,
},
["Conversation - Boss Defeated"] = {
214498,
},
["Letzte Bosskonversation abgeschlossen"] = {
214499,
},
["Höllenfeuer und Schwefel"] = {
214500,
214503,
214539,
},
["Kill Credit: Unseen Protection"] = {
214504,
},
["Sternenecho"] = {
214508,
214519,
226104,
},
["Ping Ebonhorn"] = {
214509,
},
["Barriere entfernen"] = {
214512,
220011,
334801,
1235643,
1235644,
1288959,
},
["Blutroter Mond"] = {
214513,
214515,
214518,
214520,
214521,
214523,
},
["Nebel der Weisheit"] = {
214516,
},
["Finleys Kleidung"] = {
214517,
},
["Speer der Alpträume"] = {
214529,
},
["Einzigartige Bewegung: Kiste explodiert"] = {
214531,
},
["Konfrontation am Schwarzen Tempel: Teleportation zum Szenario im Schwarzen Tempel - Altruis-Version"] = {
214536,
},
["Bolawerfer beschwören"] = {
214537,
214538,
219123,
},
["Kollabierender Alptraum"] = {
214540,
214543,
},
["Schweres Stampfen"] = {
214541,
395936,
412283,
412614,
},
["Conversation - Alodi Talk - Flying To Scenario - JMC"] = {
214546,
},
["Emporheben"] = {
214552,
},
["Bolaquest abbrechen"] = {
214554,
},
["Baron beschwören"] = {
214555,
},
["Baron ist in der Nähe"] = {
214556,
},
["Corine Escort Combat Ping"] = {
214558,
},
["Cancel Summon Aura"] = {
214562,
},
["Hunter - Rush Arrives"] = {
214563,
},
["Mod Scale 90-110%"] = {
214567,
},
["Korine verschwinden lassen"] = {
214568,
},
["Trainingsfesseln der Familie Zodyck"] = {
214569,
},
["Skjoldr, Ivagonts Refugium"] = {
214576,
},
["Zielsuchgeschosse"] = {
214579,
214581,
214641,
240711,
},
["Runenhorn anstacheln"] = {
214580,
214590,
},
["Verstoks Gefangennahme"] = {
214585,
},
["Cancel/Complete Scene - Verstok's Capture"] = {
214586,
},
["Traumessenz: Das Eschental"] = {
214587,
214588,
},
["Eiskalte Rüstung"] = {
214589,
289400,
},
["Arcane Channeling - Credit Scenario"] = {
214592,
},
["Ritualstufe 1"] = {
214595,
},
["Territorialer Ansturm"] = {
214596,
214597,
},
["Fass mit Fischen werfen"] = {
214598,
},
["Traumessenz: Der Dämmerwald"] = {
214599,
214601,
},
["Ritualstufe 2"] = {
214600,
},
["Ritualstufe 3"] = {
214602,
},
["Heugabel"] = {
214603,
},
["Traumessenz: Feralas"] = {
214604,
214605,
},
["Leerenermächtigung"] = {
214606,
251328,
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
450138,
450150,
1237083,
1238919,
1238921,
1238922,
},
["Riesenritualzauberleiste"] = {
214607,
},
["Unverheerte Küste - Skybox"] = {
214608,
226036,
},
["Traumessenz: Das Hinterland"] = {
214610,
214612,
},
["Aufgebracht!"] = {
214613,
275370,
455062,
},
["Arkane Energiefalle"] = {
214615,
254084,
},
["Traumessenz"] = {
214616,
214623,
423997,
424000,
424258,
424666,
},
["Schlafender Fährtenleser"] = {
214617,
},
["Eitriger Verfall"] = {
214618,
},
["Arkane Energiefallenrune"] = {
214619,
},
["Griff von Xalan dem Gefürchteten"] = {
214620,
},
["Seelenstärke des Kriegsherren"] = {
214622,
214624,
},
["Schattenflammenstoß"] = {
214627,
214628,
242554,
242555,
242565,
242643,
242644,
406783,
1257799,
1257802,
},
["Splittergeschosse"] = {
214629,
},
["Arkane Energiefallenaura"] = {
214630,
},
["Dejahnas Inspiration"] = {
214633,
214637,
281456,
},
["Schwarzblitz"] = {
214634,
214851,
228599,
257537,
257538,
284752,
284815,
},
["Decal-Bug"] = {
214635,
},
["Bolawerfersitz"] = {
214639,
},
["Iadreth verschwinden lassen"] = {
214640,
},
["Tor zum Schwarzen Tempel beschwören"] = {
214642,
},
["Stählerne Schuppen"] = {
214643,
},
["Ohnmächtig werden"] = {
214644,
214646,
214647,
251597,
251598,
251600,
370638,
370641,
400224,
400225,
410812,
410813,
},
["Erschöpfung des Kriegsherren"] = {
214648,
},
["Wächter: Baron"] = {
214650,
},
["Eis-Neun"] = {
214664,
},
["Segnen"] = {
214667,
},
["Pflock einschlagen"] = {
214669,
},
["Kleine Trommel"] = {
214674,
},
["Rasiermesserscharfe Zähne"] = {
214675,
214676,
258798,
},
["Manische Verwandlung, roter Diener, Ausruf 02"] = {
214678,
},
["Manische Verwandlung, roter Diener, Ausruf 03"] = {
214679,
},
["Manische Verwandlung, roter Diener, Ausruf 04"] = {
214680,
},
["Manische Verwandlung, roter Diener, Ausruf 05"] = {
214681,
},
["Rauchdeckung"] = {
214682,
},
["Wächter: Khadgar"] = {
214684,
},
["Gesegneter Verband"] = {
214689,
227820,
228760,
259483,
259484,
},
["Spröde Panzerung"] = {
214691,
},
["Resonanzplatte"] = {
214693,
214698,
214700,
214704,
},
["Phyrix' Umarmung"] = {
214694,
214705,
234689,
234693,
},
["Teufelshinterhaltportal"] = {
214695,
},
["Arkane Schlüssel"] = {
214696,
},
["Teufelsportalexplosion bei Ankunft"] = {
214699,
},
["Teufelsportalexplosion"] = {
214701,
},
["Schlüssel fallenlassen"] = {
214702,
},
["Alptraumstoßretter"] = {
214706,
},
["Uraltes Samenkorn"] = {
214708,
1257875,
},
["Vandros Cosmetic Channel"] = {
214709,
},
["Teufelsgriff und Teleportation"] = {
214719,
214730,
214751,
},
["Die Fänge von Ashamane - Abbrechen"] = {
214722,
214724,
214727,
},
["Sturmwind betreten"] = {
214723,
},
["Artefakt zerstören: Fänge von Ashamane"] = {
214725,
},
["In Boot einsteigen"] = {
214728,
268925,
271618,
},
["Conversation - Fel Ambush"] = {
214729,
},
["Vision von schwarzen Schwingen"] = {
214733,
},
["Schredderzähne"] = {
214736,
},
["Magier gefunden"] = {
214741,
},
["Unendliches Mal von Helgischt"] = {
214742,
},
["Ereignis senden"] = {
214745,
221386,
222304,
222429,
222435,
223328,
223452,
224020,
224021,
224058,
224160,
224262,
224361,
225475,
225483,
225490,
261650,
263354,
270300,
270301,
272335,
291780,
292497,
307045,
307522,
307921,
315816,
349639,
},
["Aufsteigender Stern"] = {
214747,
214748,
214749,
214757,
388849,
},
["Boss Reveal Scene: Frost Mage"] = {
214758,
},
["Trommel beschwören"] = {
214759,
},
["Selbst in Trommelphase versetzen"] = {
214760,
},
["Cancel/Complete Scene - Frost Mage Boss Reveal"] = {
214762,
},
["Foliantenstapel erschaffen"] = {
214763,
},
["Feines Tafelgeschirr erschaffen"] = {
214764,
},
["Thalyssras Robe erschaffen"] = {
214765,
},
["Schriftrollen gesammelt"] = {
214767,
},
["Phase: Kriterium von \"Ein uraltes Geheimnis\" abgeschlossen"] = {
214768,
},
["Millhaus Wächterentfernung"] = {
214770,
},
["Trommel zur Bedrohungsliste beschwören"] = {
214772,
},
["Conversation - Lose the Staff"] = {
214773,
},
["Hakkar erscheint"] = {
214774,
},
["Schwarzfrost"] = {
214775,
},
["Es ist kalt draußen"] = {
214776,
},
["Gezackter Splitter"] = {
214777,
},
["Teleport: Aus dem Reich der Eredar"] = {
214778,
},
["Conversation - Get Out of Eredar Realm"] = {
214780,
},
["Spinnenei ausbrüten"] = {
214781,
266139,
},
["Cancel Temp Aura"] = {
214783,
},
["Accept Conversation"] = {
214784,
219986,
243507,
243537,
},
["Dress Conversation"] = {
214785,
},
["Tomes Conversation"] = {
214786,
},
["Jungtiere erschaffen"] = {
214787,
214792,
470366,
470368,
470374,
},
["Scrolls Conversation"] = {
214788,
},
["Gründling der salzigen Tiefen"] = {
214791,
},
["Entersäbelschlitzer"] = {
214794,
269996,
274957,
277300,
},
["Kriegsgleven des Chaos"] = {
214795,
},
["Blutige Klingen"] = {
214797,
214801,
},
["Ingvars Heulen"] = {
214802,
},
["Svalas Klage"] = {
214803,
},
["Signalgeber von Fal'adora aktiviert"] = {
214805,
},
["Angerbodas Grabgesang"] = {
214807,
},
["Glitzerpony XL"] = {
214813,
214814,
},
["Kneeling Use Channel"] = {
214819,
},
["Complete Conversation"] = {
214822,
217774,
227830,
227836,
242827,
245541,
250343,
},
["Orphische Verschiebung"] = {
214824,
},
["Windpfeile"] = {
214826,
},
["Jeremy's Test Area Trigger"] = {
214833,
},
["Zukunft entziehen"] = {
214834,
},
["Confrontation at the Black Temple: Step 01 Completed Conversation - Part 1"] = {
214835,
},
["Flammendes Fass"] = {
214852,
},
["Attrappentooltip und allgemeiner Passiveffekt"] = {
214859,
214863,
214866,
214867,
},
["Brennende Bindung"] = {
214873,
},
["Alptraumbestien"] = {
214876,
},
["Nebelklauen"] = {
214877,
214878,
225797,
},
["Persönlichkeitsübertragung"] = {
214880,
215064,
215065,
},
["Deaktiviertes Konstrukt"] = {
214881,
},
["Doppelte Persönlichkeiten"] = {
214882,
215066,
},
["Verbündete der Natur verderben"] = {
214884,
},
["Konfrontation am Schwarzen Tempel: Malicias Türstrahl"] = {
214885,
},
["Konfrontation am Schwarzen Tempel: Augenstrahl [männlich]"] = {
214886,
},
["Konfrontation am Schwarzen Tempel: Akama setzt die Illidari gefangen"] = {
214888,
},
["Blitzgefängnis"] = {
214889,
},
["Portal zur Teufelshammer beschwören"] = {
214890,
},
["Konfrontation am Schwarzen Tempel: Teleportation zur Teufelshammer"] = {
214891,
},
["Thal'kiel's Chatter - Dreadstalker"] = {
214902,
228747,
},
["Der hungrige Schlund"] = {
214903,
},
["Seelenbeißer"] = {
214904,
},
["Fleischversenger"] = {
214906,
},
["Thal'kiel's Chatter - Dreadstalker BLOCKER"] = {
214908,
228746,
},
["Seelenschlinger"] = {
214909,
},
["Goldrinns Zorn"] = {
214910,
},
["Die Fänge der Ersten"] = {
214911,
},
["Verbindung mit Ursoc"] = {
214912,
},
["G'Hanirs Erblühen"] = {
214913,
},
["Windflugpfeile"] = {
214915,
},
["Stimme der wilden Götter"] = {
214916,
},
["Verstärkte Zauberklinge"] = {
214918,
},
["Zaubergeboren"] = {
214919,
},
["Zähigkeit des Wanderers"] = {
214920,
},
["Windgetragene Schläge"] = {
214922,
},
["Silberne Berührung"] = {
214923,
},
["Unnachgiebiges Licht"] = {
214924,
},
["Verbotene Flamme"] = {
214925,
},
["Des Schlächters Präzision"] = {
214928,
},
["Verfluchter Stahl"] = {
214929,
},
["Legionsklinge"] = {
214930,
},
["Die Kraft des Sturmhüters"] = {
214931,
},
["Erderschütternde Schläge"] = {
214932,
},
["Wechsel der Gezeiten"] = {
214933,
382039,
},
["Thal'kiels Machtaura"] = {
214935,
},
["Unzerstörbarer Stahl"] = {
214937,
},
["Unzerstörbares Bollwerk"] = {
214939,
},
["Höllischer Griff"] = {
214940,
},
["Thal'kiel's Chatter - Dreadstalker Summon"] = {
214941,
228745,
},
["Melris' Aufdeckung"] = {
214942,
},
["Thal'kiel's Chatter - Enslave Demon"] = {
214944,
},
["Thal'kiel's Chatter - Enslave Demon BLOCKER"] = {
214945,
},
["Thal'kiel's Chatter - Enslave Demon Summon"] = {
214946,
},
["Thal'kiel's Chatter - Eye of Kilrogg"] = {
214947,
},
["Thal'kiel's Chatter - Eye of Kilrogg BLOCKER"] = {
214948,
},
["Thal'kiel's Chatter - Eye of Kilrogg Summon"] = {
214949,
},
["Thal'kiel's Chatter - Demonic Gateway BLOCKER"] = {
214950,
},
["Thal'kiel's Chatter - Demonic Gateway"] = {
214951,
},
["Thal'kiel's Chatter - Demonic Gateway Summon"] = {
214952,
},
["Ritus der Pflichtentbindung"] = {
214953,
},
["Svergans Wut"] = {
214954,
},
["Kampf-Tracker"] = {
214955,
},
["Feindselige Wachen"] = {
214959,
},
["Kill Credit: Ebyssian Flashback"] = {
214960,
},
["In Frost gehüllt"] = {
214962,
},
["Unsichtbare Schadensverringerung"] = {
214963,
},
["Gasige Blase"] = {
214971,
},
["DK Shadow Channel"] = {
214973,
},
["Todesritterstrahl"] = {
214978,
227814,
231506,
},
["Anhänger: Erzmagier Kalec"] = {
214986,
},
["Cancel Disguise"] = {
214987,
},
["Die Lebenden verzehren"] = {
214993,
214999,
215000,
215018,
},
["Wächtereule"] = {
214994,
284720,
284721,
284727,
284728,
285846,
388045,
},
["Champion: Akama"] = {
215001,
},
["Thal'kiel's Chatter - Ritual of Summoning  BLOCKER"] = {
215002,
},
["Thal'kiel's Chatter - Ritual of Summoning Summon"] = {
215003,
},
["Thal'kiel's Chatter - Ritual of Summoning"] = {
215004,
},
["Conversation - Vrykul Missing"] = {
215006,
},
["Teufelshund einfangen"] = {
215007,
215010,
},
["Anhängerin: Erzmagierin Modera"] = {
215009,
},
["Frostmagierquests abgeschlossen"] = {
215019,
215095,
215520,
},
["Quest annehmen: Die Bürde des Talwandlers"] = {
215021,
},
["Tranchieren"] = {
215025,
290896,
296625,
296646,
296647,
296663,
},
["Demon Illusion Spawn Cosmetic"] = {
215026,
},
["Deactivated Construct Cosmetic Freeze"] = {
215039,
},
["Anhaltender Hunger"] = {
215041,
215059,
215063,
},
["Magische Überreste"] = {
215043,
},
["Dummy Meat Cast"] = {
215044,
},
["Verstärkte Kreisläufe"] = {
215045,
},
["Arkaner Omnizauber"] = {
215046,
},
["Energieaurazustand 01"] = {
215048,
},
["Zerfetzendes Reißen"] = {
215056,
},
["Die Mauern fielen"] = {
215057,
},
["Stein halten"] = {
215060,
322718,
},
["Eisenklauen"] = {
215061,
},
["Fleischbrocken beschwören"] = {
215067,
},
["Tak'theritrix' Befehl"] = {
215068,
215069,
215074,
},
["Eingang - Geruchsspur"] = {
215071,
},
["Zweite Hälfte - Geruchsspur"] = {
215080,
},
["Attrappenansturm"] = {
215082,
},
["Ausweichender Sprung"] = {
215084,
327497,
327503,
327610,
},
["Conversation: Noggenfogger"] = {
215085,
215086,
215118,
215619,
215621,
215622,
215623,
215624,
217577,
217578,
217579,
217580,
217585,
217586,
217591,
217596,
217598,
217599,
217601,
217602,
217604,
217605,
217609,
217610,
},
["Hirschkuh tragen"] = {
215087,
},
["Fleischige Keule fressen"] = {
215088,
},
["Schicksalgeber"] = {
215090,
215157,
},
["Experimentieren"] = {
215093,
327596,
},
["Naj'entus' Rückgrat"] = {
215096,
227201,
227203,
},
["Teleport: Aus Alodis Gewölbe"] = {
215097,
},
["Wurfspeerschleudern"] = {
215106,
},
["Quest abgeschlossen: Die Bürde des Talwandlers"] = {
215108,
},
["Die Königsmörder"] = {
215112,
215113,
215114,
215115,
},
["Champion: Akamas Schemen"] = {
215116,
},
["Champion: Matronenmutter Malicia"] = {
215117,
},
["Gerinnender Glibber"] = {
215120,
215126,
},
["Sound Super Regen"] = {
215121,
},
["Sound Super Block"] = {
215122,
},
["Sound Super Crit"] = {
215123,
},
["Sound Super Parry"] = {
215124,
},
["Teufelswind"] = {
215125,
215142,
},
["Fauliger Auswurf"] = {
215127,
224437,
},
["Champion: Altruis der Leidende"] = {
215129,
},
["Champion: Kayn Sonnenzorn"] = {
215133,
},
["[DNT]Holding Pearl"] = {
215135,
},
["Feinen Sand geben"] = {
215136,
},
["Champion: Asha Rabenruf"] = {
215138,
},
["Long Channel"] = {
215141,
},
["Zum neuen Dalaran reisen"] = {
215144,
},
["Cosmetic - Kneel and Read"] = {
215145,
},
["Champion: Kor'vas Blutdorn"] = {
215148,
},
["Raddons Kaskadenblick"] = {
215149,
},
["Trinken im Sitzen"] = {
215150,
},
["Anhänger: Millhaus Manasturm"] = {
215152,
},
["Mit Samenkorn ankommen"] = {
215153,
},
["Leywurmköder"] = {
215154,
},
["Murloc werfen"] = {
215156,
215161,
295723,
388563,
388572,
},
["Lang vergessener Hippogryph"] = {
215159,
},
["Anhänger: Arkanelementar"] = {
215164,
},
["Von Brocken getroffen"] = {
215166,
},
["Fleischbrocken in verspritzter Blutlache"] = {
215167,
},
["Anhänger: Ravandwyr"] = {
215168,
},
["Anhängerin: Esara Verrix"] = {
215171,
},
["Wucht des Donnergotts"] = {
215176,
},
["Jeremy's Test Decal"] = {
215180,
},
["Flammen der Grube"] = {
215183,
},
["Gurglrgmrgl!"] = {
215186,
223412,
},
["Gut Fish - Visual"] = {
215190,
},
["Seltsamer Edelstein"] = {
215193,
227164,
},
["Phasenverschobenes Gewebe"] = {
215196,
215197,
215198,
},
["Frostrunenschriftrolle"] = {
215199,
215208,
},
["Behindern"] = {
215204,
},
["Arkanes Wasser sammeln"] = {
215207,
},
["Anunds letzter Atem"] = {
215209,
215210,
},
["Heilt mich"] = {
215211,
255806,
369407,
},
["Greifhaken, visuell"] = {
215221,
218237,
221043,
},
["Dämonische Widerstandskraft"] = {
215223,
},
["Kiste mit Azurwaffen"] = {
215229,
},
["Alptraumhafter Furor"] = {
215233,
215234,
},
["Kenterschuss"] = {
215236,
},
["Kentern"] = {
215237,
215283,
},
["Putzdienst"] = {
215238,
1218466,
},
["Versengungsrunenschriftrolle"] = {
215239,
215240,
},
["Kill Credit: Blacksmith Kyriel"] = {
215242,
},
["Speak to NPC"] = {
215243,
},
["Leyrunenschriftrolle"] = {
215244,
215246,
215249,
},
["Automatischer Feger"] = {
215245,
215252,
},
["Schleier der Naglfar"] = {
215247,
215248,
},
["Mutter Shahraz' Verführung"] = {
215250,
236523,
},
["Mod Scale -40%"] = {
215251,
},
["Geistersicht überschreiben"] = {
215254,
},
["Confrontation at the Black Temple: Step 01 Completed Conversation - Part 2"] = {
215255,
},
["Licht bringen..."] = {
215258,
},
["Confrontation at the Black Temple: Teleport Visual"] = {
215261,
},
["Fragile Echos"] = {
215266,
225281,
225292,
225294,
225297,
225298,
225366,
429020,
},
["Fragiles Echo"] = {
215267,
215270,
},
["Zonen-Brotkrumenquest bereits angenommen"] = {
215269,
},
["Wichtelbrennkraft"] = {
215273,
},
["Chaosriss"] = {
215276,
219117,
354642,
354849,
354867,
354887,
394243,
},
["Hinweis gegeben"] = {
215281,
},
["Tobender Sturm"] = {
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
["KI-Zauber - Verbotener Foliant"] = {
215295,
},
["Käfigrevanche"] = {
215299,
215321,
},
["Seherkugel"] = {
215301,
},
["Aura des verbotenen Folianten aufheben"] = {
215304,
},
["Boost 2.0 - Creatre - Pyroblast Caster - Spawn Actions"] = {
215305,
},
["Schmerzpeitsche"] = {
215306,
},
["KI-Zauber - Teufelslohenöl"] = {
215308,
},
["Anwenden"] = {
215309,
319666,
319697,
319698,
319699,
1255295,
1266227,
},
["Teufelslohenöl"] = {
215310,
},
["Überquellendes Wachstum"] = {
215312,
223518,
223603,
280551,
},
["Gestählte Sinne"] = {
215313,
},
["Luftrausch"] = {
215315,
313425,
313430,
},
["Crystal Dummy Aura 1"] = {
215316,
},
["Crystal Dummy Aura 2"] = {
215325,
},
["Crystal Dummy Aura 3"] = {
215326,
},
["Crystal Dummy Aura 4"] = {
215327,
},
["Crystal Dummy Aura 5"] = {
215328,
},
["Unscheinbare Kiste"] = {
215329,
},
["Koordinieren"] = {
215333,
},
["Netherberührung"] = {
215334,
254066,
},
["Tückisch aussehender Speer"] = {
215337,
215342,
215346,
},
["KI-Zauber - Vrykulspeer"] = {
215339,
},
["Confrontation at the Black Temple: Eye Beam [Female]"] = {
215343,
},
["Confrontation at the Black Temple: Caught Visual"] = {
215344,
},
["Lang vergessenen Hippogryphen beschwören"] = {
215345,
},
["Blitzhiebe"] = {
215348,
215349,
},
["KI-Zauber - Teller mit Essensresten"] = {
215356,
},
["Barriere bannen"] = {
215359,
230934,
426061,
426063,
426064,
426066,
428943,
429491,
},
["Knochen beschwören"] = {
215363,
},
["Karpalklaue"] = {
215364,
},
["Taursons Macht"] = {
215366,
215367,
},
["Demonic Improvements: Loramus' Story Conversation"] = {
215368,
},
["Verdorrte Verzweiflung"] = {
215369,
},
["K.-o.-Schlag!"] = {
215373,
},
["Der Schlund muss fressen"] = {
215377,
},
["Waffen der Elemente"] = {
215381,
},
["Ping Captive"] = {
215384,
287473,
312519,
320264,
343966,
345401,
},
["Beschwörungskreis"] = {
215388,
221703,
221705,
236800,
236801,
1223633,
},
["Than beschwören"] = {
215389,
},
["Estynna beschwören"] = {
215392,
},
["Geringes Seelenfragment"] = {
215393,
},
["Steinerne Prügel"] = {
215394,
},
["Erschütterndes Schmettern"] = {
215395,
245108,
325506,
341308,
341471,
341472,
357862,
376276,
376279,
378833,
381781,
383415,
387394,
390480,
427382,
447204,
447232,
447243,
464876,
474223,
1233583,
1300660,
},
["Meisterhafter Fährtenleser"] = {
215403,
},
["Brüllen der Geister"] = {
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
["Konfrontation am Schwarzen Tempel: Teleportation zum Szenario im Schwarzen Tempel - Kayn-Version"] = {
215411,
},
["Verzaubern beginnen"] = {
215417,
},
["Verzaubern"] = {
215421,
275606,
279270,
314151,
327963,
335988,
384801,
384837,
455538,
1250702,
},
["Konfrontation am Schwarzen Tempel: Akamas Schemen beschwören"] = {
215422,
},
["Boost 2.0 [Priest|Disc] - Advanced Combat B - Watcher"] = {
215423,
},
["Boost 2.0 [Priest|Disc] - Advanced Combat A - Watcher"] = {
215424,
},
["Garona beschwören"] = {
215426,
},
["Zyklogenese"] = {
215431,
215434,
},
["Schutz des Wächters"] = {
215435,
215448,
451546,
451564,
1306857,
1306858,
1306859,
1307405,
1307406,
1309824,
1311818,
1313155,
1313965,
1314285,
1314286,
1314287,
1314288,
1314289,
1314290,
},
["Konvektion"] = {
215440,
215441,
372083,
372085,
372086,
416715,
},
["Nekrotisches Toxin"] = {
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
["Kristallatem"] = {
215450,
309420,
},
["Anhängerin: Yvelyn"] = {
215453,
},
["Glas Manawein beschwören"] = {
215462,
},
["Suramar - Intro-Szene Ly'leth/Stadt - JSB"] = {
215465,
},
["Kollabierender Schatten"] = {
215467,
215476,
},
["Intro für Ankunft in Suramar"] = {
215470,
},
["Set Quest Credit for Ebonchill"] = {
215477,
},
["Beinarbeit"] = {
215479,
322120,
},
["Verene beschwören"] = {
215481,
},
["Aura: Vargoth Ping Player"] = {
215863,
},
["KI-Zauber - Kohlenpfanne der Empyreumgesellschaft"] = {
215483,
},
["Geisterquell"] = {
215484,
1260511,
1260565,
1260670,
1260677,
1260680,
},
["Legionsschiff"] = {
215486,
225710,
226225,
235074,
241214,
},
["Hörnerhieb"] = {
215488,
},
["Ensemble: Plattenrüstung des brutalen Gladiators"] = {
215490,
238953,
},
["Geisterhaftes Antlitz"] = {
215491,
},
["Heftiges Platzen"] = {
215503,
},
["Festklammern"] = {
215504,
},
["Huschenden Spinnling beschwören"] = {
215505,
215507,
215508,
},
["Gezackte Federkiele"] = {
215506,
},
["KI-Zauber - Vargoths Rückzugsort Donut"] = {
215522,
},
["KI-Zauber - Vargoths Rückzugsort Kristallkugel"] = {
215524,
},
["KI-Zauber - Vargoths Rückzugsort Schriftrolle"] = {
215526,
},
["KI-Zauber - Vargoths Rückzugsort Zeitschrift"] = {
215529,
},
["Phin verschwinden lassen"] = {
215531,
},
["Phin beschwören"] = {
215532,
},
["Frost, visuell"] = {
215533,
},
["Bewaffnung des Draenorherausforderers"] = {
215536,
},
["Set Quest Credit for non Frost Mages"] = {
215539,
},
["Aura: Kalec Entfernung"] = {
215540,
},
["Phin Ping - Right Pile"] = {
215541,
},
["Phin Ping - Wrong Cocoon"] = {
215542,
},
["Phin Ping - Right Cocoon"] = {
215543,
},
["Kill Credit: Mrgls of Endearment"] = {
215544,
},
["Meisterhafte Grabschwinge"] = {
215545,
},
["Protect Lyana: Participation Aura"] = {
215548,
},
["Kill Credit: Protect Lyana"] = {
215549,
},
["Geisterhafte Verlockung"] = {
215552,
},
["Ereignis beenden"] = {
215554,
},
["Rattenhengst"] = {
215558,
},
["Zwergeule"] = {
215560,
},
["Kiste mit verzauberten Azurwaffen"] = {
215561,
},
["Ping Arthas"] = {
215563,
283766,
},
["Kommt ein Vogel geflogen"] = {
215564,
425109,
},
["Skybox für falschen Nether"] = {
215565,
233573,
},
["Innere Wut"] = {
215573,
},
["Send Event: Wave 1"] = {
215575,
},
["Nebellauf"] = {
215576,
353110,
353111,
},
["Send Event: Wave 2"] = {
215578,
},
["Send Event: Wave 3"] = {
215580,
},
["Pulsierendes Ei, kosmetisch"] = {
215581,
},
["Ausgefahrene Klauen"] = {
215582,
222037,
222996,
222997,
269256,
},
["Malace in Vrykul Land: Alliance - Unlearned Taxi Dalaran --> Valdisdall"] = {
215595,
},
["Malace in Vrykul Land: Horde - Unlearned Taxi Dalaran --> Valdisdall"] = {
215597,
},
["Heilige Verzauberung"] = {
215598,
215601,
},
["Illusion: Keine"] = {
215600,
},
["Fledermausgeist, visuell"] = {
215605,
},
["Legion Expansion Started Tracking Quest"] = {
215608,
},
["Geisterhafte Kohlenpfanne"] = {
215620,
},
["Feuer schüren"] = {
215625,
},
["Knochenkochen"] = {
215633,
215708,
220288,
},
["Durchbohrt, visuell"] = {
215635,
},
["Kill Credit: Close Legion Portal"] = {
215642,
},
["Wache beschwören (Kampf)"] = {
215651,
},
["Schild der Tugend"] = {
215652,
217824,
},
["Rache des Rechtsprechers"] = {
215661,
408394,
},
["Summon Unstable Elemental Dummy Spell"] = {
215665,
},
["Persönliche Phase von Suramar-Intro vorladen"] = {
215671,
},
["Lieferung erstellen - Trupp - Hexenmeister - Wichtel - Gruppe Wildwichtel"] = {
215673,
},
["Trupp aufstellen - Hexenmeister - Wichtel - Gruppe Wildwichtel"] = {
215674,
},
["Abandon Quest: Trail of Echoes"] = {
215675,
},
["Trübe Ausscheidung"] = {
215678,
215683,
215717,
},
["Phin Ping - Open Cocoon"] = {
215682,
},
["Conversation - God-King Scene"] = {
215685,
216972,
},
["Die Violette Festung betreten"] = {
215687,
},
["Instabilen Elementar beschwören"] = {
215691,
},
["Seestechen"] = {
215697,
},
["Kill Credit: Archmage Khadgar"] = {
215704,
},
["Heulende Seelen"] = {
215710,
215712,
329978,
342207,
},
["Lavaeruption kosmetisch"] = {
215716,
},
["Lieferung erstellen - Trupp - Hexenmeister - Teuflische Zornwächterdämonen"] = {
215718,
},
["Trupp aufstellen - Hexenmeister - Teuflische Zornwächterdämonen"] = {
215719,
},
["Bauchschlitzer"] = {
215721,
},
["Elinna Walking Conversation"] = {
215722,
},
["Uthers Worgentribut"] = {
215726,
},
["Uthers Pandarentribut"] = {
215728,
},
["Niederknien und Bogen halten"] = {
215731,
},
["Szene: Mondfall-Outro"] = {
215733,
},
["Groms Goblintribut"] = {
215734,
},
["Groms Pandarentribut"] = {
215735,
},
["Teufelsaugen"] = {
215737,
231985,
233560,
233677,
236261,
},
["Arkanverstärker herstellen"] = {
215740,
},
["Gepeinigtes Klagen"] = {
215742,
},
["Dämon aufdecken"] = {
215743,
},
["Schwert schärfen"] = {
215744,
},
["Brut von Serpentrix"] = {
215745,
215750,
358859,
},
["Verwirrender Schrei"] = {
215746,
},
["Partikelarrangeur"] = {
215751,
},
["Hemmender Schuss"] = {
215755,
215756,
},
["Petey"] = {
215757,
},
["Blasterbombe"] = {
215759,
},
["Teufelsimplosion, Unterzauber 02"] = {
215764,
},
["Flammenschuppe"] = {
215766,
215767,
},
["Lohendes Licht"] = {
215768,
355851,
356084,
},
["Strange Bedfellows: Spawn Lochaber Spacer Aura & Malace Met Kill Credit"] = {
215770,
},
["Aura: Vargoth gerettet"] = {
215772,
},
["Meister der Tiere"] = {
215779,
378007,
},
["Zur Ordenshalle der Dämonenjäger teleportieren"] = {
215782,
232170,
},
["Zur Ordenshalle der Todesritter teleportieren"] = {
215783,
},
["Zur Ordenshalle der Druiden teleportieren"] = {
215784,
},
["Zur Ordenshalle der Jäger teleportieren"] = {
215786,
},
["Zur Ordenshalle der Magier teleportieren"] = {
215787,
},
["Zur Ordenshalle der Mönche teleportieren"] = {
215788,
},
["Zur Ordenshalle der Paladine teleportieren"] = {
215789,
235568,
},
["Zur Ordenshalle der Priester teleportieren"] = {
215790,
},
["Zur Ordenshalle der Schurken teleportieren"] = {
215791,
},
["Zum Herz von Azeroth teleportieren"] = {
215792,
},
["Zur Ordenshalle der Hexenmeister teleportieren"] = {
215793,
},
["Zur Ordenshalle der Krieger teleportieren"] = {
215794,
},
["Großes Maul"] = {
215796,
},
["Feste Umarmung"] = {
215799,
},
["Wichtel"] = {
215809,
215812,
215814,
},
["Dämon der Teufelswache"] = {
215822,
215824,
215826,
},
["Teuflischer Zornwächterdämon"] = {
215827,
215828,
215829,
},
["Akolyth der Schwarzen Ernte"] = {
215832,
215833,
215834,
},
["Set Quest Credit for End of Saga"] = {
215838,
},
["Aura abbrechen"] = {
215839,
217871,
218616,
219421,
220010,
221727,
221861,
226784,
228755,
228757,
229006,
229730,
230956,
231639,
232206,
232814,
233108,
233345,
233852,
233964,
235057,
237629,
243156,
244118,
247286,
247404,
248215,
253858,
254217,
254518,
254740,
254957,
255959,
256023,
256169,
259345,
260484,
260558,
275035,
277759,
305013,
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
391253,
396438,
1231769,
1259611,
},
["Teufelsfamiliare beschwören"] = {
215842,
},
["Zone Support - All Zones / Building Activation Manager"] = {
215843,
255686,
},
["Teufelsfamiliar"] = {
215844,
215847,
},
["Sporenstaub"] = {
215845,
},
["Sechsseelentasche"] = {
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
["'Vethir reiten' abbrechen"] = {
215851,
},
["Der Wahrheitssuchende"] = {
215854,
215903,
215907,
215951,
227259,
},
["Kamera, kosmetisch"] = {
215855,
},
["Brennende Erde"] = {
215856,
215860,
215872,
215876,
},
["Schattenpirschen"] = {
215861,
215873,
215883,
436950,
436996,
},
["Ereignis: Spielercharakter zu Vargoth"] = {
215862,
},
["Brausende Fluten"] = {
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
["Regelmäßiger Auslöser"] = {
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
262011,
262079,
},
["Boost 2.0 [Mage|Frost] - Watch for Ice Lance With Fingers of Frost"] = {
215878,
},
["Boost 2.0 [Mage|Frost] - On Ice Lance With Fingers of Frost"] = {
215880,
},
["Boost 2.0 [Mage|Frost] - Watch for Fingers of Frost"] = {
215881,
},
["Teufelseruption kosmetisch"] = {
215882,
},
["Matrone der Wichtel - Zufälligen Wichtel aufbauen"] = {
215892,
},
["Permanentes Totstellen (verbrannt v2)"] = {
215899,
},
["Unstete Energie"] = {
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
["Teufelskugelexplosion"] = {
215905,
},
["Zornseeles Gesundheitsstein"] = {
215909,
},
["Khadgars Zauberstab v2"] = {
215910,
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
["Stiefel der Effizienz"] = {
215915,
},
["Notfallpiratenkostüm"] = {
215916,
},
["Gebietsauslöser: Der Wahrheitshüter"] = {
215919,
227258,
364956,
},
["Wächternova"] = {
215921,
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
["Huscherexplosion"] = {
215929,
},
["Efrina aufsuchen"] = {
215930,
215932,
},
["Tahu aufsuchen"] = {
215933,
215934,
},
["Etwas angekautes Buch der Beleidigungen"] = {
215935,
},
["Zauberstabfunke"] = {
215937,
},
["Kosmetisch - Heiliges Leuchten"] = {
215939,
},
["Verseuchte Pustel"] = {
215943,
215945,
215946,
215950,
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
["Xaviers Neugier"] = {
215957,
},
["Doppelstrahl"] = {
215961,
359947,
361890,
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
215971,
215975,
},
["Aasalptraum"] = {
215973,
215988,
465266,
466079,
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
215993,
235984,
235992,
},
["In Verdorrten verwandeln"] = {
215994,
},
["Odyns Blick"] = {
215997,
},
["_JKL - Aciton Set Focus Bug"] = {
215998,
},
["Verderbendes Chaos"] = {
216009,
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
["Unstete Wunde"] = {
216024,
},
["Netherzone"] = {
216026,
216027,
465283,
465284,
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
216042,
230167,
},
["Schreckensflamme"] = {
216043,
},
["Schrei der Gequälten"] = {
216044,
},
["Ensemble: Kettenrüstung des Scharlachroten Kreuzzugs"] = {
216045,
},
["Ensemble: Schuppenpanzer des Scharlachroten Kreuzzugs"] = {
216046,
},
["Guviena beschwören"] = {
216056,
216057,
},
["Beharrlichkeit des Schwarzen Märtyrers"] = {
216059,
237844,
},
["Erzmagier Vargoth beschwören"] = {
216060,
},
["Schatten des Suchers"] = {
216066,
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
["Startgebietmarkierung (H)"] = {
216079,
},
["Erzmagier Vargoth ist in der Nähe"] = {
216080,
},
["Mechanisches Bombeneichhörnchen"] = {
216085,
216092,
216093,
320793,
320825,
320830,
},
["Tobendes Zerschmettern"] = {
216088,
},
["Ritssyn Flammengroll"] = {
216089,
},
["Auf die Nüsse"] = {
216099,
},
["Unkontrollierte Explosion"] = {
216110,
216111,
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
269973,
},
["Blutverderbnis"] = {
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
["Verderbter Reißzahn"] = {
216129,
},
["Verschrumpelten Augenstiel beschwören"] = {
216131,
216132,
},
["Hüllensucher"] = {
216133,
},
["Flammengroll"] = {
216139,
},
["Federtanz"] = {
216142,
216198,
216205,
},
["Unendliche Krümmung"] = {
216146,
},
["Feurige Natur"] = {
216152,
216159,
},
["Eredarzwillinge"] = {
216153,
216156,
216162,
},
["Eredarzwilling beschwören"] = {
216154,
},
["Lady Sacrolash"] = {
216157,
},
["Großhexenmeisterin Alythess"] = {
216160,
},
["Occulus Bodenteleport"] = {
216163,
},
["Teufelsseelenschmettern"] = {
216164,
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
216186,
},
["Pulsierende Kristalle beschwören"] = {
216193,
},
["Lockvogel"] = {
216209,
440553,
440562,
},
["Schattenseelenblitz"] = {
216210,
},
["Conversation - Vydhar Flavor"] = {
216211,
},
["Flug zur Volltrefferhütte"] = {
216213,
216216,
},
["Ritualfokus"] = {
216215,
216223,
216226,
216529,
216530,
216534,
346447,
},
["Sengende Auflösung"] = {
216227,
},
["Zeichen der Macht"] = {
216228,
216229,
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
["Flammenschlabbern"] = {
216267,
228226,
228227,
228228,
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
["Blickfeld einschränken"] = {
216277,
216289,
},
["Durchfrieren"] = {
216291,
216294,
},
["Bis zum Ende"] = {
216293,
},
["Steinchen beschwören"] = {
216297,
},
["Splitter beschwören"] = {
216298,
},
["Essenzrausch"] = {
216303,
372983,
409899,
},
["Seelenstein der Nachtgeborenen"] = {
216307,
233595,
233621,
235223,
},
["Die Silberne Hand"] = {
216318,
},
["Essen im Sitzen"] = {
216322,
262289,
},
["Kreuzzug der Vergeltung"] = {
216331,
216371,
281465,
394088,
},
["Kartoffeleintopf"] = {
216333,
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
["Sternzeichen: Drache"] = {
216344,
},
["Sternzeichen: Jäger"] = {
216345,
},
["Rippchen"] = {
216347,
216354,
},
["Arkanes Bombardement"] = {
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
["Geläuterte Rune"] = {
216403,
216404,
251665,
251666,
},
["Schändliche Entweihung"] = {
216408,
},
["Schattenläuterung"] = {
216409,
},
["Elend"] = {
216412,
238558,
243961,
356024,
360864,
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
["Durchströmung des Lichts"] = {
216418,
},
["Heiligpriesterzauberleiste"] = {
216419,
},
["Dreiwindheiltrank"] = {
216431,
},
["Eisfaust"] = {
216432,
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
["Hand des Richturteils"] = {
216444,
},
["Aura von Etrigg abbrechen"] = {
216447,
},
["Einzigartige Bewegung: Spur des listigen Wichtels"] = {
216454,
},
["Salzblase"] = {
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
["Splitterinstabilität"] = {
216457,
1260264,
1260269,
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
["Macht, dass es schneit"] = {
216467,
},
["Salzwassertrank"] = {
216468,
},
["Emote - Geschlossene Hände"] = {
216469,
},
["Conversation: Emmarel End Speech"] = {
216477,
218560,
},
["Energieschmettern"] = {
216478,
216485,
216495,
216498,
},
["Schwur"] = {
216483,
216502,
},
["Dalton beschwören"] = {
216497,
},
["Unendliche Leere"] = {
216501,
},
["Aura von Dalton abbrechen"] = {
216503,
},
["Schmetternde Welle"] = {
216504,
216507,
216517,
},
["Cosmetic - Kathra Beam State"] = {
216505,
},
["Spiel mit der Schwarzen Flamme"] = {
216506,
216509,
216992,
216995,
217000,
217006,
},
["Himmlisches Glück"] = {
216519,
216521,
},
["Visueller Test - Dämonologieschädel"] = {
216524,
},
["Ein letztes Angebot: Kil'jaeden beschwören"] = {
216525,
},
["Synthebräubrille XL"] = {
216526,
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
["Ensemble: Plattenset des kriegstreibenden Gladiators"] = {
216541,
216542,
},
["Ensemble: Schreckensplattenset des kriegstreibenden Gladiators"] = {
216543,
216544,
},
["Ensemble: Schuppenpanzerset des kriegstreibenden Gladiators"] = {
216545,
216546,
},
["Ensemble: Ringpanzerrüstung des kriegstreibenden Gladiators"] = {
216547,
216548,
},
["Ensemble: Kettenrüstung des kriegstreibenden Gladiators"] = {
216549,
216550,
},
["Ensemble: Drachenlederrüstung des kriegstreibenden Gladiators"] = {
216551,
216552,
},
["Ensemble: Eisenhautrüstung des kriegstreibenden Gladiators"] = {
216553,
216554,
},
["Ensemble: Lederrüstung des kriegstreibenden Gladiators"] = {
216555,
216556,
},
["Ensemble: Seidenrüstung des kriegstreibenden Gladiators"] = {
216557,
216558,
},
["Ensemble: Satinrüstung des kriegstreibenden Gladiators"] = {
216559,
216560,
},
["Ensemble: Teufelsgewebte Rüstung des kriegstreibenden Gladiators"] = {
216561,
216562,
},
["Cosmetic - Demonic Circle - Teleport Visual"] = {
216563,
},
["Ensemble: Kettenrüstung des wilden Kämpfers"] = {
216565,
216566,
},
["Ensemble: Drachenlederrüstung des wilden Kämpfers"] = {
216567,
216568,
},
["Ensemble: Schreckensplattenset des wilden Kämpfers"] = {
216569,
216570,
},
["Ensemble: Teufelsgewebte Rüstung des wilden Kämpfers"] = {
216571,
216572,
},
["Ensemble: Eisenhautrüstung des wilden Kämpfers"] = {
216573,
216574,
},
["Ensemble: Lederrüstung des wilden Kämpfers"] = {
216575,
216576,
},
["Ensemble: Plattenset des wilden Kämpfers"] = {
216577,
216578,
},
["Ensemble: Ringpanzerrüstung des wilden Kämpfers"] = {
216579,
216580,
},
["Ensemble: Satinrüstung des wilden Kämpfers"] = {
216581,
216582,
},
["Ensemble: Schuppenpanzerset des wilden Kämpfers"] = {
216583,
216584,
},
["Ensemble: Seidenrüstung des wilden Kämpfers"] = {
216585,
216586,
},
["Ensemble: Kettenrüstung des wilden Gladiators"] = {
216587,
216588,
},
["Ensemble: Drachenlederrüstung des wilden Gladiators"] = {
216589,
216590,
},
["Ensemble: Schreckensplattenset des wilden Gladiators"] = {
216591,
216592,
},
["Ensemble: Teufelsgewebte Rüstung des wilden Gladiators"] = {
216593,
216594,
},
["Ensemble: Eisenhautrüstung des wilden Gladiators"] = {
216595,
216596,
},
["Ensemble: Lederrüstung des wilden Gladiators"] = {
216597,
216598,
},
["Ensemble: Plattenset des wilden Gladiators"] = {
216599,
216600,
},
["Ensemble: Ringpanzerrüstung des wilden Gladiators"] = {
216601,
216602,
},
["Ensemble: Satinrüstung des wilden Gladiators"] = {
216603,
216604,
},
["Ensemble: Schuppenpanzerset des wilden Gladiators"] = {
216605,
216606,
},
["Ensemble: Seidenrüstung des wilden Gladiators"] = {
216607,
216608,
},
["Unerwartete Besucher: Caria & Varedis gehen"] = {
216609,
},
["Ensemble: Kettenrüstung des kriegstreibenden Kämpfers"] = {
216610,
216611,
},
["Ensemble: Drachenlederrüstung des kriegstreibenden Kämpfers"] = {
216612,
216613,
},
["Ensemble: Schreckensplattenset des kriegstreibenden Kämpfers"] = {
216614,
216615,
},
["Ensemble: Teufelsgewebte Rüstung des kriegstreibenden Kämpfers"] = {
216616,
216617,
},
["Ensemble: Eisenhautrüstung des kriegstreibenden Kämpfers"] = {
216618,
216619,
},
["Ensemble: Lederrüstung des kriegstreibenden Kämpfers"] = {
216620,
216621,
},
["Ensemble: Plattenset des kriegstreibenden Kämpfers"] = {
216622,
216623,
},
["Ensemble: Ringpanzerrüstung des kriegstreibenden Kämpfers"] = {
216624,
216625,
},
["Ensemble: Satinrüstung des kriegstreibenden Kämpfers"] = {
216626,
216627,
},
["Ensemble: Schuppenpanzerset des kriegstreibenden Kämpfers"] = {
216628,
216629,
},
["Ensemble: Seidenrüstung des kriegstreibenden Kämpfers"] = {
216630,
216631,
},
["Ensemble: Kettenrüstung des unbändigen Kämpfers"] = {
216632,
216633,
},
["Ensemble: Drachenlederrüstung des unbändigen Kämpfers"] = {
216634,
216635,
},
["Aura des tanzenden Fuchses"] = {
216982,
},
["Ensemble: Schreckensplattenset des unbändigen Kämpfers"] = {
216636,
216637,
},
["Ensemble: Teufelsgewebte Rüstung des unbändigen Kämpfers"] = {
216638,
216639,
},
["Ensemble: Eisenhautrüstung des unbändigen Kämpfers"] = {
216640,
216641,
},
["Ensemble: Lederrüstung des unbändigen Kämpfers"] = {
216642,
216643,
},
["Ensemble: Plattenset des unbändigen Kämpfers"] = {
216644,
216645,
},
["Ensemble: Ringpanzerrüstung des unbändigen Kämpfers"] = {
216646,
216647,
},
["Ensemble: Satinrüstung des unbändigen Kämpfers"] = {
216648,
216649,
},
["Ensemble: Schuppenpanzerset des unbändigen Kämpfers"] = {
216650,
216651,
},
["Ensemble: Seidenrüstung des unbändigen Kämpfers"] = {
216652,
216653,
},
["Ensemble: Kettenrüstung des unbändigen Gladiators"] = {
216654,
216655,
},
["Ensemble: Drachenlederrüstung des unbändigen Gladiators"] = {
216656,
216657,
},
["Ensemble: Schreckensplattenset des unbändigen Gladiators"] = {
216658,
216659,
},
["Ensemble: Teufelsgewebte Rüstung des unbändigen Gladiators"] = {
216660,
216661,
},
["Ensemble: Eisenhautrüstung des unbändigen Gladiators"] = {
216662,
216663,
},
["Ensemble: Lederrüstung des unbändigen Gladiators"] = {
216664,
216665,
},
["Ensemble: Plattenset des unbändigen Gladiators"] = {
216666,
216667,
},
["Ensemble: Ringpanzerrüstung des unbändigen Gladiators"] = {
216668,
216669,
},
["Ensemble: Satinrüstung des unbändigen Gladiators"] = {
216670,
216671,
},
["Ensemble: Schuppenpanzerset des unbändigen Gladiators"] = {
216672,
216673,
},
["Ensemble: Seidenrüstung des unbändigen Gladiators"] = {
216674,
216675,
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
216688,
339341,
},
["Eiskristall"] = {
216696,
},
["Eisiger Impuls"] = {
216697,
460623,
},
["Totstellen und ins Leben zurückkehren"] = {
216709,
},
["Gepeinigte Seele aufzehren"] = {
216714,
},
["Ring der Schatten"] = {
216723,
216725,
216726,
216727,
216728,
},
["Arsenal: Waffen des wilden Kämpfers"] = {
216729,
216730,
},
["Arsenal: Waffen des kriegstreibenden Kämpfers"] = {
216731,
216732,
},
["Arsenal: Waffen des unbändigen Kämpfers"] = {
216733,
216734,
},
["Arsenal: Waffen des wilden Gladiators"] = {
216735,
216736,
},
["Arsenal: Waffen des unbändigen Gladiators"] = {
216738,
216739,
},
["Arsenal: Waffen des kriegstreibenden Gladiators"] = {
216740,
216741,
},
["Überschüssige Macht"] = {
216745,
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
234686,
235047,
235048,
235049,
235050,
345067,
},
["Energieausstoß"] = {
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
["Dornentanz"] = {
216796,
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
["Trank des Trotzes"] = {
216802,
},
["Trank der trivialen Unsichtbarkeit"] = {
216805,
},
["Tückischer Sprung"] = {
216808,
216834,
},
["Trank der geschärften Sinne"] = {
216810,
},
["Spirituelle Projektion"] = {
216816,
},
["Ihr macht Bumm!"] = {
216817,
216822,
},
["Ashildir gefangen"] = {
216818,
},
["Ein Scheffel Äpfel"] = {
216827,
},
["Nachtose"] = {
216830,
216832,
216877,
216878,
219334,
},
["Konstrukt beschwören"] = {
216835,
252240,
313731,
365779,
},
["Restlicht"] = {
216837,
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
1266403,
},
["Heuschrecke verschlingen"] = {
216854,
},
["Vom Licht behütet"] = {
216855,
216857,
},
["Aura: Vargoth Wächterentfernung"] = {
216858,
},
["Fungusverwirrung"] = {
216859,
},
["Richturteile des Reinen"] = {
216860,
216869,
217848,
355858,
355867,
356047,
},
["Credit - Ritualstein zerstört"] = {
216863,
},
["Aethril absorbieren"] = {
216865,
},
["Temporale Betäubung"] = {
216867,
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
216909,
217039,
},
["Welle des Schreckens"] = {
216911,
216917,
216919,
249246,
249248,
316211,
358971,
358972,
358973,
358994,
358995,
1264693,
},
["Wellen des Schreckens"] = {
216916,
249250,
},
["Kel'danaths Manafläschchen"] = {
216918,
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
["Energiekern ergreifen"] = {
216932,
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
["Nur intern - Hexenmeistertrupps erschaffen"] = {
216989,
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
["Schlummerwolke"] = {
217012,
249240,
356985,
360229,
360235,
360239,
360260,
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
217017,
229596,
249238,
355561,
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
217040,
217043,
217044,
249242,
249244,
249245,
},
["Verschlingendes Überbleibsel"] = {
217046,
217048,
217054,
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
["Manaeruption"] = {
217085,
225404,
405870,
1226383,
1226431,
},
["Schlummerschutz"] = {
217086,
},
["Zwillingsklingenschlag"] = {
217087,
},
["Durchbohrendes Zustechen"] = {
217091,
},
["Schattenwahn"] = {
217093,
249228,
},
["Kennt Eure Beute"] = {
217094,
},
["Hungerzorn"] = {
217095,
},
["Schillern"] = {
217096,
355641,
370821,
374563,
1231309,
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
["Donnerkuppel"] = {
217114,
217115,
217116,
217117,
217118,
},
["Kriechender Nebel"] = {
217119,
217121,
217122,
217125,
217126,
217130,
},
["Cosmetic - Daze (Head Swirl, Looping)"] = {
217120,
},
["Lebendiger Wind"] = {
217123,
217127,
217129,
217131,
217139,
217141,
},
["Alptraumdornen"] = {
217124,
217132,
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
217151,
217637,
},
["Mondgleiten"] = {
217153,
217155,
281521,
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
1264014,
1264044,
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
217165,
275240,
303515,
428913,
428974,
428977,
428979,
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
217171,
217641,
},
["Foliant der Illusionen: Nordend"] = {
217172,
217644,
},
["Foliant der Illusionen: Kataklysmus"] = {
217173,
217645,
},
["Foliant der Illusionen: Elementarlords"] = {
217174,
217649,
},
["Foliant der Illusionen: Pandaria"] = {
217175,
217650,
},
["Foliant der Illusionen: Geheimnisse der Shado-Pan"] = {
217177,
217651,
},
["Wunden zurückspulen"] = {
217178,
},
["Verdorrten ergreifen"] = {
217179,
220642,
220646,
220648,
},
["Foliant der Illusionen: Draenor"] = {
217180,
217655,
},
["Ularogg Cosmetic"] = {
217181,
},
["Windstrom"] = {
217182,
217190,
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
["Stachelrochenjunges"] = {
217218,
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
["Tobender Strom"] = {
217229,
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
["Massiver Schwall"] = {
217249,
217277,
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
["Illusion: Sonnenfeuer"] = {
217257,
},
["Illusion: Seelenfrost"] = {
217258,
},
["Teleportieren - Schwarzsteinübergang"] = {
217259,
},
["Illusion: Klingenbarrikade"] = {
217261,
},
["Illusion: Koloss"] = {
217265,
},
["Illusion: Mal des Schattenmonds"] = {
217267,
},
["Distelblatt - Traumlaub hochhalten"] = {
217268,
},
["Illusion: Mal der Zerschmetterten Hand"] = {
217269,
},
["Illusion: Mal des Blutenden Auges"] = {
217270,
},
["Illusion: Mal des Schwarzfels"] = {
217271,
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
["Thistleleaf Cluster Guard - Conversation"] = {
217293,
},
["Banane"] = {
217294,
255123,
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
["Fokussierter Windstoß"] = {
217338,
217340,
217341,
217345,
241773,
241775,
},
["Fehlschlag: Wirken erzwingen"] = {
217339,
},
["Widerliche Spinnweben"] = {
217342,
256401,
261911,
434828,
434830,
435466,
439205,
},
["Apata als Begleiter für den Flug zum Hochberg beschwören"] = {
217343,
},
["Elektrifizieren"] = {
217344,
217352,
247542,
250078,
294239,
297861,
304746,
304747,
},
["Stärke des Windes"] = {
217347,
217348,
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
["Turbulenter Vortex"] = {
217360,
217361,
217362,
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
1256510,
1259110,
1289606,
1289607,
1289608,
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
["Heulende Schläge"] = {
217398,
217401,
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
217414,
225091,
225094,
225095,
424359,
},
["Teufelsorkan"] = {
217417,
217421,
217424,
217425,
217728,
217729,
217730,
217731,
},
["Illusion: Alptraum"] = {
217435,
},
["Alterungskammerbeschleunigung"] = {
217437,
217438,
},
["Illusion: Chronos"] = {
217440,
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
["Illusion: Todeskälte"] = {
217453,
},
["Hochgeistige Weingeister"] = {
217461,
},
["Elya-Phase"] = {
217472,
217619,
},
["Blick des Sphärenwächters Collidus"] = {
217473,
217474,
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
["Stürmische Jahreszeit"] = {
217481,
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
["Gordokbock"] = {
217489,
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
217495,
231363,
334417,
},
["Fragment des Kerkers des Verräters"] = {
217496,
217500,
},
["Mannoroths blutrotes Bier"] = {
217504,
},
["Stomp Fruit Success Dialog Trigger"] = {
217506,
223158,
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
["Überfließende Besudelung"] = {
217517,
217518,
217527,
217529,
},
["Säulen des Dunklen Portals"] = {
217519,
217551,
337065,
337096,
346499,
346500,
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
["Instabiler Brunnen"] = {
217553,
},
["Chaotischer Teufelsstoß"] = {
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
217581,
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
["Lieferung erstellen - Trupp - Hexenmeister - Akolyth - Herbeirufer der Schwarzen Ernte"] = {
217592,
},
["Lebende Teufelsflamme"] = {
217593,
217595,
217600,
},
["Trupp aufstellen - Hexenmeister - A - Herbeirufer der Schwarzen Ernte"] = {
217594,
},
["Mystischer Erstsemesterhut"] = {
217597,
},
["Rätsel abgeschlossen - Aufrechterhalten"] = {
217606,
},
["Braumeister - Allgemeiner Auslöser 50"] = {
217608,
},
["Kristallschleifen"] = {
217613,
},
["Teleportation zum Allianzpirscher"] = {
217614,
228799,
290398,
},
["Nachtbrunnenquell - Geschoss"] = {
217616,
},
["Nachtbrunnenquell"] = {
217617,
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
217634,
217642,
217647,
},
["Nightwell Font - Kill Credit"] = {
217636,
},
["Energie sammeln"] = {
217640,
218813,
232379,
248424,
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
["Nachtbrunnenhasen erschaffen"] = {
217656,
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
["Den Meister bitten, sich auf Euch zu verlassen"] = {
217668,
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
["Wurst werfen"] = {
217685,
},
["Würstchen werfen, Einschlag"] = {
217686,
},
["Meryls herbeigezauberte Erfrischung"] = {
217687,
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
["Zusätzliche Hausaufgaben"] = {
217704,
217821,
},
["Rendezvouseffekt"] = {
217706,
},
["Nachsitzen!"] = {
217707,
},
["Gravil Goldzopfs berühmte Wurstzipfelmütze"] = {
217708,
},
["Kugelhölle starten"] = {
217709,
217711,
217712,
217713,
217714,
},
["Rauswurf!"] = {
217710,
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
["Incineratus"] = {
217724,
217726,
217732,
217737,
},
["Orbitales Bombardement"] = {
217734,
217736,
222182,
},
["Umhang der Teufelsflammen"] = {
217735,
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
["Illusion: Rune des schneidenden Eises"] = {
217776,
},
["Gedanken verschlingen"] = {
217777,
217778,
282818,
282819,
318771,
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
["Dämonischer Gravitationsbrunnen"] = {
217809,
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
["Fu Zan aufnehmen"] = {
217814,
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
["Flüchtiger Impuls"] = {
217826,
217940,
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
["Hypermagnetischer Köder"] = {
217835,
},
["Auriphage Sardine"] = {
217836,
},
["Klecks echt klebrigen Leims"] = {
217837,
},
["Mikrovortexgenerator"] = {
217838,
},
["Wunschkristall"] = {
217839,
},
["Alchemistisches Haftmittel"] = {
217840,
},
["Zauberstab des Entzugs"] = {
217841,
225104,
},
["Seestern mit Faden"] = {
217842,
},
["Phiole mit Nachtbrunnenenergie erschaffen"] = {
217843,
},
["Winzig kleines Greifgerät"] = {
217844,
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
["Die Runen auflösen"] = {
217857,
},
["Runen der Abschirmung"] = {
217858,
217859,
},
["The Trial at the Temple - Abandon"] = {
217862,
217863,
217864,
},
["Zellenblock 3-5x1 aktivieren"] = {
217865,
},
["Mal von Sigvid"] = {
217866,
217867,
217873,
},
["Brennende Bombe"] = {
217874,
217877,
217879,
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
217887,
218277,
222542,
},
["Rohe Energien"] = {
217892,
217899,
305361,
},
["Zornige Flammen"] = {
217893,
217897,
217900,
217903,
217907,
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
["Edelkostüm: Grommash"] = {
217917,
},
["Ping Rowboat"] = {
217918,
},
["Eisiger Komet"] = {
217919,
217920,
217921,
217922,
217925,
217928,
217929,
218390,
},
["Fiebriger Ausbruch"] = {
217923,
},
["Reißender Strom"] = {
217926,
302153,
302170,
1254251,
},
["Höllenstampfen"] = {
217931,
217934,
248505,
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
217987,
217989,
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
218003,
218005,
218012,
299580,
299581,
},
["Kil'jaedens Untergang"] = {
218004,
},
["Leuchtende Runenaxt"] = {
218006,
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
["Runenwirbel"] = {
218017,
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
["Taschenportal für Haustiere"] = {
218078,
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
["Tiefwassergebrüll"] = {
218090,
218112,
},
["Kramer Test MC"] = {
218106,
219447,
},
["Reiner Alptraum"] = {
218108,
},
["Schlag des Wächters"] = {
218109,
},
["Fackellohe"] = {
218110,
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
["Arkane Rune herbeibeschwören"] = {
218128,
},
["Truhe abrufen 02"] = {
218129,
},
["Bansheekostüm"] = {
218131,
218132,
},
["Uldgars Rache"] = {
218133,
218134,
218135,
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
218148,
218152,
218155,
223734,
225134,
225746,
229737,
},
["Pilgerschaft"] = {
218156,
},
["Überirdische Pose"] = {
218158,
},
["Weinkarawaneneskorte beschwören"] = {
218159,
},
["Felsbeißer"] = {
218165,
226885,
295546,
309688,
309711,
},
["Mehlsack"] = {
218171,
},
["Ochsentritt"] = {
218174,
},
["Spawn - Replace 2H with 2HL"] = {
218176,
},
["Großes Richturteil"] = {
218178,
231644,
231663,
414019,
},
["Further Training: Kill Credit"] = {
218179,
218180,
218181,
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
["Verdorrten Berserker freischalten"] = {
218195,
},
["Berserkerhelm von Ondry'el"] = {
218196,
},
["Dämonenspinne"] = {
218202,
},
["Frostsperrfeuer"] = {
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
218217,
252283,
439488,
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
274145,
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
218246,
258747,
258748,
},
["Flrgl Drgl Drgl Grgl"] = {
218250,
218251,
},
["Besänftigender Leysteinsplitter"] = {
218252,
},
["Band des beruhigenden Geflüsters"] = {
218254,
},
["Maske des arkanistischen Furors"] = {
218257,
},
["Meteorschmettern"] = {
218258,
},
["Manawüter freischalten"] = {
218259,
},
["Linsen von Zauberseher Dellian"] = {
218260,
},
["Die Invasion von Niskara: Wärter der Teufelsseele, Seelengefängnis - Kanalisierung"] = {
218264,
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
["Zauberseher freischalten"] = {
218270,
},
["Sternenrufer freischalten"] = {
218271,
},
["Conversation - Skovald Defeated"] = {
218272,
},
["Leben entziehen"] = {
218274,
229706,
},
["Verdorrten Sternenrufer beschwören"] = {
218276,
},
["Ominöses Leckerli"] = {
218279,
},
["Schild aus Blut"] = {
218281,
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
218304,
218357,
218424,
219259,
219278,
219340,
223414,
},
["Geringer Elementar"] = {
218306,
218307,
218308,
},
["Blendende Klingen"] = {
218309,
},
["Aspekt des Bären"] = {
218310,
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
["Nach Helheim gezerrt"] = {
218321,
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
["Wagemutige Aegis"] = {
218329,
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
["Schleier der Nacht"] = {
218351,
457063,
},
["Green Braid Channel 2"] = {
218355,
},
["Teufelswutangriff"] = {
218356,
},
["Legionsschmettern"] = {
218359,
},
["Fragment von Argus"] = {
218361,
218362,
218363,
218509,
248651,
248653,
248654,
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
["Boje anbringen"] = {
218377,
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
1223610,
1227747,
1227749,
1227755,
1249095,
1260845,
1260846,
1260848,
1260851,
1260852,
1260853,
1260859,
1260860,
1260861,
1260866,
1260867,
1260868,
1260876,
1260878,
1260879,
1260887,
1260888,
1260889,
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
["Teufelslohenbogen"] = {
218404,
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
["Heftige Entladung"] = {
218435,
},
["Kontrolliertes Chaos"] = {
218438,
218447,
218463,
218466,
218470,
219950,
1276816,
},
["Sturmschnabelangriff"] = {
218439,
227431,
227468,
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
["Azuratem"] = {
218498,
218500,
411657,
},
["Große Sprünge: Teleportation zur Kommandozentrale @ Teufelsseelenbastion"] = {
218499,
},
["Rekursive Schläge"] = {
218502,
218503,
218508,
225135,
225736,
225739,
},
["Geist des Adlers"] = {
218513,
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
["Plasmasphäre"] = {
218520,
223243,
},
["Ambossschlag"] = {
218524,
401306,
408533,
408578,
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
["Ich habe eine Klaue!"] = {
218538,
},
["Ich habe einen Panzer!"] = {
218540,
},
["Ich habe Öl!"] = {
218541,
},
["Ich habe Sand!"] = {
218542,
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
["Heilende Waschung"] = {
218549,
},
["Schmetternde Wasser"] = {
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
["Runischer Wirbel"] = {
218562,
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
["Terrorbestienentladung"] = {
218592,
218594,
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
["Schlinge des fälschlich Beschuldigten"] = {
218599,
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
["Teuflischer Wirbelwind"] = {
218622,
241096,
241098,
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
218639,
218651,
248767,
248768,
},
["Scharfschützen"] = {
218646,
218647,
218648,
},
["Zerstörende Flamme"] = {
218652,
248764,
},
["Lieferung erstellen - Trupp - Jäger - Schützen"] = {
218653,
},
["Trupp aufstellen - Jäger - Schützen"] = {
218655,
},
["Verkohltes Fleisch"] = {
218657,
218659,
264002,
336639,
336640,
},
["Last, But Not Least: Quest Accept Private Conversation"] = {
218658,
},
["Arias Kreischen"] = {
218660,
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
218669,
227177,
413904,
467454,
},
["Champion: Garona die Halborcin"] = {
218670,
},
["Lavawellen"] = {
218672,
218674,
218680,
218688,
248758,
248759,
248760,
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
1236556,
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
["Verderbnislache"] = {
218759,
},
["Masseneinäscherung"] = {
218763,
},
["Nexuskammerausgang"] = {
218764,
},
["Ensemble: Teufelsgeschmiedete Plattenrüstung"] = {
218766,
},
["Ensemble: Teufelskettenrüstung"] = {
218767,
},
["Ensemble: Teufelsschleierlederrüstung"] = {
218768,
},
["Ensemble: Teufelserfüllte Stoffrüstung"] = {
218769,
},
["Teufelsschmieden"] = {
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
["Schriftrollen von Meitre"] = {
218773,
},
["Plasmasphären beschwören"] = {
218774,
},
["Zum Einsammeln bereit"] = {
218779,
},
["Plasmaexplosion"] = {
218780,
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
218807,
218809,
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
387672,
395784,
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
["Arkane Eklipse"] = {
218838,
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
["Sternenlanzenwacht"] = {
218844,
218845,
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
["Sturmsprungschaden"] = {
218851,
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
218859,
},
["Hellseherei"] = {
218858,
218869,
428940,
},
["Timirgos gefunden"] = {
218860,
},
["Arkaner Köder"] = {
218861,
},
["Illusorischer Schlag"] = {
218862,
},
["Verseuchter Boden"] = {
218866,
218878,
},
["Kill Credit - Objective Complete"] = {
218870,
},
["Verlorenes Klagen"] = {
218871,
},
["Hellseherei beenden"] = {
218873,
},
["Chen Sturmbräu"] = {
218874,
218876,
},
["Geflüsterter Fluch"] = {
218875,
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
["Wichtelfeuer"] = {
218888,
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
218907,
218912,
218913,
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
431883,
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
["Natürliche Anmut"] = {
218927,
219009,
219023,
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
225525,
},
["Blutrote Hülle"] = {
218983,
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
225524,
},
["Eiskalte Hülle"] = {
218991,
},
["Flugreittier für PvP-Abenteuer"] = {
218994,
},
["Conversation - D-Block Intro"] = {
218995,
},
["Kerzenschlag!"] = {
219002,
},
["Ghule erwecken - Aura"] = {
219005,
},
["Flammenriss"] = {
219013,
219048,
219056,
219059,
238146,
242983,
243045,
248770,
248771,
248772,
390715,
390717,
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
["Ermüdendes Feld"] = {
219038,
219042,
219043,
219044,
},
["Mütterliche Umarmung"] = {
219045,
219068,
227351,
},
["Den Wellenskorn nach: Abbrechen"] = {
219050,
228622,
},
["Wall Hook Visual"] = {
219063,
},
["Mal der Wächtereule"] = {
219064,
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
225533,
},
["Der Waldpfad"] = {
219094,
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
["Auge der Dunkelheit"] = {
219112,
219118,
249067,
249068,
},
["Klingenschild"] = {
219115,
219122,
},
["Cosmetic Portal Visual"] = {
219124,
},
["Fischiges Übergeben"] = {
219126,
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
219135,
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
1245381,
},
["Malornes Anmut"] = {
219147,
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
["Der 12. Geburtstag von WoW"] = {
219159,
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
["Schatten absondern"] = {
219176,
219178,
219180,
249069,
249070,
249071,
},
["Glyphe 'Alpharudel'"] = {
219183,
225538,
},
["Alpharudel"] = {
219184,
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
219190,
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
["Haken brechen"] = {
219203,
},
["Gewehre halten"] = {
219208,
},
["Smaragdgrüner Sturmangriff"] = {
219209,
219210,
219261,
219372,
219373,
219408,
},
["Bewahrer Remulos beschwören"] = {
219211,
},
["Glyphe 'Kleintierverhexung'"] = {
219213,
225550,
},
["Kleintierverhexung"] = {
219214,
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
219243,
219244,
219245,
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
["Teure Ablenkung"] = {
219256,
},
["Eisfurorüberladung"] = {
219271,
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
["Verheißung der Katastrophe"] = {
219292,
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
["Zurücksprengen"] = {
219299,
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
["Augen nach oben"] = {
219306,
219315,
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
["Teufelsfrostblitz"] = {
219341,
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
["Ätzende Fontäne"] = {
219349,
},
["Verätzende Spinnweben"] = {
219364,
219366,
},
["Mutterinstinkt"] = {
219370,
},
["Spinnenkugel"] = {
219374,
219375,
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
219430,
219433,
},
["Hati Skalierungsaura"] = {
219435,
},
["Grimoire der Shivarra"] = {
219437,
225556,
},
["The Raven's Eye: Private Conversation"] = {
219438,
},
["Kramer Test MC Summon"] = {
219439,
},
["Grimoire des Leerenfürsten"] = {
219446,
225558,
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
430927,
430930,
430934,
},
["Grimoire des Abyssals"] = {
219460,
225553,
},
["Explosive Kugel"] = {
219462,
219464,
240445,
249439,
},
["Splittermaidkanalisierung"] = {
219465,
},
["Grimoire des Zornwächters"] = {
219468,
225559,
},
["Explosive Kugeln beschwören"] = {
219469,
249440,
},
["Eternal Unrest: Ghost Spawn Visual"] = {
219473,
},
["Straßenkehrer"] = {
219475,
219477,
219482,
219483,
219488,
219496,
219498,
},
["Dämonensklavenhöllenbestie"] = {
219479,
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
["Teufelsfrostblizzard"] = {
219505,
219506,
},
["Düsterherznova"] = {
219507,
},
["Versammlung der Traumweber: Abbrechen"] = {
219508,
},
["Knisternder Ochsenblitz"] = {
219509,
219511,
},
["Glyphe 'Knisternder Ochsenblitz'"] = {
219510,
232274,
},
["Knisternder Kranichblitz"] = {
219512,
219514,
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
219522,
219541,
219576,
},
["Giftige Krallen"] = {
219523,
255754,
},
["Faulseuche"] = {
219524,
412990,
},
["Arluins Begrüßung, Phase"] = {
219526,
},
["Insigne der Valarjar"] = {
219527,
228617,
240032,
241226,
1249738,
},
["Insigne der Traumweber"] = {
219528,
228614,
240033,
241223,
1249744,
},
["Insigne von Farondis' Hofstaat"] = {
219529,
228613,
240034,
241222,
1249745,
},
["Insigne des Hochbergstamms"] = {
219530,
228615,
240035,
241224,
1249742,
},
["Insigne der Wächterinnen"] = {
219531,
228618,
240036,
241221,
1249736,
},
["Insigne der Nachtsüchtigen"] = {
219532,
228616,
240037,
241225,
1249739,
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
225547,
},
["Yu'lons Anmut"] = {
219558,
414131,
414143,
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
["Teufelsfrosttodesblitz"] = {
219571,
},
["Teufelsflammenwichtel werfen"] = {
219575,
241917,
241918,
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
["Quälende Pollen"] = {
219580,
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
["Teufelsflammenimplosion"] = {
219586,
241919,
},
["Effekt des versengten Troggs"] = {
219587,
},
["Fundamentaler Kollaps"] = {
219591,
219600,
},
["Glyphe 'Qualmen'"] = {
219592,
225546,
},
["Trickserwichtel werfen"] = {
219593,
241921,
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
225976,
226002,
},
["Raxnäheaura"] = {
219613,
},
["Außer Kontrolle!"] = {
219614,
219618,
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
["Speer der ausbrechenden Verderbnis"] = {
219627,
},
["Glyphe 'Verwandlungsform'"] = {
219630,
225545,
},
["Die Lunte entzünden"] = {
219631,
223215,
268412,
428464,
441545,
},
["Verwandlungsform"] = {
219632,
219641,
},
["KA-0S-Raketen"] = {
219635,
219639,
219833,
219838,
},
["Ausbrechende Verderbnis"] = {
219636,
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
219675,
},
["Sprengladung anbringen"] = {
219666,
338866,
},
["Geisterhaftes Verblassen"] = {
219670,
},
["Addie Zischmoor"] = {
219671,
},
["Kristallzustand"] = {
219672,
},
["Glyphe 'Blendgranate'"] = {
219678,
225549,
},
["Augenaura abbrechen"] = {
219684,
},
["Cosmetic Nightborne Small Arcane Bomb"] = {
219685,
},
["Schwarz vor Augen"] = {
219694,
},
["Alptraumkristall beschwören"] = {
219695,
},
["Eredar Sorcerer Vehicle Visual"] = {
219696,
},
["Emmarels Beschuss"] = {
219698,
219699,
},
["Emmarel Schattenwächter beschwören"] = {
219700,
},
["Deciphering the Letter: Client-Side Scene"] = {
219701,
},
["Schwestern beschwören"] = {
219702,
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
["Versklaven-Test"] = {
219707,
},
["Schädel des Dämons"] = {
219708,
},
["Legion Invader Spawn Visual (Sisters)"] = {
219709,
},
["Abgabe eines verwitterten Artefakts"] = {
219710,
},
["Teufelsberührte Seelen"] = {
219714,
},
["Verdunkelte Erde"] = {
219717,
219718,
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
219735,
219736,
219737,
219738,
},
["Lieferung erstellen - Truppe - Schamane - B - Geringe Elementare, Einweisung"] = {
219743,
},
["Glyphe 'Manaberührte Seelen'"] = {
219744,
225529,
},
["Truppe aufstellen - Schamane - Geringe Elementare, Einweisung"] = {
219745,
},
["Manaberührte Seelen"] = {
219746,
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
["Anhaltender Verstand"] = {
219772,
},
["Kristallisierter Zweig Deckungszauber"] = {
219773,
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
["Befreite Qual"] = {
219785,
},
["Ossuarium"] = {
219786,
219788,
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
219798,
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
["Initialisieren - Heroisch"] = {
219806,
},
["Chronomieren"] = {
219808,
},
["Grabstein"] = {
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
["Leysteine absorbieren"] = {
219813,
},
["Temporalkugeln"] = {
219815,
},
["Bombe mit kurzer Lunte"] = {
219817,
219997,
219999,
220000,
220001,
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
["Szepter des Sargeras"] = {
219839,
},
["A'dals Licht"] = {
219840,
},
["Irrwischbindung"] = {
219856,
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
["Teufelsfokussierkristall"] = {
219871,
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
224471,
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
["Schattenmeteor"] = {
219934,
219939,
219940,
219944,
223066,
223119,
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
["Mal von Baldrazar"] = {
219957,
219958,
},
["Explosives Mal"] = {
219959,
},
["Ressourcen gewähren"] = {
219962,
},
["Gebrochener Verstand"] = {
219963,
405631,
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
["Elende Wunde"] = {
219991,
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
["Fischnado"] = {
220008,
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
220021,
220025,
},
["Die Magie des Flugs"] = {
220023,
},
["Leyenergieentladung"] = {
220027,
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
["Leitfähige Ladung"] = {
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
["Teleport: Hof der Sterne"] = {
220052,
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
220074,
1244870,
1244888,
1246983,
1246985,
},
["Ping Boros"] = {
220077,
},
["Zauberbrechen"] = {
220081,
},
["Donnerhallen"] = {
220082,
358637,
358638,
},
["Fluch von Ursaaj"] = {
220084,
},
["Fauliges Sprühen"] = {
220089,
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
["Verrottende Nebel"] = {
220097,
220100,
220102,
220105,
},
["Emmarel Shadewarden AoE Dummy"] = {
220099,
},
["Arkanverstrahlung"] = {
220114,
},
["Rattenhengstharnisch"] = {
220123,
220124,
220218,
},
["Erzmagierin Moderas Unterstützung"] = {
220126,
},
["Knisterndes Sturmgewitter"] = {
220129,
220130,
220132,
220133,
},
["Zünder"] = {
220131,
},
["Ereignis - Dragoner salutieren"] = {
220142,
},
["Spiralschlitzen"] = {
220148,
220192,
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
293986,
300628,
},
["Fahle Flügel"] = {
220158,
},
["Massive Entladung"] = {
220162,
},
["Kreischender Sprung"] = {
220163,
220167,
},
["Verheerendes Schmettern"] = {
220168,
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
["Goldene Bananen"] = {
220181,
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
["Flokis wandelnde Flammen"] = {
220190,
},
["Kreuzschlitzen"] = {
220191,
220204,
220220,
},
["Lichtbrut beschwören"] = {
220193,
},
["Meisterhafter Plan"] = {
220195,
},
["Flokis wandelnde Flamme"] = {
220196,
},
["Arktisches Schmettern"] = {
220197,
220199,
220200,
392709,
},
["Parachute Pack Visual"] = {
220202,
},
["Nobundointeraktion"] = {
220206,
},
["Zurückspulen"] = {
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
["Rattenhengstharnische"] = {
220208,
220229,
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
225527,
},
["Teufelsschwingen"] = {
220230,
231981,
},
["Zerfledderte Flügel"] = {
220231,
},
["Astrix beschwören"] = {
220235,
},
["Junge mutierte Kriegsschildkröten"] = {
220236,
},
["Dämonischer Köder"] = {
220237,
},
["Glyphe 'Teufelsfeinde'"] = {
220240,
225528,
},
["Teufelsfeinde"] = {
220241,
},
["Glyphe 'Schattenfeinde'"] = {
220244,
225530,
},
["Schattenfeinde"] = {
220245,
},
["Krokospülung"] = {
220253,
},
["Play Scene: Cenarius Lost"] = {
220254,
},
["Fallender Regenbogen"] = {
220255,
},
["Kreischerpfeife"] = {
220260,
},
["Wichtelbindender Vertrag"] = {
220265,
},
["Vertrag der Witwenschwester"] = {
220266,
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
["Zauberstab des wilden Manas"] = {
220273,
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
["Beschützer des Lichts"] = {
220278,
},
["Glyphe 'Brandeilig'"] = {
220279,
225548,
},
["Brandeilig"] = {
220280,
},
["Jeder-gegen-Jeden-PvP"] = {
220282,
},
["Lichtschlitzer"] = {
220283,
},
["Rogue Sprint Drop Smoke Periodic"] = {
220284,
},
["Fraktionstreiber"] = {
220286,
},
["Gesichtslosen beschwören"] = {
220287,
},
["Murlocgedankenkontrolle"] = {
220292,
},
["Yalia retten"] = {
220294,
},
["Strandgut"] = {
220295,
220354,
},
["Ereignis - Segelriss redet"] = {
220296,
},
["Arkane Munition"] = {
220297,
220298,
},
["Im Sog der Schatten"] = {
220306,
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
["Teufelsenergiebarriere"] = {
220324,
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
["Bringgut"] = {
220340,
220367,
1247653,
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
["Cosmetic - Water Splash on Landing Interrupt 02 - Splash"] = {
220362,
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
277064,
356892,
356897,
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
220440,
227783,
227790,
227799,
267973,
289550,
289551,
289553,
289690,
397783,
397785,
},
["Welle des Schattens"] = {
220441,
},
["Welle der Schatten"] = {
220443,
221205,
221206,
245069,
245083,
245087,
329841,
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
274072,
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
220478,
},
["Warm Up Tiger Temple Scenario"] = {
220479,
},
["Todesstreitross der Schwarzen Klinge"] = {
220480,
},
["Destabilisierte Kugel"] = {
220481,
220482,
220498,
220500,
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
["Berührung des Okkulten"] = {
220492,
},
["Teufelswolke"] = {
220494,
220495,
231828,
231829,
},
["Happy Dragon"] = {
220496,
},
["Jorhuttam anlocken"] = {
220497,
},
["7.0 DK Order Hall Mount Dummy"] = {
220499,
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
["7.0 Paladin Order Hall Mount Dummy"] = {
220508,
},
["Bluttotemsatteldecke"] = {
220510,
220511,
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
["Gebräu beschwören"] = {
220522,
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
1237069,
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
["Verderbter Nebel"] = {
220572,
},
["Heilerblick für niedrige Gesundheit"] = {
220574,
},
["Schattenfall"] = {
220575,
220576,
220578,
261988,
261993,
261996,
262002,
1231378,
1231379,
1231521,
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
["Emanation der Winde"] = {
220584,
},
["Fauliges Geschoss"] = {
220585,
243463,
243464,
243465,
395946,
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
1297313,
1297314,
},
["Die Sterne deuten"] = {
220618,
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
220622,
277043,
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
220639,
220641,
},
["Deckung für Schneefeders Sturmangriff"] = {
220643,
},
["Verzerrendes Anima der Seelen"] = {
220645,
},
["Selbst für immer betäuben - Betäubungsemote"] = {
220649,
},
["Runen der Verdunkelung"] = {
220651,
},
["Strahlpirscher beschwören"] = {
220654,
},
["Der Haken des Knochenernters"] = {
220655,
},
["Tarnung des Todeswandlers"] = {
220658,
},
["Ping Guardian"] = {
220659,
},
["Bollwerk des Eisernen Wächters"] = {
220662,
},
["Die Sonnenblüte"] = {
220663,
},
["Schnelle Schuhe"] = {
220664,
},
["Rauchpulver"] = {
220665,
257793,
},
["Feder des Mondgeistes"] = {
220670,
},
["Mal des Lichtungswächters"] = {
220676,
},
["Eichel des Unendlichen"] = {
220679,
},
["Kalecgos' Wut"] = {
220680,
220906,
220912,
},
["Entwürfe des großen Architekten"] = {
220681,
},
["Entkräftende Messer"] = {
220682,
},
["Syriel Sichelsturz' Notizen: Rabenwächter"] = {
220683,
},
["Letzter Atem des Waldes"] = {
220684,
},
["Die Bürde des Wollomanten"] = {
220688,
},
["Entwurf der Sterne"] = {
220690,
},
["Immerflammenkristall"] = {
220691,
},
["Legende des Affenkönigs"] = {
220692,
},
["Atem der unsterblichen Schlange"] = {
220693,
},
["Die Fäuste des Sturms"] = {
220694,
},
["Verlorene Geheimnisse des Wächters"] = {
220696,
},
["Aparter Adliger"] = {
220697,
},
["Valeeras taktischer Trank"] = {
220698,
},
["Funken des gefallenen Exarchen"] = {
220699,
},
["Taoshis eiliges Elixier"] = {
220700,
},
["Herz der Verderbnis"] = {
220701,
},
["Tobendes Rasen"] = {
220702,
220725,
287510,
},
["Schriftstücke des Endes"] = {
220703,
},
["Stab der Lichtgeborenen"] = {
220705,
224310,
},
["Klaue von N'Zoth"] = {
220706,
},
["Die Chiffre des gebrochenen Knochens"] = {
220708,
},
["Foliant der außerweltlichen Gifte"] = {
220709,
},
["Verlorener Kodex der Amani"] = {
220710,
},
["Tess' bewegliches Bräu"] = {
220711,
},
["Der Kriegskolben von Shirvallah"] = {
220712,
},
["Jorachs Kampfmixtur"] = {
220714,
},
["Spule der ertränkten Königin"] = {
220715,
},
["Ritus des Scharfrichters"] = {
220718,
},
["Garonas geschicktes Gemisch"] = {
220722,
},
["Gesicht des ersten Erweckers"] = {
220724,
},
["Seite aus Aponis Tagebuch"] = {
220726,
},
["Brennender Speichel"] = {
220728,
220736,
237055,
237056,
252526,
252528,
252531,
252533,
252637,
},
["Das brennende Juwel des Sargeras"] = {
220729,
},
["Tethys' endloser Energietrank"] = {
220730,
},
["Strom'kar der Klingenbrecher"] = {
220731,
},
["Die Drachenschlächter"] = {
220732,
228132,
},
["Brennendes Blut des Weltenbrechers"] = {
220734,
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
["Schriftrolle der Teleportation: Rabenholdt"] = {
220746,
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
["Schattenspurt"] = {
220765,
220894,
},
["Versteckte Vorlage freischalten - Priester, Disziplin"] = {
220766,
},
["Teleport: Niskara"] = {
220767,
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
["Segen des Großverteidigers"] = {
220785,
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
["NSC schließt sich Eurer Gruppe an"] = {
220846,
},
["Verdächtige Kiste"] = {
220856,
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
["Überwältigende Emanation"] = {
220918,
220919,
220922,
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
["Toxisches Gift"] = {
220941,
},
["Conversation: Save Arator"] = {
220960,
},
["Conversation: Save Delas"] = {
220962,
},
["Markieren: Schurkengewölbe geplündert Quest"] = {
220965,
221763,
221765,
},
["Versteinerte Gelenke"] = {
220969,
},
["Insekt beschwören"] = {
220978,
},
["Teufelsauswurf"] = {
220979,
220983,
220984,
221122,
},
["Manaatem"] = {
220980,
},
["Runde 1, Kampf!: Hecktiefs Wächteraura"] = {
220988,
},
["Thal'kiel's Consumption SKULL TEST"] = {
220990,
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
["Straßensauschuss"] = {
221027,
},
["Instabiler Verfall"] = {
221028,
221029,
221030,
},
["Straßensau Ult"] = {
221031,
221032,
},
["Eitriger Schwarm"] = {
221033,
221034,
221035,
221036,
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
["Fäulniswelle"] = {
221059,
265668,
278789,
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
221076,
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
["Velen hält das Herz des Lichts"] = {
221152,
},
["Die Leere komprimieren"] = {
221160,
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
221174,
},
["Rect Area Fill Bug"] = {
221167,
},
["Helgarquest verfügbar"] = {
221168,
},
["Streuung"] = {
221172,
221173,
221189,
221191,
286894,
289170,
},
["Spielercharaktergruppe verlassen"] = {
221181,
},
["Temporaler Sturm"] = {
221185,
221192,
221194,
},
["Flügel schlagen"] = {
221186,
221188,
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
["Gallensprühen"] = {
221215,
221218,
452651,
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
339329,
353590,
353650,
357775,
360473,
375361,
399324,
401350,
401354,
403301,
403302,
409326,
409331,
409346,
409348,
1217907,
},
["Arcanist Rescue Kill Credit"] = {
221233,
},
["Portalsicherheitsgleiter geben"] = {
221234,
},
["Spalterschmettern"] = {
221243,
221244,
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
["Fluch der Verdammniswache"] = {
221246,
},
["Clue 02 Conversation"] = {
221252,
},
["AI Cast"] = {
221256,
251360,
277683,
281464,
286075,
291551,
292582,
292957,
298071,
310053,
311257,
311258,
311259,
315621,
315632,
317527,
319372,
329358,
334306,
341334,
343959,
344099,
},
["Jubel!"] = {
221257,
311926,
},
["Applaus!"] = {
221258,
311927,
},
["Timolain beschwören"] = {
221259,
},
["Teleport: Shal'Aran"] = {
221260,
222816,
},
["Zeitfluxus"] = {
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
["Gezeitenstoß"] = {
221287,
298356,
},
["Nach Angriff rufen"] = {
221288,
},
["Brauenergieanzeige zurücksetzen - Selbst"] = {
221291,
},
["Nachtschild"] = {
221292,
},
["Kiste schleudern"] = {
221293,
1259129,
},
["Tree FX Torrent"] = {
221294,
},
["Bollwerk von Azzinoth"] = {
221299,
221408,
221414,
},
["O'ros explodiert"] = {
221301,
},
["Mentale Konditionierung"] = {
221302,
398077,
},
["Manasturmknistern"] = {
221305,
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
221340,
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
["Vernichtende Kugel"] = {
221329,
221333,
221344,
221345,
},
["Mariella beschwören"] = {
221330,
},
["Mariella ist in der Nähe"] = {
221331,
},
["Erzmagier Vargoths arkane Intelligenz"] = {
221335,
},
["Säulenschmettern"] = {
221338,
},
["Quest annehmen: Zeit der Veränderung"] = {
221339,
},
["Der Betrüger: Questannahme"] = {
221342,
},
["Eine winzige Schutzbrille"] = {
221346,
},
["Nachtbrunnenenergie entfesseln"] = {
221347,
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
["Verseuchte Ratten beschwören"] = {
221377,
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
["Teufelsflammenexplosion"] = {
221388,
221389,
},
["Klippengängeraspekt"] = {
221392,
},
["Conversation - End of Nightmare Raid Shadow Priest"] = {
221393,
},
["Pyroklastisches Teufelssperrfeuer"] = {
221394,
230114,
},
["Giftige Häutung"] = {
221395,
},
["Hauptmann ausgewählt"] = {
221396,
222957,
},
["Ratten sprengen"] = {
221401,
},
["Rattenexplosion"] = {
221406,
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
["Vision von Odyn"] = {
221427,
},
["Bat Ping - Return"] = {
221428,
},
["Replizieren: Gabe von Mannoroth"] = {
221439,
221444,
221459,
221610,
},
["Spektraler Mörserschuss"] = {
221442,
},
["Heulender Frost"] = {
221443,
},
["Ruf des Eises"] = {
221446,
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
["Tiefenlicht"] = {
221477,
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
["Geläuterte Essenz"] = {
221486,
227013,
},
["Anrufung der Sterne"] = {
221487,
},
["Essenz der Zerstörung"] = {
221489,
},
["Hypnotisierende Seerose"] = {
221492,
},
["Ruf der Flammen"] = {
221493,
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
["Ruf der Magie"] = {
221511,
277056,
},
["Teleport: Der Netherlichttempel"] = {
221513,
},
["Niskara - Hymdall - Sprechender Kopf 01"] = {
221517,
},
["Schrei der Toten - Zufällige Truppe aufstellen"] = {
221518,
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
["Gebräu der schnellen Pfoten"] = {
221526,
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
["Gebräu des Himmelsversengers"] = {
221543,
},
["Gebräu des wagemutigen Herzens"] = {
221544,
},
["Blubberbauchgebräu"] = {
221545,
},
["Lungenfüllendes Gebräu"] = {
221547,
},
["Gebräu des Seewandlers"] = {
221548,
},
["Gebräu des federleichten Schritts"] = {
221549,
},
["Gebräu des akrobatischen Laufs"] = {
221550,
},
["Arkblitz"] = {
221552,
221554,
241290,
283097,
},
["Gabe von Mannoroth"] = {
221556,
},
["Dachsködergebräu"] = {
221558,
},
["Deckungszauber für Fassrolle"] = {
221559,
},
["Konstrukte aktivieren"] = {
221560,
221612,
},
["Ermüdende Berührung"] = {
221563,
225201,
},
["Magische Meisterschaft"] = {
221564,
},
["Summon Shadow Dagger General Bunny"] = {
221565,
},
["Detonieren: Gabe von Mannoroth"] = {
221566,
221568,
221609,
221611,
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
["Wirbelnde Teufelsklingen"] = {
221579,
},
["Smaragdring-Erfolg vollständig"] = {
221583,
},
["Herabstürzender Himmel"] = {
221584,
223567,
223568,
223597,
224689,
224694,
},
["Smaragdwinde"] = {
221585,
221631,
421024,
421027,
421097,
},
["General Trigger 2 to Shadow Dagger Bunny"] = {
221590,
},
["Waffe schwingen"] = {
221591,
221604,
221614,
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
221685,
},
["Inkantation"] = {
221628,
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
226057,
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
338002,
},
["Beruhigende Wasser"] = {
221677,
221678,
272989,
273018,
273019,
293865,
293911,
298265,
344346,
400975,
404313,
404318,
},
["Gesundheits-Stärkungszauber"] = {
221679,
},
["Fanatiker der Horde"] = {
221683,
},
["Enthusiast der Allianz"] = {
221684,
},
["Blubberbauch"] = {
221686,
393003,
393015,
},
["Arkanregen"] = {
221687,
221693,
221697,
},
["Überwältigende Detonation"] = {
221688,
},
["Blasen-Stärkungszauber"] = {
221689,
},
["Silbrige Salbe"] = {
221690,
221691,
221692,
},
["Furor des wilden Gottes"] = {
221695,
},
["Wasserschuss"] = {
221698,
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
["Aura der Lethargie"] = {
221736,
221738,
},
["Monstrosität"] = {
221737,
224831,
},
["Manablinzeln"] = {
221739,
},
["Flagge 1"] = {
221740,
},
["Richtender Blick"] = {
221742,
221743,
221745,
221747,
226912,
},
["Beleben: Gabe von Mannoroth"] = {
221746,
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
["Sturm, Erde und Feuer: Fixieren"] = {
221771,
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
["Eine Legende niederschreiben"] = {
221777,
},
["Champion: Taoshi"] = {
221778,
},
["Champion: Meister Mathias Shaw"] = {
221779,
},
["Verwüsteter Boden"] = {
221781,
},
["Unterdrücken des Kampfgefährten"] = {
221782,
228953,
},
["Blutrünstiger Instinkt"] = {
221786,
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
["Vergiftete Phiole"] = {
221797,
},
["Garona die Halborcin beschwören"] = {
221798,
},
["Einschlag der arkanen Explosion"] = {
221801,
},
["Lebensraubende Pestilenz"] = {
221805,
},
["Flagge 2"] = {
221810,
},
["Seuchenschwarm"] = {
221811,
221812,
326135,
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
["Desorientierendes Gas"] = {
221830,
221832,
221838,
},
["Überladener Schuss"] = {
221831,
221833,
},
["Zustellung"] = {
221834,
311516,
311517,
322138,
},
["Mykologie des Alptraums"] = {
221835,
},
["Leerenschatten"] = {
221836,
1271650,
1271653,
1271658,
},
["Einsamkeit"] = {
221837,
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
["Quälender Zyklon"] = {
221845,
221857,
221865,
},
["Schattenfänge"] = {
221856,
236740,
},
["Quest Return Conversation"] = {
221858,
},
["Kristalline Schatten"] = {
221862,
},
["Arkanausbruch"] = {
221864,
},
["Netherdurchquerung"] = {
221875,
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
["Läuternder Irrwisch"] = {
221903,
221992,
},
["Verwitterter Strand Bevölkerungszähler"] = {
221904,
},
["Transmutant"] = {
221906,
},
["Entfesselter Wyrmling"] = {
221907,
},
["Lauerndes Eulenkätzchen"] = {
221908,
},
["Gespräch: Paladin erscheint"] = {
221910,
},
["Heiliger Übervorzauber"] = {
221911,
},
["Teufelssengen"] = {
221912,
},
["7.0 Follower Equipment - All - Green - Order Hall Resources"] = {
221914,
},
["7.0 Follower Equipment - All - Blue - Order Hall Resources"] = {
221915,
},
["7.0 Follower Equipment - All - Purple - Order Hall Resources"] = {
221916,
},
["7.0 Follower Equipment - All - Green - World Quest Gold"] = {
221917,
},
["7.0 Follower Equipment - All - Blue - World Quest Gold"] = {
221918,
},
["7.0 Follower Equipment - All - Purple - World Quest Gold"] = {
221919,
},
["7.0 Follower Equipment - All - Green - Mission Duration"] = {
221920,
},
["7.0 Follower Equipment - All - Blue - Mission Duration"] = {
221921,
},
["7.0 Follower Equipment - All - Purple - Mission Duration"] = {
221922,
},
["7.0 Follower Equipment - All - Green - Success Chance"] = {
221923,
},
["7.0 Follower Equipment - All - Blue - Success Chance"] = {
221924,
},
["7.0 Follower Equipment - All - Purple - Success Chance"] = {
221925,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources World Quest Gold"] = {
221926,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources Mission Duration"] = {
221927,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources Success Chance"] = {
221928,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Order Hall Resources"] = {
221929,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Mission Duration"] = {
221930,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Success Chance"] = {
221931,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration Order Hall Resources"] = {
221932,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration World Quest Gold"] = {
221933,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration Success Chance"] = {
221934,
},
["7.0 Follower Equipment - All - Legendary - Success Chance Order Hall Resources"] = {
221935,
},
["7.0 Follower Equipment - All - Legendary - Success Chance World Quest Gold"] = {
221936,
},
["7.0 Follower Equipment - All - Legendary - Success Chance Mission Duration"] = {
221937,
},
["7.0 Follower Equipment - Rogue - Green - Troop Affinity A"] = {
221938,
},
["7.0 Follower Equipment - Rogue - Purple - Troop Affinity A"] = {
221939,
},
["7.0 Follower Equipment - Rogue - Blue - Troop Affinity B"] = {
221940,
},
["7.0 Follower Equipment - Rogue - Purple - Troop Affinity B"] = {
221941,
},
["7.0 Follower Equipment - Demon Hunter - Green - Troop Affinity A"] = {
221942,
},
["7.0 Follower Equipment - Demon Hunter - Purple - Troop Affinity A"] = {
221943,
},
["7.0 Follower Equipment - Demon Hunter - Blue - Troop Affinity B"] = {
221944,
},
["7.0 Follower Equipment - Demon Hunter - Purple - Troop Affinity B"] = {
221945,
},
["7.0 Follower Equipment - Shaman - Green - Troop Affinity A"] = {
221946,
},
["7.0 Follower Equipment - Shaman - Purple - Troop Affinity A"] = {
221947,
},
["7.0 Follower Equipment - Shaman - Blue - Troop Affinity B"] = {
221948,
},
["7.0 Follower Equipment - Shaman - Purple - Troop Affinity B"] = {
221949,
},
["7.0 Follower Equipment - Mage - Green - Troop Affinity A"] = {
221950,
},
["7.0 Follower Equipment - Mage - Purple - Troop Affinity A"] = {
221951,
},
["7.0 Follower Equipment - Mage - Blue - Troop Affinity B"] = {
221952,
},
["7.0 Follower Equipment - Mage - Purple - Troop Affinity B"] = {
221953,
},
["7.0 Follower Equipment - Hunter - Green - Troop Affinity A"] = {
221954,
},
["7.0 Follower Equipment - Hunter - Purple - Troop Affinity A"] = {
221955,
},
["7.0 Follower Equipment - Hunter - Blue - Troop Affinity B"] = {
221956,
},
["7.0 Follower Equipment - Hunter - Purple - Troop Affinity B"] = {
221957,
},
["7.0 Follower Equipment - Warrior - Green - Troop Affinity A"] = {
221958,
},
["7.0 Follower Equipment - Warrior - Purple - Troop Affinity A"] = {
221959,
},
["7.0 Follower Equipment - Warrior - Blue - Troop Affinity B"] = {
221960,
},
["Rechtschaffenes Morgenlicht"] = {
222268,
},
["7.0 Follower Equipment - Warrior - Purple - Troop Affinity B"] = {
221961,
},
["7.0 Follower Equipment - Warlock - Green - Troop Affinity A"] = {
221962,
},
["7.0 Follower Equipment - Warlock - Purple - Troop Affinity A"] = {
221963,
},
["7.0 Follower Equipment - Warlock - Blue - Troop Affinity B"] = {
221964,
},
["7.0 Follower Equipment - Warlock - Purple - Troop Affinity B"] = {
221965,
},
["7.0 Follower Equipment - Monk - Green - Troop Affinity A"] = {
221966,
},
["7.0 Follower Equipment - Monk - Purple - Troop Affinity A"] = {
221968,
},
["7.0 Follower Equipment - Monk - Blue - Troop Affinity B"] = {
221969,
},
["7.0 Follower Equipment - Monk - Purple - Troop Affinity B"] = {
221970,
},
["7.0 Follower Equipment - Druid - Green - Troop Affinity A"] = {
221971,
},
["7.0 Follower Equipment - Druid - Purple - Troop Affinity A"] = {
221972,
},
["7.0 Follower Equipment - Druid - Blue - Troop Affinity B"] = {
221973,
},
["7.0 Follower Equipment - Druid - Purple - Troop Affinity B"] = {
221974,
},
["7.0 Follower Equipment - Paladin - Green - Troop Affinity A"] = {
221975,
},
["7.0 Follower Equipment - Paladin - Purple - Troop Affinity A"] = {
221976,
},
["7.0 Follower Equipment - Paladin - Blue - Troop Affinity B"] = {
221977,
},
["7.0 Follower Equipment - Paladin - Purple - Troop Affinity B"] = {
221978,
},
["7.0 Follower Equipment - Priest - Green - Troop Affinity A"] = {
221979,
},
["7.0 Follower Equipment - Priest - Purple - Troop Affinity A"] = {
221981,
},
["7.0 Follower Equipment - Priest - Blue - Troop Affinity B"] = {
221982,
},
["7.0 Follower Equipment - Priest - Purple - Troop Affinity B"] = {
221983,
},
["7.0 Follower Equipment - Death Knight - Green - Troop Affinity A"] = {
221984,
},
["7.0 Follower Equipment - Death Knight - Purple - Troop Affinity A"] = {
221985,
},
["7.0 Follower Equipment - Death Knight - Blue - Troop Affinity B"] = {
221986,
},
["7.0 Follower Equipment - Death Knight - Purple - Troop Affinity B"] = {
221987,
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
222003,
222007,
222009,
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
["Das Geschenk des Propheten"] = {
222014,
222137,
233796,
},
["Alptraumhaftes Sekret"] = {
222015,
222023,
222025,
222027,
},
["Infusion der Natur"] = {
222020,
397356,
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
["Höllische Klinge"] = {
222078,
},
["Sol"] = {
222081,
},
["Hasserfüllte Zurechtweisung"] = {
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
["Spielercharakter prügelt sich"] = {
222097,
},
["Saat der Flamme"] = {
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
["Unterwasseratmungs-Stärkungszauber"] = {
222105,
},
["Wasserwandel-Stärkungszauber"] = {
222106,
},
["Auflodernde Flamme"] = {
222108,
222111,
},
["Blitz des Himmels"] = {
222109,
225992,
},
["Kräftigende Pollen"] = {
222114,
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
["Zersetzendes Maul"] = {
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
["Massengedankenschlag"] = {
222145,
249260,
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
222167,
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
["Leygewobenes Bollwerk"] = {
222174,
222176,
},
["Tod aus den Schatten"] = {
222177,
},
["Silberne Hand Animationsersatz-Set"] = {
222181,
},
["Drachenbombe"] = {
222185,
222404,
},
["Wichtellegion rufen"] = {
222186,
222188,
222195,
},
["Flüchtiges Sekret"] = {
222187,
222191,
222194,
222197,
},
["Atemraubende Wolke"] = {
222189,
222190,
222193,
},
["Dorn"] = {
222198,
222199,
222213,
222217,
1296120,
1296145,
1296146,
1296152,
1296153,
1296154,
1296156,
1296157,
1296159,
1296176,
1296177,
1296178,
1296179,
},
["Begnadigung des Geistheilers"] = {
222201,
},
["Prestigeträchtiger Bronzerenner"] = {
222202,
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
222317,
},
["Spiel mit Streichhölzern"] = {
222206,
},
["Im Bossraum"] = {
222210,
},
["Klingenstürmer regelmäßige Überprüfung"] = {
222214,
},
["Fallenrunenbenommenheit"] = {
222218,
},
["Eintreffen der Vrykul"] = {
222220,
},
["Hargals Einschlag"] = {
222221,
},
["Lodernder Atem"] = {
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
["Befruchten"] = {
222225,
222433,
223104,
},
["Ausstoßen"] = {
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
["Klar Schiff machen"] = {
222228,
222232,
},
["Giftiger Eifer"] = {
222231,
},
["Teufelsvernichter erschaffen"] = {
222234,
},
["Prestigeträchtiger Königsrenner"] = {
222236,
},
["Prestigeträchtiger Waldrenner"] = {
222237,
},
["Prestigeträchtiger Elfenbeinrenner"] = {
222238,
},
["Prestigeträchtiger Azurrenner"] = {
222240,
},
["Prestigeträchtiger Mitternachtsrenner"] = {
222241,
},
["Eissplitterfäuste"] = {
222243,
222244,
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
["Sturmbringer"] = {
222251,
},
["Die Invasion von Niskara: Schritt 07 - Kil'jaeden verschwinden lassen"] = {
222254,
},
["Raketenfischen-Credit"] = {
222261,
},
["Grimmige Entschlossenheit"] = {
222267,
222278,
},
["Führung des Mahlstroms"] = {
222269,
},
["Sylvanwandler"] = {
222270,
},
["Rachsüchtigkeit"] = {
222271,
227747,
},
["Stille Präsenz"] = {
222272,
222294,
},
["Subtiler Vorteil"] = {
222273,
},
["Gänzlich verschlungen"] = {
222274,
222302,
},
["Segen"] = {
222275,
227727,
227728,
287643,
333946,
340421,
455059,
},
["Rücksichtslose Zauberei"] = {
222276,
},
["Morgenlicht"] = {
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
["Besudeltes Speien"] = {
222279,
222280,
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
["Hargals Axt des Klingensturms"] = {
222331,
},
["Axt verschwinden lassen"] = {
222332,
},
["Uralter Manakristall"] = {
222333,
233126,
},
["Uralte Manafragmente"] = {
222334,
},
["Uraltes Manajuwel"] = {
222335,
222336,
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
["Kleidertruhe: Festliche Wegwerfkleidung"] = {
222367,
},
["Set: Die Wut der Erde"] = {
222369,
},
["Gift sammeln"] = {
222371,
222375,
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
["Made"] = {
222382,
222406,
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
222394,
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
["Machtwort: Aegis"] = {
222403,
},
["Ungeschriebene Legende"] = {
222408,
},
["Aluneth Dalaranflüstern Vierstundentimer"] = {
222412,
},
["Solarblitz"] = {
222419,
},
["KI-Zauber - Starren"] = {
222420,
},
["In Panik!"] = {
222421,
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
["Von Trollen umstellt!"] = {
222422,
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
["Glutschwinges Blick"] = {
222446,
222447,
222448,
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
["Zersetzendes Speien"] = {
222473,
222474,
387012,
391800,
394620,
394622,
1218066,
1218067,
},
["Zutreten"] = {
222476,
223396,
255996,
256624,
257056,
},
["Rachsüchtiges Klagen"] = {
222477,
344776,
345559,
},
["Seebeben"] = {
222482,
222483,
},
["Besudelndes Schlitzen"] = {
222484,
277035,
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
222508,
222510,
222511,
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
["Verbündete der Natur"] = {
222512,
},
["Ausfließende Augen"] = {
222513,
222515,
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
["Atem des geläuterten Drachen"] = {
222520,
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
222528,
222530,
},
["Entkräftende Explosion"] = {
222526,
222527,
},
["Erholungsteleportation von Il'gynoth"] = {
222531,
},
["Klassenprüfer"] = {
222534,
222613,
},
["Verderbtes Verhör"] = {
222535,
},
["7.0 - Class Hall - Monk - Troop Unlock - Ox Initiate - Destroy Item Creator"] = {
222539,
},
["Teufelskondensator"] = {
222540,
222544,
222554,
223006,
},
["Teufelsverderber"] = {
222541,
223005,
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
["7.0 - Class Hall - Rogue - Troop Unlock - Lonika Stillblade - Destroy Item Creator"] = {
222551,
},
["Geschenk des Teufelsverderbers"] = {
222552,
},
["7.0 - Class Hall - Demon Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
222553,
},
["7.0 - Class Hall - Shaman - Troop Unlock - Elementals - Destroy Item Creator"] = {
222555,
},
["7.0 - Class Hall - Shaman - Tech Tree Unlock - Destroy Item Creator"] = {
222556,
227784,
},
["7.0 - Class Hall - Mage - Troop Unlock - Archmage Omniara - Destroy Item Creator"] = {
222557,
},
["7.0 - Class Hall - Mage - Tech Tree Unlock - Destroy Item Creator"] = {
222558,
},
["7.0 - Class Hall - Hunter - Troop Unlock - Troop A - Destroy Item Creator"] = {
222559,
},
["7.0 - Class Hall - Warrior - Troop Unlock - Troop A - Destroy Item Creator"] = {
222560,
},
["7.0 - Class Hall - Warrior - Tech Tree Unlock - Destroy Item Creator"] = {
222561,
},
["7.0 - Class Hall - Druid - Troop Unlock - Troop A - Destroy Item Creator"] = {
222562,
},
["7.0 - Class Hall - Druid - Tech Tree Unlock - Destroy Item Creator"] = {
222563,
},
["7.0 - Class Hall - Paladin - Troop Unlock - Troop A - Destroy Item Creator"] = {
222564,
},
["7.0 - Class Hall - Paladin - Tech Tree Unlock - Destroy Item Creator"] = {
222565,
},
["7.0 - Class Hall - Priest - Troop Unlock - Troop A - Destroy Item Creator"] = {
222566,
},
["7.0 - Class Hall - Priest - Tech Tree Unlock - Destroy Item Creator"] = {
222567,
},
["7.0 - Class Hall - Death Knight - Troop Unlock - Troop A - Destroy Item Creator"] = {
222568,
},
["7.0 - Class Hall - Death Knight - Tech Tree Unlock - Destroy Item Creator"] = {
222569,
},
["7.0 - Class Hall - Tech Tree - Paladin - WQ Nuke"] = {
222574,
},
["7.0 - Class Hall - Priest - Tech Tree - Prayer of Fortitude"] = {
222577,
},
["Segen des Ordens"] = {
222578,
},
["7.0 - Class Hall - Tech Tree - Warrior  - WQ Nuke"] = {
222579,
},
["7.0 - Class Hall - Tech Tree - Demon Hunter  - WQ Nuke"] = {
222580,
},
["Teufelsdurchbohrt"] = {
222581,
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
222593,
222595,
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
["Sturmgeschmiedetes Vrykulhorn"] = {
222630,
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
222641,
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
["Thal'kiel Main Area Talk Buff"] = {
222649,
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
["Explodierendes Fass"] = {
222667,
},
["Zeitüberschreitung des Kampfes"] = {
222668,
222669,
},
["Optische Verderbnis"] = {
222671,
222672,
222673,
222674,
222675,
},
["Irrwisch verlassen"] = {
222680,
},
["Barschauslöser"] = {
222684,
},
["Schattenverbindung"] = {
222685,
432847,
},
["Dalaranruhestein"] = {
222695,
450410,
1245828,
},
["Tur Wutpranke"] = {
222696,
222697,
222752,
222762,
222763,
},
["In das Gjallarhorn stoßen"] = {
222701,
},
["Vergiftete Träume"] = {
222705,
222706,
222711,
222715,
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
["Sperrfeuer des Schreckens"] = {
222716,
},
["Xavius-Intro"] = {
222726,
},
["Den Netherlichttempel betreten"] = {
222727,
},
["Baum wachsen lassen"] = {
222728,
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
222769,
222770,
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
222778,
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
["Giftige Tinktur"] = {
222781,
222784,
},
["Set: Malorne"] = {
222792,
},
["Quälendes Starren"] = {
222793,
222824,
329376,
329377,
},
["Schreckensriposte"] = {
222794,
},
["Conversation - Azsuna Felguard"] = {
222800,
},
["Komm und schneck sie dir"] = {
222801,
222898,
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
222851,
222854,
},
["Segen des Manasuchers"] = {
222852,
222855,
},
["Segen des Blutjägers"] = {
222853,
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
222895,
227615,
227621,
228249,
228958,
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
["Schwefelklinge"] = {
222906,
},
["Narzissas Spiegel"] = {
222907,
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
222912,
242845,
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
222935,
222936,
},
["Strahlender Alptraum"] = {
222932,
222934,
},
["Hodirs Blitzeis"] = {
222933,
},
["Ein Szenenwechsel"] = {
222937,
},
["100 uraltes Mana"] = {
222942,
},
["300 uraltes Mana"] = {
222945,
},
["150 uraltes Mana"] = {
222947,
},
["Hauptmann sichtbar machen"] = {
222949,
},
["200 uraltes Mana"] = {
222950,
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
["Teleport: Kammer von Eyir"] = {
222967,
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
222978,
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
["Triumph des Lichts"] = {
222992,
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
223011,
223017,
226976,
248157,
248158,
276316,
276317,
},
["Tiefenbewohner"] = {
223018,
},
["Seltsames Wachstum rufen"] = {
223019,
},
["Im Schutz der Dunkelheit: Quest annehmen"] = {
223025,
},
["Hungernde Klaue"] = {
223027,
},
["Pestilenzauslöser"] = {
223032,
},
["Chaoskugeln beschwören"] = {
223034,
},
["Der Betrüger: Die Alte Kaserne - Unteilbare persönliche Phase"] = {
223035,
},
["Ausbrechender Schrecken"] = {
223038,
},
["Spielercharaktere betreten die Mondlichtung"] = {
223040,
},
["Arkanes Überbleibsel von Falanaar"] = {
223041,
241232,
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
["Lichtbrechender Schlag"] = {
223047,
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
["Flussbestienkalb"] = {
223110,
},
["Leeren-Bunny"] = {
223113,
},
["Lasst die Hunde los"] = {
223115,
223116,
223118,
},
["Endgültige Ermattung"] = {
223121,
},
["Lichtüberladung"] = {
223126,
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
["Prismatisches Schmuckstück"] = {
223143,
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
["Gabe von Argus"] = {
223163,
223164,
223165,
223173,
},
["Mit Licht überladen"] = {
223166,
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
["Suramarportal 01"] = {
223209,
223229,
},
["Bepflanzter Erdhaufen 1 - Trackingaura"] = {
223211,
},
["Bepflanzter Erdhaufen 2 - Trackingaura"] = {
223212,
},
["Zum Riss teleportieren"] = {
223216,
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
["Chaotische Sphären der Natur beschwören"] = {
223219,
},
["7.0 - Class Hall - Warrior - Loyalty of the Valarjar Troop Grant"] = {
223224,
},
["Set: Rüstung der Gerechtigkeit"] = {
223231,
},
["Set: Rüstung des Richturteils"] = {
223238,
},
["Suramarportal 02"] = {
223245,
223257,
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
["Krabbenmesser"] = {
223303,
},
["Knochen suchen"] = {
223305,
},
["Zuversicht verleihen"] = {
223306,
343618,
},
["Sengendes Fleisch"] = {
223307,
223308,
},
["Meteorspalten"] = {
223312,
359812,
360378,
},
["Suramarportal 03"] = {
223313,
223314,
},
["Auftritt der Illidari: Die Shivarra - Sevis Leuchtflamme opfern 03"] = {
223315,
},
["Haugut"] = {
223317,
},
["Seil des Hundemeisters"] = {
223318,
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
["Feuerfledermausjunges"] = {
223339,
},
["Frucht verzehren Dummy"] = {
223340,
},
["Boshaftes gilnearisches Kriegsross"] = {
223341,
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
["Boshaftes Kriegstrike"] = {
223354,
},
["Schleimige Galle"] = {
223355,
223357,
223361,
223364,
},
["Khadgars Signalgeber beschwören"] = {
223356,
},
["Corgnelius"] = {
223359,
},
["Boshafter Kriegsschreiter"] = {
223363,
},
["Erunaks Blase nach Vashj'ir beschwören"] = {
223369,
},
["Teleportlinsenverwandlung"] = {
223370,
},
["Netheraffinität"] = {
223371,
223372,
},
["Schmecktgut"] = {
223373,
223374,
223391,
223401,
223403,
223404,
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
223381,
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
["Chaotische Natur"] = {
223386,
223387,
223389,
},
["Lampe entzünden"] = {
223388,
},
["Schreckenszornsalve"] = {
223392,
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
["Lagan"] = {
223409,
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
420128,
428130,
},
["Blutspur"] = {
223426,
223520,
1284567,
},
["Lodernder Sprung"] = {
223433,
223435,
1298300,
1298301,
1298302,
},
["Set: Gewänder der Prophezeiung"] = {
223436,
},
["Zusammenbruch der Nacht"] = {
223437,
},
["Zu viel gefeiert"] = {
223439,
},
["Verschmutzen"] = {
223441,
},
["Mobilen telemantischen Signalgeber zurückgeben"] = {
223444,
},
["Selbstgebastelte Festmaske"] = {
223446,
},
["Kern der Verderbtheit"] = {
223447,
223513,
223514,
223515,
223516,
223517,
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
["Tragender Wind"] = {
223488,
},
["Totem des tragenden Windes"] = {
223491,
223493,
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
["Kriegsharnisch der Himmelshörner"] = {
223497,
},
["Kriegsharnisch der Flussmähnen"] = {
223498,
},
["Kriegsharnisch der Bluttotems"] = {
223499,
},
["Kriegsharnisch des Hochbergstamms"] = {
223500,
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
223594,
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
["Welle der Verderbtheit"] = {
223521,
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
223549,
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
302003,
},
["Torch TEST"] = {
223566,
},
["Fläschchen Arkflamme herbeibeschwören"] = {
223570,
},
["Geisterbeeren"] = {
223573,
},
["Boshafter Kriegselekk"] = {
223578,
279150,
279155,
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
["Mystische Böe"] = {
223585,
223588,
},
["Finsterregen"] = {
223589,
223590,
223596,
},
["Sonnenfrucht"] = {
223595,
},
["Manastränge"] = {
223598,
},
["Verdorrte Präsenz"] = {
223599,
223632,
},
["Traumbeeren"] = {
223602,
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
["Nachtverschobene Blitze"] = {
223623,
223624,
223627,
223628,
223634,
223646,
223708,
},
["Legionsschild"] = {
223626,
227142,
},
["Arkanes Konstrukt, Spawn-Effekt"] = {
223629,
},
["Hypnotisierende Seerose werfen"] = {
223631,
},
["Schleimiger Schlag"] = {
223633,
},
["Lichtgebundenes Objekt schmettern, visuell"] = {
223638,
},
["Taschenteufelskondensator"] = {
223639,
},
["Teufelsklumpen"] = {
223640,
223642,
223644,
223645,
},
["Geisterhafter Energiestoß"] = {
223647,
223650,
},
["Hetzender Schleim"] = {
223655,
223668,
223671,
223674,
234585,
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
["Elegante Ermittlerbrille"] = {
223665,
},
["Dornenstiel"] = {
223667,
},
["Blüte von G'Hanir"] = {
223670,
},
["Zauber umkehren: Aufdecken"] = {
223672,
},
["Perfekte Traumhainblüte"] = {
223676,
},
["75 uraltes Mana"] = {
223677,
},
["Eine Sternschnuppe"] = {
223679,
223694,
},
["'Heiliger Zorn' abbrechen"] = {
223683,
},
["Arkanleiste abbrechen"] = {
223684,
},
["Nachtstabile Energie"] = {
223685,
223686,
223688,
223689,
},
["Plötzlicher Wahnsinn"] = {
223687,
},
["Eine Sternschnuppe für Dan"] = {
223690,
},
["Wahrhaftiges Chaos"] = {
223693,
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
223712,
223714,
223716,
223718,
},
["Set: Schlachtrüstung des Schreckenspanzers"] = {
223711,
},
["Mehr... MEHR, MEHR, MEHR!"] = {
223715,
223723,
223725,
223737,
},
["Set: Rüstung des Feldherren"] = {
223717,
},
["Kosmetischer Todeszustand"] = {
223721,
},
["Sonnenblütenpollen"] = {
223722,
},
["Grollendes Brüllen"] = {
223730,
1283721,
},
["Astschmettern"] = {
223731,
},
["Ast eines Urtums"] = {
223733,
},
["Kosmetisch - Trägt Korb 1"] = {
223738,
},
["Set: Rüstung des Zerstörers"] = {
223739,
},
["Schaden erhöhen"] = {
223740,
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
["Wappen des Heldentums"] = {
223753,
223756,
},
["Wappen des Blutbads"] = {
223754,
223757,
},
["Wappen der Verwüstung"] = {
223755,
223758,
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
235918,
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
223805,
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
["Mechanischer Holzextraktor"] = {
223814,
},
["Göttliche Bestimmung"] = {
223817,
223819,
408458,
408459,
},
["Fuchs beruhigen"] = {
223825,
},
["Ast des Arcan'dor"] = {
223826,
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
["Nach Karazhan teleportieren"] = {
223838,
},
["Tierfelsen"] = {
223839,
},
["Verlockendes Toxin"] = {
223843,
223873,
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
["Zauberfeuergeschosse"] = {
223866,
223869,
},
["Pirscher beschwören kosmetische Aura"] = {
223870,
},
["Assassinen rufen"] = {
223874,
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
["Verzerrte Nova"] = {
223923,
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
["Lieder der Horde"] = {
223937,
223940,
},
["Lieder der Allianz"] = {
223938,
223941,
},
["Düstermund hält das Herz des Lichts"] = {
223942,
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
307240,
311849,
},
["Entfesseltes Vitriol"] = {
223957,
},
["7.0 Follower Equipment - All - Blue - Short Duration"] = {
223959,
},
["7.0 Follower Equipment - All - Green - Short Duration"] = {
223960,
},
["7.0 Follower Equipment - All - Purple - Short Duration"] = {
223961,
},
["Flug nach Acherus"] = {
223962,
},
["Verderbende Dunkelheit"] = {
223965,
223966,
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
["7.0 Follower Equipment - All - Green - Long Duration"] = {
223978,
},
["7.0 Follower Equipment - All - Blue - Long Duration"] = {
223979,
},
["7.0 Follower Equipment - All - Purple - Long Duration"] = {
223980,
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
["Besudelte Verstärkung"] = {
224001,
284307,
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
345598,
345989,
346028,
347949,
348350,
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
["7.0 - Class Hall - Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
224034,
},
["7.0 - Class Hall - Warlock - Tech Tree Unlock - Destroy Item Creator"] = {
224038,
},
["Ultradunkler Strahl"] = {
224039,
224040,
},
["Teufelsfäuste"] = {
224041,
224042,
},
["Ovin freigeschaltet"] = {
224045,
225696,
},
["Flammenwirker Ovin erschaffen Stärkungszauber Auslöser"] = {
224046,
},
["Furor des Flammenwirkers"] = {
224047,
},
["Saugende Leere"] = {
224049,
224053,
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
["Explosion des Blutes"] = {
224056,
},
["Teufelssaurierstampede"] = {
224059,
224060,
224061,
},
["Leichnam plündern"] = {
224063,
},
["Welle des Blutes"] = {
224067,
224069,
224070,
249259,
249263,
249264,
},
["Tapferkeit des Weltenbrechers"] = {
224068,
},
["Kerzenlicht"] = {
224071,
441994,
449487,
464059,
1266684,
},
["Teufelssaurierbiss"] = {
224073,
224074,
},
["Schockhalsband für Teufelssaurier"] = {
224076,
224078,
},
["Ungeziefer vernichten"] = {
224083,
},
["Ungeziefer exterminieren"] = {
224084,
},
["Geist zermürben"] = {
224087,
224088,
},
["Narkolepsie"] = {
224091,
249257,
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
["Mal der Hirschkuh"] = {
224123,
},
["Umsorgen, kosmetisch"] = {
224124,
},
["Eisige Schneide"] = {
224126,
247240,
},
["Knisternde Woge"] = {
224127,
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
["Nachtbrunnenarkanum"] = {
224146,
224147,
},
["Jacins List"] = {
224148,
224149,
},
["Schwur des Verräters"] = {
224150,
224151,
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
224164,
224165,
224167,
},
["Sänfte anpingen"] = {
224168,
},
["Infusion des Meisterjägers"] = {
224169,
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
["Stellares Zerschmettern"] = {
224181,
224194,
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
["Leyzerschmettern"] = {
224199,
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
["Bogenzerschmettern"] = {
224205,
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
["Schicksal entscheiden"] = {
224229,
},
["Talfurions Wirken"] = {
224231,
},
["Unter einem schlechten Stern"] = {
224234,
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
["Arkbrunnen"] = {
224246,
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
["Langsame Heilung"] = {
224267,
},
["Leerensaat"] = {
224268,
224269,
276297,
},
["Erhabener"] = {
224270,
224271,
224272,
},
["Teleport: Mondtiegel"] = {
224273,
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
["Owens Test"] = {
224300,
},
["Sonnenblüte"] = {
224301,
},
["Push Item - Pestilential Hide of Nythendra"] = {
224308,
},
["Unvollendetes Totem"] = {
224309,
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
["Inständigkeit"] = {
224346,
224347,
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
398160,
398163,
398164,
398165,
398166,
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
["Chronosstrahl"] = {
224359,
224366,
224383,
},
["Unglaublich instabile Verwandlung"] = {
224362,
},
["PvE-Vorlage vorladen, persönliche Phase"] = {
224367,
},
["Persönliche Phase der PvE-Vorlage sofort verschwinden lassen"] = {
224368,
},
["Leuchtender Blitz"] = {
224378,
},
["Verzauberte Begräbnisurne"] = {
224379,
},
["Kyrtos' Forschungsnotizen"] = {
224380,
},
["Unbeständiger Leylinienkristall"] = {
224381,
},
["Endlosstein"] = {
224382,
},
["Dienerfähigkeit, Manie, Ausruf 01"] = {
224386,
},
["Aura der flimmernden Hitze"] = {
224388,
224389,
},
["Arkbombe"] = {
224390,
224394,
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
["Plüschelekksouvenir"] = {
224397,
},
["Elekk nehmen"] = {
224398,
},
["Gespräch: TEST"] = {
224400,
},
["Plüschraptorsouvenir"] = {
224401,
},
["Raptor nehmen"] = {
224402,
},
["Hofschreiber"] = {
224403,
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
["Teufelssaurierimbiss"] = {
224412,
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
["Arkexplosion"] = {
224436,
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
224447,
255725,
},
["Giftspeien"] = {
224464,
224465,
},
["Energieaura"] = {
224470,
},
["Energieaurazustand 02"] = {
224472,
},
["Gifthaut"] = {
224481,
},
["Wunden umkehren"] = {
224488,
},
["Traditionsgebräu der Feuersteinläufer"] = {
224489,
},
["Verzerrte Explosion"] = {
224515,
272344,
329379,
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
["1 uraltes Mana"] = {
224531,
224533,
},
["3 uraltes Mana"] = {
224534,
},
["5 uraltes Mana"] = {
224535,
},
["Alptraumpeitscher"] = {
224536,
},
["Waffen erschaffen"] = {
224540,
},
["Eiserne Verteidiger anpingen"] = {
224545,
},
["Worgen Conversation"] = {
224546,
},
["Zevrims Hunger"] = {
224550,
},
["Eiskalter Teich"] = {
224558,
224559,
},
["Himmelsbrandmal"] = {
224560,
224561,
},
["Manawyrm ermächtigen"] = {
224562,
},
["Flammenumwundene Waffe"] = {
224567,
224569,
260062,
260064,
},
["Massenunterdrückung"] = {
224568,
},
["Erhitzung"] = {
224586,
224588,
346513,
408673,
408674,
},
["Erhitzungswarnung"] = {
224592,
},
["Dämonischer Spurt"] = {
224596,
224600,
},
["Kriegsgleve L"] = {
224622,
224623,
},
["Himmelskrachen"] = {
224632,
224638,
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
224656,
232897,
233733,
233753,
384657,
},
["Ruf der Brut"] = {
224659,
224661,
225227,
438877,
438879,
438883,
},
["Toxin des boshaften Spinnlings"] = {
224662,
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
["Kondensierte Teufelsenergie"] = {
224679,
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
["Lavabrunnen"] = {
224702,
},
["Rasches Urteil"] = {
224704,
},
["Strandgut schleudern"] = {
224707,
224708,
224709,
},
["Lavabrunnenfontäne"] = {
224710,
},
["Dummy Ailen Ping"] = {
224714,
},
["Heiße Bilanz"] = {
224716,
},
["Phantomscharfrichter"] = {
224725,
224727,
224728,
},
["Zeitentzug"] = {
224731,
},
["Kavallerieangriff"] = {
224732,
},
["Teufelsflammenklingen"] = {
224734,
},
["Verzaubern: Wind"] = {
224739,
},
["Verzaubern: Flammen"] = {
224741,
},
["Credit: Bestechung von Arluin/Mana verbraucht 2"] = {
224742,
},
["Analysieren"] = {
224743,
261376,
261377,
273257,
329904,
370874,
1288474,
},
["Lebende Geschäftsbücher"] = {
224745,
224746,
},
["Knochen reißen"] = {
224751,
224752,
},
["Das Meer!"] = {
224753,
},
["Raubvogel"] = {
224764,
224765,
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
["+15 Angelfertigkeit"] = {
224781,
},
["Dunkler Schuss"] = {
224782,
},
["Kalecgos geht"] = {
224784,
},
["Daglopritt visuell"] = {
224785,
},
["Alptraumtreant"] = {
224786,
},
["Aura: Abklingzeit Verhört"] = {
224789,
},
["Buchband der Wahrheit"] = {
224791,
},
["Arkanes Leuchten"] = {
224792,
},
["Stasis des Herz des Lichts"] = {
224793,
224802,
},
["Schlickspur"] = {
224794,
224798,
224799,
},
["Astralschlag"] = {
224795,
},
["Himmelskalb, passiv"] = {
224796,
},
["Himmelskalb, regelmäßig"] = {
224797,
},
["Astralatem"] = {
224801,
374361,
387401,
454361,
},
["Himmelskalb, visuell"] = {
224808,
},
["Für die Horde!"] = {
224811,
251500,
261586,
264299,
289061,
425747,
472305,
},
["Haufen von Knochen und anderen Resten - Monstrosität bauen"] = {
224813,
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
["Pestexplosion"] = {
224823,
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
["Portal: Halle des Wächters (Teleport)"] = {
224836,
},
["Makelloser Protoschuppengurt"] = {
224837,
224852,
},
["Den Sturm rufen"] = {
224839,
224842,
224846,
224847,
224848,
224856,
224857,
224858,
224859,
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
224884,
224887,
224892,
},
["Elementarraptorverwandlung"] = {
224854,
428470,
},
["Schattenhafter Geistererscheinungszustand, blau"] = {
224864,
264067,
},
["Teleport: Dalaran - Verheerte Inseln"] = {
224869,
},
["Portal: Dalaran - Verheerte Inseln"] = {
224871,
224873,
},
["Glanz des Lichts"] = {
224874,
},
["Credit - Essenz des Scharfrichters"] = {
224875,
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
["Überwältigende Brillanz"] = {
224882,
},
["Arkanes Kanalisierungsgeschoss"] = {
224885,
},
["Trol'kalars Macht"] = {
224886,
},
["Trol'kalars Spalten"] = {
224888,
},
["Aus Un'Goro teleportieren"] = {
224889,
225589,
},
["Teufelsgefängnis zerschmettern"] = {
224890,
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
224913,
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
["Schlimmer Alptraum"] = {
224937,
},
["Furchtbarste Ängste"] = {
224938,
},
["Alptraum werden"] = {
224939,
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
224974,
224975,
224976,
224978,
},
["Gleven"] = {
224980,
225197,
226365,
289465,
},
["Teufelsstarren"] = {
224982,
224984,
239201,
248486,
248542,
},
["Echo von Falanaar"] = {
224986,
224987,
224989,
},
["Projektion eines zukünftigen Fal'dorei"] = {
224992,
},
["Warteschlange für das Szenario im Arkus"] = {
224994,
},
["Dunkle Unterdrückung"] = {
224995,
},
["Szene Phase 3 abgeschlossen"] = {
224996,
},
["Szene Phase 3"] = {
224998,
},
["Iridis Verstärkung"] = {
224999,
},
["Spinnenwurf"] = {
225000,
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
["Brennende Energie"] = {
225019,
},
["Aegwynns Kristalle der Bindung"] = {
225020,
225027,
225028,
225030,
},
["Seht, was Ihr wollt"] = {
225021,
},
["Insekten schocken"] = {
225022,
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
["Lebender Panzer"] = {
225033,
},
["Beschwörung aufrechterhalten: Iadreth"] = {
225034,
},
["Aegisjalmur, die Armschützer der Anbetung"] = {
225036,
225056,
},
["Alptraummakel"] = {
225048,
},
["Fokussierte Sinne"] = {
225049,
225051,
},
["Zurückschneiden"] = {
225052,
},
["Illidan Test Spell 01"] = {
225053,
225054,
},
["Baumbeben"] = {
225058,
},
["Aufgebesserte Rüstung"] = {
225059,
225060,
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
["Verderbendes Gift"] = {
225067,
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
["Raubende Wurzeln"] = {
225073,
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
["Abscheulicher Regen"] = {
225079,
225081,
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
["Portal: Ulduar verlassen (Teleport)"] = {
225097,
},
["Horde Aggro Area Trigger Large"] = {
225098,
},
["Allianzaggro-Gebietsauslöser, groß"] = {
225099,
},
["Aufladestation"] = {
225100,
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
["Arkaner Angriff"] = {
225119,
},
["_JKL - SQL Reference"] = {
225121,
},
["Kristalline Schockwelle"] = {
225123,
225716,
1224414,
1226823,
1233411,
1233416,
1243721,
1279371,
},
["Accelerando"] = {
225125,
225719,
},
["Köstlicher Kuchen!"] = {
225126,
225723,
231290,
},
["Arkaner Hieb"] = {
225127,
225721,
385343,
1239766,
},
["Gelassenheit des Nachtbrunnens"] = {
225128,
225724,
225725,
229670,
},
["Triumvirat"] = {
225129,
},
["Konstellationen"] = {
225136,
},
["Sternentor"] = {
225137,
},
["Voraussicht"] = {
225139,
244642,
253728,
342968,
345324,
345345,
350124,
350135,
377360,
377362,
384861,
384862,
384863,
384864,
384865,
409311,
410089,
},
["Höllischer Vertrag"] = {
225140,
},
["Perfider Pakt"] = {
225142,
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
["Seht, was Ihr nicht wollt"] = {
225151,
},
["Alles oder nichts: Oculeth-Teleportation"] = {
225154,
},
["Frizzos Fingerfalle"] = {
225155,
281262,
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
["Wichtelpakt"] = {
225167,
},
["Feuerlord beschwören"] = {
225172,
225178,
},
["Ghulgrabstein"] = {
225173,
},
["Signalgeber der Aschenzungen"] = {
225179,
},
["Verzauberte Rinde"] = {
225181,
},
["Befehle der Jagdschützen"] = {
225182,
},
["Schwur des Ochseninitianden"] = {
225185,
},
["Schwur des Knappen"] = {
225186,
},
["Schwur des Akolythen"] = {
225187,
},
["Banditensteckbrief"] = {
225188,
},
["Irdenes Mal"] = {
225189,
},
["Runenverziertes Band des Aspiranten"] = {
225190,
},
["Benax"] = {
225200,
},
["Growing Egg Sac Cosmetic"] = {
225204,
225259,
},
["Teleport nach Acherus"] = {
225206,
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
344226,
},
["Raketen!"] = {
225228,
225229,
277458,
457432,
460864,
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
["Flammen!"] = {
225235,
225237,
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
["Schwelender Terror"] = {
225263,
},
["Manaverbrauch für KI-Zauber 2"] = {
225264,
},
["KI-Zauber 'Theryn nähren'"] = {
225265,
},
["Seuchenmords Geheimlabor"] = {
225276,
225295,
},
["Flammender Biss"] = {
225286,
},
["Lied der Flamme"] = {
225290,
1228226,
},
["Zauber zum freiwilligen Fahrzeugausstieg - Immunität abbrechen"] = {
225293,
},
["Verrottendes Keuchen"] = {
225296,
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
["Zufällige Chaosblitze"] = {
225318,
},
["Wut des Drachen"] = {
225324,
225325,
225329,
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
474008,
},
["Zauber für Vogelverwandlung"] = {
225386,
},
["Energieverfolger für Spinnenverwandlung"] = {
225387,
},
["Stellarstaub"] = {
225390,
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
["Nahrungsfusion"] = {
225405,
225406,
},
["Trauerndes Heulen"] = {
225407,
},
["Verdorrende Salve"] = {
225410,
},
["Massenentzug"] = {
225412,
},
["Fluch des Nächtlichen"] = {
225414,
225415,
},
["Die Lebenden auszehren"] = {
225420,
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
["Stadtportal: Shala'nir"] = {
225428,
},
["Selbstbetäubung + visuell"] = {
225431,
},
["Stadtportal: Sashj'tar"] = {
225434,
},
["Stadtportal: Kal'delar"] = {
225435,
},
["Stadtportal: Faronaar"] = {
225436,
},
["Verheerende Winde, kosmetisch"] = {
225437,
225438,
225439,
225441,
},
["Stadtportal: Lian'tril"] = {
225440,
},
["Blut von Sargeras entziehen"] = {
225443,
},
["Marsch des Hochlords"] = {
225455,
},
["Zeitecho-Wartezustand - Arkanetischer Ring"] = {
225471,
},
["Kosmetischer Kannibalismus"] = {
225476,
},
["Teufelskanone besetzen"] = {
225477,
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
["Gabe der Elemente"] = {
225506,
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
["Zauberbombe aufladen"] = {
225513,
},
["Glyphe 'Hirschkuh'"] = {
225531,
},
["Glyphe 'Herbstliches Wachstum'"] = {
225534,
233059,
},
["Blutmetamorphose"] = {
225562,
},
["Rasereipirscher beschwören"] = {
225566,
},
["Ehrenmedaille"] = {
225567,
393075,
432163,
},
["Teleportlinsenverwandlung KLEIN"] = {
225569,
},
["Stalker Ping Hungerer"] = {
225570,
},
["Suramarportal 04"] = {
225571,
225582,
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
["Eiswasser herbeizaubern"] = {
225586,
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
["Thal'kiel's Chatter - Skull Summon"] = {
225633,
225634,
225636,
225639,
225640,
225641,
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
["Squirky"] = {
225663,
1294165,
},
["Glitzerfell"] = {
225664,
},
["Suramarportal 05"] = {
225665,
225667,
},
["Suramarportalverhinderung 05"] = {
225666,
},
["Wuuuusch!"] = {
225668,
},
["Verbesserte Qualität"] = {
225669,
},
["Zauber umkehren, Roc-Auslöser (DÄMONENERZEUGER)"] = {
225671,
},
["Suramarportal 06"] = {
225673,
225675,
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
["N'eros Versprechen"] = {
225683,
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
["Murloc nehmen"] = {
225687,
},
["Plüschmurlocsouvenir"] = {
225688,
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
["Dargrul, Hintergrundsrückstoß"] = {
225704,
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
["Zeichen des Flusspferds"] = {
225749,
},
["Wild auf den Kampf"] = {
225750,
225751,
},
["Zeichen des Hasen"] = {
225752,
},
["Zeichen des Drachen"] = {
225753,
},
["Schwarzes Tor nach Dalaran"] = {
225754,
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
["Böse Miez"] = {
225761,
},
["Nethermeteor"] = {
225764,
},
["Leyfederhippogryph"] = {
225765,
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
225781,
225784,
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
["Außerordentlich dickes Mojo"] = {
225798,
},
["Große Zeitkrümmung"] = {
225800,
},
["Versiegelte Magie"] = {
225801,
225802,
225803,
},
["Säulen der Nacht"] = {
225804,
225805,
225806,
225807,
},
["Zeitumkehr"] = {
225809,
},
["Manakatalysator"] = {
225818,
},
["Manabecken erschaffen"] = {
225819,
},
["Arkanwäsche"] = {
225820,
},
["Arkandusche erschaffen"] = {
225821,
},
["Gefunkel"] = {
225822,
},
["Entrückung"] = {
225823,
},
["Lichtkugel aufstellen"] = {
225824,
},
["Astrale Anomalie beschwören"] = {
225825,
},
["Kitz verscheuchen"] = {
225827,
253715,
},
["Puderdose öffnen"] = {
225828,
},
["Gigantische Höllenbestie beschwören"] = {
225830,
},
["Colossal Infernal Dummy"] = {
225831,
},
["Nachtschimmerirrwisch"] = {
225832,
225836,
},
["Wachtraum"] = {
225835,
225838,
225839,
278513,
278958,
392221,
392223,
},
["Flimmernde Reflexion"] = {
225840,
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
["Gewähltes Schicksal"] = {
225845,
225846,
},
["Nach Spielern suchen"] = {
225848,
312056,
312057,
337599,
},
["Send Reset Event"] = {
225849,
},
["Illidan stürzt zu Boden"] = {
225850,
},
["Kraftvolles Zurückschlagen"] = {
225851,
},
["Giftranken"] = {
225856,
225858,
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
["Massensondierung von Leystein"] = {
225902,
},
["Massensondierung von Teufelsschiefer"] = {
225904,
},
["Seelengift"] = {
225908,
225909,
},
["Innere Ruptur"] = {
225917,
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
["Absorbierte Essenz"] = {
225953,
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
["Pfosten des Zorns"] = {
226040,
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
226045,
226318,
},
["Druidenverwandlung"] = {
226046,
},
["Pfosten des Glücks"] = {
226047,
},
["Pfosten des Nachsinnens"] = {
226048,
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
226066,
},
["Die Elemente unterstützen"] = {
226064,
},
["Joels Transportport"] = {
226065,
},
["Dickichtvertreibung"] = {
226074,
},
["Wandelnde Alpträume"] = {
226075,
1313564,
1313565,
1313567,
},
["Schattenberührter Boden"] = {
226081,
},
["Flammenversengter Boden"] = {
226082,
},
["Bodenschmetteraura gestatten"] = {
226086,
},
["Elektro-Schock XLC"] = {
226087,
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
["Säblerkatze schmieden"] = {
226095,
},
["Hippogryphen schmieden"] = {
226097,
},
["Heroische Waffen: Paladin"] = {
226101,
},
["Nachtblitz"] = {
226102,
431303,
463455,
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
["Leyinfusion, Deckung"] = {
226147,
},
["Elektro-Schock XLH"] = {
226148,
},
["Elektro-Schock XLR"] = {
226149,
},
["Elektro-Schock XLA"] = {
226151,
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
229877,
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
226165,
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
["Phiole mit grünem Schleim"] = {
226175,
},
["Forceitem Owlcat Feather"] = {
226176,
},
["Entfesselter Strom"] = {
226177,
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
["Arkane Rekonstitution"] = {
226206,
},
["Dunkles Miasma"] = {
226207,
335699,
335711,
337180,
1246231,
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
1286140,
1286141,
1286219,
1286642,
},
["Forceitem First Book"] = {
226223,
},
["Forceitem Reward Book"] = {
226224,
},
["Instabile Resonanz"] = {
226229,
293653,
293665,
1228446,
1228453,
},
["Schwache Hoffnung"] = {
226231,
},
["Kodex des ruhigen Gemüts"] = {
226234,
226241,
226248,
227239,
227240,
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
["Verdorrende Leere"] = {
226246,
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
226267,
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
["Dämonischer Aufstieg"] = {
226285,
226362,
226383,
},
["Teleportieren - Horde"] = {
226286,
},
["7.0 Demon Hunter Order Hall Cosmetic - See World Quest Nuke Core"] = {
226288,
},
["Verlorene Forschungsnotizen"] = {
226297,
},
["Banshee-Lichtpunkt"] = {
226299,
},
["Freundlicher Manasäbler"] = {
226306,
},
["Leysteinverderbnis"] = {
226307,
},
["Begleiter - Hirsch"] = {
226308,
},
["Aufgeladenes Modul"] = {
226310,
226461,
},
["Adlergeistgestalt"] = {
226319,
},
["Seelenflamme der Stärkung"] = {
226322,
226323,
},
["Seelenflamme des Eifers"] = {
226325,
226333,
},
["Seelenflamme der Einsicht"] = {
226326,
226334,
},
["Seelenflamme der Verjüngung"] = {
226327,
226335,
},
["Seelenflamme der Geißelung"] = {
226329,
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
394795,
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
["Fluch der Nacht"] = {
226407,
},
["Nachtfeuer"] = {
226408,
231436,
357451,
357454,
422535,
422536,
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
226450,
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
226469,
226478,
},
["Blutiges Sekret"] = {
226489,
226510,
226512,
304819,
314726,
340299,
340324,
342073,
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
["Dämmerblitz"] = {
226511,
267169,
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
["Wundersamer Weisheitsball"] = {
226682,
},
["Verzehrende Nacht"] = {
226687,
262809,
},
["Zusammenstoßen"] = {
226689,
226695,
247996,
247997,
261527,
298587,
298588,
463316,
472834,
1291226,
1293117,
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
["Verderbte Detonation"] = {
226713,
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
226764,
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
["Niedergang"] = {
226812,
},
["Gerettetes Rehkitz"] = {
226813,
},
["Reinhardtschild"] = {
226825,
},
["Wyrmgalle"] = {
226837,
},
["Schleuder für Magnetsprengkapseln"] = {
226841,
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
["Manastrahl"] = {
226868,
},
["Durants Manafläschchen"] = {
226869,
},
["Drachenverwandlung abbrechen"] = {
226871,
},
["Verkohlender Feuerstoß"] = {
226874,
},
["Xe'ras Ruf"] = {
226875,
226878,
},
["Schnappfeder"] = {
226876,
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
234303,
241638,
241639,
241641,
241642,
242699,
242700,
},
["Gespräch: Khadgar - Verzögerung"] = {
226933,
},
["Sekret speien"] = {
226936,
271498,
304799,
304800,
304804,
304806,
317500,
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
["Detonation 2.0"] = {
226949,
},
["Cosmetic - Drink Mug"] = {
226952,
},
["Parasitärer Ausstoß"] = {
226955,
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
231941,
},
["Wütender Tritt"] = {
227033,
},
["Anomale Energien neutralisieren"] = {
227039,
},
["Abgetrennt"] = {
227040,
},
["Foliant des ruhigen Gemüts"] = {
227041,
227043,
},
["Illidan Auto Attack"] = {
227044,
},
["Höllenbestiensturm"] = {
227047,
},
["Portal reparieren"] = {
227048,
227050,
},
["Suramarportal"] = {
227049,
},
["Zornbringer Murky"] = {
227051,
},
["Kürassier Murky"] = {
227052,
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
333889,
474380,
},
["Essenz des Arkanen"] = {
227077,
227387,
227608,
227609,
227705,
},
["Mondfall"] = {
227082,
227083,
},
["Aufgeladene Zauberbombe"] = {
227088,
227092,
},
["Niedriges Mana"] = {
227089,
227091,
},
["Manaüberprüfer"] = {
227090,
},
["Schneebiss"] = {
227093,
},
["Schattengeistfixierung"] = {
227101,
},
["Sturmgrimm"] = {
227102,
227104,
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
["Eiplatzierung des Nobelgartenhäschens"] = {
227112,
},
["Nobelgartenhase"] = {
227113,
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
["Arkanverstärkung +4"] = {
227144,
},
["Arkanverstärkung +12"] = {
227145,
},
["Arkanverstärkung +30"] = {
227146,
228207,
},
["Bereich gesichert"] = {
227147,
},
["Funk-lig"] = {
227149,
},
["Periodic Trigger Dummy"] = {
227152,
227163,
227552,
},
["Fokussierte Abwehr"] = {
227153,
},
["Zorn des Kosmos"] = {
227154,
227232,
},
["Arkanverstärkung +16"] = {
227159,
},
["Kriegsfalke"] = {
227160,
227231,
},
["Netherphasenverschoben"] = {
227162,
},
["Arkanverstärkung +8"] = {
227165,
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
["Verstärkte Dunkelheit"] = {
227178,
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
["Verderbtes Brüllen"] = {
227233,
227234,
227235,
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
["Unstete Energie beschwören"] = {
227267,
234416,
},
["Volatile Energy Passive"] = {
227268,
},
["Abandon Quest - Karazhan Pre-Launch"] = {
227271,
},
["Override Interact Radius - 4 Yards"] = {
227273,
},
["Concentrated Alluring Perfume Spill - Visual Test"] = {
227275,
},
["Kosmetisch: Gwindelzauberstab"] = {
227276,
},
["Kraftentladung"] = {
227278,
227279,
227285,
227289,
227465,
},
["Nachtkugel beschwören"] = {
227282,
227283,
},
["Glitschige Hülle"] = {
227292,
},
["Macht verschmelzen"] = {
227297,
230210,
230212,
230225,
},
["Arkanetische Eruption"] = {
227300,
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
["Leyenergie"] = {
227305,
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
227325,
228065,
},
["Mackay Feuerbart beschwören"] = {
227324,
},
["Maßlosigkeit"] = {
227327,
227330,
264004,
349627,
},
["Pfeife des Flugmeisters"] = {
227334,
227343,
248906,
253937,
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
["Mezair"] = {
227339,
227693,
254644,
},
["Blitzender Schuss"] = {
227341,
},
["Thalanor beschwören"] = {
227342,
},
["Wallender Nebel"] = {
227344,
},
["Herrliche Magie"] = {
227346,
227347,
227538,
227776,
232235,
},
["IGC dissolve test"] = {
227352,
},
["[DNT] Perma Stunned Till Death"] = {
227355,
},
["Capturing the Gateway: Abandon"] = {
227357,
},
["Manaexplosion"] = {
227364,
},
["Spektraler Sturmangriff"] = {
227365,
227367,
227587,
227645,
288959,
288960,
306818,
306822,
306823,
329753,
329757,
},
["Mod Scale +10% [DNT]"] = {
227369,
},
["Encounter Bounds Aura (Broken Room)"] = {
227371,
},
["Mütterliches Leid"] = {
227372,
},
["Quest Launch: Suramar Breadcrumb"] = {
227373,
},
["Starthand"] = {
227388,
233428,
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
227405,
227406,
227444,
227447,
},
["Odyn Energy Controller - Holy"] = {
227407,
},
["Neues Wachstum"] = {
227408,
227409,
},
["Wundersames Strahlen"] = {
227410,
227416,
},
["Odyn Energy Controller - Thunder"] = {
227411,
},
["Liebestrank Nr. 13"] = {
227412,
},
["Flinker Flammensturm"] = {
227449,
227452,
227453,
227467,
227471,
},
["Schwingen des geflügelten Assistenten"] = {
227450,
},
["Manaschlinger aufladen"] = {
227451,
232066,
},
["\"Zeug\" werfen"] = {
227461,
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
["Explodierende Leere"] = {
227492,
},
["Kerzenhut"] = {
227497,
},
["Macht sammeln"] = {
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
},
["Dienstmädchengewand"] = {
227505,
},
["Dezimierende Essenz"] = {
227507,
},
["Massenbuße"] = {
227508,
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
269787,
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
227524,
227528,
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
["Feuriger Auswurf"] = {
227539,
228758,
232777,
357619,
357634,
357640,
},
["Buff Cover H"] = {
227540,
},
["Düsterer Blitz"] = {
227543,
360259,
361251,
364240,
},
["Ablativer Schild"] = {
227548,
},
["Teufelssense"] = {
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
["Magierbannschild"] = {
227553,
},
["Teuflischer Zorn"] = {
227556,
386601,
386702,
},
["Foliant des klaren Geistes"] = {
227561,
227563,
},
["Kodex des klaren Geistes"] = {
227562,
227564,
227565,
227569,
},
["Salziger Speichel"] = {
227566,
228768,
232798,
357620,
357636,
357644,
},
["Feuriger Fußfeger"] = {
227568,
},
["Dunkle Entladung"] = {
227570,
228769,
232800,
357626,
357635,
357643,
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
357628,
357630,
358834,
358835,
},
["Warn Players of Magic Magnificent"] = {
227589,
},
["Runischer Schild"] = {
227594,
227595,
227596,
227597,
227598,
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
["Erstarkte Waffen"] = {
227616,
},
["Karazhan Naughty Opera Enters Combat"] = {
227619,
},
["Odyns Probe"] = {
227626,
228911,
},
["Durchstoßende Geschosse"] = {
227628,
227641,
227644,
},
["Unfehlbarer Schlag"] = {
227629,
229644,
230989,
230990,
231277,
231278,
303878,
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
227640,
},
["Lichtgebunden"] = {
227656,
227822,
227829,
228900,
},
["_JKL - SQL Helper"] = {
227668,
},
["Arkaner Flug"] = {
227671,
},
["Illidans Seele"] = {
227674,
227677,
231213,
231226,
231256,
231262,
231263,
231264,
},
["Jarod Dummy [DNT]"] = {
227708,
},
["Broxigar Dummy [DNT]"] = {
227710,
},
["Vermischte Elemente"] = {
227720,
227721,
227735,
},
["Manawahrsagestein"] = {
227723,
},
["Schimmernde uralte Manazusammenballung"] = {
227729,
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
["Donnerritual"] = {
227777,
227780,
230222,
230224,
230228,
},
["Unerbittlicher Winter"] = {
227779,
227806,
228222,
228232,
228588,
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
227807,
227808,
227959,
232250,
238021,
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
["Heiliges Bollwerk"] = {
227817,
253072,
432459,
432496,
432607,
432800,
},
["Ping Crone"] = {
227819,
},
["Besen reiten"] = {
227821,
},
["Garderobenwechsel"] = {
227832,
227844,
227845,
227846,
227851,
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
["Epocherische Verwundbarkeit"] = {
227856,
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
["Sechsfedriger Fächer"] = {
227868,
227869,
},
["Windblitz"] = {
227870,
410760,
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
["Statische Bindung"] = {
227919,
227928,
227932,
227935,
},
["Letzter Vorhang"] = {
227925,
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
["Gjallars Horn"] = {
227953,
228136,
},
["Arkadische Kriegsschildkröte"] = {
227956,
},
["Feuriger Flammling"] = {
227964,
},
["Eintrittskarte entwerten"] = {
227965,
},
["Blitzlicht"] = {
227966,
227977,
},
["Ätzwasseratem"] = {
227967,
228851,
230216,
230229,
},
["Despawn Volatile Energy"] = {
227968,
},
["Summon Khadgar's Upgraded Servant 1"] = {
227969,
},
["Ätzwasserschlick"] = {
227970,
227972,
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
["Ätzwasserreduktion"] = {
227982,
},
["Übereifriger Bewunderer"] = {
227983,
},
["Rüstung verbeulen"] = {
227985,
},
["Sturmdrache des rachgierigen Gladiators"] = {
227986,
},
["Es ist angerichtet!"] = {
227987,
},
["Sturmdrache des furchtlosen Gladiators"] = {
227988,
},
["Sturmdrache des unbarmherzigen Gladiators"] = {
227989,
},
["Ätzwasserverflüssigung"] = {
227990,
227992,
227993,
228984,
},
["Sturmdrache des grimmigen Gladiators"] = {
227991,
},
["Sturmdrache des stürmischen Gladiators"] = {
227994,
},
["Sturmdrache des dominanten Gladiators"] = {
227995,
},
["Ätzwasserkorrosion"] = {
227998,
},
["Sterntaler"] = {
227999,
228000,
228001,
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
["Suppenspritzer"] = {
228011,
},
["Völlig bankrott"] = {
228014,
},
["Essensreste"] = {
228015,
228019,
244819,
244820,
254895,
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
228627,
228854,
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
["Wächter der vergessenen Königin"] = {
228048,
228049,
},
["Unreine Explosion"] = {
228053,
1310105,
},
["Kugel der Korrosion"] = {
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
228139,
},
["Den Kosmos beobachten"] = {
228140,
},
["Marfisis riesiges Räuchergefäß"] = {
228141,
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
258478,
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
429437,
430246,
452748,
469817,
469819,
469821,
1217453,
1217493,
1225808,
1244250,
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
["Arkane Tafel von Falanaar"] = {
228211,
241228,
},
["Arena Starting Area Marker"] = {
228212,
},
["Eins auswischen"] = {
228213,
228215,
228221,
232165,
},
["Puzzle lösen"] = {
228214,
},
["Geschützte Energie"] = {
228217,
},
["Zauberblocker"] = {
228219,
},
["Beschützendes Licht"] = {
228223,
},
["Heißer Feger"] = {
228225,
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
["Verschreckendes Heulen"] = {
228239,
},
["Verfluchter Griff"] = {
228241,
263928,
},
["Runic Brand - Clean Up"] = {
228242,
},
["Frostschlabbern"] = {
228246,
228247,
228248,
},
["Schattenschlabbern"] = {
228250,
228251,
228253,
},
["Rehgar Intro [DNT]"] = {
228263,
},
["Seelenausstoß"] = {
228267,
1236127,
1253909,
1279514,
1279517,
},
["Mae Stance Cosmetic"] = {
228268,
},
["Probe sammeln"] = {
228271,
401397,
},
["Fesseln der Knechtschaft"] = {
228277,
},
["Persönliches Ei"] = {
228290,
},
["Netherspalten"] = {
228293,
},
["Phase 1 - Stormforged Periodic"] = {
228296,
},
["Phase 1 - Draw Power Periodic"] = {
228297,
},
["Läuternde Leere"] = {
228299,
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
228315,
253069,
253074,
272755,
272757,
308838,
310784,
},
["Netherblitz"] = {
228316,
},
["Nahe Kohlenpfanne"] = {
228317,
},
["Unstete Ladung"] = {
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
["Krotas Schild"] = {
228323,
},
["Abbild des Wächters"] = {
228334,
228338,
228339,
},
["Essenz entladen"] = {
228337,
230239,
},
["Feuer ergreifen"] = {
228341,
228359,
},
["Arcane Dissolve In"] = {
228343,
1278930,
},
["Verfolgungsaura abbrechen"] = {
228351,
232891,
},
["Winterkälte"] = {
228358,
361156,
371776,
385305,
},
["Herz des Lichts"] = {
228367,
231242,
231243,
231244,
231245,
},
["Atem der Angst"] = {
228368,
228370,
228371,
},
["Nebel von Helheim"] = {
228372,
},
["Schrecken der Ertrunkenen"] = {
228374,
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
446202,
446207,
446210,
},
["Glyphe 'Krachender Donner'"] = {
228378,
228381,
},
["Krachender Donner"] = {
228379,
303888,
},
["Bind Spirit Res"] = {
228393,
},
["Mal des schweren Balgs"] = {
228398,
228399,
228402,
228403,
228404,
},
["Mal der uralten Priesterin"] = {
228400,
228401,
228408,
228409,
228410,
},
["Mal des erfahrenen Soldaten"] = {
228405,
228406,
228407,
},
["Zugang zu den Ruinen von Falanaar"] = {
228411,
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
["Kraft der Nachtgeborenen"] = {
228448,
228449,
},
["Stabilisierte Energie"] = {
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
["Manakostprobe"] = {
228461,
},
["Melandrus' Signet"] = {
228462,
233001,
233005,
},
["Brysngamen, Halsring von Helheim"] = {
228463,
228464,
},
["Bjorns Instinkte"] = {
228465,
},
["Splitter der Macht"] = {
228467,
228468,
},
["Good Tile Passed (DNT)"] = {
228480,
},
["Log Visual"] = {
228482,
},
["Flammendes Dämonenherz"] = {
228483,
228489,
},
["Schattenhaftes Dämonenherz"] = {
228484,
228490,
},
["Manipulierendes Dämonenherz"] = {
228485,
228491,
},
["Flüsterndes Dämonenherz"] = {
228486,
228492,
},
["Gewaltiges Dämonenherz"] = {
228487,
228493,
},
["Zorn der Nachtgeborenen"] = {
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
["Bezauberndes Parfüm"] = {
228559,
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
["Heimgesuchte Urne"] = {
228626,
348723,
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
228684,
228809,
228817,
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
["Channel Bug"] = {
228711,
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
["Flammender instabiler Schaum"] = {
228744,
228794,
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
270641,
385923,
400835,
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
["Seele entzünden"] = {
228796,
228800,
237188,
237189,
356247,
403403,
404385,
},
["Greifendes Tentakel"] = {
228797,
228828,
229334,
},
["Warp In FX"] = {
228802,
},
["Wachsender Sturm"] = {
228803,
},
["Salziger instabiler Schaum"] = {
228810,
228811,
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
["Schattenhafter instabiler Schaum"] = {
228818,
228819,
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
228829,
228830,
228844,
},
["Mod Scale Increase"] = {
228831,
228832,
},
["Gezackte Splitter"] = {
228834,
},
["Cosmetic Mana Drain"] = {
228840,
},
["Splitterknochenschild"] = {
228845,
},
["Explosion des Splitterknochenschilds"] = {
228848,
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
["Heiße Nummer"] = {
228867,
},
["Korrosive Nova"] = {
228872,
},
["Ungeweihter Schlag"] = {
228875,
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
228883,
228884,
},
["Zeichen zeigen"] = {
228886,
},
["_JKL - DEBUG - Print Success"] = {
228888,
},
["Dunkler Tiefensog"] = {
228889,
},
["Frostiges Sprühen"] = {
228891,
},
["_JKL - History Test"] = {
228901,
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
228914,
228915,
228918,
228932,
239142,
},
["Dunkelwasserrochen"] = {
228919,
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
["Leichenschändung"] = {
228941,
},
["Verfügbar"] = {
228943,
1247553,
},
["Test Periodic Proc Visual"] = {
228945,
228946,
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
["Teleport: Mondsichelforum"] = {
228971,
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
["Wasserkugel werfen"] = {
228982,
},
["Ätzende Lache"] = {
228993,
228994,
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
["Seelenessenz sammeln"] = {
229007,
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
["Sprechender Kopf von Aargoss"] = {
229016,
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
["Richthammer des Tyrannen"] = {
229037,
229038,
229039,
},
["Transformation: Tyrannin Velhari"] = {
229040,
},
["Machtgetränkte seidengewebte Tasche"] = {
229041,
229043,
229045,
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
229061,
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
["Ätzmaul"] = {
229090,
},
["Schneeboldwicht"] = {
229091,
},
["Nerubischer Schwärmer"] = {
229092,
},
["Magmawüterchen"] = {
229093,
},
["Eisenbeschlagener Protowelpe"] = {
229094,
},
["Runengeschmiedetes Dienerlein"] = {
229095,
},
["Späherjunges des Sanktums"] = {
229096,
},
["Winterwüterchen"] = {
229097,
},
["Knallpeitscher"] = {
229098,
236527,
236592,
239756,
240054,
},
["Ultrapanzer G0-R41-0N"] = {
229099,
},
["Schleichendes Tentakel"] = {
229100,
},
["Knochi"] = {
229101,
},
["Seelengebrochener Welpling"] = {
229104,
},
["Ghulsklave"] = {
229105,
},
["Niederträchtige Seele"] = {
229106,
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
280619,
},
["Flutschen"] = {
229142,
229144,
229148,
},
["Arkane Umkehrung"] = {
229145,
},
["Hinsetzen"] = {
229152,
},
["Schlag zwölf"] = {
229154,
278505,
279070,
},
["Send Jailer Event"] = {
229155,
},
["Barrierenfeld"] = {
229156,
229893,
},
["Wütende Verdorrte beschwören"] = {
229158,
229203,
},
["Chaotische Schatten"] = {
229159,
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
229174,
229177,
229180,
229183,
229186,
},
["Vantusrune: Guarm"] = {
229175,
229178,
229181,
229184,
229187,
},
["Vantusrune: Helya"] = {
229176,
229179,
229182,
229185,
229188,
},
["Invertierter Arkanymo"] = {
229190,
},
["Legion Portal Credit"] = {
229191,
},
["Gravitonschockwelle"] = {
229192,
},
["Nagrand Crowd Reaction Trigger"] = {
229193,
229194,
},
["Teleport zum SNG-Dungeon: Auge der Ewigkeit"] = {
229196,
},
["Feld beleuchten"] = {
229202,
229289,
229295,
229296,
229297,
},
["Schwarze Felder beleuchten"] = {
229204,
},
["Nagrand Low Health Cooldown Aura"] = {
229205,
},
["Trank der verlängerten Macht"] = {
229206,
229217,
229218,
229220,
},
["Withered Dissolve In"] = {
229208,
301810,
},
["Weiße Felder beleuchten"] = {
229210,
},
["Arena von Nagrand - Kriegshymnenteam"] = {
229211,
},
["Arena von Nagrand - Frostwolfteam"] = {
229212,
},
["Telemantische Kugel werfen"] = {
229213,
230839,
231094,
},
["Felder initialisieren"] = {
229214,
},
["Tanzfläche elektrisieren"] = {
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
["Ordensressourcen gewähren (200)"] = {
229238,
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
["Übergreifender Sturm"] = {
229254,
229255,
229256,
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
229292,
229298,
229562,
229563,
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
1311857,
1311860,
1314348,
1314357,
},
["Boneshard Cosmetic"] = {
229303,
229304,
},
["Explosion des Managenerators"] = {
229306,
},
["Hallende Schatten"] = {
229307,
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
229329,
229331,
229335,
229567,
229568,
229569,
229570,
},
["Wyrmzungenverkleidung"] = {
229332,
231046,
},
["7.1 - Class Hall - Build Troop - Moroes - Random Dinner Guest"] = {
229338,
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
["Prismatische Scheibe des Erzmagiers"] = {
229376,
241854,
287982,
},
["Lichtsucher des Hohepriesters"] = {
229377,
240981,
},
["Damenzug"] = {
229380,
229382,
229384,
229392,
229411,
},
["Ban-Lu, Begleiter des Großmeisters"] = {
229385,
240963,
},
["Treuer Wolfsfalke des Meisterjägers"] = {
229386,
239829,
},
["Giftbrutbezwinger des Todesgebieters"] = {
229387,
241411,
},
["Blutrünstiger Kriegswyrm des Schlachtenfürsten"] = {
229388,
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
["[DNT] Withered Drain Andaris"] = {
229409,
},
["Sturmknall"] = {
229413,
381512,
381513,
381514,
381515,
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
["Königszüge"] = {
229423,
},
["Königszug"] = {
229424,
},
["Königlicher Schlitzer"] = {
229425,
229426,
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
233234,
},
["Teleport: Zurück nach Shal'Aran"] = {
229436,
},
["Kill Credit - Spoke with Valtrois"] = {
229437,
},
["Wilder Wolfsfalke des Meisterjägers"] = {
229438,
},
["Schrecklicher Wolfsfalke des Meisterjägers"] = {
229439,
},
["Schachfigur"] = {
229442,
229467,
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
["Teleport - Cloud Puzzle"] = {
229462,
},
["Tanzduell"] = {
229465,
},
["Figur bewegen"] = {
229468,
},
["Andaris Teleport v2"] = {
229473,
},
["Kühlbräurikscha blockieren"] = {
229475,
229476,
},
["Mythic: Call Add"] = {
229478,
},
["Boshafter Kriegsbär"] = {
229486,
229487,
},
["Nightborne Weaponry - Staff"] = {
229488,
},
["Adel"] = {
229489,
303348,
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
["Mittnacht"] = {
229499,
},
["Teleport: Der Purpursalon"] = {
229500,
},
["Boshafter Kriegslöwe"] = {
229512,
},
["[DNT] Shield Link"] = {
229514,
},
["Tektonischer Speer"] = {
229517,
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
["Ogronwäsche"] = {
229587,
},
["Ausgelöste Explosion"] = {
229588,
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
421668,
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
229682,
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
229693,
265722,
328339,
389515,
402124,
432030,
1254032,
1282281,
1282283,
1282287,
1291718,
1299187,
1306635,
1306906,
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
["Extend Hatchling Duration"] = {
229709,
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
229738,
229739,
229740,
229741,
423617,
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
["Arkane Nullifikation"] = {
229751,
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
["Schmierschlick"] = {
229797,
},
["Schmierauswurf"] = {
229802,
},
["Himmelssprung nach Helheim"] = {
229808,
236618,
},
["Schmierblitz"] = {
229809,
271143,
},
["Aura: 7.2 Helheim"] = {
229810,
},
["Schmierblitzsalve"] = {
229812,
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
["Arachnodrohne aktivieren"] = {
229833,
},
["Ölverschmiert"] = {
229835,
229867,
229868,
},
["Schmierflüssigkeit"] = {
229836,
229869,
229870,
},
["Große rote Strahlen"] = {
229837,
229871,
229872,
},
["Arkaner Todesstrahl"] = {
229838,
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
229851,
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
["Ensemble: Geschwärzte Rüstung der Defias"] = {
229863,
},
["Moment des Zen"] = {
229865,
229866,
},
["Camera Shake Test"] = {
229873,
},
["Kameraschütteltest"] = {
229874,
},
["Zensphäre"] = {
229878,
229884,
},
["Fliegt zur Rabenwehr"] = {
229879,
},
["Los, los, los!"] = {
229882,
},
["Totale Auslöschung"] = {
229886,
229887,
229889,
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
["Dämonenbarriere"] = {
229900,
235139,
},
["Waffe beschwören"] = {
229903,
},
["Rauferei: Kriegshymnenkeilerei"] = {
229908,
},
["Soul Harvest Visual"] = {
229911,
},
["Khadgar ist da!"] = {
229913,
229914,
},
["Höllenfolter"] = {
229917,
},
["Pfad der Verzweiflung"] = {
229918,
229926,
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
229928,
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
["Prügeleikarte: Trauerwächter"] = {
229936,
},
["Zeichen platzieren"] = {
229941,
},
["Oculeth-Spezial"] = {
229942,
},
["Prügeleikarte: Das große Flutschen"] = {
229955,
},
["Prügeleikarte: Braubalgerei"] = {
229956,
},
["Prügeleikarte: Senya"] = {
229957,
},
["Zwischen Zeiten"] = {
229958,
},
["Prügeleikarte: Prügelei 05"] = {
229959,
},
["Prügeleikarte: Prügelei 06"] = {
229960,
},
["Aufgewühlter Geist"] = {
229961,
},
["Prügeleikarte: Prügelei 07"] = {
229962,
},
["Prügeleikarte: Prügelei 08"] = {
229963,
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
["Brennendes Feld"] = {
229988,
229989,
},
["Helyas Horn"] = {
229991,
233883,
233975,
233980,
233984,
240186,
},
["Granatwerfer"] = {
229993,
229994,
234683,
},
["Teufelsmörser steuern"] = {
229995,
},
["Hysterisches Lachen"] = {
229998,
302181,
},
["Nebel rufen"] = {
229999,
279731,
},
["Gefangene rufen"] = {
230000,
230106,
},
["Lodernder Kniesehnenschnitt"] = {
230002,
},
["Check for Active Shield"] = {
230004,
230006,
230053,
},
["Teufelsverschlingung"] = {
230008,
230009,
230845,
230848,
230971,
230973,
},
["Time Check"] = {
230010,
230049,
},
["Grausames Erdrosseln"] = {
230011,
},
["Gefangene aus dem Boot werfen"] = {
230014,
},
["Kostenlose Zeppelinfahrten"] = {
230018,
},
["Imp Mother Spawn Spell"] = {
230021,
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
["Instabile Seuche"] = {
230034,
230096,
230097,
},
["Flüchtiger Schatten"] = {
230035,
},
["Arrival Conversation"] = {
230037,
},
["Kampfgildentrank der verlängerten Macht"] = {
230039,
},
["Würziges Falkosaurieromelett"] = {
230046,
},
["Luffaschwamm mit Federn"] = {
230047,
},
["Luffaschrubben"] = {
230048,
},
["Machtklinge"] = {
230050,
},
["Dummy Ping Silgryn and Kal"] = {
230051,
},
["Energielanze"] = {
230057,
},
["Falkosaurierraserei"] = {
230059,
230400,
},
["Bootsruder"] = {
230062,
},
["Schattenauswurf"] = {
230066,
230067,
304454,
304456,
304457,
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
313460,
1279657,
},
["Riss stabilisieren"] = {
230084,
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
["Essensglocke"] = {
230101,
239990,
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
230121,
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
["Imp Mother Trigger"] = {
230158,
},
["Wichtelhorde beschwören"] = {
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
["Prüfung einleiten"] = {
230193,
230492,
},
["Dunkle Wasser"] = {
230197,
1240091,
},
["Hausputz"] = {
230199,
},
["Falkosaurierschlaf"] = {
230200,
},
["Bürde des Schmerzes"] = {
230201,
230214,
234747,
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
["Absorbiertes Mana"] = {
230221,
},
["Aus der Tiefe"] = {
230227,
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
["Arkanschnitter"] = {
230244,
232665,
232667,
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
["Schwarzfelsrubin herstellen"] = {
230264,
},
["Teuflische Wirkung"] = {
230269,
},
["Schlingendornblitzer"] = {
230272,
},
["Finstere Tiefe"] = {
230273,
230274,
240273,
240274,
},
["Leylinienmanipulation"] = {
230275,
},
["Schlund aus der Tiefe"] = {
230276,
240275,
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
["Lavahaut"] = {
230286,
},
["Tank"] = {
230287,
},
["Teufelspanzerung"] = {
230289,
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
["Zierde der brennenden Glut"] = {
230295,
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
["Hoch zu Ross"] = {
230332,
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
230345,
232249,
232254,
233024,
244548,
244580,
244581,
244582,
},
["Hybrid"] = {
230340,
},
["Talon's Vengeance Intro Complete"] = {
230349,
},
["Agathas Zorn"] = {
230350,
242878,
242879,
242880,
242885,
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
["Elfenbeinfarbene Klaue"] = {
230357,
},
["Donnernder Schock"] = {
230358,
230360,
230362,
},
["Vehicle Seat Cosmetic"] = {
230361,
},
["Arkzaun"] = {
230371,
231948,
231968,
231969,
},
["Sprungantrieb"] = {
230373,
230374,
},
["Heulender Blitz"] = {
230377,
},
["HexSweeper-Spielfeld"] = {
230378,
},
["Mal der Beute"] = {
230381,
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
1235030,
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
467237,
467239,
},
["Auf eine Mine getreten"] = {
230386,
},
["Nest bauen"] = {
230387,
},
["Phloems Mantel"] = {
230388,
},
["Mantel erschaffen"] = {
230395,
230447,
},
["Wiedergekäutes Blatt"] = {
230396,
},
["Elfenbeinfarbene Feder"] = {
230398,
},
["Elfenbeinfarbener Falkenschreiter"] = {
230401,
},
["So sehen Sieger aus"] = {
230406,
230448,
230449,
230450,
230451,
320672,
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
["Teufelsenergieleck"] = {
230431,
},
["Eifersüchtiger Liebhaber"] = {
230436,
},
["Höllenstachel"] = {
230439,
233019,
233021,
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
["Pflichtbewusster Knappe"] = {
230443,
},
["Pflichtbewusster Grunzling"] = {
230444,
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
230459,
230460,
230461,
230462,
230463,
293516,
},
["Dunkelspeer zerlegen"] = {
230467,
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
317808,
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
230508,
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
414785,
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
269039,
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
["7.0 Professions - Fishing - Drop Fish"] = {
230773,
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
["Runde beginnen"] = {
230842,
230884,
230891,
},
["Experiment beginnen"] = {
230843,
230969,
},
["Bulliger Basilisk des Grubenkämpfers"] = {
230844,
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
["Höllische Fesseln"] = {
230869,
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
["Teufelsseele"] = {
230901,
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
["Trommeln des Berges"] = {
230935,
230936,
230954,
230955,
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
["Wichteldiener beschwören"] = {
230943,
230944,
},
["Diener herbeirufen"] = {
230945,
274255,
274256,
},
["Manasonde"] = {
230946,
230948,
},
["Probe Ground Effect"] = {
230949,
},
["Verbergende Düsternis"] = {
230950,
230959,
},
["Prereq - Xylem's Tower"] = {
230952,
},
["Leyblitz"] = {
230953,
240050,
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
230975,
252472,
},
["Xylem kanalisiert"] = {
230977,
},
["Summon Portal to Cow Level"] = {
230979,
},
["Imp Dummy Aura"] = {
230983,
},
["Wichtelzähler"] = {
230984,
},
["Dummy Aura: ON A BOAT"] = {
230985,
},
["Steigt ein"] = {
230986,
},
["Manasäbler des Arkanisten"] = {
230987,
},
["Boshafter Kriegsskorpion"] = {
230988,
},
["Credit - Xylem Escapes"] = {
230991,
},
["Schattennetz"] = {
230993,
230994,
230995,
230996,
231632,
},
["Leysichtbrille"] = {
230998,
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
["Arkane Emanationen"] = {
231005,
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
["Kaputter Beutel mit Haustierbedarf"] = {
231015,
},
["Albinobussard"] = {
231017,
},
["Frosthieb"] = {
231029,
},
["Verbessertes Nachwachsen"] = {
231032,
},
["Anhaltende Heilung"] = {
231040,
},
["Zauberwähler"] = {
231045,
},
["Verbessertes Sonnenfeuer"] = {
231050,
},
["Verbessertes Schleichen"] = {
231052,
405834,
},
["Analysiert Leyenergie"] = {
231062,
},
["Erbarmungslose Klauen"] = {
231063,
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
["Purpurfarbene Blüte"] = {
231129,
},
["Kleine Satteltasche"] = {
231142,
},
["Dreckiger Löffel"] = {
231143,
},
["Falsche Zähne"] = {
231144,
},
["Teufelsschildaura"] = {
231145,
},
["Kreaturenteufelsschild"] = {
231153,
},
["Arkane Mattigkeit"] = {
231174,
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
["Die Mrglwelle"] = {
231200,
},
["Vorzauber für Teleport"] = {
231202,
237661,
361505,
},
["Soul Steal Cosmetic"] = {
231206,
},
["Verdorrte befehligen"] = {
231207,
},
["Arkaner Rausch"] = {
231208,
231209,
297909,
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
231240,
234437,
},
["Junger Sonnenflitzer"] = {
231215,
},
["Kaskadenschläge"] = {
231222,
231225,
231233,
231514,
231518,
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
["Reißende Rune"] = {
231251,
},
["Arkaner Meteor"] = {
231254,
231258,
231406,
231407,
231408,
},
["Hat Diener"] = {
231259,
},
["Heiße Ziegensauermilch"] = {
231260,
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
["Area Trigger Visual - Twilight's Hammer Vertical Portal Persistent"] = {
231276,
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
231316,
},
["Umgarnen"] = {
231315,
231331,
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
["Ultimativer Pyroschlag"] = {
231324,
},
["Beißende Galle"] = {
231325,
231327,
275156,
275159,
275170,
},
["Lochkarte beschaffen"] = {
231326,
},
["Schaltpultexplosion"] = {
231330,
231332,
231528,
},
["Himmelsfeste"] = {
231335,
},
["Teufelsversenkung"] = {
231336,
},
["Nachtsäbler reiten"] = {
231347,
},
["Strahlende Pein"] = {
231350,
231355,
},
["Nachtbrunnenentladung"] = {
231352,
231737,
231741,
231742,
233545,
},
["Strahlendes Echo"] = {
231357,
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
["Macht des Hochlords"] = {
231372,
},
["Würfel der Erinnerung beschwören"] = {
231375,
},
["Schildwachenschlag"] = {
231381,
278214,
278215,
424217,
424241,
},
["Reißende Böe"] = {
231382,
},
["Göttliche Vergeltung"] = {
231383,
406155,
},
["Göttlicher Blitz"] = {
231385,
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
231395,
233025,
381774,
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
231415,
1239922,
1239923,
},
["Ätzender Schlitzer"] = {
231416,
231417,
231418,
231420,
},
["Kleiner Zauber der Trägheit"] = {
231422,
1239917,
1239918,
},
["Zauber der Stärke"] = {
231423,
1239915,
1239916,
},
["Zauber der Geschicklichkeit"] = {
231424,
1239913,
1239914,
},
["Larry Soul"] = {
231425,
},
["Glimmender Glutwyrm"] = {
231428,
},
["Flammensturz"] = {
231431,
231441,
231446,
},
["Mörderisches Omen der Schattenklinge"] = {
231434,
240982,
},
["Goldenes Streitross des Hochlords"] = {
231435,
241853,
},
["Mondschwingengestalt des Erzdruiden"] = {
231437,
241857,
243612,
243616,
243619,
243719,
},
["Wütender Sturm des Scharfsehers"] = {
231442,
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
231455,
},
["Pfeiler des Kummers zerstören"] = {
231457,
},
["Arkanospalten"] = {
231461,
},
["Elisandeteleport"] = {
231470,
},
["Schneesalve"] = {
231487,
},
["Harvester Spawn"] = {
231490,
},
["Spire of Woe - Damage Effect"] = {
231492,
231517,
},
["Class Hall - Brawlers - Fight 01 - Overmax Reward Credit"] = {
231494,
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
231502,
1239909,
1239911,
},
["Riesenzauber des Unerschütterlichen"] = {
231503,
1239903,
1239905,
},
["Stadtportal"] = {
231504,
231505,
350944,
471236,
1277185,
},
["Bombe platzieren"] = {
231508,
240502,
240697,
},
["Zauber des Gifts"] = {
231510,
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
["Tödliches Omen der Schattenklinge"] = {
231523,
},
["Unheilvolles Omen der Schattenklinge"] = {
231524,
},
["Blutrotes Omen der Schattenklinge"] = {
231525,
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
["Züchtigender Stoß"] = {
231535,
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
["Verbesserter Freudentaumel"] = {
231546,
},
["Göttliche Klinge"] = {
231547,
251605,
},
["Verbesserte Harpune"] = {
231550,
},
["Long Range Trigger"] = {
231557,
},
["Fokus brechen"] = {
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
["Überspringender Beschuss"] = {
231564,
},
["Progress Update"] = {
231566,
},
["Kro'nak Appears"] = {
231569,
},
["Atem des Drachen"] = {
231570,
231571,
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
["Rachsüchtiges Streitross des Hochlords"] = {
231587,
},
["Wachsames Streitross des Hochlords"] = {
231588,
},
["Tapferes Streitross des Hochlords"] = {
231589,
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
["Verbessertes Beleben"] = {
231602,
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
351124,
351125,
351126,
351127,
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
["Brustrüstungsbonus"] = {
231626,
},
["Horn des Frostwyrms"] = {
231628,
231629,
363344,
},
["Bassdusche! (Welle)"] = {
231631,
},
["Essenzborn"] = {
231633,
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
295816,
295826,
295827,
1244409,
1244418,
},
["Ensemble: Gewänder der auserwählten Toten"] = {
231638,
231671,
231672,
231673,
},
["Manifest erschaffen"] = {
231641,
},
["Turm der Strahlen"] = {
231642,
},
["Drop the Bass! Trigger"] = {
231643,
},
["Leben simulieren"] = {
231649,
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
["Strahlender Ansturm"] = {
231667,
},
["Ensemble: Gewand der auserwählten Toten"] = {
231674,
231675,
231676,
231677,
1218722,
1218723,
1218724,
1218725,
},
["Ensemble: Ketten der auserwählten Toten"] = {
231678,
231679,
231680,
231681,
1218726,
1218727,
1218728,
1218729,
},
["Ensemble: Requiemplatte der auserwählten Toten"] = {
231683,
231684,
231685,
231686,
1218730,
1218731,
1218732,
1218733,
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
["Sengender Schnitt"] = {
231708,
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
["Portal: Die Verheerte Küste"] = {
231757,
},
["Remind Player"] = {
231758,
},
["Bereit für die Verheerte Küste"] = {
231760,
},
["Runen bannen"] = {
231761,
},
["Portal: The Broken Shore (Teleport)"] = {
231762,
},
["Portal Effect: The Broken Shore"] = {
231763,
},
["Präzisionssensoren"] = {
231764,
},
["Durchtränkendes Wasser"] = {
231768,
},
["Höllischer Schild"] = {
231769,
},
["Vernichtender Biss"] = {
231772,
231774,
},
["Blackfeather Messenger Kill Credit"] = {
231776,
},
["Dämonenwut"] = {
231778,
240934,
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
["Allheilmittelchen der Firma Krone"] = {
231784,
},
["Korbwurf"] = {
231789,
},
["Verbesserte Feuersbrunst"] = {
231793,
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
231832,
281178,
},
["Arkane Bombe platzieren"] = {
231839,
231840,
},
["Kunst des Krieges"] = {
231843,
267344,
317912,
406064,
406086,
1299636,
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
240907,
},
["Teleport - Twisting Nether"] = {
231857,
237663,
},
["Düstere Eruption"] = {
231862,
231863,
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
231884,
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
["Trockener Mund"] = {
231901,
242395,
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
["Prismatischer Schock"] = {
231914,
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
["Manafunke"] = {
231939,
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
["Fluktuierender Bogenkondensator"] = {
231943,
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
["Truhe des Prophezeiten"] = {
231953,
},
["Handschuhe des Prophezeiten"] = {
231954,
},
["Helm des Prophezeiten"] = {
231955,
},
["Gamaschen des Prophezeiten"] = {
231956,
},
["Schulterstücke des Prophezeiten"] = {
231957,
},
["Umhang des Prophezeiten"] = {
231958,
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
["Class Hall - Brawlers - Fight 02 - Overmax Reward Credit"] = {
231979,
},
["Zeitbeschleunigung"] = {
231980,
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
["Class Hall - Brawlers - Fight 03 - Overmax Reward Credit"] = {
231991,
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
232275,
},
["Getreues Ross"] = {
231997,
},
["Gezackte Abreibung"] = {
231998,
},
["Class Hall - Brawlers - Fight 04 - Overmax Reward Credit"] = {
232002,
},
["'Leben entwerfen' abbrechen"] = {
232005,
},
["Class Hall - Brawlers - Intro - Reward Credit"] = {
232010,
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
241048,
241062,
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
["Heroische Entschlossenheit"] = {
232043,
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
["Obst geben"] = {
232112,
},
["Versengende Stöße"] = {
232114,
335487,
},
["Portal in die Feuerlande"] = {
232115,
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
["Frostige Entladung"] = {
232174,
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
["Kleine Zeitelementare beschwören"] = {
232193,
232194,
},
["Merkwürdige Energiekugel"] = {
232195,
},
["Teufelsstaub"] = {
232196,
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
355794,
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
["Teufelsschläge"] = {
232220,
232221,
232223,
},
["Überkochen"] = {
232225,
},
["Tiefkühlen"] = {
232226,
},
["Instabilen Riss schließen"] = {
232228,
},
["Geistverwundung"] = {
232231,
232236,
232237,
1259255,
1273097,
1297110,
},
["Vergraben"] = {
232238,
275166,
463196,
},
["Seele dominieren"] = {
232246,
},
["Zwölfsaitige Gitarre"] = {
232247,
232592,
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
["Teufelsmagieangriff"] = {
232259,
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
["Teufelsverderbtes Blut"] = {
232272,
},
["Motorisiertes Zahnrad im Uhrzeigersinn"] = {
232276,
},
["Zahnrad gegen Uhrzeigersinn"] = {
232280,
},
["Zu Elisande teleportieren"] = {
232281,
232284,
},
["Zahnrad im Uhrzeigersinn"] = {
232283,
},
["Dinotaumel"] = {
232285,
},
["Zu Kammern teleportieren"] = {
232286,
232287,
},
["Zu Gul'dan teleportieren"] = {
232291,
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
["Teufelsflammenschlag"] = {
232315,
},
["Teufelsflammenspeichel"] = {
232316,
232317,
232318,
232319,
232320,
},
["Diabolischen Folianten binden"] = {
232323,
},
["Gate Siege - Intro"] = {
232328,
},
["Gate Siege - Intro, Clean Up"] = {
232329,
},
["Uraltes Leuchtfeuer"] = {
232332,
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
232396,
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
["Scott's Fireball"] = {
232356,
},
["Magmafaust"] = {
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
["Die stechenden Winde"] = {
232373,
},
["Dunkle Reflexion"] = {
232374,
232386,
232388,
232390,
324094,
},
["Gletscherwelle"] = {
232376,
},
["Astrale Harmonie"] = {
232378,
},
["Dark Reflection Cosmetic"] = {
232389,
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
["Urzeitlicher Flammensäbler"] = {
232405,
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
232450,
232452,
},
["Blast das Mrgrglhjorn"] = {
232454,
},
["Nahtlose Instanz verlassen"] = {
232456,
},
["Teleport: Die Nachtfestung"] = {
232457,
232539,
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
["Dunkler Hass"] = {
232488,
},
["Camera 02 Aura - North Road"] = {
232489,
},
["Switch Camera"] = {
232490,
232524,
},
["Zeitwelle"] = {
232491,
},
["Brian's LFG Dungeon Teleport"] = {
232492,
},
["Flammenabsorption"] = {
232498,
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
["Kluftwurm"] = {
232519,
},
["Get Player Unit"] = {
232522,
233508,
234363,
},
["Boshafte Kriegsschildkröte"] = {
232523,
232525,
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
232569,
233295,
236880,
236885,
236955,
355495,
355496,
1253538,
1253539,
1253540,
1253541,
1253542,
1253543,
1253544,
1253908,
1294422,
},
["Glutregen"] = {
232574,
232634,
236921,
236929,
236934,
},
["Türschloss"] = {
232575,
},
["Healing Flume Totem Channel Visual"] = {
232576,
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
["Seelenprisma der Illidari"] = {
232607,
},
["Illidan Spawn Visual Helheim"] = {
232611,
},
["Hölzerner-Pepe-Schwimmer"] = {
232613,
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
["Nagetier von gewöhnlicher Größe"] = {
232648,
},
["Seelensplitterbetäubung"] = {
232651,
232655,
},
["Phänomenale Macht"] = {
232656,
267179,
280351,
361364,
},
["Teleport: Die Teufelshammer"] = {
232657,
},
["Paranoid"] = {
232658,
233292,
290021,
},
["Eine Nacht in Karazhan"] = {
232663,
},
["Schleichende Schatten"] = {
232664,
232672,
234369,
234370,
234382,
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
232702,
232703,
},
["Zu den Katakomben teleportieren"] = {
232704,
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
232722,
232723,
232732,
234547,
234548,
234809,
234821,
},
["Gallblähung"] = {
232726,
},
["Schwarzes Tor der Grube von Saron"] = {
232727,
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
234621,
244561,
247116,
247117,
247120,
287509,
},
["Sarukel anlocken"] = {
232746,
},
["Hydrasäure"] = {
232754,
234332,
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
["Teufelserkrankung"] = {
232812,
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
["Zornerfüllter Stoß"] = {
232858,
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
232867,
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
["Teleport: Prüfung der Tapferkeit"] = {
232892,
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
232905,
232913,
232916,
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
["D'Bynn"] = {
232980,
233541,
236560,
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
233004,
241990,
242012,
251414,
251418,
252013,
253611,
},
["Pandarenfassbinder beschwören"] = {
233014,
},
["Temp Fel Shader"] = {
233026,
},
["Finger abgespreizt"] = {
233027,
},
["Leichenverwahrung"] = {
233029,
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
233062,
233078,
},
["Fel-loc Hunter Flying"] = {
233063,
},
["Salut eines Champions"] = {
233069,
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
234814,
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
233139,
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
["Saat der Dunkelheit"] = {
233164,
233248,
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
["Dämonischer Aufruhr"] = {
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
["Schattenverblassen"] = {
233206,
234705,
239428,
239429,
239454,
},
["Sigryn beschwören"] = {
233207,
233208,
240397,
240503,
},
["Teufelssplittermeteore"] = {
233213,
235855,
247925,
},
["Teufelssplittermeteor"] = {
233214,
233216,
235853,
235854,
247924,
247926,
1247011,
1270409,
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
233226,
233227,
236110,
236111,
},
["Assassinennetz"] = {
233230,
},
["Leyschuppenkoi"] = {
233232,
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
237127,
237129,
237131,
363307,
365846,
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
233285,
238587,
238588,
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
233281,
233289,
233290,
235943,
1265804,
},
["Screen Effect - Red"] = {
233271,
},
["Glyphe 'Zwielichtwachstum'"] = {
233275,
233278,
},
["Screen Effect - B&W"] = {
233276,
},
["Zwielichtwachstum"] = {
233277,
},
["Zerschmetternde Nova"] = {
233283,
304228,
304229,
304230,
},
["Umbraldetonation"] = {
233284,
405016,
405036,
405082,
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
["Lahme Grooves"] = {
233307,
233308,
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
["Durchnässter Haustierbedarf"] = {
233325,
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
["Ewiglebende Spore"] = {
233331,
},
["Höhlenmokassinschlange"] = {
233333,
},
["Junger Giftzahn"] = {
233335,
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
["Leygewobener fliegender Teppich"] = {
233364,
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
["Teufelsgebräu"] = {
233384,
233385,
243641,
},
["Bizarre Armee"] = {
233386,
233387,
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
233405,
233407,
251322,
251323,
465606,
465607,
},
["Der letzte Tanz"] = {
233412,
},
["Gebräuexplosion"] = {
233413,
233415,
233416,
239177,
239930,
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
233520,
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
["Antiserum verabreichen"] = {
233438,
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
["Fluch des Teufelsverderbers"] = {
233474,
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
["Macht zurückgeben"] = {
233492,
},
["Kill Credit: Kneel to Maximillian"] = {
233493,
},
["Unstable Affliction - Contagion"] = {
233494,
},
["Mists Timewalking Marker"] = {
233495,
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
["Niederschmetternde Glut"] = {
233515,
233516,
233519,
},
["Sturmgebräufahne"] = {
233521,
},
["Teleport In Visual"] = {
233522,
},
["Fallschirmleine"] = {
233525,
},
["Durchtränkender Schlamm"] = {
233526,
233530,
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
["Verderbte Matrix"] = {
233556,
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
["Panik hervorrufen"] = {
233568,
233569,
233570,
237178,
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
["Ensemble: Kettenrüstung des schrecklichen Gladiators"] = {
233578,
},
["Ensemble: Drachenlederrüstung des schrecklichen Gladiators"] = {
233580,
},
["Fesselnde Flammen"] = {
233581,
233582,
},
["Neues Questziel"] = {
233587,
239329,
},
["Ensemble: Schreckensplattenrüstung des schrecklichen Gladiators"] = {
233588,
},
["Teufelslohendetonation"] = {
233593,
},
["Rotes Drachenkopfkostüm"] = {
233594,
},
["Rotes Drachenkörperkostüm"] = {
233598,
},
["Rotes Drachenschwanzkostüm"] = {
233599,
},
["Immunität gegen 'Panik hervorrufen'"] = {
233600,
},
["Teufelsmachtinfusion"] = {
233601,
},
["Ensemble: Teufelsgewebte Rüstung des schrecklichen Gladiators"] = {
233602,
},
["Ensemble: Eisenhautrüstung des schrecklichen Gladiators"] = {
233603,
},
["Ensemble: Lederrüstung des schrecklichen Gladiators"] = {
233604,
},
["Ensemble: Plattenrüstung des schrecklichen Gladiators"] = {
233605,
},
["Ensemble: Ringpanzerrüstung des schrecklichen Gladiators"] = {
233606,
},
["Ensemble: Satinrüstung des schrecklichen Gladiators"] = {
233607,
},
["Ensemble: Schuppenpanzerrüstung des schrecklichen Gladiators"] = {
233608,
},
["Ensemble: Seidenrüstung des schrecklichen Gladiators"] = {
233609,
},
["Ensemble: Kettenrüstung des erbitterten Gladiators"] = {
233610,
233611,
},
["Ensemble: Drachenlederrüstung des erbitterten Gladiators"] = {
233612,
233651,
},
["Ensemble: Schreckensplattenrüstung des erbitterten Gladiators"] = {
233613,
233653,
},
["Ensemble: Teufelsgewebte Rüstung des erbitterten Gladiators"] = {
233615,
233654,
},
["Item Visual - Katoom's Mask"] = {
233616,
},
["Ensemble: Eisenhautrüstung des erbitterten Gladiators"] = {
233617,
233655,
},
["Ensemble: Lederrüstung des erbitterten Gladiators"] = {
233618,
233656,
},
["Souls For The Soulstone: Soulstone Ping"] = {
233619,
},
["Seelen für den Seelenstein: Seelengeschoss"] = {
233622,
},
["Ensemble: Plattenrüstung des erbitterten Gladiators"] = {
233624,
233657,
},
["Ensemble: Ringpanzerrüstung des erbitterten Gladiators"] = {
233625,
233658,
},
["Tess ist in der Nähe"] = {
233627,
},
["Ensemble: Satinrüstung des erbitterten Gladiators"] = {
233628,
233659,
},
["Ensemble: Schuppenpanzerrüstung des erbitterten Gladiators"] = {
233630,
233660,
},
["Ensemble: Seidenrüstung des erbitterten Gladiators"] = {
233632,
233662,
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
["Teufelsgeborene Erneuerung"] = {
233645,
},
["Credit - Torvald Found"] = {
233646,
},
["Buddler"] = {
233647,
},
["Teufelsgeborene Wut"] = {
233648,
},
["Naxxy"] = {
233649,
},
["Hearthy"] = {
233650,
},
["Gestehen"] = {
233652,
233679,
234364,
},
["Cosmetic - Fel Ball Channeling"] = {
233661,
},
["Eisige Barriere"] = {
233667,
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
["Verstärkte lebende Bombe"] = {
233727,
233728,
233742,
233787,
233788,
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
["Gletscherblitz"] = {
233760,
259324,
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
["Conversation - Bloodtotem Shout"] = {
233779,
},
["Pyromantisches Kanalisieren"] = {
233780,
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
["Naschbär"] = {
233805,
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
["TEST DNT"] = {
233811,
},
["Trashy Cosmetic"] = {
233813,
233815,
233819,
},
["Horde War Effort Credit"] = {
233814,
},
["Leylinie"] = {
233817,
1307428,
},
["_JKL - Transform suppression test"] = {
233818,
},
["Ätzender Teufelsschlamm"] = {
233820,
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
["Virulente Infektion"] = {
233850,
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
233856,
234755,
241008,
316970,
316971,
316972,
319349,
319350,
319351,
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
233862,
233863,
233871,
233880,
237677,
},
["Entsenden"] = {
233864,
},
["Coilskar Brute - Build Troop"] = {
233865,
},
["Sprung zur Kammer von Eyir"] = {
233866,
233867,
},
["[DNT] Kill Credit - Dual Boss Scenario Complete"] = {
233870,
},
["Grimtotem Warrior - Build Troop"] = {
233875,
},
["Conversation - End RP"] = {
233876,
},
["Bindender Strahl"] = {
233877,
233878,
240628,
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
["Glücksbringende Hasenpfote"] = {
233893,
},
["Erstickende Finsternis"] = {
233894,
233895,
233901,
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
["Höllische Detonation"] = {
233900,
},
["Modriger Balg von Nythendra"] = {
233902,
},
["Weihen"] = {
233903,
236730,
236731,
236732,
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
377024,
404530,
407429,
407543,
411520,
463210,
1228303,
1242177,
1247181,
1301201,
},
["Ermächtigung der Matrix"] = {
233961,
},
["Ehrenwache beschwören"] = {
233968,
},
["Kam Xi'raff"] = {
233978,
233997,
281457,
},
["Zur Marsch teleportieren"] = {
233982,
233985,
233988,
238581,
},
["Hallende Pein"] = {
233983,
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
["Resonating Energy - Cosmetic Aura 02"] = {
234010,
},
["Frostbolt"] = {
234014,
},
["Quälender Ausbruch"] = {
234015,
431349,
431350,
431352,
452972,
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
["Abyssisches Wappen werfen"] = {
234024,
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
["Shadow of Mephistroth Cosmetic"] = {
234034,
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
["Fragment der Verderbnis"] = {
234041,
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
234059,
234062,
239482,
275144,
275147,
275148,
347461,
347462,
},
["Verbündeter Odyns"] = {
234070,
},
["Realitätsfraktur"] = {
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
234106,
234108,
},
["Schande"] = {
234109,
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
["Spritzendes Spalten"] = {
234129,
},
["Nach Stratholme reisen"] = {
234130,
},
["Nach Hause laufen"] = {
234132,
},
["Teufelsschnitzen"] = {
234133,
234135,
238310,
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
["Tech Art Test"] = {
234162,
},
["Schleim zertreten"] = {
234163,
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
["Intro Start"] = {
234181,
},
["Robe eines Schattenhammerkultisten"] = {
234182,
},
["Azsuna 01 - Update"] = {
234183,
},
["Gugel eines Schattenhammerkultisten"] = {
234184,
},
["Mantel eines Schattenhammerkultisten"] = {
234185,
},
["Sammelruf der Valarjar"] = {
234187,
},
["Aus dem Wasser"] = {
234190,
},
["Verschonung"] = {
234193,
355459,
},
["Frostiger Speichel"] = {
234194,
271858,
275973,
277826,
293055,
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
["Wassereinschluss"] = {
234231,
241433,
241434,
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
306453,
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
234264,
242217,
242219,
401399,
403782,
},
["Anhänger: Almai"] = {
234265,
},
["Zyklonsturm"] = {
234266,
234271,
234272,
},
["Hungernde Flamme"] = {
234269,
234284,
234285,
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
["Fleisch zu Staub"] = {
234290,
},
["Seelenmesser"] = {
234292,
234293,
236010,
338088,
},
["Armageddonregen"] = {
234295,
234309,
234310,
240832,
},
["Ping Warlock"] = {
234296,
},
["Faust der Gerechtigkeit"] = {
234299,
},
["Zeitflux"] = {
234302,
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
["\"Schatz\" rufen"] = {
234314,
234315,
},
["Summon Guardian - Vindicator Dran'aan"] = {
234321,
},
["Verteidiger Dran'aan"] = {
234322,
},
["Szenario abgeschlossen"] = {
234324,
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
["Zehrender Biss"] = {
234385,
},
["Erholen"] = {
234399,
378146,
413961,
},
["Cosmetic - Earth Beam"] = {
234403,
},
["Stein zu Staub"] = {
234404,
},
["Heilige Kluft"] = {
234408,
},
["Dunkelbombe"] = {
234409,
234411,
},
["Käfig der Legion öffnen"] = {
234410,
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
234417,
234418,
236674,
240396,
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
["Aura des Verfalls"] = {
234421,
234422,
241743,
363569,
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
234449,
1261691,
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
["Psychokrallen"] = {
234461,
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
["Belobigung der Klaxxi"] = {
234502,
},
["Belobigung der Shado-Pan"] = {
234503,
},
["Belobigung des Goldenen Lotus"] = {
234504,
},
["Belobigung der Himmlischen Erhabenen"] = {
234505,
},
["Belobigung des Sonnenhäscheransturms"] = {
234506,
},
["Belobigung der Offensive der Kirin Tor"] = {
234507,
},
["Belobigung der Ackerbauern"] = {
234509,
},
["Belobigung des Ordens der Wolkenschlange"] = {
234510,
},
["Belobigung der Herrschaftsoffensive"] = {
234511,
},
["Belobigung der Operation Schildwall"] = {
234512,
},
["Belobigung des Shado-Pan-Vorstoßes"] = {
234513,
},
["Belobigung der Angler"] = {
234514,
},
["Belobigung von Kaiser Shaohao"] = {
234515,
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
["Ordenshalle wählen"] = {
234552,
},
["Wahl: Magier"] = {
234553,
},
["Cancel: Summon Felbat (To Tomb of Sargeras)"] = {
234554,
},
["Ewiger Welpling"] = {
234555,
},
["Paradoxer Geist"] = {
234556,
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
["Hitze sammeln"] = {
234573,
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
["Earth Shock (Test: Small)"] = {
234581,
},
["Earth Shock (Test: Medium)"] = {
234582,
},
["Earth Shock (Test: Large)"] = {
234583,
},
["Earth Shock (Test: Finisher)"] = {
234584,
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
["Teufelsschlamm"] = {
234619,
},
["Teufelsenergieentladung"] = {
234628,
234629,
234630,
234634,
234635,
234636,
234655,
},
["Zeit zum Spielen!"] = {
234638,
},
["Welpen freilassen"] = {
234639,
387051,
},
["Adopted Puppies Despawn"] = {
234641,
},
["Die Verheerte Küste (Teleport)"] = {
234642,
235553,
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
244908,
},
["Schiff bauen"] = {
234647,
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
["Saruans Entschlossenheit"] = {
234653,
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
["Schreckensstrahl"] = {
234660,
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
234674,
234675,
},
["Verzerrte Reflexion"] = {
234676,
234678,
316442,
316443,
},
["Cancel/Complete Scene - Artifact Trait Unlock"] = {
234684,
},
["Anhänger: Etrigg/Darius"] = {
234688,
},
["Schattenbruch"] = {
234694,
322564,
322566,
322571,
424493,
431299,
},
["Val'sharah Assault - Conversation"] = {
234697,
},
["Play Scene - Maximillian Artifact Unlock"] = {
234706,
},
["Rammals Hintergedanke"] = {
234710,
234711,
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
["Ensemble: Kettenrüstung des stolzen Gladiators"] = {
234729,
234753,
},
["Bemerkbar machen"] = {
234730,
},
["Wasserbombe für festliche Anlässe"] = {
234731,
},
["Ensemble: Drachenlederrüstung des stolzen Gladiators"] = {
234732,
234754,
},
["Ensemble: Schreckensplattenrüstung des stolzen Gladiators"] = {
234733,
234757,
},
["Ausgeliehenes Rauchpulver"] = {
234734,
234778,
234779,
},
["Ensemble: Teufelsgewebte Rüstung des stolzen Gladiators"] = {
234735,
234759,
},
["Relativ verstohlen"] = {
234736,
},
["Ritual Effects Aura"] = {
234737,
},
["Ensemble: Eisenhautrüstung des stolzen Gladiators"] = {
234738,
234760,
},
["Ensemble: Lederrüstung des stolzen Gladiators"] = {
234739,
234766,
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
["Portal: Crimson Thicket (Teleport)"] = {
234742,
},
["Portal Effect: Crimson Thicket"] = {
234743,
},
["Portal: Das Purpurdickicht"] = {
234744,
},
["Ensemble: Plattenrüstung des stolzen Gladiators"] = {
234748,
234767,
},
["Ensemble: Ringpanzerrüstung des stolzen Gladiators"] = {
234749,
234768,
},
["Ensemble: Satinrüstung des stolzen Gladiators"] = {
234750,
234769,
},
["Ensemble: Schuppenpanzerrüstung des stolzen Gladiators"] = {
234751,
234770,
},
["Ensemble: Seidenrüstung des stolzen Gladiators"] = {
234752,
234771,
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
["Dinomojo"] = {
234781,
},
["Holy Ritual - Cosmetic (Short Cast)"] = {
234782,
},
["Kleiner Flammenatem"] = {
234785,
},
["Anhängerverwaltung"] = {
234787,
},
["Feger beschwören"] = {
234788,
234789,
259901,
263033,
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
234817,
234819,
234824,
234830,
},
["Rasende Glut"] = {
234825,
234826,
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
["Maraads letzter Atemzug"] = {
234848,
234862,
340458,
340459,
388018,
388019,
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
347062,
1288013,
},
["Bann der Schatten"] = {
234877,
236615,
},
["Ensemble: Kettenrüstung des tyrannischen Gladiators"] = {
234883,
234924,
},
["Ensemble: Drachenlederrüstung des tyrannischen Gladiators"] = {
234887,
234925,
},
["Inquisitor beschwören"] = {
234888,
},
["Zorn der Schöpfer"] = {
234891,
234896,
234917,
235014,
236432,
236433,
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
["Ensemble: Schreckensplattenrüstung des tyrannischen Gladiators"] = {
234907,
234926,
},
["Ensemble: Teufelsgewebte Rüstung des tyrannischen Gladiators"] = {
234909,
234927,
},
["Ensemble: Satinrüstung des tyrannischen Gladiators"] = {
234910,
234934,
},
["Ensemble: Eisenhautrüstung des tyrannischen Gladiators"] = {
234911,
234928,
},
["Ensemble: Lederrüstung des tyrannischen Gladiators"] = {
234912,
234930,
},
["Darius Crowley"] = {
234913,
234914,
234915,
234916,
},
["Ensemble: Plattenrüstung des tyrannischen Gladiators"] = {
234918,
234932,
},
["Ensemble: Ringpanzerrüstung des tyrannischen Gladiators"] = {
234919,
234933,
},
["Ensemble: Schuppenpanzerrüstung des tyrannischen Gladiators"] = {
234921,
234935,
},
["Ensemble: Seidenrüstung des tyrannischen Gladiators"] = {
234923,
234936,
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
["Ensemble: Seidenrüstung des bösartigen Gladiators"] = {
234940,
},
["Wartet auf einen Ballon"] = {
234941,
},
["Ensemble: Schuppenpanzerrüstung des bösartigen Gladiators"] = {
234942,
},
["Ensemble: Plattenrüstung des bösartigen Gladiators"] = {
234943,
},
["Balloon: Find Players"] = {
234944,
},
["Ensemble: Eisenhautrüstung des bösartigen Gladiators"] = {
234945,
},
["Ballon besteigen"] = {
234947,
},
["Ensemble: Lederrüstung des bösartigen Gladiators"] = {
234948,
},
["Ensemble: Drachenlederrüstung des bösartigen Gladiators"] = {
234949,
},
["Ensemble: Satinrüstung des bösartigen Gladiators"] = {
234950,
},
["Ensemble: Teufelsgewebte Rüstung des bösartigen Gladiators"] = {
234951,
},
["Ensemble: Ringpanzerrüstung des bösartigen Gladiators"] = {
234952,
},
["Ensemble: Schreckensplattenrüstung des bösartigen Gladiators"] = {
234953,
},
["Ensemble: Kettenrüstung des bösartigen Gladiators"] = {
234954,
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
["Dämonische Desintegration"] = {
234959,
},
["Rüpelhaftes Verhalten"] = {
234965,
},
["Zauberstab der Bannung"] = {
234966,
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
["Lunardurchdringung"] = {
234995,
},
["Umbraldurchdringung"] = {
234996,
},
["Intro zur Verheerten Küste starten"] = {
234997,
243588,
},
["Astrale Säuberung"] = {
234998,
},
["Materialisierter Geist"] = {
234999,
},
["Eiserner Schutz"] = {
235003,
235006,
},
["Verstärkter Dämonensklave"] = {
235004,
235010,
},
["Skelettboss beschwören"] = {
235005,
},
["Preis des Fortschritts"] = {
235011,
235012,
1233429,
},
["Skeleton Boss Summon - 02"] = {
235013,
},
["Birne benutzen"] = {
235015,
235016,
},
["Schwärender Karbunkel"] = {
235017,
235018,
},
["Initiative des Meisterassassinen"] = {
235022,
235027,
},
["Titanisches Bollwerk"] = {
235028,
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
["Introflug"] = {
235032,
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
["X'onis Umarmung"] = {
235039,
235040,
},
["Rudeltaktiken"] = {
235043,
260224,
321014,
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
235053,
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
["Skorn"] = {
235097,
},
["Ballon rufen: Sturmheim"] = {
235098,
},
["Dispel Magic"] = {
235101,
},
["Cosmetic Spawn - Shadow Portal In"] = {
235104,
281474,
},
["Netherschrecken"] = {
235110,
},
["Qualmende Höllenbestie"] = {
235112,
},
["Spirituelle Barriere"] = {
235113,
235620,
235732,
235734,
},
["Portal: The Dalaran Spire (Teleport)"] = {
235116,
},
["Portal Effect: The Dalaran Spire"] = {
235118,
},
["Ausbrechende Schreckensflamme"] = {
235120,
},
["Angriff der Legion"] = {
235122,
},
["Portal: Dalaranspitze"] = {
235124,
236231,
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
["Arsenal: Waffen des bösartigen Gladiators"] = {
235129,
},
["Ballon rufen: Azsuna"] = {
235131,
},
["Teleport: Faronaar"] = {
235132,
},
["Arsenal: Waffen des tyrannischen Gladiators"] = {
235134,
235135,
},
["Ballon rufen: Kristallsangwald"] = {
235136,
},
["Arsenal: Waffen des stolzen Gladiators"] = {
235137,
235141,
},
["Agathas Rache"] = {
235140,
},
["Arsenal: Waffen des erbitterten Gladiators"] = {
235142,
235144,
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
235156,
235157,
},
["Ballon rufen: Nagrand"] = {
235158,
},
["Teufelskristallfragment"] = {
235168,
},
["Archimondes wiedergeborener Hass"] = {
235169,
235188,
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
235200,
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
["Agathas Wut"] = {
235212,
},
["Spukbeschwörungsgeschoss"] = {
235217,
},
["Blutsog"] = {
235222,
235232,
235262,
264108,
287594,
287661,
373729,
373744,
373747,
429603,
429608,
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
235230,
235236,
235237,
},
["Direkter Schaden"] = {
235231,
},
["Raemien verschwindet"] = {
235234,
},
["Schattenstich"] = {
235241,
235242,
455937,
455938,
},
["Anhänger: Aelthalyste"] = {
235243,
},
["Sporeggium"] = {
235258,
},
["Teufelslavaschlag"] = {
235259,
235261,
},
["Streng riechender Trüffel"] = {
235260,
235264,
1232260,
},
["Pilzlebenshalm"] = {
235265,
},
["Masseninstabilität"] = {
235267,
243243,
243266,
},
["Lunargeist"] = {
235268,
},
["Raufrostkappe"] = {
235269,
},
["Lunargeist (Katze)"] = {
235270,
},
["Überrest der Hoffnung"] = {
235272,
235293,
235295,
235301,
241604,
248739,
332401,
},
["Gravitationsspirale"] = {
235273,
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
["Sack mit Heilsporen"] = {
235292,
},
["Schattenkuppel"] = {
235294,
},
["Endlose Qual"] = {
235296,
235298,
},
["Gletscherpanzer"] = {
235297,
},
["Amboss & Daube"] = {
235299,
235300,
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
["Der Gefangene der Legion"] = {
235305,
247174,
},
["Gezackte Knochenflügel"] = {
235306,
235307,
},
["Shadowspawn Spawn Aura"] = {
235312,
},
["Lodernde Barriere"] = {
235313,
235314,
255714,
255715,
295238,
295239,
414662,
1265927,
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
235769,
235770,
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
235423,
},
["Seelenfragment aus den Bedienstetenunterkünften"] = {
235421,
},
["Seelenfragment aus dem Opernsaal"] = {
235422,
},
["Teufelswutstrahl"] = {
235425,
235561,
235562,
235566,
},
["Aufsteigender Drache"] = {
235426,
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
235446,
235447,
235456,
235457,
235525,
237563,
239130,
239214,
240020,
240906,
243982,
329461,
329462,
329463,
329464,
333020,
336868,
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
["Prismatische Barriere"] = {
235450,
414663,
1239672,
1240881,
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
235472,
241382,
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
["Geist der Finsterflamme"] = {
235524,
235543,
235551,
337541,
337542,
337543,
},
["[DNT] Kill Credit - Healer Scenario Complete"] = {
235526,
},
["Teleport - Imp Mother's Den"] = {
235527,
237660,
},
["Titanische Ermächtigung"] = {
235528,
315793,
315808,
315858,
316451,
372719,
384999,
408183,
},
["Mächtiger Funke"] = {
235529,
297831,
297832,
297836,
297851,
301947,
301949,
304047,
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
["Anmut des Schöpfers"] = {
235534,
},
["Hunter in the Hub"] = {
235535,
},
["Rogue in the Hub"] = {
235537,
},
["Kraft des Dämons"] = {
235538,
1250230,
},
["Flight Escape Fade"] = {
235539,
},
["Fliegende Flucht"] = {
235540,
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
["Todesmarsch"] = {
235556,
},
["Teleport to Healer Scenario [DNT]"] = {
235557,
},
["Schädelblumes Hämostase"] = {
235558,
},
["Hämostase"] = {
235559,
273946,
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
235569,
241624,
241635,
},
["Schläger reiten"] = {
235570,
},
["Creature: Epic Flight Form (NE)"] = {
235571,
},
["Hammer der Auslöschung"] = {
235573,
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
235578,
443031,
443042,
443053,
443061,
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
["Verblassen abgeschlossen"] = {
235591,
},
["Eisiges Herz"] = {
235592,
299819,
299848,
342905,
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
["Eisiger Kern der Gemahlin"] = {
235605,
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
235627,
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
1305367,
1305368,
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
["Teufelswutflamme"] = {
235663,
},
["Lipophile Alkaloide"] = {
235666,
},
["Explodierender Hase!"] = {
235669,
235683,
235792,
},
["Spawn-in Stalker Visual"] = {
235674,
},
["Explosive Sporen"] = {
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
235689,
235790,
},
["Gyrostabilisator MK II"] = {
235691,
},
["Mal des Meisters"] = {
235695,
235699,
235703,
},
["Mal der Vielseitigen"] = {
235696,
235700,
235704,
},
["Mal der Schnellen"] = {
235697,
235701,
235705,
},
["Mal der Tödlichen"] = {
235698,
235702,
235706,
},
["Aufgeladene Karte"] = {
235709,
},
["Artefaktschlag"] = {
235710,
},
["Zeitumlenkung"] = {
235711,
236298,
236299,
},
["Gyrostabilisierung"] = {
235712,
},
["Rins Obdach"] = {
235719,
235750,
281301,
},
["Ruinenarchäologe"] = {
235720,
},
["Der Mantel des Alphas"] = {
235721,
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
235731,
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
235741,
},
["Complete Bombing Scene 2"] = {
235743,
},
["Complete Bombing Scene"] = {
235744,
},
["Schockblitz"] = {
235745,
463800,
463803,
470056,
470064,
470129,
474712,
},
["Holzschmettern"] = {
235751,
},
["Schneidiger Schädelstrahler"] = {
235753,
},
["Derber Schädelstrahler"] = {
235754,
},
["Kettenschädelstrahler"] = {
235755,
},
["Schwerer Schädelstrahler"] = {
235756,
},
["Robuster Liebesschwindler"] = {
235759,
},
["Runenrücksetzungs-Tracker"] = {
235760,
},
["Kommandozentrale beschwören"] = {
235763,
},
["Dunkelsporenmanarochen"] = {
235764,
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
["Reaves' aufladbare Batterie"] = {
235775,
},
["Bauplan: Reaves' aufladbare Batterie"] = {
235779,
},
["Regenschauer"] = {
235781,
252154,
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
235794,
235795,
},
["Zwielichttotem"] = {
235814,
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
["Zwielichtwoge"] = {
235856,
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
["Alexstraszas Zorn"] = {
235870,
334277,
},
["Schattenbeschwörung"] = {
235871,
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
["Teuflisches Ätzen"] = {
235901,
},
["Guard Points Driver"] = {
235902,
},
["Dämonische Inspiration"] = {
235908,
235909,
386858,
386861,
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
["Pyrotexzündgewebe"] = {
235940,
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
["Knochenkäfig"] = {
235952,
},
["Zorn der Sonne"] = {
235953,
235954,
235955,
236423,
},
["Teufelsschlinge"] = {
235957,
235958,
235959,
235960,
235962,
235970,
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
["Velens Blick in die Zukunft"] = {
235966,
235967,
},
["Greifende Dunkelheit"] = {
235968,
458099,
},
["Zerschmetternder Schrei"] = {
235969,
236515,
236772,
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
235989,
236011,
236065,
238018,
238570,
1243811,
1243813,
1243819,
1255898,
},
["Nährendes Toxin"] = {
235990,
},
["Kil'jaedens brennender Wunsch"] = {
235991,
235999,
236062,
237665,
},
["Giftsalve"] = {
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
["Cosmetic Fel Orb"] = {
235994,
},
["Dieser Typ ist 'ne Schildkröte"] = {
235997,
},
["Antlitz des Schreckens"] = {
236003,
242668,
242677,
269957,
273433,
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
444704,
458067,
},
["Damrul Fight - Begin Fighting"] = {
236022,
},
["Verderbnis aufheben"] = {
236024,
236643,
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
["Frenetische Geschwindigkeit"] = {
236058,
236060,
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
236073,
236074,
},
["Verdorrte Seele"] = {
236076,
346913,
},
["Schattensangs Unterstützung"] = {
236078,
236079,
},
["Ship Spawned"] = {
236082,
},
["Asche zu Staub"] = {
236106,
383283,
383300,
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
["Ernten und Säen"] = {
236114,
281494,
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
["Wichtelenergieaura"] = {
236136,
},
["Teufelsverderbt"] = {
236137,
239088,
239444,
250631,
},
["Jeremy's Flight Aura"] = {
236139,
},
["Feuerwichtelüberladung"] = {
236140,
236143,
},
["Häscherexplosion"] = {
236141,
},
["Meisterlicher Gestaltwandler"] = {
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
["Seuchenbereich"] = {
236161,
236163,
243095,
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
236174,
236176,
281496,
},
["Flammenhäscher"] = {
236175,
236223,
},
["Sonnenhäscher"] = {
236182,
236225,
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
236197,
236210,
236211,
242468,
242472,
242566,
},
["Ergebenheit des Erweckers"] = {
236199,
236200,
281495,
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
1251828,
1251833,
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
["~Kriecherlager - alle getötet"] = {
236267,
},
["Schattenwichtelüberladung"] = {
236269,
236274,
236275,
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
["Mobile Yaksalberei"] = {
236284,
},
["Tylarr Gronnden"] = {
236285,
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
259035,
},
["Körperloser Schuss"] = {
236304,
236305,
236306,
237570,
248911,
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
["Sternenbrand"] = {
236329,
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
["Geist zerschmettern"] = {
236340,
241566,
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
236354,
236355,
236356,
244607,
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
["Teufelsrachentoxin"] = {
236372,
},
["Schattenreflexion: Klagen"] = {
236378,
},
["Leidgeplagtes Heulen"] = {
236381,
241564,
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
236390,
238434,
},
["Letzte Runde"] = {
236391,
236392,
242684,
468942,
468945,
468949,
468952,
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
["Energieanzeige der Aegis"] = {
236421,
},
["Aegis entladen"] = {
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
["Create Shipment - Troop - Mage - Guardians"] = {
236443,
},
["Build Troop - Mage Guardian"] = {
236444,
},
["Knochenschürze des Schlächters"] = {
236446,
236447,
},
["Verstärkungsprotokoll"] = {
236450,
},
["Lord Commander Alexius Spawn Taunt Conversation"] = {
236451,
},
["Rache des Hausmeisters"] = {
236452,
236453,
},
["Fließende Energie"] = {
236457,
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
236478,
236479,
},
["Glevensturm"] = {
236480,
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
["Eine Erzählung von Odyn entdecken"] = {
236495,
},
["Schattenreflexion: Bösartig"] = {
236498,
},
["Blendender Glanz"] = {
236499,
},
["Bösartige Reflexion"] = {
236500,
},
["Gezeitenbringer"] = {
236501,
236502,
},
["Dämonenessenzabsorber"] = {
236503,
},
["Exitus"] = {
236507,
236595,
236673,
236678,
242620,
449634,
},
["Eine Erzählung der Valarjar entdecken"] = {
236508,
},
["Knochenkäfigrüstung"] = {
236513,
},
["Mondbrand"] = {
236518,
236519,
},
["Giftige Sporen"] = {
236524,
244338,
308279,
373761,
},
["Entsteinern"] = {
236525,
},
["Welle der Dunkelheit"] = {
236528,
334187,
334243,
},
["Zwielichtgleve"] = {
236529,
236541,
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
["Zerschlagende Verdammnis"] = {
236542,
236563,
236564,
},
["Verdammte Zerschlagung"] = {
236544,
236567,
236568,
},
["Zeks Exterminatus"] = {
236545,
236546,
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
["Schleier des Betrügers"] = {
236555,
241983,
242696,
},
["Elementarsturm"] = {
236558,
392768,
},
["Fesseln der Illidari"] = {
236559,
236576,
},
["Cosmetic - Army of the Dead Channel"] = {
236565,
240012,
},
["Ansturm der Wächterin"] = {
236569,
236609,
},
["Cosmetic - Army of the Dead - 2 - Periodic Effect"] = {
236570,
},
["Schattenhafte Klingen"] = {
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
["Erkennen von Dämonenseelen"] = {
236578,
},
["Säurewoge"] = {
236582,
236583,
236587,
},
["Bösartige Pein"] = {
236597,
236631,
244392,
},
["Seelenschmerz"] = {
236602,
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
236627,
238673,
240839,
},
["Amplifikation"] = {
236628,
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
["Saftige Peitscher"] = {
236639,
},
["Toxisches Harz"] = {
236640,
239037,
},
["Teufelszertrümmern"] = {
236642,
},
["Gold"] = {
236648,
246829,
308005,
384520,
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
["Eisrufer"] = {
236662,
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
["Berstlingssprung"] = {
236680,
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
["Tödliches Kreischen"] = {
236697,
247678,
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
["Schattenreflexion: Eruptiv"] = {
236710,
},
["Eruptive Reflexion"] = {
236711,
},
["Lunarleuchtfeuer"] = {
236712,
},
["Lunarsperrfeuer"] = {
236717,
236726,
237351,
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
["Pustelseuche"] = {
236761,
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
["Hochexplosivfalle"] = {
236775,
236776,
236777,
},
["Transition to Battlefield"] = {
236778,
},
["7.2 Class Hall - Maximillian - Aqcuisition - Kickoff - Pickup Item"] = {
236779,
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
["Toxischer Einschlag"] = {
236793,
236794,
236796,
236808,
236809,
},
["Infernaler Einschlag"] = {
236795,
},
["Hoffnungslose Reflexion"] = {
237724,
},
["7.2 Class Hall - Maximillian of Northshire - Aqcuisition - 03 - Force Completion"] = {
236797,
},
["Rasender Einschlag"] = {
236798,
236799,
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
["Verrottende Schlinge"] = {
236811,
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
236834,
236835,
236836,
237094,
238465,
},
["Sonnenansturm"] = {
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
["Lodernder Boden"] = {
236842,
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
236875,
236886,
236894,
236913,
236914,
236932,
},
["Flämmlinge beschwören"] = {
236888,
236889,
236890,
236891,
236892,
384139,
384140,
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
1219034,
},
["Chaoswurf"] = {
236947,
},
["Weitreichender Speer"] = {
236948,
236972,
238448,
238449,
238450,
238451,
238453,
378950,
},
["Finstere Fangzähne"] = {
236952,
236954,
},
["Von der Allianz kontrolliertes Gebiet"] = {
236968,
},
["Capture Point 2"] = {
236976,
},
["Pat Test Frostbolt"] = {
236977,
},
["Uralte Besserung"] = {
236982,
},
["Sweeping Spear - Visual"] = {
236990,
},
["Haustierkampfdungeon: Todesminen"] = {
237003,
},
["Gletscherspeer"] = {
237004,
237005,
237012,
237026,
},
["Mod Scale 90-100%"] = {
237007,
322791,
345408,
372691,
},
["Beißender Splitter"] = {
237033,
},
["7.2 Broken Shore - Buildings - Mage Tower - Set Tracking Currency to 0"] = {
237065,
},
["Zurückschicken"] = {
237066,
273482,
292764,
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
1285472,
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
237179,
237182,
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
["Drake Barrier Visual"] = {
237248,
},
["Welpling der Blutbrut"] = {
237250,
},
["Welpling der Frostbrut"] = {
237251,
},
["Welpling der Fäulnisbrut"] = {
237252,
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
["Dünenaasfresser"] = {
237286,
},
["Alabasterhyäne"] = {
237287,
},
["Zügel der Onyxkriegshyäne"] = {
237288,
288378,
},
["Nach Xoroth zurückkehren"] = {
237289,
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
["Außer Rand und Band"] = {
237357,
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
["Planarriss"] = {
237370,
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
["Dornenfeger"] = {
237386,
},
["Verlockendes Aroma"] = {
237391,
242022,
},
["Cosmetic Ley-Powered Crystal Channel"] = {
237392,
},
["Ensemble: Seidenrüstung des rachgierigen Kämpfers"] = {
237402,
237404,
},
["Ensemble: Schuppenpanzerrüstung des rachgierigen Kämpfers"] = {
237405,
237406,
},
["Ensemble: Satinrüstung des rachgierigen Kämpfers"] = {
237407,
237408,
},
["Ensemble: Ringpanzerrüstung des rachgierigen Kämpfers"] = {
237409,
237410,
},
["Ensemble: Plattenrüstung des rachgierigen Kämpfers"] = {
237411,
237412,
},
["Ensemble: Lederrüstung des rachgierigen Kämpfers"] = {
237413,
237414,
},
["Ensemble: Eisenhautrüstung des rachgierigen Kämpfers"] = {
237415,
237416,
},
["Ensemble: Teufelsgewebte Rüstung des rachgierigen Kämpfers"] = {
237417,
237418,
},
["Ensemble: Schreckensplattenrüstung des rachgierigen Kämpfers"] = {
237419,
237420,
},
["Ensemble: Drachenlederrüstung des rachgierigen Kämpfers"] = {
237421,
237422,
},
["Ensemble: Kettenrüstung des rachgierigen Kämpfers"] = {
237423,
237424,
},
["Ensemble: Teufelsgewebte Rüstung des rachgierigen Gladiators"] = {
237425,
237426,
},
["Ensemble: Satinrüstung des rachgierigen Gladiators"] = {
237427,
237428,
},
["Ensemble: Seidenrüstung des rachgierigen Gladiators"] = {
237429,
237430,
},
["Ensemble: Lederrüstung des rachgierigen Gladiators"] = {
237431,
237432,
},
["Ensemble: Eisenhautrüstung des rachgierigen Gladiators"] = {
237433,
237434,
},
["Ensemble: Drachenlederrüstung des rachgierigen Gladiators"] = {
237435,
237436,
},
["Ensemble: Kettenrüstung des rachgierigen Gladiators"] = {
237437,
237438,
},
["Ensemble: Ringpanzerrüstung des rachgierigen Gladiators"] = {
237439,
237440,
},
["Ensemble: Schuppenpanzerrüstung des rachgierigen Gladiators"] = {
237441,
237442,
},
["Ensemble: Schreckensplattenrüstung des rachgierigen Gladiators"] = {
237443,
237444,
},
["Ensemble: Plattenrüstung des rachgierigen Gladiators"] = {
237445,
237446,
},
["Ensemble: Stoffrüstung des furchtlosen Kämpfers"] = {
237451,
237452,
},
["Ensemble: Plattenrüstung des furchtlosen Kämpfers"] = {
237455,
237456,
},
["Ensemble: Lederrüstung des furchtlosen Kämpfers"] = {
237457,
237458,
},
["Ensemble: Kettenrüstung des furchtlosen Kämpfers"] = {
237467,
237468,
},
["Ensemble: Teufelsgewebte Rüstung des furchtlosen Gladiators"] = {
237469,
237470,
},
["Ensemble: Satinrüstung des furchtlosen Gladiators"] = {
237471,
237472,
},
["Ensemble: Seidenrüstung des furchtlosen Gladiators"] = {
237473,
237474,
},
["Ensemble: Lederrüstung des furchtlosen Gladiators"] = {
237475,
237476,
},
["Ensemble: Eisenhautrüstung des furchtlosen Gladiators"] = {
237477,
237478,
},
["Ensemble: Drachenlederrüstung des furchtlosen Gladiators"] = {
237479,
237480,
},
["Ensemble: Kettenrüstung des furchtlosen Gladiators"] = {
237481,
237482,
},
["Ensemble: Ringpanzerrüstung des furchtlosen Gladiators"] = {
237483,
237484,
},
["Ensemble: Schuppenpanzerrüstung des furchtlosen Gladiators"] = {
237485,
237486,
},
["Ensemble: Schreckensplattenrüstung des furchtlosen Gladiators"] = {
237487,
237488,
},
["Ensemble: Plattenrüstung des furchtlosen Gladiators"] = {
237489,
237490,
},
["Ensemble: Teufelsgewebte Eliterüstung des furchtlosen Gladiators"] = {
237491,
237492,
},
["Ensemble: Elitesatinrüstung des furchtlosen Gladiators"] = {
237493,
237494,
},
["Ensemble: Eliteseidenrüstung des furchtlosen Gladiators"] = {
237495,
237496,
},
["Ensemble: Elitelederrüstung des furchtlosen Gladiators"] = {
237497,
237498,
},
["Ensemble: Eliteeisenhautrüstung des furchtlosen Gladiators"] = {
237499,
237500,
},
["Ensemble: Elitedrachenlederrüstung des furchtlosen Gladiators"] = {
237501,
237502,
},
["Ensemble: Elitekettenrüstung des furchtlosen Gladiators"] = {
237503,
237504,
},
["Ensemble: Eliteringpanzerrüstung des furchtlosen Gladiators"] = {
237505,
237506,
},
["Ensemble: Eliteschuppenpanzerrüstung des furchtlosen Gladiators"] = {
237507,
237508,
},
["Ensemble: Eliteschreckensplattenrüstung des furchtlosen Gladiators"] = {
237509,
237510,
},
["Ensemble: Eliteplattenrüstung des furchtlosen Gladiators"] = {
237511,
237512,
},
["Ensemble: Eliteteufelshautrüstung des furchtlosen Gladiators"] = {
237513,
237514,
},
["Ensemble: Teufelsgewebte Eliterüstung des rachgierigen Gladiators"] = {
237515,
237516,
},
["Ensemble: Elitesatinrüstung des rachgierigen Gladiators"] = {
237517,
237518,
},
["Ensemble: Eliteseidenrüstung des rachgierigen Gladiators"] = {
237519,
237520,
},
["Ensemble: Elitelederrüstung des rachgierigen Gladiators"] = {
237521,
237522,
},
["Ensemble: Eliteeisenhautrüstung des rachgierigen Gladiators"] = {
237523,
237524,
},
["Ensemble: Elitedrachenlederrüstung des rachgierigen Gladiators"] = {
237525,
237526,
},
["Ensemble: Elitekettenrüstung des rachgierigen Gladiators"] = {
237527,
237528,
},
["Ensemble: Eliteringpanzerrüstung des rachgierigen Gladiators"] = {
237529,
237530,
},
["Ensemble: Eliteschuppenpanzerrüstung des rachgierigen Gladiators"] = {
237531,
237532,
},
["Ensemble: Eliteschreckensplattenrüstung des rachgierigen Gladiators"] = {
237533,
237534,
},
["Ensemble: Eliteplattenrüstung des rachgierigen Gladiators"] = {
237535,
237536,
},
["Ensemble: Eliteteufelshautrüstung des rachgierigen Gladiators"] = {
237537,
237538,
},
["Ensemble: Teufelshautrüstung des rachgierigen Kämpfers"] = {
237539,
237540,
},
["Ensemble: Teufelshautrüstung des rachgierigen Gladiators"] = {
237541,
237542,
},
["Ensemble: Teufelshautrüstung des furchtlosen Gladiators"] = {
237545,
237546,
},
["In die Leere eintauchen"] = {
237551,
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
["Dämonische Verjüngung"] = {
237558,
},
["Hunter Mount Scenario"] = {
237559,
},
["Brandheißer Regen"] = {
237565,
237566,
237567,
237568,
},
["Ausführung des Rituals"] = {
237572,
},
["Brennende Schnelligkeit"] = {
237573,
237577,
237583,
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
["Schattenreflexion: Hoffnungslos"] = {
237590,
},
["Earth Cyclone Visual"] = {
237592,
},
["Luftelementarkanalisierung"] = {
237595,
},
["Sengende Verwundung"] = {
237596,
240293,
240294,
240295,
245857,
245858,
245859,
245861,
1253950,
1253953,
1255208,
1255335,
1255348,
1257701,
1257721,
1257722,
1257736,
1257745,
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
["Verwüstender Hieb"] = {
237599,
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
["Spektralgleve"] = {
237633,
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
237671,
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
237711,
237714,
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
["Lunardetonation"] = {
237782,
},
["~Ping Construct~"] = {
237783,
},
["Vantusrune: Der gefallene Avatar"] = {
237795,
237820,
},
["Vantusrune: Goroth"] = {
237796,
237821,
},
["Vantusrune: Die Schwestern des Mondes"] = {
237797,
237822,
},
["Vantusrune: Wachsame Maid"] = {
237798,
237823,
},
["Vantusrune: Harjatan"] = {
237799,
237824,
},
["Vantusrune: Kil'jaeden"] = {
237800,
237825,
},
["Vantusrune: Herrin Sassz'ine"] = {
237801,
237826,
},
["Vantusrune: Die trostlose Heerschar"] = {
237802,
237827,
},
["Vantusrune: Die dämonische Inquisition"] = {
237803,
237828,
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
237853,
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
["Tapferer Heiltrank"] = {
237875,
},
["Tapferer Rüstungstrank"] = {
237876,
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
238001,
},
["Teufelssogtotem"] = {
237903,
243224,
},
["Cosmetic - Red Ghost Aura State"] = {
237904,
},
["Verderbnisschild"] = {
237907,
},
["Runische Detonation"] = {
237908,
237910,
237911,
237912,
237914,
239021,
},
["Daumyrs Feuerflut"] = {
237915,
},
["\"We Ride!\" Complete Dummy"] = {
237916,
},
["Verfolgen"] = {
237938,
351090,
},
["Festgesetzt"] = {
237939,
362352,
472005,
},
["Totem der dämonischen Erdbindung"] = {
237942,
},
["Client Scene: All NPCs Cheer IGC"] = {
237944,
},
["Blut des Vaters"] = {
237945,
237946,
},
["Wissen der Ahnen"] = {
237949,
237952,
},
["Drogbargötze"] = {
237951,
237953,
237954,
237955,
},
["Fallschadensverringerung"] = {
237956,
274236,
},
["Dämonische Aegis"] = {
237957,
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
["Lichtremanenz"] = {
237994,
238028,
},
["Schäbiger Kopfknacker"] = {
237995,
},
["Schwelende Teufelsflamme"] = {
237996,
238000,
238003,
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
["Kataklysmische Machtnova"] = {
238005,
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
["Lichtechos"] = {
238035,
238037,
238041,
238311,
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
405300,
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
316473,
316481,
316484,
316510,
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
267611,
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
413750,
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
243234,
389242,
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
242981,
},
["Tyrannei der Schmerzen"] = {
238099,
242094,
},
["Engelsgnade"] = {
238100,
},
["Trübe Mixtur"] = {
238102,
240523,
240525,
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
242922,
},
["Unendliches Chaos"] = {
238110,
243011,
387522,
387547,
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
261021,
294332,
294333,
295005,
469638,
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
240606,
240607,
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
242712,
},
["Echos von Ohn'ara"] = {
238125,
},
["Raum und Zeit"] = {
238126,
240689,
240692,
},
["Funkenflug"] = {
238127,
},
["Gletschereruption"] = {
238128,
242851,
373556,
373559,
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
242400,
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
243241,
},
["Peitsche des Wahnsinns"] = {
238137,
240843,
344838,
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
240842,
334046,
334168,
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
242832,
},
["Präzision des Scharfrichters"] = {
238147,
242188,
262128,
272866,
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
243016,
},
["Gegenstand erstellen"] = {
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
["Pylon Beam"] = {
238244,
},
["Wildes Hauen"] = {
238250,
240547,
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
238300,
369336,
369337,
},
["Besänftigten Hochgeborenengeist beschwören"] = {
238301,
},
["Test Insignia"] = {
238308,
},
["~Mod Scale 100%~"] = {
238309,
},
["Lukratives Vorkommen beschwören"] = {
238314,
238404,
},
["Teufelsremanenz"] = {
238316,
238408,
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
["Teufelsechos"] = {
238416,
238417,
238419,
238420,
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
["7.2 Broken Shore: zto - Drogbar Fists (RKS)"] = {
238426,
},
["Anfordern"] = {
238427,
461044,
},
["Berstende Schreckensflamme"] = {
238429,
238430,
238455,
340796,
342560,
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
["Zänkisches Zornross des Netherfürsten"] = {
238452,
},
["Verfluchtes Zornross des Netherfürsten"] = {
238454,
},
["Schädel eines Grubenlords beschwören"] = {
238456,
},
["Horn beschwören"] = {
238457,
},
["Seelenrückstände"] = {
238459,
341191,
358495,
},
["Rune der Tapferkeit"] = {
238466,
},
["Licht des Traumwebers"] = {
238467,
},
["Teufelsgehärtete Schuppen"] = {
238471,
243184,
},
["Leben auslöschen"] = {
238472,
238475,
},
["Teufelsschuppen härten"] = {
238473,
},
["~AK~"] = {
238474,
},
["Geschwächte Schuppen"] = {
238476,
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
["Fesselnde Fiktion"] = {
238480,
},
["Teufelsross beschwören"] = {
238481,
},
["Betörende Biografie"] = {
238483,
238484,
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
["Schreckensstein"] = {
238498,
},
["Schattenmeister"] = {
238500,
},
["Fokussierte Schreckensflamme"] = {
238502,
238505,
},
["Fokussierte Schreckensexplosion"] = {
238503,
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
["Marsch der Verdorrten"] = {
238509,
238510,
238511,
238512,
},
["Wyrmzungentruhe werfen"] = {
238520,
238522,
},
["Mal des Widerstands"] = {
238521,
},
["Teufelsdornen"] = {
238523,
238524,
},
["Horse Race Portal Visual"] = {
238525,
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
["Getriebe schmieren"] = {
238534,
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
238546,
},
["Dämonische Heilung"] = {
238543,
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
["Wildbräu"] = {
238550,
},
["Festmahl des Jägers"] = {
238551,
},
["~Summon Intro War Eagle~"] = {
238554,
},
["Vantusrune: Das Grabmal des Sargeras"] = {
238555,
238577,
238578,
238579,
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
["Schwarze Galle"] = {
238563,
},
["~Guardian RP Aura~"] = {
238564,
},
["Teuflisch vergiftet"] = {
238565,
},
["Bat Handler - Chain Wild Felwing"] = {
238567,
},
["Geistesqual"] = {
238584,
316711,
316713,
},
["Hasserfüllter Schlag"] = {
238586,
251626,
253613,
},
["Finsterer Handel"] = {
238591,
267407,
267409,
273405,
273406,
442184,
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
["Wurmfluch"] = {
238626,
238628,
238629,
},
["Doug Test - new Spell"] = {
238631,
},
["Doug test - new spell for visuals"] = {
238632,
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
["IAQ-Plündern"] = {
238640,
},
["Ryanna anpingen"] = {
238644,
},
["Wilder Geist"] = {
238658,
328520,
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
428816,
428907,
428915,
428918,
},
["Lautlose Lyrik"] = {
238678,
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
238691,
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
["Ensemble: Teufelsgewebte Rüstung des kataklysmischen Gladiators"] = {
238704,
},
["Ensemble: Satinrüstung des kataklysmischen Gladiators"] = {
238706,
},
["Ensemble: Seidenrüstung des kataklysmischen Gladiators"] = {
238708,
},
["Ensemble: Lederrüstung des kataklysmischen Gladiators"] = {
238710,
},
["Ensemble: Drachenlederrüstung des kataklysmischen Gladiators"] = {
238712,
},
["Ensemble: Kettenrüstung des kataklysmischen Gladiators"] = {
238714,
},
["Ensemble: Ringpanzerrüstung des kataklysmischen Gladiators"] = {
238716,
},
["Ensemble: Schuppenpanzerrüstung des kataklysmischen Gladiators"] = {
238718,
},
["Ensemble: Schreckensplattenrüstung des kataklysmischen Gladiators"] = {
238720,
},
["Ensemble: Plattenrüstung des kataklysmischen Gladiators"] = {
238722,
},
["Ensemble: Teufelsgewebte Eliterüstung des kataklysmischen Gladiators"] = {
238724,
},
["Ensemble: Elitesatinrüstung des kataklysmischen Gladiators"] = {
238726,
},
["Ensemble: Eliteseidenrüstung des kataklysmischen Gladiators"] = {
238728,
},
["Ensemble: Elitelederrüstung des kataklysmischen Gladiators"] = {
238730,
},
["Ensemble: Elitedrachenlederrüstung des kataklysmischen Gladiators"] = {
238732,
},
["Ensemble: Elitekettenrüstung des kataklysmischen Gladiators"] = {
238734,
},
["Ensemble: Eliteringpanzerrüstung des kataklysmischen Gladiators"] = {
238736,
},
["Ensemble: Eliteschuppenpanzerrüstung des kataklysmischen Gladiators"] = {
238738,
},
["Ensemble: Eliteschreckensplattenrüstung des kataklysmischen Gladiators"] = {
238740,
},
["Ensemble: Eliteplattenrüstung des kataklysmischen Gladiators"] = {
238742,
},
["Ensemble: Teufelsgewebte Rüstung des ruchlosen Gladiators"] = {
238744,
},
["Ensemble: Satinrüstung des ruchlosen Gladiators"] = {
238746,
},
["Ensemble: Seidenrüstung des ruchlosen Gladiators"] = {
238748,
},
["Ensemble: Lederrüstung des ruchlosen Gladiators"] = {
238750,
},
["Ensemble: Drachenlederrüstung des ruchlosen Gladiators"] = {
238752,
},
["Ensemble: Kettenrüstung des ruchlosen Gladiators"] = {
238754,
},
["Ensemble: Ringpanzerrüstung des ruchlosen Gladiators"] = {
238756,
},
["Ensemble: Schuppenpanzerrüstung des ruchlosen Gladiators"] = {
238758,
},
["Ensemble: Schreckensplattenrüstung des ruchlosen Gladiators"] = {
238760,
},
["Ensemble: Eliteplattenrüstung des ruchlosen Gladiators"] = {
238762,
},
["Ensemble: Teufelsgewebte Eliterüstung des ruchlosen Gladiators"] = {
238764,
},
["Ensemble: Elitesatinrüstung des ruchlosen Gladiators"] = {
238766,
},
["Ensemble: Eliteseidenrüstung des ruchlosen Gladiators"] = {
238768,
},
["Ensemble: Elitelederrüstung des ruchlosen Gladiators"] = {
238770,
},
["Ensemble: Elitedrachenlederrüstung des ruchlosen Gladiators"] = {
238772,
},
["Ensemble: Elitekettenrüstung des ruchlosen Gladiators"] = {
238774,
},
["Ensemble: Eliteringpanzerrüstung des ruchlosen Gladiators"] = {
238776,
},
["Ensemble: Eliteschuppenpanzerrüstung des ruchlosen Gladiators"] = {
238778,
},
["Ensemble: Eliteschreckensplattenrüstung des ruchlosen Gladiators"] = {
238780,
},
["Ensemble: Plattenrüstung des ruchlosen Gladiators"] = {
238782,
},
["Ensemble: Teufelsgewebte Rüstung des boshaften Gladiators"] = {
238784,
},
["Ensemble: Satinrüstung des boshaften Gladiators"] = {
238786,
},
["Ensemble: Seidenrüstung des boshaften Gladiators"] = {
238788,
},
["Ensemble: Lederrüstung des boshaften Gladiators"] = {
238790,
},
["Ensemble: Drachenlederrüstung des boshaften Gladiators"] = {
238792,
},
["Ensemble: Kettenrüstung des boshaften Gladiators"] = {
238794,
},
["Ensemble: Ringpanzerrüstung des boshaften Gladiators"] = {
238796,
},
["Ensemble: Schuppenpanzerrüstung des boshaften Gladiators"] = {
238798,
},
["Ensemble: Schreckensplattenrüstung des boshaften Gladiators"] = {
238800,
},
["Ensemble: Plattenrüstung des boshaften Gladiators"] = {
238802,
},
["Ensemble: Teufelsgewebte Rüstung des blutrünstigen Gladiators"] = {
238804,
},
["Ensemble: Satinrüstung des blutrünstigen Gladiators"] = {
238806,
},
["Ensemble: Seidenrüstung des blutrünstigen Gladiators"] = {
238808,
},
["Ensemble: Lederrüstung des blutrünstigen Gladiators"] = {
238810,
},
["Ensemble: Drachenlederrüstung des blutrünstigen Gladiators"] = {
238812,
},
["Ensemble: Kettenrüstung des blutrünstigen Gladiators"] = {
238814,
},
["Ensemble: Ringpanzerrüstung des blutrünstigen Gladiators"] = {
238816,
},
["Ensemble: Schuppenpanzerrüstung des blutrünstigen Gladiators"] = {
238818,
},
["Ensemble: Schreckensplattenrüstung des blutrünstigen Gladiators"] = {
238820,
},
["Ensemble: Plattenrüstung des blutrünstigen Gladiators"] = {
238822,
},
["Ensemble: Teufelsgewebte Rüstung des zornerfüllten Gladiators"] = {
238824,
},
["Ensemble: Satinrüstung des zornerfüllten Gladiators"] = {
238826,
},
["Ensemble: Seidenrüstung des zornerfüllten Gladiators"] = {
238828,
},
["Ensemble: Lederrüstung des zornerfüllten Gladiators"] = {
238830,
},
["Ensemble: Drachenlederrüstung des zornerfüllten Gladiators"] = {
238832,
},
["Ensemble: Kettenrüstung des zornerfüllten Gladiators"] = {
238834,
},
["Ensemble: Ringpanzerrüstung des zornerfüllten Gladiators"] = {
238836,
},
["Ensemble: Schuppenpanzerrüstung des zornerfüllten Gladiators"] = {
238838,
},
["Ensemble: Schreckensplattenrüstung des zornerfüllten Gladiators"] = {
238840,
},
["Ensemble: Plattenrüstung des zornerfüllten Gladiators"] = {
238842,
},
["Ensemble: Teufelsgewebte Rüstung des unerbittlichen Gladiators"] = {
238844,
},
["Ensemble: Satinrüstung des unerbittlichen Gladiators"] = {
238846,
},
["Ensemble: Seidenrüstung des unerbittlichen Gladiators"] = {
238848,
},
["Ensemble: Lederrüstung des unerbittlichen Gladiators"] = {
238850,
},
["Ensemble: Drachenlederrüstung des unerbittlichen Gladiators"] = {
238852,
},
["Ensemble: Kettenrüstung des unerbittlichen Gladiators"] = {
238854,
},
["Ensemble: Ringpanzerrüstung des unerbittlichen Gladiators"] = {
238856,
},
["Ensemble: Schuppenpanzerrüstung des unerbittlichen Gladiators"] = {
238858,
},
["Ensemble: Schreckensplattenrüstung des unerbittlichen Gladiators"] = {
238860,
},
["Ensemble: Plattenrüstung des unerbittlichen Gladiators"] = {
238862,
},
["Ensemble: Teufelsgewebte Rüstung des wütenden Gladiators"] = {
238864,
},
["Ensemble: Satinrüstung des wütenden Gladiators"] = {
238866,
},
["Ensemble: Seidenrüstung des wütenden Gladiators"] = {
238868,
},
["Ensemble: Lederrüstung des wütenden Gladiators"] = {
238870,
},
["Ensemble: Drachenlederrüstung des wütenden Gladiators"] = {
238872,
},
["Ensemble: Kettenrüstung des wütenden Gladiators"] = {
238874,
},
["Ensemble: Ringpanzerrüstung des wütenden Gladiators"] = {
238876,
},
["Ensemble: Schuppenpanzerrüstung des wütenden Gladiators"] = {
238878,
},
["Ensemble: Schreckensplattenrüstung des wütenden Gladiators"] = {
238880,
},
["Ensemble: Plattenrüstung des wütenden Gladiators"] = {
238882,
},
["Ensemble: Teufelsgewebte Rüstung des tödlichen Gladiators"] = {
238884,
},
["Ensemble: Satinrüstung des tödlichen Gladiators"] = {
238886,
},
["Ensemble: Seidenrüstung des tödlichen Gladiators"] = {
238888,
},
["Ensemble: Lederrüstung des tödlichen Gladiators"] = {
238890,
},
["Ensemble: Drachenlederrüstung des tödlichen Gladiators"] = {
238892,
},
["Ensemble: Kettenrüstung des tödlichen Gladiators"] = {
238894,
},
["Ensemble: Ringpanzerrüstung des tödlichen Gladiators"] = {
238896,
},
["Ensemble: Schuppenpanzerrüstung des tödlichen Gladiators"] = {
238898,
},
["Ensemble: Schreckensplattenrüstung des tödlichen Gladiators"] = {
238900,
},
["Ensemble: Plattenrüstung des tödlichen Gladiators"] = {
238902,
},
["Ensemble: Teufelsgewebte Rüstung des hasserfüllten Gladiators"] = {
238904,
},
["Ensemble: Satinrüstung des hasserfüllten Gladiators"] = {
238906,
},
["Ensemble: Seidenrüstung des hasserfüllten Gladiators"] = {
238908,
},
["Ensemble: Lederrüstung des hasserfüllten Gladiators"] = {
238910,
},
["Ensemble: Drachenlederrüstung des hasserfüllten Gladiators"] = {
238912,
},
["Ensemble: Kettenrüstung des hasserfüllten Gladiators"] = {
238914,
},
["Ensemble: Ringpanzerrüstung des hasserfüllten Gladiators"] = {
238916,
},
["Ensemble: Schuppenpanzerrüstung des hasserfüllten Gladiators"] = {
238918,
},
["Ensemble: Schreckensplattenrüstung des hasserfüllten Gladiators"] = {
238920,
},
["Ensemble: Plattenrüstung des hasserfüllten Gladiators"] = {
238922,
},
["Ensemble: Teufelsgewebte Rüstung des grausamen Gladiators"] = {
238924,
},
["Ensemble: Satinrüstung des grausamen Gladiators"] = {
238926,
},
["Ensemble: Seidenrüstung des grausamen Gladiators"] = {
238928,
},
["Ensemble: Lederrüstung des grausamen Gladiators"] = {
238930,
},
["Ensemble: Drachenlederrüstung des grausamen Gladiators"] = {
238932,
},
["Ensemble: Kettenrüstung des grausamen Gladiators"] = {
238934,
},
["Ensemble: Ringpanzerrüstung des grausamen Gladiators"] = {
238936,
},
["Ensemble: Schuppenpanzerrüstung des grausamen Gladiators"] = {
238938,
},
["Ensemble: Schreckensplattenrüstung des grausamen Gladiators"] = {
238940,
},
["Ensemble: Plattenrüstung des grausamen Gladiators"] = {
238942,
},
["Ensemble: Teufelsgewebte Rüstung des brutalen Gladiators"] = {
238944,
},
["Ensemble: Satinrüstung des brutalen Gladiators"] = {
238945,
},
["Ensemble: Seidenrüstung des brutalen Gladiators"] = {
238946,
},
["Ensemble: Lederrüstung des brutalen Gladiators"] = {
238947,
},
["Ensemble: Drachenlederrüstung des brutalen Gladiators"] = {
238948,
},
["Ensemble: Kettenrüstung des brutalen Gladiators"] = {
238949,
},
["Ensemble: Ringpanzerrüstung des brutalen Gladiators"] = {
238950,
},
["Ensemble: Schuppenpanzerrüstung des brutalen Gladiators"] = {
238951,
},
["Ensemble: Schreckensplattenrüstung des brutalen Gladiators"] = {
238952,
},
["Ensemble: Teufelsgewebte Rüstung des rachsüchtigen Gladiators"] = {
238954,
},
["Ensemble: Satinrüstung des rachsüchtigen Gladiators"] = {
238955,
},
["Ensemble: Seidenrüstung des rachsüchtigen Gladiators"] = {
238956,
},
["Ensemble: Lederrüstung des rachsüchtigen Gladiators"] = {
238957,
},
["Ensemble: Drachenlederrüstung des rachsüchtigen Gladiators"] = {
238958,
},
["Ensemble: Kettenrüstung des rachsüchtigen Gladiators"] = {
238959,
},
["Ensemble: Ringpanzerrüstung des rachsüchtigen Gladiators"] = {
238960,
},
["Ensemble: Schuppenpanzerrüstung des rachsüchtigen Gladiators"] = {
238961,
},
["Ensemble: Schreckensplattenrüstung des rachsüchtigen Gladiators"] = {
238962,
},
["Ensemble: Plattenrüstung des rachsüchtigen Gladiators"] = {
238963,
},
["Ensemble: Teufelsgewebte Rüstung des erbarmungslosen Gladiators"] = {
238964,
},
["Ensemble: Satinrüstung des erbarmungslosen Gladiators"] = {
238965,
},
["Ensemble: Seidenrüstung des erbarmungslosen Gladiators"] = {
238966,
},
["Ensemble: Lederrüstung des erbarmungslosen Gladiators"] = {
238967,
},
["Ensemble: Drachenlederrüstung des erbarmungslosen Gladiators"] = {
238968,
},
["Ensemble: Kettenrüstung des erbarmungslosen Gladiators"] = {
238969,
},
["Ensemble: Ringpanzerrüstung des erbarmungslosen Gladiators"] = {
238970,
},
["Ensemble: Schuppenpanzerrüstung des erbarmungslosen Gladiators"] = {
238971,
},
["Ensemble: Schreckensplattenrüstung des erbarmungslosen Gladiators"] = {
238972,
},
["Ensemble: Plattenrüstung des erbarmungslosen Gladiators"] = {
238973,
},
["Ensemble: Teufelsgewebte Rüstung des Gladiators"] = {
238974,
},
["Ensemble: Satinrüstung des Gladiators"] = {
238975,
},
["Ensemble: Seidenrüstung des Gladiators"] = {
238976,
},
["Ensemble: Lederrüstung des Gladiators"] = {
238977,
},
["Ensemble: Drachenlederrüstung des Gladiators"] = {
238978,
},
["Ensemble: Kettenrüstung des Gladiators"] = {
238979,
},
["Ensemble: Ringpanzerrüstung des Gladiators"] = {
238980,
},
["Ensemble: Schuppenpanzerrüstung des Gladiators"] = {
238981,
},
["Ensemble: Schreckensplattenrüstung des Gladiators"] = {
238982,
},
["Ensemble: Plattenrüstung des Gladiators"] = {
238983,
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
238991,
},
["Vrykulzorn"] = {
238992,
},
["~Death FX~"] = {
238993,
},
["Verdorrendes Teufelsfeuer"] = {
238994,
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
239013,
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
["Arsenal: Waffen des Gladiators"] = {
239038,
},
["Arsenal: Waffen des erbarmungslosen Gladiators"] = {
239039,
},
["Arsenal: Waffen des rachsüchtigen Gladiators"] = {
239040,
},
["Arsenal: Waffen des brutalen Gladiators"] = {
239041,
},
["Einigkeit der Legionsrichter"] = {
239042,
242583,
242584,
242586,
243096,
},
["Arsenal: Waffen des grausamen Gladiators"] = {
239043,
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
["Obsidiankrolusk"] = {
239049,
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
239069,
239071,
248801,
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
["Arkanen Folianten werfen"] = {
239101,
239113,
240429,
242836,
242837,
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
239135,
239136,
239144,
},
["Teufelsessenz"] = {
239137,
},
["Teufelsessenzaufwertung"] = {
239138,
239139,
239140,
239141,
},
["Buch des ewigen Winters"] = {
239145,
239156,
242838,
},
["Frostfolianten werfen"] = {
239146,
240380,
240384,
242839,
},
["Thisalee kehrt zum Schrein zurück"] = {
239148,
239241,
},
["Spontane Fragmentierung"] = {
239153,
239158,
239159,
241697,
241728,
},
["Gravitationsdruck"] = {
239154,
239155,
},
["~Fel Dissolve Out~"] = {
239160,
},
["Foliant der ewig währenden Stille"] = {
239161,
239162,
240556,
242840,
},
["Stillefolianten werfen"] = {
239163,
240554,
242841,
},
["Buch auswählen"] = {
239165,
},
["\"Vorstoß der Natur\" angenommen"] = {
239170,
},
["Geschmolzene Teufelsenergie"] = {
239172,
239178,
240249,
240363,
240364,
241556,
241557,
250907,
},
["Apply Moonglade Combat Phase"] = {
239174,
},
["Extrahieren"] = {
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
435110,
1219044,
1219046,
},
["Cosmetic Fire Patch Visual"] = {
239182,
},
["Nähte auftrennen"] = {
239184,
239186,
},
["Färben"] = {
239185,
},
["Polieren"] = {
239188,
258630,
},
["Hammerschmiedekunst"] = {
239191,
239192,
239193,
},
["Fetten"] = {
239196,
468258,
},
["Neu vernähen"] = {
239197,
},
["Lauernde Dunkelheit"] = {
239212,
420588,
442577,
442580,
442581,
457056,
457273,
1280075,
},
["Teuflische Einäscherung"] = {
239213,
},
["Blendender Blick"] = {
239215,
239217,
239232,
},
["Zur unglaublich geheimen Höhle teleportieren"] = {
239218,
},
["Aus der unglaublich geheimen Höhle teleportieren"] = {
239219,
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
239235,
239236,
239237,
239238,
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
["Lunarfeuer"] = {
239264,
},
["Giftsturm"] = {
239265,
239266,
239268,
239269,
452881,
1309418,
},
["Flammendetonation"] = {
239267,
394558,
394619,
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
["Tosender Strom"] = {
239277,
239279,
},
["Klebrige Spinnweben"] = {
239278,
239281,
},
["Brennende Fäden"] = {
239288,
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
["Durchtränkender Fausthieb"] = {
239310,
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
["Höllische Druckwelle"] = {
239330,
},
["Teufelsfiltration"] = {
239331,
},
["Alpträume bannen"] = {
239334,
},
["Ice Lance"] = {
239335,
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
["Gepeinigter Ausbruch"] = {
239358,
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
239362,
239369,
239375,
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
["Bohrende Schuld"] = {
239401,
},
["Stechender Vortex"] = {
239402,
239405,
239406,
240919,
240920,
240922,
242482,
},
["Heilender Schwall"] = {
239404,
239455,
239456,
239909,
},
["Lichtberührt"] = {
239408,
},
["Celumbra, Dichotomie der Nacht"] = {
239412,
},
["Ewiges Refugium der Schildwache"] = {
239413,
241331,
241846,
},
["Träger der Weisheit"] = {
239414,
241332,
242066,
},
["Rethus unerschöpflicher Mut"] = {
239415,
241330,
242597,
242599,
242601,
},
["Thunderaan Kill Credit"] = {
239416,
},
["Schwarze Winde"] = {
239417,
239418,
241988,
242002,
242008,
242017,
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
239439,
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
239595,
239640,
239641,
239896,
},
["Frostorkan"] = {
239451,
239452,
239527,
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
["Visionswegweiser beschwören"] = {
239466,
},
["Sandstorm Cyclone - Random"] = {
239467,
},
["Sprachaura"] = {
239470,
},
["Rohash Kill Credit"] = {
239472,
},
["Euren Geist freilassen"] = {
239475,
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
["Chaotische Eruption"] = {
239486,
241004,
241005,
245017,
},
["~Wolf  Eating~"] = {
239490,
},
["Scenario Quest Available"] = {
239493,
},
["Verseuchter Reißzahn"] = {
239504,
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
["Höllenbestie rufen"] = {
239546,
414748,
},
["Leerwandler rufen"] = {
239547,
},
["Vorbereitete Zutaten"] = {
239550,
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
239558,
330437,
1235497,
1235584,
1235585,
1235586,
1265352,
},
["Teufelsgeysirlache"] = {
239562,
},
["Dämonischer Einblick"] = {
239564,
},
["~Death Knight Mount Scenario 1 Exit~"] = {
239571,
},
["Mit Thisalee treffen"] = {
239572,
},
["Teufelsenergiekugel"] = {
239574,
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
["Allsehendes Auge beschwören"] = {
239623,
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
239757,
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
239657,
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
239666,
256899,
},
["Fluch des Zündlers"] = {
239667,
239670,
},
["Ruf des Rudels"] = {
239669,
239671,
},
["Irrwischexplosion"] = {
239672,
288748,
},
["Im Trüben fischen"] = {
239673,
433170,
433650,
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
239694,
239768,
239771,
},
["Seelenwickel"] = {
239697,
},
["Schwingen der Freiheit"] = {
239737,
239738,
1241704,
},
["Dunkles Mal"] = {
239739,
239742,
239819,
239824,
239825,
239828,
240398,
256915,
341900,
341903,
},
["Nihilistischer Stoß"] = {
239746,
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
239761,
239762,
239788,
239789,
239791,
239792,
239793,
239794,
246655,
246663,
246676,
249968,
249969,
249970,
250910,
},
["~Axe React~"] = {
239758,
},
["Send Blood DK - Kil'jaeden Defeated Event"] = {
239764,
},
["Blaue Qirajikriegsdrohne"] = {
239766,
},
["Rote Qirajikriegsdrohne"] = {
239767,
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
["Essenzausbruch"] = {
239781,
},
["Großer Rundumschlag"] = {
239782,
},
["Trash Add - Summon Cosmetic"] = {
239784,
},
["Dämonischer Obelisk"] = {
239785,
239852,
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
["Seelenkäfigrüstung"] = {
239808,
},
["Gebannt"] = {
239809,
},
["Therazanes Erdending"] = {
239815,
239831,
239832,
},
["Eiternder Schnabel"] = {
239817,
},
["~Death Knight Mount Scenario 2~"] = {
239820,
},
["Entweihter Runenstoß"] = {
239821,
239836,
},
["Zerfetzte Teufelsfledermausflügel"] = {
239826,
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
["Fulminante Sphäre"] = {
239871,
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
242670,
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
239905,
242065,
},
["Sturmgebräugranaten"] = {
239906,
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
["Verderbender Brand"] = {
239940,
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
["Ermächtigung durch Teufelsgebräu"] = {
239959,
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
["Abklingzeit der Kampagne"] = {
239972,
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
240000,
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
["Geheul aus dem Jenseits"] = {
240009,
},
["Broken Shore - Cosmetic - Army of the Dead - 2 - Periodic Effect"] = {
240011,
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
["Counterspell"] = {
240029,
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
["Insigne der Legionsrichter"] = {
240039,
1249740,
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
["Saftige Absonderung"] = {
240061,
240063,
240065,
},
["Fetzie"] = {
240064,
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
["Ice Barrier"] = {
240074,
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
240094,
241430,
},
["Sengender Fluch"] = {
240100,
},
["Chaosvisionen"] = {
240103,
240104,
},
["Seuchensalve"] = {
240110,
240115,
369135,
369158,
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
["Vorherrschaftsportal"] = {
240123,
},
["Antaens Reaktion"] = {
240124,
},
["Irrwisch einfangen"] = {
240125,
},
["Dunkles Brandmal"] = {
240127,
},
["~Follower Join Party~"] = {
240128,
},
["Schattenbrandmal"] = {
240131,
297054,
297146,
297148,
310024,
310025,
319304,
319305,
},
["Hypothermia"] = {
240132,
},
["Staub"] = {
240139,
240140,
240141,
246032,
249989,
},
["Magni Conversation"] = {
240143,
240289,
240291,
240292,
240557,
243522,
},
["Klumpen"] = {
240144,
240626,
},
["Trigger Self and Summons 9"] = {
240145,
},
["Magni Communication Crystal"] = {
240146,
},
["~Enter Broken Shore Scenario"] = {
240156,
},
["Smite"] = {
240159,
},
["Holy Fire"] = {
240160,
},
["~Seamless Transfer to Broken Shore Scenario"] = {
240161,
240189,
},
["~Warm Up Transfer to Broken Shore Scenario"] = {
240162,
},
["Flash Heal"] = {
240163,
},
["Renew"] = {
240164,
},
["Wunden heilen"] = {
240165,
325222,
342600,
372247,
392743,
},
["Purify"] = {
240166,
},
["Prayer of Healing"] = {
240167,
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
443046,
},
["Execute"] = {
240193,
},
["Teufelskondensator beschwören"] = {
240194,
240195,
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
["Teufelssalve"] = {
240205,
240206,
240208,
251408,
},
["Daumyr reiten"] = {
240211,
},
["Chaosflammen"] = {
240213,
},
["Squelch Fel Reaver Warning Sound"] = {
240214,
},
["Loa Visual - Gold"] = {
240215,
},
["Irrwischberührten Urbalg erschaffen"] = {
240220,
},
["~Something's Fishy (HIDDEN)"] = {
240223,
},
["Hruls Behausung benutzen"] = {
240234,
},
["Blendende Wut"] = {
240236,
},
["Play Scene: Village Intro"] = {
240239,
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
["Transformation: Roter Drache"] = {
240244,
},
["Aegwynn's Ward Visual"] = {
240255,
249136,
249161,
},
["Eule fangen"] = {
240257,
},
["Wunden ausbrennen"] = {
240259,
},
["~Sanctum Infiltrated Conversation"] = {
240260,
},
["Cosmetic Water Entrance"] = {
240261,
},
["Beschwört einen Teufelssukkubus"] = {
240263,
},
["Beschwört einen Schattensukkubus"] = {
240266,
},
["Iceburg Scene Kill Credit"] = {
240267,
},
["Kugel der teuflischen Verführerin"] = {
240268,
},
["Grimoire des Schattensukkubus"] = {
240271,
240272,
},
["Apokalypseeinheit"] = {
240277,
244152,
253300,
},
["Gefangener Geist des Eulenvaters"] = {
240284,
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
["Großes Vorherrschaftsportal"] = {
240297,
},
["Than'otalion beschwören"] = {
240298,
},
["Feuersturmportal"] = {
240299,
},
["Großes Feuersturmportal"] = {
240300,
},
["Skulguloth beschwören"] = {
240301,
},
["Massakerportal"] = {
240302,
},
["Großes Massakerportal"] = {
240303,
},
["Truppenkommandant Xillious beschwören"] = {
240304,
},
["Kriegsbestienportal"] = {
240305,
},
["Großes Kriegsbestienportal"] = {
240306,
},
["An'thyna beschwören"] = {
240307,
},
["Ingenieursportal"] = {
240308,
},
["Großes Ingenieursportal"] = {
240309,
},
["Teufelsvernichter beschwören"] = {
240310,
},
["Qualportal"] = {
240311,
},
["Großes Qualportal"] = {
240312,
},
["Illisthyndria beschwören"] = {
240313,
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
["Teufelsstich"] = {
240323,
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
["Hammer der vergessenen Helden erschaffen"] = {
240353,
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
1277752,
},
["Firmamentsteinaura benutzen"] = {
240383,
},
["Arne's Test Pet Summon"] = {
240385,
},
["Erstklassige Wächterschuppen erschaffen"] = {
240386,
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
["Cosmetic - Vision Orb State"] = {
240392,
},
["Escort Trigger 01"] = {
240399,
},
["Fauliger Kern"] = {
240400,
240401,
240403,
240404,
},
["Funkelnd"] = {
240402,
245987,
287945,
},
["Generic Retrigger"] = {
240405,
},
["Escort Trigger 02"] = {
240409,
},
["AI Gulch"] = {
240424,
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
240439,
242942,
242944,
243107,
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
1266486,
},
["Warn Players of Incoming Murloc Adds"] = {
240440,
},
["Magni Cosmetic"] = {
240441,
240442,
},
["Besudelter Wasserblitz"] = {
240451,
},
["Bereit, zum Legionsschiff zu fliegen"] = {
240452,
240610,
},
["Salziges Fass"] = {
240453,
240454,
},
["Unheimliches Heulen"] = {
240460,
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
["Wichtelsputum"] = {
240468,
},
["Flugpunkt lehren: Vindikaar"] = {
240469,
},
["Ei-Plodierer"] = {
240472,
240473,
240490,
240519,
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
["Legendären Gegenstand identifizieren"] = {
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
["Klebriger Höhlenschleim"] = {
240498,
},
["Ping Passing Villagers - 3"] = {
240500,
},
["AI Gulch Start"] = {
240504,
},
["AI Gulch Stop"] = {
240505,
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
240532,
},
["Megastrahl"] = {
240533,
},
["~Generic - Spawn Alpha (70%)~"] = {
240534,
},
["Aggressives Mrrgrlrgr"] = {
240540,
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
240574,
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
["Umarmung der Gezeiten"] = {
240599,
240604,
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
["Besudelte Matrix"] = {
240623,
240631,
240675,
240746,
240748,
240758,
240760,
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
240637,
240642,
240652,
248326,
248329,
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
240690,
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
["Feuer der Verdammnis"] = {
240696,
240702,
240703,
240799,
},
["~Bird Summoned Khadgar Conversation~"] = {
240699,
},
["~Dungeon Intro Convo~"] = {
240707,
},
["Teleporter Activation Sequence"] = {
240708,
},
["Stinkis Glücksbringer"] = {
240713,
},
["Brustschutz des Vorherbestimmten"] = {
240716,
},
["Handschuhe des Vorherbestimmten"] = {
240717,
},
["Helm des Vorherbestimmten"] = {
240718,
},
["Gamaschen des Vorherbestimmten"] = {
240719,
},
["Schulterstücke des Vorherbestimmten"] = {
240720,
},
["Umhang des Vorherbestimmten"] = {
240721,
},
["~Warn Players of Incoming Murlocs~"] = {
240724,
},
["Immunität gegen 'Aquäusausbruch'"] = {
240726,
},
["Norgabbons tektonisches Furortotem"] = {
240729,
},
["Verwandlungsbombe"] = {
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
["Hand von Arax'ath"] = {
240736,
240750,
240751,
240752,
240753,
},
["~Mephistroth Dissolve Out~"] = {
240738,
},
["Tektonischer Furor"] = {
240739,
240740,
240755,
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
240764,
240767,
240769,
240829,
240830,
240831,
},
["Warn Players of Incoming Naga"] = {
240765,
},
["Dissonante Magie"] = {
240766,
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
["Ban-Fu, Welpe von Ban-Lu"] = {
240794,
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
["Verzauberter Schwimmer"] = {
240800,
},
["Dämonenbirne"] = {
240801,
},
["Schwimmendes Totem"] = {
240802,
},
["Aus Holz geschnitzter Helm"] = {
240803,
},
["Miniaturgondel"] = {
240804,
},
["~Stage 5 - Illidan's Arrival~"] = {
240805,
},
["Antlitz des Waldes"] = {
240806,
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
["Mauer der Verdammnis"] = {
240846,
240847,
240848,
240849,
241298,
241299,
241300,
241301,
},
["Spritzer"] = {
240850,
335674,
},
["Vernichtungszone der Sentinax"] = {
240852,
240865,
},
["Meister Bu"] = {
240853,
},
["~Flail Applicator~"] = {
240856,
240863,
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
240890,
240893,
240925,
241000,
1241291,
1241292,
1241293,
},
["~Master Bu Snow~"] = {
240896,
},
["Erwacht!"] = {
240897,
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
["Armageddonverwüstung"] = {
240908,
},
["Armageddonhagel"] = {
240911,
240912,
240915,
240916,
},
["~Lunar Ghost Trash Mount~"] = {
240917,
},
["~Umbra Ghost Trash Mount~"] = {
240918,
},
["Dämonischer Wuchs"] = {
240924,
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
["Brennendes Schlitzen"] = {
240935,
},
["Blutschlag"] = {
240936,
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
240966,
},
["Elektroport"] = {
240967,
240969,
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
["Teleport: Kathedrale der Ewigen Nacht"] = {
240988,
},
["Schwer verstärkt"] = {
240989,
},
["Teleport: Das Grabmal des Sargeras"] = {
240991,
},
["Teleport: Harjatan die Keule"] = {
240992,
},
["Teleport: Herrin Sassz'ine"] = {
240993,
},
["Teleport: Schwestern des Mondes"] = {
240994,
},
["Teleport: Die trostlose Heerschar"] = {
240995,
},
["Teleport: Dämonische Inquisition"] = {
240996,
},
["Teleport: Wachsame Maid"] = {
240997,
},
["Teleport: Gefallener Avatar"] = {
240998,
},
["Teleport: Kil'jaeden"] = {
240999,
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
241032,
},
["~Carousel Ride Cheer - Stop~"] = {
241035,
},
["Lunarexplosion"] = {
241043,
},
["Torusdetonation"] = {
241044,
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
241057,
241058,
241059,
241060,
},
["~Release Sha - Summon Sha~"] = {
241063,
},
["Golden Retriever"] = {
241072,
},
["Velens Flugkugel"] = {
241078,
},
["Grubenkreatur"] = {
241081,
},
["Khadgars Flugscheibe"] = {
241084,
},
["Teufelsqual"] = {
241087,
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
241105,
241155,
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
["Dämonische Fänge"] = {
241106,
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
241169,
416040,
416048,
416056,
424065,
424076,
426763,
426936,
429260,
},
["Lunarbombe"] = {
241170,
241171,
241172,
},
["Umbralspalten"] = {
241173,
},
["Astraler Sprung"] = {
241174,
},
["Astrale Wunde"] = {
241175,
},
["Großes Spalten"] = {
241179,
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
241191,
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
["Anmut der Elune"] = {
241204,
241206,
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
["Astraler Schuss"] = {
241213,
},
["Statische Kugel"] = {
241215,
265482,
265493,
265495,
286833,
286838,
303375,
},
["Play Scene: Exodar Arrives"] = {
241217,
},
["Machterfüllter Teufelsschlag"] = {
241233,
241242,
241244,
241250,
241255,
241256,
},
["Verfinsternder Schuss"] = {
241234,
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
["Eiskalte Furcht"] = {
241254,
241258,
},
["Zerrüttung der Schwarzen Ernte"] = {
241257,
},
["Verweilender Nebel"] = {
241259,
241261,
},
["Einberufungsbonus"] = {
241260,
},
["Schockböe"] = {
241263,
241265,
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
["Schrei der Verdammten"] = {
241275,
363179,
},
["Champion: Der Große Akazamzarak"] = {
241277,
},
["Seelenzerschlagung"] = {
241280,
},
["Nebelgefüllte Lache"] = {
241281,
241286,
},
["Akazamzarak zum Schweigen bringen"] = {
241282,
241493,
},
["Akazamzarak sprechen lassen"] = {
241283,
},
["Nebelgefüllte Lachen"] = {
241289,
},
["Teufelsschwall"] = {
241294,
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
241312,
},
["Geisterkettensalve"] = {
241311,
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
241334,
242600,
},
["~Cancel Tracking Aura~"] = {
241335,
},
["Vernichter: Warnung"] = {
241338,
},
["Galle speien"] = {
241343,
241344,
316254,
316257,
},
["Läuternde Explosion"] = {
241345,
},
["Ohrenbetäubendes Geheul"] = {
241347,
241348,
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
["Massenfluch der Erschöpfung"] = {
241354,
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
["Tears Placed VO"] = {
241368,
241370,
},
["Tidestone Placed VO"] = {
241372,
241373,
},
["Lumineszente Barriere"] = {
241374,
241379,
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
["Schlackebrocken"] = {
241390,
},
["Frozen"] = {
241392,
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
["7.2 Broken Shore - Buildings - Command Center - Buff - Follower Token - Tracking Quest"] = {
241421,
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
241454,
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
["Rekonstitutionsmatrix"] = {
241468,
241469,
},
["Teufelsfeuerbrocken"] = {
241473,
241475,
241477,
241502,
241523,
243570,
},
["Tiefer Riss"] = {
241474,
},
["Dampfelementar"] = {
241478,
},
["Dampfelementar beschwören"] = {
241480,
361083,
361123,
},
["Dampfdruckstoß"] = {
241481,
241485,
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
["Nether anzapfen"] = {
241495,
},
["Teufelsfeuergeschosse"] = {
241497,
241498,
241503,
241506,
241507,
241508,
253912,
253914,
},
["Teufelssturmriss"] = {
241499,
241500,
},
["Haftendes Fragment"] = {
241505,
241510,
},
["Rekonstitutionsmatrix aktivieren"] = {
241512,
},
["Ring anstecken"] = {
241519,
},
["Frenzy Check"] = {
241520,
},
["Quälende Wiedergeburt"] = {
241521,
},
["Crystal Spike Check"] = {
241522,
},
["Explosive Pein"] = {
241524,
},
["Objective Complete: Lady Katherine's Court"] = {
241525,
},
["Nach Tol Dagor teleportieren"] = {
241526,
},
["Arsenal: Waffen des kataklysmischen Gladiators"] = {
241527,
},
["Arsenal: Waffen des tödlichen Gladiators"] = {
241528,
},
["Arsenal: Waffen des wütenden Gladiators"] = {
241529,
},
["Arsenal: Waffen des hasserfüllten Gladiators"] = {
241530,
},
["Arsenal: Waffen des unerbittlichen Gladiators"] = {
241531,
},
["Arsenal: Waffen des ruchlosen Gladiators"] = {
241532,
},
["Arsenal: Waffen des boshaften Gladiators"] = {
241533,
},
["Arsenal: Waffen des zornerfüllten Gladiators"] = {
241534,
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
241544,
243388,
253232,
306756,
306758,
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
241567,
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
["Fäulnisausstoß"] = {
241603,
},
["Cosmetic - Velen's Staff"] = {
241605,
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
["Sengende Präsenz"] = {
241607,
241609,
251800,
251801,
251802,
1258480,
1258481,
1258482,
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
["Nahende Verdammnis"] = {
241622,
},
["Lodernde Energie"] = {
241625,
241626,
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
["Mod Scale -40% to -60%"] = {
241643,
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
241663,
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
241699,
},
["Event Start"] = {
241696,
},
["Arkanreinigung"] = {
241700,
},
["Destabilisierte Schattenseele"] = {
241702,
242074,
},
["_JKL - Search Test word1word2"] = {
241707,
},
["Wutfeld"] = {
241709,
},
["Wasserstein"] = {
241710,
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
["Jormogs Zorn"] = {
241719,
},
["Illidans blinder Blick"] = {
241721,
},
["PTR Flying Cheat"] = {
241726,
},
["Verheerte Seele"] = {
241729,
},
["Lasan & Mayla Stage 5 Escort Conversation pt 2"] = {
241730,
},
["Heroic Trigger Mistress Speaking to Naga"] = {
241736,
},
["Gul'dans Fluch"] = {
241742,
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
241765,
241770,
241771,
},
["Verfluchte Sicht"] = {
241768,
},
["Unnatürliches Geheul"] = {
241772,
251341,
300858,
},
["Teufelsberührte Reißzähne"] = {
241778,
},
["Lanze der Valkyra"] = {
241779,
241783,
241800,
241802,
},
["Cosmetic - Nightmare State"] = {
241782,
245004,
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
["Erstickender Schatten"] = {
241822,
1271341,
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
["Wehender Dreck"] = {
241837,
241838,
243777,
},
["Valkyra Aspirant Spawn"] = {
241839,
},
["Auf der Bühne"] = {
241844,
243100,
243530,
},
["Traumsedierungsprotokoll"] = {
241845,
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
["Summon Burrowed Worm"] = {
241893,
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
1236614,
1236615,
},
["Schattenseele beschwören"] = {
241901,
},
["Shadowsoul Warning Visual"] = {
241905,
},
["Mephistroth Dissolve Out"] = {
241909,
243384,
},
["Auge der Kirin Tor"] = {
241910,
241911,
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
["Bittere Umarmung"] = {
241924,
},
["Jormog Self Stun"] = {
241925,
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
["Knochenfrost"] = {
241943,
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
["Legionsinvasionssimulator benutzen"] = {
241968,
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
["Einäscherungsfackel"] = {
241992,
250353,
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
["Schattenfrostnova"] = {
242021,
242023,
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
["Schattenreflexion: Eruptiv beschwören"] = {
242032,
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
["Sohn des Skum"] = {
242047,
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
242069,
242077,
309817,
309821,
309826,
},
["Geistereulengestalt"] = {
242070,
242072,
242105,
242110,
},
["Wichtel!"] = {
242071,
242073,
242075,
253692,
253693,
253696,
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
242145,
},
["Luis - Test 01"] = {
242104,
},
["Luis' Test Spell - Eyes"] = {
242106,
},
["7.2 Follower Equipment - All - Legendary - Order Hall Resources Artifact Power"] = {
242121,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Hazard"] = {
242122,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Minions"] = {
242123,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Spells"] = {
242124,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Mission Duration"] = {
242125,
},
["7.2 Follower Equipment - All - Legendary - World Quest Gold Artifact Power"] = {
242126,
},
["Titelkarte"] = {
242127,
},
["7.2 Follower Equipment - All - Legendary - World Quest Gold Order Hall Resources"] = {
242128,
},
["7.2 Follower Equipment - Warrior - Purple - Troop Affinity C"] = {
242131,
},
["7.2 Follower Equipment - Warlock - Purple - Troop Affinity C"] = {
242132,
},
["7.2 Follower Equipment - Shaman - Purple - Troop Affinity C"] = {
242133,
},
["7.2 Follower Equipment - Rogue - Purple - Troop Affinity C"] = {
242134,
},
["7.2 Follower Equipment - Priest - Purple - Troop Affinity C"] = {
242135,
},
["7.2 Follower Equipment - Paladin - Purple - Troop Affinity C"] = {
242136,
},
["7.2 Follower Equipment - Monk - Purple - Troop Affinity C"] = {
242137,
},
["7.2 Follower Equipment - Mage - Purple - Troop Affinity C"] = {
242138,
},
["7.2 Follower Equipment - Hunter - Purple - Troop Affinity C"] = {
242139,
},
["7.2 Follower Equipment - Druid - Purple - Troop Affinity C"] = {
242140,
},
["7.2 Follower Equipment - Demon Hunter - Purple - Troop Affinity C"] = {
242141,
},
["7.2 Follower Equipment - Death Knight - Purple - Troop Affinity C"] = {
242142,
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
["_JKL - Movement Test - Watcher"] = {
242150,
},
["Hybridenbande"] = {
242155,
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
["Fegendes Licht"] = {
242185,
250340,
},
["Stalaktit treffen"] = {
242187,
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
242207,
242209,
},
["Höllenasche"] = {
242215,
242218,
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
242230,
255074,
255089,
255097,
},
["Item - Druid T20 Balance 2P Bonus"] = {
242231,
},
["Astralbeschleunigung"] = {
242232,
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
["Tödliche Präsenz"] = {
242247,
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
["Schmelzpunkt"] = {
242251,
},
["Item - Mage T20 Frost 2P Bonus"] = {
242252,
},
["Gefrorene Masse"] = {
242253,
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
["Schutz des Rächers"] = {
242265,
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
["Dämonische Flinkheit"] = {
242292,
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
["Zobelschwarzer Ruinprescher"] = {
242305,
},
["Geschmolzenes Chaos"] = {
242306,
242308,
242309,
},
["Exodargerätsattrappe aktivieren"] = {
242310,
},
["Salziger Beschuss"] = {
242311,
242312,
242314,
},
["Item - Druid T20 Restoration 4P Bonus"] = {
242313,
},
["Gedeihendes Erblühen"] = {
242315,
},
["Speichel"] = {
242324,
},
["Gewissenslast"] = {
242325,
242327,
424856,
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
["Lodernde Lanze"] = {
242360,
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
["Portal: Darnassus (Sarah's Test Teleport)"] = {
242365,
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
["Gallspucker beschwören"] = {
242379,
243167,
},
["Highmountain Scene Visual"] = {
242380,
},
["Schattenwinde"] = {
242382,
242388,
271868,
271869,
},
["Cosmetic - Void Shader"] = {
242383,
281446,
},
["Schattenphase"] = {
242392,
},
["Flammenbarriere"] = {
242393,
426990,
467655,
467657,
},
["Leerenerschöpfung"] = {
242397,
242466,
},
["Brawl Quest Marker"] = {
242399,
},
["Ensemble: Eliteschreckensplattenrüstung des unbarmherzigen Gladiators"] = {
242408,
242409,
},
["Ensemble: Schreckensplattenrüstung des unbarmherzigen Gladiators"] = {
242410,
242411,
},
["Ensemble: Eliteteufelshautrüstung des unbarmherzigen Gladiators"] = {
242412,
242413,
},
["Ensemble: Teufelshautrüstung des unbarmherzigen Gladiators"] = {
242414,
242415,
},
["Ensemble: Elitedrachenlederrüstung des unbarmherzigen Gladiators"] = {
242416,
242417,
},
["Ensemble: Drachenlederrüstung des unbarmherzigen Gladiators"] = {
242418,
242419,
},
["Ensemble: Elitekettenrüstung des unbarmherzigen Gladiators"] = {
242420,
242421,
},
["Ensemble: Kettenrüstung des unbarmherzigen Gladiators"] = {
242422,
242423,
},
["Ensemble: Eliteseidenrüstung des unbarmherzigen Gladiators"] = {
242424,
242425,
},
["Ensemble: Seidenrüstung des unbarmherzigen Gladiators"] = {
242426,
242427,
},
["Ensemble: Eliteeisenhautrüstung des unbarmherzigen Gladiators"] = {
242428,
242429,
},
["Ensemble: Eisenhautrüstung des unbarmherzigen Gladiators"] = {
242430,
242431,
},
["Ensemble: Eliteschuppenpanzerrüstung des unbarmherzigen Gladiators"] = {
242432,
242433,
},
["Ensemble: Schuppenpanzerrüstung des unbarmherzigen Gladiators"] = {
242434,
242435,
},
["Ensemble: Elitesatinrüstung des unbarmherzigen Gladiators"] = {
242436,
242437,
},
["Ensemble: Satinrüstung des unbarmherzigen Gladiators"] = {
242438,
242439,
},
["Ensemble: Elitelederrüstung des unbarmherzigen Gladiators"] = {
242440,
242441,
},
["Ensemble: Lederrüstung des unbarmherzigen Gladiators"] = {
242442,
242443,
},
["Ensemble: Eliteringpanzerrüstung des unbarmherzigen Gladiators"] = {
242444,
242445,
},
["Ensemble: Ringpanzerrüstung des unbarmherzigen Gladiators"] = {
242446,
242447,
},
["Ensemble: Teufelsgewebte Eliterüstung des unbarmherzigen Gladiators"] = {
242448,
242449,
},
["Ensemble: Teufelsgewebte Rüstung des unbarmherzigen Gladiators"] = {
242450,
242451,
},
["Ensemble: Eliteplattenrüstung des unbarmherzigen Gladiators"] = {
242452,
242453,
},
["Ensemble: Plattenrüstung des unbarmherzigen Gladiators"] = {
242454,
242455,
},
["Expel Shadows Ended Convo"] = {
242456,
},
["Expel Shadows Started Convo 01"] = {
242457,
},
["Umarmung des Ozeans"] = {
242459,
242460,
242461,
242462,
242463,
242464,
242465,
242467,
242474,
282770,
282777,
282788,
282940,
303301,
},
["Tierplätzchen"] = {
242473,
},
["Schatten verströmen"] = {
242475,
242476,
},
["Teufelsblütenöl"] = {
242477,
},
["Greller Blitz"] = {
242481,
},
["Overspark Talking Head"] = {
242483,
242484,
},
["Vergiftender Stoß"] = {
242488,
257436,
257437,
},
["Schrei der verlorenen Seelen"] = {
242494,
},
["Unablässiges Toxin"] = {
242497,
},
["Ensemble: Schreckensplattenrüstung des unbarmherzigen Kämpfers"] = {
242498,
242499,
},
["Ensemble: Teufelshautrüstung des unbarmherzigen Kämpfers"] = {
242500,
242501,
},
["Ensemble: Drachenlederrüstung des unbarmherzigen Kämpfers"] = {
242502,
242503,
},
["Ensemble: Kettenrüstung des unbarmherzigen Kämpfers"] = {
242504,
242505,
},
["Ensemble: Seidenrüstung des unbarmherzigen Kämpfers"] = {
242506,
242507,
},
["Ensemble: Eisenhautrüstung des unbarmherzigen Kämpfers"] = {
242508,
242509,
},
["Ensemble: Schuppenpanzerrüstung des unbarmherzigen Kämpfers"] = {
242510,
242511,
},
["Ensemble: Satinrüstung des unbarmherzigen Kämpfers"] = {
242512,
242513,
},
["Ensemble: Lederrüstung des unbarmherzigen Kämpfers"] = {
242514,
242515,
},
["Ensemble: Ringpanzerrüstung des unbarmherzigen Kämpfers"] = {
242516,
242517,
},
["Ensemble: Teufelsgewebte Rüstung des unbarmherzigen Kämpfers"] = {
242518,
242519,
},
["Ensemble: Plattenrüstung des unbarmherzigen Kämpfers"] = {
242520,
242521,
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
242524,
242525,
246560,
251526,
251531,
270625,
275621,
279897,
279901,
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
["Welpen retten"] = {
242529,
242727,
},
["[DNT] General Trigger 30"] = {
242531,
},
["[DNT] General Trigger 35"] = {
242532,
},
["Endloser Hunger"] = {
242536,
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
1222310,
1303124,
},
["[DNT] General Trigger 40"] = {
242537,
},
["Leerenschmelzen"] = {
242538,
},
["Horde Flag Glow Visual"] = {
242539,
},
["Kelch des Mondlichts"] = {
242541,
},
["Lunarinfusion"] = {
242543,
},
["Solarinfusion"] = {
242544,
303234,
305930,
1252877,
1258205,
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
242551,
1215355,
1215360,
1215387,
1215388,
1215708,
},
["Blutgefängnis"] = {
242552,
245620,
},
["Umbralglevensturm"] = {
242553,
242556,
242561,
364271,
},
["Zersplitternde Umbralgleven"] = {
242557,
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
["Teilweiser Weltenwechsel"] = {
242569,
},
["Spektraleule"] = {
242570,
},
["Spektralblitz"] = {
242571,
255999,
270493,
315076,
318773,
388741,
1295122,
1295125,
},
["Feuerbrandkugel"] = {
242574,
242576,
242577,
242578,
},
["Kill Credit - Examine Crystal"] = {
242579,
},
["Entkommender Wichtel"] = {
242587,
242588,
242589,
242594,
},
["Entkommender Teufelspirscher"] = {
242591,
242592,
242593,
},
["Dämonenflucht"] = {
242595,
252309,
},
["Sprechende Köpfe von Arkhaan"] = {
242596,
},
["Netherformation"] = {
242598,
242627,
},
["Großes Insigne der Legionsrichter"] = {
242603,
},
["Dämonische Kraft"] = {
242611,
242612,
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
["Anmut der Schöpfer"] = {
242616,
242617,
},
["Bollwerk der Anmut"] = {
242618,
},
["Läuternde Matrix"] = {
242619,
},
["Leitende Hand"] = {
242622,
248747,
},
["Ergiebige Intrigen"] = {
242623,
},
["Verschlagenheit des Betrügers"] = {
242628,
242629,
242630,
},
["Sickly Fixate Hidden Aura"] = {
242631,
},
["Stolen Warriors Visible"] = {
242634,
},
["Stärke des Willens"] = {
242640,
242642,
317138,
},
["Überwältigende Qual"] = {
242641,
},
["Fiebernde Berührung"] = {
242650,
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
242689,
255460,
},
["Leereneffusion"] = {
242691,
242692,
302394,
302395,
},
["Schatten bannen"] = {
242695,
},
["Mächtiger Feuerodem"] = {
242698,
},
["Gedankenschnitt"] = {
242704,
243289,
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
242710,
242713,
},
["Heiliges Leuchtfeuer"] = {
242715,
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
1264205,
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
242757,
},
["Spawn Cosmetic"] = {
242755,
253695,
253756,
275412,
420106,
},
["Schwerfälliges Schmettern"] = {
242760,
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
["~Zonenauswahl in Kul Tiras"] = {
242771,
},
["Üble Wurzeln"] = {
242772,
242779,
242792,
333214,
333217,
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
["Geheiligtes Sperrfeuer"] = {
242785,
242786,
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
["Echo von Ohn'ara"] = {
242798,
},
["Jägerinnen der Nachtgeborenen"] = {
242802,
242803,
242804,
},
["Illusion: Dämonische Tyrannei"] = {
242806,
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
["Entdecken!"] = {
242826,
},
["Fatales Hauen"] = {
242828,
},
["Ping Alleria"] = {
242829,
},
["Schlüpfbereite Teufelseiersäcke"] = {
242830,
},
["Marsch des Raben"] = {
242843,
242844,
},
["Leerenermächtigt"] = {
242846,
306733,
424259,
1257582,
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
["Der Teufelssturm"] = {
242873,
},
["Hochbergurhorn"] = {
242874,
},
["Wilder Traumläufer"] = {
242875,
},
["Blutfontäne"] = {
242877,
},
["Wolkenschwingenhippogryph"] = {
242881,
},
["Sturmschwinge der Valarjar"] = {
242882,
},
["AI Test - Ability Test"] = {
242888,
},
["Boshafter Kriegsfuchs"] = {
242896,
242897,
},
["Schattenschlagsalve"] = {
242901,
},
["Kil'jaden Intro Conversation"] = {
242902,
},
["Bogenzorn"] = {
242903,
242905,
},
["Infernal Cosmetics"] = {
242907,
},
["Drumsticks"] = {
242908,
},
["Deviatsporen"] = {
242916,
},
["Versengender Strahl"] = {
242918,
242920,
309701,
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
294043,
294047,
306920,
308079,
349098,
373785,
397488,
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
["Mächtige Verderbnis"] = {
242954,
318970,
},
["Mächtiger Seelendieb"] = {
242956,
},
["Arcane Blast"] = {
242957,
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
242982,
243869,
243886,
243889,
},
["Magische Untertasse"] = {
242975,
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
["Gedankenwurm des Rätselmeisters"] = {
243025,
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
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
