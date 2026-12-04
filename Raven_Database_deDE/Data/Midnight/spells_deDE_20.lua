local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "deDE" then return end

local spells = {
["Der Dunkelheit hingeben"] = {
1259090,
1259091,
},
["[DNT]Summon 1"] = {
1259094,
1259098,
},
["[DNT]Summon 3"] = {
1259099,
},
["[DNT]Summon 5"] = {
1259100,
},
["Ritus der Schmerzen"] = {
1259102,
},
["Wickel des kosmischen Wahnsinns"] = {
1259103,
1259153,
1263475,
},
["Zellmarkierung"] = {
1259105,
1259106,
1259107,
1259117,
},
["[DNT] Replace Auto Attack"] = {
1259108,
},
["[DNT]Player Update Interaction"] = {
1259114,
},
["[DNT] Alnsight Cosmetic Alpha"] = {
1259121,
},
["Knochensplitterhieb"] = {
1259122,
},
["Start Tailoring Missile [DNT]"] = {
1259123,
},
["Ursporenexplosion"] = {
1259128,
1259130,
},
["Geschenkzustellung!"] = {
1259131,
},
["Hängelampe des Mechanikers aus Lorenhall sammeln"] = {
1259136,
},
["Flurwandleuchte aus Lorenhall sammeln"] = {
1259137,
},
["Fass aus Silbermond sammeln"] = {
1259138,
},
["Apfelbaum aus Elwynn sammeln"] = {
1259139,
},
["Aus der Tür ziehen"] = {
1259140,
},
["Der letzte Kern"] = {
1259144,
},
["Seuchengalle"] = {
1259145,
},
["[DNT] Bunny Stacking Aura"] = {
1259150,
1260625,
1282582,
},
["Unstick Ogre (DNT)"] = {
1259151,
},
["Plans (DNT)"] = {
1259152,
},
["Schachzug des Herausforderungsmittlers"] = {
1259156,
},
["Ein fröhliches Geschenk einpacken"] = {
1259157,
},
["[DNT] Challenge Cancel"] = {
1259159,
},
["[DNT][No Visual]Water Jet"] = {
1259160,
1280320,
},
["Apfelbaum der Gründerspitze sammeln"] = {
1259161,
},
["Federgetriebenen Pfeil sammeln"] = {
1259162,
},
["Ahnenbrunnen aus Zul'Aman sammeln"] = {
1259163,
},
["Brunnen der Amani sammeln"] = {
1259164,
},
["Elegante Tischlampe sammeln"] = {
1259165,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Bowl01.m2"] = {
1259166,
},
["Geläuterte Trollschleife sammeln"] = {
1259167,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack05.m2"] = {
1259168,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle02.m2"] = {
1259169,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle03.m2"] = {
1259170,
},
["Duplikat"] = {
1259171,
1259173,
1259174,
1259175,
},
["[DNT] Control Metal Foozle"] = {
1259177,
1264203,
},
["[DNT] Puppeteered"] = {
1259178,
1260020,
1260054,
1264015,
1264284,
1265083,
},
["[DNT] Q02 A+B Complete"] = {
1259179,
},
["Oger-\"Kopfstoß\""] = {
1259180,
},
["Haranir - Verbündetes Volk - Kein Reittier"] = {
1259181,
},
["Kryoexplosion"] = {
1259185,
1259187,
1259188,
1259198,
1259199,
1259202,
},
["Teleportieren: Silbermond"] = {
1259190,
},
["Destroy Envelope (DNT)"] = {
1259191,
},
["Drakonisches Nistbett"] = {
1259195,
},
["[DNT] Fatal Strike - Knockback"] = {
1259203,
},
["Phase Transition P4 Fail State"] = {
1259204,
},
["Kryofleck"] = {
1259205,
1264695,
},
["Zedlingwoge"] = {
1259206,
},
["Phasenwaten"] = {
1259207,
},
["Highlight Whirling Surge (DNT)"] = {
1259208,
},
["Teuflische Wiederbelebung"] = {
1259209,
},
["Heilige Kugeln beschwören"] = {
1259211,
},
["Highlight Surge Forward (DNT)"] = {
1259214,
},
["Highlight Skyward Ascent (DNT)"] = {
1259215,
},
["[DNT] Fatal Strike - Jump Charge"] = {
1259217,
},
["Verschlingender Blitz"] = {
1259218,
},
["[DNT] Fatal Strike - Jump Charge 02"] = {
1259219,
},
["Knardinköpfe sammeln"] = {
1259222,
},
["Gletscherverteidigung"] = {
1259223,
},
["Generic - No Healing Passive"] = {
1259224,
},
["Umbralentladung"] = {
1259227,
},
["Marktzelt aus Valdrakken"] = {
1259233,
},
["Runder drakonischer Teppich"] = {
1259247,
},
["Zugriff auf Phase B"] = {
1259248,
},
["In Phase B"] = {
1259249,
},
["[dnt] Boss Pull Ping AoE Ping (DAS)"] = {
1259250,
},
["Gnomischen Teslaturm sammeln"] = {
1259251,
},
["Mondklammersäckchen sammeln"] = {
1259252,
},
["Tischlampe des Inkontinental sammeln"] = {
1259253,
},
["In Phase C"] = {
1259258,
},
["Zugriff auf Phase C"] = {
1259259,
},
["Eiternde Leerewunden"] = {
1259260,
1259402,
},
["In Phase D"] = {
1259261,
},
["Zugriff auf Phase D"] = {
1259262,
},
["Mördergassenmesser"] = {
1259264,
1259504,
},
["Spektralstöße"] = {
1259270,
1259274,
},
["Halbwegs stabilisierter Arkanokristall"] = {
1259273,
1259503,
},
["Notheilmittel"] = {
1259276,
1259508,
},
["Ungeschützte Schwachstelle"] = {
1259278,
},
["Flinkschlagphiole der Mördergasse"] = {
1259280,
1259591,
},
["Portal to the Isle of Thunder [DNT]"] = {
1259281,
},
["[DNT] Grant Item"] = {
1259282,
1299787,
},
["Schrecken der Weltenseele"] = {
1259283,
},
["Wind Cast [DNT]"] = {
1259285,
},
["Langsame Erholung"] = {
1259287,
},
["Kosmische Injektion"] = {
1259291,
},
["Vaelgors letztes Starren"] = {
1259293,
},
["[DNT]Vehicle Tracking Aura"] = {
1259295,
1259296,
},
["Mitternachtskugeln"] = {
1259298,
},
["Eisenkronleuchter der Klingenschlucht sammeln"] = {
1259312,
},
["Stoffband des Raumgängers"] = {
1259314,
},
["Tiefhängenden Eisenkronleuchter der Klingenschlucht sammeln"] = {
1259315,
},
["Kleines zackiges Rankgerüst aus Orgrimmar sammeln"] = {
1259316,
},
["Versuchung des Risswanderers"] = {
1259317,
},
["Kanu der Klingenschluchtküste sammeln"] = {
1259320,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner01.m2"] = {
1259321,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn01.m2"] = {
1259322,
},
["Geläuterte antike Urne sammeln"] = {
1259323,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner02.m2"] = {
1259324,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table02.m2"] = {
1259325,
},
["Sternenzone"] = {
1259328,
1259329,
},
["[Do Not Use][testing]"] = {
1259331,
},
["[DNT] Ready State Anim"] = {
1259346,
},
["[DNT] Ping Zul'jarra Encounter Complete RP"] = {
1259350,
},
["[DNT] Summon Podlings"] = {
1259358,
},
["Großer Moosstein"] = {
1259363,
1259366,
1266200,
},
["Goldener Thron aus Valdrakken"] = {
1259369,
},
["[DNT] Transform: Knight Anais"] = {
1259383,
},
["Zaun aus Valdrakken"] = {
1259384,
},
["Zaunpfahl aus Valdrakken"] = {
1259386,
},
["Teleskop aus Thaldraszus"] = {
1259404,
},
["Kristallfragmente"] = {
1259409,
1259413,
},
["Stück hinzufügen"] = {
1259415,
},
["Windendes Ersticken"] = {
1259418,
1259419,
1259425,
1259426,
},
["[DNT] TESTER SPELL"] = {
1259420,
},
["Literatur des blauen Drachenschwarms"] = {
1259422,
},
["Frostiges Antlitz"] = {
1259424,
},
["Haufen gestohlener Waren"] = {
1259427,
},
["Ensemble: Feuerkammornat"] = {
1259428,
},
["Literatur des roten Drachenschwarms"] = {
1259429,
},
["Ensemble: Grimmlingflitzerflügel"] = {
1259430,
},
["Jagdschneise"] = {
1259431,
},
["Literatur des grünen Drachenschwarms"] = {
1259433,
},
["Leuchtfeuer platzieren"] = {
1259434,
},
["[DNT] Create Icy Patch"] = {
1259437,
},
["Gebändertes Fass aus Valdrakken"] = {
1259441,
},
["Tee überspringen"] = {
1259447,
},
["[DNT] Sense Callum"] = {
1259450,
},
["Vorratstruhe aus Valdrakken"] = {
1259451,
},
["Opfer mit niedriger Gesundheit"] = {
1259453,
},
["Eisbahn"] = {
1259456,
},
["Schwachstelle finden"] = {
1259457,
},
["Möbel"] = {
1259458,
},
["Lange Vorratstruhe aus Valdrakken"] = {
1259461,
},
["[DNT] Imperia Teleport Away"] = {
1259463,
},
["[DNT] Transform: Void Teleport"] = {
1259464,
},
["Gesteigerter Rausch"] = {
1259465,
},
["Entschärfte Falle"] = {
1259467,
},
["Ensemble: Himmelsbeobachter"] = {
1259468,
},
["[DNT] Mail Countdown"] = {
1259470,
},
["Sammlung: Schwingen des Erwachens"] = {
1259474,
},
["Himmelssplitterflehen"] = {
1259475,
1259476,
},
["Schnelles Handeln"] = {
1259480,
},
["Drachenknochenwürfel"] = {
1259481,
},
["Sammlung: Murlocbabytorneister"] = {
1259484,
},
["Aufs Korn nehmen"] = {
1259485,
1259486,
},
["[PH] Summon Attacker Red (Ice)"] = {
1259490,
},
["Flackernder Stahl"] = {
1259492,
1259493,
},
["Duellexperte"] = {
1259498,
},
["Crescendo der Gewalt"] = {
1259499,
},
["Gebrochener Ansturm"] = {
1259500,
},
["Play RTC: CH 1 Q02 Lady Liadrin and Lothemar (RRN) OLD DONT USE"] = {
1259501,
},
["Play RTC: CH 1 Q03 The Snakes Retreat (RRN)"] = {
1259505,
},
["Prop Hunt - Get Furniture - [Planter]"] = {
1259507,
1259509,
},
["Prop Hunt - Get Furniture - [BE Table 06]"] = {
1259510,
},
["Prop Hunt - Get Furniture - [BE Table 01]"] = {
1259511,
},
["Prop Hunt - Get Furniture - [Chest]"] = {
1259512,
},
["Prop Hunt - Get Furniture - [Easel]"] = {
1259513,
},
["Prop Hunt - Get Furniture - [Chair]"] = {
1259514,
},
["Prop Hunt - Get Furniture - [Bench]"] = {
1259515,
1259524,
},
["Prop Hunt - Get Furniture - [Chaise]"] = {
1259516,
},
["Prop Hunt - Get Furniture - [Brazier]"] = {
1259517,
},
["Schatten des himmlischen Requiems"] = {
1259518,
1264325,
1268775,
},
["Prop Hunt - Get Furniture - [Beanbag]"] = {
1259519,
},
["Prop Hunt - Get Furniture - [Book Stack]"] = {
1259520,
},
["Prop Hunt - Get Furniture - [Magic Bauble]"] = {
1259521,
},
["Prop Hunt - Get Furniture - [Storage Bag]"] = {
1259522,
},
["Prop Hunt - Get Furniture - [Stool]"] = {
1259523,
},
["Prop Hunt - Get Furniture - [Harp]"] = {
1259525,
},
["Prop Hunt - Get Furniture - [BLANK]"] = {
1259526,
1259527,
1259528,
1259571,
1259572,
1259573,
1259574,
1259575,
1259576,
1259577,
1259578,
1259579,
1259580,
1259581,
1259582,
1259583,
1259584,
1259585,
1259586,
1259587,
1259588,
1259589,
1259590,
1259592,
1259593,
1259594,
1259595,
1259596,
1259597,
1259598,
1259599,
1259600,
1259601,
1259602,
1259603,
1259604,
1259605,
1259606,
1259607,
1259608,
1259609,
1259610,
},
["Prop Hunt - Get Furniture - BE Grapes"] = {
1259529,
},
["Prop Hunt - Get Furniture - BE Wine Flute]"] = {
1259530,
},
["Prop Hunt - Get Furniture - BE Food Platter"] = {
1259531,
},
["Prop Hunt - Get Furniture - BE Dessert Platter"] = {
1259532,
},
["Prop Hunt - Get Furniture - BE Pitcher"] = {
1259533,
},
["Prop Hunt - Get Furniture - BE Bottle"] = {
1259534,
},
["Prop Hunt - Get Furniture - BE Candelabra"] = {
1259535,
},
["Prop Hunt - Get Furniture - BE Candle"] = {
1259536,
},
["Prop Hunt - Get Furniture - [BE Pillow]"] = {
1259537,
},
["Prop Hunt - Get Furniture - [BE Incense Burner]"] = {
1259538,
},
["Prop Hunt - Get Furniture - [BE Lantern]"] = {
1259539,
},
["Prop Hunt - Get Furniture - [BE Hourglass]"] = {
1259540,
},
["Prop Hunt - Get Furniture - [BE Scroll]"] = {
1259541,
},
["Prop Hunt - Get Furniture - [BE Scroll Stack]"] = {
1259542,
},
["Prop Hunt - Get Furniture - [BE Paint Pot]"] = {
1259543,
},
["Prop Hunt - Get Furniture - [BE Barrel]"] = {
1259544,
},
["Prop Hunt - Get Furniture - [BE Storage Jar]"] = {
1259545,
},
["Prop Hunt - Get Furniture - [BE Storage Jar 2]"] = {
1259546,
},
["Prop Hunt - Get Furniture - [BE Sack]"] = {
1259547,
},
["Prop Hunt - Get Furniture - [BE Sundial]"] = {
1259548,
},
["Prop Hunt - Get Furniture - [BE Book Row]"] = {
1259549,
},
["Zauberbuch"] = {
1259550,
},
["Prop Hunt - Get Furniture - [NB Bottle]"] = {
1259551,
},
["Prop Hunt - Get Furniture - [NB Basket]"] = {
1259552,
},
["Prop Hunt - Get Furniture - [NB Basket 2]"] = {
1259553,
},
["Prop Hunt - Get Furniture - [NB Spellbook 2]"] = {
1259554,
},
["Prop Hunt - Get Furniture - [NB Book Pile]"] = {
1259555,
},
["Prop Hunt - Get Furniture - [NB Candy Jar]"] = {
1259556,
},
["Prop Hunt - Get Furniture - [NB Centerpiece]"] = {
1259557,
},
["Prop Hunt - Get Furniture - [NB Fence Post]"] = {
1259558,
},
["Prop Hunt - Get Furniture - [NB Floor Pillow]"] = {
1259559,
},
["Prop Hunt - Get Furniture - [NB Pastry]"] = {
1259560,
},
["Prop Hunt - Get Furniture - [NB Fruit Basket]"] = {
1259561,
},
["Prop Hunt - Get Furniture - [NB Harp]"] = {
1259562,
},
["Prop Hunt - Get Furniture - [NB Jewelry Box]"] = {
1259563,
},
["Prop Hunt - Get Furniture - [NB Lantern]"] = {
1259564,
},
["Prop Hunt - Get Furniture - [NB Platter]"] = {
1259565,
},
["Prop Hunt - Get Furniture - [NB Scrollbag]"] = {
1259566,
},
["Prop Hunt - Get Furniture - [NB Wine Cask]"] = {
1259567,
},
["Requisitenjagd – Möbel schnappen – [BE Glaslampe]"] = {
1259568,
},
["Requisitenjagd – Möbel schnappen – [BE Kochtopf]"] = {
1259569,
},
["Requisitenjagd – Möbel schnappen – [Leerer Werkzeugkasten]"] = {
1259570,
},
["Tödliche Verfolgung"] = {
1259612,
1259613,
1259614,
},
["Kosmische Expansion"] = {
1259616,
1260022,
1260023,
1260075,
},
["Handschuhe des Champions der Kampfgilde sammeln"] = {
1259617,
},
["Kosmische Krankheit"] = {
1259618,
1260033,
},
["Vollgefressener Schutz"] = {
1259620,
},
["Übungsstab der Verwandlung"] = {
1259625,
},
["[DNT]Bubble of Reclamation"] = {
1259627,
1259628,
1259629,
1261308,
},
["Geißelfürst Tyrannus"] = {
1259634,
},
["Entlaufener Gefangener"] = {
1259637,
},
["[DNT] Magnetic Object Turn-in Self-Ping"] = {
1259639,
},
["[DNT] Magnetic Object Grant Credit"] = {
1259640,
},
["[DNT] Magnetic Object Deposit Visual"] = {
1259643,
},
["Seelenstürme"] = {
1259651,
1259661,
1259663,
1259664,
1259665,
},
["Unglaublicher königlicher Braten"] = {
1259654,
},
["Thalassisches Filet"] = {
1259655,
},
["Furiose Flora"] = {
1259660,
},
["Badewanne der Felsquellen"] = {
1259673,
},
["Rostende Schraubbank"] = {
1259675,
},
["Schredderradtruhe"] = {
1259681,
},
["Sandkastenpferd"] = {
1259687,
},
["Nachbildung: Stasiskapsel der Erweckungsmaschine"] = {
1259690,
},
["Eintreten in die Realität"] = {
1259711,
},
["Hängende Wandleuchte aus Dornogal"] = {
1259715,
},
["Play RTC: Ch 1 Q08 Zul'jarra Brings Down the Wind (DNT)"] = {
1259717,
},
["Sonnengesegnete Balliste"] = {
1259720,
},
["Schickimicki-Goblinlichterkette"] = {
1259724,
},
["Abhängen mit Ani"] = {
1259760,
1259763,
},
["Wasserfall mit Ani erreichen"] = {
1259770,
},
["Nachbildung: Bohrvorrichtung der Grollenden Einöde"] = {
1259778,
},
["Markteimer der Schmiedegründe"] = {
1259784,
},
["Sandkastenpferd reiten"] = {
1259787,
},
["Schildbeule"] = {
1259788,
},
["Verbrannter Baum"] = {
1259793,
},
["Bücherregal aus Dornogal"] = {
1259796,
},
["Gefangenen Pirscher beschwören"] = {
1259797,
},
["[DNT] Rally the Shadowguard"] = {
1259798,
1259800,
},
["Aufbewahrungstruhe der Metbrauerei"] = {
1259805,
},
["Periodic Attack (DNT)"] = {
1259806,
},
["Testvorbereitung Akt 1"] = {
1259808,
},
["[DNT] Tree - Alive"] = {
1259809,
},
["Zerschmettertes Totem"] = {
1259810,
},
["Angewandte Pestilenz"] = {
1259811,
},
["Alnberührte Raserei"] = {
1259814,
1259819,
},
["Mächtige Seelensplitter"] = {
1259815,
},
["Tisch aus Freyholtz"] = {
1259818,
},
["Aufgewühlter Boden"] = {
1259820,
},
["[DNT]Despawn Timer"] = {
1259828,
},
["[DNT] Summon Pinata"] = {
1259835,
},
["[DNT] Pinata Timer"] = {
1259836,
},
["[DNT] Sling-a-ma-jig Aura Maintain"] = {
1259837,
},
["Saaten der Zerstörung"] = {
1259838,
},
["Juwelenbesetzten Stuhl aus Silbermond sammeln"] = {
1259841,
},
["Bank aus Silbermond sammeln"] = {
1259843,
},
["Zaunpfahl aus Silbermond sammeln"] = {
1259844,
},
["Schlafsofa der Sin'dorei sammeln"] = {
1259847,
},
["Vordertür der Klingenschluchtküste sammeln"] = {
1259849,
},
["Silbersimulakrum"] = {
1259851,
},
["[DNT] Challenge 01 Tracking"] = {
1259868,
},
["[DNT] Challenge 02 Tracking"] = {
1259871,
},
["[DNT] Challenge 03 Tracking"] = {
1259873,
},
["[DNT] Challenge 04 Tracking"] = {
1259874,
},
["[DNT] Challenge 05 Tracking"] = {
1259875,
},
["[DNT] Challenge 06 Tracking"] = {
1259877,
},
["[DNT] Challenge 07 Tracking"] = {
1259878,
},
["[DNT] Challenge 08 Tracking"] = {
1259879,
},
["[DNT] Challenge 09 Tracking"] = {
1259880,
},
["[DNT] Challenge 10 Tracking"] = {
1259881,
},
["Ritualtrommeln"] = {
1259882,
1259887,
1261451,
1262900,
},
["Prickelnder Pflaumensaft"] = {
1259899,
1259901,
1259902,
1259926,
},
["[DNT] Teleport to Zuldazar"] = {
1259916,
},
["[DNT] [AUTOGEN] Collect Legion's Fel Brazier - DO NOT USE - new asset in place"] = {
1259919,
},
["[DNT] Teleport to Zim'Torga"] = {
1259920,
},
["[DNT] Teleport to Har'koa"] = {
1259924,
},
["Channel: Cosmic Void Breath [DNT]"] = {
1259927,
1259929,
1259931,
},
["Channel: Cosmic Void [DNT]"] = {
1259930,
},
["Flöte der Kaldorei"] = {
1259933,
1259934,
},
["Stabiler Arkanokristall"] = {
1259935,
},
["Start des Herausforderungsmodus"] = {
1259952,
},
["Arkane Akrobatik"] = {
1259978,
},
["[DNT] Air Control"] = {
1259982,
},
["Trigger Wrathion (DNT)"] = {
1259996,
},
["Winkende Glückskatze"] = {
1259999,
},
["Zaun der Algari"] = {
1260005,
},
["Kochtratsch mit Ani"] = {
1260006,
},
["[DNT]Fortune's Waving Cat Expired"] = {
1260009,
},
["Prop Hunt - Player Aura - Player - Detect Hider (Practice)"] = {
1260011,
},
["Umbrastrahlen"] = {
1260015,
1260028,
1260029,
1260030,
1260204,
1266016,
1266017,
1266019,
1266021,
},
["Cheer Ani On EAB - [DNT]"] = {
1260016,
},
["Ani anfeuern"] = {
1260017,
},
["Simulakrumrückschlag"] = {
1260018,
1260019,
},
["Schnellere Verfolgung"] = {
1260021,
},
["[DNT][No Visual]Cancel Aura"] = {
1260025,
},
["[DNT] Personal Phase Aura - Mor'duun Fight"] = {
1260032,
},
["Zaunpfahl der Algari"] = {
1260044,
},
["[DNT] Level 80 Skip"] = {
1260045,
},
["Urzeitliches Brüllen"] = {
1260046,
1260052,
},
["[DNT] Coiling Suffication - Blocker"] = {
1260047,
},
["[DNT] Stay Awhile Aura"] = {
1260049,
1277522,
1277524,
},
["Pentagold-Polyeder des Professors"] = {
1260050,
},
["[DNT] Phase 1 Skip"] = {
1260051,
},
["Ani Jump [DNT]"] = {
1260056,
},
["Drakonische Wandleuchte sammeln"] = {
1260067,
},
["Ofen aus Valdrakken sammeln"] = {
1260068,
},
["Drakonisches Schreiberbecken sammeln"] = {
1260069,
},
["Grimoire der fünf Schwärme sammeln"] = {
1260070,
},
["Zaun aus Silbermond sammeln"] = {
1260071,
},
["Vordertür aus Silbermond sammeln"] = {
1260072,
},
["[Nicht zeigen]Wasserstrahl"] = {
1260073,
},
["[DNT] Netherstorm Horde Dresser"] = {
1260074,
},
["[DNT] Netherstorm Horde Chest"] = {
1260077,
},
["[DNT] Netherstorm Horde Crate"] = {
1260078,
},
["Lichtgeschützte Blüte"] = {
1260084,
1260195,
},
["[DNT]Tidepiercer's Rush"] = {
1260085,
},
["[DNT] Netherstorm Horde Barrel"] = {
1260087,
},
["Risskataklysmus"] = {
1260088,
1260247,
1263843,
},
["[DNT] Caught Creature - Cosmetic Aura"] = {
1260090,
1294678,
},
["Achteckiges Ockerfenster"] = {
1260096,
},
["[DNT] Event Delay Push"] = {
1260098,
1260099,
},
["Kronleuchter aus Gundargaz"] = {
1260172,
},
["Instabile Ermächtigung"] = {
1260173,
1305774,
},
["[DNT] Drink Potion"] = {
1260211,
1260232,
1265375,
},
["Gerahmter Teppich aus Dornogal"] = {
1260215,
},
["Offene rostige Vorratstruhe sammeln"] = {
1260218,
},
["Essensreste aus Lorenhall sammeln"] = {
1260219,
},
["Standhauer der Klingenschlucht sammeln"] = {
1260220,
},
["Steinbett aus Kharanos sammeln"] = {
1260221,
},
["Laternenmast der Schattenschmiede sammeln"] = {
1260222,
},
["Jainas Schutz"] = {
1260225,
1260233,
1260242,
},
["[DNT] Air Control - Brake"] = {
1260231,
},
["Vielseitigkeit des Kriegstreibers"] = {
1260237,
},
["Schmuckstück bergen"] = {
1260239,
},
["Verzierten zwergischen Kleiderschrank sammeln"] = {
1260241,
},
["Stinkender Pfeilfroschgötze"] = {
1260244,
1260522,
1260734,
},
["Kraft regenerieren"] = {
1260245,
1260302,
},
["Auszeichnung des Kriegstreibers"] = {
1260249,
},
["Atemanzeige - Sinkt"] = {
1260252,
1293688,
},
["Atemanzeige - Steigt"] = {
1260253,
},
["Gaunahs narrensicheres Verzierungspulver"] = {
1260254,
},
["Blutige Chronik des Ungekrönten"] = {
1260257,
1260258,
},
["Schimmerndes Insigne des Waldläuferhauptmanns"] = {
1260265,
},
["Gekonnter Silberschlagschuss"] = {
1260266,
},
["Nächtliche Ernte"] = {
1260271,
},
["Asche der Inspiration"] = {
1260272,
},
["Gulasch der Qalashi sammeln"] = {
1260274,
},
["Sonnenrauchräuchergefäß sammeln"] = {
1260275,
},
["Verandastuhl der Klingenschlucht sammeln"] = {
1260276,
},
["Zurücklassen"] = {
1260278,
},
["Geläuterten Trollanhänger sammeln"] = {
1260280,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_RopeKnot01.m2"] = {
1260281,
},
["Patient null"] = {
1260285,
},
["Erlebt die Geschichte als Troll"] = {
1260305,
1261109,
1261150,
1281858,
1281859,
1281860,
},
["Schleuder"] = {
1260309,
1260487,
1260575,
},
["Manazit senden"] = {
1260310,
},
["Vantazit senden"] = {
1260311,
},
["Senden"] = {
1260312,
1260313,
},
["Dummy - Consume Reagents [DNT]"] = {
1260314,
1260496,
},
["Zu schwer zum Wegtreten"] = {
1260315,
},
["Spannt das Gummiband!"] = {
1260317,
1260318,
1260486,
1260570,
},
["Sitzsack aus Lorenhall"] = {
1260326,
},
["Teppich mit Zhevrastreifen"] = {
1260328,
},
["[DNT] Boss Corpse Phase Shift"] = {
1260329,
},
["Teller mit Blütenfrüchten aus Valdrakken"] = {
1260331,
},
["[DNT] Netherstorm Horde Wagon"] = {
1260332,
},
["Teller mit Brüffelchrippchen"] = {
1260333,
},
["Karamell-Minze-Nudelgericht"] = {
1260334,
},
["[DNT] Air Control - Forward Nudge"] = {
1260336,
},
["Hummerteller nach Boralus-Art"] = {
1260337,
},
["Deaktivierter Atomarer Rekalibrierer"] = {
1260349,
},
["Gnomische Mega-Teslaspule"] = {
1260352,
},
["Unbefleckter Hainkrabbler"] = {
1260354,
},
["Echo von Aln'sharan"] = {
1260356,
},
["[DNT] Cancel sit in bench vehicle"] = {
1260357,
},
["Steinstuhl der Schattenschmiede sammeln"] = {
1260360,
},
["[DNT] [AUTOGEN] Collect Kharanos Stone Bed - DO NOT USE - new asset present"] = {
1260361,
},
["Signalkohlenpfanne aus Schwingenrast sammeln"] = {
1260363,
},
["Hängelampe aus Valdrakken sammeln"] = {
1260364,
},
["Laternenmast aus Valdrakken sammeln"] = {
1260365,
},
["Hängenden Kessel aus Valdrakken sammeln"] = {
1260366,
},
["Lufthauch"] = {
1260398,
},
["Gefüllte Lungen"] = {
1260411,
},
["Künstliche Miniatursonne aus Mechagon"] = {
1260425,
},
["Auftauchen!"] = {
1260426,
},
["Dimensionsschlitzer"] = {
1260427,
1260448,
1260482,
1260506,
1260513,
1260838,
1260839,
},
["[DNT] Ritual Teleport - Interact"] = {
1260428,
},
["Göttliche Eintreibung"] = {
1260429,
},
["[DNT] Ritual Teleport - Apply Root + Stun"] = {
1260430,
},
["[DNT] Ritual Teleport - Teleport"] = {
1260431,
1260471,
},
["[DNT] Ritual Teleport - Maintain Summon"] = {
1260434,
},
["[DNT] Ritual Teleport - Ride Vehicle, Reverse Cast"] = {
1260435,
},
["[DNT] Ritual Teleport - Ride Vehicle, Aura"] = {
1260436,
},
["[DNT] Ritual Teleport - Summon"] = {
1260442,
},
["[DNT] Ritual Teleport - Cancel All + Teleport"] = {
1260447,
},
["[DNT]Water Higher"] = {
1260457,
},
["Roter Teppich aus Dazar'alor"] = {
1260458,
},
["Nullsicht"] = {
1260459,
},
["[DNT] Ritual Teleport - Maintain Vis on Passenger"] = {
1260466,
},
["[DNT] Ritual Teleport - Shortsighted Darkness"] = {
1260467,
},
["[DNT] Ritual Teleport - Cancel All"] = {
1260472,
},
["[DNT] Chisel Bunny Cosmetic"] = {
1260473,
},
["[DNT] Ritual Teleport - Take Chisel, AICast"] = {
1260474,
},
["Wandteppich der Zanchuli"] = {
1260475,
},
["Das Geschenk annehmen"] = {
1260476,
},
["Umbrics Rückkehr-o-Mat"] = {
1260477,
},
["[DNT] Sling-a-ma-jig Aura Cancel"] = {
1260479,
},
["[DNT] Fling Enemy Visual"] = {
1260481,
1260488,
1260573,
},
["Grünende Rutaanisaat"] = {
1260483,
},
["Chronogabe"] = {
1260484,
},
["Ritualtrommel der Zandalari"] = {
1260485,
},
["Squishable Stompable Aura [DNT]"] = {
1260489,
},
["Schädelfeuerlampe der Zandalari"] = {
1260492,
},
["[DNT] Callum Conditional Name"] = {
1260493,
},
["Purple Smoke Bubbly [DNT]"] = {
1260499,
},
["Flag Tracking Quest and Push Loot [DNT]"] = {
1260500,
},
["Kleine Maske von Bwonsamdi, Loa der Gräber"] = {
1260501,
},
["Zaunpfahl aus Zuldazar"] = {
1260508,
},
["[DNT] Teleport to Durnholde"] = {
1260521,
},
["[DNT]Wind Orb Controller"] = {
1260563,
},
["Zaun aus Zuldazar"] = {
1260564,
},
["Verhexender Schlag"] = {
1260567,
1260744,
},
["Energiezyklen"] = {
1260568,
},
["Wind entziehen"] = {
1260569,
1260572,
1260594,
},
["Vergoldeter Zandalaritisch"] = {
1260577,
},
["Nekromantischer Elan"] = {
1260579,
1260746,
},
["[DNT] Talking Head: Scenario C1 S4"] = {
1260580,
},
["Zorn des Hüters"] = {
1260581,
},
["[DNT]Show Energy"] = {
1260582,
},
["Fass aus Boralus"] = {
1260583,
},
["Flüchtige Woge abbrechen"] = {
1260587,
},
["Katzenkratzer"] = {
1260589,
},
["Strahlende Feder"] = {
1260592,
1260615,
1265806,
},
["Transportkiste der Prachtmeers"] = {
1260593,
},
["[DNT] Teleport to Seeker Waiting Room"] = {
1260595,
},
["Bücherregal aus Boralus"] = {
1260596,
},
["Geisterschmettern"] = {
1260597,
},
["Verschneite Zustellung!"] = {
1260598,
},
["[DNT] Teleport to Tower Entrance"] = {
1260600,
},
["[DNT] Leona Returns"] = {
1260613,
},
["Zauberfeuersalve"] = {
1260616,
},
["Erhöhte Staffelung"] = {
1260619,
},
["[DNT] Teleport to Hider Start"] = {
1260621,
},
["Konsole wird entsperrt..."] = {
1260622,
},
["[DNT] Set Worldstate value"] = {
1260623,
},
["Düsternisgesprenkeltes Schreckensmaul"] = {
1260627,
1260633,
1263141,
1263332,
},
["Seelenklingen"] = {
1260628,
},
["[DNT]Wind Gauntlet Off Visual Spell"] = {
1260629,
},
["Blutfratzeninbrunst"] = {
1260631,
},
["Elan des Totemikers"] = {
1260644,
},
["Rückstoßaura des Gnomentreters"] = {
1260646,
},
["Gnome Punter Knockback Aura 01"] = {
1260649,
},
["Schmiede von Sturmwind sammeln"] = {
1260651,
},
["Beschworenes Archiv der Tirisgarde sammeln"] = {
1260652,
},
["Zelt der Illidari sammeln"] = {
1260653,
},
["Nachbildung: Hammer von Khaz'goroth sammeln"] = {
1260654,
},
["Große Kerze der Legion sammeln"] = {
1260655,
},
["Kleine Kerze der Legion sammeln"] = {
1260656,
},
["Nachbildung: Chronik der Zeitalter sammeln"] = {
1260657,
},
["[DNT] Teleport to MyPoint"] = {
1260658,
},
["Brunnen mit Ableger des Arcan'dor sammeln"] = {
1260659,
},
["Brunnen der Nachtspitze sammeln"] = {
1260660,
},
["Gartenbrunnen der Magistrix sammeln"] = {
1260661,
},
["[DNT] Gnome Punter Knockback Aura 02 - Knockback"] = {
1260662,
},
["Trainingsattrappe von Silbermond sammeln"] = {
1260663,
},
["Geläutertes Trollamulett sammeln"] = {
1260664,
},
["[DNT] Holiday Pole Visual"] = {
1260665,
},
["Den perfekten Schneeball formen"] = {
1260672,
},
["Pyrokosmos"] = {
1260673,
},
["Xal'atath"] = {
1260687,
},
["Fleischwolf aus Brennadam"] = {
1260691,
},
["Sturmsangherd"] = {
1260692,
},
["Zaun aus Suramar"] = {
1260693,
},
["[DNT] Ritual Circle Drawing - 01"] = {
1260694,
},
["Zaunpfahl aus Suramar"] = {
1260695,
},
["[DNT] Ritual Circle Drawing 01"] = {
1260696,
},
["[DNT] Portal Bunny Cosmetic"] = {
1260697,
},
["Suppentopf der Tauren"] = {
1260698,
},
["Durchschreiten"] = {
1260699,
},
["Eindämmungszelle aus Suramar"] = {
1260700,
},
["Geist der Ren'dorei"] = {
1260702,
},
["(DNT) Summon Valeera For 10 Seconds"] = {
1260703,
},
["Aufbewahrungstruhe der Tauren"] = {
1260704,
},
["[DNT] Shadow Chisel"] = {
1260706,
},
["[DNT] Q02ab Accepted"] = {
1260708,
},
["Stich der Blutfratzen"] = {
1260709,
1261658,
},
["Quadratischer Tisch aus Suramar mit Tischläufer"] = {
1260711,
},
["Zorn der Vergessenheit"] = {
1260712,
1260714,
1260716,
1260718,
1281728,
1281734,
1281735,
},
["Wurzelwandler"] = {
1260715,
},
["[DNT] DEV - 12.0 Z2 Campaign NOT Complete"] = {
1260717,
},
["Juwelierstisch der Nachtgeborenen"] = {
1260719,
},
["Wurzelwandeln: Teldrassil"] = {
1260722,
},
["Vorratstruhe aus Suramar"] = {
1260730,
},
["Kommode aus Suramar"] = {
1260737,
},
["[DNT] Jump Charge, Shadow"] = {
1260739,
},
["[DNT] Jump Charge, Orin"] = {
1260740,
},
["Sanktuarios Horadrimwürfel sammeln"] = {
1260747,
},
["Stinkender Pfeil"] = {
1260748,
},
["[DNT] Teleport to Deepholme"] = {
1260749,
},
["Schlecht geträumt"] = {
1260751,
},
["Kind der Haranir"] = {
1260756,
},
["Schattiges Fenster aus Suramar"] = {
1260757,
},
["Haranir Child - Cancel Aura"] = {
1260759,
},
["Bogen des thalassischen Wettkämpfers"] = {
1260760,
},
["Lederzaun der Tauren"] = {
1260762,
},
["Edikt des Wächters"] = {
1260763,
1260826,
1260832,
},
["[DNT] Scene Blocker"] = {
1260764,
},
["Zaunpfahl der Tauren"] = {
1260765,
},
["Runen zeichnen"] = {
1260767,
},
["[DNT] Void Rift Opens"] = {
1260768,
},
["Offenes Zelt der Shal'dorei"] = {
1260769,
},
["Random Choice - Hard [DNT]"] = {
1260772,
},
["Random Choice - Nightmare [DNT]"] = {
1260773,
},
["Runder Teppich der Shal'dorei"] = {
1260774,
},
["Slingshot - Generic"] = {
1260775,
},
["Zackenschnitt des Pirschers"] = {
1260776,
},
["[DNT] Cosmetic - Fake Combat"] = {
1260782,
1260791,
1260804,
1260807,
1260817,
},
["Kleinod des Provosten"] = {
1260784,
1260809,
1260815,
},
["RPE - Return (DNT)"] = {
1260794,
},
["Wurzelwandeln: Amirdrassil"] = {
1260806,
},
["Augen des Wächters"] = {
1260810,
},
["[DNT] Void Swirls and Precast Hand"] = {
1260812,
},
["Ende des Lichts"] = {
1260816,
1284699,
},
["[DNT] Remove Item - A Tattered Ball"] = {
1260822,
},
["Falle: Sphäre der Leere [Original]"] = {
1260825,
},
["[DNT] 12.0 Dungeon - Windrunner Spire - Sound Squisher"] = {
1260834,
1283555,
1284737,
1286560,
1297944,
1311114,
},
["Dissolve [DNT]"] = {
1260836,
1284983,
1285064,
},
["Abyssischer Regen"] = {
1260837,
1260843,
1260847,
1260849,
1260865,
},
["[DNT] Quest Turn In"] = {
1260840,
1285907,
},
["[DNT] Cosmetic - Loa Dissolve In"] = {
1260844,
1292363,
},
["[DNT] Cosmetic - Loa Dissolve Out"] = {
1260854,
},
["Teleport Hakkar (DNT)"] = {
1260858,
1262419,
},
["[DNT] Cosmetic - Loa Channeling"] = {
1260863,
},
["Mal des elenden Gräbers"] = {
1260864,
},
["X-trem-Winterstrahler"] = {
1260869,
},
["Sumpflandwoge"] = {
1260870,
},
["Winterschlag!"] = {
1260871,
1260882,
},
["[DNT] Cosmetic - Mor'duun Dies"] = {
1260872,
1260885,
1285192,
},
["Prop Hunt Power Up Visual: Speed"] = {
1260873,
},
["Urzeitlicher Katalysator"] = {
1260874,
1260880,
},
["Rauchlaternenpfahl sammeln"] = {
1260891,
},
["Bebänderte gilnearische Kiste sammeln"] = {
1260897,
},
["Kleinen gilnearischen Tisch sammeln"] = {
1260901,
},
["Nachbildung: Foliant der verseuchten Instrumente sammeln"] = {
1260903,
},
["Schleifer des Taurenjuweliers sammeln"] = {
1260911,
},
["Collect [DNT] Tauren Soup Pot - do not use - new asset"] = {
1260912,
},
["Kriegskronleuchter der Zandalari sammeln"] = {
1260915,
},
["[DNT] Teleport to Echo Isles"] = {
1260921,
},
["Fünfeckigen Wandteppich aus Valdrakken sammeln"] = {
1260926,
},
["Werkzeugregal des Amanihandwerkers sammeln"] = {
1260927,
},
["Herzbrühenkessel der Hash'ey sammeln"] = {
1260928,
},
["Spieß des Speerjägers der Amani sammeln"] = {
1260929,
},
["Leeren Kessel der Amani sammeln"] = {
1260930,
},
["Geschnitzten Götzen von Nalorakk, Loa des Krieges sammeln"] = {
1260931,
},
["Banner des Amanistammes sammeln"] = {
1260932,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Incense01.m2"] = {
1260933,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent01.m2"] = {
1260934,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_Awning02.m2"] = {
1260935,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent02.m2"] = {
1260936,
},
["Stufe ??"] = {
1260977,
},
["Geschnitzten Götzen von Jan'alai, Loa des Feuers sammeln"] = {
1260978,
},
["Kochenden Kessel der Amani sammeln"] = {
1260979,
},
["Summon Add 04"] = {
1260982,
1260983,
},
["Weinfass"] = {
1260985,
},
["[DNT] Name and Ranged Weapon Override: Ferocious Pitfighter"] = {
1260986,
},
["Frostwallschmiede"] = {
1260987,
},
["Waffenständer des Schwarzfelsklans"] = {
1260988,
},
["[DNT] Infused"] = {
1260989,
},
["Signalkohlenpfanne der Ahnen"] = {
1260990,
},
["Draenethystlichterkette"] = {
1261008,
},
["Stärkungseffekt der Kaiju"] = {
1261009,
},
["Stärkungseffekt von Salhadaar"] = {
1261010,
},
["Dornfächer"] = {
1261011,
1261013,
1261015,
},
["Wurzelwandeln: Shaladrassil"] = {
1261018,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 15: Interact, Untripped (Hufton)"] = {
1261020,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 15: Interact, Tripped (Hufton)"] = {
1261021,
},
["Wurzelwandeln: Nordrassil"] = {
1261022,
},
["Bash Tree (DNT)"] = {
1261024,
},
["Teleskop des Draeneisternguckers"] = {
1261025,
},
["Architektentisch von Frostwall"] = {
1261027,
},
["Erhöhte Kohlenpfanne von Frostwall"] = {
1261032,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 14: Interact, Untripped (Hufton)"] = {
1261033,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 14: Interact, Tripped (Hufton)"] = {
1261034,
},
["[DNT] Mod Scale + Base"] = {
1261035,
},
["Exzessive Macht"] = {
1261036,
1261038,
},
["[DNT] Remove Item - A Lost Hunting Knife"] = {
1261037,
},
["Verlegte Kuriosität"] = {
1261039,
},
["Jäger der Haranir"] = {
1261041,
},
["Haranir Hunter - Cancel Aura"] = {
1261042,
},
["Bedingungslose Verehrung"] = {
1261043,
1261163,
1261164,
1261172,
1261178,
1261206,
1261207,
1261208,
1261209,
1261210,
1261211,
1261212,
1261213,
1261397,
1261398,
1261399,
1261400,
1261401,
1261402,
1261403,
1261404,
1261405,
1266791,
1266792,
1266793,
1266794,
},
["Transportkiste aus Holz"] = {
1261045,
},
["Nur zum Aufwärmen"] = {
1261048,
},
["Weite Hiebe"] = {
1261049,
},
["Machtvolles Momentum"] = {
1261050,
},
["[DNT] Ramparts are Vulnerable Scene"] = {
1261055,
1284939,
},
["Zerschmetternde Combo"] = {
1261056,
1261189,
},
["Klopft sie weich"] = {
1261061,
1261220,
},
["Orcisches gebändertes Fass"] = {
1261066,
},
["Draenisches Becken"] = {
1261071,
},
["Kleiner Loa"] = {
1261072,
1276972,
},
["Alchemischer Kodex des Ungekrönten"] = {
1261073,
1261074,
},
["Draenethystwandleuchte"] = {
1261075,
},
["Trickratgeber des Ungekrönten"] = {
1261076,
1261077,
},
["Etheric Victory [DNT]"] = {
1261078,
},
["Erfüllte Splitter"] = {
1261080,
},
["Stockbett des Schwarzfelsklans"] = {
1261081,
},
["Polierter Fokus"] = {
1261082,
},
["Bronzebanner der Verbannten sammeln"] = {
1261084,
},
["Schmiedeamboss der Draenei sammeln"] = {
1261085,
},
["Holorunen der Draenei sammeln"] = {
1261086,
},
["Holopfad der Draenei sammeln"] = {
1261087,
},
["Kristallschmiede der Draenei sammeln"] = {
1261088,
},
["Runenamboss aus Dalaran sammeln"] = {
1261089,
},
["Verkorkten schwarzen Trank sammeln"] = {
1261090,
},
["Gilnearische Heugabel sammeln"] = {
1261091,
},
["Retorte des Pandarenalchemisten sammeln"] = {
1261092,
},
["Orcischen Teufelsblutkessel sammeln"] = {
1261093,
},
["Sternenhelles Wahrsagebecken sammeln"] = {
1261094,
},
["Älteste der Haranir"] = {
1261095,
},
["Flaschenlampe aus Boralus sammeln"] = {
1261096,
},
["Flaschenlieferung der Zandalari sammeln"] = {
1261097,
},
["Meditationsbecken des Aspiranten sammeln"] = {
1261098,
},
["Juwelenbesetzten Venthyrkelch sammeln"] = {
1261099,
},
["Schleiergesicherten Animazapfen sammeln"] = {
1261100,
},
["Sündentalgkerzen sammeln"] = {
1261101,
},
["Elixierflasche des Drachen sammeln"] = {
1261102,
},
["Wandteppich der fünf Schwärme sammeln"] = {
1261103,
},
["Eingestimmter Familiar"] = {
1261106,
},
["Innewohnendes Licht"] = {
1261111,
1261113,
1261159,
1261160,
},
["Haranir Elder - Cancel Aura"] = {
1261121,
},
["Orcische Pritsche"] = {
1261122,
},
["Seelenhorter"] = {
1261147,
1261181,
},
["[DNT] Remove Item - A Rolled-Up Pillow"] = {
1261152,
},
["Verstärkter Sturmrochen"] = {
1261155,
},
["[DNT] Gift of the Cycle - Treasure Tracking"] = {
1261157,
},
["Großteleport"] = {
1261162,
},
["Verwandlungspirscher"] = {
1261167,
},
["[DNT] Challenge 02 Visual"] = {
1261170,
},
["Gedeiht"] = {
1261171,
},
["Klebrige Beine"] = {
1261183,
1261184,
},
["[DNT] Cancel Scenes"] = {
1261187,
},
["Schrotbüchse"] = {
1261193,
1261215,
},
["Sternenkonsole der Aldor sammeln"] = {
1261194,
},
["Mal des Magierauges sammeln"] = {
1261195,
},
["Zwielichtfeuerkanister sammeln"] = {
1261196,
},
["Tischlampe der Pandaren sammeln"] = {
1261197,
},
["Intensives Mogukohlenbecken sammeln"] = {
1261198,
},
["Animaflasche der Venthyr sammeln"] = {
1261199,
},
["Überdachten Brunnen der Klingenschlucht sammeln"] = {
1261200,
},
["Arbeitstisch des Apothekers sammeln"] = {
1261201,
},
["Stanzpfeifes Postportal sammeln"] = {
1261204,
},
["Retorte des nerubischen Alchemisten sammeln"] = {
1261205,
},
["Mitternachtskugeln - Im Rennen"] = {
1261214,
},
["RP Chat Bubble on Dezco [DNT]"] = {
1261225,
},
["RP Chat Bubble on Faol [DNT]"] = {
1261226,
},
["[DNT] Void Dragon Stomp"] = {
1261228,
},
["Lauffeuerhülsen"] = {
1261229,
},
["Runder Teppich von Argus"] = {
1261231,
},
["Bett aus Karabor"] = {
1261232,
},
["Retorte des Pandarenalchemisten"] = {
1261233,
},
["Pandarenkamin"] = {
1261234,
},
["Signalkohlenpfanne der Pandaren"] = {
1261235,
},
["Kochtopf von Halbhügel"] = {
1261236,
},
["Hängende Papierlaternen"] = {
1261237,
},
["Pandarenholztisch"] = {
1261238,
},
["Quadratischer Pandarentisch"] = {
1261239,
},
["Bank des Gasthauses Zum Glücklichen Reisenden"] = {
1261240,
},
["Bücherregal des Lehrensuchers"] = {
1261241,
},
["Drachenbrunnen des Jadetempels"] = {
1261242,
},
["Pandarensteinmauer"] = {
1261243,
},
["Pandarensteinpfosten"] = {
1261244,
},
["Zelt vom Gipfel der Ruhe"] = {
1261245,
},
["Bett des weisen Pandaren"] = {
1261248,
},
["Pandarenheilerteppich"] = {
1261250,
},
["Portalfortschritt"] = {
1261252,
},
["Gilnearischer Kessel"] = {
1261255,
},
["Gilnearische Heugabel"] = {
1261256,
},
["Gilnearischer Problemlöser"] = {
1261258,
},
["Gilnearischer Holztisch"] = {
1261259,
},
["Dunkle Liturgie"] = {
1261260,
},
["Blasebalg betätigen"] = {
1261261,
},
["[DNT] Sideras Name Replace"] = {
1261263,
},
["Gilnearischer Schaukelstuhl"] = {
1261278,
},
["[dnt] Kifaan Uses Tracking Device"] = {
1261285,
},
["Gilnearisches Wandregal"] = {
1261288,
},
["[DNT]Add 1 murloc to bubble"] = {
1261290,
},
["Feuriger Drachenfalke"] = {
1261291,
},
["Peridotdrachenfalke"] = {
1261293,
},
["Umbraldrachenfalke"] = {
1261296,
},
["[DNT] Shadow Chisel Impact"] = {
1261297,
},
["Purpurdrachenfalke"] = {
1261298,
},
["Kobaltdrachenfalke"] = {
1261302,
},
["Rauchwandleuchte"] = {
1261305,
},
["Blendende Sporen"] = {
1261306,
1261309,
},
["[DNT] Name Override: Mischievous Shadow"] = {
1261311,
},
["Garfrost"] = {
1261312,
},
["Scharfkralle der Amani"] = {
1261316,
},
["Expeditionszelt aus Surwich"] = {
1261317,
},
["[DNT] Orin Phase Shift"] = {
1261318,
},
["Mandat des heiligen Todes erteilen"] = {
1261321,
},
["Blutroter Falkenschreiter aus Silbermond"] = {
1261322,
},
["Himmelblauer Falkenschreiter"] = {
1261323,
},
["Runenamboss aus Dalaran"] = {
1261327,
},
["[DNT]  Teleport - Red Visual"] = {
1261328,
},
["Holorunen der Draenei"] = {
1261331,
},
["Dämmerwüstplager"] = {
1261332,
},
["Gebändigter Sturmarionverteidiger"] = {
1261334,
},
["Überheblichkeit des Beutesuchers"] = {
1261336,
},
["Zorn des Beutesuchers"] = {
1261337,
},
["Alptraum des Beutesuchers"] = {
1261338,
},
["Kosmisches Portal"] = {
1261339,
},
["Holopfad der Draenei"] = {
1261340,
},
["Windgepeitschter Sturzflug"] = {
1261345,
1261346,
},
["Bronzebanner der Verbannten"] = {
1261347,
},
["Gesegneter Eingräber der Amani"] = {
1261348,
},
["Giganto Manis"] = {
1261349,
},
["Schuppentier der Bleichborken"] = {
1261351,
},
["Forbidden Reach Endeavor [DNT]"] = {
1261354,
},
["Gesegneter Bär der Amani"] = {
1261357,
},
["Kristallschmiede der Draenei"] = {
1261359,
},
["Kriegsbär der Ahnen"] = {
1261360,
},
["Kriegsbärenmutter der Bleichborken"] = {
1261362,
},
["Nekromantischer Umbruch"] = {
1261363,
1261366,
1261367,
1261370,
1261371,
},
["[DNT] Challenge 03 Slow"] = {
1261365,
},
["Hexbär der Amani"] = {
1261369,
},
["Eversong Woods Endeavor [DNT]"] = {
1261380,
},
["Schmiedeamboss der Draenei"] = {
1261383,
},
["Aufgegebenes scharlachrotes Streitross"] = {
1261391,
},
["[DNT] xxSummon Square Area"] = {
1261394,
},
["Ghulstärke"] = {
1261407,
},
["Kun Lai Endeavor [DNT]"] = {
1261410,
},
["Teleportkrankheit"] = {
1261411,
},
["Rüstung der Seelen"] = {
1261414,
},
["[DNT] Challenge 04 Throw Fruit"] = {
1261415,
1261455,
1261456,
1261457,
1261458,
1261654,
1261670,
},
["Mechagon Endeavor [DNT]"] = {
1261417,
},
["[DNT] Cosmetic Aura - Fish Basket"] = {
1261418,
},
["Lichtblütensalve"] = {
1261419,
},
["Trophy (DNT)"] = {
1261421,
},
["Der Leere hingeben"] = {
1261423,
1261442,
},
["Faction Override - Alliance to Horde (DNT)"] = {
1261424,
1286351,
},
["Isle of Quel'Danas - Environment Set Default"] = {
1261426,
},
["Isle of Quel'Danas - Environment Set 00"] = {
1261427,
},
["[DNT] Fish Pickup"] = {
1261428,
},
["Wand Sheath [DNT]"] = {
1261430,
},
["Isle of Quel'Danas - Environment Set 01"] = {
1261431,
},
["Isle of Quel'Danas - Environment Set 02"] = {
1261432,
},
["[DNT]  Teleport - Green Visual"] = {
1261433,
},
["Isle of Quel'Danas - Environment Set 03"] = {
1261434,
},
["Isle of Quel'Danas - Environment Set 04"] = {
1261435,
},
["[DNT]  Teleport - Orange Visual"] = {
1261441,
},
["Guter Eintopf"] = {
1261445,
},
["[DNT]  Teleport - Purple Visual"] = {
1261447,
},
["Veredelte Essenz"] = {
1261452,
},
["Trauben sammeln"] = {
1261453,
},
["[DNT] RP Approach - Clone Attack"] = {
1261454,
1261471,
1261472,
},
["Herrschaft der Gefallenen"] = {
1261460,
},
["Areal"] = {
1261461,
1261462,
},
["[DNT] Summon Leona Q02"] = {
1261463,
1261464,
},
["Kristallsymbol der Naaru sammeln"] = {
1261465,
},
["Geschichte des vorletzten Lichkönigs sammeln"] = {
1261467,
},
["Große Kohlenpfanne von Elune sammeln"] = {
1261468,
},
["Ausgelaugtes Dunkles Herz von Galakrond sammeln"] = {
1261469,
},
["Schriftrolle von K'areshs Fall sammeln"] = {
1261470,
},
["Folianten des Überlebenden sammeln"] = {
1261473,
},
["Schieferkopfsteinpaar sammeln"] = {
1261477,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_Awning01.m2"] = {
1261486,
},
["Energiefokus aus Silbermond sammeln"] = {
1261488,
},
["Zehenspitzen des thalassischen Wettkämpfers"] = {
1261490,
},
["Ledergleiter des thalassischen Wettkämpfers"] = {
1261491,
},
["Fußketten des thalassischen Wettkämpfers"] = {
1261492,
},
["Plattenstapfer des thalassischen Wettkämpfers"] = {
1261493,
},
["Verkorkter schwarzer Trank"] = {
1261495,
},
["[DNT] Channeling Ritual"] = {
1261496,
},
["Schattenschmiedewandleuchte"] = {
1261497,
},
["Stahlemblem von Eisenschmiede"] = {
1261499,
},
["Lagerfeuer aus Tirisfal"] = {
1261501,
},
["Gnomisches dampfgetriebenes Bett"] = {
1261504,
},
["Schieferkopfsteinpflaster sammeln"] = {
1261506,
},
["Eisenverstärktes Holzfenster sammeln"] = {
1261507,
},
["Schieferkopfsteinpfad sammeln"] = {
1261508,
},
["Tischsäge der Dunkeleisenzwerge"] = {
1261509,
},
["Schieferkopfsteintrio sammeln"] = {
1261510,
},
["Trittstein aus Suramar sammeln"] = {
1261511,
},
["Phased (DNT)"] = {
1261512,
},
["Kriegsfackel der Zandalari sammeln"] = {
1261513,
},
["Essecke der Volltrefferhütte sammeln"] = {
1261514,
},
["Nachbildung: Sage der Valarjar sammeln"] = {
1261515,
},
["Rahmen des Geschichtenerzählers der Tauren sammeln"] = {
1261516,
},
["Gemälde \"Porträt des Künstlers als junger Goblin\" sammeln"] = {
1261517,
},
["Kriegskohlenpfanne der Zandalari sammeln"] = {
1261518,
},
["[DNT] Clean Up Corpses"] = {
1261519,
},
["Amaniurteil"] = {
1261520,
1261522,
},
["Race Completed [DNT]"] = {
1261521,
},
["Gerberrahmen des Hochbergs sammeln"] = {
1261523,
},
["Banner der Himmelshörner sammeln"] = {
1261524,
},
["Richter des Lichts"] = {
1261525,
},
["[DNT] Race Completed"] = {
1261526,
},
["Wandteppich \"Einigkeit der Dornen\" sammeln"] = {
1261527,
},
["Mahlstromlavalampe sammeln"] = {
1261528,
},
["Glasflasche aus Lohenscheit sammeln"] = {
1261529,
},
["Lebende Artillerie"] = {
1261530,
1261532,
1261535,
1261536,
},
["Angelgestell der Baradinbucht sammeln"] = {
1261533,
},
["Phase- Never (DNT)"] = {
1261534,
},
["Rauchlampe sammeln"] = {
1261537,
},
["Stehende Rauchlampe sammeln"] = {
1261538,
},
["Verkorktes gilnearisches Fass sammeln"] = {
1261539,
},
["Erzbrecher"] = {
1261540,
1261546,
1261680,
1261966,
1275695,
1277170,
1278276,
},
["Verzierte Wandleuchte der Sin'dorei sammeln"] = {
1261542,
},
["Handwerkerschmiede der Sin'dorei sammeln"] = {
1261544,
},
["Silbermondturmbrunnen sammeln"] = {
1261545,
},
["Juwelenbesetzten Kronleuchter aus Silbermond sammeln"] = {
1261547,
},
["Vergoldeten Stuhl des Sonnenzorns sammeln"] = {
1261548,
},
["Sargdeckel aus Brill"] = {
1261549,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Sack02.m2"] = {
1261550,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent03.m2"] = {
1261551,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Sack01.m2"] = {
1261552,
},
["Heiliger Tod"] = {
1261555,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas03.m2"] = {
1261557,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas02.m2"] = {
1261561,
},
["Moiras Licht"] = {
1261563,
},
["Aufsteigende Finsternis"] = {
1261564,
1261565,
1261566,
},
["Sarg aus Brill"] = {
1261572,
},
["[DNT] Teleport - Creature VFX"] = {
1261574,
},
["Verhexter Pestfederadler"] = {
1261576,
},
["Convo Start (DNT)"] = {
1261578,
},
["Unersättliche Schredderklaue"] = {
1261579,
1261583,
},
["Herumtreibende Schredderklaue"] = {
1261584,
},
["Rasende Schredderklaue"] = {
1261585,
},
["Bücherregal aus Kharanos"] = {
1261587,
},
["Kurz anhaltender Atem"] = {
1261589,
},
["Boshafte Schnappechse"] = {
1261629,
1261648,
},
["Holztisch aus Eisenschmiede"] = {
1261644,
},
["[DNT] Bubble Cosmetic"] = {
1261649,
},
["Schattengeschoren"] = {
1261655,
},
["Kronleuchter aus Eisenschmiede"] = {
1261659,
},
["Warteschlange für Ritualstätte: Rednerruh"] = {
1261662,
},
["Windnatter beschwören"] = {
1261666,
},
["Laternenmast des Schwarzfelsklans"] = {
1261667,
},
["Bronzewildling"] = {
1261668,
},
["Ritualstätte verlassen"] = {
1261669,
1265465,
1265782,
1272259,
1290794,
},
["Bronzeaquilon"] = {
1261671,
},
["Bärenhautteppich aus Loch Modan"] = {
1261672,
},
["12.0 Delves - Hex Trolls - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
1261675,
},
["Kleiner Grubert"] = {
1261676,
},
["Bronzene Leichenfliege"] = {
1261677,
},
["[DNT] Lasher Spawn Buff Lockout"] = {
1261678,
},
["Bronzene Grabschwinge"] = {
1261681,
},
["Tithe"] = {
1261682,
1333146,
1333161,
1333164,
1333172,
},
["[DNT] Infinite Knowledge"] = {
1261683,
1270148,
},
["[DNT] Interact - Witherbark Boat"] = {
1261685,
},
["[DNT] Teleport Sickness Error Message"] = {
1261686,
},
["Kleine Höllga"] = {
1261687,
},
["Teppich der Anhöhe der Ältesten"] = {
1261688,
},
["Überwallender Schlamm"] = {
1261690,
1261705,
1261706,
1261708,
},
["Abspulen"] = {
1261693,
},
["[DNT] Maintain Summon Rope Drop"] = {
1261694,
},
["Banner des Zwergendistrikts"] = {
1261695,
},
["Grausiger Knall"] = {
1261704,
},
["[DNT] Boat Vheicle - Spawn Visual"] = {
1261709,
},
["[DNT] Arcane Rope"] = {
1261711,
},
["[DNT] Tossing"] = {
1261712,
},
["[DNT] Summon Rope Drop"] = {
1261716,
},
["[DNT] Boat Vehicle - Movement"] = {
1261717,
1261786,
},
["Ruhmstufe beim Hof in Silbermond"] = {
1261718,
},
["Dem Amboss hinzufügen"] = {
1261721,
1266380,
1266399,
1266412,
},
["Leona anpingen - Reißer besiegt"] = {
1261722,
},
["[DNT] Take Shortcut pt 1"] = {
1261725,
},
["[DNT] Take Shortcut pt 2"] = {
1261728,
},
["Ensemble: Sengender Eroberer"] = {
1261729,
},
["[DNT] Ring Area Trigger"] = {
1261730,
},
["Knochen"] = {
1261760,
},
["[DNT] Take Shortcut pt 3"] = {
1261761,
},
["In beliebige Richtung drehen"] = {
1261762,
},
["Werbung für \"Das Ding, das Ihr schon immer gebraucht habt\" sammeln"] = {
1261767,
},
["Trittsteinset aus Suramar sammeln"] = {
1261768,
},
["Blasenblitzangriff"] = {
1261771,
},
["Saronitschlick"] = {
1261777,
1261799,
},
["Nekrotischer Teleport"] = {
1261779,
1261783,
1261788,
1261790,
1280089,
1280124,
1280128,
1299579,
1299590,
1299591,
},
["<DNT> - Obelisk Destroyed Visual"] = {
1261789,
},
["Porzellanklingenspitze"] = {
1261796,
1261803,
1261807,
1261822,
1261823,
1261824,
1261826,
1261827,
1261828,
},
["Zul'Aman starten"] = {
1261798,
},
["[DNT] Event Boundary - Cancel All"] = {
1261801,
1284942,
},
["Höhenvorteil"] = {
1261802,
},
["Near Delve [DNT]"] = {
1261805,
},
["Entziehende Kälte"] = {
1261806,
1261808,
},
["[DNT] Void Orb - Ground Effect - Spawning  (JTL)"] = {
1261814,
},
["Geisterkanone"] = {
1261815,
1263765,
1263846,
},
["[DNT] Death of Hakkar Convo Trigger - Conversation"] = {
1261819,
},
["[DNT] Death of Hakkar Convo Trigger"] = {
1261820,
},
["Entwirrter Nullkern"] = {
1261831,
},
["Verderbter Nullkern"] = {
1261832,
},
["Verzahnung"] = {
1261833,
},
["OnLunkerr Handler (Harpooned!) [DNT]"] = {
1261835,
},
["Fanatischer Nullkern"] = {
1261837,
},
["Hungernder Nullkern"] = {
1261838,
},
["Rissblüte"] = {
1261839,
},
["Harandar beginnen"] = {
1261841,
},
["Leerensturm starten"] = {
1261842,
},
["Kryostampfer"] = {
1261847,
},
["Kleine gilnearische Windmühle sammeln"] = {
1261850,
},
["Elegante gepolsterte Chaiselongue sammeln"] = {
1261851,
},
["Offenes elegantes Elfenfass sammeln"] = {
1261852,
},
["Eleganten geschwungenen Tisch sammeln"] = {
1261853,
},
["[DNT] End Convo Trigger - Conversation"] = {
1261855,
},
["[DNT] Q05 End Convo Trigger"] = {
1261856,
},
["Scheuchtotem des Schneewehenstamms sammeln"] = {
1261857,
},
["Gilnearischen grünen Trank sammeln"] = {
1261858,
},
["Gilnearischen Briefkasten sammeln"] = {
1261859,
},
["Gilnearische Karte sammeln"] = {
1261860,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cauldron01.m2"] = {
1261861,
},
["Conjure Refreshment - COSMETIC ONLY [DNT]"] = {
1261862,
},
["Adlerauge des Weltenwanderers"] = {
1261866,
1262336,
1262337,
1262338,
1262339,
1262341,
1262344,
},
["Drei in einer Reihe"] = {
1261869,
},
["Retorte des nerubischen Alchemisten"] = {
1261878,
},
["Elixierflasche des Drachen"] = {
1261882,
},
["Singularität stabilisieren"] = {
1261883,
1262599,
},
["[DNT] Stabilize Singularity"] = {
1261884,
1261886,
1261887,
1262608,
},
["Grüne Vase aus Valdrakken"] = {
1261885,
},
["12.0 Delves - TwilightsBlade02 - V03 - Entangler Summon: Spawn Spell (Hufton)"] = {
1261889,
},
["[DNT] Stabilize Singularity - Cancel All"] = {
1261890,
},
["[DNT] Stabilize Singularity - Cancel All + Teleport"] = {
1261891,
},
["Hängender Kessel aus Valdrakken"] = {
1261892,
},
["Luchsauge des Schmugglers"] = {
1261893,
1262294,
1262295,
1262297,
1262298,
1262299,
1262300,
},
["Giftpräzisionsschüsse"] = {
1261895,
1262056,
1262057,
1262108,
1262109,
1262110,
1262111,
},
["Signalkohlenpfanne aus Schwingenrast"] = {
1261896,
},
["[DNT] Maella Attack"] = {
1261897,
},
["Heimgesuchte Waffen"] = {
1261898,
1261917,
1261928,
1261956,
1261957,
1261959,
1261963,
1278258,
},
["Artefaktassistenz"] = {
1261900,
},
["Leerensturmtaschen"] = {
1261902,
},
["[DNT] Flight Ring Visual Only"] = {
1261904,
1264112,
},
["Verschlingende Leerenklinge"] = {
1261906,
1261908,
1261932,
1261934,
1262004,
1262007,
1262168,
1262169,
1262198,
1262395,
},
["Elektrifizierter Nebel"] = {
1261909,
},
["Zutaten vermischen beginnen"] = {
1261910,
},
["[DNT] Ethereal Gate Attachment (inactive)"] = {
1261912,
},
["Gewichtete Sprenggeschosse"] = {
1261913,
1262120,
1262121,
1262123,
1262140,
1262141,
1262142,
1262146,
1262147,
},
["Kryosplitter"] = {
1261915,
1261916,
1261921,
},
["Grimoire der fünf Schwärme"] = {
1261919,
},
["Den ungebundenen Raum betreten"] = {
1261920,
},
["[DNT] Stabilizing Singularity"] = {
1261922,
1261925,
1262601,
},
["Kaiju Egg Visual"] = {
1261924,
},
["[DNT] Ethereal Gate Attachment (active)"] = {
1261926,
},
["[DNT] Player Clone Mod Phase"] = {
1261927,
},
["Drakonisches Schreiberbecken"] = {
1261933,
},
["Kaijuei"] = {
1261935,
},
["Wandteppich der fünf Schwärme"] = {
1261940,
},
["[DNT] Kill Credit - Item Proxy"] = {
1261942,
},
["B0P, Kurator der Bumms"] = {
1261945,
1261968,
1262512,
},
["Himmelshornpfeildrachen sammeln"] = {
1261949,
},
["Hängenden Pfeildrachen sammeln"] = {
1261950,
},
["Himmelshornadlerdrachen sammeln"] = {
1261951,
},
["Banner der Bluttotems sammeln"] = {
1261952,
},
["Teppich aus Camp Narache sammeln"] = {
1261953,
},
["Schleiergesicherter Animazapfen"] = {
1261958,
},
["[DNT] Teleport Reset Treasure"] = {
1261960,
},
["Geschwindigkeitsböe"] = {
1261961,
},
["[DNT] Speed Buff Cosmetic"] = {
1261962,
},
["[DNT] Cosmetic Anguish Beam"] = {
1261965,
},
["[DNT] Ping Vehicle - Stun"] = {
1261967,
},
["12.0 Delves - Hex Trolls - NPCs Interact - Ad on Aura - Attack and Knockdown (Hufton)"] = {
1261969,
},
["Zermalmender Riss"] = {
1261970,
1261973,
1261986,
1261987,
},
["M0LL1, atomare Anomalie"] = {
1261971,
},
["Sündentalgkerzen"] = {
1261972,
},
["Vom Fisch gefällt"] = {
1261974,
},
["[DNT] Phase Dive Bunny Area Trigger"] = {
1261975,
},
["[DNT] WQ 12 - Completion"] = {
1261977,
},
["[DNT] Snowroller Table Visual"] = {
1261978,
},
["Lichtgerufener Ruhestein"] = {
1261979,
},
["Juwelenbesetzter Venthyrkelch"] = {
1261980,
},
["Meditationsbecken des Aspiranten"] = {
1261982,
},
["Schatten von Nathreza"] = {
1261984,
1261990,
1261992,
1262710,
},
["[DNT][No visual]Bubble pull bubble"] = {
1261989,
},
["Blutblüte werfen"] = {
1261991,
},
["Animaflasche der Venthyr"] = {
1261998,
},
["[DNT] Teleport to Nagrand"] = {
1261999,
},
["[DNT] Phase Wading on Remove"] = {
1262000,
},
["[dnt] Arcane Channeling / Precast"] = {
1262003,
},
["Flaschenlampe aus Boralus"] = {
1262005,
},
["[DNT]Bubble pull bubble"] = {
1262006,
},
["[DNT] Fear - Periodic"] = {
1262009,
},
["Orcischer Teufelsblutkessel"] = {
1262011,
},
["[DNT] Cheerbringer Table Visual"] = {
1262012,
},
["Cell Chosen 001"] = {
1262018,
},
["Kolossale Stöße"] = {
1262020,
1262053,
1262059,
1262195,
1262197,
1262199,
},
["[DNT] Anguish Nova"] = {
1262021,
},
["Gletscherüberladung"] = {
1262022,
1262029,
1262043,
1262098,
1275679,
1275687,
1275801,
1275809,
1275816,
1283835,
},
["[DNT] Ping End Leona"] = {
1262027,
},
["Zorn von Nathreza"] = {
1262028,
1278047,
},
["[DNT] Knock Backwards (movement force)"] = {
1262030,
},
["Toast [DNT]"] = {
1262032,
},
["Geschenk der Wildnis"] = {
1262034,
},
["(DNT) Send Event"] = {
1262037,
1263666,
},
["Strahlerzustellung!"] = {
1262038,
},
["[DNT] Blaster Power Up"] = {
1262047,
},
["X-Trem-Winterstrahler"] = {
1262048,
},
["[DNT][No visual]Murloc cancel all aura"] = {
1262052,
},
["Verdunkelt"] = {
1262055,
1300246,
},
["Generic Run around and despawn Spell[DNT]"] = {
1262058,
},
["[DNT] Blaster Table Visual"] = {
1262061,
},
["Channel: Arcane Lightning to Target [DNT]"] = {
1262065,
},
["Ketan"] = {
1262066,
1262068,
},
["[DNT] Trap Pickup: Smoke"] = {
1262067,
},
["Fluxkollaps"] = {
1262074,
1262084,
1262088,
1262089,
1264026,
1264029,
1264037,
1264040,
1264048,
1264134,
},
["Verdichtete Verwünschung"] = {
1262075,
1262351,
},
["Heilige springende Handgranate"] = {
1262076,
1262077,
1262078,
1262079,
1262080,
1262081,
1262082,
1262396,
1262397,
1262398,
1262400,
1262401,
1262402,
1292874,
},
["Heiliger Einschlag"] = {
1262083,
1289366,
},
["Verzweifelte Seele beschwören"] = {
1262094,
},
["Verfluchtes Wachstum"] = {
1262096,
},
["[DNT] Trap Pickup: Void"] = {
1262099,
},
["[DNT] Trap Pickup: Sand"] = {
1262100,
},
["[DNT] Trap Pickup: Song Bird"] = {
1262101,
},
["Requisitenjagd, Falle aufheben: Rauch und Spiegel"] = {
1262102,
},
["Requisitenjagd, Falle aufheben: Sphäre der Leere"] = {
1262103,
},
["Blutblüten beimengen"] = {
1262104,
},
["Requisitenjagd, Falle aufheben: Sandverzerrung"] = {
1262106,
},
["Requisitenjagd, Falle aufheben: Singvogel"] = {
1262107,
},
["Zeitverlorener Erlass"] = {
1262112,
1262220,
1262380,
1262381,
1262382,
1262383,
1262385,
1262386,
},
["Leerenbomben"] = {
1262115,
1262116,
1262118,
},
["Zutaten vermischen"] = {
1262117,
1262219,
1262225,
},
["Tasche mit Sand füllen"] = {
1262119,
},
["Kafapresse aus Dalaran sammeln"] = {
1262122,
},
["Leber werfen"] = {
1262127,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging01_Off.m2"] = {
1262131,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging02_Off.m2"] = {
1262132,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_ChaiseLounge01.m2"] = {
1262133,
},
["[DNT] Drop Icy Patch"] = {
1262134,
},
["Geschupptes Zwielichtmosaik sammeln"] = {
1262136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn04.m2"] = {
1262137,
},
["Evaluate Conditions [DNT]"] = {
1262138,
},
["Dunkle Konstellation"] = {
1262148,
1266344,
1266353,
1266388,
1266584,
1266586,
1266587,
1271586,
1271777,
1271789,
1271790,
1271794,
1271795,
1276040,
1276041,
1289691,
1289692,
1289693,
1289694,
1289697,
1289698,
1289699,
},
["Flaschenlieferung der Zandalari"] = {
1262151,
},
["Sternenhelles Wahrsagebecken"] = {
1262152,
},
["Brunnen mit Ableger des Arcan'dor"] = {
1262154,
},
["[DNT] Ping Vehicle - Speed"] = {
1262155,
},
["[DNT] Stun - Spawn Visual"] = {
1262158,
},
["Die Gefallenen erwecken"] = {
1262162,
1262165,
1262171,
1262177,
},
["[DNT] Ping Shark - Stun"] = {
1262174,
},
["[DNT] SendEvent: Q02ab Accepted"] = {
1262175,
},
["[DNT] Ping Vehicle - Kill Credit"] = {
1262183,
},
["[DNT] SendEvent: Q03ab Accepted"] = {
1262190,
},
["[dnt] WMO Area Trigger"] = {
1262211,
},
["AttackUnarmed>Dodge [DNT]"] = {
1262213,
},
["[DNT] Mix 2nd Ingredient"] = {
1262221,
},
["[DNT] Mix 3rd  Ingredient"] = {
1262226,
},
["Kanalisiert Leerenenergien"] = {
1262235,
},
["Schatten herbeirufen"] = {
1262236,
1262241,
},
["Brunnen der Nachtspitze"] = {
1262238,
},
["Leichtgewicht"] = {
1262242,
1262260,
1262634,
},
["Der Jagd hingeben"] = {
1262251,
1262342,
1266149,
1266158,
},
["Demoralisierender Schrei"] = {
1262253,
},
["Gewählte Falle"] = {
1262254,
},
["Anhaltende Leerenessenz"] = {
1262255,
1262258,
},
["Schwärmenden Blutling erschaffen"] = {
1262264,
1268729,
1270420,
},
["[DNT] Hold Crystal in Hand"] = {
1262269,
},
["Gerberrahmen des Hochbergs"] = {
1262273,
},
["[DNT] Force Demon Creator to Send Event"] = {
1262274,
},
["[DNT] Send Event: Enter Shooting Seat"] = {
1262277,
},
["Überfließende Leerenspitze"] = {
1262278,
1262279,
1262282,
1262284,
1262387,
1262388,
1262389,
1262392,
1262393,
1262394,
1315484,
1315485,
1315486,
1315487,
},
["[DNT] Override Name: Hungering Voidwalker"] = {
1262280,
},
["Überfließen"] = {
1262281,
},
["[DNT] Air Control - Double Jump Hover"] = {
1262290,
},
["[DNT] Channeler Cosmetic Spell"] = {
1262292,
},
["Gigantogröße"] = {
1262301,
},
["Intensives Mogukohlenbecken"] = {
1262302,
},
["Tischlampe der Pandaren"] = {
1262306,
},
["Stehende Rauchlampe"] = {
1262308,
},
["[DNT]Despawn Portal"] = {
1262313,
},
["Zwielichtfeuerkanister"] = {
1262318,
},
["Abgrundbund"] = {
1262320,
},
["Raptorfuror"] = {
1262323,
},
["Keller leeren"] = {
1262329,
1262765,
1262768,
1263438,
},
["[DNT] Artificer Cosmetic Spell"] = {
1262330,
1276602,
},
["Glasflasche aus Lohenscheit"] = {
1262331,
},
["11.2.5 Remix - Legion - Debug/Internal - Stamina Test - Cheat Add Stamina"] = {
1262333,
},
["Kleine gilnearische Windmühle"] = {
1262340,
},
["[DNT] Air Control Fall Safety"] = {
1262349,
},
["Rauchlampe"] = {
1262357,
},
["[DNT] Create Cabbage"] = {
1262366,
},
["Wandteppich \"Einigkeit der Dornen\""] = {
1262370,
},
["Highlight Silence (DNT)"] = {
1262371,
},
["[DNT] Teleport to TB"] = {
1262374,
},
["[DNT] Teleport to the Maw"] = {
1262379,
1322719,
},
["Kohl ausreißen"] = {
1262403,
},
["Bizarre Infektion"] = {
1262404,
},
["[DNT] Create Carrot"] = {
1262405,
},
["Traum entwirren"] = {
1262406,
},
["Tödliche Kalibrierung"] = {
1262408,
1262409,
},
["[DNT] Summon Dog"] = {
1262413,
},
["Cancel Bot (DNT)"] = {
1262414,
},
["[DNT] Drustvar Quest Start"] = {
1262417,
},
["Funke der Strahlen"] = {
1262418,
1270579,
1283429,
},
["[DNT]  Quest Complete"] = {
1262420,
},
["Kokosnuss sammeln"] = {
1262423,
},
["Cell Chosen By Function"] = {
1262426,
},
["Bananen sammeln"] = {
1262430,
},
["Astalors Verachtung"] = {
1262431,
},
["Bananen durchwühlen"] = {
1262432,
1262433,
1262434,
},
["Lauffeuerteer"] = {
1262435,
},
["Kienäpfel sammeln"] = {
1262440,
},
["[DNT] Ping Truffles"] = {
1262443,
},
["Turmsalat ausreißen"] = {
1262444,
},
["Collect [DNT] [AUTOGEN] ZANGARLAMPPOST01.M2"] = {
1262445,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOM05.M2"] = {
1262446,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMSHELF01.M2"] = {
1262447,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMTREE06.M2"] = {
1262448,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMWATER02.M2"] = {
1262449,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMWATER03.M2"] = {
1262450,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEBLUE03.M2"] = {
1262451,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEGREEN03.M2"] = {
1262452,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEPURPLE03.M2"] = {
1262453,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEWITHERED01.M2"] = {
1262454,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEWITHERED02.M2"] = {
1262455,
},
["[DNT] Create Lettuce"] = {
1262456,
},
["Collect [DNT] [AUTOGEN] EBONBLADE_BANNER01.M2"] = {
1262457,
},
["Collect [DNT] [AUTOGEN] G_SporeMushroom.m2"] = {
1262458,
},
["Collect [DNT] [AUTOGEN] SPORELIGHT01.M2"] = {
1262459,
},
["Collect [DNT] [AUTOGEN] SPORELIGHTYELLOW01.M2"] = {
1262460,
},
["[DNT] Truffle Mound"] = {
1262461,
},
["Ping Dirt [DNT]"] = {
1262466,
},
["[DNT] Ping Arfus"] = {
1262473,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_ControlConsole01.m2"] = {
1262477,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_MachinePart05.m2"] = {
1262478,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_MachinePart07.m2"] = {
1262479,
},
["Collect [DNT] [AUTOGEN] 8DU_MECHAGON_LANTERN.m2"] = {
1262480,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_LargeMachine01_BLANK.m2"] = {
1262481,
},
["Recyclingofen aus Gnomeregan sammeln"] = {
1262482,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_ChargingStation02.m2"] = {
1262483,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_JunkyardDoor01.m2"] = {
1262484,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03_Off.m2"] = {
1262495,
},
["Räuberische Leere"] = {
1262506,
1262507,
},
["Ketten der Unterwerfung"] = {
1262509,
1262537,
1262541,
1262704,
1277343,
1277345,
},
["Abyssische Verstärkung"] = {
1262526,
1262527,
},
["[DNT]Transform"] = {
1262531,
},
["[DNT]Aura"] = {
1262538,
},
["[DNT]Jump Charge"] = {
1262539,
1262540,
},
["[DNT] Ping Spar Targets - AICast"] = {
1262543,
},
["[DNT] Stable Area Visual"] = {
1262544,
},
["[DNT] Highlight Enemy"] = {
1262545,
},
["[DNT] Highlight Enemy - Player Aura"] = {
1262546,
},
["Bombenspore tragen"] = {
1262560,
},
["Verbindungsstärke"] = {
1262562,
},
["Geschenk der Klinge"] = {
1262565,
},
["Überspringender Sturm"] = {
1262569,
1262580,
1262586,
1262600,
1262614,
},
["12.0 Delves - Twilights Blade - NPCs Interact - Ad on Aura: CustomSpell04 + Cower (Hufton)"] = {
1262570,
},
["Ensemble: Nachtschwarzes Gewand des Zauberers"] = {
1262572,
},
["Ascheweihe"] = {
1262573,
1267140,
},
["Ensemble: Azurblaues Gewand des Zauberers"] = {
1262576,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1262578,
},
["Brandmal des Geißelfürsten"] = {
1262582,
1262596,
},
["Cell Chosen 002"] = {
1262583,
},
["Ensemble: Sepiafarbenes Gewand des Zauberers"] = {
1262584,
},
["Ensemble: Grasgrünes Gewand des Zauberers"] = {
1262585,
},
["Cancel Highlights (DNT)"] = {
1262587,
},
["Attack1H>Dodge [DNT]"] = {
1262589,
},
["Sparring Aura: 1H>Wound/1H>Dodge (Faster)"] = {
1262590,
},
["Ensemble: Wolkiges Gewand des Zauberers"] = {
1262591,
},
["Ensemble: Tiefblaues Gewand des Zauberers"] = {
1262592,
},
["Zellbeschwörung"] = {
1262597,
1270284,
},
["Grab ausheben"] = {
1262598,
1263400,
1276644,
1276645,
1276646,
1276647,
},
["Library [DNT]"] = {
1262606,
},
["[DNT] Untethered Visual"] = {
1262609,
},
["Waffen der Mauer"] = {
1262610,
},
["Prügelei auf dem Schlachtfeld"] = {
1262612,
},
["Ensemble: Tarnfarbenes Gewand des Zauberers"] = {
1262613,
},
["Ensemble: Ziegelrotes Gewand des Zauberers"] = {
1262615,
},
["Highlight Disrupt  (DNT)"] = {
1262620,
},
["Highlight Wind Shear (DNT)"] = {
1262621,
},
["Highlight Mind Freeze (DNT)"] = {
1262622,
},
["Knocheninfusion"] = {
1262625,
1276648,
},
["Kotoffel"] = {
1262626,
},
["Eiersackplatsch"] = {
1262627,
},
["Erwachender Geist"] = {
1262628,
1263631,
},
["Arkanfleck"] = {
1262630,
1264042,
},
["[DNT] Untethered Tether Spawn Visual"] = {
1262631,
},
["Zerbrechliches Feld"] = {
1262632,
1270246,
},
["Ensemble: Lebhaftes Gewand des Zauberers"] = {
1262639,
},
["Ensemble: Verblasstes Gewand des Zauberers"] = {
1262640,
},
["Ensemble: Karottenfarbenes Gewand des Zauberers"] = {
1262641,
},
["Ensemble: Rosiges Gewand des Zauberers"] = {
1262642,
},
["Ensemble: Pflaumenfarbene Gewandung des Zauberers"] = {
1262644,
},
["Flache Gräber"] = {
1262646,
1262726,
1263115,
1276640,
},
["Seelen auslöschen"] = {
1262648,
1262652,
1262663,
1262665,
},
["[DNT] Phase Visuals"] = {
1262657,
},
["Großer Schnapper"] = {
1262658,
},
["Unterdrückendes Schmettern"] = {
1262660,
1262661,
},
["Void Rift RP Text"] = {
1262666,
},
["Yu'lons Avatar"] = {
1262667,
},
["[DNT] Check Auras for Kill Credit"] = {
1262671,
1320865,
},
["Fließende Weisheit"] = {
1262672,
1262682,
},
["[DNT] Set Housing Return Location"] = {
1262673,
},
["Ensemble: Gewandung des Hara'tiwurzeltänzers"] = {
1262677,
},
["Ensemble: Tracht des Hara'tiwurzelhüters"] = {
1262685,
},
["Ethereal Prisoners Target Arrow [DNT]"] = {
1262686,
},
["12.0 Delves - Fungarians03 - V01 - Spell Visual: Dizzy (Hufton)"] = {
1262687,
},
["Ensemble: Kleidung des Hara'tispähers"] = {
1262689,
},
["Highlight Counterspell (DNT)"] = {
1262690,
},
["Highlight Kick (DNT)"] = {
1262691,
},
["Highlight Counter Shot (DNT)"] = {
1262692,
},
["Ensemble: Rüstung des Hara'tiwächters"] = {
1262693,
},
["Highlight Muzzle (DNT)"] = {
1262696,
},
["Highlight Solar Beam (DNT)"] = {
1262698,
},
["Highlight Skull Bash (DNT)"] = {
1262700,
},
["Gekonnter Lichtblütenbeschuss"] = {
1262705,
1262709,
1262715,
1262716,
1262718,
},
["Highlight Spear Hand Strike (DNT)"] = {
1262706,
},
["Highlight Quell (DNT)"] = {
1262708,
},
["Highlight Pummel  (DNT)"] = {
1262712,
},
["Verfluchtes Totem"] = {
1262721,
},
["Ensemble: Karmesinrote Gewandung des Zauberers"] = {
1262725,
},
["[DNT] Domanaar Void Orb Channel"] = {
1262727,
},
["Ensemble: Violette Gewandung des Zauberers"] = {
1262728,
},
["Ensemble: Aquatische Gewandung des Zauberers"] = {
1262729,
},
["Ensemble: Verschneite Gewandung des Zauberers"] = {
1262730,
},
["Feed - Override"] = {
1262731,
},
["Ensemble: Sonnige Gewandung des Zauberers"] = {
1262732,
},
["Ausbrechendes Lichtecho"] = {
1262736,
},
["Ausbrechendes Leerenecho"] = {
1262737,
},
["Arathi Highlands Warlock Check (DNT)"] = {
1262741,
},
["Raureifausbruch"] = {
1262742,
1262745,
1262750,
1262772,
1262842,
1263119,
1276191,
1276239,
1276511,
},
["Rumtob'n"] = {
1262743,
1262744,
},
["Complete Warlock Step (DNT)"] = {
1262748,
},
["Template - Trinket - Stat Effect"] = {
1262752,
},
["Stampede der Uralten"] = {
1262756,
},
["Bürde des Versteckten"] = {
1262759,
1262771,
1263134,
},
["Knallende Fässer"] = {
1262764,
},
["Hider Burden - Attracting Attention"] = {
1262767,
1263135,
},
["Highlight Rebuke (DNT)"] = {
1262770,
},
["[DNT] Soothing Mist Held Item Test"] = {
1262780,
},
["Mal des Magierauges"] = {
1262824,
},
["Stanzpfeifes Postportal"] = {
1262825,
},
["[DNT] Defense Position Base"] = {
1262826,
},
["Sternenkonsole der Aldor"] = {
1262828,
},
["Arbeitstisch des Apothekers"] = {
1262829,
},
["[DNT] Steward Tees Up Teleport"] = {
1262831,
},
["Smaragdjungtier"] = {
1262832,
},
["[DNT] Teleport Removal Aura - Cover"] = {
1262833,
},
["Chloro-Form"] = {
1262834,
1262835,
1262838,
},
["Goldschuppenspitze"] = {
1262837,
},
["[DNT] Inquisitive Bee - Self Spawn"] = {
1262839,
},
["Blutdrache des galaktischen Gladiators"] = {
1262840,
},
["[DNT] Teleport Removal Aura - For Realz"] = {
1262841,
},
["Dualität"] = {
1262843,
},
["Geschmolzener Frost"] = {
1262844,
},
["Geisterhieb"] = {
1262846,
1262848,
1262854,
1262858,
1262903,
1262913,
1262924,
1262927,
1263142,
1263143,
1263144,
1263145,
1263146,
1263147,
1269144,
},
["Azurdonnerschuppensäule"] = {
1262850,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Sparring (Hufton)"] = {
1262851,
},
["FX - Helpers - VoidSpire - 01 - Pool - Aura - EZ"] = {
1262852,
},
["Virulente Tinte"] = {
1262855,
},
["Mächtiger Heiltrank"] = {
1262857,
},
["[DNT] Talking Head: Scenario C1 S2"] = {
1262864,
},
["Rahmenpfosten aus Nazjatar sammeln"] = {
1262867,
},
["Geisteranemonen sammeln"] = {
1262868,
},
["Elegante Tortenplatte aus Silbermond sammeln"] = {
1262869,
},
["Partyplatte aus Immersang sammeln"] = {
1262870,
},
["Leeres Bücherregal des Lehrensuchers sammeln"] = {
1262871,
},
["Badewanne aus Orgrimmar sammeln"] = {
1262872,
},
["Aasessenz"] = {
1262873,
},
["Gangzwinger Mk. 11"] = {
1262886,
},
["Sporenstrahl"] = {
1262892,
},
["Stand Here Area Trigger Properties Visual [DNT]"] = {
1262893,
},
["Knurri freilassen"] = {
1262898,
},
["Sonnengeschmiedetes Ledermesser"] = {
1262899,
},
["F'liks freilassen"] = {
1262904,
},
["Sonnengeschmiedetes Kürschnermesser"] = {
1262905,
},
["T'omm freilassen"] = {
1262906,
},
["N'ala freilassen"] = {
1262907,
},
["Permanent Feign Death (Lightbloom, Dragonhawk) - COSMETIC AURA ONLY"] = {
1262909,
},
["Ensemble: Verderbtes Ornat des Kreuzfahrers"] = {
1262915,
},
["Permanent Feign Death (Lightbloom, Lynx) - COSMETIC AURA ONLY"] = {
1262917,
},
["[Do not use][DNT][UX ONLY]Bubble of Reclamation"] = {
1262918,
},
["Sonnengeschmiedete Spitzhacke"] = {
1262919,
},
["[Do not use][DNT][UX ONLY]Tidepiercer's Rush"] = {
1262921,
},
["[DNT] Domanaar Tower - Shield Effects + Collision"] = {
1262922,
},
["Do, Kind von Filo"] = {
1262925,
},
["<DNT> 12.0.5 Sites - Generic - Corrupted Creature Spawn"] = {
1262931,
},
["Disable Initial Beckon [DNT]"] = {
1262932,
1275546,
},
["Enable Initial Beckon [DNT]"] = {
1262933,
1275545,
},
["[dnt] shadow power no stance"] = {
1262936,
},
["Kraft aufladen"] = {
1262940,
},
["Mag'harbanner der Scherbenwelt sammeln"] = {
1262944,
},
["Arakkoavogelscheuche sammeln"] = {
1262945,
},
["Totem des Klauenkönigs sammeln"] = {
1262946,
},
["Holoprojektorsockel der Draenei sammeln"] = {
1262947,
},
["Kryokapsel der Festung der Stürme sammeln"] = {
1262948,
},
["Webrahmen der Draenei sammeln"] = {
1262949,
},
["Draeneitransmitter sammeln"] = {
1262950,
},
["Kristallwegweiser sammeln"] = {
1262951,
},
["Vergoldeten runden Draeneitisch sammeln"] = {
1262952,
},
["Bücherregal der Aldor sammeln"] = {
1262953,
},
["Wandleuchte aus Shattrath sammeln"] = {
1262954,
},
["Laternenmast aus Shattrath sammeln"] = {
1262955,
},
["Prächtiges Tuch der Verbannten sammeln"] = {
1262956,
},
["Silberne Bank aus Dalaran sammeln"] = {
1262957,
},
["Pfosten aus Dalaran sammeln"] = {
1262958,
},
["Wiedererscheinen des Bosses"] = {
1262959,
},
["Postsack der Wolvar sammeln"] = {
1262960,
},
["Golddurchwirktes Dalaranbanner sammeln"] = {
1262963,
},
["Bücherregal des Dalarangelehrten sammeln"] = {
1262964,
},
["Sonnenkronleuchter der Kirin Tor sammeln"] = {
1262965,
},
["Kiste der Kirin Tor sammeln"] = {
1262966,
},
["Straßenschild aus Dalaran sammeln"] = {
1262968,
},
["Glastisch der Kirin Tor sammeln"] = {
1262969,
},
["Blutkugel der San'layn sammeln"] = {
1262970,
},
["Seuchenkanister aus Eiskrone sammeln"] = {
1262971,
},
["Set des Pandarenalchemisten sammeln"] = {
1262976,
},
["Bank aus Halaa sammeln"] = {
1262977,
},
["Rekonstruierten Mogublitzbohrer sammeln"] = {
1262979,
},
["Kriegsloa"] = {
1262986,
},
["Treibholzfass sammeln"] = {
1262991,
},
["Treibholzhütte des Murlocs sammeln"] = {
1262992,
},
["Treibholzmüllhaufen sammeln"] = {
1262993,
},
["Muschelschuppenstandarte sammeln"] = {
1262994,
},
["Glockenspiel des Murlocs sammeln"] = {
1262995,
},
["Schwärender Impuls"] = {
1262997,
1263000,
},
["Rune des entfesselten Feuers"] = {
1263002,
1279599,
1286970,
},
["Wandregal aus Dalaran sammeln"] = {
1263006,
},
["Fehlgeschlagenen Fehlschlagdetektorpylon sammeln"] = {
1263007,
},
["Automatikhammer von Dalaran sammeln"] = {
1263008,
},
["Juwelierskollektion aus Suramar sammeln"] = {
1263009,
},
["Nagaschuppenbeutel sammeln"] = {
1263010,
},
["Azsharas ewigen Preis sammeln"] = {
1263011,
},
["Kohlenpfanne aus Azshara sammeln"] = {
1263012,
},
["Stuhl der aufstrebenden Seele sammeln"] = {
1263013,
},
["Laternenmast des Ardenwalds sammeln"] = {
1263014,
},
["Maldraxxische Kiste sammeln"] = {
1263015,
},
["Folianten der maldraxxischen Rituale sammeln"] = {
1263016,
},
["Animafass der Kyrianer sammeln"] = {
1263017,
},
["Schrein der Höhlennachtfae sammeln"] = {
1263018,
},
["Hextisch des Mittlers sammeln"] = {
1263019,
},
["Hängekörbe des Ardenwalds sammeln"] = {
1263020,
},
["Große Vorratstruhe aus Revendreth sammeln"] = {
1263021,
},
["Gesteppten Lederteppich des Markgrafen sammeln"] = {
1263022,
},
["Bücherregal des Kartells Ta sammeln"] = {
1263025,
},
["Jetzt aber schnell"] = {
1263027,
},
["Dummy - Active [DNT]"] = {
1263028,
1263967,
},
["Fangkiste des Kartells Xy sammeln"] = {
1263029,
},
["Ensemble: Zwielichtornat des Kreuzfahrers"] = {
1263030,
},
["Titanischen Brunnen aus Tyrhold sammeln"] = {
1263035,
},
["Stuhl des Koboldbuddlers sammeln"] = {
1263037,
},
["Koboldkerzentrio sammeln"] = {
1263038,
},
["Koboldwagen sammeln"] = {
1263039,
},
["Kerzengeschmücktes hölzernes Vordach sammeln"] = {
1263040,
},
["Kerzenständer des Wachsmeisters sammeln"] = {
1263042,
},
["Ensemble: Rachsüchtiges Ornat des Kreuzfahrers"] = {
1263043,
},
["[DNT] Prop: IsFood"] = {
1263069,
},
["[DNT] Event Boundary - Safe"] = {
1263075,
},
["Entwurzelter Peitscher"] = {
1263077,
1263087,
},
["Gereizter Grimmluchs"] = {
1263081,
},
["Holz finden ein/aus"] = {
1263084,
},
["Donnerfelstotem sammeln"] = {
1263085,
},
["Geschnitzten Götzen von Halazzi, Loa der Jagd sammeln"] = {
1263088,
},
["Cancel Vanish and Reapper (With Sound)"] = {
1263091,
},
["Fungusruf"] = {
1263092,
1263094,
1263108,
},
["[DNT] Void Orb - Ground Effect - FX (JTL)"] = {
1263097,
},
["Lichtblütenpeitsche"] = {
1263101,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy04.m2"] = {
1263103,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy05.m2"] = {
1263105,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner03.m2"] = {
1263106,
},
["Gnomartige Statue des üppigen Gartens sammeln"] = {
1263112,
},
["[DNT] Clear Quest Test"] = {
1263116,
},
["Random Conversation (DNT)"] = {
1263117,
},
["Wahrheit verbreiten"] = {
1263118,
},
["Harziger Untergang"] = {
1263121,
},
["Silhouettenbanner der Kirin Tor sammeln"] = {
1263122,
},
["Hängenden Teufelsstahlkäfig sammeln"] = {
1263123,
},
["Kargen Angelständer der Klingenschlucht sammeln"] = {
1263124,
},
["Gilnearische Wäscheleine sammeln"] = {
1263125,
},
["Pandarisches Fischernetz sammeln"] = {
1263126,
},
["Geliebten Plüschelekk sammeln"] = {
1263127,
},
["Fliegenden Himmelshornadlerdrachen sammeln"] = {
1263128,
},
["Raumkrümmungsplattform der K'areshi sammeln"] = {
1263132,
},
["Angelständer der Klingenschlucht sammeln"] = {
1263133,
},
["[DNT] Inquisitive Fly Swarm - Self Spawn"] = {
1263139,
},
["Ensemble: Frommes Ornat des Kreuzfahrers"] = {
1263140,
},
["Naakroanische Kohlenpfanne sammeln"] = {
1263150,
},
["Sammelpylon der Schattenwache sammeln"] = {
1263151,
},
["Portal des Protektorats der K'areshi sammeln"] = {
1263152,
},
["Energieentziehungsgerät der Schattenwache sammeln"] = {
1263153,
},
["[DNT] Void Bait Blocker Aura"] = {
1263233,
},
["Titanischer Brunnen aus Tyrhold"] = {
1263237,
},
["Laternenmast des Ardenwalds"] = {
1263238,
},
["Animafass der Kyrianer"] = {
1263239,
},
["Fangkiste des Kartells Xy"] = {
1263240,
},
["Hextisch des Mittlers"] = {
1263241,
},
["Trommelimpuls"] = {
1263242,
1263279,
1263283,
1263314,
1263340,
},
["Bücherregal des Kartells Ta"] = {
1263243,
},
["Herz des Ochsen"] = {
1263245,
},
["Hängekörbe des Ardenwalds"] = {
1263247,
},
["[DNT] Void Bait Extra Button"] = {
1263248,
},
["Astrales Nachglühen"] = {
1263250,
},
["[DNT] Pinata Candy Despawn"] = {
1263254,
},
["[DNT] Pinata Candy Loot"] = {
1263258,
},
["[DNT] summon candy"] = {
1263259,
1319832,
},
["Vanguard - Devouring Host Name Override"] = {
1263267,
},
["[DNT] summon candy - Periodic"] = {
1263268,
},
["[DNT] Vanguard Cosmetic Phase"] = {
1263270,
},
["Stuhl der aufstrebenden Seele"] = {
1263272,
},
["Behausung"] = {
1263273,
},
["[DNT] Spore Stalker Cosmetics"] = {
1263274,
},
["Nach Sturmhammer rufen"] = {
1263276,
},
["Große Vorratstruhe aus Revendreth"] = {
1263278,
},
["Foliant der maldraxxischen Rituale"] = {
1263285,
},
["Ensemble: Wolliger Wendigo"] = {
1263286,
},
["Hoffnungsvolle Inspiration"] = {
1263287,
},
["Mobilisieren"] = {
1263289,
},
["Schrein der Höhlennachtfae"] = {
1263293,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Force Choke and Strangle (Hufton)"] = {
1263294,
},
["[DNT] Spawn Check: Population"] = {
1263295,
},
["Hereinbrechende Leere"] = {
1263297,
1263304,
},
["[DNT] Murloc Wave"] = {
1263301,
},
["[DNT] Decorating - Disable All the Things - Decor Editor"] = {
1263303,
},
["Gestärkte Verteidigung"] = {
1263306,
},
["Gesteppter Lederteppich des Markgrafen"] = {
1263308,
},
["[DNT]Energy Aura"] = {
1263311,
},
["Maldraxxische Kiste"] = {
1263313,
},
["Waffe halten"] = {
1263315,
},
["[DNT] Decorating - Disable All the Things - Room Editor"] = {
1263316,
},
["Der erweckte Wind"] = {
1263318,
},
["Automatikhammer von Dalaran"] = {
1263319,
},
["Fehlgeschlagener Fehlschlagdetektorpylon"] = {
1263338,
},
["[DNT] Oubliette Cosmetic"] = {
1263341,
},
["Wandregal aus Dalaran"] = {
1263344,
},
["Juwelierskollektion aus Suramar"] = {
1263351,
},
["AI Brain - Twilights Blade - NPCs Interact - Ad on Aura: ChannelCastOmni and Birth (Hufton)"] = {
1263354,
},
["Drohende Hinrichtung"] = {
1263357,
},
["Act 1 - Q05 - Portal to K'aresh [DNT]"] = {
1263359,
},
["Geliebter Plüschelekk"] = {
1263360,
},
["[DNT]Add Speed Bump"] = {
1263362,
},
["Aufsteigende Feuer"] = {
1263363,
},
["Act 1 - Q05 - Portal to K'aresh - Cast After Teleport [DNT]"] = {
1263366,
},
["3 Leere"] = {
1263367,
},
["2 Leere"] = {
1263368,
},
["Himmelspfotenglimmerpelz"] = {
1263369,
},
["1 Leere"] = {
1263370,
},
["0 Leere"] = {
1263371,
},
["Hiding Things (DNT)"] = {
1263379,
1282318,
},
["Decorating Mode (DNT)"] = {
1263381,
},
["Aufsteigende Sterne"] = {
1263382,
1263401,
},
["Dunkelbrutfledderflügel"] = {
1263384,
},
["Purpurlupin"] = {
1263387,
},
["Cell Chosen 003"] = {
1263391,
},
["Cell Chosen 004"] = {
1263392,
},
["Cell Chosen 005"] = {
1263394,
},
["Cell Chosen 006"] = {
1263395,
},
["Cell Chosen 007"] = {
1263396,
},
["Cell Chosen 008"] = {
1263397,
},
["Cell Chosen 009"] = {
1263398,
},
["[DNT] Hold Hammer Aura - Default"] = {
1263404,
},
["[DNT] Hammers On Back Aura - Cosmetic"] = {
1263405,
},
["[DNT] Hold Hammer Aura - Berserker"] = {
1263409,
},
["Cosmetic Stabbing [DNT]"] = {
1263411,
},
["[DNT] Hold Hammer Aura - Weak"] = {
1263414,
},
["L'ura"] = {
1263421,
1263426,
1263428,
1263431,
1263433,
1263434,
1275540,
},
["[DNT] Hold Hammer Aura - Cleave"] = {
1263423,
},
["Mikrosingularität"] = {
1263427,
},
["[DNT] Equip Random Hammers"] = {
1263429,
},
["[DNT] Teleport to Teleport Return"] = {
1263439,
},
["Auf die Zwölf"] = {
1263444,
},
["Infusion des Dämmergespensts"] = {
1263446,
1263447,
},
["Gravitationshaken"] = {
1263451,
},
["Einfachen Knochenbandglücksbringer sammeln"] = {
1263452,
},
["Windzeichenstammesglücksbringer sammeln"] = {
1263453,
},
["Glücksbringer des Amaniträumers sammeln"] = {
1263454,
},
["Blanken Knochenseilglücksbringer sammeln"] = {
1263455,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack01.m2"] = {
1263456,
},
["Geläuterten Trollring sammeln"] = {
1263457,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope01.m2"] = {
1263458,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope02.m2"] = {
1263459,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope03.m2"] = {
1263460,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope04.m2"] = {
1263461,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope05.m2"] = {
1263462,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope06.m2"] = {
1263463,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope07.m2"] = {
1263464,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope08.m2"] = {
1263465,
},
["Brennenden Kiefernzapfen der Amani sammeln"] = {
1263466,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope02_NoAnim.m2"] = {
1263467,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope03_NoAnim.m2"] = {
1263468,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope04_NoAnim.m2"] = {
1263469,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope05_NoAnim.m2"] = {
1263470,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope08_NoAnim.m2"] = {
1263471,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope09_NoAnim.m2"] = {
1263472,
},
["[DNT] Toss Weapon - Impact on Guards"] = {
1263479,
},
["Geliebten Plüschraptor sammeln"] = {
1263485,
},
["Banner des Sandwüterdiplomaten sammeln"] = {
1263486,
},
["Totem des Gezeitenweisen sammeln"] = {
1263487,
},
["Rute des Drustverzauberers sammeln"] = {
1263488,
},
["Kissenrolle des Aspiranten der Kyrianer sammeln"] = {
1263489,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope09.m2"] = {
1263493,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope07_NoAnim.m2"] = {
1263495,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope10_Long_NoAnim.m2"] = {
1263496,
},
["Verstärktes Holzfass sammeln"] = {
1263497,
},
["Leeres verstärktes Holzfass sammeln"] = {
1263498,
},
["Pilzstuhl des üppigen Gartens sammeln"] = {
1263499,
},
["Frühlingsblütenfenster sammeln"] = {
1263500,
},
["Frühlingsblütenpavillon sammeln"] = {
1263501,
},
["Kultiviertes Holzbett sammeln"] = {
1263502,
},
["[DNT]Energy Controller"] = {
1263504,
},
["Phasenspurt"] = {
1263506,
1263509,
1263510,
1263511,
1263512,
1263516,
1263517,
1263518,
1263519,
1263520,
1263521,
1263522,
1277351,
1277352,
1277353,
1277354,
1277355,
1277356,
1280064,
1280065,
1280066,
1280067,
1280070,
1280889,
1284778,
1284790,
1284792,
1284793,
},
["Ermächtigte Leerenbombe"] = {
1263507,
},
["Umbralnova"] = {
1263508,
},
["Strahlaura"] = {
1263513,
1263515,
},
["Blutiges Schlitzen"] = {
1263527,
},
["Abstoßende Kraft"] = {
1263533,
},
["Massenleereninfusion"] = {
1263542,
},
["Überrest der Pein"] = {
1263543,
1263544,
1263545,
},
["Set des Pandarenalchemisten"] = {
1263548,
},
["Rekonstruierter Mogublitzbohrer"] = {
1263551,
},
["[DNT] Forgotten Oubliette - Interact, Increment PDE"] = {
1263552,
1263554,
1263555,
1263556,
1263607,
},
["Pandarisches Fischernetz"] = {
1263553,
},
["[DNT] Forgotten Oubliette - Missile"] = {
1263557,
},
["Blutkugel der San'layn"] = {
1263558,
},
["Seuchenkanister aus Eiskrone"] = {
1263559,
},
["[DNT] Forgotten Oubliette - Feeding Time - Eating Aura"] = {
1263560,
},
["[DNT] Forgotten Oubliette - Feeding Time - Periodic Missile"] = {
1263561,
},
["Silberne Bank aus Dalaran"] = {
1263562,
},
["Straßenschild aus Dalaran"] = {
1263564,
},
["[DNT] Forgotten Oubliette - Feeding Time - Final Meat Missiles"] = {
1263565,
},
["[DNT] Forgotten Oubliette - Feeding Time - Treasure Missile"] = {
1263567,
},
["Bücherregal des Dalarangelehrten"] = {
1263570,
},
["[DNT] Forgotten Oubliette - SendEvent + Blocker"] = {
1263571,
},
["Fluch der Verwandlung"] = {
1263573,
},
["Kiste der Kirin Tor"] = {
1263574,
},
["Pfosten aus Dalaran"] = {
1263575,
},
["Glastisch der Kirin Tor"] = {
1263577,
},
["Player Action React (DNT)"] = {
1263578,
1265011,
},
["Raureifzerschmettern"] = {
1263580,
1263585,
1263588,
1263590,
},
["Lichtgewächs"] = {
1263581,
1263638,
1263645,
1263662,
},
["OnGhost Handler (Harpooned Cosmetic!) [DNT]"] = {
1263584,
},
["Astraler Schemen"] = {
1263589,
},
["Stärkungsschlag"] = {
1263591,
},
["Raureifdetonation"] = {
1263597,
},
["Feder halten"] = {
1263599,
},
["Der Leere ergeben"] = {
1263601,
1263615,
1284095,
1284096,
},
["Hat gerade einen Sprungansturm ausgeführt"] = {
1263603,
},
["Sonnenkronleuchter der Kirin Tor"] = {
1263605,
},
["Cosmetic Luminbulb [DNT]"] = {
1263608,
},
["Postsack der Wolvar"] = {
1263613,
},
["Nekromantische Umkehrung"] = {
1263616,
},
["[DNT]Cynosure Bubble"] = {
1263618,
},
["Entropisches Belagerungsritual"] = {
1263619,
},
["Golddurchwirktes Dalaranbanner"] = {
1263620,
},
["Seelen befehligen"] = {
1263621,
},
["Kosmose"] = {
1263623,
1263626,
1263821,
},
["Auslöschungsriss"] = {
1263625,
1282133,
1282134,
1282135,
1282136,
},
["Silhouettenbanner der Kirin Tor"] = {
1263627,
},
["Speiende Blüte"] = {
1263628,
1271385,
},
["Teppich aus Camp Narache"] = {
1263633,
},
["Spektralfalkenschreiter"] = {
1263635,
},
["Sporen ausstoßen"] = {
1263636,
1263637,
1263639,
1263642,
},
["Kryokapsel der Festung der Stürme"] = {
1263643,
},
["Samen der strahlenden Hoffnung"] = {
1263644,
1263652,
1285918,
},
["Sanft leuchtende Saat"] = {
1263648,
},
["In Wirklichkeit"] = {
1263649,
},
["Holoprojektorsockel der Draenei"] = {
1263654,
},
["Housing Reaction Debug - Show Table - (STM)"] = {
1263655,
},
["Ungesehenes Raubtier"] = {
1263657,
1263658,
1263660,
},
["Housing Reaction Debug - Erase Table"] = {
1263659,
},
["Draeneitransmitter"] = {
1263663,
},
["Ensemble: Erbe der Wandernden Insel"] = {
1263665,
1263719,
1272412,
},
["Summon Students [DNT]"] = {
1263668,
1263672,
},
["Prächtiges Tuch der Verbannten"] = {
1263669,
},
["Abrechnung des Geißelfürsten"] = {
1263671,
1263691,
1263695,
1263700,
1263701,
},
["[DNT] Sniper Rifle Vehicle - Summon Lysikas"] = {
1263673,
},
["[DNT] Summon Decimus"] = {
1263674,
1263689,
1266804,
1267076,
},
["[DNT] SNiper Rifle Vehicle - Ride Vehicle, Aura"] = {
1263678,
},
["[DNT] SNiper Rifle Vehicle - Ride Vehicle Reverse Cast"] = {
1263679,
},
["Lichtsporen"] = {
1263680,
},
["[DNT] Mirror Player"] = {
1263681,
},
["[DNT] Sniper Rifle Vehicle - Maintain Summon"] = {
1263684,
},
["Meißel"] = {
1263685,
},
["Void Energy [DNT]"] = {
1263686,
1263687,
1263694,
},
["[dnt] Summon spell casting bunny"] = {
1263688,
},
["[DNT] Cancel Decimus Aura"] = {
1263690,
},
["Webrahmen der Draenei"] = {
1263692,
},
["Grabstein auswählen"] = {
1263693,
1263749,
1263822,
1263830,
1263833,
1263836,
1263860,
1263862,
1306417,
1306422,
},
["KCtP: Speak to Delegate [DNT]"] = {
1263696,
},
["[DNT] Cosmetic - Loa Avatar Mask"] = {
1263703,
1263705,
1263706,
1263707,
},
["AI Mount Cover [DNT]"] = {
1263708,
},
["[DNT]Cosmic Water Visual"] = {
1263709,
},
["Zerreißendes Zermalmen"] = {
1263710,
},
["Cutscene ZQI - Cleanup [DNT]"] = {
1263712,
},
["Cutscene ZQI - Play [DNT]"] = {
1263713,
},
["Blume der strahlenden Hoffnung"] = {
1263715,
},
["Disharmonische Hymne"] = {
1263718,
1263722,
1263724,
1263728,
1263731,
1263732,
},
["[DNT] Pickup"] = {
1263734,
},
["Herbstapfelbaum aus Elwynn sammeln"] = {
1263736,
},
["Herbstapfelbaum der Gründerspitze sammeln"] = {
1263737,
},
["Silbermondbesen"] = {
1263739,
},
["[DNT] Create Silvermoon Broom"] = {
1263740,
},
["Start Conversation if Condition is True[DNT]"] = {
1263742,
1263758,
},
["Waffenloser Kampf"] = {
1263745,
},
["Strahlender Schwarm"] = {
1263747,
},
["Start Conversation - Send to Q03b [DNT]"] = {
1263748,
},
["Start Conversation - Send to Q05 [DNT]"] = {
1263751,
1263757,
},
["Kill Credit [DNT] SELF"] = {
1263754,
},
["Start Conversation - Send to Q03a [DNT]"] = {
1263755,
},
["Leerenschloss"] = {
1263760,
},
["[DNT] Seeker Statue Cosmetic - Talk 01"] = {
1263761,
},
["Kill Credit [DNT] THREAT LIST"] = {
1263769,
},
["Kill Credit [DNT] PERIODIC AURA"] = {
1263771,
},
["[DNT] Seeker Statue Cosmetic - Talk 02"] = {
1263773,
},
["[DNT] Seeker Statue Cosmetic - Talk 03"] = {
1263776,
},
["Blutrünstiger Ausbruch"] = {
1263781,
1263786,
1263789,
},
["Ins Licht gehen"] = {
1263782,
1263963,
},
["Heiliges Echo"] = {
1263783,
1263785,
1266724,
},
["Endloser Schimmer"] = {
1263787,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5]"] = {
1263790,
},
["Gemeinschaft"] = {
1263791,
},
["Flusspaddel der Klingenschlucht sammeln"] = {
1263792,
},
["Hauerverzierten Steppteppich sammeln"] = {
1263793,
},
["Kleinen Steppteppich sammeln"] = {
1263794,
},
["Astrales Rohrsegment sammeln"] = {
1263795,
},
["Astrales Winkelrohrsegment sammeln"] = {
1263796,
},
["Langes astrales Rohrsegment sammeln"] = {
1263797,
},
["Astrales Eckrohrsegment sammeln"] = {
1263798,
},
["Leere Holzbadewanne sammeln"] = {
1263799,
},
["Bücherregal der Aldor"] = {
1263810,
},
["Vergoldeter runder Draeneitisch"] = {
1263811,
},
["Bank aus Halaa"] = {
1263812,
},
["Kristallwegweiser"] = {
1263813,
},
["Totem des Klauenkönigs"] = {
1263814,
},
["Laternenmast aus Shattrath"] = {
1263815,
},
["Wandleuchte aus Shattrath"] = {
1263817,
},
["Arakkoavogelscheuche"] = {
1263818,
},
["Mag'harbanner der Scherbenwelt"] = {
1263819,
},
["Ungesehenes Schlitzen"] = {
1263827,
1263840,
1263884,
1263885,
1263890,
1271863,
},
["Kristallschaden"] = {
1263828,
1285687,
},
["[DNT] Instakill Other"] = {
1263845,
},
["<DNT> Void Obelisk Spawn"] = {
1263847,
},
["[DNT] Light Trail Scene"] = {
1263848,
},
["Ensemble: Aufwendige kohlschwarze Magiestoffe"] = {
1263852,
},
["Kissenrolle des Aspiranten der Kyrianer"] = {
1263853,
},
["Ensemble: Aufwendige lavendelblaue Magiestoffe"] = {
1263854,
},
["Ensemble: Aufwendige rubinrote Magiestoffe"] = {
1263856,
},
["Ensemble: Aufwendige goldene Magiestoffe"] = {
1263857,
},
["Geliebter Plüschraptor"] = {
1263858,
},
["Banner des Sandwüterdiplomaten"] = {
1263859,
},
["Totem des Gezeitenweisen"] = {
1263870,
},
["Rute des Drustverzauberers"] = {
1263877,
},
["Alkahest"] = {
1263882,
},
["Trauriges Sehnen"] = {
1263897,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Missiles to boss"] = {
1263899,
},
["Ungesehener Prankenhieb"] = {
1263902,
1263903,
1263904,
1263906,
1263908,
},
["[DNT] Rare Pet Cosmetic Sparkles"] = {
1263905,
},
["[DNT] Reputation"] = {
1263907,
},
["[DNT] Light Trail Blocker"] = {
1263910,
},
["Mondflitzer"] = {
1263911,
},
["[dnt] Channel: Capture Arcane"] = {
1263914,
},
["[DNT] Chloroceros Bud"] = {
1263915,
},
["Kühlkrabbler"] = {
1263916,
},
["Armschienen der Verdammniswache"] = {
1263917,
},
["Mysteriös"] = {
1263918,
},
["[DNT] Bird Direction"] = {
1263919,
1263921,
1263922,
1263923,
1263924,
1286559,
1286562,
1286565,
1286568,
1286569,
1286583,
1286584,
1318367,
1318368,
1318438,
1318439,
1318440,
1318441,
1318442,
1318443,
1318444,
1318557,
1318558,
1318559,
1318560,
1318561,
1318562,
1318563,
1318570,
1318571,
1318572,
1318573,
1318574,
1318575,
1318576,
1326871,
1326872,
1326874,
1326878,
1326884,
1326885,
1326886,
1331557,
1332968,
},
["In Sonnenlicht geboren"] = {
1263920,
1264050,
},
["Prächtigen Anhänger von Rukhmar sammeln"] = {
1263925,
},
["Schriften von Reshad dem Ausgestoßenen sammeln"] = {
1263926,
},
["Schriftrolle des Jüngers sammeln"] = {
1263927,
},
["Alchemiewerkzeuge der Arakkoa sammeln"] = {
1263928,
},
["Runden Tisch der Himmelsnadel sammeln"] = {
1263929,
},
["Hohes Bibliotheksregal der Arakkoa sammeln"] = {
1263930,
},
["Hohes Alchemistenregal der Arakkoa sammeln"] = {
1263931,
},
["Hohes Regal der Arakkoa sammeln"] = {
1263932,
},
["Statue \"Aufsteigender Ruhm von Rukhmar\" sammeln"] = {
1263933,
},
["Unverderbtes Auge von Terokk sammeln"] = {
1263936,
},
["Teleport nach Silbermond"] = {
1263937,
},
["Hunger des ungesehenen Raubtiers"] = {
1263939,
},
["Chaoskugeln"] = {
1263940,
1263943,
1263950,
1263953,
1263958,
1264232,
},
["Höllisches Schnellfeuer"] = {
1263941,
},
["Husch..."] = {
1263942,
},
["[DNT]Goods Tracker - Alchemy"] = {
1263944,
},
["[DNT]Goods Tracker - Books"] = {
1263945,
},
["[DNT]Goods Tracker - Cloth"] = {
1263946,
},
["Summon Students - Twilight Cult [DNT]"] = {
1263948,
1263960,
1264058,
},
["[DNT]Goods Tracker - Food"] = {
1263949,
},
["[DNT]Goods Tracker - Fossils"] = {
1263951,
},
["[DNT] Nanea Shoulders"] = {
1263952,
},
["[DNT]Goods Tracker - Gemstones"] = {
1263954,
},
["[DNT]Goods Tracker - Instruments"] = {
1263955,
},
["[DNT]Goods Tracker - Spices"] = {
1263956,
},
["[DNT]Goods Tracker - Weapons"] = {
1263957,
},
["Schleichjäger"] = {
1263962,
},
["Tragbarer Leereneifer"] = {
1263966,
},
["Fenster von Möbelmaat sammeln"] = {
1263973,
},
["Freiliegendes astrales Eckrohrsegment sammeln"] = {
1263974,
},
["Freiliegendes langes astrales Rohrsegment sammeln"] = {
1263975,
},
["Near Key [DNT]"] = {
1263976,
},
["[DNT] Cheese Platter NOT USED"] = {
1263981,
},
["Kondensierte Masse"] = {
1263983,
1285807,
1287450,
},
["[DNT] Passenger Shrink"] = {
1263990,
},
["[DNT] Remove Passenger Shrink"] = {
1263991,
},
["[DNT] Phase-Lost Player Vehicle"] = {
1263992,
},
["[DNT] Ride Player"] = {
1263993,
},
["[DNT] Avenging Wrath Cosmetic"] = {
1264002,
},
["Ensemble: Silberne Gewandung des Südwächters"] = {
1264004,
},
["Auge von Gul'dan beschwören"] = {
1264006,
},
["Player Faction React (DNT)"] = {
1264007,
},
["Blühende Hoffnung"] = {
1264008,
1264012,
},
["Ensemble: Goldene Gewandung des Südwächters"] = {
1264009,
},
["Schlachtzug Marsch auf Quel'Danas im Geschichtenmodus betreten"] = {
1264010,
},
["Ensemble: Kupferne Gewandung des Südwächters"] = {
1264011,
},
["Ensemble: Eiserne Gewandung des Südwächters"] = {
1264013,
},
["Höllischer Groll"] = {
1264017,
1277151,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn03.m2"] = {
1264019,
},
["Hold Blood Elf Crate [DNT]"] = {
1264020,
},
["Gepolsterte Holzbank sammeln"] = {
1264021,
},
["Stabile Holzkiste sammeln"] = {
1264022,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Incense02.m2"] = {
1264023,
},
["Letztes Licht"] = {
1264024,
1305425,
1305427,
1308834,
1311977,
1317724,
},
["Toxine kauterisieren"] = {
1264030,
},
["DF Timewalking Marker"] = {
1264032,
1264065,
},
["[DNT] Heal Zuljarra"] = {
1264033,
},
["[DNT Final Flame]"] = {
1264035,
},
["[DNT] Summon Fire Visual"] = {
1264039,
},
["Freiliegendes astrales Rohrkreuzungssegment sammeln"] = {
1264045,
},
["Verstärktes astrales Eckrohrsegment sammeln"] = {
1264046,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Shelf01.m2"] = {
1264049,
},
["Door Control VFX"] = {
1264053,
},
["Void VFX"] = {
1264054,
},
["Gabe der Legenden"] = {
1264055,
},
["[DNT] Lore Object"] = {
1264059,
1264060,
1264061,
1264062,
1264063,
1264064,
1264066,
1264067,
1264068,
1264069,
1264070,
1264071,
1264072,
1264073,
1264074,
1264075,
1264076,
1264077,
1264078,
1264079,
1264080,
},
["Cosmetic - Unicorn Bunny"] = {
1264081,
},
["12.x Holiday - Hallow's End - PH Ghost-of-War - Test Ghost Spell"] = {
1264089,
},
["Leerenerscheinungen"] = {
1264096,
1264104,
1264107,
},
["Vergoldeter Brunnen"] = {
1264097,
1264100,
1264133,
1264141,
1264143,
1265025,
1265026,
1265027,
1265028,
},
["[DNT] Hide Weapons"] = {
1264101,
},
["Verheerende Kiefer"] = {
1264105,
1264109,
},
["Die Fungusfaust"] = {
1264111,
1264124,
1264132,
1264169,
},
["Ermächtigter Teufelsschild"] = {
1264114,
},
["Fluggeschwindigkeit"] = {
1264115,
},
["Vergoldeter Brunnen (Mittel)"] = {
1264117,
1264145,
},
["Belobigung der Drachenschuppenexpedition"] = {
1264120,
},
["Belobigung der Zentauren der Maruuk"] = {
1264121,
},
["Belobigung der Tuskarr von Iskaara"] = {
1264122,
},
["Belobigung des Valdrakkenabkommens"] = {
1264123,
},
["Belobigung der Niffen von Loamm"] = {
1264125,
},
["Belobigung der Traumwächter"] = {
1264127,
},
["Grabende Erholung"] = {
1264131,
},
["Schotterschlund"] = {
1264135,
},
["Beflügelnde Flammen"] = {
1264138,
},
["Schieferbombardement"] = {
1264139,
1264142,
1264155,
1264160,
},
["Ewige Eierschale"] = {
1264144,
},
["I Can Do This All Day [NYI]"] = {
1264149,
},
["Wiedergeborenes Tempo"] = {
1264150,
},
["Vergoldeter Brunnen (Groß)"] = {
1264152,
1264154,
},
["[DNT] Vale of Secrets Visionstone"] = {
1264153,
1264213,
},
["Dunkle Resilienz"] = {
1264164,
},
["Toxischer Kiefer"] = {
1264168,
},
["[DNT] Light Effects Aura"] = {
1264170,
},
["Nalorakks Hilfe"] = {
1264172,
1266516,
1266571,
1266572,
1266573,
1266574,
1290025,
},
["W.I.C.H.T.E.L.-Tasse"] = {
1264174,
},
["Leerenerscheinung"] = {
1264175,
1264176,
},
["Kosmetische Kugel"] = {
1264178,
1264179,
},
["Kaut auf einem Knochen"] = {
1264180,
},
["Schlummernde Leere"] = {
1264181,
},
["Freilegender Blitz"] = {
1264182,
},
["Portal zur Verheerten Küste"] = {
1264183,
},
["Brut von Vyranoth"] = {
1264184,
},
["Packende Dunkelheit"] = {
1264187,
},
["Gnomisches Denkvermögen"] = {
1264189,
},
["Nekroverbindung"] = {
1264192,
1264193,
},
["Freiliegendes astrales Winkelrohrsegment sammeln"] = {
1264195,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01.m2"] = {
1264197,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope01_NoAnim.m2"] = {
1264198,
},
["Pilzbrunnen des üppigen Gartens sammeln"] = {
1264199,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01_Unlit.m2"] = {
1264200,
},
["[DNT] Extra Control Metal"] = {
1264201,
},
["[DNT] Confessor Revik Cosmetic"] = {
1264204,
},
["[DNT] Spear Transmog"] = {
1264207,
},
["11.0 Delves - Fungarians01 - V04 - Lil Leacher: Say Something (Hufton)"] = {
1264210,
},
["11.0 Delves - Fungarians01 - V04 - Lil Leacher: Spawn Spell (Hufton)"] = {
1264211,
},
["[DNT] Glade of Walking Memories Visionstone"] = {
1264214,
},
["[DNT] Veilroot Clearing Visionstone"] = {
1264216,
},
["[DNT] Verdant Sepulcher Visionstone"] = {
1264219,
},
["Entziehender Biss"] = {
1264222,
},
["Begin Despawn"] = {
1264224,
},
["Tödliche Reichweite"] = {
1264235,
},
["Parzival"] = {
1264236,
},
["[DNT] I'm a Cradenza"] = {
1264239,
},
["Schutz der Unsäglichen"] = {
1264240,
},
["Alpha Out"] = {
1264242,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_StoneAltar01.m2"] = {
1264245,
},
["[DNT]Shadow Orb Stalker Visual"] = {
1264247,
},
["Umbralwellen"] = {
1264250,
1264257,
},
["[DNT] Spawn Fish Waves"] = {
1264254,
},
["Schemen von Krick"] = {
1264259,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger A (Hufton)"] = {
1264260,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger B (Hufton)"] = {
1264262,
},
["Stuhlschleuder"] = {
1264263,
1264310,
1264315,
1264320,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger E (Hufton)"] = {
1264268,
},
["Vermächtnis der Lebensbinderin"] = {
1264269,
},
["[DNT] Purchase"] = {
1264271,
},
["Fallschirm des Pilzspringers"] = {
1264273,
},
["[DNT] Defense Choice - Ping Defense"] = {
1264275,
1264276,
1264277,
1264278,
},
["[DNT] Torentia Ravine Cosmetic"] = {
1264283,
},
["Tor des Abgrunds"] = {
1264286,
1264288,
1277359,
},
["Leichenrufer"] = {
1264289,
},
["Herrschaft von Argus"] = {
1264292,
1276163,
1276166,
1276190,
1276222,
1276318,
},
["Glühkappengeschenk"] = {
1264294,
},
["Bescheidener Segen der Gewieften"] = {
1264302,
},
["Verjüngung des Glühkappenpilzes"] = {
1264305,
},
["Bombing Run Complete: Vehicle Exit [DNT]"] = {
1264312,
},
["Vehicle Touchdown [DNT]"] = {
1264313,
},
["Racheschwur des Capybara"] = {
1264314,
1292164,
},
["Tief ausatmen"] = {
1264321,
},
["Schattenfrostschlag"] = {
1264327,
},
["Verheerender Fokus"] = {
1264330,
1277983,
},
["[DNT] Cosmetic Aura - Eagle Gylph (Green)"] = {
1264331,
},
["Seuchenausstoß"] = {
1264336,
},
["Dunkler Diener"] = {
1264345,
},
["Bedrohliches Myzel"] = {
1264346,
},
["Seuchenklumpen"] = {
1264347,
1264349,
1264352,
1264459,
1264460,
1264461,
},
["Ensemble: Eleganter Ornat des Blutritters"] = {
1264348,
},
["Ensemble: Eleganter Ornat der Zuflucht"] = {
1264350,
},
["Tanz der Mitternacht"] = {
1264351,
1264405,
1264407,
1264506,
1264568,
},
["Luzifarns Leuchtfeuer"] = {
1264354,
},
["Ahnen beschwören"] = {
1264356,
},
["[DNT] Cosmetic Aura - Bear Gylph (Green)"] = {
1264358,
},
["[DNT] Cosmetic Aura - Lynx Gylph (Green)"] = {
1264360,
},
["Infizierte Kiefer"] = {
1264361,
},
["[DNT] Cosmetic Aura - Dragonhawk Gylph (Green)"] = {
1264362,
},
["Ick, schnapp sie dir!"] = {
1264363,
1264372,
1264416,
1264417,
1264418,
1264434,
1264447,
1264451,
1264454,
1264492,
1264508,
},
["Asche in Bewegung"] = {
1264365,
},
["Pfotenfreunde-Wasserschale sammeln"] = {
1264368,
},
["Pfotenfreunde-Bett mit Decke sammeln"] = {
1264369,
},
["Pfotenfreunde-Bett sammeln"] = {
1264370,
},
["Ruf gewähren"] = {
1264371,
},
["Geist des Kindes"] = {
1264373,
1264375,
1264410,
},
["Leerenfetzeneruption"] = {
1264374,
},
["Wolfspelzteppich des Hasses sammeln"] = {
1264380,
},
["Truhe des Großen Übels sammeln"] = {
1264381,
},
["Sanktuarios Schachpartie sammeln"] = {
1264382,
},
["Sanktuarios Schachbrett sammeln"] = {
1264383,
},
["Dunklen Läufer des Sanktuario-Schachspiels sammeln"] = {
1264384,
},
["Dunklen Turm des Sanktuario-Schachspiels sammeln"] = {
1264385,
},
["Dunkle Dame des Sanktuario-Schachspiels sammeln"] = {
1264386,
},
["Dunklen Bauer des Sanktuario-Schachspiels sammeln"] = {
1264387,
},
["Dunklen Springer des Sanktuario-Schachspiels sammeln"] = {
1264388,
},
["Dunklen König des Sanktuario-Schachspiels sammeln"] = {
1264389,
},
["Hellen Läufer des Sanktuario-Schachspiels sammeln"] = {
1264390,
},
["Hellen Turm des Sanktuario-Schachspiels sammeln"] = {
1264391,
},
["Helle Dame des Sanktuario-Schachspiels sammeln"] = {
1264392,
},
["Hellen Bauer des Sanktuario-Schachspiels sammeln"] = {
1264393,
},
["Hellen Springer des Sanktuario-Schachspiels sammeln"] = {
1264394,
},
["Hellen König des Sanktuario-Schachspiels sammeln"] = {
1264395,
},
["Sandsack der Kampfgilde sammeln"] = {
1264396,
},
["Makabre Peitsche"] = {
1264397,
},
["Gewöhnlicher Segen der Gewieften"] = {
1264399,
},
["Arsenal: Waffen der Hara'ti"] = {
1264403,
},
["Kosmischer Entzug"] = {
1264404,
},
["Geist der Ältesten"] = {
1264406,
1264408,
},
["Ensemble: Eleganter Ornat des Magisters"] = {
1264409,
},
["Geist der Jägerin"] = {
1264411,
},
["Ensemble: Gestohlener eleganter Ornat"] = {
1264412,
},
["Ensemble: Eleganter Ornat des Weltenwanderers"] = {
1264414,
},
["Ensemble: Würdenzierrat des Weltenwanderers"] = {
1264420,
},
["Ensemble: Würdenzierrat des Magisters"] = {
1264421,
},
["Ensemble: Würdenzierrat des Blutritters"] = {
1264422,
},
["Ensemble: Würdenzierrat des der Zuflucht"] = {
1264423,
},
["Ensemble: Gestohlenes Würdenzierrat"] = {
1264424,
},
["Ensemble: Gestohlenes Prominentengewand"] = {
1264428,
},
["Ensemble: Prominentengewand des Blutritters"] = {
1264430,
},
["Ensemble: Prominentengewand des Magisters"] = {
1264432,
},
["Ensemble: Prominentengewand des Weltenwanderers"] = {
1264433,
},
["Ensemble: Prominentengewand der Zuflucht"] = {
1264435,
},
["Großzügiger Segen der Gewieften"] = {
1264444,
},
["Leerengetrübter Trank der freien Aktion"] = {
1264446,
},
["Rahmen der Pfotenfreunde-Hundehütte sammeln"] = {
1264448,
},
["Elwynndach der Pfotenfreunde-Hundehütte sammeln"] = {
1264449,
},
["Schwerfällige Fixierung"] = {
1264453,
1271797,
1280616,
1280618,
1280641,
},
["Farbstoff: Warmes Teakholz"] = {
1264469,
1277207,
},
["[DNT] Severum Corpse Visual"] = {
1264470,
},
["Beinahe erschöpft"] = {
1264471,
},
["test (Hufton)"] = {
1264473,
},
["Fotoblende"] = {
1264476,
1264477,
1264726,
},
["Schnappender Schlund"] = {
1264490,
1264491,
1264708,
1270395,
},
["Sucher wechseln"] = {
1264493,
},
["Leerenkraft entziehen"] = {
1264495,
},
["Umgehung..."] = {
1264500,
1264624,
},
["Sucher wechseln (Bewegungsunfähigkeitseffekt)"] = {
1264509,
},
["Strahlenbrecherhelm"] = {
1264523,
},
["Steinschlaghelm"] = {
1264524,
},
["Schwerlast-Trageassistent"] = {
1264525,
},
["Selbstschärfende Schere der Sin'dorei"] = {
1264526,
},
["Anglerrute der Sin'dorei"] = {
1264527,
},
["Giga-Edelsteingreifer"] = {
1264528,
},
["Turboschrottmultifunktionswerkzeug v9"] = {
1264529,
},
["Treppenaufgang"] = {
1264534,
},
["Terrabeben"] = {
1264540,
},
["Göttliches Gift"] = {
1264541,
},
["Maintain Summon - Wankani [DNT]"] = {
1264546,
1264547,
},
["[DNT] Level Up Houses - Cover"] = {
1264549,
},
["Vergoldete Mischrute des Alchemisten"] = {
1264550,
},
["Vergoldetes Nudelholz der Sin'dorei"] = {
1264551,
},
["Vergoldeter Federkiel der Sin'dorei"] = {
1264552,
},
["Ranziger Regen"] = {
1264553,
1264559,
1264598,
1264723,
1264761,
},
["[DNT] Disappearing Platform Object Summon"] = {
1264558,
},
["[DNT] Disappearing Platform"] = {
1264560,
},
["Mauserglut"] = {
1264562,
1264563,
},
["Energiebarriere"] = {
1264564,
1264590,
1264594,
1291278,
},
["Gefäß der Sonnenwanderer"] = {
1264567,
},
["Atmosphärischen Ätherkristall zur Haustruhe hinzufügen"] = {
1264573,
},
["Conditional Emote - Meditate [DNT]"] = {
1264577,
},
["Benutzen - Nur Oberkörper"] = {
1264580,
},
["Legends - Relic 07 - Ancient Visionstone - Dark Nights [DNT]"] = {
1264591,
},
["Schattenlaserbarriere"] = {
1264595,
},
["[DNT] Invisible Platform Nudge"] = {
1264596,
},
["[DNT] Platform Despawn Nudge Trigger"] = {
1264597,
},
["Versetzte Reflexion"] = {
1264603,
},
["Drachenfalkenmampferchen"] = {
1264611,
},
["Sylvanruf"] = {
1264614,
1264618,
1264680,
},
["Rockensockenstulpen der Schildwache"] = {
1264616,
1264620,
1264981,
},
["Boxer-Bruno"] = {
1264621,
},
["Flag [DNT]"] = {
1264622,
},
["Von der Göttin auserwählt"] = {
1264633,
},
["Versetztes Ich"] = {
1264638,
1266108,
1278250,
},
["Renitente Reitrakete"] = {
1264643,
},
["Sonnengeschmiedeter Schmiedewerkzeugkasten"] = {
1264644,
},
["Sonnengeschmiedete Lederwerkzeuge"] = {
1264645,
},
["Sonnengeschmiedeter Nadelsatz"] = {
1264646,
},
["Schuppentier-Startzeit"] = {
1264648,
1264656,
1264982,
},
["Sonnengeschmiedete Sichel"] = {
1264651,
},
["[DNT] Twister Charge"] = {
1264654,
},
["Kugel reaktivieren"] = {
1264668,
1270251,
},
["Zauber umkehren: Waffen kopieren"] = {
1264669,
},
["Increase Blessing by 1 [DNT]"] = {
1264679,
},
["Vision VFX for Creatures in Vision [DNT]"] = {
1264682,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack02.m2"] = {
1264683,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug02.m2"] = {
1264684,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack09.m2"] = {
1264685,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack10.m2"] = {
1264686,
},
["Verschlingender Stoß"] = {
1264687,
},
["Herabstürzende Himmel"] = {
1264688,
},
["Trank der Leerenphase"] = {
1264689,
},
["Pakt der inneren Leere"] = {
1264690,
},
["Natürliche Gabe"] = {
1264691,
},
["Kryokühlung"] = {
1264697,
},
["Shadow Phalanx Cosmetic"] = {
1264700,
1264701,
1264702,
1264703,
1264768,
},
["[DNT] Anim Replacement"] = {
1264706,
1265096,
1282568,
},
["[DNT] [TEST] Initial Decor Unlocked"] = {
1264707,
},
["[DNT] Remove Arcane Acrobatics"] = {
1264710,
},
["Farbstoff: Dunkeleisen"] = {
1264712,
1265112,
},
["Farbstoff: Knochenweiß"] = {
1264713,
},
["[DNT] Rescued Wankani Teleport in"] = {
1264714,
},
["Farbstoff: Kirin-Tor-Violett"] = {
1264715,
},
["Teleport: Silbermond"] = {
1264716,
1289674,
1306553,
1312050,
},
["Farbstoff: Vortextürkis"] = {
1264717,
},
["Schlaueres Mädchen"] = {
1264718,
1264724,
1264978,
},
["Farbstoff: Allianzblau"] = {
1264719,
},
["Farbstoff: Saftiges Grün"] = {
1264720,
},
["Farbstoff: Gold"] = {
1264721,
1264760,
},
["Farbstoff: Elwynnkürbis"] = {
1264722,
},
["Farbstoff: Feuerblütenrot"] = {
1264725,
},
["Schmatzi"] = {
1264733,
},
["Sturmquell"] = {
1264762,
},
["AI Brain - Devouring Host - Spell Visual: ChannelCastDirected (Hufton)"] = {
1264763,
},
["[DNT] Aggro LT"] = {
1264766,
},
["Verblasstes Wandbild"] = {
1264767,
},
["Tanz der Dryade"] = {
1264776,
},
["Uralter Runenstein"] = {
1264779,
},
["Tödliche Stacheln"] = {
1264781,
1264783,
},
["Heruntergekommenes Wandbild"] = {
1264784,
},
["Flag Tracking Quest - 93560"] = {
1264785,
},
["Vergessenes Wandbild"] = {
1264786,
},
["Eine zerfranste Schriftrolle"] = {
1264789,
},
["Wyvernblick"] = {
1264792,
},
["Huf und Klinge"] = {
1264797,
},
["Channel: Hold Amani Skewer [DNT]"] = {
1264798,
},
["Death Knight Blood 12.0 Class Set 2pc"] = {
1264799,
},
["Death Knight Blood 12.0 Class Set 4pc"] = {
1264800,
},
["Death Knight Frost 12.0 Class Set 2pc"] = {
1264801,
},
["Death Knight Frost 12.0 Class Set 4pc"] = {
1264802,
1269322,
},
["Death Knight Unholy 12.0 Class Set 2pc"] = {
1264803,
},
["Death Knight Unholy 12.0 Class Set 4pc"] = {
1264804,
1271195,
},
["Demon Hunter Havoc 12.0 Class Set 2pc"] = {
1264805,
},
["Demon Hunter Havoc 12.0 Class Set 4pc"] = {
1264807,
},
["Demon Hunter Vengeance 12.0 Class Set 2pc"] = {
1264808,
},
["Demon Hunter Vengeance 12.0 Class Set 4pc"] = {
1264809,
},
["Druid Balance 12.0 Class Set 2pc"] = {
1264810,
},
["Druid Balance 12.0 Class Set 4pc"] = {
1264811,
},
["Druid Feral 12.0 Class Set 2pc"] = {
1264812,
},
["Druid Feral 12.0 Class Set 4pc"] = {
1264813,
},
["[DNT] Chest Looted Event"] = {
1264814,
},
["Druid Guardian 12.0 Class Set 2pc"] = {
1264815,
},
["Druid Guardian 12.0 Class Set 4pc"] = {
1264816,
},
["Druid Restoration 12.0 Class Set 2pc"] = {
1264817,
},
["Druid Restoration 12.0 Class Set 4pc"] = {
1264818,
},
["Evoker Augmentation 12.0 Class Set 2pc"] = {
1264819,
},
["Evoker Augmentation 12.0 Class Set 4pc"] = {
1264820,
},
["Evoker Devastation 12.0 Class Set 2pc"] = {
1264821,
},
["Evoker Devastation 12.0 Class Set 4pc"] = {
1264822,
},
["Evoker Preservation 12.0 Class Set 2pc"] = {
1264823,
},
["Evoker Preservation 12.0 Class Set 4pc"] = {
1264824,
},
["Hunter Beast Mastery 12.0 Class Set 2pc"] = {
1264825,
},
["Hunter Beast Mastery 12.0 Class Set 4pc"] = {
1264826,
},
["Hunter Marksmanship 12.0 Class Set 2pc"] = {
1264828,
},
["Hunter Marksmanship 12.0 Class Set 4pc"] = {
1264829,
},
["Hunter Beast Survival 12.0 Class Set 2pc"] = {
1264830,
},
["Hunter Beast Survival 12.0 Class Set 4pc"] = {
1264831,
},
["Mage Arcane 12.0 Class Set 2pc"] = {
1264832,
},
["Mage Arcane 12.0 Class Set 4pc"] = {
1264833,
},
["Mage Fire 12.0 Class Set 2pc"] = {
1264834,
},
["Mage Fire 12.0 Class Set 4pc"] = {
1264835,
},
["Mage Frost 12.0 Class Set 2pc"] = {
1264836,
},
["Mage Frost 12.0 Class Set 4pc"] = {
1264837,
},
["Monk Brewmaster 12.0 Class Set 2pc"] = {
1264838,
},
["Monk Brewmaster 12.0 Class Set 4pc"] = {
1264839,
},
["Monk Mistweaver 12.0 Class Set 2pc"] = {
1264840,
},
["Monk Mistweaver 12.0 Class Set 4pc"] = {
1264841,
},
["Monk Windwalker12.0 Class Set 2pc"] = {
1264842,
},
["Monk Windwalker12.0 Class Set 4pc"] = {
1264843,
},
["Paladin Holy 12.0 Class Set 2pc"] = {
1264844,
},
["Paladin Holy 12.0 Class Set 4pc"] = {
1264845,
},
["Paladin Protection 12.0 Class Set 2pc"] = {
1264846,
},
["Paladin Protection 12.0 Class Set 4pc"] = {
1264847,
},
["Paladin Retribution 12.0 Class Set 2pc"] = {
1264848,
},
["Paladin Retribution 12.0 Class Set 4pc"] = {
1264849,
},
["Priest Discipline 12.0 Class Set 2pc"] = {
1264850,
},
["Priest Discipline 12.0 Class Set 4pc"] = {
1264851,
},
["Priest Holy 12.0 Class Set 2pc"] = {
1264852,
},
["Priest Holy 12.0 Class Set 4pc"] = {
1264853,
},
["Priest Shadow 12.0 Class Set 2pc"] = {
1264854,
},
["Priest Shadow 12.0 Class Set 4pc"] = {
1264855,
},
["Rogue Assassination 12.0 Class Set 2pc"] = {
1264856,
},
["Rogue Assassination 12.0 Class Set 4pc"] = {
1264857,
},
["Rogue Outlaw 12.0 Class Set 2pc"] = {
1264858,
},
["Rogue Outlaw 12.0 Class Set 4pc"] = {
1264859,
},
["Rogue Subtlety 12.0 Class Set 2pc"] = {
1264860,
},
["Rogue Subtlety 12.0 Class Set 4pc"] = {
1264861,
},
["Shaman Elemental 12.0 Class Set 2pc"] = {
1264862,
},
["Shaman Elemental 12.0 Class Set 4pc"] = {
1264863,
},
["Shaman Enhancement 12.0 Class Set 2pc"] = {
1264864,
},
["Shaman Enhancement 12.0 Class Set 4pc"] = {
1264865,
},
["Shaman Restoration 12.0 Class Set 2pc"] = {
1264866,
},
["Shaman Restoration 12.0 Class Set 4pc"] = {
1264867,
},
["Braunen Papiersack sammeln"] = {
1264868,
},
["Warlock Affliction 12.0 Class Set 2pc"] = {
1264869,
},
["Warlock Affliction 12.0 Class Set 4pc"] = {
1264870,
},
["Warlock Demonology 12.0 Class Set 2pc"] = {
1264871,
},
["Warlock Demonology 12.0 Class Set 4pc"] = {
1264872,
},
["Warlock Destruction 12.0 Class Set 2pc"] = {
1264873,
},
["Warlock Destruction 12.0 Class Set 4pc"] = {
1264874,
},
["Warrior Arms 12.0 Class Set 2pc"] = {
1264875,
},
["Warrior Arms 12.0 Class Set 4pc"] = {
1264876,
},
["Warrior Fury 12.0 Class Set 2pc"] = {
1264877,
},
["Warrior Fury 12.0 Class Set 4pc"] = {
1264878,
},
["Warrior Protection 12.0 Class Set 2pc"] = {
1264879,
},
["Warrior Protection 12.0 Class Set 4pc"] = {
1264880,
},
["Demon Hunter Devourer 12.0 Class Set 2pc"] = {
1264881,
},
["Demon Hunter Devourer 12.0 Class Set 4pc"] = {
1264882,
},
["Ani retten"] = {
1264883,
1264884,
1264893,
},
["Farbstoff: Obsidiumschwarz"] = {
1264885,
},
["Farbstoff: Sturmheimgrau"] = {
1264886,
},
["Farbstoff: Dämmerliliengrau"] = {
1264889,
},
["Farbstoff: Zephrasblau"] = {
1264891,
},
["Farbstoff: Mitternachtsblau"] = {
1264894,
},
["Farbstoff: Nazjatarblau"] = {
1264895,
},
["Spielzeug halten"] = {
1264896,
},
["Umarmung des Leids"] = {
1264897,
1264898,
1264900,
1264906,
1320933,
},
["Geist des Dickichts"] = {
1264899,
1264905,
1264911,
},
["Mondscheinchakram"] = {
1264902,
1264946,
1264949,
1266081,
1266082,
},
["Strahlende Schneide"] = {
1264903,
},
["Zwielichtrequiem"] = {
1264904,
1266096,
},
["Mit Ani zum Dorf zurückkehren"] = {
1264908,
},
["Klonen (Beschwören)"] = {
1264910,
},
["Farbstoff: Einfache Birke"] = {
1264912,
1277205,
},
["Farbstoff: Hochlandbirke"] = {
1264913,
1277204,
},
["Farbstoff: Hochgeborenenmarmor"] = {
1264914,
},
["[DNT] Dead Scar Notes"] = {
1264915,
},
["Farbstoff: Mesquitebraun"] = {
1264916,
1277209,
},
["[DNT] Dath'Remar Plaque"] = {
1264917,
},
["[DNT] Profane Research"] = {
1264918,
},
["[DNT] Hawkstrider Husbandry"] = {
1264919,
},
["Farbstoff: Dunkelholz"] = {
1264921,
1277215,
},
["[DNT]Void Gate"] = {
1264922,
},
["Farbstoff: Helles Umbrabraun"] = {
1264924,
1277208,
},
["Prop Hunt - Tutorial Chair Demo 01"] = {
1264925,
},
["Farbstoff: Mahagoni"] = {
1264926,
1277206,
},
["Farbstoff: Herzholz"] = {
1264928,
1277210,
},
["[DNT] House Purchased with Tocho"] = {
1264932,
},
["[DNT] House Purchased with Lyssabel"] = {
1264935,
},
["Farbstoff: Dunkelgold"] = {
1264936,
1265111,
},
["Farbstoff: Irdenenbraun"] = {
1264938,
},
["Farbstoff: Kodobraun"] = {
1264940,
},
["Farbstoff: Vol'dun-Taubengrau"] = {
1264942,
},
["Farbstoff: Ratschet-Rostrot"] = {
1264944,
},
["Farbstoff: Holzschlundbraun"] = {
1264945,
},
["Kosmisches Crescendo"] = {
1264948,
},
["Farbstoff: Erdwurzel"] = {
1264950,
},
["Farbstoff: Kupfer"] = {
1264952,
1265114,
},
["Prop Hunt - Tutorial Chair Demo 02"] = {
1264953,
},
["Farbstoff: Bronze"] = {
1264954,
1265115,
},
["Farbstoff: Kalimdorsand"] = {
1264955,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy02.m2"] = {
1264956,
},
["Add Player Housing Reaction Dialog (DNT)"] = {
1264959,
1265023,
1270566,
1270575,
1270584,
1270596,
1270605,
1270607,
1270612,
1270613,
1270614,
1270615,
1274137,
1274143,
1274146,
1274149,
1274151,
1274154,
1274155,
1274157,
1274159,
1274162,
1275050,
1275538,
},
["Prop Hunt - Tutorial - Become a Chair 01"] = {
1264961,
},
["[DNT] Override Name"] = {
1264964,
1307591,
1320817,
1320818,
1320819,
1320820,
1320821,
1320822,
1320823,
},
["Strahlender Befehl"] = {
1264966,
1264969,
},
["Verhüllte Präsenz"] = {
1264974,
},
["12.0.5 Event - Prop Hunt - Prop - Clipboard"] = {
1264977,
},
["Verhexungstor"] = {
1264979,
1264983,
1264984,
1264986,
1265316,
1265333,
1265335,
1265339,
},
["Welkendes Miasma"] = {
1264987,
1264989,
},
["Schneepfotenglimmerpelzstreuner"] = {
1264988,
},
["Schindermesser"] = {
1264990,
1265591,
},
["Genialität"] = {
1264992,
1265701,
1265702,
1265703,
1265704,
1265705,
1265706,
1265707,
1265708,
},
["Einfallsreichtum"] = {
1264993,
1265692,
1265693,
1265694,
1265695,
1265696,
1265697,
1265698,
1265699,
1265700,
},
["Tatkraft des Handwerkers"] = {
1264998,
1265812,
},
["Finesse"] = {
1265000,
1265720,
1265722,
1265723,
},
["Wahrnehmung"] = {
1265001,
1265724,
1265725,
1265726,
1265727,
},
["Mehrfachherstellung"] = {
1265004,
1265594,
1265599,
1265601,
1265602,
1265603,
1265604,
1265606,
1265607,
1265608,
},
["Fertigkeit"] = {
1265005,
1265006,
1265683,
1265684,
1265685,
1265686,
1265687,
1265688,
1265690,
1265691,
1265716,
1265717,
1265718,
1265719,
1265732,
},
["[DNT] Sheet Music"] = {
1265007,
},
["Blitzschritt"] = {
1265008,
},
["Prop Hunt - Tutorial - Become a Chair 02"] = {
1265010,
},
["Explodierende Wunde"] = {
1265012,
},
["Zwischenraum 02 Aufbau"] = {
1265017,
},
["Kosmische Hymne"] = {
1265019,
},
["12.0.5 Event - Prop Hunt - Prop - Clipboard (Despawn)"] = {
1265022,
},
["Test Spell 5 [DNT]"] = {
1265024,
1328505,
},
["[DNT] Bridge Active"] = {
1265029,
},
["Aufgerolltes Leder der Klingenschlucht sammeln"] = {
1265031,
},
["Tiefhängende Seile der Klingenschlucht sammeln"] = {
1265032,
},
["Geknotete hängende Seile der Klingenschlucht sammeln"] = {
1265033,
},
["Hauerbewehrte hängende Seile der Klingenschlucht sammeln"] = {
1265034,
},
["Schlichte hängende Seile der Klingenschlucht sammeln"] = {
1265035,
},
["Verzierte hängende Seile der Klingenschlucht sammeln"] = {
1265036,
},
["Leicht verzierte hängende Seile der Klingenschlucht sammeln"] = {
1265037,
},
["Rasiermesserscharf"] = {
1265052,
},
["Arkanbeschuss (Einschlag)"] = {
1265053,
},
["Farbstoff: Eisenklaue"] = {
1265077,
1265113,
},
["Farbstoff: Silbersalbeigrün"] = {
1265078,
},
["Farbstoff: Un'Goro-Grün"] = {
1265079,
},
["Farbstoff: Düstermarschengrün"] = {
1265080,
},
["Farbstoff: Grabmoosgrün"] = {
1265081,
},
["Farbstoff: Grizzlyhügelgrün"] = {
1265082,
},
["Farbstoff: Nethersturmmagenta"] = {
1265084,
},
["Farbstoff: Leerenviolett"] = {
1265085,
},
["Farbstoff: Nachtweisenlila"] = {
1265086,
},
["Farbstoff: Arkwein"] = {
1265087,
},
["Farbstoff: Mondbeerpurpur"] = {
1265088,
},
["Farbstoff: Verlassenen-Pflaumenblau"] = {
1265089,
},
["Farbstoff: Horderot"] = {
1265091,
},
["Farbstoff: Gilneasrosa"] = {
1265092,
1265121,
},
["Farbstoff: Maguskönigskraut-Dunkelrot"] = {
1265093,
1265122,
},
["Farbstoff: Hinterlandrot"] = {
1265094,
},
["Farbstoff: Regenmohnrot"] = {
1265097,
},
["Farbstoff: Smaragdtraumgrün"] = {
1265098,
},
["Farbstoff: Sturmstahl"] = {
1265099,
1265116,
},
["Farbstoff: Kul Tiranischer Stahl"] = {
1265100,
1265117,
},
["Farbstoff: Gezeitenweisentürkis"] = {
1265101,
},
["Farbstoff: Kiefernholz"] = {
1265102,
1277200,
},
["Farbstoff: Heiliges Eichenbraun"] = {
1265103,
1277201,
},
["Farbstoff: Zandalarigold"] = {
1265104,
1265119,
},
["Farbstoff: Messing"] = {
1265105,
1265120,
},
["Farbstoff: Sandwütergelb"] = {
1265106,
},
["Farbstoff: Sonnengrasgelb"] = {
1265107,
},
["[DNT] Decimus Flight Transform"] = {
1265108,
1265110,
},
["Farbstoff: Savannengold"] = {
1265109,
},
["[DNT] Shadow Smoke Eyes"] = {
1265118,
},
["Dunkle Weisheit entschlüsseln"] = {
1265125,
1265158,
1267051,
1267052,
1267053,
1267061,
1267062,
},
["Gedeihender Essenzzweig"] = {
1265127,
},
["Bringt Nachschub"] = {
1265129,
1265138,
1265141,
},
["Kampfluchs"] = {
1265130,
1265134,
},
["Vaelschwinge"] = {
1265131,
1265139,
1265143,
1265146,
1280434,
},
["Entzogene Geschwindigkeit"] = {
1265132,
},
["Leeres Fass"] = {
1265133,
1265307,
1265351,
},
["Gestohlener Lebensraub"] = {
1265135,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Door Interact (Hufton)"] = {
1265136,
},
["Erfrischendes Getränk"] = {
1265140,
1265145,
},
["Haus besuchen"] = {
1265142,
1271410,
1271411,
1271640,
},
["Ani Mounts Lynx [DNT]"] = {
1265149,
},
["Luchs reiten"] = {
1265226,
},
["Aschenes Horn des gefallenen Wächters"] = {
1265309,
1265311,
1265312,
1265313,
},
["Blendender Ausbruch"] = {
1265317,
1265320,
},
["[DNT] Cosmetic Stun"] = {
1265318,
},
["Kernfunkenstatus"] = {
1265321,
1265322,
1265324,
},
["Morast der Verzweiflung"] = {
1265325,
1265369,
},
["Blütendorn"] = {
1265326,
},
["Entweihte Aura"] = {
1265327,
},
["[DNT] Cosmetic - Holding Drumstick"] = {
1265328,
},
["Entweihter Morast"] = {
1265329,
},
["Atem von Halazzi"] = {
1265330,
},
["Schild des Wächterbaums"] = {
1265336,
1282103,
},
["[DNT] Open Door"] = {
1265340,
1285435,
1285437,
1285441,
1285505,
1289975,
1289991,
},
["[DNT] Orweyna Unsealing"] = {
1265341,
},
["Vergeltung des Wächterbaums"] = {
1265342,
},
["[dnt] Player In Exal Area Maintain Aura"] = {
1265344,
},
["FX - Helpers - VoidSpire - 01 - Topper - Aura - EZ"] = {
1265345,
},
["[DNT] Cosmetic - Eaglette on Head"] = {
1265346,
},
["Russulas Speer"] = {
1265347,
},
["[DNT] Mages Arrive Vignette"] = {
1265348,
1265350,
},
["Unbestritten stark"] = {
1265353,
},
["Zorntrinker"] = {
1265356,
1265403,
},
["Rasendes Verderben"] = {
1265357,
1299944,
},
["Töten oder sterben"] = {
1265361,
1265598,
1265600,
1265641,
1265645,
1265646,
},
["Dunkles Brüllen"] = {
1265362,
},
["[DNT] Cosmetic - Rummaging Through Objects"] = {
1265366,
1265367,
},
["Geweihter Morast"] = {
1265370,
},
["Geweihte Aura"] = {
1265371,
},
["Holding a Rock [DNT]"] = {
1265372,
},
["Boss Timeline Preview Spell"] = {
1265377,
1265388,
1265390,
1265392,
1265394,
1265396,
},
["Flammenbann"] = {
1265378,
},
["Energieaufnahme"] = {
1265380,
1265383,
1265404,
1265405,
1265407,
1265408,
1279965,
1279966,
1287476,
1287483,
1300736,
1300737,
1300738,
},
["Kleiner Beutesucher"] = {
1265397,
},
["Emerge [DNT]"] = {
1265411,
},
["Grace Period [DNT]"] = {
1265414,
},
["Start Conversations [DNT]"] = {
1265415,
},
["Boss Timeline Preview Spell Loop"] = {
1265417,
},
["Note der Verzweiflung"] = {
1265418,
1265420,
1265469,
1265584,
},
["Noten der Verzweiflung"] = {
1265419,
},
["Klagelied der Verzweiflung"] = {
1265421,
1265422,
1265424,
1265997,
1266638,
},
["Disharmonischer Strahl"] = {
1265426,
1265427,
1265463,
1265464,
1265468,
1265585,
1266478,
1266481,
1266490,
1267142,
1281376,
},
["Katalogisierungsfahrzeug"] = {
1265428,
},
["Teleport to Start (2.5s Delay) [DNT]"] = {
1265430,
1266094,
1284705,
},
["Teleport to Start (Instant) [DNT]"] = {
1265460,
1266309,
},
["KC: At or Above 50% Bar Fill - Conditional [DNT]"] = {
1265466,
},
["At or Above 50% Bar Fill - Tracker [DNT]"] = {
1265467,
},
["Schwursteinfragment werfen"] = {
1265476,
},
["Halazzis Zorn"] = {
1265479,
1301600,
},
["[DNT] Talking Head: ZA Scenario C3 S1"] = {
1265480,
},
["Blutdurst der Natur"] = {
1265481,
1265485,
},
["[DNT] Cancel Vehicle Aura"] = {
1265483,
},
["[DNT] Add \"Go Home\" Need"] = {
1265486,
},
["Geisterschinden"] = {
1265488,
1265495,
1265496,
1265501,
},
["[DNT] Add \"Close Up Shop\" need / advert"] = {
1265489,
},
["Hüpfender Schwurstein"] = {
1265494,
},
["[DNT] Cosmetic - Ball & Chain (Inherit Alpha/Visuals)"] = {
1265498,
},
["[DNT] Force Reaction - Murlocs are Ambient"] = {
1265502,
},
["Grimmiger Chor"] = {
1265504,
1265505,
1265512,
1265519,
1265589,
1265689,
1267064,
1271666,
},
["[DNT] Attack Aura"] = {
1265507,
},
["Heimtückischer Schimmer"] = {
1265511,
},
["Permafrostkugel"] = {
1265517,
},
["Beschwörung unterstützen"] = {
1265524,
},
["PH: Prop Hunt - 2 players"] = {
1265526,
},
["Genialer Ratschlag"] = {
1265528,
},
["Essenz beanspruchen"] = {
1265533,
1265535,
1267126,
1267135,
},
["[DNT] Add Checker"] = {
1265536,
},
["Schnabelfackel"] = {
1265539,
},
["Schwärzende Wunden"] = {
1265540,
},
["Endloses Elend"] = {
1265543,
},
["Rausch des Jägers"] = {
1265544,
},
["Zurück nach Silbermond teleportieren"] = {
1265546,
},
["Verzückendes Blut"] = {
1265547,
},
["KC: Summoning Complete [DNT]"] = {
1265548,
},
["Zum Licht geführt"] = {
1265549,
1265595,
},
["[DNT] Add Sit Advert"] = {
1265550,
},
["Den Vorrat stehlen"] = {
1265562,
},
["Seelengefesselt"] = {
1265563,
},
["[DNT]Arcane Hands"] = {
1265564,
},
["Mut des Reliktdiebes"] = {
1265565,
},
["Eine ruhelose Seele"] = {
1265566,
},
["[DNT]Fire Orbs"] = {
1265567,
},
["[DNT] Dummy Aura, Bear"] = {
1265571,
},
["[DNT] Dummy Aura, Lynx"] = {
1265572,
},
["[DNT] Dummy Aura, Eagle"] = {
1265573,
},
["[DNT]Pyromancer Staff"] = {
1265576,
},
["[DNT] Brain Channel - Sleep Upper (5 mins/movement breaks)"] = {
1265592,
},
["[DNT] Brain Channel - Drink Coffee (5 mins/movement breaks)"] = {
1265596,
},
["Der Flamme hingeben"] = {
1266173,
1275820,
1275821,
1277224,
1284720,
},
["Antlitz von Akil'zon, Loa des Sieges sammeln"] = {
1265622,
},
["Irrwische"] = {
1265624,
1265885,
},
["Auserwählter der Frostbrut"] = {
1265630,
1265632,
1265633,
1265635,
1265637,
1265639,
1265640,
},
["[DNT] Void Portal Beam"] = {
1265638,
1265642,
1265643,
},
["Betäubender Monolog"] = {
1265644,
},
["Altar ermächtigen"] = {
1265648,
1265853,
1266357,
1277676,
},
["Tatkraft des Alchemiefachmanns"] = {
1265667,
},
["Tatkraft des Schmiedefachmanns"] = {
1265668,
},
["Tatkraft des Verzauberungsfachmanns"] = {
1265669,
},
["Tatkraft des Ingenieursfachmanns"] = {
1265670,
},
["Tatkraft des Juwelierfachmanns"] = {
1265671,
},
["Tatkraft des Lederverarbeitungsfachmanns"] = {
1265672,
},
["Tatkraft des Inschriftenfachmanns"] = {
1265673,
},
["Tatkraft des Schneiderfachmanns"] = {
1265674,
},
["[DNT] Ooze Missile"] = {
1265747,
},
["[DNT] Advert: On The Roof"] = {
1265748,
},
["Summon: Nether Ray [DNT]"] = {
1265749,
1265752,
1266280,
1266281,
1266282,
1266283,
},
["[DNT] Sniping"] = {
1265750,
},
["[DNT] Brain Channel - Sweep Floor (short)"] = {
1265754,
},
["[DNT] Add \"To Sweep\" Need"] = {
1265755,
},
["[DNT] Move to Turret"] = {
1265758,
},
["Ritual verlassen"] = {
1265761,
},
["Credit Area Trigger Visual [DNT]"] = {
1265762,
},
["Wurzelschritt"] = {
1265764,
1271162,
1285427,
1321053,
},
["Glut von Nihilam"] = {
1265770,
1265772,
1265774,
},
["Leichte Lichtblüten-Gartenarbeit"] = {
1265773,
},
["Augen von Antenorian"] = {
1265777,
},
["Erlass des Sanktums: Töten"] = {
1265783,
},
["Leuchtender Falkenschreiter"] = {
1265784,
},
["Smaragdfalkenschreiter"] = {
1265785,
},
["Thalassischer Dietrich"] = {
1265786,
1265906,
},
["Unerbittliche Hiebe"] = {
1265787,
1265794,
1265795,
},
["Curse of Exhaustion [NYI]"] = {
1265797,
},
["Seuche der Schwäche"] = {
1265799,
1271748,
1271798,
1271803,
},
["Gehärteter Stahl"] = {
1265800,
},
["Weitgereist"] = {
1265801,
1271712,
},
["Zerschmetternde Sterne"] = {
1265802,
},
["Gorefiend's Avarice [NYI]"] = {
1265803,
},
["Umbralfeder"] = {
1265805,
1265808,
1265809,
},
["Höllischer Günstling"] = {
1265810,
1272114,
},
["Tatkraft des Kräuterkundefachmanns"] = {
1265814,
},
["Tatkraft des Bergbaufachmanns"] = {
1265815,
},
["Verbesserte weltliche Ängste"] = {
1265816,
},
["Tatkraft des Kürschnereifachmanns"] = {
1265817,
},
["Rachsüchtige Bestie"] = {
1265818,
},
["Decrease Blessing by 1 [DNT]"] = {
1265821,
},
["[DNT] Void Power Credit - T1"] = {
1265824,
1265837,
},
["[DNT] Void Essence Tracker"] = {
1265827,
},
["Arkane Arterien"] = {
1265829,
},
["[DNT] Void Power Credit - T2"] = {
1265838,
1265846,
},
["[DNT] Flower Bloom Trigger"] = {
1265845,
},
["Aufblühen"] = {
1265852,
},
["[DNT] Summon Beach Chair"] = {
1265858,
},
["Eisige Entschlossenheit"] = {
1265859,
1289932,
},
["Eisiger Hunger"] = {
1265860,
},
["Totengräber"] = {
1265861,
1265862,
1265863,
1265935,
1279356,
},
["[DNT] Kill Credit: Fallow Altar"] = {
1265865,
},
["Azurfeger"] = {
1265867,
1265871,
1265872,
1279796,
},
["Seucheninfusion"] = {
1265869,
},
["[DNT] Altar Name Override"] = {
1265870,
},
["[DNT] Hover Anim Replacement"] = {
1265874,
},
["Horizontal Beam Cosmetic [DNT]"] = {
1265879,
},
["Echo von Sargeras"] = {
1265884,
1277879,
},
["[DNT] Inside Area Emberdawn"] = {
1265898,
},
["Dämon Einhalt gebieten"] = {
1265900,
},
["Zauberfäuste"] = {
1265910,
1265912,
1265914,
},
["[dnt] Channel: Fire Beam to Target"] = {
1265917,
},
["Schurkenstoß"] = {
1265918,
},
["Cosmetic - Attack1H (Target Hit)"] = {
1265923,
},
["Zurückgewonnener Geist"] = {
1265928,
},
["Geschundener Geist"] = {
1265929,
},
["Gehamsterte Geschosse"] = {
1265931,
},
["Grabeshiebe"] = {
1265932,
},
["[DNT] Combine"] = {
1265934,
},
["Attrappe verzaubern"] = {
1265936,
},
["[dnt] Shadow Stuns Nearby Trolls"] = {
1265937,
},
["Vision von Nihilam"] = {
1265939,
},
["Netherentropie"] = {
1265941,
},
["Gedeihende Schritte"] = {
1265942,
1265943,
},
["Telogrus Rift - Wrap Up [DNT]"] = {
1265944,
},
["Schreckensherrschaft"] = {
1265949,
},
["Banner der Lehren"] = {
1265951,
},
["Kraftvolles Pulver"] = {
1265952,
},
["Todesritt"] = {
1265959,
},
["Nicht die Nerven verlieren!"] = {
1265965,
},
["Erweckt das Urtum der Lehren"] = {
1265966,
1275959,
},
["Verzauberte Attrappe"] = {
1265967,
},
["Verzerrte Erinnerung"] = {
1265969,
},
["Unheilige Bewaffnung"] = {
1265971,
},
["Nalorakkschmettern"] = {
1265974,
1266053,
1266054,
},
["Verzauberter Gegenschlag"] = {
1265976,
},
["Lochzerstörung"] = {
1265978,
},
["[DNT] Remove Need after 5 sec- Setup Shop"] = {
1265986,
},
["[DNT] Remove Need- Setup Shop"] = {
1265987,
},
["Tor zu L'ura öffnen, Gespräch V2"] = {
1265988,
},
["Lebenspendendes Voodoototem"] = {
1265990,
},
["Essenzbrunnen"] = {
1265993,
},
["[DNT]L'ura's Shield"] = {
1265995,
},
["[DNT]Alleria Jump Charge"] = {
1265998,
},
["Symphonie der ewigen Nacht"] = {
1266003,
1266004,
1266005,
1266006,
},
["[DNT] Altars Empowered"] = {
1266010,
},
["[DNT] Baby Grovecrawler Interact"] = {
1266018,
},
["Alnmottenschwarm"] = {
1266020,
1266025,
1266038,
1266074,
1266342,
1269347,
},
["[dnt] Missiles to targets"] = {
1266039,
1266264,
},
["Teufelswyrmkern platzieren"] = {
1266040,
},
["[DNT] Void Jelly Ping"] = {
1266041,
},
["Mit Teufelsmagie erfüllen"] = {
1266043,
1266052,
},
["12.0 Devourer - LLS - Q04a/Q04b - Start Event Send [DNT]"] = {
1266051,
},
["[DNT] Radooni - Spears"] = {
1266055,
},
["Aufspüren und Zuschlagen"] = {
1266069,
},
["Kriegswurzel zerstört"] = {
1266071,
},
["Heilmodifikatoren"] = {
1266076,
},
["Hainkrabblerbaby"] = {
1266080,
},
["Kriegsknospe erschaffen"] = {
1266087,
},
["[DNT] First Area Complete"] = {
1266093,
1284584,
},
["[DNT] Second Area Complete"] = {
1266095,
},
["[DNT] Trigger Convo for Unowned Plot"] = {
1266097,
},
["Beruhigend..."] = {
1266098,
},
["Versetzen"] = {
1266107,
},
["Sternchen der Glücksdrache"] = {
1266115,
},
["Versetzungsportal"] = {
1266117,
},
["[dnt] On approach start convo"] = {
1266118,
},
["[DNT] Spectral Slash Immunity"] = {
1266120,
},
["Gepanzerter Ausbruch"] = {
1266125,
},
["Mitternachtsbefehl"] = {
1266126,
},
["[DNT] Phase Extension"] = {
1266136,
},
["Regenerative Geschwindigkeit"] = {
1266139,
},
["Cosmetic - Pandaren Drink PA Gourd - Sit Ground"] = {
1266140,
},
["Gift der Verwundbarkeit"] = {
1266142,
},
["Gelegenheitsschlitzen"] = {
1266143,
1280041,
},
["Suppe essen KEIN AUDIO"] = {
1266144,
},
["Gummi der Glühwyrm"] = {
1266148,
},
["Fluch der Unabwendbarkeit"] = {
1266153,
1266154,
},
["[DNT] 20s to full Energy"] = {
1266157,
},
["Erweckt das Urtum des Krieges"] = {
1266161,
},
["Dem Krieg hingeben"] = {
1266172,
1275807,
1275808,
1277229,
},
["Dem Sieg hingeben"] = {
1266174,
},
["[DNT] Loa Barrier Impact"] = {
1266177,
},
["Schuppentier"] = {
1266184,
},
["[DNT] Lorewalking Teleport to Base - Elves End"] = {
1266187,
},
["Luchs"] = {
1266197,
},
["Schlachtpfleger"] = {
1266206,
1266215,
1266239,
},
["Bücherregal aus Valdrakken sammeln"] = {
1266209,
},
["Blutdrache des toxischen Gladiators"] = {
1266211,
},
["Ruf des Zwielichts"] = {
1266213,
},
["Erzwungene Evolution"] = {
1266217,
1266218,
},
["[DNT] Teleport + Dissolve Cosmetic"] = {
1266225,
1272899,
},
["[DNT] HVT"] = {
1266228,
},
["Lichtblütensprosse"] = {
1266230,
},
["[DNT] Flak Missile 01"] = {
1266233,
},
["Gefälschter Magierstab"] = {
1266234,
},
["[DNT] Flak Missile 02"] = {
1266236,
},
["Cosmetic - Counterfeit Staff Spawn"] = {
1266237,
},
["Frachtexplosion"] = {
1266241,
1266250,
1269261,
},
["[DNT] Flak Missile 03"] = {
1266242,
},
["Verirrter Sonnenbart"] = {
1266243,
},
["[DNT] Third Area Complete"] = {
1266244,
},
["Aufgeblüht"] = {
1266247,
},
["Wilde blutrote Kampfschildkröte"] = {
1266248,
},
["Geschwächte Gravitation"] = {
1266252,
},
["[DNT] Phantom Despawn Ping"] = {
1266256,
},
["Gleve des Himmels"] = {
1266257,
1266591,
1266592,
},
["[DNT] Stormarion Supplies Cosmetic"] = {
1266258,
},
["12.0 Devourer - LLS - Q06 - Leona Returns Conversation + Scene"] = {
1266259,
},
["[DNT] Bubbles Jr Jump"] = {
1266260,
},
["Erweckt den Urtumbeschützer"] = {
1266261,
},
["[DNT] Bubbles Trigger Stalker Aura"] = {
1266262,
},
["[DNT][No need sound]Shark edge glow"] = {
1266263,
},
["[DNT] Enemy Glow"] = {
1266265,
},
["[DNT] Summon Entity"] = {
1266266,
},
["[dnt] Shadow Channeling / Precast"] = {
1266269,
},
["Skybridge Air Defense (DNT)"] = {
1266276,
1266277,
1266279,
},
["[DNT] Summon Picker"] = {
1266278,
},
["[DNT] Entity"] = {
1266284,
},
["Rogue Power Bar (Cosmetic)"] = {
1266297,
},
["[DNT][have water visual]Water"] = {
1266298,
},
["Fanatische Inspiration"] = {
1266299,
},
["Fanatisch inspiriert"] = {
1266300,
},
["Quietschen"] = {
1266305,
},
["[dnt] Spell Barrier"] = {
1266310,
},
["[DNT] Bubbles Jr Teleport"] = {
1266311,
},
["[DNT][No visual] Inside land no Bite"] = {
1266312,
},
["Brennt es aus"] = {
1266316,
1266618,
},
["[DNT]Alleria Blasts Door"] = {
1266317,
},
["Abwehrende Dornen"] = {
1266320,
1266322,
},
["Rung [DNT]"] = {
1266323,
},
["Seelenteiler"] = {
1266330,
},
["Widerhallende Leerenexplosion"] = {
1266333,
1266338,
1266341,
},
["[DNT] Prop Hunt: Spellbreaker Outfit"] = {
1266335,
},
["Geister beanspruchen"] = {
1266337,
1266848,
},
["Knöchelriss"] = {
1266343,
},
["Präsentieren"] = {
1266346,
},
["Pilzhammer"] = {
1266347,
},
["Beanspruchter Geist"] = {
1266350,
},
["Singularitätsspulen"] = {
1266351,
1266354,
1266355,
},
["[DNT] Prop Hunt: Remove  Outfit"] = {
1266356,
},
["[DNT] Prop Hunt: Spellbreaker Aura"] = {
1266360,
},
["The Cradle - Boundary Catcher - Caught 01 - Start of the Set [DNT]"] = {
1266361,
},
["The Cradle - Boundary Catcher - Caught 02 - Fade to White"] = {
1266362,
},
["The Cradle - Boundary Catcher - Caught 03 - Teleport [DNT]"] = {
1266363,
},
["[DNT] Prop Hunt: Mage-Hunter Aura"] = {
1266365,
},
["[DNT] Prop Hunt: Mage-Hunter Outfit"] = {
1266367,
},
["[DNT] Bubbles Splash"] = {
1266368,
},
["Adler"] = {
1266371,
},
["[DNT] Prop Hunt: Arcane Ranger Aura"] = {
1266376,
},
["[DNT] Prop Hunt: Arcane Ranger Outfit"] = {
1266377,
},
["Loawinde"] = {
1266379,
},
["[DNT] Bubbles Jr RP Event"] = {
1266384,
},
["Increase Ingredient Count by 1 + Roll Another Task [DNT]"] = {
1266385,
},
["Schädeljagd"] = {
1266390,
1266391,
1266396,
},
["AI Cast AoE 8 yd in front of caster"] = {
1266392,
},
["Permanentes Totstellen (Entsättigen, Nekrotische Auflösung)"] = {
1266393,
},
["Heilige Schrift"] = {
1266394,
},
["Anasterians Gesetzbuch"] = {
1266400,
1266410,
},
["Geschnappt!"] = {
1266402,
1266409,
1266466,
1266506,
1266519,
1266525,
1277195,
1284127,
},
["Eid aufheben"] = {
1266405,
},
["Wie im Fluge"] = {
1266406,
1266411,
1266414,
1266415,
1266528,
1277281,
1277283,
1277286,
1277291,
},
["Schrift entzünden"] = {
1266407,
},
["[DNT]Cosmic LT Murloc powerful"] = {
1266408,
},
["[DNT] Conduit FX"] = {
1266418,
1266421,
1266432,
1266433,
},
["Reset Ingredient Count [DNT]"] = {
1266419,
},
["Complete Ingredients Task - Cast All [DNT]"] = {
1266420,
},
["Aus dem Verstecken & Fangen-Trainingsturm teleportieren"] = {
1266422,
},
["Seht Anasterians Gesetzbuch"] = {
1266423,
},
["Großen Heuhaufen des Klingenschluchtbauern sammeln"] = {
1266426,
},
["Heuhaufen des Klingenschluchtbauern sammeln"] = {
1266427,
},
["Kleinen Heuhaufen des Klingenschluchtbauern sammeln"] = {
1266428,
},
["Zum Verstecken & Fangen-Trainingsturm teleportieren"] = {
1266429,
},
["Increase Blessing by 5 [DNT]"] = {
1266434,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy07.m2"] = {
1266439,
},
["Antlitz von Nalorakk, Loa des Krieges sammeln"] = {
1266440,
},
["Antlitz von Halazzi, Loa der Jagd sammeln"] = {
1266441,
},
["Antlitz von Jan'alai, Loa des Feuers sammeln"] = {
1266442,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_BLACKSMITH_FORGE03.m2 - DUPLICATE do not use"] = {
1266443,
},
["Nova Test - KM"] = {
1266444,
},
["[DNT]Dissolve In"] = {
1266445,
},
["[DNT]Portal Visual"] = {
1266446,
},
["[DNT]Boss 2 Visual Channel"] = {
1266447,
1266448,
},
["Verwundende Leere"] = {
1266449,
1266450,
},
["[DNT]Void Hunter Death Missiles"] = {
1266452,
1266454,
1266455,
},
["[DNT] Ritual Circle Drawing - 02"] = {
1266458,
},
["[DNT] Ritual Circle Drawing - 03"] = {
1266460,
},
["[DNT] Ritual Circle Drawing 02"] = {
1266461,
},
["[DNT] Ritual Circle Drawing 03"] = {
1266462,
},
["[DNT] Ritual Circle Complete Visual"] = {
1266465,
},
["[DNT] Void Bombardment"] = {
1266469,
},
["Die Krone präsentieren"] = {
1266470,
},
["Flankenspeer"] = {
1266480,
1266485,
1267183,
1267186,
1267200,
},
["[DNT] Cosmetic Summoning"] = {
1266482,
},
["Summoning Complete [DNT]"] = {
1266487,
},
["Die Beschwörung"] = {
1266489,
},
["Schwingen des Zorns"] = {
1266493,
},
["Seelenläuterung"] = {
1266496,
1266617,
},
["Als Erster rein, als Letzter raus"] = {
1266497,
1266619,
},
["Blessing Increase to Taplist [DNT]"] = {
1266504,
},
["Auge der Mitternacht"] = {
1266505,
},
["Ei"] = {
1266507,
1290738,
},
["Rülps"] = {
1266509,
},
["[dnt] Idago dressing"] = {
1266518,
},
["[DNT] Flag Decor Tracking"] = {
1266522,
},
["Loabrand"] = {
1266523,
},
["Geschenk der Kuriosicht"] = {
1266536,
},
["[DNT] Sniper Scope Visual"] = {
1266539,
1266540,
},
["Sammelsurium des Kahetiräubers"] = {
1266541,
},
["12.0.5 Prop Hunt - Silvermoon SW - LFG NPC - Battlefield - (Group Finder LFG)"] = {
1266547,
},
["Feuert Ani an... nochmal!"] = {
1266551,
},
["Teller mit Drachenkebab"] = {
1266555,
},
["Cheer Ani On - O2 - EAB - [DNT]"] = {
1266556,
},
["PH: Prop Hunt - ANY players"] = {
1266557,
},
["Teller des hungrigen Menschen"] = {
1266560,
},
["Mushanklößchenstapel"] = {
1266563,
},
["[DNT] Summon Sparring Partner"] = {
1266564,
1266588,
},
["Gedankenschmelze"] = {
1266566,
},
["[DNT] Clear Hole 1"] = {
1266567,
},
["[DNT] Ping Past Amani"] = {
1266569,
},
["Nullstreu"] = {
1266570,
},
["[DNT] Clear Hole 2"] = {
1266575,
},
["[DNT] Clear Hole 3"] = {
1266576,
},
["Anim Replace - Force Walk Var 1"] = {
1266577,
},
["Wolkengeborene Klingenschwinge"] = {
1266579,
},
["Kohlenpfanne von Elune sammeln"] = {
1266581,
},
["Käfig des Kartellsammlers sammeln"] = {
1266582,
},
["Barregale der Arathi sammeln"] = {
1266583,
},
["Nachbildung: Buchband der Toten sammeln"] = {
1266585,
},
["[DNT] Cancel Sparring Partner Aura"] = {
1266589,
},
["Glinda die Glückliche"] = {
1266590,
},
["Prop Hunt - Tutorial - Become a Chair 00"] = {
1266594,
},
["Verblassen der Weltenseele"] = {
1266596,
},
["[DNT] Zul'jan Speaks"] = {
1266601,
},
["Jan'alaibrand"] = {
1266602,
},
["Dämmerschlächters Tanz"] = {
1266603,
1266607,
1266609,
},
["Housing - Camera (DNT)"] = {
1266605,
1266606,
},
["Windnatter"] = {
1266610,
},
["Fragmente hinzufügen"] = {
1266611,
},
["Ungesegnet"] = {
1266612,
},
["Akil'zons Hilfe"] = {
1266613,
},
["Macht überbrücken"] = {
1266614,
},
["Jan'alais Hilfe"] = {
1266615,
},
["Hat Dolch"] = {
1266630,
1266635,
},
["[DNT] Zul'jan Clue"] = {
1266631,
},
["[DNT] Egg Clue"] = {
1266632,
},
["[DNT] Village Clue"] = {
1266633,
},
["[DNT] Create Dagger"] = {
1266634,
},
["[DNT] Push Loot and Raise Dagger"] = {
1266637,
},
["[DNT] Ping Child"] = {
1266639,
},
["Zerschmetternder Schuss"] = {
1266643,
1266649,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking"] = {
1266645,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking (Short)"] = {
1266646,
},
["Maellas Sturmarionkern"] = {
1266654,
},
["[DNT] Create Cores"] = {
1266655,
},
["[DNT] Void Mortar"] = {
1266657,
1266658,
1278083,
1278084,
},
["Seele aufnehmen"] = {
1266673,
},
["Ritual vorantreiben"] = {
1266674,
},
["Fischgeschoss"] = {
1266678,
},
["Vergessener Geist"] = {
1266679,
1266688,
},
["Alnverschmähte Essenz"] = {
1266687,
},
["Prop Hunt - Quest Choice - Spellbreaker"] = {
1266689,
},
["Sonnenbrunnenei"] = {
1266695,
1266795,
1266798,
1266807,
1266880,
},
["[DNT] 11.2.7 Housing - Sound Squisher - Game Object - RTPC Aura"] = {
1266699,
1277476,
1282270,
},
["Blutiger Plager"] = {
1266700,
},
["Alnverschmähte Manifestation"] = {
1266701,
},
["Leerengebundener Sturmrochen"] = {
1266702,
},
["Laborgezüchteter Sturmrochen"] = {
1266703,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Despawn Invis Wall (Hufton)"] = {
1266705,
},
["Heimsuchende Überreste"] = {
1266706,
},
["Verzauberte Tutorialattrappe gefunden"] = {
1266707,
},
["Verzauberte Tutorialattrappe"] = {
1266708,
},
["Furchterfüllte Ritualmaske"] = {
1266709,
1266710,
1266730,
1266731,
},
["Spion der Zwielichtklinge"] = {
1266712,
},
["Gespiegeltes Verwunden"] = {
1266713,
1269218,
1269220,
1271955,
1271956,
1282791,
},
["Stilles Refugium"] = {
1266719,
1266720,
},
["Klarer Himmel"] = {
1266721,
},
["\"Schatz\"haufen des Kobolds sammeln"] = {
1266725,
},
["Maldraxxische Runentafel sammeln"] = {
1266726,
},
["Gobchanischen Schrotthaufen sammeln"] = {
1266727,
},
["Rotes Klingenschluchtkraut sammeln"] = {
1266728,
},
["Trockene Grasfläche der Klingenschlucht sammeln"] = {
1266729,
},
["Stilles Fegen"] = {
1266733,
},
["Gelassener Schub"] = {
1266734,
1266735,
},
["Zurück in den Warteraum (Bewegungsunfähigkeitseffekt)"] = {
1266737,
},
["Belebende Klarheit"] = {
1266748,
},
["[DNT] Carry Box"] = {
1266750,
},
["Magie bannen"] = {
1266751,
1266757,
},
["Glückwunsch"] = {
1266755,
},
["Lied"] = {
1266760,
},
["Melancholie"] = {
1266761,
},
["Botanikergehilfe Blattila"] = {
1266770,
},
["Geistig erschöpft"] = {
1266775,
},
["Leerenbilder"] = {
1266776,
},
["Equip Glaive - Leona as Trainer [DNT]"] = {
1266788,
},
["Leerenplünderer"] = {
1266796,
},
["Durch die Teufelsranken"] = {
1266799,
},
["Alzzins Frevel"] = {
1266803,
},
["Teufelsfrucht"] = {
1266805,
},
["Lichtentzug"] = {
1266808,
1266809,
1266810,
1266897,
},
["RP Chat Bubble on Liadrin [DNT]"] = {
1266813,
},
["Wiederverwertete Beute"] = {
1266815,
1266817,
},
["Dem Tod zum Trotz"] = {
1266818,
},
["Bestattungserstattung"] = {
1266819,
},
["Sammeln des Lichts"] = {
1266820,
1296952,
},
["Blasenaal mit Eber"] = {
1266826,
},
["Chisel Work [DNT]"] = {
1266829,
},
["Allianzfußmatte sammeln"] = {
1266832,
},
["Hordenfußmatte sammeln"] = {
1266833,
},
["Gestörter Sporensegler"] = {
1266834,
},
["Leerenlichtinfusion"] = {
1266839,
},
["Untergang beschleunigen"] = {
1266843,
1266844,
},
["Hetzzungs Fluch"] = {
1266846,
},
["Decrease Blessing by 5 [DNT]"] = {
1266863,
},
["Unruhiges Öffnen..."] = {
1266864,
1266867,
},
["Marktbude der Ungekrönten sammeln"] = {
1266882,
},
["Überwältigende Schatten"] = {
1266883,
},
["Loaflammen"] = {
1266885,
1267031,
1267198,
1273042,
1273313,
1276197,
1276203,
},
["Miniaturnachbildung des Dunklen Portals sammeln"] = {
1266894,
},
["Schätze wegbringen"] = {
1266895,
},
["Stellarimplosion"] = {
1266898,
1266903,
},
["[DNT] Harmony"] = {
1266949,
},
["[DNT] Discord"] = {
1266950,
},
["[DNT] Cheat"] = {
1266951,
},
["[DNT] Begin"] = {
1266952,
},
["[DNT] Next"] = {
1266953,
1266954,
},
["Gabe der Möglichkeiten"] = {
1266962,
1279742,
},
["Kritischer Segen"] = {
1266965,
},
["[DNT] Secret"] = {
1266968,
},
["Gabe der Macht"] = {
1266972,
1279740,
1279753,
},
["Gabe der Kraft"] = {
1266974,
1279746,
},
["Schattenflammenfragment"] = {
1266976,
},
["Gabe der Mäßigung"] = {
1266977,
1279741,
},
["Schattenhafter Plager"] = {
1266980,
},
["Arkaner Abschuss"] = {
1266981,
},
["Geisterhafter Schrei"] = {
1266989,
},
["Waldpseudomuschel"] = {
1266993,
},
["Gerettete Salve"] = {
1266994,
1266996,
1266999,
1267000,
},
["Kohlpseudomuschel"] = {
1266997,
},
["Berstende Tentakel"] = {
1267001,
1267013,
},
["Lavendelpseudomuschel"] = {
1267002,
},
["Präzisionsschläge"] = {
1267003,
},
["Verzierte Pseudomuschel"] = {
1267004,
},
["[DNT] Razorgrin Hop"] = {
1267006,
},
["Ensemble: Schlachtrüstung des Erdwächters"] = {
1267011,
},
["Potion Tray [DNT]"] = {
1267015,
},
["Totem der Sturmflut"] = {
1267016,
1267068,
1267089,
1267093,
1267120,
1267745,
1267765,
},
["Decimus' Segen"] = {
1267017,
},
["Einlullender Pfeil"] = {
1267019,
},
["[DNT] Bonus Larg Material"] = {
1267022,
},
["[DNT] Necro Buff Visible"] = {
1267023,
},
["[DNT] Abandon Vehicle - Self"] = {
1267025,
},
["Ruf des Hains"] = {
1267029,
},
["Blendende Dunkelheit"] = {
1267033,
},
["Gabe der Vitalität"] = {
1267036,
1279745,
1279748,
1279750,
},
["[DNT] Large traveler trigger controller"] = {
1267037,
},
["Gabe der Seelenstärke"] = {
1267038,
1279744,
1279751,
},
["Arsenal: Verlorener Beuteschlüssel"] = {
1267040,
},
["Blutroter Segen"] = {
1267041,
1272710,
},
["Arsenal: Gefundener Beuteschlüssel"] = {
1267043,
},
["Zelotenschub"] = {
1267047,
},
["Fidoficus"] = {
1267050,
},
["Conditional Emote - Wind Channel [DNT]"] = {
1267054,
},
["Segen der Schildwache"] = {
1267055,
1267063,
1268669,
1272713,
},
["Ensemble: Druide der Schattenflamme"] = {
1267056,
},
["[DNT] [No Visual]Murloc move to point 01"] = {
1267069,
},
["[DNT] [No Visual]Murloc move to point 02"] = {
1267072,
},
["[DNT] [No Visual]Murloc move to point 03"] = {
1267074,
},
["[DNT] Health Bar Aura A"] = {
1267083,
},
["[DNT] [No Visual]Murloc move to point 04"] = {
1267084,
},
["Leerenguillotine"] = {
1267085,
1267086,
1267087,
},
["Blubbernder Schnappling"] = {
1267090,
},
["[DNT] Health Bar Aura A, Stack Decrease"] = {
1267092,
},
["Fackel entzünden"] = {
1267094,
1267095,
},
["[DNT] Health Bar Aura B"] = {
1267101,
},
["[DNT] Health Bar Aura B, Stack Decrease"] = {
1267102,
},
["Braunes Farbstoffpigment"] = {
1267108,
1269235,
},
["Conditional Emote - Loot [DNT]"] = {
1267116,
},
["Atem von Jan'alai"] = {
1267123,
1269342,
1273039,
1273040,
1275803,
1275804,
1288314,
1306269,
1308728,
1308824,
},
["Außergewöhnlich großer Parasit"] = {
1267125,
},
["Uplift Spirit - Ping Whirlwind [DNT]"] = {
1267128,
},
["Geist erheben"] = {
1267129,
},
["Erhebender Geist"] = {
1267131,
},
["Suppression [DNT]"] = {
1267132,
},
["Verdammnisschmettern"] = {
1267136,
1267137,
1267138,
},
["Uplifted Spirit Name Override [DNT]"] = {
1267144,
},
["Uplifting Spirit Jump to Dest [DNT]"] = {
1267147,
},
["[DNT] Teleporting"] = {
1267148,
1267153,
1267156,
},
["Geparkt"] = {
1267149,
},
["[DNT] Summon Bunny"] = {
1267150,
},
["PLACEHOLDER"] = {
1267157,
},
["Nekrotische Hiebe"] = {
1267161,
1307112,
},
["Sporenblüte"] = {
1267162,
1267173,
1267185,
1267188,
1267197,
1267223,
1269271,
1270086,
1270089,
1277383,
1286094,
1286097,
1286318,
1286320,
},
["[DNT] Dissolve In/Out"] = {
1267175,
1285199,
},
["Event Push + Visual [DNT]"] = {
1267177,
},
["Windende Umbra"] = {
1267178,
1267180,
1267181,
1267184,
},
["[dnt] A Voice Inside: Voidcaster Ping Cosmo Corpses"] = {
1267179,
},
["Toxisches Stilett"] = {
1267182,
},
["[DNT] Randomizer: Set 3 DataElements"] = {
1267187,
},
["[DNT]Shock cosmic Anim"] = {
1267190,
},
["Toben der Leerenklaue"] = {
1267191,
1267195,
1267196,
},
["Ruhm der Vorhut"] = {
1267203,
1267211,
1267215,
1267228,
1269142,
1269175,
1307639,
},
["Humpelnd"] = {
1267205,
1267213,
1267226,
1300938,
},
["Angriff von oben"] = {
1267206,
},
["Uplifted Spirit Apply Area Trigger [DNT]"] = {
1267214,
},
["Aalausstoß"] = {
1267217,
},
["Panzerwall"] = {
1267218,
},
["Sporkan"] = {
1267219,
},
["Gefahrensinn"] = {
1267220,
},
["Kreischender Aal"] = {
1267221,
},
["Schattenhiebe"] = {
1267225,
1267227,
1268873,
},
["[DNT]Shark eat the murloc"] = {
1267310,
},
["Kristallkronleuchter der Draenei sammeln"] = {
1267636,
},
["Gespiegelte Schläge"] = {
1267744,
1267816,
},
["Stärkere Versuchung"] = {
1268058,
},
["Clear all Tasks [DNT]"] = {
1268366,
},
["Increase Blessing by 10 [DNT]"] = {
1268404,
},
["Verzierten kosmischen Teppich sammeln"] = {
1268653,
},
["Üppigen Telogrusteppich sammeln"] = {
1268654,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Decor_Rugs03.m2"] = {
1268655,
},
["Rissstein sammeln"] = {
1268656,
},
["Entropisches Leuchtmittel sammeln"] = {
1268657,
},
["Konservierungsmittel der Haranir sammeln"] = {
1268658,
},
["Schwarzes Farbstoffpigment"] = {
1268662,
1269228,
},
["Wütende Erneuerung"] = {
1268663,
},
["Pigmentprojektor"] = {
1268664,
1268675,
1268683,
},
["[DNT] Locked"] = {
1268665,
},
["Potentes Pigmentpreschen"] = {
1268668,
},
["Strahlenkranz der Schildwache"] = {
1268672,
},
["[DNT] Collision Sphere"] = {
1268676,
},
["Verhüllter Segen"] = {
1268677,
1268680,
1268681,
1268682,
1272711,
},
["Sturmsog"] = {
1268684,
},
["[DNT] Wagon Seats"] = {
1268685,
},
["Sporbi"] = {
1268686,
},
["Ominöser Domanus"] = {
1268687,
},
["[DNT] Decay Ent Cosmetic Belch"] = {
1268692,
1268694,
},
["Kreepah'zoyd"] = {
1268693,
},
["Blitzbach"] = {
1268696,
},
["[DNT] Double Charge Template"] = {
1268697,
1268714,
1268744,
1269080,
},
["Ziorg'pharon"] = {
1268698,
},
["Alnmottensturm"] = {
1268699,
1268731,
1268741,
1268898,
1268933,
1268986,
1269338,
1279971,
1279972,
1279973,
1283713,
1283716,
1283717,
1283993,
},
["Zul'jarras Unterstützung"] = {
1268700,
},
["[DNT][No Visual]Check all adds die or not"] = {
1268701,
},
["Verhextes Häschen"] = {
1268704,
},
["Meisterhafter Ruf"] = {
1268705,
},
["[DNT] Enter Public Transit vehicle"] = {
1268706,
},
["Diabolische Augen"] = {
1268709,
},
["Heimtückische Düsternis"] = {
1268711,
},
["Tödliche Blicke"] = {
1268713,
},
["Geistige Augen"] = {
1268716,
1269879,
},
["Verlorener Stern"] = {
1268718,
},
["[DNT] Cosmetic Rutaani BREATH Beam Channel"] = {
1268727,
},
["Task Complete - TT01 [DNT]"] = {
1268747,
},
["Unsicher"] = {
1268749,
},
["Pinker Kerzenschein-Koboldanzug"] = {
1268750,
},
["Soul Power Begins to Accumulate [DNT]"] = {
1268752,
},
["Blauer Kerzenschein-Koboldanzug"] = {
1268755,
},
["Brauner Kerzenschein-Koboldanzug"] = {
1268756,
},
["Spirit Explosion and Projectile Send [DNT]"] = {
1268760,
},
["Hellbrauner Kerzenschein-Koboldanzug"] = {
1268764,
},
["Spirit Missile - Cosmetic"] = {
1268766,
},
["Weißes Farbstoffpigment"] = {
1268770,
1269227,
},
["[DNT] The Pale Eye VFX"] = {
1268771,
},
["Schemengebunden"] = {
1268772,
},
["Taschenpilzsprungplattform"] = {
1268782,
},
["[DNT] Void Supplies Cosmetic"] = {
1268783,
},
["Stärkekanalisierung"] = {
1268784,
},
["Eierstopp"] = {
1268806,
},
["Elixier des Kaisers"] = {
1268807,
},
["Fantastischer Goblinwellenschredder"] = {
1268809,
},
["Vorhut"] = {
1268810,
},
["[DNT] Prop Hunt - Barker Transform - Chair"] = {
1268811,
},
["[dnt] Void Precast and Missiles"] = {
1268814,
},
["[DNT] Egg Shell"] = {
1268816,
},
["Neblige Vereinigung"] = {
1268817,
},
["[dnt] 12.0 Z4 - Local 07 - Q03 - Periodic Missiles"] = {
1268820,
},
["(DNT) World Quests and Capstones"] = {
1268823,
},
["Skywall [DNT]"] = {
1268824,
},
["Eredar-Anpassung"] = {
1268825,
},
["Verbündete Völker"] = {
1268829,
},
["(DNT) Arcantina"] = {
1268830,
},
["Ensemble: Makellose Gewänder des drakonischen Gelehrten"] = {
1268831,
},
["Ballista Visual (DNT)"] = {
1268833,
},
["(DNT) Housing"] = {
1268834,
},
["Ensemble: Traumgewand des Winters"] = {
1268835,
},
["[DNT] Destroy Weapon Cosmetic"] = {
1268836,
},
["Leerenschildabstoßung"] = {
1268837,
},
["Geprägten Fellteppich der Sin'dorei sammeln"] = {
1268842,
},
["Verzauberten Besen sammeln"] = {
1268843,
},
["Vergoldeten Amboss aus Silbermond sammeln"] = {
1268844,
},
["Meisterhaften Handwerkshammer sammeln"] = {
1268845,
},
["Heimlicht-Armillarsphäre sammeln"] = {
1268846,
1280666,
},
["Leuchtendes Stundenglas der Sin'dorei sammeln"] = {
1268847,
},
["Quell des schimmernden Wassers sammeln"] = {
1268848,
},
["Dekorative Halterung aus Silbermond sammeln"] = {
1268849,
},
["Vergoldete Halterung aus Silbermond sammeln"] = {
1268850,
},
["Belebte Hacke der Sin'dorei sammeln"] = {
1268851,
},
["Belebten Hammer der Sin'dorei sammeln"] = {
1268852,
},
["Amboss der Ren'dorei sammeln"] = {
1268853,
},
["Schattenhafte Amillarsphäre der Ren'dorei sammeln"] = {
1268855,
},
["Tintenfass aus dunkler Leere sammeln"] = {
1268856,
},
["Aschefass aus kosmischer Leere sammeln"] = {
1268857,
},
["Schwebenden leerenberührten Folianten sammeln"] = {
1268858,
},
["Sterngucker der Ren'dorei sammeln"] = {
1268859,
},
["Leerenelfentisch sammeln"] = {
1268860,
},
["Runden Leerenelfentisch sammeln"] = {
1268861,
},
["Postarchiv der Ren'dorei sammeln"] = {
1268862,
},
["Glänzende Phönixharfe sammeln"] = {
1268863,
},
["Verzauberten Foliant thalassischer Magie sammeln"] = {
1268864,
},
["Juwelenbesetzte Lyra der Sin'dorei sammeln"] = {
1268865,
},
["Kosmischen Kessel sammeln"] = {
1268866,
},
["Kosmischen Kelch sammeln"] = {
1268867,
},
["Verbessertes Verlangsamen"] = {
1268868,
},
["[DNT] Destroy PortalCosmetic"] = {
1268869,
},
["[DNT] Trigger Blocker"] = {
1268872,
},
["[DNT] Precast Initiated Post-Cast Idle"] = {
1268874,
},
["[DNT] Memory 01 Active"] = {
1268878,
},
["Verbesserter Trotz dem Schicksal"] = {
1268881,
},
["[DNT] Kill Credit - Recharging Totem"] = {
1268882,
},
["Ensemble: Klingenschuppenschulterstücke"] = {
1268883,
},
["Manifestierte Habsucht"] = {
1268884,
1269050,
},
["KCP: Collect Tools [DNT]"] = {
1268888,
},
["Geteiltes Gefäß"] = {
1268889,
},
["Witterung der Leere"] = {
1268891,
},
["KCP: Collect Spare Wood [DNT]"] = {
1268893,
},
["Vorräte wegziehen"] = {
1268895,
1268923,
},
["[DNT] Kill Credit - Conversation"] = {
1268899,
},
["[DNT] Cosmetic Flamethrower Ready"] = {
1268910,
},
["[DNT] Memory 02 Active"] = {
1268912,
},
["[DNT] Memory 03 Active"] = {
1268914,
},
["[DNT] Memory 04 Active"] = {
1268915,
},
["Arkangolem des Tiefenforschers"] = {
1268919,
},
["Arkaner Verteidiger von Silbermond"] = {
1268924,
},
["Elfischer Arkanwächter"] = {
1268926,
},
["Leerenpylon"] = {
1268928,
},
["Kosmisches Kreischen"] = {
1268948,
1270341,
},
["Arkanoleerenkonstrukt"] = {
1268949,
},
["Im Zwielicht sonnen"] = {
1268950,
},
["Optische Aura des Sprungs"] = {
1268951,
},
["Umarmung des Zwielichts"] = {
1268956,
1268960,
},
["Vorratsziehen abgeschlossen"] = {
1268962,
},
["[DNT] Summon Dancer"] = {
1268966,
1268967,
},
["[DNT] Hide Helm"] = {
1268980,
1268981,
},
["Blaues Farbstoffpigment"] = {
1268984,
1269226,
},
["Grünes Farbstoffpigment"] = {
1268985,
1269230,
},
["Gelbes Farbstoffpigment"] = {
1268989,
1269234,
},
["Ensemble: Drachensteinschulterschützer"] = {
1268990,
},
["[DNT] Ping Big Mon"] = {
1268991,
},
["Orangefarbenes Farbstoffpigment"] = {
1268993,
1269233,
},
["Leerengenährt"] = {
1268996,
},
["Rotes Farbstoffpigment"] = {
1268998,
1269229,
},
["Türkises Farbstoffpigment"] = {
1268999,
1269232,
},
["[DNT] Egg Aura"] = {
1269000,
},
["Bodenlose Tasche voller Leerenliedketten"] = {
1269001,
},
["[DNT] Kill Credit to Pilot"] = {
1269004,
},
["Zur Insel der Fangzähne reiten"] = {
1269005,
1269051,
1269053,
1269065,
},
["[DNT] Put up the tent"] = {
1269006,
},
["Die Flammen betreten"] = {
1269007,
},
["Einfachen Tisch der Haranir sammeln"] = {
1269008,
},
["Wurzelflammenlagerfeuer sammeln"] = {
1269009,
},
["Luxuriöses Silbermondsitzpolster sammeln"] = {
1269010,
},
["Vornehmes Bett aus Silbermond sammeln"] = {
1269011,
},
["Schickes Kissen aus Silbermond sammeln"] = {
1269012,
},
["Heimeliges Regal der Sin'dorei sammeln"] = {
1269013,
},
["Heimelige Wandregale sammeln"] = {
1269014,
},
["Vergoldetes Buch von Immersang sammeln"] = {
1269015,
},
["Offene Schriftrolle der Sin'dorei sammeln"] = {
1269016,
},
["Gardinen aus Silbermond sammeln"] = {
1269018,
},
["Bestickten Haranirteppich sammeln"] = {
1269019,
},
["Wild hängende Schriftrolle sammeln"] = {
1269020,
},
["Warpkugel der Ren'dorei sammeln"] = {
1269021,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug01.m2"] = {
1269022,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_CampFire01.m2"] = {
1269023,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_CampFire_Unlit01.m2"] = {
1269024,
},
["Schwelende Energieschmiede sammeln"] = {
1269025,
},
["Leerenelfenthron sammeln"] = {
1269026,
},
["Leerenelfenhocker sammeln"] = {
1269027,
},
["Schwebende Leerenelfenlaterne sammeln"] = {
1269028,
},
["Wabernden Ritualsockel sammeln"] = {
1269029,
},
["Satteltasche des Leerenschreiters sammeln"] = {
1269030,
},
["Stabiles Fass der Ren'dorei sammeln"] = {
1269031,
},
["Nachbildung eines Wandbilds der Haranir sammeln"] = {
1269032,
},
["Runenstein von Harandar sammeln"] = {
1269033,
},
["Phönixfederkiel der Sin'dorei sammeln"] = {
1269034,
},
["Federkiel des lebhaften Komponisten sammeln"] = {
1269035,
},
["Fertigungsrahmen der Ren'dorei sammeln"] = {
1269036,
},
["Leerenprojektor der Ren'dorei sammeln"] = {
1269037,
},
["Junge hervorbringen"] = {
1269038,
1269040,
},
["Leerenerfüllte Ausrüstung"] = {
1269041,
},
["Manifestierte Dämonenseele"] = {
1269042,
},
["Nachbildung: Schmiede des tosenden Bergs sammeln"] = {
1269043,
},
["Set \"Arkaner Waldläufer\""] = {
1269046,
},
["Herzhafter Eintopf der Blutfratzen"] = {
1269056,
1269118,
},
["Lila Farbstoffpigment"] = {
1269057,
1269231,
},
["[DNT] Glow FX"] = {
1269068,
},
["Segen einer zweiten Chance"] = {
1269069,
1269073,
1269074,
1269291,
},
["[DNT] Village Aura"] = {
1269070,
},
["[DNT] Vulpera Squad Spawner Spell"] = {
1269075,
},
["Decrease Blessing by 10 [DNT]"] = {
1269077,
},
["[DNT] Bombing Jelly Ping"] = {
1269082,
},
["[DNT] Bombing Jellyfish Death"] = {
1269084,
},
["[DNT] Double Charge Generic"] = {
1269113,
1269114,
},
["[DNT] Notes Aura"] = {
1269116,
},
["RoomName (Raum) sammeln"] = {
1269117,
},
["Blaues Wasser, blauer Himmel"] = {
1269487,
1275730,
},
["[dnt] Boss holds elves in stun during combat"] = {
1269122,
},
["HouseTheme (Wandstil) sammeln"] = {
1269124,
},
["Blutwürgen"] = {
1269127,
},
["[DNT] Metal Orbit"] = {
1269130,
},
["[DNT] Teleport to Fall-Return"] = {
1269134,
},
["Giftkrallen"] = {
1269136,
},
["RoomComponentTexture (Wandmaterial) sammeln"] = {
1269149,
},
["[DNT] Highlight Aura | Quest 93668 - Obj 467126"] = {
1269153,
},
["[dnt] Void Strangles Boss Elves"] = {
1269154,
},
["[dnt] Missiles from targets"] = {
1269156,
},
["Natürlicher Groll"] = {
1269158,
},
["[dnt] Elves self-cast combat stun"] = {
1269165,
},
["[DNT] Prop Hunt - Barker Transform - Chest"] = {
1269176,
},
["[DNT] Prop Hunt - Barker Transform - Brazier"] = {
1269180,
},
["Spukfüßer"] = {
1269181,
},
["[DNT] Prop Hunt - Barker Transform - Easel"] = {
1269182,
},
["[DNT] Prop Hunt - Barker Transform - Harp"] = {
1269184,
},
["Unverwandelt"] = {
1269186,
},
["[DNT] Prop Hunt - Barker Transform - Stool"] = {
1269189,
},
["Abyssischer Sturz"] = {
1269190,
1269193,
},
["[DNT] Loa Blessing - Player Choice - ALPHA"] = {
1269191,
},
["[DNT] Prop Hunt - Barker Transform - Planter [Floating Green]"] = {
1269194,
},
["[DNT] Cancel Egg Aura"] = {
1269195,
},
["Necro Burst [DNT]"] = {
1269197,
},
["[DNT] Prop Hunt - Barker Transform - Bench"] = {
1269198,
},
["Schwebelampe der Kyrianer sammeln"] = {
1269200,
},
["Band 11 der vollständigen Einführung in K'areshiwickel sammeln"] = {
1269201,
},
["Holokristallprojektor der K'areshi sammeln"] = {
1269202,
},
["Räuchergefäß der K'areshi sammeln"] = {
1269203,
},
["Schwurwaage sammeln"] = {
1269204,
},
["[DNT] Shadow Portal"] = {
1269206,
},
["Quest Campaign Turn in Bang"] = {
1269208,
},
["[DNT] Shadow Portal - State"] = {
1269213,
},
["Wurzelbalsam"] = {
1269219,
},
["Dämonische Berührung"] = {
1269221,
},
["ExteriorComponent sammeln"] = {
1269237,
},
["AI Brain - Twilights Blade - Spell Visual: ChannelCastDirected [both hands] (Hufton)"] = {
1269269,
},
["Boshafte Schnappranke"] = {
1269273,
},
["Teufelsschritte"] = {
1269276,
1269284,
},
["Wütende Schnappranke"] = {
1269277,
},
["Blutige Schnappranke"] = {
1269279,
},
["Wilde Schnappranke"] = {
1269280,
},
["Eine nagende Leere der Neugier"] = {
1269281,
1269994,
},
["[DNT] In Proximity Trigger"] = {
1269288,
},
["PH: Prop Hunt - Battlefield - 2 players (1v1)"] = {
1269292,
},
["Ermächtigte Schläge"] = {
1269300,
},
["[DNT] Light Orb"] = {
1269303,
},
["Meister der Kriegsführung"] = {
1269306,
1269307,
1269314,
1269391,
1269394,
},
["Opfer wiederbeleben"] = {
1269317,
1269318,
1269319,
},
["Set \"Entzaubernder Sprung\""] = {
1269320,
},
["Set \"Flink\""] = {
1269321,
},
["Set \"Nullifikationsfeld\""] = {
1269324,
},
["Set \"Risswanderung\""] = {
1269326,
},
["Set \"Uhrwerkwächter\""] = {
1269328,
},
["[DNT] Glow"] = {
1269329,
},
["Set \"Verstohlenheit\""] = {
1269331,
},
["Grummelige Alraune"] = {
1269346,
},
["Anim Replacement - New Drunk (No Run)"] = {
1269348,
},
["Plumpe Alraune"] = {
1269350,
},
["Schläfrige Alraune"] = {
1269356,
1300722,
},
["Zul'jans Schutz"] = {
1269357,
},
["Kreischende Alraune"] = {
1269358,
},
["Gortham"] = {
1269361,
},
["[DNT] Cancel Flamethrower Aura"] = {
1269363,
},
["Pfad des Sehers"] = {
1269364,
},
["Durchbohrende Dornenranke"] = {
1269369,
},
["Archmage Lan'dalock Random Emote - Laugh [DNT]"] = {
1269370,
},
["Archmage Lan'dalock Random Emote - No [DNT]"] = {
1269371,
},
["Archmage Lan'dalock Random Emote - Point [DNT]"] = {
1269372,
},
["Archmage Lan'dalock Random Emote - Question [DNT]"] = {
1269373,
},
["Archmage Lan'dalock Random Emote - Talk [DNT]"] = {
1269374,
},
["Archmage Lan'dalock Random Emote - Yes [DNT]"] = {
1269375,
},
["Geist des Jägers"] = {
1269377,
},
["Tempelende"] = {
1269390,
},
["[DNT] Tutorial Seeker Statue with Quest Highlight"] = {
1269392,
},
["[DNT]Blood Pool Visual Aura"] = {
1269393,
},
["Zerschmetternder Kosmos"] = {
1269397,
1269398,
1269399,
1269405,
},
["Set Flag [DNT]"] = {
1269400,
1327854,
},
["[DNT] Zul'jan at Temple"] = {
1269402,
},
["Unset Flag [DNT]"] = {
1269403,
1285758,
},
["Nekromantisches Verhör"] = {
1269407,
1279241,
1300856,
},
["Hartnäckigkeit der Shul'ka"] = {
1269409,
},
["Macht der Sonnenbrunnenoffensive"] = {
1269410,
},
["[DNT] Paladin healing effort"] = {
1269414,
},
["Leerenelite beschwören"] = {
1269415,
},
["[DNT]Boss 3 Caster LT RP Spell"] = {
1269418,
},
["Kleine Telogruslampe sammeln"] = {
1269419,
},
["Erholsame Bronzebank sammeln"] = {
1269420,
},
["[DNT] Passenger Count"] = {
1269421,
},
["[DNT] Lower Passenger Count"] = {
1269422,
},
["[DNT] Accepting Passengers at Stop"] = {
1269423,
},
["[DNT] Head Empty"] = {
1269424,
1319195,
},
["[DNT] Reached Stop Ping"] = {
1269425,
},
["Einfallsreiche Kopplung"] = {
1269426,
},
["Mehrfachherstellungsverteiler"] = {
1269427,
},
["Geniale Identität"] = {
1269429,
},
["Einstich des Reißzahns"] = {
1269430,
1279582,
1279799,
1280045,
1287459,
1287637,
},
["[DNT] I'm Busy (Manual Cancel)"] = {
1269431,
},
["[DNT] Liadrin Departs"] = {
1269432,
},
["Kürzliche Nekromantie"] = {
1269435,
},
["[DNT] Recently Traveled"] = {
1269437,
},
["Ping Dead Hexxer [DNT]"] = {
1269438,
},
["Interrogate Hexxer A [DNT]"] = {
1269439,
},
["[DNT] Akil'zon complete"] = {
1269440,
},
["KC: Hexxer Interrogated [DNT]"] = {
1269441,
},
["Plötzlicher Verrat"] = {
1269442,
},
["Würgende Wurzeln"] = {
1269443,
},
["Interrogate Hexxer B [DNT]"] = {
1269444,
},
["Interrogate Hexxer C [DNT]"] = {
1269445,
},
["[DNT] Jan'alai complete"] = {
1269446,
},
["[DNT] Tent is Up"] = {
1269448,
},
["[DNT] Take down the tent"] = {
1269449,
},
["Hauptbuch des Fachmanns"] = {
1269450,
},
["Hilfreiches Werk des Mentors"] = {
1269451,
},
["Goldstern des Handwerkerkonsortiums"] = {
1269452,
},
["Gestrandete Blütenschnur"] = {
1269453,
},
["Schwache Blütenschnur"] = {
1269454,
},
["Blütenschnur des Anglers"] = {
1269455,
},
["Gestrandete Glimmerschnur"] = {
1269458,
},
["Schwache Glimmerschnur"] = {
1269459,
},
["Glimmerschnur des Anglers"] = {
1269460,
},
["[DNT] Stop It"] = {
1269461,
},
["[DNT] Cancel Tokka  Aura"] = {
1269463,
},
["Grandiose Schnur des Anglers von Midnight"] = {
1269472,
1269474,
1269475,
},
["[DNT] Wagon Bot Aura (Razorwind Shores)"] = {
1269481,
},
["Kanalisierung: 'Nekrostrahl' auf Ziel"] = {
1269482,
},
["Cleanup After Cutscene EKK ZAK [DNT]"] = {
1269483,
},
["Play Scene EKK ZAK [DNT]"] = {
1269484,
},
["Post Teleport Actions [DNT]"] = {
1269490,
},
["KCP: Rootway Taken [DNT]"] = {
1269493,
1284457,
},
["Donnerfelstotem"] = {
1269495,
},
["Kristallkronleuchter der Draenei"] = {
1269496,
},
["Scheuchtotem des Schneewehenstamms"] = {
1269499,
},
["Orcischer Zaun"] = {
1269500,
},
["Orcischer Zaunpfahl"] = {
1269501,
},
["Schwebelampe der Kyrianer"] = {
1269502,
},
["Maldraxxische Runentafel"] = {
1269504,
},
["Gilnearischer grüner Trank"] = {
1269506,
},
["[DNT] Malignant Portal"] = {
1269511,
1269513,
1269514,
1269515,
},
["Ruf der verlorenen Seelen"] = {
1269512,
},
["Riesige Eiskältefalle"] = {
1269519,
1269520,
},
["Gilnearische Karte"] = {
1269534,
},
["Kleiner Sternfüßler"] = {
1269535,
},
["Gilnearischer Briefkasten"] = {
1269540,
},
["Verstärkung \"Große Metamorphose\""] = {
1269541,
},
["Verstärkung \"Attrappe erschaffen\""] = {
1269542,
},
["Verstärkung \"Exzentromagischer Impuls\""] = {
1269543,
},
["Esuritus"] = {
1269547,
},
["Geschupptes Zwielichtmosaik"] = {
1269550,
},
["Hypo-Geschwindigkeit X6000"] = {
1269556,
},
["Glühenden Pfosten des Konsortiums sammeln"] = {
1269559,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Cooking_Skewer01.m2"] = {
1269564,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Cooking_Skewer02.m2"] = {
1269566,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Ritual_LoaShrine_Lynx01.m2"] = {
1269567,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Ritual_LoaShrine_Eagle01.m2"] = {
1269569,
},
["Amboss aus Harandar sammeln"] = {
1269570,
},
["Wasserpfeife aus Tazavesh sammeln"] = {
1269571,
},
["Mahlen von Midnight"] = {
1269575,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy01.m2"] = {
1269576,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy03.m2"] = {
1269578,
},
["Dragonflight Timewalking Marker"] = {
1269594,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy06.m2"] = {
1269595,
},
["Schleimokalypse"] = {
1269597,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy08.m2"] = {
1269598,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy10.m2"] = {
1269599,
},
["Portal to Nagrand [DNT]"] = {
1269601,
},
["[DNT] Return Fixup"] = {
1269606,
},
["Zerfleddertes Vorhutbanner sammeln"] = {
1269607,
},
["Send Q03 RP Event (DNT)"] = {
1269610,
},
["Wilder Wächter"] = {
1269614,
1269616,
1269617,
1269619,
1269658,
1270277,
},
["Geschnitzten Holzstuhl sammeln"] = {
1269615,
},
["[DNT] Talking Head: ZA Scenario C2 S4"] = {
1269626,
},
["Bob"] = {
1269627,
},
["Entropiekugel"] = {
1269631,
},
["[DNT] 12FX Void Beam, Cosmic -> STATE_OMNI - Beam (MDE)"] = {
1269635,
1284416,
},
["Dämonische Augen"] = {
1269643,
},
["Push Event [DNT]"] = {
1269644,
1269665,
1269666,
1269667,
},
["Ritualtrank"] = {
1269646,
},
["Furor des Schemen"] = {
1269653,
},
["Ping Boars [DNT]"] = {
1269672,
},
["Wimpel der Haranir sammeln"] = {
1269681,
},
["Zauberschutz der Shul'ka sammeln"] = {
1269683,
},
["Grünfläche der Nebelwaldsenke sammeln"] = {
1269684,
},
["Grasfleck der Nebelwaldsenke sammeln"] = {
1269685,
},
["Grünfläche der Gründerspitze sammeln"] = {
1269686,
},
["Grasfleck der Gründerspitze sammeln"] = {
1269687,
},
["Personal Phase - Cleanup [DNT]"] = {
1269688,
},
["Stabile Weinpresse sammeln"] = {
1269689,
},
["Barrikade des Raufbolds sammeln"] = {
1269690,
},
["Mystische Kohlenpfanne des Dunkelmeisters sammeln"] = {
1269691,
},
["Verdrehte Seilrolle sammeln"] = {
1269693,
},
["Fischernetz der Klingenschlucht sammeln"] = {
1269694,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Structure_Statue02.M2 - DUPLICATE do not use"] = {
1269695,
},
["Prächtiges turmhohes Bücherregal sammeln"] = {
1269696,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Decor_DraperySet01_Small.M2"] = {
1269697,
},
["Hängende Morgenblüte sammeln"] = {
1269698,
},
["Nachbildung von Wey'nans Zauberschutz sammeln"] = {
1269699,
},
["Geneigtes Bett der Haranir sammeln"] = {
1269700,
},
["Blühende Lampe aus Harandar sammeln"] = {
1269701,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Lighting_Campfire01_off.m2 - DO NOT USE - no off lights"] = {
1269702,
},
["Nachbildung der Wurzel der Welt sammeln"] = {
1269703,
},
["Wurzellichtlaternenmast sammeln"] = {
1269704,
},
["Energiefass des Konsortiums sammeln"] = {
1269705,
},
["Leeres Energiefass des Konsortiums sammeln"] = {
1269706,
},
["Energiesammler des Konsortiums sammeln"] = {
1269708,
},
["Energiekiste des Konsortiums sammeln"] = {
1269709,
},
["Leere Energiekiste des Konsortiums sammeln"] = {
1269710,
},
["Energiebanner des Konsortiums sammeln"] = {
1269711,
},
["Laterne der Ren'dorei sammeln"] = {
1269712,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup02.m2"] = {
1269713,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup03.m2"] = {
1269714,
},
["Geliebten Plüschlöwen sammeln"] = {
1269715,
},
["Geliebten Plüschwolf sammeln"] = {
1269716,
},
["[DNT] Charter Signature Credit"] = {
1269717,
},
["Leylinienquelle"] = {
1269766,
},
["Leylinienimpuls"] = {
1269768,
},
["Verbindung drehen"] = {
1269769,
},
["AI Brain - Time To Go Home (DNT)"] = {
1269771,
1297428,
},
["Augenexplosion"] = {
1269800,
},
["Apply Key Trigger [DNT]"] = {
1269822,
},
["Interconnect Complete Beam [DNT]"] = {
1269863,
1269896,
1269925,
},
["Hervorspringender Schrecken"] = {
1269867,
1269870,
},
["[DNT] Material Creation - Health"] = {
1269880,
1269882,
1269883,
1269884,
1292124,
1292131,
},
["Überflussentlastung"] = {
1269881,
},
["Diabolischer Blick"] = {
1269885,
1269886,
1269892,
},
["[DNT] Z1 Quest Complete"] = {
1269887,
},
["[DNT] Z2 Quest Complete"] = {
1269888,
},
["Luma"] = {
1269889,
},
["[DNT] Z3 Quest Complete"] = {
1269890,
},
["[DNT] Z4 Quest Complete"] = {
1269891,
},
["[DNT] Push"] = {
1269893,
},
["[DNT] Abyss Angler - Quest Complete"] = {
1269894,
},
["Verstohlenheit erschaffen"] = {
1269895,
},
["Bösartige Essenz"] = {
1269897,
},
["Verrottete Holzplanke"] = {
1269898,
},
["[DNT] Experience"] = {
1269928,
1318067,
},
["Leuchtrankenwandleuchte aus Harandar sammeln"] = {
1269938,
},
["Anomalienmarkierung"] = {
1269939,
},
["[DNT] Aelric Puppetshow conversation"] = {
1269941,
},
["Leuchtrankenlaternenmast aus Harandar sammeln"] = {
1269943,
},
["Leuchtrankenlaterne aus Harandar sammeln"] = {
1269944,
},
["Wind Channel [DNT]"] = {
1269946,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_11WE_WildElves_Special_Mural05.M2"] = {
1269948,
},
["[DNT] Creature - Self Ping"] = {
1269950,
},
["Waffenregal aus Silbermond sammeln"] = {
1269951,
},
["Purpurroten Läufer aus Silbermond sammeln"] = {
1269953,
},
["Beschwörungszauber für Tehd"] = {
1269954,
},
["Anpassung: Dunkler Waldläufer"] = {
1270347,
},
["Pflaumenfarbenen Immersangteppich sammeln"] = {
1269956,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_PlanterFloating01.m2"] = {
1269959,
},
["Farbschlitzer des Mythenmachers"] = {
1269961,
},
["Vergoldeten Becher von Immersang sammeln"] = {
1269963,
},
["Gemütliches Kissen des Weltenwanderers sammeln"] = {
1269964,
},
["Pinsel des Mythenmachers"] = {
1269965,
},
["Vergoldeten Lichtholzkleiderschrank sammeln"] = {
1269968,
},
["Akil'zon bläst"] = {
1269969,
},
["[DNT] Dance Region 01"] = {
1269970,
},
["[DNT] Achievement: Blood Elf Transmog"] = {
1269971,
},
["Vergoldetes himmelblaues Wandtuch sammeln"] = {
1269974,
},
["Verweilende Reue"] = {
1269976,
1269977,
},
["Knochenbrücke"] = {
1269980,
1270093,
},
["Sanft schwebenden Blumentopf sammeln"] = {
1269989,
},
["Nullsucher"] = {
1269990,
1271138,
},
["Pakt der Erschöpfung"] = {
1269991,
},
["Sonnenbeschienenen Glasspiegel sammeln"] = {
1270008,
},
["[DNT] Dance Region 03"] = {
1270010,
},
["Griff des Kosmos"] = {
1270011,
1270013,
},
["Pakt der Sprachen"] = {
1270032,
},
["Vorpaleinschlag"] = {
1270033,
},
["Dispelled Anomaly [DNT]"] = {
1270043,
},
["Die Barriere senkt sich herab"] = {
1270063,
},
["Boshafte Ranken"] = {
1270065,
},
["12.0 Petalwing - Perch"] = {
1270074,
},
["Ensemble: Stoffrüstung des galaktischen Aspiranten"] = {
1270075,
},
["Leerenüberfluss"] = {
1270077,
1270078,
1270082,
1270084,
},
["Enthüllende Schockwelle"] = {
1270088,
},
["Ensemble: Lederrüstung des galaktischen Aspiranten"] = {
1270090,
},
["Ensemble: Kettenrüstung des galaktischen Aspiranten"] = {
1270091,
},
["Ensemble: Plattenrüstung des galaktischen Aspiranten"] = {
1270092,
},
["Umbrics langsamer Fall"] = {
1270095,
},
["Liadrins Unterstützung"] = {
1270096,
1270097,
},
["Arsenal: Waffen des galaktischen Aspiranten"] = {
1270100,
},
["Wunschmünzen"] = {
1270101,
1270103,
},
["Ensemble: Stoffrüstung des galaktischen Kriegstreibers"] = {
1270109,
},
["Ensemble: Lederrüstung des galaktischen Kriegstreibers"] = {
1270110,
},
["Ensemble: Kettenrüstung des galaktischen Kriegstreibers"] = {
1270111,
},
["Ensemble: Plattenrüstung des galaktischen Kriegstreibers"] = {
1270112,
},
["Arsenal: Waffen des galaktischen Kriegstreibers"] = {
1270113,
},
["Portal in die Gefahr"] = {
1270126,
},
["Prächtigen Lichtholztisch sammeln"] = {
1270129,
},
["Verzierten Lichtholztisch sammeln"] = {
1270130,
},
["Bücherregal des Magisters sammeln"] = {
1270131,
},
["Kuriositätenregal aus Silbermond sammeln"] = {
1270132,
},
["Schwebendes Turmregal sammeln"] = {
1270133,
},
["Drehende Bibliothek der Sin'dorei sammeln"] = {
1270134,
},
["Drehendes Archiv aus Silbermond sammeln"] = {
1270135,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd02.m2"] = {
1270136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_LargeTent01.m2"] = {
1270137,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd03.m2"] = {
1270138,
},
["Langen Schwarzschauertisch sammeln"] = {
1270139,
},
["Kuscheligen hellbraunen Grrgle sammeln"] = {
1270140,
},
["Robuste Leerenelfenkiste sammeln"] = {
1270141,
},
["Kuscheligen meerschaumfarbenen Grrgle sammeln"] = {
1270142,
},
["Kuscheligen safrangelben Grrgle sammeln"] = {
1270143,
},
["Kuscheligen salbeifarbenen Grrgle sammeln"] = {
1270144,
},
["Geheimnisvoller Brunnen"] = {
1270149,
},
["Geheimnisvolle Brunnenprojektile"] = {
1270150,
},
["Geheimnisvollen Brunnen beschwören"] = {
1270151,
},
["Instabiler arkaner Funke"] = {
1270166,
1285713,
},
["Schickes Kleid"] = {
1270171,
},
["Clear and Finish Quest (DNT)"] = {
1270172,
},
["Inaktiver Zustand"] = {
1270180,
},
["Vorliebe für Azeroth"] = {
1270181,
},
["Zwielichtbund"] = {
1270189,
},
["Abschluss für Tehd und Marius"] = {
1270192,
},
["Zier des Kaldoreibeschützers"] = {
1270193,
},
["Quest: Schlächteranhöhe"] = {
1270194,
},
["Mittleren quadratischen Raum hinzufügen"] = {
1270196,
},
["Großen achteckigen Raum hinzufügen"] = {
1270198,
},
["[DNT] Decorating - Disable All the Things - Fixture Editor"] = {
1270200,
},
["(DNT) Saltheril's Soiree"] = {
1270204,
},
["(DNT) Abundance"] = {
1270207,
},
["(DNT) Legends of the Haranir"] = {
1270208,
},
["(DNT) Stormarion Assault"] = {
1270209,
},
["AI Brain - Kobolds - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1270234,
},
["[DNT] Charging Pylon"] = {
1270240,
},
["Urtümlicher Berserker"] = {
1270241,
},
["Scharfe Erwiderung"] = {
1270244,
},
["Arkanen Funken beschwören"] = {
1270247,
1285716,
},
["Wilder Einstich"] = {
1270248,
},
["[DNT] Pylon Missle"] = {
1270256,
},
["AI Brain - Generic - NPCs Interact: Set Partner Variable + EmoteTalk (Hufton)"] = {
1270259,
},
["Verkrüppelnde Lähmung"] = {
1270264,
},
["AI Brain - Generic - NPCs Interact: Initiator Behavior (Hufton)"] = {
1270266,
},
["Cosmetic - Haranir - WABarrelWalk Carry - 11WE_WILDELVES_STORAGE_SACK05 [DNT]"] = {
1270271,
},
["Nachstellung"] = {
1270273,
1286127,
1286323,
1287420,
1287471,
},
["Augenschlitzen"] = {
1270276,
},
["[DNT] Harandir Ghost Effect - Friendly"] = {
1270280,
},
["Tote wiederbeleben"] = {
1270281,
1270282,
1270283,
},
["Zelle durch Funktion gewählt"] = {
1270285,
},
["Misdirection Missile by Function"] = {
1270286,
},
["Cosmic Void Shell [DNT]"] = {
1270288,
},
["Abundance test - aura"] = {
1270289,
},
["Leerenspaltung"] = {
1270290,
},
["Mystisches Brandmal"] = {
1270294,
},
["Misdirection Missile 01"] = {
1270295,
},
["Misdirection Missile 02"] = {
1270296,
},
["Misdirection Missile 03"] = {
1270297,
},
["Rückgewinnungsgerät"] = {
1270298,
},
["Misdirection Missile 04"] = {
1270299,
},
["Misdirection Missile 05"] = {
1270300,
},
["Misdirection Missile 06"] = {
1270301,
},
["Misdirection Missile 07"] = {
1270302,
},
["Void Clone Despawn [DNT]"] = {
1270303,
},
["Misdirection Missile 08"] = {
1270304,
},
["Misdirection Missile 09"] = {
1270305,
},
["(DNT) Delves"] = {
1270307,
},
["(DNT) Prey"] = {
1270308,
},
["Erbe der Wandernden Insel"] = {
1270310,
},
["Cell Chosen 01"] = {
1270316,
},
["Cell Chosen 02"] = {
1270317,
},
["Cell Chosen 03"] = {
1270318,
},
["Cell Chosen 04"] = {
1270319,
},
["Cell Chosen 05"] = {
1270320,
},
["Cell Chosen 06"] = {
1270322,
},
["Cell Chosen 07"] = {
1270323,
},
["Cell Chosen 08"] = {
1270324,
},
["Cell Chosen 09"] = {
1270326,
},
["Kleine Illusion der Münzen"] = {
1270333,
},
["Umfunktionierte instabile Manazelle"] = {
1270337,
},
["Gewand des Champions der Verlassenen"] = {
1270348,
},
["Instinktive Verzauberungen"] = {
1270350,
},
["Erbe der Dunkelspeere"] = {
1270355,
},
["Versiegelnde Kugel"] = {
1270357,
1270391,
1270392,
1270393,
},
["Frühlingsblütenbaum sammeln"] = {
1270358,
},
["Frühlingsblütenbaumteich sammeln"] = {
1270359,
},
["Kuscheligen lavendelfarbenen Grrgle sammeln"] = {
1270360,
},
["Kuscheligen rosa Grrgle sammeln"] = {
1270361,
},
["Kuscheligen goldgelben Grrgle sammeln"] = {
1270362,
},
["Kuscheligen limettengrünen Grrgle sammeln"] = {
1270363,
},
["Kuscheligen orangen Grrgle sammeln"] = {
1270364,
},
["Kuscheligen himmelblauen Grrgle sammeln"] = {
1270365,
},
["Kuscheligen allianzblauen Grrgle sammeln"] = {
1270366,
},
["Kuscheligen horderoten Grrgle sammeln"] = {
1270367,
},
["Kuscheligen purpurfarbenen Grrgle sammeln"] = {
1270368,
},
["Kuscheligen grünen Grrgle sammeln"] = {
1270369,
1276134,
},
["Kuscheligen roten Grrgle sammeln"] = {
1270370,
},
["Kuscheligen blauen Grrgle sammeln"] = {
1270372,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack11.M2"] = {
1270373,
},
["Blubbernden Kessel der Haranir sammeln"] = {
1270377,
},
["Vorratstruhe der Amani sammeln"] = {
1270378,
},
["[DNT] Send Event Hannan Flies"] = {
1270379,
},
["Korbkiste der Amani sammeln"] = {
1270380,
},
["Einfachen Korb der Amani sammeln"] = {
1270381,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Storage_Basket02.m2"] = {
1270382,
},
["Gebundenen Korb der Amani sammeln"] = {
1270383,
},
["Zerfransten Gabenkorb der Amani sammeln"] = {
1270384,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Ladle01.m2"] = {
1270385,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue03.M2"] = {
1270386,
},
["Unterbrechendes Ozon"] = {
1270398,
},
["Summon Riverscale [DNT]"] = {
1270399,
1270402,
},
["[DNT] Summon Holy Creep Area Trigger"] = {
1270404,
},
["[DNT] Summon Holy Creep Area Triggers"] = {
1270405,
},
["Unvergleichliche Klinge"] = {
1270413,
1270414,
1270416,
},
["Leonas Leeren\"tinte\"sammlung"] = {
1270423,
},
["Leerenvitaesammlung"] = {
1270424,
},
["12.0 Z3 - REUSE [DNT]"] = {
1270425,
},
["Arterielle Verderbnis"] = {
1270430,
},
["[DNT] Transition with Conv"] = {
1270437,
1270527,
1270558,
1271893,
},
["Ungezügelter Zorn"] = {
1270444,
1270448,
1270449,
1270476,
},
["Verkorkte Flasche flüssiger Geheimnisse sammeln"] = {
1270445,
},
["Einfluss der Ahnen"] = {
1270446,
},
["Windsprecher"] = {
1270447,
},
["Mystisches Wissen"] = {
1270450,
1270453,
},
["[DNT]Ball Duration Visual Aura"] = {
1270458,
},
["Mystische Kohlenpfanne des Dunkelmeisters"] = {
1270459,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected (Hufton)"] = {
1270472,
},
["[DNT] Akil'zon Name Change - If Player Hasn't complete Quest"] = {
1270477,
},
["Allerstärkster Trank"] = {
1270480,
},
["[DNT]Schedule Counter"] = {
1270485,
},
["Harvested Already! [DNT]"] = {
1270486,
},
["AI Brain - Nerubians - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1270488,
},
["Cosmetic - Haranir - CrateHold Upper Body Carry - 11WE_WildElves_Cooking_Bucket01 [DNT]"] = {
1270489,
},
["[DNT] Ping Steward - Guardian Version"] = {
1270495,
},
["[DNT] Override Spell 1"] = {
1270499,
1270508,
},
["[DNT] Override Spell 2"] = {
1270500,
},
["[DNT] Override Spell 3"] = {
1270501,
},
["[DNT] Override Spell 4"] = {
1270502,
},
["[DNT] Override Spell 5"] = {
1270503,
},
["[DNT] Override Spell 6"] = {
1270504,
},
["Alchemistische Reaktion"] = {
1270506,
1270525,
1270526,
},
["[DNT] Spell Override Test"] = {
1270507,
},
["Geist anflehen"] = {
1270510,
},
["Ersatzmurlocanzug"] = {
1270517,
},
["Flauschig-gemütliche fliegende Decke"] = {
1270520,
},
["Ruppig-gemütliche fliegende Decke"] = {
1270521,
},
["Gemütliche fliegende Bel'amethdecke"] = {
1270522,
},
["Gemütliche fliegende Silbermonddecke"] = {
1270523,
},
["Alchemischer Matsch"] = {
1270524,
},
["Rachsüchtiger Schatten"] = {
1270541,
1270542,
},
["Tribut platzieren"] = {
1270545,
},
["Ping Cauldron Bunny [DNT]"] = {
1270549,
},
["Willie"] = {
1270553,
},
["Eintopfexplosion"] = {
1270555,
},
["Toxischer Fluch"] = {
1270562,
},
["Rachsüchtiges Brandmal"] = {
1270564,
1270588,
},
["[DNT] Prop Hunt - Match Quest - Warboard"] = {
1270570,
},
["Kontrollierte Verzehrung"] = {
1270580,
1270582,
},
["Post Quest [DNT]"] = {
1270581,
},
["Umhüllung der Naaru"] = {
1270583,
},
["Zügellosigkeit"] = {
1270586,
},
["Increase Blessing by 3 [DNT]"] = {
1270587,
},
["Conversation: Finished [DNT]"] = {
1270589,
},
["[DNT] Transition Conv Only"] = {
1270591,
},
["Geduldiger Hüter"] = {
1270592,
},
["KCtP: Tribute Placed [DNT]"] = {
1270594,
},
["[DNT] Give Quest"] = {
1270595,
1270597,
1270598,
1270661,
1270666,
1270667,
},
["Ping Cauldron Ghosts [DNT]"] = {
1270599,
},
["[DNT]Cynosure Teleport"] = {
1270606,
},
["Flammennova"] = {
1270618,
1270620,
1282007,
1282011,
1286398,
},
["Beruhigender Tee"] = {
1270621,
},
["[DNT] House Denied Repeat Suppression"] = {
1270622,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Storage_Basket06.m2"] = {
1270624,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Weaponrack01.m2"] = {
1270625,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WeaponrackEmpty01.m2"] = {
1270626,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue04.M2"] = {
1270627,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_LargeTent02.m2"] = {
1270628,
},
["Robuste Leerenelfentruhe sammeln"] = {
1270629,
},
["Überflussumleiter"] = {
1270634,
},
["Spiegel tragen"] = {
1270637,
1270639,
1270640,
},
["Teufelsschmuggelware"] = {
1270638,
},
["Nachfrage: Fische abgeben"] = {
1270649,
},
["Ensemble: Sprießendes Gewand"] = {
1270653,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected, Right Hand (Hufton)"] = {
1270654,
},
["Fische abgeben"] = {
1270655,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Prev"] = {
1270662,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Next"] = {
1270663,
},
["Ensemble: Knochengespickte Tracht"] = {
1270664,
},
["Spiegelglanz"] = {
1270665,
},
["Käfigunterdrückung"] = {
1270668,
},
["Ensemble: Ahnenmooskleidung"] = {
1270669,
},
["Ensemble: Wuchernde Dornenrüstung"] = {
1270670,
},
["Arsenal: Waffen der Wurzellande"] = {
1270671,
},
["Lebhaftes Chlorozeros"] = {
1270673,
},
["Strahlendes Chlorozeros"] = {
1270675,
},
["[DNT] PvP Match Participation"] = {
1270679,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Exit"] = {
1270682,
},
["Dachdeckerschindel der Klingenschlucht sammeln"] = {
1270683,
},
["Stapel von Dachdeckerschindeln der Klingenschlucht sammeln"] = {
1270684,
},
["Winzigen Heuballen sammeln"] = {
1270685,
},
["Baukran der Klingenschlucht sammeln"] = {
1270686,
},
["Passagier 1 töten"] = {
1270687,
},
["GENERIC - Adding a Curio to your collection"] = {
1270688,
},
["Pakt der Nathrezim"] = {
1270690,
},
["Pakt der Satyrn"] = {
1270691,
},
["Conversation: Riverscale [DNT]"] = {
1270694,
},
["[DNT] Talent Tree - Create Trait Config"] = {
1270696,
},
["Missgestaltete Barriere"] = {
1270697,
},
["Curse Surge - Immunity Aura Cancelled [DNT]"] = {
1270700,
1270775,
},
["Blutschattens Habsucht"] = {
1270701,
},
["Rasche Vollstreckung"] = {
1270710,
1270843,
1270846,
},
["Brustharnisch erschaffen"] = {
1270715,
},
["Brutale Euphorie"] = {
1270717,
1270731,
},
["Tödlicher Fokus"] = {
1270718,
},
["Amboss der Amani sammeln"] = {
1270720,
},
["Werkbank des Amanischmiedemeisters sammeln"] = {
1270721,
1306490,
},
["[DNT] Prop Hunt - Match Quest - Warboard 2"] = {
1270726,
},
["Spiegel fallen lassen"] = {
1270732,
},
["Horsttruhe öffnen"] = {
1270733,
},
["Heilige Tierleine"] = {
1270734,
},
["Kosmischer Griff"] = {
1270735,
1270739,
1271457,
1271470,
1271471,
},
["Gestohlenes Schlüssel"] = {
1270736,
},
["Vorgeschobene Stellungen"] = {
1270737,
},
["{DNT} cancel stolen key"] = {
1270738,
},
["Verteidigungsnetzwerk"] = {
1270741,
},
["Schwingen der Leere"] = {
1270742,
},
["Giftiges Formen"] = {
1270743,
1290345,
},
["Beutejagd: Schwierigkeitsgrad 'Schwer'"] = {
1270744,
},
["Beutejagd: Schwierigkeitsgrad 'Alptraum'"] = {
1270745,
},
["Schmiede der Amani sammeln"] = {
1270747,
},
["Smaragdverkrusteten Ritualschädel der Amani sammeln"] = {
1270748,
},
["Gaunahs skalierenden Hexschädel sammeln"] = {
1270749,
},
["Geläuterten volkstümlichen Spiegel sammeln"] = {
1270751,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_WallLamp01.m2"] = {
1270752,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Table_Bar_Small01.m2"] = {
1270753,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Gazebo02.M2"] = {
1270754,
},
["Teppich des geliebten Haustiers sammeln"] = {
1270755,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sconce01.M2"] = {
1270756,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Window_Interior01.M2"] = {
1270757,
},
["Kleines stabiles Holzrankgerüst sammeln"] = {
1270758,
},
["Betäubendes Heulen"] = {
1270764,
},
["Astalors List"] = {
1270768,
},
["Schild des Befehls"] = {
1270776,
},
["Körperliche Kaskade"] = {
1270778,
1271378,
},
["Channel Necromancy [DNT]"] = {
1270780,
},
["[dnt] Void UseStanding"] = {
1270787,
},
["Mal der Wildnis von König Mrgl-Mrgl"] = {
1270788,
},
["[DNT] Misplaced Unit Despawn Timer (1 min)"] = {
1270792,
},
["[DNT] In Turn-in Area"] = {
1270793,
},
["Schattennexus"] = {
1270801,
1270806,
1270807,
1276086,
1276092,
},
["Strahlender Juwelenbinder"] = {
1270804,
},
["Ruhestein des Beutesuchers"] = {
1270814,
},
["[DNT] Research Console Quest Currency"] = {
1270815,
1270816,
1283085,
},
["Void Ink Collection [DNT]"] = {
1270817,
1271062,
},
["Trägheitsblitz"] = {
1270819,
},
["[DNT] Cosmetic - Void Explosion Self"] = {
1270821,
},
["Verbesserter Zauberraub"] = {
1270827,
},
["Intercession Player Check [DNT]"] = {
1270831,
},
["Zeitplan ausschalten"] = {
1270833,
},
["Gut beleuchtete Couch des Inkontinental"] = {
1270836,
},
["Zeitplan Phase 1"] = {
1270837,
},
["[DNT] Incapacitate Jaz'di"] = {
1270838,
},
["Runden Tageslichtraum hinzufügen"] = {
1270839,
1290139,
},
["[DNT] Magnetic Re-pull Cooldown"] = {
1270844,
},
["Manazusammenfluss"] = {
1270845,
},
["Verbessertes Fluch aufheben"] = {
1270847,
},
["Gefühle"] = {
1270849,
},
["[DNT] Consecutive Bounce Count"] = {
1270864,
},
["Festgehaltene Gedanken"] = {
1270872,
},
["Silberbund trifft in Silbermond ein"] = {
1270874,
1270880,
},
["Widerwilliger Soldat"] = {
1270876,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Spellbreaker"] = {
1270877,
},
["Gefühlgenerator Mk. 7"] = {
1270879,
},
["Giftwirbel"] = {
1270882,
},
["Midnight: Endstation (Saison 1)"] = {
1270883,
},
["Gift ausscheiden"] = {
1270885,
},
["Kollabierende Konvergenz"] = {
1270887,
1270888,
1270908,
},
["Giftberauscht"] = {
1270895,
1295657,
1311121,
1311122,
},
["Relic 04 - The Echoless Flame located - Cave Entrance POI Marker Controller [DNT]"] = {
1270897,
},
["Ewigwährende Jagd"] = {
1270898,
1270900,
1270901,
1271092,
},
["Ziehüberprüfung"] = {
1270902,
},
["Bündel mit Morgenlichtwappen des Abenteurers"] = {
1270905,
},
["Decrease Blessing by 10 - Self-Resurrect [DNT]"] = {
1270909,
},
["Ehrwürdiges Säckchen mit Morgenlichtwappen des Veteranen"] = {
1270910,
},
["Silberbund Start"] = {
1270911,
},
["Dak'zors Hilfe"] = {
1270917,
1270920,
},
["[DNT]Ignition"] = {
1270919,
},
["Sternensplittereinschlag"] = {
1270921,
1283590,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug03.m2"] = {
1270925,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug04.m2"] = {
1270926,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire01.m2"] = {
1270927,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle01.m2"] = {
1270928,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch01.m2"] = {
1270929,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock01.m2"] = {
1270930,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock02.m2"] = {
1270931,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock03.m2"] = {
1270932,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug05.m2"] = {
1270933,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire02.m2"] = {
1270934,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch02.m2"] = {
1270935,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch03.m2"] = {
1270936,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire01_Unlit.M2"] = {
1270937,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire02_Unlit.M2"] = {
1270938,
},
["Portal zur Arena der Leerennarbe"] = {
1270939,
},
["Boundary Exlcusion [DNT]"] = {
1270945,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ EmoteWork (Hufton)"] = {
1270955,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ Cannibalize (Hufton)"] = {
1270956,
},
["Leerepostenverteidigung"] = {
1270959,
},
["Relic 04 - Containment Ward Beam from Bunny [DNT]"] = {
1270960,
},
["Waffe abliefern"] = {
1270962,
1270963,
1270964,
1270965,
},
["[DNT] Dragon Pillar Spawn"] = {
1270972,
},
["Q04A Collect Complete - Q04B Not Complete"] = {
1270973,
},
["Teleport and Kill Credit [DNT]"] = {
1270974,
1270988,
},
["Sonnenfeuerzierrat"] = {
1270977,
},
["Zwielichtkonvergenz"] = {
1270980,
1270981,
1270982,
1270983,
},
["Sonnenfeuerkühnheit"] = {
1270985,
1285051,
},
["Selbst anpingen für Q04A Aktionsoptionen"] = {
1270989,
},
["Projektion der Ren'dorei"] = {
1271986,
},
["Q04A Collect Complete - Q04B Complete or Ready to Turn In"] = {
1270991,
},
["Stellung halten!"] = {
1270994,
},
["Selbst anpingen für Q04B Aktionsoptionen"] = {
1270996,
},
["Q04B Collect Complete - Q04A Complete or Ready to Turn In"] = {
1270997,
},
["Q04B Collect Complete - Q04A Not Complete"] = {
1270999,
},
["Eisige Stöße"] = {
1271004,
1271009,
},
["Leylinienfokussierer erschaffen"] = {
1271005,
1271021,
},
["Relic 04 - Containment Ward Beam from Morta'ka Clone [DNT]"] = {
1271006,
},
["[DNT] Voidwalker Transform VFX"] = {
1271015,
},
["Gesuch nach Errettung"] = {
1271016,
},
["[DNT] Player Immune"] = {
1271018,
},
["[DNT] Player Immune Ends"] = {
1271022,
},
["Pilztruhe sammeln"] = {
1271024,
},
["Großzügigen Kasten des Tiefenforschers sammeln"] = {
1271025,
},
["Tabernakel der Zwielichtklinge sammeln"] = {
1271026,
},
["Plagergestalt verlassen"] = {
1271027,
},
["Ladenschild des Mitternachtsalchemisten sammeln"] = {
1271028,
},
["Ladenschild des Mitternachtsschmieds sammeln"] = {
1271029,
},
["Ladenschild des Mitternachtskochs sammeln"] = {
1271030,
},
["Ladenschild des Mitternachtsverzauberers sammeln"] = {
1271031,
},
["Ladenschild des Mitternachtsingenieurs sammeln"] = {
1271032,
},
["Ladenschild des Mitternachtsanglers sammeln"] = {
1271033,
},
["Ladenschild des Mitternachtskräuterkundigen sammeln"] = {
1271034,
},
["Ladenschild des Mitternachtsschreibers sammeln"] = {
1271035,
},
["Ladenschild des Mitternachtsjuweliers sammeln"] = {
1271036,
},
["Ladenschild des Mitternachtslederverarbeiters sammeln"] = {
1271037,
},
["Beute der Kernwächterin sammeln"] = {
1271038,
},
["Wurzelumwickeltes Reliquiar sammeln"] = {
1271039,
},
["Leerengebundener Himmel"] = {
1271041,
1271042,
1271043,
1271046,
1271052,
},
["Hakkar beginnen - Verzögerung"] = {
1271056,
},
["Hakkar beginnen"] = {
1271057,
1271058,
},
["AI Brain - Lightbloom - AIBehavior - Category: Rest (Hufton)"] = {
1271064,
},
["Netherstorm Endeavor [DNT]"] = {
1271068,
},
["Niffen Endeavor [DNT]"] = {
1271069,
},
["Göttliche Überladung"] = {
1271077,
},
["Explosiver Knall"] = {
1271079,
1271080,
1271083,
},
["Leereninfusion 1"] = {
1271082,
},
["Leereninfusion 2"] = {
1271085,
},
["Gefangen?"] = {
1271086,
},
["Leereninfusion 3"] = {
1271087,
},
["Leereninfusion 4"] = {
1271088,
},
["[DNT] Catchable Fish - Invis Aura"] = {
1271089,
},
["Mahlklauen"] = {
1271099,
},
["Entkräftendes Brüllen"] = {
1271101,
},
["Meditativer Fokus"] = {
1271105,
},
["[DNT] Quest Boss Kill Credit to Taplist"] = {
1271109,
},
["Ich kann das allein (sagenumwoben): Nullaeus"] = {
1271114,
1284796,
},
["Winziges Brüllen"] = {
1271121,
},
["[DNT] Cancel Auras - Fish Caught"] = {
1271139,
},
["Ermächtigter Augenstrahl"] = {
1271144,
},
["Spindelkappe"] = {
1271154,
1271156,
1271407,
1281351,
1285013,
},
["Dornenfeld"] = {
1271158,
1271159,
1271160,
1271161,
1271307,
1271309,
},
["Königliche Woge"] = {
1271168,
},
["Leerenbetäubung"] = {
1271169,
},
["Verdunkeltes Auftauchen"] = {
1271172,
1271202,
1271208,
},
["Erscheinen des leerenverschmolzenen Wüters"] = {
1271184,
},
["Leerenverschmolzener Wüter"] = {
1271189,
},
["Gabe der Wasseraszendenten"] = {
1271192,
},
["Leerenverschlinger"] = {
1271193,
1271194,
1271197,
},
["Verjüngendes Blut"] = {
1271198,
},
["[DNT] Chasing Kill Thief"] = {
1271203,
1271204,
},
["Isolierendes Kreischen"] = {
1271209,
1271210,
},
["Ewige Leerenliedkette"] = {
1271211,
},
["[DNT] Create Hawkstrider"] = {
1271212,
},
["Runden cenarischen Teppich sammeln"] = {
1271214,
},
["Ensemble: Todesritterrüstung des galaktischen Gladiators"] = {
1271215,
},
["Ensemble: Dämonenjägerrüstung des galaktischen Gladiators"] = {
1271216,
},
["Ensemble: Druidenrüstung des galaktischen Gladiators"] = {
1271217,
},
["Ensemble: Ruferrüstung des galaktischen Gladiators"] = {
1271218,
},
["Ensemble: Jägerrüstung des galaktischen Gladiators"] = {
1271220,
},
["Heimsteinfußmatte sammeln"] = {
1271224,
},
["Ensemble: Magierrüstung des galaktischen Gladiators"] = {
1271227,
},
["Ensemble: Mönchrüstung des galaktischen Gladiators"] = {
1271230,
},
["Defekter Energiegenerator"] = {
1271231,
},
["Ensemble: Paladinrüstung des galaktischen Gladiators"] = {
1271232,
},
["Ensemble: Priesterrüstung des galaktischen Gladiators"] = {
1271235,
},
["Fehlerhaftes Schildmodul"] = {
1271237,
},
["[DNT] Ping Combat Leona"] = {
1271238,
},
["Ensemble: Schurkenrüstung des galaktischen Gladiators"] = {
1271239,
},
["Defekte Reparatureinheit"] = {
1271240,
},
["Ensemble: Schamanenrüstung des galaktischen Gladiators"] = {
1271241,
},
["Erfolg beginnen"] = {
1271242,
},
["Ensemble: Hexenmeisterrüstung des galaktischen Gladiators"] = {
1271243,
},
["Ensemble: Kriegerrüstung des galaktischen Gladiators"] = {
1271244,
},
["Arsenal: Waffen des galaktischen Gladiators"] = {
1271245,
},
["Ensemble: Todesritterrüstung des galaktischen Elitegladiators"] = {
1271246,
},
["Ensemble: Dämonenjägerrüstung des galaktischen Elitegladiators"] = {
1271247,
},
["Ensemble: Druidenrüstung des galaktischen Elitegladiators"] = {
1271248,
},
["Ensemble: Ruferrüstung des galaktischen Elitegladiators"] = {
1271249,
},
["Ensemble: Jägerrüstung des galaktischen Elitegladiators"] = {
1271250,
},
["Ensemble: Magierrüstung des galaktischen Elitegladiators"] = {
1271251,
},
["Ensemble: Mönchsrüstung des galaktischen Elitegladiators"] = {
1271252,
},
["Ensemble: Paladinrüstung des galaktischen Elitegladiators"] = {
1271253,
},
["Ensemble: Priesterrüstung des galaktischen Elitegladiators"] = {
1271254,
},
["Ensemble: Schurkenrüstung des galaktischen Elitegladiators"] = {
1271255,
},
["Ensemble: Schamanenrüstung des galaktischen Elitegladiators"] = {
1271256,
},
["Ensemble: Hexenmeisterrüstung des galaktischen Elitegladiators"] = {
1271257,
},
["Ensemble: Kriegerrüstung des galaktischen Elitegladiators"] = {
1271258,
},
["Arsenal: Waffen des galaktischen Elitegladiators"] = {
1271259,
},
["Mächtiger Rückstoß"] = {
1271260,
},
["Halbschattenschwelle"] = {
1271261,
},
["[DNT] Teleport to Facing"] = {
1271263,
},
["Schnellverwandlung: Schaf"] = {
1271265,
},
["Frage stellen verzögert"] = {
1271267,
},
["Uralten Kasten der Kaldorei sammeln"] = {
1271268,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food01.m2"] = {
1271269,
},
["Ladenschild des Mitternachtsbergarbeiters sammeln"] = {
1271270,
},
["Ladenschild des Mitternachtskürschners sammeln"] = {
1271271,
},
["Ladenschild des Mitternachtsschneiders sammeln"] = {
1271272,
},
["Schließkassette der Amani sammeln"] = {
1271273,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food02.m2"] = {
1271274,
},
["Voldy"] = {
1271988,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food03.m2"] = {
1271275,
},
["Aufschnittplatte aus Harandar sammeln"] = {
1271276,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WoodenSpike01.m2"] = {
1271278,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WoodenSpike02.m2"] = {
1271279,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd04.m2"] = {
1271281,
},
["Hungrige Suche"] = {
1271283,
1291444,
1291458,
},
["Reaktion: Priester"] = {
1271284,
},
["Generic  Response"] = {
1271285,
},
["Reaktion: Hexenmeister + Dämonenjäger"] = {
1271287,
},
["Erbstücke von Atal'Aman"] = {
1271291,
},
["[DNT] Unlearn"] = {
1271292,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ EmoteEat (Hufton)"] = {
1271293,
},
["Reaktion: Paladin"] = {
1271295,
},
["Reaktion: Rufer"] = {
1271296,
},
["Ritualgemisch"] = {
1271298,
1271300,
1271302,
},
["Wasserrufen"] = {
1271303,
},
["Einberufung"] = {
1271304,
},
["Im Mondlicht baden"] = {
1271305,
},
["Zurücktreten"] = {
1271306,
1271990,
},
["Strahl zum Portal 2"] = {
1271310,
},
["Beam to Portal 3 [DNT]"] = {
1271311,
},
["Beam to Portal 4 [DNT]"] = {
1271313,
},
["Eternus' Gabe: Beschützer"] = {
1271318,
},
["Urzeitliches Blutbad"] = {
1271323,
1271326,
1271329,
1271331,
1271332,
1271340,
1271353,
1271359,
1271361,
1271362,
1271391,
1271397,
},
["Eternus' Gabe: Schlächter"] = {
1271324,
},
["Eternus' Gabe: Retter"] = {
1271325,
},
["[Do Not Translate ] Play Scene"] = {
1271333,
},
["Gesegnetes Phönixei sammeln"] = {
1271354,
},
["Leerenmal"] = {
1271355,
},
["[DNT] Wood Witch Cosmetic Channel"] = {
1271367,
},
["Force Hover and Loc Facing [DNT]"] = {
1271369,
},
["Fürbitte verfügbar"] = {
1271374,
},
["Meisterwerk: Bollwerk"] = {
1271383,
},
["Kampfwiederbelebung-Hervorhebung"] = {
1271390,
1271400,
},
["[DNT] Dissolve Out Slow"] = {
1271392,
},
["Kampfwiederbelebung - Hervorhebung"] = {
1271398,
},
["[DNT] Channel: Arcane Beam to Target"] = {
1271401,
1286900,
},
["Strahl der Hoffnung"] = {
1271402,
},
["[DNT] Arcantina Key"] = {
1271405,
},
["Arators Reise beginnen"] = {
1271406,
},
["Leerenhammer"] = {
1271409,
},
["[DNT] Tutorial Quest Complete"] = {
1271415,
},
["Überquellendes Leuchtfeuer"] = {
1271425,
},
["Verstärkter Rausch"] = {
1271431,
},
["Unlock Normal [DNT]"] = {
1271434,
},
["Meisterwerk: Waffe"] = {
1271436,
},
["[DNT] Kneel"] = {
1271437,
},
["Unlock Hard [DNT]"] = {
1271440,
},
["Unlock Nightmare [DNT]"] = {
1271442,
},
["Tutorial Personal Phase [DNT]"] = {
1271444,
},
["Conditioned Fighting Visual"] = {
1271448,
1271452,
1271462,
},
["Wache erdrosseln"] = {
1271449,
1303809,
},
["Unlock [DNT]"] = {
1271453,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Nullifier"] = {
1271455,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Arcane Ranger"] = {
1271456,
},
["12.0.5 Event - Prop Hunt - Achievements - Seeker - Team Gets All Hiders < 2min"] = {
1271459,
},
["[DNT] Alpha Only - Skip Abundance Tutorial"] = {
1271460,
},
["Hunt Table Controller [DNT]"] = {
1271464,
},
["Reflektion der Strahlen"] = {
1271466,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Unfound - 1.5 min"] = {
1271467,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Untagged - Last Hider [AWARD]"] = {
1271472,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Drop Found Without Tagged"] = {
1271473,
},
["[DNT] 12.0.5 Event - Prop Hunt - Achievements - Hider - One 1 minute without being tagged [AWARD]"] = {
1271475,
},
["12.0.5 Event - Prop Hunt - Achievements - Vendor - Buy Everything"] = {
1271476,
},
["Void Fog [DNT]"] = {
1271480,
},
["Schlachtplanungskarte der Schreckensnarbe sammeln"] = {
1271486,
},
["Festes Kissen der Haranir sammeln"] = {
1271488,
},
["Vornehmes Lederkissen der Haranir sammeln"] = {
1271489,
},
["Warme Decke der Haranir sammeln"] = {
1271490,
},
["Unheimlichen leuchtenden Risspilz sammeln"] = {
1271491,
},
["Collect [DNT] [AUTOGEN] 12ESW_Main_Topiary_CubeYellow_B02.m2"] = {
1271492,
},
["Vorratsglas der Sin'dorei sammeln"] = {
1271493,
},
["Holzblockhocker sammeln"] = {
1271494,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Crafting_ToolRack01.m2"] = {
1271495,
},
["Bratspieß des Tieftauchers sammeln"] = {
1271496,
},
["Waldhängematte aus Zul'Aman sammeln"] = {
1271497,
},
["Galaktische leerenvernarbte Barrikade sammeln"] = {
1271498,
},
["Dreistufiges Regal aus Zul'Aman sammeln"] = {
1271499,
},
["Trophäenrahmen der Amani sammeln"] = {
1271500,
},
["Wand-Tiertrophäe der Amani sammeln"] = {
1271501,
},
["Waffenständer aus Zul'Aman sammeln"] = {
1271502,
},
["Blühenden Schmelzofen sammeln"] = {
1271503,
},
["On'ohias Ruf sammeln"] = {
1271504,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Bow01.m2"] = {
1271505,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Quiver01.m2"] = {
1271506,
},
["Klagenden Pfeil der Haranir sammeln"] = {
1271507,
},
["Collect [DNT] [AUTOGEN] 12ESW_main_tree_cypressRed_a02.m2"] = {
1271508,
},
["Vergoldeten Wachenmast sammeln"] = {
1271509,
},
["Geweihte Flammenlaterne sammeln"] = {
1271510,
},
["Kernbelastung"] = {
1271511,
},
["Lichtblütenmooshügel sammeln"] = {
1271512,
},
["Vogelfutterspender der Rutaani sammeln"] = {
1271515,
},
["Vogelbad der Rutaani sammeln"] = {
1271516,
},
["Vogelsitzstange der Rutaani sammeln"] = {
1271517,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome_Bloodknight01_Open.m2"] = {
1271518,
},
["Ritualtotem der Amani sammeln"] = {
1271519,
},
["Tyrannisch"] = {
1271524,
},
["Xal'ataths List"] = {
1271525,
},
["TEST - Underwater Walking"] = {
1271536,
},
["Räucherwerk verbrennen"] = {
1271538,
1271548,
},
["AI Brain - TwilightsBlade - Spell Visual: ChannelCastOmniUp (Hufton)"] = {
1271539,
},
["Stück für Stück"] = {
1271540,
},
["Atemanzeige – 5%"] = {
1271541,
1271542,
1271544,
},
["Schützendes Räucherwerk"] = {
1271545,
},
["[DNT] 12.0 Dungeon - Voidscar Arena - Sound Squisher"] = {
1271546,
},
["Teufelsfalke der Spitzen"] = {
1271549,
},
["20 Energy on Melee Hit [DNT]"] = {
1271550,
1271551,
},
["Schallender Stoß"] = {
1271553,
},
["Durotardach der Pfotenfreunde-Hundehütte sammeln"] = {
1271555,
},
["Immersangdach der Pfotenfreunde-Hundehütte sammeln"] = {
1271556,
},
["Laubschattentaldach der Pfotenfreunde-Hundehütte sammeln"] = {
1271558,
},
["Robuste mobile Eiskiste sammeln"] = {
1271559,
},
["Große verkorkte Flasche flüssiger Geheimnisse sammeln"] = {
1271560,
},
["Kleine verkorkte Flasche flüssiger Geheimnisse sammeln"] = {
1271561,
},
["Konserviertes Geschenk von Gilneas sammeln"] = {
1271562,
},
["Goldenen Käfig des Blauvogels sammeln"] = {
1271563,
},
["Spielset mit Rückwand und Korb sammeln"] = {
1271564,
},
["[DNT]Void Armor"] = {
1271568,
},
["[DNT] Vendors Visited - 04a"] = {
1271570,
},
["[DNT] Vendors Visited - 04b"] = {
1271571,
},
["[DNT] Vendors Visited - 04c"] = {
1271576,
},
["Destabilisierende Stöße"] = {
1271577,
1271579,
1284963,
},
["[DNT] Vendors Visited - Cover"] = {
1271578,
},
["Leerenverseuchte Leiche"] = {
1271583,
},
["[DNT] Ancient Tablet"] = {
1271584,
},
["[DNT] Vendor - Horde - Cover"] = {
1271588,
},
["[DNT] Vendor - Alliance - Cover"] = {
1271592,
},
["[DNT] Abandoned Telecope"] = {
1271596,
},
["[DNT]Just for Make Timeline good"] = {
1271598,
},
["[DNT] Ansurek Defeat Scene"] = {
1271599,
},
["Messerschinden"] = {
1271610,
},
["[DNT]Void"] = {
1271616,
1271627,
1271628,
1271629,
1271630,
1271631,
1271634,
},
["AI Brain - Generic - NPCs Interact: Set Partner Variable (Hufton)"] = {
1271621,
},
["[DNT] Tainted Page"] = {
1271622,
},
["[DNT] Shadowgraft Harness"] = {
1271625,
},
["AI Brain - Generic - NPCs Interact: Sparring (Hufton)"] = {
1271626,
},
["Phasenverlorene Anrichte"] = {
1271633,
},
["[DNT] Ribbon, Medium"] = {
1271651,
},
["Abschiedsverlangsamung"] = {
1271661,
1271662,
1271671,
1271692,
},
["Zorn der Sterne"] = {
1271663,
},
["Decimus' Pingkampagne"] = {
1271669,
1271752,
},
["Kriegsmodus überprüft"] = {
1271673,
1271675,
},
["Verrückte Rotkappe"] = {
1271680,
1287298,
},
["Getriebener Hunger"] = {
1271681,
},
["Und ab!"] = {
1271682,
},
["Schneeverwittert"] = {
1271683,
},
["Falkenschreiter beruhigen"] = {
1271685,
},
["Ermächtigter Blutsauger"] = {
1271689,
},
["Verstärkte Seele"] = {
1271694,
},
["Ungebundener Manawyrm"] = {
1271698,
},
["Cosmetic - Talk Set, Upper [DNT]"] = {
1271700,
1271701,
},
["12.0.5 Event - Prop Hunt - ADMIN"] = {
1271706,
},
["Notausgang"] = {
1271709,
1279785,
},
["Runen entziffern"] = {
1271713,
1271714,
},
["Esstisch der Amani sammeln"] = {
1271716,
},
["Hängende Kohlenpfanne der Amani sammeln"] = {
1271717,
},
["Fackel des Amaniwanderers sammeln"] = {
1271718,
},
["Ritualaltar der Amani sammeln"] = {
1271719,
},
["Räuchergefäß der Amani sammeln"] = {
1271720,
},
["Kriegstrommel der Amani sammeln"] = {
1271721,
},
["Kolossales Steinantlitz der Amani sammeln"] = {
1271722,
},
["Leerenlichtkohlenpfanne sammeln"] = {
1271723,
},
["Trainingsattrappe aus kosmischer Leere sammeln"] = {
1271724,
},
["Entropischer Speichel"] = {
1271725,
},
["Steuerkonsole der Domanaar sammeln"] = {
1271726,
},
["Beschwörungskristall aus kosmischer Leere sammeln"] = {
1271727,
},
["Kosmisches Fass sammeln"] = {
1271728,
},
["Kiste aus kosmischer Leere sammeln"] = {
1271730,
},
["Kosmische Leerentruhe sammeln"] = {
1271731,
},
["Gravitationskugel aus kosmischer Leere sammeln"] = {
1271732,
},
["Kugel aus kosmischer Leere sammeln"] = {
1271733,
},
["Kugel des galaktischen Kommandanten sammeln"] = {
1271734,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack12.M2"] = {
1271735,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Plate01.m2"] = {
1271736,
},
["Rune der Verankerung"] = {
1271737,
},
["Reflux"] = {
1271740,
},
["Peinblitz"] = {
1271741,
},
["Agonie verschlingen"] = {
1271745,
1271746,
},
["Entropischer Regen"] = {
1271747,
1271750,
1271751,
1271756,
1281952,
1281955,
1281957,
},
["Kosmischer Schwung"] = {
1271769,
},
["diver test"] = {
1271772,
},
["Schüssel mit Kohlenhydraten tragen"] = {
1271776,
1271780,
},
["Lüfte von Pa'ku"] = {
1271778,
},
["[DNT] Port to Dornogal"] = {
1271779,
},
["Lackierte Kun-Lai-Rikscha sammeln"] = {
1271782,
},
["Geschnitzten Götzen von Akil'zon, Loa des Sieges sammeln"] = {
1271784,
},
["Verziertes kosmisches Banner sammeln"] = {
1271785,
},
["Elegante Elfenbadewanne sammeln"] = {
1271786,
},
["Leere elegante Elfenbadewanne sammeln"] = {
1271787,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sofa_Medium01.m2"] = {
1271791,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_TableLight02.M2"] = {
1271792,
},
["Aufgestiegener Zorn"] = {
1271799,
},
["Seuche der Erschöpfung"] = {
1271800,
1272126,
1272127,
},
["Play RTC: CH 5 Q04 Zul'jarra Is Healed (LQM)"] = {
1271801,
},
["Seuche der Sprachen"] = {
1271802,
1272122,
1272123,
},
["Leerenverrückter Krabbler"] = {
1271804,
},
["[DNT] Break Stun"] = {
1271805,
},
["Goldene Pandarensichtblende sammeln"] = {
1271810,
},
["[DNT] Phase-Lost Furniture Pickup Ping"] = {
1271811,
},
["[DNT] Housing - Tutorial - 05 - Accept"] = {
1271812,
},
["[DNT] Housing - Tutorial - 05 - Complete"] = {
1271813,
},
["AI Brain - Generic - NPCs Interact: Sparring TEST (Hufton)"] = {
1271815,
},
["Licht in der Dunkelheit"] = {
1271817,
1271896,
1271934,
},
["Schlächteranhöhe"] = {
1271821,
1271822,
},
["Set Partner Var TEST (Hufton)"] = {
1271837,
},
["Vertiefte Wunden"] = {
1271839,
},
["Razeshi C."] = {
1271843,
},
["Ruhespore des Mykomanten"] = {
1271852,
1286908,
1286909,
1286989,
1286990,
1286991,
1286993,
1299014,
},
["AI Brain - Generic - NPCs Interact - Sparring: One-handed (Hufton)"] = {
1271869,
},
["[DNT] Generic Smoke Screen Aura"] = {
1271872,
},
["[DNT] Port to Silvermoon"] = {
1271884,
},
["Necromancy - Transform Invisible, Uninteractable on Periodic Trigger (JBO)"] = {
1271885,
1287867,
},
["[DNT] Skip Last Housing Tutorial"] = {
1271886,
1282156,
},
["[DNT] [UNUSED]"] = {
1271888,
},
["[DNT] Teleport to Sunken Temple"] = {
1271889,
},
["[DNT] Bench Delay 3 seconds"] = {
1271890,
},
["[DNT] Phase-Lost Furniture Drop-off Ping"] = {
1271899,
},
["Zapmeister Betrachtungsgerät 3000 sammeln"] = {
1271900,
},
["[DNT] Wrong Object Warning"] = {
1271902,
},
["Himmelszorn - Hervorhebung"] = {
1271904,
},
["[DNT] Housing - Tutorials - Push Back to Adventure"] = {
1271905,
},
["[DNT] Remove Object Aura"] = {
1271906,
},
["Arkane-Intelligenz-Hervorhebung"] = {
1271907,
},
["Schlachtruf-Hervorhebung"] = {
1271909,
},
["Mal der Wildnis-Hervorhebung"] = {
1271910,
},
["Machtwort: Seelenstärke - Hervorhebung"] = {
1271911,
},
["Segen der Bronzenen-Hervorhebung"] = {
1271912,
},
["Cleanup After Cutscene SFO [DNT]"] = {
1271916,
},
["Geweihte Berührung"] = {
1271918,
1271945,
},
["[DNT] Turn-in Trigger: Cradenza"] = {
1271922,
},
["New Warrior Talent [NYI]"] = {
1271924,
},
["Fußmatte von schlichter Eleganz sammeln"] = {
1271935,
},
["Einfach verzierte Vase mit Blumen sammeln"] = {
1271936,
},
["Speerwerfer"] = {
1271948,
1277104,
1277108,
},
["Opferungsschild"] = {
1271958,
1273829,
},
["Stützpunkt errichten"] = {
1271965,
},
["Dotterspeien"] = {
1271966,
1271968,
1271969,
},
["Vernichtender Sieg"] = {
1271970,
1271973,
},
["Dominating Victory [DNT]"] = {
1271971,
},
["[DNT] Visibility"] = {
1271977,
1271979,
},
["Tiefenhändler beschwören"] = {
1271978,
1271983,
1271984,
},
["Sprung des Champions"] = {
1271985,
},
["Schlächteranhöhe Ausgang - Kriegsmodus-Prompt entfernen"] = {
1271989,
1278112,
},
["Phasenverlorenes Kissen"] = {
1271991,
},
["Phaseverlorene Käseplatte"] = {
1271992,
},
["Phasenverlorener Gartenflamingo"] = {
1271993,
},
["Phasenverlorener handgefertigter Stuhl"] = {
1271994,
},
["Phasenverlorener Kochtopf"] = {
1271995,
},
["Phasenverlorener Kronleuchter"] = {
1271996,
},
["Phasenverlorene Tagebücher"] = {
1271997,
},
["Phasenverlorener Gatte"] = {
1271998,
},
["[DNT] Turn-in Trigger: Pillow"] = {
1271999,
},
["Ungebundene Objekte rückbinden"] = {
1272000,
},
["[DNT] Found Object Advert: Credenza"] = {
1272002,
},
["[DNT] Found Object Advert: Pillow"] = {
1272019,
},
["[DNT] Turn-in Trigger: Cheese Platter"] = {
1272022,
},
["[DNT] Turn-in Trigger: Lawn Flamingo"] = {
1272023,
},
["[DNT] Turn-in Trigger: Chair"] = {
1272024,
},
["[DNT] Turn-in Trigger: Cookpot"] = {
1272025,
},
["[DNT] Turn-in Trigger: Candelabra"] = {
1272026,
},
["[DNT] Turn-in Trigger: Books"] = {
1272027,
},
["[DNT] Turn-in Trigger: Husband"] = {
1272028,
},
["[DNT] Found Object Advert: Cheese Platter"] = {
1272029,
},
["[DNT] Found Object Advert: Lawn Flamingo"] = {
1272030,
},
["[DNT] Found Object Advert: Chair"] = {
1272031,
},
["[DNT] Found Object Advert: Cookpot"] = {
1272032,
},
["[DNT] Found Object Advert: Candelabra"] = {
1272033,
},
["[DNT] Found Object Advert: Books"] = {
1272034,
},
["[DNT] Found Object Advert: Husband"] = {
1272035,
},
["Astrale Rohre"] = {
1272036,
},
["Astraltechnologie"] = {
1272037,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Worgen_Bench_02.M2"] = {
1272039,
},
["Donnertotembriefkasten sammeln"] = {
1272040,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Nightelf_Chair03.M2"] = {
1272041,
},
["Himmelsgewebten Wandteppich der Amani sammeln"] = {
1272042,
},
["Grünberankten Wandteppich der Amani sammeln"] = {
1272043,
},
["Erdfarbenen Wandteppich der Amani sammeln"] = {
1272044,
},
["Leerenelfenfackel sammeln"] = {
1272045,
},
["Lagerfeuer aus kosmischer Leere sammeln"] = {
1272046,
},
["Blauen Wandteppich der Amani sammeln"] = {
1272047,
},
["Grünen Wandteppich der Amani sammeln"] = {
1272048,
},
["Braunen Wandteppich der Amani sammeln"] = {
1272049,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Tendril_Top_B01.m2"] = {
1272050,
},
["Collect [DNT] [AUTOGEN] 12VDL_Main_Plant_JellyPod_B02.m2"] = {
1272051,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Plant_GlowShrub_A03.m2"] = {
1272052,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Plant_VoidFingers_B01.m2"] = {
1272053,
},
["Leerengebundene Gefängniszelle sammeln"] = {
1272054,
},
["Chaotischen Leerenschlund sammeln"] = {
1272055,
},
["Offene Vorratstruhe der Domanaar sammeln"] = {
1272056,
},
["Bebänderte Vorratstruhe der Domanaar sammeln"] = {
1272057,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_BearTotem_Ice01.m2"] = {
1272058,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_ElementalFloatingRocks01.m2"] = {
1272059,
},
["Folterkristall des Imperators sammeln"] = {
1272060,
},
["Ei des voltaischen Trigore sammeln"] = {
1272061,
},
["Ritualmotor der Verschlingenden Schar sammeln"] = {
1272063,
},
["Klinge des Verräters"] = {
1272065,
1272080,
1273800,
},
["12.0 Z3 - Legends - Relic 07 - Course Client Scene - Delayed Boss Whisper to Mount Up [DNT]"] = {
1272070,
},
["Robuste Leerenelfenbarrikade sammeln"] = {
1272087,
},
["Leerenelfenfass sammeln"] = {
1272088,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Base01.m2"] = {
1272089,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Bomb01.m2"] = {
1272090,
},
["Tiegel der unsteten Energien"] = {
1272091,
},
["Fell des Wächters"] = {
1272094,
1272097,
},
["Donnernde Geschwindigkeit"] = {
1272101,
},
["[DNT] Twilight Cultist Garb"] = {
1272103,
},
["Clevere Verkleidung"] = {
1272108,
1273896,
},
["[DNT] Scale for Void Assaults"] = {
1272111,
},
["Curse Surge 05 - Scenario Aura"] = {
1272121,
},
["Lähmender Dolch"] = {
1272125,
},
["Lähmende Mixtur"] = {
1272132,
1272142,
1272146,
},
["Play RTC: CH 5 Q07 Epilogue (LQM)"] = {
1272134,
},
["[DNT] Remove Item - Complete"] = {
1272144,
},
["[DNT] Cancel Aura - Complete"] = {
1272145,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Copy Prop"] = {
1272147,
},
["Gabe der Geschwindigkeit"] = {
1272148,
1279743,
1279747,
1279752,
},
["Klingenwerk"] = {
1272153,
},
["Urtümliche Woge"] = {
1272154,
},
["Kerze löschen"] = {
1272157,
},
["Täschchen mit Leerenlichtmergel des Tiefenforschers"] = {
1272164,
},
["Glutschwingenjungtier"] = {
1272165,
},
["Universale Energie"] = {
1272175,
},
["Schieferbank der Amani sammeln"] = {
1272177,
},
["Galaktische Siegesflagge"] = {
1272178,
},
["Exzentromagischer Impuls - Nicht erworben"] = {
1272179,
},
["Attrappe erschaffen - Nicht erworben"] = {
1272180,
},
["Attrappe verzaubern - Nicht erworben"] = {
1272181,
},
["Leerenelfenwaffenständer sammeln"] = {
1272186,
},
["Offene robuste Leerenelfentruhe sammeln"] = {
1272187,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Storage_Crate04.m2"] = {
1272190,
},
["Säckchen des kosmischen Reisenden sammeln"] = {
1272191,
},
["Turmzelt der Ren'dorei sammeln"] = {
1272192,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Structure_Tent02.m2"] = {
1272193,
},
["Partielle Verkleidung eines Zwielichtklingenkultisten"] = {
1272225,
1272226,
},
["Verkleidung fertigstellen"] = {
1272227,
},
["Gugel nehmen"] = {
1272228,
},
["[DNT] Remove From Untethered Space (Targeted)"] = {
1272249,
},
["[DNT] Remove House Hunting Time Out Auras"] = {
1272251,
},
["[DNT] One Time Gift of Gold"] = {
1272256,
},
["Sengende Infusion"] = {
1272260,
},
["[DNT] Clear Auras - Complete"] = {
1272264,
},
["Zerfleischende Klauen"] = {
1272265,
},
["Ausreißer halten"] = {
1272267,
1280563,
},
["Entpeinigung"] = {
1272269,
1272270,
1272272,
1272297,
},
["Umbralumhang"] = {
1272271,
1272582,
},
["PH: Prop Hunt - Battlefield - 20 players (4v4)"] = {
1272276,
},
["[DNT] Spawn Stolen Red Present - Tutorial Version"] = {
1272278,
},
["Ausreißer zurückgeben"] = {
1272279,
},
["[DNT] Bonfire Used"] = {
1272281,
},
["[DNT] Present - Player Returning - Tutorial Interact"] = {
1272282,
},
["[DNT] Present - Present Stealer - Visual - Tutorial"] = {
1272286,
},
["[DNT] Present - Shader - Tutorial"] = {
1272288,
},
["Zerkaut"] = {
1272290,
},
["(DNT) Dungeons"] = {
1272292,
},
["(DNT) Raid"] = {
1272293,
},
["(DNT) World Boss"] = {
1272294,
},
["Lichtgesegneter Schild"] = {
1272298,
},
["Segen der Kraft"] = {
1272300,
1272321,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 01 Jump Charge Dest Extended [DNT]"] = {
1272302,
},
["[DNT] Titanic Failsafe Scene"] = {
1272304,
},
["Kosmisches Ritual"] = {
1272307,
},
["Energieerhaltung"] = {
1272308,
},
["[DNT] Local Vehicle - Carrying on Back (Cradenza)"] = {
1272309,
},
["Nekrotisches Schweben"] = {
1272314,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 02 Splash Visual [DNT]"] = {
1272316,
},
["Zwielichtnekromantie"] = {
1272319,
},
["Konzentrierter Ausbruch"] = {
1272320,
},
["AI Brain - Generic - Spell Visual: Sleep, 2 min"] = {
1272323,
},
["Urzeitlicher Schaum"] = {
1272325,
1272344,
1280096,
},
["Entfaltetes Potenzial"] = {
1272326,
},
["Gebrochener Eid"] = {
1272327,
1272338,
1272355,
1272365,
1272382,
1272430,
1272431,
1272434,
1272779,
1272789,
},
["test (hufton)"] = {
1272330,
},
["Stellarvortex"] = {
1272337,
1272450,
1272603,
1275778,
1275780,
1279703,
1279706,
},
["12.0.5 Event - Prop Hunt - Achievements - Seeker - Team Gets All Hiders < 2min | Timer - 02:02"] = {
1272341,
},
["Poison Missile - Cosmetic"] = {
1272345,
1273400,
},
["[DNT] Cancel Convo and SAW In Progress Aura"] = {
1272348,
1272360,
},
["Segen des Eifers"] = {
1272350,
1272353,
1272388,
},
["Segen von Ori'kassi"] = {
1272351,
},
["Worte des Weisen"] = {
1272352,
},
["Großen quadratischen Raum hinzufügen"] = {
1272357,
},
["Einsicht des Propheten"] = {
1272359,
},
["[DNT] Run \"Time to Go Home\" after delay"] = {
1272361,
},
["[DNT] Time to Go Home"] = {
1272362,
},
["Entfaltende Vision"] = {
1272363,
},
["Blinder Fokus"] = {
1272364,
},
["Tor der Kanalisation von Dalaran sammeln"] = {
1272373,
},
["Aufgerollten Skarabäusteppich sammeln"] = {
1272374,
},
["Ringbanner des Aspiranten sammeln"] = {
1272375,
},
["Wandregal aus Valdrakken sammeln"] = {
1272377,
},
["Eifernder Geist"] = {
1272380,
1272423,
1272425,
1276243,
1276476,
1276713,
1276719,
},
["Stellarkrümmung"] = {
1272384,
1272458,
1279704,
1279705,
},
["Curse Surge 04 - Scenario Aura"] = {
1272385,
},
["Kuscheligen meergrünen Grrgle sammeln"] = {
1272391,
},
["Kuscheligen braunen Grrgle sammeln"] = {
1272392,
},
["Kuscheligen flachsgelben Grrgle sammeln"] = {
1272393,
},
["Kuscheligen blutroten Grrgle sammeln"] = {
1272394,
},
["Kuscheligen quietschpinken Grrgle sammeln"] = {
1272396,
},
["Kuscheligen violetten Grrgle sammeln"] = {
1272397,
},
["Kuscheligen olivgrünen Grrgle sammeln"] = {
1272398,
},
["Kuscheligen pflaumenfarbenen Grrgle sammeln"] = {
1272399,
},
["Kuscheligen mandarinenorangen Grrgle sammeln"] = {
1272400,
},
["Kuscheligen saphirblauen Grrgle sammeln"] = {
1272401,
},
["Kuscheligen kleegrünen Grrgle sammeln"] = {
1272402,
},
["Kuscheligen pfirsichfarbenen Grrgle sammeln"] = {
1272403,
},
["Fenster des üppigen Gartens sammeln"] = {
1272404,
},
["Schockdreizack"] = {
1272408,
1280255,
1280256,
1280257,
1280263,
1280285,
},
["Der Leere geweiht"] = {
1272410,
},
["[DNT] Local Vehicle - Carrying on Back (Husband)"] = {
1272414,
},
["Sonnenfeuerspirale"] = {
1272415,
},
["Ein Blick in den Abgrund"] = {
1272416,
},
["Leerenrausch"] = {
1272422,
1272778,
},
["Avatar der Vergeltung"] = {
1272426,
},
["Avatar des Zorns"] = {
1272427,
},
["Avatar des Schutzes"] = {
1272428,
},
["Erzbrocken"] = {
1272429,
1272433,
1275965,
1275967,
},
["Seelengeschmiedete Klingen"] = {
1272432,
},
["Salze vorbereiten"] = {
1272438,
1273026,
},
["[DNT] Kill Credit: Helped Retrieve Objects"] = {
1272442,
},
["Selbst festwurzeln & unsichtbar werden (dauerhaft)"] = {
1272445,
},
["Chitransfer"] = {
1272452,
1272454,
},
["Instabiler Instinkt"] = {
1272453,
1272462,
},
["Ultradonkürass"] = {
1272460,
},
["Interdimensionales Paketsignal"] = {
1272463,
},
["Zusätzlicher Tritt"] = {
1272464,
},
["Geist der Heilerin"] = {
1272471,
},
["Heiliger Avatar"] = {
1272478,
1272489,
},
["Kosmischer Glockenschlag"] = {
1272479,
},
["Kosmische Glocke"] = {
1272482,
},
["Glasierte Phiole der Sin'dorei sammeln"] = {
1272499,
},
["Fackel des Schattenrats sammeln"] = {
1272500,
},
["Größenveränderbares Allzweckzahnrad sammeln"] = {
1272501,
},
["Hausverteidigungsgerät sammeln"] = {
1272502,
},
["Würgetangbeutel sammeln"] = {
1272504,
},
["Sonnenleuchte von Dalaran sammeln"] = {
1272505,
},
["Spaßbrumms spaßige Zugwand sammeln"] = {
1272506,
},
["Gilnearischen Ersatzsattel sammeln"] = {
1272507,
},
["Banner \"Herz des Waldes\" sammeln"] = {
1272509,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_PA_innBench_01.M2"] = {
1272510,
},
["Flammenwiege aus Zul'Aman sammeln"] = {
1272511,
},
["Verhexte Grabeskohlenpfanne sammeln"] = {
1272512,
},
["Verhexungsschutz der Amani sammeln"] = {
1272513,
},
["Angelkanu der Amani sammeln"] = {
1272514,
},
["Abgenutztes Amaniruder sammeln"] = {
1272515,
},
["Leerenelfendeckenrolle sammeln"] = {
1272516,
},
["Verheißungsvollen Kuriositätenschaukasten sammeln"] = {
1272517,
},
["Verheißungsvollen Schreibtisch des Tintenmeisters sammeln"] = {
1272518,
},
["Verheißungsvollen Baum des Glücks sammeln"] = {
1272519,
},
["Verheißungsvolle Goldkarpfenlaterne sammeln"] = {
1272520,
},
["Verheißungsvollen Kaiserlöwen sammeln"] = {
1272521,
},
["Kriecherspritzer"] = {
1272527,
1272598,
1273159,
},
["Spawn Orb [DNT]"] = {
1272537,
},
["Wandregal aus Valdrakken"] = {
1272572,
},
["[DNT] Destroy Summoning Pylon Cosmetic"] = {
1272573,
},
["[DNT] Ping Reinforcements"] = {
1272574,
},
["Banner \"Herz des Waldes"] = {
1272575,
},
["Brann-O-Vision 3000"] = {
1272576,
},
["Ringbanner des Aspiranten"] = {
1272578,
},
["Umbralschleier"] = {
1272579,
},
["Gilnearischer Ersatzsattel"] = {
1272580,
},
["Dunkel und Stürmisch"] = {
1272583,
},
["Aufgerollter Skarabäusteppich"] = {
1272588,
},
["[dnt] Q03 - salt ai cast trigger"] = {
1272589,
},
["Seherstürme"] = {
1272590,
1272592,
1280911,
1280912,
},
["Heilige Inbrunst"] = {
1272609,
1272666,
},
["[DNT] Gossip Cooldown Aura"] = {
1272610,
},
["[dnt] 12.0 Z1 - Q03 - Extra Action Button Aura (DAS)"] = {
1272612,
},
["Sonnenleuchte von Dalaran"] = {
1272614,
},
["Transmogrifikationsset entfernen"] = {
1272615,
1283375,
},
["Pein kanalisieren"] = {
1272616,
},
["Flieger schieben"] = {
1272650,
1291123,
},
["Rissmiasma"] = {
1272653,
},
["[DNT] Detect Invis - Quest Zone-Specific 1"] = {
1272661,
},
["Tor der Kanalisation von Dalaran"] = {
1272662,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Untagged - Full Round [MARKER]"] = {
1272663,
},
["Spaßbrumms spaßige Zugwand"] = {
1272676,
},
["Waffe des Windes"] = {
1272678,
},
["Wassersog"] = {
1272679,
},
["Dungeon: Windläuferturm"] = {
1272680,
},
["Kriechereinschlag"] = {
1272683,
},
["Kämpferische Agilität"] = {
1272685,
},
["Hausverteidigungsgerät"] = {
1272688,
},
["Astalors Peinproduzierer"] = {
1272690,
1272693,
1272720,
},
["Umbralsicht"] = {
1272691,
},
["[DNT] Umbral Sight - Distract"] = {
1272692,
},
["Zenitstampfen"] = {
1272694,
1272696,
1291484,
},
["FX Testing - Enchant Visual [DNT]"] = {
1272695,
},
["Produzierte Pein"] = {
1272698,
},
["Geist des Rächers"] = {
1272699,
},
["Geist der Verteidigerin"] = {
1272700,
},
["[DNT] Misplaced Unit Despawn Timer (30 sec)"] = {
1272706,
},
["Größenveränderbares Allzweckzahnrad"] = {
1272707,
},
["Channel: Shadow Necromancy Ball (With Pool) [DNT]"] = {
1272709,
},
["Glasierte Phiole der Sin'dorei"] = {
1272712,
},
["Channel: Void Necro Hands [DNT]"] = {
1272714,
},
["Würgetangbeutel"] = {
1272715,
},
["Versteckte Gegner enthüllen"] = {
1272717,
},
["Dungeon: Mördergasse"] = {
1272718,
},
["Teach Taxi Nodes - Founders Point - (POC)"] = {
1272721,
1272943,
1272944,
},
["Fackel des Schattenrats"] = {
1272723,
},
["Teach Taxi Nodes - Razorwind Shores - (POC)"] = {
1272724,
},
["Dungeon: Terrasse der Magister"] = {
1272725,
},
["Dungeon: Maisarakavernen"] = {
1272727,
},
["Teach Taxi Nodes - Both Neighborhoods - (POC)"] = {
1272728,
},
["Dungeon: Nalorakks Bau"] = {
1272730,
},
["Dungeon: Das blendende Tal"] = {
1272731,
},
["[DNT] Launch Threshold Breadcrumb"] = {
1272732,
},
["[DNT] To Launch or Not to Launch Breadcrumb"] = {
1272733,
},
["Dungeon: Arena der Leerennarbe"] = {
1272734,
},
["Dungeon: Nexuspunkt Xenas"] = {
1272735,
},
["Aura der Behausungsreparatur"] = {
1272741,
},
["<DNT> Quest Credit"] = {
1272751,
1272752,
1272835,
1272839,
},
["Zauberschutz des Lichts"] = {
1272756,
1272769,
},
["(DNT) Battlegrounds"] = {
1272757,
},
["[DNT] On Your Plot"] = {
1272762,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Unfound - 1.5 min | Timer - 01:30"] = {
1272764,
},
["Wall 4 Trigger"] = {
1272768,
},
["Einzelne Hiebe"] = {
1272770,
},
["Wall 1 Trigger"] = {
1272774,
},
["Zwielichtsucher"] = {
1272775,
},
["Beschwören 101"] = {
1272780,
1273875,
},
["Tigerzahn"] = {
1272781,
},
["Giftiger Aufstieg"] = {
1272782,
1272784,
1291397,
1291404,
1307764,
1308122,
1308123,
},
["[DNT] AoE Un-Phase"] = {
1272783,
},
["Prüfungen des Florafaunjägers"] = {
1272785,
},
["[dnt] Anguish Channeling / Precast"] = {
1272786,
},
["[DNT] Talking Head: ZA Scenario C1 S3"] = {
1272788,
},
["Aura farmen"] = {
1272792,
},
["[dnt] 12.0 Z1 - Prey Linear - Q03 - Periodic Anguish at Paladin"] = {
1272797,
},
["[DNT] Talking Head: ZA Scenario C2 S2"] = {
1272798,
},
["[DNT] Talking Head: ZA Scenario C3 S4"] = {
1272799,
},
["[dnt] Q03 Periodic Anguish Missiles Aura"] = {
1272802,
},
["Alchemistengemisch der Arakkoa sammeln"] = {
1272805,
},
["Alchemistenflasche der Arakkoa sammeln"] = {
1272806,
},
["[DNT] Talking Head: ZA Scenario C4 S2"] = {
1272807,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Druid_StoneRune01.M2"] = {
1272808,
},
["+1.000 Aura"] = {
1272811,
},
["Abyssaleruption"] = {
1272815,
1272820,
},
["Verbessertes Verschlingen"] = {
1272817,
},
["Infektiöser Krallenhieb"] = {
1272824,
},
["Versengter Geist"] = {
1272832,
},
["+10.000 Aura"] = {
1272833,
},
["Maximale Aura"] = {
1272834,
},
["-10.000 Aura"] = {
1272841,
},
["Umbraklinge"] = {
1272842,
},
["Tradition der Haranir"] = {
1272845,
},
["Alnverrückter Wutanfall"] = {
1272846,
},
["Beschwören 404"] = {
1272848,
1273856,
},
["Vorteil des Initiatoren"] = {
1272849,
1272850,
},
["Normal Prey Kill Cleanup [DNT]"] = {
1272851,
},
["Flacker"] = {
1272852,
},
["Kronsteiggreif"] = {
1272853,
},
["Medusa"] = {
1272858,
1302962,
},
["[dnt] Channel: Anguish Beam to Target"] = {
1272860,
},
["[DNT] Holding Arm Bone"] = {
1272865,
},
["Aura des Lichts"] = {
1272867,
},
["Dekorierten Untergrundtisch sammeln"] = {
1272869,
},
["Tauschhandelsstand von Loamm sammeln"] = {
1272870,
},
["Keramikschale von Loamm sammeln"] = {
1272871,
},
["Zaralekkerzen sammeln"] = {
1272872,
},
["Torbogen von Loamm sammeln"] = {
1272873,
},
["Klebrigen Niffenkrug sammeln"] = {
1272874,
},
["Zaralekschneckenwagen sammeln"] = {
1272875,
},
["Starkes Schnüffelräucherwerk sammeln"] = {
1272876,
},
["Undekorierten Untergrundtisch sammeln"] = {
1272877,
},
["Beräderten Topf von Loamm sammeln"] = {
1272878,
},
["Eimer des Flammenmeisters sammeln"] = {
1272879,
},
["[DNT] Destroy Summoning Pylon - Ping Bunny"] = {
1272898,
},
["[DNT] Niffen Loamm Wheelpot"] = {
1272901,
},
["Illusorische List"] = {
1272903,
1272933,
1272935,
1272972,
1273098,
},
["Leerewunde"] = {
1272936,
},
["[dnt] Dispel Magic Visuals"] = {
1272938,
},
["Tellurische Leyblüte"] = {
1272939,
1272942,
},
["[DNT] Niffen Loamm Wheelpot - Giant"] = {
1272940,
},
["[dnt] Summon Coalesced Anguish"] = {
1272945,
},
["Auge von Antenorian"] = {
1272946,
1272948,
1273005,
1273121,
},
["Entschlossenheit des Fischfreunds"] = {
1272951,
},
["[DNT] Approach Ping"] = {
1272952,
},
["[DNT] Offering Ping"] = {
1272953,
},
["[DNT] Coalesced Anguish summon missile"] = {
1272956,
1305722,
1305726,
1306751,
},
["Dämonenjäger der Leerenelfen"] = {
1272958,
},
["Curse Surge 02 - Scenario Aura"] = {
1272961,
},
["[DNT] Void Power - Update Stacks"] = {
1272969,
},
["Kosmische Tentakel"] = {
1272971,
},
["[DNT] Title"] = {
1272974,
1273016,
1273018,
1277737,
1277740,
},
["[DNT] Combat Phase Aura"] = {
1272983,
},
["Der Düsterweg - Sprechender Kopf, Thalyssra - Schritt 2"] = {
1272985,
},
["Der Düsterweg - Sprechender Kopf, Thalyssra - Schritt 3"] = {
1272986,
},
["Der Düsterweg - Sprechender Kopf, Thalyssra - Schritt 4"] = {
1272987,
},
["Präziser Killer"] = {
1272989,
},
["12.0.0 [BEH] Holy Bolt Volley - IGC"] = {
1272992,
},
["Frische Schleimmembran"] = {
1272996,
},
["Leerensturmproviant"] = {
1272997,
},
["Endspielgrundlagen"] = {
1272998,
},
["Runden Abendraum hinzufügen"] = {
1273003,
1276735,
},
["Toxinsperrfeuereinschlag"] = {
1273014,
},
["Schneller Exitus"] = {
1273017,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Full Win None Tagged [MARKER]"] = {
1273022,
},
["[dnt] Q06 - salt ai cast trigger"] = {
1273025,
},
["[DNT] Bones Cosmetic Aura"] = {
1273029,
},
["Markerschütterndes Kreischen"] = {
1273034,
},
["Massenkarambolage"] = {
1273035,
},
["Anderen Arm werfen"] = {
1273037,
1291601,
},
["\"Hol'da\"-Brettspiel sammeln"] = {
1273056,
},
["Heilige Verstärkung"] = {
1273058,
1273066,
},
["Alchemistenflasche der Arakkoa"] = {
1273064,
},
["Alchemistengemisch der Arakkoa"] = {
1273070,
},
["Massenhinrichtung"] = {
1273075,
},
["Portal zum Nethersturm"] = {
1273076,
},
["Portal nach Loamm"] = {
1273078,
},
["Mod Scale 90-110% + Illusion Cosmetic"] = {
1273079,
},
["[DNT] Blood Pool"] = {
1273080,
1277897,
},
["Astalor ergeben"] = {
1273088,
},
["[dnt] 12.0 Z1 - Q06 - Extra Action Button Aura (DAS)"] = {
1273090,
},
["Wasserdunstschild"] = {
1273091,
1273150,
},
["Summon T1 - Writhing Young"] = {
1273092,
1290825,
},
["Summon T2 - Writhing Young"] = {
1273095,
},
["Schwung des Kriegers des Lichts"] = {
1273099,
},
["<DNT> Egg Warning"] = {
1273100,
1273111,
},
["Complete Ingredients Task - Blessing Increase Cover Spell (ERW)"] = {
1273101,
},
["Glücksluchsmedaillon"] = {
1273106,
},
["Ensemble: Blutrote Gewänder des Höflings"] = {
1273109,
},
["[DNT] Event Complete - Push Loot"] = {
1273127,
},
["Kai"] = {
1273131,
},
["Deaktiviertes Translokationsportal des Konsortiums sammeln"] = {
1273136,
},
["Herzhafte Niffennahrung sammeln"] = {
1273137,
},
["Kohlenpfannensockel aus Zul'Aman sammeln"] = {
1273138,
},
["Collect [DNT] [AUTOGEN] 12DU_MaisaraHills_Ritual_EncounterAltar01.M2"] = {
1273139,
},
["Blessing Visual - Soul Missile [DNT]"] = {
1273142,
},
["Tödliche Einsicht"] = {
1273147,
1277131,
1277134,
1277136,
},
["(DNT) Arcantina 08 - Nisha and Cyrus"] = {
1273151,
},
["Pfad des fallenden Sterns"] = {
1273154,
},
["Raptorhieb!"] = {
1273155,
1275630,
},
["Requiem des Todes"] = {
1273158,
1273375,
1286915,
},
["Nekrotische Präsenz"] = {
1273161,
},
["[DNT] Shoot - Recoil"] = {
1273162,
},
["Überfluss!"] = {
1273164,
},
["Geißelsplitterermächtigung"] = {
1273298,
},
["[dnt] Q06 Periodic Anguish Missiles Aura"] = {
1273299,
},
["[dnt] 12.0 Z1 - Prey Linear - Q06 - Periodic Anguish at Player"] = {
1273300,
},
["Geschwindigkeit des Sieges"] = {
1273301,
},
["[dnt] Player Channels Onto Crystal with Astalor"] = {
1273307,
1273310,
},
["Von einem kalten Feuer gewärmt"] = {
1273308,
},
["[DNT] Name Override - Karybdos"] = {
1273309,
},
["[DNT] Name Override - Gorgarus"] = {
1273311,
},
["[DNT] Name Override - Carnidon"] = {
1273315,
},
["Ätherflamme"] = {
1273322,
},
["[DNT] Make Offering Boss Emote"] = {
1273325,
},
["Entspannender Fluss"] = {
1273337,
1286521,
},
["Schattenagonie"] = {
1273338,
},
["Moment der Einfachheit"] = {
1273340,
},
["Schlachtzugsstärkungseffekt-Hervorhebung - Soft Lock"] = {
1273352,
},
["AI Brain - Generic - Spell Visual: Flight Touchdown [SitGroundDown] (Hufton)"] = {
1273355,
},
["Solarbarriere"] = {
1273356,
1273358,
},
["Schimmernder Sonnenpartikel"] = {
1273357,
1294776,
},
["Erbstücke von Atal'Aman: Köcher"] = {
1273365,
},
["Siegreiche Taktik"] = {
1273371,
},
["Kriechende Flamme"] = {
1273394,
},
["Vorbereitungen bewiesen"] = {
1273396,
},
["[DNT] Talking Head: Scenario C1 S1"] = {
1273397,
},
["Ruhestein der Kernwächterin"] = {
1273401,
1273403,
},
["Pein beanspruchen"] = {
1273407,
1283553,
},
["Glorreiches Tempo!"] = {
1273418,
},
["Phase 5"] = {
1273452,
},
["Überflusspermanenz"] = {
1273481,
},
["Lavaströme"] = {
1273485,
},
["Periodisches Erschaffen"] = {
1273728,
1276347,
},
["Schlängelnde Brut"] = {
1273804,
1276351,
},
["Einschlag der schlängelnden Brut"] = {
1273816,
1276642,
},
["[dnt] 12.0 - Prey Linear - Q05 - Reclaim Anguish Singleton"] = {
1274158,
},
["Random Frontal Missiles [DNT]"] = {
1274242,
1274276,
},
["Geduldiger Jäger"] = {
1274316,
},
["Stolzstatue der Weltenwanderer sammeln"] = {
1274824,
},
["Nexusschild"] = {
1275056,
},
["Schwarzes Miasma"] = {
1275059,
},
["[DNT] Arcane Dome - On Enter"] = {
1275121,
},
["Translokator zum Sanktum"] = {
1275541,
},
["Kill Credit - Reclaim Anguish (DNT)"] = {
1275547,
},
["Holokreuzung der Draenei sammeln"] = {
1275561,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_WaterWell01.M2"] = {
1275562,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 1 - Deathplane"] = {
1275563,
1275564,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 3 - Deathplane"] = {
1275573,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 4 - Deathplane"] = {
1275574,
},
["[DNT]Sleep Visual Only"] = {
1275582,
},
["[DNT] Void Essence Power Bar"] = {
1275594,
},
["[DNT] Overkafanated Spline 01 - Horde"] = {
1275595,
1286446,
},
["[DNT] Overkafanated Spline 02 - Horde"] = {
1275596,
1286447,
},
["Räucherwerk pflanzen"] = {
1275598,
},
["[DNT] Lorewalking Elves: Catch Up Teleport"] = {
1275600,
1275601,
1275602,
1275603,
1275604,
1275605,
},
["[DNT] Jumping Puzzle Trigger Visual"] = {
1275633,
},
["Magisches Netz"] = {
1275638,
},
["[DNT] Generic - Update Interaction"] = {
1275652,
},
["[dnt] 12.0 Z1 - Prey Linear - Q02 - Periodic Anguish at Target"] = {
1275656,
},
["Bildwackeleffektbereich"] = {
1275686,
},
["Luxmeister 5000"] = {
1275698,
},
["[DNT] Generic Invis"] = {
1275702,
},
["Nexusschilde entfernen"] = {
1275708,
},
["Rennschnecke"] = {
1275717,
1275722,
1275726,
1275727,
},
["Arsenal: Zwielichtklinge"] = {
1275718,
},
["Hungrigen Delfin beschwören"] = {
1275731,
},
["Verstärktes Amanivordach sammeln"] = {
1275754,
},
["Delfintransportmittel verschwinden lassen"] = {
1275756,
},
["Kuscheligen tomatenroten Grrgle sammeln"] = {
1275763,
},
["Kuscheligen zitronengelben Grrgle sammeln"] = {
1275764,
},
["Kuscheligen zuckerwattefarbenen Grrgle sammeln"] = {
1275765,
},
["Kuscheligen minzgrünen Grrgle sammeln"] = {
1275766,
},
["Kuscheligen magentafarbenen Grrgle sammeln"] = {
1275767,
},
["Kuscheligen Abendrot-Grrgle sammeln"] = {
1275768,
},
["Kuscheligen malvenfarbenen Grrgle sammeln"] = {
1275769,
},
["[DNT] Hovering, Wreath, Medium"] = {
1275770,
},
["Kuscheligen perlweißen Grrgle sammeln"] = {
1275771,
},
["[DNT] Lost Object Hint Visual - Distant Beacon"] = {
1275772,
},
["Kuscheligen kohlenschwarzen Grrgle sammeln"] = {
1275773,
},
["Kuscheligen onyxfarbenen Grrgle sammeln"] = {
1275774,
},
["Kuscheligen hellen Grrgle sammeln"] = {
1275775,
},
["Kuscheligen wacholderfarbenen Grrgle sammeln"] = {
1275776,
},
["Beschwörung Hinzufügen 05"] = {
1275783,
1275784,
},
["Post ausliefern"] = {
1275790,
1275829,
1276296,
1276316,
1276349,
1276350,
1276362,
1276497,
},
["Zähflüssiger Befall"] = {
1275800,
},
["Gewicht des Krieges"] = {
1275813,
1275814,
},
["Tollkühne Stampede"] = {
1275817,
1275818,
},
["[DNT] Kill Credit Area Trigger"] = {
1275819,
},
["[DNT] Quest Available"] = {
1275840,
1275987,
1275988,
1275989,
1275990,
1275991,
1275992,
1275993,
1275994,
1275995,
1275996,
1275997,
1275998,
1275999,
1276000,
1276001,
1276002,
1276003,
1276004,
1276005,
1276006,
1276007,
1276008,
1276009,
1276010,
1276011,
},
["Kosmetischen Effekt von Nexusschild entfernen"] = {
1275849,
},
["Beschützt die Küken"] = {
1275854,
1275855,
},
["Dem Sieger ergeben"] = {
1275860,
1275861,
1277226,
},
["[DNT] Snail Mail Cleanup Cancel Auras"] = {
1275862,
},
["[DNT] Abandon All Snail Mail Quests"] = {
1275869,
1276382,
},
["Ensemble: Viridiangewänder des Höflings"] = {
1275879,
},
["Ensemble: Azurblaue Gewänder des Höflings"] = {
1275881,
},
["Ensemble: Umbralgewänder des Höflings"] = {
1275882,
},
["Ensemble: Strahlende Gewänder des Höflings"] = {
1275883,
},
["Ensemble: Blutrote Bekleidung des Augurs"] = {
1275884,
},
["[DNT] Snail Mail Cleanup"] = {
1275891,
},
["Ensemble: Viridianbekleidung des Augurs"] = {
1275892,
},
["Ensemble: Azurblaue Bekleidung des Augurs"] = {
1275893,
},
["Ensemble: Umbralbekleidung des Augurs"] = {
1275894,
},
["Ensemble: Strahlende Bekleidung des Augurs"] = {
1275896,
},
["[DNT] Snail Mail Pick New Quest - Quest Complete"] = {
1275898,
1276398,
1276400,
1276401,
1276402,
1276403,
1276404,
1276405,
1276406,
1276407,
1276408,
1276409,
1276410,
1276411,
1276412,
1276413,
1276415,
1276416,
1276417,
1276418,
1276419,
1276420,
1276421,
1276422,
1276423,
1276424,
1276425,
},
["[DNT] Snail Mail Pick New Quest"] = {
1275899,
1276659,
1276701,
},
["Verfluchter Wirbelwind"] = {
1275961,
},
["Dimensionsbande"] = {
1276062,
},
["[DNT] Endeavor Cover Aura"] = {
1276064,
},
["[DNT] Update Incense"] = {
1276065,
},
["Sprung ins Unbekannte"] = {
1276075,
1311901,
},
["Räucherwerk fallen lassen"] = {
1276077,
},
["Räucherwerk aufheben"] = {
1276079,
},
["Die Gegenwart des Siegers"] = {
1276084,
},
["Garantierter Ertrag"] = {
1276087,
},
["Fall aus dem Unbekannten"] = {
1276090,
1311902,
},
["Von der Flamme verzaubert"] = {
1276097,
},
["[DNT] Channel Visual"] = {
1276098,
},
["Vergoldeter Amboss aus Silbermond"] = {
1276108,
},
["Dekorative Halterung aus Silbermond"] = {
1276109,
},
["Vergoldete Halterung aus Silbermond"] = {
1276110,
},
["Amboss der Ren'dorei"] = {
1276111,
},
["Meisterhafter Handwerkshammer"] = {
1276112,
},
["Erde aus Loamm sammeln"] = {
1276120,
},
["[DNT] Create Incense Aura"] = {
1276122,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet05.m2"] = {
1276124,
},
["Junges gefüttert"] = {
1276125,
},
["Kuscheligen basilikumgrünen Grrgle sammeln"] = {
1276128,
},
["Kuscheligen leerenfarbenen Grrgle sammeln"] = {
1276129,
},
["Kuscheligen teuflischen Grrgle sammeln"] = {
1276130,
},
["Kuscheligen gespenstischen Grrgle sammeln"] = {
1276131,
},
["Kuscheligen smaragdgrünen Grrgle sammeln"] = {
1276132,
},
["Kuscheligen metallischen Grrgle sammeln"] = {
1276133,
},
["Kuscheligen kobaltblauen Grrgle sammeln"] = {
1276135,
},
["Kuscheligen blaugrünen Grrgle sammeln"] = {
1276136,
},
["Kuscheligen ockerbraunen Grrgle sammeln"] = {
1276137,
},
["Frühlingsblütentrittstein sammeln"] = {
1276140,
},
["Frühlingsblütensichtblende sammeln"] = {
1276141,
},
["Frühlingsblütentrittsteinduo sammeln"] = {
1276142,
},
["Frühlingsblütentrittsteintrio sammeln"] = {
1276143,
},
["Frühlingsblütentrittsteinset sammeln"] = {
1276144,
},
["[DNT] Fake Quest Shader and Sparkles"] = {
1276154,
1281905,
1304228,
},
["Kombiniert die Teile"] = {
1276160,
},
["Schub des Siegreichen"] = {
1276175,
},
["Schub des Lauerers"] = {
1276176,
},
["Schub der Effizienz"] = {
1276178,
},
["Nasenblind"] = {
1276179,
},
["Schub des Berserkers"] = {
1276180,
},
["Herrschaft von Argus: Antorischer Wärter"] = {
1276182,
},
["Armed [DNT]"] = {
1276187,
},
["Wachwechsel"] = {
1276227,
},
["Versammlung der Elfen beginnen"] = {
1276235,
},
["[DNT] Object of Interest Outline"] = {
1276236,
},
["Orcverkleidung der Arkantine"] = {
1276240,
1276253,
},
["Schlacht um die Brücke beginnen"] = {
1276244,
},
["Ein neuer Brunnen beginnen"] = {
1276246,
},
["Morgenfeueratem"] = {
1276247,
1276373,
},
["12.0 Local 13 Q03a Accept Hannan Leaves (JKP)"] = {
1276256,
1282413,
},
["Reintegration"] = {
1276276,
1276278,
1276369,
1276435,
1276440,
},
["Herrschaft von Argus: Verdammnismagd"] = {
1276282,
},
["Herrschaft von Argus: Antorischer Inquisitor"] = {
1276283,
},
["Glücksluchsleine"] = {
1276284,
},
["12.0 [DNT] OLD (JKP)"] = {
1276290,
},
["Curse Surge 03 - Scenario Aura"] = {
1276295,
},
["Giftigen Frosch beschwören"] = {
1276331,
1276332,
1276740,
1276741,
1276742,
1277379,
1277381,
},
["Giftiger Sprung"] = {
1276335,
1276336,
1276338,
},
["Sonar"] = {
1276337,
},
["Giftiger Schleim"] = {
1276341,
1276343,
1276344,
1276345,
1276346,
1277039,
1277097,
1281911,
1281912,
},
["Vilebranch Totem [DNT]"] = {
1276352,
},
["Grimmzahnwolf beschwören"] = {
1276353,
1276354,
1276781,
1276782,
1277395,
1277396,
},
["[DNT] Create Key Part"] = {
1276360,
1276431,
},
["Brutmutter beschwören"] = {
1276384,
1276385,
1276387,
},
["Erfüllte Knochenhaufen"] = {
1276391,
},
["Speierlinge ausbrüten"] = {
1276392,
1276393,
1313540,
},
["Strahlenkranz der Morgenraserei"] = {
1276399,
1276427,
1276436,
1276468,
1276470,
},
["Prinzessin Blutfang"] = {
1276430,
},
["Dominante Hand"] = {
1276433,
},
["[DNT]Spawn visual"] = {
1276439,
},
["Grimoire: Wichtellord"] = {
1276452,
},
["Grimoire: Teufelsverheerer"] = {
1276467,
},
["Lieferzeit"] = {
1276473,
1276478,
},
["[DNT] See Dolphin Chest 1"] = {
1276474,
},
["[DNT] See Dolphin Chest 2"] = {
1276475,
},
["[DNT] Detect Dolphin Chest 2"] = {
1276479,
},
["[DNT] Detect Dolphin Chest 1"] = {
1276480,
},
["Das letzte Licht"] = {
1276487,
1276495,
1276503,
1276515,
1276523,
1288932,
1289760,
1289766,
1292446,
},
["Explosion der Seele"] = {
1276488,
},
["Ruhmesstatue der Weltenwanderer sammeln"] = {
1276489,
},
["[DNT] Leyline Visual"] = {
1276513,
},
["Himmel & Hölle"] = {
1276524,
1276525,
1276526,
1276527,
1287445,
},
["Dimensionsbruch"] = {
1276529,
1276531,
},
["[DNT] Has Helped Sniffenseeker 01"] = {
1276546,
},
["[DNT] Has Helped Sniffenseeker 02"] = {
1276548,
},
["[DNT] Has Helped Sniffenseeker 03"] = {
1276549,
},
["[DNT] Has Helped Sniffenseeker 04"] = {
1276550,
},
["[DNT] Has Helped Sniffenseeker 05"] = {
1276551,
},
["[DNT] Has Helped Sniffenseeker 06"] = {
1276552,
},
["[DNT] Sniffenseeker Guardian"] = {
1276553,
},
["[DNT] Sniffenseeker Guardian Aura"] = {
1276554,
},
["[DNT] Demo Shout"] = {
1276555,
},
["[DNT] Unlock - Pangolin"] = {
1276561,
},
["[DNT] Unlock - Capybara"] = {
1276562,
},
["[DNT] Unlock - Threshadon"] = {
1276563,
},
["[DNT] Unlock - Snapdragon"] = {
1276564,
},
["[DNT] Unlock - Mammoth"] = {
1276565,
},
["[DNT] Unlock - Spider"] = {
1276566,
},
["[DNT] Unlock - Rat"] = {
1276567,
},
["[DNT] Unlock - Shark"] = {
1276568,
},
["[DNT] Unlock - Forest"] = {
1276569,
},
["Segen der Medizin"] = {
1276570,
},
["Segen der Kinder"] = {
1276571,
},
["Segen der Pestilenz"] = {
1276573,
},
["Segen der Reisenden"] = {
1276574,
},
["Segen der Hinterlist"] = {
1276575,
},
["Ungebundenen Raum verlassen"] = {
1276577,
},
["Segen der Gefahr"] = {
1276578,
},
["Segen des Wachstums"] = {
1276579,
},
["[DNT] Exit Phase Wading EAB"] = {
1276580,
},
["[DNT] Unit of Interest Gears (<20 yds)"] = {
1276582,
1313469,
},
["Grundsteinwoge"] = {
1276586,
},
["[DNT] Despawn Dolphin"] = {
1276589,
},
["[DNT] Scent Trail 1 Area Fill"] = {
1276590,
},
["Gelangweilter Delfin"] = {
1276591,
},
["Giftige Beschwörung"] = {
1276603,
},
["Hintergehen"] = {
1276626,
},
["Midnight - Auf Stufe 90 springen"] = {
1276629,
},
["[DNT] Loa Blessings - Reset"] = {
1276633,
},
["Eleganten Lagertisch sammeln"] = {
1276634,
},
["Elegantes Elfenwaschbecken sammeln"] = {
1276636,
},
["[DNT] Loa Blessings - Unlock"] = {
1276637,
},
["Summon T1 - Soulcaller Spawn"] = {
1276643,
},
["Unschuldig aussehen"] = {
1276649,
},
["Anu'shalla, Wegweisung der Schatten"] = {
1276650,
},
["[DNT]Spirit Encounter Start"] = {
1276656,
},
["Stabilisierte Portale"] = {
1276661,
},
["Vantusrune: Belo'ren, Kind von Al'ar"] = {
1276666,
1276669,
},
["[DNT] Test Aura Stacks"] = {
1276668,
},
["Faser der lebenden Agonie"] = {
1276677,
1276678,
1276680,
},
["Kluger Kämpfer"] = {
1276679,
},
["Vantusrune: Anbruch der Mitternacht"] = {
1276682,
},
["Vantusrune: L'ura"] = {
1276683,
},
["Vantusrune: Chimaerus, der ungeträumte Gott"] = {
1276685,
1276686,
},
["Vantusrune: Imperator Averzian"] = {
1276687,
1276688,
},
["Schnüffelsuchen-Auszeit 01"] = {
1276690,
},
["Vantusrune: Vorasius"] = {
1276691,
1276698,
},
["Astreine Lieferung"] = {
1276694,
1276696,
1276697,
1276703,
},
["Schnüffelsuchen-Auszeit 02"] = {
1276695,
},
["Schnüffelsuchen-Auszeit 03"] = {
1276699,
},
["Vantusrune: Gefallener König Salhadaar"] = {
1276704,
1276705,
},
["Vantusrune: Vaelgor & Ezzorak"] = {
1276708,
1276709,
},
["Vantusrune: Lichtblinde Vorhut"] = {
1276711,
1276712,
},
["Vantusrune: Krone des Kosmos"] = {
1276714,
1276715,
},
["[DNT] Sniffenseeker Timeout 01 - Convo"] = {
1276728,
},
["[DNT] Sniffenseeker Timeout 02 - Convo"] = {
1276729,
},
["[DNT] Sniffenseeker Timeout 03 - Convo"] = {
1276732,
},
["Cosmetic - On Fire (Ghostly) [DNT]"] = {
1276733,
},
["Opfergabe des Tyrannen"] = {
1276746,
1276767,
},
["Magisterbildnis des Beutesuchers sammeln"] = {
1276749,
},
["Tüftlerbildnis des Beutesuchers sammeln"] = {
1276751,
},
["Verwüstende Winde"] = {
1276752,
1276770,
},
["Astralenbildnis des Beutesuchers sammeln"] = {
1276753,
},
["Brecherbildnis des Beutesuchers sammeln"] = {
1276754,
},
["Amanibildnis des Beutesuchers sammeln"] = {
1276755,
},
["Rutaanibildnis des Beutesuchers sammeln"] = {
1276756,
},
["Verteidigerbildnis des Beutesuchers sammeln"] = {
1276757,
},
["Konsulbildnis des Beutesuchers sammeln"] = {
1276758,
},
["Exekutorbildnis des Beutesuchers sammeln"] = {
1276760,
},
["Fahrender-Ritter-Bildnis des Beutesuchers sammeln"] = {
1276761,
},
["Getriebenenbildnis des Beutesuchers sammeln"] = {
1276763,
},
["Dornsprecherbildnis des Beutesuchers sammeln"] = {
1276765,
},
["Zwielichtbildnis des Beutesuchers sammeln"] = {
1276766,
},
["Magisterbüste des Beutesuchers sammeln"] = {
1276768,
},
["Tüftlerbüste des Beutesuchers sammeln"] = {
1276769,
},
["Rückkehr des Herolds"] = {
1276771,
},
["Astralbüste des Beutesuchers sammeln"] = {
1276772,
},
["Brecherbüste des Beutesuchers sammeln"] = {
1276773,
},
["Amanibüste des Beutesuchers sammeln"] = {
1276774,
},
["Rutaanibüste des Beutesuchers sammeln"] = {
1276775,
},
["Verteidigerbüste des Beutesuchers sammeln"] = {
1276776,
},
["Konsulbüste des Beutesuchers sammeln"] = {
1276777,
},
["Exekutorbüste des Beutesuchers sammeln"] = {
1276778,
},
["Fahrender-Ritter-Büste des Beutesuchers sammeln"] = {
1276779,
},
["Getriebenenbüste des Beutesuchers sammeln"] = {
1276780,
},
["Dornsprecherbüste des Beutesuchers sammeln"] = {
1276783,
},
["Lore Object [DNT]"] = {
1276784,
1276949,
1276991,
1276992,
1276996,
1276997,
1276998,
},
["Zwielichtbüste des Beutesuchers sammeln"] = {
1276785,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Tongs01.m2"] = {
1276786,
},
["Skalierende Welt"] = {
1276787,
},
["[DNT] Anu'shalla, Shadow's Guidance Unlocked"] = {
1276806,
},
["Rabenholdtprägung"] = {
1276809,
},
["[DNT]Paladins Mythic Full Energy (153s)"] = {
1276825,
},
["[DNT]Paladins Power Bar Color"] = {
1276827,
},
["[DNT] Bee Speed Boost"] = {
1276877,
},
["[DNT] Despawn Bees"] = {
1276879,
},
["[DNT] Arcane Acrobatics BACKUP"] = {
1276882,
},
["Von Pein erfüllt"] = {
1276883,
},
["Leerenstreuung"] = {
1276884,
},
["Gefährliche Gewässer"] = {
1276885,
},
["[DNT] Cat Vehicle Summon NOT USED"] = {
1276888,
},
["[DNT] Endeavor Callout - Horde - Halfway 01"] = {
1276891,
},
["[DNT] Endeavor Callout - Horde - Halfway 02"] = {
1276892,
},
["[DNT] Endeavor Callout - Horde - Halfway 03"] = {
1276893,
},
["Elementaren Leerenkern transmutieren"] = {
1276894,
},
["[DNT] Endeavor Callout - Alliance - Halfway 01"] = {
1276895,
},
["[DNT] Endeavor Callout - Alliance - Halfway 02"] = {
1276896,
},
["[DNT] Endeavor Callout - Alliance - Halfway 03"] = {
1276897,
},
["[DNT] Endeavor Callout - Horde - Complete 01"] = {
1276898,
},
["[DNT] Endeavor Callout - Horde - Complete 02"] = {
1276899,
},
["[DNT] Endeavor Callout - Horde - Complete 03"] = {
1276900,
},
["[DNT] Endeavor Callout - Alliance - Complete 01"] = {
1276901,
},
["[DNT] Endeavor Callout - Alliance - Complete 02"] = {
1276902,
},
["[DNT] Endeavor Callout - Alliance - Complete 03"] = {
1276903,
},
["[DNT] Endeavor Callout - Horde - Start 05"] = {
1276904,
},
["[DNT] Endeavor Callout - Horde - Start 01"] = {
1276905,
},
["[DNT] Endeavor Callout - Horde - Start 03"] = {
1276906,
},
["[DNT] Endeavor Callout - Horde - Start 02"] = {
1276907,
},
["[DNT] Endeavor Callout - Horde - Start 04"] = {
1276909,
},
["[DNT] Endeavor Callout - Alliance - Start 05"] = {
1276910,
},
["[DNT] Endeavor Callout - Alliance - Start 01"] = {
1276911,
},
["[DNT] Endeavor Callout - Alliance - Start 03"] = {
1276912,
},
["[DNT] Endeavor Callout - Alliance - Start 02"] = {
1276913,
},
["[DNT] Endeavor Callout - Alliance - Start 04"] = {
1276914,
},
["Say Text (DNT)"] = {
1276917,
},
["[DNT] Shadow Chisel Camera Effect"] = {
1276918,
},
["[DNT] Steward Callouts"] = {
1276932,
},
["[DNT] Event Exit - Surface"] = {
1276944,
1278274,
1287369,
},
["Magieerfüllter Schild"] = {
1276945,
},
["Curse Surge 01 - Scenario Aura"] = {
1276953,
},
["Verseuchter Schlund"] = {
1276956,
1276960,
},
["[DNT] Arcane Acrobatics - Vehicle Auras NOT USED"] = {
1276957,
},
["Bienen sammeln"] = {
1276965,
1276971,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lil Loa: Summon Text (Hufton)"] = {
1276966,
},
["Mutagenes Sekret"] = {
1276977,
},
["Leerenüberrest"] = {
1276978,
1277015,
1277029,
},
["[DNT] Flower Area Trigger"] = {
1276979,
},
["Göttliche Weihe"] = {
1276981,
1276982,
1287730,
1287733,
1287734,
},
["Toxinbedeckt"] = {
1276995,
},
["Einschlag des mutagenen Sekrets"] = {
1277001,
},
["Bunny für Leylinien-Fehlfunktion beschwören"] = {
1277004,
},
["Adjudikation"] = {
1277005,
1277038,
1277046,
},
["Mutagener Eifer"] = {
1277014,
1277028,
1288266,
},
["Summon T1 - Spawn Young"] = {
1277017,
},
["Gelegentliches Glück"] = {
1277030,
},
["[DNT] Abyss Angler - Reward A"] = {
1277035,
},
["[DNT] Abyss Angler - Reward B"] = {
1277036,
},
["[DNT] Abyss Angler - Reward C"] = {
1277037,
},
["Banner aufsammeln"] = {
1277040,
},
["Zerschlissenes Banner"] = {
1277041,
},
["Gallepfütze"] = {
1277043,
1277045,
1277049,
},
["Verstümmelte Wunde"] = {
1277051,
1285998,
},
["[DNT] Terminas Scry Blast Camera Effect"] = {
1277053,
},
["[dnt] Teleport and Kneel"] = {
1277056,
},
["Wählt einen Bannerträger"] = {
1277076,
},
["Seichtwassernetz"] = {
1277090,
},
["Dreifadennetz"] = {
1277091,
},
["Bannerplatzierung"] = {
1277100,
},
["[dnt] Self Kneel 3 seconds"] = {
1277110,
},
["Bannerzelle durch Funktion gewählt"] = {
1277111,
},
["Bannerzellenbeschwörung"] = {
1277113,
},
["Großer Teufelsblitz"] = {
1277116,
},
["Abgrundbiss"] = {
1277117,
},
["[dnt] Name Override Blood Knight"] = {
1277149,
},
["Instrument der Götter"] = {
1277162,
},
["[DNT] Portal Closed"] = {
1277163,
},
["[DNT] Portal Open"] = {
1277164,
},
["Vorrat öffnen"] = {
1277169,
},
["Himmelbett der Haranir sammeln"] = {
1277171,
},
["Fungianischen Rankenzaun sammeln"] = {
1277172,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Navigation_Fence02.m2"] = {
1277173,
},
["Plinthe des Beutesuchers sammeln"] = {
1277174,
},
["Verzierte Plinthe des Beutesuchers sammeln"] = {
1277175,
},
["Ren'doreibildnis des Beutesuchers sammeln"] = {
1277176,
},
["Weltenwandererbildnis des Beutesuchers sammeln"] = {
1277177,
},
["Ren'doreibüste des Beutesuchers sammeln"] = {
1277178,
},
["Weltenwandererbüste des Beutesuchers sammeln"] = {
1277179,
},
["Spaltschläge"] = {
1277183,
},
["Erfolgsbanner"] = {
1277186,
},
["Platziertes Banner"] = {
1277188,
},
["Sanktuario-Schachspielkollektion"] = {
1277191,
},
["[DNT] Terminas Cosmetic for UseStanding"] = {
1277193,
},
["Hotfix/General Purpose - Zone Aura: Data Cleanup [DNT]"] = {
1277197,
1319683,
},
["[DNT] Target Missed"] = {
1277202,
},
["[DNT] Lysikas Would Be Proud - Credit"] = {
1277211,
},
["Unheilige Vitalität"] = {
1277235,
},
["Saftfallenlauerer"] = {
1277243,
},
["Anziehungspunkt des Zwielichts"] = {
1277264,
},
["Beutejagd: Schwierigkeitsgrad 'Normal'"] = {
1277272,
},
["[DNT] Set Facing"] = {
1277276,
},
["Instabiler Mechagonstandortwechsel"] = {
1277282,
},
["Lichtbewuchs"] = {
1277293,
},
["Morgenhauch"] = {
1277302,
},
["Sonettseiten zusammenfügen"] = {
1277307,
},
["Technikerbrille"] = {
1277314,
1277316,
1277319,
},
["Zerstört ein Banner"] = {
1277318,
},
["Leerenrückstrom"] = {
1277320,
},
["KCtP: Visionstone Activated [DNT]"] = {
1277322,
},
["[DNT]Boss 3 Initial Knockback"] = {
1277357,
},
["Tore des Abgrunds"] = {
1277358,
},
["Generic Bunny"] = {
1277366,
1277368,
},
["Flag Campaign (DNT)"] = {
1277369,
1285137,
1285180,
1285181,
},
["PH: Prop Hunt - Battlefield - 4 players (2v2)"] = {
1277373,
},
["Die Leerenschmiede"] = {
1277384,
},
["Macht des Wellenrufers"] = {
1277386,
},
["Hochhängenden Schüsselkronleuchter der Klingenschlucht sammeln"] = {
1277392,
},
["Schüsselkronleuchter der Klingenschlucht sammeln"] = {
1277393,
},
["Tiefhängenden Schüsselkronleuchter der Klingenschlucht sammeln"] = {
1277394,
},
["Lichtblütenschild"] = {
1277404,
},
["Orweynas Blütenblattschwinge"] = {
1277407,
1277409,
1294144,
1294164,
},
["[DNT] Campaign Phasing - Ch 1 - Atal'Aman - ON"] = {
1277408,
},
["[DNT] Campaign Phasing - Ch 1 - Atal'Aman - Off"] = {
1277410,
},
["Portal zur Eiskronenzitadelle"] = {
1277411,
},
["Portal zur Akademie von Algeth'ar"] = {
1277414,
},
["Portal nach Eredath"] = {
1277416,
},
["Seiten wiederherstellen"] = {
1277423,
},
["[DNT]12.0 Dungeon - Generic - Drop PC Combat"] = {
1277432,
},
["Weltenseelensäckchen"] = {
1277436,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table01.m2"] = {
1277437,
},
["<DNT> Direct"] = {
1277438,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table03.m2"] = {
1277439,
},
["Goldene Bezwingertrophäe für den Marsch auf Quel'Danas sammeln"] = {
1277440,
},
["Goldene Bezwingertrophäe für den Traumriss sammeln"] = {
1277441,
},
["Goldene Bezwingertrophäe für die Leerenspitze sammeln"] = {
1277442,
},
["Arsenal des Lichts"] = {
1277443,
},
["Chischutz"] = {
1277444,
1277446,
},
["Increase Blessing by 9 [DNT]"] = {
1277450,
},
["Kosmose: Düsternis"] = {
1277470,
},
["Kosmose: Nullstrahl"] = {
1277471,
},
["Kosmose: Entsetzlicher Atem"] = {
1277472,
},
["Kosmose: Leerenheulen"] = {
1277473,
},
["Leitung aktiv"] = {
1277474,
},
["Generic - Scale NPC by 100%"] = {
1277480,
},
["[DNT] Stay Awhile Aura - Cancel"] = {
1277523,
1277525,
},
["[DNT] Q15a - Play Conversation"] = {
1277528,
},
["[DNT] Q15a - Skip Conversation"] = {
1277529,
},
["PH: Prop Hunt - Battlefield - 10 players (7v7)"] = {
1277531,
},
["Horde Prompt (DNT)"] = {
1277536,
},
["Teleport to Silvermoon (DNT)"] = {
1277537,
},
["[DNT] Q15a - Conversation Finished"] = {
1277538,
},
["Generic - Scale NPC by -20%"] = {
1277545,
},
["[DNT] Hold Mug"] = {
1277552,
1285377,
},
["12.0.5 Prop Hunt - Reward Chest - Reward Chest - Already Opened"] = {
1277560,
},
["Mitternachtsausstoß"] = {
1277561,
1277562,
},
["Learned From You Scene (DNT)"] = {
1277563,
},
["Durch die Augen"] = {
1277565,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance"] = {
1277568,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance - Confirm"] = {
1277570,
},
["Kritische Präzision"] = {
1277572,
},
["[dnt] 12.0 Z4 - Local 14 - Q08 - Cleanup Buffs"] = {
1277594,
},
["Lichtholzschuss"] = {
1277649,
},
["Elegant ausstaffierte Chaiselongue sammeln"] = {
1277650,
},
["Generic - Spawn Alpha (25%)"] = {
1277653,
},
["Orweyna Hates Amarakk Scene (DNT)"] = {
1277656,
},
["Zuckende Infektion"] = {
1277661,
},
["Giftiger Niederschlag"] = {
1277664,
1277665,
1277666,
},
["Orweyna Can Apologize Scene (DNT)"] = {
1277667,
},
["[DNT] Looted Boar - Transform CDI"] = {
1277668,
},
["Frühlingsblütenteeservice sammeln"] = {
1277669,
},
["Frühlingsblütentisch sammeln"] = {
1277670,
},
["Pilztisch des üppigen Gartens sammeln"] = {
1277671,
},
["Verheißungsvollen Holzstuhl sammeln"] = {
1277672,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Barrel02.M2"] = {
1277673,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Barrel02_Open.M2"] = {
1277674,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bench_Long01.M2"] = {
1277675,
},
["Netherschröpfer"] = {
1277679,
},
["[DNT] Quest Tracking"] = {
1277680,
},
["Arkanenergetisiert!"] = {
1277682,
},
["Herold"] = {
1277683,
},
["Boss Beam Cosmetic [DNT]"] = {
1277688,
1277689,
},
["12.0.5 Prop Hunt - End of Game, after looting reward chest"] = {
1277695,
},
["Definitiv kein Stein"] = {
1277697,
},
["[DNT] Cosmetic Phase Aura - Eshaye 2"] = {
1277698,
},
["Banner für Drei in einer Reihe prüfen"] = {
1277699,
},
["Etwas verletzt"] = {
1277700,
},
["Tretdose"] = {
1277701,
},
["Mehrdeutiger Stein"] = {
1277702,
},
["[DNT] Talking Head: ZA Scenario C1 S1"] = {
1277703,
},
["Des anderen Schatz"] = {
1277704,
1277705,
},
["Fließende Flamme"] = {
1277706,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relics: Rewards Cutoff (Hufton)"] = {
1277712,
},
["Arcane - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1277713,
},
["[DNT] Mechagon Jump Pad - Maintain Aura"] = {
1277716,
},
["[DNT] Arator Aura"] = {
1277732,
},
["Hochwertige Wildtiere"] = {
1277733,
},
["[DNT] Dark Orb"] = {
1277735,
},
["Gedankensucher"] = {
1277744,
1278116,
1278123,
1278126,
1278127,
},
["Sporengeladen"] = {
1277745,
1277747,
1277761,
},
["Deckungsfeuer"] = {
1277749,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_LampPost01.m2"] = {
1277750,
},
["[DNT] [AUTOGEN] Collect - Anim doesn't play - Self-Pouring 590 Quel'Lithien Red"] = {
1277751,
},
["Zerstört bei Abschluss Banner"] = {
1277758,
},
["Vergoldeten Pavillon aus Silbermond sammeln"] = {
1277766,
},
["Schürfwunde"] = {
1277767,
},
["[DNT] Energy Portal"] = {
1277768,
},
["[DNT] Ethereal Energy Beam"] = {
1277771,
},
["Brustkorb werfen"] = {
1277772,
1291596,
},
["Sengende Motivation"] = {
1277776,
1277797,
1279157,
},
["Wind Beam - [DNT]"] = {
1277786,
},
["Skiffunterhaltung"] = {
1277789,
},
["Never Say Sorry Scene (DNT)"] = {
1277793,
},
["Brutales Hacken"] = {
1277799,
},
["Thisalee And Zen'Tabra Scene (DNT)"] = {
1277800,
},
["Astrale Batterie tragen"] = {
1277801,
},
["[DNT] Toss Battery - Impact Damage"] = {
1277803,
},
["Präziser Schnitter"] = {
1277804,
},
["Demonic Portal <DNT>"] = {
1277805,
1277806,
},
["Return and Ceremony Scene (DNT)"] = {
1277807,
},
["Wilde Schlitzer"] = {
1277809,
},
["Hecke des üppigen Gartens sammeln"] = {
1277810,
},
["Pilztopf des üppigen Gartens sammeln"] = {
1277811,
},
["Pilzpicknick des üppigen Gartens sammeln"] = {
1277812,
},
["Frühlingsblütenlaterne sammeln"] = {
1277813,
},
["Friedlichen Frühlingsblütengarten sammeln"] = {
1277814,
},
["Frühlingsblütenteich sammeln"] = {
1277815,
},
["Seelenwinderverdeck sammeln"] = {
1277817,
},
["Flaches Schlangenhautverdeck sammeln"] = {
1277818,
1306508,
},
["[dnt] 12.0 Z4 - Local 14 - Q08b - Necklace in hand (DAS)"] = {
1277831,
},
["Complete Scene (DNT)"] = {
1277833,
},
["[dnt] 12.0 Z4 - Local 14 - Q08b - Gaze at necklace while standing (DAS)"] = {
1277853,
},
["Active Prey Hunt [DNT]"] = {
1277861,
},
["ALLES abfeuern!"] = {
1277863,
},
["Energiedeflektoren erschöpfen"] = {
1277869,
},
["[DNT] Summon Ethereal Battery"] = {
1277871,
},
["[DNT] Place Battery on Mech's Back"] = {
1277873,
},
["Energie erschöpfen"] = {
1277875,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Spawn Spell (Hufton)"] = {
1277878,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Instakill (Hufton)"] = {
1277884,
},
["Ensemble: Raffinierte Rüstung des Beutesuchers"] = {
1277891,
},
["Ensemble: Geschmeidige Rüstung des Beutesuchers"] = {
1277892,
},
["Ensemble: Robuste Rüstung des Beutesuchers"] = {
1277893,
},
["Ensemble: Polierte Rüstung des Beutesuchers"] = {
1277894,
},
["[DNT] Phase Change"] = {
1277907,
1277917,
1277929,
1277944,
1277947,
1277992,
1278000,
},
["Dialog (DNT)"] = {
1277910,
},
["Painting [DNT]"] = {
1277925,
},
["Betreten..."] = {
1277927,
1277930,
1279032,
1279033,
1279036,
1279037,
1279038,
1279039,
1279939,
1279940,
1279941,
1280138,
1280139,
1297301,
1297303,
1297734,
},
["[DNT] Holding Ingredients"] = {
1277938,
},
["[DNT] Incense Materials Cover Spell"] = {
1277939,
},
["Zul'jan Dialog (DNT)"] = {
1277948,
},
["Kiemenfisch"] = {
1277952,
},
["Schattenfunken beschwören"] = {
1277954,
},
["Zerstörerischer Sog"] = {
1277955,
1277956,
},
["12.0.5 Event - Prop Hunt - Prop - Basic Furniture - Exit"] = {
1277973,
},
["Glow [DNT]"] = {
1277974,
},
["Kurze hängende Gasthauslaterne sammeln"] = {
1277985,
},
["Große Garteneinheit der Salzzahnuntiefen sammeln"] = {
1277986,
},
["Große Garteneinheit mit Klingenschluchtkaktus sammeln"] = {
1277987,
},
["Große Garteneinheit mit Klingenschluchtblumen sammeln"] = {
1277988,
},
["Große Garteneinheit der Runentotemfülle sammeln"] = {
1277989,
},
["Große Garteneinheit des Felsdornhochlands sammeln"] = {
1277990,
},
["Große Garteneinheit des äußeren Ufers sammeln"] = {
1277991,
},
["Schwungvoller Speerwurf"] = {
1277993,
1278006,
1278008,
},
["Große Garteneinheit der Gründerspitze sammeln"] = {
1277994,
},
["Große Garteneinheit der Nebelwaldsenke sammeln"] = {
1277995,
},
["Große Garteneinheit der Goldenen Eichen sammeln"] = {
1277996,
},
["Große Garteneinheit des Felsschleierkamms sammeln"] = {
1277997,
},
["Granitkopfsteinpfad: Ecke sammeln"] = {
1277998,
},
["Granitkopfsteinpfad: Bogen sammeln"] = {
1277999,
},
["Fraktillusaufladung"] = {
1278007,
},
["Mystische Explosion"] = {
1278011,
1278012,
},
["Hängende Gasthauslaterne sammeln"] = {
1278013,
},
["Lange hängende Gasthauslaterne sammeln"] = {
1278014,
},
["[DNT] Has Helped Sniffenseeker - Always On"] = {
1278021,
},
["[DNT] Sniffenseeker Always On Cover"] = {
1278025,
},
["Fleischschredder"] = {
1278027,
},
["Are We the Baddies Scene (DNT)"] = {
1278036,
},
["Altar der Shul'ka sammeln"] = {
1278045,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5] NO WORLD TEXT"] = {
1278046,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Crate02_Open.M2"] = {
1278050,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Rug03.M2"] = {
1278051,
},
["Ermächtigte Deflektoren"] = {
1278057,
},
["[DNT] Channel: Read Floating Book, Troll Lich"] = {
1278058,
},
["Channel: Ethereal Arcane Beam to Target [DNT]"] = {
1278059,
},
["Ewige Salve"] = {
1278063,
1278064,
1278065,
1278066,
},
["[DNT] Aln Visibility"] = {
1278069,
},
["[DNT] Dead, Random Pose"] = {
1278070,
},
["[DNT] Random Arcane Charge"] = {
1278072,
},
["Instabiler Leyriss"] = {
1278074,
},
["Verseuchte Schlangen"] = {
1278078,
},
["[DNT] Adjustment"] = {
1278081,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Zandalari_Mask_01.M2"] = {
1278082,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Necklace in hand (DAS)"] = {
1278087,
},
["[DNT] Restrain Ultradon"] = {
1278089,
},
["Dunduns Überflussreisemethode"] = {
1278093,
1278094,
1278095,
1278096,
1278097,
},
["[DNT] Summon Bomber Skiff"] = {
1278117,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Veraan gaze at necklace (DAS)"] = {
1278119,
},
["[DNT] Periodic Channel Trigger"] = {
1278124,
},
["Root Self [DNT]"] = {
1278128,
},
["Gebietsschlaf (TEST)"] = {
1278129,
},
["[dnt] Veraan Title Override"] = {
1278130,
},
["Season 17 Warning [DNT]"] = {
1278131,
},
["[dnt] Void-Torn Survivor Override"] = {
1278132,
},
["[DNT] Place Battery in Skiff (Cosmetic)"] = {
1278140,
},
["Tiefensturz"] = {
1278147,
},
["Chaotischer Leerenschlund"] = {
1278151,
1278152,
},
["Ordnet die Karten einander zu"] = {
1278155,
},
["Lindormis Rat"] = {
1278156,
1284818,
},
["Schattenspeere"] = {
1278157,
1278160,
1278161,
},
["Leylinien bloßlegen"] = {
1278211,
},
["Siphoning Visual"] = {
1278212,
},
["Studentische Projekte"] = {
1278216,
},
["[SUN] Film abspielen"] = {
1278217,
},
["Pilzmanie"] = {
1278218,
},
["Überlebende der Schattenwache"] = {
1278219,
},
["Spektrale Snacks werfen"] = {
1278220,
},
["Cosmetic Healing Touch (Caster)"] = {
1278222,
},
["Cosmetic Healing Touch (Target)"] = {
1278224,
},
["Granitkopfsteinpfad: Lang sammeln"] = {
1278237,
},
["Granitkopfsteinpfad sammeln"] = {
1278238,
},
["Play StayAwhile ZKM 1 [DNT]"] = {
1278240,
},
["Play StayAwhile ZKM 2 [DNT]"] = {
1278241,
},
["StayAwhile Chat Bubble [DNT]"] = {
1278242,
1285651,
1285661,
1285683,
1285684,
},
["Singulärtransit"] = {
1278244,
},
["[DNT] Credit: Three Jump"] = {
1278255,
},
["[dnt] 12.0 Z4 - Local 01 - Q04 - Player pings eggs on contact (DAS)"] = {
1278259,
},
["Ritualzubehör"] = {
1278260,
},
["[DNT] Fire Clean Ping"] = {
1278261,
},
["Explode TEST (Hufton)"] = {
1278262,
},
["[DNT] Oil Burn"] = {
1278266,
},
["Hoher Strahl Umschaltposition"] = {
1278268,
1278746,
1278750,
1278770,
1278867,
1278891,
1278897,
1278907,
1278975,
1278979,
1278982,
},
["Channel: Shadow Beam to Target [DNT]"] = {
1278271,
},
["Altar reinigen"] = {
1278275,
1278928,
},
["Nullifikationssalve"] = {
1278278,
1278279,
},
["Cancel Stay a While (DNT)"] = {
1278747,
1291394,
},
["[DNT] Bounce"] = {
1278751,
},
["[DNT] Water Orb"] = {
1278752,
1316792,
},
["Strahlende Bezwingertrophäe für den Marsch auf Quel'Danas sammeln"] = {
1278755,
},
["Strahlende Bezwingertrophäe für den Traumriss sammeln"] = {
1278756,
},
["Strahlende Bezwingertrophäe für die Leerenspitze sammeln"] = {
1278757,
},
["(DNT) Post Arcantina TLS Event"] = {
1278760,
},
["[DNT]Affix Cast"] = {
1278763,
1284788,
},
["Benthars scharlachrote Spitze"] = {
1278764,
1278765,
1287462,
1287463,
},
["[DNT] Skip Midnight Intro - Flag Campaign"] = {
1278767,
},
["Bösartige Segen"] = {
1278772,
1291098,
},
["Nebensächliche Gefahren"] = {
1278774,
},
["Magischer Alarm"] = {
1278775,
1291112,
},
["Schätze in den Tiefen"] = {
1278776,
},
["[dnt] 12.0 Z4 - Local 05 - Q03 - Boss Cave (DAS)"] = {
1278778,
},
["[DNT] Skip Midnight Intro - Teleport"] = {
1278779,
},
["Manifestationen"] = {
1278786,
1291110,
},
["Natürliche Resilienz"] = {
1278789,
1278800,
},
["[DNT] Door VFX, Z1 Unique"] = {
1278791,
},
["Freundlich"] = {
1278793,
},
["12.1 Delves - TwilightsBlade02 - V04 - Wall Spears: Ping (Hufton)"] = {
1278794,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 01: Interact, Untripped (Hufton)"] = {
1278797,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 01: Interact, Tripped (Hufton)"] = {
1278798,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 02: Interact, Untripped (Hufton)"] = {
1278868,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 02: Interact, Tripped (Hufton)"] = {
1278869,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 03: Interact, Tripped (Hufton)"] = {
1278870,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 04: Interact, Tripped (Hufton)"] = {
1278871,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 05: Interact, Tripped (Hufton)"] = {
1278872,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 03: Interact, Untripped (Hufton)"] = {
1278873,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 04: Interact, Untripped (Hufton)"] = {
1278874,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 05: Interact, Untripped (Hufton)"] = {
1278875,
},
["[DNT] Create Area Trigger"] = {
1278876,
1284178,
},
["Ensemble: Gewänder des Tieftauchers"] = {
1278883,
},
["Ensemble: Gewandung des Überflusses"] = {
1278884,
},
["[DNT] Chloe Test"] = {
1278885,
},
["Traumführer"] = {
1278886,
1278914,
1292031,
},
["[PH] Hara'ti Set - Yellow"] = {
1278887,
},
["[PH] Hara'ti Set - Blue"] = {
1278888,
},
["[DNT] Chloe Test 2"] = {
1278889,
},
["Energierohr: Explosion"] = {
1278890,
},
["Herzhafte Silbermondparade"] = {
1278895,
},
["Herzhaftes blühendes Festmahl"] = {
1278909,
},
["Außerhalb der Begrenzung (Teleporteffekt)"] = {
1278911,
},
["Außerhalb der Begrenzung (Auslöser)"] = {
1278912,
},
["Herzhaftes Potpourri der Quel'dorei"] = {
1278915,
},
["[DNT] Skip Eversong Intro - Flag Campaign"] = {
1278916,
},
["Herzhafte Harandarfeier"] = {
1278929,
},
["Wie Spielercharakter aussehen"] = {
1278961,
},
["[DNT] Reuse"] = {
1278962,
},
["Transportmittel wie Spielercharakter aussehen lassen"] = {
1278966,
},
["Erschütterndes Kreischen"] = {
1278970,
},
["[DNT] Random Arcane Charge - Large"] = {
1278971,
},
["[DNT] Prop Hunt: Spellbreaker Outfit On Vehicle"] = {
1278973,
},
["[DNT] Prop Hunt: Mage-Hunter Outfit On Vehicle"] = {
1278976,
},
["[DNT] Prop Hunt: Arcane Ranger Outfit On Vehicle"] = {
1278977,
},
["[DNT] Loa Blessings - Hook"] = {
1278980,
},
["[DNT] Talking Head: ZA Scenario C2 S3"] = {
1278981,
},
["Ersatzziel festlegen"] = {
1278993,
1297518,
},
["[DNT] [AUTOGEN] Collect DR_DRAENEI_HOLORUNES02.M2 - Do not use - duplicate"] = {
1278996,
},
["Auge von Acherus sammeln"] = {
1278997,
},
["Feuerprobenvotivständer sammeln"] = {
1278998,
},
["Trainingsattrappe der Amani sammeln"] = {
1278999,
},
["Leyhellsehen"] = {
1279026,
},
["[DNT] Housing - Treasure Spawned - Alliance"] = {
1279027,
},
["[DNT] Housing - Treasure Spawned - Horde"] = {
1279048,
},
["Energiegeladenes Fass"] = {
1279049,
},
["[DNT] Cancel Treasure Aura - Horde"] = {
1279060,
},
["Splitter von Dundun!"] = {
1279071,
},
["Banner der Verschlingenden Schar"] = {
1279076,
},
["[DNT] Force Resurrection"] = {
1279077,
},
["[DNT] Attack Ethereal"] = {
1279101,
1279105,
},
["Ulan beschwören"] = {
1279107,
1280056,
1280072,
1280094,
1289574,
},
["Aktiver Tunnel"] = {
1279108,
},
["Null Zone Ramp - Sound Only"] = {
1279111,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Interact Spell"] = {
1279112,
},
["[DNT] Hookshot Landing"] = {
1279113,
},
["Ulansprung"] = {
1279114,
},
["[DNT] Altar Empowered"] = {
1279115,
1279116,
1279117,
1279119,
},
["Geläuterte Pein"] = {
1279118,
1285770,
1285772,
1285774,
1285775,
1289759,
1289788,
1290103,
1322419,
},
["Leyfestmahl"] = {
1279121,
},
["[DNT] Convert Accolade Fragments to Field Accolades"] = {
1279122,
},
["Thalassischer Alchemieschutzanzug"] = {
1279123,
},
["Thalassische Kochmütze"] = {
1279124,
},
["Thalassische Verzaubererhaube"] = {
1279125,
},
["Thalassische Kräuterkundlergugel"] = {
1279128,
},
["Thalassische Schneiderkluft"] = {
1279129,
},
["Channel: Confused Sleep (With Aggro Change) - Breath"] = {
1279139,
},
["Maskenbegleiter"] = {
1279144,
},
["Start Event + Cast Summon [DNT]"] = {
1279160,
},
["[DNT] Cancel Treasure Aura - Alliance"] = {
1279182,
},
["Sandsteinpanzer"] = {
1279185,
1279224,
1280163,
},
["Entzückender Sadismus"] = {
1279189,
1279208,
1279211,
1279216,
},
["Convo if Condition Met [DNT]"] = {
1279192,
},
["[DNT] Hookshot Landing Knockback and Parachute"] = {
1279199,
},
["Rampengebietsauslöser"] = {
1279201,
},
["[DNT] Force Abandon Breadcrumb"] = {
1279210,
},
["Leiche abwerfen"] = {
1279213,
},
["[DNT] Hookshot"] = {
1279217,
},
["[DNT] 1. Maintain Skiff Summon"] = {
1279220,
1290761,
},
["[DNT] 2. Skiff Summon"] = {
1279222,
1290762,
},
["Leichenabwurf"] = {
1279223,
1279236,
1279240,
1279242,
},
["Allied Race Unlock Widget (DNT)"] = {
1279228,
},
["[DNT] Pick Up Basket"] = {
1279243,
},
["[DNT] Na'jini Back Explosives"] = {
1279245,
},
["Den Kosmos nutzen"] = {
1279247,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Tags"] = {
1279277,
},
["[DNT] Zandelvari"] = {
1279278,
1282671,
},
["[DNT] Tekkan's Mine"] = {
1279279,
},
["Verzierten elfischen Ofen sammeln"] = {
1279319,
},
["Gefolgt vom Bösen"] = {
1279344,
},
["[DNT] Arcane Dome - Miniboss"] = {
1279349,
},
["Heraufbeschworener Alptraum"] = {
1279350,
},
["Ritualstätte"] = {
1279351,
},
["Steingeschmiedeter Wächter"] = {
1279352,
},
["Wahnsinnserweckende Tentakel"] = {
1279353,
},
["Zerschmetternde Leere"] = {
1279354,
1279437,
},
["Heimsuchende Schatten"] = {
1279355,
},
["Toxische Bindung"] = {
1279357,
1279991,
1286190,
1309344,
},
["Teleport - Parhelion Plaza (DNT)"] = {
1279358,
},
["Teleport - Torment's Rise (DNT)"] = {
1279359,
},
["Teleport - The Darkway (DNT)"] = {
1279360,
1310169,
1310170,
1310171,
},
["Teleport - Shadowguard Point (DNT)"] = {
1279361,
},
["Teleport - Sunkiller Sanctum (DNT)"] = {
1279362,
},
["Teleport - The Gulf of Memory (DNT)"] = {
1279363,
},
["Teleport - The Grudge Pit (DNT)"] = {
1279364,
},
["Teleport - Atal'Aman (DNT)"] = {
1279365,
},
["Teleport - Twilight Crypts (DNT)"] = {
1279366,
},
["Teleport - Collegiate Calamity (DNT)"] = {
1279367,
},
["Teleport - The Shadow Enclave (DNT)"] = {
1279368,
},
["Teleport - Silvermoon City Delves Hub (DNT)"] = {
1279369,
},
["Generische Aura"] = {
1279370,
},
["[DNT] Dead Add Visual Area Trigger"] = {
1279372,
1279373,
},
["Blauflammenkronleuchter der Amani sammeln"] = {
1279374,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome02_Open.m2"] = {
1279375,
},
["Verzierten kosmischen Tisch sammeln"] = {
1279376,
},
["Lagerfeuergrill der Klingenschlucht sammeln"] = {
1279377,
},
["Strohballen der Gründerspitze sammeln"] = {
1279378,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Spawn Spell"] = {
1279381,
},
["[DNT] Voidling Progress"] = {
1279385,
},
["Eiserne Kerzenscheinlaterne sammeln"] = {
1279396,
},
["Beast Master Warning [DNT]"] = {
1279398,
},
["[DNT] Lootable Offering Visual"] = {
1279403,
},
["[DNT] Start Convo"] = {
1279406,
},
["Verfluchte Präsenz"] = {
1279409,
1282280,
1303790,
},
["Wutanfalltimer"] = {
1279411,
},
["[DNT]Start"] = {
1279415,
1279416,
},
["[DNT] FlyChannelCastOmni"] = {
1279421,
},
["Pilzgebräu tragen"] = {
1279438,
},
["[DNT] Voidling Shader"] = {
1279439,
},
["Cosmetic - TRIBUTE - Jeff Liu - Jheff's Fel Soul Shards [DNT]"] = {
1279442,
},
["Pilzgebräu"] = {
1279443,
},
["Verbesserte Geheimtechnik"] = {
1279444,
},
["[DNT] Teleport Conditional"] = {
1279445,
},
["[DNT] Landlord Shield Attach"] = {
1279457,
},
["Dunkelspeersprint"] = {
1279458,
},
["Iris der Auslöschung"] = {
1279463,
1280914,
1282016,
1282017,
1286407,
},
["[DNT] Cancel Scrying Auras + Leave Vehicle"] = {
1279465,
},
["[DNT] Marker"] = {
1279466,
},
["[DNT] Flag Optional Objectives"] = {
1279501,
},
["Niskarische Methoden"] = {
1279510,
},
["Die Leere füttern"] = {
1279511,
1299724,
},
["[DNT] Flag Level Up Campaign"] = {
1279520,
1279948,
},
["Augenkontrakt"] = {
1279521,
},
["Nach Arator"] = {
1279525,
},
["[DNT] Arcane Dome - Summoned Collision"] = {
1279583,
},
["8438"] = {
1279585,
},
["Gabelung"] = {
1279590,
1279592,
1279624,
},
["[DNT] Arcane Dome - Miniboss - Summoned Collision"] = {
1279595,
},
["Rune der leerenberührten Kugeln"] = {
1279596,
1286690,
1286716,
1286721,
1287255,
1287256,
1287257,
1287258,
1287285,
1287286,
1287287,
1287288,
1287289,
},
["Rune der Selbstheilung"] = {
1279603,
1287908,
},
["Rune der leerenbesudelten Hülle"] = {
1279604,
1287955,
},
["Rune der luchsartigen Reflexe"] = {
1279605,
1287978,
},
["Rune der kritischen Macht"] = {
1279609,
1287772,
},
["Rune des brennenden Tempos"] = {
1279610,
1287774,
},
["Rune der meisterhaften Gerissenheit"] = {
1279612,
1287771,
},
["Rune des vielseitigen Kriegers"] = {
1279613,
1287770,
},
["Rune der Überladung"] = {
1279614,
},
["Rune der Restenergie"] = {
1279615,
},
["Rune der Echos"] = {
1279616,
1289063,
1303048,
1303071,
},
["[DNT] Bounds"] = {
1279617,
},
["[DNT] Toss Battery - Impact Step Credit Check"] = {
1279618,
},
["Was zu sagen"] = {
1279619,
},
["Cosmetic - Arcane Teleport In"] = {
1279621,
1295591,
},
["Blutige Reflexion"] = {
1279633,
1279656,
},
["Jin'dan sagt"] = {
1279658,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain03.M2"] = {
1279660,
},
["Eleganten Elfenbrunnen sammeln"] = {
1279661,
},
["Stall des üppigen Gartens sammeln"] = {
1279662,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Candelabra01.m2"] = {
1279663,
},
["Geläuterte volkstümliche Kerze sammeln"] = {
1279664,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_Chair_Dining_Small01.M2"] = {
1279665,
},
["Schattenspeerkämpfer"] = {
1279668,
},
["Gebietstotem der Amani sammeln"] = {
1279670,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Anvil01.m2"] = {
1279671,
},
["Offene Leerenelfendeckenrolle sammeln"] = {
1279672,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_WeaponRack01.m2"] = {
1279673,
},
["Goldenen Zaun des strahlenden Spähers sammeln"] = {
1279674,
},
["Überladene Manazelle tragen"] = {
1279687,
1279689,
},
["Hydriert"] = {
1279691,
1280337,
},
["Portalerzeugung"] = {
1279693,
},
["Portal zu den Westlichen Pestländern"] = {
1279696,
},
["[DNT] Skip Midnight Intro - Flag Campaign - No Teleport"] = {
1279707,
},
["Kammerseuche"] = {
1279708,
},
["[DNT] Soridormi Skip Fx"] = {
1279709,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Spawn Spell"] = {
1279712,
},
["12.1 Delves - All - Fungal Pharmacon: Spawn Spell"] = {
1279713,
},
["Von Leerensturmgeschützen anvisiert"] = {
1279714,
1279716,
},
["Grof über Zul'jan"] = {
1279718,
},
["[DNT] Create Rune Object"] = {
1279720,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Summon"] = {
1279722,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Team Hide Time"] = {
1279723,
},
["[DNT] Flavor - Holding Rubble"] = {
1279724,
1283078,
},
["[DNT] Boss Room"] = {
1279731,
1280876,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spell Visual"] = {
1279734,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell"] = {
1279749,
},
["Tokka über die Vermissten"] = {
1279759,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [1] NO WORLD TEXT"] = {
1279762,
},
["Fluch des Reißzahns"] = {
1279766,
},
["[DNT] Conditional Event"] = {
1279771,
1279773,
1279956,
},
["[DNT] Tum Ook Rejected"] = {
1279772,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - YOU WIN"] = {
1279774,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - YOU LOST"] = {
1279775,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - IT'S A TIE"] = {
1279778,
},
["[DNT] 12.0 Prey First Four Hunts Bonus Anguish"] = {
1279779,
},
["Maintain Aura: Farstrider Scout [DNT]"] = {
1279780,
},
["Dringende Nachricht der Späherin der Weltenwanderer"] = {
1279788,
},
["Cosmetic - TRIBUTE - Jeff Liu - Fel Channel [DNT]"] = {
1279794,
},
["Wurfhakenfallschirm"] = {
1279801,
},
["Kanalisieren: Strangulieren"] = {
1279803,
},
["Necro Explosion - Destroyed [DNT]"] = {
1279804,
},
["Orweyna's Beam [DNT]"] = {
1279806,
},
["Liadrin's Beam [DNT]"] = {
1279807,
},
["KC: Scroll Collected (DNT)"] = {
1279808,
},
["Mara'kor sagt"] = {
1279814,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_Spear01.m2"] = {
1279815,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_Barracks_WoodBenchSmall.M2"] = {
1279816,
},
["[DNT]Player Check"] = {
1279817,
},
["[DNT]Player Check Ping"] = {
1279818,
},
["Blockeraura abbrechen"] = {
1279821,
},
["[DNT] emote proc aura"] = {
1279913,
1282574,
},
["[DNT] emote ping"] = {
1279914,
},
["[DNT] Damaged Fence Visuals"] = {
1279915,
},
["[DNT] Interact Sparkles (<20 yds)"] = {
1279916,
},
["[DNT] Skip Midnight Intro - Push Adventuring Quest"] = {
1279932,
},
["Trommel"] = {
1279933,
},
["Inspiration der Ahnen"] = {
1279935,
},
["Portal zum Dunkelspeerrennen"] = {
1279936,
},
["[DNT] Soridormi Lounging"] = {
1279937,
},
["Haranir - WA Carry Vine (Upper Body Anim Kit) [DNT]"] = {
1279943,
},
["[DNT] Intro Skip - Soridormi - Cover"] = {
1279944,
},
["[DNT] Level Up Skip - Soridormi - Cover"] = {
1279946,
},
["Beschafft Leylinienfokussierer zur Aktivierung"] = {
1279951,
},
["Knorpelige Extraktion"] = {
1279953,
1287683,
},
["Wachposten"] = {
1279959,
1279960,
},
["[DNT] Create Cure"] = {
1279962,
},
["[DNT] Z4 Scouting Map Breadcrumb Complete"] = {
1279963,
},
["Schätze der Tiefen"] = {
1279964,
},
["Entgiftender Wickel"] = {
1279975,
},
["Enter Follower Dungeon [DNT]"] = {
1279984,
},
["Seed of Corruption Is Out [DNT]"] = {
1279998,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Your Hide Time"] = {
1279999,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - TagsTest"] = {
1280000,
},
["[DNT] Orweyna Healing"] = {
1280005,
},
["Sit (Chair) + Floating Wine [DNT]"] = {
1280014,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Tags - Your Personal"] = {
1280019,
},
["Kastenschlüsselkleber"] = {
1280020,
},
["Player Checker [DNT]"] = {
1280025,
1280026,
},
["Kosmischer Panzer"] = {
1280035,
},
["[DNT] Venom  Creation - Fire"] = {
1280037,
},
["Mentor verraten"] = {
1280042,
},
["Play StayAwhile LOA - 2 [DNT]"] = {
1280058,
},
["Play StayAwhile LOA - 1 [DNT]"] = {
1280059,
},
["Enter Follower Dungeon - Maisara Caverns [DNT]"] = {
1280060,
},
["Göttliche Geschosse"] = {
1280062,
},
["Dunkelspeersprinter"] = {
1280078,
1280079,
},
["Magnostatische Aufladung"] = {
1280095,
},
["12.1 Delves - DevouringHost01 - V04 - Impenetrable Poison: Spawn Spell"] = {
1280097,
},
["Gaben"] = {
1280098,
},
["Truppen versammeln"] = {
1280103,
},
["Wuchtiges Fragment"] = {
1280106,
1280107,
1280113,
1280119,
1280125,
},
["[DNT] Fixate on Pit"] = {
1280108,
1280111,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Stuns - Your Personal"] = {
1280110,
},
["Nur der Kopf"] = {
1280114,
},
["[DNT] Talking Head: Scenario C2 S3"] = {
1280123,
},
["Regenbogenspur"] = {
1280126,
},
["12.1 Delves - DevouringHost01 - V04 - Impenetrable Poison: Spawn Spell, Large"] = {
1280129,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 5 stacks)"] = {
1280141,
},
["[DNT] Venom  Creation - Shadow"] = {
1280142,
},
["Ofis Flammenfamiliar"] = {
1280143,
},
["Ofis Flammenfamiliar beschwören"] = {
1280144,
},
["Hover Bob [DNT]"] = {
1280145,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 10  stacks)"] = {
1280148,
},
["Schamanenheilung der Amani"] = {
1280151,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 20  stacks)"] = {
1280152,
},
["Knorpelige Extraktion (Maskenversion)"] = {
1280153,
},
["Ofimaske anpingen"] = {
1280154,
},
["Ofi Mask Goes HAM [DNT]"] = {
1280156,
},
["[DNT] Cancel SAW In Progress Aura"] = {
1280157,
},
["Ätzendes Zerschmettern"] = {
1280161,
1280534,
},
["12.0.5 Prop Hunt - Reward Chest - Base"] = {
1280164,
},
["Weissagungen im Überfluss"] = {
1280165,
},
["Trollschriftrolle des Regenbogenrollens"] = {
1280169,
},
["Regenbogenrollen"] = {
1280170,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large"] = {
1280171,
},
["Giftlache von Ula'tek"] = {
1280182,
},
["Sandgestrahlt"] = {
1280187,
},
["Heimtückische Explosion"] = {
1280189,
1280199,
1286872,
},
["Schnappt sie..."] = {
1280190,
},
["Zul'jan - Post Cinematic"] = {
1280200,
},
["[Test ] Death Visual"] = {
1280204,
},
["Sprunghafte Anmut"] = {
1280206,
1280207,
1280208,
1280209,
1280210,
1284987,
1284989,
},
["Geläuterten Elfenspiegel sammeln"] = {
1280260,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bed_Small01.M2"] = {
1280261,
},
["[DNT] Have Bees"] = {
1280272,
},
["Blumenfunken"] = {
1280273,
},
["[DNT] Need Bees"] = {
1280277,
},
["[DNT] Bee Hint"] = {
1280279,
},
["Taxi starten"] = {
1280280,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Periodic > Missile > Summon"] = {
1280283,
},
["[DNT] Magnostatic Charge Share (current target - 5 stacks)"] = {
1280284,
},
["Nebellinie"] = {
1280297,
},
["[DNT] Build Hex Brazier"] = {
1280303,
},
["Düsterer Hieb"] = {
1280304,
},
["Banner der Fünf Sonnenaufgänge sammeln"] = {
1280311,
},
["Wagnis des Raubtiers"] = {
1280905,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Bookshelf01_filled.M2"] = {
1280312,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Chandelier02.m2"] = {
1280313,
},
["Ritualmonolith von Ula'tek sammeln"] = {
1280314,
},
["Fokus des Giftgelehrten sammeln"] = {
1280315,
},
["[DNT] Murloc Wave Mythic"] = {
1280321,
},
["[DNT]Summon 5 Mythic"] = {
1280323,
},
["[DNT]Summon mythic fish"] = {
1280324,
},
["Ruhmstufe beim Amanistamm"] = {
1280327,
},
["Ruhmstufe bei den Hara'ti"] = {
1280328,
},
["Ruhmstufe bei der Singularität"] = {
1280329,
},
["[DNT] Take Incense"] = {
1280334,
},
["Portal zum großen Rennen von Gnomeregan"] = {
1280335,
},
["Test Item [DNT] - Apply Poison - DISPEL TYPE"] = {
1280385,
},
["[DNT] Bloodied Corpse"] = {
1280391,
},
["Strahlendes Zerschmettern"] = {
1280394,
},
["Test Item [DNT] - If X is poisoned"] = {
1280395,
},
["Spell Visual"] = {
1280396,
},
["Test Item [DNT] - While X is poisoned - Buff"] = {
1280397,
},
["Test Item [DNT] - While X is poisoned"] = {
1280398,
},
["Dämmerzertrümmern"] = {
1280401,
},
["Test Item [DNT] - When X is poisoned - DISPEL TYPE and Label Script"] = {
1280402,
},
["Test Item [DNT] - Apply Poison - Label"] = {
1280403,
},
["Test Item [DNT] - When X is poisoned - Label"] = {
1280404,
},
["Schleimplosion"] = {
1280415,
1280422,
},
["Test Item [DNT] - Dispelling a poison from X - DISPEL TYPE"] = {
1280416,
},
["Test Item [DNT] - Dispelling a poison from X - Label"] = {
1280417,
},
["Test Item [DNT] - When X has poison dispelled - Dummy Tracker"] = {
1280420,
},
["Test Item [DNT] - When X has poison dispelled"] = {
1280421,
},
["[DNT] Construction Placement Visual State with Requirement Calls"] = {
1280426,
},
["Neurale Stummschaltung"] = {
1280436,
},
["Bosswarnung – Kritisch"] = {
1280439,
},
["Bosswarnung – Mittel"] = {
1280440,
},
["Bosswarnung – Gering"] = {
1280441,
},
["[DNT] Charter Complete"] = {
1280446,
},
["Gnomatischer Projektor"] = {
1280448,
1280615,
},
["[DNT] Grant Kill Credit To Self - Turn in Hen"] = {
1280450,
},
["jktest1a"] = {
1280454,
},
["'Holz finden' lernen"] = {
1280456,
},
["Packender Schlund"] = {
1280458,
1280459,
1280463,
1280464,
1283925,
1283971,
},
["Bereit zu rollen"] = {
1280462,
},
["Trollrolle"] = {
1280465,
},
["[DNT] slip ping - current target"] = {
1280466,
},
["Mood - Inky Blackness [DNT]"] = {
1280480,
},
["Verbindung nach Xoroth"] = {
1280482,
},
["[DNT] Construction Area Trigger [Special Action Button]"] = {
1280489,
},
["Baut!"] = {
1280491,
1280869,
1280884,
},
["[DNT] Construction Special Action Aura"] = {
1280492,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain02.M2"] = {
1280493,
},
["Geläuterte Kaldoreikerze sammeln"] = {
1280494,
},
["[DNT] Mood Decor - NONE"] = {
1280495,
},
["[DNT] Mood Decor - 1 - Inky Black"] = {
1280496,
},
["[DNT] Mood Decor - 2 - Stinky Bright"] = {
1280497,
},
["[DNT] Mood Decor Player Choice"] = {
1280498,
},
["Mood - Stinky Brightness [DNT]"] = {
1280499,
},
["Void-Festered Wounds [DNT]"] = {
1280528,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Waves - Caustic Crush: Area Trigger + Sound"] = {
1280535,
},
["Umhang des Schmugglers"] = {
1280541,
},
["Tuch des Silbermondagenten"] = {
1280542,
},
["Cape des Spähers"] = {
1280543,
},
["Bestickte Bedeckung des Weltenwanderers"] = {
1280544,
},
["Blutgehärtetes Cape"] = {
1280545,
},
["Schleier des Zauberbrechers"] = {
1280546,
},
["Waffe polieren"] = {
1280547,
},
["Vorhut des Lichts"] = {
1280554,
},
["Vorratstruhe"] = {
1280556,
},
["Widerwärtiger Stinkstrunk"] = {
1280560,
},
["Improvisierte Konstruktion"] = {
1280562,
},
["[DNT] BCT Lines"] = {
1280567,
},
["Test: Kosmischen Panzer entfernen"] = {
1280588,
},
["[DNT] Cosmetic - Anim Kit"] = {
1280589,
},
["Area Trigger + Spell Visual"] = {
1280593,
},
["Gasthauskrug"] = {
1280595,
},
["[DNT] Endeavor Available - Alliance"] = {
1280596,
},
["[DNT] Endeavor Available - Horde"] = {
1280597,
},
["Verringerte Gesundheit"] = {
1280600,
},
["Gnomische Projektion"] = {
1280607,
},
["[DNT] 12.0 - Housing - Endeavors - Available - Steward FX (RPS)"] = {
1280608,
},
["Ornat des Silbersonnenabkommens"] = {
1280609,
},
["Mojoteleport"] = {
1280612,
},
["[DNT] Gnome More Please"] = {
1280620,
},
["Alex Test Aura [DNT]"] = {
1280621,
},
["Einfacher Becher"] = {
1280627,
},
["[DNT] Fall"] = {
1280628,
},
["Taucher - ABBRECHEN/ZURÜCKSETZEN Punkte"] = {
1280630,
},
["Bereit zu explodieren!"] = {
1280640,
},
["Gnomenkraft!"] = {
1280642,
1283443,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7SR_SteppingStone_B01.M2 - duplicate do not use"] = {
1280650,
},
["Entkräftende Salve"] = {
1280659,
},
["Dunkelblickpräsenz"] = {
1280663,
},
["Festgenagelt!"] = {
1280668,
},
["[DNT] Mood Decor - 3 - Sunset"] = {
1280671,
},
["Cosmetic - TRIBUTE - Doug Jacobs - Hold Mug [DNT]"] = {
1280730,
},
["Cosmetic - TRIBUTE - Doug Jacobs - Drink [DNT]"] = {
1280731,
},
["Mood - Sunset [DNT]"] = {
1280732,
},
["Netherpanzerung"] = {
1280733,
1280940,
},
["Galaktischer Lack des Eroberers"] = {
1280759,
},
["Galaktische Lackfarbe des Eroberers"] = {
1280764,
},
["Gletscherkälte"] = {
1280779,
},
["Zertrümmernder Gletscher"] = {
1280780,
},
["[DNT] Mood Decor - 4 - Midnight"] = {
1280782,
},
["Mood - Midnight [DNT]"] = {
1280783,
},
["[DNT] Random Chat - Targeted - Positive"] = {
1280798,
},
["[DNT] Ook Off"] = {
1280822,
},
["[DNT] Tum Ook Transform"] = {
1280823,
},
["[DNT] Frustrated"] = {
1280824,
},
["[DNT] Recently Rejected Tum"] = {
1280825,
},
["[dnt] Surge Visuals"] = {
1280847,
},
["Lose Strohhalme sammeln"] = {
1280848,
},
["Raffinierter Kelch"] = {
1280849,
},
["Schwerer Krug"] = {
1280850,
},
["Bambustablett"] = {
1280851,
},
["Zorn der Schlangenmutter"] = {
1280852,
1282454,
},
["Dekorativer Käse"] = {
1280855,
},
["Mit Sporen infizierter Leichnam"] = {
1280864,
1280883,
},
["Foliant des Historikers"] = {
1280865,
},
["[DNT] Drowned"] = {
1280867,
},
["Zaubernden entführen"] = {
1280870,
},
["Toxischer Erguss"] = {
1280871,
1280881,
1286982,
1286984,
1289523,
1289543,
1289553,
1291440,
1291497,
},
["Leerenregeneration"] = {
1280880,
},
["[DNT] Boss Defeated"] = {
1280890,
},
["[DNT]Remove trigger"] = {
1280894,
},
["[DNT] End the Phase"] = {
1280898,
},
["[DNT] Hanging"] = {
1280899,
1280932,
},
["[DNT] One Health"] = {
1280900,
},
["[DNT] Noot Mounts"] = {
1280901,
},
["[DNT] Vines"] = {
1280902,
1280903,
1280933,
1280944,
1280945,
},
["Ertränkender Salzschaum"] = {
1280907,
1281536,
1281537,
1281540,
1281542,
1281544,
1281663,
1293473,
},
["[DNT]Despicable Putristalk"] = {
1280909,
},
["Argentumbezwingertrophäe für den Traumriss sammeln"] = {
1280916,
},
["Argentumbezwingertrophäe für den Marsch auf Quel'Danas sammeln"] = {
1280917,
},
["Wunde der Schattenklinge"] = {
1280919,
},
["[DNT] On Complete"] = {
1280920,
},
["Update Zone Aura [DNT]"] = {
1280921,
},
["Gabe des Elans"] = {
1280923,
1280924,
1280925,
},
["Leichter Regenschauer"] = {
1280926,
},
["[DNT] Build! Special Action Highlight"] = {
1280927,
},
["Ausbildungshandbuch der Blutritter"] = {
1280929,
},
["Buchband des Knappen der Silbernen Hand"] = {
1280930,
},
["Schlängelschritt"] = {
1280936,
},
["[DNT] Construction Area Trigger [Empty]"] = {
1280937,
},
["[DNT] Bound"] = {
1280941,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_SecretDoor03.M2"] = {
1280942,
},
["Eagle Glyph Green [DNT]"] = {
1280943,
},
["[DNT] Create Conversation Trigger"] = {
1280947,
},
["Wave Event Convo A [DNT]"] = {
1280948,
},
["Kaiserlicher Krug"] = {
1280950,
},
["[DNT] Strangulate"] = {
1280954,
},
["[DNT]Despawn Visual"] = {
1280955,
},
["[DNT] Talking Head: ZA Scenario C4 S3"] = {
1280956,
},
["[DNT] Vine Strangle"] = {
1280957,
},
["[DNT] Kill Self"] = {
1280959,
},
["Haltung bewahren"] = {
1280961,
},
["Robuste Spitze sammeln"] = {
1280962,
},
["Elegante Spitze sammeln"] = {
1280964,
},
["Extravaganten Schornstein sammeln"] = {
1280965,
},
["Glockenschornstein sammeln"] = {
1280966,
},
["Robusten geflügelten Schornstein sammeln"] = {
1280967,
},
["Königlichen Schornstein sammeln"] = {
1280968,
},
["Geflügelten Schornstein sammeln"] = {
1280969,
},
["Gewölbte Gaube sammeln"] = {
1280970,
},
["Königliche Gaube sammeln"] = {
1280971,
},
["Königliches Phönixfenster sammeln"] = {
1280972,
},
["Gewölbtes Phönixfenster sammeln"] = {
1280973,
},
["Schlichten Eingang sammeln"] = {
1280974,
},
["Prachtvollen Eingang sammeln"] = {
1280975,
},
["Eleganten Eingang sammeln"] = {
1280976,
},
["Gewölbtes Dach sammeln"] = {
1280977,
1280984,
1280991,
1281073,
1281074,
1281075,
1281078,
1281081,
1281087,
1281088,
1281089,
1281090,
1281091,
1281107,
1281108,
1281109,
1281110,
1281111,
},
["Graviertes sammeln"] = {
1280978,
1280989,
1280990,
},
["Facettiertes Dach sammeln"] = {
1280979,
1280985,
1280994,
1281066,
1281067,
1281068,
1281071,
1281072,
1281082,
1281083,
1281084,
1281085,
1281086,
1281102,
1281103,
1281104,
1281105,
1281106,
},
["Kunsthandwerk sammeln"] = {
1280980,
1280986,
1280995,
},
["Torbögen sammeln"] = {
1280981,
1280987,
1280993,
},
["Gestuftes Dach sammeln"] = {
1280982,
1280983,
1281003,
1281061,
1281062,
1281063,
1281064,
1281065,
1281092,
1281093,
1281094,
1281095,
1281096,
1281097,
1281098,
1281099,
1281100,
1281101,
},
["Filigranes Fenster sammeln"] = {
1280996,
},
["Pflanzkastenfenster sammeln"] = {
1280997,
},
["Flügelfenster sammeln"] = {
1280998,
},
["Elegante Gaube sammeln"] = {
1280999,
},
["Einfache Spitze sammeln"] = {
1281000,
},
["Facettierte Spitze sammeln"] = {
1281001,
},
["Gewölbte Spitze sammeln"] = {
1281002,
},
["Gewölbtes Phönixfenster - Pflaumenfarben sammeln"] = {
1281004,
},
["Königliches Phönixfenster - Pflaumenfarben sammeln"] = {
1281005,
},
["Gewölbtes Phönixfenster - Dunkelgrau sammeln"] = {
1281006,
},
["Königliches Phönixfenster - Dunkelgrau sammeln"] = {
1281007,
},
["Gewölbtes Phönixfenster - Smaragdgrün sammeln"] = {
1281008,
},
["Königliches Phönixfenster - Smaragdgrün sammeln"] = {
1281009,
},
["Gewölbtes Phönixfenster - Meeresblau sammeln"] = {
1281011,
},
["Königliches Phönixfenster - Meeresblau sammeln"] = {
1281012,
},
["Rustikaler Becher"] = {
1281013,
},
["Gewölbtes Phönixfenster - Saphirblau sammeln"] = {
1281014,
},
["Königliches Phönixfenster - Saphirblau sammeln"] = {
1281015,
},
["Königliche Gaube - Pflaumenfarben sammeln"] = {
1281016,
},
["Königliche Gaube - Dunkelgrau sammeln"] = {
1281017,
},
["Königliche Gaube - Smaragdgrün sammeln"] = {
1281018,
},
["Königliche Gaube - Meeresblau sammeln"] = {
1281019,
},
["Königliche Gaube - Saphirblau sammeln"] = {
1281020,
},
["Gewölbte Spitze - Pflaumenfarben sammeln"] = {
1281021,
},
["Gewölbte Spitze - Dunkelgrau sammeln"] = {
1281022,
},
["Gewölbte Spitze - Smaragdgrün sammeln"] = {
1281023,
},
["Gewölbte Spitze - Meeresblau sammeln"] = {
1281024,
},
["Gewölbte Spitze - Saphirblau sammeln"] = {
1281025,
},
["Elegante Gaube - Pflaumenfarben sammeln"] = {
1281027,
},
["Gewölbte Gaube - Pflaumenfarben sammeln"] = {
1281028,
},
["Elegante Gaube - Dunkelgrau sammeln"] = {
1281029,
},
["Gewölbte Gaube - Dunkelgrau sammeln"] = {
1281030,
},
["Elegante Gaube - Smaragdgrün sammeln"] = {
1281031,
},
["Gewölbte Gaube - Smaragdgrün sammeln"] = {
1281032,
},
["Elegante Gaube - Meeresblau sammeln"] = {
1281033,
},
["Gewölbte Gaube - Meeresblau sammeln"] = {
1281034,
},
["Elegante Gaube - Saphirblau sammeln"] = {
1281035,
},
["Gewölbte Gaube - Saphirblau sammeln"] = {
1281036,
},
["Einfache Spitze - Pflaumenfarben sammeln"] = {
1281038,
},
["Facettierte Spitze - Pflaumenfarben sammeln"] = {
1281039,
},
["Robuste Spitze - Pflaumenfarben sammeln"] = {
1281040,
},
["Elegante Spitze - Pflaumenfarben sammeln"] = {
1281041,
},
["Einfache Spitze - Dunkelgrau sammeln"] = {
1281042,
},
["Facettierte Spitze - Dunkelgrau sammeln"] = {
1281043,
},
["Robuste Spitze - Dunkelgrau sammeln"] = {
1281044,
},
["Elegante Spitze - Dunkelgrau sammeln"] = {
1281045,
},
["Einfache Spitze - Smaragdgrün sammeln"] = {
1281046,
},
["Facettierte Spitze - Smaragdgrün sammeln"] = {
1281047,
},
["Sonnenschwingenjungtier"] = {
1281048,
},
["Robuste Spitze - Smaragdgrün sammeln"] = {
1281049,
},
["Elegante Spitze - Smaragdgrün sammeln"] = {
1281050,
},
["Einfache Spitze - Meeresblau sammeln"] = {
1281051,
},
["Facettierte Spitze - Meeresblau sammeln"] = {
1281052,
},
["Robuste Spitze - Meeresblau sammeln"] = {
1281053,
},
["Elegante Spitze - Meeresblau sammeln"] = {
1281054,
},
["Einfache Spitze - Saphirblau sammeln"] = {
1281056,
},
["Facettierte Spitze - Saphirblau sammeln"] = {
1281057,
},
["Robuste Spitze - Saphirblau sammeln"] = {
1281058,
},
["Elegante Spitze - Saphirblau sammeln"] = {
1281060,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones01.M2"] = {
1281076,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones02.M2"] = {
1281077,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones03.M2"] = {
1281079,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones04.M2"] = {
1281080,
},
["Eleganten Eingang - Pflaumenfarben sammeln"] = {
1281112,
},
["Eleganten Eingang - Dunkelgrau sammeln"] = {
1281113,
},
["Eleganten Eingang - Smaragdgrün sammeln"] = {
1281114,
},
["Eleganten Eingang - Meeresblau sammeln"] = {
1281115,
},
["Eleganten Eingang - Saphirblau sammeln"] = {
1281116,
},
["Prachtvollen Eingang - Pflaumenfarben sammeln"] = {
1281117,
},
["Prachtvollen Eingang - Dunkelgrau sammeln"] = {
1281118,
},
["Prachtvollen Eingang - Smaragdgrün sammeln"] = {
1281119,
},
["Prachtvollen Eingang - Meeresblau sammeln"] = {
1281120,
},
["Prachtvollen Eingang - Saphirblau sammeln"] = {
1281121,
},
["[DNT] Ping Ambush"] = {
1281122,
},
["Dunkle Schmelze"] = {
1281123,
1281131,
1281194,
},
["Steinschornstein - Muskat sammeln"] = {
1281125,
},
["Steinschornstein - Rostfarben sammeln"] = {
1281126,
},
["Steinschornstein - Meeresblau sammeln"] = {
1281127,
},
["Steinschornstein - Senffarben sammeln"] = {
1281128,
},
["Steinschornstein - Waldgrün sammeln"] = {
1281129,
},
["Metallschrotteingang - Muskat sammeln"] = {
1281130,
},
["Metallschrotteingang - Rostfarben sammeln"] = {
1281132,
},
["Metallschrotteingang - Meeresblau sammeln"] = {
1281133,
},
["Metallschrotteingang - Senffarben sammeln"] = {
1281134,
},
["Metallschrotteingang - Waldgrün sammeln"] = {
1281135,
},
["Zugbrückeneingang - Rostfarben sammeln"] = {
1281136,
},
["Zugbrückeneingang - Muskat sammeln"] = {
1281137,
},
["Zugbrückeneingang - Meeresblau sammeln"] = {
1281138,
},
["Zugbrückeneingang - Senffarben sammeln"] = {
1281139,
},
["Zugbrückeneingang - Waldgrün sammeln"] = {
1281140,
},
["Überdachten Eingang - Muskat sammeln"] = {
1281141,
},
["Überdachten Eingang - Rostfarben sammeln"] = {
1281142,
},
["Überdachten Eingang - Meeresblau sammeln"] = {
1281143,
},
["Überdachten Eingang - Senffarben sammeln"] = {
1281144,
},
["Überdachten Eingang - Waldgrün sammeln"] = {
1281145,
},
["Waldland sammeln"] = {
1281146,
1281149,
1281152,
},
["Verziertes sammeln"] = {
1281147,
1281150,
1281153,
},
["Stein sammeln"] = {
1281148,
1281151,
1281154,
},
["Waldlandschornstein - Lila sammeln"] = {
1281155,
},
["Waldlandschornstein - Muskat sammeln"] = {
1281156,
},
["Waldlandschornstein - Waldgrün sammeln"] = {
1281157,
},
["Waldlandschornstein - Pflaumenfarben sammeln"] = {
1281158,
},
["Waldlandschornstein - Meeresblau sammeln"] = {
1281159,
},
["Waldlandschornstein - Ockerfarben sammeln"] = {
1281160,
},
["Hohen Reliktschornstein - Lila sammeln"] = {
1281161,
},
["Hohen Reliktschornstein - Muskat sammeln"] = {
1281162,
},
["Hohen Reliktschornstein - Waldgrün sammeln"] = {
1281163,
},
["Hohen Reliktschornstein - Pflaumenfarben sammeln"] = {
1281164,
},
["Hohen Reliktschornstein - Meeresblau sammeln"] = {
1281165,
},
["Hohen Reliktschornstein - Ockerfarben sammeln"] = {
1281166,
},
["Rustikalen Schornstein - Lila sammeln"] = {
1281167,
},
["Rustikalen Schornstein - Muskat sammeln"] = {
1281168,
},
["Rustikalen Schornstein - Waldgrün sammeln"] = {
1281169,
},
["Rustikalen Schornstein - Pflaumenfarben sammeln"] = {
1281170,
},
["Rustikalen Schornstein - Meeresblau sammeln"] = {
1281171,
},
["Rustikalen Schornstein - Ockerfarben sammeln"] = {
1281172,
},
["Verzierten Schornstein - Lila sammeln"] = {
1281173,
},
["Verzierten Schornstein - Muskat sammeln"] = {
1281174,
},
["Verzierten Schornstein - Waldgrün sammeln"] = {
1281175,
},
["Verzierten Schornstein - Pflaumenfarben sammeln"] = {
1281176,
},
["Verzierten Schornstein - Meeresblau sammeln"] = {
1281177,
},
["Kritikalität"] = {
1281178,
1281184,
1284702,
},
["Verzierten Schornstein - Ockerfarben sammeln"] = {
1281179,
},
["Kurzen Reliktschornstein - Lila sammeln"] = {
1281180,
},
["Kurzen Reliktschornstein - Muskat sammeln"] = {
1281181,
},
["Kurzen Reliktschornstein - Waldgrün sammeln"] = {
1281182,
},
["Kurzen Reliktschornstein - Pflaumenfarben sammeln"] = {
1281183,
},
["Kurzen Reliktschornstein - Meeresblau sammeln"] = {
1281185,
},
["Kurzen Reliktschornstein - Ockerfarben sammeln"] = {
1281186,
},
["Waldlandeingang - Lila sammeln"] = {
1281187,
},
["Waldlandeingang - Muskat sammeln"] = {
1281188,
},
["Waldlandeingang - Waldgrün sammeln"] = {
1281189,
},
["Waldlandeingang - Ockerfarben sammeln"] = {
1281190,
},
["Waldlandeingang - Pflaumenfarben sammeln"] = {
1281191,
},
["Waldlandeingang - Meeresblau sammeln"] = {
1281192,
},
["Verzierten Eingang - Lila sammeln"] = {
1281193,
},
["Verzierten Eingang - Muskat sammeln"] = {
1281195,
},
["Verzierten Eingang - Waldgrün sammeln"] = {
1281196,
},
["Verzierten Eingang - Ockerfarben sammeln"] = {
1281197,
},
["Verzierten Eingang - Pflaumenfarben sammeln"] = {
1281198,
},
["Verzierten Eingang - Meeresblau sammeln"] = {
1281199,
},
["Rustikalen Eingang - Lila sammeln"] = {
1281200,
},
["Rustikalen Eingang - Muskat sammeln"] = {
1281201,
},
["Rustikalen Eingang - Waldgrün sammeln"] = {
1281202,
},
["Rustikalen Eingang - Ockerfarben sammeln"] = {
1281203,
},
["Rustikalen Eingang - Pflaumenfarben sammeln"] = {
1281204,
},
["Rustikalen Eingang - Meeresblau sammeln"] = {
1281205,
},
["Waldlanddach sammeln"] = {
1281206,
1281207,
1281208,
1281209,
1281210,
1281211,
1281224,
1281225,
1281226,
1281227,
1281228,
1281229,
1281242,
1281244,
1281245,
1281246,
1281247,
1281248,
},
["Verziertes Dach sammeln"] = {
1281212,
1281213,
1281214,
1281215,
1281216,
1281217,
1281230,
1281231,
1281232,
1281233,
1281234,
1281235,
1281249,
1281250,
1281251,
1281252,
1281253,
1281254,
},
["Rustikales Dach sammeln"] = {
1281218,
1281219,
1281220,
1281221,
1281222,
1281223,
1281236,
1281237,
1281238,
1281239,
1281240,
1281241,
1281255,
1281256,
1281257,
1281258,
1281259,
1281260,
},
["Waldlandgaube - Lila sammeln"] = {
1281261,
},
["Waldlandgaube - Muskat sammeln"] = {
1281262,
},
["Waldlandgaube - Waldgrün sammeln"] = {
1281263,
},
["Waldlandgaube - Ockerfarben sammeln"] = {
1281264,
},
["Waldlandgaube - Pflaumenfarben sammeln"] = {
1281265,
},
["Waldlandgaube - Meeresblau sammeln"] = {
1281266,
},
["Reliktgaube sammeln"] = {
1281267,
},
["Verzierte Gaube - Lila sammeln"] = {
1281268,
},
["Verzierte Gaube - Muskat sammeln"] = {
1281269,
},
["Verzierte Gaube - Waldgrün sammeln"] = {
1281270,
},
["Verzierte Gaube - Ockerfarben sammeln"] = {
1281271,
},
["Verzierte Gaube - Pflaumenfarben sammeln"] = {
1281272,
},
["Verzierte Gaube - Meeresblau sammeln"] = {
1281273,
},
["Waldlandturm - Lila sammeln"] = {
1281274,
},
["Waldlandturm - Muskat sammeln"] = {
1281275,
},
["Waldlandturm - Waldgrün sammeln"] = {
1281276,
},
["Waldlandturm - Ockerfarben sammeln"] = {
1281277,
},
["Waldlandturm - Pflaumenfarben sammeln"] = {
1281278,
},
["Waldlandturm - Meeresblau sammeln"] = {
1281279,
},
["Verzierten Holzturm - Lila sammeln"] = {
1281280,
},
["Verzierten Holzturm - Muskat sammeln"] = {
1281281,
},
["Verzierten Holzturm - Waldgrün sammeln"] = {
1281282,
},
["Verzierten Holzturm - Ockerfarben sammeln"] = {
1281283,
},
["Verzierten Holzturm - Pflaumenfarben"] = {
1281284,
},
["Verzierten Holzturm - Meeresblau sammeln"] = {
1281285,
},
["Rustikalen Steinturm - Lila sammeln"] = {
1281286,
},
["Rustikalen Steinturm - Muskat sammeln"] = {
1281287,
},
["Rustikalen Steinturm - Waldgrün sammeln"] = {
1281288,
},
["Rustikalen Steinturm - Ockerfarben sammeln"] = {
1281289,
},
["Rustikalen Steinturm - Pflaumenfarben sammeln"] = {
1281290,
},
["Rustikalen Steinturm - Meeresblau sammeln"] = {
1281291,
},
["Rustikalen Holzturm - Lila sammeln"] = {
1281292,
},
["Rustikalen Holzturm - Muskat sammeln"] = {
1281293,
},
["Rustikalen Holzturm - Waldgrün sammeln"] = {
1281294,
},
["Rustikalen Holzturm - Ockerfarben sammeln"] = {
1281295,
},
["Rustikalen Holzturm - Pflaumenfarben sammeln"] = {
1281296,
},
["Rustikalen Holzturm - Meeresblau sammeln"] = {
1281297,
},
["Verzierten Steinturm - Lila sammeln"] = {
1281298,
},
["Verzierten Steinturm - Muskat sammeln"] = {
1281299,
},
["Nalorakks Knurren"] = {
1281300,
},
["Verzierten Steinturm - Waldgrün sammeln"] = {
1281301,
},
["Verzierten Steinturm - Ockerfarben sammeln"] = {
1281302,
},
["Verzierten Steinturm - Pflaumenfarben sammeln"] = {
1281303,
},
["Verzierten Steinturm - Meeresblau sammeln"] = {
1281304,
},
["Waldlandfenster sammeln"] = {
1281305,
},
["Reliktfenster sammeln"] = {
1281306,
},
["Bogenfenster sammeln"] = {
1281307,
},
["Gitterfenster sammeln"] = {
1281308,
},
["Verziertes Fenster sammeln"] = {
1281309,
},
["[no visual][DNT] Target by iceGround within 30s"] = {
1281310,
},
["[no visual][DNT] Target by Calling within 30s"] = {
1281311,
},
["[no visual][DNT] Target by mythic bubble within 30s"] = {
1281312,
},
["Verstreute Strohhalme sammeln"] = {
1281321,
},
["Verwehte Strohhalme sammeln"] = {
1281322,
},
["Zertrampelte Strohhalme sammeln"] = {
1281323,
},
["Wandlaterne der Gründerspitze sammeln"] = {
1281324,
},
["Befestigte Gasthauslaterne sammeln"] = {
1281325,
},
["[DNT] After Teleport - Maintain Summon"] = {
1281327,
1281497,
},
["Rostiges Behältnis"] = {
1281328,
},
["Beschworene illusorische Verzierung: Blühendes Licht"] = {
1281332,
},
["Beschworene illusorische Verzierung: Umarmung der Natur"] = {
1281333,
},
["Beschworene illusorische Verzierung: Leerenberührt"] = {
1281334,
},
["Pergament herbeizaubern"] = {
1281335,
1281336,
1281337,
},
["[DNT]Water Higher out of combat"] = {
1281338,
},
["[DNT] Decimus LBR Transition VFX"] = {
1281339,
},
["Endloser Kodex des blühenden Lichts"] = {
1281342,
},
["[DNT] Play Scene + Send Event"] = {
1281344,
},
["[DNT] Despawn Decimus Clone"] = {
1281345,
},
["Endloser Kodex der Anmut der Natur"] = {
1281348,
},
["Endloser Kodex der Leerenberührten"] = {
1281349,
},
["[DNT] Cancel Convos + Cancel Cutscene Aura"] = {
1281350,
},
["Endlosen Kodex des blühenden Lichts sammeln"] = {
1281355,
},
["Endlosen Kodex der Anmut der Natur sammeln"] = {
1281356,
},
["Endlosen Kodex der Leerenberührten sammeln"] = {
1281357,
},
["Wave Event Convo B [DNT]"] = {
1281362,
},
["[DNT] Jungle Spore"] = {
1281366,
},
["[DNT] Tree B - Present Marker"] = {
1281370,
},
["In Leere getaucht"] = {
1281371,
1281375,
1287837,
},
["Wave Event Convo C [DNT]"] = {
1281384,
},
["Wave Event Convo F [DNT]"] = {
1281385,
},
["Boss Kill RP Event"] = {
1281387,
},
["Argentumbezwingertrophäe für die Leerenspitze sammeln"] = {
1281392,
},
["[DNT] Blue Armor"] = {
1281395,
},
["Uraltes Relikt"] = {
1281397,
1281398,
},
["TESTING VFX [DNT]"] = {
1281400,
},
["Leerraum"] = {
1281403,
1281404,
1281408,
},
["Tiefen der Vorsaison von Midnight"] = {
1281407,
1304440,
},
["[DNT] Diver Suit - Speed"] = {
1281414,
},
["[DNT] Red Armor"] = {
1281415,
},
["[DNT] Black Armor"] = {
1281416,
},
["[DNT] White Armor"] = {
1281417,
},
["[DNT] Green Armor"] = {
1281418,
},
["[DNT] Purple Armor"] = {
1281419,
},
["Leerenspeere"] = {
1281420,
1281423,
},
["Necro Explosion - Destroyed - Way Smaller [DNT]"] = {
1281422,
},
["Ritual Underway [DNT]"] = {
1281432,
},
["[DNT] Play Soundkit - Invite Guest Kill Credit Sound"] = {
1281433,
},
["Carrying items [DNT]"] = {
1281451,
},
["Trinkglas"] = {
1281452,
},
["Leerenausbrüche"] = {
1281453,
},
["Umbralschneide"] = {
1281468,
},
["Fel Channeling [DNT]"] = {
1281476,
},
["[DNT] Conversations"] = {
1281487,
1281492,
1281493,
1281494,
1281495,
1287239,
1288860,
},
["[DNT] Sitting"] = {
1281489,
},
["[DNT] Flower Invis Bunny FX"] = {
1281491,
},
["Kosmetisches Stück"] = {
1281498,
1281505,
1281507,
1281508,
1306322,
1306324,
1306326,
1306331,
},
["[DNT] Achievement - A Most Violent Loa"] = {
1281499,
},
["[DNT] Bee Pings Flowers"] = {
1281500,
},
["[DNT] Ping Star"] = {
1281501,
},
["[DNT] Flowers Pollinated Aura"] = {
1281502,
},
["[DNT] Flowers Pollinated Cover"] = {
1281504,
},
["Notschild"] = {
1281506,
},
["Raserei des Beschützers"] = {
1281509,
1281510,
1292350,
1292379,
1292380,
1292382,
1292386,
1292392,
1292413,
1292414,
1292415,
1292416,
1292418,
1292421,
1292422,
1292425,
1292472,
1292473,
},
["In die Hölle und zurück"] = {
1281511,
},
["[DNT] Give Ability - Command Lynx - Aura"] = {
1281514,
},
["Luchs befehligen"] = {
1281515,
},
["Leerenerfüllte Waffe"] = {
1281517,
1281760,
},
["Tang schleudern"] = {
1281521,
},
["Ascheschleier"] = {
1281528,
},
["Auslöschungsrausch"] = {
1281532,
1281533,
1281534,
},
["Necro Light Chest [DNT]"] = {
1281571,
},
["Ernteführer"] = {
1281572,
1281573,
},
["Leerenlichtbindungen"] = {
1281574,
1281580,
1281581,
},
["Gravitationshieb"] = {
1281582,
},
["Schlangenmörder"] = {
1281600,
},
["Blitzsturzflug"] = {
1281602,
1281605,
},
["[DNT]On Enter Combat Jump Charge"] = {
1281654,
},
["Sengende Pein"] = {
1281657,
},
["Beinahe erwischt"] = {
1281658,
},
["Noot helfen"] = {
1281659,
},
["[DNT] Zul'jarra Fight Complete"] = {
1281660,
},
["[DNT] Noot Talk"] = {
1281661,
},
["[DNT] Despawn Noot Summon"] = {
1281662,
},
["[DNT] No Monologuing"] = {
1281664,
},
["[DNT] Zul'jarra Guardian"] = {
1281665,
},
["[DNT] Zul'jarra maintain"] = {
1281666,
},
["Käseplatte"] = {
1281667,
},
["[DNT] Cancel Flamethrower"] = {
1281668,
},
["Entzündetes Signalfeuer"] = {
1281673,
1281674,
},
["Verzauberter Kristall von Silbermond"] = {
1281676,
},
["Vorratskiste von Silbermond"] = {
1281677,
},
["Verzauberte thalassische Laterne"] = {
1281678,
},
["Verzauberter thalassischer Foliant"] = {
1281679,
},
["Verzaubertes Briefpapierset"] = {
1281680,
},
["[DNT] 6"] = {
1281681,
},
["[DNT] Spell 1"] = {
1281683,
},
["[DNT] Spell 2"] = {
1281684,
},
["[DNT] 3"] = {
1281685,
},
["[DNT] 4"] = {
1281686,
1281687,
1281688,
},
["Umsorgen"] = {
1281689,
},
["Jan'alais Glut"] = {
1281691,
1287065,
},
["Jan'alais Atem"] = {
1281692,
1281693,
1286857,
1288219,
1310951,
},
["[DNT] Palim died"] = {
1281697,
},
["Ping 10yd [DNT]"] = {
1281698,
},
["Ping Vision [DNT]"] = {
1281699,
},
["Ping Anywhere [DNT]"] = {
1281700,
},
["Angebrannter Donut"] = {
1281702,
},
["Ab nach oben!"] = {
1281715,
},
["Portal zu den Feen"] = {
1281721,
1281722,
1281723,
1281732,
1281733,
1281741,
1281753,
1281754,
1281755,
1281757,
},
["Eisiger Strahl"] = {
1281724,
1292229,
1293929,
1293931,
1293932,
1294119,
},
["<DNT> Fog Turned On"] = {
1281726,
},
["[DNT] Periodic Test Spell"] = {
1281746,
},
["Beobachtungsplatz"] = {
1281747,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Feign Death"] = {
1281752,
},
["[DNT] Mass Flower Sparkles"] = {
1281768,
},
["Vorratspaket des eifrigen Schülers"] = {
1281792,
},
["Schild der Strömung"] = {
1281803,
},
["Teleport zum Hort der Meister"] = {
1281818,
1281819,
},
["Stürmender Orkan"] = {
1281841,
1281897,
1281900,
},
["Tobendes Schmettern – kleines Ziel"] = {
1281850,
},
["Konstellarium"] = {
1281855,
},
["Von der Leere überwältigt"] = {
1281875,
},
["[DNT] Cancel All Convos + Cancel ALO TLS"] = {
1281877,
},
["[DNT] Spell 2A"] = {
1281892,
},
["[DNT] Spell 2B"] = {
1281893,
},
["[DNT] Spell 2C"] = {
1281894,
},
["[DNT] Spell 2D"] = {
1281895,
},
["[DNT]Wind Wall Visual"] = {
1281904,
1319198,
},
["Seuchenschaum"] = {
1281907,
1281908,
1281910,
1281913,
1281925,
1282078,
1295672,
},
["Geistauslöscher"] = {
1281909,
},
["Hartnäckiger Wind"] = {
1281919,
},
["Ula'tek Gegengift A"] = {
1281936,
},
["Ula'tek Gegengift B"] = {
1281938,
},
["Ula'tek Gegengift C"] = {
1281939,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Interact"] = {
1281944,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Spawn Spell"] = {
1281968,
},
["[DNT] Disable VO"] = {
1281970,
1311011,
},
["[DNT] Credit Timer and Convo cleanup"] = {
1281977,
},
["Range Buff [DNT]"] = {
1281980,
},
["Fade to Black [DNT]"] = {
1281983,
},
["Ride Me [DNT]"] = {
1281984,
1281985,
},
["Teleport to Ground [DNT]"] = {
1281989,
},
["Threat Reduction [DNT]"] = {
1281990,
},
["Update All - Self [DNT]"] = {
1281992,
},
["Dummy - Zul'jan Boss - Visibility Aura [DNT]"] = {
1281993,
},
["[DNT] Teleport to Korthia"] = {
1281996,
},
["Erinnert"] = {
1281998,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Interact"] = {
1282002,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - onSpawn"] = {
1282003,
},
["Der Abyssische Sturz"] = {
1282004,
1282006,
1282008,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Exit"] = {
1282015,
},
["Beschworene Bank"] = {
1282018,
1282100,
},
["Beschwörung Hinzufügen 06"] = {
1282025,
1282026,
},
["Der Düsterbrunnen"] = {
1282027,
1282028,
},
["Zwinkis Halsband"] = {
1282029,
},
["[DNT] Mask VFX"] = {
1282030,
},
["Flag Tracker [DNT]"] = {
1282033,
},
["In den Düsterbrunnen"] = {
1282034,
1282035,
1282036,
1282037,
1282039,
1282040,
1282043,
1282047,
1282048,
1282049,
1282052,
1284589,
1286406,
1292420,
},
["Vorasius"] = {
1282041,
},
["Gefallener König Salhadaar"] = {
1282042,
},
["Belagerungswaffe"] = {
1282045,
},
["[DNT] Switch Seat Dummy"] = {
1282063,
},
["[DNT]Stabilizing Singularity"] = {
1282064,
},
["[DNT] Tomb Time"] = {
1282066,
1282072,
},
["Blick von Ula'tek"] = {
1282070,
1282080,
1282084,
1282087,
1308812,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - NOT WALKING"] = {
1282079,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Large"] = {
1282081,
},
["Sengender Blick von Ula'tek"] = {
1282086,
1308810,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - WALKING"] = {
1282088,
},
["[DNT] Soulcoil FX - Base"] = {
1282098,
},
["[DNT] Despawn Tomb Time"] = {
1282101,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Temp Root"] = {
1282104,
},
["[DNT] Revert Objective Test"] = {
1282107,
},
["Altblütennektar"] = {
1282111,
},
["Adaptive Infektion"] = {
1282114,
1282116,
1282117,
1282159,
1282184,
1298788,
},
["Flammen von Atal'Utek"] = {
1282118,
1308806,
},
["[dnt] Quest Item Usable"] = {
1282121,
},
["Verzweifelter Sprung"] = {
1282139,
1282140,
1285968,
},
["[DNT] Alndust Split"] = {
1282142,
},
["[DNT] Housing - Tutorials - Feathering the Nest Failsafe - Launch"] = {
1282145,
},
["[DNT] Feathering the Nest Failsafe"] = {
1282146,
},
["[DNT] Cancel Spear Aura"] = {
1282150,
},
["[DNT] This Old Hearth Fixup"] = {
1282153,
},
["[DNT] Summon Nightmare Cache"] = {
1282157,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass"] = {
1282158,
},
["Blühender Ausbruch"] = {
1282160,
1282161,
1282162,
1282163,
1282164,
1282165,
1282166,
1282198,
1282199,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Start"] = {
1282169,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Countdown"] = {
1282172,
},
["Immun gegen Schaden"] = {
1282186,
},
["Leerenapokalypse"] = {
1282190,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Reset"] = {
1282192,
},
["Nalorakk Tears Snake [DNT]"] = {
1282194,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Pause"] = {
1282196,
},
["[DNT] Cancel Clientscene + Abandon Vehicle (No Teleport)"] = {
1282197,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Add Minute"] = {
1282200,
},
["Stärke in den Schatten"] = {
1282201,
1294288,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Subtract Minute"] = {
1282205,
},
["Sprache: Hara'ni"] = {
1282215,
},
["Collect DO NOT USE - new asset coming - Well-Lit Incontinental Couch"] = {
1282216,
},
["Cosmetic - On Fire [DNT]"] = {
1282219,
1303784,
},
["Cleanup After Cutscene SFO - Cancel Version [DNT]"] = {
1282220,
},
["[DNT] Give Vista Point Rep"] = {
1282224,
1282225,
1282226,
1282227,
},
["Aufgespießt!"] = {
1282228,
},
["[DNT]Light Source"] = {
1282230,
},
["Leerenkerne"] = {
1282246,
},
["Kosmische Spaltung"] = {
1282249,
1282372,
1282390,
},
["Astralschock"] = {
1282251,
1282252,
},
["[DNT] Talking Head: Scenario C3 S2"] = {
1282255,
},
["[DNT] Talking Head: Scenario C4 S2"] = {
1282257,
},
["[DNT] Talking Head: ZA Scenario C1 S4"] = {
1282261,
},
["Seeleneinschlag"] = {
1282263,
},
["Eisernes gilnearisches Streitross"] = {
1282268,
},
["Geladener Kern"] = {
1282269,
1282373,
1282375,
},
["Zweiter Schnitt"] = {
1282271,
1282417,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Turn Evil"] = {
1282273,
},
["Reiseruntzid aus Mühlenbern"] = {
1282274,
},
["Rebellenruntzid aus Lohenscheit"] = {
1282275,
},
["Loyalistenruntzid aus Gilneas"] = {
1282276,
},
["[DNT] Backup Tomb Time"] = {
1282277,
},
["Beute gepackt"] = {
1282285,
},
["Flüchtiges Gift"] = {
1282288,
1282419,
1292156,
1292157,
1292287,
1292289,
1292576,
1310005,
},
["Lichtblütenflut"] = {
1282296,
},
["[DNT] No Tokka"] = {
1282297,
},
["Ofis Blitzfamiliar"] = {
1282299,
},
["Ofis Blitzfamiliar beschwören"] = {
1282310,
},
["Atal'Uteks Entladung"] = {
1282313,
1308975,
},
["[DNT] Cosmetic - Light Explosion Self"] = {
1282341,
},
["Cosmetic - TRIBUTE - Chris Burnett - Hold Magnifying Glass [DNT]"] = {
1282342,
},
["[DNT] Charter Quest Relaunch"] = {
1282349,
},
["Housing - Area Trigger Visuals - Medium Plot"] = {
1282351,
},
["Unerbittlicher Mahlstrom"] = {
1282364,
1282365,
1282368,
},
["Enc 0 Immune (DNT)"] = {
1282370,
},
["Eine überladene Manazelle tragen"] = {
1282371,
1283545,
},
["[DNT] Toss Honeycomb - Aura"] = {
1282376,
},
["[DNT] Toss Honeycomb - Impact Damage"] = {
1282378,
},
["Kosmetisch - Alphastatus 15% mit Verstohlenheit"] = {
1282379,
},
["Honigwabe werfen"] = {
1282388,
},
["Scenario Transition - Apply [DNT]"] = {
1282391,
},
["Scenario Transition - Cancel [DNT]"] = {
1282392,
},
["Kernernte"] = {
1282412,
1282423,
1282425,
1282428,
1284580,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Sofa_Medium01.M2"] = {
1282418,
},
["Ensemble: Loyalistenbekleidung aus Gilneas"] = {
1282420,
},
["Ensemble: Loyalistenbekleidung aus Glutstein"] = {
1282421,
},
["Ensemble: Rebellenbekleidung aus Lohenscheit"] = {
1282424,
},
["Ensemble: Reisekleidung aus Mühlenbern"] = {
1282426,
},
["Sickerndes Blut"] = {
1282427,
1282480,
1282484,
1282499,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Trellis02.M2"] = {
1282432,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_WallRack02.M2"] = {
1282433,
},
["Eine überladene Manazelle erschaffen"] = {
1282438,
1283540,
},
["Sylvar anpingen"] = {
1282439,
},
["[DNT] Event Bonus - Random Event Triggered"] = {
1282443,
1282445,
1282446,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Summon"] = {
1282444,
},
["Lampe der Sin'dorei im Tiffinstil sammeln"] = {
1282449,
},
["Blütenrückenbaumaffe"] = {
1282450,
},
["Bernrückenbaumaffe"] = {
1282453,
},
["Ewigkeitskernbirnenknaller"] = {
1282455,
},
["P.U.F.F. x3"] = {
1282456,
},
["Gewehr des thalassischen Wettkämpfers"] = {
1282457,
},
["Lichtschwindel"] = {
1282462,
},
["Brecherbiene"] = {
1282471,
},
["AI Brains - Talk, Question, Yes, No [STANDING] - Pt 01 - Breakable [DNT]"] = {
1282472,
},
["[dnt] Idago Freed Sound"] = {
1282479,
},
["Fänge des Gewundenen Altars"] = {
1282487,
1282500,
1282512,
1282526,
1283242,
1289895,
1306584,
1306586,
},
["Gabe der Hartnäckigkeit"] = {
1282488,
1282490,
},
["Gabe des Eifers"] = {
1282491,
1282492,
},
["Gabe des Wohlstands"] = {
1282493,
1282494,
1286184,
1286218,
},
["Gabe des Ruhms"] = {
1282496,
1282497,
},
["Herrschaft von Argus: Lady Sacrolash"] = {
1282501,
},
["Herrschaft von Argus: Großhexenmeisterin Alythess"] = {
1282502,
},
["[DND] Throne - Enter - Summon Clone"] = {
1282514,
},
["Zwillingsfangtoxin"] = {
1282520,
1283345,
1283356,
1300322,
},
["[DNT] Restored Coffer Key"] = {
1282521,
1282530,
},
["Kosmetisch - Verwendet Schraubenschlüssel unterbrechbar"] = {
1282575,
},
["Geisterselbstmord"] = {
1282578,
},
["Ballaststein"] = {
1282581,
},
["Kälteblaster basteln"] = {
1282583,
},
["[DNT] Cosmetic - Holy Meditation"] = {
1282584,
},
["Strahler fallenlassen"] = {
1282586,
},
["Quellen des Wahnsinns"] = {
1282589,
1282596,
1282599,
1282613,
1282667,
1282673,
},
["Säckchen beschwören"] = {
1282592,
},
["Berührung der Apathie"] = {
1282593,
},
["[DNT] Loot Summon to Threat List"] = {
1282594,
},
["Katalytische Galle"] = {
1282601,
1282602,
1282616,
1282622,
1282874,
1282931,
1287540,
},
["Unterbrochenes Mana"] = {
1282604,
1282605,
1282610,
},
["[DNT] Cosmetic - Scroll check"] = {
1282614,
},
["[PH] Attacker Aura - Tree B"] = {
1282630,
},
["[PH] Attacker Aura - Heating Up - Tree B"] = {
1282632,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large, Low"] = {
1282637,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Low"] = {
1282640,
},
["[DNT] Alayshen Read Idle"] = {
1282641,
},
["[DNT] Backup"] = {
1282644,
},
["[DNT] Cosmetic - Holy Scroll v2"] = {
1282645,
},
["Mondlichtraben"] = {
1282647,
1282762,
1282764,
1283965,
1284448,
},
["[DNT] Cosmetic - Holyfire Hand"] = {
1282652,
1312031,
},
["Aus nächster Nähe"] = {
1282658,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Small"] = {
1282661,
},
["12.0.1_[TAZ] Play Bartender Cameo Timeline Scene (DNT)"] = {
1282669,
},
["Unter Zeitdruck"] = {
1282696,
},
["Patrouillen"] = {
1282714,
1291109,
},
["Besudelte Leiche"] = {
1282716,
1290671,
},
["Besudelte Leichen"] = {
1282739,
},
["[DNT] Sanctum's Decree"] = {
1282741,
},
["Herz des Rudels"] = {
1282747,
},
["Verachtung des Wächters"] = {
1282750,
1282751,
},
["[DNT] Encounter - Despawn unit if no active encounter"] = {
1282772,
},
["Aufsteigender Leerenkern"] = {
1282778,
},
["Aufsteigend leerengeschmiedet"] = {
1282784,
1282787,
1282876,
},
["Teppich des üppigen Gartens sammeln"] = {
1282788,
},
["Schriftrolle der Reflexion"] = {
1282789,
},
["Akiki"] = {
1282832,
},
["[DNT] Jump to Surface"] = {
1282833,
},
["[DNT] Jump to Surface - Knockback"] = {
1282835,
},
["[DNT] Jump to Surface - LOS Check"] = {
1282838,
1282840,
},
["Grals Watstiefel"] = {
1282846,
},
["Fade Region [DNT]"] = {
1282847,
1282850,
1282858,
},
["[DNT] 12.1 - Housing - Endeavor - Ohn'ahran Plains - Teleport (RPS)"] = {
1282855,
},
["Lichtdetonation"] = {
1282868,
},
["Sphärengeschwindigkeit"] = {
1282875,
},
["Leylinienexplosion"] = {
1282880,
},
["Situationen des großen Stylechecks"] = {
1282881,
},
["Transmogrifikationsset des großen Stylechecks anlegen"] = {
1282882,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Spawn Spell"] = {
1282884,
},
["Katzenhafte Zwiesprache"] = {
1282885,
},
["Flüchtiger Alnstaubschutz"] = {
1282888,
},
["Widerwärtiger Biss"] = {
1282892,
1300263,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Arrival"] = {
1282896,
},
["DNT [Send Event]"] = {
1282898,
},
["[DNT] Cosmetic - Diver Helm"] = {
1282900,
},
["Sitzen und Angeln"] = {
1282907,
},
["[DNT] Port to Orgrimmar"] = {
1282908,
},
["[DNT] Port to Stormwind"] = {
1282910,
},
["[DNT] Flag Tracking Quest - 95247"] = {
1282912,
},
["[DNT] - BETA - Flag Unlock Content Scaling"] = {
1282922,
},
["[DNT] Talking Head: ZA Scenario C3 S3"] = {
1282923,
},
["Tormarkierer"] = {
1282928,
1291124,
1291125,
1291126,
},
["Stürmischer Seelenquell"] = {
1282932,
1282934,
1282942,
1282954,
1282955,
1282963,
1282965,
},
["[DNT] Ambush Alert"] = {
1282933,
},
["Leerenverderbter Falkenschreiter"] = {
1282936,
},
["[DNT] Boss Emote - Ambush"] = {
1282939,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Excellence"] = {
1282940,
1294416,
1294418,
1294425,
},
["Streuschwäche"] = {
1282944,
},
["Schatz des Helden"] = {
1282946,
},
["Toröffner"] = {
1282952,
1282958,
1291127,
1291128,
1291129,
},
["Torwächter"] = {
1282959,
},
["Torprüfung"] = {
1282960,
1282961,
1282962,
},
["Sturmstreukugeln"] = {
1282967,
1282968,
1282969,
1282970,
},
["Dunkelgriff"] = {
1282981,
1282982,
},
["[DNT] Throw Treat"] = {
1282988,
},
["[DNT] Bakar Snags Treat"] = {
1282989,
},
["Blitzbauchdrüse werfen"] = {
1282990,
},
["[DNT] Feed Credit Ping"] = {
1282992,
},
["[DNT] Shark Explode"] = {
1282998,
},
["[DNT] Shark Explode - Scale"] = {
1282999,
},
["[DNT] Talking Head: Scenario C3 S4"] = {
1283000,
},
["Ensemble: Blauer Sonnenläuferschutz"] = {
1283002,
},
["Maximale Gaben erhalten"] = {
1283004,
},
["Verwundendes Gift"] = {
1283005,
},
["[DNT] Shark Explode - Missiles"] = {
1283015,
},
["[DNT] Kill Credit - Agility Course - Checkpoint"] = {
1283025,
},
["[DNT] Kill Credit - Agility Course - End"] = {
1283026,
},
["Trigger IGC - TSA [DNT]"] = {
1283035,
},
["Leygespaltener Himmel"] = {
1283036,
},
["[DNT] Feed - Override Aura"] = {
1283056,
},
["[DNT] Kill Credit: Shark"] = {
1283059,
},
["[DNT Spawn Storm LT"] = {
1283063,
},
["Sszorak"] = {
1283077,
1286036,
},
["Hexblitz"] = {
1283079,
},
["Mutagene Monstrosität"] = {
1283090,
},
["[DNT] Consumptor Summon On Matrean - Periodic Aura"] = {
1283091,
},
["Mutantenregeneration"] = {
1283094,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro NPC: Taxi Cast"] = {
1283099,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro NPC: Taxi Arrival"] = {
1283102,
},
["Zan"] = {
1283105,
},
["[DNT]Energize Whole"] = {
1283125,
},
["[DNT]Energize start"] = {
1283126,
},
["Giftiger Griff"] = {
1283131,
},
["Reißender Tiefensog"] = {
1283138,
1283303,
1283310,
},
["Durchnässende Woge"] = {
1283140,
1283149,
1283243,
},
["Aufsteigende Leerensplitter kombinieren"] = {
1283168,
},
["[DNT] Toxic Water"] = {
1283230,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A: Spawn Spell"] = {
1283232,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A1: Interact"] = {
1283235,
},
["GENERIC Spell Visual: Poof"] = {
1283240,
},
["[DNT] Wolf Pup Color Shift"] = {
1283245,
1283445,
1283446,
1283449,
1283451,
},
["Netzmagier beschwören"] = {
1283246,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A2: Interact"] = {
1283256,
},
["[dnt] Arcane Conduit Knockback"] = {
1283259,
},
["[DNT] Convo end"] = {
1283261,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A3: Interact"] = {
1283262,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A4: Interact"] = {
1283263,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A5: Interact"] = {
1283264,
},
["Stop Timeline Scene (DNT)"] = {
1283274,
},
["Dimensionaler Rückruf"] = {
1283277,
1283278,
1283280,
1283330,
1283331,
1283332,
},
["Ziel angreifen"] = {
1283282,
},
["Geisterzusammenhalt"] = {
1283291,
1283292,
1283294,
1283302,
1283309,
},
["Die erzürnten Gezeiten"] = {
1283296,
1299530,
},
["Winterspinnen"] = {
1283304,
1283305,
1283306,
1283307,
1283308,
1283363,
1284010,
},
["Geschwächter Alnstaubschutz"] = {
1283314,
},
["Kontrolliert die Schreine"] = {
1283317,
},
["Zwillingsfangausbruch"] = {
1283359,
},
["Lichtlethargie"] = {
1283367,
},
["Subduer Cleanup [DNT]"] = {
1283369,
},
["Fragmentierter Lichtsplitter"] = {
1283377,
1283379,
},
["Segenslichtsplitter"] = {
1283378,
},
["Rätselhaftes Gruftrelikt"] = {
1283380,
},
["Reliktüberladung"] = {
1283381,
},
["Ensemble: Bemaltes Schlachtgewand des Abendläufers"] = {
1283382,
},
["[DNT] Gate Visual"] = {
1283383,
1283384,
},
["Regenbogenläufer"] = {
1283386,
},
["[DNT] Gather Zapgut Glands"] = {
1283388,
},
["Mana auswürgen"] = {
1283392,
1283396,
1283397,
1283398,
},
["Machtdurst"] = {
1283393,
1283522,
},
["Teleportstrahl"] = {
1283394,
1283411,
},
["12.1 Delves - TwilightsBlade01 - V04 - Placed T1s: Spawn [Periodic Missile]"] = {
1283408,
},
["AI Brain - Generic - Spell Visual: Sleep"] = {
1283415,
},
["Hierhin bewegen"] = {
1283417,
},
["Endspiel von Midnight"] = {
1283431,
},
["Krummer Pfad"] = {
1283435,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Convo"] = {
1283438,
},
["Endspiel-Pop-up"] = {
1283440,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Go T3 Patrol"] = {
1283450,
},
["[DNT] Ping Stray for Flee"] = {
1283452,
},
["Läufer der Gnome"] = {
1283453,
1283454,
},
["[DNT] Flying Ethereal Ping"] = {
1283456,
},
["Gute Arbeit!"] = {
1283458,
},
["Alnstaubschauer"] = {
1283468,
},
["Alnstaubschutz"] = {
1283469,
},
["[dnt] Channel: Anguish Beam to Target (reversed)"] = {
1283472,
},
["Erloschener Glaube"] = {
1283473,
},
["Schuppentierpanzerung"] = {
1283490,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12SN_Snakeoid_Decor_Tendril07.m2"] = {
1283492,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12SN_Snakeoid_Decor_Tendril08.m2"] = {
1283493,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Table_Bar_Small01.M2"] = {
1283494,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Sconce01.M2"] = {
1283495,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS02.M2"] = {
1283497,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS03.M2"] = {
1283498,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS04.M2"] = {
1283499,
},
["Collect [DNT] [AUTOGEN] 12PH_LEG_undead_alchemy_table.M2"] = {
1283500,
},
["Chaiselongue der Felsquellen sammeln"] = {
1283501,
},
["Harzraptorsalbe"] = {
1283502,
},
["Collect [DNT] [AUTOGEN] 12PH_Shop_Spring_CherryBlossom_HangingLight01.m2"] = {
1283504,
},
["Ensemble: Bemaltes Schlachtgewand des Sonnenbringers"] = {
1283515,
},
["[DNT] Clone Stray"] = {
1283516,
},
["[DNT] Stray Befriended"] = {
1283518,
},
["Nexusboot"] = {
1283519,
},
["Streuner streicheln"] = {
1283524,
},
["[dnt] Imbuing"] = {
1283526,
},
["[DNT] Player Cred for Stray Dropoff"] = {
1283528,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - View Chest"] = {
1283532,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Summon"] = {
1283534,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Spawn [Periodic]"] = {
1283537,
},
["Nexusrückkopplung"] = {
1283538,
},
["Nexusbarriere"] = {
1283539,
1283543,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Victory"] = {
1283548,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Summon"] = {
1283551,
},
["Energie erschöpft"] = {
1283554,
},
["Infiltriert!"] = {
1283556,
},
["Schräge \"Zutat\" tragen"] = {
1283560,
1284223,
1284224,
1284225,
1307689,
1307693,
},
["12.1 Delves - TwilightsBlade01 - V04 - Oddball Ingredient, Boot: Summon"] = {
1283562,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Throw Ingredient, Boot"] = {
1283569,
},
["Giftpfützenfalle"] = {
1283609,
1283610,
1283611,
1283617,
},
["Death Knight - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283621,
},
["Death Knight - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283622,
},
["Witwenkuss"] = {
1283623,
},
["[DNT] Talking Head: ZA Scenario C1 S2"] = {
1283624,
},
["Demon Hunter- Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283625,
},
["Demon Hunter- Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283628,
},
["Hunter- Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283629,
},
["Hunter- Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283630,
},
["Witwenberührung"] = {
1283631,
},
["Mage - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283634,
},
["Mage - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283635,
},
["Rogue - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283637,
},
["Rogue - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283639,
},
["Warlock - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283640,
},
["Warlock - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283641,
},
["Warrior - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283642,
},
["Warrior - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283643,
},
["Set Health 75%, No Regen - Self [DNT]"] = {
1283645,
},
["Druid - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283647,
},
["Druid - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283648,
},
["Druid - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283649,
},
["Druid - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283650,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283651,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283652,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283653,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283654,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283655,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283656,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283657,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283658,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283659,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283660,
},
["Liebster Spielzeugfavorit"] = {
1283661,
1284438,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283662,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283663,
},
["Monk - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283664,
},
["Monk - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283665,
},
["Monk - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283666,
},
["Monk - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283667,
},
["Priest - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283668,
},
["Priest - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283669,
},
["Priest - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283670,
},
["Priest - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283671,
},
["Ensemble: Bemaltes Schlachtgewand des Morgenjägers"] = {
1283673,
},
["[DNT] Cage"] = {
1283674,
},
["[DNT] Vehicle 01 - Maintain"] = {
1283676,
1285887,
},
["[DNT] Vehicle 01 - Summon"] = {
1283677,
1285886,
},
["Generic: Turn-in Circle, Cyan"] = {
1283682,
},
["[PH] Fire Bomb"] = {
1283686,
1283688,
1283694,
},
["Aufsteigender Nullhammer"] = {
1283706,
1283779,
},
["[DNT] Poison Missile Cosmetic"] = {
1283714,
},
["Kaparaschmettern"] = {
1283722,
},
["Nach Streuner sehen"] = {
1283724,
},
["Portal [DNT]"] = {
1283728,
},
["Zu Astalors Sanktum teleportieren"] = {
1283730,
},
["Requisitenjagd, Fallenwahl: Sphäre der Leere"] = {
1283748,
},
["[DNT] Ping Stray for Follow"] = {
1283752,
},
["Ertrag des Sieges"] = {
1283753,
},
["Preis des Sieges"] = {
1283754,
},
["Requisitenjagd, Fallenwahl: Sandfalle"] = {
1283759,
},
["Requisitenjagd, Fallenwahl: Rauch und Spiegel"] = {
1283760,
},
["Requisitenjagd, Fallenwahl: Singvogel"] = {
1283762,
},
["[dnt] Health reduction no regen"] = {
1283764,
},
["[DNT] Script-Spawned Creature Monitor"] = {
1283766,
},
["Hungerndes Oblivium transmutieren"] = {
1283781,
},
["12.0.5 Prop Hunt - Reward Chest - No Reward"] = {
1283789,
},
["Schriftrolle des Suchens"] = {
1283790,
},
["Blählungenblase"] = {
1283803,
1283804,
},
["[DNT] Walkable Pup Poops"] = {
1283812,
},
["[DNT] Ping Walkable Pup"] = {
1283813,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Complete Spawn Spell"] = {
1283815,
},
["Welpen anleinen"] = {
1283819,
1287395,
},
["[DNT] Ping Leasher"] = {
1283820,
},
["Rücksetzprüfung"] = {
1283824,
1283827,
},
["[DNT] Player Cred for Poop Pickup"] = {
1283826,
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
["Scharfaxt"] = {
1283832,
1283834,
1283836,
1283839,
1283840,
1283841,
1285017,
1301081,
1301111,
1301112,
1301113,
1301114,
1302130,
1311619,
1312846,
},
["Leckerlistationsbreitschaft"] = {
1283833,
},
["Zothschwingendunkelsucher"] = {
1283837,
},
["Zothschwingentiefensucher"] = {
1283838,
},
["[DNT] Companion Roc Mount - Master - Audio"] = {
1283845,
},
["Guard Salute (DNT)"] = {
1283848,
},
["[DNT] Companion Roc Mount - Head - Avian"] = {
1283851,
},
["[DNT] Companion Roc Mount - Head - Feline"] = {
1283852,
},
["[DNT] Companion Roc Mount - Head - Draconic"] = {
1283853,
},
["12.0.5 Event - Prop Hunt - Winner's Podium - Stats - Last Hider Traveled"] = {
1283859,
},
["Summon Attendant (DNT)"] = {
1283863,
1283864,
},
["12.0.5 Event - Prop Hunt - Winner's Podium - Stats - Highest Hider Traveled"] = {
1283865,
},
["Improvisiertes arkanes Gerät"] = {
1283876,
},
["Regelmäßig aufgeregter Erdelementar"] = {
1283879,
},
["[DNT] Travel Pack"] = {
1283880,
},
["[DNT] Cooldown Always Secret Test Spell"] = {
1283884,
},
["[DNT] Cooldown Never Secret Test Spell"] = {
1283885,
},
["Raster erschaffen"] = {
1283886,
},
["[DNT] Aura Never Secret Test Spell"] = {
1283888,
},
["Magierraster - Wandteil"] = {
1283890,
},
["Sehr großer Stein"] = {
1283891,
1283893,
},
["[DNT] Aura Always Secret Test Spell"] = {
1283894,
},
["[DNT] Spell Cast Always Secret Test Spell"] = {
1283895,
},
["[DNT] Spell Cast Never Secret Test Spell"] = {
1283896,
},
["12.0.5 Prop Hunt - Winner's Podium - LABEL - Last Hider Traveled"] = {
1283898,
},
["12.0.5 Prop Hunt - Winner's Podium - LABEL - Highest Hider Traveled"] = {
1283900,
},
["[DNT] Hawkstrider Packs"] = {
1283902,
},
["[PH] Giant Eagle Sunwalker Mount Blue"] = {
1283906,
},
["Dämmergezeichneter Sonnenroc"] = {
1283908,
},
["Flammengezeichneter Sonnenroc"] = {
1283910,
},
["[PH] Giant Eagle Sunwalker Mount White"] = {
1283911,
},
["Invasion der Nemesis"] = {
1283918,
},
["Den Hintereingang des Hotels nutzen (DNT)"] = {
1283927,
},
["[DNT] Accept Treats"] = {
1283931,
},
["Abyssischer Griff"] = {
1283937,
1283940,
1283941,
1283943,
1283945,
1303400,
1303406,
1303593,
1303595,
},
["Verdichtende Magie"] = {
1283942,
},
["Reinigungsschub"] = {
1283944,
},
["Heilüberfluss"] = {
1283946,
},
["Schnelle Magie"] = {
1283947,
},
["Davonflitzen"] = {
1283948,
},
["Rituelle Resilienz"] = {
1283951,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Cancel Spawn Spell"] = {
1283953,
},
["12.1 Delves - TwilightsBlade01 - V04 - T1 Melee Dupe: Spawn Spell"] = {
1283957,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 2: Throw Ingredient"] = {
1283967,
},
["Ensemble: Blaues Sonnenläufertotem"] = {
1283969,
},
["Großer Auftritt des Nullaeus"] = {
1283973,
},
["Ensemble: Dunkles Sonnenläufertotem"] = {
1283980,
},
["Rituelle Macht"] = {
1283983,
},
["Ensemble: Goldenes Sonnenläufertotem"] = {
1283985,
},
["Ensemble: Weißes Sonnenläufertotem"] = {
1283986,
},
["Boss der Verschlingenden Schar"] = {
1283997,
},
["<DNT> Future Power"] = {
1284003,
1284004,
1284135,
1284136,
1284142,
1284143,
1284149,
1284150,
1284157,
1284158,
1284161,
1284162,
},
["Zerbrechlichkeit"] = {
1284019,
1284469,
1284474,
1288765,
1288767,
},
["Korb tragen"] = {
1284028,
},
["Seelenwinderbrunnen"] = {
1284032,
1285620,
1285623,
1290390,
1300735,
},
["Seelenwinderritual"] = {
1284033,
1288772,
1288773,
1288780,
1290407,
},
["Entschlungene Wut"] = {
1284034,
},
["Teleportiert nach Uldaman"] = {
1284037,
},
["[DNT] Dead Fish Poison Cosmetic"] = {
1284047,
},
["[DNT] Push Loot: Zapgut Gland"] = {
1284051,
},
["[DNT] Ping Zapgut Gland"] = {
1284052,
},
["[DNT] Summon Zapgut Gland"] = {
1284053,
},
["[DNT] Zapgut Gland Cosmetic"] = {
1284057,
},
["[DNT] Create Area Trigger @ Eel Dest"] = {
1284058,
},
["Strahlungswelle"] = {
1284059,
1284064,
1284067,
},
["[DNT] Push Loot: Zapgut Gland - Dummy Missile"] = {
1284065,
},
["Dissonante Reflexionen"] = {
1284080,
1284081,
1284085,
},
["Dissonante Reflexion"] = {
1284082,
1289906,
},
["Dissonante Realitäten"] = {
1284083,
},
["[DNT] Alliance Pup Guardian"] = {
1284088,
},
["Welpen ausführen"] = {
1284089,
1284100,
1291661,
1306222,
1306223,
},
["Mount Fix Up (DNT)"] = {
1284090,
},
["Bindender Nebel"] = {
1284097,
1284101,
1284102,
1284104,
1284105,
1284106,
1284107,
1284125,
},
["[DNT] Horde Pup Guardian"] = {
1284099,
},
["Sperrfeuer der Besessenheit"] = {
1284103,
1292034,
1292036,
1292055,
1306988,
},
["Aushöhlende Stöße"] = {
1284109,
1284110,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Gazebo02.M2"] = {
1284111,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones01.M2"] = {
1284112,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones02.M2"] = {
1284113,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones03.M2"] = {
1284114,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones04.M2"] = {
1284115,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_WallLamp01.M2"] = {
1284116,
},
["Geläuterte elfische Glühlampe sammeln"] = {
1284117,
},
["Leicht ausgehöhlt"] = {
1284120,
},
["Stark ausgehöhlt"] = {
1284121,
},
["Sehr stark ausgehöhlt"] = {
1284122,
},
["Tentakelgriff"] = {
1284130,
},
["Langsames Wachstum"] = {
1284131,
},
["Ausgetrocknete Leichen"] = {
1284132,
},
["Schriftrolle gegeben"] = {
1284134,
},
["Segensinterferenz"] = {
1284137,
},
["Stärkungstausch"] = {
1284138,
},
["Überwältigender Schutz"] = {
1284139,
},
["Durchschneiden"] = {
1284140,
},
["Rituelle Vielseitigkeit"] = {
1284141,
},
["Unter den Wächtern"] = {
1284144,
},
["Normaler Kampf"] = {
1284145,
},
["Eigene Angelegenheiten"] = {
1284146,
},
["Gefährliche Entfernung"] = {
1284147,
},
["Geistverblassen"] = {
1284151,
},
["Umgekehrte Magie"] = {
1284152,
},
["Bannerbalance"] = {
1284153,
},
["Mit der Armee anlegen"] = {
1284154,
},
["Rituelles Geschick"] = {
1284155,
},
["Besinnlich"] = {
1284159,
},
["Geistiges Bewusstsein"] = {
1284160,
},
["Weniger unterdrückende Magie"] = {
1284163,
},
["[DNT] Interstitial 02 - Complete"] = {
1284170,
},
["Magische Lücken"] = {
1284171,
},
["Zusätzliche Gefahren"] = {
1284172,
},
["Verringerte Gefahren"] = {
1284173,
},
["Tiefenschatzsuche"] = {
1284174,
},
["Überwältigende Schätze"] = {
1284175,
},
["[DNT] Arm Clue"] = {
1284184,
},
["[DNT] Collar Clue"] = {
1284185,
},
["Geist erscheint"] = {
1284186,
},
["Aura: Kann Schuppen anklicken"] = {
1284187,
},
["Aura: Kann Eingeweide anklicken"] = {
1284188,
},
["Aura: Kann Perle anklicken"] = {
1284189,
},
["Beißendes Gemisch"] = {
1284190,
},
["Lebendiges Gift"] = {
1284207,
1284209,
1284430,
1284431,
1284432,
1284445,
1284446,
1284455,
1291368,
1292441,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 3: Throw Ingredient"] = {
1284218,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 5: Throw Ingredient"] = {
1284219,
},
["Segen der abyssischen Macht"] = {
1284220,
},
["Tückische Schuppen"] = {
1284221,
1284353,
},
["Segen der Seherstürme"] = {
1284222,
},
["[DNT] Flag Havoc Tracking Event"] = {
1284233,
},
["Giftgerinnung"] = {
1284251,
1284252,
1284429,
1284454,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Boot"] = {
1284283,
},
["Push Loot Hastily Written Note J (DNT)"] = {
1284284,
},
["Push Loot Hastily Written Note N (DNT)"] = {
1284285,
},
["Push Appropriate Letter (DNT)"] = {
1284286,
},
["[DNT] Talking Head: Scenario C4 S4"] = {
1284301,
},
["Ins Feuer werfen"] = {
1284304,
},
["Zutaten hinzufügen"] = {
1284342,
},
["[DNT] Cancel Function Auras"] = {
1284351,
},
["[DNT] Ingredient Ping"] = {
1284354,
},
["[DNT] Ofi Summon"] = {
1284360,
},
["[DNT] No more Ofi"] = {
1284364,
},
["Ei fixieren"] = {
1284378,
},
["Junge"] = {
1284380,
},
["[DNT] Cosmetic Poof"] = {
1284387,
},
["[DNT] Ping Friends"] = {
1284388,
},
["Summoning VFX [DNT]"] = {
1284390,
},
["Shrine Missiles VFX [DNT]"] = {
1284391,
},
["Activate Summoning 1 [DNT]"] = {
1284392,
},
["Activate Summoning 2 [DNT]"] = {
1284393,
},
["Summoned Skeleton VFX [DNT]"] = {
1284395,
},
["Summoning Unit VFX [DNT]"] = {
1284396,
},
["Wave Event Convo 0 [DNT]"] = {
1284397,
},
["Play StayAwhile ERP 1 [DNT]"] = {
1284412,
},
["Play StayAwhile ERP 2 [DNT]"] = {
1284413,
},
["Play StayAwhile TRO 2 [DNT]"] = {
1284414,
},
["Play StayAwhile TRO 1 [DNT]"] = {
1284415,
},
["Abandon Quest / Complete Quest [DNT]"] = {
1284417,
},
["Cancel Tracker [DNT]"] = {
1284418,
},
["KC: 50% Bar Fill [DNT]"] = {
1284420,
},
["Toxintropfen"] = {
1284434,
1284441,
1284443,
1284444,
1284447,
1284449,
1284451,
1285799,
},
["Ermächtigendes Schmettern"] = {
1284458,
1284459,
},
["[DNT]Bronze Affix Marker Spell"] = {
1284462,
},
["[DNT]Bronze Affix Odd Week Marker Aura"] = {
1284464,
},
["[DNT]Bronze Affix Even Week Marker Aura"] = {
1284465,
},
["Entkräftendes Miasma"] = {
1284477,
1284485,
1284486,
},
["Tutorial der nebulösen Leerenkerne angenommen"] = {
1284478,
},
["Blutgiftinjektion"] = {
1284487,
1284491,
1310126,
},
["Mal der Säure"] = {
1284494,
1284499,
1284500,
},
["[DNT] BOSS 02 Aura"] = {
1284496,
},
["[DNT] BOSS 03 Aura"] = {
1284498,
},
["[DNT] BOSS 01 Teleport"] = {
1284507,
},
["[DNT] BOSS 02 Teleport"] = {
1284508,
},
["[DNT] BOSS 03 Teleport"] = {
1284509,
},
["[DNT] Grant Field Accolade - Currency"] = {
1284514,
},
["[DNT] Destroy Priestess"] = {
1284518,
},
["[DNT] Encounter Event"] = {
1284520,
1285655,
1288553,
1289688,
1289997,
},
["[DNT] BOSS Stun"] = {
1284537,
},
["Evaluate [DNT]"] = {
1284538,
1291406,
},
["[DNT] Ping Trolls"] = {
1284544,
},
["Trägt giftigen Schlamm"] = {
1284546,
},
["Verdichtende Dämpfe"] = {
1284550,
},
["Giftigen Schlamm werfen"] = {
1284553,
},
["[DNT] Cancel Sniffenseeker Guardian"] = {
1284555,
},
["[DNT] Cosmetic Venom Missile"] = {
1284562,
1284565,
1284585,
},
["Arsenal: Waffen des Drachenverwüsters"] = {
1284566,
},
["[DNT] Circle Visual"] = {
1284568,
1284603,
},
["Arsenal: Höllenblütenwaffen"] = {
1284569,
},
["[DNT] Venomancer Cosmetic"] = {
1284570,
},
["[DNT] Reward Controller"] = {
1284571,
},
["Larventod"] = {
1284572,
},
["[DNT] Preyseeker's Prize"] = {
1284573,
},
["[DNT] Cancel Vehicle Auras"] = {
1284581,
},
["Reißklauen"] = {
1284583,
},
["Trägt eine Geisterurne"] = {
1284587,
},
["Ätzende Stasis"] = {
1284588,
1284606,
1284610,
1284626,
1284635,
1284719,
1284721,
1284735,
1284736,
},
["Spiraltoxine"] = {
1284590,
1284799,
1284801,
1284802,
1284810,
1284813,
1284940,
1288336,
1288341,
1301774,
1301776,
1301777,
1301779,
1301781,
1301782,
1301853,
1301854,
1301899,
1311488,
},
["[DNT] Unlocking"] = {
1284593,
},
["Geisterurne werfen"] = {
1284596,
},
["Nullaeus Spawn [DNT]"] = {
1284598,
},
["[DNT] Wild Witch Controller"] = {
1284600,
},
["Doomsayer Advert (DNT)"] = {
1284605,
},
["Schnellschwimmen"] = {
1284614,
},
["Trägt ein versteinertes Ei"] = {
1284624,
},
["Umbralsplitter"] = {
1284627,
},
["Stygisches Sekret"] = {
1284628,
1284633,
},
["Versteinertes Ei werfen"] = {
1284629,
},
["[DNT] Lumber Mailer"] = {
1284630,
},
["[DNT] Send Mailer"] = {
1284637,
1284681,
1284682,
1284683,
1284684,
1284685,
1284686,
1284687,
1284688,
1284690,
1284691,
1284692,
},
["Aschener Goldkataklysmus"] = {
1284640,
1284656,
},
["Giftiger Schlamm"] = {
1284651,
},
["Bloodsoaked FX"] = {
1284653,
},
["Versteinertes Ei"] = {
1284654,
},
["Geisterurne schleudern"] = {
1284657,
},
["Vertrauter Tod"] = {
1284662,
},
["Push event01 [DNT]"] = {
1284673,
},
["Push event02 [DNT]"] = {
1284674,
},
["Push event03 [DNT]"] = {
1284675,
},
["Push event04 [DNT]"] = {
1284676,
},
["Sha-verzerrter Reitwolf"] = {
1284679,
},
["[DNT] Teleport inside Temple"] = {
1284693,
1284694,
1284695,
},
["Myzel des Sporenherrschers"] = {
1284696,
1284698,
},
["[DNT] All Objectives Complete"] = {
1284704,
},
["[DNT] Cancel Vehicle Auras + Teleport to Start"] = {
1284706,
},
["[DNT] First Area NOT Complete"] = {
1284707,
},
["Hüpfende Manabombe"] = {
1284713,
1284714,
1284717,
1284718,
},
["Manalache"] = {
1284715,
1284716,
},
["Meisterhafte Finte"] = {
1284726,
1284730,
},
["Giftenergie"] = {
1284728,
},
["Instabiler Leiter"] = {
1284738,
1285384,
1285402,
1285414,
1285417,
},
["[DNT] Look At Testing - Ping Creature"] = {
1284742,
},
["Push Appropriate Convo (DNT)"] = {
1284755,
},
["Shrine Hex VFX [DNT]"] = {
1284757,
},
["Ein Zauber rezitieren"] = {
1284779,
},
["Düsternisausstoß"] = {
1284785,
1284795,
1298583,
},
["Befehl: Phasenspurt"] = {
1284791,
},
["Rußpfote"] = {
1284800,
},
["Feuersbrunstausstoß"] = {
1284814,
1284815,
1298587,
},
["[DNT]Route Messaging"] = {
1284820,
1284821,
1284990,
},
["Eliminierungsprisma"] = {
1284931,
},
["Eliminierung"] = {
1284932,
1284934,
1286276,
},
["Eliminierungsmatrix"] = {
1284933,
},
["Kultivierte Explosion"] = {
1284941,
1284947,
1284948,
},
["[DNT]Lindormi Path Visual"] = {
1284944,
1284949,
},
["[DNT]Lindormi Path Visual (Missiles Version)"] = {
1284959,
1284960,
},
["Leuchtender Sporengleiter"] = {
1284973,
},
["[DNT] Conversation Start: Stage 02"] = {
1284974,
},
["[DNT] Conversation Start: Stage 02 -> Stage 03"] = {
1284975,
},
["Köstliche Sporenhappen kombinieren"] = {
1284976,
},
["Die vermisste Katze nach Hause schicken"] = {
1284979,
},
["Grausige Symphonie"] = {
1284980,
1284984,
1284994,
1284995,
1284996,
1285707,
1285708,
1286294,
1294752,
},
["[DNT] Cancel Conversations"] = {
1284982,
},
["Explosion-Betäubungseffekt"] = {
1284991,
},
["+20 Angeln von Midnight"] = {
1284998,
},
["Spitze Stachelschnecke"] = {
1284999,
},
["[DNT] Collected one lost animal"] = {
1285004,
},
["Endeavor Vendor [DNT]"] = {
1285005,
},
["[DNT] Collect lost animals"] = {
1285006,
},
["[DNT] Remove collected one lost animal aura"] = {
1285009,
},
["Seelensphäre freigelassen"] = {
1285012,
1285597,
1285902,
1285946,
1291526,
1291527,
},
["Seelensphäre"] = {
1285016,
1285029,
1285914,
1291523,
1291524,
1291572,
},
["Jaina beginnen"] = {
1285045,
1285046,
1285048,
1285049,
},
["Paranormalen Flug beschwören"] = {
1285050,
},
["Gravitationskugel"] = {
1285066,
},
["Verschlingende Ritualspitze sammeln"] = {
1285071,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_A01.m2"] = {
1285072,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B02.m2"] = {
1285073,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B01.m2"] = {
1285074,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B01.m2"] = {
1285075,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B02.m2"] = {
1285076,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B03.m2"] = {
1285077,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_C02.m2"] = {
1285078,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_D01.m2"] = {
1285079,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_D02.m2"] = {
1285080,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_A01.m2"] = {
1285081,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_B01.m2"] = {
1285082,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_B02.m2"] = {
1285083,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSpiked_C01.m2"] = {
1285084,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSpiked_D01.m2"] = {
1285085,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B03.m2"] = {
1285086,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Coconut_A01.m2"] = {
1285087,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Coconut_A02.m2"] = {
1285088,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_A01.m2"] = {
1285089,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_B02.m2"] = {
1285090,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_C01.m2"] = {
1285091,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A01.m2"] = {
1285092,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A02.m2"] = {
1285093,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A03.m2"] = {
1285094,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_B01.m2"] = {
1285095,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_B02.m2"] = {
1285096,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrass_A01.m2"] = {
1285097,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrass_A02.m2"] = {
1285098,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrassDry_A01.m2"] = {
1285099,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrassDry_A02.m2"] = {
1285100,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_A01.m2"] = {
1285101,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_B01.m2"] = {
1285102,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_B02.m2"] = {
1285103,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A01.m2"] = {
1285104,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A02.m2"] = {
1285105,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A03.m2"] = {
1285106,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_B01.m2"] = {
1285107,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_B02.m2"] = {
1285108,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusPricklyPear_B01.m2"] = {
1285109,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusPricklyPear_D02.m2"] = {
1285110,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_ShrubWild_A01.m2"] = {
1285111,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_ShrubWild_A02.m2"] = {
1285112,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FlowerAster_A01.m2"] = {
1285113,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FlowerAster_A03.m2"] = {
1285114,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_A01.m2"] = {
1285115,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_B02.m2"] = {
1285116,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_C01.m2"] = {
1285117,
},
["Schankkellner Bobs \"Waffen verboten\"-Ständer sammeln"] = {
1285118,
},
["[DNT] Cosmetic Arrow Missile"] = {
1285125,
1285126,
1285127,
},
["[DNT] First Area Complete - Conversation"] = {
1285128,
},
["[DNT] Cancel Missiles"] = {
1285131,
},
["[DNT] Checkpoint Cosmetic Aura"] = {
1285136,
},
["Blütenring des Sporenrufers"] = {
1285138,
},
["Rottmoors Sporenherz"] = {
1285139,
1309012,
},
["[DNT] Ghost Effect"] = {
1285140,
},
["[DNT] Squish Eggs"] = {
1285142,
1285144,
},
["[DNT] Ramp Boost"] = {
1285143,
},
["Wasserhindernis"] = {
1285145,
},
["[DNT] Summon Spider - Knockback"] = {
1285152,
},
["[DNT] Smash Cosmetic Aura"] = {
1285154,
},
["[DNT] Smash Cover"] = {
1285156,
1293728,
},
["[DNT] Smash Jump Charge"] = {
1285157,
1293724,
},
["Schützende Giftpilze"] = {
1285161,
},
["Explodierende Giftpilze"] = {
1285163,
},
["Nullify Guardian Attacks on Creature [DNT]"] = {
1285170,
},
["[DNT] Knife Visual"] = {
1285172,
},
["Göttliche Strafe"] = {
1285178,
1285186,
1285189,
1285376,
1318892,
1318936,
1318937,
1318939,
1318940,
1318941,
},
["[DNT] Investigate Dagger"] = {
1285185,
},
["Generator - Aqir Egg - Summon Larva"] = {
1285194,
1285195,
1285200,
},
["[DNT] Talking Head: Scenario C1 S3"] = {
1285208,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBush_A01.m2"] = {
1285217,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBush_A02.m2"] = {
1285218,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBush_B01.m2"] = {
1285219,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBushBlue_A01.m2"] = {
1285220,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBushBlue_A02.m2"] = {
1285221,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBushBlue_B01.m2"] = {
1285222,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BallCactus_A01.m2"] = {
1285223,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BallCactus_A02.m2"] = {
1285224,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BallCactus_B01.m2"] = {
1285225,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_Pine_B01.m2"] = {
1285226,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B02.m2"] = {
1285227,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B03.m2"] = {
1285228,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B04.m2"] = {
1285229,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B05.m2"] = {
1285230,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWild_A01.m2"] = {
1285231,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWild_A02.m2"] = {
1285232,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWild_B01.m2"] = {
1285233,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Tumbleweed_A02.m2"] = {
1285234,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Tumbleweed_B01.m2"] = {
1285235,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_A01.m2"] = {
1285236,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_B01.m2"] = {
1285237,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_B02.m2"] = {
1285238,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_B03.m2"] = {
1285239,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmStump_A01.m2"] = {
1285240,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmStump_A02.m2"] = {
1285241,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmLog_A01.m2"] = {
1285242,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmLog_A02.m2"] = {
1285243,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Baobab_B01.m2"] = {
1285244,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Baobab_C01.m2"] = {
1285245,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Baobab_C02.m2"] = {
1285246,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_BaobabYellow_B01.m2"] = {
1285247,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_BaobabYellow_C01.m2"] = {
1285248,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_BaobabYellow_C02.m2"] = {
1285249,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineRed_A01.m2"] = {
1285250,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_A01.m2"] = {
1285251,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_C01.m2"] = {
1285252,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_C02.m2"] = {
1285253,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_D01.m2"] = {
1285254,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineStump_A02.m2"] = {
1285255,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Blueberry_A01.m2"] = {
1285256,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Blueberry_B01.m2"] = {
1285257,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushBirch_A01.m2"] = {
1285258,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushBirch_B01.m2"] = {
1285259,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushLeafy_B01.m2"] = {
1285260,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushWillow_A01.m2"] = {
1285261,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushWillow_A02.m2"] = {
1285262,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushWillow_B01.m2"] = {
1285263,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ClubMoss_B01.m2"] = {
1285264,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ClubMoss_B02.m2"] = {
1285265,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Shrub_B01.m2"] = {
1285266,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_C01.m2"] = {
1285267,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Shrub_C01.m2"] = {
1285268,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_B01.m2"] = {
1285269,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_B02.m2"] = {
1285270,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_C02.m2"] = {
1285271,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_Ash_B01.m2"] = {
1285272,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineLog_B01.m2"] = {
1285273,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineStump_A01.m2"] = {
1285274,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_Ash_B02.m2"] = {
1285275,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_ClusterSmall_B01.m2"] = {
1285276,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_ClusterSmall_B02.m2"] = {
1285277,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B01.m2"] = {
1285278,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B02.m2"] = {
1285279,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B03.m2"] = {
1285280,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_B01.m2"] = {
1285281,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_C01.m2"] = {
1285282,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_C02.m2"] = {
1285283,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_D01.m2"] = {
1285284,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWildDry_A01.m2"] = {
1285285,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWildDry_A02.m2"] = {
1285286,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWildDry_B01.m2"] = {
1285287,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B01.m2"] = {
1285288,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B02.m2"] = {
1285289,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B03.m2"] = {
1285290,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B04.m2"] = {
1285291,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentSmall_C01.m2"] = {
1285292,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentSmall_C02.m2"] = {
1285293,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentSmall_C03.m2"] = {
1285294,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_C03.m2"] = {
1285295,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_FlowerBush_B02.m2"] = {
1285296,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_FlowerBush_B03.m2"] = {
1285297,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_BallCactus_B01.m2"] = {
1285298,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_BallCactus_B02.m2"] = {
1285299,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_BallCactus_C01.m2"] = {
1285300,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_Flower_B01.m2"] = {
1285301,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B04.m2"] = {
1285302,
},
["Den vermissten Raptor nach Hause schicken"] = {
1285373,
},
["[DNT] Gathering Credit"] = {
1285382,
},
["Dämonenjäger, Basis"] = {
1285383,
},
["[DNT] Movement Test"] = {
1285391,
},
["Schleier der Domanaar"] = {
1285392,
1294419,
},
["[DNT] Smash Target Warning"] = {
1285399,
},
["Schleier durchbrechen"] = {
1285401,
1285404,
1297522,
},
["Einsicht der Domanaar"] = {
1285403,
},
["[DNT] Smash - Near Hit"] = {
1285406,
1293729,
},
["Leerenverschlungen"] = {
1285418,
},
["Tobende Scherwinde"] = {
1285419,
1285425,
1285443,
1285444,
1285453,
1285616,
1297096,
1297111,
1312219,
},
["Verflüssigt"] = {
1285423,
},
["[DNT] Homeowner is Present"] = {
1285424,
},
["[DNT] Weekly - Attend Gathering Area Aura"] = {
1285428,
},
["[DNT] Postal Race Complete - Cover"] = {
1285429,
1287479,
},
["[DNT] Go Go Go"] = {
1285431,
},
["Turbulente Böen"] = {
1285447,
1285587,
},
["[DNT] Blood+ Shadow Active Aura"] = {
1285456,
},
["[DNT] Snow Pile Interact"] = {
1285462,
},
["[DNT] Talking Head: Zul'Aman - Major 01 - Intro"] = {
1285466,
},
["[DNT] Elemental Progress Tracker - Player"] = {
1285467,
},
["Zufrieren"] = {
1285475,
},
["[DNT] Shadow + Fire Fountain Active Aura"] = {
1285483,
},
["[DNT] Cosmetic Spawnin Missile"] = {
1285484,
1285501,
},
["[DNT] Magic Snow Pile"] = {
1285485,
},
["Kosmische Kaskade"] = {
1285493,
1285580,
1285581,
},
["Leerenhalsband"] = {
1285496,
},
["Rasende Bisse"] = {
1285499,
1286034,
},
["On Public Scenario 01 (DNT)"] = {
1285502,
},
["Palmenspross aus Zuldazar sammeln"] = {
1285511,
},
["Ausgewachsene Palme aus Zuldazar sammeln"] = {
1285512,
},
["Heranwachsende Palme aus Zuldazar sammeln"] = {
1285513,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_PalmLarge_A01.m2"] = {
1285514,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerBush_B01.m2"] = {
1285515,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerBush_B02.m2"] = {
1285516,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_C01.m2"] = {
1285517,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_D01.m2"] = {
1285518,
},
["[DNT Poison Breath"] = {
1286321,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_D02.m2"] = {
1285519,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_D03.m2"] = {
1285520,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_B01.m2"] = {
1285521,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_B02.m2"] = {
1285522,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_B03.m2"] = {
1285523,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_C01.m2"] = {
1285524,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Bush_A01.m2"] = {
1285525,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Bush_C01.m2"] = {
1285526,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Bush_D01.m2"] = {
1285527,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_B01.m2"] = {
1285528,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_B02.m2"] = {
1285529,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_B03.m2"] = {
1285530,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_A01.m2"] = {
1285531,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_A02.m2"] = {
1285532,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A01.m2"] = {
1285533,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A02.m2"] = {
1285534,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A03.m2"] = {
1285535,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A04.m2"] = {
1285536,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A05.m2"] = {
1285537,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Vines_A01.m2"] = {
1285538,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Vines_A02.m2"] = {
1285539,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Vines_A03.m2"] = {
1285540,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterGrass_B01.m2"] = {
1285541,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterGrass_B02.m2"] = {
1285542,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterGrass_C01.m2"] = {
1285543,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterClover_B01.m2"] = {
1285544,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterClover_B02.m2"] = {
1285545,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterClover_C01.m2"] = {
1285546,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_A01.m2"] = {
1285547,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B01.m2"] = {
1285548,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B02.m2"] = {
1285549,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B03.m2"] = {
1285550,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B04.m2"] = {
1285551,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_A01.m2"] = {
1285552,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_B01.m2"] = {
1285553,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_B02.m2"] = {
1285554,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_C01.m2"] = {
1285555,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_C02.m2"] = {
1285556,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_D01.m2"] = {
1285557,
},
["[DNT] Ramp Boost - Air Control"] = {
1285568,
},
["Halsbrecherisches Tempo"] = {
1285571,
},
["[DNT] Ley Lightning Visual"] = {
1285575,
},
["[DNT] Throwing Mail - Aura"] = {
1285577,
},
["[DNT] Active Fountain Aura"] = {
1285578,
1289049,
},
["Auskühlen"] = {
1285583,
},
["[DNT] Speed Boost Charge"] = {
1285601,
},
["Faction Override - Horde to Alliance (DNT)"] = {
1285603,
},
["[DNT] Teleport to Base at End of Lorewalk"] = {
1285608,
},
["Zu Gestalt zurückkehren"] = {
1285609,
1285611,
1315104,
1315106,
},
["Giftige Schlitzer"] = {
1285617,
1285618,
},
["Nexusspitze"] = {
1285621,
},
["Zum Boden springen"] = {
1285628,
},
["Ermächtigte Anstrengung"] = {
1285629,
},
["[DNT] Tick - Spawn Idle"] = {
1285632,
},
["[DNT]Show Icons On Map"] = {
1285638,
},
["Schreckensmarsch"] = {
1285640,
1285643,
1285647,
1285697,
1285711,
1285743,
1289900,
1297435,
1297437,
1297445,
1312865,
1312866,
},
["Eskortiert Kaparajunges"] = {
1285642,
},
["Play StayAwhile AKW - 2 [DNT]"] = {
1285648,
},
["Play StayAwhile AKW - 1 [DNT]"] = {
1285649,
},
["Verdächtig zuckende Tasche"] = {
1285650,
},
["Play TLS [DNT]"] = {
1285658,
1285675,
1296970,
1297097,
1297315,
1297347,
},
["Tyr beginnen"] = {
1285666,
1285667,
1285668,
1285670,
1302913,
1302915,
1302916,
1302923,
1302924,
1302925,
},
["Ermächtigtes Laufen"] = {
1285669,
},
["In der Tasche verstecken!"] = {
1285671,
},
["'In der Tasche verstecken!' abbrechen!"] = {
1285673,
},
["Untersucht"] = {
1285677,
},
["Seelenwinderzündung"] = {
1285681,
1287301,
1290569,
1293660,
1293664,
},
["[DNT] Klaxid Idle"] = {
1285682,
},
["Schwarzer Schleier"] = {
1285685,
},
["Ermächtigte Reise"] = {
1285686,
},
["[DNT] Arcane Aura"] = {
1285689,
},
["[DNT] Nexus Charged"] = {
1285690,
},
["Nekrotische Auflösung"] = {
1285693,
},
["[DNT] Siphoid Idle"] = {
1285694,
},
["Funkelndes Thorium"] = {
1285705,
},
["[DNT] Ethereal Trail Aura"] = {
1285706,
},
["Ewigkeit von Midnight"] = {
1285722,
1285723,
},
["[DNT] Whirlwind Hazard"] = {
1285730,
1285731,
},
["Heulender Mahlstrom"] = {
1285732,
1285828,
1286215,
1287225,
1287243,
1287302,
1301549,
1309058,
},
["Verheißungsvollen Picknickkorb sammeln"] = {
1285734,
},
["Verheißungsvolle Brotzeitbox sammeln"] = {
1285735,
},
["Schlängelndes Entkommen"] = {
1285752,
1285759,
},
["Einschlag des schlängelnden Entkommens"] = {
1285753,
1285760,
},
["Schlangen entkommen!"] = {
1285755,
1285762,
},
["[DNT] Cosmetic Cast - Shadow"] = {
1285764,
1285765,
1285769,
1285802,
1286363,
1291456,
},
["Pin-o-Matic-Kamera"] = {
1285766,
},
["[DNT] Highlight Sprint"] = {
1285767,
},
["Pin-o-Matic-Kamera abbrechen"] = {
1285768,
},
["[DNT] Arcane Spark Periodic"] = {
1285793,
},
["Lasst die Bestien frei"] = {
1285794,
},
["12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel (RRN)"] = {
1285803,
},
["[DO NOT USE]monk ring but 10 min"] = {
1285805,
},
["Spielzeug aufräumen"] = {
1285809,
},
["[DNT][Not show]"] = {
1285822,
},
["[DNT]Summon 1 for ux test"] = {
1285826,
},
["Überlastungsladung"] = {
1285827,
},
["Geschlossenen Kochtopf der Sin'dorei sammeln"] = {
1285829,
},
["Offenen Kochtopf der Sin'dorei sammeln"] = {
1285830,
},
["[DNT] Toss Battery - Pylon Self Damage"] = {
1285837,
},
["Manifestation des Schreckens"] = {
1285840,
1285842,
1285844,
1285846,
1290316,
1308729,
},
["Unangreifbar"] = {
1285847,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANE01.M2"] = {
1285855,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANE06.M2"] = {
1285856,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANEROW03.M2"] = {
1285857,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANEROW04.M2"] = {
1285858,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] PA_CROP_BIGBANANA.M2"] = {
1285859,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8RIV_FarmCabbage_Single_01.m2"] = {
1285860,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8RIV_FarmCabbage_Single_02.m2"] = {
1285861,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10DG_Dragon_Fruit02.m2"] = {
1285862,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11ETI_Main_Plant_Lettuce_B01.m2"] = {
1285863,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11ETI_Main_Plant_Lettuce_C01.m2"] = {
1285864,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11ETI_Main_Plant_Lettuce_C02.m2"] = {
1285865,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Banana_Bunch01.m2"] = {
1285866,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_PalmLarge_B01.m2"] = {
1285867,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_PalmLarge_B02.m2"] = {
1285868,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Oasis_Plant_AccentFern_A01.m2"] = {
1285869,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Oasis_Plant_AccentFern_B01.m2"] = {
1285870,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Oasis_Plant_AccentFern_B02.m2"] = {
1285871,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_Banana_A01.m2"] = {
1285872,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_Banana_A02.m2"] = {
1285873,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_Banana_A03.m2"] = {
1285874,
},
["Kochtopfdeckel der Sin'dorei sammeln"] = {
1285875,
},
["Schlangenruferstachel sammeln"] = {
1285876,
},
["[DNT] Race Start"] = {
1285880,
1285881,
1293777,
1293779,
1293795,
},
["[DNT] Speed Zone"] = {
1285884,
},
["[DNT] Race Cancel"] = {
1285888,
},
["[DNT] Player On Race Course"] = {
1285889,
},
["Zurück auf die Strecke!"] = {
1285890,
},
["Event Send Test (DNT)"] = {
1285891,
},
["[DNT] Ping Sprint Charge Bunny"] = {
1285893,
},
["Sha-verzerrte Eule"] = {
1285897,
},
["[DNT] Speed Pickup Cosmetic"] = {
1285899,
},
["Gift abwerfen"] = {
1285901,
},
["Porträt-Rahmenmodus"] = {
1285910,
},
["Zermürbende Fixierung"] = {
1285911,
1286178,
1298229,
1309403,
1310745,
1311682,
1311976,
1312635,
1312854,
},
["Quadrat-Rahmenmodus"] = {
1285913,
},
["[DNT] Course Boundary 01"] = {
1285916,
},
["12.0.1 Devourer - Q07 - Override Name (SMART) [DNT]"] = {
1285917,
},
["Teleportiert nach Quel'Danas"] = {
1285921,
},
["Titanen beginnen"] = {
1285927,
1285928,
1285929,
1285930,
},
["Teleport to Dalaran [DNT]"] = {
1285931,
},
["Void - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1285932,
},
["[DNT] Poison Orb Channeling"] = {
1285952,
},
["Ula'teks Präsenz"] = {
1285961,
1285965,
},
["Bootsexplosion"] = {
1285966,
1297371,
},
["Geisterbeschwörung"] = {
1285971,
1286136,
},
["Gespenster beschwören"] = {
1285972,
1285973,
},
["Ätzende Woge"] = {
1285979,
1285985,
},
["Giftgeschosse"] = {
1285980,
1285981,
1289232,
1289241,
1289242,
1289243,
1291587,
1291588,
1291668,
1295016,
1295021,
1295026,
1295027,
1295030,
},
["Ohrenbetäubende Qual"] = {
1285986,
1292022,
},
["[DNT] Cosmetic - Shoot Bow and Set on Fire"] = {
1285993,
},
["Pyloneruption"] = {
1286009,
},
["Perfektionierte Vantusrunen"] = {
1286013,
},
["Perfektionierte Schriftstücke"] = {
1286014,
},
["Perfektioniertes Mahlen"] = {
1286015,
},
["Perfektionierte Tinten"] = {
1286016,
},
["Perfektionierte Verträge"] = {
1286017,
},
["Perfektionierte Chiffren"] = {
1286018,
},
["[DNT] Aura - Collision"] = {
1286019,
},
["[DNT] Summon - Collision"] = {
1286020,
},
["[DNT] Cancel All"] = {
1286035,
},
["[DNT] Dirty Dogs"] = {
1286053,
},
["Kill Credit (DNT) + Hog Aggro"] = {
1286054,
},
["Initial Set Up Complete (DNT)"] = {
1286057,
},
["Teleport: Tol Dagor ODER Lehrensucherbasis"] = {
1286061,
},
["Barrierenziel - nur Ton"] = {
1286064,
},
["[DNT]Visual Improvement Aura"] = {
1286068,
},
["[DNT] Teleport to Uldaman"] = {
1286069,
},
["Widget anzeigen"] = {
1286088,
1286091,
},
["Aqir Spawn Action Cleanup (DNT)"] = {
1286093,
},
["[DNT] 12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel - Ulatek (RRN)"] = {
1286098,
},
["Kill Credit & Teleport (DNT)"] = {
1286103,
},
["Play movie [DNT]"] = {
1286104,
1286108,
1286122,
1286160,
1298000,
},
["Seitenverhältnis ändern"] = {
1286105,
},
["[DNT] Old dont use"] = {
1286107,
},
["Teleport: Arena der Leerennarbe"] = {
1286119,
1289777,
},
["[DNT] Volitile Titan - Unstable Aura"] = {
1286129,
},
["[DNT] Fountain Type Visual Aura"] = {
1286130,
1286131,
1286132,
},
["Negative Reaktion"] = {
1286134,
},
["Faulblüte"] = {
1286135,
1286533,
},
["Erinnerungen an Alleria"] = {
1286142,
1286143,
},
["[DNT] Runner Speed Boost + Cosmetic"] = {
1286147,
},
["[DNT] Runner Speed Boost Periodic"] = {
1286148,
},
["[DNT] Immune to Smash"] = {
1286149,
},
["[DNT] Frostbolt Target"] = {
1286159,
},
["Rasender Verfall"] = {
1286161,
1286168,
},
["Transportmittel beschwören"] = {
1286171,
1286186,
1286421,
1286426,
1290930,
1290932,
},
["Zu Stein!"] = {
1286180,
},
["Generator - Aqir Larva - Mature into Drone"] = {
1286191,
},
["Generator - Aqir Egg - Summon Larva - Larva Aura"] = {
1286193,
1286235,
},
["Zu Stein 2!"] = {
1286198,
},
["Generator - Aqir Larva - Mature into Scarab"] = {
1286202,
},
["Unfreiwilliger Ausstoß"] = {
1286222,
},
["Eintrittskontrolle"] = {
1286228,
},
["Generator - Aqir Larva - Mature Action Set"] = {
1286245,
},
["[DNT] Add to Scenario Big One"] = {
1286249,
},
["[DNT] Shadow Barrier"] = {
1286250,
1312875,
1317725,
1320510,
},
["[DNT] Abandon Q1"] = {
1286265,
},
["[DNT] Root Ghost"] = {
1286267,
},
["[DNT]Died and summon a ghost"] = {
1286268,
},
["Geisteraufdeckungsauslöser"] = {
1286269,
},
["[DNT] Cosmetic battle roar"] = {
1286270,
},
["Überraschung aus Landros goldener Beutekiste"] = {
1286271,
},
["Rachsüchtige Verfolgung"] = {
1286272,
1286274,
1286325,
},
["Segen des Elans"] = {
1286273,
},
["[DNT] Cam Shake"] = {
1286302,
},
["Cosmetic - On Fire - 3 seconds current target [DNT]"] = {
1286307,
},
["Schattenzahn"] = {
1286308,
1286310,
1286324,
1286326,
1286330,
},
["[DNT] Medium Event Selector"] = {
1286313,
},
["Auflösungsverzögerung und Transport"] = {
1286314,
},
["Stab der Fesseln"] = {
1286315,
},
["Virulente Faulblüte"] = {
1286316,
},
["Trägt den Stab der Fesseln"] = {
1286317,
1287067,
},
["Einschränkende Fesseln"] = {
1286319,
1286730,
},
["Scenario 01 Aura (DNT)"] = {
1286322,
},
["DNT - Shadowguard"] = {
1286328,
},
["DNT - Ethereal"] = {
1286329,
},
["Countdown zum Verlassen"] = {
1286331,
},
["Carry Staff of Shackles [DNT]"] = {
1286332,
},
["Bonus Event (DNT)"] = {
1286336,
},
["Play conversation  [DNT]"] = {
1286341,
},
["The Stormwind Extraction Scenario Launch [DNT]"] = {
1286348,
},
["Blutige Reaktion"] = {
1286354,
1286355,
1291544,
1291547,
},
["Trägt den Stab des Gifts"] = {
1286359,
1286364,
},
["Stab des Gifts"] = {
1286360,
},
["[DNT]  Fire + Blood Active Aura"] = {
1286365,
},
["Brennende Reaktion"] = {
1286368,
1286377,
},
["Übles Triefen"] = {
1286369,
1286775,
1294652,
},
["[DNT] Shadow Fountain Pool"] = {
1286384,
},
["Zugang zu Archiven"] = {
1286385,
1286387,
1292074,
},
["Kürzlich medikalisiert"] = {
1286395,
1286401,
},
["Schreckensklage"] = {
1286399,
1308011,
},
["Cosmic Void Poof [DNT]"] = {
1286405,
},
["Leerenfunke"] = {
1286408,
},
["Blitzschlag ausweichen"] = {
1286423,
1286428,
},
["[DNT] Profaned Sarcophagus Aura"] = {
1286429,
1286432,
},
["[DNT] Lightning"] = {
1286430,
1286431,
1286433,
},
["Blitztänzer"] = {
1286434,
},
["Geisterhäme"] = {
1286441,
1286449,
1286498,
1310751,
},
["[DNT] 12.0 - Housing - Endeavors - Kun Lai - Spline Switch - Horde (RPS)"] = {
1286445,
},
["[DNT] Storyteller Conversation"] = {
1286450,
},
["[DNT] 12.0 - Housing - Endeavors - Kun Lai - Spline Switch - Alliance (RPS)"] = {
1286459,
},
["Übler Guss"] = {
1286461,
1286464,
1290893,
},
["Segen des hartnäckigen Sieges"] = {
1286499,
},
["Boshafter Seelenwinder"] = {
1286503,
},
["[DNT] Cosmetic Area Necrotic"] = {
1286505,
},
["[DNT] Add to Ritual Event"] = {
1286524,
1286528,
},
["Bestickte Pustelfangtasche sammeln"] = {
1286526,
},
["Schuppenhautbeutel mit Fangzahn sammeln"] = {
1286527,
},
["Ensemble: Azsharas Dunkelschuppengewandung"] = {
1286531,
},
["Ensemble: Azsharas Tiefenschuppengewandung"] = {
1286532,
},
["Reittier der Haranir zurücksetzen"] = {
1286534,
},
["[DNT] Venom Empowered Cosmetic"] = {
1286538,
1286544,
},
["[DNT] Cosmetic Channel - WAChant"] = {
1286539,
},
["[DNT] 12.0.5 Prop Hunt - End of Game, after looting reward chest (object)"] = {
1286550,
},
["[DNT] Remove Guardian Pup Aura"] = {
1286551,
},
["[DNT] RP Ongoing"] = {
1286555,
1286556,
},
["[DNT] Kill Credit: Barricade"] = {
1286561,
},
["Spielercharakteraussehen klonen"] = {
1286563,
},
["[DNT] Fake You Guardian"] = {
1286564,
},
["[DNT] Fake You Guardian Aura - Alliance"] = {
1286567,
},
["Leerensickern"] = {
1286571,
},
["Gähnender Riss"] = {
1286572,
},
["[DNT] Serpent-Caller Cosmetic"] = {
1286579,
},
["Toast Complete (DNT)"] = {
1286581,
1288515,
},
["Bündel mit Nebelwappen des Abenteurers"] = {
1286592,
},
["Säckchen mit Nebelwappen des Champions"] = {
1286602,
},
["Paket mit Nebelwappen des Helden"] = {
1286604,
},
["Tasche mit Nebelwappen des Veteranen"] = {
1286605,
1296002,
},
["Leerenverderbter Hexadler"] = {
1286606,
},
["Leerenvernarbtes Adlerküken"] = {
1286610,
},
["Triumphales Säckchen mit Nebelwappen des Champions"] = {
1286611,
},
["Feierliches Paket mit Nebelwappen des Helden"] = {
1286612,
},
["Glorreiche Sammlung mit Nebelwappen der Mythen"] = {
1286613,
},
["Ehrwürdiges Säckchen mit Nebelwappen des Veteranen"] = {
1286614,
},
["[DNT] March of Time"] = {
1286615,
1286616,
},
["Zorn der Aqir"] = {
1286619,
},
["Spaltendes Gerinnsel"] = {
1286621,
1286622,
1286626,
1286627,
1286630,
1286631,
},
["[DNT]Highlight + Quest DoT"] = {
1286624,
},
["[DNT] Teleport to Dalaran"] = {
1286625,
},
["[DNT] Void Torch"] = {
1286633,
},
["Klops"] = {
1286634,
1289605,
1289806,
},
["[DNT] Spawn VFX"] = {
1286649,
},
["[DNT] Is Spawngroup Alive - Periodic"] = {
1286650,
},
["[DNT] Is Spawngroup Alive - Ping"] = {
1286651,
},
["[DNT] Citizens of Dalaran!"] = {
1286652,
},
["[DNT] Ping Brann"] = {
1286656,
1286657,
1290326,
1290328,
},
["Geliehene Macht des Geschichtenerzählers"] = {
1286661,
1286663,
},
["Ende von Besessen"] = {
1286662,
1307883,
},
["Illusionäre Münzen"] = {
1286664,
},
["[DNT] Ping Memory Amani"] = {
1286666,
},
["Zum Äußeren Westlichen Tor teleportieren"] = {
1286676,
},
["Zum Inneren Westlichen Tor teleportieren"] = {
1286678,
},
["[DNT] Spirit Flame Dunk"] = {
1286679,
1289315,
},
["Geisterbelebung"] = {
1286681,
1289369,
},
["Geisterhafte Infusion"] = {
1286682,
1289373,
},
["[DNT] Add to Major01"] = {
1286684,
},
["Fischschwarm einsammeln"] = {
1286691,
1286697,
1286698,
},
["Broken Amani Urn - Treasure Tracking"] = {
1286695,
},
["Angeln der Abgrundfischer"] = {
1286703,
1286820,
1293613,
1293615,
1293618,
},
["Abgrundblase beschwören"] = {
1286705,
},
["On Boss Finale Scenario 01 (DNT)"] = {
1286707,
},
["Vergiftetes Netz"] = {
1286720,
},
["Arkanermächtigt"] = {
1286727,
},
["Toxische Schlinge"] = {
1286728,
1286731,
},
["A Tarnished Amani Glaive - Quest Tracking"] = {
1286732,
},
["Als Opfer markiert"] = {
1286734,
1291027,
1291030,
1291031,
},
["[DNT] Spirit Pyre Cosmetic"] = {
1286738,
},
["[DNT] Spirit Flame - Ping 01"] = {
1286739,
},
["[DNT] Spirit Flame - Ping 02"] = {
1286740,
},
["[DNT] Spirit Flame - Ping 03"] = {
1286741,
},
["[DNT] Spirit Flame - Bonfire Aura"] = {
1286742,
},
["[DNT] Summon Spirit Flame - Multi"] = {
1286750,
},
["[DNT] Summon Spirit Flame - Missile"] = {
1286751,
},
["Algalon"] = {
1286758,
1291177,
},
["[DNT] Summon Spirit Flame - Summon"] = {
1286759,
},
["[DNT] Spirit Flame - Summoned"] = {
1286761,
},
["Arkanerfülltes Ritual"] = {
1286766,
},
["[DNT] Spirit Flame Summon - Ping"] = {
1286768,
},
["Supply Wagon Player Area Trigger [DNT]"] = {
1286771,
},
["[DNT] Summon Undead Buff - Multi"] = {
1286777,
},
["[DNT] Summon Undead Buff - Missile"] = {
1286779,
},
["[DNT] Summon Undead Buff - Summon"] = {
1286780,
},
["[DNT] Summon Vis"] = {
1286781,
},
["Nachschubwageneskorte"] = {
1286783,
},
["Ice Block {DNT}"] = {
1286787,
},
["Zitterndes Gewebe"] = {
1286790,
1286794,
1286795,
1286843,
},
["[DNT] Spirit Flame - Bonfire Complete Aura"] = {
1286798,
},
["Pfad des blühenden Dickichts"] = {
1286801,
},
["Pfad des brutalen Kämpfers"] = {
1286804,
},
["Pfad des würdigen Aspiranten"] = {
1286807,
},
["Pfad des gerissenen Schmugglers"] = {
1286809,
},
["Pfad der giftigen Evolution"] = {
1286812,
},
["[DNT] Necromantic Blight Aura"] = {
1286821,
},
["Abgrundblase einsammeln"] = {
1286822,
},
["Hinterhältiges Rudel"] = {
1286825,
},
["Schwimmer abbrechen"] = {
1286826,
1293619,
},
["Pfad des heiligen Tempels"] = {
1286828,
},
["Angelblase anpingen - Despawn"] = {
1286830,
},
["Pfad der schlummernden Eroberers"] = {
1286831,
},
["Nekrotische Dämpfe"] = {
1286834,
1286835,
},
["Jaktu's Cursed Blade - Quest Tracking"] = {
1286836,
},
["Auf dem Weg ins Grab"] = {
1286837,
1286840,
1297906,
1308330,
},
["[DNT] Fire Dunk"] = {
1286844,
1286845,
},
["Eisiger Befall"] = {
1286847,
1286853,
1286854,
1286861,
1286888,
1286891,
},
["[DNT] Fire Dissolve + transform invis stalker"] = {
1286848,
},
["Explodierende Leichenschlangen"] = {
1286849,
},
["Zorn der Gefesselten"] = {
1286860,
1286881,
1286884,
1294924,
1307367,
1312633,
1318311,
},
["[DNT] Score - Fish Points V2"] = {
1286862,
},
["Teamumriss"] = {
1286865,
},
["Nachschubwagen in Gefahr"] = {
1286870,
},
["Gifteinschlag"] = {
1286875,
1286876,
1286878,
},
["Jaktu lacht - Ereignis"] = {
1286879,
},
["Cast Feign Death (Poison FX)"] = {
1286882,
},
["Düsterbombe"] = {
1286895,
1286901,
1286902,
1310881,
1310882,
1310883,
},
["Kosmetischer Eiersucher"] = {
1286903,
1287935,
1310510,
1320142,
1320143,
1320159,
1320161,
},
["Schleier des Zwielichts"] = {
1286912,
1290964,
1292572,
},
["Ewiger Nachteinbruch"] = {
1286918,
1310752,
1312339,
1313534,
},
["Boss Finale Toast Complete (DNT)"] = {
1286920,
},
["Eisgebundene Flammen"] = {
1286921,
1286922,
1294562,
},
["Zuflucht der Hal'hadar"] = {
1286938,
},
["Transfer into Scenario (DNT)"] = {
1286939,
1298359,
},
["Transfer back to Overworld (DNT)"] = {
1286941,
},
["Anglergreifhaken"] = {
1286943,
},
["Donnerschnee"] = {
1286948,
},
["Sporenauftrieb"] = {
1286950,
},
["[DNT] Test Screen Effect"] = {
1286952,
},
["[DNT] Test NPC Aura"] = {
1286956,
},
["d 12.0.7 Showdowns - Naigtal - Nagle Pool - WQ Floating Shroom Jump"] = {
1286962,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Visual"] = {
1286965,
},
["[DNT] Angler Grapple"] = {
1286968,
1287277,
1287279,
1289749,
1289752,
1289753,
1294265,
1294266,
},
["Mal des Hexfürsten"] = {
1286971,
},
["Loa Trinket - Quest Tracking"] = {
1286976,
},
["School of Fish - Visual"] = {
1286981,
},
["Reparaturwerkzeug"] = {
1286983,
1287019,
1288212,
},
["Giftwoge"] = {
1286987,
1286992,
1286997,
1287003,
1287177,
1305959,
1305960,
1305962,
1305963,
1306120,
1312156,
},
["Harpunentau - Sprungangriff"] = {
1286995,
},
["Zähflüssige Zyste"] = {
1287008,
1287205,
1287460,
},
["[DNT] Remove Item - Loa Trinket"] = {
1287016,
},
["Giftflut"] = {
1287023,
1287024,
1287034,
1288076,
1288078,
1288082,
1288083,
1288086,
1297613,
1297614,
1297615,
1297616,
1307170,
1313101,
1313109,
},
["12.1 Ulatek - Faction Feature - Temple - Major Event 02 - Repair Supplies 03 - Heal % [DNT]"] = {
1287030,
},
["[DNT] Fish - Glow Aura"] = {
1287031,
},
["Platziert den Stab des Gifts"] = {
1287040,
},
["Stab des Gifts platzieren"] = {
1287048,
},
["Sturmkämpfer"] = {
1287059,
1287072,
1287073,
1287078,
1287083,
1307324,
},
["Latenter Kultist"] = {
1287060,
1287198,
1287264,
1288554,
1289180,
1289183,
1289985,
1292899,
1307936,
},
["Platziert den Stab der Fesseln"] = {
1287061,
},
["Stab der Fesseln platzieren"] = {
1287062,
},
["Zul'jarra Signal geben"] = {
1287064,
},
["Stab der Schlangen"] = {
1287066,
},
["Place Staff of Serpents [DNT]"] = {
1287068,
},
["Stab der Schlangen platzieren"] = {
1287069,
},
["Anmut der Loa"] = {
1287070,
1287081,
1314938,
},
["Zusätzlicher Schutz"] = {
1287079,
},
["Abscheuliche Häutung"] = {
1287082,
1287086,
1287113,
1287172,
1287173,
},
["Forgotten Mask - Quest Tracking"] = {
1287084,
},
["Astwehr"] = {
1287085,
1287101,
},
["Cracked Skull - Quest Tracking"] = {
1287092,
},
["In Sicherheit teleportieren abbrechen"] = {
1287093,
},
["[DNT] Damaged Loa Trinket - Quest Tracking"] = {
1287097,
},
["Stab der Schlangen tragen"] = {
1287098,
1287163,
},
["Elementarbarriere"] = {
1287117,
},
["Leben auffüllen"] = {
1287119,
},
["[DNT] Shadow Fountain Pool area trigger"] = {
1287144,
},
["Schattige Reaktion"] = {
1287145,
1287146,
},
["Wabernde Flammen"] = {
1287147,
1292797,
1294018,
1294020,
},
["Wirbelndes Eis"] = {
1287148,
1292798,
1294073,
1294074,
},
["[DNT] Banners of Might - Reduce Stack"] = {
1287154,
1288084,
},
["Drähte herausreißen"] = {
1287159,
1288140,
},
["[DNT] Snake Shoulders"] = {
1287164,
},
["Herausgerissene Drähte"] = {
1287166,
1288139,
},
["[DNT] Speak to Dying Warrior"] = {
1287167,
},
["[DNT] Ping Amani at Battle Start"] = {
1287169,
},
["Herz der Med'jai"] = {
1287170,
},
["[DNT] Speak to Vengeful Spirit"] = {
1287179,
1289526,
},
["[DNT] Frost Grub Spawn Aura"] = {
1287188,
},
["Erneuerung der Schlange"] = {
1287189,
1312144,
1312145,
},
["Inspiration Banner - Area Trigger Visual [DNT]"] = {
1287192,
},
["[DNT] Signal Self"] = {
1287194,
},
["Giftiger Speichelsturz"] = {
1287195,
1287223,
1287224,
},
["[DNT] Enrage"] = {
1287197,
1287212,
},
["Verseuchtes Toxin"] = {
1287200,
1287222,
1287226,
1287227,
1287230,
},
["[DNT] Speak to Scout"] = {
1287202,
},
["Glutmarkiert"] = {
1287209,
1289240,
1289252,
},
["[DNT] Venom Totem - Danger Zone"] = {
1287211,
},
["[DNT] Riding Yak - Summon 2"] = {
1287214,
},
["Takeln"] = {
1287235,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Visual (Purple)"] = {
1287237,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump (Purple)"] = {
1287238,
},
["Spektralschlingen"] = {
1287250,
1287260,
1287265,
1299010,
1299033,
1299059,
1299063,
1299069,
1300012,
1300530,
1300531,
1302692,
1308927,
1316710,
},
["[DNT]Boss 1 Jump Charge"] = {
1287251,
1287253,
},
["[DNT] Gorger Mining"] = {
1287259,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump (Horizontal)"] = {
1287261,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump Visual (Horizontal)"] = {
1287262,
},
["Fesselschrein"] = {
1287269,
},
["Giftzahnklinge"] = {
1287271,
},
["Knirschende Extraktion"] = {
1287278,
1287551,
1287553,
1287578,
1287878,
1287899,
1288052,
1288151,
1288268,
1288493,
1288784,
1289421,
},
["[DNT] Mauler Digging"] = {
1287281,
},
["[DNT] Void Cosmic Precast Base State"] = {
1287283,
},
["Von Zul'jan Besitz ergreifen"] = {
1287284,
1287290,
1287673,
},
["Stärke von Sargeras"] = {
1287291,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso"] = {
1287292,
},
["Vipernhiebklinge"] = {
1287295,
1287305,
},
["Giftspurt"] = {
1287312,
1287314,
1287315,
1287316,
1287320,
},
["Essenzzerreißen"] = {
1287322,
1287426,
1287427,
1287434,
1287983,
1287987,
},
["Kühlexplosion"] = {
1287324,
1287815,
},
["Giftwelle"] = {
1287330,
1294637,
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
["Überladener Manaling"] = {
1287339,
},
["Teleport Normal (DNT)"] = {
1287348,
1287349,
},
["Teleport Far Away (DNT)"] = {
1287352,
},
["Leerenberührter Schnappdrache"] = {
1287357,
},
["Leerenverderbter Luchs"] = {
1287359,
},
["[DNT] Player In Area"] = {
1287363,
},
["[DNT] React - Trigger"] = {
1287364,
},
["[DNT] React"] = {
1287365,
},
["Leerengebadeter Schnappdrache"] = {
1287374,
},
["Leerenberührtes Küken"] = {
1287376,
},
["Leerenberührtes Luchsjunges"] = {
1287380,
},
["[DNT] Flag Cooldown Quest"] = {
1287382,
},
["[DNT] Clear Cooldown Quest"] = {
1287383,
},
["[DNT] Adoption!"] = {
1287386,
},
["[DNT] Delayed Adoption"] = {
1287387,
},
["[DNT] Denied Adoption"] = {
1287388,
},
["[DNT] Diver - Boss Despawn"] = {
1287392,
1287393,
},
["[DNT] Cancel Guardian Pup"] = {
1287399,
},
["Zittern"] = {
1287402,
},
["Atem holen"] = {
1287404,
1287408,
},
["Atemanzeige - Steigt um 30"] = {
1287405,
},
["[DNT] Breath Refill B"] = {
1287406,
},
["[DNT] Breath Refill C"] = {
1287407,
},
["Vorladetraining"] = {
1287409,
1287410,
1287411,
1287412,
},
["Monster der Barriere B3"] = {
1287415,
1287432,
},
["Monster der Barriere B"] = {
1287416,
1287441,
},
["Wutmaschinenexplosion"] = {
1287422,
},
["Monster der Barriere C"] = {
1287423,
1287424,
},
["Leerenberührte Kugeln"] = {
1287425,
},
["Monster der Barriere B2"] = {
1287429,
1287442,
},
["Hitzeaustausch"] = {
1287430,
1287440,
},
["Hauptwutmaschinenexplosion"] = {
1287431,
},
["Endlose Mitternacht"] = {
1287447,
},
["Zerrissene Leere"] = {
1287451,
1287452,
},
["Lichthakengreifer"] = {
1287466,
},
["Supply Wagon Destination - Circle + Arrow [DNT]"] = {
1287473,
},
["[DNT] Summon Soulcoiler Soul - Missile"] = {
1287481,
},
["[DNT] Summon Soulcoiler Soul - Summon"] = {
1287482,
},
["Ping Soulcoiler Soul [DNT]"] = {
1287487,
},
["Mini-Kruul"] = {
1287493,
},
["[DNT] Cancel Client Scene Aura"] = {
1287494,
},
["Flugrausch"] = {
1287500,
},
["[DNT] Destroying"] = {
1287501,
},
["Eierstampfen"] = {
1287505,
},
["Attrappe erschaffen"] = {
1287507,
},
["Zermalmende Fluten"] = {
1287508,
1287513,
1287520,
1287522,
1287552,
},
["send event (DNT)"] = {
1287510,
1287712,
},
["Rückzug des Schwarmbewusstseins"] = {
1287531,
},
["Spawn Feather [DNT]"] = {
1287532,
},
["Grabesvorstoß"] = {
1287533,
1287558,
1288792,
},
["Furiostraza"] = {
1287534,
},
["Vergifteter Parasit"] = {
1287537,
},
["[DNT] Create Orange Swamp Leech"] = {
1287538,
},
["Ensemble: Verziertes Grafengewand"] = {
1287542,
},
["Kosmetisch - Eigenleerenexplosion"] = {
1287554,
},
["Rune des Nachklangs"] = {
1287555,
1287663,
1287665,
},
["Destroy Repair Supplies Items [DNT]"] = {
1287556,
},
["Dreckwelle"] = {
1287559,
},
["Dunkle Beschwörungen"] = {
1287562,
1287564,
},
["Brutruf"] = {
1287563,
1287567,
1287577,
},
["Arkanes Nachbild"] = {
1287566,
1287658,
1287694,
},
["Donnernde Schläge"] = {
1287568,
1287575,
1287576,
},
["Schlamm"] = {
1287569,
1287581,
},
["Besessenheit aufheben"] = {
1287572,
1287580,
},
["Verschlammt"] = {
1287579,
},
["Knotiger Sumpfstock"] = {
1287583,
},
["Schlammblitz"] = {
1287586,
},
["[DNT] Abandon Q3"] = {
1287589,
},
["[DNT] Abandon Q2"] = {
1287590,
},
["Elastischer Abpraller"] = {
1287591,
},
["Ätzender Windling"] = {
1287592,
},
["Gelbsüchtiger Kriecher"] = {
1287593,
},
["Nachtfellkapara"] = {
1287594,
},
["Rückhandschlag"] = {
1287596,
1320703,
},
["Geschmeidiger Schlangenbeißer"] = {
1287598,
},
["Steter Quakfrosch"] = {
1287599,
},
["Verfluchte Brut"] = {
1287600,
},
["Schlammstrahl"] = {
1287602,
1288361,
},
["Herbstschnappling"] = {
1287603,
},
["[DNT] Create Red Snap Lizard"] = {
1287604,
},
["[DNT] Create Green Python"] = {
1287605,
},
["[DNT] Create Blue Swamp Toad"] = {
1287606,
},
["[DNT] Create Dark Ferret"] = {
1287607,
},
["[DNT] Create Dark Capybara"] = {
1287608,
},
["[DNT] Create Yellow Python"] = {
1287609,
},
["[DNT] Create Caustic Writhling"] = {
1287610,
},
["Verlorener Ritualspeer"] = {
1287611,
1287631,
1287703,
1288949,
},
["Steintelekinese"] = {
1287614,
1287615,
1287616,
1287633,
1287636,
1287640,
1288326,
1288330,
1288331,
1288349,
},
["Giftiger Speer"] = {
1287628,
},
["[DNT] Time of Day - Midnight"] = {
1287630,
},
["Ätzender Fächer"] = {
1287641,
1287642,
1287644,
1287645,
1287660,
1287661,
},
["[DNT] Collar"] = {
1287646,
},
["Losketten"] = {
1287647,
1292525,
1292543,
},
["Sporenfall"] = {
1287652,
1287654,
},
["Entfesselter Koloss"] = {
1287655,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Missle/Beam"] = {
1287657,
},
["Mal des Tiefenpirschers"] = {
1287659,
},
["Zu wütend zum Sterben"] = {
1287666,
},
["[DNT] Jan'alai"] = {
1287668,
},
["Tod ausatmen"] = {
1287670,
1287671,
},
["[DNT] Talking Head: Scenario C4 S3"] = {
1287674,
},
["Durst der Loa"] = {
1287675,
1287676,
1287678,
1287682,
},
["Cosmetic - Necro Teleport In"] = {
1287691,
},
["Schnappdrache der Tiefenpirscher"] = {
1287693,
},
["Zufälliger Name"] = {
1287697,
1287698,
1287707,
1287757,
1287948,
},
["[DNT] Spellvis for Gal'fon's Bow"] = {
1287701,
},
["Abgetrennte Woge"] = {
1287702,
},
["Zurückgeben"] = {
1287705,
},
["[DNT]Paladins Door"] = {
1287710,
},
["Reinigender Atem"] = {
1287711,
1287715,
1287716,
1287724,
},
["[DNT]Paladins Door Visual"] = {
1287714,
},
["Abgeworfen"] = {
1287717,
1292702,
},
["Essenz zurückholen"] = {
1287718,
1309979,
},
["Geistauslöschung"] = {
1287722,
1300665,
},
["Aspekt der Schlange"] = {
1287723,
1287732,
},
["Mandat der Leere"] = {
1287725,
},
["Nachbarschaftshändler"] = {
1287726,
1287729,
1287783,
1288307,
},
["Fähigkeit 1"] = {
1287736,
},
["Erdgrab"] = {
1287737,
1287741,
1287743,
1287745,
1287746,
1287769,
},
["[DNT] Outside"] = {
1287739,
1287740,
1291509,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Fire Visual - Right Hand"] = {
1287749,
},
["[DNT] Summon Skeleton"] = {
1287751,
1287762,
1287776,
1287785,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Fire Visual - Left Hand"] = {
1287753,
},
["Spaßvogel"] = {
1287755,
},
["Fließender Riss"] = {
1287761,
1287763,
1287764,
1287766,
},
["Rustikales Spielzeug"] = {
1287767,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Honor Credit"] = {
1287775,
},
["[DNT] Memories of Alleria"] = {
1287778,
1287779,
},
["[DNT] Talking Head: Scenario C1 S5"] = {
1287782,
},
["Tindral 'Keimende Aura' immun"] = {
1287784,
},
["Surfbrett der Salzzahnuntiefen"] = {
1287788,
},
["Verirrtes Skelett"] = {
1287789,
},
["Giftklingenstreich"] = {
1287794,
1287861,
},
["<DNT> Slow Fall"] = {
1287795,
},
["<DNT> Remove Clone"] = {
1287800,
},
["<DNT> Cancel Invis"] = {
1287804,
},
["Entschlingen"] = {
1287805,
1287806,
1287807,
1287811,
1290001,
1290003,
1292315,
1306133,
1307890,
},
["[DND] Invis Clone"] = {
1287816,
},
["Gekühltes Fleisch"] = {
1287819,
},
["Ritualmarkiert"] = {
1287820,
},
["Das Sternenlicht"] = {
1287843,
},
["Random Circumference Point Spine"] = {
1287844,
},
["Random Circumference Point Dark Bone"] = {
1287846,
},
["Random Circumference Point HD Bone"] = {
1287848,
},
["Gerettetes Drachenfalkenküken"] = {
1287849,
},
["Random Circumference Point Necro Skull"] = {
1287850,
},
["Random Circumference Point Skeletal Arm"] = {
1287851,
},
["Random Circumference Point HD Skull"] = {
1287852,
},
["Fähigkeit 2"] = {
1287853,
},
["Leerenerfüllte Geistbrecherbrut"] = {
1287856,
},
["Intergalaktische Anziehung"] = {
1287857,
1287858,
1287860,
1287862,
1287871,
1287887,
},
["Eine Scheibe herzhafte Fleischpastete auf knusprigem Brot"] = {
1287864,
},
["Schlangen rufen"] = {
1287866,
1287868,
1287869,
},
["Turbohonig"] = {
1287870,
},
["Süchtig machendes Gift"] = {
1287874,
},
["12.0.7 Showdowns - Naigtal - Skiff Ride"] = {
1287875,
1302200,
},
["Blühendes Sukkulentenarrangement"] = {
1287877,
},
["Fähigkeit 3"] = {
1287880,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault"] = {
1287881,
},
["[DNT] Option - Angry"] = {
1287888,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider OLD"] = {
1287889,
},
["Translokationsrückstände"] = {
1287890,
1287891,
},
["Translokationsnova"] = {
1287892,
1287894,
1287933,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider - Ability 01"] = {
1287895,
},
["Verspeisen"] = {
1287897,
},
["Fähigkeit 4"] = {
1287898,
},
["Mojo'ito"] = {
1287902,
},
["12.0.7 Showdowns - Naigtal - Skiff - Start Route"] = {
1287903,
},
["Fähigkeit 5"] = {
1287904,
},
["[DNT] Option - Overworked"] = {
1287906,
},
["[DNT] Option - Sad"] = {
1287907,
},
["Wolfspelzteppich"] = {
1287909,
},
["Kosmische Feuersalve"] = {
1287911,
1287912,
1287913,
},
["Amanibesucher beschwören"] = {
1287914,
},
["Cosmetic - Titan Waygate Teleport [DNT]"] = {
1287916,
},
["Bezwingende Leere"] = {
1287917,
1287919,
},
["Griff aus dem Jenseits"] = {
1287922,
1288221,
1288222,
1288223,
1288225,
1288226,
1288227,
1288230,
1293468,
},
["Psychokinese"] = {
1287923,
1287925,
},
["Cosmetic - Ofi Staff"] = {
1287928,
},
["Kaskadierendes Beben"] = {
1287929,
1287930,
1287931,
1287932,
1288031,
1288032,
1288033,
1288034,
},
["Heimtückische Schale"] = {
1287934,
1295360,
1297213,
1301504,
1305037,
},
["Panzersturm"] = {
1287936,
1290357,
},
["Blitzsprung"] = {
1287954,
1287970,
},
["Holzenthusiast"] = {
1287958,
},
["Neugierig"] = {
1287959,
},
["Naturliebhaber"] = {
1287960,
},
["Botanikenthusiast"] = {
1287965,
},
["Möbelkenner"] = {
1287971,
},
["Zwielicht verbannen"] = {
1287974,
},
["Mal von Gral"] = {
1287977,
1288012,
1290337,
},
["Gewölbeportal"] = {
1287979,
1287981,
1287982,
1287984,
},
["[DNT] Survival Progress"] = {
1288009,
},
["Den Nullraum überleben"] = {
1288010,
},
["Wachsskulptur"] = {
1288011,
1289472,
},
["[DNT] Ping Wax Sculptor: Lyssabel Dawnpetal [cost: 1]"] = {
1288018,
},
["[DNT] Sculptor Working Channel"] = {
1288028,
},
["[DNT] Summon Banner"] = {
1288036,
1288051,
},
["Transition 1 Trigger"] = {
1288038,
},
["Transition 2 Trigger"] = {
1288040,
},
["Transition 3 Trigger"] = {
1288041,
},
["Übergang 1"] = {
1288042,
},
["[DNT] Ice Block - Mount"] = {
1288043,
1288109,
1288113,
1288114,
1288137,
},
["Übergang 2"] = {
1288044,
},
["Übergang 3"] = {
1288045,
},
["Zwillinge"] = {
1288046,
1288401,
1288425,
1292593,
1294225,
1295102,
1295128,
1295129,
1308193,
1308513,
},
["Zentraler Ansturm"] = {
1288048,
},
["Generic Targeting (DNT)"] = {
1288053,
1288067,
},
["Generic - Scale NPC by 20% (0.3 second)"] = {
1288059,
},
["[DNT] Dak'zor gets kidnapped Play Scene"] = {
1288066,
},
["Geist bannen"] = {
1288068,
},
["[DNT] Change Name - Wax Sculpture"] = {
1288070,
},
["[DNT] Wax Blank"] = {
1288073,
},
["Energiequelle"] = {
1288077,
},
["[DNT] Banners of Might - Dissipate"] = {
1288085,
},
["Lavaverzauberte Stiefel"] = {
1288095,
},
["The Boots are Lava (DNT)"] = {
1288096,
},
["Schau den Maulwurf"] = {
1288098,
},
["Scarab Missile Launch (DNT)"] = {
1288100,
1288107,
},
["Leerenportal ein"] = {
1288101,
},
["Predigt von Ula'tek"] = {
1288103,
1288124,
1298868,
1298873,
1298877,
1306239,
1309222,
1309229,
1309261,
1309267,
1309366,
1309374,
1309375,
},
["Leerenportal aus"] = {
1288106,
},
["Leerenportal ein/aus"] = {
1288108,
},
["What a Mole Summon (DNT)"] = {
1288110,
1288111,
1288112,
1288116,
},
["In den Knochen lesen"] = {
1288122,
1288187,
},
["Echo von Ula'tek"] = {
1288125,
1298876,
},
["Zorn von Ula'tek"] = {
1288126,
1313418,
},
["Barricade Scaling Spawning 01 - Periodic Trigger [DNT]"] = {
1288129,
},
["Barricade Scaling Spawning 02 - Check For Players and Enemies [DNT]"] = {
1288130,
},
["Barricade Scaling Spawning 03a - Send Event to Spawn T1 [DNT]"] = {
1288134,
},
["Barricade Scaling Spawning 03b - Send Event to Spawn T3 [DNT]"] = {
1288135,
},
["Da-Nel's Arrival [DNT]"] = {
1288150,
},
["Hornschild"] = {
1288178,
1288180,
},
["Cancel Aqir Special Abilities (DNT)"] = {
1288186,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun"] = {
1288188,
},
["Austreiben"] = {
1288189,
},
["Wildheitsansturm"] = {
1288190,
},
["Philippas Freundgestalt"] = {
1288207,
1290351,
},
["Den Weg öffnen"] = {
1288211,
1290758,
1290771,
1290986,
1290987,
1290988,
1293385,
1293386,
1293387,
1293388,
},
["[DNT] Diver - Fresh Start"] = {
1288215,
1288216,
1288220,
},
["Luftbremse"] = {
1288217,
},
["Woldos Warzenkunde"] = {
1288218,
},
["Flugpause"] = {
1288224,
},
["Instabiles Miasma"] = {
1288232,
1288260,
1288282,
},
["[DNT] Despawn Periodic"] = {
1288238,
},
["[DNT] Cursed Curios - Simulate NHS Choices"] = {
1288239,
},
["Hoggers Hunger"] = {
1288241,
1290342,
},
["[DNT] NHS Controller Start"] = {
1288256,
},
["Asteroidengürtel"] = {
1288257,
},
["Gesundheit auf 25-45 festsetzen"] = {
1288258,
},
["Mogors Zerfleischungskugel"] = {
1288262,
1288301,
1290344,
},
["[DNT] Test Pit of Saron"] = {
1288267,
},
["[DNT] Transform 7TR_Tauren_Pot01"] = {
1288270,
},
["[DNT] Transform 11EA_Earthen_Cooking_Country_HoneyPot03"] = {
1288271,
},
["[DNT] Transform 11GO_Goblin_Decor_TikiCup01"] = {
1288273,
},
["[DNT] Transform 10DG_Dragon_Cup01"] = {
1288275,
},
["[DNT] Transform 12PH_Folk_Mirror_Wall01"] = {
1288277,
},
["[DNT] Transform 12PH_Opulent_Mirror_Wall01"] = {
1288279,
},
["[DNT] Transform 12BE_BloodElf_Lighting_LanternFloating02"] = {
1288280,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack03"] = {
1288281,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack04"] = {
1288283,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack07"] = {
1288284,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack08"] = {
1288285,
},
["[DNT] Transform 12PH_Opulent_TableLight02"] = {
1288286,
},
["[DNT] Transform 12TR_Amani_Ritual_FuneraryUrn04"] = {
1288287,
},
["[DNT] Transform 12PM_Primitive_Storage_Urn02"] = {
1288288,
},
["[DNT] Transform 12PM_Primitive_Defense_Axe01"] = {
1288289,
},
["Anhaftende Finsternis"] = {
1288297,
1303097,
},
["[DNT] Snow Pile"] = {
1288299,
},
["[DNT] Snow Slow"] = {
1288303,
},
["Void Old God Shader - Visual - KM"] = {
1288308,
},
["[DNT] Goal"] = {
1288309,
1288311,
},
["Holzspielzeug"] = {
1288310,
},
["Knuspriger Lammsalat"] = {
1288312,
},
["conversation {DNT}"] = {
1288313,
1289742,
1289959,
1290190,
1290495,
},
["Blühendes Arrangement"] = {
1288315,
},
["Latch (DNT)"] = {
1288316,
},
["Koffeinhaltiger Cider"] = {
1288317,
},
["Reizendes Sitzkissen"] = {
1288318,
},
["Falling (DNT)"] = {
1288319,
1290559,
},
["Charge Area Trigger (DNT)"] = {
1288321,
1290441,
},
["Manasturms Murlocalypse"] = {
1288323,
1288324,
1288337,
1290349,
},
["Biting Larvae Stomp [DNT]"] = {
1288329,
},
["Schlangenhautfutter"] = {
1288335,
1296550,
1296561,
},
["Cancel Latch (DNT)"] = {
1288338,
},
["Scenario Controller Skyriding (DNT)"] = {
1288351,
},
["Ghostly Object [DNT]"] = {
1288360,
1311569,
},
["[DNT] Ping boss"] = {
1288362,
},
["Hin- und hergerissen"] = {
1288369,
},
["Phantomflut"] = {
1288373,
},
["Geisterhafte Beschwörungen"] = {
1288374,
},
["Unheimliche Beschwörungen"] = {
1288375,
},
["Geisterhafte Interferenz"] = {
1288376,
1288377,
},
["Zappelndes Capybara"] = {
1288378,
},
["Cappy"] = {
1288380,
},
["Neugieriges Luchsjunges"] = {
1288381,
},
["Vine Pull Complete [DNT]"] = {
1288382,
},
["Vine Pulling Sound [DNT]"] = {
1288384,
},
["Twisted Vine [DNT]"] = {
1288385,
},
["[DNT] Contribute Water"] = {
1288398,
},
["[DNT] Achievement Credit"] = {
1288399,
},
["Carry 12TR_AMANI_STORAGE_CRATE01 [DNT]"] = {
1288402,
},
["Ensemble: Sonnenerhelltes Blütentuch"] = {
1288433,
},
["Final Leg Scaling Spawning 01 - Periodic Trigger [DNT]"] = {
1288436,
},
["Final Leg Scaling Spawning 02 - Check For Players and Enemies [DNT]"] = {
1288437,
},
["Ensemble: Scharlachrotes Blütentuch"] = {
1288438,
},
["Final Leg Scaling Spawning 03a - Send Event to Spawn T1 [DNT]"] = {
1288439,
},
["Final Leg Scaling Spawning 03b - Send Event to Spawn T3 [DNT]"] = {
1288440,
},
["Ensemble: Rosiges Blütentuch"] = {
1288441,
},
["[DNT] Medium Event - PushLoot"] = {
1288442,
},
["Ensemble: Azurblaues Blütentuch"] = {
1288444,
},
["Windgeladen"] = {
1288452,
},
["[DNT] Thrall Vehicle"] = {
1288453,
1288642,
1290659,
1290668,
1322093,
},
["[DNT] Small Repeatables Selector"] = {
1288460,
},
["Scared Recruit (DNT)"] = {
1288461,
},
["[DNT] Wax Sculpture Player Choice"] = {
1288463,
},
["Kniefall"] = {
1288473,
},
["Nibys vertraglich zugesicherte Hilfe"] = {
1288477,
},
["[DNT] Medium Event Scheduler - Upper"] = {
1288481,
},
["[DNT] Cosmetic Void Drain"] = {
1288482,
},
["Throw Equipment (DNT)"] = {
1288483,
1290612,
},
["Wicht-ige Imp-losion"] = {
1288487,
1288488,
1288491,
1288495,
1288497,
1288498,
},
["[DNT] Kaldorei Spirit Heal %"] = {
1288489,
},
["[DNT] Ping Wax Sculptor: Tocho Cloudhide [cost: 1]"] = {
1288501,
},
["[DNT] Ping Wax Sculptor: TLA [cost: 1]"] = {
1288502,
},
["[DNT] Ping Wax Sculptor: Dire Kobold [cost: 1]"] = {
1288503,
},
["[DNT] Ping Wax Sculptor: Ancient Kobold [cost: 1]"] = {
1288504,
},
["[DNT] Ping Wax Sculptor: Waxtail Mole [cost: 1]"] = {
1288505,
},
["[DNT] Ping Wax Sculptor: Pet Candle [cost: 1]"] = {
1288506,
},
["[DNT] Ping Wax Sculptor: Fog Beast [cost: 1]"] = {
1288507,
},
["[DNT] Ping Wax Sculptor: Deepflayer [cost: 1]"] = {
1288509,
},
["[DNT] Ping Wax Sculptor: Thrall [cost: 5]"] = {
1288511,
},
["[DNT] Ping Wax Sculptor: Jaina [cost: 5]"] = {
1288512,
},
["[DNT] Ping Wax Sculptor: Sylvanas [cost: 5]"] = {
1288513,
},
["[DNT] Ping Wax Sculptor: Anduin [cost: 5]"] = {
1288514,
},
["[DNT] Cast spells"] = {
1288516,
1289567,
1289571,
1289578,
},
["Feuersteinbeschwörung"] = {
1288517,
1288520,
},
["Demoralized Aura (DNT)"] = {
1288519,
},
["(DNT) Ritual Sites"] = {
1288523,
},
["[DNT] stun"] = {
1288526,
},
["List des tortollanischen Mönchs"] = {
1288528,
1288580,
},
["[DNT] Delay Cast Stun"] = {
1288531,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire"] = {
1288532,
},
["Gal'fon's Interact [DNT]"] = {
1288534,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire Impact"] = {
1288535,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire - Scatter"] = {
1288540,
},
["Notfalltörtchen"] = {
1288541,
1288544,
1288570,
},
["Fundbüro"] = {
1288543,
1288576,
1288579,
},
["[DNT] Void Assaults - Send Step 00 Credit"] = {
1288552,
},
["Ausgehöhlt"] = {
1288555,
},
["12.1.5  TLS/RTC Start [DNT]"] = {
1288557,
},
["[DNT] Medium Event - Upper Area"] = {
1288562,
},
["[DNT] Medium Event - Lower Area"] = {
1288563,
},
["[DNT] Cursed Curios - Scenario Entry - Legion"] = {
1288566,
},
["[DNT] Fishing Icon Bubble"] = {
1288594,
},
["Ping Leaves [DNT]"] = {
1288598,
1288601,
},
["Leichter Ritt"] = {
1288599,
1299969,
1299971,
},
["[DND] Pet Interact Check"] = {
1288600,
},
["[DNT] Rotleaf Pile"] = {
1288602,
},
["[DNT] Score - Update Current Points"] = {
1288621,
},
["Barricade Explosion 01 - Cover [DNT]"] = {
1288622,
},
["Barricade Explosion 02 - Missile [DNT]"] = {
1288623,
},
["Giftigen Schlamm beschwören"] = {
1288638,
},
["[DNT] Came from Razorwind"] = {
1288640,
},
["[DNT] Came from FP"] = {
1288641,
},
["[DNT] Hidden in Well"] = {
1288656,
},
["[DNT] Ping Flametender"] = {
1288678,
},
["Client Scene Linger (DNT)"] = {
1288681,
1292517,
},
["[DNT] Enemy Type Checker"] = {
1288685,
},
["Warteschlange für Das Primalistenbollwerk"] = {
1288699,
},
["Warteschlange für Höhlen der Infusion"] = {
1288706,
},
["Warteschlange für Zorn des Sturms"] = {
1288707,
},
["[DNT] Aura Removals"] = {
1288708,
},
["Warteschlange für Verworfene Arbeiten"] = {
1288710,
},
["Warteschlange für Riesenzorn"] = {
1288714,
},
["Warteschlange für Neltharions Schatten"] = {
1288715,
},
["Warteschlange für Grenze der Leere"] = {
1288716,
},
["Warteschlange für Schneise der Inkarnation"] = {
1288717,
},
["Warteschlange für Das Viridiangewebe"] = {
1288718,
},
["Geistvernichtung"] = {
1288719,
},
["Warteschlange für Schicksal von Amirdrassil"] = {
1288720,
},
["Eingedämmte Verderbnis"] = {
1288722,
1294253,
1294440,
1295156,
1299281,
1299282,
1299283,
1301813,
1301814,
},
["Gestohlenes Artefakt"] = {
1288723,
},
["[DNT] Ping Tank for Despawn"] = {
1288724,
},
["Dunklen Obelisken sammeln"] = {
1288725,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Window_Interior02.M2"] = {
1288726,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Chandelier02.M2"] = {
1288727,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_BloodElf_Decor_Chair_Porchswing01.M2"] = {
1288728,
},
["Gartenschaukel der Sin'dorei sammeln"] = {
1288729,
},
["Giftjadekette sammeln"] = {
1288742,
},
["Gefiederter Talisman von Ula'tek sammeln"] = {
1288743,
},
["Brodelnde Dunkelheit"] = {
1288744,
1288746,
1288748,
},
["Offene Schlangenreliquie sammeln"] = {
1288745,
},
["Convo (DNT)"] = {
1288749,
1288756,
},
["Warteschlange für Geschmolzene Invasion"] = {
1288750,
},
["[DNT] Reservation"] = {
1288754,
},
["Finnenelritzenköder"] = {
1288763,
},
["Plecoflossenköder"] = {
1288766,
},
["Düsterschwimmerfleisch"] = {
1288768,
},
["Inspiration Banner 01 - Trigger Spell on Missile Impact [DNT]"] = {
1288770,
},
["Druckaugenglas"] = {
1288771,
},
["Glühlein"] = {
1288774,
},
["Aura des Lich"] = {
1288779,
},
["Essenzfalle"] = {
1288787,
1288788,
1288789,
1288790,
1288791,
1295913,
1295914,
1295921,
1295974,
1295975,
1295978,
1305614,
1305664,
1305665,
1305666,
1315062,
1315170,
},
["Vipernwindgötze"] = {
1288794,
1288795,
1288796,
1288797,
1288798,
1308277,
1313649,
1314513,
1314541,
1314550,
1314564,
1314565,
1314566,
1314567,
1314568,
1314569,
1314570,
1314572,
1314573,
},
["Verstaubtes Loatotem"] = {
1288801,
1288802,
1288803,
1288804,
1288805,
1314952,
1314955,
1314971,
1314972,
1314973,
1314974,
1314978,
},
["Fragment der Macht untersuchen"] = {
1288808,
},
["Zaubern"] = {
1288824,
},
["Gewölbe"] = {
1288825,
},
["Geist zersetzen"] = {
1288829,
1288830,
1292723,
1292724,
1292725,
1292726,
1292727,
1292728,
1292729,
1292730,
1292731,
1292732,
1292733,
1292734,
1292735,
1292736,
1303258,
1303500,
1305036,
1314214,
},
["Zwielichtobelisken sammeln"] = {
1288843,
},
["Hülle erschöpft"] = {
1288859,
1288861,
},
["[DNT] Use Shield"] = {
1288863,
},
["Myzelblüte"] = {
1288875,
},
["[DNT] Scenario: Cursed Keepsake"] = {
1288876,
},
["Qualgranate"] = {
1288878,
1288881,
},
["Galaktische Leerensplitter kombinieren"] = {
1288884,
},
["(DNT) Void Assaults - Hostile Activity"] = {
1288886,
},
["Galaktische Leerenmatrix"] = {
1288889,
1288902,
1296214,
},
["Herausforderung freischalten: Tentakel"] = {
1288893,
},
["Herausforderung freischalten: Besudelte Leichen"] = {
1288895,
},
["Herausforderung freischalten: Manifestationen"] = {
1288900,
},
["[DNT] Summon Soulcoiler Elite - Summon"] = {
1288909,
},
["[DNT] Summon Soulcoiler Elite - Missile"] = {
1288911,
},
["Herausforderung freischalten: Verstärkt"] = {
1288912,
},
["Hängendes Gespinst"] = {
1288913,
1288946,
},
["Ping Sarcophagus Bunny [DNT]"] = {
1288915,
},
["Herausforderung freischalten: Magischer Alarm"] = {
1288916,
},
["Herausforderung freischalten: Patrouillen"] = {
1288917,
},
["Herausforderungen freischalten: Bösartige Segen"] = {
1288918,
},
["Herausforderung freischalten: Funken"] = {
1288920,
},
["Eckgespinst"] = {
1288922,
1288938,
},
["[DNT] Medium Event Scheduler - Lower"] = {
1288925,
},
["Fisch kochen"] = {
1288927,
},
["Zu den Archiven teleportieren"] = {
1288928,
},
["Snakeoid Brute Eating Animation [DNT]"] = {
1288940,
},
["Wichtellord"] = {
1288945,
},
["Teufelsverheerer"] = {
1288950,
},
["Pillar Emerge Effect [DNT]"] = {
1288958,
1289048,
1289054,
},
["Schattengittergebietsauslöser"] = {
1288960,
},
["Gelege von Ula'tek sammeln"] = {
1288966,
},
["Recently Demon Has Been Summoned [DNT]"] = {
1288970,
},
["[DNT] Venom  Creation - Shadow - Multi Summon- ENHANCED"] = {
1288997,
},
["Schlüssel zusammensetzen"] = {
1289036,
},
["Müde Spinne"] = {
1289038,
},
["Seelenritual"] = {
1289045,
1289051,
1289056,
1289068,
},
["[DNT] Venom  Creation - Blood - ENHANCED"] = {
1289047,
},
["[DNT] 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - Treasure - Got Loot"] = {
1289050,
},
["Verpacken"] = {
1289052,
},
["[DNT] Summon Thaze'ala - Annihilation Time"] = {
1289066,
},
["Pillar Despawn Visual"] = {
1289070,
1289071,
},
["ALLGEMEINER erweiterter Brunnen aktiv"] = {
1289072,
},
["12.1 Ula'tek - LS5 - Q03a - Thaze'ala Attack 1"] = {
1289073,
},
["Fire Grate Area Trigger"] = {
1289074,
},
["12.1 Ula'tek - LS5 - Q03a - Kill Credit to Demon Creator: Soul Annihilated"] = {
1289075,
},
["[DNT] Venom Creation - Fire - ENHANCED"] = {
1289076,
},
["[DNT] Major Attack Completed Aura"] = {
1289083,
},
["Bösartiger Segen"] = {
1289089,
1289102,
1289103,
1289105,
1289106,
1289107,
1291648,
1291737,
1291738,
1291739,
1291741,
1291742,
1291743,
1291744,
1291745,
1291746,
1291747,
1291750,
1291751,
1291752,
1291753,
1291754,
1291755,
1291756,
},
["Ritual der Hydra"] = {
1289093,
1289251,
},
["Defense (DNT)"] = {
1289094,
1289095,
1289096,
1289097,
},
["Giftschleier"] = {
1289098,
},
["Ensemble: Rechtschaffener Gesetzeshüter"] = {
1289099,
},
["Ensemble: Gesetzloser der Blutwacht"] = {
1289100,
},
["Ensemble: Gesetzloser der Dämmerwache"] = {
1289101,
},
["Ensemble: Gesetzeshüter des Ödlands"] = {
1289104,
},
["Ensemble: Mitternächtlicher Gesetzloser"] = {
1289108,
},
["Donnerspucke"] = {
1289109,
1289587,
1289588,
1289602,
1291734,
1291735,
1298329,
},
["[DO NOT USE]Thunder Breathing"] = {
1289110,
},
["[UNUSE]Himmelssturzdonner"] = {
1289111,
},
["Ei von Ula'tek sammeln"] = {
1289113,
},
["Zerstörtes Gelege von Ula'tek sammeln"] = {
1289118,
},
["Void Old God Dissolve - Visual - KM"] = {
1289120,
},
["Dunkle Partikel studieren"] = {
1289146,
1289150,
},
["Ula'teks Geschenk"] = {
1289148,
1291581,
1299890,
1303477,
},
["Anim Replace - Stand -> Ready2HL"] = {
1289151,
},
["Schlüsselsteinaffix hinzufügen: Lindormis Rat"] = {
1289155,
},
["[DNT] Add to Vaults"] = {
1289156,
},
["[DNT] Health Aura - Deduct -1"] = {
1289158,
},
["Tor enthüllen"] = {
1289160,
},
["[DNT]Charge"] = {
1289163,
1289167,
1289209,
1290244,
1290245,
},
["Wurzelwachstum"] = {
1289166,
1289170,
},
["Tilgung des Geschenks"] = {
1289168,
},
["Schmuckstück 4 aktiviert"] = {
1289172,
1295028,
},
["Schmuckstück 3 aktiviert"] = {
1289173,
1295023,
},
["Schmuckstück 2 aktiviert"] = {
1289174,
1295020,
},
["Schmuckstück 1 aktiviert"] = {
1289175,
1295014,
},
["[DNT] Deactivate Trinkets"] = {
1289176,
1295017,
},
["Giftige Rückwirkung"] = {
1289181,
},
["Latente Kultistin"] = {
1289182,
1289184,
},
["[DNT]RP Attack Area Trigger"] = {
1289189,
},
["Ätzende Sintflut"] = {
1289192,
1289237,
1289994,
1290324,
},
["[DNT] Ping Taplist -> Missile -> Summon"] = {
1289193,
},
["[DNT]Summon Poison egg"] = {
1289207,
1289286,
},
["[DNT]Summon Sand egg"] = {
1289208,
1289293,
},
["[DNT]RP Void AoE"] = {
1289211,
},
["Fangzahn von Ula'tek"] = {
1289212,
1308794,
1308808,
},
["[DNT]Fire Pyre"] = {
1289219,
},
["Belohnung des Lichtwächters"] = {
1289221,
},
["Nach Silbermond zurückkehren"] = {
1289222,
},
["Hydrastoß"] = {
1289223,
1289224,
},
["Schwarze Eruption"] = {
1289225,
1289226,
1289231,
1289244,
1289254,
},
["Sturmgesegnet"] = {
1289229,
1310311,
},
["[DNT]Blood Stain"] = {
1289233,
},
["[DNT]Bug Juice"] = {
1289235,
},
["Spirituelles Bittgebet"] = {
1289239,
1289245,
},
["Adds Despawn Visual"] = {
1289247,
},
["[DNT] I Don't Feel So Well..."] = {
1289257,
},
["Zersetzende Essenz"] = {
1289258,
1289260,
1289265,
},
["[DNT] Void Creature Death"] = {
1289261,
},
["Vergiftende Wunde"] = {
1289262,
},
["Faulende Kaskade"] = {
1289267,
1289268,
1289269,
1289270,
},
["Toxinausbruch"] = {
1289275,
1290774,
1291594,
1292476,
1303366,
1306230,
},
["Überrest von Hakkar"] = {
1289281,
},
["Erstarrtes Gift"] = {
1289282,
},
["Relikt von Dambala"] = {
1289283,
},
["Bildnis von Hethiss"] = {
1289284,
},
["Götze von Sseratus"] = {
1289285,
},
["Symbol von Mot'amra"] = {
1289287,
},
["[DNT]Summon Poison"] = {
1289289,
},
["[DNT]Summon Sand"] = {
1289291,
},
["Giftige Barriere"] = {
1289294,
},
["Geisterhafter Kreischer des Grafen"] = {
1289296,
},
["Verschlungene Schritte"] = {
1289306,
1289828,
1293497,
},
["[DNT] Cosmetic Summon"] = {
1289309,
},
["[DNT]Blister Creep Visual Aura"] = {
1289314,
1290274,
},
["Met Grave Person (DNT)"] = {
1289324,
},
["Met Person A (DNT)"] = {
1289325,
},
["Met Person B (DNT)"] = {
1289326,
},
["Met Person C (DNT)"] = {
1289327,
},
["[DNT] Cosmetic Cast - Void"] = {
1289331,
1289669,
},
["Huschrochenhieb"] = {
1289335,
1289337,
1289338,
},
["[DNT] Spirit Realm"] = {
1289340,
},
["[DNT] Small 09 Target"] = {
1289347,
1289348,
1289349,
},
["Jagd nach Vergeltung"] = {
1289350,
},
["Titel: Freiwillige(r)"] = {
1289351,
},
["Qual manifestieren"] = {
1289354,
},
["Titel: Bemühte(r) Bürger(in)"] = {
1289357,
},
["Behausungszubehör sammeln: Baumhaus des üppigen Gartens - Basis"] = {
1289358,
},
["Behausungszubehör sammeln: Baumhaus des üppigen Gartens - Tür"] = {
1289359,
1291538,
},
["Behausungszubehör sammeln: Baumhaus des üppigen Gartens - Dach"] = {
1289361,
1291539,
},
["Titel: Rückgrat des Reiches"] = {
1289362,
},
["Titel: Der/Die Philanthrop(in)"] = {
1289363,
},
["Titel: Der/Die Ewigwährende"] = {
1289364,
},
["Titel: Weltspitze"] = {
1289365,
},
["Titel: Top Ten von Azeroths Jugend"] = {
1289367,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Spell Override"] = {
1289368,
},
["Titel: Vorbild einer Ära"] = {
1289370,
},
["Titel: Große(r) Bruder/Schwester"] = {
1289371,
},
["Kafa-Stärkung"] = {
1289374,
},
["[DNT] Rune 01"] = {
1289383,
1289491,
},
["[DNT] Rune 02"] = {
1289389,
1289492,
},
["[DNT] Rune 03"] = {
1289391,
1289493,
},
["Zauber unterbrechen"] = {
1289398,
},
["[DNT] Conditional Visibility"] = {
1289399,
},
["Regung in der Tiefe"] = {
1289400,
1289521,
1290956,
1292806,
1292807,
1295175,
1295457,
},
["Locate Prey Cancel [DNT]"] = {
1289418,
1329160,
},
["Korrosive Verstärkung"] = {
1289423,
1292295,
1293602,
},
["Tyrs Sicherheitsscheibe"] = {
1289424,
1298434,
1299904,
},
["<DNT> - Quest Credit"] = {
1289438,
1289439,
1289440,
1289441,
1289442,
1289443,
1289444,
1289445,
1289446,
},
["[DNT] Wax Statue EAB"] = {
1289454,
},
["[DNT] Ping Wax Sculptor: Alexstrasza [cost: 10]"] = {
1289456,
},
["[DNT] Ping Wax Sculptor: Candle Art [cost: 1]"] = {
1289457,
},
["[DNT] Ping Wax Sculptor: Dragon [cost: 10]"] = {
1289458,
},
["[DNT] Ping Wax Sculptor: Awakened Phalanx [cost: 5]"] = {
1289459,
},
["Im Auftrag von:"] = {
1289460,
},
["[DNT] Ping Wax Sculptor: Mushroom Lasher [cost: 1]"] = {
1289461,
},
["[DNT] Ping Wax Sculptor: Skipper [cost: 1]"] = {
1289462,
},
["[DNT] Ping Wax Sculptor: Strider [cost: 3]"] = {
1289463,
},
["[DNT] Ping Wax Sculptor: Wax Hulk [cost: 3]"] = {
1289464,
},
["[DNT] Ping Wax Sculptor: Torchsnarl [cost: 5]"] = {
1289465,
},
["[DNT] Ping Wax Sculptor: Wax Golem [cost: 10]"] = {
1289466,
},
["[DNT] Ping Wax Sculptor: Rock Snail [cost: 1]"] = {
1289467,
},
["[DNT] Ping Wax Sculptor: Lava Snail [cost: 3]"] = {
1289468,
},
["[DNT] Ping Wax Sculptor: Kobyss [cost: 3]"] = {
1289469,
},
["[DNT] Ping Wax Sculptor: Kobold Friend [cost: 1]"] = {
1289470,
},
["[DNT] Ping Wax Sculptor Special: You [cost: 10]"] = {
1289471,
},
["[DNT] Community Wax Player Choice"] = {
1289474,
},
["Gemeinschaftswachs spenden"] = {
1289475,
},
["Gemeinschaftswachs erhalten"] = {
1289476,
},
["Kürzlich Wachsspende erhalten"] = {
1289477,
},
["Kürzlich Wachs gespendet"] = {
1289478,
},
["[DNT] Wax Cauldron Bunny Donation Trigger"] = {
1289479,
},
["In Wachsschmelzgerät!"] = {
1289480,
1291573,
},
["[DNT] Wax Cauldron Override"] = {
1289481,
},
["Glänzender!"] = {
1289482,
1289511,
},
["[DNT] Rune01 Active"] = {
1289485,
},
["[DNT] Rune02 Active"] = {
1289486,
},
["[DNT] Rune03 Active"] = {
1289487,
},
["[DNT] Periodic Rune Selector"] = {
1289488,
},
["[DNT] Rune01 Credit"] = {
1289494,
},
["[DNT] Rune02 Credit"] = {
1289495,
},
["[DNT] Rune03 Credit"] = {
1289496,
},
["[DNT] Ritual Completed"] = {
1289497,
},
["[DNT] Er'inye Spawn Spell"] = {
1289498,
},
["[DNT] Community Wax visuals"] = {
1289499,
},
["[DNT] Ritual Complete - NPC"] = {
1289502,
},
["[DNT] Ritual Complete - Player"] = {
1289507,
},
["Geisterführer"] = {
1289508,
},
["[DNT] Hot/Cold - Summon"] = {
1289509,
},
["Zügige Sicherheit"] = {
1289513,
},
["Ruhm bei der Ritualstätte"] = {
1289514,
1292799,
1292800,
},
["Feldauszeichnungen"] = {
1289516,
1298536,
1298537,
},
["Venom Sigil [DNT]"] = {
1289517,
1289542,
},
["Ritualbeute"] = {
1289518,
1289829,
1289830,
1289831,
1289832,
1289833,
},
["[DNT] Speak to Er'inye"] = {
1289524,
1289551,
1289857,
},
["[DNT] Aol'ggin to Tekkan - After Wave"] = {
1289525,
},
["[DNT] Speak to Tortured Spirit"] = {
1289528,
},
["[DNT] Crossbow Visual"] = {
1289529,
},
["[DNT] Teleport to Ashenvale"] = {
1289533,
},
["Met Final Person (DNT)"] = {
1289538,
},
["Met Chef Person (DNT)"] = {
1289539,
},
["Got Potion (DNT)"] = {
1289540,
},
["[DNT] Teleport to Durotar"] = {
1289541,
1322813,
},
["[DNT]Poison Spawn"] = {
1289544,
},
["[DNT]Sand Spawn"] = {
1289547,
},
["Looted the Treasure [DNT]"] = {
1289548,
},
["Gespenstergang"] = {
1289558,
1320553,
},
["[DNT] Jump Attack"] = {
1289559,
},
["Gespensterteleport"] = {
1289560,
1289568,
1320566,
},
["[DNT] Push Key"] = {
1289564,
},
["[DNT] Push Stew"] = {
1289565,
},
["[DNT] Push Potion"] = {
1289566,
},
["Kill Credit [DNT] Broadcast"] = {
1289569,
1296980,
},
["Thrall pingen"] = {
1289576,
1289703,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Firing Burst"] = {
1289581,
},
["[DNT] Artifact Channel"] = {
1289582,
},
["Grabendes Hervorbrechen"] = {
1289585,
},
["Verweilender Sturm"] = {
1289589,
1293133,
},
["Atem und Blut"] = {
1289592,
1289593,
},
["12.0.7 Showdowns - Naigtal - Skiff - Transport Rider"] = {
1289599,
},
["[DNT] Add to Big Micro"] = {
1289601,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot"] = {
1289604,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot Interact"] = {
1289609,
},
["[DNT] Bear's Burden - Grasping Vines"] = {
1289614,
1290175,
1290176,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot Interact Prompt"] = {
1289619,
},
["Giftiges Tentakel sammeln"] = {
1289634,
},
["Triefende Übelnarbenbarrikade sammeln"] = {
1289635,
},
["Cosmetic - Shadow Spawn"] = {
1289649,
},
["Visage Chosen Identity Tracker [DNT]"] = {
1289650,
},
["[DNT] Serpent Burrow Bunny"] = {
1289652,
},
["[DNT] Energy Missile"] = {
1289656,
1293582,
},
["[DNT] Void Decal 01"] = {
1289657,
},
["[DNT] Void Decal 02"] = {
1289658,
},
["[DNT] Void Decal 03"] = {
1289659,
},
["[DNT] Void Decal 04"] = {
1289660,
},
["[DNT] Void Decal 05"] = {
1289661,
},
["[DNT] Void Decal 06"] = {
1289662,
},
["Wachstopf halten"] = {
1289663,
},
["Garten"] = {
1289667,
},
["Perlenverzierung"] = {
1289685,
},
["Nicht erhörte Anrufung"] = {
1289686,
1289687,
1289704,
},
["Bindung des Erwachens"] = {
1289696,
1295196,
1306178,
1312137,
},
["Leere herbeirufen"] = {
1289700,
},
["[DNT] Empty Soul Spawn"] = {
1289701,
},
["Ins Nichts stürzen"] = {
1289702,
},
["[DNT] Death Spell"] = {
1289706,
1289708,
1289709,
},
["[DND] Firework - Red - Normal or Triburst"] = {
1289710,
},
["Brut von Ula'tek"] = {
1289715,
1289770,
},
["[DND] Firework - Blue - Straight or Triburst"] = {
1289719,
},
["[DNT] Summon Large Rock Object"] = {
1289721,
},
["Heilige Bewaffnung"] = {
1289728,
1289890,
1289892,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Submerged Skiff"] = {
1289730,
},
["[DNT] Ritual Site OOB"] = {
1289732,
1289733,
},
["[DNT] Quest Start Ping"] = {
1289736,
},
["Kriegsbärenharnisch der Bleichborken"] = {
1289737,
1289799,
},
["Eisensaftgriff"] = {
1289743,
},
["Konzentrierter Silbermondheiltrank"] = {
1289744,
1295247,
},
["Flüssiger Ruhm"] = {
1289745,
1295132,
},
["Verlockendes Allheilmittel"] = {
1289746,
1295015,
},
["[DNT] Large Rock Interact [4] Player is Carrying"] = {
1289748,
},
["Bonuswurf für großzügigen Kasten"] = {
1289751,
},
["[DNT] Carry-Check Aura"] = {
1289763,
},
["12.0.7 Showdowns - Naigtal - Skiff - End Looping Route"] = {
1289765,
},
["Portal zu Tokkas Landung"] = {
1289768,
},
["Teleport: Altar der Fänge"] = {
1289772,
},
["Teleport: Nalorakks Bau"] = {
1289773,
},
["Teleport: Das blendende Tal"] = {
1289776,
},
["Teleport: Rubinlebensbecken"] = {
1289780,
},
["Antlitz des Krieges"] = {
1289789,
1293563,
},
["Amani Endeavor [DNT]"] = {
1289790,
},
["Schlüsselsteinkarte festlegen: Altar der Fänge"] = {
1289791,
},
["Schlüsselsteinkarte festlegen: Mördergasse"] = {
1289792,
},
["Schlüsselsteinkarte festlegen: Arena der Leerennarbe"] = {
1289793,
},
["Schlüsselsteinkarte festlegen: Nalorakks Bau"] = {
1289794,
},
["Schlüsselsteinkarte festlegen: Das blendende Tal"] = {
1289795,
},
["[DND] Firework - Green - Normal or Triburst"] = {
1289803,
},
["[DND] Firework - Pink - Triburst"] = {
1289816,
},
["[DND] Firework - Explosion"] = {
1289818,
},
["[DND] Firework - Anniversary"] = {
1289819,
},
["Kill Swarm - Damage Spell [DNT]"] = {
1289821,
},
["[DND] Firework - Alliance"] = {
1289823,
},
["[DND] Firework - Horde"] = {
1289824,
},
["[DNT] Ghost Shift"] = {
1289825,
},
["Foliant der Könige sammeln"] = {
1289826,
1302059,
},
["[DNT] Challenge Multiplier Tracker"] = {
1289827,
},
["[DNT] Small Repeatable Reset"] = {
1289834,
},
["Überladene Manazelle erschaffen"] = {
1289848,
},
["[DNT] Add to medium06"] = {
1289850,
},
["Hungernder Scheiterhaufen"] = {
1289855,
1294742,
1305399,
1305421,
1306666,
},
["Astrale Verderbnis"] = {
1289867,
},
["[DNT] Balloon"] = {
1289876,
1289877,
},
["[DNT] Rope Beam"] = {
1289878,
},
["[DNT] Balloon Scale"] = {
1289880,
1289881,
1299359,
},
["Geheime Eskorte"] = {
1289883,
1289884,
1289885,
},
["[DNT] Balloon Scale - Periodic"] = {
1289887,
},
["Entfernungstracker für geheime Eskorte"] = {
1289893,
},
["[DNT] Toss Hot Wax"] = {
1289905,
1292677,
},
["Ewiger Alptraum"] = {
1289915,
},
["Ruheloser Amani"] = {
1289919,
1290163,
1290173,
1290180,
1290322,
1295397,
},
["[DNT] Toss Wax Impact"] = {
1289920,
},
["Ruf der Hingabe"] = {
1289923,
1289971,
1291558,
},
["Gestank des Rankenrufers"] = {
1289925,
1290166,
},
["[DNT] Demonic Language Comprehension"] = {
1289930,
},
["[DNT] Spilled Wax trigger visual"] = {
1289933,
},
["Wachs ist klebrig"] = {
1289935,
},
["[DNT] Toss Wax Miss Summon"] = {
1289936,
},
["Hingebungsvolle Verfolgung"] = {
1289949,
1289951,
1289981,
},
["[DNT] Wax Cauldron Active"] = {
1289952,
},
["[DNT] Speak to Quartermaster"] = {
1289956,
},
["Zusammengeknüllte Schriftrolle"] = {
1289960,
},
["Generic: Turn-in Circle, Dark Blue, 3x"] = {
1289961,
},
["Seuchenschuppengelege"] = {
1289962,
1289970,
1289974,
1290409,
1301799,
1311061,
1315354,
},
["Area Trigger Visual, Dark Red"] = {
1289963,
},
["Area Trigger Visual, Green"] = {
1289965,
},
["12.0.7 Showdowns - Naigtal - Skiff - Exit Skiff (with random delay)"] = {
1289969,
},
["[DNT] Knockback Aura"] = {
1289976,
},
["Fly Through Snakes - Normal [DNT]"] = {
1289977,
},
["Verlorene Seelen"] = {
1289978,
1290272,
1290310,
},
["Velens Kummer"] = {
1290000,
},
["Wachs im Topf!"] = {
1290027,
},
["Giftkugel"] = {
1290033,
},
["Giftige Flut"] = {
1290034,
1290179,
1290183,
},
["[DNT] Recording Start"] = {
1290048,
},
["Weggeworfener Trank"] = {
1290049,
},
["Misshandeltes Relikt"] = {
1290053,
},
["Spähkamera"] = {
1290055,
},
["Warnung: Außer Reichweite"] = {
1290062,
},
["Warnung: Zu nah"] = {
1290087,
},
["Geisterfreiheit"] = {
1290093,
},
["Geisterfreiheitsgeschoss"] = {
1290094,
},
["[DNT] Pot Pile Visuals"] = {
1290097,
},
["Wieder auf optimalem Abstand"] = {
1290098,
},
["Schlangenschwallerbrechen"] = {
1290108,
},
["Verdorbener Magen"] = {
1290109,
},
["Abbeißen"] = {
1290110,
1290111,
},
["12.1 Ula'tek - LS5 - Name Override for Med'jai [DNT]"] = {
1290112,
},
["Jetzt 'Beide läuten' ausführen"] = {
1290141,
1331085,
},
["Beide läuten"] = {
1290142,
},
["Mit Musik erfülltes Herz"] = {
1290148,
1290204,
},
["Auf Thromnil warten"] = {
1290158,
},
["Start Conversation - Laborer 1"] = {
1290182,
},
["Ula'teks Dominanz"] = {
1290189,
1290193,
},
["Ereignisstrahl von Algalon"] = {
1290191,
1290309,
1290401,
},
["Höhepunkt des Ereignisstrahls von Algalon"] = {
1290192,
1290317,
1290402,
},
["Toxininfusion"] = {
1290198,
},
["Cosmetic - EmoteWave"] = {
1290200,
},
["Ereignis zu 'Leuchtsignal entzünden'"] = {
1290206,
},
["Kraft der Rankenblüte"] = {
1290208,
1290216,
1290217,
},
["Höhepunktereignis"] = {
1290210,
},
["[DNT] Increment Soulcoil Rite"] = {
1290219,
},
["[DNT] Jump-Charge-Pull"] = {
1290220,
},
["Toxischer Ausstoß"] = {
1290224,
},
["[DNT] Candle Pot - Summon"] = {
1290233,
},
["[DNT] Wax Pot Cleanup"] = {
1290234,
},
["Voller Topf!"] = {
1290236,
1290247,
},
["[DNT] Major Event - PushLoot"] = {
1290237,
},
["Docht im Topf!"] = {
1290238,
},
["Wachs zu heiß!"] = {
1290239,
},
["[DNT] Wick Pickup Visual"] = {
1290243,
},
["Nicht voller Topf!"] = {
1290246,
},
["Topf mit heißem Docht!"] = {
1290248,
},
["Topf abgekühlt!"] = {
1290249,
},
["[DNT] Apply Wick in the Pot"] = {
1290251,
},
["[DNT] Add to Major02"] = {
1290252,
},
["Leerenhaut"] = {
1290254,
},
["[DNT] Major Event Scheduler"] = {
1290255,
},
["12.1 Ulatek -  WQ Complex 28 - Cataloging - Cosmetic - Poison Beam Channel (RRN)"] = {
1290257,
},
["Tang durchsuchen"] = {
1290262,
},
["Etwas Böses im Inneren"] = {
1290266,
},
["Glöckchen"] = {
1290269,
1290977,
},
["[DNT] Ping Public"] = {
1290277,
1290278,
1290279,
},
["[DNT] Ping Private"] = {
1290280,
1290281,
1290283,
},
["Geläuterten Taurentopf sammeln"] = {
1290284,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7TR_Tauren_Pot02.m2"] = {
1290285,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_HONEYPOT01.m2"] = {
1290286,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_HONEYPOT02.m2"] = {
1290287,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 9MW_IronMaiden_Torch01.m2"] = {
1290288,
},
["Eiserne Fackel des Wachmanns sammeln"] = {
1290289,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10MP_MolePeople_Storage_Pottery01.m2"] = {
1290290,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10MP_MolePeople_Storage_Pottery_Desaturated02.m2"] = {
1290291,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10MP_MolePeople_Storage_Pottery_Desaturated03.m2"] = {
1290292,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_CookingPot02.m2"] = {
1290293,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_CookingPot02_Closed.m2"] = {
1290294,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_CookingPot03_Closed.m2"] = {
1290295,
},
["Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_HoneyPot01.m2"] = {
1290296,
},
["Geläuterten Irdenentopf sammeln"] = {
1290297,
},
["Topf, nicht heiß!"] = {
1290305,
},
["[DNT] Add to WorldBoss01"] = {
1290311,
},
["[DNT] Add to WorldBoss02"] = {
1290313,
},
["[DNT] Add to WorldBoss03"] = {
1290314,
},
["[DNT] Hide Child"] = {
1290315,
},
["[DNT] Hide Self"] = {
1290325,
},
["Ewiges Gift"] = {
1290336,
1290480,
1292348,
1295670,
1303196,
1310470,
1319318,
},
["[DNT] Tick - Swim Idle"] = {
1290340,
},
["[DNT] Energy to 100 (80s)"] = {
1290341,
},
["Baumhaus des üppigen Gartens sammeln"] = {
1290352,
},
["Seelengewunden"] = {
1290358,
1290361,
1290368,
1290369,
1292751,
1292760,
1311760,
1311763,
1311788,
1313728,
},
["Gebüsch durchsuchen"] = {
1290359,
},
["Start Conversation - Fisher 1"] = {
1290362,
1290374,
},
["Start Conversation - Speed up"] = {
1290371,
},
["[DNT] Talking Head: Scenario C2 S2"] = {
1290372,
},
["Gebt Geschenk 02"] = {
1290377,
},
["[DNT] Dalaran Skybox Change"] = {
1290384,
},
["[DNT] Skybox change cover"] = {
1290388,
},
["Start Conversation - End Route"] = {
1290389,
},
["[DNT] Area Visuals"] = {
1290391,
1290411,
1290461,
1290465,
},
["Vereinigte Schatten auslöschen"] = {
1290397,
},
["Verdichtete Schattenaura"] = {
1290399,
},
["[DNT] Imperator Pertinax - Area Trigger - On Player Enter - Ping"] = {
1290404,
},
["Material der Manaschmiede"] = {
1290406,
},
["Explodierende Eier"] = {
1290408,
},
["Stürmender Aqir"] = {
1290412,
},
["Giftige Luft"] = {
1290415,
},
["Anduin und Faerins Hilfe"] = {
1290416,
},
["Edle Soiree"] = {
1290417,
},
["Astalors Neugier"] = {
1290418,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 6OR_Garrison_Torch01.m2"] = {
1290426,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7NE_Blackrook_Torch01.m2"] = {
1290427,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7NE_Blackrook_Torch02.m2"] = {
1290428,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7NE_Blackrook_Torch03.m2"] = {
1290429,
},
["Egg Proc (DNT)"] = {
1290430,
},
["Collect Loot (DNT)"] = {
1290444,
},
["Portal überladen"] = {
1290452,
},
["Giftiger Gebärling"] = {
1290453,
1290456,
1290459,
1290521,
},
["Sorgfältig Rekalibrieren"] = {
1290457,
},
["[DNT] Ger'Lok Cosmetic Idle"] = {
1290467,
},
["[DNT] Cosmetic Corpse"] = {
1290470,
},
["Dochtstrang entwirren"] = {
1290474,
},
["Ewiger Wahnsinn"] = {
1290475,
1290486,
1290489,
1290494,
},
["[DNT] Exit Combat Phase"] = {
1290477,
},
["[DNT] Portal - Summon - Voidwalker"] = {
1290488,
},
["[DNT] Countdown Timer"] = {
1290496,
},
["Gespräch mithören"] = {
1290501,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase (For Seekers)"] = {
1290503,
},
["12.0.7 - Lorewalking - Loa - Rampage - Cosmetic - Loot Sparkles (5.00)"] = {
1290519,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase (For Hiders)"] = {
1290522,
},
["[DNT] Untangle Win"] = {
1290524,
},
["Ätzendes Durchtränken"] = {
1290525,
1290534,
},
["Fire Buff Area Trigger Visual [DNT]"] = {
1290527,
},
["[DNT]Player Detection Aura"] = {
1290529,
},
["[DNT]Hatch Single"] = {
1290535,
},
["[DNT]Hatch Multiple"] = {
1290540,
},
["[DNT]Player Detection Aura Multiple"] = {
1290541,
},
["Blood Grate Area Trigger"] = {
1290543,
},
["[DNT]Cobra Birth"] = {
1290544,
1290546,
1290547,
},
["[DNT]Cobra Summon"] = {
1290545,
},
["Mutagener Regen"] = {
1290548,
1290549,
1290551,
1290562,
},
["Schallendes Gebrüll"] = {
1290552,
1290558,
},
["Schild des Sekundanten"] = {
1290553,
1290640,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Seek Phase (For Hiders)"] = {
1290554,
},
["[DNT] Power Source Cosmetic Missile"] = {
1290555,
1290557,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Seek Phase (For Seekers)"] = {
1290556,
},
["Vantusrune: Gezeiten"] = {
1290561,
1303164,
1303166,
1303170,
1303171,
},
["Client Scene (DNT)"] = {
1290563,
1290731,
},
["Doppelbiss"] = {
1290570,
1290571,
1298361,
1299067,
1299068,
1301065,
},
["Bernharzrückstände"] = {
1290572,
},
["Entwirren..."] = {
1290580,
},
["Entwirrt!"] = {
1290581,
},
["[DNT] Kill Credit: Medium Event"] = {
1290584,
},
["[DNT] Kill Credit: Major Event"] = {
1290585,
},
["[DNT] Small Repeatable Abandon All"] = {
1290586,
},
["Instabiler Toter"] = {
1290605,
1290632,
1290649,
1290658,
},
["Berührung des verwesenden Fleisches"] = {
1290606,
1290625,
},
["[DNT] Ride Vehicle - SpawnGroup Only"] = {
1290607,
},
["Zirpender Wahnsinn"] = {
1290611,
},
["Bereit, Welpen zu waschen"] = {
1290615,
},
["Minchis Knochenflöte"] = {
1290626,
},
["Ping Gal'fon and Let'aka [DNT]"] = {
1290631,
},
["Ping Stage 1 Boss Corpse [DNT]"] = {
1290637,
},
["[DNT] Placing Fire"] = {
1290639,
},
["Schlafmatte"] = {
1290644,
},
["Blitzgefroren"] = {
1290646,
},
["Tarnfeld messen"] = {
1290653,
},
["Giftblasen"] = {
1290655,
1300742,
1300743,
1309887,
1309889,
},
["Bezeichnung - Suchphase (mit Verzögerung)"] = {
1290657,
},
["Kleintier beschwören"] = {
1290660,
},
["Abtauchen -> Auftauchen"] = {
1290661,
},
["[DNT] Remove Agility Course Auras"] = {
1290664,
},
["Gelegegift"] = {
1290666,
1290672,
1290676,
1290723,
1290960,
},
["[DNT] Fake You Guardian Aura - Horde"] = {
1290670,
},
["Verbindung getestet"] = {
1290677,
},
["Rachsüchtiges Zischen"] = {
1290679,
},
["[DNT] sleep visual"] = {
1290681,
},
["Emerge -> Burst [DNT]"] = {
1290697,
},
["[DNT] East Graveyard"] = {
1290700,
},
["[DNT] Middle Graveyard"] = {
1290701,
},
["[DNT] North Graveyard"] = {
1290702,
},
["MountSpecial -> Brokenheart [DNT]"] = {
1290705,
},
["Y'meras Unsichtbarkeit"] = {
1290707,
},
["Blinzelnova"] = {
1290711,
1290740,
1290742,
1290743,
1292793,
1292794,
1294334,
1296021,
1296025,
},
["Instabiler Energiekern"] = {
1290715,
1290718,
1290730,
},
["Raumriss"] = {
1290720,
1290755,
1290756,
1290757,
1290979,
1293495,
1293496,
1324571,
},
["Quests beginnen"] = {
1290739,
},
["Portal zum Blitzfrostangriff"] = {
1290741,
},
["Stygischer Schleier"] = {
1290744,
},
["<DNT> Play Intro"] = {
1290745,
},
["Arator Combat (DNT)"] = {
1290746,
},
["Halduron Combat (DNT)"] = {
1290752,
1290772,
},
["Lernstrahl!"] = {
1290759,
},
["[DNT] Candlepot Despawn Ping"] = {
1290763,
},
["Wo Kerzentopf?"] = {
1290764,
},
["Portal zum Mugamba"] = {
1290765,
},
["Unsichtbarkeitsverbindung getrennt"] = {
1290768,
},
["Portal nach Vol'dun"] = {
1290769,
},
["Wachstopf nehmen"] = {
1290773,
},
["[DNT] Complete Conversation"] = {
1290776,
},
["[DNT] Void Creature Portal Pointer"] = {
1290781,
1290790,
},
["[DNT] Pot aura cleanup"] = {
1290784,
},
["Junges packen"] = {
1290795,
},
["Kerzen machen!"] = {
1290796,
},
["Verdorrende Hitze"] = {
1290798,
1290803,
},
["[DNT] candle making zone trigger visual"] = {
1290799,
},
["Arkane Abwehr"] = {
1290802,
1290806,
1290808,
},
["Unheilsschleife"] = {
1290804,
1290931,
1291063,
},
["Leonas Geistereinstimmung"] = {
1290807,
},
["Windendes Sekret"] = {
1290809,
1290811,
1290814,
1290878,
1292445,
1292619,
},
["[DNT] Controller"] = {
1290813,
1291243,
1292030,
1306492,
1332652,
1332654,
},
["Erwachen der Brut"] = {
1290815,
},
["[DNT] Void Creature Portal Grow"] = {
1290816,
},
["[DNT] Void Creature Portal Opening"] = {
1290821,
},
["[DNT]End of Dungeon Run Ping for BI"] = {
1290857,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Interact"] = {
1290869,
},
["Vorbereitung auf den Flug"] = {
1290874,
},
["[DNT] Spirit Eagle - Maintain"] = {
1290876,
},
["[DNT] Spirit Eagle - Summon"] = {
1290877,
},
["Umbralgeistereinstimmung"] = {
1290886,
1290971,
},
["Unausweichliches Schicksal"] = {
1290890,
},
["Frostige Kälte"] = {
1290892,
1290894,
},
["Durchdringender Frost"] = {
1290934,
1295954,
1297952,
1310662,
},
["Saugoidenkräuseln"] = {
1290935,
1290949,
},
["Tanzt, während alle zusehen"] = {
1290939,
1309902,
1309904,
},
["Ensemble: Varians azurblaues Drachengewand"] = {
1290952,
},
["Prestigeträchtiges Banner des Umbralchampions"] = {
1290957,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to Center [DNT]"] = {
1290958,
},
["Tintenausstoß"] = {
1290962,
1291021,
1291022,
},
["Cosmetic - Arcane Teleport Out"] = {
1290970,
},
["Angered Ritualist - Name Override [DNT]"] = {
1290974,
},
["Angered Cryptguard - Name Override [DNT]"] = {
1290976,
},
["Zuckende Reife"] = {
1290990,
1295201,
1295228,
1302950,
1313756,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Dragon01.m2"] = {
1290992,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_BoarRug01.m2"] = {
1290993,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Doe01.m2"] = {
1290994,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Doe02.m2"] = {
1290995,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Dragon02.m2"] = {
1290996,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Elekk02.m2"] = {
1290997,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Lion02.m2"] = {
1290998,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_ShovelTusk02.m2"] = {
1290999,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Tigger02.m2"] = {
1291000,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Elk02.m2"] = {
1291001,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMountFrame01.m2"] = {
1291002,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMountFrame02.m2"] = {
1291003,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Tiger01.m2"] = {
1291004,
},
["Verheißungsvolles grünes Becken sammeln"] = {
1291006,
},
["Verheißungsvollen Steinlöwen sammeln"] = {
1291007,
},
["Orchestrion der widerhallenden Sühne sammeln"] = {
1291008,
},
["Thron der unterjochten Seelen sammeln"] = {
1291009,
},
["Glühwürmchenglas für den Strand sammeln"] = {
1291010,
},
["Quadratischen Wollteppich sammeln"] = {
1291011,
},
["Ritualstein von Ula'tek sammeln"] = {
1291012,
},
["Giftigen Scheiterhaufen sammeln"] = {
1291013,
},
["Giftgebundene Seile sammeln"] = {
1291014,
},
["Decimus' Projektion"] = {
1291025,
},
["Schriftrolle der Ren'dorei manifestieren"] = {
1291032,
},
["Luchsgeschirr"] = {
1291046,
},
["Gestaltwandel abbrechen"] = {
1291062,
},
["[DNT] Player Controlling Vehicle"] = {
1291066,
1311992,
},
["[DNT] Player Controlling Lynx"] = {
1291070,
},
["[DNT] Domanaar Boss - Escape"] = {
1291073,
},
["[DNT] Player Inside WMO"] = {
1291074,
},
["Relikt auf Altar platzieren"] = {
1291079,
},
["Hält Relikt: Flammende Gleve"] = {
1291090,
},
["[DNT] Cosmetic Cosmic Missile - Complete Scenario"] = {
1291091,
},
["12.0.5 Event - Prop Hunt - Tagged Hider onSpawn"] = {
1291092,
},
["Prüfungsrelikt"] = {
1291094,
},
["Relikt fallen lassen"] = {
1291095,
},
["[DNT] Buffer"] = {
1291108,
},
["Phase Transition Stage 01 -> Intermission 01"] = {
1291111,
},
["Kleinen Holzstapel sammeln"] = {
1291114,
},
["Leeren hölzernen Werkzeugkasten sammeln"] = {
1291115,
},
["Arkfruchtschale aus Suramar sammeln"] = {
1291116,
},
["Kleinen dekorativen Opal aus Dornogal sammeln"] = {
1291117,
},
["Dekorativen Opal aus Dornogal sammeln"] = {
1291118,
},
["Großen dekorativen Opal aus Dornogal sammeln"] = {
1291119,
},
["Fixup [DNT]"] = {
1291122,
},
["Sturmringe"] = {
1291132,
1291133,
1291134,
1292898,
1319391,
1319392,
1319393,
},
["Forschungsfund"] = {
1291155,
},
["Gottloses Ritual"] = {
1291157,
1291267,
1291491,
1291492,
},
["Schotten dichtmachen!"] = {
1291158,
},
["Suppe werfen!"] = {
1291159,
1291443,
},
["Volle Deckung!"] = {
1291160,
1291161,
1291348,
},
["12.1 Ula'tek - Temple Traversal - Eagle Cosmetic Signal Summon - 1. Maintain [DNT]"] = {
1291162,
},
["12.1 Ula'tek - Temple Traversal - Eagle Cosmetic Signal Summon - 2. Summon [DNT]"] = {
1291164,
},
["Ping Invis Eagles"] = {
1291165,
},
["12.1 Ula'tek - Temple Traversal - Flightmaster Phase for Eagles [DNT]"] = {
1291166,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to East Entrance [DNT]"] = {
1291171,
},
["Seelenfänger - Ausstoßen"] = {
1291174,
1291178,
},
["Abgründige Verstärkung"] = {
1291221,
},
["Phase Transition Intermission 01 -> Stage 02"] = {
1291254,
},
["Phase Transition Stage 02 -> Intermission 02"] = {
1291255,
},
["Phase Transition Intermission 02 -> Stage 03"] = {
1291256,
},
["Unterbrechung: Untergetaucht"] = {
1291260,
},
["Anker des dunklen Partikels platzieren"] = {
1291263,
1291428,
},
["Relikt aufheben"] = {
1291265,
1291430,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to East Entrance [DNT]"] = {
1291270,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to Hub [DNT]"] = {
1291271,
},
["Hält Relikt: Dolche"] = {
1291272,
},
["Sandsucher"] = {
1291276,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Hub [DNT]"] = {
1291279,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Center [DNT]"] = {
1291288,
},
["Hält Relikt: Großaxt"] = {
1291307,
},
["Hält Relikt: Speer"] = {
1291314,
},
["Frühlingspanda"] = {
1291315,
},
["[DNT] Hour of Need"] = {
1291332,
},
["Den Riss öffnen"] = {
1291333,
1291424,
},
["Durch den Riss"] = {
1291336,
1291337,
1291401,
1291402,
1292912,
1297837,
1297841,
1303679,
},
["Lichtschleiermantel"] = {
1291349,
1297319,
1298067,
1300495,
1302114,
1303910,
},
["Sonnenflimmertreibmotte"] = {
1291367,
},
["[DNT] Successful Hit On Pylon"] = {
1291370,
},
["[DNT] Moth Torch Summon"] = {
1291374,
},
["Grant Kill Credit: Candle Workshop [DNT]"] = {
1291376,
},
["[DNT] Summon Venom Pickup Multi"] = {
1291381,
},
["Kataklysmische Anrufung"] = {
1291390,
},
["[DNT]Label Group 1"] = {
1291391,
},
["[DNT]Label Group 2"] = {
1291392,
},
["[DNT]Label Group 3"] = {
1291393,
},
["Gezackter Ansturm"] = {
1291399,
1291400,
},
["[DNT] Port to Acropolis"] = {
1291407,
1291408,
},
["[DNT] Port to Val"] = {
1291409,
1291410,
},
["Gleve aufheben"] = {
1291426,
},
["[DNT] Blood Barrier"] = {
1291439,
},
["[DNT] Blood Elf Orphan Time Paradox"] = {
1291447,
1293506,
1293509,
},
["[DNT] Blood Elf Orphan Time Paradox 2"] = {
1291450,
},
["Axt aufheben"] = {
1291451,
},
["Speer aufheben"] = {
1291452,
},
["Dolche aufheben"] = {
1291453,
},
["Mächtiges Inferno"] = {
1291457,
},
["Ansteckende Dämpfe"] = {
1291461,
1291467,
},
["Trennschlag"] = {
1291468,
},
["[DNT] Find Walkable Pup"] = {
1291486,
},
["Welpenaussehen klonen"] = {
1291487,
},
["[DNT] Agility Course End - Cover"] = {
1291490,
},
["[DNT]Dead Players Check"] = {
1291493,
},
["Abyssisches Stampfen"] = {
1291508,
},
["Üble Sporen"] = {
1291510,
1291512,
1291513,
1291607,
1291612,
},
["Chronodynamo"] = {
1291522,
},
["[DNT] Cancel Walkable Pup Only"] = {
1291528,
},
["Slime Encounter 2 Aura for Shadow Adds"] = {
1291529,
},
["Slime Encounter 3 Aura for Fire Adds"] = {
1291531,
},
["Frischer Seelenduft"] = {
1291532,
1291533,
1291541,
1291550,
1297363,
},
["Frühlingsblütenbaumhaus sammeln"] = {
1291534,
},
["Behausungszubehör sammeln: Frühlingsblütenbaumhaus - Basis"] = {
1291535,
},
["Behausungszubehör sammeln: Frühlingsblütenbaumhaus - Tür"] = {
1291536,
},
["Behausungszubehör sammeln: Frühlingsblütenbaumhaus - Dach"] = {
1291537,
},
["Apexbrüllen"] = {
1291543,
},
["Collect Full_Layout_Human_Prefab_M01 room"] = {
1291546,
},
["Giftige Galle"] = {
1291555,
1294984,
1295043,
1298880,
1298882,
1298884,
1311673,
},
["Instabiles Gefieder"] = {
1291559,
1291603,
1291604,
1291605,
1291610,
},
["Ätzende Seele"] = {
1291561,
1301467,
1302170,
1302172,
1302174,
1302175,
1302176,
1302177,
1302178,
1302180,
1302181,
1302182,
1302183,
1302184,
1302212,
1302213,
1302258,
1302259,
1304717,
1304871,
1304882,
1304887,
},
["Swarmer Holding Egg [DNT]"] = {
1291577,
},
["Zur Terrasse der Magister teleportieren"] = {
1291578,
1312047,
},
["Schlangenmaul"] = {
1291580,
1291657,
1303472,
},
["[DNT] Summon BBEG"] = {
1291582,
},
["Ätzende Abänderung"] = {
1291585,
},
["[DNT] TEST May delete later"] = {
1291592,
},
["Corpse Extender [DNT]"] = {
1291606,
1292033,
},
["Schlangenexplosion"] = {
1291608,
},
["Kill Big Egg - Damage Spell [DNT]"] = {
1291609,
},
["Üble Spore"] = {
1291613,
},
["Ihr seid der letzte Versteckte!"] = {
1291616,
},
["Wabernder Geist"] = {
1291619,
1291620,
1291621,
1300239,
1300468,
1309288,
1309541,
},
["Trägt Reliquiar"] = {
1291623,
1292285,
1292286,
},
["Temporalbarriere"] = {
1291636,
},
["[DNT] Resummon Walkable Pup"] = {
1291639,
},
["Welpenfahrzeugaussehen klonen"] = {
1291643,
},
["[DNT] Clone Pup Vehicle - Cover"] = {
1291645,
},
["Water Dissolve Out"] = {
1291651,
},
["Topf fallen lassen!"] = {
1291653,
},
["Geschwindigkeit auf 2,5 festlegen"] = {
1291655,
},
["Geschwindigkeit auf 10 festlegen"] = {
1291656,
},
["Grüner Kreis"] = {
1291658,
},
["[DNT] Succeeded in Finding Forever Family"] = {
1291659,
},
["[DNT] Remove Succeeded in Finding Forever Family"] = {
1291660,
},
["[DNT] Cancel Fake Walking Aura"] = {
1291664,
},
["Sha-verzerrtes Hippogryphenjunges"] = {
1291667,
},
["Area Trigger: Turn In (Circle) [DNT]"] = {
1291669,
},
["[DNT] Hide Adopted Pup"] = {
1291670,
},
["[DNT] Pot Pile Highlight"] = {
1291671,
},
["[DNT] Down with the Catch!"] = {
1291673,
1291680,
},
["Taumeln und betäuben"] = {
1291674,
},
["[DNT] Soul Channel"] = {
1291679,
1291681,
},
["Abscheuliche Legierung"] = {
1291682,
},
["Ritualstein des Jägers"] = {
1291683,
1295897,
1297382,
},
["[DNT] Blood Elf Orphan Time Paradox 3"] = {
1291684,
},
["Gewundenes Schlangenauge"] = {
1291687,
1297384,
1297385,
},
["Polierter Ammolit"] = {
1291690,
1296982,
1301037,
1301039,
},
["Verzierter Reißzahn"] = {
1291691,
1296870,
1296881,
},
["Echsenzusammenruf"] = {
1291693,
},
["Waffe - Ritual der Hash'ey"] = {
1291694,
},
["Ihr befreien die Kerze!"] = {
1291695,
},
["Ruf des Brutwächters"] = {
1291699,
1291703,
1291707,
1291708,
},
["Boshafte Echos"] = {
1291700,
1310762,
1310764,
},
["Ätzendes Auge"] = {
1291701,
},
["Ätzende Schuppe"] = {
1291702,
},
["Ätzender Flügel"] = {
1291705,
1291863,
},
["[DNT] Arcantina Portal Visuals"] = {
1291713,
},
["Giftbenetzte Lanze"] = {
1291716,
1291721,
},
["Ikarischer Angriff"] = {
1291722,
1291765,
1291766,
1291774,
},
["Griff des Viperlings"] = {
1291723,
1291869,
1291878,
1291899,
1303471,
},
["Verpestende Wolke"] = {
1291724,
1292064,
1302009,
1302014,
1302015,
1303470,
},
["Blick des Gorgoneion"] = {
1291725,
1292117,
1302040,
1302873,
1303469,
1303487,
1303502,
},
["Biss von Zul'jan"] = {
1291726,
},
["Füttert Luchsfisch"] = {
1291731,
},
["[DNT] Reset Key to Arcantina Cooldown"] = {
1291732,
},
["Verderbter Rausch"] = {
1291733,
},
["Fire Powerup - Despawn [DNT]"] = {
1291740,
},
["[DNT] Umbral Shell - Summons"] = {
1291757,
1291760,
},
["[DNT] Step Tracker"] = {
1291761,
},
["[DNT]Sunwing Death Marker"] = {
1291768,
},
["Strahlungsschild"] = {
1291772,
1291773,
1294857,
},
["Giftguss"] = {
1291779,
1291780,
1292032,
},
["Minchi"] = {
1291781,
},
["Schwebenden Leerenelfentisch sammeln"] = {
1291783,
},
["Return to Location (DNT)"] = {
1291798,
},
["Runenpergament sammeln"] = {
1291799,
},
["Leerentintenfass sammeln"] = {
1291804,
},
["Judgment, NPC (DNT)"] = {
1291810,
},
["Farstrider Shot (DNT)"] = {
1291811,
},
["[DNT] PSU Dummy Phase"] = {
1291812,
},
["Induktionsfeld"] = {
1291815,
},
["[DNT] Wick Winder channel"] = {
1291819,
},
["[DNT] Orweyna Leaves"] = {
1291820,
},
["[DNT] Wick Winder apply stack"] = {
1291821,
},
["Push Trigger (DNT)"] = {
1291823,
},
["Ätzender Reißzahn"] = {
1291832,
},
["Ping Minchi [DNT]"] = {
1291835,
},
["Ätzender Blick"] = {
1291861,
},
["Ätzende Schuppen"] = {
1291862,
},
["Schwärendes Gebrechen"] = {
1291865,
1292524,
},
["Besudeltes Sturmgewitter"] = {
1291867,
1291868,
},
["Leerenflammenkerze sammeln"] = {
1291871,
},
["[DNT] Create Gear"] = {
1291874,
},
["Leerenelfenschreiberpult sammeln"] = {
1291875,
},
["Ritualgefäß des Seelenwinders"] = {
1291885,
1291894,
1307599,
},
["Sporendetonation"] = {
1291886,
1292539,
},
["[DNT] Unlock Challenges"] = {
1291897,
},
["[DNT] Being Sacrificed"] = {
1291910,
1291912,
},
["Klebrige Stränge"] = {
1291911,
1292002,
1292004,
},
["Stinkende Explosion"] = {
1291913,
},
["Schlick schleudern"] = {
1291914,
},
["Gewaltiger Bums"] = {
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
["Kontaminierte Erde"] = {
1291925,
1291926,
1291927,
},
["Beständige Schläge"] = {
1291929,
1291930,
},
["Kontaktinfektion"] = {
1291931,
},
["[DNT] Workshop Ready Aura"] = {
1291936,
},
["Steckt im Topf fest!"] = {
1291937,
},
["Kerze fertig!"] = {
1291947,
},
["[DNT] Crafted Candle visual"] = {
1291948,
},
["[DNT] Candle Pull Success ping"] = {
1291956,
},
["Kommunizieren"] = {
1291985,
1292496,
1292759,
},
["Klebriger Strang"] = {
1291986,
1291995,
1292000,
},
["[DNT] Agility Course - End"] = {
1291988,
},
["[DNT] Swing Test"] = {
1291989,
1291992,
1291996,
},
["Cosmetic - Chef Hat - Amani [DNT]"] = {
1291994,
},
["Lockender Tod"] = {
1291998,
1292001,
1292006,
},
["Sickergift"] = {
1292007,
1292010,
},
["[DNT] Cancel the Cancel Aura"] = {
1292014,
},
["Ekelhafte Strahlen"] = {
1292018,
1292020,
1292023,
},
["[DNT] Reward Treats - 5"] = {
1292026,
},
["[DNT] Reward Treats - 10"] = {
1292027,
},
["Detektor aufsammeln"] = {
1292037,
},
["Inventar"] = {
1292038,
1292632,
},
["Aufhelfen"] = {
1292043,
},
["Telemetriesignal platzieren"] = {
1292045,
},
["[DNT] Placing Beacon"] = {
1292046,
1298140,
1298141,
1298142,
1298245,
1298246,
1298247,
},
["Verbundene Barriere"] = {
1292051,
1296065,
},
["Ätzender Schwung"] = {
1292053,
},
["Ätzendes Herz"] = {
1292056,
},
["Heldenhafte Kraft"] = {
1292058,
},
["Inventarentfernung"] = {
1292061,
},
["Brodelnder Kern des Hüters"] = {
1292065,
},
["Giftköder"] = {
1292067,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 1"] = {
1292075,
},
["Phiole mit unerschrockener Limonade"] = {
1292077,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 2"] = {
1292078,
},
["Koboldkerzensammlung sammeln"] = {
1292079,
},
["Großen Exodarkristall sammeln"] = {
1292080,
},
["Laterne der Brauerei Sturmbräu sammeln"] = {
1292081,
},
["[DNT] Patrol Task Beacon"] = {
1292084,
},
["Ruhelose Überreste"] = {
1292085,
},
["[DNT] cancel donation channel"] = {
1292090,
},
["Wasserelementare"] = {
1292093,
1292094,
1292095,
1292096,
},
["Rope [DNT]"] = {
1292097,
},
["X-TREM Feuerwerkrakete der Schwarzmeer AG"] = {
1292102,
},
["[DNT] Shrine Cosmetic"] = {
1292103,
},
["Pilzwurf"] = {
1292104,
1292105,
1292147,
1300378,
},
["Omniumreminiszenz"] = {
1292108,
},
["[DNT] Medium Event Scheduler - All Events"] = {
1292109,
},
["[DNT] Ice Elemental Channel"] = {
1292110,
},
["[DNT] Fade Effect"] = {
1292111,
},
["Ätzende Präsenz"] = {
1292112,
1292144,
},
["Omniumfunke"] = {
1292113,
},
["Ätzender Schwanz"] = {
1292114,
},
["Sturm der Qual"] = {
1292127,
1292128,
1292129,
1292130,
1292140,
1292141,
1292146,
1292178,
1292424,
1292659,
1292663,
1293125,
1293126,
},
["Ätzende Hekte"] = {
1292153,
},
["Lithischer Federschmuck"] = {
1292159,
1292166,
1303467,
},
["Poison Cloud Obstacle - Area Trigger Visual [DNT]"] = {
1292161,
},
["Hingebungsvolle Rückkehr"] = {
1292162,
},
["Grant Kill Credit: Commission Sculpture [DNT]"] = {
1292187,
},
["Ätzende Wellen"] = {
1292188,
1292196,
1292209,
1292211,
1292235,
1292403,
1298570,
1298616,
1298685,
1298687,
1303622,
1308459,
1308460,
1308973,
1309070,
1309074,
1310098,
1311801,
1311802,
1311807,
1313945,
1319282,
},
["Tortollanische Schriftrollen"] = {
1292189,
},
["12.0 Max Campaign - Ch 1 - Lightblood - Cosmetic Phase Add"] = {
1292192,
},
["Rasende Macht"] = {
1292199,
},
["Schaurige Schläge"] = {
1292202,
1298972,
},
["Launenhaftigkeit"] = {
1292203,
1298974,
},
["Arkane Aufdeckung"] = {
1292204,
1298978,
},
["Schwere Wunden"] = {
1292205,
1298984,
},
["Miasma speien"] = {
1292207,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route"] = {
1292210,
},
["FX TEST - Wrath of the Shackled - DNT"] = {
1292212,
1292215,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route - Start"] = {
1292216,
},
["Frostberührt"] = {
1292217,
1293536,
1293538,
},
["Totem des Erwachens"] = {
1292218,
1295150,
},
["Myzelnetzwerk"] = {
1292221,
},
["Leerenschilde"] = {
1292224,
1293851,
},
["Gravitationsfesseln"] = {
1292225,
1293565,
1293567,
1293843,
},
["Arkanes Opfer"] = {
1292227,
1295987,
},
["Ätzende Pustel"] = {
1292230,
},
["Leerenschlund"] = {
1292231,
1293947,
1294004,
},
["Kosmische Verbindungen"] = {
1292232,
1294036,
1294037,
1294039,
1294040,
1294041,
},
["Pilzmantie"] = {
1292238,
},
["Phasenschreiten"] = {
1292239,
1296892,
1296893,
1296902,
1296905,
},
["Ouroborischer Kreislauf"] = {
1292247,
1292249,
1303468,
},
["Kondensierte Animakugel sammeln"] = {
1292255,
},
["[DNT] Relic Interact Blocker"] = {
1292259,
},
["Hebt die Axt von Shadra'kor auf"] = {
1292269,
},
["Dampfschlote"] = {
1292271,
},
["Kosmischer Schrecken"] = {
1292272,
1294610,
1294611,
1294643,
},
["Wirbelnder Quasar"] = {
1292273,
1294681,
1294750,
1294751,
},
["Dornenranke"] = {
1292274,
1297708,
1297710,
1297711,
1297720,
},
["Sprungkappenfeld"] = {
1292275,
1297754,
1297755,
1297756,
1297757,
1297800,
},
["Aufstiegsgift"] = {
1292276,
1292544,
},
["Essenzgleichgewicht"] = {
1292277,
1297829,
1297831,
},
["Fire Aura - Boss Emote [DNT]"] = {
1292283,
},
["Schwebende Kapsel"] = {
1292288,
},
["Verbleibende Blase"] = {
1292290,
},
["Gebbos bodenlose Tasche"] = {
1292291,
},
["[DNT] Reacting"] = {
1292294,
},
["Gefährlich scharfkantige Muschel"] = {
1292299,
1308341,
},
["Brüchiges Torgatotem"] = {
1292300,
},
["Gedankenkontrolllasso aufnehmen"] = {
1292301,
},
["[DNT] Summon Reliquary"] = {
1292302,
1292335,
1292336,
},
["[DNT] Pot knock up"] = {
1292306,
},
["Echo von Jawae"] = {
1292313,
},
["Ungebundene Flamme"] = {
1292321,
1292322,
1292323,
1292325,
},
["Hebt den Stab der Adlerwacht auf"] = {
1292337,
},
["[DNT] Wake Up"] = {
1292341,
},
["Green Rocket Mount [PH]"] = {
1292342,
},
["X-TREM Feuerwerkrakete des Bilgewasserkartells"] = {
1292344,
},
["Pink Rocket Mount [PH]"] = {
1292345,
},
["Hebt die Kohlenpfanne der unbewachten Flamme auf"] = {
1292347,
},
["Hebt die Krone der sieben Ansprüche auf"] = {
1292351,
},
["Verschlinger-Gedankenkontrolle: Lasso"] = {
1292354,
1292355,
},
["Sonnenfackeltreibmotte"] = {
1292356,
},
["Hebt die Knochen der Wegfindung auf"] = {
1292359,
},
["[DNT] Force Cast Tap List"] = {
1292362,
},
["Hebt die Klinge von Zan'jalis Spiegelbild auf"] = {
1292364,
},
["Gnok, Gnok, wer ist da?"] = {
1292366,
},
["[DNT] Time of Day - Sunset"] = {
1292370,
},
["[DNT] Time of Day - Sunrise"] = {
1292371,
},
["[DNT] Time of Day - Noon"] = {
1292372,
},
["[DNT] Time of Day - Revert"] = {
1292373,
},
["Böse Blicke"] = {
1292388,
1292752,
1292758,
1292761,
1292764,
1294682,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 01 - Reward Rank 1 - Decor"] = {
1292393,
},
["Verschlinger kontrollieren"] = {
1292408,
},
["Toxischer Schaum"] = {
1292427,
1292454,
1292457,
},
["Todesrausch"] = {
1292428,
1292429,
1292430,
1292431,
1292469,
1292529,
1292549,
1292550,
},
["Urzeitliches Stampfen"] = {
1292435,
1292437,
},
["[DNT] Boss Kill"] = {
1292438,
},
["Fisch schleudern"] = {
1292439,
1292440,
1292470,
1292791,
1292792,
1295817,
1295819,
1295821,
},
["Überreste verschlingen"] = {
1292442,
1292479,
1292483,
},
["[DNT] Relic At Altar"] = {
1292444,
},
["[DNT] Ping Bunny"] = {
1292455,
},
["DNT"] = {
1292471,
1294759,
1294779,
},
["Ensemble: Munition des Schützen"] = {
1292477,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Ethereal Gun"] = {
1292478,
},
["Hauchzarter Regen"] = {
1292480,
1292481,
1292484,
1292485,
},
["Feuerpistole"] = {
1292487,
},
["Feuereinschlag"] = {
1292488,
},
["Widerlicher Fisch"] = {
1292490,
1296535,
1296872,
},
["[DNT] Erupt"] = {
1292492,
},
["Fischdetektor"] = {
1292494,
1295448,
},
["Uralter Speer"] = {
1292500,
1292501,
1292502,
1292504,
1292530,
},
["Rachsüchtiges Brüllen"] = {
1292507,
},
["Leerenspirale"] = {
1292509,
1292510,
1292511,
1292512,
},
["[DNT] Corpse Explosion - Countdown"] = {
1292513,
},
["Arkaner Streich"] = {
1292515,
},
["Chaotische funkelnde Aura"] = {
1292516,
},
["[DNT] Vehicle Entrance"] = {
1292520,
},
["[DNT] Create Acid Pool"] = {
1292527,
},
["Siechender Sprint"] = {
1292534,
1292537,
},
["Hexhaufen untersuchen"] = {
1292538,
},
["[DNT] Hex Pile Knock Over"] = {
1292542,
},
["Ghostly Ritual Circle Area Trigger Visual [DNT]"] = {
1292551,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Crashing Damage"] = {
1292555,
},
["Geistveränderndes Miasma"] = {
1292557,
},
["[DNT] Player Inside WMO - Corpse Catcher"] = {
1292559,
1292561,
},
["Naigtalsporen"] = {
1292563,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Heavy Damage"] = {
1292565,
},
["Sanderuptionspfeil"] = {
1292582,
1292585,
1292623,
},
["Gedankenkontrolle durchbrechen"] = {
1292584,
},
["[DNT] Template - Studying"] = {
1292586,
},
["[DNT] Hex Pile Knocked Over"] = {
1292589,
},
["Kosmetisch, unsichtbar"] = {
1292595,
1293855,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Damage"] = {
1292599,
},
["Object Vehicle - Despawn on Exit [DNT]"] = {
1292600,
},
["12.0.7 Showdowns - Naigtal - Skiff Routes - Bombing Run Crash"] = {
1292620,
},
["12.0.7 Showdowns - Naigtal - Skiff Routes - Bombing Run Splash"] = {
1292624,
},
["Inventar laden"] = {
1292631,
},
["[DNT] Active Participant Check"] = {
1292640,
},
["[DNT] Is Active Participant"] = {
1292641,
},
["Säure als Blut"] = {
1292642,
},
["Opferbund"] = {
1292643,
},
["Schutz der Med'jai"] = {
1292645,
1292664,
},
["[DNT] Safe Zone"] = {
1292646,
1293535,
1309832,
},
["Vergesst es."] = {
1292658,
},
["[DNT] Ping Shrine"] = {
1292660,
},
["Richtig fest ziehen"] = {
1292661,
},
["Teleportiert!"] = {
1292662,
},
["Nekrotischer Feger"] = {
1292665,
1292666,
},
["[DNT] Heal Nearest Enemy - 2"] = {
1292667,
},
["Geist von Tok'jara"] = {
1292668,
},
["[DNT] Is Active Participant - Cancel Aura"] = {
1292671,
},
["[DNT] Heal Ally"] = {
1292672,
},
["[DNT] Heal Nearest Enemy - 1"] = {
1292673,
},
["[DNT] PushLoot + Cancel Participation Aura"] = {
1292676,
1299108,
},
["Bevorstehender Teleport"] = {
1292680,
},
["[DNT] Fear on Death"] = {
1292681,
},
["Entsetzliches Ende"] = {
1292682,
},
["Zornesköder"] = {
1292689,
},
["Shaja Gives Vial [DNT]"] = {
1292693,
},
["Verzaubertes Chaos"] = {
1292697,
},
["Arkaner Schub"] = {
1292703,
},
["Berufsherzschlag"] = {
1292704,
},
["Generic Blue - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1292741,
},
["Ruhelose Seele"] = {
1292744,
},
["Froststreich"] = {
1292747,
},
["Spritzendes Toxin"] = {
1292755,
1292757,
1292767,
1292770,
1292772,
},
["Toxinlache"] = {
1292774,
},
["Verderbender Einfluss"] = {
1292776,
},
["Epuverwandlung"] = {
1292784,
},
["Nemaverwandlung"] = {
1292785,
},
["Gebbo verwandeln"] = {
1292786,
},
["Epu besiegt"] = {
1292787,
},
["Gebbo besiegt"] = {
1292789,
},
["Nema besiegt"] = {
1292790,
},
["Eisgebundene Flamme"] = {
1292795,
},
["Unheimliche Flammen"] = {
1292796,
},
["[DNT] 12.0.7 Event - Prop Hunt - Tutorial - Seeker"] = {
1292801,
},
["[DNT] Destroy Crab Tomalley"] = {
1292802,
},
["Shajas Segen"] = {
1292803,
1302381,
},
["[DNT] Sky is Falling - 2"] = {
1292808,
},
["Gefallener Himmel"] = {
1292809,
},
["Grabende Eisexplosion"] = {
1292816,
1292818,
1292826,
},
["[DNT] Sky is Falling - 1"] = {
1292819,
},
["[DNT] Sky is Falling - Aura"] = {
1292821,
},
["Antigifthülle"] = {
1292822,
1292846,
},
["Einhalt geboten"] = {
1292824,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff"] = {
1292825,
},
["[DNT] Obliteration Spheres - Damage Aura"] = {
1292827,
},
["Auslöschungssphäre"] = {
1292829,
},
["[DNT] Rift Vortex - Effect Aura"] = {
1292830,
},
["Rissvortex"] = {
1292831,
},
["[DNT] Obliteration Spheres - 2"] = {
1292837,
},
["[DNT] Obliteration Spheres - 1"] = {
1292839,
},
["[DNT] Obliteration Spheres - Aura"] = {
1292840,
},
["Gewichtete Bolas"] = {
1292841,
1293095,
1293417,
1293419,
},
["Frostiges Toxin"] = {
1292842,
1292843,
1292844,
},
["Fokussieranker platzieren"] = {
1292845,
},
["Stachelschnappfalle"] = {
1292848,
1292901,
1292903,
1293374,
1293406,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Enable ExtraAbilities"] = {
1292849,
},
["[DNT] Command Snakeoids"] = {
1292850,
},
["Kristallfänge"] = {
1292853,
1292870,
},
["[DNT] Anchor Credit"] = {
1292854,
1292855,
1292856,
1293034,
},
["[DNT] Rift Vortex - 1"] = {
1292859,
},
["Fokussieranker verbinden"] = {
1292860,
},
["[DNT] Rift Vortex - 2"] = {
1292861,
},
["[DNT] Rift Vortex - Aura"] = {
1292862,
},
["Geisterfall"] = {
1292863,
1305692,
},
["Ekto-Verlangsamung"] = {
1292867,
},
["Instabiler Geist"] = {
1292869,
},
["Verankerte Verbindung"] = {
1292872,
1292877,
1292878,
1293037,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Camera Scene - Waiting to Launch"] = {
1292873,
},
["Freigesprüht"] = {
1292875,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Countdown - Nearby"] = {
1292876,
},
["12.0.7 Showdowns - Naigtal - Skiff - On Bombing Run"] = {
1292882,
},
["[DNT] Range Increase"] = {
1292884,
},
["12.0.7 Showdowns - Naigtal - Skiff - Show Health DISABLED"] = {
1292886,
},
["Verankerter Durchgang"] = {
1292888,
},
["Sengendes Bohren"] = {
1292889,
1292890,
1293004,
},
["Gift kontrollieren"] = {
1292892,
},
["Seelenfallen"] = {
1292905,
1293042,
1293104,
},
["Spielercharakter verwandeln"] = {
1292909,
},
["Schwärmende Krolusken"] = {
1292990,
},
["Schwärmende Sande"] = {
1292992,
1292993,
},
["Verhandelbarer Vertrag"] = {
1292996,
},
["[DNT] Jump Back 4 yd"] = {
1293009,
},
["[DNT] Summon Decoy"] = {
1293016,
},
["Leerenenthüllung"] = {
1293017,
},
["Ula'teks Opferregen"] = {
1293018,
1293322,
},
["Verschlinger unter Kontrolle"] = {
1293019,
},
["Teufelsspurt"] = {
1293021,
1293022,
1293023,
},
["Leichenfalle"] = {
1293025,
},
["Corpse Trap - Visual"] = {
1293026,
},
["Hexaportiert"] = {
1293029,
},
["[DNT] Decoy You"] = {
1293032,
},
["Fluten der Qual"] = {
1293043,
1293191,
},
["[DNT] Corpse Trap - 1"] = {
1293047,
1293081,
},
["Schlangensturm"] = {
1293048,
1296887,
1296895,
1296897,
1296899,
},
["Geist der Rebellion"] = {
1293052,
1293053,
1293055,
},
["Beflügelnde Bombe"] = {
1293054,
1293056,
1293060,
1293094,
1293099,
1293116,
},
["Erlöste Seele"] = {
1293058,
},
["[DNT] Port to Transit Platform"] = {
1293061,
1293062,
1293089,
1293090,
},
["[DNT Dripping Water"] = {
1293064,
},
["[DNT] Waiting for Pick-Up"] = {
1293065,
},
["[DNT] Channeling Wax Cauldron"] = {
1293086,
},
["Verbleibende Kapsel"] = {
1293097,
},
["Seelenfallen aktivieren"] = {
1293114,
},
["Trägt die Klinge von Zan'jalis Spiegelbild"] = {
1293120,
},
["Saltation"] = {
1293122,
},
["Blutrassel"] = {
1293123,
1298559,
1298726,
1298727,
1304527,
},
["[DNT] Clear Voidspire"] = {
1293124,
1294168,
1295592,
},
["Sturmruf der Schlange"] = {
1293131,
1310396,
1310402,
},
["Blutige Phiole"] = {
1293135,
1293138,
},
["Kriegsmeutengebundenes Paket mit Morgenlichtwappen des Helden"] = {
1293136,
},
["Kriegsmeutengebundenes Paket mit Morgenlichtwappen des Champions"] = {
1293139,
1309602,
},
["Kriegsmeutengebundenes Paket mit Morgenlichtwappen des Veteranen"] = {
1293143,
},
["12.0.7 Week 4 Timer Widget (DNT)"] = {
1293152,
},
["Giftige Durchdringung"] = {
1293170,
},
["Seele - Erscheinen/Verschwinden"] = {
1293186,
},
["Teufelsfeuerkugeln"] = {
1293187,
},
["[DNT] Push Out Visual"] = {
1293192,
},
["Trägt die Axt von Shadra'kor"] = {
1293193,
},
["Trägt den Stab der Adlerwacht"] = {
1293195,
},
["Bindungen des Erwachens"] = {
1293197,
1298715,
},
["Trägt die Kohlenpfanne der unbewachten Flamme"] = {
1293200,
},
["Trägt die Knochen der Wegfindung"] = {
1293201,
},
["Trägt die Krone der sieben Ansprüche"] = {
1293202,
},
["Weiter Fall"] = {
1293203,
1293205,
},
["Greifende Tiefen"] = {
1293212,
1293214,
1300470,
1300508,
},
["Den magischen Schutz auflösen"] = {
1293215,
1293364,
1293367,
},
["Ula'teks Kugeln"] = {
1293216,
},
["Entführungsvortex"] = {
1293217,
1293219,
1293220,
1293226,
1293328,
},
["Zutaten kombinieren"] = {
1293231,
},
["Fokussierte Pein"] = {
1293233,
1293235,
1293236,
},
["[DNT] Kill Credit - Destroy Ethereal Tools"] = {
1293234,
},
["[DNT] Destroy Harvester Machine"] = {
1293237,
},
["Verschlingendes Sperrfeuer"] = {
1293243,
},
["Welle der Pein"] = {
1293245,
1293250,
1293252,
1293253,
1293255,
1293269,
1293270,
1293271,
1293273,
1293275,
1293276,
1293281,
1293289,
1293291,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Ping"] = {
1293246,
},
["[DNT] Ula'tek Wind Serpents"] = {
1293272,
},
["Wiederherstellender Ausfluss"] = {
1293274,
1293280,
},
["[DNT] Candle Yank Warning"] = {
1293279,
},
["[DNT] Bonus Event Eligible Aura"] = {
1293290,
},
["Murk'atath"] = {
1293301,
},
["Knoten sich windender Schlangen"] = {
1293304,
},
["Verstand benebeln"] = {
1293307,
1314082,
},
["Gekrümmter Fangzahnstein"] = {
1293311,
1295491,
},
["Ermächtigendes Gift"] = {
1293316,
},
["Zerfleddertes Kriegsbanner der Amani"] = {
1293326,
1295725,
1295770,
},
["Schneerasen"] = {
1293335,
},
["Widerwärtiges Experiment"] = {
1293338,
1293339,
1293391,
1299685,
},
["Ruhelose Revanche"] = {
1293343,
},
["Verbleibende Ansteckung"] = {
1293344,
},
["Leerendurchbohrer"] = {
1293348,
1293895,
1293915,
1293917,
},
["[DNT] Drop Any Relic"] = {
1293350,
},
["[DNT] Kill Credit: Hatch Egg"] = {
1293360,
},
["Sofortiger Selbstmord – Gift"] = {
1293365,
},
["Elan des Gifts"] = {
1293366,
},
["[DNT] Wave of Anguish - Aura"] = {
1293372,
},
["[DNT] Scale"] = {
1293376,
},
["[DNT] Voided Venom"] = {
1293377,
1293900,
},
["Im Haus"] = {
1293382,
},
["[DNT] Visibility Booster"] = {
1293384,
},
["Gifttrichter"] = {
1293408,
},
["Override Display (DNT)"] = {
1293413,
},
["(DNT) Override"] = {
1293416,
},
["Evolutionsritual"] = {
1293420,
},
["[DNT] Evolution Ritual"] = {
1293428,
1316719,
1316721,
},
["Steuert das Schiff!"] = {
1293430,
},
["Tokka beschwören"] = {
1293431,
},
["Unmöglicher Schritt"] = {
1293434,
1293452,
1319700,
},
["[DNT] Port to Cave"] = {
1293435,
1293436,
},
["Besudelter Feuerball"] = {
1293437,
},
["[DNT] Port to Transit Hub"] = {
1293438,
1293439,
},
["Klopf'atath"] = {
1293456,
},
["Schnitt des Scharfrichters"] = {
1293457,
},
["Gewölbe öffnen"] = {
1293463,
},
["Begleitet von Thaze'ala"] = {
1293470,
1300158,
},
["Thaze'ala beschwören"] = {
1293471,
},
["12.1 Ula'tek - Warrior - Guardian - Thaze'ala - OnSpawn [DNT]"] = {
1293474,
},
["[DNT] Despawn Spell"] = {
1293488,
},
["[DNT] Energy to 100 (60s)"] = {
1293490,
},
["Essenzinfusion der Hal'hadar"] = {
1293498,
},
["Ka'bubb"] = {
1293499,
1293503,
1293504,
},
["[DNT] Fused Vitality"] = {
1293502,
},
["Arkane Schneide"] = {
1293508,
},
["Mystische Fraktur"] = {
1293511,
},
["Chaotisches Sperrfeuer"] = {
1293519,
1293520,
1293528,
1293529,
},
["Arcane Beam Generic - [DNT]"] = {
1293531,
},
["Prozession"] = {
1293533,
},
["Zauberschutz des Flammensprechers"] = {
1293534,
},
["Kopfballtritt"] = {
1293541,
1295252,
1295257,
1297411,
1297412,
1297415,
1297424,
},
["[DNT] Well Visual"] = {
1293547,
},
["Entropischer Hieb"] = {
1293550,
1293551,
},
["Überquellende Dunkelheit"] = {
1293564,
},
["[DNT] Spawn Event"] = {
1293570,
},
["[DNT] Standing In Fishing Spot"] = {
1293572,
},
["Mark for Death Enabler"] = {
1293579,
},
["[DNT] AreaTrigger Hit"] = {
1293580,
},
["[DNT] Grub Hit"] = {
1293581,
},
["[DNT] Worm Hit"] = {
1293585,
},
["Tintenschweifs verstärktes Kanu nehmen"] = {
1293587,
1293590,
},
["[DNT] Abyss Angler - Reward - Scaling"] = {
1293593,
},
["[DNT] Ride Aura"] = {
1293596,
},
["Abrisswurf-Highlight"] = {
1293603,
},
["Zerschmetternder-Wurf-Highlight"] = {
1293610,
},
["Dunkelheit austreiben"] = {
1293614,
},
["[DNT] Fel Grub Spawn Aura"] = {
1293622,
},
["Beseelt"] = {
1293623,
},
["[DNT] Murloc Wave Normal"] = {
1293626,
},
["Harpunentau – Sprungangriff"] = {
1293633,
},
["[DNT] Murloc Wave World"] = {
1293678,
},
["[DNT] Kill Credit: Find Hatchling"] = {
1293679,
},
["Docht nehmen"] = {
1293680,
},
["[DNT] Freed Candle Channel"] = {
1293683,
},
["[DNT] Floating Candle Visuals"] = {
1293684,
},
["Falsche Fronten"] = {
1293691,
1293707,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Change State"] = {
1293702,
},
["[DNT] Void Stone"] = {
1293703,
},
["Wechselnde Immunität"] = {
1293713,
1293715,
1293716,
1293717,
1293721,
1293723,
1293725,
},
["Lebensbund"] = {
1293731,
1293759,
},
["[DNT] Lifeline Connection"] = {
1293732,
},
["[DNT] Test Sound Massive - Large Stone"] = {
1293739,
},
["Hört eine weitere Geschichte"] = {
1293744,
1293766,
1321550,
1321551,
1321552,
1321553,
1321554,
1327160,
1327176,
1327189,
1327192,
1327195,
1327197,
},
["Giftige Wiege"] = {
1293746,
},
["[DNT] Test Sound Massive - Medium Stone"] = {
1293747,
},
["[DNT] Test Sound Massive - Short Stone"] = {
1293748,
},
["Abscheuliche Flut"] = {
1293749,
1294293,
1294599,
1294605,
1302964,
1302966,
1322494,
},
["[DNT] Test Sound Massive - Scifi Rattle - Large"] = {
1293750,
},
["[DNT] Test Sound Massive - Scifi Rattle - Medium"] = {
1293751,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Bindsight"] = {
1293753,
},
["[DNT] Lifeline Rez"] = {
1293756,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large, Tall"] = {
1293757,
},
["Dezi Throw Scrolls 01 - Periodic Trigger [DNT]"] = {
1293770,
},
["Dezi Throw Scrolls 02 - Missile [DNT]"] = {
1293773,
},
["[DNT] Test Sound Massive - Medium Wood"] = {
1293774,
},
["[DNT] Wake of the Darkwell Completion RP"] = {
1293778,
},
["[DNT] Candle Workshop Start Notification"] = {
1293780,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Ethereal Gun Destroyed"] = {
1293791,
},
["Skiff reparieren"] = {
1293797,
},
["Leerentoxin"] = {
1293824,
1294983,
1295046,
},
["Stoß der Schlange"] = {
1293825,
1294982,
},
["[DNT] Remove Lifeline Connection"] = {
1293832,
},
["Giftgebettetes Ei"] = {
1293835,
},
["[DNT] Death World"] = {
1293837,
},
["Geschütztes Leben"] = {
1293840,
},
["[DNT] Life Shielded Area Trigger"] = {
1293841,
},
["Unerwünschter Mitfahrer"] = {
1293854,
},
["Klappriges Kanu"] = {
1293869,
1294083,
},
["Larvenwerfen"] = {
1293873,
},
["Ermächtigungsteich"] = {
1293879,
},
["[DNT] Empowerment Area Trigger"] = {
1293884,
},
["[DNT] Exited Vehicle"] = {
1293890,
},
["[DNT] Aggro Pulse"] = {
1293892,
},
["12.1 Delves - Fungarians03 - V04 - T3: Target Aura"] = {
1293893,
},
["Schutzlanze des Zauberbrechers"] = {
1293894,
},
["Schwierigkeitsgrad"] = {
1293896,
},
["Spielerwahltstoß"] = {
1293897,
},
["Weltstufe – Heroisch"] = {
1293898,
1295714,
},
["Weltstufe – Mythisch"] = {
1293899,
1295715,
},
["12.1 Delves - Fungarians03 - V04 - Taxi: T3 Patrol A"] = {
1293903,
},
["Giftgeborener Zwilling"] = {
1293910,
1293911,
1293925,
1294000,
},
["[DNT] Summon Canoe"] = {
1293912,
1294108,
1294113,
},
["[DNT] Emerge Aura"] = {
1293913,
},
["[DNT] Ping Players"] = {
1293914,
},
["12.1 Delves - Fungarians03 - V04 - T3 Taxi: Anim Replace"] = {
1293916,
},
["Dezis Brechmittel herstellen"] = {
1293933,
1293936,
},
["Shajas reinigendes Wasser"] = {
1293937,
},
["Gift reinigen"] = {
1293939,
1308203,
},
["Rätselbelohnung"] = {
1293943,
},
["Balance Points Mini-Game 07 - Kill Credit to Player Only [DNT]"] = {
1293944,
},
["Links Gift hinzufügen"] = {
1293951,
},
["In der Mitte Gift hinzufügen"] = {
1293952,
},
["Rechts Gift hinzufügen"] = {
1293953,
},
["Abgrundschmettern"] = {
1293959,
1293981,
},
["Vernichtende Schockwelle"] = {
1293960,
},
["Leerenkonvokation"] = {
1293961,
1293963,
1293964,
},
["Welkende Kaskade"] = {
1293974,
1293975,
1293976,
1293977,
},
["Experimentelles Toxin"] = {
1293983,
1293985,
1294197,
},
["[DNT] Candle Shutdown Ping"] = {
1293984,
},
["Ula'teks Zorn"] = {
1293992,
},
["[DNT] Waves of Anguish - Delay"] = {
1293993,
},
["[DNT] Waves of Anguish - Periodic"] = {
1293994,
},
["[DNT] Empowerment Tether - Delay"] = {
1293995,
},
["[DNT] Empowerment Tether - Periodic"] = {
1293996,
},
["[DNT] Creeping Rot - Delay"] = {
1293997,
},
["[DNT] Creeping Rot - Periodic"] = {
1293998,
},
["Tode an der Ritualstätte"] = {
1294015,
},
["Tauren Male Mask - Kid Visual"] = {
1294016,
},
["[DNT] Ping Players - Aura"] = {
1294024,
},
["[DNT] Entry - Player Choice, Abundant Run x1 Cover"] = {
1294027,
},
["[DNT] Remove Powers and Inventory"] = {
1294038,
},
["[DNT] Item Create"] = {
1294042,
},
["NPC Juggle Torch (Juggling) - until canceled"] = {
1294044,
},
["Pilzverarbeiterexplosion"] = {
1294049,
},
["Klagende Wellen"] = {
1294050,
1294394,
1294467,
1294469,
},
["[DNT] Empowerment Tether - Summon"] = {
1294052,
},
["Beutekiste des Sha"] = {
1294060,
},
["[DNT] Sky is Falling - Delay"] = {
1294061,
},
["Geisterausbruch"] = {
1294062,
},
["[DNT] Brazier Aura"] = {
1294069,
1294158,
},
["Ghostly Circle Area Trigger Visual [DNT]"] = {
1294079,
},
["[DNT] Waves of Anguish - Random Locator"] = {
1294085,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider - Up Top"] = {
1294090,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire Top - Bomb"] = {
1294091,
},
["Giftschutz"] = {
1294093,
1294117,
1294160,
1295264,
},
["[DNT] Sound - Test - RTPC - Player Altitude - Activate Sound Kit"] = {
1294096,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire - Bomb"] = {
1294097,
},
["[DNT] Creeping Rot - Random Locator"] = {
1294098,
},
["Guardian: Baraat The Longshot (DNT)"] = {
1294100,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Bomb - Fire Impact"] = {
1294102,
},
["Baraat der Fernschütze"] = {
1294103,
},
["Nexuswelpling"] = {
1294114,
},
["Zitterstachelhuscher"] = {
1294115,
},
["Emetic Administered - Medic La'una Vomits [DNT]"] = {
1294118,
},
["Smaragdgrüner Protowelpe"] = {
1294125,
},
["Infiziertes Eichhörnchen"] = {
1294126,
},
["Hase"] = {
1294130,
},
["Rapanaschnecke"] = {
1294131,
},
["Frostpelzratte"] = {
1294132,
},
["Winziger Wirbelsturm"] = {
1294133,
},
["Arkanes Auge"] = {
1294137,
},
["[DNT] Brazier Aura 5 Count"] = {
1294139,
},
["Kaiserkrabbe"] = {
1294141,
},
["[DNT] Brazier Aura 10 Count"] = {
1294142,
},
["Kun-Lai-Junges"] = {
1294162,
},
["Sobering Elixir 02 - Kill Credit to Player Only [DNT]"] = {
1294166,
},
["Ernüchterndes Elixier"] = {
1294170,
},
["Vergessene Alchemie"] = {
1294172,
},
["Gespinst entfernen"] = {
1294176,
},
["Feuerbrandsalve"] = {
1294179,
1294201,
1294202,
1294291,
1294345,
},
["[DNT] Brazier Aura Trigger"] = {
1294181,
},
["[DNT] Naigtal Fungal Spores VFX"] = {
1294193,
},
["Feuerbrandsalvenlodern"] = {
1294205,
},
["Funke der Gezeiten"] = {
1294209,
1305974,
},
["Fliegende Schlange"] = {
1294214,
1294215,
},
["Verderbnis austreiben"] = {
1294216,
},
["[DNT] Ghostly"] = {
1294224,
1310097,
},
["[DNT] Ghostly Slime Puddle"] = {
1294227,
},
["Sszoraks Blut"] = {
1294235,
},
["Sszoraks Zorn"] = {
1294237,
},
["Vashniks Mischung"] = {
1294244,
1294250,
1294251,
},
["Geisterschwingenstoß"] = {
1294245,
1305697,
},
["[DNT] Nascent Objectives Passed"] = {
1294249,
},
["[DNT] Exit Stairs Attained"] = {
1294257,
},
["Todesbefehl"] = {
1294261,
1294264,
},
["[DNT] Nascent Event Cleanup"] = {
1294262,
},
["[DNT] Crypt Exit"] = {
1294267,
},
["[DNT] Brazier Aura 50 Count"] = {
1294278,
},
["Dunkles Greifen"] = {
1294279,
1294282,
},
["Seelenführeramulett"] = {
1294286,
1294287,
},
["Kosmetische Heilungskanalisierung"] = {
1294294,
},
["Blutige Galle"] = {
1294296,
1294298,
1294304,
1294306,
1294318,
1294320,
1295951,
},
["Relikt platzieren"] = {
1294309,
},
["[DNT] Collect Full_Layout_BloodElf_Prefab_S02 Room"] = {
1294317,
},
["Partikel der Omniumerforschung"] = {
1294322,
},
["Chirale Knochenmarksspende"] = {
1294323,
1316938,
},
["[DNT]Arcane Rift Visual"] = {
1294325,
},
["Oculus des Pulssuchers"] = {
1294326,
1296971,
},
["Schlangenknochenflöte"] = {
1294327,
1296883,
1296888,
1296890,
1306743,
1306744,
},
["Seelenzerreißendes Gift"] = {
1294328,
1297051,
1297099,
1297103,
1297145,
},
["Bildnis von Ula'teks Getreuen"] = {
1294329,
},
["Geisterschutz"] = {
1294330,
1306737,
},
["Giftführende Transfusion"] = {
1294333,
1296737,
1296742,
},
["[DNT]Void Infusion"] = {
1294337,
},
["Geschwärzte Galle"] = {
1294346,
1294355,
1294359,
1294553,
1294555,
1295949,
},
["Schrein von Akil'zon, Loa des Sieges sammeln"] = {
1294349,
},
["Dekosockel der Amani sammeln"] = {
1294364,
},
["Wegmarkierung der Amani sammeln"] = {
1294367,
},
["Gewobenen Teppich der Waldtrolle sammeln"] = {
1294369,
},
["Schlüpfrige Romantiktafel sammeln"] = {
1294371,
},
["Befestigungsstift der Amani sammeln"] = {
1294373,
},
["Zaun der Waldtrolle sammeln"] = {
1294375,
},
["Zaunpfahl der Waldtrolle sammeln"] = {
1294378,
},
["Bowle des Hexendoktors sammeln"] = {
1294388,
},
["Schrein von Nalorakk, Loa des Krieges sammeln"] = {
1294396,
},
["Schrein von Jan'alai, Loa des Feuers sammeln"] = {
1294400,
},
["Schrein von Halazzi, Loa der Jagd sammeln"] = {
1294403,
},
["Wertung ein/aus"] = {
1294424,
},
["Septischer Spritzer"] = {
1294432,
1305637,
1305641,
1306129,
1306232,
1306235,
},
["Zentrale Plattform zerstören"] = {
1294433,
1294434,
1300532,
1301513,
1307268,
1307521,
1312399,
1312411,
},
["Topf angreifen!"] = {
1294435,
1294436,
},
["[DNT] Sound - Test - RTPC - Test Dungeon Aura - Activate Aura on Player (No Visual)"] = {
1294437,
},
["[DNT] Sound - Test - RTPC - Player Has Test Dungeon Aura - Activate Sound Kit"] = {
1294438,
},
["12.1 Delves - All - Ula'tek Poison Pool - Spawn Spell: Small, Tall"] = {
1294439,
},
["Sporensturm"] = {
1294464,
},
["[DNT] Vehicle Exit Spell"] = {
1294473,
},
["Fledgling Corpseburster 01 - Summon [DNT]"] = {
1294474,
},
["Epidemiebefehl"] = {
1294478,
1294480,
1300330,
},
["Contained Corruption Tracker"] = {
1294479,
},
["[DNT] Vehicle Spawn Spell"] = {
1294484,
1294485,
},
["[DNT] Showdowns - Val - Start Conversation with Umbrawarden"] = {
1294486,
1299159,
1299160,
},
["[DNT] Lost Teleport"] = {
1294492,
1294505,
1294506,
1294507,
1294512,
1294526,
1294528,
1294554,
1299630,
},
["[DNT] Knockdown Blocker"] = {
1294495,
},
["Medizinische Kräuter"] = {
1294511,
},
["DNT 12.0.5 Event - Prop Hunt - Seeking - Ability - 2 - Dispel Magic - NEW TEST Impact"] = {
1294521,
1294627,
},
["[DNT] Kill Automaton"] = {
1294522,
},
["[PH] Spirit Vission"] = {
1294532,
},
["Brennender Schub"] = {
1294539,
1294540,
1294542,
1294547,
},
["Geist wiederbeleben"] = {
1294556,
1294558,
1294559,
1294560,
},
["Durchdringendes Zischen"] = {
1294557,
},
["Heilende Schriftrolle erstellen"] = {
1294564,
},
["Lähmungsschüsse"] = {
1294567,
1294568,
1294569,
1294570,
1307269,
},
["[DNT] Wick Pickup Highlight"] = {
1294576,
},
["[DNT] Carrying pot pile visual"] = {
1294577,
},
["[DNT] Dragging wick pile"] = {
1294578,
},
["[DNT] wick pile summon"] = {
1294579,
},
["[DNT] wick pile charge"] = {
1294580,
1312425,
},
["[DNT] wick pile rope channel"] = {
1294581,
},
["[DNT] Endeavor - summon wax slime"] = {
1294583,
},
["[DNT] Repel waxball"] = {
1294584,
},
["[DNT] Endeavor - summon wax ball"] = {
1294589,
},
["[DNT] waxphere anim"] = {
1294590,
},
["[DNT] Wax sphere scale stacks"] = {
1294593,
},
["[DNT] Wax sphere moving periodic"] = {
1294594,
},
["[DNT] wax sphere remove stacks"] = {
1294595,
},
["[DNT] Wax ball expire"] = {
1294596,
},
["12.1 Delves - Mixed01 - V04 - Book: Interact, Vertical"] = {
1294597,
},
["[DNT] Ping Wax Sculptor: Arator [cost: 5]"] = {
1294600,
},
["[DNT] Ping Wax Sculptor: Weird Chicken [cost: 1]"] = {
1294603,
},
["[DNT] Ping Wax Sculptor: Cappy [cost: 3]"] = {
1294606,
},
["[DNT] Ping Wax Sculptor Special: Surprise [cost: 3]"] = {
1294608,
},
["Realitätskavitation"] = {
1294612,
},
["Ula'Gedärme"] = {
1294614,
},
["Unaussprechliche Monstrosität"] = {
1294616,
},
["Überwältigende Zerstörung"] = {
1294618,
1294621,
1294623,
},
["[DNT] Grant Corruption Reward"] = {
1294619,
1301830,
1301831,
1301832,
},
["12.1 Delves - Mixed01 - V04 - Skitterfly: Spell Visual"] = {
1294632,
},
["Fortschreitende Auslöschung"] = {
1294639,
1294641,
},
["[DNT]Arcane Rift"] = {
1294647,
},
["Sternenschnitzer des Leerenwirkers"] = {
1294648,
},
["[DNT] Capture Point Stacks"] = {
1294657,
1300081,
},
["[DNT] 12.1 Sound - RTPC - Activate Aura on Player (No Visual)"] = {
1294658,
},
["[DNT] Remove Capture Point Stacks"] = {
1294659,
1300080,
},
["[DNT] Capture Point Stacks - Cover"] = {
1294662,
1300071,
},
["Nethergeschmiedete Nullpanzerung"] = {
1294663,
},
["12.1 Delves - Mixed01 - V04 - T3 Regurgitate: Summon"] = {
1294664,
},
["12.1 Delves - Mixed01 - V04 - T3 Regurgitate: Targeting"] = {
1294667,
},
["[PH] Horse with Hat"] = {
1294677,
},
["Seuchenschuppenviper"] = {
1294685,
1294686,
1294687,
1305907,
1306349,
1313154,
},
["Ausstellungsraum von Silbermond sammeln"] = {
1294698,
},
["Kleines Studierzimmer von Silbermond sammeln"] = {
1294699,
},
["Waffenkammer von Silbermond sammeln"] = {
1294700,
},
["Vornehmes Studierzimmer von Silbermond sammeln"] = {
1294701,
},
["Große Halle von Sturmwind sammeln"] = {
1294702,
},
["Ausstellungsraum von Sturmwind sammeln"] = {
1294704,
},
["Waffenkammer von Sturmwind sammeln"] = {
1294705,
},
["Besprechungszimmer von Bel'ameth sammeln"] = {
1294706,
},
["Theater von Bel'ameth sammeln"] = {
1294707,
},
["Tempelzimmer von Bel'ameth sammeln"] = {
1294708,
},
["Gemütliches Schlafzimmer von Bel'ameth sammeln"] = {
1294709,
},
["Ratskammer von Orgrimmar sammeln"] = {
1294712,
},
["Theater von Orgrimmar sammeln"] = {
1294713,
},
["Steinbruchzimmer von Orgrimmar sammeln"] = {
1294715,
},
["Ausstellungsraum von Orgrimmar sammeln"] = {
1294717,
},
["Hal'hadar in der Falle"] = {
1294733,
},
["Kreatur in der Falle"] = {
1294734,
},
["Spielercharakter in der Falle"] = {
1294735,
},
["Der unerbittlicher Wind des Königs"] = {
1294744,
1294745,
1295275,
},
["Fluch der Wunde"] = {
1294746,
1294747,
1294941,
},
["[DNT] Ping Wax Sculptor: Junk Pile [cost: 1]"] = {
1294748,
},
["[DNT] Capture Point Aura"] = {
1294749,
1300053,
},
["Credit Aura (DNT)"] = {
1294753,
},
["[DNT] Capture Point Done"] = {
1294755,
1300084,
},
["Gifterfüllt"] = {
1294756,
},
["Giftige Raserei"] = {
1294762,
1294764,
},
["Ödlandbussard"] = {
1294767,
},
["Generic: Interact"] = {
1294772,
},
["Grollender Schwarm"] = {
1294775,
},
["[DNT]Warlock Visual"] = {
1294781,
},
["12.1 Delves - Mixed01 - V04 - Book: Interact, Horizontal"] = {
1294783,
},
["Kristalline Erhärtung"] = {
1294784,
1294805,
1294807,
1294821,
},
["[DNT] Spawn Visual"] = {
1294787,
},
["[DNT] Kill Credit - North"] = {
1294790,
},
["[DNT] Kill Credit - East"] = {
1294791,
},
["[DNT] Kill Credit - South"] = {
1294792,
},
["[DNT] Kill Credit - West"] = {
1294793,
},
["Konzentrierte Sporen"] = {
1294801,
},
["12.0.7 Showdowns - Naigtal - Skiff - Enter Phase DISABLED"] = {
1294814,
},
["Skiff Rider Aura - Gun / Repair"] = {
1294817,
},
["Entweihter Schlag"] = {
1294824,
1294827,
1294834,
1294854,
},
["Gift wird gereinigt"] = {
1294829,
1296183,
1296329,
1296336,
},
["Entweihte Detonation"] = {
1294836,
},
["Stasisfallenblase"] = {
1294842,
},
["Ätzende Reißzähne"] = {
1294845,
},
["Drohenden Mutagenitor beschwören"] = {
1294847,
},
["Rasseln"] = {
1294849,
1294859,
1294876,
1294920,
},
["Drohenden Mutagenitor herbeirufen"] = {
1294853,
},
["Erniedrigender Spott"] = {
1294855,
1295117,
},
["Galaktische Schockwelle"] = {
1294858,
1294951,
},
["Schallender Ruf"] = {
1294861,
},
["Egg Kill Credit [DNT]"] = {
1294863,
},
["Cosmetic - Small Squish [DNT]"] = {
1294865,
},
["Unendliche Fluten"] = {
1294867,
1294869,
1295086,
},
["Teufelsgezeichnete Erde"] = {
1294868,
1294870,
},
["Kriegsschildkröte"] = {
1294871,
1295008,
1295011,
1299027,
1299036,
1299051,
1299058,
1299060,
1299105,
1299106,
},
["[DNT] TEST - Quest Reward Treasure"] = {
1294879,
},
["Heilende Schriftrolle erstellen, auf ein Neues"] = {
1294885,
},
["Zwielichterweckung"] = {
1294886,
},
["Skiff Rider Aura - Bomb"] = {
1294891,
},
["Temple Collapse Cosmetic"] = {
1294899,
1294906,
1294919,
},
["Rumas Befallauslöscher"] = {
1294901,
1295253,
},
["Arkane Qualen"] = {
1294902,
},
["Panzerfeuerwerfer"] = {
1294904,
1294908,
1295182,
},
["Unvergleichliches Geschick"] = {
1294905,
},
["Kollabierende Trümmer"] = {
1294923,
},
["Herzhafte gesammelte Nahrung"] = {
1294926,
1297381,
},
["Schlängelnde Flamme"] = {
1294933,
1295395,
1295700,
},
["Unvergleichliche Riposte"] = {
1294935,
},
["Vertiefte Wunde"] = {
1294936,
},
["[DNT] First Recording"] = {
1294947,
},
["[DNT] Second Recording"] = {
1294948,
},
["[DNT] Third Recording"] = {
1294949,
},
["Panzerfaust"] = {
1294953,
1294955,
1300349,
},
["[DNT] Ping Target"] = {
1294956,
},
["Azta'rec Spawn [DNT]"] = {
1294959,
},
["12.1 Delves - TwilightsBlade01 - V04 - T3 Taxi: Anim Replace"] = {
1294960,
},
["Räumpanzer"] = {
1294962,
1294974,
},
["Seelenauslöschung"] = {
1294963,
1294981,
1295045,
},
["Kill Credit x30 (DNT)"] = {
1294970,
},
["Badezeit"] = {
1294985,
},
["Geborgene Waffen"] = {
1294991,
},
["[DNT]RP Fel Channel"] = {
1294998,
},
["[DNT]  The Coiled Isle to Sanctum"] = {
1294999,
},
["[DNT] Sanctum to The Coiled Isle"] = {
1295001,
},
["Eine Frage stellen"] = {
1295002,
1295242,
1295250,
1295326,
1322965,
},
["[DNT]RP Fel Channel Fel Guard"] = {
1295007,
},
["Arkane Batterieexplosion"] = {
1295018,
},
["Leerenpeitschensalve"] = {
1295019,
},
["Belastende Bürde"] = {
1295024,
},
["Stygische Eruption"] = {
1295025,
1295078,
1295261,
1295563,
},
["Azta'rec"] = {
1295038,
1295148,
},
["Cancel Conversations & Update Phase Shift [DNT]"] = {
1295044,
1308570,
1299300,
},
["Virulenter Wirbel"] = {
1295055,
1295072,
1295073,
1295076,
},
["Verankertes Ritual"] = {
1295056,
},
["Einsicht der Gezeiten"] = {
1295057,
},
["Seestein des Wellenrufers"] = {
1295058,
},
["Aufgebrachter Kristall"] = {
1295061,
},
["[DNT] Summon Battery"] = {
1295075,
},
["Anschwellende Giftigkeit"] = {
1295077,
},
["Explodierende Infektion"] = {
1295082,
1295166,
1295173,
1295174,
1298815,
1299949,
},
["Entziehende Infektion"] = {
1295083,
1295214,
1295224,
1295231,
1295244,
1295380,
1295382,
1295584,
1298816,
1299941,
},
["Pilzflug"] = {
1295087,
},
["[DNT] Void Channeling / Precast"] = {
1295088,
},
["[DNT] Bunny Aura"] = {
1295089,
},
["[DNT] Void Ground Indicator"] = {
1295098,
},
["Konzentrierter Speichel"] = {
1295099,
1295107,
},
["[DNT] Halduron Shoots Bow - Missile"] = {
1295108,
},
["Geronnener Blitz"] = {
1295113,
1295115,
},
["Südliche Vorkammer"] = {
1295118,
},
["Anzahl"] = {
1295127,
},
["Fallender Stern"] = {
1295133,
},
["Essenz wiederherstellen"] = {
1295134,
1295164,
},
["Massenschild"] = {
1295136,
},
["Prächtige Kugel von Azeroth sammeln"] = {
1295137,
},
["Gerahmten Stolz der Horde sammeln"] = {
1295142,
},
["Gerahmten Stolz der Allianz sammeln"] = {
1295145,
},
["Ruhmreiches Schimmern"] = {
1295147,
},
["Vergessene Erforschung"] = {
1295151,
},
["[DNT] Break Targeting + Uninteractible"] = {
1295154,
},
["Klauenspalten"] = {
1295158,
},
["[DNT] Library Hallway"] = {
1295160,
},
["Prey Ghostly Cosmetic"] = {
1295172,
},
["Geister kontrollieren"] = {
1295177,
1295178,
1295180,
},
["Üble Phiole voll flüchtigem Gift"] = {
1295179,
},
["[DNT] Boss Clickie"] = {
1295189,
1320757,
1320763,
1322056,
1325863,
},
["<DNT> Rock"] = {
1295199,
},
["Stoffrüstung"] = {
1295205,
},
["Ping Injured Soldiers [DNT]"] = {
1295206,
},
["Strandliege sammeln"] = {
1295210,
},
["[DNT] Moth Hunt Tracking Quest Display Counter"] = {
1295212,
},
["Create Alluring Nostrum (DNT)"] = {
1295215,
1295217,
},
["Create Liquid Luster (DNT)"] = {
1295216,
1295218,
},
["Fangzahn des Schattenübels"] = {
1295219,
},
["Lederrüstung"] = {
1295220,
},
["Kettenrüstung"] = {
1295221,
},
["Plattenrüstung"] = {
1295222,
},
["Astraler Verband"] = {
1295239,
},
["[DNT] Teleport to Siege"] = {
1295241,
},
["Frostinjizierter Dampf"] = {
1295248,
1295333,
1295564,
},
["[DNT] Teleport to Baine Scenario"] = {
1295249,
},
["Stirred Warrior (DNT)"] = {
1295251,
},
["At Advert (DNT)"] = {
1295254,
},
["Dampf des Leerenhungernden"] = {
1295256,
1295336,
1295575,
},
["Pilzsporendampf"] = {
1295262,
1295335,
},
["Gefäß des Erwachens"] = {
1295263,
1297630,
1297631,
1297632,
1306060,
1313131,
},
["Giftneutralisierung"] = {
1295265,
},
["Bindungsauflösender Dampf"] = {
1295266,
1295332,
1295536,
1295552,
},
["Tikipalme für den Strand sammeln"] = {
1295280,
},
["Wasserfallbecken für den Strand sammeln"] = {
1295282,
},
["Bullauge der Meerestiefen sammeln"] = {
1295284,
},
["Escape Rope [DNT]"] = {
1295291,
1310526,
},
["Fluchtseil"] = {
1295292,
1295294,
1310528,
1310529,
},
["Manabarrierenprojektor"] = {
1295295,
1295337,
},
["Schockwellenverstärker"] = {
1295296,
1295338,
},
["Geisterschwingenfeder"] = {
1295297,
},
["Kopfball"] = {
1295299,
1295300,
1295302,
1305887,
1305888,
},
["[DNT] Pause Energy"] = {
1295306,
},
["[DNT] slime prisoner EAB"] = {
1295309,
},
["Leistet Widerstand!"] = {
1295310,
},
["Ball im Aus"] = {
1295317,
1295320,
},
["[DNT]Pull-In Orb Immunity Aura"] = {
1295319,
},
["Panzerschutz des Ersten Maats"] = {
1295323,
1295328,
},
["[DNT] Spore Vehicle - Summon"] = {
1295334,
},
["[DNT] Spore Vehicle Creature Aura"] = {
1295339,
1295378,
1295379,
},
["[DNT] Shrink Aura"] = {
1295340,
},
["[DNT] Spore Knockback"] = {
1295352,
1295355,
},
["Sporenpressen"] = {
1295372,
},
["Pestilenzkreischen"] = {
1295388,
},
["[DNT] Spore Eject"] = {
1295391,
},
["[DNT] Exit Spore"] = {
1295394,
},
["Septisches Blut"] = {
1295396,
},
["Territoriale Raserei"] = {
1295399,
},
["Ultimativer Zwicker!"] = {
1295402,
},
["Abnormaler Instinkt"] = {
1295403,
},
["Gefleckter Killifisch"] = {
1295404,
1295412,
},
["Toxischer Tlhapi"] = {
1295405,
1295413,
},
["Ula'tek-Schlangenkopf"] = {
1295406,
1295414,
},
["Schwefliger Schlammfisch"] = {
1295407,
1295415,
},
["Gewundener Sternfresser"] = {
1295408,
1295416,
},
["Schmutziger Flitzer"] = {
1295409,
1295417,
},
["Verseuchter Kugelfisch"] = {
1295410,
1295418,
},
["Seuchenschwärmer"] = {
1295411,
1295419,
},
["Die Gewundene Insel"] = {
1295420,
},
["Giftfischen"] = {
1295421,
1306775,
},
["Tempelfischen"] = {
1295422,
1306779,
},
["Strömender Fresserschwarm"] = {
1295423,
},
["Goldseestern"] = {
1295424,
1295425,
},
["[DNT] Summon Wick"] = {
1295438,
},
["Fisch ausgeben"] = {
1295442,
},
["Mk XII Getriebe"] = {
1295443,
},
["Abgehärtetes Teufelsblut"] = {
1295444,
1295445,
},
["Klaxidgift"] = {
1295446,
},
["Frostiger Klaxidstachel"] = {
1295447,
},
["Bösartige Präsenz"] = {
1295449,
1295450,
},
["Sonnenwendtransport"] = {
1295458,
1296289,
},
["Galaktischer Umbruch"] = {
1295460,
1295468,
},
["[DNT] Where Do I Go"] = {
1295461,
},
["Galaktische Rückstände"] = {
1295465,
},
["Zum Brachland teleportieren"] = {
1295466,
1297706,
},
["Leerenbeschleuniger"] = {
1295475,
1295476,
1295477,
},
["[DNT] Fungus Spawn Aura - Anim"] = {
1295478,
},
["[DNT] Fungus Bloom Aura"] = {
1295479,
},
["[DNT] Wick Shutdown Ping"] = {
1295480,
},
["[DNT] Fungus Spawn Aura - Fungus"] = {
1295485,
},
["[DNT]Dark Prayer Fixate Cancel"] = {
1295486,
},
["Leerenkäfig"] = {
1295496,
1303942,
},
["Schlammüberzug"] = {
1295513,
},
["Kohlegrill für den Strand sammeln"] = {
1295514,
},
["Tikimarktbude für den Strand sammeln"] = {
1295516,
},
["Gepolsterten Strandstuhl sammeln"] = {
1295518,
},
["Hängelaterne für den Strand sammeln"] = {
1295520,
},
["Strohschirm für den Strand sammeln"] = {
1295522,
},
["Bemaltes Wellenreiterbrett für den Strand sammeln"] = {
1295524,
},
["Murloctikitotem für den Strand sammeln"] = {
1295526,
},
["Füllhorn der Amani"] = {
1295534,
1296432,
},
["[DNT] Void Corruption Aura"] = {
1295547,
},
["Vashniks blutiger Groll"] = {
1295553,
},
["Herzschild testen"] = {
1295557,
},
["Set Safe Loc"] = {
1295562,
1303210,
},
["Verdorrte Wurzel ausgraben"] = {
1295573,
},
["Konzentration von Ula'tek"] = {
1295582,
},
["Gequältes Echo"] = {
1295585,
1295586,
1301407,
1301500,
},
["[DNT] No Take Candle! [OLD VERSION]"] = {
1295587,
},
["Düsenantrieb"] = {
1295593,
1295594,
},
["Leerenschnitzer"] = {
1295599,
},
["Hinderlicher Schlag"] = {
1295601,
},
["Nebelbombardement"] = {
1295602,
1295642,
1295645,
1295646,
1295648,
1295652,
},
["Schnallengürtel"] = {
1295604,
1295605,
1295607,
},
["Schlängelstoß"] = {
1295610,
1295619,
1295635,
},
["Labyrintherkundung aktiv"] = {
1295616,
},
["Sszoraks Wildheit"] = {
1295617,
1307356,
},
["Dämmerfall"] = {
1295618,
1295624,
1295627,
},
["Abgeschlossene Labyrinthkammern"] = {
1295620,
},
["Perle des Jubels"] = {
1295623,
},
["Wärme 2"] = {
1295625,
},
["Götze des heulenden Nexus"] = {
1295643,
},
["Krabbler der Aqir"] = {
1295644,
},
["Giftiges Mal"] = {
1295647,
},
["Stärkender Sturm"] = {
1295649,
},
["Anti-Fungus-Maske"] = {
1295660,
1295686,
},
["Lindernde Verzauberung"] = {
1295662,
},
["Flügelhäscher der Aqir"] = {
1295663,
},
["Dunkler Fangzahn"] = {
1295673,
},
["Zuckendes Gift"] = {
1295676,
1295679,
1295690,
1299185,
},
["Greifender Pfeil"] = {
1295677,
},
["[DNT] Pot Retaliate"] = {
1295680,
},
["Azta'recs Portal"] = {
1295693,
},
["Aggressiver Kopfstoß"] = {
1295699,
},
["Hochwirksames Gift"] = {
1295701,
},
["Azta'recs großer Auftritt"] = {
1295708,
},
["Informationen beschaffen"] = {
1295709,
1301248,
},
["Konsole hacken"] = {
1295712,
},
["5 Minuten Entzug"] = {
1295726,
},
["Kein Feigling"] = {
1295729,
},
["[DNT] Screen Effect - Legion"] = {
1295746,
},
["[DNT] Screen Effect - Scourge"] = {
1295747,
},
["Entropischer Schlag"] = {
1295748,
},
["Weite durchqueren"] = {
1295750,
1295751,
},
["[DNT] Screen Effect - Void"] = {
1295755,
},
["[DNT] Screen Effect - War"] = {
1295757,
},
["[DNT] Screen Effect - Old Gods"] = {
1295759,
},
["[DNT] Screen Effect - Stormy"] = {
1295765,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relics: Spawn"] = {
1295769,
},
["Abgrundpeitschen"] = {
1295773,
1295781,
1295785,
},
["[DNT] Screen Effect - Titans"] = {
1295774,
},
["Übernatürliches Gegengift"] = {
1295775,
1305846,
1305921,
},
["Sammlung des Loas"] = {
1295776,
1296433,
},
["Festmahl des Wissens"] = {
1295777,
1296434,
},
["Giftgewürzte Schnitzel"] = {
1295783,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relic B: Spawn"] = {
1295786,
},
["Schrecken erschaffen"] = {
1295788,
1295789,
},
["Seuchenwoge"] = {
1295796,
1295798,
1306875,
1312427,
},
["Ouroborisches Geschenk"] = {
1295803,
},
["Giftlanzeneinschlag"] = {
1295804,
},
["Speiende Flammen"] = {
1295806,
},
["Technologie transloziert"] = {
1295810,
},
["[DNT] Earthen Hammer Work"] = {
1295813,
},
["Pyrrhisches Ende"] = {
1295814,
},
["Blick in den Alptraum"] = {
1295822,
},
["Fraktion der Stürme"] = {
1295827,
},
["Experimentsphäre"] = {
1295828,
},
["Elastische Sprungfederranke"] = {
1295830,
},
["Vexhuls überfließende Drüse"] = {
1295832,
1295833,
1306785,
},
["[DNT] Desaturation"] = {
1295839,
1297634,
1303914,
1309620,
},
["[DNT] Vine Knockback"] = {
1295847,
1295849,
},
["[DNT] Vine Knockdown"] = {
1295850,
},
["Sprungfederranke loslassen"] = {
1295853,
},
["Zerfetzende Splitter"] = {
1295854,
1295858,
1310616,
},
["Sporenschlummer"] = {
1295855,
},
["Tikipavillon für den Strand sammeln"] = {
1295867,
},
["Sprungfederranke festhalten"] = {
1295871,
},
["Feuergrube für den Strand sammeln"] = {
1295878,
},
["Verdammnisgötze des Hexlords"] = {
1295884,
},
["Verdammnis des Hexlords"] = {
1295885,
1307470,
},
["Frostfeuersalve"] = {
1295886,
1295891,
1295893,
1295895,
1295935,
1295945,
1295948,
1295985,
},
["Ping Hungry Soldiers [DNT]"] = {
1295890,
},
["[DNT]Despawn time"] = {
1295894,
},
["Zauberschreiben des Magisters"] = {
1295896,
1303933,
1309638,
},
["Vielseitiges Ritual"] = {
1295898,
},
["Kritisches Ritual"] = {
1295899,
},
["Schnelles Ritual"] = {
1295900,
},
["Meisterhaftes Ritual"] = {
1295901,
},
["Projizierte Sternenkarte"] = {
1295915,
1300236,
1303893,
},
["Tokkas mehrfacher Zauberschutz"] = {
1295922,
1305149,
1305857,
},
["Prismatischer Blitz"] = {
1295923,
1295924,
1295939,
1295944,
1295946,
},
["Lindormis Leuchten"] = {
1295927,
1295986,
},
["[DNT] Lindormi's Glow - Disable"] = {
1295932,
1295959,
},
["Giftelementar"] = {
1295938,
},
["Prismatischer Blitz!"] = {
1295942,
},
["12.1 Delves - DevouringHost01 - V04 - T1: Missile"] = {
1295943,
},
["Elementarexplosion"] = {
1295952,
1309818,
},
["12.1 Delves - DevouringHost01 - V04 - Slime: Spawn"] = {
1295956,
},
["[DNT] Lindormi's Glow - Enable"] = {
1295957,
},
["Schneller spektraler Adler"] = {
1295958,
},
["[DNT] Pick Up Goober"] = {
1295982,
},
["Arkane Auflösung"] = {
1295988,
1295990,
1295994,
},
["Sterbt für mich"] = {
1295991,
1298270,
},
["Zum Leerensturm teleportieren"] = {
1295992,
1295993,
1297765,
1297766,
},
["Toxischer Befehl"] = {
1295996,
},
["12.0 - Housing - Jukebox - Play Song from Criteria"] = {
1295999,
1296038,
},
["Bestie befehligen"] = {
1296000,
},
["Sporengeschoss"] = {
1296007,
1296008,
},
["Capy-Barriere"] = {
1296032,
},
["Legenden von Azeroth\" abspielen"] = {
1296033,
1296060,
},
["Fluch der Aqir"] = {
1296034,
1296548,
1296549,
1296669,
1296903,
1296910,
1297366,
1312692,
},
["Jukebox ausschalten"] = {
1296044,
1296074,
},
["Verzauberte Induktion"] = {
1296045,
1296052,
},
["Temporäre Barriere"] = {
1296064,
},
["Fernzünder scharf machen"] = {
1296075,
},
["[DNT] Holy Hands"] = {
1296077,
1296078,
1302369,
},
["[DNT] Holy Arcane Hands"] = {
1296079,
},
["Die Brennende Legion\" abspielen"] = {
1296080,
1296081,
},
["Telemetrische Translokation"] = {
1296082,
},
["Salvenprotokoll"] = {
1296085,
1296086,
1296088,
},
["Beschädigter Leerenkern"] = {
1296087,
},
["Zorn des Lichkönigs\" abspielen"] = {
1296090,
1296091,
},
["Das Weltenbeben\" abspielen"] = {
1296096,
1296097,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Periodic"] = {
1296098,
},
["Das Herz Pandarias\" abspielen"] = {
1296100,
1296101,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Summon"] = {
1296102,
},
["Welten unter Belagerung\" abspielen"] = {
1296103,
1296104,
1296112,
},
["[DNT] Jump Back 4 yd From StringID"] = {
1296106,
},
["[DNT] Jump Back 4 yd To StringID"] = {
1296108,
},
["Engel\" abspielen"] = {
1296122,
1296123,
},
["Geist\" abspielen"] = {
1296125,
1296126,
},
["Fernzünder platzieren"] = {
1296127,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Intro Room Stair, Summon"] = {
1296131,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Intro Room Stair, Periodic"] = {
1296132,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: SE Stair, Summon"] = {
1296136,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: SE Stair, Periodic"] = {
1296137,
},
["Ping Underequipped Soldiers [DNT]"] = {
1296139,
},
["Anlegen des Amanispeers erzwingen"] = {
1296142,
},
["Battle-Ready Amani Name Override [DNT]"] = {
1296144,
},
["Illusion: Giftspirale"] = {
1296158,
},
["Gewitterwolke"] = {
1296168,
1296169,
},
["Zünder auslösen"] = {
1296194,
1297375,
},
["Umkehr"] = {
1296195,
},
["Toxische Wunden"] = {
1296203,
},
["Auserwählte Verwandlung"] = {
1296204,
},
["Stolz des Soldaten"] = {
1296209,
},
["Aas verssschlingen"] = {
1296216,
1298220,
1298221,
1298223,
1298226,
1307801,
1309522,
},
["[DNT]Physical Cone RP Impact"] = {
1296218,
},
["Fauliges Gebrüll"] = {
1296219,
},
["[DNT]Nature Cone RP Impact"] = {
1296224,
},
["Unerbittliche Eskalation"] = {
1296227,
1296228,
},
["Umbralsichtschutz"] = {
1296231,
},
["[DNT] Throw Umbral Attuning Shard"] = {
1296232,
},
["Datentransfer"] = {
1296233,
},
["[DNT] Kill Credit Unused"] = {
1296234,
},
["Explosive Überraschung"] = {
1296235,
1296245,
1296249,
1297625,
},
["Tastaturbelegung"] = {
1296236,
},
["Ausweichen und Timing"] = {
1296237,
},
["Verbrauchbare Gegenstände identifizieren"] = {
1296239,
},
["Gesundheit, Barriere und Heilung"] = {
1296240,
},
["Energie und Fokus"] = {
1296241,
},
["Gegnerische Verstärkung"] = {
1296242,
},
["Verteidigung und Schaden vermeiden"] = {
1296246,
},
["Schmetterschaufel"] = {
1296251,
1296252,
},
["Eier beschwören"] = {
1296281,
},
["[DNT] Tortollan Collectible Visual"] = {
1296287,
},
["In die Östlichen Königreiche teleportieren"] = {
1296288,
1297353,
},
["Feuerwandprotokoll der Hal'hadar beschwören"] = {
1296292,
},
["(DNT) Showdowns"] = {
1296293,
},
["Feuerwandprotokoll der Hal'hadar"] = {
1296294,
1296750,
1296755,
},
["Verpesteter Hieb"] = {
1296301,
1302723,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp: Summon, Right"] = {
1296302,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Long Ramp, Periodic"] = {
1296303,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp: Summon, Left"] = {
1296304,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Left: Periodic"] = {
1296305,
},
["Ätzende Klauen"] = {
1296310,
1297062,
1305891,
1305998,
},
["Schattenbundmärchenbuch"] = {
1296315,
},
["Sichelklinge"] = {
1296318,
1296366,
1296388,
},
["Heilender Pylon"] = {
1296319,
1297058,
},
["Häutungsgift"] = {
1296335,
1296342,
1296343,
},
["Befallener Ausbruch"] = {
1296352,
1296355,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Summon, Right"] = {
1296357,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Periodic"] = {
1296358,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Summon, Left"] = {
1296360,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Top, Summon"] = {
1296367,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Top, Periodic"] = {
1296368,
},
["Auf die Evakuierung vorbereiten"] = {
1296369,
1296384,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Middle, Summon"] = {
1296370,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Middle, Periodic"] = {
1296371,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Bottom, Summon"] = {
1296382,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Bottom, Periodic"] = {
1296383,
},
["Ausbrechende Hülle"] = {
1296391,
},
["Hervorschießender Speer"] = {
1296395,
1296411,
1296414,
1296417,
},
["12.0.7 Showdowns - Naigtal - Mushroom - Unlock - Kill Credit - Naigtal Spore"] = {
1296397,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - level 1"] = {
1296399,
},
["Brennender Schlaghagel"] = {
1296400,
1296401,
},
["[DNT]Cancel Cast Down Targeting Aura"] = {
1296406,
},
["Schutz der Leere"] = {
1296408,
},
["Häutungsschleim"] = {
1296413,
1296415,
1296440,
1299149,
},
["Kugelfischplatte"] = {
1296418,
},
["Süßsaure Spieße"] = {
1296419,
},
["Aufgelöste Seele"] = {
1296420,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - Grapple - level 1 (and 2)"] = {
1296421,
},
["Ersatzgiftspritzer"] = {
1296429,
},
["Kith'ix' Zerstörung"] = {
1296435,
1296437,
1296438,
},
["Hexhaufen"] = {
1296441,
1296444,
},
["[DNT] Observation"] = {
1296442,
},
["Quasischweinefleisch"] = {
1296449,
},
["Pflanzenprotein"] = {
1296450,
},
["Rätselhafter Pilz"] = {
1296454,
1296457,
1296517,
},
["Ruhelose Fixierung"] = {
1296458,
1296459,
},
["Astalors Pein"] = {
1296460,
1296463,
1296470,
1308082,
},
["[DNT] Kill Credit: Hatch Single Egg"] = {
1296464,
},
["[DNT] Ritual Pole Destroyed"] = {
1296465,
},
["Klumpen neutralisierten Gifts"] = {
1296471,
1296472,
},
["Astalors Mal"] = {
1296474,
},
["Mysteriöse Geschwindigkeit"] = {
1296480,
},
["Mysteriöse Präzision"] = {
1296485,
},
["Mysteriöses Toxin"] = {
1296486,
},
["Mysteriöse Starre"] = {
1296487,
},
["Auferstandene Hülle"] = {
1296490,
},
["Seelenraubermächtigung"] = {
1296492,
1296552,
1296570,
1296587,
},
["Werkbank des Amanischmiedemeisters"] = {
1296495,
},
["Dekorativer Speer des Amanischmiedemeisters"] = {
1296496,
},
["Ständer des Amanischmiedemeisters"] = {
1296497,
},
["Raffinierte Hexmaske"] = {
1296498,
},
["Zornige Tikimaske"] = {
1296499,
},
["Verzauberter Leerenbrunnenfisch"] = {
1296500,
},
["Gewundener Amaniwurfhaken"] = {
1296501,
},
["Buddelschiff der Prachtmeers"] = {
1296502,
},
["Ätherlichtfeldlampe"] = {
1296503,
},
["Wildes Katzenschmuckstück"] = {
1296504,
},
["Wandbild \"Verfluchter Blick von Ula'tek\""] = {
1296505,
},
["Gemeißelte Schrifttafel der Amani"] = {
1296506,
},
["Flaches Schlangenhautverdeck"] = {
1296509,
},
["Gespannter Schlangenhautständer"] = {
1296510,
},
["Präparierter Moby"] = {
1296511,
},
["Deckenrolle der Zwielichtklinge"] = {
1296512,
},
["Tortollanischer Schulterbeutel"] = {
1296514,
},
["Lichtschleiertuch"] = {
1296516,
},
["Grollender Zauberschutz"] = {
1296518,
1296519,
},
["Gefrorenes Zermalmen"] = {
1296520,
},
["Behausungsdistrikt"] = {
1296528,
1319119,
1319120,
},
["Nexusportal"] = {
1296530,
},
["Garni-Blaster 6000 sammeln"] = {
1296531,
},
["Stürmische Gewässer"] = {
1296538,
1296540,
},
["Egg Clones Despawn"] = {
1296547,
},
["Seele loslösen"] = {
1296563,
},
["Warlock Affliction 12.1 Class Set 2pc"] = {
1296568,
},
["Warlock Affliction 12.1 Class Set 4pc"] = {
1296569,
},
["Warlock Destruction 12.1 Class Set 2pc"] = {
1296571,
},
["Warlock Destruction 12.1 Class Set 4pc"] = {
1296572,
},
["Warlock Demonology 12.1 Class Set 2pc"] = {
1296573,
},
["Warlock Demonology 12.1 Class Set 4pc"] = {
1296574,
},
["Priest Holy 12.1 Class Set 2pc"] = {
1296575,
},
["Priest Holy 12.1 Class Set 4pc"] = {
1296576,
},
["Priest Discipline 12.1 Class Set 2pc"] = {
1296577,
},
["Priest Discipline 12.1 Class Set 4pc"] = {
1296578,
},
["Priest Shadow 12.1 Class Set 2pc"] = {
1296579,
},
["Priest Shadow 12.1 Class Set 4pc"] = {
1296580,
},
["Mage Arcane 12.1 Class Set 2pc"] = {
1296581,
},
["Mage Arcane 12.1 Class Set 4pc"] = {
1296582,
},
["Mage Fire 12.1 Class Set 2pc"] = {
1296583,
},
["Mage Fire 12.1 Class Set 4pc"] = {
1296584,
},
["Mage Frost 12.1 Class Set 2pc"] = {
1296585,
},
["Mage Frost 12.1 Class Set 4pc"] = {
1296586,
},
["Rogue Outlaw 12.1 Class Set 2pc"] = {
1296588,
},
["Rogue Outlaw 12.1 Class Set 4pc"] = {
1296589,
},
["Rogue Assassination 12.1 Class Set 2pc"] = {
1296590,
},
["Rogue Assassination 12.1 Class Set 4pc"] = {
1296591,
},
["Rogue Subtlety 12.1 Class Set 2pc"] = {
1296592,
},
["Rogue Subtlety 12.1 Class Set 4pc"] = {
1296593,
},
["Stillewelle"] = {
1296594,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Random Missile"] = {
1296595,
},
["[DNT] Scenario Setup"] = {
1296600,
1297089,
},
["Druid Balance 12.1 Class Set 2pc"] = {
1296603,
},
["Druid Balance 12.1 Class Set 4pc"] = {
1296604,
},
["Druid Feral 12.1 Class Set 2pc"] = {
1296605,
},
["Druid Feral 12.1 Class Set 4pc"] = {
1296606,
},
["Druid Guardian 12.1 Class Set 2pc"] = {
1296607,
},
["Druid Guardian 12.1 Class Set 4pc"] = {
1296608,
},
["Druid Restoration 12.1 Class Set 2pc"] = {
1296609,
},
["Druid Restoration 12.1 Class Set 4pc"] = {
1296610,
},
["Demon Hunter Havoc 12.1 Class Set 2pc"] = {
1296611,
},
["Demon Hunter Havoc 12.1 Class Set 4pc"] = {
1296612,
},
["Demon Hunter Vengeance 12.1 Class Set 2pc"] = {
1296613,
},
["Demon Hunter Vengeance 12.1 Class Set 4pc"] = {
1296614,
},
["Demon Hunter Devourer 12.1 Class Set 2pc"] = {
1296615,
},
["Demon Hunter Devourer 12.1 Class Set 4pc"] = {
1296616,
},
["Monk Brewmaster 12.1 Class Set 2pc"] = {
1296617,
},
["Monk Brewmaster 12.1 Class Set 4pc"] = {
1296618,
},
["Monk Mistweaver 12.1 Class Set 2pc"] = {
1296619,
},
["Monk Mistweaver 12.1 Class Set 4pc"] = {
1296620,
},
["Monk Windwalker 12.1 Class Set 2pc"] = {
1296621,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile, Random"] = {
1296623,
},
["Ungebrochener Rhythmus"] = {
1296624,
1297033,
},
["Shaman Elemental 12.1 Class Set 2pc"] = {
1296625,
},
["Shaman Elemental 12.1 Class Set 4pc"] = {
1296626,
},
["Shaman Enhancement 12.1 Class Set 2pc"] = {
1296627,
},
["Shaman Enhancement 12.1 Class Set 4pc"] = {
1296628,
},
["Shaman Restoration 12.1 Class Set 2pc"] = {
1296629,
},
["Shaman Restoration 12.1 Class Set 4pc"] = {
1296630,
},
["Hunter Beast Mastery 12.1 Class Set 2pc"] = {
1296631,
},
["Hunter Beast Mastery 12.1 Class Set 4pc"] = {
1296632,
},
["Hunter Marksmanship 12.1 Class Set 2pc"] = {
1296633,
},
["Hunter Marksmanship 12.1 Class Set 4pc"] = {
1296634,
},
["Jägerklassenset, Überleben, 12.1, 4 Teile"] = {
1296635,
},
["Hunter Survival 12.1 Class Set 4pc"] = {
1296636,
},
["Evoker Augmentation 12.1 Class Set 2pc"] = {
1296637,
},
["Evoker Augmentation 12.1 Class Set 4pc"] = {
1296638,
},
["Evoker Devastation 12.1 Class Set 2pc"] = {
1296639,
},
["Evoker Devastation 12.1 Class Set 4pc"] = {
1296640,
},
["Evoker Preservation 12.1 Class Set 2pc"] = {
1296641,
},
["Evoker Preservation 12.1 Class Set 4pc"] = {
1296642,
},
["Warrior Arms 12.1 Class Set 2pc"] = {
1296643,
},
["Warrior Arms 12.1 Class Set 4pc"] = {
1296644,
},
["Warrior Fury 12.1 Class Set 2pc"] = {
1296645,
},
["Warrior Fury 12.1 Class Set 4pc"] = {
1296646,
},
["Warrior Protection 12.1 Class Set 2pc"] = {
1296647,
},
["Warrior Protection 12.1 Class Set 4pc"] = {
1296648,
},
["Death Knight Blood 12.1 Class Set 2pc"] = {
1296650,
},
["Death Knight Blood 12.1 Class Set 4pc"] = {
1296651,
},
["Death Knight Frost 12.1 Class Set 2pc"] = {
1296652,
},
["Death Knight Frost 12.1 Class Set 4pc"] = {
1296653,
},
["Death Knight Unholy 12.1 Class Set 2pc"] = {
1296654,
1297063,
1297087,
},
["Death Knight Unholy 12.1 Class Set 4pc"] = {
1296655,
},
["Paladin Holy 12.1 Class Set 2pc"] = {
1296656,
},
["Paladin Holy 12.1 Class Set 4pc"] = {
1296657,
},
["Paladin Protection 12.1 Class Set 2pc"] = {
1296658,
},
["Paladin Protection 12.1 Class Set 4pc"] = {
1296659,
},
["Paladin Retribution 12.1 Class Set 2pc"] = {
1296660,
},
["Paladin Retribution 12.1 Class Set 4pc"] = {
1296661,
},
["[DNT] Add Gold"] = {
1296668,
1296685,
1296703,
1296707,
1296711,
1296712,
1296725,
},
["Bösartiger Lichtblüteneber"] = {
1296670,
1296672,
},
["Bollwerk des Kapitäns"] = {
1296671,
},
["[DNT] Stage 01 Summoner"] = {
1296678,
},
["Arkanen Schröpfer beschwören"] = {
1296679,
},
["12.1 Delves - Fungarians03 - V04 - Burrow: Periodic + Spell Visual"] = {
1296681,
},
["12.1 Delves - Fungarians03 - V04 - Burrow: Missile"] = {
1296684,
},
["12.1 Delves - Fungarians03 - V04 - Burrow: Summon"] = {
1296686,
},
["[DNT] Stage 01 Summoner - 2a. Summon Melee"] = {
1296690,
},
["[DNT] Stage 01 Summoner - 2b. Summon Ranged"] = {
1296691,
},
["[DNT] Crowd"] = {
1296698,
},
["[DNT] Coin Visual"] = {
1296709,
},
["Glaube an Ula'tek"] = {
1296714,
},
["Reiter der herbstlichen Hexenkerze"] = {
1296724,
},
["Blutige Fallen"] = {
1296727,
},
["Himmelblauer Todeswandler"] = {
1296731,
},
["Geschärfter Lichtholzschlitzer"] = {
1296732,
},
["Amethystfarbener Mechanzug"] = {
1296734,
},
["Sengendes Lichtholz"] = {
1296735,
},
["Macht negieren"] = {
1296743,
1296745,
},
["Zählt runter!"] = {
1296744,
},
["[DNT] Stage 01 Summoner - 3. Override Name & Item Drop"] = {
1296746,
},
["Blaujetonschredderpanzer"] = {
1296756,
},
["[DNT] Max Player Level"] = {
1296757,
},
["Profitgrüner Schredderpanzer"] = {
1296758,
},
["Hochrentierlicher Schredderpanzer"] = {
1296759,
},
["Spekulativer Schredderpanzer"] = {
1296760,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Target Found, Missile"] = {
1296862,
},
["12.1 Delves - Fungarians03 - V04 - Atlar: Targeting, Player"] = {
1296863,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Area Trigger, Periodic > Targeting > Missile"] = {
1296864,
},
["[DNT] Collectible Get Missile"] = {
1296865,
},
["Machtwoge"] = {
1296871,
},
["Polierter Lichtholzkanalisierer"] = {
1296874,
},
["Sengender Lichtschlag"] = {
1296876,
1296979,
},
["Unstetes Protogift"] = {
1296878,
1296880,
1296882,
1297011,
},
["Rausch der Fänge"] = {
1296884,
},
["Astrale Schemen"] = {
1296889,
1296891,
},
["[DNT] Tortollan Trinket Found Text"] = {
1296894,
},
["[DNT] Cosmetic Gear"] = {
1296904,
1296907,
},
["Sturmstöße"] = {
1296912,
},
["Aufloderndes Schlitzen"] = {
1296921,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Player Enters Trigger"] = {
1296922,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Player Leaves Trigger"] = {
1296923,
},
["Kumulative Macht"] = {
1296930,
},
["Zorn der Toten"] = {
1296934,
},
["Wettersteuerung von Sturmsang"] = {
1296939,
},
["Bewölkt"] = {
1296941,
},
["Strahlender Pfeil"] = {
1296960,
1300187,
},
["Protogifteruption"] = {
1296962,
1297052,
},
["Umbralriss"] = {
1296963,
},
["Auge"] = {
1296968,
},
["Mor'zahis Befehl"] = {
1296975,
1297022,
1297024,
},
["Protogift"] = {
1296977,
1296978,
1299021,
1299030,
},
["[DNT]Cloud cosmetic"] = {
1296983,
},
["[DNT]Cloud lightning"] = {
1296984,
1296993,
1297007,
},
["Reiter der moosigen Hexenkerze"] = {
1296985,
},
["Reiter der mondbeschienenen Hexenkerze"] = {
1296986,
},
["Reiter der scharlachroten Hexenkerze"] = {
1296987,
},
["Reiter der errötenden Hexenkerze"] = {
1296988,
},
["Reiter der karminroten Hexenkerze"] = {
1296989,
},
["Gekrümmte Aegis"] = {
1296997,
},
["[DNT] In-Phase Ch1 Q03"] = {
1296999,
},
["Krümmender Stoß"] = {
1297016,
},
["Unterversorgt!"] = {
1297020,
},
["Eruption von gereinigtem Gift"] = {
1297021,
1297215,
},
["Translokator anwenden"] = {
1297023,
},
["Zauberimmunität"] = {
1297027,
},
["Hunger!"] = {
1297032,
},
["Light - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1297039,
},
["[DNT] End Cutscene - Update Zone Auras and Phase Shift"] = {
1297040,
},
["Lichtschleierhandsignal"] = {
1297041,
},
["Brennende Schattenfackel"] = {
1297043,
},
["Brennende Schemenfackel"] = {
1297044,
},
["Heilender Dampf"] = {
1297050,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Spell Visual, Hovering Orb"] = {
1297057,
},
["Blinzelnova bannen"] = {
1297059,
},
["Seelenwinderwandleuchte sammeln"] = {
1297066,
},
["Kessel von Ula'tek sammeln"] = {
1297069,
},
["[DNT]Arena Trigger Visual"] = {
1297072,
},
["Korrosiver Windling"] = {
1297094,
},
["Flüchtiger Giftzahn"] = {
1297098,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile Impact"] = {
1297113,
},
["Amaniseelen"] = {
1297114,
1297119,
},
["[DNT] Toxic Snare Heartbeat"] = {
1297146,
},
["[DNT] Pack Ambush Heartbeat"] = {
1297148,
},
["[DNT] Corpse Snake Summon"] = {
1297150,
},
["[DNT] Collectible Get RW 001"] = {
1297151,
},
["[DNT] Collectible Get RW 002"] = {
1297152,
},
["[DNT] Collectible Get RW 003"] = {
1297153,
},
["[DNT] Collectible Get RW 004"] = {
1297154,
},
["[DNT] Collectible Get RW 005"] = {
1297155,
},
["[DNT] Collectible Get RW 006"] = {
1297156,
},
["[DNT] Collectible Get RW 007"] = {
1297157,
},
["[DNT] Collectible Get RW 008"] = {
1297158,
},
["[DNT] Collectible Get RW 009"] = {
1297159,
},
["[DNT] Collectible Get RW 010"] = {
1297160,
},
["[DNT] Collectible Get RW 011"] = {
1297161,
},
["[DNT] Collectible Get RW 012"] = {
1297162,
},
["[DNT] Collectible Get RW 013"] = {
1297163,
},
["[DNT] Collectible Get RW 014"] = {
1297164,
},
["[DNT] Collectible Get RW 015"] = {
1297165,
},
["[DNT] Collectible Get RW 016"] = {
1297166,
},
["[DNT] Collectible Get RW 017"] = {
1297167,
},
["[DNT] Collectible Get RW 018"] = {
1297168,
},
["[DNT] Collectible Get RW 019"] = {
1297169,
},
["[DNT] Collectible Get RW 020"] = {
1297170,
},
["[DNT] Collectible Get RW 021"] = {
1297171,
},
["[DNT] Collectible Get RW 022"] = {
1297172,
},
["[DNT] Collectible Get RW 023"] = {
1297173,
},
["[DNT] Collectible Get RW 024"] = {
1297174,
},
["[DNT] Collectible Get RW 025"] = {
1297175,
},
["[DNT] Collectible Get RW 026"] = {
1297176,
},
["[DNT] Collectible Get RW 027"] = {
1297177,
},
["[DNT] Collectible Get RW 028"] = {
1297178,
},
["[DNT] Collectible Get RW 029"] = {
1297179,
},
["[DNT] Collectible Get RW 030"] = {
1297180,
},
["[DNT] Collectible Get RW 031"] = {
1297181,
},
["[DNT] Collectible Get RW 032"] = {
1297182,
},
["[DNT] Collectible Get RW 033"] = {
1297183,
},
["[DNT] Collectible Get RW 034"] = {
1297184,
},
["[DNT] Collectible Get RW 035"] = {
1297185,
},
["[DNT] Collectible Get RW 036"] = {
1297186,
},
["[DNT] Collectible Get RW 037"] = {
1297187,
},
["[DNT] Collectible Get RW 038"] = {
1297188,
},
["[DNT] Collectible Get RW 039"] = {
1297190,
},
["[DNT] Collectible Get RW 040"] = {
1297191,
},
["[DNT] Collectible Get RW 041"] = {
1297192,
},
["[DNT] Collectible Get RW 042"] = {
1297193,
},
["[DNT] Collectible Get RW 043"] = {
1297194,
},
["[DNT] Collectible Get RW 044"] = {
1297195,
},
["[DNT] Collectible Get RW 045"] = {
1297196,
},
["[DNT] Collectible Get RW 046"] = {
1297197,
},
["[DNT] Collectible Get RW 047"] = {
1297198,
},
["[DNT] Collectible Get RW 048"] = {
1297199,
},
["[DNT] Collectible Get RW 049"] = {
1297200,
},
["[DNT] Collectible Get RW 050"] = {
1297201,
},
["[DNT] Collectible Get RW 051"] = {
1297202,
},
["[DNT] Collectible Get RW 052"] = {
1297203,
},
["[DNT] Collectible Get RW 053"] = {
1297204,
},
["[DNT] Collectible Get RW 054"] = {
1297205,
},
["[DNT] Collectible Get RW 055"] = {
1297206,
},
["[DNT] Collectible Get RW 056"] = {
1297207,
},
["[DNT] Collectible Get RW 057"] = {
1297208,
},
["[DNT] Collectible Get RW 058"] = {
1297209,
},
["[DNT] Collectible Get RW 059"] = {
1297210,
},
["[DNT] Collectible Get RW 060"] = {
1297211,
},
["Cate Test Damage"] = {
1297214,
},
["Giftschlange - Violett"] = {
1297216,
},
["Ätzender Giftzahn"] = {
1297217,
},
["Blutroter Giftzahn"] = {
1297220,
},
["Giftschlange - Weiß"] = {
1297223,
},
["Goldhaltiger Giftzahn"] = {
1297224,
},
["Kriegstrommel"] = {
1297225,
},
["Cate Test Aura"] = {
1297229,
},
["[DNT] Collectible Get FP 001"] = {
1297230,
},
["[DNT] Collectible Get FP 002"] = {
1297231,
},
["[DNT] Collectible Get FP 003"] = {
1297232,
},
["[DNT] Collectible Get FP 004"] = {
1297233,
},
["[DNT] Collectible Get FP 005"] = {
1297234,
},
["[DNT] Collectible Get FP 006"] = {
1297235,
},
["[DNT] Collectible Get FP 007"] = {
1297236,
},
["[DNT] Collectible Get FP 008"] = {
1297237,
},
["[DNT] Collectible Get FP 009"] = {
1297238,
},
["[DNT] Collectible Get FP 010"] = {
1297239,
},
["[DNT] Collectible Get FP 011"] = {
1297240,
},
["[DNT] Collectible Get FP 012"] = {
1297241,
},
["[DNT] Collectible Get FP 013"] = {
1297242,
},
["[DNT] Collectible Get FP 014"] = {
1297243,
},
["[DNT] Collectible Get FP 015"] = {
1297244,
},
["[DNT] Collectible Get FP 016"] = {
1297245,
},
["[DNT] Collectible Get FP 017"] = {
1297246,
},
["[DNT] Collectible Get FP 018"] = {
1297247,
},
["[DNT] Collectible Get FP 019"] = {
1297248,
},
["[DNT] Collectible Get FP 020"] = {
1297249,
},
["[DNT] Collectible Get FP 021"] = {
1297250,
},
["[DNT] Collectible Get FP 022"] = {
1297251,
},
["[DNT] Collectible Get FP 023"] = {
1297252,
},
["[DNT] Collectible Get FP 024"] = {
1297253,
},
["[DNT] Collectible Get FP 025"] = {
1297254,
},
["[DNT] Collectible Get FP 026"] = {
1297255,
},
["[DNT] Collectible Get FP 027"] = {
1297256,
},
["[DNT] Collectible Get FP 028"] = {
1297257,
},
["[DNT] Collectible Get FP 029"] = {
1297258,
},
["[DNT] Collectible Get FP 030"] = {
1297259,
},
["[DNT] Collectible Get FP 031"] = {
1297260,
},
["[DNT] Collectible Get FP 032"] = {
1297261,
},
["[DNT] Collectible Get FP 033"] = {
1297262,
},
["[DNT] Collectible Get FP 034"] = {
1297263,
},
["[DNT] Collectible Get FP 035"] = {
1297264,
},
["[DNT] Collectible Get FP 036"] = {
1297265,
},
["[DNT] Collectible Get FP 037"] = {
1297266,
},
["[DNT] Collectible Get FP 038"] = {
1297267,
},
["[DNT] Collectible Get FP 039"] = {
1297269,
},
["[DNT] Collectible Get FP 040"] = {
1297270,
},
["[DNT] Collectible Get FP 041"] = {
1297271,
},
["[DNT] Collectible Get FP 042"] = {
1297272,
},
["[DNT] Collectible Get FP 043"] = {
1297273,
},
["[DNT] Collectible Get FP 044"] = {
1297274,
},
["[DNT] Collectible Get FP 045"] = {
1297275,
},
["[DNT] Collectible Get FP 046"] = {
1297276,
},
["[DNT] Collectible Get FP 047"] = {
1297277,
},
["[DNT] Collectible Get FP 048"] = {
1297278,
},
["[DNT] Collectible Get FP 049"] = {
1297279,
},
["[DNT] Collectible Get FP 050"] = {
1297280,
},
["[DNT] Collectible Get FP 051"] = {
1297281,
},
["[DNT] Collectible Get FP 052"] = {
1297282,
},
["[DNT] Collectible Get FP 053"] = {
1297283,
},
["[DNT] Collectible Get FP 054"] = {
1297284,
},
["[DNT] Collectible Get FP 055"] = {
1297285,
},
["[DNT] Collectible Get FP 056"] = {
1297286,
},
["[DNT] Collectible Get FP 057"] = {
1297287,
},
["[DNT] Collectible Get FP 058"] = {
1297288,
},
["[DNT] Collectible Get FP 059"] = {
1297289,
},
["[DNT] Collectible Get FP 060"] = {
1297290,
},
["[DNT] Corpse Snake Heartbeat"] = {
1297304,
},
["Ewiger Bund"] = {
1297317,
1297320,
1297326,
1303519,
1303523,
},
["Beutejagd: Qualen"] = {
1297318,
1311952,
},
["Gift von Ula'tek"] = {
1297336,
},
["Mystischer Ausbruch"] = {
1297344,
1297345,
1297346,
},
["[DNT] Kill Credit - Outpost"] = {
1297348,
},
["[DNT] Kill Credit - Fungal Processing"] = {
1297349,
},
["[DNT] Kill Credit - Fungal Forest"] = {
1297350,
},
["[DNT] Kill Credit - Transit Hub"] = {
1297351,
},
["Aushöhlen"] = {
1297360,
},
["Seelenfeger"] = {
1297373,
},
["[DNT] 12.0.7 Showdowns - Ch1 Q03 - Final - Kill Credit"] = {
1297383,
},
["Vielseitiges Auge"] = {
1297386,
},
["Kritisches Auge"] = {
1297387,
},
["Flüchtiges Auge"] = {
1297388,
},
["Meisterhaftes Auge"] = {
1297389,
},
["Apophischer Seelenbrecher"] = {
1297404,
},
["Urzeitlicher Himmelsfreund"] = {
1297405,
},
["Hexflammenhäscher"] = {
1297407,
},
["Zorn des Beutejägers"] = {
1297408,
},
["[DNT] Midsummer Fire"] = {
1297409,
},
["Zur Schlachtbank"] = {
1297414,
1298343,
1298344,
1299540,
1299592,
1301227,
},
["Frosticus Maximus"] = {
1297417,
},
["Silento"] = {
1297418,
},
["Flugroute folgen - Gründerspitze"] = {
1297419,
},
["Flugroute folgen - Klingenschluchtküste"] = {
1297420,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Summon OnSpawn"] = {
1297423,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Summon Worshippers"] = {
1297425,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Summon"] = {
1297426,
},
["Gequälter Fresser"] = {
1297427,
},
["Sleepy Time (DNT)"] = {
1297438,
},
["Arkane Reflektion"] = {
1297440,
},
["In Founders Point (DNT)"] = {
1297444,
1297452,
},
["Wieder zur Ruhe betten"] = {
1297446,
},
["Cosmetic - Reading Book (DNT)"] = {
1297447,
},
["Take Flight Path (DNT)"] = {
1297450,
},
["In Razorwind (DNT)"] = {
1297453,
},
["[DNT] Tortollan Collectible Visual - RW 001"] = {
1297456,
},
["[DNT] Tortollan Collectible Visual - RW 002"] = {
1297457,
},
["[DNT] Tortollan Collectible Visual - RW 003"] = {
1297458,
},
["[DNT] Tortollan Collectible Visual - RW 004"] = {
1297459,
},
["[DNT] Tortollan Collectible Visual - RW 005"] = {
1297460,
},
["[DNT] Tortollan Collectible Visual - RW 006"] = {
1297461,
},
["[DNT] Tortollan Collectible Visual - RW 007"] = {
1297462,
},
["[DNT] Tortollan Collectible Visual - RW 008"] = {
1297463,
},
["[DNT] Tortollan Collectible Visual - RW 009"] = {
1297464,
},
["[DNT] Tortollan Collectible Visual - RW 010"] = {
1297465,
},
["[DNT] Tortollan Collectible Visual - RW 011"] = {
1297466,
},
["[DNT] Tortollan Collectible Visual - RW 012"] = {
1297467,
},
["[DNT] Tortollan Collectible Visual - RW 013"] = {
1297468,
},
["[DNT] Tortollan Collectible Visual - RW 014"] = {
1297469,
},
["[DNT] Tortollan Collectible Visual - RW 015"] = {
1297470,
},
["[DNT] Tortollan Collectible Visual - RW 016"] = {
1297471,
},
["[DNT] Tortollan Collectible Visual - RW 017"] = {
1297472,
},
["[DNT] Tortollan Collectible Visual - RW 018"] = {
1297473,
},
["[DNT] Tortollan Collectible Visual - RW 019"] = {
1297474,
},
["[DNT] Tortollan Collectible Visual - RW 020"] = {
1297475,
},
["[DNT] Tortollan Collectible Visual - RW 021"] = {
1297476,
},
["[DNT] Tortollan Collectible Visual - RW 022"] = {
1297477,
},
["[DNT] Tortollan Collectible Visual - RW 023"] = {
1297478,
},
["[DNT] Tortollan Collectible Visual - RW 024"] = {
1297479,
},
["[DNT] Tortollan Collectible Visual - RW 025"] = {
1297480,
},
["[DNT] Tortollan Collectible Visual - RW 026"] = {
1297481,
},
["[DNT] Tortollan Collectible Visual - RW 027"] = {
1297482,
},
["[DNT] Tortollan Collectible Visual - RW 028"] = {
1297483,
},
["[DNT] Tortollan Collectible Visual - RW 029"] = {
1297484,
},
["[DNT] Tortollan Collectible Visual - RW 030"] = {
1297485,
},
["[DNT] Tortollan Collectible Visual - RW 031"] = {
1297486,
},
["[DNT] Tortollan Collectible Visual - RW 032"] = {
1297487,
},
["[DNT] Tortollan Collectible Visual - RW 033"] = {
1297488,
},
["[DNT] Tortollan Collectible Visual - RW 034"] = {
1297489,
},
["[DNT] Tortollan Collectible Visual - RW 035"] = {
1297490,
},
["[DNT] Tortollan Collectible Visual - RW 036"] = {
1297491,
},
["[DNT] Tortollan Collectible Visual - RW 037"] = {
1297492,
},
["[DNT] Tortollan Collectible Visual - RW 038"] = {
1297493,
},
["[DNT] Tortollan Collectible Visual - RW 039"] = {
1297494,
},
["[DNT] Tortollan Collectible Visual - RW 040"] = {
1297495,
},
["[DNT] Tortollan Collectible Visual - RW 041"] = {
1297496,
},
["[DNT] Tortollan Collectible Visual - RW 042"] = {
1297497,
},
["[DNT] Tortollan Collectible Visual - RW 043"] = {
1297498,
},
["[DNT] Tortollan Collectible Visual - RW 044"] = {
1297499,
},
["[DNT] Tortollan Collectible Visual - RW 045"] = {
1297500,
},
["[DNT] Tortollan Collectible Visual - RW 046"] = {
1297501,
},
["[DNT] Tortollan Collectible Visual - RW 047"] = {
1297502,
},
["[DNT] Tortollan Collectible Visual - RW 048"] = {
1297503,
},
["[DNT] Tortollan Collectible Visual - RW 049"] = {
1297504,
},
["[DNT] Tortollan Collectible Visual - RW 050"] = {
1297505,
},
["[DNT] Tortollan Collectible Visual - RW 051"] = {
1297506,
},
["[DNT] Tortollan Collectible Visual - RW 052"] = {
1297507,
},
["[DNT] Tortollan Collectible Visual - RW 053"] = {
1297508,
},
["[DNT] Tortollan Collectible Visual - RW 054"] = {
1297509,
},
["[DNT] Tortollan Collectible Visual - RW 055"] = {
1297510,
},
["[DNT] Tortollan Collectible Visual - RW 056"] = {
1297511,
},
["[DNT] Tortollan Collectible Visual - RW 057"] = {
1297512,
},
["[DNT] Tortollan Collectible Visual - RW 058"] = {
1297513,
},
["[DNT] Tortollan Collectible Visual - RW 059"] = {
1297514,
},
["[DNT] Tortollan Collectible Visual - RW 060"] = {
1297515,
},
["[DNT] Necro Beam"] = {
1297516,
},
["Sternenschutz"] = {
1297521,
},
["R0CKY"] = {
1297523,
1297585,
},
["[DNT] Tortollan Collectible Visual - FP 001"] = {
1297525,
},
["[DNT] Tortollan Collectible Visual - FP 002"] = {
1297526,
},
["[DNT] Tortollan Collectible Visual - FP 003"] = {
1297527,
},
["[DNT] Tortollan Collectible Visual - FP 004"] = {
1297528,
},
["[DNT] Tortollan Collectible Visual - FP 005"] = {
1297529,
},
["[DNT] Tortollan Collectible Visual - FP 006"] = {
1297530,
},
["[DNT] Tortollan Collectible Visual - FP 007"] = {
1297531,
},
["[DNT] Tortollan Collectible Visual - FP 008"] = {
1297532,
},
["[DNT] Tortollan Collectible Visual - FP 009"] = {
1297533,
},
["[DNT] Tortollan Collectible Visual - FP 010"] = {
1297534,
},
["[DNT] Tortollan Collectible Visual - FP 011"] = {
1297535,
},
["[DNT] Tortollan Collectible Visual - FP 012"] = {
1297536,
},
["[DNT] Tortollan Collectible Visual - FP 013"] = {
1297537,
},
["[DNT] Tortollan Collectible Visual - FP 014"] = {
1297538,
},
["[DNT] Tortollan Collectible Visual - FP 015"] = {
1297539,
},
["[DNT] Tortollan Collectible Visual - FP 016"] = {
1297540,
},
["[DNT] Tortollan Collectible Visual - FP 017"] = {
1297541,
},
["[DNT] Tortollan Collectible Visual - FP 018"] = {
1297542,
},
["[DNT] Tortollan Collectible Visual - FP 019"] = {
1297543,
},
["[DNT] Tortollan Collectible Visual - FP 020"] = {
1297544,
},
["[DNT] Tortollan Collectible Visual - FP 021"] = {
1297545,
},
["[DNT] Tortollan Collectible Visual - FP 022"] = {
1297546,
},
["[DNT] Tortollan Collectible Visual - FP 023"] = {
1297547,
},
["[DNT] Tortollan Collectible Visual - FP 024"] = {
1297548,
},
["[DNT] Tortollan Collectible Visual - FP 025"] = {
1297549,
},
["[DNT] Tortollan Collectible Visual - FP 026"] = {
1297550,
},
["[DNT] Tortollan Collectible Visual - FP 027"] = {
1297551,
},
["[DNT] Tortollan Collectible Visual - FP 028"] = {
1297552,
},
["[DNT] Tortollan Collectible Visual - FP 029"] = {
1297553,
},
["[DNT] Tortollan Collectible Visual - FP 030"] = {
1297554,
},
["[DNT] Tortollan Collectible Visual - FP 031"] = {
1297555,
},
["[DNT] Tortollan Collectible Visual - FP 032"] = {
1297556,
},
["[DNT] Tortollan Collectible Visual - FP 033"] = {
1297557,
},
["[DNT] Tortollan Collectible Visual - FP 034"] = {
1297558,
},
["[DNT] Tortollan Collectible Visual - FP 035"] = {
1297559,
},
["[DNT] Tortollan Collectible Visual - FP 036"] = {
1297560,
},
["[DNT] Tortollan Collectible Visual - FP 037"] = {
1297561,
},
["[DNT] Tortollan Collectible Visual - FP 038"] = {
1297562,
},
["[DNT] Tortollan Collectible Visual - FP 039"] = {
1297563,
},
["[DNT] Tortollan Collectible Visual - FP 040"] = {
1297564,
},
["[DNT] Tortollan Collectible Visual - FP 041"] = {
1297565,
},
["[DNT] Tortollan Collectible Visual - FP 042"] = {
1297566,
},
["[DNT] Tortollan Collectible Visual - FP 043"] = {
1297567,
},
["[DNT] Tortollan Collectible Visual - FP 044"] = {
1297568,
},
["[DNT] Tortollan Collectible Visual - FP 045"] = {
1297569,
},
["[DNT] Tortollan Collectible Visual - FP 046"] = {
1297570,
},
["[DNT] Tortollan Collectible Visual - FP 047"] = {
1297571,
},
["[DNT] Tortollan Collectible Visual - FP 048"] = {
1297572,
},
["[DNT] Tortollan Collectible Visual - FP 049"] = {
1297573,
},
["[DNT] Tortollan Collectible Visual - FP 050"] = {
1297574,
},
["[DNT] Tortollan Collectible Visual - FP 051"] = {
1297575,
},
["[DNT] Tortollan Collectible Visual - FP 052"] = {
1297576,
},
["[DNT] Tortollan Collectible Visual - FP 053"] = {
1297577,
},
["[DNT] Tortollan Collectible Visual - FP 054"] = {
1297578,
},
["[DNT] Tortollan Collectible Visual - FP 055"] = {
1297579,
},
["[DNT] Tortollan Collectible Visual - FP 056"] = {
1297580,
},
["[DNT] Tortollan Collectible Visual - FP 057"] = {
1297581,
},
["[DNT] Tortollan Collectible Visual - FP 058"] = {
1297582,
},
["[DNT] Tortollan Collectible Visual - FP 059"] = {
1297583,
},
["[DNT] Tortollan Collectible Visual - FP 060"] = {
1297584,
},
["[DNT] Cosmetic Poison Aura"] = {
1297590,
1309629,
},
["Mit Leere erfüllen"] = {
1297591,
},
["[DNT] Spell Override - Infuse with Void"] = {
1297592,
},
["[DNT] Cancel Override - Infuse With Void (JTL)"] = {
1297593,
},
["[DNT] Dummy Cast"] = {
1297595,
},
["Wasserklatscher"] = {
1297602,
},
["Schrein des Überflusses"] = {
1297609,
1297610,
},
["Verzögerter Untergang"] = {
1297618,
},
["Todesschuss"] = {
1297621,
},
["Geschwärzter Seelenedelstein"] = {
1297635,
},
["DU5TY"] = {
1297638,
1297641,
1297642,
},
["[DNT] Climb Ladder override"] = {
1297640,
},
["Leiterbewandert"] = {
1297643,
},
["Vereinte Verteidigung"] = {
1297644,
1297645,
1297646,
1300175,
},
["SCHL31M"] = {
1297647,
},
["Flammen ausbreiten"] = {
1297650,
1314061,
},
["Ritual der Hash'ey"] = {
1297651,
1297652,
1297654,
},
["Jan'alais Ritual"] = {
1297655,
},
["Dummy Visual Spell"] = {
1297658,
},
["[DNT] Brain Channel - Channel Directed Anim - 2 sec"] = {
1297661,
},
["[DNT] Splashy Splashy"] = {
1297662,
},
["Halazzis Ritual"] = {
1297663,
},
["Akil'zons Ritual"] = {
1297664,
},
["Nalorakks Ritual"] = {
1297665,
},
["[DNT]Mirror Image Despawn Visual - ML"] = {
1297668,
},
["Strafender Schwinger"] = {
1297675,
1297677,
},
["Strafende Macht"] = {
1297676,
},
["Schillernder Amaniperidot"] = {
1297679,
},
["Durchdringender Amanilapis"] = {
1297680,
},
["Lodernder Amanigranat"] = {
1297681,
},
["[DNT]Cosmetic Fel Explosion"] = {
1297687,
1297688,
},
["Heilender Hauch"] = {
1297696,
},
["Verdorbene Erde"] = {
1297700,
1297701,
},
["Prismawächter des Beutejägers"] = {
1297702,
},
["Rissbrecher des Beutejägers"] = {
1297704,
},
["Virulenz"] = {
1297707,
1299899,
1300089,
1312189,
},
["Miasmajuwelenbinder"] = {
1297709,
1309820,
},
["[DNT] Entry - Player Choice, Abundant Run x2 Cover"] = {
1297717,
},
["[DNT] Entry - Player Choice, Abundant Run x4 Cover"] = {
1297718,
},
["[DNT] Entry - Player Choice, Abundant Run x8 Cover"] = {
1297719,
},
["Verhüllende Schatten"] = {
1297724,
1298968,
},
["Verstärktes Schicksal"] = {
1297728,
},
["[DNT] Vibes Control"] = {
1297736,
},
["Arkane Abbilder"] = {
1297741,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Surface Aura"] = {
1297747,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, D"] = {
1297750,
},
["Gieriges Herz von Ula'tek"] = {
1297760,
1297761,
},
["Bestialischer Berserker"] = {
1297763,
},
["Totem der Welle der Heilung"] = {
1297764,
},
["[DNT] Abundance - Area Trigger"] = {
1297768,
},
["Überfluss – Geschoss"] = {
1297770,
},
["[DNT] Abundance - Area Trigger Visual"] = {
1297771,
},
["Seelenwächter wecken"] = {
1297772,
},
["Plötzlicher Riss"] = {
1297779,
1297780,
1297781,
},
["GLORREICHER ÜBERFLUSS!"] = {
1297788,
1299207,
},
["Resonanz der Seelenwinder"] = {
1297789,
1297949,
1297950,
1298033,
1298061,
1298062,
1298063,
},
["Kraftvolles Zerschmettern"] = {
1297797,
1297861,
1310033,
1318176,
},
["[DNT] Tortollan Umbrella"] = {
1297798,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile"] = {
1297799,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Spell Override unlock quest"] = {
1297801,
},
["Wissen ergreifen"] = {
1297804,
},
["[DNT]Shield Visual"] = {
1297805,
},
["Lebender Herzbann-Kessel"] = {
1297808,
},
["Dunduns seltsame Form"] = {
1297815,
1297821,
},
["Begleiterschutzimmunität"] = {
1297826,
1297827,
1297830,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, C"] = {
1297834,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, B"] = {
1297835,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, A"] = {
1297838,
},
["Eizerstörung"] = {
1297850,
},
["Lichtschleierhakenschuss"] = {
1297853,
1302777,
},
["[DNT] Interact Blocker"] = {
1297855,
},
["Sporenauftrieb beenden"] = {
1297857,
},
["Kann Sporenauftrieb beenden"] = {
1297858,
},
["Leerenverseucht"] = {
1297862,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman: Summon at Point"] = {
1297865,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman: Periodic > Summon at Point"] = {
1297866,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Missile"] = {
1297874,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman: Approach Ping"] = {
1297879,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Area Trigger"] = {
1297882,
},
["Großzügiger Überfluss"] = {
1297887,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 04 - Reward Rank 4 - Decor"] = {
1297894,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 06 - Reward Rank 6 - Decor"] = {
1297895,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 08 - Reward Rank 8 - Decor"] = {
1297896,
},
["Brunnen der giftigen Wut"] = {
1297908,
1297911,
},
["Tödliche Blutung"] = {
1297918,
},
["[DNT] Beach ball visual"] = {
1297927,
},
["Appetitlich"] = {
1297936,
},
["Glänzende Landung"] = {
1297955,
},
["[DNT] Beach ball charge"] = {
1297957,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Summon"] = {
1297961,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Missile"] = {
1297962,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Periodic > Missile > Summon"] = {
1297963,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Area Trigger"] = {
1297964,
},
["[DNT] Step 01 Completed Results"] = {
1297973,
},
["[DNT] Remove Immunity"] = {
1297975,
1297976,
1297979,
1297980,
1297981,
1298071,
1298072,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Summon"] = {
1297982,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Missile"] = {
1297983,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Periodic > Missile > Summon"] = {
1297984,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Area Trigger"] = {
1297985,
},
["Cover Spell [DNT]"] = {
1297991,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Summon"] = {
1297995,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Missile"] = {
1297996,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Periodic > Missile > Summon"] = {
1297997,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Area Trigger"] = {
1297998,
},
["Aufplatzendes Krötengift"] = {
1298001,
1305904,
1305906,
1306740,
},
["Play Conversation then launch scenario [DNT]"] = {
1298002,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Summon"] = {
1298003,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Missile"] = {
1298004,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Periodic > Missile > Summon"] = {
1298005,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Area Trigger"] = {
1298006,
},
["Frostherzgift"] = {
1298011,
1298137,
1305912,
1305914,
},
["Brennenden Kiefernzapfen aus Zul'Aman sammeln"] = {
1298012,
},
["Sumpfpalmenspross aus Zul'Aman sammeln"] = {
1298014,
},
["Kriechende Schuppentierwurzel aus Zul'Aman sammeln"] = {
1298016,
},
["Zatha'tek, Odem der Verderbnis"] = {
1298023,
},
["Umsorgtes Gelege von Bruteiern sammeln"] = {
1298034,
},
["Umsorgtes Bruteigelege sammeln"] = {
1298036,
},
["Umsorgte Bruteier sammeln"] = {
1298038,
},
["Ruhendes Gelege von Bruteiern sammeln"] = {
1298040,
},
["Ruhendes Brutei sammeln"] = {
1298042,
},
["Ruhendes Bruteigelege sammeln"] = {
1298048,
},
["Phantomsporengift"] = {
1298052,
1298149,
1305920,
1305924,
},
["Tiefenbot 8002 rufen"] = {
1298053,
1298054,
},
["12.1 Delves - DevouringHost01 - V04 - Boss: Area Trigger"] = {
1298058,
},
["[DNT]Drum Left Playing"] = {
1298065,
},
["[DNT]Drum Right Playing"] = {
1298066,
},
["Conversation launch [DNT]"] = {
1298075,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Target Acquired"] = {
1298078,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile Targeting Aura"] = {
1298084,
},
["Jan'thrazet, der Seelenfang"] = {
1298085,
1305366,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Missile Targeting Aura"] = {
1298086,
},
["Barrikadenholz der Amani tragen"] = {
1298088,
},
["Test Main Platform Destruction"] = {
1298096,
},
["Faulige Sucher"] = {
1298097,
1298102,
1298104,
},
["[DNT] Generic Timer (30 sec)"] = {
1298098,
},
["Von der Besatzung des Ersten Maats Nema angeheuert"] = {
1298099,
},
["[DNT] Generic Timer Expired"] = {
1298100,
},
["Kill Credit x1 (DNT)"] = {
1298129,
},
["[DNT] Generic Timer (3 mins)"] = {
1298136,
},
["Eliteaufseher"] = {
1298148,
},
["Elitepräsenz - Schwarzsternlegion"] = {
1298150,
},
["Elitepräsenz - Warpreiter"] = {
1298151,
},
["[DNT] Quest Complete: WQ"] = {
1298164,
},
["[DNT] Quest Complete: Rare"] = {
1298165,
},
["[DNT] Quest Complete: Event"] = {
1298166,
},
["[DNT] Quest Complete: World Boss"] = {
1298168,
},
["[DNT] Quest Complete: Overseer/Affix"] = {
1298172,
},
["[DNT] Quest Complete: Elite Rival"] = {
1298176,
},
["Flöte des schuppengebundenen Herolds"] = {
1298210,
},
["[DNT] Quest Complete: WQ - Grand Theft Kaiju"] = {
1298213,
},
["[DNT] Quest Complete: WQ - Citadel WQs - Apply Ice Cube Aura"] = {
1298214,
},
["[DNT] Quest Complete: WQ - Complete + Update Auras/Phases/Interactions"] = {
1298216,
},
["Fischige Rückkopplung"] = {
1298228,
1313303,
},
["Weltquests von Val"] = {
1298232,
},
["Weltquests von Naigtal"] = {
1298233,
},
["[DNT] Quest Complete: World Boss Heroic - Val"] = {
1298234,
},
["[DNT] Quest Complete: World Boss Heroic - Naigtal"] = {
1298235,
},
["Präsenz"] = {
1298244,
},
["Eisiger Befehl"] = {
1298248,
},
["Durchdringender Befehl"] = {
1298249,
},
["Frostspirale"] = {
1298250,
1298251,
},
["Husch"] = {
1298258,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Targeting KEN"] = {
1298272,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile KEN"] = {
1298274,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Spell Visual, Target Acquired"] = {
1298292,
},
["Verseuchte Abtrennung"] = {
1298293,
1307279,
1307285,
1307292,
1307295,
1307335,
1307403,
1310746,
1310747,
1310748,
1312821,
1312822,
},
["12.1 Delves - Fungarians03 - V04 - Burrow A: Cleanse"] = {
1298298,
},
["[DNT] In Ragewater Springs"] = {
1298328,
},
["Giftbarriere"] = {
1298372,
},
["Entweihung des Gewundenen Altars"] = {
1298381,
1298391,
1298393,
1298397,
1298399,
1298449,
1298452,
1298453,
1298594,
1298686,
1298690,
1298693,
1298701,
1298767,
1300893,
},
["Schrifttafel der Amani lesen"] = {
1298382,
1303897,
},
["Verderbtes Toxin"] = {
1298395,
1298795,
},
["Bollwerk des Beschützers"] = {
1298401,
1298402,
1298403,
},
["Pattern Test (DNT)"] = {
1298408,
1313306,
},
["12.1 Delves - Fungarians03 - V04 - Fungal Pharmacon: Summon, Underground A"] = {
1298429,
},
["Corrosive Victory [DNT]"] = {
1298430,
},
["12.1 Delves - Fungarians03 - V04 - Fungal Pharmacon: Spawn Spell, Underground A"] = {
1298431,
},
["Ätzender Sieg"] = {
1298432,
1298433,
},
["Bemalter Roc des Sonnenfests"] = {
1298439,
},
["Ensemble: Flammentotems des Sonnenfests"] = {
1298441,
},
["Mojoeruption"] = {
1298444,
1298577,
1298635,
1298637,
1300479,
1300480,
1300491,
1301288,
1301294,
1301303,
1301554,
},
["[DNT] Reset Appetizing Stacks"] = {
1298447,
},
["Schwimmhilfe"] = {
1298521,
},
["Abprallen 2"] = {
1298524,
},
["[DNT] Beach ball charge 2"] = {
1298525,
},
["Rammboot"] = {
1298526,
},
["Simulakrum des Omniums der Sonnenwanderer sammeln"] = {
1298527,
},
["[DNT] Beach Bird Spin"] = {
1298530,
},
["[DNT] Generic Timer (10 sec)"] = {
1298532,
},
["Seltene Beute"] = {
1298538,
1298540,
1298542,
},
["Bei Schlachtzügen erhaltene Gegenstände"] = {
1298543,
},
["[DNT] Quest Complete: Treasure"] = {
1298545,
},
["Zorn von Nalorakk"] = {
1298547,
1298548,
1298549,
},
["Generic Darker Screen (50%, Until Cancelled)"] = {
1298552,
},
["Generic Darker Screen (75%, Until Cancelled)"] = {
1298553,
},
["[DNT] Wave Tracker"] = {
1298560,
},
["AI Brain - Ula'tek - NPCs Interact - Ad on Aura: Hand Thrust and Trance"] = {
1298562,
},
["AI Brain - Ula'tek - Frilled Spitter: Anim Replace"] = {
1298563,
},
["AI Brain - Ula'tek - NPCs Interact - Advertiser: Spell Visual"] = {
1298567,
},
["[DNT] Naga Boss Marker"] = {
1298572,
1298946,
1316767,
},
["[DNT] Void Boss Marker"] = {
1298573,
1298947,
},
["AI Brain - Ula'tek - Spell Visual: Poison Puddle Barf"] = {
1298581,
},
["AI Brain - Ula'tek - Spell Visual: Poison Puddle Barf, Small"] = {
1298584,
},
["[DNT] Boss Marker Visual"] = {
1298589,
1298620,
},
["Toxischer Windstoß"] = {
1298590,
1298592,
1298595,
},
["Destroy Shaja's Vial [DNT]"] = {
1298596,
},
["Gegabelter Atem"] = {
1298603,
1298609,
1298610,
1302038,
},
["Immer mit der Ruhe"] = {
1298617,
},
["AI Brain - Ula'tek - Responding Snakes"] = {
1298628,
},
["AI Brain - Ula'tek - Initiator: Hypnotize Snakes"] = {
1298629,
},
["[DNT] Pick Up Item"] = {
1298631,
},
["12.1 Delves - HexTrolls01 - V04 - Venom Vapor: Spell Visual"] = {
1298641,
},
["Befehlsgewalt des Hash'ey"] = {
1298647,
1298656,
},
["Dezi's Emetic Created - Push Loot [DNT]"] = {
1298652,
},
["Teleport nach Naigtal"] = {
1298653,
1298655,
},
["Teleport nach Val"] = {
1298657,
1298658,
},
["Dezis Brechmittel"] = {
1298659,
},
["Axthagel"] = {
1298668,
1298669,
1298670,
1298762,
1298765,
},
["Hydraschlag"] = {
1298675,
1298677,
1298683,
},
["Verbleibender Tribut"] = {
1298696,
1298697,
1298698,
1305993,
1306152,
},
["[DNT] Uninteractible"] = {
1298720,
},
["[DNT] Tortollan Kid Dive"] = {
1298721,
},
["[DNT] Defender Shenanigans - 01"] = {
1298739,
},
["[DNT] Defender Cover - 01"] = {
1298740,
},
["[DNT] Enemy"] = {
1298742,
},
["[DNT] Defender Shenanigans - 02"] = {
1298743,
},
["[DNT] Defender Shenanigans - 03"] = {
1298744,
},
["[DNT] Defender Shenanigans - 04"] = {
1298745,
},
["[DNT] Defender Cover - 02"] = {
1298746,
},
["[DNT] Defender Cover - 03"] = {
1298747,
},
["[DNT] Defender Cover - 04"] = {
1298748,
},
["[DNT] Tortollan Kid anim replacement"] = {
1298752,
},
["Verdauende Erfrierung"] = {
1298763,
1298764,
},
["Grimmige Errettung"] = {
1298779,
},
["[DNT] Dive splash"] = {
1298787,
},
["Wogender Hieb"] = {
1298789,
},
["Rumas Teleportschriftrolle"] = {
1298793,
1299297,
},
["Reposition Tank Tails"] = {
1298804,
},
["Korrodierter Seelenbrecher"] = {
1298808,
},
["Phalanxansturm"] = {
1298834,
1298842,
1298973,
1300466,
},
["[DNT] Scan For Item"] = {
1298844,
1298857,
1299178,
},
["Verderbte Eruption"] = {
1298859,
1298860,
},
["Segen von Tok'jara"] = {
1298863,
},
["[DNT] 12.0.5 Event - Prop Hunt - Game Over - End Score"] = {
1298864,
},
["[DNT] Energy Init"] = {
1298890,
1311545,
},
["[DNT] Energy Drain"] = {
1298892,
},
["[DNT] Energy Full Restore"] = {
1298893,
},
["[DNT] Vine Grip Gradual Slow Aura"] = {
1298895,
},
["[DNT]Brawler - Periodic For RP Swing"] = {
1298897,
1298898,
},
["Brutale Schläge"] = {
1298900,
1298901,
},
["Beweis der Meisterschaft"] = {
1298902,
},
["Beweis der Ausdauer"] = {
1298903,
},
["[DNT] Delete Item"] = {
1298918,
},
["Drehbasse"] = {
1298926,
},
["Synchrones Rasseln"] = {
1298931,
1298935,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: Talk to Me + Area Trigger"] = {
1298937,
},
["Gedundunt"] = {
1298943,
1299019,
},
["Schwanzsense"] = {
1298949,
},
["Dundunnen"] = {
1298950,
},
["Shellmans 195"] = {
1298954,
},
["Rommath überzeugen"] = {
1298960,
1298966,
1298977,
1298979,
1298980,
1298981,
},
["[DNT] Corruption Source"] = {
1298961,
},
["[DNT] Corruption Cancellation - 5 yd"] = {
1298964,
},
["[dnt] Block - Scan For Item"] = {
1298969,
},
["Flitzblitzrune"] = {
1298970,
1302209,
},
["12.1 Delves - HexTrolls01 - V04 - Springstep Rune: Delayed Trigger [Feather Fall]"] = {
1298975,
},
["12.1 Delves - HexTrolls01 - V04 - Rune: Spell Visual"] = {
1298982,
},
["12.1 Delves - HexTrolls01 - V04 - Rune: Interact [event]"] = {
1298983,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Rune: Interact, Missile"] = {
1298986,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Rune: Summon"] = {
1298987,
},
["Härtungsprotokolle"] = {
1298989,
},
["Umfunktioniertes Schattenjochhalsband"] = {
1298992,
1298993,
},
["12.1 Delves - HexTrolls01 - V04 - Gauntlet: Interact [event]"] = {
1299006,
},
["12.1 Delves - HexTrolls01 - V04 - Gauntlet: Spell Visual"] = {
1299007,
},
["[DNT] Elena Test Spell"] = {
1299012,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Summon"] = {
1299028,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Interact, Missile"] = {
1299029,
},
["Trophäenständer des Beutejägers"] = {
1299034,
},
["Ich kann das allein (sagenumwoben): Azta'rec"] = {
1299041,
1299681,
},
["Ula'teks Bollwerk"] = {
1299043,
},
["Pepe sammeln"] = {
1299046,
},
["Todesklappern"] = {
1299053,
1299080,
},
["Bogenstrahl"] = {
1299073,
1299074,
},
["Chaosknall"] = {
1299077,
1299078,
1299079,
},
["Arkanfaust"] = {
1299087,
},
["Leuchtender Giftzahn"] = {
1299089,
},
["Kosmetisch – Reittierspezial (mit Ziel)"] = {
1299097,
},
["[DNT] Ancient Foe Slain Toast"] = {
1299102,
},
["[DNT] Medium Event Completed Toast"] = {
1299103,
},
["[DNT] Major Event Completed Toast"] = {
1299104,
},
["[DNT] Active Participant Check - Test"] = {
1299109,
},
["Seamless Test (DNT)"] = {
1299126,
1299131,
},
["Herbstliche Scheune von Westfall sammeln"] = {
1299150,
},
["Frühlingshafte Scheune von Westfall sammeln"] = {
1299151,
},
["12.1 Delves - HexTrolls01 - V04 - Rune Chest: Targeting"] = {
1299152,
},
["Synchrones Gift"] = {
1299154,
1299155,
1299189,
1299998,
1299999,
},
["Ziel von läuternde Flamme"] = {
1299183,
1299198,
1299229,
1299231,
},
["Geist zerschlagen"] = {
1299190,
1299191,
1299192,
},
["Tötet für mich!"] = {
1299193,
1299217,
},
["Rasselschmettern"] = {
1299206,
},
["Pepe-Dekoration"] = {
1299212,
},
["[DNT] Summon Treasure Dundun [N]"] = {
1299215,
},
["[DNT] Summon Treasure Dundun [E]"] = {
1299218,
},
["[DNT] Summon Treasure Dundun [S]"] = {
1299219,
},
["[DNT] Summon Treasure Dundun [W]"] = {
1299221,
},
["Wütender Taifun"] = {
1299234,
1299240,
1299244,
},
["Unbezähmbare Präsenz"] = {
1299251,
1299252,
},
["[DNT] Abundance - Impact Only"] = {
1299253,
},
["Überfluss - Geschoss umkehren"] = {
1299254,
},
["Snek'zali"] = {
1299255,
},
["[DNT] Ritual Barrier Visual"] = {
1299263,
},
["Küche von Sturmwind sammeln"] = {
1299265,
},
["Grauenvolle Guillotine"] = {
1299266,
1299267,
1299296,
1299390,
1299392,
1299410,
1307652,
},
["[DNT] Defenders Bark"] = {
1299278,
},
["[DNT] Corruption Cancellation - 7 yd"] = {
1299279,
},
["[DNT] Corruption Cancellation - 10 yd"] = {
1299280,
},
["Grausige Hinrichtung"] = {
1299301,
},
["Q2-Sicht"] = {
1299304,
},
["Quest Completion Clone Event Spell - Ruma's Satchel Teleport VFX [DNT]"] = {
1299305,
},
["Arkane Feuersalve"] = {
1299307,
1299308,
1299309,
1299310,
},
["Sonnenwendpräsentation"] = {
1299311,
1299912,
1299928,
},
["[DNT] Cleansing Progress in Scenario"] = {
1299312,
},
["Speertore sehen"] = {
1299319,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: End Second Taxi"] = {
1299320,
},
["12.1 Delves - HexTrolls01 - V04 - Venom Vapor/Gauntlet: Firenado"] = {
1299324,
},
["Ball platzieren"] = {
1299336,
},
["Ball treten"] = {
1299338,
},
["Temporärer Wappenrock der Allianz"] = {
1299384,
},
["Temporärer Wappenrock der Horde"] = {
1299385,
},
["Überquellende Schätze beschwören"] = {
1299386,
1299387,
1299388,
},
["Kobrazahn"] = {
1299389,
},
["Stock tragen"] = {
1299394,
},
["Todesflüstern"] = {
1299401,
},
["Astrale Welle"] = {
1299406,
},
["Kobraspalter"] = {
1299409,
},
["[DNT] Val - Impotus - Post-Questline Title Change"] = {
1299412,
},
["Gaunahs Fackel der Rotation sammeln"] = {
1299420,
},
["Transportplattform des Lichtschleiers sammeln"] = {
1299424,
},
["Kriegsbanner des strahlenden Soldaten sammeln"] = {
1299426,
},
["Goldene Barrikade des strahlenden Verteidigers sammeln"] = {
1299429,
},
["Zauberschutz reparieren"] = {
1299442,
},
["[DNT] Val - Ch2Q03 - Turn in Cosmetic Phase"] = {
1299450,
},
["[DNT]Amani Ghost Stalker Spawner Left"] = {
1299451,
1299452,
1299454,
},
["[DNT] Generic Timer (1 min)"] = {
1299453,
},
["[DNT]Amani Ghost Stalker Spawner Right"] = {
1299455,
1299456,
1299460,
},
["Rastergebundene Verbindung"] = {
1299457,
1299458,
1299543,
},
["Schirmzähler"] = {
1299459,
},
["Korrosive Ausdünstung"] = {
1299462,
1299463,
1303373,
},
["Nekrotische Qual"] = {
1299466,
1299467,
},
["Phasensteuerung"] = {
1299471,
},
["Bosszwischenphase Gesundheitswiederherstellung"] = {
1299472,
},
["Bossphase null Gesundheit"] = {
1299473,
},
["[DNT] Knock Backwards (movement force) [no visual]"] = {
1299474,
},
["[DNT] Over the Net!"] = {
1299475,
},
["AI Brains - Talk, Question, Yes, No [SITTING GROUND] - Pt 01 - Breakable [DNT]"] = {
1299476,
},
["Kreaturaffixe"] = {
1299478,
},
["(DNT) World Quests and Events"] = {
1299480,
1299482,
1299487,
1299489,
},
["(DNT) Rares and Elites"] = {
1299481,
1299483,
1299488,
1299490,
},
["Trümmerschlag"] = {
1299493,
1299494,
1299495,
},
["Beherrschung Dunkler Materie"] = {
1299496,
1299497,
1299498,
},
["Astrale Beschleunigung"] = {
1299499,
1299500,
1299501,
},
["Simulakrum des Omniums der Sonnenwanderer"] = {
1299503,
1300727,
},
["Arsenal: Lichtgeschmiedete Bewaffnung"] = {
1299505,
},
["Uralte Verurteilung"] = {
1299506,
},
["Fungling"] = {
1299508,
},
["Lichtschleierfeuersignal"] = {
1299513,
1299514,
},
["Lichtschleierrückrufsignal"] = {
1299515,
1299516,
1299517,
1300188,
1300189,
},
["Lichtschleierrunenleser"] = {
1299518,
},
["Klarsichtmatrix des Technomanten"] = {
1299519,
},
["Essenz von Jan'alai"] = {
1299523,
},
["Giftiges Herz"] = {
1299526,
1318312,
},
["[DNT] Queue for Cursed Keepsake"] = {
1299529,
1308061,
1308075,
1308114,
1308261,
1308276,
},
["Lorenmünzen im Überfluss"] = {
1299537,
},
["Eisrüstung"] = {
1299546,
},
["Gefährtenerfahrung im Überfluss"] = {
1299553,
},
["Deko im Überfluss"] = {
1299554,
},
["Vorräte im Überfluss"] = {
1299555,
},
["Raumkrümmungsangriff"] = {
1299567,
1299568,
},
["Vitale Verwertung"] = {
1299572,
},
["Verfluchtes Land und Gewässer"] = {
1299580,
},
["Phasenverschiebungsschläge"] = {
1299593,
},
["[DNT] Kite Ping"] = {
1299599,
},
["Nachricht"] = {
1299603,
1299649,
1299652,
1299653,
1299654,
1299655,
},
["Sammelndes Gift"] = {
1299617,
1299618,
1299619,
},
["Lichtgeschmiedete Konsole des Großkonstrukteurs sammeln"] = {
1299662,
},
["Energielosen Belagerungsbrecher der Lichtgeschmiedeten sammeln"] = {
1299665,
},
["Anrufen"] = {
1299673,
1299722,
},
["Das Wasserloch"] = {
1299690,
},
["Geist der Amani freilassen"] = {
1299704,
1299706,
1299708,
1299709,
1299712,
1299747,
1299748,
},
["Votivkerze der Amani sammeln"] = {
1299718,
},
["Ritualkerzen der Amani sammeln"] = {
1299720,
},
["Datenentschlüsselungssimulator"] = {
1299723,
},
["Große Welle der Heilung"] = {
1299745,
},
["Fluch des Seelenwinders"] = {
1299750,
1300238,
1303159,
1310021,
},
["Schiebt!"] = {
1299751,
},
["[DNT]Morzahi Checker"] = {
1299752,
},
["[DNT]Morzahi Intro"] = {
1299753,
},
["[DNT]Spirits Exit"] = {
1299755,
},
["Toxische Inkubation"] = {
1299757,
1299758,
1299759,
1299760,
1299761,
1299762,
1299763,
1299919,
1300011,
1311646,
1314845,
1314846,
},
["Segen der Mutter"] = {
1299764,
},
["[DNT] Boss Delay"] = {
1299770,
1300377,
},
["[DNT] Return to Razorwind"] = {
1299771,
},
["12.1 Delves - All - Ula'tek Poison Pools: Aerial Conditioning"] = {
1299772,
},
["Aus dem verfluchten Andenken teleportieren"] = {
1299774,
},
["Toxische Wolken"] = {
1299777,
},
["Bärenraserei"] = {
1299828,
1299955,
1299959,
1300045,
1300769,
1304641,
1305055,
},
["Giftruptur"] = {
1299838,
},
["[DNT] Fireball Puddle Impact, Small"] = {
1299857,
},
["Funkenvortex"] = {
1299860,
1310690,
},
["[DNT] Water Splash"] = {
1299864,
},
["[DNT] Player Wave Tracker Hack"] = {
1299868,
},
["Tortollanergift"] = {
1299878,
1299892,
1299895,
},
["Quest Accept - Update Phase Shift if NOT in Tokka's Landing [DNT]"] = {
1299889,
},
["Quest Accept - Update Phase Shift if NOT in The Forum [DNT]"] = {
1299894,
},
["Giftdüse"] = {
1299902,
1300044,
1300107,
1300147,
},
["Scheibe werfen"] = {
1299903,
},
["Nulleruption"] = {
1299905,
1299913,
},
["Illusion: Sommersonnenblüte"] = {
1299923,
},
["Dämonengeheimnisse: Verschlingerspezialisierung gewählt"] = {
1299931,
},
["Rachsüchtiger Ansturm"] = {
1299940,
1300326,
},
["Toxische Sintflut"] = {
1299960,
1299967,
1300126,
1300131,
1300137,
1300142,
1309275,
1309277,
1309279,
},
["Topasfarbener Himmelszahn"] = {
1299961,
},
["Lilarückenhimmelszahn"] = {
1299963,
},
["Smaragdgrüner Himmelszahn"] = {
1299965,
},
["Brennender Kern"] = {
1299975,
},
["Kopf von Ula'tek: Untergetaucht"] = {
1299977,
},
["Ewiger Kreislauf"] = {
1299988,
1300514,
1300521,
1300524,
1300976,
1301030,
1303157,
1308227,
1308239,
1308240,
1308241,
1308242,
1308243,
1308244,
1308248,
1308249,
1310020,
},
["Cosmetic - UseStanding Breakable (Holy)"] = {
1300007,
},
["Machtwort: Schild (Entfaltende Vision)"] = {
1300008,
},
["Leerenschild (Entfaltende Vision)"] = {
1300009,
},
["Alkoholfreier Alkohol"] = {
1300021,
},
["Kriechende Galle"] = {
1300036,
1300090,
1300251,
1300252,
1300253,
1300254,
1300255,
1300256,
1300257,
1300258,
},
["Gal'fon beschwören"] = {
1300041,
},
["Beschützt von Gal'fon"] = {
1300042,
1300159,
},
["Breite Barrikade aus Maruukai sammeln"] = {
1300051,
},
["Let'aka beschwören"] = {
1300056,
},
["Erwärmt von Let'akas Präsenz"] = {
1300057,
1300160,
},
["Schriftrolle des tiefen Atems"] = {
1300058,
},
["Ula'tekbasilisken"] = {
1300061,
},
["Schattenhafter Schachzug"] = {
1300064,
1300067,
1300078,
1300079,
1304638,
1304837,
},
["<DNT> Eligible for Storytime"] = {
1300066,
},
["Schriftrolle des Segelfischs"] = {
1300069,
},
["[DNT] Pathway Tile - Area Trigger"] = {
1300072,
},
["[DNT] Tile Activate"] = {
1300074,
},
["[DNT] Create Area Trigger - Cancel Nearby Player Baraat Guardian"] = {
1300077,
},
["List des Raubtiers"] = {
1300088,
1300101,
1300105,
1300120,
1300122,
1300198,
1300206,
1300218,
1300687,
1300765,
1301753,
1301761,
1301811,
1303625,
},
["[DNT] Create Capture Point Area Trigger"] = {
1300091,
},
["[DNT] Random Amani Guardian Summon"] = {
1300092,
1307598,
},
["[DNT] Invalidate Baraat Guardian Aura"] = {
1300093,
},
["[DNT] Ping Bone Pile"] = {
1300095,
},
["[DNT] Bone Pile Area Aura"] = {
1300096,
},
["Verheerender Wind"] = {
1300099,
},
["Complete Corpesburster Achievement [DNT]"] = {
1300100,
},
["Beschwörung aufrechterhalten: Test"] = {
1300113,
},
["Maintain Summon Test 2. Summoning"] = {
1300115,
},
["Wirbelnde Windböe"] = {
1300116,
1300117,
},
["12.1 Delves - Ethereals02 - V04 - Snake: Spawn [Periodic, FX + Area Trigger]"] = {
1300123,
},
["Push Hidden Aura Actionset [DNT]"] = {
1300129,
},
["12.1 Curse Surge - Hidden Aura - Thaze'ala"] = {
1300132,
},
["[DNT] Lost Arvillo Event"] = {
1300133,
},
["12.1 Curse Surge - Hidden Aura - Gal'fon"] = {
1300134,
},
["12.1 Curse Surge - Hidden Aura - Let'aka"] = {
1300135,
},
["[DNT] Ping Minchi - Heart"] = {
1300144,
},
["Schlüpfende Verderbnis"] = {
1300146,
1300194,
1300195,
1300201,
1306862,
},
["Triefendes Stampfen"] = {
1300162,
1300166,
1300167,
},
["Schleimüberzug"] = {
1300169,
},
["Vantusrune: Rottmoor"] = {
1300173,
1300174,
},
["[DNT]Area Trigger visual"] = {
1300190,
},
["RP-Sprechblase"] = {
1300208,
1302719,
1302722,
},
["[DNT] Talking Head Conversation Root of Survival"] = {
1300213,
},
["Fließende Elemente"] = {
1300219,
},
["Grabungsbeben"] = {
1300227,
1300228,
},
["Verschlingende Macht"] = {
1300250,
},
["Dunkle Blüte"] = {
1300259,
1300260,
1300261,
1300262,
},
["Verderbnisschuppenpheromone"] = {
1300264,
1300265,
},
["Barrikade aus Maruukai sammeln"] = {
1300266,
},
["Konische Barrikade aus Maruukai sammeln"] = {
1300268,
},
["Bakars Lieblingsball sammeln"] = {
1300270,
},
["Holztisch aus Maruukai sammeln"] = {
1300272,
},
["Festtafel aus Maruukai sammeln"] = {
1300274,
},
["Ofen des Maruukaikoches sammeln"] = {
1300277,
},
["Bakars Schlafteppich sammeln"] = {
1300279,
},
["Verzierten Teppich der Khanam sammeln"] = {
1300281,
},
["Großen verzierten Teppich der Khanam sammeln"] = {
1300283,
},
["Vorratskorb aus Maruukai sammeln"] = {
1300285,
},
["Offener Vorratskorb aus Maruukai sammeln"] = {
1300287,
},
["Bakars Knabberei sammeln"] = {
1300289,
},
["Bakars Abendessen sammeln"] = {
1300291,
},
["Haustierfutter und Wassertrog sammeln"] = {
1300293,
},
["Ohn'ahran Plains Endeavor [DNT]"] = {
1300295,
},
["Verderbnisschuppenschale"] = {
1300310,
1300312,
1300314,
1305049,
},
["Großes Ei fallen lassen"] = {
1300324,
1300444,
},
["Unersättliche Verderbnisschuppe"] = {
1300325,
1303405,
},
["Akil'zons Siegel"] = {
1300348,
1313723,
1313740,
},
["[DNT] Send Soul"] = {
1300363,
},
["[DNT] Vine Grip Knockback"] = {
1300367,
},
["Stärke des erbarmungslosen Reiters"] = {
1300369,
},
["[DNT]Cosmetic missile"] = {
1300371,
1300379,
1306336,
1306339,
1306344,
1310492,
},
["Verfügbarer Wächter"] = {
1300386,
},
["Beweis"] = {
1300397,
},
["Energetisierter Speichel"] = {
1300400,
1300408,
1300411,
1300420,
1301229,
1301552,
},
["[DNT] Vine Grip Movement Force"] = {
1300421,
},
["Schneidende Klingen"] = {
1300463,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Spawn, FX"] = {
1300476,
},
["Sporenlandung"] = {
1300482,
},
["Schleimiger Schlick"] = {
1300483,
1300486,
},
["[DNT] Showdowns - Val - Ch1 Q03 - On Abandon (JTL)"] = {
1300487,
},
["Verderbnisschuppeneier"] = {
1300489,
},
["[DNT] Ping Soul Guardian"] = {
1300492,
},
["Boshafte Jagd"] = {
1300503,
1308781,
},
["Teleport zum Startpunkt von Phase 03"] = {
1300533,
1300534,
1300583,
1300584,
1314455,
},
["[DNT] Salty Souvenir - In Position"] = {
1300535,
1300537,
1300539,
},
["Schriftrolle des salzigen Souvenirs"] = {
1300536,
1300538,
1300540,
},
["Salziges Souvenir"] = {
1300542,
},
["Festbeißen"] = {
1300547,
1300555,
1300558,
1300574,
1300577,
1300651,
},
["Gabe angeboten"] = {
1300559,
},
["Gabengeschoss"] = {
1300572,
},
["Triefendes Sperrfeuer"] = {
1300596,
1300601,
},
["[DNT] Grant Feather"] = {
1300600,
},
["[DNT] Q01 Ch03 - Step 01 Credit"] = {
1300607,
},
["Entschlungen"] = {
1300612,
},
["[DNT] Despawn Split Snakes"] = {
1300619,
},
["Kondensation"] = {
1300642,
},
["Betroffene Quest abbrechen"] = {
1300645,
},
["Unerbittlicher Erlass"] = {
1300662,
},
["Ausholen"] = {
1300670,
},
["Jan'alais Zorn"] = {
1300672,
},
["[DNT] Mosquito Cosmetic"] = {
1300673,
1303889,
},
["Hexfraß"] = {
1300677,
1300684,
1300695,
1302154,
},
["Toxisches Rasseln"] = {
1300679,
1300682,
},
["Rachsüchtiger Schild"] = {
1300681,
},
["[DNT] Reform Boss Cosmetic"] = {
1300683,
1305417,
},
["Seelenwürger"] = {
1300685,
},
["Blutiger Tadel"] = {
1300690,
},
["Sichern und Laden: Explosivschuss"] = {
1300701,
},
["Schattenpeitscher"] = {
1300702,
},
["Test Remove Eggs"] = {
1300741,
},
["[DNT] Place Tomalley"] = {
1300745,
},
["Ausstehenden Gefallen beschwören"] = {
1300756,
},
["Ausstehenden Gefallen anpingen"] = {
1300757,
},
["Unberechenbares Mojo"] = {
1300767,
},
["Beute umkreisen"] = {
1300771,
1300772,
1300773,
1300774,
1300775,
1301510,
1301514,
1315341,
},
["Die Windende Brut"] = {
1300776,
},
["Giftiger Winder"] = {
1300777,
},
["Indigofarbener gewundener Schrecken"] = {
1300778,
},
["Rubinwinder"] = {
1300779,
},
["[DNT] Self-Stacking Slow"] = {
1300788,
},
["[DNT] Self-Stacking Slow (vehicle hierarchy target)"] = {
1300790,
},
["Augeblutet"] = {
1300794,
1300797,
},
["Durch Reifen springen"] = {
1300796,
},
["[DNT] Health Pickup"] = {
1300799,
},
["[DNT] Ping Health Pickup"] = {
1300801,
},
["[DNT] Hide Health Pickup"] = {
1300802,
},
["Besudelter Stoß"] = {
1300803,
1303446,
},
["[DNT] Open Player Choice"] = {
1300826,
},
["Räucherwerk löschen"] = {
1300836,
},
["Spektralwickelpositionen testen"] = {
1300845,
},
["[DNT] Scenario Paused"] = {
1300852,
},
["[DNT] Offered Escape"] = {
1300854,
},
["Verderbte Lebenskraft"] = {
1300869,
1300871,
1300879,
1301021,
1301025,
1301026,
1301027,
1301029,
},
["Ritual des Fangzahns"] = {
1300872,
1300876,
1300881,
1300885,
1300886,
1301063,
},
["[DNT] Open Portal"] = {
1300874,
},
["[DNT] Remove Escape Aura from Self"] = {
1300878,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Snake"] = {
1300880,
},
["Vom Fangzahn ermächtigt"] = {
1300888,
1300892,
},
["Neukonfiguration..."] = {
1300889,
},
["Ritualgift"] = {
1300894,
1300901,
},
["Geläuterte Lebenskraft"] = {
1300906,
1302857,
1302859,
1303134,
1303138,
1303148,
1314094,
1314095,
},
["Aufgezehrte Lebenskraft"] = {
1300907,
},
["Lebenskraft aufzehren"] = {
1300908,
1300944,
1302895,
1302897,
},
["[DNT] Widget Showing"] = {
1300911,
},
["12.1 Delves - Ethereals02 - V04 - Ping: Current Target"] = {
1300914,
},
["[DNT] Vine Grip Personal Success State"] = {
1300917,
},
["[DNT] Scenario Over"] = {
1300921,
},
["12.1 Delves - Ethereals02 - V04 - Snake: Stun"] = {
1300923,
},
["[DNT] Widget Not Showing"] = {
1300929,
},
["Ensemble: Gewand des Morgenfeuerphönix"] = {
1300978,
},
["Sammelt die Stange des Morgenfeuerphönix."] = {
1300983,
},
["Arenamaske"] = {
1300989,
1300995,
1300998,
},
["[DNT] Ball Pop"] = {
1301004,
},
["Achievement Aura Fire"] = {
1301040,
1301042,
},
["Achievement Aura Shadow"] = {
1301044,
1301048,
},
["Ammolitexplosion"] = {
1301049,
},
["[DNT] Reapply Splash!"] = {
1301055,
},
["Todesberührungserfolg"] = {
1301056,
},
["Seuchenhauch"] = {
1301070,
},
["Solides Schlangengift beschwören"] = {
1301072,
},
["Ruinhauch"] = {
1301074,
},
["[DNT]Death Tracking Aura"] = {
1301082,
},
["Mal des Spähers: Schnellfeuer"] = {
1301098,
},
["Ensemble: Gewänder des Auserwählten von Jan'alai"] = {
1301099,
},
["Ensemble: Schlachtrüstung des Auserwählten von Halazzi"] = {
1301100,
},
["Ensemble: Kettenhemd des Auserwählten von Akil'zon"] = {
1301101,
},
["Ensemble: Kriegsplatte des Auserwählten von Nalorakk"] = {
1301102,
},
["[DNT]Visual Periodic"] = {
1301103,
},
["[DNT]Missiles"] = {
1301105,
},
["Achtfache Finsternis"] = {
1301108,
1301479,
1305870,
1305873,
1305874,
1305876,
1310731,
},
["[DNT]Impact Check"] = {
1301109,
},
["Stygisches Heulen"] = {
1301110,
},
["Schlangenraserei"] = {
1301115,
},
["Greifende Fangzähne"] = {
1301117,
1301118,
1311588,
1311589,
1311611,
1311612,
1311613,
},
["[DNT] Jump Back 4 yd (high)"] = {
1301134,
},
["Simulakrum"] = {
1301143,
1301144,
1301147,
1301152,
},
["Unheilige Apotheose"] = {
1301148,
1301210,
1301295,
1329236,
},
["Bluthungrige Kongregation"] = {
1301149,
1301151,
1308476,
1308478,
},
["Wuchernder Dorn"] = {
1301157,
1310150,
1310213,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Stake"] = {
1301162,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Snake"] = {
1301164,
},
["[DNT] In Scenario"] = {
1301165,
},
["[DNT] Split Health"] = {
1301169,
},
["[DNT] Combine Health"] = {
1301171,
},
["Gasthausveranstalter"] = {
1301172,
},
["[DNT] Capture Point Summon Stacks"] = {
1301173,
},
["Giftiger Wasserblitz"] = {
1301182,
},
["Instabile Dunkelheit"] = {
1301184,
1301194,
},
["[DNT] Summon Spirit"] = {
1301186,
1301239,
},
["Schattenhäutung"] = {
1301190,
1301196,
1301197,
1301213,
1304819,
1304824,
1304915,
1304923,
1304924,
1320150,
},
["Giftige Emissionen"] = {
1301191,
1301193,
},
["Giftiges Opfer"] = {
1301192,
1301631,
1301646,
1301652,
},
["Schändliche Besudelung"] = {
1301199,
1301202,
},
["Alle einmal herhören!"] = {
1301228,
1302370,
},
["[DNT] Promoter Credit"] = {
1301238,
1319153,
},
["Agonie von Sethraliss"] = {
1301240,
1301245,
1301253,
1301254,
1301256,
},
["Arsenal: Waffen der Loa"] = {
1301243,
},
["Erwählte des Lichts"] = {
1301244,
1313959,
1313960,
1313961,
1313962,
},
["[DNT] Miniboss Totem Interact"] = {
1301246,
},
["Ätzende Gaben"] = {
1301266,
1304849,
1306440,
1310675,
1311162,
1311607,
},
["Eitrige Membran"] = {
1301268,
1308275,
},
["Ätzender Kodex"] = {
1301269,
1301287,
1301290,
1301291,
1303004,
1303005,
1303006,
1310903,
1310913,
1310915,
1310916,
1310917,
1310918,
1310919,
1310920,
1310921,
1310922,
1310923,
1310924,
1311055,
1311091,
1311092,
1311093,
1311094,
1311095,
1311096,
1311097,
1311098,
1311099,
1311100,
1311101,
1311102,
1311103,
1311104,
1311105,
1311106,
1311107,
1311108,
1311109,
1311110,
1311111,
1311112,
1311113,
},
["Blutbesudelte Klauen"] = {
1301286,
},
["Geist von Jan'alai"] = {
1301289,
1301300,
1301324,
1301344,
},
["12.1 Delves - Ethereals02 - V04 - Taxi, Entrance: Cancel Aura"] = {
1301297,
},
["12.1 Delves - Ethereals02 - V04 - Taxi, Midpoint: Cancel Aura"] = {
1301302,
},
["[DNT] Boss Controller"] = {
1301306,
1314903,
1314906,
},
["[DNT] Arena Controller"] = {
1301307,
},
["Schlangen"] = {
1301312,
1301368,
1301369,
1301370,
1301372,
1304263,
1304265,
1304266,
},
["Umarmung des Königs"] = {
1301314,
1301356,
1301357,
1301358,
1301359,
},
["Verwunschener Prinz"] = {
1301316,
1301352,
1313396,
},
["Nachtpirscher"] = {
1301318,
1301319,
1301381,
},
["Verderbter Schwärmer"] = {
1301331,
},
["Feuerkäfig"] = {
1301332,
1301349,
1301371,
},
["Baumleute herbeirufen"] = {
1301337,
1301338,
1301339,
},
["Monsterbeschwörungen"] = {
1301360,
1301363,
1301364,
1301365,
1322493,
},
["Aegis der Amani"] = {
1301376,
1301380,
1301394,
},
["[DNT] Free Miniboss"] = {
1301377,
},
["[DNT] Cheat Death"] = {
1301382,
},
["Klingenschwinge der Aqir"] = {
1301393,
},
["[DNT] Bumper Blocker"] = {
1301399,
},
["Fluch austreiben"] = {
1301408,
1301412,
},
["Knochenschlitzer"] = {
1301413,
1301416,
1301507,
1301508,
1301509,
},
["Ravenous Doomscale Cosmetic Spawn"] = {
1301472,
},
["[DNT] Large Rock Interact [3]"] = {
1301473,
},
["Heiße Kartoffel"] = {
1301477,
},
["Verfluchte Vorkommen"] = {
1301480,
},
["Wabernde Geister"] = {
1301485,
1301487,
},
["Verfluchtes brillantes Silber"] = {
1301486,
},
["Götze von Ula'tek"] = {
1301489,
},
["Verfluchtes glänzendes Kupfer"] = {
1301492,
},
["Verfluchtes Umbralzinn"] = {
1301494,
},
["Verfluchte Vorkommen überladen"] = {
1301495,
},
["Toxigenese"] = {
1301497,
1301498,
1301499,
},
["[DNT] Spawn Ignedus"] = {
1301502,
},
["Dunkle Metamorphose"] = {
1301520,
1301521,
1301522,
1301523,
1301568,
1301570,
1301589,
1301602,
1301605,
1301608,
1329562,
1329570,
},
["12.1 Delves - Ethereals02 - V04 - Waygate: Spawn [FX]"] = {
1301543,
},
["[DNT] Corruption Aura"] = {
1301553,
},
["Triefender Giftblitz"] = {
1301564,
1301595,
1302140,
},
["Loser Zahn"] = {
1301586,
},
["Grausiges Ritual beginnen"] = {
1301596,
1301597,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 2. Aura"] = {
1301610,
},
["Gemütliches Vogelnest sammeln"] = {
1301617,
},
["Feuriges Schrapnell"] = {
1301619,
},
["Verfluchte Kräuter"] = {
1301643,
},
["Verfluchtes Argentumblatt"] = {
1301647,
},
["Verfluchte Azerwurz"] = {
1301649,
},
["Verfluchte Manalilie"] = {
1301651,
},
["Verfluchter Rotdorn"] = {
1301654,
},
["Verfluchte Harmonieblume"] = {
1301655,
},
["Verfluchtes Kraut überladen"] = {
1301657,
},
["[DNT] Pathway Rock Bumper FX"] = {
1301660,
},
["Torwart"] = {
1301666,
1301671,
1301687,
},
["Blut ernten"] = {
1301686,
1301689,
},
["Drachenfalkeninkubator aus Silbermond sammeln"] = {
1301691,
},
["Entfernung"] = {
1301696,
1310740,
},
["Haustierkäfig aus Westfall sammeln"] = {
1301698,
},
["Haustierkäfig des Wegekreuzes sammeln"] = {
1301700,
},
["Primitiven Haustierkäfig sammeln"] = {
1301704,
},
["Breannis Menagerieaquarium sammeln"] = {
1301723,
},
["Gemütliches Lichtblütenblatt sammeln"] = {
1301725,
},
["Plinthe des treuen Gefährten sammeln"] = {
1301730,
},
["Gesegnetes Wort"] = {
1301732,
1301739,
},
["Luftaugen"] = {
1301740,
},
["Betäubung durch automatischer Angriffe verhindern"] = {
1301772,
},
["Umbralasche"] = {
1301775,
},
["Plattform C zerstört"] = {
1301795,
1311126,
},
["Plattform B zerstört"] = {
1301796,
1311124,
},
["Plattform D zerstört"] = {
1301797,
1311127,
},
["Plattform E zerstört"] = {
1301798,
1311129,
},
["Saure Explosion"] = {
1301800,
},
["[DNT] Spawn Health Pickup - 3"] = {
1301801,
},
["Herzverteidigung"] = {
1301816,
1301820,
1317688,
},
["Wuffel Dornenschwinge"] = {
1301817,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 1. Area Trigger Create"] = {
1301819,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 1. Area Trigger Create"] = {
1301822,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 2. Aura"] = {
1301825,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 1. Area Trigger Create"] = {
1301826,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 2. Aura"] = {
1301827,
},
["Flüssiger Schwanz"] = {
1301829,
},
["Lichtbolzensalve"] = {
1301834,
},
["Schlangenende"] = {
1301835,
},
["Gebrüll des Champions"] = {
1301848,
},
["Blutrünstige Axt"] = {
1301851,
1301964,
},
["[DNT]Generic Power Bar Color - Green/Poison"] = {
1301884,
},
["[DNT] Push Bonus Objective"] = {
1301885,
1313554,
},
["[DNT]Generic Full Energy (60 sec)"] = {
1301886,
},
["Haustierrettung"] = {
1301889,
1323513,
},
["[DNT] Recently Dreadmarched Aura"] = {
1301895,
},
["Verderbnis zurückerhalten"] = {
1301908,
},
["[DNT] Spawn Uncontained Corruption"] = {
1301924,
},
["Verzaubernder Familiar"] = {
1301935,
},
["[DNT] Grant Corruption Reward - Hack"] = {
1301936,
},
["Umwickelte Schuppenhauturne sammeln"] = {
1301939,
},
["Beschädigte Übelnarbenurne sammeln"] = {
1301942,
},
["Verzauberte Pustelfangurne sammeln"] = {
1301944,
},
["Exit Object - Return to Ghost Vehicle [DNT]"] = {
1301960,
},
["Flinkfanggift"] = {
1301971,
},
["[DNT] Corruption Creep - 3 yd"] = {
1301972,
},
["[DNT] Corruption Creep - 5 yd"] = {
1301973,
},
["[DNT] Corruption Creep - 7 yd"] = {
1301975,
},
["[DNT] Corruption Creep - 10 yd"] = {
1301976,
},
["[DNT] Skip Totem Objective"] = {
1301979,
},
["Grollfanggift"] = {
1301984,
},
["Wuchernd"] = {
1301989,
},
["[DND] Pet Mount"] = {
1301992,
1302002,
},
["Überwältigendes Gift"] = {
1301995,
},
["Übelnarbenwaffenständer sammeln"] = {
1302004,
},
["Familiar des Erzmagiers"] = {
1302008,
},
["Blutiger Ausstoß"] = {
1302013,
1302048,
1302695,
},
["[DNT] Mephitic Cloud"] = {
1302016,
},
["Seelenzermalmen"] = {
1302028,
},
["Kommt, Amani!"] = {
1302036,
},
["Knoten erscheinen lassen"] = {
1302041,
},
["Test Thisalee And Zen'Tabra Scene (DNT)"] = {
1302044,
},
["Tertius"] = {
1302055,
},
["[DNT] Venom Pool"] = {
1302058,
},
["Secundus"] = {
1302060,
},
["Primus"] = {
1302061,
},
["[DNT] Darkness - Room Atmosphere"] = {
1302074,
},
["Wegtreten..."] = {
1302080,
},
["Wandernder Geist"] = {
1302081,
},
["Katzramas"] = {
1302084,
},
["Katz'Thuzad"] = {
1302088,
},
["Vehicle Casts: Wandering Spirit [DNT]"] = {
1302090,
1311125,
1311133,
},
["Miaukahen"] = {
1302094,
},
["Amiaubisath"] = {
1302095,
},
["[DNT] Phase Shift - Val - Ch3 Q03"] = {
1302097,
},
["Versiegelte Schlangenreliquie sammeln"] = {
1302103,
},
["|cnIQ4: Nebulöser Leerenkern|h|R"] = {
1302116,
},
["Magenreaktion"] = {
1302117,
},
["[DNT] Check Totals"] = {
1302125,
},
["[DNT] Cleanse Corruption"] = {
1302126,
},
["Schüchtern!"] = {
1302141,
1302146,
},
["[DNT] Spawn Health Pickup - 1"] = {
1302142,
},
["[DNT] Spawn Health Pickup - 2"] = {
1302143,
},
["[DNT] Cleansing Tracker Aura"] = {
1302148,
},
["Leckerchen!"] = {
1302149,
1302150,
1302159,
1302163,
},
["Latentes Verhexen"] = {
1302152,
1302153,
1311964,
1311979,
1311980,
1311981,
1311982,
},
["Im Namen des Hash'ey"] = {
1302155,
1302156,
1305610,
},
["[DNT] Player Cleansing Tracker Hack"] = {
1302157,
},
["[DNT] Apply Cleansing Tracker to Players"] = {
1302162,
},
["[DNT] Player Wave Mult"] = {
1302169,
},
["[DNT] Player Cleansing Mult"] = {
1302171,
},
["Packen..."] = {
1302187,
},
["12.1 Delves - Ethereals02 - V04 - Ula'tek Poison Pool, Summoned, Electrified: Spawn [FX]"] = {
1302188,
},
["Hexkerze"] = {
1302216,
},
["Fliegensalbe"] = {
1302221,
},
["Hydraköder platzieren"] = {
1302234,
},
["Key to the Arcantina - KM Test [DNT]"] = {
1302235,
},
["Beten"] = {
1302243,
},
["Omniumfoliant"] = {
1302265,
},
["Woge der Qual"] = {
1302287,
1302289,
},
["Set Target 31 [DNT]"] = {
1302313,
},
["Set Target 32 [DNT]"] = {
1302314,
},
["Set Target 33 [DNT]"] = {
1302315,
},
["Set Target 34 [DNT]"] = {
1302316,
},
["Set Zone 5 [DNT]"] = {
1302317,
},
["Leerenweben"] = {
1302333,
1302334,
1302335,
1302336,
},
["[DNT] Club Promoted"] = {
1302373,
},
["[DNT] Remove Auras from Vehicle"] = {
1302377,
},
["Besucht das Gasthaus unter dem Meer!"] = {
1302395,
1302396,
},
["Generic - Kneel (Dismount, breaks on movement/combat/damage, Channeled) [DNT]"] = {
1302483,
},
["Stygischer Schwall"] = {
1302487,
1302489,
},
["Wir alle schweben"] = {
1302494,
},
["Schäumende Mixtur"] = {
1302499,
},
["Ula'teks Bund"] = {
1302504,
1302505,
1302516,
1303189,
1303347,
1303440,
},
["Valeeras Erzählung"] = {
1302509,
1302678,
1302694,
1303229,
},
["[DNT] Wave Multiplier Hack Aura"] = {
1302512,
},
["[DNT] Cleansing Multiplier Hack Aura"] = {
1302515,
},
["Ätherische Finsternis"] = {
1302519,
},
["Schutz gegen Seuchenschaumwellen"] = {
1302520,
},
["[DNT] Corruption Stacks Hack Aura"] = {
1302523,
},
["12.1 Delves - HexTrolls01 - V04 - Rune, Intro: Interact [no cast]"] = {
1302531,
},
["Verderbnis erhalten"] = {
1302546,
},
["<DNT> 100"] = {
1302575,
},
["Ansteckender Schleim"] = {
1302577,
1302686,
1303473,
},
["<DNT> 200"] = {
1302579,
},
["Verfluchtes Gift"] = {
1302580,
1302758,
1302763,
1303474,
},
["<DNT> 300"] = {
1302581,
},
["<DNT> 400"] = {
1302582,
},
["<DNT> 500"] = {
1302583,
},
["<DNT> 600"] = {
1302585,
},
["<DNT> 700"] = {
1302586,
},
["<DNT> 800"] = {
1302587,
},
["<DNT> 900"] = {
1302588,
},
["<DNT> 1000"] = {
1302589,
},
["Zwielichtschleier"] = {
1302590,
1302592,
},
["Miasmageysir"] = {
1302600,
1302831,
1302840,
1302844,
1302845,
1303476,
},
["Seuche der Zersetzung"] = {
1302602,
1302776,
1303475,
},
["Widerwärtiger Ansturm"] = {
1302616,
1302618,
1302619,
},
["Segen von Ula'tek"] = {
1302646,
},
["Geschichte verlassen"] = {
1302647,
1302651,
1303434,
},
["[DNT]I See You"] = {
1302685,
},
["[DNT]Teleport Players To Self"] = {
1302688,
1302690,
},
["Giftige Infusion"] = {
1302689,
1302693,
},
["Nachteinbruch"] = {
1302705,
1302726,
1302727,
1302728,
},
["[DNT]Place Skull Right"] = {
1302713,
},
["[DNT]Place Skull Left"] = {
1302714,
},
["Destroy Door Cosmetic"] = {
1302755,
1302784,
},
["Tollwütiges Feuer"] = {
1302778,
},
["Ping Ofi [DNT]"] = {
1302786,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: Spawn [FX]"] = {
1302789,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: Interact"] = {
1302790,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: Summon (Hufton)"] = {
1302792,
},
["Eitrige Fallen"] = {
1302794,
1302795,
1302796,
1302802,
},
["Lodernder Aufwind"] = {
1302804,
1302805,
},
["Giftiger Prankenhieb"] = {
1302813,
},
["Ula'tek-Schlangenkopfköder"] = {
1302819,
1302820,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: FX"] = {
1302821,
},
["Loasperre"] = {
1302823,
},
["Verderbniseruption"] = {
1302826,
1314158,
},
["[DNT] Visible"] = {
1302830,
},
["[DNT]Fire Venom Orbs"] = {
1302839,
},
["Toxische Verbrennung"] = {
1302842,
1312262,
},
["[DNT] Apply Small Magnet"] = {
1302851,
},
["Schwärender Schnitt"] = {
1302856,
1302865,
1302867,
},
["Loasperre: Halazzi"] = {
1302860,
},
["Loasperre: Akil'zon"] = {
1302861,
},
["Loasperre: Jan'alai"] = {
1302862,
},
["Loasperre: Nalorakk"] = {
1302863,
},
["Durchbohrender Bruch"] = {
1302872,
},
["Los, Maultier!"] = {
1302879,
},
["Giftiges Brüllen"] = {
1302884,
1302914,
1302917,
},
["[DNT] Impotus Cage Despawn"] = {
1302889,
},
["Traditionelles tortollanisches Zelt sammeln"] = {
1302899,
},
["Alten tortollanischen Schriftrollenbehälter sammeln"] = {
1302901,
},
["Blauen Tortollanerwegweiser sammeln"] = {
1302903,
},
["Vergilbter Tanghaufen sammeln"] = {
1302905,
},
["Rustikalen Angelrucksack sammeln"] = {
1302907,
},
["Hängenden vergilbten Tang sammeln"] = {
1302909,
},
["[DNT] Swap Brazier Model to On"] = {
1302912,
},
["Jan'alais Kohlenpfanne entzünden"] = {
1302928,
1308381,
},
["Glänzendes Bollwerk"] = {
1302952,
},
["Zerstörte große Eier zählen"] = {
1302954,
},
["Winderwächter"] = {
1302965,
},
["<DNT> - In warning trigger"] = {
1302967,
},
["Gift melken"] = {
1302969,
1302981,
1302984,
},
["Virulente Spucke"] = {
1302971,
1302972,
1302979,
1302982,
1307408,
1307409,
1307410,
1311997,
1311998,
1311999,
1315298,
},
["josh test"] = {
1302975,
},
["[DNT] Curse of the Isle - Cancel"] = {
1302977,
},
["Beutejagd: Fluch der Insel"] = {
1302988,
},
["[DNT] Cosmetic - Eat Meat"] = {
1303025,
},
["Einnehmen"] = {
1303032,
},
["Push Loot - Treasure Picker [DNT]"] = {
1303035,
},
["[DNT] Dead Civilians"] = {
1303038,
},
["[DNT] Cosmetic - Drink"] = {
1303040,
},
["[DNT] Cosmetic - Right Arm, Head - Eat"] = {
1303041,
},
["12.1 Delves - Ethereals02 - V04 - Boss: Spawn [Area Trigger + FX]"] = {
1303043,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Boss"] = {
1303046,
},
["Giftfall"] = {
1303047,
1303128,
1303442,
1305931,
1305934,
1305938,
1305940,
1306004,
},
["[DNT]Submerge"] = {
1303055,
},
["Jaktus verfluchte Klinge"] = {
1303056,
},
["Jaktus Fluch"] = {
1303058,
},
["Betretet die Arena"] = {
1303061,
},
["[DNT]Emerge"] = {
1303064,
},
["[DNT]Writhe Ready"] = {
1303068,
},
["[DNT] Generic - Cosmic - Void Cosmic Shield"] = {
1303073,
1303074,
},
["The Imposter: Skip Stealth Gauntlet 02 [DNT]"] = {
1303076,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower Chest to Base"] = {
1303080,
},
["Spit out Rewards [DNT]"] = {
1303081,
},
["The Imposter: Skip Stealth Gauntlet 01 [DNT]"] = {
1303084,
},
["Ghostly Mixture [DNT]"] = {
1303088,
},
["Seiten-Ula'tek beschwören"] = {
1303096,
1303099,
1303100,
},
["Der Segen der Insel"] = {
1303107,
},
["Despawn Ula'tek Sides"] = {
1303112,
1303123,
},
["[DNT]Pedestal Stalker Highlight Left"] = {
1303127,
},
["Klasse aktivieren"] = {
1303137,
},
["[DNT]Pedestal Stalker Highlight Right"] = {
1303139,
},
["Stage 02 Ula'tek Rises"] = {
1303143,
},
["Vertrag: Zul'jarras Streitkräfte"] = {
1303144,
1303146,
1303151,
},
["[DNT]Sarcophagus Checker"] = {
1303147,
},
["Verschwinden!"] = {
1303150,
1303152,
1303191,
1303213,
},
["[DNT] Val - Ch1 Q02 - Wave Combat Aura"] = {
1303158,
},
["[DNT] Power Bar Color"] = {
1303167,
1305045,
},
["Göttliche Strahlen"] = {
1303168,
1303169,
1303188,
1313963,
1314098,
1314099,
},
["Vantusrune: Nek'zali die Seelenwinderin"] = {
1303172,
1303180,
},
["Vantusrune: Eingeschlossene Wächter"] = {
1303173,
1303181,
},
["Vantusrune: Tortollanische Entdecker"] = {
1303174,
1303182,
},
["Vantusrune: Vashnik"] = {
1303175,
1303183,
},
["Vantusrune: Sszorak"] = {
1303176,
1303184,
},
["Vantusrune: Vexhul & Ithraz"] = {
1303177,
1303185,
},
["Vantusrune: Zul'jan"] = {
1303178,
1303186,
},
["Vantusrune: Ula'tek"] = {
1303179,
1303187,
},
["Sucht den Sucher am Ufer!"] = {
1303203,
1303206,
},
["Verbrennt Opfergaben"] = {
1303221,
1303225,
},
["Lucas Test Gateway"] = {
1303231,
},
["Mysteriöse Opfergabe"] = {
1303259,
},
["Goldene Zerstörung"] = {
1303267,
1303268,
1303283,
1303288,
},
["[DNT] Time Remaining"] = {
1303277,
},
["Der Pfad der Schlange"] = {
1303279,
},
["[DNT] Timer Removal"] = {
1303281,
},
["Beschleunigender Fluss"] = {
1303284,
},
["Verschleiernder Nebel"] = {
1303285,
},
["KC: Beute"] = {
1303287,
},
["Uralte Maske der Amani"] = {
1303320,
},
["Serpentogenese"] = {
1303330,
1311499,
1311500,
},
["Schädelspalten"] = {
1303337,
1303342,
},
["Venomborne Boss Despawn [DNT]"] = {
1303341,
},
["[DNT] Cosmetic - Fishing"] = {
1303343,
},
["Kosmetisches Seelengefängnis"] = {
1303349,
},
["[DNT] Clear Buffs"] = {
1303352,
},
["Spielzeugschwert von Arathor sammeln"] = {
1303363,
},
["Hängende Koboldkerzen sammeln"] = {
1303370,
},
["Sengendes Gold"] = {
1303372,
1303374,
},
["Giftspucken"] = {
1303375,
1303376,
},
["Stachelbollwerk"] = {
1303378,
1307346,
1307363,
1307538,
},
["[DNT]Hatchling Trigger Aura"] = {
1303384,
},
["[DNT]Hatchling Trigger Aura Right"] = {
1303387,
},
["[DNT]Hatchling Trigger Aura Left"] = {
1303390,
},
["Persönlicher Rekord"] = {
1303395,
},
["Egg Destroyed Cosmetic"] = {
1303398,
},
["Konstruktionsfenster: Festmahle"] = {
1303404,
},
["Herzhaftes Füllhorn der Amani"] = {
1303407,
},
["Herzhafte Sammlung des Loas"] = {
1303408,
},
["Herzhaftes Festmahl des Wissens"] = {
1303409,
},
["Defekt: Geschwächt"] = {
1303410,
},
["Flüssiger Kopf"] = {
1303413,
1311817,
},
["Versteinernder Stich"] = {
1303414,
1303415,
1303416,
1305162,
1305163,
},
["Gemütliches Lagerfeuer"] = {
1303439,
},
["Giftiges Schlitzen"] = {
1303443,
1308546,
},
["Giftschrapnell"] = {
1303452,
1303453,
1303454,
},
["[DNT] Invisible Corruption Source - Spawn"] = {
1303462,
},
["[DNT] Test Transfer 01"] = {
1303463,
},
["[DNT] Test Transfer 02"] = {
1303464,
},
["[DNT] Test Transfer 03"] = {
1303465,
},
["[DNT] Invisible Corruption Source - Spread"] = {
1303466,
},
["Blutgroll"] = {
1303479,
},
["Blutrote Galle"] = {
1303483,
},
["Ätzendes Stampfen"] = {
1303486,
},
["Beschämende Zurschaustellung"] = {
1303494,
},
["Brutaler Stich"] = {
1303496,
},
["Tafeln erscheinen lassen"] = {
1303524,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Stake, Double Beam"] = {
1303527,
},
["Essenzstörung"] = {
1303535,
},
["Immun gegen Rückstoß"] = {
1303536,
},
["Sprungpilze"] = {
1303546,
},
["Giftportal"] = {
1303547,
},
["Flirrende Klingen"] = {
1303548,
},
["Luftsporen"] = {
1303550,
},
["Ula'teks Überzug"] = {
1303581,
1303582,
},
["Haut abwerfen"] = {
1303586,
1303601,
1303611,
1306480,
},
["Wurfhaken der Lichtschmiede"] = {
1303597,
},
["Translokatornetzwerk der Manaschmiede"] = {
1303600,
},
["Portalbrücken"] = {
1303602,
},
["Rissgleitkristalle"] = {
1303604,
},
["Waren des Technomanten"] = {
1303605,
},
["Ensemble: Polierte Rüstung des Beutejägers"] = {
1303606,
},
["Ensemble: Robuste Rüstung des Beutejägers"] = {
1303607,
},
["Ensemble: Geschmeidige Rüstung des Beutejägers"] = {
1303608,
},
["Ensemble: Raffinierte Rüstung des Beutejägers"] = {
1303609,
},
["Toxischer Schoß"] = {
1303620,
1310718,
1310719,
1310736,
1310737,
1310738,
1311881,
},
["[DNT] Maintain Summon: Pamphlet Vehicle"] = {
1303628,
1303629,
},
["Salzige Bestleistung"] = {
1303630,
},
["Stabilen Silbermondkistendeckel sammeln"] = {
1303636,
},
["Geheimnisvollen Kerzenhalter der Sin'dorei sammeln"] = {
1303639,
},
["Vergoldeten Kompass aus Silbermond sammeln"] = {
1303642,
},
["Stabile Silbermondkiste sammeln"] = {
1303645,
},
["Steingeschnitzten Krug der Sin'dorei sammeln"] = {
1303654,
},
["Verziertes Säckchen der Sin'dorei sammeln"] = {
1303657,
},
["Dekorativen Schild des Blutritters sammeln"] = {
1303660,
},
["Hakennetzfalle sammeln"] = {
1303663,
},
["Eierwachstum und Leuchten"] = {
1303668,
},
["Venomous Birthling Cosmetic"] = {
1303675,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Boss, Double Beam"] = {
1303718,
},
["Dreiäugiger Fisch"] = {
1303722,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Stake, Double Beam"] = {
1303723,
},
["[DNT] Venom Snare Channel"] = {
1303725,
},
["Cosmetic Healing Touch Effect (Self)"] = {
1303792,
},
["Cosmetic Healing Touch (Channel)"] = {
1303795,
},
["[DNT] Fire Beam Channel"] = {
1303825,
},
["Schnitzmesser halten"] = {
1303828,
},
["Dreck aufwirbeln"] = {
1303831,
},
["Boden schrubben (mit Bürste + Blasen) (Elf)"] = {
1303850,
},
["[DNT] Frozen Anim Book Read, top only"] = {
1303855,
},
["[DNT] Void Cosmic Shield"] = {
1303888,
},
["[DNT] Lamenting Spirit Phasing"] = {
1303919,
},
["Schattensphäre"] = {
1303935,
},
["Blauer Schattierer"] = {
1303937,
},
["[DNT] Ghostly Shader"] = {
1303949,
},
["Wilde Glocke"] = {
1303951,
},
["Aufgebrachte Bindung"] = {
1303955,
},
["Akraner Schattierer"] = {
1303969,
},
["[DNT] Green Shader"] = {
1303970,
},
["Flag Fishing Daily Blocker [DNT"] = {
1303993,
},
["Gifttornado"] = {
1303995,
},
["Flag Fishing Daily Blocker + Clear All Quests [DNT]"] = {
1304011,
},
["Todeswache"] = {
1304028,
1304030,
},
["Garstige Regeneration"] = {
1304033,
1304498,
1311082,
},
["Gedankenstich"] = {
1304035,
1304040,
},
["Unaussprechliche Schrecken"] = {
1304044,
1304045,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Energized FX"] = {
1304074,
},
["Klassischer Aufziehquaker"] = {
1304105,
},
["Aquatischer Aufziehquaker"] = {
1304106,
},
["Pool Visual Aura"] = {
1304115,
},
["Herstellung"] = {
1304125,
},
["[DNT] Sit + Eat Fish"] = {
1304128,
},
["Lichtkanalisierung"] = {
1304211,
},
["[DNT] Keep Players In Combat"] = {
1304214,
},
["[dnt] gardener loop - spade dig"] = {
1304218,
},
["Arsenal: Verlorene Ausrüstung des Beutesuchers"] = {
1304280,
},
["[DNT] Grid Test Spell"] = {
1304283,
},
["Sarg des königlichen Bediensteten sammeln"] = {
1304312,
},
["Visuelle Aura: Bösartiger Tumor"] = {
1304329,
},
["Giftschrei"] = {
1304373,
1304374,
},
["Blutlose Zurückweisung"] = {
1304378,
},
["Testphasenübergang Unterbrechung 01 -> Phase 02"] = {
1304385,
},
["Arsenal: Verlorene Ausrüstung des Beutejägers"] = {
1304394,
},
["Pestzahn anlocken"] = {
1304469,
},
["[DNT] Reset Totem Interacts Worldstate"] = {
1304476,
},
["Tortollan Eating Fish [DNT]"] = {
1304482,
},
["[DNT]Serpent Ward Aura"] = {
1304486,
},
["[DNT]Blood Beam"] = {
1304501,
},
["Drohende Blüte"] = {
1304543,
1304544,
1304545,
},
["Mätzchen"] = {
1304551,
1304552,
1304553,
1304554,
1304830,
},
["Rasierblätter"] = {
1304556,
1304557,
1323027,
},
["Seelenwinderüberrest"] = {
1304581,
},
["Blöcke erscheinen lassen"] = {
1304621,
1306001,
1307026,
},
["12.1 Delves - Ethereals02 - V04 - Boss: Step Begin"] = {
1304631,
},
["Gerinnend"] = {
1304656,
},
["Himmelblaue Perle"] = {
1304657,
},
["Sündhafte Perle"] = {
1304663,
},
["Bernperle"] = {
1304665,
},
["Fluchgebundene Perle"] = {
1304667,
},
["Verseuchte Perle"] = {
1304670,
},
["Ätzendes Gitternetz"] = {
1304693,
},
["Schuppenbildnis des Beutejägers sammeln"] = {
1304700,
},
["Fangzahnbildnis des Beutejägers sammeln"] = {
1304706,
},
["Fangzahnbüste des Beutejägers sammeln"] = {
1304708,
},
["Schreckensbildnis des Beutejägers sammeln"] = {
1304711,
},
["Schuppenbüste des Beutejägers sammeln"] = {
1304713,
},
["Schreckensbüste des Beutejägers sammeln"] = {
1304715,
},
["Leave Vehicle - Teleport - Cancel Aura [DNT]"] = {
1304728,
1318543,
},
["[DNT] Ancient Foe Slain"] = {
1304739,
},
["Urn Vehicle Visuals [DNT"] = {
1304742,
},
["Unheimliche Kugel"] = {
1304752,
},
["Dreiäugigen Fisch rufen"] = {
1304786,
},
["Side 01"] = {
1304825,
1317236,
},
["Side 02"] = {
1304827,
},
["Sickerndes Stampfen"] = {
1304836,
1304838,
1304839,
},
["Spektrale Arena"] = {
1304852,
1306600,
},
["AI Brains - Attack 1H Breakable (DNT)"] = {
1304855,
},
["Spektrale Gladiatoren"] = {
1304856,
},
["Hash'ey-Abtauchen"] = {
1304891,
},
["Totemischer Nebel"] = {
1304894,
},
["Erscheinen des Hash'ey"] = {
1304896,
},
["Unsichtbarkeit des Hash'ey"] = {
1304904,
},
["Von der Urne Besitz ergreifen"] = {
1304919,
},
["Follow Leaf Trail (DNT)"] = {
1304958,
},
["Korrosion nutzen"] = {
1305026,
},
["[DNT] Miniboss Door Locked FX"] = {
1305060,
},
["[DNT] Miniboss Door Unlocked FX"] = {
1305062,
},
["Geworfenes Gift"] = {
1305066,
1305067,
1305068,
1307347,
1307364,
1307365,
},
["Ruft den Feenrat zusammen"] = {
1305069,
1305073,
1307605,
1307606,
1307607,
1307608,
1307609,
1307610,
},
["Spiritueller Schutz"] = {
1305071,
},
["Distel"] = {
1305074,
1308709,
1308710,
1308712,
},
["Spektrale Winde"] = {
1305075,
},
["Faefeuer"] = {
1305076,
1305078,
1305079,
1329030,
},
["Erwachen der Königin"] = {
1305082,
},
["Brutmeister"] = {
1305084,
},
["Schwester der Ranke"] = {
1305088,
1305089,
1307627,
1307628,
1307629,
},
["Gewölbelauf"] = {
1305107,
},
["Schleimruf"] = {
1305120,
1305121,
1305124,
},
["Ansteckbarer Goldstern"] = {
1305146,
},
["Strahlend vor Stolz"] = {
1305147,
},
["R0CKY-To-Go"] = {
1305148,
},
["Salzig"] = {
1305160,
},
["Gewundener Segen"] = {
1305165,
1305166,
},
["Prof Gear Venom Bonus (DNT)"] = {
1305168,
},
["Fahle Hexenschuppe"] = {
1305199,
},
["Glutroter verzierter Laubtäuscher"] = {
1305204,
},
["Türkisfarbener verzierter Laubtäuscher"] = {
1305206,
},
["Tiefgrüner verzierter Laubtäuscher"] = {
1305207,
},
["Violetter verzierter Laubtäuscher"] = {
1305209,
},
["Erdgeschmiedete Schläge"] = {
1305215,
1305217,
},
["Inspiration der Amani"] = {
1305218,
},
["Ensemble: Gewand des Rabenholdtassassinen"] = {
1305221,
},
["Tektonische Hiebe"] = {
1305223,
1305225,
},
["Magendreher"] = {
1305224,
1305354,
1305378,
1305380,
},
["Ensemble: Gewand des Dornschattenassassinen"] = {
1305229,
},
["Göttliche Macht"] = {
1305230,
},
["Ensemble: Gewand des Blutfangassassinen"] = {
1305231,
},
["Ensemble: Gewand des mondhellen Assassinen"] = {
1305232,
},
["Ensemble: Todesritterrüstung des toxischen Elitegladiators"] = {
1305235,
},
["Ensemble: Dämonenjägerrüstung des toxischen Elitegladiators"] = {
1305236,
},
["Ensemble: Druidenrüstung des toxischen Elitegladiators"] = {
1305237,
},
["Ensemble: Ruferrüstung des toxischen Elitegladiators"] = {
1305238,
},
["Ensemble: Jägerrüstung des toxischen Elitegladiators"] = {
1305239,
},
["Ensemble: Magierrüstung des toxischen Elitegladiators"] = {
1305240,
},
["Ensemble: Mönchsrüstung des toxischen Elitegladiators"] = {
1305241,
},
["Ensemble: Paladinrüstung des toxischen Elitegladiators"] = {
1305242,
},
["Ensemble: Priesterrüstung des toxischen Elitegladiators"] = {
1305243,
},
["Ensemble: Schurkenrüstung des toxischen Elitegladiators"] = {
1305244,
},
["Ensemble: Schamanenrüstung des toxischen Elitegladiators"] = {
1305245,
},
["Ensemble: Hexenmeisterrüstung des toxischen Elitegladiators"] = {
1305246,
},
["Ensemble: Kriegerrüstung des toxischen Elitegladiators"] = {
1305247,
},
["Arsenal: Waffen des toxischen Elitegladiators"] = {
1305248,
},
["Ensemble Stoffrüstung des toxischen Scharmützlers"] = {
1305249,
},
["Ensemble Lederrüstung des toxischen Scharmützlers"] = {
1305250,
},
["Ensemble Kettenrüstung des toxischen Scharmützlers"] = {
1305251,
},
["Ensemble Plattenrüstung des toxischen Scharmützlers"] = {
1305252,
},
["Arsenal: Waffen des toxischen Aspiranten"] = {
1305253,
},
["Ensemble: Todesritterrüstung des toxischen Gladiators"] = {
1305254,
},
["Ensemble: Dämonenjägerrüstung des toxischen Gladiators"] = {
1305255,
},
["Ensemble: Druidenrüstung des toxischen Gladiators"] = {
1305256,
},
["Ensemble: Ruferrüstung des toxischen Gladiators"] = {
1305257,
},
["Ensemble: Jägerrüstung des toxischen Gladiators"] = {
1305258,
},
["Ensemble: Magierrüstung des toxischen Gladiators"] = {
1305259,
},
["Ensemble: Mönchsrüstung des toxischen Gladiators"] = {
1305260,
},
["Ensemble: Paladinrüstung des toxischen Gladiators"] = {
1305261,
},
["Ensemble: Priesterrüstung des toxischen Gladiators"] = {
1305262,
},
["Ensemble: Schurkenrüstung des toxischen Gladiators"] = {
1305263,
},
["Ensemble: Schamanenrüstung des toxischen Gladiators"] = {
1305264,
},
["Ensemble: Hexenmeisterrüstung des toxischen Gladiators"] = {
1305265,
},
["Ensemble: Kriegerrüstung des toxischen Gladiators"] = {
1305266,
},
["Arsenal: Waffen des toxischen Gladiators"] = {
1305267,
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
["Arsenal: Waffen des toxischen Kriegstreibers"] = {
1305272,
},
["[DNT]PTR Spotlight"] = {
1305298,
},
["[DNT]Dummy Despawn Ping"] = {
1305303,
},
["[DNT]Multiple Dummy Aura"] = {
1305326,
},
["[DNT]Place Skull Intro"] = {
1305345,
},
["Geschenk des Giftes"] = {
1305348,
},
["12.1 Delves - TwilightsBlade02 - V02 - Crypt Door: Spawn [FX]"] = {
1305349,
},
["Seelenfangeifer"] = {
1305360,
},
["Seelenfanggift"] = {
1305361,
},
["Arathi Kids Target 02"] = {
1305370,
},
["[DNT]Pedestal Stalker Highlight Intro"] = {
1305373,
},
["Happen verschlingen"] = {
1305374,
},
["Verschlungene Stärke"] = {
1305376,
},
["Ätzender Sturm"] = {
1305382,
1305383,
1305384,
1305385,
1305386,
1305387,
1305404,
1305407,
},
["Nekrotischer Riss"] = {
1305391,
},
["Zwielichtkohlenpfanne sammeln"] = {
1305401,
},
["[DNT]Poison Tornado"] = {
1305406,
},
["Hängelaterne von Sturmbräu sammeln"] = {
1305414,
},
["[DNT] Create Grant Vine Grip Trigger"] = {
1305423,
},
["Leuchtende Anmut"] = {
1305428,
},
["Geläuterten Dracthyrbierkrug sammeln"] = {
1305431,
},
["Geläuterte Goblintasse sammeln"] = {
1305436,
},
["Giftige Geschwindigkeit"] = {
1305440,
},
["Großer Grrloc"] = {
1305612,
},
["Geisterschwingenfreiflug"] = {
1305613,
},
["Verborgener Todeseffekt"] = {
1305626,
},
["[DNT] Horizontal Jump Charge Vis"] = {
1305632,
},
["[DNT] Vertical Jump Charge Vis"] = {
1305636,
1305676,
},
["Gequälter Schrei"] = {
1305650,
},
["[DNT]Defeated Marker"] = {
1305652,
},
["Unterstützungsruf"] = {
1305655,
1305716,
},
["Instabile Giftbeutel"] = {
1305678,
1305710,
1305714,
1305717,
1305720,
},
["Kosmetische Zerstörung"] = {
1305681,
1305685,
},
["[DNT] Transform 12PM_Primitive_Defense_Hammer01"] = {
1305691,
},
["[DNT] Transform 12PH_Opulent_Candelabra02"] = {
1305693,
},
["[DNT] Transform 12BE_BloodElf_Lighting_Candle02"] = {
1305694,
},
["[DNT] Transform 12PH_Folk_Candelabra02"] = {
1305695,
},
["[DNT] Transform 12TR_Amani_Cooking_Pitcher01"] = {
1305696,
},
["Berserkerunterstützung: Teleport V2"] = {
1305707,
},
["Sammlung: Mogumaske"] = {
1305708,
},
["Verzweifeltes Hauen"] = {
1305709,
},
["Mal des dunklen Titanen"] = {
1305711,
},
["Sammlung: Hexenmaske"] = {
1305719,
},
["Unberechenbare Pein"] = {
1305727,
},
["Sammlung: Tol'virmaske"] = {
1305740,
},
["Giftplättchen"] = {
1305741,
1305744,
},
["Sammlung: Monstrositätenmaske"] = {
1305743,
},
["Sammlung: Sha-Maske"] = {
1305746,
},
["Sammlung: Treant-Maske"] = {
1305747,
},
["[DNT] Squirrel Charge"] = {
1305750,
1305751,
1305760,
},
["Ensemble: Montur des Lohenwandlers"] = {
1305755,
},
["Ensemble: Harnisch des Nebelpirschers"] = {
1305756,
},
["Ensemble: Schlachtrüstung des Böenreiters"] = {
1305757,
},
["Ensemble: Kriegsplatte des Schwurträgers"] = {
1305758,
},
["Arsenal: Waffen der Amani"] = {
1305759,
},
["Schutz der Entschlungenen"] = {
1305773,
1305830,
1305837,
1305838,
},
["[DNT] Carry Squirrel Aura"] = {
1305780,
1305807,
},
["Seelensplitterrückerstattung"] = {
1305798,
},
["[DNT] Squirrel Toss"] = {
1305800,
1305809,
},
["[DNT] Squirrel Charge - Pick Up"] = {
1305813,
1305814,
1305815,
},
["[DNT] Force Visible"] = {
1305816,
},
["Blutiger Abstieg"] = {
1305821,
1305822,
1305825,
},
["Doomscale Spawned Fail Stage 02"] = {
1305823,
},
["Gerinnender Blitz"] = {
1305826,
1305832,
1305833,
1307614,
},
["Schlangenstampfen"] = {
1305851,
1305852,
},
["Schattenübel"] = {
1305853,
},
["Explodierendes Übel"] = {
1305854,
},
["Instabile Reinigung"] = {
1305877,
1305878,
1306086,
1308464,
1312967,
1316355,
1316356,
1316357,
},
["Brutplatz für zischende Eier"] = {
1305879,
},
["[DNT] Roar"] = {
1305885,
1305886,
},
["AI Brain - Gnarldin - NPCs Interact: Initiator Behavior (Hufton)"] = {
1305892,
},
["AI Brain - Gnarldin - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1305899,
},
["[DNT] Set Energy to 80"] = {
1305905,
},
["Flüstern von der Andren Seite"] = {
1305910,
},
["AI Brain - Gnarldin - NPCs Interact - Initiator: Submerge and AI Advert"] = {
1305925,
},
["[DNT] Large Rock Interact [1]"] = {
1305929,
},
["[DNT] Soulcoil FX - Uncoiling"] = {
1305932,
},
["Bluthungrige Brut"] = {
1305933,
},
["[DNT] Large Rock Interact [2]"] = {
1305935,
},
["Schattenwirbelwind"] = {
1305945,
},
["Vergessenes Andenken"] = {
1305951,
},
["Ensemble: Winterliches Hexenkerzenensemble"] = {
1305953,
},
["Banner der Kinder von Ula'tek"] = {
1305961,
},
["[DNT] Out of Combat AreaTrigger Aura"] = {
1305970,
},
["[DNT] Out of Combat Boulder Toss Periodic Aura"] = {
1305971,
},
["Triefende Grundel"] = {
1305972,
1305984,
},
["Kichernder Schädel"] = {
1305973,
1305985,
},
["Grotesker Stör"] = {
1305975,
1305986,
},
["Vieläugige Flunder"] = {
1305976,
1305987,
},
["Nebulöse Leerenkerne"] = {
1305977,
},
["Zweiköpfiger Schnepfenfisch"] = {
1305978,
1305988,
},
["Abscheulicher Seeteufel"] = {
1305979,
1305989,
},
["Zeichen der Drachenschwärme"] = {
1305981,
},
["Ensemble: Moosiges Hexenkerzenensemble"] = {
1306002,
},
["Symbol von Halazzi, Loa der Jagd sammeln"] = {
1306005,
},
["Ensemble: Mondbeschienenes Hexenkerzenensemble"] = {
1306009,
},
["[DNT] Uncoiling"] = {
1306010,
},
["[DNT] Soul Transfer"] = {
1306012,
},
["Ensemble: Scharlachrotes Hexenkerzenensemble"] = {
1306013,
},
["test proc spell"] = {
1306018,
},
["Ensemble: Herbstliches Hexenkerzenensemble"] = {
1306025,
},
["Verklumpte Asteroidea einsammeln"] = {
1306027,
},
["Ritualkerze des Seelenwinders sammeln"] = {
1306029,
},
["Briefkasten der verirrten Entdecker sammeln"] = {
1306032,
},
["Giftzahnquell sammeln"] = {
1306036,
},
["Goldene Bezwingertrophäe für den Giftigen Abgrund sammeln"] = {
1306039,
},
["Argentumbezwingertrophäe für den Giftigen Abgrund sammeln"] = {
1306041,
},
["Strahlende Bezwingertrophäe für den Giftigen Abgrund sammeln"] = {
1306043,
},
["Säule der Gewundenen Insel sammeln"] = {
1306045,
},
["Ensemble: Errötendes Hexenkerzenensemble"] = {
1306050,
},
["[DNT] Pathway Visual"] = {
1306066,
},
["Felsbrocken fallen lassen"] = {
1306071,
1311720,
1311721,
},
["Wilder Flügelschlag"] = {
1306074,
},
["Isolierte Implosion"] = {
1306077,
1309532,
1309535,
},
["[DNT] Fairy Controller"] = {
1306091,
},
["Erneuerter Elan"] = {
1306118,
},
["Kalzifizierte Leiche"] = {
1306119,
1318329,
},
["Fisch suchen"] = {
1306122,
},
["Titel: Getreue(r) des Lichts"] = {
1306123,
1307647,
},
["Ping - Emporstoßen entfernen"] = {
1306130,
},
["Nekrotischer Boden"] = {
1306135,
},
["[DNT] Orweyna Grant EAB"] = {
1306146,
1306148,
1306149,
},
["Göttliche Macht: Sturm"] = {
1306159,
},
["AI Brain - Gnarldin, Boar - SpellVisual: EmoteWork w/ Dust Cloud"] = {
1306163,
},
["[DNT] GI Message Cleansing Complete"] = {
1306176,
},
["Ping Ritual Bunny [DNT]"] = {
1306179,
},
["[DNT] Playing"] = {
1306184,
1306188,
1306189,
1306190,
1306191,
},
["Despawn Ritual Bunny Clone [DNT]"] = {
1306187,
},
["Felszertrümmerung"] = {
1306192,
},
["[DNT] Trigger Orweyna VO Encounter Fail"] = {
1306196,
},
["Schlängelbiss"] = {
1306197,
},
["[DNT] Trigger Orweyna VO Player Killed"] = {
1306198,
},
["[DNT] Sounding"] = {
1306215,
1306238,
},
["Gierschlund"] = {
1306226,
1306227,
1306307,
1306330,
1306345,
},
["Ausstoßender Verfall"] = {
1306231,
1306233,
1306244,
1306254,
1306261,
},
["Not USED"] = {
1306236,
},
["[DNT] Find Walkable Pup - Perm"] = {
1306255,
},
["Echo von Azta'rec beschwören"] = {
1306256,
},
["Kulzis Anmut"] = {
1306259,
1306260,
},
["Reichweite des Skalierungsmodifikators"] = {
1306263,
},
["Säule des Reißzahnaltars sammeln"] = {
1306276,
},
["Schwere Schritte"] = {
1306278,
1306279,
},
["Neue Gifte"] = {
1306290,
},
["[DNT] Pong"] = {
1306296,
},
["[DNT] Doorway"] = {
1306302,
},
["Gefräßig"] = {
1306308,
},
["[DNT] Bone Pile Boundary Trigger"] = {
1306313,
},
["Ensemble: Gewandung des giftverfluchten Drachenfalken"] = {
1306321,
},
["Eier der zentralen Plattform zerstören"] = {
1306334,
},
["[DNT] Talking - Stage 02"] = {
1306343,
},
["Fäulnisexplosion"] = {
1306347,
},
["Nicht stehen"] = {
1306348,
},
["Ensemble: Gewand des giftverfluchten Luchses"] = {
1306354,
},
["Ensemble: Schuppenrüstung des giftverfluchten Adlers"] = {
1306355,
},
["Ensemble: Schutz des giftverfluchten Bären"] = {
1306358,
},
["Denkt nach"] = {
1306360,
},
["Von der Schale Besitz ergreifen"] = {
1306365,
},
["Bowl Vehicle Visuals [DNT"] = {
1306367,
},
["Ausguss"] = {
1306372,
},
["Spill [UNUSED]"] = {
1306377,
},
["Aufkommender Hunger"] = {
1306382,
1306383,
},
["Fettiges Jungtier"] = {
1306387,
1306388,
},
["Fettiges Ei"] = {
1306389,
1316950,
},
["Schmierige Hände"] = {
1306393,
},
["Erfolg begonnen"] = {
1306395,
},
["Disharmonisches Feuer"] = {
1306413,
1306414,
1306415,
},
["Quest \"Prismatisches Potenzial\" abgeschlossen"] = {
1306427,
},
["[DNT] Ghostly Visage"] = {
1306435,
},
["Von der Fackel Besitz ergreifen"] = {
1306436,
},
["Torch Vehicle Visuals [DNT"] = {
1306439,
},
["Verschollene tortollanische Schriftrolle sammeln"] = {
1306457,
},
["[DNT] Talking - Stage 03"] = {
1306479,
},
["[DNT] Talking - Stage 04"] = {
1306481,
},
["Verhexen: Drachenfalke"] = {
1306489,
1306491,
1307029,
},
["Kiefer aus Zul'Aman sammeln"] = {
1306493,
},
["Gleve des Amanischmiedemeisters sammeln"] = {
1306496,
},
["Ständer des Amanischmiedemeisters sammeln"] = {
1306497,
1306559,
},
["Verzauberte Immersangforelle sammeln"] = {
1306500,
},
["Gewundenen Amaniwurfhaken sammeln"] = {
1306501,
1306566,
},
["Feine Flasche des Kapitäns sammeln"] = {
1306502,
},
["Ätherlichtfeldlampe sammeln"] = {
1306503,
1306570,
},
["Durchdringenden Amanilapis sammeln"] = {
1306504,
1306574,
},
["Beschriftetes Wandbild der Amani sammeln"] = {
1306505,
},
["Gemeißelte Schrifttafel der Amani sammeln"] = {
1306506,
1309662,
},
["Lodernden Amanigranat sammeln"] = {
1306507,
1309668,
},
["Gespannten Schlangenhautständer sammeln"] = {
1306509,
1306587,
},
["Präparierten Moby sammeln"] = {
1306510,
1306589,
},
["Gerollte Bettwäsche sammeln"] = {
1306511,
},
["Tortollanischen Schulterbeutel sammeln"] = {
1306512,
1306595,
},
["[DNT] Increase Drumming"] = {
1306548,
1306593,
},
["[DNT] Er'inye Quest Complete"] = {
1306552,
1306577,
},
["Dekorativen Speer des Amanischmiedemeisters sammeln"] = {
1306554,
},
["Ersatzgiftspritzer sammeln"] = {
1306557,
},
["Raffinierte Hexmaske sammeln"] = {
1306561,
},
["Verzauberten Leerenbrunnenfisch sammeln"] = {
1306564,
},
["Buddelschiff der Prachtmeers sammeln"] = {
1306568,
},
["Deckenrolle der Zwielichtklinge sammeln"] = {
1306591,
},
["Schillernden Amaniperidot sammeln"] = {
1306598,
},
["Arsenal: Giftverfluchte Waffen"] = {
1306601,
},
["[DNT] Trigger Liadrin VO Ssscavenging"] = {
1306602,
},
["[DNT] Trigger Liadrin VO Fetid Roar"] = {
1306606,
},
["[DNT] Trigger Liadrin VO Regurgitate"] = {
1306612,
},
["[DNT] Trigger Liadrin VO Triple Shot"] = {
1306614,
},
["[DNT] Trigger Liadrin VO Encounter Failure"] = {
1306615,
},
["[DNT] Trigger Liadrin VO Encounter Success"] = {
1306616,
},
["[DNT] Trigger Liadrin VO Aggro"] = {
1306617,
},
["[DNT] Trigger Liadrin VO Player Killed"] = {
1306621,
},
["Perfektionierte Guillotine"] = {
1306624,
},
["Lila Behausungsfarbstoff"] = {
1306629,
},
["Giftverfluchtes Fragment"] = {
1306630,
},
["12.1 Ulatek - L01 - Ground Pearl - Aura"] = {
1306633,
},
["Giftzahnexplosion"] = {
1306639,
},
["Schwarzer Behausungsfarbstoff"] = {
1306642,
},
["Schlange besiegt"] = {
1306643,
},
["[DNT]Zul'jan Transform"] = {
1306649,
},
["[DNT]Zul'jan Transform Amani Nuke"] = {
1306652,
},
["Naj'kulas Amulett"] = {
1306654,
1306655,
1306656,
},
["[DNT] Boss 2 Trash Event Boss Invisible Cosmetic"] = {
1306658,
},
["[DNT] Boss 2 Trash Event Count Defeated Snakes"] = {
1306659,
},
["Spinning Weapon VFX"] = {
1306670,
1306671,
},
["Wellenrufen"] = {
1306673,
1306674,
1309613,
},
["Stampfdetektor"] = {
1306688,
1310034,
1311983,
},
["Ula'tuk"] = {
1306694,
},
["Tinktur des Tortollanerreisenden"] = {
1306702,
},
["Truhe des Tortollanerreisenden"] = {
1306703,
},
["Kompaktes Kochfeuer"] = {
1306704,
},
["Halbschalenfeuertopf"] = {
1306705,
},
["Uralte Erinnerungen an das Meer"] = {
1306706,
},
["Seeglasschmuckstück"] = {
1306707,
},
["Seeglaslaternenpfahl"] = {
1306708,
},
["Leeren tortollanischen Präsentationsständer sammeln"] = {
1306709,
1307963,
},
["Tortollanischer Präsentationsständer des Apothekers"] = {
1306710,
},
["Tortollanischer Präsentationsständer des Steinmetzen"] = {
1306711,
},
["Tortollanischer Präsentationsständer des Sammlers"] = {
1306712,
},
["Seeledersack"] = {
1306713,
},
["Seelederbeutel"] = {
1306714,
},
["Tortollanisches Segeltuchzelt"] = {
1306715,
},
["Tortollanisches Geschäftsbuch"] = {
1306716,
},
["Hextrollmaskenfragmente kombinieren"] = {
1306733,
},
["Wandbild \"Beschwörung von Ula'tek\" sammeln"] = {
1306738,
},
["[DNT]Mor'zahi Possession"] = {
1306741,
1306745,
},
["Heimtückisches Totem"] = {
1306746,
1306818,
1306819,
1306820,
},
["[DNT]Iku Transform"] = {
1306747,
},
["[DNT]Cover Despawn"] = {
1306748,
1306752,
},
["[DNT] Increase Max Health"] = {
1306766,
1308849,
},
["Teetasse der K'areshi sammeln"] = {
1306767,
},
["Steinkelch der Draenei sammeln"] = {
1306771,
},
["Gelegeportal"] = {
1306774,
},
["Sprungansturm zu Punkt"] = {
1306782,
},
["[DNT]Beams To Coffins"] = {
1306791,
},
["Blauer Behausungsfarbstoff"] = {
1306796,
},
["Brauner Behausungsfarbstoff"] = {
1306797,
},
["Grüner Behausungsfarbstoff"] = {
1306799,
},
["Orangener Behausungsfarbstoff"] = {
1306801,
},
["Roter Behausungsfarbstoff"] = {
1306802,
},
["Weißer Behausungsfarbstoff"] = {
1306803,
},
["Gelber Behausungsfarbstoff"] = {
1306804,
},
["Halazzis Siegel"] = {
1306805,
1313741,
},
["Nalorakks Siegel"] = {
1306806,
1313739,
},
["[DNT] Punch Tree"] = {
1306807,
},
["Jan'alais Siegel"] = {
1306808,
1313724,
},
["[DNT]Mummy Spawning"] = {
1306809,
},
["Aufkommender Sturm"] = {
1306822,
},
["Erholung der Winde"] = {
1306823,
},
["Hervorbrechende Explosion"] = {
1306830,
1306831,
},
["Wandbild \"Zorn der Gefesselten\" sammeln"] = {
1306832,
},
["Instabile Leerenenergie"] = {
1306834,
1306842,
1306843,
1306867,
},
["Wandbild \"Der Hunger erwacht\" sammeln"] = {
1306839,
},
["Totemisches Ritual"] = {
1306844,
},
["Muschelhetzer"] = {
1306848,
1306849,
1306850,
1306851,
},
["Toxische Woge"] = {
1306852,
1306853,
},
["Trank der giftigen Rückkehr"] = {
1306865,
1307435,
},
["Befall der Leere"] = {
1306869,
1307016,
},
["Zerfledderte tortollanische Schriftrolle"] = {
1306870,
},
["[DNT]Player leave combat trigger"] = {
1306874,
},
["[DNT] Circle Aura"] = {
1306882,
},
["[DNT]Zul'jan Ritual"] = {
1306883,
},
["[DNT]Amani Sacrifice"] = {
1306884,
1306885,
},
["Goldhain"] = {
1306886,
},
["[DNT]Zul'jan Sacrifice Nova"] = {
1306887,
},
["Phase 2 Ende"] = {
1306904,
},
["Unterstadt"] = {
1306910,
1322545,
1322546,
},
["[DNT] Afflicted Soul Push Loot"] = {
1306917,
},
["[DNT] Tormented Soul Push Loot"] = {
1306918,
},
["[DNT] Drum Sound"] = {
1306921,
},
["Lager in Silbermond errichten"] = {
1306929,
},
["Silbermonds Vergangenheit gedenken"] = {
1306938,
},
["Prestigeträchtiges Banner des toxischen Champions"] = {
1306978,
},
["[DNT] Earth Empower Beam to Shaman"] = {
1306986,
},
["Dunkles Beschwören"] = {
1306990,
},
["[DNT] Summon Secret Souvenir 26"] = {
1306995,
},
["Kleiner Fisch"] = {
1306999,
1307046,
},
["SCHWÄRME!"] = {
1307010,
},
["[DNT] Masked"] = {
1307012,
},
["Elite-Aqir"] = {
1307015,
},
["Netzweber"] = {
1307017,
},
["[DNT]Orweyna Transform"] = {
1307034,
},
["Geistergeburtseffekte"] = {
1307041,
},
["[DNT] Melee Damage Down"] = {
1307064,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Right: Periodic"] = {
1307069,
},
["Scharfe Würze"] = {
1307078,
},
["Waffen plündern"] = {
1307085,
},
["Groß werden"] = {
1307087,
1307092,
},
["Todesschutzhieb"] = {
1307088,
},
["Gewicht der Gier"] = {
1307091,
},
["[DNT] Stir Pot"] = {
1307094,
},
["Zerschmetternde Himmel"] = {
1307102,
1307108,
1307113,
1307142,
1307150,
},
["Große giftige Infusion"] = {
1307114,
1307115,
},
["Tal der Transformation"] = {
1307117,
},
["Verrottende Klaue"] = {
1307119,
1307120,
},
["Granatenwurf"] = {
1307121,
1307126,
1307128,
1307137,
1309741,
},
["Kobras beschwören"] = {
1307122,
1307147,
},
["Zähe Explosion"] = {
1307134,
1307138,
1307146,
},
["Spektrale Echos"] = {
1307139,
1307143,
},
["Eifer des Raubtiers"] = {
1307141,
},
["Jeytha Dummy 02 (DNT)"] = {
1307149,
},
["Labyrinth Seamless Transfer Screen Effect (DNT)"] = {
1307158,
},
["Gewichtige Texte"] = {
1307164,
1307180,
},
["Fangzahnfächer"] = {
1307169,
1307280,
},
["Ermüdendes Geschwurbel"] = {
1307194,
1307196,
},
["Prägung des Erdgebundenen"] = {
1307202,
1307205,
},
["[DNT] Candle"] = {
1307219,
1307651,
},
["Cosmetic Holy Healing Touch Effect (Self)"] = {
1307249,
},
["Vergeltender Schlag"] = {
1307281,
},
["Leerenschleiervernichtung"] = {
1307283,
1307323,
},
["Leyserstrahl"] = {
1307304,
1307422,
1307434,
},
["Seelenwinderschädel sammeln"] = {
1307311,
},
["Seelenwinderkiefer sammeln"] = {
1307313,
},
["Altar der Korrosion sammeln"] = {
1307326,
},
["Ki'clak"] = {
1307328,
},
["Eingesponnenes Gesicht"] = {
1307353,
},
["Trigger Jeytha 02"] = {
1307355,
},
["MACHT ES WEG!"] = {
1307357,
},
["Schreit einfach"] = {
1307360,
},
["Raubtierinstinkte"] = {
1307361,
},
["Netzweben"] = {
1307368,
},
["Leck"] = {
1307374,
1307378,
1307380,
1307381,
},
["[DNT] Ignited"] = {
1307377,
},
["Fackel anzünden"] = {
1307379,
},
["Warteschlange für Das Herz von Ula'tek"] = {
1307382,
},
["Brüten"] = {
1307407,
1307412,
},
["[DNT] Taplist Participant Ping"] = {
1307413,
},
["[DNT] Nearby Players are Active"] = {
1307414,
1307415,
},
["Vollständig bezahlt"] = {
1307424,
},
["[DNT] Fare Paid - Hub"] = {
1307429,
},
["Hitziger Ansturm"] = {
1307438,
1307539,
1307540,
1307542,
1307550,
1312370,
1312371,
1312372,
1312373,
1312374,
},
["Militante Phalanx"] = {
1307440,
1308807,
1320422,
1320468,
1320886,
},
["Hymne der Unverwüstlichen"] = {
1307441,
1307522,
1307523,
1307524,
1307525,
1307528,
},
["Heimtückischer Giftstein"] = {
1307442,
},
["Giftige Geburt"] = {
1307444,
1311917,
},
["[DNT] Fare Paid - East"] = {
1307456,
},
["Erfolg aktivieren"] = {
1307458,
},
["[DNT] Fare Paid - Center"] = {
1307459,
},
["Kristallglas |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a aufbereiten"] = {
1307462,
},
["Dämmerschleierstein |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a aufbereiten"] = {
1307466,
},
["[DNT] Amani Windcaller Crouching"] = {
1307472,
},
["[DNT] Spiritwalk Cosmetic Ping"] = {
1307477,
},
["12.1.5 Labyrinth - Breakable - Ice Wall - ZGS"] = {
1307495,
},
["Herausschneiden"] = {
1307498,
},
["Eiswall brechen"] = {
1307533,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Spawn [FX]"] = {
1307534,
},
["[DNT] Puck Root"] = {
1307541,
},
["Brennende Maske"] = {
1307545,
1307548,
},
["Geisterstöße"] = {
1307557,
1307563,
1307588,
1307595,
1307596,
},
["[DNT] Convert Water to Corruption"] = {
1307559,
},
["Massenvergiftung"] = {
1307567,
},
["Seelenwinderbarriere"] = {
1307578,
1307650,
},
["Gefiederte Glocke"] = {
1307581,
1307582,
},
["Sengende Spucke"] = {
1307600,
1307603,
},
["Entwickelt"] = {
1307602,
},
["Giftige Schale"] = {
1307612,
1307613,
1307617,
},
["Trophäe des Aqirjägers sammeln"] = {
1307620,
},
["Zuckende Eier"] = {
1307633,
},
["[DNT]Kings' Rest Teleport To Entrance"] = {
1307634,
},
["Giftiger Spritzer"] = {
1307635,
},
["Harmlos"] = {
1307636,
},
["Einfluss der Nemesis"] = {
1307638,
},
["Latenter Läuterer"] = {
1307640,
1307641,
1307767,
},
["[DNT] Energy Generation"] = {
1307642,
1307708,
},
["Störender Einfluss"] = {
1307643,
1309811,
},
["(DNT) Vaults of Atal'Utek"] = {
1307645,
},
["Klinge der Matriarchin der Blutritter"] = {
1307646,
},
["[DNT]Check encounter"] = {
1307648,
},
["AI Brain - Ula'tek, T3 - Spell Visual: Sleep"] = {
1307681,
},
["Skeleton Pirate Name Override [DNT]"] = {
1307682,
1307683,
1307684,
1307685,
1307686,
1307687,
},
["12.1 Delves - TwilightsBlade01 - V04 - Oddball Ingredient, Fish: Summon"] = {
1307688,
},
["12.1 Delves - TwilightsBlade01 - V04 - Oddball Ingredient, Banana: Summon"] = {
1307691,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Throw Ingredient, Banana"] = {
1307692,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Throw Ingredient, Fish"] = {
1307695,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Fish"] = {
1307705,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Banana"] = {
1307706,
},
["[DNT] Energy Nil"] = {
1307709,
},
["[DNT] Play Music"] = {
1307744,
1308015,
1308016,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Poison"] = {
1307756,
},
["Ausbildungsgelände der Arena"] = {
1307766,
},
["Push Actionset - Send Event [DNT"] = {
1307769,
},
["Holster der scharfen Axt"] = {
1307775,
1307776,
1307781,
},
["[DNT] Invisible Relocate"] = {
1307777,
1307783,
},
["Dunkle Übertragung"] = {
1307795,
},
["Jeytha Dummy 03 (DNT)"] = {
1307821,
},
["Giftige Jagd"] = {
1307823,
},
["Überfließende Flüchtigkeit"] = {
1307833,
},
["Quirli"] = {
1307843,
},
["Jeytha Dummy 04 (DNT)"] = {
1307844,
},
["Kleine Holzbodenfliese sammeln"] = {
1307851,
},
["Große Holzbodenfliese sammeln"] = {
1307853,
},
["Kleine dreieckige Holzfliese sammeln"] = {
1307855,
},
["Große dreieckige Holzfliese sammeln"] = {
1307857,
},
["Hohe runde Holzsäule sammeln"] = {
1307859,
},
["Kurze runde Holzsäule sammeln"] = {
1307861,
},
["Kurze eckige Holzsäule sammeln"] = {
1307863,
},
["Hohe eckige Holzsäule sammeln"] = {
1307865,
},
["Kleine Holzwandfliese sammeln"] = {
1307867,
},
["Große Holzwandfliese sammeln"] = {
1307869,
},
["Breite Holztreppe sammeln"] = {
1307871,
},
["Holzwendeltreppe sammeln"] = {
1307873,
1323264,
},
["Pfeilgiftfrosch"] = {
1307875,
},
["Weltquests der Gewundenen Insel"] = {
1307877,
},
["Ritualfehler"] = {
1307878,
},
["Tortollan Endeavor [DNT]"] = {
1307884,
},
["Kobold Endeavor [DNT]"] = {
1307886,
},
["Gefräßiges Stampfen"] = {
1307894,
1307899,
1307915,
1310413,
},
["[DNT] Uncoiling Energy - Rite Controller"] = {
1307898,
},
["Kerzenmacher des Hasenbaus"] = {
1307900,
},
["Koboldgrabding"] = {
1307901,
},
["Kesselgemisch"] = {
1307902,
},
["Koboldsitzding"] = {
1307903,
},
["Flackerndes Flackerlicht"] = {
1307904,
},
["Kleine Kerze des Hasenbaus"] = {
1307905,
},
["Giftverfluchter kritischer Trefferwert"] = {
1307906,
1307910,
1317036,
},
["Mittelgroße Kerze des Hasenbaus"] = {
1307907,
},
["Große Kerze des Hasenbaus"] = {
1307908,
},
["Große Dreidochtkerze des Hasenbaus"] = {
1307909,
},
["Kerzenkäfig"] = {
1307911,
},
["Heißer Koboldschatz"] = {
1307912,
},
["Klobige Koboldkobude"] = {
1307913,
},
["Wohnliche Koboldkiste"] = {
1307914,
},
["Langdochtseil"] = {
1307917,
},
["Herabhängendes Langdochtseil"] = {
1307918,
},
["Hängendes Langdochtseil"] = {
1307920,
},
["Giftverfluchte Meisterschaft"] = {
1307922,
1307923,
},
["Buch der Geschichtenzeit"] = {
1307925,
},
["Giftverfluchtes Tempo"] = {
1307927,
1307928,
},
["Stoffmurloc"] = {
1307929,
},
["Stoffmurloc weitergeben"] = {
1307930,
1307932,
},
["Erfreut"] = {
1307934,
},
["[DNT] Check Cultists"] = {
1307935,
},
["[DNT] Missed"] = {
1307937,
},
["[DNT] Cosmetic FX"] = {
1307938,
},
["Tortollanisches Segeltuchzelt sammeln"] = {
1307947,
},
["Tortollanische Gelehrtentasche sammeln"] = {
1307950,
},
["Seeledersack sammeln"] = {
1307953,
},
["Tortollanischen Präsentationsständer des Sammlers sammeln"] = {
1307955,
},
["Tortollanischen Präsentationsständer des Steinmetzen sammeln"] = {
1307957,
},
["Tortollanischen Präsentationsständer des Apothekers sammeln"] = {
1307960,
},
["Seeglaslaternenpfahl sammeln"] = {
1307965,
},
["Seeglasschmuckstück sammeln"] = {
1307968,
},
["Uralte Erinnerungen an das Meer sammeln"] = {
1307970,
},
["Halbschalenfeuertopf sammeln"] = {
1307972,
},
["Kompaktes Kochfeuer sammeln"] = {
1307974,
},
["Truhe des Tortollanerreisenden sammeln"] = {
1307976,
},
["Tinktur des Tortollanerreisenden sammeln"] = {
1307978,
},
["Kerzenmacher des Hasenbaus sammeln"] = {
1307980,
},
["Koboldgrabding sammeln"] = {
1307982,
},
["Koboldsitzding sammeln"] = {
1307984,
},
["Flackerndes Flackerlicht sammeln"] = {
1307986,
},
["Kleine Kerze des Hasenbaus sammeln"] = {
1307988,
},
["Mittelgroße Kerze des Hasenbaus sammeln"] = {
1307990,
},
["Große Kerze des Hasenbaus sammeln"] = {
1307992,
},
["Große Dreidochtkerze des Hasenbaus sammeln"] = {
1307994,
},
["Kerzenkäfig sammeln"] = {
1307996,
},
["Heißen Koboldschatz sammeln"] = {
1307998,
},
["Klobige Koboldkobude sammeln"] = {
1308000,
},
["Wohnliche Koboldkiste sammeln"] = {
1308002,
},
["Langdochtseil sammeln"] = {
1308004,
},
["Herabhängendes Langdochtseil sammeln"] = {
1308006,
},
["Hängendes Langdochtseil sammeln"] = {
1308008,
},
["Abdumatis Belobigung"] = {
1308010,
},
["Glatter und glitschiger Gralstein"] = {
1308012,
},
["25-Kilo-Mitternachtslachs"] = {
1308013,
},
["Verrottende Leerenflosse"] = {
1308014,
},
["Massenreife"] = {
1308036,
1308037,
1308038,
},
["Schlängelndes Gelege"] = {
1308039,
1308040,
1308391,
},
["[DNT] Cursed Curios - Scenario Entry - Scourge"] = {
1308062,
},
["Geballter Stoß"] = {
1308064,
1308078,
1320438,
},
["Jeytha Dummy 05 (DNT)"] = {
1308072,
},
["[DNT] Cursed Curios - Scenario Entry - Void"] = {
1308073,
},
["Jeytha Dummy 06 (DNT)"] = {
1308077,
},
["Gräber der Aqir"] = {
1308083,
},
["Summon Affixes (DNT)"] = {
1308086,
},
["Zorn des Wächtergeists"] = {
1308093,
1308125,
1308437,
1308479,
1308639,
},
["Vergifteter fieser Trick"] = {
1308100,
},
["[DNT] Cursed Curios - Scenario Entry - Nerubian"] = {
1308112,
},
["Repeatable Treasure - Cover Spell [DNT"] = {
1308115,
},
["[DNT] Screen Effect - Nerubians"] = {
1308119,
},
["Affix-Bestimmer"] = {
1308126,
},
["Test Fire Dest Cone"] = {
1308134,
},
["Test Fire Target Cone"] = {
1308135,
},
["Eingesponnene Feinde"] = {
1308139,
},
["Zytotoxin"] = {
1308148,
},
["Jeytha Dummy 07 (DNT)"] = {
1308150,
},
["Traummedium"] = {
1308176,
},
["[DNT] Cursed Curios - Scenario Entry - Dragonkin"] = {
1308260,
},
["(DNT)"] = {
1308262,
},
["[DNT] Cursed Curios - Scenario Entry - Old Gods"] = {
1308274,
},
["Braufestkiste sammeln"] = {
1308292,
},
["Traditionelle Flagge des Braufests sammeln"] = {
1308294,
},
["Braufestzaun sammeln"] = {
1308296,
},
["Braufestzaunpfahl sammeln"] = {
1308298,
},
["Hängenden Braufestkranz sammeln"] = {
1308300,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, A"] = {
1308305,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, B"] = {
1308306,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, C"] = {
1308307,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, D"] = {
1308308,
},
["Vergeltende Bosheit"] = {
1308311,
1308321,
1308323,
},
["Ping Reset to Trapped Spirits on Boss Despawn [DNT]"] = {
1308312,
},
["Ping Reset to Trapped Thaze'ala on Boss Despawn [DNT]"] = {
1308313,
},
["Ping Reset to Dead Phase 1 Boss on Phase 2 Boss Despawn [DNT]"] = {
1308314,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, Event"] = {
1308315,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, Periodic"] = {
1308316,
},
["[DNT] Destroy Water and Corruption"] = {
1308322,
},
["12.1 Delves - Fungarians03 - V04 - Altar, Dupe: Area Trigger, Periodic > Targeting > Missile"] = {
1308331,
},
["[DNT] Holiday - Outfit"] = {
1308347,
},
["Die Brut aufwecken"] = {
1308355,
1308356,
1308481,
1308482,
},
["Blutbischof"] = {
1308368,
1322480,
1329151,
},
["Innere Explosion"] = {
1308385,
1308386,
1308389,
},
["Phasenverlorener Raketenrucksack des Rostbolzens"] = {
1308395,
},
["Dem Ruf gefolgt"] = {
1308399,
1308647,
},
["Jetpack (With Flames - Cast From Vehicle)"] = {
1308407,
},
["Abbrechen: Jetpack"] = {
1308408,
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
["[DNT]Zul'jan Jump Charge"] = {
1308428,
1308431,
1308436,
},
["Ausbildungsgeländequest"] = {
1308434,
1308654,
},
["[DNT]Malacrass Intro"] = {
1308443,
},
["[DNT]Malacrass Transform"] = {
1308444,
},
["Empfänger"] = {
1308448,
1308653,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Missile"] = {
1308498,
},
["[DNT] Amani Exile's Words"] = {
1308500,
},
["[DNT] Worn Tablet"] = {
1308501,
},
["[DNT] Abandoned Tablet"] = {
1308502,
},
["Verfluchen!"] = {
1308503,
},
["[DNT] Message in a Bottle"] = {
1308504,
},
["[DNT] Oily Black Stone"] = {
1308505,
},
["[DNT] Forum Rules"] = {
1308506,
},
["[DNT] Survival Journals"] = {
1308507,
},
["[DNT] Zandalari Logbook"] = {
1308508,
},
["[DNT] Profaned Plaque"] = {
1308509,
},
["Überzogene Schneide"] = {
1308512,
1308518,
},
["Wilder Wächtergeist"] = {
1308522,
},
["[DNT] Ral'kala Treasure Table Push"] = {
1308525,
},
["Ausgestoßener Fluch"] = {
1308538,
1308549,
1308566,
},
["[DNT] Push Action Set Check"] = {
1308541,
1308545,
},
["Die Grube des Gemetzels"] = {
1308544,
},
["Fluch absorbieren"] = {
1308552,
},
["[DNT] Normal + Hard Unlock"] = {
1308554,
},
["Schattensplitterbruchstück"] = {
1308559,
1308745,
},
["Anim Replace - State_Ready1H"] = {
1308575,
},
["[DNT] Boss 2 Trash Creatures Stop Fighting WS"] = {
1308579,
},
["Entschlungener Zorn"] = {
1308583,
1308711,
},
["Trank des flüssigen Untodes"] = {
1308590,
1308593,
1308594,
},
["Schadensverringerung des Weltbosses"] = {
1308596,
1308726,
},
["Ein uralter Frost"] = {
1308598,
},
["[DNT] Eat Heart"] = {
1308606,
},
["Juwelen erscheinen lassen"] = {
1308613,
},
["Belebende Kälte"] = {
1308624,
},
["Riesenwuchs - 300%"] = {
1308642,
},
["Wurzelbindung des Blutbohrers"] = {
1308655,
},
["Wärme von Jan'alai"] = {
1308662,
},
["Blut der Alten"] = {
1308670,
1316679,
},
["Finsternisfragment"] = {
1308671,
1308672,
1308673,
1308674,
1314849,
},
["Verlorener Glanz"] = {
1308675,
},
["Verfluchtes Abzeichen der Seelenwinder"] = {
1308693,
},
["Entkräftende Kälte"] = {
1308699,
},
["Geisterkohl"] = {
1308717,
},
["Gut ausgeruht"] = {
1308719,
},
["Ansturm des Wurzelzorns"] = {
1308722,
1308737,
1308747,
},
["Schlachtzugsbossimmunität - Immunitätsreinigungseffekt"] = {
1308723,
},
["Bedroht"] = {
1308724,
},
["Bier aus dem Jenseits"] = {
1308734,
},
["Fluch ausstoßen"] = {
1308755,
},
["[DNT] Set Weekly Bit"] = {
1308759,
},
["[DNT]Zul'jan RP Completed Checker"] = {
1308774,
},
["[DNT] Scenario Entry Credit"] = {
1308776,
},
["[DNT] Scenario Entry Credit Aura"] = {
1308780,
},
["[DNT]Nek'zali Spawn Checker"] = {
1308783,
1308787,
},
["[DNT] Corruption Cancellation - Cover"] = {
1308795,
},
["Ätzender Regen"] = {
1308801,
1308835,
1308839,
1308841,
},
["Feuriger Hexmaskenfamiliar"] = {
1308804,
},
["Feurigen Hexmaskenfamiliar beschwören"] = {
1308805,
},
["Wurzelschild"] = {
1308826,
},
["Überanstrengt"] = {
1308827,
},
["Zermürbender Köder"] = {
1308829,
},
["[DNT]Tortollans Spawn Checker"] = {
1308840,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
