local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "deDE" then return end

local spells = {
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
272126,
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
["Vergessenssphäre"] = {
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
["Leerenspucke"] = {
272180,
1270314,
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
363810,
403008,
},
["Nest beschützen"] = {
272235,
},
["Toxischer Speichel"] = {
272242,
},
["Schlund der Tiefe"] = {
272243,
},
["Havarie"] = {
272245,
},
["Instabile Seele beschwören"] = {
272247,
},
["Rollende Fangzähne"] = {
272249,
},
["Zitternde Erde"] = {
272250,
272255,
},
["Teleport: Atal'Dazar"] = {
272256,
},
["Zwergengroll"] = {
272259,
},
["Teleport: Die Königsruh"] = {
272261,
1289778,
},
["Teleport: Freihafen"] = {
272262,
},
["Teleport: Der Schrein des Sturms"] = {
272263,
},
["Teleport: Die Belagerung von Boralus"] = {
272264,
272265,
},
["Zorn der Kriegsmatrone"] = {
272266,
},
["Teleport: Der Tempel von Sethraliss"] = {
272267,
1289782,
},
["Teleport: Das RIESENFLÖZ"] = {
272268,
},
["Teleport: Der Tiefenpfuhl"] = {
272269,
},
["Teleport: Tol Dagor"] = {
272270,
},
["Teleport: Das Kronsteiganwesen"] = {
272271,
},
["Dunkle Essenz"] = {
272277,
},
["Gehärteter Sturmbalg"] = {
272278,
},
["Teleport: Uldir"] = {
272280,
},
["Raus aus der Kanone"] = {
272286,
},
["Unerwünschte Erinnerung"] = {
272287,
272371,
},
["Teleport: MUTTER"] = {
272288,
},
["Teleport: Blutelementar"] = {
272289,
},
["Teleport: Zek'voz"] = {
272290,
},
["Teleport: Fauliger Verschlinger"] = {
272291,
},
["Teleport: Zul"] = {
272292,
},
["Teleport: Mythrax"] = {
272293,
},
["Teleport: G'huun"] = {
272294,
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
["Lightning Bomb - NOT USED"] = {
272302,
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
["Tongos Kopf"] = {
272310,
},
["Siegel des unerbittlichen Schicksals"] = {
272311,
272314,
363804,
},
["Zuls Zorn"] = {
272313,
363806,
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
["Azeritauswurf"] = {
272342,
},
["Schwermutsbiss"] = {
272345,
1222242,
1222341,
1227768,
},
["Innere Qual"] = {
272346,
},
["Azerit ablassen"] = {
272349,
272350,
275523,
},
["Fäuste des Belagerungsbrechers"] = {
272353,
},
["Giftige Freisetzung"] = {
272355,
},
["Schlammfresserbeben"] = {
272357,
},
["Mod Scale -23%"] = {
272359,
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
["Schlammfresserstaub"] = {
272362,
},
["Einschlag von Vorriks Ermächtigung"] = {
272363,
},
["Teerwurf"] = {
272364,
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
272421,
272422,
272425,
272426,
304913,
471578,
471579,
471580,
},
["Bund von Arathor beschwören"] = {
272423,
272424,
},
["Kill Credit Bot Buster Bomb"] = {
272429,
},
["Kugeltötung"] = {
272431,
},
["Überkopfangriff"] = {
272432,
403573,
403612,
403734,
403787,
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
["Zwiebel werfen"] = {
272442,
},
["Questgeber beschwören"] = {
272448,
},
["Leitende Klingen"] = {
272452,
272453,
272454,
272455,
},
["Himmelsbruch"] = {
272458,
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
["Düsterherzklinge"] = {
272466,
},
["Existenzfragment"] = {
272467,
272480,
272487,
},
["Seuchenfledermaus von Unterstadt"] = {
272472,
},
["Ruf des Giftzahns"] = {
272473,
272474,
},
["Schriftrolle der Läuterung"] = {
272476,
},
["AE Credit"] = {
272479,
},
["Boshafte Kriegsflussbestie"] = {
272481,
},
["Wurzelattacke"] = {
272486,
272489,
272490,
272493,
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
["Virulente Verderbnis"] = {
272513,
273486,
273540,
277081,
},
["Kill Credit: Pull Lever"] = {
272515,
},
["Messerblattsalve"] = {
272516,
275774,
278045,
339921,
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
["Nahender Untergang"] = {
272533,
272536,
272541,
272543,
272544,
279566,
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
272566,
278044,
278880,
278883,
339922,
},
["Flüchtiger Treibstoff"] = {
272568,
273199,
444355,
},
["Köder fressen"] = {
272569,
},
["Erstickendes Wasser"] = {
272571,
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
272586,
277735,
},
["Biss des Stahls"] = {
272585,
},
["Verrottende Wunden"] = {
272588,
},
["Sea Mine Toss Activate"] = {
272589,
},
["Abyssische Reichweite"] = {
272592,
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
272609,
272635,
272653,
293957,
314205,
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
["Blutsimulakrum"] = {
272672,
272674,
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
272684,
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
272717,
272726,
},
["Eisige Zitadelle"] = {
272718,
272719,
272721,
272723,
},
["Start Conversation - Kiro Mount"] = {
272720,
},
["Haihappens Schale aufgenommen"] = {
272722,
},
["Haihappens Futter aufgenommen"] = {
272725,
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
272738,
272739,
272741,
},
["Kill Credit: Kiro In Camp"] = {
272740,
},
["Lauffeuerstreubombe"] = {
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
["Urzeitliche Wut"] = {
272748,
272749,
272753,
378193,
388845,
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
["Die Schreckensflut"] = {
272770,
},
["Whomper beschwören"] = {
272771,
},
["Käpt'n Kräcker beschwören"] = {
272772,
},
["8.0 Underrot Dungeon - Sporecaller Zancha -  Achievement Add Visual"] = {
272773,
},
["Moment der Rast"] = {
272775,
272776,
},
["Sonnentotem"] = {
272779,
272784,
},
["Durchdringendes Leuchten"] = {
272780,
272782,
272783,
},
["Hinter Euch teleportieren"] = {
272786,
},
["Sengender Dialog"] = {
272788,
288371,
},
["Loot Bag"] = {
272789,
},
["Kochendes Bräu"] = {
272792,
272797,
},
["Entweihte beschwören"] = {
272800,
272803,
},
["Fungusessenz"] = {
272802,
272805,
272807,
},
["Eiserne Fäuste"] = {
272804,
272806,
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
["Schleifsteineintopf"] = {
272816,
},
["Ohrenbetäubender Aufprall"] = {
272824,
272825,
279006,
339415,
383613,
},
["Loaschlag"] = {
272826,
},
["Zähflüssiger Sabber"] = {
272827,
272828,
272834,
},
["Send Event - Rhan'ka Runs Into Dead Man's Pass"] = {
272832,
},
["Send Event - Rhan'ka Runs into Dead Man's Pass"] = {
272835,
},
["Die Schwachen niedertrampeln"] = {
272836,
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
["Verhexungsbombe"] = {
272853,
272856,
1317482,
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
272871,
272872,
},
["Streifender Stern"] = {
272873,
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
["Anders Test Spell 2"] = {
272887,
},
["Annäherung an Gonk"] = {
272889,
},
["Zermürbende Brillanz"] = {
272891,
272892,
272893,
},
["Macht des Rächers"] = {
272898,
272903,
272904,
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
["Blob Deployer (DNT)"] = {
272920,
},
["Slow Fall + Safe Fall"] = {
272921,
310963,
348053,
},
["Blutrülpser"] = {
272924,
273038,
273666,
273668,
273678,
273776,
430549,
},
["Ping Slain Hunter"] = {
272926,
},
["Flammen des Eifers"] = {
272932,
272933,
272934,
},
["Summon Stalker"] = {
272939,
},
["Biss des Schattens"] = {
272944,
272945,
387322,
387327,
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
["Virulente Lache"] = {
272958,
},
["Virulentes Bersten"] = {
272959,
},
["Gebündeltes Eis"] = {
272968,
272969,
272970,
},
["Bollwerk des Lichts"] = {
272976,
272977,
272979,
},
["Eruptionsgewitter"] = {
272978,
272980,
272981,
},
["Blasenfalle"] = {
272982,
354625,
},
["Schmerz genießen"] = {
272983,
272985,
272986,
272987,
343011,
343013,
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
272992,
273005,
273006,
},
["Doppelte Dosis"] = {
273007,
273009,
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
275760,
275762,
283255,
295051,
296707,
302867,
},
["Atem des Märtyrers"] = {
273027,
273032,
273034,
273035,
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
["Finsterbluttransfusion"] = {
273046,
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
["Latente Kühle"] = {
273093,
},
["Non DK Finale Ping to Zallestrasza"] = {
273094,
},
["Entsetzliches Experiment"] = {
273095,
273096,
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
273115,
273116,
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
["Hausbombe"] = {
273135,
273155,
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
["Blutbesessenheit"] = {
273151,
},
["Rezans Furor"] = {
273153,
273790,
273792,
273794,
281834,
429228,
429229,
429233,
},
["Rezans Befehl"] = {
273154,
},
["Janis Herausforderung fehlgeschlagen"] = {
273156,
},
["Merekthas Brut beschwören"] = {
273159,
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
273173,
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
["Gesegnete Weihe"] = {
273178,
},
["Abschorfen"] = {
273179,
273197,
275686,
278882,
},
["Gesegnetes Spalten"] = {
273181,
273182,
},
["Dreckigen Schleim beschwören"] = {
273184,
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
["Poda beschwören"] = {
273195,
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
["Instabile Matrix"] = {
273203,
},
["Schmuserchen beschwören"] = {
273215,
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
["Erfolgsaura"] = {
273224,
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
273231,
273232,
343311,
343312,
},
["Höllische Rüstung"] = {
273236,
273237,
273238,
273239,
320331,
320334,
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
["Val'kyrhorn"] = {
273258,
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
273262,
273263,
273264,
},
["Instabile Kapseln"] = {
273271,
273285,
273300,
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
["Essenz abscheren"] = {
273282,
274693,
},
["Latentes Gift"] = {
273283,
273284,
273286,
273289,
378015,
378016,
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
273291,
273292,
273298,
273299,
275673,
},
["Aromatisches Fischöl"] = {
273293,
},
["'Falscher Fuffziger' abbrechen"] = {
273303,
},
["Seat 1 Bunny Bubble"] = {
273304,
},
["Ride Bubble Bunny"] = {
273305,
},
["Bubble Bunny"] = {
273306,
},
["Wohl und Wehe"] = {
273307,
273308,
390786,
390787,
},
["Wohl"] = {
273310,
},
["Wehe"] = {
273312,
356651,
356652,
},
["Gesegnetes Refugium"] = {
273313,
},
["Activate Object - Custom0"] = {
273317,
},
["Activate Object - Custom1"] = {
273318,
},
["Gedankenernter"] = {
273319,
273320,
288340,
288342,
288343,
288365,
406788,
},
["Geerntete Gedanken"] = {
273321,
},
["Blitzschlagschildüberladung"] = {
273323,
},
["Hirnsturm"] = {
273326,
273327,
273329,
273330,
288460,
288466,
},
["Überquellende Nebel"] = {
273328,
273334,
273348,
273354,
388511,
388512,
388513,
388514,
},
["Vorheizen"] = {
273331,
273332,
273333,
},
["No Siege Tower Target"] = {
273336,
},
["Ungezähmte Wildheit"] = {
273338,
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
273344,
273349,
},
["Schnelligkeit des Gezeitenweisen"] = {
273345,
},
["Griff des Winters"] = {
273346,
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
273355,
},
["Arkanes Abfangen"] = {
273356,
},
["Macht des Mondes"] = {
273367,
273389,
273390,
288216,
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
["Verzehrte Essenz"] = {
273397,
},
["Teleport ins Sturmsangtal zur Meereswacht"] = {
273408,
279495,
279579,
},
["Rache der Nacht"] = {
273418,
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
273452,
273454,
273455,
382953,
},
["Sekret entziehen"] = {
273456,
273493,
},
["Defekter Elektroschock"] = {
273457,
273462,
},
["Kanu beschwören"] = {
273458,
},
["Erschütternde Hiebe"] = {
273464,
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
273473,
273476,
273481,
337071,
339371,
344067,
383344,
383346,
},
["Zufälliges Schrumpfen"] = {
273474,
},
["Frösche beschwören"] = {
273478,
},
["Macht des Windes"] = {
273484,
273535,
},
["Power of Wind (DNT)"] = {
273487,
},
["Das Messer drehen"] = {
273488,
285436,
},
["Tanzende Hexe beschwören"] = {
273491,
},
["Leerenessenz aktivieren"] = {
273494,
},
["Auslöschungsschlag"] = {
273496,
273538,
273552,
273554,
273675,
297153,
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
["Moment des Mitgefühls"] = {
273513,
387786,
},
["Elementar reiten"] = {
273518,
273519,
},
["Unausweichliches Ableben"] = {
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
["Umbralohe"] = {
273523,
273524,
273526,
405798,
405802,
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
["Dunkle Freisetzung"] = {
273537,
273539,
281007,
281008,
},
["Tiefenpfuhlkrogg"] = {
273541,
},
["Im Kreis drehen"] = {
273542,
},
["Abgründiges Portal"] = {
273544,
273587,
277607,
277608,
314032,
314033,
},
["Unerschrockene Göttlichkeit"] = {
273553,
273555,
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
429377,
429378,
429379,
436464,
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
273839,
},
["Flammenwerferschaden"] = {
273602,
274591,
},
["Knochengräber"] = {
273605,
},
["Schlag der Schildwache"] = {
273610,
},
["Geistiger Nebel"] = {
273612,
},
["Islands Scene - Horde Start"] = {
273613,
},
["Schmiedeschlag"] = {
273614,
},
["Heilige Feuersalve"] = {
273616,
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
273625,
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
388370,
},
["Seismische Störung"] = {
273665,
},
["Parasitäre Anhaftung"] = {
273667,
276784,
},
["Kill Credit: Tend Plants"] = {
273669,
},
["Krogg beschwören"] = {
273670,
273687,
274790,
274791,
},
["AI Cast - Watering"] = {
273679,
},
["Durchtriebene Intrigen"] = {
273682,
273684,
273685,
273702,
273703,
273705,
273709,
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
281403,
287200,
289284,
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
428316,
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
["Öliges Getöse"] = {
273747,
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
["Schattenpunktur"] = {
273775,
},
["Sauroliskenschwanzspitzen"] = {
273779,
},
["Leerenquell"] = {
273780,
277591,
},
["Bwonsamdis Tränen"] = {
273781,
},
["Leerenabsorption"] = {
273783,
273784,
273785,
273786,
273787,
273788,
464188,
},
["Ping Nathanos"] = {
273795,
273796,
285189,
285245,
289249,
},
["Runzelwurzel"] = {
273797,
},
["Maokkas Schnitzarbeit"] = {
273798,
273799,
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
["Xalzaix' Erwachen"] = {
273810,
273811,
273831,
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
["Seuchenerbeninfusion"] = {
273823,
},
["Nathanos ist in der Nähe"] = {
273824,
},
["Geheimnisse der Tiefe"] = {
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
["Schmutzige Transfusion"] = {
273834,
273835,
273836,
},
["Ladung zerstören"] = {
273837,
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
["Rachsüchtiges Huhn beschwören"] = {
273869,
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
["Verrottungsblitz"] = {
273896,
},
["Dornenhieb"] = {
273900,
},
["Schlag des Mondes"] = {
273901,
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
["Schattenhafte Feuersbrunst"] = {
273914,
},
["Die Andere Seite"] = {
273917,
},
["Blutbadbombe"] = {
273920,
273921,
273927,
277084,
277085,
277087,
277108,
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
["Eingenordet"] = {
273935,
},
["Gestärkte Lebensgeister"] = {
273942,
},
["Disarm Cosmetic"] = {
273943,
},
["Leerensalve"] = {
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
["Umklammerung der Toten"] = {
273952,
273977,
273980,
273984,
},
["Gierig"] = {
273953,
274009,
},
["Fernrohrsicht"] = {
273955,
},
["Alchemische Toleranz"] = {
273956,
},
["Blutbadspritzer"] = {
273958,
273959,
273961,
277089,
277090,
277091,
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
["Goldbraun backen"] = {
273970,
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
273975,
},
["Backblitz"] = {
273982,
},
["Kristallbrechen"] = {
273986,
315146,
352836,
},
["_JKL - Stamp Test"] = {
273989,
},
["Zähler hinzufügen"] = {
273990,
},
["Geschwindigkeit der Geister"] = {
273991,
273992,
},
["Ich gehe angeln"] = {
273993,
},
["Pyrrhische Explosion"] = {
273995,
},
["Kristallaura"] = {
273998,
315145,
},
["Firestick Cosmetic"] = {
273999,
},
["Lohe des Feuerteufels"] = {
274000,
274001,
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
274023,
396793,
413361,
1223718,
1251724,
1254953,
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
["Markblut"] = {
274057,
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
["Wogende Tiefen"] = {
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
274070,
274071,
274074,
},
["Kaktusstich"] = {
274077,
},
["Leckerli-zu-Leckerli-Sprung"] = {
274078,
},
["Eitermacht"] = {
274081,
274373,
},
["Blutzecke verschwinden lassen"] = {
274082,
},
["Glompschlunds Ring"] = {
274086,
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
["Fluch des Erhabenen"] = {
274100,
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
274112,
},
["Siege Trigger"] = {
274114,
279613,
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
["Energiefragment"] = {
274153,
278894,
},
["Wasserschritt"] = {
274154,
274157,
274159,
276907,
276908,
},
["Beschlagener Gürtel des Terrorhorns"] = {
274155,
274162,
},
["Sitzplatz 1, Boot (Horde)"] = {
274160,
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
["Stätte der Verderbnis"] = {
274168,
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
["Wiedererweckte Knochen"] = {
274210,
},
["Depth Charges (On Boat)"] = {
274211,
},
["Dunkelheit offenbaren"] = {
274212,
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
["Raubtiergift"] = {
274220,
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
274226,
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
["Rastakhans Eskortensteuerung"] = {
274227,
},
["Vergessensschleier"] = {
274230,
274761,
},
["Abgründiger Blitz"] = {
274231,
},
["Sandsturmplatte"] = {
274233,
},
["Stinkender Atem"] = {
274237,
},
["Auf dem Ranishu reiten"] = {
274238,
},
["Rasende Kampfplatte"] = {
274239,
},
["Ungezügelte Raserei"] = {
274240,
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
274248,
},
["Storm Feather Return Home Aura"] = {
274250,
},
["Storm Feather Return Home Remove Aura"] = {
274251,
},
["Leitfähige Nova"] = {
274257,
},
["Statischer Ausstoß"] = {
274258,
274259,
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
["Plasmablitzschlag"] = {
274302,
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
274321,
274324,
420061,
465856,
465859,
465860,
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
274353,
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
276214,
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
["Zusammengeflickten Wiedergänger beschwören"] = {
274380,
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
["Tapferer Beschützer"] = {
274388,
274391,
274395,
},
["Sonnenflamme"] = {
274397,
274398,
274399,
420238,
420239,
420240,
428673,
1253446,
},
["Duellantensprint"] = {
274400,
281074,
1214778,
1214779,
1214784,
},
["Zul Phase Transition DJ Entry"] = {
274401,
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
274424,
274425,
274426,
},
["Idejs Tod"] = {
274428,
},
["Unaufhörlich tickende Uhr"] = {
274429,
},
["Tack"] = {
274431,
},
["Herbstblätter"] = {
274432,
274436,
287247,
},
["Windscheren"] = {
274434,
},
["Leerenbodenrisse"] = {
274439,
},
["Totentanz"] = {
274441,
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
274444,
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
274477,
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
["Kajafizierte Banane"] = {
274484,
274573,
274575,
},
["Water Visual 4"] = {
274489,
},
["Seat 1 Boat (Alliance)"] = {
274491,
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
["Matrixentladung"] = {
274534,
274536,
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
["Überwältigung der Leere"] = {
274554,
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
276899,
276902,
458075,
458076,
471200,
},
["Sprintrolle"] = {
274584,
},
["Stärkende Nebel"] = {
274586,
425804,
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
["Arkaner Druck"] = {
274594,
},
["Ehre erweisen"] = {
274595,
381256,
},
["Meisterlicher Feuerschlag"] = {
274596,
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
["Hippogryph von Teldrassil"] = {
274610,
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
["Ferndeaktivierungsprotokoll"] = {
274616,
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
["Ingenieurspiration"] = {
274644,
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
["Azerittrank"] = {
274688,
},
["Cosmetic Swiftness Ward"] = {
274689,
},
["Cosmetic Reinforcing Ward"] = {
274690,
},
["Ungeweihtes Sturmsilbererz sammeln"] = {
274691,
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
["Verrottende Sporen"] = {
274721,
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
274754,
278654,
},
["Gedankensicht abbrechen"] = {
274759,
},
["Verzauberte Tikimaske beschwören"] = {
274760,
},
["Rumvernichtungsexplosion"] = {
274770,
},
["Massive Klaue"] = {
274772,
330455,
},
["Mumie beschwören"] = {
274776,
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
274840,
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
["Ansporn"] = {
274847,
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
["Raureiffäuste"] = {
274888,
274889,
},
["Gletscherodem"] = {
274891,
274892,
393417,
393443,
393451,
458168,
},
["Eisiger Sturm"] = {
274895,
278487,
374624,
374625,
1297365,
},
["Permafroststachel"] = {
274896,
274900,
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
274912,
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
274932,
1219171,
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
["Odem der Finsternis"] = {
274972,
},
["Fester Zauberfaden"] = {
274973,
279182,
},
["Pyroxidationstransfer"] = {
274975,
},
["Heilkugel"] = {
274978,
274980,
274982,
1240636,
1240640,
},
["Vollgefressener Parasit"] = {
274983,
275053,
},
["Kampfunterbrechung"] = {
274985,
274987,
274988,
},
["Finale Eruption"] = {
274989,
},
["Aufplatzende Wunden"] = {
274990,
274999,
},
["Faule Wasser"] = {
274991,
275014,
275051,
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
["Hallendes Gerede"] = {
275008,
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
275057,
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
["Saphiramaraina"] = {
275032,
},
["8.0 Carry Barrel - Hozen"] = {
275033,
},
["Bestialisches Heulen"] = {
275034,
333929,
1223079,
},
["Frostiger Biss"] = {
275037,
},
["Eisige Klaue"] = {
275038,
1223078,
1294850,
1294851,
1294852,
},
["Gezeitenspeer der Zeth'jir"] = {
275041,
275042,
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
["Schockende Zügel"] = {
275052,
},
["Krag'was Zorn"] = {
275054,
282633,
282635,
282636,
282683,
284709,
},
["Parasit erschaffen"] = {
275055,
},
["Teleport: Raubhafen"] = {
275058,
},
["Steinblüte"] = {
275059,
},
["Blutwallung"] = {
275064,
275065,
},
["Ultrasicheres elektrisches Alpakalasso"] = {
275066,
275071,
275073,
},
["Heilende Essenz"] = {
275083,
},
["Juwel der Fügung"] = {
275089,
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
["Verrottete Klaue"] = {
275110,
},
["Verseuchtes Hauen"] = {
275112,
},
["General Trigger 66"] = {
275117,
},
["General Trigger 88"] = {
275119,
},
["Abyssische Fragmente kombinieren"] = {
275121,
},
["Fläschchen der Unsichtbarkeit"] = {
275122,
276676,
276702,
280850,
280863,
280864,
280871,
},
["Vampirlandung"] = {
275124,
275126,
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
["Korpulente Masse"] = {
275129,
},
["Vampirisches Entschwinden"] = {
275130,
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
["P3 Transition Visual"] = {
275138,
275151,
275152,
275153,
},
["Flicka beschwören"] = {
275139,
275202,
280616,
},
["Runenhaut"] = {
275140,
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
["Unterdrückende Stille"] = {
275154,
301952,
},
["Hochdrucksprühen"] = {
275155,
275157,
},
["Ruf von Zujothgul"] = {
275158,
275161,
275163,
275218,
275348,
275349,
},
["Verhärtete Arterien"] = {
275165,
275182,
275189,
275191,
275193,
},
["Ping Jaina"] = {
275167,
},
["Bohr, Baby, bohr! (Hinauf)"] = {
275169,
},
["Unaufhaltsame Verderbnis"] = {
275173,
275204,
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
["Vergrößertes Herz"] = {
275203,
275205,
275209,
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
["Opfergabe der Leere"] = {
275213,
},
["Vampirische Barriere"] = {
275214,
},
["Vampirischer Ausbruch"] = {
275221,
275674,
280340,
},
["Feenhauch"] = {
275222,
280620,
280621,
280622,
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
["In die Leere schleudern"] = {
275265,
},
["Fliegenfischen"] = {
275266,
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
335910,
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
["Seat 1 Void Bunny"] = {
275275,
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
291485,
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
["Lichtfontäne"] = {
275342,
},
["Nachtfontäne"] = {
275343,
},
["Verdunkelte Entladung"] = {
275345,
},
["Starre Panzerung"] = {
275350,
275351,
275352,
275354,
},
["Schwingende Säule"] = {
275360,
275362,
},
["Donnernder Tobsuchtsanfall"] = {
275363,
275365,
},
["Eine klitzekleine Voodoomaske"] = {
275369,
},
["Kaskadierende Katastrophe"] = {
275372,
275376,
275378,
1261124,
1261125,
},
["Echo der Elementare"] = {
275381,
462864,
},
["Glutelementar"] = {
275385,
},
["Funkenelementar"] = {
275386,
},
["Blitzleiter"] = {
275388,
275389,
275391,
275393,
275394,
318065,
415403,
},
["Ping Night Elf Refugee RP (Tavern)"] = {
275392,
},
["Explosives Potenzial"] = {
275395,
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
275425,
275429,
387259,
387263,
428019,
431708,
},
["Niederer Ghul"] = {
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
["Erhöhte Blockchance"] = {
275434,
},
["Azeritlanze"] = {
275435,
275447,
},
["Carry Drink Tray"] = {
275437,
275444,
278078,
281012,
},
["Geschmolzene Kiefer"] = {
275442,
419374,
},
["Ein klitzekleiner Taucherhelm"] = {
275446,
},
["Vulkanisches Heulen"] = {
275453,
275455,
275457,
},
["Azeritelementar beschwören"] = {
275454,
},
["Unersättlicher Toter"] = {
275460,
275461,
},
["Unheilige Bombe"] = {
275462,
},
["Göttliche Offenbarungen"] = {
275463,
275466,
275468,
275469,
387808,
387810,
387812,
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
["Unaufhörliche Qual"] = {
275476,
275485,
326039,
328673,
},
["Inneres Licht"] = {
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
["Anschwellender Fluss"] = {
275488,
275495,
275499,
275502,
},
["Azeritemporstoßen"] = {
275491,
275493,
275494,
},
["Energiematrix wiederherstellen"] = {
275492,
},
["Unbezähmbare Gerechtigkeit"] = {
275496,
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
275529,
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
275541,
275542,
275544,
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
["Feuriger Pelz"] = {
275561,
275562,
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
275602,
391209,
},
["Deadliest Cache: Desummon Sinker"] = {
275603,
281336,
},
["Reiner Schrecken"] = {
275607,
390919,
},
["Grasen"] = {
275610,
},
["Azeritrauch"] = {
275613,
275614,
275616,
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
["Blutschlange von Nazjatar"] = {
275623,
},
["Szene: Guzberts Rückkehr"] = {
275625,
},
["Atem des Schreins"] = {
275630,
275633,
275640,
275646,
275660,
275661,
275662,
275666,
},
["Pulverisierende Schläge"] = {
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
["_JKL - Scaling Test"] = {
275635,
},
["Fußröster"] = {
275636,
275638,
275639,
275644,
275650,
275653,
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
["Eisiger Wurf"] = {
275659,
},
["Steiniger Wurf"] = {
275665,
},
["Gewaltiges Brüllen"] = {
275671,
},
["Frostiger Ausstoß"] = {
275675,
304213,
},
["Lever Test"] = {
275676,
},
["Azeritinferno"] = {
275678,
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
275690,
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
["Unterminierte Gedanken"] = {
275700,
},
["Kürbis wachsen lassen"] = {
275711,
275714,
275715,
},
["Teleporter aktivieren"] = {
275721,
310196,
},
["Flüstern der Verdammten"] = {
275722,
275725,
275726,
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
275743,
276219,
434133,
434135,
434137,
461630,
1288228,
1288231,
1288236,
1291924,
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
275753,
276216,
276217,
},
["Test Dummy Aura - BJI"] = {
275754,
},
["Tragbares Enthüllungsokular"] = {
275755,
},
["Rocket Boots: Smoke & Ground Effect"] = {
275763,
},
["Huschender Schwarm"] = {
275772,
},
["Kratzige Dornenranken"] = {
275776,
},
["Sethrak Missiles (Spiral Vortex - FINAL EXPLOSION)"] = {
275780,
},
["Laute auf dem Rücken"] = {
275785,
},
["Fette Bomben"] = {
275786,
275799,
275800,
275803,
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
["Brandsatzstoß"] = {
275793,
},
["Geschmolzene Aura"] = {
275797,
275798,
345521,
345522,
},
["Teleport: Burg Prachtmeer"] = {
275801,
},
["Fette Bombe"] = {
275805,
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
["Mortar Protection Aura"] = {
275831,
275856,
},
["Ping Questgivers"] = {
275833,
},
["Brennende Giftbeschichtung"] = {
275835,
},
["Kobaltpterrordax"] = {
275837,
},
["Gefangener Morastpirscher"] = {
275838,
},
["Verderbnisanzeige"] = {
275839,
},
["Dünenreißer der Voldunai"] = {
275840,
},
["Blutschwärmer der Expedition"] = {
275841,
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
["Düsterer Kronsteiggreif"] = {
275859,
},
["Verstärkte Panzerung"] = {
275860,
275864,
275867,
382939,
1220894,
},
["Küstenwächter von Sturmsang"] = {
275866,
},
["Prachtmeerseespäher"] = {
275868,
},
["Energy Bar Cosmetics"] = {
275872,
},
["Blitzüberzug"] = {
275874,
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
328540,
},
["Massiver Straßenfeger"] = {
275884,
275885,
},
["Ping Flynn, Reached Chest"] = {
275890,
},
["Duell aufgeben"] = {
275891,
},
["Randvoll"] = {
275892,
275893,
275894,
},
["Kimbuls verwunden"] = {
275895,
},
["Verdeckte Klinge"] = {
275896,
279752,
279754,
},
["Funkenhaut"] = {
275900,
},
["Ausdauer des Gewaltigen"] = {
275901,
},
["Simon konfrontiert"] = {
275902,
},
["Schweineschnauze"] = {
275903,
},
["Leiche gefunden"] = {
275904,
},
["Gekrümmte Klauen"] = {
275906,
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
["Sicherungssysteme neustarten"] = {
275913,
},
["Neuerschaffungsantrieb wiederherstellen"] = {
275914,
},
["Pakt mit Bwonsamdi"] = {
275915,
275916,
},
["Hallendes Geheule"] = {
275917,
275918,
403319,
410247,
},
["Door Click Prevention"] = {
275920,
},
["Eisspritzer"] = {
275923,
},
["Umarmung der Sinistren"] = {
275924,
275926,
},
["Gezackter Wirbelwind"] = {
275927,
275993,
},
["Entsetzlicher Verfall"] = {
275929,
275930,
275931,
},
["Brodelnde Macht"] = {
275934,
275935,
275936,
},
["Geschmolzene Galle"] = {
275940,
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
["Dunstspur"] = {
275971,
},
["Nebelspitzen"] = {
275975,
276025,
280386,
388682,
},
["Toten Murloc beschwören"] = {
275977,
},
["Runensprengung"] = {
275980,
},
["Giftiger Rauch"] = {
275982,
275985,
},
["Schwingenschlag"] = {
275987,
335853,
396350,
399047,
},
["Auto-Complete"] = {
275988,
278037,
283830,
},
["Lodernder Ausstoß"] = {
275990,
},
["Überschwänglicher Katalysator"] = {
275992,
275994,
275999,
},
["Zwielichtnova"] = {
275997,
},
["Nature Visual 3 - Grow Flowers Nearby"] = {
276001,
},
["Nature Visual 3 - Target"] = {
276002,
},
["Abyssischer Blitz"] = {
276003,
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
276019,
},
["Verheerende Salve"] = {
276010,
276016,
276017,
276035,
},
["Minion of Zul Autoattack Override"] = {
276013,
276032,
},
["Kalmargeschoss"] = {
276018,
},
["Eisenbeißer"] = {
276021,
276026,
410973,
410978,
410980,
410981,
},
["Verdammnisbote"] = {
276023,
},
["Violetter Trüffel"] = {
276024,
},
["Templar's Verdict - DO NOT USE"] = {
276033,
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
296840,
},
["Köstlicher Trüffel"] = {
276041,
},
["Gezeitenbrecher beschwören"] = {
276045,
},
["Losrütteln"] = {
276046,
276053,
276055,
},
["Lichtsturm"] = {
276050,
276060,
},
["Mal des Delfins"] = {
276058,
},
["Glyphe 'Delfin'"] = {
276059,
},
["Schädel erschaffen"] = {
276065,
334787,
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
276072,
276076,
276083,
},
["Trollschädel beschwören"] = {
276074,
},
["Pterrordaxjungtier beschwören"] = {
276078,
},
["Todesweite"] = {
276079,
},
["Arcane Visual - Moonkin"] = {
276085,
276086,
276101,
},
["Mal des Wellenspringers"] = {
276087,
},
["Glyphe 'Wellenspringer'"] = {
276088,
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
["Entropische Falle"] = {
276095,
276097,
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
["Sturm rufen"] = {
276118,
277630,
},
["Die wahre Anführerin von Zandalar"] = {
276119,
},
["Mal der einfachen Fluggestalt"] = {
276120,
},
["Glyphe 'Einfache Fluggestalt'"] = {
276121,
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
["Erstickender Windstoß"] = {
276132,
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
["Verjüngende Gezeiten"] = {
276146,
},
["Aufgehende Sonne"] = {
276152,
276153,
276154,
},
["Zerklüftete Borke"] = {
276155,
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
["Ausrüstung anlegen"] = {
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
429919,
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
["B.U.M.M.B.A. beschwören"] = {
276212,
},
["Gebräu werfen"] = {
276213,
305963,
1238359,
},
["Flinkschwinge reiten"] = {
276220,
276221,
276761,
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
["Wassersegen"] = {
276226,
},
["Mikroraketen"] = {
276229,
276231,
276234,
1214800,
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
["Trank der Wiederherstellung"] = {
276263,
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
["Parasitische Absonderung"] = {
276276,
},
["Ping Flynn, Show Contract"] = {
276279,
276295,
276296,
},
["Parasit wächst"] = {
276281,
},
["Wirbelndes Schmettern"] = {
276292,
360875,
},
["Vertrag lesen"] = {
276293,
276298,
},
["Aufplatzen"] = {
276299,
},
["Kalmarrettung"] = {
276300,
},
["Gedankenversunken"] = {
276303,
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
["Kelseys Sprungstiefel"] = {
276421,
},
["Falsche Dokumente platzieren"] = {
276423,
},
["Verschlingender Durst"] = {
276424,
401443,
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
["Kelseys Wasserläufer"] = {
276442,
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
["Abyssische Rückstände entfernen"] = {
276654,
},
["Alliance Boss 03 Approach Convo"] = {
276656,
},
["Bombardement von Stromgarde"] = {
276658,
276715,
276718,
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
["Entfesselter Schatten"] = {
276672,
332668,
332936,
341590,
},
["Hat Sturmwoge"] = {
276673,
281450,
281454,
},
["Tintenfisch auf mir explodiert"] = {
276678,
},
["Verstohlenheit bannen"] = {
276679,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Alliance"] = {
276681,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Horde"] = {
276682,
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
["Leerenriss erschaffen"] = {
276689,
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
276749,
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
276763,
276765,
376768,
376774,
408492,
408493,
408494,
408495,
408562,
408581,
408583,
408585,
},
["Verschlungene Leere"] = {
276768,
472765,
1228003,
1322634,
1322635,
},
["Barriere einreißen"] = {
276769,
},
["Lasst uns mal quatschen"] = {
276770,
},
["Merciless Launch to Player"] = {
276778,
},
["Falstad beschwören"] = {
276782,
},
["Piratenkämpfer beschwören"] = {
276786,
},
["Bogenentladung"] = {
276791,
276794,
276795,
276825,
276829,
276833,
276834,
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
313187,
313190,
},
["Generic Ping to Self"] = {
276818,
336798,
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
317776,
392159,
392161,
1242294,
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
["Megabombe"] = {
276860,
},
["Hereinbrechendes Vergessen"] = {
276863,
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
276892,
304376,
313630,
313680,
},
["Zelling beschwören"] = {
276895,
284460,
},
["Zelling ist in der Nähe"] = {
276897,
},
["Lebende Waffe"] = {
276905,
276912,
276922,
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
["Unsichtbare Barriere"] = {
276924,
},
["Große Insektengiftbombe"] = {
276928,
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
["Existenz verschlingen"] = {
276944,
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
["Mystisches Fläschchen"] = {
276970,
},
["Mystischer Kessel"] = {
276971,
276972,
276975,
276976,
276977,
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
["Boost 2.0 [All] - Pause Health Regen"] = {
277029,
},
["Cancel Chair Aura"] = {
277033,
},
["Belastung"] = {
277034,
347142,
},
["Brackisches Geschoss"] = {
277041,
},
["Brackwassersalve"] = {
277042,
},
["Verderbender Blick"] = {
277047,
454006,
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
["Schröpfend"] = {
277079,
},
["Ping Katherine, RP"] = {
277095,
},
["Cosmetic - Reciting a Spell"] = {
277096,
433541,
},
["Klebriger Stampfer"] = {
277109,
387481,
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
277120,
277121,
277128,
277130,
277131,
277132,
277133,
277140,
},
["Abscheuliche Essenz anbieten"] = {
277122,
},
["Portal: Schlingendorntal"] = {
277125,
},
["Portal: Heulender Fjord"] = {
277126,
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
277148,
},
["Späherbericht"] = {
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
["Flüsternde Finsternis"] = {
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
["Halford beschwören abbrechen"] = {
277159,
},
["Getreuen von Zul anpingen"] = {
277160,
284337,
},
["Stinkender Nebel"] = {
277167,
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
["Insigne des Gladiators"] = {
277181,
277182,
345229,
345230,
},
["Abzeichen des Gladiators"] = {
277185,
345228,
},
["Emblem des Gladiators"] = {
277187,
345231,
357596,
},
["Wilder Hammer"] = {
277188,
},
["Strahlende Nova"] = {
277195,
430218,
430224,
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
["Zauberfrostblitz"] = {
277218,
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
["Verderbnisspritzer"] = {
277245,
},
["Nazmir Raid Blood Orb Cosmetic Visual"] = {
277246,
},
["Azeritgeschosse"] = {
277251,
277252,
280610,
280611,
288142,
288143,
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
["Belastung entfernen"] = {
277268,
},
["Kapitel 2"] = {
277270,
},
["Schattenhafte Zerstörung"] = {
277274,
277275,
317545,
317546,
},
["Natürliche Vernichtung"] = {
277276,
277277,
},
["Solarzerstörung"] = {
277278,
277279,
},
["Arkanetische Zerstörung"] = {
277280,
277281,
},
["Auf Gartensense lehnen"] = {
277283,
},
["Behelfsmäßiger Sprengstoff"] = {
277289,
468988,
},
["Rostiges Messer"] = {
277301,
},
["Springender Hammer"] = {
277305,
},
["Zauberblutblitz"] = {
277308,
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
341079,
342504,
342507,
342508,
},
["Geringe Azeritentladung"] = {
277344,
},
["Ping Undead Refugee RP (Cleft of Shadows)"] = {
277346,
},
["Wirbelndes Gift"] = {
277347,
1306293,
1306295,
1306298,
1306306,
1306310,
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
["Zaubersturmatem"] = {
277361,
},
["Persönlicher Anker"] = {
277362,
277406,
277425,
},
["Verstärkte Unterwerfung"] = {
277365,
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
["Trap - Ride"] = {
277377,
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
277426,
},
["Jägergift"] = {
277424,
277431,
},
["Sicherung überschreiben"] = {
277439,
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
277461,
278060,
278061,
},
["Heldenfluch"] = {
277463,
},
["Luft produzieren"] = {
277467,
},
["Mikromanagement"] = {
277472,
},
["Fleischhieb"] = {
277475,
277477,
},
["Trennungsbeschädigung"] = {
277476,
},
["Schmetternder Sprung"] = {
277478,
277487,
1239651,
1239652,
},
["Rune der Beschleunigung"] = {
277484,
277485,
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
277544,
277549,
277550,
277552,
289587,
289588,
289591,
289592,
},
["Gegenmittel verabreichen"] = {
277546,
},
["Ensemble: Gewänder der Gezeitenweisen"] = {
277554,
311272,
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
["Haw'lis Chili"] = {
277572,
},
["Mörderische Salve"] = {
277577,
277579,
},
["Geistverschmelzung"] = {
277582,
},
["Chilischärfe"] = {
277583,
},
["Blutausstoß"] = {
277589,
277590,
1280039,
1298582,
},
["Bebender Stampfer"] = {
277599,
277734,
295741,
295742,
365961,
},
["Runenstein schieben"] = {
277609,
},
["Schlangenbeschuss"] = {
277611,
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
["Zauberblutnova"] = {
277633,
},
["Kobrabiss"] = {
277634,
277635,
277916,
},
["Gefasst machen"] = {
277636,
278122,
278124,
},
["Unendlicher Zorn"] = {
277638,
278130,
278134,
413622,
413623,
},
["Seismische Welle"] = {
277639,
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
277644,
277705,
277706,
387355,
387356,
417234,
417282,
},
["Ruhige Hand"] = {
277651,
277957,
277959,
1243494,
1249432,
},
["Blitzschnelle Krallen"] = {
277653,
277966,
277969,
},
["Glühende Schneise"] = {
277656,
277700,
277703,
},
["Überlaufende Küsten"] = {
277658,
278077,
278095,
383222,
383223,
},
["Cancel Conversations"] = {
277662,
},
["Eistunnel"] = {
277663,
277902,
277904,
},
["Niuzaos Segen"] = {
277665,
278535,
},
["Resonanz der Ahnen"] = {
277666,
277926,
277942,
277943,
},
["Schwall des Lebens"] = {
277667,
278564,
286276,
287472,
399226,
399230,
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
277669,
278707,
278710,
},
["Vergangenheit ertränken"] = {
277670,
277924,
281255,
},
["Synapsenschock"] = {
277671,
277958,
277960,
},
["Summoned NPC for Ritual"] = {
277672,
},
["Strahlende Inkandeszenz"] = {
277674,
278138,
278142,
278145,
278147,
},
["Gerechtfertigte Verteidigung"] = {
277675,
278573,
278574,
278642,
},
["Brigantenblitz"] = {
277676,
277723,
277724,
277725,
},
["Void Tentacle Cosmetic Base"] = {
277677,
},
["Göttliches Recht"] = {
277678,
278519,
278523,
},
["Geschenk der Vergebung"] = {
277680,
},
["Ewiges Licht"] = {
277681,
1249233,
},
["Boshafte Erscheinungen"] = {
277682,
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
430811,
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
["Schleier des Arkanisten"] = {
277748,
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
["Wille von G'huun"] = {
277768,
277770,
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
["Geronnene Seuche"] = {
277808,
277809,
277810,
},
["Send Event - Shandris Runs Into Cabin"] = {
277815,
},
["Gefäß von G'huun"] = {
277816,
},
["Wilde Klingen"] = {
277817,
277818,
},
["Arktische Kugel"] = {
277824,
277825,
},
["Raureifüberzogene Dolche"] = {
277829,
277862,
},
["Messer"] = {
277866,
279413,
282785,
},
["Eisiges Gift"] = {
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
["Durchnässendes Spalten"] = {
277917,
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
444324,
444325,
444326,
444411,
},
["14. Geburtstag von WoW"] = {
277952,
},
["Spielzeugrüstungsset"] = {
277955,
277956,
},
["Hält eine Harpune"] = {
277962,
},
["Unerträgliche Bürde"] = {
277971,
},
["Matschblitz"] = {
277974,
},
["Matschblitzsalve"] = {
277975,
},
["Viraler Ausbruch"] = {
277977,
},
["Disc Boss Achievement Tester"] = {
277978,
277979,
277988,
},
["Giftiger Fluch"] = {
277981,
},
["Cosmetic - Blood Channel (Breakable)"] = {
277983,
},
["Summon Achievement Yogg-Saron Puzzle Box"] = {
277987,
},
["Giftiger Fächer"] = {
277991,
},
["San'layn beschwören"] = {
277993,
},
["Giftiges Spalten"] = {
277996,
289650,
323623,
343353,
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
278018,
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
394104,
407698,
},
["Helm absetzen"] = {
278025,
},
["Überziehen"] = {
278029,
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
["Blutformer"] = {
278053,
},
["Aktionsgruppe"] = {
278054,
},
["Aufgeladene Blutformerkugel"] = {
278055,
},
["Flüchtige Blutexplosion"] = {
278057,
},
["Raketenstiefel"] = {
278058,
278069,
291588,
292586,
456028,
457424,
},
["Titanische Agilität"] = {
278067,
},
["Titanische Überladung"] = {
278070,
382822,
},
["Dreven Personal Phase"] = {
278071,
},
["Blitzbiss"] = {
278072,
1290797,
1308838,
},
["Rune 01 State Toggle"] = {
278073,
},
["Mutierende Antikörperimpfung"] = {
278081,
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
["Mutierende Antikörper"] = {
278086,
278102,
},
["Mutierender Antikörper"] = {
278088,
},
["TEST - Always Clear Sky - Debug Mode"] = {
278091,
},
["Runenrückwirkung"] = {
278094,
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
["Entscheidende Expertise"] = {
278108,
278109,
},
["Zehrende Infektion"] = {
278110,
},
["Spritze der blutübertragenen Schwäche"] = {
278112,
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
278133,
},
["Sturmhammerhieb"] = {
278137,
278189,
278191,
},
["Frenetisches Korpuskel"] = {
278140,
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
["Systematische Regression"] = {
278152,
},
["Leerensektoren"] = {
278153,
},
["Verbleibende Macht"] = {
278154,
345905,
},
["Verbleibende Macht von Xalzaix"] = {
278155,
},
["Ungebändigte Macht"] = {
278156,
},
["Xalzaix' Starren"] = {
278158,
279924,
293822,
},
["Xalzaix' Schleier"] = {
278159,
},
["G'huuns bezwungenes Tentakel"] = {
278161,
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
["Schlingranken"] = {
278180,
278181,
358170,
358171,
},
["Boot nach: Zeb'ahari"] = {
278187,
},
["Irdener Hauch"] = {
278198,
285200,
285231,
},
["Dornenkugel"] = {
278200,
278202,
},
["Vernichtender Blick"] = {
278201,
278764,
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
278218,
307376,
},
["Leerentrance"] = {
278220,
},
["Check Bobber"] = {
278221,
},
["Borkenstacheln"] = {
278227,
},
["Wut des Waldlords"] = {
278231,
},
["Der angebissene Apfel"] = {
278234,
},
["Segen der See"] = {
278235,
},
["Ping Self - 7. Need Crimson Gale"] = {
278240,
},
["Tote Ziege"] = {
278241,
},
["Altvater Winters Ruhestein"] = {
278244,
},
["Die Blutschwall"] = {
278245,
},
["Alliance Boss 04 Defeated Convo 02"] = {
278247,
},
["Klingenblattsturm"] = {
278248,
278249,
},
["Event - Taelia Arrives"] = {
278250,
},
["Vogelsturm"] = {
278251,
},
["Segen des Ewigen Lichts"] = {
278254,
},
["Ping Self - 8. Boss Is Dead"] = {
278256,
},
["Toter Reiter"] = {
278259,
},
["Vibroverstärkt"] = {
278260,
},
["Dummy Will of the Corruptor Expires"] = {
278262,
},
["Dead Pig to Villager - Cosmetic Explosion"] = {
278266,
},
["Weisheit des Waldlords"] = {
278267,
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
["Segen der Ewigkeit"] = {
278285,
},
["Schrecken der Tiefe"] = {
278286,
313231,
313241,
313242,
313244,
},
["Krauloks Stärke"] = {
278287,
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
317252,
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
["Sog der Verdammnis"] = {
278317,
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
278332,
312712,
1221908,
},
["Entsetzliche Hymne"] = {
278343,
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
278686,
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
["Übler Makel"] = {
278350,
386931,
},
["Bluthass"] = {
278356,
278359,
},
["Überschäumende Wut"] = {
278364,
},
["Pechgetränkte Fackel"] = {
278367,
},
["Licht dimmen"] = {
278369,
},
["Schwarz wie Pech"] = {
278373,
},
["Nachgeschärft"] = {
278376,
},
["Erhöhte Skrupellosigkeit"] = {
278377,
278831,
},
["Dunkle Intensität"] = {
278378,
278379,
},
["Seegewitter"] = {
278381,
278382,
},
["Peitschendes Gewitter"] = {
278383,
},
["Sturmbeschwörung"] = {
278385,
},
["Kaltherzige Instinkte"] = {
278388,
278389,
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
["Rauschender Wind"] = {
278400,
278403,
410873,
410997,
},
["Teleport to the Great Sea (Backup)"] = {
278404,
279728,
},
["Ping Luci to Move"] = {
278405,
},
["Rachsüchtiger Ausbruch"] = {
278406,
},
["Weather - Heavy Rain (Unique)"] = {
278408,
},
["Trügerischer Hieb"] = {
278409,
},
["Disharmonisches Shanty"] = {
278410,
278412,
},
["Improvisierter Azeritdetektor"] = {
278411,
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
317627,
317630,
317631,
317634,
317699,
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
["Blasen beschwören"] = {
278459,
278460,
},
["Bildnisrekonstruktion"] = {
278474,
278476,
278602,
},
["Ewige Runenwaffe"] = {
278479,
278534,
278543,
},
["Killerfrost"] = {
278480,
278603,
},
["Entzündete Wunden"] = {
278482,
},
["Knochen der Verdammten"] = {
278484,
279502,
279503,
},
["Letzte Überraschung"] = {
278489,
279606,
},
["Durstige Klingen"] = {
278493,
278729,
278736,
},
["Cosmetic - Sit (WASit01) - Kmart"] = {
278498,
},
["Sturmgleiter"] = {
278499,
},
["Augen voll Wut"] = {
278500,
279442,
},
["Kreis der Bindung"] = {
278502,
278766,
278769,
389718,
},
["Aufstiegsritual"] = {
278503,
278504,
},
["Mondschrapnell"] = {
278507,
279641,
415169,
},
["Chirurgenhände"] = {
278508,
},
["Spritzende Schnitte"] = {
278509,
279468,
279471,
},
["Blutige Regeneration"] = {
278510,
279536,
279537,
1214404,
},
["Mitternachtslachs"] = {
278512,
278517,
},
["Malaria"] = {
278516,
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
["Rudelalpha"] = {
278528,
},
["Schnellnachladen"] = {
278530,
431156,
},
["Überleben der Wildnis"] = {
278532,
279589,
},
["Aufdringlich nah"] = {
278533,
279591,
279593,
},
["Elektrisierender Funke"] = {
278536,
279080,
279081,
},
["Explosionsecho"] = {
278537,
},
["Doppeleinäscherung"] = {
278538,
279084,
},
["Flammende Gedanken"] = {
278539,
279715,
383499,
383501,
},
["Weißer Tod"] = {
278541,
285369,
372452,
1281638,
},
["Die Sandbar"] = {
278545,
},
["Carrying War Trike Battery"] = {
278547,
},
["Seelenfetisch"] = {
278551,
278556,
278561,
278563,
278567,
},
["Alle Mann an Deck!"] = {
278552,
278555,
278568,
1239350,
1239859,
},
["Ruhestein des kopflosen Reiters"] = {
278559,
},
["Niuzaos Training"] = {
278569,
278767,
383714,
383733,
},
["Beulen und Geschwüre"] = {
278570,
},
["Schlüpfrige Fußarbeit"] = {
278571,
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
278576,
279603,
388551,
388555,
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
278580,
391330,
},
["Tooltip Test"] = {
278588,
},
["Enterkralle"] = {
278592,
278601,
278604,
},
["Gnade des Justiziars"] = {
278593,
278784,
278785,
},
["Anbrechender Morgen"] = {
278594,
279406,
387879,
1253363,
1253364,
1253370,
},
["Segelnder Schild"] = {
278605,
278951,
278954,
378457,
},
["Ping Treasure Chest"] = {
278606,
},
["Transform - Druid Bear Form - Night Elf"] = {
278608,
},
["Inspirierender Tatendrang"] = {
278609,
279387,
279397,
393019,
393020,
393022,
},
["Cosmetic - Stand and Drink Breakable (Meat)"] = {
278613,
},
["Personal Clone Desummon"] = {
278616,
280853,
},
["Unnachgiebiger Inquisitor"] = {
278617,
279201,
279204,
337297,
337315,
383388,
383389,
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
["Verächtliche Predigt"] = {
278629,
278904,
313267,
},
["Ausdauerndes Leuchten"] = {
278643,
279245,
},
["Wort der Besserung"] = {
278645,
},
["Taloc Override Display Power"] = {
278647,
},
["Gunst von Jani"] = {
278650,
},
["Spektralphönix"] = {
278656,
},
["Rote Karte"] = {
278660,
278669,
278673,
},
["Refrain des Wahnsinns"] = {
278661,
279572,
},
["Verborgenes Ersticken"] = {
278666,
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
278675,
278962,
},
["Schnoddergrog"] = {
278678,
},
["Der erste Tanz"] = {
278681,
278981,
382505,
470677,
470678,
},
["Tiefseedruck"] = {
278682,
},
["Naturgegebene Harmonie"] = {
278697,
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
440615,
440617,
455978,
456052,
470587,
1227704,
1227710,
1227713,
},
["Ruf von Wa'mundi"] = {
278712,
},
["Abscheuliche Verfassung"] = {
278714,
},
["Sprudelnde Geister"] = {
278715,
279504,
279505,
288384,
462383,
462384,
},
["Schnellaufladung"] = {
278716,
},
["Pressure Point (Passive)"] = {
278718,
},
["Plötzlicher Ausbruch"] = {
278721,
1260209,
},
["Erfolg fehlgeschlagen"] = {
278726,
1306394,
},
["Schreckliche Berufung"] = {
278727,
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
278737,
387396,
},
["Verbotenes Wissen"] = {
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
["Mehlbombe überschreiben"] = {
278739,
},
["Sirenengesang"] = {
278743,
278744,
},
["Tobende Verwüstung"] = {
278747,
278931,
387569,
387570,
},
["Chaotisches Inferno"] = {
278748,
279672,
279673,
1244788,
1244860,
},
["Herr des Krieges"] = {
278752,
279202,
279203,
},
["Entsetzliche Verzweiflung"] = {
278755,
},
["Verstärktes Herz von Azeroth"] = {
278756,
},
["Tollkühner Wirbel"] = {
278758,
279632,
283810,
293104,
293105,
1279954,
1279955,
},
["Überschreiben mit Bienenpheromonen"] = {
278759,
},
["Herzlose Repressalien"] = {
278760,
278991,
278999,
},
["Eiserne Festung"] = {
278765,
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
["Plasma verheeren"] = {
278772,
278773,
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
278783,
278787,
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
["Looted Treasure"] = {
278794,
},
["Ping Amaki Trolls"] = {
278798,
},
["Befehl des Pilzkönigs"] = {
278799,
278802,
278805,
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
["Großmeerrochen"] = {
278803,
},
["List des Löwen"] = {
278806,
},
["Vergiftetes Wasser"] = {
278811,
},
["Anmut des Löwen"] = {
278812,
278815,
},
["Lähmende Pfütze"] = {
278816,
},
["Schweres Netz"] = {
278822,
},
["Pfadfinder von Battle for Azeroth"] = {
278833,
281576,
},
["Sporgram hungert"] = {
278837,
278847,
},
["Blutige Eruption"] = {
278848,
278850,
278853,
278857,
278861,
},
["Portal zu den Docks von Sturmwind"] = {
278851,
},
["Buch signieren"] = {
278858,
},
["Kälte der Runen"] = {
278859,
278862,
},
["Gezeitenblutreaktion"] = {
278863,
},
["Turbogetrieben"] = {
278864,
278865,
},
["Aufschlitzen und Aufspießen"] = {
278866,
},
["Hilfspylon zum Aufziehen"] = {
278869,
},
["On the Eve - Kill Credit"] = {
278870,
281118,
},
["Zandalarita werfen"] = {
278872,
278879,
},
["Spektraler Schleier"] = {
278873,
},
["Leitfähige Antennen"] = {
278874,
278875,
},
["Giftiges Tentakel"] = {
278876,
278877,
},
["Summender Tau"] = {
278878,
},
["Mörderischer Blutsturz"] = {
278881,
278884,
278886,
278890,
278893,
},
["Milchkanne überschreiben"] = {
278892,
},
["Kräuterkundefalle - Sirenendorn - Allianz"] = {
278896,
},
["Sturm in der Flasche"] = {
278897,
278898,
},
["Blutkäfer beschwören"] = {
278899,
},
["Kräuterkundefalle - Sirenendorn - Horde"] = {
278900,
},
["Glühwürmchenhinterleib"] = {
278903,
},
["Steinbrecherschuppe"] = {
278907,
},
["Pfeilmacherfedern"] = {
278908,
278930,
},
["Fein gezackter Zahn"] = {
278909,
278911,
},
["Archäologie von Battle for Azeroth"] = {
278912,
},
["Leuchtenden Kugelfisch werfen"] = {
278913,
291110,
291112,
291114,
291117,
291119,
},
["Geisterhaftes Runengefängnis"] = {
278914,
},
["Grimmiger Schädelfetisch"] = {
278915,
},
["Heymans Ruhestein"] = {
278916,
278949,
},
["Gallertartiger Rogen"] = {
278918,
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
["Wallende Woge"] = {
278933,
278934,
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
["Verfallender Verstand"] = {
278961,
},
["Lightning Dissolve Out"] = {
278965,
283844,
},
["Feuriger Pegasus"] = {
278966,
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
["Gischtqualle"] = {
278979,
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
["Kardioschock"] = {
279014,
279015,
279016,
},
["Brennender Schlick"] = {
279017,
1301198,
},
["Teleport + Abandon"] = {
279018,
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
279031,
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
["Umarmt von der Finsternis"] = {
279048,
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
279068,
},
["Animierte mystische Waffen"] = {
279057,
279059,
},
["Verfluchte Vision"] = {
279058,
},
["Humpenhieb"] = {
279060,
303467,
305027,
},
["Gnollzielfass"] = {
279063,
},
["Geisterhaftes Leckerli"] = {
279065,
},
["Weary Spirit Binding Return"] = {
279066,
},
["Zeit beschleunigen"] = {
279067,
376908,
403912,
405671,
},
["Lauscht dem Rhythmus der Musik"] = {
279069,
279074,
279075,
281789,
291109,
291116,
},
["Partytotem beschwören"] = {
279072,
},
["Diskoqualle"] = {
279073,
},
["Feuergrube von Akunda"] = {
279076,
},
["Von Akunda entzündetes Feuer"] = {
279077,
},
["Läuternder Schwung"] = {
279078,
},
["Schädel des Reisenden"] = {
279083,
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
334810,
},
["Die Handwerkerterrasse"] = {
279088,
},
["Anfang vom Ende"] = {
279089,
},
["Kleintierverbrennung"] = {
279092,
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
["Sprengvorrichtung"] = {
279121,
},
["Skybox Aura"] = {
279122,
},
["Phasing"] = {
279123,
279124,
279125,
279126,
279127,
279128,
},
["Wühler"] = {
279129,
},
["Mit U-Boot fahren"] = {
279130,
279131,
},
["Fettspritzer"] = {
279137,
402237,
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
279151,
279162,
279163,
279164,
},
["Kampftrank der Beweglichkeit"] = {
279152,
279159,
279160,
279161,
},
["Kampftrank der Stärke"] = {
279153,
279168,
279169,
279170,
},
["Kampftrank der Ausdauer"] = {
279154,
279165,
279166,
279167,
},
["Crawg Eating"] = {
279156,
},
["Leerenechos"] = {
279157,
},
["Heymans Unterschlupf"] = {
279158,
},
["Brutus"] = {
279171,
},
["Blutsport"] = {
279172,
279193,
279194,
},
["Sonnencreme"] = {
279173,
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
["Abgrundaal"] = {
279205,
},
["Seebrisenhummel"] = {
279206,
},
["Falke von Korlach"] = {
279207,
},
["Drustvarferkel"] = {
279208,
},
["Rasendes Baumwollschwänzchen"] = {
279209,
},
["Gallenzahnhuscher"] = {
279210,
},
["Großschwingenara"] = {
279211,
},
["Mechanischer Präriehund"] = {
279212,
},
["Weidenwelpe"] = {
279213,
},
["Knöchelschnapper der Zandalari"] = {
279215,
},
["Blutschmauserlarve"] = {
279216,
},
["Der neugierige Tragg"] = {
279217,
},
["Klein Ben'fon"] = {
279218,
},
["Ranishuwinzling"] = {
279219,
},
["Spross von Jani"] = {
279220,
},
["Sumpfkröte"] = {
279221,
},
["Verfluchter Verhexer"] = {
279224,
372390,
},
["Sauroliskenjungtier"] = {
279225,
},
["Blaufalter"] = {
279226,
},
["Süßwasserzwicker"] = {
279227,
},
["Blutroter Frosch"] = {
279228,
},
["Torgas Taverne"] = {
279229,
},
["Muschelverkrusteter Einsiedlerkrebs"] = {
279230,
},
["Sandstachelwespe"] = {
279231,
},
["Cou'pa"] = {
279232,
},
["Fleischfressender Peitscher"] = {
279233,
},
["Azeriti"] = {
279234,
},
["Mehr Wumms"] = {
279235,
},
["Explosionstrümmer"] = {
279236,
1310487,
1310488,
1310489,
},
["Geißel von Zem'lan"] = {
279237,
279324,
},
["Champion der Vulpera"] = {
279238,
279327,
},
["Dünenreiter"] = {
279239,
279240,
279241,
279242,
279328,
},
["Widerliche Absonderung"] = {
279244,
},
["Den Geist betäuben"] = {
279246,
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
["Aus dem Leben eines Loas"] = {
279257,
},
["Tauchbartour"] = {
279258,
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
["Silberseiten"] = {
279266,
},
["Bissig"] = {
279268,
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
["Memento mori"] = {
279278,
296146,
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
315139,
315379,
315791,
316955,
317311,
320152,
320384,
321298,
321418,
321439,
321730,
321733,
324477,
324478,
324481,
325714,
328646,
328648,
328653,
328962,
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
["[DNT] Cancel Aura"] = {
279286,
289656,
305424,
306240,
306446,
308093,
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
453891,
453907,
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
1235598,
1239365,
1268740,
1270374,
1270388,
1270389,
1270390,
1272291,
1284812,
1288755,
1290663,
1290693,
1291711,
1291829,
1291864,
1293595,
1294047,
1295194,
1296171,
1300592,
1302387,
1315463,
1318911,
1325498,
1325752,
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
279295,
279296,
279297,
279298,
345037,
},
["[DNT] Cosmetic - Paintbrush in Mouth"] = {
279293,
},
["[DNT] Aura Test"] = {
279300,
},
["Hoffnungslosigkeit offenbaren"] = {
279301,
},
["Furor des Frostwyrms"] = {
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
["Brutosaurier mit Früchtebrot füttern"] = {
279312,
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
["+20 Ingenieurskunst von Kul Tiras"] = {
279347,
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
["Digitaler Assistent"] = {
279359,
},
["Legenden der Gezeitenweisen"] = {
279360,
},
["Störrischer Handschuh"] = {
279361,
},
["Sporonitbombe"] = {
279363,
279367,
},
["Unehrenhafte Entlassung"] = {
279364,
},
["Azerittropfen"] = {
279365,
},
["Mechanischer Hüpfer"] = {
279368,
},
["Seemannsgarn"] = {
279369,
},
["Gigantarantula"] = {
279371,
},
["Königinnenkobra"] = {
279372,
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
358668,
358669,
358670,
358671,
358672,
358673,
358674,
359066,
359067,
359068,
396940,
396941,
396942,
397028,
397029,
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
["Rüstung der Vulperaraufboldin"] = {
279407,
},
["Schlachtbanner der Voldunai"] = {
279408,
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
["Seuchenrausch"] = {
279415,
1259132,
1259141,
1259143,
},
["Schlachtmesser"] = {
279416,
279426,
},
["Erfahrener Soldat"] = {
279423,
},
["Verschollener Schnabelsaurus"] = {
279433,
},
["Kroggbaby"] = {
279435,
},
["Erderschütterndes Zertrümmern"] = {
279438,
279439,
},
["Quest Launch"] = {
279445,
279446,
279497,
285877,
285965,
410292,
},
["Durchstoß"] = {
279447,
315277,
315281,
315282,
320249,
},
["Zur Verantwortung ziehen"] = {
279448,
},
["Kamerablitz"] = {
279451,
},
["Strangulierender Schuss"] = {
279452,
279453,
},
["Sensenschlund des Eroberers"] = {
279454,
},
["Hochlandmustang"] = {
279456,
},
["Gezähmter Hochlandmustang"] = {
279457,
},
["Verlorene Flöte"] = {
279458,
},
["Verwirrende Fratze"] = {
279462,
279463,
},
["Zwielichträcher"] = {
279466,
},
["Klippenhornspringer"] = {
279467,
},
["Qinshos ewiger Hund"] = {
279469,
},
["Salzige Stöße"] = {
279470,
279472,
},
["Fahles Terrorhorn"] = {
279474,
},
["Dunkelrunenaxt"] = {
279479,
},
["Zeitstörung"] = {
279482,
},
["Rückblende"] = {
279486,
360819,
365972,
369285,
369483,
},
["Netz-o-Matik 5000"] = {
279490,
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
279524,
279525,
1263729,
1263743,
1263752,
1263774,
},
["Wildes Fleischreißen"] = {
279527,
},
["Genn"] = {
279530,
},
["Unterwasserspaziergang"] = {
279535,
381321,
},
["Meisterschütze"] = {
279538,
321293,
},
["Salzwasserspritzer"] = {
279539,
279542,
279543,
},
["Ankerstoß"] = {
279544,
},
["Shadow Visual State"] = {
279551,
},
["Verflochtene Mähne"] = {
279552,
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
["Schneller Albinoraptor"] = {
279569,
},
["Client-Szene abspielen"] = {
279570,
},
["Befreit"] = {
279573,
285868,
},
["Erstickendes Miasma"] = {
279575,
},
["Schreckenszeckensauger"] = {
279576,
},
["Drehende Klingen"] = {
279581,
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
["Eselchen"] = {
279608,
},
["Schädelreißer"] = {
279611,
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
["Portal: Astranaar"] = {
279624,
},
["Flauschiger Kriechling"] = {
279631,
},
["Schössling von Aldrus"] = {
279638,
},
["Barstand"] = {
279639,
281819,
},
["Lebhafter Geist"] = {
279642,
279646,
279647,
279648,
289335,
},
["Leerenzappler"] = {
279643,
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
["Titanenkügelchen"] = {
279657,
},
["Wusch"] = {
279658,
},
["Endemisches Virus"] = {
279660,
279661,
279662,
},
["Wuchernde Epidemie"] = {
279663,
},
["Blutgalle"] = {
279664,
},
["Azeritbrocken tragen"] = {
279668,
},
["Bakterieller Ausbruch"] = {
279669,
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
["Gnatz"] = {
279686,
},
["Laserpointer"] = {
279704,
279711,
279713,
312050,
340811,
},
["Cholerian"] = {
279723,
},
["Faulfeder"] = {
279724,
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
["Essenz der Beschwörung"] = {
279740,
279758,
279764,
279792,
},
["Schriftrolle des genüsslichen Rückrufs"] = {
279741,
},
["Innere Wahrheit"] = {
279742,
},
["Energy Gain [DNT]"] = {
279747,
},
["Maulwurfmaschine verlassen"] = {
279753,
288162,
},
["Robomaus"] = {
279765,
},
["Ulfars Segen"] = {
279766,
},
["Weidenpanzer"] = {
279767,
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
279778,
279779,
279793,
383193,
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
279786,
279791,
},
["Schicksal beschleunigen"] = {
279787,
279794,
279801,
279805,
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
["Nährendes Wachstum"] = {
279818,
},
["In Knolle"] = {
279819,
},
["Knolle beschwören"] = {
279820,
},
["Eisenborkenwurzeln"] = {
279821,
},
["Greifenreiter"] = {
279823,
},
["Rüstung von Elune"] = {
279828,
},
["Eruptives Potenzial"] = {
279829,
279830,
},
["In Donks Hand"] = {
279832,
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
279843,
443622,
1222737,
},
["Baum des Lebens beschwören"] = {
279849,
281466,
281467,
281518,
281519,
},
["Gletschereinschlag"] = {
279854,
279855,
279856,
378947,
379024,
379029,
},
["Anomaler Einschlag"] = {
279867,
},
["Düsterschwinge der Bleichborken"] = {
279868,
},
["Prometheusstrahl"] = {
279870,
279871,
279932,
},
["Lichtschauer"] = {
279872,
279873,
279874,
},
["Oberkommandant"] = {
279878,
279879,
279884,
279885,
305599,
},
["Schnelligkeit von Torga"] = {
279882,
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
279918,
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
279926,
279927,
279928,
},
["Fozrukling"] = {
279929,
},
["Kreischling"] = {
279930,
},
["Sporonite Bomb Achievement Credit"] = {
279931,
},
["Discordant Cadenza Trigger Aura"] = {
279933,
},
["Kohlenpfannenkappe"] = {
279934,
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
["Faulbauch"] = {
279963,
},
["Unten an den Aufzug teleportieren"] = {
279964,
},
["Giftige Fäule"] = {
279965,
279994,
},
["Herz verstärken"] = {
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
["Geisterhafte Erscheinung"] = {
279977,
},
["Maske des Syndikats"] = {
279983,
},
["Leerer Futtersack"] = {
279984,
},
["Magischen Spaßstein werfen"] = {
279989,
279995,
},
["Verstärkung des Herzens"] = {
279990,
280025,
280083,
280087,
280100,
280150,
280153,
280156,
280424,
},
["Herz von Azeroth verstärken"] = {
279991,
280026,
280029,
284183,
294718,
300948,
},
["Herzbannfluch"] = {
279997,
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
413113,
417799,
},
["Ritual durchführen: Schritt 1"] = {
280005,
},
["Ritual durchführen: Schritt 2"] = {
280006,
},
["Drustseelenfänger"] = {
280007,
},
["Seelenfänger verwenden"] = {
280008,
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
["Edles Ross"] = {
280017,
280189,
280191,
280192,
},
["Magie abwenden"] = {
280018,
280198,
},
["Cancel Shredder Summon"] = {
280019,
},
["Mantel der Verhüllung"] = {
280020,
280199,
280200,
280201,
},
["Rudelgefühl"] = {
280021,
280203,
280205,
},
["Verzweifelte Macht"] = {
280022,
280207,
280208,
},
["Ruhmreicher Moment"] = {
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
["Brutosaurier mit urzeitlicher Wassermelone füttern"] = {
280050,
},
["Brutosaurier mit Schlange am Spieß füttern"] = {
280051,
},
["Frostzorns Kühlbox"] = {
280053,
},
["Echo der Zeit"] = {
280057,
281224,
281225,
281629,
},
["Tiefgeschmiedeter Beschlag"] = {
280058,
},
["Schwarzfelsbeschlag"] = {
280059,
},
["Faulige Gliedmaße"] = {
280061,
297575,
297580,
},
["Massenverwirrung"] = {
280062,
297421,
},
["Glückbringendes Rattenschnurrhaar"] = {
280064,
},
["Hasenpfote"] = {
280065,
},
["Flitzblitzcola"] = {
280070,
},
["Abwehrkräfte stärkender Müsliriegel"] = {
280071,
},
["Minzkaugummi"] = {
280073,
},
["\"Gesunde\" Chips"] = {
280074,
},
["Eiserner Stern der Kor'kron"] = {
280075,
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
["Ungeschmiedete Rüstung"] = {
280080,
},
["Zurückgelassenes Signet"] = {
280081,
},
["Val'kyrgestalt"] = {
280082,
},
["Gong der Bleichborken"] = {
280084,
280086,
},
["Firelands Lava Visual DNT"] = {
280090,
},
["Selbstgebautes Fernrohr"] = {
280091,
},
["Gegenstandsstufe des Herzens von Azeroth erhöhen"] = {
280094,
295717,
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
280106,
281123,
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
["Verfolgungsmarkierung"] = {
280114,
1260255,
},
["Weggeworfener Zellenschlüssel"] = {
280118,
280124,
},
["Kovorkkostüm"] = {
280121,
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
["Molokmaskerade"] = {
280133,
},
["Feuerblitzgebräu"] = {
280134,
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
["Hummelbummel"] = {
280157,
},
["Council of Captains Intro Conversation"] = {
280162,
},
["Streubombenhagel"] = {
280163,
280662,
280663,
280984,
282825,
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
["Minibelagerungsturm"] = {
280185,
},
["Minikriegsmaschine"] = {
280188,
},
["Spielzeugbelagerungsturm"] = {
280190,
},
["Cosmetic - SitGround and Drink Breakable (Vulpera Gourd)"] = {
280194,
},
["Spielzeugkriegsmaschine"] = {
280196,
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
["Schnellapokalypse"] = {
280267,
280268,
280269,
},
["Verbesserter wütender Schlag"] = {
280270,
383854,
},
["Hexenwurst"] = {
280271,
280276,
},
["Belebende Aura"] = {
280279,
},
["Herzbannhexenwurst"] = {
280282,
},
["Dolch im Rücken"] = {
280284,
280285,
280286,
},
["Schnelle Rache"] = {
280288,
280289,
280290,
280291,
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
["Ritualtrommel von Oomgut"] = {
280308,
},
["Irrwisch auslöschen"] = {
280309,
},
["Weidenwelpe herstellen"] = {
280310,
},
["Finsterer Biss"] = {
280311,
},
["Council of Captains Outro Conversation"] = {
280314,
280341,
280342,
},
["Don't Stalk Me"] = {
280315,
280318,
280319,
280339,
280343,
280344,
},
["Nathaniel Test FullScreen FX"] = {
280316,
},
["Explodinator 5000"] = {
280327,
280328,
280329,
},
["Sonnenschuppenjungtier"] = {
280331,
},
["Blutsteintunnelgräber"] = {
280332,
},
["Schnaub"] = {
280333,
},
["Moschusflankenkälbchen"] = {
280334,
},
["Salzpanzerjungtier"] = {
280335,
},
["Kunchongjungtier"] = {
280336,
},
["Tiefenlichtgischtrenner"] = {
280337,
},
["Blutsauger der Voru'kar"] = {
280338,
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
280380,
280383,
280384,
386410,
389313,
390745,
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
280407,
280408,
280409,
},
["Rudelansporn"] = {
280410,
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
280418,
280437,
280612,
280613,
288144,
288145,
303351,
},
["Schwarzen Amboss reparieren"] = {
280420,
},
["Erdrückende Angst"] = {
280422,
281439,
351117,
351118,
357886,
},
["Ghulmonster"] = {
280428,
},
["Wirbelnde Sande"] = {
280429,
280432,
280433,
366091,
366092,
366097,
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
280446,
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
["Heilige Welle"] = {
280462,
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
["Unheilvoller Stachel"] = {
280521,
},
["Grimmiges Siegel"] = {
280523,
},
["Drohender Schrecken"] = {
280525,
280526,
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
280555,
280708,
280709,
},
["Lasermatrix"] = {
280559,
280702,
280703,
280705,
280706,
280707,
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
280577,
280778,
280780,
},
["Credit - Bloodfly"] = {
280578,
},
["Vergeltungsfuror"] = {
280579,
280785,
280787,
280788,
},
["Geballte Macht"] = {
280580,
280848,
},
["Vereinter Wille"] = {
280581,
280830,
280837,
},
["Schlachtfeldfokus"] = {
280582,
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
280598,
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
["Einzigartigkeit prüfen"] = {
280608,
352230,
},
["Schnellflutung"] = {
280614,
280615,
390290,
},
["Federsprunghüpfer"] = {
280617,
},
["Aufgeblähter Blutschmauser"] = {
280618,
},
["Macht des Befreiers"] = {
280623,
280851,
280852,
},
["Letzte Gabe"] = {
280624,
280860,
280861,
280862,
},
["Gemeinsam stärker"] = {
280625,
280865,
},
["Vereint stehen"] = {
280626,
280856,
280858,
},
["Schlachtfeldpräzision"] = {
280627,
280854,
280855,
282720,
},
["Anduins Hingabe"] = {
280628,
280872,
280874,
280876,
},
["Kerze aus Schnurrbartwachs"] = {
280632,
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
["Funkenspule"] = {
280655,
280846,
280847,
},
["R.I.P."] = {
280656,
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
["Wissen durch den Almanach 'Geschehen ist geschehen'"] = {
280670,
},
["Barbarische Eisenhalsberge"] = {
280671,
},
["Landois kritisches Auge"] = {
280672,
},
["Abwehrhaltung"] = {
280675,
328970,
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
["Hearthy raus"] = {
280726,
},
["Kübelpanzer"] = {
280727,
},
["Lord Knips"] = {
280728,
},
["Rasende Teufelskralle"] = {
280729,
},
["Reinherzrenner"] = {
280730,
},
["Legion Legendary - Increase Damage Done"] = {
280737,
},
["Legion Legendary - Reduces Damage Taken"] = {
280738,
},
["Legion Legendary - Increase Healing Done"] = {
280739,
},
["Legion Legendary - Increase Healing Done and Damage Done"] = {
280740,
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
["Dunkler Aufstieg"] = {
280800,
313264,
314312,
391109,
},
["Anbringen..."] = {
280825,
},
["Kriegsbanner des Helden von Orgrimmar"] = {
280827,
},
["Kriegsbanner des Champions von Sturmwind"] = {
280828,
},
["Bergen..."] = {
280834,
},
["Sabotieren..."] = {
280835,
},
["Ping Summons - Abandon Bombing Run"] = {
280836,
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
["Prestigeträchtiger blutgeschmiedeter Renner"] = {
281044,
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
["Instabile Vorrichtung"] = {
281104,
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
["Geist der Kaldorei"] = {
281126,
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
281194,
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
["Lil' Siege Tower Attack (DNT)"] = {
281220,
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
["Nebelmeisterschaft"] = {
281231,
},
["Lil' War Machine Attack (DNT)"] = {
281232,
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
["Ogerbotschafter"] = {
281266,
},
["Ölofen der Yaungol"] = {
281286,
},
["Lichtkugel der Jinyu"] = {
281288,
},
["Szene abspielen: Piraten fliehen auch"] = {
281292,
},
["[DNT] The Secret Weapon"] = {
281294,
},
["Troggverkleidung"] = {
281298,
},
["Den Ho-zen anhaben"] = {
281302,
},
["Toter Ho-zen"] = {
281303,
},
["Perfekt gereifte Banane ernten"] = {
281306,
},
["Preload Personal Phase"] = {
281307,
},
["Doug Test - Rampage"] = {
281316,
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
["Fan"] = {
281372,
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
["Portal: Dazar'alor"] = {
281402,
},
["Teleport: Dazar'alor"] = {
281404,
289283,
},
["Portal Effect: Boralus"] = {
281405,
283145,
},
["Portal Effect: Dazar'alor"] = {
281406,
283546,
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
["Nachhallen"] = {
281482,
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
["Prozessverbesserung"] = {
281543,
281797,
},
["Landois Prüfung"] = {
281544,
281545,
},
["Landois Erkenntnis"] = {
281546,
},
["Leyschocks großes Repositorium"] = {
281547,
},
["Nicht umkämpft"] = {
281561,
},
["Zul Spawn"] = {
281562,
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
283856,
283857,
283858,
283859,
285447,
285449,
285450,
285456,
285458,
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
["Der Turm ohne Spitze"] = {
281613,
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
281673,
281674,
281675,
281676,
281677,
281678,
281679,
281680,
281682,
281683,
281684,
281685,
281686,
281687,
281688,
281805,
},
["Cosmetic Scene - Ships Attacking Daelin's Gate"] = {
281681,
},
["Attrappe der Silbernen Hand"] = {
281695,
},
["Fail Quest \"Cities in Dust\" [DNT]"] = {
281701,
},
["Schild der wirbelnden Stürme"] = {
281702,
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
281712,
},
["Belohnung des Todes"] = {
281713,
},
["Meeresbrise"] = {
281723,
281724,
},
["Staubfinder des Käpt'ns"] = {
281725,
},
["Ankerkettengürtung"] = {
281726,
},
["Rastlosigkeit"] = {
281735,
281736,
281738,
281739,
281744,
},
["Flask of Invisibility (DNT)"] = {
281790,
},
["Präzisionsmodul"] = {
281791,
},
["Durchlaufkondensator"] = {
281792,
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
["Effizienzvorrichtung"] = {
281794,
},
["Adaptiver Schaltkreis"] = {
281795,
},
["\"Cities in Dust\" Quest Accept [DNT]"] = {
281811,
},
["Under Cover of Darkness/The Imposter: Mod Stealth Level [DNT]"] = {
281836,
},
["Handelswinde"] = {
281841,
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
["Test Pet"] = {
281878,
},
["Blood Troll Cannibalize (DNT)"] = {
281885,
},
["Boshafter schwarzer Kriegssäbler"] = {
281887,
},
["Boshafter weißer Kriegssäbler"] = {
281888,
},
["Boshaftes weißes Knochenross"] = {
281889,
},
["Boshaftes schwarzes Knochenross"] = {
281890,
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
283371,
454437,
454438,
454439,
},
["Taunt Proc Aura"] = {
281908,
},
["Geheimer Fisch"] = {
281910,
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
["Minnow Vac - Spawn Fish"] = {
281948,
},
["Glühende Kugel"] = {
281949,
},
["Zivilisierte Ohrfeige"] = {
281950,
},
["Köder der hundert Klafter"] = {
281953,
293394,
},
["Pterrordaxsturzflug"] = {
281954,
289674,
},
["FX - Test - Mind Blast + Stun"] = {
281957,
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
281992,
281995,
},
["Piranhado"] = {
281983,
281984,
281985,
281990,
281996,
},
["Kugelfischgift"] = {
281993,
},
["Chibo verletzt"] = {
281994,
},
["Heilungswucht"] = {
281998,
284505,
},
["Heilende Fluten"] = {
281999,
1238147,
},
["Erics Test"] = {
282000,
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
282027,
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
290308,
},
["Jadeschlange"] = {
282033,
284155,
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
1262501,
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
["Avatar des Lichts"] = {
282078,
282091,
},
["Pakt der Loa"] = {
282079,
282080,
},
["Entblößender Schlag"] = {
282081,
},
["Bestialische Combo"] = {
282082,
289556,
},
["Bestialischer Schlag"] = {
282083,
283078,
},
["Fauliger Schleim"] = {
282084,
306806,
306807,
326176,
},
["BUMM-O-MAT 9000"] = {
282086,
282123,
282125,
286694,
377676,
377680,
383995,
383996,
},
["Hammer der Rache"] = {
282092,
282096,
282097,
282108,
282127,
282132,
},
["Geschenk des Windes"] = {
282098,
288304,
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
["Regelmäßiger Feuerschaden"] = {
282106,
},
["Pa'kus Zorn"] = {
282107,
282109,
282118,
282827,
283690,
},
["Helden verkörpern: Seuchenritter"] = {
282111,
},
["Ausdauernde Rache"] = {
282112,
},
["Infiltrieren"] = {
282119,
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
["Schleichende Verhexung"] = {
282135,
282136,
283193,
290572,
290573,
290610,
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
322490,
322491,
322492,
329112,
329116,
341565,
},
["Notfallevakuierung"] = {
282150,
},
["Sprengkanone"] = {
282153,
282182,
283004,
287851,
287890,
288166,
289928,
290502,
290704,
352903,
352906,
352907,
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
291370,
291376,
291441,
291453,
},
["Satinarmschienen des düsteren Kämpfers"] = {
282164,
282165,
282166,
},
["Satingürtel des düsteren Kämpfers"] = {
282168,
282169,
282170,
},
["Dreizack der Tiefsee"] = {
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
282176,
282177,
},
["Hallendes Schmettern"] = {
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
["Hallendes Echo"] = {
282181,
},
["Seuchenbomben sabotieren"] = {
282189,
},
["Megatomare Zielsuchrakete"] = {
282190,
282212,
282213,
282215,
},
["Satinfäustlinge des düsteren Kämpfers"] = {
282191,
282192,
282193,
},
["Satinstiefel des düsteren Kämpfers"] = {
282194,
282195,
282196,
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
282275,
282276,
},
["Ausgebrannt"] = {
282207,
369571,
369576,
415311,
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
["Drew's Test Spell"] = {
282246,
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
282278,
282281,
},
["Helden verkörpern: Hüter des Hains"] = {
282284,
},
["Kettenarmschützer des düsteren Kämpfers"] = {
282287,
282288,
282289,
},
["Kettentaillenschutz des düsteren Kämpfers"] = {
282290,
282291,
282292,
},
["Nachtflutsphäre"] = {
282294,
282295,
},
["Abominable Enrage Ready"] = {
282297,
},
["Schimäre der Kaldorei beschwören"] = {
282300,
},
["Schimäre der Kaldorei"] = {
282301,
282304,
},
["Kettengamaschen des düsteren Kämpfers"] = {
282302,
282303,
282305,
},
["Kettenstulpen des düsteren Kämpfers"] = {
282306,
282307,
282308,
},
["Kettentreter des düsteren Kämpfers"] = {
282309,
282310,
282311,
},
["Lederarmschützer des düsteren Kämpfers"] = {
282312,
282313,
282314,
},
["Ledertaillenschutz des düsteren Kämpfers"] = {
282318,
282319,
282320,
},
["Ledergamaschen des düsteren Kämpfers"] = {
282321,
282322,
282323,
},
["Lederstulpen des düsteren Kämpfers"] = {
282324,
282325,
282326,
},
["Ledertreter des düsteren Kämpfers"] = {
282327,
282328,
282329,
},
["Ergreifende Wurzeln"] = {
282332,
},
["Beutel mit Rauchbomben"] = {
282333,
282350,
},
["Cleanup Smoke Bombs"] = {
282335,
},
["Meeresriesengestalt"] = {
282336,
287619,
},
["Intuitionsstab des düsteren Kämpfers"] = {
282343,
282344,
282345,
},
["Grunzerwächter"] = {
282348,
},
["Abomination: Summon Vehicle"] = {
282355,
},
["Schiffskanonen benutzen"] = {
282357,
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
["Mirjams mystisches Elixier"] = {
282368,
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
["Aphotischer Blitz"] = {
282386,
283524,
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
282412,
},
["Gnomischer Energieschild"] = {
282401,
},
["Funkenimpuls"] = {
282406,
282408,
284283,
289226,
289228,
289232,
289233,
},
["Vom Tod berührt"] = {
282415,
},
["Combat Phase Aura"] = {
282421,
353039,
},
["Sturmschuppen"] = {
282422,
282436,
283678,
283687,
},
["Reifer Grünkohl"] = {
282426,
},
["Lecker Gemüse"] = {
282429,
},
["Erdrückende Zweifel"] = {
282432,
282437,
287762,
322262,
327474,
336581,
1271463,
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
282460,
282554,
282555,
282556,
},
["Shadowy Ghost Visual State, Purple"] = {
282464,
299145,
},
["Synchronous Thread - Aura"] = {
282465,
},
["Voodooentladung"] = {
282467,
282468,
282469,
282471,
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
["Zeitheilung"] = {
282473,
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
["Sporen des Hains"] = {
282483,
},
["Üb3r-aufgemotzte Zielattrappe beschwören"] = {
282485,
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
282506,
},
["CK Test Heartbeat Buff"] = {
282510,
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
282515,
287817,
},
["Üb3r-Atem"] = {
282516,
},
["Furchterregendes Echo"] = {
282517,
},
["Üb3rwächt3r Mk. X8.0 beschwören"] = {
282519,
},
["Gespenst des Todes"] = {
282523,
282526,
},
["Erfindet!"] = {
282525,
282539,
282591,
298196,
298221,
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
["Tödliches Echo"] = {
282545,
},
["Iron Stores - Can Collect"] = {
282550,
},
["Leerenbeben"] = {
282552,
452980,
452981,
},
["Arsenal"] = {
282557,
285157,
},
["Dunkler Bote"] = {
282561,
},
["Machtversprechen"] = {
282562,
282566,
287770,
316759,
316762,
316767,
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
["Zerebralattacke"] = {
282589,
285154,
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
["Portal: Alte Handelsstraße"] = {
282603,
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
282617,
282619,
282623,
},
["Bezeugt das Ende"] = {
282621,
283540,
291580,
291582,
},
["Unbeständige Azeritexplosion"] = {
282624,
},
["Glutmähne beschwören"] = {
282626,
},
["Unvollständige Gestalt"] = {
282630,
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
["Pakt der Rastlosen"] = {
282675,
},
["Unlearn Inscription Recipes - Draenor Inscription Not Learned (DNT)"] = {
282677,
},
["Streitross von Kul Tiras"] = {
282682,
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
["Ozeanrelikt finden"] = {
282698,
282712,
282714,
},
["Blitz schleudern"] = {
282700,
282706,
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
["Bestäubungsgas"] = {
282713,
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
282738,
283012,
283053,
283156,
283665,
284733,
284734,
286769,
286770,
},
["Zanchul Seance Phase"] = {
282739,
},
["Local Transportation - Boralus [DNT]"] = {
282740,
},
["Umbralhülle"] = {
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
["Sturm der Vernichtung"] = {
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
["Gewebe der Zeit"] = {
282746,
},
["Iwens Verzauberungsrute"] = {
282748,
287494,
},
["Obhut der Tiefe"] = {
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
["Lunarsputum"] = {
282763,
},
["Betäubung des inaktiven Golems"] = {
282764,
},
["Gezeitenhüter neu verzaubern"] = {
282765,
},
["Trümmer animieren"] = {
282767,
},
["Beruhigendes Mondlicht"] = {
282768,
},
["Gezeitenhüter verzaubern"] = {
282769,
},
["Nagahaut"] = {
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
["Banner entfernen"] = {
282790,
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
["Feenlicht"] = {
282798,
},
["Flug der Feen"] = {
282799,
},
["Platinpanzerung"] = {
282801,
299869,
},
["Geätztes Gefäß des düsteren Kämpfers"] = {
282803,
282804,
282805,
},
["Diskombobulator des düsteren Kämpfers"] = {
282806,
282807,
282808,
},
["Sturmstahlvernichter des düsteren Kämpfers"] = {
282809,
282810,
282811,
},
["Abgetrennte Qual"] = {
282812,
282813,
282814,
282817,
},
["Fire - large Cosmetic"] = {
282821,
},
["Pa'ku beschwören"] = {
282822,
},
["Schrei der Gefallenen"] = {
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
["Gestohlener Tarner 55"] = {
282824,
},
["Goblinischer Schockzauberschutz"] = {
282826,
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
282841,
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
282855,
282857,
},
["Darktide Cannon Death"] = {
282852,
},
["Summon Crawler Mine - Aura"] = {
282856,
},
["Stangenwaffe des düsteren Kämpfers"] = {
282859,
282860,
282861,
},
["Zorn des düsteren Kämpfers"] = {
282862,
282863,
282864,
},
["Zauberklinge des düsteren Kämpfers"] = {
282865,
282866,
282867,
},
["Deckstampfer des düsteren Kämpfers"] = {
282868,
282869,
282870,
},
["Entersäbel des düsteren Kämpfers"] = {
282871,
282872,
282873,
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
282878,
282879,
},
["Abyssischer Zusammenbruch"] = {
282886,
284809,
},
["Minenstopper"] = {
282888,
},
["Plattenarmschützer des düsteren Kämpfers"] = {
282889,
283237,
283238,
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
393359,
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
282930,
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
["Flammen der Bestrafung"] = {
282939,
283063,
287513,
287659,
},
["Azerittruhe beschwören"] = {
282941,
},
["Our War Continues Kill Credit"] = {
282948,
},
["Brief übergeben"] = {
282950,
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
["Portal Effect: Suramar Jeweled Estate"] = {
283001,
},
["On Deck Cosmetic"] = {
283003,
},
["Rekonfigurierten Umgebungssicherer beschwören"] = {
283007,
},
["Pfützenstampfer"] = {
283017,
283018,
},
["Salzwasserfontäne"] = {
283024,
283064,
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
["Megatomares Feuer"] = {
283069,
},
["Zeitriss beschwören"] = {
283074,
},
["Meeressalzschild"] = {
283080,
},
["Portal Effect: Northrend Bronze Dragonshrine"] = {
283081,
},
["Kanoniere befehligen"] = {
283082,
283083,
},
["Wartende Kanoniere der Horde"] = {
283084,
},
["Üb3r-Modul: Zielattrappe"] = {
283094,
},
["Increase Size - Cosmetic"] = {
283095,
426033,
449967,
},
["Üb3r-Modul: Bombenbots mit kurzer Lunte"] = {
283098,
283399,
},
["Zeitweberin Delormis Kanalisierung"] = {
283099,
},
["Üb3r-Modul: Wächt3r Mk. X8.0"] = {
283100,
},
["Dreizackkopfstück"] = {
283101,
284416,
},
["Dreizackschaft"] = {
283102,
284417,
},
["Holding Treasure Sack + Pirate Flag (Vulpera Male)"] = {
283103,
},
["Mechexplosion"] = {
283113,
},
["Brutzelbüchse der Venture Co."] = {
283117,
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
["Gewitterknall"] = {
283124,
},
["Tödliches Klagen"] = {
283127,
283129,
286919,
286920,
286947,
287101,
287102,
},
["Azeritbombe platzieren"] = {
283128,
},
["Ausbruch des Grabes"] = {
283130,
},
["Zeitportalerhöhung"] = {
283131,
},
["Zeitportalverringerung"] = {
283132,
},
["Puls der Unsterblichen"] = {
283136,
},
["Relikt Macht verleihen"] = {
283139,
283141,
},
["Stärke des Grufthauchs"] = {
283140,
},
["Magnetarm"] = {
283143,
283146,
283534,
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
["Zeichen des Grufthauchs"] = {
283151,
283152,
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
283199,
286117,
286167,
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
460640,
472431,
1217012,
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
283224,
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
["Bwonsamdis Infusion"] = {
283232,
},
["Waldlandgift"] = {
283233,
},
["Grüner Speer"] = {
283234,
},
["Hand der See"] = {
283235,
284525,
},
["Plattentaillenschutz des düsteren Kämpfers"] = {
283239,
283240,
283241,
},
["Plattenbeinschützer des düsteren Kämpfers"] = {
283242,
283243,
283244,
},
["Plattenstulpen des düsteren Kämpfers"] = {
283245,
283247,
283248,
},
["Anims: Stand/Run/Fly/Swim/Walk/Sprint -> Hover"] = {
283246,
},
["Plattenstiefel des düsteren Kämpfers"] = {
283249,
283250,
283251,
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
["Schädliche Ranken"] = {
283258,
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
["Freudensprung"] = {
283353,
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
283368,
283370,
284554,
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
["Gigavoltentladung"] = {
283411,
288806,
288810,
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
["Schild aufstellen"] = {
283455,
291486,
},
["Seuchenverwundbarkeit"] = {
283495,
},
["Konfiszierter Goblinschraubenschlüssel"] = {
283502,
},
["Gequälte Geister"] = {
283504,
391284,
},
["Bernsteinsamenbrötchen werfen"] = {
283511,
},
["Xal'atath verstärken"] = {
283517,
},
["Infinite Delormi Exit Visual"] = {
283519,
},
["Übergang des ewigen Drachenschwarms"] = {
283531,
},
["Elchgestalt"] = {
283536,
425281,
1303884,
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
["Heilige Klinge"] = {
283572,
283573,
383342,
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
283589,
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
["Aufrechterhaltene Beschwörungen entfernen"] = {
283605,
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
["Göttliche Entladung"] = {
283626,
},
["Blendender Glaube"] = {
283650,
283651,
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
["Leerenstein gefunden"] = {
283669,
},
["Ruf der Schimäre"] = {
283683,
283684,
},
["Akundas Zorn"] = {
283685,
283692,
286811,
286821,
},
["Siegel der Reinheit"] = {
283686,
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
["Feuriger Tod (Rückstoß)"] = {
283722,
360037,
},
["Ballonpferd"] = {
283740,
},
["Ballonmurloc"] = {
283741,
},
["Ballonwolf"] = {
283744,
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
["Lineal beschwören"] = {
283796,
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
["MEKA-Brecher"] = {
283829,
},
["NanoMEKs"] = {
283831,
},
["Nanoverbrennung"] = {
283837,
283838,
284762,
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
["Rhan'kas Fluchtplan"] = {
283910,
},
["Klagelied der Dunkelschuppen"] = {
283911,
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
["Richturteil: Rechtschaffenheit"] = {
283933,
},
["Segen der Keuschheit"] = {
283934,
283936,
},
["Schutzsegen"] = {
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
["Summon Exploding Magmite Dummy Spell"] = {
283954,
},
["Siegel entfesseln"] = {
283955,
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
["Teleport: Horde Duo"] = {
283971,
},
["Teleport: Alliance Duo"] = {
283972,
},
["Teleport: Monkey Boss"] = {
283973,
283974,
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
["Feuerprobe"] = {
284058,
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
284123,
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
["AzerMEK Lazer Area"] = {
284100,
284102,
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
284121,
381593,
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
["Kill AzerMEK Beam Endpoint"] = {
284172,
},
["Hyperantriebsentladung"] = {
284177,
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
["Instabile Zeitverschiebung"] = {
284206,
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
1264653,
},
["Opening Statements Conversation"] = {
284244,
291828,
},
["Bwonsamdis Handel"] = {
284245,
288186,
289422,
289424,
289918,
},
["Paint Sprayers - Green"] = {
284248,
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
["Magische Umleitung"] = {
284264,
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
284275,
284292,
284293,
284294,
},
["Vertrag: Die Eidgebundenen"] = {
284277,
284295,
284296,
284297,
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
["Xal'atath, Klinge des Schwarzen Imperiums"] = {
284289,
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
["Gezeitensalve"] = {
284316,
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
["Meeressturm"] = {
284360,
284361,
284362,
284365,
284367,
284369,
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
286495,
286496,
},
["Untergang des Meeres"] = {
284407,
},
["Runenmachtkern verzaubern"] = {
284415,
},
["Sengender Boden"] = {
284424,
328054,
328055,
328056,
424499,
425438,
425451,
},
["Chischock"] = {
284434,
},
["Frostkugel beschwören"] = {
284435,
},
["Seal of Reckoning Generate Stack"] = {
284437,
},
["Feuerfass"] = {
284442,
284759,
},
["Vol'jins Tod"] = {
284444,
},
["Bwonsamdis Segen"] = {
284446,
284568,
288189,
289169,
290373,
},
["Chi-Jis Lied"] = {
284451,
284453,
286367,
286368,
286369,
286370,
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
["Entfesselte Erde"] = {
284465,
398883,
398941,
},
["Entfesseltes Feuer"] = {
284467,
408094,
},
["Siegel der Vergeltung"] = {
284469,
348506,
348507,
377053,
1302139,
},
["Tödliche Verhexung"] = {
284472,
},
["Richturteil: Abrechnung"] = {
284474,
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
["Pulsbeschleunigendes Gift"] = {
284493,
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
284502,
284503,
292691,
292692,
297952,
},
["Xals Ende"] = {
284504,
},
["Reparaturprotokoll"] = {
284507,
286309,
300171,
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
284519,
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
284547,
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
["Saphir des Rückenwinds"] = {
284567,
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
["Arcane Teleport Beacon"] = {
284612,
284617,
284619,
},
["Im Reich des Todes zuhause"] = {
284613,
},
["Fokussierter Animus"] = {
284614,
284624,
},
["Balkonflug"] = {
284615,
290410,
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
284638,
284639,
284640,
},
["Return with Bombs Credit"] = {
284641,
},
["Leerer Ozean"] = {
284642,
},
["Topas des strahlenden Sonnenlichts"] = {
284645,
},
["Leerer Dolch"] = {
284646,
},
["Aura of Krag'wa"] = {
284647,
284650,
284655,
},
["A'lar beschwören"] = {
284648,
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
284662,
284676,
286537,
290448,
290450,
},
["Bwonsamdis Zorn"] = {
284663,
284666,
284673,
284687,
286672,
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
284677,
285188,
286729,
},
["Meteorsprung"] = {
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
["Bundle of Hard Wood Trap (DNT)"] = {
284729,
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
284750,
285252,
},
["Ultramagnetisiert"] = {
284753,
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
["Wehmütige Geister"] = {
284786,
},
["Altar der Stürme"] = {
284792,
},
["Wallender Donner"] = {
284793,
},
["Leuchten des Grabes"] = {
284796,
},
["Rhythmus der Knochenlosen"] = {
284797,
},
["Gütiges Strahlen!"] = {
284798,
},
["Derek Proudmoore Revived (DNT)"] = {
284800,
},
["Strahlende Aura"] = {
284802,
447250,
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
["Irdene Wurzeln"] = {
284817,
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
["Sengende Detonation"] = {
284831,
284846,
289915,
289916,
401525,
401628,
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
["Berührung des Untergangs"] = {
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
284914,
284960,
},
["Nazjatar Rep Dude 1 - XP Bar"] = {
284916,
},
["Außenposten zurückerobern"] = {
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
["Translocation Pedestal Visual (Brackish Orb)"] = {
284931,
},
["Massenleiden"] = {
284935,
284936,
284939,
},
["Klagelied der Gier"] = {
284941,
284942,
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
285000,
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
["Giftkrötenschleim"] = {
285010,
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
285043,
353496,
354014,
354301,
363285,
},
["Krötengift"] = {
285044,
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
295689,
313334,
313609,
},
["Geschenk überreicht"] = {
285062,
},
["Nazjatar Rep Dude 2 - XP Bar"] = {
285065,
},
["Gefrierender Gezeitentümpel"] = {
285075,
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
["Verstärkte Tiefseebundhosen"] = {
285085,
},
["Verstärkte Tiefseehandschuhe"] = {
285086,
},
["Verstärkte Nebelschuppenstiefel"] = {
285087,
},
["Verstärkte Nebelschuppenbeinschützer"] = {
285088,
},
["Verstärkte Sturmstahlgürtung"] = {
285089,
},
["Verstärkte Sturmstahlbeinschützer"] = {
285090,
},
["Verstärkte Sturmstiefel"] = {
285091,
},
["Verstärkte Sturmgamaschen"] = {
285092,
},
["Getemperte Tiefseebundhosen"] = {
285093,
},
["Getemperte Tiefseehandschuhe"] = {
285094,
},
["Getemperte Nebelschuppenstiefel"] = {
285095,
},
["Getemperte Nebelschuppenbeinschützer"] = {
285096,
},
["Getemperte Sturmstahlgürtung"] = {
285097,
},
["Getemperte Sturmstahlbeinschützer"] = {
285098,
},
["Getemperte Sturmstiefel"] = {
285099,
},
["Getemperte Sturmgamaschen"] = {
285100,
},
["Meeresflut"] = {
285118,
285125,
287900,
288258,
290692,
290693,
290694,
456229,
},
["Pechschwärze zurücksetzen"] = {
285137,
},
["GreenReset"] = {
285138,
},
["Instabiles Gebrechen - Ansteckung"] = {
285149,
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
285185,
285210,
285214,
285225,
285226,
},
["Abnehmbare Sägeblätter"] = {
285191,
},
["AI Grant Healthstone Charges"] = {
285192,
},
["Todessiechen"] = {
285195,
289926,
},
["Schlingendes Dorngestrüpp werfen"] = {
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
["Gezeitenelementar beschwören"] = {
285257,
},
["Xal'atath Consumes"] = {
285258,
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
["Sengende Wellen"] = {
285280,
285281,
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
285292,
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
452895,
452903,
452905,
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
285319,
285321,
285322,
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
["Unnatürliche Regeneration"] = {
285333,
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
1237011,
},
["Trank der Vermenschlichung"] = {
285343,
285429,
287431,
290426,
290429,
290685,
},
["Unerträgliche Augen von N'Zoth"] = {
285345,
285932,
285951,
286110,
295737,
},
["Feuerplage"] = {
285346,
285347,
285349,
285355,
290212,
},
["Sturmesheulen"] = {
285350,
285426,
287144,
},
["Play RTC: [TNW] Tyrande's Darkening Event"] = {
285352,
},
["Play RTC: [TNW] Tyrande's Darkening"] = {
285354,
291099,
},
["T-Shirt-Enthusiast"] = {
285357,
},
["Talanjis Hilfe"] = {
285358,
},
["N'Zoths durchdringender Blick"] = {
285359,
285367,
},
["Zenit der Weißen Dame"] = {
285360,
},
["Ruhestein des Mondältesten"] = {
285362,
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
["N'Zoths Augen"] = {
285376,
},
["K.4.M.P.F.-Mine"] = {
285377,
1215039,
1215072,
1216431,
1216432,
1216433,
},
["Urzorn"] = {
285381,
468881,
1266302,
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
["Q. Pidos herziger Ruhestein"] = {
285424,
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
285443,
294977,
},
["Versteinerndes Sternenlicht"] = {
285441,
285442,
},
["N'Zoths Geschenk: Obskurität"] = {
285446,
285453,
285457,
285461,
285462,
285465,
285467,
},
["Diskom-BOMB-ulator"] = {
285454,
285460,
},
["Ring des Eises"] = {
285459,
287198,
287199,
288213,
290036,
305501,
},
["The Dead of Night Wrap Up"] = {
285463,
},
["Dead of Night Wrap Up"] = {
285464,
},
["Donnerstoß"] = {
285469,
285470,
},
["Gefrorener Schwall"] = {
285471,
285472,
},
["T-Shirt-Kanone"] = {
285473,
285474,
},
["Obskurität"] = {
285477,
},
["Ermüdender Schlag"] = {
285478,
},
["Wildheit der Skrog"] = {
285482,
285483,
},
["Laterne bereit"] = {
285487,
285938,
},
["Verschlingende Wurzeln"] = {
285488,
285613,
286416,
286499,
286776,
},
["Macht des Schwarzschlunds"] = {
285489,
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
285495,
285496,
},
["Gurubashistolz"] = {
285499,
285500,
},
["Focusing Ruby Visual"] = {
285502,
},
["Arcane Amethyst Visual"] = {
285505,
},
["Munitionsfass"] = {
285507,
285508,
285566,
292899,
292900,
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
["Blaues Drachenkopfkostüm"] = {
285519,
},
["Grünes Drachenkopfkostüm"] = {
285520,
},
["Blaues Drachenkörperkostüm"] = {
285521,
},
["Grünes Drachenkörperkostüm"] = {
285522,
},
["Blaues Drachenschwanzkostüm"] = {
285523,
},
["Grünes Drachenschwanzkostüm"] = {
285524,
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
285562,
285713,
},
["Initial talk at Rastakhan's body (DNT)"] = {
285563,
291575,
},
["Ätzende Galle"] = {
285565,
388349,
460976,
470612,
1292185,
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
["Gruftblitz"] = {
285572,
288693,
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
286671,
286695,
291156,
},
["Vantusrune: Schlacht von Dazar'alor"] = {
285591,
285639,
285640,
285641,
},
["Ghost Trap Stealth (DNT)"] = {
285593,
},
["Dunkles Erwachen"] = {
285599,
285807,
286784,
453271,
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
["_JKL - Item Targeting Test"] = {
285631,
},
["Alle Rituale der Val'kyr abbrechen"] = {
285633,
},
["Tigerpfote"] = {
285634,
},
["N'Zoths Geschenk: Hysterie"] = {
285638,
285642,
},
["Kampfquieken"] = {
285643,
},
["Verzauberte Tikimaske"] = {
285644,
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
["Unstillbare Qualen"] = {
285652,
295609,
},
["Die Unwürdigen fressen"] = {
285653,
285676,
},
["Blitzdetonation"] = {
285654,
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
285659,
285661,
},
["Affenreizerkern entladen"] = {
285660,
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
["N'Zoths Geschenk: Wahnsinn"] = {
285685,
},
["Explosive Säure"] = {
285691,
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
285706,
285895,
},
["AI Buff Watcher"] = {
285707,
},
["Frozen Solid Summon"] = {
285709,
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
285724,
285729,
285730,
287498,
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
404513,
404515,
404516,
404517,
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
331998,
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
["Apply Equipment"] = {
285842,
},
["Rotkammtarantel"] = {
285843,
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
["Xal'atath platzieren"] = {
285862,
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
285878,
285879,
286706,
286708,
287931,
},
["Außenpostenausbau"] = {
285881,
285962,
286355,
286412,
286668,
286756,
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
["Vantusrune: Tiegel der Stürme"] = {
285902,
285925,
285926,
285927,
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
["Teleport: Dwarf Paladin"] = {
285930,
},
["Teleport: Zandalari Paladin"] = {
285931,
},
["Water Channel Omni"] = {
285934,
},
["Eilende Winde"] = {
285945,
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
285958,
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
["Vitalität wiederherstellen"] = {
285966,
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
["Stun Bot Self Destruct Timer"] = {
286030,
286034,
},
["Ruhestein des Nobelgärtners"] = {
286031,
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
["Teleport: Treasure Guardian"] = {
286043,
},
["Teleport: Loa Council"] = {
286044,
},
["Teleport: King Rastakhan"] = {
286045,
},
["Teleport: Mekkatorque"] = {
286048,
},
["Sanguinated Feast Bunny Cosmetic"] = {
286049,
},
["Hyperantrieb"] = {
286051,
},
["Teleport: Sea Priest Harbor"] = {
286052,
},
["Teleport: Jaina"] = {
286053,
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
286121,
286130,
286131,
286175,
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
286178,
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
286559,
},
["Blue Visual"] = {
286223,
},
["Im Wagen fahren"] = {
286224,
},
["Blaues Zahnrad"] = {
286226,
},
["Erlass des Lichts"] = {
286229,
286231,
286232,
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
["Abgenutzter Umhang"] = {
286277,
},
["Wurzeln schlagen"] = {
286278,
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
["Brandwache beschwören"] = {
286325,
286359,
},
["Ruhestein des Feuerschluckers"] = {
286331,
},
["Signal an die Kanoniere"] = {
286332,
},
["Schutzwall des Gladiators"] = {
286341,
286342,
288756,
293809,
},
["Verhängnis des Gladiators"] = {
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
},
["Mit Honig übergossen"] = {
286351,
},
["Waiting: Enough for Now"] = {
286352,
},
["Ruhestein des Braufestfeiernden"] = {
286353,
},
["Verängstigt!"] = {
286363,
},
["Ruf aus der Leere"] = {
286371,
287124,
},
["Kälte des Todes"] = {
286373,
1252813,
1252816,
},
["Scroll Visual"] = {
286376,
},
["Fleischpastete mit Honig"] = {
286381,
},
["Himmlische Macht"] = {
286390,
286392,
286393,
326732,
326733,
1272376,
},
["Ernter beschwören"] = {
286398,
},
["Schlingendes Dorngestrüpp"] = {
286404,
},
["Von Ernter gehalten"] = {
286406,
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
["Geisterdispersion"] = {
286430,
},
["Nekrotischer Kern"] = {
286431,
286433,
286434,
},
["Nekrotischen Kern entladen"] = {
286435,
},
["Wirbelnder Jadesturm"] = {
286436,
286439,
},
["Interdimensionales Haustierportal"] = {
286438,
},
["Ozean"] = {
286442,
286444,
},
["Wut des Lichts"] = {
286447,
286740,
415731,
415732,
415735,
415736,
},
["Nekrotische Combo"] = {
286450,
289568,
},
["Resonanz: Ozean"] = {
286457,
},
["Resonanz: Sturm"] = {
286458,
},
["Resonanz: Leere"] = {
286459,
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
["Starboard Boarding Party Spawn"] = {
286470,
},
["Mechantel"] = {
286472,
286478,
286514,
},
["Energetischer Schlag"] = {
286473,
},
["Feders"] = {
286474,
302954,
},
["Stun Bot Death Visual"] = {
286479,
},
["Antimanipulationsschock"] = {
286480,
286516,
},
["Kleinwüchsige Donnerechse"] = {
286482,
},
["Spross von Pa'ku"] = {
286483,
},
["Spross von Krag'wa"] = {
286484,
},
["Conversation: Enough for Now"] = {
286485,
},
["Verwandte Seelen"] = {
286487,
286488,
},
["Kriechende Flammen"] = {
286501,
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
["Teleport: Mekkadrill"] = {
286519,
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
["Gezeitenhülle"] = {
286558,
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
286573,
286579,
286581,
289467,
},
["Mechanische Kakerlake"] = {
286574,
},
["Allianzmusik der Kriegshymnenschlucht"] = {
286575,
},
["Lepraratte"] = {
286576,
},
["Scepter Swapped Credit"] = {
286578,
},
["Alarm-o-Köter"] = {
286582,
},
["Rennt um Euer Leben!"] = {
286583,
},
["Vorbereitungsmusik"] = {
286584,
},
["Chi-Jis Tanz"] = {
286585,
286586,
286587,
325201,
325202,
438439,
438443,
},
["Cancel Fog (DNT)"] = {
286591,
},
["Zuldazar Attack (DNT)"] = {
286594,
},
["Gigavoltladung"] = {
286597,
286646,
287757,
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
286633,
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
["Teleport: Zuldazar Raid"] = {
286635,
},
["Portalkanalisierung: Exodar"] = {
286636,
},
["Teleport: Crucible of Storms"] = {
286637,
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
["Bwonsamdis Blick"] = {
286699,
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
286742,
1257855,
1257856,
1283703,
},
["Mondkanalisierung"] = {
286743,
},
["Always Hit Effect Flag Test"] = {
286745,
},
["Always Hit Effect Flag Test (Heartbeat Resist)"] = {
286746,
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
["Konzentriertes Ableben"] = {
286779,
},
["Schreckliches Bellen"] = {
286780,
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
286801,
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
["Minispinnenpanzer"] = {
286790,
},
["Verseuchte Klinge"] = {
286802,
286803,
286805,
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
["Weidengespenst"] = {
286837,
},
["Gespräch: Beschwerde"] = {
286839,
},
["Resonanter Impuls"] = {
286840,
},
["Resonanzschlag"] = {
286842,
286843,
1237117,
1237125,
},
["Resonanzfokus"] = {
286844,
286848,
374543,
1237122,
1237123,
},
["Szepter verstärken"] = {
286849,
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
["Portal: Hafen von Zandalar"] = {
286854,
},
["Goblin Rocket - Player (Reverse Cast)"] = {
286858,
},
["Gespräch abbrechen: Beschwerde"] = {
286859,
},
["Ritt auf der Rakete"] = {
286860,
},
["Resonanzkaskade"] = {
286861,
286862,
286888,
368742,
368751,
368754,
368884,
},
["Bomberstart"] = {
286863,
},
["Wallende bionische Zweistärkenbrille"] = {
286864,
},
["L3B-3ND-1G3 bionische Zweistärkenbrille"] = {
286865,
},
["Aufgeladene L3B-3ND-1G3 bionische Zweistärkenbrille"] = {
286866,
},
["Wallende zahnradgetriebene Schutzbrille"] = {
286867,
},
["L3B-3ND-1G3 zahnradgetriebene Schutzbrille"] = {
286868,
},
["Aufgeladene L3B-3ND-1G3 zahnradgetriebene Schutzbrille"] = {
286869,
},
["Wallende orthogonale Optik"] = {
286870,
},
["L3B-3ND-1G3 orthogonale Optik"] = {
286871,
},
["Aufgeladene L3B-3ND-1G3 orthogonale Optik"] = {
286872,
},
["Wallende synthetische Augengläser"] = {
286873,
},
["L3B-3ND-1G3 synthetische Augengläser"] = {
286874,
},
["Aufgeladene L3B-3ND-1G3 synthetische Augengläser"] = {
286875,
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
395694,
},
["Resonanzschild"] = {
286900,
},
["Resonanzrückstoß"] = {
286901,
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
["Flüchtige Verlangsamung"] = {
286911,
},
["Interagieren (Pozziks experimentellen Bomber beschwören)"] = {
286912,
},
["Drew Test"] = {
286914,
358608,
},
["Gezeitenalchemistenstein"] = {
286921,
},
["Lebendiger Alchemistenstein"] = {
286922,
},
["Ewiger Alchemistenstein"] = {
286923,
},
["Kapitän Hartford"] = {
286924,
},
["Pozzik's Bomber - Player (Reverse Cast)"] = {
286925,
},
["Fahrt in Pozziks Bomber"] = {
286926,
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
["Entropische Lethargie"] = {
286944,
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
286949,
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
["Teleport zum Flugzeugträger"] = {
286952,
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
["Wasserelementar befehligen"] = {
286970,
},
["Cancel: On Autopilot"] = {
286972,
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
["Sengende Funken"] = {
286987,
286988,
423711,
423712,
423713,
423715,
426150,
},
["Entfesselter Funken"] = {
286989,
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
["Pozzik's Bomber Visuals"] = {
287002,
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
["Cancel: Ready To Fight"] = {
287011,
},
["Bombenwurf"] = {
287021,
},
["Spawn Shield Visual"] = {
287025,
},
["Schmuggler"] = {
287028,
287113,
},
["Gyrocopter Pilot - Male 01"] = {
287035,
305608,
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
["Rediskombobulator"] = {
287052,
},
["Xuens Zorn"] = {
287055,
287062,
287063,
396166,
396167,
396168,
440833,
440837,
},
["Unheilvolle Anrufung"] = {
287059,
287060,
},
["Grong reiten"] = {
287061,
287393,
287394,
287395,
287396,
287397,
},
["Schwarze Pfeile"] = {
287064,
287066,
287067,
287068,
287069,
287075,
289968,
290023,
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
287072,
287073,
1218152,
1218155,
1218156,
1303396,
1303397,
1303399,
},
["Befehl von Xal'atath"] = {
287076,
},
["Mitglied der Bürgerwehr"] = {
287079,
},
["Pfeife der Bürgerwehr"] = {
287080,
},
["Frostriss"] = {
287082,
287083,
287084,
1287337,
1287343,
1287347,
1287351,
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
287093,
287097,
},
["Jägernetz"] = {
287094,
},
["Bär zähmen"] = {
287095,
},
["Wurmlochgenerator"] = {
287098,
287226,
287952,
288232,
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
287147,
440466,
440469,
},
["Fehlkalkulierter Teleport"] = {
287114,
},
["Notreparatur"] = {
287118,
291077,
305129,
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
["Rechtschaffene Überzeugung"] = {
287126,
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
287152,
287157,
287164,
287204,
287207,
288830,
438302,
438441,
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
["Diskombobulierung"] = {
287167,
},
["Explosion des Munitionsgestells"] = {
287168,
},
["Elektrische Salve"] = {
287169,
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
["Port Boarding Party Spawn"] = {
287189,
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
["Evil Twin Force Cast"] = {
287222,
},
["A.M.O.D.-Artilleriefeuer"] = {
287227,
287228,
},
["Ritualstrahl (blau/schwarz)"] = {
287230,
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
["Seuchengasexplosion"] = {
287236,
},
["Ritual Beam (Yellow/Black)"] = {
287241,
},
["Ritual Beam (Red/Black)"] = {
287242,
},
["Waffenprototypen"] = {
287246,
},
["Wavecrest Gryphon - Exit at End"] = {
287249,
},
["Frühe Ernte"] = {
287251,
287253,
287255,
},
["Gebundener Yeti"] = {
287252,
},
["Bummschuss"] = {
287256,
},
["Lichtschimmer"] = {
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
287283,
287303,
287320,
287321,
287331,
287334,
287338,
377251,
},
["Manakristall gesammelt"] = {
287287,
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
287293,
290338,
465120,
465127,
465128,
466715,
469675,
469917,
},
["Aufgezogen"] = {
287297,
289186,
},
["N'Zoths Reich"] = {
287298,
},
["Macht der Fluten"] = {
287300,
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
["Tiki Army - Ride Aura (Ritual)"] = {
287326,
},
["Tiki Army - Reverse Cast Ride Aura (Ritual)"] = {
287327,
},
["Verteidigungsrakete"] = {
287329,
287335,
287341,
},
["Unausweichliches Ende"] = {
287333,
288576,
454434,
1261409,
},
["Versprechen der Rettung"] = {
287336,
287337,
287340,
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
["Plötzliche Offenbarung"] = {
287355,
287356,
287360,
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
["Sengendes Pech"] = {
287363,
287365,
287896,
287921,
290889,
},
["Schattenschnitt"] = {
287369,
296447,
361057,
362653,
362654,
},
["Macht der Unterdrückung"] = {
287370,
287478,
},
["Geister des Wahnsinns"] = {
287371,
287453,
},
["Bastion der Macht"] = {
287377,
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
["Panzerbrechende Rakete"] = {
287404,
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
["Himmlische Erneuerung"] = {
287419,
},
["Leerentunnel"] = {
287423,
},
["Fluch des Diebes"] = {
287424,
},
["Maske der Geister"] = {
287429,
},
["Portalkanalisierung: Silbermond"] = {
287432,
},
["Chaotische Verschiebung"] = {
287438,
289383,
290369,
291146,
},
["Trank des offenbarenden Auges"] = {
287443,
287447,
287448,
287449,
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
287467,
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
["Gefährliches Gift"] = {
287505,
},
["Winderwecker"] = {
287506,
290500,
290501,
357633,
},
["Verstand raubendes Brüllen"] = {
287507,
},
["Chilling Touch Exclusion Aura"] = {
287508,
},
["Unnatürliche Woge"] = {
287511,
},
["Versengte Rinde"] = {
287520,
},
["Kawumm!"] = {
287525,
287526,
},
["Sturmjäger"] = {
287527,
287528,
},
["Sprengstoffbündel"] = {
287530,
290190,
},
["Gezeitenzorn beschwören"] = {
287536,
},
["Verseuchter Morast"] = {
287538,
287539,
288483,
},
["Seuchenwurf"] = {
287540,
287541,
287542,
},
["Seuchling beschwören"] = {
287551,
287552,
287553,
},
["Umhüllender Schutz"] = {
287566,
287568,
287603,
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
287604,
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
287626,
440939,
1292206,
1297953,
},
["Tree Regrowth Phase One"] = {
287627,
},
["Azeritvakuumierer"] = {
287630,
287634,
287635,
287636,
287682,
287690,
},
["Apothekermixtur"] = {
287631,
287633,
},
["Schienenschuss"] = {
287632,
287666,
},
["Chaossplitter"] = {
287637,
287656,
287658,
287660,
387386,
387387,
387390,
},
["Seuche des Apothekers"] = {
287638,
},
["Salbe des Apothekers"] = {
287639,
},
["Ping Jaina to Start RP Leaving Docks"] = {
287641,
},
["Rp Depart Event Trigger for Okri and Taelia"] = {
287647,
},
["Echoklingen"] = {
287649,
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
["Für den Blutgott!"] = {
287688,
},
["Geistesverbindung"] = {
287692,
287693,
},
["Zekhan beschwören"] = {
287694,
287698,
},
["Credit - Fuel Full"] = {
287695,
},
["Schnellreparatur"] = {
287697,
},
["Souveräne Strategie"] = {
287699,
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
287707,
287711,
287715,
336867,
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
287717,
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
["Himmlischer Schutz"] = {
287729,
287730,
287731,
387791,
387792,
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
["Ausweichmanöver!"] = {
287751,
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
287768,
287801,
287802,
},
["N'Zoths Aufmerksamkeit"] = {
287769,
301125,
},
["Schadensumkehr"] = {
287771,
290461,
342928,
372163,
372204,
372215,
},
["Arkanpulsar"] = {
287773,
287784,
287790,
305179,
},
["Antiker Ankhtalisman"] = {
287774,
287775,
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
287803,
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
["Behelfsmäßige Handkanone benutzen"] = {
287816,
},
["Kampf oder Flucht"] = {
287818,
287821,
287827,
304116,
},
["Krag'was Wille"] = {
287819,
},
["[DNT] Periodic Decrease Scale"] = {
287820,
},
["Gedankenschrecken"] = {
287822,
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
["Behelfsmäßige Handkanone"] = {
287838,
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
289913,
289914,
289917,
290024,
356391,
356959,
364915,
},
["Spiegelbild umkehren"] = {
287844,
310783,
},
["Goblinraketen"] = {
287847,
289280,
},
["Seele schröpfen"] = {
287848,
288011,
288012,
288388,
},
["Überladener Blitz"] = {
287850,
467148,
467149,
467150,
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
318999,
319091,
319126,
360702,
360703,
360704,
360705,
360706,
360742,
},
["Voldunairaserei"] = {
287873,
},
["Kleintierexplosion"] = {
287877,
287885,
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
["Schafschrapnell"] = {
287891,
},
["Abfackeln!"] = {
287895,
287922,
},
["Knopf drücken"] = {
287897,
287899,
287918,
287919,
353088,
467162,
},
["P.O.W.E.R. aktiviert"] = {
287915,
287916,
290042,
290051,
290052,
},
["Oszillierende Überladung"] = {
287917,
},
["Klingenhieb"] = {
287926,
},
["Wasserbindung"] = {
287927,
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
287938,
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
355718,
355772,
},
["[DNT] Credit Delay"] = {
287949,
},
["[DNT] Kill Credit + Ping Talanji"] = {
287951,
},
["Abklingender P.O.W.E.R."] = {
287967,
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
["Begleiterangriff"] = {
287988,
},
["Pesthund beschwören"] = {
287990,
},
["Elektrische Umhüllung"] = {
287995,
},
["Babyraptor der Zandalari"] = {
287996,
},
["Flitzi"] = {
287997,
},
["Aufgestiegen"] = {
287998,
296484,
},
["Spiegel des geteilten Schicksals"] = {
287999,
291170,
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
["Trecker"] = {
288006,
},
["Aviah - Exit at End"] = {
288007,
},
["Tanzil"] = {
288009,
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
288034,
295643,
},
["Spielercharakter betritt Dungeon"] = {
288025,
},
["Wildbeerenbrot"] = {
288027,
288028,
288029,
},
["Würziges Steak mit Kartoffeln"] = {
288030,
288032,
288033,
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
["Gezeitenschwall"] = {
288040,
},
["Wogender Elementar"] = {
288045,
288046,
288083,
},
["Zaubersperre - Begleiterzauber"] = {
288047,
},
["Wirbelnder Wassertropfen"] = {
288052,
},
["Siechende Eruption"] = {
288053,
367503,
367504,
367705,
},
["Stattlicher Papagei"] = {
288054,
},
["Ungezügelte Wildheit"] = {
288056,
288060,
389603,
},
["Ire of the Deep Targeting Aura (No Players)"] = {
288069,
},
["Kalter Stahl, heißes Blut"] = {
288080,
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
["Wirbelschwall"] = {
288086,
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
288094,
289163,
},
["Zum Unterbrechungsort blinzeln"] = {
288096,
},
["Schwelende Holzscheite"] = {
288101,
288102,
},
["Teleport in die Hallen des Steins"] = {
288106,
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
["Sengender Schnabelhieb"] = {
288116,
1307095,
},
["Sengender Schnabel"] = {
288120,
426951,
429580,
429599,
466064,
466091,
1283541,
1283544,
},
["Schnelle Auffassungsgabe"] = {
288121,
288125,
288126,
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
["Welpling rufen"] = {
288153,
},
["Laterne platzieren"] = {
288155,
288157,
288512,
},
["R.A.G.E."] = {
288156,
288173,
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
["Funkensalve"] = {
288188,
383917,
383935,
384351,
},
["Mal des Sturms"] = {
288190,
288192,
377771,
},
["Mal der See"] = {
288191,
288195,
},
["Bwonsamdis Forderung"] = {
288193,
},
["Bwonsamdis Handel erfüllt"] = {
288194,
},
["Kill Credit Exit Not via Quest Transport"] = {
288200,
},
["Kanone nicht mehr bemannen"] = {
288208,
},
["Todesriten"] = {
288217,
288290,
328362,
328363,
},
["Lichtbrechendes Eis"] = {
288219,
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
["Schlüsselsteinstufe festlegen: 14"] = {
288227,
},
["Schlüsselsteinstufe festlegen: 13"] = {
288228,
},
["Schlüsselsteinstufe festlegen: 12"] = {
288229,
},
["Schlüsselsteinstufe festlegen: 11"] = {
288230,
},
["Schlüsselsteinstufe festlegen: 10"] = {
288231,
},
["Schlüsselsteinkarte festlegen: Atal'Dazar"] = {
288235,
},
["Sprengstoff aushändigen"] = {
288236,
},
["Schlüsselsteinkarte festlegen: Freihafen"] = {
288237,
},
["Schlüsselsteinkarte festlegen: Königsruh"] = {
288239,
},
["Schlüsselsteinkarte festlegen: Schrein des Sturms"] = {
288241,
},
["Schlüsselsteinkarte festlegen: Belagerung von Boralus"] = {
288242,
},
["Schlüsselsteinkarte festlegen: Tempel von Sethraliss"] = {
288243,
},
["Schlüsselsteinkarte festlegen: Das RIESENFLÖZ!!"] = {
288244,
},
["Spawn of Laminaria Controller"] = {
288245,
},
["Schlüsselsteinkarte festlegen: Der Tiefenpfuhl"] = {
288246,
},
["Schlüsselsteinkarte festlegen: Tol Dagor"] = {
288247,
},
["Schlüsselsteinkarte festlegen: Kronsteiganwesen"] = {
288248,
},
["Schlüsselsteinaffix hinzufügen: Befallen"] = {
288250,
411014,
},
["Kupferbolz Spezial"] = {
288270,
288272,
},
["Dampfleck"] = {
288271,
288334,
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
["Yu'lons Zorn"] = {
288282,
},
["Anrufung von Yu'lon"] = {
288283,
289521,
},
["Arktischer Boden"] = {
288297,
288408,
288409,
288510,
},
["Lose Platte"] = {
288299,
},
["Nekrotische Salve"] = {
288300,
317367,
451268,
},
["Dunkel des Mondes"] = {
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
["Berstende Knochen"] = {
288306,
288316,
288318,
288359,
377640,
377642,
},
["Dämonenerschaffer zwingen, auf mir zu reiten"] = {
288310,
430386,
1287920,
},
["Seuchenverbreiter"] = {
288314,
},
["Gletschersplitter testen"] = {
288322,
},
["Gletschersplitter"] = {
288324,
288325,
303779,
303781,
303782,
348774,
348777,
},
["Teleporter reparieren"] = {
288326,
354878,
356547,
},
["Kimbuls messerscharfe Kralle"] = {
288328,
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
["Hitzeabzug"] = {
288337,
288338,
288366,
},
["Gletscherstrahl"] = {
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
["Geladene Schaltkreise"] = {
288356,
},
["Kriecherminenbegleiter beschwören"] = {
288357,
},
["Energiegeladener Impuls"] = {
288360,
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
["Rache der See"] = {
288392,
289905,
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
288417,
288544,
290187,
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
["Schwarzpranke"] = {
288438,
},
["Geistige Gesundheit festlegen"] = {
288439,
},
["Eismeteor"] = {
288441,
288475,
288479,
288484,
288507,
303569,
303571,
},
["Doomsoul - Reverse Cast Ride Aura"] = {
288442,
},
["Doomsoul - Ride Aura"] = {
288446,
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
288452,
288455,
325264,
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
["Shadow Resistance Aura"] = {
288477,
},
["Entfesselt die Verdammnisseele!"] = {
288478,
},
["Doomsoul Visuals"] = {
288480,
},
["Lichtbeschuss"] = {
288481,
312631,
312632,
312633,
455905,
455906,
459194,
1254706,
1266210,
1266212,
1266223,
1271228,
1271229,
1271233,
1271234,
},
["Wächtereule der Dunkelküste"] = {
288486,
},
["Doomsoul Visuals (Ritual)"] = {
288489,
},
["Holz geben"] = {
288490,
},
["Flammenausstoß"] = {
288491,
},
["Schimäre des Eschentals"] = {
288495,
},
["Quintin Cosmetic Cast"] = {
288498,
},
["Verängstigter Kodo"] = {
288499,
},
["Umbrabrauner Nachtsäbler"] = {
288503,
},
["Nachtsäbler der Kaldorei"] = {
288505,
},
["Goldbrauner Nachtsäbler"] = {
288506,
},
["Doomsoul Area Trigger"] = {
288508,
},
["Aura des Schattenwiderstands"] = {
288509,
295668,
295669,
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
456076,
1232106,
},
["Cancel: Doomsoul Spells (Launch)"] = {
288514,
},
["Ravasaurierfressen"] = {
288515,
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
["Beißender Tornado"] = {
288526,
288534,
},
["Radiance Aura"] = {
288541,
288543,
},
["Death FX"] = {
288542,
288556,
},
["Leerenbeherrscht"] = {
288550,
},
["Magisches Leben"] = {
288555,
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
288570,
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
["Cyclarus' Böe"] = {
288582,
},
["Blauer Sumpfhüpfer"] = {
288587,
},
["Gelber Sumpfhüpfer"] = {
288589,
},
["Detektiv Ray"] = {
288592,
},
["Herzen"] = {
288594,
288607,
},
["Wassertröpfchen von Hydrath"] = {
288595,
},
["Arcane Harpoon Visual Effect [DNT]"] = {
288596,
},
["Ewig brennender Treant"] = {
288597,
},
["Leerenqualle"] = {
288598,
},
["Große Verlangsamung"] = {
288599,
},
["Zur'aj der Erschöpfte"] = {
288600,
},
["Späherkarte der 7. Legion"] = {
288601,
288605,
},
["Späherkarte der Eidgebundenen"] = {
288602,
288608,
},
["Magie exhumieren"] = {
288606,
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
["Vengeance Aura"] = {
288624,
288638,
},
["Tribut werfen"] = {
288625,
},
["Tribut tragen"] = {
288626,
},
["Glanz der Morgendämmerung"] = {
288634,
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
["Jaina Skybox"] = {
288662,
},
["Zersplitternde Lanze"] = {
288665,
288666,
288671,
288799,
298270,
337120,
337124,
337126,
339724,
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
["Leerengefährten"] = {
288689,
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
["Salzwasserseepferdchen"] = {
288711,
},
["Steinhauturhorn"] = {
288712,
},
["Blink to Intermission Spot Center"] = {
288713,
},
["Blutrünstige Unheilschwinge"] = {
288714,
},
["Prismatisches Abbild"] = {
288715,
288734,
288747,
289589,
},
["Blutgesättigter Jäger"] = {
288720,
},
["Inseldonnerschuppe"] = {
288721,
},
["Auferstandene Stute"] = {
288722,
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
["Rubinpanzerkrolusk"] = {
288735,
},
["Azurpanzerkrolusk"] = {
288736,
},
["Wütenden Irrwisch beschwören"] = {
288737,
288738,
},
["Springender Fels"] = {
288739,
288741,
},
["Mondpriesterinnensäbler"] = {
288740,
},
["Cancel All Scenes (DNT)"] = {
288743,
288866,
288879,
289218,
},
["Schutz der Natur"] = {
288744,
290056,
454027,
454029,
},
["Zandalari Army in Nazmir (DNT)"] = {
288746,
},
["Verlockende Macht"] = {
288749,
288757,
288777,
288784,
289190,
290519,
290522,
290523,
},
["Alliance Fleet in Nazmir (DNT)"] = {
288751,
},
["Chaotische Verwandlung"] = {
288754,
388112,
},
["Wellenbrett aus Knorrholz"] = {
288758,
288818,
},
["Kill Credit: Fog Ward"] = {
288759,
292015,
},
["[DNT] Cosmetic - Fog Stalker Aura"] = {
288760,
288763,
288764,
},
["Tarnschild"] = {
288761,
},
["Gnomische Tarntechnologie"] = {
288767,
288768,
},
["Anim Replacement - Mount Ride - Ready Joust"] = {
288772,
},
["Anim Replacement"] = {
288773,
328749,
441716,
},
["Ausschalten"] = {
288774,
1213891,
1213896,
1213898,
1214041,
1221430,
1221432,
1250646,
1251703,
1253859,
1253860,
1253862,
1258571,
},
["Ride Stun Bot Final Stage"] = {
288775,
},
["Summon Dark Iron Support (DNT)"] = {
288776,
288785,
},
["Kaldoreigleve"] = {
288778,
288779,
288782,
},
["Bereitwillige Seele"] = {
288783,
350137,
},
["Tasche halten"] = {
288787,
1247153,
},
["Gigavoltstrahlungszone"] = {
288792,
},
["Dark Ranger Ready"] = {
288794,
},
["Aschenwind befreien"] = {
288797,
},
["Verbundene Seelen"] = {
288802,
288804,
288839,
288841,
},
["Cancel Conversation: Approach Mask"] = {
288817,
},
["Rastakhan Teleport Cheat"] = {
288820,
},
["Schimärenzauber"] = {
288821,
},
["Schimärenzauber abbrechen"] = {
288823,
},
["Standardbombergeschütz"] = {
288824,
288825,
292542,
},
["Verbessertes anstachelndes Gebrüll"] = {
288826,
},
["Elektrisierte Spucke"] = {
288827,
288877,
},
["Raptor rufen"] = {
288828,
},
["Lebenserhaltungssysteme"] = {
288831,
},
["Sprengkanone Mk II"] = {
288832,
},
["Prelate Teleport Cheat"] = {
288833,
},
["Headhunter Teleport Cheat"] = {
288834,
},
["Großen Lumpenmann beißen"] = {
288835,
},
["Siegebreaker Teleport Cheat"] = {
288837,
},
["Bwonsamdi Teleport Cheat"] = {
288838,
},
["Waren werfen"] = {
288840,
288842,
290355,
356706,
},
["Dämonische Umarmung"] = {
288843,
},
["Auferstandene Seele"] = {
288844,
},
["Blutige Runenklinge"] = {
288845,
288846,
288847,
289339,
289347,
289348,
289349,
},
["Gerissenheit des Totenbeschwörers"] = {
288848,
1278154,
},
["Flickmeister"] = {
288849,
1281529,
},
["Meerahs Jukebox"] = {
288851,
288862,
288865,
290701,
},
["Monstrosität erwecken"] = {
288853,
1237676,
1242608,
},
["Alliance in Zalamar (DNT)"] = {
288861,
290082,
},
["Steinhautbaby"] = {
288867,
},
["Lederschwingenkreischer"] = {
288868,
},
["On Death Aura"] = {
288869,
},
["Faulender Ghul"] = {
288870,
},
["Finsterwaldholz gesammelt"] = {
288871,
288881,
},
["Gabe der Val'kyr"] = {
288872,
},
["Alliance Outside Zul'jan (DNT)"] = {
288873,
},
["Nadelpfeiljunges"] = {
288875,
},
["Alliance Army Charges (DNT)"] = {
288876,
},
["Stunde der Ernte"] = {
288878,
288880,
288882,
},
["Schattenfederküken"] = {
288889,
},
["Albinodämmerungswächter"] = {
288890,
},
["Finsternisschlag"] = {
288891,
},
["Feuerstachelbrummer"] = {
288895,
},
["Untoter Affe"] = {
288900,
},
["Baron von Wuffhausen"] = {
288901,
},
["Nekrotischer Affe"] = {
288902,
},
["Tödlicher Affe"] = {
288905,
},
["Zungenwatscher"] = {
288910,
},
["Krätzel"] = {
288914,
},
["Entsetzlich"] = {
288915,
},
["Donnerschuppenwelpling"] = {
288916,
},
["Blutroter Oktopus"] = {
288919,
},
["Auf Holz geklopft"] = {
288923,
},
["[DNT] Carry Toolbox"] = {
288929,
},
["Brodelnder Verfall"] = {
288930,
},
["Klopf, klopf... klopf"] = {
288931,
},
["Sanity - Reduce Sanity in Negative Area"] = {
288932,
},
["Überwältigter Verstand"] = {
288933,
},
["Safety Aura (DNT)"] = {
288934,
288935,
288936,
},
["8.1 Incursions - Drustvar - Holy Beam Channel 1 - Cosmetic (JRC)"] = {
288937,
},
["Gigavoltstrahlung"] = {
288939,
288940,
288982,
},
["Lagerfeuer entzünden"] = {
288945,
},
["Geistige Gesundheit wiederherstellen"] = {
288946,
289298,
294167,
316459,
1226774,
},
["Tückischer Pakt"] = {
288953,
288964,
288981,
288989,
289007,
289014,
},
["Blutgetränkter Foliant des dunklen Flüsterns"] = {
288956,
},
["Arkane Absaugung"] = {
288957,
1295980,
},
["Ansteigendes Flüstern"] = {
288958,
},
["Geistige Widerstandsfähigkeit"] = {
288961,
},
["Untote Erscheinung"] = {
288965,
},
["Wurzeln lösen"] = {
288967,
288972,
},
["[DNT] Lumber Interact"] = {
288971,
289053,
},
["Perfektes Chaos"] = {
288973,
288997,
288999,
},
["[DNT] Create Conversation: To Drop-Off Point"] = {
288974,
},
["[DNT] Maintain Summons"] = {
288984,
321720,
325732,
368516,
368771,
368779,
368781,
368783,
368787,
368871,
369170,
375096,
375478,
399782,
399980,
417263,
419514,
434230,
435651,
435718,
436014,
436026,
437180,
437212,
437214,
437218,
441727,
444448,
456795,
1231783,
1258740,
1279054,
1279387,
1279392,
1279417,
},
["Gigavolt Charge Dummy"] = {
288986,
},
["[DNT] Summon Units"] = {
288987,
288990,
288991,
288992,
288993,
292171,
},
["Üblen Kreischer beschwören"] = {
288994,
},
["[DNT] Area Trigger"] = {
288995,
342660,
343763,
419199,
434482,
434484,
434678,
440079,
448418,
1214495,
1215145,
1223855,
1237656,
1250412,
1250912,
1250958,
1255740,
},
["Schweres Holz"] = {
289000,
},
["Noch schwereres Holz"] = {
289001,
},
["Sehr schweres Holz"] = {
289003,
},
["Exit Doomsoul (End - No Teleport)"] = {
289005,
},
["Scream Sound FX"] = {
289006,
},
["Fluch der Gier"] = {
289009,
289011,
289016,
},
["For the Queen"] = {
289013,
},
["Not My Table"] = {
289015,
},
["Übler Kreischer"] = {
289017,
289018,
},
["Riesengroß"] = {
289023,
},
["Geschossgestalt"] = {
289031,
},
["Award Conquest 500"] = {
289035,
},
["Janis erste Opfergabe"] = {
289039,
},
["Extrem schweres Holz"] = {
289040,
},
["Strafe der Gier"] = {
289041,
289042,
},
["A Call to Battle: On Aura Removed Start Quest"] = {
289044,
},
["[DNT] Log Carry"] = {
289057,
289903,
296055,
296056,
},
["Jani wählen"] = {
289059,
},
["Affe beschwören"] = {
289060,
},
["Akundas Atem"] = {
289064,
289860,
},
["Affenangst"] = {
289065,
},
["Safe Path [DNT]"] = {
289066,
},
["Ruf des Fledermausreiters"] = {
289074,
289075,
},
["Balliste beschwören"] = {
289076,
},
["Jaina Transition to Iceberg"] = {
289077,
290346,
},
["The Arena Calls: On Aura Removed Start Quest"] = {
289081,
},
["G.M.O.D."] = {
289083,
},
["Jaina RP Alliance Embellish Intro"] = {
289089,
},
["Kill All Tidepriests"] = {
289091,
},
["Despawn Ballista"] = {
289096,
},
["Jaina RP Alliance Embellish Phase Change"] = {
289100,
},
["Windschnitter von Dazar'alor"] = {
289101,
},
["Schlachtbestie zurücklassen"] = {
289102,
},
["Krakenaugenring"] = {
289105,
},
["Kriegshorn des Kriegshymnenklans"] = {
289133,
},
["Kriegshorn der Verlassenen"] = {
289134,
},
["Exit Doomsoul (Abandon - No Teleport)"] = {
289135,
},
["Portalkanalisierung: Dalaran"] = {
289141,
},
["Loa Wrath Controller (Heroic)"] = {
289152,
},
["Wallendes Gold"] = {
289155,
},
["Xal'atath erweckt"] = {
289161,
},
["Unsterbliche Unerbittlichkeit"] = {
289162,
},
["Gunst der Nachtkriegerin"] = {
289164,
},
["Summon Free Cheat Glaive Thrower"] = {
289166,
},
["Irrwisch unterwerfen"] = {
289167,
},
["Summon Free Cheat Catapult"] = {
289171,
},
["[DNT] Ping Dorian"] = {
289172,
289189,
296073,
},
["Machtgetränkter Krakenaugenring"] = {
289174,
},
["Verzierter Krakenaugenring"] = {
289175,
},
["Wogender Krakenaugenring"] = {
289179,
},
["Lebendiger Krakenaugenring"] = {
289180,
},
["Ewiger Krakenaugenring"] = {
289181,
},
["Jaina RP Phase Change 01"] = {
289183,
290915,
},
["Ersatzgugel der Dunklen Waldläufer"] = {
289184,
291147,
291148,
},
["Mythic Soul Controller"] = {
289187,
},
["[DNT] Stage 2"] = {
289191,
289192,
},
["Vantusrune: Grong der Zurückgekehrte"] = {
289193,
289194,
},
["Benebelndes Gebräu"] = {
289197,
},
["Rückkehr nach Bashal'Aran"] = {
289198,
289201,
},
["Eisbeschuss"] = {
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
["Wildheit der Untoten"] = {
289200,
289213,
},
["Dunkle Gleve"] = {
289202,
289204,
289205,
289206,
289207,
289295,
304404,
304460,
},
["Monstrosität freilassen"] = {
289203,
},
["Tang'thargas"] = {
289209,
},
["Alliance in Fallen Outpost (DNT)"] = {
289216,
},
["All Weekly Bonus Quests: Controller Aura"] = {
289234,
},
["Jaina Iceberg Transition"] = {
289244,
},
["Bombardierendes Flugschiff"] = {
289246,
},
["P.L.O.T.-Rüstung"] = {
289248,
},
["Clear up Dissonance"] = {
289250,
},
["Update Phases - To Kill a Warden"] = {
289251,
},
["Prismatische Abbilder"] = {
289254,
},
["Battling Sira Moonwarden"] = {
289268,
},
["\"Where Hope Dies\" - Sira Fight Begun"] = {
289270,
},
["\"Where Hope Dies\" - Sira Fight Done"] = {
289272,
},
["Urtum beschwören"] = {
289273,
},
["Remove Fighting Aura - To Kill a Warden"] = {
289274,
},
["Despawn Ancient"] = {
289276,
},
["Geistheiler: Brynja"] = {
289277,
},
["Gol'Bolar Mine Aura"] = {
289278,
},
["RPPM Debug 1"] = {
289281,
289282,
},
["RPPM Debug 2"] = {
289285,
289286,
},
["RPPM Debug 3"] = {
289287,
289288,
},
["RPPM Debug 4"] = {
289289,
289290,
},
["Bestialischer Wurf"] = {
289292,
289294,
289305,
289317,
289401,
289403,
289406,
},
["Jaina RP Phase Change 02"] = {
289293,
},
["Elektroschockschlag"] = {
289705,
},
["Generic Quest Invisibility - No Standing - RMV"] = {
289296,
},
["Funkenbotfixierung"] = {
289297,
},
["Avatar der schwelenden Rache"] = {
289299,
},
["Schwelende Rache"] = {
289304,
289306,
311979,
},
["Bestial Throw Target"] = {
289307,
},
["Glyphe 'Gezeiten'"] = {
289311,
289312,
289313,
},
["Wildheitsanfall"] = {
289314,
289315,
},
["Fluchtstrategie"] = {
289322,
289323,
289324,
},
["Gezeitenelementarverwandlung"] = {
289326,
},
["Unbound Water Elemental Transform"] = {
289328,
},
["Knatschige Krabbe"] = {
289330,
},
["Kurbelzischflug"] = {
289333,
289460,
},
["Manarückstände"] = {
289336,
289338,
},
["Handanker"] = {
289337,
},
["Death of Rastakhan"] = {
289344,
},
["Akundas Ruf"] = {
289350,
},
["Glyphe 'Sturmwacht'"] = {
289351,
289356,
},
["Sturmwacht"] = {
289354,
},
["Sturmsangwasserelementarverwandlung"] = {
289358,
},
["Nachtgehüllter Beobachter"] = {
289359,
},
["Kimbuls Ruf"] = {
289360,
},
["Despawn Shredder"] = {
289361,
},
["Pandemische Beschwörung"] = {
289364,
289367,
289368,
386759,
386760,
386762,
},
["Raid Buff and Debuff applications [DNT]"] = {
289369,
},
["Teldrassils Rache"] = {
289371,
289374,
289375,
},
["Schlitzender Sprung"] = {
289372,
289373,
1220889,
},
["Mekkatorque Achievement Tester"] = {
289376,
289377,
289378,
},
["Wachsender Blizzard"] = {
289379,
289425,
},
["[DNT] Cosmetic Wicker Channel"] = {
289380,
},
["Mythic Dungeons: On Aura Removed Start Quest"] = {
289381,
},
["Frostiger Schneemann"] = {
289382,
289413,
},
["Seelenkralle"] = {
289385,
},
["Wand des Leidens"] = {
289389,
289390,
289397,
289399,
289407,
289414,
},
["Chaotischer Stoß"] = {
289393,
290358,
1214959,
},
["Rastakhans Tod"] = {
289394,
314558,
},
["Versteckte Schatztruhe"] = {
289395,
289396,
289398,
289402,
},
["Validierte Quest abgeschlossen"] = {
289404,
330538,
},
["Gesammelter Schnee"] = {
289405,
289408,
289411,
},
["Bestialischer Aufschlag"] = {
289412,
},
["Gonks Ruf"] = {
289417,
},
["Massenverhexung"] = {
289419,
},
["Pa'kus Ruf"] = {
289420,
},
["Pa'kus Wut"] = {
289421,
},
["Last des Todes"] = {
289423,
},
["Trampelimmunität"] = {
289426,
},
["Ansteckendes Spalten"] = {
289430,
},
["Unterwegs mit Stil"] = {
289433,
1213951,
},
["Ride Unamed Wat - Generic"] = {
289434,
384151,
},
["Drustgefäß"] = {
289435,
},
["Interact  (Summon Stolen Krolusk WAT)"] = {
289436,
},
["Gefäß füllen"] = {
289438,
289450,
289451,
289452,
289453,
},
["Drustgefäß 1"] = {
289441,
},
["Drustgefäß 2"] = {
289442,
},
["Drustgefäß 3"] = {
289443,
},
["Wann kommt die Flut?"] = {
289444,
290394,
},
["Gefülltes Drustgefäß"] = {
289446,
},
["Interact  (Summon Armored Ram WAT)"] = {
289454,
},
["Snow Mound Parent"] = {
289456,
},
["Interact  (Summon Sturdy Warhorse WAT)"] = {
289457,
},
["Bichromatische Sicht"] = {
289458,
},
["Glevenfächer"] = {
289459,
},
["Test Throw"] = {
289462,
},
["Pyramid Screen Effect"] = {
289463,
},
["Snow Mound Child"] = {
289464,
},
["Intro Horn and Rumble - Sound"] = {
289466,
},
["Lurker Be'loa appearance"] = {
289468,
},
["[DNT] Summon Arthur"] = {
289470,
},
["[DNT] Cosmetic Transform"] = {
289473,
312464,
},
["Echo von Elune"] = {
289474,
},
["Interact  (Summon Honorbound War Wolf WAT)"] = {
289477,
},
["Einhüllender Atem"] = {
289480,
325209,
358560,
},
["Haustierüberprüfung"] = {
289481,
},
["Massenvergeltung"] = {
289483,
289485,
289486,
289492,
314745,
},
["Belagerungsfrost"] = {
289488,
289853,
289855,
},
["Versengende Eruption"] = {
289493,
},
["Cosmetic - ShaReadyCast Breakable (Shaman - Wind)"] = {
289499,
},
["Totem des Sandschreis"] = {
289503,
289505,
},
["Totem des Sandschreis (erschaffen)"] = {
289506,
},
["Ping to Waves At Dock"] = {
289508,
},
["Pulverisierender Sprung"] = {
289509,
289510,
},
["Magmabombe"] = {
289516,
289517,
289518,
358482,
358484,
358486,
358488,
369538,
370780,
370803,
370806,
370807,
372926,
373438,
376259,
388601,
389104,
},
["Strahlender Glanz"] = {
289522,
289523,
289590,
},
["Strahlende Brillanz"] = {
289524,
},
["Ewige Kälte"] = {
289525,
289526,
},
["8.1 Warfront - World Boss - Bonus Roll"] = {
289527,
289529,
},
["8.1 Warfront - World Boss - Bonus Roll Prompt"] = {
289528,
289530,
},
["Spieluhr der Prachtmeers"] = {
289531,
289532,
},
["Frühstücksbuffet des Goldhauers"] = {
289533,
289534,
290762,
},
["Schüssel mit leuchtenden Kugelfischen"] = {
289536,
291106,
291121,
291122,
},
["Schlafender Drache"] = {
289542,
},
["Sanft aber fest"] = {
289547,
},
["Eisiger Gezeitensturm"] = {
289555,
},
["Interact  (Summon Rocket Ride WAT)"] = {
289557,
},
["Vignetten-Intro"] = {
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
["Vignetten-Outro"] = {
289563,
},
["Interact  (Summon Forsaken War Charger WAT)"] = {
289569,
},
["Entschrumpfizierung"] = {
289571,
},
["Essenz transferieren"] = {
289573,
},
["Goblin Ping (DNT)"] = {
289579,
289582,
289583,
289584,
},
["Set Scale to Master's Scale"] = {
289580,
},
["Für den König!"] = {
289596,
290352,
418180,
418184,
},
["Brodelnde Tiefen"] = {
289600,
289617,
289618,
289619,
289621,
},
["Neu zusammengebauter Gorillabot"] = {
289604,
},
["Neu zusammengebaute Mechanospinne"] = {
289605,
},
["Albatrosküken"] = {
289606,
},
["Blutrotes Fledermausjunges"] = {
289622,
},
["Dicker Fisch"] = {
289624,
},
["Finish Airship Showdown (DNT)"] = {
289628,
},
["Kobaltblauer Rabe"] = {
289629,
},
["Stun Bot Victory Immunity"] = {
289630,
},
["[DNT] Drust Vessel FX"] = {
289631,
},
["Abandon Vehicle (DNT)"] = {
289632,
289634,
},
["Violetter Abgrundaal"] = {
289633,
},
["Schwerthieb"] = {
289636,
},
["Bruce"] = {
289639,
},
["[DNT] Bar Fill Aura"] = {
289643,
},
["Funkenschild"] = {
289644,
289648,
},
["Lurker Attack Controller"] = {
289646,
},
["Krötensprung"] = {
289649,
289672,
},
["[DNT] Tree Grow 01"] = {
289651,
},
["[DNT] Deplete Energy Slow"] = {
289652,
},
["Boss Emerge Cutscene [DNT]"] = {
289653,
},
["8.1 Alliance Finale Cutscene [DNT]"] = {
289654,
},
["[DNT] Tree Die"] = {
289664,
},
["[DNT] Fill Energy Slow"] = {
289665,
},
["Power"] = {
289667,
289668,
289669,
289676,
289677,
289678,
289679,
289680,
289681,
289682,
289683,
289684,
289685,
289686,
289687,
345279,
345280,
346061,
346418,
346514,
347675,
347725,
347979,
},
["[DNT] Deplete Energy Fast"] = {
289688,
},
["[DNT] Tree Grow 02"] = {
289689,
},
["[DNT] Deplete Energy Wonky"] = {
289691,
},
["[DNT] Deplete Energy Wonky Cover"] = {
289692,
},
["[DNT] Fill Energy Wonky"] = {
289693,
},
["[DNT] - Flavor Spell 1"] = {
289694,
},
["[DNT] - Flavor Spell 2"] = {
289695,
},
["Elektroschockschläge"] = {
289696,
},
["[DNT] - Flavor Spell 3"] = {
289697,
},
["[DNT] - Flavor Spell 4"] = {
289698,
},
["Elektroschockverstärkung"] = {
289699,
},
["[DNT] - Flavor Spell 6"] = {
289701,
305197,
305198,
},
["[DNT] - Flavor Spell 7"] = {
289702,
},
["[DNT] - Flavor Spell 8"] = {
289703,
},
["[DNT] - Flavor Spell 9"] = {
289704,
303146,
303147,
303148,
303149,
303150,
},
["Interact  (Summon Sky Screamer WAT)"] = {
289706,
},
["[DNT] - Flavor Spell 11"] = {
289708,
},
["[DNT] - Flavor Spell 12"] = {
289709,
},
["[DNT] - Flavor Spell 13"] = {
289710,
},
["[DNT] - Flavor Spell 14"] = {
289711,
},
["[DNT] - Flavor Spell 15"] = {
289712,
},
["[DNT] - Flavor Spell 16"] = {
289713,
},
["[DNT] - Flavor Spell 17"] = {
289714,
},
["[DNT] - Flavor Spell 18"] = {
289715,
},
["[DNT] - Flavor Spell 19"] = {
289716,
},
["[DNT] - Flavor Spell 20"] = {
289717,
289904,
},
["[DNT] Tree Grow/Die"] = {
289719,
},
["[DNT] Deplete All Energy"] = {
289723,
},
["Goblinfallschirm"] = {
289724,
},
["Jump Charge Point 1"] = {
289726,
289729,
},
["Krag'was Ruf"] = {
289730,
289733,
},
["Cosmetic Effects - Clever Kumali"] = {
289731,
289734,
},
["Jump Charge Point 3"] = {
289732,
},
["Clever Kumali Spawn (DNT)"] = {
289735,
},
["Breitseites Inspiration"] = {
289736,
289770,
289775,
},
["Verteidigungsfeldgenerator"] = {
289737,
},
["Crawler Mine: Leaving Area Warning"] = {
289740,
289769,
289787,
},
["Verteidigungsfeld"] = {
289742,
},
["[DNT] Ulfar 01"] = {
289746,
},
["Lichtkäfig"] = {
289747,
},
["[DNT] Ulfar 02"] = {
289765,
},
["[DNT] Ulfar 03"] = {
289766,
},
["[DNT] Ulfar 04"] = {
289767,
},
["Geladene Klaue"] = {
289768,
289771,
466296,
466298,
},
["Peon am Leben"] = {
289773,
},
["Sengendes Mondlicht"] = {
289774,
},
["Goldener Glanz"] = {
289776,
},
["Defensives Kraftfeld"] = {
289778,
},
["Tree Regrowth Phase Two"] = {
289781,
},
["Tree Regrowth Phase Three"] = {
289782,
},
["Blight the Forest Phase One"] = {
289786,
},
["Blight the Forest Phase Two"] = {
289788,
},
["Zuldazar Reuse Spell 01"] = {
289789,
},
["Blight the Forest Phase Three"] = {
289790,
},
["Zuldazar Reuse Spell 02"] = {
289791,
},
["Zuldazar Reuse Spell 03"] = {
289792,
},
["Zuldazar Reuse Spell 04"] = {
289793,
},
["Zuldazar Reuse Spell 05"] = {
289794,
},
["Zuldazar Reuse Spell 06"] = {
289795,
},
["Zuldazar Reuse Spell 07"] = {
289796,
},
["Zuldazar Reuse Spell 08"] = {
289798,
},
["Zuldazar Reuse Spell 09"] = {
289799,
},
["Zuldazar Reuse Spell 10"] = {
289800,
},
["Zuldazar Reuse Spell 11"] = {
289801,
},
["Zuldazar Reuse Spell 12"] = {
289802,
},
["Zuldazar Reuse Spell 13"] = {
289803,
},
["Zuldazar Reuse Spell 14"] = {
289804,
},
["Zuldazar Reuse Spell 15"] = {
289805,
},
["Zuldazar Reuse Spell 16"] = {
289806,
},
["Zuldazar Reuse Spell 17"] = {
289807,
},
["Zuldazar Reuse Spell 18"] = {
289808,
},
["Zuldazar Reuse Spell 19"] = {
289810,
},
["Mechanospinne zusammenbauen"] = {
289815,
},
["Gorillabot zusammenbauen"] = {
289816,
},
["Schildprotokoll"] = {
289817,
},
["Grong rennt"] = {
289819,
},
["Schwindender Schlag"] = {
289822,
},
["Zorn der Nacht"] = {
289823,
},
["Barrierentod"] = {
289834,
},
["Speer herausziehen"] = {
289836,
},
["Malace Schatten"] = {
289842,
},
["Schnellfeuer!"] = {
289845,
},
["Crawler Mine Mission Area"] = {
289851,
},
["Feuerfallenbrand"] = {
289854,
289856,
289857,
},
["Geladen und entsichert"] = {
289859,
461805,
},
["Achievement: One Shot, One Kill"] = {
289863,
289873,
},
["Blingsturm"] = {
289864,
289867,
},
["Speermeisterschaft"] = {
289869,
},
["Goldener Kettenblitz"] = {
289870,
},
["Raffinierte Technik"] = {
289872,
},
["Blink to Intermission Spot"] = {
289886,
},
["Seuchenbomber"] = {
289887,
},
["Glevenwerfer"] = {
289888,
},
["Allumfassender Tod"] = {
289890,
289892,
},
["[DNT] Thornspeaker Channel"] = {
289899,
},
["Wind Up Periodic (Do Not Translate)"] = {
289900,
},
["[DNT] Credit - Buzzbox Destroyed"] = {
289901,
},
["Portalankunft"] = {
289907,
453728,
},
["8.2 Nazjatar - PVP"] = {
289908,
},
["Portalabreise"] = {
289909,
453730,
},
["[DNT] Death Countdown"] = {
289919,
},
["Leave Warfront [DNT]"] = {
289921,
},
["Enter Tol Dagor"] = {
289923,
},
["Gigavolt Charge Tank Cover (DNT)"] = {
289930,
},
["Gigavolt Charge Tank Secondary Cover (DNT)"] = {
289934,
},
["Gigavolt Charge Raid Cover (DNT)"] = {
289935,
},
["Cancel Battling Sira Moonwarden [DNT]"] = {
289939,
},
["Kristallstaub"] = {
289940,
472146,
1292553,
1298109,
},
["Player Test"] = {
289942,
308935,
},
["Ballista Barrel Safety Check"] = {
289949,
289950,
},
["[DNT] Kill Credit: Anduin's Wrath"] = {
289955,
},
["[DNT] Kill Credit: Dawnsailor"] = {
289956,
},
["[DNT] Kill Credit: Tiffin's Melody"] = {
289957,
},
["[DNT] Kill Credit: The Lionheart"] = {
289958,
},
["[DNT] Abandon"] = {
289962,
397481,
416282,
417206,
420651,
435444,
473058,
1265095,
},
["Gezeitenelementarstrahl"] = {
289966,
},
["Teleport zur Terrasse"] = {
289977,
},
["[DNT] Teleport to Stormwind Harbor"] = {
289979,
289990,
},
["Destillat der zehn Länder"] = {
289982,
},
["In das Geisterreich teleportieren"] = {
289992,
},
["Geistige Gesundheit - pro Sekunde verlieren"] = {
289995,
},
["Explosive Knolle"] = {
289997,
289999,
290004,
290012,
290013,
},
["Regeln des Kampfes"] = {
290008,
290009,
290010,
},
["Knollenexplosion"] = {
290016,
290017,
},
["Beunruhigt"] = {
290019,
},
["Fest entschlossen"] = {
290020,
},
["Konsequenz"] = {
290025,
},
["Erlass der Königin: Konsequenz"] = {
290026,
290027,
},
["Ursprüngliche Verzauberung"] = {
290028,
},
["Dämmerpulver"] = {
290031,
},
["Hymne des Eifers"] = {
290032,
},
["Anstachelnder Klang"] = {
290033,
},
["Kurbelzischflug abbrechen"] = {
290034,
},
["Elitepilot von Gnomeregan"] = {
290039,
},
["Arkaner Omni"] = {
290040,
},
["Speerhieb"] = {
290045,
393426,
},
["Zandalar für immer!"] = {
290047,
},
["Prismatisches Abbild beschwören"] = {
290050,
},
["[DNT] Summon Glaive Thrower"] = {
290054,
},
["[DNT] Despawn Glaive Thrower"] = {
290055,
},
["[DNT] Ballista Bolt"] = {
290059,
},
["End All Scenes"] = {
290065,
},
["Voller Bauch"] = {
290068,
302936,
},
["Angstverwandlung"] = {
290072,
290074,
},
["Cosmetic Spell [Do Not Translate]"] = {
290073,
290191,
290562,
290563,
290653,
290844,
290849,
290850,
290851,
290856,
},
["Eisbergkollision"] = {
290075,
},
["Close Door"] = {
290076,
},
["Move to Zul'jan (DNT)"] = {
290086,
},
["Zersplitternder Frost"] = {
290087,
290166,
},
["Lichtneutralisierung"] = {
290093,
290096,
290100,
290101,
290102,
290103,
290107,
},
["Zauber aufsagen"] = {
290094,
},
["Fliegende Bücher"] = {
290095,
1259827,
1259833,
1303812,
},
["Verteidigungslaser"] = {
290104,
},
["Geläuterter Kern"] = {
290113,
361489,
},
["Eject Passenger 4"] = {
290116,
},
["Eject Passenger 5"] = {
290117,
},
["Tintensog"] = {
290118,
},
["Juwel entfernen"] = {
290119,
},
["Licht bündeln"] = {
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
["Üb3r-Konstruktion"] = {
290121,
},
["Summon Mount (DNT)"] = {
290122,
},
["Auf die Trommeln hauen"] = {
290123,
},
["Pläne: Khaz'gorischer Schmiedehammer"] = {
290124,
},
["Cancel Explosives Pack"] = {
290127,
},
["Sylverischer Träumer"] = {
290132,
},
["Fuchsfamiliar"] = {
290133,
},
["Hogrus, das Schwein des Glücks"] = {
290134,
},
["Boss Emote Passed Points 0 @ Zone [DNT]"] = {
290137,
},
["Feuerwerk \"Macht der Horde\""] = {
290151,
},
["Feuerwerk \"Löwenstolz\""] = {
290152,
300368,
307956,
},
["Abandon Quest (No Teleport)"] = {
290153,
},
["Astraler Transmorpher"] = {
290154,
290215,
},
["Cancel Vehicle Auras + No Teleport"] = {
290155,
},
["Schussbereich"] = {
290162,
},
["Boat Kill Credit"] = {
290168,
290171,
},
["[DNT] Summon Hippogryph"] = {
290170,
},
["Mindwarper Control Visual"] = {
290184,
},
["Fleischklops läuft"] = {
290185,
},
["Cosmetic - UseStanding Breakable"] = {
290188,
},
["Play RTC: [TDF] Tyrande's Ascension Credit"] = {
290194,
},
["Play RTC: [TDF] Tyrande's Ascension"] = {
290195,
},
["[DNT] Ready Rifle"] = {
290196,
},
["[DNT] Work w/ Wrench"] = {
290197,
},
["Regelmäßiges Jubeln"] = {
290198,
290199,
},
["Verschlingende Wurzeln abbrechen"] = {
290200,
},
["In voller Blüte"] = {
290213,
421419,
426775,
426855,
429673,
},
["Segen der Spitzen"] = {
290216,
},
["Großer Segen der Spitzen"] = {
290217,
},
["Mächtiger Segen der Spitzen"] = {
290220,
},
["Escape from Tol Dagor"] = {
290221,
},
["Azerite Flare Quest Complete"] = {
290222,
},
["Entgiftete Seuchengranate"] = {
290225,
},
["Abgedreht!"] = {
290226,
290251,
290262,
290265,
},
["Kriegsfront: Die Schlacht um die Dunkelküste"] = {
290228,
290253,
},
["Münzprägung"] = {
290234,
290235,
},
["Expertise des Hochtüftlers"] = {
290240,
},
["Goldpfad"] = {
290243,
290244,
},
["Licht des Meeres"] = {
290249,
},
["Gabe der Vorfahren"] = {
290254,
290641,
},
["Mechpilot"] = {
290255,
290256,
},
["Beschädigter Fluchtrucksack"] = {
290259,
},
["Blindgänger"] = {
290260,
},
["Gabe der Loa"] = {
290263,
290264,
},
["Jaina-Skybox"] = {
290269,
},
["Demon Blades and other AI Passives"] = {
290271,
},
["Maximale Energie"] = {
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
["Hochgeborenenandenken"] = {
290279,
290280,
290283,
},
["Wut der Nachtkriegerin"] = {
290285,
319712,
338295,
},
["Cheering Orcs Retreat (DNT)"] = {
290298,
},
["Horde Cheerers (DNT)"] = {
290299,
},
["[DNT] Vignette Area Triggers"] = {
290301,
290302,
290303,
290304,
290305,
290307,
290310,
290311,
290312,
290313,
290314,
290315,
290316,
290317,
290318,
290319,
290320,
290321,
290860,
290861,
},
["Dispersion Cosmetic"] = {
290325,
},
["Wunderschwinge 2.0"] = {
290328,
},
["Edelstein herausbrechen"] = {
290333,
},
["Opulenz' Krone"] = {
290334,
},
["Vorgeschmack des Sieges"] = {
290337,
290340,
292137,
},
["Wear Winter Veil Hat, Red, Citizens Brigade [DNT]"] = {
290344,
},
["Trial Camera Scene"] = {
290348,
294056,
},
["Mekkatorque Army (DNT)"] = {
290350,
},
["Umbralzerschmettern"] = {
290360,
},
["Trübes Zerschmettern"] = {
290361,
},
["Andenken des entschlossenen Kommandanten"] = {
290362,
},
["Spark Bot Ride Blocker"] = {
290363,
},
["Dämmerlichtbernstein"] = {
290364,
290397,
},
["Saphir der Brillanz"] = {
290365,
},
["Eisige Winde des Kommandanten"] = {
290366,
},
["Smaragd der Erquickung"] = {
290367,
},
["Love Heart [DNT]"] = {
290368,
},
["Diamant der Stärkung"] = {
290370,
},
["Sterntopas"] = {
290371,
},
["Blitzfunkelnder Turmalin"] = {
290372,
},
["Antimagisches Gesöff"] = {
290374,
},
["[DNT]  Test Aura"] = {
290375,
},
["Blütensegen"] = {
290376,
},
["Tollkühne Wut"] = {
290377,
365187,
369806,
369807,
370094,
},
["Stein des Lebens"] = {
290378,
},
["Verlangsamungseffekt"] = {
290409,
},
["Zum Transport teleportieren"] = {
290419,
},
["AzerMEK Prototype Powerful Spell Ready to Use [DNT]"] = {
290436,
},
["Wächteraura von Zekhan"] = {
290440,
},
["Remove Powerful Spell Ready to Use [DNT]"] = {
290442,
},
["Dryad Powerful Spell Ready to Use [DNT]"] = {
290444,
},
["Zur Horizontmesa teleportieren"] = {
290452,
},
["Praise the Sunflower Tracker"] = {
290453,
},
["Keeper of the Grove Powerful Spell Ready to Use [DNT]"] = {
290454,
},
["Slurp Marker Buff [DNT]"] = {
290456,
290457,
290458,
},
["Abomination Powerful Spell Ready to Use [DNT]"] = {
290459,
},
["Kampfbot-Champion"] = {
290460,
},
["Energiehieb"] = {
290462,
},
["Energiegeladenes Schlendern"] = {
290463,
401477,
},
["Kampfbotstörer"] = {
290465,
},
["Tradition der Shu'halo"] = {
290470,
291621,
},
["Blutwurst aus Boralus"] = {
290471,
290472,
290473,
},
["Blockmodifikator"] = {
290475,
},
["Azerite Flare Quest Abandon"] = {
290481,
},
["Azerite Flare Quest Inactive"] = {
290482,
},
["Verzauberndes Teeservice"] = {
290483,
290790,
291140,
291141,
},
["Hand des Beschützers"] = {
290492,
315924,
},
["Ancient Shrine Summon Trigger"] = {
290499,
},
["Uralte Schreinbeschwörung"] = {
290503,
},
["Spektral"] = {
290506,
344739,
346603,
},
["Zum Bomberflug teleportieren"] = {
290509,
},
["Barrierenzerstörung"] = {
290510,
},
["Targeting Aura"] = {
290511,
},
["Kürzlich herausgefordert"] = {
290512,
},
["Uraltes Machtpartikel"] = {
290513,
290516,
290517,
290518,
},
["Flag Quest - Battletorn Blue"] = {
290520,
},
["Blitzschocker 5000"] = {
290524,
290525,
290529,
290560,
290592,
290628,
296296,
},
["[DNT] Summoning"] = {
290559,
},
["Death Knight AI Passives"] = {
290561,
},
["[DNT] Soggoth Aggro Whisper"] = {
290569,
},
["Fehlende Teile"] = {
290576,
},
["Bwonsamdis Messer"] = {
290578,
},
["Fixiert nächstes Ziel"] = {
290585,
290589,
},
["Instabile Wumme"] = {
290587,
290642,
290643,
290651,
293083,
300892,
},
["Waffe 4"] = {
290588,
290611,
290612,
290638,
},
["Kneel + Use"] = {
290590,
},
["Botneuauflader"] = {
290594,
290600,
291809,
298667,
},
["Transmorphed"] = {
290597,
290598,
290883,
290884,
290906,
290907,
290909,
290910,
290916,
290917,
290919,
290920,
290922,
290923,
290925,
290926,
290928,
290929,
290931,
290932,
290934,
290935,
290937,
290938,
290940,
290941,
290943,
290944,
290946,
290947,
290949,
290950,
290952,
290953,
290956,
290957,
290959,
290960,
290962,
290963,
290965,
290966,
290968,
290969,
290974,
290975,
290977,
290978,
290980,
290981,
290983,
290984,
290986,
290987,
290989,
290990,
290992,
290993,
290995,
290996,
290998,
290999,
291001,
291002,
291004,
291005,
291007,
291008,
291010,
291011,
291013,
291014,
291016,
291017,
291019,
291020,
291022,
291023,
291025,
291026,
291028,
291029,
291031,
291032,
291034,
291035,
291037,
291038,
291040,
291041,
291043,
291044,
291046,
291047,
291049,
291050,
291052,
291053,
291055,
291056,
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
},
["[DNT] Quest Highlight"] = {
290607,
292026,
},
["Terrorhorn des Kreuzfahrers"] = {
290608,
},
["Teleport [DNT]"] = {
290613,
290614,
290615,
290616,
304999,
305419,
325122,
332558,
332600,
332601,
333648,
336970,
337935,
342355,
343568,
343571,
372850,
372854,
389613,
397458,
397556,
397557,
397558,
397562,
397563,
397564,
400994,
400996,
401459,
404371,
407303,
414939,
423055,
428072,
428074,
435586,
439845,
440318,
440321,
447211,
448076,
451540,
456609,
461614,
472702,
474304,
1217890,
1217892,
1217893,
1217894,
1217898,
1217899,
1217900,
1217901,
1226778,
1230322,
1231183,
1231185,
1231186,
1243859,
1256910,
1257854,
1269488,
1280218,
},
["Panzerspiel der Meister"] = {
290618,
},
["[DNT] Highlight Me"] = {
290619,
292025,
453948,
},
["Schwebende Herzen"] = {
290620,
333622,
382291,
},
["Clean Up"] = {
290622,
290708,
344667,
},
["Steinkerker"] = {
290623,
353983,
1304171,
},
["Nekrotische Lähmung"] = {
290624,
308511,
},
["Wachsende Verwesung"] = {
290625,
},
["Markerschütterndes Geheul"] = {
290626,
},
["Azeritraketenzünder"] = {
290627,
291134,
},
["Storm"] = {
290629,
},
["Earth"] = {
290630,
},
["Fire"] = {
290631,
},
["Choose Weapon (DNT)"] = {
290632,
},
["Schwert erhalten"] = {
290633,
292237,
},
["Unterstützendes Kriegsbanner"] = {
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
["Shadow FX"] = {
290639,
},
["Optik für Heilenden Regen"] = {
290646,
},
["Trigger Player Mirroring"] = {
290647,
},
["Dunkles Wissen"] = {
290648,
},
["Spawn Jaina Iceberg Client Trigger"] = {
290649,
},
["Mirror Player Appearance"] = {
290652,
},
["Validated Completion Conversation"] = {
290659,
},
["Lockere Teile"] = {
290661,
},
["Portal nach Zuldazar"] = {
290662,
290669,
429298,
464560,
1230162,
1230163,
},
["Funkeneinschlag"] = {
290668,
},
["Orgrimmar: Portal der Horde nach Zuldazar"] = {
290670,
},
["Cosmetic - Painting Strider"] = {
290672,
},
["Transition Visual 1"] = {
290681,
},
["Umstoßeffekt auf dem Schiff"] = {
290682,
},
["Notrufsystem aktivieren"] = {
290683,
},
["Sieg im Cuisino Royale"] = {
290687,
},
["Goldenes Leuchten"] = {
290688,
455486,
},
["Sheep Mod Scale (DNT)"] = {
290689,
},
["Control Stalker Trigger"] = {
290690,
290691,
},
["Channel Gold Visual"] = {
290696,
},
["Goldene Seefliege"] = {
290697,
290703,
290707,
},
["Teleport nach Uldir"] = {
290698,
290842,
},
["Unmasking the False Boss Accept"] = {
290702,
},
["Despawn Mechs"] = {
290706,
},
["Mech beschwören"] = {
290709,
},
["Goblinischer \"Gedankenverstärker\""] = {
290711,
},
["Maintain Mech Aura 2"] = {
290712,
},
["Maintain Mech Aura 3"] = {
290714,
},
["Ghost Visual Spawn Spell"] = {
290717,
355045,
1257709,
1257772,
1262575,
},
["Lufteinheit R-21/X"] = {
290718,
},
["Azeritverlobungsring"] = {
290719,
},
["Keimende Seefliege"] = {
290727,
290748,
290750,
},
["Strahlende Seefliege"] = {
290728,
290746,
290751,
},
["Stab erhalten"] = {
290729,
292698,
},
["No Abilities (DNT)"] = {
290734,
},
["[DNT] Summon Baine"] = {
290735,
291507,
327521,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Special Visual, no movement)"] = {
290736,
},
["Gedankengefesselt"] = {
290743,
298069,
298267,
300054,
},
["Azeritleuchten"] = {
290745,
},
["Kräuterleuchten"] = {
290747,
},
["Aufgeblähte Seefliege"] = {
290752,
290753,
294199,
294200,
},
["Set Up Fight (DNT)"] = {
290756,
},
["Orcangriff"] = {
290757,
},
["Summon Orc (DNT)"] = {
290758,
290759,
},
["Cosmetic - Player Wear Radar Dish Helm"] = {
290760,
},
["Kill Credit - Goblin Mind Enhancer"] = {
290761,
},
["Mech 2 beschwören"] = {
290765,
},
["Mech 3 beschwören"] = {
290766,
},
["Despawn Mechs 2"] = {
290767,
},
["[DNT] Vignette Intro"] = {
290769,
},
["Kampfmodus"] = {
290772,
},
["Reisemodus"] = {
290775,
},
["Sword Abilities (DNT)"] = {
290780,
},
["Cosmetic - Holo Image"] = {
290781,
},
["Orckampf zurücksetzen"] = {
290782,
},
["Erlöst"] = {
290792,
},
["Quest Credit: Meet Magni in Nazmir"] = {
290795,
},
["AI Cast Quest Credit: Meet Magni in Nazmir"] = {
290796,
},
["Verhöhnen"] = {
290797,
1304558,
},
["Tutorial - Camera (DNT)"] = {
290798,
290800,
},
["Tutorial - Player Controls (DNT)"] = {
290799,
},
["King Rastakhan P2 -> P3 Conversation [DO NOT TRANSLATE]"] = {
290801,
},
["Tutorial - Objects  (DNT)"] = {
290803,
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
["Harbor Ship"] = {
290810,
},
["Hidden Timer Cast [DO NOT TRANSLATE]"] = {
290811,
},
["Harbor Ship Arrive"] = {
290812,
},
["Kakophonisches Delirium"] = {
290815,
},
["Trigger Event"] = {
290816,
468875,
},
["Kammer betreten"] = {
290821,
296883,
},
["Construction - Gears Visual - Drill Rig"] = {
290823,
},
["Konstruktionsfenster: Flammenturm 1"] = {
290824,
},
["Teleport to Anglepoint Finale Loc"] = {
290826,
},
["World State"] = {
290830,
300757,
300935,
},
["Near Boat"] = {
290836,
},
["On Accept Conversation"] = {
290837,
},
["AI Cast: Teleport to Uldir"] = {
290840,
},
["Währung beisteuern (100) - Flammenturm 1"] = {
290846,
},
["King Rastakhan P3 -> P4 Conversation [DO NOT TRANSLATE]"] = {
290852,
},
["Erhitztes Erz erschaffen"] = {
290855,
},
["Update Phases / Zone Auras - Demon Creator - Long Range"] = {
290859,
398698,
},
["Bauplan: Üb3r-Schrauber"] = {
290863,
},
["Dust Puff Aura (DNT)"] = {
290868,
},
["Amboss herstellen"] = {
290870,
},
["Metall formen"] = {
290874,
291238,
291248,
291251,
},
["Troll Canoe"] = {
290876,
},
["Apply 1 Parts < 10"] = {
290877,
},
["Eisiger Rückzug"] = {
290878,
},
["Spark Bot Complete (DNT)"] = {
290882,
},
["Begrenzte Energie"] = {
290888,
},
["Im Prozess setzen"] = {
290891,
},
["Apply 10 Parts (Spawn)"] = {
290893,
},
["Apply 10 Parts (Restock)"] = {
290894,
},
["Dino anseilen"] = {
290897,
},
["Meeresmacht"] = {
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
["DEBUG - Look Right"] = {
290903,
},
["Summon Jenkins (DNT)"] = {
290912,
290913,
},
["Jenkins' Kampf zurücksetzen"] = {
290914,
},
["Geisterauswahl"] = {
290973,
},
["Wandkollision beschwören"] = {
291059,
291219,
},
["Totenfraß"] = {
291060,
291061,
},
["Summon Microbot OLD DELETE"] = {
291063,
},
["Mechanische Überbrückung"] = {
291065,
291180,
},
["Spirit Event Sender Aura"] = {
291069,
},
["Spirit Event - Kodo"] = {
291070,
},
["Spirit Event - Swoop"] = {
291071,
},
["Spirit Event - Plainstrider"] = {
291072,
},
["Spirit Event - Gazelle"] = {
291073,
},
["[DNT] Dial Visual"] = {
291079,
},
["[DNT] Button Visual"] = {
291081,
},
["Blutiger Alchemistenstein"] = {
291084,
},
["Machtgetränkter Alchemistenstein"] = {
291085,
},
["Verzierter Alchemistenstein"] = {
291086,
},
["[DNT] Solving"] = {
291088,
},
["Machtgetränkte synthetische Augengläser"] = {
291089,
},
["Verzierte synthetische Augengläser"] = {
291090,
},
["Machtgetränkte zahnradgetriebene Schutzbrille"] = {
291091,
},
["Verzierte zahnradgetriebene Schutzbrille"] = {
291092,
},
["Machtgetränkte bionische Zweistärkenbrille"] = {
291093,
},
["Verzierte bionische Zweistärkenbrille"] = {
291094,
},
["Machtgetränkte orthogonale Optik"] = {
291095,
},
["Verzierte orthogonale Optik"] = {
291096,
},
["[DNT] Cancel Vehicle"] = {
291097,
422607,
1225020,
},
["Teufelssaurier festbinden"] = {
291124,
},
["Videosequenz abspielen"] = {
291125,
},
["\"Necessity is the MOTHER\" On Abandon"] = {
291131,
},
["_JKL - Pogo test - 1. Cover"] = {
291136,
},
["_JKL - Pogo test - 2. Launch"] = {
291137,
},
["Summon Pestbot OLD DELETE"] = {
291149,
},
["Musik abspielen"] = {
291152,
291157,
291158,
291159,
291160,
291161,
},
["Wertaktualisierer v2"] = {
291155,
},
["_JKL - Pogo test - 3. Counter"] = {
291171,
},
["Spawn Loot Rush Pile"] = {
291172,
291173,
291174,
291467,
291471,
},
["Aufgeladener Repetierschraubbot"] = {
291178,
},
["Schraubenschlüssel angelegt"] = {
291179,
303142,
473144,
},
["Bereit zum Bohren"] = {
291181,
},
["Summon Ambidextrous Drillbot OLD DELETE"] = {
291182,
},
["Turn In Circle - UNUSED"] = {
291186,
},
["Scrapper Zap Visual"] = {
291187,
},
["Verschrotterfunke"] = {
291188,
291190,
292481,
},
["Rostigen Bolzendreher beschwören"] = {
291189,
},
["Spare Parts (Visual)"] = {
291191,
},
["Bot untersuchen"] = {
291192,
},
["Drehbewegung"] = {
291194,
},
["3 Ersatzteile erschaffen"] = {
291195,
},
["Elektrisch aufgeladen"] = {
291196,
401223,
},
["Konstruktionsfenster: Aufladestation 1"] = {
291197,
},
["8.1.5 Magni - Open Sesame"] = {
291199,
},
["Cosmetic - Raven with Scroll"] = {
291201,
},
["Herr Krabbs"] = {
291203,
},
["Mechanowolf getötet"] = {
291204,
291205,
},
["8.1.5 Magni - Activate Consoles"] = {
291206,
},
["Torkonsolenaktivierungen"] = {
291209,
},
["Kaffeeschocker"] = {
291210,
},
["\"One-Way Ticket to the Heart\" On Abandon"] = {
291211,
},
["Ersatzteile beisteuern (250) - Aufladestation 1"] = {
291213,
},
["Schnabelbert"] = {
291214,
},
["Fröschli"] = {
291215,
},
["Energiezelle beisteuern (1) - Aufladestation 1"] = {
291216,
},
["Kill Credit: Power/West Console Activated"] = {
291218,
},
["Kill Credit: Targeting/East Console Activated"] = {
291220,
},
["Azeritteemischung"] = {
291221,
},
["Sauri"] = {
291223,
},
["Regenbogen"] = {
291224,
1280007,
1280077,
1280149,
},
["temp"] = {
291225,
},
["Unterschlupf"] = {
291226,
},
["Wildes arkanes Bombardement"] = {
291228,
291229,
},
["Geisterreich abbrechen"] = {
291232,
},
["Energiezelle aufladen"] = {
291234,
294527,
},
["\"One-Way Ticket to the Heart\" Wrap Up"] = {
291235,
292384,
292386,
},
["\"One-Way Ticket to the Heart\" Wrap Up, Old Chamber"] = {
291236,
},
["Titanic Forging - Channel Cosmetic"] = {
291240,
},
["Titanic Forging - Bunny Channeler - Periodic Missile Trigger"] = {
291241,
291243,
},
["Trigger Event: Quest \"Tooling Around Vol'dun\""] = {
291242,
},
["Grizzeks Verkleidung"] = {
291244,
},
["Trogg beschwören"] = {
291245,
291473,
},
["Force Cast: Self and Summons 1"] = {
291246,
},
["Verschrottet"] = {
291254,
},
["Troggboss beschwören"] = {
291255,
},
["Trogg Caster Passive Visual"] = {
291264,
},
["Erhitztes Metall auflösen"] = {
291265,
},
["Spawn Heated Metal"] = {
291266,
},
["Anführer folgen"] = {
291269,
},
["Khaz'gorian Anvil - Dissolve In"] = {
291270,
},
["Skelettschleimeffekte"] = {
291271,
},
["Konsole aktivieren"] = {
291272,
444901,
1231394,
},
["Expeditionsgyrokopter beschwören"] = {
291274,
},
["Verseuchtes Gemüse"] = {
291275,
},
["Befallener Mogukürbis"] = {
291277,
},
["Jäger Akana"] = {
291281,
294052,
},
["Amboss erschaffen"] = {
291282,
},
["Test Summon Tank"] = {
291283,
},
["Test Summon DPS"] = {
291284,
291285,
291287,
},
["Test Summon Healer"] = {
291286,
},
["Oily Visual"] = {
291290,
429330,
},
["Heißes Metall beschwören"] = {
291292,
},
["Code Breaker"] = {
291294,
},
["Geschützter Verstand"] = {
291295,
},
["Clone Ormhun and Anvil - Therazane's Choice"] = {
291297,
},
["_JKL - Periodic Test - 1"] = {
291298,
},
["_JKL - Periodic Test - 2A"] = {
291299,
},
["_JKL - Periodic Test - 2B"] = {
291300,
},
["Feuerroter Salzstein"] = {
291301,
},
["Therazane Capture Cosmetic"] = {
291302,
},
["Anvil and Ormhun Captured - Quest Complete"] = {
291303,
},
["Goldgelber Salzstein"] = {
291304,
},
["Jadegrüner Salzstein"] = {
291305,
},
["Azurblauer Salzstein"] = {
291309,
},
["Violetter Salzstein"] = {
291310,
},
["Amboss gewähren"] = {
291312,
},
["Ormhun befreien"] = {
291313,
},
["Free Ormhun - Give Anvil"] = {
291314,
},
["Roboterteile"] = {
291315,
291333,
291379,
291393,
291997,
},
["Wahnsinn: Unkontrolliertes Gemurmel"] = {
291317,
},
["Vision verlassen"] = {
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
["Wahnsinn: Misstrauisch"] = {
291337,
},
["Cosmetic - Falconer Aura"] = {
291340,
},
["Wahnsinn: Bluttrinker"] = {
291341,
},
["Cosmetic - Altar Aura"] = {
291346,
},
["Staff Abilities (DNT)"] = {
291347,
},
["Kristall platziert"] = {
291350,
},
["Healer Abilities (DNT)"] = {
291352,
},
["Rogue Abilities (DNT)"] = {
291357,
},
["Stealth Rogue Abilities (DNT)"] = {
291358,
},
["Verstohlenheit entfernen"] = {
291359,
},
["Salzsteinabbau"] = {
291360,
},
["Polytransmogrifiziert"] = {
291362,
},
["Geweihtes Gefäß des Geistwandlers"] = {
291371,
},
["Erhellen"] = {
291372,
303992,
306589,
307868,
320162,
382657,
414138,
416271,
416273,
427062,
427552,
431423,
1218313,
},
["Licht der Klarheit"] = {
291374,
},
["Konstruktionsfenster: Bohrmaschine 1"] = {
291375,
},
["Ersatzteile beisteuern (25) - Bohrmaschine 1"] = {
291377,
},
["Warlords Timewalking Marker"] = {
291378,
295950,
},
["Dunkles Würgen"] = {
291382,
},
["[DNT] Boss Emote"] = {
291383,
},
["Energiezelle beisteuern (1) - Bohrmaschine 1"] = {
291385,
},
["Hunter Abilities (DNT)"] = {
291388,
},
["Darius beschwören"] = {
291389,
291390,
292331,
},
["Dunkler Schwall"] = {
291394,
291400,
},
["Alphaspule ziehen"] = {
291395,
294916,
},
["Energiegeladener Draht: Strahl"] = {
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
["Energiegeladener Draht: Ziehen abgeschlossen"] = {
291398,
},
["[DNT] Cosmetic - Falconer Take Off"] = {
291407,
},
["Gespenstische Strahlaura"] = {
291408,
},
["Dark/Eldritch Picker"] = {
291409,
},
["Mechamöwenbaum"] = {
291410,
},
["Bienenmechamöwe"] = {
291414,
},
["Minimechamöwe"] = {
291415,
291418,
},
["Ballade vom alten Seemann"] = {
291417,
},
["Nach Lehrbuch - Zauber abbrechen"] = {
291419,
},
["Umbralstrom"] = {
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
["Corgi beschwören"] = {
291424,
},
["Festmahl beschwören"] = {
291425,
},
["Huhn beschwören"] = {
291426,
},
["Hornisse beschwören"] = {
291427,
},
["Schildkröte beschwören"] = {
291429,
},
["Qualle beschwören"] = {
291431,
},
["Kröte beschwören"] = {
291432,
},
["Alphaspule verbinden"] = {
291433,
},
["Umbralrückstände"] = {
291434,
},
["Verstandspfütze"] = {
291435,
293072,
},
["Hinweis wählen"] = {
291439,
},
["Universalgenie"] = {
291442,
333910,
},
["Verbündetes Volk: Zandalaritrolle"] = {
291443,
},
["Energiegeladener Draht: Abbrechen"] = {
291446,
},
["Energiegeladener Draht: Funken"] = {
291448,
},
["Sondierungsgrabung"] = {
291454,
297332,
300938,
},
["Energiegeladener Draht: Geschosse"] = {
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
["Betaspule ziehen"] = {
291458,
},
["Betaspule verbinden"] = {
291461,
},
["Schrecklichen Sattel herstellen"] = {
291466,
},
["Potion of Concealment (DNT)"] = {
291472,
},
["Arkane Verbrennung"] = {
291474,
291475,
291476,
291477,
291479,
291480,
1222202,
},
["Adlerstreich"] = {
291481,
},
["Gas Trap"] = {
291482,
},
["[DNT] Summon Zelling's Boat"] = {
291487,
},
["[DNT] Cancel Exclusion Aura"] = {
291488,
},
["[DNT] Exclusion Aura"] = {
291489,
432096,
},
["Rostiger Mechanokrabbler"] = {
291492,
},
["Ping - Kill Constructed Object (With Visuals)"] = {
291494,
},
["_JKL - Rez Trigger Test"] = {
291495,
},
["Start RTC - Gnome Vault"] = {
291496,
296696,
},
["Death Event Manager"] = {
291497,
},
["Resurrect Sanity Energize"] = {
291498,
291499,
},
["[DNT] Ping Baine"] = {
291503,
291840,
291850,
291862,
291889,
292119,
},
["Zusatzaktion: Entladung"] = {
291505,
},
["Führung der Vorfahren"] = {
291508,
305138,
305140,
},
["Cosmetic - Bonfire Aura"] = {
291509,
},
["Blutperle"] = {
291510,
},
["Kill Credit - RTC Finished"] = {
291511,
},
["Verlorener Geist"] = {
291515,
},
["Spielerszene verbergen"] = {
291516,
},
["Komet"] = {
291517,
},
["MUTTER verteidigen"] = {
291518,
},
["'MUTTER verteidigen' abbrechen"] = {
291519,
},
["Red"] = {
291520,
},
["Blue"] = {
291522,
},
["[DNT] Phase Prereq"] = {
291523,
},
["Schrottfalle"] = {
291524,
291552,
291554,
378041,
396650,
},
["Purple"] = {
291525,
},
["Green"] = {
291526,
},
["Yellow"] = {
291527,
},
["Cosmetic - Wave Spawn"] = {
291529,
291539,
291612,
},
["Exit"] = {
291531,
},
["Baoh-Xi"] = {
291533,
},
["Remove Aura-Learn Special Recipes - The Beat Goes On (DNT)"] = {
291536,
},
["Azurwindsucher"] = {
291537,
},
["Entfesselter Wellenrochen"] = {
291538,
},
["Client Scene - Intro - Fade In/Out"] = {
291541,
},
["Spirit Sky Visual"] = {
291542,
},
["Buch verlassen"] = {
291543,
},
["Zone Aura - Leave the Book"] = {
291546,
},
["Geist des Quells"] = {
291547,
},
["Schwarmling der Kor'thik"] = {
291548,
},
["Bernscheinstecher"] = {
291549,
},
["Add Key (DNT)"] = {
291550,
},
["Brut von Garalon"] = {
291553,
},
["Sturmbrechen"] = {
291558,
},
["Schrottfallenexplosion"] = {
291559,
396658,
},
["Gefräßiger Stolzling"] = {
291560,
},
["Freude"] = {
291561,
1307933,
},
["Cosmetic - Throw Flowers"] = {
291562,
},
["Versklavte Erde beschwören"] = {
291563,
},
["Rohtroggkleidung"] = {
291564,
},
["In den Verschrotter springen"] = {
291569,
},
["Verschlossener Tresor"] = {
291572,
},
["Goldexplosion"] = {
291578,
},
["Makruraketten"] = {
291581,
},
["Confronting Bwonsamdi"] = {
291583,
},
["Entfesselt!"] = {
291584,
},
["Goldhaufen"] = {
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
["Inert Voodoo Mask Aura"] = {
291587,
},
["Hologrammifizierungsservos"] = {
291589,
},
["Wiedergeborener Hati"] = {
291590,
292689,
},
["Botverschrottung"] = {
291591,
},
["Donnerbande"] = {
291592,
292690,
},
["Voodoomaske verzaubern"] = {
291593,
},
["Ping Spirit"] = {
291594,
},
["Andenken löschen"] = {
291595,
},
["500S-Kybergenikenergiekern"] = {
291598,
},
["Client Scene - Dissolve Spell"] = {
291599,
},
["Notfallkraftzelle"] = {
291600,
},
["Notfallreparaturset"] = {
291601,
},
["Cosmetic Look Spell"] = {
291605,
},
["Geisterreich verlassen"] = {
291607,
},
["Andenken läutern"] = {
291610,
471034,
},
["Abflug!"] = {
291613,
412320,
},
["Client Scene - Blood Bolt 01"] = {
291614,
},
["[DNT] Credit - Report to Nathanos"] = {
291616,
},
["Bizmos VIP-Lounge"] = {
291617,
},
["[DNT] Credit - Don't Report to Nathanos"] = {
291618,
},
["Neu verzaubern"] = {
291620,
},
["Kind der See"] = {
291622,
},
["Aalschwarm"] = {
291623,
291811,
291830,
291831,
},
["Für höheres Tempo modifiziert"] = {
291625,
},
["Prototype Dummy Spell"] = {
291627,
},
["Nur ein Kratzer"] = {
291628,
291843,
342463,
},
["Client Scene - Intro - Teleport Player to Book Dungeon"] = {
291641,
},
["Währung beisteuern (100) - Rückgewinnungsgerät"] = {
291761,
},
["Pylonverteidigung"] = {
291768,
},
["Konstruktionsfenster: Inaktives Rückgewinnungsgerät"] = {
291769,
},
["[DNT] Credit - Clue Found"] = {
291779,
},
["Voodoomaske neu verzaubern"] = {
291781,
},
["Von der Vision kontrolliert"] = {
291782,
300686,
300689,
},
["Shift Phase Remove"] = {
291787,
292144,
},
["Tresorbotschlüssel"] = {
291788,
},
["Rostbolzengrammophon"] = {
291789,
},
["Schwarze Anzugfasern"] = {
291797,
},
["Spion der Horde"] = {
291798,
},
["Von VIP-Lounge spucken"] = {
291803,
},
["Lord Winifred Braun"] = {
291804,
},
["Schattenmeister O'Flannerty"] = {
291805,
},
["Grant Lazarby"] = {
291806,
},
["Submit"] = {
291808,
},
["Ereignistimer"] = {
291810,
304938,
},
["Mechanisch (reparierbar)"] = {
291834,
},
["Plasmakugel beschwören"] = {
291837,
},
["Neural-energetischer Repressalienverhinderungstransmitter"] = {
291838,
},
["[DNT] Horn"] = {
291841,
},
["[DNT] Event - Spawn Zelling"] = {
291842,
},
["Geistbinder entfernen"] = {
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
["Türhämmern"] = {
291852,
},
["Energie benötigt"] = {
291853,
},
["Energiezelle ersetzen"] = {
291854,
300431,
},
["Solving the Mystery Accept"] = {
291857,
},
["[DNT] Create Letter"] = {
291858,
},
["Pfad folgen"] = {
291859,
291929,
291971,
291978,
453592,
},
["[DNT] Holding Letter"] = {
291860,
1285063,
},
["Mechanoleckerli werfen"] = {
291863,
},
["Makrurabergbau"] = {
291866,
},
["Mechanoleckerli"] = {
291869,
},
["Tüftlermeister Oberfunks beschwören"] = {
291870,
291871,
298181,
},
["Gepresster Schrott"] = {
291872,
},
["Flugdüsenkalibrierung"] = {
291873,
},
["Fallschirmabwurf"] = {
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
["Gila Kurzschluss beschwören"] = {
291876,
291877,
},
["Impulsschlag"] = {
291878,
},
["Archäotüftologen beschwören"] = {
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
["Kammer betreten - Teil 3"] = {
291886,
},
["Nach links feuern"] = {
291887,
},
["[DNT] Create Key"] = {
291888,
},
["[DNT] Carry Derek"] = {
291890,
},
["Destroying"] = {
291891,
},
["Cosmetic: Point Mount Special"] = {
291892,
},
["By the Book - Story Event - Intro Scene Finale 01"] = {
291894,
},
["Azeritlaser: Rang 4"] = {
292207,
},
["By the Book - Story Event - Intro Scene Finale 02"] = {
291895,
},
["By the Book - Story Event - Intro Scene Finale 03"] = {
291896,
},
["Geistige Gesundheit entziehen"] = {
291897,
291898,
295957,
306358,
},
["Kill Credit: Find Dorian's Location"] = {
291899,
},
["[DNT] Kill Credit Delay"] = {
291900,
291901,
},
["[DNT] Rumor Conversation"] = {
291902,
},
["[DNT] Hold Crate"] = {
291903,
322437,
365260,
1216276,
1231826,
1254814,
},
["8.2 Junkyard Dungeon - Lieutenant Bot Comsetics"] = {
291904,
},
["Nach vorn feuern"] = {
291905,
},
["Nach rechts feuern"] = {
291906,
},
["By the Book - Story Event - Locked Door Tried"] = {
291913,
},
["By the Book - Story Event - Big Room Entered"] = {
291923,
},
["Azeriterz"] = {
291924,
},
["Segen von Goldrinn"] = {
291927,
},
["Megaschock"] = {
291928,
291939,
292064,
292264,
292267,
},
["Hinter Schrott verstecken"] = {
291931,
291937,
291940,
},
["Ouroboros Erdstaubwolkenbasis"] = {
291935,
},
["Ouroboros Arkanstaubwolkenbasis"] = {
291936,
},
["Pfad"] = {
291938,
322121,
322122,
1325430,
1325551,
1325605,
},
["Bekannte Pfade"] = {
291942,
},
["Regenerier'n"] = {
291944,
1255966,
},
["Erstes Tor öffnen"] = {
291945,
},
["Flammen ablassen"] = {
291946,
291949,
1219086,
1219087,
},
["Gebackene Kartoffel"] = {
291947,
},
["Essenz der Verzweiflung"] = {
291948,
},
["Wachsender Koller"] = {
291950,
},
["Würfel beschädigen"] = {
291951,
295497,
296095,
},
["Würfel zerstören"] = {
291952,
296096,
},
["Schrottbombe"] = {
291953,
419926,
419929,
419930,
419931,
473650,
473652,
473653,
473654,
1213681,
1214083,
1217753,
1217755,
1217765,
1217773,
},
["Rumpelfelskleidung"] = {
291956,
},
["Teleport nach Mechagon (sicher)"] = {
291957,
},
["Rumblerocks Spinner Outfit"] = {
291958,
},
["Set Sail Credit"] = {
291960,
},
["EMP-Ladung"] = {
291961,
},
["RP Credit"] = {
291962,
291963,
},
["Tarntechnologie"] = {
291964,
},
["By the Book - Story Event - Viscous Sludges Slain"] = {
291965,
},
["Explosiver Sprung"] = {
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
},
["Nerviger Monolog"] = {
291974,
},
["Sauerstoffreiche Membran"] = {
291977,
},
["Satteln"] = {
291979,
291980,
291984,
291990,
297193,
443898,
443899,
},
["Extrem sicherer Transporter: Mechagon"] = {
291981,
291987,
},
["Teleport nach Mechagon (Gleiter)"] = {
291983,
},
["Ultrasicherer Notfallgleiter"] = {
291985,
},
["Teleport nach Mechagon (Berggipfel)"] = {
291986,
},
["[DNT] Rope Lead"] = {
291988,
},
["Werkzeugkiste tragen"] = {
291989,
},
["[DNT] Neigh, You Shall Not Touch"] = {
291991,
},
["The Prison of Ink - Dungeon Controller"] = {
291992,
},
["The Prison of Ink - Dungeon Controller - Rune 01 Activated"] = {
291993,
},
["The Prison of Ink - Dungeon Controller - Rune 02 Activated"] = {
291994,
},
["The Prison of Ink - Dungeon Controller - Rune 03 Activated"] = {
291995,
},
["The Prison of Ink - Dungeon Controller - Rune 04 Activated"] = {
291996,
},
["Startmarkierung"] = {
291998,
},
["The Prison of Ink - Dungeon Controller - Spawn Red Slimes"] = {
292000,
},
["Tatsächlicher Pfad"] = {
292002,
},
["Kill Credit - Wrench Bot"] = {
292004,
292007,
},
["By the Book - Story Event - Skeleton Observed"] = {
292005,
},
["By the Book - Story Event - Ink Collected Progression"] = {
292006,
},
["By the Book - Story Event - Ink Collected"] = {
292008,
},
["By the Book - Story Event - Final Room Entered"] = {
292009,
},
["Blutvertrag: Blutvergießen"] = {
292012,
292013,
},
["Kill Credit: Fog Ward 02"] = {
292014,
},
["Client Scene - Intro - Hide Player"] = {
292016,
},
["Geist ausblenden"] = {
292019,
},
["Wahnsinn: Bleierner Fuß"] = {
292021,
306579,
},
["[DNT] Ping Spectator"] = {
292023,
292024,
292036,
292037,
},
["By the Book - Story Event - Food Eaten"] = {
292028,
},
["Preisen"] = {
292044,
337842,
},
["AOE Kill Credit: Flame Turrets"] = {
292045,
},
["Hat zu Flammengeschützen beigetragen"] = {
292046,
},
["Tradition von Gilneas"] = {
292047,
313601,
},
["Play 8.1.5 IGC"] = {
292048,
},
["Hat zu Aufladestation beigetragen"] = {
292049,
},
["Hat zu Bohrmaschinen beigetragen"] = {
292050,
},
["AOE Kill Credit: Charging Stations"] = {
292051,
},
["AOE Kill Credit: Drill Rigs"] = {
292052,
},
["Begleiter des Technikers der Schrotter beschwören"] = {
292053,
},
["Kriegerausrüstung"] = {
292059,
},
["Schmierfettfalle"] = {
292061,
},
["Phase: Robot Pests"] = {
292062,
},
["Außenposten"] = {
292067,
},
["Mühle"] = {
292068,
},
["Schmelzer"] = {
292069,
},
["Detektivkumpel starten"] = {
292071,
},
["Injured Operative Credit"] = {
292073,
},
["Cosmetic - Carry Body"] = {
292076,
},
["Grease Trap Ping"] = {
292077,
},
["Schrottbotsteuerung"] = {
292078,
},
["Klarsicht"] = {
292080,
292081,
292082,
300172,
300335,
411745,
420845,
421141,
1223482,
1248122,
},
["Schmierfettklumpen"] = {
292085,
},
["Summon Creature 01 (DNT)"] = {
292086,
},
["Center Rune Bunny - Cosmetic 01"] = {
292087,
},
["Summon Creature 02 (DNT)"] = {
292088,
},
["Summon Creature 03 (DNT)"] = {
292089,
},
["Summon Creature 04 (DNT)"] = {
292090,
},
["Center Rune Bunny - Cosmetic 02"] = {
292092,
},
["Center Rune Bunny - Cosmetic 03"] = {
292093,
},
["Center Rune Bunny - Cosmetic 04"] = {
292094,
},
["Choose Your Class (DNT)"] = {
292097,
},
["Cosmetic - Holy Channel"] = {
292098,
},
["Unable to Choose (DNT)"] = {
292099,
},
["[DNT] Credit - Device Destroyed"] = {
292101,
},
["Außenpostenruhestein"] = {
292103,
},
["Jägerkillerkanone"] = {
292104,
310444,
},
["Arthur Handelswind"] = {
292105,
},
["[DNT] See Meeting"] = {
292107,
296247,
},
["Collect Buff"] = {
292108,
},
["[DNT] Ping Spies"] = {
292110,
},
["Teleport: Torghast"] = {
292112,
},
["Glitzernde Truhe"] = {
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
["Despawn Animkit"] = {
292118,
},
["Kein Links"] = {
292122,
},
["Kein Rechts"] = {
292123,
},
["Entdecktes Azerit"] = {
292124,
},
["Tiefschwarze Tiefen"] = {
292127,
},
["Cosmetic - Sacred Flames"] = {
292129,
},
["Strahlende Biomasse"] = {
292138,
295412,
},
["Follow Shaw"] = {
292145,
},
["Nola klonen"] = {
292147,
},
["Play Scene ZDB"] = {
292153,
},
["Class Bombastic Move (DNT)"] = {
292157,
292160,
292161,
292163,
292165,
292168,
},
["Toxischer Stachel"] = {
292159,
292162,
292167,
298052,
},
["[DNT] Log Stalker Aura"] = {
292170,
292175,
292185,
},
["Turn In Circle Visual"] = {
292177,
354034,
355781,
359724,
378100,
408515,
431853,
473554,
1219337,
1257776,
1257779,
1284549,
},
["Naga Ping"] = {
292184,
},
["Wahnsinn: Flucht des schwachen Geistes"] = {
292186,
},
["Tigertang"] = {
292187,
},
["Ping Tempestion"] = {
292188,
},
["Zankfettverkleidung"] = {
292189,
},
["Sludge Boss Cosmetic"] = {
292195,
},
["Class Appearance (DNT)"] = {
292196,
},
["Neugieriges Eichhörnchen beschwören"] = {
292204,
},
["Biolumineszente Wolke"] = {
292205,
302135,
},
["Azeritlaser"] = {
292206,
},
["Ungebührliches Verhalten"] = {
292208,
292209,
292210,
292211,
},
["[DNT] Carrying Lumber"] = {
292212,
},
["Escort Trigger"] = {
292213,
},
["Weckt Naralex nicht"] = {
292214,
},
["Anhänger rekrutieren"] = {
292215,
299495,
300117,
},
["Gesundheit festlegen (zufällig 15%-25%)"] = {
292219,
},
["Nach Heilung rufen"] = {
292220,
},
["[DNT] Dorian Randomizer"] = {
292221,
},
["Gewitterzorn"] = {
292225,
388424,
388425,
},
["Tacozeit"] = {
292228,
},
["[DNT] Complete"] = {
292231,
292233,
292456,
297460,
297461,
418275,
420656,
467524,
1258849,
},
["Bioelektrische Fühler"] = {
292232,
292247,
297932,
305330,
305405,
305406,
},
["Küstenexplosion"] = {
292234,
},
["Client Scene - Outro - Spawn Avatar"] = {
292236,
},
["Boss 1 Stone"] = {
292239,
},
["Entomophobie"] = {
292240,
},
["Avatar Spawn Cosmetic"] = {
292241,
},
["Wahnsinn: Optische Täuschung"] = {
292244,
},
["Bioelektrischer Impuls"] = {
292245,
292246,
},
["Play RTC: Magni Meets MOTHER"] = {
292249,
292250,
292262,
295216,
295217,
},
["Bewusstlosigkeit abbrechen"] = {
292251,
},
["Power Drain [DNT]"] = {
292252,
296385,
},
["Bereit zum Verzehr"] = {
292253,
},
["Blutlingbrut"] = {
292254,
},
["Dunkler Überschuss"] = {
292260,
292261,
},
["Schildkrötenpanzer werfen"] = {
292263,
292287,
},
["Konsolenaktivierungsreaktion"] = {
292265,
},
["Phase 0 - Wasser wählen"] = {
292271,
},
["Phase 0 - Feuer wählen"] = {
292272,
},
["Phase 0 - Erde wählen"] = {
292273,
},
["Frost Bolt - Sound Test - (TEMP)"] = {
292275,
},
["Brush With Death - Trial Canceled"] = {
292276,
},
["Rescue Ping"] = {
292281,
292289,
},
["Phase 1 - Wasser wählen"] = {
292283,
},
["Phase 1 - Feuer wählen"] = {
292284,
},
["Phase 1 - Erde wählen"] = {
292285,
},
["Phase 1 - Nichts wählen"] = {
292286,
},
["[DNT] Chatty Arthur 01"] = {
292288,
},
["Protokoll: Neunundneunzig"] = {
292290,
},
["No Melee"] = {
292291,
},
["Selbstschaden 1%"] = {
292292,
},
["Mylune anpingen"] = {
292296,
},
["Phase 2 - Auswahl zurücksetzen"] = {
292298,
},
["[DNT] Chatty Arthur Force Cast 01"] = {
292299,
},
["[DNT] Chatty Arthur 02"] = {
292302,
},
["[DNT] Chatty Arthur Force Cast 02"] = {
292303,
},
["[DNT] Chatty Arthur 03"] = {
292304,
},
["[DNT] Chatty Arthur Force Cast 03"] = {
292305,
},
["Starren aus der Tiefe"] = {
292307,
305403,
},
["A Test of Quills - Rune 01 Active Cosmetic (DNT)"] = {
292308,
},
["Tod von unten"] = {
292310,
293001,
453916,
},
["Tutorial (DNT)"] = {
292311,
292312,
292313,
292383,
292482,
292556,
292562,
296195,
299142,
300260,
303214,
303236,
303237,
303238,
316377,
316454,
316505,
316809,
},
["Häuptling beschwören"] = {
292314,
},
["Häuptling ist nahe"] = {
292315,
},
["Blutauflösung rein"] = {
292316,
},
["Client Scene - Outro - Setup"] = {
292317,
},
["By the Book - Outro - Trigger Roar"] = {
292318,
},
["By the Book - Outro - Avatar Formed"] = {
292319,
},
["Blutvertrag: Blutwache"] = {
292320,
292321,
},
["Blutvertrag: Vergessenheit"] = {
292322,
292323,
},
["Kleiner Verschrotterschocker"] = {
292325,
},
["Scrapper Zap Small Visual"] = {
292326,
},
["A Test of Quills - Miju Trial Cosmetic"] = {
292328,
},
["A Test of Quills - Blood Cosmetic"] = {
292329,
},
["Drustgefäß platzieren"] = {
292338,
},
["Stanley rufen"] = {
292339,
},
["Noch kein Flugzeug"] = {
292341,
},
["[DNT] Summon Ulfar"] = {
292346,
},
["[DNT] Maintain Summon"] = {
292347,
292411,
292434,
294871,
324142,
463040,
1300724,
1300725,
},
["Amalgamieren"] = {
292351,
305291,
308407,
},
["Teilchenbeschleuniger"] = {
292352,
292353,
292366,
292367,
297944,
},
["[DNT] Completion Visuals"] = {
292354,
292379,
},
["Toraktivierung"] = {
292355,
302470,
344617,
344996,
344997,
344998,
},
["[DNT] Credit - Mission Started"] = {
292356,
},
["[DNT] Deplete Energy One-Shot"] = {
292357,
},
["[DNT] Positive Area Trigger"] = {
292358,
},
["Umarmung von Akunda"] = {
292359,
292474,
},
["Umarmung von Bwonsamdi"] = {
292360,
292380,
},
["Umarmung von Pa'ku"] = {
292361,
292463,
},
["Umarmung von Gonk"] = {
292362,
},
["Umarmung von Kimbul"] = {
292363,
292473,
},
["Umarmung von Krag'wa"] = {
292364,
292486,
},
["Alptraum versiegeln"] = {
292365,
},
["Battle Ring Gang Defeated Credit"] = {
292369,
},
["~Forcecast Defeated Knockback"] = {
292370,
292498,
292505,
},
["Pascal-K1N6s patentierte Gizmo-Matik"] = {
292372,
},
["[DNT] Grant Energy, Summon Critter"] = {
292376,
},
["[DNT] Negative Area Trigger"] = {
292377,
},
["[DNT] Pretty Plant"] = {
292381,
},
["Aus Szenario entfernen"] = {
292382,
306688,
315326,
346586,
},
["[DNT] Credit - Mission Completed"] = {
292390,
},
["[DNT] Upside-Down Web"] = {
292397,
},
["[DNT] Upside-Down Bang"] = {
292398,
},
["[DNT] Upside-Down Turn In"] = {
292399,
},
["[DNT] Upside-Down Incomplete"] = {
292400,
},
["Im Szenario"] = {
292401,
401255,
},
["[DNT] Bang Keys"] = {
292403,
},
["Kill Credit: Waygate Activated"] = {
292405,
},
["Ankoanischer Wellenrochen"] = {
292407,
},
["Felsblüte"] = {
292408,
},
["Schlangenkuss"] = {
292409,
},
["Königsrose"] = {
292410,
},
["[DNT] Summon Wicker Beast"] = {
292412,
292435,
},
["8.1.5 Brawler's Guild - Boss - Spymaster - Clue Spawn 1. Cast"] = {
292413,
},
["[DNT] Ping Doggo"] = {
292416,
292452,
292453,
292454,
292455,
},
["Azsharirochen"] = {
292419,
},
["[DNT] Area Trigger Aura"] = {
292420,
292430,
312900,
411778,
414049,
416558,
416813,
},
["[DNT] Enter Ping"] = {
292421,
},
["[DNT] Leave Ping"] = {
292422,
},
["Schlammwurz"] = {
292423,
},
["Seeblatt"] = {
292424,
},
["Gezeitenblume"] = {
292425,
},
["[DNT] Start Ping"] = {
292428,
},
["Zum Szenario hinzufügen"] = {
292429,
1286248,
},
["Anims: Run/Fly/Swim/Walk/Sprint -> Stand"] = {
292432,
},
["Szenariofehlschlag"] = {
292436,
},
["Kill Credit: Find a Recipe"] = {
292440,
},
["Blutwitterung"] = {
292441,
292442,
},
["Mit Schmierfett bedeckt"] = {
292443,
},
["Blue - Base"] = {
292447,
},
["Increment Jaina Flying Ship Stalkers [DNT]"] = {
292448,
},
["Rechtschaffene Inspiration"] = {
292460,
},
["Konstruktionsfenster: Bohrmaschinenquest"] = {
292464,
},
["Zaubererhut"] = {
292466,
342851,
},
["[DNT] Boat Stops"] = {
292471,
},
["Konstruktionsfenster: Rennstrecke"] = {
292476,
},
["Hat zur Rennstrecke beigetragen"] = {
292477,
},
["Ersatzteile beisteuern (25) - Rennstrecke"] = {
292478,
},
["Energiezelle beisteuern (1) - Rennstrecke"] = {
292479,
},
["Aufgeladenen Schrotthund beschwören"] = {
292480,
294016,
},
["Construction - Gears Visual - Charging Station"] = {
292484,
},
["Kill Credit and Clone Events"] = {
292487,
293975,
},
["AOE Kill Credit: Racetrack Generator"] = {
292488,
},
["Umarmung der Loa"] = {
292492,
292751,
292752,
296451,
},
["Leap to Target - UNUIUSED"] = {
292500,
},
["Kistenverteidigungsring"] = {
292502,
},
["Crate Defense Attacker Ping"] = {
292503,
},
["Kistenverteidigungsringzuflucht"] = {
292504,
},
["Reinigungsmittel"] = {
292507,
},
["Quest Ping [DNT]"] = {
292508,
},
["8.0 Carry Goblin Battery"] = {
292509,
},
["Raketenchef beschwören"] = {
292511,
292512,
},
["Mechagon - Weaponbuilder Minigame Tracking Aura"] = {
292513,
},
["Trigger Remove Batteries"] = {
292514,
},
["Trigger Remove Explosives"] = {
292515,
},
["Trigger Remove Cogs and Springs"] = {
292516,
},
["Trigger Remove Volatile Liquid"] = {
292517,
},
["Remove a Stack of Mechagon- Weaponbuilder Minigame Tracking Aura"] = {
292518,
},
["Trigger Cogs and Springs Visual"] = {
292519,
},
["Federn und Zahnräder werfen"] = {
292520,
},
["Trigger Explosives Visual"] = {
292521,
},
["Trigger Batteries Visual"] = {
292522,
},
["Trigger Volatile Liquid Visual"] = {
292523,
},
["Batterien werfen"] = {
292524,
},
["Flüchtige Flüssigkeit werfen"] = {
292525,
},
["Weapon Table Visual 1"] = {
292527,
},
["Weapon Table Visual 2"] = {
292528,
},
["Weapon Table Visual 3"] = {
292529,
},
["Mechagon - Weaponbuilder Minigame Skaggit - Comment Aura"] = {
292530,
},
["Benötigt Zutat C"] = {
292531,
},
["Benötigt Zutat B"] = {
292532,
},
["Benötigt Zutat A"] = {
292533,
},
["Benötigt Zutat D"] = {
292534,
},
["Start Conversation: Zandalari Start Accept"] = {
292535,
},
["Tradition von Gnomeregan"] = {
292536,
296926,
},
["Correspondence Collected Credit"] = {
292537,
292564,
},
["Mount Construction Tracking Quest 1"] = {
292538,
300599,
},
["Alliance Intro (DNT)"] = {
292539,
292798,
292831,
},
["[DNT] Elemental Channel Wind"] = {
292540,
},
["[DNT] Elemental Channel Log Carry"] = {
292541,
},
["Orcmaske"] = {
292543,
},
["Laterne des Wanderfests"] = {
292544,
},
["[DNT] Carry Metal Bars"] = {
292545,
},
["[DNT] Throw Barrel"] = {
292547,
300991,
},
["[DNT] Picked Anduin's Wrath"] = {
292550,
},
["[DNT] Picked Dawnsailor"] = {
292551,
},
["[DNT] Picked Tiffin's Melody"] = {
292552,
},
["[DNT] Picked The Lionheart"] = {
292553,
},
["Weiter an Arthur"] = {
292559,
292561,
292583,
},
["Schmettergriff"] = {
292563,
292565,
292566,
292570,
292571,
292572,
301141,
},
["Ein tragisches Klagen"] = {
292574,
},
["Eine andere Perspektive"] = {
292577,
},
["Lagerfeuer in der Nähe"] = {
292579,
},
["Aufgeladene Partikel"] = {
292585,
},
["Cosmetic Energized"] = {
292588,
},
["Cosmetic Hologram Energized"] = {
292591,
},
["Eisenhülle"] = {
292592,
},
["Gestohlene Energie"] = {
292597,
292605,
},
["[DNT] Name Ship Convo"] = {
292602,
},
["Ping Tess"] = {
292603,
296498,
296500,
296501,
296505,
},
["Wahnsinn: Ertrinken"] = {
292612,
},
["Währung beisteuern (20) - Bohrmaschineneinweisung"] = {
292614,
},
["[DNT] Placeholder RTC"] = {
292615,
292616,
298475,
321981,
372733,
},
["On Second Quest Backup"] = {
292617,
},
["Währung beisteuern (1) - Bohrmaschineneinweisung"] = {
292618,
},
["Reform FX"] = {
292619,
},
["Bohrmaschine abgeschlossen"] = {
292620,
},
["Verbündetes Volk: Kul Tiraner"] = {
292621,
},
["Play RTC: [HIR] Hati's Rebirth Credit"] = {
292622,
},
["Play RTC: [HIR] Hati's Rebirth"] = {
292623,
},
["Alarian beschwören"] = {
292631,
292632,
},
["Ping Alarian"] = {
292634,
},
["Blitzgeschosse"] = {
292637,
292638,
},
["Hati neu formen"] = {
292639,
292660,
},
["Geisttransformation von Hati"] = {
292642,
},
["Spezialisierung erzwingen"] = {
292644,
},
["BM Spec Confirmation Dialogue"] = {
292645,
},
["Sturmnimbus"] = {
292648,
295157,
295812,
},
["Sicherung für Hatis Zähmung"] = {
292651,
},
["Nimbusregen"] = {
292652,
},
["Destroy Items (DNT)"] = {
292656,
},
["Formen"] = {
292661,
359199,
412321,
441849,
444278,
},
["Leaky Gunpowder Barrel (DNT)"] = {
292662,
292674,
},
["Geformt"] = {
292665,
},
["Wahnsinn: Ungeschützt"] = {
292667,
},
["Rickets Speziallieferung"] = {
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
["Währung beisteuern (75) - Bohrmaschineneinweisung"] = {
292676,
},
["Schlägel der donnernden Häute"] = {
292677,
292686,
293076,
},
["Cancel Leaky Gunpowder Barrel (DNT)"] = {
292678,
},
["Delormi Teleport Cosmetic 01"] = {
292679,
},
["Delormi Teleport Cosmetic - Spawn Point"] = {
292680,
},
["Geistige Gesundheit verloren"] = {
292681,
},
["Delormi Teleport Cosmetic 02"] = {
292682,
},
["Delormi - Shadowy Ghost Visual 01 (DNT)"] = {
292683,
},
["Delormi - Shadowy Ghost Visual 02 (DNT)"] = {
292684,
},
["Delormi - Shadowy Ghost Visual 03 (DNT)"] = {
292685,
},
["Delormi - Shadowy Ghost Visual 04 (DNT)"] = {
292687,
},
["Quest vorantreiben"] = {
292688,
},
["Nullifikationsfeld"] = {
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
["Mikrobotabschirmer beschwören"] = {
292694,
292697,
},
["Summon Microbot Shielder - Aura - Cancel"] = {
292696,
},
["Klinge des Furors"] = {
292705,
},
["Blue - V1"] = {
292706,
},
["Blue - V2"] = {
292707,
},
["Blue - V3"] = {
292708,
},
["Two Handed Mace Abilities (DNT)"] = {
292709,
},
["Energiesperrfeuer"] = {
292713,
368076,
368077,
368243,
},
["Druidische Ermittlung"] = {
292715,
292940,
},
["Gelb - Basis"] = {
292723,
},
["Gelb - V1"] = {
292724,
},
["Gelb - V2"] = {
292725,
},
["Gelb - V3"] = {
292726,
},
["Rot - Basis"] = {
292727,
},
["Rot - V1"] = {
292728,
},
["Rot - V2"] = {
292729,
},
["Rot - V3"] = {
292730,
},
["Essenz von Titanenblitz"] = {
292731,
},
["Essenz von Hati beschwören"] = {
292732,
292762,
292787,
292789,
292791,
292793,
},
["Delormi Right Herself (DNT)"] = {
292735,
},
["[DNT] Brewing Storm"] = {
292737,
292738,
292739,
},
["S.C.H.W.E.R.E.R.M.O.D.U.S."] = {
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
["Maintained Summon Guardian - Delormi (DNT)"] = {
292743,
},
["Summon Guardian - Delormi (DNT)"] = {
292749,
},
["Zweihandstreitkolben erhalten"] = {
292753,
},
["Hati entlassen"] = {
292754,
},
["Jagdgewehr erhalten"] = {
292755,
},
["Haustierkampfdungeon: Stratholme"] = {
292759,
302082,
},
["Essenz von Adlerblick"] = {
292761,
},
["Delormi Close Portal (DNT)"] = {
292765,
},
["A Stitch in Time - Delormi Mend Rift (DNT)"] = {
292766,
},
["Ein Stich zur rechten Zeit - Delormis Synchronfaden"] = {
292767,
},
["Create Delormi's Thread - (DNT)"] = {
292768,
},
["A Stitch in Time - Delormi's Synchronous Thread - Effect (DNT)"] = {
292770,
},
["Essenz des Donners des Elekks"] = {
292786,
},
["Essenz der Eberschusskanone"] = {
292788,
},
["Essenz des Schlangenzahns"] = {
292790,
},
["Essenz von Hatis Opfer"] = {
292792,
},
["Krabbenerweckung"] = {
292795,
},
["Delormi Cast Teleport Spell (DNT)"] = {
292796,
},
["Teleport to Caverns of Time - Cosmetic"] = {
292797,
},
["Movement Tutorial Delay"] = {
292799,
},
["TUTORIAL (DNT)"] = {
292802,
292803,
299429,
},
["Andere Spieler verbergen"] = {
292804,
447535,
1323026,
1323028,
1328516,
},
["Cancel Skull Aura"] = {
292807,
},
["Der Mecherschaffer"] = {
292808,
},
["Timer zurücksetzen"] = {
292809,
},
["Krabbenwanderung"] = {
292811,
},
["Cleanup Migration"] = {
292812,
},
["Sarah's Test 9.0 Missile"] = {
292813,
},
["Delormi - Cosmetic Aura (DNT)"] = {
292814,
},
["Fliegen mit Feders"] = {
292819,
292827,
},
["Time Rift Cast - Beam"] = {
292820,
},
["Geistige Verwirrung"] = {
292826,
1216901,
},
["End"] = {
292829,
293109,
},
["[DNT] Failsafe Rowboat"] = {
292830,
},
["[DNT] Rowboat Failsafe"] = {
292832,
292833,
},
["Portal Effect: Fate's End"] = {
292834,
},
["Teleport: Stock A"] = {
292835,
298271,
},
["Teleport: Stock B"] = {
292836,
},
["Teleport: Stock C"] = {
292837,
},
["Teleport: Stock D"] = {
292838,
},
["Teleport: Stock E"] = {
292839,
},
["Teleport: Stock F"] = {
292840,
},
["Teleport: Bossstock A"] = {
292842,
},
["Teleport: Bossstock B"] = {
292843,
},
["[DNT] Ship Blessing"] = {
292845,
},
["Seam Stress - Delormi Freed (DNT)"] = {
292851,
},
["Hilfe!"] = {
292853,
292854,
},
["Reprogramming Complete Credit"] = {
292855,
},
["Reprogramming Step Credit"] = {
292856,
},
["Seam Stress - Trigger Portal Rift"] = {
292861,
},
["Reißende Naht - Zauber aufgeben"] = {
292862,
},
["[DNT] Phasing Dummy Aura"] = {
292864,
},
["Neri beschwören"] = {
292865,
301804,
301805,
},
["Chronoschild"] = {
292868,
},
["Home Sweet Home Ping"] = {
292869,
},
["Endlose Verwandlung"] = {
292871,
},
["Neri Ping"] = {
292872,
},
["Schleimangriff"] = {
292873,
1241223,
},
["Schleim: Ziel suchen"] = {
292874,
},
["Schleim: Passiv"] = {
292876,
},
["Blaue Schnecke beschwören"] = {
292877,
},
["Return to Main"] = {
292879,
},
["Debugging Complete"] = {
292881,
},
["Debugging Feathers"] = {
292882,
},
["Walhaibiss"] = {
292883,
},
["Ausrüsten"] = {
292885,
315271,
1288454,
},
["Erwarte Eingabe"] = {
292886,
},
["Hungrigen Schleim beschwören"] = {
292887,
},
["Deltaspule ziehen"] = {
292905,
},
["NRG-100"] = {
292906,
},
["Verderbter Eissplitter"] = {
292907,
},
["Leerenkalte Berührung"] = {
292908,
},
["Systemüberladung!"] = {
292915,
474437,
},
["Fehler 37"] = {
292916,
},
["\"Beliebig\"-Taste drücken"] = {
292917,
294076,
},
["Deltaspule verbinden"] = {
292918,
},
["Zwischenspeicher leeren"] = {
292919,
},
["System neu starten"] = {
292920,
},
["Ewige Qualen"] = {
292926,
295777,
318449,
318450,
318451,
318464,
350075,
355790,
358962,
},
["Cosmetic Spirit Hold"] = {
292928,
},
["[DNT] Teleport: Stranglethorn Vale"] = {
292929,
},
["Visuell"] = {
292930,
306443,
306939,
306950,
306951,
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
1267005,
1268702,
1268715,
1268717,
1268720,
1268721,
1268723,
1268724,
1268726,
1268728,
1268732,
1268734,
1268736,
1268737,
1268738,
1268739,
1268743,
1268745,
1268746,
1268748,
1268751,
1268753,
1268754,
1268757,
1268758,
1268761,
1268762,
1268763,
1268765,
1268767,
1268768,
1268931,
1268934,
1268935,
1268937,
1268938,
1268940,
1268942,
1268943,
1268944,
1268945,
1285032,
1285155,
1291778,
1294468,
1294475,
1300789,
},
["[DNT] Teleport: Un'goro"] = {
292933,
},
["[DNT] Kill Credit: Follow the Spirit"] = {
292934,
},
["Delormi - Teleport Player Home (DNT)"] = {
292936,
},
["Schattenfrostboden"] = {
292939,
},
["Cosmetic Spirit Hold - Giant"] = {
292941,
},
["Synchronfaden"] = {
292946,
},
["Rezept: Synchronfaden"] = {
292948,
},
["Cosmetic - Channel Arcane"] = {
292949,
397427,
},
["Chris Test Repair"] = {
292951,
},
["[DNT] Teleport: Val'sharah"] = {
292953,
},
["Kaninchentrugbild"] = {
292954,
},
["[DNT] Teleport: Zuldazar"] = {
292955,
},
["Feuerwerkstrugbild"] = {
292956,
},
["Kill Credit - Drum of the Maelstrom"] = {
292959,
},
["[DNT] Flag Tracking Quest"] = {
292967,
302859,
302863,
308236,
327078,
327079,
344139,
344141,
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
["Re-Energized OLD DELETE"] = {
292969,
},
["Kochendes Wasser"] = {
292970,
},
["Üble Manifestation - Erscheinen"] = {
292973,
},
["Hysteria Exclusion Aura"] = {
292976,
},
["Raumspülung"] = {
292978,
},
["Machtzähler"] = {
292979,
325852,
331565,
},
["Jünger von N'Zoth"] = {
292981,
292982,
307234,
307235,
},
["[DNT] Feed Direhorn"] = {
292983,
292988,
295503,
295598,
},
["Feders' Taxi"] = {
292984,
},
["[DNT] Add 250 Rep"] = {
292986,
},
["[DNT] Add 500 Rep"] = {
292987,
},
["Urvölker erschaffen"] = {
292989,
},
["[DNT] Intro Complete"] = {
292992,
},
["Dungardkodex erschaffen"] = {
292995,
},
["Unerträgliche Eruption"] = {
292996,
294957,
294963,
295076,
295079,
295414,
295416,
302145,
316307,
316308,
},
["Neri rufen"] = {
292997,
292998,
292999,
295268,
295269,
305307,
306847,
},
["Level 1 Aura"] = {
293002,
293533,
},
["Level 2 Aura"] = {
293003,
293538,
},
["Level 3 Aura"] = {
293004,
293539,
},
["Level 4 Aura"] = {
293005,
293540,
},
["Level 5 Aura"] = {
293006,
293541,
},
["Die Nase am Boden"] = {
293009,
},
["Tap List: Force Cast Aura"] = {
293010,
341835,
351514,
352905,
360924,
},
["I Can Drain This Scraphound [DNT]"] = {
293011,
},
["Portal: Botschaft von Sturmwind"] = {
293013,
1242136,
},
["Arsenaltruhe"] = {
293018,
},
["Azeroths unsterbliches Geschenk"] = {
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
["Flammenherzensessenz"] = {
293020,
},
["Vim herbeirufen"] = {
293021,
293213,
293243,
},
["Poen rufen"] = {
293022,
293212,
293234,
},
["Freund wählen"] = {
293023,
},
["Obleronausdauer"] = {
293025,
298370,
298383,
303846,
308205,
347943,
352100,
},
["Obleronausdauer x2"] = {
293026,
},
["Obleronausdauer x3"] = {
293027,
},
["Unnachgiebiger Schutz"] = {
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
["Unterdrückungsimpuls"] = {
293031,
296203,
300009,
300010,
},
["Invokation der Lebensbinderin"] = {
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
["Urteil von Mechagon"] = {
293033,
301013,
301014,
301017,
301018,
301019,
301057,
301074,
},
["Schleimsog"] = {
293034,
293497,
},
["Ziel essen"] = {
293035,
},
["NRG-100 - Teslaspule"] = {
293038,
},
["Schnecke verschlungen"] = {
293040,
},
["Dragon Flying (DNT)"] = {
293043,
},
["Zerbrochener Stock"] = {
293045,
},
["Shrines - Fixed Cosmetic Transition"] = {
293046,
},
["[DNT] Hatchling Growth Bar"] = {
293047,
},
["Spieler Bälge geben"] = {
293049,
},
["Verängstigtes Eichhörnchen"] = {
293051,
},
["Wildes Schlagen"] = {
293052,
},
["Rasierrücken"] = {
293053,
314698,
314727,
316679,
316680,
374619,
},
["Entdeckungsalgorithmus"] = {
293056,
294313,
},
["[DNT] Kill Credit: Play"] = {
293059,
},
["Swap Auras on Corpse"] = {
293060,
352912,
},
["Bröckelnde Mauern"] = {
293063,
293064,
293065,
},
["Muster: Schlägel der donnernden Häute"] = {
293067,
},
["Energiezelle geladen"] = {
293070,
},
["Verdächtiger Pfotenabdruck"] = {
293071,
368125,
},
["Hilfsbereite NSCs"] = {
293077,
},
["QUIETSCH!"] = {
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
["Greifen reiten"] = {
293087,
293092,
298495,
298497,
326307,
373563,
421770,
},
["Reitet Aviash"] = {
293096,
},
["An Rennen teilnehmen"] = {
293103,
293324,
293374,
293375,
293376,
293377,
293378,
293379,
},
["Mehr Fahrzeuge"] = {
293114,
293182,
293183,
293185,
},
["Build-a-pet - Summon unit 1"] = {
293120,
},
["Racetrack: Console 1 - Ride Aura"] = {
293122,
},
["Racetrack: Console 1 - Reverse Cast Ride Aura"] = {
293124,
},
["Trommel der Urmacht"] = {
293135,
},
["Subroutine: Übertaktung"] = {
293136,
},
["Übertaktet"] = {
293142,
},
["Tonk der Tyrann"] = {
293150,
},
["Remove Aura-Learn Special Recipes - Make Some Noise (DNT)"] = {
293161,
},
["Racetrack: Summoned Vehicle - Reverse Cast Ride Aura"] = {
293162,
},
["Racetrack: Vehicle - Ride Aura"] = {
293163,
},
["Fischsauger"] = {
293171,
293172,
293178,
293303,
293547,
293556,
293773,
},
["Arsenalaufwertungen entfernen"] = {
293188,
},
["Start Tracing"] = {
293224,
},
["Augenstrahl 2.0"] = {
293227,
293230,
293335,
293371,
},
["Exit Vehicle (Ping Summons)"] = {
293228,
},
["Fahrzeug verlassen (Konsole 1 - Teleport)"] = {
293235,
},
["Fahrzeug verlassen (Konsole 1 - Weltstatus zurücksetzen)"] = {
293236,
},
["Elritzentank beschwören"] = {
293249,
},
["Eine Schildkröte hat es ins Wasser geschafft"] = {
293252,
},
["Elritzensortierungsrohr"] = {
293260,
},
["Player Proxy (Konsole 1)"] = {
293265,
343957,
},
["Sturmessenz"] = {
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
["Fahrzeugauswahl aktiv"] = {
293318,
},
["Player Proxy (Konsole 2)"] = {
293327,
},
["Player Proxy (Konsole 3)"] = {
293328,
},
["Player Proxy (Konsole 4)"] = {
293329,
},
["Player Proxy (Konsole 5)"] = {
293330,
},
["Player Proxy (Konsole 6)"] = {
293333,
},
["Player Proxy (Konsole 7)"] = {
293334,
},
["Player Proxy (Konsole 8)"] = {
293336,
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
["Racetrack: Console 2 - Reverse Cast Ride Aura"] = {
293345,
},
["Racetrack: Console 3 - Reverse Cast Ride Aura"] = {
293346,
},
["Racetrack: Console 4 - Reverse Cast Ride Aura"] = {
293347,
},
["Racetrack: Console 5 - Reverse Cast Ride Aura"] = {
293348,
},
["Racetrack: Console 6 - Reverse Cast Ride Aura"] = {
293349,
},
["Racetrack: Console 7 - Reverse Cast Ride Aura"] = {
293350,
},
["Racetrack: Console 8 - Reverse Cast Ride Aura"] = {
293351,
},
["Fahrzeug verlassen (Konsole 2 - Teleport)"] = {
293353,
},
["Fahrzeug verlassen (Konsole 3 - Teleport)"] = {
293355,
},
["Fahrzeug verlassen (Konsole 4 - Teleport)"] = {
293356,
},
["Fahrzeug verlassen (Konsole 5 - Teleport)"] = {
293357,
},
["Fahrzeug verlassen (Konsole 6 - Teleport)"] = {
293358,
},
["Fahrzeug verlassen (Konsole 7 - Teleport)"] = {
293359,
},
["Fahrzeug verlassen (Konsole 8 - Teleport)"] = {
293360,
},
["Fahrzeug verlassen (Konsole 2 - Weltstatus zurücksetzen)"] = {
293363,
},
["Fahrzeug verlassen (Konsole 3 - Weltstatus zurücksetzen)"] = {
293364,
},
["Fahrzeug verlassen (Konsole 4 - Weltstatus zurücksetzen)"] = {
293365,
},
["Fahrzeug verlassen (Konsole 5 - Weltstatus zurücksetzen)"] = {
293367,
},
["Fahrzeug verlassen (Konsole 6 - Weltstatus zurücksetzen)"] = {
293368,
},
["Fahrzeug verlassen (Konsole 7 - Weltstatus zurücksetzen)"] = {
293369,
},
["Fahrzeug verlassen (Konsole 8 - Weltstatus zurücksetzen)"] = {
293370,
},
["Rennen beenden (Weltstatus)"] = {
293388,
},
["Prismatische Hypnose"] = {
293404,
},
["Stufe 1"] = {
293406,
430319,
448921,
461219,
1260938,
1260939,
1260940,
1286722,
},
["Stufe 2"] = {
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
["Stufe 3"] = {
293408,
430320,
448923,
461221,
1260946,
1260947,
1260948,
1286967,
},
["Stufe 4"] = {
293409,
430321,
448925,
457771,
1260950,
1260951,
1260952,
1287584,
},
["Stufe 5"] = {
293410,
430322,
448926,
1260954,
1260955,
1287585,
},
["Cancel Level Selection Auras"] = {
293411,
},
["Teslaspule 1 Blau - Bereich"] = {
293415,
},
["Ladung 1"] = {
293417,
},
["A Savage Path Through Time: On Aura Removed Start Quest"] = {
293440,
},
["Ozeanessenz"] = {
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
["Teslaspule 2 - Bereich"] = {
293457,
},
["Ladung 2"] = {
293460,
},
["Teslaspule 3 - Bereich"] = {
293466,
},
["Ladung 3"] = {
293471,
},
["Teslaspule 4 - Bereich"] = {
293476,
},
["Racetrack: Finish (Area Trigger)"] = {
293481,
},
["Raketengetriebener Teufelsrausch"] = {
293482,
293595,
},
["Rennstrecke: Beenden (Ergebnisse prüfen)"] = {
293484,
},
["Betäubt!"] = {
293485,
316298,
316326,
},
["Rennstrecke: Beenden (1. Platz)"] = {
293486,
},
["Zyklotronischer Beschuss"] = {
293491,
},
["Erstarkter Fanatismus"] = {
293503,
},
["Stufe 6"] = {
293508,
430323,
448927,
1260957,
1260958,
},
["Alptraummanifestationen"] = {
293509,
293517,
293701,
303585,
303609,
303610,
303612,
},
["Fischgestank"] = {
293511,
},
["Harmonischer Dematerialisierer"] = {
293512,
306393,
312058,
},
["Rennstrecke: Beenden (2. Platz)"] = {
293515,
},
["Rennstrecke: Beenden (3. Platz)"] = {
293518,
},
["Rennstrecke: Beenden (4. Platz)"] = {
293520,
},
["Rennstrecke: Beenden (5. Platz)"] = {
293521,
},
["Rennstrecke: Beenden (6. Platz)"] = {
293522,
},
["Rennstrecke: Beenden (7. Platz)"] = {
293523,
},
["Rennstrecke: Beenden (8. Platz)"] = {
293524,
},
["Zersplitterter Rubin"] = {
293527,
},
["Geschwindigkeit der Katze"] = {
293529,
},
["Alle Rennfahrzeuge verschwinden lassen"] = {
293530,
},
["Friend Aura"] = {
293532,
},
["Saugrohrfang"] = {
293537,
},
["Aufladung von Eldoraso"] = {
293548,
},
["Tortollan Young - Hello"] = {
293552,
},
["Tonkansturm"] = {
293574,
},
["Zwiesprache mit Elune"] = {
293603,
},
["Funken des Titanen"] = {
293613,
},
["Essenz der Wut"] = {
293614,
293615,
},
["Automatische Sauerstoffversorgung"] = {
293620,
},
["Köder platzieren"] = {
293637,
444903,
1221334,
1228291,
},
["Silas' Transportstein"] = {
293642,
},
["Instabile Resonanz: Sturm"] = {
293661,
},
["Instabile Resonanz: Ozean"] = {
293662,
},
["Instabile Resonanz: Leere"] = {
293663,
},
["Neurale Autonomie"] = {
293664,
},
["Jagender Funke"] = {
293666,
293830,
293835,
293839,
293841,
},
["Oculus verschwinden lassen"] = {
293668,
},
["Verdammnisplattenexplosion"] = {
293669,
},
["Kettenklinge"] = {
293670,
},
["Fischfinderbrille"] = {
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
["Teleport nach Atal'gral"] = {
293674,
},
["Teleport zum Schiffbrüchigenlager"] = {
293675,
},
["Teleport nach Xibala - Allianz"] = {
293676,
},
["Teleport zum Sucheraußenposten"] = {
293678,
},
["Teleport zum Schuppenhandelsposten"] = {
293679,
},
["Kettensägengleven"] = {
293680,
},
["Teleport zu Nesingwarys Posten"] = {
293681,
},
["Teleport zum Garten der Loa"] = {
293682,
},
["Teleport zur Insel der Klauen"] = {
293684,
},
["Teleport zum Tempel des Propheten"] = {
293686,
},
["Teleport zum Großen Siegel"] = {
293687,
},
["Teleport zum Mugambala"] = {
293688,
},
["Teleport zum Kriegsbestienkral"] = {
293689,
},
["Teleport nach Xibala - Horde"] = {
293690,
},
["Teleport nach Zeb'ahari"] = {
293693,
},
["Kettensägengleven wegstecken"] = {
293706,
},
["Remove Gem Test"] = {
293707,
},
["Zwischer der Unaufhaltbare"] = {
293711,
},
["Laufschritt"] = {
293712,
},
["Fisch greifen"] = {
293714,
293771,
300924,
345056,
391129,
1295441,
1310280,
1310292,
},
["Interner Generator"] = {
293717,
293718,
},
["Gehindert"] = {
293721,
},
["Schleimphage: Fütterungszähler"] = {
293775,
},
["Anodized Coilbearer Visual"] = {
293782,
304275,
},
["Ping for Collection"] = {
293783,
},
["[DNT] Turn Statue"] = {
293786,
},
["Mod Scale -15%"] = {
293787,
},
["Achterbahngeräusche - Langsam"] = {
293788,
},
["Achterbahngeräusche - Mittel"] = {
293789,
},
["Achterbahngeräusche - Schnell"] = {
293790,
},
["Achterbahngeräusche - Sehr schnell"] = {
293791,
},
["Achterbahngeräusche - Auffahren"] = {
293792,
},
["Achterbahngeräusche - Bremsen (Einmal)"] = {
293793,
},
["Achterbahngeräusche - Anfahren (Einmal)"] = {
293794,
},
["Silas' Phiole der steten Genesung"] = {
293795,
},
["Dunkle Verderbnis"] = {
293796,
293924,
295155,
300709,
307516,
},
["Achterbahngeräusche - Alle ausblenden"] = {
293797,
},
["Teleport zur Siegesfeste"] = {
293799,
},
["Teleport zu Rotfelds Wacht"] = {
293800,
},
["Glyphe der Dalaranbrillanz"] = {
293801,
},
["Teleport zu den Ruinen von Zul'jan"] = {
293802,
},
["Teleport zu den Ruinen von Zo'bal"] = {
293803,
},
["Teleport zum Trübsumpf"] = {
293804,
},
["Cancel Theramore Time Travelling [DNT]"] = {
293806,
},
["Wird Zeuge der Zerstörung von Theramore."] = {
293807,
},
["Essenzexplosion"] = {
293808,
293923,
359565,
359618,
361519,
369297,
369299,
392268,
396187,
417402,
430835,
},
["Teleport zur Totholzbucht"] = {
293811,
},
["Teleport zum Sanktum der Ergebenen"] = {
293812,
},
["Teleport zum Glutsandaußenposten"] = {
293813,
},
["Teleport zum Trümmersteinhafen"] = {
293815,
},
["Teleport zu Vorriks Zuflucht"] = {
293816,
},
["Teleport zur Tortakazuflucht"] = {
293817,
},
["Teleport zum Vulperaversteck"] = {
293818,
},
["Teleport zum Tempel von Akunda"] = {
293820,
},
["Teleport nach Jederhafen"] = {
293821,
},
["Achterbahngeräusche - Steile Abfahrt (Einmal)"] = {
293823,
},
["Gnomebot Coil Visual"] = {
293824,
},
["Overengineered Coilbot Visual"] = {
293825,
},
["Cancel Viewing Destruction [DNT]"] = {
293826,
398926,
},
["Gigafizz"] = {
293827,
},
["Schleimphage einmal gefüttert"] = {
293828,
},
["Toa Spell Ping"] = {
293829,
},
["Double Vision Aura"] = {
293831,
294990,
294991,
},
["Lightning Orb Visual"] = {
293832,
},
["Bogenblitzschild"] = {
293833,
},
["Stätte des Sturms"] = {
293834,
293855,
},
["Stätte des Ozeans"] = {
293836,
293857,
},
["Stätte der Leere"] = {
293837,
293860,
},
["Teleport zum Außenposten Krazzelfrazz"] = {
293842,
},
["Teleport zur Schlammfischerbucht"] = {
293843,
},
["Teleport zur Flinkwindstation"] = {
293844,
},
["Teleport zum Abgeholzten Ufer"] = {
293845,
},
["Teleport zur Galgenschäre"] = {
293846,
},
["Teleport zum Händlerlager"] = {
293847,
},
["Teleport zum Fallhafen"] = {
293848,
},
["Teleport zu Aroms Wehr"] = {
293849,
},
["Teleport zum Falkenforst"] = {
293850,
},
["Roller Coaster Sound - Dummy"] = {
293851,
},
["Antipersoneneichhörnchen aktivieren"] = {
293854,
},
["Teleport zur Wachmannshöhe"] = {
293856,
},
["Antipersoneneichhörnchen"] = {
293861,
},
["Immer größer!"] = {
293862,
},
["Leaving Spell Ping"] = {
293863,
},
["Zwiesprache mit der Erdenmutter"] = {
293864,
},
["Verdammnisplatte"] = {
293867,
},
["Mikrobotverstärker beschwören"] = {
293868,
293869,
},
["Teleport nach Bronhavn"] = {
293870,
},
["Summon Microbot Enhancer - Aura - Cancel"] = {
293871,
},
["Teleport zur Schiffbruchhöhe"] = {
293872,
},
["Teleport nach Haderfurt"] = {
293873,
},
["Verstärkungsfeld"] = {
293874,
293886,
},
["Teleport zu Kenningers Jagdhütte"] = {
293875,
},
["Teleport zum Anwesen der Norwinsens"] = {
293876,
},
["Teleport zum Sturmtaklerposten"] = {
293877,
},
["Teleport nach Raubhafen"] = {
293878,
},
["Teleport zur Steinfaustwache"] = {
293879,
},
["Teleport zum Baumfallaußenposten"] = {
293880,
},
["Teleport zum Handelswindmarkt"] = {
293881,
},
["Teleport zur Wachkuppe"] = {
293882,
},
["Teleport zum Schmelzenden Gletscher"] = {
293883,
},
["Teleport zum Wolfsbau"] = {
293885,
},
["Beschlagnahmt"] = {
293892,
},
["Achterbahngeräusche - Abfahrt"] = {
293897,
},
["Slime Cosmetic"] = {
293898,
},
["Clear EdgeGlow"] = {
293901,
},
["Schwert und Schild übernehmen"] = {
293902,
},
["Sword and Shield Abilities (DNT)"] = {
293903,
},
["Teleport zur Steinhauerwacht"] = {
293904,
},
["Teleport zur Kuppensteigweide"] = {
293905,
},
["Teleport zur Eisenbrecherwarte"] = {
293906,
},
["Teleport zur Windfallhöhle"] = {
293907,
},
["Teleport zur Reißzahnfeste"] = {
293908,
},
["Teleport zur Terrorhauerhöhle"] = {
293909,
},
["Teleport zur Sucherwarte"] = {
293910,
},
["Teleport zu Fort Daelin"] = {
293912,
},
["Teleport nach Mühlsteinweiler"] = {
293913,
293918,
},
["Teleport zur Totenschwemme"] = {
293914,
},
["Teleport nach Brennadam"] = {
293915,
},
["Teleport zur Metbrauerei Mildenhall"] = {
293916,
},
["Teleport zum Gezeitenkreuz"] = {
293917,
},
["Energieleck"] = {
293921,
1219227,
1228079,
},
["Der Schrottkönig"] = {
293922,
},
["[DNT] Auto-Complete"] = {
293927,
},
["Übertakten"] = {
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
["Inanis Spell Ping"] = {
293942,
},
["Kul Tiras: Intro überspringen"] = {
293943,
},
["Silas' Trank des Wohlstands"] = {
293945,
293946,
},
["Im Arsenal"] = {
293950,
},
["Leerenschinden"] = {
293954,
350159,
451435,
},
["Schattenwurzeln"] = {
293955,
},
["Schlundstein"] = {
293956,
294113,
294114,
},
["Erhöhte Vitalität"] = {
293958,
},
["Aufgeladenen Schrottbot beschwören"] = {
293972,
},
["Garrosh: Fahrzeug beschwören"] = {
293973,
},
["Base Choice (DNT)"] = {
293974,
},
["Geisterereignis - Gazelle"] = {
293976,
},
["Geisterereignis - Ebenenschreiter"] = {
293977,
},
["Geisterereignis - Sturzflieger"] = {
293983,
},
["Geisterereignis - Kodo"] = {
293984,
},
["Arkanmagie übernehmen"] = {
293987,
},
["Arcane Abilities (DNT)"] = {
293989,
},
["Rifle Abilities (DNT)"] = {
293993,
},
["Hochexplosive Rakete"] = {
293996,
303157,
},
["Spieluhr des Suchers"] = {
294001,
},
["Trommeln herstellen"] = {
294002,
},
["Lied des Suchers"] = {
294003,
296057,
},
["Einvernehmlicher Abschied"] = {
294004,
},
["Trogggasmaske"] = {
294006,
},
["Hochexplosive Raketen abfeuern"] = {
294015,
},
["Destabilisierte Vitalität"] = {
294017,
},
["Trogghelm 1"] = {
294019,
300624,
},
["Aufgeladenen Schädlingsbot beschwören (Minus)"] = {
294021,
},
["Aufgeladenen Schrottbot beschwören (Minus)"] = {
294023,
},
["Aufgeladenen Mikrobot beschwören (Minus)"] = {
294024,
},
["Mit Öl bedeckt"] = {
294025,
},
["Ölatem"] = {
294026,
},
["Gesundheit festlegen (zufällig 75%-100%)"] = {
294030,
},
["Funkenkopf"] = {
294033,
},
["Wütend!"] = {
294036,
351211,
351243,
472335,
},
["Wackelsprung"] = {
294037,
},
["Königlicher Schnappdrache"] = {
294038,
},
["Schnapprückenkrabbler"] = {
294039,
},
["Teleport zu Neltharions Hort (Szenario)"] = {
294040,
295056,
295069,
},
["Schwert und Schild entfernen"] = {
294045,
},
["Reset Player (DNT)"] = {
294046,
},
["Wächter beschwören: Ebenhorn"] = {
294048,
},
["Cosmetic - Stunned Breakable"] = {
294049,
},
["Cosmetic - Stunned Breakable (Lower Visual)"] = {
294050,
},
["Tonksplosion"] = {
294051,
},
["Toter Roboter"] = {
294054,
},
["Teleport aus dem Smaragdgrünen Traumpfad"] = {
294057,
},
["Hochexplosive Raketen"] = {
294058,
294098,
304319,
396183,
466314,
473436,
473438,
473440,
},
["Aufgeladenen Schrotthund beschwören (Minus)"] = {
294059,
},
["Geflüster von N'Zoth"] = {
294060,
300734,
300736,
321426,
},
["Flugpicken"] = {
294061,
294064,
294073,
},
["Aufgeladenen Schrottbot beschwören (Elite - Funkenkopf)"] = {
294062,
},
["Enchants - Weapon - Bow - LIA"] = {
294066,
},
["Carrot Daggers Visual Aura"] = {
294067,
},
["Teleport ins Schattenhochland"] = {
294068,
300131,
302182,
},
["Giftiger Karottenatem"] = {
294070,
},
["Magische Nahkampffähigkeiten übernehmen"] = {
294074,
},
["Magical Melee Abilities (DNT)"] = {
294075,
},
["Second Choice (DNT)"] = {
294077,
},
["Zwischenspeicher leeren!"] = {
294078,
},
["PvP Supply Drop Open - Horde Wins (Nazmir)"] = {
294079,
},
["System neu starten!"] = {
294080,
},
["PvP Supply Drop Open - Horde Wins (Stormsong)"] = {
294081,
},
["PvP Supply Drop Open - Horde Wins (Tiragarde)"] = {
294082,
},
["PvP Supply Drop Open - Horde Wins (Vol'dun)"] = {
294083,
},
["PvP Supply Drop Open - Horde Wins (Zuldazar)"] = {
294084,
},
["PvP Supply Drop Open - Alliance Wins (Nazmir)"] = {
294085,
},
["PvP Supply Drop Open - Alliance Wins (Stormsong)"] = {
294086,
},
["PvP Supply Drop Open - Alliance Wins (Tiragarde)"] = {
294087,
},
["PvP Supply Drop Open - Alliance Wins (Vol'dun)"] = {
294088,
},
["PvP Supply Drop Open - Alliance Wins (Zuldazar)"] = {
294089,
},
["Magische Nahkampffähigkeiten entfernen"] = {
294090,
},
["Gutes Augenmaß"] = {
294092,
},
["Paladin Abilities (DNT)"] = {
294093,
294149,
},
["Möhrengeschosse"] = {
294094,
294095,
294099,
294102,
},
["NRG-100 - Regelmäßiger Schaden"] = {
294097,
},
["Geschröpft"] = {
294100,
328897,
356372,
},
["[DNT] Communing with Jani Clean-up"] = {
294106,
},
["Metallkiefer"] = {
294107,
298894,
331548,
},
["Glevehr"] = {
294108,
},
["Schocksprung"] = {
294110,
294115,
},
["Stein der Elemente"] = {
294117,
},
["Visier der Erstgeborenen"] = {
294130,
},
["Rotes Team"] = {
294136,
295934,
295935,
},
["Obleronausrüstung"] = {
294138,
362182,
},
["Trommeln hergestellt"] = {
294139,
294344,
},
["Umarmung des Wahnsinns"] = {
294140,
294141,
295026,
},
["Urmacht: Flinkheit der Katze"] = {
294142,
},
["Mechanokatze X-995"] = {
294143,
},
["Paladinfähigkeiten übernehmen"] = {
294144,
},
["Third Choice (DNT)"] = {
294145,
},
["Paladinfähigkeiten entfernen"] = {
294146,
},
["Schraubbotkommentar"] = {
294147,
},
["Final Reset Player (DNT)"] = {
294150,
},
["Delay Self and Summons 1"] = {
294153,
},
["Urmacht: Wut der Bestie"] = {
294155,
},
["Überwältigende Leere"] = {
294157,
294158,
1223416,
1232957,
1242134,
1284468,
},
["Urmacht: Ausdauer der Schildkröte"] = {
294161,
},
["Enchant Test Aura"] = {
294163,
},
["Anims: Run/Fly/Swim -> Walk"] = {
294164,
},
["Verfluchte Kraft"] = {
294165,
355062,
358260,
},
["Portal in die Realität"] = {
294166,
},
["Urmacht"] = {
294168,
},
["Kritischer Schuss"] = {
294171,
336048,
355069,
},
["Meatball - Howl"] = {
294172,
},
["Bulliger Ansturm"] = {
294173,
295932,
295933,
468884,
468904,
468912,
468926,
468929,
},
["Aus der Leere erwachen"] = {
294176,
294191,
294196,
},
["Flammende Ablehnung"] = {
294180,
294227,
},
["Spark - Visual Only"] = {
294181,
382460,
403653,
},
["Hungrigen Schleim überprüfen"] = {
294182,
},
["Aktionsleistenplatz 01"] = {
294184,
},
["Kurzschließen"] = {
294185,
297127,
297128,
},
["Jury - Swear In"] = {
294186,
294487,
},
["Zwielichtteleport"] = {
294188,
},
["Aktionsleistenplatz 02"] = {
294189,
},
["Aktionsleistenplatz 03"] = {
294190,
},
["Zauberplatz 02 erlernen"] = {
294192,
295573,
},
["Laserpointer für Mechanokatzen"] = {
294193,
},
["Stabfähigkeiten"] = {
294194,
295658,
},
["Überspringender Stromschlag"] = {
294195,
1229510,
},
["Obsidianweltenbrecher"] = {
294197,
},
["Tarnendes Dampfventil"] = {
294198,
294201,
294212,
294215,
294267,
294270,
294272,
},
["Entgiftende Phiole"] = {
294202,
},
["Hydrierung"] = {
294203,
365873,
},
["Drachenheilung"] = {
294204,
294210,
300294,
363986,
376247,
},
["Farbfleck"] = {
294205,
295370,
},
["Klein Nefarian"] = {
294206,
},
["Klingeling"] = {
294211,
},
["Dummy Aura Spell"] = {
294217,
},
["Traum der Leere"] = {
294218,
},
["Energy Cell Drained [NOT USED]"] = {
294223,
},
["Stampfer des Tiegels"] = {
294226,
294232,
294657,
},
["Portal Cosmetic"] = {
294229,
},
["Dottie"] = {
294231,
},
["Batterieentladung prüfen"] = {
294233,
},
["Sicherheitsturm aktivieren"] = {
294235,
},
["Düstere Verflechtung"] = {
294236,
},
["Orange angemalt."] = {
294248,
},
["Blau angemalt"] = {
294249,
406953,
},
["Grün angemalt"] = {
294250,
318198,
406954,
},
["Gestohlene Teile geplündert"] = {
294251,
},
["Schockfleisch"] = {
294253,
},
["Aufgeladener Funkenstein"] = {
294254,
},
["Eisenrückenprotokoll"] = {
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
["Gummiball"] = {
294256,
294710,
294712,
295535,
295538,
},
["Voltstofffez"] = {
294257,
},
["Successful Remove Aura Visual [DNT]"] = {
294258,
294259,
294260,
294261,
296620,
},
["Rasende Geschwindigkeit"] = {
294264,
338395,
},
["Eisige Unterkühlung"] = {
294265,
296570,
300549,
},
["[DNT] Working"] = {
294268,
294269,
294528,
},
["Fußstampfer"] = {
294271,
},
["Schleimiger Seeschnegel"] = {
294274,
},
["Schleimiger Otter"] = {
294275,
},
["Schleimiger Oktopus"] = {
294276,
},
["Schleimiger Fangzahn"] = {
294277,
},
["Schleimiger Aal"] = {
294278,
},
["Schleimiger Dunkeljäger"] = {
294279,
},
["Schleimiger Einsiedlerkrebs"] = {
294280,
},
["Carry Crate (Gnome)"] = {
294281,
},
["Mampfkampf"] = {
294283,
294284,
294286,
},
["Geschworene - Reaktion"] = {
294285,
},
["[DNT] Suntouched"] = {
294287,
},
["Klauensturm"] = {
294288,
294289,
},
["Müll verarbeiten"] = {
294290,
294291,
1213148,
1213149,
},
["Vitalität erhalten"] = {
294295,
},
["Geheime Gewürze"] = {
294296,
295694,
298397,
313174,
},
["Neuformung"] = {
294297,
},
["VFX Test"] = {
294299,
1244408,
1246507,
},
["Hose stehlen"] = {
294300,
},
["Schemenschritt"] = {
294302,
294303,
294304,
294353,
294541,
294993,
295002,
297100,
363976,
439940,
439941,
440417,
440418,
},
["Handschuhe stehlen"] = {
294306,
},
["Schuhe stehlen"] = {
294307,
},
["Gestohlene Rüstung"] = {
294308,
},
["Generic Pet Trigger - 120s"] = {
294309,
},
["Battle Pet - Generic - Jump Charge"] = {
294310,
},
["Lumineszierender Barsch"] = {
294314,
},
["Lumineszierender Aal"] = {
294318,
},
["Lumineszierende Qualle"] = {
294319,
},
["Teleport zur Uralten Rast"] = {
294321,
},
["Enchants - Weapon - Gun - LIA"] = {
294322,
},
["Findet Thisalee"] = {
294323,
},
["Megabohrer"] = {
294324,
1215409,
1215410,
},
["Gereizter Schubs"] = {
294325,
},
["Essenz des Schwungs"] = {
294331,
},
["Gezackte Harpune"] = {
294338,
295188,
295189,
295241,
295295,
295405,
},
["Essenz des Elans"] = {
294340,
},
["Fragmente eintauchen"] = {
294348,
},
["Instabiler Abfall"] = {
294349,
},
["Splitter eintauchen"] = {
294350,
},
["Ahnenhäuptling beschwören"] = {
294352,
294357,
294358,
294359,
},
["Jury - Reaction - Interruption"] = {
294355,
},
["Elritzen in der Dose"] = {
294360,
},
["Welle des Leidens"] = {
294362,
336262,
},
["Auf der Spur"] = {
294364,
294382,
294452,
294457,
327514,
},
["Dröhnende Sirene"] = {
294367,
294374,
},
["Melone"] = {
294368,
294370,
294379,
294419,
},
["Enchants - Weapon - Knife - Swords - LIA"] = {
294372,
},
["Geisterflamme"] = {
294375,
},
["Witwengift"] = {
294376,
323592,
},
["Uralter Taurentalisman"] = {
294378,
},
["Nach Hause führen"] = {
294381,
295555,
},
["Gleiter der Allianz"] = {
294383,
},
["Gleiter der Horde"] = {
294384,
},
["Weiter an Thisalee"] = {
294385,
294386,
294390,
},
["Lumineszierende Forschungsnotizen"] = {
294387,
},
["[DNT] Ping Direhorn - Place Bribe"] = {
294388,
},
["Netzbombe"] = {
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
["Grix Cosmetic Roar"] = {
294392,
},
["Zak'aal Cosmetic Roar"] = {
294394,
},
["[DNT] Dummy Periodic Self Ping - Check for Grass"] = {
294395,
},
["Hydrophil"] = {
294396,
},
["[DNT] Dummy Periodic"] = {
294397,
},
["Enchants - Weapon - Fist - LIA"] = {
294400,
},
["Disharmonischer Beschuss"] = {
294401,
294402,
294405,
},
["Kugel des Bestimmungsorts"] = {
294410,
},
["G99.99-Landhai"] = {
294420,
302861,
},
["Enchants - Weapon - Axe - LIA"] = {
294421,
},
["Aufblähendes Futter"] = {
294422,
298372,
},
["Explosion aufblähenden Futters"] = {
294423,
},
["Blutauge schleppen"] = {
294425,
294474,
},
["Worgen beschwören"] = {
294426,
301798,
},
["Kill Credit: Ma'haat Arm Open"] = {
294427,
},
["Enchants - Weapon - Mace - LIA"] = {
294428,
},
["Regrowing - Visual"] = {
294429,
},
["NPC Interact Aura"] = {
294433,
425841,
},
["Jury - Mumble Loop - Aura - Sound Only"] = {
294435,
},
["Burning Cosmetic"] = {
294436,
},
["Flammenrülpser"] = {
294438,
},
["Der grausame Mörder"] = {
294440,
},
["Schleimphage zweimal gefüttert"] = {
294442,
},
["Schleimphage dreimal gefüttert"] = {
294443,
},
["Schleimphage viermal gefüttert"] = {
294445,
},
["Judge - Gavel"] = {
294446,
},
["Nahender Wolf"] = {
294450,
},
["Spinnen rufen"] = {
294454,
294460,
},
["Bedrohung entdeckt."] = {
294455,
294739,
294740,
},
["Desynchronisieren"] = {
294458,
294478,
362313,
},
["Ausschmücken"] = {
294459,
294467,
},
["Wird geschleppt"] = {
294461,
317436,
},
["Sinkende Qualität"] = {
294462,
},
["Beute 1"] = {
294463,
},
["Beute 2"] = {
294464,
},
["Beute 3"] = {
294465,
},
["Beute 4"] = {
294466,
},
["Rupert geht"] = {
294476,
},
["Losgelöster Gedanke"] = {
294477,
294483,
},
["Sägeblatt ausgerüstet"] = {
294486,
294703,
},
["Ziel verfügbar"] = {
294489,
294490,
344516,
},
["Phasensand"] = {
294493,
},
["Fight Start - Sound Only"] = {
294494,
},
["Zeit stehlen"] = {
294499,
294500,
294502,
},
["Hopflinge beschwören"] = {
294501,
},
["Konzentrierte Verderbnis"] = {
294503,
294504,
},
["Flammen der Natur"] = {
294509,
294581,
294583,
294866,
},
["Melonen werfen"] = {
294511,
},
["Verkäufer beschwören"] = {
294512,
},
["Cancel NRG-100 Auras"] = {
294513,
},
["Hervorbrechender Alptraum"] = {
294516,
},
["Phasenverschiebendes Brüllen"] = {
294517,
},
["[DNT] Chained"] = {
294520,
294521,
326527,
326529,
342630,
},
["Ensemble: Kluft der Kampfgilde"] = {
294522,
294523,
},
["[DNT] Ball Visual"] = {
294524,
},
["Obsidianverstärkung"] = {
294525,
},
["Allianzpferd"] = {
294529,
296275,
},
["Kriechende Verhexung"] = {
294530,
},
["Seelenschlagnova"] = {
294533,
},
["PvP Rune Rejuv Visual"] = {
294534,
},
["Neugeschmiedete Essenz"] = {
294536,
},
["Movement Aura - Cancelled When Player Moves"] = {
294538,
},
["Movement Aura - Cancelled When Player STOPS Moving"] = {
294539,
},
["\"Schadstofffreies\" Schmiermittel"] = {
294540,
},
["Jagd!"] = {
294543,
},
["Hart!"] = {
294544,
},
["Raserei!"] = {
294546,
375359,
1217985,
},
["Bewegungserinnerungen beginnen"] = {
294547,
},
["Schmelzofenflammen"] = {
294549,
294557,
297854,
301299,
301876,
},
["Schraubsturm"] = {
294554,
294556,
294558,
294559,
},
["Aufrechterhalten: Ebenhorn"] = {
294555,
},
["[DNT] Hatchling Daily Tracking Quest"] = {
294560,
},
["Wünschelrute"] = {
294562,
344590,
348708,
},
["Gedankenverstärkung"] = {
294565,
},
["PvP Rune Cooldown Reset Visual"] = {
294566,
},
["Mylunes verjüngende Ausstrahlung"] = {
294567,
},
["Eisenhauer des Abrichters"] = {
294568,
},
["Kriegswolf des Abrichters"] = {
294569,
},
["Erster Tag"] = {
294570,
},
["Verschlingendes Platschen"] = {
294573,
},
["Portalraumsteuerung"] = {
294574,
},
["Risssprung"] = {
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
},
["Obleronstacheln"] = {
294578,
298363,
298379,
303842,
347944,
352102,
},
["Hatisprung"] = {
294580,
},
["Geladener Schlecker"] = {
294582,
},
["Fehlzündung!"] = {
294585,
321458,
330695,
423951,
1222639,
},
["\"The Stuff Dreams Are Made Of\" Clean Up"] = {
294586,
},
["Obleronstacheln x2"] = {
294587,
},
["Obleronstacheln x3"] = {
294588,
},
["Boiling Cauldron Cosmetic - Zandalar"] = {
294589,
},
["Obleronwinde"] = {
294592,
298368,
298381,
303844,
347945,
358020,
},
["Obleronwinde x2"] = {
294593,
},
["Obleronwinde x3"] = {
294594,
},
["Oblerontalisman"] = {
294597,
298369,
298382,
303845,
347946,
},
["Permanentes Totstellen (NICHT betäubt, nicht aufspürbar, immun)"] = {
294598,
311106,
321120,
407682,
413028,
1272763,
},
["Elektrisches Feuer"] = {
294599,
294613,
298355,
},
["Oblerontalisman x2"] = {
294600,
},
["Oblerontalisman x3"] = {
294601,
},
["Obleronephemera"] = {
294602,
298371,
298384,
303847,
347947,
},
["Obleronephemera x2"] = {
294603,
},
["Obleronephemera x3"] = {
294604,
},
["[DNT] Hold Spear"] = {
294605,
},
["Ändern"] = {
294606,
1293357,
},
["Todeslache"] = {
294607,
294608,
294618,
294647,
295007,
298681,
308159,
},
["Oblerontoxin"] = {
294609,
298365,
298380,
303843,
347948,
358015,
},
["Oblerontoxin x2"] = {
294610,
},
["Oblerontoxin x3"] = {
294611,
},
["Blood Cosmetic"] = {
294615,
327480,
},
["Altering - TEST SPELL"] = {
294616,
},
["Teleport aus Neltharions Hort (Szenario)"] = {
294621,
295059,
},
["Kampfgildenheiltrank der Küste"] = {
294622,
},
["Verbrauchsgegenstand herstellen"] = {
294624,
},
["Kampfgildentrank der Beweglichkeit"] = {
294625,
},
["Kampfgildentrank der Stärke"] = {
294626,
},
["Kampfgildentrank der Intelligenz"] = {
294627,
},
["Wächter beschwören - Avatar des Blutvergießens"] = {
294628,
},
["Wächter beschwören - Avatar der Blutwache"] = {
294629,
},
["Wächter beschwören - Avatar der Vergessenheit"] = {
294630,
},
["Avatar des Blutvergießens"] = {
294632,
},
["Avatar der Vergessenheit"] = {
294633,
},
["Avatar der Blutwache"] = {
294634,
},
["Phase: Guards Pre-Rescue"] = {
294635,
},
["Phase: Guards Post-Rescue"] = {
294636,
347639,
},
["Blutrotes Zerschmettern"] = {
294637,
},
["Cosmetic - Custom Spell 01 Loop Aura"] = {
294641,
},
["Blutiger Blitz"] = {
294643,
},
["Plünderer der Schrottknochen beschwören"] = {
294644,
},
["Schläger vorbereitet"] = {
294646,
},
["Schaudernde Klauen"] = {
294652,
},
["Arachnoider Ernter - Spott"] = {
294654,
},
["[DNT] Completion Conversation"] = {
294656,
},
["Spinne geschockt"] = {
294661,
},
["Spinnenschock"] = {
294664,
294679,
},
["Belobigung der ausgestoßenen Arakkoa"] = {
294666,
},
["Verhärtetes Azerit"] = {
294668,
294685,
294687,
294688,
294689,
295883,
298082,
298083,
},
["Belobigung des Ordens der Erwachten"] = {
294671,
},
["Hati zähmen"] = {
294672,
},
["Belobigung der Werterhaltungsgesellschaft des Dampfdruckkartells"] = {
294675,
},
["Belobigung der Säbelzahnpirscher"] = {
294678,
},
["Belobigung der Frostwolforcs"] = {
294680,
},
["Boiling Cauldron Cosmetic - Kul Tiras"] = {
294682,
},
["Strahlendes Wachstum"] = {
294683,
},
["Cosmetic - Cauldron Fixed - Kul Tiras"] = {
294684,
},
["Game Object Force Cast"] = {
294690,
},
["Goldrinn beschwören"] = {
294691,
},
["Murlocsocke sauber machen"] = {
294692,
},
["Schrein von Gonk"] = {
294694,
},
["Segen des Wanderers"] = {
294695,
},
["Schrein von Akunda"] = {
294696,
},
["Schrein von Bwonsamdi"] = {
294697,
},
["Schrein von Kimbul"] = {
294698,
},
["Schrein von Krag'wa"] = {
294699,
},
["Schrein von Pa'ku"] = {
294700,
},
["Belobigung des Exarchenrats"] = {
294702,
},
["Belobigung der Orcs des Lachenden Schädels"] = {
294704,
},
["Belobigung der Sha'tarverteidigung"] = {
294705,
},
["Vitale Aegis"] = {
294706,
},
["Muschel holen"] = {
294708,
},
["Frostmal"] = {
294711,
295284,
302588,
},
["8.2 Junkyard Dungeon - Damaged Bot Comsetics"] = {
294713,
},
["Flatulenter Fisch"] = {
294714,
295297,
},
["Toxisches Mal"] = {
294715,
295285,
302589,
},
["Nest"] = {
294716,
366625,
367446,
},
["Furz"] = {
294717,
},
["Rätsel in der Flasche"] = {
294719,
294720,
356916,
356917,
},
["Kann Schildkrötenpanzer benutzen"] = {
294721,
},
["Glitzernde Seitenwaffe"] = {
294722,
},
["Gefälschte Münze"] = {
294723,
},
["[DNT] Empowering"] = {
294725,
315648,
315658,
315732,
},
["Schimärenzeichen"] = {
294726,
294733,
294734,
294735,
},
["Die Würdigen bekehren"] = {
294728,
},
["Navarroggs Hand"] = {
294729,
},
["Ride Vehicle - Hand of Navarrogg"] = {
294730,
},
["Warteschlange für die Schlacht um Stromgarde - Heroisch"] = {
294731,
300241,
},
["Besonders dichter Stein"] = {
294732,
},
["Batterieleistung"] = {
294744,
},
["Verkrüppelnder Hieb"] = {
294745,
},
["Maw - Override Spell Power by AP"] = {
294747,
297099,
},
["Plattenstiefel des berüchtigten Kämpfers"] = {
294748,
294749,
294750,
},
["Plattenstulpen des berüchtigten Kämpfers"] = {
294751,
294752,
294753,
},
["Plattenschienbeinschützer des berüchtigten Kämpfers"] = {
294754,
294755,
294756,
},
["Schild des berüchtigten Kämpfers"] = {
294757,
294758,
294759,
},
["Plattentaillenschutz des berüchtigten Kämpfers"] = {
294760,
294761,
294762,
},
["Plattenarmschützer des berüchtigten Kämpfers"] = {
294763,
294764,
294765,
},
["Entersäbel des berüchtigten Kämpfers"] = {
294766,
294767,
294768,
},
["Deckstampfer des berüchtigten Kämpfers"] = {
294769,
294770,
294771,
},
["Zauberklinge des berüchtigten Kämpfers"] = {
294772,
294773,
294774,
},
["Zorn des berüchtigten Kämpfers"] = {
294775,
294776,
294777,
},
["Stangenwaffe des berüchtigten Kämpfers"] = {
294778,
294779,
294780,
},
["Zauberszepter des berüchtigten Kämpfers"] = {
294781,
294782,
294783,
},
["Diskombobulator des berüchtigten Kämpfers"] = {
294784,
294785,
294786,
},
["Sturmstahlvernichter des berüchtigten Kämpfers"] = {
294787,
294788,
294789,
},
["Geätztes Gefäß des berüchtigten Kämpfers"] = {
294790,
294791,
294792,
},
["Intuitionsstab des berüchtigten Kämpfers"] = {
294793,
294794,
294795,
},
["Ledertreter des berüchtigten Kämpfers"] = {
294796,
294797,
294798,
},
["Lederstulpen des berüchtigten Kämpfers"] = {
294799,
294800,
294801,
},
["Ledergamaschen des berüchtigten Kämpfers"] = {
294802,
294803,
294804,
},
["Ledertaillenschutz des berüchtigten Kämpfers"] = {
294805,
294806,
294807,
},
["Lederarmschützer des berüchtigten Kämpfers"] = {
294808,
294809,
294810,
},
["Kettentreter des berüchtigten Kämpfers"] = {
294811,
294812,
294813,
},
["Kettenstulpen des berüchtigten Kämpfers"] = {
294814,
294815,
294816,
},
["Kettengamaschen des berüchtigten Kämpfers"] = {
294817,
294818,
294819,
},
["Kettentaillenschutz des berüchtigten Kämpfers"] = {
294820,
294821,
294822,
},
["Kettenarmschützer des berüchtigten Kämpfers"] = {
294823,
294824,
294825,
},
["Bogen des berüchtigten Kämpfers"] = {
294826,
294827,
294828,
},
["Satinumhang des berüchtigten Kämpfers"] = {
294829,
294830,
294831,
},
["Satinstiefel des berüchtigten Kämpfers"] = {
294832,
294833,
294834,
},
["Satinfäustlinge des berüchtigten Kämpfers"] = {
294835,
294836,
294837,
},
["Satinhose des berüchtigten Kämpfers"] = {
294838,
294839,
294840,
},
["Satingürtel des berüchtigten Kämpfers"] = {
294841,
294842,
294843,
},
["Satinarmschienen des berüchtigten Kämpfers"] = {
294844,
294845,
294846,
},
["Instabile Mischung"] = {
294847,
294856,
461756,
461760,
1246605,
},
["Irdene Hülle"] = {
294849,
403681,
},
["Unscheinbare Pflanze"] = {
294850,
},
["Verbündete gerufen"] = {
294851,
},
["Verstummer"] = {
294852,
},
["Pflanze aktivieren"] = {
294853,
},
["Gespräch auslösen"] = {
294854,
296217,
296299,
},
["Blütenschuss"] = {
294855,
294860,
},
["Meister der Kalligraphie - Kreis"] = {
294857,
},
["Meister der Kalligraphie - Quadrat"] = {
294858,
},
["Meister der Kalligraphie - Dreieck"] = {
294859,
},
["Kill Credit: Keep feeding!"] = {
294861,
},
["Großkaliber"] = {
294864,
},
["Brodelndes Gemisch"] = {
294872,
},
["[DNT] Summon Hatchling"] = {
294873,
317621,
},
["Lumber Mill Area Aura"] = {
294874,
},
["Tussel Tonks Arena Intro Conversation"] = {
294877,
301347,
306587,
},
["[DNT] Ping Direhorn: North"] = {
294878,
},
["Reset Last Aura Variable"] = {
294879,
},
["[DNT] Ping Direhorn: Central"] = {
294880,
},
["[DNT] Ping Direhorn: South"] = {
294881,
},
["[DNT] Digging"] = {
294883,
294885,
374521,
398733,
441900,
1304194,
},
["Gyroschrott"] = {
294884,
294890,
300159,
300160,
},
["Unerträglich lautes Murlochorn"] = {
294886,
},
["Halstuch des Vielfraßes"] = {
294887,
294888,
294889,
294891,
},
["Fehlfunktionsfunken"] = {
294892,
294894,
294896,
300156,
},
["Wuchtblaster"] = {
294897,
},
["Ersatzteile beisteuern (25) - Bohrmaschine 2"] = {
294898,
},
["Energiezelle beisteuern (1) - Bohrmaschine 2"] = {
294899,
},
["Konstruktionsfenster: Bohrmaschine 2"] = {
294900,
},
["Hecke aktivieren"] = {
294905,
},
["Sphäre der Unterdrückung"] = {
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
["[DNT] Interact Aura"] = {
294921,
},
["Hati"] = {
294923,
},
["Enchants - Weapon - Glaive - LIA"] = {
294924,
},
["Anima des Todes"] = {
294926,
294945,
294946,
295306,
295307,
300002,
300003,
},
["Gewichtiger Schuss"] = {
294927,
},
["Lodernder Biss"] = {
294929,
294961,
},
["Instabile Manaperle"] = {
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
["[DNT] Ping Direhorn: Flower Nearby"] = {
294938,
},
["TEST - Altering (DNT)"] = {
294948,
},
["Energiezelle fallen lassen"] = {
294950,
294952,
},
["Aggro Radius Aura"] = {
294953,
},
["Voll ins Auge"] = {
294955,
},
["Gammaspule verbinden"] = {
294958,
},
["Gammaspule ziehen"] = {
294959,
},
["Anima des Lebens"] = {
294964,
294966,
294969,
294970,
294972,
300004,
300005,
302847,
},
["Stinkender Haufen Glibber"] = {
294967,
},
["Enchants - Weapon - Polearm - LIA"] = {
294968,
},
["[DNT] Validated Event Send"] = {
294971,
295096,
302818,
321027,
321030,
},
["Auf der Flucht"] = {
294974,
388103,
},
["Fluchtblockade"] = {
294975,
},
["Schleim in der Nähe"] = {
294976,
},
["Nehmt meinen Kram"] = {
294978,
},
["Leere Energiezelle fallen lassen"] = {
294981,
294983,
},
["Unterseeantriebsmotor"] = {
294985,
},
["Quallengelee"] = {
294986,
294994,
},
["Ersatzteile fallen lassen"] = {
294987,
294988,
},
["Schrotti"] = {
294989,
},
["Enchants - Weapon - Staff - LIA"] = {
294992,
},
["Der Schmelztiegel"] = {
294996,
},
["Das Tiegelende"] = {
294997,
},
["Fleisch fressen"] = {
294998,
},
["Blutiges Spaltbeil"] = {
295008,
295009,
},
["Anims: Fly -> Swim"] = {
295010,
},
["Fleisch zerkleinern"] = {
295013,
},
["Metallkopfverkleidung"] = {
295014,
},
["Apexisfokuskristall"] = {
295017,
},
["Riechsalz"] = {
295018,
},
["Azeritüberladen"] = {
295019,
299990,
},
["Buschbrenner 9000"] = {
295028,
295030,
},
["Naga"] = {
295031,
},
["Dieselfontäne"] = {
295032,
295034,
295035,
},
["Schmiedkauern"] = {
295033,
},
["[DNT] Pilot Boat"] = {
295036,
},
["Aufgeladenen Flinkfuß beschwören"] = {
295039,
},
["Nächster Stock"] = {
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
344367,
344368,
344369,
344370,
344371,
344372,
344373,
344374,
344605,
344728,
344842,
348341,
348342,
348343,
348344,
348345,
348346,
348347,
348348,
348690,
348951,
348952,
350338,
350660,
352019,
352021,
352022,
352023,
352025,
352026,
352028,
352029,
352030,
352031,
352032,
352034,
352035,
352036,
352038,
352039,
352040,
352041,
352042,
352043,
352044,
352045,
352046,
352048,
357742,
359580,
359630,
359631,
359632,
359633,
359634,
359635,
361867,
361870,
361871,
361872,
361874,
361875,
361876,
361877,
362232,
362236,
362237,
362238,
362239,
362240,
362241,
362242,
362243,
362244,
362245,
362246,
362247,
362248,
362249,
362250,
362251,
362252,
362253,
362254,
362255,
362256,
362257,
362258,
363788,
367372,
},
["Transportersignal reparieren"] = {
295041,
},
["Teufelsverderbtes Gefäß"] = {
295042,
},
["Waffe 2"] = {
295043,
},
["Hyperkomprimierten Ozean beschwören"] = {
295044,
296238,
424067,
424071,
},
["Hyperkomprimierter Ozean"] = {
295045,
},
["Berührung des Ewigwährenden"] = {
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
["Wundheilung"] = {
295052,
296708,
302868,
391310,
},
["Deep in the Core - Deepholm Arrival Credit"] = {
295060,
295061,
},
["Verzauberte Würfel"] = {
295062,
},
["Galaxiegehirn"] = {
295064,
},
["Regelmäßiger Energiegewinn"] = {
295065,
299956,
306936,
319661,
322803,
},
["Massives Phantasma"] = {
295067,
},
["Phantasma im Überfluss"] = {
295068,
},
["Erhöhtes Phantasma"] = {
295070,
},
["Erhebliches Phantasma"] = {
295071,
},
["Beutel mit Phantasma"] = {
295072,
},
["Tasche mit Phantasma"] = {
295073,
},
["Smash Pillar (DNT)"] = {
295074,
},
["Tesla Coil Visuals"] = {
295075,
},
["Phantasmawolke"] = {
295080,
295081,
295083,
295085,
295095,
},
["Trank der Schattensicht"] = {
295084,
307196,
},
["Ultimativer Arrest"] = {
295086,
295089,
295100,
},
["[DNT] Ping Direhorn"] = {
295088,
295617,
},
["Wirbelsäulenschmettern"] = {
295090,
},
["[DNT] Ping Direhorn: Thrash Spine"] = {
295091,
},
["Umwölkte Gedanken"] = {
295092,
},
["Poen"] = {
295097,
},
["Durchbrochene Dunkelheit"] = {
295099,
},
["Belobigung von Vol'jins Kopfjägern"] = {
295101,
},
["Belobigung der Hand des Propheten"] = {
295102,
},
["Nichts geht mehr"] = {
295109,
295150,
},
["Künstlerischer Schwindler"] = {
295110,
},
["[DNT] Flower"] = {
295111,
},
["Verlockende Preise"] = {
295112,
},
["Glitzernde Klinge"] = {
295113,
},
["Lebensblutsplitter"] = {
295114,
309562,
},
["Thumper Thump - Big Add"] = {
295115,
},
["Großen Wurm beschwören"] = {
295116,
},
["Teleport zur Tiefenfestung in Orgrimmar"] = {
295121,
295122,
295300,
},
["Mrrl ist in der Nähe"] = {
295124,
},
["Mrrl beschwören"] = {
295125,
},
["Schrumpfen und wieder wachsen (5 Sek.)"] = {
295126,
},
["Ruhige Nerven"] = {
295127,
},
["Bedrohung neutralisieren"] = {
295128,
295130,
},
["Klaftervitalität"] = {
295131,
295134,
},
["Säubernder Schwall"] = {
295133,
295141,
},
["[DNT] Fire Bow at Target"] = {
295135,
},
["Überwältigendes Sperrfeuer"] = {
295138,
295144,
295159,
296551,
298122,
298484,
},
["Obsidianbildnis"] = {
295139,
},
["Verderbnisstatus"] = {
295140,
},
["Schildarmreif"] = {
295145,
},
["Enchant Golem Ritual Buff (DNT)"] = {
295146,
},
["Reflektierende Panzerung"] = {
295147,
},
["Transportrelais reparieren"] = {
295148,
},
["Jenseits des Todes"] = {
295149,
},
["Verkäufer unterstützt"] = {
295152,
},
["Tiefschreiter"] = {
295154,
295167,
295221,
},
["Resonanz der Weltader"] = {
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
["Durchdringender Schock"] = {
295161,
},
["Reich der Angst"] = {
295173,
},
["Leerenumarmung"] = {
295174,
1253234,
1253238,
},
["Boshaftes Band"] = {
295175,
295178,
},
["Leerenrückwirkung"] = {
295176,
432805,
},
["Öltümpel"] = {
295177,
},
["Harpune entfernen"] = {
295180,
},
["Öl entzünden"] = {
295181,
},
["Nullifiziererrelais hacken"] = {
295184,
},
["Schlundrattengeschirr"] = {
295185,
295187,
295190,
342780,
},
["Konstruktionsfenster: Flammenturm 2"] = {
295191,
},
["Konstruktionsfenster: Flammenturm 3"] = {
295192,
},
["Unsterblicher Pakt"] = {
295193,
295198,
295199,
295245,
295608,
295638,
},
["Konstruktionsfenster: Flammenturm 4"] = {
295194,
},
["Konstruktionsfenster: Flammenturm 5"] = {
295195,
},
["Konstruktionsfenster: Flammenturm 6"] = {
295196,
},
["Konstruktionsfenster: Flammenturm 7"] = {
295197,
},
["Contribute Currency (100) - Flame Turret 2"] = {
295200,
},
["Contribute Currency (100) - Flame Turret 3"] = {
295201,
},
["Contribute Currency (100) - Flame Turret 4"] = {
295202,
},
["Contribute Currency (100) - Flame Turret 5"] = {
295203,
},
["Contribute Currency (100) - Flame Turret 6 [DNT]"] = {
295204,
},
["Contribute Currency (100) - Flame Turret 7 [DNT]"] = {
295205,
},
["Nullifizierertransportrelais"] = {
295207,
},
["Murlocterror"] = {
295218,
},
["Durch die Barriere tauchen"] = {
295224,
295237,
},
["_JKL - Aura Stacking Test"] = {
295227,
},
["Spider Tank Tesla Coil Visuals"] = {
295230,
},
["_JKL - Aura Stacking Test - Summon"] = {
295232,
},
["_JKL - Aura Stacking Test - Button"] = {
295233,
},
["Lähmende Wunde"] = {
295242,
},
["Ich bin eine Muschel"] = {
295247,
},
["Reich des Deliriums"] = {
295249,
},
["Essenz der Fokussierungsiris"] = {
295253,
298618,
298620,
298621,
298623,
},
["Ertränkende Flut"] = {
295254,
295257,
295279,
295280,
},
["[DNT] Training"] = {
295255,
295256,
342539,
342542,
382105,
382107,
},
["Fokussierter Azeritstrahl"] = {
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
["Deaktivierter Gorillabot"] = {
295259,
},
["Gorillabot aktivieren"] = {
295265,
295266,
298600,
},
["Buff"] = {
295267,
},
["Amniotische Flüssigkeit"] = {
295274,
},
["[DNT] Ping Direhorn: Accept"] = {
295275,
},
["Amniotische Eruption"] = {
295276,
298459,
},
["Anvisieren"] = {
295281,
464460,
464469,
1216299,
1250044,
},
["Torcalis Segen"] = {
295286,
},
["Üble Manifestation"] = {
295287,
},
["Rostbolzenzapfanlage"] = {
295288,
},
["Schrottgranate"] = {
295290,
295294,
295302,
298094,
298095,
299109,
299525,
299534,
},
["Muschel fallenlassen"] = {
295292,
},
["Reinigungsprotokoll"] = {
295293,
295305,
295310,
295317,
295333,
295351,
295363,
299316,
299317,
299318,
299320,
299343,
299346,
349954,
},
["Videosequenz abbrechen"] = {
295314,
},
["Tesla Coil Beam Cosmetic (C to A)"] = {
295316,
295326,
},
["Flamme der Leere"] = {
295318,
},
["Tesla Coil Beam Cosmetic (A to B)"] = {
295321,
},
["Kill Credit: Brinestone Shards collected"] = {
295322,
},
["Kollabierte Psyche"] = {
295327,
308340,
344662,
344663,
344664,
391090,
391092,
},
["[DNT] Ascension"] = {
295329,
},
["Teleport zu den Scharlachroten Hallen"] = {
295330,
449426,
},
["Book and Pen Visual"] = {
295331,
},
["Vernichtender Widerhall"] = {
295332,
300817,
304829,
},
["Dunkle Weiten"] = {
295335,
298192,
},
["Small Tesla Coil Cosmetic Zap"] = {
295340,
},
["Wächter beschwören - Blutvergießenaufzeichner"] = {
295344,
},
["Wächterbeschwörung aufrechterhalten - Blutvergießenaufzeichner"] = {
295345,
},
["Ausbrechende Kälte"] = {
295348,
295415,
},
["Müll werfen"] = {
295359,
298485,
298491,
300525,
300547,
300560,
303221,
316690,
324127,
324129,
324147,
324150,
472555,
472576,
472578,
},
["Cancel All Phases (Encounter Reset)"] = {
295361,
},
["Gorillabotkraftzelle"] = {
295362,
},
["Konzentrierte Flamme"] = {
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
["Eisenbewehrte Frostklaue"] = {
295386,
},
["Blutflankenstürmer"] = {
295387,
},
["[DNT] Ritual Participation"] = {
295388,
295406,
296717,
},
["[DNT] Credit - Ritual of Ascension"] = {
295389,
},
["Speer des Vergessens"] = {
295391,
295392,
295393,
295394,
295395,
},
["Brush With Death - Scene Complete/Canceled (DNT)"] = {
295400,
},
["Unagispieß"] = {
295402,
303788,
},
["Erdschildeinschlag"] = {
295407,
},
["Tückische Gabe"] = {
295408,
295501,
295504,
295505,
295508,
295513,
297572,
},
["Leid"] = {
295410,
295413,
297586,
329383,
349890,
349891,
350168,
350337,
350894,
350929,
351826,
357812,
357813,
358438,
358439,
358440,
358442,
362194,
},
["Schutz des Seefahrers"] = {
295411,
295423,
296456,
},
["Ausbrechendes Toxin"] = {
295417,
295421,
},
["Teleport: Gol Koval"] = {
295424,
},
["Tintenausbruch"] = {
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
["Ungezügelte Qualen"] = {
295427,
295428,
295866,
},
["Vergängliche Lebenskraft"] = {
295430,
295431,
},
["Schraubbotdetektor"] = {
295434,
},
["Harpune einsammeln"] = {
295435,
},
["Willkürliches Verschlingen"] = {
295440,
295962,
297668,
},
["Geistesbindung"] = {
295444,
295480,
295495,
295498,
295537,
295539,
295550,
295642,
},
["Phantomschmerz"] = {
295446,
295450,
295527,
296154,
467941,
468019,
},
["Ensemble: Rüstung des unvergänglichen Pfades"] = {
295447,
},
["Rudelgestalt"] = {
295449,
},
["Miju - Blood Bolt Cosmetic - Rune 01 (DNT)"] = {
295451,
},
["Miju - Blood Bolt Cosmetic - Rune 02 (DNT)"] = {
295452,
},
["Miju - Blood Bolt Cosmetic - Rune 03 (DNT)"] = {
295453,
},
["Miju - Blood Bolt Cosmetic - Rune 04 (DNT)"] = {
295454,
},
["Hilfsbereite NSCs, Teil 2"] = {
295455,
},
["Energiezelle beisteuern (1) - Rückgewinnungsgerät"] = {
295456,
},
["Damage Self 25%"] = {
295457,
},
["A Test of Quills - Rune 02 Active Cosmetic (DNT)"] = {
295460,
},
["A Test of Quills - Rune 03 Active Cosmetic (DNT)"] = {
295461,
},
["A Test of Quills - Rune 04 Active Cosmetic (DNT)"] = {
295462,
},
["[DNT] Ping Direhorn: Milestone Complete"] = {
295463,
},
["Ensemble: Kettenpanzer der zeitlosen Jagd"] = {
295464,
},
["[DNT] Grant Rep + Flag Tracking Quest"] = {
295466,
},
["Tarragrue Cosmetic"] = {
295467,
},
["Cancel Golem Ritual Aura (DNT)"] = {
295468,
},
["König des Berges"] = {
295470,
},
["Ensemble: Ruhelose traumgebundene Schlachtrüstung"] = {
295471,
},
["~Mod Scale 40%"] = {
295472,
},
["~Mod Scale -30%"] = {
295473,
295565,
},
["A Test of Quills - Kill Credit Aura - Rune Cosmetics (DNT)"] = {
295474,
295476,
},
["~Mod Scale 35%"] = {
295475,
295564,
},
["[DNT] Juvenile Growth Bar"] = {
295477,
},
["Ruhesteinabklingzeit abschließen"] = {
295478,
},
["A Test of Quills - Boss Kill Credit"] = {
295481,
},
["Golem Destroyed (DNT)"] = {
295483,
},
["A Test of Quills - Spawn Avatar of the Bloodguard (DNT)"] = {
295485,
},
["A Test of Quills - Spawn Avatar of Oblivion (DNT)"] = {
295489,
},
["A Test of Quills - Spawn Avatar of Bloodshed (DNT)"] = {
295490,
},
["A Test of Quills - Spawn Avatar of Sacrifice (DNT)"] = {
295491,
},
["Summon Avatar - Bloodguard (DNT)"] = {
295494,
},
["Golem Turns Evil (DNT)"] = {
295502,
},
["Mak heilen"] = {
295514,
},
["Relearn Engineering Quests - Tool of the Trade (DNT)"] = {
295515,
},
["Relearn Inscription Quests - Tool of the Trade (DNT)"] = {
295516,
},
["Den Turm erklimmen"] = {
295518,
305167,
320688,
320967,
},
["Hatis Reinigungstuch"] = {
295523,
},
["Powen"] = {
295549,
},
["Digging Through the Past - Zooey Inksprocket Place Book"] = {
295551,
},
["Geisterhengst"] = {
295556,
},
["~Mod Scale -20%"] = {
295566,
},
["~Mod Scale -10%"] = {
295567,
},
["Sicherer Bereich"] = {
295569,
353117,
370481,
370482,
},
["Fähigkeiten für Schwert und Schild"] = {
295572,
},
["Elektrifizierte Eier"] = {
295578,
295585,
},
["Stage 2 Area Trigger End [DNT]"] = {
295588,
},
["Ensemble: Besinnliches Geistbinderornat"] = {
295589,
},
["Stage 2 Area Trigger End Cancel [DNT]"] = {
295590,
},
["[DNT] Facing Straight"] = {
295592,
},
["[DNT] Facing Right"] = {
295593,
},
["[DNT] Facing Rear"] = {
295594,
},
["[DNT] Facing Left"] = {
295595,
},
["Mototender Egg Zap"] = {
295596,
},
["[DNT] Solar Beam at Beacon"] = {
295599,
},
["Begin Tutorial (DNT)"] = {
295600,
},
["Frostschockblitze"] = {
295601,
},
["[DNT] Ping Statues"] = {
295603,
},
["Obliterate"] = {
295604,
},
["Scene Witnessed"] = {
295605,
295911,
296286,
},
["Frostbolzen"] = {
295606,
295718,
},
["Toxischer Bolzen"] = {
295607,
295719,
},
["Tiefenkorallensamen"] = {
295610,
},
["Tiefenkorallengas"] = {
295612,
},
["Tiefenkorallenknospe"] = {
295614,
},
["Frostschockblitz"] = {
295616,
295619,
295731,
},
["Zorn der Blutflossen"] = {
295625,
296415,
},
["Schlundtruhe"] = {
295627,
295628,
295629,
295630,
},
["Truhen debuggen"] = {
295631,
},
["Schild anlegen"] = {
295646,
390587,
426047,
},
["Periodic - Update Zone Aura on Level Change"] = {
295648,
},
["Gürtel anlegen"] = {
295649,
},
["Wutstapel abbrechen"] = {
295650,
295651,
},
["Inkrement"] = {
295652,
},
["Choose Sword or Staff (DNT)"] = {
295653,
},
["Aura der Gnade"] = {
295654,
295655,
},
["Streitkolben erhalten"] = {
295656,
},
["Magischen Stab erhalten"] = {
295657,
295659,
},
["Zum Bereich zurückkehren"] = {
295660,
},
["Wappenrock anlegen"] = {
295661,
},
["Handschuhe anlegen"] = {
295662,
},
["Create Haste Rune Buff Area Trigger"] = {
295663,
},
["3 Waffen wählen"] = {
295665,
},
["N'Zoths brennende Vision"] = {
295666,
300261,
305075,
},
["Arkanen Stab verzögert erhalten"] = {
295673,
},
["Arkanen Stab erhalten"] = {
295674,
},
["Beute erschaffen"] = {
295683,
302978,
1310312,
},
["Gewehr verzögert erhalten"] = {
295684,
},
["Gewehr erhalten"] = {
295685,
},
["Zauberstab verzögert erhalten"] = {
295686,
},
["Zauberstab erhalten"] = {
295687,
},
["Unterstützungsfähigkeiten"] = {
295688,
},
["Axt verzögert erhalten"] = {
295691,
},
["Axt erhalten"] = {
295692,
},
["Shadowy Ghost Visual (Red)"] = {
295713,
},
["Genieteter Stahl"] = {
295716,
},
["Portalbenutzung einschränken"] = {
295721,
},
["Schmiede freigeschaltet"] = {
295726,
297321,
},
["Komprimiertes Hochseeangeln"] = {
295727,
},
["Herzschmiede"] = {
295728,
305161,
305229,
305230,
305231,
305232,
305233,
316858,
},
["Truhe erschaffen"] = {
295729,
295823,
296159,
296313,
302790,
310973,
326782,
326785,
},
["Truhe tragen"] = {
295730,
296158,
310856,
326780,
326784,
},
["Goldenes Idol"] = {
295732,
},
["Kampfstil wechseln"] = {
295739,
},
["Rolle wechseln"] = {
295740,
},
["Verstärkte Nullbarriere"] = {
295746,
300015,
300016,
},
["Nulldynamo"] = {
295747,
295748,
295844,
295845,
295846,
296000,
},
["Nullbarriere"] = {
295749,
295750,
295842,
296061,
300018,
300020,
},
["Rifftollwut"] = {
295752,
},
["~Daily Wrapper Tracking Quest"] = {
295753,
},
["Flamme des Läuterers"] = {
295754,
295755,
300707,
316599,
},
["Motor des unablässigen Fortschritts"] = {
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
["Motor des Tempos"] = {
295762,
},
["Flag Quest Complete: Out With the Old (A) (55583) (DNT)"] = {
295763,
},
["Motor des kritischen Treffers"] = {
295764,
},
["Flag Quest Block: Shrine of Storms Block (A) (DNT)"] = {
295765,
},
["Motor der Meisterschaft"] = {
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
["Aqualanze"] = {
295779,
295799,
295808,
},
["Duellereignis starten"] = {
295780,
},
["Kyrian Prisoner - Visibility and Conversation"] = {
295782,
305478,
},
["Post TRC Conversation"] = {
295784,
},
["[DNT] Beam Tracker"] = {
295789,
},
["[DNT] Beam Tracker Cancel"] = {
295790,
},
["Inversion"] = {
295791,
304872,
},
["Alliance Introduction (DNT)"] = {
295792,
},
["[DNT] Beacon Participation"] = {
295797,
295798,
},
["Frozen Blood Energize"] = {
295800,
},
["Pre-Hide UI"] = {
295801,
},
["[DNT] Credit - Beacon 01"] = {
295802,
},
["Frozen Blood Power Burn"] = {
295803,
},
["Giftiges Blut - Energieschub"] = {
295804,
},
["Giftiges Blut - Kraftentzug"] = {
295805,
},
["Cancelled Cutscene, Trigger Everything"] = {
295806,
},
["Nimbuspfütze"] = {
295809,
},
["Corroded Coilbearer Visual"] = {
295813,
},
["Psychotische Teilung"] = {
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
["Schockender Blitz"] = {
295818,
396313,
},
["Corroded Coilbot Visual"] = {
295820,
},
["Konduktiver Impuls"] = {
295822,
},
["Post Intro Conversation"] = {
295824,
315773,
317424,
317671,
318334,
318432,
},
["Überspringender Strom"] = {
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
["Phasenverschiebung der Kontrolle der Allianz"] = {
295830,
},
["Phasenverschiebung der Kontrolle der Horde"] = {
295832,
},
["Kohlenpfanne entzünden"] = {
295833,
338707,
338709,
339327,
1302887,
},
["Kondensierte Lebenskraft"] = {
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
["Azeritstachel"] = {
295835,
295856,
302555,
},
["Wächter von Azeroth"] = {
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
["Post Grizzek Conversation"] = {
295847,
},
["[DNT] Credit - Beacon 02"] = {
295848,
},
["[DNT] Credit - Beacon"] = {
295849,
},
["Post Iggy Conversation"] = {
295853,
},
["Abgeworfener Panzer"] = {
295858,
305066,
},
["Verwüstergeschwindigkeit"] = {
295859,
296979,
},
["Ghost Chains (DNT)"] = {
295864,
},
["Verwüsterwaffen"] = {
295865,
304865,
},
["Azeritsprengstoff"] = {
295867,
295869,
295870,
},
["A Test of Quills - Update Interactions"] = {
295868,
},
["Eskortwache"] = {
295876,
},
["Summon Bag of Cloth (DNT)"] = {
295880,
},
["Risen Ghoul Self Dummy Passive"] = {
295881,
},
["Totem der Verhüllung"] = {
295885,
},
["Kyrian Escort - Visibility and Conversation"] = {
295886,
},
["Intro - Neri Go Home"] = {
295890,
},
["~End Neri"] = {
295891,
},
["[DNT] Push Scarab Loot"] = {
295905,
},
["Uralter Sturm"] = {
295907,
295916,
295920,
295921,
296341,
296342,
300307,
},
["Play Scene Meet Other Faction (Horde)"] = {
295910,
},
["Ping Chromie"] = {
295913,
},
["[DNT] Emerge"] = {
295917,
296603,
315358,
317432,
410131,
455650,
1213245,
1314959,
1314992,
},
["Bissige Ratten!"] = {
295929,
295930,
},
["Cancel Conversationl [DNT]"] = {
295936,
295937,
296494,
296496,
298342,
298464,
303676,
},
["Lektion des Scharfsehers"] = {
295948,
},
["Schimmerschalenflüssigkeit"] = {
295949,
},
["[DNT] Wave Event Participation"] = {
295955,
295956,
},
["[DNT] Credit - Seal the Tomb"] = {
295958,
},
["Bereich läutern"] = {
295960,
386635,
412601,
},
["Twilight Credit"] = {
295961,
296242,
},
["Zerfallende Aegis"] = {
295963,
298391,
308204,
},
["Seltsames Miasma"] = {
295965,
295967,
298393,
308201,
},
["Killing Time - Begin Boss Fight (DNT)"] = {
295968,
},
["Schützendes Phantasma"] = {
295969,
295971,
},
["Expedition Gyrocopter - Exit at Start"] = {
295972,
},
["Piercing Gaze of N'Zoth [DNT]"] = {
295975,
},
["Brush With Death - Scene Begin Setup (DNT)"] = {
295977,
},
["Echo von Azeroth"] = {
295978,
295980,
},
["Brush With Death - Client Scene Cover Spell (DNT)"] = {
295979,
},
["Remove Summon Aura [DNT]"] = {
295981,
},
["Remove Taxi Aura [DNT]"] = {
295986,
},
["Tonkschrauben"] = {
295989,
295990,
},
["Schwerfällige Macht"] = {
295991,
355802,
},
["Starting [DNT]"] = {
295993,
},
["Kill Credit: Chum collected"] = {
295996,
},
["Krone der Sturheit"] = {
295997,
308203,
},
["Sturheit"] = {
295998,
},
["Ätzendes Delirium"] = {
295999,
296014,
296015,
},
["Expedition Gyro Copter - Exit at End"] = {
296002,
},
["Segen des roten Drachenschwarms"] = {
296008,
297204,
},
["Transportmittel benutzen"] = {
296009,
363910,
364984,
365029,
371056,
374909,
381248,
387931,
396462,
396464,
400594,
407857,
415472,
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
443717,
445780,
447077,
452513,
452803,
459291,
463681,
463697,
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
1271207,
1282528,
1285748,
1285900,
1287915,
1299045,
1325690,
},
["[DNT] Fire Effect"] = {
296010,
313235,
},
["Transportmittel rufen"] = {
296011,
296024,
312882,
349039,
349804,
349884,
349885,
363915,
},
["Manischer Schrecken"] = {
296012,
296018,
296021,
296022,
302504,
},
["[DNT] Fire Tracker"] = {
296013,
},
["[DNT] Ship Burned"] = {
296016,
296058,
},
["Seam Stress - Delormi Freed Phase Aura (DNT)"] = {
296020,
},
["Vernichtungsimpuls"] = {
296025,
},
["Regenwetter"] = {
296026,
},
["Kristall wiederaufladen"] = {
296027,
},
["Erobererblitz"] = {
296033,
296438,
},
["Archon der Gerechtigkeit"] = {
296034,
296441,
},
["Ausrüstung herbeirufen"] = {
296035,
296440,
},
["Wächtersphäre"] = {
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
["Bezwingender Feger"] = {
296040,
296437,
},
["Step 1 Move 1 (grudging)"] = {
296041,
},
["Herzkammer"] = {
296042,
301770,
304236,
},
["Step 1 Move 1 (Diplomatic) [DNT]"] = {
296044,
},
["Step 1 Move 1 (Prideful) [DNT]"] = {
296045,
},
["Step 1 Move 1 (Warning) [DNT]"] = {
296046,
},
["Die unerschöpfliche Flut"] = {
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
["Fundament der Gerechtigkeit"] = {
296053,
},
["Dunkler Impuls"] = {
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
["Schwingen der Gerechtigkeit"] = {
296079,
},
["Kunstwerk der Zeit"] = {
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
["Erneuernder Feger"] = {
296082,
},
["[DNT] Speed Up"] = {
296083,
},
["Gedankenfraktur"] = {
296084,
},
["Beidhändigkeit erlernen"] = {
296088,
},
["[DNT] Summon Adds 01"] = {
296090,
},
["Resonanz: Beharrlichkeit des Judikars"] = {
296092,
},
["Cosmetic - Nightmare Aura"] = {
296093,
},
["Stillstand"] = {
296094,
299882,
299883,
},
["Geist erlösen"] = {
296097,
},
["Gepeinigten Geist beschwören"] = {
296099,
},
["Elise Sternensuchers Gewand"] = {
296100,
},
["Turmschild verzögert erhalten"] = {
296107,
},
["Turmschild erhalten"] = {
296108,
},
["Haufen Treibgut"] = {
296110,
},
["Teleport nach Mechagon (Bilderbuchbucht)"] = {
296111,
},
["Alter schwerer Stiefel"] = {
296112,
296113,
},
["Stiefelklaps"] = {
296114,
},
["Geistige Gesundheit in Gefahr"] = {
296115,
},
["Reno Jacksons Gewand"] = {
296116,
},
["~Powerful Foe - Visibility and Conversation"] = {
296117,
},
["Shade Boss 01 - Visibility and Conversation"] = {
296118,
},
["Teleport zum Hafen von Zandalar (U-Boot von Mechagon)"] = {
296119,
},
["Naturzauber (Omni)"] = {
296121,
420836,
},
["Verheddertes Fischernetz"] = {
296122,
296123,
},
["Smaragdermächtigung"] = {
296126,
298161,
},
["Resonanz: Umhüllung des Judikars"] = {
296127,
},
["Ausdauernder Feger"] = {
296129,
},
["Resonanz: Meisterschaft des Judikars"] = {
296132,
},
["Erdrückende Schwingen"] = {
296133,
},
["Boss Spawn - Sound Only"] = {
296134,
319486,
319958,
319959,
319960,
344970,
},
["Der Quell des Seins"] = {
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
["Metallsammler für seltenes Metall"] = {
296137,
},
["Verteidigungsstrahl"] = {
296139,
},
["Bebenbestienherz"] = {
296140,
347975,
},
["Wissen um die Sterblichkeit"] = {
296141,
},
["Osmenitflöz"] = {
296143,
296144,
296145,
},
["Osmenitvorkommen"] = {
296147,
296148,
296149,
},
["Ventilausstoß"] = {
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
["Rachsüchtiger Speer"] = {
296151,
},
["Resonanz: Wille der Imperatorin"] = {
296152,
},
["Circle Test"] = {
296153,
},
["Flinker Speer"] = {
296156,
},
["Aufladender Speer"] = {
296157,
},
["Resonanz: Bosheit der Imperatorin"] = {
296160,
},
["Heilender Speer"] = {
296161,
},
["Seetang ausreißen"] = {
296164,
},
["Seltenes Metall - Geschoss 3"] = {
296165,
},
["Einweisung zur Abklingzeit des Ruhesteins"] = {
296166,
},
["Seetangstrahl"] = {
296167,
},
["kramer test spell2 - crit buff"] = {
296168,
},
["Seelenspeer"] = {
296170,
},
["Seltenes Metall (Ersatzteile) - Geschoss 1"] = {
296171,
},
["General Trigger 17 to Dogs [DNT]"] = {
296173,
},
["Beere werfen"] = {
296174,
1249627,
1255235,
},
["Carry Barrel (Azerite) With Kneeling"] = {
296175,
},
["Barriere unterbrechen"] = {
296176,
},
["Ausweichender Ansturm"] = {
296179,
},
["Carry Azerite With Kneeling"] = {
296180,
},
["Schimmernder Ansturm"] = {
296181,
},
["Resonanz: Pfad des Eroberers"] = {
296183,
},
["Austeilender Ansturm"] = {
296185,
},
["Wildheit des Exekutors"] = {
296186,
},
["Seltenes Metall - Geschoss 1"] = {
296187,
296311,
},
["Carry Bomb Pile With Kneeling"] = {
296188,
},
["Vitalität zweiteilen"] = {
296190,
},
["Carry Kaja Colas With Kneeling"] = {
296191,
},
["Carry Engine (Iron Horde) With Kneeling"] = {
296194,
},
["Jetpack (keine Flammen)"] = {
296196,
},
["Jetpack (nur Flammen)"] = {
296198,
},
["Cancel All Carry Auras"] = {
296205,
},
["Engelsschuppenschimmer"] = {
296206,
},
["Samen von Eonar"] = {
296207,
296211,
296212,
299939,
299940,
305500,
},
["Herzensessenz"] = {
296208,
298554,
},
["Wächterbot"] = {
296215,
296218,
296219,
296227,
296443,
296445,
296446,
},
["Wächterbot auslösen"] = {
296216,
296444,
},
["Orangefarbene Explosion"] = {
296222,
},
["Vitalitätsverbindung"] = {
296223,
296225,
296228,
296229,
296230,
296231,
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
["Grüne Explosion"] = {
296224,
},
["Saft"] = {
296226,
},
["Color Hater Attacker Ping"] = {
296236,
},
["Color Hater Attack Player"] = {
296237,
},
["Unkomprimiert"] = {
296239,
},
["Jägerkillerabsturz"] = {
296244,
},
["Sturmrune"] = {
296245,
},
["Gift einsammeln"] = {
296246,
},
["Trommel (Zandalari)"] = {
296248,
},
["Teleport nach Dämmerwald"] = {
296251,
},
["Tiefenlichtfackel"] = {
296252,
},
["Severed Thread - Conversation 01 (DNT)"] = {
296253,
},
["Schnappdrachentoxin"] = {
296254,
296897,
},
["Brüderliche Hilfe - Start"] = {
296256,
},
["Reich der Angst öffnen"] = {
296257,
},
["Large Tesla Coils Area Trigger and Periodic"] = {
296258,
},
["Totem reinigen"] = {
296265,
},
["Severed Thread - Conversation 02 (DNT)"] = {
296268,
},
["Severed Thread - Conversation 03 (DNT)"] = {
296269,
},
["Spiegelglücksbringer"] = {
296271,
296273,
},
["Bossschock"] = {
296272,
},
["Pronk beschwören"] = {
296274,
},
["Resonanz: Vielseitigkeit des Archons"] = {
296277,
},
["Eindringlingsabwehrteleport"] = {
296279,
},
["Ewiger Archon"] = {
296280,
},
["Flammender Archon"] = {
296282,
},
["Verderbte Elementare beschwören"] = {
296283,
296293,
296312,
},
["Langlebiger Archon"] = {
296284,
},
["Knopf beschwören"] = {
296285,
},
["Play Scene To Announce Boss Fight Start"] = {
296287,
},
["Rasender Archon"] = {
296288,
},
["Wutstapel"] = {
296289,
},
["Resonanz: Flug des Archons"] = {
296290,
},
["Umarmung der Gerechtigkeit"] = {
296291,
},
["Murlocos heißer Hut"] = {
296301,
296435,
},
["Zauberstäbe erlernen"] = {
296302,
},
["Hunter-Killer Arena Visual"] = {
296304,
},
["Prismatischer Splitter"] = {
296307,
},
["Prismatische Seele"] = {
296309,
},
["Geplünderte Animazelle"] = {
296316,
},
["Streben nach Perfektion"] = {
296320,
296321,
296322,
296324,
296330,
299367,
299369,
309447,
},
["Omegabrecher aktivieren"] = {
296323,
},
["Vision der Perfektion"] = {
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
["Wut abbrechen"] = {
296329,
},
["Lunarklarheit"] = {
296334,
296475,
},
["Aura auslösen"] = {
296335,
296352,
},
["Aufmerksam und argwöhnisch"] = {
296336,
},
["Large Tesla Coil - Nearby Player Visual"] = {
296339,
},
["Geist unterjochen"] = {
296355,
},
["Heulen der Wut"] = {
296356,
},
["Maintain Summon Guardian - Avatar of Sacrifice (DNT)"] = {
296357,
},
["Aufklärung im Palast"] = {
296360,
300994,
303749,
305280,
},
["Essenz unterjochen"] = {
296365,
},
["Totem of Concealment Trigger [DNT]"] = {
296370,
},
["Seele unterjochen"] = {
296372,
296374,
},
["Maintain Summon Guardian - Avatar of Oblivion (DNT)"] = {
296376,
},
["Maintain Summon Guardian - Avatar of Bloodshed (DNT)"] = {
296377,
},
["Post Duel Conversation [DNT]"] = {
296378,
296689,
},
["Maintain Summon Guardian - Avatar of Bloodguard (DNT)"] = {
296379,
},
["Award PvP Participation Currency 500"] = {
296381,
},
["Große Teslaspule - Energieleiste"] = {
296382,
},
["Große Teslaspule - Energieleistenaufladung"] = {
296384,
},
["Verschlüsselter Funkempfänger"] = {
296386,
},
["Wegwerffunkgerät"] = {
296387,
},
["Elektro-Betäubungsverstärkung"] = {
296390,
},
["Play Exit RTC (horde) [DNT]"] = {
296394,
},
["Portalentzug"] = {
296395,
296402,
296406,
},
["[DNT] Ship Burned Tracker"] = {
296397,
},
["[DNT] Check Ships"] = {
296403,
},
["[DNT] Raider Ships Participation"] = {
296404,
296405,
},
["[DNT] Credit - Raider Ships Burned"] = {
296407,
},
["Sturmgeist"] = {
296408,
363668,
364473,
411100,
},
["Kill Credit - Visitor 3 - Clue"] = {
296409,
296519,
296520,
296521,
},
["Sir Finley Mrrgglton beschwören"] = {
296410,
296411,
},
["Doppelsichtaura"] = {
296412,
},
["Wachposten der Blutflossen beschwören"] = {
296416,
},
["Arkanado"] = {
296419,
296421,
304068,
304070,
},
["Hydromanten der Blutflossen beschwören"] = {
296425,
},
["Arkanadoexplosion"] = {
296428,
296430,
296449,
304065,
304066,
304067,
},
["Gut aussehen lassen"] = {
296429,
},
["Krabbe beschwören"] = {
296431,
361043,
373504,
},
["Sicheln"] = {
296436,
},
["Leerenbad"] = {
296439,
},
["Unersättliche Verfolgung"] = {
296452,
402914,
403039,
426662,
426663,
},
["In nichts auflösen"] = {
296454,
341907,
341918,
},
["Sturmböenfalle"] = {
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
["~Greasemonkey Skysneaker Ride"] = {
296463,
},
["Verstärkungsrelais"] = {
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
["Teleport zum Hafen von Zuldazar (mit Transportmittel)"] = {
296466,
},
["Interagieren (Himmelsschleicher der Schmiermaxen beschwören)"] = {
296467,
},
["Koralle zertrümmern"] = {
296470,
296471,
},
["[DNT] Growth Stages"] = {
296472,
},
["Herzverstärkung"] = {
296483,
296764,
302907,
},
["Vermächtnis des Hohepriesters"] = {
296485,
313892,
},
["Binäre Wetteränderung"] = {
296486,
296574,
},
["Auswahl der ultimativen Fähigkeit"] = {
296493,
},
["Vermächtnis der Schattenklinge"] = {
296499,
313836,
},
["Vermächtnis des Hochlords"] = {
296502,
313843,
},
["Vermächtnis des Schlachtenfürsten"] = {
296503,
313857,
},
["Vermächtnis des Rächers"] = {
296504,
313821,
},
["Vermächtnis des Todesgebieters"] = {
296507,
313850,
},
["Gruseliger Kriecher"] = {
296510,
},
["Teslaspule"] = {
296511,
305038,
305040,
305041,
454912,
},
["Superbombe 9000"] = {
296513,
},
["Gedankenbresche"] = {
296515,
},
["[DNT] Reality Boss FX"] = {
296516,
},
["Batterielaufzeit des Gebietsverweigerungsbots"] = {
296517,
},
["Hungernde Klauen"] = {
296525,
296593,
},
["Harpyienangriff"] = {
296526,
},
["[DNT] Credit - Sun Prophet Epaphos"] = {
296527,
},
["Harpyienangriffsteleport"] = {
296528,
},
["[DNT] Credit - Menepthah the Warbringer"] = {
296529,
},
["[DNT] Credit - Kames, Blade of the Dawn"] = {
296530,
},
["Gesundheitsverringerung"] = {
296531,
},
["Detonation von A.T.O.M.I.K. Mk. II"] = {
296533,
296541,
304719,
},
["Korallenstruktur"] = {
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
["[DNT] Credit - Minor Interact"] = {
296535,
316413,
},
["[DNT] Credit - Major Interact"] = {
296536,
316434,
},
["Standard Ghost Visual + FX"] = {
296538,
},
["Ringelblattgift"] = {
296539,
},
["Verstand verschlingen"] = {
296540,
},
["[DNT] Credit - Small Treasure"] = {
296542,
319591,
},
["[DNT] Credit - Large Treasure"] = {
296543,
},
["Kegelmuschelpanzerung"] = {
296547,
},
["Imp Despawn"] = {
296557,
},
["Haftende Statik"] = {
296560,
},
["Boden besudeln"] = {
296561,
},
["Destroying Tumor Credit"] = {
296572,
},
["PvP Rune Rejuv Visual (New)"] = {
296579,
},
["Summon Rejuv Power Up"] = {
296580,
},
["PvP Rune Berserking Visual (New)"] = {
296582,
},
["PvP Rune Speed Visual (New)"] = {
296583,
},
["Summon Berserking Power Up"] = {
296584,
},
["Summon Speed Power Up"] = {
296585,
},
["PvP Rune Haste Visual (New)"] = {
296588,
},
["PvP Rune Defense Visual (New)"] = {
296589,
},
["Abmarschbereit"] = {
296590,
},
["Summon Haste Power Up"] = {
296591,
},
["Summon Defense Power Up"] = {
296592,
},
["Walhaiexpress"] = {
296594,
305379,
},
["BAWSG-371"] = {
296595,
296597,
},
["Generalschlüssel"] = {
296601,
1223075,
1237238,
},
["[DNT] Rumbling Earth"] = {
296604,
296619,
},
["Trommel (Hobgoblin)"] = {
296605,
},
["Update Phases - The Stuff Dreams Are Made Of"] = {
296612,
297205,
303386,
313503,
},
["Splitterreinigung"] = {
296615,
},
["[DNT] Check Scorplings"] = {
296616,
},
["Cosmetic - Stand and Drink Breakable (Zandalari Bottle)"] = {
296617,
},
["Cancel Cleansing Shards Aura"] = {
296618,
},
["Gral erscheint"] = {
296621,
},
["Tiefenhaken"] = {
296623,
},
["Durchstochen"] = {
296624,
},
["[DNT] Ping Device"] = {
296628,
},
["Teleport nach Mechagon (U-Boot der Horde)"] = {
296630,
},
["Enforcer Aura"] = {
296634,
},
["Zusammenbau"] = {
296635,
298060,
299619,
307281,
359607,
359716,
360521,
370297,
370298,
370299,
},
["Destroying Statue Credit"] = {
296638,
},
["Ranke ziehen"] = {
296639,
371037,
381850,
412032,
413970,
414125,
414226,
1288383,
},
["Runensteingeschoss"] = {
296640,
},
["Peitscherrankenstrahl"] = {
296642,
413987,
429600,
441534,
},
["Peitscherklatscher"] = {
296643,
414141,
430012,
1270904,
1271190,
},
["Gebietsverweigerungsbot einsetzen"] = {
296645,
302167,
304805,
304859,
304861,
},
["Beobachter kontrollieren"] = {
296649,
296652,
},
["Ins Nichts verblassen"] = {
296651,
},
["Aufwertung (schnell)"] = {
296655,
},
["Aufwertung (langsam)"] = {
296656,
},
["Interagieren (mit Jetpack zum Strand fliegen)"] = {
296657,
297451,
},
["Jetpack (mit Flammen)"] = {
296658,
},
["Cancel: Jetpack (With Flames)"] = {
296659,
},
["Kräuselnde Welle"] = {
296662,
296671,
296688,
296913,
404819,
404821,
404829,
404830,
},
["Anzeige verschieben"] = {
296666,
},
["In Richtung Gesetz"] = {
296667,
},
["Lauernde Gliedmaße"] = {
296669,
296670,
296674,
},
["Loyalist Post Duel Conversation [DNT]"] = {
296672,
},
["Stage 5 Area Trigger [DNT]"] = {
296675,
},
["Stage 5 Area Trigger Cancel [DNT]"] = {
296676,
},
["Teleport zum Mahlstrom"] = {
296681,
},
["Teleport aus dem Mahlstrom"] = {
296682,
},
["Resonanz: Zerschmetternder Schritt"] = {
296683,
},
["Feuriges Richturteil"] = {
296684,
},
["Jetpack (mit Flammen - aus Fahrzeug gewirkt)"] = {
296685,
},
["Cancel: Jetpack (With Flames - Cast From Vehicle)"] = {
296686,
},
["Interagieren (mit Jetpack zum U-Boot fliegen)"] = {
296690,
},
["Jailer Boss 02 - Visibility and Conversation"] = {
296694,
},
["Shade Boss 02 - Visibility and Conversation"] = {
296695,
},
["Schallendes Beben"] = {
296698,
},
["Heftiger Windstoß"] = {
296701,
304098,
},
["Heilige Feuersbrunst"] = {
296702,
},
["Gewaltentrennung"] = {
296704,
296716,
},
["8.2 Junkyard Dungeon - Teleport Effect"] = {
296719,
},
["Hüterscheibe"] = {
296721,
},
["Ride Vehicle - Keeper Disc"] = {
296722,
},
["[DNT] Solar Channel Omni"] = {
296723,
},
["Telonis' Prized Leather - Aggressive Faction (DNT)"] = {
296724,
},
["Seepockenschlag"] = {
296725,
},
["Schneidende Koralle"] = {
296726,
296752,
302534,
},
["[DNT] Solar Channel Directed"] = {
296727,
},
["Sheza's Prized Leather - Aggressive Faction (DNT)"] = {
296728,
},
["Giftige Eruption"] = {
296729,
296732,
1294656,
1294965,
1294968,
1294997,
},
["Teleport: Spitzengipfel"] = {
296730,
297103,
},
["Teslaspulenverteidigungssystem"] = {
296731,
},
["Geomant heilen"] = {
296749,
},
["Fisch zerlegen"] = {
296750,
},
["Wachst über Euch hinaus"] = {
296755,
},
["Verstandsbrecher"] = {
296756,
},
["Gegenstandsaufwertung"] = {
296758,
297032,
306008,
306011,
306012,
},
["Sonnenberührter Falke"] = {
296759,
},
["Herzkanalisierung"] = {
296760,
296761,
296763,
296765,
296766,
296776,
298076,
},
["Balance of Power"] = {
296767,
296768,
},
["Beschwerte Tentakel"] = {
296769,
296854,
296857,
296873,
},
["Play RTC: MOTHER, Magni and the Dragons"] = {
296771,
296772,
305261,
305262,
},
["Play RTC: Magni Celebration"] = {
296773,
296775,
305263,
305264,
},
["Arkane Leitung"] = {
296774,
297938,
301647,
301648,
},
["Zorn des Sonnenkönigs"] = {
296778,
321866,
},
["Erwählter des Sonnenkönigs"] = {
296779,
},
["Yu'lon beschwören"] = {
296783,
},
["Summon Mechaspider - Test Drive"] = {
296787,
},
["Mechamotorrad Modell W"] = {
296788,
304162,
},
["Cancel Mechaspider - Test Drive"] = {
296789,
},
["Aufblasbare Reittierschuhe"] = {
296790,
296863,
299971,
301413,
},
["Chi-Jis Gunst"] = {
296793,
299726,
},
["Wahnsinn: Angst im Dunkeln"] = {
296798,
},
["Blick des Fanatikers"] = {
296799,
},
["A.T.O.M.I.K.-Fallenstellermodul"] = {
296801,
296803,
},
["Chi-Ji beschwören"] = {
296802,
},
["Schlachtstandarte von Ramkahen"] = {
296804,
296806,
296808,
},
["Territoriale Toxine"] = {
296807,
296812,
296836,
296853,
},
["Wahnsinn: Angst vor dem Tode"] = {
296809,
},
["Titanic Forging - Check Demon Creator Range (DNT)"] = {
296811,
},
["Titanic Forging - Periodic Demon Creator Range Check (DNT)"] = {
296813,
},
["Segen des Kranichs"] = {
296814,
},
["Titanic Forging - Ping Despawn (DNT)"] = {
296816,
},
["Niuzao beschwören"] = {
296818,
296819,
296820,
},
["Notbremse"] = {
296825,
296826,
},
["[DNT] Sealing Tomb"] = {
296828,
},
["Reclamation Device Threat Aura"] = {
296830,
},
["Regelmäßige Bedrohung"] = {
296831,
},
["Sofortiger Selbstmord"] = {
296832,
326096,
455323,
1253906,
1255709,
},
["Wahnsinniges Dogma"] = {
296833,
296834,
},
["Totenseele"] = {
296835,
},
["Bequemes Reitgeschirr"] = {
296837,
299293,
300027,
301411,
324735,
},
["Check Repair Cost (DNT)"] = {
296843,
},
["Ausrüstung repariert"] = {
296845,
},
["Unterdrückende Aura"] = {
296846,
296847,
},
["Fanatisches Urteil"] = {
296850,
296851,
296852,
},
["Maximale Geschwindigkeit"] = {
296855,
},
["Mechagon - Mechaspider Tracking Aura"] = {
296858,
},
["Remove a Stack of Mechagon- Mechaspider Tracking Aura"] = {
296859,
},
["Text gelesen"] = {
296862,
},
["Gazlowes Versteck"] = {
296867,
},
["Wachstumsbeschleunigung"] = {
296868,
},
["Kill Credit - Brake"] = {
296869,
},
["Wachstumseruption"] = {
296870,
},
["Zwielichtstasis"] = {
296871,
300648,
},
["Start Move Event [DNT]"] = {
296872,
},
["Skaggit beschwören"] = {
296878,
296917,
299857,
},
["Präz den Lufthammer beschwören"] = {
296879,
297554,
299859,
},
["Ingenieurin der Schmiermaxen 1 beschwören"] = {
296880,
},
["Ingenieurin der Schmiermaxen 2 beschwören"] = {
296881,
},
["Ingenieur der Schmiermaxen 3 beschwören"] = {
296882,
},
["Cosmetic - Attack1H (Target Parry)"] = {
296885,
1213247,
1253041,
},
["Personal Clone Desummon (DNT)"] = {
296889,
},
["Generic Ping Current Target (Same Creator)"] = {
296891,
},
["Generic Ping Current Target (Same Creator) - Throw Dynamite"] = {
296893,
},
["Shell Game Chest Aura"] = {
296899,
},
["Place Wood Cover (DNT)"] = {
296919,
},
["Cosmetic - Reading Blueprint Breakable"] = {
296922,
},
["Inkubatoren öffnen"] = {
296923,
},
["Cosmetic - Using Microscope Breakable (Goblin Female)"] = {
296924,
},
["A.T.O.M.I.K. Rambazamba"] = {
296925,
296927,
296928,
},
["Überspringendes Azerit"] = {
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
["[DNT] Test Set - Alliance Banner"] = {
296932,
},
["[DNT] Dragon Flight"] = {
296934,
},
["Brokwächter beschwören"] = {
297297,
297298,
},
["[DNT] Test Set - Alliance Accessory Right"] = {
296936,
},
["[DNT] Test Set - Alliance Accessory Left"] = {
296937,
},
["Generic Ping AOE 100 (Same Creator)"] = {
296945,
},
["Materialisiertes Hologramm"] = {
296946,
},
["[DNT] Test Set - Alliance Accessory Back"] = {
296948,
},
["[DNT] Test Set - Horde  Banner"] = {
296949,
},
["[DNT] Test Set - Horde Accessory Right"] = {
296950,
},
["[DNT] Test Set - Horde Accessory Left"] = {
296951,
},
["[DNT] Test Set - Horde Accessory Back"] = {
296953,
},
["[DNT] Test Set - Rogue Accessory Right"] = {
296960,
},
["Latente Arkana"] = {
296962,
296971,
305190,
},
["Leitfähige Tinte"] = {
296963,
296964,
302491,
302565,
302597,
},
["Clear Shell Aura"] = {
296965,
},
["Schmiede ermächtigen"] = {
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
["Warning"] = {
296969,
},
["Seele schaden"] = {
296978,
},
["[DNT] Test Set - Rogue Accessory Back"] = {
296980,
},
["Spielzeug"] = {
296982,
296989,
},
["Spielzeug erschaffen"] = {
296984,
},
["Spielzeug im Mund"] = {
296985,
300563,
},
["Spielzeug beschwören"] = {
296986,
},
["Alles verschwinden lassen"] = {
296987,
445908,
},
["Spielzeug nehmen"] = {
296991,
},
["[DNT] Ping Kirin Tor 1"] = {
296993,
},
["[DNT] Ping Kirin Tor 2"] = {
296994,
},
["[DNT] Ping Kirin Tor 3"] = {
296995,
},
["[DNT] Ping Kirin Tor BOSS"] = {
296996,
},
["[DNT] Test Set - Rogue  Banner"] = {
296997,
},
["[DNT] Test Set - Fishing Banner"] = {
297004,
},
["[DNT] Ping Sparring Targets"] = {
297005,
},
["Suche nach Zivilisten"] = {
297006,
},
["[DNT] Ping Kalec 1"] = {
297008,
},
["Teleport nach Silithus"] = {
297010,
297269,
297270,
301590,
301591,
316727,
321713,
321714,
460271,
},
["Geht an einen anderen Ort"] = {
297011,
},
["Verwüstet"] = {
297012,
313985,
1299405,
1304948,
},
["Realitätsbindung"] = {
297013,
},
["Schrei des Rudelvaters"] = {
297016,
},
["Zerbrochene Kette des Leidens"] = {
297022,
},
["Kette des Leidens"] = {
297023,
297036,
297038,
297104,
305188,
},
["Seelenecho"] = {
297024,
297025,
297026,
297028,
297031,
},
["Durchbohrendes Auge"] = {
297027,
},
["Battle Ring Robot Defeated Credit"] = {
297029,
297030,
},
["Todeskugel"] = {
297041,
297046,
297047,
297111,
},
["FastenEvaluationsSystem mit TischMahlzeiten und Appetitlichen Heißen Leckereien"] = {
297048,
297105,
297106,
297107,
},
["Sturmlinge beschwören"] = {
297049,
297062,
},
["Uralter Schutz"] = {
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
429271,
},
["Sturmling beschwören"] = {
297052,
304193,
389877,
},
["Start RP Event [DNT]"] = {
297055,
298338,
298344,
},
["Elfenbeinstatue"] = {
297060,
},
["Theras' Auge"] = {
297061,
},
["Slens Elixier"] = {
297067,
},
["Energiekernbauplan erschaffen"] = {
297068,
},
["[DNT] Test Set - Fishing Accessory Back"] = {
297069,
},
["[DNT] Test Set - Fishing Accessory Right"] = {
297071,
},
["Die Schwachen unterjochen"] = {
297072,
297073,
297076,
},
["Duftende Kakavia"] = {
297074,
297075,
297077,
},
["Mech-Dowels \"Big Mech\""] = {
297078,
297079,
297080,
},
["Backportoffel"] = {
297081,
297082,
297083,
},
["Frikadelle à la Abgrund"] = {
297084,
297085,
297086,
},
["Bil'Tong"] = {
297087,
297088,
297089,
},
["Sattelfallschirm"] = {
297090,
300031,
301409,
},
["[DNT] Test Set - Fishing Accessory Left"] = {
297094,
},
["[DNT] Test Set - Rogue Accessory Left"] = {
297101,
},
["[DNT] Blue Dragon"] = {
297102,
},
["Blut des Feindes"] = {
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
["[DNT] Phase Shift"] = {
297109,
297112,
1239683,
1297368,
},
["Eigene Bildwackeleffekte"] = {
297110,
368230,
1275674,
1304446,
},
["Schutz der Macht"] = {
297113,
297306,
299178,
300551,
300828,
300829,
},
["Machtgewinn"] = {
297121,
298031,
305475,
309606,
310179,
319016,
319311,
353701,
386219,
},
["[DNT] Green Dragon"] = {
297123,
},
["[DNT] Purple Dragon"] = {
297124,
},
["[DNT] Red Dragon"] = {
297125,
},
["[DNT] Ping Kalec 2"] = {
297129,
},
["Rachsüchtige Raserei"] = {
297131,
297138,
},
["[DNT] Ping Kalec 3"] = {
297136,
},
["[DNT] Test Set - No Banner"] = {
297141,
},
["[DNT] Test Set - No Accessory Back"] = {
297142,
},
["[DNT] Test Set - No Accessory Right"] = {
297143,
},
["[DNT] Test Set - No Accessory Left"] = {
297144,
},
["Zuschauer"] = {
297145,
299996,
299998,
299999,
300000,
363287,
},
["Blutgetränkt"] = {
297147,
297162,
297168,
297177,
297178,
298274,
298275,
1284613,
},
["Ruf der Rudelmutter"] = {
297149,
297151,
},
["Ermächtigung des Lichts"] = {
297150,
},
["Zurückgelassener Glücksbringer"] = {
297154,
},
["Leerenzauberstab"] = {
297155,
},
["Schrotthaufendrifter"] = {
297157,
},
["Tiere der Tiefen"] = {
297158,
},
["Konstruktionsfenster: Bohrmaschine 3"] = {
297167,
},
["Stockübergangseffekt"] = {
297170,
},
["Probe werfen"] = {
297171,
407505,
407511,
411196,
411199,
},
["Zerfallender Verstand"] = {
297173,
},
["Inversionskugel"] = {
297175,
297180,
297182,
297183,
297186,
297188,
297189,
297191,
},
["Verlorener Verstand"] = {
297176,
302896,
316864,
316865,
319927,
322092,
337068,
474309,
},
["Ersatzteile beisteuern (25) - Bohrmaschine 3"] = {
297179,
},
["Nasser Klaps"] = {
297194,
430149,
},
["Smaragdgrüne Flamme"] = {
297195,
},
["Königliches Gefolge"] = {
297196,
},
["Bedienung"] = {
297197,
1218465,
},
["Aufgedecktes Azerit"] = {
297201,
297203,
297206,
},
["Explosive Einäscherung"] = {
297202,
297213,
297245,
313271,
},
["Treulose binden"] = {
297207,
297211,
297214,
297221,
297223,
297232,
297233,
},
["Verstand sammeln"] = {
297209,
},
["Geringen Leerenelementar beschwören"] = {
297215,
},
["Energiezelle beisteuern (1) - Bohrmaschine 3"] = {
297216,
},
["Macht bevorzugen"] = {
297217,
},
["Magie bevorzugen"] = {
297218,
},
["Verstand gesammelt"] = {
297219,
},
["Verzerrter Blitz"] = {
297220,
},
["Tidenwoge"] = {
297228,
297231,
297234,
297594,
},
["Gasentladung"] = {
297230,
},
["[DNT] Charge Barrier"] = {
297235,
},
["Dunkler Kuss"] = {
297236,
297268,
297271,
},
["Totem des endlosen Hungers"] = {
297237,
},
["Regenerative Koralle"] = {
297238,
302836,
302844,
302851,
302855,
},
["[DNT] Ping Barricade"] = {
297239,
},
["Verstand wiederhergestellt"] = {
297241,
305074,
313478,
},
["Gasrückstände"] = {
297244,
297252,
},
["Verlorener Verstand wurde eingesammelt"] = {
297247,
},
["[DNT] AI Cast Ping"] = {
297253,
},
["Antlitz des verlorenen Verstands"] = {
297258,
297260,
},
["Aquatischer Bannzauber"] = {
297267,
},
["Leuchtende Flüssigkeit"] = {
297273,
},
["Leuchtende Flüssigkeit beschwören"] = {
297274,
},
["Alexstraszas Ritual"] = {
297275,
},
["Merithras Ritual"] = {
297276,
},
["Kalecgos' Ritual"] = {
297277,
},
["Ebenhorns Ritual"] = {
297278,
},
["Ritualaura abbrechen"] = {
297279,
},
["Powen freigelassen"] = {
297280,
},
["Chromies Ritual"] = {
297281,
},
["Klebriger Seetang"] = {
297282,
},
["Ruf des schwarzen Drachen"] = {
297285,
},
["Evakuierungsprotokoll"] = {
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
["Schmiedeeinstimmung"] = {
297289,
},
["Blick des verlorenen Verstands"] = {
297291,
},
["Dornenpanzer"] = {
297292,
297304,
},
["Summon Admiral Garrick Guardian (DNT)"] = {
297295,
305596,
305660,
305661,
305749,
344382,
344383,
},
["Rupertwächter beschwören"] = {
297296,
298935,
},
["Erfrischendes Geschoss"] = {
297303,
},
["Gezeitenverderbnis"] = {
297307,
},
["Vitalitätsraub"] = {
297310,
1301641,
1301644,
},
["Leerenstreich"] = {
297315,
},
["Push Conversation"] = {
297317,
},
["Fanatische Aufwallung"] = {
297319,
297320,
297323,
},
["Heftiger Ausbruch"] = {
297325,
},
["[DNT] Flying Barriers"] = {
297328,
297329,
},
["Öliges Inferno"] = {
297339,
},
["Massiven Stein schleudern"] = {
297340,
297341,
},
["[DNT] Summoned Vehicle"] = {
297342,
},
["Aura, Stufe 6"] = {
297343,
297474,
297507,
297604,
297634,
297675,
},
["Aura, Stufe 7"] = {
297344,
297475,
297508,
297605,
297635,
297676,
},
["Aura, Stufe 8"] = {
297345,
297476,
297509,
297606,
297636,
297677,
},
["Aura, Stufe 9"] = {
297346,
297478,
297510,
297607,
297637,
297678,
},
["Aura, Stufe 10"] = {
297347,
297479,
297511,
297608,
297638,
297679,
},
["Aura, Stufe 11"] = {
297348,
297480,
297513,
297609,
297639,
297680,
},
["Aura, Stufe 12"] = {
297349,
297481,
297514,
297610,
297640,
297681,
},
["Aura, Stufe 13"] = {
297350,
297482,
297515,
297611,
297641,
297682,
},
["Aura, Stufe 14"] = {
297351,
297483,
297520,
297612,
297642,
297683,
},
["Aura, Stufe 15"] = {
297352,
297484,
297521,
297613,
297643,
297684,
},
["Aura, Stufe 16"] = {
297353,
297485,
297522,
297614,
297644,
297685,
},
["[DNT] N'Zoth Effect"] = {
297354,
},
["Aura, Stufe 17"] = {
297355,
297486,
297523,
297615,
297645,
297686,
},
["Aura, Stufe 18"] = {
297356,
297487,
297524,
297616,
297646,
297687,
},
["Aura, Stufe 19"] = {
297357,
297488,
297525,
297617,
297647,
297688,
},
["Aura, Stufe 20"] = {
297359,
297489,
297526,
297618,
297649,
297690,
},
["Aura, Stufe 21"] = {
297360,
297490,
297527,
297619,
297650,
297691,
},
["Aura, Stufe 22"] = {
297361,
297491,
297528,
297620,
297651,
297692,
},
["Aura, Stufe 23"] = {
297362,
297492,
297529,
297621,
297652,
297693,
},
["Aura, Stufe 24"] = {
297363,
297493,
297530,
297622,
297653,
297694,
},
["Aura, Stufe 25"] = {
297364,
297494,
297531,
297623,
297654,
297695,
},
["Anima von Leben und Tod"] = {
297365,
298286,
298287,
298288,
},
["Aura, Stufe 26"] = {
297366,
297495,
297532,
297624,
297655,
297696,
},
["Aura, Stufe 27"] = {
297367,
297496,
297533,
297625,
297657,
297697,
},
["Aura, Stufe 28"] = {
297368,
297497,
297534,
297626,
297658,
297698,
},
["Aura, Stufe 29"] = {
297369,
297498,
297535,
297627,
297659,
297699,
},
["Aura, Stufe 30"] = {
297370,
297499,
297536,
297628,
297660,
297700,
},
["Wendung des Schicksals"] = {
297371,
339495,
339498,
},
["Große Wendung des Schicksals"] = {
297372,
},
["Reihen schließen"] = {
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
["Herzschmiede ermächtigen"] = {
297374,
},
["Geist der Bewahrung"] = {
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
["Entschlossenheit des Schicksals"] = {
297376,
},
["Erfrischendes Gebräu"] = {
297379,
298012,
303241,
},
["Brut beschwören"] = {
297381,
297400,
420028,
1307133,
1307135,
},
["Nullifikationsdynamo"] = {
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
["Reihen brechen"] = {
297385,
298070,
471645,
471648,
471650,
1216488,
1216489,
1216490,
},
["~Initial Ward Setup"] = {
297386,
},
["Verstand am Boden"] = {
297387,
},
["Schmierfettpfütze"] = {
297389,
},
["Vision betreten"] = {
297394,
297408,
307783,
},
["Trogg wird zurückgestoßen und stirbt"] = {
297395,
},
["Wildes Granatenwerfen"] = {
297399,
297401,
298874,
298875,
},
["Abfackler 5000"] = {
297405,
},
["Ergebener Geist"] = {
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
["Nicht in Formation"] = {
297419,
},
["Torcalis Furor"] = {
297420,
297422,
},
["Troggsprungansturm"] = {
297424,
},
["Vision von Sturmwind"] = {
297427,
},
["Schwimmen"] = {
297428,
303487,
333688,
403075,
},
["Wurfspeer von Suramar"] = {
297432,
297434,
301995,
303748,
},
["Spell Visual [DNT]"] = {
297433,
},
["[DNT] Barrier Trigger"] = {
297435,
297436,
},
["Lady Aschenwinds Zauberauswahl"] = {
297437,
},
["Muschel sichtbar"] = {
297438,
},
["Muschel nicht sichtbar"] = {
297439,
304380,
},
["Cosmetic - Fence Aura"] = {
297441,
},
["Köder am Stiel"] = {
297445,
},
["Essenz des Drachenodems"] = {
297446,
},
["Saugzähne"] = {
297447,
},
["[DNT] Phase Aura"] = {
297448,
428304,
429756,
429761,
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
["Donnerexplosion"] = {
297455,
297457,
297466,
392576,
435222,
435607,
435615,
436793,
},
["[DNT] Despawn All"] = {
297462,
},
["Punktschweißer"] = {
297463,
297467,
},
["Jetpack (mit Flammen + Animationen - Hobgoblin)"] = {
297464,
},
["Auf sie!"] = {
297465,
},
["[DNT] Abandon Ping"] = {
297468,
},
["Aura, Stufe 1"] = {
297469,
297501,
297599,
297629,
297661,
},
["Aura, Stufe 2"] = {
297470,
297503,
297600,
297630,
297669,
},
["Aura, Stufe 3"] = {
297471,
297504,
297601,
297631,
297670,
},
["Aura, Stufe 4"] = {
297472,
297505,
297602,
297632,
297671,
},
["Aura, Stufe 5"] = {
297473,
297506,
297603,
297633,
297674,
},
["Nelu gefunden"] = {
297502,
},
["Köstliches Würstchen"] = {
297517,
},
["Prinz Erazmin gefunden"] = {
297518,
298190,
},
["Intensive Flammen"] = {
297537,
297539,
390530,
458775,
458778,
},
["Kaustisches Gift"] = {
297538,
},
["Rute des Donnerkönigs"] = {
297545,
},
["Herold tot"] = {
297549,
},
["Powen gefunden"] = {
297550,
},
["Sandel gefunden"] = {
297552,
},
["Giftsammlung"] = {
297559,
},
["Spross von Torcali"] = {
297560,
},
["Äußere Muschel versteckt"] = {
297561,
},
["Würstchen essen"] = {
297563,
297963,
303240,
},
["Aufgeschobenes Urteil"] = {
297564,
297566,
297578,
302645,
302651,
302674,
303117,
304128,
},
["Ring of Hostility"] = {
297568,
},
["Ethereal Transmorpher"] = {
297571,
},
["Murlocarbeit"] = {
297573,
},
["Bebenbestienhauer"] = {
297576,
297577,
297579,
300318,
},
["Mechagnomstatus"] = {
297581,
},
["Cast Ice [DNT]"] = {
297583,
},
["Gehorsam oder Leid"] = {
297585,
303124,
},
["Azeritwaffen"] = {
297587,
298310,
299734,
299738,
299739,
299740,
299741,
303450,
},
["Einheitenfenster für Eskorte"] = {
297589,
},
["Berntotem"] = {
297590,
},
["Ping Stolen Tech"] = {
297596,
297597,
},
["Allein stehen"] = {
297648,
297656,
297672,
297673,
303121,
312811,
312824,
312826,
},
["Winziges Zwicken"] = {
297662,
},
["Zermalmende Zange"] = {
297665,
1214246,
},
["\"Smelly's Luckydo\" Phase"] = {
297667,
},
["Energieleiste von 'Geladenes Schmettern'"] = {
297689,
297701,
},
["Hat zur Startrampe beigetragen"] = {
297702,
},
["AOE Kill Credit: Launch Pads"] = {
297703,
},
["Ersatzteile beisteuern (20) - Startrampe 1"] = {
297704,
},
["Konstruktionsfenster: Startrampe 1"] = {
297705,
},
["Ersatzteile beisteuern (20) - Startrampe 2"] = {
297707,
},
["Ersatzteile beisteuern (20) - Startrampe 3"] = {
297708,
},
["Ersatzteile beisteuern (20) - Startrampe 4"] = {
297709,
},
["Ersatzteile beisteuern (20) - Startrampe 5"] = {
297710,
},
["Ersatzteile beisteuern (20) - Startrampe 6"] = {
297711,
},
["Ersatzteile beisteuern (20) - Startrampe 7"] = {
297712,
},
["Konstruktionsfenster: Startrampe 2"] = {
297714,
},
["Konstruktionsfenster: Startrampe 3"] = {
297715,
},
["Konstruktionsfenster: Startrampe 4"] = {
297716,
},
["Konstruktionsfenster: Startrampe 5"] = {
297717,
},
["Konstruktionsfenster: Startrampe 6"] = {
297718,
},
["Konstruktionsfenster: Startrampe 7"] = {
297719,
},
["Fesseln des Unterjochers"] = {
297721,
297722,
},
["Leichtlaufhufplatten"] = {
297729,
299712,
301412,
},
["Raketenrucksack des Rostbolzens"] = {
297735,
1299345,
},
["Wasserschreiter des Anglers"] = {
297744,
297871,
299583,
},
["Kritch rufen"] = {
297802,
},
["Punktestand erhöhen"] = {
297815,
},
["Leerengeysir"] = {
297819,
},
["Void Crash [DNT]"] = {
297824,
297827,
297828,
297830,
},
["Spulenschlag"] = {
297825,
297826,
},
["Verzauberte Diebeswerkzeuge"] = {
297833,
},
["Giftige Welle"] = {
297834,
1294654,
},
["Fleisch säubern"] = {
297837,
297839,
388952,
388953,
},
["Den Wahnsinn konfrontieren"] = {
297838,
297845,
},
["Auf die Leere abgestimmt"] = {
297840,
},
["Ersuchung"] = {
297842,
297848,
303166,
},
["P.O.G.O. beschwören"] = {
297847,
},
["Kristallumorbis"] = {
297849,
},
["Schmelzschrottschuss"] = {
297853,
297855,
},
["Schrottkanone beschwören"] = {
297856,
},
["Schrottblitz"] = {
297858,
1219350,
},
["Kloppertopps Wumme"] = {
297860,
297974,
},
["Adrenalinschub"] = {
297863,
443762,
446108,
455571,
},
["Gepunkteter Kreis"] = {
297864,
297865,
},
["Fangt mich!"] = {
297867,
297881,
},
["Üb3r-Spule beschwören"] = {
297870,
},
["Fangbereit"] = {
297874,
},
["Möbiusabzweigung"] = {
297876,
297877,
297878,
298838,
},
["Fleischbestien beschwören"] = {
297879,
},
["Sprudelnde Energie"] = {
297882,
297883,
297899,
},
["Straßenphasenaura"] = {
297888,
},
["Jungtierausbildung"] = {
297889,
},
["Schwimmstrahl"] = {
297890,
297891,
},
["Schwammwurf"] = {
297894,
},
["Verfluchtes Herz"] = {
297898,
297900,
297907,
342239,
342252,
343416,
343421,
},
["Sterilisierendes Spray"] = {
297901,
297904,
298133,
},
["Final Decree Visual"] = {
297905,
},
["Versteckter Naga"] = {
297906,
},
["Angriff miterleben"] = {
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
["Repeat Performance Decree Visual"] = {
297919,
},
["Andenken der Val'kyr"] = {
297921,
},
["Seepockenbarriere"] = {
297923,
},
["Sehnsucht"] = {
297934,
304260,
},
["Schmerzhafte Erinnerungen"] = {
297937,
304267,
324831,
326824,
326833,
327432,
},
["Leerensättigung"] = {
297939,
},
["Harpune bereitmachen"] = {
297940,
},
["Ferngesteuerte Schaltkreisüberbrückung"] = {
297941,
},
["[DNT] Ping Bee"] = {
297943,
298015,
},
["Spielercharakter verlässt Dungeon"] = {
297946,
},
["[DNT] Send Event: Fly In"] = {
297948,
297949,
},
["Verbündeten getragen"] = {
297950,
},
["Strafender Wurf"] = {
297953,
297955,
297956,
297957,
297958,
306071,
},
["Toxischen Schleim abbrechen"] = {
297954,
},
["Leerenprojektion"] = {
297959,
1299284,
},
["Erlasse beschwören"] = {
297960,
},
["Wahnsinnsverseuchung"] = {
297962,
},
["Obleronausrüstung verschlingen"] = {
297966,
},
["Kyrianereskorte beschwören"] = {
297967,
297968,
},
["Eye of Fire Scene (DNT)"] = {
297973,
},
["Zauberstab der Überflutung"] = {
297977,
},
["[DNT] Seat Preparation"] = {
297978,
},
["8.2 - Mission - Darkmoon Faire - Contest - Cooldown"] = {
297979,
},
["Mampf-o-meter"] = {
297980,
303051,
303232,
},
["Vergessenheit"] = {
297983,
},
["Erlass: Letztes Wort"] = {
297984,
},
["Obleronverschlinger"] = {
297988,
},
["Bündnis des Tempos"] = {
297989,
297994,
298016,
},
["Verheerendes Zerschlagen"] = {
297990,
297992,
},
["Bündnis der Vielseitigkeit"] = {
297991,
297993,
297999,
},
["Bündnis der Meisterschaft"] = {
297995,
298001,
298002,
},
["Position des Spielercharakters"] = {
297996,
297997,
},
["Ping Rupert and Brok"] = {
297998,
},
["Kill Credit - Brok"] = {
298004,
},
["Städtische Ölwerke von Mechagon"] = {
298007,
},
["Bündnis des kritischen Trefferwerts"] = {
298009,
298010,
298011,
},
["Kälteschlag"] = {
298014,
},
["Ping Passenger 1"] = {
298019,
322439,
},
["Reverse Cast Ride Seat 3"] = {
298023,
},
["Ping Passenger 3"] = {
298024,
},
["Beute verprügeln"] = {
298026,
},
["Zangenschnapper"] = {
298029,
},
["Schleier der Königin"] = {
298030,
},
["Tracking Quest Complete - Weapon - Special Delivery"] = {
298032,
},
["Berührung des Abgrunds"] = {
298033,
299243,
},
["Trigger Tracking Quest"] = {
298035,
},
["Tracking Quest Complete - Weapon - Double Barrel"] = {
298036,
},
["Tracking Quest Complete - Weapon - Lightning Zap"] = {
298038,
},
["Tracking Quest Complete - Weapon - Super Collider"] = {
298039,
},
["Tracking Quest Complete - Weapon - Bolt Thrower"] = {
298040,
},
["8.2 Missions - Horde - Troops Unlocked"] = {
298041,
},
["8.2 Missions - Alliance - Troops Unlocked"] = {
298042,
},
["Arkanes Leyschloss"] = {
298047,
298565,
298654,
298657,
298659,
},
["Arkanes Runenschloss"] = {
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
["Aufwogen"] = {
298054,
298055,
298056,
298057,
},
["Teleport zum obersten Stock"] = {
298058,
},
["Disenchanting (DNT)"] = {
298065,
},
["Jeff Test"] = {
298066,
},
["Holografische Projektion"] = {
298067,
339778,
438103,
1226711,
1237355,
},
["Holografischer Digitalisierungsruhestein"] = {
298068,
299411,
},
["Prächtige Kraft"] = {
298072,
},
["Tröpfelndes Sekret"] = {
298077,
298087,
298100,
298102,
298103,
299095,
305225,
305227,
},
["Chaotischer Strahl"] = {
298079,
},
["Shaw beschwören"] = {
298089,
},
["Form Ranks Hidden Safe Aura"] = {
298090,
},
["Aufrechterhalten der Beschwörungen abbrechen"] = {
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
["Neuer Teller"] = {
298096,
298129,
303242,
},
["Schrottbotschmettern"] = {
298098,
},
["Small Fire (Cosmetic) (Smaller)"] = {
298099,
},
["Feuerbekämpfung"] = {
298101,
298118,
},
["Umbralschlitzer"] = {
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
["Bunny Kill"] = {
298108,
},
["Benthischer Versiegler"] = {
298109,
},
["Wurfspeer"] = {
298110,
298113,
298114,
},
["Gezeitenkugel"] = {
298111,
298115,
298116,
},
["Blitzkugeln"] = {
298119,
298120,
298121,
298132,
},
["Eingeschleimt"] = {
298124,
298125,
298259,
303530,
339207,
1304935,
},
["Selbst teleportieren - Schleim"] = {
298126,
},
["Schleimbotdeckung"] = {
298127,
},
["Frostschockblitzaura"] = {
298128,
},
["Protokollübertragungsgerät"] = {
298134,
},
["Notfallraketenhühnchen"] = {
298136,
299099,
374206,
374207,
},
["Schlachtkiste"] = {
298137,
},
["Rostbolzenwiderstandsinsigne"] = {
298138,
298151,
420222,
},
["Heruntergefahren"] = {
298139,
313594,
341601,
346619,
349274,
349912,
363447,
363448,
363449,
365591,
1217629,
},
["Rostbolzenrequisition"] = {
298140,
},
["Subroutine: Optimierung"] = {
298141,
299464,
306242,
},
["Zin'anthide"] = {
298142,
298143,
298144,
},
["Ping Squirt Bot"] = {
298145,
298216,
},
["Überlegener Kampftrank der Beweglichkeit"] = {
298146,
298729,
298730,
298731,
},
["Überlegener Kampftrank der Intelligenz"] = {
298152,
298741,
298742,
298743,
},
["Überlegener Kampftrank der Ausdauer"] = {
298153,
298747,
298748,
298749,
},
["Überlegener Kampftrank der Stärke"] = {
298154,
298750,
298751,
298752,
},
["Überlegener Stahlhauttrank"] = {
298155,
298734,
298735,
298736,
},
["Desensibilisierender Stich"] = {
298156,
},
["Trank der Rekonstitution"] = {
298157,
298737,
298738,
298740,
},
["Entweichende Energien"] = {
298159,
298171,
298214,
298236,
298322,
298323,
},
["[DNT] Sausage Tracking"] = {
298162,
303207,
},
["Überwältigende Paralyse"] = {
298164,
},
["Partielle Smaragdermächtigung abbrechen"] = {
298165,
},
["Volle Smaragdermächtigung abbrechen"] = {
298166,
},
["Aegis der Tiefe"] = {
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
["Explosionsechogerät"] = {
298175,
},
["On Abandon, Clean up RP"] = {
298176,
},
["Gespräch: Nagatruppen"] = {
298177,
},
["Explosionsechodaten"] = {
298179,
298203,
},
["Üb3r-Modul: P.O.G.O."] = {
298188,
298255,
},
["Üb3r-Modul: Üb3r-Spule"] = {
298189,
298257,
},
["Üb3r-Modul: Schrottkanone"] = {
298191,
298256,
},
["Kampfbereich"] = {
298194,
298195,
354030,
},
["Verstand invertieren"] = {
298201,
},
["Murlocs, lauft!"] = {
298206,
},
["Übertragungsprotokoll"] = {
298208,
},
["Toxin werfen"] = {
298209,
},
["Gift komprimieren"] = {
298210,
},
["Mit Karten bedeckt"] = {
298211,
},
["Schlickblitz"] = {
298212,
338011,
339925,
},
["Ein riesiger Freund"] = {
298217,
298361,
},
["Erlasskontrolleur"] = {
298218,
},
["8.2 Professions - REUSE ME"] = {
298224,
},
["Trank der umzingelten Stärke"] = {
298225,
298726,
298727,
298728,
},
["Visionseinfrierungseffekt"] = {
298226,
},
["Vision Arc Area Trigger"] = {
298227,
},
["Eye Stalker Cosmetic"] = {
298230,
},
["Summon Prisoners (DNT)"] = {
298232,
326231,
},
["Admiralin Garrick beschwören"] = {
298233,
},
["Corkwächter beschwören"] = {
298234,
},
["Summon Henry Garrick (DNT)"] = {
298235,
},
["Riesenabschied"] = {
298237,
303827,
},
["Interagieren (Symmetrie beschwören)"] = {
298239,
},
["Ogerverkleidung"] = {
298241,
},
["Inkubationsflüssigkeit"] = {
298242,
298306,
298314,
},
["~Untalent Raid"] = {
298243,
},
["~Symmetry Ride"] = {
298248,
},
["Symmetry - Player (Reverse Cast)"] = {
298249,
},
["Aufwertung!"] = {
298253,
},
["Erde besänftigen"] = {
298254,
},
["Müllwürfel tragen"] = {
298258,
310961,
},
["Erlass: Aufgeschobenes Urteil"] = {
298260,
},
["Erlass: Reihen schließen"] = {
298261,
},
["Erlass: Allein stehen"] = {
298262,
},
["Erlass: Gehorsam oder Leid"] = {
298263,
},
["Immunität gegen toxischen Schleim"] = {
298264,
},
["Klarträume"] = {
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
},
["Massiver Stein"] = {
298272,
},
["Dreizack bereitmachen"] = {
298276,
},
["Disqualifiziert"] = {
298293,
326160,
328807,
392728,
},
["Gezeitensteinverbindung"] = {
298294,
},
["Small Fire (Cosmetic) (Smaller) (Duration Short)"] = {
298299,
},
["Schnelle Ströme"] = {
298311,
298341,
304910,
},
["Cancel Auras"] = {
298313,
298315,
305604,
330759,
347989,
},
["Trank der festen Entschlossenheit"] = {
298317,
298744,
298745,
298746,
},
["Geladener Speer"] = {
298320,
328466,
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
["Biolumineszenter Schleim"] = {
298336,
},
["Roboter zermalmen"] = {
298345,
},
["Erinnerung an den Klartraum"] = {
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
["Biolumineszentes Licht"] = {
298358,
298494,
299332,
},
["Ping Followers to Finish"] = {
298359,
},
["Riesen reiten"] = {
298362,
},
["Panzer werfen"] = {
298364,
},
["Geisteinschlag"] = {
298366,
},
["Mollie"] = {
298367,
},
["Send Event - Group Splits Up"] = {
298374,
},
["Schlüsselsteinaffix hinzufügen: Schröpfend"] = {
298378,
},
["[DNT] Reset Chowdown"] = {
298392,
},
["Dunkles Frönen"] = {
298394,
372972,
},
["Prinz Erazmin beschwören"] = {
298395,
},
["Spielercharaktere vor Erlass warnen"] = {
298401,
},
["Spielercharaktere vor fanatischem Ausbruch warnen"] = {
298402,
},
["Unterstützung trifft ein"] = {
298403,
},
["Tollkühne Kraft"] = {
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
["Choose to be Disloyal [DNT]"] = {
298408,
},
["Speak with Thrall Kill Credit [DNT]"] = {
298410,
},
["Macht der Essenz"] = {
298423,
},
["Ei zerschlagen"] = {
298426,
},
["Lebender Saft"] = {
298429,
302659,
},
["Amniotische Spritzer"] = {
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
["Brillanz des Maschinisten"] = {
298431,
298433,
300693,
300718,
300761,
300762,
300769,
300770,
},
["Energieleiste von 'Giftige Welle'"] = {
298432,
298434,
},
["Ozeanische Wiederherstellung"] = {
298437,
298438,
298512,
298515,
300786,
},
["Kraftmultiplikator"] = {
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
["Von Gazlowe beschützt"] = {
298451,
},
["Die Ungezügelte Kraft"] = {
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
["Von Tüftlermeister Oberfunks beschützt"] = {
298454,
},
["Gazlowes Luftangriff"] = {
298460,
},
["Sprühfarbe - Orange"] = {
298469,
},
["[DNT] Arcane State"] = {
298470,
},
["Sprühfarbe - Blau"] = {
298471,
},
["Tiefennatterjunge"] = {
298472,
},
["Wasserfallsturz"] = {
298474,
},
["Remove Gossip from Self [DNT]"] = {
298476,
},
["Trogghelm 2"] = {
298478,
300625,
},
["Troggplunderwaffe 1"] = {
298479,
},
["Troggplunderwaffe 2"] = {
298480,
},
["Troggplunderwaffe 3"] = {
298481,
},
["Trogghelm 3"] = {
298482,
},
["Müllwurfeinschlag"] = {
298483,
},
["Oberfunks' Luftangriff"] = {
298487,
},
["Genn beschwören"] = {
298489,
302562,
302563,
},
["Beschwörung aufrechterhalten: Gezeitensteinangriff"] = {
298492,
},
["Zu uraltem Schutz stürmen"] = {
298496,
},
["Gezeitenstein gesichert"] = {
298500,
303750,
},
["Katapult zerstören"] = {
298501,
},
["[DNT] Ping Kalec 4"] = {
298507,
},
["Ewige Erschöpfung"] = {
298508,
298509,
},
["Gedankentoxin der Aqir"] = {
298510,
298514,
315973,
},
["Stage 2 Area Trigger Loc 1 [DNT]"] = {
298517,
},
["Stage 2 Area Trigger Loc 1 Cancel [DNT]"] = {
298518,
},
["Gunst des Azurschwarms"] = {
298519,
},
["Stage 2 Area Trigger Loc 2 [DNT]"] = {
298520,
},
["Stage 2 Area Trigger Loc 2 Cancel [DNT]"] = {
298521,
},
["Brutstättenhäutung"] = {
298522,
298525,
298526,
},
["Stage 2 Area Trigger Loc 3 [DNT]"] = {
298523,
},
["Stage 2 Area Trigger Loc 3 Cancel [DNT]"] = {
298524,
},
["Boiling Cauldron Phase Aura (DNT)"] = {
298530,
},
["Schwarmführer"] = {
298532,
},
["Für den Schwarm!"] = {
298533,
},
["Transformation: Kalecgos"] = {
298537,
},
["Uralten Schutz entladen"] = {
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
["Gegner besiegt"] = {
298540,
},
["[DNT] Ping Ebonhorn"] = {
298546,
},
["Gewaltiger Inkubator"] = {
298548,
304347,
305347,
},
["Prison Cell Visuals"] = {
298549,
},
["Umarmung des Drachen"] = {
298556,
},
["Anhaltender Nachhall"] = {
298561,
},
["Aufspringender Riss"] = {
298562,
},
["Heftige Beben"] = {
298563,
},
["Macht des Weltenspalters"] = {
298564,
298568,
},
["Uralten Schutz aufladen"] = {
298567,
},
["Ausgelaugte Seele"] = {
298569,
339251,
},
["Troggplunderwaffe 4"] = {
298570,
},
["Gummi geben"] = {
298571,
299085,
},
["Tektonischer Sturm"] = {
298572,
},
["Frostlanze"] = {
298574,
299222,
299235,
299414,
356414,
},
["Larry Test Polymorph Centaur"] = {
298575,
},
["Irdene Resonanz"] = {
298576,
298578,
},
["Schutz entladen"] = {
298577,
},
["Ausgrabung beenden"] = {
298579,
},
["Erschüttern der Fundamente"] = {
298581,
298582,
338252,
338266,
385513,
385514,
},
["Zurückschlagen"] = {
298584,
298585,
},
["Burnout Visuals"] = {
298586,
},
["Mount Construction Tracking Quest 1 (no Phase Shift)"] = {
298589,
},
["Totemschmettern"] = {
298590,
},
["Konduktivität"] = {
298591,
298592,
298593,
1270723,
},
["Leuchtender Stachel"] = {
298594,
298595,
305337,
305404,
},
["Zharessas böser Blick"] = {
298599,
299413,
},
["Schmelztiegel der Flammen"] = {
298601,
298603,
298604,
298605,
},
["Arcane Ritual (DNT)"] = {
298608,
},
["Elektrische Aura"] = {
298612,
},
["Vantusrune: Abyssalkommandantin Sivara"] = {
298622,
298629,
},
["Abklingzeit"] = {
298624,
353098,
374398,
436186,
436193,
436194,
},
["Vantusrune: Ewiger Palast"] = {
298625,
298639,
298647,
298648,
},
["Vantusrune: Azsharas Glanz"] = {
298631,
298640,
},
["Vantusrune: Schwarzwasserungetüm"] = {
298632,
298642,
},
["Vantusrune: Lady Aschenwind"] = {
298633,
298643,
},
["Vantusrune: Orgozoa"] = {
298635,
298644,
},
["Vantusrune: Der Hofstaat der Königin"] = {
298636,
298645,
},
["Vantusrune: Za'qul, Vorbote von Ny'alotha"] = {
298637,
298646,
},
["Save Baine Credit [DNT]"] = {
298638,
},
["Erholsame Flut"] = {
298641,
305451,
},
["Verderbtes Becken"] = {
298649,
},
["Instabiles Terrain"] = {
298650,
},
["Kill Credit: Attrition"] = {
298652,
298653,
298673,
},
["Behandeln"] = {
298668,
354278,
445523,
},
["Ersuchen"] = {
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
["Kostenlose Ersatzteile"] = {
298678,
},
["[DNT] Channel Necro Directed"] = {
298679,
},
["Thermische Harmonie"] = {
298685,
},
["Flüssigkeiten absorbieren"] = {
298689,
},
["Ketten der Knechtschaft"] = {
298691,
298701,
298704,
298770,
},
["Ahunes Segen"] = {
298692,
},
["Spulenträgerstromschlag"] = {
298695,
},
["Coilbearer Zap Visual"] = {
298696,
},
["Verderbter Elementar"] = {
298697,
299447,
},
["Vision of Perfection - DPS/Tank Test"] = {
298698,
},
["Vision of Perfection - healer Test"] = {
298699,
},
["Metalldetektor"] = {
298700,
},
["Wirbelströmungsgenerator"] = {
298703,
},
["Credit Counter"] = {
298708,
},
["Jägerkiller besiegt"] = {
298709,
},
["Zusätzliche Sauerstoffversorgung"] = {
298710,
},
["Bereit mit Eimer"] = {
298711,
},
["[DNT] Unearthing"] = {
298714,
},
["Kill Credit - Ritual Complete"] = {
298715,
},
["Hymne des Kampfes"] = {
298717,
},
["Megatazer"] = {
298718,
302681,
302682,
302687,
304452,
304465,
},
["Kräftigendes Gebrüll"] = {
298719,
},
["[DNT] Skeleton Break"] = {
298720,
},
["Zwielichtpulver"] = {
298721,
},
["Gezeitenverzauberung"] = {
298722,
},
["Spielerinteraktionen nach 1 Sek. aktualisieren"] = {
298724,
},
["Theronar beschwören"] = {
298733,
},
["Drache hat angegriffen"] = {
298753,
},
["Drachenangriff"] = {
298755,
},
["Erdbebenüberladung"] = {
298765,
},
["Berge werden stürzen"] = {
298767,
381726,
},
["Beherrschendes Stampfen"] = {
298774,
},
["General Trigger 50 to Theronar"] = {
298779,
},
["Target Dummy"] = {
298784,
},
["Azeritschutz"] = {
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
["Arkane Kugeln"] = {
298787,
385971,
385974,
386544,
387691,
396817,
},
["Astrales Phantasma"] = {
298789,
},
["Vielseitiger Trübopal"] = {
298794,
},
["[DNT] Drowned Spirit"] = {
298795,
},
["Spiegelnder Sandspinell"] = {
298796,
},
["Meisterlicher Meerescassis"] = {
298797,
},
["Tödlicher Lavalazuli"] = {
298798,
},
["Leviathanauge der Stärke"] = {
298799,
},
["Leviathanauge der Beweglichkeit"] = {
298800,
},
["Leviathanauge der Intelligenz"] = {
298801,
},
["Geheimnis der lebenden Flamme"] = {
298803,
},
["Fleischhaufen beschwören"] = {
298804,
298809,
298817,
},
["Von Flammen verschlungen"] = {
298806,
298810,
298811,
298813,
422641,
},
["Totstellen mit Spezialanimationen"] = {
298807,
328382,
},
["Drachenangriffsteleport"] = {
298808,
},
["[DNT] Objective 01 Participation"] = {
298812,
298814,
},
["[DNT] Ping Spirits"] = {
298815,
},
["[DNT] Credit - Objective 01"] = {
298818,
},
["Schutz schänden"] = {
298822,
298824,
298825,
298868,
},
["Notfallantigravitationsgerät"] = {
298823,
},
["Krelun Anima gewähren"] = {
298827,
},
["Krelun"] = {
298828,
},
["Leerenumwandlung"] = {
298829,
},
["Drachenangriff abgeschlossen"] = {
298830,
},
["Elektrisches Gleiten"] = {
298833,
298849,
298881,
298882,
298888,
298889,
298890,
},
["Tour beenden"] = {
298834,
298944,
299125,
},
["Großes Fläschchen der Ströme"] = {
298836,
298842,
298843,
298845,
},
["Großes Fläschchen der unendlichen Tiefe"] = {
298837,
298846,
298847,
298848,
},
["Großes Fläschchen des weiten Horizonts"] = {
298839,
298850,
298851,
298852,
},
["Großes Fläschchen des Tiefensogs"] = {
298841,
298853,
298854,
298855,
},
["Peitschende Tentakel"] = {
298856,
298857,
298866,
312258,
},
["Geschändeter Schutz"] = {
298858,
},
["Großes mystisches Fläschchen"] = {
298859,
},
["Großer mystischer Kessel"] = {
298860,
298861,
298862,
298863,
298864,
},
["Meeressimulator"] = {
298869,
},
["Sturmreißen"] = {
298870,
},
["Schamanen binden"] = {
298871,
306322,
306323,
306324,
306325,
},
["Klagender Schrei"] = {
298872,
298876,
},
["BfA 8.2 Patch Quest Launch"] = {
298879,
},
["Gila Kurzschluss - Notizen machen"] = {
298880,
},
["Chiffre des Scharfsehers"] = {
298883,
},
["Geschenk des Scharfsehers"] = {
298884,
},
["Anrufung des Scharfsehers"] = {
298885,
},
["Mythos des Scharfsehers"] = {
298886,
},
["Ultimatum des Scharfsehers"] = {
298887,
},
["Alles verschlingender Feuersturm"] = {
298891,
298905,
298963,
},
["Knisterndes Maul"] = {
298893,
},
["Temp Scene (DNT)"] = {
298896,
},
["Starthilfe"] = {
298897,
299112,
},
["Ab die Post!"] = {
298898,
298900,
},
["Light Fog (DNT)"] = {
298899,
},
["Nekrotische Tarnung"] = {
298906,
306095,
},
["Winde des Widerstands"] = {
298910,
},
["Geschmolzener Schock"] = {
298911,
},
["Blingtron 7000"] = {
298926,
298930,
},
["Massenmahlung - Zin'anthiden"] = {
298927,
},
["Freund-/Feinderkennung"] = {
298928,
},
["Tiefrote Tinte"] = {
298929,
},
["Herzschmiede von Azeroth aktivieren"] = {
298931,
},
["Verstopfen"] = {
298933,
},
["Elementarerscheinung"] = {
298934,
},
["Raliawächter beschwören"] = {
298937,
},
["Feuerbarriere versiegeln"] = {
298939,
},
["Bolzenbrecher"] = {
298940,
298942,
},
["Ping Rupert and Ralia"] = {
298941,
},
["Dampffontäne"] = {
298943,
},
["Scherenknall"] = {
298945,
},
["Das Gesetz der Straße"] = {
298946,
298947,
298957,
},
["Einfache K'thirverkleidung"] = {
298948,
},
["Elektromagnetische Widerstände"] = {
298950,
},
["Einhüllende Brise"] = {
298951,
},
["Ignanische Oblation"] = {
298952,
},
["Tierische Raserei"] = {
298954,
},
["Tiefentaucher"] = {
298955,
},
["Ätzende Eruption"] = {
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
449734,
452806,
462555,
1290154,
},
["~Flag Tracking Quest~"] = {
298959,
299135,
302637,
},
["Beanspruchen..."] = {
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
["Gehärteter Kriegspanzer"] = {
298966,
298968,
},
["Pristy - Advice - Angry (JDA)"] = {
298970,
},
["~Nazjatar Intro Movie~"] = {
298972,
298976,
299078,
299079,
299081,
},
["Richter halten"] = {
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
["~UseStanding~"] = {
298986,
},
["Ertrunkener Himmel"] = {
298988,
},
["Rufende Tiefen"] = {
298989,
298990,
},
["Im Feuer geläutert"] = {
298991,
},
["Abyssischer Alchemistenstein"] = {
298995,
},
["Zermalmender Alchemistenstein"] = {
298996,
},
["Erwachter Alchemistenstein"] = {
298997,
},
["Osmenitbeinschützer"] = {
298998,
},
["Verstärkte Osmenitbeinschützer"] = {
298999,
},
["Bebänderte Osmenitbeinschützer"] = {
299000,
},
["Osmenitgürtung"] = {
299001,
},
["Verstärkte Osmenitgürtung"] = {
299002,
},
["Bebänderte Osmenitgürtung"] = {
299003,
},
["Abyssische synthetische Augengläser"] = {
299004,
},
["3R-WAC-HT3 synthetische Augengläser"] = {
299005,
},
["Aufgeladene 3R-WAC-HT3 synthetische Augengläser"] = {
299006,
},
["Abyssische zahnradgetriebene Schutzbrille"] = {
299007,
},
["3R-WAC-HT3 zahnradgetriebene Schutzbrille"] = {
299008,
},
["Aufgeladene 3R-WAC-HT3 zahnradgetriebene Schutzbrille"] = {
299009,
},
["Abyssische bionische Zweistärkenbrille"] = {
299010,
},
["3R-WAC-HT3 bionische Zweistärkenbrille"] = {
299011,
},
["Aufgeladene 3R-WAC-HT3 bionische Zweistärkenbrille"] = {
299012,
},
["Abyssische orthogonale Optik"] = {
299013,
},
["3R-WAC-HT3 orthogonale Optik"] = {
299014,
},
["Aufgeladene 3R-WAC-HT3 orthogonale Optik"] = {
299015,
},
["Leviathanaugenring"] = {
299016,
},
["Zermalmender Leviathanaugenring"] = {
299017,
},
["Erwachter Leviathanaugenring"] = {
299018,
},
["Sedimentlederstiefel"] = {
299019,
},
["Verstärkte Sedimentstiefel"] = {
299020,
},
["Bebänderte Sedimentstiefel"] = {
299021,
},
["Sedimentledergamaschen"] = {
299022,
},
["Verstärkte Sedimentgamaschen"] = {
299023,
},
["Bebänderte Sedimentgamaschen"] = {
299024,
},
["Klippenschuppenstiefel"] = {
299025,
},
["Verstärkte Klippenschuppenstiefel"] = {
299026,
},
["Bebänderte Klippenschuppenstiefel"] = {
299027,
},
["Klippenschuppenbeinschützer"] = {
299028,
},
["Verstärkte Klippenschuppenbeinschützer"] = {
299029,
},
["Bebänderte Klippenschuppenbeinschützer"] = {
299030,
},
["Vergoldete Seetuchhandschuhe"] = {
299031,
},
["Verstärkte Seetuchhandschuhe"] = {
299032,
},
["Bebänderte Seetuchhandschuhe"] = {
299033,
},
["Vergoldete Seetuchbundhosen"] = {
299034,
},
["Verstärkte Seetuchbundhosen"] = {
299035,
},
["Bebänderte Seetuchbundhosen"] = {
299036,
},
["Vollgas"] = {
299037,
299043,
},
["Reset Choice Quest [DNT]"] = {
299040,
},
["Synapsenschaltkreisübernahme"] = {
299042,
},
["Construction - Gears Visual - Flame Turret"] = {
299044,
},
["Construction - Gears Visual - Launch Pad"] = {
299045,
},
["Subroutine: Defragmentierung"] = {
299047,
},
["Herz der Schmiede"] = {
299049,
299050,
},
["Scene Linger (DNT)"] = {
299052,
305665,
306153,
306288,
344301,
344303,
344385,
344934,
354006,
357533,
361474,
},
["Vektoranalyse"] = {
299053,
299054,
},
["Subroutine: Rekalibrierung"] = {
299062,
299064,
},
["Wasser verzaubern"] = {
299068,
299069,
299272,
},
["Scene Delay"] = {
299070,
},
["Q:56043 abbrechen"] = {
299071,
299073,
299074,
},
["Weiter"] = {
299077,
},
["[DNT] 8.1.5 Outland Shadowmoon Valley Hotfix for Kul Tiran Netherwing Rep Bug WOW8-91333 (ELM)"] = {
299082,
},
["Arachnoider Blitz"] = {
299086,
},
["Schockierend effektiv"] = {
299087,
},
["Anlocken"] = {
299089,
299094,
302141,
303223,
303224,
303759,
303797,
303799,
303801,
342166,
342167,
342187,
342196,
343417,
343420,
343422,
343423,
468399,
1232309,
1234073,
1261697,
1261702,
},
["Territoriale Kontrolle"] = {
299090,
},
["Flug nach Revendreth"] = {
299092,
344599,
},
["Gleißende Wut"] = {
299093,
},
["Zitterstachelklacker"] = {
299100,
},
["Zauberstab der Absorption"] = {
299101,
},
["Nach links stoßen"] = {
299103,
},
["Wurmlochgenerator: Kul Tiras"] = {
299105,
},
["Wurmlochgenerator: Zandalar"] = {
299106,
},
["Kugel der Vernichtung"] = {
299108,
299110,
299111,
},
["Nach rechts stoßen"] = {
299113,
},
["Q:56044 abbrechen"] = {
299116,
299117,
299118,
},
["Flug zur Bastion"] = {
299119,
344595,
},
["Flug nach Maldraxxus"] = {
299120,
334503,
344589,
},
["Flug zum Ardenwald"] = {
299121,
344600,
},
["Speak with Lor'themar Credit [DNT]"] = {
299122,
},
["20% Wrapper - Rustbolt Rebellion"] = {
299123,
},
["5% Wrapper - Rustbolt Rebellion"] = {
299124,
},
["Schwarzmarktbotverkleidung"] = {
299126,
},
["Verschlüsseltes Schwarzmarktfunkgerät"] = {
299127,
299128,
300275,
},
["Alternative Zukunft"] = {
299129,
},
["NRG-100 Interact Creature Visuals"] = {
299130,
},
["Iziars Monorad beschwören"] = {
299132,
},
["Modell W fahren"] = {
299134,
},
["Anim Replacement - Gnome Bar"] = {
299136,
},
["Datenbanken scannen"] = {
299140,
299143,
},
["GLOBAL - Hide Players (DNT)"] = {
299141,
322722,
},
["Immun"] = {
299144,
1310611,
},
["Unnatürliche Kraft"] = {
299150,
299151,
},
["Friedensbewahrer von Mechagon"] = {
299158,
},
["Schrottgeschmiedete Mechaspinne"] = {
299159,
},
["Rauchwolkenpunkt ausschließen"] = {
299160,
299162,
},
["[DNT] Conversation: Ebonhorn"] = {
299161,
},
["Condition Aura - The Dragon's Spine"] = {
299163,
},
["Instabiles Arkana"] = {
299165,
299166,
382055,
1232900,
},
["Plasmaimpuls"] = {
299167,
},
["Sandschlag"] = {
299169,
},
["Rostbolzenresistor"] = {
299170,
},
["Gelées kombinieren"] = {
299176,
299177,
},
["Vision von N'Zoth"] = {
299184,
306114,
307237,
307254,
308880,
318448,
1243106,
1243114,
},
["Ansturmpunkt für Mechamotorrad ausschließen"] = {
299185,
299187,
},
["Experimentelles Abenteureraccessoire"] = {
299186,
299536,
299537,
},
["Undurchdringlich"] = {
299189,
331036,
},
["Auftrag des Champions"] = {
299190,
299191,
299195,
299197,
},
["Schmetterklinge"] = {
299192,
},
["Macht des Nebels"] = {
299196,
},
["Kondensatorschlag"] = {
299198,
},
["Flugmodus kalibrieren"] = {
299199,
},
["Plasmaschweißer"] = {
299201,
299210,
},
["_JKL - ChangeVehicleTest - Ride"] = {
299202,
},
["Pakt der Kyrianer"] = {
299204,
299294,
},
["Pakt der Venthyr"] = {
299205,
299295,
},
["Pakt der Nachtfae"] = {
299206,
299351,
},
["Pakt der Nekrolords"] = {
299207,
299352,
},
["Prügelpanzer"] = {
299208,
299209,
299211,
},
["Vision der Leere"] = {
299218,
299225,
299227,
299234,
299278,
},
["[DNT] Objective 02 Participation"] = {
299228,
299229,
},
["[DNT] Rune Tracker"] = {
299230,
299233,
},
["[DNT] Check Runes"] = {
299231,
},
["[DNT] Credit - Objective 02"] = {
299232,
},
["Cosmetic - Void Conduit Influence"] = {
299244,
},
["Aufräumen: Auren abbrechen"] = {
299245,
},
["[DNT] Carry Weapons"] = {
299247,
},
["Leidet!"] = {
299249,
},
["Erlass der Königin"] = {
299250,
302161,
302266,
302267,
},
["Gehorcht!"] = {
299251,
},
["Marsch!"] = {
299252,
303480,
305387,
305399,
},
["Stillgestanden!"] = {
299253,
305488,
305499,
},
["Seite an Seite!"] = {
299254,
},
["Allein stehen!"] = {
299255,
305365,
},
["Cosmetic - SitGround and Drink Breakable (Kaja Cola)"] = {
299262,
},
["Aura der Fahrzeugführung"] = {
299263,
},
["Sanktion"] = {
299276,
},
["Geröstet"] = {
299284,
},
["Zeitverschiebung ausblenden"] = {
299285,
},
["Leichte Monelithufplatten"] = {
299291,
},
["Raumwelle"] = {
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
["Fragment der Leere"] = {
299327,
299394,
299395,
299401,
},
["[DNT] Keg Tapping"] = {
299339,
},
["Okto-Griff"] = {
299379,
},
["Victory Scene (DNT)"] = {
299380,
},
["Und auch noch ein Hai!"] = {
299381,
},
["Galvanisierender Nimbus"] = {
299388,
299389,
},
["Fog Cloud [DNT]"] = {
299390,
},
["Ruf des Feuers"] = {
299391,
378255,
},
["Ruf des Blitzes"] = {
299392,
1261948,
1262702,
},
["Burning Embrace"] = {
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
["Pulsierender Schatten"] = {
299412,
299435,
428510,
},
["Geladene Spule"] = {
299415,
299416,
299417,
301689,
301691,
301692,
456617,
456619,
},
["Ruf des Ozeans"] = {
299418,
299421,
299427,
299555,
},
["Flammenlanze"] = {
299419,
},
["Sprung aus dem Rauch"] = {
299420,
},
["Elektrisches Gleiten aus dem Rauch"] = {
299422,
},
["Gefrorenes Sperrfeuer"] = {
299423,
299424,
299425,
299426,
299532,
392493,
392496,
392498,
1223020,
1223021,
1223024,
},
["Fehlfunktion: Servoversagen!"] = {
299431,
},
["Fehlfunktion: Inhibitorversagen!"] = {
299432,
},
["Wütendes Stampfen"] = {
299434,
299806,
299807,
440448,
1290643,
},
["Fehlfunktion: Kritisches Versagen!"] = {
299437,
},
["Geschützter Erlass"] = {
299440,
},
["Cosmetic - Chef's Hat visual for Ogres"] = {
299441,
},
["Totem Of Concealment Area Trigger Cancel [DNT]"] = {
299442,
},
["Abwehrschild"] = {
299443,
396964,
},
["Bienenaugenbrille"] = {
299445,
},
["[DNT] Despawn Stalker"] = {
299446,
},
["Verschrotter"] = {
299449,
299450,
},
["Subroutine: Notreparatur"] = {
299453,
},
["Erdbebenaufwertungen"] = {
299454,
},
["Replikationsprotokoll"] = {
299455,
},
["Pylon 1"] = {
299456,
},
["Zerlegungsprotokoll"] = {
299457,
301990,
},
["Mogustatue"] = {
299461,
},
["Regenerative Kondensatoren"] = {
299467,
},
["Arkane Klingen"] = {
299468,
299470,
},
["Reißender Schlitzer"] = {
299474,
},
["K.A.P.0.T.T."] = {
299475,
299477,
299479,
},
["Pylon 2"] = {
299476,
},
["Muschelfleisch platzieren"] = {
299478,
},
["Ping Green Drakes"] = {
299480,
},
["Titanische Aufladung"] = {
299481,
299493,
299614,
},
["Kein Zutritt"] = {
299482,
304396,
},
["Around Front Door (DNT)"] = {
299483,
},
["Around Cooking Area (DNT)"] = {
299486,
},
["Kräuterkundetechnik: Zin'anthide (Rang 3)"] = {
299487,
306371,
306372,
},
["Pylon 3"] = {
299488,
},
["Schussspurt"] = {
299496,
299497,
299500,
},
["Technotrip"] = {
299498,
},
["Klingenkämpfer Inowari"] = {
299501,
299896,
},
["Nanoschlitzer"] = {
299502,
},
["[DNT] Ping Stalker"] = {
299505,
325615,
335824,
},
["Schrottexplosion"] = {
299535,
302178,
},
["Abbauverfahren: Osmenitvorkommen (Rang 3)"] = {
299543,
306361,
306362,
},
["Ping Kalec"] = {
299547,
300213,
},
["Teleport: Stock I"] = {
299548,
},
["Statue bewegen"] = {
299549,
299553,
},
["Erste Position"] = {
299556,
},
["Zweite Position"] = {
299558,
},
["Dritte Position"] = {
299561,
},
["Schrottgranaten"] = {
299562,
},
["Zorn des Kommandanten"] = {
299563,
299575,
},
["Arcane Beam A to B [DNT]"] = {
299567,
},
["Schriftrolle überbordender Macht"] = {
299569,
299576,
299577,
299589,
299693,
300366,
300384,
},
["Arkane Teleportation"] = {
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
["Arcane Beam B to C [DNT]"] = {
299571,
},
["Arcane Beam C to D [DNT]"] = {
299573,
},
["Arcane Beam D to A [DNT]"] = {
299574,
},
["Warten"] = {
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
1290160,
},
["Uralte Rückstände"] = {
299585,
301759,
301764,
},
["Quallensprung"] = {
299586,
299592,
},
["Nekrotischer Nebel"] = {
299590,
},
["Schleier der Angst"] = {
299591,
299616,
},
["Tor der Angst"] = {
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
["Krokodil"] = {
299618,
},
["~Summon Horrific Add in Fear Realm~"] = {
299621,
},
["Verderbnis töten"] = {
299622,
},
["Getriebeprüfer Radstern"] = {
299623,
},
["Killekille"] = {
299626,
},
["Prismatic Barrier, Cosmetic [DNT]"] = {
299627,
},
["Sieg in der Schlacht um Nazjatar"] = {
299631,
299632,
},
["~Nazjatar PvP Event Intro Music Alliance"] = {
299645,
},
["~Nazjatar PvP Event Intro Music Horde"] = {
299646,
},
["Niederlage in der Schlacht um Nazjatar"] = {
299647,
299648,
},
["Ölstrahl"] = {
299650,
},
["Wildes Granatenschießen"] = {
299654,
299655,
},
["[DNT] Lantern Tracker"] = {
299656,
},
["[DNT] Check Lanterns"] = {
299657,
},
["[DNT] Credit - Objective 03 Complete"] = {
299658,
},
["Abbauverfahren: Osmenitflöz (Rang 3)"] = {
299659,
306363,
306364,
},
["Nefarian"] = {
299660,
},
["Vertrag: Ankoaner"] = {
299661,
299665,
299666,
299667,
},
["Vertrag: Die Entfesselten"] = {
299662,
299668,
299669,
299670,
},
["Wässrige Nahrung"] = {
299663,
},
["Vertrag: Der Rostbolzenwiderstand"] = {
299664,
299671,
},
["Vertrag: Rajani"] = {
299672,
308188,
},
["Vertrag: Abkommen von Uldum"] = {
299673,
308189,
},
["xxxDummy Visual Spell"] = {
299690,
},
["Jetpack (mit Flammen + Animationen)"] = {
299692,
},
["Permanentes Totstellen (Ertrunken 0%)"] = {
299700,
},
["Dunkle Passage"] = {
299702,
299703,
299705,
299706,
},
["Portal wählen"] = {
299711,
},
["Präz befehligen"] = {
299715,
},
["Yu'lons Gunst"] = {
299725,
299810,
},
["Xuens Gunst"] = {
299727,
299853,
},
["Niuzaos Gunst"] = {
299728,
299812,
},
["~Animate Custom~"] = {
299729,
},
["Cosmetic - Hold Salute (Gnome)"] = {
299730,
},
["Wahl der Erhabenen"] = {
299732,
},
["Beute beschwören"] = {
299733,
457429,
463997,
1240118,
},
["Symmetrie beschwören"] = {
299735,
299736,
299737,
},
["Doppelschnitt"] = {
299742,
},
["Meeresklinge"] = {
299743,
},
["Gesang der Ankoaner"] = {
299744,
},
["Tiefer Stich"] = {
299750,
},
["Hakenspeer"] = {
299751,
299799,
},
["Aalfalle"] = {
299752,
299802,
304211,
},
["Große Aalfalle"] = {
299753,
299803,
},
["Tiefenpirscheraura"] = {
299754,
304212,
},
["Taifunvortex"] = {
299755,
299804,
304222,
},
["Wellentanz"] = {
299756,
299826,
304225,
},
["Heilumschlag"] = {
299757,
},
["Verjüngungswickel"] = {
299758,
},
["Blähkorallentarnung"] = {
299759,
},
["Parierschild der Zanj'ir"] = {
299762,
},
["Gezeitenkristall"] = {
299764,
},
["Glücksbringende Schnappdrachenklaue"] = {
299766,
},
["Sinn für Strategie"] = {
299767,
299872,
},
["Tückischer Stich"] = {
299768,
449768,
},
["Kinnhaken"] = {
299769,
299871,
},
["Flossen der Tiefen"] = {
299770,
},
["Tiefenzähne"] = {
299771,
},
["Tsunamischmettern"] = {
299772,
299904,
},
["Muschelkrachen"] = {
299773,
},
["Schalenkrachen"] = {
299774,
},
["Seepockenanhänger"] = {
299776,
},
["Gezeitenregen"] = {
299779,
299880,
299899,
},
["Großer Platscher"] = {
299780,
387719,
458166,
},
["Salzblitz"] = {
299781,
},
["Steinbesetzter Panzer"] = {
299783,
},
["Stärke des Alchemisten"] = {
299788,
},
["Beweglichkeit des Alchemisten"] = {
299789,
},
["Intelligenz des Alchemisten"] = {
299790,
},
["Geheime Verzögerung"] = {
299793,
},
["Hat Daten"] = {
299794,
299795,
299797,
368221,
},
["Datenbanken leer"] = {
299796,
},
["Azsharas Gunst"] = {
299808,
},
["Sedimentatem"] = {
299809,
299811,
},
["Murlocträger"] = {
299814,
1287350,
},
["[DNT] Teleport - Halls of Origination"] = {
299816,
306696,
},
["Letzter Pylon"] = {
299817,
299916,
},
["[DNT] Ping Wolf"] = {
299820,
},
["Korrodierte Fangzähne"] = {
299821,
},
["Wolfsverwandlung"] = {
299823,
},
["Netz fallen lassen"] = {
299827,
},
["Gletscherausbruch"] = {
299828,
299844,
299854,
},
["[DNT] Flag Tracking Quest: Talked to Barry"] = {
299829,
},
["Test (DNT)"] = {
299840,
310966,
374325,
1285448,
},
["Motospinnenreplikator"] = {
299841,
299842,
299847,
301499,
},
["Rostbolzenbanner"] = {
299846,
},
["Klarheit der Erhabenen"] = {
299849,
},
["Gefrorener Dorn"] = {
299850,
},
["[DNT] Credit - Objective Complete"] = {
299851,
313446,
315449,
},
["Xuen beschwören"] = {
299852,
},
["Geléemagnet"] = {
299858,
},
["Sichtfeld"] = {
299860,
299862,
447227,
},
["Verbessertes Abenteureraccessoire"] = {
299864,
},
["Gedankenfalle"] = {
299865,
299866,
299867,
299870,
304342,
304343,
304346,
304350,
},
["Play Exit RTC Alliance [DNT]"] = {
299868,
},
["Portal: Nazjatar"] = {
299873,
300292,
},
["Portaleffekt: Nazjatar"] = {
299874,
300293,
},
["Ankunft im Hafen"] = {
299877,
},
["Schutz der Macht anstürmen"] = {
299886,
},
["N'Zoths Schutz"] = {
299898,
301799,
},
["Ausruhen anwenden"] = {
299902,
344344,
384058,
1283251,
},
["Fusionsverbrennung"] = {
299905,
299906,
},
["Fake Rock - Player (Reverse Cast)"] = {
299907,
},
["Ohren aufsperren"] = {
299908,
},
["Logikleitring der Wartung"] = {
299909,
},
["Neustartendes Bitband"] = {
299910,
301861,
},
["Kill Credit - Mechanized Chest"] = {
299912,
},
["Frenetischer Ansturm"] = {
299914,
299915,
299917,
300550,
},
["Energiegeladenen Mechanoroder beschwören"] = {
299920,
},
["Spielercharakter ist in der Nähe der Herzschmiede"] = {
299921,
},
["Energiegeladenen Rostbot beschwören"] = {
299924,
},
["Neutralisierungsstoß"] = {
299925,
},
["Energiegeladene Motospinne beschwören"] = {
299926,
299927,
},
["Abyssische Alchemie"] = {
299928,
},
["Ochsenbarriere"] = {
299929,
},
["Schalter"] = {
299945,
311809,
},
["Trümmer des Königs"] = {
299950,
},
["Außerordentliches Abenteureraccessoire"] = {
299952,
},
["Interagieren (mit Jetpack zum U-Boot-Deck fliegen)"] = {
299953,
},
["Vor der Königin verneigen"] = {
299963,
299964,
},
["Brackexplosion"] = {
299965,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
