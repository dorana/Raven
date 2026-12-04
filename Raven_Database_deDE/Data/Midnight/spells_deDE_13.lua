local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "deDE" then return end

local spells = {
["Blutflossen versammeln"] = {
299967,
299972,
299976,
299978,
},
["Tussel Tonks Boss Spawn Conversation"] = {
299969,
305551,
},
["Schrecken wählen"] = {
299974,
},
["Summende Klinge"] = {
299979,
299983,
},
["Tussel Tonks Boss Defeated Conversation"] = {
299980,
},
["Belagerung"] = {
299987,
299993,
300032,
300037,
300080,
300101,
301596,
301598,
302450,
307904,
307907,
333172,
333174,
333176,
},
["Luftgefüllte Blase"] = {
299997,
303326,
},
["Abyssische Juwelierskunst"] = {
300006,
},
["Abyssische Verzauberkunst"] = {
300007,
},
["Abyssische Inschriftenkunde"] = {
300008,
300014,
},
["Stromstoßkugel beschwören"] = {
300017,
300059,
},
["Überladungskugel"] = {
300019,
300069,
},
["Mount Construction Tracking Quest 1 (no Phase Shift) (Right Bot Job)"] = {
300021,
},
["Säurewiderstand"] = {
300025,
304105,
},
["Harpyie beschwören"] = {
300026,
300035,
300821,
},
["Stromstoß"] = {
300028,
},
["Prince Area Trigger"] = {
300029,
},
["Harpyie schnappt Brok"] = {
300030,
},
["Krelun - Passiv"] = {
300033,
},
["Abyssische Kochkunst"] = {
300034,
300036,
},
["KUJO Intro Conversation"] = {
300042,
305684,
},
["Abyssische Schmiedekunst"] = {
300044,
},
["Conveyor Gauntlet Conversation"] = {
300045,
},
["Bunter Umhang des Scharlatans"] = {
300047,
},
["Abyssische Lederverarbeitung"] = {
300048,
},
["Abyssische Schneiderei"] = {
300051,
},
["Abyssische Ingenieurskunst"] = {
300056,
},
["Quest Boss Hunter Killer - Player Tester"] = {
300060,
300084,
},
["Abyssisches Angeln"] = {
300068,
},
["Abyssische Kräuterkunde"] = {
300070,
},
["Segen der Weltader"] = {
300071,
300843,
300851,
324052,
},
["Abyssische Kürschnerei"] = {
300072,
},
["Abyssischer Bergbau"] = {
300073,
},
["Druckanstieg"] = {
300074,
302208,
},
["Katastrophales Versagen"] = {
300076,
},
["Beim Abbruch Tentakel beschwören"] = {
300090,
},
["Mechanikexplosion"] = {
300092,
403636,
},
["Kandelaber"] = {
300093,
},
["Vorübergehende geistige Gesundheit"] = {
300100,
},
["Ausstoß"] = {
300102,
300177,
351562,
351570,
351571,
362173,
362174,
449413,
1230581,
1230592,
1295152,
},
["Fähigkeitsausruf: Alle Reiche offen"] = {
300103,
300808,
},
["Kriegsbanner der Allianz"] = {
300104,
300922,
},
["Kee-Las Unterstützung"] = {
300107,
},
["Kriegsstandarte der Allianz"] = {
300108,
300314,
},
["Animafluss"] = {
300112,
300113,
},
["Scharfseher Ori"] = {
300116,
},
["Hochladen: Schweißbrenner des Schrottmeisters"] = {
300121,
},
["Schweißbrenner des Schrottmeisters"] = {
300122,
},
["Logikleitring der Synergie"] = {
300123,
},
["Logikleitring der Teilung"] = {
300124,
},
["Logikleitring der Rekursion"] = {
300125,
},
["Übertaktendes Bitband"] = {
300126,
301886,
},
["Kurzschließendes Bitband"] = {
300127,
301887,
},
["Schützendes Bitband"] = {
300128,
301884,
},
["Selbstzerstörungsprotokoll"] = {
300129,
},
["Trogghelm 4 (Brille)"] = {
300130,
},
["Gerissen"] = {
300133,
},
["Schrottmeister"] = {
300134,
},
["Seherstein"] = {
300135,
300328,
300539,
},
["Eiausbruch"] = {
300137,
},
["Mechanokrabblergeschützturm"] = {
300138,
},
["Quellwasser"] = {
300139,
300157,
},
["Anodisierte Deflektoren"] = {
300140,
},
["Kriegsstandarte der Horde"] = {
300141,
300925,
},
["Hyperfadengelenkbänder"] = {
300142,
301564,
},
["Vergoldete Supraleiter"] = {
300143,
},
["Kriegsbanner der Horde"] = {
300144,
300923,
},
["Elektrostatische Induktion"] = {
300145,
},
["Schnappdrachentangpirscher"] = {
300146,
},
["Tiefenkorallenschnappdrache"] = {
300147,
},
["Leisegleiter"] = {
300149,
},
["Fabius"] = {
300150,
},
["Tintengeschuppter Tiefensucher"] = {
300151,
},
["Gezeitenhengst"] = {
300152,
},
["Blutroter Gezeitenhengst"] = {
300153,
},
["Silberner Gezeitenhengst"] = {
300154,
},
["[DNT] Chowdown Organizer"] = {
300158,
},
["[DNT] Cosmetic - Flower Base (Medium)"] = {
300164,
},
["Personen-Computer-Interface"] = {
300168,
},
["Nach Schätzen suchen"] = {
300169,
},
["Aufziehherz"] = {
300170,
300173,
300174,
300210,
},
["Hochladen: Experimentelles Abenteureraccessoire"] = {
300176,
},
["Hochladen: Gorillabotkraftzelle"] = {
300178,
},
["Hochladen: Laserpointer für Mechanokatzen"] = {
300179,
},
["Riding Macaw - Exit at Start"] = {
300180,
},
["Hochladen: G99.99-Landhai"] = {
300181,
},
["Hochladen: Notfallraketenhühnchen"] = {
300182,
},
["Hochladen: Schrottfalle"] = {
300183,
},
["Hochladen: Rostbolzenwiderstandsinsigne"] = {
300184,
},
["Hochladen: Rostbolzenrequisition"] = {
300185,
},
["Hochladen: Rostbolzenzapfanlage"] = {
300186,
},
["Hochladen: Rostbolzengrammophon"] = {
300187,
},
["Schrottkanone"] = {
300188,
},
["Hochladen: Protokollübertragungsgerät"] = {
300189,
},
["Hochladen: Mechanoleckerli"] = {
300190,
},
["Hochladen: Holografisches Digitalisierungsrelais"] = {
300191,
},
["Hochladen: Notfallreparaturset"] = {
300192,
},
["Hochladen: Notfallkraftzelle"] = {
300193,
},
["Hochladen: Elritzen in der Dose"] = {
300194,
},
["Scrap Cannon Cosmetic"] = {
300195,
},
["Hochladen: BAWSG-371"] = {
300196,
},
["Hochladen: Schlachtkiste"] = {
300197,
},
["Hochladen: Außerordentliches Abenteureraccessoire"] = {
300198,
},
["Hochladen: Verbessertes Abenteureraccessoire"] = {
300199,
},
["Schockspule"] = {
300207,
},
["Hochladen: Persönlicher Zeitverschieber"] = {
300208,
},
["Hochladen: Orangefarbener Sprühbot"] = {
300209,
},
["Ausgesperrt"] = {
300212,
},
["Fliegen freigeschaltet: Kua'fon"] = {
300214,
},
["Hochladen: Grüner Sprühbot"] = {
300215,
},
["Hochladen: Blauer Sprühbot"] = {
300216,
},
["Hochladen: Mechanomehrzweckklaue"] = {
300217,
},
["Hochladen: Mikrobot XD"] = {
300218,
},
["Hochladen: Perfekt eingestelltes Differential"] = {
300219,
},
["Hochladen: Antigravitationsrucksack"] = {
300220,
},
["Hochladen: Taschengeschütz des Rostbolzens"] = {
300221,
},
["Hochladen: Nerv-o-Tron-Bande"] = {
300222,
},
["Verstandswall"] = {
300223,
300264,
305934,
},
["Hochladen: Verschlüsseltes Schwarzmarktfunkgerät"] = {
300224,
},
["Hochladen: Reprozedural erzeugte Lochkarte"] = {
300225,
},
["Upload: TK32[DNT]"] = {
300226,
},
["Upload: TK33[DNT]"] = {
300227,
},
["Upload: TK34[DNT]"] = {
300228,
},
["Upload: TK35 [DNT]"] = {
300229,
},
["Upload: TK36[DNT]"] = {
300230,
},
["Upload: TK37[DNT]"] = {
300231,
},
["Upload: TK38[DNT]"] = {
300232,
},
["Upload: TK39[DNT]"] = {
300233,
},
["Upload: TK40[DNT]"] = {
300234,
},
["Upload: TK41[DNT]"] = {
300235,
},
["Upload: TK42[DNT]"] = {
300236,
},
["Upload: TK43[DNT]"] = {
300237,
},
["[DNT] Client Scene"] = {
300238,
},
["Upload: TK44[DNT]"] = {
300239,
},
["Zuhören"] = {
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
374669,
374953,
375008,
1290502,
},
["Tosende Stromschnellen"] = {
300244,
},
["Taxipfad folgen"] = {
300246,
301203,
},
["Uralten Schutz deaktivieren"] = {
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
["Persönlicher Zeitverschieber"] = {
300265,
},
["Orangefarbener Sprühbot"] = {
300266,
},
["Grüner Sprühbot"] = {
300267,
},
["Blauer Sprühbot"] = {
300268,
},
["Mechanomehrzweckklaue"] = {
300269,
301054,
},
["Mikrobot XD"] = {
300270,
301055,
},
["Perfekt eingestelltes Differential"] = {
300271,
},
["Antigravitationsrucksack"] = {
300272,
302677,
303841,
},
["Taschengeschütz des Rostbolzens"] = {
300273,
302841,
302843,
},
["Nerv-o-Tron-Bande"] = {
300274,
302882,
302883,
378032,
},
["Brutstättenei"] = {
300276,
},
["Reprozedural erzeugte Lochkarte"] = {
300277,
},
["Galvanischer Oszillator"] = {
300278,
},
["Kettenentzündungsspulen"] = {
300279,
},
["TK34[DNT]"] = {
300280,
},
["TK35[DNT]"] = {
300281,
},
["TK36[DNT]"] = {
300282,
},
["TK37[DNT]"] = {
300283,
},
["TK38[DNT]"] = {
300284,
},
["TK39[DNT]"] = {
300285,
},
["TK40[DNT]"] = {
300286,
},
["TK41[DNT]"] = {
300287,
},
["TK42[DNT]"] = {
300288,
},
["TK43[DNT]"] = {
300289,
},
["TK44[DNT]"] = {
300290,
},
["Kiste mit E.R.S.A.T.Z.-Teilen"] = {
300291,
},
["[DNT] Chowdown Winner"] = {
300295,
},
["Eiplosion"] = {
300308,
1268802,
1268961,
1270611,
1286972,
1290432,
},
["Entstellt"] = {
300310,
},
["Schwebendes Wasser"] = {
300313,
},
["Alexstrasza anpingen"] = {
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
["Ideen - Gazlowe - Horde"] = {
300320,
},
["Ideen - Gazlowe - Allianz"] = {
300321,
},
["Ideen - Prinz Erazmin"] = {
300322,
},
["Ideen - Oberfunks - Allianz"] = {
300323,
},
["Ideen - Oberfunks - Horde"] = {
300324,
},
["Goldgrille"] = {
300325,
},
["Ideen - Waren Kolbenherz"] = {
300326,
},
["Ideen - Christy Schlagbolz"] = {
300331,
},
["Permanentes Totstellen (betäubt, nicht aufspürbar, immun)"] = {
300332,
381913,
431790,
441883,
441884,
},
["Ideen - Grizzek"] = {
300333,
},
["Ideen - Saffy"] = {
300336,
},
["Ideen - Recycler Römms"] = {
300338,
},
["Bärenadept"] = {
300346,
},
["Chromieteleportation"] = {
300347,
343942,
},
["Merithrateleportation"] = {
300348,
},
["Katzenadept"] = {
300349,
},
["Rasende Faust"] = {
300351,
300353,
300354,
300355,
320759,
},
["Ideen - Flip Blitzlader"] = {
300356,
},
["Ideen - Pristy Blitzlader"] = {
300357,
},
["Ideen - Ricket"] = {
300358,
},
["Ideen - Cork Schutzgart"] = {
300360,
},
["Ideen - Fitz Funkenschlag"] = {
300361,
},
["Final Word Visual"] = {
300362,
},
["Geisterhafter Welpling"] = {
300367,
},
["Reist nach Tiragarde"] = {
300372,
},
["Kampfschwächungen aufräumen"] = {
300376,
},
["Azurwolkenschwinge reiten"] = {
300377,
},
["[DNT] Remove Item"] = {
300380,
381600,
381895,
381941,
382462,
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
["Affixsteuerung"] = {
300383,
},
["Dezimierer"] = {
300385,
300388,
300411,
300412,
300426,
360561,
360562,
360565,
360858,
364488,
364493,
364942,
364943,
1270704,
},
["Minimant"] = {
300387,
},
["[DNT] Cosmetic - Hozen Squid Hat"] = {
300389,
},
["Christy Schlagbolz schicken"] = {
300390,
},
["10% Fortschritt - Rostbolzenwiderstand"] = {
300391,
},
["Izira Getriebeschwur beschwören"] = {
300392,
300393,
},
["Inbrünstiger Blitz"] = {
300395,
},
["Ping Dragons"] = {
300397,
},
["Alexstraszateleportation"] = {
300398,
},
["[DNT] Ping Huxzar 1"] = {
300399,
},
["[DNT] Ping Elryna 1"] = {
300400,
},
["[DNT] Ping Snapdragon 1"] = {
300401,
},
["Ritualszene"] = {
300402,
},
["Donnernde Fäuste"] = {
300403,
300404,
},
["[DNT] Cosmetic - Hozen Squid Head"] = {
300405,
},
["[DNT] Brew Channel"] = {
300406,
},
["Übereifriger Koloss"] = {
300408,
},
["Cosmetic - Hozen Idol"] = {
300413,
},
["Sprudeln"] = {
300417,
},
["[DNT] Create Complimentary Brewfest Sampler"] = {
300418,
},
["Einschläfern"] = {
300419,
},
["Inspirierend"] = {
300421,
301064,
},
["[DNT] Brew Omni"] = {
300422,
},
["[DNT] Brew Explosion"] = {
300425,
},
["Palasteingang"] = {
300430,
305611,
305613,
},
["Teleport: Operation: Mechagon"] = {
300433,
},
["Ergreifende Verhexung"] = {
300436,
},
["Verderbtes Herz reinigen"] = {
300437,
},
["Geringe Bewegungsgeschwindigkeit+"] = {
300438,
},
["Reaktive Blase"] = {
300440,
300493,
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
["[DNT] Laser Eyes"] = {
300463,
},
["Rechengerät im Taschenformat"] = {
300465,
},
["Alle Baupläne anzeigen"] = {
300467,
},
["[DNT] Kua Kill Credit"] = {
300468,
},
["[DNT] Event Creatures Alive"] = {
300469,
},
["Tuch der Entschlossenheit"] = {
300470,
317388,
317389,
317407,
317408,
317409,
317410,
317411,
317412,
317413,
317414,
317415,
317416,
317417,
317418,
317419,
318389,
391823,
},
["Damaged Visual FX"] = {
300471,
},
["Bäcker beschwören"] = {
300475,
},
["Jump Trigger Visual"] = {
300477,
332479,
338297,
},
["Teilen und herrschen"] = {
300478,
300480,
305415,
307331,
307332,
384689,
384691,
403516,
403549,
403727,
},
["Teleport: Mechagon (Dungeon - Ausgang)"] = {
300481,
},
["Boss 01 besiegt"] = {
300482,
305618,
305619,
},
["Spott von Königin Azshara"] = {
300483,
},
["Falscher Questgeber"] = {
300484,
},
["Schutz der Macht aufladen"] = {
300490,
303175,
303697,
},
["Abklingzeit von 'Sprung'"] = {
300495,
},
["Fanatische Eruption"] = {
300500,
301807,
301808,
},
["Spielercharaktere vor 'Wahnsinniges Dogma' warnen"] = {
300501,
},
["Arkanbeherrschung"] = {
300502,
},
["[DNT] Unpowered"] = {
300505,
},
["[DNT] Maintain Summon: Kelya"] = {
300506,
300509,
},
["Neue Erfindungen besprechen"] = {
300507,
},
["Schwächende Verhexung"] = {
300508,
},
["Stiller Selbstmord (Feuer)"] = {
300510,
},
["Gesperrte Baupläne verbergen"] = {
300511,
},
["[DNT] Ping Kelya 1"] = {
300513,
},
["[DNT] Power Beam"] = {
300516,
300767,
300776,
300778,
300779,
300780,
300781,
300782,
300783,
1230797,
},
["Besiegte Ereigniskreaturen"] = {
300517,
},
["Azsharas Lied"] = {
300524,
303706,
303712,
303717,
},
["Gedankenschnitzer"] = {
300526,
300529,
300530,
},
["Kognitive Dissonanz"] = {
300527,
},
["Kognitive Zerstörung"] = {
300528,
},
["Einkaufen!"] = {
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
["Segen platzieren"] = {
300541,
},
["Lied der Hoffnung"] = {
300543,
300544,
},
["Mächtiger Riss"] = {
300545,
300546,
},
["Eisiges Sperrfeuer"] = {
300552,
300553,
300554,
300555,
300556,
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
311104,
311105,
},
["Zentraler Raum enthüllt"] = {
300567,
},
["Annäherung: Aalboss"] = {
300568,
},
["Archivüberladung"] = {
300569,
300572,
},
["Ersten Born der Macht zerstört"] = {
300570,
},
["Spielercharakterstatue"] = {
300571,
300583,
300589,
},
["Statue des Spielercharakters beschwören"] = {
300574,
300588,
},
["Annäherung: Wutboss"] = {
300578,
300992,
},
["Wille der Nagakönigin"] = {
300579,
},
["Letzten Born der Macht zerstört"] = {
300580,
},
["Eine dunkle Präsenz im Palast"] = {
300581,
},
["Verrat an Aschenwind"] = {
300582,
},
["Realitätsportal"] = {
300584,
302198,
302200,
302202,
302219,
303297,
},
["Aschenwind besiegt"] = {
300585,
},
["Annäherung: Brutstätte"] = {
300586,
},
["Sprudelnder Geysir"] = {
300590,
300593,
300595,
},
["Annäherung: Rat der Naga"] = {
300591,
},
["Rat der Naga besiegt"] = {
300594,
},
["Annäherung: Herold von N'Zoth"] = {
300597,
},
["Archivierungsverderbnis"] = {
300598,
},
["[DNT] Summon Alemental Keg"] = {
300603,
302811,
},
["Herold von N'Zoth besiegt"] = {
300608,
},
["Gezackter Biss"] = {
300610,
357953,
377732,
},
["Bindender Seetang"] = {
300611,
300614,
300653,
300684,
},
["Synapsen verstärken"] = {
300612,
},
["Loginprüfung für Reittierausrüstung"] = {
300617,
},
["Massensondierung von Osmenit"] = {
300619,
},
["Kristallschild"] = {
300620,
},
["Zugriff: Aufladestation"] = {
300623,
300627,
300765,
300794,
},
["Zerborstener Schild"] = {
300626,
},
["Leerenwirbelsturm"] = {
300629,
300630,
},
["Shandris Mondfeder beschwören"] = {
300632,
301420,
},
["Shandris Mondfeder ist in der Nähe"] = {
300633,
301415,
},
["Alpträume sammeln"] = {
300635,
300636,
300732,
},
["Rabe - Tötet mich"] = {
300637,
},
["Abbrechen + Gespräch beginnen"] = {
300639,
},
["Erste Arkanistin Thalyssra ist in der Nähe"] = {
300641,
302227,
},
["Erlauben von Bodenreittieren erzwingen"] = {
300644,
},
["Klauenschlag"] = {
300645,
},
["[DNT] Conversation - First Pack Death"] = {
300649,
},
["Erstickender Smog"] = {
300650,
446328,
446332,
458430,
},
["20% Fortschritt - Rostbolzenwiderstand"] = {
300652,
300654,
301803,
},
["Schuppe beschwören"] = {
300655,
300823,
},
["[DNT] Ping - Trap Room RP"] = {
300658,
},
["Verzehrender Schleim"] = {
300659,
},
["Rekruten"] = {
300662,
300666,
300680,
},
["Lindiewächter beschwören"] = {
300664,
},
["[DNT] Ping Direhorn - Near Grass"] = {
300673,
},
["Alarianwächter beschwören"] = {
300677,
},
["[DNT] Update Phases"] = {
300679,
301744,
359620,
368213,
418843,
440618,
440623,
453079,
1288753,
},
["Ruhmesstieg erschaffen"] = {
300692,
},
["Widerstandsfähige Seele"] = {
300695,
316911,
340843,
457427,
},
["Wirbelnder Zapp-o-Mat"] = {
300696,
300708,
},
["Björnwächter beschwören"] = {
300697,
300700,
},
["Frosttoxinbenetzt"] = {
300698,
300699,
},
["Reiffrost"] = {
300701,
},
["[DNT] Conversation - First Trap Deactivated"] = {
300703,
},
["[DNT] Conversation - Last Trap Deactivated"] = {
300704,
},
["Septische Besudelung"] = {
300705,
},
["Toxische Tentakel"] = {
300706,
},
["Teleport: Azsharas Glanz"] = {
300710,
},
["Teleport: Schwarzwasserungetüm"] = {
300711,
},
["Teleport: Lady Aschenwind"] = {
300712,
},
["Teleport: Die Brutstätte"] = {
300713,
442925,
},
["Trank der ungezügelten Wut"] = {
300714,
300717,
300749,
300750,
300751,
},
["Laserhasen beschwören"] = {
300716,
315359,
},
["Septischer Boden"] = {
300719,
300962,
},
["Teleport: Rat der Naga"] = {
300720,
},
["Strahl des wirbelnden Zapp-o-Mat"] = {
300721,
},
["Teleport: Za'qul"] = {
300723,
},
["Teleport: Azshara"] = {
300724,
},
["Cancel NRG-100 Auras + Flag Tracking Quest"] = {
300726,
},
["Kee-La-Wächter beschwören"] = {
300727,
},
["Vitalitätsguillotine"] = {
300730,
300731,
},
["Gesättigte Guillotine"] = {
300733,
},
["[DNT] Ping - Watcher Boss Defeated"] = {
300737,
},
["Elektrischer Aufstieg"] = {
300739,
300740,
},
["Trank der wilden Heilung"] = {
300741,
300744,
300752,
300753,
300754,
},
["Insatiable Torment [DNT]"] = {
300742,
},
["Schild des Verderbers"] = {
300746,
},
["Erhabene Klaue"] = {
300747,
},
["Nachtschatten erschaffen"] = {
300748,
},
["Zapplosion"] = {
300755,
},
["Kantiger Grünachat"] = {
300756,
},
["[DNT] Console Visual"] = {
300758,
359941,
},
["[DNT] Powered"] = {
300763,
},
["Huhn halten"] = {
300766,
},
["Klinge des Lebensräubers"] = {
300771,
300772,
347976,
347977,
},
["Schleimwelle"] = {
300774,
300777,
300787,
300816,
324506,
324511,
324513,
324667,
324740,
326242,
326243,
332865,
333420,
333421,
333422,
342771,
342772,
448506,
448570,
448613,
450132,
453036,
453037,
453068,
453069,
},
["Teleport: Nazjatar (Schlachtzug)"] = {
300775,
},
["Zugriff gekauft"] = {
300790,
},
["[DNT] Cooldown"] = {
300792,
397482,
},
["Offenes Tor"] = {
300793,
324721,
},
["Berührung des Unsichtbaren"] = {
300796,
300803,
},
["Markwurzel erschaffen"] = {
300798,
},
["[DNT] Wayshrine Vehicle"] = {
300799,
},
["Wirbelnde Fluten"] = {
300805,
300806,
},
["Mystisches Bollwerk"] = {
300813,
300814,
},
["Flux - Beschweren"] = {
300815,
},
["Harpyie schnappt Horde"] = {
300819,
},
["Hochgeborenenkompendium der Zerschlagung"] = {
300830,
302188,
},
["Kill Credit: Heart Forge"] = {
300831,
},
["Vulkanischer Druck"] = {
300832,
},
["Kill Credit: Major Interact"] = {
300833,
},
["[DNT] Summon Dark Iron Cog"] = {
300834,
302812,
},
["Vor Kraft strotzen"] = {
300835,
},
["Ping Alliance to Summon Harpy (DNT)"] = {
300836,
},
["Gefangener Spritzbot"] = {
300838,
},
["Brennender Schlamm"] = {
300840,
300841,
},
["Flüssiges Gefängnis"] = {
300842,
},
["Leerenrückstände"] = {
300847,
329575,
329577,
1263540,
1263541,
},
["Kontrollierte Freigabe"] = {
300848,
},
["Ping Rupert to Summon Harpy (DNT)"] = {
300849,
},
["Titanenschalttafel"] = {
300850,
301632,
},
["Flammende Eruption"] = {
300852,
300853,
300865,
300868,
300910,
},
["Cover Spell - Trigger Explosives"] = {
300854,
},
["Entsetzliche Salve"] = {
300855,
304870,
304875,
},
["Schmerzhafter Biss"] = {
300856,
},
["Zähflüssiger Glibber"] = {
300859,
},
["[DNT] Cosmetic - Shield Visual"] = {
300862,
},
["Ping Rupert to Cancel Summon (STM)"] = {
300863,
},
["Essenz von Azeroth"] = {
300866,
301483,
},
["Set Player as Loyalist [DNT]"] = {
300871,
},
["Kill Credit: Minor Interact"] = {
300881,
309491,
},
["Inversionskrankheit"] = {
300882,
300883,
300888,
300889,
300957,
},
["Born der Macht zerstören"] = {
300884,
},
["Eitrige Nova"] = {
300885,
},
["Spritzbotwegtimer"] = {
300886,
300950,
},
["Kapsel der Aqir"] = {
300887,
},
["[DNT] Knockback"] = {
300890,
315182,
316366,
397451,
449122,
452330,
1222792,
1231114,
1237239,
1289972,
1308204,
},
["Reinigendes Sprühen"] = {
300894,
},
["Nethergeschmiedete Rüstung"] = {
300896,
},
["[DNT] Direhorn Transfer"] = {
300897,
},
["Fesselnder Seelenkern"] = {
300898,
300908,
300909,
300945,
},
["Aufmerksamer Wachposten"] = {
300905,
300911,
300912,
},
["Hochgeborenenkompendium der Stürme"] = {
300913,
300919,
302189,
},
["Kugel der Ertrunkenen"] = {
300914,
300916,
300926,
300931,
},
["Reich der Launen abbrechen"] = {
300915,
},
["Abrechnung des Sturms"] = {
300917,
},
["Salzstein"] = {
300918,
},
["Aquaphil"] = {
300921,
},
["Kräuterkunde der Schattenlande"] = {
300932,
},
["Winziges Paket"] = {
300933,
},
["Abenteuerlustiger Hopfling"] = {
300934,
},
["5% Fortschritt - Rostbolzenwiderstand"] = {
300936,
},
["Schrottbot beschwören"] = {
300937,
},
["Leuchtend grüne Manaperle"] = {
300939,
},
["Leuchtend rote Manaperle"] = {
300940,
},
["Cosmetic - Ranishu Eat Trash Cube - Breakable"] = {
300941,
},
["Was ist in der Kiste?"] = {
300942,
},
["Entzückt"] = {
300947,
374906,
},
["Platz im Herzen von Azeroth freischalten"] = {
300949,
},
["[DNT] Credit - Step 5 Complete"] = {
300951,
},
["Rostig"] = {
300955,
},
["Wegjagen"] = {
300956,
},
["[DNT] Faceless Whisper"] = {
300958,
},
["[DNT] Conversation - Faceless Boss Defeated"] = {
300959,
},
["[DNT] Void Base"] = {
300964,
},
["Abzweigung"] = {
300968,
},
["Geniale Manabatterie"] = {
300969,
300970,
300971,
300989,
307216,
},
["Naga Spawn Visual"] = {
300973,
},
["Leuchtend gelbe Manaperle"] = {
300974,
},
["Irdener Stachel"] = {
300975,
},
["Brodelndes Blut"] = {
300976,
},
["Not Ready For Quest Credit"] = {
300977,
300981,
},
["[DNT] Emerald Dragonscale"] = {
300979,
},
["Sengende Rückstände"] = {
300982,
300983,
},
["[DNT] Hold Barrel"] = {
300988,
322471,
370110,
370798,
},
["[DNT] Ping - Lift Taken"] = {
300995,
},
["Azsharas Wut"] = {
300997,
303944,
},
["Funkenschock"] = {
300999,
301002,
301004,
301005,
301006,
314682,
},
["Dunkles Sekret"] = {
301008,
301147,
301154,
323461,
323462,
323464,
},
["Pikser der Zanj'ir"] = {
301015,
},
["Tangflosse"] = {
301020,
},
["Schimmernde Diamantschale"] = {
301021,
},
["Sandscherennestsucher"] = {
301022,
},
["Perlmuttschimmerschale"] = {
301023,
},
["Leuchtende Schimmerschale"] = {
301024,
},
["Glänzende Schimmerschale"] = {
301025,
},
["Zitterstachelnadler"] = {
301026,
},
["Höhlendunkelalptraum"] = {
301027,
},
["Zitterstachelverschlinger"] = {
301028,
},
["Lichtloser Wegelagerer"] = {
301029,
},
["Brut von Nalaada"] = {
301030,
},
["Geistloser Blutfrenzy"] = {
301031,
},
["Dolchzahnfrenzy"] = {
301032,
},
["Namenloser Achtfüßer"] = {
301033,
},
["Amethystweichschale"] = {
301034,
},
["Prismatische Weichschale"] = {
301035,
},
["Dunstlichtschnegel"] = {
301036,
},
["Ringler"] = {
301037,
},
["Meereszorn"] = {
301038,
},
["Sandbürgchen"] = {
301040,
},
["Schuppenbruthydra"] = {
301041,
},
["Murgle"] = {
301042,
},
["Kaulquappe der Nekroflossen"] = {
301043,
},
["Salzsteinalgan"] = {
301044,
},
["Aufkeimendes Algan"] = {
301045,
},
["Korallenpeitschling"] = {
301046,
},
["Huschender Zitteraal"] = {
301047,
},
["Ertrunkenes Junges"] = {
301048,
},
["Goldenes Schnorf"] = {
301049,
},
["Weichschneeknabberer"] = {
301050,
},
["Moderfellschnuter"] = {
301051,
},
["OOX-35/MG"] = {
301052,
302102,
302148,
},
["Verschollene Robogriffel"] = {
301053,
},
["Mikrobot 8D"] = {
301056,
},
["Urteilsping"] = {
301059,
301071,
},
["Wächter pingen"] = {
301060,
},
["Platzhalterteleportstart"] = {
301062,
},
["Platzhalterteleport"] = {
301063,
},
["[DNT] Hold Barrel Run"] = {
301066,
},
["[DNT] Credit - Scenario Complete"] = {
301070,
304268,
316230,
},
["Teleport: Herzkammer"] = {
301072,
},
["[DNT] Summon Interrogator's Whisper"] = {
301077,
},
["Beute einsammeln"] = {
301080,
301085,
301086,
301090,
},
["Phasen aktualisieren"] = {
301081,
305888,
305889,
306183,
308363,
314835,
314836,
320693,
339484,
},
["Update Phases - Black Winged Shadow"] = {
301082,
},
["Heißquellenschluckerangeln"] = {
301092,
},
["Katakomben betreten"] = {
301097,
314429,
},
["Ping Companion"] = {
301103,
301235,
},
["[DNT] Summon Hozen Totem"] = {
301105,
302813,
},
["Aufgeladenes Rollen"] = {
301119,
301123,
},
["Schwarzer Biss"] = {
301121,
301124,
},
["Leerenblase"] = {
301126,
301247,
1234321,
1256022,
1256043,
1256044,
},
["Knochenbeißer"] = {
301136,
},
["Arachnoider Krabbelbot"] = {
301137,
},
["Greifen vorbereiten"] = {
301139,
},
["Anhänger: Kapitän"] = {
301140,
},
["Cheat Death - test spell DNT"] = {
301144,
},
["Wecken"] = {
301152,
},
["Gipfelzephyr"] = {
301157,
},
["Schimpfen"] = {
301160,
},
["Echoschlammling"] = {
301162,
},
["Aus dem Gleichgewicht"] = {
301163,
301164,
318071,
},
["Gryphon Ride Complete (DNT)"] = {
301165,
},
["Leistungswiederholung"] = {
301169,
301244,
303126,
304409,
304410,
},
["Stromleitungen"] = {
301171,
301172,
301173,
},
["Ultimative Fähigkeit wählen"] = {
301179,
},
["Robotertod"] = {
301181,
},
["Cosmetic - Sleep Zzz - Back Sleeper"] = {
301182,
},
["Cosmetic Crash"] = {
301183,
},
["Wunden untersuchen"] = {
301186,
},
["Trösten"] = {
301188,
309397,
315060,
1232538,
},
["Tödlicher Handel"] = {
301192,
340662,
340670,
},
["Play Scene - Waterfall Ship"] = {
301198,
},
["Scott Test Vehicle Record"] = {
301201,
},
["Scott Test Interactible Conditions"] = {
301202,
},
["XP - Hunter Akana"] = {
301205,
},
["XP - Farseer Ori"] = {
301206,
},
["XP - Bladesman Inowari"] = {
301207,
},
["Abyssischer Heiltrank"] = {
301308,
301310,
301311,
301312,
},
["Die Atemlosen beschwören"] = {
301309,
304377,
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
["Rostige Zahnscheibe"] = {
301358,
},
["Meeresbrisensatteldecke"] = {
301367,
301378,
301403,
},
["Schleimnova"] = {
301372,
},
["[DNT] All Waves Complete"] = {
301390,
},
["[DNT] Wave Counter"] = {
301391,
301464,
},
["Mechabytes"] = {
301392,
},
["Leerenausbruch"] = {
301395,
426771,
426786,
1252156,
1270184,
1283465,
},
["Sedimentlederblase"] = {
301405,
},
["Erlass: Leistungswiederholung"] = {
301408,
},
["Zischende Zahnräder"] = {
301418,
301423,
301473,
},
["Kontrollierter Ausbruch"] = {
301424,
301425,
305787,
},
["Tussel Tonks Boss Aggro Conversation"] = {
301429,
},
["Wasserwall beschwören"] = {
301432,
},
["Temporäres Kraftfeld"] = {
301434,
301561,
},
["Nathanos verfolgen"] = {
301463,
301720,
301746,
301747,
},
["Geléeaggression"] = {
301465,
},
["Cosmetic - Hold Toolbox"] = {
301466,
},
["To Nazjatar! [DNT]"] = {
301467,
301468,
301469,
301470,
},
["Kill Credit - Ritual Incremented"] = {
301471,
},
["Katakomben verlassen"] = {
301472,
},
["Ermächtigtes Wasser"] = {
301474,
301481,
},
["Wasser deaktivieren"] = {
301475,
301482,
301763,
},
["Durchbohrender Dorn"] = {
301477,
301492,
301494,
301725,
301929,
301930,
305187,
322735,
322736,
379983,
379986,
},
["Freie Energiezelle"] = {
301479,
},
["Revival Vehicle Record"] = {
301480,
},
["Ritual Complete - Trigger Attack (DNT)"] = {
301485,
},
["Geflügelisieren"] = {
301487,
},
["Wildheitsschaltkreis"] = {
301490,
},
["Sturmkanalisierung"] = {
301493,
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
["Überdruckventil anbringen"] = {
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
["Out of Bounds Tester"] = {
301514,
301515,
},
["Beklemmender Nebel"] = {
301516,
},
["Massiver Energieanstieg"] = {
301518,
},
["Ermächtigtes Feuer"] = {
301519,
301563,
},
["Feuer deaktivieren"] = {
301520,
301568,
},
["Aufgeladene Schuppe beanspruchen"] = {
301522,
301654,
},
["Bioelektrifizieren"] = {
301524,
304183,
},
["Inaktive Schuppe ermächtigen"] = {
301527,
},
["Ermächtigung der inaktiven Schuppe abbrechen"] = {
301529,
},
["Supraleitfähig"] = {
301531,
},
["Ermächtigte Erde"] = {
301546,
301571,
},
["Erde deaktivieren"] = {
301547,
301573,
},
["[DNT] Participation Credit"] = {
301551,
308295,
312842,
313000,
313004,
313027,
313150,
313510,
313544,
313596,
314011,
314098,
314189,
315620,
317379,
},
["Druck ablassen"] = {
301552,
301556,
301569,
437129,
},
["Flugmeisterin: Kelya Mondsturz"] = {
301553,
},
["Anodisierte Deflexion"] = {
301554,
},
["Cosmetic - Smoking"] = {
301560,
301565,
301567,
},
["Den großen roten Knopf drücken"] = {
301572,
},
["Zittergift"] = {
301576,
301624,
},
["Shandris freigeben"] = {
301577,
},
["Spiritueller Heiltrank"] = {
301578,
307192,
},
["Lachen in der Nähe entfernen"] = {
301582,
},
["Gezielte Fleischwunde"] = {
301583,
},
["Das Doppeltor"] = {
301584,
301593,
301595,
},
["Spott von Azshara 01"] = {
301585,
},
["~Toxic Wave Precast Yell"] = {
301586,
},
["Nagabücher tragen"] = {
301588,
},
["~Machine Trap - Player (Reverse Cast)"] = {
301594,
},
["Abbild von Azshara"] = {
301597,
},
["Statue (DNT)"] = {
301614,
},
["Kneipengast"] = {
301615,
},
["Vervielfältigen"] = {
301616,
},
["Abbrechen: Vervielfältigen"] = {
301617,
},
["Spott von Azshara 02"] = {
301618,
},
["[DNT] Mug Offhand"] = {
301619,
},
["Die Doppelgang beschwören"] = {
301620,
},
["Synthetischen Output entsorgen"] = {
301623,
301872,
},
["Elementareruption"] = {
301625,
},
["Relikt des Schwarzen Imperiums"] = {
301628,
301699,
},
["[DNT] Flower Patch + Sunshaft"] = {
301630,
},
["Jake Test Interactible Conditions"] = {
301631,
},
["[DNT] Flower Patch"] = {
301635,
},
["Weltstatusinkrement"] = {
301636,
348834,
348835,
},
["Doppelgängertod"] = {
301637,
},
["~Quest Invis 6"] = {
301639,
},
["Chitterspine Corpse Pile"] = {
301640,
},
["Gladiatorenechos"] = {
301641,
},
["~Knockback Self 5"] = {
301642,
},
["Walton Conversation"] = {
301645,
},
["Beitrag: Ressourcenwert (40%)"] = {
301646,
},
["Beitrag: Ressourcenwert (16%)"] = {
301649,
},
["Beitrag: Ressourcenwert (80%)"] = {
301650,
},
["~Mod Scale 120%"] = {
301651,
},
["Beitrag: Ressourcenwert (6%)"] = {
301652,
},
["Trostloses Schicksal"] = {
301653,
301665,
},
["[DNT] Scale of the Blue Aspect"] = {
301655,
},
["Geistiger Kollaps"] = {
301656,
301771,
301773,
301774,
301795,
},
["~Charge to Dest"] = {
301664,
},
["Naturschlag"] = {
301666,
301668,
383397,
383401,
},
["Kalecgos' Teleport"] = {
301669,
},
["PTR ONLY Set 8.1.5 Loyalist Choice [DNT]"] = {
301672,
},
["PTR ONLY Set 8.1.5 Non-Loyalist Choice [DNT]"] = {
301673,
},
["[DNT] Ellen Shadow State"] = {
301675,
},
["Kill Credit: Doppel Gate Event"] = {
301678,
},
["Schnellfeuerattrappe"] = {
301682,
},
["Spiritueller Manatrank"] = {
301683,
307193,
},
["Seelenketten"] = {
301684,
301710,
342153,
353531,
353532,
354081,
354082,
},
["Gesundheitsüberwachung"] = {
301685,
474287,
},
["Drill Rig Tutorial: Send Event"] = {
301688,
},
["Salve der Weltenwanderer"] = {
301690,
301694,
301721,
},
["Auge der Weltenwanderer"] = {
301693,
},
["PH Nazjatar Upgrade"] = {
301695,
301696,
301697,
301698,
301700,
301702,
301703,
301704,
301705,
301706,
},
["Gegenstandsverstärkung"] = {
301701,
301772,
},
["Seen Horde (DNT)"] = {
301707,
},
["Gegenstand ermächtigen"] = {
301708,
},
["Arkane Erinnerung"] = {
301713,
},
["Kill Credit: Threat List"] = {
301718,
302154,
344116,
344119,
344201,
344319,
},
["Sperrfeuer der Weltenwanderer"] = {
301723,
},
["Erinnerung an den Pakt"] = {
301727,
314461,
},
["[DNT] Tankard Main Hand"] = {
301728,
},
["Endlose Zerstörung"] = {
301730,
},
["~Baine Gossip Update"] = {
301731,
},
["Pneumatisches Zerschmettern"] = {
301734,
},
["Benthischer Arkanokristall - Aktivierung"] = {
301736,
301761,
305204,
},
["Benthischer Arkanokristall - Deaktivierung"] = {
301738,
301762,
},
["Benthischer Arkanokristall"] = {
301739,
301758,
},
["Voller Abfall"] = {
301740,
},
["Auf Tess fixieren"] = {
301750,
},
["Abfall ausstoßen"] = {
301751,
},
["Tessellierter Blitz"] = {
301753,
301754,
},
["Pyroklasmischer Arkanokristall"] = {
301765,
301900,
},
["Pyroklasmischer Arkanokristall - Aktivierung"] = {
301766,
301898,
305205,
},
["Pyroklasmischer Arkanokristall - Deaktivierung"] = {
301767,
301899,
},
["Tiefgrünes Herz"] = {
301768,
},
["Dunkle Pein"] = {
301769,
},
["Tess verfolgen"] = {
301775,
},
["~Play Scene - Seeing the Army"] = {
301776,
},
["Leer - Basis"] = {
301777,
},
["Construction - Gears Visual - Reclamation Rig"] = {
301782,
},
["Menschenkrieger beschwören"] = {
301783,
},
["Hat zum Rückgewinnungsturm beigetragen"] = {
301784,
},
["AOE Kill Credit: Reclamation Rig"] = {
301785,
},
["Ping Alliance to Capture Horde (DNT)"] = {
301787,
},
["Holographic Visual"] = {
301789,
301806,
},
["Lithischer Arkanokristall"] = {
301791,
301859,
},
["[DNT] Check for Toy"] = {
301792,
},
["Lithischer Arkanokristall - Aktivierung"] = {
301793,
301896,
305207,
},
["Lithischer Arkanokristall - Deaktivierung"] = {
301794,
301897,
},
["Kämpfer beschwören"] = {
301796,
},
["Nachtelfenkrieger beschwören"] = {
301797,
},
["~Quest Boss Hunter Killer - Add Players to Threat List"] = {
301811,
301812,
301813,
},
["Summon Cosmetic"] = {
301814,
},
["Schlickspucken"] = {
301816,
302196,
332723,
332725,
332735,
332747,
},
["Leerentanz"] = {
301819,
301821,
301835,
301837,
301838,
301839,
301840,
301842,
301847,
301933,
},
["Beitrag: Ressourcenwert (60%)"] = {
301824,
},
["Silivaz' Berührung"] = {
301825,
301828,
},
["'Auf sie!' spammen"] = {
301827,
},
["Pashmars Berührung"] = {
301829,
301830,
},
["Es reicht"] = {
301831,
},
["Fanatischer Eifer"] = {
301832,
314383,
},
["Giftiges Frösteln"] = {
301834,
305290,
},
["Ermächtigte Eruption"] = {
301836,
301849,
301851,
301862,
},
["Kolbenschlag"] = {
301844,
451128,
456611,
},
["Norbit beschwören"] = {
301845,
301848,
302310,
},
["Verlorener Verstand - Interaktionsfähigkeit entfernen"] = {
301846,
},
["Summoned Nuke Bot - Abandon Vehicle"] = {
301852,
},
["Piratenbothüpfen"] = {
301860,
},
["Armee versammeln"] = {
301863,
},
["Aquaflitzen"] = {
301865,
},
["Megakopfnuss"] = {
301866,
},
["Spielercharakter finden"] = {
301868,
},
["Grammophon: Gnomeregan"] = {
301873,
},
["Musikauswahl: Keine Musik"] = {
301874,
},
["Tiefsee"] = {
301875,
301877,
301879,
301882,
},
["Musikauswahl: Gnomeregan"] = {
301878,
},
["Flächenrückstoß"] = {
301880,
316883,
},
["Ermächtigte Tiefsee"] = {
301883,
301885,
},
["Ermächtigter Erdblitz"] = {
301889,
301890,
},
["Farbbot: Orange"] = {
301892,
},
["Farbbot: Blau"] = {
301893,
},
["Farbbot: Grün"] = {
301894,
},
["Projektionsstatus"] = {
301904,
302327,
},
["Teleport to Capper Boss"] = {
301905,
},
["[DNT] Loot Cooldown"] = {
301906,
},
["Cosmetic Fire (Structure)"] = {
301908,
},
["Spott von Azshara 03"] = {
301909,
},
["Spott von Azshara 04"] = {
301910,
},
["Bereits abgeschlossen"] = {
301926,
},
["\"Mardivas' Labor\" annehmen"] = {
301927,
},
["Okani beschwören"] = {
301934,
302607,
},
["Bereit zum Anstoßen"] = {
301939,
},
["Manapaffs Verbindung: Stratholme"] = {
301941,
},
["Bereits festgelegt"] = {
301942,
},
["[DNT] Honey Smash"] = {
301943,
},
["Auf den Widerstand anstoßen"] = {
301945,
},
["Zwielichtfeuersturm"] = {
301950,
301954,
301961,
302055,
302090,
302099,
302105,
},
["Cosmetic - BarPatronStand and Drink Breakable (Gnome Mug)"] = {
301953,
},
["[DNT] Credit - Eastern Marker Examined"] = {
301955,
},
["[DNT] Credit - Western Marker Examined"] = {
301956,
},
["[DNT] Credit - Southern Marker Examined"] = {
301957,
},
["[DNT] Credit - Accord Formed"] = {
301958,
},
["~Play Azshara Cutscene"] = {
301959,
},
["Cosmetic - SitChairLow and Drink Breakable (Gnome Mug)"] = {
301960,
},
["[DNT] Conversation - Amathet RP"] = {
301962,
},
["[DNT] Conversation - Aqir RP"] = {
301964,
},
["[DNT] Conversation - N'Zoth RP"] = {
301965,
},
["[DNT] Conversation - Accord RP"] = {
301966,
},
["[DNT] Credit - Threat Complete"] = {
301970,
},
["[DNT] Launch Amathet Threat"] = {
301971,
},
["Hüter beschwören"] = {
301974,
301976,
302619,
302640,
},
["Oculeth beschwören"] = {
301978,
301983,
},
["Teleport zur Herzkammer"] = {
301979,
315926,
},
["Quest abbrechen - \"Es war ihre Wahl\""] = {
301980,
},
["Trank der geistigen Klarheit"] = {
301981,
307095,
307161,
},
["Wassergefüllte Blase"] = {
301984,
301987,
301988,
302635,
},
["Grausiger Spucker"] = {
301985,
},
["Schmiererlachenrückstoß"] = {
301989,
},
["Ziggy"] = {
301992,
},
["Gruftbestie"] = {
301996,
},
["Gezeitenstein aufräumen"] = {
302002,
},
["Sedimentleder"] = {
302007,
302010,
302011,
},
["Kürschnertechnik: Sedimentleder (Rang 1)"] = {
302008,
},
["Kürschnertechnik: Sedimentleder (Rang 2)"] = {
302012,
},
["Kürschnertechnik: Sedimentleder (Rang 3)"] = {
302013,
},
["Klippenschuppe"] = {
302014,
302015,
302016,
},
["Wiederaufbau versuchen"] = {
302017,
302018,
},
["Mit Janius sprechen"] = {
302020,
},
["BUMMZOOKA 3000"] = {
302021,
},
["Norbitrakete"] = {
302022,
302147,
},
["Neri an den Wrackteilen"] = {
302024,
},
["Vom Flüstern überwältigt"] = {
302026,
},
["Gunst der Königin"] = {
302029,
},
["Abscheu der Königin"] = {
302030,
304757,
304758,
304759,
304760,
304761,
304762,
304763,
304764,
304766,
304768,
304770,
304771,
},
["Münzen spucken"] = {
302038,
302039,
},
["'Allein stehen' erfüllt"] = {
302041,
},
["'Reihen schließen' erfüllt"] = {
302042,
},
["'Aufgeschobenes Urteil' erfüllt"] = {
302043,
},
["'Gehorsam oder Leid' erfüllt"] = {
302044,
},
["'Leistungswiederholung' erfüllt"] = {
302045,
},
["Echoteilung"] = {
302046,
302051,
302085,
},
["Missgunst der Königin"] = {
302047,
},
["Schattenblutspeichel"] = {
302048,
},
["[DNT] Ping - \"To Ramkahen\" Started"] = {
302050,
},
["Erfolgsüberprüfung - Hofstaat der Königin"] = {
302054,
},
["Play RTC: Magni, Wrathion"] = {
302057,
302058,
},
["Funkenblitzsalve"] = {
302060,
302088,
302103,
302125,
302128,
},
["Beute des berüchtigten Kämpfers"] = {
302061,
302062,
302063,
302064,
302065,
},
["Beute des berüchtigten Herausforderers"] = {
302066,
302067,
302068,
302069,
302070,
},
["Beute des berüchtigten Duellanten"] = {
302071,
302072,
302073,
302074,
302075,
},
["Beute des berüchtigten Rivalen"] = {
302076,
302077,
302078,
302079,
302080,
},
["Beute der berüchtigten Elite"] = {
302081,
},
["Leylinie kanalisieren"] = {
302084,
302091,
302095,
},
["Ping: Run to Oglethorpe"] = {
302086,
},
["Ping: Explode"] = {
302092,
},
["Ping: Guardian"] = {
302093,
},
["Ping: Battle Pet"] = {
302094,
},
["Wandering Phantasm Cosmetic"] = {
302097,
},
["Paladin Spawn Cosmetic"] = {
302101,
},
["Neris Kelpbeere"] = {
302108,
},
["[DNT] Teleport"] = {
302109,
302113,
302114,
302899,
304807,
311095,
311598,
314190,
314216,
314632,
314645,
314670,
318317,
319583,
319614,
320150,
321238,
321474,
326225,
329983,
335331,
339548,
339762,
342209,
347261,
347271,
351476,
352497,
353526,
353607,
353608,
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
433558,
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
467226,
468218,
469739,
469741,
469885,
469887,
470798,
470860,
471189,
472066,
473787,
1225740,
1225811,
1226497,
1227094,
1227433,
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
1246474,
1247373,
1250422,
1257710,
1258119,
1259271,
1260727,
1262039,
1265365,
1265368,
1265791,
1266224,
1269327,
1270578,
1270725,
1271531,
1271532,
1271533,
1272461,
1272466,
1273130,
1273149,
1278024,
1278031,
1278032,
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
1294893,
1294907,
1294918,
1295255,
1318852,
1319068,
1319275,
},
["Unter der fliegenden Unterdrückungseinheit JK-8"] = {
302111,
},
["Leerenfänge"] = {
302112,
},
["Music Choice: TBD"] = {
302115,
302116,
302118,
302120,
302122,
},
["Ansturm des alten Großhauers"] = {
302117,
302121,
302124,
302126,
},
["Musikauswahl: Komplette Wiedergabeliste"] = {
302123,
},
["Schallplatte: Gnomeregan für immer"] = {
302127,
},
["Blackmane Cosmetic State"] = {
302129,
},
["Cosmetic - Tideskorn Squid Head"] = {
302130,
},
["Geschlossener Fallenzustand"] = {
302132,
},
["Schallplatte: Mimirons Gedankenblitz"] = {
302133,
},
["Schallplatte: Schlacht von Gnomeregan"] = {
302134,
},
["Schallplatte: Tiefen von Ulduar"] = {
302136,
},
["Schallplatte: Triumph von Gnomeregan"] = {
302137,
},
["Offener Fallenzustand"] = {
302138,
302142,
302151,
302152,
},
["Unverderbte Leerenschwinge"] = {
302143,
},
["Blackmane Supercharged Cosmetic State"] = {
302149,
},
["Karte zu Zem'lans verlorenem Schatz"] = {
302150,
302933,
},
["Ausgespült"] = {
302155,
302156,
},
["Schneckenwahnsinn!"] = {
302163,
302168,
302174,
},
["Neris Sklavenkapsel"] = {
302164,
},
["Entfesselte Arkanbrut"] = {
302171,
302176,
302177,
},
["[DNT] Halls of Origination Image"] = {
302172,
},
["Seltsamer Schleim"] = {
302179,
302180,
302215,
},
["Altmetallbombe"] = {
302183,
302195,
302199,
1286942,
},
["[DNT] Mogu'shan Vaults Image"] = {
302184,
},
["Zum Abflug"] = {
302186,
},
["Hochgeborenenkompendium der wirbelnden Fluten"] = {
302187,
},
["Hochgeborenenkompendium des mystischen Bollwerks"] = {
302190,
},
["Proximales Chaos"] = {
302191,
302193,
302203,
302207,
},
["Innereien einlegen"] = {
302194,
},
["Cosmetic - Dance Aura"] = {
302212,
},
["Energiepanzerung"] = {
302213,
},
["Daphne Funkybeats: Musik abspielen"] = {
302214,
},
["OOX-Bomber/MG steuern"] = {
302217,
},
["OOX-Bomber/MG - Player (Reverse Cast)"] = {
302218,
},
["Zauberbenutzeroberfläche für Norbit beschwören"] = {
302220,
},
["Entziehende Wurzeln"] = {
302224,
302226,
302251,
339936,
339937,
339938,
},
["Erste Arkanistin Thalyssra beschwören"] = {
302228,
},
["Thalyssra freigeben"] = {
302229,
},
["PTR ONLY Template Character War Campaign fixup [DNT]"] = {
302231,
},
["Seilstrahl abbrechen"] = {
302233,
},
["Gerüchten zufolge..."] = {
302238,
302239,
},
["Schlüsseljagd"] = {
302245,
302246,
},
["Suche nach der Weltader"] = {
302247,
},
["Kluft des Wahnsinns"] = {
302255,
},
["Solesa Naksu [DNT] Name"] = {
302257,
},
["Geborgener Mechamotorradschild"] = {
302258,
},
["Gefallene Diener: Auslöschungselementar"] = {
302259,
},
["Wissen des Visionsforschers"] = {
302260,
},
["Wissen des Visionsforschers: +10% geläuterte Andenken"] = {
302261,
},
["Neris Tasche"] = {
302264,
},
["Poens Tasche"] = {
302265,
},
["Geschenk der Königin"] = {
302268,
302269,
302271,
374546,
},
["Herz eines Champions"] = {
302273,
},
["Fulminanter Schock"] = {
302274,
},
["Instabiles Abbild"] = {
302280,
},
["Teilungsblitz"] = {
302282,
},
["Zorn der Königin"] = {
302284,
336003,
336006,
440188,
},
["Wirbelkapper"] = {
302288,
},
["Geistesentzug"] = {
302289,
302294,
302304,
},
["Usha Eyegouge Conversation"] = {
302290,
},
["Nanobotreparatureinheit"] = {
302291,
},
["Norbit: Warnung zum Verlassen des Gebiets"] = {
302292,
},
["Schneidklaue"] = {
302295,
388745,
464825,
},
["Grumbol Grimhammer Conversation"] = {
302296,
},
["Cosmetic - SitGround and Drink Breakable (Gnome Mug)"] = {
302298,
},
["~20% Wrapper - Exit Norbit"] = {
302306,
},
["Fernleitgerät"] = {
302307,
302308,
302311,
302312,
},
["Kill Credit: Kalecgos Met"] = {
302313,
},
["Kriegerausrüstung erhalten"] = {
302316,
},
["[UNUSED]Controlling"] = {
302320,
},
["[UNUSED]Enter Mine-Bot Vehicle [DNT]"] = {
302321,
},
["[UNUSED]Remove Mine"] = {
302328,
},
["The Restless Cabal [DNT]"] = {
302334,
},
["Zwielichtsplitter"] = {
302336,
},
["Moving Mine-Bot 5000 Knockback Effect [DNT]"] = {
302345,
},
["Leistungsperfektionsgetriebe"] = {
302348,
},
["Tiefseepanzer"] = {
302350,
302568,
},
["[UNUSED]Tampering Deterrent Field"] = {
302351,
302355,
},
["Pedal to the Metal VO Dummy"] = {
302353,
},
["Burnout VO Dummy"] = {
302354,
302600,
},
["Fischige Feinde"] = {
302358,
},
["Meeresbodenakrobatik"] = {
302359,
},
["Interozeanische Navigation"] = {
302360,
},
["Alabastersturmkralle"] = {
302361,
},
["Alabasterdonnerschwinge"] = {
302362,
},
["Zwielichtmantel"] = {
302364,
302368,
},
["Das Maul der Leere"] = {
302365,
302366,
},
["Überprüfung auf seltene Gegner"] = {
302370,
},
["Lebensanima fokussieren"] = {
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
["Durch Wahnsinn geläutert"] = {
302373,
},
["Erbeuteter Brief"] = {
302376,
},
["Händlerinventar"] = {
302380,
},
["Elementarinstinkte"] = {
302381,
},
["Schaden gegen Entartungen"] = {
302382,
},
["Meeresbodenläufer"] = {
302383,
},
["Gesundheit nach Wiederbelebung"] = {
302385,
305670,
},
["Azerothmini: Izira Getriebeschwur"] = {
302389,
302506,
303052,
},
["Azerothminisockel"] = {
302391,
},
["Azerothmini - Nach Kampf suchen"] = {
302392,
},
["Azerothmini - Lasst uns kämpfen"] = {
302393,
},
["Cosmetic - ChannelCastOmni Breakable (Priest - Void)"] = {
302397,
},
["Cosmetic - ChannelCastOmni Breakable (Druid - Nature)"] = {
302400,
},
["Azerothminiexplosion"] = {
302401,
303143,
},
["Cosmetic - Using Wrench Breakable"] = {
302403,
},
["Azerothmini: Bondo Brummblock"] = {
302404,
302511,
303058,
},
["Azerothmini: Schraubbot"] = {
302405,
303144,
303145,
},
["Augenlose Sicht"] = {
302406,
328141,
328230,
},
["Azerothmini: Rohtrogg"] = {
302407,
302551,
303035,
},
["Präsentationssockel für Azerothmini: Mechagon"] = {
302408,
302445,
},
["Rohtroggkleidung (Mini)"] = {
302409,
},
["Arkanes Abbild"] = {
302410,
401648,
1228033,
1228034,
1297745,
},
["Leerenabbild"] = {
302411,
},
["Wässriges Abbild"] = {
302412,
},
["Energiesteuerung"] = {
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
["Präsentationssockel für Azerothmini benutzen"] = {
302414,
},
["Teleport: Der Ewige Palast"] = {
302415,
},
["Azerothmini: Oberfunks"] = {
302416,
302557,
303054,
},
["Erlass der Königin: Unaufhaltsam"] = {
302417,
302418,
},
["Erlass der Königin: Verbergen"] = {
302420,
302421,
},
["Azerothmini: Gazlowe"] = {
302422,
302518,
303053,
},
["Azerothmini: JK-8"] = {
302423,
302559,
303057,
},
["Azerothmini: König Mechagon"] = {
302424,
302572,
303055,
},
["Azerothmini: Erazmin"] = {
302425,
302519,
303056,
},
["Azerothmini: Cork Schutzgart"] = {
302426,
302574,
303060,
},
["Jägerkillerkanone (Mini)"] = {
302427,
},
["Psychische Bombe"] = {
302429,
302431,
},
["Kann Ebenhorn heilen"] = {
302430,
},
["Energielevel"] = {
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
},
["Azerothmini: Radstern"] = {
302444,
302582,
303062,
},
["Eispfad"] = {
302452,
302453,
302522,
},
["Verderbtes Frostfragment"] = {
302454,
},
["Verderbtes Flammenfragment"] = {
302456,
},
["[DNT] Summon Eye Spy Whisper"] = {
302458,
},
["Schwimmerbeine"] = {
302459,
},
["[DNT] Pheromone Trail"] = {
302462,
},
["Azerothmini - Sofortiger Tod"] = {
302464,
},
["Intraozeanische Navigation"] = {
302467,
},
["Phantomfleischwunde"] = {
302474,
},
["Quasifacettierter Scanner"] = {
302476,
302485,
305256,
},
["Zivilisten beschwören"] = {
302479,
},
["Kill Credit: Scrying Stone used"] = {
302481,
},
["Activate Ward - CustomSpell01"] = {
302482,
},
["Activate Ward - CustomSpell02"] = {
302484,
},
["Hand beschwören"] = {
302486,
},
["Bombe beschwören"] = {
302488,
},
["Arkane Atempause"] = {
302490,
},
["Thalyssra erscheint"] = {
302492,
},
["Leerenentladung"] = {
302494,
423324,
423327,
442162,
442163,
442164,
1268670,
},
["Daphne Funkybeats: DJ-Ohrhörer"] = {
302495,
},
["Aquäusreliquiar"] = {
302496,
304540,
304541,
304542,
304543,
304544,
304545,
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
["Verschmelzendes Blut der Bezwungenen"] = {
302498,
},
["Aufkommender Schlachtfeldzorn"] = {
302499,
},
["Azerothmini, 2. Chance"] = {
302501,
},
["Benthischer Umweltschützer"] = {
302502,
},
["Azerothmini: Naeno Megarumms"] = {
302505,
302576,
303059,
},
["Letzter Stich"] = {
302507,
305996,
441485,
441489,
443487,
443491,
450697,
450700,
},
["Trogg Defeated Conversation"] = {
302510,
},
["Dunkle Kugel"] = {
302512,
302517,
302521,
302524,
302592,
302594,
426825,
426826,
426860,
426865,
426873,
450854,
450855,
450856,
450858,
450859,
450860,
},
["Gunker Defeated Conversation"] = {
302514,
},
["Ungeschützter Körper"] = {
302515,
},
["Junker Gang Defeated Conversation"] = {
302516,
},
["HK enroute to the Heaps Conversation"] = {
302520,
},
["JK auf dem Weg zu Bondos Hof"] = {
302526,
},
["JK auf dem Weg zum Schrottknochenbau"] = {
302527,
},
["Geborgenen Kanister absetzen"] = {
302528,
},
["Schwere Last"] = {
302529,
304547,
304586,
},
["JK auf dem Weg Schrottwattdepot"] = {
302532,
},
["Geborgener Kanister"] = {
302533,
},
["Schlick beleben"] = {
302535,
302649,
},
["Tobende Fluten"] = {
302538,
302539,
302542,
},
["Glitzernde Barriere"] = {
302543,
},
["Spielercharaktere betreten Bondos Hof"] = {
302544,
},
["Javelin of Suramar (DNT)"] = {
302545,
302548,
},
["Aufgebrochener Meeresboden"] = {
302546,
},
["Zonenintro-RP"] = {
302549,
},
["Ansteigende Flut"] = {
302550,
302579,
302580,
306146,
},
["Betäubungsstaub"] = {
302552,
},
["Spielercharaktere betreten den Schrottknochenbau"] = {
302553,
},
["Troggkönig schreit Spielercharaktere an"] = {
302554,
},
["JK-Warnung"] = {
302556,
},
["Fae Boss 01 - Visibility and Conversation"] = {
302566,
},
["Play Scene - Seeing the Army"] = {
302567,
},
["Naga Channel"] = {
302569,
},
["Azerothmini markieren: Zankfett"] = {
302575,
},
["Stachelhäutung"] = {
302578,
},
["Spielercharaktere betreten die Halden"] = {
302581,
},
["Azerothmini: Rumsatron"] = {
302584,
302586,
303061,
},
["[DNT] Teleport - Mogu'shan Palace"] = {
302590,
},
["Frontkämpferstandfestigkeit"] = {
302599,
},
["Hand von Neptulon"] = {
302602,
},
["Play Scene - Meeting Azshara"] = {
302609,
304957,
},
["test knockback"] = {
302613,
},
["Neris Kelpbeere kurz"] = {
302615,
},
["Azerothminipfeil"] = {
302616,
},
["Shared Aura"] = {
302625,
302627,
302628,
302629,
302630,
302631,
302632,
},
["Neri Spezial 01"] = {
302626,
},
["Neri Spezial 08"] = {
302634,
},
["Nagazentaurin - Leutnant anwesend"] = {
302638,
},
["Poen Pocket Trigger"] = {
302641,
},
["Geschenk der Gezeiten"] = {
302642,
},
["Präsentationssockel für Azerothmini: Nazjatar"] = {
302643,
302644,
},
["Kypariverderbnis"] = {
302647,
302741,
},
["Azerothmini: X- Lady Silazsi"] = {
302652,
},
["Azerothmini: X- Turg"] = {
302653,
},
["Finished Ralia's Ritual Aura (DNT)"] = {
302654,
},
["Azerothmini: X- Ulmath"] = {
302655,
},
["Cosmetic Unlock"] = {
302658,
},
["Neri POI Gate"] = {
302660,
},
["Neri Zitterstachel"] = {
302661,
},
["Vim POI Gate"] = {
302663,
},
["Vim POI Tidestone"] = {
302665,
},
["Neris Seetang, voll"] = {
302666,
},
["Neris Seetang, kurz"] = {
302667,
},
["Neri Schnappdrache"] = {
302672,
},
["[DNT] Statue Visual"] = {
302673,
306901,
},
["Hydraxis"] = {
302675,
},
["Vim POI Zin-Azshari"] = {
302678,
},
["Neri POI Zin-Azshari"] = {
302679,
},
["Summon Wind (DNT)"] = {
302683,
},
["Neri - Eier aufbrechen"] = {
302684,
},
["Anti-Gravity Pack[DNT]"] = {
302685,
},
["Wartet"] = {
302686,
333028,
},
["Poen POI Nar'anan"] = {
302688,
},
["Leerenverhandlung"] = {
302696,
302702,
302960,
303104,
},
["[DNT] Puzzle Solved"] = {
302705,
},
["Neri Spezial 02"] = {
302715,
},
["Neri Spezial 03"] = {
302716,
},
["Neri Spezial 04"] = {
302717,
},
["Neri Spezial 05"] = {
302719,
},
["Neri Spezial 06"] = {
302720,
},
["Aura der Sonne"] = {
302721,
317445,
},
["Mampfkampftrophäe des Braufests"] = {
302723,
302750,
362988,
},
["[DNT] Summon Collision"] = {
302725,
},
["Zurück zu Hydraxis"] = {
302726,
},
["Neri Spezial 07"] = {
302727,
},
["Neri Spezial 09"] = {
302728,
},
["Neri Spezial 10"] = {
302729,
},
["Champion des Braufestmampfkampfs"] = {
302730,
},
["Poen Spezial 01"] = {
302737,
},
["Poen Spezial 02"] = {
302738,
},
["Poen Spezial 03"] = {
302739,
},
["Poen Spezial 04"] = {
302740,
},
["Poen Spezial 05"] = {
302742,
},
["Poen Spezial 06"] = {
302743,
},
["Poen Spezial 07"] = {
302744,
},
["Poen Spezial 08"] = {
302745,
},
["Poen Spezial 09"] = {
302746,
},
["Poen Spezial 10"] = {
302747,
},
["Motohirnspinnenexplosion"] = {
302748,
},
["Poens Aalfleisch"] = {
302749,
},
["Poens Muscheln"] = {
302751,
},
["Poens Wasser"] = {
302752,
},
["Poens Halsschmuck"] = {
302753,
},
["Poens Rocheneier"] = {
302754,
},
["Poens Rochenfleisch"] = {
302755,
},
["Aura - Ground/Swim Interrupt"] = {
302756,
},
["Poens Schriftrollen"] = {
302757,
},
["Ruhm des Braufestmampfkampfs"] = {
302758,
302759,
304930,
},
["Im Schutz"] = {
302761,
302762,
},
["Biss des Leviathans"] = {
302763,
302773,
},
["Anti-Gravity Backpack Ride [DNT]"] = {
302764,
},
["Anti-Gravity Backpack - Reverse Cast Ride [DNT]"] = {
302765,
},
["Hilfloses Kleintier tragen"] = {
302766,
302787,
},
["Allein stehen - Dauer ändern"] = {
302767,
},
["Aufgeladener Biss"] = {
302768,
302772,
447921,
},
["Der Gravitation trotzen"] = {
302771,
1239219,
},
["Leuchtende Algen"] = {
302775,
302776,
},
["[UNUSED]Remove Mine Success Visual [DNT]"] = {
302777,
},
["Verstärkte kräuselnde Welle"] = {
302779,
},
["Reihen schließen - Dauer ändern"] = {
302781,
},
["Aufgeschobenes Urteil - Dauer ändern"] = {
302782,
},
["Gehorsam oder Leid - Dauer ändern"] = {
302783,
},
["Leistungswiederholung - Dauer ändern"] = {
302784,
},
["[DNT] Long Walk"] = {
302786,
302788,
302789,
},
["Leitfähiger Speichel"] = {
302792,
302798,
},
["Schneller Spektraltiefenrochen"] = {
302794,
},
["Schnelles Spektralmagnetfahrzeug"] = {
302795,
},
["Schneller gepanzerter Spektralgreif"] = {
302796,
},
["Schneller Spektralpterrordax"] = {
302797,
},
["Gossip Cooldown [DNT]"] = {
302801,
},
["[DNT] Bee On Wall"] = {
302802,
},
["Hilfloses Kleintier fallen lassen"] = {
302803,
},
["[DNT] Bee On Wall 02"] = {
302804,
},
["[DNT] Bee On Wall 03"] = {
302805,
},
["Ereignis-Ho-zen besiegt"] = {
302806,
},
["8.2 Junkyard Dungeon - Sludge Boss - Achievement Critter - 01 Cosmetics"] = {
302817,
},
["Vim Spezial 01"] = {
302821,
},
["Vim Spezial 02"] = {
302822,
},
["Vim Spezial 03"] = {
302823,
},
["Vim Spezial 04"] = {
302824,
},
["Vim Spezial 05"] = {
302825,
},
["Vim Spezial 06"] = {
302826,
},
["Vim Spezial 07"] = {
302827,
},
["Vim Spezial 08"] = {
302828,
},
["Vim Spezial 09"] = {
302829,
},
["Vim Spezial 10"] = {
302830,
},
["Vim Quest - Tiefschlag"] = {
302831,
},
["Vim Quest - Tollen"] = {
302832,
},
["Vim Quest - Hydra"] = {
302833,
},
["Vim Quest - Enthüllung"] = {
302834,
},
["[DNT] Fade Out + Trigger Teleport"] = {
302838,
},
["[DNT] Fade Out"] = {
302839,
312216,
312220,
314007,
388775,
431768,
},
["Viele schmerzhafte Stiche"] = {
302842,
},
["Visuelle Holosphäre"] = {
302845,
},
["Bedrohung generieren"] = {
302846,
},
["Bioelektrische Verdauung"] = {
302852,
302857,
302862,
304835,
},
["Taoshi ist in der Nähe"] = {
302854,
},
["Königin Azshara"] = {
302860,
304752,
304753,
304754,
304755,
304756,
},
["First Pedestal Ping (DNT)"] = {
302871,
},
["Second Pedestal Ping (DNT)"] = {
302872,
},
["Third Pedestal Ping (DNT)"] = {
302873,
},
["Fourth Pedestal Ping (DNT)"] = {
302874,
},
["Ralia Ping (DNT)"] = {
302875,
},
["~Encounter Completion Check~"] = {
302876,
},
["Anfängliche Aura"] = {
302877,
},
["Unerschöpflicher Schild"] = {
302878,
302879,
302898,
},
["Teleport: Stock J"] = {
302881,
},
["Kürschnertechnik: Klippenschuppe (Rang 1)"] = {
302886,
},
["Kürschnertechnik: Klippenschuppe (Rang 2)"] = {
302887,
},
["Kürschnertechnik: Klippenschuppe (Rang 3)"] = {
302888,
},
["[DNT] Trigger Wall Spears"] = {
302889,
},
["Essenztrichter"] = {
302890,
1255417,
},
["Azerothmini: Sapphronetta"] = {
302891,
302894,
303063,
},
["Nervig"] = {
302893,
326756,
457425,
},
["Energieschublog"] = {
302897,
},
["[DNT] Summon Bee"] = {
302901,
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
["Verlockende Blüte"] = {
302906,
},
["Vantusrune: Königin Azshara"] = {
302913,
302914,
},
["Realitätsverschiebung"] = {
302916,
302952,
302953,
302957,
302961,
302962,
302984,
302985,
},
["Zoatroiden beschwören"] = {
302918,
470429,
470430,
470580,
},
["Speerfalle"] = {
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
["Lady Priscilla Aschenwind"] = {
302920,
},
["Azeritüberladung"] = {
302922,
},
["[DNT] Zoratroid Death"] = {
302925,
},
["Stand Alone Mythic Area Trigger"] = {
302934,
},
["Resistentakel"] = {
302935,
},
["Form Ranks Mythic Area Trigger"] = {
302938,
},
["Durchnässendes Stampfen"] = {
302939,
},
["Repeat Performance Mythic Area Trigger"] = {
302941,
},
["Deferred Sentence Mythic Area Trigger"] = {
302942,
},
["Beute einfangen"] = {
302943,
398782,
},
["Obey or Suffer Mythic Area Trigger"] = {
302944,
},
["BIENEN?!"] = {
302945,
},
["Rache der Toten"] = {
302946,
},
["Hochladen: Ressourcenbaupläne"] = {
302947,
},
["Konduktives Zerschmettern"] = {
302948,
},
["Erlassplatzierungszauber"] = {
302959,
},
["Azsharas Ankunft"] = {
302974,
},
["Charged Cog Visual"] = {
302975,
},
["Aschenwinds Aufstieg"] = {
302976,
},
["Potenz des Genies"] = {
302986,
302988,
302995,
303017,
303018,
},
["Instabile Regeneration"] = {
302987,
},
["Endless Tincture of Renewed Combat (DNT)"] = {
302996,
},
["Siren's Alchemist Stone (DNT)"] = {
302997,
},
["Actionfigur von Sapphronetta Chaise"] = {
303000,
},
["Ausgelöster Effekt"] = {
303001,
},
["Verstrahlte Grundierung"] = {
303003,
},
["Brewfest - Alliance - Tapping Of The Keg - Event Starting - SOUND"] = {
303004,
},
["Arkanes Herz"] = {
303006,
303209,
303210,
303211,
},
["Loyal bis zum Ende"] = {
303007,
303250,
303365,
},
["Wogende Fluten"] = {
303008,
303388,
303389,
303390,
303438,
},
["Brewfest - Alliance -InvasionEvent - EventStart - SOUND"] = {
303010,
},
["Heranzoomen"] = {
303011,
370276,
},
["Brewfest - Alliance - InvasionEvent - EventEnd - SOUND"] = {
303013,
},
["Brewfest - Alliance - Tapping Of The Keg - CountDown Cheers - SOUND"] = {
303014,
},
["Brewfest - Alliance - Tapping Of The Keg - Final Cheer - SOUND"] = {
303015,
},
["Unterwasserreittier in Nazjatar"] = {
303016,
},
["[DNT] Teleport: Thundetotem"] = {
303019,
},
["Knospende Tiefenkoralle"] = {
303020,
},
["Sprühbot 0D"] = {
303023,
},
["Edikt verkünden"] = {
303028,
},
["Placeholder [DNT]"] = {
303029,
303030,
303031,
303032,
},
["Erlasse der Ungläubigen"] = {
303036,
},
["Edict of the Myrmidon - Controller (DNT)"] = {
303040,
},
["Edikt des Myrmidonen"] = {
303041,
},
["Edict of the Sea Witch - Controller (DNT)"] = {
303042,
},
["Schutzbarriere senken"] = {
303043,
305186,
},
["Edikt der Meerhexe"] = {
303044,
},
["Zum Schutz zurückkehren"] = {
303047,
},
["Summon Cole (DNT)"] = {
303064,
},
["Summon Cole - Combat Training (DNT)"] = {
303065,
306397,
},
["Roped (DNT)"] = {
303067,
},
["Summon Rupert - Combat Training (DNT)"] = {
303068,
},
["Brewfest - Horde - Tapping Of The Keg - Event Starting - SOUND"] = {
303069,
},
["Brewfest - Horde - Tapping Of The Keg - Final Cheer - SOUND"] = {
303070,
},
["Brewfest - Horde - Tapping Of The Keg - CountDown Cheers - SOUND"] = {
303071,
},
["Brewfest - Horde - InvasionEvent - EventEnd - SOUND"] = {
303072,
},
["Brewfest - Horde -InvasionEvent - EventStart - SOUND"] = {
303073,
},
["Multiplier Dummy Aura (DNT)"] = {
303074,
},
["Knisternde Kugel"] = {
303077,
303082,
303085,
},
["Crackling Orb Cosmetics"] = {
303079,
},
["Jump Behind (DNT)"] = {
303081,
303110,
312755,
312757,
},
["Cole Aura - Phase 1 (DNT)"] = {
303083,
},
["Energiezellen beisteuern (1) - Startrampe 1"] = {
303086,
},
["Energiezellen beisteuern (1) - Startrampe 2"] = {
303087,
},
["Energiezellen beisteuern (1) - Startrampe 3"] = {
303088,
},
["Energiezellen beisteuern (1) - Startrampe 4"] = {
303090,
},
["Energiezellen beisteuern (1) - Startrampe 5"] = {
303091,
},
["Energiezellen beisteuern (1) - Startrampe 6"] = {
303092,
},
["Energiezellen beisteuern (1) - Startrampe 7"] = {
303093,
},
["Statischer Sprung"] = {
303095,
303096,
},
["Skalarer Strahl"] = {
303097,
},
["Azeroth Mini - Response Combat Ping"] = {
303098,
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
["FEHLER"] = {
303103,
303105,
303178,
303181,
},
["jkwon test 5a"] = {
303106,
},
["Abbruchpfeil für Azerothmini"] = {
303107,
},
["Cole Aura - Phase 2 (DNT)"] = {
303108,
},
["Ersatzteile entpacken"] = {
303112,
},
["Cole Aura - Phase 3 (DNT)"] = {
303116,
},
["Weiter Hieb"] = {
303119,
356446,
},
["Combat Training Complete (DNT)"] = {
303120,
317091,
},
["Rope Training Complete (DNT)"] = {
303122,
},
["Läuternder Strom"] = {
303125,
},
["Kraftzellen"] = {
303128,
},
["Szene starten - Wasserfallschiff"] = {
303129,
},
["Azerothmini - Kampf - Ihr verliert"] = {
303130,
},
["Azerothmini - Kampf - Ihr seid dran"] = {
303131,
},
["Explodierender Kugelfisch"] = {
303133,
305313,
305314,
305315,
305331,
355423,
},
["Alptraumjäger"] = {
303134,
305180,
},
["Azerothmini - Kampf - Kampf vorüber"] = {
303136,
},
["Resource Proc Spell (DNT)"] = {
303137,
},
["Play Scene Meet Other Faction (Alliance)"] = {
303138,
},
["Azeroth Mini - Battle You - AOE SPECIAL Attack"] = {
303139,
},
["Azeroth Mini - Battle You - BEGIN - SPECIAL Attack"] = {
303140,
},
["Luftunterdrückung"] = {
303151,
},
["Gazlowe Spezial"] = {
303153,
},
["Azerothmini - Eichhörnchenverwandlung"] = {
303154,
},
["Mecherschaffer"] = {
303155,
},
["Tiefer Schnitt"] = {
303158,
398780,
449584,
449585,
},
["Azerothmini - Oberfunks Spezial"] = {
303159,
},
["Korallenschild"] = {
303160,
},
["Azerothmini: Pascal-K1N6"] = {
303163,
303169,
303170,
},
["Azerothmini - Eichhörnchen"] = {
303164,
},
["Gezeitenschlag"] = {
303167,
398796,
},
["Azerothmini: Gorillabot"] = {
303171,
303172,
303173,
},
["~Azeroth Mini - Cleanup~"] = {
303174,
},
["Schockverbindung"] = {
303184,
303186,
304856,
305692,
305693,
470202,
},
["Segen der Tiefen"] = {
303187,
303189,
1276572,
},
["In Formation"] = {
303188,
325073,
325443,
348392,
},
["Zündkerze"] = {
303194,
},
["Abyssische Wut"] = {
303197,
303198,
455307,
},
["Widget Aura"] = {
303208,
},
["Omnipotenz"] = {
303212,
},
["MACH DAS!"] = {
303213,
},
["Ping Rupert (DNT)"] = {
303216,
},
["Geistversklavung"] = {
303217,
303219,
},
["Befehl der Königin"] = {
303225,
303244,
399071,
399073,
},
["Auf Taoshi fixieren"] = {
303229,
},
["Hoffnungsvolle Zauberformel"] = {
303230,
},
["Random Talk Trigger"] = {
303231,
},
["Fehlgeleitete Handlungen entfernen"] = {
303235,
},
["Eindringlingsabwehrfeld"] = {
303252,
303259,
303264,
},
["Zorn des Gezeitenlords"] = {
303260,
399069,
},
["Flag Flight Point - Alliance"] = {
303261,
},
["Launisches Tor"] = {
303262,
303270,
303273,
},
["Beschwören: Todeswarg"] = {
303263,
},
["Reich der Launen"] = {
303266,
},
["Flag Flight Point - Horde"] = {
303271,
},
["Vision des Untergangs"] = {
303277,
303431,
303455,
},
["Feuerballläuterung"] = {
303281,
},
["Teleport zur Bereichsmitte"] = {
303291,
},
["Vergifteter Pfeil"] = {
303296,
},
["Beute der Jägerin"] = {
303298,
},
["Zorn des Ozeans"] = {
303302,
303303,
303304,
303305,
},
["Sphäre der Beeinflussung"] = {
303306,
},
["Eindringlingsabwehrfeld abbrechen"] = {
303307,
},
["Haarschnitt"] = {
303309,
303323,
303435,
},
["Missionsbereich verlassen"] = {
303313,
},
["Beim Verlassen des Missionsbereichs sofort töten"] = {
303314,
},
["Mechanokatze lackieren"] = {
303315,
},
["Hindernde Resonanz"] = {
303316,
303318,
},
["Andenken verleihen"] = {
303317,
304950,
304994,
304995,
307687,
},
["Bioelektrischer Schlag"] = {
303319,
},
["Zeremonielle Degenscheide der Ankoaner"] = {
303325,
},
["Plopp!"] = {
303327,
449859,
449860,
449862,
471711,
1258150,
1258154,
1266340,
1298878,
},
["Währungsbetrag festlegen"] = {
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
["Bienenstock"] = {
303330,
},
["Gekreuzte Drähte"] = {
303333,
},
["Farbenprächtige Meeresblüte"] = {
303334,
},
["8.2 Nazjatar - Week 1 - Horde - Eel Raid Boss - Spawn SOUND [DNT]"] = {
303335,
},
["[DNT] N'Zoth Whispers"] = {
303338,
303434,
304833,
},
["Piekfein"] = {
303346,
338348,
373765,
},
["Lähmende Stacheln"] = {
303350,
305191,
},
["Fez"] = {
303352,
},
["Bioelektrische Ladung"] = {
303353,
303580,
303583,
303621,
},
["Schatz der Meere"] = {
303355,
},
["Deliriumraserei"] = {
303356,
303584,
},
["Pfeife des Flugmeisters verbessern: Nazjatar"] = {
303357,
},
["Giftbolzen"] = {
303358,
303558,
},
["[DNT] Aviana Wind  Missile"] = {
303359,
},
["[DNT] Aviana Wind Missile"] = {
303360,
},
["Zitterlanze"] = {
303361,
303560,
371853,
371855,
371856,
371857,
371862,
376306,
},
["Erfahrung für entfesselte Leibwachen"] = {
303362,
},
["Dornenschuss"] = {
303364,
1266090,
},
["Elektrifizierter Spritzer"] = {
303368,
303374,
303379,
303443,
303444,
303446,
},
["Toxische Blitzsalve"] = {
303373,
},
["Entfesselte Ladung"] = {
303376,
303385,
303387,
},
["Reißzahnwächter rufen"] = {
303377,
},
["Teleport zum Lager am Gezeitenkonflux"] = {
303383,
},
["8.2 Nazjatar - Week 1 - Horde - Eel Raid Boss - Despawn SOUND [DNT]"] = {
303393,
304863,
},
["Bedrohung: Uldum"] = {
303402,
},
["Frostelementar beschwören"] = {
303405,
},
["Activate Power Meter - Stand"] = {
303407,
},
["Unverarbeitetes Azerit tragen"] = {
303408,
303423,
},
["Activate Power Meter - Hold"] = {
303410,
},
["Activate Power Meter - Decay"] = {
303411,
},
["Activate Power Meter - CustomSpell01"] = {
303413,
},
["Activate Power Meter - CustomSpell02"] = {
303414,
},
["Activate Power Meter - CustomSpell03"] = {
303415,
},
["Activate Power Meter - Open"] = {
303416,
},
["Activate Power Meter - Opened"] = {
303417,
},
["Activate Power Meter - Close"] = {
303418,
},
["Activate Power Meter - Closed"] = {
303419,
},
["Activate Power Meter - Birth"] = {
303420,
},
["Bret Test Item Create"] = {
303425,
},
["Erfahrung für Ankoanerleibwachen"] = {
303426,
},
["Unverarbeitetes Azerit werfen"] = {
303427,
},
["Ritual Complete - Burst (DNT)"] = {
303429,
},
["EM-Feld"] = {
303430,
303433,
303436,
},
["Minenbot 5000"] = {
303442,
},
["Gast der Königin"] = {
303445,
},
["Make NPCs Neutral to Alliance ForceReact [DNT]"] = {
303452,
},
["Titanische Machenschaften"] = {
303457,
},
["Gesichtslosenmaske des Waghalsigen"] = {
303459,
313414,
313436,
314714,
},
["[DNT] Shared Health"] = {
303461,
303462,
1232682,
1232683,
1232687,
1282451,
1282452,
},
["Azeritwaffen ausrüsten"] = {
303464,
},
["Kenntnis des Fliegens"] = {
303466,
},
["Wekemara World Boss - Player Tester"] = {
303477,
303479,
},
["Schläger unterjochen"] = {
303478,
303481,
},
["Gelenkter Blitzschlag"] = {
303482,
303484,
303485,
303495,
},
["Blut von N'Zoth"] = {
303483,
307559,
},
["Water Lightning Visual"] = {
303486,
},
["Schockausbruch"] = {
303488,
303491,
303498,
390920,
390921,
397341,
},
["Zankfetts Röster"] = {
303489,
303490,
303769,
303770,
303785,
},
["Water Channel Visual"] = {
303493,
303494,
},
["Felsvernichtung"] = {
303497,
},
["Blutrünstige Koralle"] = {
303499,
303505,
303520,
444433,
444434,
444435,
444455,
},
["Exit Mine-Bot Vehicle [DNT]"] = {
303507,
},
["[DNT] Caverns of Time Portal Channel"] = {
303508,
},
["Portal zu den Höhlen der Zeit"] = {
303510,
466599,
466601,
},
["Larry Testing 11508"] = {
303512,
},
["Kate's Dummy Spell [DNT]"] = {
303514,
},
["Anerkennung"] = {
303522,
},
["Dunkles Bläschen"] = {
303523,
303533,
},
["Superverstärkung"] = {
303525,
},
["[DNT]Summon: Tier 1 Stalker"] = {
303527,
},
["[DNT] Stealth Gauntlet Clean Up"] = {
303528,
},
["Schleimreste"] = {
303529,
},
["Azsharas Begabung"] = {
303531,
303534,
},
["Tosende Fluten"] = {
303532,
303536,
},
["Azsharas Perfektion"] = {
303535,
},
["Azsharas Gerissenheit"] = {
303537,
},
["[DNT] Mount Acquisition Cover"] = {
303538,
},
["Azsharas Grausamkeit"] = {
303539,
},
["Ungewöhnlich weiser Einsiedlerkrebs"] = {
303541,
},
["Tracking Quest Complete - Weapon - Last Weapon"] = {
303544,
},
["Beruhigende Strömungen"] = {
303545,
303546,
378056,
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
["Schlangenritt"] = {
303555,
},
["Käse essen"] = {
303557,
},
["Zitterbolzen"] = {
303559,
},
["[UNUSED]Remove Impediment Visual [DNT]"] = {
303561,
},
["Giftlanze"] = {
303562,
1295790,
1295799,
1295800,
},
["Klingenkoralle"] = {
303564,
303565,
303568,
303570,
303572,
303573,
304877,
},
["Beschwören: Schreckensspinne"] = {
303578,
303751,
},
["Blutige Rückstände"] = {
303589,
303594,
303597,
303682,
},
["Kritische Hauptplatine"] = {
303590,
305340,
306402,
306403,
},
["Zurückerlangen"] = {
303591,
},
["Schnelle Hauptplatine"] = {
303592,
305341,
306404,
306405,
},
["Schattenumschlungene Klinge"] = {
303593,
303598,
304866,
304867,
},
["Meisterhafte Hauptplatine"] = {
303595,
305342,
306406,
306407,
},
["Vielseitige Hauptplatine"] = {
303596,
305343,
306409,
306410,
},
["Cosmetic - Sit + Work on Arm [DNT]"] = {
303599,
},
["Gesichtslosenmaske des Leidenden"] = {
303600,
313417,
313438,
314717,
},
["Ritual des Mondes"] = {
303602,
303721,
},
["Beschleunigtes Ende"] = {
303604,
},
["Kraftstangenwaffe"] = {
303605,
303606,
},
["Verstrahlter Elementling"] = {
303608,
},
["Seelenspalten"] = {
303611,
1303106,
},
["Verweilende Seele"] = {
303614,
303913,
1287105,
},
["Raketenkiste"] = {
303615,
},
["Spiel - Aktiv"] = {
303617,
},
["Spiel - Aktiv - Abbrechen"] = {
303620,
},
["Bessere Freunde"] = {
303624,
303746,
},
["Der Beste von uns"] = {
303626,
},
["Biolumineszierender Ozeanpunsch"] = {
303628,
},
["Explosive Dunkelheit"] = {
303630,
303633,
},
["Sturmverstärkte Klingen"] = {
303677,
303686,
},
["Ermächtigte Beschwörung"] = {
303681,
},
["[DNT] Statue Effect"] = {
303683,
},
["Auffüllen..."] = {
303688,
452896,
452898,
},
["Knisternder Tornado"] = {
303690,
303694,
303729,
},
["[DNT] Awaken"] = {
303691,
},
["Unmenschlicher Schrei"] = {
303695,
},
["Leuchtendes Quallenkraut"] = {
303696,
303698,
303699,
304617,
},
["Azeritessenz erlernen"] = {
303703,
},
["[DNT] Rep Delay"] = {
303705,
303708,
303710,
},
["~Belohnung 001 für gefangenen Gräber"] = {
303715,
},
["Sturm der Ewigen"] = {
303718,
303722,
303723,
303724,
303725,
303726,
303731,
303732,
303733,
303734,
303735,
},
["Feuerwerksschuss"] = {
303720,
303859,
},
["Läuternde Vernichtung"] = {
303727,
303736,
303742,
303755,
303757,
303760,
},
["Schlangenfahrzeug"] = {
303730,
},
["Gletscherelementar beschwören"] = {
303738,
303739,
314602,
},
["[DNT] Trigger Ceiling Spears"] = {
303740,
},
["Zerschmetterndes Niederstrecken"] = {
303741,
},
["Gefrorener Wachposten"] = {
303752,
},
["Krallensprung"] = {
303761,
303762,
303794,
1275900,
1275901,
1275902,
},
["Duellflagge entfernen"] = {
303763,
},
["Teilgenommen"] = {
303764,
},
["Honigrückendrohne"] = {
303766,
},
["Honigrückenschwarmmutter"] = {
303767,
},
["Panzertresorbot"] = {
303784,
},
["Katapult"] = {
303789,
},
["[DNT] Ping Tiles"] = {
303790,
303792,
303806,
},
["[DNT] Air Tile Trigger"] = {
303791,
},
["[DNT] Storm Tile Trigger"] = {
303793,
},
["[DNT] Storm Tile Active"] = {
303796,
},
["Azsharas Heer"] = {
303802,
306176,
306177,
},
["Flammenseuche"] = {
303803,
303805,
303808,
303811,
},
["[DNT] Fire Tile Trigger"] = {
303807,
},
["Fischsauger - Abbrechen"] = {
303809,
},
["[DNT] Fire Tile Active"] = {
303812,
},
["Void Periodic Visual"] = {
303813,
303814,
304331,
304332,
},
["[DNT] Air Tile Active"] = {
303815,
},
["Stage 2 Area Trigger Loc 2 Attack [DNT]"] = {
303817,
},
["Water Periodic Visual"] = {
303821,
303822,
304329,
304330,
},
["Konflikt"] = {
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
["Konflikt und Zwietracht"] = {
303824,
303834,
303835,
303836,
303837,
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
["Majestätischer Schild"] = {
303829,
},
["Arkaner Regen"] = {
303833,
303879,
303880,
303881,
388884,
388885,
388886,
388887,
388888,
388889,
388895,
388898,
388899,
},
["Läutererbefreiung"] = {
303839,
},
["Alchemisches Heilgebräu"] = {
303849,
303851,
},
["Die Leere wartet"] = {
303852,
},
["Ring der verfluchten Liebenden"] = {
303854,
303855,
304922,
304923,
304924,
304925,
304943,
},
["Abgrundmuschel"] = {
303856,
303857,
},
["[DNT] Tiles Reset"] = {
303861,
},
["Wirbelwindfalle"] = {
303862,
303863,
},
["[DNT] Ping Shandris"] = {
303865,
342915,
342916,
},
["Währung löschen"] = {
303866,
},
["Hass ihres Hofes"] = {
303872,
303873,
},
["Überwältigender Frost"] = {
303875,
},
["Überwältigendes Toxin"] = {
303876,
},
["Seltene Belohnung gekauft"] = {
303882,
},
["Flag Tracking Quest [DNT]"] = {
303884,
396944,
397059,
453564,
453565,
455046,
455047,
455048,
455049,
455051,
455053,
455457,
455458,
455459,
455460,
455462,
455463,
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
1255976,
1305952,
},
["Keine EP/Beute"] = {
303887,
},
["Leerenleiter"] = {
303890,
},
["Fleischfresser der Tiefe"] = {
303893,
},
["Arcane Wall [DNT]"] = {
303896,
},
["Kokel"] = {
303899,
},
["Beschwören: Stolzelementar"] = {
303900,
},
["[DNT] Ping - Secret Stairs Open"] = {
303901,
},
["8.2 Nazjatar - World Boss - Bonus Roll - Ulmath"] = {
303908,
},
["8.2 Nazjatar - World Boss - Bonus Roll - Wekemara"] = {
303910,
},
["8.2 Nazjatar - World Boss - Bonus Roll Prompt"] = {
303912,
303914,
306687,
},
["Algantötung"] = {
303918,
},
["Aal-ektrifizierte Verteidigung"] = {
303919,
303929,
},
["Geschmiert"] = {
303924,
},
["Klingen des Sturms"] = {
303935,
303961,
},
["Betörender Einfluss"] = {
303937,
303943,
},
["Verdichtete Alpträume"] = {
303939,
303942,
303945,
},
["Mechaperfektionsturbo"] = {
303947,
},
["Mechaspinne"] = {
303948,
},
["Schockgebissen"] = {
303953,
},
["[DNT] Conversation - Statue Moved"] = {
303959,
},
["[DNT] Conversation - Tile Pressed"] = {
303960,
},
["Eiplatzierung"] = {
303962,
305329,
},
["Verlust geistiger Gesundheit"] = {
303964,
314365,
314366,
},
["Heranwachsender Zoatroid"] = {
303965,
305322,
305338,
},
["Lebensquallität"] = {
303966,
305346,
},
["Rückkehr zum Eingang"] = {
303967,
},
["M.C., behämmert"] = {
303968,
},
["Cosmetic [Do Not Translate]"] = {
303983,
303984,
304362,
304364,
304366,
304718,
305031,
305035,
},
["Karte zur letzten Weltader"] = {
303988,
303989,
},
["Ein winziger Aufziehschlüssel"] = {
303990,
},
["Luftkissenfahrzeug lackieren"] = {
303991,
},
["Buch der Entfesselten"] = {
303994,
},
["Geschnitzter Talisman der Ankoaner"] = {
303995,
},
["Azeroth Mini - Cogstar Visual"] = {
303996,
},
["Aussieben"] = {
303998,
},
["Azeroth Mini - Cogstar Effect"] = {
303999,
},
["Azerothmini - Wissenschaft"] = {
304001,
304003,
304004,
},
["Azerothmini - Wissenschaft (Verwandlung)"] = {
304002,
},
["Exit Macaw Check"] = {
304024,
},
["Glyphe 'Finstere Tiefe'"] = {
304028,
304029,
304030,
},
["Glyphe 'Dampfende Wut'"] = {
304031,
304032,
304033,
},
["Glyphe 'Kältewellen'"] = {
304034,
304035,
304036,
},
["Fermentierter Deviatfisch"] = {
304037,
},
["Glyphe 'Killerbienen'"] = {
304039,
304042,
},
["Killerbienen"] = {
304041,
},
["Wasserelementarverwandlung: Finstere Tiefe"] = {
304044,
},
["Wasserelementarverwandlung: Dampfende Wut"] = {
304045,
},
["Wasserelementarverwandlung: Kältewellen"] = {
304046,
},
["Zwietracht"] = {
304055,
304056,
304081,
304089,
304123,
304125,
304533,
305148,
305723,
365903,
449319,
},
["Bindung der Gefallenen"] = {
304075,
},
["Stolz entziehen"] = {
304087,
},
["Massenentkräften"] = {
304093,
},
["[DNT] Conversation - Underground Door Opened"] = {
304094,
},
["Fahrzeugbelebungsprotokoll zurücksetzen"] = {
304099,
},
["[DNT] Conversation - First Door Opened"] = {
304100,
},
["Farbgefüllte Blase"] = {
304102,
304103,
304104,
},
["Vernichtungsleuchtfeuer"] = {
304106,
},
["Römms' automatisches Landemodul"] = {
304107,
},
["Meeresfluch"] = {
304108,
304725,
},
["Kampfgeborene Lebenskraft"] = {
304109,
},
["Rostige Schrottteile"] = {
304110,
304113,
},
["Kampfgeborene Vitalität"] = {
304111,
},
["Funken der Elemente"] = {
304112,
},
["Wundbrandsporen"] = {
304114,
},
["Dampf für die Muskeln"] = {
304115,
},
["Vergifteter Schleifstein"] = {
304117,
},
["Verbesserter Bergbaubohrer"] = {
304118,
},
["Flüssige Geschwindigkeit"] = {
304120,
},
["Natürliche Auslese"] = {
304122,
},
["Natürlicher Ausgleich"] = {
304124,
},
["Kräutermedizin"] = {
304126,
},
["Naga Centaur/Council Reuseable Spell 01"] = {
304127,
},
["Naga Centaur/Council Reuseable Spell 03"] = {
304130,
},
["Naga Centaur/Council Reuseable Spell 04"] = {
304131,
},
["Naga Centaur/Council Reuseable Spell 05"] = {
304132,
},
["Naga Centaur/Council Reuseable Spell 06"] = {
304133,
},
["Verteidiger von Pandaria"] = {
304134,
},
["Naga Centaur/Council Reuseable Spell 07"] = {
304135,
},
["Naga Centaur/Council Reuseable Spell 08"] = {
304136,
},
["Drustvar Dungeon On Path Failing Check"] = {
304138,
},
["Letzte Ruhe der Natur"] = {
304139,
},
["Naga Centaur/Council Reuseable Spell 11"] = {
304140,
},
["Naga Centaur/Council Reuseable Spell 12"] = {
304141,
},
["Naga Centaur/Council Reuseable Spell 13"] = {
304142,
},
["Naga Centaur/Council Reuseable Spell 14"] = {
304143,
},
["Revendreth Reuseable Spell 01"] = {
304144,
},
["Revendreth Reuseable Spell 02"] = {
304145,
},
["Abzeichen des Magierjägers"] = {
304146,
},
["Revendreth Reuseable Spell 03"] = {
304147,
},
["Revendreth Reuseable Spell 04"] = {
304148,
},
["Revendreth Reuseable Spell 05"] = {
304149,
},
["Revendreth Reuseable Spell 06"] = {
304150,
},
["Zauberumkehr"] = {
304151,
},
["Revendreth Reuseable Spell 07"] = {
304152,
},
["Revendreth Reuseable Spell 08"] = {
304153,
},
["Revendreth Reuseable Spell 09"] = {
304154,
},
["Revendreth Reuseable Spell 10"] = {
304155,
},
["Revendreth Reuseable Spell 11"] = {
304156,
},
["Revendreth Reuseable Spell 13"] = {
304158,
},
["Revendreth Reuseable Spell 14"] = {
304159,
},
["Verzweifeltes Würgen"] = {
304165,
},
["[DNT] Conversation - Step 05 Complete"] = {
304174,
},
["MUTTER pingen"] = {
304181,
},
["Übler Hinterkopfschlag"] = {
304182,
},
["Self Stun - (Visual only)"] = {
304184,
},
["Arkaner Stachel"] = {
304186,
},
["Stormling Spawn Visual"] = {
304210,
},
["Zustandsaura"] = {
304219,
305537,
309551,
309559,
315471,
315994,
315998,
317637,
317638,
341899,
},
["See Recap Cutscene [ DNT]"] = {
304220,
305210,
305364,
314460,
},
["Einen Schluck nehmen..."] = {
304223,
},
["[DNT] Boss Defeat Backup"] = {
304233,
},
["Gunst: Stufe 1"] = {
304234,
},
["Andenken der Tiefen"] = {
304237,
304238,
304239,
304272,
304336,
304448,
304449,
304450,
304550,
},
["Realität verfälschen"] = {
304241,
},
["Toxischer Speer"] = {
304245,
},
["Veränderter Geisteszustand"] = {
304246,
},
["Unsterblicher Griff"] = {
304247,
304325,
},
["Unheiliger Hunger"] = {
304249,
},
["[DNT] Clear Quest Highlight"] = {
304250,
},
["Leerenkiele"] = {
304251,
},
["Saurfangs wachsames Auge"] = {
304252,
},
["Cosmetic Flare"] = {
304257,
432189,
},
["Verjüngende Algen"] = {
304259,
304261,
},
["Tod den Lebenden"] = {
304262,
304270,
304277,
},
["Cosmetic Spirit Chains"] = {
304263,
},
["[DNT] Ping - Engine Activated"] = {
304265,
},
["Beruhigendes Geflüster"] = {
304274,
},
["Rasende Verderbnis"] = {
304282,
304285,
304334,
},
["Activate Titan Console - Stand"] = {
304283,
},
["Activate Titan Console - Open, Opened"] = {
304284,
},
["Activate Titan Console - Custom1"] = {
304286,
},
["Activate Titan Console - Close, Closed"] = {
304287,
},
["Activate Titan Console - Custom2"] = {
304288,
},
["Activate Titan Console - Custom3"] = {
304289,
},
["[DNT] Ping - HoA Linked"] = {
304290,
},
["Thrallfixierung"] = {
304291,
304293,
},
["Saurfangfixierung"] = {
304292,
304294,
},
["Krone erschaffen"] = {
304295,
},
["[DNT] Self Screen Shake"] = {
304296,
},
["Widerlicher Schleim"] = {
304297,
},
["Stab zeigen"] = {
304299,
},
["Teleport in den Tempel der Jadeschlange"] = {
304304,
},
["Plattenstiefel des unheimlichen Kämpfers"] = {
304307,
306086,
306087,
},
["Plattenstulpen des unheimlichen Kämpfers"] = {
304308,
306084,
306085,
},
["Teleport aus dem Tempel der Jadeschlange"] = {
304309,
},
["[DNT] Entrance Teleport"] = {
304310,
},
["Zeitlos"] = {
304311,
},
["Plattenschienbeinschützer des unheimlichen Kämpfers"] = {
304312,
306082,
306083,
},
["[DNT] Exit Teleport"] = {
304313,
469299,
},
["Schild des unheimlichen Kämpfers"] = {
304314,
306310,
306312,
},
["Plattentaillenschutz des unheimlichen Kämpfers"] = {
304315,
306080,
306081,
},
["Plattenarmschützer des unheimlichen Kämpfers"] = {
304317,
306078,
306079,
},
["Entersäbel des unheimlichen Kämpfers"] = {
304318,
305852,
305853,
},
["Deckstampfer des unheimlichen Kämpfers"] = {
304320,
305850,
305851,
},
["Zauberklinge des unheimlichen Kämpfers"] = {
304322,
305848,
305849,
},
["Zorn des unheimlichen Kämpfers"] = {
304323,
305846,
305847,
},
["Stangenwaffe des unheimlichen Kämpfers"] = {
304324,
305844,
305845,
},
["Leerenkanal ausgerichtet"] = {
304326,
},
["Befriedendes Kreischen"] = {
304349,
},
["Polaritätsänderung"] = {
304356,
304357,
},
["Ätzende Dämpfe"] = {
304358,
304359,
304360,
},
["Sonnenerwärmter Sand"] = {
304369,
},
["Schattenschuppe"] = {
304370,
},
["Symbol des Gral"] = {
304372,
},
["Essgeschirr des Ewigen Palasts"] = {
304373,
},
["Check"] = {
304378,
},
["Schattenspaltung"] = {
304379,
304382,
304384,
304391,
342133,
342134,
},
["[DNT] Credit - Ambush Defeated"] = {
304381,
},
["~Whisper Points 0 @ Target"] = {
304383,
},
["Mechanoider Begleiter"] = {
304385,
304390,
304407,
304408,
304467,
304468,
},
["Hechtsprung"] = {
304386,
304389,
},
["Flüssigkeitsbad"] = {
304388,
},
["Flammenbad"] = {
304392,
},
["Placeholder Cutscene Announce [DNT]"] = {
304393,
},
["Verlorenes Eigentum"] = {
304394,
},
["Mechanoiden Begleiter beschwören"] = {
304395,
},
["Sharas'dal"] = {
304397,
},
["Magmaauswurf"] = {
304398,
304401,
304402,
404392,
404396,
},
["Teleport: Klingenhügel"] = {
304399,
305209,
},
["HK Cosmetics"] = {
304400,
},
["Gletschersperrfeuer"] = {
304403,
304406,
304476,
1239736,
1239743,
1239746,
1241412,
1297730,
},
["Mechanoider Löwe"] = {
304405,
},
["Prätor"] = {
304411,
},
["Ledertreter des unheimlichen Kämpfers"] = {
304412,
304413,
304414,
},
["Lederstulpen des unheimlichen Kämpfers"] = {
304415,
304416,
304417,
},
["Ledergamaschen des unheimlichen Kämpfers"] = {
304418,
304419,
304420,
},
["Ledertaillenschutz des unheimlichen Kämpfers"] = {
304421,
304422,
304423,
},
["Lederarmschützer des unheimlichen Kämpfers"] = {
304424,
304425,
304426,
},
["Kettentreter des unheimlichen Kämpfers"] = {
304427,
304428,
304429,
},
["Kettenstulpen des unheimlichen Kämpfers"] = {
304430,
304431,
304432,
},
["Kettengamaschen des unheimlichen Kämpfers"] = {
304433,
304434,
304435,
},
["Kettentaillenschutz des unheimlichen Kämpfers"] = {
304436,
304437,
304438,
},
["Kettenarmschützer des unheimlichen Kämpfers"] = {
304439,
304440,
304441,
},
["Bogen des unheimlichen Kämpfers"] = {
304442,
304443,
304444,
},
["ForceCast - CustomSpell02"] = {
304445,
},
["Forcecast - Activate Ward - CustomSpell01"] = {
304446,
},
["Hydraschlund"] = {
304451,
304453,
},
["[DNT] Enable The Haunting"] = {
304455,
},
["Zähflüssiger Auswurf"] = {
304459,
304461,
304462,
457451,
457460,
},
["Lebensanzeige"] = {
304466,
},
["Goliath"] = {
304469,
},
["Turm des Kerkermeisters"] = {
304470,
},
["Kochender Kessel"] = {
304474,
},
["Seelenmasse"] = {
304477,
304478,
},
["Blubbernde Spritzer"] = {
304479,
},
["Ping [DNT]"] = {
304480,
333076,
333166,
334020,
337358,
339441,
339537,
387537,
388495,
389022,
393613,
393614,
393755,
393920,
393921,
393922,
393923,
393924,
393925,
393926,
393927,
393928,
397743,
398598,
401206,
403277,
405184,
405185,
408825,
409851,
414529,
416875,
419971,
420357,
420583,
420978,
421078,
422802,
437089,
437106,
441241,
443137,
447108,
456301,
458848,
463683,
1223089,
1225148,
1229047,
1237812,
1238019,
1238022,
1243815,
1288035,
},
["Algalblüte"] = {
304481,
446430,
},
["Arkane Erschöpfung"] = {
304482,
},
["Tangbefestigung"] = {
304494,
304525,
304531,
304535,
},
["Obsidianermächtigung"] = {
304495,
},
["Janius' Transformation"] = {
304497,
},
["Auf Greif reiten"] = {
304498,
},
["Quiet Aura [DNT]"] = {
304499,
304742,
},
["Zappelnder Fisch"] = {
304502,
},
["Waffenständer der Zanj'ir"] = {
304504,
},
["Warnschild der Shirakess"] = {
304505,
},
["Waterwall Reaction [DNT]"] = {
304506,
},
["Froststrom"] = {
304507,
304508,
304509,
304512,
304514,
},
["Endmorast"] = {
304510,
},
["[DNT] Fake Melee"] = {
304513,
304515,
304516,
304517,
},
["Kill Credit: Third Page Found"] = {
304518,
},
["Kill Credit: Second Page Found"] = {
304519,
},
["Kill Credit: First Page Found"] = {
304520,
},
["Cleansing Light Visual 1"] = {
304521,
},
["Knüppelfratze ist nahe"] = {
304522,
},
["Knüppelfratze beschwören"] = {
304524,
305960,
312504,
},
["Obersten Kämmerer beschwören"] = {
304527,
},
["Oberster Kämmerer ist nahe"] = {
304528,
},
["[DNT] Building"] = {
304536,
},
["Seegrasspritzer"] = {
304546,
446409,
},
["Verstandsfragment"] = {
304549,
304551,
304552,
},
["Gunker Player Tester"] = {
304554,
304555,
},
["Verstandswiederherstellung"] = {
304557,
},
["Läuterndes Licht in der Nähe"] = {
304558,
},
["Verstörende Seetuchhandschuhe"] = {
304559,
},
["Wahnsinnserweckende Seetuchhandschuhe"] = {
304560,
},
["Unsägliche Seetuchhandschuhe"] = {
304561,
},
["Verstörende Seetuchbundhosen"] = {
304562,
},
["Wahnsinnserweckende Seetuchbundhosen"] = {
304563,
},
["Unsägliche Seetuchbundhosen"] = {
304564,
},
["Satinumhang des unheimlichen Kämpfers"] = {
304565,
304566,
304567,
},
["Satinstiefel des unheimlichen Kämpfers"] = {
304568,
304569,
304570,
},
["Satinfäustlinge des unheimlichen Kämpfers"] = {
304571,
304572,
304573,
},
["Satinhose des unheimlichen Kämpfers"] = {
304574,
304575,
304576,
},
["Satingürtel des unheimlichen Kämpfers"] = {
304577,
304578,
304579,
},
["Satinarmschienen des unheimlichen Kämpfers"] = {
304580,
304581,
304582,
},
["[DNT] Lightning Strike"] = {
304585,
1266685,
1266683,
1266691,
1266693,
},
["[DNT] Hangin' Out"] = {
304587,
304588,
},
["Dunkelhafenkutsche fahren"] = {
304590,
304592,
304977,
304978,
347864,
},
["[DNT] Event - Intro Scene 01"] = {
304593,
},
["[DNT] Event - Intro Scene 02"] = {
304594,
},
["[DNT] Event - Zan-Tien Scene"] = {
304595,
},
["Beute eintauschen"] = {
304596,
304597,
304598,
},
["[DNT] Event - Dokani Scene"] = {
304599,
},
["[DNT] Event - Baruk Scene"] = {
304600,
},
["[DNT] Event - Rajani Scene"] = {
304601,
},
["Fluch der Gezeiten"] = {
304603,
304604,
304605,
304606,
},
["Titanensignal"] = {
304610,
304622,
304670,
},
["Fluch der Gezeiten: Verfall"] = {
304611,
},
["Fluch der Gezeiten: Druck"] = {
304612,
},
["Dunkler Nexus"] = {
304613,
304625,
},
["Fluch der Gezeiten: Dunkles Wasser"] = {
304614,
304619,
},
["Tiefenlichtseelampe"] = {
304620,
},
["Rückstoß in die Sicherheit"] = {
304626,
},
["Disziplin der Meeresklinge"] = {
304627,
304628,
},
["Tiefenjäger"] = {
304637,
},
["Aufzug benutzen: Ebene 5"] = {
304641,
},
["Aufzugschlüssel: Ebene 10"] = {
304642,
},
["Aufzugschlüssel: Ebene 15"] = {
304643,
},
["Aufzugschlüssel: Ebene 20"] = {
304644,
},
["Glanzstachelmuschel"] = {
304660,
},
["Schlammwickel"] = {
304661,
304662,
},
["Schlammschleim"] = {
304663,
},
["Schleimrutscher"] = {
304664,
},
["Voltschuppenschild"] = {
304665,
304666,
},
["Voltschuppenodem"] = {
304667,
},
["Gezeitenschutz"] = {
304668,
},
["Erste Tagebuchseite"] = {
304669,
304674,
},
["[DNT] Ping - Rajani Guards Reset"] = {
304671,
},
["Meerestotem"] = {
304672,
},
["Seesturmtotem"] = {
304675,
},
["Tagebuchseiten aufräumen"] = {
304677,
304695,
},
["[DNT] Phase Exception - Stormspeaker"] = {
304678,
},
["Swim Down [DNT]"] = {
304679,
},
["[DNT] Event - Spawn Ra-den"] = {
304680,
},
["Swim UP [DNT]"] = {
304681,
},
["Cosmetic - Blood Channel"] = {
304682,
304683,
},
["Schnappdrachen beschwören"] = {
304685,
304687,
304688,
304689,
304690,
361078,
},
["Blood Magic Visual"] = {
304686,
},
["Zweite Tagebuchseite"] = {
304691,
},
["Schnappdrachenduftdrüse"] = {
304692,
},
["Erste und zweite Tagebuchseite"] = {
304694,
},
["Alphafinne"] = {
304696,
},
["Muschelstoß"] = {
304697,
304698,
},
["Abgrundperle"] = {
304699,
},
["Abyssisches Wissen"] = {
304700,
316286,
376183,
},
["Klingenpanzer"] = {
304701,
304703,
304705,
304706,
},
["Dritte Tagebuchseite"] = {
304702,
},
["Kill Credit: Catacombs Reached"] = {
304704,
},
["Erste, zweite und dritte Tagebuchseite"] = {
304707,
},
["[DNT] Clean Up Journal Pages"] = {
304708,
},
["Scharfe Flossen"] = {
304711,
304712,
},
["Stiche entfernen"] = {
304713,
},
["Gezeitentröpfchen"] = {
304715,
304716,
305271,
305286,
},
["Glänzendes Schillern"] = {
304717,
},
["Dimensionsgleiter"] = {
304723,
},
["Leichtfüßigkeit"] = {
304730,
},
["Rauschendes Blut"] = {
304732,
},
["Geistige Stärke"] = {
304734,
},
["Erlegungsklinge"] = {
304736,
},
["Beute hochwürgen"] = {
304737,
},
["Magische Überladung"] = {
304738,
},
["Segen des Magierjägers"] = {
304739,
305458,
305460,
310549,
},
["Pandarias Rache"] = {
304740,
},
["Verbotenes Jagdgift"] = {
304741,
},
["Random 100yd Dummy, 1 Target limit [DNT]"] = {
304743,
},
["Talk [DNT]"] = {
304744,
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
["Abschaum"] = {
304765,
},
["Junkyard Dungeon Hardmode Tester"] = {
304772,
},
["Jägerkiller auf dem Weg zur Sektion mit niederen Jägerkillergegnern"] = {
304773,
},
["See Gates of Orgrimmar Cutscene [ DNT]"] = {
304776,
305254,
305790,
314401,
},
["Kristallkatzenstatuette"] = {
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
["Geladener Biss"] = {
304793,
},
["Seesteinschmettern"] = {
304796,
},
["Verstrahlt"] = {
304798,
},
["Notfallschädeldefibrillation"] = {
304815,
304816,
317864,
317865,
472161,
},
["Blasennetz"] = {
304817,
304823,
304825,
},
["Radioaktiver Schleim"] = {
304826,
},
["Frostdreizack"] = {
304827,
},
["Spaltmaterial schleudern"] = {
304830,
304832,
304834,
},
["Kill Credit: Blackwing Descent Reached"] = {
304836,
},
["Reaktion erzwingen 2"] = {
304837,
},
["Neutronenemission"] = {
304838,
304839,
},
["Dreizackwurf"] = {
304842,
},
["Belebungsprozeduren"] = {
304844,
},
["Schlundrattensteigbügel"] = {
304845,
},
["Läuterungsprozeduren"] = {
304846,
},
["Teilnehmer der Schlacht um Nazjatar"] = {
304851,
307930,
},
["Singuläre Säuberungskunde"] = {
304852,
304853,
312544,
312545,
471497,
},
["MUTTERs Forschung"] = {
304854,
},
["RTC EXAMPLE (DNT)"] = {
304857,
},
["Talk to me, goose [DNT]"] = {
304862,
},
["Trixie schreit die Spieler an"] = {
304868,
},
["Azsharas Outro"] = {
304869,
},
["Inversion: Bluttrinker"] = {
304873,
},
["Inversion: Ertrinken"] = {
304876,
},
["Inversion: Verängstigt"] = {
304878,
},
["Inversion: Angst vor dem Tode"] = {
304881,
},
["Inversion: Bleierner Fuß"] = {
304883,
},
["Inversion: Desynchronisiert"] = {
304884,
311314,
},
["Inversion: Misstrauisch"] = {
304885,
},
["Inversion: Benebelt"] = {
304891,
},
["Inversion: Optische Täuschung"] = {
304893,
},
["Inversion: Flucht des schwachen Geistes"] = {
304894,
},
["Azsharas Glanz"] = {
304895,
},
["Inversion: Ungeschützt"] = {
304896,
},
["Inversion: Unkontrolliertes Gemurmel"] = {
304897,
},
["Unersättliche Animazelle"] = {
304898,
304899,
},
["Expedition erfolgreich"] = {
304901,
},
["Benthische Almosen"] = {
304904,
},
["Totenseelenhundegeschirr"] = {
304912,
304914,
304917,
343635,
},
["Schlundsuchergeschirr"] = {
304915,
304916,
304918,
343632,
},
["Azshara Cosmetic Phase"] = {
304926,
305462,
},
["Echos von Mardivas"] = {
304927,
},
["Letzte Atemzüge"] = {
304931,
},
["JasonTest BadAuraIteration"] = {
304932,
},
["Trümmer zerbrechen"] = {
304935,
},
["Qual erschaffen"] = {
304937,
},
["Flüstern von Azshara"] = {
304939,
},
["Finstere Festung"] = {
304942,
335944,
337878,
337879,
356825,
356826,
},
["Trinkt..."] = {
304944,
},
["Schattenzerfetzen"] = {
304946,
},
["Stürzender Schlag"] = {
304948,
304949,
356814,
358871,
},
["Honor Him Ping [ DNT]"] = {
304955,
},
["Leistet Euren Beitrag!"] = {
304959,
305601,
},
["Für Belohnung qualifiziert"] = {
304966,
},
["Ausrüstung der Gefallenen"] = {
304970,
335945,
337880,
337881,
355695,
355696,
},
["Göttlicher Glockenschlag"] = {
304971,
312952,
314594,
326011,
375576,
375609,
440337,
1248644,
1248646,
1248652,
1248655,
1248659,
},
["Ersetzen"] = {
304972,
471222,
},
["Schreie der Leere"] = {
304975,
304976,
319643,
375767,
393919,
},
["Höhlen der Zeit"] = {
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
["\"Willkommen in Revendreth\" starten"] = {
304991,
},
["Band der tiefen Verbrennungen"] = {
304992,
},
["Tiefe Verbrennungen"] = {
304993,
},
["Frosthäcksler"] = {
304996,
304997,
305119,
},
["Sturmzyklusperidot"] = {
304998,
305000,
},
["Trägt eine Vase"] = {
305001,
},
["Schatteniris"] = {
305002,
305003,
},
["Worte unbegreiflicher Herrlichkeit"] = {
305004,
},
["Unbegreifliche Herrlichkeit"] = {
305005,
},
["Schriftrolle von Elchaver"] = {
305006,
305007,
},
["Hämatomprügel"] = {
305008,
321928,
},
["Hämatom"] = {
305009,
},
["Segen der Königin"] = {
305010,
},
["Teleport: Nazjatar"] = {
305017,
305019,
1262375,
1285607,
},
["Play Exit IGC Alliance [DNT]"] = {
305018,
},
["N'Zoths Einfluss"] = {
305023,
},
["Terrorhorn der Silbernen Hand"] = {
305032,
},
["Water Channel (Cosmetic)"] = {
305033,
},
["Zürnender Frostfinger"] = {
305042,
305043,
308194,
},
["Blitzstaub"] = {
305044,
305045,
308195,
352069,
352070,
447396,
},
["Verderbnisantenne"] = {
305047,
305049,
308196,
},
["Wachsame Lichtfliege"] = {
305050,
305051,
},
["Linse von Elchaver"] = {
305052,
305053,
308193,
352072,
352099,
355698,
355699,
},
["Yel'Shirs Machthandschuh"] = {
305054,
305055,
305060,
},
["Kyrianische Vision"] = {
305056,
},
["Ruf des Pflegers"] = {
305057,
},
["Escort Area Trigger"] = {
305061,
},
["Has Data"] = {
305067,
},
["Riesigen Eber reiten"] = {
305068,
321670,
},
["Hochladen: Extrem sicherer Transporter: Mechagon"] = {
305072,
},
["[DNT] Void Beam"] = {
305076,
},
["Tradition von Kezan"] = {
305084,
313605,
},
["Neuer Lack"] = {
305086,
305088,
},
["[DNT] \"An End to the End\" - Combat Start Area Trigger"] = {
305087,
},
["Bioelektrischer Auswurf"] = {
305094,
},
["Der Sündenstein"] = {
305096,
},
["[DNT] Generic - Kyrian Channel Directed"] = {
305097,
},
["[DNT] Generic - Kyrian Channel Omni"] = {
305098,
},
["[DNT] Generic - Kyrian Beam Channel"] = {
305099,
},
["[DNT] Generic - Dark Kyrian Channel Omni"] = {
305100,
},
["Schätze von Nazjatar"] = {
305101,
},
["[DNT] Generic - Dark Kyrian Channel Directed"] = {
305102,
},
["[DNT] Generic - Dark Kyrian Beam Channel"] = {
305103,
},
["Statue von Denathrius"] = {
305104,
},
["Nach oben fliegen"] = {
305110,
},
["Synchronisierter Gedankenstabilisator"] = {
305111,
305118,
318307,
472166,
},
["Klumpen nehmen"] = {
305114,
305701,
},
["Schließt Euch mir an"] = {
305115,
305703,
},
["Werdet zu mir"] = {
305116,
305452,
317085,
},
["Benthische Verbesserung"] = {
305120,
305121,
},
["Trans-mogu-fizierer"] = {
305123,
},
["Schattenspeer"] = {
305136,
},
["Azeritgehärteter Panzer"] = {
305141,
},
["[DNT] Ping Shadow-Pan Bomb"] = {
305144,
},
["Tragbare Klarheit"] = {
305146,
},
["Munition der Shado-Pan"] = {
305149,
305150,
},
["Verstandswiederherstellungskugel"] = {
305152,
307870,
308040,
308064,
308088,
314952,
314955,
},
["Kopieren"] = {
305156,
305158,
},
["Lilalaunelauf"] = {
305157,
305173,
305175,
},
["Hochladen: Schrottgranaten"] = {
305160,
},
["Eingräber"] = {
305162,
428572,
429842,
459681,
459682,
},
["Cannon Blast (DNT)"] = {
305163,
305164,
},
["Global - Failure Message - Not In Combat [DNT]"] = {
305165,
},
["Global - Failure Message - Not Right Now [DNT]"] = {
305166,
},
["Intuitionsstab des unheimlichen Kämpfers"] = {
305168,
305170,
305171,
},
["Experimentelle Unternehmungskunde"] = {
305169,
},
["Speak with Baine Credit [DNT]"] = {
305176,
},
["Saurfang ehren"] = {
305181,
306700,
},
["N'Zoths schwarze Schlange"] = {
305182,
},
["Wahnsinn: Trugbilder"] = {
305189,
},
["[DNT] Orange Paint Filled Bladder"] = {
305193,
305304,
},
["[DNT] Green Paint Filled Bladder"] = {
305194,
305305,
},
["[DNT] Blue Paint Filled Bladder"] = {
305195,
305303,
},
["Freunderklärung überspringen"] = {
305199,
},
["[DNT] Credit - Vil'Thik War Wagon"] = {
305201,
},
["[DNT] Destroyed"] = {
305202,
305257,
309347,
347769,
403951,
},
["[DNT] Light Damage"] = {
305203,
},
["Auf Chens Drachen aufsitzen"] = {
305206,
},
["[DNT] Medium Damage"] = {
305208,
},
["[DNT] Heavy Damage"] = {
305211,
},
["Azuraufladung"] = {
305213,
},
["Rubinaufladung"] = {
305214,
},
["Viridianaufladung"] = {
305217,
},
["Amethystaufladung"] = {
305218,
},
["Kämmerer ist nahe"] = {
305223,
305224,
},
["Glocke der Demut"] = {
305228,
305357,
},
["Wyvern nach Orgrimmar"] = {
305234,
},
["[DNT] Credit: Egg Chamber"] = {
305235,
},
["Toxische Rückstände"] = {
305245,
305720,
371002,
},
["Placeholder Clientscene Announce [DNT]"] = {
305255,
},
["Schutzkuppel"] = {
305259,
},
["Autorität des Wärters"] = {
305266,
305309,
},
["[DNT] Egg Chamber Tracker"] = {
305267,
},
["[DNT] Check Egg Chambers"] = {
305268,
},
["Eingestecktes Seelengefängnis"] = {
305269,
},
["[DNT] Credit: Objective 02"] = {
305272,
},
["Phiole des verlorenen Potenzials"] = {
305273,
},
["Dunkle Ausrüstung"] = {
305274,
305276,
},
["Benthische Kills"] = {
305275,
},
["Erloschene Asche"] = {
305277,
},
["Soundtest Bag Open Sound Only"] = {
305279,
},
["Glasflügelamulett"] = {
305282,
305284,
356920,
356921,
},
["Stage 0 - Select Water"] = {
305285,
},
["Markscheffler"] = {
305287,
},
["Skelettbeschützer"] = {
305288,
305289,
308198,
},
["Gefangeneneintracht"] = {
305293,
305295,
},
["Stolz abstreifen"] = {
305294,
},
["Rückkehr zur Demut"] = {
305300,
306368,
},
["Flammenwerfer der Shado-Pan"] = {
305301,
},
["Seele sammeln"] = {
305306,
305311,
305312,
},
["Mittlergeldbeutel"] = {
305308,
331668,
331669,
331670,
331671,
},
["Bootsicherheitsteleport"] = {
305310,
},
["Speed Limit [DNT]"] = {
305317,
},
["NPE - Alliance - General Aura"] = {
305324,
},
["Nach Dreckopolis reisen"] = {
305325,
306977,
},
["Mardivas"] = {
305333,
305370,
},
["Leere erschaffen"] = {
305344,
},
["Wellenschlitzen"] = {
305348,
456302,
},
["Giftdreizack"] = {
305349,
},
["Open Sea (DNT)"] = {
305351,
327210,
},
["[DNT] Sleeping Bat"] = {
305358,
},
["Stein formen"] = {
305363,
},
["[DNT][UNUSED]PH Ping"] = {
305374,
},
["Entsetzlicher Schrei"] = {
305378,
},
["Experimentelle Destabilisierung"] = {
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
["Entfernte Panzerung"] = {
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
["Seepferdchen reiten"] = {
305400,
305402,
},
["Kann noch nicht fliegen"] = {
305407,
},
["Mekkadrills Todeseffekte"] = {
305412,
},
["Light Fog + Rain (DNT)"] = {
305416,
},
["Medium Fog + Rain (DNT)"] = {
305418,
305420,
},
["Heavy Fog + Rain (DNT)"] = {
305421,
305422,
},
["Ship Crash (DNT)"] = {
305425,
325131,
344881,
344882,
346797,
346799,
347654,
},
["Eitrigg Defeated Credit [DNT]"] = {
305426,
},
["Boss Emerge [DNT]"] = {
305430,
465367,
},
["Mogukanonenfeuer"] = {
305437,
305440,
305444,
},
["You Were Warned"] = {
305442,
305443,
},
["Knocked Down (DNT)"] = {
305445,
344889,
},
["Crashed On Island (DNT)"] = {
305446,
325133,
},
["~Creature - Set Mana to 10%"] = {
305448,
},
["Seele verfolgen"] = {
305453,
305465,
305514,
305517,
305521,
305526,
305664,
306693,
},
["Generic - Cancel Water Walk Aura"] = {
305454,
},
["Schleichende Augen"] = {
305457,
305459,
305461,
305495,
},
["Schleichendes Auge"] = {
305463,
},
["Abgestürzt"] = {
305464,
325136,
},
["Ping Chamberlain"] = {
305466,
},
["Blaues Gartenleuchten"] = {
305467,
},
["Mit Chens Drachen fliegen"] = {
305468,
},
["Titanenleuchtfeuer"] = {
305470,
},
["Stormwraith Spawn Visual [DNT]"] = {
305474,
},
["Escort - Visibility and Conversation"] = {
305477,
},
["Powerful Foe - Visibility and Conversation"] = {
305479,
},
["Schwebende Münze"] = {
305482,
},
["Ping Fire Bunnies"] = {
305486,
},
["Varlassen rekrutieren"] = {
305487,
},
["Brutstättenbesetzer"] = {
305491,
},
["Wächter aufrechterhalten: Die Furchthetzerin"] = {
305492,
305493,
},
["Etrigg / gefangenen Orc beschwören"] = {
305502,
},
["Speak with Eitrigg Credit and Defect! [DNT]"] = {
305505,
},
["Totem Destroyed (DNT)"] = {
305507,
},
["Cosmetic - Fire + Smoke Trail"] = {
305508,
403916,
468393,
},
["Necrotic Ritual (DNT)"] = {
305513,
319128,
319136,
},
["Yak befreien"] = {
305519,
},
["Riding Scout O Matic 500 (DNT)"] = {
305522,
305523,
},
["Verfolgung der Seele abbrechen"] = {
305527,
},
["Speak with Genn Credit [DNT]"] = {
305530,
},
["Switch to Seat 2, Trigger Event (DNT)"] = {
305532,
},
["Auf Sitz 1 wechseln"] = {
305533,
},
["Sturmbräufässer sammeln"] = {
305535,
306544,
},
["Kill Credit - End Personal Phase"] = {
305540,
},
["Fass einsammeln"] = {
305542,
},
["Verschwindensphase"] = {
305545,
},
["Ortskontrolle"] = {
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
["Yak beschwören - Sturmbräu"] = {
305547,
},
["Späh-o-Matik wegschicken"] = {
305548,
},
["Azsharas Effekte"] = {
305550,
},
["Balliste verteidigen"] = {
305555,
},
["Ping Vehicle (DNT)"] = {
305559,
352183,
376665,
},
["Control Location - Attacker Ping"] = {
305560,
},
["Dummy 1"] = {
305563,
},
["Dummy 2"] = {
305564,
},
["Fässer auf Yak"] = {
305565,
305581,
305582,
305583,
305593,
305594,
305595,
305767,
},
["Placeholder RTC"] = {
305566,
306388,
},
["Leerenportal starten"] = {
305569,
},
["Nekrotisches Geschoss"] = {
305573,
},
["Myskia beschwören"] = {
305574,
},
["Ritualfeld"] = {
305575,
314297,
1307919,
},
["Kugelportal wählen"] = {
305577,
},
["Leerenkugel beschwören"] = {
305579,
312603,
},
["Witwenblüte erschaffen"] = {
305580,
},
["[DNT] Training Lightblade Tracker"] = {
305585,
},
["Wanderbräufässer einsammeln"] = {
305586,
306551,
},
["[DNT] Check Training Lightblades"] = {
305587,
},
["Zapfgoldfässer einsammeln"] = {
305588,
306639,
},
["Yak beschwören - Wanderbräu"] = {
305590,
},
["Yak beschwören - Zapfgold"] = {
305591,
},
["Roboschreiter von Mechagon"] = {
305592,
},
["Zur Ungezähmten Küste reisen"] = {
305598,
},
["Schlusspunkt"] = {
305600,
},
["Torportal wählen"] = {
305605,
},
["Toooooooooooooooooor!!!"] = {
305607,
},
["Nekrotische Zerstreuung"] = {
305622,
},
["Samen levitieren"] = {
305623,
},
["Finstere Manifestation"] = {
305625,
308903,
308904,
308908,
312111,
312117,
312125,
},
["Schwarze Schwingen"] = {
305663,
404930,
},
["Admiralin Garrick wegschicken"] = {
305666,
},
["Tarragrue - Warnung A"] = {
305673,
},
["Dunkle Aegis"] = {
305675,
},
["Tarragrue - Warnung B"] = {
305677,
},
["Tarragrue - Warnung C"] = {
305678,
},
["Frostdüse"] = {
305680,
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
["Pfeil nach oben"] = {
305691,
},
["Die Sündensteintour 001"] = {
305695,
},
["Die Sündensteintour aufräumen"] = {
305696,
305704,
},
["Die Sündensteintour 002"] = {
305700,
},
["Trigger Eitrigg go stand captive [ DNT]"] = {
305702,
},
["Die Sündensteintour 003"] = {
305705,
},
["Die Sündensteintour 004"] = {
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
["Größe ändern"] = {
305716,
313269,
325345,
325346,
},
["Größenänderertreffer"] = {
305721,
305724,
305742,
},
["Obsidianexplosion"] = {
305722,
314909,
314911,
315098,
401455,
425264,
425489,
},
["[INTERNAL, DNT] Mana Plus"] = {
305725,
},
["[INTERNAL, DNT] Mana Minus"] = {
305726,
},
["Frostdüse aktivieren"] = {
305728,
},
["Flammendüse aktivieren"] = {
305733,
},
["Summon Lindie Springstock Guardian (DNT)"] = {
305750,
},
["Wurfspeer der Gerechtigkeit"] = {
305752,
},
["Wurfspeer tragen"] = {
305753,
324308,
},
["Ping Lindie (DNT)"] = {
305754,
},
["Lindie Desummon (DNT)"] = {
305756,
},
["Kein Erbarmen"] = {
305759,
},
["Auge des Kerkermeisters"] = {
305760,
336355,
347216,
348254,
348782,
348783,
351068,
},
["Wachtfackel erschaffen"] = {
305761,
},
["Loyalist Override Aura [DNT]"] = {
305763,
},
["Todesblüte erschaffen"] = {
305764,
},
["Sprungansturmeinheit"] = {
305768,
},
["Ist nahe der Brückenkante"] = {
305770,
},
["Summon Darkmaul Plains Questgivers (DNT)"] = {
305776,
305777,
305778,
305779,
},
["Test Sound Frostbolt [DNT]"] = {
305783,
},
["Rauchen"] = {
305788,
436634,
},
["Auf Yak aufsitzen"] = {
305789,
305928,
306306,
},
["Wahnsinnserweckende Sedimentlederstiefel"] = {
305795,
},
["Verstörende Sedimentlederstiefel"] = {
305796,
},
["Wahnsinnserweckende Sedimentledergamaschen"] = {
305798,
},
["Unsägliche Sedimentledergamaschen"] = {
305799,
},
["Verstörende Klippenschuppenbeinschützer"] = {
305800,
},
["Unsägliche Klippenschuppenstiefel"] = {
305801,
},
["Wahnsinnserweckende Klippenschuppenstiefel"] = {
305802,
},
["Verstörende Klippenschuppenstiefel"] = {
305803,
},
["Verstörende Sedimentledergamaschen"] = {
305804,
},
["Unsägliche Sedimentlederstiefel"] = {
305805,
},
["Wahnsinnserweckende Klippenschuppenbeinschützer"] = {
305806,
},
["Unsägliche Klippenschuppenbeinschützer"] = {
305807,
},
["Süden"] = {
305808,
305811,
},
["Norden"] = {
305809,
},
["Transport nach Süden"] = {
305812,
},
["~South Reverse Cast"] = {
305813,
},
["Boar Charge Convo (DNT)"] = {
305815,
},
["Reitet auf Yak"] = {
305819,
305927,
},
["Von Yak absteigen"] = {
305821,
305906,
305929,
306173,
},
["Nekrotischer Todeszauberschutz"] = {
305824,
305825,
305828,
305829,
305854,
306200,
},
["Cancel All Skeletal Army Spells (DNT)"] = {
305830,
},
["Echelon's Watchful Gaze [DNT]"] = {
305831,
},
["[DNT] Solar Beam"] = {
305834,
305878,
315386,
},
["Unsägliche Osmenitgürtung"] = {
305838,
},
["Wahnsinnserweckende Osmenitgürtung"] = {
305839,
},
["Verstörende Osmenitgürtung"] = {
305840,
},
["Unsägliche Osmenitbeinschützer"] = {
305841,
},
["Wahnsinnserweckende Osmenitbeinschützer"] = {
305842,
},
["Verstörende Osmenitbeinschützer"] = {
305843,
},
["Sturmstahlvernichter des unheimlichen Kämpfers"] = {
305858,
305859,
305860,
},
["Diskombobulator des unheimlichen Kämpfers"] = {
305861,
305862,
305863,
},
["[DNT] Floating Journal"] = {
305865,
},
["Wabenhieb"] = {
305867,
},
["[DNT] Solar Rays"] = {
305868,
},
["[DNT] Empowered"] = {
305869,
1240049,
1240050,
},
["Statue Visual"] = {
305871,
316415,
},
["Eingeweideflüssigkeit"] = {
305872,
305875,
305892,
},
["[DNT] Ping Mirror Controller"] = {
305874,
},
["Ortskontrolle - Langsames Entfernen"] = {
305876,
},
["Honigverklebter Pelz"] = {
305877,
},
["[DNT] In Trigger"] = {
305879,
},
["[DNT] Lens Tracker"] = {
305883,
},
["[DNT] Objective Credit"] = {
305884,
306180,
306201,
307356,
307544,
307958,
308039,
308301,
312844,
312999,
313022,
313029,
313156,
313225,
313243,
313466,
313520,
313540,
314015,
314034,
314072,
314094,
314192,
315456,
315461,
315464,
315625,
315665,
315728,
316946,
317318,
317371,
317470,
317520,
317560,
317689,
321158,
},
["Arkanes Schloss"] = {
305885,
370678,
1293530,
},
["Reunion (DNT)"] = {
305893,
326678,
},
["~Reverse Cast Ride Seat 7~"] = {
305895,
},
["[DNT] Credit - Statue Pushed"] = {
305896,
306903,
},
["Drog beschwören"] = {
305899,
},
["Gräber sind in der Nähe"] = {
305903,
},
["Fäden ziehen"] = {
305904,
},
["Echelonstampfen"] = {
305914,
},
["[DNT] Buried"] = {
305923,
305965,
305967,
305986,
315349,
},
["Sündenstein"] = {
305924,
},
["Zauber umkehren: Reitaura"] = {
305925,
},
["[DNT] Summon Amathet Healer"] = {
305931,
},
["[DNT] Summon Amathet Melee"] = {
305932,
},
["[DNT] Summon Amathet Paladin"] = {
305933,
},
["Thermodynamische Vertuschung"] = {
305935,
},
["Zauberszepter des unheimlichen Kämpfers"] = {
305936,
305937,
305938,
},
["[DNT] Death Effect"] = {
305939,
},
["Hervorragende zahnradgetriebene Schutzbrille"] = {
305940,
},
["Überragende zahnradgetriebene Schutzbrille"] = {
305941,
},
["A-N0M-AL-3 zahnradgetriebene Schutzbrille"] = {
305942,
},
["Hervorragende synthetische Augengläser"] = {
305943,
},
["Überragende synthetische Augengläser"] = {
305944,
},
["Synthetische A-N0M-AL-3 Augengläser"] = {
305945,
},
["Hervorragende orthogonale Optik"] = {
305946,
},
["Überragende orthogonale Optik"] = {
305947,
},
["A-N0M-AL-3 orthogonale Optik"] = {
305948,
},
["Hervorragende bionische Zweistärkenbrille"] = {
305949,
},
["Überragende bionische Zweistärkenbrille"] = {
305950,
},
["Bionische A-N0M-AL-3 Zweistärkenbrille"] = {
305951,
},
["Geätztes Gefäß des unheimlichen Kämpfers"] = {
305952,
305953,
305954,
},
["Ping Chen to Ride Yak"] = {
305955,
},
["Ping Li Li to Ride Yak"] = {
305956,
},
["Beschworenen Begleitern sagen, sie sollen aufsitzen"] = {
305957,
},
["Rendel beschwören"] = {
305962,
318642,
},
["Gebräu zerschmettern"] = {
305964,
306599,
},
["Flugverbotszone!"] = {
305969,
},
["Flugerlaubnis"] = {
305970,
},
["Spiegelbild des Lauschziels"] = {
305972,
305998,
305999,
},
["Schande! Schande! Schande!"] = {
305973,
},
["Vignette Triggered Conversation"] = {
305976,
305984,
305985,
306003,
306073,
},
["Gräber sind in der Nähe - Aufräumen"] = {
305979,
},
["Unvergleichlicher Leviathanaugenring"] = {
305980,
},
["Erweckter Leviathanaugenring"] = {
305981,
},
["Entfesselter Leviathanaugenring"] = {
305982,
},
["Ping Dredgers"] = {
305983,
},
["Zurechtweisung der Anklägerin"] = {
305987,
305988,
},
["Ping Dredgers 02"] = {
305989,
},
["Eavesdrop Target Visual"] = {
305990,
},
["Obst werfen"] = {
305991,
356403,
367111,
367175,
},
["Unvergleichlicher Alchemistenstein"] = {
305992,
},
["Erweckter Alchemistenstein"] = {
305993,
},
["Entfesselter Alchemistenstein"] = {
305994,
},
["Belauschen"] = {
306000,
1227171,
1227199,
},
["Trap Visuals"] = {
306002,
},
["Ping: Honored Fearstalkers"] = {
306006,
},
["[DNT] Ping Gems"] = {
306024,
},
["[DNT] Activated"] = {
306025,
},
["Seelenband"] = {
306026,
},
["[DNT] Gem Visual"] = {
306027,
},
["Honig spucken"] = {
306028,
},
["Sündenstein vorlesen"] = {
306069,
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
["Gefallene Diener: Inquisitor Gnshal"] = {
306075,
},
["Gefallene Diener: Rexxar"] = {
306076,
},
["Ausstehende Schulden"] = {
306077,
},
["NPC Hide (DNT)"] = {
306088,
306122,
},
["NPC Cancel Hide (DNT)"] = {
306089,
306123,
306155,
},
["Material der Zerstörung"] = {
306091,
},
["Vita rufen"] = {
306092,
},
["Torment Visuals"] = {
306093,
},
["[DNT] Launch Quest"] = {
306094,
442338,
442351,
442354,
443365,
443367,
443368,
469570,
469571,
470001,
470002,
470003,
1228253,
1228255,
1228256,
1228257,
1228258,
1228259,
1228385,
1228387,
1228388,
1228389,
1228390,
1228391,
1228392,
1228393,
1228394,
1228395,
1228396,
1228397,
1228398,
1228399,
1228400,
1228401,
1228402,
1228403,
1228404,
1228405,
1228406,
1228407,
1228408,
1228409,
1228410,
1228411,
1228412,
1228413,
1228414,
1228415,
1228416,
1228417,
1228418,
1228419,
1228420,
1228421,
1228422,
1228423,
1228424,
1228425,
1228426,
1228427,
1228428,
1229085,
1229086,
1229087,
1229088,
1229089,
1229090,
1229091,
1229092,
1229093,
1229094,
1229095,
1229096,
1229097,
1229098,
1229099,
1229100,
1229101,
1229102,
1229103,
1229104,
1229105,
1229106,
1229107,
1229108,
1229109,
1229110,
1229111,
1229112,
1229113,
1229250,
1229251,
1229252,
1229253,
1229254,
1229257,
1229273,
1229277,
1229349,
1229351,
1229356,
1229357,
1229358,
1229359,
1229360,
1229361,
1235856,
1242651,
1242652,
1242653,
1242655,
1242656,
1242657,
1242658,
1242659,
1242660,
1242661,
1242663,
1252969,
1252970,
1252971,
1252972,
1301556,
1301557,
1301558,
1310048,
1310049,
1310050,
1310057,
1310063,
1310066,
1310067,
1310068,
1310069,
1318528,
1318530,
1318531,
1318533,
1318534,
1326877,
},
["Receive Necrotic Gems (DNT)"] = {
306096,
},
["Cleansing Light Visual 2"] = {
306098,
},
["Cleansing Light Visual 3"] = {
306099,
},
["Zephyr State (DNT)"] = {
306102,
},
["Unausweichliche Anziehung"] = {
306106,
},
["Ride Austin Huxworth (DNT)"] = {
306112,
},
["Riding Austin Huxworth (DNT)"] = {
306113,
},
["Cancel Austin Huxworth Vehicle (DNT)"] = {
306116,
},
["Ansteckende Mutation"] = {
306121,
306775,
},
["Leichenlaufeffekt"] = {
306124,
},
["Aspiranteneskorte"] = {
306130,
},
["Panzeranzug X-52"] = {
306131,
307174,
313293,
313300,
313421,
313633,
313728,
},
["Kill Credit: Mogu Armies Surveyed"] = {
306134,
},
["Summon Meredy Huntswell (DNT)"] = {
306143,
},
["[DNT] Hauling"] = {
306144,
},
["Summon Austin Huxworth (DNT)"] = {
306145,
},
["[DNT] Check Gems"] = {
306147,
},
["[DNT] Scout Assignment"] = {
306148,
},
["Wyvern nach Klingenhügel"] = {
306151,
},
["Test D aktivieren"] = {
306157,
},
["Denathrius treffen"] = {
306159,
315617,
},
["Wiederbelebendes Licht"] = {
306161,
},
["Wiederbelebungsstrahl"] = {
306162,
},
["Ghoul Attack (DNT)"] = {
306166,
},
["Remove Weapons (DNT)"] = {
306167,
},
["Leere anziehen"] = {
306168,
1281379,
},
["Leere rufen"] = {
306169,
429553,
},
["Rückkehr zum Tor"] = {
306170,
306182,
306185,
},
["Magni beschwören"] = {
306171,
306172,
},
["Gespräch anzeigen"] = {
306174,
306607,
},
["Ich habe einen Reiter"] = {
306178,
},
["[DNT] Crystal Tracker"] = {
306179,
},
["Belastungsaura"] = {
306181,
},
["Entfesselte Leere"] = {
306184,
426458,
426461,
426463,
426466,
447019,
1231933,
1231934,
},
["Träger des verlorenen Verstands"] = {
306186,
},
["[DNT] Credit - Power Crystal"] = {
306189,
},
["Schmerzerfülltes Heulen"] = {
306199,
},
["Tretminenexplosion"] = {
306209,
313667,
390578,
},
["Fluch der Stolzerfüllten"] = {
306210,
306213,
307352,
},
["Bonustruhenteleportation"] = {
306212,
306215,
306221,
306239,
},
["Reisen"] = {
306217,
349367,
349426,
},
["Rückkehr ins Leben"] = {
306218,
306232,
306237,
306244,
341279,
},
["Wahnsinn: Kritisches Versagen"] = {
306220,
},
["Kritisches Versagen"] = {
306222,
},
["Übergang in die Schattenlande"] = {
306223,
306233,
306238,
306245,
341278,
},
["Wrathion Intro Conversation"] = {
306227,
},
["[DNT] Ping Prisoner"] = {
306235,
316382,
316933,
},
["Wahnsinn: Versengte Füße"] = {
306241,
},
["In der Nähe von Inquisitor Sorin"] = {
306252,
},
["In der Nähe von Inquisitor Petre"] = {
306253,
},
["In der Nähe von Inquisitorin Otilia"] = {
306254,
},
["Versengte Füße"] = {
306255,
306275,
313963,
315385,
},
["Kämmerer stürmt in die Kathedrale"] = {
306262,
},
["[DNT] Barking"] = {
306264,
306265,
},
["Oberster Kämmerer fliegt schnell"] = {
306267,
},
["[DNT] Prisoner Tracker"] = {
306270,
},
["[DNT] Spawn Boss"] = {
306271,
306558,
336120,
336130,
336131,
345707,
345708,
346457,
},
["Control Location - Boss Spawn"] = {
306274,
},
["[DNT] Kill Credit: Anima Collector 2"] = {
306276,
},
["Pollenschütteln"] = {
306277,
306278,
},
["Instabilitätskontakt"] = {
306279,
},
["Haftendes Netz"] = {
306280,
},
["Lightning Bolt (DNT)"] = {
306285,
},
["~Teleport to Accuser Flying in Cathedral"] = {
306286,
},
["Verbotenes Ritual"] = {
306290,
440306,
440324,
440326,
440606,
440679,
440680,
440754,
440913,
440914,
442238,
442239,
442253,
454778,
1282570,
1291717,
1291719,
1291720,
1291776,
1291866,
1291902,
1291903,
1292868,
1292871,
},
["[DNT] Kill Credit: Anima Collector 3"] = {
306291,
},
["[DNT] Kill Credit: Anima Collector 1"] = {
306292,
347626,
},
["Verbotenes Mana"] = {
306293,
306295,
306296,
306301,
310611,
312367,
315305,
315306,
},
["Evakuierung aufräumen"] = {
306297,
},
["Phasenverschiebung abbrechen"] = {
306302,
},
["Ritual der Anklägerin"] = {
306303,
},
["Ravenous Soul Creature Cosmetics"] = {
306307,
},
["Soul Flay Invisiblity Cosmetic"] = {
306309,
312233,
},
["Animateriekugel"] = {
306316,
306318,
320582,
},
["Ping: Huntmaster Banefist"] = {
306320,
},
["Falltürgift"] = {
306321,
},
["Die Anklägerin begleiten"] = {
306329,
306330,
},
["Accuser Trap Visuals [DNT]"] = {
306335,
},
["See Sylvanas RTC Cutscene [ DNT]"] = {
306343,
},
["Summon Area Trigger"] = {
306345,
307889,
308696,
308697,
308698,
308699,
308700,
308701,
340777,
375272,
},
["Animaextraktion"] = {
306346,
321250,
321254,
},
["Knockback Hint (DNT)"] = {
306357,
377541,
},
["Leerruf"] = {
306365,
1221391,
1221395,
1221396,
1239412,
1239413,
1239415,
1244497,
1244498,
1244500,
},
["Abbrechen: Die Anklägerin begleiten"] = {
306367,
},
["Hirnloses Animat beschwören"] = {
306369,
},
["Wahnsinn: Kurzsichtig"] = {
306370,
},
["Animaterieinfusion"] = {
306373,
306416,
306490,
306492,
},
["Kurzsichtig"] = {
306375,
309895,
309896,
309897,
309898,
},
["Anklägerin abgeliefert"] = {
306376,
},
["Anima extrahieren"] = {
306378,
323368,
323973,
323978,
323980,
328806,
328813,
328825,
328979,
},
["Cancel: Accuser Trap Visuals"] = {
306379,
},
["Animaterie - Ende"] = {
306382,
},
["Ambient Pedestal Ping"] = {
306385,
},
["Verschlungene Magie"] = {
306386,
306387,
},
["Generic - Eject All Player Passengers"] = {
306390,
},
["Wütendes Animat beschwören"] = {
306401,
},
["OLD AURA [DNT]"] = {
306411,
},
["Wahnsinn: Desynchronisiert"] = {
306413,
},
["Razor Hill Army Client Scene Aura"] = {
306414,
},
["Benannt und beschämt"] = {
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
["Bound (DNT)"] = {
306417,
319104,
319171,
},
["Geöffnet"] = {
306420,
},
["Frostwolfknurrer"] = {
306421,
},
["Desorientiertes Animat beschwören"] = {
306422,
306518,
306561,
},
["Karawanenhyäne"] = {
306423,
},
["[DNT] Start Conversation"] = {
306425,
331128,
331135,
331137,
331139,
332190,
347358,
362031,
363071,
369321,
372698,
374901,
382642,
391879,
398263,
401995,
407109,
408409,
420595,
422647,
422825,
431071,
431072,
431073,
431074,
431355,
432435,
433120,
433866,
433924,
434468,
434775,
439176,
446076,
448538,
448540,
450350,
450368,
470496,
473082,
1214527,
1223025,
1223102,
1226580,
1226699,
1226713,
1226716,
1226726,
1226826,
1227647,
1234268,
1235296,
1235759,
1237367,
1237657,
1238934,
1239246,
1239253,
1240139,
1242451,
1244545,
1245753,
1245754,
1248846,
1258487,
1285710,
1285761,
1285771,
1285782,
1285789,
1285796,
1285814,
1285831,
1285832,
1285841,
1285843,
1285848,
1291489,
1294013,
1295005,
1316380,
1317522,
1317523,
1317524,
1317525,
1317526,
1317527,
1317529,
1317530,
1317531,
1317532,
1317533,
1317534,
1317535,
1317536,
1317537,
1317538,
1317539,
1317571,
1317573,
1317575,
1317576,
1317577,
},
["Astrale Süßigkeit"] = {
306426,
},
["Animaterie - neuer Name"] = {
306437,
},
["Geleiten der Verlorenen"] = {
306439,
306460,
306461,
306462,
},
["Meet with Sylvanas Credit [DNT]"] = {
306444,
},
["Bienenstockwurf"] = {
306445,
},
["Umbralpanzer"] = {
306447,
306448,
},
["Mitglied des Bastionspakts"] = {
306451,
},
["BIIIEEENEN!"] = {
306459,
306463,
306467,
309571,
},
["Verfiddelndes Elixier"] = {
306464,
306468,
306472,
},
["Träger des gesegneten Schlaghammers"] = {
306469,
},
["Warteschlange"] = {
306470,
306471,
306473,
},
["Vantusrune: Furorion, der Schwarze Imperator"] = {
306475,
306498,
},
["Vantusrune: Prophet Skitra"] = {
306476,
306504,
},
["Vantusrune: Dunkle Inquisitorin Xanesh"] = {
306477,
306503,
},
["Vantusrune: Schwarmbewusstsein"] = {
306478,
306502,
},
["Vantusrune: Vexiona"] = {
306479,
306499,
},
["Vantusrune: Ma'ut"] = {
306480,
306505,
},
["Vantusrune: Ny'alotha, die Erwachte Stadt"] = {
306481,
306482,
306483,
306506,
},
["Vantusrune: Shad'har der Unersättliche"] = {
306484,
306501,
},
["Vantusrune: Drest'agath"] = {
306485,
306500,
},
["Gefahrenzone: Ritualobelisk"] = {
306493,
},
["Ritualobelisken beschwören"] = {
306495,
},
["Open Void Portal Cosmetics"] = {
306510,
},
["Klebriger Schlag"] = {
306511,
306512,
306514,
},
["Trostloses Heulen"] = {
306523,
},
["Köstliches Getränk"] = {
306525,
},
["Ruf des Alphas"] = {
306527,
},
["Mobi befreien"] = {
306528,
},
["Wahnsinn: Von Schatten verfolgt"] = {
306531,
},
["Von Schatten verfolgt"] = {
306532,
306545,
310173,
},
["Spektraler Spurt"] = {
306533,
306536,
306538,
},
["Schattenhafter Blitz"] = {
306534,
306537,
},
["~Force Current Target to Ride Me"] = {
306535,
},
["Klebrige Füße"] = {
306539,
},
["Mobi anpingen"] = {
306540,
306549,
306554,
},
["Doug Test - Enter Jailers Tower At Level X"] = {
306543,
},
["[DNT] Web Spinning"] = {
306547,
},
["Schäumende Raserei"] = {
306548,
},
["[DNT] Spider Tracker"] = {
306557,
},
["Speak with Lenara Credit [DNT]"] = {
306560,
},
["Kyrianischer Segen"] = {
306563,
306565,
346311,
351992,
},
["Maldraxxische Vergeltung"] = {
306571,
306572,
},
["Geschenk des Ardenwalds"] = {
306573,
306574,
},
["Dankbarkeit des Venthyr"] = {
306575,
306577,
},
["Yak beschwören abbrechen"] = {
306580,
},
["Leerenportalstrahl"] = {
306582,
},
["Bleierner Fuß"] = {
306583,
},
["Das letzte Schwert"] = {
306590,
},
["Blutiges Säckchen"] = {
306591,
},
["Säckchen mit Gaben der Natur"] = {
306592,
},
["Geldbeutel des Venthyr"] = {
306593,
},
["Seelenopfer"] = {
306594,
342027,
},
["Seelenlöschung"] = {
306595,
309696,
},
["Eingestimmt"] = {
306596,
459158,
459924,
},
["Instabile Leere"] = {
306597,
306603,
306605,
306626,
306628,
306634,
306641,
316012,
316084,
316085,
316248,
1215163,
},
["[DNT] Remove Attunement"] = {
306598,
},
["Stiefel von Bellaton"] = {
306604,
},
["Mischbaren Schlamm tragen"] = {
306606,
},
["Ausweidungshaken"] = {
306609,
306610,
306611,
},
["Wurzeln des Traumbaums"] = {
306615,
306623,
},
["Ring des Chaos"] = {
306617,
306618,
306646,
},
["[DNT] Dark Sermon Cover"] = {
306619,
},
["[DNT] Dark Sermon 01"] = {
306620,
},
["[DNT] Dark Sermon 02"] = {
306621,
},
["[DNT] Dark Sermon 03"] = {
306622,
},
["[DNT] Talk to Aspirants: Neutral Response"] = {
306624,
},
["Bußgürtel von Denathrius"] = {
306625,
},
["Verpesteten Schlamm tragen"] = {
306630,
},
["Schild der Gelassenheit"] = {
306633,
},
["Pfählende Wut"] = {
306635,
},
["Viskoses Öl tragen"] = {
306636,
},
["Instabiler Leerenstoß"] = {
306637,
},
["Muskelspiel"] = {
306638,
306668,
466525,
},
["Mischbecken"] = {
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
["Rasender Hechtsprung"] = {
306642,
306644,
},
["Leerenlache"] = {
306643,
1235206,
},
["Verpesteten Schlamm werfen"] = {
306648,
},
["Kauernder Panther"] = {
306652,
306672,
},
["Mischbaren Schlamm werfen"] = {
306657,
},
["Viskoses Öl werfen"] = {
306659,
},
["Seelenemanation"] = {
306660,
306662,
306670,
319811,
319812,
319813,
324109,
348131,
358189,
358190,
358191,
358192,
},
["Leerenkugelinteraktion"] = {
306663,
},
["Spiegelbildversion Eures zukünftigen Ichs"] = {
306675,
},
["Spiegelbildversion Eures vergangenen Ichs"] = {
306676,
},
["Spiegelbildversion von Euch"] = {
306677,
306686,
306698,
306699,
307565,
},
["Schattenboxen"] = {
306680,
},
["[DNT] Positive Ping"] = {
306681,
387749,
},
["[DNT] Neutral Ping"] = {
306683,
},
["Gefallene Diener: Vez'okk der Lichtlose"] = {
306685,
},
["[UNUSED]Crush!"] = {
306689,
},
["Lebendiges Miasma"] = {
306692,
},
["Tal der Reinheit"] = {
306701,
307065,
307066,
307081,
307609,
307740,
},
["Mischbarer Schlamm"] = {
306713,
},
["Verpesteter Schlamm"] = {
306719,
},
["[DNT] Digging Assignment"] = {
306720,
},
["[DNT] Guard Assignment"] = {
306721,
},
["Viskoses Öl"] = {
306722,
},
["[DNT] Armory Assignment"] = {
306723,
},
["[DNT] Medic Assignment"] = {
306724,
},
["Ebenhorn geheilt"] = {
306725,
},
["Abbruch - Ebenhorn geheilt"] = {
306727,
},
["Vitaermächtigt"] = {
306732,
},
["Brennender Kataklysmus"] = {
306735,
306751,
306948,
306949,
306956,
},
["Schlickatem"] = {
306736,
},
["[DNT] Smash Door"] = {
306743,
},
["Spinnenritt"] = {
306745,
},
["Dezimiert"] = {
306746,
309860,
365423,
},
["Spinnenabstieg"] = {
306747,
313121,
},
["Randleuchten"] = {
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
["Hammer erschaffen"] = {
306762,
313138,
},
["Schmiedeatem"] = {
306770,
},
["Gewaltige Sense"] = {
306772,
},
["Verrottende Verderbnis"] = {
306776,
323171,
339262,
383599,
383602,
383603,
383766,
383768,
},
["Aus Flammen"] = {
306778,
},
["Temporary Teleport: Cathedral Interior [DNT]"] = {
306784,
},
["Temporary Teleport: Accuser's Chamber [DNT]"] = {
306790,
},
["Unerwartete Ergebnisse"] = {
306791,
},
["Temporary Teleport: Cathedral Exterior [DNT]"] = {
306792,
},
["Kampfbeginn"] = {
306793,
},
["Verderbnis anstacheln"] = {
306796,
306855,
308090,
},
["Ekelhafter Verzehr"] = {
306802,
},
["Z.A.P.S."] = {
306808,
},
["[DNT] Anima Collector Defender Aura"] = {
306809,
},
["Skelettkessel"] = {
306810,
},
["Phiole tragen"] = {
306812,
},
["Jared's Script Test Spell"] = {
306815,
},
["[UNUSED]Zapper Disintegration"] = {
306816,
},
["Neutralisierender Schlag"] = {
306819,
},
["Gespräch mit der Anklägerin"] = {
306826,
},
["Elysischer Erlass"] = {
306830,
307046,
312941,
327839,
339893,
339894,
394985,
440341,
},
["Schwarmwurf"] = {
306831,
306838,
},
["Abbrechen: Gespräch mit der Anklägerin"] = {
306832,
},
["Kampfereignisbeginn"] = {
306835,
},
["Rücksichtslose Aggression"] = {
306844,
},
["[DNT] Pacify - Silence"] = {
306846,
},
["Concentrated Flame Cooldown (DNT)"] = {
306848,
},
["Battle of the Spires - Spawn Boss"] = {
306859,
},
["Knisternden Pirscher rufen"] = {
306865,
},
["Leerenjäger rufen"] = {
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
["Kapazitätsstoß"] = {
306870,
},
["Geschenk der Leere"] = {
306878,
306981,
306983,
306996,
307715,
307723,
310833,
1272847,
},
["Slug Jump"] = {
306879,
},
["Beschwörungsritual aufrechterhalten"] = {
306880,
},
["Animasammler"] = {
306882,
324034,
327012,
332864,
336816,
},
["[DNT] Anima Collector"] = {
306885,
},
["Orgrimmar Army Client Scene Aura"] = {
306887,
},
["Wahnsinn: Nicht hinsehen"] = {
306888,
306889,
},
["Nicht hinsehen"] = {
306890,
},
["Geblendet"] = {
306891,
321192,
364863,
401905,
403202,
1271299,
},
["[DNT][UNUSED] Area Trigger"] = {
306897,
},
["An Abyssal Opportunity - Quest Aura (DNT)"] = {
306906,
},
["[DNT] Condition Aura"] = {
306918,
324696,
324697,
},
["Totenseelenschatten"] = {
306919,
},
["[DNT] 8.2 Hotfix Fixing pacing mission tracking quest not being flagged in 8.1.5 Bug WOW8-107336"] = {
306925,
},
["Umbralatem"] = {
306928,
312528,
455838,
},
["Schäumender Atem"] = {
306929,
312529,
},
["Entropischer Atem"] = {
306930,
312530,
},
["Giftiger Panzer"] = {
306931,
306932,
},
["Entropischer Panzer"] = {
306933,
306934,
},
["Override Energy Bar Color (Umbral)"] = {
306943,
},
["Override Energy Bar Color (Bubbling)"] = {
306944,
},
["Override Energy Bar Color (Entropic)"] = {
306945,
},
["Phase B End"] = {
306947,
},
["Wahnsinn: Dunkler Wahn"] = {
306954,
306955,
306960,
319653,
},
["Kürzlich verderbt"] = {
306968,
},
["Geschenk der Leere (Spielercharakter-Fahrzeugprotokoll)"] = {
306970,
},
["Eruption des Wahnsinns"] = {
306971,
306973,
306978,
316197,
417691,
417706,
},
["Geschenk der Leere (Spielercharakter-Fahrzeugprotokoll aufrechterhalten)"] = {
306980,
},
["Eruption der Manie"] = {
306984,
306985,
306986,
307564,
316224,
},
["Adaptive Membran"] = {
306988,
306990,
307052,
316847,
316848,
},
["Schall und Rauch"] = {
306995,
307051,
},
["Energieaufladephase B"] = {
306998,
},
["Kritischer Blick"] = {
307001,
352172,
},
["Infiltration"] = {
307002,
360496,
360498,
360516,
360601,
360602,
360678,
360680,
360759,
361528,
363172,
365157,
365158,
},
["Anbetung aufrechterhalten"] = {
307004,
},
["Innenbegrenzung der Arena"] = {
307005,
},
["Wahnsinnsanstachelung"] = {
307008,
307010,
307011,
307012,
},
["Todeswargstatue"] = {
307009,
},
["Brennender Wahnsinn"] = {
307013,
307056,
307085,
307086,
309733,
},
["Pyroklastischer Fluss"] = {
307017,
},
["[DNT] Player Count Aura"] = {
307021,
307022,
307025,
370147,
370149,
370154,
410803,
410804,
410805,
414228,
414230,
414234,
415517,
415518,
415519,
415543,
415544,
415545,
},
["Drachenverwandlung"] = {
307024,
405237,
},
["Ashjra'kamas verstärken"] = {
307026,
},
["[DNT] Controller Periodic"] = {
307027,
410891,
415531,
415535,
432302,
},
["Dunkler Durchgang"] = {
307029,
307043,
307057,
},
["Lavapfützen"] = {
307031,
307053,
},
["Canyon Army Client Scene Aura"] = {
307032,
},
["Fanatischen Kultisten beschwören"] = {
307034,
},
["Canyon Army Client Scene Aura Cancel"] = {
307036,
},
["Finstere Kultisten beschwören"] = {
307038,
},
["Verzauberten Kultisten beschwören"] = {
307039,
},
["Kultisten mit eisernem Willen beschwören"] = {
307040,
},
["Adaptives Antigen"] = {
307042,
},
["Alptraumantikörper"] = {
307044,
},
["GGO - Test Beam Channel"] = {
307054,
},
["Regenerative Masse"] = {
307058,
},
["Myzelgeschwür"] = {
307059,
307060,
307061,
307062,
417725,
417731,
},
["Zystenbildung"] = {
307063,
307064,
307826,
313118,
313119,
},
["GGO - Test - Spatial Rift"] = {
307067,
},
["GGO - Test - Spatial Rift - Cast"] = {
307068,
},
["Steinpirscher beschwören"] = {
307069,
},
["Synthese"] = {
307071,
307079,
307080,
311018,
317423,
},
["GGO - Test - Void Blink"] = {
307072,
},
["Macht des Auserwählten"] = {
307075,
307116,
307141,
316009,
316745,
},
["Schwimmer"] = {
307078,
},
["Ewiger Kessel"] = {
307087,
307150,
307151,
307153,
307154,
307157,
},
["9.0 Professions - REUSE"] = {
307088,
307090,
307091,
},
["Okzipitalexplosion"] = {
307089,
307092,
315878,
315891,
},
["Trank der Spektralbeweglichkeit"] = {
307093,
307159,
},
["Trank der verhärteten Schatten"] = {
307094,
307160,
},
["Trank der Spektralintelligenz"] = {
307096,
307162,
},
["Trank der Spektralausdauer"] = {
307097,
307163,
},
["Trank der Spektralstärke"] = {
307098,
307164,
},
["Steinpirscher erwecken"] = {
307099,
307226,
},
["Spirituelles Gegengift"] = {
307100,
307165,
},
["Spektralfläschchen der Macht"] = {
307101,
307185,
},
["Spektralfläschchen der Ausdauer"] = {
307103,
307187,
},
["Beutel des Alchemisten"] = {
307105,
},
["9.0 Alchemy - Modified Crafting Reagent 02"] = {
307106,
},
["9.0 Alchemy - Modified Crafting Reagent 03"] = {
307107,
},
["9.0 Alchemy - Modified Crafting Reagent 04"] = {
307108,
},
["Kontrollierter Steinpirscher"] = {
307113,
},
["Schattenkernöl"] = {
307118,
320798,
321382,
},
["Einbalsamieröl"] = {
307119,
321389,
321393,
321442,
321444,
},
["Gemahlene Todesblüte"] = {
307120,
},
["Gemahlene Wachtfackel"] = {
307121,
},
["Gemahlene Witwenblüte"] = {
307122,
},
["Gemahlene Markwurzel"] = {
307123,
},
["Gemahlener Ruhmesstieg"] = {
307124,
},
["Gemahlener Nachtschatten"] = {
307125,
},
["Überwuchertes Tentakel"] = {
307130,
307131,
307178,
307228,
307259,
313130,
313131,
313418,
313419,
313564,
313618,
313619,
317344,
317348,
317356,
317484,
},
["N'Zoths Geheimnisse lernen"] = {
307132,
315104,
},
["N'Zoths Schmiedekunstgeheimnisse"] = {
307133,
},
["N'Zoths Ingenieurskunstgeheimnisse"] = {
307134,
},
["N'Zoths Alchemiegeheimnisse"] = {
307135,
},
["N'Zoths Juwelierskunstgeheimnisse"] = {
307136,
},
["N'Zoths Lederverarbeitungsgeheimnisse"] = {
307137,
},
["N'Zoths Schneidereigeheimnisse"] = {
307138,
},
["General Draven Trigger 001"] = {
307139,
},
["Schattenschreckbarren"] = {
307142,
307611,
},
["Schattenstein"] = {
307143,
},
["Stein zu Erz"] = {
307144,
},
["Transmutation (9.0): 04"] = {
307145,
},
["Transmutation (9.0): 05"] = {
307146,
},
["Transmutation (9.0): 06"] = {
307147,
},
["Transmutation (9.0): 07"] = {
307148,
},
["Transmutation (9.0): 08"] = {
307149,
},
["Ewiges Fläschchen"] = {
307166,
},
["Mentaler Käfig"] = {
307169,
},
["Leerenfokus"] = {
307172,
307175,
307176,
307219,
307220,
307221,
},
["Adretter Hut"] = {
307179,
},
["Furchterregendes Tentakel"] = {
307180,
},
["[DNT] Automaton Caravan"] = {
307182,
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
["Spiritueller Alchemiestein"] = {
307200,
},
["Ka'zirs Schwarmbewusstseinskontrolle"] = {
307201,
315889,
},
["Auslöser für Versagen des Schwarmbewusstseins"] = {
307204,
},
["Zwielichtdezimierer"] = {
307206,
307212,
307218,
307250,
310225,
310237,
310238,
315762,
},
["Ausschwärmen der Bosse verhindern fehlgeschlagen"] = {
307210,
},
["Tek'ris' Schwarmbewusstseinskontrolle"] = {
307213,
315884,
},
["Stack Bosses Failure Prevention Dummy"] = {
307215,
},
["Psionische Resonanz"] = {
307217,
},
["General Draven Trigger 002"] = {
307229,
},
["General Draven Trigger 003"] = {
307230,
},
["Widerhallende Leere"] = {
307232,
307236,
317014,
317020,
317022,
317029,
318280,
318485,
318486,
1225878,
1225879,
1225880,
1225883,
1225886,
1225887,
1225889,
},
["Leerenecho"] = {
307233,
1239409,
1242996,
1243024,
1243026,
1245975,
},
["Tödliches Schattenantlitz"] = {
307238,
316559,
},
["Verabschiedung beendet"] = {
307239,
},
["Deserteur von Nazjatar"] = {
307241,
},
["Nazjatar Deserter - Shard Tracker"] = {
307242,
},
["Nazjatar Deserter"] = {
307243,
},
["World State Tracker"] = {
307244,
309017,
},
["Ätherfässchen"] = {
307252,
},
["Entzug geistiger Gesundheit"] = {
307255,
},
["Dschungelhopser des Forschers"] = {
307256,
449833,
},
["Wahnsinn: Blutrünstig"] = {
307257,
311344,
},
["Angst im Dunkeln"] = {
307261,
430823,
1266682,
},
["Dünenstreifer des Forschers"] = {
307263,
},
["Rikki"] = {
307264,
},
["Schrecklicher Blutsturz"] = {
307270,
307290,
307293,
307299,
307306,
316866,
},
["Angekettete gequälte Seele"] = {
307272,
},
["Zuckendes Auge"] = {
307273,
},
["Augenstrunk"] = {
307276,
307301,
},
["[DNT] Encroaching Shadows (Recently Targeted)"] = {
307280,
},
["Minenbot 5000 kontrollieren"] = {
307286,
},
["Reverse Cast Dummy Spell (Current Target)"] = {
307288,
},
["Verbindung herstellen"] = {
307294,
},
["Stonehead Pickup + Throw Outside (Reverse Cast)"] = {
307295,
},
["Stonehead Pickup + Throw Outside"] = {
307296,
},
["Calia sichtbar"] = {
307298,
},
["Auge rausziehen abgeschlossen"] = {
307300,
},
["Waldläuferereignis"] = {
307302,
},
["Kapazitätsblitz"] = {
307303,
310121,
},
["Permanent Feign Death [DNT]"] = {
307309,
},
["Netzwerk durchqueren"] = {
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
["Fallen"] = {
307313,
324199,
350544,
351341,
351345,
357080,
358299,
400153,
400455,
412452,
1284473,
},
["~Stonehead Pickup (Reverse Cast)"] = {
307321,
},
["Stonehead Pickup + Throw Inside (Reverse Cast)"] = {
307322,
307341,
},
["Stonehead Pickup + Throw Inside"] = {
307323,
307346,
},
["Stonehead Pickup + Hold (Reverse Cast)"] = {
307324,
},
["Stonehead Pickup + Hold"] = {
307325,
},
["Animabetrieben"] = {
307326,
},
["Anima auswerfen"] = {
307327,
307329,
308003,
324248,
324249,
},
["[DNT] Shadowy Dome State"] = {
307336,
},
["Seelenband: Nadjia Nebelklinge"] = {
307337,
345653,
},
["Alles ist verbunden"] = {
307340,
312810,
},
["[DNT] Mending Amber"] = {
307342,
},
["Schattenhafte Rückstände"] = {
307343,
},
["Lasst mich frei (draußen)"] = {
307347,
307348,
343293,
},
["Gespräch: Gegendarstellung des Vorarbeiters"] = {
307353,
307360,
},
["Wahnsinnserweckender Ton"] = {
307354,
},
["[DNT] Credit - Mending Amber"] = {
307355,
},
["Cancel Conversation: Welcome"] = {
307362,
},
["Nadjia Nebelklinge ist nahe"] = {
307363,
},
["Nadjia Nebelklinge beschwören"] = {
307364,
360338,
},
["Ping Messengers"] = {
307366,
},
["Lesser Aqir Dummy"] = {
307369,
},
["Gebrochene Entschlossenheit"] = {
307371,
},
["Vergrößerungstotem"] = {
307378,
},
["Cosmetic - ChannelCastOmni Breakable (Anima Orb)"] = {
307379,
},
["Käferduoabsorption"] = {
307380,
},
["Trank des ermächtigten Exorzismus"] = {
307381,
307494,
},
["Trank des Phantomfeuers"] = {
307382,
307495,
},
["Trank des göttlichen Erwachens"] = {
307383,
307496,
},
["Trank der tödlichen Fixierung"] = {
307384,
307497,
},
["[DNT] Hive Tracker"] = {
307385,
},
["Verurteilungsbrief fälschen"] = {
307386,
},
["[DNT] Spawn Queen"] = {
307387,
},
["Lasst mich frei (drinnen)"] = {
307394,
},
["Boshafter Angriff"] = {
307396,
310298,
310311,
310315,
311267,
311268,
311269,
},
["9.0 Hearthstone Test"] = {
307397,
},
["Signal bricht ab!"] = {
307398,
},
["Schattenwunden"] = {
307399,
310455,
314905,
314906,
315882,
},
["[DNT] TEMP: Elevator Skip - UP"] = {
307404,
},
["[DNT] TEMP: Elevator Skip - DOWN"] = {
307406,
},
["Gefühlsausstoß"] = {
307407,
307409,
},
["[DNT] Small Emotion Spawn"] = {
307412,
},
["[DNT] Big Emotion Spawn"] = {
307413,
},
["LUIS TEST - Enchant"] = {
307414,
},
["Enchant Visual - Test - LIA"] = {
307418,
},
["Flug mit Draka"] = {
307422,
332742,
},
["Trank der zeitweiligen Klarsicht"] = {
307423,
},
["Tonhammer zusammensetzen"] = {
307426,
},
["[DNT] Kill Credit: Bell 01"] = {
307428,
},
["[DNT] Kill Credit: Bell 02"] = {
307429,
},
["[DNT] Kill Credit: Bell 03"] = {
307430,
},
["Fleshbeast Spawn In"] = {
307431,
},
["Meerah beschwören"] = {
307437,
},
["Meerah ist in der Nähe"] = {
307439,
},
["Strahlender Funke"] = {
307443,
307747,
312950,
314450,
376103,
376105,
440336,
},
["Illusionäre Projektion"] = {
307445,
307725,
307861,
313349,
},
["Reaktion"] = {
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
["Fähigkeitsausruf: Einäscherung 01"] = {
307450,
},
["Fähigkeitsausruf: Einäscherung 02"] = {
307451,
},
["Die entfesselte Leere"] = {
307453,
307491,
307492,
},
["Verwundbarkeit durch 'Strahlender Funke'"] = {
307454,
376104,
},
["Fähigkeitsausruf: Brennender Kataklysmus 01"] = {
307455,
},
["Fähigkeitsausruf: Brennender Kataklysmus 02"] = {
307456,
},
["Fähigkeitsausruf: Ende von Phase B"] = {
307457,
},
["Fähigkeitsausruf: Start von Phase B"] = {
307458,
},
["Carriage Ride Conversation"] = {
307459,
},
["Tötet Spielercharakter 01"] = {
307460,
},
["Marke verschlingen"] = {
307461,
},
["Tötet Spielercharakter 02"] = {
307462,
},
["Tötet Spielercharakter"] = {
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
["Kill Credit: Mark of the Amalgamated"] = {
307466,
},
["[DNT] Dark Beer Bubbles"] = {
307468,
},
["Zermalmen und Zersetzen, Deckungszauber"] = {
307469,
},
["Erfolgsdialog"] = {
307475,
},
["Gräberfahrzeug halten"] = {
307477,
},
["Gräber halten"] = {
307479,
307926,
},
["Gräber werfen"] = {
307480,
},
["Wurfknopf"] = {
307481,
},
["[DNT] Decal + Spawn"] = {
307484,
},
["Klare Glocke"] = {
307486,
},
["Living Chow Aura"] = {
307487,
},
["Living Chow Periodic Speed Gain"] = {
307489,
},
["Theotars Gefolge"] = {
307508,
309026,
},
["Sanity Lost [DNT]"] = {
307509,
},
["Lichtempfindlich"] = {
307511,
324682,
},
["In Dunkelheit gehüllt"] = {
307512,
382507,
},
["Vom Licht überwältigt"] = {
307513,
},
["Optimal genutzte Materialien"] = {
307515,
},
["Entsorgungsexpertise"] = {
307517,
},
["Visionsjäger"] = {
307518,
312562,
312583,
312585,
472265,
472266,
472267,
},
["Klare Sicht"] = {
307519,
312628,
312629,
351793,
472238,
472246,
472248,
},
["Visionskartografie"] = {
307520,
},
["Visionsreorganisation"] = {
307525,
},
["Kugelbetriebsanleitung"] = {
307527,
470990,
},
["[DNT] Self Periodic Stun"] = {
307534,
319744,
},
["Animakanalisierung"] = {
307535,
},
["[DNT] Noodle Cart"] = {
307536,
},
["[DNT] Broken Cart"] = {
307538,
},
["Conversation Blocker: Dark Start [DNT]"] = {
307539,
344777,
376628,
},
["Conversation Blocker: Dark End [DNT]"] = {
307541,
},
["Conversation Blocker: Light Start [DNT]"] = {
307542,
},
["Conversation Blocker: Light End [DNT]"] = {
307543,
},
["Beschwören: Verschlingerfresser"] = {
307548,
},
["Beschwören: Gräberbedrohungen [Venthyr]"] = {
307549,
},
["Remove All Sanity Aura Stacks [DNT]"] = {
307550,
},
["Vision auswählen"] = {
307551,
},
["Status: 75% Sanity [DNT]"] = {
307554,
},
["Status: 50% Sanity [DNT]"] = {
307555,
},
["Status: 25% Sanity [DNT]"] = {
307556,
},
["Status: 0% Sanity [DNT]"] = {
307557,
},
["Fleisch von N'Zoth"] = {
307558,
},
["Präsenz von N'Zoth"] = {
307562,
307563,
},
["Nächste Gegner angreifen"] = {
307568,
},
["Verschlossene Tür öffnen"] = {
307570,
},
["Permanentes Totstellen (Auf dem Boden sitzen, Animationskit)"] = {
307573,
},
["Beschwören: Schlammbeckenvandale"] = {
307578,
337460,
},
["Bossabsorptionsgabe"] = {
307579,
},
["Dismiss Pronk [DNT]"] = {
307580,
},
["[DNT] Generic - Kyrian Beam"] = {
307584,
},
["[DNT] Reverse Missile"] = {
307585,
342685,
356396,
1266046,
1266047,
},
["Verschlungener Abgrund"] = {
307586,
307839,
309853,
310028,
310117,
315291,
},
["[DNT] Energize Taplist: Minus Mob"] = {
307590,
},
["Gaben des Hains"] = {
307595,
},
["Überwucherter Garten"] = {
307597,
},
["Sonnengefluteter Hain"] = {
307598,
307602,
},
["Skarabäenschwarm rufen"] = {
307599,
},
["[DNT] Ping Dredger"] = {
307600,
},
["Flugschwarm rufen - Gruppe 1"] = {
307601,
},
["Fangen - Halten"] = {
307604,
},
["Verfinsterndes Blätterdach"] = {
307605,
307612,
},
["Fangen - Warten"] = {
307606,
},
["Inside Carapace (P2-P3)"] = {
307607,
},
["Fangen - Suchen"] = {
307614,
},
["Inside Carapace (P4)"] = {
307617,
},
["Reittiergeschwindigkeitsmod: Legendäres Flugreittier"] = {
307619,
},
["Reittiergeschwindigkeitsmod: Episches Flugreittier"] = {
307620,
},
["Reittiergeschwindigkeitsmod: Normales Flugreittier"] = {
307621,
},
["Reittiergeschwindigkeitsmod: Episches Bodenreittier"] = {
307622,
},
["Reittiergeschwindigkeitsmod: Standardbodenreittier"] = {
307623,
},
["[DNT] Ping Dredgers Objective Complete"] = {
307624,
307924,
},
["Fanatischer Aufstieg"] = {
307625,
307729,
310826,
},
["Venthyreskorte beschwören"] = {
307626,
307627,
},
["Fangen - Werfen"] = {
307628,
},
["Faeeskorte beschwören"] = {
307629,
307630,
},
["Nekrolordeskorte beschwören"] = {
307633,
307634,
},
["Beschleunigte Evolution"] = {
307635,
307636,
307637,
308227,
},
["Das Herz der Dunkelheit"] = {
307639,
307645,
},
["Quest - Self Stun (2 sec, Hidden)"] = {
307640,
},
["Fangen - Einschlag"] = {
307643,
},
["Weisheit und Wut"] = {
307647,
307652,
},
["Elethiumfassung"] = {
307648,
},
["9.0 Blacksmithing - Crafted Reagent 03"] = {
307649,
},
["9.0 Blacksmithing - Crafted Reagent 04"] = {
307650,
},
["Krillvanas"] = {
307654,
},
["Stranduin"] = {
307655,
},
["Umarmung der Weisheit"] = {
307660,
},
["Gabenreicher Baum"] = {
307661,
307662,
},
["Zeremonielle Brustplatte"] = {
307663,
},
["Zeremonielle Sabatons"] = {
307664,
},
["Zeremonielle Stulpen"] = {
307665,
},
["Zeremonieller Helm"] = {
307666,
},
["Zeremonielle Beinschützer"] = {
307667,
},
["Zeremonielle Schulterstücke"] = {
307668,
},
["Zeremonieller Taillenschutz"] = {
307669,
},
["Zeremonielle Armschützer"] = {
307670,
},
["Zeremonieller Schild"] = {
307671,
},
["Zeremonielle Axt"] = {
307672,
},
["Zeremonieller Streitkolben"] = {
307674,
},
["Zeremonielles Rapier"] = {
307675,
},
["Zeremonieller Schnitter"] = {
307676,
},
["Zeremonieller Zertrümmerer"] = {
307677,
},
["Zeremonielles Claymore"] = {
307678,
},
["Zeremonielle Klinge"] = {
307679,
},
["Zeremonieller Fetzer"] = {
307680,
},
["Zeremonieller Speer"] = {
307681,
},
["Zeremonielle Kriegsgleve"] = {
307682,
},
["[DNT] Inactive"] = {
307693,
},
["Schattenschreckarmschützer"] = {
307705,
332006,
332041,
338976,
},
["Schattenschrecktaillenschutz"] = {
307706,
332007,
332042,
338975,
},
["Schattenschreckschulterstücke"] = {
307707,
332008,
332043,
338974,
},
["Schattenschreckbeinschützer"] = {
307708,
332009,
332044,
338972,
},
["Schattenschreckhelm"] = {
307709,
332010,
332045,
338971,
},
["Schattenschreckstulpen"] = {
307710,
332011,
332046,
338970,
},
["Schattenschrecksabatons"] = {
307711,
332012,
332047,
338969,
},
["Schattenschreckbrustplatte"] = {
307712,
332013,
332048,
338968,
},
["Illusion des Propheten"] = {
307713,
307714,
307788,
},
["Poröser Wetzstein"] = {
307717,
},
["Verdunkelter Wetzstein"] = {
307718,
},
["Poröser Gewichtsstein"] = {
307719,
},
["Verdunkelter Gewichtsstein"] = {
307720,
},
["Laestritdietrich"] = {
307721,
346245,
},
["Schlachtzugsassistenz"] = {
307726,
},
["Pilzomant"] = {
307727,
343009,
},
["[DNT] Summon Amber-Mender"] = {
307728,
},
["Gezeitenbarriere"] = {
307731,
307748,
397108,
},
["Start Conversation [DNT]"] = {
307734,
374187,
374240,
374279,
375003,
375290,
375780,
376407,
376689,
382943,
398579,
399991,
403004,
418797,
419394,
419439,
419550,
422406,
433479,
433480,
436083,
439080,
439140,
439145,
453353,
453851,
454217,
},
["Force Cast: Max Sanity Lost Auras [DNT]"] = {
307735,
},
["Max Sanity Lost Auras [DNT]"] = {
307736,
},
["Winde der Bastion"] = {
307738,
},
["[DNT] Summon Warrior"] = {
307739,
},
["Befehligung des Hains"] = {
307741,
},
["Bernheilung"] = {
307742,
},
["Teleport Behind Target [DNT]"] = {
307745,
390557,
396357,
},
["Nadjia Nebelklinge"] = {
307749,
307755,
},
["[DNT] Transition to Top Temple"] = {
307750,
307751,
307752,
307754,
},
["Netzwerkwartung"] = {
307753,
},
["Auf Tank fixieren"] = {
307756,
},
["Pilzwurzelstrahl"] = {
307757,
},
["Kill Credit: Black Obelisk"] = {
307758,
},
["[DNT] Force Cast: Ping Location"] = {
307762,
},
["Sengende Läuterung"] = {
307763,
},
["Erinnerungen zeigen"] = {
307764,
},
["[DNT] Ping Cosmetic Spawns"] = {
307766,
},
["Publikumscheinwerfer"] = {
307767,
307782,
},
["Saffy pingen"] = {
307768,
},
["Bühnenscheinwerfer"] = {
307770,
},
["Stygische Vernichtung"] = {
307773,
308044,
347224,
},
["[DNT] Purity Area Trigger"] = {
307774,
},
["~Play RTC: Fairy Theft"] = {
307777,
307778,
},
["[DNT] Ping All Cosmetic Spawns"] = {
307779,
},
["Schlaft jetzt"] = {
307780,
307781,
},
["Wiederverwertbarer Kadaver"] = {
307787,
307789,
327021,
},
["Name Override: Mad Duke's Parlor"] = {
307791,
},
["~Achievements Intro"] = {
307792,
},
["Verteidiger pingen"] = {
307794,
},
["Nach lebenden Spielercharakteren suchen"] = {
307796,
320187,
337075,
},
["Archonfragment"] = {
307797,
307804,
307824,
307830,
308015,
},
["Geist entzogen"] = {
307800,
},
["~Archon Fragment Drag Dust"] = {
307801,
},
["Immune Silence/Pacify/No Actions [DNT]"] = {
307813,
},
["Verdunkelnde Sphäre"] = {
307814,
},
["Cancel Chamber Conversations"] = {
307815,
},
["Archonfragment - Beisteuern"] = {
307816,
307825,
},
["Benebelt"] = {
307817,
329086,
},
["Verblüfft"] = {
307819,
},
["Maw Cosmetic Aura"] = {
307823,
},
["Archonfragment - Sprung"] = {
307827,
},
["Ermächtigte Leerenverderbnis"] = {
307828,
},
["Archonfragment - Explosion"] = {
307829,
345647,
},
["Diener von N'Zoth"] = {
307832,
308996,
313172,
316577,
316587,
},
["Tanzen untersagt"] = {
307833,
},
["EotJ: Add Points (100)"] = {
307834,
},
["EotJ: Add Points (200)"] = {
307836,
},
["EotJ: Add Points (300)"] = {
307838,
},
["Outside Carapace (P1)"] = {
307857,
},
["Ping Greeters"] = {
307862,
320736,
320738,
345185,
},
["Verstandsbeben"] = {
307864,
},
["Speer der Bastion"] = {
307865,
307871,
307954,
307961,
307963,
312957,
324497,
324499,
324500,
440331,
},
["Vorübergehende Hilfe"] = {
307886,
},
["Kill Credit: Spirit Drinker"] = {
307888,
},
["[DNT] Ping Pandaren"] = {
307891,
312436,
},
["Hearthstone - Ethereal - TEST"] = {
307896,
},
["Hammer benutzt"] = {
307898,
},
["Cosmetic Phase"] = {
307899,
326167,
},
["Summon Tubbins [DNT]"] = {
307901,
309011,
309034,
324584,
},
["Gubbins und Tubbins"] = {
307902,
309009,
309033,
},
["Kill Credit: Threat Objective"] = {
307903,
},
["Erdrückende Ketten"] = {
307909,
},
["Mine-Bot 5000 Self Destruct 02 - Explosion Visual [DNT]"] = {
307910,
},
["Warnhorn"] = {
307912,
},
["Throw Frond [DNT]"] = {
307913,
344771,
404508,
},
["Dunkle Bande"] = {
307914,
},
["Kill Credit: Arrived at Dying Tree"] = {
307915,
},
["~Play RTC: Dying Tree Arrival"] = {
307916,
307917,
},
["Wahrlich wohlriechende Wedel tragen"] = {
307920,
},
["Cancel Hivemind Area Triggers"] = {
307925,
},
["Visektus - Nach Gegnern suchen"] = {
307928,
},
["~Archon Fragment - Spawn Enemies"] = {
307929,
},
["Verzauberter Ewigwyrm"] = {
307932,
},
["Statischer Gräber"] = {
307933,
},
["Kill Credit: Fronds"] = {
307935,
},
["Zerfledderte Psyche"] = {
307937,
307950,
307952,
307955,
308063,
308065,
308066,
309680,
313276,
418238,
418240,
418241,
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
["Umbraleruption"] = {
307943,
307944,
307945,
308157,
446404,
1215842,
1269668,
1269677,
1269679,
1272130,
},
["Periodic Send Event"] = {
307946,
},
["Grabschotter tragen"] = {
307947,
},
["Throw Gravel [DNT]"] = {
307948,
344772,
},
["Wolf tragen"] = {
307949,
},
["Tümpel des Wahns"] = {
307957,
},
["Zusammengeflickten Fessler beschwören"] = {
307960,
},
["Verbindung wiederhergestellt"] = {
307965,
324869,
},
["Nullifikationsschlag"] = {
307966,
307968,
},
["[DNT] Credit - Object Broken"] = {
307973,
},
["Throw Shroom [DNT]"] = {
307975,
344774,
},
["Scharfen Sengpilz tragen"] = {
307976,
},
["Stahlvernähten Schrecken beschwören"] = {
307979,
},
["Throw Root [DNT]"] = {
307980,
344773,
},
["Luminöse Lichtwurz tragen"] = {
307981,
},
["Throw Thorn [DNT]"] = {
307982,
344775,
},
["Dubioses Dickicht tragen"] = {
307983,
},
["Abschied"] = {
308001,
333678,
346532,
},
["Anima wiederherstellen"] = {
308004,
308019,
},
["Ensemble: Schlachtrüstung der Ehre"] = {
308006,
},
["Ensemble: Nebel der Furcht"] = {
308007,
},
["Ensemble: Die Elemente"] = {
308008,
},
["Ensemble: Rüstung der Schattenkunst"] = {
308009,
},
["Ensemble: Gewänder des Gläubigen"] = {
308010,
},
["Ensemble: Esse der Lichtschmiede"] = {
308011,
},
["Ensemble: Ornat des Magisters"] = {
308012,
},
["Ensemble: Rüstung des Bestienjägers"] = {
308013,
},
["Ensemble: Herz der Wildnis"] = {
308014,
},
["Animaanomalie"] = {
308016,
308041,
},
["[DNT] Encased"] = {
308017,
},
["Aufgebrochener Panzer"] = {
308018,
308028,
},
["Erbeutete Dokumente"] = {
308022,
},
["Resonanzdetektor"] = {
308023,
},
["Aura aufheben"] = {
308024,
},
["Schäumender Ausbruch"] = {
308025,
308149,
314735,
314736,
315885,
315886,
315888,
},
["[DNT] Klaxxi Mind Meld"] = {
308031,
},
["[DNT] Klaxxi Mind Meld Sonic Missile"] = {
308032,
},
["[DNT] Klaxxi Mind Meld Periodic"] = {
308033,
},
["~Archon Fragment - Glow Missile"] = {
308034,
},
["Vitaessenz"] = {
308035,
},
["Knochen rekonstituieren"] = {
308037,
308057,
},
["Cosmetic - Beer Beam Channel (Dredger Formation)"] = {
308045,
},
["Corl beschwören"] = {
308047,
308048,
},
["Teekanne tragen"] = {
308049,
311008,
},
["Corl besänftigen"] = {
308050,
},
["Maldraxxus - Build an Abom - Tracking Progress Aura"] = {
308051,
},
["Bottus"] = {
308052,
308053,
308054,
},
["Aqirbefall"] = {
308056,
308058,
},
["Meisteranrufung"] = {
308060,
},
["Spear of Bastion Visual"] = {
308062,
358785,
358789,
},
["Animawyrmling"] = {
308067,
},
["Schlag des Meisters"] = {
308068,
308084,
},
["Hanrax Hug'oth beschwören"] = {
308069,
308070,
},
["Sporen verstreuen"] = {
308071,
},
["Grabeshieb"] = {
308073,
},
["Quieks der Schelm"] = {
308078,
},
["Schatten anreichern"] = {
308080,
309785,
},
["Verkleidung anwenden"] = {
308081,
},
["Abbrechen: Gubbins und Tubbins"] = {
308085,
},
["Cancel All Tea Auras"] = {
308086,
},
["Glücksyak Yun"] = {
308087,
},
["Schwarzer Obelisk"] = {
308091,
},
["Wellenereignis"] = {
308092,
},
["Krachendes Inferno"] = {
308095,
308096,
308097,
308098,
},
["Weisheitsball"] = {
308109,
},
["Bottus trinkt!"] = {
308113,
},
["Schlamm trinken"] = {
308114,
308117,
1219492,
1219497,
},
["In Gräberbecken"] = {
308115,
},
["Kyrianerseele"] = {
308116,
},
["Schädel auf dem Kopf"] = {
308119,
},
["Weisheitsball kicken"] = {
308120,
},
["Retter beschwören - Geisterwolf"] = {
308121,
308122,
},
["Kapsel zerren"] = {
308125,
},
["Pilze vernichten"] = {
308126,
},
["Retter beschwören - Faun"] = {
308127,
308128,
},
["Kapsel tragen"] = {
308129,
309758,
309764,
309765,
310199,
316426,
324782,
327928,
352988,
353381,
},
["Verstärkten Knorpel hinzufügen"] = {
308133,
308344,
},
["Schmerzhemmenden Stahlfaden hinzufügen"] = {
308134,
308345,
},
["Runenbeschriebenen Knochen hinzufügen"] = {
308135,
308347,
},
["Retrospektrumbeschwörung"] = {
308144,
308145,
},
["Lichtfesseln"] = {
308165,
},
["Entropische Ansammlung"] = {
308167,
308169,
308173,
308177,
},
["Maskenverkäuferquest abgeschlossen"] = {
308180,
},
["Verderbte Seuche"] = {
308181,
308265,
},
["Meditate Cosmetic"] = {
308191,
},
["Verlorener Pyrostein"] = {
308197,
},
["Schemenhafte Lumpen"] = {
308202,
},
["15. Geburtstag von WoW"] = {
308212,
},
["Ender Visual"] = {
308213,
},
["Ereignis"] = {
308214,
442739,
1230108,
},
["Rote Jubiläumsballons"] = {
308217,
},
["Blaue Jubiläumsballons"] = {
308218,
},
["Gespitzte Nadel"] = {
308219,
},
["Die Rettung beginnt"] = {
308220,
},
["Reinforced Gristle - Visual"] = {
308223,
},
["Trigger Remove Reinforced Gristle"] = {
308224,
},
["Trigger Remove Numbingsteel Sutures"] = {
308225,
},
["Trigger Remove Runescribed Bone"] = {
308226,
},
["Numbingsteel Sutures - Visual"] = {
308230,
},
["Runescribed Bone - Visual"] = {
308231,
},
["Verstärkten Knorpel werfen"] = {
308232,
},
["Schmerzhemmenden Stahlfaden werfen"] = {
308233,
},
["Runenbeschriebenen Knochen werfen"] = {
308234,
},
["Erinnerungen ansehen..."] = {
308235,
},
["Umhang des Pakts"] = {
308237,
308238,
},
["Die Vergangenheit erleben"] = {
308239,
308243,
320547,
345527,
},
["Leerer Kapselwagen"] = {
308240,
},
["TOOOOOOOOOOOOOR"] = {
308241,
},
["Teleport: Elysische Feste"] = {
308242,
},
["Rebels on the Road - Quest Accept"] = {
308246,
},
["Kampfwidder der Sturmlanzen"] = {
308250,
},
["Tarragrue beschwören"] = {
308251,
308252,
},
["Selbstkorrektur"] = {
308253,
},
["Maldraxxus - Event - Hanarx - Comment Aura"] = {
308257,
},
["Gefüllter Kapselwagen"] = {
308261,
},
["Messana beschwören"] = {
308263,
308264,
},
["Seuchenausbruch"] = {
308266,
308271,
308275,
308305,
1315048,
1315049,
1315050,
},
["Bolzen zerstören"] = {
308267,
},
["Ve'naris Schleier"] = {
308270,
345014,
345015,
350923,
},
["Uralte Runenklinge"] = {
308272,
308273,
},
["Uraltes Runenmesser"] = {
308274,
308276,
336552,
},
["Wuchersporen"] = {
308277,
325094,
},
["Verdunkelter Himmel"] = {
308278,
308286,
308287,
308288,
355560,
458416,
458417,
458418,
458419,
1234044,
1234047,
1234049,
1234050,
1234051,
1234052,
1236294,
1244354,
},
["Monstrositätenhaut hinzufügen"] = {
308281,
308331,
},
["Lebenskapsel"] = {
308282,
},
["Uralter Runenstab"] = {
308283,
308285,
},
["Käfig"] = {
308290,
},
["Wasserballwurf (andere, langsam)"] = {
308291,
},
["Conversation - Xem'altan's Discovery"] = {
308292,
},
["Trigger Collect Skin"] = {
308293,
},
["Abomination Skin - Visual"] = {
308294,
},
["[DNT] Wait 2 Seconds then Phase Shift"] = {
308297,
308298,
},
["[DNT] Knockback Trigger"] = {
308300,
334185,
334186,
},
["[DNT] Running a Muck Clean Up"] = {
308302,
},
["[DNT] Destroy Visual"] = {
308304,
},
["Dämonen beschwören"] = {
308310,
},
["Zeitprüfungsübung"] = {
308312,
308393,
},
["Stahlverstärkte Haut gewählt"] = {
308314,
},
["Feuer auflösen"] = {
308318,
},
["Monstrositätenkopf hinzufügen"] = {
308326,
308330,
},
["Furchtlose Seele gewählt"] = {
308327,
},
["Trigger Collect Head"] = {
308328,
},
["Verstärkten Knorpel auswählen"] = {
308332,
},
["Schmerzhemmenden Stahlfaden auswählen"] = {
308333,
},
["Runenbeschriebenen Knochen auswählen"] = {
308334,
},
["Ionisierter Atem"] = {
308335,
308336,
},
["~Restoring - Cover Spell"] = {
308338,
},
["Wasserball fangen"] = {
308343,
},
["Essenzschmiede"] = {
308348,
308362,
308364,
308379,
308382,
308383,
308384,
},
["Ätherrute"] = {
308350,
308999,
},
["Aufgeladener Schlag"] = {
308352,
313930,
},
["Event - Abom"] = {
308353,
},
["Wachstumsschub"] = {
308358,
319366,
347526,
347527,
350692,
408303,
},
["Aufschlag"] = {
308365,
308370,
},
["Peinigende Qual"] = {
308366,
},
["Aqir Drone Spawn Visuals"] = {
308367,
},
["Ratten beschwören"] = {
308368,
308371,
308376,
},
["Daisy"] = {
308369,
311796,
},
["Netzwerk verlassen"] = {
308372,
343937,
},
["Anomale Regeneration"] = {
308373,
308456,
},
["Flight Conversation"] = {
308374,
},
["Leerendurchsetztes Sekret"] = {
308377,
310670,
310964,
310968,
317989,
317990,
},
["Nethernetz"] = {
308385,
308592,
},
["Fesseln sprengen"] = {
308386,
308387,
},
["Animaausbruch"] = {
308388,
319457,
337210,
339450,
346377,
},
["Remove a Stack of Maldraxxus - Build an Abom - Tracking Progress"] = {
308389,
},
["Faden festziehen hinzufügen"] = {
308391,
308572,
},
["Nähte festziehen abgeschlossen"] = {
308392,
},
["~Pulling Stitches Beam"] = {
308394,
},
["Erinnerung kompilieren..."] = {
308396,
},
["Toffeemarinierte Rippchen"] = {
308397,
},
["LUIS TEST - Enchant - Base Visual"] = {
308398,
},
["Stachelflossensoufflé mit Pommes"] = {
308400,
},
["Entropischer Sprung"] = {
308401,
308406,
308408,
},
["Überraschend genießbares Festmahl"] = {
308402,
308458,
},
["Festmahl des unersättlichen Hedonismus"] = {
308403,
308462,
},
["Grätenfischeintopf mit Zimt"] = {
308404,
},
["Schattenhafter Kronenbraten in Aspik"] = {
308405,
},
["Gebäck mit Kaviar"] = {
308410,
},
["Kandierte Stachelmakrelenküchlein"] = {
308411,
},
["Fleischige Apfeltaschen"] = {
308412,
},
["Schillernde Ravioli mit Apfelmus"] = {
308413,
},
["Sauerfleischsmoothie"] = {
308414,
},
["Bananenpudding mit Rind"] = {
308415,
},
["Spektralknödel"] = {
308416,
},
["Seraphenflügel"] = {
308417,
},
["Braisierte Keule"] = {
308419,
},
["Gebratener Grätenfisch"] = {
308420,
},
["Süße Silberkiemenwürste"] = {
308425,
},
["Steak à la Mode"] = {
308426,
},
["Leerenbesudelte Klingen"] = {
308432,
308438,
},
["Zu den Stielen reisen"] = {
308436,
},
["Zum Ring reisen"] = {
308437,
},
["[DNT] Credit: Objective 15"] = {
308441,
},
["Teleport To Target Unit[DNT]"] = {
308447,
},
["Rissstoß"] = {
308448,
308449,
308481,
308484,
308497,
308508,
},
["Wiederherstellungsprotokoll"] = {
308451,
308453,
308485,
393430,
393561,
},
["Härten"] = {
308452,
308468,
1268828,
},
["Die Arme wählen"] = {
308461,
},
["Trigger Collect Arm"] = {
308464,
},
["Entropische Explosion"] = {
308470,
},
["Brennofenglut"] = {
308471,
308483,
},
["Zerstreuen..."] = {
308472,
},
["Monstrositätenarme hinzufügen"] = {
308473,
308477,
},
["Kräftigende Flammen"] = {
308478,
},
["Permanentes Totstellen (betäubt, nicht aufspürbar, immun, WADead01)"] = {
308479,
},
["Permanentes Totstellen (betäubt, nicht aufspürbar, immun, WADead02)"] = {
308480,
},
["Permanentes Totstellen (betäubt, nicht aufspürbar, immun, WADead03)"] = {
308482,
},
["Resonierender Pfeil"] = {
308491,
308495,
308498,
312947,
314559,
},
["Sentry In Range [DNT]"] = {
308492,
},
["Instabile Schatten"] = {
308499,
308502,
308527,
422732,
},
["Verstärkter Schuss"] = {
308500,
},
["Reverse Cast: Missile Shot [DNT]"] = {
308501,
},
["Versteckte Schadensabsorption"] = {
308503,
},
["Angefiedert"] = {
308528,
},
["Kill Credit: Fragment Collected"] = {
308551,
319846,
319847,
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
["Kürschnerei der Schattenlande"] = {
308570,
},
["Trigger Remove Pull the Stitches Tight"] = {
308573,
},
["Kultistensiegel"] = {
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
["Illusion: Stechende Sande"] = {
308594,
308595,
},
["[DNT] Generic - Void Beam Channel"] = {
308597,
415115,
},
["Slab (DNT)"] = {
308600,
},
["Quallenstrahl"] = {
308601,
308602,
},
["The Anathema's Fate Kill Credit"] = {
308603,
},
["Brummerjagd"] = {
308604,
},
["Game - Active - Cancel"] = {
308615,
},
["Game - Active"] = {
308616,
},
["Teleport zur Nekropole"] = {
308619,
311805,
315789,
345893,
},
["Timewalking Vendor Controller"] = {
308620,
},
["Teleport zum Boden"] = {
308621,
},
["Warteschlange für Zeitwanderung: Feuerlande"] = {
308623,
},
["Magnetimpulsfeld"] = {
308625,
},
["Staff Cosmetic"] = {
308626,
},
["Animaanziehung"] = {
308627,
313816,
316843,
337221,
337383,
337387,
337395,
345782,
345783,
345787,
345788,
345790,
345791,
345793,
345795,
},
["Kill Credit: Executor of N'Zoth"] = {
308628,
},
["Abomination - DPS V1"] = {
308631,
310728,
},
["Abomination - Sniff V1"] = {
308634,
310723,
},
["Abomination - Ride V1"] = {
308635,
},
["Abomination - Tank V1"] = {
308636,
310733,
},
["Chained (DNT)"] = {
308642,
308644,
308647,
324228,
324229,
358155,
},
["Aufziehraketen"] = {
308643,
402744,
},
["Säuerliches Rülpsen"] = {
308646,
},
["Magnetimpulsstrahl"] = {
308649,
},
["Stab fallenlassen"] = {
308650,
},
["Instabiler Schlick"] = {
308652,
},
["Craggle abschirmen"] = {
308654,
},
["Schwert ziehen"] = {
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
["Zerstückelung"] = {
308661,
},
["Spielzeug reparieren"] = {
308664,
},
["Animainfusion"] = {
308671,
309768,
310771,
311637,
313830,
315744,
317160,
317754,
317982,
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
346706,
346735,
},
["Wahnsinnsfetzen"] = {
308674,
308675,
308686,
308711,
308784,
308809,
},
["Magnetimpulsstrang"] = {
308678,
},
["Schuppen von Furorion"] = {
308679,
308680,
308682,
308797,
},
["Auge des Chaos beschwören"] = {
308681,
308704,
},
["Arm ziehen"] = {
308683,
308684,
334455,
334457,
},
["Kutsche fahren"] = {
308685,
},
["Magnetkondensatorkopfteil"] = {
308691,
308693,
},
["[DNT] Kill Credit: Food or Drink"] = {
308692,
},
["Teleport Outside"] = {
308695,
311199,
},
["Chromatische Verschiebung"] = {
308702,
},
["Illusion: Geisterfrost"] = {
308706,
308725,
},
["Classic Intro"] = {
308710,
},
["BC Intro"] = {
308712,
},
["Wrath Intro"] = {
308713,
},
["Seelenanker aktivieren"] = {
308714,
308740,
},
["Cata Intro"] = {
308715,
},
["Mists Intro"] = {
308718,
},
["Warlords Intro"] = {
308719,
},
["Legion Intro"] = {
308720,
},
["BfA Intro"] = {
308721,
},
["Ping Anathema - Death"] = {
308722,
},
["Ping Anathema - Relinquish"] = {
308723,
},
["Erinnerungen an die Pforte des Zorns"] = {
308724,
},
["Erinnerungen an die Worgen"] = {
308727,
},
["Erinnerungen an die Goblins"] = {
308732,
},
["Erinnerungen an den Untergang des Lichkönigs"] = {
308736,
},
["Die Drachenseele - Akt 1"] = {
308737,
},
["Die Drachenseele - Akt 2"] = {
308738,
},
["Die Drachenseele - Akt 3"] = {
308739,
},
["Die Drachenseele - Akt 4"] = {
308741,
},
["Ruhestein des Ewigen Reisenden"] = {
308742,
},
["Erinnerungen an die Belagerung von Orgrimmar"] = {
308743,
308744,
308745,
},
["Warlord Baron Visual"] = {
308746,
},
["Kalas Sabberball"] = {
308747,
},
["Erinnerungen an den Sieg über Archimonde"] = {
308749,
},
["Slobber Ball Visual"] = {
308750,
},
["[DNT] Extra Action Button"] = {
308753,
311241,
314752,
327026,
334696,
343905,
454627,
},
["Rituelle Reinigung"] = {
308754,
},
["[DNT] Kill Credit: Bathe in Pool"] = {
308755,
},
["[DNT] Kill Credit: Record Your Arrival"] = {
308758,
},
["Wahnsinnsfetzen verbrauchen"] = {
308761,
308781,
},
["Aufziehbaren Zugzerstörer suchen"] = {
308763,
},
["Weltenschüttler"] = {
308768,
308812,
339353,
},
["Superträger"] = {
308769,
308789,
308791,
336397,
},
["Prügelknabe"] = {
308770,
308772,
308777,
},
["Arenaindikator"] = {
308775,
},
["Kill Credit: Ritual Focus"] = {
308778,
},
["Gräber befreien"] = {
308782,
},
["Sabberball werfen"] = {
308783,
337218,
},
["Cancel Conversation [DNT]"] = {
308785,
312153,
384176,
417142,
440309,
442735,
442750,
1227971,
1276280,
},
["Transfer erhalten"] = {
308788,
308795,
},
["[DNT] Summon Kyrian Guardian"] = {
308792,
308793,
},
["Fraktionssteuerung"] = {
308794,
325164,
},
["Monströse Anstrengung"] = {
308798,
327000,
327020,
},
["Handwerksfokus verstecken"] = {
308800,
},
["[PH] Maldraxxus Covenant Power"] = {
308802,
},
["Geistlose Schläge"] = {
308803,
315082,
326999,
330618,
},
["Obsidianstatue"] = {
308805,
},
["[DNT] Player Has Looted A Chest"] = {
308806,
},
["~Abomination U.I."] = {
308808,
},
["Allseher von Ny'alotha"] = {
308814,
},
["Prinz Renathal beschwören"] = {
308815,
309378,
},
["Beschwörung aufrechterhalten: Prinz Renathal"] = {
308816,
309379,
},
["Biene in der Buddel"] = {
308817,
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
["Eure Waffe erheben"] = {
308826,
308829,
},
["Funkeln der Vergangenheit"] = {
308827,
308835,
},
["Temporärer Waffenstillstand"] = {
308828,
},
["Abomination - Visual - Prop - Safe Fall Pack"] = {
308830,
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
["Prototyp"] = {
308836,
},
["[DNT] Void Rain"] = {
308837,
},
["Abomination - Visual - Prop - Happiness Bird"] = {
308839,
},
["Teleport nach Tristessa"] = {
308841,
},
["In der Verstandsphase"] = {
308842,
},
["In der körperlichen Phase"] = {
308843,
},
["Schlüsselsteinaffix hinzufügen: Betörend"] = {
308844,
},
["Widerlicher Ausstoß"] = {
308850,
308851,
},
["Abomination - Visual - Prop - Holiday Hat"] = {
308852,
},
["Kampfhaustiere - Regelmäßig"] = {
308853,
312625,
346589,
1224593,
},
["Qilenwächter beschwören"] = {
308857,
},
["Anima"] = {
308858,
318062,
318070,
318085,
345126,
347718,
347719,
347748,
},
["[DNT] Player Has Participated"] = {
308860,
},
["Instabile Eruption"] = {
308862,
314386,
359689,
360730,
360734,
360737,
365631,
367108,
367109,
367151,
},
["Tritt der aufziehenden Winde"] = {
308863,
},
["Verzerrte Beschwörung"] = {
308865,
308866,
308867,
308868,
308869,
308878,
},
["Elektrostatische Granate"] = {
308870,
308871,
},
["Flüchtige Essenz"] = {
308876,
406454,
406455,
406460,
1248980,
},
["Konstrukt formen"] = {
308879,
309651,
},
["Bereit zum Härten der Waffe"] = {
308881,
},
["Generic - Spawn Alpha (90%)"] = {
308882,
},
["Leerenberührter Zustand mit Alpha"] = {
308883,
},
["Griff des Steinfürsten"] = {
308886,
},
["Animabedeckt"] = {
308889,
327329,
},
["Gezacktes Hacken"] = {
308891,
},
["Lavastacheln erschaffen"] = {
308894,
308905,
},
["Gramleder"] = {
308895,
},
["Hornbalg"] = {
308896,
},
["Schwerer Hornbalg"] = {
308897,
},
["Schweres Gramleder"] = {
308899,
},
["Caught [DNT]"] = {
308901,
353243,
1251412,
1252153,
},
["[DNT]"] = {
308902,
311808,
462788,
463520,
463522,
464267,
464268,
464269,
464270,
464282,
464306,
464307,
465748,
467614,
468084,
472290,
472904,
472928,
472930,
1224591,
1227720,
1227722,
1234567,
1249747,
1249749,
1253794,
1259649,
1259650,
1259792,
1260494,
1261764,
1261821,
1261923,
1261943,
1261983,
1262016,
1262024,
1262723,
1262724,
1263068,
1263089,
1263090,
1263096,
1263612,
1264574,
1264888,
1266169,
1266179,
1266204,
1266303,
1267114,
1269196,
1269975,
1269987,
1270014,
1270069,
1270152,
1270202,
1270332,
1270334,
1270339,
1270493,
1270657,
1270961,
1271334,
1271445,
1271534,
1271535,
1276605,
1277652,
1280053,
1281069,
1281976,
1282229,
1282579,
1282878,
1284479,
1284481,
1285203,
1285436,
1285438,
1285439,
1285440,
1288370,
1289308,
1298308,
1298383,
1298435,
1298436,
1302244,
1302288,
1302557,
1303156,
1303976,
1304013,
1306451,
1306487,
1310159,
1314979,
1314984,
1315026,
1321372,
1321685,
1321693,
1321982,
1328397,
1328398,
1328421,
1328528,
},
["Lavasäulen erschaffen"] = {
308906,
},
["Knisternder Splitter"] = {
308907,
},
["Heirmir beschwören"] = {
308909,
308910,
352584,
},
["Therazanes Berührung"] = {
308911,
},
["Berührung des Eislords"] = {
308912,
},
["Feurige Arkane"] = {
308913,
},
["Schattengewalt"] = {
308914,
},
["Berührung des Arkanen"] = {
308915,
},
["Manifestation verschlingen"] = {
308916,
309315,
309316,
},
["Kranz des Lebensspenders"] = {
308917,
},
["Ball!"] = {
308919,
},
["Krachbummkampfpott"] = {
308921,
},
["Krachbummschlachtschiff"] = {
308922,
},
["Wilder Tannenzweig"] = {
308923,
308929,
},
["Kill Credit: Escaped Dying Tree"] = {
308924,
309646,
},
["~Play RTC: Dying Tree Exit"] = {
308925,
308926,
},
["Wildes Rentier"] = {
308930,
},
["Tentacle Spawn Cosmetic"] = {
308933,
},
["Ping Fairy"] = {
308934,
309464,
},
["Packender Wahnsinn"] = {
308940,
308943,
308950,
},
["Schmerzenswindungen"] = {
308941,
308947,
},
["[DNT] Well 1"] = {
308942,
},
["Sack Schlangen"] = {
308944,
308946,
},
["Giftfangzahn"] = {
308949,
},
["Unkontrollierter Schuss"] = {
308953,
308957,
315388,
315400,
315401,
318901,
},
["Fallendes Fleisch"] = {
308956,
},
["Handgemachter Sonnenschirm"] = {
308963,
340430,
},
["Anhaltende Prügel"] = {
308967,
308970,
1231046,
},
["Staubbedeckt"] = {
308969,
330406,
},
["Mentales Projektionsfeld"] = {
308973,
},
["Sonnenschirm tragen"] = {
308974,
},
["Verderbendes Geschwür"] = {
308976,
308980,
},
["[DNT] Absorb Well 1"] = {
308977,
},
["Träger besteigen"] = {
308981,
},
["Träger reiten"] = {
308982,
},
["Blutiger Ausbruch"] = {
308983,
},
["Von Träger absteigen"] = {
308988,
310156,
},
["Carrying Teapot [DNT]"] = {
308989,
},
["Zugriff"] = {
308990,
},
["[DNT] Blood Shield"] = {
308991,
},
["Motivationsschub"] = {
308998,
309000,
1231047,
1231048,
},
["[DNT] Well 2"] = {
309002,
},
["List"] = {
309003,
1223171,
1285692,
},
["Animabombe"] = {
309005,
309066,
309294,
322514,
322515,
329027,
329037,
},
["Versteckter Agent"] = {
309007,
},
["Fairy Magic (Cosmetic)"] = {
309012,
},
["Jungtiere beschwören"] = {
309014,
309409,
},
["Leckerkäfer fangen"] = {
309016,
},
["Deckkanone"] = {
309020,
},
["RP Ping"] = {
309022,
},
["Auslöschungswelle"] = {
309023,
445457,
445537,
},
["Summon: Theotar [DNT]"] = {
309025,
},
["Kill Credit: Get to the Waning Grove"] = {
309027,
},
["Kill Credit: Followed Faun to Cave"] = {
309028,
},
["Entropische Geschosse"] = {
309035,
309373,
448940,
1228136,
1228142,
1272158,
},
["Hammer tragen"] = {
309036,
},
["Lederverarbeitung der Schattenlande"] = {
309038,
309039,
},
["Summon Gubbins [DNT]"] = {
309040,
324768,
324772,
},
["Fliegende Biene"] = {
309041,
},
["Kräuselnde Leere"] = {
309043,
309044,
},
["Gedankenpforte"] = {
309046,
312127,
316463,
316467,
},
["Gunst des Lebensspenders"] = {
309047,
},
["Cancel Guardian Aura"] = {
309048,
309542,
},
["Kill Credit: Small Treasure"] = {
309052,
312364,
312899,
319608,
},
["Kill Credit: Large Treasure"] = {
309053,
312363,
316381,
},
["Düsterschlitzen"] = {
309061,
309062,
309063,
},
["Stellarpylon"] = {
309065,
},
["Stellarermächtigung"] = {
309118,
},
["Trommeln der tödlichen Wildheit"] = {
309173,
309658,
},
["Gramledertreter"] = {
309174,
},
["Gramlederweste"] = {
309175,
},
["Gramlederstulpen"] = {
309176,
},
["Gramlederhelm"] = {
309177,
},
["Gramledergamaschen"] = {
309178,
},
["Gramlederschulterstücke"] = {
309179,
},
["Gramledertaillenschutz"] = {
309180,
},
["Gramlederarmschützer"] = {
309181,
},
["Gramschuppentreter"] = {
309182,
},
["Gramschuppenweste"] = {
309183,
},
["Gramschuppenstulpen"] = {
309184,
},
["Gramschuppenhelm"] = {
309185,
},
["Gramschuppenbeinschützer"] = {
309186,
},
["Gramschuppenschulterstücke"] = {
309187,
},
["Gramschuppentaillenschutz"] = {
309188,
},
["Gramschuppenarmschützer"] = {
309189,
},
["Knochengebundener Schlagring"] = {
309190,
},
["Gramledercestus"] = {
309191,
},
["Kompositbogen"] = {
309192,
},
["Kompositarmbrust"] = {
309193,
},
["Umbraledertreter"] = {
309198,
332014,
332049,
338980,
},
["Umbralederweste"] = {
309199,
332015,
332050,
338979,
},
["Umbralederstulpen"] = {
309200,
332016,
332051,
338981,
},
["Umbralederhelm"] = {
309201,
332017,
332052,
338982,
},
["Umbraledergamaschen"] = {
309202,
332018,
332053,
338983,
},
["Umbralederschulterstücke"] = {
309203,
332019,
332054,
338984,
},
["Umbraledertaillenschutz"] = {
309204,
332020,
332055,
338985,
},
["Umbralederarmschützer"] = {
309205,
332021,
332056,
338986,
},
["Knochenschmetternde Treter"] = {
309206,
332022,
332057,
338988,
},
["Knochenschmetternde Weste"] = {
309207,
332023,
332058,
338987,
},
["Knochenschmetternde Stulpen"] = {
309208,
332024,
332059,
338989,
},
["Knochenschmetternder Helm"] = {
309209,
332025,
332060,
338990,
},
["Knochenschmetternde Beinschützer"] = {
309210,
332026,
332061,
338991,
},
["Knochenschmetternde Schulterstücke"] = {
309211,
332027,
332062,
338992,
},
["Knochenschmetternder Taillenschutz"] = {
309212,
332028,
332063,
338993,
},
["Knochenschmetternde Armschützer"] = {
309213,
332029,
332064,
338994,
},
["Verwunschenes Leder"] = {
309214,
},
["Sündhaftes Leder"] = {
309215,
},
["Nekrotisches Leder"] = {
309216,
},
["Geläutertes Leder"] = {
309217,
},
["Gelockerter Gürtel"] = {
309222,
},
["Schattengebundene Treter"] = {
309230,
},
["Schattengebundene Weste"] = {
309231,
},
["Schattengebundene Stulpen"] = {
309232,
},
["Schattengebundener Helm"] = {
309233,
},
["Schattengebundene Gamaschen"] = {
309234,
},
["Schattengebundene Schulterstücke"] = {
309235,
},
["Schattengebundener Taillenschutz"] = {
309236,
},
["Schattengebundene Armschützer"] = {
309237,
},
["Schattenschuppentreter"] = {
309238,
},
["Schattenschuppenweste"] = {
309239,
},
["Schattenschuppenstulpen"] = {
309240,
},
["Schattenschuppenhelm"] = {
309241,
},
["Schattenschuppengamaschen"] = {
309242,
},
["Schattenschuppenschulterstücke"] = {
309243,
},
["Schattenschuppentaillenschutz"] = {
309244,
},
["Schattenschuppenarmschützer"] = {
309245,
},
["Abgetrenntes Bewusstsein"] = {
309296,
309297,
309299,
315149,
315163,
315222,
315224,
315263,
},
["Flutblütenhonig"] = {
309298,
},
["Solareruption"] = {
309305,
309308,
309310,
309311,
},
["Summon: Sybille [DNT]"] = {
309306,
},
["Bewusstsein wiederherstellen"] = {
309307,
},
["Cancel Mind Phase"] = {
309309,
},
["Offene Flaschenkiste tragen"] = {
309313,
328844,
341255,
341303,
356178,
},
["[DNT] Ping Chaise Left"] = {
309314,
},
["[DNT] Ping Chaise Right"] = {
309319,
},
["[DNT] Aura 1"] = {
309320,
},
["[DNT] Aura 2"] = {
309321,
},
["Zum Baum"] = {
309323,
},
["Zum Baum abbrechen"] = {
309324,
309334,
},
["[DNT] Well Barrier"] = {
309325,
},
["Brunnen blockieren"] = {
309327,
},
["Prinz am Brunnen sehen 1"] = {
309330,
},
["Prinz am Brunnen 1"] = {
309331,
},
["[DNT] Test Aura"] = {
309332,
345719,
1298580,
},
["Previously (DNT)"] = {
309333,
310962,
},
["Shift Phase, Reset and Despawn [DNT]"] = {
309337,
},
["Trigger Event: Well 1 End"] = {
309339,
309340,
},
["Ton auftragen"] = {
309343,
},
["Draka Visual"] = {
309351,
309518,
},
["[DNT] Holding Bucket"] = {
309358,
313233,
313465,
},
["Eber tragen"] = {
309361,
},
["Ambush 1 [DNT]"] = {
309374,
},
["[DNT] Scroll of Remembrance"] = {
309375,
309380,
},
["Prinz am Brunnen sehen 2"] = {
309381,
},
["Vorpalia"] = {
309383,
},
["In den Schlund"] = {
309386,
},
["Garnison errichten: Artefakt"] = {
309389,
309390,
393759,
462901,
},
["Garnison errichten"] = {
309391,
316229,
322277,
},
["Leitkugelbeschwörung"] = {
309393,
},
["Teleport zum Ort erzwingen"] = {
309394,
309791,
312131,
312133,
324212,
324213,
334209,
360776,
},
["Teleport zum Späherlager der Nekropole"] = {
309395,
309792,
},
["Sonnenblitz"] = {
309396,
1254669,
1261573,
},
["Stellaremission"] = {
309399,
1234569,
1234570,
},
["Gefrorener Sturm"] = {
309400,
309451,
309572,
309573,
1235656,
1235658,
1235684,
1297738,
1297739,
1297740,
1297749,
1312759,
1312760,
},
["Angriffswellen von Tirna Rowen"] = {
309401,
},
["Ping: Animate Warg [DNT]"] = {
309405,
},
["Trigger Event: Well 2 End"] = {
309406,
309407,
},
["Angriffswellen von Tirna Rowen abbrechen"] = {
309408,
},
["Animieren"] = {
309410,
317355,
318069,
327108,
328112,
328174,
347749,
},
["Maintain Summon: Blisterback [DNT]"] = {
309412,
},
["Summon Blisterback [DNT]"] = {
309413,
},
["Prinz am Finale sehen"] = {
309414,
},
["Inspiration des Ernters"] = {
309417,
},
["Force Cast: Summon [DNT]"] = {
309419,
309486,
313725,
},
["Mod Phase: Personal - Tithelord"] = {
309421,
},
["Ping: Talk + Ambush [DNT]"] = {
309422,
},
["Instabiler Lazuli"] = {
309423,
309425,
309427,
},
["Tempel der Reinheit gewählt"] = {
309424,
},
["Daily Bang Visual"] = {
309426,
},
["Ping Krelnor"] = {
309428,
},
["Klebrige Finger"] = {
309429,
},
["Ambush 2 [DNT]"] = {
309430,
309521,
},
["Hassnova"] = {
309435,
309446,
},
["Glyphe 'Üppige Bewirtung'"] = {
309440,
309443,
},
["Üppige Bewirtung"] = {
309441,
},
["Wiederaufladen"] = {
309445,
334485,
337718,
337916,
},
["[DNT] Brazier"] = {
309448,
},
["[DNT] Quest Complete: Tap List"] = {
309450,
},
["Ensemble: Gewänder des Ewigen Reisenden"] = {
309452,
},
["Blinder Sucher"] = {
309453,
},
["Edle Seele: Erschöpft"] = {
309457,
},
["Edle Seele"] = {
309458,
309459,
},
["Der Prophet Skitra"] = {
309461,
},
["Costels Unterschlupf"] = {
309462,
},
["Teufelspirscher und Wichtel beschwören"] = {
309468,
},
["Summon: Ashgul Loc 1 [DNT]"] = {
309474,
},
["Summon: Ashgul Loc 2 [DNT]"] = {
309475,
},
["Teufelslord und Wichtel beschwören"] = {
309478,
},
["Teufelslords beschwören"] = {
309481,
},
["Vorpaliawächter beschwören"] = {
309483,
},
["Vorpalia ist nahe"] = {
309484,
},
["Summon: Boss Loc 1 [DNT]"] = {
309485,
},
["Ping: Enter Camp [DNT]"] = {
309488,
383029,
},
["[DNT] Messana Ping"] = {
309490,
312385,
},
["Renathalwächter beschwören"] = {
309494,
},
["Renathal ist nahe"] = {
309496,
},
["Holding Chisel + Gem Work"] = {
309502,
345925,
},
["Force Cast: Maintain Summon [DNT]"] = {
309505,
},
["Maintain Summons: Vulca + Wicklick [DNT]"] = {
309506,
},
["Ken's Test Spell"] = {
309507,
362050,
},
["Summon Vulca [DNT]"] = {
309508,
324579,
},
["Teleport: Sündensturz"] = {
309509,
309970,
325467,
325758,
325897,
325898,
325900,
325901,
},
["Summon Wicklick [DNT]"] = {
309510,
},
["Flappi"] = {
309516,
},
["Clean Up Personal Phase"] = {
309517,
},
["Sonnenbeschienener Falter"] = {
309519,
},
["Ambush 3 [DNT]"] = {
309520,
},
["Scharlachroter Spanner"] = {
309522,
},
["Technik: Glyphe 'Üppige Bewirtung'"] = {
309523,
},
["Sammeln der Schattenlande"] = {
309524,
323316,
},
["Ewige Stärke"] = {
309526,
},
["Verstärkte Geschwindigkeit"] = {
309528,
},
["Verstärkte Vermeidung"] = {
309530,
},
["Verstärkter Lebensraub"] = {
309531,
},
["Agiler Seelenwandler"] = {
309532,
},
["Zorn der Erstgeborenen"] = {
309533,
309536,
},
["Ewige Beweglichkeit"] = {
309534,
},
["Ewiges Bollwerk"] = {
309535,
},
["Lager betreten"] = {
309538,
},
["[DNT] Ride Theonara"] = {
309540,
},
["Group Conversation: Ambush Exit [DNT]"] = {
309541,
348417,
348419,
348421,
},
["Sündensturzlichtstrahl"] = {
309543,
},
["Controller"] = {
309549,
350893,
366523,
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
1242020,
},
["Speer von Agthia"] = {
309554,
309555,
},
["Animaentzug"] = {
309556,
309560,
315698,
315699,
316086,
325421,
335334,
335681,
341331,
341335,
341342,
},
["Sündensturz freigeschaltet"] = {
309558,
},
["Schwarze Prellung"] = {
309563,
},
["[DNT] Placeholder Broadcast"] = {
309564,
},
["Leerengeweckt"] = {
309569,
312406,
},
["Kill Credit: Follow the Fairy"] = {
309570,
},
["Kill Credit: Fairy Caught Up To"] = {
309574,
},
["Entfaltende Macht"] = {
309592,
314893,
},
["Kill Credit: Backup Got to Waning Grove"] = {
309601,
},
["Display Color Override"] = {
309605,
310178,
323466,
331569,
382054,
404575,
408412,
408444,
},
["Erleuchtete Seele"] = {
309608,
},
["Ewige Intelligenz"] = {
309609,
},
["Ruheraffung"] = {
309610,
323929,
},
["Handel des kritischen Treffers"] = {
309612,
},
["Handel des Tempos"] = {
309613,
},
["Handel der Meisterschaft"] = {
309614,
},
["Handel der Vielseitigkeit"] = {
309615,
},
["Lehre des kritischen Treffers"] = {
309616,
},
["Lehre des Tempos"] = {
309617,
},
["Lehre der Meisterschaft"] = {
309618,
},
["Lehre der Vielseitigkeit"] = {
309619,
},
["Lichtlose Kraft"] = {
309620,
323932,
324183,
324184,
},
["Ewige Anmut"] = {
309621,
324200,
324202,
},
["Aufgestiegene Lebenskraft"] = {
309622,
324224,
324226,
383892,
},
["Sündhafte Offenbarung"] = {
309623,
324260,
},
["Winterhauchornat"] = {
309626,
309692,
309693,
309694,
},
["Verzauberter Elethiumbarren"] = {
309636,
},
["Verzauberter schwerer Hornbalg"] = {
309637,
},
["Verzauberte lichtlose Seide"] = {
309638,
},
["Heiliger Splitter"] = {
309644,
},
["Ewiger Kristall"] = {
309645,
},
["Steph Test"] = {
309647,
},
["Verderbte Verwandlung"] = {
309648,
312346,
},
["Illusionärer Blitz"] = {
309652,
373932,
433029,
},
["Animagolem"] = {
309653,
319865,
},
["Schmähen"] = {
309654,
},
["Eingeschlossen"] = {
309660,
311222,
343641,
},
["Ermächtigter Schmiedeatem"] = {
309661,
309665,
309671,
},
["Zusätzliche Wahl aktivieren"] = {
309670,
},
["Geschenk der Stürme"] = {
309673,
309676,
309820,
},
["Kosmetisch"] = {
309677,
312849,
313369,
313487,
313515,
313516,
313517,
313519,
313521,
313522,
313523,
398236,
398251,
1224564,
1224566,
1290719,
},
["Flöte spielen"] = {
309678,
317891,
338397,
339737,
345815,
346059,
},
["Zerfetzte Psyche"] = {
309681,
316019,
},
["Erleuchteter Geist"] = {
309683,
309684,
309685,
309686,
},
["Psychischer Ausbruch"] = {
309687,
},
["Tempel der Weisheit gewählt"] = {
309689,
},
["Erleuchteter Geist: Belastet"] = {
309690,
},
["Any Choice Made Ping"] = {
309695,
321967,
},
["Ätzender Überzug"] = {
309704,
309707,
},
["Geschenktes Culexholz"] = {
309710,
},
["Milizsoldat beschwören"] = {
309715,
},
["Auf sie mit Gebrüll"] = {
309716,
},
["Männliche Dunkelschwingenstatue"] = {
309722,
},
["Volatile Slurry Visual"] = {
309724,
},
["Bubbling Slurry Visual"] = {
309725,
},
["Entropic Slurry Visual"] = {
309730,
},
["_JKL - Mod Healing Test"] = {
309734,
},
["[DNT] Cosmetic - Heart State (Lower Visual)"] = {
309737,
},
["Ping Faun"] = {
309738,
313380,
313383,
313940,
},
["Ping Ghost Wolf"] = {
309739,
},
["[DNT] Etherwyrm Anima Suck Channel"] = {
309740,
},
["[DNT] Anima Missile Reverse"] = {
309741,
310987,
},
["Rasendes Schmettern"] = {
309744,
385005,
387670,
1331731,
1331732,
},
["Verkleidung bannen"] = {
309749,
339783,
},
["Zur Grotte"] = {
309750,
},
["Zur Grotte abbrechen"] = {
309751,
309753,
},
["Gefährliches Territorium"] = {
309754,
},
["Gestrandet!"] = {
309759,
},
["Kapsel tragen abbrechen"] = {
309761,
},
["Start Battle RTC [DNT]"] = {
309769,
309770,
},
["Spähfernrohr"] = {
309772,
1283791,
},
["Mit Käfer verbinden"] = {
309773,
},
["Komposter anlocken"] = {
309778,
348365,
},
["Gormlingködertotem"] = {
309779,
329210,
},
["_JKL - Instant Cast"] = {
309787,
},
["Fass tragen [Duplikat von 306708]"] = {
309789,
},
["Kill Credit: Void Tear"] = {
309793,
},
["[DNT] Rejuvenate Pod"] = {
309795,
309796,
},
["[DNT] Cancel All \"Balance of Nature\" Auras"] = {
309798,
},
["Permanentes Totstellen (Schweben)"] = {
309800,
},
["Inschriftenkunde der Schattenlande"] = {
309804,
309805,
},
["Gormlinge angelockt"] = {
309806,
},
["Jadespucker"] = {
309807,
},
["Befehle der Königin"] = {
309808,
},
["Jadeexplosion"] = {
309809,
309811,
309813,
},
["Komposter loswerden"] = {
309814,
},
["Kill Credit: Primal Alkorn Saved"] = {
309815,
},
["Start Conversation / Flag Tracking Quest"] = {
309816,
},
["Alchemie der Schattenlande"] = {
309822,
309823,
},
["Schmiedekunst der Schattenlande"] = {
309827,
309828,
},
["Kochkunst der Schattenlande"] = {
309830,
309831,
},
["Verzauberkunst der Schattenlande"] = {
309832,
309833,
},
["Wolfssprung"] = {
309844,
309845,
},
["[DNT] Ping: Level 01"] = {
309846,
},
["[DNT] Ping: Level 02"] = {
309847,
},
["[DNT] Ping: Level 03"] = {
309848,
},
["[DNT] Decay"] = {
309851,
},
["[DNT] Energize"] = {
309855,
457542,
},
["[DNT] Praetor Self Heal Periodic"] = {
309856,
},
["[DNT] Communicator"] = {
309862,
},
["Sprungansturm 5 Meter vor das Ziel/vom Ziel weg"] = {
309863,
321003,
},
["Komposterhirtenziel"] = {
309864,
309884,
309885,
},
["Kill Credit: Elder Dunmira Saved"] = {
309867,
},
["Milch trinken"] = {
309868,
},
["Früh schlüpfen lassen"] = {
309870,
},
["Feldmedizin"] = {
309871,
},
["[DNT] Test Convo"] = {
309872,
},
["Komposter abliefern"] = {
309873,
309878,
309879,
},
["[DNT] Dunmira Saved"] = {
309874,
},
["[DNT] Alkorn Saved"] = {
309875,
},
["Regelmäßige Gesundheitsprüfung"] = {
309876,
},
["Tosende Eruption"] = {
309877,
},
["Dunmira ist geschlüpft"] = {
309880,
309881,
},
["N'Zoths Griff"] = {
309886,
309889,
},
["Megahertz"] = {
309887,
},
["[DNT] \"Balance of Nature\" Completed"] = {
309888,
},
["Wautsch, meine Schaltkreise - FADEN-X"] = {
309891,
},
["Goliathherausforderer"] = {
309892,
},
["[DNT] Aura Ping Periodic"] = {
309900,
},
["[DNT] Apply Instakill Aura to Taplist"] = {
309902,
},
["[DNT] Kill Me Sequence"] = {
309903,
},
["[DNT] Ping Goliath"] = {
309904,
335157,
},
["Portaleffekt: Torghast"] = {
309907,
},
["Überwältigende Anima"] = {
309908,
328010,
341142,
341209,
341262,
348195,
},
["Blitzwache"] = {
309938,
309962,
309964,
309966,
},
["[DNT] Kill Credit + Sanctuary"] = {
309950,
},
["Auge von N'Zoth"] = {
309961,
311454,
},
["Tür der Flucht"] = {
309963,
321335,
},
["Befehlsgitter erzwingen"] = {
309967,
},
["Anima heilen"] = {
309968,
},
["Rauch und Feuer"] = {
309969,
},
["Verstohlenheit abbrechen"] = {
309972,
},
["Die Kuratorin beschwören"] = {
309973,
},
["Devahia beschwören"] = {
309974,
},
["Tenaval beschwören"] = {
309975,
},
["Venthyrrettung"] = {
309976,
},
["Alkorn ist geschlüpft"] = {
309979,
309981,
},
["Schattentanzklinge"] = {
309982,
309986,
309987,
309992,
},
["Schleier der Seelenpein"] = {
309988,
309990,
312602,
},
["Kolberts Crew"] = {
309989,
},
["Light Cannon Test"] = {
309998,
310002,
},
["Leerenkranz"] = {
309999,
310000,
310001,
312077,
312482,
314561,
314636,
314927,
314931,
314933,
314936,
314938,
},
["Gesichtslosenmaske der Verbrannten Brücke"] = {
310007,
313413,
313435,
314713,
},
["Gesichtslosenmaske der Langen Nacht"] = {
310008,
313416,
313437,
314716,
},
["Gesichtslosenmaske der Finsteren Vorstellungen"] = {
310010,
313415,
313433,
314715,
},
["Lichtkanonenkanalisierung"] = {
310013,
},
["Walkup Conversation"] = {
310014,
311770,
},
["Geladene Bindung"] = {
310018,
310019,
310021,
310022,
},
["Geladene Bindung, Skalierung"] = {
310020,
},
["Flimmernde Transformation"] = {
310026,
310037,
310039,
310041,
329418,
342082,
342830,
},
["Kapselsturzflug"] = {
310029,
},
["Sonnenaufgang"] = {
310031,
},
["Heftiger Schmetterer"] = {
310032,
310033,
310103,
310104,
361204,
361208,
361209,
361288,
361327,
},
["Living Chow Controller"] = {
310035,
},
["Spinnenreiter"] = {
310038,
},
["Turbulenter Ausbruch"] = {
310042,
},
["Watsche beschwören"] = {
310048,
},
["Kolbert beschwören"] = {
310050,
},
["Holzwirken"] = {
310052,
},
["[DNT] Destroy Construct"] = {
310054,
},
["Leerenhüter beschwören"] = {
310055,
},
["Konstrukt befehligen"] = {
310056,
},
["Leere Kapsel tragen"] = {
310058,
},
["Leere Kapsel tragen abbrechen"] = {
310059,
},
["[DNT] Trigger Wave Event"] = {
310061,
310350,
},
["Windjäger tragen"] = {
310067,
},
["Ungetankte Bestrafungsverzögerung"] = {
310070,
},
["Exotische Waren"] = {
310071,
},
["Gedankengriff"] = {
310073,
311392,
312209,
314372,
315772,
315788,
315834,
315876,
316025,
316027,
316180,
317295,
},
["Wirkungsbereich von 'Leerengeweckt' abbrechen"] = {
310074,
},
["Wekemaras Bedrohung weitergeben"] = {
310317,
},
["Verriegelungsaura von 'Leerengeweckt'"] = {
310075,
},
["Kill Credit: Composter Herded"] = {
310076,
},
["Ping Docile Composter"] = {
310077,
},
["Stachelausbruch"] = {
310078,
310079,
310080,
310081,
310082,
310083,
310090,
313113,
443068,
443071,
443081,
443089,
443090,
443091,
443092,
451329,
451330,
451331,
456973,
},
["Gewinn machen: Plus 10"] = {
310084,
},
["Gewinn machen: Plus 5"] = {
310086,
},
["Gewinn machen: Plus 20"] = {
310087,
},
["Gewinn machen: Plus 30"] = {
310088,
},
["Gewinn machen: Plus 200"] = {
310089,
},
["Shadowy Ghost Visual (Green)"] = {
310091,
},
["[DNT] Kill Credit to Everyone In Phase"] = {
310094,
},
["Windjäger aufräumen"] = {
310096,
},
["Der Hund ist weg"] = {
310097,
},
["Wechselbalg beschwören"] = {
310098,
310100,
310101,
310102,
310111,
},
["N'Zoth Phased Cosmetic"] = {
310099,
},
["Gormhirtenstock"] = {
310105,
311721,
333840,
},
["Portalpumpe"] = {
310106,
},
["Drosselschraubs Bande aufrechterhalten"] = {
310108,
},
["Leerenphasenverschiebung Alpha aus"] = {
310122,
},
["Kapsel beschwören"] = {
310123,
},
["Kapselbereich verlassen"] = {
310125,
},
["Psychischer Panzer"] = {
310126,
314585,
314621,
},
["Ewiger Hass"] = {
310128,
310130,
310131,
},
["Kapsel absetzen"] = {
310132,
},
["Warmode Shift - Saurfang and Alliance [DNT]"] = {
310133,
},
["Manifestierter Wahnsinn"] = {
310134,
310135,
},
["Energieleiste des Leerenrituals"] = {
310136,
310137,
},
["Aura von 'Der Hund ist weg'"] = {
310139,
},
["Seelengestalt"] = {
310143,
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
344402,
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
367286,
441759,
441764,
441765,
},
["\"To Tirna Vaal\" - On Arrival Conversation"] = {
310144,
},
["Runenpuzzle - Leicht"] = {
310145,
},
["Runenpuzzle - Normal"] = {
310147,
},
["Runenpuzzle - Schwer"] = {
310148,
},
["Runenpuzzle - Am schwersten"] = {
310149,
},
["Runenpuzzle - Am allerschwersten"] = {
310150,
},
["Runenpuzzle - Sieg"] = {
310151,
310152,
310153,
310154,
310155,
310166,
},
["Ping Riders"] = {
310158,
},
["Abyssischer Fokus"] = {
310160,
},
["Schleimaufdeckung"] = {
310161,
313054,
},
["Summon: Crypt Reward 1 [DNT]"] = {
310162,
},
["Summon: Crypt Reward 2 [DNT]"] = {
310164,
},
["Summon: Crypt Reward 3 [DNT]"] = {
310165,
},
["Summon: Crypt Reward 4 [DNT]"] = {
310167,
},
["Summon: Crypt Reward 5 [DNT]"] = {
310168,
},
["Summon: Crypt Reward 6 [DNT]"] = {
310169,
},
["Summon: Crypt Reward 7 [DNT]"] = {
310170,
},
["Summon: Crypt Reward 8 [DNT]"] = {
310171,
},
["Summon: Crypt Reward 9 [DNT]"] = {
310172,
},
["Summon: Crypt Reward 10 [DNT]"] = {
310176,
},
["Manifestation der Angst"] = {
310180,
},
["Schleichende Seelenpein"] = {
310184,
313224,
},
["Flag Tracking Quest: Dunmira Saved"] = {
310187,
},
["Flag Tracking Quest: Alkorn Saved"] = {
310188,
},
["Demütige Stärke"] = {
310193,
},
["Trümmer durchsuchen"] = {
310194,
},
["Dunkelsicht"] = {
310195,
},
["Spiegelteleport: Kathedralengruft (zum Haus)"] = {
310200,
},
["Fasszeit"] = {
310201,
},
["Fluchttunnel graben"] = {
310202,
1214187,
},
["Fässerweise Spaß"] = {
310209,
414910,
},
["Totemische Matrix"] = {
310212,
310218,
310219,
310220,
310221,
310222,
},
["Stufe 01 Sieg"] = {
310213,
},
["Stufe 02 Sieg"] = {
310214,
},
["Stufe 03 Sieg"] = {
310215,
},
["Stufe 04 Sieg"] = {
310216,
},
["Stufe 05 Sieg"] = {
310217,
},
["Kill Credit - Codex Looted"] = {
310223,
},
["Tiefwasserblüte"] = {
310226,
310227,
310228,
310230,
310232,
},
["Xennir beschwören"] = {
310229,
337183,
337184,
},
["Kampfmultiplikatoren"] = {
310233,
},
["Abschluss"] = {
310234,
},
["Verrottender Biss"] = {
310236,
},
["Schreckenskeuchen"] = {
310239,
},
["Inquisitor Sorin jagen"] = {
310240,
},
["Summon Temel: Inquisitor 1 [DNT]"] = {
310241,
},
["Gewinn machen: Plus 100"] = {
310242,
},
["Gewinn machen: Plus 50"] = {
310243,
},
["Maintain Summon Temel: Inquisitor 1 [DNT]"] = {
310244,
},
["Toxischer Auswurf"] = {
310245,
1217436,
1217438,
1217439,
1227745,
1227748,
1244627,
1264265,
1264303,
1295653,
1302803,
1303992,
1304016,
1304022,
},
["Leerengriff"] = {
310246,
310247,
313280,
313291,
1233794,
1233797,
1234560,
1242623,
1250054,
1250055,
},
["Sündenstein von Inquisitor Sorin vorlesen"] = {
310248,
},
["Anima ernten"] = {
310249,
},
["Außen"] = {
310250,
},
["Xennir zuflüstern"] = {
310252,
},
["Gewinn machen: Teufelswaren gesammelt"] = {
310253,
},
["Inquisitor Petre jagen"] = {
310256,
},
["Maintain Summon Temel: Inquisitor 2 [DNT]"] = {
310257,
},
["Summon Temel: Inquisitor 2 [DNT]"] = {
310258,
},
["Sündenstein von Inquisitor Petre vorlesen"] = {
310259,
},
["Inquisitorin Otilia jagen"] = {
310261,
},
["Maintain Summon Temel: Inquisitor 3 [DNT]"] = {
310262,
},
["Summon Temel: Inquisitor 3 [DNT]"] = {
310263,
},
["Sündenstein von Inquisitorin Otilia vorlesen"] = {
310264,
},
["Inquisitor Traian jagen"] = {
310266,
},
["Maintain Summon Temel: Inquisitor 4 [DNT]"] = {
310267,
},
["Summon Temel: Inquisitor 4 [DNT]"] = {
310268,
},
["Sündenstein von Inquisitor Traian vorlesen"] = {
310269,
},
["Befremdlicher Blick"] = {
310271,
},
["Hochinquisitorin Gabi jagen"] = {
310272,
},
["Maintain Summon Temel: Inquisitor 5 [DNT]"] = {
310273,
},
["Summon Temel: Inquisitor 5 [DNT]"] = {
310274,
},
["Sündenstein von Hochinquisitorin Gabi vorlesen"] = {
310275,
},
["Instabiler Samen"] = {
310277,
},
["Hochinquisitorin Radu jagen"] = {
310278,
},
["Maintain Summon Temel: Inquisitor 6 [DNT]"] = {
310279,
},
["Summon Temel: Inquisitor 6 [DNT]"] = {
310280,
},
["Sündenstein von Hochinquisitorin Radu vorlesen"] = {
310281,
},
["Hochinquisitorin Magda jagen"] = {
310283,
},
["Maintain Summon Temel: Inquisitor 7 [DNT]"] = {
310284,
},
["Summon Temel: Inquisitor 7 [DNT]"] = {
310285,
},
["Sündenstein von Hochinquisitorin Magda vorlesen"] = {
310286,
},
["Konzentrische Verderbnis"] = {
310289,
310308,
310310,
310418,
310779,
310781,
310786,
310806,
310809,
},
["Hochinquisitor Dacian jagen"] = {
310290,
},
["Maintain Summon Temel: Inquisitor 8 [DNT]"] = {
310291,
},
["Summon Temel: Inquisitor 8 [DNT]"] = {
310292,
},
["Sündenstein von Hochinquisitor Dacian vorlesen"] = {
310293,
},
["Großinquisitor Nicu jagen"] = {
310295,
},
["[DNT] Soul Ping"] = {
310296,
},
["Maintain Summon Temel: Inquisitor 9 [DNT]"] = {
310297,
},
["Summon Temel: Inquisitor 9 [DNT]"] = {
310299,
},
["Sündenstein von Großinquisitor Nicu vorlesen"] = {
310300,
},
["Großinquisitorin Aurica jagen"] = {
310303,
},
["Maintain Summon Temel: Inquisitor 10 [DNT]"] = {
310304,
},
["Summon Temel: Inquisitor 10 [DNT]"] = {
310305,
},
["Sündenstein von Großinquisitorin Aurica vorlesen"] = {
310306,
},
["Instabile Verwundbarkeit"] = {
310309,
},
["Seele schleppen"] = {
310312,
},
["Conversation - Decipher Lens"] = {
310313,
},
["Conversation - Make Connections"] = {
310316,
},
["Conversation - Get Notcied"] = {
310318,
},
["Blick des Verderbers"] = {
310319,
310320,
310321,
310334,
310433,
},
["Morast der Verderbnis"] = {
310322,
320515,
320516,
},
["Security Bypassed Visual"] = {
310328,
},
["Entropischer Einsturz"] = {
310329,
310348,
},
["Leerenstarren"] = {
310331,
},
["D'yetverkleidung"] = {
310336,
310338,
310339,
},
["Mit Köpfen vollgepackt"] = {
310337,
},
["Ätzenden Aqir beschwören"] = {
310340,
313441,
},
["Ätzender Aqir"] = {
310343,
310346,
310349,
312662,
313420,
316756,
},
["[DNT] Conversation - First Pack RP"] = {
310344,
},
["Gemurmel des Wahnsinns"] = {
310351,
310352,
310358,
310359,
310380,
310381,
},
["Verderbter Verstand"] = {
310360,
310798,
313400,
313402,
418346,
418348,
},
["Immunität des Inquisitors"] = {
310364,
},
["Opfer für N'Zoth"] = {
310397,
},
["Opferbereit"] = {
310400,
},
["[DNT] Ping - Beam Puzzle Backup"] = {
310401,
},
["Verschlingende Raserei"] = {
310402,
310403,
313720,
315194,
1264670,
1264678,
1264755,
},
["Animazehnt abgeben"] = {
310408,
319038,
319059,
348597,
},
["Monstrosität - Auswählen"] = {
310429,
},
["Inversion: Kurzsichtig"] = {
310450,
},
["Inversion: Nicht hinsehen"] = {
310451,
},
["Waffen der Ordnung"] = {
310454,
311054,
311075,
311123,
312106,
312951,
314473,
387179,
387181,
387184,
387185,
440345,
},
["[DNT] Create Bearer Scroll"] = {
310456,
},
["[DNT] Create Watcher Scroll"] = {
310457,
},
["[DNT] Create Collector Scroll"] = {
310458,
},
["[DNT] Clean Up Soul Drag"] = {
310459,
},
["Inversion: Versengte Füße"] = {
310462,
},
["[DNT] Soul Ping End"] = {
310465,
},
["Feengröße"] = {
310466,
},
["Faerie Sized - Cancel"] = {
310467,
},
["Cancel Aura: Hunting Inquisitor 01 [DNT]"] = {
310473,
},
["Leerenmiasma"] = {
310478,
310499,
},
["Rettende Wacht"] = {
310479,
},
["Nussknackergranate"] = {
310484,
321269,
321271,
},
["Schattenlandmine"] = {
310485,
321278,
321283,
321346,
},
["Bombenbolawerfer"] = {
310486,
},
["Schwungumverteilungsstiefel"] = {
310490,
322227,
322231,
330914,
},
["Gravimetrische Störkanone"] = {
310492,
321635,
341717,
},
["533L3N-F4LL3"] = {
310493,
330338,
330609,
343987,
},
["Dimensionswechsler"] = {
310495,
321405,
321422,
},
["Elektrosprung"] = {
310496,
321419,
321425,
},
["Schadensvergelter"] = {
310497,
321473,
321476,
321503,
},
["Cancel Aura: Hunting Inquisitor 02 [DNT]"] = {
310498,
},
["Flexible Ektoplasmabrille"] = {
310501,
},
["Cancel Aura: Hunting Inquisitor 03 [DNT]"] = {
310503,
},
["Geerdete Ektoplasmabrille"] = {
310504,
},
["Cancel Aura: Hunting Inquisitor 04 [DNT]"] = {
310505,
},
["Cancel Aura: Hunting Inquisitor 05 [DNT]"] = {
310506,
},
["Gegliederte Ektoplasmabrille"] = {
310507,
},
["Cancel Aura: Hunting Inquisitor 06 [DNT]"] = {
310508,
},
["Verstärkte Ektoplasmabrille"] = {
310509,
},
["Cancel Aura: Hunting Inquisitor 07 [DNT]"] = {
310510,
},
["Cancel Aura: Hunting Inquisitor 08 [DNT]"] = {
310511,
},
["Cancel Aura: Hunting Inquisitor 09 [DNT]"] = {
310512,
},
["Nekrostatischer Mikrokondensator"] = {
310513,
332979,
332992,
339564,
},
["Cancel Aura: Hunting Inquisitor 10 [DNT]"] = {
310514,
},
["Hydrodynamische Beschleuniger"] = {
310515,
},
["9.0 Engineering - Modified Crafting Reagent 03"] = {
310516,
},
["9.0 Engineering - Modified Crafting Reagent 04"] = {
310517,
},
["Handvoll Laestritbolzen"] = {
310522,
},
["9.0 Professions - REUSE ME"] = {
310523,
},
["Poröses Scheuermittel"] = {
310524,
},
["Zeitlich gesegnete Sprungfeder"] = {
310525,
},
["Wurmdurchsetztes Getriebe"] = {
310526,
},
["9.0 Engineering - Reagent 06"] = {
310528,
},
["9.0 Engineering - Reagent 07"] = {
310529,
},
["9.0 Engineering - Reagent 08"] = {
310532,
},
["Optischer Zielvergrößerer"] = {
310533,
321533,
321536,
330038,
},
["Infragrünes Reflexzielfernrohr"] = {
310534,
321532,
321535,
329666,
},
["Wurmlochgenerator: Schattenlande"] = {
310535,
},
["Präzisionslebenskraftumkehrer"] = {
310536,
},
["Ingenieurskunst der Schattenlande"] = {
310539,
310542,
},
["Stapel des Ersten Alkorn"] = {
310551,
},
["Naturgleichgewichtsstapel beginnen"] = {
310553,
310558,
310569,
},
["Dunmira Schaden zufügen"] = {
310559,
},
["Alkornzersetzung"] = {
310560,
312863,
},
["Gemurmel von Verrat"] = {
310561,
310563,
},
["Azeroths Strahlen"] = {
310564,
310565,
314819,
316271,
318741,
318744,
318761,
318762,
318763,
318764,
319258,
},
["Stapel der Ältesten Dunmira"] = {
310566,
},
["Verraten"] = {
310567,
},
["Aspirantentablett tragen"] = {
310568,
328840,
338429,
358517,
358539,
},
["[DNT] Heal Dunmira"] = {
310570,
},
["[DNT] Damage Alkorn"] = {
310571,
},
["Cancel All \"Balance of Nature\" Auras"] = {
310572,
312822,
},
["Cancel All Deterioration Auras"] = {
310575,
},
["[DNT] Cancel In Pod Choice Vehicle"] = {
310577,
},
["[DNT] Kill Credit: Prepare the Forge"] = {
310585,
324946,
},
["Cosmetic Cloak"] = {
310587,
},
["Summon Soul [DNT]"] = {
310589,
310628,
311777,
311788,
311878,
},
["Cosmetic - Ardenweald Druid State [DNT]"] = {
310590,
},
["Wachsamer Beschützer"] = {
310592,
310595,
310597,
310599,
310600,
310601,
310602,
},
["[DNT] Raw Material Visual"] = {
310598,
},
["[DNT] Commune with Tirna Vaal"] = {
310612,
},
["Verschmähtenverkleidung"] = {
310616,
},
["Ping Soul Guardians [DNT]"] = {
310618,
},
["Toxischer Boden"] = {
310619,
1283281,
1283283,
1283290,
1287125,
1287133,
1287165,
1312792,
1312796,
1312797,
1314193,
},
["Reverse Cast: Ritual Beam [DNT]"] = {
310621,
311995,
},
["Mit Tirna Vaal Zwiesprache halten"] = {
310622,
310624,
},
["Absolution erteilen"] = {
310623,
312036,
313783,
321719,
325040,
325560,
329336,
346080,
},
["Cancel: Soul Ward [DNT]"] = {
310625,
},
["Reverse Cast: Summon Soul [DNT]"] = {
310626,
},
["Konstruktteil tragen"] = {
310630,
312488,
312589,
319398,
319399,
},
["Aspirantentablett mit Spule tragen"] = {
310632,
},
["Stoff tragen"] = {
310634,
},
["[DNT] Stack Test"] = {
310636,
},
["[DNT] Kill Credit: Aura Stacks"] = {
310637,
},
["Schmiedehitze"] = {
310638,
},
["Animawoge"] = {
310639,
323373,
331997,
},
["[DNT] Low Heat Warning"] = {
310641,
},
["[DNT] High Heat Warning"] = {
310642,
},
["[DNT] Anima Surge"] = {
310645,
},
["Brennstoff hinzufügen"] = {
310646,
},
["Abzug öffnen"] = {
310647,
},
["Hitze ablassen"] = {
310648,
310649,
},
["[DNT] All Dialogue Cooldown"] = {
310650,
},
["[DNT] Forge Heat Area Restriction"] = {
310651,
},
["Bound Soul [DNT]"] = {
310652,
316770,
317279,
317280,
318404,
319576,
329361,
344901,
346745,
350912,
351354,
},
["Skarabäen beschwören"] = {
310654,
},
["Ersten Alkorn beleben"] = {
310655,
},
["Backup Credit"] = {
310657,
342424,
1242169,
},
["Älteste Dunmira beleben"] = {
310658,
},
["Soul Ritual: Soul to Well [DNT]"] = {
310661,
316885,
325557,
},
["Köder für verlorene Seelzungen"] = {
310663,
331688,
},
["Köder für schillernde Stachelmakrelen"] = {
310664,
331692,
},
["Köder für Silberkiemenhechte"] = {
310665,
331690,
},
["Köder für Pockengrätenfische"] = {
310666,
331695,
},
["Köder für Stachelflossenpiranhas"] = {
310667,
331699,
},
["Köder für elysische Thaden"] = {
310668,
331698,
},
["Gewundene Angelrute"] = {
310669,
},
["[DNT] Just Right Warning"] = {
310673,
},
["Die Mittlerangel - Köderaura"] = {
310674,
},
["Angeln der Schattenlande"] = {
310675,
310676,
},
["Feenstaub verstreuen"] = {
310677,
},
["[DNT] Cosmetic - Periodic Explosion"] = {
310678,
},
["Schädelgurt"] = {
310679,
},
["[DNT] Armor Piece Cosmetic"] = {
310683,
},
["[DNT] Event Interrupt"] = {
310684,
},
["[DNT] Kill Credit: Assist Forgelite"] = {
310685,
},
["Transform [DNT]"] = {
310686,
400593,
431566,
465540,
467096,
},
["Ruhig bleiben"] = {
310687,
},
["Verkommene Rückwandlung"] = {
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
["Ergreifende Flammen"] = {
310690,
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
["Aspirantentablett mit Animakugel tragen"] = {
310702,
},
["Summon Abomination - Visual"] = {
310707,
},
["Carry Me Away [DNT]"] = {
310716,
},
["Abomination - Ride V2"] = {
310717,
},
["Abomination - Ride V3"] = {
310718,
},
["Abomination - Ride V4"] = {
310719,
},
["Eliteauslöschung"] = {
310720,
312456,
472241,
1215782,
1215783,
},
["Demütiger Segen"] = {
310722,
},
["Anima entreißen"] = {
310724,
},
["Abomination - Sniff V2"] = {
310725,
},
["Abomination - Sniff V3"] = {
310726,
},
["Abomination - Sniff V4"] = {
310727,
},
["Trapped Soul [DNT]"] = {
310729,
},
["Abomination - DPS V2"] = {
310730,
},
["Abomination - DPS V3"] = {
310731,
},
["Abomination - DPS V4"] = {
310732,
},
["Abomination - Tank V2"] = {
310734,
},
["Abomination - Tank V3"] = {
310735,
},
["Abomination - Tank V4"] = {
310736,
},
["Summon Abomination - Reset"] = {
310742,
},
["Erinnerung betrachten"] = {
310743,
315330,
},
["Der Meister der Lügen"] = {
310747,
},
["Teufelswaren"] = {
310751,
310759,
},
["Teleport: Durotar"] = {
310752,
},
["Schriftrollen auf Tablett tragen"] = {
310757,
},
["[DNT] Challenge Aspirant 01"] = {
310760,
},
["[DNT] Challenge Aspirant 02"] = {
310761,
},
["Phiole voll ätzendem Glibber"] = {
310763,
},
["Verkommene Ernte"] = {
310765,
327016,
},
["Anrufung der Tiefe"] = {
310766,
},
["Uraltes Artefakt beschwören"] = {
310767,
},
["Verkleidung verfügbar"] = {
310774,
},
["Stoneborn Can Wake [DNT]"] = {
310778,
},
["Männliche Steingeborenenstatue"] = {
310782,
310978,
319098,
329351,
},
["Spiegelbildaura"] = {
310787,
},
["Abomination - Visual - Extra - Crown"] = {
310789,
},
["Generic Ride Aura Seat 1 with Flight"] = {
310791,
},
["Abomination - Visual - Extra - Gas"] = {
310802,
},
["Andiras Geduld"] = {
310805,
328074,
},
["Abomination - Visual - Extra - Arrows"] = {
310810,
},
["Abomination - Visual - Prop - Green Doll"] = {
310811,
},
["Das Spiel läuft"] = {
310812,
},
["Mit Euch macht das keinen Spaß!"] = {
310813,
},
["Abomination - Visual - Extra - Bugs"] = {
310815,
},
["Keeping Conversation"] = {
310816,
},
["Richtige Reaktion"] = {
310820,
},
["Abomination - Visual - Prop - Skull Protector"] = {
310824,
},
["Funkenreaktor"] = {
310827,
},
["Abomination - Visual - Extra - Impaled Skull"] = {
310828,
},
["Desorientierender Stich"] = {
310830,
},
["Abomination - Visual - Extra - Papers"] = {
310831,
},
["Dunkler Dolch"] = {
310834,
},
["Geladene Waffen"] = {
310835,
},
["Schattenmesserfächer"] = {
310836,
},
["Void Trap Ping"] = {
310837,
},
["Dunkler Schwung"] = {
310838,
},
["Klagelied aus der Tiefe"] = {
310839,
310840,
},
["Dunkler Schmetterschlag"] = {
310845,
},
["Solarsphäre"] = {
310849,
},
["Vertikaler Wolkenring"] = {
310850,
},
["[DNT] Feign Death - Azerite Shards"] = {
310853,
},
["Faun beschwören"] = {
310854,
310867,
313367,
313368,
},
["Spulenträger"] = {
310857,
},
["[DNT] Kill Credit: First Cleansing Completed"] = {
310858,
},
["[DNT] Magni Teleport Out"] = {
310859,
},
["[DNT] Kill Credit: Vesper of Clarity"] = {
310860,
},
["[DNT] Kill Credit: Reflect on Life"] = {
310861,
},
["[DNT] Kill Credit: Don the Vestments"] = {
310862,
},
["Ritualgewänder der Kyrianer"] = {
310863,
314669,
},
["Glocke geläutet"] = {
310864,
},
["Abomination - Visual - Extra - Collector Dash"] = {
310865,
},
["Schleierstoffsandalen"] = {
310869,
},
["Schleierstoffrobe"] = {
310870,
},
["Schleierstoffcape"] = {
310871,
},
["Schleierstofffäustlinge"] = {
310872,
},
["Schleierstoffkapuze"] = {
310873,
},
["Schleierstoffhose"] = {
310874,
},
["Schleierstoffschiftung"] = {
310875,
},
["Schleierstoffgürtel"] = {
310876,
},
["Schleierstoffarmschienen"] = {
310877,
},
["Gramschleiersandalen"] = {
310878,
332030,
332065,
338997,
350378,
},
["Gramschleierrobe"] = {
310879,
332031,
332066,
338996,
},
["Gramschleiercape"] = {
310880,
332032,
332067,
338995,
},
["Gramschleierfäustlinge"] = {
310881,
332033,
332068,
338998,
},
["Gramschleierkapuze"] = {
310882,
332034,
332069,
339000,
},
["Gramschleierhose"] = {
310883,
332035,
332070,
339001,
},
["Gramschleierschiftung"] = {
310884,
332036,
332071,
339002,
},
["Gramschleiergürtel"] = {
310885,
332037,
332072,
339003,
},
["Gramschleierarmschienen"] = {
310886,
332038,
332073,
339004,
},
["Schattengarnfußlappen"] = {
310896,
},
["Schattengarntunika"] = {
310897,
},
["Schattengarnumhang"] = {
310898,
},
["Schattengarnhandlappen"] = {
310899,
},
["Schattengarngugel"] = {
310900,
},
["Schattengarnhose"] = {
310901,
},
["Schattengarnmantel"] = {
310902,
},
["Schattengarnkordel"] = {
310903,
},
["Schattengarnmanschetten"] = {
310904,
},
["Schwerer Schleierstoffverband"] = {
310923,
},
["Schleierstoffverband"] = {
310924,
},
["Beutel des Handwerkers"] = {
310933,
332684,
},
["Zauberfadenverzauberung 01"] = {
310941,
310946,
},
["Zauberfadenverzauberung 02"] = {
310942,
310947,
},
["Zauberfadenverzauberung 03"] = {
310943,
310948,
},
["Schneiderei der Schattenlande"] = {
310949,
310950,
},
["Schmetterlingsfreund"] = {
310953,
},
["Permanentes Totstellen (Gebunden, Sitzen)"] = {
310955,
},
["Periodic: Cast Missile [DNT]"] = {
310970,
312025,
354470,
},
["Missile: Summon Manifestation [DNT]"] = {
310972,
312026,
354471,
},
["Äthererweckung"] = {
310974,
310975,
},
["Summon Manifestation [DNT]"] = {
310977,
312027,
354472,
},
["Vomitiv"] = {
310979,
},
["Zufälliger Schlundkram"] = {
310981,
310982,
},
["Twigins Flügel"] = {
310988,
310989,
310993,
337699,
337700,
341685,
347904,
},
["Hier stehen"] = {
310990,
1269335,
},
["Cosmetic - ChannelCastOmni Breakable (Revendreth Anima)"] = {
310991,
},
["Twigins Gleiten"] = {
310994,
310997,
343514,
},
["Stuhl tragen"] = {
310995,
},
["Twigins Landung"] = {
310996,
},
["Korbfalle ausgelöst"] = {
310998,
311771,
},
["Wig'nit beschwören"] = {
310999,
311006,
323307,
323308,
},
["~Carry Relics With Kneeling"] = {
311001,
},
["Cosmetic - Hold Candelabra (Dredger)"] = {
311009,
},
["Discussion Credit"] = {
311011,
311012,
},
["Monströse Eruption"] = {
311014,
311015,
311016,
},
["Geistereichhörnchen beschwören"] = {
311022,
311024,
328233,
},
["[DNT] Unused"] = {
311026,
321983,
375702,
},
["Seuchenarzt"] = {
311033,
},
["Unausgesprochene Dankbarkeit"] = {
311035,
},
["[DNT] Summon Malfunctioning Gatamatos"] = {
311038,
},
["In den Wahnsinn treiben"] = {
311041,
},
["[DNT] Force Cast Meditation"] = {
311044,
},
["Geisterotter beschwören"] = {
311047,
311048,
},
["Baden"] = {
311049,
314756,
},
["Standhafte Verteidigung"] = {
311052,
311073,
},
["Eintreffen"] = {
311053,
},
["Geisterkatze beschwören"] = {
311055,
311056,
},
["Maw Cosmetic"] = {
311057,
313045,
326326,
347433,
},
["Schimmerstaubbedeckt"] = {
311058,
},
["Geistereule beschwören"] = {
311059,
311060,
},
["Korb untersuchen"] = {
311062,
},
["[DNT] Soul Mirror Cover"] = {
311063,
},
["[DNT] Trigger 01"] = {
311064,
},
["[DNT] Credit Ping"] = {
311067,
},
["Tiefe Besinnung"] = {
311068,
311077,
311079,
},
["Begraben"] = {
311069,
311080,
331225,
395798,
},
["[DNT] Summon Wave 01 Creature"] = {
311070,
},
["Rasender Sturmlauf"] = {
311074,
311081,
311084,
},
["[DNT] Summon Wave 02 Creature"] = {
311076,
},
["[DNT] Trigger 02"] = {
311078,
},
["[DNT] Trigger 03"] = {
311082,
},
["Kyrianer"] = {
311083,
321076,
341774,
},
["Überwältigende Klarheit"] = {
311085,
},
["Cancel and Cleanup conversations [DNT]"] = {
311087,
},
["Gorm begraben"] = {
311088,
},
["Kuppelsteuerung"] = {
311089,
318797,
318800,
},
["Kondensierende Leere"] = {
311091,
311097,
311098,
},
["Ping Squirrel"] = {
311092,
326677,
},
["Wandhaftung"] = {
311096,
312354,
},
["Gorm begraben abbrechen"] = {
311100,
},
["Alle Geisterbeschwörungen abbrechen"] = {
311101,
},
["[DNT] Magni Teleport In"] = {
311102,
},
["Gespinstschnüre"] = {
311107,
},
["Ammi Conversation"] = {
311108,
},
["Tanzzwang"] = {
311113,
311773,
},
["Twigins Flügelstoß"] = {
311115,
},
["Geisterotter gerade gerettet"] = {
311118,
},
["Geisterkatze gerade gerettet"] = {
311119,
},
["Geistereule gerade gerettet"] = {
311120,
},
["Runenschwur"] = {
311125,
},
["Hof des Winters"] = {
311126,
},
["Sündensturz"] = {
311127,
},
["[DNT] Ping - Sanctuary RP"] = {
311128,
},
["Beruhigende Energie"] = {
311129,
},
["Animablitz"] = {
311133,
318221,
318223,
319296,
319297,
323538,
324526,
327014,
328601,
336768,
343622,
362383,
364236,
364241,
},
["Cosmetic - Pouring Liquid"] = {
311134,
316196,
},
["Gatamatos ist nahe"] = {
311135,
311157,
347859,
},
["Traumfänger untersuchen"] = {
311136,
},
["Animastärkung"] = {
311137,
},
["Animaregeneration"] = {
311138,
326540,
330775,
330937,
345563,
},
["Kill Credit: Dreamcatcher Filled"] = {
311140,
},
["Periodic - Credit for filling Dreamcatcher"] = {
311141,
},
["[DNT] Dismiss Gatamatos"] = {
311142,
},
["Cadence Conversation"] = {
311146,
},
["Gruppe 1 Unterhaltung"] = {
311147,
},
["Sturmgeheul"] = {
311148,
311149,
311155,
436420,
436421,
},
["Gruppe 2 Unterhaltung"] = {
311150,
},
["Gruppe 3 Unterhaltung"] = {
311151,
},
["Gruppe 4 Unterhaltung"] = {
311152,
},
["Gruppe 5 Unterhaltung"] = {
311153,
},
["Alle Auswahlen löschen"] = {
311154,
},
["[DNT] Summon Gatamatos"] = {
311156,
347860,
},
["Alptraumhafte Regeneration"] = {
311161,
},
["Mutter der Schlangen"] = {
311164,
311165,
311169,
311170,
311171,
},
["Verschnörkelter Stuhl"] = {
311174,
311175,
},
["Blick in die Unendlichkeit"] = {
311176,
314118,
314125,
},
["Animaerfüllt"] = {
311179,
},
["Verteidiger von Torghast"] = {
311180,
},
["Spiegelteleport: Redelavturm"] = {
311183,
},
["Atem der Sterbenden"] = {
311185,
311186,
311187,
311188,
},
["Cosmetic - ChannelCastOmni Breakable (Venthyr - Sinstone + Anima)"] = {
311191,
},
["Elysische Macht"] = {
311193,
357996,
364930,
},
["Sündenstein 1 tragen"] = {
311196,
},
["Bringt mich zur Stadt Mechagon"] = {
311204,
},
["Hoch lebe der König!"] = {
311208,
},
["Vereinte Kräfte"] = {
311210,
311211,
311212,
311213,
311304,
311306,
313643,
},
["Inspirierender Funke"] = {
311214,
311215,
311216,
311217,
},
["Teleport: N'Zoth (Schlachtzug)"] = {
311219,
},
["Ring der Läuterung"] = {
311224,
311226,
},
["Teleport: Furorion"] = {
311227,
},
["Teleport: Ma'ut"] = {
311228,
},
["Konfiszieren..."] = {
311229,
},
["Teleport: Prophet Skitra"] = {
311230,
},
["Leitkugel"] = {
311231,
},
["Teleport: Ka'zir und Tek'ris"] = {
311232,
},
["Teleport: Dunkle Inquisitorin Xanesh"] = {
311233,
},
["Teleport: Vexiona"] = {
311234,
},
["Teleport: Shad'har der Unersättliche"] = {
311235,
},
["Teleport: Il'gynoth, die Wiedergeborene Verderbnis"] = {
311236,
},
["Teleport: Ra-den der Entweihte"] = {
311237,
},
["Teleport: Drest'agath"] = {
311238,
},
["Teleport: Panzer von N'Zoth"] = {
311239,
},
["Teleport: Verstand von N'Zoth"] = {
311240,
},
["Lebhafte Eier"] = {
311242,
},
["[DNT] Cosmetic Area Trigger"] = {
311243,
},
["Guiding Orb Despawn Summons"] = {
311244,
},
["Kalisthenes Anmut"] = {
311245,
},
["[DNT] Placeholder RP Ping"] = {
311246,
},
["Phiole der Selbstbewahrung"] = {
311248,
},
["Placeholder: Covenent Ability"] = {
311251,
},
["Anima entzogen"] = {
311253,
311298,
319895,
},
["Coilhead Kill"] = {
311254,
},
["Eier ausschlüpfen lassen"] = {
311255,
},
["Kill Credit: Dreamcatcher Reached"] = {
311263,
},
["Gerufen aus den Tiefen"] = {
311266,
},
["Zertifikat des Forschers"] = {
311270,
},
["Energie werfen"] = {
311271,
},
["Befallene Leiche"] = {
311275,
},
["Verräterisches Schreiben"] = {
311276,
},
["Ätherregeneration"] = {
311277,
},
["Animafass tragen"] = {
311278,
311286,
},
["Mit Anima bestäuben"] = {
311281,
311282,
311283,
311284,
313090,
},
["Jenafur"] = {
311289,
},
["Bastionsmonstrosität"] = {
311290,
343929,
},
["Vespertotem"] = {
311293,
312955,
324386,
324519,
324520,
324522,
324549,
356790,
356791,
375956,
375961,
375962,
375963,
375964,
375973,
},
["[DNT] Broken Effect"] = {
311294,
},
["Warteschlange für die Dunkelküste (Heroisch)"] = {
311301,
},
["[DNT] Broken Floor"] = {
311307,
},
["Stärke des Wächters"] = {
311308,
311309,
311310,
311311,
},
["Inversion: Von Schatten verfolgt"] = {
311312,
},
["[DNT] Summon Tentacle"] = {
311313,
},
["Conversation: Sitting"] = {
311319,
},
["Todesstöße"] = {
311320,
311321,
441824,
441825,
441827,
},
["Verfluchtes Spalten"] = {
311323,
},
["Klicken"] = {
311324,
},
["Muster der Qualen"] = {
311330,
311334,
311335,
311336,
311395,
},
["Warteschlange für die Schlacht um die Dunkelküste (Heroisch)"] = {
311337,
311341,
},
["Höllenhundverwandlung"] = {
311346,
311347,
311350,
311352,
311356,
311357,
},
["[DNT] Tentacle Death"] = {
311351,
311353,
},
["Gunns Blumenkrone"] = {
311354,
},
["Void Realm Phase In"] = {
311358,
},
["Bienenreittier erhalten"] = {
311359,
},
["Befehligen"] = {
311360,
},
["Kill Credit: Eat the Grand Feast"] = {
311365,
},
["Berührung des Verderbers"] = {
311367,
311401,
},
["Parallele Ausrichtung"] = {
311371,
311372,
},
["[DNT] Generic - Flying Kyrian Beam Channel"] = {
311374,
336607,
},
["[DNT] Generic - Flying Kyrian Channel Omni"] = {
311375,
},
["[DNT] Generic - Flying Kyrian Channel Directed"] = {
311376,
},
["[DNT] Collapsing"] = {
311377,
311379,
},
["Zwielichtemanationen"] = {
311378,
311380,
},
["Kill Credit: Calibrated Mawstone Used"] = {
311381,
},
["Leerenschere"] = {
311382,
1266715,
1266718,
},
["Synchronisiert..."] = {
311384,
},
["Quastenblütenpulver werfen"] = {
311385,
},
["Kollabieren"] = {
311387,
311565,
311620,
420207,
465547,
},
["Wahnsinn: Entomophobie"] = {
311389,
311390,
311521,
311524,
311525,
311526,
311527,
},
["[DNT] Channel Anima"] = {
311391,
311393,
},
["Auslass"] = {
311394,
1235313,
},
["Statischer Draht: Strahl"] = {
311396,
},
["[DNT] Shock"] = {
311397,
},
["Rasendes Blut"] = {
311402,
},
["Umbraltinte"] = {
311405,
},
["Leuchtende Tinte"] = {
311406,
},
["Kodex der jüngst Verschiedenen"] = {
311408,
},
["Vertrag: Die Aufgestiegenen"] = {
311409,
311458,
},
["Vertrag: Die Wilde Jagd"] = {
311410,
311459,
},
["Vertrag: Die Unvergängliche Armee"] = {
311411,
311460,
},
["Vertrag: Hof der Ernter"] = {
311412,
311457,
},
["Massenmahlung - Todesblüte"] = {
311413,
},
["Massenmahlung - Wachtfackel"] = {
311414,
},
["Massenmahlung - Witwenblüte"] = {
311415,
},
["Massenmahlung - Markwurzel"] = {
311416,
},
["Massenmahlung - Ruhmesstieg"] = {
311417,
},
["Massenmahlung - Nachtschatten"] = {
311418,
},
["Schriftstück der Grabräuberei"] = {
311423,
311649,
311650,
},
["Kodex des ausgeglichenen Gemüts"] = {
311424,
324028,
324029,
},
["Foliant des ausgeglichenen Gemüts"] = {
311425,
321923,
},
["Dunkelmond-Karte des Todes"] = {
311441,
},
["[DNT] [REUSE ME] [MTMM]"] = {
311443,
},
["Unbeugsamkeitskartenset"] = {
311444,
},
["Vantusrune: Schrillschwinge"] = {
311445,
311500,
},
["Vantusrune: Hungernder Zerstörer"] = {
311446,
311501,
},
["Vantusrune: Konstrukteur Xy'mox"] = {
311447,
311502,
367123,
367124,
},
["Vantusrune: Rettung des Sonnenkönigs"] = {
311448,
311503,
},
["Vantusrune: Lady Inerva Dunkelader"] = {
311449,
311504,
},
["Vantusrune: Der Rat des Blutes"] = {
311450,
311505,
},
["Vantusrune: Schlickfaust"] = {
311451,
311506,
},
["Vantusrune: Generäle der Steinlegion"] = {
311452,
311507,
},
["Vantusrune: Schloss Nathria"] = {
311453,
311685,
},
["CC Soul Flay Creature Cosmetics"] = {
311455,
},
["Tosende Explosion"] = {
311456,
},
["Schriftstück fremdartiger Seelenstärke"] = {
311461,
},
["Schriftstück fremdartiger Schlachtrufe"] = {
311462,
},
["Schriftstück fremdartiger Intelligenz"] = {
311463,
},
["Fäulnisass"] = {
311464,
},
["Fäulniszwei"] = {
311465,
},
["Fäulnisdrei"] = {
311466,
},
["Fäulnisvier"] = {
311467,
},
["Fäulnisfünf"] = {
311468,
},
["Fäulnissechs"] = {
311469,
},
["Fäulnissieben"] = {
311470,
},
["Fäulnisacht"] = {
311471,
},
["Rastass"] = {
311474,
},
["Rastzwei"] = {
311475,
},
["Rastdrei"] = {
311476,
},
["Rastvier"] = {
311477,
},
["Rastfünf"] = {
311478,
},
["Rastsechs"] = {
311479,
},
["Rastsieben"] = {
311480,
},
["Rastacht"] = {
311481,
},
["Gierass"] = {
311483,
},
["Gierzwei"] = {
311484,
},
["Gierdrei"] = {
311485,
},
["Giervier"] = {
311486,
},
["Gierfünf"] = {
311487,
},
["Giersechs"] = {
311488,
},
["Giersieben"] = {
311489,
},
["Gieracht"] = {
311490,
},
["Gieriges Tempo"] = {
311491,
},
["Unbeugsamkeitsass"] = {
311492,
},
["Unbeugsamkeitszwei"] = {
311493,
},
["Unbeugsamkeitsdrei"] = {
311494,
},
["Unbeugsamkeitsvier"] = {
311495,
},
["Unbeugsamkeitsfünf"] = {
311496,
},
["Unbeugsamkeitssechs"] = {
311497,
},
["Unbeugsamkeitssieben"] = {
311498,
},
["Unbeugsamkeitsacht"] = {
311499,
},
["Blut gerinnen"] = {
311508,
},
["Explosion des geronnenen Blutes"] = {
311509,
},
["[DNT] Germinating Spore"] = {
311514,
},
["Drückt auf den Schalter!"] = {
311519,
},
["Alptraumhaftes Starren"] = {
311520,
311522,
311523,
},
["MekkaD beschwören"] = {
311542,
},
["Flayed Soul Creature Cosmetics"] = {
311543,
},
["Regen aus Blut"] = {
311544,
311545,
311546,
311547,
},
["Axt schwingen"] = {
311549,
343592,
343596,
343598,
343600,
343602,
},
["Fürchtet die Leere"] = {
311550,
311552,
},
["[DNT] Origination Protocol Image"] = {
311555,
},
["Wahnsinn: Wechselhafte Absichten"] = {
311557,
311560,
},
["Wechselhafte Absichten"] = {
311558,
311631,
311638,
},
["[DNT] Summon Minos Mobs"] = {
311559,
},
["[DNT] Summon Nikolon"] = {
311566,
351247,
},
["[DNT] Dummy Ping - Leave Area Trigger"] = {
311567,
},
["[DNT] Dummy Ping - Enter Area Trigger"] = {
311569,
},
["Mekkadrill aufwecken"] = {
311573,
},
["Monströses Spalten"] = {
311574,
},
["Beschädigtes Organ"] = {
311577,
},
["Eingeladen"] = {
311578,
},
["[DNT] Personal Phase"] = {
311580,
315286,
321154,
350822,
},
["[DNT] Instantly Despawn Personal Phase"] = {
311582,
},
["[DNT] Force Nearby Players to Send Event"] = {
311585,
311588,
311590,
},
["[DNT] Send Event 02"] = {
311586,
},
["[DNT] Send Event 03"] = {
311587,
},
["[DNT] Send Event 04"] = {
311589,
},
["Void Orb Stalker Visual"] = {
311591,
},
["Leerenkugelstrahl"] = {
311592,
},
["[DNT] Attack of the Dark Kyrian RTC - FTB"] = {
311593,
},
["Gefäß der verstörenden Visionen"] = {
311594,
311597,
311599,
313708,
313710,
},
["[DNT] Attack of the Dark Kyrian RTC"] = {
311595,
},
["Manifestierte Visionen"] = {
311600,
},
["[DNT] Formation Selection"] = {
311601,
311604,
311605,
},
["Kill Credit -Latchpick Looted"] = {
311607,
},
["Kill Credit - Lens Looted"] = {
311608,
},
["Psychus erschaffen"] = {
311609,
},
["Mind's Eye Stalker Transform"] = {
311610,
},
["Die Nekropole vorstellen"] = {
311611,
323907,
},
["Abomination - Visual - Extra - Flies"] = {
311612,
},
["Abomination - Visual - Prop - Pirate Flag"] = {
311613,
},
["Abomination - Visual - Prop - Top Hat"] = {
311614,
},
["Abomination - Visual - Prop - Dash's Pack"] = {
311615,
},
["Erweiterungsauswahl - Allianz"] = {
311616,
},
["Entschlüsselungslinse"] = {
311617,
311618,
311640,
},
["Teleport: Geistiges Auge"] = {
311621,
},
["Brennender Strom"] = {
311623,
311624,
311627,
},
["Rastkartenset"] = {
311625,
333812,
},
["Unbeugsamkeitskartenset herstellen"] = {
311626,
},
["Gierkartenset herstellen"] = {
311628,
},
["Fäulniskartenset"] = {
311629,
},
["Schweren Sack Münzen werfen"] = {
311630,
311635,
},
["Schwerer Sack Münzen"] = {
311633,
311644,
},
["Mysteriöses Auge"] = {
311636,
321044,
},
["Schreckenswind"] = {
311639,
1258174,
1260720,
},
["Massensondierung von Sinvyr"] = {
311952,
},
["Kill Credit: All Gorm Burrows Collapsed"] = {
311642,
},
["Zu Faols Ruheplatz zurückkehren"] = {
311643,
},
["Insigne der Rajani"] = {
311646,
},
["Insigne des Abkommens von Uldum"] = {
311647,
},
["Schwärmender Nebel"] = {
311648,
311730,
312546,
337043,
},
["Läuterungsstein"] = {
311651,
},
["Reparaturfokus"] = {
311653,
},
["Gormmatriarchin beschwören"] = {
311658,
312446,
},
["Im Ganzen verschlungen"] = {
311659,
},
["Ankunft der Gormmatriarchin"] = {
311662,
},
["Cosmetic - Hold Lantern - Breakable (Venthyr)"] = {
311665,
},
["Cancel Shortcut Summon (DNT)"] = {
311669,
344030,
397930,
},
["Shortcut Summon (DNT)"] = {
311671,
311779,
311874,
344033,
397926,
},
["Cancel Vehicle Shortcut (DNT)"] = {
311673,
344031,
397929,
},
["Seuchengeborener Schleim"] = {
311675,
311676,
312833,
},
["Drachenunterstützung"] = {
311677,
397924,
},
["Teleportschriftrolle zum Nexus"] = {
311678,
},
["Cultist Boss - Arena Visuals"] = {
311679,
},
["Schriftrolle des Tirisfallagers"] = {
311681,
},
["Suche befehligen"] = {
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
["Runenwächter"] = {
311683,
311693,
},
["Rune Visual Zap"] = {
311684,
},
["Seelenhütersäule"] = {
311688,
},
["Seelenhüterspitze"] = {
311689,
},
["Himmelssprung nach Tirisfal"] = {
311694,
311695,
},
["Befehlsgitter installieren"] = {
311702,
},
["Schriftrolle von Darrowehr"] = {
311703,
},
["Schriftrolle des Dämmerwalds"] = {
311704,
311709,
},
["Anweisen..."] = {
311710,
},
["Schriftrolle der Verwüsteten Lande"] = {
311711,
311800,
},
["Schriftrolle des Waldes von Elwynn"] = {
311712,
},
["Wiederverwertete Seuche"] = {
311713,
},
["Kill Credit - 1st Portal"] = {
311717,
321816,
},
["Die Stadt erobern"] = {
311718,
},
["Eskorte fehlgeschlagen"] = {
311719,
},
["Abomination - Visual - Prop - Tea Table"] = {
311720,
},
["Seuchenabfall"] = {
311723,
},
["Schlachtfeldbelobigung"] = {
311724,
},
["Elixier gewähren"] = {
311725,
},
["Fly to Shield Hill (DNT)"] = {
311728,
311729,
},
["Shield Hill Teleport (DNT)"] = {
311737,
},
["Ride Hippogryph (DNT)"] = {
311740,
311741,
311742,
311751,
},
["Zu Uthers Grabmal zurückkehren"] = {
311749,
},
["Empowered Flying [DNT]"] = {
311752,
},
["Empowered Flying - Moving Fast [DNT]"] = {
311753,
},
["Verfolgung aus"] = {
311754,
311968,
},
["Verfolgung ein"] = {
311755,
311971,
},
["Warnung: Rumoren"] = {
311757,
},
["Trap Self [DNT]"] = {
311762,
317352,
319710,
319929,
},
["Haus Dornfluch"] = {
311768,
},
["Geistige Genesung"] = {
311776,
},
["Haus Primula"] = {
311781,
},
["Haus Dunkelader"] = {
311782,
},
["Haus Sauerwein"] = {
311783,
},
["Haus Dämmermoor"] = {
311784,
},
["Haus Sündzahn"] = {
311785,
},
["Maden auskippen"] = {
311786,
},
["Twigin's Vehicle One Enter"] = {
311787,
},
["Schrumpfen und wieder wachsen (1 Sek.)"] = {
311790,
},
["Bewegungsaura von Daisy"] = {
311793,
},
["Twigin's Ride Aura"] = {
311795,
},
["Anklägerin verlässt die Gruft"] = {
311797,
},
["Schriftrolle von Karazhan"] = {
311798,
},
["Made beschwören"] = {
311799,
},
["Hilfreicher Rat"] = {
311801,
311802,
311803,
},
["[DNT] Summon Andira"] = {
311804,
312096,
},
["Hört die Ankündigung"] = {
311817,
},
["Gormmatriarchin zurückgeschlagen"] = {
311821,
312654,
312673,
},
["Beute des verderbten Herausforderers"] = {
311822,
311823,
311824,
311825,
311826,
},
["Gormmatriarchin verfolgen"] = {
311827,
311965,
},
["Regelmäßige Agonieweltstatusprüfung"] = {
311828,
},
["80% Gesundheit"] = {
311833,
},
["70% Gesundheit"] = {
311834,
},
["60% Gesundheit"] = {
311835,
},
["Beute des verderbten Kämpfers"] = {
311838,
311839,
311840,
311841,
311842,
},
["FX Test Spell"] = {
311843,
},
["Beute des verderbten Rivalen"] = {
311844,
313403,
313405,
313407,
313411,
},
["Andira ist nahe"] = {
311846,
312097,
},
["Die Kerzen am Brennen halten"] = {
311847,
},
["Reinheitskrug"] = {
311850,
311851,
},
["Erazmin beschwören"] = {
311854,
},
["Stadtschlachtzugstrupp"] = {
311855,
},
["Kornkammerkrug"] = {
311857,
311858,
},
["Vielseitiger Juwelenverbund"] = {
311859,
},
["Beute der verderbten Elite"] = {
311860,
},
["Jadekrug"] = {
311861,
311862,
},
["Tödlicher Juwelenverbund"] = {
311863,
},
["Meisterlicher Juwelenverbund"] = {
311864,
},
["Spiegelnder Juwelenverbund"] = {
311865,
},
["Vielseitige Juwelendublette"] = {
311866,
},
["Kantige Juwelendublette"] = {
311867,
},
["Tödliche Juwelendublette"] = {
311868,
},
["Meisterliche Juwelendublette"] = {
311869,
},
["Belebende Juwelendublette"] = {
311870,
325492,
},
["Spiegelnde Juwelendublette"] = {
311871,
},
["Li Lis Drachen beschwören"] = {
311873,
},
["9.x Jewelcrafting - Cut Prim Stat Gem - STR"] = {
311875,
},
["9.x Jewelcrafting - Cut Prim Stat Gem - AGI"] = {
311876,
},
["9.x Jewelcrafting - Cut Prim Stat Gem - INT"] = {
311879,
},
["Tödliches Laestritband"] = {
311880,
},
["Spiegelndes Laestritband"] = {
311881,
},
["Meisterliches Laestritband"] = {
311882,
},
["Vielseitiges Laestritband"] = {
311883,
},
["Tödlicher Sinvyrring"] = {
311884,
},
["Spiegelnder Oxxeinring"] = {
311885,
},
["Meisterlicher Phaedrumring"] = {
311886,
},
["Vielseitiger Soleniumring"] = {
311887,
},
["Wurfscheibenwurf"] = {
311889,
311922,
},
["Muskeln spielen lassen"] = {
311890,
},
["Bereitmachen"] = {
311891,
359626,
361416,
361468,
361647,
1227656,
},
["[DNT] Demi Lich Minigame Tracking Aura"] = {
311892,
},
["Leerenvernarbt"] = {
311893,
311912,
311986,
1244642,
},
["Remove a Stack of Demi Lich Minigame Tracking Aura"] = {
311894,
},
["Kulissen 1"] = {
311895,
},
["Trigger Remove Candle"] = {
311896,
},
["Zur Mondlichtung zurückkehren"] = {
311897,
},
["Kerze anzünden"] = {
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
1266697,
},
["Kill Credit: Gorm Matriarch Final Found"] = {
311900,
},
["Gunns Gunst"] = {
311901,
},
["Tödlicher Laestrithalsreif"] = {
311902,
},
["Spiegelnder Laestrithalsreif"] = {
311903,
},
["Meisterlicher Laestrithalsreif"] = {
311904,
},
["Vielseitiger Laestrithalsreif"] = {
311905,
},
["Tödliche Sinvyrhalskette"] = {
311906,
},
["Spiegelnde Oxxeinhalskette"] = {
311907,
},
["Meisterliche Phaedrumhalskette"] = {
311908,
},
["Vielseitige Soleniumhalskette"] = {
311909,
},
["Kulissen 2"] = {
311910,
},
["Kulissen 3"] = {
311911,
},
["Alle Seelen verschwinden lassen"] = {
311913,
},
["Fly to Mistmantle (DNT)"] = {
311917,
311918,
},
["Massensondierung von Laestrit"] = {
311948,
},
["Massensondierung von Solenium"] = {
311949,
},
["Massensondierung von Oxxein"] = {
311950,
},
["Massensondierung von Phaedrum"] = {
311951,
},
["Massensondierung von Elethium"] = {
311953,
},
["[DNT] Track Gorm Matriarch"] = {
311955,
},
["Fly to Lea Stonepaw (DNT)"] = {
311956,
311958,
},
["[DNT] Tracking Off"] = {
311961,
},
["[DNT] Tracking On"] = {
311962,
},
["Juwelierskunst der Schattenlande"] = {
311967,
311969,
},
["Alle Verfolgungen abbrechen"] = {
311974,
},
["Bound Soul: Kael'thas [DNT]"] = {
311978,
},
["Anker des Verstands"] = {
311980,
311983,
311987,
},
["Teleport To Current Target [DNT]"] = {
311982,
400070,
1314439,
1314443,
},
["Learn Zen Pilgrimage (DNT)"] = {
311988,
},
["Vision öffnen"] = {
311992,
311996,
},
["Kill Credit: Foreman Magrok confronted"] = {
311994,
},
["Erweiterungsauswahl - Horde"] = {
311997,
343923,
},
["Dorn in der Pranke"] = {
311999,
312006,
312011,
},
["Ritual Crew [DNT]"] = {
312000,
},
["Summon: The Accuser [DNT]"] = {
312002,
312074,
},
["Summon: Ritualist 1 [DNT]"] = {
312004,
},
["Summon: Ritualist 2 [DNT]"] = {
312005,
},
["Weglaufen"] = {
312007,
1271950,
1276984,
},
["Maintain Summon: Soul 3 [DNT]"] = {
312009,
},
["Summon Soul 2 [DNT]"] = {
312012,
},
["Summon Soul 3 [DNT]"] = {
312013,
},
["[DNT] Trigger Larion"] = {
312016,
},
["Dorn entfernen"] = {
312018,
},
["Maintain Summon: Soul 2 [DNT]"] = {
312020,
},
["Summon Soul 1 [DNT]"] = {
312021,
},
["Summon Soul 4 [DNT]"] = {
312022,
},
["Maintain Summon: Soul 4 [DNT]"] = {
312023,
},
["Leerenvernarbte Kröte"] = {
312029,
},
["Leerenvernarbtes Jungtier"] = {
312030,
},
["Portal zur Wandernden Insel"] = {
312037,
},
["Einen Stein tragen"] = {
312038,
344408,
},
["Treue zu Sylvanas"] = {
312041,
},
["Auf Saurfangs Seite"] = {
312042,
},
["Vereinte Horde"] = {
312043,
},
["Participating in Rituals [DNT]"] = {
312045,
},
["Q04 Complete [DNT]"] = {
312046,
},
["Stein übergeben"] = {
312047,
},
["Summon: Ritualist 3 [DNT]"] = {
312048,
},
["Nomis Jahrgang"] = {
312049,
312055,
},
["Energie liefern"] = {
312052,
},
["Clear Mekka Wake"] = {
312059,
},
["Genny aktivieren"] = {
312060,
},
["Venthyrritualistenverkleidung"] = {
312061,
312062,
312064,
},
["Feenbestrafung"] = {
312063,
},
["Venthyr Ritualist Disguise [DNT]"] = {
312065,
},
["Identität verbergen"] = {
312066,
},
["Judgment Ritual Crew [DNT]"] = {
312067,
},
["Summon: Soul [DNT]"] = {
312068,
},
["Summon: Inquisitor Traian [DNT]"] = {
312069,
},
["Summon: Judge 1 [DNT]"] = {
312070,
},
["Summon: Judge 2 [DNT]"] = {
312071,
},
["Summon: Judge 3 [DNT]"] = {
312072,
},
["Summon: Judge 4 [DNT]"] = {
312073,
},
["Q05 Complete [DNT]"] = {
312076,
},
["Abomination - Visual - Extra - Back Hooks"] = {
312081,
},
["Knochenladung"] = {
312082,
},
["[DNT] Dismiss Andira"] = {
312092,
},
["Azsharas Fesseln"] = {
312094,
},
["Bernschuss"] = {
312095,
312257,
},
["Köstliches Häppchen"] = {
312099,
312311,
312316,
458068,
},
["Kollision mit Azshara"] = {
312100,
312103,
},
["Taxi Nodes (DNT)"] = {
312112,
395968,
},
["Cancel Take City"] = {
312115,
},
["Verurteilen"] = {
312122,
317320,
317349,
317483,
317485,
317488,
317497,
326679,
326680,
330325,
330334,
331550,
334017,
337056,
339521,
1290151,
1290155,
1290156,
1290157,
},
["Fürbitte"] = {
312123,
390947,
391054,
428227,
461622,
1270818,
1270841,
},
["Die ewige Barriere"] = {
312129,
312137,
312138,
312139,
312140,
312141,
312143,
312144,
312145,
312146,
312147,
312148,
},
["Teleport zum Dach der Nekropole"] = {
312132,
},
["Teleport zum Befehlsstand der Nekropole"] = {
312134,
},
["Defekt"] = {
312142,
},
["Knochenstachel halten"] = {
312150,
},
["Ansprache angehört"] = {
312151,
},
["Combat Phase Aura Two"] = {
312152,
},
["Verbotene Transformation"] = {
312154,
},
["Kollabiertes Ego"] = {
312155,
315664,
315672,
315675,
319015,
},
["Cosmetic - Possessed Fae State"] = {
312156,
320814,
},
["Ashjra'kamas, Tuch der Entschlossenheit"] = {
312157,
312158,
312227,
312231,
312232,
312234,
317428,
},
["Bestätigen"] = {
312159,
1300654,
1300657,
},
["Ismini beschwören"] = {
312161,
313482,
},
["Mit Bomber fahren"] = {
312163,
},
["Bomber abbrechen"] = {
312164,
},
["Cancel Aura [DNT]"] = {
312167,
317759,
334038,
335739,
336817,
337941,
343992,
347100,
354515,
368153,
381892,
384635,
392829,
400567,
400828,
406568,
408020,
409543,
412763,
413362,
418470,
421185,
430701,
433994,
446653,
448081,
450159,
453360,
454716,
454858,
463692,
465542,
467126,
467871,
468404,
472577,
1214497,
1215179,
1224272,
1224292,
1224358,
1228191,
1228269,
1228270,
1228271,
1232339,
1235673,
1237161,
1240307,
1240496,
1240548,
1240752,
1241645,
1246741,
1250070,
1288971,
},
["Kern der automatisierten Wertschätzung"] = {
312169,
},
["Say Goodbye [DNT]"] = {
312170,
},
["Abbild der Hallen des Ursprungs"] = {
312171,
316265,
},
["Opened Crypt For Quest [DNT]"] = {
312172,
},
["Sühnengruften"] = {
312173,
},
["Dunkler Herzschlag"] = {
312174,
312183,
},
["[INTERNAL, DNT] Mana Full"] = {
312177,
},
["[INTERNAL, DNT] Mana None"] = {
312179,
},
["Check For Key [DNT]"] = {
312180,
312181,
},
["Twigin - Ping"] = {
312184,
},
["Destroy All Atonement Crypt Keys [DNT]"] = {
312185,
},
["Verdunkeltes Herz"] = {
312186,
},
["Twigin's Vehicle Two Enter"] = {
312187,
},
["Summon: Crypt Reward Quest [DNT]"] = {
312188,
},
["Leerenkugeleinschlag"] = {
312191,
},
["Reise mit Twigin"] = {
312192,
312195,
312238,
323349,
328070,
334617,
353176,
},
["Ritual der Furchtlosen"] = {
312193,
},
["[DNT] Flyover/Crowd Client Scene"] = {
312197,
},
["Fesseln der Unwürdigen"] = {
312202,
312940,
},
["Il'gynoths Morast"] = {
312203,
312204,
},
["Wrathion Defeated Teleport"] = {
312206,
312245,
312259,
},
["Zufällige Furcht"] = {
312207,
},
["Animaseilrutsche"] = {
312208,
312219,
312247,
312254,
312255,
312256,
325926,
325931,
327505,
327506,
334231,
334241,
334244,
334250,
334313,
334317,
334351,
334354,
334357,
334358,
334362,
334363,
334405,
334420,
334421,
334422,
334423,
335018,
335022,
344448,
344461,
344463,
344493,
346169,
},
["Ruf von N'Zoth"] = {
312210,
},
["Ein Riecher für Ärger"] = {
312215,
},
["[DNT] Fade In"] = {
312217,
319584,
1281759,
},
["Guard Defeated Credit"] = {
312221,
},
["[DNT] Leave Area Trigger"] = {
312223,
},
["Gefallene Diener: Therum Tiefenschmied"] = {
312226,
},
["Gefallene Diener: Sklavenmeister Ul'rok"] = {
312228,
},
["Gefallene Diener: Oberanführer Shaw"] = {
312229,
},
["Gefallene Diener: Magister Umbric"] = {
312230,
},
["Send Event: Build Temel [DNT]"] = {
312235,
},
["Maden beschwören"] = {
312236,
312240,
313134,
},
["Complete: Cast Other Spells [DNT]"] = {
312239,
},
["Twigin"] = {
312241,
323350,
334619,
353178,
},
["Der Nebel"] = {
312242,
},
["Bernstarre"] = {
312248,
312249,
},
["Inside Carapace (P2-P3 Right Side)"] = {
312250,
},
["Inside Carapace (P2-P3 Left Side)"] = {
312251,
},
["Rauchhülle"] = {
312266,
},
["Von Rauch erstickt"] = {
312267,
},
["Spiegel aktivieren"] = {
312270,
},
["Kill Credit - Necropolis Activated"] = {
312309,
},
["Inside Carapace (P2-P3 Center)"] = {
312312,
},
["Passive Zone Aura"] = {
312313,
},
["Control Location - Reset 1"] = {
312314,
},
["Begleiter beschwören: Grenich"] = {
312317,
},
["Begleiter beschwören: Grond"] = {
312319,
},
["Jungtierschlitzen"] = {
312320,
},
["Geißelnder Obolus"] = {
312321,
312379,
312397,
312420,
312956,
314462,
},
["Anima verdichten"] = {
312324,
312608,
312609,
312612,
},
["Leerenportalziel"] = {
312326,
},
["Unersättlich und außer Kontrolle"] = {
312329,
},
["Spiegelteleport: Haus"] = {
312330,
},
["Schleimige Rückstände"] = {
312332,
359779,
},
["Vordringender Wahnsinn"] = {
312333,
},
["Befehlskette"] = {
312334,
312335,
},
["South Voidwoken Soak"] = {
312337,
},
["Schemenessenzköder"] = {
312340,
312341,
},
["Klagender Anhänger"] = {
312342,
312343,
},
["Shared: Mirror Visuals [DNT]"] = {
312344,
},
["Spiegelteleport: Turm"] = {
312345,
},
["Explosives Geschoss"] = {
312347,
312349,
312350,
470925,
470930,
470953,
470954,
},
["König redet"] = {
312348,
},
["Voidwoken Soak Visual Area Trigger"] = {
312351,
},
["Voidwoken Soak Visuals"] = {
312352,
},
["Seelengefangen"] = {
312353,
312357,
},
["Bärengeist"] = {
312355,
},
["Dem Tode nah"] = {
312356,
1250012,
1253905,
},
["Voidwoken Soaks"] = {
312358,
},
["West Voidwoken Soak"] = {
312359,
},
["East Voidwoken Soak"] = {
312361,
},
["Trap Visuals [DNT]"] = {
312362,
315506,
},
["Spiegelteleport: Graben"] = {
312366,
},
["Spiegelteleport: Haus (vom Graben)"] = {
312369,
},
["Lager aufschlagen"] = {
312370,
315322,
315327,
1216648,
1217504,
1217505,
1217506,
1278769,
},
["Aura des Bösen"] = {
312371,
},
["Zurück zum Lager"] = {
312372,
},
["Begleiter beschwören: Fresser"] = {
312373,
},
["Betäubung aufheben"] = {
312375,
},
["Chained (Devourer) [DNT]"] = {
312377,
},
["Ping Escort"] = {
312387,
},
["Assassinen erschaffen"] = {
312389,
312391,
316929,
},
["Deckenhaftung"] = {
312395,
},
["[DNT] Ping Summon"] = {
312396,
363312,
415786,
444809,
444814,
1249103,
1249150,
1249275,
1249289,
},
["Voidwoken Soak Missile Effect"] = {
312399,
},
["Battle Pet - Generic - Jump Charge Forward [DNT]"] = {
312405,
},
["Springendes Zermalmen"] = {
312407,
312410,
1258460,
1258461,
1258462,
1258463,
1258464,
},
["Animakern"] = {
312412,
},
["Cancel Soaked Voidwoken"] = {
312416,
},
["Schleppen"] = {
312417,
356711,
},
["Seelenverschlingendes Geheul"] = {
312419,
},
["Group Conversation: Ritual 1"] = {
312421,
325566,
},
["Group Conversation: Ritual 2"] = {
312422,
325567,
},
["Kiste durchwühlen"] = {
312425,
},
["Venthyrrituale"] = {
312427,
},
["Test Blindness"] = {
312429,
},
["[DNT] Fog FX"] = {
312432,
},
["Cancel: Venthyr Ritualist Disguise [DNT]"] = {
312433,
},
["Spiegelteleport: Kathedralengruften (zu den Gruften)"] = {
312435,
},
["Kota beschwören"] = {
312437,
312439,
},
["Blick des Inquisitors"] = {
312438,
386344,
386401,
386402,
386448,
386454,
388067,
388068,
},
["Sha'lor beschwören"] = {
312440,
312441,
},
["[DNT] Override Anims"] = {
312442,
},
["[DNT] Yellow Aura"] = {
312445,
},
["[DNT] Friendly Shader + Threat Increase"] = {
312449,
359209,
},
["[DNT] Hostile Shader"] = {
312450,
},
["Im Ganzen verschlungen abbrechen"] = {
312452,
312453,
},
["Arglistige Transformation"] = {
312455,
},
["Boshafte Waffe"] = {
312457,
},
["Verbessern"] = {
312458,
},
["Wiedergewinnen"] = {
312459,
},
["Buschhaftung"] = {
312460,
},
["[DNT] Praetor Transform"] = {
312462,
},
["Escape (DNT)"] = {
312463,
325531,
},
["Steinstufe 2"] = {
312465,
},
["Cosmetic Zap Test"] = {
312471,
},
["Augententakel"] = {
312474,
},
["Blut von Ny'alotha"] = {
312485,
},
["Wiederkehrender Alptraum"] = {
312486,
},
["[DNT] Goliath Transform"] = {
312487,
},
["Selbst"] = {
312489,
},
["Versengende Brandblase"] = {
312490,
312541,
312698,
313959,
},
["[DNT] Mirror Image Spawn + Shader"] = {
312495,
},
["[DNT] Piing Tol'Vir"] = {
312501,
},
["Knüppelfratze gefangen"] = {
312503,
},
["Gefräßige Milbe beschwören"] = {
312505,
},
["Conversation Music [DNT]"] = {
312506,
},
["Knüppelfratzenlauf"] = {
312507,
},
["[DNT] Pheromone Trail Engaged"] = {
312509,
},
["[DNT] Covered in Pheromones"] = {
312510,
},
["Schallangriff"] = {
312511,
312512,
312513,
},
["In Pheromone eingehüllt"] = {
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
["Mit Bern versetztes Gift"] = {
312516,
312517,
},
["N'Zoth"] = {
312521,
316763,
},
["Ping - Nit"] = {
312525,
},
["Leerenlinienangriff"] = {
312527,
},
["Schattenhafter Geist"] = {
312531,
312534,
},
["Erfülltes Fleisch"] = {
312532,
312598,
},
["Runische Gravuren"] = {
312533,
312536,
},
["Hungernde Anima"] = {
312535,
312538,
312539,
},
["[DNT] Void Channel Omni"] = {
312540,
},
["[DNT] Void Channel Directed"] = {
312543,
},
["Symbiotische Essenz"] = {
312547,
312610,
},
["Säckchen der Jagd"] = {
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
["Unnatürliche Klauen"] = {
312552,
312601,
313012,
},
["Blasphemische Zeremonie"] = {
312560,
312619,
},
["Konzentriertes Toxin"] = {
312568,
312584,
312587,
451278,
460804,
464640,
464736,
},
["Animaschuppen"] = {
312586,
},
["Gebissene Hand"] = {
312590,
},
["Atem der Leere"] = {
312591,
},
["Guter Hund"] = {
312592,
},
["Staub im Sturmwind"] = {
312593,
},
["Visionsmeisterschaft"] = {
312594,
},
["Szenarioschritt ändern"] = {
312599,
},
["Ambience (DNT)"] = {
312605,
},
["Kugel beschwören"] = {
312611,
312613,
313025,
1217016,
},
["Leerenenergien"] = {
312614,
1245067,
},
["Beschworene Leerenkugel"] = {
312615,
},
["Alle Pheromonstapel löschen"] = {
312618,
},
["In der Halle der Bestien"] = {
312623,
},
["Drecklache"] = {
312627,
312634,
312635,
312636,
},
["Dreck"] = {
312630,
312657,
312660,
},
["Trägt einen Mechanoiden"] = {
312639,
},
["Beginnt mit dem 1. Akt, Xavius"] = {
312641,
},
["Gewalt genießen"] = {
312643,
312647,
},
["Gefräßiger Schwarm"] = {
312645,
427028,
443507,
443509,
444301,
1234826,
1234827,
1234833,
1250079,
},
["Beginnt mit dem 2. Akt, Gul'dan"] = {
312651,
},
["[DNT] Ping Slime"] = {
312652,
},
["[DNT] Hungering"] = {
312653,
},
["Hinunterhüpfen"] = {
312655,
},
["[DNT] Standing Army"] = {
312656,
},
["[DNT] Emberward Lightbeam"] = {
312659,
},
["Seelenbruch"] = {
312666,
1219212,
},
["Stygische Verpflegung"] = {
312670,
312671,
312672,
},
["Beginnt mit dem 3. Akt, Kil'jaeden"] = {
312675,
},
["Heulender Blizzard"] = {
312676,
354198,
354206,
354208,
354212,
354529,
359397,
362494,
362495,
362499,
362893,
362898,
},
["Entsetzlicher Blitz"] = {
312680,
},
["In Between Travel (old, do not use)"] = {
312689,
},
["Segen des N'Zoth"] = {
312693,
},
["Unerschütterliche Anima"] = {
312695,
312709,
},
["Geisterwolfbeschwörung abbrechen"] = {
312704,
},
["Faunbeschwörung abbrechen"] = {
312705,
},
["Illusion visuell bannen"] = {
312708,
},
["Flugschwarm rufen"] = {
312710,
},
["Flugschwarm rufen - Gruppe 2"] = {
312711,
},
["[DNT] Ping Captive"] = {
312713,
1223335,
},
["Cosmetic - Wear Blindfold"] = {
312719,
},
["Psychischer Nachhall"] = {
312721,
312741,
},
["Replikation des Wissens"] = {
312725,
312764,
312768,
312770,
313046,
313921,
313922,
},
["[DNT] Generic Life Burden Shader"] = {
312726,
},
["[DNT] Create Conversation: Speak to Fotima"] = {
312728,
},
["Discharge (DNT)"] = {
312731,
},
["Die Formlose Leere"] = {
312734,
312793,
312794,
312795,
312796,
},
["Beginnt mit dem 4. Akt, Argus"] = {
312736,
},
["Einladung des Meisters"] = {
312740,
},
["Forge Letter [DNT]"] = {
312746,
},
["Alptraum rufen"] = {
312747,
},
["Restanima"] = {
312748,
},
["Befreiung"] = {
312749,
314342,
316066,
318222,
321046,
321052,
321054,
333724,
333751,
333756,
333757,
348559,
368994,
461287,
461471,
1242230,
1256761,
},
["Alptraum anziehen"] = {
312750,
},
["Kralle von Ha-Li"] = {
312751,
},
["Hoffnungsvernichtergargon"] = {
312753,
},
["Kampfgargon Vrednic"] = {
312754,
},
["PH Phalynx"] = {
312756,
},
["PH Epic Phalynx"] = {
312758,
},
["Traumlichtrunenhirsch"] = {
312759,
},
["[DNT] Kill Credit: Assist Helene"] = {
312760,
},
["Verzauberter Traumlichtrunenhirsch"] = {
312761,
},
["Schlundgebundener Seelenjäger"] = {
312762,
},
["Finsterbauhartpanzer"] = {
312763,
},
["Sonnentänzer"] = {
312765,
},
["Schneller Düsterhuf"] = {
312767,
},
["Symbiotische Präsenz"] = {
312771,
312773,
312774,
312775,
312915,
313917,
313918,
313919,
313920,
319943,
},
["Vergoldeter Streuner"] = {
312772,
342334,
},
["Zirpende Animilbe"] = {
312776,
},
["Silberspitzenfledderschwinge"] = {
312777,
},
["Massenhysterie"] = {
312778,
},
["[DNT] Ring Bell Large"] = {
312780,
},
["Totstellen abbrechen"] = {
312781,
448490,
},
["Konvergenz"] = {
312782,
312784,
},
["Servierteller"] = {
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
},
["Cosmetic - Levitate Books - Breakable (Venthyr)"] = {
312786,
},
["Schlick animieren"] = {
312787,
},
["Teller halten"] = {
312791,
},
["Schlickwurf"] = {
312792,
312819,
312821,
312850,
},
["[DNT] Ring Bell Medium"] = {
312797,
},
["[DNT] Ring Bell Small"] = {
312798,
},
["[DNT] Despawn Clones"] = {
312800,
403354,
418822,
},
["[DNT] Maw Teleport"] = {
312801,
312802,
},
["Verschießt das Geschoss!"] = {
312803,
},
["Fragmentierung"] = {
312808,
312809,
312818,
336398,
377628,
377634,
401152,
},
["Verbindung mit Tirna Vaal trennen"] = {
312812,
},
["Selbstlose Opferung"] = {
312813,
},
["Luftpost"] = {
312817,
},
["[DNT] Eject"] = {
312823,
312825,
343542,
},
["[DNT] Mograine Ping"] = {
312829,
},
["Post"] = {
312830,
313111,
},
["[DNT] Chuain Ping"] = {
312834,
},
["Durchwühlte Beute"] = {
312835,
312837,
312838,
},
["Anamnetische Erinnerungen"] = {
312840,
312841,
312847,
312851,
312852,
312853,
},
["[DNT] Life Burden Channel"] = {
312846,
},
["Cosmetic - UseStanding Breakable (Anima)"] = {
312848,
},
["Konzentrischer Nachhall"] = {
312854,
312856,
312857,
312858,
312860,
},
["Briefkasten durchsuchen"] = {
312859,
312881,
},
["[DNT] Generic Life Burden Shader (Large Creatures)"] = {
312861,
},
["Dunmirazersetzung"] = {
312864,
312865,
},
["Kataklysmische Flammen"] = {
312866,
312873,
313789,
},
["Flammen des Wahnsinns"] = {
312867,
313793,
319353,
},
["Regelmäßig Drohnen beschwören"] = {
312868,
},
["Drohnen beschwören"] = {
312869,
1285810,
},
["[DNT] Out of Combat"] = {
312870,
},
["[DNT] In Combat"] = {
312871,
312938,
},
["Blubbernder Schlick"] = {
312874,
},
["Kill Credit: Portal Summons"] = {
312876,
},
["Effekte bannen"] = {
312877,
},
["Bubbling Sludge - Ping"] = {
312878,
},
["Beschwörungen aufrechterhalten: Transportmittel"] = {
312880,
},
["Fingerdietrich"] = {
312890,
},
["Trigger Self and Plagueborn Slime"] = {
312892,
},
["[DNT] Observer Base"] = {
312894,
},
["Meisterbastler"] = {
312896,
},
["Instabile Hieroskopie"] = {
312897,
312901,
312902,
},
["[DNT] Abandon Spell"] = {
312898,
319586,
},
["[DNT] Void Channel Epic"] = {
312903,
},
["[DNT] Send Event: Stop 01"] = {
312904,
},
["[DNT] Send Event: Stop 02"] = {
312905,
},
["[DNT] Send Event: Stop 03"] = {
312906,
},
["In Arbeit"] = {
312907,
},
["Notsicherung"] = {
312916,
313010,
396112,
396114,
},
["Provosteskorte"] = {
312918,
},
["Gespräch - Alleria und Arator - Spieler betritt die Kathedrale"] = {
312921,
},
["Kampfanalyse"] = {
312923,
313424,
},
["Hyperorganischer Lichtoriginator"] = {
312924,
313514,
313531,
313535,
317121,
317730,
351978,
351985,
},
["Fake Xavius Credit [DNT]"] = {
312925,
},
["1. Akt, beginnt!"] = {
312929,
},
["Act 1 ongoing [DNT]"] = {
312935,
},
["Cancel Xavius Exclusion Aura [DNT]"] = {
312937,
},
["Tentakelerschaffung"] = {
312939,
},
["Act 2 ongoing [DNT]"] = {
312943,
},
["Vehicle Aura [DNT]"] = {
312944,
},
["2. Akt, beginnt!"] = {
312945,
},
["Fake Gul'dan Credit [DNT]"] = {
312948,
},
["Cancel Gul'dan Exclusion Aura [DNT]"] = {
312949,
},
["Segen der Aufgestiegenen"] = {
312953,
325013,
},
["Widerhallender Tadel"] = {
312954,
323547,
323558,
323559,
323560,
354835,
354838,
375912,
375913,
375914,
375915,
375916,
385616,
394136,
394138,
394140,
440333,
470669,
470671,
470672,
},
["Offenbarung der Verirrten"] = {
312958,
},
["Act 3 ongoing [DNT]"] = {
312959,
},
["3. Akt, beginnt!"] = {
312960,
},
["Cancel Kil'jaeden Exclusion Aura [DNT]"] = {
312961,
},
["Fake Kil'jaeden Credit [DNT]"] = {
312962,
},
["Ein Geschenk"] = {
312963,
},
["Absorbierender Schleim"] = {
312967,
312968,
312971,
},
["4. Akt, beginnt!"] = {
312969,
},
["Act 4 ongoing [DNT]"] = {
312970,
},
["Cancel Argus Exclusion Aura [DNT]"] = {
312972,
},
["Macht der Sonne"] = {
312973,
},
["Fake Argus Credit [DNT]"] = {
312974,
},
["Ausgelöschte Seele"] = {
312975,
318010,
318011,
},
["Meine Insel"] = {
312976,
},
["Befreite Seele"] = {
312980,
323862,
326285,
326289,
326290,
326291,
},
["Verbeugt Euch!"] = {
312981,
},
["Summon: Mite [DNT]"] = {
312982,
},
["Gefangenenwagen"] = {
312984,
},
["Halsband aus Zähnen"] = {
312985,
312986,
},
["Rückhalt des geistigen Auges"] = {
312989,
},
["Verbotene Folianten tragen"] = {
312993,
},
["[DNT] Add Covenant Ability"] = {
312994,
},
["Interact Forbidden Books [DNT]"] = {
312995,
},
["Alptraumermächtigt"] = {
312996,
},
["Verbotene Folianten fallen lassen"] = {
312997,
},
["Instabiler Alptraum"] = {
313002,
313003,
313077,
313109,
313133,
316035,
},
["Ping Self - At Library [DNT]"] = {
313005,
},
["[DNT] Grant Covenant Ability"] = {
313006,
},
["Abgeworfenen Kokon platziert"] = {
313013,
},
["Feuriger Schnabel"] = {
313014,
},
["Kürzlich ausgefallen"] = {
313015,
},
["Beschworene Sonnenkugel"] = {
313018,
},
["Sonnenexplosion"] = {
313021,
},
["Blitzende Fänge"] = {
313026,
},
["Anima spucken"] = {
313031,
},
["Leerenportal verschwinden lassen"] = {
313034,
412726,
},
["Bezeugen"] = {
313036,
313037,
},
["Bezeugt"] = {
313043,
},
["[DNT] Ritual"] = {
313044,
313969,
382269,
},
["Primula beschwören"] = {
313047,
313313,
347735,
},
["Beschwörung aufrechterhalten: Primula"] = {
313048,
},
["Brazier Anima Visual [DNT]"] = {
313049,
},
["Weltenschmettern"] = {
313050,
313051,
},
["Lagerstätte"] = {
313055,
},
["Feenflügel"] = {
313056,
331311,
331325,
},
["~Aura - Ground/Swim Interrupt"] = {
313057,
},
["Animaköder"] = {
313058,
},
["Anima Lure: Set World State [DNT]"] = {
313059,
},
["Restlicht tragen"] = {
313064,
},
["Lichtdurchbohrung"] = {
313065,
},
["Elya spricht"] = {
313070,
},
["Ida spricht"] = {
313071,
},
["Pegi spricht"] = {
313072,
},
["Quimby spricht"] = {
313073,
},
["Fluoress spricht"] = {
313074,
},
["Stuart spricht"] = {
313075,
},
["Markbohrkönig beschwören"] = {
313076,
},
["Kapsel aufrechterhalten"] = {
313078,
},
["Kapselstation"] = {
313080,
},
["Sonnenvergeltung"] = {
313081,
},
["Sonneneruption"] = {
313082,
},
["Zone Yell [DNT]"] = {
313083,
},
["Schwarmangriff"] = {
313084,
313086,
1258042,
1258052,
},
["Qual im Glas"] = {
313087,
},
["Explosion der Qual"] = {
313089,
},
["Stachel tragen"] = {
313098,
},
["[DNT] Periodic Ping Self"] = {
313099,
313100,
},
["Heilungsphiole"] = {
313110,
317821,
326024,
},
["Aspirantentablett mit winzigem Obsthaufen tragen"] = {
313115,
328847,
},
["[DNT] Carry Crate Dynamic"] = {
313120,
},
["Die Maske bekämpfen"] = {
313122,
},
["Animakanister tragen"] = {
313123,
323986,
340656,
},
["~Control Point Flags"] = {
313126,
},
["Abomination - Visual - Extra - Maps"] = {
313127,
},
["Geistlos"] = {
313129,
313935,
},
["Schmiedeflamme"] = {
313140,
313141,
313146,
},
["Kakofonischer Schlag"] = {
313143,
313144,
313145,
},
["~\"Always Room for Improvement\" - On Arrival Conversation"] = {
313147,
},
["Obsidianklaue"] = {
313148,
313162,
313194,
318476,
},
["Heilungsstrahlen"] = {
313151,
313152,
313153,
313154,
},
["Glitzernde Abgrundmuschel"] = {
313157,
313158,
},
["Energiekosten des Tankschlags"] = {
313159,
},
["Aspirantentablett mit Klemmen tragen"] = {
313163,
},
["Schweren Modus deaktivieren"] = {
313164,
},
["~Run Anim Replacement~"] = {
313165,
},
["Spontaner Zorn"] = {
313168,
313171,
313188,
},
["Gehärteter Kern"] = {
313175,
},
["Zweifel erwecken"] = {
313177,
329435,
},
["Conversation: Escort Start [DNT]"] = {
313178,
376645,
},
["[DNT] Skybox"] = {
313179,
328755,
},
["Conversation: Animate Warg [DNT]"] = {
313180,
},
["~\"Eyes Are On You\" Accept Conversation"] = {
313181,
},
["Synaptischer Schock"] = {
313182,
313184,
319309,
},
["Conversation: View Asylum [DNT]"] = {
313183,
},
["Conversation: Enter Camp [DNT]"] = {
313185,
},
["In Hinterhaltsphase"] = {
313192,
313214,
},
["Widerstandsfähige Synapsen"] = {
313195,
318193,
},
["~Cancel All Maw Ambush Auras"] = {
313196,
},
["Exanimakugel"] = {
313197,
313202,
313205,
},
["Hysterischer Ausbruch"] = {
313199,
},
["Körperlose Illusion"] = {
313208,
},
["Wogende Abbilder"] = {
313210,
313215,
},
["Masochistisch"] = {
313211,
313212,
},
["Übermütig"] = {
313216,
313217,
},
["Rebellenräumung"] = {
313218,
},
["Rebellenräumung - Quest annehmen"] = {
313219,
},
["[DNT] Clear Buff Bot Buffs"] = {
313221,
},
["Group Warning: Theotar Disappears [DNT]"] = {
313223,
},
["Verrottende Wunde"] = {
313227,
},
["Force Target's Party to Cast Spell Points 0 [DNT]"] = {
313234,
344778,
},
["Cloak Rank [DNT]"] = {
313236,
313237,
313238,
1216620,
1216622,
},
["Abbilder der Absolution"] = {
313239,
},
["Letzter Griff"] = {
313246,
313272,
},
["Finstere Vorstellungen"] = {
313247,
315971,
315975,
315976,
315979,
},
["Kriechender Wahnsinn"] = {
313250,
313253,
314413,
314414,
},
["Ride to Covenant Hall [DNT]"] = {
313256,
},
["Truheninstallation"] = {
313257,
},
["Grabesberührung"] = {
313259,
},
["Terroraufladung"] = {
313262,
},
["Verloren in einem Alptraum"] = {
313263,
313266,
313268,
},
["Quilboar Sleep (DNT)"] = {
313265,
},
["Schmerz der Vergangenheit"] = {
313277,
313278,
},
["Geschleuderte Leere"] = {
313281,
313282,
},
["Fragment des Verstandes"] = {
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
["Sprengladung platziert"] = {
313289,
329601,
329602,
},
["Verbrannte Brücke"] = {
313292,
313294,
313303,
},
["Christy beschwören"] = {
313295,
313357,
},
["Schlundflammen"] = {
313296,
},
["Pionier beschwören"] = {
313297,
313302,
},
["Mevix beschwören"] = {
313298,
313304,
},
["Kyrianischer Bomberangriff"] = {
313299,
323021,
},
["Ding aus dem Jenseits"] = {
313301,
313321,
313333,
373277,
},
["Hinterlistiger Schlag"] = {
313311,
},
["Pionierschock A"] = {
313314,
},
["Barrierenrückstoß"] = {
313318,
},
["~\"Eyes Are On You\" - On Arrival Conversation"] = {
313323,
},
["Freed Expedition Member (DNT)"] = {
313324,
325524,
},
["Geist übernehmen"] = {
313326,
},
["Ding aus dem Jenseits - Unsichtbarkeit"] = {
313327,
},
["Animawurfspeer"] = {
313329,
313338,
352116,
352117,
},
["Anmut des Schwarzen Prinzen"] = {
313330,
},
["Lehren der Bastion"] = {
313335,
326532,
340757,
340835,
341085,
341168,
},
["Schlag aus dem Jenseits"] = {
313336,
},
["Goblingeschoss"] = {
313337,
313339,
313342,
313355,
},
["Sündenstein tragen"] = {
313341,
313346,
313351,
314185,
340629,
},
["Paktfähigkeit"] = {
313347,
441963,
},
["Schriftrollenpirscher"] = {
313350,
},
["Pionierschock C"] = {
313354,
},
["Trigger Remove Synch"] = {
313356,
},
["Pionierschock B"] = {
313358,
},
["Synchronisieren"] = {
313360,
313452,
},
["Geistiger Verfall"] = {
313362,
313364,
313391,
313610,
313611,
375994,
},
["FX Test Beam"] = {
313366,
},
["Pionierschock, ENDE"] = {
313371,
},
["X-tremer Hitzetest"] = {
313372,
313393,
313394,
},
["Old Wounds (DNT)"] = {
313373,
},
["Flower Path [DNT]"] = {
313374,
},
["Schutt zerbrechen"] = {
313375,
},
["Euren Eid schwören"] = {
313376,
},
["Der Wahrheit ins Auge sehen"] = {
313377,
313379,
},
["Eid schwören"] = {
313378,
},
["~Cancel Summon Faun"] = {
313384,
313385,
},
["Unsägliche Schriftrolle - Erschaffungsaura"] = {
313390,
},
["Herrenlose Vita"] = {
313395,
315972,
},
["X-plosivtest"] = {
313396,
313401,
},
["Läuternder Trunk"] = {
313397,
},
["Herrenlose Leere"] = {
313398,
315974,
},
["Herrenloser Alptraum"] = {
313399,
},
["Beute des verderbten Duellanten"] = {
313412,
},
["Reaktor HIER"] = {
313422,
},
["Exanimablitz"] = {
313423,
},
["Ping Primrose"] = {
313426,
313546,
313547,
313548,
313772,
},
["Face the Truth - Unfaced Truth Cover Aura"] = {
313427,
},
["Gesichtslosenmaske"] = {
313428,
},
["Der Wahrheit abgewandt"] = {
313429,
313431,
},
["Kill Credit: Talk to Theotar If Have Guardian [DNT]"] = {
313432,
},
["Force Demon Creator's Party to Cast Conversation [DNT]"] = {
313434,
328616,
348418,
348420,
348422,
},
["Animaausstoß"] = {
313439,
329131,
335158,
335159,
335160,
335161,
335721,
339768,
344421,
344422,
344489,
},
["Unbeugsamer Schild"] = {
313440,
315090,
335574,
},
["Spaltbaren Verderber beschwören"] = {
313442,
},
["Realität"] = {
313443,
},
["Summon Acidic Aqir Cosmetics"] = {
313444,
},
["Übertritt nach Ny'alotha"] = {
313445,
},
["Setting Stage [DNT]"] = {
313447,
},
["Realisierte Wahrheit"] = {
313448,
},
["Last der Welt"] = {
313449,
},
["Zünderlos Spezial"] = {
313450,
313451,
},
["Pakt festlegen: Kyrianer"] = {
313455,
},
["Bühne vorbereiten"] = {
313457,
},
["Sargeras darstellen"] = {
313458,
},
["Carrying Huge Sword [DNT]"] = {
313459,
},
["Zünderlose Explosion"] = {
313462,
},
["Goblintretminendrohne"] = {
313467,
},
["Gesichtslosenmasken"] = {
313471,
1233529,
1234356,
},
["BUG - MaintainAura on Debuff - B"] = {
313472,
},
["BUG - MaintainAura on Debuff - A"] = {
313473,
},
["Raureifimmunität"] = {
313475,
317426,
},
["Goblintotschläger"] = {
313476,
},
["Cancel: Sargeras Costume [ DNT]"] = {
313479,
},
["Glockenklingeln"] = {
313480,
},
["[DNT] Parachute Delay"] = {
313481,
400498,
},
["Glimmerstaub"] = {
313483,
},
["[DNT] Generic - Dark Kyrian Beam Channel on Stalkers"] = {
313485,
},
["Kalibrierten Schlundstein benutzt"] = {
313486,
},
["Void Hivemind Cosmetics"] = {
313488,
},
["[DNT] Unlock Assaults"] = {
313489,
313490,
},
["Poison Hivemind Cosmetics"] = {
313491,
},
["Mythischer Tanktreffer"] = {
313493,
},
["Zauber annehmen"] = {
313494,
},
["Ride Gryphon (DNT)"] = {
313495,
313496,
327263,
},
["SchmeTTer!"] = {
313497,
},
["Wachsende Ungewissheit"] = {
313498,
313499,
},
["Taserfeld"] = {
313500,
},
["[DNT] Stoneshaper Ritual"] = {
313501,
},
["Whisper Test (DNT)"] = {
313502,
},
["Glocke der Schnelligkeit"] = {
313506,
},
["Geladene Kugel"] = {
313507,
313508,
313509,
384651,
},
["Pre-Finale Conversation"] = {
313511,
},
["Ketten der Reue"] = {
313512,
},
["[DNT] Break"] = {
313513,
315689,
},
["Ketten der Abgeschiedenheit"] = {
313518,
},
["Animasprung"] = {
313524,
313539,
},
["Verfolgungsschuss"] = {
313526,
313527,
313528,
317173,
317176,
317387,
},
["Hypnotisierend"] = {
313532,
313534,
313542,
},
["Auf die Welt einstechen"] = {
313536,
313538,
},
["Arcane Burst (DNT)"] = {
313541,
},
["Cancel: Huge Sword [ DNT]"] = {
313543,
345711,
},
["Abschlusszauber"] = {
313545,
316667,
},
["Vantusrune: Ra-den der Entweihte"] = {
313549,
313550,
},
["Vantusrune: Il'gynoth, die Wiedergeborene Verderbnis"] = {
313551,
313552,
},
["Vantusrune: Panzer von N'Zoth"] = {
313553,
313554,
},
["Vantusrune: N'Zoth der Verderber"] = {
313555,
313556,
},
["Nathanos darstellen"] = {
313557,
},
["Teldrassil verbrennen"] = {
313558,
313559,
},
["Ara'lon in Bewegung"] = {
313560,
},
["Ara'lon in Bewegung abbrechen"] = {
313561,
313563,
},
["Schreckenssattel"] = {
313565,
},
["Hasskern"] = {
313566,
313582,
},
["Stechender Blick von Corraph"] = {
313567,
313570,
},
["Drachenflug - Deckung"] = {
313568,
},
["Drachenflug"] = {
313571,
},
["Beseelten Schrittes"] = {
313572,
313573,
},
["Zweck des Schlundsteins gefunden (Schlachtzugswarnung)"] = {
313574,
},
["\"Kein Schlundstein bleibt unumgedreht\" starten"] = {
313575,
},
["Todesgesteuerte Animabombe"] = {
313576,
313578,
},
["Markbohrkönig verlassen"] = {
313577,
313617,
},
["Elysische Ausdauer"] = {
313579,
314226,
},
["Eifer des Aspiranten"] = {
313580,
314222,
},
["Vergänglicher Rückenwind"] = {
313581,
},
["Ogerverwandlung"] = {
313583,
},
["Event Trigger"] = {
313584,
313585,
313586,
},
["Schilde erschöpfen"] = {
313587,
},
["Manifestation erschaffen"] = {
313588,
313589,
},
["Cancel: Nathanos Costume [ DNT]"] = {
313590,
},
["Reiter zu Fuß"] = {
313591,
},
["Boss erschaffen"] = {
313592,
313593,
317068,
},
["Angetrieben von Azeroth(R)"] = {
313595,
},
["Von Nekromantie gefangen"] = {
313597,
},
["Ogre Transformation (DNT)"] = {
313598,
},
["Quest angeboten"] = {
313602,
},
["In einem Buch verloren"] = {
313603,
},
["Ny'alotha verlassen"] = {
313613,
},
["Regenerative Eruption"] = {
313615,
},
["[DNT] Spire State VFX"] = {
313624,
},
["Nekroritual"] = {
313626,
},
["Zerfetzte Psyche - Aura"] = {
313627,
},
["Bernblitzsalve"] = {
313632,
313936,
314321,
},
["Bernfontäne"] = {
313634,
313637,
313638,
},
["[DNT] Revendreth Anima Beam"] = {
313635,
328512,
},
["Psychenreißer"] = {
313640,
313663,
},
["Aggressiv schnellen Rahmen gewählt"] = {
313644,
},
["Solides Reiseskelett gewählt"] = {
313645,
},
["Spezialisierte Haut gewählt"] = {
313646,
},
["Auf Ismini fixieren"] = {
313647,
},
["~Despawn Personal Phase"] = {
313650,
},
["Geistbetäubende Nova"] = {
313652,
},
["[DNT] Summon Brutal LT"] = {
313653,
},
["Unbezwingbare Haut gewählt"] = {
313654,
},
["Hervorragende Haut gewählt"] = {
313655,
},
["Regenerativen Rahmen gewählt"] = {
313656,
},
["Transzendiertes Fleisch gewählt"] = {
313658,
},
["Seelenverschlinger"] = {
313659,
313661,
},
["Garrick Ping (DNT)"] = {
313664,
},
["Schrapnellschuss"] = {
313665,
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
["Cancel: Horse Head Costume [ DNT]"] = {
313678,
},
["Equus exquisitus"] = {
313679,
},
["Alaria Injured (DNT)"] = {
313682,
},
["[DNT] Stop Ping"] = {
313683,
},
["Bernsplitter beschwören"] = {
313685,
},
["[DNT] Resume Ping"] = {
313686,
},
["[DNT] Summon: Watcher Emil"] = {
313687,
313758,
},
["Entropisches Echo"] = {
313688,
313689,
313692,
},
["[DNT] Despawn Units"] = {
313690,
319786,
358893,
},
["Tentakelhand der Nichtigkeit"] = {
313691,
},
["Ausdauernde Seele gewählt"] = {
313693,
},
["Ehrgeizige Seele gewählt"] = {
313694,
},
["Konstruierte Monstrosität wählen"] = {
313695,
},
["Entropische Energie"] = {
313696,
},
["Sandsteinsäule"] = {
313699,
},
["Sandsteinschmettern"] = {
313702,
},
["Ungewöhnliche Seele gewählt"] = {
313705,
},
["Kill Monitor"] = {
313706,
},
["Stage Hand Magic [DNT]"] = {
313709,
},
["Torghast verlassen"] = {
313711,
324063,
329266,
330346,
340120,
340121,
342838,
344451,
344452,
344453,
344454,
344455,
344456,
344457,
344497,
344644,
348349,
359600,
},
["Alinthpulver verteilen"] = {
313712,
},
["Mit \"Anduin\" kämpfen"] = {
313713,
},
["Summon: Anduin [ DNT]"] = {
313714,
},
["Ein edles Ross"] = {
313715,
},
["Keine Minen"] = {
313717,
},
["Panzeranzug X-52: Überladung"] = {
313719,
},
["Alptraumschrecken rufen"] = {
313721,
},
["Wirbelnde Schatten"] = {
313723,
},
["Summon Sinstone [DNT]"] = {
313724,
},
["Energieleiste des Schwarmbewusstseins"] = {
313726,
},
["One Time Alliance Faction Swap Cleanup"] = {
313727,
},
["Energieverwaltung des Schwarmbewusstseins"] = {
313732,
},
["Abomination - Visual"] = {
313735,
},
["Abyssische Verwüstung"] = {
313737,
313738,
313739,
313740,
313741,
313742,
313743,
},
["[DNT] Dummy"] = {
313745,
398407,
413932,
463475,
464205,
464522,
464574,
464576,
464577,
464910,
474677,
1222217,
1223547,
1223548,
1223580,
1233919,
1241049,
1242839,
1245847,
1256678,
1256799,
1264031,
},
["Abyssische Zerstörung"] = {
313748,
},
["Bollwerk der Helden"] = {
313749,
},
["Bernausbruch"] = {
313751,
},
["Sandstein schleudern"] = {
313752,
313754,
},
["Provosten werfen"] = {
313757,
313769,
},
["Event - Player Starts Over"] = {
313761,
313780,
},
["Vermächtnis des Scharfsehers"] = {
313766,
},
["Mekkakloner"] = {
313767,
},
["Steinschauer"] = {
313768,
},
["Stärke des Schmieds"] = {
313770,
},
["Saurfang from pre-7.0 Should not be visible phase update"] = {
313771,
},
["Clear Skies (DNT)"] = {
313775,
},
["[DNT] Credit - Rare Kill"] = {
313776,
313785,
},
["[DNT] Credit - Elite Kill"] = {
313777,
},
["Fäuste des Deliriums"] = {
313784,
313786,
313794,
},
["Niederschmettern"] = {
313790,
339927,
},
["Flip 1"] = {
313791,
},
["Flip 2"] = {
313792,
},
["[DNT] Cloned LT"] = {
313796,
},
["Schröpfendes Spalten"] = {
313798,
353763,
},
["Chiffre des Rächers"] = {
313817,
},
["Geschenk des Rächers"] = {
313818,
},
["Lektion des Rächers"] = {
313819,
},
["Anrufung des Rächers"] = {
313820,
},
["Mythos des Rächers"] = {
313822,
},
["Ultimatum des Rächers"] = {
313823,
},
["Chiffre des Erzdruiden"] = {
313824,
},
["Geschenk des Erzdruiden"] = {
313825,
},
["Lektion des Erzdruiden"] = {
313826,
},
["Anrufung des Erzdruiden"] = {
313827,
},
["Vermächtnis des Erzdruiden"] = {
313828,
},
["Mythos des Erzdruiden"] = {
313829,
},
["Ultimatum des Erzdruiden"] = {
313831,
},
["Chiffre der Schattenklinge"] = {
313832,
},
["Geschenk der Schattenklinge"] = {
313833,
},
["Lektion der Schattenklinge"] = {
313834,
},
["Anrufung der Schattenklinge"] = {
313835,
},
["Mythos der Schattenklinge"] = {
313837,
},
["Ultimatum der Schattenklinge"] = {
313838,
},
["Chiffre des Hochlords"] = {
313839,
},
["Geschenk des Hochlords"] = {
313840,
},
["Lektion des Hochlords"] = {
313841,
},
["Anrufung des Hochlords"] = {
313842,
},
["Mythos des Hochlords"] = {
313844,
},
["Ultimatum des Hochlords"] = {
313845,
},
["Chiffre des Todesgebieters"] = {
313846,
},
["Geschenk des Todesgebieters"] = {
313847,
},
["Lektion des Todesgebieters"] = {
313848,
},
["Anrufung des Todesgebieters"] = {
313849,
},
["Mythos des Todesgebieters"] = {
313851,
},
["Ultimatum des Todesgebieters"] = {
313852,
},
["Chiffre des Schlachtenfürsten"] = {
313853,
},
["Geschenk des Schlachtenfürsten"] = {
313854,
},
["Lektion des Schlachtenfürsten"] = {
313855,
},
["Anrufung des Schlachtenfürsten"] = {
313856,
},
["Mythos des Schlachtenfürsten"] = {
313858,
},
["Ultimatum des Schlachtenfürsten"] = {
313859,
},
["Chiffre des Großmeisters"] = {
313860,
},
["Geschenk des Großmeisters"] = {
313861,
},
["Lektion des Großmeisters"] = {
313862,
},
["Anrufung des Großmeisters"] = {
313863,
},
["Vermächtnis des Großmeisters"] = {
313864,
},
["Mythos des Großmeisters"] = {
313865,
},
["Ultimatum des Großmeisters"] = {
313866,
},
["Chiffre des Erzmagiers"] = {
313867,
},
["Geschenk des Erzmagiers"] = {
313868,
},
["Lektion des Erzmagiers"] = {
313869,
},
["Anrufung des Erzmagiers"] = {
313870,
},
["Vermächtnis des Erzmagiers"] = {
313871,
},
["Mythos des Erzmagiers"] = {
313872,
},
["Ultimatum des Erzmagiers"] = {
313873,
},
["Chiffre des Netherfürsten"] = {
313874,
},
["Geschenk des Netherfürsten"] = {
313875,
},
["Lektion des Netherfürsten"] = {
313876,
},
["Anrufung des Netherfürsten"] = {
313877,
},
["Vermächtnis des Netherfürsten"] = {
313878,
},
["Mythos des Netherfürsten"] = {
313879,
},
["Ultimatum des Netherfürsten"] = {
313880,
},
["Chiffre des Meisterjägers"] = {
313881,
},
["Geschenk des Meisterjägers"] = {
313882,
},
["Lektion des Meisterjägers"] = {
313883,
},
["Anrufung des Meisterjägers"] = {
313884,
},
["Vermächtnis des Meisterjägers"] = {
313885,
},
["Mythos des Meisterjägers"] = {
313886,
},
["Ultimatum des Meisterjägers"] = {
313887,
},
["Chiffre des Hohepriesters"] = {
313888,
},
["Geschenk des Hohepriesters"] = {
313889,
},
["Lektion des Hohepriesters"] = {
313890,
},
["Anrufung des Hohepriesters"] = {
313891,
},
["Mythos des Hohepriesters"] = {
313893,
},
["Ultimatum des Hohepriesters"] = {
313894,
},
["Dreifach verkohltes Auge"] = {
313900,
},
["Disposition des Exekutors"] = {
313902,
},
["Transmogrifiziert"] = {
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
["[DNT] Spire Destroyed"] = {
313910,
},
["[DNT] Goliath Vehicle"] = {
313912,
320084,
338720,
338721,
},
["[DNT] Ny'alothan Rift VFX"] = {
313924,
},
["Funken legen"] = {
313925,
},
["Angriff geleitet"] = {
313926,
},
["Omni angreifen"] = {
313927,
},
["Animastrahl"] = {
313931,
315801,
324587,
473467,
},
["Bernentfesselung"] = {
313932,
},
["Klebriger Schild"] = {
313934,
},
["Void Priest Visuals"] = {
313937,
},
["Entflammendes Sperrfeuer"] = {
313939,
},
["Schwarze Salve"] = {
313941,
313942,
313955,
313960,
318437,
318438,
},
["Nekrotischer Stab"] = {
313943,
313944,
},
["Psionische Raserei"] = {
313945,
},
["Manifest des Wahnsinns: Kapitel eins"] = {
313948,
},
["Tor von Ny'alotha"] = {
313949,
315071,
315080,
315214,
323391,
326057,
},
["Schröpfende Wunde"] = {
313951,
},
["Totem des Ahnenhäuptlings"] = {
313952,
},
["Explosive Drohne"] = {
313953,
313956,
},
["Mischbeckentränke"] = {
313954,
},
["Astrale Essenz"] = {
313961,
},
["Turbulente Gezeiten"] = {
313962,
},
["Seelendetektor"] = {
313965,
},
["Aufreißender Biss"] = {
313966,
},
["Zerschmettern!"] = {
313972,
333679,
333682,
333687,
433708,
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
315895,
315901,
315902,
315964,
317819,
317827,
317855,
317856,
317858,
317998,
318003,
318005,
318568,
319268,
319271,
320347,
320612,
},
["Fluch der Leere"] = {
313977,
},
["[DNT] Summon Cursed LT"] = {
313979,
},
["Vernichtendes Schlitzen"] = {
313980,
},
["[DNT] Summon Entropic LT"] = {
313981,
},
["[DNT] Summon Defiled LT"] = {
313982,
},
["Niya in Bewegung"] = {
313983,
},
["Niya in Bewegung abbrechen"] = {
313984,
313987,
},
["Grimmschatten reiten"] = {
313986,
346268,
},
["Crypt Trap [DNT]"] = {
313990,
313992,
313995,
},
["Reverence Credit"] = {
313993,
},
["Clear - Mixing Pool Potions"] = {
313997,
},
["Maintain Summon: Kael'thas [DNT]"] = {
313998,
314417,
314420,
314423,
314425,
315473,
333189,
},
["Führung von Kael'thas Sonnenwanderer"] = {
313999,
314419,
314421,
314422,
314424,
315475,
333190,
},
["\"Versucht, nicht zu explodieren\" beginnen"] = {
314001,
},
["Schlundstein platzieren"] = {
314004,
},
["Siege Engine Area trigger Aura [ DNT]"] = {
314005,
},
["Siege Engine Area trigger Aura Cancel [ DNT]"] = {
314006,
},
["Order Kael'thas [DNT]"] = {
314010,
314029,
314038,
},
["Summon Jrokgar (DNT)"] = {
314012,
},
["Schlundsteinstapel"] = {
314014,
},
["Leere Schlundsteinstapel"] = {
314016,
},
["Ride Jrokgar (DNT)"] = {
314017,
},
["Volle Schlundsteinstapel"] = {
314019,
},
["Anima opfern"] = {
314023,
314030,
314039,
},
["Abgeschossen!"] = {
314024,
383954,
441275,
463860,
},
["Maskiert"] = {
314025,
},
["[DNT] Completion Effect"] = {
314027,
},
["Abomination - Starter"] = {
314031,
},
["Glücksnase"] = {
314037,
},
["Manifest des Wahnsinns: Kapitel 2"] = {
314040,
},
["Manifest des Wahnsinns"] = {
314042,
},
["Ping Threat List [DNT]"] = {
314049,
314821,
315575,
},
["Ping Simona [DNT]"] = {
314052,
},
["Cancel Everything On Abandon [DNT]"] = {
314056,
},
["PvP Rune Berserking Visual"] = {
314057,
},
["Anima Interrupt - With Knockdown [DNT]"] = {
314060,
},
["[DNT] Challenge Aspirant 03"] = {
314061,
},
["Send Event [DNT]"] = {
314062,
319187,
333528,
333615,
356132,
357486,
365978,
371881,
374526,
375220,
376604,
383043,
387430,
390874,
398093,
398094,
398095,
398097,
398112,
400083,
400084,
400316,
400318,
401226,
403036,
408532,
410278,
410308,
410309,
419201,
425842,
429941,
439337,
439463,
449359,
453063,
453092,
453095,
453097,
453102,
458608,
459083,
459561,
1224471,
1224586,
1236508,
1236827,
1238061,
1238062,
1249124,
1253832,
1255659,
1277937,
1277958,
1277959,
1277960,
1277961,
1277962,
1277963,
1284776,
},
["Ping Simona: Despawn [DNT]"] = {
314063,
},
["Reverse Cast: Trapped Soul [DNT]"] = {
314064,
},
["Tradition der Mechagnome"] = {
314068,
},
["Tradition der Vulpera"] = {
314069,
},
["Schleimiges Koagulum"] = {
314070,
},
["Heilendes Koagulum"] = {
314071,
314073,
},
["Geronnene Kugel"] = {
314074,
},
["Animatransfer"] = {
314076,
324418,
},
["Verseucht das Land"] = {
314078,
314082,
314088,
},
["Phylakterium zerschmettern"] = {
314080,
},
["Zerlegungsmarkierung"] = {
314081,
314155,
},
["Tritt der mondlosen Nacht"] = {
314083,
},
["Wissen der Namen"] = {
314084,
314086,
},
["Dark Ritualist Death Cosmetic"] = {
314085,
},
["Angereichert"] = {
314087,
},
["Glocke der Erinnerung"] = {
314089,
315988,
315989,
315990,
},
["Nützliche Teile"] = {
314090,
314091,
314093,
314096,
},
["Verseuchtes Land"] = {
314092,
},
["Do Not Offer Q03c [DNT]"] = {
314095,
},
["Rapier der Furchtlosen"] = {
314099,
314101,
},
["Wertlose Teile"] = {
314100,
},
["Gifttriefende Klingen"] = {
314106,
314111,
},
["Verstandsphasenübergang"] = {
314108,
315096,
315103,
315106,
315185,
316986,
317774,
},
["Verstärkter Leerenfokus"] = {
314109,
},
["Schrecklicher Leerenfokus"] = {
314110,
},
["Kleingeld"] = {
314112,
},
["Anklägerin fliegt zur Statue"] = {
314114,
},
["Macht entziehen"] = {
314115,
409226,
436138,
1228500,
1228531,
1241141,
1241168,
},
["Langsam wirkende Enzyme"] = {
314117,
},
["Kugeln des Wahnsinns"] = {
314119,
314122,
314133,
314138,
},
["Schnell wirkende Enzyme"] = {
314121,
},
["[DNT] Create Turtles"] = {
314124,
402785,
},
["Achievement Trigger Horde"] = {
314126,
},
["Achievement Trigger Alliance"] = {
314127,
},
["Mind Phase Skybox"] = {
314128,
},
["Ping Self - Prison Break [DNT]"] = {
314131,
},
["Gedanken aufzehren"] = {
314135,
},
["Ogre Credit (DNT)"] = {
314136,
},
["AOE Kill Credit: Prisoner Released [DNT]"] = {
314137,
},
["Cancel: Be Reverence Auras [ DNT]"] = {
314140,
},
["Cancel: Anduin Auras [ DNT]"] = {
314141,
},
["Boden schrubben"] = {
314143,
},
["Nekrotisches Ritual"] = {
314144,
316979,
319131,
325406,
325408,
326249,
360295,
360333,
360591,
360625,
364949,
366847,
},
["\"Try Not to Explode\" - Full Conversation"] = {
314145,
},
["Zweck des Schlundsteins entdeckt"] = {
314146,
314362,
321824,
},
["Pferd pflegen"] = {
314148,
},
["Durchbohrende Lanze"] = {
314153,
314158,
314160,
},
["Leerenverzauberte Waffe"] = {
314156,
},
["Manipulationssicherer Minengebietsauslöser"] = {
314157,
},
["[DNT] Teleport to Under Archivam"] = {
314159,
},
["Todeslotuspulver"] = {
314163,
314360,
315150,
},
["Zerleger beschwören"] = {
314164,
314200,
320021,
},
["Buff Mine Area Trigger"] = {
314166,
},
["Kessel"] = {
314167,
},
["Verfluchter Spiegel!"] = {
314168,
314169,
315219,
315220,
},
["Zerlegung markieren"] = {
314170,
},
["[DNT] Cover"] = {
314171,
422025,
431397,
434748,
462295,
1241897,
1260048,
1282093,
1282122,
1282126,
1282154,
1282834,
1288591,
1289648,
1306717,
1306718,
},
["Schlundstein Ara'lon"] = {
314172,
},
["Schlundstein Niya"] = {
314173,
},
["Schlundstein Ara'lon abbrechen"] = {
314174,
314175,
},
["Schlundstein Niya abbrechen"] = {
314176,
314177,
},
["\"Versucht, nicht zu explodieren\" abgebrochen"] = {
314178,
},
["Sündenpeitsche"] = {
314182,
332860,
},
["Sündenwall"] = {
314183,
343842,
344825,
},
["Heal Wounds Credit"] = {
314201,
},
["Belohnendes Bollwerk"] = {
314203,
},
["Cosmetic - Work With Hammer (Dredger)"] = {
314207,
},
["Konstruktzerlegung"] = {
314208,
},
["Cosmetic - Open Jar (Dredger)"] = {
314209,
},
["[DNT] Hold Mawstone"] = {
314210,
},
["Cosmetic - Carrying Crate (Dredger)"] = {
314211,
},
["Ritualobjekt entfernen"] = {
314212,
},
["Cosmetic - Holding Platter (Dredger)"] = {
314213,
},
["Diamantglitter"] = {
314214,
},
["Manapaffs Verbindung: Schwarzfelstiefen"] = {
314215,
},
["Missile: Send Event 1 [DNT]"] = {
314220,
},
["Send Event - Small Manifestation 1 [DNT]"] = {
314221,
},
["Prop Tentacle [DNT]"] = {
314223,
},
["Lichtfeuersohlen"] = {
314225,
},
["Accelerando des Aszendenten"] = {
314227,
},
["Glocke des uralten Meditierers"] = {
314228,
},
["Ode an die Demut"] = {
314229,
},
["Augen der Unablässigen"] = {
314230,
},
["Verstärkte Handfessel"] = {
314231,
},
["Finsterhelm des Nuren"] = {
314232,
314691,
},
["Hassgeschmiedeter Bußgürtel"] = {
314233,
},
["Entstellter Höllenhalsreif"] = {
314234,
314702,
},
["Kette des Unterdrückers"] = {
314235,
},
["Dreschflegel von Merkur"] = {
314236,
},
["Maske des geflügelten Dominators"] = {
314237,
314725,
},
["Sengendes Todesmal"] = {
314238,
},
["Klaue des Seelenfressers"] = {
314239,
},
["Seelenaschenopfergabe"] = {
314240,
314732,
},
["Scheuerlappen von Torghast"] = {
314241,
},
["Todesdraht"] = {
314242,
},
["Aspekt der Totenseele"] = {
314243,
},
["Höllengehärteter Quarzit"] = {
314244,
},
["Mächtiges Seelenzielfernrohr"] = {
314245,
},
["Schlinge des Ungesehenen"] = {
314246,
335537,
335541,
335546,
},
["Pakt der Seelenpirscher"] = {
314247,
356262,
356263,
364739,
},
["Animagesprenkelter Topas"] = {
314248,
},
["Schriftrolle des arkanen Meditierers"] = {
314249,
},
["Geflügelte Kuriosität"] = {
314250,
},
["Lange verbotene Worte"] = {
314251,
},
["Uraels Endgültigkeit"] = {
314252,
},
["Gebet des Magiers"] = {
314253,
335752,
},
["Atem der Zuflucht"] = {
314254,
},
["Animaberührtes Waffenöl"] = {
314255,
},
["Schlundverdunkelte Pantoffeln"] = {
314256,
},
["Vergessene Rüstung der Ordnung"] = {
314257,
},
["Gleichgewichtsstab"] = {
314258,
},
["Glut des Glockenspiels"] = {
314260,
},
["Gürtel des schlundgebundenen Rächers"] = {
314262,
},
["Mächtiger Klöppel"] = {
314264,
314590,
},
["Glaubensstein"] = {
314266,
327370,
},
["Tief verwurzelter Schwur"] = {
314267,
327469,
},
["Zweiter Chor"] = {
314268,
327468,
},
["Mal des blendenden Glaubens"] = {
314269,
},
["Geschwärzter Schleier"] = {
314271,
},
["Elysischer Trickserring"] = {
314272,
},
["Lichtklingenheft"] = {
314273,
},
["Schreiendes Siegel"] = {
314274,
},
["Klingenfeder"] = {
314275,
},
["Handel des Schattensängers"] = {
314276,
},
["Geschärfte Harfensaite"] = {
314277,
},
["Wickel des wilden Eifers"] = {
314278,
},
["Großzügigkeit des geflügelten Sehers"] = {
314279,
333264,
},
["Schwereloser Geist"] = {
314280,
},
["Vesperwindstück"] = {
314281,
333262,
},
["Brosche des Talgeistes"] = {
314282,
},
["Diamantvesper"] = {
314283,
333261,
},
["Foliant des Ergreifens"] = {
314284,
},
["Sammelschale"] = {
314285,
},
["Scherbe des Slath'gerrar"] = {
314286,
},
["Verpflichtendes Wort"] = {
314287,
},
["Darbender Seelendetritus"] = {
314288,
332873,
332876,
356254,
356255,
356641,
360953,
364937,
},
["Asche und Anima"] = {
314289,
},
["Kyrianischer Kriegshelm"] = {
314290,
},
["Elysischer Schulterwickel"] = {
314291,
},
["Steinstechersiegel"] = {
314292,
},
["Uraltes Prolegomenon"] = {
314293,
},
["Seelengeschnitzter Schwur"] = {
314294,
},
["Speerspitzen der Ewigkeit"] = {
314295,
314654,
},
["Drohendes Unheil"] = {
314298,
314299,
},
["Exemplar aufheben"] = {
314302,
},
["Exemplar tragen"] = {
314303,
315035,
315036,
},
["Schwarmwache beschwören"] = {
314307,
},
["Geistbrecher"] = {
314308,
417569,
417577,
417582,
417590,
1250010,
1250992,
1251023,
1251024,
1253765,
1253767,
},
["Cancel Hivemind Area Triggers on Tek'ris"] = {
314313,
},
["Cancel Hivemind Area Triggers on Ka'zir"] = {
314314,
},
["Horde Achievement Trigger Spell"] = {
314318,
},
["Alliance Achievement Trigger Spell"] = {
314319,
},
["Schlundstein untersuchen"] = {
314320,
321825,
321835,
},
["Panzer abstoßen"] = {
314322,
},
["Send Event - Small Manifestation 2 [DNT]"] = {
314327,
},
["Missile: Send Event 2 [DNT]"] = {
314328,
},
["Giftige Entladung"] = {
314329,
340279,
340280,
340281,
340283,
340285,
340286,
427513,
428459,
444919,
444953,
444956,
1244455,
1269169,
},
["Zischender Schwarm"] = {
314331,
314335,
443982,
445052,
445053,
445054,
449598,
449610,
457281,
},
["Missile: Send Event 3 [DNT]"] = {
314334,
},
["Send Event - Big Manifestation  [DNT]"] = {
314336,
},
["Erfolgsaura von Drest'agath"] = {
314338,
},
["Wilde Manifestation"] = {
314339,
},
["Abscheulicher Ausbruch"] = {
314340,
330592,
330608,
330614,
},
["Gravität"] = {
314341,
},
["Anima Destruction - With Explosion [DNT]"] = {
314343,
},
["Stiernacken"] = {
314344,
},
["Abscheuliches Kügelchen"] = {
314346,
314348,
},
["Giftiges Würgen"] = {
314347,
},
["Geist erschaffen"] = {
314350,
314351,
},
["Schlundsteinereignisse starten"] = {
314352,
},
["Schlundsteinstapel starten"] = {
314353,
},
["Alle \"Versucht, nicht zu explodieren\"-Mechaniken abbrechen"] = {
314354,
},
["~Play RTC: [PPV] Paragon of Purity Vignette"] = {
314358,
},
["Schutz der Habsucht"] = {
314359,
},
["Blasphemische Liturgie"] = {
314367,
314369,
},
["Energie verringern"] = {
314368,
314391,
},
["Lich aufspüren"] = {
314370,
},
["Dunkler Hinterhalt"] = {
314373,
},
["Entropischer Schleim"] = {
314374,
314375,
},
["Energie erhöhen"] = {
314376,
314388,
},
["Die Massen schweigen"] = {
314377,
314380,
314381,
314382,
},
["Kael'thas' Sündenstein"] = {
314379,
},
["[DNT] Cleanup"] = {
314389,
350678,
430651,
430886,
431323,
433545,
433692,
469181,
},
["Instabile Masse"] = {
314395,
314398,
314403,
351626,
351629,
351630,
},
["Armeen von N'Zoth"] = {
314397,
},
["Blutausbruch"] = {
314400,
},
["[DNT] Summon Malicious Growth"] = {
314402,
},
["Rauchhülle entfernt"] = {
314404,
},
["Verkrüppelnde Pestilenz"] = {
314406,
},
["Szenenauren abbrechen"] = {
314407,
},
["Finale, beginnt!"] = {
314408,
321125,
},
["Azshara ongoing [DNT]"] = {
314409,
},
["5. Akt, beginnt!"] = {
314410,
},
["Nagender Zweifel"] = {
314411,
322816,
322817,
},
["Beginnt mit dem 6. Akt, N'Zoth"] = {
314412,
},
["N'Zoth Ongoing [DNT]"] = {
314415,
},
["Explosiver Ausbruch"] = {
314426,
314463,
314467,
},
["Wasserschildkröte erhöhen"] = {
314427,
},
["Wasserschildkröte senken"] = {
314428,
},
["Nachwirkendes Blut"] = {
314430,
},
["Blutquell"] = {
314433,
314443,
314449,
},
["Zauberauswahl von Shek'zara"] = {
314434,
},
["Wolkenwanderer erhöhen"] = {
314435,
},
["Wolkenwanderer senken"] = {
314436,
},
["Vulpin erhöhen"] = {
314438,
},
["Ara'lon beschwören"] = {
314439,
314441,
},
["Vulpin senken"] = {
314440,
},
["Larion erhöhen"] = {
314444,
},
["Beschwörung des gefallenem Baums starten"] = {
314445,
},
["Larion senken"] = {
314446,
},
["Niya beschwören"] = {
314447,
314448,
},
["Blutrote Fontäne"] = {
314452,
314457,
1318731,
},
["Terrapin Visual"] = {
314453,
},
["Schmetternder Satz"] = {
314454,
},
["In Konvergenzphase"] = {
314456,
},
["Drakas Anleitung"] = {
314465,
314641,
},
["Wütend machen"] = {
314466,
},
["[INTERNAL, DNT] Encounter Cleanup"] = {
314468,
},
["Angriff"] = {
314475,
315099,
431619,
431621,
1217597,
1257611,
},
["Kaskadierender Schrecken"] = {
314477,
314478,
314483,
442248,
442269,
442270,
442271,
},
["Animastoß"] = {
314479,
319617,
323161,
323341,
},
["Cancel Azshara Exclusion Aura [DNT]"] = {
314480,
},
["Fake Azshara Credit [DNT]"] = {
314482,
},
["Nachtschrecken rufen"] = {
314484,
},
["Tank Joins (DNT)"] = {
314485,
},
["Fake N'Zoth Credit [DNT]"] = {
314490,
},
["[DNT] Fearbreaker"] = {
314495,
},
["Leckerer Knochen"] = {
314497,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Mogu"] = {
314500,
314501,
},
["Fluchbruch"] = {
314502,
},
["Bösartige Inspiration"] = {
314503,
314504,
},
["Beschwörung von Ara'lon abbrechen"] = {
314505,
314506,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Grand Empress"] = {
314507,
314512,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Sun King"] = {
314508,
314513,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Aqir"] = {
314509,
314514,
},
["Beschwörung von Niya abbrechen"] = {
314510,
314511,
},
["[DNT] Scene"] = {
314515,
314548,
314712,
314788,
314830,
314832,
315114,
315115,
315159,
319354,
319355,
339134,
416814,
434471,
470916,
1223646,
1223953,
1233374,
1248174,
},
["Leerenreise"] = {
314517,
315344,
320685,
},
["Negationsschmettern"] = {
314518,
},
["Enter Dungeon (DNT)"] = {
314521,
},
["N'Zoth Defeated [DNT]"] = {
314523,
},
["Tasty Bone Location Ping location"] = {
314525,
},
["Invasive Gedanken"] = {
314526,
},
["Carrying Suspicious Crate [DNT]"] = {
314528,
},
["Drop Crate [DNT]"] = {
314529,
},
["Leave (DNT)"] = {
314532,
1236773,
},
["MoP: Absturz im Jadewald"] = {
314534,
},
["Summon Crate [DNT]"] = {
314535,
},
["MoP: Intro der Horde"] = {
314537,
},
["MoP: Intro der Allianz"] = {
314538,
},
["MoP: Explosion des Schildkrötenboots"] = {
314539,
},
["[DNT] Summon Ravenous Fleshfiend"] = {
314541,
},
["MoP: Zerstörung der Jadestatue"] = {
314542,
},
["MoP: Ballonfahrt - Wiederholung"] = {
314543,
},
["MoP: Landung des Allianzschiffs - Wiederholung"] = {
314544,
},
["MoP: Landung des Hordenschiffs - Wiederholung"] = {
314545,
},
["Konfrontation im Thronsaal von Lordaeron - Allianz"] = {
314547,
},
["Konfrontation im Thronsaal von Lordaeron - Horde"] = {
314549,
},
["Das Blatt wendet sich in Lordaeron"] = {
314550,
},
["Ankunft in Zandalar - Horde"] = {
314551,
},
["Rastakhans Pakt mit Bwonsamdi"] = {
314552,
},
["Wurmgericht für den Hund"] = {
314553,
},
["Ankunft in Kul Tiras"] = {
314554,
},
["Anklägerin beschwören"] = {
314555,
314638,
358160,
},
["Reich der Qual"] = {
314556,
},
["Schrecken der Dunkelküste"] = {
314557,
},
["Ein unerwartetes Wiedersehen"] = {
314560,
},
["Intro zu Azsharas Aufstieg - Allianz"] = {
314562,
},
["Intro zu Azsharas Aufstieg - Horde"] = {
314563,
},
["Finale zu Azsharas Ewiger Palast"] = {
314564,
},
["Priest Join (DNT)"] = {
314567,
},
["DPS 1 Joins (DNT)"] = {
314570,
},
["DPS 2 Joins (DNT)"] = {
314571,
},
["Bresche des Gladiators"] = {
314572,
314576,
},
["Leerenverwundbarkeit"] = {
314573,
},
["Dog Ping Sinew Chewers"] = {
314580,
},
["Schattenhafter Nexus"] = {
314581,
},
["[DNT] Summon Mindrend Tentacle"] = {
314588,
},
["Gedankenbenebelndes Toxin"] = {
314593,
449250,
},
["Send Event: Fly Away [DNT]"] = {
314595,
},
["Kael'thas verschwinden lassen"] = {
314596,
},
["Blocker: No Kael'thas Aura"] = {
314603,
},
["Verderbende Salve"] = {
314604,
},
["Glimmerfliege verärgern"] = {
314605,
},
["Kael'thas' Überzeugung"] = {
314613,
314637,
},
["Angst vor der Leere"] = {
314614,
},
["[DNT] All Phases"] = {
314615,
},
["Tod durch Dunkelheit"] = {
314616,
},
["Zerschmetternde Klauen"] = {
314618,
316598,
455543,
},
["Ny'alothisches Leerenritual"] = {
314624,
314626,
314627,
314631,
},
["Gesundheit festlegen (zufällig 1%-5%)"] = {
314629,
},
["CJBall"] = {
314633,
},
["Sonnenfuror"] = {
314635,
341316,
},
["[DNT] Whispers of N'Zoth"] = {
314639,
},
["Anklägerin verlassen"] = {
314640,
},
["Kreuzweg"] = {
314642,
},
["Ride the Carriage [DNT]"] = {
314651,
},
["Visible Ride Aura TBD Seat 7"] = {
314652,
347762,
},
["Visible Ride Aura TBD Seat 8"] = {
314653,
347763,
},
["Bebender Sand"] = {
314659,
314680,
},
["Carriage Interact [DNT]"] = {
314661,
},
["Summon Manifestations 1 [DNT]"] = {
314666,
314672,
314673,
},
["Funke der Unerschütterlichen Kraft"] = {
314671,
314678,
314679,
},
["[DNT] Credit - 10% Defended"] = {
314674,
},
["Necrotic Weather Effect (DNT)"] = {
314675,
},
["Ping Guardians: Kael'thas Hop On Carriage [DNT]"] = {
314677,
},
["Bestie der Bastion beschwören"] = {
314683,
},
["Hauch des ewigwährenden Geistes"] = {
314685,
314686,
314689,
},
["Automatenkonsole freischalten"] = {
314688,
314692,
},
["[DNT] Eternal Forge Located"] = {
314690,
},
["Fermentierende Purianfrucht"] = {
314693,
},
["Healbot AI Mk I"] = {
314694,
314695,
},
["Abyssische Lanze"] = {
314696,
1267207,
1268598,
1268646,
1268647,
},
["RP Scene Convo"] = {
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
["Teleport Cosmetic"] = {
314699,
315460,
},
["[DNT] Kyrian FX 01"] = {
314700,
},
["Ausgeburt der Leere"] = {
314703,
},
["[DNT] Kyrian FX 02"] = {
314704,
},
["Xaneshs Teleport"] = {
314707,
},
["Konzentriertes Sonnenlicht"] = {
314709,
314711,
314718,
314719,
},
["Fruchtpunkte erhöhen"] = {
314710,
},
["Harmonisches Windspiel"] = {
314737,
},
["[DNT] Kyrian FX 03"] = {
314738,
},
["[DNT] Kyrian Missile - Base to Chest"] = {
314739,
},
["\"Mitten ins Herz\" abgebrochen"] = {
314740,
},
["Schröpfer anzeigen"] = {
314741,
314747,
314753,
},
["~Play RTC: Fallen Tree Swarmed"] = {
314743,
314744,
},
["[DNT] FlyFly"] = {
314746,
},
["Animakanister"] = {
314749,
314783,
323931,
},
["[DNT] Anima Beam"] = {
314750,
},
["[DNT] Empowered Area Aura (0.5 Scale)"] = {
314751,
},
["Im Questbereich"] = {
314757,
343949,
369377,
},
["Cosmetic Dust Base"] = {
314760,
},
["Cosmetic - Drust Spectral Form"] = {
314761,
},
["Spucktruhe"] = {
314762,
},
["Unkontrollierter Hunger"] = {
314764,
},
["Feenbombe"] = {
314765,
314766,
335706,
335707,
},
["Theotars Führung"] = {
314767,
314768,
332321,
},
["Lady Mondbeeres Geschenk"] = {
314772,
332435,
335686,
335914,
335916,
344131,
},
["Feenflügel abbrechen"] = {
314773,
335494,
335716,
335717,
},
["Kill Credit: Normal Interact"] = {
314775,
},
["Kill Credit: Small Interact"] = {
314776,
},
["Fährtenleserin Samara pingen"] = {
314779,
314780,
},
["Gruselige Fackel halten"] = {
314786,
333397,
},
["Spiegel der Qual"] = {
314793,
337048,
345417,
345977,
347436,
},
["Siegesaura"] = {
314795,
},
["Kohlenpfanne der Seelenwache aktivieren"] = {
314799,
},
["Befallener Wüstenwanderer"] = {
314800,
},
["Dünne Luft"] = {
314805,
314919,
},
["Seelenwachenfackel halten"] = {
314809,
},
["[DNT] Enable Threat Zones"] = {
314811,
344134,
},
["Klebriger Spritzer"] = {
314812,
314813,
},
["Seelenbruchbogen"] = {
314814,
314815,
314845,
314848,
},
["Seelenbruchpfeil"] = {
314817,
},
["[DNT] Red Anima State"] = {
314818,
},
["Gefräßiges Tentakel"] = {
314820,
314824,
},
["Ping Lady Dana'triss [DNT]"] = {
314822,
},
["Machtexplosion"] = {
314823,
},
["Rachsüchtiger Pyroschlag"] = {
314825,
317643,
},
["Zusatzangriff"] = {
314827,
},
["Zweihandwaffenspezialist"] = {
314829,
},
["[DNT] Zone Ambience"] = {
314831,
},
["Bomberangriff abgeschlossen"] = {
314833,
335712,
350255,
366460,
399676,
400501,
},
["Cosmetic Orb Channel"] = {
314837,
},
["Spott von Krator Gol"] = {
314839,
},
["Nekrokristall tragen"] = {
314841,
},
["Permanentes Totstellen (betäubt, nicht aufspürbar, immun, WADead04)"] = {
314842,
},
["Gabe des Verderbers"] = {
314843,
},
["Animaversorgung"] = {
314846,
319782,
319783,
},
["Animaabsolution"] = {
314849,
},
["Ausufernde Finsternis"] = {
314850,
314851,
},
["Schattengeschossangriff"] = {
314853,
314854,
314855,
},
["Leerenberührte Fangzähne"] = {
314861,
314862,
},
["Verdunkeltes Protoplasma"] = {
314863,
},
["Schattenbündnis"] = {
314867,
322105,
},
["Schrei aus der Tiefe"] = {
314868,
},
["Giftstrom"] = {
314872,
314876,
},
["Eingefrorene Beschwörung"] = {
314873,
},
["Portal in den Wahnsinn"] = {
314875,
314877,
314879,
},
["Welle der Hysterie"] = {
314880,
},
["Anima-bound Wraps - Turn-in"] = {
314888,
},
["Gedanken erforschen"] = {
314889,
314891,
314892,
},
["Berstendes Tentakel"] = {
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
["Visektus"] = {
314898,
331833,
},
["Cosmetic - Goo Puddle"] = {
314899,
},
["Versteck der Gormmatriarchin entdeckt"] = {
314900,
},
["Matriarchinnenhöhlenemote 1"] = {
314901,
314902,
},
["Seelenwoge"] = {
314912,
314926,
348134,
},
["Summon Manifestations 2 [DNT]"] = {
314913,
314914,
314915,
},
["Summon Manifestations 3 [DNT]"] = {
314918,
},
["Fragmentierter Strahlenkranz"] = {
314920,
314922,
314930,
314956,
314958,
},
["Adlergestalt"] = {
314921,
},
["Animakern leeren"] = {
314923,
314924,
},
["Buzzer Beater Achievement Tester"] = {
314928,
},
["Auge des Kerkermeisters: Seelenwoge"] = {
314932,
},
["Nekrotischer Wächter"] = {
314934,
},
["Glanzexplosion"] = {
314935,
},
["Schmiedenschlag"] = {
314937,
},
["Herz einstimmen"] = {
314940,
315005,
315007,
},
["Zonenknopf für Rune 1"] = {
314941,
},
["\"Restless Dreamer\" First Conversation"] = {
314945,
},
["Genug geredet"] = {
314946,
},
["Test Summon Void Orb"] = {
314947,
},
["Dome Cosmetic"] = {
314948,
315089,
},
["Auge des Kerkermeisters: Gejagt"] = {
314949,
},
["Fog FX"] = {
314950,
},
["[DNT] LT Ghost VFX"] = {
314951,
},
["Gebackene Leerenflosse"] = {
314959,
},
["K'Bap"] = {
314960,
},
["Dubiose Delikatesse"] = {
314961,
},
["Grässliches Gulasch"] = {
314962,
},
["Gegrillter Knirscher"] = {
314963,
},
["Cancel and Cleanup Quest 01 [DNT]"] = {
314964,
},
["Cancel and Cleanup Quest 04 [DNT]"] = {
314965,
},
["Scene 1A - Jealousy [DNT]"] = {
314968,
},
["Scene 1B - Arrogance [DNT]"] = {
314971,
},
["Scene 1C - Greed [DNT]"] = {
314972,
},
["Scene 2A - Lich King [DNT]"] = {
314976,
},
["Scene 2B - Void Lords [DNT]"] = {
314977,
},
["Scene 2C - Burning Legion [DNT]"] = {
314978,
},
["Scene 3 - All of Them [DNT]"] = {
314979,
},
["Start Inquisition [DNT]"] = {
314981,
},
["Force Cast: Determine Which Step I'm On [DNT]"] = {
314982,
},
["Send Event: Sins 1 [DNT]"] = {
314983,
},
["Send Event: Sins 2 [DNT]"] = {
314984,
},
["Send Event: Sins 3 [DNT]"] = {
314985,
},
["Echo der Äonen"] = {
314988,
},
["Xavius darstellen"] = {
314989,
344486,
},
["Cleanup NPCs"] = {
314990,
},
["Illidan darstellen"] = {
314991,
},
["Mana sammeln"] = {
314997,
315204,
315205,
315236,
},
["Schattenmeißel"] = {
315000,
1260707,
},
["Runenmarkierung"] = {
315001,
},
["Zonenknopf für Rune 2"] = {
315004,
},
["Zonenknopf für Rune 3"] = {
315006,
},
["\"Rastlose Träumerin\" abgebrochen"] = {
315008,
},
["\"Rastlose Träumerin\" abgeschlossen"] = {
315009,
},
["Berstende Schatten"] = {
315011,
315012,
315013,
},
["Elfenbeinwolkenschlange"] = {
315014,
},
["Missile: Expelled Anima (Kael'thas Visions) [DNT]"] = {
315015,
},
["Kokon der Träumerin gebunden"] = {
315016,
},
["Schließendes Portal"] = {
315017,
},
["Wächtersensor"] = {
315020,
},
["Missile: Absorb Anima [DNT]"] = {
315021,
},
["Wächterstecher"] = {
315022,
315023,
427826,
},
["Sentry Ping (DNT)"] = {
315024,
315028,
315030,
315031,
315032,
315033,
},
["[DNT] Teleport - Chamber of Heart"] = {
315034,
},
["Tiefe Leere"] = {
315039,
315041,
},
["Despawn All Clones [DNT]"] = {
315044,
376453,
397522,
397546,
407050,
1280216,
},
["Entwickeltes Exemplar beschwören"] = {
315045,
315047,
315048,
315049,
315050,
315051,
},
["Visionsform"] = {
315052,
315053,
315110,
},
["Haustierkampfdungeon: Schwarzfelstiefen"] = {
315054,
},
["Cosmetic Kneel"] = {
315055,
},
["Wächter sichtbar"] = {
315057,
},
["Käferduoerfolgszauber A"] = {
315058,
},
["Animabehälter"] = {
315061,
},
["Sins Credit"] = {
315068,
315069,
},
["Ping Self and Summons On Lich Death [DNT]"] = {
315078,
},
["Flammen des Zorns"] = {
315084,
389694,
395001,
},
["Finstere Schatten"] = {
315085,
},
["Automatischen Angriff des Totenbeschwörers überschreiben"] = {
315086,
},
["Drachenzahn"] = {
315087,
},
["Venthyrillusion"] = {
315091,
},
["Eisenspurt"] = {
315095,
},
["Lebende Kammer"] = {
315097,
},
["[DNT]Clear Dialogue And Flag Quests"] = {
315105,
},
["Animairrwisch beschwören"] = {
315109,
},
["Erinnerung"] = {
315116,
335957,
335967,
336285,
340425,
340429,
434318,
442980,
443034,
443060,
457305,
457321,
457876,
1255183,
1255184,
1304189,
},
["Käferduoerfolgszauber B"] = {
315117,
},
["Käferduoerfolgszauber C"] = {
315120,
},
["Käferduoerfolgsdeckung"] = {
315128,
},
["Vertrauensfall"] = {
315130,
},
["Gigantischer Grrloc"] = {
315132,
419567,
},
["Visionen betreten"] = {
315136,
},
["Der Tarragrue ist nahe"] = {
315137,
},
["Furorions erste Verwandlung"] = {
315140,
320348,
},
["Seuchenbottich deaktivieren"] = {
315141,
},
["Furorions Verwandlung entfernen"] = {
315142,
},
["Der Spur folgen"] = {
315143,
},
["Mortegoresiegel ermächtigen"] = {
315144,
315170,
315172,
315173,
},
["Visionen verlassen"] = {
315147,
},
["Cosmetic - Runes"] = {
315148,
315167,
315171,
315174,
},
["Die Ewige Flamme erfüllen"] = {
315151,
315152,
},
["Ping Huln"] = {
315153,
315239,
315824,
315835,
315836,
315837,
321788,
},
["Auge der Verderbnis"] = {
315154,
315161,
315169,
315270,
},
["Ende des Traums betreten"] = {
315155,
315223,
337455,
},
["Bibliotheksverteidigung"] = {
315156,
315157,
315158,
315164,
315166,
},
["Ende des Traums verlassen"] = {
315160,
337450,
},
["[DNT] Convo - Pre-Attack"] = {
315162,
},
["Spiegelkonstruktion"] = {
315165,
},
["Greifende Tentakel"] = {
315175,
315176,
330897,
337097,
1282887,
1282889,
},
["Abomination - Visual - Prop - Weapon Pack"] = {
315177,
},
["Chat Whisper Points 0 @ Target"] = {
315181,
},
["Draining Anima [DNT]"] = {
315183,
},
["Selbstverblendung"] = {
315184,
315186,
315197,
318392,
318393,
319694,
319695,
319701,
},
["Archivist Visual"] = {
315188,
},
["[DNT] Black Empire Image"] = {
315191,
},
["Wildes Buch"] = {
315192,
315193,
},
["[COSMETIC, DNT] Intro 2"] = {
315200,
},
["Die Ewige Flamme"] = {
315209,
},
["[DNT] Countess Mirror Teleport"] = {
315210,
315213,
},
["Flammenfelder"] = {
315212,
315238,
},
["Mana darbieten"] = {
315216,
315227,
315228,
},
["Huln beschwören"] = {
315217,
323389,
},
["Beschwörung aufrechterhalten: Huln"] = {
315218,
},
["Mu'ar"] = {
315221,
},
["Leerenvernarbter Anubisath"] = {
315225,
},
["Knochenauswuchs"] = {
315226,
315234,
315245,
315435,
315436,
320428,
320429,
320430,
320431,
323022,
323052,
323055,
},
["Schwarmbrut der Aqir"] = {
315229,
},
["Glimmerfliegen"] = {
315230,
321436,
322245,
322264,
322265,
322266,
},
["Ra'kim"] = {
315231,
},
["Cosmetic - Obelisk"] = {
315232,
},
["Hymne der Reinheit"] = {
315233,
338911,
},
["Assassine"] = {
315237,
},
["Pellen"] = {
315240,
},
["Ruf des Tiefenherren"] = {
315243,
315244,
315246,
},
["Rauchender Kopf"] = {
315248,
},
["Ping Accuser, Kael'thas and Draka"] = {
315249,
},
["Phase 3: Der Prophet"] = {
315253,
},
["Illusionäre Jünger"] = {
315255,
315256,
},
["Sicherheitsmaßnahmen außer Kontrolle"] = {
315260,
315262,
},
["[DNT] Countess Mirror Teleport Back"] = {
315264,
},
["Vitaportal"] = {
315265,
},
["Flinkflügelfackel"] = {
315266,
},
["Unsägliches Wissen"] = {
315267,
315272,
},
["Krone der Ernter"] = {
315268,
315570,
315684,
332853,
354219,
},
["Entschlossenheit der Verlassenen"] = {
315273,
315310,
},
["[DNT] Summon Dellorah"] = {
315274,
315275,
319459,
},
["Spiegelteleport: Nach Maldraxxus"] = {
315280,
},
["Spiegelteleport: Von Maldraxxus"] = {
315283,
},
["[DNT] Wave Event 01"] = {
315284,
},
["Schlüsselsteinaffix hinzufügen: Erweckt"] = {
315287,
},
["Zauberstab der Erfrierung"] = {
315288,
315289,
315293,
337194,
},
["C'Thummel"] = {
315290,
},
["Energy Bar Color"] = {
315294,
348742,
},
["Leerenvernarbter Hase"] = {
315297,
},
["Leerenvernarbte Katze"] = {
315298,
},
["Eisige Herzrinde"] = {
315300,
315312,
315313,
},
["Leerenvernarbte Ratte"] = {
315301,
},
["Anomalus"] = {
315302,
},
["Leerenvernarbter Käfer"] = {
315303,
},
["Miefer"] = {
315304,
},
["Light up Stalkers"] = {
315307,
},
["Light down Stalkers"] = {
315308,
},
["Spektralzaumzeug"] = {
315314,
315315,
},
["Unterirdische Stacheln"] = {
315316,
},
["Intro des Zehntherrn"] = {
315318,
},
["Spektraler Hafer"] = {
315319,
347978,
},
["Befehlskristall manipulieren"] = {
315320,
},
["Animablase"] = {
315321,
},
["Ysera"] = {
315323,
315332,
},
["[DNT] Send Event - Stage 1 Done"] = {
315324,
},
["The Tithelord Intro - Mihaela"] = {
315325,
},
["The Tithelord Intro 03 - Clean Up"] = {
315328,
},
["The Tithelord Intro 04 - Clean Up Mihaela Only"] = {
315329,
},
["Zelt"] = {
315331,
},
["[DNT] Mirror to Countess"] = {
315333,
},
["Lagerfeuer"] = {
315334,
315335,
398818,
},
["[DNT] Wave Event 02"] = {
315337,
},
["[DNT] Wave Event 03"] = {
315338,
},
["K'nuffig"] = {
315339,
},
["Zwischen die Augen"] = {
315341,
},
["Traumfänger A - Start"] = {
315343,
},
["Den Tempel angreifen"] = {
315345,
},
["[DNT] Sand Pile"] = {
315346,
},
["Die Steingeborenen - Aufräumen"] = {
315347,
},
["Ping Ysera"] = {
315348,
335999,
},
["Ysera getötet"] = {
315351,
315500,
},
["Verderbtes Tentakel"] = {
315353,
},
["Moderhauch"] = {
315355,
},
["Reittierwechsler"] = {
315356,
315357,
},
["Tunnelgräber der Aqir"] = {
315360,
},
["Larionbeobachtung"] = {
315361,
},
["Groll des Gladiators"] = {
315362,
315364,
315391,
315392,
316008,
},
["Zwergkamel"] = {
315363,
},
["Griff der Gräfin"] = {
315365,
},
["Verfluchter Dünenwächter"] = {
315367,
},
["Heilige Explosion"] = {
315369,
},
["Bösartiger Lauerer"] = {
315370,
},
["Jadeverteidiger"] = {
315371,
},
["Windfederküken"] = {
315372,
},
["Gleve des Leidens"] = {
315373,
},
["Check Distance"] = {
315374,
315375,
315376,
},
["Traumfänger B - Start"] = {
315377,
},
["Traumfänger C - Start"] = {
315378,
},
["Beschwörung aufrechterhalten: Shandris"] = {
315380,
},
["Beschwören: Shandris"] = {
315381,
},
["Beschwörung aufrechterhalten: Qadarin"] = {
315382,
},
["Beschwören: Qadarin"] = {
315384,
},
["Portal Eye Cosmetic"] = {
315389,
},
["Chat Whisper Points 0 @ Self"] = {
315390,
},
["Traumfängerende"] = {
315397,
},
["Dreamcatcher A Credit"] = {
315398,
},
["Foliant des Transports"] = {
315399,
},
["Teleport: Nekropole"] = {
315402,
320594,
334637,
353033,
},
["Il'gynoths Flüstern"] = {
315403,
315404,
315478,
315479,
315483,
315486,
315487,
},
["Fliegen abbrechen"] = {
315408,
315409,
},
["[DNT] Stomp"] = {
315412,
},
["[DNT] Emerging"] = {
315420,
},
["Das Ende des Traums beenden"] = {
315421,
315422,
},
["Dreamcatcher B Credit"] = {
315423,
},
["Dreamcatcher C Credit"] = {
315424,
},
["[DNT] Mikanikos Holding Bubble of Crown Materials"] = {
315425,
},
["Kriegsschlange der Rajani"] = {
315427,
},
["Zauber der Transportation"] = {
315430,
317839,
318015,
320466,
320754,
326613,
327061,
328607,
328614,
328636,
328637,
334622,
334624,
341485,
359056,
},
["Zerstörte Barrikade"] = {
315432,
},
["Foliant der unaussprechlichen Köstlichkeiten"] = {
315434,
316389,
},
["[DNT] Metals"] = {
315438,
},
["[DNT] Splat"] = {
315439,
},
["Beflügelter Vorstoß"] = {
315441,
316845,
},
["Recht des Todes"] = {
315442,
324128,
324164,
324165,
337430,
341340,
},
["Monströse Gliedmaße"] = {
315443,
323710,
323798,
323950,
335486,
335933,
340735,
383312,
383315,
431048,
440346,
1263566,
1263568,
1263569,
},
["Yseras Gesundheit sinkt"] = {
315444,
315447,
},
["Baldachin verstauen"] = {
315445,
},
["Baldachin auspacken"] = {
315446,
},
["Death Credit"] = {
315448,
},
["Cast Guardians [DNT]"] = {
315450,
},
["Clear Guardians [DNT]"] = {
315451,
345747,
345748,
},
["Tapferer Blitz"] = {
315454,
342168,
348019,
},
["Reittier auf Aktionsleiste legen"] = {
315462,
315488,
315489,
},
["Cosmetic Hang Upside Down"] = {
315463,
},
["Messer erschaffen"] = {
315467,
315602,
},
["[DNT] Bell Cosmetic 1"] = {
315469,
},
["Knife Cosmetic"] = {
315470,
},
["Zustandsaura abbrechen"] = {
315472,
},
["[DNT] Bell Cosmetic 2"] = {
315474,
},
["Einsetzen"] = {
315476,
},
["[DNT] Bell Cosmetic 3"] = {
315477,
},
["Draven fliegt in den Spiegel"] = {
315482,
},
["[DNT] Obsidian"] = {
315484,
},
["Cosmetic - Offhand Book"] = {
315493,
},
["Gefahrenzone: Großer Ritualobelisk"] = {
315494,
},
["[INTERNAL, DNT] Kill Trash"] = {
315498,
330494,
},
["[DNT] Eternal Flame"] = {
315499,
},
["Visuals"] = {
315501,
315503,
315693,
318354,
327438,
338943,
1250483,
},
["[DNT] Trigger Summons"] = {
315504,
},
["Gültig"] = {
315509,
},
["Ping Skeletons [DNT]"] = {
315510,
339439,
},
["Knochenbindungsfalle"] = {
315511,
339440,
},
["[DNT] Mikanikos Work on Forge"] = {
315518,
315519,
},
["Inanimate Skeleton [DNT]"] = {
315523,
},
["Das Auge des Kerkermeisters"] = {
315525,
334745,
},
["[DNT] Summon Alwin"] = {
315528,
},
["Meisterhaft"] = {
315529,
315530,
315531,
320253,
},
["Cosmetic Stoneform"] = {
315536,
330971,
335592,
345968,
},
["[DNT] Emissary Tracker: Amathet"] = {
315538,
315539,
},
["Book Tornado Visuals [DNT]"] = {
315540,
},
["[DNT] Emissary Tracker: Aqir"] = {
315541,
315542,
},
["[DNT] Emissary Tracker: Mantid"] = {
315547,
315548,
},
["Vielseitig"] = {
315549,
315552,
315553,
320259,
},
["[DNT] Emissary Tracker: Mogu"] = {
315550,
315551,
},
["Schwerwiegend"] = {
315554,
315557,
315558,
320261,
},
["[DNT] Emissary Tracker: N'Zoth (Uldum)"] = {
315555,
315556,
},
["[DNT] Emissary Tracker: N'Zoth (Vale)"] = {
315559,
315560,
},
["Anker aktivieren"] = {
315562,
315893,
},
["Tyrandes Ankunft"] = {
315566,
315568,
},
["~Voras Phasing"] = {
315567,
},
["Augenblick der Klarheit"] = {
315573,
315574,
318239,
},
["Ping Necromancer [DNT]"] = {
315577,
},
["Im Tempel"] = {
315581,
},
["Fluch der Ernter"] = {
315583,
315612,
},
["Vitageladen"] = {
315586,
315787,
316522,
},
["Schröpfer"] = {
315590,
315591,
315592,
},
["Autorität von Revendreth"] = {
315593,
329350,
329887,
329896,
340716,
341092,
341093,
341174,
},
["Venthyrfähigkeit"] = {
315594,
},
["Freisetzen"] = {
315595,
},
["Miasmaimmunität"] = {
315596,
},
["Aufwärtsschub"] = {
315597,
},
["Emeni beschwören"] = {
315598,
315599,
315934,
315935,
322731,
322732,
341961,
359896,
359897,
},
["Einarbeiten"] = {
315610,
},
["Azeroths Träne"] = {
315613,
315629,
},
["Alwin ist nahe"] = {
315614,
},
["Bunny Shouter [DNT]"] = {
315615,
},
["Kunstvoller Voldunaischmuck"] = {
315616,
},
["[DNT] Cancel Alwin Aura"] = {
315619,
},
["Exotisch gewürzte Karotte"] = {
315623,
},
["Gefesselter Verstand"] = {
315624,
},
["Kriegskupfer der Prachtmeers"] = {
315627,
},
["Foliant des Gezeitensprechers"] = {
315628,
},
["Daelos beschwören"] = {
315630,
315631,
},
["Enzymleitung ziehen"] = {
315634,
},
["Animaleitungsstrahl"] = {
315635,
315670,
},
["Conversation to Threat List [DNT]"] = {
315636,
315646,
315652,
315653,
315654,
315655,
},
["Insigne des gefallenen Soldaten"] = {
315638,
315649,
},
["Ping Self - If Demon Creator Fails Condition"] = {
315639,
},
["[DNT] Maintain Aura: Crown of the Harvesters 01"] = {
315641,
},
["[DNT] Credit - Void Conduit"] = {
315644,
315726,
},
["Kill Credit to Threat List [DNT]"] = {
315657,
},
["Animaleitung anbringen"] = {
315661,
315662,
},
["Figur von Jani"] = {
315663,
},
["Gallenleitung ziehen"] = {
315666,
},
["Kill Credit: Interrogation Complete [DNT]"] = {
315669,
},
["Animaleitung abbrechen"] = {
315676,
},
["N'Zoths Gunst"] = {
315678,
315679,
},
["Emeni"] = {
315680,
325188,
},
["Die grasigen Hügel des Drosselrankentals"] = {
315682,
},
["[DNT] Maintain Aura: Crown of the Harvesters 02"] = {
315686,
},
["Kombinieren..."] = {
315688,
},
["Scheusale von Sündensturz beschwören"] = {
315692,
},
["Summon Crystal [DNT]"] = {
315694,
},
["Neusequenzierung"] = {
315695,
},
["Einhalt"] = {
315700,
315702,
315709,
},
["Summon Gargoyle [DNT]"] = {
315701,
},
["Zerstückelungswindungen"] = {
315712,
315713,
315714,
},
["Permanent Feign Death (Crit Wound Anim Kit + Stun) (No Movement)"] = {
315719,
},
["[DNT] Ping Fans"] = {
315721,
},
["Seelenspringer"] = {
315729,
},
["Reinheit der Weltenseele"] = {
315730,
316922,
},
["Ping Speaker"] = {
315731,
348052,
},
["[DNT] Ping Questgivers"] = {
315735,
315861,
327047,
327081,
},
["Leerengeladen"] = {
315736,
1227475,
},
["Konstrukt"] = {
315738,
323564,
},
["Leiche tragen"] = {
315739,
339358,
339429,
356266,
356363,
},
["Energiegeladene Animaleitung"] = {
315741,
315743,
},
["Animaerfüllter Schlag"] = {
315745,
},
["Periodic Agony World State Updater"] = {
315754,
},
["Autorität verliehen"] = {
315755,
},
["Kristall transmutieren"] = {
315756,
},
["Schemenhundebiss"] = {
315757,
},
["Leerenschleier"] = {
315763,
315774,
1227516,
1270779,
},
["Stein transmutieren"] = {
315764,
},
["Interact (Summon General Draven) [DNT]"] = {
315768,
},
["Reverse Cast: Ride [DNT]"] = {
315770,
319947,
356476,
362604,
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
["Anim Test - Cast to Channel"] = {
315775,
},
["Anim Test - Submerge to Submerged to Emerge"] = {
315776,
},
["[DNT] Ping Plague Deviser"] = {
315777,
},
["[DNT] Ping Plague Deviser - Cauldron Last"] = {
315778,
},
["[DNT] Ping Plague Deviser - Venom Last"] = {
315779,
},
["[DNT] Ping Plague Deviser - Spores Last"] = {
315781,
},
["Schlammbedeckt"] = {
315786,
},
["Initial Rp Credit [DNT]"] = {
315792,
},
["Daelos"] = {
315794,
},
["[DNT] Force Cast - Ping"] = {
315795,
},
["[DNT] Cancel - Instill Life"] = {
315797,
},
["Verkrüppler"] = {
315802,
315803,
315804,
315805,
315806,
},
["Leuchtende Azeritgeode"] = {
315809,
},
["Schutz der Unvorstellbaren Brillanz"] = {
315810,
},
["Abzeichen des Prunkvollen Wächters"] = {
315811,
},
["Fermentierte Mixtur"] = {
315814,
},
["[DNT] Spell Haste Scaling w/ Group Size"] = {
315815,
},
["Scharfer Trank"] = {
315817,
},
["Scharfer Atem"] = {
315819,
},
["Vermummt"] = {
315831,
},
["[DNT] Bell of Transport"] = {
315833,
},
["Schleimgeburt"] = {
315839,
},
["Trägheitstrank"] = {
315845,
316100,
},
["Drache der Vier Winde"] = {
315847,
},
["Übelkeitstrank"] = {
315849,
},
["[DNT] Piing Prisoner"] = {
315852,
},
["Shift Phase [DNT]"] = {
315855,
329411,
331351,
342289,
352240,
354181,
422421,
},
["Cancel Shift Phase and Despawn [DNT]"] = {
315856,
343914,
343915,
348399,
},
["Kaskadierendes Desaster"] = {
315857,
},
["Forschungsarchivdatenbank"] = {
315863,
},
["Schattenhaftes Tor"] = {
315864,
},
["Animabehälter werfen"] = {
315869,
346242,
},
["Beschwören: Maximus"] = {
315870,
},
["Beschwören: Floki"] = {
315871,
},
["Anim Test - ReadySpellOmni -> SpellCastOmni -> ChannelCast"] = {
315873,
},
["Anim Test - ReadyOmni to CustomSpell01"] = {
315874,
},
["Zorn von N'Zoth"] = {
315875,
316198,
},
["Heiliges Relikt"] = {
315879,
317829,
1245872,
},
["Emeniseele ausgewählt"] = {
315883,
},
["Leere der Stille"] = {
315887,
315890,
315892,
},
["Cancel Shift Phase [DNT]"] = {
315896,
331352,
354187,
},
["[DNT] IN Redelav Hall"] = {
315898,
},
["Synapsentod"] = {
315899,
},
["Ätzenden Aqir verschwinden lassen"] = {
315905,
},
["Tentakelrock"] = {
315908,
315909,
315917,
315922,
315923,
},
["[DNT] Start 8.3 Main Line"] = {
315911,
315912,
315914,
315915,
},
["Unerbittliche Verfolgung"] = {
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
["~Verschlinger zerlegen aufräumen"] = {
315920,
},
["Credit: Dragon Remains"] = {
315925,
},
["Post Emeni Quests"] = {
315929,
},
["Ra-dens Energieschub"] = {
315950,
},
["Schleier der Seelenpein erschaffen"] = {
315953,
},
["Schwarze Narbe"] = {
315954,
},
["Rute der Wiedergewinnung"] = {
315956,
},
["Gorm befrieden"] = {
315957,
},
["Teleport nach Stadt Mechagon"] = {
315958,
319451,
},
["Panikerfüllt"] = {
315963,
},
["[DNT] Condemn Soul"] = {
315977,
},
["[DNT] Relinquish Soul"] = {
315981,
},
["Verderbtes Neuron"] = {
315982,
318896,
},
["[DNT] Create Loot"] = {
315986,
},
["Postmampfer"] = {
315987,
},
["Arglistiges Starren"] = {
315991,
316020,
},
["Resoluter Mut"] = {
315993,
},
["Quälende Einsamkeit"] = {
315999,
},
["[DNT] Spawn Adds"] = {
316000,
316001,
},
["Instabilen Schlick essen"] = {
316002,
},
["Aspektabhärtung"] = {
316006,
},
["Sammlerstück nehmen"] = {
316010,
},
["Gelée Royale"] = {
316026,
},
["Giftigen Kadaver essen"] = {
316030,
},
["Entropischen Kadaver essen"] = {
316031,
},
["Enter Garden ping [DNT]"] = {
316032,
},
["Emeni bewegt sich"] = {
316033,
},
["Nahrung beschwören"] = {
316038,
},
["~Tell Food to Ride"] = {
316039,
},
["Geronnene Spritzer"] = {
316040,
},
["Fragmentierten Geist beschwören"] = {
316041,
},
["Enter Garden credit [DNT]"] = {
316048,
},
["Schlüsselsteinkarte festlegen: Operation: Mechagon - Schrottplatz"] = {
316052,
},
["Schlüsselsteinkarte festlegen: Operation: Mechagon - Werkstatt"] = {
316053,
},
["Gargoyle - Mount Anim Replacements"] = {
316055,
},
["Fallgatterkettenzug"] = {
316058,
},
["Berstender Boden"] = {
316061,
316069,
316070,
316071,
429839,
},
["Animamotor"] = {
316064,
316083,
},
["Verderbte Existenz"] = {
316065,
317276,
},
["[DNT] Shadow of Vexiona VFX"] = {
316067,
},
["Matschtümpel"] = {
316075,
316078,
316497,
316498,
},
["~Szene, klein"] = {
316076,
},
["Zerbrochener Kristall"] = {
316079,
},
["Geisterfesseln"] = {
316082,
323962,
324021,
},
["[DNT] Candle Ping"] = {
316091,
},
["Schrecklicher Schrei"] = {
316093,
350653,
},
["Anima verschlingen"] = {
316096,
316419,
316423,
320307,
350503,
350597,
365268,
},
["Besserung der Aqir"] = {
316097,
},
["[DNT] Enter Phase First Time Cooldown Aura"] = {
316098,
},
["Herz der Dunkelheit"] = {
316101,
317137,
},
["Übelstich"] = {
316102,
316103,
316105,
316106,
},
["Unheilvolle Euphorie"] = {
316107,
324536,
324540,
324557,
417875,
418015,
1253939,
1254057,
},
["[DNT] Failsafe Teleport"] = {
316114,
},
["Todstoßer"] = {
316141,
},
["Donnerknaller"] = {
316152,
},
["Dornen der Aqir"] = {
316181,
},
["Start Event [DNT]"] = {
316190,
356074,
356376,
375060,
391908,
407587,
},
["[DNT] Candle Ping 2"] = {
316195,
},
["Erweckter Schrecken"] = {
316200,
316223,
1313762,
1313763,
1314096,
1314097,
1314100,
1314101,
},
["Mythic Add Creature Cosmetics"] = {
316210,
},
["Dreck spucken"] = {
316212,
316213,
316214,
},
["Visektusstarren"] = {
316221,
331824,
337568,
},
["Giftfontäne"] = {
316222,
421904,
421908,
421915,
421916,
1286873,
1294934,
1294958,
1308947,
},
["Verseuchte Klauen"] = {
316226,
},
["[DNT] Hide Players - Exit Vehicle Cancels"] = {
316228,
},
["Verloren"] = {
316233,
1298796,
},
["Spaltende Stöße"] = {
316235,
316916,
384510,
384512,
440231,
1229313,
},
["Verflucht!"] = {
316238,
318329,
},
["Placeholder Event Announce: Self [DNT]"] = {
316240,
},
["Schreckensobelisk"] = {
316241,
},
["Kiesel animieren"] = {
316244,
},
["Skeletttanz"] = {
316245,
},
["Geringe Steinhaut"] = {
316250,
},
["Grimmschatten abbrechen"] = {
316251,
},
["Schriftrolle der Teleportation"] = {
316255,
},
["Ta'eran beschwören"] = {
316268,
316277,
},
["Lightning Pool Trigger Targetting"] = {
316269,
},
["Lightning Pool Trigger Targetting Aura"] = {
316270,
},
["Dundaes Kleidung"] = {
316272,
},
["Cultist Boss Melee Override"] = {
316273,
},
["Berührung der Pein"] = {
316274,
},
["Wüstenmarodeur"] = {
316275,
},
["Himmelsschrecken der Wüstenwanderer"] = {
316276,
},
["Placeholder Event Announce: Dest [DNT]"] = {
316280,
},
["Fauliges Fleisch"] = {
316281,
316283,
323680,
},
["Befall"] = {
316285,
336782,
336783,
336788,
433740,
1290652,
1294443,
},
["Wissen des Schnitters"] = {
316287,
},
["Test [DNT]"] = {
316288,
332441,
341806,
383890,
401185,
407126,
434971,
452083,
1233427,
1279440,
1279578,
},
["Defend Qadarin credit [DNT]"] = {
316291,
},
["Wissen der Leere"] = {
316292,
},
["Cosmetic Boss Submerge"] = {
316299,
316300,
317288,
},
["Zangen"] = {
316311,
317528,
},
["Bubbling Overflow Cosmetic Missile"] = {
316312,
316313,
},
["Erdklumpen"] = {
316314,
316315,
317531,
317532,
317533,
},
["[DNT] Sinstone Golem Chest"] = {
316316,
},
["Saftigen Knabberer baumeln lassen"] = {
316317,
},
["Tentakel der Herzkammer"] = {
316324,
},
["Abgeschirmte Essenz"] = {
316325,
},
["[DNT] Unstable Memory"] = {
316328,
316365,
},
["Sünden lesen"] = {
316329,
},
["[DNT] Well Fed"] = {
316330,
316335,
316342,
},
["Bösartige Drohne"] = {
316337,
},
["Maulkorb der Netherschmiede"] = {
316338,
},
["Schattendorndrohne"] = {
316339,
},
["Bösartiger Schwärmer"] = {
316340,
},
["Geschwindigkeit des Hufs"] = {
316341,
325938,
},
["Zuckender Parasit"] = {
316343,
},
["Hornschlag"] = {
316344,
},
["[DNT] Treasure Chest Spawn"] = {
316345,
316346,
},
["Fressanfall"] = {
316354,
449733,
449751,
449754,
449757,
449758,
},
["Geflügelter Federfall - Rückstoß zu Beginn"] = {
316356,
},
["Rudimentäre Schwingen"] = {
316357,
342417,
},
["Anhaltende Essenz des Beschwingten"] = {
316359,
},
["Mondbeeres Warnung"] = {
316363,
},
["Astrale Reflexion"] = {
316367,
},
["Gebieter der Schatten"] = {
316368,
},
["Kill Credit: Korayn Found"] = {
316369,
},
["Ping Korayn"] = {
316370,
330559,
330599,
330601,
330603,
334868,
},
["Ardenwaldvortex"] = {
316379,
316380,
},
["Gebieter der Leere"] = {
316384,
},
["Schattenflammenreflexion"] = {
316386,
},
["Ping - Bloody Lump"] = {
316388,
},
["Kissen tragen"] = {
316394,
316535,
},
["Shandris Depart ping [DNT]"] = {
316395,
345117,
345118,
},
["Pflanze tragen"] = {
316396,
},
["Der Blick des Meisters"] = {
316397,
317941,
},
["[INTERNAL, DNT] Phase Control - A"] = {
316398,
},
["[INTERNAL, DNT] Phase Control - B"] = {
316399,
},
["Maintain Summons: Thiernax Ride [DNT]"] = {
316400,
},
["Summon: Thiernax Ride [DNT]"] = {
316401,
},
["Verbessertes Hinrichten"] = {
316402,
316405,
397569,
397708,
1292024,
},
["[DNT] Ping Vashj to Read"] = {
316407,
},
["Mit Pflanze fegen"] = {
316408,
},
["Frachtkopter"] = {
316410,
},
["[DNT] Generic - Devourer Gorger Beam"] = {
316416,
354217,
},
["Rettungskapsel laden"] = {
316417,
},
["Cancel Maintain Summons: Thiernax Ride [DNT]"] = {
316418,
},
["Wilde Jagd unterwegs"] = {
316420,
343887,
343888,
},
["[DNT] Anima Missile Transform"] = {
316429,
},
["Ping - Dundae"] = {
316436,
},
["Kampfgeschick"] = {
316440,
1273062,
},
["[DNT] Ping Followers to Despawn"] = {
316446,
},
["Reparaturstock beschafft"] = {
316447,
},
["Schnappt sie Euch"] = {
316448,
},
["[DNT] Ny'alotha Trinket Aura"] = {
316455,
},
["Betäubter Knochenzahn"] = {
316456,
316495,
343754,
343757,
},
["[DNT] Ny'alotha Trinket Aura CANCEL"] = {
316457,
},
["Illusionäres Gelächter"] = {
316458,
},
["Eingesackter Knochenzahn"] = {
316462,
},
["Cosmetic - Confused State (Head)"] = {
316465,
1246086,
},
["Neugeborener Knochenzahn"] = {
316466,
316554,
316555,
344814,
},
["[DNT] Ride Vehicle"] = {
316471,
316472,
322787,
344320,
348004,
359445,
381667,
414281,
430586,
446893,
453074,
462799,
465410,
465413,
1225031,
1228484,
1233795,
1281731,
1290647,
1293882,
1296129,
},
["Teleport zum Hof"] = {
316475,
},
["Defense Repaired Credit"] = {
316476,
},
["Leerenströmung"] = {
316477,
},
["[DNT] Eject Passenger"] = {
316478,
},
["Leichenkrabbler"] = {
316480,
326757,
326758,
326759,
326760,
336794,
},
["Herzdurchbohrendes Toxin"] = {
316483,
316496,
316506,
316513,
316521,
316524,
},
["[DNT] Aspirant Ritual"] = {
316487,
316488,
316489,
317909,
317921,
317933,
},
["Feuerbombe der Mantis"] = {
316492,
316500,
316501,
316512,
316516,
},
["Schlüpfriger Flinkhuf"] = {
316493,
},
["Rasender Sturmangriff"] = {
316499,
316503,
316508,
},
["Von N'Zoth verschlungen"] = {
316526,
},
["Schnelligkeit der Vier Winde"] = {
316530,
},
["Abscheuliche Transformation"] = {
316532,
316581,
316603,
},
["Ätzender Sabber"] = {
316533,
},
["Beschwören: Thiernax"] = {
316539,
319103,
319172,
},
["Maintain Summons: Thiernax (Guardian) [DNT]"] = {
316540,
319105,
319173,
},
["Wahnsinn: Gespaltene Persönlichkeit"] = {
316557,
},
["Fleischige Explosion"] = {
316558,
},
["Cosmetic Noxious Meat Pile"] = {
316570,
},
["Cosmetic Entropic Meat Pile"] = {
316576,
},
["Bernklauenpheromone"] = {
316579,
316586,
316592,
},
["Schutt werfen"] = {
316580,
322734,
323058,
369831,
},
["Schleierwanderung"] = {
316596,
316654,
347285,
365766,
365879,
},
["[DNT] Kill Credit - Rescue Stewards"] = {
316597,
},
["Shazam!"] = {
316601,
316602,
316613,
},
["Cancel Maintain Summons: Thiernax (Guardian) [DNT]"] = {
316604,
319106,
319174,
},
["Giftiges Geschoss"] = {
316607,
316608,
1270859,
1284452,
},
["Sprache: Vulpera"] = {
316614,
},
["Vitalität verschlingen"] = {
316615,
316617,
318294,
365400,
365401,
365420,
},
["Verbesserte Runenwandlung"] = {
316616,
},
["Wutentfachendes Toxin"] = {
316618,
316633,
316636,
},
["Psychische Detonation"] = {
316623,
316626,
},
["Auflösen löschen"] = {
316624,
},
["Klagender Peitscher"] = {
316627,
},
["Winzklaue"] = {
316628,
},
["Experiment 13"] = {
316629,
},
["Erweckter Gedankenbohrer"] = {
316637,
},
["[DNT] Ping Stewards"] = {
316638,
},
["[DNT] Benchflip"] = {
316639,
},
["[DNT] Tableflip"] = {
316640,
},
["[DNT] Throw Fencepost"] = {
316641,
},
["Thiernax leiten"] = {
316649,
316650,
},
["Wiederbeleben!"] = {
316653,
},
["Weidenblüte beschwören"] = {
316655,
317240,
321781,
},
["Weidenblüte ist nahe"] = {
316656,
317239,
},
["Cancel Revive Override Button Aura [DNT]"] = {
316659,
},
["Obsidianzerstörung"] = {
316661,
317420,
},
["Dunkler Schwarm"] = {
316663,
316674,
455357,
1298798,
},
["[DNT] Redridge Farmer Vehicle"] = {
316665,
},
["Entropie der Leere"] = {
316666,
316675,
318017,
318025,
318026,
318088,
},
["Geändert"] = {
316668,
316729,
},
["Instabile Leerenessenz"] = {
316672,
1215067,
1215076,
1215087,
1215093,
1215099,
1215101,
1215121,
1215157,
1243586,
1243588,
1243602,
1243605,
1243613,
1243615,
1243616,
1250675,
},
["ReviveCredit [DNT]"] = {
316673,
},
["Keimender Parasit"] = {
316677,
316678,
},
["Cancel Maintain Summons & Override: Eventide Orchard [DNT]"] = {
316685,
},
["Tol'tale Vernichtung"] = {
316687,
316692,
},
["Zuverlässige Schrotflinte"] = {
316689,
},
["Unwiderstehlicher Käse"] = {
316693,
343087,
},
["Millis Limonade"] = {
316696,
},
["Bücherregen"] = {
316697,
316700,
},
["Myzelinfusion"] = {
316701,
},
["Kollabierter Fusionskern"] = {
316706,
},
["Wahnsinn: Machtversprechen"] = {
316707,
},
["[DNT] Generic - Devourer Mite Beam"] = {
316708,
},
["Aufgeladener Fusionskern"] = {
316709,
},
["Szene abspielen: Krise am Splitterholzposten"] = {
316715,
},
["Moment der Eingebung"] = {
316717,
316744,
318299,
},
["Skripteffekt - Szene starten"] = {
316719,
319080,
},
["[DNT] Start Mogu Assault"] = {
316720,
316721,
},
["Rens tapferer Jagdhund"] = {
316722,
},
["Xinlao"] = {
316723,
},
["[DNT] Credit - Tolbliteration"] = {
316726,
},
["Dunklen Fetisch zerstören"] = {
316731,
},
["[INTERNAL, DNT ]Override Display Power (Bastion Anima)"] = {
316735,
},
["R'frschng"] = {
316736,
316738,
316739,
316740,
316741,
},
["Ping - Slime Combine"] = {
316742,
},
["Furorion"] = {
316743,
316747,
316748,
370505,
412562,
},
["Mysteriösen Trank werfen"] = {
316749,
316750,
316757,
316758,
316894,
317480,
},
["Verbrannte Zyste"] = {
316751,
},
["Blut vermischen"] = {
316752,
},
["Blutige Ankunft"] = {
316765,
},
["Verweigerte Macht"] = {
316768,
},
["Auferstehung unterdrücken"] = {
316769,
},
["Kollabierender Verstand"] = {
316771,
},
["Quelle des Lebens"] = {
316773,
316774,
356794,
},
["Phase B End Early"] = {
316775,
},
["Hidden Cloak Visual, Suppresses Shoulder Sheathing"] = {
316776,
},
["Geflüsterte Wahrheiten"] = {
316780,
316782,
},
["Animaschröpfer"] = {
316787,
334848,
334870,
334924,
334925,
334930,
339325,
348285,
348290,
},
["Ketten der Qual"] = {
316788,
316789,
},
["Anima Siphon: +40 [DNT]"] = {
316793,
},
["~Phase B End Early (Mythic)"] = {
316796,
},
["Rückkehr zur Kathedrale"] = {
316797,
},
["Animaschröpfer aufgeladen"] = {
316798,
},
["Unbeschreibliche Wahrheit"] = {
316799,
316801,
318303,
318484,
},
["Frühlingsfellalpaka"] = {
316802,
},
["Runenüberfluss"] = {
316803,
440097,
},
["Anima Siphon: Check % [DNT]"] = {
316804,
},
["Dummy Vehicle Ping"] = {
316805,
},
["Mit Energie versorgen"] = {
316807,
316808,
316888,
},
["Remove a Stack of Bestow Power [DNT]"] = {
316810,
},
["Anima Siphon: +10 [DNT]"] = {
316811,
},
["~Phase B End Early"] = {
316812,
},
["Verfluchter Impuls"] = {
316813,
},
["Entstellte Gliedmaße"] = {
316815,
316818,
318481,
318482,
318483,
1227295,
1227296,
1227297,
1227300,
1227301,
1303681,
1303682,
1303683,
1303684,
1303685,
},
["Schwelendes Ei"] = {
316816,
1253424,
},
["Cosmetic Empowerment Channel"] = {
316817,
},
["Aschen"] = {
316820,
355559,
356198,
393785,
},
["Das Ende naht"] = {
316823,
1227316,
},
["[DNT] Cancel - Anima Siphon"] = {
316824,
},
["Gespräch abbrechen"] = {
316827,
318202,
339271,
339496,
348222,
349051,
349205,
367242,
411291,
411295,
414472,
419702,
428462,
428463,
428602,
464608,
466104,
1241469,
1246842,
1265379,
},
["Verbesserter Raureif"] = {
316838,
},
["~Permanent Feign Death (Stun, Anim Only)"] = {
316839,
},
["Tutorial - Health (DNT)"] = {
316840,
316841,
},
["Massenanimaanziehung"] = {
316846,
},
["Instabiler Phantasmaköder"] = {
316850,
},
["Maintain Summon: Soul 1 [DNT]"] = {
316851,
},
["Obsidianschutz"] = {
316852,
401279,
},
["Chained to Reliquary [DNT]"] = {
316854,
325556,
},
["Wut des Steingeborenen"] = {
316856,
},
["Ping Creature"] = {
316860,
},
["Steinstaubmiasma"] = {
316861,
316862,
},
["Verbesserter schwärender Stoß"] = {
316867,
},
["Faden ziehen"] = {
316868,
},
["Wanderlust"] = {
316872,
449383,
},
["Nekromantische Beschwörung"] = {
316874,
},
["Treueschwur"] = {
316884,
316907,
},
["Animabeschuss"] = {
316886,
316887,
321914,
321915,
321916,
321917,
321922,
322819,
323317,
323318,
323320,
325939,
325940,
325941,
325943,
325948,
337717,
337970,
339025,
339027,
339030,
346632,
346748,
},
["[DNT] Channel Amber Omni"] = {
316889,
},
["[DNT] Cancel - Bestow Power"] = {
316891,
},
["Verstörende Visionen, schweres Ziel 2"] = {
316895,
},
["Verstörende Visionen, schweres Ziel 1"] = {
316897,
},
["Verstörende Visionen, mittleres Ziel 1"] = {
316899,
},
["Verstörende Visionen, mittleres Ziel 2"] = {
316900,
},
["Augen des Waldes"] = {
316904,
316909,
},
["Spion in der Nähe"] = {
316905,
},
["Verfügbare Verstandskugeln"] = {
316910,
},
["Cosmetic - Ritual Component"] = {
316912,
},
["Lasst den Ruf ertönen"] = {
316914,
},
["Nahrung zerstampfen"] = {
316919,
316921,
316924,
},
["Verdauungsflüssigkeiten"] = {
316923,
316925,
317149,
},
["Vergifteter Biss"] = {
316927,
1295535,
},
["Thiernax Depart ping [DNT]"] = {
316928,
},
["Cast guardian ping spell [DNT]"] = {
316931,
},
["Verwirrender Verstandverschmelzer"] = {
316932,
316937,
},
["Ein winziger Winterhut"] = {
316934,
},
["Tutorial - LFD (DNT)"] = {
316938,
},
["Seele beiwohnen"] = {
316939,
325109,
},
["Assassinenbrut"] = {
316940,
},
["[DNT] Scene Transition"] = {
316943,
},
["Drachenabstieg"] = {
316944,
},
["Blade Area Denial Visual"] = {
316948,
},
["Gieriger Ansturm"] = {
316951,
316952,
},
["[DNT] Cancel Redridge Farmer Vehicle"] = {
316953,
},
["Ping Controller"] = {
316956,
400124,
408769,
437008,
},
["Speak to Herne Credit"] = {
316957,
},
["Ascheweihung"] = {
316958,
317221,
317223,
330382,
337050,
367918,
},
["Verschlingende Säure"] = {
316959,
},
["Ausgestochenes Auge von N'Zoth"] = {
316964,
316985,
316988,
316989,
},
["Ruf der Klingen"] = {
316968,
},
["8.3 Raid - Ny'alotha - Push Loot - Boss 12"] = {
316969,
},
["Portal: Eiskrone"] = {
316980,
336360,
336365,
},
["Ping Garrick (DNT)"] = {
316982,
},
["\"Defender of Azeroth\": Speak with Highlord Darion Mograine [DNT]"] = {
316983,
},
["Ping Garrick to ride Boar (DNT)"] = {
316984,
},
["Obelisk der Sonne"] = {
316991,
},
["Rasanter Schlag"] = {
316995,
429373,
429374,
436463,
469928,
469929,
},
["Animakern halten"] = {
316998,
},
["Umbralabneigung"] = {
317001,
},
["Flugabwehraura"] = {
317002,
317732,
},
["Ping Dead"] = {
317005,
},
["Sündhaftes Brandzeichen"] = {
317009,
317075,
317076,
337044,
},
["Ping Vashj"] = {
317011,
},
["Obstfass tragen"] = {
317012,
},
["[DNT] Ping Vashj to Eat Animus core"] = {
317015,
},
["Nekrotische Absorption"] = {
317017,
},
["Ermächtigter Pfeil"] = {
317018,
317971,
352666,
},
["Animageschoss"] = {
317024,
317026,
321267,
325547,
326043,
326048,
326056,
326066,
326067,
328093,
328095,
328100,
328101,
328104,
328105,
328106,
328107,
328108,
328109,
328110,
328111,
328236,
328243,
328911,
332826,
},
["Lehren von Xavian"] = {
317031,
},
["Ereignis zurücksetzen"] = {
317056,
},
["Veteranen rekrutieren: Lanzenkämpfer von Ramkahen"] = {
317057,
},
["Veteranen rekrutieren: Funkenrufer der Rajani"] = {
317059,
},
["Dämonische Lehrerin"] = {
317062,
317284,
},
["Missionen, 8.3 - Das Abkommen von Uldum - Truppen freigeschaltet"] = {
317063,
},
["Missionen, 8.3 - Rajani - Truppen freigeschaltet"] = {
317064,
},
["Gedanken ernten"] = {
317066,
317166,
322684,
456044,
},
["Vorräte der Wüstenwanderer"] = {
317067,
},
["Cosmetic Anguish"] = {
317069,
},
["Containment Cell Visuals"] = {
317070,
317095,
317096,
317145,
332458,
340472,
343473,
},
["Die Schlacht um Tirna Glayn betreten"] = {
317071,
},
["'Hinrichten' erlernen"] = {
317072,
},
["Hjalmar the Undying (DNT)"] = {
317074,
317283,
},
["Tutorial - Begin Class Quest (DNT)"] = {
317078,
},
["Spiegelteleport: Dornhügelanwesen"] = {
317079,
},
["[DNT] Ping Vashj to Torture Prisoner"] = {
317080,
},
["Stolze Seele"] = {
317082,
},
["Unvergänglich"] = {
317083,
358679,
},
["[DNT] Maintain Aura: Summon Prideful Soul"] = {
317084,
},
["Ermächtigtes Verhör"] = {
317086,
},
["Play RTC: End of the Road"] = {
317087,
317089,
317098,
},
["Anbinden"] = {
317093,
317243,
317244,
317543,
},
["Kill Credit: Corruption Tumor"] = {
317097,
317162,
},
["Sofort wirkendes Gift erlernen"] = {
317100,
},
["Beschwören: Fleddermaus"] = {
317101,
},
["Seelenpein hervorrufen"] = {
317102,
317107,
317112,
317113,
317114,
319347,
319348,
},
["Eindämmungszelle, visuell"] = {
317105,
324119,
},
["Feasting Soul Eater Area Trigger"] = {
317108,
319421,
319422,
},
["Rudelpartner"] = {
317109,
},
["~Play RTC: [???] Centurions Move Out"] = {
317111,
},
["Seelenpirscher alarmieren"] = {
317115,
},
["Einladung"] = {
317116,
},
["Übergang zu Phase 2"] = {
317123,
317132,
317134,
317144,
317146,
},
["[DNT] Credit - Tutorial Rare Kill"] = {
317124,
},
["Draining Channel [DNT]"] = {
317126,
},
["Chyrus' Demut"] = {
317128,
},
["Ernter erschaffen"] = {
317129,
},
["'Gottesschild' erlernen"] = {
317130,
},
["Verbessertes Vampirblut"] = {
317133,
},
["Portalkammer"] = {
317135,
},
["Seele befehligen"] = {
317139,
317182,
317183,
},
["Anim Replacement - Mistress Dyrax"] = {
317140,
},
["Paladin Dissolve Out (STM)"] = {
317142,
},
["Zwielichtverwüstung"] = {
317147,
317155,
317159,
318276,
318477,
318478,
1225038,
1225039,
1225040,
1225042,
1225043,
1225045,
},
["Stätte -> Tempelbasis"] = {
317150,
},
["Massives Spalten"] = {
317151,
317188,
320729,
},
["Vita übertragen"] = {
317152,
},
["Tempelbasis -> Stätte"] = {
317153,
},
["Überschreiben: Auftakt des Schreckens"] = {
317154,
},
["Leere übertragen"] = {
317156,
},
["Zerstörerische Wut"] = {
317157,
},
["Thenios' Weisheit"] = {
317161,
},
["Reaktive Masse"] = {
317163,
317164,
},
["Regenerativer Ausstoß"] = {
317165,
},
["Angeketteter Totenbeschwörer"] = {
317167,
},
["[DNT] Ping Mephiles"] = {
317168,
},
["Nekrotische Ermächtigung"] = {
317170,
355948,
355959,
},
["Dromanin Aliothes Aussage"] = {
317171,
},
["Alptraum übertragen"] = {
317174,
},
["Sonnenerwärmtes Fellknäuel"] = {
317177,
},
["[DNT] Ping Vashj to Start Ritual"] = {
317178,
},
["Vesiphones Reinheit"] = {
317180,
},
["Xandrias Mut"] = {
317181,
},
["Ping - Ladder Boss Opponents"] = {
317184,
317187,
},
["Dromanin Tashmurs Aussage"] = {
317185,
},
["Blocker: In Kampfphase bleiben"] = {
317186,
},
["Starke Schultern"] = {
317192,
},
["Themelios beschwören"] = {
317195,
},
["Quest Invisibility 1 (DNT)"] = {
317196,
},
["Runische Schläge"] = {
317198,
},
["Stilios beschwören"] = {
317199,
},
["Koryfis beschwören"] = {
317201,
},
["Vision der Täuschung"] = {
317203,
},
["Haubenlockes Glattrasurset"] = {
317204,
},
["Kurz gestutzt"] = {
317205,
},
["Gutgruk (DNT)"] = {
317207,
},
["Gutgruk the Tough (DNT)"] = {
317208,
},
["Sofortheilung"] = {
317209,
},
["Leerenberührter Schädel"] = {
317210,
317211,
318407,
},
["Leerenberührte Hände"] = {
317212,
},
["Frostschnitter"] = {
317214,
1230301,
1230306,
1233351,
1233609,
1233619,
1233621,
},
["[DNT] Eating"] = {
317215,
362744,
1277477,
},
["Dämmermoorelixier"] = {
317216,
},
["Leerenberührtes Souvenirtotem"] = {
317217,
317218,
317925,
317938,
},
["Leerententakelhaustierleine"] = {
317219,
},
["Necrotic Field (DNT)"] = {
317220,
},
["Überempfindliche Leerenbrille"] = {
317222,
},
["[DNT] Ping Vashj and Mephiles to End Ritual"] = {
317235,
},
["Beschwören: Schreckensfluch"] = {
317236,
317248,
},
["Cosmetic - Venthyr Bell"] = {
317246,
},
["Nekrotische Barriere"] = {
317254,
331032,
334794,
},
["Unendliche Sterne"] = {
317257,
317260,
317262,
317265,
318274,
318487,
318488,
318489,
318490,
1227210,
1227211,
1227212,
1227215,
1227216,
1227217,
1227218,
},
["[DNT] Infesting"] = {
317261,
},
["Flugabwehrstapel"] = {
317263,
},
["Korayns Aussage"] = {
317264,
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
["~AFM Widget Best Cat"] = {
317268,
},
["Ping Stilios"] = {
317269,
317572,
},
["Ping Koryfis"] = {
317270,
317271,
},
["Illusion: Leerenschneide"] = {
317273,
},
["Failure Credit (DNT)"] = {
317281,
},
["Ping Themelios"] = {
317282,
317573,
},
["Kollabierende Gedankenwelt"] = {
317292,
},
["Verstandsphase"] = {
317296,
},
["[DNT] Ping Body"] = {
317298,
},
["[DNT] Burning"] = {
317299,
317305,
353675,
1306219,
1306237,
},
["Auffrischen"] = {
317300,
317316,
343549,
},
["Leiche fallenlassen"] = {
317302,
317303,
339359,
},
["Macht von Maldraxxus"] = {
317304,
317685,
320050,
325863,
334387,
334388,
339446,
341090,
341091,
341170,
356699,
362180,
362181,
},
["[DNT] Kill Credit - Crystal 1"] = {
317306,
},
["[DNT] Despawn Bodies"] = {
317308,
},
["\"Defender of Azeroth\": 01 Death Gate Master [DNT]"] = {
317309,
},
["Kyrianische Strahlkanalisierung"] = {
317310,
317746,
321534,
331309,
},
["[DNT] Kill Credit - Crystal 2"] = {
317312,
},
["[DNT] Kill Credit - Crystal 3"] = {
317313,
},
["[DNT] Kill Credit - Crystal 4"] = {
317314,
},
["[DNT] Place Here"] = {
317317,
},
["[DNT] Toss Scroll"] = {
317322,
},
["[DNT] Toss Thing"] = {
317323,
},
["Schriftrollentablett"] = {
317325,
},
["[DNT] Checkpoint 1"] = {
317332,
},
["[DNT] Checkpoint 2"] = {
317333,
},
["[DNT] Checkpoint 3"] = {
317334,
},
["Lady Mondbeeres Aussage"] = {
317335,
},
["[DNT] Checkpoint 4"] = {
317336,
},
["Alle Gespräche abbrechen"] = {
317338,
},
["Play IGC: Reborn"] = {
317340,
317342,
},
["Widerstrebende Seele"] = {
317341,
338646,
},
["Bußwillig"] = {
317343,
},
["Angsterfüllt"] = {
317345,
317347,
},
["Über Fehler der Vergangenheit nachdenken"] = {
317346,
},
["Lindie beschwören"] = {
317351,
322525,
},
["Lindie Sprungfeder"] = {
317353,
343532,
},
["Leerenstörung"] = {
317357,
317363,
451751,
},
["Verdorbene Klaue"] = {
317362,
},
["Lichgeschosse"] = {
317365,
317366,
317368,
317369,
317393,
317399,
},
["Vorwärtsdrängen"] = {
317373,
317376,
317592,
},
["Störrische Seele"] = {
317381,
},
["[DNT] Cosmetic Death Spawn State"] = {
317384,
},
["Verbarrikadieren"] = {
317390,
325380,
325407,
325417,
},
["Zweites Gesicht"] = {
317394,
},
["Lichgeschosse Spielercharakter Zielattrappe"] = {
317396,
},
["Zauberschutz (Blase)"] = {
317400,
317402,
},
["Sündenstein der Anklägerin schützen"] = {
317403,
},
["Hammer und Meißel"] = {
317406,
1219534,
},
["[DNT] Cosmetic Cannibalize Spawn State"] = {
317421,
},
["~Chamber of Heart RP Scene Script"] = {
317425,
},
["'Auferstehung' erlernen"] = {
317429,
},
["Schleppt Mephiles"] = {
317431,
320169,
320178,
},
["[DNT] Cancel - Dragging Mephiles"] = {
317437,
},
["Doug Test - Cackle"] = {
317438,
},
["Essenz Chi-Jis"] = {
317439,
317444,
},
["[DNT] Bat Event Over"] = {
317450,
},
["Tröpfelnder Glibber"] = {
317453,
317466,
},
["Flag Quest - Convo Seen (DNT)"] = {
317481,
},
["[DNT] Trap Placed"] = {
317486,
317600,
317604,
317606,
317607,
317608,
317609,
317611,
317613,
},
["[DNT] Spear of Courage"] = {
317487,
},
["Verurteilen (Schildhand)"] = {
317489,
},
["Verurteilt"] = {
317491,
},
["[DNT] Cosmetic ChannelOmni Spawn State"] = {
317492,
},
["Betäubung verzögern"] = {
317498,
},
["Verderbende Bindung"] = {
317503,
},
["Schutt tragen"] = {
317508,
},
["Bein herausziehen"] = {
317509,
},
["~Pulling Leg Beam"] = {
317510,
},
["Kutschfahrt"] = {
317513,
},
["Gormgeschoss"] = {
317514,
317525,
},
["Beschwörung beenden"] = {
317524,
},
["Säge anlegen"] = {
317526,
},
["Marileth unterstützen"] = {
317534,
},
["Ping Marileth"] = {
317540,
},
["Trank werfen"] = {
317541,
398419,
1227502,
},
["[DNT] Ping NPC"] = {
317542,
1217722,
},
["Bein einer Wühlmilbe"] = {
317544,
},
["Flammenwerfer der Wüstenwanderer"] = {
317550,
},
["Voidwalker Missile Left (DNT)"] = {
317556,
},
["Sturzsprung"] = {
317559,
317561,
377595,
377604,
377660,
},
["[DNT] Arcane Bolt"] = {
317562,
},
["Leerenstampfen"] = {
317563,
317587,
448910,
456243,
},
["Voidwalker Missile Right (DNT)"] = {
317564,
},
["Leerenzerstreuung"] = {
317565,
317612,
409496,
409505,
},
["Übungskugel tragen"] = {
317568,
},
["Verängstige Seele"] = {
317569,
317577,
},
["Viele Kisten tragen"] = {
317570,
},
["Cosmetic - Slime Lab"] = {
317574,
},
["Starke Schultern aufräumen"] = {
317575,
},
["Terrified Soul Area Trigger"] = {
317576,
319423,
319424,
},
["Augenbedeckung der Herzkammer"] = {
317578,
},
["[DNT] Mage Armor"] = {
317580,
},
["Peinigende Rückkopplung"] = {
317589,
342375,
},
["Killing Blow 1H"] = {
317590,
},
["Dueling Warlord Cosmetic Fighting"] = {
317593,
},
["[DNT] Spinning"] = {
317594,
317603,
},
["Berngefäßzerstörung"] = {
317596,
},
["[DNT] Trap Triggered"] = {
317599,
1327938,
},
["Blutlabung"] = {
317610,
317614,
},
["Brennende Leichen"] = {
317615,
},
["Gravitationsfalle"] = {
317618,
317640,
},
["[DNT] Scourge Attack"] = {
317619,
317629,
},
["Generalin Kaal besiegt"] = {
317620,
},
["Schlundberührtes Gift"] = {
317622,
317623,
317624,
317626,
317655,
317657,
},
["Cosmetic - Ardenweald Kate tests Stuff Spell [DNT]"] = {
317632,
},
["[DNT] Ping Egg"] = {
317633,
},
["[DNT] Cancel Scourge Attack"] = {
317636,
},
["Transzendente Macht"] = {
317639,
},
["Titanische Läuterung"] = {
317647,
},
["Falle schleudern"] = {
317650,
317652,
319445,
319979,
320010,
320020,
354272,
354277,
354284,
},
["[DNT] Cocoon"] = {
317651,
317690,
},
["Ping Summoning Controller"] = {
317654,
},
["Heimtückisches Gift"] = {
317661,
323636,
357532,
1245286,
1302568,
1302621,
1302624,
1302625,
1302662,
1303478,
},
["Wut des Verderbers"] = {
317669,
},
["Shackled Soul Area Trigger"] = {
317674,
319425,
319426,
},
["[DNT] Throw Bottle Vehicle"] = {
317677,
},
["Animawolke"] = {
317678,
},
["Ardenkatapult"] = {
317679,
},
["Glockengeschosse"] = {
317680,
317681,
},
["Falle vorbereitet"] = {
317683,
},
["[DNT] Hold Bottle"] = {
317684,
},
["[DNT] Explode"] = {
317686,
433552,
436715,
1295169,
},
["Angriff beginnen"] = {
317687,
},
["[DNT] Cancel - Carriage Ride"] = {
317688,
},
["Nekrotische Ketten"] = {
317691,
317709,
317712,
317737,
317738,
321270,
335687,
},
["Fähigkeit erlernen"] = {
317692,
},
["Rachsüchtige Seele beschwören"] = {
317694,
},
["Verletzungseffekt"] = {
317696,
},
["'Leerwandler beschwören' erlernen"] = {
317697,
},
["Bonespike Visual"] = {
317698,
},
["Tormir beschwören"] = {
317701,
},
["[DNT] Throw Javelin"] = {
317702,
317739,
},
["~No NPC Damage Below Override Points%"] = {
317703,
318002,
},
["'Geisterwolf' erlernen"] = {
317704,
},
["Fesselnde Ranken"] = {
317705,
},
["Kyrianische Heilgeschosse"] = {
317714,
317715,
},
["Falle ausgelöst"] = {
317716,
317718,
317721,
317724,
317726,
317728,
},
["~Injured Flying FX"] = {
317717,
},
["Blick durch den Schleier"] = {
317719,
},
["Phasendurchsetzung"] = {
317722,
317725,
},
["Fae befreien"] = {
317734,
332884,
},
["Heilung des Traumwebers"] = {
317735,
},
["Linderungsblüte"] = {
317741,
},
["Reife saftigleckere Karotte"] = {
317742,
},
["Kistenwurf"] = {
317747,
321404,
},
["Ranken ziehen"] = {
317758,
},
["Corruption Death (DNT)"] = {
317762,
},
["Rufgewinn"] = {
317766,
},
["Wurfspeersprung"] = {
317770,
317771,
317815,
317820,
},
["Paragon erschaffen"] = {
317772,
},
["[DNT] Anima State Chest"] = {
317777,
317914,
},
["Stygiaeruption"] = {
317779,
317781,
},
["Ping Warbeast"] = {
317784,
},
["Alpakasatteltaschen"] = {
317795,
},
["Regelmäßiges Seelenloch"] = {
317803,
},
["Cosmetic - Bastion Hostile Memory State"] = {
317804,
},
["Magischer Federkiel (kein Sprechen)"] = {
317809,
},
["Soul Hole Area Trigger"] = {
317810,
319427,
319428,
},
["Sicheldornranken"] = {
317811,
},
["Sicheldornranken entfernen"] = {
317812,
317813,
},
["Grabenauslöser"] = {
317814,
},
["Geschichte extrahieren"] = {
317817,
},
["Abom Explosion Credit"] = {
317822,
},
["~Abom Explosion Scene"] = {
317823,
},
["[DNT] Visions Food Buff"] = {
317828,
},
["[DNT] Credit - Elite Objective Complete"] = {
317831,
317832,
317833,
},
["Kill Credit: Elite Objective"] = {
317834,
},
["Niyas Anweisungen"] = {
317837,
},
["Rapier im Wolf"] = {
317842,
},
["Strahlende Klinge"] = {
317853,
317857,
317862,
317863,
},
["Drakonische Ermächtigung"] = {
317859,
317860,
},
["Gestohlenes Blut"] = {
317861,
},
["~Warm Up Maldraxxus Finale Scenario"] = {
317867,
},
["Verblüffendes Starren"] = {
317873,
317874,
318975,
318976,
318977,
},
["Energiegeladener Geist"] = {
317878,
319444,
351078,
},
["Tutorial - Mounts (DNT)"] = {
317879,
},
["Hindernder Ruß"] = {
317880,
317882,
317883,
317884,
},
["Tutorial - Specs (DNT)"] = {
317881,
},
["Leerensegen"] = {
317885,
},
["Jump To Dest, Set Anchor"] = {
317886,
},
["[DNT] Credit - War Wagon"] = {
317887,
},
["[DNT] Credit - War Wagon Objective Complete"] = {
317888,
},
["[DNT] Ping Vashj to Run Off to Ritual Site"] = {
317889,
},
["Verstandssplitter"] = {
317896,
},
["Steinsplitterdolch"] = {
317899,
},
["Geheimnisvolle Phiole trinken"] = {
317910,
},
["Blutsturzexplosion"] = {
317915,
},
["Klingenschnitt"] = {
317916,
},
["Erinnerungsextraktionsphase"] = {
317917,
},
["Spinne platzieren"] = {
317919,
317922,
317924,
},
["Stygischer Rausch"] = {
317923,
},
["[DNT] Enrage Ready"] = {
317930,
},
["Doktrin der Verschmähten"] = {
317936,
331213,
},
["[DNT] Activate Stalkers"] = {
317937,
},
["[DNT] Generic - Kyrian Cast Omni"] = {
317945,
},
["[DNT] Deactivate Stalkers"] = {
317946,
},
["Gormleim"] = {
317948,
317950,
317952,
317954,
317955,
317960,
},
["[DNT] Ping Vashj to Fight Mor'Bitan"] = {
317949,
},
["Interact (Send Event) [DNT]"] = {
317953,
319580,
319928,
351855,
359771,
362591,
362989,
397361,
},
["Zauberwerfer"] = {
317957,
},
["Blinzelschritt"] = {
317958,
322292,
327811,
329013,
329749,
329750,
337780,
338837,
339913,
342005,
357199,
},
["Dunkle Peitsche"] = {
317959,
338917,
358836,
365708,
},
["Staubgeborener Sturm"] = {
317962,
317972,
1283123,
},
["Bürde des Wissens"] = {
317963,
},
["[DNT] Ping Vashj to Shoot Mor'Bitan"] = {
317964,
},
["[DNT] Spear Visual"] = {
317977,
387029,
},
["Chiffre der Befreiung"] = {
317978,
},
["Schmetternder Schlag"] = {
317985,
335531,
336447,
404496,
},
["Cosmetic - Bastion Friendly Memory State"] = {
317987,
},
["Nicht verwendet"] = {
317988,
},
["In normaler Phase"] = {
317992,
},
["Tutorial - Holy Power (DNT)"] = {
317993,
317994,
},
["Inaktiver Wächter"] = {
317995,
},
["Sülzi beschwören"] = {
317996,
},
["Kevin beschwören"] = {
317997,
350680,
350681,
},
["Blick aus dem Jenseits"] = {
317999,
},
["Quest Launch [DNT]"] = {
318004,
416710,
},
["Herausforderung des Kriegsherren"] = {
318006,
},
["Duellschlag"] = {
318007,
318012,
318023,
},
["Den Pfad der Gesamtheit betreten"] = {
318008,
},
["Duel Soak Visual Area Trigger"] = {
318018,
},
["Duel Soak Visuals"] = {
318019,
318020,
},
["Nekrotischer Speer"] = {
318022,
},
["Eiling sammeln"] = {
318027,
318033,
318042,
318047,
318048,
318050,
318054,
},
["Ei einsammeln"] = {
318029,
},
["Duellfixierung"] = {
318030,
},
["[DNT] Summon Stingers"] = {
318034,
318035,
},
["Zauberwirker beschwören"] = {
318036,
},
["Duelldeckung"] = {
318037,
},
["[DNT] Warning Bell"] = {
318041,
318043,
},
["Animavorrat"] = {
318046,
321927,
},
["Seidige Schimmermotte"] = {
318051,
},
["Fledderflügel des Todesbringers"] = {
318052,
},
["Summon: Quest Crypt 1 [DNT]"] = {
318053,
},
["Macht der Klingen"] = {
318055,
318057,
},
["Summon: Quest Crypt 2 [DNT]"] = {
318056,
},
["Demütige Entschlossenheit"] = {
318058,
},
["[DNT] Aqir Egg"] = {
318061,
},
["Anima-Filled [DNT]"] = {
318064,
},
["Herz tragen"] = {
318066,
},
["Summon: Quest Crypt 3 [DNT]"] = {
318067,
},
["Summon: Quest Crypt 4 [DNT]"] = {
318072,
},
["Einnicken"] = {
318073,
318074,
318075,
},
["Unheilige Axt"] = {
318080,
318081,
},
["Emenis Herz"] = {
318082,
},
["Stone Fiend on Arm [DNT]"] = {
318083,
},
["Herz werfen"] = {
318084,
},
["Maintain Summon Temel [DNT]"] = {
318089,
},
["Tor beschwören"] = {
318091,
},
["Dimensionen durchschreiten"] = {
318092,
318093,
319314,
319341,
},
["Tor aktivieren"] = {
318094,
318095,
318096,
318097,
318098,
472482,
472486,
},
["[DNT] Gyrocopter Rope"] = {
318099,
},
["[DNT] Carry Incubator"] = {
318100,
},
["[DNT] Marked"] = {
318101,
},
["Summon Temel: QUEST [DNT]"] = {
318103,
},
["Ping - Marileth"] = {
318104,
},
["Vesperglocke des Schleierflugs"] = {
318105,
318107,
},
["[DNT] Summon Parts"] = {
318106,
},
["Gabe des Schwarzen Prinzen"] = {
318108,
},
["Totenbeschwörerring"] = {
318119,
},
["Schattenschleichen"] = {
318121,
318126,
},
["Von Leere verschlungen"] = {
318123,
318129,
},
["[DNT] Dark Sermon 04"] = {
318130,
},
["[DNT] Dark Sermon 05"] = {
318131,
},
["[DNT] Dark Sermon 06"] = {
318132,
},
["Segen der Verdammten"] = {
318133,
},
["Ping Mograine"] = {
318136,
368016,
},
["[DNT] Advance Stage"] = {
318138,
},
["[DNT] Credit - Egg Hatched"] = {
318139,
},
["Shadow Ground Visual"] = {
318140,
},
["Cosmetic Unstable Afterimage"] = {
318142,
},
["Instabiles Nachbild"] = {
318143,
},
["Cosmetic - Moonbeam State"] = {
318144,
},
["Ausgehöhlter Fleddermauszahn"] = {
318145,
},
["Cosmetic - Frozen Memory State"] = {
318150,
},
["Hornaura"] = {
318153,
},
["[DNT] Credit - Yu'gaz Picked"] = {
318155,
},
["Erinnerung freilassen"] = {
318156,
318167,
318175,
318176,
318177,
318353,
},
["[DNT] Credit - Bitey Picked"] = {
318157,
},
["[DNT] Credit - Reginald Picked"] = {
318160,
},
["[DNT] Credit - Spike Picked"] = {
318161,
},
["Ungezieferzersetzer"] = {
318164,
318172,
319189,
331009,
331015,
},
["Bone Wing Visual"] = {
318166,
},
["[DNT] Place Meat"] = {
318168,
},
["[DNT] Ping - Beast Meat"] = {
318169,
},
["[DNT] Credit - Chunk of Meat"] = {
318170,
},
["[DNT] Ping - Bug Meat"] = {
318171,
},
["[DNT] Credit - Bug Meat"] = {
318173,
},
["[DNT] Credit - Void Meat"] = {
318180,
},
["Anima speien"] = {
318181,
},
["[DNT] Ping - Void Meat"] = {
318182,
},
["Cosmetic - Night Warrior State"] = {
318183,
},
["Der Gehörnte Jäger"] = {
318186,
321057,
},
["Die Nachtkriegerin"] = {
318188,
},
["[DNT] Hop"] = {
318191,
},
["Ereignishorizont"] = {
318196,
319261,
362206,
363735,
411164,
425422,
425423,
425433,
425436,
1233968,
1234898,
1234899,
1234900,
1234901,
1235291,
1252819,
1257711,
1257713,
1257916,
1257921,
1257922,
1257923,
1260359,
},
["Last der Unendlichkeit"] = {
318197,
},
["[DNT] Necro Orb"] = {
318199,
},
["[DNT] Ping - Void Meat (Daily)"] = {
318200,
},
["Heiliger Ausbruch"] = {
318201,
318205,
318206,
318208,
1246213,
},
["[DNT] Ping - Amathet Toys"] = {
318203,
},
["[DNT] Ping - Sandstone Hatchling"] = {
318209,
},
["Strömende Lebenskraft"] = {
318211,
318212,
318270,
318495,
318499,
},
["Geschärfter Verstand"] = {
318214,
318216,
318269,
318494,
318498,
},
["Seelensplittergeschoss"] = {
318215,
},
["Weidenblütes Schutz"] = {
318217,
},
["Rasender Puls"] = {
318220,
318227,
318266,
318492,
318496,
},
["[DNT] Ping - Mogu Anima"] = {
318228,
},
["Seilrutsche des Ardenwalds"] = {
318235,
318261,
},
["Ascheelementar beschwören"] = {
318236,
319419,
},
["Macht des Kriegsherren"] = {
318238,
},
["Death (DNT)"] = {
318240,
},
["Schleierflügel beschwören"] = {
318241,
},
["[DNT] Ping - Royal Jelly"] = {
318244,
},
["[DNT] Credit - Royal Jelly"] = {
318249,
},
["Instabiler Schadensbeobachter"] = {
318253,
},
["Aschegeschoss"] = {
318255,
347153,
},
["Animaüberladung"] = {
318259,
325599,
325600,
338291,
338293,
},
["Begin Conversation"] = {
318288,
318290,
318291,
318292,
},
["Segen der Archon"] = {
318295,
345499,
},
["Wärmescanner"] = {
318298,
},
["Schattendornjungtier"] = {
318300,
318320,
318321,
318328,
318330,
318333,
},
["Schleimgift"] = {
318306,
},
["Schleimsalve"] = {
318309,
318311,
318315,
},
["[DNT] Change Name - Bitey"] = {
318310,
},
["[DNT] Play RTC: Kleia's Ascension"] = {
318313,
},
["Zelek alarmieren"] = {
318314,
},
["Awaken (DNT)"] = {
318318,
},
["[DNT] Minus Kill"] = {
318322,
},
["[DNT] Normal  Kill"] = {
318323,
},
["[DNT] Elite Kill"] = {
318324,
},
["[DNT] Rare Kill"] = {
318325,
},
["[DNT] Rare Elite Kill"] = {
318326,
},
["Listen to Moonberry Credit [DNT]"] = {
318331,
},
["[DNT] Credit - Training Complete"] = {
318332,
},
["[DNT] Level Up"] = {
318338,
},
["Avatar der Schattenlande"] = {
318339,
318342,
318344,
},
["[DNT] Generic - Kyrian Ready Omni"] = {
318343,
},
["Sunset (DNT)"] = {
318347,
},
["[DNT] Kill"] = {
318348,
},
["Sturmbräugebräu"] = {
318352,
},
["~Night Warrior Cleanup"] = {
318355,
},
["[DNT] Change Name - Yu'gaz"] = {
318356,
},
["[DNT] Change Name - Reginald"] = {
318357,
},
["[DNT] Change Name - Spike"] = {
318358,
},
["Anima entfesseln"] = {
318362,
319923,
323010,
337490,
},
["[DNT] Hatchling Dance"] = {
318372,
},
["Erfolgsverfolger für 'Übersättigt'"] = {
318373,
},
["Missile: Summon Manifestation (Flavor) [DNT]"] = {
318374,
},
["Periodic: Cast Missile (Flavor) [DNT]"] = {
318375,
},
["Summon Manifestation (Flavor) [DNT]"] = {
318376,
},
["Zielfindung für 'Bernblitz'"] = {
318377,
},
["Standhafte Entschlossenheit"] = {
318378,
},
["Expertenrat: Emeni"] = {
318379,
},
["Randeffekt der Herzkammer"] = {
318380,
},
["Absorbierender Ansturm"] = {
318382,
318383,
318395,
},
["Expertenrat: Marileth"] = {
318390,
},
["Übler Gestank des großen Wurms"] = {
318391,
318619,
},
["Hauch aus dem Jenseits"] = {
318394,
},
["Rekonstituiertes Blut"] = {
318396,
},
["[DNT] Flag Daily Tracker"] = {
318398,
},
["Play Scene - Cosmetic Flavor"] = {
318399,
},
["Expertenrat: Are'lon"] = {
318400,
},
["Cosmetic - Stoneskin - Gargoyle"] = {
318401,
},
["Aschener Windstoß"] = {
318402,
},
["Schubkarre schieben"] = {
318403,
337498,
344651,
348014,
352558,
1255304,
},
["Weichklopfendes Schmettern"] = {
318406,
},
["Disharmonisches Geflüster"] = {
318409,
318491,
},
["Aschener Sturm"] = {
318418,
318420,
318605,
},
["Grüner Trank"] = {
318425,
409636,
},
["Suppenprovost"] = {
318426,
318987,
},
["Veteranen rekrutieren: Nahkampftrupp"] = {
318427,
},
["Veteranen rekrutieren: Fernkampftrupp"] = {
318428,
},
["Veteranen rekrutieren: Berittener Trupp"] = {
318429,
},
["Veteranen rekrutieren: Schwimmfähiger Trupp"] = {
318430,
},
["Überschwärmt"] = {
318452,
457742,
},
["Aqirgelege"] = {
318453,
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
["[DNT] Gateway to Beyond"] = {
318533,
318536,
},
["Tor ins Jenseits"] = {
318534,
},
["[DNT] Portal Cast Enabled"] = {
318535,
},
["Leerenhunger"] = {
318537,
},
["Ausbrüten"] = {
318542,
323618,
1292904,
},
["[DNT] Jump Out"] = {
318545,
},
["Privatvorführung"] = {
318546,
318593,
},
["Inkubator verlassen"] = {
318549,
},
["Vil'thikmutation"] = {
318550,
},
["Animaspeer"] = {
318563,
318577,
318578,
318599,
318703,
318885,
318903,
318914,
319345,
},
["Allsehende Augen"] = {
318571,
},
["Fuchsjagd"] = {
318582,
},
["Der Plan"] = {
318591,
},
["Widerliche Proklamation"] = {
318623,
318656,
318673,
318705,
326417,
326418,
},
["Stock 6"] = {
318624,
},
["Stock 11"] = {
318627,
},
["Stock 16"] = {
318628,
},
["Paranomos beschwören"] = {
318633,
},
["Diener!"] = {
318634,
318936,
348772,
},
["Rackelschnatz beschwören"] = {
318637,
},
["Den Eumel beschwören"] = {
318639,
},
["Stock 1"] = {
318648,
352894,
},
["Verderbte Eingeweide"] = {
318657,
318678,
318688,
318708,
318714,
},
["Schlüpfriges kleines Ding"] = {
318679,
},
["Nichts wie weg!"] = {
318680,
},
["Ergreifen..."] = {
318682,
409680,
},
["Gestolpert"] = {
318685,
},
["Renny fangen"] = {
318692,
318693,
},
["[DNT] Curling"] = {
318695,
},
["[DNT] Immune To Bolster"] = {
318696,
},
["Gefräßiger Hass"] = {
318706,
318795,
318811,
318816,
318837,
318845,
319057,
319115,
319476,
},
["Paranomos das Einsatzzeichen geben"] = {
318709,
318719,
},
["Animaermächtigung"] = {
318718,
},
["Fangt den Fuchs!"] = {
318722,
318726,
318733,
318802,
318803,
318882,
318883,
},
["Rackelschnatz das Einsatzzeichen geben"] = {
318731,
318732,
318749,
318750,
},
["Fluchttimer"] = {
318735,
},
["Fuchsjagd abbrechen"] = {
318752,
},
["Maus jagen"] = {
318753,
},
["Dem Eumel das Einsatzzeichen geben"] = {
318756,
318757,
},
["Psychophagen erschaffen"] = {
318766,
318767,
},
["Psychischer Stoß"] = {
318768,
319013,
},
["Verstärkte Synapsen"] = {
318769,
},
["Psychophagische Anomalie"] = {
318770,
318969,
},
["Anima sammeln"] = {
318776,
318778,
322476,
},
["Ghostly Cosmetic (Hover, Allow While Dead)"] = {
318781,
},
["Animairrwisch"] = {
318792,
},
["Cancel All Maintain Summons/Despawn Personal Phase [DNT]"] = {
318794,
},
["Klingenschlitzen"] = {
318796,
},
["Gespenster erwecken"] = {
318798,
330788,
},
["Catch Renny: Ardenweald Credit"] = {
318805,
},
["Catch Renny: Bastion Credit"] = {
318806,
},
["Schlitzende Schneide"] = {
318807,
},
["Portal ins Paradies"] = {
318820,
},
["Packender Tod"] = {
318825,
318830,
},
["Die Netherhöhle"] = {
318826,
},
["Betäubendes Niederschlagen"] = {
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
["Eruptionsstöße"] = {
318835,
318841,
318857,
},
["Sündenblitz"] = {
318844,
319447,
341133,
344946,
},
["Cosmetic Summon In Gargoyle Male"] = {
318858,
324237,
344872,
},
["Gefräßiger Schild"] = {
318860,
},
["Verbleibende Fliegen"] = {
318862,
},
["Übler Gestank aus dem Jenseits"] = {
318872,
},
["Catch Renny: Maldraxxus Credit"] = {
318874,
},
["Renny"] = {
318876,
},
["~Renny Hidden Passive"] = {
318886,
},
["Rennys Blinzeln"] = {
318887,
},
["Ihr seid interessant"] = {
318902,
318904,
},
["Klingerang"] = {
318911,
318979,
318992,
},
["Haschender Geist"] = {
318920,
318924,
318925,
},
["~Grasping Spirit Teleport Self"] = {
318928,
},
["Vulpintricks"] = {
318939,
},
["Sündenklinge"] = {
318946,
319009,
},
["Schwärendes Rülpsen"] = {
318949,
334927,
},
["Nächstes Reich!"] = {
318953,
},
["Fähigkeitsauswahl"] = {
318954,
},
["Animalisches Anwesen"] = {
318959,
},
["Faust von Krengaath"] = {
318988,
318996,
318997,
319077,
319087,
319088,
319092,
319093,
319094,
319095,
319096,
},
["~Fist of Krengaath Dummy Aura"] = {
318989,
},
["Todesgriffrüstung"] = {
318998,
},
["Stimme des Kerkermeisters"] = {
319000,
},
["Schaudernde Explosion"] = {
319001,
},
["Gefräßiger Sturzflug"] = {
319002,
319014,
1245404,
1245406,
1245839,
1248151,
1248153,
1257693,
1259403,
1259824,
},
["Verzweifelte Raserei"] = {
319011,
},
["Nebelschritt"] = {
319012,
337887,
},
["[DNT] Burrow"] = {
319018,
319024,
319025,
},
["Regenerative Häutung"] = {
319021,
319022,
347539,
},
["Dunkler Windstoß"] = {
319026,
},
["Psychophagen herbeirufen"] = {
319028,
},
["Verbesserte tückische Klinge"] = {
319032,
},
["Baum schlagen"] = {
319034,
},
["Versiegelte Schriftrolle der Seelenfäule erschaffen"] = {
319035,
},
["[DNT] Mustered Wagon"] = {
319036,
},
["[DNT] Mustering"] = {
319037,
},
["Perplex"] = {
319039,
},
["Elethiumgewichte"] = {
319041,
347968,
},
["Sündenstein von Inquisitorin Stelia lesen"] = {
319043,
},
["Gorgoa"] = {
319044,
326951,
},
["Sündenstein von Inquisitor Vilhelm lesen"] = {
319049,
},
["Bezwungene Seele beschwören"] = {
319052,
},
["Zum Szenariobeginn teleportieren"] = {
319055,
},
["Elethiumschleier"] = {
319056,
356954,
},
["Stock 21"] = {
319060,
},
["Stock 26"] = {
319061,
},
["[DNT] Credit Check"] = {
319062,
319072,
},
["Verbessertes Wundgift"] = {
319066,
},
["[DNT] Willowblossom Gossip Convo 1"] = {
319067,
},
["[DNT] Willowblossom Gossip Convo 2"] = {
319068,
},
["[DNT] Willowblossom Gossip Convo 3"] = {
319069,
},
["Zersetzender Schleim"] = {
319070,
328531,
338889,
340210,
340211,
340219,
1215412,
1215413,
},
["Seelenansturm"] = {
319071,
319078,
},
["[DNT] Willowblossom Combat Convo 1"] = {
319073,
},
["[DNT] Willowblossom Combat Convo 2"] = {
319074,
},
["[DNT] Create Tonal Mallet"] = {
319075,
},
["Play Scene: Easy Money"] = {
319081,
347682,
},
["Dunkelschwingenrebell"] = {
319083,
321933,
321941,
},
["Nebellockvogel"] = {
319085,
319086,
319089,
},
["Pedestal Used (DNT)"] = {
319102,
},
["Lightspawn Freed (DNT)"] = {
319108,
},
["Speak with Alexstrasza Credit"] = {
319114,
},
["[DNT] Ping - Watcher Doors Closing"] = {
319116,
},
["Cosmetic Stalker Siphon"] = {
319117,
},
["Inaktiver steingeborener Exekutor"] = {
319118,
},
["Construction Window: Stoneborn Executor [DNT]"] = {
319119,
},
["Dummy [DNT]"] = {
319121,
321423,
413019,
1284128,
1284181,
1284760,
1284761,
1284762,
1284763,
1284764,
1284765,
1284766,
1284767,
1284768,
1284769,
1284770,
1284771,
1284772,
1284773,
1284774,
1285703,
1302798,
1302799,
},
["Contribute Anima [DNT]"] = {
319122,
},
["Ping Alexstrasza for RP"] = {
319123,
},
["Verpuffen"] = {
319125,
319717,
352780,
411568,
411569,
},
["[DNT] Wielding Fearbreaker"] = {
319130,
},
["Suppenprovost abbrechen"] = {
319133,
},
["Light Ritual (DNT)"] = {
319137,
},
["Sylvansturz"] = {
319138,
319140,
},
["Läuternde Sphäre"] = {
319139,
319141,
319142,
},
["Override: Inquisitor Stelia [DNT]"] = {
319143,
},
["Milbe hält Seele"] = {
319144,
},
["Zur Milbe teleportieren"] = {
319146,
},
["~Fist of Krengaath Unlurk FX"] = {
319148,
},
["Reanimieren"] = {
319149,
},
["Ping Varlassen 1"] = {
319154,
},
["Ask for Secret Credit"] = {
319159,
},
["Gabe des Lichts"] = {
319160,
},
["[DNT] Cancel Convo - Uldir Diagnostic"] = {
319161,
},
["[DNT] Cancel Convo - Network Diagnostics"] = {
319162,
},
["[DNT] Cancel Convo - Uldaman Diagnostics"] = {
319163,
},
["[DNT] Cancel Convo - Ulduar Diagnostics"] = {
319164,
},
["[DNT] Cancel Convo - Chamber Intro"] = {
319165,
},
["Return with Book Credit"] = {
319166,
},
["Cancel Knockback Trigger"] = {
319169,
},
["[DNT] Titan Channel"] = {
319170,
},
["Countercurse Channel Done credit"] = {
319176,
},
["Gegenfluch wirken"] = {
319177,
345021,
345227,
},
["Cosmetic Glow"] = {
319179,
},
["Portal kanalisieren"] = {
319180,
319183,
1241576,
1268963,
},
["Führt den Gegenfluch aus!"] = {
319181,
},
["[DNT] Generic - Dark Kyrian Drain Beam Channel on Stalkers"] = {
319182,
},
["Versteinerndes Brüllen"] = {
319186,
},
["Blütenfeld"] = {
319191,
320101,
342761,
342774,
342781,
},
["Verschlingerstrahl"] = {
319193,
319436,
},
["Kill Credit: Destroy Statue [DNT]"] = {
319195,
388737,
},
["Kill Credit: Dig Dirt [DNT]"] = {
319196,
},
["Kill Credit: Destroy Planks 2 [DNT]"] = {
319198,
},
["Kill Credit: Destroy Planks 3 [DNT]"] = {
319200,
},
["Kill Credit: Open Shutters [DNT]"] = {
319201,
319396,
},
["Bringt es auf meine Art zu Ende, Gespräch"] = {
319202,
},
["Kill Credit: Light Candle 1 [DNT]"] = {
319203,
},
["Kill Credit: Light Candle 2 [DNT]"] = {
319204,
},
["Kill Credit: Light Candle 3 [DNT]"] = {
319205,
},
["Elethiumdiffusion"] = {
319206,
319209,
347969,
347970,
356851,
356852,
},
["Versteinernde Asche"] = {
319207,
},
["Geselligkeit"] = {
319210,
320127,
320130,
320209,
320212,
},
["Besänftigende Stimme"] = {
319211,
320267,
},
["Mächtiger Kokon"] = {
319213,
320009,
},
["Schlafwandler"] = {
319216,
320235,
},
["Kapselpfleger"] = {
319217,
320221,
320224,
320225,
320226,
348121,
350041,
},
["Tutorial -  Remind Use Item"] = {
319220,
},
["Glitterausbruch"] = {
319224,
319400,
},
["~Petrifying Shout Followup Missile"] = {
319225,
},
["Verderbte Reißzähne"] = {
319226,
319228,
},
["Animaeisches Zermalmen"] = {
319227,
},
["Zornige Anrufung"] = {
319229,
},
["Unheiliger Pakt"] = {
319230,
319232,
319233,
319236,
319238,
319240,
319243,
319245,
319248,
319249,
319255,
},
["[DNT] Scene - Restart Forge"] = {
319242,
319888,
320205,
320206,
},
["Entzug des Bösen"] = {
319250,
319253,
},
["Wut entziehen"] = {
319251,
319490,
},
["Kill Credit: Light Candle 4 [DNT]"] = {
319252,
},
["Lockstrahl"] = {
319254,
},
["Ping Bunny + Update Phase [DNT]"] = {
319256,
},
["Gegenmaßnahme entschärfen"] = {
319257,
},
["[DNT] Cancel - Webbed"] = {
319263,
},
["[DNT] Magni Exclusion"] = {
319264,
319265,
},
["~Lure Knockback Event"] = {
319267,
},
["Summon Ash Elemental Add Unlurk FX"] = {
319272,
},
["Elethiumknebel"] = {
319276,
},
["Schattenwindstoß"] = {
319277,
319282,
},
["Veteran des Vierten Krieges"] = {
319278,
},
["Elethiumalembik"] = {
319279,
},
["Elethiumsignal"] = {
319280,
},
["Elethiumlebenskapsel"] = {
319281,
},
["Generic Dust Poof Visual - Charge or Leap arrival Visual"] = {
319283,
},
["Elethiumträne"] = {
319285,
},
["Elethiumlaterne"] = {
319287,
},
["Elethiumrauchbrenner"] = {
319288,
},
["Animaeische Absorption"] = {
319291,
},
["[DNT] Scene - Uldum Intro"] = {
319299,
319302,
319303,
},
["Ping Varlassen 2"] = {
319300,
},
["Pilzringprüfer"] = {
319301,
},
["Makaber beschwören"] = {
319306,
},
["~Summon Ash Elemental Broadcast Local Push Data"] = {
319307,
},
["Glimmerbestäubung"] = {
319308,
},
["Kill Credit: End of the Road"] = {
319312,
319313,
},
["Mitternachtsrose"] = {
319315,
},
["Animaeische Energie"] = {
319316,
},
["[DNT] Credit - Zan-Tien Lore"] = {
319317,
},
["[DNT] Credit - Dokani Lore"] = {
319318,
},
["[DNT] Credit - Baruk Lore"] = {
319319,
},
["[DNT] Credit - Rajani Lore"] = {
319320,
},
["[DNT] Event - Serpent Masters Read"] = {
319321,
319329,
},
["[DNT] Event - Will of Stone Read"] = {
319322,
319331,
},
["[DNT] Event - Power Through Blood Read"] = {
319323,
319330,
},
["[DNT] Event - Origins Read"] = {
319324,
319332,
},
["Matriarchin erscheint"] = {
319333,
319378,
319379,
},
["Matriarchin abbrechen"] = {
319337,
},
["[DNT] Blood Casting"] = {
319338,
},
["[DNT] Blood Channel"] = {
319339,
},
["[DNT] Channel Lightning"] = {
319340,
},
["[DNT] Subjugation"] = {
319342,
},
["Seismischer Donner"] = {
319343,
},
["Spuren der Ewigkeit"] = {
319346,
321428,
},
["Verbesserte Reinkarnation"] = {
319352,
},
["[DNT] Phalynx Transform"] = {
319358,
},
["Kill Credit: Find Fragment [DNT]"] = {
319359,
359612,
},
["Test  AOE Sinstone Golem Spell"] = {
319360,
319362,
},
["Ri'sich beschwören"] = {
319361,
},
["Pilz einpflanzen"] = {
319368,
},
["Grässlicher Ausstoß"] = {
319375,
},
["[DNT] Mirror Bunny Ping"] = {
319377,
},
["[DNT] Teleport - Back to Palace"] = {
319381,
},
["[DNT] Generic - Dark Kyrian Beam Channel Omni on Stalkers"] = {
319382,
},
["Schreckenschaos"] = {
319383,
319384,
319385,
319404,
},
["Verlassen..."] = {
319387,
},
["Austrocknungsformel"] = {
319388,
319418,
},
["Ping Tizo"] = {
319389,
},
["Nekrotisch ermächtigt"] = {
319392,
},
["Kill Credit: Destroy Planks 1 [DNT]"] = {
319393,
},
["Leerenzerstörung"] = {
319401,
319402,
319944,
1215161,
},
["[DNT] Scene - Restart Engine"] = {
319405,
319410,
319413,
},
["Verschmolzene Sünde"] = {
319406,
319409,
},
["Rakheo Area Trigger"] = {
319407,
},
["Phaestus, Genesis der Äonen"] = {
319408,
319590,
319901,
320241,
334043,
348164,
},
["Stock 31"] = {
319412,
},
["[DNT] Javelin Throw"] = {
319415,
},
["Gruselige Kriecher"] = {
319417,
319440,
319443,
329238,
329239,
345414,
346862,
346863,
},
["Huschende Bisse"] = {
319429,
319536,
},
["[DNT] POI Prereq"] = {
319430,
},
["Copy Appearance"] = {
319431,
319542,
},
["Cosmetic Transform: Revendreth Statues"] = {
319433,
},
["Cosmetic Cancel All Stoneborn Transforms"] = {
319434,
},
["Invis and Stalker"] = {
319437,
319461,
},
["Wundstarrmampf beschwören"] = {
319438,
},
["[DNT] Ping - Reset Gossip"] = {
319448,
},
["Stachelfallensteuerungstimer"] = {
319450,
319464,
319468,
319577,
319833,
331555,
331559,
331563,
},
["[DNT] Suppress Gossip"] = {
319453,
},
["Ruf des Druidenältesten"] = {
319454,
426784,
426790,
},
["Wurzel ausreißen"] = {
319456,
},
["[DNT] Ping - Questline Complete"] = {
319458,
},
["Comment Ping Emeni"] = {
319462,
},
["Dionae Combat Pulse"] = {
319463,
319467,
319471,
},
["Start Maldraxxus Finale Scenario"] = {
319466,
},
["[DNT] Reset Names"] = {
319472,
},
["[DNT] Ping - Mount Up"] = {
319474,
},
["Erbarmen der Verschmähten"] = {
319475,
},
["Ping Dredgers [DNT]"] = {
319491,
},
["Uprooting Creature - Uprooting [DNT]"] = {
319492,
},
["Auge des Kerkermeisters: Aktuell Stufe 00"] = {
319493,
},
["Auge des Kerkermeisters: Aktuell Stufe 01"] = {
319494,
},
["Auge des Kerkermeisters: Aktuell Stufe 02"] = {
319495,
},
["Auge des Kerkermeisters: Aktuell Stufe 03"] = {
319496,
},
["Uprooting Creature - Cleanup [DNT]"] = {
319498,
},
["Dummy Bat Hanging Anim"] = {
319499,
},
["Cosmetic - Slime Cauldron"] = {
319502,
},
["Auge des Kerkermeisters: Aktuell Stufe 04"] = {
319503,
},
["Belastende Fesseln"] = {
319505,
319509,
},
["Hasserfüllter Ausbruch"] = {
319506,
},
["Vorsichtig häuten"] = {
319508,
},
["Vorsichtiges Häuten"] = {
319511,
322727,
322776,
322792,
},
["Tod der Matriarchin"] = {
319512,
},
["Unbekannte Anomalie"] = {
319513,
319520,
},
["Hass entziehen"] = {
319514,
319529,
319532,
319533,
365651,
365657,
365661,
365666,
},
["[DNT] Reuse Me [MTMM]"] = {
319515,
},
["[DNT] See Mikanikos Hammer"] = {
319516,
},
["Uprooting Creature - Complete [DNT]"] = {
319518,
},
["Kyrianischen Hammer schleudern"] = {
319525,
},
["Regelmäßig Angreifer beschwören"] = {
319527,
319530,
336765,
336766,
},
["[DNT] Summon Kyrian"] = {
319528,
321429,
321430,
321431,
325592,
325598,
330787,
331002,
335065,
335066,
339462,
},
["Schattenhaft (nekromantisch)"] = {
319540,
},
["Schwingenbö"] = {
319541,
319559,
319569,
374797,
},
["Überfließender Kelch"] = {
319544,
336839,
357747,
},
["[DNT] Kill Credit: Vesper"] = {
319550,
},
["Staubsturmwetter"] = {
319554,
},
["Eilige Barrikade errichten"] = {
319556,
},
["Verbarrikadiert"] = {
319557,
},
["Gräberhammer"] = {
319565,
},
["Zusetzen"] = {
319566,
},
["Override: Inquisitor Vilhelm [DNT]"] = {
319570,
},
["Communing channel done credit"] = {
319578,
},
["Animabeute suchen"] = {
319579,
319582,
},
["[DNT] Countdown"] = {
319581,
344064,
416721,
},
["[DNT] Grant Supplies"] = {
319587,
319596,
},
["Eject All Players [DNT]"] = {
319588,
},
["Steinzerschmetternder Sprung"] = {
319592,
319941,
319962,
},
["[DNT] Talking Heads 01"] = {
319593,
},
["[DNT] Talking Heads 02"] = {
319594,
327153,
},
["[DNT] Talking Heads 03"] = {
319595,
327157,
},
["Opfergabe an N'Zoth"] = {
319601,
},
["Abkürzung freischalten"] = {
319605,
319649,
},
["Shortcut - Floor 11"] = {
319607,
},
["[DNT] Fade to White"] = {
319612,
342205,
351497,
},
["[DNT] Fade From White"] = {
319613,
325536,
},
["[DNT] Completion Dummy Ping"] = {
319615,
},
["Echelonaufladung"] = {
319616,
},
["Animastoß vorbereiten"] = {
319618,
},
["Versetzungsfalle"] = {
319619,
319627,
319634,
319636,
320155,
320183,
320834,
334199,
},
["[DNT] Paralytic Toxin"] = {
319621,
},
["Neuausrichtung der Maldraziterfassung"] = {
319622,
},
["Animawirbel"] = {
319623,
},
["Oberster Stock"] = {
319624,
},
["Phantomparasit"] = {
319626,
319765,
473577,
},
["Hide Death Knights (DNT)"] = {
319630,
},
["Summon Shandris (DNT)"] = {
319631,
319635,
320110,
320111,
320119,
323677,
323678,
},
["Zurückgeforderte Seele"] = {
319637,
},
["Sofort tötender Wirkungsbereich"] = {
319638,
332910,
},
["[DNT] Anima Ward Ping"] = {
319640,
},
["Teleport to Ledge [DNT]"] = {
319641,
356135,
},
["Door of Shadows Teleport Visuals [DNT]"] = {
319642,
},
["Himmlische Reflexe"] = {
319644,
},
["[DNT] Gauntlet Right"] = {
319647,
},
["Mittlerhandel"] = {
319648,
},
["Boshafter Kopfstoß"] = {
319650,
},
["Lechzender Entzug"] = {
319654,
319655,
},
["Carry Sinstone Medium 3 [DNT]"] = {
319656,
},
["Essenzwoge"] = {
319657,
320862,
},
["[DNT] Gauntlet Left"] = {
319658,
},
["[DNT] Breastplate"] = {
319659,
},
["[DNT] Neckplate"] = {
319660,
},
["Farbe der Energieleiste überschreiben (Blau)"] = {
319662,
346322,
},
["Reverse Cast Ride Seat 7"] = {
319663,
},
["[DNT] Credit - Minus Kill"] = {
319665,
},
["[DNT] Transition to Boss Phase"] = {
319667,
319670,
327424,
},
["[DNT] Transition To Boss Phase"] = {
319668,
},
["Spektralreichweite"] = {
319669,
},
["Blitz der überwältigenden Kraft"] = {
319673,
332357,
},
["AICast: Despawn Personal Phase [DNT]"] = {
319675,
340697,
353003,
},
["Betäubt und zu Boden gestoßen"] = {
319680,
},
["Blocker: No Phase Aura"] = {
319681,
},
["8.3 N'Zoth Raid - Obsidian Destroyer - Boss - [INTERNAL] Damage Add - 01 Damage - TJS"] = {
319683,
},
["Trennendes Schmettern"] = {
319685,
},
["Essenzabsorption"] = {
319687,
319688,
330468,
},
["Enter Torghast (DNT)"] = {
319692,
},
["[DNT] Fearstalker Slain By Accuser"] = {
319700,
},
["Blutstrom"] = {
319702,
319703,
326389,
1300980,
1300982,
1300985,
1300997,
1303230,
1303235,
1306821,
1308540,
},
["[DNT] Place Crystal"] = {
319704,
},
["[DNT] Red Shadowy Effect"] = {
319705,
},
["[DNT] Sabotage Obelisk"] = {
319708,
},
["Scharmützelnder Sprung"] = {
319711,
319714,
},
["Niederwalzen"] = {
319713,
319715,
319718,
},
["Ausbruch der Nachtkriegerin"] = {
319716,
320052,
320053,
320059,
320065,
349950,
349952,
349953,
349955,
355272,
355274,
355275,
355281,
},
["Grobes Schmettern"] = {
319719,
},
["Schlundsprung nach Cocyrus"] = {
319721,
319722,
328867,
328941,
348311,
350000,
350001,
350004,
},
["Besudelte Projektion"] = {
319723,
},
["[DNT] Generic - Kyrian Impact"] = {
319725,
},
["[DNT] Eridia Conversation"] = {
319726,
},
["Reverse Cast: Drain Anima [DNT]"] = {
319730,
},
["[DNT] HoO Interior"] = {
319731,
},
["Fleisch aus lebendem Schleim"] = {
319732,
324366,
324377,
},
["Steinruf"] = {
319733,
319734,
},
["[DNT] Activate Obelisk"] = {
319736,
},
["Gormzähmer Tizo beschwören"] = {
319740,
},
["Reflektiertes Licht"] = {
319742,
319771,
319772,
321411,
321493,
},
["[DNT] Rendle Work on Gargon"] = {
319747,
319748,
},
["CH03 Personal Phase"] = {
319750,
},
["Schlundsprung zu den Ebenen der Qual"] = {
319751,
319752,
},
["Schlundsprung zum Tiegel der Verdammten"] = {
319754,
319756,
},
["Throughput Conduit Entry"] = {
319755,
},
["Survival Conduit Entry"] = {
319757,
},
["Utility Conduit Entry"] = {
319758,
},
["[DNT] Cancel Conversation"] = {
319759,
319768,
338602,
345190,
361131,
361862,
363803,
364056,
364260,
365079,
366481,
366482,
366483,
366485,
366487,
366502,
366568,
366569,
366570,
366572,
366761,
366772,
366783,
368752,
368834,
369228,
369441,
369449,
370116,
371474,
371481,
373697,
373719,
373847,
374078,
374435,
374464,
374843,
383324,
383360,
383966,
392857,
392975,
394360,
394374,
394510,
394511,
396837,
397345,
397944,
399955,
400560,
403055,
403343,
403572,
403581,
404081,
408240,
426100,
435099,
435346,
435530,
435562,
436301,
440690,
440692,
440693,
463400,
464254,
1221546,
1221547,
1221548,
1221669,
1224336,
1224361,
1224687,
1235103,
1236672,
1236673,
1308969,
},
["Begleiterbewegungssteuerung"] = {
319762,
},
["ForceCast: Conversation 1 [DNT]"] = {
319763,
},
["Conversation 1 [DNT]"] = {
319764,
},
["Auge des Kerkermeisters: Punkte hinzufügen"] = {
319766,
319769,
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
["Start Private Conversation [DNT]"] = {
319767,
},
["Schleim anlocken"] = {
319776,
319777,
324459,
324490,
326247,
326248,
326273,
327062,
327063,
327064,
327067,
327068,
327224,
327228,
327229,
327230,
327232,
327581,
327584,
327585,
327586,
327587,
327597,
327598,
327599,
327600,
327603,
327604,
327605,
327608,
327609,
327612,
327613,
327614,
328663,
333417,
333418,
333419,
335514,
335517,
335524,
335525,
339209,
339210,
339211,
339217,
339218,
339219,
},
["Konvergieren"] = {
319779,
},
["Schleim verschlingen"] = {
319780,
},
["[DNT] Sin'dane Ping"] = {
319784,
},
["Night Warrior Charge (DNT)"] = {
319785,
},
["Empowered Visuals Only [DNT]"] = {
319810,
},
["In der Bresche"] = {
319818,
},
["Majestätischer Biss"] = {
319821,
},
["Schutz des Obersten Kämmerers"] = {
319823,
},
["[DNT] Play RTC: Workshop Move Out"] = {
319824,
},
["[DNT] Credit - Banner Interact"] = {
319839,
},
["[DNT] Credit - Zara'thik War Banner"] = {
319841,
},
["Ping Breach Controller"] = {
319842,
},
["Land der Toten"] = {
319874,
319887,
319897,
319900,
319902,
319909,
321226,
333626,
333627,
},
["Seelenbarrierenstatus"] = {
319884,
},
["Ping Breach Members"] = {
319885,
},
["Seelenabstoßung"] = {
319886,
},
["Verwestes Fleisch"] = {
319889,
319890,
},
["Zerbrochener Animakristall"] = {
319892,
},
["Tainted Anima Crystal Ping"] = {
319893,
},
["Getrübtes Animaschröpfungsgeschoss"] = {
319896,
},
["Ersatz für automatischen Angriff"] = {
319905,
320578,
320590,
},
["Animaatem"] = {
319910,
319917,
},
["Vision der Sünde"] = {
319911,
},
["Ruinöser Schrecken"] = {
319916,
},
["Ruinöse Monstrosität"] = {
319920,
319921,
320075,
320391,
320392,
320393,
320406,
321959,
},
["Spiegelteleport: Refugium des Wahnsinnigen"] = {
319932,
},
["Getrübte Animakristallverwandlung"] = {
319933,
},
["[DNT] Teleport: Dredhaven"] = {
319934,
},
["Animaprojektion"] = {
319937,
323728,
},
["Gul'dan darstellen"] = {
319945,
},
["Test Jump Up"] = {
319946,
},
["Grashaal Ride [DNT]"] = {
319948,
},
["Teleport to Balcony [DNT]"] = {
319950,
},
["Verbesserter Shurikensturm"] = {
319951,
},
["Void Control <NYI>"] = {
319953,
},
["~Reverse Cast Ride Vehicle, Seat 2~"] = {
319954,
},
["~Reverse Cast Ride Seat 2~"] = {
319955,
320318,
},
["Fleischkollaps"] = {
319956,
},
["[DNT] Diffuse Flower"] = {
319961,
},
["Mirror Teleport: The Shrouded Asylum - 1b"] = {
319963,
},
["Szenario betreten"] = {
319964,
341823,
434492,
},
["Steinzerstörung"] = {
319965,
},
["Ruinöse Raserei"] = {
319966,
363027,
363028,
},
["[DNT] Collect Rune of Adroit Ingenuity"] = {
319967,
},
["Schatzsteuerung"] = {
319968,
},
["[DNT] Ping Plague Deviser to Say Goodbye (First Location)"] = {
319971,
},
["Zerstreuende Blume"] = {
319972,
},
["Für den Krieg gebaut"] = {
319973,
332841,
332842,
},
["Beständige Düsternis"] = {
319978,
321012,
},
["Geschlossen voran"] = {
319982,
333104,
},
["Schicklichkeit im Ödland"] = {
319983,
333218,
333221,
333251,
},
["Seeleneingeweide"] = {
319984,
},
["Fernkampfüberbrückung"] = {
319985,
},
["Stinkender Biss"] = {
319994,
323885,
},
["Knisternde Anima"] = {
319995,
320006,
},
["Drum Cosmetic"] = {
319999,
},
["Finsteres Spaltern"] = {
320002,
},
["Eitriges Zerschmettern"] = {
320018,
},
["Skeletal Archer Cosmetics"] = {
320024,
},
["[DNT] Cosmetic Boss Channel"] = {
320025,
},
["Reanimiert"] = {
320026,
},
["Death's Door (DNT)"] = {
320027,
338598,
},
["Exit Torghast (DNT)"] = {
320030,
},
["Treasure Key Placeholder"] = {
320031,
320032,
},
["Flamme des Wissens"] = {
320033,
},
["Peinigende Heimzahlung"] = {
320035,
},
["Nekromantische Barriere"] = {
320036,
},
["Verseuchtes Aas"] = {
320040,
},
["Glimmernde Illusion"] = {
320041,
320071,
320077,
320078,
320098,
320134,
320773,
320776,
},
["[DNT] Anima Barrier"] = {
320042,
},
["[DNT] Barrier Periodic"] = {
320044,
},
["Animaaufnahme"] = {
320046,
},
["[DNT] Anima Missile"] = {
320047,
357133,
357134,
},
["Macht der Nachtkriegerin"] = {
320049,
349949,
355270,
355442,
},
["Verschlossen"] = {
320051,
320172,
320173,
320457,
320458,
320459,
320460,
320482,
352837,
352884,
355276,
355277,
355278,
376718,
376719,
376720,
376721,
1237384,
1283778,
1303092,
1303301,
1303306,
1303307,
1303311,
1303312,
1303313,
1303314,
1303972,
1308919,
1309193,
1310203,
},
["Monitor"] = {
320054,
1245208,
1249168,
},
["Toxische Absonderung"] = {
320062,
320066,
320068,
329603,
432124,
442621,
},
["Heilung der Nachtkriegerin"] = {
320064,
349951,
355273,
},
["Return [DNT]"] = {
320073,
338859,
339077,
339078,
339082,
339083,
339084,
339085,
339086,
339087,
339088,
339089,
1241968,
},
["Oribos - Etagenportal - Aufwärts - Norden"] = {
320074,
},
["Portal: Etagen von Oribos"] = {
320076,
},
["Launendorn"] = {
320081,
},
["Portal: Oribos Floors - Down"] = {
320082,
},
["Oribos - Etagenportal - Abwärts - Norden"] = {
320083,
},
["Shandris Joins (DNT)"] = {
320086,
},
["Tyrande Joins (DNT)"] = {
320087,
},
["[DNT] Paragon Shield Channel"] = {
320088,
},
["Teleport: Gebiet A"] = {
320089,
},
["Stahlvortex"] = {
320091,
320094,
320095,
324082,
},
["Großes Horn des Runenhirsches"] = {
320092,
320096,
},
["Blut und Ruhm"] = {
320102,
320112,
320114,
320287,
},
["Seelenführer"] = {
320108,
320118,
},
["Schlüssel aufheben"] = {
320109,
355288,
355290,
355293,
},
["Nebelgestalt"] = {
320116,
324599,
329413,
},
["Spielercharaktere in die Arena bringen"] = {
320117,
320315,
320316,
320330,
},
["Schleim injiziert"] = {
320121,
320128,
320129,
332581,
},
["Allgegenwärtige Magie"] = {
320122,
},
["Nebelhafte Verbündeten rufen"] = {
320123,
320131,
},
["[DNT] Spell Visual - Necro Casting"] = {
320124,
},
["[DNT] Has Spear"] = {
320126,
},
["Schleim rülpsen"] = {
320135,
333921,
458610,
},
["Schlick rülpsen"] = {
320138,
320159,
320161,
320163,
320367,
320368,
320369,
320373,
320375,
343667,
343668,
343669,
343670,
343671,
},
["Diabolischer Uuuuuuuuuntergang!"] = {
320141,
320142,
},
["Speer fangen"] = {
320146,
},
["Feenamulett"] = {
320148,
},
["PvP Mechanic Dueling Ring Area Trigger"] = {
320149,
},
["[DNT] Flavor Area Trigger"] = {
320151,
},
["In der Duellgrube"] = {
320153,
},
["Portal: Oribos"] = {
320160,
344597,
344598,
359102,
359473,
},
["Verherrlicht"] = {
320165,
},
["Portal: Sanktum des Ardenwalds"] = {
320166,
},
["Blutig geschlagen"] = {
320167,
335740,
},
["Kreissäge werfen"] = {
320168,
326523,
326536,
},
["Summon Garrick - Combat Training (DNT)"] = {
320175,
},
["Auge des Kerkermeisters: Bösartigen Schemenhund beschwören"] = {
320176,
},
["Auge des Kerkermeisters: Schlundgebundenen Wächter beschwören"] = {
320181,
},
["Herabflattern"] = {
320185,
320188,
320234,
},
["Auge des Kerkermeisters: Schlundgebundenen Pirscher beschwören"] = {
320189,
},
["Auge des Kerkermeisters: Schlundgebundenen Seelenweber beschwören"] = {
320190,
},
["Auge des Kerkermeisters: Schlundgebundene Wache beschwören"] = {
320191,
},
["Auge des Kerkermeisters: Schlundgebundenen Inquisitor beschwören"] = {
320192,
},
["Auge des Kerkermeisters: Schlundgebundenen Fessler beschwören"] = {
320193,
},
["[DNT] Cosmetic Kyrian Melee Periodic"] = {
320194,
},
["Auge des Kerkermeisters: Schlundgebundene Schwarzwache beschwören"] = {
320195,
},
["[DNT] Cosmetic Kyrian Melee Faked Attack"] = {
320198,
},
["[DNT] Cosmetic Kyrian Melee Faked Combo"] = {
320199,
},
["Nähnadel"] = {
320200,
334487,
},
["Auge des Kerkermeisters: Todesbote Ankoros beschwören"] = {
320201,
},
["Auge des Kerkermeisters: Grallox beschwören"] = {
320202,
},
["Auge des Kerkermeisters: Abfänger Blieforn beschwören"] = {
320203,
},
["Summon Garrick - (STM)"] = {
320211,
},
["Nekroblitz"] = {
320214,
339223,
342358,
1254433,
},
["Explodierender Gormling"] = {
320215,
},
["Checking Main Ability Used (DNT)"] = {
320220,
},
["Tutorial - Check Resource"] = {
320222,
},
["Tutorial - Player Has Enough Points (DNT)"] = {
320223,
},
["Ausgelaugte Hülle"] = {
320227,
},
["~Pod Dissolve In"] = {
320228,
320231,
},
["Explosive Vorrichtung"] = {
320230,
320232,
},
["Aggro Ping [DNT]"] = {
320233,
},
["Verschlingerbrut"] = {
320236,
320237,
331258,
368559,
},
["Stacking Test 1"] = {
320238,
},
["[DNT] Kill Mor'Bitan -- AOE"] = {
320239,
},
["Stacking Test 2"] = {
320240,
},
["[DNT] Remove Phaestus"] = {
320242,
},
["Der letzte Schlag"] = {
320245,
347594,
},
["Combat Pt 2 Base Tutorial - Point System Start"] = {
320246,
},
["Combat Tutorial Pt 2 - Ability Reminder"] = {
320247,
},
["Combat Tutorial Pt 2 - Clear Tutorials"] = {
320250,
},
["Combat Tutorial Pt 2 - Point Usage Reminder"] = {
320251,
},
["Combat Tutorial Pt 2 - Tutorial Finished"] = {
320260,
},
["~PvP Mechanic Purge Debuffs~"] = {
320265,
},
["Comment Ping Vashj"] = {
320270,
},
["~Displacement Trap DEBUG~"] = {
320271,
320275,
},
["Spektrale Übertragung"] = {
320272,
320277,
320278,
333222,
345701,
},
["Paul's Test Spell"] = {
320273,
},
["Check Player Class, Change Trigger (DNT)"] = {
320274,
},
["Energieleiste von 'Blut und Ruhm'"] = {
320276,
},
["Blood and Glory Energize (Cooldown)"] = {
320279,
},
["Massenübertragung"] = {
320281,
},
["Tutorial - Check Combo Points"] = {
320284,
},
["Schleimzerquetscher"] = {
320285,
343673,
},
["Schleim zerquetschen"] = {
320286,
320777,
343674,
344002,
},
["Animalaterne halten"] = {
320288,
329000,
333398,
},
["Rogue - Eviscerate Proc (DNT)"] = {
320289,
},
["Eins mit dem Tod"] = {
320293,
320294,
342360,
},
["Runen erschaffen"] = {
320295,
376722,
},
["Latenter Groll"] = {
320297,
},
["Triefende Knochen"] = {
320298,
320304,
320308,
320309,
},
["Nekromantischer Blitz"] = {
320300,
},
["Feld der Träume"] = {
320302,
370062,
},
["Speer der Kalliope"] = {
320311,
},
["Heruntergeschluckter Zorn"] = {
320313,
},
["Belebender Schlamm"] = {
320319,
},
["Glücksstaub"] = {
320322,
320401,
},
["Comment Ping Helpers"] = {
320323,
},
["Garrick Charge to Dest (DNT)"] = {
320324,
},
["Charge Check (DNT)"] = {
320325,
320595,
320597,
},
["Versetzte Druckwelle"] = {
320326,
320327,
320329,
320723,
320727,
320730,
324090,
},
["Zurückdrängen"] = {
320333,
},
["Ping - Ardenweald Approach"] = {
320339,
},
["Warrior - Charge Proc (DNT)"] = {
320340,
320344,
},
["Massenextraktion"] = {
320341,
},
["Schöpfung erwecken"] = {
320358,
334612,
348371,
},
["Verbessertes Unterbrechen"] = {
320361,
},
["Einbalsamierungssekret"] = {
320363,
320365,
320366,
327664,
334476,
},
["[DNT] Upstairs"] = {
320371,
355555,
},
["[DNT] Downstairs"] = {
320372,
355556,
},
["Improved Warding (NYI)"] = {
320383,
},
["Combat Tutorial Pt 2 - Rage (DNT)"] = {
320385,
},
["Springende Gleven"] = {
320386,
},
["Perfekt ausbalancierte Gleve"] = {
320387,
},
["Kampfeinweisung, Teil 2 - Wut"] = {
320388,
},
["[DNT] Stewards Riding Bron"] = {
320389,
320395,
320396,
320399,
},
["Slam Check (DNT)"] = {
320394,
},
["Mit Schleim bedeckt"] = {
320400,
346524,
378423,
379011,
410190,
410193,
462249,
},
["[DNT] Right Chains"] = {
320403,
},
["Ping Passenger 2"] = {
320404,
},
["[DNT] Left Chains"] = {
320410,
},
["[DNT] Chain Ping"] = {
320411,
320414,
},
["Chaosfragmente"] = {
320412,
},
["Blicke können töten"] = {
320415,
},
["Lodernder Pfad"] = {
320416,
},
["Verbessertes Zeichen des Elends"] = {
320418,
},
["Rausch des Chaos"] = {
320421,
},
["Ping - Whisper Vyn"] = {
320423,
},
["Trümmer entfernen"] = {
320425,
320426,
1224424,
1224425,
1224426,
},
["Leuchtspur"] = {
320427,
},
["Ping - Bone Growth"] = {
320432,
},
["Katalysator benutzen"] = {
320433,
},
["Ping - Angier"] = {
320434,
},
["Ping - Xennir"] = {
320435,
},
["Ping - Wig'nit"] = {
320436,
},
["Ping - Guard Talk"] = {
320454,
320855,
},
["Sehne zerhacken"] = {
320463,
323793,
},
["Schattenbrunnen"] = {
320464,
320571,
320573,
320574,
345931,
},
["_JKL - Spell Visual Scene Script Test"] = {
320469,
},
["Hebel erschaffen"] = {
320471,
376655,
1283771,
},
["Hebel"] = {
320475,
320477,
324356,
324373,
418471,
418472,
418473,
1283775,
1283776,
},
["Verrostete Klauen"] = {
320512,
},
["Zehrende Seuche"] = {
320529,
320542,
},
["[DNT] Hold Broom"] = {
320533,
},
["Steinzeit"] = {
320559,
},
["AICast: Hollow Rock Disguise [DNT]"] = {
320565,
},
["Skip Engine of Nalak'sha Scenario [DNT]"] = {
320570,
},
["Skip Halls of Origination Scenario [DNT]"] = {
320572,
},
["[DNT] Summon Trigger"] = {
320575,
},
["Vernichtender Schlamm"] = {
320576,
328762,
},
["Privilegien der besten Kumpel von Steinkopf"] = {
320577,
},
["~Release Me (Drop Down)~"] = {
320579,
},
["Create Light Snack [DNT]"] = {
320581,
},
["Charge Knockback (DNT)"] = {
320583,
320585,
320605,
320767,
},
["[DNT] Spell Visual - Necromancer Channeling"] = {
320584,
336780,
},
["Larionfedern"] = {
320588,
},
["Gegnerschwarm"] = {
320592,
427024,
},
["Erbrechendes Würgen"] = {
320596,
320697,
320699,
320700,
441097,
441116,
441126,
441130,
},
["Kil'jaeden darstellen"] = {
320599,
},
["Erzürnendes Knurren"] = {
320602,
},
["Argus, den Zerrütter, darstellen"] = {
320603,
},
["Combat Pt 2 DOT Tutorial (DNT)"] = {
320604,
},
["Aggro Radius Check (DNT)"] = {
320606,
320649,
320705,
320741,
320766,
328550,
},
["Proper Attack Check (DNT)"] = {
320607,
},
["Ranged - Root (DNT)"] = {
320608,
},
["Check Corruption DoT (DNT)"] = {
320609,
},
["Blut verschlingen"] = {
320614,
320630,
},
["Schleimschröpfer"] = {
320616,
320618,
320619,
320620,
320627,
341080,
},
["Kampfeinweisung für regelmäßigen Schaden, Teil 2"] = {
320622,
320625,
320626,
320629,
},
["[DNT] Messana Ping 2"] = {
320623,
},
["[DNT] Messana Ping 3"] = {
320624,
},
["Nekrolaser"] = {
320632,
},
["Slime Siphon - Spawn Nodules"] = {
320633,
},
["Fragmentierte Pocke beschwören"] = {
320634,
},
["Rachsüchtige Fesseln"] = {
320635,
},
["Aschekaskade"] = {
320638,
320648,
320650,
},
["Verwirren!"] = {
320640,
},
["Aufdecken!"] = {
320641,
441796,
441932,
448309,
},
["Brutale Combo"] = {
320644,
},
["Check Shadow Word: Pain DoT (DNT)"] = {
320652,
},
["Reldorn beschwören"] = {
320653,
},
["In Bewegung bleiben"] = {
320658,
321467,
1290143,
},
["Niyas Werkzeuge: Kletten"] = {
320659,
},
["Niyas Werkzeuge: Gift"] = {
320660,
},
["Niyas Werkzeuge: Kräuter"] = {
320662,
},
["Kräftig schütteln"] = {
320669,
},
["Kettenernte"] = {
320674,
320748,
320749,
320751,
320752,
320762,
337054,
368583,
376034,
376036,
376037,
376038,
376039,
376045,
376047,
376048,
376055,
},
["Decal Test - LIA - DO NOT USE"] = {
320675,
},
["Xandrias Entschlossenheit"] = {
320677,
320680,
},
["Ping Reldorn"] = {
320681,
320682,
320683,
321055,
321288,
},
["Portal Down Visual"] = {
320684,
},
["Leerenausgebrannt"] = {
320686,
},
["Eilpatrouille"] = {
320687,
321527,
},
["Harvest Thoughts"] = {
320689,
320690,
},
["Bird Cave Personal Phase SHift"] = {
320691,
},
["Start Conversation and Fight"] = {
320694,
},
["Xav"] = {
320695,
},
["Knochenklaue"] = {
320696,
},
["Bibliotheksteleporter"] = {
320698,
325099,
},
["Animaressource"] = {
320704,
320712,
},
["Boshaftes Kriegsbanner"] = {
320707,
320709,
320716,
332736,
347629,
347630,
},
["Set Clear Skies DEBUG (DNT)"] = {
320713,
},
["Set Medium Fog DEBUG (DNT)"] = {
320714,
},
["Bluthunger"] = {
320717,
},
["Shaman - Melee Checker (DNT)"] = {
320719,
},
["Glitzernder Tod"] = {
320721,
},
["[DNT] Void Chest Effect"] = {
320725,
},
["Kolossale Exhumierung"] = {
320726,
},
["Begrüßer in Bewegung"] = {
320731,
320808,
321180,
},
["'Begrüßer in Bewegung' abbrechen"] = {
320733,
320809,
321181,
321182,
},
["Knockback (DNT)"] = {
320735,
},
["~Play RTC: Big Bad Drust Arrives~"] = {
320742,
320743,
},
["Woge der Erde"] = {
320746,
320747,
320756,
344478,
},
["Ping Garrick Check Finish (DNT)"] = {
320757,
},
["Play RTC: Fairy Theft"] = {
320758,
},
["Manaflut"] = {
320763,
1217525,
},
["Quest Interact Visual"] = {
320764,
},
["Check Moonfire DoT (DNT)"] = {
320769,
},
["Ungezügelter Jähzorn"] = {
320770,
343006,
},
["Eisiger Splitter"] = {
320771,
},
["[DNT] Ritual Tower Personal Phase"] = {
320781,
},
["Machtkristall beschwören"] = {
320787,
326899,
},
["Frostige Fesseln"] = {
320788,
320790,
323730,
357298,
397385,
},
["9.0 Maldraxxusfass tragen"] = {
320796,
},
["Escort Spawn Safety"] = {
320797,
},
["Trümmer tragen"] = {
320799,
},
["Randlauerer"] = {
320800,
320820,
},
["Hungrige Klaue"] = {
320803,
},
["Experimentelle Eichhörnchenbombe"] = {
320804,
320811,
320823,
},
["Sichelstoß"] = {
320805,
},
["Quest Tracker Gallath"] = {
320810,
},
["[DNT] Broker Channel on Cage"] = {
320812,
},
["Burning Cataclysm"] = {
320817,
},
["Letzter Handel"] = {
320822,
},
["Hand der Leere"] = {
320824,
320826,
},
["Quest Tracker Renavyth"] = {
320828,
},
["Check Pet (DNT)"] = {
320833,
},
["Anima überspannen"] = {
320838,
},
["Equip Saw + Mace"] = {
320841,
},
["Interkontinentale Raketenhühnchensalve"] = {
320844,
321011,
321061,
},
["Quest Tracker Phantoriax"] = {
320845,
},
["'Schattentor' erlernen"] = {
320846,
},
["Quest Tracker Indri"] = {
320850,
},
["'Wildtier zähmen' erlernen"] = {
320852,
},
["Geleiteter Stoß"] = {
320854,
},
["Jägerfähigkeiten erlernen"] = {
320858,
},
["Unheiliges Zerschmettern"] = {
320859,
},
["Don't See Kee-La (DNT)"] = {
320867,
},
["Schreckliches Wörterbuch"] = {
320868,
320964,
},
["Lichtberührte Überreste"] = {
320869,
},
["Blitzechofokus"] = {
320870,
321008,
},
["Eifer des Vandalen"] = {
320871,
321152,
},
["Blitzkiste"] = {
320872,
321153,
},
["Sengende Laterne"] = {
320873,
},
["Segen des gefallenen Priesters"] = {
320874,
350068,
},
["Verzehrender Refrain"] = {
320875,
},
["Trunk des heiligen Feuers"] = {
320876,
},
["Mal des rechtschaffenen Schutzes"] = {
320877,
321168,
},
["Heiliger Höllenstein"] = {
320878,
321171,
},
["Ideenverschlinger"] = {
320879,
},
["Schmerzrad"] = {
320880,
},
["Schattenbeute"] = {
320881,
321179,
},
["Rotglühende Gedankenpikser"] = {
320882,
},
["Rattenkadaversack"] = {
320883,
},
["Impulsor"] = {
320884,
},
["Modifizierter Impulsor"] = {
320885,
},
["Katharstift"] = {
320886,
321197,
},
["Schmerzbrechender Psalm"] = {
320887,
336165,
336167,
351631,
},
["Gedankenexplodierer"] = {
320888,
},
["Tagebuch der nekrotischen Gedanken"] = {
320889,
},
["Psychischer Taschendiebstahl"] = {
320890,
},
["Gebot der Ansteckung"] = {
320891,
},
["Fäden des Strippenziehers"] = {
320892,
444294,
452778,
},
["Räuchergefäß der Rohheit"] = {
320893,
},
["Animagriff"] = {
320894,
},
["Dicke Juteschärpe"] = {
320895,
},
["Verzauberter Schleier"] = {
320896,
},
["Warme Decke"] = {
320897,
321286,
},
["Schriftrolle des Suchers"] = {
320898,
321629,
},
["Zauberstabschmierfett"] = {
320899,
},
["Linse des Pandämoniums"] = {
320900,
},
["Hut des huschenden Zauberers"] = {
320901,
321634,
},
["Gravur des Bombardiers"] = {
320902,
},
["Einladung des Chaos"] = {
320903,
321661,
321665,
321667,
},
["Manaschuppe"] = {
320904,
},
["Saphirprisma"] = {
320905,
},
["Schriftrolle der leuchtenden Explosion"] = {
320906,
321594,
},
["Stark polierter Handspiegel"] = {
320907,
},
["Eisseele des Zauberers"] = {
320908,
},
["Unheimliche Lehren"] = {
320909,
},
["Konstellationsschild"] = {
320910,
321417,
},
["Resolutes Medaillon"] = {
320911,
},
["Tundraphiole"] = {
320912,
},
["Immerwarme Socken"] = {
320913,
},
["Stundenglas des Chronomanten"] = {
320914,
},
["Grausiger Eiszapfen"] = {
320915,
333393,
348007,
},
["Dreieiniger Schutz"] = {
320916,
333373,
},
["Flaschentesserakt"] = {
320917,
},
["Echos von Elisande"] = {
320919,
},
["Paradoxon des Zeitbrechers"] = {
320920,
356346,
},
["Runenstoffbandagen"] = {
320921,
},
["Gekritzel des verrückten Magiers"] = {
320922,
},
["Arkanpulsdetektor"] = {
320923,
},
["Faden des Raumwebers"] = {
320924,
},
["Dimensionsklinge"] = {
320925,
321706,
330766,
},
["Kunst des Blinzelmagiers"] = {
320926,
},
["Trüber Diamant"] = {
320927,
},
["Chaotisches Bildnis"] = {
320928,
322214,
},
["Finsterstimmensignet"] = {
320930,
},
["Antlitz des Vielfraßes"] = {
320931,
},
["Mal der geliehenen Macht"] = {
320932,
342824,
},
["Besudelungsschild"] = {
320933,
},
["Insigne des Dimensionsfürsten"] = {
320934,
},
["Herz von Endereth"] = {
320935,
322326,
322335,
},
["Seelenbuffet"] = {
320936,
322247,
322249,
},
["Detonationsfackel"] = {
320937,
},
["Infernospieße"] = {
320938,
},
["Zersetzende Phiole"] = {
320939,
322136,
},
["Auge von Endereth"] = {
320940,
},
["Seelenleerentasche"] = {
320941,
322157,
},
["Würgende Ketten"] = {
320942,
},
["Pakt der Robustheit"] = {
320943,
322360,
},
["Höllenfeuerpakt"] = {
320944,
},
["Pakt der höllischen Nähe"] = {
320945,
322421,
},
["Kuss der Tollkühnheit"] = {
320946,
},
["Verfluchte Asche"] = {
320947,
},
["Dürstende Kette"] = {
320948,
},
["Flüstern des Kerkermeisters"] = {
320949,
},
["Ungezieferopfer"] = {
320950,
},
["Klaue von Endereth"] = {
320951,
337038,
},
["Antlitz der Tödlichkeit"] = {
320952,
350958,
},
["Schattenhafte Kurzklinge"] = {
320953,
},
["Zovaals Entschlossenheit"] = {
320954,
},
["Kunst der blutigen Reise"] = {
320955,
322168,
},
["Körperlose Zunge"] = {
320956,
322454,
322455,
},
["Handel des Hexenmeisters"] = {
320957,
},
["Kettenleine"] = {
320968,
320969,
320970,
355583,
},
["[DNT] Ping Krexus to do RP"] = {
320971,
},
["Hoffnungsvolle Präsenz"] = {
320972,
320979,
},
["[DNT] Relocation"] = {
320977,
},
["[DNT] Ping Vashj and Draka to Leave Necropolis"] = {
320978,
},
["Durch Eroberung geschmiedet"] = {
320982,
321243,
321245,
321248,
341266,
341268,
347578,
354495,
354501,
354503,
354506,
354508,
354512,
354513,
354611,
354618,
354621,
354622,
354623,
354624,
354627,
372882,
372883,
372884,
372885,
372886,
372887,
372888,
},
["Vertexfarbe: Orange"] = {
320983,
},
["Summon Kee-La (DNT)"] = {
320984,
321015,
321016,
},
["[DNT] Hand of Courage"] = {
320987,
},
["[DNT] Summon Hand of Courage"] = {
320988,
},
["Fade to Black (DNT)"] = {
320990,
321004,
406497,
},
["Widerhallender Stoß"] = {
320991,
320999,
410784,
},
["[DNT] Found All"] = {
320992,
},
["Meditating (DNT)"] = {
320996,
},
["Summon Master Hight (DNT)"] = {
320997,
},
["Spiegelbild des majestätischen Nebeltänzers"] = {
320998,
331591,
},
["Unheiliges Bollwerk"] = {
321000,
},
["Sprungansturm 5 Meter vom Ziel weg"] = {
321002,
},
["Knowledge! (DNT)"] = {
321007,
},
["Geheiligte Nebel"] = {
321019,
321020,
334673,
334676,
},
["Zenturio heilen"] = {
321024,
321025,
322142,
348192,
356522,
},
["Dämonenstacheln"] = {
321028,
},
["Stille Tinte"] = {
321029,
},
["[DNT] Reclaim Anima Ping"] = {
321031,
},
["Annihilate [DNT]"] = {
321032,
},
["Widerwärtige Explosion"] = {
321039,
321041,
},
["Herz einsammeln"] = {
321042,
},
["Vitalschlitzen"] = {
321043,
},
["Blutrünstiges Kriegsbanner"] = {
321045,
321050,
321053,
},
["Letztes Gefecht abbrechen"] = {
321058,
},
["Angriffswellen abbrechen"] = {
321059,
},
["Hanging Hook Visual"] = {
321060,
},
["Abgeworfene Sünde"] = {
321063,
321070,
},
["Azshara darstellen"] = {
321064,
},
["Unerschütterliches Kriegsbanner"] = {
321065,
321066,
321071,
},
["AI Cast - Empowering"] = {
321074,
},
["Nachtfae"] = {
321077,
341779,
},
["Nekrolord"] = {
321078,
},
["Venthyr"] = {
321079,
341778,
},
["[DNT] Play Scene Placeholder"] = {
321082,
321083,
321084,
321093,
321097,
321098,
},
["Druid Ritual (DNT)"] = {
321089,
321091,
},
["Spiegelteleport: Sündensturz - Obere Ebene"] = {
321092,
},
["Spiegelteleport: Sündensturz - Untere Ebene"] = {
321094,
},
["Durchdringende Krallen"] = {
321099,
},
["Staubstoß beim Bewegen"] = {
321100,
},
["Staubstoßeffekt beim Bewegen"] = {
321101,
},
["Lebensblut entziehen"] = {
321105,
},
["Ausgeschaltet"] = {
321107,
330290,
},
["Erste Fähigkeit erhalten"] = {
321109,
321110,
},
["Essenzkreuzfeuer"] = {
321111,
321112,
321115,
},
["Conversation Area"] = {
321118,
},
["OLD DO NOT USE [DNT]"] = {
321121,
},
["7. Akt, beginnt!"] = {
321122,
322676,
},
["Senthii clear out Ping [DNT]"] = {
321128,
},
["G'huun töten"] = {
321129,
},
["Organe schleudern"] = {
321130,
321131,
},
["Ember Court - Scenario - Group Queue [DNT]"] = {
321137,
},
["Ember Court - Scenario - Teleport Out [DNT]"] = {
321138,
},
["Hemmender Hieb"] = {
321141,
},
["Kill Credit - Wig'nit Location"] = {
321142,
},
["6. Akt, beginnt!"] = {
321143,
321145,
},
["G'huun Fight ongoing [DNT]"] = {
321144,
},
["DNT - TEST PvP UPGRADE SPELL"] = {
321146,
},
["Summon Meredy + Cole (DNT)"] = {
321147,
321148,
321149,
},
["Sengendes Leuchten"] = {
321155,
321156,
},
["Kill Credit - Command Lattice"] = {
321157,
},
["Receive Ice Mote - (DNT)"] = {
321160,
},
["Lasergitter"] = {
321161,
323201,
},
["Kunst der Phantasmaheilung"] = {
321162,
},
["Freezing Trap Override (DNT)"] = {
321163,
},
["Wogendes Schmettern"] = {
321166,
},
["Enable Taxi 01"] = {
321169,
},
["Freezing Trap Ping (DNT)"] = {
321170,
},
["Summon Ralia + Stalker (DNT)"] = {
321174,
321175,
321176,
},
["Cancel Summon Aura (DNT)"] = {
321187,
},
["Tote Schlundratte"] = {
321189,
362524,
362554,
362555,
},
["[DNT] Dummy Reverse Missile"] = {
321190,
},
["[DNT] Event Placeholder"] = {
321191,
},
["Beschwörung aufrechterhalten: Reldorn"] = {
321193,
},
["Monstrosität - Tragen"] = {
321194,
},
["Schleimausstoß"] = {
321195,
321209,
321210,
},
["Permanentes Totstellen (Fliegen)"] = {
321196,
365932,
},
["Geliehener Mut"] = {
321198,
},
["Cancel G'huun Exclusion Aura [DNT]"] = {
321202,
},
["Update Happiness [DNT]"] = {
321205,
},
["[DNT] Curator Vehicle"] = {
321211,
322005,
},
["Illusion markieren"] = {
321212,
},
["[DNT] Name Override"] = {
321214,
},
["Dunkelheit erwecken"] = {
321215,
321216,
321229,
321231,
},
["Schnelle Ansteckung"] = {
321217,
321224,
321228,
344566,
},
["Dissolve Aura"] = {
321219,
},
["[DNT] Summon Pelagos"] = {
321221,
321222,
326276,
326531,
326905,
355095,
355096,
362013,
362015,
363664,
},
["Anima aus Tirna Vaal tragen"] = {
321223,
},
["Gerinnender Schlamm"] = {
321230,
321246,
321447,
323130,
333743,
333747,
},
["Hängende Haken"] = {
321232,
321903,
},
["Ausschwärmen"] = {
321233,
},
["Carry Barrel, Orange Goo, With Kneeling"] = {
321236,
},
["Carry Barrel, Orange Goo, Pour"] = {
321237,
},
["[DNT] Summon Dredger"] = {
321239,
321252,
},
["Carry Barrel, Empty, With Kneeling End"] = {
321241,
},
["Fade to White"] = {
321242,
},
["Letzte Ernte"] = {
321247,
321253,
321258,
327241,
327242,
327243,
333635,
333768,
333770,
},
["Animafeld"] = {
321256,
321336,
323791,
323792,
324388,
324392,
328135,
333153,
345535,
345536,
345589,
348473,
},
["M.U.T.T.E.R. darstellen"] = {
321261,
},
["Dornige Blüte"] = {
321263,
321300,
321301,
321302,
321303,
321304,
321305,
321306,
321307,
321308,
321515,
},
["Viskoses Öl beschwören"] = {
321265,
},
["Necro Dissolve Out"] = {
321266,
344898,
},
["Geronnene Ansteckung"] = {
321268,
328175,
333737,
340271,
340273,
},
["Seuchengefallene Opfer"] = {
321272,
},
["[DNT] Ping Flying Captive"] = {
321273,
},
["Schnelle Infektion"] = {
321275,
321976,
331966,
331967,
340225,
340227,
340355,
340356,
340357,
340358,
},
["Geronnene Galle"] = {
321279,
321521,
},
["Geronnener Ausstoß"] = {
321280,
321282,
322369,
},
["Verbessertes Schnellfeuer"] = {
321281,
},
["Geronnenes Schmettern"] = {
321285,
},
["Zielübungen"] = {
321287,
376456,
376457,
},
["Machtwort: Kuscheln"] = {
321289,
},
["Verbesserte Lauffeuerbombe"] = {
321290,
},
["Tod und Wahnsinn"] = {
321291,
321973,
322098,
390628,
},
["Bombenbola"] = {
321294,
321295,
321375,
330555,
},
["Augen des Wildtiers"] = {
321297,
},
["Chain Harvest"] = {
321310,
321311,
},
["Seltsamer Auswuchs"] = {
321313,
},
["Schwarz"] = {
321314,
},
["Rückmeldung: Baronin Vashj"] = {
321317,
321546,
},
["Schleiminjektion"] = {
321318,
321319,
321320,
329110,
333531,
333532,
333534,
335641,
341108,
341109,
341110,
358234,
358235,
358236,
},
["Pestilenzschmettern"] = {
321321,
},
["Discover: Honor 1 [DNT]"] = {
321322,
},
["[DNT] Play RTC"] = {
321323,
353985,
420674,
420688,
431832,
},
["Seltsamer Auswuchs - Strahl"] = {
321325,
},
["Select: Honor 1 [DNT]"] = {
321327,
},
["Unselect: Honor 1 [DNT]"] = {
321328,
},
["Leichenwurf"] = {
321331,
321863,
324443,
},
["Nach Sündensturz teleportieren"] = {
321332,
338221,
},
["Update Spawns (Choices) [DNT]"] = {
321333,
},
["Konstruktwucherung"] = {
321339,
423851,
},
["Scout-o-Matic Ping (DNT)"] = {
321340,
},
["Gor'groth Scene (DNT)"] = {
321342,
326626,
},
["Macht des Ernters"] = {
321345,
321347,
321348,
},
["Absorbierender Dunst"] = {
321349,
321723,
321724,
},
["Nachahmende Verkleidung"] = {
321350,
321359,
361096,
361102,
361103,
361104,
361105,
361106,
361107,
361108,
361111,
361112,
361113,
361114,
361115,
361116,
361117,
365624,
365634,
365662,
},
["I am the Prince of Parties [DNT]"] = {
321351,
},
["Clear: Party Leader Aura [DNT]"] = {
321353,
},
["Make Me: Party Leader [DNT]"] = {
321354,
},
["Animazelle"] = {
321357,
348100,
354267,
355590,
355678,
355680,
355681,
356051,
356052,
356053,
357921,
359510,
359511,
359512,
},
["Magie fokussieren"] = {
321358,
321363,
334180,
},
["Todeskugeln"] = {
321360,
},
["Nekrotische Kugel"] = {
321362,
321372,
321373,
321399,
},
["Blutrote Salve"] = {
321364,
321365,
321366,
},
["Anima wiederaufladen"] = {
321367,
324046,
327280,
327416,
},
["Eisgebundene Aegis"] = {
321368,
321370,
321754,
321755,
},
["Quest begonnen"] = {
321376,
},
["Gebetskreis"] = {
321377,
321379,
},
["Hängenden Haken beschwören"] = {
321400,
},
["Gefräßiger Ausbruch"] = {
321401,
1236586,
1236638,
1239791,
1239794,
1243310,
},
["Vollfressen"] = {
321402,
334653,
457359,
457388,
1217381,
1217383,
1220890,
1220891,
1307098,
1307144,
},
["Unheilige Wiedergeburt"] = {
321403,
},
["Virulente Explosion"] = {
321406,
329200,
329855,
329952,
},
["[DNT] Conversation 01"] = {
321407,
321408,
},
["[DNT] Force Conversation"] = {
321409,
},
["Erntehaken"] = {
321410,
330485,
330490,
330492,
330493,
330497,
330518,
},
["[DNT]Abom Visual"] = {
321412,
},
["Permanentes Totstellen (betäubt, nicht aufspürbar, immun, Bastionsanima)"] = {
321414,
},
["Verbessertes Freizaubern"] = {
321420,
},
["Player Choice Window: Guests of Honor [DNT]"] = {
321421,
},
["Send Invitation: Honor 1 [DNT]"] = {
321424,
},
["Perfekte Ingenieurskunst"] = {
321427,
},
["Intuition des verrückten Magiers"] = {
321433,
},
["Larvi - Start"] = {
321434,
},
["More Wings: Area Trigger Dummy"] = {
321437,
},
["Animanova"] = {
321438,
346251,
},
["[DNT] Collect Lucent Heart"] = {
321440,
},
["Blutroter Schutz"] = {
321441,
},
["Temels Festplanungsbuch"] = {
321443,
},
["Intelligenz des verrückten Magiers"] = {
321445,
},
["9.0 Bastion - Steward Workshop - More Wings Dummy Aura"] = {
321449,
},
["Player Choice Window: Guests [DNT]"] = {
321451,
343884,
},
["Player Choice Window: Amenities [DNT]"] = {
321452,
},
["Player Choice Window: Decorations [DNT]"] = {
321454,
},
["Player Choice Window: Entertainment [DNT]"] = {
321455,
},
["Player Choice Window: Refreshments [DNT]"] = {
321456,
},
["Player Choice Window: Security [DNT]"] = {
321457,
},
["Defekte Ingenieurskunst"] = {
321459,
},
["Send Invitation: Honor 2 [DNT]"] = {
321462,
},
["Send Invitation: Honor 3 [DNT]"] = {
321463,
},
["Send Invitation: Honor 4 [DNT]"] = {
321464,
},
["Send Invitation: Honor 5 [DNT]"] = {
321465,
},
["Send Invitation: Honor 6 [DNT]"] = {
321466,
},
["Bindende Fesseln"] = {
321468,
321469,
},
["Dimensionswechslerpanne"] = {
321470,
},
["Ratespiel"] = {
321471,
336499,
},
["[DNT] Dummy Ping Kleia"] = {
321472,
},
["[TEMP] Teleport to Maldraxxus"] = {
321475,
334190,
},
["Pelagos ist in der Nähe"] = {
321477,
},
["Pelagos beschwören"] = {
321478,
321782,
363242,
363243,
363678,
363679,
363680,
},
["Discover: Honor 2 [DNT]"] = {
321479,
},
["Discover: Honor 3 [DNT]"] = {
321480,
},
["Discover: Honor 4 [DNT]"] = {
321481,
},
["Discover: Honor 5 [DNT]"] = {
321482,
},
["Discover: Honor 6 [DNT]"] = {
321483,
},
["Rückmeldung: Lady Mondbeere"] = {
321484,
321551,
},
["Rückmeldung: Die Gräfin"] = {
321485,
321584,
},
["Rückmeldung: Mikanikos"] = {
321486,
321555,
},
["Rückmeldung: Ehrengast 5"] = {
321487,
},
["Rückmeldung: Ehrengast 6"] = {
321488,
},
["Select: Honor 2 [DNT]"] = {
321490,
},
["Select: Honor 3 [DNT]"] = {
321491,
},
["Select: Honor 4 [DNT]"] = {
321492,
},
["Select: Honor 5 [DNT]"] = {
321494,
},
["Select: Honor 6 [DNT]"] = {
321495,
},
["Unselect: Honor 2 [DNT]"] = {
321496,
},
["Unselect: Honor 3 [DNT]"] = {
321497,
},
["Unselect: Honor 4 [DNT]"] = {
321498,
},
["Unselect: Honor 5 [DNT]"] = {
321499,
},
["Unselect: Honor 6 [DNT]"] = {
321500,
},
["Pelagos' Rucksack"] = {
321501,
},
["Phantasma"] = {
321504,
321506,
321517,
332153,
332155,
},
["Hängender Haken, Verzögerung"] = {
321509,
},
["Kräftigende Kräuter"] = {
321510,
},
["Interdimensionale Waren"] = {
321512,
},
["Larvenbombe"] = {
321514,
335865,
335866,
335867,
335869,
335877,
336417,
344005,
},
["Flammenpeitschensamen"] = {
321516,
322177,
322202,
},
["Osseinbeschwörung"] = {
321520,
333618,
337986,
},
["Brennende Ansteckung"] = {
321522,
322099,
322100,
},
["Spektralfesseln"] = {
321525,
},
["Adept des Manas"] = {
321526,
},
["Blutvergießen"] = {
321530,
321538,
1272099,
},
["Burning Escape (DNT)"] = {
321537,
322355,
},
["Discover: VIP 1 [DNT]"] = {
321545,
},
["Select: VIP 1 [DNT]"] = {
321548,
},
["Unselect: VIP 1 [DNT]"] = {
321549,
},
["Discover: VIP 2 [DNT]"] = {
321550,
},
["Select: VIP 2 [DNT]"] = {
321552,
},
["Unselect: VIP 2 [DNT]"] = {
321553,
},
["Discover: VIP 3 [DNT]"] = {
321554,
},
["Select: VIP 3 [DNT]"] = {
321556,
},
["Unselect: VIP 3 [DNT]"] = {
321557,
},
["Kou und Koa"] = {
321559,
},
["Slime Pool Cosmetic"] = {
321560,
333915,
},
["Energieaufladung Rot"] = {
321561,
},
["Energieaufladung Blau"] = {
321562,
},
["Triefender Ausbruch"] = {
321563,
333808,
334528,
},
["Zornschwinge beschwören"] = {
321566,
321567,
},
["Zornschwinge"] = {
321568,
322841,
324919,
},
["Zornschwinge beschwören, zurücksetzen"] = {
321569,
},
["Heirmirs Speerstoß"] = {
321571,
},
["Ping - Draka"] = {
321573,
},
["Gateway Visual"] = {
321574,
},
["Unsterbliche Diener"] = {
321575,
},
["Unsterbliche Aura"] = {
321576,
328575,
328686,
},
["Hängender Haken"] = {
321577,
},
["Tricksersicht"] = {
321578,
},
["Feenblitz"] = {
321579,
337406,
},
["Zeitwebernadel"] = {
321580,
330743,
330745,
},
["Urteil der Königin erwarten"] = {
321581,
321582,
321587,
},
["Discover: VIP 4 [DNT]"] = {
321583,
},
["Discover: VIP 5 [DNT]"] = {
321585,
},
["Rückmeldung: Alexandros Mograine"] = {
321586,
},
["Discover: VIP 6 [DNT]"] = {
321588,
},
["Rückmeldung: Jagdhauptmann Korayn"] = {
321589,
},
["Discover: VIP 7 [DNT]"] = {
321590,
},
["Rückmeldung: Polemarch Adrestes"] = {
321591,
},
["Discover: VIP 8 [DNT]"] = {
321592,
},
["Rückmeldung: Rendel und Knüppelfratze"] = {
321593,
},
["Discover: VIP 9 [DNT]"] = {
321596,
},
["Rückmeldung: Choofa"] = {
321597,
},
["Discover: VIP 10 [DNT]"] = {
321598,
},
["Rückmeldung: Grufthüter Kassir"] = {
321599,
},
["Discover: VIP 11 [DNT]"] = {
321600,
},
["Rückmeldung: Dromanin Aliothe"] = {
321601,
},
["Discover: VIP 12 [DNT]"] = {
321602,
},
["Rückmeldung: Großmeister Vole"] = {
321603,
},
["Discover: VIP 13 [DNT]"] = {
321604,
},
["Rückmeldung: Kleia und Pelagos"] = {
321605,
},
["Discover: VIP 14 [DNT]"] = {
321606,
},
["Rückmeldung: Seuchenerfinder Marileth"] = {
321607,
},
["Discover: VIP 15 [DNT]"] = {
321608,
},
["Rückmeldung: Sika"] = {
321609,
},
["Discover: Decoration 1 [DNT]"] = {
321610,
},
["Vertrag: Traditionelle Dekorationen"] = {
321611,
},
["Discover: Decoration 2 [DNT]"] = {
321612,
},
["Vertrag: Mysteriöse Spiegel"] = {
321613,
},
["Discover: Decoration 3 [DNT]"] = {
321614,
},
["Vertrag: Erinnerungen an die Sterblichkeit"] = {
321615,
},
["Discover: Decoration 4 [DNT]"] = {
321616,
},
["Vertrag: Dekoration 4"] = {
321617,
},
["Discover: Entertainment 1 [DNT]"] = {
321618,
},
["Vertrag: Rituale der Buße"] = {
321619,
},
["Discover: Entertainment 2 [DNT]"] = {
321620,
},
["Vertrag: Blick in die Wildnis"] = {
321621,
},
["Discover: Entertainment 3 [DNT]"] = {
321622,
},
["[DNT] First Letter"] = {
321623,
},
["[DNT] Second Letter"] = {
321624,
},
["[DNT] Third Letter"] = {
321625,
},
["[DNT] Fourth Letter"] = {
321626,
},
["Außerhalb des Panzers (P1)"] = {
321631,
321632,
},
["Fessel des schwarzen Lochs"] = {
321636,
},
["Vertrag: Der Verschüttete Kelch"] = {
321637,
},
["Discover: Entertainment 4 [DNT]"] = {
321638,
},
["Vertrag: Unterhaltung 4"] = {
321639,
},
["Discover: Refreshment 1 [DNT]"] = {
321640,
},
["Vertrag: Tubbins' Teekränzchen"] = {
321641,
},
["Discover: Refreshment 2 [DNT]"] = {
321642,
},
["Vertrag: Deliziöse Desserts"] = {
321643,
},
["Discover: Refreshment 3 [DNT]"] = {
321644,
},
["Vertrag: Pilz Surprise"] = {
321645,
},
["Discover: Refreshment 4 [DNT]"] = {
321646,
},
["Vertrag: Erfrischung 4"] = {
321647,
},
["Discover: Security 1 [DNT]"] = {
321648,
},
["Vertrag: Freiwillige Venthyr"] = {
321649,
},
["Discover: Security 2 [DNT]"] = {
321650,
},
["Vertrag: Steingeborene Reservisten"] = {
321651,
},
["Knochenstacheln"] = {
321652,
321757,
331237,
331240,
331242,
331243,
341815,
341816,
1292614,
1305702,
1305706,
1305766,
1305770,
},
["Weißer Pfeil"] = {
321653,
},
["Discover: Security 3 [DNT]"] = {
321655,
},
["Vertrag: Maldraxxische Armee"] = {
321656,
},
["Discover: Security 4 [DNT]"] = {
321657,
},
["Vertrag: Sicherheit 4"] = {
321658,
},
["Stachelkletten"] = {
321659,
321660,
321931,
333526,
},
["Scenario Start [DNT]"] = {
321663,
},
["Bestrafender Ausbruch"] = {
321669,
},
["Teleport nach Stratholme"] = {
321674,
},
["Pakt festlegen: Maldraxxus"] = {
321679,
335949,
},
["Lachenwähler"] = {
321680,
},
["Pakt von Maldraxxus"] = {
321681,
},
["Fleischformung"] = {
321687,
324631,
324867,
331180,
346969,
350228,
350229,
},
["Ritual Scene - Main Beam (DNT)"] = {
321690,
},
["Ritual Scene - Harpy Beam (DNT)"] = {
321691,
},
["Ritual Scene - Hrun Beam (DNT)"] = {
321692,
},
["Ritual Scene - Ogre Citadel (DNT)"] = {
321693,
},
["[DNT] Anima Channel"] = {
321694,
},
["Schleimabflug"] = {
321698,
321784,
329178,
},
["Stärke der Vielen"] = {
321700,
345749,
},
["Verbesserte eisige Adern"] = {
321702,
},
["Reinigendes Speien"] = {
321703,
321705,
339389,
339390,
},
["Verbesserte lodernde Barriere"] = {
321708,
},
["Left Hand Is Full [DNT]"] = {
321716,
},
["[DNT] Spawn Manifestation"] = {
321718,
},
["[DNT] Summon Manifestaton Small"] = {
321721,
},
["[DNT] Summon Steward"] = {
321722,
328688,
328689,
328690,
328691,
328692,
328693,
335943,
},
["Wachsende Bedrohung"] = {
321725,
},
["[DNT] Ping Steward: Enter Combat"] = {
321726,
321731,
},
["[DNT] Leave Combat"] = {
321727,
321728,
321732,
1242120,
1242121,
},
["Tödliches Anspringen"] = {
321729,
321734,
321744,
1233459,
1270557,
1270560,
},
["[DNT] Summon Pride Boss"] = {
321735,
321736,
},
["Right Hand Is Full [DNT]"] = {
321737,
},
["[DNT] Summon Manifestation"] = {
321741,
},
["Verbesserte prismatische Barriere"] = {
321745,
},
["Nachhallende Anima"] = {
321746,
321801,
},
["Play RTC: Maw Ambush"] = {
321750,
321751,
},
["Verfolgung des Bringers"] = {
321759,
329779,
},
["[DNT] Warm Up Lich Assault Scenario"] = {
321760,
},
["Gejagt abbrechen"] = {
321761,
},
["Kleia beschwören"] = {
321762,
353770,
353772,
363229,
363230,
},
["Borkenrüstung"] = {
321764,
},
["Die Runenklinge erheben"] = {
321765,
321767,
321800,
335925,
},
["Reverse Cast Ride Hanging Hook - Vehicle Seat 1"] = {
321766,
},
["Holding Chalice[DNT]"] = {
321773,
},
["Wirbelnde Anima"] = {
321776,
321777,
},
["Nebliges Verschwinden"] = {
321779,
},
["Totenbelebung"] = {
321780,
323954,
323957,
324022,
324024,
324026,
324027,
},
["Lebendige Schatten"] = {
321785,
321789,
},
["Drohende Katastrophe"] = {
321792,
322167,
322170,
337055,
},
["Kill Credit - Stand"] = {
321794,
},
["Reverse Cast: Shadow Infusion [DNT]"] = {
321795,
},
["Permanentes Totstellen (betäubt, nicht aufspürbar, immun, Bastionsanima, WASit01/Betäubung)"] = {
321796,
},
["[DNT] Spawn: Endlurker"] = {
321797,
},
["Mal des Totenbeschwörers"] = {
321802,
},
["Ping - Sword Raisers"] = {
321803,
},
["Schwert erheben"] = {
321804,
},
["Fass tragen (Totenbeschwörer)"] = {
321805,
},
["Necrotic Storm (Cosmetic 01)"] = {
321806,
},
["Knochenfleddern"] = {
321807,
},
["Adjust World State: Cleanliness (JDA)"] = {
321808,
},
["Adjust World State: Danger (JDA)"] = {
321809,
},
["Adjust World State: Decadence (JDA)"] = {
321810,
},
["Adjust World State: Excitement (JDA)"] = {
321811,
},
["Adjust World State: Formality (JDA)"] = {
321812,
},
["[DNT] Ping - Walk In"] = {
321817,
},
["Widerwärtige Eingeweide"] = {
321821,
335164,
},
["Explosive Eingeweide"] = {
321822,
},
["Animapflock"] = {
321827,
326980,
},
["Klatschspiel"] = {
321828,
321830,
},
["Völkerball"] = {
321832,
321833,
321834,
321836,
336752,
336755,
336759,
336762,
336813,
386662,
},
["Hoppla"] = {
321837,
},
["Update Spawns (Upgrade) [DNT]"] = {
321838,
},
["Flugpunkt lehren"] = {
321839,
344609,
344610,
344611,
344612,
},
["Ping Self: Start Work (+Attribute) [DNT]"] = {
321840,
},
["Ping Self: Stop Work [DNT]"] = {
321841,
},
["Trainingsspeer"] = {
321842,
},
["[DNT] Training Sequence"] = {
321848,
},
["[DNT] Expecting Strike"] = {
321849,
},
["[DNT] Block Cover"] = {
321850,
},
["[DNT] Attack Cover"] = {
321851,
},
["[DNT] Expecting Sweep"] = {
321852,
},
["[DNT] Parry Cover"] = {
321853,
355860,
},
["[DNT] Kill Credit: Hit"] = {
321854,
355848,
},
["[DNT] Cancel Auras"] = {
321855,
355345,
361970,
365429,
390385,
414175,
427227,
428437,
428925,
429155,
430650,
443420,
457933,
1217799,
1220420,
1265753,
1288892,
1318397,
1318448,
1318453,
1318565,
1318578,
1326880,
},
["[DNT] Kill Credit: Streak"] = {
321858,
355844,
},
["[DNT] Small Empowered Area"] = {
321860,
355674,
},
["Client Scene Fae Audience [DNT]"] = {
321867,
},
["Mikanikos beschwören"] = {
321870,
},
["Fangspiel"] = {
321873,
321886,
326180,
326183,
326194,
341709,
},
["[DNT] Abandon \"Through Glass\" Cleanup"] = {
321876,
},
["[DNT] Ornate Chair"] = {
321880,
321882,
},
["Dragon's Flight - Feather Fall (DNT)"] = {
321883,
},
["Dunkles Exil"] = {
321887,
321889,
321892,
321894,
321895,
321898,
323198,
323199,
327531,
432525,
},
["Schinderschwinge beschwören"] = {
321888,
},
["Fangspielfixierung"] = {
321891,
326223,
},
["QA Debug - SpellGetStartCooldownCategory success debugger"] = {
321896,
},
["Update All Spawns [DNT]"] = {
321897,
},
["Trank der verhüllenden Essenz"] = {
321899,
},
["Obere Plattform"] = {
321900,
},
["Untere Plattform"] = {
321901,
},
["AbomSmall Hanging Hook Delay"] = {
321902,
},
["Necrotic Storm (Cosmetic 02)"] = {
321904,
},
["Brennende Hülle"] = {
321905,
321909,
},
["Sitz des Ersten"] = {
321906,
},
["Animaverdampfen"] = {
321907,
},
["Nekrotisches Feld"] = {
321912,
330104,
},
["Monstrosität reiten"] = {
321913,
},
["[DNT] Conditional Quest Glow"] = {
321918,
1218329,
1219524,
},
["Play Socialize Anims [DNT]"] = {
321919,
},
["Play Flatter Anims [DNT]"] = {
321921,
},
["Klassenbonus"] = {
321924,
},
["Give Credit for My Work [DNT]"] = {
321932,
},
["Betörten Gegner freigeben"] = {
321934,
},
["Ausdörrender Dreck"] = {
321935,
322410,
337002,
},
["Himmlische Munition"] = {
321936,
323313,
323319,
323372,
323375,
324427,
324444,
345539,
345540,
345542,
345543,
},
["Phantomfeuer"] = {
321937,
},
["Passagier schleudern"] = {
321939,
},
["Weibliche Steingeborenenstatue"] = {
321940,
340483,
},
["Ortsgebundene explosive Vorrichtung"] = {
321948,
342961,
342962,
},
["Liebkosung des Lichts"] = {
321950,
322103,
},
["Bat Wings"] = {
321957,
},
["Göttliches Erwachen"] = {
321958,
},
["Duel Me [DNT]"] = {
321960,
},
["Balliste laden"] = {
321962,
1214359,
1254325,
},
["Duel Me (Target) [DNT]"] = {
321963,
},
["Gebrochener Geist"] = {
321966,
1272143,
},
["Befremdlicher Pollen"] = {
321968,
323137,
343128,
357499,
358219,
},
["Duel Attacks [DNT]"] = {
321969,
},
["Ballistenmunition"] = {
321970,
},
["Holding Fae Chalice [DNT]"] = {
321972,
},
["Virusklumpen"] = {
321975,
321999,
},
["Anima kanalisieren"] = {
321980,
342262,
},
["[DNT] Back Up - Start Assault Scenario"] = {
321982,
},
["[DNT] Mograine: Barrier"] = {
321984,
},
["Blendrauch"] = {
321985,
321986,
321987,
},
["Mit Kristallen gefüllte Vase tragen und knien"] = {
321988,
},
["Clean Up (DNT)"] = {
321989,
343753,
},
["Kerze tragen"] = {
321990,
333472,
344880,
},
["[DNT] Channel Anima (Shield)"] = {
321991,
},
["Hypothermische Präsenz"] = {
321995,
},
["Magic Show [DNT]"] = {
321996,
},
["Magic Show: Visuals [DNT]"] = {
321998,
},
["Auferstandene Schatten"] = {
322000,
322002,
322004,
322014,
322063,
329080,
},
["Verkleidung: Schlundratte"] = {
322006,
},
["[DNT] Crystal Amplify Tracking Aura"] = {
322007,
},
["[DNT] Remove a Stack of Crystal Amplifier Tracking Aura"] = {
322008,
},
["[DNT] Crystal Amplifier Ping"] = {
322009,
},
["[DNT] Generic - Flying Kyrian Channel Omni With Area"] = {
322011,
},
["[DNT] Kill Summoners"] = {
322012,
},
["Flüchtige Raserei"] = {
322013,
},
["Ermächtigter Exorzismus"] = {
322015,
},
["[DNT] Kel'Thuzad Summon Bone Guard"] = {
322016,
},
["[DNT] Bat Vehicle"] = {
322017,
},
["Cancel Storm (DNT)"] = {
322018,
},
["Blue Slime Pool Cosmetic Visual"] = {
322019,
},
["Red Slime Pool Cosmetic Visual"] = {
322020,
},
["Tubbins' Tee"] = {
322021,
},
["Erlass des Champions"] = {
322023,
322054,
},
["Schemenhundzahn"] = {
322024,
},
["Schneide des Hasses"] = {
322025,
},
["Bewehrtes Bollwerk"] = {
322026,
},
["Zovaals Kriegsbanner"] = {
322027,
},
["Propellerblatt"] = {
322028,
},
["Langschwertfächer"] = {
322029,
},
["Hurrikanherz"] = {
322030,
329122,
},
["Befleckte Sohlen"] = {
322031,
322081,
},
["Schwelender Schwung"] = {
322032,
329316,
},
["Ausgetrockneter Grashüpfer"] = {
322033,
},
["Stein der unbeweglichen Zitadelle"] = {
322034,
},
["Gierige Gewalt"] = {
322035,
329165,
},
["Blutbefleckter Schleifstein"] = {
322036,
},
["Prahlerei des Siegers"] = {
322037,
},
["Saftiges Carpaccio"] = {
322038,
},
["Verkratztes Messer"] = {
322039,
322084,
},
["Kelch des Langschreiters"] = {
322040,
},
["Flechte des Sprinters"] = {
322041,
},
["Windgepeitschtes Visier"] = {
322042,
},
["Kräftige Stimmbänder"] = {
322043,
322091,
},
["Niederwalzendes Kriegshorn"] = {
322044,
},
["Bedrohliches Starren"] = {
322045,
},
["Wutpartikel"] = {
322046,
},
["Messingschlagring des Kämpfers"] = {
322047,
},
["Signet des endlosen Furors"] = {
322048,
},
["Amulett des Furors"] = {
322049,
},
["Mal des Masochismus"] = {
322050,
},
["Entschlossenheit des Kriegsherren"] = {
322051,
},
["Einschüchterer des Klingenfürsten"] = {
322052,
},
["Sehnenschnitter"] = {
322053,
},
["Tubbins' Teekanne"] = {
322057,
},
["Tee anbieten"] = {
322061,
322733,
336677,
336680,
336688,
},
["Living Shadows (Permanent) [DNT]"] = {
322066,
},
["No Free Hands [DNT]"] = {
322067,
},
["Placeholder Scene"] = {
322068,
333164,
377239,
},
["[DNT] Countess to Crypt Teleport"] = {
322083,
},
["Auren zurücksetzen"] = {
322085,
},
["Machtleistenfarbe"] = {
322086,
383684,
406308,
442460,
442461,
442462,
442463,
},
["Kälte des Jenseits"] = {
322087,
322088,
},
["[DNT] Pelagos Vehicle"] = {
322089,
329048,
345562,
},
["[DNT] Grubby Vehicle"] = {
322090,
},
["Thales beschwören"] = {
322094,
},
["Thales helfen"] = {
322095,
},
["N'Zoth darstellen"] = {
322096,
},
["Verbesserte Berührung des Todes"] = {
322113,
},
["Versprechen des Lichts"] = {
322115,
},
["Yu'lon die Jadeschlange beschwören"] = {
322118,
331644,
358521,
},
["Seelennetz halten"] = {
322123,
},
["Nachricht zustellen"] = {
322124,
},
["Gestohlene Nachricht"] = {
322125,
},
["[DNT] Flight Test"] = {
322126,
},
["Anima weben"] = {
322130,
322132,
},
["Animawahn"] = {
322135,
},
["Zermalmende Zangen"] = {
322139,
},
["Besorgniserregender Zusammenstoß"] = {
322141,
},
["Wurfspeer schleudern"] = {
322143,
342500,
},
["Animaklinge"] = {
322146,
},
["Gormlingverdauer"] = {
322148,
322322,
},
["Kill Credit: Stolen Missives delivered"] = {
322152,
},
["Gegenstände löschen"] = {
322153,
323770,
},
["Katharstiftschock"] = {
322154,
},
["Animapfade"] = {
322155,
322182,
322183,
322187,
322242,
322243,
322244,
322246,
322248,
322258,
322260,
322261,
322263,
322267,
322268,
322269,
322270,
322275,
322276,
322286,
322287,
322288,
322289,
322293,
322294,
322297,
322298,
322303,
322305,
322307,
322308,
322309,
322316,
322317,
322318,
322319,
322327,
322328,
322329,
322330,
322333,
322336,
322338,
322339,
322341,
},
["Wachsendes Misstrauen"] = {
322169,
322207,
322212,
342480,
342481,
},
["Select: VIP 4 [DNT]"] = {
322180,
},
["Unselect: VIP 4 [DNT]"] = {
322181,
},
["Unselect: VIP 5 [DNT]"] = {
322184,
},
["Select: VIP 5 [DNT]"] = {
322185,
},
["Unselect: VIP 6 [DNT]"] = {
322186,
},
["Select: VIP 6 [DNT]"] = {
322188,
},
["Unselect: VIP 7 [DNT]"] = {
322189,
},
["Select: VIP 7 [DNT]"] = {
322190,
},
["Unselect: VIP 8 [DNT]"] = {
322191,
},
["Select: VIP 8 [DNT]"] = {
322192,
},
["Geladener Wurfspeer"] = {
322193,
325359,
327135,
337484,
338352,
342969,
342970,
},
["Unselect: VIP 9 [DNT]"] = {
322194,
},
["Select: VIP 9 [DNT]"] = {
322195,
},
["Unselect: VIP 10 [DNT]"] = {
322196,
},
["Select: VIP 10 [DNT]"] = {
322197,
},
["Select: VIP 11 [DNT]"] = {
322198,
},
["Unselect: VIP 11 [DNT]"] = {
322199,
},
["Select: VIP 12 [DNT]"] = {
322200,
},
["Unselect: VIP 12 [DNT]"] = {
322201,
},
["Select: VIP 13 [DNT]"] = {
322203,
},
["Unselect: VIP 13 [DNT]"] = {
322204,
},
["Select: VIP 14 [DNT]"] = {
322205,
},
["Unselect: VIP 14 [DNT]"] = {
322206,
},
["Select: VIP 15 [DNT]"] = {
322208,
},
["Unselect: VIP 15 [DNT]"] = {
322209,
},
["Speer des Mutes"] = {
322215,
327501,
327504,
327527,
},
["9.0 Maldraxxusrüstung tragen"] = {
322217,
333395,
},
["Rüstung werfen"] = {
322221,
322235,
},
["Auf dem Boden sitzend/stehend kanalisieren"] = {
322222,
},
["Animakompass"] = {
322225,
},
["Leere Schubkarre schieben"] = {
322226,
},
["[REUSE ME] [MTMM]"] = {
322228,
},
["In Führung!"] = {
322229,
},
["Dictate to Floating Scroll [DNT]"] = {
322230,
},
["Infektiöser Regen"] = {
322232,
331399,
},
["Carry Bundle of Letters [DNT]"] = {
322234,
326993,
},
["Schleimberührung"] = {
322236,
322239,
322240,
322311,
322313,
331460,
},
["Vom Provostenduo verfolgt"] = {
322238,
330563,
},
["Zielanvisierung der Kugel des Misstrauens"] = {
322250,
},
["Rennstart"] = {
322251,
369893,
370014,
370326,
370329,
370419,
370426,
372239,
373495,
373571,
373578,
373851,
373857,
374088,
374091,
374143,
374144,
374182,
374183,
374244,
374246,
374412,
374414,
374592,
374593,
374825,
375236,
375261,
375262,
375356,
375358,
375477,
375479,
375810,
376062,
376195,
376366,
376805,
376817,
377025,
377026,
377692,
377745,
378415,
378430,
378753,
378775,
379036,
379397,
381978,
382000,
382632,
382652,
382717,
382755,
383473,
383474,
383596,
383597,
386211,
386331,
387548,
387563,
392228,
395088,
396688,
396710,
396712,
396714,
396934,
396943,
396960,
396977,
396984,
396997,
397050,
397129,
397131,
397141,
397143,
397147,
397151,
397155,
397157,
397175,
397179,
397182,
397187,
397189,
398027,
398034,
398049,
398054,
398100,
398107,
398113,
398116,
398120,
398123,
398141,
398213,
398228,
398264,
398309,
398326,
398408,
398428,
403192,
403205,
403502,
403533,
403679,
403729,
403746,
403784,
403795,
403830,
403884,
403898,
403934,
403992,
404002,
404558,
404640,
404644,
406234,
406257,
406294,
406297,
406398,
406400,
406401,
406420,
406421,
406422,
406438,
406439,
406440,
406506,
406507,
406508,
406696,
406697,
406698,
406766,
406767,
406768,
406799,
406800,
406801,
406923,
406924,
406925,
406943,
406944,
406945,
407214,
407215,
407216,
407529,
407530,
407531,
407593,
407594,
407595,
407619,
407620,
407621,
407717,
407718,
407719,
407756,
407757,
407758,
409713,
409738,
409758,
409759,
409760,
409761,
409762,
409763,
409766,
409768,
409774,
409775,
409778,
409780,
409782,
409783,
409786,
409787,
409791,
409792,
409793,
409794,
409796,
409797,
409799,
409800,
409801,
409802,
409803,
409804,
409807,
409808,
409811,
409812,
409814,
409815,
409817,
409818,
409820,
409821,
409855,
409857,
409859,
409860,
409861,
409862,
409863,
409864,
409865,
409866,
409867,
409868,
410748,
410749,
410750,
410751,
410752,
410753,
410754,
410755,
410756,
410757,
410758,
410759,
410853,
410854,
410855,
410856,
410857,
410858,
410859,
410860,
410861,
410862,
410863,
410864,
411311,
411312,
411314,
411315,
411316,
411317,
411318,
411319,
411320,
411322,
411323,
411325,
411326,
411327,
411329,
411330,
411331,
411332,
411333,
411334,
411335,
411336,
411337,
411338,
411339,
411340,
411341,
411342,
411343,
411345,
411346,
411347,
413655,
413690,
413695,
413778,
413779,
413780,
413851,
413852,
413854,
413940,
413941,
413942,
413966,
413967,
413968,
414016,
414017,
414018,
414349,
414350,
414351,
414368,
414372,
414374,
414616,
414617,
414618,
414740,
414741,
414742,
414751,
414755,
414756,
414773,
414774,
414775,
414829,
414830,
414831,
414891,
414892,
414893,
415587,
417042,
417043,
417044,
417226,
417230,
417231,
417604,
417605,
417606,
417758,
417760,
417761,
417869,
417870,
417871,
417948,
417949,
417950,
418026,
418027,
418028,
418142,
418143,
418144,
418287,
418288,
418289,
418461,
418465,
418466,
419432,
419433,
419434,
419679,
419680,
419681,
420157,
420158,
420159,
420742,
420917,
420965,
420975,
420988,
421060,
421437,
421438,
421439,
421451,
421452,
422015,
422017,
422018,
422020,
422021,
422174,
422175,
422176,
422178,
422179,
422400,
422401,
422402,
422403,
422404,
423378,
423380,
423381,
423382,
423383,
423562,
423568,
423577,
423579,
423580,
425090,
425091,
425092,
425333,
425334,
425335,
425449,
425450,
425452,
425597,
425598,
425601,
425740,
425741,
425742,
426038,
426039,
426040,
426109,
426110,
426111,
426347,
426348,
426349,
426583,
426584,
426585,
427231,
427234,
427235,
431833,
431834,
431835,
431898,
431899,
431900,
439233,
439234,
439235,
439236,
439238,
439239,
439241,
439243,
439244,
439245,
439246,
439247,
439248,
439249,
439250,
439251,
439252,
439254,
439257,
439258,
439260,
439261,
439262,
439263,
439265,
439266,
439267,
439268,
439269,
439270,
439271,
439272,
439273,
439274,
439275,
439276,
439277,
439278,
439281,
439282,
439283,
439284,
439286,
439287,
439288,
439289,
439290,
439291,
439292,
439293,
439294,
439295,
439296,
439298,
439300,
439301,
439302,
439303,
439304,
439305,
439307,
439308,
439309,
439310,
439311,
439313,
439316,
439317,
439318,
439319,
439320,
439321,
466395,
466619,
466624,
466626,
466629,
466631,
466632,
466634,
468954,
471625,
471626,
471627,
471628,
471629,
471630,
471631,
471632,
473850,
473851,
473852,
1227229,
1284967,
1284968,
1284969,
1284970,
1284971,
1284972,
1310769,
1310770,
},
["Tödliche Fixierung"] = {
322253,
405166,
},
["Faseriger Auswuchs"] = {
322254,
322272,
322290,
331531,
},
["Tödliche Eruption"] = {
322256,
},
["Strahl des faserigen Auswuchses"] = {
322257,
},
["Konstrukt steuern"] = {
322259,
322273,
322440,
},
["Verzweifeltes Kratzen"] = {
322271,
},
["Im Rennen!"] = {
322291,
},
["Baumherz halten"] = {
322295,
332408,
344488,
},
["Besonders ausgeruht"] = {
322296,
},
["Cosmetic - Kyrian Gurney"] = {
322300,
},
["Trank des Animaopfers"] = {
322301,
322302,
},
["Renathal und die Kuratorin"] = {
322310,
},
["Schwarz angemalt"] = {
322314,
},
["Ping Summons 01"] = {
322315,
},
["Leichenverfolger"] = {
322320,
333871,
},
["Randomize Guests [DNT]"] = {
322321,
},
["Ping Summons 02"] = {
322323,
},
["Animaopfer"] = {
322324,
},
["Animablüte platzieren"] = {
322325,
},
["Cosmetic - Anima Bloom"] = {
322342,
},
["Anima freisetzen"] = {
322343,
328858,
},
["[DNT] Ping Herculon"] = {
322344,
},
["[DNT] Area Kill Credit"] = {
322345,
325645,
1330704,
},
["Schubkarrenrennen"] = {
322347,
337338,
},
["[DNT] Ping Kleia"] = {
322348,
331776,
},
["[DNT] Periodic Dummy Ping + Threat Mod"] = {
322349,
353080,
},
["[DNT] AOE Taunt"] = {
322351,
353085,
1226154,
},
["FX Test Enchant - High"] = {
322354,
},
["Stinkende Galle"] = {
322356,
342026,
342088,
342093,
342103,
473788,
473789,
},
["Brennender Erreger"] = {
322358,
},
["Luftunterstützung"] = {
322363,
322426,
322428,
322430,
322435,
322452,
335843,
337985,
1248222,
1248731,
},
["Katapultbeschuss"] = {
322367,
},
["Ergebener Stoß"] = {
322370,
},
["Select: Decoration 1 [DNT]"] = {
322377,
},
["Unselect: Decoration 1 [DNT]"] = {
322378,
},
["Select: Decoration 2 [DNT]"] = {
322379,
},
["Unselect: Decoration 2 [DNT]"] = {
322380,
},
["Unselect: Decoration 3 [DNT]"] = {
322381,
},
["Select: Decoration 3 [DNT]"] = {
322382,
},
["Unselect: Decoration 4 [DNT]"] = {
322383,
},
["Select: Decoration 4 [DNT]"] = {
322384,
},
["Select: Entertainment 1 [DNT]"] = {
322385,
},
["Unselect: Entertainment 1 [DNT]"] = {
322386,
},
["Select: Entertainment 2 [DNT]"] = {
322387,
},
["Unselect: Entertainment 2 [DNT]"] = {
322388,
},
["Select: Entertainment 3 [DNT]"] = {
322389,
},
["Unselect: Entertainment 3 [DNT]"] = {
322390,
},
["Unselect: Entertainment 4 [DNT]"] = {
322391,
},
["Select: Entertainment 4 [DNT]"] = {
322392,
},
["Select: Refreshment 1 [DNT]"] = {
322393,
},
["Unselect: Refreshment 1 [DNT]"] = {
322394,
},
["Select: Refreshment 2 [DNT]"] = {
322395,
},
["Unselect: Refreshment 2 [DNT]"] = {
322396,
},
["Select: Refreshment 3 [DNT]"] = {
322397,
},
["Unselect: Refreshment 3 [DNT]"] = {
322398,
},
["Select: Refreshment 4 [DNT]"] = {
322399,
},
["Unselect: Refreshment 4 [DNT]"] = {
322400,
},
["Select: Security 1 [DNT]"] = {
322401,
},
["Unselect: Security 1 [DNT]"] = {
322402,
},
["Select: Security 2 [DNT]"] = {
322403,
},
["Unselect: Security 2 [DNT]"] = {
322404,
},
["Select: Security 3 [DNT]"] = {
322405,
},
["Unselect: Security 3 [DNT]"] = {
322407,
},
["Select: Security 4 [DNT]"] = {
322408,
},
["Unselect: Security 4 [DNT]"] = {
322409,
},
["Rennen abgeschlossen"] = {
322412,
},
["Position überprüfen"] = {
322413,
},
["Felsfraktur"] = {
322416,
322417,
322418,
328170,
},
["Captured Glimmerfly - Maintain Cosmetic Visuals"] = {
322419,
},
["Ergebene beschwören"] = {
322424,
322466,
322467,
},
["Animastufe"] = {
322425,
327058,
327065,
},
["Trennendes Schlitzen"] = {
322429,
375919,
},
["Greifen beschwören"] = {
322432,
332912,
},
["Animaabstoßung"] = {
322465,
},
["Anschwellende Geschwüre"] = {
322468,
322469,
},
["[DNT] Display Color Override"] = {
322472,
},
["Seuchenschmettern"] = {
322473,
322474,
322475,
322479,
322480,
322481,
322482,
322483,
322484,
322485,
331289,
331290,
333941,
339195,
1264287,
},
["Start Plague Crash Phase"] = {
322477,
},
["Aus der Schleimpfütze auftauchen"] = {
322489,
},
["Floor Scene"] = {
322498,
322528,
322529,
322531,
322532,
322533,
322534,
322536,
324414,
328783,
},
["Infektion!"] = {
322500,
333394,
},
["Animariss"] = {
322504,
322511,
322520,
322543,
322549,
322575,
322707,
322742,
322935,
341988,
341991,
341995,
347723,
349972,
350232,
350738,
350754,
351287,
352362,
352363,
352406,
352409,
352410,
352480,
352481,
352482,
354185,
354285,
},
["Konzentrierte Sünde"] = {
322506,
},
["Himmlisches Gebräu"] = {
322507,
425965,
},
["Zur Linken"] = {
322508,
},
["Zur Rechten"] = {
322509,
},
["Verbessertes himmlisches Gebräu"] = {
322510,
},
["Bomberangriffsaura"] = {
322513,
},
["Animaabwurf"] = {
322526,
326263,
326278,
326281,
},
["Fraßschild"] = {
322527,
},
["Reflektierter Lichtstrahl"] = {
322530,
},
["Verschlingen - Unterbrechungsaura"] = {
322535,
},
["Audienzkammer der Königin - Transport nach oben"] = {
322539,
322586,
},
["Macht extrahieren"] = {
322541,
},
["Audienzkammer der Königin - Transport nach unten"] = {
322542,
322666,
},
["Beschleunigtes Ausbrüten"] = {
322550,
322551,
},
["Spiegel ausrichten"] = {
322553,
},
["Gormlingköder aufräumen"] = {
322556,
343975,
345614,
},
["[DNT] General Trigger 77"] = {
322559,
},
["Beute markieren"] = {
322561,
322565,
322570,
},
["Hand von Thros"] = {
322569,
322576,
},
["Fixierung durch 'Beute markieren'"] = {
322572,
},
["Manifestation formen"] = {
322573,
322574,
},
["Lichteffekte"] = {
322582,
},
["Elysischer Rückruf"] = {
322584,
},
["Schattenstahlbrustplatte"] = {
322587,
},
["Schattenstahlsabatons"] = {
322588,
},
["Schattenstahlstulpen"] = {
322589,
},
["Schattenstahlhelm"] = {
322590,
},
["Schattenstahlbeinschützer"] = {
322591,
},
["Schattenstahlschulterstücke"] = {
322593,
},
["Schattenstahltaillenschutz"] = {
322594,
},
["Schattenstahlarmschützer"] = {
322595,
},
["Gedankenverbindung"] = {
322614,
322648,
322649,
331172,
331432,
},
["Echos des Hasses"] = {
322650,
322661,
322760,
},
["Säureausstoß"] = {
322651,
322654,
322655,
322658,
322706,
322709,
},
["Dot Variable Reset"] = {
322656,
},
["Mutiger Wurf"] = {
322659,
},
["[DNT] Placeholder RTC: Sin'dane Confrontation"] = {
322660,
},
["Gebundene Macht"] = {
322664,
326122,
},
["Beschworener Effekt"] = {
322667,
},
["[DNT] Kel'Thuzad Ping"] = {
322668,
},
["Jaina darstellen"] = {
322669,
},
["[DNT] Player Too Close"] = {
322671,
},
["[DNT] Extreme Anima Removal"] = {
322672,
},
["[DNT] Placeholder RTC: Sin'dane Moment"] = {
322673,
333614,
},
["Zandalarikapitän darstellen"] = {
322674,
},
["Jaina ongoing [DNT]"] = {
322677,
},
["Fake Jaina Credit [DNT]"] = {
322678,
},
["Cancel Jaina Exclusion Aura [DNT]"] = {
322679,
},
["Stun [DNT]"] = {
322680,
},
["Cancel Blizzard [DNT]"] = {
322687,
},
["Laserpointer beschwören"] = {
322688,
},
["Animaschock"] = {
322689,
322690,
},
["Quest Aura Removal"] = {
322691,
378401,
},
["Finale, Videosequenz"] = {
322692,
322693,
},
["Cancel Chained (DNT)"] = {
322699,
},
["[DNT] Maw Trip: Raid Warning"] = {
322701,
},
["Spektralplagegeist"] = {
322702,
},
["Mograines Gerechtigkeit"] = {
322704,
322705,
},
["Spektralplagegeist abbrechen"] = {
322710,
},
["Gebrochenes Sündenlicht"] = {
322711,
322913,
322918,
323006,
324044,
337929,
},
["Stop"] = {
322712,
},
["Plagegeist auf dem Rücken"] = {
322713,
},
["Flug mit Xandria"] = {
322714,
325221,
334761,
351962,
352198,
},
["Dinge zertrümmern"] = {
322715,
},
["Auf den Schrein eingestimmt"] = {
322717,
},
["Hainkräftigung"] = {
322721,
342937,
},
["Adjust World State: Bonus Happiness (JDA)"] = {
322728,
},
["Tor von Zolramus"] = {
322738,
322741,
334907,
},
["Träumender Ansturm"] = {
322745,
322752,
322765,
322769,
322770,
338800,
345462,
},
["Folgt mir"] = {
322755,
431848,
},
["Zorn von Zolramus"] = {
322756,
322757,
323344,
},
["Geringer Sündenstein"] = {
322764,
322970,
},
["Fanatischer Beschuss"] = {
322768,
322772,
322780,
},
["Schutt"] = {
322778,
},
["Torkel!"] = {
322779,
342745,
},
["Stein hochwerfen"] = {
322782,
},
["Unlock Ember Court [DNT]"] = {
322794,
},
["Bösartiger Schnitt"] = {
322796,
327814,
331415,
339163,
},
["Bomberangriff rufen"] = {
322798,
},
["+10 Kürschnerfertigkeit"] = {
322799,
},
["Override Energy Bar Color (Red)"] = {
322800,
335561,
},
["Psychoschlag"] = {
322802,
341367,
358468,
},
["Hängenden Haken anleinen"] = {
322804,
},
["Eitrige Explosion"] = {
322805,
},
["Dreaming Charge - Knockback Self"] = {
322807,
},
["Kerzen anzünden"] = {
322809,
},
["Schattenlande-Skalierungsaura"] = {
322810,
},
["Saat des Abgrunds"] = {
322814,
322815,
335817,
},
["Summon Fire Elemental [DNT]"] = {
322820,
333628,
},
["Lufteinschnürung"] = {
322821,
},
["Wut des Suchenden"] = {
322822,
322987,
},
["Anhänger der Teufelsgeborenen"] = {
322824,
326467,
},
["Fackel der Teufelsgeborenen"] = {
322825,
},
["Schild der Teufelsgeborenen"] = {
322826,
},
["Fein geschliffene Knochenklingen"] = {
322827,
},
["Dämonenglaskuriosität"] = {
322828,
},
["Furorwickel"] = {
322829,
323076,
},
["Trunk des dunklen Pirschers"] = {
322830,
323115,
},
["Phantasmatische Iris"] = {
322831,
323153,
},
["Dunkelblickmedaillon"] = {
322832,
},
["Schild des endlosen Furors"] = {
322833,
323220,
352138,
352139,
},
["Wuthuf"] = {
322834,
},
["Mal des Ogers"] = {
322835,
326486,
},
["Veränderliches Signet"] = {
322836,
},
["Kadaverauge"] = {
322837,
326502,
},
["Rauschflügel"] = {
322838,
348338,
},
["Flinkflügel"] = {
322839,
324917,
},
["Kraftflügel"] = {
322840,
},
["Geisterhafte Ketten"] = {
322842,
},
["Stachelschlinge des Folterers"] = {
322843,
},
["Augenbinde des Fokus"] = {
322844,
326510,
},
["Herzdurchbohrender Stachel"] = {
322845,
326553,
},
["Resonanter Schlundzahn"] = {
322846,
326558,
},
["Finsterer Zunder"] = {
322847,
},
["Feuerbrandflux"] = {
322848,
},
["Manafresserlatz"] = {
322849,
326559,
},
["Schwebestein"] = {
322850,
},
["Seelenzerfetzer von Zovaal"] = {
322851,
326581,
},
["Aschener Balg"] = {
322852,
322997,
},
["Beutel des Jägersmanns"] = {
322853,
},
["Schärpe des Jägersmanns"] = {
322854,
},
["Phantasmafetisch"] = {
322855,
},
["Kunst der endlosen Offensive"] = {
322856,
},
["Signet des Bestienjägers"] = {
322857,
331186,
},
["Wickel des Bestienjägers"] = {
322858,
},
["Mokassins des Aufstiegs"] = {
322859,
},
["Hasserfüllter Splitterring"] = {
322860,
331357,
331362,
331363,
},
["Flöte von Skoldus"] = {
322861,
},
["Seelenfresserdörrfleisch"] = {
322862,
},
["Knochenhalsband"] = {
322863,
},
["Makellose Flöte von Skoldus"] = {
322864,
},
["Scharfschützenranzen"] = {
322865,
331365,
331366,
350350,
},
["Akrobatenverpflegung"] = {
322866,
331179,
},
["Akrobatenblick"] = {
322867,
},
["Kadaverstachelschuhe"] = {
322868,
331187,
331188,
348662,
},
["Akrobatenrasiermesser"] = {
322869,
331369,
},
["Katzenoberschenkelknochen"] = {
322870,
331193,
},
["Götzenwinde"] = {
322872,
},
["Siegel des Panzers"] = {
322873,
},
["Wappen der Schildkröte"] = {
322874,
331300,
},
["Emblem der Euphorie"] = {
322875,
331190,
},
["Wildlederverbände"] = {
322876,
},
["Permafrostdornen"] = {
322877,
},
["Entschlossenheit des Pelzjägers"] = {
322878,
331283,
331284,
},
["Appetitliche Soße"] = {
322880,
},
["Feiges Strategem"] = {
322881,
331355,
331356,
336747,
336748,
364469,
},
["Zerfallendes Fleisch"] = {
322883,
322884,
322886,
322887,
322888,
323309,
323311,
323312,
},
["[DNT] Teleport Player"] = {
322885,
325269,
328057,
},
["Animaversetztes Wasser tragen"] = {
322889,
},
["[DNT] Summon Captive"] = {
322894,
},
["Dunkelbö"] = {
322895,
322898,
322903,
322969,
322976,
323891,
324103,
324104,
},
["Spiegelteleport: Außenbereich von Sündensturz"] = {
322896,
},
["Spiegelteleport: Innenbereich von Sündensturz"] = {
322897,
},
["Autolevel (DNT)"] = {
322899,
},
["Gormlinglarve rufen"] = {
322905,
322909,
},
["Haushaltshilfe"] = {
322906,
},
["[DNT] Lich Name Randomization"] = {
322911,
},
["[DNT] Kill Barriers"] = {
322912,
},
["Auf Kaal fixieren"] = {
322914,
},
["Hinter Bruch verbergen"] = {
322916,
322919,
322957,
},
["Im Staub untertauchen"] = {
322920,
},
["Speer der Archon"] = {
322921,
322923,
322924,
322958,
322959,
322962,
322966,
328417,
330480,
330483,
333773,
333774,
333775,
351488,
352719,
352720,
},
["Ember Court - Scenario - Tutorial: Queue Solo [DNT]"] = {
322925,
},
["Zerbröckelndes Zerschmettern"] = {
322936,
1235214,
1245784,
1245788,
1245789,
},
["Rückkehr zur Kutsche"] = {
322937,
},
["Essenzernte"] = {
322938,
322939,
},
["Animarune"] = {
322940,
323002,
323050,
338803,
340731,
340732,
340740,
345463,
},
["Trümmer wuchten"] = {
322943,
322945,
322974,
323432,
346036,
},
["Ehrengast"] = {
322955,
399316,
},
["Es werde Licht"] = {
322956,
},
["Stärkendes Gebräu: Entschlossenheit"] = {
322960,
},
["Teekränzchenzylinder"] = {
322964,
322971,
322973,
},
["Countdown to Gust of Wind [DNT]"] = {
322975,
},
["Sündenlichtvisionen"] = {
322977,
322982,
339237,
},
["[DNT] Summon Bell"] = {
322979,
},
["Ätzendes Spucken"] = {
322980,
362480,
445830,
},
["[DNT] Area Trigger Aura on Summon"] = {
322981,
},
["Glockenspiel der Reinheit"] = {
322983,
323054,
},
["[DNT] Ping Chime: Minus Mob"] = {
322986,
},
["Strahl des schlundgebundenen Kyrianers"] = {
322988,
},
["Beschaulichkeit suchen"] = {
322989,
},
["[DNT] Ping Chime: Normal Mob"] = {
322990,
},
["[DNT] Ping Chime: Lt. Mob"] = {
322992,
},
["[DNT] Ping Chime: Elite Mob"] = {
322994,
},
["Auftauchender Sündenstein"] = {
322998,
},
["In Gedanken versinken"] = {
323004,
325010,
},
["Teesorten diskutieren"] = {
323005,
325015,
},
["Aroma genießen"] = {
323007,
325016,
},
["Leerengebunden"] = {
323008,
434402,
440456,
1225745,
1225786,
},
["Animaschild"] = {
323013,
333874,
},
["Heiliges Versengen"] = {
323017,
323018,
},
["[DNT] On Mob Death"] = {
323027,
},
["Macht des Kerkermeisters"] = {
323028,
323032,
323045,
323324,
323331,
},
["Hold Candles [DNT]"] = {
323030,
},
["Starkes entkräftendes Gift"] = {
323033,
},
["Herausgeputztes Scheusal beschwören"] = {
323034,
345856,
},
["Herausgeputzter Scheusalbutler"] = {
323035,
345857,
},
["Klingenbewehrte Flügelspitzen"] = {
323037,
},
["Add Advert to Boot the Beaut [DNT]"] = {
323039,
323040,
323041,
323042,
},
["[DNT] Painted Light Red"] = {
323047,
},
["Update Spawns (Random) [DNT]"] = {
323049,
},
["Impact: EmoteTalk [DNT]"] = {
323053,
},
["Zersplitternder Speer"] = {
323056,
},
["Zorn der Dromanin"] = {
323059,
},
["Die Archon"] = {
323061,
},
["Verschmolzenes Licht"] = {
323062,
},
["Hanging Hook Leash Prevention Aura"] = {
323063,
},
["Cancel Hanging Hook Leash Prevention Aura"] = {
323065,
},
["Befehlsgitter aktiviert"] = {
323066,
},
["Segenslicht"] = {
323070,
},
["Gästeliste"] = {
323073,
},
["Flüchtiges Lösungsmittel"] = {
323074,
336093,
},
["Bösartige Resonanz"] = {
323075,
323092,
323096,
323112,
323113,
},
["[DNT] Painted Light Green"] = {
323077,
},
["[DNT] Painted Light Purple"] = {
323078,
},
["Kevins Schlüsselbund"] = {
323079,
323427,
},
["Rohanima"] = {
323080,
330683,
336562,
},
["Seuchengeborener Reinigungsschleim"] = {
323081,
323476,
323478,
},
["Summon Maldracite Laser - Aura"] = {
323087,
},
["Fragment des Lebens"] = {
323088,
323100,
323958,
345496,
345505,
},
["Reisen mit Bluup"] = {
323089,
},
["Seuchis Präventivschlag"] = {
323090,
323416,
},
["Schleimis reibungsfreie Beschichtung"] = {
323091,
323385,
323536,
},
["Maldrazitkristall beschwören"] = {
323093,
},
["[DNT] Missile"] = {
323094,
323099,
342221,
420489,
421585,
421586,
421588,
},
["Ultimative Gestalt"] = {
323095,
323524,
},
["Steine weitergeben"] = {
323101,
},
["Summon Maldracite Laser - Aura - Cancel"] = {
323102,
},
["Flug mit Xandria zur Nekropole"] = {
323103,
},
["Gabe der Archon"] = {
323104,
},
["Telekinetische Kollision"] = {
323116,
323124,
323126,
323222,
323223,
1252635,
},
["Dunkler Flug"] = {
323117,
323227,
323260,
323337,
324755,
324757,
338627,
338930,
338944,
338951,
339011,
339020,
339798,
339805,
339994,
340114,
340122,
340434,
343494,
343495,
353151,
},
["[DNT] Zone Aura: Unempowered Bell"] = {
323119,
},
["[DNT] Zone Aura: Empowered Bell"] = {
323120,
},
["Ermächtigte Glocke der Reinheit"] = {
323121,
},
["Energieleiste für 'Hasserfüllter Stoß'"] = {
323122,
},
["Animasternensturm"] = {
323123,
323133,
323136,
323576,
345493,
345498,
345503,
345504,
},
["Energieleiste des Monstrositätenbosses"] = {
323125,
},
["Reiner Ton"] = {
323127,
323128,
323132,
},
["Telekinetische Abstoßung"] = {
323129,
323134,
323135,
},
["Bewildering Pollen (Lockout Aura)"] = {
323145,
},
["Todesschleier"] = {
323146,
1251598,
},
["[DNT] Ping Alexandros and Xandria to Fight Antolyte"] = {
323147,
},
["Die Dunkelheit begrüßen"] = {
323149,
325697,
418033,
},
["Animaaufspießen"] = {
323155,
323157,
},
["Bittere Sabotage"] = {
323159,
323207,
},
["Beschuldigt"] = {
323162,
},
["Lighting Kit 1"] = {
323165,
},
["Katalysatorinfusion"] = {
323169,
324624,
},
["Urteil: Stolz"] = {
323170,
},
["Right Answer [DNT]"] = {
323172,
},
["Maldrazitlaserkraft"] = {
323175,
},
["[DNT] General Trigger 6 - Distract"] = {
323176,
},
["Tränen des Waldes"] = {
323177,
323187,
323197,
323202,
323203,
323263,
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
["[DNT] Crystal Ping"] = {
323200,
},
["Do Not Give Attribute Credit [DNT]"] = {
323204,
},
["Wrong Answer [DNT]"] = {
323205,
},
["Parasol - Venthyr Female [DNT]"] = {
323206,
},
["Bonus: Animaversetztes Wasser"] = {
323208,
},
["Aura Cast Unit Test"] = {
323214,
323219,
},
["Animaerneuerung"] = {
323229,
323394,
323395,
323400,
338802,
},
["Entfesseltes Leid"] = {
323230,
323232,
323236,
354114,
1236954,
1236955,
1236956,
1237687,
},
["Periodic: Cast Missile (Ember Court) [DNT]"] = {
323233,
},
["Missile: Summon Manifestation (Ember Court) [DNT]"] = {
323234,
},
["Summon Manifestation (Ember Court) [DNT]"] = {
323235,
},
["Animapfütze"] = {
323250,
},
["Bonus: Ehrenkrone"] = {
323289,
},
["Bonus: Verzauberte Kommode"] = {
323290,
},
["Bonus: Sprungpilze"] = {
323291,
},
["Bonus: Sammelglocke"] = {
323293,
},
["Bonus: Tubbins' Glücksteekanne"] = {
323294,
},
["Bonus: Knochenknackers Knochen"] = {
323295,
},
["Bonus: Fest am Gräberbecken"] = {
323296,
},
["Bonus: Bonus 9"] = {
323297,
},
["Bonus: Renngenehmigung"] = {
323298,
},
["Bonus: Bonus 11"] = {
323299,
},
["Bonus: Bonus 14"] = {
323300,
},
["Bonus: Bonus 13"] = {
323301,
},
["Bonus: Bonus 12"] = {
323302,
},
["Bonus: Bonus 15"] = {
323303,
},
["Flug mit Xandria zum Tempel des Mutes"] = {
323306,
},
["Upgrade Catalyst To Rare (temp name)"] = {
323310,
},
["[DNT] Necro Ping"] = {
323314,
329816,
},
["[DNT] General Trigger 7 - Get Brush"] = {
323321,
},
["FX Test Enchant - Low"] = {
323326,
},
["Fleischerhaken für 'Weichklopfendes Schmettern'"] = {
323327,
332629,
},
["Felsbrocken halten"] = {
323335,
},
["[DNT] Spider Ping"] = {
323338,
328119,
},
["Temel!"] = {
323339,
323340,
},
["Anhaftende Dunkelheit"] = {
323347,
323365,
323378,
419670,
419671,
},
["Xandrias Urteil"] = {
323366,
323403,
},
["Xandrias Zorn"] = {
323367,
},
["Torghast testen"] = {
323369,
323817,
323818,
324132,
},
["Ghost Shadowy Visual"] = {
323370,
325175,
},
["[DNT] Ping Questgiver"] = {
323371,
325135,
},
["Theotars \"vollkommen sicherer\" Sonnenschirm"] = {
323374,
323408,
323472,
},
["[DNT] Near Training Gem"] = {
323377,
},
["[DNT] Summon Area Trigger"] = {
323379,
324962,
325576,
335369,
},
["Sünde freisetzen"] = {
323380,
323381,
328341,
},
["[DNT] Anima Pick Up Visual"] = {
323383,
},
["Anima Pickup Impact"] = {
323384,
},
["[DNT] Clean Up"] = {
323386,
338645,
422309,
422311,
1285468,
},
["Ritual des Kummers"] = {
323392,
323393,
323398,
323401,
323412,
323414,
328791,
328861,
328872,
328893,
335338,
335345,
343986,
},
["Bluups Wanderlust"] = {
323396,
323399,
327186,
},
["Heilungsbeobachter"] = {
323397,
},
["Reflexion der Schuld"] = {
323402,
},
["Wichtige Nachricht"] = {
323404,
},
["Sündenstein zerschmettern"] = {
323405,
},
["Gezackte Schnittwunde"] = {
323406,
},
["Blitz des Kummers"] = {
323409,
},
["Step: Start Refreshments (JDA)"] = {
323417,
},
["Kleines Mal des Kreuzzugs"] = {
323421,
},
["Mal des Kreuzzugs"] = {
323422,
334208,
},
["Großes Mal des Kreuzzugs"] = {
323423,
},
["Flug mit dem Sonnenschirm"] = {
323424,
},
["Schleimlandung"] = {
323426,
},
["Bastion Dissolve In"] = {
323429,
325635,
},
["Endposition"] = {
323430,
},
["Welt fressen"] = {
323433,
323873,
},
["Stigma des Stolzes"] = {
323437,
338903,
},
["Exit Vignette"] = {
323439,
},
["Vignette Area Trigger"] = {
323440,
},
["Versteckter Stolzschwächungseffekt"] = {
323441,
},
["Ätzender Angriff"] = {
323444,
},
["Animatoxin"] = {
323446,
},
["Reldorns Zauber"] = {
323447,
323448,
},
["Handmade Parasol (Permanent) [DNT]"] = {
323449,
},
["Kanalisierungszähler"] = {
323451,
323452,
323512,
323513,
345159,
345160,
},
["[DNT] Moonberry Dye"] = {
323453,
},
["Visual [DNT]"] = {
323454,
324282,
396939,
404787,
405163,
405889,
406715,
409193,
409393,
409731,
409737,
409753,
409781,
409823,
409827,
410302,
410304,
410348,
410350,
411619,
411951,
411953,
412404,
412511,
413952,
416239,
422249,
422640,
433864,
433868,
454499,
463995,
464229,
470568,
471868,
472381,
472623,
474706,
474708,
1219669,
1223043,
1224016,
1224529,
1224530,
1224549,
1224648,
1226644,
1227354,
1227364,
1227374,
1231321,
1231647,
1232744,
1235124,
1243647,
1256886,
1257050,
1263162,
1265049,
1270642,
1270854,
1270878,
1270891,
1270892,
1285021,
1285023,
1287952,
},
["Langsamer und sicherer Fall"] = {
323459,
342286,
1285736,
},
["Jake Test Spell [DNT]"] = {
323460,
},
["Energieerfüllt"] = {
323463,
332535,
373805,
376128,
384264,
463944,
},
["Holding Chalice [DNT]"] = {
323465,
},
["Gräberfall"] = {
323467,
},
["[DNT] Anima Impact"] = {
323469,
},
["Spaltbeil werfen"] = {
323471,
323489,
323496,
327389,
},
["General Draven beschwören"] = {
323475,
},
["Ritual des Trotzes"] = {
323479,
},
["Wurf"] = {
323483,
1304841,
1304859,
1304920,
1304926,
1304931,
1304932,
1304933,
1305115,
},
["Rettung!"] = {
323484,
323487,
},
["I'm Busy [DNT]"] = {
323490,
},
["Flüchtiges Lösungsmittel: Humanoid"] = {
323491,
},
["Kyrianisches Bombardement"] = {
323493,
323494,
323518,
323519,
334908,
334910,
353231,
},
["Mythischer Animabombeneffekt"] = {
323495,
},
["Flüchtiges Lösungsmittel: Entartung"] = {
323497,
},
["Flüchtiges Lösungsmittel: Wildtier"] = {
323498,
},
["Flüchtiges Lösungsmittel: Dämon"] = {
323500,
},
["Flüchtiges Lösungsmittel: Drachkin"] = {
323502,
},
["Flüchtiges Lösungsmittel: Elementar"] = {
323504,
},
["Flüchtiges Lösungsmittel: Riese"] = {
323506,
},
["Flüchtiges Lösungsmittel: Mechanisch"] = {
323507,
},
["Flüchtiges Lösungsmittel: Untot"] = {
323509,
323510,
},
["[DNT] Fake Combat"] = {
323522,
323532,
1263298,
1318896,
},
["[DNT] Fake Attack"] = {
323525,
323530,
323533,
323534,
1263299,
1263300,
},
["Step: Start Closing Ceremony (JDA)"] = {
323527,
},
["Torghast betreten"] = {
323528,
328145,
328160,
334551,
338288,
339269,
339304,
342935,
344389,
344642,
},
["Step: Start Tribute (JDA)"] = {
323529,
323776,
},
["Devitalisieren"] = {
323531,
},
["Festherold"] = {
323535,
},
["[DNT] Channel Anima (Ritual Crystals)"] = {
323539,
},
["Feenflüstern"] = {
323541,
},
["Triefen"] = {
323542,
323543,
462327,
462332,
468485,
},
["Unersättliche Raserei"] = {
323546,
323557,
337045,
355315,
},
["Statue eines steingeborenen Schlägers"] = {
323550,
},
["Machtsalve"] = {
323552,
},
["Credit - Sinstone A Examined [DNT]"] = {
323555,
},
["Essensschlacht!"] = {
323562,
323574,
},
["Gelatine werfen"] = {
323563,
327880,
},
["Schmuddelig"] = {
323565,
323571,
327339,
327446,
385511,
386116,
428403,
428531,
},
["Violette Fontäne"] = {
323566,
1216110,
},
["Vergossene Essenz"] = {
323567,
323569,
332332,
332334,
},
["Seuchensturm"] = {
323572,
328031,
330098,
331922,
444153,
444160,
444172,
444174,
444177,
444180,
},
["Blutiger Sturmangriff"] = {
323575,
328032,
},
["Die Szene am Hof"] = {
323577,
323578,
323579,
342829,
},
["Free Hands [DNT]"] = {
323580,
},
["Spiegel von Nathria"] = {
323581,
323582,
345767,
},
["Dessert Destruction [DNT]"] = {
323584,
},
["Nekropolenportal"] = {
323585,
338899,
338900,
},
["Segen der Augen"] = {
323591,
},
["Holding Cake [DNT]"] = {
323595,
344322,
},
["Schlüssel zu Stock 6"] = {
323596,
},
["Spektrale Prozession"] = {
323597,
323743,
},
["Schlüssel zu Stock 11"] = {
323598,
},
["Schlüssel zu Stock 16"] = {
323600,
},
["Schlüssel zu Stock 21"] = {
323601,
},
["Hände reinigen"] = {
323602,
},
["Honighupfambrosia"] = {
323603,
},
["Honighupfen"] = {
323604,
},
["Heimsuchende Fixierung"] = {
323605,
323650,
323656,
},
["Dunkle Verwüstung"] = {
323608,
323681,
324170,
1304925,
1304929,
1304930,
1304945,
1304946,
1304947,
1316062,
},
["Seelentreter"] = {
323609,
323612,
},
["Unnachgiebiges Opfer"] = {
323610,
},
["Sündenlast"] = {
323611,
},
["Überquellende Sünde"] = {
323613,
323635,
},
["Gartenkapsel, Wachstumsimpuls"] = {
323616,
},
["Geistinfusion"] = {
323617,
347873,
347875,
347876,
347877,
347878,
347879,
347880,
347881,
347882,
347883,
347884,
347885,
},
["Bestehlen"] = {
323622,
323691,
323698,
},
["Garten des Ardenwalds: Ungewöhnlich"] = {
323628,
},
["Garten des Ardenwalds: Selten"] = {
323630,
},
["[DNT] Consume Souls"] = {
323631,
},
["Garten des Ardenwalds: Episch"] = {
323632,
},
["[DNT] Eating Souls"] = {
323633,
333869,
},
["Die Jagd"] = {
323639,
323802,
323996,
333762,
333883,
337431,
345335,
345396,
345422,
345423,
348302,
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
1245835,
1246167,
1246168,
1246169,
1252509,
1252535,
1301674,
1305801,
1305802,
1305805,
1305808,
},
["Schlundberührter Speichel"] = {
323642,
323643,
323644,
323645,
},
["Holding Mushroom 1 [DNT]"] = {
323653,
},
["Gasiger Ausbruch"] = {
323655,
323661,
323664,
341694,
341695,
341696,
},
["Metzelgift"] = {
323658,
323659,
323660,
323662,
},
["Kyrianische Zauber"] = {
323663,
},
["Faulige Verderbnis"] = {
323670,
},
["Credit - Sinstone B Examined [DNT]"] = {
323671,
},
["Credit - Sinstone C Examined [DNT]"] = {
323672,
},
["Gedankenspiele"] = {
323673,
323701,
323705,
323706,
323707,
337051,
375901,
375902,
375903,
375904,
375905,
440339,
},
["Verheerende Schläge"] = {
323675,
323676,
},
["Greifender Riss"] = {
323683,
323685,
323825,
},
["Grasping Rift Creature Cosmetics"] = {
323686,
},
["Verfaulte Wunden"] = {
323689,
323726,
},
["Besudeltes Fleisch"] = {
323694,
},
["Kommunikationskugel"] = {
323697,
},
["Auszeit gewähren"] = {
323699,
},
["Ping Self: Start Work (-Attribute) [DNT]"] = {
323700,
},
["Exanimation"] = {
323702,
323709,
},
["Tubbins's Tea (Permanent) [DNT]"] = {
323704,
},
["Nekrotisches Bollwerk"] = {
323713,
349868,
},
["Kyrianischer Sturzflug"] = {
323715,
323717,
332689,
332690,
332870,
332872,
},
["Trickpulver"] = {
323723,
},
["Temporalblätter"] = {
323725,
},
["Mondverkleidung"] = {
323729,
},
["Anim Replacement - Hover"] = {
323731,
},
["Spiegelteleport: Sündensturz"] = {
323738,
},
["Einschlagsrückstand"] = {
323739,
},
["Flüchtiges Antlitz"] = {
323741,
},
["Spiegelteleport: Vergessene Kammer"] = {
323742,
},
["Ruf zur Bastion"] = {
323746,
323751,
},
["Fleischstampfen"] = {
323748,
},
["Gefäß der Sühne"] = {
323749,
323848,
335365,
335368,
},
["Spielerwahl 1"] = {
323754,
},
["Seelenvitalität"] = {
323755,
},
["Initial Spawns [DNT]"] = {
323756,
337266,
},
["Strategischer Rückzug"] = {
323757,
323758,
},
["Fleischrückstände"] = {
323759,
},
["Ewiges Geplänkel"] = {
323760,
323879,
323889,
},
["Ewige Grenzen"] = {
323761,
323923,
},
["Heilige Werte"] = {
323762,
},
["Spiegelteleport: Glutdistrikt"] = {
323763,
},
["Konvokation der Geister"] = {
323764,
337433,
391528,
440335,
},
["Slaughter Ping"] = {
323765,
},
["Emenis Herausforderung"] = {
323766,
},
["Kill Credit: Open Battered Chest"] = {
323774,
},
["Dominierender Zorn"] = {
323778,
},
["Choking Gas Visuals"] = {
323784,
},
["Wilde Nachtblüte"] = {
323787,
},
["Manifestation des Neids"] = {
323788,
323789,
},
["Szenendrehbuch"] = {
323795,
},
["Seelenstaub kombinieren"] = {
323796,
},
["Heilige Splitter kombinieren"] = {
323797,
},
["Tap Ping"] = {
323803,
},
["Dunkler Sucher"] = {
323804,
},
["Stand Var 0"] = {
323805,
},
["Durchdringendes Verschwimmen"] = {
323810,
323821,
335915,
},
["Pulsierende Galle"] = {
323811,
},
["Ladebalken für explosive Vorrichtung"] = {
323812,
},
["Piercing Blur Cosmetic Shadowy Visual"] = {
323814,
},
["Energieleiste für explosive Vorrichtung"] = {
323815,
},
["Rächerin der Verschmähten"] = {
323816,
},
["Ewiges Bollwerk - oben"] = {
323820,
},
["Gefräßiger Schleim"] = {
323826,
323843,
348448,
},
["Infused - TESTING VISUALS"] = {
323830,
},
["Todesumklammerung"] = {
323831,
},
["Verdammte Wiederbelebung"] = {
323835,
323837,
},
["Pulver verteilen"] = {
323836,
},
["Leiche reanimieren"] = {
323838,
324000,
324009,
324016,
324023,
324025,
324066,
325009,
328974,
},
["Vernebelte Tür öffnen"] = {
323839,
323844,
},
["Tückischer Ansturm"] = {
323845,
323846,
323880,
},
["Katalysator neutralisieren"] = {
323847,
},
["Soul Cosmetics"] = {
323850,
},
["Puls aus dem Jenseits"] = {
323852,
323853,
},
["Kunde von Nathria"] = {
323858,
323859,
},
["Virulentes Eingraben"] = {
323860,
323861,
},
["Marileths Seuchensäckchen"] = {
323866,
323870,
},
["Aura der Schmiede"] = {
323868,
},
["Spotlight Cosmetic"] = {
323869,
},
["Play Scene (DNT)"] = {
323872,
324492,
344999,
346561,
346600,
406718,
456357,
},
["Credit - Ingredient A Mixed [DNT]"] = {
323874,
},
["Credit - Compelled Venthyr Resolved [DNT]"] = {
323875,
},
["Flasche vergiften"] = {
323876,
},
["Fingerlaser Echo X-trem"] = {
323877,
323895,
323900,
323903,
323992,
324011,
324047,
},
["Nebelumhüllung"] = {
323881,
323888,
},
["Seele auslöschen"] = {
323882,
323890,
323994,
325114,
325115,
325116,
},
["Hecken stutzen"] = {
323883,
323886,
325465,
},
["Bwonsamdis großes Mojo"] = {
323884,
},
["Credit - Poison Ready [DNT]"] = {
323887,
},
["Schlundseele"] = {
323906,
346798,
},
["Runenbeschriebener Knochen"] = {
323911,
324358,
},
["Teleport: Sitz des Primus"] = {
323912,
324272,
338624,
345729,
},
["Kräuselndes Fleisch"] = {
323913,
},
["Klingenzwirn"] = {
323914,
},
["Beständigkeit des Geprüften"] = {
323915,
},
["Schwefelemission"] = {
323916,
324263,
347684,
},
["Die Liste"] = {
323917,
},
["Knorpelzehen"] = {
323918,
324463,
},
["Knirschende Zähne"] = {
323919,
324242,
},
["Vorbescheid"] = {
323920,
},
["Emenis hervorragende Haut"] = {
323921,
328210,
},
["Steingeborener hält Animakanister"] = {
323922,
},
["Flügelstichwurfspeer"] = {
323925,
},
["Zum Garten des Ardenwalds teleportieren"] = {
323933,
324002,
},
["Waffe plündern"] = {
323937,
323955,
323956,
},
["Quest Tracker Indigo"] = {
323939,
},
["Quest Tracker Calix"] = {
323942,
},
["Quest Tracker Sawn"] = {
323948,
},
["Quest Tracker Moriaz"] = {
323949,
},
["Kopf entfernen"] = {
323959,
323963,
344247,
344249,
345574,
345575,
345576,
},
["Paragon verschwinden lassen"] = {
323960,
},
["Ansturm!"] = {
323965,
325271,
325273,
},
["Kontrolle widerstehen"] = {
323966,
},
["Kontrolle durchbrechen"] = {
323968,
470110,
},
["Heimat des Todes"] = {
323970,
},
["Hier wiederbeleben"] = {
323974,
},
["[DNT] Kill Credit: Colossus"] = {
323975,
},
["[DNT] Kill Credit: Goliath 02"] = {
323976,
},
["Tunnel-/Wettereffekt"] = {
323977,
343644,
},
["[DNT] Kill Credit: Goliath 01"] = {
323979,
},
["Vitalverbindung"] = {
323981,
323983,
323984,
},
["[DNT] Cancel Barrel Aura"] = {
323985,
},
["Belebender Strom"] = {
323987,
325025,
},
["Nervenaufreibende Präsenz"] = {
323989,
323990,
},
["Tod eines Progenitors"] = {
323995,
},
["Ermächtigter Tigerblitz"] = {
323999,
335913,
360829,
},
["Händlerin G'exa - Spielertester"] = {
324006,
324007,
},
["Ping: Combat Stage Started (JDA)"] = {
324013,
},
["Ping: Entertainment Stage Started (JDA)"] = {
324014,
},
["Ardenwaldportal"] = {
324015,
},
["Nekrosphäre"] = {
324018,
324032,
},
["Zerschmetternde Landung"] = {
324019,
},
["No Combat Credit [DNT]"] = {
324020,
362698,
},
["Dunkelmond-Karte der Gier"] = {
324035,
},
["Dunkelmond-Karte der Rast"] = {
324036,
},
["Dunkelmond-Karte der Fäulnis"] = {
324037,
},
["Fläschchen des Teamgeists"] = {
324038,
},
["Dunkelmond-Karte der Unbeugsamkeit"] = {
324039,
},
["Spritzer des Teamgeists"] = {
324040,
},
["Cosmetic - Cursed Ardenweald Druid State"] = {
324042,
},
["AI Cast - Ingredient Mixed [DNT]"] = {
324055,
},
["Knochenbrecher schleudern"] = {
324061,
},
["Entwaffnungswaffe"] = {
324067,
},
["Schicksalhaftes Duell"] = {
324069,
324121,
338833,
},
["Gezackter Knochenstachel"] = {
324073,
324074,
325333,
328547,
328548,
328549,
335940,
341277,
343217,
385424,
394036,
394038,
455366,
},
["For Honor World Quest Driver"] = {
324075,
},
["Duel of Fate Trigger"] = {
324076,
},
["Kill Credit: For Honor"] = {
324077,
324078,
},
["Summon Vol'jin (DNT)"] = {
324080,
324081,
},
["Färbung"] = {
324084,
353614,
},
["Glänzendes Strahlen"] = {
324086,
324092,
325742,
325747,
325752,
327107,
337778,
372986,
},
["Gramlederrüstungsset"] = {
324087,
},
["Schweres Gramlederrüstungsset"] = {
324088,
},
["Z'ralis Essenz"] = {
324089,
},
["Last des Fleisches"] = {
324091,
},
["Clue 01  (DNT)"] = {
324093,
},
["Clue 02  (DNT)"] = {
324095,
},
["Jeder gegen jeden"] = {
324099,
},
["Teleport: Toxxulanar"] = {
324100,
},
["[DNT] Greeter Image Spawn"] = {
324101,
},
["[DNT] Armor Rack Credit"] = {
324107,
},
["Mal des Inquisitors"] = {
324110,
},
["Mittlerkiste aktivieren"] = {
324111,
},
["Boshafter Blitz"] = {
324112,
326829,
338003,
},
["Unrat werfen"] = {
324115,
},
["[DNT] Spawn Slime"] = {
324116,
324120,
},
["Interact Cover Spell"] = {
324117,
324124,
324302,
330056,
330058,
},
["Gift getrunken"] = {
324125,
},
["Auf Euer Wohl!"] = {
324126,
},
["Truhe mit Andenken erschaffen"] = {
324130,
},
["[DNT] Spawn Caster"] = {
324133,
324134,
},
["[DNT] Spawn Melee"] = {
324135,
324136,
324137,
},
["[DNT] Summon Kleia"] = {
324138,
325731,
326904,
331177,
331792,
331793,
},
["[DNT] Spawn Void Lord"] = {
324139,
324140,
},
["Banner des Eroberers"] = {
324143,
325788,
325862,
335931,
343714,
},
["[DNT] Ping Kleia 02"] = {
324144,
},
["Dunkler Schritt"] = {
324146,
324148,
324154,
},
["Schinderschuss"] = {
324149,
337046,
},
["[DNT] Spawn Voidcaller"] = {
324151,
324152,
},
["Meißeln"] = {
324155,
324157,
338716,
429522,
},
["Mal des Schinders"] = {
324156,
},
["Vortexzustand"] = {
324158,
},
["Animazapfen tragen"] = {
324159,
324681,
},
["Verarbeitetes Trauma"] = {
324161,
},
["[DNT]UseStanding: Fungus"] = {
324162,
},
["AI Cast - Propose Toast [DNT]"] = {
324166,
},
["Animazapfen werfen"] = {
324168,
},
["Kill Credit: Seed Hunting"] = {
324169,
},
["[DNT] Bench Kicker"] = {
324173,
324174,
},
["Geschoss von 'Tückischer Ansturm'"] = {
324175,
324176,
324177,
},
["Pilzschubkarre schieben"] = {
324178,
},
["Schlüssel zu Stock 26"] = {
324179,
},
["Schlüssel zu Stock 31"] = {
324180,
},
["Schlüssel zu Stock 36"] = {
324181,
},
["Schlüssel zu Stock 41"] = {
324182,
},
["Sumpfbestie"] = {
324187,
},
["Paragon der Reinheit beschwören"] = {
324188,
},
["Läuternde Anmut"] = {
324189,
324191,
},
["Summon Ashamane (DNT)"] = {
324192,
},
["Summon Ashamane  (DNT)"] = {
324193,
},
["Schreiben der Vielseitigkeit"] = {
324195,
},
["Schreiben der Meisterschaft"] = {
324196,
},
["Schreiben des kritischen Treffers"] = {
324197,
},
["Schreiben des Tempos"] = {
324198,
},
["Ashamanes Verstohlenheit"] = {
324203,
324207,
},
["Schattenjägeransturm"] = {
324204,
},
["Vol'jins Ansturm"] = {
324208,
},
["Gasiger Kollaps"] = {
324209,
324211,
324217,
324218,
},
["Teleport zum Späherlager der Mittler"] = {
324214,
324219,
334210,
},
["Ashamane's Stealth (DNT)"] = {
324215,
},
["Todesgeboren"] = {
324220,
335936,
},
["Zuflucht in den Schatten"] = {
324222,
324238,
324241,
324245,
324257,
324264,
},
["Kyrianisches Ritual"] = {
324223,
},
["Todesgestalt"] = {
324227,
324233,
},
["Sägende Klinge"] = {
324230,
324232,
},
["Catacombs Dungeon Venthyr Dissolve Out"] = {
324234,
},
["Door of Shadows Cosmetic Dissolve In"] = {
324235,
},
["Generalin Kaals Rückzug in Deckung"] = {
324244,
},
["Rekonstruktionsarbeiten"] = {
324246,
},
["Sinful Revelation - Passive (DNT)"] = {
324250,
},
["Summon Hir'eek (DNT)"] = {
324255,
324261,
},
["Tiefgrüne Verjüngung"] = {
324262,
428715,
428716,
428721,
428730,
},
["Schattentor (Ankunft)"] = {
324265,
336934,
},
["Summon Shadra (DNT)"] = {
324267,
324268,
},
["Schattentor (Abreise)"] = {
324269,
},
["Gereifter Animasamen"] = {
324273,
324274,
},
["[DNT] Crown and Seed Cosmetic"] = {
324275,
},
["[DNT] Vyraz Spawns Ping"] = {
324276,
},
["[DNT] Mining Maldraxxian Living Ore - Effects"] = {
324277,
},
["[DNT] Purify Armor Pieces"] = {
324278,
},
["[DNT] Marileth Ping"] = {
324279,
},
["Ewige Flamme einsammeln"] = {
324280,
},
["Eindämmungszelle"] = {
324281,
345763,
345764,
345765,
345990,
348006,
348031,
348032,
},
["Schleimerfüllte Knochen"] = {
324284,
},
["Banner tragen"] = {
324286,
384988,
388150,
388179,
388191,
},
["Gottheitskonstellation"] = {
324287,
324337,
324339,
324340,
342065,
345609,
},
["Rankenlanze"] = {
324289,
324336,
324341,
},
["Schattenhaftes Antlitz"] = {
324291,
},
["Seelenschmieden"] = {
324292,
357623,
},
["Krächzender Schrei"] = {
324293,
},
["Show Attributes Sidebar [DNT]"] = {
324294,
},
["Ambush Test"] = {
324296,
324299,
},
["Energieleiste des Schleimschilds"] = {
324300,
},
["Ritualfoliant"] = {
324303,
},
["Energieleiste des Schleims"] = {
324304,
},
["Anima überladen"] = {
324307,
324317,
},
["[DNT] Heirmir Ping"] = {
324313,
},
["Abtrünnigenstab"] = {
324316,
324319,
},
["Ember Court: Owner Aura (Periodic) [DNT]"] = {
324318,
},
["Kill Credit [DNT]"] = {
324320,
334029,
334395,
338355,
338725,
338830,
339138,
345283,
345284,
347099,
350409,
350779,
350820,
351647,
351751,
351802,
351803,
351804,
351817,
352004,
370755,
371173,
371658,
372928,
372984,
373066,
374404,
377916,
378265,
379042,
382198,
382202,
382208,
382209,
382653,
382655,
382881,
382910,
383053,
383054,
383056,
383711,
383720,
383721,
384199,
385430,
385437,
385439,
385445,
385447,
385526,
386261,
387530,
388494,
390390,
398169,
398425,
398554,
398972,
399068,
399083,
400118,
400167,
400170,
400178,
400194,
400257,
400551,
400552,
400553,
400558,
401143,
401499,
404253,
404863,
404886,
406567,
406930,
407455,
407588,
407634,
408312,
410767,
413055,
414037,
414292,
416079,
416838,
417024,
418169,
418195,
418494,
418495,
418496,
418761,
419122,
419142,
420506,
420957,
421995,
423446,
423528,
424480,
424485,
424486,
427131,
430943,
431069,
432413,
433278,
434280,
435418,
435419,
435430,
435431,
435432,
435462,
435495,
436183,
438858,
439423,
440304,
441401,
441847,
441862,
441873,
442724,
442738,
446263,
446366,
446375,
447095,
448214,
450161,
450398,
450655,
450656,
450657,
451534,
451544,
451545,
451566,
453108,
458398,
458435,
459046,
459758,
460632,
461271,
461620,
461899,
462380,
462484,
462485,
462652,
463141,
463341,
464049,
464050,
464051,
464052,
464153,
464154,
464155,
464156,
464715,
464831,
466704,
466887,
470957,
471879,
472258,
472974,
472975,
474371,
1214868,
1215151,
1215723,
1215772,
1215939,
1215954,
1215976,
1216117,
1216184,
1216452,
1216707,
1217118,
1218449,
1218455,
1218460,
1219200,
1219300,
1220630,
1222962,
1222971,
1224017,
1224440,
1224910,
1225153,
1225376,
1225538,
1226519,
1226762,
1226764,
1226765,
1227003,
1227326,
1227504,
1227506,
1227522,
1228517,
1231451,
1231474,
1235607,
1236529,
1236885,
1237190,
1237582,
1237912,
1237994,
1238081,
1238313,
1238688,
1244236,
1244338,
1248961,
1248968,
1251768,
1252422,
1254243,
1254327,
1256258,
1260491,
1270789,
1276486,
1277010,
1278048,
1279527,
1279781,
1282460,
1282476,
1284743,
1284744,
1284745,
1284746,
1284747,
1284748,
1286181,
1286182,
1286866,
1288138,
1288353,
1288445,
1288448,
1288468,
1296493,
1296494,
1319904,
},
["Maske von Bwonsamdi"] = {
324322,
324324,
},
["Zungenbrecher"] = {
324325,
324338,
324379,
},
["Verbesserter Fluch der Verdammnis"] = {
324326,
},
["Geplänkel"] = {
324327,
328198,
334325,
},
["Maw Bestiary Test"] = {
324328,
},
["Force Cast: Play Socialize Anims [DNT]"] = {
324342,
},
["[DNT] Combat Blocker"] = {
324344,
},
["[DNT] Swirl Cosmetic"] = {
324347,
},
["Unrat"] = {
324354,
},
["Zwielichtrefugium"] = {
324355,
},
["Locken"] = {
324359,
324364,
1280043,
1281413,
1283696,
},
["Sensenwinde"] = {
324362,
324372,
},
["Zwielichtverfolgung"] = {
324367,
},
["Gedämpfter Beschuss"] = {
324368,
324369,
324370,
342654,
},
["Alchemistische Langlebigkeit"] = {
324375,
},
["Kulinarische Langlebigkeit"] = {
324376,
},
["Kalte Sense"] = {
324381,
},
["Frostige Stacheln"] = {
324387,
324391,
},
["[DNT] Test Sound Anima Bastion Bolt"] = {
324389,
},
["Grabesstacheln"] = {
324390,
},
["Rapier angelegt"] = {
324404,
},
["Verbotene Energie"] = {
324409,
},
["[DNT] Eat Me"] = {
324410,
},
["Draining Essence (DNT)"] = {
324411,
324412,
335387,
335388,
335391,
335392,
},
["Kapsel fressen"] = {
324413,
},
["[DNT] Ping Alexandros and Xandria to Chat about Bastion"] = {
324415,
},
["Verpesteten Schlamm beschwören"] = {
324416,
},
["Vol'jins Anima"] = {
324419,
},
["[DNT] Test Sound Anima Bastion Nova"] = {
324420,
},
["Schreckensvorstoßgeschoss"] = {
324421,
324423,
},
["ZIEL: Gruppe 1"] = {
324422,
},
["Offensive"] = {
324425,
324429,
},
["ZIEL: Startposition"] = {
324426,
340135,
340136,
340137,
340138,
},
["Gauntlet Controller Aura"] = {
324430,
},
["Endberührt"] = {
324433,
337930,
},
["Flag Quest: WQ13a (Theotar) [DNT]"] = {
324434,
},
["Flag Quest: WQ13b (Vulca) [DNT]"] = {
324435,
},
["Flag Quest: WQ13c (Gubbins and Tubbins) [DNT]"] = {
324436,
},
["Flag Quest: WQ13d (Lost Sybille) [DNT]"] = {
324437,
},
["Knorpelige Beine"] = {
324440,
324523,
},
["Ruhenierenstein"] = {
324441,
324547,
},
["[DNT] Test Sound Anima Bastion Channel Beam"] = {
324446,
},
["Reißendes Verwunden"] = {
324447,
},
["Manifestierter Tod"] = {
324449,
324514,
},
["Gramledergeschirr"] = {
324454,
324456,
},
["Ruf nach Zolramus"] = {
324455,
325850,
},
["Lebenden Schleim beschwören"] = {
324460,
},
["[DNT] Sha'lor Gormling Reactions"] = {
324461,
324462,
},
["[DNT] Cancel Sha'lor Gormling Reactions"] = {
324468,
},
["ZIEL: Sackgasse 1"] = {
324472,
},
["Precast"] = {
324474,
326029,
},
["Animabrunnen"] = {
324475,
327465,
327472,
327473,
327475,
327482,
327485,
327493,
328467,
328470,
328471,
328472,
329340,
338007,
338009,
338012,
338013,
346585,
},
["ZIEL: Gruppe 2"] = {
324476,
},
["Animageladener Speer"] = {
324483,
},
["[DNT] Test Sound Anima Bastion Channel Omni"] = {
324486,
},
["ZIEL: Sackgasse 2"] = {
324487,
},
["ZIEL: Gruppe 3"] = {
324489,
},
["Ping Summons [DNT]"] = {
324495,
},
["Generalin Kaal im Kampf starten"] = {
324496,
},
["ZIEL: Sackgasse 3"] = {
324502,
},
["[DNT] Summon: Famu the Infinite"] = {
324507,
324508,
},
["Greifender Marsch"] = {
324509,
324510,
324512,
324517,
},
["Ermächtigung: Runenbeschriebener Knochen"] = {
324516,
},
["Tee der lebendigen Schatten"] = {
324521,
},
["Seuchenstampfen"] = {
324527,
331236,
333424,
333425,
333426,
446477,
459022,
459024,
},
["ZIEL: Gruppe 4"] = {
324530,
},
["[DNT] Brazier Visual 01"] = {
324531,
},
["ZIEL: Gruppe 5"] = {
324532,
},
["[DNT] Brazier Visual 02"] = {
324533,
},
["Death Elemental Cosmetics"] = {
324534,
},
["Verstoß gegen die Etikette"] = {
324535,
340612,
346526,
346527,
346584,
346802,
},
["Angeleinte Glimmerfliegen"] = {
324537,
324551,
330812,
343958,
359105,
},
["ZIEL: Sackgasse 4"] = {
324538,
},
["Im Spießrutenlauf"] = {
324539,
},
["Animapfeile"] = {
324541,
},
["[DNT] Beam"] = {
324543,
},
["Interact (Fade to Black and Summon) [DNT]"] = {
324544,
324570,
324580,
324585,
333407,
},
["Ruhenierenstein abstimmen"] = {
324545,
324559,
},
["Glimmerfliegen abbrechen"] = {
324546,
},
["Umgebung absuchen"] = {
324548,
324633,
},
["Summon Lost Sybille [DNT]"] = {
324550,
},
["ZIEL: Sackgasse 5"] = {
324552,
},
["ZIEL: Ende"] = {
324553,
},
["Geschichte der Verlorenen Sibylle"] = {
324554,
},
["Reverse Cast: Lost Sybille Ride [DNT]"] = {
324555,
},
["Credit - Dredger 1 (Cob)  Questioned Credit  [DNT]"] = {
324556,
},
["Teleport to Mad Duke's Parlor [DNT]"] = {
324558,
},
["Credit - Dredger 2 (Dob)  Questioned Credit  [DNT]"] = {
324560,
},
["Credit - Dredger 3 (Slob)  Questioned Credit  [DNT]"] = {
324561,
},
["Kaskadierende Anima"] = {
324563,
324564,
324565,
324566,
324643,
324646,
324647,
324648,
},
["Summon Theotar [DNT]"] = {
324571,
},
["Reverse Cast: Theotar Ride [DNT]"] = {
324572,
},
["Theotars Geschichte"] = {
324573,
},
["Vulcas Geschichte"] = {
324576,
},
["Reverse Cast: Vulca Ride [DNT]"] = {
324577,
},
["Anfängerzauber"] = {
324578,
},
["Geschichte von Gubbins und Tubbins"] = {
324582,
347809,
},
["Reverse Cast: Tubbins Ride [DNT]"] = {
324583,
},
["Zielüberprüfung für Spießrutenlauf"] = {
324588,
},
["Conversation - Dungeon Intro Start"] = {
324590,
},
["Glücksteekanne entstauben"] = {
324591,
},
["AICast: Find Teapot [DNT]"] = {
324592,
},
["Nach Oribos"] = {
324594,
351237,
},
["Meißel halten + Edelstein bearbeiten (sitzend)"] = {
324597,
},
["Aschezustand"] = {
324598,
},
["Drinking Tea With Parasol (Sitting) [DNT]"] = {
324602,
},
["Aschewinde"] = {
324603,
},
["Drinking Two Teas (Sitting) [DNT]"] = {
324606,
},
["Schwelender Schutz"] = {
324607,
},
["Geladenes Stampfen"] = {
324608,
425149,
},
["Waffe animieren"] = {
324609,
},
["Animaversetzt"] = {
324623,
346390,
},
["Seelensamen pflanzen"] = {
324625,
},
["Wiederhergestellten Geist freilassen"] = {
324626,
},
["Check: Skip to Start 2 Location [DNT]"] = {
324628,
347702,
},
["[DNT] Kill Credit: Activate Extractor"] = {
324630,
},
["Kräftigender Ruf"] = {
324634,
324636,
324638,
},
["Zum Dienst gezwungen"] = {
324639,
},
["Sonnenschirm entfernen"] = {
324640,
},
["AICast: Find Parasol [DNT]"] = {
324641,
},
["Has Tools [DNT]"] = {
324642,
},
["[DNT] Expel Anima"] = {
324644,
},
["[DNT] Broker Chain on Cage"] = {
324645,
},
["Sonnenschirm anheben"] = {
324651,
},
["Entkräftende Seuche"] = {
324652,
331238,
446475,
},
["Paragon der Demut beschwören"] = {
324653,
},
["[DNT] Test Sound Anima Bastion Bolt Heavy"] = {
324654,
},
["[DNT] Kneel Stun"] = {
324655,
},
["Blitz des Wahnsinns"] = {
324657,
},
["[DNT] Ruiner Smash"] = {
324658,
},
["Animapfeil"] = {
324661,
324664,
},
["Ionisiertes Plasma"] = {
324662,
},
["Niedergang des Herzogs"] = {
324666,
},
["[DNT] Combat Tracker"] = {
324668,
376809,
},
["Schlückchen Tee"] = {
324669,
},
["Archonische Explosion"] = {
324670,
324671,
324705,
},
["Szenario verlassen"] = {
324672,
},
["Ping Ghost"] = {
324673,
},
["Parasol - Venthyr Male [DNT]"] = {
324676,
},
["Summon: Venthyr Loc 1 [DNT]"] = {
324677,
},
["Summon: Venthyr Loc 2 [DNT]"] = {
324678,
},
["Force Cast: Ambushers [DNT]"] = {
324679,
324828,
},
["Verderbnis - Tödlicher Schwung 1"] = {
324680,
},
["Unerwarteter Schlag"] = {
324683,
},
["Gier nach Samen"] = {
324684,
},
["Animazapfen beschwören"] = {
324685,
},
["Ping Stoneborn"] = {
324686,
},
["Aschestrom"] = {
324691,
324692,
358625,
},
["Anima Band Test"] = {
324700,
},
["Essence of Zrali Dissolve In"] = {
324703,
},
["Zellentür"] = {
324704,
324769,
324820,
325354,
328353,
328369,
329469,
},
["Zrali Cosmetic Dissolve"] = {
324707,
},
["Hold Tea - Venthyr [DNT]"] = {
324710,
325899,
},
["AICast: Find Toolkit [DNT]"] = {
324715,
},
["Glaserwerkzeug untersuchen"] = {
324716,
},
["Segen des Seelenrückstands"] = {
324717,
},
["Seelenrettereffekt"] = {
324720,
},
["Splitterschreddern"] = {
324722,
},
["Hinweisaufdecker"] = {
324723,
331482,
331517,
},
["Unheilige Nova"] = {
324724,
337069,
344467,
344481,
344482,
344483,
344484,
344485,
347788,
},
["Ardenweald - Garden - Tutorial - Abandon"] = {
324726,
},
["Hinweisbasis"] = {
324727,
},
["Aura des Verteidigers"] = {
324736,
},
["Provost beschwören"] = {
324739,
328519,
329312,
332574,
341232,
341233,
341297,
341299,
},
["Archonteleport"] = {
324741,
},
["Enrage Trigger"] = {
324742,
},
["Phiole zustellen"] = {
324743,
324792,
325806,
325809,
325838,
325841,
},
["Dunkle Schatten"] = {
324745,
},
["Celestial Guidance - Proc (DNT)"] = {
324747,
},
["Carry Tray [DNT]"] = {
324749,
},
["Knochenhund beschwören"] = {
324751,
324752,
},
["Einfach gestrickt"] = {
324754,
},
["Schatztruhe"] = {
324756,
},
["Spaltender Stoß"] = {
324758,
325163,
},
["Anima übertragen"] = {
324759,
324760,
350762,
},
["Manifestation der Gier"] = {
324761,
324763,
},
["Dämmerwaldbericht"] = {
324764,
},
["Rotkammbericht"] = {
324765,
},
["Elwynnbericht"] = {
324766,
},
["In Eichel verwandeln"] = {
324767,
344527,
358856,
},
["Fungusleuchtfeuer"] = {
324770,
},
["Schatztruhe fallen lassen"] = {
324771,
324774,
},
["Ewige Werte"] = {
324773,
},
["Vom Licht belastet"] = {
324775,
},
["Stacheldornmantel"] = {
324776,
},
["Von Schatten verstärkt"] = {
324777,
},
["Eber frisst"] = {
324778,
},
["Ardenweald - Garden - Tutorial - Phase 3 abandon"] = {
324780,
},
["Ardenweald - Garden - Tutorial - Phase 4 abandon"] = {
324783,
},
["Ardenweald - Garden - Tutorial - Phase 5 abandon"] = {
324784,
},
["Inspirierende Ansprache"] = {
324785,
351979,
},
["Prügelbrüder"] = {
324790,
324794,
351989,
351991,
},
["Carry Bottle [DNT]"] = {
324791,
},
["Match Target's Facing [DNT]"] = {
324793,
337591,
337596,
},
["Glibberkanone"] = {
324796,
},
["Time Lost [DNT]"] = {
324801,
},
["Tracking Spell [DNT]"] = {
324802,
324805,
325008,
325102,
342493,
342530,
342653,
},
["Vendor Access [DNT]"] = {
324803,
},
["Entlastendes Ritual"] = {
324804,
},
["Mission Access [DNT]"] = {
324806,
},
["Dismiss [DNT]"] = {
324807,
325422,
358931,
358933,
},
["Status: 0% Time [DNT]"] = {
324808,
},
["Status: 25% Time [DNT]"] = {
324809,
},
["Status: 50% Time [DNT]"] = {
324810,
},
["Status: 75% Time [DNT]"] = {
324811,
},
["[DNT] Ping Kyrian to follow Alexandros"] = {
324815,
},
["Punch Repeatedly [DNT]"] = {
324817,
351990,
},
["Cancel: Punch Repeatedly [DNT]"] = {
324818,
},
["Am Schloss herumfummeln"] = {
324819,
},
["Pfeil des Aspiranten"] = {
324821,
326099,
},
["Bogen des Aspiranten"] = {
324822,
},
["[DNT] Flag: Bridge Crossed"] = {
324823,
},
["[DNT] Summon Darion"] = {
324826,
324827,
325479,
327516,
333606,
333657,
},
["Summon: Ghoul Loc 1 [DNT]"] = {
324829,
},
["Summon: Ghoul Loc 2 [DNT]"] = {
324830,
},
["Vom Licht deformiert"] = {
324832,
},
["Knochenwandeln"] = {
324833,
},
["Vom Licht verbrannt"] = {
324834,
},
["Verderbnis - Tödlicher Schwung 2"] = {
324837,
},
["[DNT] Ping Xandria and Draka to Chat"] = {
324838,
},
["Verderbnis - Tödlicher Schwung 3"] = {
324839,
},
["Nekrotischer Verfall"] = {
324840,
324841,
395937,
395938,
},
["[DNT] Body Backpack"] = {
324843,
},
["Monströses Klatschen"] = {
324844,
},
["Verderbnis - Widerhallende Leere 3"] = {
324845,
},
["Verderbnis - Widerhallende Leere 2"] = {
324848,
},
["Verderbnis - Widerhallende Leere 1"] = {
324850,
},
["Verderbnis - Entschlossen 3"] = {
324851,
},
["Verderbnis - Entschlossen 2"] = {
324852,
},
["Verderbnis - Entschlossen 1"] = {
324853,
},
["Verderbnis - Durchstoß 3"] = {
324854,
},
["Verletzliche Seele"] = {
324855,
324971,
},
["Verderbnis - Durchstoß 2"] = {
324856,
},
["Verderbnis - Durchstoß 1"] = {
324857,
},
["Verderbnis - Meisterhaft 3"] = {
324858,
},
["Stacheldornumschlingung"] = {
324859,
},
["Verderbnis - Meisterhaft 2"] = {
324860,
},
["Verderbnis - Meisterhaft 1"] = {
324861,
},
["Verderbnis - Vielseitig 1"] = {
324862,
},
["Blick in die Zukunft"] = {
324863,
324876,
347818,
347820,
},
["Verderbnis - Vielseitig 2"] = {
324864,
},
["Verderbnis - Vielseitig 3"] = {
324865,
},
["Verderbnis - Schwerwiegend 1"] = {
324866,
},
["Verderbnis - Schwerwiegend 2"] = {
324868,
},
["Verderbnis - Schwerwiegend 3"] = {
324870,
},
["Animaeindämmung"] = {
324871,
},
["Verderbnis - Schlüpfrig 3"] = {
324874,
},
["Verderbnis - Schlüpfrig 2"] = {
324875,
},
["Verderbnis - Schröpfer 1"] = {
324877,
},
["Stapel entfernen"] = {
324878,
398387,
},
["Verderbnis - Schröpfer 2"] = {
324879,
},
["Verderbnis - Schröpfer 3"] = {
324880,
},
["Verderbnis - Augenblick der Klarheit"] = {
324881,
},
["Verderbnis - Leerenritual 1"] = {
324882,
},
["Verderbnis - Leerenritual 2"] = {
324884,
},
["Verderbnis - Leerenritual 3"] = {
324885,
},
["Verderbnis - Entstellte Gliedmaße 1"] = {
324886,
},
["Verderbnis - Entstellte Gliedmaße 2"] = {
324887,
},
["Verderbnis - Entstellte Gliedmaße 3"] = {
324888,
},
["Verderbnis - Unendliche Sterne 1"] = {
324889,
},
["Verderbnis - Unendliche Sterne 2"] = {
324890,
},
["Verderbnis - Unendliche Sterne 3"] = {
324891,
},
["Verderbnis - Strömende Lebenskraft 1"] = {
324892,
},
["Verderbnis - Strömende Lebenskraft 2"] = {
324893,
},
["Verderbnis - Strömende Lebenskraft 3"] = {
324894,
},
["Verderbnis - Schlüpfrig 1"] = {
324895,
},
["Verderbnis - Rasender Puls 1"] = {
324896,
},
["Verderbnis - Rasender Puls 2"] = {
324897,
},
["Verderbnis - Rasender Puls 3"] = {
324898,
},
["Verderbnis - Geschärfter Verstand 1"] = {
324899,
},
["Verderbnis - Geschärfter Verstand 2"] = {
324900,
},
["Verderbnis - Geschärfter Verstand 3"] = {
324901,
},
["Verderbnis - Klaffende Wunde"] = {
324902,
},
["Verderbnis - Unbeschreibliche Wahrheit 1"] = {
324903,
},
["Verderbnis - Unbeschreibliche Wahrheit 2"] = {
324904,
},
["Verderbnis - Zwielichtverwüstung 1"] = {
324905,
},
["Verderbnis - Zwielichtverwüstung 2"] = {
324906,
},
["Verderbnis - Zwielichtverwüstung 3"] = {
324907,
},
["Stampedenansturm"] = {
324908,
324910,
324911,
324912,
324913,
331909,
332798,
386656,
386657,
386658,
400428,
419409,
419410,
419411,
419412,
420935,
420938,
448942,
448944,
448946,
448949,
1321951,
1321956,
1321962,
},
["Wütendes Hauen"] = {
324909,
324922,
337683,
340818,
340819,
},
["Waldpflege"] = {
324914,
},
["Send Event - Ta'eran"] = {
324916,
},
["Klumpenwurf"] = {
324920,
},
["Dornenausbruch"] = {
324923,
325006,
325027,
341895,
341896,
341898,
425181,
426587,
1234743,
},
["[DNT] Summon Spell Focus"] = {
324925,
324942,
},
["Play RTC: Soulbind with Mikanikos"] = {
324927,
},
["Lysonias Wille"] = {
324929,
},
["Rohmaterial tragen"] = {
324930,
},
["Start Private Conversation"] = {
324931,
324934,
324935,
324936,
324938,
324939,
324940,
324941,
324943,
324944,
324945,
324949,
324950,
324951,
324952,
324953,
327165,
},
["[DNT] Kill Credit: Raw Materials"] = {
324932,
},
["[DNT] Cancel Carry Aura"] = {
324933,
},
["Entstauben"] = {
324937,
384855,
},
["[DNT] Summon Alluvium"] = {
324947,
},
["Maldraxxusknochenmark abbauen"] = {
324948,
},
["Breakable BarSweepStand"] = {
324954,
},
["Reflektieren"] = {
324955,
324956,
324959,
324960,
324963,
324964,
},
["[DNT] Sika Read Scroll"] = {
324957,
},
["[DNT] Mod Phase Shift : Cave Forge with Heirmir"] = {
324958,
},
["[DNT] Sophone Holds the Flame"] = {
324961,
},
["[DNT] Kill Credit: Creatures"] = {
324965,
324967,
324969,
},
["Das Banner des Primus"] = {
324966,
324968,
324970,
},
["Katalysator suchen"] = {
324981,
324985,
},
["Angekündigter Schuss"] = {
324984,
352501,
352865,
1231995,
},
["Nebelschleierbiss"] = {
324986,
324987,
},
["Angekündigter Schuss: Kopf"] = {
324992,
325033,
},
["Angekündigter Schuss: Arm"] = {
324993,
325034,
},
["Angekündigter Schuss: Bein"] = {
324994,
325036,
},
["Torghast"] = {
324995,
324996,
324999,
325007,
325044,
325045,
325047,
325049,
325050,
325051,
325053,
325054,
325055,
325623,
325625,
},
["Klingen der vielen Augen"] = {
325001,
325002,
},
["Drinking Tea (Sitting) [DNT]"] = {
325003,
450327,
},
["Erschöpfte Essenz"] = {
325011,
372422,
372427,
372428,
},
["Zeit der Reflexion"] = {
325012,
},
["Talent Access [DNT]"] = {
325014,
},
["Ardenweald - Garden - Tutorial - Phase 6 abandon"] = {
325017,
},
["Sitting [DNT]"] = {
325018,
},
["Bergbau der Schattenlande"] = {
325019,
},
["Nova des Aufstiegs"] = {
325020,
325041,
},
["Nebelschleierriss"] = {
325021,
},
["Gezackter Rundumschlag"] = {
325022,
329321,
342250,
344993,
358224,
},
["Steinkiefer"] = {
325024,
329324,
},
["State FX"] = {
325026,
},
["Todeschakram"] = {
325028,
325037,
325507,
325553,
335932,
361756,
440343,
},
["Aus Fleisch"] = {
325029,
},
["Schwächliche Illusion"] = {
325035,
},
["Katalysator identifizieren"] = {
325039,
},
["Nordend ausgewählt"] = {
325042,
},
["Sünden extrahieren"] = {
325063,
326542,
},
["Sünden und Leid"] = {
325064,
339615,
342288,
},
["Ansturm der Wilden Jagd"] = {
325065,
325296,
325303,
325304,
325305,
325321,
},
["Taktiken der Wilden Jagd"] = {
325066,
343594,
},
["Horn der Wilden Jagd"] = {
325067,
325268,
325270,
},
["Dem Feind trotzen"] = {
325068,
325437,
372126,
372127,
},
["Schärfungstechnik der Vorkai"] = {
325072,
325485,
325486,
},
["Summon Warlord Grimaxe (DNT)"] = {
325075,
325076,
},
["Aufstrebender Champion"] = {
325077,
334704,
},
["Im Ring kämpfen"] = {
325078,
},
["[DNT] Test Sound Anima Bastion Nova Heavy"] = {
325079,
},
["Flugpunkte markieren"] = {
325083,
325086,
},
["Ping Guardians: Go Away [DNT]"] = {
325088,
},
["Maintain Summon: Chitchat [DNT]"] = {
325089,
},
["Summon Chitchat [DNT]"] = {
325090,
},
["Geläutertes Chi"] = {
325092,
},
["Bomberangriff mit Xandria verlassen"] = {
325096,
},
["Illusionäre Tür"] = {
325097,
},
["[DNT] Empower Pauldrons"] = {
325098,
},
["[DNT] Empower Pauldrons Visual"] = {
325100,
},
["Geschmeichelt"] = {
325101,
},
["Flattery Access [DNT]"] = {
325103,
},
["Kompliment machen"] = {
325104,
},
["Energieleiste der Giftklinge"] = {
325105,
},
["[DNT] Gorger Stomp"] = {
325106,
},
["Summon Throg (DNT)"] = {
325107,
},
["Summon Throg - Combat Training (DNT)"] = {
325108,
},
["[DNT] Despawn Kleia"] = {
325110,
},
["Interact (Send Event) - Witherfall Ruins [DNT]"] = {
325111,
},
["Geraubter Sonnenschirm"] = {
325112,
},
["[DNT] Abandon Quest"] = {
325113,
361681,
468976,
470481,
1223584,
1224559,
1224571,
1260509,
1260510,
},
["Animafreisetzung"] = {
325117,
339073,
339100,
},
["Unheilige Transfusion"] = {
325118,
325203,
},
["Tapfere Flamme"] = {
325119,
327131,
342543,
},
["Kill Credit: Find Parasol [DNT]"] = {
325120,
},
["[DNT] Ping: Crucible Complete"] = {
325123,
},
["AICast: Place Parasol [DNT]"] = {
325124,
},
["Horde Introduction (DNT)"] = {
325125,
},
["Sonnenschirmszene darbieten"] = {
325126,
},
["Seelenfresser beschwören"] = {
325127,
325176,
347222,
},
["Schmeichelei"] = {
325129,
},
["Werkzeugsatz suchen"] = {
325132,
},
["AICast: Loot Crate [DNT]"] = {
325134,
},
["Mission Disabled [DNT]"] = {
325138,
},
["Kyrianerüberreste"] = {
325141,
325152,
},
["Weihglocke"] = {
325142,
},
["Talent Visual [DNT]"] = {
325144,
325146,
},
["Animabehälter öffnen"] = {
325145,
},
["AICast: Place Toolkit [DNT]"] = {
325148,
},
["Vulcas Werkzeugsatz platzieren"] = {
325149,
},
["Vernichtete Teile"] = {
325151,
},
["Seidenverschießer"] = {
325154,
325155,
325637,
},
["AICast: Loot Teapot [DNT]"] = {
325156,
},
["Fallengelassene Teekanne einsammeln"] = {
325157,
},
["Goliath eindämmen"] = {
325158,
},
["Gräber rekrutieren"] = {
325160,
},
["AICast: Place Teapot [DNT]"] = {
325161,
},
["Tubbins' Teekanne platzieren"] = {
325162,
},
["[DNT] Anima Barrier - Parallel to Ground"] = {
325167,
},
["Teleport to Finale Scenario [DNT]"] = {
325168,
},
["Brutassassine"] = {
325170,
332314,
},
["Tapferer Schild"] = {
325171,
},
["Check: Skip to Start 3 Location [DNT]"] = {
325172,
},
["Check: Skip to Start 4 Location [DNT]"] = {
325173,
},
["Himmlische Flammen"] = {
325177,
325190,
1248716,
1263353,
1263641,
1263661,
1263667,
1316481,
1316482,
1316483,
1316484,
1316485,
},
["[DNT] Dummy - Nothing Happens"] = {
325178,
351618,
},
["Fleddermaus animieren"] = {
325179,
325185,
325187,
},
["Summon Grimaxe - Combat Training (DNT)"] = {
325180,
325181,
},
["Prellungsschlag"] = {
325183,
},
["Freie Anima"] = {
325184,
325186,
341130,
341136,
341183,
341230,
341249,
341285,
344136,
344137,
344138,
},
["Ausrangierter Schild"] = {
325189,
325191,
328050,
328051,
328397,
},
["Mittler beschwören"] = {
325192,
325193,
},
["Kill Credit - Freed Soul"] = {
325195,
},
["Chi-Ji den Roten Kranich beschwören"] = {
325197,
325211,
331645,
343818,
343820,
343821,
344035,
358522,
},
["Rinde"] = {
325204,
},
["Screen Effect: Bright Light [DNT]"] = {
325206,
},
["Screen Effect: Dark Spot [DNT]"] = {
325207,
},
["Knochenstaubgebräu"] = {
325216,
325217,
325218,
328296,
335937,
386274,
386275,
386276,
},
["Glyphe der Zerstörung"] = {
325219,
325236,
325324,
325331,
325361,
},
["Chaotische Chiffre"] = {
325220,
},
["Animainjektion"] = {
325223,
325224,
},
["Behälterbruch"] = {
325225,
327101,
327102,
},
["Animadetonation"] = {
325226,
349999,
},
["Giftklingenfächer"] = {
325230,
},
["[DNT] Vision"] = {
325231,
358840,
},
["Animaschuss"] = {
325233,
},
["Tral'ruthen"] = {
325235,
},
["Breakable WAScrubbing 01 (Upper Only)"] = {
325237,
},
["Grabstein halten"] = {
325239,
},
["Kistenstapel tragen (2)"] = {
325242,
},
["Kistenstapel tragen (3)"] = {
325244,
},
["Spore tragen"] = {
325247,
},
["Sondieren der Schattenlande"] = {
325248,
},
["Grabeinschlag"] = {
325250,
326463,
326530,
},
["Sünde des Stolzes"] = {
325251,
},
["Leuchtfeuer des Stolzes"] = {
325252,
},
["Ping Emeni Stitchyard"] = {
325253,
},
["Eisenstacheln"] = {
325254,
325257,
325260,
325261,
325262,
351867,
351872,
},
["Stolze Verjüngung"] = {
325255,
},
["Verlangsamende Explosion"] = {
325256,
},
["Meister des Todes"] = {
325258,
325274,
325279,
325281,
325288,
334913,
345676,
408375,
},
["Brennende Lust"] = {
325263,
325265,
},
["Ergebener Zorn"] = {
325272,
},
["250 Stygia"] = {
325275,
},
["Sesshafte Macht"] = {
325276,
},
["Faule Schnelligkeit"] = {
325282,
},
["Woge des Aufstiegs"] = {
325283,
325315,
},
["Konstruktkörper: \"Chordy\""] = {
325284,
},
["Energieanzeige"] = {
325285,
},
["[DNT] Energize Missile"] = {
325286,
},
["Dezimierungsblitz"] = {
325289,
325299,
327059,
327070,
327072,
335942,
386696,
386698,
386699,
386704,
386705,
},
["[DNT] Ping: Jaina Found"] = {
325290,
},
["Inbrünstige Hingabe"] = {
325291,
},
["[DNT] Energize Medium"] = {
325292,
},
["[DNT] Event: DKs Advance to Calcis"] = {
325293,
},
["Kill Credit: Alexandros Area Secured"] = {
325295,
},
["Summon Warlord Breka (DNT)"] = {
325301,
325302,
},
["Schlundauswahl"] = {
325310,
},
["Fesselnder Schuss"] = {
325312,
325336,
325362,
325369,
325425,
327806,
345045,
},
["Eliterune aktivieren"] = {
325313,
325317,
},
["Hastige Bewegung"] = {
325316,
},
["3 befreite Seelen"] = {
325318,
},
["Sünde des Neids"] = {
325320,
},
["Neidisches Miasma"] = {
325322,
},
["[DNT] Scene - Kyrian Ambush"] = {
325323,
},
["Aufgestiegene Eruption"] = {
325326,
347625,
},
["Begierliche Heilung"] = {
325327,
},
["9.0 Jewelcrafting - Gem Counter (DNT)"] = {
325328,
},
["9.0 Jewelcrafting - Cut Blue Gem (DNT)"] = {
325329,
},
["Faeringe"] = {
325330,
},
["Animabehälter schließen"] = {
325332,
},
["Maldraxxus Dissolve In"] = {
325334,
},
["Straddling Jewel Doublet - Aura (DNT)"] = {
325335,
},
["Entstehungseinschlag"] = {
325337,
1221950,
},
["Mittleres Aufladen"] = {
325339,
},
["Geschoss aufladen"] = {
325340,
},
["Aufladen erzwingen"] = {
325342,
},
["[DNT] Heirmir Moves to Forge"] = {
325343,
},
["Torghast - Elite Rune Boss Aura"] = {
325344,
},
["Größenänderer überladen"] = {
325347,
325348,
},
["Hungriger Neid"] = {
325349,
},
["Zerstörerische Fragmente"] = {
325350,
325351,
325357,
},
["Beschwörungsformel"] = {
325352,
328776,
},
["Glyphe der Zerstörung - Immunität gegen Kugeln"] = {
325353,
},
["Schlundgebundene Lanze"] = {
325355,
325423,
325604,
331241,
335027,
335063,
335064,
352195,
353406,
},
["[DNT] Placeholder RTC - Week 7"] = {
325358,
},
["Ritus der Vorherrschaft"] = {
325360,
325371,
325390,
325723,
325724,
325791,
327440,
},
["Größenändererexplosion"] = {
325364,
},
["Re-Sizer Blast (DNT)"] = {
325365,
},
["Combopunkte"] = {
325367,
},
["Re-sizer Slaughter (DNT)"] = {
325368,
},
["Mograine trägt"] = {
325370,
326631,
},
["Energieregenerationsrate"] = {
325372,
},
["[DNT] Test Sound Anima Bastion Forsworn Bolt"] = {
325373,
},
["[DNT] Test Sound Anima Bastion Forsworn Channel Beam"] = {
325375,
},
["Combopunkt verbrauchen"] = {
325376,
},
["[DNT] Placeholder RTC : Ossium Horror Spawn"] = {
325377,
333529,
347266,
},
["Erholsame Gunst"] = {
325378,
},
["Entblößte Begierden"] = {
325379,
325914,
325915,
326256,
331911,
331968,
331969,
331970,
339529,
341621,
},
["Verzerrte Begierden"] = {
325382,
339528,
},
["Auswahl"] = {
325383,
325409,
325410,
422092,
422101,
428561,
442306,
449861,
463366,
1228224,
1267127,
1299491,
1299492,
},
["Gesinnungswandel"] = {
325384,
340452,
340569,
},
["Bürde der Wut"] = {
325385,
},
["Kill Credit - Construct Parts"] = {
325387,
},
["Mit Spriggans bedeckt"] = {
325388,
},
["1 Stapel von 'Mit Spriggans bedeckt' entfernen"] = {
325389,
},
["Zusätzlicher Aktionsbutton"] = {
325391,
336664,
},
["Keine Spriggans mehr an mir"] = {
325392,
},
["Temp Objective Check (DNT)"] = {
325394,
},
["Schattenklone weben"] = {
325396,
},
["Fesselnder Schuss - Stapelbarer Verlangsamungseffekt"] = {
325397,
},
["Open Door + Reset All [DNT]"] = {
325398,
},
["Hyperlichtfunken"] = {
325399,
350796,
355922,
},
["Scherbenwelt ausgewählt"] = {
325400,
},
["Rough Landing (DNT)"] = {
325401,
},
["[DNT] Validated Conversation Begin"] = {
325402,
},
["[DNT] Calcis Teleport"] = {
325403,
325405,
325411,
325412,
},
["Geladene Runenklinge"] = {
325404,
335589,
352724,
352725,
},
["[DNT] Bootus Conversation"] = {
325414,
},
["Shadowlands Soul - Anim Replacements [DNT]"] = {
325416,
},
["Auslaugender Stoß"] = {
325419,
},
["Animaleere"] = {
325420,
},
["Anima reabsorbieren"] = {
325424,
325433,
344840,
},
["Grimmaxt beschwören"] = {
325428,
325429,
},
["Flug mit Kynthia"] = {
325431,
},
["[DNT] Body Burst"] = {
325432,
},
["[DNT] In Range"] = {
325434,
},
["[DNT] Out of Range"] = {
325435,
334303,
},
["[DNT] Range Trigger"] = {
325436,
334304,
},
["Leckerbissen werfen"] = {
325438,
},
["[DNT] Summon Jaina"] = {
325439,
326478,
326479,
327512,
},
["Bezwingender Stoß"] = {
325440,
},
["Spawn FX"] = {
325441,
327231,
328335,
328599,
336544,
336548,
336557,
},
["Bezwungen"] = {
325442,
},
["Inkubation abgeschlossen"] = {
325445,
},
["Krieger - Anfängliche Passivfähigkeit"] = {
325446,
},
["[DNT] Goo Pool"] = {
325449,
},
["Konstruktkörper: \"Rosenpustel\""] = {
325451,
},
["Konstruktkörper: \"Marz\""] = {
325452,
},
["Konstruktkörper: \"Fliegenfalle\""] = {
325453,
},
["Konstruktkörper: \"Atticus\""] = {
325454,
},
["Hand des Mutes beschwören"] = {
325455,
},
["Konstruktkörper: \"Miru\""] = {
325458,
},
["Glibberbedeckt"] = {
325460,
},
["Teleport: Stolzsturzweiler"] = {
325462,
},
["Kyrianische Klone"] = {
325463,
},
["Cosmetic - Kneel With Plate (Meats, Long Plate) (Dredger)"] = {
325466,
},
["[DNT] Riding Necropolis"] = {
325471,
},
["[DNT] Summon Thrall"] = {
325472,
326488,
326491,
327517,
},
["[DNT] Calcis Escort"] = {
325473,
},
["Steinwachenbollwerk"] = {
325474,
},
["[DNT] Event: Calcis Ambush 01"] = {
325475,
},
["9.0 Jewelcrafting - Cut Green Gem (DNT)"] = {
325480,
},
["9.0 Jewelcrafting - Cut Orange Gem (DNT)"] = {
325481,
},
["9.0 Jewelcrafting - Cut Purple Gem (DNT)"] = {
325482,
},
["9.0 Jewelcrafting - Cut Red Gem (DNT)"] = {
325483,
},
["9.0 Jewelcrafting - Cut Yellow Gem (DNT)"] = {
325484,
},
["Schmelztiegel der Seelen"] = {
325487,
},
["Beschwören: Verschlingermilbe"] = {
325488,
325603,
345885,
345951,
},
["[DNT] Summon DK 01"] = {
325489,
},
["[DNT] Summon DK 02"] = {
325490,
},
["Conversation - Blightbone Entrance"] = {
325491,
},
["[DNT] Summon DK 03"] = {
325493,
327564,
},
["[DNT] Summon DK 04"] = {
325494,
327566,
},
["[DNT] Summon DK 05"] = {
325495,
327567,
},
["Bürden entfesseln"] = {
325498,
325504,
325516,
336572,
},
["[DNT] Extractor FX"] = {
325499,
},
["[DNT] Extractor FX 02"] = {
325500,
},
["TEST - Experience Bonus +5%"] = {
325505,
},
["[DNT] Summon DK 06"] = {
325508,
327568,
},
["Halkias' Anima"] = {
325509,
},
["[DNT] Summon DK 07"] = {
325510,
327569,
},
["[DNT] Summon DK 08"] = {
325511,
},
["[DNT] Mikanikos Rune Display"] = {
325515,
},
["[DNT] Summon DK 09"] = {
325517,
},
["[DNT] Summon DK 10"] = {
325518,
},
["[DNT] Summon DK 11"] = {
325520,
},
["[DNT] Summon DK 12"] = {
325521,
},
["Tödliches Zustoßen"] = {
325523,
},
["[DNT] Phase Exclusion"] = {
325525,
329824,
1327647,
},
["Seuchenträger"] = {
325527,
325548,
1313767,
},
["Geteilte Bürde"] = {
325528,
},
["Pandaria ausgewählt"] = {
325530,
},
["[DNT] Event: Calcis Ambush 02"] = {
325532,
},
["[PH] Extractor Shenanigans"] = {
325533,
325540,
},
["Draenor ausgewählt"] = {
325534,
},
["Cataclysm ausgewählt"] = {
325537,
},
["Verzerrte Visionen"] = {
325538,
},
["Legion ausgewählt"] = {
325539,
},
["Animaschleier"] = {
325541,
325542,
343948,
348736,
350924,
350926,
350932,
},
["Bürde entfesseln"] = {
325544,
327133,
},
["Schattenseidebollwerk"] = {
325545,
},
["[DNT] Event: Calcis Ambush 03"] = {
325546,
},
["Giftklingen"] = {
325550,
325551,
331742,
473794,
473795,
},
["Zytotoxisches Schlitzen"] = {
325552,
333434,
333437,
333438,
},
["See Summons [DNT]"] = {
325555,
},
["Phased [DNT]"] = {
325559,
342265,
},
["Don't See Summons [DNT]"] = {
325561,
},
["9.0 Ballistenmunition tragen"] = {
325562,
326019,
},
["Unsterblicher Wille"] = {
325563,
325564,
325565,
325568,
325569,
325570,
325572,
326744,
},
["Interact  (Summon Saddle Ready Tauralus)"] = {
325573,
},
["Segen der Winterkönigin"] = {
325582,
326599,
},
["Segen der Königin erwarten"] = {
325583,
},
["Von der Winterkönigin gesegnet"] = {
325585,
},
["Bwonsamdis Wut"] = {
325587,
327891,
330101,
334663,
},
["Beschwören: Gräberbedrohungen"] = {
325588,
345906,
345954,
},
["Verächtlicher Blitz"] = {
325590,
},
["Getreue Wurfspeere"] = {
325591,
327132,
},
["Schattenfragmente"] = {
325593,
325596,
325611,
327125,
335307,
},
["Animabrand"] = {
325595,
},
["Zum Herz des Waldes reisen"] = {
325602,
},
["Widerhallendes Schmettern"] = {
325605,
325632,
},
["Zum Zerfallenen Grat reisen"] = {
325607,
},
["Erinnerung extrahieren"] = {
325609,
329017,
329019,
329021,
334021,
336568,
336571,
336678,
336679,
337132,
337138,
337365,
337366,
337487,
337489,
339387,
339388,
339568,
339569,
339817,
339821,
340372,
340373,
340386,
340387,
},
["[DNT] Mirror Channel"] = {
325610,
325978,
},
["Zum Stillhain reisen"] = {
325614,
345302,
},
["Zu den Ufern des Lebens reisen"] = {
325616,
},
["Zum Abendhain reisen"] = {
325617,
},
["Zum Gormnest reisen"] = {
325618,
},
["Nach Tirna Scithe reisen"] = {
325619,
},
["Zur Ältestenwehr reisen"] = {
325620,
},
["Zum Waldrand reisen"] = {
325621,
},
["[DNT] Ping: DKs Run"] = {
325622,
},
["Chiffre des Rückzugs"] = {
325624,
325848,
334775,
},
["Reise ins Unbekannte"] = {
325626,
325627,
325628,
325629,
325657,
325658,
325660,
325663,
336475,
336480,
343559,
343573,
},
["[DNT] Lysonia Transform"] = {
325630,
332728,
},
["Ping Dead Kyrian"] = {
325633,
344151,
},
["Crystal FX"] = {
325638,
},
["Innerhalb des Rings"] = {
325641,
325668,
325669,
325670,
325671,
325672,
325674,
325675,
325676,
325677,
325678,
325679,
325680,
325681,
325682,
325683,
325685,
325686,
325688,
355203,
},
["[DNT] Janet Transform"] = {
325643,
},
["[DNT] Summon DK A"] = {
325646,
325648,
},
["Kosmischer Kollaps"] = {
325647,
325691,
1234261,
1234263,
1234264,
1234265,
1234269,
1234270,
1234271,
1234273,
1247002,
},
["[DNT] Summon DK B"] = {
325649,
325652,
},
["Conversation - Blightbone Exit"] = {
325650,
},
["Archonischer Resonator"] = {
325651,
325653,
325656,
},
["Conversation - Amarth Approach"] = {
325654,
},
["Einflößerin beschwören"] = {
325655,
},
["Zerschlagene Seele"] = {
325661,
},
["Conversation - Amarth/Xandria Encounter"] = {
325664,
},
["Conversation - Amarth Death"] = {
325666,
},
["Conversation - Zolramus Entrance"] = {
325667,
},
["Cosmetic Sin Removal"] = {
325689,
},
["Conversation - Nalthor Intro"] = {
325690,
},
["Seidennetze"] = {
325692,
},
["Shadowlands - Ambient Sound State - Core"] = {
325693,
},
["Shadowlands - Ambient Sound State - Override Positive"] = {
325695,
},
["Chaosruf"] = {
325696,
325698,
325706,
403382,
408487,
},
["Sünden sammeln"] = {
325700,
},
["[DNT] Summon Flight"] = {
325703,
325712,
},
["Seidenverschießer sammeln"] = {
325707,
},
["Sünde absorbieren"] = {
325708,
325715,
},
["Shadowlands - Ambient Sound State - Override Negative"] = {
325709,
},
["Shadowlands - Ambient Sound State - Nearby Threat"] = {
325710,
},
["[DNT] Drop Combat"] = {
325711,
325746,
},
["Verbleibende Anima"] = {
325713,
325718,
332669,
335552,
339553,
339554,
342281,
},
["Zügelloses Übel"] = {
325717,
325750,
325754,
},
["Combopunkt hinzufügen"] = {
325720,
},
["Seidenschreiter beruhigen"] = {
325722,
326008,
},
["Kosmischer Kunstgriff"] = {
325725,
},
["Animakonflux"] = {
325726,
337263,
},
["Adaptiver Schwarm"] = {
325727,
325733,
325748,
335935,
391888,
391889,
391891,
440342,
446701,
},
["Knochensplittergranate"] = {
325728,
},
["Alle Kristalle ausgelaugt"] = {
325729,
},
["[DNT] Summon Mikanikos"] = {
325730,
},
["Hernes Augenklappe"] = {
325734,
},
["Animabarriere"] = {
325735,
331021,
},
["[DNT] Anima Shield"] = {
325736,
},
["Aktive Wildsamenkapsel"] = {
325739,
},
["[RP ONLY] Cosmetic Transform: Revendreth Statues"] = {
325741,
},
["Samen von Maldraxxus"] = {
325743,
},
["Seide geben"] = {
325744,
326098,
},
["Tablett tragen"] = {
325745,
325824,
325825,
},
["Faction Check (DNT)"] = {
325749,
},
["Summon Mithdran + Stalker (DNT)"] = {
325751,
325753,
},
["Lichtparameter: Skoldushalle"] = {
325755,
},
["Teleport: Die Ewige Terrasse"] = {
325756,
},
["Lichtparameter: Frakturkammern"] = {
325759,
},
["Lichtparameter: Seelenschmieden"] = {
325760,
},
["Lichtparameter: Kaltherzinterstitia"] = {
325761,
},
["Lichtparameter: Mort'regar"] = {
325762,
},
["Lichtparameter: Die Oberen Ebenen"] = {
325766,
},
["Abgefüllte Anima"] = {
325768,
325769,
325774,
325917,
326257,
329620,
331975,
331976,
331977,
331980,
339075,
339555,
339556,
339557,
342280,
},
["Approach [DNT]"] = {
325770,
},
["[DNT] Ping Mikanikos - Cache 01"] = {
325771,
},
["[DNT] Ping Mikanikos - Cache 02"] = {
325772,
},
["Start Oribos Intro Quests"] = {
325773,
},
["Push Oribos Intro Quest"] = {
325775,
},
["Insigne der Armee der Dunkelheit"] = {
325776,
},
["Teleport: Hallen der Sühne"] = {
325777,
348534,
},
["Teleport: Der Fluchwald"] = {
325778,
},
["Kristallgeschosse"] = {
325779,
},
["Teleport: Herrschaftsburg"] = {
325780,
},
["Teleport: Fresserdickicht"] = {
325781,
},
["[DNT] Ping Steward"] = {
325785,
1270496,
},
["Opfergabe hinterlassen"] = {
325786,
},
["Ruhm"] = {
325787,
326068,
353577,
364934,
},
["Anschwellender Zweifel"] = {
325790,
},
["Durch Ehre geschmiedet"] = {
325792,
325794,
325795,
325796,
341517,
341518,
347579,
349965,
349966,
349967,
349968,
349969,
349970,
349971,
354537,
354595,
354596,
354599,
354604,
354606,
354608,
372875,
372876,
372877,
372878,
372879,
372880,
372881,
},
["Phiole des Lichts"] = {
325800,
},
["Phiole des Schmerzes"] = {
325801,
},
["Entfesselter Kosmos"] = {
325807,
},
["Toxische Wolke"] = {
325811,
455885,
455891,
},
["Seide ernten"] = {
325813,
325843,
},
["Summon Tamable Pet (DNT)"] = {
325816,
325817,
},
["[DNT] Cosmetic Spawn State Dead"] = {
325819,
344800,
387851,
398936,
413591,
421412,
421906,
421907,
463462,
},
["Seidenschreiter webt"] = {
325822,
},
["[DNT] Kill Credit: Gain Entry"] = {
325826,
},
["Listenersteller"] = {
325828,
},
["Nekrotische Macht"] = {
325829,
325832,
},
["Bodenloser Kelch"] = {
325830,
325865,
},
["Auf der Liste"] = {
325837,
},
["Zersetzender Blitz"] = {
325844,
},
["Samen von Revendreth"] = {
325845,
},
["Geballte Sünden"] = {
325846,
},
["Frostzustand"] = {
325847,
},
["Last der Sünde"] = {
325851,
},
["List Marker Ping"] = {
325853,
},
["Knochentornado"] = {
325854,
},
["Ätzende Kugel"] = {
325855,
325858,
325921,
325927,
325960,
452818,
1289201,
1289993,
1290338,
},
["Machtfarbe"] = {
325856,
},
["Race Check for Critter (DNT)"] = {
325857,
325945,
},
["Replizierte Anima"] = {
325859,
},
["Send Gossip Event"] = {
325864,
326300,
336505,
},
["Sünde verschlingen"] = {
325866,
326838,
326840,
},
["Schwärmender Stein"] = {
325867,
325870,
},
["[DNT] Cosmetic Spawn State HandsClosed"] = {
325871,
},
["Fluch der Auslöschung"] = {
325872,
325879,
},
["Zellenkettenzug"] = {
325874,
329129,
},
["Mal der Auslöschung"] = {
325876,
},
["Leiche auslaugen"] = {
325880,
},
["Peinerfüllte Schreie"] = {
325881,
325885,
326038,
326042,
},
["Thanikos fliegt weg"] = {
325884,
},
["Nachbeben der Ahnen"] = {
325886,
326062,
326076,
326083,
337446,
343607,
343626,
},
["Strigidium"] = {
325887,
},
["Maldraxxische Macht"] = {
325888,
325889,
},
["Dunkelsichtkugeln"] = {
325890,
},
["Verschlungene Sünde"] = {
325891,
},
["Flag Anima Service [DNT]"] = {
325894,
},
["Anima Pending [DNT]"] = {
325895,
},
["Anima Reward [DNT]"] = {
325896,
},
["Flag Souls Service [DNT]"] = {
325902,
},
["Souls Pending [DNT]"] = {
325903,
},
["Souls Reward [DNT]"] = {
325904,
},
["[DNT] Ping: Calcis Ambush 01"] = {
325905,
},
["[DNT] Ping: Calcis Ambush 02"] = {
325906,
},
["[DNT] Ping: Calcis Ambush 03"] = {
325907,
},
["Geteilte Kognition"] = {
325908,
325936,
},
["Desensibilisiert"] = {
325910,
},
["Mograine ist in der Nähe"] = {
325911,
},
["Trigger Fighting [DNT]"] = {
325918,
},
["Trigger Healing [DNT]"] = {
325919,
},
["Trigger Buffing [DNT]"] = {
325920,
},
["Konzentrierte Anima"] = {
325922,
325923,
326258,
331588,
331589,
331590,
332664,
332665,
332674,
332675,
332676,
342321,
},
["Sünden der Vergangenheit"] = {
325924,
325925,
326036,
326040,
326259,
332494,
332495,
332496,
339609,
339610,
342308,
},
["Kolossfahrzeug beschwören"] = {
325930,
},
["Uneingeschränkte Hybris"] = {
325932,
331935,
},
["Bewegungsunfähig."] = {
325933,
},
["Countdown für die Spriggans"] = {
325944,
325951,
},
["Schleim werfen"] = {
325946,
325947,
326245,
},
["Zur Arena teleportieren"] = {
325949,
325950,
334133,
334134,
351893,
357627,
},
["Picked Up Orb Cosmetics"] = {
325954,
},
["Erinnerung sammeln"] = {
325955,
},
["[DNT] AOE Kill Credit"] = {
325956,
},
["Fahrzeug verlassen erzwingen"] = {
325957,
},
["Schattenhafter Späher"] = {
325958,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
