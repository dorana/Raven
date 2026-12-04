local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "deDE" then return end

local spells = {
["Portaldeckungszauber"] = {
354220,
},
["[DNT] Kill Credit: Plagued Grain Outer"] = {
354224,
},
["Seelenfesseln"] = {
354231,
358865,
1297379,
1307800,
1307803,
},
["Neu schmieden"] = {
354232,
},
["Ritual des Gemetzels"] = {
354240,
354246,
354247,
354248,
354249,
354251,
354254,
},
["Hymne des Zweifels"] = {
354242,
354244,
},
["Gesegneter Blitz"] = {
354250,
372847,
},
["Loyalität entziehen"] = {
354256,
354260,
},
["Schild der Zwietracht"] = {
354261,
},
["Stangenwaffenschlitzen"] = {
354270,
354275,
},
["[DNT] Cancel Counter"] = {
354271,
},
["Beschwören: Zweifelsrufer"] = {
354274,
354286,
363210,
363211,
},
["Segen der rachsüchtigen Seele"] = {
354276,
},
["Phantom befreien"] = {
354282,
354290,
},
["[DNT] Omni Channel Cosmetic"] = {
354287,
},
["Finsteres Miasma"] = {
354288,
354289,
359659,
359660,
},
["Hammering Time (DNT)"] = {
354292,
},
["Tiefen des Todes"] = {
354294,
364855,
},
["Power Hologram (DNT)"] = {
354296,
354300,
},
["talk to Cudgelface Credit [DNT]"] = {
354298,
},
["Dominance Keep Credit [DNT]"] = {
354299,
},
["Zwilling herbeizaubern"] = {
354303,
354304,
354305,
},
["Tanz mit der Gefahr"] = {
354307,
354323,
},
["[DNT] Spawn"] = {
354308,
421593,
468477,
1217720,
1258289,
1321835,
1321836,
},
["[DNT] Holy Cosmetic"] = {
354309,
},
["[DNT] Ping Summons"] = {
354310,
386948,
386953,
407540,
411636,
414734,
},
["Flammentanz"] = {
354311,
354312,
354313,
354314,
354315,
354316,
354317,
354318,
},
["Kahn beschwören"] = {
354324,
},
["Zweifelsrufer"] = {
354325,
363209,
},
["Barge Cosmetic"] = {
354326,
},
["Dominance Keep Credit, Approach 3 RP [DNT]"] = {
354331,
},
["Segen der schelmischen Seele"] = {
354332,
},
["Sündhafte Freuden"] = {
354333,
364854,
},
["Am Haken!"] = {
354334,
},
["Schlundrattenbrut"] = {
354336,
354340,
},
["talk to agitated stoneborn first time Credit [DNT]"] = {
354337,
},
["Ping Revendreth guardians [DNT]"] = {
354338,
},
["Segen der erfrischenden Seele"] = {
354342,
},
["Sanktumdämmerstreitross"] = {
354351,
},
["Seelengebundenes Dämmerstreitross"] = {
354352,
},
["Gefallenes Streitross"] = {
354353,
},
["Hand von Nilganihmaht"] = {
354354,
},
["Hand von Salaranga"] = {
354355,
},
["Bernsteinsplitterfell"] = {
354356,
},
["Blutrotes Splitterfell"] = {
354357,
},
["Finsterpranke"] = {
354358,
},
["Grimmige Klingenschwinge"] = {
354359,
},
["Granatklingenschwinge"] = {
354360,
},
["Dämmerlichtklingenschwinge"] = {
354361,
},
["Wandernde Ardenhirschkuh"] = {
354362,
},
["Finsteres Omen"] = {
354363,
354364,
354365,
354367,
354368,
354369,
354370,
354371,
354372,
357677,
357678,
359326,
},
["Summon Rift (DNT)"] = {
354375,
355219,
},
["Wütende Tritte"] = {
354376,
354407,
},
["Multiboss Summon (DNT)"] = {
354377,
},
["Animadetektor"] = {
354378,
},
["Rift Grow (DNT)"] = {
354379,
354380,
},
["Summon Devourer Boss  (DNT)"] = {
354381,
},
["Spionierende Katze beschwören"] = {
354382,
},
["Vantusrune: Sanktum der Herrschaft"] = {
354383,
354394,
},
["Vantusrune: Der Tarragrue"] = {
354384,
354399,
},
["Vantusrune: Das Auge des Kerkermeisters"] = {
354385,
354398,
},
["Vantusrune: Die Neun"] = {
354386,
354397,
},
["Vantusrune: Überrest von Ner'zhul"] = {
354387,
354396,
},
["Vantusrune: Seelenfetzer Dormazain"] = {
354388,
354395,
},
["Vantusrune: Leidensschmied Raznal"] = {
354389,
354404,
},
["Vantusrune: Wächter der Ersten"] = {
354390,
354403,
},
["Vantusrune: Schicksalsschreiber Roh-Kalo"] = {
354391,
354402,
},
["Vantusrune: Kel'Thuzad"] = {
354392,
354401,
},
["Vantusrune: Sylvanas Windläufer"] = {
354393,
354400,
},
["Korthianische Erinnerung"] = {
354408,
354449,
},
["Fionas Lotsenkatze"] = {
354409,
},
["Vergängliche Schwingen"] = {
354411,
354413,
},
["Anhänger: Spore von Marasmius"] = {
354416,
},
["[DNT] Collected"] = {
354419,
},
["Anhängerin: Ella"] = {
354421,
},
["Anhänger: ELGU - 007"] = {
354422,
},
["Anhänger: ElGu007"] = {
354424,
},
["Anhängerin: Ryuja Schockfaust"] = {
354426,
},
["[DNT] Ping Uther"] = {
354427,
354853,
354854,
},
["Finten und Fallen"] = {
354428,
354491,
},
["Anhängerin: Kinessa die Aufnahmefähige"] = {
354429,
},
["Anhänger: Schankgriffel"] = {
354430,
},
["Anhänger: Lassik Gratkrümmer"] = {
354431,
},
["Phantasmageladen"] = {
354433,
358729,
},
["Sonst setzt's was!"] = {
354434,
354442,
354443,
354445,
354446,
354448,
},
["Aschenes Phylakterium"] = {
354435,
},
["Points Tracking"] = {
354436,
},
["[DNT] Ghost Spawn"] = {
354438,
},
["[DNT] Kill Credit: Scared Citizen Saved"] = {
354456,
},
["Mondbeere unterstützen"] = {
354458,
},
["cancel Assisting Moonberry [DNT]"] = {
354459,
},
["Schlundgebundene Stärke"] = {
354460,
354542,
354565,
},
["Ungehinderte Seele"] = {
354461,
354487,
354564,
},
["Pfad des Mutigen"] = {
354462,
},
["Pfad des Verseuchten"] = {
354463,
},
["Pfad des nebligen Waldes"] = {
354464,
},
["Pfad der sündigen Seele"] = {
354465,
},
["Pfad des Aszendenten"] = {
354466,
},
["Pfad des Unbezwungenen"] = {
354467,
},
["Pfad des listigen Loas"] = {
354468,
},
["Pfad des Steinwächters"] = {
354469,
},
["Toxische Offensive"] = {
354473,
364928,
},
["Drachenrettung"] = {
354474,
},
["Despawn Summons: Maw Assault [DNT]"] = {
354477,
},
["Beeindruckende Größe"] = {
354478,
354550,
354905,
},
["Portal ins Unbekannte"] = {
354480,
354551,
354906,
354969,
354971,
404014,
404043,
404249,
404251,
},
["Inneres Kind"] = {
354481,
354546,
354902,
354909,
354910,
354911,
354912,
354913,
354914,
354915,
354916,
354917,
354919,
354920,
354922,
354924,
354940,
354941,
354942,
354943,
354944,
354945,
354946,
354947,
354948,
354949,
354950,
354951,
354952,
354953,
354954,
354955,
354956,
354957,
354958,
354959,
354960,
354961,
354962,
355522,
404224,
404226,
473138,
1273334,
1273335,
},
["Abendgarderobe erwünscht"] = {
354482,
354552,
354903,
355338,
355339,
355520,
355521,
358600,
},
["Spektraler Assassine"] = {
354483,
354543,
354566,
355328,
},
["[DND] Gossip Trigger"] = {
354485,
354502,
354504,
},
["Folternder Hieb"] = {
354490,
},
["Emergency Hook Display (DNT)"] = {
354499,
},
["Explodierende Seele"] = {
354511,
},
["Activate Energy Core Area Denial"] = {
354520,
},
["In die Schatten begeben"] = {
354530,
},
["[DNT] Protection"] = {
354536,
},
["Eulkinadept"] = {
354541,
357745,
},
["Rune der Herrschaft"] = {
354544,
356871,
365147,
365150,
365151,
},
["Schlafnebel"] = {
354545,
354556,
},
["Kraft der Herrschaft"] = {
354553,
},
["Animaschatz"] = {
354558,
354559,
354562,
354908,
354965,
},
["Beschwören: Frontkämpfer"] = {
354560,
354561,
},
["Tüchtiger Trank"] = {
354569,
},
["Tüchtige Tränke"] = {
354570,
},
["Abfall werfen"] = {
354572,
},
["Vorzeitiger Abgang"] = {
354578,
354581,
354582,
},
["Erinnerungen an sonnigere Zeiten"] = {
354583,
},
["Abbrechen: Frontkämpfer beschwören"] = {
354585,
},
["Zeremonie des Hasses"] = {
354586,
354594,
354597,
354615,
354617,
354619,
},
["Greifende Wurzeln"] = {
354587,
354588,
},
["Receive Relic Fragment (DNT)"] = {
354593,
},
["[DNT] Ride Vehicle Bunny"] = {
354598,
},
["Fallengelassener Seelenkerker"] = {
354601,
354651,
354652,
354803,
354813,
354814,
354817,
354818,
354819,
354820,
},
["[DNT] Uther Death Vehicle"] = {
354602,
},
["Knochen befragen"] = {
354603,
},
["[DNT] Uther Death"] = {
354605,
354609,
358886,
},
["Cancel Constume Auras"] = {
354612,
},
["Jagd mit Khaliiq abbrechen"] = {
354613,
},
["Kriecherhinterhalt"] = {
354614,
},
["[DNT] Ping Arthas"] = {
354630,
357845,
},
["Zustellschiffsunfall"] = {
354633,
},
["[DNT] Fight Arthas Aura"] = {
354641,
},
["Gormgas"] = {
354643,
354646,
},
["Zersplitterte Elemente"] = {
354647,
354648,
364736,
},
["Delivery Ship Crash And Summon"] = {
354650,
},
["Verseuchte Essenz"] = {
354653,
},
["Hainschutz"] = {
354654,
354704,
354789,
},
["Broker Boat Wake Effects"] = {
354655,
},
["Broker Boat Dissolve Out"] = {
354657,
},
["Verseuchte Detonation"] = {
354659,
},
["Runecarver - Memory Version Cosmetic (DNT)"] = {
354660,
},
["Ablenkendes Trugbild"] = {
354661,
354665,
354669,
354670,
354673,
354689,
},
["Sentinel Conversation [DNT]"] = {
354662,
},
["Construct Conversation [DNT]"] = {
354664,
},
["Crusher Conversation [DNT]"] = {
354671,
},
["Giant Conversation [DNT]"] = {
354672,
},
["Ablenkendes Trugbild: Teleport"] = {
354674,
},
["Ermächtigte Hüpfer"] = {
354675,
354698,
},
["Ermächtigter Blitz"] = {
354677,
354690,
357263,
},
["Blütenexplosion"] = {
354681,
354885,
473919,
},
["Hide Rune (DNT)"] = {
354685,
},
["[DNT] Kill Credit: Meet Adrestes"] = {
354687,
},
["[DNT] Play RTC: TOD - Temple of Devotion"] = {
354688,
},
["Devourer Rift (DNT)"] = {
354691,
},
["Bleiche Knochenflöte"] = {
354692,
354800,
},
["Area Trigger: Draven Flight [DNT]"] = {
354699,
354700,
},
["Toss Relic (DNT)"] = {
354702,
},
["Gehorsam"] = {
354703,
364927,
},
["Essenzschild"] = {
354705,
},
["Ermächtigter Mut"] = {
354707,
354722,
},
["Ermächtigte Regeneration"] = {
354708,
354725,
},
["Ermächtigtes Phantasma"] = {
354709,
354727,
},
["Rare Boss Check (DNT)"] = {
354710,
},
["Pfad des Helden"] = {
354714,
354715,
354716,
354717,
354718,
354719,
354720,
354721,
367414,
373196,
373263,
373275,
393246,
393258,
393263,
393268,
393274,
393277,
393280,
393285,
393765,
393767,
410072,
410076,
410079,
410081,
424145,
424154,
424164,
424168,
424189,
424199,
440846,
445429,
445430,
445432,
445433,
445437,
445438,
445446,
445447,
445448,
445449,
467547,
467552,
1216783,
1226483,
1239156,
1254401,
1254553,
1254556,
1254558,
1254560,
1254564,
1254574,
1256166,
1286802,
1286805,
1286808,
1286810,
1286813,
1286829,
1286832,
},
["Niya: Hold Tea + Gorm [DNT]"] = {
354734,
},
["Verwandlung von Nilganihmaht"] = {
354735,
},
["Im Dienst"] = {
354736,
},
["Cancel Activate Energy Core Area Denial"] = {
354737,
},
["Im Zwischenraum verloren"] = {
354739,
354740,
},
["Strahlungsfeld"] = {
354741,
},
["Zwinki"] = {
354743,
},
["Gesamte Forschung"] = {
354744,
},
["Fragmentaufdeckung"] = {
354745,
},
["Kugel der Selbstauffüllung"] = {
354746,
},
["Verwandlung: Flinky IV"] = {
354758,
},
["Poröser Zuckerkiesel"] = {
354759,
354768,
},
["Betäubungskreisel"] = {
354762,
},
["Zwielichttee"] = {
354764,
},
["Knochenmehlbrot"] = {
354766,
},
["Bluup befehligen"] = {
354773,
},
["Kleiner Panzerschock"] = {
354775,
},
["Portalsturmanordnung"] = {
354776,
354786,
354824,
},
["Der Riss"] = {
354778,
354779,
},
["Bluupbegleiter"] = {
354781,
},
["Relikte abgeben"] = {
354782,
355904,
357844,
392862,
},
["[DNT] Summon Bloop"] = {
354783,
354785,
},
["[DNT] Test Sound - Cry Emote Sound"] = {
354784,
},
["Reliktjäger der Schattenlande"] = {
354790,
},
["Ein Auge für Anima"] = {
354792,
},
["Reparierter Rissstein"] = {
354795,
},
["Bleiche Orakelknochen"] = {
354797,
},
["Versiegelter Herrschaftskäfig"] = {
354804,
},
["Schlundrissdeckung"] = {
354807,
},
["Prismatisches Licht"] = {
354808,
},
["Ermächtigte Schnelligkeit"] = {
354809,
354810,
354811,
},
["Ablenkendes Trugbild: Verlangsamung"] = {
354812,
},
["Alte Verwandlung"] = {
354816,
},
["Lichverwandlung"] = {
354822,
},
["Saat der Vermehrung"] = {
354823,
},
["Kiste der Zahllosen Dinge halten"] = {
354828,
},
["[DNT] Picked Up"] = {
354833,
},
["[DNT] Screen Effect"] = {
354834,
},
["[DNT] Note Break"] = {
354836,
},
["Schallende Klarheit"] = {
354837,
364925,
381622,
},
["Rissverschleiert"] = {
354840,
355763,
},
["Durch den Schleier"] = {
354841,
},
["Aus dem Riss entfliehen"] = {
354842,
},
["Ausdauernder Raufbold"] = {
354843,
354844,
354845,
354847,
},
["Knockback 500 Charge"] = {
354846,
},
["Kiste der Zahllosen Dinge"] = {
354850,
},
["[DNT] Cancel Ride"] = {
354855,
},
["[DNT] Any Identity"] = {
354856,
},
["Überwachungsstrahl"] = {
354858,
},
["[DNT] Kneel and Guard Stand"] = {
354861,
},
["Ein Sprung in der Rüstung"] = {
354868,
},
["[DNT] Summon Ooz"] = {
354869,
354871,
},
["Riss durchqueren"] = {
354870,
1216723,
},
["Witwenexplosion"] = {
354873,
354882,
},
["[DNT] Threaten Steward"] = {
354874,
354891,
},
["Ruhmexplosion"] = {
354875,
354881,
},
["Schleimi befehligen"] = {
354876,
},
["Markexplosion"] = {
354877,
354880,
},
["Schleimibegleiter"] = {
354879,
},
["Chaosriss: Schatten"] = {
354883,
},
["Bereich für zusätzlichen Aktionsbutton"] = {
354886,
},
["Anima-lische Leine"] = {
354888,
355184,
},
["Schattenkrone"] = {
354892,
},
["Schweben wie ein Schmetterling"] = {
354897,
},
["Flammenaxt"] = {
354898,
354899,
},
["Spaltendes Zerschmettern"] = {
354904,
},
["Glyphe der Desintegration"] = {
354932,
355020,
},
["Eiskalte Splitter"] = {
354933,
354934,
354935,
},
["Kometenbeschuss"] = {
354936,
354937,
354938,
},
["Postraumtürexplosion"] = {
354939,
},
["[DNT] Vignette Elevator Up"] = {
354963,
},
["Runische Affinität"] = {
354964,
357113,
},
["Portal nach Irgendwo"] = {
354972,
354973,
354974,
354975,
354976,
354977,
354978,
354979,
354980,
354981,
354982,
354983,
354984,
354985,
354986,
354987,
354988,
354989,
354990,
354991,
354992,
354993,
354994,
354995,
354996,
354997,
354998,
354999,
355000,
355001,
355002,
355003,
355004,
355005,
355006,
355007,
355008,
355009,
355010,
355011,
355012,
355013,
},
["Abgetrenntes Schicksal"] = {
355014,
},
["Stealth and Invisibility Detection with Circle 1.0 [DNT]"] = {
355015,
},
["Stealth and Invisibility Detection with Circle 4.2 [DNT]"] = {
355016,
},
["[DNT] Shuriken Blitz Visuals"] = {
355018,
355019,
},
["[DNT] Aura Stun Upper With FX"] = {
355021,
},
["Quest Tracker Spore of Marasmius"] = {
355022,
},
["Funke der Einsicht"] = {
355023,
355044,
377099,
},
["Fallschaden verhindern"] = {
355024,
},
["Quest Tracker Ella"] = {
355027,
},
["Quest Tracker ELGU - 007"] = {
355029,
},
["Quest Tracker Kiaranyka"] = {
355030,
},
["Quest Tracker Kinessa the Absorbent"] = {
355032,
},
["Quest Tracker Ryuja Shockfist"] = {
355039,
},
["Quest Tracker Lassik Spinebender"] = {
355041,
},
["Quest Tracker Steadyhands"] = {
355043,
},
["Abgehärtet"] = {
355047,
},
["Schrei von Mrrggllrrgg"] = {
355057,
},
["Akustische Unterdrückung"] = {
355065,
355068,
},
["Todesmal"] = {
355070,
360194,
470679,
1248010,
},
["Konzentration des Hüters"] = {
355071,
},
["Schmerzschlag"] = {
355072,
},
["Zermürbende Agonie"] = {
355074,
355077,
356050,
},
["Credits 01"] = {
355076,
},
["Credits 02"] = {
355079,
},
["Credits 03"] = {
355081,
},
["Feiner Klingenschwingenstachel"] = {
355085,
},
["Teleport: Mirror to Maw [DNT]"] = {
355089,
},
["Aegis der Dunkelheit"] = {
355090,
},
["[DNT] Create Spike Grid"] = {
355097,
},
["Göttliche Resonanz"] = {
355098,
355455,
356890,
364724,
367662,
384027,
384028,
384029,
384030,
386730,
386731,
386732,
386738,
387893,
387895,
387896,
1266308,
},
["Pflichtgebundener Hammer"] = {
355099,
364719,
367664,
},
["Jahreszeiten der Fülle"] = {
355100,
355949,
364715,
367665,
},
["Blumen verteilen"] = {
355101,
355162,
355164,
355200,
},
["Duftende Blumen verteilen"] = {
355102,
355161,
},
["flower dummy spell [DNT]"] = {
355103,
},
["[DNT] Spikes Despawn"] = {
355106,
},
["[DNT] Spike Pattern Start"] = {
355108,
},
["[DNT] Spikes Up Anim"] = {
355109,
},
["[DNT] Spike Up Anim"] = {
355111,
355528,
355529,
355530,
},
["Zo'phex' Energieleiste"] = {
355115,
},
["Beschwören: Kyrianer"] = {
355116,
355117,
},
["Mrrggrrglrrlrs Sprung"] = {
355118,
355121,
},
["Beschwörung abbrechen: Kyrianer"] = {
355120,
},
["Sentinel Creature Visuals"] = {
355122,
},
["Kräftigendes Fischstäbchen"] = {
355132,
},
["Laufschmettern"] = {
355134,
355186,
},
["Rammkraft"] = {
355135,
},
["Effizienter Plünderer"] = {
355141,
355146,
355149,
356366,
356370,
356455,
},
["Kampfbereichsgrenze"] = {
355142,
355143,
355144,
},
["Fischkräftigung"] = {
355147,
},
["Hüterdrohne erschaffen"] = {
355150,
},
["[DNT] So'leah Power Play"] = {
355156,
358961,
359002,
},
["[DNT] Rededication"] = {
355158,
355160,
},
["Poröse Steinstatue"] = {
355159,
355187,
},
["Cancel Override Aura"] = {
355168,
},
["Würdige Val'kyrherausforderin"] = {
355170,
},
["[DNT] REUSE ME [MTMM]"] = {
355171,
},
["Verdunkelte Steinstatue"] = {
355175,
355189,
},
["Verletzten tragen"] = {
355176,
},
["Schleierstoffhandtuch"] = {
355183,
},
["Heruntergefallenes Nest"] = {
355185,
},
["Teleport: Mirror to Sinfall [DNT]"] = {
355190,
},
["Alles abbrechen"] = {
355191,
355255,
355314,
364579,
431167,
448622,
},
["Test Weather"] = {
355196,
},
["Blumen tragen"] = {
355197,
},
["Ritualöle der Fae tragen"] = {
355198,
},
["Räucherwerk der Fae tragen"] = {
355199,
},
["Cancel flower carrying Aura"] = {
355201,
},
["In den Schlund reisen"] = {
355204,
},
["Öl platzieren"] = {
355205,
},
["Öle tragen abbrechen"] = {
355206,
},
["Drachenrettung, beschworener Zauber"] = {
355208,
},
["Teleport: Gateway to Maw [DNT]"] = {
355209,
},
["Gateway: Maw Visuals [DNT]"] = {
355210,
},
["Teleport: Gateway to Elysian Hold [DNT]"] = {
355211,
},
["Wieselndes Leckerli"] = {
355215,
355271,
355354,
},
["Send Event: Fly to Necropolis [DNT]"] = {
355217,
},
["Verstärkt: Anhänger von Klontzas"] = {
355220,
355237,
355239,
363216,
363217,
},
["Schlingentzug"] = {
355222,
355247,
},
["Summon Maw Boss  (DNT)"] = {
355223,
},
["Geringe Geistunterjochung"] = {
355224,
},
["Geringe Essenzunterjochung"] = {
355226,
},
["Arm Walk Anim Replacement"] = {
355229,
},
["Geringe Seelenunterjochung"] = {
355230,
},
["Verachtung und Zorn"] = {
355232,
},
["Instabiler Kugelfisch"] = {
355234,
355420,
},
["Verachtende Vernichtung"] = {
355246,
},
["Freund"] = {
355248,
},
["Animaübersättigt"] = {
355249,
355258,
355259,
356471,
},
["Tormentors EOTJ Trigger"] = {
355253,
},
["[DNT] Portal Teleport Tazavesh"] = {
355260,
357783,
},
["Erfolg bereit"] = {
355266,
},
["Paketschmettern"] = {
355267,
355268,
},
["Entdeckter Schatz"] = {
355279,
355286,
355292,
},
["[DNT] Portal Network Area Trigger Aura"] = {
355285,
},
["Drachenrettung, Beschwörung"] = {
355287,
},
["Zurückhaltende Ketten"] = {
355296,
},
["Endlose Pflicht"] = {
355298,
356511,
356526,
356535,
359045,
},
["Ketteneruption"] = {
355299,
355300,
355302,
366818,
366821,
},
["Relikt der Eisigen Weiten"] = {
355301,
},
["Ruf des Frostfürsten"] = {
355303,
},
["Spektrale Katze"] = {
355304,
356134,
356140,
358247,
358716,
},
["Zudringliche Voraussicht"] = {
355305,
355984,
355985,
},
["Schicksal zurückspulen"] = {
355309,
357247,
357252,
357581,
357629,
358715,
368205,
368206,
},
["Räucherwerk tragen abbrechen"] = {
355310,
},
["REUSE ME - UNUSED SPELL"] = {
355311,
},
["Verbotene Nekromantie"] = {
355312,
356212,
356213,
1232556,
},
["Titanische Okulardrüse"] = {
355313,
},
["Annhyldes Aegis"] = {
355316,
358712,
359152,
},
["[DND] Exit Vehicle - 01 - Update Zone Auras, Phase Shift, Combat Removal"] = {
355317,
357964,
},
["Eine Stimme im Dunklen"] = {
355319,
357184,
357237,
357249,
357491,
357493,
357494,
357569,
357577,
},
["Kanonenlogik der Stundenglas"] = {
355320,
},
["Gequälte Einsicht"] = {
355321,
356326,
356334,
},
["Kanonen der Stundenglas"] = {
355322,
},
["Karaffe des endlosen Heulens"] = {
355323,
},
["Streckbankfragment des Peinigers"] = {
355324,
},
["RP Exclusion Aura"] = {
355325,
},
["Cancel RP Exclusion Aura"] = {
355326,
},
["Schwarzseelenzwinge"] = {
355327,
357558,
},
["Reaktive Verteidigungsmatrix"] = {
355329,
356813,
356857,
356868,
},
["Stonewright RP Exclusion Aura"] = {
355330,
},
["Geborgener Fusionsverstärker"] = {
355333,
},
["Cancel Stonewright RP Exclusion Aura"] = {
355334,
},
["LJS test"] = {
355337,
},
["[DNT] Make Player a Vehicle"] = {
355340,
},
["[DNT] Visuals"] = {
355342,
},
["[DNT] Instrument Periodic Check Self"] = {
355343,
},
["[DNT] Teleport Home"] = {
355344,
},
["Essenzriss"] = {
355349,
355350,
355351,
355353,
355355,
366326,
366328,
366329,
396854,
422559,
},
["Titanische Energie"] = {
355356,
381820,
381826,
381838,
381865,
385707,
404440,
},
["Ready for Finale [DNT]"] = {
355359,
},
["Runische Rückkopplung"] = {
355360,
356796,
},
["Überladende Kraft"] = {
355361,
355362,
355364,
},
["[DNT] Combat Phase"] = {
355372,
417425,
424857,
},
["Geplünderte S.E.L.F.I.E.-Kamera"] = {
355379,
355382,
},
["Essenzverbindung"] = {
355380,
355381,
413608,
413610,
415184,
},
["[DNT] Tazavesh Portal Gossip Selector: Mailroom"] = {
355385,
},
["Kollabierende Essenz"] = {
355393,
355394,
355395,
355396,
},
["[DNT] Kalisthene Name Change"] = {
355401,
355402,
},
["[DNT] Teleport to Seat of the Archon"] = {
355403,
},
["[DNT] Kill Credit: Ceremony Attended"] = {
355404,
},
["[DNT] Play RTC: BPA - Bastion Paragon Adrestes"] = {
355405,
},
["Ermächtigter Flug"] = {
355408,
356167,
1285035,
1285037,
1285040,
},
["[DNT] Tutorial Message"] = {
355409,
384698,
},
["[DNT] Remove Crowd Meter"] = {
355410,
},
["[DNT] Tazavesh Portal Gossip Selector: Speakeasy"] = {
355411,
},
["[DNT] Tazavesh Portal Gossip Selector: Elevator"] = {
355412,
},
["[DNT] Tazavesh Portal Gossip Selector: Menagerie"] = {
355413,
},
["[DNT] Tazavesh Portal Gossip Selector: So'leah"] = {
355414,
},
["Scharfes Fell"] = {
355415,
355416,
356444,
356445,
},
["Empower Area (9.1 ch6 Ritual) [DNT]"] = {
355421,
},
["Night Warrior Ritual Beams [ DNT]"] = {
355424,
355523,
357482,
357483,
357656,
},
["Seelenschnelligkeit"] = {
355425,
358686,
358991,
},
["Blitzblindheit!"] = {
355427,
},
["Schlundgebundene Schäkel"] = {
355428,
355441,
357843,
},
["Gezeitenstampfen"] = {
355429,
},
["Unterdrückungsfunke"] = {
355437,
355438,
355439,
355440,
356479,
},
["Heilender Schlag"] = {
355444,
355445,
},
["Strahlende Glut"] = {
355447,
364722,
367663,
1258426,
},
["Play RTC Scene [DNT]"] = {
355448,
},
["Winter Queen Dissolve Out"] = {
355452,
389586,
},
["Belebendes Phantasma"] = {
355457,
},
["Paktkapitel 2 überspringen - Torghast"] = {
355460,
},
["Reliktblick"] = {
355462,
359210,
359211,
},
["Spektralwurfspeer"] = {
355467,
},
["Maw Rift (DNT)"] = {
355468,
},
["Schockminen"] = {
355473,
355474,
355475,
355476,
1244211,
1244212,
},
["Energietritt"] = {
355477,
},
["Dringende Nachricht aus dem Ardenwald"] = {
355481,
355482,
355483,
355484,
355497,
355498,
},
["Ausdauernde Seelen"] = {
355485,
},
["Ermächtigte Meisterschaft"] = {
355486,
},
["Waffenmatrix"] = {
355493,
},
["Credit - Worthy Val'kyr Chosen [DNT]"] = {
355494,
},
["Stilvoll fallen!"] = {
355499,
355503,
},
["Schocklichtbarriere"] = {
355500,
355501,
355502,
},
["Schattenstahlketten"] = {
355504,
355505,
355506,
355518,
355524,
356847,
357721,
357740,
},
["Battling EOTJ (DNT)"] = {
355510,
},
["Neuausrichtungspuffer"] = {
355511,
355572,
355601,
355604,
355607,
355672,
},
["Cancel Everything [DNT]"] = {
355512,
368807,
368808,
419155,
463682,
1217968,
1218484,
1240762,
1245859,
1254255,
1255684,
1256895,
1256922,
1279797,
1282506,
1282774,
},
["Unterdrückungsprotokoll: 6"] = {
355513,
355514,
355515,
355516,
355517,
355679,
},
["Fortschrittsquests zur Geschichte von Torghast überspringen"] = {
355519,
},
["Waffe schmieden"] = {
355525,
358922,
359081,
359201,
457664,
},
["Auf Boden springen"] = {
355533,
359091,
359099,
},
["Schattenstahlglut"] = {
355534,
355535,
357716,
357755,
357936,
359116,
},
["Schattenstahlschrecken beschwören"] = {
355536,
},
["Schildpanzer"] = {
355538,
355539,
},
["Aasschmettern"] = {
355542,
},
["Festsetzungsmatrix"] = {
355543,
355557,
355565,
},
["Archiv der Geheimnisse"] = {
355547,
},
["Chaotischer Feuerbrand"] = {
355548,
},
["Ping Kyrian"] = {
355549,
},
["Archiv der Geheimnisse abbrechen"] = {
355552,
},
["Schlummerschwarm"] = {
355562,
355563,
355564,
358802,
},
["Unfokussierte Mattigkeit"] = {
355566,
},
["Äquinoktium"] = {
355567,
},
["Kreuzaxt"] = {
355568,
355571,
355573,
356459,
359034,
},
["Präzisionsfokus"] = {
355569,
},
["Schlundleutnantserschaffungszauber"] = {
355570,
},
["Maw Lieutenant A Interact Condition Aura"] = {
355574,
},
["Paktkapitel 3 überspringen - Der Blick in die Dunkelheit"] = {
355576,
},
["Statisches Feldtotem"] = {
355580,
},
["Vergessene Feder"] = {
355582,
},
["[DNT] Duel Sequence"] = {
355593,
},
["Das Adamantgewölbe"] = {
355600,
},
["Fusionsverstärkung"] = {
355605,
},
["Animaboni entfernen"] = {
355606,
},
["Ei platzieren"] = {
355610,
355612,
},
["Ei platziert"] = {
355611,
},
["Quälende Reichweite"] = {
355613,
},
["Relikte tragen"] = {
355616,
},
["Reliktexplosion"] = {
355617,
355618,
},
["Azurstoß"] = {
355627,
362969,
430844,
1237211,
},
["Windschleier"] = {
355630,
355634,
},
["Phalanxfeld"] = {
355640,
},
["Hyperlichtsalve"] = {
355642,
355643,
355644,
366938,
},
["Schockspeer"] = {
355645,
},
["Zovaals Tresorkette"] = {
355647,
355650,
355651,
355661,
355671,
355685,
355687,
355750,
355751,
356113,
398098,
},
["Auction Rename Spawn Spell"] = {
355662,
},
["Unbewegliche Eisenstampfer"] = {
355665,
},
["Unbeirrbare Sandalen"] = {
355667,
},
["Klingenschwinge beschwören"] = {
355669,
},
["Ausbildungsrapier"] = {
355677,
},
["Rissschrei"] = {
355682,
},
["[DND] Exit Vehicle - 02 - Teleport"] = {
355684,
357966,
},
["Exit the Rift [DNT]"] = {
355692,
},
["Präzisionsangriff"] = {
355693,
355730,
355744,
},
["Stechende Aschewolke"] = {
355694,
355770,
356606,
},
["Seelenschmiedeflammen"] = {
355707,
355709,
},
["Unterkühlende Präsenz"] = {
355710,
355711,
375825,
382036,
396207,
396212,
},
["Splitter von Bek"] = {
355721,
},
["Splitter von Jas"] = {
355731,
},
["Seele schmelzen"] = {
355732,
},
["Splitter von Rev"] = {
355739,
},
["Splitter von Cor"] = {
355741,
},
["Splitter von Kyr"] = {
355743,
},
["Splitter von Tel"] = {
355748,
},
["Runische Vorherrschaft"] = {
355752,
},
["Splitter von Dyz"] = {
355755,
},
["Splitter von Oth"] = {
355757,
},
["Statue zerstören"] = {
355758,
},
["Gefrorenes Herz"] = {
355759,
},
["Kiste mit rasselnden Ketten"] = {
355760,
},
["Splitter von Zed"] = {
355766,
},
["[DNT] Teleport to Elysian Hold"] = {
355777,
},
["Doppelklingensichel"] = {
355778,
355787,
355788,
356461,
359036,
},
["Kraftmultiplikation"] = {
355783,
},
["[DNT] Send Event <Points> On Enter Combat"] = {
355784,
},
["Geschwärzte Rüstung"] = {
355786,
358988,
},
["Rissstarren"] = {
355795,
},
["Rissschmettern"] = {
355799,
},
["Zermürbende Folter"] = {
355805,
},
["[DNT] Counter"] = {
355807,
355818,
458396,
},
["[DNT] Death Gate Visual"] = {
355809,
},
["Restexplosion"] = {
355810,
},
["Zweifelsohne"] = {
355812,
355813,
355815,
},
["Test Random Conversations (DNT)"] = {
355816,
},
["Ungezügelter Ausbruch"] = {
355820,
},
["Verschlingerhinterhalt"] = {
355824,
},
["Ausfall"] = {
355834,
368644,
368646,
378934,
},
["[DNT] Rapier Override"] = {
355837,
},
["Dead Drop Quest Cleanup"] = {
355852,
},
["Stage 2 Started [DNT]"] = {
355856,
},
["Stage 3 Started [DNT]"] = {
355857,
},
["[DNT] Perfect Repost"] = {
355863,
},
["Krelvas Entschlossenheit"] = {
355864,
},
["[DNT] Repost Cover"] = {
355865,
},
["Lakai beschwören"] = {
355870,
356619,
},
["[DNT] Ping: Site Au Event Start"] = {
355871,
},
["Hammer des Wächters"] = {
355872,
},
["[DNT] Perfect Lunge"] = {
355873,
},
["[DNT] Lunge Cover"] = {
355874,
},
["Lakai opfern"] = {
355876,
},
["Tjost des Herolds"] = {
355881,
},
["Adamantgewölbe geöffnet"] = {
355884,
},
["Anims: ReadyUnarmed-> FlyReadyUnarmed"] = {
355885,
},
["Blick der Agonie"] = {
355886,
364827,
},
["Hartlichtbaton"] = {
355888,
355889,
355963,
355964,
},
["Loderndes Gemetzel"] = {
355890,
355892,
364825,
},
["[DNT] Teleport Out"] = {
355895,
},
["Metallurgische Verbesserung"] = {
355896,
},
["Innerer Schatten"] = {
355898,
},
["Störgranate"] = {
355899,
355900,
355902,
355903,
355969,
355970,
355971,
355974,
364443,
364444,
364445,
1236971,
1236981,
1240577,
1240579,
1240581,
},
["Quelle der Qual"] = {
355907,
355908,
355910,
},
["Neruberhinterhalt"] = {
355912,
355933,
},
["Glyphe der Bändigung"] = {
355915,
},
["Edikt eines Ernters"] = {
355920,
},
["Sturm der Schmerzbringerin"] = {
355928,
355929,
355931,
},
["Funkenbrand"] = {
355930,
1276485,
},
["Hartlichtbarriere"] = {
355934,
364422,
366185,
366186,
},
["Traumatem"] = {
355936,
355941,
363922,
376788,
382614,
400943,
423808,
},
["Erderschütternder Sprung"] = {
355938,
355981,
387659,
387675,
387681,
387720,
387737,
393807,
},
["Zermürbendes Verhör"] = {
355939,
},
["Explosive Schlundsphäre"] = {
355947,
},
["Persönliche Kugelfessel"] = {
355953,
355954,
355955,
355967,
},
["Boshaftigkeit"] = {
355960,
355962,
355968,
1304459,
1311537,
1311539,
1311540,
1312662,
},
["Verbleibende Boshaftigkeit"] = {
355965,
},
["Todessichtinfusion"] = {
355975,
358548,
358549,
},
["Schlundverschmolzene Kugeln"] = {
355976,
355977,
355978,
355979,
},
["Refraktionsschild"] = {
355980,
356549,
},
["[DNT] Expelling Force"] = {
355983,
},
["Blitzende Eruption"] = {
355986,
},
["[DNT] Credit: O'ara"] = {
355988,
},
["Ping - Zovaal's Vault"] = {
355990,
},
["Dämonischer Schwur"] = {
355996,
364826,
},
["Schneidstrahl"] = {
355998,
356001,
356003,
356011,
},
["Cutter Beam Creature Visual"] = {
356000,
},
["Renathals Auftritt"] = {
356002,
},
["Artefaktüberladung"] = {
356006,
356007,
356008,
356012,
356146,
},
["Einlullende Pfeile"] = {
356015,
356016,
},
["Kugel des Terrors"] = {
356022,
356023,
},
["Unheilvoller Stoß"] = {
356025,
356026,
356027,
356028,
},
["Elendig"] = {
356032,
356033,
},
["Delay: Cleanup Spawns [DNT]"] = {
356034,
},
["[DND] Make Cat Go"] = {
356036,
356038,
},
["[DND] Make Cat Go 3"] = {
356040,
},
["RP Chat Bubble on Shandris"] = {
356045,
},
["[DNT] Devourer Beam"] = {
356048,
},
["Repairing [DNT]"] = {
356049,
},
["Spiondetektor"] = {
356054,
},
["Shandris/Tyrande RP Heard"] = {
356055,
},
["Cosmetic Shopping!"] = {
356056,
356057,
356058,
356059,
356060,
356061,
},
["[DNT] Ping: Run to Cradle Door"] = {
356069,
},
["Schemen rufen"] = {
356071,
356072,
},
["Explosives Bombardement"] = {
356078,
356080,
356081,
},
["[DNT] Pre-trash highlight"] = {
356079,
},
["[DNT] Start Recipe Convo"] = {
356082,
},
["[DNT] Credit: Information Found"] = {
356083,
},
["Inneres Licht und innerer Schatten"] = {
356085,
},
["Spawn Enemy [DNT]"] = {
356086,
356681,
},
["Summon Enemy [DNT]"] = {
356087,
356682,
},
["Broker Energy Shield Cosmetic"] = {
356089,
},
["Threat Neutralization Stalker Cosmetics"] = {
356091,
},
["Energieabsorption"] = {
356093,
},
["Verderbte Munition"] = {
356094,
356095,
356096,
356097,
356123,
},
["Schwerfälliges Stampfen"] = {
356099,
1285498,
},
["Threat Neutralization Empty Dummy"] = {
356102,
},
["Entbehrlicher Lakai"] = {
356104,
},
["Lakaien beschwören"] = {
356106,
},
["Lakaien destabilisieren"] = {
356107,
},
["Lakai detonieren"] = {
356108,
},
["Drachenbegleiter"] = {
356114,
359744,
359791,
359973,
360324,
360325,
},
["[DNT] Hub RP"] = {
356116,
},
["[DNT] Cancel Hub RP"] = {
356117,
},
["Instrument Being Played [DNT]"] = {
356118,
},
["Play Harp [DNT]"] = {
356119,
},
["Play Drum [DNT]"] = {
356120,
},
["Play Horn [DNT]"] = {
356121,
},
["Musik machen"] = {
356122,
},
["PTR - Nekrolord werden"] = {
356124,
},
["PTR - Venthyr werden"] = {
356126,
},
["PTR - Kyrianer werden"] = {
356127,
},
["PTR - Nachtfae werden"] = {
356128,
},
["Verlockt"] = {
356129,
},
["Wilderling Chains [DNT]"] = {
356131,
},
["Supersaisonbier"] = {
356133,
},
["Spektrale Berührung"] = {
356136,
356143,
356184,
},
["Wildling zähmen"] = {
356137,
},
["Lanze ermächtigen"] = {
356139,
},
["Phase 2 Trigger Hardmode"] = {
356144,
},
["Phase 3 Trigger Hardmode"] = {
356145,
},
["[DND] Clone Player"] = {
356147,
357980,
412432,
469067,
1282515,
},
["Need [DNT]"] = {
356148,
},
["[DND] Clone Player Hit by Spin"] = {
356149,
},
["Fortschritt zur Geschichte von Torghast überspringen - Reserve"] = {
356150,
},
["Roll For Relic Drop (DNT)"] = {
356152,
359109,
},
["Progress [DNT]"] = {
356153,
416763,
},
["Schwertwurf"] = {
356154,
356157,
356162,
356163,
356165,
368661,
},
["RP Chat Bubble on Darion"] = {
356155,
},
["Mograines RP Heard"] = {
356156,
},
["Entweihendes Schmettern"] = {
356158,
356159,
356160,
356183,
},
["[DND] Exit Vehicle - 03 - Player Clone Clean Up"] = {
356161,
357984,
},
["Hot Streak [DNT]"] = {
356166,
},
["Remove 1 Stack: Progress (Ping Clones+Summon) [DNT]"] = {
356168,
},
["Schwerfälliges Brüllen"] = {
356169,
},
["Game Won: Ping Summons [DNT]"] = {
356170,
},
["Give Need to Self + Emote (JDA)"] = {
356171,
358262,
},
["Need: Ping Summons (Including Clones) [DNT]"] = {
356172,
},
["Speed Boost [DNT]"] = {
356173,
1292076,
},
["Rare 19: Loot [DNT]"] = {
356175,
},
["End Game [DNT]"] = {
356176,
358281,
406140,
},
["Start Escort [DNT]"] = {
356177,
},
["Send Local Event: Spawn Attackers [DNT]"] = {
356180,
},
["Entsetzliches Stechen"] = {
356181,
},
["Rissportal"] = {
356182,
356196,
356197,
356497,
},
["Find Relic Gorgers (DNT)"] = {
356185,
},
["[DND] Gurgl Becomes Personal Clone"] = {
356187,
},
["Find Relic Holders (DNT)"] = {
356189,
},
["Popoes traumhafte Tränke"] = {
356190,
},
["Popoes Trank"] = {
356192,
356193,
},
["Conversation In Progress [DNT]"] = {
356194,
1277710,
},
["Conversation Ended [DNT]"] = {
356195,
},
["Ring der Duplizität"] = {
356199,
356202,
357741,
},
["[DND] Stringfellowe Personal Despawn"] = {
356201,
},
["[DND] Stringfellowe Trigger"] = {
356209,
356211,
},
["RP Chat Bubble on Astarii"] = {
356210,
},
["[DNT] Kill Credit: Defended"] = {
356217,
},
["Summon Enemy Check (DNT)"] = {
356219,
},
["[DNT] Emeni Ping"] = {
356220,
},
["Tyrande/Astarii RP Heard"] = {
356222,
},
["[DNT] From Emeni Ping"] = {
356223,
},
["Summon Invading Scavenger"] = {
356224,
},
["Stygiaplünderer"] = {
356226,
},
["[DNT] Under the Illusion RTC"] = {
356227,
},
["Einfallende Milbe beschwören"] = {
356228,
},
["Uralte korthianische Runen"] = {
356229,
},
["Einfallenden Schrecken beschwören"] = {
356230,
},
["Einfallenden Schemen beschwören"] = {
356232,
357885,
},
["[DNT] RTC Complete"] = {
356233,
356893,
376400,
},
["Herz eines Schemens"] = {
356235,
},
["Auferstandenes Schlitzen"] = {
356236,
},
["Seelenzunder anziehen"] = {
356237,
356243,
356244,
},
["Nekrotisches Spalten"] = {
356238,
},
["Seelengeborene Sockelfacette"] = {
356242,
},
["DNT - Shards of Domination - Tuning Buff"] = {
356245,
},
["Bindung aus dem Jenseits"] = {
356248,
},
["Hyperlichteindämmungszelle"] = {
356251,
356560,
357798,
465119,
},
["[DNT] Broker Dungeon - Speakeasy - Enable AMB Sound"] = {
356252,
},
["Schreckensinsekten"] = {
356253,
356440,
356447,
356685,
},
["Hyperraumeindämmungskammer"] = {
356256,
},
["Frostraureif"] = {
356257,
},
["Schlundfusion"] = {
356261,
},
["Cosmetic Combat"] = {
356267,
356268,
},
["Find Rifts (DNT)"] = {
356269,
},
["Aura Removed: Cover [DNT]"] = {
356270,
},
["Fokussierte Leitung"] = {
356271,
356275,
356278,
356286,
356293,
356601,
356602,
358314,
358315,
358316,
366176,
366177,
366178,
},
["Corpse Pile Visuals [DNT]"] = {
356272,
},
["Corpse Pile Counter [DNT]"] = {
356273,
},
["Copy Weapons"] = {
356274,
},
["Throw Corpse on Heap [DNT]"] = {
356279,
356371,
},
["Wachsamkeit des Drachenbegleiters"] = {
356280,
},
["Leiche beschwören"] = {
356282,
},
["Throw Corpse on Ground [DNT]"] = {
356283,
},
["Tarnung des Wechselbalgs"] = {
356284,
356322,
},
["Leckeren Schlundpilz anbieten"] = {
356287,
},
["[DNT] Summon Gurney"] = {
356288,
356289,
},
["[DNT] Summon Hipokos"] = {
356290,
356291,
},
["Katze freigeben"] = {
356294,
},
["Berechnender Angriff"] = {
356295,
356600,
366175,
},
["Aufgetautes Herz"] = {
356296,
},
["Kill Credit: Rare"] = {
356301,
359320,
365264,
},
["Hartlichtbollwerk"] = {
356304,
},
["Hyperlichteruption"] = {
356308,
},
["[DND] Speedy IV Transformation - Summon Vehicle"] = {
356311,
},
["[DND] Speedy IV Transformation - Summon Clone"] = {
356312,
},
["Aufwühlender Blitz"] = {
356313,
},
["[DND] Abandon Quest"] = {
356315,
},
["Freundlicher Ritt"] = {
356316,
},
["Arg unzureichende Fesseln"] = {
356318,
356323,
},
["Rename Spawn Spell"] = {
356319,
},
["Ermächtigte Glyphe der Bändigung"] = {
356324,
356537,
},
["Draka and Thrall RP Heard"] = {
356325,
},
["Scheuernde Berührung"] = {
356329,
},
["[DNT] Ping: Cave Found"] = {
356330,
},
["Finsterpranke füttern"] = {
356331,
},
["Find Relic Caches (DNT)"] = {
356333,
357883,
},
["Gurgl beschwören"] = {
356338,
},
["Gurgls Held"] = {
356339,
},
["Hold Torch (Necro)"] = {
356341,
},
["Splitter der Vernichtung"] = {
356342,
356344,
364936,
},
["Mr. Bigglesworth tragen"] = {
356347,
},
["Kill Credit: Key [DNT]"] = {
356348,
},
["Synchronisierte Sinne"] = {
356354,
},
["Tragstatus zu Mr. Bigglesworth"] = {
356355,
},
["Schwert der Abtrennung"] = {
356357,
356360,
},
["Blutige Verteidigung"] = {
356359,
356361,
356365,
},
["Verrottendes Seelensäckchen"] = {
356362,
356369,
364935,
},
["Echo des Todes"] = {
356367,
},
["Fragmente des Ältestengeweihs"] = {
356375,
364742,
},
["[DNT] Start a Performance"] = {
356380,
},
["Verschmolzener Zorn"] = {
356385,
},
["Klauen von Sath'zuul"] = {
356389,
356394,
},
["Bleicher Befehl"] = {
356390,
356418,
356466,
356467,
358364,
364916,
},
["Schattenwort: Manipulation"] = {
356392,
357028,
364914,
},
["Harmonie der Sphären"] = {
356395,
364913,
},
["Zerkleinertes Obst"] = {
356397,
356401,
356402,
},
["Jaina and Uther RP Heard"] = {
356398,
},
["RP Chat Bubble on Uther"] = {
356399,
},
["[DNT] Cosmetic Wait"] = {
356400,
},
["On EOTJ Battle Platform (DNT)"] = {
356409,
},
["FX Test Decal"] = {
356410,
},
["Line Attack Reverse Cast Dummy"] = {
356412,
},
["[DNT] Weapon Picker"] = {
356416,
},
["Universalzerkleinerer"] = {
356417,
},
["Seele richten"] = {
356419,
356420,
356421,
},
["[DNT] Emanating Heat Rez Check"] = {
356423,
},
["Hitzeausstrahlung"] = {
356424,
},
["Kernhundwiederbelebung"] = {
356425,
},
["RP Chat Bubble on Thrall"] = {
356429,
},
["Unheiliger Blitz"] = {
356431,
358543,
358544,
},
["Sternenstoß"] = {
356433,
356468,
356474,
356517,
356527,
356536,
358124,
358134,
405389,
406430,
421072,
1254384,
},
["Konvoi der Pakte"] = {
356434,
356435,
},
["Zerkleinertes Fleisch"] = {
356436,
356437,
356438,
},
["Tentakel werfen"] = {
356439,
},
["Schnabelsturm"] = {
356448,
356449,
},
["Vesperglocke der Harmonie"] = {
356451,
},
["[DNT] Broker Disc Mount"] = {
356462,
},
["Gruppenspott"] = {
356469,
},
["Bittere Kälte"] = {
356470,
464340,
464341,
466326,
},
["[DNT] Ping Quest Complete"] = {
356477,
},
["Verfaultes Gemüse"] = {
356480,
356481,
},
["Dead: Hide Outline [DNT]"] = {
356483,
391246,
391255,
},
["Zerkleinertes Spielzeug"] = {
356484,
356485,
356486,
},
["Sarges Geschichte"] = {
356488,
},
["Katze bringen"] = {
356489,
356491,
},
["Zerkleinerter Leuchtstab"] = {
356493,
356494,
356495,
},
["Leuchtstab werfen"] = {
356496,
},
["Tobender Zerfleischer"] = {
356501,
},
["Vesperglocke des Glaubens"] = {
356505,
},
["Chaotische Prägung"] = {
356510,
},
["Aufbrechende Verdammnis"] = {
356512,
356518,
},
["Verräter"] = {
356516,
356519,
356524,
},
["Nekrotische Wunden"] = {
356520,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - West  (MDE)"] = {
356529,
},
["Schreckensgebunden"] = {
356530,
356538,
356540,
356541,
356542,
356640,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - South (MDE)"] = {
356531,
},
["Maske leiten"] = {
356532,
},
["Schreckensschutz"] = {
356533,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - East (MDE)"] = {
356534,
},
["[DNT] Anima Drop Target"] = {
356543,
},
["Nekrotische Wunden: Heilung"] = {
356544,
},
["Anima abwerfen"] = {
356545,
356546,
},
["Strahlender Impuls"] = {
356548,
},
["Championfähigkeit"] = {
356550,
},
["[DNT] Send Event 78761 On Enter Combat"] = {
356551,
},
["[DNT] Drop Quest Complete?"] = {
356554,
},
["[DNT] Temporal Dragon Spawn In VFX"] = {
356556,
356557,
356558,
},
["Rausgeworfen!"] = {
356559,
357799,
},
["Ei untersuchen"] = {
356561,
},
["Verwünschungsschäkel"] = {
356565,
356566,
356567,
356568,
},
["Gefoltert"] = {
356569,
358992,
},
["[DNT] Aura Vendor AreaTrigger"] = {
356570,
356574,
356575,
359442,
},
["[DNT] Ping: Place Animate Cores"] = {
356572,
},
["Anhänger: Chachi der Künstler"] = {
356577,
},
["Anhängerin: Madame Iza"] = {
356578,
},
["Anhängerin: Lucia"] = {
356579,
},
["Anhänger: Hermestes"] = {
356580,
},
["Anhänger: Cromas der Mystiker"] = {
356581,
},
["Anhängerin: Aurische Geistführerin"] = {
356582,
},
["Anhängerin: Sulanoom"] = {
356583,
},
["Anhängerin: Elwyn"] = {
356584,
},
["Anhängerin: Yanlar"] = {
356585,
},
["Anhängerin: Lyra Hagelsturm"] = {
356586,
},
["Anhänger: Enceladus"] = {
356587,
},
["Anhänger: Todesreißer"] = {
356588,
},
["Reulose Wut"] = {
356590,
},
["Großzügiges Gebräu"] = {
356592,
364860,
386949,
},
["Zerfallende Energie"] = {
356593,
},
["Korrak's Revenge: On Aura Removed Start Quest"] = {
356595,
},
["[DNT] Credit: Relic Archived"] = {
356603,
},
["Chaosbrandmal - Schatten"] = {
356604,
},
["Duldsame Verteidigung"] = {
356607,
},
["[DNT] Summon Al'firim"] = {
356609,
356610,
},
["[DNT] Ping: Relic Archived"] = {
356611,
},
["Legierungskrümmender Facettierer"] = {
356613,
},
["Eifersüchtige Besessenheit"] = {
356614,
},
["Chaosbrandmal - Feuer"] = {
356616,
},
["Beutel mit Klingenbruchstücken"] = {
356618,
356620,
364740,
},
["Chaosbrandmal - Natur"] = {
356621,
},
["Conversation: No Quiz [DNT]"] = {
356623,
},
["Chaosbrandmal - Frost"] = {
356626,
},
["Betray Ve'nari Immediately [DNT]"] = {
356627,
},
["Bonus gewähren: Berechnender Angriff"] = {
356628,
},
["Betray Ve'nari Eventually  [DNT]"] = {
356629,
},
["Loyal to Ve'nari [DNT]"] = {
356630,
},
["Air Blade beschwören"] = {
356631,
},
["Chaosbrandmal - Arkan"] = {
356632,
},
["Zähflüssiges Gemisch werfen"] = {
356633,
},
["Blitznitro"] = {
356635,
},
["Destroy Pylon [DNT]"] = {
356636,
},
["500 Stygia"] = {
356637,
},
["Gesunde Dosis werfen"] = {
356638,
},
["KO-Streuminenleger"] = {
356639,
356644,
356645,
},
["Wunden flicken"] = {
356642,
357769,
358403,
},
["Vil'thras beschwören"] = {
356643,
},
["[DNT] Gate"] = {
356648,
},
["Moving [DNT]"] = {
356655,
1229289,
1250773,
},
["Chaotische Prägung - Schatten"] = {
356656,
},
["Chaotische Prägung - Arkan"] = {
356658,
},
["Chaotische Prägung - Frost"] = {
356659,
},
["Chaotische Prägung - Natur"] = {
356660,
},
["Chaotische Prägung - Feuer"] = {
356661,
},
["Refraktiver Schild"] = {
356662,
},
["Refraktiver Ausbruch"] = {
356663,
},
["Refraktiert"] = {
356669,
},
["Angriffsvorräte eskortieren"] = {
356670,
},
["Bonus gewähren: Refraktiver Schild"] = {
356672,
},
["Zovaals dunkle Karaffe"] = {
356676,
356683,
356688,
},
["Animaverkostung"] = {
356677,
},
["[DNT] Trade"] = {
356678,
},
["Querschlägerraketen"] = {
356679,
},
["Dekantierte Kriegshymne"] = {
356687,
},
["Dritter Atem"] = {
356689,
},
["[DNT] Eligible To Trade"] = {
356691,
},
["Geschäftiger Händler"] = {
356694,
},
["Complete Steps (DNT)"] = {
356698,
356782,
356861,
356872,
356906,
},
["Faelinienharmonie"] = {
356705,
364861,
},
["Königreich der Wildnis"] = {
356707,
358250,
},
["Fragwürdige Schlundpilze"] = {
356708,
356709,
356715,
356754,
},
["Can I Leave Yet [DNT]"] = {
356710,
356725,
356728,
},
["Gemurmel von Ner'zhul"] = {
356713,
},
["Querschlägerraketenschaden"] = {
356718,
},
["Schimärenstich"] = {
356719,
},
["Being Ambushed [DNT]"] = {
356724,
356726,
356729,
},
["Höllschreis Bürde"] = {
356731,
357045,
},
["VK-Plasmagewehre"] = {
356735,
},
["VK-Plasmagewehrschaden"] = {
356737,
},
["Narrenwette"] = {
356740,
356779,
},
["Kuhls Ersatzfedora"] = {
356742,
},
["Bezaubernder kleiner Hut"] = {
356743,
},
["Mount Speed Mod: Dragon Companion Speed Tier 1"] = {
356747,
},
["Mount Speed Mod: Dragon Companion Speed Tier 2"] = {
356748,
},
["Mount Speed Mod: Dragon Companion Speed Tier 3"] = {
356749,
},
["Waffe anpassen"] = {
356750,
356752,
356753,
},
["Qualerschaffungszauber für letzten Boss"] = {
356755,
},
["[DNT] Carry Stuff"] = {
356756,
367297,
},
["BFs Glitschglibber"] = {
356757,
357457,
},
["[DND] Oil Slicked"] = {
356761,
},
["[DNT] Carry Food Stuffs"] = {
356762,
},
["Schlundgebundener Schild"] = {
356764,
356928,
},
["[DNT] Serve Food"] = {
356765,
},
["Schlundgebundenes Bollwerk"] = {
356770,
356804,
356805,
356807,
},
["Kutsche reparieren"] = {
356771,
},
["Schwingender Ring"] = {
356772,
356856,
},
["Faekontakt"] = {
356773,
356774,
},
["Gewonnene Wette"] = {
356778,
},
["[DND] Cosmetic - Spin Out"] = {
356787,
},
["Tobender Vortex der Vesperglocke"] = {
356789,
364733,
},
["Portal von Tazavesh"] = {
356792,
356793,
},
["Malganis Update Credit [DNT]"] = {
356797,
},
["Verlorene Wette"] = {
356799,
},
["Play Scene [DNT]"] = {
356800,
377238,
377398,
377400,
377430,
400708,
401051,
405187,
406111,
406135,
406136,
406137,
412521,
413102,
416080,
421280,
421869,
424453,
425148,
426326,
428069,
433274,
433529,
434123,
435400,
436050,
440712,
449893,
449902,
449903,
449904,
449905,
459822,
460653,
461334,
461458,
462923,
462925,
462927,
462928,
462943,
462944,
463952,
464238,
466558,
468611,
468678,
469170,
470980,
1215041,
1216396,
1217229,
1217687,
1217809,
1217814,
1218361,
1223136,
1224206,
1224986,
1225169,
1225874,
1232563,
1235138,
1239998,
1256095,
1264208,
1266499,
1271917,
1280214,
1281599,
},
["Heiliger Lichtläufer"] = {
356802,
},
["Grab Bunny [DNT]"] = {
356806,
},
["Verheerungsrufer"] = {
356809,
462076,
1256943,
1286123,
},
["Bewahrungsrufer"] = {
356810,
462078,
1256944,
},
["Frustrierte Trennung"] = {
356812,
},
["Rufer - Anfängliche Passivfähigkeit"] = {
356816,
},
["Schlundgebundenes Schmettern"] = {
356817,
356819,
357114,
},
["Finstere Lehren"] = {
356818,
364859,
},
["Tödliche Flammen"] = {
356820,
},
["Bärenklauenmine"] = {
356821,
},
["Bärenklauenminenschaden"] = {
356823,
},
["Winzige Tanzschuhe"] = {
356827,
357540,
360831,
},
["Triefender Fangzahn"] = {
356828,
356829,
356831,
},
["[DNT] Arm VFX Right"] = {
356830,
},
["[DNT] Arm VFX Left"] = {
356832,
},
["[DNT] Summon Tauralus"] = {
356833,
356834,
},
["[DNT] Cancel Tauralus"] = {
356836,
},
["[DNT] Ping Tauralus"] = {
356837,
},
["Rausch der Schlacht"] = {
356838,
},
["[DNT] Area Trigger Visual"] = {
356839,
356841,
361642,
400938,
409390,
410347,
410817,
418411,
436813,
437459,
468793,
1239457,
1245548,
1251662,
1265514,
1269262,
1292134,
1293492,
1294196,
1302980,
1308782,
1312074,
},
["Maw Spirit (DNT)"] = {
356840,
},
["[DNT] Blood Stains"] = {
356842,
1232653,
},
["Schwarze Flammen"] = {
356844,
},
["Explosive Schlundsphären"] = {
356853,
},
["Phylactery Revives Kel'Thuzad Cosmetic"] = {
356859,
356876,
356879,
},
["Abrockmusik"] = {
356860,
},
["Runenschutz der Herrschaft"] = {
356863,
356867,
},
["North Side  Rename Spawn Spell"] = {
356864,
},
["Krachender Tod"] = {
356865,
356869,
356875,
},
["[DNT] Serve Drink"] = {
356866,
473534,
1226651,
},
["Runen der Herrschaft"] = {
356873,
},
["Play Movie and Despawn Summons"] = {
356874,
},
["Herz der Fae"] = {
356877,
356881,
364856,
},
["[DNT] Poorly Forged Security Credentials"] = {
356878,
},
["Flug genommen"] = {
356883,
},
["[DNT] Ghostly Appearance"] = {
356889,
},
["[DNT] RTC Maldraxxus"] = {
356891,
},
["Erschaffung des Siegels der Venthyr"] = {
356895,
},
["[DNT] Passable Forged Security Credentials"] = {
356899,
},
["initial Khaliiq RP done [DNT]"] = {
356909,
},
["Kampfgeladen"] = {
356910,
},
["Metallische Resonanz"] = {
356911,
},
["Tauralusbajonett"] = {
356912,
},
["Riesenschlund"] = {
356913,
},
["Aufsichtskette"] = {
356929,
356930,
356932,
357691,
},
["Relikt abgeben"] = {
356931,
356933,
356934,
356935,
356936,
356937,
356938,
356939,
356940,
1245757,
},
["Winde von Eiskrone"] = {
356941,
356986,
},
["Aus der Tiefe auftauchen"] = {
356944,
356945,
356946,
},
["Maw Lieutenant A Interaction Marker Dummy [DNT]"] = {
356947,
},
["Maw Lieutenant B Interaction Marker Dummy [DNT]"] = {
356948,
},
["Maw Lieutenant C Interaction Marker Dummy [DNT]"] = {
356949,
},
["Maw Lieutenant D Interaction Marker Dummy [DNT]"] = {
356950,
},
["Qual entfesseln"] = {
356951,
},
["Immerwährende Qual"] = {
356952,
356953,
},
["Schlundschemenritual"] = {
356956,
},
["Reliquiarsforschung"] = {
356960,
},
["Verbündete Tiere"] = {
356962,
},
["Schreckensschreie"] = {
356963,
356966,
356969,
},
["Schlundgebundener Zorn"] = {
356965,
},
["Hyperlichtrückhand"] = {
356967,
},
["Verwunschene Maske"] = {
356968,
},
["Andersweltlicher Zorn"] = {
356970,
},
["Verbleibende Bosheit"] = {
356975,
},
["Entweihendes Schreckensschmettern"] = {
356981,
356982,
357364,
357365,
},
["[DNT] Party Aura"] = {
356983,
},
["Zornerfüllter Sturm"] = {
356987,
356988,
},
["Kletterausrüstung"] = {
356998,
},
["[DNT] Customs Entrance Teleport"] = {
357004,
},
["Zorn verschlingen"] = {
357011,
357015,
357017,
},
["Schrille Pfeife"] = {
357012,
},
["Anhaltende Erschütterung"] = {
357018,
357021,
357025,
},
["Lichtsplitterrückzug"] = {
357019,
357197,
357200,
357201,
},
["Opfergabenset vorbereiten"] = {
357020,
},
["[DNT] Aura Update Interact"] = {
357022,
},
["[DNT] Ping The Gang"] = {
357024,
},
["[DNT] Ping: Main Console"] = {
357026,
},
["Hyperlichtbombe"] = {
357029,
357042,
},
["Ominöser Splitter von Bek"] = {
357031,
},
["Ominöser Splitter von Jas"] = {
357032,
},
["Ominöser Splitter von Rev"] = {
357033,
},
["Ominöser Splitter von Cor"] = {
357034,
},
["Ominöser Splitter von Kyr"] = {
357035,
},
["Ominöser Splitter von Tel"] = {
357036,
},
["Ominöser Splitter von Dyz"] = {
357037,
},
["Ominöser Splitter von Oth"] = {
357038,
},
["Ominöser Splitter von Zed"] = {
357040,
},
["Erwärmtes Herz"] = {
357044,
},
["Jump to End Point [DNT]"] = {
357048,
},
["Trostloser Splitter von Bek"] = {
357049,
},
["Trostloser Splitter von Jas"] = {
357050,
},
["Trostloser Splitter von Rev"] = {
357051,
},
["Trostloser Splitter von Cor"] = {
357052,
},
["Trostloser Splitter von Kyr"] = {
357053,
},
["Trostloser Splitter von Tel"] = {
357054,
},
["Trostloser Splitter von Dyz"] = {
357055,
},
["Trostloser Splitter von Oth"] = {
357056,
},
["Trostloser Splitter von Zed"] = {
357057,
},
["Unheilvoller Splitter von Bek"] = {
357058,
},
["Unheilvoller Splitter von Jas"] = {
357060,
},
["Unheilvoller Splitter von Rev"] = {
357061,
},
["Unheilvoller Splitter von Cor"] = {
357062,
},
["Unheilvoller Splitter von Kyr"] = {
357063,
},
["Unheilvoller Splitter von Tel"] = {
357064,
},
["Unheilvoller Splitter von Dyz"] = {
357065,
},
["Unheilvoller Splitter von Oth"] = {
357066,
},
["Unheilvoller Splitter von Zed"] = {
357067,
},
["Dräuender Splitter von Oth"] = {
357068,
},
["Dräuender Splitter von Bek"] = {
357069,
},
["Dräuender Splitter von Jas"] = {
357071,
},
["Dräuender Splitter von Rev"] = {
357072,
},
["Dräuender Splitter von Cor"] = {
357073,
},
["Dräuender Splitter von Kyr"] = {
357074,
},
["Dräuender Splitter von Tel"] = {
357075,
},
["Dräuender Splitter von Dyz"] = {
357076,
},
["Dräuender Splitter von Zed"] = {
357077,
},
["Herzerwärmend"] = {
357078,
},
["Aus dem Tee kommen"] = {
357079,
},
["Schwarzer Blitz"] = {
357083,
},
["Schreie entfesseln"] = {
357087,
357090,
},
["[DNT] Kill Credit: Tea"] = {
357088,
},
["Fleisch spalten"] = {
357091,
357239,
},
["[DNT] Kill Credit: Situation"] = {
357092,
},
["[DNT] Bear Credit"] = {
357093,
},
["[DNT] Moar Bears"] = {
357095,
},
["Cosmetic - Carry Barrel"] = {
357099,
},
["Cosmetic - Carry Box"] = {
357100,
},
["Schlachtzugsportal: Oribos"] = {
357102,
},
["Arkane Stasiswelle"] = {
357109,
},
["Schlundketten"] = {
357110,
},
["[DNT] Automa Sound Test - Talk Emote"] = {
357111,
},
["Schlundgebundene Inbrunst"] = {
357115,
},
["[DNT] Automa Sound Test - Talk Question Emote"] = {
357117,
},
["[DNT] Automa Sound Test - Talk Exclaim Emote"] = {
357118,
},
["Agonieernte"] = {
357125,
357126,
357127,
},
["Gefängniswärterketten"] = {
357128,
357129,
360158,
},
["Gabe des Monstrums"] = {
357141,
},
["Glutstachel"] = {
357143,
},
["Detecting (DNT)"] = {
357151,
},
["[DNT] Kill Credit: Tea Shenanigans Done"] = {
357156,
},
["Wü-Tee-nd"] = {
357158,
},
["Gelehrsame Einsicht"] = {
357163,
357168,
},
["[DNT] You Did It"] = {
357164,
},
["Foliant der monströsen Konstruktionen"] = {
357169,
},
["Ermächtigte Salve"] = {
357172,
357173,
357177,
},
["Odyn Wants Everyone Silent (DNT)"] = {
357175,
},
["[DNT] Ping Bear"] = {
357176,
},
["Energize (Fills in 70s) [DNT]"] = {
357178,
},
["Cancel Odyn Wants Everyone Silent (DNT)"] = {
357180,
},
["Stärke durch Gefolgschaft"] = {
357185,
},
["Doppeltechnik"] = {
357188,
357189,
1245669,
1245677,
},
["Sternenverwundbarkeit"] = {
357190,
357700,
},
["Theotars Verkoster"] = {
357191,
},
["Marauder beschwören"] = {
357193,
},
["Cancel Auras for Quest on Abort  (DNT)"] = {
357195,
},
["Theotar Gossip (JDA)"] = {
357202,
},
["Empowered Flight (Forced)"] = {
357215,
},
["Treibender Stern"] = {
357226,
357228,
},
["Chronolichtverstärker"] = {
357229,
},
["Wandernder Pulsar"] = {
357238,
357256,
},
["Pulsar Visual"] = {
357241,
},
["Tosende Hitze"] = {
357242,
357257,
357258,
},
["Steinhauerin beschwören"] = {
357244,
},
["Uther beschwören"] = {
357246,
366486,
},
["Mondbeere beschwören"] = {
357250,
},
["Paktverbündete versammeln"] = {
357251,
372041,
372042,
372043,
},
["Seele trinken"] = {
357259,
357262,
357270,
},
["[PH] Test Vehicle Summon"] = {
357264,
},
["[DND] Summon - Vehicle - A Triangle Car"] = {
357265,
},
["Drachenschwanzrundumtritt"] = {
357266,
},
["Zovaals Höllenfeuer"] = {
357267,
357268,
357269,
357272,
357273,
357324,
},
["Meteorsturz"] = {
357271,
357274,
},
["Sternsehen"] = {
357276,
},
["Pulsar verschwinden lassen"] = {
357277,
},
["Todeskühle"] = {
357278,
357279,
357282,
357283,
450331,
454371,
454379,
},
["Fontäne des Schmerzes"] = {
357280,
},
["Energieschlitzen"] = {
357281,
1231315,
1231759,
},
["Neu stärken"] = {
357284,
},
["[DNT] Ping Little Bear"] = {
357285,
},
["Griff des Reißers"] = {
357286,
357288,
},
["Tasche der Sicherheit"] = {
357287,
},
["Geist von Ka-Sha"] = {
357293,
357318,
357326,
357335,
},
["Hitzetransfer"] = {
357294,
357297,
357303,
357304,
},
["[DNT] Test Spell"] = {
357296,
400151,
415647,
1294922,
},
["Isolierte Beute"] = {
357300,
357305,
357323,
388113,
},
["Nachtgleve"] = {
357320,
357322,
357529,
357671,
},
["Seelenflammenstrom"] = {
357327,
357328,
357329,
357331,
357333,
},
["Parhelionstrahlen"] = {
357336,
},
["[[DND] Summon Tracking Missile 1"] = {
357338,
},
["[DND] Summon Tracking Missile 2"] = {
357339,
},
["[DND] Summon Tracking Missile 3"] = {
357342,
},
["Flammen des Schicksals"] = {
357343,
357350,
357351,
357352,
357353,
},
["[DND] Summon Tracking Missile 1a - Area Trigger"] = {
357344,
},
["Parhelionstrahl"] = {
357346,
},
["Schild des Schicksals"] = {
357354,
},
["Glutwellen"] = {
357356,
357357,
357422,
357423,
},
["Käfig des Kerkermeisters"] = {
357358,
357363,
},
["Feuriger Dreschflegel"] = {
357359,
357360,
357361,
},
["Phase: Hide Korthia Intro Players [DNT]"] = {
357368,
},
["Stahl schärfen"] = {
357369,
},
["[DND] Tracking Missile Damage Dummy Signal"] = {
357372,
},
["Urteil der Verbannung"] = {
357374,
357376,
357378,
357380,
357411,
},
["[DND] Target Lock"] = {
357375,
},
["Luxuszelle des Kerkermeisters"] = {
357381,
357383,
},
["Geheimnisse erschließen"] = {
357382,
357385,
357386,
},
["Flammende Schmiedesplitter"] = {
357387,
357388,
357389,
357390,
},
["Erstes Treffen mit Tal-Galan"] = {
357393,
},
["Entsetzliche Explosion"] = {
357394,
357396,
357397,
357398,
1262525,
},
["Graf Denathrius' Überraschung!"] = {
357401,
},
["Seelengeschosssalve"] = {
357402,
},
["Disharmonischer Gesang"] = {
357404,
447521,
},
["Dirt Devil beschwören"] = {
357405,
},
["Battle Trak beschwören"] = {
357406,
},
["Havac beschwören"] = {
357407,
},
["Frostberührte Panzerstacheln"] = {
357409,
},
["Evolvierte Schlundpilze"] = {
357410,
357433,
},
["Stop Scaring [DNT]"] = {
357412,
},
["Start Scaring [DNT]"] = {
357413,
},
["Flammengeschmiedete Glut"] = {
357414,
357415,
357416,
357417,
357418,
},
["Ping Theotar: Summon [DNT]"] = {
357420,
},
["Ping Theotar: Desummon [DNT]"] = {
357421,
},
["Vision beschwören"] = {
357424,
},
["Vision auflösen"] = {
357425,
},
["Saaten des Feuers"] = {
357429,
357430,
357435,
},
["Saat des Feuers"] = {
357434,
357583,
},
["Ansteckendes Solo"] = {
357436,
1244563,
},
["Erste Feder des Provosten"] = {
357437,
357666,
},
["Hohle Wurzeln"] = {
357441,
357449,
357455,
},
["Hungernde Wurzeln"] = {
357442,
357443,
},
["[DNT] Artifact Creation"] = {
357444,
357456,
},
["So'leah Death Effects [DNT]"] = {
357446,
},
["Durch Glibber ins Schleudern geraten"] = {
357458,
},
["Schlundokularsicht"] = {
357459,
},
["Minischattenreich"] = {
357460,
357463,
357470,
357474,
357475,
357476,
357477,
},
["Vollgefressen!"] = {
357461,
408747,
408750,
408751,
},
["Theotars immerwährendes Festmahl"] = {
357462,
},
["Verlangsamendes Feld"] = {
357464,
},
["Tal-Galans Gang"] = {
357465,
},
["KO-Streumine scharf"] = {
357466,
},
["KO-Streuminenschaden"] = {
357467,
},
["Ewig schlemmend"] = {
357469,
},
["[DND] KO Scatterpack Trigger"] = {
357471,
},
["Sternenreliktrequisite"] = {
357472,
},
["[DNT] Artifact Collection"] = {
357473,
},
["Schemenstaub"] = {
357478,
},
["Konvokation von Elune"] = {
357479,
},
["[DNT] Sax"] = {
357484,
},
["Musikalische Fixierung"] = {
357485,
357572,
},
["Den Angriff verstärken"] = {
357487,
357488,
357490,
},
["Aschensalbe"] = {
357489,
},
["Covenants Arrive (DNT)"] = {
357492,
},
["Anhaltende Paralyse"] = {
357495,
357500,
},
["Lebensstachel"] = {
357497,
},
["REUSE ME - Unused Spell"] = {
357501,
},
["Schutz der Schildwache"] = {
357502,
357504,
},
["Knochenfrostknall"] = {
357507,
357510,
},
["Trommelwirbel"] = {
357513,
357517,
412750,
412755,
},
["Knochenfrostgrab"] = {
357515,
358256,
358258,
358269,
},
["Seelenwandeln"] = {
357516,
357521,
},
["Anziehungskraft der Leere"] = {
357518,
357651,
},
["[DNT] Sticks"] = {
357519,
},
["[DNT] Guitar"] = {
357523,
},
["Legende der Animaquelle"] = {
357528,
358935,
358936,
358937,
358939,
},
["[DNT] Player Pings Emeni"] = {
357530,
},
["Verdammnisschwarm"] = {
357535,
357536,
357539,
357561,
},
["[DNT] Disassemble"] = {
357537,
},
["Kleine Monstrosität beschwören"] = {
357538,
},
["Akkord anschlagen"] = {
357542,
},
["Nachwirkende Verdammnis"] = {
357544,
},
["Maldraxxisches Relikt"] = {
357545,
},
["Rennraseranpasser 19.9.3"] = {
357546,
},
["Kyrianisches Relikt"] = {
357548,
},
["Besiegelte Verdammnis"] = {
357551,
},
["Relikt der Wilden Jagd"] = {
357552,
},
["Selbsteinbalsamierset"] = {
357556,
},
["Relikt der Ernter"] = {
357562,
},
["Nächste Farbe"] = {
357563,
},
["Flammende Stulpen"] = {
357565,
357566,
},
["[DNT] Owl Visage"] = {
357568,
},
["[DNT] Emeni Clone Ping"] = {
357570,
},
["Stygisches Lauffeuer"] = {
357573,
357576,
357578,
357580,
},
["Brandmal des Champions"] = {
357575,
},
["[DNT] Teleport to Font of Fealty"] = {
357579,
},
["Meisterschaft des Champions"] = {
357582,
},
["Brutalität des Champions"] = {
357584,
},
["Tribut zollen"] = {
357585,
358607,
358617,
358618,
358620,
358621,
},
["Augen von Elune"] = {
357586,
},
["Elunes Urteil"] = {
357587,
357597,
},
["Bürde der Göttlichkeit"] = {
357589,
357773,
359003,
},
["Schlummernde Waffen"] = {
357590,
357592,
357593,
357594,
},
["Unterkühlendes Verwunden"] = {
357591,
},
["Vorherige Farbe"] = {
357599,
},
["Auswählen und beschwören"] = {
357600,
},
["Freiliegende Fäden des Schicksals"] = {
357602,
357611,
357612,
357613,
357614,
357615,
357686,
358546,
},
["Standhafter Belagerungsbrecher"] = {
357604,
357607,
},
["[DNT] Emeni Done Ping"] = {
357606,
},
["Dolch der nekrotischen Wunden"] = {
357609,
},
["Schlundnebel"] = {
357622,
},
["Summon Test Bot"] = {
357624,
357625,
},
["Todeskälteausstoß"] = {
357631,
357638,
},
["Rat der Nachtkrieger"] = {
357632,
},
["[DNT] Hammering State"] = {
357637,
},
["Frostseelenschutz"] = {
357641,
},
["Lichtparameter: Adamantgewölbe"] = {
357642,
},
["Uther Clone Active"] = {
357645,
},
["Uther Clone Despawned"] = {
357647,
},
["Jaina Clone Active"] = {
357648,
},
["Jaina Clone Despawned"] = {
357649,
},
["Nächstes Modell"] = {
357654,
},
["Vorheriges Modell"] = {
357655,
},
["Kristallsplitter schleudern"] = {
357658,
357659,
},
["Maintain: Dragon 1 [DNT]"] = {
357660,
},
["Summon: Dragon 1 [DNT]"] = {
357661,
},
["Bolvar Clone Active"] = {
357662,
},
["Bolvar Clone Despawned"] = {
357663,
},
["Kristallines Fleisch"] = {
357664,
357665,
},
["Glaskanone"] = {
357667,
357668,
357669,
357670,
372260,
390428,
},
["Quälende Macht"] = {
357672,
357673,
},
["Pilz halten"] = {
357676,
},
["Sword of Severing (Sound Only)"] = {
357680,
},
["Zorn des Willensbrechers"] = {
357682,
357683,
357684,
357685,
},
["Zermürbender Blick"] = {
357687,
},
["[DNT] Ping Lightning"] = {
357690,
},
["So'leah Health Threshold [DNT]"] = {
357693,
},
["Executioner's Idle [DNT]"] = {
357694,
},
["Falling Boulder [DNT]"] = {
357695,
},
["Soulcage [DNT]"] = {
357696,
},
["[DNT] Spike Ball Death"] = {
357698,
359093,
359095,
365538,
},
["Channeling [DNT]"] = {
357699,
},
["[DNT] Spike Ball Precast Swirl"] = {
357702,
},
["Vulkanisches Gefieder"] = {
357706,
},
["Vulkanische Eruption"] = {
357707,
357708,
371789,
},
["[DNT] Spike Ball Teleport"] = {
357709,
},
["Kaskadierendes Grauen"] = {
357711,
357712,
357714,
357715,
358861,
},
["[DNT] Devourers Swarm"] = {
357713,
},
["[DNT] Anima Explosion"] = {
357717,
},
["[DNT] Intermission Cleanup"] = {
357718,
1218291,
},
["Blasphemie"] = {
357728,
357729,
357730,
357731,
361989,
361990,
361991,
361999,
364239,
366933,
367680,
387161,
},
["Letzter Schrei"] = {
357735,
359494,
},
["[DNT] Heat Gain"] = {
357737,
},
["Defensives Feld"] = {
357738,
},
["Maw Power (Start at 15)  [DNT]"] = {
357744,
},
["[DND] RRR Set My Color"] = {
357746,
},
["Minigruezugzerstörer"] = {
357752,
},
["Siegel der Kyrianer"] = {
357753,
359839,
},
["[DNT] Al'dalil Exit with Bow"] = {
357756,
},
["Siegel der Venthyr"] = {
357767,
359818,
},
["Speed Talents Quests Clear"] = {
357770,
},
["Siegel der Nekrolords"] = {
357771,
359838,
},
["Siegel der Nachtfae"] = {
357772,
359828,
361800,
361802,
},
["[DND] Customizer - summon consoles"] = {
357774,
},
["Zerbrochener Spiegel"] = {
357778,
},
["Gromitschrei"] = {
357787,
},
["[DNT] Aldalil Arrives"] = {
357789,
},
["Speed Talent 1 Quest Flag"] = {
357790,
},
["Speed Talent 2 Quest Flag"] = {
357791,
},
["Speed Talent 3 Quest Flag"] = {
357792,
},
["Duration Talent Quest 1 Flag"] = {
357793,
},
["Duration Talent Quest 2 Flag"] = {
357794,
},
["Duration Talent Quest 3 Flag"] = {
357795,
},
["Duration Talent Quest Unlimited Flag"] = {
357796,
},
["Feuer von oben"] = {
357797,
359020,
359027,
359031,
453030,
},
["[DNT] Bounce Check"] = {
357800,
357801,
357802,
357803,
357804,
357805,
357806,
357807,
357808,
357809,
357909,
},
["Regenerativer Fungus"] = {
357814,
359164,
},
["Horn des Jägersmanns"] = {
357817,
357818,
},
["Anhänger des Märtyrers"] = {
357820,
358855,
},
["Märtyrertod"] = {
357821,
},
["Boss Spawn Battleroar - SOUND ONLY [DNT]"] = {
357822,
},
["Aufgeheizt"] = {
357823,
},
["Märtyrertod erlitten"] = {
357824,
},
["Phiole der Verzweiflung"] = {
357825,
357826,
},
["Hammer des Richturteils"] = {
357829,
357830,
},
["Hammer des Richturteils: Vertagung"] = {
357831,
},
["Worte der Reinheit"] = {
357833,
357836,
},
["Handbuch des unhöflichen Umgangs"] = {
357834,
},
["Unhöfliche Unterbrechung"] = {
357835,
},
["Tragbarer Futtertrog"] = {
357842,
},
["Siegel sammeln"] = {
357846,
},
["Stabilisierender Diamantalembik"] = {
357847,
},
["Signet des Anstachelns"] = {
357848,
},
["Anstachelnder Mut"] = {
357850,
},
["Diener tot"] = {
357851,
358114,
},
["Anstachelnd"] = {
357852,
},
["Diamantalembik"] = {
357853,
357855,
},
["[DNT] I'ma Let You Finish But--"] = {
357854,
},
["Ermächtigung aktivieren"] = {
357857,
357861,
357868,
357874,
358804,
},
["Plündert mich!"] = {
357858,
},
["Molten Inferno!!!!!!!!"] = {
357859,
},
["Stacheln des stygischen Königs"] = {
357863,
357865,
},
["Tobende Streitaxt"] = {
357864,
357866,
357867,
},
["Seelenfäulestrom"] = {
357872,
357880,
},
["Seelenfäuleexplosion"] = {
357873,
357875,
357877,
357878,
357879,
357881,
},
["Siegel beschafft"] = {
357884,
},
["Kondensierte Animasphäre"] = {
357888,
357945,
357946,
},
["Podest des blanken Hochmuts"] = {
357889,
357892,
357894,
359119,
},
["Air: Summon Toy [DNT]"] = {
357893,
},
["In der Gegenwart des Hochmuts"] = {
357895,
},
["Bröckelndes Bollwerk"] = {
357897,
357898,
},
["Zephyrs Halt"] = {
357899,
},
["Flasche mit blutigem Sekret"] = {
357900,
357901,
},
["Adaptives Rüstungsfragment"] = {
357902,
357972,
357973,
},
["Hat [dnt]"] = {
357904,
429583,
},
["Play RTC: Maw Escape Helya (DNT)"] = {
357906,
},
["[DNT] Password Remind"] = {
357910,
},
["Earth: Summon Toy [DNT]"] = {
357911,
},
["Irdene Bindung"] = {
357912,
357916,
357924,
},
["[DNT] Test Effect 1"] = {
357913,
357917,
357918,
},
["Stygisches Toben"] = {
357915,
},
["Schatzschnüfflergromit"] = {
357922,
357923,
357939,
357942,
357962,
357968,
357982,
357998,
359009,
359010,
359012,
},
["Hüpfende Raserei"] = {
357926,
357933,
},
["Fortschritt der Archivare"] = {
357930,
},
["An die Erde gebunden"] = {
357934,
},
["Archivarskodex"] = {
357935,
},
["Erschaffungszauber"] = {
357937,
},
["Stygischer Regen"] = {
357944,
357950,
357951,
},
["Thrall Clone Active"] = {
357947,
},
["Thrall Clone Despawned"] = {
357948,
},
["Magierbannschutz"] = {
357955,
357956,
},
["Magierbann"] = {
357957,
},
["Water: Summon Toy [DNT]"] = {
357958,
},
["Water: Summon Toy (Summon) [DNT]"] = {
357960,
},
["Schlüpfrige Strömung"] = {
357965,
357974,
},
["Heimsuchende Ketten"] = {
357967,
357975,
358601,
},
["Gespenstischer Schrei"] = {
357970,
},
["[DND] Test Vehicle - Summon Clone"] = {
357976,
},
["Schlüpfriger Wellenreiter"] = {
357978,
357989,
357997,
},
["Massenqual"] = {
357979,
357988,
},
["Verschmelzende Energie"] = {
357981,
},
["Hoffnung plündern"] = {
357991,
357995,
358038,
},
["Teleport to Odyn's Hall (DNT)"] = {
357999,
},
["[DNT] Cosmetic Smoke Pillar"] = {
358001,
},
["Entfesselter Seelensturm"] = {
358004,
358005,
358006,
358007,
},
["Fire: Summon Toy [DNT]"] = {
358010,
},
["Bindende Qual"] = {
358014,
},
["Fokussierungsprisma"] = {
358016,
358019,
358022,
358036,
358141,
358142,
358143,
358145,
358150,
358151,
358152,
358153,
358156,
358157,
358158,
358159,
358163,
358166,
358172,
358173,
358174,
358175,
358176,
358177,
},
["[DND] Summon - Vehicle - B Muscle Car"] = {
358021,
},
["[DND] Summon - Vehicle - C Bug Car"] = {
358025,
},
["[DND] Summon - Vehicle - D Tank Car"] = {
358027,
},
["[DND] Summon - Vehicle - E Hover Car"] = {
358028,
},
["Schlundessenz"] = {
358029,
358030,
358031,
358032,
358033,
1234939,
},
["Makelloses Schicksal"] = {
358035,
358037,
},
["Schlammlinge gerinnen"] = {
358039,
358040,
358043,
358044,
358045,
},
["[DNT] Fe'tajid Interact"] = {
358046,
},
["Reliktbrecher"] = {
358047,
358051,
358054,
},
["Schmerzenswellen"] = {
358055,
358057,
358061,
},
["Schlundgebundenes Bombardement"] = {
358063,
358065,
358066,
},
["Graunebelbombardement"] = {
358064,
358067,
},
["Siegel der Nachtfae beschwören"] = {
358071,
},
["Bezähmter Blizzard"] = {
358072,
},
["Verfolgung des Schinders"] = {
358073,
358074,
358076,
358078,
},
["Siegel der Nekrolords beschwören"] = {
358077,
},
["Siegel der Kyrianer beschwören"] = {
358080,
},
["Siegel zeigen"] = {
358081,
},
["Schrei der Trostlosigkeit"] = {
358082,
},
["Siegel der Venthyr beschwören"] = {
358083,
},
["Player Running Back to Try Again (DNT)"] = {
358087,
},
["Schindender Hieb"] = {
358088,
},
["Foliant der winzigen Sünden"] = {
358092,
358309,
360416,
360423,
360431,
360433,
360446,
360556,
360558,
},
["Symphonie des Elends"] = {
358096,
358097,
},
["Elendsblitz"] = {
358098,
},
["[DNT] Bounty Escapes"] = {
358099,
},
["Siegel beschafft (Ende der Kanalisierung)"] = {
358100,
},
["Graunebel"] = {
358101,
358102,
358103,
358104,
},
["Theotars Lieblingstee"] = {
358111,
},
["Vorkaischuss"] = {
358115,
},
["Krrprripripkraaks Segen"] = {
358119,
358120,
358121,
},
["Progenitorschmiede"] = {
358128,
358132,
358133,
359692,
359693,
362388,
362389,
364125,
365287,
},
["[DNT] Cage up"] = {
358129,
},
["Surfing [DNT]"] = {
358137,
},
["Surfing: Tuskarr [DNT]"] = {
358138,
},
["Fokussierungsprisma fallen lassen"] = {
358139,
},
["Tal-Galan and Ve'nari RP Heard"] = {
358146,
},
["Wellenreiten"] = {
358147,
358246,
},
["RP Chat Bubble on Tal-Galan"] = {
358148,
},
["Interact (Summon Surfboard) [DNT]"] = {
358149,
},
["Kael'thas and Accuser RP Heard"] = {
358161,
},
["RP Chat Bubble on Kael'thas"] = {
358162,
},
["Anzapfen"] = {
358165,
},
["Teleport to Danica After Fight (DNT)"] = {
358169,
},
["Icenado"] = {
358179,
358180,
},
["Klingen der Banshee"] = {
358181,
358182,
358183,
},
["Waffen der Banshee"] = {
358184,
358185,
},
["[DNT] Missile Visuals to Guardians"] = {
358186,
358187,
},
["Verbleibendes Phantasma"] = {
358193,
358194,
358195,
},
["Brennende Sense"] = {
358196,
},
["Sengende Sense"] = {
358197,
},
["Schwarze Hitze"] = {
358198,
358199,
},
["[DNT] Vent Precast Visual"] = {
358200,
},
["[DNT] Vents Controller Aura"] = {
358201,
},
["[DNT] Flame Vent Trigger Visuals"] = {
358202,
},
["Meister des Blasebalgs"] = {
358203,
},
["Blasebalgflammen"] = {
358204,
},
["Einäscherndes Spalten"] = {
358205,
},
["Schlundgeschmiedete Waffe"] = {
358206,
358207,
358217,
358218,
358221,
358222,
},
["Schlundgeschmiedete Hellebarde"] = {
358208,
358209,
358210,
},
["Schlundgeschmiedete Klinge"] = {
358211,
358212,
358223,
},
["[DNT] Auto-Attack Replacement"] = {
358213,
},
["Hymne des Untergangs"] = {
358215,
358216,
},
["Runenwaffe ermächtigen"] = {
358225,
},
["[DNT] Blue Smoke"] = {
358233,
426453,
},
["[DNT] Smoke"] = {
358237,
},
["Brennende Stygia beschwören"] = {
358240,
},
["Knorkes Wellenreiterbrett"] = {
358244,
},
["Firims Kernanzapfer"] = {
358248,
358275,
359562,
359681,
359682,
359683,
360523,
360534,
360540,
360559,
360563,
363366,
363375,
363381,
363389,
363391,
363395,
363397,
363401,
365584,
366760,
366764,
},
["Interact (Summon Restless Wave) [DNT]"] = {
358249,
},
["Arvillowellenjäger"] = {
358251,
},
["Adamant Vaults Bonus Toast"] = {
358253,
},
["Schleimschnappen"] = {
358254,
},
["Use Attack Fist 1H Off"] = {
358257,
},
["Verwünschung des Gladiators"] = {
358259,
360090,
363715,
},
["Gleichgewicht wiederfinden"] = {
358263,
},
["Stand anpassen"] = {
358266,
},
["Neopartikelgeladen"] = {
358276,
},
["Geflüster der Ewiglebenden"] = {
358277,
},
["Zusammensetzen"] = {
358278,
363809,
366956,
401085,
405896,
471342,
1213755,
1213756,
1214328,
1214329,
1272083,
1272104,
},
["Ruhelose Wellen"] = {
358280,
},
["See Reward [DNT]"] = {
358282,
},
["Reward Received [DNT]"] = {
358283,
},
["Schlüsselsteinaffix hinzufügen: Gequält"] = {
358284,
},
["[DNT] Sound Success"] = {
358287,
358288,
358289,
358290,
358291,
420233,
420391,
},
["[DNT] Sound Fail"] = {
358292,
358293,
358294,
358295,
358296,
},
["Essenzausstoß"] = {
358297,
358300,
358303,
358310,
},
["Energieerschöpfung"] = {
358301,
},
["Ping Ve'nari To Move (DNT)"] = {
358304,
},
["Entropische Detonation"] = {
358307,
},
["Accelerando!"] = {
358311,
359019,
},
["Seelenverzerrter Todeswandler"] = {
358319,
},
["\"Geliehene\" Macht"] = {
358320,
},
["Play IGC Scene [DNT]"] = {
358324,
},
["Vortex des Leidens"] = {
358333,
358336,
358337,
},
["Left Arena of Glory (DNT)"] = {
358335,
},
["Cosmetic - ReadySpellDirected Breakable (Water)"] = {
358340,
},
["[DNT] Capture Visual Drab Gromit"] = {
358341,
},
["Brutale Stacheln"] = {
358342,
358352,
358360,
358365,
},
["Störschrei"] = {
358344,
384365,
384367,
},
["[DNT] Strength to Weakness Abandon"] = {
358346,
},
["Überwältigendes Schmettern"] = {
358348,
},
["Bildnis der Qual"] = {
358353,
358357,
358358,
358359,
358361,
},
["Weltenfressender Riss"] = {
358363,
358374,
358375,
358996,
},
["Weltenfressende Kugel"] = {
358370,
},
["Wirbelnde Geißel"] = {
358372,
358373,
358615,
358649,
},
["[DNT] Heirmir Teleport"] = {
358377,
},
["Cancel Aura - Movie"] = {
358378,
},
["channel beam visual [dnt]"] = {
358381,
},
["Ability Callout Enter Phase Start 01"] = {
358383,
},
["Summon Death Gate - Sound Only"] = {
358387,
},
["Ability Callout Enter Phase Start 02"] = {
358389,
},
["Ability Callout Enter Phase Start 03"] = {
358391,
},
["Ability Callout Phase End 01"] = {
358392,
},
["Ability Callout Phase End 02"] = {
358393,
},
["Ability Callout Phase End 03"] = {
358394,
},
["Zerschmetternde Hufe"] = {
358396,
},
["Despawn Swagsnout Gromit (DNT)"] = {
358397,
},
["Seltsame Vision"] = {
358399,
},
["Ability Callout Phylactery Destroyed 01"] = {
358400,
},
["[DNT]Imposter Clean Up"] = {
358401,
},
["Fishing (Cosmetic)"] = {
358402,
},
["Prüfung des Zweifels"] = {
358404,
},
["Ability Callout Phylactery Destroyed 02"] = {
358405,
},
["Ability Callout Dark Evocation 01"] = {
358406,
358513,
},
["Ability Callout Dark Evocation 02"] = {
358407,
358559,
},
["Ability Callout Demolish 01"] = {
358408,
},
["Ability Callout Demolish 02"] = {
358409,
},
["Channel: Lava (CustomSpell03) [DNT]"] = {
358413,
},
["Powerup: Summon Lava Orb [DNT]"] = {
358414,
},
["Powerup: Drop Lava Orb [DNT]"] = {
358415,
},
["Slowing Field"] = {
358416,
},
["Channel: Lava Orb (Can Move) [DNT]"] = {
358417,
378432,
},
["Channel: Lava to Target (Orb) [DNT]"] = {
358418,
},
["Channel: Lava Orb (From Ground) [DNT]"] = {
358419,
},
["Ability Callout Frost Blast 01"] = {
358420,
},
["Ability Callout Frost Blast 02"] = {
358421,
},
["Channel: Sleep Zzz (With Aggro Change) - Head"] = {
358422,
},
["Sturm des Flammenbringers"] = {
358424,
},
["Mystisches Wasser trinken"] = {
358432,
},
["Todesmesser"] = {
358433,
358434,
358463,
358499,
358516,
},
["Verschmolzener Seelenschild"] = {
358436,
},
["Seelengeschmiedeter Atem"] = {
358444,
},
["Seelengeschmiedete Flamme"] = {
358445,
},
["Gefallene Reiter"] = {
358446,
359018,
},
["Seelengeschmiedeter Glutsturm"] = {
358448,
358451,
358453,
358454,
358455,
},
["Gefallener Reiter"] = {
358456,
358467,
},
["Ability Callout Glacial Wrath 01"] = {
358457,
},
["Ability Callout Glacial Wrath 02"] = {
358458,
},
["Zerstörerische Gier"] = {
358462,
359014,
},
["9.1 - Torghast Raid - Encounter - Tarragrue - SOUND ONLY [DNT]"] = {
358469,
},
["9.1 - Torghast Raid - Encounter - Eye - SOUND ONLY [DNT]"] = {
358470,
},
["9.1 - Torghast Raid - Encounter - The Nine - SOUND ONLY [DNT]"] = {
358471,
},
["9.1 - Torghast Raid - Encounter - Garrosh Dormazain - SOUND ONLY [DNT]"] = {
358472,
},
["9.1 - Torghast Raid - Encounter - Fatescribe - SOUND ONLY [DNT]"] = {
358473,
},
["9.1 - Torghast Raid - Encounter - Ner'zhul - SOUND ONLY [DNT]"] = {
358474,
},
["9.1 - Torghast Raid - Encounter - Painsmith - SOUND ONLY [DNT]"] = {
358476,
},
["9.1 - Torghast Raid - Encounter - Kel'Thuzad - SOUND ONLY [DNT]"] = {
358478,
},
["Disharmonisches Klagen"] = {
358481,
},
["Schreckliche Woge"] = {
358483,
},
["9.1 - Torghast Raid - RP - SOUND ONLY [DNT]"] = {
358487,
},
["9.1 - Torghast Raid - Trash - SOUND ONLY [DNT]"] = {
358489,
},
["9.1 - Torghast Raid - MiniBoss - SOUND ONLY [DNT]"] = {
358490,
},
["9.1 - Torghast Tower - MiniBoss - SOUND ONLY [DNT]"] = {
358491,
},
["9.1 - Torghast Tower - RP - SOUND ONLY [DNT]"] = {
358492,
},
["9.1 - Torghast Tower - Trash - SOUND ONLY [DNT]"] = {
358493,
359213,
},
["Splitter extrahieren"] = {
358498,
},
["[DNT] The Fatescribe Revealed RTC"] = {
358500,
},
["Ability Callout Howling Blizzard 01"] = {
358502,
},
["Ability Callout Howling Blizzard 02"] = {
358503,
},
["Verrottender Griff"] = {
358506,
},
["Ability Callout Oblivion's Echo 01"] = {
358507,
},
["Ability Callout Oblivion's Echo 02"] = {
358508,
},
["[DNT] Summon Taxi"] = {
358509,
358639,
446629,
},
["Vortex des Todes"] = {
358510,
},
["[DNT] Create Greater Phial"] = {
358512,
},
["Ability Callout Onslaught of the Damned 01"] = {
358514,
},
["Ability Callout Onslaught of the Damned 02"] = {
358515,
},
["Explodierendes Licht"] = {
358529,
358531,
358533,
358535,
358536,
358537,
450923,
450926,
450928,
},
["Tapfere Lanzen"] = {
358530,
358799,
},
["Hinreichende Verkleidung"] = {
358541,
358626,
},
["Jaina Conversation Post-RTC"] = {
358542,
},
["Erhöhte Reliktbeute"] = {
358545,
361848,
361850,
},
["Kill Credit: Compass Examined"] = {
358547,
},
["Aufzug"] = {
358551,
},
["[DNT] Summon Pari"] = {
358554,
},
["Mi Obet"] = {
358555,
364807,
364809,
364810,
364813,
364817,
},
["[DNT] Dock Introductions"] = {
358557,
},
["Drachenbegleiteratem"] = {
358561,
},
["Harsche Unterweisung"] = {
358562,
358564,
358565,
358566,
358567,
358568,
358569,
358570,
358571,
358572,
359181,
359182,
359183,
359184,
359185,
},
["Sicherheitsscan"] = {
358563,
358599,
},
["Verdammnisstoß"] = {
358573,
},
["Täuschender Doppelgänger"] = {
358576,
358577,
358578,
358581,
},
["Zermürbendes Leid"] = {
358579,
},
["Schlundgebundener Vorstoß"] = {
358580,
358582,
},
["Sturm des Auflösers"] = {
358583,
358584,
358585,
},
["Essenzbombe"] = {
358587,
1236792,
1236803,
},
["Gnadenlos"] = {
358588,
358589,
358592,
358596,
358602,
358805,
},
["[DNT] Dominated"] = {
358591,
},
["Blitzende Klinge"] = {
358593,
358594,
358595,
420002,
420003,
420004,
},
["[DNT] Kleia Title Change"] = {
358597,
},
["Schmerznova"] = {
358598,
},
["Animaentladung"] = {
358603,
358604,
358606,
},
["Reset Ritual on Quest Abandon [DNT]"] = {
358605,
},
["Hallende Schreie"] = {
358612,
358614,
},
["Ausgedörrtes Schmettern"] = {
358628,
},
["Dungeonkompendiumsmarken"] = {
358629,
},
["Zehrende Bürde"] = {
358636,
},
["Schwebendes Gebräu"] = {
358643,
},
["Brennende Munition"] = {
358645,
},
["Ausverkauft"] = {
358647,
358650,
},
["[DNT] Nadjia Clone Ping"] = {
358651,
},
["Peiniger besiegt"] = {
358652,
},
["[TEMP] Flight"] = {
358658,
},
["[DNT] Placeholder"] = {
358659,
358660,
358661,
358662,
},
["Tormentor Defeated Complete Quest"] = {
358664,
},
["[DNT] Update Interactions (Self) (Aura Applied/Removed)"] = {
358675,
},
["[DNT] Generic Spell"] = {
358676,
358677,
358678,
359460,
359461,
359485,
359735,
359736,
367539,
367540,
367541,
367542,
367543,
367544,
367545,
367546,
367547,
367548,
1288183,
1288898,
},
["[DNT] Necklace Swap"] = {
358680,
},
["Jaithys die Gefängnisklinge"] = {
358682,
},
["Sühne des Gefallenen Königs"] = {
358683,
},
["Seelendunkelheit"] = {
358690,
358692,
},
["Seelenwut"] = {
358691,
358693,
},
["Schattennähren"] = {
358695,
358697,
358698,
359253,
359262,
359264,
359266,
},
["Tödliches Schicksal"] = {
358699,
},
["Runenschreiben"] = {
358700,
358701,
358702,
},
["Selbstreplikation"] = {
358714,
},
["Schneller Biss"] = {
358725,
358730,
},
["Blitzender Fang"] = {
358726,
},
["[DNT] De-level Keystone"] = {
358754,
360058,
418452,
},
["Channel: Earth Orb (From Ground) [DNT]"] = {
358757,
},
["Zerschmetterte Bestimmung"] = {
358758,
388116,
},
["Wütender Wirbelwind"] = {
358762,
358763,
},
["Schäumender Hunger"] = {
358764,
358765,
},
["Betäubungsbaton"] = {
358766,
},
["[DNT] VO Area Trigger"] = {
358768,
},
["Schwarzer Schrei"] = {
358769,
},
["Entsetzlicher Schmerz"] = {
358770,
},
["Bindungen des Elends"] = {
358773,
358774,
358775,
358776,
358777,
},
["[DNT] Target Check"] = {
358778,
358779,
358781,
358880,
358881,
451806,
},
["Bindung des Elends"] = {
358780,
358782,
},
["[DNT] Set Keystone Map: The Necrotic Wake"] = {
358790,
},
["Check for Players - 60 Yards"] = {
358792,
358824,
},
["Orkus beschwören"] = {
358793,
358795,
},
["Xira die Hinterlistige"] = {
358796,
358797,
358798,
},
["[DNT] Set Keystone Map: Plaguefall"] = {
358808,
},
["[DNT] Set Keystone Map: Mists of Tirna Scithe"] = {
358809,
},
["[DNT] Set Keystone Map: Halls of Atonement"] = {
358810,
},
["[DNT] Set Keystone Map: Spires of Ascension"] = {
358811,
},
["[DNT] Set Keystone Map: Theater of Pain"] = {
358812,
},
["[DNT] Set Keystone Map: De Other Side"] = {
358813,
},
["[DNT] Set Keystone Map: Sanguine Depths"] = {
358814,
},
["[DNT] Create Rack Area Trigger"] = {
358818,
},
["Quests markieren"] = {
358819,
394351,
412645,
423727,
423729,
427527,
1214772,
1270177,
1301616,
1301623,
1301627,
1309884,
1311819,
},
["Cosmetic - Hearts Zzz"] = {
358826,
},
["[DNT] Eye Death"] = {
358838,
},
["[DNT] Ping Heart"] = {
358846,
},
["[DNT] Anvil Visual Stuff"] = {
358849,
359363,
},
["Anhänger: Ben Howell"] = {
358850,
},
["Der Rundblick des Auges"] = {
358866,
},
["Gurki"] = {
358882,
},
["Oswald"] = {
358883,
},
["Sassafras"] = {
358884,
},
["Goblin"] = {
358885,
},
["Waffel"] = {
358887,
},
["Pfannkuchen"] = {
358888,
},
["Unvollkommenes Allheilmittel"] = {
358889,
358890,
358891,
},
["Trank der Unsichtbarkeit"] = {
358900,
463362,
},
["Phiole mit Nurgashs Blut"] = {
358901,
},
["[DNT] Generic Door Collision Safety"] = {
358902,
},
["Die Geschichte von Maldraxxus"] = {
358903,
},
["Denathrius' privates Tagebuch"] = {
358904,
},
["Ballen mit kyrianischem Hellgarn"] = {
358906,
},
["Teller mit reifen Purianfrüchten"] = {
358907,
},
["Kleias besonderer Kuchen"] = {
358908,
},
["Dämonenschädel"] = {
358909,
},
["Knochen von Mortanis"] = {
358910,
},
["Jadebrocken"] = {
358911,
},
["Auge von Valinor"] = {
358912,
},
["Vulperaflöte"] = {
358913,
},
["Harfe von Marasmius"] = {
358914,
},
["Aromatische Gewürze"] = {
358915,
},
["Myzas Spezialgewürz"] = {
358916,
},
["Ausbalanciertes Schwert"] = {
358917,
},
["Perfekte Replik von Remornia"] = {
358918,
},
["Schwarzes Tor stabilisieren"] = {
358921,
},
["[DNT] Hammer"] = {
358923,
359060,
359061,
1314195,
},
["[DNT] Encounter Success Sound/Music"] = {
358924,
},
["[DNT] Encounter Fail Sound/Music"] = {
358925,
},
["Wachsamkeit der Nachtgeborenenwache"] = {
358927,
},
["JZB Test - AT - Level 01"] = {
358932,
},
["[DNT] Scene 11 - Conversation"] = {
358942,
},
["Realign Fate"] = {
358944,
},
["JZB Test - AT - Re-direct"] = {
358946,
},
["Zurück in den Staub"] = {
358948,
},
["JZB Test - AT - Level 02"] = {
358949,
},
["JZB Test - AT - Level 03"] = {
358950,
},
["Chaos Bane Visual Low"] = {
358952,
},
["Chaos Bane Visual High"] = {
358953,
},
["Revitalisierung"] = {
358954,
368910,
397363,
},
["JZB Test - AT - Self Damage"] = {
358955,
},
["JZB Test - AT - Self Damage Trigger"] = {
358956,
},
["Hide [DNT]"] = {
358957,
363702,
395374,
},
["Irrwischgespenstersehne"] = {
358958,
},
["Ätherische Befiederung"] = {
358959,
},
["Ewige Folter"] = {
358963,
},
["Dunkler Wind"] = {
358980,
},
["Verzerrter Schrei"] = {
358983,
},
["[DNT] OOC Visual"] = {
358984,
},
["[DPT] Unsichtbarkeitsprüfung"] = {
358987,
},
["JZB Test - AT - Level 04"] = {
359000,
},
["JZB Test - AT - Level 05"] = {
359001,
},
["JZB Test - AT - Player Damage"] = {
359008,
},
["Hippogryph von Val'sharah"] = {
359013,
},
["[DNT] Hexagon Movement 10 - Summon"] = {
359017,
},
["[DNT] Raid Warning"] = {
359021,
359022,
359023,
359024,
},
["Kosmetischer Mittlerenergieschild"] = {
359026,
},
["Drachenbegleiter springt hoch"] = {
359029,
},
["Firims Motivator"] = {
359037,
359047,
359055,
359088,
359089,
363057,
363064,
363069,
},
["Bodenausbruch"] = {
359041,
460449,
1242556,
1242587,
1242588,
},
["JZB Test - Area Trigger Ricochet Object"] = {
359043,
},
["Motiviertes Automa"] = {
359044,
363085,
},
["Kill Credit - POI (+ Conversation) [DNT]"] = {
359048,
},
["Q01 Conversation"] = {
359049,
375714,
},
["JZB Test - Area Trigger Ricochet - Visual Hit"] = {
359050,
},
["Test Aura - Purple Flame"] = {
359052,
},
["Test Aura - Purple Flame (No Icon)"] = {
359054,
},
["Gefüllt"] = {
359057,
359071,
359725,
},
["Geschosse abbrechen"] = {
359059,
},
["Legion Timewalking Marker"] = {
359069,
363386,
},
["Ewigkeitswoge"] = {
359073,
359077,
359090,
382411,
387839,
431191,
431192,
431238,
431251,
},
["Kontrollierte Automahülle"] = {
359074,
359075,
359737,
359738,
359739,
359740,
},
["Smoke Bomb [DNT]"] = {
359080,
},
["Zeichen der Legion"] = {
359082,
},
["[DND] RRR Set My Name - Car A"] = {
359083,
},
["[DND] RRR Set My Name - Car B"] = {
359084,
},
["[DND] RRR Set My Name - Car C"] = {
359085,
},
["[DND] RRR Set My Name - Car D"] = {
359086,
},
["[DND] RRR Set My Name - Car E"] = {
359087,
},
["[PH] Worm Boss Phase"] = {
359094,
},
["Gefallener Ansturm"] = {
359096,
},
["[DNT] Credit: Nu-arak"] = {
359097,
},
["[DNT] Activate GCD"] = {
359115,
391221,
},
["Broker Carry Crate Aura"] = {
359120,
},
["[DNT] Kill Credit to Player Only"] = {
359121,
359814,
360359,
440036,
443567,
443797,
443798,
},
["Al'firim"] = {
359125,
},
["Saezurah"] = {
359126,
},
["[DNT] Ping: Automa Console"] = {
359127,
},
["[DNT] Ping: Pari Defended"] = {
359130,
},
["[DNT] Credit: Main Console"] = {
359131,
},
["Kill Credit: Q5 Visit [DNT]"] = {
359133,
},
["Open Window: Black Dragon - Assault Tent [DNT]"] = {
359136,
},
["Contribute: Writ of Construction (1) [DNT]"] = {
359137,
},
["Kosmische Gruften 1"] = {
359139,
},
["Kosmische Gruften"] = {
359140,
359141,
359268,
},
["Need: Resource 1 [DNT]"] = {
359142,
},
["Kosmische Gruften 2"] = {
359143,
},
["Ping Add"] = {
359145,
},
["[DNT] Credit: Pari Defended"] = {
359146,
},
["Bestiariumsphase"] = {
359148,
},
["Nicht autorisiert"] = {
359149,
},
["[PH] Test: Summon"] = {
359153,
359157,
359161,
359162,
359200,
},
["Seelenleck"] = {
359154,
},
["Choice: Black Dragon - Assault Forge [DNT]"] = {
359155,
},
["Choice: Black Dragon - Assault Barricade [DNT]"] = {
359160,
},
["Aufwertungsland, Szenarioschritt"] = {
359163,
},
["Objective: Ritual [DNT]"] = {
359165,
},
["Blockadenbrecherschild"] = {
359166,
},
["Wilde Welle"] = {
359179,
},
["Summon: Baron Flaka [DNT]"] = {
359186,
},
["Contribute: Tempered Djaradin Steel (5) [DNT]"] = {
359207,
},
["Progeniumwolke"] = {
359212,
},
["Angriff auf die Drachenfluchfestung"] = {
359214,
},
["Reihenquälung"] = {
359215,
},
["Lavabelagerung"] = {
359216,
359217,
},
["Obsidiangranaten"] = {
359218,
},
["Belagerungsschmied Thrasix"] = {
359219,
},
["Obsidiansprengstoff"] = {
359220,
359221,
},
["Bolstering Visual [DNT]"] = {
359223,
359224,
},
["Open Window: Explorer- Climbing Gear (Dirt) [DNT]"] = {
359225,
},
["Looted Chest [DNT]"] = {
359227,
367344,
},
["Herzlichtvombata"] = {
359229,
},
["Neugieriger Kristallschnüffler"] = {
359230,
365064,
},
["Dunkler Vombata"] = {
359231,
365065,
},
["Geschmückter Vombata"] = {
359232,
365068,
},
["Lanze"] = {
359233,
359257,
361324,
365281,
368951,
374859,
},
["Magmakönig Darjonic"] = {
359234,
},
["Rückgewinnungsform"] = {
359235,
360859,
362610,
368835,
419938,
},
["Verlagerungsform"] = {
359236,
361557,
368950,
},
["Open Window: Blue Dragon - Teleport [DNT]"] = {
359239,
},
["Konstruktionsprisma"] = {
359240,
},
["Gefäßstrahl"] = {
359245,
359254,
},
["Späherteleportationsnetzwerk"] = {
359246,
},
["Aufgedeckt abbrechen"] = {
359255,
359256,
},
["[DNT] Proto Avian Periodic Bird Call - Sound Only"] = {
359259,
},
["Fokussierte Desintegration"] = {
359265,
359269,
359270,
1282110,
},
["Kosmische Gruften 4"] = {
359267,
},
["[DNT] Generic - Wind Channel Omni"] = {
359272,
},
["[DNT] Generic - Wind Missile with Precast"] = {
359273,
},
["[DNT] Generic - Wind Missile with Precast, Drunken"] = {
359274,
},
["Geweihter Protohirsch"] = {
359276,
},
["Gemarterter Zerethhirsch"] = {
359277,
365042,
},
["Todesläufer"] = {
359278,
365045,
},
["Genesispartikel"] = {
359281,
},
["[DNT] Kill Credit: Scryer"] = {
359283,
},
["Navarros Rucksack"] = {
359307,
},
["Protoformgitter manifestieren"] = {
359314,
},
["Wen Lo, die Seele des Flusses"] = {
359317,
},
["Segelnder Zauberfoliant"] = {
359318,
},
["Central Circle Area Trigger Test"] = {
359331,
},
["Pillar Hole Area Trigger Test"] = {
359332,
},
["Leerer Steinsuppenkessel"] = {
359333,
359340,
364567,
364608,
},
["Rekonstitutionsblitz"] = {
359334,
},
["Konstruktionsfenster: Steinsuppenkessel"] = {
359335,
},
["Steinsuppenkessel vorbereiten"] = {
359336,
},
["Dekonstruktionsstern"] = {
359337,
},
["Dekonstruktion"] = {
359338,
360246,
},
["Contribute Ingredients - Stone Soup (DNT)"] = {
359342,
359924,
359925,
359927,
},
["Rekonstitutionsfeld"] = {
359343,
},
["[DND] Dance Crew A - Represent!"] = {
359344,
},
["[DND] Dance Crowd Cheer"] = {
359345,
},
["[DNT] Kodah Conversation"] = {
359351,
},
["[DND] Dance Crew B - Represent!"] = {
359352,
},
["[DND] Dance Crew C - Represent!"] = {
359353,
},
["[DNT] Sound Test - LotP Spell Attachment"] = {
359358,
},
["Deckenstrahl"] = {
359360,
},
["Bronzeflügelvespid"] = {
359364,
365047,
},
["Credit - Animaflow Used  [DNT]"] = {
359365,
},
["Summ"] = {
359366,
365048,
},
["Geschmiedeter Tückenflügler"] = {
359367,
365049,
},
["[DNT] Send Big Jellyfish Rise Event"] = {
359370,
},
["[DNT] Progenitor Hologram"] = {
359371,
360293,
},
["Schlundadaptierter Raptora"] = {
359372,
365051,
},
["Raptorasturzflieger"] = {
359373,
365052,
},
["Negationsschutz"] = {
359374,
359375,
359414,
},
["Bronzener Helicid"] = {
359376,
365073,
},
["Gescheiterter Flitzopodenprototyp"] = {
359377,
365074,
},
["Scharlachroter Helicid"] = {
359378,
365076,
},
["Schimmernder Aurelid"] = {
359379,
},
["Tiefenpirscher"] = {
359380,
},
["Kryptischer Aurelid"] = {
359381,
},
["[DNT] CastReagentSpell"] = {
359382,
},
["Schlundgebundene Barriere"] = {
359386,
},
["[DND] Kill Credit: Easy Pass"] = {
359388,
},
["[DND] Kill Credit: Easy Victory"] = {
359389,
},
["[DND] Kill Credit: Medium Pass"] = {
359390,
},
["[DND] Kill Credit: Medium Victory"] = {
359391,
},
["[DND] Kill Credit: Hard Pass"] = {
359392,
},
["[DND] Kill Credit: Hard Victory"] = {
359393,
},
["[DND] Kill Credit: Fail"] = {
359394,
},
["Genesiskrabbler"] = {
359401,
365055,
},
["Tarachnidenkriecher"] = {
359402,
365056,
},
["Unergründlicher Krabbler"] = {
359403,
365057,
},
["Verlustverzerrter Todeswandler"] = {
359407,
},
["Göttlicher Kuss von Ohn'ahra"] = {
359408,
395644,
},
["Ottuk des Iskaarahändlers"] = {
359409,
},
["Negationszone"] = {
359410,
},
["[DNT] Summon Ambusher"] = {
359411,
396863,
397619,
405873,
1255841,
1256128,
1256220,
1267174,
},
["Goldplattenbufonid"] = {
359413,
365058,
},
["Pelagos"] = {
359416,
359417,
365838,
365839,
},
["Aura to check for grouped interact(DNT)"] = {
359418,
},
["[DND] Automa Core"] = {
359419,
},
["Eindämmungsfalle"] = {
359426,
359446,
359447,
359451,
359452,
359717,
360395,
360396,
360615,
365811,
368774,
1218997,
1218998,
1219003,
1219029,
1219031,
},
["Automakern"] = {
359427,
359982,
359983,
},
["[DNT] Test Sound Progenitor Bolt"] = {
359428,
},
["[DNT] Ping Clones 2"] = {
359443,
},
["TEST [DNT]"] = {
359444,
},
["credit [DNT]"] = {
359448,
359449,
},
["Vezzeran Teleport [DNT]"] = {
359450,
},
["Forschungsdaten gesammelt"] = {
359456,
},
["[DNT] Sorceress MC Immunity"] = {
359457,
},
["Phasenreichweite"] = {
359459,
},
["Tanzmaschine"] = {
359464,
359466,
359468,
359469,
},
["Aufkommende Dispersion"] = {
359474,
},
["Play IGC: Anduin"] = {
359476,
359477,
367159,
},
["Herrschaftskern"] = {
359480,
359481,
359483,
359484,
361110,
},
["[DNT] Generic Primus Image Shader"] = {
359482,
},
["Fugalisches Protoschloss"] = {
359488,
366046,
366108,
},
["Massenmahlung - Erste Blume"] = {
359490,
},
["Massensondierung von Progenium"] = {
359492,
},
["Stygische Bindungen"] = {
359493,
},
["[DNT] Test Sound Progenitor Nova"] = {
359497,
},
["[DNT] Test Sound Progenitor Big Cone"] = {
359498,
},
["[DNT] Test Sound Progenitor Big Bolt"] = {
359499,
},
["[DNT] Wave Event Cover"] = {
359501,
},
["[DNT] Ping Actors"] = {
359504,
359628,
412749,
},
["[DNT] Broker Flare Area Trigger"] = {
359506,
},
["Enthüller"] = {
359507,
},
["[DNT] Ping Taelia"] = {
359508,
},
["Anima Cell Spawn Cover [DNT]"] = {
359509,
},
["Helm der Herrschaft"] = {
359513,
359591,
359691,
363749,
},
["[DNT] Fight Me"] = {
359516,
},
["[DNT] Ping Darion"] = {
359519,
361406,
361408,
},
["Ziel anpingen"] = {
359527,
359697,
363153,
444293,
},
["[DNT] Accept Quest Conversation"] = {
359529,
},
["Der 18. Geburtstag von WoW"] = {
359530,
},
["Schöpfungskatalysator"] = {
359534,
368843,
368966,
368967,
368968,
},
["Schöpfungskatalysator 1"] = {
359535,
},
["Schöpfungskatalysator 2"] = {
359536,
},
["Abschreckendes Schmettern"] = {
359538,
},
["[DNT-TEST] Leg Day"] = {
359540,
},
["[DNT-TEST] Temporary Death Screen Effect"] = {
359541,
},
["[DNT-TEST] Time To Save Friends!"] = {
359542,
},
["Auswendig lernen"] = {
359543,
362082,
362095,
362098,
362101,
367488,
},
["Erfülltes Bollwerk"] = {
359544,
359547,
359567,
},
["Carzinisierter Zerethhirsch"] = {
359545,
},
["Urplacodermköder"] = {
359558,
},
["Archetyp des Fokus beschwören"] = {
359559,
},
["[DNT] First Fragment"] = {
359563,
359564,
359583,
},
["[DNT] Second Fragment"] = {
359568,
359569,
359586,
},
["[DNT] Third Fragment"] = {
359570,
359572,
359588,
},
["Späherkarte - Torghastauswahl abgeschlossen"] = {
359574,
},
["[DNT] Cancel All Fragments"] = {
359576,
},
["[DNT] Cancel First Fragment"] = {
359577,
},
["[DNT] Cancel Second Fragment"] = {
359578,
},
["[DNT] Cancel Third Fragment"] = {
359579,
},
["Schlundsprung nach Torghast"] = {
359581,
359582,
},
["JDP - Test - Enchants"] = {
359584,
},
["Eingabe"] = {
359585,
},
["Blutiges Picken"] = {
359587,
366075,
},
["[DNT] Ping Librarian"] = {
359589,
359598,
},
["Deresolution"] = {
359590,
359608,
359610,
359686,
359687,
359694,
360375,
364345,
364391,
366365,
368741,
},
["[DNT] Ping Clones in Site Vo"] = {
359594,
},
["[DNT] Add Helm Aura"] = {
359595,
},
["[DNT] Award Kill Credit"] = {
359597,
371645,
405856,
407132,
407140,
407673,
414622,
419847,
421803,
422395,
423524,
465495,
468507,
1213281,
1213775,
1213800,
1225829,
},
["Teleport nach Oribos"] = {
359602,
},
["[DNT] Cancel Helm Override"] = {
359603,
},
["Resonantes Echo beschwören"] = {
359604,
},
["Omnipotenzialkern beschwören"] = {
359605,
},
["Geordy beschwören"] = {
359606,
},
["Kill Credit: Destroy Rubble 1 [DNT]"] = {
359611,
},
["Kill Credit: Destroy Rubble 2 [DNT]"] = {
359613,
},
["Ping Worker Automa [DNT]"] = {
359614,
},
["Kill Credit: Destroy Rubble 3 [DNT]"] = {
359615,
},
["[DNT] Progenitor Barrier"] = {
359616,
},
["[DNT] Ping Bolvar"] = {
359619,
359646,
},
["Befreiter Slyvern"] = {
359622,
},
["Verdorrender Hieb"] = {
359629,
361415,
361435,
},
["Wissenskonsole"] = {
359636,
},
["[DNT] Summon Bolvar's Memories"] = {
359645,
364702,
364704,
364705,
364706,
364710,
364711,
},
["[DNT] Rana Frightened"] = {
359652,
},
["Dispersionssperrfeuer"] = {
359653,
359684,
},
["[DNT] Reforge the Helm"] = {
359654,
},
["Aegis der Sturmfresserin"] = {
359655,
369431,
},
["Ve'nish Flee at Max Level (DNT)"] = {
359656,
},
["Mal des Handwerkers IV"] = {
359661,
359662,
359663,
359664,
359665,
359666,
},
["[DND] Guardian Pings Automa 01"] = {
359667,
},
["Mal des Handwerkers der Ersten"] = {
359669,
359670,
359671,
359672,
359673,
359674,
},
["[DND] Guardian Pings Automa 02"] = {
359675,
373898,
},
["[DNT] Pick Up Package"] = {
359676,
369124,
},
["[DND] Summoner Gossip"] = {
359677,
361494,
363310,
},
["Ausrüstungszauber"] = {
359678,
359719,
360131,
},
["Schildverstärkungsset"] = {
359679,
},
["[DND] Awaken Visual"] = {
359680,
},
["Kill Credit: Q5 Door [DNT]"] = {
359695,
},
["Geschädigt"] = {
359696,
364440,
},
["Vernichtungswelle"] = {
359698,
359704,
},
["Enigmenterfüllt"] = {
359699,
},
["Rudiment der Ewigen"] = {
359700,
359701,
359702,
359703,
},
["Progenityper"] = {
359705,
},
["{DNT} Cancel Shield Repair Aura"] = {
359707,
},
["[DNT] First Complex"] = {
359709,
},
["Beschwören: Schlundgebundener Riese"] = {
359711,
359712,
},
["Door Shield [DNT]"] = {
359718,
},
["Lichtsplitterstrahl"] = {
359720,
360977,
360990,
361298,
361309,
361312,
364231,
364317,
367144,
373760,
},
["[DNT] Cancel Helm of Domination"] = {
359721,
},
["[DNT] Cancel Summoned Giant"] = {
359722,
},
["[DNT] Ping Summoned Giant"] = {
359723,
},
["Auf Kbato reiten"] = {
359726,
359730,
},
["Vertrag: Die Erleuchteten"] = {
359731,
},
["Verlangsamendes Stampfen"] = {
359733,
},
["Kraterexplosion"] = {
359734,
360010,
},
["Zertrümmerndes Schmettern"] = {
359743,
},
["Schallender Angriff"] = {
359749,
359750,
360064,
},
["Divergente Energie"] = {
359752,
359940,
},
["Quest Launch - Ch 6 Breadcrumb Quest Name TBD [DNT] - DEPRECATED"] = {
359753,
},
["Periodic Push - Breadcrumb Name TBD (DNT)"] = {
359754,
},
["[DNT] Damage Reduction"] = {
359757,
359759,
},
["[DNT] Kill Credit to Player"] = {
359758,
466468,
},
["Archetyp der Entdeckung beschwören"] = {
359760,
},
["Steingeborenen platzieren"] = {
359762,
},
["Kbato-Kai"] = {
359763,
},
["Kbatos Schlag"] = {
359764,
359765,
},
["Pocopocs Skarabid"] = {
359766,
},
["[DNT] The Prince's Carriage - Clean Up"] = {
359767,
},
["Push Quest 2 [DNT]"] = {
359769,
},
["Gefräßiges Eingraben"] = {
359770,
359777,
364893,
366399,
},
["Bestienlabyrinthjagd"] = {
359772,
},
["[DNT] Ping Wave Controller"] = {
359773,
365507,
},
["[DNT] Ongoing Wave"] = {
359774,
365508,
366169,
407180,
},
["[DNT] Wave 2 Complete"] = {
359775,
365512,
473500,
},
["[DNT] Wave 4 Complete"] = {
359776,
365514,
473516,
},
["Ephemerastaub"] = {
359778,
360104,
360106,
},
["[DNT] The Nathrezim - Mal'Ganis Fight Trigger"] = {
359780,
},
["[DNT] Warning Aura B"] = {
359782,
},
["[DNT] Ping Wave Controller- Wave Complete"] = {
359783,
},
["[DNT] Mal'Ganis Defeat - Force Cast"] = {
359784,
},
["Vertrag: Erleuchtete Mittler"] = {
359786,
},
["[DNT] Warning Aura A"] = {
359787,
},
["Hydraulik, mittel auf niedrig"] = {
359788,
},
["Hydraulik, niedrig auf mittel"] = {
359789,
},
["Hydraulik, mittel auf hoch"] = {
359790,
},
["Aufgeladener Kern"] = {
359792,
359800,
359803,
360027,
},
["Schwirrende Setzlinge"] = {
359793,
361361,
},
["Hydraulik, hoch auf mittel"] = {
359795,
},
["Hydraulik, niedrig auf hoch"] = {
359796,
},
["Quest Launch - Ch 7 Breadcrumb Quest  \"Our Only Hope\" (MDE)"] = {
359798,
},
["Periodic Push - Breadcrumb Name \"Our Only Hope\""] = {
359799,
},
["Hydraulik, hoch auf niedrig"] = {
359802,
},
["Murkastrasza"] = {
359805,
},
["[DNT] Second Complex"] = {
359806,
},
["[DNT] Third Complex"] = {
359807,
},
["[DNT] Dust Aura Trigger"] = {
359808,
},
["[DND] Ride Vehicle"] = {
359810,
363302,
},
["Wühlenden Vombata beschwören"] = {
359813,
},
["Bedrohliche Aura"] = {
359815,
364874,
},
["Traumflug"] = {
359816,
362361,
362362,
363502,
},
["Progenitorgewächs"] = {
359822,
362574,
364363,
},
["Selbst auflösen"] = {
359825,
359827,
359840,
359864,
359865,
359885,
359887,
360401,
360402,
360546,
},
["Progenitorbot steuern"] = {
359826,
},
["Progenitor Bot Area Trigger - Damage"] = {
359830,
},
["Pocopocs Tarachnid"] = {
359831,
},
["9.2 Kugel tragen"] = {
359832,
},
["Progenitorbot verlassen (Teleport)"] = {
359833,
},
["Progenitorbot verlassen (kein Teleport)"] = {
359834,
},
["Builder Charge [DNT]"] = {
359835,
},
["Pocopocs Helicid"] = {
359836,
},
["Credit - Fractal Formation A Examined  [DNT]"] = {
359837,
},
["9.2 Kugel benutzen"] = {
359841,
},
["Umschlungener Traumweber"] = {
359843,
},
["[DND] Summon Guardian"] = {
359848,
},
["Alle Säulen oben"] = {
359849,
},
["Cosmetic - State Dead (Animation Kit) JIRO"] = {
359850,
},
["Improvisierte Waffe"] = {
359851,
359852,
},
["Alle Säulen mittig"] = {
359853,
},
["Alle Säulen unten"] = {
359854,
},
["Drakks"] = {
359855,
},
["\"Waffen\"wurf"] = {
359859,
359860,
},
["Archetyp der Bewegung beschwören"] = {
359863,
},
["Pocopocs Vombata"] = {
359866,
},
["Kosmischer Heiltrank"] = {
359867,
359870,
},
["Fegende Schwünge"] = {
359871,
359873,
364144,
},
["Pocopocs Geomentar"] = {
359878,
},
["Bot werfen"] = {
359880,
359886,
},
["9.2 Bot tragen"] = {
359884,
},
["Vantusrune: Mausoleum der Ersten"] = {
359889,
359890,
},
["Vantusrune: Verteidigungssystem der Progenitoren"] = {
359892,
359893,
},
["Archetyp der Animation beschwören"] = {
359898,
},
["Säulenkollision"] = {
359899,
359900,
369387,
369388,
},
["Wurmlochkiefer"] = {
359908,
359913,
},
["Anima Cell A Summon [DNT]"] = {
359912,
},
["Anima Cell B Summon [DNT]"] = {
359914,
},
["Anima Cell C Summon [DNT]"] = {
359915,
},
["Anima Cell D Summon [DNT]"] = {
359916,
},
["Kill Credit: Q6 Console 1 [DNT]"] = {
359918,
},
["Kill Credit: Q6 Console 2 [DNT]"] = {
359919,
},
["Kill Credit: Q6 Console 3 [DNT]"] = {
359920,
},
["Kill Credit: Q6 Console 4 [DNT]"] = {
359921,
},
["Kill Credit: Q6 Console 5 [DNT]"] = {
359922,
},
["Emeni anpingen"] = {
359926,
},
["In Area"] = {
359928,
},
["Wissenskodex ausgeben"] = {
359931,
},
["Schub"] = {
359933,
384262,
436028,
455670,
464125,
464127,
464128,
464129,
464130,
464131,
464132,
464133,
464134,
464135,
471755,
1215073,
1215074,
1215078,
},
["[PH] Color Picker"] = {
359935,
},
["Hühnerseele"] = {
359938,
359939,
},
["Refraktionsmantel"] = {
359942,
},
["Wahrheit offenbaren"] = {
359944,
},
["Doppelstrahlentzünden"] = {
359946,
},
["Automazorn"] = {
359948,
},
["Beschwören: Annelid"] = {
359952,
},
["Mampfer"] = {
359953,
},
["[DNT] Damage Self"] = {
359954,
},
["``[DNT] Damage"] = {
359955,
},
["[DNT] Ping Wave Controller - Quest Accept"] = {
359957,
},
["Lechzende Klauen"] = {
359960,
359964,
362714,
366549,
366550,
366553,
},
["Geöffnete Adern"] = {
359963,
366551,
},
["Otterseele"] = {
359968,
},
["Katzenseele"] = {
359974,
},
["Rissschlund"] = {
359975,
359976,
},
["Zusammendrücken"] = {
359977,
},
["Dismiss Core Bot (DNT)"] = {
359984,
},
["Ephemerer Einschlag"] = {
359985,
359986,
360023,
360024,
360029,
360094,
360129,
360130,
},
["Protoformkaskade"] = {
359987,
363018,
364652,
368853,
},
["Gemampft"] = {
359991,
},
["Beschwören: Staubwirbel"] = {
359993,
359994,
},
["[DND] Ride Customizer Vehicle"] = {
359995,
},
["[DND] Ping Customizer Vehicle for Indirect Ride"] = {
359997,
},
["[PH] Override Spells"] = {
360002,
},
["Eindämmungslager"] = {
360005,
360011,
360368,
360383,
360387,
},
["Wolke der Fäulnis"] = {
360006,
360008,
360012,
360015,
360017,
360181,
360182,
360189,
360386,
366573,
366574,
366575,
366578,
368033,
368063,
},
["Magisch regulierter Automakern"] = {
360007,
360072,
360073,
360074,
},
["Bekannter Himmel"] = {
360009,
366646,
},
["Kosmisches Protogewebe"] = {
360013,
360045,
361020,
361394,
},
["Infusion: Leichenläuterung"] = {
360014,
360046,
360065,
360942,
360943,
},
["Akkolarischer Harmonisierungsstein"] = {
360016,
},
["[DND] Leave Vehicle Customizer"] = {
360018,
},
["[DND] Ping Pocopoc to Leave Customizer Vehicle"] = {
360019,
},
["Gewählte Identität"] = {
360022,
384590,
403617,
1253989,
1253991,
1253992,
},
["Ephemerer Bereich"] = {
360025,
},
["Saezurah anpingen"] = {
360026,
},
["Den Schatz der Verräter aufspüren"] = {
360030,
},
["Staubwirbel"] = {
360031,
456847,
},
["Beschwörung abbrechen: Staubwirbel"] = {
360032,
360034,
},
["[DND] Aggressive Coroutines Activated"] = {
360033,
},
["[DNT] Ping Summoned Bunny"] = {
360035,
},
["Pelagos anpingen"] = {
360036,
},
["Fiery Death [DNT]"] = {
360038,
},
["Beschützer beschwören"] = {
360039,
360040,
366546,
},
["Hetzer beschwören"] = {
360041,
360042,
},
["Heiler beschwören"] = {
360043,
360044,
},
["Aggressive Koroutinen aktiviert"] = {
360048,
},
["Explosives Wachstum"] = {
360049,
364344,
364347,
},
["Throw Explosive [DEPRECATED]"] = {
360051,
360052,
},
["Gefesselter Bolzen"] = {
360059,
365353,
1243573,
},
["[DNT] Ping Kyrian"] = {
360060,
},
["[DNT] Cancel All the Things"] = {
360061,
361281,
},
["[DND] Core as Vehicle Mount - Passenger Visual"] = {
360062,
},
["Pocopocrollen"] = {
360063,
362038,
365521,
},
["Schlundberührt"] = {
360066,
360294,
361471,
364982,
},
["Biting Cold [DNT]"] = {
360068,
},
["Kraftschmettern"] = {
360070,
366288,
366289,
},
["Carnage [DNT]"] = {
360071,
},
["Magisch regulierte Detonation"] = {
360075,
},
["Pocopoc beschwören"] = {
360078,
362639,
},
["[DNT] Tank Combo"] = {
360079,
406221,
},
["[DNT] Dust Bunny Summoned Text"] = {
360085,
},
["Kalibrierungen der Auslöschung"] = {
360087,
360091,
360099,
360116,
360309,
360310,
},
["Reinluftsegelerweiterung"] = {
360088,
360367,
360975,
},
["Hemmendes Heulen"] = {
360096,
},
["Warpkrankheit"] = {
360098,
},
["Gefäß"] = {
360100,
},
["Mysteriöser Kern"] = {
360103,
},
["Automakern freigeben"] = {
360105,
},
["Ephemerer Riss"] = {
360113,
360114,
361002,
367838,
},
["Zurückgewinnen"] = {
360115,
360965,
361580,
362052,
364966,
365970,
365973,
365974,
368684,
368691,
368692,
412642,
},
["Unterbrechung: Maschine der Auslöschung A"] = {
360117,
},
["[DNT] Grant Keystone (Timeworn)"] = {
360118,
1255960,
},
["[DND] [Gossip] Catch a Ride"] = {
360119,
},
["Heiler wählen"] = {
360120,
},
["Hetzer wählen"] = {
360121,
},
["Beschützer wählen"] = {
360122,
},
["Gequältes Banner des Opportunen"] = {
360123,
360124,
},
["Unberechenbare Genesismatrix"] = {
360126,
360370,
361287,
},
["School Absorb Test"] = {
360128,
},
["[DND] Mountable Automa Core"] = {
360132,
},
["Toccatianisches Protoschloss"] = {
360133,
},
["Unterbrechung: Maschine der Auslöschung B"] = {
360136,
},
["Unterbrechung: Maschine der Auslöschung C"] = {
360137,
},
["Last der Schöpfung"] = {
360138,
},
["Unterbrechung: Maschine der Auslöschung D"] = {
360139,
},
["Unterbrechung: Maschine der Auslöschung E"] = {
360140,
},
["Unterbrechung: Maschine der Auslöschung F"] = {
360141,
},
["Erzwungenes Opfer"] = {
360143,
360147,
},
["Bürde der Schöpfung"] = {
360144,
},
["Furchtsames Verzagen"] = {
360145,
360146,
366633,
366634,
},
["Schreckensbersten"] = {
360148,
360212,
366474,
366475,
366635,
},
["Verkommene Zugangsaura"] = {
360152,
},
["Chest Unlocked"] = {
360153,
364401,
365290,
370679,
},
["Windfalle"] = {
360156,
1266491,
},
["Instabiles Partikel"] = {
360159,
362601,
362622,
362623,
362932,
364485,
366027,
366708,
366714,
},
["Dichteumkehr"] = {
360160,
360169,
360170,
360424,
},
["Geteilte Resolution"] = {
360162,
360256,
360257,
},
["Glitzerflügel"] = {
360184,
},
["Kosmische Überladung"] = {
360185,
1239578,
1239579,
1239582,
},
["Glissandisches Protoschloss"] = {
360196,
360197,
365273,
},
["Unlock"] = {
360198,
364397,
364411,
},
["Spitze der Schöpfung"] = {
360201,
360202,
360203,
360224,
},
["Gestalt auflösen"] = {
360210,
360211,
360217,
360219,
360220,
360221,
360222,
360225,
360226,
360230,
360805,
360938,
360939,
360940,
360941,
360993,
361026,
361518,
362890,
362900,
},
["Modellieren"] = {
360227,
362005,
366628,
},
["Kosmischer Blitz"] = {
360228,
366387,
366685,
470222,
1228167,
1281764,
1286241,
},
["Sprung der Winterkönigin"] = {
360231,
},
["Geteilte Resolution abgeschlossen"] = {
360236,
},
["Kollabierte Gestalt"] = {
360240,
},
["Beklemmende Träume"] = {
360241,
360262,
},
["Sprung des Primus"] = {
360243,
360550,
370047,
},
["Sprung der Archon"] = {
360245,
360544,
370048,
},
["Automarückstoß"] = {
360247,
},
["[DND] Stats Increased"] = {
360248,
364142,
},
["[DND] Stats Increased 1"] = {
360251,
},
["[DND] Stats Increased 2"] = {
360252,
},
["[DND] Stats Increased 3"] = {
360253,
},
["Interior Locus Formulation Visual (DNT)"] = {
360254,
},
["Teleport to Platform 0 (DNT)"] = {
360255,
364014,
},
["[DNT] Automa Explosion"] = {
360263,
},
["Konfluxpylon"] = {
360264,
360266,
360278,
360297,
},
["Lethargischer Fluch"] = {
360265,
457149,
},
["[DNT] Defective"] = {
360267,
},
["Automaüberladung"] = {
360268,
360280,
},
["Kanalisierte Auslöschung"] = {
360270,
360271,
360272,
360273,
},
["Rune der Verdammnis"] = {
360279,
360281,
360282,
360336,
},
["[DNT] AIcast Summon Ambusher"] = {
360285,
},
["Teleport to Vessel Chamber (DNT)"] = {
360290,
},
["Credit - Vessel Obtained [DNT]"] = {
360291,
},
["[DNT] Sequence Started"] = {
360296,
},
["Teleport to Firim's Cave [DNT]"] = {
360298,
},
["[DND] Gossip - Pet to Dismount"] = {
360299,
},
["Schwarm des Verfalls"] = {
360300,
360302,
},
["Set Floor Layout P1"] = {
360301,
},
["Schwarm der Dunkelheit"] = {
360303,
360304,
},
["Talentbaum zurücksetzen"] = {
360305,
},
["Phase 3 Setup"] = {
360311,
},
["[DNT] Unending Hunger Trigger Check"] = {
360314,
360315,
},
["Verschlingeressenzstein"] = {
360317,
360980,
360984,
368212,
},
["Pflegende Rüstungspolitur"] = {
360318,
361118,
},
["Unterdrückungsdrohne"] = {
360320,
},
["Sequenzbeginn"] = {
360321,
360330,
360341,
360343,
360344,
360345,
360346,
360347,
},
["Kosmische Ermächtigung"] = {
360322,
361490,
},
["[DNT] Visible Invisibility Aura"] = {
360331,
},
["Kosmische Eruption"] = {
360335,
365882,
},
["Mount Speed Mod: Legendary Flying/Underwater Mount"] = {
360339,
},
["Klebriger Schleim"] = {
360340,
362897,
362899,
401205,
},
["Beschwörung aufrechterhalten: Nadjia Nebelklinge"] = {
360342,
},
["Wiederverwerterflut"] = {
360349,
360352,
360510,
},
["Visual Effect"] = {
360350,
375645,
},
["Schneckenhausbarriere"] = {
360351,
361447,
},
["Osseinritual"] = {
360354,
},
["Energiekonversion"] = {
360355,
360357,
360361,
360362,
366687,
},
["Hereinteleportieren"] = {
360358,
385074,
},
["Türabweiser"] = {
360363,
},
["Lochlicht"] = {
360364,
},
["[DNT] Site Vo Lock Visual"] = {
360369,
},
["Beherrscht"] = {
360371,
360659,
361333,
364481,
364577,
364912,
},
["Herrschaftspeitschen"] = {
360372,
},
["Unheilige Abstimmung"] = {
360373,
360379,
364540,
364541,
367290,
367874,
369078,
},
["Schwarm der Raserei"] = {
360374,
360376,
360377,
},
["Beherrschende Berührung"] = {
360382,
360430,
},
["WIDGET WORKSHOP Dummy Aura - (ADC)"] = {
360385,
},
["Mount Speed Mod: Epic Flying/Underwater Mount"] = {
360388,
},
["Archetyp des Gleichmuts beschwören"] = {
360389,
},
["Mount Speed Mod: Standard Flying/Underwater Mount"] = {
360390,
},
["[DNT] Summon Al'dalil"] = {
360392,
},
["[DNT] Summon Al'dalil and Rana"] = {
360393,
},
["[DNT] Summon Rana"] = {
360394,
},
["Fallender Tod"] = {
360406,
},
["Kernauswurf"] = {
360410,
360413,
},
["Pneumatischer Einschlag"] = {
360414,
},
["Infiltration des Schreckens"] = {
360417,
360717,
366490,
},
["Gedankenspaltung"] = {
360420,
362202,
},
["[DNT] Skolex Beauty Stuff"] = {
360422,
},
["Unheiliger Boden"] = {
360425,
374271,
},
["Privatführung"] = {
360426,
360434,
360435,
},
["Vombata beschwören"] = {
360427,
},
["Kill Credit: Q4 Wave Start [DNT]"] = {
360436,
},
["Q4 Wave Start Backup [DNT]"] = {
360437,
},
["Q4 Wave 1 Conversation [DNT]"] = {
360438,
},
["Q4 Wave 2 Conversation [DNT]"] = {
360439,
},
["Q4 Wave 3 Conversation [DNT]"] = {
360440,
},
["Q4 Wave 4 Conversation [DNT]"] = {
360441,
},
["Kill Credit: Q4 Wave Complete [DNT]"] = {
360442,
},
["10.0 Dragon Companion - Racing Minigame - Race Start Gate"] = {
360443,
},
["Mortismurmel"] = {
360454,
360463,
360477,
360488,
},
["Jani respektieren"] = {
360455,
},
["Sauridenseele"] = {
360456,
},
["Anim Replacement - Walk ->Walk Backwards - Flip (MDE)"] = {
360460,
},
["CANCEL - Anim Replacement - Walk ->Walk Backwards - Flip (MDE)"] = {
360461,
},
["Instabilen Kern fallen lassen"] = {
360462,
},
["Magische Samen"] = {
360464,
},
["Instabilen Kern werfen"] = {
360465,
360469,
367630,
},
["Gesundheitsverfolgung für Azeroth"] = {
360467,
},
["[DNT] Combo Breaker"] = {
360474,
},
["[DNT] Permanent Feign Death (NO Stun, Untrackable, Immune) - Conditioned Anim Visual"] = {
360487,
},
["Azeroths Sichtbarkeit auslösen"] = {
360507,
},
["Stachelige Protomaschen"] = {
360508,
},
["Protomaschenstacheln"] = {
360509,
},
["Beschleunigende Sehnen"] = {
360511,
},
["Plötzliche Enthüllung"] = {
360513,
},
["Evolvierter Exoschleim"] = {
360514,
},
["Späherkarte der Schattenlande"] = {
360518,
},
["[DNT] Abort Conversation"] = {
360519,
360642,
},
["Q4: Kill Credit Backup [DNT]"] = {
360520,
},
["Aura Test (DNT)"] = {
360522,
},
["Blitz der Verwüstung"] = {
360525,
360589,
},
["Q4 Wave End Conversation [DNT]"] = {
360526,
},
["Kosmisches Wasser"] = {
360527,
},
["Späherkarte der Verheerten Inseln"] = {
360532,
},
["Melee Replacement Aura"] = {
360533,
},
["Haustecken des Kerkermeisters"] = {
360535,
},
["Stygischer Schutz"] = {
360536,
},
["Ruinöser Ausstoß"] = {
360538,
},
["Mal des Zwielichtrunenhirschs"] = {
360539,
360541,
},
["Mal der Dunkelpirscherfleddermaus"] = {
360542,
360543,
},
["Mal der schimmernden Ardenmotte"] = {
360545,
360547,
360554,
},
["Mal des Nachtschwingenraben"] = {
360548,
},
["Horn des Ruins"] = {
360551,
360557,
},
["[DNT] Start Quest 03 Accept Convo"] = {
360552,
},
["Test Spell [DNT]"] = {
360553,
387726,
},
["[DNT] AIcast Start Q03 Accept Convo"] = {
360555,
},
["Zo'off"] = {
360567,
},
["Verdorrender Griff"] = {
360568,
360570,
360576,
1297091,
},
["Destabilisierte Gestalt"] = {
360573,
},
["Prägen"] = {
360574,
360575,
361587,
},
["Späherkarte von Draenor"] = {
360578,
},
["Späherkarte von Pandaria"] = {
360579,
},
["Späherkarte des Kataklysmus"] = {
360581,
},
["Späherkarte von Nordend"] = {
360582,
},
["Späherkarte der Scherbenwelt"] = {
360583,
},
["Feld der Austrocknung"] = {
360586,
360587,
360588,
360621,
360624,
360626,
},
["Spectral Feline"] = {
360592,
},
["Späherkarte von Kul Tiras und Zandalar"] = {
360593,
},
["[DNT] Injured Wombat Conditioned Anim Visual"] = {
360594,
},
["Fragmentierte Materie"] = {
360595,
},
["Späherkarte von Kalimdor"] = {
360598,
},
["Späherkarte der Östlichen Königreiche"] = {
360599,
},
["[DNT] Cancel SQ03 Convos"] = {
360605,
},
["Höllisches Portal"] = {
360607,
},
["Kosmetische Gegenstände aus Legionsinvasionen"] = {
360611,
},
["Firims Schmiedeanzapfer"] = {
360614,
},
["Wache stehen"] = {
360616,
},
["Strategem der Überrestortung"] = {
360617,
366766,
},
["Details einschneiden"] = {
360619,
},
["Waffe des Primus"] = {
360620,
},
["Immortal Commander Periodic"] = {
360622,
},
["Vorgefertigte Wache"] = {
360623,
360651,
360658,
360840,
360846,
360848,
360849,
360870,
360871,
},
["[DNT] Pick Up & Carry Orb"] = {
360627,
},
["Todesberührung des Runenmetzes"] = {
360636,
360687,
360688,
360698,
360700,
360877,
366893,
},
["Immortal Commander Summon Demons"] = {
360637,
},
["[DNT-TEST] Happy Balloon Day!"] = {
360639,
},
["[DNT] Summon Mount Set Training"] = {
360641,
},
["Rekonfigurieren"] = {
360649,
360650,
360887,
},
["Späherkarte - Schlachtfeldauswahl abgeschlossen"] = {
360652,
},
["Szene: Stolz"] = {
360653,
},
["Punktabwehrdrohne"] = {
360654,
360655,
360682,
},
["Flüchtige Materie"] = {
360656,
360657,
360683,
365315,
368381,
},
["Threads of Fate: Battlegrounds Quest [DNT]"] = {
360660,
},
["Tollkühne Herrschaft"] = {
360661,
360675,
360681,
},
["Kill Credit: Glittering Nest Material"] = {
360663,
},
["Kill Credit: Forgotten Feather"] = {
360664,
},
["Kill Credit: Lost Memento"] = {
360665,
},
["Kill Credit: Dislodged Nest"] = {
360666,
},
["Kill Credit: Anima Laden Egg"] = {
360667,
},
["Kill Credit: Spectral Bound Chest"] = {
360668,
},
["Kill Credit: Displaced Relic"] = {
360669,
},
["Kill Credit: Jeweled Heart of Ezekiel"] = {
360670,
},
["Kill Credit: Infested Vestige"] = {
360671,
},
["Kill Credit: Offering Box"] = {
360672,
},
["Versengende Erinnerungen"] = {
360673,
360679,
},
["Versengende Erinnerung"] = {
360676,
},
["Stiefel des Schleimomantenlehrlings"] = {
360685,
360686,
},
["Einfluss der Herrschaft"] = {
360689,
},
["Archetyp der Multiplizität beschwören"] = {
360691,
},
["Schlundpferdtritt"] = {
360692,
},
["Immun gegen Bezauberung"] = {
360695,
},
["Schutz der Archon"] = {
360699,
360847,
360853,
360886,
},
["[DNT] Void Zone - Player Control Aura"] = {
360701,
},
["Vier Stapel von 'Todesriss'"] = {
360714,
},
["[DNT] Fishing AI Cast"] = {
360718,
},
["Instabile Infusion"] = {
360719,
360740,
443273,
443274,
446246,
450362,
450389,
450397,
1247999,
1289647,
},
["Kosmische Verzehrung"] = {
360721,
},
["Stirnklatscher"] = {
360726,
389942,
389943,
},
["Hand erschaffen"] = {
360729,
360774,
361239,
},
["[DNT] Receive Lure"] = {
360745,
},
["[DNT] Receive Lure no Mats"] = {
360746,
},
["Von Kbato absteigen"] = {
360747,
},
["Aurelidenköder"] = {
360750,
368790,
369848,
369849,
},
["[DNT] Ping Conversation"] = {
360756,
360757,
},
["Schwerelose Seele"] = {
360758,
},
["Drei Stapel von 'Todesriss'"] = {
360761,
},
["Zwei Stapel von 'Todesriss'"] = {
360762,
},
["Ein Stapel von 'Todesriss'"] = {
360763,
},
["Essenz ausstoßen"] = {
360767,
},
["[DNT] Conversation Delay"] = {
360768,
360769,
366851,
378923,
443806,
},
["Todesströmungsnova"] = {
360770,
360771,
},
["[DNT] RTC"] = {
360772,
361956,
362439,
399691,
},
["Firims Portal"] = {
360777,
362325,
362367,
362368,
362369,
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
["Cast Visual"] = {
360779,
},
["Demütigender Schlag"] = {
360780,
},
["Progenitor Power [DNT]"] = {
360781,
},
["Bloodthorn Infection [DNT]"] = {
360782,
360987,
360989,
},
["Progenitor Power Bar Empty [DNT]"] = {
360783,
},
["Cancel Aura Stacks - Progenitor Power (DNT)"] = {
360784,
},
["Cancel Aura Stacks - Progenitor Power - 20 (DNT)"] = {
360785,
},
["Kill Credit: Sigil Stone"] = {
360786,
},
["Add Aura Stacks - Progenitor Power (DNT)"] = {
360787,
},
["Add Aura Stacks - Progenitor Power + 5 (DNT)"] = {
360788,
},
["Kosmische Instabilität"] = {
360790,
365383,
365989,
},
["Ruf des Aufstiegs"] = {
360791,
360792,
360793,
360794,
360795,
360796,
360797,
360798,
360838,
361066,
362277,
},
["Archetyp der Metamorphose beschwören"] = {
360800,
},
["Flug zur Verdammnisfestung"] = {
360802,
360807,
},
["Flug nach Desmotaeron"] = {
360803,
360809,
},
["Signal für Invasionsstreitkräfte geben"] = {
360812,
},
["Akquisitionsautoma manifestieren"] = {
360813,
360815,
},
["Synthetisieren"] = {
360814,
363032,
363033,
363068,
363130,
363305,
363564,
369789,
},
["Veredlungsautoma manifestieren"] = {
360816,
360817,
360818,
},
["Unsterblichen Kommandanten beschwören"] = {
360820,
360821,
},
["Beacon Lockout Aura A"] = {
360822,
},
["Naturalisieren"] = {
360823,
},
["Summon Koh Shira [DNT]"] = {
360825,
},
["Sengende Schuppen"] = {
360827,
360828,
1245013,
1289618,
},
["Knisternder Tigerblitztreiber"] = {
360832,
},
["Cancel Dancing Shoes [DNT]"] = {
360833,
},
["Summon the Koh Jiro [DNT]"] = {
360834,
},
["Verbleibender Schleim"] = {
360835,
},
["Summon Koh Riva [DNT]"] = {
360836,
},
["Summon Koh Tissa [DNT]"] = {
360837,
},
["Complete: Event (Perk) [DNT]"] = {
360839,
},
["Kill Credit: Perk 19 Toast [DNT]"] = {
360841,
},
["Kill Credit: Perk 17 Toast [DNT]"] = {
360844,
},
["Schutz der Bastion"] = {
360845,
361067,
361299,
},
["Hasshauen"] = {
360856,
},
["Kampfraserei"] = {
360857,
},
["Ermächtigtes Elend"] = {
360862,
},
["Elend sammeln"] = {
360863,
},
["Phase Slide"] = {
360865,
},
["Slide"] = {
360866,
},
["Protoformgitter requirieren"] = {
360867,
},
["Requiriert"] = {
360869,
},
["Zauberstab des Frosts"] = {
360872,
},
["Bevorstehende Zerstörung"] = {
360876,
370781,
411055,
426725,
459537,
459574,
},
["Materialreduzierung"] = {
360878,
},
["Uralte Verteidigung"] = {
360879,
},
["Mal der majestätischen Fleddermaus"] = {
360880,
360881,
},
["Mal des Dämmerschwingenraben"] = {
360882,
360883,
},
["Mal des Mitternachtsrunenhirschs"] = {
360885,
360895,
},
["Kranz der Schöpfung"] = {
360891,
},
["Mal der zobelschwarzen Ardenmotte"] = {
360899,
360900,
},
["Gebrochene Explosion"] = {
360906,
366691,
366692,
366693,
},
["Schreckenslordverkleidung"] = {
360911,
},
["Geborgtes Crescendium"] = {
360916,
365387,
365390,
365397,
365404,
365414,
},
["I Can Drain This Animate [DNT]"] = {
360925,
},
["Talfalter fangen"] = {
360926,
},
["Faenetz benutzen"] = {
360936,
},
["Leuchtende Motte"] = {
360937,
},
["Schöpfungskatalysatorüberladung"] = {
360945,
367170,
},
["Aura mit 7 goldenen Runen"] = {
360946,
},
["Tollkühner Angriff"] = {
360947,
360948,
},
["Ermächtigte Sicht"] = {
360949,
},
["Hochlanddrache"] = {
360954,
},
["Pakt des Wildtiers"] = {
360955,
},
["Erschütterndes Bombardement"] = {
360956,
360959,
360960,
360963,
360964,
360981,
360982,
360983,
360985,
361018,
361863,
361881,
361882,
364289,
367882,
},
["Standort ausspähen"] = {
360962,
366319,
366320,
366321,
366322,
},
["Spitze des Speers"] = {
360966,
360972,
378957,
389881,
459690,
1221386,
},
["Reliktsuche"] = {
360976,
},
["Archetyp des Räubertums beschwören"] = {
360986,
},
["Q9 Conversation [DNT]"] = {
360997,
},
["Welle der Desintegration"] = {
360998,
360999,
361000,
361001,
},
["Ephemerafreisetzung"] = {
361004,
},
["Obstentferner"] = {
361005,
361006,
361007,
361008,
361009,
361046,
},
["Erzwungene Zerstörung"] = {
361011,
361012,
},
["Lobbyteleport"] = {
361013,
},
["Mit Obst bedeckt"] = {
361014,
},
["Sperre der Rune der Verdammnis"] = {
361015,
},
["Aggressionsdrohne"] = {
361016,
},
["Macht erspüren"] = {
361021,
361022,
},
["Hartlichthinterhalt"] = {
361023,
},
["Diebesklinge"] = {
361024,
},
["Hartlichtattentat"] = {
361042,
363124,
},
["Blutiger Schnitt"] = {
361049,
},
["Cosmetic - Progenitor Beam Channel (DNT)"] = {
361050,
},
["Progenitorenergieexplosion"] = {
361051,
},
["Steiniger Speichel"] = {
361052,
1240561,
},
["Game Over!"] = {
361054,
},
["Salamander beschwören"] = {
361068,
373955,
389552,
},
["Tangelementar beschwören"] = {
361070,
361087,
},
["Beschleunigte Nemakröte reiten"] = {
361071,
361072,
361173,
361174,
},
["Hohes Hüpfen"] = {
361073,
},
["Flussbestie beschwören"] = {
361075,
},
["Hydra beschwören"] = {
361076,
},
["Nacktschnecke beschwören"] = {
361077,
412330,
},
["Zitterstachel beschwören"] = {
361079,
},
["Weitsprung"] = {
361080,
},
["Riss analysieren"] = {
361081,
},
["Herunterplatschen"] = {
361082,
},
["Froschfall"] = {
361084,
361086,
},
["Verschlüsseltes Banner des Opportunen"] = {
361085,
},
["Hyperlichttempo"] = {
361088,
367222,
},
["Erinnerung: Freier Wille 01"] = {
361089,
},
["Verhülltes Banner des Opportunen"] = {
361090,
},
["PH - Banner of the Opportune"] = {
361091,
},
["Erinnerung: Freier Wille 02"] = {
361092,
},
["Erinnerung: Freier Wille 03"] = {
361093,
},
["Reset ALL Covenant Redemption History"] = {
361094,
},
["Ermächtigter Konfluxpylon"] = {
361097,
361099,
361100,
361101,
361109,
361121,
361122,
},
["Klebrige Zunge"] = {
361124,
361159,
},
["Zitterstacheln beschwören"] = {
361125,
},
["Credit - Progenitor Power Bar Filled  [DNT]"] = {
361130,
},
["Erinnerung: Freier Wille"] = {
361133,
361134,
361674,
364767,
365302,
},
["Luftvortex"] = {
361148,
},
["Rollenstart, Rollenende"] = {
361153,
},
["[DNT] KC: Channel Rift"] = {
361154,
},
["Archetyp des Überlebens beschwören"] = {
361157,
},
["[DNT] Accept Quest QID64778"] = {
361161,
},
["Transportmittel"] = {
361163,
377171,
383367,
383743,
401639,
441276,
462520,
1237910,
},
["Zum höchsten Punkt zurückkehren"] = {
361164,
},
["Beholder Commander Periodic"] = {
361166,
},
["Beholder Commander Summon Demons"] = {
361167,
},
["Eredarzauberer beschwören"] = {
361168,
},
["Kontrollierte Katastrophe"] = {
361169,
361188,
361201,
},
["Teufelsflammenblitz"] = {
361170,
},
["Hopsenden Bufoniden rufen"] = {
361171,
},
["Eredarkämpfer beschwören"] = {
361172,
},
["Anims: FlyStrafing"] = {
361177,
},
["Massenwiederkehr"] = {
361178,
461528,
},
["Schwäche beobachten"] = {
361180,
},
["Not Enough Energy"] = {
361182,
},
["Mal'Ganis"] = {
361185,
},
["Kin'tessa"] = {
361186,
},
["[DNT] Flying Bot Friend for Jiro"] = {
361194,
},
["Ermächtigte Wiederverwerterflut"] = {
361196,
361197,
361198,
},
["Kosmische Besänftigung"] = {
361199,
},
["Neuausrichtung"] = {
361200,
368493,
382129,
},
["[DNT] Hello Darkness"] = {
361202,
361203,
363663,
},
["Übergreifende Herrschaft"] = {
361210,
361214,
361216,
361225,
363399,
},
["Ruf der Zerstückelten"] = {
361218,
},
["Schmerzhaftes Packen"] = {
361221,
},
["Zum Schmelztiegel reisen"] = {
361222,
},
["Unterstützung des Ardenwalds"] = {
361224,
},
["Wiederkehr"] = {
361227,
458699,
461526,
1225694,
},
["Hände hoch"] = {
361228,
361230,
},
["Bestrafermine"] = {
361231,
361232,
361236,
361257,
367998,
367999,
368001,
368002,
368004,
368005,
},
["Stulpe werfen"] = {
361233,
},
["Automa Core Summoned by Oracle (DNT)"] = {
361240,
},
["Sturzflug überschreiben"] = {
361247,
},
["[DNT] In the Grotto"] = {
361255,
},
["Unterstützung von Maldraxxus"] = {
361256,
},
["Unterstützung der Bastion"] = {
361258,
},
["Bestraferminenrückstoß"] = {
361260,
368013,
},
["Angelportal"] = {
361264,
361265,
361267,
361269,
361328,
361329,
361339,
361344,
361350,
361359,
},
["Auf Animawyrm aufsitzen"] = {
361272,
},
["[DNT] Add All Fragments"] = {
361275,
},
["Festsetzende Salve"] = {
361277,
361278,
362347,
362354,
365894,
},
["[DNT] Kill Credit: Librarian in Place"] = {
361279,
},
["Sprung von Denathrius"] = {
361283,
},
["Wasserfallbegossen"] = {
361285,
},
["Simssprung von Denathrius"] = {
361290,
370051,
},
["Finaler Ausbruch"] = {
361292,
},
["Funken der Macht"] = {
361293,
361295,
},
["Simssprung der Winterkönigin"] = {
361296,
370050,
},
["Consulted with Firim [DNT]"] = {
361297,
},
["Wilde Stampede"] = {
361301,
361302,
361303,
361304,
361305,
361604,
362381,
366914,
366915,
367337,
367340,
367341,
367357,
367397,
367398,
367399,
367400,
},
["Netz der Verhüllung"] = {
361306,
361307,
361308,
},
["Säuremandibel"] = {
361310,
361311,
},
["Spider Commander Periodic"] = {
361314,
},
["Spider Commander Summon Demons"] = {
361315,
},
["Säurespinne beschwören"] = {
361317,
},
["Zehrende Spinne beschwören"] = {
361318,
},
["Legionskommandanten beschwören"] = {
361319,
},
["Spinnenkommandanten beschwören"] = {
361320,
361321,
},
["Betrachterkommandanten beschwören"] = {
361322,
361323,
},
["Receive Sylvanas (DNT)"] = {
361331,
},
["Vorbereiten"] = {
361332,
399076,
405326,
1287236,
},
["Zerstörungszone"] = {
361334,
361335,
},
["Beschworener Kern"] = {
361336,
361420,
},
["Zerstörungskern"] = {
361338,
361719,
},
["[DND] Create Cypher Anima Cell"] = {
361340,
},
["Zerstörungskerne"] = {
361341,
},
["[DNT] Axolotl Color Transform"] = {
361345,
},
["[DND] Create Cypher Anima Cell - Aura"] = {
361346,
},
["[DND] Create Cypher Anima Cell Maintain Summon"] = {
361347,
},
["Jailer Test Pylon Spell"] = {
361349,
},
["Kern verschwinden lassen"] = {
361352,
},
["[DNT] Hulk Damaged"] = {
361354,
361355,
},
["Perzeptialisch"] = {
361356,
366353,
367172,
367262,
},
["Rigidialisch"] = {
361357,
366352,
367171,
367261,
},
["Ambitionalisch"] = {
361358,
366355,
367096,
367260,
},
["[DNT] Generic - Centaur - Falconeer Aura"] = {
361360,
},
["Auslöschungsbogen"] = {
361362,
361363,
361366,
361367,
361403,
361418,
361513,
362861,
},
["[DNT] Buff Console Locked - A"] = {
361369,
},
["Abschreckungsschlag"] = {
361387,
},
["Cosmetic - Progenitor Spawn Missile (DNT)"] = {
361388,
},
["Dunkle Abschreckung"] = {
361390,
},
["[DNT] Buff Console Locked - B"] = {
361391,
},
["Heiliger Sturmangriff"] = {
361395,
361398,
361402,
361407,
361413,
1229246,
1229247,
},
["Spiegelbild von Mal'Ganis"] = {
361397,
},
["Archetyp der Gerissenheit beschwören"] = {
361400,
},
["[DNT] Summon Darion's Memories"] = {
361412,
361414,
364716,
364717,
364718,
364720,
364721,
},
["Schlag des Verfalls"] = {
361417,
},
["[DNT] Fire Infused"] = {
361422,
},
["Schöpfung"] = {
361424,
},
["[DNT] Blood Infused"] = {
361432,
},
["Bürde des Lebens"] = {
361433,
},
["Credit - Fractal Formation B Examined  [DNT]"] = {
361436,
},
["Credit - Fractal Formation C Examined  [DNT]"] = {
361437,
},
["Blutgeschosse"] = {
361438,
},
["Play RTC: Oracle Vision (DNT)"] = {
361440,
},
["[DNT] Repository Entrance"] = {
361446,
},
["Schöpfung rückgängig machen"] = {
361448,
},
["Teleport In Front of Target [DNT]"] = {
361449,
},
["Gehärtetes Sputum"] = {
361450,
361452,
361453,
},
["Massenreambiguisierung"] = {
361455,
},
["Magic Fractal Channel to Oracle Bunny (DNT)"] = {
361457,
},
["Kollabierender Quasar"] = {
361461,
},
["Feld des kollabierenden Quasars"] = {
361462,
},
["[DNT] Summon Anduin's Memories"] = {
361464,
361465,
361472,
361496,
364725,
364726,
364728,
364729,
364730,
},
["[DNT] Ping Anduin"] = {
361466,
361467,
361645,
361649,
},
["Schnellzauber"] = {
361470,
362039,
362040,
},
["[DNT] Cancel Anduin's Memories"] = {
361473,
},
["Suche nach Spielercharakteren"] = {
361476,
},
["Automabeschützer beschwören"] = {
361477,
361478,
361480,
361482,
361483,
361484,
},
["[DNT] Enable Toss Shard Extra Button"] = {
361491,
},
["Schlundstahlsplitter werfen"] = {
361493,
365737,
365741,
365753,
365755,
365757,
365782,
365787,
365792,
},
["[DND] Take Over Counter"] = {
361499,
},
["Kraft des Geistes"] = {
361502,
},
["Zum Gottköniginszenario teleportieren"] = {
361503,
},
["Teleport - Wirbelnder Nether"] = {
361504,
},
["Teleport - Höhle der Wichtelmutter"] = {
361506,
},
["[DNT] Set Keystone Map: Neltharion's Lair"] = {
361521,
},
["[DNT] Set Keystone Map: Court of Stars"] = {
361522,
},
["[DNT] Set Keystone Map: Darkheart Thicket"] = {
361523,
},
["[DNT] Set Keystone Map: Vault of the Wardens"] = {
361524,
},
["[DNT] Set Keystone Map: Black Rook Hold"] = {
361525,
},
["[DNT] Set Keystone Map: Eye of Azshara"] = {
361526,
},
["Ingämischer Einschlag"] = {
361531,
},
["Automamarker"] = {
361532,
361561,
},
["Feuerraben beschwören"] = {
361538,
361540,
390337,
},
["Massendeambiguisierung"] = {
361539,
},
["Schnecke beschwören"] = {
361541,
361543,
367438,
},
["Zielrelikt"] = {
361542,
},
["Magmammut beschwören"] = {
361545,
361547,
390330,
},
["Hydraulik, niedrig auf sehr hoch"] = {
361546,
},
["Lavaelementar beschwören"] = {
361549,
361550,
},
["[DND] Pocopoc Sad"] = {
361554,
},
["Hydraulik, sehr hoch auf niedrig"] = {
361555,
},
["Beißende Spucke"] = {
361556,
362851,
362853,
},
["Automamarker - Ping"] = {
361558,
},
["Kosmischer Kern"] = {
361559,
362770,
366614,
},
["Welkendes Samenkorn"] = {
361560,
},
["Schlundblitz"] = {
361563,
361564,
366180,
},
["[DNT] Die in Frost"] = {
361565,
},
["Welkende Samenkörner"] = {
361566,
361567,
361568,
},
["Archetyp der Arglist beschwören"] = {
361572,
},
["Hydraulik, mittel auf sehr hoch"] = {
361574,
},
["Welkende Nova"] = {
361579,
361581,
},
["Wirbelnder Ansturm"] = {
361584,
376359,
442180,
447981,
1225962,
1227921,
},
["[DND] Override Spell - Wombat Ability Rank 00"] = {
361585,
},
["Linker Schub"] = {
361586,
},
["Ephemeraausbruch"] = {
361588,
},
["[DND] Pocopoc is sad"] = {
361590,
},
["Pocopocenergie"] = {
361591,
},
["Rechter Schub"] = {
361592,
},
["Dichteausrichtung"] = {
361594,
},
["Ephemere Eruption"] = {
361597,
},
["Matrix aufladen"] = {
361599,
},
["Seismische Ladung"] = {
361602,
368669,
368670,
368746,
},
["[DNT] Grid Test"] = {
361603,
369736,
369737,
},
["Hydrolics XHigh to Medium"] = {
361605,
},
["Hydraulik, hoch auf sehr hoch"] = {
361606,
},
["Hydraulik, sehr hoch auf hoch"] = {
361611,
},
["[DNT] Summon Beetles"] = {
361612,
},
["Lich kosmetisch"] = {
361615,
},
["Fäuste des Erdzorns"] = {
361622,
362349,
398378,
398379,
398382,
398383,
398389,
398390,
},
["Unausweichliche Herrschaft"] = {
361624,
361644,
361653,
361722,
363490,
363827,
},
["Ambystidenglibber"] = {
361627,
},
["Schlundstahlsplitter tragen"] = {
361631,
},
["Verbannungszeichen"] = {
361632,
361636,
},
["[DNT] Ambystan Goop Impact"] = {
361634,
},
["Phil Test Spell"] = {
361639,
},
["[DNT] Maw Infused"] = {
361640,
},
["Reservoirentzug"] = {
361643,
},
["[DNT] Wave Event Area Visual"] = {
361646,
},
["[DNT] Summon Mawbound Monstrosity"] = {
361648,
},
["Entzogene Barriere"] = {
361651,
363779,
},
["[DNT] KCtP: Metal Fragment Thrown"] = {
361655,
},
["[DND] Summoner Gossip - Coreless JIRO"] = {
361656,
},
["[DNT] Blocking Invader"] = {
361659,
},
["[DNT] Progress Event"] = {
361662,
361665,
},
["Kodah verteidigen"] = {
361663,
},
["Pylon in Verwendung"] = {
361664,
},
["Pylonenbeweger außerhalb des Kampfs"] = {
361666,
},
["Clone Target (DNT)"] = {
361668,
},
["[DNT] Axolotl Step Damage Aura"] = {
361670,
},
["Mortismurmelstaub"] = {
361673,
},
["Erdbrechergeschosse"] = {
361675,
361676,
361677,
362009,
362011,
365285,
369648,
369649,
369880,
369881,
},
["[DNT] Carrying Mawmetal Shard A (Flag)"] = {
361679,
},
["[DNT] Carrying Mawmetal Shard B (Flag)"] = {
361680,
},
["Calamity State Visual"] = {
361685,
},
["Calamity Cast Visual"] = {
361686,
361687,
},
["Kraftschritt"] = {
361691,
361692,
361694,
},
["[DNT] Creature Color Transform - Kill Credit"] = {
361701,
},
["[DNT] Toad Color Transform"] = {
361706,
},
["Automa konvertieren"] = {
361708,
},
["[DND] Cypher Console Decal - Numeric"] = {
361710,
},
["Euer Ruf eilt Euch voraus"] = {
361711,
},
["[DNT] Wombat Color Transform"] = {
361713,
},
["[DNT] Stag Color Transform"] = {
361714,
},
["[DND] Cypher Console Decal - Verbal 1"] = {
361715,
},
["[DND] Cypher Console Decal - Glyphic"] = {
361716,
},
["[DND] Cypher Console Decal - Interface 1"] = {
361717,
},
["Contrails Test"] = {
361720,
},
["Glyphe 'Wildpilz'"] = {
361721,
362412,
},
["Katastrophensplitter"] = {
361723,
},
["Kill Credit: E'rnee"] = {
361725,
},
["[DNT] E'rnee Tiny Shrink Aura"] = {
361726,
},
["[DNT] Destination Marker"] = {
361729,
},
["Kill Credit: Toad"] = {
361731,
},
["Kill Credit: Wombat"] = {
361732,
},
["Kill Credit: Stag"] = {
361733,
},
["Ruhminfusion"] = {
361734,
370359,
},
["[DNT] Portal Effect"] = {
361737,
},
["Splitter platzieren"] = {
361747,
361812,
361823,
361826,
1228273,
},
["Desintegrationskranz"] = {
361750,
361751,
361752,
362418,
362805,
363198,
363199,
363200,
363890,
365373,
367236,
367450,
368020,
368223,
368224,
368225,
368229,
368231,
368232,
368233,
368234,
368794,
368943,
369322,
},
["Portalinitiator"] = {
361754,
},
["Voodoofiziert"] = {
361755,
},
["Freund eines Freundes: Baronin Vashj"] = {
361758,
},
["Harmonische Zwiesprache"] = {
361759,
361763,
},
["Blitz der Inspiration"] = {
361761,
361964,
},
["Freund eines Freundes: Lady Mondbeere"] = {
361764,
},
["Freund eines Freundes: Mikanikos"] = {
361765,
},
["Freund eines Freundes: Die Gräfin"] = {
361766,
},
["Freund eines Freundes: Alexandros Mograine"] = {
361767,
},
["Freund eines Freundes: Jagdhauptmann Korayn"] = {
361768,
},
["Freund eines Freundes: Polemarch Adrestes"] = {
361769,
},
["Freund eines Freundes: Rendel und Knüppelfratze"] = {
361770,
},
["Freund eines Freundes: Choofa"] = {
361771,
},
["Freund eines Freundes: Grufthüter Kassir"] = {
361772,
},
["Freund eines Freundes: Dromanin Aliothe"] = {
361773,
},
["[DNT] Prompt Glyph A"] = {
361774,
},
["Freund eines Freundes: Großmeister Vole"] = {
361775,
},
["Freund eines Freundes: Kleia und Pelagos"] = {
361776,
},
["[DNT] Prompt Glyph B"] = {
361777,
},
["Freund eines Freundes: Seuchenerfinder Marileth"] = {
361778,
},
["Freund eines Freundes: Sika"] = {
361779,
},
["Freund eines Freundes: Steinkopf"] = {
361780,
},
["Pocopoc Controlled (DNT)"] = {
361781,
},
["Das wird ein Fest!"] = {
361790,
},
["Der ultimative Festherold"] = {
361792,
},
["[DNT] E'rnee Avg Aura"] = {
361793,
},
["[DNT] E'rnee Big Aura"] = {
361794,
},
["Confirmation: Missing Guest RSVPs [DNT]"] = {
361795,
},
["Cover: Queue + Check if Missing Guests [DNT]"] = {
361796,
},
["Vessel Ping Pocopoc (DNT)"] = {
361797,
},
["Start Vision Quest (DNT)"] = {
361798,
},
["Fractal Channel Orb Bunny to Popopoc (DNT)"] = {
361799,
},
["Segen der Nachtfae"] = {
361801,
},
["Siegel der Bastion"] = {
361803,
361805,
},
["Segen der Bastion"] = {
361804,
},
["Siegel von Revendreth"] = {
361806,
361808,
},
["Eifer des Venthyr"] = {
361807,
},
["Siegel von Maldraxxus"] = {
361809,
361811,
},
["Macht des Nekrolords"] = {
361810,
},
["[DND] Coreless Jiro - Flag Tracking Quest"] = {
361824,
},
["Fluch des Verbannten"] = {
361829,
},
["Gabe der Creatii"] = {
361831,
364879,
},
["Kosmischer Ausstoß"] = {
361833,
361835,
361838,
362077,
362081,
364992,
364994,
364995,
365343,
365344,
365345,
365346,
365347,
368097,
370159,
},
["[DNT] Crown of Wills"] = {
361837,
},
["[DNT] Assign Prompts"] = {
361840,
},
["Herrschaft widerstehen"] = {
361841,
},
["Channel from Pylon Bunny to Pocopoc (DNT)"] = {
361842,
},
["Beschwörung aufrechterhalten: Älteste Ara"] = {
361843,
},
["[DNT] Resist Domination Trigger"] = {
361844,
361845,
},
["[DNT] 1st Prompt"] = {
361846,
},
["[DNT] Aura Clean Up"] = {
361847,
},
["[DNT] Play Glyph A"] = {
361849,
},
["Älteste Ara beschwören"] = {
361851,
},
["Kosmisches Beben"] = {
361853,
363994,
363996,
},
["Katastrophenleid"] = {
361855,
},
["Protoformschmiede"] = {
361856,
},
["[DND] Consume Currency"] = {
361857,
},
["[DNT] Shard FX"] = {
361858,
},
["[DNT] Spawn Random Wave"] = {
361859,
},
["[DND] Coreless Jiro - Push Reward"] = {
361860,
},
["[DNT] Inoculated"] = {
361865,
},
["Stechender Schutz"] = {
361868,
361896,
363819,
363821,
},
["Channel Pocopoc to Big Orbs (DNT)"] = {
361878,
},
["Nekromantische Macht abbrechen"] = {
361883,
},
["Vierfingerstrahl"] = {
361885,
361893,
361894,
},
["10 dankbare Gaben"] = {
361886,
},
["Q4 Wave 3 Death Conversation [DNT]"] = {
361887,
},
["[DND] Coreless Jiro - Interact Visual"] = {
361888,
},
["[DNT] Waterfall Magic Impact"] = {
361892,
},
["Schlüsselsteinfragment ergreifen"] = {
361899,
},
["Schlüsselsteinfragment tragen"] = {
361900,
},
["[DNT] Progenitor Dissolve"] = {
361902,
},
["Schatten manifestieren"] = {
361913,
361915,
364996,
367881,
},
["FX Test Spell [DNT]"] = {
361914,
406986,
},
["Zerschmettertes Prisma"] = {
361916,
368363,
368527,
368908,
},
["Aufmerksamer Pocopoc"] = {
361917,
361926,
361927,
361928,
361968,
361969,
},
["Wasserbehälter tragen"] = {
361919,
365331,
365432,
},
["Mit Wasser besprenkeln"] = {
361921,
365330,
365433,
},
["Ephemere Ladung"] = {
361922,
361939,
362051,
362314,
362315,
},
["Weggeschnappt"] = {
361932,
},
["Rollende Transformation"] = {
361936,
361942,
362868,
363786,
363808,
},
["Beherrschter Pylon"] = {
361944,
361994,
},
["Vollständige Gestalt"] = {
361945,
},
["[DNT] Temp Raid Warning"] = {
361946,
},
["Cosmetic - Offhand Keystone"] = {
361947,
},
["Sprache: Verbal I"] = {
361948,
361961,
},
["1.000 Anima"] = {
361952,
},
["[DNT] Scene - Ch7"] = {
361954,
},
["[DNT] Post RTC RP Event"] = {
361955,
},
["[DNT] Tracking Action (from gossip)"] = {
361957,
},
["[DNT] Trigger Water Effects"] = {
361958,
365329,
365434,
},
["[DNT] Cancel Waterfall Aura"] = {
361959,
},
["Giftzone"] = {
361960,
361962,
},
["Incredible!"] = {
361963,
},
["Erfüllte Schläge"] = {
361965,
361966,
374788,
406305,
406311,
406313,
406494,
407300,
1252117,
1260214,
},
["Entfesselte Erfüllung"] = {
361967,
},
["[DND] Cooldown"] = {
361971,
},
["[DNT] Carrying Mawmetal Shard C (Flag)"] = {
361972,
},
["[DNT] Carrying Mawmetal Shard D (Flag)"] = {
361973,
},
["[DNT] Awakening Participation"] = {
361977,
},
["Diener erwecken"] = {
361978,
},
["[DNT] Awakening Ritual Position"] = {
361980,
},
["[DNT] Ritual Effect"] = {
361982,
},
["Angriffscombo"] = {
361983,
},
["Fahrzeug"] = {
361984,
361985,
363315,
369094,
392590,
401565,
},
["Hymne der Ewigen"] = {
361988,
365382,
},
["Pylon Dissolve out"] = {
361995,
},
["Pylon Dissolve In"] = {
361997,
},
["Automaspitzhacke"] = {
361998,
},
["Sprache: Metrundisch"] = {
362000,
},
["Bauarbeiten"] = {
362001,
362002,
},
["Erfüllte Verwundbarkeit"] = {
362008,
},
["Ende der Ewigkeit"] = {
362012,
363542,
363543,
365725,
},
["Blasphemy Success Visual"] = {
362014,
},
["Blutvorhang"] = {
362016,
362018,
362021,
362115,
},
["[DNT] Ping: Approach comment"] = {
362017,
362026,
362029,
362032,
1225488,
},
["Gabe der Genesii"] = {
362022,
},
["Gabe der Nascii"] = {
362023,
},
["Unerbittliche Herrschaft"] = {
362024,
362028,
362030,
362058,
364250,
364288,
364292,
367851,
},
["[DND] Coreless Jiro - Summon Jump Point"] = {
362027,
},
["[DNT] AIcast Conversation"] = {
362033,
},
["Test cone attack :)"] = {
362034,
},
["Sessile Creature - Player Tester"] = {
362035,
362037,
},
["[DND] Power Bar - Mount"] = {
362036,
},
["[DND] Cancel Pet Upgrades"] = {
362041,
},
["[DNT] Progenitor Heal Cosmetic"] = {
362044,
},
["[DNT] Despawn Ritual Clones"] = {
362045,
},
["Erdspaltergeschosse"] = {
362048,
369652,
369653,
369654,
369655,
369656,
369657,
},
["Bollwerk des Willens"] = {
362053,
},
["Beißender Frost"] = {
362059,
362060,
388924,
},
["[DNT] Progenitor Visuals"] = {
362061,
},
["Auswendig gelernt"] = {
362062,
362094,
362097,
362100,
},
["Jiro verstehen"] = {
362063,
},
["[DNT] Cancel Memorize"] = {
362065,
},
["Sprache - Metrundisch"] = {
362066,
},
["Sprache: Glyphisch 1"] = {
362067,
},
["Language - Glyphic 1"] = {
362068,
},
["Language - Glyphic 2"] = {
362069,
},
["Language - Interface 1"] = {
362070,
},
["Language - Interface 2"] = {
362071,
},
["Understand Jiro - Text Aura |L291-Title test|l"] = {
362072,
},
["Phantasma gewähren"] = {
362073,
},
["Explosives Wissen"] = {
362084,
},
["Beim Wirken verlangsamt"] = {
362087,
},
["Kosmische Unregelmäßigkeit"] = {
362088,
},
["[DNT] Maw Visuals"] = {
362090,
},
["Unwillige Vereinigung"] = {
362092,
362280,
},
["[DNT] Progenitor Dissolve Out"] = {
362102,
},
["Schlüsselsteine sichtbar"] = {
362104,
},
["[DNT] Push RP Event"] = {
362105,
367304,
},
["Portalstupser"] = {
362106,
362107,
},
["Portal Ping (DNT)"] = {
362108,
},
["Portalverfolger"] = {
362109,
},
["Cosmic Energy Pool R8 (DNT)"] = {
362110,
},
["Add Aura Stacks - Progenitor Power + 3 (DNT)"] = {
362111,
},
["Add Aura Stacks - Progenitor Power +3 (TAP LIST) [DNT]"] = {
362112,
},
["Supererhitzte Ephemera"] = {
362114,
365389,
365994,
},
["Ephemere Fragmente"] = {
362116,
362117,
362118,
362119,
365416,
},
["Explodierende Leichen"] = {
362120,
362121,
362122,
362123,
362124,
362126,
362127,
362128,
},
["Bebende Schritte"] = {
362129,
362130,
362131,
369883,
393394,
393395,
393397,
393399,
},
["Animazuflucht"] = {
362133,
362134,
362270,
364869,
364870,
364897,
364899,
},
["Verderbte Stöße"] = {
362136,
362171,
362184,
364190,
},
["Verderbte Wunde"] = {
362137,
362138,
362172,
},
["Verwundender Speer"] = {
362139,
362150,
362188,
},
["Blocker Aura: Ability 1 (Dirt) [DNT]"] = {
362140,
},
["Stachelstollen"] = {
362141,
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
["Unbestrittene Autorität"] = {
362147,
362159,
362160,
364024,
364025,
364028,
},
["Helfende Hand"] = {
362148,
413237,
},
["Phalanx der Aufgestiegenen"] = {
362149,
},
["Schmerzhafte Mahnung"] = {
362151,
},
["Schattenmeisterschaft"] = {
362152,
},
["[DNT] Corpse Catcher Marker"] = {
362153,
},
["Sperrfeuer des Zweifels"] = {
362155,
362156,
362157,
},
["Verfallsmeisterschaft"] = {
362158,
},
["Freundschaftssystem"] = {
362167,
},
["Ausstoßschmettern"] = {
362168,
362175,
},
["Ensemble: Rabenkrones Kampfplatte"] = {
362169,
},
["Initial Monk"] = {
362170,
},
["Jebs Monokel"] = {
362176,
},
["Kreide des unermüdlichen Griffs"] = {
362185,
},
["[DNT] Ping Orb"] = {
362187,
362199,
},
["Automatischer Greifhaken"] = {
362191,
367105,
},
["Unerbittliches Elend"] = {
362192,
},
["Schildtrank"] = {
362197,
372010,
},
["Durchgebrochen"] = {
362200,
},
["[DNT] Cancel Orbs"] = {
362203,
},
["Machtfusion"] = {
362204,
},
["Die Singularität"] = {
362207,
362213,
363634,
363773,
365667,
},
["Vomhops!"] = {
362209,
362210,
362215,
},
["Quests der Phase 8 von Kapitel 4 beginnen"] = {
362223,
},
["Aura von Jaina beschwören"] = {
362225,
},
["Aura von Thrall beschwören"] = {
362226,
},
["Derwischian beschwören"] = {
362229,
362230,
369730,
},
["Tethalash beschwören"] = {
362259,
362260,
},
["Nethalan beschwören"] = {
362262,
362263,
},
["Quasarstrahlung"] = {
362271,
362272,
362273,
362274,
},
["Himmlischer Kollaps"] = {
362275,
},
["Transformation des schamlosen Wirts"] = {
362286,
},
["Erfülltes Beben"] = {
362287,
362288,
363964,
},
["Chiffren, Woche 8"] = {
362290,
},
["Geofusionierter Ausstoß"] = {
362291,
362292,
362294,
},
["Chiffren, Woche 1"] = {
362295,
},
["Chiffren, Woche 2"] = {
362296,
},
["Chiffren, Woche 3"] = {
362299,
},
["Chiffren, Woche 4"] = {
362300,
},
["Chiffren, Woche 5"] = {
362301,
},
["Transformation des Herrn der Nacht"] = {
362302,
},
["[DNT] Summon Overgrowth"] = {
362303,
},
["Chiffren, Woche 6"] = {
362304,
},
["Chiffren, Woche 7"] = {
362305,
},
["Barriere deaktivieren - Osten"] = {
362306,
},
["[DNT] Interact Console - Effects"] = {
362307,
},
["JDP - Test - ScreenEffect"] = {
362311,
},
["[DNT] Enable Energize Orb Extra Button"] = {
362322,
},
["Kugel ermächtigen"] = {
362323,
},
["Verwandlung des eifrigen Begleiters"] = {
362324,
},
["Sündenfresserblüte"] = {
362328,
362329,
},
["[DNT] KCtP: Orb Energized"] = {
362330,
},
["pscar test trinket"] = {
362332,
},
["Geofusionierte Stärke"] = {
362333,
},
["Splitter des Zweifels"] = {
362334,
362339,
},
["Geometalltotem"] = {
362338,
},
["Unterdrückungsverbindung"] = {
362341,
},
["Bürde des Zweifels"] = {
362343,
},
["Mod Scale 100%"] = {
362346,
},
["Festsetzende Waffe"] = {
362353,
},
["[DNT] Energized Orb A VFX"] = {
362356,
},
["Cosmic Energy Pool R10 (DNT)"] = {
362358,
},
["Cosmic Energy Pool R12 (DNT)"] = {
362359,
},
["[DNT] Energized Orb B VFX"] = {
362360,
},
["[DNT] Energized Orb C VFX"] = {
362364,
},
["[DNT] Energized Orb D VFX"] = {
362365,
},
["Plünderobjekte entfernen"] = {
362366,
},
["Ewige Strahlung"] = {
362382,
362384,
364701,
},
["Kosmos manifestieren"] = {
362390,
},
["Regen der Verzweiflung"] = {
362391,
362392,
362393,
362394,
362395,
362396,
},
["Firims Mittlerportal"] = {
362398,
362443,
362446,
},
["Spiegelbild der verlorenen Seele"] = {
362402,
},
["Seelenenergie"] = {
362404,
},
["Königsgram hungert"] = {
362405,
362406,
362407,
},
["Ätzende Antumbra"] = {
362416,
362417,
362429,
},
["Martyrium"] = {
362422,
363893,
},
["[DNT] Poco Scanning"] = {
362423,
},
["Seelensplitter zurückgewinnen"] = {
362424,
},
["Soul Shard Area Trigger"] = {
362425,
},
["Abgestimmt"] = {
362426,
372195,
1246718,
},
["Materiezerfall"] = {
362430,
362440,
364881,
366805,
},
["Talente"] = {
362431,
},
["Kollabierte Barriere"] = {
362432,
},
["[DNT] Spells Equipped Counter - Offensive"] = {
362442,
},
["Übertragen"] = {
362450,
},
["Ping - Eye"] = {
362451,
},
["[DNT] Voice Glyph A"] = {
362452,
},
["Orbs Absorbed (DNT)"] = {
362454,
},
["Stärkungszauber (Flächeneffekt)"] = {
362455,
362571,
362756,
362758,
},
["[DNT] Voice Glyph B"] = {
362457,
},
["[DNT] Voice Glyph C"] = {
362458,
},
["[DNT] Voice Glyph D"] = {
362459,
},
["[DNT] Voice Glyph E"] = {
362460,
},
["[DNT] Voice Glyph F"] = {
362461,
},
["[DNT] Fallen Automa"] = {
362463,
},
["[DNT] Channel Domination"] = {
362464,
362465,
363390,
},
["[DNT] Domination Shaping"] = {
362466,
},
["Mirror Image Spawn (Ignore Phase Shift)"] = {
362473,
},
["Mirror Image (Ignore Phase Shift)"] = {
362474,
},
["Zum Gefäß zurückkehren"] = {
362476,
},
["Ermächtigte Detonation"] = {
362487,
},
["Ermächtigte Bestrafermine"] = {
362488,
362489,
},
["Shade Phase Spawn Visual Cosmetics"] = {
362490,
},
["Flinkfeder beschwören"] = {
362491,
},
["Shade Weather Cosmetics"] = {
362493,
},
["Zeremonie zur Erschaffung des Schemens"] = {
362496,
362497,
362500,
},
["Kritische Kraft"] = {
362498,
},
["Teleport (INTERNAL)"] = {
362502,
362519,
362522,
},
["Flight (DNT)"] = {
362503,
362520,
362523,
},
["Griff der Herrschaft"] = {
362505,
365216,
365717,
365720,
365721,
369125,
},
["[DNT] Player Left Circle"] = {
362508,
},
["Cancel Fleet-Featherve"] = {
362509,
},
["[DNT] Enemy Entered Circle"] = {
362511,
},
["Lore Console - Buff - Area Trigger Visual"] = {
362512,
},
["Zerstörung (Anstiegsaura)"] = {
362513,
},
["Kodah überwältigt"] = {
362517,
},
["[DNT] Ping Firim"] = {
362518,
},
["[DNT] Remove Feared"] = {
362526,
},
["[DNT] Exit ZM"] = {
362527,
},
["Barriere deaktivieren - Westen"] = {
362528,
},
["Barriere deaktivieren - Süden"] = {
362529,
},
["[DNT] Death Aura"] = {
362531,
},
["Primus Arrangement Locus Visual (DNT)"] = {
362533,
},
["Primus Arrangement Locus Gained - Player [DNT]"] = {
362536,
},
["Krav'rel to Azure Archives (DNT)"] = {
362544,
},
["Azure Archives to Camp Antonidas  (DNT)"] = {
362553,
},
["Fortschreitende Macht"] = {
362560,
},
["\"We are Leaving\" Exit Trigger"] = {
362561,
},
["Federfeuer"] = {
362562,
362594,
},
["[DNT] Attuning"] = {
362563,
362564,
},
["Überschüssiger Speichel"] = {
362572,
},
["[DNT] Fallen Mawsworn"] = {
362575,
},
["Bombing Run (DNT)"] = {
362577,
},
["Cosmetic - Stand, 0%"] = {
362578,
},
["[DNT] Progenitor Defense Orb"] = {
362580,
},
["[DNT] Progenitor Defense Bolt"] = {
362583,
},
["Verschmelzende Dunkelheit"] = {
362585,
},
["[DNT] Opening Portal"] = {
362588,
},
["Kalthraz Fortress to Azure Archives (DNT)"] = {
362589,
},
["Echos von Stratholme"] = {
362593,
362609,
362764,
362765,
362767,
364034,
364036,
364037,
364072,
},
["Pocopocs Geschwindigkeitserhöhung"] = {
362600,
},
["Schöpfungskatalysator benutzen"] = {
362606,
},
["Interior Locus Formation Gained - Player [DNT]"] = {
362607,
},
["Locusverschiebung"] = {
362608,
362642,
362648,
362676,
362677,
362678,
362679,
362680,
363385,
363474,
363507,
364413,
366839,
367289,
},
["Vorreiterspurt"] = {
362611,
363693,
368178,
},
["Großschwert der aussichtslosen Visionen"] = {
362616,
},
["Ephemere Annäherungsmine"] = {
362619,
362959,
},
["Weltboss"] = {
362621,
372891,
372892,
372893,
372894,
372895,
372896,
1298539,
1298541,
},
["Partikel manifestieren"] = {
362624,
},
["Wahre Aura"] = {
362627,
364872,
364875,
},
["Kalecgos fliegt vorbei"] = {
362630,
},
["[DNT] Nesting Hawks Participation Aura"] = {
362632,
},
["[DNT] KC: Grant Talk Credit Exile"] = {
362635,
},
["[DNT] KC: Periodically Trigger KC"] = {
362636,
},
["Gefräßigkeit"] = {
362637,
},
["Gestohlenes Relikt"] = {
362638,
},
["Archetyp der Befriedigung beschwören"] = {
362640,
},
["Teleport to Platform 1 (DNT)"] = {
362641,
},
["Teleport to Platform 2 (DNT)"] = {
362645,
},
["Secundus Arrangement Locus Gained - Player [DNT]"] = {
362646,
},
["Secundus Arrangement Locus Visual (DNT)"] = {
362647,
},
["Kosmisches Leck"] = {
362650,
},
["Kosmische Energie absorbieren"] = {
362651,
},
["Vorsatz"] = {
362652,
},
["Leporiden werfen"] = {
362655,
},
["[DNT] Grab Bunny"] = {
362656,
},
["[DNT] Exile Name Change"] = {
362658,
},
["Ausrichtungsverschiebung"] = {
362659,
},
["[DNT] Energizing Aura"] = {
362660,
},
["Teleport to Platform 3 (DNT)"] = {
362662,
},
["Teleport to Platform 4 (DNT)"] = {
362663,
},
["Teleport to Platform 5 (DNT)"] = {
362664,
},
["Teleport to Platform 6 (DNT)"] = {
362665,
},
["Teleport to Starting Chamber (DNT)"] = {
362666,
},
["Tertius Arrangement Locus Gained - Player [DNT]"] = {
362667,
},
["Quartus Arrangement Locus Gained - Player [DNT]"] = {
362668,
},
["Quintus Arrangement Locus Gained - Player [DNT]"] = {
362669,
},
["Ultimus Arrangement Locus Gained - Player [DNT]"] = {
362670,
},
["Tertius Arrangement Locus Visual (DNT)"] = {
362671,
},
["[DNT] Flag Tracking Quest - Exile Name Change"] = {
362672,
},
["Quartus Arrangement Locus Visual (DNT)"] = {
362673,
},
["Quintus Arrangement Locus Visual (DNT)"] = {
362674,
},
["Ultimus Arrangement Locus Visual (DNT)"] = {
362675,
},
["Ride Progenitor Orb One  (DNT)"] = {
362686,
},
["Add Aura Stacks - Progenitor Power + 12 (DNT)"] = {
362687,
},
["Add Aura Stacks - Progenitor Power +8 (TAP LIST) [DNT]"] = {
362688,
},
["Add Aura Stacks - Progenitor Power +5 (TAP LIST) [DNT]"] = {
362689,
},
["Wurmlochfragmente"] = {
362690,
362691,
362693,
},
["Interdimensionales Wurmloch"] = {
362692,
362733,
362734,
362760,
362762,
363167,
363168,
363169,
363170,
363599,
363601,
363602,
363604,
364307,
364387,
364388,
364389,
364390,
364669,
},
["Fungusephemera"] = {
362694,
},
["Ephemeres Tempo"] = {
362695,
},
["Summon Summon Energy Orb [DNT]"] = {
362696,
},
["Missile: Summon Cosmic Energy Orb [DNT]"] = {
362697,
},
["Entschlossenheit des Gladiators"] = {
362699,
366220,
366221,
366236,
},
["Ping Orb [DNT]"] = {
362703,
},
["Add Aura Stacks - Progenitor Power + 1 (AOE) (DNT)"] = {
362704,
},
["[DND] Cancel Pet Upgrades - Mount"] = {
362707,
},
["Aggressive Koroutinen"] = {
362708,
365520,
},
["Zuschauen"] = {
362709,
},
["Bogenfeger"] = {
362710,
},
["[DND] Cancel Pet Upgrades - Aggressive Coroutines"] = {
362713,
},
["Schleudergang"] = {
362715,
362716,
},
["[DNT] Phase: Exile Not Battling Devourers"] = {
362718,
},
["Ghost Visual Cosmetics"] = {
362719,
368977,
369016,
370833,
1310452,
},
["Beim Vorherigen zuschauen"] = {
362720,
},
["Beim Nächsten zuschauen"] = {
362722,
},
["Area Trigger: Cosmic Leak [DNT]"] = {
362724,
366265,
},
["Kollidierende Energien"] = {
362726,
},
["Klagendes Ableben"] = {
362727,
},
["Aura des sicheren Fallens"] = {
362728,
},
["[PH] Reset Pet Upgrades - Action Set Trigger"] = {
362729,
},
["Interdimensionales Wurmloch B nach A"] = {
362735,
363603,
},
["[DNT] Hungry Hawk Active Aura"] = {
362736,
},
["[DNT] Ping Wasps"] = {
362737,
},
["Pre-Prod Scene (DNT)"] = {
362742,
},
["[DNT] Ping: Pause Position"] = {
362745,
},
["Kanalisierungsfehlschlag"] = {
362747,
},
["Kosmischer Elementar"] = {
362748,
},
["Regenerative Suspension"] = {
362751,
},
["Azurathel im Sturmrisskrater sehen"] = {
362752,
},
["Injured (DNT)"] = {
362755,
},
["Hastige Einsicht"] = {
362757,
},
["Mächtiges Wissen"] = {
362759,
369008,
},
["Interdimensionales Wurmloch A nach B"] = {
362761,
363600,
},
["Soul Despawn Visual"] = {
362766,
413980,
},
["Tachyonauswurf"] = {
362768,
362769,
},
["Irrsinnige Entschlossenheit"] = {
362780,
},
["Die Pocopocverteidigung"] = {
362784,
362865,
},
["Sprache: Verbal 2"] = {
362785,
362786,
},
["Kolossalen Aureliden besiegt"] = {
362787,
362788,
},
["Interact (Summon Pocopoc) [DNT]"] = {
362789,
},
["Sprache: Glyphisch 2"] = {
362790,
},
["Sprache: Schnittstelle 1"] = {
362791,
},
["Sprache: Schnittstelle 2"] = {
362792,
},
["[DNT] Use Lure AI Cast"] = {
362793,
},
["Zentraler Strahl"] = {
362794,
},
["[DNT] Sand Disturbance"] = {
362796,
},
["Kosmische Strahlung"] = {
362797,
362798,
364977,
1224401,
1228367,
1228368,
1232894,
1232895,
1237775,
1237776,
1239403,
1260766,
1260771,
1260777,
1260779,
1260781,
1260786,
1260814,
},
["Glyphe der Verlagerung"] = {
362801,
362802,
362803,
362833,
362834,
362835,
},
["Schlundschlag"] = {
362804,
362807,
363486,
363519,
365901,
},
["Maw Blast Periodic (DNT)"] = {
362808,
},
["Poco-Präzisionsschuss"] = {
362809,
362812,
363384,
363387,
365198,
},
["Versteckter Schlüssel"] = {
362810,
362813,
362816,
},
["Poco-Strahl"] = {
362811,
},
["Set Vignette Record Script Data (DNT)"] = {
362814,
},
["Credit - Ingress Phase Placed [DNT]"] = {
362815,
},
["Set Vignette Record (DNT)"] = {
362817,
},
["Poco-Bumm!"] = {
362818,
363684,
},
["Stumm"] = {
362820,
},
["Poco-Schutz"] = {
362821,
},
["Channel from Player to Door Bunny (DNT)"] = {
362822,
},
["Freigeschaltet 01"] = {
362823,
},
["Freigeschaltet 02"] = {
362824,
},
["Freigeschaltet 03"] = {
362825,
},
["Aura 01 [DNT]"] = {
362826,
},
["Aura 02 [DNT]"] = {
362827,
},
["Aura 03 [DNT]"] = {
362828,
},
["Teleport to Out of Vessel Chamber (DNT)"] = {
362829,
},
["Channel from Pocopoc to Vessel (DNT)"] = {
362830,
},
["Pocopoc Activates Vessel [DNT]"] = {
362831,
},
["Cancel Aura Stacks - Progenitor Power - 99 (DNT)"] = {
362832,
},
["Gewaltiger Knall"] = {
362836,
363527,
363531,
363533,
},
["Zerbrechende Rissschläge"] = {
362838,
362839,
362840,
362842,
362846,
363631,
363691,
365615,
365617,
},
["Visual: Cosmic Leak [DNT]"] = {
362845,
},
["PvP Stats - Spec Stat Template - All Specs (Mage Tower Edition)"] = {
362847,
},
["Pocopoc Preview [DNT]"] = {
362848,
},
["Hyperlichtfunkennova"] = {
362849,
362850,
363718,
363719,
370026,
},
["[DND] Override Spell - Spider Ability Rank 00"] = {
362852,
},
["[DNT] Ping: Comment"] = {
362854,
362856,
},
["Ambience Return (DNT)"] = {
362855,
},
["Echos von Andorhal"] = {
362863,
362864,
363025,
363026,
},
["[DNT] Progenitor Energy Zap"] = {
362866,
},
["Mystischer Glanz"] = {
362867,
},
["Exit (Fail) [DNT]"] = {
362869,
},
["[DNT] Ping Birds"] = {
362871,
384728,
432665,
1225002,
1236698,
},
["[DNT] Unstable Progenitor Energy"] = {
362872,
},
["Temporalkomprimierung"] = {
362874,
362877,
},
["Can Have Elder Ara Guardian Outside Provis Esper [DNT]"] = {
362875,
},
["Ping Elder Ara Guardian [DNT]"] = {
362886,
},
["Oracle Missile (DNT)"] = {
362889,
},
["[DND] Override Spell - snail Ability Rank 00"] = {
362896,
},
["Portal des Primus"] = {
362901,
},
["Open Catalyst Wards Door [DNT]"] = {
362902,
},
["Reist zum Ring der Schicksale"] = {
362903,
},
["Energieprüfung für Kurator (100)"] = {
362906,
},
["Energieleiste des Kurators"] = {
362907,
},
["Hyperlichtkurator, kosmetisch"] = {
362908,
364027,
},
["Schlurfer beschwören"] = {
362917,
},
["Animawyrm abbrechen"] = {
362925,
},
["Alle Beschwörungen verschwinden lassen"] = {
362926,
},
["Despawn All Summons [DNT]"] = {
362927,
},
["Start RTC: Boss Arrives [DNT]"] = {
362929,
},
["End RTC: Boss Arrives [DNT]"] = {
362930,
},
["Pocopocs Flucht"] = {
362933,
362954,
},
["Hyperlichtkuratoren"] = {
362937,
362949,
363252,
363576,
363595,
},
["[DND] Override Spell - Beetle Ability Rank 00"] = {
362938,
},
["Dornenstachel"] = {
362939,
1247685,
1247746,
},
["Is On Peak [DNT]"] = {
362950,
},
["[DND] Override Spell - Elemental Ability Rank 00"] = {
362953,
},
["[DNT] Carry Orb through Barrier"] = {
362958,
},
["Regeneration des Unendlichen"] = {
362961,
},
["[DNT] Ping local Enemies"] = {
362964,
1232604,
1233421,
},
["Kosmische Kugel tragen"] = {
362966,
},
["Blocker: Can Get Credit [DNT]"] = {
362967,
},
["Turn-In Orb [DNT]"] = {
362968,
363007,
},
["Lightning Pools Visual"] = {
362971,
},
["Trigger Scene"] = {
362972,
362981,
},
["Wyrmverfolgung"] = {
362974,
},
["Pelagosverfolgung"] = {
362975,
},
["Meisterschaft: Riesentöter"] = {
362980,
},
["Gelähmt!"] = {
362983,
},
["Zerschmettern des Unendlichen"] = {
362984,
362985,
362992,
},
["[DND] Supportive Coroutine Engaged"] = {
362987,
},
["Erholsames Licht"] = {
362990,
362991,
},
["Unterstützungskoroutine aktiviert"] = {
362993,
},
["[DND] Power Bar  - Aura - Supportive Coroutine"] = {
362996,
},
["Summon Orb [DNT]"] = {
362997,
367251,
},
["[DND] Cancel Pet Upgrades - Supportive Coroutine"] = {
362998,
},
["Oracle Missile To Ground (DNT)"] = {
362999,
},
["Ping Corpses [DNT]"] = {
363001,
},
["Oracle Awakens (DNT)"] = {
363002,
},
["Paralyseimmunität"] = {
363003,
},
["[DNT] Delay for Immunity"] = {
363004,
},
["Kill Credit: Done!"] = {
363008,
},
["Progenitortrank trinken"] = {
363010,
},
["Dropping Stuff [DNT]"] = {
363012,
},
["Unendlicher Überschuss"] = {
363013,
},
["Relikt nähern"] = {
363014,
},
["Wasps Everywhere [DNT]"] = {
363015,
},
["Ground Opens Up [DNT]"] = {
363016,
},
["Progenitor Drip [DNT]"] = {
363017,
},
["Nekrotische Klauen"] = {
363019,
363020,
364329,
365437,
365438,
},
["Zu Königsgram zurückkehren"] = {
363021,
363022,
},
["Zeremonie zum Verschwinden des Schattens"] = {
363023,
},
["Nekrotische Detonation"] = {
363024,
},
["Relikt dechiffrieren"] = {
363034,
363139,
363258,
363575,
363594,
363961,
365577,
367711,
},
["Tethos Summon [DNT]"] = {
363035,
},
["Ephemerer Eifer"] = {
363036,
363037,
363100,
363101,
363111,
},
["Schlüsselstein herstellen"] = {
363038,
},
["Trigger Next Phase"] = {
363039,
443486,
},
["Gebräu der Gefallenen"] = {
363041,
},
["Überwucherter Schutz"] = {
363042,
364354,
},
["Schöpfungskatalysator-Minispiel, Verfolgungsaura"] = {
363043,
},
["Schlüsselstein herstellen fehlgeschlagen"] = {
363050,
},
["Kachel A drücken"] = {
363051,
},
["Kachel B drücken"] = {
363052,
},
["Kachel C drücken"] = {
363053,
},
["Kachel D drücken"] = {
363054,
},
["Kachel E drücken"] = {
363055,
},
["Kachel F drücken"] = {
363056,
},
["Trigger Remove Tile A"] = {
363059,
},
["Trigger Remove Tile B"] = {
363060,
},
["Trigger Remove Tile C"] = {
363061,
},
["Trigger Remove Tile D"] = {
363062,
},
["Trigger Remove Tile E"] = {
363063,
},
["Trigger Remove Tile F"] = {
363065,
},
["Einen Stapel der Verfolgungsaura des Schöpfungskatalysator-Minispiels entfernen"] = {
363067,
},
["Drücken"] = {
363070,
367027,
367030,
367031,
367032,
1309457,
},
["[DNT] AIcast Start Q4 Convo"] = {
363072,
},
["Mobilitätskonter"] = {
363074,
},
["Defensivkonter"] = {
363076,
},
["[DNT] Spells Equipped Counter - Utility"] = {
363078,
},
["[DNT] Dragonsmeet to Emerald Gardens"] = {
363083,
},
["Lichtloser Peiniger"] = {
363086,
},
["Add Aura Stacks - Progenitor Power +1 (TAP LIST) [DNT]"] = {
363087,
},
["Kosmische Verschiebung"] = {
363088,
363090,
369005,
},
["Scorxia reiten"] = {
363089,
},
["Sieg über Spielercharakter"] = {
363091,
},
["Scorxia beschwören"] = {
363097,
},
["Rückblende: Gegenangriff"] = {
363098,
},
["Nascence Attendant Ride (DNT)"] = {
363102,
363103,
},
["Luftschiff"] = {
363104,
428758,
431964,
431965,
436030,
436114,
446187,
446546,
449772,
449790,
449791,
450457,
453376,
453847,
453849,
454344,
455589,
460140,
460142,
460221,
460222,
},
["Nascence Attendant Ride Cancel (DNT)"] = {
363105,
},
["Himmlischer Terminator"] = {
363108,
363109,
363110,
},
["Supernova der Genesis"] = {
363112,
363114,
},
["Kbato"] = {
363113,
363918,
},
["Instabiles Materiefeld"] = {
363115,
365563,
371168,
},
["Akribische Entschlossenheit des Gladiators"] = {
363117,
},
["Urzeitlicher Ausstoß"] = {
363118,
363119,
},
["Hallende Entschlossenheit des Gladiators"] = {
363121,
},
["Verschlingerspalt"] = {
363122,
},
["[DNT] Check for Paralyzed"] = {
363127,
},
["Vernichtet"] = {
363131,
364945,
},
["Kolossale Schwarzklauenschlundratte"] = {
363136,
},
["Phase 1 abgeschlossen"] = {
363137,
},
["Die Todesschneise"] = {
363138,
363140,
363180,
363187,
363188,
363189,
363190,
363192,
363193,
363196,
},
["Energieprüfung für Xy'mox (100)"] = {
363141,
},
["Relikt nähern 1"] = {
363142,
},
["Leichte Verschiebung"] = {
363143,
},
["Mittlere Verschiebung"] = {
363144,
},
["Schwere Verschiebung"] = {
363145,
},
["Sturmrisskrater, Rückblende"] = {
363146,
},
["Flegelangriffstest"] = {
363147,
},
["Progenitorkugel beschwören"] = {
363149,
363150,
},
["Checking Orb [DNT]"] = {
363151,
},
["Checking Orb (Return) [DNT]"] = {
363156,
},
["Cosmic Energy Visual (DNT)"] = {
363157,
},
["Ride Orb Interaction (DNT)"] = {
363160,
},
["Ejected from Progenitor Orb (DNT)"] = {
363161,
},
["Ride Progenitor Orb 2 (DNT)"] = {
363162,
},
["[DNT] Apply Customization"] = {
363163,
},
["Sphärensprung 1"] = {
363166,
},
["Sphärensprungmeister"] = {
363171,
},
["Mechanismus der Auslöschung"] = {
363174,
},
["Ruf der Auslöschung"] = {
363175,
},
["Schlundschemen erscheinen"] = {
363176,
},
["Kolossale Umbralederschlundratte"] = {
363178,
},
["Rächer (ermächtigt)"] = {
363181,
},
["Aasaura"] = {
363184,
},
["Klaustrophobisch (ermächtigt)"] = {
363185,
},
["Ansteigender Schaden durch 'Schrei der Verdammten'"] = {
363197,
},
["Verstärkt: Inspirierend (ermächtigt)"] = {
363202,
},
["Verstärkt: Verdammnisleitungen (ermächtigt)"] = {
363206,
},
["Verstärkung (ermächtigt)"] = {
363208,
},
["Gehärtet (ermächtigt)"] = {
363212,
},
["Verstärkt: Anhänger von Klontzas (ermächtigt)"] = {
363215,
},
["Abriegeln (ermächtigt)"] = {
363218,
},
["Wütend (ermächtigt)"] = {
363219,
},
["Set Floor Layout Intermission"] = {
363221,
},
["Verstärkt: Reflektierend (ermächtigt)"] = {
363224,
},
["Übernatürliche Macht (ermächtigt)"] = {
363226,
},
["Thanatophobie (ermächtigt)"] = {
363227,
},
["Entsetzliche Schatten"] = {
363232,
363235,
},
["[DNT] Set Values"] = {
363234,
},
["Finten und Fallen (ermächtigt)"] = {
363237,
},
["Unnatürliche Magie (ermächtigt)"] = {
363238,
},
["Unnatürliche Stärke (ermächtigt)"] = {
363240,
},
["Verstärkt: Unaufhaltsam (ermächtigt)"] = {
363244,
},
["Unaufhaltsam (ermächtigt)"] = {
363247,
},
["Instabile Verdammnis (ermächtigt)"] = {
363248,
},
["Vombatabeutel"] = {
363255,
},
["Saezurah beschwören"] = {
363260,
363261,
},
["Firim beschwören"] = {
363262,
363263,
},
["Broken Shore Scene [DNT]"] = {
363268,
},
["Zeitteleport zur Verheerten Küste"] = {
363271,
},
["Zeitteleport zum Temporalen Konflux"] = {
363277,
},
["Zeitteleport nach Azmerloth"] = {
363280,
},
["Fehlstart"] = {
363282,
},
["Verderbnis bannen"] = {
363283,
363284,
},
["[DNT] Low Progenitor Energy"] = {
363286,
},
["Channel Pocopoc to Nascence Attendant Vehicle (DNT)"] = {
363288,
},
["Attendant Vehicle Found - Ping Pocopoc (DNT)"] = {
363289,
},
["Im Kreis"] = {
363290,
},
["On 1st Platform (DNT)"] = {
363291,
},
["Cancel On Third Platform (DNT)"] = {
363292,
},
["Felsschmetterer"] = {
363293,
363294,
},
["Ping Rubble - Locus Shift  (DNT)"] = {
363295,
},
["Zeitteleport zu den Gnollkriegen"] = {
363296,
},
["Kolossale Seelenfetzerschlundratte"] = {
363297,
},
["Konstellar"] = {
363298,
363629,
363869,
363870,
363871,
365277,
365282,
365286,
365552,
367273,
},
["Ewigkeitsantrieb"] = {
363300,
363340,
363407,
363954,
368046,
368146,
368540,
368542,
368965,
},
["[DNT] Remove Aura"] = {
363308,
1222870,
1293796,
},
["[DNT] Cancel Summons and Debuffs"] = {
363309,
},
["Mysteriöses Siegel"] = {
363311,
363345,
363347,
363348,
},
["Summon"] = {
363313,
},
["Roped Bird [DNT]"] = {
363314,
},
["[DNT] Console 1 - Is Deactivated - Set Auto Reopen Console Timer"] = {
363316,
},
["Credit - Ingress Fragment 1 Acquired  [DNT]"] = {
363317,
},
["Credit - Ingress Fragment 2 Acquired  [DNT]"] = {
363318,
},
["Credit - Ingress Fragment 3 Acquired  [DNT]"] = {
363319,
},
["[DNT] Console 1 - Cypher No Longer Detected - Reopen Console"] = {
363320,
},
["Ping Rubble - Transport Symbol  (DNT)"] = {
363321,
},
["Ping Rubble - Ingress Phrase  (DNT)"] = {
363322,
},
["Chiffre aktiv"] = {
363326,
},
["Dimensionstranslator"] = {
363327,
363328,
},
["Pure Geschwindigkeit"] = {
363329,
},
["Automatische Wiederherstellung"] = {
363330,
363429,
363430,
364311,
},
["Eiserner Griff"] = {
363332,
370718,
},
["Kreatur"] = {
363335,
},
["Gabe von Azeroth"] = {
363337,
363338,
363339,
},
["[DNT] Console 2 - Is Deactivated - Set Auto Reopen Console Timer"] = {
363341,
},
["[DNT] Console 2 - Cypher No Longer Detected - Reopen Console"] = {
363342,
},
["Piekfeiner Pocopoc"] = {
363346,
366698,
},
["Auslöser für Gabe von Azeroth"] = {
363354,
},
["Protoformfehlausrichtung"] = {
363356,
},
["Protoformbauplan erzeugen"] = {
363357,
},
["[DNT] Console 1 - Cypher Detected - Inform Master Controller"] = {
363358,
},
["[DNT] Console 2 - Cypher Detected - Inform Master Controller"] = {
363359,
},
["Herausforderung abgeschlossen"] = {
363360,
363361,
363362,
363363,
363364,
363365,
363367,
363368,
363369,
363370,
363371,
363372,
},
["Nest anpingen"] = {
363373,
363383,
},
["Sauger"] = {
363374,
441488,
},
["Wächterpassagier"] = {
363376,
364273,
},
["[DNT] High Progenitor Energy"] = {
363378,
},
["Temporalbeschleunigung"] = {
363379,
383418,
396195,
396204,
417581,
467768,
1230571,
},
["[DND] Cancel Auras"] = {
363380,
},
["Protolebensbauplan erschaffen"] = {
363382,
},
["Verteidigungsmodus"] = {
363392,
},
["Bauplan konvertieren"] = {
363393,
},
["Ramm-bazamba"] = {
363394,
},
["Disharmonisches Schmettern"] = {
363396,
},
["[DNT] Teleporter"] = {
363398,
},
["Sphäre werfen"] = {
363403,
},
["Progenitorschmieden"] = {
363404,
},
["Arktischer Angriff"] = {
363411,
364383,
364384,
456230,
},
["Vorreiterringe"] = {
363412,
364393,
364394,
364395,
364465,
365467,
365593,
365603,
365607,
},
["Genesisringe"] = {
363413,
363418,
363419,
363520,
363662,
364385,
364604,
365468,
365606,
365609,
365610,
365618,
365619,
365711,
366754,
368892,
},
["Fraktalhülle"] = {
363414,
364229,
368671,
},
["Fraktalenergie"] = {
363415,
363416,
},
["[DNT] Death Ping Boss"] = {
363417,
376731,
},
["[DNT] I Know Console 1 is Deactivated"] = {
363421,
},
["[DNT] I Know Wall Is Active"] = {
363422,
},
["[DNT] Energy Wall - Maintain Area Trigger for Active Wall Gossip"] = {
363423,
},
["[DNT] I Know Console 2 is Deactivated"] = {
363424,
},
["Eine einfache Aufgabe"] = {
363425,
},
["Brennende Kerze"] = {
363426,
409119,
1280853,
1281709,
},
["Ausgelöschte Kerze"] = {
363427,
},
["Ephemerastrahl"] = {
363431,
363514,
363515,
363516,
},
["Checking Golden Orb [DNT]"] = {
363432,
},
["Temporalinterferenz"] = {
363434,
},
["Vespiden beschwören"] = {
363436,
},
["Checking Golden Orb (Return) [DNT]"] = {
363437,
},
["Pochut"] = {
363442,
},
["Allgemeiner Auslöser 22"] = {
363443,
},
["Trigger Backup Stage Test"] = {
363444,
},
["Poc Test"] = {
363445,
},
["Zeitteleport zum Krieg der Sandstürme"] = {
363446,
},
["Mit Wespen bedeckt"] = {
363450,
363452,
363454,
363459,
363461,
363473,
},
["Protolebensschmiede"] = {
363451,
},
["Zeitteleport zu den Trollkriegen"] = {
363453,
},
["Zeitteleport zur Pandarenrevolution"] = {
363455,
},
["Sprungverhinderung"] = {
363456,
},
["Teleport: Mauerboss"] = {
363457,
},
["Zeitteleport zum Schwarzen Imperium"] = {
363458,
413931,
},
["Teleport: Dausegne"] = {
363460,
},
["[DNT] Progenitor Energy Sensor"] = {
363462,
},
["Teleport: Todesrat"] = {
363463,
},
["Teleport: Lihuvim"] = {
363464,
},
["Teleport: Skolex"] = {
363465,
},
["Kleiner Kern"] = {
363467,
363468,
},
["Lebendiger Schatten"] = {
363469,
363574,
363578,
368101,
373381,
373383,
373384,
1221230,
},
["Missile Delayed AoE Test"] = {
363470,
363472,
},
["Beherrschter Kern"] = {
363476,
363551,
363553,
365632,
},
["Teleport: Konstrukteur Xy'mox"] = {
363477,
},
["Resonator des Gladiators"] = {
363481,
363489,
363491,
370037,
},
["Zügel greifen"] = {
363482,
363487,
363488,
363511,
366652,
368703,
368704,
},
["Elite des Kartells"] = {
363485,
},
["Teleport: Halondrus"] = {
363493,
},
["Bis zum Morgengrauen"] = {
363494,
},
["Ephemere Inkarnation"] = {
363495,
},
["Winkel des Architekten"] = {
363496,
363789,
363793,
},
["Umbralinfusion"] = {
363497,
},
["Sichel des Löwen"] = {
363498,
363830,
},
["Teleport: Anduin"] = {
363499,
},
["Feuriger Rausch"] = {
363500,
363508,
364476,
365199,
383634,
383637,
424343,
},
["Teleport: Zovaal"] = {
363501,
},
["Teleport: Schreckenslords"] = {
363504,
},
["Teleport: Rygelon"] = {
363505,
},
["Anordnung des Internus Locus"] = {
363509,
},
["Meisterschaft: Lebensbinder"] = {
363510,
},
["Instabile Materie"] = {
363517,
363518,
365278,
366160,
366607,
368492,
},
["Ewige Aegis des Gladiators"] = {
363522,
},
["Verfluchte Schöpfung"] = {
363525,
},
["Hassschmettern"] = {
363526,
363536,
},
["Alle Pylonen auf beherrscht stellen"] = {
363528,
},
["[DNT] Spike Ball Area Trigger"] = {
363529,
},
["Geplättet"] = {
363530,
441011,
},
["Verschlingende Verwünschung des Gladiators"] = {
363532,
363581,
367746,
},
["Protoformstrahlen"] = {
363537,
363538,
},
["Schmerzwelle"] = {
363539,
},
["Ermächtigtes Bollwerk"] = {
363540,
363541,
411378,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian"] = {
363546,
369273,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian 2"] = {
363547,
369272,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian 3"] = {
363548,
369271,
},
["[DND] Ability 2 Aura"] = {
363549,
},
["Konsole 1 aktiviert"] = {
363550,
},
["Konsole 2 aktiviert"] = {
363552,
},
["Konsole 3 aktiviert"] = {
363554,
},
["Konsole 4 aktiviert"] = {
363555,
},
["Konsolen ausschalten"] = {
363556,
},
["Der Brüllende Löwe"] = {
363557,
363572,
},
["[DNT] Pretend Dead (Emerge Anim)"] = {
363559,
},
["Erntezeit"] = {
363560,
363885,
363887,
364173,
364392,
367954,
},
["Abwehren"] = {
363567,
1239027,
},
["Troll"] = {
363568,
},
["[DND] Guardian Driver Enter"] = {
363570,
369491,
},
["[DNT] Blocked Chest Visual"] = {
363571,
367553,
},
["Dechiffrierer des Kartells Xy"] = {
363573,
363596,
365428,
},
["Jailer Moves Out Troops (DNT)"] = {
363577,
},
["[DND] Ability 3 Aura"] = {
363579,
},
["Disharmonische Rückkopplung"] = {
363580,
},
["Wir gehen"] = {
363583,
363585,
},
["Progenitorteleporter"] = {
363584,
},
["Notbarriere"] = {
363586,
},
["[DNT] Broker X - Maintain Area Trigger for Enter Cave/Area One Liner"] = {
363588,
},
["Endloser Runenwalzer"] = {
363590,
364197,
364399,
366008,
},
["Erbitterter Zweikampf"] = {
363591,
364667,
364668,
},
["Tornadoauslöser"] = {
363592,
364234,
364235,
364238,
364555,
364556,
},
["Instabile Antimaterie"] = {
363593,
363597,
363598,
365279,
},
["Konsole aktiviert"] = {
363605,
},
["Open Window: Explorer- Zip Line [DNT]"] = {
363606,
},
["Herrschaftsblitz"] = {
363607,
},
["Kosmisches Partikel"] = {
363612,
364337,
364338,
364564,
364566,
364586,
364599,
369695,
},
["Lichtgeschmiedeten Ruinprescher beschwören"] = {
363613,
},
["[DNT] Initialize Customization"] = {
363614,
},
["Construction Done [DNT]"] = {
363615,
},
["[DNT] Random Glyph A"] = {
363616,
},
["Kern erschaffen - Klein"] = {
363618,
363623,
365233,
},
["Seilrutschenstrahl"] = {
363619,
},
["[DNT] Ping Vfx Bunny"] = {
363620,
},
["[DNT] Cancel Random Glyph Aura"] = {
363621,
},
["[DNT] Random Glyph B"] = {
363624,
},
["[DNT] Random Glyph C"] = {
363625,
},
["[DNT] Random Glyph D"] = {
363626,
},
["[DNT] Random Glyph E"] = {
363627,
},
["[DNT] Random Glyph F"] = {
363628,
},
["Gestalt annehmen"] = {
363635,
363636,
363637,
363993,
366936,
},
["Uralter Translokator"] = {
363638,
},
["Zerbrechender Rissschlag"] = {
363639,
363643,
363651,
363692,
363694,
363695,
},
["Großer Kern"] = {
363640,
363649,
},
["Verriegelungsaura von 'Rissschlag'"] = {
363641,
},
["Konfiguration aktualisieren"] = {
363642,
},
["Kern erschaffen - Groß"] = {
363645,
363647,
},
["Jailer's Attack on Zerith Mortis (DNT)"] = {
363654,
},
["Chiffrenabstimmung"] = {
363655,
},
["Gedanken quälen"] = {
363656,
366971,
},
["Kern erschaffen - Instabil"] = {
363657,
363659,
367200,
},
["[DNT] Automa Nudged"] = {
363661,
},
["Mordrausch"] = {
363665,
363760,
364492,
1222698,
},
["Fokussierte Täuschung"] = {
363666,
364491,
},
["Wahnsinniger Bombardier"] = {
363667,
363805,
364490,
},
["Interact (Summon Zip Line Bunny) [DNT]"] = {
363670,
},
["Feuerherz"] = {
363671,
364472,
364523,
460942,
},
["Die Seele heilen"] = {
363672,
364470,
366779,
366780,
369064,
},
["Die Dämmerung wird kommen"] = {
363674,
364306,
364468,
364851,
},
["Glorreiche Vorsehung"] = {
363675,
364304,
364305,
},
["Dekonstruktionsenergie"] = {
363676,
363795,
},
["Dekonstruktionsschlag"] = {
363681,
},
["Arkane Klarheit"] = {
363682,
363683,
363685,
364539,
},
["Schleimschlag"] = {
363686,
363764,
413923,
413934,
464285,
464336,
},
["Trägt Schatz"] = {
363697,
387070,
387082,
},
["Drop Treasure [DNT]"] = {
363700,
},
["Geduldiger Bufonid"] = {
363701,
365061,
},
["Hüpferprototyp"] = {
363703,
365062,
},
["Fallen gelassener Schatz"] = {
363705,
},
["Rostroter Bufonid"] = {
363706,
365063,
},
["Gequälte Schöpfung"] = {
363707,
363711,
363712,
363714,
},
["Teuflische Kräftigung"] = {
363713,
},
["Plötzlicher Sturm"] = {
363716,
},
["Überladung der Katalysatorstationen"] = {
363717,
},
["Kill Credit: Turn In Chest"] = {
363721,
},
["Turn-In Treasure Chest [DNT]"] = {
363722,
},
["Qualschleife"] = {
363725,
363726,
},
["Göttliches Gespräch"] = {
363727,
},
["Verbundene Essenz"] = {
363728,
365337,
365339,
},
["Schneckenhausschmettern"] = {
363729,
},
["Tee des großen Auftriebs"] = {
363733,
},
["Urzeitliches Potenzial"] = {
363734,
363911,
368686,
},
["Rasende Zerstörung"] = {
363738,
364554,
},
["Kosmische Inbrunst"] = {
363739,
363741,
},
["Modify PE Timer [DNT]"] = {
363742,
},
["Beschworener Sturmling"] = {
363750,
373546,
},
["Modify PE Progress [DNT]"] = {
363751,
},
["Channel: Lightning Storm [DNT]"] = {
363756,
386112,
419615,
},
["Channel: Water Orb [DNT]"] = {
363761,
},
["[DNT] Teleport Corpses"] = {
363762,
363763,
365863,
},
["Unterströmungen"] = {
363768,
363769,
363770,
},
["Wilde Böen"] = {
363775,
363778,
},
["[DNT] Ongoing Boss"] = {
363776,
},
["[DNT] Ping Wave Controller Boss"] = {
363777,
},
["Schneidender Strahl"] = {
363780,
},
["Primalist Amplifier - Storm"] = {
363781,
},
["Ermächtigen des Sturms"] = {
363783,
},
["[DND] Cypher Console Decal - Verbal 2"] = {
363784,
},
["Versklaven des Sturms"] = {
363785,
},
["Sturmgeschoss"] = {
363787,
},
["Interaktion mit Pocopoc"] = {
363790,
},
["Area Trigger: Tornado [DNT]"] = {
363791,
},
["Befehl: Zerstörung"] = {
363797,
},
["[DNT] Elder Ara Missile"] = {
363798,
363807,
},
["Beherrschter Ruhestein"] = {
363799,
},
["[DNT] Reforging RP"] = {
363801,
},
["Ephemere Blüte"] = {
363813,
},
["Swimming"] = {
363815,
},
["Pralle Wurzel"] = {
363816,
365553,
372552,
},
["Höllische Hitze"] = {
363817,
},
["[DNT] Override Trigger"] = {
363820,
},
["Strahl der prallen Wurzel"] = {
363822,
},
["Portalstein öffnen"] = {
363824,
363825,
367326,
},
["[DNT] Kill Credit: Open Ancient Waystone"] = {
363826,
},
["[DNT] Ping Rare"] = {
363828,
},
["Blutende Seele"] = {
363831,
},
["Gereifter Arbeiter"] = {
363836,
363838,
},
["Gräber verschwinden lassen"] = {
363841,
},
["Artefakt tragen"] = {
363845,
411075,
411077,
},
["Player Tester [DNT]"] = {
363846,
363847,
},
["Despawn Demons [DNT]"] = {
363848,
},
["Demon Tester [DNT]"] = {
363849,
363850,
},
["Invasion!"] = {
363851,
363852,
363853,
363854,
363855,
363856,
},
["Firim Stand [DNT]"] = {
363857,
},
["Visual: Shaper Interacting with Orb [DNT]"] = {
363860,
},
["Ephemere Wolke"] = {
363861,
},
["Cancel - Carry Orb (DNT)"] = {
363864,
},
["Anordnung des Primus Locus"] = {
363867,
},
["Extrahiert"] = {
363868,
},
["Ausgräber beschwören"] = {
363874,
363875,
},
["Skripteffekt"] = {
363876,
},
["Automagräber"] = {
363877,
363878,
},
["Offensiven analysieren"] = {
363888,
},
["Analysiert"] = {
363891,
},
["Archetyp der Entdeckung"] = {
363894,
},
["Bolvar beschwören"] = {
363901,
363902,
363903,
363904,
},
["Gemischtes Einzel"] = {
363905,
363908,
369691,
392133,
392794,
392795,
392796,
},
["[DND] Cypher Console Decal - Interface 2"] = {
363909,
},
["Druckaufbau"] = {
363913,
363917,
364553,
366769,
},
["Firimtransportmittel rufen"] = {
363914,
},
["Obsidianschuppen"] = {
363916,
},
["[DND] Cypher Console Decal - Glyphic 2"] = {
363921,
},
["Urzeitliche Macht"] = {
363924,
368685,
1272937,
1272950,
},
["[DND] Upgrades - Talent - Cooldown reduction"] = {
363929,
369456,
},
["Nachhallende Detonation"] = {
363938,
},
["Vergangenes Ich"] = {
363940,
371803,
371869,
419430,
470785,
471109,
},
["[PH] Pocopoc Zone Ability Skill"] = {
363942,
},
["Manifestation des Zwielichts"] = {
363943,
},
["[DNT] Orb of Transference"] = {
363946,
},
["Unsterbliche Technik"] = {
363949,
364557,
364676,
},
["Avatar der Zerstörung"] = {
363950,
387159,
456975,
1245089,
},
["Boshafte Wichtelwirkung"] = {
363951,
364198,
},
["Verhängnisvolles Crescendo"] = {
363953,
364320,
364322,
},
["Sphärensprung 2"] = {
363956,
},
["Sphärensprung 3"] = {
363957,
},
["Reliktmeister nähern"] = {
363958,
},
["Relikt nähern 2"] = {
363959,
},
["Relikt nähern 3"] = {
363960,
},
["Kristallaegis"] = {
363962,
},
["Kristalliner Schutz"] = {
363963,
},
["Terraforming"] = {
363967,
363974,
363980,
364048,
364051,
},
["Falltür öffnen"] = {
363969,
374055,
374056,
},
["Terraformingblitz"] = {
363975,
363979,
364050,
},
["Falltür schließen"] = {
363978,
},
["SmokeTest - DO NOT TOUCH - Area Trigger Mastery Aura"] = {
363987,
},
["Cosmic Aura [DNT]"] = {
363988,
},
["Ebyssian beschwören"] = {
363990,
363991,
364223,
364224,
377919,
377943,
},
["Stellagosa abbrechen"] = {
363992,
},
["Gesegnete Seele"] = {
363995,
},
["Schrecklicher Impuls"] = {
363999,
364009,
},
["Wutausbruch"] = {
364002,
364010,
364639,
364641,
365646,
422964,
422970,
},
["'Lochlicht' abbrechen"] = {
364003,
},
["Rot sehen"] = {
364006,
386486,
1242502,
1266492,
1315375,
},
["Hyperlichtverstärkungen"] = {
364008,
364016,
364017,
364018,
364019,
364021,
364046,
364047,
364049,
364052,
364976,
369626,
},
["[DND] Upgrades - Talent - Cooldown reduction 2"] = {
364011,
369457,
},
["[DND] Upgrades - Talent - Cooldown reduction 3"] = {
364012,
369458,
},
["Gießereiverschiebung"] = {
364013,
},
["Channel: Earth Spikes [DNT]"] = {
364022,
375412,
419617,
},
["Channel: Lava Ball [DNT]"] = {
364026,
},
["Verwundete Seele"] = {
364029,
},
["Channel: Fire Pillar [DNT]"] = {
364032,
376295,
},
["Hyperlichtaufstieg"] = {
364039,
364040,
367509,
},
["Aliothe"] = {
364042,
},
["[DNT] Stay Awhile RP"] = {
364053,
381277,
385931,
},
["Ephemere Rückstände"] = {
364059,
},
["[DNT] First Conversation"] = {
364065,
},
["[DNT] Third Conversation"] = {
364066,
},
["[DNT] Second Conversation"] = {
364070,
},
["Degenerieren"] = {
364073,
364092,
369668,
},
["Stasisrückkopplung"] = {
364074,
374633,
},
["Kosmetisch - Status Tot (Animationsset)"] = {
364075,
},
["Channel Temporal Orb [DNT]"] = {
364076,
364077,
370362,
},
["Glutdresch beschwören"] = {
364078,
364079,
},
["[DNT] On Approach Conversation"] = {
364080,
},
["Fordragons anpingen"] = {
364083,
},
["Mächtiges Distelteekonzentrat"] = {
364085,
},
["Vorteil entziehen"] = {
364086,
364355,
},
["Kosmischer Knall"] = {
364087,
364467,
},
["Geist des trügerischen Ziels"] = {
364088,
},
["Dravens Stampfen"] = {
364091,
368211,
},
["Degenerationsstrahl"] = {
364096,
},
["Fußlappen des Ausweichens"] = {
364097,
},
["Channel: Carry Supplies (Sack01/02 + Crate01/02) [DNT]"] = {
364100,
},
["Channel: Carry Sack (Sack01/02) [DNT]"] = {
364102,
},
["Channel: Carry Crate (Crate01/02) [DNT]"] = {
364103,
364352,
366378,
},
["[DNT] Geyser Trigger"] = {
364104,
},
["Drucken"] = {
364109,
364110,
},
["Sphäre zerschmettern"] = {
364111,
364114,
},
["Druckerauslöser"] = {
364112,
364113,
},
["Channel: Water [DNT]"] = {
364115,
},
["Channel: Storm [DNT]"] = {
364116,
},
["Channel: Lava [DNT]"] = {
364117,
},
["Channel: Fire [DNT]"] = {
364118,
1298177,
},
["Channel: Earth [DNT]"] = {
364119,
407938,
},
["Lords des Schreckens"] = {
364120,
364123,
},
["Channel: Earth to Target [DNT]"] = {
364121,
},
["Channel: Fire to Target [DNT]"] = {
364122,
421149,
},
["Channel: Lava to Target [DNT]"] = {
364124,
372714,
376855,
392906,
392967,
436627,
452570,
},
["Channel: Storm to Target [DNT]"] = {
364126,
},
["Channel: Water to Target [DNT]"] = {
364127,
371654,
},
["Channel: Water from Target [DNT]"] = {
364128,
},
["Channel: Storm from Target [DNT]"] = {
364129,
},
["Channel: Lava from Target [DNT]"] = {
364130,
},
["Channel: Fire from Target [DNT]"] = {
364131,
},
["Channel: Earth from Target [DNT]"] = {
364132,
},
["Channel: Eat From Bowl [DNT]"] = {
364135,
},
["[DNT] Geyser Bunny Spawn"] = {
364136,
},
["Cosmetic - Eat/Drink (Trigger Emote) (ANIM KIT)"] = {
364137,
},
["Channel: Eat From Bowl (SitGround) [DNT]"] = {
364139,
},
["Channel: Eat From Bowl (SitChairHigh) [DNT]"] = {
364140,
},
["Genesispartikel finden"] = {
364141,
364143,
},
["Channel: Drink Bottle [DNT]"] = {
364145,
},
["Channel: Drink Bottle (SitGround) [DNT]"] = {
364146,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 2"] = {
364148,
},
["Channel: Drink Bottle (SitChairHigh) [DNT]"] = {
364149,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 3"] = {
364150,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 4"] = {
364151,
},
["Channel: Show-Off (Fire) [DNT]"] = {
364153,
1237854,
},
["Partikel katalysieren"] = {
364154,
364191,
},
["Todesruhe"] = {
364157,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 1"] = {
364158,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 1"] = {
364160,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 1"] = {
364166,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 2"] = {
364168,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 3"] = {
364169,
},
["Instabiles Genesispartikel"] = {
364170,
},
["Verzauberte ätzende Verbrennung"] = {
364171,
},
["Channel: Show-Off (Lava) [DNT]"] = {
364172,
},
["Ambystidenflitzer beschwören"] = {
364174,
},
["Wilden Skarabiden beschwören"] = {
364176,
},
["Channel: Show-Off (Earth) [DNT]"] = {
364177,
},
["Aggressiven Puttriden beschwören"] = {
364178,
},
["Channel: Show-Off (Storm) [DNT]"] = {
364179,
376174,
},
["Multihuhn beschwören"] = {
364181,
},
["Stabilisierten Geomentar beschwören"] = {
364182,
},
["Schreckensmeduse beschwören"] = {
364184,
},
["[DNT] Kill Credit: Orb Picked Up"] = {
364186,
},
["Channel: Show-Off (Water) [DNT]"] = {
364188,
},
["[DNT] Door FX"] = {
364192,
369738,
369742,
369743,
411652,
},
["Protoprickler beschwören"] = {
364193,
},
["Klein Ko"] = {
364195,
375910,
384679,
},
["Film abspielen"] = {
364196,
381709,
408936,
408987,
408988,
408989,
408991,
408993,
408994,
449530,
449531,
453777,
453779,
464991,
465250,
466106,
1214016,
1214017,
1214019,
1217772,
1217774,
1217778,
1225198,
1231650,
1240685,
1253711,
1253712,
1279524,
1279738,
1279761,
1282014,
1282414,
1282866,
1301058,
1301490,
1310042,
1310043,
1310044,
1314052,
1322552,
1322555,
1322572,
1322638,
},
["Channel: Read Scroll [DNT]"] = {
364199,
},
["Channel: Read Scroll (SitGround) [DNT]"] = {
364200,
1277280,
},
["Channel: Read Scroll (SitChairHigh) [DNT]"] = {
364201,
},
["Ping Self and Summons 1 [DNT]"] = {
364202,
},
["Channel: Scroll Ritual (Water) [DNT]"] = {
364203,
},
["Hereinbrechende Wurzeln"] = {
364210,
364215,
},
["[DNT] Teleport Inside Storeroom (Quest)"] = {
364211,
},
["Channel: Scroll Ritual (Earth) [DNT]"] = {
364218,
},
["Dekonstruktionsstoß"] = {
364219,
},
["Channel: Scroll Ritual (Fire) [DNT]"] = {
364220,
419618,
},
["Channel: Scroll Ritual (Lava) [DNT]"] = {
364221,
},
["Channel: Scroll Ritual (Storm) [DNT]"] = {
364222,
},
["Ebyssian abbrechen"] = {
364225,
},
["Stärke der Herde"] = {
364230,
364232,
364233,
},
["Ewiges Grab"] = {
364243,
364244,
364245,
364246,
},
["Dunkler Eifer"] = {
364247,
364248,
1231804,
},
["Hoppelnden Leporiden beschwören"] = {
364251,
},
["Mikroliciden beschwören"] = {
364252,
},
["Archetyp der Wachsamkeit beschwören"] = {
364254,
},
["Schnecki beschwören"] = {
364255,
},
["Plageviperiden beschwören"] = {
364256,
},
["[DNT] Hold Basket"] = {
364258,
370796,
},
["Archetyp der Erneuerung beschwören"] = {
364259,
},
["On the Fly OnAbandon"] = {
364264,
377607,
},
["Urzeitliche Heilung"] = {
364266,
364277,
},
["Stellarer Verfall"] = {
364267,
364381,
364382,
368524,
368525,
},
["Wachsende Welle"] = {
364269,
364272,
364280,
364281,
364284,
364285,
},
["[DNT] Teleport Inside Storeroom"] = {
364274,
},
["[DNT] Transference"] = {
364275,
364279,
},
["Fleischfressende Wucherung"] = {
364276,
},
["[DNT] Teleport Outside Storeroom"] = {
364278,
},
["[DNT] Oracle Dodecahedron VFX"] = {
364287,
},
["Neugeschmiedete Natur"] = {
364290,
364291,
364313,
364314,
364315,
364326,
364327,
},
["[DNT] Teleport Tahli"] = {
364293,
364294,
},
["[DNT] Inside Cradle"] = {
364295,
},
["[DNT] Inside Hallway"] = {
364296,
},
["Ephemere Barriere"] = {
364312,
365036,
366151,
368809,
},
["Überwältigende Essenz"] = {
364318,
},
["Kosmischer Abstrom"] = {
364321,
364323,
},
["Channel: Carry Barrel (Barrel01) [DNT]"] = {
364324,
},
["Erweiterte Rekombobulierung"] = {
364328,
},
["Segen der Bronzenen"] = {
364342,
381732,
381741,
381746,
381748,
381749,
381750,
381751,
381752,
381753,
381754,
381756,
381757,
381758,
432652,
432655,
432658,
432674,
442744,
},
["[DNT] Hold Torch"] = {
364346,
},
["Bevorstehender Ruin"] = {
364348,
387158,
},
["Ritual des Ruins"] = {
364349,
364433,
387156,
387157,
},
["Sichere Blase"] = {
364351,
},
["Segen von Graal"] = {
364353,
},
["Lihuvim"] = {
364357,
367147,
367148,
369554,
370106,
},
["[DNT] Devourer Boss Transform"] = {
364360,
},
["Entwurf des Architekten"] = {
364362,
},
["[DNT] Domination Decay"] = {
364364,
364366,
364367,
},
["Erneuernde Blüte"] = {
364365,
364686,
},
["Sprießender Auswuchs"] = {
364368,
},
["[DNT] Stabbed With Maw Weapons"] = {
364369,
},
["Kanonenbootbeschuss"] = {
364373,
},
["Hyperlichtbeschuss"] = {
364376,
},
["Glimmercane Outside Untamed Verdure [DNT]"] = {
364377,
},
["Glimmerstöckchen beschwören"] = {
364378,
},
["Beschwörung aufrechterhalten: Glimmerstöckchen"] = {
364379,
},
["Gravitationszusammenbruch"] = {
364386,
364419,
364420,
},
["Channel: Carry Egg (Random color) [DNT]"] = {
364398,
},
["Channel: Carry Dragon Crystal Focus [DNT]"] = {
364400,
},
["Channel: Carry Egg (Black 01) [DNT]"] = {
364402,
},
["Channel: Carry Egg (Blue 01) [DNT]"] = {
364403,
},
["[DNT] Start Puzzle"] = {
364404,
364410,
364412,
},
["Channel: Carry Egg (Bronze 01) [DNT]"] = {
364405,
},
["Channel: Carry Egg (Green 01) [DNT]"] = {
364406,
},
["Channel: Carry Egg (Red 01) [DNT]"] = {
364407,
},
["Odem des Kosmos"] = {
364415,
},
["Grandioser Born"] = {
364417,
},
["Primordiumfäuste"] = {
364418,
},
["Aufreißender Schlag"] = {
364421,
},
["Himmlische Säule"] = {
364423,
365478,
},
["Verfinsterter Geist"] = {
364424,
373226,
},
["Mal des Kartells"] = {
364426,
366183,
},
["Wissen"] = {
364427,
469926,
1264999,
1265003,
1265614,
1265615,
1265616,
1265617,
1265618,
1265619,
1265620,
1265621,
1265713,
1265714,
1265715,
},
["Von der Dämmerung"] = {
364428,
},
["Hyperlichtleuchten"] = {
364429,
366189,
},
["Ping Self and Summons 2 [DNT]"] = {
364430,
},
["Ping Self and Summons 3 [DNT]"] = {
364431,
},
["Antimateriekernschmelze"] = {
364432,
},
["Ping Self and Summons 4 [DNT]"] = {
364434,
},
["Ping Self and Summons 5 [DNT]"] = {
364435,
},
["Aus dem Portal gerissen"] = {
364436,
},
["Absichtliche Bösartigkeit"] = {
364437,
387056,
},
["Set Floor Layout P2"] = {
364441,
},
["Hyperlichtschlag"] = {
364442,
1231674,
},
["Umschlingende Dunkelheit"] = {
364448,
364449,
1280076,
},
["Selbstentwaffnung (2 Sek.)"] = {
364450,
},
["Gnomelia Gierhart"] = {
364451,
},
["Zovaals vielseitige Verpflegung"] = {
364474,
364479,
364484,
},
["Teleport: Kosmisches Zentrum"] = {
364475,
365982,
},
["Pocopocresonanz"] = {
364477,
365159,
},
["Schatzfinder"] = {
364478,
},
["Zerethblick"] = {
364480,
},
["Gepeinigter Chor"] = {
364482,
364483,
},
["[DNT] Summon Mi"] = {
364486,
},
["Ausgleich"] = {
364489,
},
["Hoffnung entziehen"] = {
364494,
364495,
364496,
},
["[DNT] Third Quest Started"] = {
364498,
},
["[DNT] Second Quest Started"] = {
364499,
},
["[DNT] Cancel Third Quest Aura"] = {
364500,
},
["[DNT] Cancel Second Quest Aura"] = {
364501,
},
["[DNT] First Quest Started"] = {
364505,
},
["[DNT] Cancel First Quest Aura"] = {
364506,
},
["Fenster öffnen: Handwerksbereich von Vikthrus"] = {
364510,
},
["Blutgelage"] = {
364511,
364520,
364522,
364530,
364923,
},
["Emote erschaffen"] = {
364513,
},
["Auf Transportmittel aufsteigen"] = {
364515,
},
["Zovaals vielseitige Verpflegung x2"] = {
364516,
},
["Zovaals vielseitige Verpflegung x3"] = {
364517,
},
["Zovaals vielseitige Verpflegung x4"] = {
364518,
},
["Jiro-Strahl"] = {
364519,
},
["Kill Credit: Find a Schematic"] = {
364521,
},
["Bauplanreintegration: Ambystidenflitzer"] = {
364524,
},
["Zerrütten"] = {
364525,
364582,
364583,
1252047,
1252054,
1252130,
},
["[DNT] Despawn Will Farming"] = {
364526,
},
["Ambystidenflitzer"] = {
364527,
},
["Suppe essen"] = {
364529,
382945,
388735,
412688,
412715,
424589,
1277452,
},
["[DNT] Memory Chamber"] = {
364532,
368991,
},
["[DNT] AICast: Despawn Personal Phase"] = {
364533,
},
["Choice: Set Enchanting State (DNT)"] = {
364534,
},
["[DNT] Submerged"] = {
364536,
368267,
374065,
464951,
1230360,
1251658,
1265926,
},
["[DNT] Broker Vanish"] = {
364537,
},
["Einsicht des Scharfschützen"] = {
364538,
},
["Einsicht des Scharfschützen x2"] = {
364542,
},
["Einsicht des Scharfschützen x3"] = {
364543,
},
["Einsicht des Scharfschützen x4"] = {
364545,
},
["Archetyp der Metamorphose"] = {
364549,
},
["[DNT] Summon Wind Eagle"] = {
364550,
},
["Archetyp des Überlebens"] = {
364551,
},
["Failed (DNT)"] = {
364552,
},
["[DNT] Cancel Memory Chamber"] = {
364560,
},
["Mittelgroßer Kern"] = {
364561,
364619,
},
["Kern erschaffen - Mittel"] = {
364562,
364565,
365254,
},
["Archetyp der Bewegung"] = {
364568,
},
["Archetyp der Befriedigung"] = {
364570,
},
["Archetyp der Animation"] = {
364571,
},
["Archetyp des Fokus"] = {
364572,
},
["Archetyp der Erneuerung"] = {
364573,
},
["Stasisfallensperre"] = {
364574,
364575,
},
["Archetyp der Multiplizität"] = {
364576,
364677,
},
["Archetyp der Wachsamkeit"] = {
364578,
},
["Archetyp der Gerissenheit"] = {
364580,
},
["Archetyp des Räubertums"] = {
364581,
},
["Archetyp des Gleichmuts"] = {
364584,
},
["Archetyp der Arglist"] = {
364585,
},
["Channel: Lava (ChannelCastOmni) [DNT]"] = {
364588,
376861,
},
["Beschwören: Seelenverbindung"] = {
364589,
},
["Reverse Cast Ride Seat 1 (SUMMON RIDE ME)"] = {
364590,
},
["[DNT] Set Keystone Map: Tazavesh: Streets"] = {
364594,
},
["[DNT] Set Keystone Map: Tazavesh: Gambit"] = {
364595,
},
["[DNT] Light Infused"] = {
364596,
},
["[DNT] On Accept"] = {
364602,
1270442,
},
["Vereinter Angriff"] = {
364603,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 1"] = {
364605,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 2"] = {
364606,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 3"] = {
364607,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 1"] = {
364609,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 2"] = {
364610,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 3"] = {
364611,
},
["Von Transportmittel absteigen"] = {
364612,
},
["Echo der Zerstörung"] = {
364614,
364615,
},
["Echos der Zerstörung"] = {
364617,
},
["Szene auslösen"] = {
364618,
364969,
},
["[DND] Upgrades - Talent - Interface 1 - Core as Vehicle Mount - Rank 1"] = {
364620,
},
["[DND] Upgrades - Talent - Interface 1 - Core as Vehicle Mount - Rank 2"] = {
364621,
},
["Finales Verschlingen"] = {
364622,
364627,
},
["Matrix zerreißen"] = {
364623,
},
["Arkanerfülltes Schmuckstück"] = {
364624,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 1"] = {
364625,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 2"] = {
364626,
},
["Herde alarmieren"] = {
364628,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 3"] = {
364629,
},
["Infernal Core"] = {
364630,
364638,
},
["[DNT] Primus Cast"] = {
364631,
},
["Verzauberter Stab"] = {
364632,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 1"] = {
364633,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 2"] = {
364634,
},
["Flugpunkte offenbaren"] = {
364635,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 3"] = {
364636,
},
["Einigkeit"] = {
364642,
364738,
364743,
364758,
364814,
364824,
364852,
364857,
364911,
364922,
364929,
364939,
387431,
},
["Wachsender Hass"] = {
364646,
364647,
364648,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq - Rank 1"] = {
364651,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq - Rank 2"] = {
364653,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq  - Rank 3"] = {
364654,
},
["[DNT] Librarian Quest Started"] = {
364655,
},
["[DNT] Completed Librarian Quest"] = {
364656,
},
["Portal zur Zuflucht"] = {
364657,
},
["Teach Taxi Node - Resonant Peaks (DNT)"] = {
364659,
},
["Flugpunkt für Wiege der Genesis Beta aktivieren"] = {
364660,
},
["Derwischian"] = {
364661,
364662,
},
["Verlängerte Infusion"] = {
364663,
},
["Wilder Skarabid"] = {
364665,
},
["Unterirdische Eruptionen"] = {
364666,
364919,
364921,
364932,
365201,
},
["Channel: Lava Pool [DNT]"] = {
364671,
376070,
},
["Lavakugel"] = {
364672,
412221,
424895,
424901,
427365,
427366,
427367,
427368,
427369,
427370,
},
["Channel: Earth (CustomSpell03) [DNT]"] = {
364673,
},
["Channel: Earth (ChannelCastOmni) [DNT]"] = {
364674,
},
["Nahender Tod"] = {
364675,
},
["Multihuhn"] = {
364679,
},
["Channel: Earth Orb (Can Move) [DNT]"] = {
364680,
},
["Channel: Earth Pool [DNT]"] = {
364682,
},
["Aggressiver Puttrid"] = {
364687,
},
["Stabilisierter Geomentar"] = {
364688,
},
["Omnipotenzialkern"] = {
364689,
},
["Resonantes Echo"] = {
364690,
466505,
},
["Protoprickler"] = {
364691,
},
["Flinker Schattenfall"] = {
364692,
},
["Erdkugel"] = {
364694,
374084,
},
["Schreckensmeduse"] = {
364695,
},
["Pflanzliches Heilmittel werfen"] = {
364696,
},
["Mikrolicid"] = {
364697,
},
["Schnecki"] = {
364698,
},
["Plageviperid"] = {
364699,
},
["Wühlender Vombata"] = {
364700,
},
["Hoppelnder Leporid"] = {
364703,
},
["[DNT] Holding Orb"] = {
364708,
},
["Bauplanreintegration: Wilder Skarabid"] = {
364732,
},
["Pflanzlich induzierte Raserei"] = {
364737,
},
["Bauplanreintegration: Multihuhn"] = {
364744,
},
["Bauplanreintegration: Aggressiver Puttrid"] = {
364745,
},
["Bauplanreintegration: Stabilisierter Geomentar"] = {
364746,
},
["Bauplanreintegration: Omnipotenzialkern"] = {
364747,
},
["Bauplanreintegration: Resonantes Echo"] = {
364749,
},
["Bauplanreintegration: Protoprickler"] = {
364753,
},
["Bauplanreintegration: Schreckensmeduse"] = {
364756,
},
["Bauplanreintegration: Hoppelnder Leporid"] = {
364757,
},
["Bauplanreintegration: Mikrolicid"] = {
364759,
},
["Bauplanreintegration: Schnecki"] = {
364760,
},
["Azurathel"] = {
364761,
364762,
},
["Bauplanreintegration: Plageviperid"] = {
364763,
},
["Bauplanreintegration: Wühlender Vombata"] = {
364764,
},
["Wolfsjagd"] = {
364769,
364886,
},
["[DNT] Pick Up & Carry Orb In Front"] = {
364771,
},
["Progenitor Rune 1 Widget Icon Spell (ADC)"] = {
364772,
},
["Progenitor Rune 4 Widget Icon Spell (ADC)"] = {
364775,
},
["Progenitor Rune 8 Widget Icon Spell (ADC)"] = {
364776,
},
["Corpse Catcher Resonant Peaks [DNT]"] = {
364783,
},
["Abreise"] = {
364788,
386403,
},
["Cancel Aura Stacks - Progenitor Power - 30 (DNT)"] = {
364789,
},
["Force Learn Taxi Nodes from Area  [DNT]"] = {
364790,
},
["Treasure 1 Locus Gained - Player [DNT]"] = {
364793,
},
["Treasure 2  Locus Gained - Player [DNT]"] = {
364794,
},
["Treasure 3  Locus Gained - Player [DNT]"] = {
364795,
},
["Treasure 4  Locus Gained - Player [DNT]"] = {
364796,
},
["Treasure 5  Locus Gained - Player [DNT]"] = {
364797,
},
["Progenitor Rune 3 Widget Icon Spell (DNT)"] = {
364798,
},
["Progenitor Rune 2 Widget Icon Spell (DNT)"] = {
364799,
},
["Progenitor Rune 5 Widget Icon Spell (DNT)"] = {
364800,
},
["Progenitor Rune 6 Widget Icon Spell (DNT)"] = {
364801,
},
["Progenitor Rune 7 Widget Icon Spell (DNT)"] = {
364802,
},
["Progenitor Rune 9 Widget Icon Spell (DNT)"] = {
364803,
},
["Progenitor Rune 10 Widget Icon Spell (DNT)"] = {
364804,
},
["Progenitor Rune 11 Widget Icon Spell (DNT)"] = {
364805,
},
["Progenitor Rune 12 Widget Icon Spell (DNT)"] = {
364806,
},
["Überwältigender Ausstoß"] = {
364808,
},
["Essenzbarriere"] = {
364811,
},
["Kosmischer Schutz"] = {
364822,
458247,
458262,
},
["Schläge der Verbannung"] = {
364830,
},
["Interessiert"] = {
364831,
368051,
},
["Sündhafte Projektion"] = {
364839,
364840,
364865,
364866,
364867,
},
["Gebrochener Kern"] = {
364843,
364845,
},
["Abwerfen"] = {
364846,
368801,
368804,
368887,
369119,
},
["Sündhafte Projektionen"] = {
364850,
},
["Dismiss Real Core Bot (DNT)"] = {
364862,
},
["Anomalie aufdecken"] = {
364871,
},
["Westlicher Poco-Ping"] = {
364887,
},
["Channel: Lightning to Target PRECAST TEST [DNT]"] = {
364894,
},
["[DND] Cypher Currency - Aura Regen - MAIN"] = {
364896,
},
["[DNT] Skolex Beauty Stuff 2"] = {
364898,
},
["[DND] Cypher Currency - Cancel Aura Stacks"] = {
364901,
},
["Südwestlicher Poco-Ping"] = {
364903,
},
["Precast Beam"] = {
364907,
},
["Südlicher Poco-Ping"] = {
364909,
},
["Umbralmacht"] = {
364920,
365097,
},
["Windgepeitschte Schwingen"] = {
364941,
365041,
},
["Auf Erster Jiro reiten"] = {
364946,
364947,
},
["Greifhakenstrahl"] = {
364950,
364951,
364953,
364954,
},
["[DNT] AIcast Attuning"] = {
364958,
},
["Rückblende: Freier Wille 03"] = {
364964,
},
["[DNT] AIcast AiCast Attuning"] = {
364965,
},
["Geretteter Jiro"] = {
364968,
},
["Dekonstruktor"] = {
364971,
365491,
},
["[DNT] Boss Emote - Jiro Will Not Leave"] = {
364973,
},
["Sturmwall"] = {
364974,
388807,
388808,
393467,
},
["[DNT] Mine Visuals"] = {
364980,
},
["[DND] Pocopoc Energy"] = {
364981,
},
["Reverse Cast Ride Seat 2"] = {
364983,
},
["Beißende Wunden"] = {
364985,
},
["Ping zum Prüfen zusätzlicher Gegner"] = {
364989,
364990,
},
["Energieform"] = {
364991,
365004,
465379,
471555,
1214803,
1214817,
1214894,
1214895,
1214913,
1215306,
},
["Partikel abfeuern"] = {
364997,
364998,
},
["Kristallisiert"] = {
364999,
},
["Test <DNT>"] = {
365003,
},
["Psychischer Schrecken"] = {
365008,
369011,
},
["Kosmischer Funke"] = {
365011,
},
["Wort der Herrschaft: Schild"] = {
365013,
},
["Tückischer Stern"] = {
365017,
365021,
365024,
365030,
365112,
365992,
366674,
373057,
373060,
},
["Ephemere Supernova"] = {
365018,
},
["Lähmender Schleim"] = {
365020,
365225,
},
["Armee der Täuscher"] = {
365022,
365025,
365026,
},
["Chefkoch Pocopoc"] = {
365023,
366694,
},
["Wieder Pelagos"] = {
365027,
365028,
},
["Ad Astra"] = {
365031,
365032,
367776,
367777,
},
["Belebende Blüte"] = {
365037,
365038,
365306,
365308,
366846,
},
["Düstere Reflexionen"] = {
365039,
365120,
365121,
365451,
},
["Kommandierendes Stampfen"] = {
365044,
365053,
},
["[DNT] Start KalirConvo"] = {
365054,
},
["10.0 The Forbidden Reach - Raszageth the Storm-Eater Trigger 002 (Visual)"] = {
365059,
},
["Blendender Sturm"] = {
365060,
},
["Quests der Phase 8 von Kapitel 4 abschließen"] = {
365066,
},
["Weitreichende Katastrophe"] = {
365067,
365152,
365154,
365156,
},
["[DNT] Taelia Stand"] = {
365069,
},
["Rückblende: Freier Wille 02"] = {
365075,
},
["[DNT] Backup Award Kill Credit"] = {
365081,
365111,
},
["Bauplanreintegration: Blasser majestätischer Cervid"] = {
365082,
},
["Bauplanreintegration: Gemarterter Zerethhirsch"] = {
365084,
},
["Bauplanreintegration: Todesläufer"] = {
365085,
},
["Bauplanreintegration: Vespidenflatterer"] = {
365086,
},
["Bauplanreintegration: Bronzeflügelvespid"] = {
365087,
},
["Bauplanreintegration: Summ"] = {
365088,
},
["Bauplanreintegration: Geschmiedeter Tückenflügler"] = {
365089,
},
["Bauplanreintegration: Wüstenschwingenjäger"] = {
365090,
},
["Bauplanreintegration: Schlundadaptierter Raptora"] = {
365091,
},
["Bauplanreintegration: Raptorasturzflieger"] = {
365092,
},
["Bauplanreintegration: Genesiskrabbler"] = {
365093,
},
["Bauplanreintegration: Tarachnidenkriecher"] = {
365094,
},
["Bauplanreintegration: Unergründlicher Krabbler"] = {
365095,
},
["Bauplanreintegration: Goldplattenbufonid"] = {
365096,
},
["Bauplanreintegration: Geduldiger Bufonid"] = {
365098,
},
["Bauplanreintegration: Hüpferprototyp"] = {
365099,
},
["Bauplanreintegration: Rostroter Bufonid"] = {
365101,
},
["Bauplanreintegration: Neugieriger Kristallschnüffler"] = {
365102,
},
["Bauplanreintegration: Dunkler Vombata"] = {
365103,
},
["Bauplanreintegration: Geschmückter Vombata"] = {
365104,
},
["Bauplanreintegration: Serenade"] = {
365105,
},
["Bauplanreintegration: Bronzener Helicid"] = {
365106,
},
["Try To Say Something [DNT]"] = {
365107,
368929,
},
["Bauplanreintegration: Gescheiterter Flitzopodenprototyp"] = {
365108,
},
["Bauplanreintegration: Scharlachroter Helicid"] = {
365109,
},
["Ephemeres Partikel"] = {
365117,
368672,
368673,
368674,
368676,
368814,
368815,
369168,
},
["Ephemeres Wesen"] = {
365119,
},
["Dazzled Screen Effect (DNT)"] = {
365124,
},
["Dazzled Screen Effect Escalation (DNT)"] = {
365125,
},
["[DNT] Unequip Vambraces"] = {
365130,
},
["[DNT] Equip Long Vambraces"] = {
365131,
470806,
},
["[DNT] Equip Diamond Vambraces"] = {
365132,
},
["[DNT] Unequip Face Decoration"] = {
365133,
},
["[DNT] Equip Face Decoration"] = {
365134,
},
["[DNT] Unequip Core Shield"] = {
365135,
},
["[DNT] Equip Core Shield"] = {
365136,
},
["[DNT] Unequip Core Upgrade"] = {
365137,
},
["[DNT] Equip Core Upgrade"] = {
365138,
},
["Need: Resource 2 [DNT]"] = {
365139,
},
["Need: Resource 3 [DNT]"] = {
365140,
},
["Need: Resource 4 [DNT]"] = {
365141,
},
["Need: Resource 5 [DNT]"] = {
365142,
},
["Need: Resource 6 [DNT]"] = {
365143,
},
["Need: Resource 7 [DNT]"] = {
365145,
},
["Need: Resource 8 [DNT]"] = {
365146,
},
["Beherrschender Wille"] = {
365153,
},
["Verkrüppelnder Schleim"] = {
365155,
365165,
},
["Check: Construction Done [DNT]"] = {
365160,
},
["Construction Table Aura [DNT]"] = {
365163,
},
["Kosmisches Schmettern"] = {
365168,
365171,
365251,
},
["Besudelte Barriere"] = {
365173,
365293,
365295,
365633,
},
["Schützende Schläge"] = {
365175,
365176,
},
["[DNT] E'rnee Transform"] = {
365178,
365179,
},
["Neltharions Befehl"] = {
365186,
365498,
},
["Klinge der Sturmfresserin"] = {
365194,
365413,
375568,
391975,
},
["Quest Accept [DNT]"] = {
365195,
367962,
368981,
465760,
1225495,
1298493,
},
["Inversionsprisma"] = {
365200,
365202,
365266,
},
["Ping Self and Summons 6 [DNT]"] = {
365203,
},
["Ping Self and Summons 7 [DNT]"] = {
365204,
},
["Pfad des Anbeginns"] = {
365205,
},
["Energy 01 Scene (DNT)"] = {
365206,
},
["Energy 02 Scene (DNT)"] = {
365208,
},
["Admiral Pocopoc"] = {
365211,
366699,
},
["Cancel Aura by Label - Dazzled (DNT)"] = {
365213,
},
["Schwächender Kopfstoß"] = {
365215,
},
["Anduins Hoffnung"] = {
365218,
},
["Geteilte Pein"] = {
365223,
},
["Kettenbrecher"] = {
365224,
},
["Breaking the Oathmaker Conversation"] = {
365231,
},
["RTC: Freier Wille"] = {
365232,
},
["Ping Self and Summons 8 [DNT]"] = {
365234,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 2"] = {
365238,
},
["[DNT] Check for Players"] = {
365244,
464192,
1309573,
},
["Automa-Ping"] = {
365245,
},
["Kern"] = {
365247,
},
["[DNT] Backup Kill Credit"] = {
365248,
1291106,
},
["Kosmisches Erwachen"] = {
365249,
365250,
},
["Guard Visuals"] = {
365253,
},
["[DNT] Hold Carpet Roll"] = {
365256,
},
["Spähautoma erschaffen"] = {
365257,
366026,
368868,
},
["Spähautoma"] = {
365258,
},
["RTC: Free Will Credit"] = {
365259,
},
["Verbesserte Smaragdblüte"] = {
365262,
},
["Virulente Sporen"] = {
365267,
365340,
365372,
365554,
},
["Demütigende Schläge"] = {
365269,
365270,
365271,
365272,
366931,
},
["Wilde Arglist"] = {
365274,
},
["Corpse Catcher Resonant Peaks - Interiors [DNT]"] = {
365275,
},
["Inneres des Teleporters"] = {
365276,
},
["Überresttimer"] = {
365291,
},
["Erdrückendes Prisma"] = {
365294,
365297,
},
["[DNT] Throw Water"] = {
365296,
},
["Eliminieren"] = {
365298,
1256709,
1257648,
},
["Eliminierungsprotokoll"] = {
365299,
365301,
409942,
410764,
449155,
449157,
},
["[DNT] Ping Oracle"] = {
365303,
},
["Phasenwunde"] = {
365309,
367176,
},
["[DNT] Skip to Stormheim"] = {
365312,
},
["Kosmetischer Verschlingerriss"] = {
365313,
},
["[DNT] Return to Docks"] = {
365314,
370085,
},
["Intro für Zereth Mortis überspringen"] = {
365316,
},
["Rebel Leadership Back flag (Dragonspawn) [DNT]"] = {
365319,
},
["Rebel Leadership Back flag (Drakonid) [DNT]"] = {
365322,
},
["E'rnee beschwören"] = {
365323,
365326,
365357,
365358,
365366,
366069,
},
["Global - Copy Me - Teleport to Transport Safe Loc"] = {
365327,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 1"] = {
365332,
},
["Ketten der Pein (Anstiegsaura)"] = {
365333,
},
["Kosmisches Raubtier"] = {
365334,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 2"] = {
365335,
},
["IGC: Raszageth the Storm-Eater"] = {
365341,
369205,
},
["Inkubus beschwören"] = {
365349,
},
["Pocopoc aufladen"] = {
365351,
},
["Inkubuspakt"] = {
365355,
},
["Sukkubuspakt"] = {
365360,
},
["Hüpf!"] = {
365365,
365367,
365375,
367214,
367215,
427254,
427255,
},
["Quälendes Echo"] = {
365368,
365371,
},
["Zorn der Sturmfresserin"] = {
365374,
378755,
},
["Skalierungsprotokoll"] = {
365376,
},
["[DND] Ping Pocopoc To Ride Customizer"] = {
365379,
},
["Check if 65330 and 65337 completed to auto complete 64889  (DNT)"] = {
365380,
},
["Nebulawolke"] = {
365381,
},
["Fluktuierende Instabilität"] = {
365384,
},
["Schrei der Abscheu"] = {
365385,
},
["Apokalyptischer Blitz"] = {
365386,
},
["[DNT] E'rnee Scatter"] = {
365388,
365398,
365407,
365408,
365410,
},
["Aktiver Resonanzwächter"] = {
365391,
},
["[DND] Upgrades - Talent - Glyphic 2 - Crystalized Buff - Rank 1"] = {
365392,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 3"] = {
365393,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 3"] = {
365394,
},
["[DNT] Area Pulse"] = {
365395,
},
["Moorodem"] = {
365399,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 1"] = {
365402,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 2"] = {
365403,
},
["[DNT] KC: Grant Meet Credit"] = {
365405,
},
["Vom Blitz getroffen"] = {
365417,
},
["Totale Herrschaft"] = {
365418,
365444,
365852,
},
["Inkarnation der Qual"] = {
365419,
},
["Ephemerer Ausstoß"] = {
365421,
365422,
},
["Unterirdisches Beben"] = {
365424,
365440,
365442,
365574,
},
["Vitalität aufzehren"] = {
365426,
365439,
365441,
365446,
},
["[DNT] Ping E'rnee"] = {
365427,
},
["Test Gathered  Item 01"] = {
365430,
},
["Fire Rifle Periodically [DNT]"] = {
365435,
},
["Permanentes Totstellen (Entsättigen, Schlundeffekt)"] = {
365443,
},
["Fire Tile Success Visual"] = {
365448,
},
["[DND] Ping Customizer To Make Player Ping Automa"] = {
365449,
},
["[DND] Ping Pocopoc for Direct Ride"] = {
365450,
},
["Harmonisierte Ephemera"] = {
365455,
365474,
},
["Harmonisierungsstein für Ephemera"] = {
365456,
365457,
},
["Welle des Hasses"] = {
365458,
365463,
365739,
365744,
366142,
366143,
366144,
},
["Kill Credit: Water Filled"] = {
365460,
},
["Sturmwiedergänger erscheint"] = {
365461,
},
["[DNT] Channel on Orb"] = {
365462,
},
["Innerer Hass"] = {
365466,
},
["Chiffren, Woche 9"] = {
365471,
},
["Umbralumarmung"] = {
365473,
393760,
393763,
},
["Verdunkelnde Sonne"] = {
365475,
},
["Verdunkelnder Mond"] = {
365476,
},
["[DNT] Inside Haven"] = {
365479,
},
["Raszageth gegen Ebyssian"] = {
365480,
376452,
},
["[DND] Language - Interface 2"] = {
365481,
},
["Trigger Tile Success Visual"] = {
365482,
365486,
365487,
365488,
365489,
365490,
},
["Mühen"] = {
365483,
},
["Builder Almost Revives [DNT]"] = {
365484,
},
["Passagierkäfig"] = {
365485,
},
["NoSight [DNT]"] = {
365492,
365493,
},
["Alerted Automa: Searchlight Visual [DNT]"] = {
365494,
},
["Erinnerung: Neltharions letzter Befehl"] = {
365496,
},
["Memory: Neltharion's Final Command (Abandon)"] = {
365497,
},
["Freien Willen einfordern"] = {
365500,
},
["Freien Willen erreicht"] = {
365501,
},
["Der letzte Befehl"] = {
365502,
},
["Summon Neltharion's Command Stalker"] = {
365503,
},
["Neltharions Befehl beobachtet"] = {
365505,
365506,
},
["[DNT] Ongoing Wave Event"] = {
365509,
},
["[DNT] Ping Controller - Wave 1 Complete"] = {
365510,
407166,
},
["[DNT] Wave 1 Complete"] = {
365511,
366167,
473488,
},
["[DNT] Wave 3 Complete"] = {
365513,
366168,
473510,
},
["Kill Credit: Wave End [DNT]"] = {
365515,
},
["[DNT] Ping Controller - Wave 2 Complete"] = {
365516,
407167,
},
["[DNT] Ping Controller - Wave 3 Complete"] = {
365517,
407168,
},
["[DNT] Ping Controller - Wave 4 Complete"] = {
365518,
407169,
},
["Unterstützungskoroutinen"] = {
365519,
},
["Osmosiatisch"] = {
365522,
366358,
367092,
367259,
},
["Resonanter klebriger Schleim"] = {
365523,
},
["Flexialisch"] = {
365524,
366364,
367084,
367258,
},
["Fokialisch"] = {
365527,
366359,
367094,
367257,
},
["Velozialisch"] = {
365528,
366361,
367081,
367256,
},
["Summon Ch1 Ending [DNT]"] = {
365529,
},
["Menge beschwören"] = {
365530,
365532,
365533,
365534,
365535,
365536,
365537,
},
["Cancel Ch1 Ending [DNT]"] = {
365531,
},
["Obskurialisch"] = {
365539,
366351,
367099,
367255,
},
["Potenzialisch"] = {
365540,
366360,
367098,
367254,
},
["Konstialisch"] = {
365541,
366363,
367085,
367263,
},
["Heiliatisch"] = {
365542,
366356,
367095,
367266,
},
["Toxialisch"] = {
365543,
366580,
367086,
367271,
},
["Deflektialisch"] = {
365544,
365968,
367091,
367265,
},
["Absorbialisch"] = {
365545,
366362,
367083,
367264,
},
["Reflektialisch"] = {
365546,
366056,
366584,
367089,
367268,
},
["Extraktialisch"] = {
365547,
366354,
367097,
367267,
},
["Fortialisch"] = {
365548,
366130,
366583,
367088,
367270,
},
["Robustialisch"] = {
365549,
366137,
366585,
367090,
367272,
},
["Relialisch"] = {
365550,
366357,
367093,
367173,
},
["Effektialisch"] = {
365551,
366582,
367087,
367269,
},
["PTR - set up for 9.2"] = {
365555,
},
["Wurzelziehen abgeschlossen"] = {
365556,
},
["Mortisregen"] = {
365557,
365558,
365561,
365562,
365565,
365698,
},
["Seelenfresser des kosmischen Gladiators"] = {
365559,
},
["Unterhaltung ergreifen"] = {
365567,
},
["Erzwungener Schlaghagel"] = {
365568,
365569,
},
["Command - Context Text 1"] = {
365573,
},
["Erweckt"] = {
365575,
375476,
},
["Neltharion's Command - Re-issue"] = {
365578,
365579,
},
["Entgiften"] = {
365585,
1284133,
},
["[DND] Pocopoc Customizer - JZB"] = {
365586,
},
["Eine gravierte Einladung"] = {
365587,
365588,
},
["Kern erschaffen - Erfolg - Erschöpftes Automa"] = {
365590,
},
["[DND] Test Customizer - Spawn Visual"] = {
365595,
},
["RTC: Escape the Forbidden Reach"] = {
365601,
372132,
},
["Heiliatische Strahlung"] = {
365602,
},
["Mythisch - Ping zum Prüfen zusätzlicher Gegner"] = {
365604,
365605,
365611,
365612,
365620,
365621,
},
["Reliktkollaps"] = {
365608,
365613,
365622,
365732,
365801,
},
["Stärkende Woge"] = {
365616,
},
["[DND] Test Customizer - Despawn Fake Bot"] = {
365623,
},
["[DNT] Beam Visual"] = {
365625,
},
["Kosmische Barriere"] = {
365626,
1246917,
1246918,
1246925,
1261287,
1261289,
},
["Zone des Schutzes"] = {
365627,
365629,
},
["Lost Soul Debug"] = {
365630,
},
["Reiseleitung!"] = {
365635,
},
["Automahologramm: Erhalt"] = {
365642,
},
["Automahologramm: Laser"] = {
365643,
369437,
},
["Automahologramm: Regelmäßiger Schlachtzugsschaden"] = {
365644,
},
["Kosmisches Sengen"] = {
365645,
},
["Bauplan materialisieren"] = {
365649,
365665,
365675,
365676,
365678,
365679,
365690,
365691,
365692,
},
["Schlüsselsteinstufe festlegen: 31"] = {
365654,
},
["Schlüsselsteinstufe festlegen: 32"] = {
365656,
},
["Schlüsselsteinstufe festlegen: 33"] = {
365658,
},
["Schlüsselsteinstufe festlegen: 34"] = {
365659,
},
["Schlüsselsteinstufe festlegen: 35"] = {
365660,
},
["Schlüsselsteinaffix hinzufügen: Höllisch"] = {
365664,
},
["Welle 02, Teleport 01"] = {
365668,
},
["Welle 02, Teleport 02"] = {
365669,
},
["Welle 02, Teleport 03"] = {
365670,
},
["Welle 03, Teleport 01"] = {
365671,
},
["Welle 03, Teleport 02"] = {
365672,
},
["Welle 03, Teleport 03"] = {
365673,
},
["Welle 03, Teleport 04"] = {
365674,
},
["Schmiedekunst der Dracheninseln"] = {
365677,
365699,
},
["Aufseher, kosmetisch"] = {
365684,
},
["Entweihtes Schmettern"] = {
365685,
365686,
},
["Aufseher des Kartells"] = {
365687,
365689,
365694,
365695,
365696,
365697,
},
["Befehle des Aufsehers"] = {
365700,
365701,
},
["Beherrschtes Lochlicht"] = {
365702,
},
["Zonenauren, Phasenverschiebung und Geschützt aktualisieren"] = {
365706,
},
["Ruf der Verdammten"] = {
365709,
},
["Forschergleiter"] = {
365710,
},
["Reflexionsbollwerk"] = {
365714,
365715,
365719,
366803,
},
["Corpse Use Test (DNT)"] = {
365716,
365718,
},
["[DND] Anim Kit Test"] = {
365724,
},
["[DNT] Carrying Mawmetal Shard E (Flag)"] = {
365726,
},
["FX Test Prop"] = {
365727,
},
["Urzeitliche geschmolzene Kriegsgleve"] = {
365729,
},
["Urzeitliche geschmolzene Kurzklinge"] = {
365730,
},
["Urzeitliche geschmolzene Zauberklinge"] = {
365731,
},
["Urzeitliche geschmolzene Großaxt"] = {
365734,
},
["Urzeitliche geschmolzene Legierung"] = {
365735,
},
["Alle Falltüren schließen"] = {
365736,
},
["[DNT] Enable Toss Shard B Extra Button"] = {
365738,
},
["[DNT] Enable Toss Shard E Extra Button"] = {
365742,
},
["Linke Körperrüstung, kosmetisch"] = {
365746,
},
["Pirat Pocopoc"] = {
365747,
366696,
},
["Veilwalking [DNT]"] = {
365748,
},
["Veil Gateway Open Credit [DNT]"] = {
365749,
},
["Teleport Visual [DNT]"] = {
365750,
},
["Uralter Ausstoß"] = {
365751,
365752,
},
["[DNT] Enable Toss Shard A Extra Button"] = {
365754,
},
["[DNT] Enable Toss Shard C Extra Button"] = {
365756,
},
["[DNT] Enable Toss Shard D Extra Button"] = {
365758,
},
["Abenteuerlustiger Pocopoc"] = {
365759,
366697,
},
["Start [DNT]"] = {
365760,
407772,
445148,
},
["Seltsames Artefakt"] = {
365761,
1222222,
},
["[DNT] Shard E Successfully Tossed"] = {
365764,
},
["[DNT] Ping Bunny for Shard E"] = {
365765,
},
["Seltsame Harmonie"] = {
365768,
},
["[DNT] Ping Bunny for Shard D"] = {
365769,
},
["[DNT] Shard D Successfully Tossed"] = {
365770,
},
["Konstrukte beschwören"] = {
365771,
365776,
},
["[DNT] Ping Bunny for Shard B"] = {
365772,
},
["[DNT] Shard B Successfully Tossed"] = {
365773,
},
["[DNT] Ping Bunny for Shard C"] = {
365774,
},
["[DNT] Shard C Successfully Tossed"] = {
365775,
},
["[DNT] Ping Bunny for Shard A"] = {
365777,
},
["[DNT] Shard A Successfully Tossed"] = {
365778,
},
["[DNT] Carrying Mawmetal Shard F (Flag)"] = {
365780,
},
["[DNT] Ping Bunny for Shard F"] = {
365781,
},
["[DNT] Enable Toss Shard F Extra Button"] = {
365783,
},
["[DNT] Shard F Successfully Tossed"] = {
365784,
},
["[DNT] Carrying Mawmetal Shard G (Flag)"] = {
365785,
},
["[DNT] Ping Bunny for Shard G"] = {
365786,
},
["[DNT] Enable Toss Shard G Extra Button"] = {
365788,
},
["[DNT] Shard G Successfully Tossed"] = {
365789,
},
["[DNT] Carrying Mawmetal Shard H (Flag)"] = {
365790,
},
["[DNT] Ping Bunny for Shard H"] = {
365791,
},
["[DNT] Enable Toss Shard H Extra Button"] = {
365793,
},
["[DNT] Shard H Successfully Tossed"] = {
365794,
},
["Käfig der Erleuchteten"] = {
365804,
365808,
365812,
365836,
365843,
365845,
},
["Ermächtigter Hoffnungsbrecher"] = {
365805,
365806,
},
["Summon Attacker (DNT)"] = {
365807,
365856,
365899,
365913,
},
["Hübsche Menschenverkleidung"] = {
365809,
},
["Erleuchtete Wache"] = {
365814,
365815,
365817,
365818,
},
["Fragment der Hoffnung"] = {
365816,
365827,
365828,
365829,
365990,
366480,
},
["Checking Spawns (DNT)"] = {
365819,
365822,
},
["Unbarmherziger Knüttel"] = {
365825,
},
["Zerstörerische Prozedur"] = {
365830,
365831,
},
["[DND] Enhancement: Deflection"] = {
365832,
},
["Furcht vor dem Unbekannten"] = {
365834,
},
["[DNT] Maw Channel Directed"] = {
365837,
},
["Einweisung abgeschlossen"] = {
365842,
366043,
366113,
},
["[DNT] Kill Credit - Screechflight Nest Interact"] = {
365844,
},
["Rückgewinnung"] = {
365850,
415364,
415388,
430485,
},
["Waffen produzieren"] = {
365851,
365855,
365858,
},
["Bestäubungsprotokoll"] = {
365859,
365860,
},
["Einweisung"] = {
365861,
365862,
365864,
365865,
365867,
365963,
365964,
365965,
365967,
366044,
366045,
366047,
366048,
366049,
366050,
366051,
366052,
366053,
366054,
366109,
366110,
366112,
367693,
367695,
},
["Explosive Waffen"] = {
365866,
365919,
},
["Dolphin Swimming [DNT]"] = {
365868,
396299,
},
["Dolphin Jump [DNT]"] = {
365869,
396300,
},
["[DNT] Debug Do Not Trigger P2"] = {
365874,
},
["[DNT] Debug Do Not Trigger P3"] = {
365875,
},
["Seelenstaub"] = {
365876,
},
["Veil Gateway Open to Mechagon Credit [DNT]"] = {
365878,
},
["Verworfene Schöpfungen"] = {
365880,
365883,
},
["Zähmen der Ersten: Orixal"] = {
365881,
},
["Generic - Earthquake Camera Shake (Small) - 4 sec - Only Seen By Caster"] = {
365885,
},
["Photonenausstoß"] = {
365886,
365887,
},
["Schlundausstoß"] = {
365888,
365889,
},
["Photonenbarriere"] = {
365891,
},
["Automakämpfer beschwören"] = {
365892,
},
["Verdunkelter Ausbruch"] = {
365895,
},
["Manifestierte Auflösung"] = {
365898,
},
["Summon the Valkyr (DNT)"] = {
365900,
},
["Gebrochene Hoffnung"] = {
365904,
},
["Waffen formen"] = {
365908,
365911,
365916,
},
["Schlundgebundener Ausbruch"] = {
365918,
},
["Realität formen"] = {
365921,
365924,
365929,
365930,
365957,
},
["[DNT] Flight Orb Visual"] = {
365922,
},
["[DNT] Cancel Carrying Aura"] = {
365927,
365940,
365947,
},
["[DNT] Cancel All Auras"] = {
365931,
365951,
},
["Meisterschaft über die Lüfte"] = {
365933,
},
["Geraubte Macht"] = {
365934,
},
["FX Test Instant"] = {
365936,
},
["Rubinglut"] = {
365937,
},
["Zähmen der Ersten: Hadeon der Steinbrecher"] = {
365941,
},
["Kollabierende Realität"] = {
365942,
365948,
365949,
365952,
365953,
365954,
},
["Zähmen der Ersten: Garudeon"] = {
365956,
},
["Rope Coil in Hand [DNT]"] = {
365959,
},
["Ephemerer Ausbruch"] = {
365975,
365976,
366639,
367100,
367119,
368675,
},
["Den Prototyp prüfen"] = {
365977,
},
["Despawn Clone [DNT]"] = {
365979,
367382,
},
["Automariesenteleport"] = {
365980,
},
["Augmentieren"] = {
365981,
},
["[DNT] Teleport Trigger"] = {
365983,
},
["All Ch 6 Symbols Found [DNT]"] = {
365988,
},
["aura debug"] = {
366000,
},
["Neuerschaffen"] = {
366001,
369181,
369182,
369189,
369190,
369191,
},
["Teleport to Camber Alcove (DNT)"] = {
366002,
},
["Teleport to Repertory Alcove (DNT)"] = {
366003,
},
["Teleport to Rondure Alcove (DNT)"] = {
366004,
},
["Teleport to Dormant Alcove (DNT)"] = {
366005,
},
["Teleport to Fulgor Alcove (DNT)"] = {
366006,
},
["Teleport to Inner Chamber - Treasure Access (DNT)"] = {
366007,
},
["Ephemerer Regen"] = {
366009,
366010,
366011,
366013,
},
["Erlösungspartikel"] = {
366012,
},
["Ephemerer Tropfen"] = {
366015,
},
["Ephemere Maschine"] = {
366016,
366366,
},
["Tyrannei"] = {
366017,
366018,
366019,
366022,
366030,
366132,
376888,
1224822,
1224825,
},
["Mal der Tyrannei"] = {
366020,
},
["Letzte Barriere"] = {
366021,
368936,
},
["Verschlüsselt"] = {
366028,
366029,
366032,
366037,
366038,
366039,
366040,
366065,
366124,
366126,
366128,
366576,
},
["Hervorschnellender Biss"] = {
366031,
},
["[DNT] Vo Door Kill Credit"] = {
366033,
},
["Grabbing Jeb [DNT]"] = {
366034,
366036,
},
["Jebs Ausrüstung"] = {
366041,
},
["[DNT] Senses Sync Maintain"] = {
366055,
},
["Retter des Mausoleums"] = {
366057,
366059,
366061,
366071,
366072,
366088,
},
["Flüchtige Rückstände"] = {
366058,
366070,
366090,
},
["Verschlüsselte Chiffre Vy"] = {
366060,
},
["Vollständige Rekonstruktion"] = {
366062,
368917,
},
["Verschlüsselte Chiffre Wo"] = {
366063,
},
["Verschlüsselte Chiffre Urh"] = {
366064,
},
["Überschallwinde"] = {
366066,
366067,
},
["[DNT] Kill Credit - Bluefeather Hatchling Plucked"] = {
366068,
},
["Undurchsichtiger Staub"] = {
366074,
366076,
},
["Klammernder Sturzflug"] = {
366077,
367323,
},
["[DNT] Crowd Scene in Oribos"] = {
366079,
},
["Purify (Channel)"] = {
366080,
},
["Umklammert"] = {
366082,
},
["RP Scene 010 Convo"] = {
366083,
},
["Böser Pocopoc"] = {
366084,
366700,
},
["Robustialische Fehlfunktion"] = {
366085,
},
["Ewige Sicht"] = {
366089,
},
["Manastorm's Ego Credit [DNT]"] = {
366098,
},
["Manastorm's Reaction - Lay it on Thick [DNT]"] = {
366099,
},
["Manastorm's Reaction - Vague [DNT]"] = {
366100,
},
["Manastorm's Reaction - Too Awesome Not to be Me [DNT]"] = {
366101,
},
["Steinstaubfäuste"] = {
366116,
366117,
366118,
366119,
366120,
},
["Glänzende Matrix"] = {
366121,
},
["Entschlüsselt"] = {
366122,
368070,
},
["Fragment von Vy"] = {
366123,
},
["Fragment von Wo"] = {
366125,
},
["Fragment von Urh"] = {
366127,
},
["Fortialische Fehlfunktion"] = {
366129,
},
["Wachstumsleuchten"] = {
366135,
},
["Verschlinger erscheint"] = {
366138,
},
["Dunkler Zauberschutz"] = {
366139,
},
["Cancel Spells (DNT)"] = {
366140,
},
["Chiffre entfesseln"] = {
366141,
},
["Naszenzgreifhaken"] = {
366149,
},
["[DND] Create Cypher Anima Cell Maintain Summon Crystalized"] = {
366154,
},
["Umkehrung"] = {
366155,
367364,
394584,
396011,
},
["Friedlicher Pocopoc"] = {
366157,
366695,
},
["Verschlingerportal"] = {
366158,
},
["Eingeprägte Schutzmaßnahmen"] = {
366159,
366229,
},
["Toxialische Strahlung"] = {
366184,
},
["Ausbrechendes Schlitzen"] = {
366187,
},
["Ermächtigtes Tempo"] = {
366192,
},
["Hartlichtschläge"] = {
366193,
366194,
},
["Herold des Kosmos"] = {
366195,
366311,
},
["Tachyonüberfall"] = {
366196,
366197,
366198,
366200,
},
["Relikte plündern"] = {
366201,
},
["Kosmisches Bombardement"] = {
366203,
366206,
},
["[DNT] Hand Over Flowers"] = {
366205,
1216091,
},
["Translocator - Spell Visual [DNT]"] = {
366207,
368262,
},
["Farbe ändern"] = {
366212,
376203,
},
["Duplikat zerstampfen"] = {
366216,
},
["Gravitonformation"] = {
366217,
366231,
366274,
},
["[DNT] Duplicate Squish"] = {
366218,
},
["[DNT] Crowd Scene in Crucible"] = {
366219,
},
["Sayaad beschwören"] = {
366222,
474381,
},
["[DNT] Visual"] = {
366225,
366226,
369081,
369084,
420029,
420976,
425044,
437364,
442558,
463339,
463706,
463824,
463826,
463827,
463850,
465861,
1214241,
1233679,
1250945,
1269325,
1269333,
1301379,
1307625,
},
["Unersättliches Schmettern"] = {
366227,
366228,
},
["[DNT] Ping Pocopoc"] = {
366230,
},
["Purify (Cast)"] = {
366235,
366386,
},
["[DNT] Kill Credit: Chromatic Rosid"] = {
366237,
},
["Vanished (DNT)"] = {
366238,
},
["Lederverarbeitung der Dracheninseln"] = {
366239,
366249,
},
["Juwelierskunst der Dracheninseln"] = {
366240,
366250,
},
["Inschriftenkunde der Dracheninseln"] = {
366241,
366251,
},
["Kräuterkunde der Dracheninseln"] = {
366242,
},
["Angeln auf den Dracheninseln"] = {
366243,
366253,
},
["Ingenieurskunst der Dracheninseln"] = {
366244,
366254,
},
["Verzauberkunst der Dracheninseln"] = {
366245,
366255,
},
["Kochkunst der Dracheninseln"] = {
366246,
366256,
},
["Alchemie der Dracheninseln"] = {
366248,
366261,
},
["Schneiderei der Dracheninseln"] = {
366258,
366262,
},
["Kürschnerei der Dracheninseln"] = {
366263,
},
["Bergbau der Dracheninseln"] = {
366264,
},
["Channel: Earth from Target (Orb) [DNT]"] = {
366266,
},
["Rune des Zwangs"] = {
366268,
366284,
366285,
},
["Pocopocs Körper: Bronze und Gold"] = {
366270,
},
["Spoken to Visage (DNT)"] = {
366271,
},
["Arbeitet schneller!"] = {
366272,
},
["Channel: Earth to Target (Orb) [DNT]"] = {
366273,
},
["Channel: Lava from Target (Orb) [DNT]"] = {
366276,
},
["Sicherheitsprotokoll"] = {
366277,
366278,
},
["Pocopocs Körper: Beryllium und Silber"] = {
366280,
},
["Pocopocs Körper: Kobalt und Kupfer"] = {
366281,
},
["Pocopocs Körper: Rubin und Platin"] = {
366282,
},
["Pocopocs Komponenten: Gold und Rubin"] = {
366283,
},
["Kettenunterdrückung"] = {
366287,
},
["Kamera des Katalogisierers"] = {
366290,
372817,
372822,
385025,
385635,
386070,
386504,
400043,
403115,
404936,
406237,
406238,
420670,
420716,
420896,
444009,
448448,
1221728,
1221734,
1248154,
},
["Pocopocs Komponenten: Silber und Beryllium"] = {
366291,
},
["Pocopocs Komponenten: Kupfer und Kobalt"] = {
366292,
},
["Pocopocs Diamantunterarmschienen"] = {
366293,
},
["Katalogisieren"] = {
366294,
372815,
381284,
406246,
407888,
1221738,
},
["Kraftwurf"] = {
366296,
},
["Pocopocs Gesichtsdekoration"] = {
366298,
},
["Pocopocs geschützter Kern"] = {
366299,
},
["Pocopocs aufgewerteter Kern"] = {
366300,
},
["Pocopocs Komponenten: Platin und Smaragd"] = {
366301,
},
["Bonus Aura (Accepts Override Points)"] = {
366306,
},
["Essenzfessel"] = {
366307,
366310,
},
["Jonglieren"] = {
366308,
366313,
366338,
366679,
366683,
},
["Blocker Aura [DNT]"] = {
366317,
394127,
396899,
398016,
399951,
407414,
428533,
450684,
450686,
450687,
450688,
450689,
450690,
463955,
1224357,
1224376,
1248111,
1308837,
1311116,
},
["Pakt stärken - Sukkubus"] = {
366323,
},
["Kern jonglieren"] = {
366324,
},
["Pakt stärken - Inkubus"] = {
366325,
},
["Zufälliger Sayaad"] = {
366330,
},
["Verschlingerportal beschwören"] = {
366331,
},
["Visuals (DNT)"] = {
366332,
},
["[DNT] Consume Enhancement"] = {
366333,
},
["Highlight Aura [DNT]"] = {
366340,
398017,
407894,
1279196,
},
["Portal Proximity - Close [DNT]"] = {
366341,
},
["Geborstener Kern"] = {
366342,
},
["Summon: Raft [DNT]"] = {
366343,
385027,
385643,
386079,
386500,
387195,
387340,
387346,
387354,
404931,
420663,
420893,
432362,
432365,
447166,
448401,
449615,
449616,
465499,
465502,
1249944,
1265429,
1289996,
},
["Portal Proximity - Medium [DNT]"] = {
366344,
},
["Portal Proximity - Far [DNT]"] = {
366345,
},
["Cancel Bonus Aura [DNT]"] = {
366346,
},
["Buff: Pull Lava Orb From Target (+Damage) (10s) [DNT]"] = {
366347,
},
["Portal Located - Cancel Auras [DNT]"] = {
366348,
},
["Spoken to Ve'nari (DNT)"] = {
366350,
},
["Protoformsynthese (Reittier)"] = {
366367,
},
["Protoformsynthese (Kampfhaustier)"] = {
366368,
},
["[DNT] Energy Gain"] = {
366370,
387752,
390842,
422982,
440604,
445998,
1217172,
1224576,
1224577,
1225231,
1225235,
1235415,
1235416,
1236167,
1236168,
1243830,
1243831,
1247528,
1247529,
1289859,
1289860,
1289864,
1289869,
1311536,
1315205,
},
["Channel: Carry Barrel [DNT]"] = {
366371,
},
["Weltenzermalmer"] = {
366372,
366374,
366377,
},
["Mysterious Aura (DNT)"] = {
366373,
},
["Channel: Carry Bone Wrap [DNT]"] = {
366375,
},
["Channel: Carry Bag(01/02) [DNT]"] = {
366376,
},
["Stellarschleier"] = {
366379,
},
["Channel: Carry Cooking Pot [DNT]"] = {
366380,
},
["Channel: Carry Incense [DNT]"] = {
366382,
},
["Can Have Glow and Behold Tracker Aura [DNT]"] = {
366383,
},
["Stachelhalsband des Inkubus erschaffen"] = {
366384,
},
["Channel: Carry Bone Bin [DNT]"] = {
366385,
},
["[DNT] Kill Credit: Sphere"] = {
366388,
},
["Kosmischer Ausbruch"] = {
366389,
},
["Kosmische Explosion"] = {
366390,
1246207,
},
["Gezielte Explosion"] = {
366391,
366392,
},
["Sengende Ablation"] = {
366393,
366394,
},
["[DNT] Broke Rock 1"] = {
366395,
},
["[DNT] Broke Rock 2"] = {
366396,
},
["Stachelhalsband des Sukkubus erschaffen"] = {
366398,
},
["Zerstörtes Andenken"] = {
366400,
},
["Blut von Azeroth"] = {
366401,
366404,
},
["Wogendes Azerit"] = {
366405,
366408,
366410,
},
["Fusionsstrahl"] = {
366409,
366415,
},
["Kosmische Energie"] = {
366411,
451704,
},
["Lähmender Auswurf"] = {
366412,
366413,
366425,
},
["Lokrische Esper"] = {
366416,
366417,
366426,
366427,
},
["Beschwören: Runenhirschkonstrukt"] = {
366420,
366421,
368484,
368485,
},
["Energie umverteilen"] = {
366422,
366424,
366431,
366432,
366433,
368854,
368855,
368856,
368857,
},
["Desintegrationsnova"] = {
366423,
},
["[DNT] Jiro Repair Tool"] = {
366429,
},
["Genesisspindel"] = {
366436,
369786,
},
["Schreckenseinhüllung"] = {
366437,
366521,
},
["Ephemere Effusion"] = {
366438,
366466,
366467,
366469,
366470,
366471,
366472,
},
["[DND] Enhancement: Avoidance"] = {
366440,
},
["Einhüllender Schrecken"] = {
366441,
366476,
},
["[DND] Enhancement: Robustness"] = {
366442,
},
["[DND] Enhancement: Rigidity"] = {
366443,
},
["[DND] Enhancement: Critical Strike"] = {
366444,
},
["[DND] Enhancement: Toxicity"] = {
366445,
},
["[DND] Enhancement: Fault-Tolerance"] = {
366446,
},
["Threat"] = {
366447,
},
["[DND] Enhancement: Absorption"] = {
366450,
},
["[DND] Enhancement: Efficiency"] = {
366451,
},
["[DND] Enhancement: Extraction"] = {
366452,
},
["[DND] Enhancement: Haste"] = {
366453,
},
["[DND] Enhancement: Leech"] = {
366454,
},
["[DND] Enhancement: Maintainability"] = {
366455,
},
["[DND] Enhancement: Mastery"] = {
366456,
},
["[DND] Enhancement: Power"] = {
366457,
},
["[DND] Enhancement: Reflection"] = {
366458,
},
["[DND] Enhancement: Reliability"] = {
366459,
},
["[DND] Enhancement: Speed"] = {
366461,
},
["[DND] Enhancement: Stamina"] = {
366462,
},
["[DND] Enhancement: Versatility"] = {
366463,
},
["Zentaur der Makuur"] = {
366465,
},
["Azeroths Armageddon auslösen"] = {
366468,
},
["Beschwörung abbrechen: Magisches Runenhirschkonstrukt"] = {
366473,
},
["Absprung!"] = {
366479,
},
["[DNT] Give Repair Tool, Get Hammer"] = {
366488,
},
["[DNT] Cancel Rock Auras"] = {
366494,
},
["Skarabäus zerquetscht!"] = {
366495,
366496,
},
["Uther"] = {
366497,
},
["Große Enthüllung"] = {
366518,
366565,
},
["[DND] Create Cypher Anima Cell - Crystalized"] = {
366543,
},
["[DNT] Inside Guardian Area"] = {
366544,
},
["Schilde"] = {
366548,
},
["Himmelsscheinwerfer"] = {
366552,
},
["Anfänglicher Schub"] = {
366557,
},
["Schwärmender Rückzug"] = {
366559,
367410,
},
["Wasserkugelstrahl"] = {
366561,
},
["Schlüsselsteinaffix hinzufügen: Verhüllt"] = {
366563,
},
["Uralte Nova"] = {
366564,
366610,
366655,
366858,
366859,
},
["Terrestrischen Knotenpunkt 02 gelernt"] = {
366577,
},
["Highmountain History credit [DNT]"] = {
366589,
},
["Dormant Chamber Treasure 01 [DNT]"] = {
366592,
},
["Dormant Chamber Treasure 02 [DNT]"] = {
366594,
},
["Dormant Chamber Treasure 03 [DNT]"] = {
366595,
},
["Dormant Chamber Treasure 04 [DNT]"] = {
366596,
},
["Dormant Chamber Treasure 05 [DNT]"] = {
366597,
},
["Dormant Chamber Treasure 06 [DNT]"] = {
366598,
},
["Dormant Chamber Treasure 07 [DNT]"] = {
366599,
},
["Strahlendes Plasma"] = {
366606,
368075,
},
["Teleport: Unvergängliche Rast"] = {
366611,
},
["Ephemera extrahieren"] = {
366612,
366615,
366616,
366618,
},
["Teleport: Wurm 1"] = {
366613,
},
["Teleport: Wurm 2"] = {
366622,
},
["[DNT] Reset Fight Heartbeat"] = {
366623,
366624,
},
["Ensemble: Exoplatten des Teufelsmechanoiden"] = {
366626,
},
["RTC: Dracthyr Intro - Alliance"] = {
366638,
},
["Wurm, Müllraum freigemacht"] = {
366640,
366641,
},
["[DNT] Set Achievement State"] = {
366642,
},
["[DNT] Cancel Summon Poco"] = {
366644,
},
["Magentawolkenschlange"] = {
366647,
},
["RP Chat Bubble on Vereesa"] = {
366648,
},
["Windrunners RP Heard"] = {
366650,
},
["Astralpartikel"] = {
366651,
},
["Teleport zum Hauptwurm"] = {
366654,
},
["Vorgefertigter Assistent"] = {
366656,
368207,
368208,
368210,
},
["Progenitor Rune 3 Widget Icon Spell - Undiscovered (DNT)"] = {
366658,
},
["Progenitor Rune 1 Widget Icon Spell - Undiscovered (ADC)"] = {
366659,
},
["Progenitor Rune 8 Widget Icon Spell - Undiscovered (ADC)"] = {
366660,
},
["Progenitor Rune 10 Widget Icon Spell - Undiscovered (DNT)"] = {
366661,
},
["Progenitor Rune 4 Widget Icon Spell - Undiscovered (ADC)"] = {
366662,
},
["Progenitor Rune 9 Widget Icon Spell - Undiscovered (DNT)"] = {
366663,
},
["Progenitor Rune 12 Widget Icon Spell - Undiscovered (DNT)"] = {
366664,
},
["Unheilige Eruption"] = {
366665,
},
["Auf aurische Reserven zugreifen"] = {
366667,
},
["Tragbares Animareservoir beschaffen"] = {
366668,
},
["Codierte Währung erzeugen"] = {
366669,
},
["Genesispotenzen wiederherstellen"] = {
366670,
},
["Hilfskomponenten mischen"] = {
366671,
},
["Kampfhilfsmittel synthetisieren"] = {
366672,
},
["Einschlag der unberechenbaren Kugel"] = {
366673,
},
["Ring abbrechen"] = {
366675,
},
["Bauplan bereitstellen"] = {
366676,
},
["Weltenknacker"] = {
366677,
366678,
366776,
},
["Penguin Soul"] = {
366680,
},
["Unberechenbar"] = {
366682,
},
["Wurmstaub"] = {
366686,
},
["[DNT] Ping Pocopoc Treasure"] = {
366688,
},
["Play Movie [DNT]"] = {
366690,
},
["Gravitationsfluch"] = {
366701,
},
["Pocopocs Aurelid"] = {
366702,
},
["Azeritstrahlung"] = {
366703,
},
["Cosmetic - State Dead - Conditioned Vis"] = {
366705,
},
["Area Searched - Sound Only"] = {
366707,
},
["Pocobold"] = {
366711,
366718,
},
["Ensemble: Gewänder der geehrten Valarjar"] = {
366715,
},
["Raumkollaps"] = {
366716,
},
["[DNT] Search"] = {
366717,
},
["A Fel Path Through Time: On Aura Removed Start Quest"] = {
366721,
},
["[DNT] Chest Mount Jelly"] = {
366722,
},
["Grabendes Gemetzel"] = {
366724,
366726,
366727,
366733,
},
["[DNT] Ping Chest"] = {
366728,
},
["Übersprungsausstoß"] = {
366729,
366730,
366731,
},
["[DNT] Architect's Barrier"] = {
366732,
},
["Pepepec"] = {
366734,
366735,
},
["Flug in Zereth Mortis"] = {
366736,
},
["Azurathel befreien"] = {
366737,
},
["[DNT] Dimensional Falls Cave"] = {
366740,
},
["Gemeinsame Sache - Horde"] = {
366741,
},
["Gemeinsame Sache - Allianz"] = {
366742,
},
["Leuchtender Mechanismus"] = {
366743,
},
["Portal nach Torghast"] = {
366748,
},
["[DNT] Jiro Channel Visual"] = {
366751,
},
["Kontinuierliche Stasisfalle"] = {
366752,
},
["Arsenal: Dunkeleisenwaffen"] = {
366756,
},
["Entrissene Geheimnisse"] = {
366757,
366884,
},
["Hyperlichtangriff"] = {
366758,
366759,
},
["[DNT] Pet Creature"] = {
366762,
},
["Seele rekonstituieren"] = {
366767,
366768,
},
["[DNT]Cancel Pet Creature"] = {
366770,
},
["Azurathel verlassen"] = {
366771,
},
["Seelenamalgamierung"] = {
366773,
},
["Verschlungenes Azerit"] = {
366777,
366778,
369794,
},
["Besudeltes Azerit"] = {
366781,
366782,
},
["Hydraulik, hoch auf mittel (Zerstörung)"] = {
366785,
},
["Arsenal: Klingen der Elune"] = {
366786,
},
["Ensemble: Ornat des verrufenen Arkanums"] = {
366787,
},
["Ensemble: Mitternachtskluft des Vagabunden"] = {
366788,
},
["Krustiger Kriecher"] = {
366789,
},
["Krah"] = {
366790,
},
["Jigglesworth sen."] = {
366791,
},
["Fass der Himmel"] = {
366792,
366793,
366794,
},
["[DNT] RP Chat Bubble on Taelia"] = {
366795,
},
["[DNT] Taelia/Bolvar RP Heard"] = {
366796,
},
["Ermächtigender Strahl"] = {
366797,
366798,
366804,
366964,
},
["Cypher Console Interact [DNT]"] = {
366811,
},
["Vorwärtsschub"] = {
366820,
372608,
376743,
386449,
1227914,
},
["Radioaktiver Kern"] = {
366822,
366943,
},
["Beschwörungsmuster"] = {
366828,
366829,
366830,
366832,
366922,
},
["Klein Maka'jin"] = {
366833,
},
["Arkaner Schlüssel"] = {
366834,
},
["Teleportationssperre"] = {
366835,
366836,
366837,
366838,
},
["Pippin"] = {
366841,
},
["Drazka'zet der Zornerfüllte"] = {
366842,
},
["Cervidenbeherrschung"] = {
366843,
366844,
},
["Quelle der Manipulation"] = {
366845,
},
["Wort der Herrschaft: Schmerz"] = {
366849,
},
["Domination Word: Pain Lockout"] = {
366850,
},
["Throw Fruit: Target Selector [DNT]"] = {
366852,
},
["Schelmisch"] = {
366853,
396070,
},
["[DNT] Screechflight Totem Channeling"] = {
366854,
367225,
},
["Bee Soul"] = {
366857,
},
["Sphäre der erleuchteten Grübelei"] = {
366861,
},
["[DNT] Start Wave 1 Ping"] = {
366862,
},
["[DNT] Wave Event Reset Ping"] = {
366863,
},
["Ping Merl"] = {
366864,
},
["[DNT] Start Wave 2 Ping"] = {
366865,
},
["Automa zerstören"] = {
366868,
366968,
},
["[DNT] Start Wave 3 Ping"] = {
366870,
},
["[DNT] Start Wave 4 Ping"] = {
366871,
},
["Elendes Ende"] = {
366872,
},
["[DNT] Start Wave 5 Ping"] = {
366873,
},
["Phase zurücksetzen"] = {
366874,
369827,
},
["[DNT] Orb Charging"] = {
366875,
},
["Hübscher majestätischer Pocopoc"] = {
366877,
366883,
},
["3D-Drucker-Gebietsauslöser"] = {
366878,
},
["[DNT] Orb Charged Explosion"] = {
366879,
},
["3D-Drucker verderbt"] = {
366880,
},
["Räucherwerk der Unendlichkeit"] = {
366882,
},
["[DNT] Ping Wave Controller- Wave 1 Complete"] = {
366885,
},
["[DNT] Ping Wave Controller- Wave Complete 2"] = {
366887,
},
["[DNT] Ping Wave Controller- Wave 3 Complete"] = {
366888,
},
["[DNT] Ping Wave Controller- Wave 4 Complete"] = {
366889,
},
["Inkubus umbenennen"] = {
366891,
},
["Kämpfer erschaffen"] = {
366892,
},
["Exit [DNT]"] = {
366906,
448424,
},
["Prototyp der Absolution (Energieleiste)"] = {
366911,
},
["Pick Up Orb [DNT]"] = {
366912,
},
["Hilfe verschwinden lassen"] = {
366913,
},
["Synergie"] = {
366919,
366920,
366921,
},
["Permanentes Totstellen (Schlafen)"] = {
366923,
},
["Goldener Scheinwerfer"] = {
366924,
},
["Anduin- und Graumähne-RP gehört"] = {
366925,
},
["Ätherischer Scheinwerfer"] = {
366927,
},
["RP-Sprechblase über Graumähne"] = {
366928,
},
["Ein ganzer Haufen Angellöcher"] = {
366929,
},
["Hortdeckstein"] = {
366930,
},
["Lor'themar- und Graumähne-RP gehört"] = {
366932,
},
["RP-Sprechblase über Lor'themar"] = {
366934,
},
["Anstrengungen in Zereth Mortis"] = {
366935,
},
["Xy'raths Apparatur"] = {
366937,
},
["Xy'raths Mehrzwecknetz"] = {
366939,
366942,
366944,
},
["Erleuchteter Ruhestein"] = {
366945,
},
["Blick in die Ferne"] = {
366948,
472213,
},
["Lor'themar- und Baine-RP gehört"] = {
366952,
},
["RP-Sprechblase über Baine"] = {
366954,
},
["Weltzerschmetterer"] = {
366955,
367050,
367051,
367053,
367054,
},
["Verständnis des Altesischen freischalten"] = {
366957,
},
["Pelagos- und Kleia-RP gehört"] = {
366958,
},
["RP-Sprechblase über Pelagos"] = {
366959,
},
["Test Reveal Taxi Nodes"] = {
366960,
},
["RP-Sprechblase über Tal-Inara"] = {
366961,
},
["Ash'adar, Herold der Morgendämmerung"] = {
366962,
},
["Secundus Locus offenbart"] = {
366963,
},
["Automa erschaffen"] = {
366965,
},
["Xy'raths Rauchbombe"] = {
366972,
},
["Builder Charge 2 [DNT]"] = {
366974,
},
["Gravid Repose Locus Used - Player [DNT]"] = {
366977,
},
["Instabiler Quasar"] = {
366978,
366980,
366992,
367010,
370815,
},
["Quest UI Helper [DNT]"] = {
366981,
},
["Is Above Ground Level [DNT]"] = {
366982,
},
["[DNT] Wave Event Reset Controller Ping"] = {
366984,
},
["Portal nach Zereth Mortis"] = {
366985,
366986,
366987,
366988,
366989,
366990,
366991,
},
["Is in Inner Chamber [DNT]"] = {
366993,
},
["[DNT] Pet Safety Trigger"] = {
366998,
367012,
367023,
},
["Credit - Ausgabe"] = {
367005,
},
["Darion- und Bolvar-RP gehört"] = {
367008,
},
["RP-Sprechblase über Bolvar"] = {
367011,
370859,
},
["Translokationsmatrix der Mittler"] = {
367013,
},
["[DNT] Clones Up"] = {
367018,
},
["[DNT] Cancel Clones Up"] = {
367019,
},
["Xy'raths präparierte Truhe"] = {
367021,
},
["[DNT] Pet Exclusion Aura"] = {
367022,
},
["Schlundfeuer auf Automa, kosmetisch"] = {
367024,
367025,
},
["Xy'raths geöffnete Truhe"] = {
367026,
},
["Teleporter Tile Visual [DNT]"] = {
367028,
367033,
367034,
367035,
},
["Hübsche Blumenkrone"] = {
367029,
},
["Xy'raths Ersatzkostüm"] = {
367036,
453927,
},
["Schlundlaserteleport"] = {
367038,
367039,
367040,
367044,
367045,
367046,
},
["Automalaserteleport"] = {
367041,
367042,
367043,
367047,
367048,
367049,
},
["Rote Delikatesse"] = {
367052,
367057,
},
["Enlightened Pondering"] = {
367056,
},
["Arkanbarriere passieren"] = {
367072,
},
["[DNT] Around Genesis Fields"] = {
367074,
},
["Primitive Schlinge"] = {
367076,
367077,
},
["Phasenbarriere"] = {
367078,
},
["Seismische Beben"] = {
367079,
367080,
367082,
367949,
368744,
368907,
368985,
368987,
369247,
369248,
},
["Change Grip Aura Stacks (Current Target) [DNT]"] = {
367101,
},
["Change Grip Aura Stacks (Self) [DNT]"] = {
367102,
388158,
389428,
},
["[DNT] Senses Sync Area Limit"] = {
367103,
},
["[DNT]  Ping Firim Clone"] = {
367107,
},
["Zunehmender Hunger"] = {
367110,
},
["[DNT] Ping Firim RTC Done"] = {
367112,
},
["[DNT] Ping Poco RTC Done"] = {
367113,
},
["[DNT] Destroy All Eggs!"] = {
367116,
},
["[DNT] Carrying Eggs"] = {
367118,
},
["Vantusrune: Skolex, der unersättliche Räuber"] = {
367120,
367121,
},
["Vantusrune: Dausegne, das gefallene Orakel"] = {
367125,
367126,
},
["Vantusrune: Prototypenpantheon"] = {
367127,
367128,
},
["Vantusrune: Lihuvim, der oberste Architekt"] = {
367129,
367130,
},
["Vantusrune: Halondrus der Rückgewinner"] = {
367131,
367132,
},
["Vantusrune: Anduin Wrynn"] = {
367133,
367134,
},
["Vantusrune: Lords des Schreckens"] = {
367135,
367136,
},
["[DNT] Pollinate"] = {
367137,
},
["[DNT] Scale Up"] = {
367138,
},
["Vantusrune: Rygelon"] = {
367139,
367140,
},
["Hazard Blocker Check [DNT]"] = {
367141,
387557,
388157,
389427,
391540,
397497,
},
["Vantusrune: Zovaal, der Kerkermeister"] = {
367142,
367143,
},
["[DNT] Pollinate Complete!"] = {
367145,
},
["Zufällig fallende Trümmer"] = {
367146,
},
["[DNT] Summon Treasure"] = {
367149,
367396,
367452,
1284711,
},
["Erweckte Erde erschaffen"] = {
367152,
},
["[DNT] Full Scale"] = {
367153,
},
["Weisung des Windes: Donnerechse"] = {
367154,
},
["Wahrnehmung!"] = {
367155,
},
["Einfallsreich!"] = {
367158,
},
["[DNT] Pollen Visual"] = {
367160,
},
["Erwecktes Feuer erschaffen"] = {
367161,
},
["Gerät verwenden"] = {
367162,
},
["Erweckte Ordnung erschaffen"] = {
367163,
},
["NSC Uralten Translokator teleportieren, kosmetisch"] = {
367164,
},
["Erweckte Luft erschaffen"] = {
367165,
},
["Erweckten Frost erschaffen"] = {
367166,
},
["Erweckten Verfall erschaffen"] = {
367167,
},
["RTC: Dragons!"] = {
367168,
375007,
},
["Naszenten Diener besiegt"] = {
367169,
},
["RP Scene 0025 Convo"] = {
367174,
369309,
369310,
},
["Construction Site Duration [DNT]"] = {
367182,
},
["RP Scene 0031 Convo"] = {
367183,
},
["RP Scene 0032 Convo"] = {
367184,
369057,
},
["Entweder Szene 031 oder 032 abspielen"] = {
367185,
},
["[DNT] Passed Through"] = {
367188,
},
["Hilfreicher Werkstattbot"] = {
367189,
},
["JZB Test Mount"] = {
367190,
},
["Xy'raths persönlicher Säbel"] = {
367191,
},
["Progenitorbollwerk"] = {
367193,
367194,
},
["Gebietsauslöser: Falltür"] = {
367195,
},
["Visual: Taunt [DNT]"] = {
367196,
},
["Falltüraura"] = {
367197,
},
["Instabiles Progenitorrelikt"] = {
367199,
},
["Musikkreis der Jiro"] = {
367202,
367203,
367204,
367205,
367207,
367208,
367209,
367210,
},
["Verderbende Stöße"] = {
367211,
367212,
},
["Mi pingen"] = {
367213,
367219,
},
["Fa pingen"] = {
367216,
},
["So pingen"] = {
367218,
},
["Instabile Ephemera"] = {
367220,
367221,
},
["Das Licht ertragen"] = {
367223,
},
["Geisterblüte"] = {
367226,
367230,
367231,
382731,
409894,
1244312,
},
["Gellende Folter"] = {
367227,
367228,
},
["Läuternde Strahlung"] = {
367229,
},
["Wächterstärkung pingen"] = {
367232,
},
["Add Aura Stacks - Progenitor Power + 90 (DNT)"] = {
367233,
},
["Channel: Look Through Right Eye [DNT]"] = {
367234,
},
["Aura: Dirt Climber's Gear [DNT]"] = {
367235,
371800,
},
["Tragbares Tränkepaket"] = {
367237,
},
["Summon [DNT]"] = {
367239,
367525,
401028,
425158,
463221,
1214061,
1234854,
1269359,
1279085,
},
["Set Floor Layout P3"] = {
367240,
},
["Das erste Siegel"] = {
367241,
},
["Elegie der Ewigen"] = {
367246,
369438,
369439,
369544,
},
["Der zerbrochene Zauberschutz"] = {
367247,
},
["Ping Creatures [DNT]"] = {
367249,
},
["Viridianrampenlicht"] = {
367250,
},
["Winzige Prüfung"] = {
367252,
},
["Riesige Prüfung"] = {
367253,
},
["Gewaltiges Progenitorrelikt"] = {
367274,
},
["Lähmende Ephemera"] = {
367275,
367276,
},
["Verderbtes Progenitorrelikt"] = {
367277,
},
["Schwächende Ephemera"] = {
367278,
367279,
},
["P2-Gesundheitsauslöser"] = {
367280,
367282,
},
["P3-Gesundheitsauslöser"] = {
367281,
367287,
},
["Alles Blut von Azeroth löschen"] = {
367284,
},
["[DNT] Place Eggs Visual"] = {
367291,
},
["Opfergabe an die Ersten"] = {
367293,
},
["Sheep Soul"] = {
367295,
},
["Bat Soul"] = {
367296,
},
["Kosmische Implosion"] = {
367298,
},
["Beisteuern: Jagdvorratskiste"] = {
367300,
},
["Ebenenjagdvorräte"] = {
367301,
},
["Quest Complete: Climb (Dirt) (JDA)"] = {
367302,
},
["Overload Cache"] = {
367305,
367334,
367335,
},
["Play Movie: [ARF] Anduin Raid Finale"] = {
367306,
},
["Einfallsreichtum des Architekten"] = {
367307,
368203,
368937,
368976,
},
["Play Movie Jailer Raid Finale"] = {
367308,
},
["Play RTC/Movie: [JPS] Jailer Raid Intro"] = {
367309,
},
["Schimmerndes Bombardement"] = {
367310,
367312,
367313,
367314,
},
["[DNT] Abandon - Questgiver Returns"] = {
367311,
},
["Prototypenerstellung für Gastropoden"] = {
367315,
},
["Wilder Wedler"] = {
367317,
367338,
},
["Überladener Stachel"] = {
367318,
},
["Abgeleckt"] = {
367322,
367339,
},
["Ringe, kosmetisch"] = {
367324,
},
["Prismatische Brillanz"] = {
367325,
},
["Kritische Brillanz"] = {
367327,
},
["Vorwärts springen"] = {
367328,
},
["Hausfriedensbruch"] = {
367329,
1245416,
1245436,
1245761,
},
["Ephemerer Überfluss"] = {
367330,
},
["Singekreis"] = {
367331,
},
["Positives Lernergebnis"] = {
367332,
367425,
},
["Taschenprotoschmiede"] = {
367333,
368710,
368723,
368726,
},
["Brut des endlosen Festmahls"] = {
367336,
},
["Adaptive Subroutinen"] = {
367342,
367343,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 3"] = {
367348,
},
["Ensemble: Mitternachtszierrat des Wanderers"] = {
367350,
},
["Erfolgskugel"] = {
367359,
},
["Kill Credit: Archives Rescued"] = {
367360,
},
["Climb: Progression Aura [DNT]"] = {
367362,
},
["Reforging"] = {
367365,
367366,
367367,
},
["[DNT] Nest Hit Ground Validate"] = {
367368,
},
["[DNT] Summon Bees"] = {
367373,
},
["Pocopoc"] = {
367376,
},
["Ride Orb (DNT)"] = {
367378,
},
["Wilde Wedler"] = {
367385,
},
["Glyphe 'Spektrallupin'"] = {
367387,
367389,
},
["Spektrallupin"] = {
367388,
},
["Glyphe 'Spektralvulpin'"] = {
367391,
367393,
},
["Spektralvulpin"] = {
367392,
},
["Rune der Verdammnis - Erfolg, visuell"] = {
367401,
},
["Is On Summit [DNT]"] = {
367402,
},
["Negatives Lernergebnis"] = {
367403,
367423,
},
["Erfolgssammlung"] = {
367404,
},
["Ewige Verstärkung"] = {
367405,
},
["Sodiumverbrennungen"] = {
367406,
},
["Pfad des gerissenen Händlers"] = {
367416,
},
["[DNT] Boss Emote - Controller Siphoning Power"] = {
367417,
},
["Channel: Push Water Current [DNT]"] = {
367419,
377530,
},
["Klone pingen"] = {
367420,
369420,
369425,
369426,
369428,
369429,
},
["Kostenlose Medien"] = {
367421,
},
["Ritual der Herrschaft"] = {
367432,
367437,
},
["[DNT] Kicked the Hornet's Nest"] = {
367434,
},
["[DNT] Set to Has Kicked Record"] = {
367435,
},
["[DNT] Cancel Kicked the Hornet's Nest"] = {
367436,
},
["Gespräch - Suramar - Inkubus"] = {
367439,
},
["[DNT] Complete Tracking Quest"] = {
367441,
376589,
376590,
376591,
376594,
376649,
376651,
376652,
376653,
376654,
384555,
384716,
392156,
392588,
396185,
398639,
398644,
398648,
398662,
398670,
398674,
399758,
400048,
408118,
408135,
408329,
420057,
426353,
443002,
1225776,
},
["[DNT] Summon Nest"] = {
367442,
},
["Gespräch - Azsuna - Inkubus"] = {
367443,
},
["Gespräch - Hochberg - Inkubus"] = {
367444,
},
["Gespräch - Sturmheim - Inkubus"] = {
367445,
},
["Gespräch - Val'sharah - Inkubus"] = {
367448,
},
["Minimieren"] = {
367453,
367497,
},
["Wespenei"] = {
367454,
},
["Meisterhafte Brillanz"] = {
367455,
},
["Minimierter Pocopoc"] = {
367456,
},
["Vielseitige Brillanz"] = {
367457,
},
["Temporeiche Brillanz"] = {
367458,
},
["Zerquetschtes Ei"] = {
367459,
},
["Schlüpfende Wespe"] = {
367460,
},
["Minimieren abbrechen"] = {
367461,
},
["[DNT] Nest Summon Gone Tracker"] = {
367462,
},
["[DNT] Summon Devourers"] = {
367463,
},
["Kopf"] = {
367466,
419700,
419711,
419735,
419756,
420019,
420041,
420043,
420045,
},
["Zahl"] = {
367467,
},
["Flugknotenpunkt für Anduin aktivieren"] = {
367468,
},
["Diffusionsutensil des Beschützers"] = {
367470,
367471,
367472,
},
["Pocopocenergieleiste"] = {
367474,
367475,
},
["Re"] = {
367477,
},
["[DNT] Do"] = {
367478,
},
["[DNT] Re"] = {
367479,
},
["[DNT] Mi"] = {
367480,
},
["[DNT] Fa"] = {
367482,
},
["[DNT] Sparkle  Rune"] = {
367483,
},
["Boshaftes Klauenzerfleischen"] = {
367484,
367485,
384150,
},
["Staubwelle"] = {
367486,
},
["La"] = {
367487,
},
["Mi"] = {
367490,
},
["Ti"] = {
367491,
},
["Do"] = {
367492,
},
["Fa"] = {
367493,
},
["Blitzschlagrute der Shikaar"] = {
367498,
},
["Silbenerinnerung"] = {
367499,
},
["Abscheuliches Gackern"] = {
367500,
400386,
1214680,
},
["[DNT] Locks Visual"] = {
367501,
},
["Hyperlichtstoß"] = {
367508,
},
["Begrenzter Vorrat"] = {
367513,
},
["Waren inspizieren"] = {
367514,
},
["Tränkestapel entfernen"] = {
367515,
},
["Ping Creatures 2 [DNT]"] = {
367520,
},
["Knochenbolzen"] = {
367521,
382621,
472072,
},
["Unerträgliche Macht"] = {
367523,
},
["Mittler erscheint"] = {
367524,
368400,
471194,
},
["Dezimierergeschoss"] = {
367527,
},
["Umgeleiteter Lebensschild"] = {
367530,
368383,
368903,
},
["Großes Verschlingerportal"] = {
367531,
},
["Großer Rissentzug"] = {
367532,
},
["Skolexauftauchen"] = {
367533,
},
["Rissentzug"] = {
367534,
},
["Krabbler, kosmetisch"] = {
367535,
},
["Extraktoraktivierung"] = {
367536,
},
["Schlundgebundene zerstören"] = {
367537,
367538,
367654,
},
["Rekonstitutionsstoß"] = {
367549,
},
["[DNT] Cancel all Rune Auras"] = {
367550,
},
["[DNT] Complete Puzzle Tracking Quest"] = {
367552,
},
["Dunkle Säuberung"] = {
367554,
367569,
},
["Optimale Kerntemperatur"] = {
367555,
},
["Dragonhawk Soul"] = {
367558,
},
["Elekk Soul"] = {
367559,
},
["Tallstrider Soul"] = {
367560,
},
["Pig Soul"] = {
367562,
},
["[DNT] Screechflight Beam Channeling"] = {
367564,
},
["Erweckte Zorneskraft erschaffen"] = {
367567,
},
["Prototypologische Transformation"] = {
367568,
},
["Unter Feuer"] = {
367570,
},
["Genesisbollwerk"] = {
367573,
},
["Ensemble: Glocken des Dunkelmondharlekins"] = {
367579,
},
["Kämpfer entdeckt Spielercharakter"] = {
367580,
367581,
},
["Ensemble: Violette Kluft des Vagabunden"] = {
367582,
},
["Ensemble: Violetter Zierrat des Wanderers"] = {
367583,
},
["Atmosphärischer Verfall"] = {
367584,
},
["Urzeitliches geschmolzenes Langschwert"] = {
367585,
},
["Urzeitlicher geschmolzener Streitkolben"] = {
367586,
},
["Obsidianversengtes Hexerschwert"] = {
367587,
},
["Obsidianversengte Hellebarde"] = {
367588,
},
["Obsidianversengter Gesichtszermalmer"] = {
367589,
},
["Obsidianversengtes Claymore"] = {
367590,
},
["Obsidianversengter Zermalmer"] = {
367591,
},
["Obsidianversengter Herbeirufer"] = {
367592,
},
["Obsidianversengter Schnitzler"] = {
367593,
},
["Obsidianversengte Runenaxt"] = {
367594,
},
["Drakoniumschlagring"] = {
367595,
},
["Drakoniumlangdolch"] = {
367596,
},
["Drakoniumstilett"] = {
367597,
},
["Drakoniumgroßstreitkolben"] = {
367598,
},
["Drakoniumschwert"] = {
367599,
},
["Drakoniumaxt"] = {
367600,
},
["Urzeitliche geschmolzene Unterarmschienen"] = {
367601,
},
["Urzeitlicher geschmolzener Großgürtel"] = {
367602,
},
["Urzeitliche geschmolzene Schulterstücke"] = {
367603,
},
["Urzeitliche geschmolzene Beinplatten"] = {
367604,
},
["Urzeitlicher geschmolzener Helm"] = {
367605,
},
["Urzeitliche geschmolzene Stulpen"] = {
367606,
},
["Urzeitliche geschmolzene Sabatons"] = {
367607,
},
["Urzeitliche geschmolzene Brustplatte"] = {
367608,
},
["Plattenarmschienen des Forschers"] = {
367609,
},
["Plattenstiefel des Forschers"] = {
367610,
},
["Expertenschnallengürtel des Forschers"] = {
367611,
},
["Verbündetenhandgelenksschützer der Kameradschaft"] = {
367614,
395959,
395965,
396174,
},
["Verbündetenbrustplatte des Großmuts"] = {
367615,
},
["Wutentbrannte Kriegsstiefel der Ungesühntheit"] = {
367616,
371841,
},
["Wutentbrannter Helm der Rache"] = {
367617,
},
["Instabiler Frostfeuergürtel"] = {
367618,
},
["Frostfeuerbeinschützer der Vorbereitung"] = {
367619,
},
["Korallenpirscherwellenrochen"] = {
367620,
},
["Ermächtigter tückischer Stern"] = {
367621,
367631,
367632,
367634,
369353,
},
["Urzeitlicher geschmolzener Verteidiger"] = {
367622,
},
["Schild des Herdfeuers"] = {
367623,
372031,
372032,
},
["Spiegelaura"] = {
367626,
},
["Ensemble: Munition des Fallenstellers"] = {
367627,
},
["Ensemble: Ketten der geehrten Valarjar"] = {
367633,
},
["[DNT] Check for Senses Sync Already Up"] = {
367635,
},
["{DNT} Cancel Senses Sync Aura"] = {
367636,
},
["Ensemble: Azurblauer Zierrat des Wanderers"] = {
367637,
},
["Ensemble: Azurblaue Kluft des Vagabunden"] = {
367638,
},
["Flinkfeder löschen"] = {
367639,
367640,
},
["Trigger P1 A Broadcast [DNT]"] = {
367641,
},
["Manifestation beherrschen"] = {
367642,
},
["Trigger P1 B Broadcast [DNT]"] = {
367644,
},
["Trigger P2 A Broadcast [DNT]"] = {
367645,
},
["Trigger P2 B Broadcast [DNT]"] = {
367646,
},
["Trigger P3 A Broadcast [DNT]"] = {
367647,
},
["Trigger P3 B Broadcast [DNT]"] = {
367648,
},
["Trigger P3 C Broadcast [DNT]"] = {
367649,
},
["Trigger P3 D Broadcast [DNT]"] = {
367650,
},
["Zähigkeit des Überlebenden"] = {
367651,
},
["[DNT] Pylon Activation Credit"] = {
367653,
},
["Das Licht anziehen"] = {
367658,
},
["Visual: Disappear [DNT]"] = {
367667,
},
["Visual: Time Ending [DNT]"] = {
367668,
},
["Muster manifestieren"] = {
367669,
},
["Herzgebundener Lupin"] = {
367673,
367704,
},
["Nethergesättigter Großwyrm"] = {
367676,
},
["Flight Path Backup [DNT]"] = {
367677,
},
["Blasphemie beschwören"] = {
367679,
387160,
},
["Kopfstoß des Vombatas"] = {
367682,
367687,
367689,
},
["Gesundheitsüberwachung für Azeroth"] = {
367683,
},
["Gesundheitsauslöser für Azeroth"] = {
367685,
},
["[DNT] Afterlife Core Spawn"] = {
367690,
367691,
},
["Ichabod"] = {
367696,
},
["Schlüsselsteinkarte festlegen: Tazavesh: So'leahs Schachzug"] = {
367697,
},
["Schlüsselsteinkarte festlegen: Tazavesh: Wundersame Straßen"] = {
367698,
},
["Klein Ursoc"] = {
367702,
},
["Bauplanreintegration: Herzgebundener Lupin"] = {
367703,
},
["Tiegel"] = {
367706,
},
["Frostfeuerlegierung"] = {
367712,
},
["Obsidianversengte Legierung"] = {
367713,
},
["Wutentbrannte Legierung"] = {
367714,
},
["Key"] = {
367715,
},
["Schlitzer des Lupins"] = {
367722,
367726,
},
["Schwarzfelsgeschirr anwenden"] = {
367725,
367727,
},
["Anhänger von Todesschwinge: Reaktion erzwingen"] = {
367730,
},
["[DNT] Teleport Out of Vessel Chamber"] = {
367731,
},
["Egbob"] = {
367732,
},
["Weisheit des Raptoras"] = {
367733,
367734,
},
["Hum A [DNT]"] = {
367736,
},
["Hum B [DNT]"] = {
367737,
},
["Hum C [DNT]"] = {
367738,
},
["Blindenseidenäffchen"] = {
367743,
},
["Open Window: Explorers - Cataloger's Camp [DNT]"] = {
367744,
},
["Camera: UI Widget + Progression [DNT]"] = {
367745,
448447,
},
["Summius"] = {
367748,
},
["Film"] = {
367749,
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
["[DNT] Invis"] = {
367757,
},
["[DNT] See Ball"] = {
367758,
},
["Kosmischer Flügelschlag"] = {
367760,
367761,
367762,
},
["[DNT] Create Item"] = {
367766,
418601,
418764,
418765,
418766,
422645,
422650,
422657,
422658,
422660,
422661,
422662,
422664,
451915,
1221554,
1259400,
1284749,
},
["[DNT] Destroy Item"] = {
367767,
397517,
413098,
432328,
433267,
462975,
},
["Garrlok"] = {
367768,
},
["Seele verbannen"] = {
367771,
},
["Spiegelbild erschaffen (Phasenverschiebung ignorieren, Geistererscheinung)"] = {
367772,
},
["Wasserstrahl 2"] = {
367773,
},
["Verlorene Seele abbrechen"] = {
367774,
},
["Verbannte Seele"] = {
367775,
},
["Schmetterhuf"] = {
367778,
},
["Kosmische Formationen"] = {
367779,
367780,
367781,
},
["Hidden Cooldown for Glimmer of Satisfaction [DNT]"] = {
367782,
},
["Award Glimmer of Satisfaction [DNT]"] = {
367783,
},
["Neuen Film einsetzen"] = {
367786,
},
["Ranseur erheben"] = {
367787,
},
["Shoo Pest [NYI]"] = {
367789,
},
["[DNT] Armored Dog Dissolve In"] = {
367790,
},
["Fototronikapparataufwertung"] = {
367791,
},
["Schnellzugfilmholster"] = {
367793,
},
["Glücksstein"] = {
367794,
},
["Wächterin der Jägerin"] = {
367800,
},
["Pulsierender Kluftsplitter"] = {
367802,
368747,
368775,
},
["Truhe mit erhaltenen Schätzen"] = {
367804,
367805,
},
["[DNT] Summon: Aethas"] = {
367806,
367845,
367856,
},
["Einschlag des Erdbrechers"] = {
367808,
368634,
369068,
369069,
369070,
},
["[DNT] Ping Summons - SE"] = {
367809,
367810,
367812,
},
["[DNT] Maintain Summons: Aethas - SE"] = {
367811,
},
["Under Construction - Preview Visual (JDA)"] = {
367814,
},
["[DNT] Cancel Summons"] = {
367816,
367849,
367860,
368876,
368882,
407722,
414736,
414737,
414738,
},
["RP Scene 009 Trash Event Started Convo"] = {
367817,
},
["[DNT] Ping Ward - SE"] = {
367818,
},
["Blasphemische Existenz"] = {
367819,
387162,
},
["Generic Interact Gold Alpha"] = {
367820,
},
["[DNT] Activating Ward"] = {
367821,
},
["[DNT] Summon: Rommath"] = {
367822,
367846,
367857,
},
["[DNT] Maintain Summons: Rommath - SE"] = {
367823,
},
["RP Scene 009 Trash Event Ended Convo"] = {
367825,
},
["Wilde grüne Kampfschildkröte"] = {
367826,
},
["Rat, Müllraum freigemacht"] = {
367827,
367828,
},
["Absichtliche Verderbnis"] = {
367831,
},
["Waterfall Splash [DNT]"] = {
367833,
385692,
385821,
385826,
386155,
391697,
391702,
391703,
391704,
391706,
},
["Elder Ara Leaves ZM [DNT]"] = {
367834,
},
["Intensitätskern des Rückgewinners"] = {
367835,
367836,
368894,
368932,
},
["Halondrus"] = {
367837,
},
["Visual: Reading [DNT]"] = {
367839,
407662,
1221514,
1251894,
},
["[DNT] Ping Summons - SW"] = {
367842,
367843,
367844,
},
["[DNT] Maintain Summons: Rommath - SW"] = {
367847,
},
["[DNT] Maintain Summons: Aethas - SW"] = {
367848,
},
["[DNT] Ping Ward - SW"] = {
367850,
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
["[DNT] Ping Summons - N"] = {
367853,
367854,
367855,
},
["[DNT] Maintain Summons: Rommath - N"] = {
367858,
},
["[DNT] Maintain Summons: Aethas - N"] = {
367859,
},
["Stabilisierter Elementar"] = {
367861,
},
["[DNT] Ping Ward - N"] = {
367862,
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
373028,
374652,
396912,
1241510,
1241890,
1242099,
1244612,
1279018,
1279059,
1279737,
1281330,
1281380,
1287160,
1287335,
},
["Gepanzerter Belagerungskodo"] = {
367875,
},
["[DNT] TEST LAUNCHER"] = {
367876,
},
["Optionales Reagenz von Zereth Mortis"] = {
367878,
},
["Zudringlicher Gedankenkäfig"] = {
367885,
368785,
},
["Verlagerte E'Xystenz"] = {
367891,
},
["Quell der ephemeren Macht"] = {
367894,
},
["Gefäß der umfangreichen Möglichkeiten"] = {
367898,
},
["[DNT] Side 10 - Pt 1 - Ping Wave Controller"] = {
367899,
},
["Himmlische Infusion"] = {
367907,
1241059,
},
["Restabilized Area (DNT)"] = {
367908,
},
["Resonante Wut"] = {
367910,
367937,
},
["Resonantes Gespinst"] = {
367911,
367938,
},
["Resonanter Panzer"] = {
367912,
367939,
},
["Resonanter Schleim"] = {
367913,
367940,
},
["Resonantes Nachwachsen"] = {
367914,
367941,
},
["Verfall beschwören"] = {
367919,
367920,
367923,
},
["Grimmige Finsternis"] = {
367924,
368645,
369287,
369294,
369318,
},
["Narben der brüderlichen Zwietracht"] = {
367929,
367930,
},
["Ketten der Herrschaft"] = {
367931,
368643,
369045,
},
["Hoffnung des Löwen"] = {
367950,
368689,
},
["Verzweiflung des Überrests"] = {
367951,
368690,
},
["Höchste Singularität"] = {
367952,
368845,
368863,
368865,
},
["Verdrehtes Richturteil"] = {
367953,
369046,
369067,
369071,
369097,
369163,
369165,
369183,
369238,
},
["[DNT] Frisson Fight"] = {
367956,
},
["Bewahrung"] = {
367959,
412889,
},
["Verheerung"] = {
367960,
},
["[DNT] Trigger Berserk"] = {
367964,
},
["Gerüstet"] = {
367965,
367966,
368074,
},
["Ensemble: Kampfwickel der geehrten Valarjar"] = {
367967,
},
["Untamed Verdure Treasure 01 [DNT]"] = {
367969,
},
["Wundersamer Sand"] = {
367971,
367972,
367973,
367977,
367978,
},
["Sicherheitsmaßnahmen überbrücken"] = {
367982,
367983,
},
["Sicherheitsüberbrückung"] = {
367984,
},
["[DNT] On Complete Cover"] = {
367997,
368181,
},
["[DNT] Place Unpowered Keystone Sound"] = {
368008,
},
["Einführung des Kerkermeisters, Quest abschließen"] = {
368009,
},
["Finale des Kerkermeisters, Quest abschließen"] = {
368010,
},
["Anduins Finale, Quest abschließen"] = {
368011,
},
["Lache aufgeblähter Fäulnis"] = {
368014,
368015,
},
["Bestraferminenniederschlag"] = {
368017,
},
["Summon Vombata"] = {
368018,
368073,
},
["Kinetische Resonanz"] = {
368024,
368062,
},
["Zerschlagende Resonanz"] = {
368025,
368061,
368441,
},
["Pocopoc Ride Vehicle"] = {
368026,
},
["Despawn Summoned Vehicle"] = {
368028,
},
["Hüpfender Bufonid"] = {
368029,
368030,
},
["Proviswachs"] = {
368038,
},
["Relikt Vy"] = {
368040,
},
["[DNT] Ping Console"] = {
368041,
},
["Brutsäcke"] = {
368042,
368043,
368044,
},
["Infizierte Pusteln"] = {
368045,
},
["Kosmisches Netz"] = {
368047,
},
["Relikt Wo"] = {
368049,
},
["Automaintegration"] = {
368050,
},
["Kosmische Spinnweben"] = {
368052,
},
["Relikt Urh"] = {
368053,
},
["[DNT] Console A"] = {
368055,
},
["[DNT] Console B"] = {
368056,
},
["[DNT] Console C"] = {
368057,
},
["[DNT] Console D"] = {
368058,
},
["[DNT] Console E"] = {
368059,
},
["Automa konstruieren"] = {
368064,
368160,
},
["Vy-Automa konstruieren"] = {
368065,
},
["Urh-Automa konstruieren"] = {
368066,
},
["Wo-Automa konstruieren"] = {
368067,
},
["Firims Probenbehälter"] = {
368068,
},
["Bewahrung oder Verheerung"] = {
368072,
},
["Treibendes Feld"] = {
368078,
},
["Beschleunigendes Feld"] = {
368079,
},
["Dunkler Quasar"] = {
368080,
368082,
368084,
368393,
368461,
368462,
368467,
368468,
368469,
368470,
368471,
368472,
368473,
368474,
368475,
1279420,
1279436,
1281484,
1282469,
1282470,
1285559,
1285560,
1285561,
},
["Siechen"] = {
368081,
373753,
396102,
413712,
},
["Ermüdendes Brüllen"] = {
368085,
},
["Firim Versuchsobjektbehälter"] = {
368086,
368088,
368107,
368108,
368109,
368110,
368111,
368112,
368113,
368114,
368116,
368118,
368121,
},
["Play RTC: Traitors! [DNT]"] = {
368102,
},
["Beschleunigungsfeld"] = {
368103,
368104,
},
["Riesige Seuchenschlundratte"] = {
368105,
},
["Relikt Vy (A) beschwören"] = {
368106,
369306,
},
["Relikt Wo (B) beschwören"] = {
368115,
369307,
},
["Relikt Urh (C) beschwören"] = {
368117,
369308,
},
["Play RTC: Firing Squad [DNT]"] = {
368119,
},
["Kill Credit / Teleport for Firing Squad [DNT]"] = {
368120,
},
["[DNT] Orb Visual"] = {
368122,
386913,
389589,
1233624,
},
["Quest Complete: Camera (JDA)"] = {
368123,
},
["Gepanzerter goldener Pterrordax"] = {
368126,
},
["Kolossale gespenstergebundene Schlundratte"] = {
368128,
},
["Kill Credit / Teleport for Exploding Through [DNT]"] = {
368131,
},
["[DNT] Ping Wave Controller - W1 Start Ping"] = {
368132,
},
["Play RTC: Exploding Through [DNT]"] = {
368133,
},
["Beschwörung aufrechterhalten: Die verlorenen Wikinger: Wikinger beschwören"] = {
368135,
},
["[DNT] Ping Wave Controller - Side 10 - Wave Reset Ping"] = {
368137,
},
["[DNT] Side 10 - Pt 2 - Ping Wave Controller"] = {
368138,
},
["Bogenaura"] = {
368139,
},
["[DNT] Ping Wave Controller - W2 Start Ping"] = {
368140,
},
["[DNT] Beetle Enhancement"] = {
368141,
},
["[DNT] Side 10 - Pt 3 - Ping Wave Controller"] = {
368142,
},
["[DNT] Ping Wave Controller - W3 Start Ping"] = {
368143,
},
["[DNT] Ongoing Wave Aura"] = {
368144,
},
["Play RTC: Schnottz So Fast [DNT]"] = {
368148,
},
["Play RTC: Tailgunner! [DNT]"] = {
368150,
},
["[DNT] Ping Wave Controller - W3 Complete Ping"] = {
368151,
},
["[DNT] Reset Teleport"] = {
368152,
},
["Tailgunner! Plane Section [DNT]"] = {
368154,
},
["Zerethaufseher"] = {
368158,
},
["Wo-Tarnfeld"] = {
368162,
368244,
370448,
},
["Klebriges Toxin"] = {
368163,
368191,
},
["[DNT] Finish Line"] = {
368164,
},
["[DNT] Summon Chest Cover"] = {
368165,
406424,
},
["Geladenes Sperrfeuer"] = {
368166,
368167,
368168,
368169,
433861,
},
["Abwehrdrohne"] = {
368170,
},
["Trank untersuchen"] = {
368173,
},
["Verteidigungsfeger"] = {
368175,
368177,
},
["[DNT] Racing Bell"] = {
368179,
},
["Fragmente abbrechen"] = {
368180,
},
["Vy-Verstärkungsprotokoll"] = {
368183,
},
["Wo-Regenerationsmuster"] = {
368184,
},
["[DNT] Conditioned Vis"] = {
368185,
},
["Play RTC: Fall of Neferset City [DNT]"] = {
368189,
},
["Teleport for Fall of Neferset City [DNT]"] = {
368190,
},
["Play RTC: Harrison Jones and the Temple of Uldum [DNT]"] = {
368201,
},
["Teleport for Harrison Jones and the Temple of Uldum [DNT]"] = {
368202,
},
["Fehlende Rüstung"] = {
368204,
},
["Ei zerschlagen!"] = {
368214,
},
["[DNT] Goodbye"] = {
368217,
},
["Entstellte Weltenfresser töten"] = {
368222,
368227,
},
["Ensemble: Birkenwickel aus dem Alptraum des Erzdruiden"] = {
368236,
1218925,
},
["Relikte beschwören"] = {
368237,
368628,
369305,
},
["Entschlüsselte Chiffre Urh"] = {
368239,
},
["Entschlüsselte Chiffre Vy"] = {
368240,
368495,
368496,
368499,
},
["Entschlüsselte Chiffre Wo"] = {
368241,
},
["Locked"] = {
368242,
},
["Resonanter Kampfrausch"] = {
368245,
},
["Zerschmetterte Trümmer"] = {
368246,
368247,
369803,
},
["Ensemble: Ornat der schlummernden Caldera"] = {
368248,
},
["Ensemble: Knochen des Blutjägers"] = {
368249,
},
["Ensemble: Kleidung des säbelrasselnden Bukaniers"] = {
368250,
},
["[DNT] Ceremony"] = {
368252,
368266,
375610,
},
["Magische Ausgräber werfen"] = {
368253,
},
["[DNT] Cancel Ceremony"] = {
368254,
},
["Turbogangkern"] = {
368255,
},
["Magische Ausgrabung"] = {
368256,
382012,
},
["Ewigkeitsturbogang"] = {
368257,
368529,
368530,
369266,
},
["Krone hinzufügen"] = {
368258,
},
["Kreatur anpingen"] = {
368260,
},
["Relikthüter"] = {
368268,
369304,
},
["[DNT] Waiting for Ch 01 RP to end"] = {
368269,
},
["Ensemble: Blutroter Zierrat des Wanderers"] = {
368270,
},
["[DNT] Screechflight Egg Omni-Channeling"] = {
368271,
},
["Ensemble: Blutrote Kluft des Vagabunden"] = {
368272,
},
["Gnollmonarchen beschwören und aufrechterhalten, nicht auf Reittier"] = {
368274,
},
["Verbindende Heilungen"] = {
368275,
},
["Handvoll mysteriöser Früchte"] = {
368278,
368281,
368284,
368290,
368291,
368300,
368302,
},
["Gnollmonarchen beschwören, nicht auf Reittier"] = {
368279,
},
["Entweihungsbarriere"] = {
368282,
},
["Gnollmonarchen entlassen"] = {
368285,
},
["Toxische Falle"] = {
368286,
368287,
368296,
368297,
368299,
},
["Unterhaltung mit Schuppenkommandantin Viridia"] = {
368293,
},
["Aufgeladener Wächter"] = {
368295,
},
["Ensemble: Kampfplatte der geehrten Valarjar"] = {
368301,
},
["Gnollmonarchen beschwören, auf Reittier"] = {
368303,
},
["Gnollmonarchen beschwören und aufrechterhalten, auf Reittier"] = {
368304,
},
["Ensemble: Schneeweißer Zierrat des Wanderers"] = {
368305,
},
["Ensemble: Schneeweiße Kluft des Vagabunden"] = {
368306,
},
["Ensemble: Kleidung des verwegenen Bukaniers"] = {
368307,
439634,
},
["EIPLOSION aktivieren"] = {
368309,
368311,
368795,
},
["[DNT] Cancel Q5 Convos"] = {
368310,
},
["Arsenal: Rubinrote Teufelsfeuerwaffen"] = {
368312,
},
["[DNT] Mark Complete"] = {
368313,
430502,
},
["Butterblume"] = {
368314,
},
["Verseuchter Automakern"] = {
368316,
},
["To'no ist in der Nähe"] = {
368317,
},
["To'no beschwören"] = {
368318,
},
["Vine-Choked Protector Ping (DNT)"] = {
368319,
},
["Leichte Säurepfütze"] = {
368321,
},
["Liednoten"] = {
368323,
},
["Schlüsselsteinaffix hinzufügen: Verschlüsselt"] = {
368328,
},
["Reitschleim beschwören und aufrechterhalten"] = {
368330,
},
["Reitschleim beschwören"] = {
368331,
},
["Anduin Achievement Spawn Cosmetics"] = {
368333,
},
["Schmerzhafte Erinnerung"] = {
368335,
432892,
},
["[DNT] Wombat Enhancement"] = {
368336,
},
["[DNT] Snail Enhancement"] = {
368337,
},
["[DNT] Elemental Enhancement"] = {
368338,
},
["[DNT] Spider Enhancement"] = {
368339,
},
["Von Gespinst umschlungen"] = {
368340,
},
["Von Gespinst vergiftet"] = {
368341,
},
["Geomentarnachwachsen"] = {
368342,
},
["Zerspringen des Geomentarnachwachsens"] = {
368343,
},
["Gefahren aufspüren"] = {
368344,
368345,
},
["Omegaglyphen"] = {
368346,
},
["Omegaglyphe"] = {
368347,
368348,
368349,
368350,
368351,
368352,
368353,
368354,
368358,
},
["Omegadetonation"] = {
368355,
368356,
368357,
368359,
368360,
368361,
368362,
},
["Set Floor Layout Open"] = {
368367,
},
["[DNT] Inside Decloaker Area"] = {
368369,
},
["[DNT] Grunt Glitch"] = {
368372,
},
["Einhüllender Hunger"] = {
368373,
368374,
},
["Verschlungener Boden"] = {
368378,
},
["Elementerfüllt"] = {
368380,
400655,
400656,
},
["[DNT] Ability 00 - Periodic"] = {
368382,
373142,
375432,
375537,
377784,
378045,
378135,
378931,
},
["P2-Gesundheitsauslöser abbrechen"] = {
368384,
},
["P3-Gesundheitsauslöser abbrechen"] = {
368385,
},
["Lehren der Ältesten"] = {
368389,
},
["Quellenritualbeginn"] = {
368390,
},
["Quellenritualende"] = {
368391,
},
["Durchbohrende Stöße"] = {
368402,
},
["[DND] Spawn Visual State 00"] = {
368404,
373134,
374962,
375498,
},
["Letzte Augenblicke"] = {
368410,
},
["Honigwurf"] = {
368411,
},
["Zeit der Not"] = {
368412,
368415,
368435,
},
["Fleischwurf"] = {
368414,
384415,
384416,
},
["Stoffwurf"] = {
368417,
},
["[DNT] Proc On Combat"] = {
368419,
373136,
374981,
375534,
377775,
378044,
378133,
378930,
},
["Protofleischwurf"] = {
368421,
},
["Kuchenwurf"] = {
368422,
},
["Melonenwurf"] = {
368425,
},
["[DND] Area Trigger Visual"] = {
368426,
373132,
373890,
},
["[DNT] Turn Valve Sound"] = {
368427,
},
["Ressourcen wiederherstellen"] = {
368436,
368438,
},
["Kosmische Gezeiten"] = {
368440,
368445,
368446,
368447,
368448,
368449,
},
["Rituelle Infusion"] = {
368442,
},
["Dimensionszwilling"] = {
368450,
},
["Wächterbollwerk"] = {
368457,
368458,
},
["Wächterangriff"] = {
368459,
368460,
},
["Verbannungsprotokoll"] = {
368478,
},
["Q4 Start RP Conversation [DNT]"] = {
368479,
},
["[DNT] Proc On Death"] = {
368480,
373175,
374977,
375524,
377777,
378050,
378138,
378936,
},
["Kosmetisch - Kanalisierung"] = {
368481,
},
["[DNT] Proc On Death Effect"] = {
368482,
373176,
374983,
375527,
376416,
376423,
376424,
376425,
377792,
378052,
378140,
378942,
},
["Jaina zerstört die Vorhut"] = {
368489,
368490,
},
["Karaffe des unangezapften Potentials"] = {
368491,
},
["Urh-Wiederherstellung"] = {
368494,
},
["Einlagern"] = {
368498,
},
["Raptoraruf"] = {
368502,
368504,
},
["Gnollmonarchen entlassen, auf Reittier"] = {
368505,
},
["Tödliche Bö"] = {
368506,
},
["Monarch beschwört Reitschleim"] = {
368975,
},
["[DNT] Spell Ping - Lure Matriarch Conversation Over"] = {
368508,
},
["Wut des Ersten"] = {
368511,
},
["Stachelwirbel"] = {
368522,
368523,
},
["Arbeiterinnen rufen"] = {
368528,
},
["Quest überspringen, Flugknotenpunkt für Anduin aktivieren"] = {
368531,
},
["Thrall zerstört die Vorhut"] = {
368532,
368533,
},
["Sylvanas zerstört die Vorhut"] = {
368534,
368535,
},
["Uther zerstört die Vorhut"] = {
368536,
368537,
},
["Bolvar zerstört die Vorhut"] = {
368538,
368539,
},
["Göttliche Rüstung"] = {
368548,
368549,
368550,
},
["Griff der Banshee"] = {
368551,
368552,
368553,
},
["Reitschleim entlassen"] = {
368554,
},
["[DNT] Unleashed"] = {
368555,
},
["Generic RP Spell"] = {
368556,
368762,
369082,
369083,
369095,
369096,
369206,
369209,
369211,
369213,
369246,
369249,
369250,
369251,
369311,
369312,
369447,
369450,
369676,
369678,
369692,
},
["Chiffre gewähren"] = {
368557,
368558,
},
["Teleport: Griff der Herrschaft"] = {
368563,
},
["Dunkles Bombardement"] = {
368567,
368568,
368569,
},
["Spielercharakter und Monarchen auf Fahrzeug platzieren"] = {
368571,
},
["Verschlingende Helix"] = {
368572,
368608,
368617,
},
["[DNT] Complete Teleport"] = {
368574,
},
["Generic Trash Ability"] = {
368576,
},
["[DNT] Changed Color"] = {
368577,
368578,
368579,
},
["Schocklichtexplosion"] = {
368580,
368582,
368584,
},
["Reitschleimquest aufgeben"] = {
368581,
},
["Duft der Seelen"] = {
368585,
368725,
},
["[DNT] Kick Ready"] = {
368586,
368594,
},
["Tollwütiger Verschlingerbiss"] = {
368587,
},
["[DNT] Hold Tight Ready"] = {
368595,
},
["[DNT] Command Ready"] = {
368596,
},
["[DNT] Pull the Reins Ready"] = {
368597,
},
["[DNT] Reins Ready"] = {
368598,
},
["Schlundgebundener Unterbrecher"] = {
368600,
},
["Huschender Knabberer"] = {
368602,
},
["[DNT] Side 10 - Matriarch Lure Convo Over"] = {
368603,
},
["Mittlere Säurepfütze"] = {
368604,
},
["Schwere Säurepfütze"] = {
368605,
},
["Geführte Flugtour!"] = {
368606,
},
["Schocklichtpylon"] = {
368607,
},
["[DNT] Side 10 - Abandon Event"] = {
368609,
},
["Owen Debug"] = {
368611,
},
["[DND] Ride Vehicle Immunities"] = {
368618,
},
["Todesfressergift"] = {
368619,
},
["Anmut der Ersten"] = {
368622,
},
["[DNT] Kill Credit: Incense Placed"] = {
368625,
},
["Geschmuggelte Relikte"] = {
368627,
},
["[DNT] Tracking Aura"] = {
368629,
374423,
},
["[DNT] Burning Incense"] = {
368630,
},
["Schockerscheinung"] = {
368631,
},
["Die erste Rune"] = {
368635,
368850,
},
["Die zweite Rune"] = {
368636,
},
["Die dritte Rune"] = {
368637,
},
["Die vierte Rune"] = {
368638,
368639,
},
["Die letzte Rune"] = {
368641,
368642,
},
["Erhaltenes Schwert"] = {
368649,
368657,
},
["Erhaltene Axt"] = {
368650,
368656,
},
["Erhaltener Streitkolben"] = {
368652,
368655,
},
["Erhaltener Zauberstab"] = {
368653,
368654,
},
["Zu Krev'rel teleportieren"] = {
368658,
},
["Mausoleumschultermodul"] = {
368663,
},
["Mausoleumbrustmodul"] = {
368664,
},
["Mausoleumhelmmodul"] = {
368665,
},
["Mausoleumbeinmodul"] = {
368666,
},
["Mausoleumhandmodul"] = {
368667,
},
["Gnollmonarchen zum Abgeben schicken"] = {
368680,
},
["Ephemera"] = {
368682,
368683,
369502,
},
["Gunst der Ewigen"] = {
368687,
368688,
},
["Gabe des bevorstehenden Winters"] = {
368693,
368698,
},
["Gabe des göttlichen Befehls"] = {
368694,
368699,
369185,
},
["Gabe der geernteten Hoffnung"] = {
368695,
368701,
},
["Gabe des sicheren Siegs"] = {
368696,
369186,
369187,
369188,
},
["Gabe des Untergangs"] = {
368697,
368702,
369196,
},
["[DNT] Cover Events"] = {
368719,
1293821,
1298529,
1302349,
1312660,
},
["[DNT] Loot Yugosa's Horn Signet"] = {
368721,
},
["Protogeschmiedete Verteidigung"] = {
368722,
},
["[DNT] Congress Begun"] = {
368728,
},
["[DNT] Cancel Congress"] = {
368729,
369494,
},
["[DNT] Congress Continued"] = {
368733,
},
["Brodelnder Zorn"] = {
368734,
1270547,
},
["Harmonische Ausrichtung"] = {
368738,
},
["Melodische Ausrichtung"] = {
368740,
},
["Federführende Kreischerschwarmverkleidung"] = {
368743,
},
["Eindämmungsbehältnis"] = {
368749,
368870,
},
["Dissonanzkaskade"] = {
368750,
},
["Cornered Credit"] = {
368761,
},
["[DNT] Quest Started"] = {
368769,
368770,
422462,
},
["[DNT] Cancel All Summons"] = {
368773,
407545,
},
["OMS [DNT]"] = {
368778,
},
["Nach Brill zurückkehren"] = {
368788,
},
["Nichtantritt"] = {
368798,
462609,
1311694,
},
["[DNT] Block Test Phys/Melee"] = {
368799,
},
["Speakeasy Exclusion Aura"] = {
368803,
},
["Cancel Summon: Magical Runestag Construct (taxi)"] = {
368805,
},
["Cancel Tourguide [DNT]"] = {
368806,
},
["Geplünderte Barriere"] = {
368810,
},
["[DNT] Clear Auras on Transition"] = {
368817,
},
["Kollabierendes Partikel"] = {
368818,
368819,
368820,
},
["Lichtsplitterecho"] = {
368821,
},
["Mailroom / Market RP Visibility Aura [DNT]"] = {
368825,
},
["[DNT] DC Formed"] = {
368829,
369243,
369244,
},
["Schwere Flügelschläge"] = {
368838,
},
["Rast"] = {
368841,
},
["Befreiungsprotokoll"] = {
368846,
},
["Waffe, kosmetisch"] = {
368851,
},
["Ping Children"] = {
368852,
},
["Dialogue - Decay Warning"] = {
368862,
},
["[DNT] Shield of Faith"] = {
368864,
},
["[DNT] Cancel Choking Gas"] = {
368869,
},
["Reine Probe sammeln"] = {
368874,
368875,
},
["[DNT] Periodic Drop"] = {
368888,
},
["Verbannungsexplosion"] = {
368890,
},
["Genesisrelikt"] = {
368891,
368900,
},
["Schlängelnder Kriecherdrache"] = {
368893,
},
["Hüllentransformation"] = {
368895,
},
["Erneuerter Protodrache"] = {
368896,
},
["[DNT] Periodic Shadowbolt"] = {
368898,
},
["Windgeborener Velocidrache"] = {
368899,
},
["Klippenwilddrache"] = {
368901,
},
["[DNT] On Final Boss"] = {
368902,
},
["Stampferladung"] = {
368906,
},
["Relikte schmuggeln"] = {
368909,
},
["Reliktvorrat"] = {
368911,
},
["[DNT] Tuskarr Wear Glasses"] = {
368916,
},
["Set Floor Layout P2 [DNT]"] = {
368919,
},
["Altered Form [DNT]"] = {
368922,
},
["Opening Trapdoor Warning [DNT]"] = {
368923,
},
["Boss Despawn Aura [DNT]"] = {
368926,
368928,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath"] = {
368927,
},
["Schattenfeuersbrunst"] = {
368930,
368931,
},
["Gnollhinterhaltseffekt"] = {
368935,
},
["Energetisierung durch 'Endloser Runenwalzer'"] = {
368938,
},
["Das Siegel brechen"] = {
368944,
368945,
368946,
368947,
368948,
368949,
},
["[DNT] Pickup Area Trigger"] = {
368953,
},
["Erdbrecherladung"] = {
368955,
},
["Unstete Ladungen"] = {
368957,
},
["Ladungsdetonation"] = {
368958,
370131,
370380,
},
["Ladungskontakt"] = {
368961,
},
["Allgemeine Fahrzeugaura, Sitzplatz 1"] = {
368971,
},
["Monarch sitzt auf"] = {
368974,
},
["Willensstärke abbrechen"] = {
368978,
},
["Spielercharakter zwingen, das Fahrzeug zu verlassen"] = {
368979,
},
["Magmablitz"] = {
368984,
424087,
425054,
464363,
464364,
464365,
},
["Anduins Fortschrittsaura"] = {
368992,
},
["Anduins Fortschrittsauslöser"] = {
368993,
},
["Steuerung"] = {
368997,
368998,
370238,
372551,
372763,
372764,
373019,
373021,
1215880,
1255297,
},
["Ayasanth beschwören"] = {
369007,
},
["Alluss beschwören"] = {
369009,
369010,
},
["Fisch gesammelt"] = {
369014,
},
["Festmahl beiwohnen"] = {
369015,
},
["[DNT] Splash"] = {
369021,
369023,
369024,
375860,
392952,
},
["Hitzemotor"] = {
369026,
369029,
},
["[DNT] Absorb"] = {
369030,
},
["Geheiligte Barriere"] = {
369031,
},
["Mahlzeit der Tuskarr"] = {
369032,
},
["Hüter aktivieren"] = {
369033,
369034,
369035,
},
["Seitenboss"] = {
369037,
},
["Titanischer Schutz"] = {
369038,
},
["[TBD] Shield Removal"] = {
369040,
},
["[DNT] Ping Alluss"] = {
369047,
369126,
},
["Sucherflamme"] = {
369048,
369049,
369052,
369053,
},
["Stein schleudern"] = {
369055,
394948,
450180,
},
["Sengender Knall"] = {
369061,
369062,
369200,
},
["Dialogue - Decay Okay Now"] = {
369065,
},
["[DNT] Despawn Walk of Faith"] = {
369085,
},
["[DNT] Walk of Faith"] = {
369086,
369469,
},
["[DNT] Collect Pure Sample"] = {
369092,
},
["[DNT] Destroy Yugosa's Bloody Journal Page"] = {
369104,
},
["Infusionsdiffusion"] = {
369106,
},
["Set Health (Random 40%-60%)"] = {
369109,
},
["Fledermausreiter rufen"] = {
369111,
369112,
},
["[DNT] Called"] = {
369113,
},
["Kosmetisch - Ziel"] = {
369127,
},
["Winde des Schicksals"] = {
369130,
369139,
369155,
},
["Kill Count Advancement [DNT]"] = {
369131,
},
["Aura Test [DNT]"] = {
369136,
},
["Convo Starter [DNT]"] = {
369137,
373622,
},
["Irdenes Bollwerk"] = {
369151,
369176,
407097,
407098,
},
["Geheimnisvolle Stimme"] = {
369152,
369153,
369154,
},
["Getränk"] = {
369161,
369162,
428659,
1291949,
1291950,
1291951,
1291952,
1291953,
1291954,
1291955,
1300125,
},
["[DNT] Final"] = {
369172,
},
["[DNT] Teleport Check"] = {
369173,
375100,
417265,
434234,
437209,
457449,
1231794,
1282068,
},
["[DNT] Flight Over"] = {
369174,
375219,
},
["Schatzkarte erschaffen"] = {
369177,
375917,
375923,
375927,
},
["Hüter verwandeln"] = {
369179,
},
["Debug banner"] = {
369192,
},
["Heilung der Erde"] = {
369193,
1218080,
},
["Dragonflight (Temp)"] = {
369195,
},
["Gluteruption"] = {
369199,
1275845,
1275846,
1275851,
},
["Zeitteleport in die Zukunft der Primalisten"] = {
369203,
},
["Planetenknackerstrahl"] = {
369207,
369208,
369210,
370132,
},
["Azeroth Starter Aura (DNT)"] = {
369231,
},
["Demoralisierendes Heulen"] = {
369232,
369750,
},
["Rain - Light"] = {
369237,
},
["Todeswut"] = {
369241,
},
["Broker City Intro RP Conversation [DNT]"] = {
369252,
},
["Belagerungsarmbrustschütze"] = {
369257,
369261,
369265,
369267,
369269,
},
["Besudeltes Relikt"] = {
369258,
},
["Armbrustmunition tragen"] = {
369262,
409375,
},
["Renown Level Up"] = {
369270,
},
["Anlegen der Gnolllanze erzwingen"] = {
369274,
},
["[TEST] Summon Test Vehicle Pt. 1"] = {
369275,
},
["[TEST] Summon Test Vehicle Pt. 2"] = {
369276,
},
["Essenz des Erwachens"] = {
369277,
369302,
},
["Wicked Star"] = {
369280,
},
["[DNT] Bronze Dragon Return Home START Aura"] = {
369281,
},
["Summon Bronze Dragon Spell U.I."] = {
369283,
},
["Bronzedrachen beschwören, zurücksetzen"] = {
369284,
},
["Bronze Dragon End Aura - Return Home START Aura"] = {
369290,
},
["Obsidianschemenschwinge rufen"] = {
369293,
},
["Gnollhinterhalt, Teil 2"] = {
369295,
},
["Obsidianschemenschwinge"] = {
369296,
},
["Reitet auf mir"] = {
369313,
369314,
},
["Anduin Progression Aura"] = {
369317,
369885,
},
["Summon Bronze Dragon, Reset Auras"] = {
369319,
},
["Schaf klonen"] = {
369320,
382471,
},
["Obsidianflamme"] = {
369332,
},
["Schafabgrenzung"] = {
369333,
383172,
},
["Anims: MountFlight Anims = Run"] = {
369334,
},
["Zerklüftendes Schmettern"] = {
369335,
388310,
392364,
392365,
1259111,
1259112,
1259115,
},
["Zeitsicherheitsblase"] = {
369342,
},
["Größtenteils eingefroren"] = {
369343,
},
["Ping Sheep for Finish"] = {
369344,
},
["[DNT] Temporal Destabilizing Beam"] = {
369345,
383521,
},
["Fass beschwören und aufrechterhalten"] = {
369355,
},
["Fass freigeben"] = {
369356,
},
["[DNT] Ghostly Effect"] = {
369357,
},
["Windstoßatem"] = {
369359,
369506,
},
["Guten Jungen beschwören"] = {
369360,
373763,
},
["Zeitziehen abgeschlossen"] = {
369361,
373315,
},
["Aus Zeitblase ziehen"] = {
369362,
},
["Urzeitlicher Blitz"] = {
369364,
369442,
1218118,
},
["In Stein gefangen"] = {
369366,
441779,
},
["Anduin Kneel Pose [DNT]"] = {
369367,
},
["Zeitblase verlassen"] = {
369369,
},
["Auge der Unendlichkeit"] = {
369375,
397565,
411165,
},
["Anhaltender Schleier des Verbannten"] = {
369379,
369380,
},
["JAG Test Spell"] = {
369384,
},
["Channel: Work With Hammer [DNT]"] = {
369391,
376714,
},
["Winde von Ohn'ahra"] = {
369392,
369393,
381996,
381998,
1215021,
},
["Orkaninkarnation"] = {
369394,
},
["Channel: Lava Ball (With Pool) [DNT]"] = {
369395,
},
["Irdener Schutz"] = {
369400,
375270,
375273,
375276,
451274,
},
["Last der Verantwortung"] = {
369402,
},
["Schatzkarte: Ebenen von Ohn'ahra"] = {
369403,
378946,
379035,
},
["[DNT] LOS Plane"] = {
369413,
},
["Jägerhort"] = {
369414,
},
["Zeitverlangsamungskristalle"] = {
369436,
},
["Jade, der strahlende Hellseher"] = {
369451,
},
["Kampfverbunden"] = {
369452,
369453,
369454,
},
["Low Health Warning for Living Flame [DNT]"] = {
369460,
369461,
},
["[DNT] Water Spout"] = {
369462,
1213440,
},
["[DNT] Kill Credit - Tart Purchased"] = {
369467,
},
["[DNT] Conversation Start Spell"] = {
369468,
1293594,
1293666,
1293667,
1293668,
1293669,
},
["Erde formen"] = {
369470,
369471,
371471,
392685,
},
["[DNT] Display Aura Spell - Wish Luck"] = {
369472,
},
["List des Gerölls"] = {
369473,
},
["[DNT] Non Display Aura Spell"] = {
369474,
},
["[DNT] Combo Spell - Kill Credit Sootscale + Talk to Nora"] = {
369475,
},
["Amalgam des Zorns"] = {
369476,
},
["Andante Taxi, Reset"] = {
369479,
},
["Himmelblauer Sumpfhüpfer"] = {
369480,
},
["Andante Taxi, Reset - No Teleport"] = {
369482,
},
["[DNT] Left Walk of Faith"] = {
369485,
},
["Gegenritual, Stufendesintegration"] = {
369486,
},
["Drachen desintegrieren"] = {
369487,
},
["Summon Andante Taxi Pt. 2"] = {
369489,
},
["Summon Andante Taxi Pt. 1"] = {
369490,
},
["Absitzen und alle Gestaltwandlungen abbrechen"] = {
369493,
1246763,
1271314,
},
["Feueratemsinfusion"] = {
369495,
},
["Schwarzschuppen"] = {
369498,
},
["Schöpfungsfunke"] = {
369505,
370382,
370475,
370487,
370581,
371839,
375050,
375051,
},
["Cosmetic - Chef's Hat visual for Tuskarr"] = {
369507,
},
["Rettungsfallschirm des Kletterers"] = {
369509,
},
["Channel: Wind to Target [DNT]"] = {
369510,
374236,
374239,
374307,
385946,
426126,
},
["Karawanengesundheit"] = {
369513,
369522,
},
["Schwarzdrachen beschwören"] = {
369515,
369669,
},
["Runenkontrolle"] = {
369517,
369518,
},
["Lavarüstung"] = {
369523,
},
["Zuschnappen lassen"] = {
369524,
},
["Climber's Emergency Parachute [DNT]"] = {
369527,
},
["Transferieren"] = {
369539,
397846,
},
["Energy Form"] = {
369540,
},
["[DNT] Totem Visuals"] = {
369542,
},
["Magie modifizieren"] = {
369545,
},
["Sparring Aura: Attack1H/CombatAbility1HBig01 [DNT]"] = {
369547,
},
["Kochmütze hinzufügen"] = {
369551,
},
["Schwarzkrallenmarkierung"] = {
369552,
369553,
369559,
},
["Sparring Aura: Attack1H [DNT]"] = {
369555,
369588,
1242739,
},
["Spottszene mit Kurog Grimmtotem"] = {
369556,
},
["Schwarzkrallenassassine"] = {
369557,
},
["Cancel Beckon Trigger Conversation"] = {
369558,
},
["Conversation Aura: Talk/Question/Flex/Salute [DNT]"] = {
369560,
},
["Ritual im Sturmrisskrater sehen"] = {
369561,
},
["CombatAbility1HBig01>CombatWound [DNT]"] = {
369562,
},
["Talk>Talk [DNT]"] = {
369566,
370694,
392943,
396217,
434092,
449083,
1236769,
},
["Summon Andante Flying Vehicle Pt. 2"] = {
369567,
},
["Summon Andante Flying Vehicle Pt. 1"] = {
369568,
},
["Andante Flying Vehicle, Reset"] = {
369569,
},
["Andante Flying Vehicle, Reset - No Teleport"] = {
369570,
},
["Schwerer Pfeil"] = {
369572,
369573,
369582,
455242,
},
["Bereit zum Werfen"] = {
369578,
369836,
},
["Summon Temporal Mote Pt 2"] = {
369579,
},
["Summon Temporal Mote Pt 1"] = {
369580,
},
["Question>Yes [DNT]"] = {
369583,
434098,
457707,
},
["Question>No [DNT]"] = {
369584,
434101,
457710,
},
["Flex>Cheer [DNT]"] = {
369585,
},
["Salute>Salute [DNT]"] = {
369586,
},
["Roar>Applaud [DNT]"] = {
369587,
},
["Attack2H>CombatWound"] = {
369589,
},
["Sparring Aura: Attack2H [DNT]"] = {
369590,
},
["Summon Giant Temporal Mote Pt 2"] = {
369591,
},
["Summon Giant Temporal Mote Pt 1"] = {
369592,
},
["[DNT] Tuskarr Kid Fishing"] = {
369593,
},
["Conversation Aura: Talk/Point/Roar/Salute/Cheer [DNT]"] = {
369596,
},
["Verteidigendes Bollwerk"] = {
369597,
369601,
369602,
369603,
},
["Roar>Roar [DNT]"] = {
369598,
449085,
},
["Point>Talk [DNT]"] = {
369599,
434095,
449086,
},
["Cheer>Cheer [DNT]"] = {
369600,
434102,
},
["[DNT] Murloc Time Mote Ping"] = {
369604,
},
["Erschütterndes Erdbeben"] = {
369610,
},
["Conversation Aura: Talk/Point/Question/Showoff(FIRE) [DNT]"] = {
369612,
},
["Showoff(Fire)>Applaud [DNT]"] = {
369613,
1300545,
},
["Temporal Mote Destroy"] = {
369614,
},
["Totem des Bebens"] = {
369615,
369618,
369700,
382302,
382303,
382306,
},
["BVID"] = {
369616,
},
["Große Zeitexplosion"] = {
369621,
},
["Giant Temporal Mote Loot"] = {
369624,
},
["Talk>Talk (Nearest Friendly Humanoid) [DNT]"] = {
369627,
},
["Verwundete Wache"] = {
369629,
},
["Channel: Show-Off (Air) [DNT]"] = {
369633,
},
["Channel: Show-Off (Ice) [DNT]"] = {
369635,
},
["Showoff(Air)>Applaud [DNT]"] = {
369636,
},
["Conversation Aura: Talk/Point/Question/Showoff(AIR) [DNT]"] = {
369637,
},
["Showoff(Earth)>Applaud [DNT]"] = {
369638,
},
["Conversation Aura: Talk/Point/Question/Showoff(EARTH) [DNT]"] = {
369639,
385957,
},
["Showoff(Ice)>Applaud [DNT]"] = {
369640,
},
["Conversation Aura: Talk/Point/Question/Showoff(ICE) [DNT]"] = {
369641,
},
["Showoff(Lava)>Applaud [DNT]"] = {
369642,
},
["Conversation Aura: Talk/Point/Question/Showoff(LAVA) [DNT]"] = {
369643,
},
["Showoff(Lightning)>Applaud [DNT]"] = {
369644,
},
["Conversation Aura: Talk/Point/Question/Showoff(STORM) [DNT]"] = {
369645,
},
["Showoff(Water)>Applaud [DNT]"] = {
369646,
},
["Conversation Aura: Talk/Point/Question/Showoff(WATER) [DNT]"] = {
369647,
},
["Grimmheul"] = {
369666,
},
["Abprallender Schild"] = {
369677,
},
["Geschmolzene Spur"] = {
369685,
369688,
369690,
369710,
385261,
400957,
400958,
456626,
458790,
458793,
},
["Channel: Hold Oar [DNT]"] = {
369689,
},
["[DNT] Jormungar carrying Beaver"] = {
369693,
},
["[DNT] Ping Prey"] = {
369698,
},
["[DNT] Ride Jormungar"] = {
369699,
},
["Schaffurcht"] = {
369701,
369702,
370096,
},
["Question>Exclamation [DNT]"] = {
369704,
457712,
},
["Talk>Exclamation [DNT]"] = {
369705,
457713,
},
["Conversation Aura: Talk/Question/Exclamation [DNT]"] = {
369706,
457704,
},
["Erfahrungstrank"] = {
369707,
},
["Arcane Image: Furbolg [DNT]"] = {
369711,
},
["Create Temporal Mote Pt 2 - Create"] = {
369715,
},
["Create Temporal Mote Pt 1 - AICast"] = {
369716,
},
["[DNT] Jormungar Eating"] = {
369718,
},
["Vorspulen"] = {
369720,
375521,
409039,
409040,
409837,
435474,
},
["Zaras lebende Flamme"] = {
369721,
},
["Chronokristallextrahierung"] = {
369722,
},
["Juwelenbesetzter Onyxwelpling"] = {
369723,
374514,
},
["Read Floating Reliquary Book [DNT]"] = {
369726,
},
["Dracthyr-Einloggen"] = {
369728,
},
["Dracthyr-Einloggen: Unsichtbarkeit"] = {
369729,
},
["Derwischian aufrechterhalten"] = {
369731,
},
["Generic Ping 01"] = {
369732,
},
["Maintain Dervishian Clean Up"] = {
369734,
},
["Objekt aktivieren - Öffnen"] = {
369739,
},
["Objekt aktivieren - Schließen"] = {
369741,
},
["Awaken, Dracthyr OnQuestAbandon"] = {
369744,
},
["Augen schützen"] = {
369745,
370622,
},
["Erneute Stasisinfusion"] = {
369752,
369800,
},
["Kristall platzieren"] = {
369755,
369798,
371553,
1216952,
},
["Teleport to Docks (2s Delay) [DNT]"] = {
369757,
385033,
385649,
386085,
386503,
387209,
387419,
407765,
420682,
421181,
447159,
449633,
449635,
465550,
465553,
1249977,
1290056,
},
["The War Creche - Upper Floor"] = {
369772,
},
["Schwursteinfragment"] = {
369773,
},
["Kriegsgesang"] = {
369776,
369780,
},
["[DNT] Laura Training Timeline"] = {
369778,
},
["Obsidianschmiede"] = {
369783,
371235,
},
["Obsidianschwurstein"] = {
369785,
370043,
378834,
},
["Ping - Boss Victims"] = {
369793,
369795,
},
["Vorräte plündern"] = {
369796,
372166,
},
["Stasisverlust"] = {
369801,
},
["Channel: Arcane (MagReadySpellCast) [DNT]"] = {
369812,
},
["Rachsüchtige Flammen"] = {
369813,
369815,
},
["Vielseitiges Langnetz"] = {
369814,
369816,
},
["Warnung: Gleiten"] = {
369820,
},
["Steinlingschwarm beschwören"] = {
369829,
},
["Von Schwarzdrachen getragen"] = {
369832,
369833,
369837,
376334,
376335,
},
["Channel: Frost [DNT]"] = {
369834,
},
["Vorräte zurückbringen"] = {
369838,
},
["Channel: Frost to Target [DNT]"] = {
369839,
},
["Channel: Frost from Target [DNT]"] = {
369840,
},
["Lost Soul Tracker [DNT]"] = {
369843,
},
["Die Flammen nähren"] = {
369846,
405874,
411288,
411299,
},
["Feueratem abgeschlossen"] = {
369847,
},
["Channel: Scroll Ritual (Frost) [DNT]"] = {
369850,
},
["Heiler gesucht"] = {
369851,
},
["PvP-Rauferei-Quest"] = {
369856,
369857,
},
["Channel: Blizzard [DNT]"] = {
369858,
},
["Donnerpaket"] = {
369859,
},
["Drachenbootüberfall!"] = {
369861,
375072,
375074,
375075,
375076,
375092,
375208,
375313,
375322,
375887,
375924,
396216,
},
["Angry Outburst - anim kit [DNT]"] = {
369862,
},
["Blast"] = {
369863,
},
["Mount Speed Mod: Epic Ground/Underwater Mount"] = {
369869,
},
["Befouled Barrier Success [DNT]"] = {
369871,
},
["Mount Speed Mod: Standard Ground/Underwater Mount"] = {
369872,
},
["Stoßzahnausleger tragen"] = {
369874,
},
["Koordinierter Stoß"] = {
369875,
},
["Shiverweb Queen Death [DNT]"] = {
369886,
},
["[DNT] Tusk Outriggers on Ground"] = {
369888,
},
["Sichtbarkeit 1"] = {
369895,
},
["Anbringen"] = {
369899,
369915,
},
["Lavafalle"] = {
369900,
369946,
},
["Portal: Silbermond"] = {
369902,
438381,
1224058,
1225676,
1248490,
1259194,
1259200,
},
["[DNT] Placed Tusk Outriggers"] = {
369905,
},
["Kraftnexus"] = {
369908,
},
["Natürliche Konvergenz"] = {
369913,
},
["[DNT] Open Dog Cage"] = {
369918,
},
["\"Erwacht, Dracthyr\" starten"] = {
369919,
},
["Beschleunigtes Wachstum"] = {
369920,
},
["Niederbrennen"] = {
369921,
369924,
424836,
424838,
1227580,
1227581,
},
["Schnabelbrennen"] = {
369925,
},
["Grungir Escapes [DNT]"] = {
369926,
},
["Einstürzender Felsbrocken"] = {
369927,
369928,
400303,
400305,
401005,
405414,
1295202,
1295203,
1298313,
1298315,
},
["[DNT] Cypher Guardian Send Event Despawn Wall"] = {
369929,
369934,
},
["[DNT] Cypher Guardian Ensure Cyphers Exist"] = {
369930,
369933,
},
["Exposed Core"] = {
369931,
},
["[DNT] Have Goop"] = {
369937,
369940,
},
["[DNT] Gleamfish Aura"] = {
369944,
},
["Überwuchertes Stampfen"] = {
369951,
},
["Visual Cleanup"] = {
369952,
419558,
},
["[DNT] Ghostly Awakening"] = {
369955,
},
["Relic Keeper"] = {
369964,
370017,
},
["Halsband zurückholen"] = {
369967,
370760,
},
["Im Rennen"] = {
369968,
},
["Cosmetic - Reciting a Spell - Arcane"] = {
369969,
},
["[DND] No Costume"] = {
369970,
},
["Rune of Compulsion [DNT]"] = {
369975,
369976,
369979,
370535,
},
["Ornithologische Medizin"] = {
369991,
},
["Zwergenwut"] = {
369993,
369994,
369995,
375069,
381962,
},
["Rennen vorbei"] = {
369996,
370253,
370254,
370255,
370713,
371205,
371590,
},
["Kohle werfen"] = {
370002,
1257945,
1257946,
1282650,
1282651,
},
["Begleiter der Shikaar"] = {
370006,
},
["Rennen zurücksetzen"] = {
370007,
471915,
},
["Lavaknall"] = {
370009,
370010,
370011,
370012,
370013,
458669,
},
["Al'dalils Gunst"] = {
370015,
370016,
},
["Lapisagos getötet"] = {
370020,
370022,
},
["[DNT] Ancestor RP Kill Credit"] = {
370029,
},
["Kreischerschwarmtoxin"] = {
370035,
},
["[DNT] Red Mist"] = {
370038,
},
["Bücherstapel tragen"] = {
370041,
1271439,
},
["Lapisagos-Intro"] = {
370046,
370064,
},
["Stun"] = {
370052,
},
["Magmaschwall"] = {
370054,
370055,
370056,
412693,
412694,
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
["[DNT] FF3300 Part - Bolts"] = {
370061,
},
["Aura: Carried by Proto-Whelps [DNT]"] = {
370063,
},
["[DNT] Challenge Blacktalon"] = {
370065,
},
["Lost Soul Grace Period Aura [DNT]"] = {
370068,
},
["\"Lapisagoz\" OnAbandon"] = {
370069,
},
["Lapisagoz Dead Phase"] = {
370070,
},
["Ballsportler"] = {
370095,
},
["Teile kombinieren"] = {
370098,
},
["Anker neu positionieren"] = {
370103,
370107,
},
["Waffen augmentieren"] = {
370104,
421355,
},
["Kodethi beschwören"] = {
370111,
},
["Kodethi aufrechterhalten"] = {
370112,
},
["[DNT] Barrel on Back"] = {
370117,
},
["[DNT] Summon Ice Spiders!"] = {
370119,
},
["[DND] JZB Aura Cancel Test"] = {
370120,
},
["[DNT] Screechflight Harpy Egg Carry (With Hands)"] = {
370123,
},
["Remove Stick"] = {
370125,
},
["Alexstrasza"] = {
370126,
},
["[DNT] Red Fur Backpack"] = {
370127,
},
["Bleicher Schild"] = {
370136,
},
["Salamander rufen"] = {
370139,
388975,
},
["Windbeschuss"] = {
370140,
391299,
391300,
391301,
},
["Federn ausrupfen"] = {
370150,
388594,
},
["Uralter Stein"] = {
370152,
},
["Dampfspucker beschwören"] = {
370155,
},
["[DND] Refresh Max Energy"] = {
370157,
},
["Anduin Cleanup [DNT]"] = {
370158,
},
["Cancel Blasphemy [DNT]"] = {
370161,
},
["[DNT] Spirit of Water"] = {
370163,
},
["[DNT] Wind Spirit Visual"] = {
370164,
},
["\"Ei\" werfen"] = {
370167,
},
["[DNT] Screechflight Saucier - Send Event"] = {
370174,
},
["[DNT] Ruriq carrying Blessing"] = {
370177,
},
["[DNT] Toss the Egg - Aura"] = {
370178,
},
["[Daon Test]Ultimatives Kampftraining"] = {
370183,
},
["[DNT] Summon Gorloc Historian"] = {
370184,
},
["Column Collision (DNT)"] = {
370186,
},
["Retreat to Mid"] = {
370193,
},
["[DNT] Death Rage"] = {
370194,
},
["[DNT] Collect Screechflight Pendant"] = {
370195,
},
["[DNT] Throw Screechflight Necklace"] = {
370196,
},
["[DNT] Kill Credit - Screechflight Pendant Active"] = {
370197,
},
["Windwelle"] = {
370198,
},
["[DNT] Cancel - Screechflight Disguises"] = {
370199,
},
["[DNT] Re-Cast On Player - Screechflight Cursewive Disguise"] = {
370203,
},
["Knochen platzieren"] = {
370206,
370227,
374798,
},
["Magmavortex"] = {
370208,
370212,
377963,
},
["[DNT] Gorloc Historian - Create Items"] = {
370213,
},
["[DNT] Cancel Client Scene"] = {
370215,
377818,
377855,
377976,
},
["Fallschirm werfen"] = {
370219,
374817,
},
["Combat Detector{DNT}"] = {
370220,
370221,
},
["[Daon Test]Kampfübungsstein Bestie"] = {
370240,
},
["[Daon Test]Makelloser Elementarkampfstein"] = {
370241,
},
["Cosmetic Race Flag Overhead"] = {
370243,
370394,
},
["Missglückter Trank"] = {
370245,
370248,
370250,
370365,
370366,
371207,
371216,
371222,
},
["RP Scene 0001 Convo"] = {
370258,
471741,
471750,
},
["Durchbohrender Stalagmit"] = {
370259,
},
["Ping - Comment"] = {
370261,
375278,
},
["Brauche Heilung"] = {
370264,
370265,
},
["Sindragosa Appears Cosmetic"] = {
370267,
},
["Feuerschwenken"] = {
370274,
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
["[DND] Cancel Zoom"] = {
370280,
},
["[DND] Zoom 10"] = {
370281,
},
["[DNT] Curious Chest Found!"] = {
370282,
},
["DND Aura Test"] = {
370284,
},
["[DNT] Screechflight Harpy Egg Carry (With Feet)"] = {
370285,
},
["Kill Credit + Conversation Test"] = {
370286,
},
["Kreischerschwarmfessel"] = {
370302,
},
["Kollabierende Armee"] = {
370305,
370328,
370416,
370461,
370502,
386247,
386248,
386266,
},
["Flammenarmee"] = {
370307,
},
["[DNT] Death Prevention"] = {
370313,
},
["[RTC] Flashes"] = {
370314,
370315,
370317,
},
["Training Conversation"] = {
370316,
},
["[DNT]Gazebo Junk Spell Visual Effect"] = {
370319,
},
["Vexagos' besserer Übungszauber"] = {
370321,
},
["Fire Breath Training Phase"] = {
370323,
},
["Fürst Blattingtons Unterstützung"] = {
370324,
},
["Vexagos' supergeheimer Zauber"] = {
370325,
},
["Murloctanz"] = {
370327,
},
["Drachenschuppenexpedition"] = {
370340,
},
["Glutthal trifft ein"] = {
370345,
370350,
},
["Seelenfresser des ewigen Gladiators"] = {
370346,
},
["[DNT] Screechflight Butcher Swing"] = {
370351,
},
["Portal zu den Smaragdgärten"] = {
370352,
},
["Ephemera-erfüllte Maschen"] = {
370353,
},
["Tribut den Erleuchteten"] = {
370356,
},
["Rune of Compulsion Lockout{DNT}"] = {
370358,
},
["Smaragdgrüner Traum"] = {
370368,
371268,
371269,
373032,
375232,
},
["[DNT] Cancel Emerald Dream"] = {
370369,
371271,
375601,
},
["Cosmetic - Guard Torch Aura"] = {
370373,
},
["Beruhigender Trank"] = {
370374,
370376,
370405,
371247,
371248,
371249,
371502,
},
["[DNT] Hold Tuskarr Child"] = {
370379,
},
["Most NPCs Dead - Give Kill Credit"] = {
370381,
},
["Werkzeuge"] = {
370384,
},
["Packender Sturzflug"] = {
370388,
383869,
383870,
383897,
383898,
393580,
416828,
},
["Line Spacer"] = {
370392,
},
["Stille Wache abspielen"] = {
370393,
},
["Anmeldung zum Rennen"] = {
370396,
372229,
386210,
386327,
},
["Rennleiter"] = {
370398,
372243,
386207,
386330,
},
["Tückischer Sternenschutz"] = {
370400,
},
["Khadgar transformieren"] = {
370401,
},
["[DNT] Start"] = {
370402,
374102,
374165,
375025,
375598,
400220,
407338,
413817,
414081,
414083,
414085,
414088,
416803,
416805,
418105,
422828,
424864,
},
["[DNT] Play"] = {
370403,
383478,
456451,
456452,
456580,
456581,
457882,
463599,
1215212,
1215847,
1215931,
1223328,
1225462,
1233278,
1241923,
1241924,
1266736,
1271954,
1271957,
1271962,
},
["Schicksalhafte Infusion: Schöpfungsfunke"] = {
370404,
},
["Blasphemy Grace Period Aura [DNT]"] = {
370407,
},
["Channel: Hold Camera [DNT]"] = {
370411,
},
["Channel: Hold Camera (Track Target)  [DNT]"] = {
370413,
400339,
412877,
},
["Geschwindigkeit festlegen"] = {
370414,
},
["[DNT] Kill Credit: Cast a Spell"] = {
370422,
},
["Ihr habt den Hund gestreichelt"] = {
370428,
},
["RP-Sprechblase über Jaina"] = {
370429,
},
["Ellas Streichelzähler"] = {
370430,
},
["Collapsing Army Trigger"] = {
370432,
397578,
},
["Kameradschaft"] = {
370433,
},
["Phiole des Auges im Sturm"] = {
370438,
371354,
},
["Startet"] = {
370441,
},
["Sagt etwas!"] = {
370442,
},
["Aura of Training"] = {
370447,
},
["Aura of Aura Invisibility"] = {
370449,
},
["[DNT] Kill Credit: Cast a Spell and Conversation"] = {
370450,
},
["Phiole der stillen Luft"] = {
370453,
371204,
},
["Phiole der eisigen Konservierung"] = {
370456,
370653,
370661,
370662,
371036,
},
["Eisige Phiole der verderbenden Wut"] = {
370457,
374000,
},
["Phiole der aufgeladenen Isolation"] = {
370460,
371385,
371386,
371387,
384713,
},
["Phiole des eisigen Zorns"] = {
370462,
373257,
374241,
},
["Phiole der statischen Ermächtigung"] = {
370463,
370652,
},
["Phiole der mäßigen Vielseitigkeit"] = {
370465,
371172,
},
["Teleport: Tazavesh"] = {
370469,
},
["Säule"] = {
370470,
371053,
371154,
},
["Schatz ausgraben"] = {
370471,
},
["Luftgetränkte Phiole der Gewandtheit"] = {
370472,
371458,
393700,
393712,
393713,
395803,
},
["Dampfende Phiole der Finesse"] = {
370473,
371457,
393717,
393719,
393721,
395805,
},
["Magisches Schlossknacken"] = {
370474,
},
["Aufgeladene Phiole der Inbrunst"] = {
370476,
371186,
},
["Teleport von Valdrakken nach Sturmwind"] = {
370477,
},
["Trank des gefrorenen Verhängnisses"] = {
370478,
371644,
371646,
371651,
371653,
},
["Kristalline Phiole der Wahrnehmung"] = {
370483,
371454,
393714,
393715,
393716,
395804,
},
["[DNT] Bluefeather Egg Vehicle, Reset"] = {
370484,
},
["[DNT] Enormous Bluefeather \"Egg\", Spawn Vehicle"] = {
370485,
},
["[DNT] Enormous Bluefeather \"Egg\", Vehicle UI"] = {
370489,
},
["[DNT]Kill Credit Spell - Lord Basilton - Apply Aura"] = {
370491,
},
["Teleport von Valdrakken nach Orgrimmar"] = {
370493,
},
["Portal nach Valdrakken"] = {
370499,
393589,
393590,
429321,
},
["Ellam Ping"] = {
370500,
},
["[DNT] Killed by Frost"] = {
370503,
384070,
},
["Phiole des elementaren Chaos"] = {
370504,
371339,
},
["Blasenhelm"] = {
370506,
},
["Sabellian"] = {
370509,
},
["Erfrischender Heiltrank"] = {
370511,
370539,
},
["Fäulnis in der Flasche"] = {
370521,
371991,
371993,
372046,
},
["Trank des gefrorenen Fokus"] = {
370524,
371033,
},
["Trank der kühlen Klarheit"] = {
370525,
371052,
371149,
371151,
371152,
},
["Trank der welkenden Vitalität"] = {
370528,
371039,
371850,
},
["Residualer Wirkstoff der Neuralkanalisierung"] = {
370533,
371622,
371638,
},
["Empfindliche Sporensuspension"] = {
370536,
371055,
},
["Arkanes Schlossknacken"] = {
370542,
370680,
370681,
},
["Elementartrank der ultimativen Macht"] = {
370543,
371028,
},
["Lufterfüllter Manatrank"] = {
370547,
370607,
},
["[DNT]Remove Lord Basilton's Aura"] = {
370549,
},
["Elementartrank der Macht"] = {
370551,
371024,
},
["Zeitdruck"] = {
370553,
408783,
408784,
408787,
408795,
},
["Trank des verstummten Zephyrs"] = {
370556,
371125,
371133,
371134,
},
["Trank der Böen"] = {
370558,
371164,
371166,
371167,
},
["Trank der schockierenden Offenbarung"] = {
370561,
},
["Quest abgeben"] = {
370565,
},
["[DNT] Side 10 - Pt 4 - Ping Wave Controller"] = {
370566,
},
["Verstärkte Erde"] = {
370567,
},
["Ohrstöpsel der ruhigen Konzentration"] = {
370568,
},
["Lebendiger Erdschutz"] = {
370574,
},
["Elementarpräsenz"] = {
370584,
},
["Elunes Günstling"] = {
370586,
370588,
370602,
},
["Spawn Thorny Trapper"] = {
370587,
},
["Dornenfallensteller erscheinen lassen"] = {
370593,
370782,
371326,
},
["Tötungsreihenfolge"] = {
370597,
},
["[DNT] Guardians On Dummy Aura"] = {
370599,
},
["[DNT] Cancel Aura - Guardians On Dummy Aura"] = {
370600,
},
["Ei in Topf fallen lassen"] = {
370601,
},
["Channel: Carry Crate on Shoulder (Explorer 01/02) [DNT]"] = {
370606,
},
["Channel: Carry Barrel (Explorer 01) [DNT]"] = {
370611,
},
["Read Magical Tome(01) [DNT]"] = {
370614,
},
["Geschmolzenes Spalten"] = {
370615,
},
["Arcane Image Illusion Effect [DNT]"] = {
370617,
},
["Cancel Remorseless Winter [DNT]"] = {
370619,
},
["Flüchtiger Smaragdfalkenschreiter"] = {
370620,
},
["Position"] = {
370621,
},
["Elementarkohäsion"] = {
370623,
370624,
370625,
370629,
370632,
370643,
},
["Stinkende Gase"] = {
370633,
370636,
},
["Dornenbolzen"] = {
370635,
370639,
},
["Loderndes Brandmal"] = {
370640,
370642,
370658,
370659,
373053,
422589,
},
["Wutentbrannter Spiegel"] = {
370644,
},
["Giftige Gase"] = {
370645,
410816,
},
["[DNT] Test Spell - Positioner Documentation"] = {
370651,
},
["Magical Excavation(01) [DNT]"] = {
370655,
},
["Schmutzausbruch"] = {
370664,
377493,
},
["Tränkekessel der Macht"] = {
370668,
371513,
371515,
371518,
371519,
371520,
371521,
},
["10.0 Alchemy Recipe Template (DNT)"] = {
370669,
},
["Aufräumaura"] = {
370670,
},
["Tränkekessel der ultimativen Macht"] = {
370672,
371588,
371608,
371613,
},
["Kessel der Pooka"] = {
370673,
371711,
371712,
371713,
},
["[DNT] Screechflight Sauciere Disguise"] = {
370674,
},
["Nährender Alchemistenstein"] = {
370676,
372134,
375844,
},
["Ensemble: Hingabe des Blutritters"] = {
370686,
},
["Metalldetektor der Expedition"] = {
370687,
},
["Start erzwingen"] = {
370688,
},
["Admin"] = {
370689,
},
["Nahrung der Matriarchin manipulieren"] = {
370691,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
370693,
},
["Bändigt einen Otter"] = {
370698,
},
["Question>Cry [DNT]"] = {
370699,
},
["Magical Showoff(01) [DNT]"] = {
370702,
},
["Transmutieren: Erwecktes Feuer"] = {
370707,
},
["Transmutieren: Erweckter Frost"] = {
370708,
},
["Transmutieren: Erweckte Erde"] = {
370710,
},
["Transmutieren: Erweckte Luft"] = {
370711,
},
["Transmutieren: Verfall zu Element"] = {
370714,
},
["Transmutieren: Ordnung zu Element"] = {
370715,
},
["Urzeitliche Konvergenz"] = {
370717,
},
["Omnium Draconis"] = {
370722,
},
["Weises Räucherwerk"] = {
370723,
371233,
371234,
371241,
371250,
371282,
371283,
},
["Einschläferndes Räucherwerk"] = {
370724,
371239,
371299,
371301,
},
["Herrliches Räucherwerk"] = {
370725,
371463,
371467,
371493,
371494,
371497,
371499,
371500,
},
["Feuriges Räucherwerk"] = {
370728,
371496,
},
["Stabiles fluidisches Drakonium"] = {
370729,
},
["Brutsalz"] = {
370730,
},
["Schauderfeueröl"] = {
370731,
},
["Aufwiegelnde Trankerweiterung"] = {
370732,
},
["Reaktive Phiolenverzierung"] = {
370733,
},
["Glorreiche Einsicht"] = {
370735,
375166,
376699,
376700,
382381,
391202,
391781,
391782,
},
["Otter Ping Self"] = {
370736,
370737,
370769,
},
["Trankabsorptionshemmer"] = {
370738,
371700,
},
["Gezackter Stoß"] = {
370742,
441294,
},
["Einfache Trankexperimente"] = {
370743,
},
["Fortgeschrittene Trankexperimente"] = {
370745,
},
["Einfache Phiolenexperimente"] = {
370746,
},
["Fortgeschrittene Phiolenexperimente"] = {
370747,
},
["Gemischressourcen zurückgewinnen"] = {
370748,
},
["Sezieren..."] = {
370752,
372484,
},
["Whelp Cosmetic"] = {
370756,
},
["Channel: Green [DNT]"] = {
370758,
},
["[DNT] Release the Hounds Kill Credit"] = {
370762,
},
["Kristallines Bersten"] = {
370766,
},
["Küstengleiter der Tuskarr"] = {
370770,
},
["Statische Ermächtigung"] = {
370772,
},
["Mobile Ermächtigung"] = {
370773,
},
["Channel: Wind [DNT]"] = {
370774,
},
["Wind Missile to Target [DNT]"] = {
370775,
},
["[DNT] Kill Credit - Side 10 - Spawn Matriarch"] = {
370776,
},
["[DNT] Kill Credit - Side 10 - Sauce Egg"] = {
370777,
},
["Channel: Wind Missile to Target [DNT]"] = {
370779,
},
["Phönixtreiber"] = {
370784,
},
["[DNT] Mirror Image Cast Visual"] = {
370786,
},
["Instabiles Frostfeuer"] = {
370788,
},
["Schimmernder Fokus"] = {
370792,
},
["[DNT] Apply Override Shimmering Focus"] = {
370793,
},
["Verbleibender Frostfunke"] = {
370794,
},
["[DNT] Toss the Egg - To Player"] = {
370795,
},
["[DNT] Chef Self Knockback"] = {
370797,
},
["Injured Cub - AIcast [DNT]"] = {
370799,
},
["Truhe plündern"] = {
370800,
370804,
370882,
370883,
},
["Griff stärken"] = {
370801,
},
["[DNT] Hold Logs"] = {
370802,
},
["Geschenk der Königin abspielen"] = {
370805,
},
["Schockierende Offenbarung"] = {
370816,
370817,
},
["Versengende Funken"] = {
370819,
},
["Ensemble: Kleidung der Dunklen Waldläufer"] = {
370822,
},
["Talk>Laugh [DNT]"] = {
370824,
371814,
},
["Laugh>Laugh [DNT]"] = {
370825,
},
["Death Plane Safety Aura (DNT)"] = {
370826,
},
["Roar>Cower [DNT]"] = {
370827,
},
["Conversation Aura: Talk/Laugh/Roar/Cower [DNT]"] = {
370828,
},
["Packende Lohe"] = {
370837,
},
["Otter beschwören"] = {
370838,
},
["Machtzuwachs"] = {
370839,
376850,
},
["Empath"] = {
370840,
376138,
},
["Kosmetisch - Kiste tragen"] = {
370841,
},
["Dominanz des Spruchwirkers"] = {
370845,
},
["Dissecting Conversation [DNT]"] = {
370846,
},
["Cosmetic Death Animation (DNT) (OJF)"] = {
370847,
},
["Shiris Lieferung"] = {
370848,
},
["Cosmetic - Stun (2s)  No swirl above head"] = {
370849,
},
["Column Collision Ejector (DNT)"] = {
370850,
},
["Mats Test Open Object"] = {
370855,
},
["Mats Test Close Object"] = {
370856,
},
["Heartbeat Test For All Enemies Killed"] = {
370857,
},
["Otterbeschwörung abbrechen"] = {
370860,
},
["Arkansättigung"] = {
370861,
370862,
},
["[DNT] Gorloc Stolen Supplies - 1 box"] = {
370865,
},
["Spawn Chains [DNT]"] = {
370866,
},
["Irisieren"] = {
370867,
},
["RP Scene 0001 Transform"] = {
370875,
},
["Erweckter Raureif"] = {
370880,
},
["Schlüssel verbrauchen"] = {
370884,
},
["Channel: Read Dragon Book (SitGround) [DNT]"] = {
370885,
},
["Ergiebige Blüte"] = {
370886,
429215,
},
["Glutlodern"] = {
370887,
},
["Zwillingswächter"] = {
370888,
370889,
},
["Restoration [DNT]"] = {
370890,
370896,
370914,
},
["[DNT] Gorloc Stolen Supplies - 3 Boxes"] = {
370894,
374235,
},
["Vernarbte Lungen"] = {
370895,
},
["[DNT] Gorloc Stolen Supplies - Pick One"] = {
370899,
},
["[DNT] Empty Cast"] = {
370900,
},
["Schweben!"] = {
370906,
},
["Cosmetic - Fish"] = {
370907,
370974,
},
["Dreifachtoxin"] = {
370908,
370920,
},
["Grob gebundener Elementar entkommt"] = {
370918,
},
["[DNT] Abandon Quest - Destroy Item, Cancel Auras"] = {
370932,
},
["[DNT] Unused Tyrannikus Fight Animation"] = {
370945,
},
["Plant transform [DNT]"] = {
370959,
},
["Smaragdgrüne Zwiesprache"] = {
370960,
370984,
},
["[PH] Teleport to Seat of the Aspects"] = {
370972,
},
["Portal zum Azurblauen Gebirge"] = {
370975,
},
["Gnollverkleidung"] = {
370981,
371170,
371320,
},
["[DNT] Gorloc Shells - On Back"] = {
370983,
},
["Drachenrenngeschwindigkeit"] = {
370985,
370986,
370987,
370988,
370989,
370990,
371188,
371189,
371190,
371191,
371192,
371193,
},
["Dragonspawn Cast While Moving, Bronze [DNT]"] = {
370995,
},
["RONQ - Test - ScreenEffect"] = {
370996,
},
["Hit By Banana [DNT]"] = {
370997,
},
["Maddis Gewehr"] = {
371000,
},
["Kürzliche Katastrophe"] = {
371001,
433066,
},
["Angeln beginnen"] = {
371004,
},
["Fragmentierende Splitter"] = {
371005,
371007,
371021,
},
["Test Nova"] = {
371012,
},
["[DNT] Summon Gnoll Scent Cloud"] = {
371014,
},
["Imposante Präsenz"] = {
371016,
},
["Einbruch der Schatten"] = {
371023,
},
["Obsidianthron"] = {
371026,
376397,
},
["Smaragdblüteninfusion"] = {
371027,
},
["Kill Credit + Convo Start [DNT]"] = {
371030,
},
["Schrecken der Lüfte"] = {
371032,
372245,
},
["[DNT]Sand Pile Spell Effect"] = {
371035,
},
["Gerichtete Aggression"] = {
371038,
},
["Rankenziehen abgeschlossen"] = {
371040,
},
["Toxingegenmittel"] = {
371045,
375865,
400751,
407187,
},
["Magisches Elixier des schwindelgeplagten Peons"] = {
371050,
371051,
},
["Eisspinne"] = {
371066,
},
["[DNT] Harleen Taxi, Reset"] = {
371067,
},
["[DNT] Summon Harleen's Taxi Pt. 1"] = {
371069,
371155,
},
["Verrottung von innen"] = {
371070,
},
["[DNT] Summon Harleen's Taxi Pt. 2"] = {
371071,
},
["Complete Rustpine Stage 2 Quests"] = {
371073,
},
["Hornsignet einsammeln"] = {
371074,
371089,
375867,
375869,
401002,
401021,
401064,
401066,
},
["Cave Exit Conversation"] = {
371080,
},
["Hohnzirpers Autogleiter"] = {
371083,
},
["Spawn Muck Elemental [DNT]"] = {
371086,
},
["Erholsame Sporen"] = {
371087,
},
["Create Gnawbone Armaments [DNT]"] = {
371088,
},
["Obsidianzitadelle"] = {
371094,
372607,
},
["[DNT] Harleen Taxi, Eject"] = {
371099,
},
["Federführende Kreischerschwarmverkleidung v2"] = {
371103,
},
["Ei in Eintopf tauchen"] = {
371111,
371284,
371285,
},
["[DNT] Pesca's Protection - Summon"] = {
371117,
},
["[DNT] Forcecast Summon 1"] = {
371118,
},
["Schild verfügbar"] = {
371126,
},
["Ranken beschwören"] = {
371129,
},
["Flag Tracking"] = {
371135,
371136,
371137,
371138,
401095,
404835,
404836,
455912,
456273,
456673,
456675,
456676,
457198,
457199,
457200,
457201,
457202,
457203,
457204,
457205,
457206,
457207,
457208,
457209,
457210,
457211,
457212,
457213,
457215,
457216,
457217,
457218,
457219,
457220,
457221,
457222,
457223,
457224,
457225,
457226,
457227,
457228,
457229,
457230,
457231,
457232,
457233,
457234,
457235,
457237,
457238,
457239,
457240,
457241,
457242,
457243,
457244,
457245,
457246,
457247,
457248,
457249,
457250,
457251,
457252,
457253,
457254,
457255,
473920,
473930,
473931,
473932,
},
["Teleport (Cosmetic)"] = {
371139,
},
["Kirin Tor verschwinden"] = {
371142,
},
["Whirling Updraft [DNT]"] = {
371143,
442491,
},
["Speer der Tuskarr"] = {
371144,
},
["Begin Rustpine Stage 2 Quests"] = {
371145,
},
["Vine Aura"] = {
371153,
},
["[DNT] Summon Harleen's Taxi Down Pt. 2 - Summon Taxi"] = {
371156,
},
["Tocken"] = {
371157,
},
["[DNT] Kill Credit 100yd"] = {
371162,
},
["Training - Kill Credit Spell"] = {
371165,
},
["Channel: Sleep Zzz (With Aggro Change) - Head (Scale 4,  Down 1)"] = {
371171,
},
["[DNT] Tseg's Tenacity - Summon"] = {
371174,
},
["[DNT] Ping Summon Dog"] = {
371175,
},
["Unterirdisches Magmammut"] = {
371176,
},
["[DNT] - Zephyr's Zeal - Summon"] = {
371177,
},
["Zephyrs Zorn"] = {
371178,
},
["Nebls Nähe"] = {
371179,
},
["[DNT] Fogl's Friendship - Summon"] = {
371180,
},
["[DNT] Elaichi's Exaltation - Summon"] = {
371181,
},
["Elaichis Elan"] = {
371182,
},
["Flamme des Kommandanten"] = {
371185,
},
["Whirling Updraft Visual [DNT]"] = {
371195,
},
["Test Set - Dracthyr Quest B"] = {
371196,
},
["Irdene Säule verschwindet"] = {
371198,
},
["Wogende Brise"] = {
371213,
373700,
},
["[DNT] Harpy Chef Hat - Visual"] = {
371217,
},
["Drakonium schmelzen"] = {
371224,
},
["Serevit schmelzen"] = {
371225,
},
["Rekonfigurationsemitter"] = {
371226,
371254,
371273,
371275,
371697,
371840,
372629,
373233,
},
["[DNT] Transfer"] = {
371227,
371229,
},
["Acht Beine des Zorns"] = {
371230,
372497,
372501,
374406,
},
["Präsenz des Räubers"] = {
371238,
381901,
412583,
},
["Furcht vor dem Räuber"] = {
371240,
381900,
412582,
},
["Klemmbrett"] = {
371242,
453737,
467400,
},
["Schafsbock rammen"] = {
371244,
},
["Tyler's Placeholder Aura (DNT)"] = {
371246,
},
["Eisige Konservierung"] = {
371251,
},
["[DNT] Harpy - Side 10 - Abandon Spell"] = {
371252,
},
["Zersplitterte Konservierung"] = {
371253,
},
["[DNT] Glider Down - Aura"] = {
371256,
},
["Erneuernder Atem"] = {
371257,
381923,
},
["Traumkatalysator"] = {
371258,
},
["Corrupting Rage (OLD DNT)"] = {
371259,
},
["Iced Phial of Corrupting Rage (OLD DNT)"] = {
371260,
},
["Mechanoiden Boss töten"] = {
371261,
},
["Start Training Conversation"] = {
371263,
},
["Cancel Aura, self [DNT]"] = {
371265,
},
["Crystal King (DND)"] = {
371266,
372574,
372589,
},
["Cast Training Aura"] = {
371267,
},
["Schicksalhafter Schlachtzug"] = {
371278,
377593,
},
["Flasche brackiges Meerwasser"] = {
371279,
371323,
},
["Waren der Küstenzopfs"] = {
371281,
},
["Azure Archives Force Reaction (DNT)"] = {
371288,
380484,
},
["Plündern..."] = {
371292,
},
["Namensüberschreibung für repariertes Konstrukt"] = {
371293,
},
["Namensüberschreibung für befriedetes Konstrukt"] = {
371294,
},
["Toluijin beschwören"] = {
371295,
371296,
},
["Hohnzirpers Autoexkrementsammeltank"] = {
371300,
},
["Drakoniumnadelsatz"] = {
371302,
},
["Schnur anbringen"] = {
371303,
},
["Drakoniumkürschnermesser"] = {
371304,
},
["Training - Conversation Spell"] = {
371307,
},
["[DNT] Scarab Missile"] = {
371308,
},
["Drakoniumspitzhacke"] = {
371309,
},
["Ersteller, Rennüberprüfung"] = {
371310,
},
["[DNT] Scarab Missile 3"] = {
371311,
},
["Hook Despawn (DNT)"] = {
371316,
},
["Rekonfigurationseruption"] = {
371317,
},
["Surging Breeze (Tracking Aura)"] = {
371324,
},
["Enigma Arena VO Cooldown Aura"] = {
371330,
},
["Drakoniumledermesser"] = {
371338,
},
["Training - Aura Spell"] = {
371342,
},
["Drakoniumsichel"] = {
371343,
},
["Drakoniumschmiedehammer"] = {
371344,
},
["Training - Not Displayed Aura Spell"] = {
371345,
},
["Training - Kill Credit Conversation Spell"] = {
371346,
},
["Elementares Chaos: Feuer"] = {
371348,
},
["Rüstungsstacheln"] = {
371349,
372528,
378994,
396581,
},
["Elementares Chaos: Luft"] = {
371350,
},
["Elementares Chaos: Erde"] = {
371351,
},
["Elementares Chaos: Frost"] = {
371353,
},
["Auge im Sturm"] = {
371355,
},
["Drakoniumlederwerkzeuge"] = {
371360,
},
["Arkane Illusion: Gnoll"] = {
371363,
392964,
},
["Drakoniumschmiedewerkzeugkasten"] = {
371364,
},
["Khaz'goritsichel"] = {
371365,
},
["Khaz'goritspitzhacke"] = {
371366,
},
["Khaz'goritkürschnermesser"] = {
371367,
},
["Khaz'goritnadelsatz"] = {
371368,
},
["Khaz'goritledermesser"] = {
371369,
},
["Khaz'goritlederwerkzeuge"] = {
371371,
},
["Schwarzdrachenberührter Hammer"] = {
371372,
},
["Khaz'goritschmiedewerkzeugkasten"] = {
371374,
},
["Schicksalhafte Infusion: Rekonfigurationsemitter"] = {
371381,
},
["Beschwichtigte Elementare"] = {
371382,
},
["[DNT] Gorloc Shells - Blowing Conch"] = {
371389,
},
["Serevitdietrich"] = {
371394,
371811,
},
["Serevitreparaturhammer"] = {
371395,
371768,
},
["Can Hook (DNT)"] = {
371397,
},
["[DNT]Lord Basilton Summon"] = {
371400,
},
["Ambosius der Amboss"] = {
371402,
},
["Smobas der Amboss"] = {
371403,
378738,
},
["[DNT]Lord Basilton Guardian"] = {
371404,
},
["[DNT] Cancel Screechflight Disguise"] = {
371408,
396082,
396083,
},
["[DNT]Remove Basilton Summon Aura"] = {
371409,
},
["[DNT] Taxi Engine Flame VFX"] = {
371411,
},
["Khaz'goritschmiedehammer"] = {
371412,
},
["[DNT] Matriarch Summoned - Aura"] = {
371414,
},
["Hustenanfall"] = {
371415,
},
["Sprung verhindern"] = {
371418,
},
["Flamme des Lebensspenders"] = {
371426,
371441,
371445,
},
["Kürbishut"] = {
371429,
},
["End Climb [DNT]"] = {
371431,
},
["Segen des Bollwerks"] = {
371432,
371437,
},
["Is On Upper Level [DNT]"] = {
371434,
},
["In einer Blase!"] = {
371436,
374347,
},
["Außer Puste!"] = {
371440,
371460,
},
["Libellenleckerli"] = {
371442,
},
["Ping Hornswog"] = {
371443,
},
["Protoformbarriere"] = {
371447,
371524,
371597,
371696,
371701,
371796,
371847,
373156,
373206,
},
["COSMETIC - Generic - Golden Torch Fire - (DNT)"] = {
371455,
},
["[DNT] Dismount Aura"] = {
371456,
1300396,
},
["Wässrige Regeneration"] = {
371462,
},
["Tuskarr Whaler (DND)"] = {
371464,
},
["[DNT] Abandon Quest - Side 10 - Destroy Item, Cancel Auras"] = {
371468,
},
["Professorin Hohnzirpers federführende Harpyienverkleidung"] = {
371470,
},
["[DND] Attempt Survey"] = {
371478,
},
["Wasserkristall beschwören"] = {
371486,
},
["Betäubende Kälte"] = {
371489,
389434,
396088,
397494,
397495,
397496,
436576,
},
["Listig"] = {
371492,
405756,
1238098,
},
["[DNT] House of Plagues"] = {
371503,
},
["Gefordert!"] = {
371505,
},
["Rankenverschlungene Truhe beschwören"] = {
371506,
},
["Tracker"] = {
371508,
373807,
},
["Test: Flugpunkte offenbaren"] = {
371511,
371512,
},
["Remove Vine Aura Stack"] = {
371516,
},
["Ball verschießen"] = {
371517,
},
["Klinge des versengten Verteidigers"] = {
371522,
371523,
371530,
371531,
371532,
371533,
},
["Uralte Chiffren entschlüsseln"] = {
371525,
371574,
},
["Zotti"] = {
371534,
},
["Tränkekessel der ultimativen Macht herstellen"] = {
371535,
371606,
371611,
406963,
406964,
406965,
},
["[DNT] Safety Trigger"] = {
371536,
},
["[DNT] Safety Aura"] = {
371538,
},
["Fäulniswurf"] = {
371539,
1242499,
1242501,
1314991,
},
["Verdächtig flaumiges Getränk"] = {
371541,
371546,
371547,
},
["Fischsprung"] = {
371542,
371544,
},
["Knuffig und knuddelig!"] = {
371543,
},
["Carrying Lionfish [DNT]"] = {
371545,
},
["Getränketablett tragen"] = {
371549,
386130,
1269901,
},
["Staubblitz"] = {
371551,
},
["Herstellungsfenster: Tränkekessel der ultimativen Macht"] = {
371554,
371607,
371612,
},
["Eine Sternschnuppe gefangen!"] = {
371557,
372165,
},
["Heilschwingenrettung"] = {
371568,
},
["Streitkräfte der Primalisten"] = {
371572,
371573,
371577,
371580,
},
["[DNT] Spell"] = {
371575,
411850,
411851,
411852,
411853,
411854,
411855,
411856,
412540,
412566,
412602,
414536,
1301235,
},
["Ball mit Stacheln versetzen"] = {
371586,
},
["Ball mit Stacheln versetzen, Aura"] = {
371589,
},
["Geist anrufen"] = {
371592,
1214950,
},
["[DNT] Summon Brena's Totem"] = {
371593,
371990,
},
["Wakyn"] = {
371594,
},
["Atmosphärische Stürme"] = {
371596,
},
["Freedom Charge [DNT]"] = {
371598,
},
["Rankentruhe aufschließen"] = {
371600,
},
["Reaktionsauslöser für Arena der Enigmen"] = {
371601,
},
["Reaktionsauslöser für Arena der Enigmen - niedrige Gesundheit"] = {
371602,
},
["Hammer und Nagel"] = {
371603,
},
["Despawn Vine Locked Chest Bunny"] = {
371619,
},
["High Society Duck [DNT]"] = {
371620,
},
["Violette Vehemenz beschwören"] = {
371621,
},
["luke test (DNT)"] = {
371623,
},
["Leitfähiges Zeichen"] = {
371624,
371631,
371634,
375331,
375332,
376807,
391595,
391600,
391686,
392759,
395281,
395295,
397487,
},
["Channel: Decay to Target [DNT]"] = {
371632,
},
["Geheimnistuerische Froschente beschwören"] = {
371636,
},
["I.R.R.E."] = {
371637,
},
["ForceCast Summon"] = {
371639,
},
["Urzeitlich verstärktes Werkzeug"] = {
371641,
371680,
371681,
},
["[DNT] Ping Tuskarr"] = {
371642,
383985,
395354,
},
["Duckling Ping [DNT]"] = {
371643,
},
["Drakothystgeschärfte Waffe"] = {
371647,
371649,
},
["10.0 Azure Span - Ruins of Karnthar - Quest - Dummy Aura (YGR)"] = {
371648,
},
["Urzeitlicher Schleifstein"] = {
371650,
},
["Hingerichtet"] = {
371652,
1249010,
1249022,
},
["Kristallines Minimonster beschwören"] = {
371655,
},
["[DNT] Dragonwhelp Wear Glasses"] = {
371657,
},
["[DNT] Briefing"] = {
371660,
},
["[DNT] Forcecast Summon 2"] = {
371662,
},
["[DNT] Forcecast Summon 3"] = {
371663,
},
["[DNT] Forcecast Summon 5"] = {
371664,
},
["Sit on Belloc's Head [DNT]"] = {
371665,
},
["Arkanes Abprallen"] = {
371666,
},
["[DNT] Forcecast Summon 4"] = {
371667,
},
["Private Conversation [DNT]"] = {
371668,
372330,
398281,
405778,
405780,
406931,
1253619,
1254263,
1256698,
1256917,
},
["[DNT] Summon Tuskarr 1"] = {
371673,
},
["Urzeitlicher Gewichtsstein"] = {
371674,
},
["Herrn Muskoxeles beschwören"] = {
371675,
},
["Urbeschwerte Waffe"] = {
371676,
371677,
371678,
},
["Urzeitlicher Klingenstein"] = {
371682,
},
["Wear Belloc's Hat [DNT]"] = {
371683,
},
["Banane geben"] = {
371685,
371686,
371687,
},
["Leyszepter"] = {
371689,
371690,
371691,
},
["Tasche durchsuchen"] = {
371692,
371831,
456671,
},
["Bag Throw (DNT)"] = {
371693,
},
["Despawn Walls [DNT]"] = {
371694,
},
["Tail Lockout [DNT]"] = {
371695,
},
["Imbuing (DNT)"] = {
371698,
371699,
},
["Schicksalhafte Infusion: Protoformbarriere"] = {
371703,
},
["Schwebinfusion"] = {
371704,
371705,
},
["Cave In Clear [DNT]"] = {
371707,
},
["Geheiligter"] = {
371708,
371780,
},
["[DNT] Convo 1"] = {
371719,
},
["Protoformbarrierenexplosion"] = {
371720,
},
["Hold Bucket"] = {
371721,
},
["Kessel der Pooka herstellen"] = {
371723,
371724,
371725,
},
["AttackUnarmed>CombatWound [DNT]"] = {
371730,
373360,
391584,
},
["Sparring Aura: AttackUnarmed [DNT]"] = {
371732,
371733,
428003,
1262214,
},
["Restoration - celina restores shrine [DNT]"] = {
371738,
},
["[DNT] Cancel Aura - Supply Crate"] = {
371739,
},
["Schwerelos"] = {
371741,
371820,
371821,
383088,
394854,
1223722,
},
["[DNT] Summon Tuskarr 2"] = {
371743,
},
["[DNT] Summon Tuskarr 3"] = {
371744,
},
["[DNT] Summon Tuskarr 4"] = {
371745,
},
["[DNT] Summon Tuskarr 5"] = {
371746,
},
["Ranseur aufheben"] = {
371748,
},
["rleask Test Empowered Spell"] = {
371749,
},
["Ping Water Collector"] = {
371750,
},
["[DNT]Watery Essence"] = {
371752,
},
["Restoration - theramus restores shrine [DNT]"] = {
371754,
},
["Teufelserfüllte Adern"] = {
371755,
},
["Entropisches Herz"] = {
371758,
},
["Restoration - felina restores shrine [DNT]"] = {
371759,
},
["[DNT] Boss Ward Periodic"] = {
371760,
},
["Swapping"] = {
371765,
371809,
},
["Testing..."] = {
371766,
},
["Conversation Start [DNT]"] = {
371769,
},
["Urzeitlicher Blizzard"] = {
371774,
371836,
373059,
378751,
391593,
391599,
},
["Kill Credit: Ipko Found [DNT]"] = {
371781,
},
["Aura: Scenario Area [DNT]"] = {
371782,
},
["Send Area Trigger Event [DNT]"] = {
371785,
},
["[DND] Zoom Dummy"] = {
371795,
},
["[DNT] AIcast Dummy Interact"] = {
371810,
},
["[DNT] Ability 01 - Periodic"] = {
371813,
373143,
375434,
375538,
377786,
378046,
378136,
378932,
},
["Conversation Aura: Talk/Question/Flex/Laugh [DNT]"] = {
371815,
},
["Begin Azure Span Ch 2 Stage 2 Quests"] = {
371822,
},
["Entropische Welle"] = {
371823,
371826,
},
["[DNT] Ability 02 - Periodic"] = {
371825,
373144,
375437,
375539,
377787,
378048,
378137,
378933,
},
["Kreislauf des Lebens"] = {
371832,
371871,
371877,
371879,
381745,
388973,
},
["Splitter der Entropie"] = {
371833,
},
["Play Ambient Scene: Alexstrasza + Raszageth Fight [DNT]"] = {
371835,
},
["Channel: Decay from Ground [DNT]"] = {
371837,
},
["Zitterlanzen"] = {
371860,
371864,
},
["[DNT] Holding Food - Fish Burger"] = {
371861,
},
["Ambitious Underboss Name Override + Banner [DNT]"] = {
371863,
},
["Kontrollverlust entfernen"] = {
371870,
},
["Namensüberschreibung für opportunistischen Pirscher"] = {
371873,
},
["Namensüberschreibung für durchtriebenen Schamanen"] = {
371874,
},
["Wutentbrannte Rache"] = {
371876,
371886,
371911,
},
["[DNT] Decay Ancient"] = {
371880,
},
["Despawn summoned units [DNT]"] = {
371882,
387697,
},
["Summon Reclaimer"] = {
371895,
},
["Flammengebundener Schlag"] = {
371896,
},
["Arkane Echos"] = {
371897,
423640,
423642,
423643,
},
["Display [DNT]"] = {
371898,
},
["Gebundener Flammenelementar"] = {
371899,
},
["Kennt Euren Feind: Protodrachen"] = {
371902,
},
["Cancel Know Your Enemy: Proto-Dragons (DND)"] = {
371903,
},
["[DND] Elusive Gnome Found"] = {
371904,
},
["Nach dem Lauffeuer"] = {
371905,
371982,
400734,
},
["Channel: MEGA Decay to Target [DNT]"] = {
371906,
},
["[DND] Dragonbane Keep Vista"] = {
371907,
},
["In Scenario Area Trigger [DNT]"] = {
371912,
},
["Jauler beschwören"] = {
371925,
},
["Verschwören"] = {
371926,
371928,
371931,
},
["Zeitverlorener Slyvern"] = {
371930,
},
["Pyroschlag: Treiber"] = {
371932,
},
["[DND] Air Elemental Channel"] = {
371934,
413388,
},
["Ping Mags"] = {
371935,
371937,
371941,
371943,
372925,
372927,
372947,
372949,
},
["Tieffrieren: Treiber"] = {
371938,
},
["Alvi Initial Approach Trigger"] = {
371940,
},
["Display Aura Test"] = {
371945,
},
["Gewehr"] = {
371950,
},
["Sichern und Laden: Treiber"] = {
371953,
},
["[DNT] Side - Gorloc Village - Final Quest Effects"] = {
371954,
},
["Steingeschoss"] = {
371956,
372802,
373458,
},
["Lebende Zündschnur"] = {
371961,
403561,
403562,
403564,
407053,
},
["Seuchenlache"] = {
371962,
371963,
371964,
371965,
},
["Brennende Kette"] = {
371966,
371992,
372824,
374451,
387059,
},
["Schleimwellen"] = {
371967,
371970,
371973,
372028,
372039,
},
["Wurfzielverzögerung"] = {
371969,
},
["Elementarwoge"] = {
371971,
371977,
371981,
397528,
},
["Frostausstoß"] = {
371979,
},
["Totem ermächtigen"] = {
371980,
371997,
1300085,
1300086,
},
["Abwehrender Ausbruch"] = {
371983,
371987,
371988,
372157,
373409,
373410,
},
["[DNT] Living Bomb Failure Warning"] = {
371985,
},
["[DNT] Bomb Exclusion Aura"] = {
371994,
},
["Restriction Aura"] = {
371998,
},
["The Waking Shores Aura [DNT]"] = {
372001,
},
["Dragon Isles Aura [DNT]"] = {
372002,
1251205,
},
["Beruhigende Düfte"] = {
372003,
372025,
},
["Traum manifestieren"] = {
372006,
427327,
},
["Nature Dissolve Out"] = {
372007,
},
["[DNT] AIcast Placing"] = {
372017,
},
["Summon Vine Locked Chest Invisible Bunny"] = {
372021,
},
["Artefakt für die Drachenschuppenexpedition"] = {
372022,
},
["Artefakte für die Drachenschuppenexpedition"] = {
372023,
},
["Riecht gut"] = {
372026,
},
["Schlitzende Lohe"] = {
372027,
},
["In Spinnweben eingesponnen"] = {
372044,
374104,
374503,
},
["Stahlbeschuss"] = {
372047,
372794,
1309705,
},
["Tyrannisierendes Brüllen"] = {
372048,
406971,
},
["Cooking sparkle smoke effect between hands [DNT]"] = {
372049,
},
["Arena der Enigmen"] = {
372050,
372069,
},
["Eisatem"] = {
372051,
372228,
372230,
372765,
372830,
},
["Verschlossene Steintruhe beschwören"] = {
372054,
},
["Rock Aura"] = {
372062,
},
["Beständiges Abbild A"] = {
372066,
},
["Steintruhe aufschließen"] = {
372070,
},
["Remove Rock  Aura Stack"] = {
372071,
},
["Despawn Rock Locked Chest Bunny"] = {
372072,
},
["Beständiges Abbild B"] = {
372073,
},
["Beständiges Abbild C"] = {
372075,
},
["Beständiges Abbild D"] = {
372076,
},
["Expeditionsauftrag angenommen"] = {
372078,
372095,
},
["I.R.R.E.R."] = {
372084,
},
["Lodernder Ansturm"] = {
372087,
372088,
372796,
372797,
373114,
384430,
384445,
385393,
1305363,
1310157,
1310160,
},
["Erneuerter Protodrache: Rote Schuppen"] = {
372091,
},
["Sternschnuppenschleuderer"] = {
372092,
},
["Pfütze reinigen"] = {
372096,
},
["Gegenstand erstellen: Auftrag"] = {
372097,
},
["Nach Sturmwind"] = {
372098,
},
["Ihr seid ein strahlender Stern!"] = {
372099,
},
["[DNT] Kill Credit - Tracking Quest - Bolor Collar"] = {
372100,
},
["Arkanes Wesen beschwören"] = {
372101,
},
["[DNT] Kill Credit - Tracking Quest - Zaya Collar"] = {
372102,
},
["Auftrag abgebrochen"] = {
372103,
},
["Tutaqan starts conversation [DNT]"] = {
372104,
},
["Fehler"] = {
372105,
384454,
384456,
388981,
398070,
399229,
410706,
432915,
432916,
432917,
434310,
442295,
448914,
453005,
458961,
458975,
1291688,
1321882,
1321892,
},
["[DNT] Scenario Border"] = {
372116,
374179,
383775,
388295,
418995,
419875,
420572,
420822,
1227394,
1233928,
1233939,
1234741,
1238842,
1240348,
1285924,
},
["Steinziele aktivieren"] = {
372117,
},
["Steinziele deaktivieren"] = {
372118,
},
["Alchemistische Aromatasche"] = {
372120,
},
["Nach Orgrimmar"] = {
372131,
},
["Eruptionsschmettern"] = {
372135,
373406,
376186,
383928,
},
["Siecht dahin!"] = {
372141,
378054,
},
["Chieftain RP Convo Start [DNT]"] = {
372145,
},
["Complete Azure Span Ch 2 Stage 2 Quests"] = {
372146,
},
["Verheerender Speer"] = {
372147,
374711,
},
["Tutaqan talk about stones [DNT]"] = {
372150,
},
["Elementare Konvergenz"] = {
372153,
375438,
},
["[DNT] Time Travelling"] = {
372154,
372159,
},
["[DNT] Lightning Rod"] = {
372156,
},
["Begin Azure Span Ch 2 Stage 3 Quests"] = {
372164,
},
["[DNT] Interact Supplies - Effects"] = {
372167,
},
["[DND] Scenario Area Trigger - XXX"] = {
372168,
398037,
398038,
398039,
398040,
},
["Heureka!"] = {
372169,
424603,
},
["Start: Boat Boarding RP [DNT]"] = {
372171,
372172,
372175,
383046,
383047,
383048,
},
["Start: Boat Landing  RP [DNT]"] = {
372173,
372174,
372176,
383049,
},
["Stepping Stone"] = {
372177,
},
["Arcane Stepping Stone"] = {
372179,
},
["Arcane Detonation (DNT)"] = {
372181,
},
["Arkanaugen"] = {
372192,
},
["Spiegelbild verschwindet"] = {
372193,
},
["Oathstone (DNT)"] = {
372194,
},
["Ping - Sentry"] = {
372196,
},
["Rüsselschmettern"] = {
372197,
},
["1. Shrine Restoration, strong blue green effects and impact [DNT]"] = {
372206,
},
["[DNT] Drakonid Wearing Half-Glasses"] = {
372207,
},
["Lava der Djaradin"] = {
372208,
398200,
},
["Lavalache"] = {
372212,
372213,
394964,
394965,
},
["Eine Sternschnuppe gefangen 2"] = {
372214,
},
["Geschmolzene Platte"] = {
372219,
372220,
},
["Obsidianplatte"] = {
372221,
},
["Heilender Lehm"] = {
372223,
},
["Drachenknochenaxt"] = {
372224,
372225,
},
["[DNT] Ch 4 - End Phase Aura"] = {
372227,
},
["Glutthal beschwören"] = {
372231,
372232,
373473,
373478,
397637,
397659,
398669,
},
["Energieschlaufe"] = {
372233,
372234,
},
["Steine inaktiv"] = {
372236,
},
["Fisch einsammeln"] = {
372237,
},
["Spinnlinge rufen"] = {
372238,
372242,
372770,
372975,
372976,
372978,
},
["Steine aktiv"] = {
372240,
},
["Players Won - Summon Questgiver"] = {
372244,
},
["Summon Fishing Net [DNT]"] = {
372249,
},
["Fischernetz werfen"] = {
372250,
393734,
},
["Mantel und Degen"] = {
372254,
372256,
},
["[DNT] Play Scene"] = {
372258,
372974,
373110,
382008,
398452,
403082,
417211,
417444,
418190,
418841,
419046,
419070,
421502,
426153,
428782,
428804,
428813,
430768,
432559,
432810,
432822,
432824,
432832,
432836,
432863,
432865,
433221,
434209,
436064,
440300,
440481,
440523,
441773,
445183,
446155,
458621,
459233,
459656,
460109,
460241,
460445,
460550,
461442,
462055,
463552,
463624,
463625,
463728,
463752,
464189,
464191,
464194,
464397,
464716,
465549,
465858,
465864,
470346,
474306,
1214651,
1214652,
1223645,
1224062,
1224076,
1225764,
1226296,
1226899,
1226988,
1227098,
1227168,
1227172,
1227579,
1227608,
1227673,
1227790,
1230696,
1230945,
1231226,
1231658,
1231758,
1231986,
1232084,
1232945,
1233646,
1233805,
1239284,
1239290,
1243681,
1243719,
1243734,
1247535,
1257180,
1261505,
1279974,
1283847,
1285757,
1285776,
1295037,
1296321,
},
["Gourmetnovizenmütze"] = {
372259,
},
["Mark durchbohren"] = {
372262,
372266,
},
["Schnabulis Gourmetmütze"] = {
372263,
},
["[DNT/Unused] Barrier Argument"] = {
372264,
},
["Schlachtplan prüfen"] = {
372265,
372271,
372292,
},
["Permanent Feign Death (Electrocuted)"] = {
372269,
},
["Nahendes Ende"] = {
372276,
372349,
},
["Dragging Tuskarr (DNT)"] = {
372277,
372278,
},
["Sternenschlag 2"] = {
372282,
},
["[DNT] Arrived"] = {
372285,
},
["Replizierende Essenz"] = {
372286,
372287,
372294,
372321,
372324,
372325,
372327,
372343,
372359,
372421,
372443,
372445,
},
["Feuersbrunstbatterie"] = {
372293,
372295,
372296,
372297,
372316,
372317,
372391,
372393,
372400,
},
["Zitadelle ausspähen"] = {
372300,
},
["[DNT]Kill Credit"] = {
372304,
},
["Wechselnde Bösartigkeit"] = {
372306,
},
["Brennende Vehemenz"] = {
372307,
400370,
},
["Gletscherzermalmen"] = {
372310,
},
["[DNT] Flex Anim"] = {
372318,
},
["[DND] Trigger Mini-Boss Spawn 01"] = {
372320,
},
["Spawn Djaradin Troops [DNT]"] = {
372326,
372328,
},
["Ei macht bumm"] = {
372333,
},
["Belagert"] = {
372337,
},
["Pause if Enemies Near [DNT]"] = {
372338,
},
["[DND] Summon Mini-Boss Air 01"] = {
372340,
},
["[DNT] On Death Effect"] = {
372342,
374896,
375095,
375799,
},
["[DNT] Aura Displayed"] = {
372344,
},
["Trapped in Fishing Net [DNT]"] = {
372347,
},
["[DNT] Aura Not Displayed"] = {
372348,
401587,
401590,
401592,
401593,
401618,
401622,
401623,
401624,
},
["Heiliger Leiter"] = {
372350,
},
["[DNT] Barrier Argument + Kill Credit"] = {
372351,
},
["Scharfschützengewehr"] = {
372352,
},
["Üben"] = {
372353,
408413,
},
["Drachentaxi zum Gipfel"] = {
372356,
382961,
},
["Frömmigkeit des Manas"] = {
372358,
372362,
},
["Wachsende Glut"] = {
372360,
},
["Prügelfels"] = {
372361,
},
["Geprügelt"] = {
372365,
},
["Cosmetic Aura: Periodic Decay Missiles Create Puddles [DNT]"] = {
372367,
372401,
372402,
},
["Schallender Gesang"] = {
372370,
},
["[DNT] Enable Basic Ranged Attack"] = {
372379,
},
["[DNT] Enable Signature Attack"] = {
372380,
},
["[DNT] Enable Tank Hit"] = {
372382,
},
["[DNT] Enable Secondary Attack"] = {
372386,
},
["Drachentaxi zum Boden"] = {
372388,
},
["[DNT] Soak Training"] = {
372396,
},
["Turnierbanner"] = {
372403,
401182,
401184,
},
["Schneller Rückzug"] = {
372409,
401025,
},
["Massendesintegration"] = {
372415,
401642,
401653,
401676,
401680,
401704,
402600,
402606,
403067,
411049,
411348,
411354,
411355,
436335,
436336,
},
["Richturteilstreiber"] = {
372417,
},
["Schicksalhafte Macht: Protoformbarriere"] = {
372418,
},
["Schicksalhafte Macht: Rekonfigurationsemitter"] = {
372419,
},
["Schicksalhafte Infusion: Replizierende Essenz"] = {
372423,
},
["Schicksalhafte Macht: Replizierende Essenz"] = {
372424,
},
["Replikation"] = {
372425,
372426,
372429,
410026,
411659,
},
["Von Zera begleitet"] = {
372444,
372446,
},
["Testing Scene"] = {
372447,
},
["Eiszapfenstachel"] = {
372448,
},
["Entstellter Reißzahn"] = {
372449,
},
["[DNT] Summon Bronze Temple Crystal"] = {
372451,
},
["[DNT] AC Testing - tuning test mctest face"] = {
372453,
},
["[DNT] Dragon Crystal Reverse Missile - East"] = {
372455,
},
["Erfülltes Magma"] = {
372461,
372472,
},
["Channel: Play Harp (Nightborne Female) [DNT]"] = {
372465,
},
["Mags beschwören"] = {
372467,
372468,
},
["Scharlachrote Anpassung"] = {
372469,
372470,
},
["Channel: Look at Map [DNT]"] = {
372471,
},
["[DNT] Time Pull Complete - East"] = {
372475,
},
["Temporaler Destabilisierungsstrahl"] = {
372477,
372959,
373029,
382253,
383513,
},
["[DNT] Sonava's Conversation Ender"] = {
372479,
},
["[DNT] Kill Credit: Windyfin Corpse"] = {
372480,
},
["JustSpawned"] = {
372482,
},
["Kill Credit: Dissect Soggymaw [DNT]"] = {
372483,
},
["[DNT] RP Kill Credit"] = {
372493,
456907,
},
["Channel: Look Through Spyglass (Nightborne Male) [DNT]"] = {
372498,
},
["Bronzekristall tragen"] = {
372500,
},
["Mampf"] = {
372502,
392007,
1270771,
},
["Drachenkristallabsetzgeschoss - Siaszerathel"] = {
372504,
},
["Ursocs Zorn"] = {
372505,
377210,
},
["[DNT] Ping Beleaguered Explorers"] = {
372506,
},
["Schattenzauberstab"] = {
372508,
},
["Hand materials to Kuliqa [DNT]"] = {
372509,
},
["Kuliqa makes weapons [DNT]"] = {
372513,
},
["Heiliger Foliant"] = {
372515,
},
["Zera rufen"] = {
372518,
},
["Zera freigeben"] = {
372520,
372521,
},
["Create Decay Puddle [DNT]"] = {
372525,
},
["Herr über die Zeit"] = {
372527,
},
["Abscheuliches Lachen"] = {
372529,
},
["Rubinspeer"] = {
372533,
373203,
},
["Dragonflight Scaling Aura"] = {
372534,
},
["[DNT] Sonava's Conversation Restarter"] = {
372537,
},
["Spitze des Eises"] = {
372539,
372540,
395372,
},
["Summon Bronze Temple Crystal - Zera"] = {
372541,
},
["Versengende Feuersalve"] = {
372542,
372543,
372548,
373084,
373089,
},
["Dragon Crystal Dropoff Missile - Andantenormu"] = {
372547,
},
["Blutrünstiges Heulen"] = {
372553,
},
["Giftfalle"] = {
372558,
372560,
372562,
432152,
432153,
448536,
448543,
},
["Bindender Speer"] = {
372561,
372583,
372605,
373540,
373541,
383774,
395540,
},
["Kühner Hinterhalt"] = {
372566,
372570,
},
["[DNT] Lathos zapped"] = {
372569,
},
["Elementerfüllter Raketenhelm"] = {
372573,
372576,
382371,
},
["Wissen erschließen"] = {
372578,
},
["Ryneas Sturmschild"] = {
372579,
},
["Uralte Lehren"] = {
372580,
373662,
388023,
388024,
388025,
},
["Tuskarrspeerstoß"] = {
372582,
},
["Vergessenes Ritual"] = {
372584,
},
["Azurblauer Feschfisch"] = {
372585,
},
["Überlebensausrüstung, Zukunft der Primalisten"] = {
372586,
},
["Teleport Underwater (DNT)"] = {
372588,
},
["Rune der Besserung"] = {
372599,
382721,
382728,
},
["Rune des Feuers"] = {
372602,
},
["Verfrühtes Erwecken"] = {
372603,
},
["Dragonflight"] = {
372604,
},
["Drachenruhe"] = {
372606,
395116,
},
["Aufstieg gen Himmel"] = {
372610,
376744,
386451,
1227916,
},
["Stasis rufen"] = {
372613,
},
["Zeit zum Trampolinhüpfen!"] = {
372614,
},
["Glutreichweite"] = {
372615,
},
["Himmlische Lohe"] = {
372616,
372617,
},
["Verwundbares Fleisch"] = {
372618,
},
["Welpen schlüpfen lassen"] = {
372619,
373159,
},
["Empfindlich"] = {
372620,
373808,
},
["Resonanzkugel"] = {
372623,
372650,
372652,
372684,
382071,
},
["Chaotische Essenz"] = {
372625,
372626,
372627,
372628,
372630,
372631,
372633,
372634,
372640,
372641,
385020,
},
["Chaotisches Partikel"] = {
372635,
372636,
},
["Chaotische Zerstörung"] = {
372638,
},
["Schicksalhafte Infusion: Chaotische Essenz"] = {
372639,
},
["Schicksalhafte Macht: Chaotische Essenz"] = {
372642,
},
["[DND] Create Node Proximity Trigger"] = {
372643,
},
["[DND] Player Approaches"] = {
372644,
},
["+1 Portalenergie gewähren"] = {
372645,
},
["Uraltes Portal ermächtigen"] = {
372646,
},
["Schicksalhafte Macht: Schöpfungsfunke"] = {
372647,
},
["[DNT] Client A - Obsidian Citadel"] = {
372649,
372651,
},
["Conversation Aura: Talk [DNT]"] = {
372653,
439280,
1236768,
},
["Possible Future You [DNT]"] = {
372654,
372655,
372658,
},
["[DNT] Beam on Eternus Bubble"] = {
372659,
373163,
376610,
},
["Ladungsköder"] = {
372666,
390568,
390571,
390588,
390589,
390596,
390602,
},
["Crystal Shatter [DNS]"] = {
372668,
372669,
372671,
},
["Bolzenwerfer der Djaradin"] = {
372670,
},
["Verderbnisinfusion"] = {
372674,
372711,
396101,
},
["[DNT] Phase Out"] = {
372675,
397545,
},
["[DNT] Plains Hunting Party"] = {
372679,
},
["Szene mit Khadgar"] = {
372681,
},
["Urzeitliche Kälte"] = {
372682,
373589,
},
["Kalte Klauen"] = {
372683,
373803,
1305233,
1305234,
},
["Urzeitliche Infusion"] = {
372693,
405452,
405453,
},
["Ausgrabungsschlag"] = {
372696,
372710,
1305201,
},
["Gezackte Erde"] = {
372697,
394924,
394925,
394926,
},
["[DNT] Condition check trigger convo delay"] = {
372699,
},
["[DNT] Tyrannikus Fight Animation"] = {
372708,
},
["Start: Boat Landing RP [DNT]"] = {
372712,
383050,
383051,
383052,
},
["Furbolg Smash (DNT)"] = {
372715,
},
["Uralter Dynamo"] = {
372716,
},
["Irdene Splitter"] = {
372718,
415489,
},
["Dragonscale Basecamp Waygate Recharging [DND]"] = {
372721,
},
["Node 5 Waygate Recharging"] = {
372722,
},
["Node 6 Waygate Recharging"] = {
372723,
},
["Unlearn Reset Cooldown [DND]"] = {
372724,
},
["Channel: Carry Crate (Reliquary 01) [DNT]"] = {
372729,
},
["Toxic Phial Tracking Aura (DNT)"] = {
372734,
},
["Channel: Carry Barrel (Reliquary 01) [DNT]"] = {
372737,
},
["Channel: Carry Jar (Reliquary 02) [DNT]"] = {
372738,
},
["Channel: Carry Bookstack (Reliquary 03) [DNT]"] = {
372740,
},
["Channel: Carry Reliquary Supplies (Crate,Barrel,Jar,Books) [DNT]"] = {
372741,
},
["Eisschild"] = {
372743,
372749,
384933,
1292220,
},
["Fleisch vernichten"] = {
372745,
},
["Luftangriffsziel"] = {
372746,
406109,
},
["[DNT] Decay Ancient Destroying"] = {
372747,
},
["Teleport To Safe Loc [DNT]"] = {
372748,
},
["Jeans Glücksfisch beschwören"] = {
372750,
},
["[DNT] Client B - Obsidian Citadel"] = {
372753,
372754,
},
["Post RTC Conversation [DNT]"] = {
372755,
},
["Geoscanner Test [DNS]"] = {
372758,
},
["Gotteswort"] = {
372760,
},
["Göttliche Gunst: Züchtigung"] = {
372761,
},
["Ausgelaugten Azurkristall benutzen"] = {
372762,
},
["Gnoll Ambush Conversation"] = {
372767,
},
["Ausrichten"] = {
372769,
377620,
377636,
440749,
440753,
440755,
440756,
1232100,
1232101,
1232102,
1232132,
},
["Drachenreiterenergie"] = {
372771,
372773,
},
["Teleport To Boat Loc [DNT]"] = {
372772,
},
["Training - Spell Visual (YGR)"] = {
372774,
},
["[DNT] Arcane Door"] = {
372776,
},
["Combat Phase Enabler [DNT]"] = {
372779,
},
["Dunkelmondkartenset: Ysera"] = {
372780,
372786,
},
["Göttliche Gunst: Refugium"] = {
372783,
},
["Gotteswort: Refugium"] = {
372784,
372787,
},
["Ausgerüsteter Gegenstand Begleiterverfolger"] = {
372785,
},
["Resonierende Scheibe"] = {
372788,
},
["[DNT] Primalist Protection"] = {
372789,
},
["Uktulut Backwater - Force Reaction 1 [DNT]"] = {
372790,
},
["Göttliche Gunst: Epiphanie"] = {
372791,
},
["Knockback Big [DNT]"] = {
372792,
},
["Den Luftraum säubern"] = {
372805,
386563,
386566,
386715,
386716,
414451,
414502,
414528,
414852,
414983,
417213,
},
["Ipko tragen"] = {
372806,
},
["Fütterung abbrechen"] = {
372807,
386567,
386718,
},
["Eiskalter Splitter"] = {
372808,
},
["Drop Ipko [DNT]"] = {
372813,
},
["Ipko fallen gelassen"] = {
372816,
},
["Gifttautoxin"] = {
372823,
},
["Schlammbarriere"] = {
372828,
},
["Erfrischende Mischung"] = {
372829,
},
["Ipko Not Returned [DNT]"] = {
372833,
},
["Erhebende Mischung"] = {
372834,
},
["Lichtbrunnenschöpfer"] = {
372840,
},
["Architektonische Stabilisierung"] = {
372841,
},
["Frostatemarachnid"] = {
372842,
372843,
373336,
},
["Lichtbrunnenauslöser"] = {
372845,
},
["Ausgerüsteter Gegenstand Totemverfolger"] = {
372848,
},
["Kältesturm"] = {
372851,
372961,
383925,
383984,
384001,
384002,
384097,
385518,
385621,
395186,
397076,
397077,
401848,
1307308,
1311543,
1312761,
},
["Szene: Verlassen des Lagers Antonidas"] = {
372852,
},
["Sengende Hiebe"] = {
372858,
372859,
},
["Erstickende Blase"] = {
372862,
454524,
},
["Ritual der Lohenbindung"] = {
372863,
372864,
372865,
1309540,
},
["Azurkristall aufladen"] = {
372866,
},
["Fleeing! [DNT]"] = {
372890,
372942,
},
["Wingrest Embassy Waygate Recharging [DND]"] = {
372903,
},
["Rubinaffinität"] = {
372904,
376889,
},
["Emerald Gardens Waygate Recharging [DND]"] = {
372905,
},
["Portal der Brackenfellrandgebiete lädt sich wieder auf"] = {
372906,
},
["Torghast Template [DNT]"] = {
372907,
},
["Steine werfen"] = {
372908,
383057,
},
["Rubinaffinität x2"] = {
372909,
},
["Rubinaffinität x3"] = {
372910,
},
["Smaragdaffinität"] = {
372911,
},
["Smaragdaffinität x2"] = {
372912,
},
["Smaragdaffinität x3"] = {
372913,
},
["Azuraffinität"] = {
372914,
376890,
},
["Azuraffinität x2"] = {
372915,
},
["Azuraffinität x3"] = {
372916,
},
["Obsidianaffinität"] = {
372917,
},
["Obsidianaffinität x2"] = {
372918,
},
["Obsidianaffinität x3"] = {
372919,
},
["Bronzeaffinität"] = {
372920,
},
["Bronzeaffinität x2"] = {
372921,
},
["Bronzeaffinität x3"] = {
372922,
},
["Sättigende Nahrung"] = {
372923,
},
["Vermächtnis der Weisheit"] = {
372929,
404408,
},
["(Cosmetic) Blacksmithing"] = {
372930,
372931,
},
["Vermächtnis des Wissens"] = {
372932,
},
["Vermächtnis der Macht"] = {
372933,
},
["Node 7 Waygate Recharging"] = {
372934,
},
["Abgenutzte Diamantschuppe"] = {
372935,
},
["Belebter Ruß"] = {
372936,
372937,
},
["Krallengezeichnete Aegis"] = {
372938,
},
["Pulsierende Eierschale"] = {
372939,
},
["Brüllen in der Flasche"] = {
372940,
373020,
},
["Neue Kräftigung"] = {
372945,
1266740,
1266743,
},
["Energiegeladene Membran"] = {
372946,
},
["Kolossaler Reißzahn"] = {
372948,
},
["Sengende Kohlen"] = {
372950,
},
["Zeitblasenstrahl"] = {
372952,
},
["Unerbittliches Wachstum"] = {
372953,
},
["Feuriger Schmelztiegel"] = {
372954,
372956,
},
["Antiker Schwurstein"] = {
372958,
},
["Channel: Kirin Tor Falling Debris [DNT]"] = {
372962,
},
["Falling Debris Arcane Bubble [DNS]"] = {
372964,
},
["Hidden (DNT)"] = {
372967,
372968,
},
["Fire Cannon (DNT)"] = {
372977,
372982,
},
["Feuer ermächtigen"] = {
372979,
},
["[DNT] Procession Kill Credit"] = {
372981,
},
["[DNT]Lord Basilton Summon in Hay"] = {
372987,
},
["Eisbollwerk"] = {
372988,
},
["Falling Debris Arcane Area [DNS]"] = {
372992,
},
["Schneller Spektraldrache"] = {
372995,
},
["Chieftain Takes Ipko [DNT]"] = {
373000,
},
["Abandon Ipko [DNT]"] = {
373001,
},
["Schwelgen in Dunkelheit"] = {
373003,
},
["Spektraler Sprössling"] = {
373005,
373008,
},
["End RTC: Proto-Dragon Arrival [DNT]"] = {
373006,
},
["Start RTC: Proto-Dragon Arrival [DNT]"] = {
373007,
},
["Szene: Hügel mit großem Baum verlassen"] = {
373009,
},
["Elemental Attack [DNT]"] = {
373012,
407716,
},
["[DNT] Release the Hounds Kill Credit Collars"] = {
373013,
},
["Szene: Fischeraußenposten verlassen"] = {
373014,
},
["Lodernde Salve"] = {
373017,
},
["Peitscher beschwören"] = {
373024,
373936,
383062,
},
["Träumt"] = {
373030,
421216,
427287,
1262428,
},
["Azurblauen Verteidiger ermächtigen"] = {
373031,
},
["Schlammplatschen"] = {
373034,
},
["Welpen erwecken"] = {
373037,
373046,
374016,
374035,
374754,
375490,
384346,
385632,
385641,
396065,
1305839,
},
["Geheiligte Bastion"] = {
373038,
},
["Alexstraszas Verwandlung"] = {
373039,
373044,
373246,
373247,
373306,
373337,
},
["[DNT] Titan Barrier Visual"] = {
373040,
},
["Profane Maßlosigkeit"] = {
373041,
},
["Cancel Ipko Dropped [DNT]"] = {
373045,
},
["[DNT] Time Beam Ping"] = {
373047,
},
["Indemnität"] = {
373049,
},
["Lichtblick"] = {
373050,
},
["Lektion in Demut"] = {
373052,
},
["Träume aus dem Abgrund"] = {
373054,
},
["Tücke"] = {
373058,
374358,
},
["I.R.R.E.S.T."] = {
373061,
},
["[DNT] Timelings Spawn"] = {
373062,
},
["Seil heruntertreten"] = {
373064,
},
["Seil verschwinden lassen"] = {
373070,
},
["Seilpeitscher"] = {
373072,
373092,
373112,
},
["Summon Scavengers [DNT]"] = {
373073,
},
["Angriff bereit"] = {
373076,
374326,
},
["Play RTC: Raszageth Entrance [DNT]"] = {
373078,
},
["Summon Timeless Causality - East"] = {
373081,
},
["Library of Alexstrasza Quest KC [DNT]"] = {
373082,
373992,
373993,
373994,
373995,
373996,
},
["Dragonflight Prologue Uldaman Quest Launch"] = {
373083,
},
["Veränderliche Treue"] = {
373086,
},
["Summon Timeless Causality - West"] = {
373090,
},
["Play RTC: Raszageth Retreat [DNT]"] = {
373094,
},
["[DNT] Client C - Obsidian Bulwark"] = {
373095,
373096,
},
["Play RTC: Wrathion Argument [DNT]"] = {
373098,
},
["[DNT] Apply Auras"] = {
373101,
},
["[DNT] Client D - Obsidian Bulwark"] = {
373106,
373107,
},
["Kopfgeld: Kritischer Trefferwert"] = {
373108,
},
["[DNT]Fire Elemental Steam Effect"] = {
373109,
},
["Schlackekrallen"] = {
373111,
},
["Kopfgeld: Tempo"] = {
373113,
},
["Kopfgeld: Meisterschaft"] = {
373116,
},
["I.R.R.E.S.T.-Ereignis"] = {
373120,
},
["Kopfgeld: Vielseitigkeit"] = {
373121,
},
["[DNT]Fire Elemental Beam Cosmetic"] = {
373126,
},
["[PH] Primalist Keystone"] = {
373127,
},
["Dunkler Tadel"] = {
373129,
373130,
400169,
400171,
400187,
1232592,
1232615,
},
["Schwarzschuppenflehen"] = {
373135,
373138,
},
["Lebensspendender Atem"] = {
373140,
373141,
},
["Wildlife Name Override [DNT]"] = {
373145,
373146,
373147,
373148,
373149,
373150,
373691,
},
["Raszageth Ambience (DNT)"] = {
373151,
},
["[DNT] Storm POI Visual"] = {
373157,
397393,
},
["[DNT] Wind Lift Visual"] = {
373158,
},
["Elemente absorbieren"] = {
373160,
373161,
},
["Elementarabsorption"] = {
373164,
373166,
373167,
373168,
373169,
373170,
1247253,
},
["Cosmetic Transform: Titan Watcher Maiden [DNT]"] = {
373165,
},
["Released (DNT)"] = {
373174,
383680,
},
["Strenge Disziplin"] = {
373180,
373183,
},
["Sandovren befreit, Gespräch"] = {
373182,
},
["[DNT] Lathos sacrifice"] = {
373186,
},
["[DNT] Kill Credit - Pulling Door Bubble"] = {
373187,
},
["Abenddämmerung"] = {
373188,
},
["Pfad des Grafen"] = {
373190,
},
["Pfad der gequälten Seele"] = {
373191,
},
["Pfad der Ersten"] = {
373192,
},
["[DNT] Chromie Change to Dragon Form - Spell Ping"] = {
373193,
},
["[DNT] Cancel Snowstorm"] = {
373199,
},
["[DNT] Activate Cage One"] = {
373205,
},
["Regel 1"] = {
373207,
},
["[DNT] Change Gnoll Name"] = {
373209,
},
["Gedankenfresser"] = {
373210,
},
["Kill Credit: Primalist Portal"] = {
373211,
397433,
397434,
397435,
},
["Heimtückischer Zorn"] = {
373212,
373213,
},
["Regel 2"] = {
373214,
},
["[DNT] Tell Gnoll to go Aggro"] = {
373215,
},
["[DNT] Crystals Empower Player Staff"] = {
373216,
},
["Blutige Lehren"] = {
373218,
},
["[DNT] Activate Cage Two"] = {
373219,
},
["[DNT] Crystals Empower Player Staff - Bunny React"] = {
373220,
},
["Verwünschung"] = {
373221,
453087,
},
["Zunderhund 1 beschwören"] = {
373222,
373224,
},
["Tributverweigerung"] = {
373223,
},
["[DNT] Gnoll says Probably"] = {
373225,
},
["Nagender Wahnsinn"] = {
373229,
},
["Weisheitsspeichergerät"] = {
373230,
},
["Leerenbeherrschung"] = {
373232,
373234,
1228203,
},
["Heiliger Drachenschlag"] = {
373235,
373236,
397647,
397648,
397649,
397650,
397651,
397652,
},
["Alvi Cave Approach Trigger - Nori Poisoned"] = {
373237,
},
["Regel 3"] = {
373238,
},
["Eisbindung"] = {
373239,
397252,
397253,
397254,
397255,
397256,
397257,
397258,
397259,
397260,
397261,
397262,
},
["Regel 4"] = {
373240,
},
["Regel 5"] = {
373241,
},
["Regel 6"] = {
373242,
},
["Regel 7"] = {
373243,
},
["Antwort auf eine Frage"] = {
373244,
},
["Strahl auf Eternusblase"] = {
373252,
373254,
},
["[DNT] Kill Credit - Drain Time Crystals"] = {
373260,
},
["Zeitkristall auslaugen"] = {
373261,
},
["Pfad des gefallenen Wächters"] = {
373262,
},
["Schicksalhaftes Potenzial"] = {
373264,
374653,
374654,
},
["Eisiger Zorn"] = {
373265,
374087,
},
["Schicksalhafte Bestimmung"] = {
373266,
374656,
374657,
},
["Götze von Yogg-Saron"] = {
373273,
373276,
},
["Pfad des Schrottprinzen"] = {
373274,
},
["Götze von N'Zoth"] = {
373280,
},
["Arcane Barrage (DNT)"] = {
373282,
},
["Kal Fly In (DNT)"] = {
373283,
},
["Kalec Assault (DNT)"] = {
373284,
},
["Dragons Reunited (DNT)"] = {
373285,
},
["Kal and Khadgar Leave (DNT)"] = {
373286,
},
["Black Dragon Touched Hammer Bonus (DNT)"] = {
373288,
},
["Recharge Waygate [DND]"] = {
373292,
},
["Barriere beschwören"] = {
373294,
},
["Group Leaves (DNT)"] = {
373296,
},
["Oathstone Claimed (DNT)"] = {
373297,
},
["Departure Visual [DND]"] = {
373298,
},
["Caddy Leaves (DNT)"] = {
373302,
},
["Cancel 66671 (DNT)"] = {
373303,
},
["Wachstum bannen"] = {
373307,
373363,
373398,
374009,
406262,
},
["End Caster's Encounter If No Living Players [DNT]"] = {
373308,
373309,
},
["Götze von Y'Shaarj"] = {
373310,
373316,
},
["Whelp Eating [DNT]"] = {
373311,
},
["Channel: Whelp Eating [DNT]"] = {
373312,
},
["Burst! [DNT]"] = {
373313,
384742,
},
["[DNT] Time Bubble Beam"] = {
373314,
395221,
},
["Fixate Lockout"] = {
373321,
},
["[DNT] Q04 - Abandon Event"] = {
373322,
},
["Spawn Whelp [DNT]"] = {
373333,
},
["Egg Reset [DNT]"] = {
373335,
},
["Conversation Aura: Talk/Roar/Laugh/Threaten [DNT]"] = {
373345,
376376,
},
["[DND] Focus Test"] = {
373346,
373350,
},
["Defekter Tarner 54"] = {
373351,
},
["Talk>React2 [DNT]"] = {
373352,
},
["Threaten>React1 [DNT]"] = {
373353,
},
["Wachstum bannen, Version 2"] = {
373354,
},
["Wurzel ziehen"] = {
373356,
373365,
373402,
454568,
},
["Gorloc Wind Cast [DNT]"] = {
373357,
},
["DragonSpit>Dodge (Proto-Dragon Fire) [DNT]"] = {
373361,
},
["Sparring Aura: AttackUnarmed/DragonSpit [DNT]"] = {
373362,
},
["Vampirklauen"] = {
373364,
},
["Channel: Perch [DNT]"] = {
373366,
},
["I.R.R.E.R. zerstören"] = {
373367,
},
["[DNT]Air Elemental Spawn on Sand Piles"] = {
373368,
},
["[DNT]Trigger Bloodfeaster Spawn"] = {
373369,
},
["Falling Death (Stun, Untrackable, Immune)"] = {
373374,
},
["Der urzeitliche Weg"] = {
373378,
},
["Lüge der Aspekte"] = {
373379,
},
["Gabe der Inkarnationen"] = {
373382,
},
["Laterne von Karkut"] = {
373385,
},
["Macht des Raureifs"] = {
373389,
},
["Disoriented [Unused/DNT/Not WAI]"] = {
373390,
},
["KCtP: Totem Placed [DNT]"] = {
373393,
},
["Boss 4 besiegt"] = {
373396,
},
["Zeitabsorption"] = {
373401,
},
["Gespinstausbruch"] = {
373403,
373405,
373407,
373408,
374017,
390800,
390802,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) [DNT]"] = {
373404,
},
["Fallschreiter beschwören"] = {
373411,
373412,
374979,
374980,
},
["Whirling Updraft Alternate [DNT]"] = {
373413,
},
["Dragonriding: AdvFlyRight [DNT]"] = {
373414,
373956,
390948,
},
["Fallschreiter beschwören, zurücksetzen"] = {
373421,
},
["Dragonriding: AdvFlyRoll (+AdvFlyRollEnd) [DNT]"] = {
373422,
},
["Tutaqan confirm ritual start [DNT]"] = {
373423,
},
["Fesselspeer"] = {
373424,
373433,
373652,
374476,
374479,
375057,
389160,
389161,
389164,
389166,
396424,
396672,
},
["Wegweiser"] = {
373425,
373815,
},
["Unentrinnbare Qual"] = {
373427,
373441,
373442,
},
["[DNT] Ruriq Ride Boat"] = {
373430,
},
["Can Have Guardian at Fishing Outpost [DNT]"] = {
373431,
},
["Ipko lantern removed [DNT]"] = {
373432,
},
["Beschwörung aufrechterhalten: Norukk"] = {
373434,
},
["Norukk beschwören"] = {
373436,
},
["Kirin Tor Mail Boxes Aura Cosmetic (DND)"] = {
373437,
},
["Ruriq beschwören"] = {
373439,
373440,
},
["Hit By Mail [DNT]"] = {
373443,
384039,
},
["Post werfen"] = {
373444,
1285576,
},
["Elementarer Schutz"] = {
373448,
381650,
},
["Kill Credit: Ipko ritual [DNT]"] = {
373449,
},
["Segen der Erneuerung"] = {
373455,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash"] = {
373459,
},
["Verstärkung der Primalisten herbeirufen"] = {
373460,
},
["Assassinin der Splitterflammen erschaffen"] = {
373461,
},
["Konzentrierte Essenz des Wassers"] = {
373463,
},
["Summon Edress"] = {
373472,
},
["Archivarin Edress beschwören"] = {
373476,
},
["(DNT) RIVER RAPIDS RIDE: Override Spells"] = {
373480,
},
["Machtwort: Leben"] = {
373481,
400054,
440678,
},
["Opulente Offensive"] = {
373485,
373486,
},
["Stellt Post zu!"] = {
373488,
},
["Auf den Scheiterhaufen mit mir!"] = {
373489,
},
["[DND] Scenario Area Trigger - Tirisfall"] = {
373491,
},
["[DND] Scenario Area Trigger - Un'Goro"] = {
373492,
},
["Conversation Launcher [DNT]"] = {
373496,
373522,
373525,
376401,
376402,
376403,
376404,
376405,
376406,
},
["Signal an Majordomus Selistra"] = {
373501,
373566,
373567,
373568,
373865,
},
["Kill Credit: Corpses Examined [DNT]"] = {
373510,
},
["[DNT] Heart over Head Cast"] = {
373511,
},
["Portal nach Mechagon"] = {
373517,
1269628,
},
["Carrying Bronze Egg [DNT]"] = {
373518,
},
["Carrying Ruby Egg [DNT]"] = {
373519,
},
["Carrying Green Egg [DNT]"] = {
373520,
},
["Saat des immer brennenden Feuers"] = {
373523,
373529,
373538,
373539,
373624,
373625,
373870,
375480,
375481,
387510,
},
["[DNT] Centaur Sign Language"] = {
373524,
374376,
425789,
425791,
425818,
426252,
},
["Klingenwinde"] = {
373526,
376802,
384095,
384099,
385484,
385644,
386872,
389266,
},
["Belebter Kammerbeschützer"] = {
373530,
373533,
373536,
},
["Belebter Verteidiger"] = {
373531,
},
["Spawn Hunting Tracking Area Trigger"] = {
373534,
},
["Bronzestrahl auf Portal"] = {
373542,
},
["[DNT/UNUSED] Receive Air Key"] = {
373543,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash FISH"] = {
373548,
},
["[DNT] Rymek's Disc"] = {
373550,
},
["[DNT] RIVER RAPIDS RIDE: Fish Target Visual"] = {
373551,
},
["Hypnosefledermaus"] = {
373552,
373558,
373560,
},
["Flammenfragmente verschmelzen"] = {
373564,
},
["Temporalpartikel auslaugen"] = {
373569,
},
["Hypnose"] = {
373570,
373618,
},
["Sendrax' Wacht"] = {
373579,
},
["Maintain Summon: Sendrax [DNT]"] = {
373580,
},
["Drakonisches Abbild beschwören"] = {
373582,
373658,
384223,
},
["Tutaqan responds to help [DNT]"] = {
373584,
},
["Winde der Inseln"] = {
373586,
373596,
378392,
},
["Mail Aura Cancel"] = {
373587,
},
["Garnisonssignet erhalten"] = {
373588,
},
["[DNT] Temporal Mote - Cosmetic"] = {
373590,
},
["Hagelschritt"] = {
373592,
373600,
373604,
},
["[DNT] Temporal Mote Drained"] = {
373594,
},
["Siechende Infektion"] = {
373595,
396303,
396304,
396305,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash BIG"] = {
373598,
},
["Küstenschnapper beschwören"] = {
373599,
},
["Auftrag erledigt"] = {
373601,
},
["Aschenscherbenformation"] = {
373603,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Spray"] = {
373605,
},
["Kill Credit Egg [DNT]"] = {
373609,
},
["Kill Credit Egg 2 [DNT]"] = {
373610,
},
["Kill Credit Egg 3 [DNT]"] = {
373611,
},
["Kill Credit Egg 4 [DNT]"] = {
373612,
},
["Carrying Blue Egg [DNT]"] = {
373613,
},
["Territorialer Ottuk"] = {
373615,
373616,
},
["Vorstoß!"] = {
373617,
},
["Belebte Aschenscherbe"] = {
373619,
},
["[DNT] Ping Dryad"] = {
373620,
},
["Be-ei-ndruckende Sorgfalt"] = {
373623,
},
["[DNT] Destroy Seeds"] = {
373626,
373673,
},
["[DNT] Seed Credit"] = {
373627,
},
["Geborgter Atem"] = {
373629,
},
["Langdolchstich"] = {
373632,
373789,
373792,
},
["Misericordia"] = {
373633,
},
["Magmawerfer der Djaradin"] = {
373635,
},
["[DNT] Area Damage"] = {
373639,
},
["[DNT] Allied Murloc - Parachute Down"] = {
373640,
},
["Friedlicher Ottuk"] = {
373641,
373642,
},
["Urzeitliche Lavaleitung"] = {
373643,
376703,
},
["Pflichtbewusster Ottuk"] = {
373644,
373645,
},
["Summon Tracks Periodic Aura"] = {
373648,
},
["Fußspur beschwören"] = {
373649,
},
["Cancel Tracks Periodic Aura"] = {
373650,
},
["Stormsunder Crater Offensive Phase"] = {
373651,
},
["[DND] Storm Marker - Air - Prop Visual"] = {
373655,
},
["Decaying (DNT)"] = {
373656,
373669,
},
["Alle Fußspuren verschwinden lassen"] = {
373657,
},
["Jagdziel zuwenden"] = {
373663,
},
["[DNT] Ping Titan Watcher Interior"] = {
373666,
397786,
},
["Cancel Ottuk auras [DNT]"] = {
373668,
},
["[DNT] Test - Upside Down Static Creature"] = {
373675,
},
["Teleport zum Lager Antonidas"] = {
373676,
},
["Frostüberladung"] = {
373680,
373686,
373688,
},
["[DNT]Water Elemental Beam Cosmetic"] = {
373682,
412042,
},
["Ping Battlefield Conditions [DNT]"] = {
373683,
373684,
},
["Calling the Hunting Party - Alert [DNT]"] = {
373685,
},
["[DNT] Gelikyr Overlook Water Beam"] = {
373687,
},
["[DNT] Test - Upside Down Basilisk"] = {
373689,
464088,
},
["Weggeblasen!"] = {
373690,
},
["Berührung des Verfalls"] = {
373698,
373804,
},
["[DNT]9.2.5 Season 4 - Boss Tracking Aura"] = {
373701,
},
["Murloc You - 2"] = {
373706,
373708,
},
["Murloc-Ich"] = {
373707,
373709,
},
["Calling the Hunting Party - Quest Launch [DNT]"] = {
373711,
},
["Für die Jagd gerüstet"] = {
373712,
373987,
},
["Summende Geode"] = {
373713,
373714,
373715,
373716,
373717,
},
["Hunt Target Health Tracker Aura"] = {
373720,
},
["Holding Hunting Horn [DNT]"] = {
373721,
},
["Murlocversion als Wächter aufheben"] = {
373723,
},
["Fluchmal des Lichdrachen"] = {
373726,
373728,
373730,
},
["[DNT] Sefin - Murloc Cosmetic"] = {
373731,
},
["Drachenstoß"] = {
373733,
373735,
384978,
},
["Begleiter überschreiben"] = {
373736,
},
["Spear Impact [DND]"] = {
373738,
},
["Channel: Decay Missiles (DNT)"] = {
373741,
373743,
},
["Boshafter Welpling"] = {
373748,
373751,
},
["Dragonriding: Anim Replacements [DNT]"] = {
373750,
},
["Phase: Blacktalons Stealthed"] = {
373752,
},
["[DNT] Bronze Dragon Transform"] = {
373754,
},
["Dragonriding: AdvFlyFlapUp (One-Shot) [DNT]"] = {
373757,
},
["DNT] RIVER RAPIDS RIDE VFX: Fish Caught Splash"] = {
373759,
},
["Leerentest"] = {
373764,
400885,
},
["Zeitblase"] = {
373773,
},
["Deadly Poison"] = {
373774,
},
["Chronostabilisierung"] = {
373775,
},
["Carrying Dolphin [DNT]"] = {
373776,
},
["Felsgefängnis"] = {
373777,
},
["[DNT] Time Bubble Broken"] = {
373778,
},
["Start Event: Ride to Life Pools [DNT]"] = {
373779,
},
["Weakening Poison"] = {
373784,
},
["Light Handle [DND]"] = {
373787,
},
["Drachentaxi zum Schlachtfeld"] = {
373788,
},
["Langdolch einsetzbar!"] = {
373790,
},
["Common Handle [DND]"] = {
373791,
},
["Don't Shoot Me [DNT]"] = {
373794,
},
["Spuren finden beschwören"] = {
373795,
},
["Szene abspielen: Treffen der Allianz"] = {
373796,
},
["Szene abspielen: Treffen der Horde"] = {
373797,
},
["Fährtenleser zwei"] = {
373806,
},
["Köder beschwören"] = {
373811,
},
["Lure Summon Area Trigger"] = {
373816,
},
["Gestörte Arbeit"] = {
373819,
385102,
},
["[DNT] Murloc You (H) - Idle Summon"] = {
373821,
},
["Himmlisches Raster"] = {
373822,
373836,
},
["[DNT] Murloc You (H) - Idle Summon - 2"] = {
373825,
},
["[DNT] Murloc You - Idle Summon - 4"] = {
373828,
},
["Conversation on Approach"] = {
373829,
},
["[DNT] Murloc You (A) - Idle Summon - 2"] = {
373830,
},
["[DNT] Murloc You (A) - Idle Summon"] = {
373831,
},
["Signal Flare [DNT]"] = {
373832,
},
["Ruf von Ysera"] = {
373834,
},
["Szene: Küstenfeldexperiment der Gorloc"] = {
373837,
},
["Create Fire Pylon Area Trigger [DNT]"] = {
373838,
},
["Summon Familiar Point 1"] = {
373839,
},
["Himmlische Illusion"] = {
373840,
373903,
},
["Summon Naleidea's Familiar Aura"] = {
373842,
},
["Create Large Scenario Kill Credit Area Trigger"] = {
373843,
},
["Tyrs Bürde"] = {
373846,
},
["[DND] Elementally Imbued Vision"] = {
373850,
377737,
},
["[DNT] Teleport to Gleamlet"] = {
373853,
},
["AICast: Kauterisieren"] = {
373856,
},
["Loyales Magmammut"] = {
373859,
},
["Amella Carrying Red Egg [DNT]"] = {
373860,
},
["[DND] Create Area Trigger - Chilling Winds"] = {
373863,
},
["Kill Credit Egg 5 [DNT]"] = {
373864,
},
["Zeitgeladen"] = {
373866,
374309,
386355,
},
["[DNT] Boss Health"] = {
373867,
},
["Beute von Tyrs Urteil"] = {
373871,
},
["Sprudelnder Schlamm"] = {
373872,
375318,
381770,
390210,
},
["Tyrs Wachsamkeit"] = {
373874,
373900,
374225,
},
["Cosmetic - Chains (Base -> Chest, Thinner, Straight)"] = {
373875,
},
["Tyrs Urteil"] = {
373876,
373885,
374223,
456115,
456118,
},
["Wurfsachen der Murlocs"] = {
373877,
373878,
373879,
373880,
373881,
373882,
373883,
373884,
},
["[DNT] Ward"] = {
373888,
},
["[DNT] Ward Periodic"] = {
373889,
},
["[DND] Create Area Trigger - Dustcloud"] = {
373891,
},
["[DNT] Earth Props"] = {
373892,
},
["[PH] Swipe"] = {
373894,
},
["Verwelkende Fäulnis"] = {
373896,
},
["[DNT] Ping Scaleguard"] = {
373901,
},
["Gefrorener Pfad"] = {
373904,
},
["Himmlisches Sengen"] = {
373908,
},
["Himmlische Energie"] = {
373910,
},
["[DNT] Finduin's Armor"] = {
373911,
},
["[DNT] Gillvanas Shoots Bow - Missile"] = {
373916,
415632,
},
["Rennen beendet"] = {
373922,
373951,
},
["Erbarmungslose Schläge"] = {
373923,
},
["Ausbreitende Unterkühlung"] = {
373930,
},
["Heftiger Frost"] = {
373931,
373934,
},
["Irdenes Zerbröckeln"] = {
373935,
},
["Tyrs Segen"] = {
373937,
374085,
394716,
},
["Kill Credit für Hinterhalt 1"] = {
373938,
},
["Verrottungsexplosion"] = {
373939,
373940,
373941,
454583,
},
["Totem des Fäulnisbruchs"] = {
373942,
373944,
373950,
},
["Sparring Aura: Attack1H - Faster [DNT]"] = {
373948,
1216540,
1245047,
1284957,
},
["[DNT] Missile: Summon Time Motes"] = {
373949,
},
["[DNT] Summon Time Mote"] = {
373952,
},
["[DND] Warded"] = {
373953,
},
["Salamander erschaffen"] = {
373954,
},
["[DNT] Pick Up Time Mote"] = {
373957,
},
["[DNT] Time Mote Power Bar Empty"] = {
373958,
},
["Dragonriding: AdvFlyForwardGlide [DNT]"] = {
373959,
},
["Verfallende Stärke"] = {
373960,
373961,
374186,
387106,
387210,
396161,
454585,
},
["[DNT] Add Aura Stacks - Time Power (AOE +1)"] = {
373962,
},
["[DNT] Add Aura Stacks - Time Power (1)"] = {
373963,
},
["[DNT] Time Power"] = {
373965,
},
["Sturmberührter Brüffelch"] = {
373967,
},
["Misericordiastich"] = {
373978,
},
["Ahnentalisman der Anmut"] = {
373979,
},
["Kopfgeldbezahlung"] = {
373981,
373982,
373983,
373984,
},
["Schildhandlangdolch"] = {
373986,
},
["Drachenvorlagentransformation"] = {
373989,
373990,
373991,
374003,
374004,
},
["[DNT] Fire Energy Controller"] = {
373997,
},
["[DNT] Earth Energy Controller"] = {
373998,
},
["[DNT] Frost Energy Controller"] = {
373999,
},
["[DNT] Storm Energy Controller"] = {
374001,
},
["Verderbende Wut"] = {
374002,
},
["Credit [ DNT]"] = {
374006,
},
["Sabelliantransformation"] = {
374007,
374008,
374012,
374014,
374832,
398961,
398962,
405253,
},
["[DNT] Summon Spider"] = {
374010,
1285151,
1295184,
},
["Tiefgrüne Explosion"] = {
374019,
391198,
},
["Sengendes Gemetzel"] = {
374022,
374023,
374024,
374025,
375452,
376972,
376973,
392149,
392150,
392152,
392192,
392871,
},
["Convo"] = {
374026,
396504,
396506,
396507,
396511,
396512,
396513,
396515,
396517,
396518,
396519,
396521,
396522,
396523,
396524,
396525,
396526,
396527,
396565,
396566,
407832,
407835,
407929,
407931,
407940,
407944,
407948,
407950,
407952,
407953,
407954,
407956,
407959,
407960,
407962,
407963,
407966,
407967,
407968,
407969,
425066,
425068,
425069,
425070,
425071,
425072,
425074,
425075,
425079,
425080,
425081,
425082,
429549,
429550,
429551,
429552,
445683,
445684,
445685,
445686,
445687,
445688,
445689,
445690,
445691,
445725,
445728,
445729,
445730,
445732,
445735,
445737,
445738,
445739,
445747,
445750,
445752,
445753,
445755,
445756,
445758,
445759,
445760,
445761,
445782,
445783,
1241537,
1241538,
1241541,
1241551,
1241554,
1241558,
1241766,
1241782,
1241789,
1241868,
1241870,
1241876,
1241879,
1241881,
1241882,
1241893,
1242529,
1242531,
1242581,
1266131,
1266132,
1266135,
1266137,
1266162,
1266166,
1266167,
1266171,
1266176,
1266995,
1266998,
1268688,
1268689,
1268695,
1277753,
},
["[DNT] Spawn Proto Whelp"] = {
374027,
},
["KCtP: Items Investigated [DNT]"] = {
374028,
},
["Gezähmte Flatterlibelle"] = {
374032,
},
["Irdene Energie"] = {
374033,
397198,
397199,
},
["Azurflatterlibelle"] = {
374034,
},
["Meteoräxte"] = {
374036,
374038,
},
["Meteoraxt"] = {
374039,
374041,
374043,
375091,
375214,
375248,
},
["Nozdormutransformation"] = {
374040,
374042,
374044,
374046,
},
["[DNT] Scout 1 Kill Credit + Conversation"] = {
374047,
},
["Tiefgrüne Flatterlibelle"] = {
374048,
},
["[DNT] Scout 2 Kill Credit + Conversation"] = {
374051,
},
["Chromietransformation"] = {
374053,
374058,
374061,
},
["Jagdplatz zuwenden"] = {
374054,
},
["[DNT] Summon Drake"] = {
374060,
439703,
1256012,
},
["Sammlungsboss erschaffen"] = {
374069,
},
["Überlassener Sandhuscher"] = {
374071,
},
["[DNT] Add Aura Stacks - Time Power (10)"] = {
374077,
},
["[DNT] Ice Wyrm Avoidance Vis"] = {
374079,
},
["Wuchtige Böe"] = {
374080,
},
["Winde von Godoloto"] = {
374081,
},
["Generic - Quest Credit on Heal Proc 01 - Trigger Spell Aura"] = {
374083,
},
["[DNT] Deploy Instrument"] = {
374086,
},
["[DNT] Summon Instrument 1 - Enchanted Pickaxe"] = {
374089,
},
["Uralter Salamanther"] = {
374090,
},
["Hanging [DNT]"] = {
374094,
},
["Korallenschuppensalamanther"] = {
374097,
},
["Sturmbalgsalamanther"] = {
374098,
},
["Dead Centaur Investigated [DNT]"] = {
374099,
},
["Sendrax Tanks Beam [DNT]"] = {
374101,
},
["Book Toss [DNT]"] = {
374105,
},
["Yseratransformation"] = {
374106,
374110,
374113,
374114,
},
["Channel: SitChairMed + Read (Reliquary) [DNT]"] = {
374107,
},
["[DNT] Abandon Quest 66006"] = {
374108,
},
["Macht von Thassarian"] = {
374111,
},
["Theramustransformation"] = {
374115,
374116,
374120,
374121,
},
["[DNT] Accept RP"] = {
374119,
374529,
},
["Channel: Inspect Artifact (Dragon Tablet) [DNT]"] = {
374127,
},
["Channel: Hold Compass + TalkQuestion (Reliquary) [DNT]"] = {
374128,
},
["Beute von Tyrs Wachsamkeit"] = {
374130,
},
["Beute von Tyrs Bürde"] = {
374131,
},
["Sturmextraktion"] = {
374132,
},
["Zerbrechen beabsichtigt"] = {
374134,
387464,
388680,
388684,
388685,
388707,
},
["Brodelnde Schnecke"] = {
374138,
},
["Wachsamer Beobachter"] = {
374139,
},
["Large Fire Area - Cosmetic"] = {
374141,
},
["Channel: Hold Compass + TalkQuestion (Explorer) [DNT]"] = {
374148,
},
["Channel: Read Floating Book (Reliquary) [DNT]"] = {
374151,
413975,
},
["Channel: Read Floating Book (Dragon) [DNT]"] = {
374153,
},
["Panzerklatscher"] = {
374155,
},
["Schleimiger Schneckelementar"] = {
374157,
},
["Energieerfülltes Ei tragen"] = {
374160,
},
["Leylinienspross"] = {
374161,
},
["Aggressive Weltenschnecke"] = {
374162,
},
["Channel: Drink Bottle (Reliquary) [DNT]"] = {
374168,
},
["Channel: Hold Lantern (Reliquary) (Undead Female Only) [DNT]"] = {
374171,
},
["Überlassenes Fischermammut"] = {
374172,
},
["Drop Infused Egg [DNT]"] = {
374177,
},
["Arcane Crystal Channel [DNT]"] = {
374189,
378878,
},
["Pfanne auf dem Kopf"] = {
374190,
},
["Fishing (Tuskarr Pole + Highmountain Bobber) [DNT]"] = {
374191,
},
["Wurfspeerstich"] = {
374193,
},
["Moosmammut"] = {
374194,
},
["Energieerfülltes Ei fallen gelassen"] = {
374195,
},
["Ebenenschreiterträger"] = {
374196,
},
["Dragonriding: CustomSpell01 [DNT]"] = {
374198,
},
["Fly Kite (To Target) [DNT]"] = {
374199,
},
["Trunk der Verjüngung"] = {
374203,
375852,
375881,
},
["Steinbalgpacktier des Forschers"] = {
374204,
},
["Fly Kite (SitGround)(To Target) [DNT]"] = {
374205,
},
["Gorloc Water Cast [DNT]"] = {
374208,
},
["Channel: Hold Jewelry Box(Dragon) + TalkQuestion [DNT]"] = {
374209,
},
["Channel: Hold Duck Plushie + TalkQuestion [DNT] (Large Races not WAI)"] = {
374210,
},
["Channel: Make Explosive Duck [DNT]"] = {
374211,
},
["[DNT] Bronze Cast Omni"] = {
374212,
375514,
441567,
},
["Channel: Hold Duck Plushie (Explosive) + TalkQuestion [DNT]"] = {
374213,
},
["Murglrnflamme"] = {
374222,
374231,
387762,
387886,
},
["[DNT] Build boat  Kill Credit"] = {
374226,
},
["[DND] Create Area Trigger - Freezing Rain"] = {
374230,
},
["Flammenstein"] = {
374232,
},
["Kälte der Tiefen"] = {
374233,
374249,
374250,
},
["Dragonriding: AdvFlyDownStart to AdvFlyDown (5s Max) [DNT]"] = {
374234,
},
["Channel: Wind from Target  [DNT]"] = {
374242,
},
["Tyrs Läuterung"] = {
374243,
},
["Faulender Bach"] = {
374245,
},
["Lizi, Donnerrückgrattrampler"] = {
374247,
},
["Cosmetic - Invisibility - Naleidea Clone 1 Ready1H Breakable (Out of Combat)"] = {
374252,
374665,
},
["Unsichtbarkeit abbrechen: Naleidea 1"] = {
374253,
},
["Spielereignis senden"] = {
374254,
},
["Summon Familiar Point 2"] = {
374256,
374674,
374814,
},
["Summon Familiar Point 3"] = {
374257,
374679,
374820,
},
["DNT] Hazard Tornado Water Splash"] = {
374260,
},
["Unheilige Bindung"] = {
374261,
},
["Ruheloser Hornschreiter"] = {
374263,
},
["Unheiliger Schwung"] = {
374265,
},
["Goldfieber"] = {
374270,
},
["[DNT] Gelikyr Overlook Arcane Beam"] = {
374274,
},
["Wütendes Magmammut"] = {
374275,
},
["DNT] Hazard Tornado Wind Burst"] = {
374276,
},
["Verbesserter Todesstoß"] = {
374277,
378769,
},
["Erneuertes Magmammut"] = {
374278,
},
["Unsichtbarkeit abbrechen: Naleidea 2"] = {
374280,
},
["Unsichtbarkeit abbrechen: Naleidea 3"] = {
374281,
},
["[DNT] Ping Ward Bunny"] = {
374282,
},
["[DNT] Create Ward (Quest)"] = {
374285,
},
["Herstellen: Geläuterte Fäulnis"] = {
374287,
},
["Geläuterte Fäulnis"] = {
374288,
374291,
374293,
},
["Der Ruf"] = {
374289,
392206,
},
["Verbrannt!"] = {
374294,
},
["[DNT] Time Restored"] = {
374296,
},
["[DNT] Time Punch"] = {
374297,
},
["Conversation Starter"] = {
374298,
374415,
},
["Channel: Sleep Zzz (With Aggro Change) - Submerged (Scale 2, Up 2)"] = {
374310,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 2, Up 2)"] = {
374312,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 3, Up 3)"] = {
374313,
},
["Channel: Sleep (With Aggro Change) [DNT]"] = {
374314,
374315,
474367,
1217139,
1217140,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 4, Up 3)"] = {
374316,
},
["Channel: Sleep (With Aggro Change) - WHELP [DNT]"] = {
374317,
},
["Eidschuppensicht"] = {
374318,
},
["Channel: Hold Blacksmith Hammer [DNT]"] = {
374319,
},
["Brechender Schotter"] = {
374321,
},
["[DNT] Baine Blrrgfin Outfit"] = {
374328,
},
["[DNT] Kill Credit: Shikaar Provisions"] = {
374330,
},
["[DNT] Druid Transform Visual"] = {
374333,
},
["Consortium Scene Credit [DNT]"] = {
374336,
},
["Energieschub des Magmahauers"] = {
374338,
},
["Summon Bubbled Duckling [DNT]"] = {
374340,
374344,
},
["Energiebombe"] = {
374341,
374343,
374350,
374352,
454366,
},
["Übermannen"] = {
374346,
},
["Erneuernde Flammen"] = {
374348,
374349,
},
["Flaming Missile [DNT]"] = {
374351,
},
["Bank Scene Credit [DNT]"] = {
374353,
},
["Erhitzte Schwünge"] = {
374355,
374395,
374397,
374517,
374533,
374534,
374535,
375291,
375306,
377822,
377858,
},
["Ed Test"] = {
374356,
},
["Inn Scene Credit [DNT]"] = {
374357,
},
["Leyliniensprosse"] = {
374360,
374362,
374364,
},
["Unberechenbare Mutation"] = {
374365,
374372,
376199,
376212,
376278,
},
["Trigger Earth Mound - Boulder"] = {
374369,
},
["Tückischer Strahlenkranz"] = {
374371,
374385,
},
["Hazard Whirling Updraft Visual [DNT]"] = {
374374,
},
["Starke Böe"] = {
374378,
},
["Elementare Bande"] = {
374379,
374380,
},
["Assimilierung"] = {
374383,
374407,
1300618,
1300686,
1300698,
},
["Weltuntergang"] = {
374386,
374391,
374400,
375054,
},
["Schluckflunkgift"] = {
374389,
374405,
},
["Toxisches Flunkerchen"] = {
374390,
},
["Wiederherstellung des Schuppenpflegers"] = {
374392,
},
["Elementarstampfer"] = {
374393,
382792,
},
["[DNT] Add to Scenario"] = {
374668,
},
["Cosmetic - Invisibility - Naleidea Clone 2 Ready1H Breakable (Out of Combat)"] = {
374394,
374675,
},
["Cosmetic - Invisibility - Naleidea Clone 3 Ready1H Breakable (Out of Combat)"] = {
374396,
374681,
},
["...und plötzlich Schafe!"] = {
374402,
384017,
384018,
},
["Arkaner Sprung"] = {
374403,
383960,
460312,
460314,
460322,
460323,
460325,
460327,
1286675,
},
["Trigger Earth Mound - Launch Salvo"] = {
374409,
},
["Magmatentakel"] = {
374410,
},
["Brockeneinschlagsbereich anzeigen"] = {
374411,
},
["Froststeingewölbe, beim Annehmen"] = {
374413,
390962,
391016,
},
["[DNT] Ping Hourglass"] = {
374416,
},
["Felsbrocken!"] = {
374418,
394778,
},
["Launch Boulder (At me!)"] = {
374419,
},
["Summon Boulder Bunny"] = {
374420,
},
["[DNT] Close Rift A"] = {
374422,
},
["Außer Puste"] = {
374425,
},
["Heftiges Emporstoßen"] = {
374430,
374431,
374432,
},
["Konvergenzaufladung"] = {
374433,
381578,
},
["10.0 Jewelcrafting - Recipe Template (DNT)"] = {
374436,
},
["Listiger Rubin der Königin"] = {
374437,
},
["Meditativer mystischer Saphir"] = {
374438,
},
["Geladener schillernder Smaragd"] = {
374439,
},
["Gesplitterter Onyx des Mentors"] = {
374440,
},
["Gediegener Ewigkeitsbernstein"] = {
374441,
},
["Listiger Alexstraszit"] = {
374442,
},
["Alexstraszit des Mentors"] = {
374443,
},
["Strahlender Alexstraszit"] = {
374444,
},
["Tödlicher Alexstraszit"] = {
374445,
},
["Strahlender Malygit"] = {
374446,
},
["Geladener Malygit"] = {
374447,
},
["Meditativer Malygit"] = {
374448,
},
["Stürmischer Malygit"] = {
374449,
},
["Listiger Ysmaragd"] = {
374450,
},
["Schneidender Ysmaragd"] = {
374453,
},
["Geladener Ysmaragd"] = {
374454,
},
["Spiegelnder Ysmaragd"] = {
374455,
},
["Neltharit des Mentors"] = {
374456,
},
["Schneidender Neltharit"] = {
374457,
},
["Meditativer Neltharit"] = {
374458,
},
["Rissiger Neltharit"] = {
374459,
},
["Gezackter Nozdorit"] = {
374460,
},
["Kraftvoller Nozdorit"] = {
374461,
},
["Imposanter Nozdorit"] = {
374462,
},
["Beständiger Nozdorit"] = {
374463,
},
["Gravierter Endlosdiamant"] = {
374465,
},
["Wilder Endlosdiamant"] = {
374467,
},
["Fachkundiger Endlosdiamant"] = {
374468,
},
["Kugel des Ursteins prüfen"] = {
374469,
374524,
},
["Prunkvoller Endlosdiamant"] = {
374470,
},
["Gestufte Medaillonfassung"] = {
374472,
376381,
},
["Schimmernder Schnallengürtel"] = {
374475,
},
["Drakonische Phiole"] = {
374477,
},
["Rahmenlose Linse"] = {
374478,
},
["Glänzender Stein"] = {
374480,
},
["Fesselkette"] = {
374482,
374487,
441399,
},
["Löschsand"] = {
374483,
},
["Schreibsand"] = {
374484,
423468,
423470,
445841,
445850,
},
["Götze der Lebensbinderin"] = {
374486,
376642,
376837,
},
["Götze des Spruchwirkers"] = {
374488,
376640,
376836,
},
["Götze der Träumerin"] = {
374490,
376638,
376835,
},
["Götze des Erdwächters"] = {
374493,
376636,
376666,
},
["Anhänger der bevorstehenden Gefahren"] = {
374494,
},
["Juwelenbesetztes Amulett des blutroten Kämpfers"] = {
374495,
},
["Juwelensignet des blutroten Kämpfers"] = {
374496,
},
["Signet der titanischen Einsicht"] = {
374497,
},
["Ringgebundenes Stundenglas"] = {
374498,
376300,
376308,
},
["Elementarschleife"] = {
374499,
375323,
},
["Halsreif der Abschirmung"] = {
374501,
375218,
375285,
},
["Narzisstenstatue"] = {
374502,
376585,
},
["Revitalisierende rote Schnitzerei"] = {
374506,
376020,
},
["Statue von Tyrs Herold"] = {
374508,
376955,
},
["\"Piñata\" der Djaradin"] = {
374509,
376953,
377084,
377085,
},
["Juwelenbesetzter Rubinwelpling"] = {
374510,
375711,
},
["Juwelenbesetzter Smaragdwelpling"] = {
374511,
375712,
},
["Juwelenbesetzter Saphirwelpling"] = {
374512,
375709,
},
["Start: Boat Approach RP [DNT]"] = {
374513,
374515,
383044,
383045,
},
["Juwelenbesetzter Bernsteinwelpling"] = {
374516,
375710,
},
["Projektionsprisma"] = {
374518,
374957,
},
["Kill Credit: Shrub Pruned [DNT]"] = {
374520,
},
["Juwelenbesetzte Opfergabe"] = {
374522,
},
["Stechendes Harz"] = {
374523,
},
["Konvergentes Prisma"] = {
374525,
376088,
},
["[DNT] Channel the Earth Key Cancel"] = {
374527,
},
["Zweistärkenbrille fürs Grobe"] = {
374530,
},
["Linkshänderlupe"] = {
374531,
},
["Kopflupe aus gesplittertem Onyx"] = {
374532,
},
["Chromatischer Fokus"] = {
374537,
},
["Dreistärkenbrille fürs Feine"] = {
374538,
},
["Luxuriöse Leselupe"] = {
374540,
},
["Kopflupe aus Alexstraszit"] = {
374542,
},
["Ausbruch des Verfalls"] = {
374544,
},
["Vision der Träumerin"] = {
374547,
},
["Ruhm des Hüters"] = {
374548,
},
["Preis des Erdwächters"] = {
374549,
},
["Geduld des Zeitwächters"] = {
374550,
},
["Juwelenbesetztes Drachenherz"] = {
374551,
},
["Elementarharmonie"] = {
374553,
},
["Feuergegner energetisieren"] = {
374559,
},
["[DNT] Cancel All Channeled Spells"] = {
374560,
},
["Explosives Brandmal"] = {
374567,
374570,
374582,
},
["Neu entzünden"] = {
374573,
},
["Runenmeisterschaft"] = {
374574,
374585,
},
["Spell Effect - Thunderstorm - Cosmetic"] = {
374576,
},
["Ausweichendes Flattern"] = {
374578,
},
["Small Fire Area - Cosmetic"] = {
374580,
},
["Macht der Schmiede"] = {
374586,
374594,
374634,
374635,
374714,
374723,
},
["[DNT] Bound Shader"] = {
374589,
},
["Kräftig ziehen"] = {
374599,
1263586,
},
["Kastanie"] = {
374600,
},
["Furorions Bombardement"] = {
374601,
},
["[DNT]Titan Keeper 2 Stun"] = {
374602,
},
["[DNT]Remove Keeper 2 Aura"] = {
374603,
},
["Rauchdiffusor"] = {
374604,
},
["Permanent Feign Death (Burning)"] = {
374605,
},
["Channel: Fire Pillar (Small) [DNT]"] = {
374611,
421221,
},
["Aufsteigende Sturmböe"] = {
374616,
374617,
},
["Sturmbruch"] = {
374621,
374622,
378859,
378860,
389870,
389873,
},
["Frostfesseln"] = {
374623,
1231016,
},
["[DNT] Channel"] = {
374626,
1317998,
},
["Sondieren der Dracheninseln"] = {
374627,
},
["Gefrorener Nebel"] = {
374628,
},
["Abpausbild der Tafel erschaffen"] = {
374629,
},
["[DNT] Cross Over"] = {
374630,
},
["[DNT] Cancel All Convos"] = {
374636,
377968,
386442,
394610,
396426,
444813,
449243,
473049,
1233410,
1234089,
1238139,
1282239,
1282242,
1293566,
},
["Lodernder Hammer"] = {
374640,
374641,
},
["Feuerverwandlung"] = {
374645,
},
["Eisverwandlung"] = {
374646,
},
["Erdverwandlung"] = {
374648,
},
["Sturmverwandlung"] = {
374649,
},
["Mikrostachelsalve"] = {
374650,
},
["Kuriosität des roten Drachenschwarms"] = {
374660,
},
["Kuriosität des bronzenen Drachenschwarms"] = {
374661,
},
["Kuriosität des grünen Drachenschwarms"] = {
374662,
},
["Kuriosität des blauen Drachenschwarms"] = {
374663,
},
["Summon Familiar Point 1 Q4"] = {
374664,
},
["Kuriosität des schwarzen Drachenschwarms"] = {
374666,
},
["Sturmkraftvernichtung"] = {
374667,
374796,
381915,
381918,
},
["Freies Bienenvolk!"] = {
374670,
374671,
},
["Near the Lake [DNT]"] = {
374672,
},
["Feuer aufladen"] = {
374673,
403670,
406716,
},
["Zorig sieht den Speer"] = {
374676,
},
["Cancel Bee Release Aura [DNT]"] = {
374677,
},
["Spürnase"] = {
374678,
},
["Ultimative Auswahl"] = {
374680,
},
["Kill Credit: Wheel [DNT]"] = {
374682,
},
["Kill Credit: Weeds 01 [DNT]"] = {
374683,
},
["Kill Credit: Banner [DNT]"] = {
374684,
},
["Kill Credit: Fallen Leaves [DNT]"] = {
374685,
},
["Kill Credit: Repair Wagon [DNT]"] = {
374686,
},
["Seismischer Riss"] = {
374687,
374689,
374691,
374693,
374694,
374696,
374705,
374707,
375453,
381638,
381639,
},
["Vorstoß zum Froststeingewölbe"] = {
374688,
},
["Froststeingewölbe, beim Aufgeben"] = {
374690,
},
["Schattenzuflucht zum Uralten Zweig, Taxi nach unten"] = {
374692,
},
["Uralter Zweig zur Schattenzuflucht, Taxi nach oben"] = {
374695,
},
["Time Buddies! [DNT]"] = {
374697,
374698,
374700,
374827,
374828,
397067,
397068,
397070,
397072,
400056,
},
["Aronus reiten"] = {
374701,
},
["Von Aronus absteigen"] = {
374702,
},
["Nope! [DNT]"] = {
374703,
},
["Feuriger Fokus"] = {
374704,
375055,
375056,
375558,
384019,
384047,
396332,
396445,
437458,
},
["Pyretischer Ausbruch"] = {
374706,
},
["Dragonriding: AdvFlyFlapUp [DNT]"] = {
374708,
},
["Zeitverlorener Baumflatter"] = {
374710,
},
["[DNT] Clear Fiery Focus"] = {
374712,
},
["Verbesserter Herzstoß"] = {
374717,
},
["Geschmolzene Subduktion"] = {
374718,
374724,
},
["Verschlingendes Stampfen"] = {
374720,
374727,
374729,
374731,
},
["Blutverstärkung"] = {
374721,
},
["On Abandon Cleanup [DNT]"] = {
374725,
},
["Geschwindigkeitsschub verhindern"] = {
374726,
},
["RTC: Ins Drachenhorn stoßen"] = {
374728,
},
["Segen der Sturmfresserin"] = {
374730,
377453,
382090,
382091,
382092,
},
["Vernichtungsnetz"] = {
374732,
},
["Pistazie"] = {
374734,
},
["Verstärkte Knochen"] = {
374737,
},
["Breites Netz auswerfen"] = {
374738,
},
["Hunting Party 001 Aura"] = {
374740,
},
["Channel: Wind Orb (From Ground) [DNT]"] = {
374744,
},
["Fertile Soil Ping [DNT]"] = {
374746,
},
["Beharrlichkeit der Schwarzen Klinge"] = {
374747,
374748,
},
["[DNT] Net Visual"] = {
374749,
},
["On Fail, Reset Player [DNT]"] = {
374750,
},
["Gezeitengeist"] = {
374751,
},
["[DNT] Fish Caught Aura"] = {
374752,
390889,
},
["Staubgeist"] = {
374755,
},
["Bronze Beam on Soil [DNT]"] = {
374757,
},
["Ice Plow Visual"] = {
374758,
},
["Summon Soil Bunny [DNT]"] = {
374760,
},
["Beaver Setup [DNT]"] = {
374764,
},
["Auswürgen"] = {
374765,
},
["Teleport to Black Wagon Flight [DNT]"] = {
374766,
},
["Watering Soil Bunny [DNT]"] = {
374768,
},
["Channel: Wind Pillar/Tornado [DNT]"] = {
374770,
},
["Soil Bunny Becomes Plant [DNT]"] = {
374771,
420570,
},
["Blitzende Schuppen"] = {
374778,
},
["Urzeitliche Barriere"] = {
374779,
},
["Sturmgegner energetisieren"] = {
374780,
},
["Eisgegner energetisieren"] = {
374781,
},
["Erdgegner energetisieren"] = {
374782,
},
["10.0 Jewelcrafting Equipped Gem Tracker (DNT)"] = {
374783,
},
["Soil Bunny Growth [DNT]"] = {
374784,
},
["Soil Bunny Grows [DNT]"] = {
374785,
},
["[DNT] Flying Deathing - Wings"] = {
374786,
},
["Red Dragonflight WQ Complete [DNT]"] = {
374787,
},
["Erfüllter Schlag"] = {
374789,
},
["[DNT] Ordered Conversation Script"] = {
374791,
1255279,
1287022,
},
["First Anchor Conversation"] = {
374793,
},
["Second Anchor Conversation"] = {
374794,
},
["Third Anchor Conversation"] = {
374795,
},
["Jagdbonusziele erlauben"] = {
374800,
},
["Kill Credit - Seeds Planted [DNT]"] = {
374801,
},
["Summon Familiar Point 1 Q5"] = {
374802,
},
["[DNT] Aggro Tarasek"] = {
374804,
},
["Greift mich an!"] = {
374805,
},
["[DNT] Start Gleamlet Story"] = {
374807,
},
["[DNT] Start Gleamfisher Story"] = {
374808,
},
["Zeitvortex"] = {
374811,
374822,
374836,
374837,
},
["[DNT] Kill Credit - Locus Found"] = {
374815,
},
["Rescue Marmoset [DNT]"] = {
374818,
},
["Zephyrs Ruf"] = {
374823,
374852,
374853,
},
["Windbombardement"] = {
374824,
374829,
374831,
},
["Vaeros Carrying Whelp [DNT]"] = {
374830,
},
["Geoscannerfehlfunktion"] = {
374833,
},
["[DNT] Send Conditioned Event"] = {
374834,
392373,
392379,
},
["Gezähmten Geier beschwören"] = {
374835,
400575,
},
["Brandgeist"] = {
374840,
},
["[DNT] RIVER RAPIDS RIDE: Boat Animation"] = {
374848,
},
["[DND] Water Elemental Channel"] = {
374850,
},
["Summon Vulture [DNT]"] = {
374851,
},
["[DNT] Grove Defense Conversation"] = {
374857,
},
["[DNT]Titan Lightball Deactivated Aura"] = {
374858,
},
["Urverschiebung"] = {
374861,
},
["Sturmkraftansturm"] = {
374863,
374890,
},
["Urausbruch"] = {
374864,
},
["Spielercharakter zurücksetzen"] = {
374866,
},
["Ride with Gerithus Cover Spell [DNT]"] = {
374867,
385319,
},
["Gerithus beschwören"] = {
374869,
385318,
},
["Biberdammsteuerungseinsatz erzwingen"] = {
374870,
},
["Skip Race Quest [dnt]"] = {
374871,
374904,
374905,
374910,
},
["[DND] Summon Mini-Boss Water 01"] = {
374877,
},
["[DND] Summon Mini-Boss Earth 01"] = {
374878,
},
["[DND] Summon Mini-Boss Fire 01"] = {
374879,
},
["[DND] Summon Mini-Boss Branching"] = {
374880,
},
["Flammenvorherrschaft"] = {
374881,
396056,
396062,
396105,
396106,
},
["Bibergeschoss"] = {
374882,
},
["Windstoßgeist"] = {
374883,
},
["Bärli"] = {
374887,
},
["Whiskuk"] = {
374889,
},
["Merithra beschwören"] = {
374891,
},
["Wertvollster Besitz"] = {
374893,
},
["Schnuckel"] = {
374895,
},
["Unterbrechung 01"] = {
374897,
},
["[DNT] AI Cast"] = {
374899,
403885,
403892,
403901,
403904,
404704,
422991,
450367,
474495,
1235046,
},
["Mikroexplosion"] = {
374900,
374911,
388782,
},
["[DNT]Reactivate Titan Lightball"] = {
374903,
},
["Frostvorherrschaft"] = {
374916,
396072,
396074,
396108,
396109,
},
["Erdvorherrschaft"] = {
374917,
396067,
396068,
396085,
396098,
},
["Sturmvorherrschaft"] = {
374918,
396076,
396077,
396111,
396113,
},
["[DNT] Kill Credit: Totem Placed"] = {
374919,
},
["[DNT] Return Artifact"] = {
374920,
},
["Harpunenziehen"] = {
374924,
1263604,
},
["Schlüsselsteinkarte festlegen: Die Eisendocks"] = {
374925,
},
["Schlüsselsteinkarte festlegen: Grimmgleisdepot"] = {
374926,
},
["Flammenwand"] = {
374927,
413891,
413892,
413893,
413894,
},
["Länge des Harpunenseils"] = {
374928,
1263677,
},
["Lodernde Inkarnation"] = {
374929,
374930,
374931,
427948,
427957,
427960,
},
["Lodernde Inkarnation, Ausschluss"] = {
374932,
},
["Gefrorene Inkarnation"] = {
374933,
374934,
374935,
},
["Gefrorene Inkarnation, Ausschluss"] = {
374936,
},
["Tektonische Inkarnation"] = {
374937,
374938,
374939,
},
["Tektonische Inkarnation, Ausschluss"] = {
374940,
},
["Donnernde Inkarnation"] = {
374941,
374942,
374943,
},
["Donnernde Inkarnation, Ausschluss"] = {
374944,
},
["Urgewinn"] = {
374945,
395009,
},
["Zusätzliche Gegner in der Unterbrechung besiegt"] = {
374946,
374947,
},
["In die Mitte bewegen"] = {
374948,
423676,
1227640,
1227963,
},
["Unterbrechung 02"] = {
374949,
},
["[DNT] Summon Scaleguard"] = {
374950,
397745,
},
["Fisch wehrt sich"] = {
374952,
},
["Egg Wagon Encounter 01 Completed [DNT]"] = {
374955,
},
["Egg Wagon Encounter 02 Completed [DNT]"] = {
374956,
},
["Sabellians Schild"] = {
374958,
},
["Prismatische Projektion"] = {
374959,
},
["Channel: Wind to Target (Orb) [DNT]"] = {
374960,
},
["[DNT] Dummy Dest Select"] = {
374964,
408076,
},
["Channel: Wind Orb Move to Target [DNT]"] = {
374965,
},
["Fisch flitzt davon"] = {
374967,
386349,
},
["Zeitspirale"] = {
374968,
375226,
375229,
375230,
375234,
375238,
375240,
375252,
375253,
375254,
375255,
375256,
375257,
375258,
},
["[DNT] Periodic Summon Attackers"] = {
374972,
374973,
374974,
374976,
},
["Hunting Party 001 Phase Aura"] = {
374975,
},
["[DNT]Titan Ward Ball Kill Credit 1"] = {
374978,
},
["Atem des Todes"] = {
374982,
375309,
375435,
375468,
375756,
386928,
469060,
469063,
},
["[DNT] Ohn'ahra Ritual"] = {
374984,
374987,
374988,
374995,
374996,
},
["Channel: Wind to Target (Chest to Chest) [DNT]"] = {
374985,
},
["Bronzenes Zeitschloss"] = {
374990,
375012,
},
["Reise gerade beendet"] = {
374991,
},
["[DNT] Q2ABC Accept Conversation"] = {
374992,
429800,
},
["Zorn der Schmiede"] = {
374993,
376043,
376089,
376090,
376124,
376125,
376157,
},
["Bronzenes Zurückspulen"] = {
374994,
375585,
},
["Impaled Furbolg Visual (DNT)"] = {
374997,
},
["Herr Hupe"] = {
374998,
},
["[DNT] Trigger Seshteng Clone"] = {
374999,
},
["Auslöser für 'Arkaner Foliant'"] = {
375000,
},
["Arcane Protector Knockback [DNT]"] = {
375004,
},
["[DNT] Hold Fish Bag"] = {
375006,
},
["[DNT] Energy Controller"] = {
375013,
376225,
387658,
420044,
421449,
436590,
442516,
471505,
474349,
1217202,
1219441,
1225414,
1239034,
1246122,
1257203,
1257511,
1257527,
1290425,
},
["Channel: Earthquake Punch [DNT]"] = {
375014,
},
["Pfad des Blitzes"] = {
375016,
375018,
375020,
375022,
379050,
},
["Erdbebenschlag"] = {
375017,
},
["Jeweler's Specs T2 Test"] = {
375023,
},
["Permanent Feign Death (Impaled)"] = {
375026,
},
["Summon: Egg Wagon [DNT]"] = {
375028,
},
["Channel: Earthquake Tremors [DNT]"] = {
375029,
},
["[DNT] Absorbing Boon"] = {
375030,
},
["Summon Random Gem (DNT)"] = {
375031,
},
["Kurogs Angriff"] = {
375032,
},
["Wageneskorte"] = {
375034,
},
["Geistflamme"] = {
375035,
},
["Verstörter Foliant"] = {
375036,
},
["[DNT] Imbu Headdress"] = {
375037,
},
["Make Sabellian Guardian Cast Shield [DNT]"] = {
375038,
},
["Dragon Shovel Long [DNT]"] = {
375039,
},
["Make Sabellian Guardian Stop Shield [DNT]"] = {
375040,
},
["Dragonspawn Herbalism Straw Hat [DNT]"] = {
375042,
381260,
},
["Pinkie"] = {
375043,
1297823,
},
["Bunbo"] = {
375045,
},
["Kuschel"] = {
375047,
},
["End Event [DNT]"] = {
375062,
392062,
},
["\"Strassbesetzte\" Sonnenbrille"] = {
375063,
},
["Magmawurf"] = {
375064,
375067,
375068,
375071,
384250,
384253,
},
["Tuskarr Carry Wood [DNT]"] = {
375070,
},
["[DNT]Water Elemental Beam"] = {
375073,
},
["Zentaurenjagd: Kleiner Fortschritt"] = {
375077,
},
["Gewölbebarrierenschlüssel"] = {
375078,
},
["[DNT]Water Elemental Area Trigger Visuals"] = {
375081,
},
["Spinnling"] = {
375083,
452226,
},
["Phönixwunschküken"] = {
375084,
},
["Aschenflügel"] = {
375085,
},
["Drachenwut"] = {
375087,
375088,
},
["Gerald"] = {
375089,
},
["Iggy"] = {
375090,
408961,
},
["Cosmetic - Love - Mini Heart"] = {
375093,
1304236,
},
["Sehne zerreißen"] = {
375094,
},
["Knochengefertigte Armbrust"] = {
375102,
},
["Lederstiefel des Pioniers"] = {
375103,
},
["Lederhandgelenksschützer des Pioniers"] = {
375104,
},
["Ledertunika des Pioniers"] = {
375105,
},
["Schuppenstiefel des Wegbereiters"] = {
375106,
},
["Schuppenarmschienen des Wegbereiters"] = {
375107,
},
["Schuppenweste des Wegbereiters"] = {
375108,
},
["Lebensgebundener Brustharnisch"] = {
375109,
},
["Lebensgebundene Stiefel"] = {
375110,
},
["Lebensgebundene Handschuhe"] = {
375111,
},
["Lebensgebundene Kappe"] = {
375112,
},
["Lebensgebundene Beinkleider"] = {
375113,
},
["Lebensgebundene Schulterpolster"] = {
375114,
},
["Lebensgebundener Gürtel"] = {
375115,
},
["Lebensgebundene Bindungen"] = {
375116,
},
["Flammenberührter Kettenpanzer"] = {
375117,
},
["Flammenberührte Treter"] = {
375118,
},
["Flammenberührte Handschützer"] = {
375119,
},
["Flammenberührter Helm"] = {
375120,
},
["Flammenberührte Beinschützer"] = {
375121,
},
["Flammenberührte Schiftung"] = {
375122,
},
["Flammenberührte Kette"] = {
375123,
},
["Flammenberührte Manschetten"] = {
375124,
},
["Bogen der Drachenjäger"] = {
375125,
},
["Widerstandsfähige Maske des blutroten Kämpfers"] = {
375126,
},
["Widerstandsfähiger Brustharnisch des blutroten Kämpfers"] = {
375127,
},
["Widerstandsfähige Beinkleider des blutroten Kämpfers"] = {
375128,
},
["Widerstandsfähige Schulterpolster des blutroten Kämpfers"] = {
375129,
},
["Widerstandsfähige Handschuhe des blutroten Kämpfers"] = {
375130,
},
["Widerstandsfähige Stiefel des blutroten Kämpfers"] = {
375131,
},
["Widerstandsfähige Gelenkbänder des blutroten Kämpfers"] = {
375132,
},
["Widerstandsfähiger Gürtel des blutroten Kämpfers"] = {
375133,
},
["Adamantgugel des blutroten Kämpfers"] = {
375134,
},
["Adamantkettenpanzer des blutroten Kämpfers"] = {
375135,
},
["Adamantgamaschen des blutroten Kämpfers"] = {
375136,
},
["Adamantschulterklappen des blutroten Kämpfers"] = {
375137,
},
["Adamantstulpen des blutroten Kämpfers"] = {
375138,
},
["Adamanttreter des blutroten Kämpfers"] = {
375139,
},
["Adamantmanschetten des blutroten Kämpfers"] = {
375140,
},
["Adamantgürtung des blutroten Kämpfers"] = {
375141,
},
["Schleimige Auswurfstiefel"] = {
375142,
},
["Giftdornenfußlappen"] = {
375143,
},
["Herzerwärmende Verbündetenfelljacke"] = {
375144,
},
["Gelenkbänder des alten Geistes"] = {
375145,
},
["Schneeballformer"] = {
375146,
},
["Schnur mit spirituellem Schnickschnack"] = {
375147,
},
["Wutentbrannte Geisterkapuze"] = {
375148,
},
["Wutentbrannte Fußlappen der Wiedergutmachung"] = {
375149,
},
["Gifttriefende Stampfer"] = {
375150,
},
["Treter des sauren Hagels"] = {
375151,
},
["Lasso des Windgeistes"] = {
375152,
},
["Abtropfer des Ahnen"] = {
375153,
},
["Handschutz der Schuppenzügel"] = {
375154,
},
["Wutentbrannte Stiefel der Verschonung"] = {
375155,
},
["Wutentbrannter Kettenhelmschutz"] = {
375156,
},
["Verbündetenbeinschützer von Sansok Khan"] = {
375157,
},
["Fangzahnverzierungen"] = {
375159,
377708,
},
["Giftiger Rüstungsflicken"] = {
375160,
},
["Frostiges Aufwertungsset"] = {
375161,
},
["Wildes Aufwertungsset"] = {
375162,
},
["Verstärktes Aufwertungsset"] = {
375164,
},
["Ledergebundene Trommeln"] = {
375168,
},
["Gnollzelt"] = {
375171,
},
["Sitzsack der Tuskarr"] = {
375172,
376751,
},
["Steinkrustenbalg"] = {
375173,
},
["Morastschlickbalg"] = {
375174,
},
["Wutentbrannter Balg"] = {
375176,
},
["Erdschimmerschuppen"] = {
375178,
},
["Frostbissschuppen"] = {
375179,
},
["Wutentbrannte Schuppen"] = {
375180,
},
["Blumenkorb"] = {
375181,
},
["Solider Rucksack"] = {
375182,
},
["Kürschnerkappe"] = {
375183,
},
["Deckung des Juweliers"] = {
375184,
},
["Schützende Handschuhe"] = {
375185,
},
["Unverwüstlicher Kittel"] = {
375186,
},
["Schmiedeschürze"] = {
375187,
},
["Alchemistenhut"] = {
375188,
},
["Großzügige Blumentasche"] = {
375189,
},
["Verstärkter Rucksack"] = {
375190,
},
["Kappe des Kürschnereiexperten"] = {
375191,
},
["Prächtige Deckung"] = {
375192,
},
["Stoßfeste Handschuhe"] = {
375193,
},
["Meisterkittel"] = {
375194,
},
["Feuerfeste Schürze"] = {
375195,
},
["Hut des Alchemieexperten"] = {
375196,
},
["Lodergugel"] = {
375197,
377075,
377079,
381424,
},
["Welkwurzfoliant"] = {
375199,
},
["[DNT] Fish Storytime Choice"] = {
375203,
},
["Heißes flüssiges Magma"] = {
375204,
},
["[DNT]Transform Water Elementals"] = {
375206,
},
["Elemental Stomp - Jump Land"] = {
375207,
382806,
},
["Schutz vor Magmawurf"] = {
375210,
},
["[DNT]Water Walk Draenor Water Elementals"] = {
375217,
},
["Angriff der Nokhud"] = {
375221,
},
["Blümchen"] = {
375223,
},
["[DNT]Corrupted Springwater Death"] = {
375224,
},
["Send Event Credit Large"] = {
375225,
},
["[DND] Earth Elemental Channel"] = {
375231,
},
["Schlummernde Elemente"] = {
375233,
},
["Zeitverlorener Salamanther"] = {
375235,
},
["Arkanfesseln"] = {
375237,
392337,
},
["[DNT] Close Rift"] = {
375239,
435396,
},
["Rosa Salamanther"] = {
375242,
},
["Kauf-o-Mat Mk. VI"] = {
375246,
},
["Essenz des Verfalls"] = {
375259,
},
["Flamme materialisieren"] = {
375265,
},
["Pilot"] = {
375266,
},
["Rüstung von Rubinschreinwächtern polieren"] = {
375269,
},
["Send Event - Bait"] = {
375271,
},
["Polished! [DNT]"] = {
375277,
425224,
},
["Sengendes Kanonenfeuer"] = {
375279,
375280,
375281,
375282,
375283,
375286,
},
["Verirrtes Lamm töten"] = {
375284,
},
["Fireball (TEST) - ML"] = {
375287,
},
["[DNT]Water Elemental Beam Aura Cancel"] = {
375288,
},
["Gravierte Schneide"] = {
375289,
375293,
},
["[DNT] Summon Deep Wyrm"] = {
375294,
},
["Wasserflasche"] = {
375295,
},
["Erfüllter Stoß"] = {
375296,
375363,
},
["Schwarzkrallenflügelrucksack"] = {
375298,
},
["Tresorkette des Erdwächters"] = {
375300,
375301,
375304,
375305,
376895,
393152,
},
["Böiger Atem"] = {
375303,
375307,
375348,
375349,
376580,
377179,
377180,
384997,
},
["[DNT] Ping RP"] = {
375308,
375862,
},
["Stockentchen"] = {
375312,
},
["Fishing (Mechagon Pole + Azsuna Bobber) [DNT]"] = {
375314,
},
["[DNT] On Abandon, Reset"] = {
375315,
375334,
1220792,
},
["Dampfende Hitze"] = {
375317,
},
["Quak-E"] = {
375321,
382332,
},
["[DNT] Burst!"] = {
375325,
},
["Tresor des Erdwächters"] = {
375326,
393221,
393252,
},
["Tektonischer Atem"] = {
375327,
375341,
376677,
},
["[DNT] Empty Energy"] = {
375328,
},
["Elementarschleife - Machterfüllte Flamme"] = {
375335,
},
["Zeitverlorenes Entchen"] = {
375336,
},
["[DNT] Ping Rymek"] = {
375340,
},
["Elementarschleife - Machterfüllte Luft"] = {
375342,
},
["Elementarschleife - Machterfüllter Frost"] = {
375343,
},
["Grünliche Ente"] = {
375344,
},
["Elementarschleife - Machterfüllte Erde"] = {
375345,
},
["Ozeanischer Atem"] = {
375351,
375353,
376670,
},
["[DNT] Kill the Wind"] = {
375354,
},
["Zeitverlorene Ente"] = {
375355,
},
["Ruhestein des Zeitwanderers"] = {
375357,
},
["[DNT] Generic Sound Squisher - Creature Crusher"] = {
375362,
},
["[DNT] Generic Sound Squisher - Waterfall Silencer"] = {
375364,
},
["Erneute Genesis"] = {
375365,
383191,
},
["Bodenrüttler"] = {
375366,
},
["[DNT] Instant Transform"] = {
375367,
},
["Cosmetic - Invisibility - Naleidea Clone 4 Ready1H Breakable (Out of Combat)"] = {
375368,
},
["Fabelhafter Stimmungsring"] = {
375369,
},
["Move On [DNT]"] = {
375371,
},
["Donnerrune"] = {
375373,
},
["Krank vor Heimweh"] = {
375374,
},
["Runen aktivieren"] = {
375375,
},
["Hufhelfer"] = {
375378,
},
["Kohlequalm"] = {
375380,
},
["Verbandskasten"] = {
375381,
},
["Kill credit: Ch 03 - 06 -  Funeral Offering"] = {
375382,
},
["[DNT] Ping Murloc"] = {
375383,
},
["Zerschmetternde Welle"] = {
375385,
},
["[DNT] Hourglass Beam"] = {
375386,
},
["Schieferspeer"] = {
375387,
},
["Pulsierender Strom"] = {
375388,
375389,
},
["Schneien lassen"] = {
375391,
},
["Pulling Weeds [DNT]"] = {
375392,
415162,
453418,
1270896,
},
["Herz des immer brennenden Feuers"] = {
375393,
},
["Fabelhaft inaktiv"] = {
375394,
},
["Funken des immer brennenden Feuers"] = {
375395,
375396,
},
["Eiliges Wiederbewaffnen"] = {
375398,
},
["Draufgänger"] = {
375399,
},
["[DNT] - Invisible Suicide - Part 1"] = {
375400,
},
["Wütendes Toben"] = {
375403,
},
["Look for Things [DNT]"] = {
375404,
},
["[DNT] - Invisible Suicide - Part 2"] = {
375405,
},
["Obsidianbollwerk"] = {
375406,
},
["Verteidigung vorbereiten"] = {
375407,
},
["[DNT] Summon Ysera"] = {
375410,
},
["Schwarzfedernbrüter"] = {
375413,
},
["Wasserwirbel"] = {
375414,
417292,
},
["10.0 Thaldraszus - Main - Ch05 - Race - Speed bump LARGER - KRB"] = {
375415,
},
["Erdrune"] = {
375418,
},
["Feuerrune"] = {
375419,
},
["Holzschnitzer"] = {
375420,
},
["Frostrune"] = {
375421,
},
["Sturmklaue"] = {
375423,
},
["[DNT] Spawn Lasher"] = {
375425,
},
["Atem des Lebens"] = {
375426,
375427,
375523,
375743,
386927,
},
["Shiv Pleiteplan beschwören"] = {
375440,
375442,
},
["Umhauender Feger"] = {
375443,
},
["Magmabeladener Hammer"] = {
375444,
},
["Leuchtfeder"] = {
375448,
},
["Wimsy Radtratscher beschwören"] = {
375454,
375456,
},
["Frostiger Tobsuchtsanfall"] = {
375457,
375458,
},
["Zähflüssiges Magma"] = {
375460,
},
["zOld - [PH] White Woodpecker (REUSE)"] = {
375464,
},
["Sansoks Opfergabe"] = {
375466,
},
["Opfergabe der Khanam Matra"] = {
375470,
},
["Magmaklumpen"] = {
375471,
375483,
375489,
},
["Tigaris Opfergabe"] = {
375472,
},
["Rückenschwimmerbaumzahn"] = {
375473,
},
["Kauterisierende Flammenblitze"] = {
375485,
375487,
},
["Bronzeportal"] = {
375488,
},
["Somnius"] = {
375496,
414994,
},
["Verzauberte Winde"] = {
375497,
},
["Nagi"] = {
375499,
},
["Flammenwache"] = {
375503,
375575,
375578,
},
["Sturmling herbeirufen"] = {
375504,
},
["[DND] Create Area Trigger - Fire in the skies"] = {
375505,
},
["Gebrüll des Freudentaumels"] = {
375507,
375508,
},
["Emmah"] = {
375511,
},
["Dösi beschwören"] = {
375512,
376779,
},
["Cranky Schraubenrätsler beschwören"] = {
375513,
376026,
},
["Maddoc Nähnadel beschwören"] = {
375515,
375516,
},
["Verlängerter Flug"] = {
375517,
},
["Kill Credit: Weeds 02 [DNT]"] = {
375518,
},
["Kill Credit: Weeds 03 [DNT]"] = {
375519,
},
["Angeborene Magie"] = {
375520,
},
["[DNT] Ping Dragons"] = {
375526,
},
["Gebirgsschmied"] = {
375528,
},
["[DNT]Primalist Water Sphere FX"] = {
375530,
},
["Speed 1 [DNT]"] = {
375533,
},
["Patos"] = {
375536,
},
["[DNT] Channel: Water to Target"] = {
375540,
},
["Angeborene Widerstandsfähigkeit"] = {
375544,
387227,
},
["Speed 2 [DNT]"] = {
375545,
},
["Speed 3 [DNT]"] = {
375546,
},
["Speed 4 [DNT]"] = {
375548,
},
["[DNT]Bunny Dummy Cave Aura"] = {
375552,
},
["Berylpelz"] = {
375553,
},
["Totem der Windhose"] = {
375555,
375559,
375571,
},
["Üppiges Wachstum"] = {
375561,
},
["Impaled by Djaradin Spear [DNT]"] = {
375563,
},
["Blade of the Storm-Eater Visual"] = {
375564,
},
["[DNT]Water Pylon Interact Spell"] = {
375566,
},
["Zeitverlorenes Vorquinfohlen"] = {
375567,
},
["Harke werfen"] = {
375570,
},
["Glitschig!"] = {
375572,
},
["Fokusse des Lebens"] = {
375574,
},
["Kochender Dampf"] = {
375579,
},
["Zephyrschmettern"] = {
375580,
376099,
376106,
376107,
376109,
376111,
376114,
389790,
390136,
},
["Ewiges Portal"] = {
375584,
375588,
1233091,
1233092,
1256360,
},
["Dragonriding: AdvFlyLeft [DNT]"] = {
375586,
},
["Dampfschutz"] = {
375587,
375594,
},
["[DNT] Rescuing Lukh"] = {
375589,
},
["Lavaboden"] = {
375590,
375592,
375612,
452475,
452476,
462441,
},
["Grünlingsexplosion"] = {
375591,
},
["[DNT]Cancel Carrying Aura"] = {
375595,
},
["Launisches Wachstum"] = {
375596,
375602,
375606,
},
["Schwerer Blizzard"] = {
375599,
375621,
376671,
},
["Pallibrius"] = {
375600,
414979,
},
["Siedende blaue Magie"] = {
375607,
},
["Lavabodenbeschwörung"] = {
375611,
445905,
},
["Gefrorener Fokus"] = {
375617,
},
["Ionisierende Aufladung"] = {
375620,
375630,
375631,
375634,
375637,
376581,
381401,
},
["Egg Wagon Dies [DNT]"] = {
375623,
},
["Gain Egg Wagon Death Area Trigger [DNT]"] = {
375624,
},
["Flammenkugeln"] = {
375632,
410542,
429875,
},
["[PH] Orb Spell"] = {
375635,
375640,
375641,
375643,
},
["Egg Wagon Death Ping [DNT]"] = {
375639,
},
["Kobaldt"] = {
375642,
},
["[PH] Brown Flowered Porcupine"] = {
375644,
},
["Schwebende Sande"] = {
375646,
},
["Wilder Ausbruch"] = {
375647,
375650,
375652,
412413,
412417,
412419,
},
["Ermächtigende Sande"] = {
375648,
375651,
},
["Erfüllter Boden"] = {
375649,
},
["Wandernde Sande"] = {
375655,
375657,
375664,
},
["Flying Creatures: FlySitGroundDown  [DNT]"] = {
375658,
},
["On Start [DNT]"] = {
375661,
395850,
},
["Egg Wagon Death Insurance Ping [DNT]"] = {
375662,
},
["Dragonriding: Settle (One-Shot) [DNT]"] = {
375663,
},
["[DNT] Ezrigeth Personal Phase"] = {
375665,
},
["Dragonriding : FlyToGroundSettle [DNT]"] = {
375666,
},
["Gnoll 01 Hit [DNT]"] = {
375667,
},
["Gnoll 02 Hit [DNT]"] = {
375668,
},
["[DND] Create Area Trigger - Turret"] = {
375669,
},
["Eisfessel"] = {
375671,
},
["Gnoll 03 Hit [DNT]"] = {
375673,
},
["Sneaky Phial Duration Enforcer (DNT)"] = {
375674,
},
["[DNT] Cancel Personal Phase"] = {
375675,
},
["Familiar entsenden"] = {
375676,
},
["On Ready[DNT]"] = {
375677,
},
["Remove all Debuffs [DNT]"] = {
375678,
},
["Read Magical Tome(01) (ChannelDirected) [DNT]"] = {
375679,
},
["Krug mit Gewürzen anwenden"] = {
375680,
375681,
375723,
},
["Explorers Wagon Loaded with Dragon Crate [DNT]"] = {
375682,
},
["Starker Sturm"] = {
375683,
388650,
},
["Sengende Magie"] = {
375684,
},
["Generic Cast Bronze Magic[DNT]"] = {
375688,
434527,
},
["Event Conversation"] = {
375692,
375693,
375741,
375745,
376916,
376919,
376985,
376986,
},
["Stürmische Unbändigkeit"] = {
375694,
},
["[DNT] Lukh visibility"] = {
375695,
},
["Player Condition Test Aura [DNT]"] = {
375696,
},
["[DND] Fire Elemental Channel"] = {
375697,
},
["Versengende Winde"] = {
375703,
},
["Kurog beschwört den Sturm"] = {
375704,
},
["Spyragos"] = {
375707,
},
["Ursturmling"] = {
375713,
},
["Schwerer Hieb"] = {
375719,
387083,
1231049,
},
["Battlefield - While Running In [DNT]"] = {
375720,
},
["Azuressenzexplosion"] = {
375721,
},
["Wütender Wirbelsturm"] = {
375730,
375752,
375770,
376176,
},
["Tierhäute aufbereiten - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
375731,
},
["Stasisritual"] = {
375732,
375738,
},
["Windgesegneter Speer"] = {
375734,
},
["[DNT] Create Healing Trigger"] = {
375735,
},
["[DNT] Create Debuff Trigger"] = {
375737,
},
["(Cosmetic) Blazing Hammer"] = {
375739,
375742,
},
["[DNT] Breath of Life"] = {
375744,
},
["[DNT] Summon Healing Bunny"] = {
375746,
},
["(Cosmetic) Might of the Forge"] = {
375747,
375755,
},
["Kesseldämpfe"] = {
375753,
391427,
},
["Mammutfalle"] = {
375754,
375803,
},
["Spanne der Ewigkeit"] = {
375757,
},
["[DNT] Summon Debuff Bunny"] = {
375758,
},
["Gnollholzhammer"] = {
375759,
},
["[DNT] Breath of Death"] = {
375760,
},
["[DNT] Periodic Breath of Life"] = {
375761,
},
["[DNT] Periodic Breath of Death"] = {
375762,
},
["Tierhäute aufbereiten - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
375763,
},
["Korb mit Gewürzen anwenden"] = {
375764,
375765,
375766,
},
["Kessel mit Gewürzen anwenden"] = {
375769,
375771,
375774,
},
["Köder für Schuppenbauchmakrelen"] = {
375773,
375779,
},
["[DNT] Strafe Test"] = {
375775,
},
["Kausalität"] = {
375777,
},
["Köder für Tausendbisspiranhas"] = {
375781,
375782,
},
["Köder für temporale Drachenköpfe"] = {
375784,
375786,
},
["Köder für himmelblaue Stachelfische"] = {
375785,
375787,
},
["Conversation: Left A [DNT]"] = {
375788,
},
["Conversation: Left B [DNT]"] = {
375790,
},
["Despawn Summons - quest abandon spell [DNT]"] = {
375791,
},
["Donnernde Präsenz"] = {
375792,
396232,
396233,
},
["Sandessenz"] = {
375793,
},
["Shikaartonikum"] = {
375794,
},
["Adlerfedertalisman"] = {
375795,
},
["Animosität"] = {
375797,
},
["Conversation: Right [DNT]"] = {
375800,
},
["Feuriger Schub"] = {
375801,
375802,
},
["Channel: Carry Raw Meat [DNT]"] = {
375804,
408191,
},
["Cosmetic Timer Overhead"] = {
375807,
},
["Channel: Carry Cooked Meat [DNT]"] = {
375808,
424013,
},
["Bindung der Bruthüterin"] = {
375809,
396175,
396177,
},
["Channel: Carry Dead Drakonid [DNT]"] = {
375811,
},
["[DNT] Summon tuskarr Warrior"] = {
375814,
},
["Drachkinbedrohung"] = {
375815,
},
["[DNT] Summon Tuskarr Warrior"] = {
375816,
},
["Verwundete tragen"] = {
375817,
},
["[DNT] Channel: Water Orb"] = {
375818,
},
["Conversation: Wrathion Leaves [DNT]"] = {
375822,
},
["Bruthüterin"] = {
375823,
376733,
376995,
381429,
381431,
398953,
398975,
398976,
399976,
399977,
399978,
399989,
399992,
399994,
399995,
399996,
399997,
399998,
399999,
400001,
400002,
400003,
400005,
400041,
400042,
400044,
400045,
400211,
400212,
400213,
400214,
400216,
400545,
},
["Zerschmetternde Präsenz"] = {
375824,
396220,
396222,
},
["Djaradin Execute [DNT]"] = {
375826,
},
["Brandheiße Präsenz"] = {
375828,
396197,
396201,
},
["Wut der Gelegehüterin"] = {
375829,
},
["Ausbrechende Entstehung"] = {
375830,
375847,
375848,
375850,
375851,
},
["Großstab der Bruthüterin"] = {
375832,
375834,
375842,
375843,
375946,
379416,
380175,
380178,
380488,
381354,
392310,
},
["Carry Black Dragon Eggs [DNT]"] = {
375833,
},
["Execute Flavor Trigger [DNT]"] = {
375836,
},
["Kristalliner Lapis"] = {
375845,
},
["[DNT]Mara Channel"] = {
375849,
},
["Channel: Carry Dragon Crystal [DNT]"] = {
375853,
},
["[DNT] Throw Chakram"] = {
375854,
},
["Keshkis Käfergefäß"] = {
375855,
},
["[DNT] Conjure Sun Orb"] = {
375856,
},
["Channel: Throw Dragon Crystal [DNT]"] = {
375857,
},
["Kill Credit: Weapons [DNT]"] = {
375859,
},
["[DNT] Channel: Earth (ChannelCastOmni)"] = {
375861,
},
["Fokusgroßstab"] = {
375863,
381447,
1226487,
},
["Start RP [DNT]"] = {
375866,
399050,
403718,
418768,
422482,
422496,
423893,
},
["Tödliche Steinklauen"] = {
375870,
378783,
378784,
380180,
},
["Wut der Bruthüterin"] = {
375879,
},
["[DNT] Generic Sound Squisher - Wind Silencer"] = {
375880,
},
["Zorn des Großstabs"] = {
375882,
375883,
375889,
390710,
398443,
},
["Banner platzieren (wirken)"] = {
375885,
},
["Schattenhafte Einsicht"] = {
375888,
375981,
1287613,
},
["[DNT] Throw Meat"] = {
375895,
375897,
},
["[DNT]Cancel Mara's Beam"] = {
375896,
},
["Szenario-GUID verlassen"] = {
375906,
},
["Schatzkarte: Die Küste des Erwachens"] = {
375918,
},
["Schatzkarte: Thaldraszus"] = {
375920,
387040,
},
["Mit Klein Ko reiten"] = {
375921,
},
["Removing Egg [DNT]"] = {
375925,
},
["Schatzkarte: Das Azurblaue Gebirge"] = {
375926,
},
["Verborgenes Schrumpfen"] = {
375930,
412585,
412586,
},
["Abgefüllte Pheromone"] = {
375935,
383128,
},
["[DNT] Channel Water: Pylon"] = {
375940,
},
["Channel: Lava Beam [DNT]"] = {
375941,
},
["Umsturz"] = {
375943,
},
["Stoßangriff"] = {
375944,
375945,
},
["Eiszeitliche Woge"] = {
375951,
375952,
375954,
386559,
386562,
386612,
395426,
454668,
454671,
},
["Feuergeschütz"] = {
375959,
375975,
375977,
},
["Lava Trail [DNT]"] = {
375960,
},
["Vignette: Säbelzahn"] = {
375966,
},
["Vignette: Hornschreiter"] = {
375980,
},
["[DNT]Visual"] = {
375987,
1264324,
},
["Treffsicherer Hieb"] = {
375988,
},
["Merithra rufen"] = {
375992,
376006,
376011,
},
["Verzauberte Saat"] = {
375993,
376004,
376005,
376007,
376010,
376012,
},
["Geringes Verängstigen"] = {
375997,
375998,
},
["Schwache Raserei"] = {
375999,
376000,
},
["[DNT] Kill Credit (Eager)"] = {
376001,
},
["Begleiter wiederbeleben"] = {
376002,
},
["Totem Binding Eagle [DNT]"] = {
376009,
},
["Schnelles Ausbrüten"] = {
376016,
376073,
376074,
376077,
376160,
376198,
376214,
376255,
376256,
376592,
376599,
380181,
},
["[DNT] Boss Ward - Apply Max Stacks"] = {
376017,
},
["Khanam Matra beschwören"] = {
376018,
376019,
376294,
390809,
390811,
},
["End RTC: Ruby Oathstone [DNT]"] = {
376021,
},
["Start RTC: Raszageth Arrival [DNT]"] = {
376022,
},
["Start RTC: Ruby Oathstone [DNT]"] = {
376023,
},
["Rote Revitalisierung"] = {
376024,
},
["Itchy Funkwackel beschwören"] = {
376025,
376028,
},
["Himmelsreiten"] = {
376027,
406095,
415581,
445964,
459188,
1227904,
},
["Avatar des Sturms"] = {
376030,
376033,
437134,
},
["Belikas Bericht"] = {
376040,
},
["\"Motiviert\""] = {
376051,
},
["Aura des Sturms"] = {
376052,
},
["[DNT]Water Elemental Channel"] = {
376057,
},
["Herbeigezauberter Windteufel"] = {
376064,
},
["Raven Transform [DNT]"] = {
376065,
},
["Pein des Sturms"] = {
376069,
},
["Channel: Red Dragon Magic (ChannelCastOmni) [DNT]"] = {
376071,
},
["[DNT] Kill Credit: Frogs Released"] = {
376072,
},
["Speer des Champions"] = {
376079,
376080,
376081,
376083,
376084,
1261759,
1271980,
1271981,
1271982,
1298908,
1298909,
1298910,
1298915,
1298917,
},
["Kettenspeer des Champions"] = {
376085,
},
["Prisma neigen"] = {
376092,
},
["Tomuls Bericht"] = {
376093,
},
["Raszageths Ruin"] = {
376094,
376095,
},
["Seshtengs Bericht"] = {
376096,
386067,
},
["Convergent Prism - Beam Visual (Red) (DNT)"] = {
376100,
},
["Life Pools Landing Timeline Scene [DNT]"] = {
376108,
},
["Attack2HL>CombatWound/Parry2HL"] = {
376110,
},
["Sparring Aura: Attack2HL (Wound/Parry)[DNT]"] = {
376112,
},
["Odem des Windes"] = {
376115,
463135,
465539,
1216765,
1217137,
},
["Cosmetic - Storm State and Name Override [DNT]"] = {
376116,
},
["Kampf bis 90% Gesundheit ignorieren"] = {
376119,
},
["Bollwerkrückschlag"] = {
376123,
},
["End RTC: Alexstrasza Wrathion Argument [DNT]"] = {
376130,
},
["Start RTC: Alexstrasza Wrathion Argument [DNT]"] = {
376131,
},
["Hornschreiterregeneration"] = {
376132,
},
["Life Pools Landing Timeline Scene End [DNT]"] = {
376135,
},
["Summon Laser Stalker (DNT)"] = {
376136,
},
["Erstickende Fäulniswolke"] = {
376137,
376149,
376170,
454584,
454589,
},
["Ping Eagle [DNT]"] = {
376139,
},
["Verzauberte Werkzeuge beschwören"] = {
376142,
},
["Talk>Salute [DNT]"] = {
376143,
},
["[DNT] Summon decay ooze"] = {
376145,
},
["Talk>Cheer [DNT]"] = {
376146,
},
["Conversation Aura: Talk/Salute/Cheer/Laugh [DNT]"] = {
376147,
},
["Klarheit im Geist"] = {
376150,
},
["Packmulipfeife"] = {
376152,
},
["Prisma drehen"] = {
376155,
},
["Weiter Schlund"] = {
376156,
},
["Channel: Centaur Dig [DNT]"] = {
376161,
},
["Höllenhundgraben"] = {
376162,
},
["Instinktives Arkana"] = {
376164,
},
["Knockback Self 20-50"] = {
376165,
384077,
1213574,
},
["Drakonisches Vermächtnis"] = {
376166,
},
["Schießt auf mich!"] = {
376167,
},
["Experimentelle Brühe werfen"] = {
376169,
},
["Erfrischende Gezeiten"] = {
376171,
},
["Prisma ein- und ausschalten"] = {
376172,
},
["Ewigkeitszone"] = {
376177,
376271,
376273,
376325,
376350,
},
["Convergent Prism - Beam Visual (Green) (DNT)"] = {
376178,
},
["Lebenskraftheiler"] = {
376179,
},
["Convergent Prism - Beam Visual (Blue) (DNT)"] = {
376180,
},
["Odem des Windes beschwören"] = {
376181,
},
["Urzeitaffinität"] = {
376187,
376574,
376575,
376577,
376578,
376579,
377329,
},
["Ewigkeitskugel"] = {
376188,
376194,
376292,
376293,
376319,
376321,
},
["Ausbreitender Verfall"] = {
376190,
},
["Verfallsverwandlung"] = {
376191,
376201,
},
["Zeitstrom zurückspulen"] = {
376197,
376205,
376208,
376209,
376211,
455346,
},
["Lohende Detonation"] = {
376200,
},
["Gerade zur rechten Zeit"] = {
376204,
},
["Die Macht des Wassers"] = {
376206,
376226,
},
["Gefahr verzögern"] = {
376207,
1239574,
},
["Drachenseele anketten"] = {
376215,
},
["Merithras Bericht"] = {
376216,
},
["Schattenhafter Geistererscheinungszustand, blau, mit Fesseln"] = {
376217,
},
["Dampfblitzsalve"] = {
376218,
376222,
376223,
376230,
},
["Dreadlord Transform Visual"] = {
376219,
},
["Camp Nowhere Quest Aura [DND]"] = {
376220,
},
["Verfallen"] = {
376227,
},
["Kriegsgleven von Azzinoth"] = {
376228,
381618,
},
["Seelenenergie spüren"] = {
376229,
},
["Fäulnisfontäne"] = {
376231,
376797,
376811,
},
["Camp Antonidas Quest Aura [DND]"] = {
376232,
},
["Band der Neuanfänge"] = {
376233,
},
["Iskaara Quest Aura [DND]"] = {
376234,
},
["Ronin's Shield Quest Aura [DND]"] = {
376235,
},
["Resonanzsphäre"] = {
376236,
},
["Nozdormus Lehren"] = {
376237,
},
["Schonfrist"] = {
376239,
},
["Zeitlose Magie"] = {
376240,
},
["ReverseCast: Challenge BlackTalon"] = {
376243,
},
["Water Elemental Spell>Dodge [DNT]"] = {
376244,
},
["Sparring Aura: AttackUnarmed/Water Elemental Spell [DNT]"] = {
376245,
},
["Runenbeherrschung"] = {
376251,
},
["[DNT] Spar"] = {
376253,
376254,
},
["[DNT/Unused] AI Cast Flowery"] = {
376261,
},
["[DNT] Kill Credit (Froggy)"] = {
376262,
},
["[DNT]Leave Area, play RTC1"] = {
376265,
},
["Grabender Schlag"] = {
376266,
376272,
376274,
457455,
457458,
457461,
},
["Timeport to Temporal Conflux from race/Black Empire end [DNT]"] = {
376269,
},
["[DNT] Kill Credit (Caring)"] = {
376270,
},
["Channel: Water from Target, Steam on target [DNT]"] = {
376275,
},
["Spitzenjäger"] = {
376281,
376283,
385742,
},
["Tüchtigkeitsbeweis"] = {
376282,
376284,
},
["Herausforderungshorn"] = {
376286,
},
["Taivan beschwören"] = {
376288,
381939,
381940,
387164,
387825,
387885,
388910,
388934,
389361,
389362,
397181,
397200,
397203,
},
["Summon Storm Elemental [DNT]"] = {
376289,
},
["Furcht vor dem Vortex"] = {
376290,
},
["Unaufhaltsamer Vortex"] = {
376291,
},
["[DNT]Podlings Throwing Things"] = {
376297,
},
["Exclamation>Laugh [DNT]"] = {
376298,
},
["Exclamation>No [DNT]"] = {
376299,
},
["Exclamation>Yes [DNT]"] = {
376301,
383206,
},
["Fürst Blattington beschwören"] = {
376302,
},
["Conversation Aura: Talk/Point/Question/Exclaim [DNT]"] = {
376303,
459737,
},
["Channel: Water, swirl on target  [DNT]"] = {
376305,
},
["[DNT] Summon Eagle"] = {
376314,
},
["Fulminante Ladung"] = {
376315,
377467,
377755,
377881,
377885,
377886,
377888,
377889,
377893,
378829,
399346,
},
["Zauberbuch reiten"] = {
376316,
376320,
},
["Feuertor"] = {
376317,
},
["Zauberbuch kontrollieren"] = {
376318,
},
["Handelspostenquest starten - Einweisung und monatlich"] = {
376322,
},
["Sulfuras, Hand von Ragnaros"] = {
376328,
376409,
376414,
376420,
376428,
},
["Temporalzone"] = {
376333,
455344,
},
["Kill Credit: Fly to Obsidian Bulwark [DNT]"] = {
376338,
},
["Drawing Eagle Magic [DNT]"] = {
376339,
},
["Channel: Frost Breath to Target [DNT]"] = {
376340,
421625,
},
["Despawn Guardians [DNT]"] = {
376341,
397395,
},
["Maintain Scenario (Power Struggle)"] = {
376342,
},
["Jagdfähigkeiten der Shikaar erlernen"] = {
376344,
},
["Kosmetischer Luftstrahl"] = {
376348,
},
["RTC: Aktivierung des Schwursteins"] = {
376352,
},
["Channel: Chain of Ice, Self [DNT]"] = {
376353,
},
["Kosmetischer Blitzstrahl"] = {
376358,
},
["Fireflies [DNT]"] = {
376360,
},
["Dragonspawn Red Flower Crown [DNT]"] = {
376364,
},
["Dragonspawn Glasses  [DNT]"] = {
376365,
},
["[DNT] Quest Shader"] = {
376371,
},
["Eindösen"] = {
376372,
},
["Summon Brackenhide Romp Questgivers (DNT)"] = {
376373,
376477,
376479,
376480,
},
["Arlins Todesmarkierung"] = {
376374,
},
["[DNT] Kill Credit + Fade"] = {
376375,
},
["Stand (Var 0 Only, LUltra Low Prio) [DNT]"] = {
376377,
},
["Channel: Arcane Chaos [DNT]"] = {
376378,
},
["Arcane Chaos [DNT]"] = {
376379,
},
["Kriegsdrang"] = {
376380,
},
["Tiered Medallion Setting - Upgrade"] = {
376382,
376383,
376384,
376408,
376410,
376411,
376412,
376413,
},
["Time Punch Cover [DNT]"] = {
376386,
},
["[DNT] Ward Remove Stack"] = {
376387,
},
["[DNT] OOC Heal"] = {
376388,
376390,
376391,
},
["Schneller Läufer"] = {
376393,
},
["[DNT] Ward Remove Proc Aura"] = {
376394,
},
["[DNT] Q2AB Completed Conversation"] = {
376395,
},
["Windtor"] = {
376396,
},
["[DNT] Q2AB Accept Conversation"] = {
376398,
},
["Arcane Blast (DNT)"] = {
376415,
376419,
},
["Hornswog Name Override [DNT]"] = {
376417,
},
["Time Punch [DNT]"] = {
376421,
376427,
376433,
376454,
376455,
376460,
376461,
376464,
376465,
376485,
376486,
377121,
377188,
377193,
377200,
377202,
377207,
377208,
377212,
377213,
377215,
377216,
377224,
377225,
377232,
377235,
377240,
377241,
377248,
377249,
377285,
377286,
377287,
377288,
377289,
377290,
377291,
377292,
377293,
377294,
377296,
377297,
377298,
377299,
377300,
377301,
377302,
377303,
377304,
377306,
377307,
386409,
388052,
388216,
389468,
389469,
389471,
394116,
394122,
394124,
394128,
394672,
394674,
394696,
394697,
394793,
394796,
394908,
394909,
395447,
395728,
395735,
},
["Wasserpfeilgeschoss"] = {
376426,
1240178,
},
["Einhüllende Erde"] = {
376430,
391055,
391056,
},
["Fleisch auflösen"] = {
376431,
1307131,
},
["Emulsifying Wave"] = {
376432,
},
["Cosmetic - Attack 1H [DNT]"] = {
376436,
},
["Horn des mächtigen Jägers"] = {
376438,
},
["Foliantansturm"] = {
376439,
},
["[DNT] Clans of the Plains - Quest Launch"] = {
376440,
},
["Drakonische Klinge"] = {
376441,
},
["Open Garrision Tree [DNT]"] = {
376443,
376476,
378853,
},
["Tiered Medallion Setting - No More Upgrades"] = {
376447,
},
["Teleport to Conservatory Outpost [DNT]"] = {
376451,
},
["Raszageth gegen Ebyssian, Aufräumen"] = {
376459,
},
["Windfiend Summoning Trigger Visual"] = {
376462,
},
["[DNT]Podlings Riding Vorquin"] = {
376466,
},
["Verwundeter Jäger"] = {
376468,
},
["Zorniger Strom"] = {
376469,
},
["Fäulnisritual"] = {
376474,
422538,
423198,
436844,
},
["Wilder Ritt mit dem Majordomus"] = {
376478,
},
["[DNT] Kill Credit: Khansguard Akato"] = {
376481,
},
["[DNT] Play RTC: MOK - Meeting of Khans"] = {
376482,
},
["[DNT]Fire Elementals Throwing Things"] = {
376483,
},
["Besudeltes Ritual"] = {
376488,
},
["Glowy [DNT]"] = {
376489,
377508,
},
["Scare Ducks [DNT]"] = {
376490,
},
["Kapuze der dringlichen Zeit"] = {
376492,
393825,
},
["Amicia des Blauen"] = {
376493,
387143,
387144,
},
["Wutentbrannte Bindung der Gestik"] = {
376494,
387134,
},
["Wutentbrannte Beinwickel der Wahrscheinlichkeit"] = {
376495,
387307,
387318,
387324,
387334,
},
["Blaue Drachensohlen"] = {
376496,
383200,
},
["Verbündetenhandgelenksschützer der Zeitverschiebung"] = {
376497,
},
["Azurgewobene Robe"] = {
376500,
},
["Azurgewobene Pantoffeln"] = {
376501,
},
["Azurgewobener Mantel"] = {
376502,
},
["Chronostoffhandschuhe"] = {
376503,
},
["Chronostoffgamaschen"] = {
376504,
},
["Chronostoffschärpe"] = {
376505,
},
["Geschneiderter Umhang des Inspektors"] = {
376506,
},
["Stoffrobe des Inspektors"] = {
376507,
},
["Stofftreter des Inspektors"] = {
376508,
},
["Stoffbänder des Inspektors"] = {
376509,
},
["Schillernder Wildstoffschal"] = {
376510,
},
["Schillerndes Wildstoffgewand"] = {
376511,
},
["Schillernde Wildstoffpantoffeln"] = {
376512,
},
["Schillernde Wildstoffhandlappen"] = {
376513,
},
["Schillernde Wildstoffkopfbedeckung"] = {
376514,
},
["Schillernde Wildstoffhosen"] = {
376515,
},
["Schillernde Wildstoffschulterstacheln"] = {
376516,
},
["Schillernder Wildstoffgürtel"] = {
376517,
},
["Schillernde Wildstoffgelenkbänder"] = {
376518,
},
["Wildstoffumhang des blutroten Kämpfers"] = {
376519,
},
["Wildstofftunika des blutroten Kämpfers"] = {
376520,
},
["Wildstofftreter des blutroten Kämpfers"] = {
376521,
},
["Wildstoffhandschuhe des blutroten Kämpfers"] = {
376522,
},
["Wildstoffkapuze des blutroten Kämpfers"] = {
376523,
},
["Wildstoffgamaschen des blutroten Kämpfers"] = {
376524,
},
["Wildstoffschulterpolster des blutroten Kämpfers"] = {
376525,
},
["Wildstoffschärpe des blutroten Kämpfers"] = {
376526,
},
["Wildstoffbänder des blutroten Kämpfers"] = {
376527,
},
["Wildstofftasche"] = {
376528,
},
["Azurgewobener Expeditionsrucksack"] = {
376529,
},
["Wildstoffverband"] = {
376530,
},
["Forscherbanner der Kräuterkunde"] = {
376531,
387218,
387229,
387249,
387251,
387255,
387257,
},
["Forscherbanner der Geologie"] = {
376532,
387909,
387911,
387933,
387934,
387935,
387937,
},
["Raues Poliertuch"] = {
376533,
},
["Schillerndes Poliertuch"] = {
376534,
},
["Lodernder Stickereifaden"] = {
376535,
},
["Chromatischer Stickereifaden"] = {
376536,
},
["Schimmernder Stickereifaden"] = {
376537,
},
["Schillernder Zauberfaden"] = {
376538,
387284,
387285,
387286,
},
["Gefrorener Zauberfaden"] = {
376539,
387291,
387293,
387294,
},
["Temporaler Zauberfaden"] = {
376540,
387295,
387296,
387298,
387302,
387303,
387306,
},
["Blaues Seidenfutter"] = {
376541,
387335,
387339,
396377,
},
["Bronzierte Griffwickel"] = {
376542,
388069,
388081,
388083,
396442,
},
["Wildstoffalchemistenrobe"] = {
376543,
},
["Wildstoffalchemistenrobe des Meisters"] = {
376544,
},
["Wildstoffschneiderumhang"] = {
376545,
},
["Schneidereigewänder aus Drachenstoff"] = {
376546,
},
["Wildstoffkochmütze"] = {
376547,
},
["Wildstoffkochmütze des Meisters"] = {
376548,
},
["Wildstoffverzaubererhut"] = {
376549,
},
["Wildstoffverzaubererhut des Meisters"] = {
376550,
},
["Wildstoffanglermütze"] = {
376551,
},
["Wildstoffanglermütze des Meisters"] = {
376552,
},
["Wildstoffgärtnerhut"] = {
376553,
},
["Wildstoffgärtnerhut des Meisters"] = {
376554,
},
["Wildstoffballen"] = {
376555,
},
["Azurgewobener Ballen"] = {
376556,
},
["Chronostoffballen"] = {
376557,
},
["Schillernder Wildstoffballen"] = {
376558,
},
["Wutentbrannter Wildstoffballen"] = {
376559,
},
["Einfach genähte Reagenzientasche"] = {
376560,
},
["Chronostoffreagenzientasche"] = {
376561,
},
["Auftrennen der Dracheninseln"] = {
376562,
},
["Mit Drakoniumstoffschere spielen"] = {
376563,
},
["Mit Khaz'goritstoffschere spielen"] = {
376564,
},
["Lieblingsplüschente"] = {
376565,
},
["Tristes Sargtuch"] = {
376566,
383503,
},
["Zeitreisekissen"] = {
376567,
387288,
},
["Kaltes Kissen"] = {
376568,
387381,
},
["Marktzelt"] = {
376569,
},
["Expeditionszelt der Drachenschuppenexpedition"] = {
376570,
},
["Dragonriding: AdvFlyFlap (One-Shot) [DNT]"] = {
376572,
},
["Dragonriding: AdvFlySlowFall [DNT]"] = {
376573,
},
["Ebyssians Zubeißen"] = {
376576,
},
["Kantiger Endlosdiamant"] = {
376582,
377219,
377470,
377471,
377472,
},
["Ego übersteigern"] = {
376583,
376584,
},
["Retreat to Back"] = {
376586,
},
["Retreat to Escape"] = {
376587,
},
["[DNT] Summon Bronze Temple Crystal - No Timeling"] = {
376588,
},
["Start RTC: Alexstrasza Raszageth Fight [DNT]"] = {
376595,
},
["[DNT] Allow Power Crystal Re-Summon"] = {
376596,
},
["Jagdbonusziele aktivieren"] = {
376597,
},
["[DNT] Ch 4 - Q03 - Despawn Chunks"] = {
376598,
},
["Arkanobombe"] = {
376600,
376607,
},
["Verpuffter Stolz"] = {
376601,
},
["Zum Dienst melden"] = {
376603,
},
["Maintain Amella Outside Wingrest Embassy [DNT]"] = {
376606,
},
["Force Fly Anim Tier In Combat Aura"] = {
376608,
},
["Leder aufbereiten - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
376611,
440937,
},
["Leder aufbereiten - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
376612,
440938,
},
["Schuppen aufbereiten - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
376613,
},
["Schuppen aufbereiten - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
376614,
},
["Der dritte Behüter"] = {
376616,
},
["Drakoniumarmschützer des blutroten Kämpfers"] = {
376617,
},
["Drakoniumbrustplatte des blutroten Kämpfers"] = {
376618,
},
["Drakoniumstulpen des blutroten Kämpfers"] = {
376619,
},
["Drakoniumbeinschützer des blutroten Kämpfers"] = {
376620,
},
["Drakoniumhelm des blutroten Kämpfers"] = {
376621,
},
["Drakoniumschulterstücke des blutroten Kämpfers"] = {
376622,
},
["Drakoniumsabatons des blutroten Kämpfers"] = {
376623,
},
["Drakoniumtaillenschutz des blutroten Kämpfers"] = {
376624,
},
["Start Conversation: Talking Heads 1 [DNT]"] = {
376625,
414498,
},
["Start Conversation: Talking Heads 2 [DNT]"] = {
376626,
415378,
},
["Start Conversation: Talking Heads 3 [DNT]"] = {
376627,
415380,
},
["Killed 3 Shamans Convo (DNT)"] = {
376631,
},
["Arkaner Geisterstrahl"] = {
376632,
376633,
377568,
388587,
388592,
},
["Eisenspeer"] = {
376634,
376644,
376660,
376686,
376812,
},
["Sturmimmunität"] = {
376639,
},
["Channel: Carry Rack Spear [DNT]"] = {
376641,
},
["Gabe der Aspekte"] = {
376643,
},
["Goblinverkleidung"] = {
376646,
},
["Summon Lunker (cap)"] = {
376647,
},
["[DNT] Summon Horse"] = {
376650,
},
["Saurer Apfel"] = {
376662,
},
["Ohunastange"] = {
376664,
},
["Hall of Aspects Attacker Ping 1"] = {
376667,
},
["Conversation 02 [DNT]"] = {
376672,
},
["Conversation 03 [DNT]"] = {
376673,
},
["Conversation 04 [DNT]"] = {
376674,
},
["Wissen der Zeitwanderer"] = {
376675,
376682,
383034,
385625,
},
["Temporalexplosion"] = {
376679,
384652,
385476,
431695,
431698,
},
["Raszageths Sturm"] = {
376680,
},
["Eisenstampede"] = {
376683,
376684,
376685,
376687,
376688,
376761,
},
["Primalisteninfusion"] = {
376690,
},
["Aegis der Zeit"] = {
376691,
376693,
},
["Sendrax: Run Away [DNT]"] = {
376692,
},
["Any Book Collected [DNT]"] = {
376694,
},
["In der Zeit feststecken"] = {
376696,
},
["Conversation: Lava Pylon Warning [DNT]"] = {
376701,
},
["Sendrax is Tanking [DNT]"] = {
376702,
},
["Dead [DNT]"] = {
376704,
},
["Knisternder Schild"] = {
376705,
376724,
},
["Cancel Egg Aura + Despawn Egg [DNT]"] = {
376707,
},
["Xius [DNT]"] = {
376709,
},
["Akxall [DNT]"] = {
376710,
},
["Zahkrana [DNT]"] = {
376711,
},
["Mother Elion [DNT]"] = {
376712,
},
["Bring Majordomo in [DNT]"] = {
376713,
},
["Channel: Sharpen Sword [DNT]"] = {
376715,
},
["Arcane Shield (DNT)"] = {
376740,
377774,
377778,
377799,
},
["[DNT] Card script"] = {
376741,
},
["Cancel: Invis [DNT]"] = {
376745,
400653,
},
["Spawn In Visuals (From Point) [DNT]"] = {
376746,
},
["Periodic Blasts (DNT)"] = {
376748,
},
["Make Invis [DNT]"] = {
376749,
},
["Sturmkraftangriff"] = {
376758,
},
["Zauberstab der Negation"] = {
376762,
376773,
379020,
},
["Balken"] = {
376763,
},
["Anfängertraining"] = {
376764,
},
["Channel: Lavastorm [DNT]"] = {
376765,
},
["Holding Offering - Right Hand (DNT)"] = {
376775,
},
["Grundlagen des Himmelsreitens"] = {
376777,
441143,
},
["Durchwühlen"] = {
376778,
},
["Magmaschild"] = {
376780,
379420,
},
["Autolevel up to 65 (DNT)"] = {
376782,
},
["Antlitzgestalt"] = {
376785,
376787,
379034,
382916,
},
["[DNT] Sit Ground Channel"] = {
376790,
},
["Schatzberg"] = {
376791,
},
["Cosmetic - Sleep Zzz Breakable (Djaradin)"] = {
376792,
},
["Opfergabe werfen"] = {
376793,
},
["Ball erschaffen"] = {
376794,
376795,
1270603,
},
["Carrying Argali  [DNT]"] = {
376796,
},
["OnLunkerr Handler (Harpooned!)"] = {
376798,
},
["Erde fokussieren"] = {
376799,
376800,
376803,
},
["Ekrazathals bunter Reißzahn"] = {
376801,
},
["Channel: Lava (ChannelCastDirected) [DNT]"] = {
376804,
},
["Horn der großen Jagd"] = {
376806,
376810,
},
["Drake Ping (DNT)"] = {
376813,
377872,
378320,
},
["Flüssiger Mut"] = {
376814,
},
["Summon Toddy (Aspects)"] = {
376816,
},
["Frostiges Aufwertungsset anwenden"] = {
376819,
376845,
376847,
},
["Ping Toddy Entry (Aspects)"] = {
376820,
},
["Ping Toddy Starts Event"] = {
376821,
},
["Wildes Aufwertungsset anwenden"] = {
376822,
376844,
376848,
},
["Von Opfergabe getroffen"] = {
376824,
},
["[DND] Summon Ice Block Test"] = {
376826,
},
["Leitfähiger Schlag"] = {
376827,
},
["[DNT] Stage Two Visuals"] = {
376828,
},
["Immunität gegen 'Schneeblind'"] = {
376830,
},
["Essenz manifestieren"] = {
376833,
},
["Burning [DNT]"] = {
376838,
1236495,
},
["Verstärktes Aufwertungsset anwenden"] = {
376839,
376843,
376849,
},
["[DNT] Ch 4 - Q01 - Chromie Area Trigger"] = {
376853,
},
["[DNT] Tell Gnoll 2 to go Aggro"] = {
376854,
},
["Nozdormus Ankunft"] = {
376856,
376979,
},
["Sicherheitslaser"] = {
376857,
},
["Abandon and Reset Personal Phase [DNT]"] = {
376859,
},
["Instabile Salve"] = {
376860,
377003,
},
["Statischer Speer"] = {
376864,
376865,
376866,
376871,
403404,
},
["[DNT]Tyrannikus Podlings Attacking"] = {
376867,
},
["Erde verteilen"] = {
376868,
},
["Konzentration des Adlers"] = {
376870,
},
["Rubinessenzexplosion"] = {
376872,
},
["Otto"] = {
376873,
},
["Brauner Späherottuk"] = {
376875,
},
["Elementarseelenkäfig"] = {
376878,
},
["Ottuk des Elfenbeinhändlers"] = {
376879,
},
["Gelber Späherottuk"] = {
376880,
},
["Schattenstachelsalve"] = {
376881,
376891,
},
["Schatz entfernen"] = {
376883,
},
["Ping - Earth Warden's Vault"] = {
376886,
398084,
},
["Knisternder Umsturz"] = {
376892,
376894,
376896,
},
["Überlassene Ottukvorhut"] = {
376898,
},
["Knisternde Wolke"] = {
376899,
},
["Brauner Kriegsottuk"] = {
376910,
},
["Otterweltlicher Trägerottuk"] = {
376912,
},
["Gelber Kriegsottuk"] = {
376913,
},
["[DND] Fire Beam"] = {
376917,
},
["Magischer Schneeball"] = {
376918,
376932,
376944,
393620,
393982,
},
["Elementarschloss"] = {
376923,
},
["Truhe aufschließen"] = {
376925,
},
["Schnelligkeit des Zeitwanderers"] = {
376926,
385482,
},
["Opfergaben platzieren"] = {
376927,
},
["[DNT]Periodic Trigger for Basilton"] = {
376928,
},
["[DNT]Send Event for Basilton Squeaking"] = {
376929,
},
["Auf den Traum eingestimmt"] = {
376930,
},
["Magischen Gegenstand finden"] = {
376936,
},
["Schneid des Zeitwanderers"] = {
376939,
},
["Fackel tragen"] = {
376940,
408464,
439821,
1263972,
},
["Fackel erschaffen"] = {
376941,
376945,
},
["Ping Toddy - Security System Delay"] = {
376946,
},
["Wasserelementarflasche werfen"] = {
376948,
},
["Karte aktivieren: Hohes Blätterdach"] = {
376949,
},
["Deliver Report [DNT]"] = {
376950,
},
["Weapon Spawner"] = {
376951,
},
["Ping Toddy Console 5 Complete"] = {
376952,
},
["Anschwellende Fluten"] = {
376954,
376959,
376991,
376994,
1312843,
},
["Karte erstellen: Hohes Blätterdach"] = {
376957,
},
["Hinterhältiger Schneeball"] = {
376958,
377028,
},
["Conversation Aura: Talk/Roar/Cower/Laugh [DNT]"] = {
376960,
},
["Lapisagos's Essence - Cosmetic on Spawn - ML"] = {
376964,
},
["Fäulnisstoß"] = {
376966,
376967,
376968,
383163,
383164,
383165,
},
["Cosmetic - Spell Hands [DNT]"] = {
376969,
},
["Lapisagos's Essence - Cosmetic on Death - ML"] = {
376970,
},
["[DNT] Root Burst"] = {
376976,
},
["Nozdormu spricht"] = {
376983,
376984,
},
["Validate Legacy Achievement (DND)"] = {
376987,
},
["Poa Stops Listening (DND)"] = {
376988,
},
["Verify Molten Core Story (DND)"] = {
376989,
},
["Segelinfusion"] = {
376990,
377758,
},
["Environmental Hazard: Lightning Storm [DNT]"] = {
376992,
},
["Magisches Marschieren"] = {
376993,
},
["Erfahrenes Kriegsross"] = {
376996,
},
["Wildes Picken"] = {
376997,
},
["Channel: Bronze Beam to Target [DNT]"] = {
376998,
},
["Test Script Aura (DNT)"] = {
377000,
},
["[DNT] Condition check trigger convo - roots pulled"] = {
377007,
},
["Siegel des Templers"] = {
377016,
1263252,
},
["[DNT] Tracking Cleanup"] = {
377019,
392562,
},
["Summon Toddy (Samples)"] = {
377020,
},
["Ping Toddy Entry (Samples)"] = {
377021,
},
["Gehärtetes Gold"] = {
377022,
},
["Lightning Strike [DNT]"] = {
377027,
},
["Zaubereffekt"] = {
377031,
},
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 02 Visual"] = {
377032,
},
["Tödliches Aufspießen"] = {
377033,
377040,
},
["Überwältigende Böe"] = {
377034,
},
["10.0 Dungeon - Azure Vaults - Boss 2 - Draconic Illusion Rune 03 Visual"] = {
377037,
},
["Lightning Strike P0 [DNT]"] = {
377038,
},
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 04 Boss Visual"] = {
377039,
},
["Summon Battleground Buff (DNT)"] = {
377041,
},
["Begründung"] = {
377043,
},
["Gnollus verschwindibus"] = {
377044,
377051,
},
["Channel: Storm Directed [DNT]"] = {
377045,
},
["Edelsteinwurf"] = {
377046,
377050,
},
["[DNT]Lasher Emerge and Submerge Cosmetic"] = {
377049,
},
["[DNT]Lasher Submerge/Emerge/Attack/Submerge Cosmetic"] = {
377052,
},
["Resonierende Vernichtung"] = {
377057,
377166,
377645,
377865,
380151,
380152,
380153,
381775,
386277,
388337,
397420,
},
["Gravitonabschuss"] = {
377058,
377151,
},
["Kraftgabe"] = {
377060,
377061,
377062,
},
["Primalist Attack (DNT)"] = {
377064,
},
["Eidolische Eingebung"] = {
377068,
},
["Inhaltsskalierung freischalten"] = {
377069,
397017,
434024,
434025,
1234839,
1234840,
},
["Ping Toddy Starts Samples Event"] = {
377070,
},
["Drache des blutroten Gladiators"] = {
377071,
},
["Eiskalter Scharfrichter"] = {
377073,
377074,
},
["Kaltblütige Wut"] = {
377083,
},
["Rausch der Vitalität"] = {
377086,
377088,
},
["Holding a Shoe [DNT]"] = {
377089,
},
["Schnelligkeit des Horizontschreiters"] = {
377090,
377143,
393762,
393983,
},
["Im Windtunnel"] = {
377091,
},
["Belebende Eiskälte"] = {
377092,
},
["Im Wirbelsturm"] = {
377094,
},
["[DNT] Hold Ballista Arrow"] = {
377095,
},
["Essenzschlag"] = {
377096,
},
["Anti-Summon Yoink [DNT]"] = {
377097,
},
["Euphorisierende Explosion"] = {
377100,
377102,
},
["Fischzug"] = {
377104,
},
["Osoria beschwören"] = {
377107,
377108,
},
["Ping Osoria"] = {
377109,
},
["Cower From Lightning [DNT]"] = {
377110,
},
["Fire Goal Throw Visuals"] = {
377113,
},
["Elementare Unterwerfung"] = {
377118,
377157,
377158,
377160,
},
["Wind Goal Throw Visuals"] = {
377119,
},
["Fisch erhält Mana"] = {
377122,
},
["Drachenritt"] = {
377123,
377168,
377178,
421948,
},
["[DND] Cancel Stasis"] = {
377132,
},
["Damage Taken Reduced by 97% [DNT]"] = {
377133,
},
["Hall of Samples Attacker Ping"] = {
377136,
},
["Osoria bewegen"] = {
377139,
},
["Supererhitztes Sprühen"] = {
377140,
},
["Bronzekristall auslaugen"] = {
377141,
},
["[DNT] Bronze Precast Visual"] = {
377144,
424716,
},
["Vorstoß des Horizontschreiters"] = {
377145,
377146,
},
["Start Event - Quest 66258 [DNT]"] = {
377147,
},
["Ping Naleidea Entry (Samples)"] = {
377148,
},
["Summon Naleidea (Samples)"] = {
377149,
},
["Rückkopplung!"] = {
377150,
},
["Titanische Überlegung"] = {
377152,
377726,
},
["Klauenkonter"] = {
377154,
377230,
},
["Titanisches Urteil"] = {
377155,
},
["[DNT] Toss Book"] = {
377156,
1271053,
1271054,
1271070,
1271071,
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
377342,
377352,
377425,
},
["Blaster Visual (DNT)"] = {
377162,
},
["[DNT/Unused] Ceremony: Name Override (Flowery)"] = {
377181,
},
["Ball spielen!"] = {
377182,
},
["Osoriawurf"] = {
377189,
},
["Andauernde Stärke"] = {
377190,
377192,
377195,
},
["[DNT] Toss Cupcake"] = {
377191,
},
["Toddy weiß, was an der zentralen Stasiskonsole zu tun ist"] = {
377196,
},
["Ping Toddy Delayed Conversation"] = {
377197,
},
["[DNT] Toss Staff"] = {
377198,
},
["Drakonid Tank Eyepatch [DNT]"] = {
377199,
},
["Der Drachenbrennofen"] = {
377201,
377204,
379004,
},
["[DNT] Thal - Ch 4 - Q04 - OnAccept Event"] = {
377203,
},
["Heimsuchender Fluch"] = {
377205,
377209,
},
["Bubble Stasis Failure [DNT]"] = {
377211,
},
["Schneeschuhsprint"] = {
377217,
377218,
377236,
377246,
},
["[DNT] Summon Book"] = {
377221,
},
["Gefrorenes Reich"] = {
377226,
377253,
},
["Hornswog Eating Sunglasses [DNT]"] = {
377227,
},
["Wiederhergestellte Ruhe"] = {
377229,
},
["Hornswog Wearing Sunglasses [DNT]"] = {
377231,
},
["Nervenkitzel der Lüfte"] = {
377234,
383366,
1227961,
},
["Hilfe des Frostwelpen"] = {
377243,
377245,
377250,
},
["[DND] Air Beam"] = {
377247,
},
["Zeit verlangsamt"] = {
377267,
},
["Knocked Off Cliff - 1 [DNT]"] = {
377271,
},
["Throw Offering at Ground (DNT)"] = {
377273,
},
["Captain Drine Event [DNT]"] = {
377276,
},
["Prototyprahmen für ein majestätisches Geschirr"] = {
377280,
},
["Prototyprahmen für ein Geschirr des Forschers"] = {
377281,
},
["Ohn'ahra Captured Visual Effects [DNT]"] = {
377282,
},
["Runestone Binding Ohn'ahra [DNT]"] = {
377283,
},
["Dispelling Runestone VFX [DNT]"] = {
377284,
},
["Yanikks Stärke"] = {
377295,
},
["Yanikks Geschicklichkeit"] = {
377305,
},
["Forget Tale of Yanikk (DND)"] = {
377308,
},
["Gravitonexplosion"] = {
377309,
377310,
},
["Init Yanikk's Stat (DND)"] = {
377311,
},
["Skill Check Stat One (DND)"] = {
377312,
},
["Clear Skill Check Flag (DND)"] = {
377313,
},
["Skill Check Stat Two (DND)"] = {
377314,
},
["Skill Check Stat Three (DND)"] = {
377315,
},
["Steingriff"] = {
377320,
},
["Notizen des Rüstungsschmieds der Nokhud"] = {
377327,
},
["Knocked Off Cliff - 2 [DNT]"] = {
377330,
},
["Create Chieftain Offering (DNT)"] = {
377332,
},
["Sassa tragen"] = {
377333,
377350,
},
["Spannung des Harpunenseils"] = {
377334,
1263582,
},
["Knocked Off Cliff - 3 [DNT]"] = {
377336,
},
["[DND] Earth Beam"] = {
377337,
},
["Khadgar Warning (DNT)"] = {
377339,
378071,
},
["Sturmböenexplosion"] = {
377340,
377343,
377354,
},
["Gezeitendivergenz"] = {
377341,
377348,
377370,
},
["Ping Hyena (DNT)"] = {
377345,
},
["Drachenexplosion"] = {
377346,
},
["Götze von C'Thun"] = {
377349,
377355,
377357,
377358,
},
["Durchdringendes Unterkühlen"] = {
377351,
377359,
},
["Pulsierende Sturmböe"] = {
377353,
},
["Schneeklauenjunges"] = {
377361,
},
["Nach Hause schicken"] = {
377374,
1236659,
1237589,
1299512,
},
["Andauerndes Unterkühlen"] = {
377376,
},
["Dragonspawn: Sit Talk>Talk [DNT]"] = {
377377,
},
["Sit Talk>Laugh [DNT]"] = {
377379,
},
["Sit Question>Yes [DNT]"] = {
377382,
},
["Puppenspieler"] = {
377387,
},
["Opfergabe im Mund"] = {
377391,
},
["Käferbeißerschildkröte"] = {
377392,
},
["[DNT] Play RTC: Centaur Caravan 1"] = {
377393,
},
["Zeitfresser"] = {
377395,
377405,
},
["Sit Talk>No [DNT]"] = {
377396,
},
["Conversation Aura: Sitting Talk/Yes/No [DNT]"] = {
377397,
},
["Belebte Asche"] = {
377399,
},
["Diamantkrabbe"] = {
377401,
},
["Aquatische Barriere"] = {
377402,
},
["Bronzenes Zeitschloss freischalten"] = {
377404,
},
["Saphirkrabbe"] = {
377407,
},
["Ansturmszene der Primalisten"] = {
377408,
},
["Echtsilberkrabbe"] = {
377410,
},
["Commune with Ohn'ahra [DNT]"] = {
377412,
404925,
},
["Dichter Rauch"] = {
377413,
},
["Ascheexplosion"] = {
377415,
},
["[DNT] Play RTC: Centaur Caravan 2"] = {
377416,
},
["Gestreifter Schlangenbeisser"] = {
377417,
},
["[DNT]10_Thal_PLACEHOLDER_MainCh4LostInTime_JSS"] = {
377418,
},
["Knisternder Schock"] = {
377419,
395241,
},
["Sengende blaue Flamme"] = {
377420,
},
["Fürchterliches Knurren"] = {
377421,
},
["Quälende Schmerzen"] = {
377422,
377427,
},
["Rosenrothüpfer"] = {
377423,
},
["Tutaqan Conditional Transform [DNT]"] = {
377428,
},
["[DNT] Play RTC: Centaur Caravan 3"] = {
377429,
},
["credit [dnt]"] = {
377431,
382645,
382646,
382647,
382649,
386610,
396603,
445894,
445895,
445896,
},
["Qipi Conditional Transform [DNT]"] = {
377433,
},
["Ping Summons  - Romp Done and Parked (DNT)"] = {
377434,
},
["Steinpfeil"] = {
377435,
},
["Waffen des Klerikers"] = {
377436,
},
["Ping Summons  - Everyone in Position (DNT)"] = {
377437,
},
["Worte der Frommen"] = {
377438,
390933,
},
["Aufwerten"] = {
377439,
377647,
377649,
377651,
377652,
385392,
385394,
385395,
385396,
388386,
391005,
391013,
391015,
401423,
402993,
403239,
403240,
403241,
403279,
403325,
403753,
406250,
410840,
410842,
411637,
411641,
411642,
412882,
412894,
412988,
413396,
413397,
417931,
422028,
422034,
422060,
422064,
422065,
422106,
430161,
430163,
430165,
430166,
430167,
430169,
430566,
430735,
430736,
430741,
430810,
430858,
431792,
433679,
440567,
441874,
441875,
441876,
441878,
441880,
442451,
443227,
443228,
443229,
443230,
445891,
452016,
459244,
459245,
459255,
459272,
459278,
460277,
464036,
464123,
464228,
464230,
464234,
464236,
470063,
470065,
470066,
470067,
470107,
1221089,
1221090,
1221094,
1221104,
1224384,
1224599,
1224605,
1224640,
1225288,
1225290,
1233514,
1247097,
1247104,
1247116,
1247132,
1247133,
1257670,
1257671,
1257678,
1257679,
1269527,
1269528,
1269529,
1269530,
1269531,
1271356,
1271360,
1271365,
1271368,
1271370,
1280766,
1280767,
1280768,
1280770,
1282785,
1282786,
1297712,
1297713,
1297714,
1297715,
1297716,
1298569,
1306138,
1306139,
1306140,
1306141,
1309287,
1309289,
1309819,
1309821,
1309822,
1310580,
1310581,
1310585,
1310586,
1311021,
},
["Luft-Crescendo"] = {
377441,
377555,
377556,
377558,
377569,
377766,
377767,
},
["Fruchtbedeckt"] = {
377442,
},
["Drachenfrucht werfen"] = {
377443,
},
["Trigger Throw Dragonfruit [DNT]"] = {
377446,
},
["Flammendekoration"] = {
377449,
382056,
382058,
394369,
394393,
394405,
394409,
397331,
397335,
397346,
397347,
397348,
397349,
397350,
397351,
397352,
397353,
},
["Herbeigezauberte Frostkugel"] = {
377450,
377451,
381824,
396391,
},
["Flüsterndes Symbol der Inkarnation"] = {
377452,
},
["Rasselnder Rubin"] = {
377454,
382095,
382096,
382097,
},
["Eisbluttodesfessel"] = {
377455,
382131,
},
["Weg der kontrollierten Strömungen"] = {
377456,
381966,
381967,
397621,
},
["Alltotem des Meisters"] = {
377457,
},
["Elementarhaltung: Erde"] = {
377458,
},
["Elementarhaltung: Feuer"] = {
377459,
},
["Elementarhaltung: Luft"] = {
377461,
},
["Versprechen der Bruthüterin"] = {
377462,
382280,
394457,
},
["Manische Trauerfackel"] = {
377463,
382135,
382136,
382256,
382257,
394954,
395703,
396434,
},
["Verzweifelte Herbeirufung"] = {
377464,
377465,
382417,
382418,
395715,
},
["Augenkratzer"] = {
377478,
},
["Sturmverderbnis"] = {
377480,
377487,
377506,
381564,
400367,
400368,
},
["Kodethi/Dervishian Intro Conversation"] = {
377481,
},
["Schalenpeitsche"] = {
377484,
},
["Winde der Inseln freischalten"] = {
377485,
378099,
},
["Zeitklinge"] = {
377486,
},
["Eisige Bindungen"] = {
377488,
},
["[DNT] Decay Ancient Shield"] = {
377491,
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
["Frostfessel"] = {
377501,
},
["Enmrgl"] = {
377502,
},
["Kondensierter Frost"] = {
377503,
},
["Rasende Verwüstung"] = {
377505,
377507,
388409,
},
["Traumprojektion"] = {
377509,
377543,
377913,
378001,
381414,
},
["Schmelzschleim"] = {
377512,
},
["Tracking Quest für Jagdtrupp 001 zurücksetzen"] = {
377517,
},
["Speerwurf der Shikaar"] = {
377518,
},
["Brennende Verfolgung"] = {
377521,
377522,
1253368,
1253511,
},
["Dicke Felle"] = {
377525,
},
["Knisternde Sphäre"] = {
377532,
377535,
},
["Harpoon Victory Pull Visual"] = {
377533,
1263587,
},
["[DNT] Rallied to Victory"] = {
377534,
},
["Steuerung für Meisteraura"] = {
377536,
},
["Todesfäulnis"] = {
377537,
377540,
},
["Rote Magieinfusion"] = {
377544,
377546,
377551,
377552,
},
["Feuerkontrolle"] = {
377545,
},
["Sturmkontrolle"] = {
377548,
},
["Eiskontrolle"] = {
377549,
},
["Erdkontrolle"] = {
377550,
},
["Visage Combat Tracker [DNT]"] = {
377553,
},
["Zeitausbruch"] = {
377561,
377565,
393044,
393045,
394137,
},
["Schießbudengefährt"] = {
377564,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cheer [DNT]"] = {
377567,
},
["Tsunamistoß"] = {
377570,
},
["[DND] Water Beam"] = {
377575,
},
["Collect Chieftain Offering (DNT)"] = {
377576,
},
["Eitrige Echos"] = {
377580,
},
["Siegerkrone"] = {
377581,
377797,
401572,
},
["Auffüllende Wunden"] = {
377585,
},
["Ghulraserei"] = {
377587,
377588,
377589,
},
["Morbidität"] = {
377592,
},
["Ancient Hint Convo (DNT)"] = {
377601,
},
["Drachenreißen"] = {
377609,
},
["Hurrikanschwinge"] = {
377612,
377615,
377617,
381968,
1239364,
},
["Vorrat des Handwerkerkonsortiums"] = {
377621,
},
["[DNT] Ley Line Kill Credit"] = {
377622,
},
["Berserker: Unkontrollierte Aggression"] = {
377623,
},
["Blutsaugender Stoß"] = {
377629,
377633,
},
["Ping Toddy Ch2Q1 Accept"] = {
377630,
},
["[DNT] Decay Infection Kill Credit"] = {
377631,
},
["Ping Toddy Ch2Q1 Staff Received"] = {
377632,
},
["Wind Cast - generic, hands, 1.5 second cast [DNT]"] = {
377635,
},
["Lächerlich luxuriöser Glücksring"] = {
377638,
377639,
},
["Disintegration Halo TEST"] = {
377643,
},
["Spieltest"] = {
377644,
388389,
388914,
404579,
427286,
},
["Anstachelndes Gurgeln"] = {
377646,
},
["Unberechenbare Emanationen"] = {
377648,
},
["Kriegsfürstin Sargha energetisieren"] = {
377650,
},
["Battle Roar>Dodge [DNT]"] = {
377653,
},
["Sparring Aura: AttackUnarmed/Battle Roar [DNT]"] = {
377654,
},
["Herzzerreißen"] = {
377655,
377656,
},
["[DNT] Guidance Visuals"] = {
377657,
378844,
},
["Elektrifizierte Kiefer"] = {
377658,
388815,
393898,
395906,
395907,
},
["Geerdete Stöße"] = {
377661,
377669,
},
["Titan Door Beam 1"] = {
377664,
},
["Rekursive Zeitwege"] = {
377665,
},
["Holding Offering - Left Hand (DNT)"] = {
377666,
},
["[DNT] Gnoll Holding Meet/Channeling Emote"] = {
377667,
},
["[DNT] Nova Visual"] = {
377672,
439029,
},
["Time Mote Visual [DNT]"] = {
377673,
},
["Entenfalle platzieren"] = {
377679,
},
["Cosmetic - Stuck in a Trap"] = {
377681,
},
["Tafeln lesen"] = {
377687,
},
["Wiederverwertete Kriechermine"] = {
377689,
377690,
377701,
},
["Vollgas ohne Bremsen"] = {
377696,
},
["Sesam, öffne dich"] = {
377698,
},
["Wind Cast - generic, hands, 8 sec cast [DNT]"] = {
377706,
},
["Wirbelnder Ansturm freischalten"] = {
377709,
},
["Channel: Earth Pool + Throw Orbs - Missile [DNT]"] = {
377716,
},
["Channel: Earth Pool + Throw Orbs [DNT]"] = {
377717,
},
["Antike Ausdauer"] = {
377723,
},
["Systemverwundbarkeit"] = {
377724,
},
["[DNT] Tuskarr Hold Ladle"] = {
377725,
},
["DEPRECATE - Boy Are My Wings Tired [DNT]"] = {
377730,
},
["Zungenschnalzen"] = {
377731,
},
["Spawn Hidden Creature - Event 001"] = {
377733,
},
["[DNT] Funeral Boat Base Visual"] = {
377734,
},
["[DNT] Funeral Boat Visuals"] = {
377735,
},
["[DNT] Funeral Boat QUEST Visual"] = {
377736,
},
["Recently Judged (DNT)"] = {
377740,
},
["Schlicklinge, erhebt Euch!"] = {
377747,
378121,
},
["Centaur Hunt Hidden Creature Area Trigger 001"] = {
377748,
},
["Manipulierter Schlickling"] = {
377750,
},
["Convergent Prism - Beam Visual (Yellow) (DNT)"] = {
377751,
},
["Falle herstellen"] = {
377752,
},
["Schuppenkommandant Sandovren, Abgang"] = {
377753,
},
["Convergent Prism - Beam Visual (Orange) (DNT)"] = {
377754,
},
["Convergent Prism - Beam Visual (Purple) (DNT)"] = {
377756,
},
["Flackernde Eruption"] = {
377759,
},
["Stasisblaseneinfrierfalle"] = {
377764,
},
["Aufgeladener Windstoß"] = {
377765,
},
["Schuppenkommandantin Viridia, Abgang"] = {
377768,
},
["Blitzwoge"] = {
377772,
389274,
396717,
427260,
1247054,
},
["[DEPRECATED] Kill Credit: Key [DNT]"] = {
377773,
},
["Berserker: Beharrlichkeit"] = {
377779,
},
["Skelettbrüche"] = {
377780,
},
["Zeitkompression"] = {
377781,
},
["Verwirrendes Problem"] = {
377782,
},
["Wilde Strauchfrucht verfüttern"] = {
377783,
377869,
377899,
},
["Remove Aura [DNT]"] = {
377785,
377788,
},
["Spielercharakterstärkung bannen"] = {
377790,
},
["Spielercharakterstärkung"] = {
377794,
},
["Bezauberung anpingen"] = {
377795,
397271,
},
["Natürliche Erholung"] = {
377796,
},
["Kürzlich gefüttert"] = {
377800,
1282987,
},
["Knockdown + Event (DNT)"] = {
377803,
},
["Kalu'ak-Figur"] = {
377804,
377823,
378091,
378092,
},
["[DNT] AI Cast: 10Z1-WQ09"] = {
377815,
},
["Blasenstasis wiederaufgenommen"] = {
377817,
},
["Verweilendes Schlitzen"] = {
377819,
},
["Von der Erde verschlungen"] = {
377820,
377821,
},
["Crack Open Ice Hole [DND]"] = {
377833,
},
["Naleidea-Interaktions-Ping"] = {
377834,
},
["Segen des Großen Meeres"] = {
377836,
378997,
},
["Wurmlockimpuls"] = {
377841,
},
["Sand Trap Appearance [DNT]"] = {
377843,
},
["Dracthyr Reaction Aura [DNT]"] = {
377845,
},
["Channel: Sleep Zzz Breakable (With Aggro Change"] = {
377846,
},
["Dracthyr Reaction Ping [DNT]"] = {
377848,
},
["Gefangene Ente"] = {
377851,
},
["Instabile Zeit"] = {
377853,
389002,
},
["Kehlenspalter"] = {
377854,
},
["Timeport [DNT]"] = {
377856,
},
["Infektiöse Spucke"] = {
377857,
377859,
377864,
450417,
},
["Interact (Summon Zip Line Bunny)"] = {
377863,
},
["Defense Lattice Appearance [DNT]"] = {
377866,
},
["Gulchak beschwören"] = {
377870,
377871,
},
["Sequenzschlitzer"] = {
377876,
},
["Cosmetic - Ancient of War plus Whelps [DNT]"] = {
377878,
},
["Can Place Net [DNT]"] = {
377882,
},
["Netz vorbereiten..."] = {
377883,
},
["Net Timer Aura [DNT]"] = {
377884,
387086,
387097,
},
["Junk Lootable [DNT]"] = {
377890,
386903,
387085,
387101,
},
["Net Looted [DNT]"] = {
377891,
386902,
387092,
387102,
},
["Lava einfrieren"] = {
377892,
},
["Ice Hole Visual [DND]"] = {
377894,
391274,
},
["Recraft Test"] = {
377898,
},
["[DNT] Fire Wave"] = {
377901,
},
["Summon Tuskarr Ghost Vendor (DNT)"] = {
377902,
},
["Lähmende Kiefer"] = {
377908,
378768,
},
["Eindringlinge vertreiben"] = {
377912,
473383,
},
["Spawn Hidden Creature - Event 002"] = {
377914,
},
["Herz in der Flasche"] = {
377915,
377978,
377981,
377982,
377983,
377984,
377985,
377986,
377987,
377988,
377989,
381803,
381804,
381805,
381806,
381807,
381808,
381809,
381810,
381811,
381812,
381813,
},
["Gefrierkegel"] = {
377917,
},
["Centaur Hunt Hidden Creature Area Trigger 002"] = {
377918,
},
["Drachenreitschüler"] = {
377921,
},
["Jenseits der Unendlichkeit"] = {
377922,
},
["Lavaschollen"] = {
377923,
},
["Biberjunges tragen"] = {
377935,
},
["Dynamisches Strecken"] = {
377938,
396756,
},
["Erholsame Reisen"] = {
377939,
396758,
},
["Sehnsucht nach dem Himmel"] = {
377940,
396760,
456123,
},
["Searching Through Bag (DNT)"] = {
377942,
377944,
456665,
456668,
},
["Puzzle Boundaries [DNT]"] = {
377946,
},
["Große Heilströme"] = {
377947,
377950,
},
["Gulchaks Zeiger"] = {
377953,
},
["Play Aggro Audio [DNT]"] = {
377958,
},
["Gulchak Move to Location Ping"] = {
377959,
},
["Halbglasbrille"] = {
377960,
},
["Nervenkitzeljäger"] = {
377964,
456087,
},
["Blutwahn"] = {
377965,
},
["In der Höhe zu Haus"] = {
377967,
},
["In die Tiefe..."] = {
377971,
},
["Aman'thul Chest Shield [DNT]"] = {
377972,
},
["Biberjunges ablegen"] = {
377973,
},
["Anomalous Mote Glow [DNT]"] = {
377974,
},
["Biberjunges entfernen"] = {
377979,
},
["Eifer des Magierjägers"] = {
377980,
378065,
},
["Verletztes Junges ablegen"] = {
377992,
},
["Verfolgungsquest"] = {
377997,
435105,
473042,
1221476,
1281070,
},
["Tödliche Winde"] = {
378003,
378011,
378103,
},
["Großmut"] = {
378006,
378008,
378009,
},
["Urfeuer"] = {
378012,
397336,
421402,
424162,
},
["Rallied to Victory (DNT)"] = {
378013,
},
["Giftinjektion"] = {
378014,
393949,
},
["Klaffende Raserei"] = {
378020,
378024,
378029,
393981,
454472,
},
["Vollgepackter Köcher"] = {
378023,
},
["Arkaner Abkürzung"] = {
378025,
},
["Arkaner Trittstein"] = {
378026,
},
["Azure Archives Flight Button - East (DNT)"] = {
378031,
},
["Oliver on the Shoulder [DNT]"] = {
378042,
},
["Nozdormu Orb Hold [DNT]"] = {
378049,
},
["Newsh Test"] = {
378051,
},
["Wyrm Ping (DNT)"] = {
378059,
},
["Arkaner Haken"] = {
378061,
},
["Summon Detector (DNT)"] = {
378068,
378069,
},
["Family Reunion (DNT)"] = {
378070,
},
["Khadgar Rescue (DNT)"] = {
378072,
378073,
},
["Ursturm"] = {
378083,
386914,
417812,
},
["[DNT] Wind Elevator Visual"] = {
378086,
},
["Erhebende Winde"] = {
378087,
378088,
389035,
389044,
389045,
389046,
396013,
},
["Taschenschokolade"] = {
378093,
},
["Erdrückende Atmosphäre"] = {
378095,
378108,
385803,
385864,
386346,
},
["Kill Credit - Passion Q2/3 [DNT]"] = {
378096,
},
["Kill Credit - Passion Q3 [DNT]"] = {
378098,
},
["Newsh Test Two"] = {
378109,
},
["Frostiger Sprung"] = {
378112,
378113,
},
["Kisten tragender Tarasek"] = {
378114,
},
["[DNT] Mucklings Arise - 2 - Summon"] = {
378119,
},
["Falsches Gleiten"] = {
378147,
},
["Check Supplying the Consortium Already Complete [DNT]"] = {
378148,
},
["Granitpanzer"] = {
378149,
},
["Infernoumhang"] = {
378150,
378162,
},
["Gestohlener Raketensprung"] = {
378171,
383614,
383653,
383654,
383657,
383658,
},
["Getreide verstreuen"] = {
378194,
},
["Making a Gift Bonus Reward Q2 [DNT]"] = {
378195,
},
["Goldene Stunde"] = {
378196,
378213,
},
["Zum Schlachten markiert"] = {
378197,
378208,
378229,
378230,
378235,
},
["Immerwährender Winter"] = {
378198,
},
["Summon Toddy (Main Entry)"] = {
378200,
},
["Summon Naleidea (Main Entry)"] = {
378201,
},
["Geschmolzene Explosion"] = {
378202,
},
["Ping Toddy Entry (Main)"] = {
378203,
},
["Ping Naleidea Entry (Main)"] = {
378204,
},
["Scharfe Stacheln"] = {
378205,
},
["Goldrausch"] = {
378206,
1225876,
},
["Tötungshiebe"] = {
378207,
389448,
1250476,
},
["Ausbildungsexperte"] = {
378209,
},
["Jägerbeute"] = {
378210,
378215,
468219,
1220815,
},
["Goldtropfen"] = {
378214,
378220,
378234,
378982,
},
["Follower Dismiss Ping [DNT]"] = {
378216,
},
["Toxifiziert"] = {
378218,
378758,
433183,
},
["Ton"] = {
378219,
},
["Geschmolzene Verwundbarkeit"] = {
378221,
},
["Ch2Q1-Stab erhalten"] = {
378224,
},
["Hilfe des Ältestengeistes"] = {
378225,
378228,
},
["Catering Test (DNT)"] = {
378227,
},
["Dathea autoattack SpellVisualKit"] = {
378231,
},
["Basrans Hartnäckigkeit"] = {
378233,
378238,
398064,
},
["Summon Stephanie Turner [DNT]"] = {
378239,
},
["Tuskarr Fishing [DNT]"] = {
378240,
},
["Carry Sack [DNT]"] = {
378242,
399672,
},
["Kobrasinne"] = {
378244,
},
["Erneut versuchen"] = {
378247,
378248,
378251,
378395,
378396,
378398,
378452,
381458,
381487,
381488,
},
["Ping Naleidea Entry (Aspects)"] = {
378249,
},
["Summon Naleidea (Aspects)"] = {
378250,
},
["Has Orb [DNT]"] = {
378252,
},
["Protodrachen locken"] = {
378253,
378254,
378303,
378304,
378305,
},
["Boshafter Blick"] = {
378262,
421965,
421968,
421974,
},
["Fixieren entfernen"] = {
378263,
},
["Making a Gift Bonus Reward Q3 [DNT]"] = {
378264,
},
["Raszageth Dissolve Aura"] = {
378267,
},
["[DNT] Magma Ball Invis Aura"] = {
378276,
},
["[DNT] Fire Wave Visuals"] = {
378284,
},
["Join Demon Creator's Spawn Group [DNT]"] = {
378288,
},
["Hunting Party 002 Aura"] = {
378289,
},
["Hunting Party 003 Aura"] = {
378290,
},
["Hunting Party 004 Aura"] = {
378291,
},
["Hunting Party 005 Aura"] = {
378292,
},
["Hunting Party 006 Aura"] = {
378293,
},
["Hunting Party 007 Aura"] = {
378294,
},
["Hunting Party 008 Aura"] = {
378295,
},
["Hunting Party 009 Aura"] = {
378296,
},
["Hunting Party 010 Aura"] = {
378297,
},
["Hunting Party 011 Aura"] = {
378298,
},
["Hunting Party 012 Aura"] = {
378299,
},
["Kill Credit: Captured ANY Proto-dragon [DNT]"] = {
378300,
},
["Weichgeschmolzene Schokolade"] = {
378302,
},
["Klebriger Schlecker"] = {
378307,
378309,
381908,
},
["Kirin Tor Air Defense (DNT)"] = {
378308,
},
["[DNT] Summon Magma Rock"] = {
378313,
378389,
},
["Wilde Inspiration"] = {
378315,
},
["Foliantengebundene Fäulnis"] = {
378391,
378393,
},
["Salziger Schutz"] = {
378394,
},
["Elektrischer Schutz"] = {
378400,
378403,
},
["Winterflut"] = {
378406,
},
["Drachenreiterinitiative"] = {
378409,
388673,
389959,
396957,
},
["Uthers Rat"] = {
378425,
},
["Dritter Behüter"] = {
378431,
},
["Unbeschwerter Flug"] = {
378437,
},
["Geißelnde Flamme"] = {
378438,
},
["Titanentorstrahl 2"] = {
378439,
},
["Riesigen Oschi beschwören"] = {
378440,
388965,
},
["Wilde Instinkte"] = {
378442,
424567,
},
["Obsidianeifer"] = {
378444,
},
["Eject (DNT)"] = {
378447,
468719,
},
["Frakturierter Frost"] = {
378448,
},
["Facility Unlocked Credit"] = {
378450,
},
["Zerreißende Erde"] = {
378454,
455255,
455274,
},
["Inside Thomas's Vista [DNT]"] = {
378455,
},
["Gabe des Weltenbrechers"] = {
378461,
378462,
},
["Neutralisierende Hülle"] = {
378464,
383610,
383618,
1241352,
},
["[DNT] Eruption - Targetting"] = {
378598,
},
["Schwerer Schneesturm"] = {
378731,
378746,
378754,
},
["Drakonisches Ritual"] = {
378734,
},
["Hinrichtungsbefehl"] = {
378740,
},
["Lavahai"] = {
378741,
391133,
},
["Summon Illusion Draconic Ritual [DNT]"] = {
378742,
378763,
},
["Zugreifen"] = {
378744,
},
["Kobrastich"] = {
378750,
392296,
},
["Ping Toddy - Hall of Aspects Quest Complete"] = {
378752,
},
["Ferren Marcus' Eifer"] = {
378762,
},
["Tödliche Genauigkeit"] = {
378765,
},
["Konzentriertes Zielen"] = {
378767,
391685,
},
["Schnelles Laden"] = {
378771,
378772,
385646,
1272136,
},
["Großes Reinigen"] = {
378773,
},
["Überflutung"] = {
378776,
378777,
388882,
},
["Protodrachen bändigen"] = {
378778,
395340,
},
["Fieberhaftes Schlitzen"] = {
378780,
378781,
},
["Zerschmetternde Steinklauen"] = {
378787,
},
["Catch - Wait"] = {
378802,
},
["Catch - Hold"] = {
378806,
},
["Schattenläufer"] = {
378807,
},
["Glutspurt"] = {
378811,
},
["Elementarverkleidung"] = {
378814,
378887,
},
["Catch - Search"] = {
378817,
},
["Magmafeuersbrunst"] = {
378818,
},
["Catch - Throwing"] = {
378822,
},
["Catch - Impact"] = {
378823,
},
["Explosives Gemisch"] = {
378824,
378827,
378831,
},
["Elementarblick"] = {
378830,
},
["Magie abtrennen"] = {
378832,
},
["Schwärender Blitz"] = {
378835,
392738,
392744,
},
["Gesprungener Schutt"] = {
378836,
378858,
378861,
378984,
387941,
387945,
387956,
387962,
388027,
388028,
388036,
388041,
388043,
392856,
392858,
392859,
392860,
392863,
392864,
392866,
392869,
392876,
397620,
397701,
},
["Smaragdpräsenz"] = {
378837,
},
["Segen des Infernos"] = {
378841,
410261,
410263,
410265,
},
["[DNT] Interact Corpse - Effects"] = {
378842,
},
["Konzentrierte Feindseligkeit"] = {
378845,
},
["Kältedurst"] = {
378848,
378849,
},
["Arkansalve"] = {
378850,
378851,
384452,
1216250,
1216253,
1242974,
1272965,
1293512,
1293513,
},
["Kriegshort verlassen"] = {
378852,
},
["Vereisen"] = {
378886,
},
["Frosteinbruch"] = {
378901,
378906,
},
["Scharfschütze"] = {
378907,
},
["Leichte Munition"] = {
378913,
},
["Arktische Durchdringung"] = {
378922,
},
["Zephyrwächter beschwören"] = {
378926,
},
["Schneller Wurf"] = {
378940,
},
["Geschärfte Waffen"] = {
378948,
},
["Taktischer Vorteil"] = {
378951,
1261051,
1261185,
},
["Speerfokus"] = {
378953,
},
["Verfehlt!"] = {
378954,
391407,
1263851,
},
["Tödlicher Gefährte"] = {
378955,
},
["Generic - Quest Credit on Heal Proc 03 - Remove Aura"] = {
378960,
},
["Energiegeladener Verbündeter"] = {
378961,
},
["Tödliches Duo"] = {
378962,
397568,
},
["Ohn'ahras Windstöße"] = {
378967,
388367,
},
["NPC Self Cast Channel:Setting the Defence Quest [DNS]"] = {
378969,
},
["Taumeln in der Luft"] = {
378970,
},
["Generic - Quest Credit on Heal Proc 00 - Aura Applicator"] = {
378972,
},
["Bastion des Lichts"] = {
378974,
},
["Dracthyr Starting Experience - Stormwind Gate Scene [DNT]"] = {
378975,
},
["Hauptkonsolenbarriere"] = {
378976,
},
["Hurrikanwinde"] = {
378977,
378978,
},
["Splash [DNT]"] = {
378980,
418089,
},
["Final Conversation Credit"] = {
378981,
},
["Final Conversation Credit Delay"] = {
378985,
},
["Lycaras Lehren"] = {
378988,
378989,
378990,
378991,
378992,
},
["Wut der Matriarchin"] = {
378993,
},
["Tödlicher Ansturm"] = {
378995,
1243536,
1243541,
1243546,
1243614,
},
["Totschläger"] = {
379005,
394119,
},
["Kraft der Überzeugung"] = {
379008,
},
["Arkane Blase um Konsole"] = {
379016,
},
["Create Spicy Centaur Recipe (DNT)"] = {
379030,
},
["Drachenbrut zaubert an Konsole"] = {
379031,
},
["Boshaftes Heulen"] = {
379033,
404898,
},
["Visage Form Override Aura [DNT]"] = {
379037,
},
["Arkaner Manipulator kanalisiert auf Konsole"] = {
379038,
},
["Vertrauen in das Licht"] = {
379041,
379043,
},
["Schröpfendes Schlitzen"] = {
379044,
},
["Fragmentierende Kälte"] = {
379049,
},
["Eiskalte Barriere"] = {
379052,
379080,
381590,
381591,
},
["Gereiftes drakonisches Gebräu"] = {
379076,
},
["Erholsamer Schutz"] = {
379134,
381246,
391915,
391916,
},
["Siegelermächtigung"] = {
379256,
},
["[DNT] Create Tuesday Item - Tea Leaves"] = {
379377,
},
["Beschleunigte Anrufung"] = {
379391,
},
["[DNT] Create Thursday Item"] = {
379392,
},
["[DNT] Create Sunday Item + Summon"] = {
379393,
},
["Verschossene Dornen"] = {
379395,
379403,
379405,
379407,
},
["Gedeihende Dornen"] = {
379396,
379422,
},
["Launische Anomalie der Ruinen von Karnthar"] = {
379398,
},
["Watcher Log Interact Credit"] = {
379400,
},
["Lava werfen"] = {
379404,
379406,
379408,
379410,
381329,
394969,
394970,
394971,
394972,
394973,
},
["Verfallender Nebel"] = {
379409,
379425,
},
["Instabilen Infusor beschwören"] = {
379412,
396000,
},
["Zorn des ermächtigten Großstabs"] = {
379413,
379419,
380483,
390711,
},
["Gossip conversation [DNT]"] = {
381390,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) + Speed Aura [DNT]"] = {
379415,
},
["Großstab ermächtigen"] = {
379417,
392194,
},
["Summon Toddy"] = {
379421,
},
["Erweckte Präsenz"] = {
379423,
},
["Anomalie der Ruinen von Karnthar"] = {
379424,
},
["Orkansturm"] = {
379493,
380161,
380163,
},
["Schützender Luftstrom"] = {
379494,
381675,
385538,
},
["Knochenspeer von Uktulut"] = {
379720,
},
["Summon Illusion Ritual [DNT]"] = {
379757,
},
["Cancel Tuskarr Spear Aura [DNT]"] = {
379787,
},
["Gnoll Daggers in Tuskarr Visual (DNT)"] = {
379890,
},
["[DNT] Fish Interact - Ping 1"] = {
379984,
},
["Starkes Gift"] = {
379985,
380148,
395630,
1311516,
1311521,
1311524,
},
["[DNT] Channel Floating Scroll"] = {
379988,
},
["Hall of Aspects Attacker Ping 2"] = {
379989,
},
["Hall of Aspects Attacker Ping 3"] = {
379990,
},
["Hall of Aspects Attacker Ping 4"] = {
379991,
},
["Hall of Aspects Attacker Ping 5"] = {
379992,
},
["Hall of Aspects Ping Construct"] = {
379997,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Dead)"] = {
379998,
},
["Rausch des Tempos"] = {
379999,
},
["Rausch des kritischen Trefferwerts"] = {
380014,
},
["Rausch der Meisterschaft"] = {
380015,
},
["Verbleibende Windstöße"] = {
380016,
385346,
},
["Rausch der Vielseitigkeit"] = {
380017,
},
["Entzogenes Tempo"] = {
380038,
},
["Entzogener kritischer Trefferwert"] = {
380061,
},
["Entzogene Meisterschaft"] = {
380083,
},
["Entzogene Vielseitigkeit"] = {
380115,
},
["Toddy in der Halle der Aspekte"] = {
380149,
},
["Blue Dragon Battle (DNT)"] = {
380150,
},
["Kill Credit: Dummy Destroyed [DNT]"] = {
380155,
},
["Schlachtzugsverfall abbrechen"] = {
380156,
},
["Training Dummy Aura A [DNT]"] = {
380157,
},
["Training Dummy Aura B [DNT]"] = {
380158,
},
["Area Trigger: Staff [DNT]"] = {
380159,
},
["Training Dummy Aura D [DNT]"] = {
380160,
},
["Summon Massive Lunker (cap)"] = {
380168,
},
["Summon Lunker (Lava)"] = {
380169,
},
["Ermächtigter Großstab der Bruthüterin"] = {
380174,
380176,
380682,
381349,
},
["Schulterschmiedestein des Gewölbes"] = {
380183,
},
["Brustschmiedestein des Gewölbes"] = {
380184,
},
["Handschmiedestein des Gewölbes"] = {
380185,
},
["Beinschmiedestein des Gewölbes"] = {
380186,
},
["Helmschmiedestein des Gewölbes"] = {
380187,
},
["Entschlossenheit des Kreuzfahrers"] = {
380188,
383843,
},
["Schlemmender Wyrm"] = {
380482,
},
["Packende Kälte"] = {
380717,
381006,
381064,
391634,
},
["Channel: Cook Gorloc Eggs (Goblin Male) [DNT]"] = {
380751,
},
["FX Test Breath Channel [DNT]"] = {
380774,
},
["[DNT] Ping Baby"] = {
381236,
},
["Klaps"] = {
381237,
},
["MAD WITH TREASURE!!!"] = {
381239,
},
["Cosmetic - Lunar Aura"] = {
381242,
},
["Hagelschauer"] = {
381244,
386118,
386120,
386131,
386134,
1247742,
},
["[DNT] MAD WITH TREASURE!!! - Periodic"] = {
381245,
},
["[DNT] Necromancer Cosmetic Aura"] = {
381247,
},
["Elektrische Schuppen"] = {
381249,
381250,
389202,
470712,
470715,
1251538,
1251541,
},
["Elektrisches Peitschen"] = {
381251,
391585,
},
["[DND] Call for Boss"] = {
381252,
},
["Erweckte Erde"] = {
381253,
381315,
381486,
382537,
382595,
382776,
382812,
382823,
387347,
395686,
397764,
397779,
},
["Verriegelungsaura von 'Elektrisches Peitschen'"] = {
381254,
},
["Schriftrolle des Verkaufs"] = {
381258,
384486,
384487,
385197,
},
["I'm a Template Character"] = {
381259,
},
["Ansturmzielort 001"] = {
381261,
},
["Schild des Handwerkers"] = {
381262,
381547,
},
["Ansturmzielort 000"] = {
381263,
},
["Luftgetränkte Phiole der schnellen Hände"] = {
381264,
381270,
393665,
393689,
393692,
395802,
},
["Ansturmzielort 002"] = {
381265,
},
["Ansturmzielort 003"] = {
381267,
},
["Ansturmzielort 004"] = {
381268,
},
["Ansturmzielort 005"] = {
381269,
},
["Cancel Charge Auras"] = {
381271,
},
["Geschwungene Klaue von Todesriss"] = {
381274,
},
["RP Chat Bubble on Merithra"] = {
381279,
},
["Kid Alert (DNT)"] = {
381283,
},
["Summon Kid"] = {
381287,
},
["Pillar of Light"] = {
381291,
},
["Crab Shackle Chain Beam [DNT]"] = {
381295,
},
["Channel: Hold Lantern (Explorers, Uldaman) (Kul Tiran Female Only) [DNT]"] = {
381296,
},
["Oshigol Slap Aura"] = {
381297,
},
["[DNT] Carrying"] = {
381299,
},
["Wildbalgtrommeln"] = {
381301,
},
["Ungezügelte Energie"] = {
381302,
381306,
384406,
397367,
1293612,
1293616,
},
["Rückstoß durch Riesenschlag"] = {
381303,
},
["Wasser der Fälle"] = {
381304,
381312,
},
["[DND] JZB Test Spell Channel"] = {
381309,
},
["[DNT] Channel: Read Floating Book (Dragon)"] = {
381314,
},
["[DND] JZB Test Spell Application Tracker"] = {
381316,
},
["Gnollzelt aufbauen"] = {
381318,
398159,
398162,
398308,
},
["Energie nutzen"] = {
381319,
},
["Suchstrahl FUNKTIONIERENDE KANALISIERUNG"] = {
381324,
},
["Weapons in Mammoth Visual (DNT)"] = {
381325,
},
["[DNT] Teleport to Seat of the Aspects"] = {
381326,
},
["Einsatz von 'Zuschlagen' erzwingen"] = {
381327,
},
["[DND] Locked Out"] = {
381330,
},
["Remove lantern aura [DNT]"] = {
381336,
},
["[DNT] Channel Arcane"] = {
381337,
},
["Channel: A.F Kay Eat Cupcake [DNT]"] = {
381338,
},
["Schwelgende Schimmerflügel fangen"] = {
381339,
},
["Schimmerflügelnetz"] = {
381340,
},
["Zaubernder kanalisiert auf Konsole"] = {
381341,
},
["Lathosschockstrahl"] = {
381342,
},
["Hinter der Maske"] = {
381343,
},
["Summon Ice Fishing Pool [DND]"] = {
381348,
},
["[DNT] Pushing Wind - Audio RTPC Aura"] = {
381350,
},
["[DNT] Pushing Wind - Cancel Audio Aura"] = {
381351,
},
["Dracthyr Starting Experience - Orgrimmar Gate Scene [DNT]"] = {
381355,
},
["Grobes Steinsalz"] = {
381363,
},
["Diverse exotische Gewürze"] = {
381364,
},
["Zweimal gebackene Kartoffel"] = {
381365,
},
["Käse und Quaker"] = {
381367,
},
["Makrelenimbiss"] = {
381368,
},
["Potenziell Protein"] = {
381369,
},
["Süßsaure Muschelsuppe"] = {
381370,
},
["Frühstück für drakonische Champions"] = {
381371,
},
["Beilagensalat"] = {
381373,
},
["Cancel Aura (DNT)"] = {
381374,
456482,
456672,
456888,
456949,
463809,
1239737,
},
["Unfassbar scharfes Kochmesser"] = {
381375,
},
["Schnee im Hörnchen"] = {
381376,
382729,
},
["Walrossmuffin"] = {
381377,
382761,
},
["Festtagskuchen"] = {
381378,
382880,
},
["Verfallene Sinne"] = {
381379,
381387,
381694,
454471,
},
["Schmackhafter Schlüpflingschmaus"] = {
381380,
382909,
},
["Pikantes Wasser"] = {
381381,
},
["Köstlicher Drachenspeichel"] = {
381382,
},
["Magentee"] = {
381383,
},
["Verkohlte Flunkersteaks"] = {
381385,
},
["Basiliskenrührei"] = {
381386,
},
["Dreifachgewürzter Mammutkebap"] = {
381388,
},
["Gerne gesund"] = {
381389,
},
["Rechtzeitiges Ableben"] = {
381391,
},
["Fangfilet"] = {
381392,
},
["Flügelrossfischteller"] = {
381393,
},
["Salzgebackenes Fischküchlein"] = {
381395,
},
["Freche Fischstäbchen"] = {
381396,
},
["Aromatische Meeresfrüchteplatte"] = {
381397,
},
["Brutzelndes Meeresfrüchteensemble"] = {
381398,
},
["Rache, kalt serviert"] = {
381399,
},
["Tausendgrät-Zungenschlitzer"] = {
381400,
},
["Großes himmelblaues Meer"] = {
381402,
},
["Brüffelchschmorbraten"] = {
381403,
},
["Flussuferpicknick"] = {
381404,
},
["Bratentenschmaus"] = {
381407,
},
["Eisige Dornen"] = {
381408,
},
["Training Dummy Aura C [DNT]"] = {
381409,
},
["Scannen"] = {
381410,
411566,
438513,
1243306,
},
["Gesalzenes Hackfleisch"] = {
381411,
},
["Schicksalhafter Glückskeks"] = {
381412,
},
["Yusas herzhafter Eintopf"] = {
381413,
382423,
},
["Grals Andacht"] = {
381415,
},
["Grals Verehrung"] = {
381417,
},
["Grals Hingabe"] = {
381418,
},
["Vorrat an drakonischen Delikatessen"] = {
381420,
383141,
},
["Scanner Beam SPELL TRIGGER"] = {
381421,
},
["Generic Target Visual [DNT]"] = {
381422,
444832,
458405,
1262684,
},
["Breath Fire [DNT]"] = {
381425,
},
["Ipko Target Visual [DNT]"] = {
381426,
},
["Pillar of Flame Effect [DNT]"] = {
381428,
},
["Aufteilen"] = {
381430,
},
["Start Quest (DNT)"] = {
381433,
381443,
},
["Debug - Print Caster and Target [DND]"] = {
381434,
},
["Chieftain holding Ipko [DNT]"] = {
381435,
},
["Brühender Stoß"] = {
381438,
},
["[DNT] Teleport to Tyrhold"] = {
381445,
},
["Fishing (Chen Stormstout Pole + Ducky Bobber) [DNT]"] = {
381448,
},
["Aura: Zen Flight [DNT]"] = {
381449,
381456,
},
["Dragonspawn Cast While Moving, Blue [DNT]"] = {
381450,
},
["Grundlagen des Segelns"] = {
381451,
},
["[DNT] Monday Item - Send Event"] = {
381452,
},
["[DNT]Whelpling Despawn"] = {
381453,
},
["10.0 Explorers - Ch1Q3 - No Quest to Give - Ping Naleidea to Leave"] = {
381457,
},
["Create Yusa's Hearty Stew Recipe (DNT)"] = {
381459,
},
["Hextrick"] = {
381463,
381466,
},
["Dragonspawn Pink Sunlasses  [DNT]"] = {
381465,
},
["Personal Spotlight [DNT]"] = {
381467,
},
["Fohlen packen"] = {
381468,
},
["[DNT] Create Monday Item"] = {
381469,
},
["Hextricktotem"] = {
381470,
},
["Explodierendes Speerfragment"] = {
381471,
381475,
381484,
381586,
},
["[DNT] Ultimate Cover"] = {
381477,
},
["Dracthyr Reaction to Flight Ping [DNT]"] = {
381478,
},
["Dracthyr Reaction to Fire Breathing Ping [DNT]"] = {
381479,
},
["[DNT] Create Thursday Item - Summon Fish - 2"] = {
381480,
},
["[DNT] Create Thursday Item w/ Summon Spell"] = {
381481,
},
["Herabstufen"] = {
381490,
381491,
381492,
381493,
388387,
443223,
443224,
443225,
443226,
445892,
},
["Weckendes Gebrüll"] = {
381497,
381507,
381511,
},
["[DNT] Get Scale"] = {
381498,
},
["Playtest Teleport to Waking Shores"] = {
381499,
381510,
383007,
},
["Sämtliches Drachenreiten verlernen"] = {
381500,
},
["Playtest Teleport to Ohn'ahran Plains"] = {
381505,
},
["Drachenreiten lernen"] = {
381506,
381569,
381571,
},
["Playtest Teleport to Azure Span"] = {
381508,
},
["Playtest Teleport to Thaldraszus"] = {
381509,
},
["Unterbrechender Wolkenbruch"] = {
381516,
},
["Winde der Veränderung"] = {
381517,
381518,
383059,
},
["Lodernder Feueratem"] = {
381525,
381526,
381969,
1312684,
},
["[DNT] Summon Spellwrought Snowman"] = {
381527,
381544,
},
["Telix das Sturmhorn"] = {
381529,
},
["Kill Credit - Thomas Softheart [DNT]"] = {
381532,
},
["Schwere Einschläge"] = {
381535,
381548,
},
["Frostiger Schleim"] = {
381537,
381538,
},
["[DNT] Passive Arcane Pedestal Visual"] = {
381541,
},
["[DNT] Create Sunday Item - Summon Toad"] = {
381546,
},
["[DNT] Create Sunday Item"] = {
381551,
},
["Stick in Mouth (DNT)"] = {
381554,
},
["Temporäres Elementargefäß"] = {
381555,
381581,
381715,
381767,
},
["Fokussierte Winde"] = {
381556,
},
["Verderbten Windadler beschwören"] = {
381557,
},
["Quest-Credit für 'Temporäres Elementargefäß'"] = {
381561,
},
["Trüffel sammeln"] = {
381563,
},
["[DNT] Enable Marked for Butchery"] = {
381565,
},
["[DNT] Enable Gash Frenzy"] = {
381566,
},
["[DNT] Enable Bladestorm"] = {
381567,
},
["[DNT] Enable Greater Healing Rapids"] = {
381568,
},
["Erodieren"] = {
381570,
},
["[DNT] 10FX Fire Beam -> STATE_OMNI"] = {
381572,
},
["[DNT] Passive Arcane Energy Visual"] = {
381573,
},
["Magie zerfetzen"] = {
381582,
},
["Fliegender Blitzatem"] = {
381583,
},
["Kyrakka"] = {
381589,
382478,
382479,
382480,
382520,
382521,
382677,
398294,
398295,
398299,
},
["[DNT] Enable Ult"] = {
381594,
},
["Infernospucke"] = {
381602,
381605,
381606,
381607,
381862,
381864,
382299,
384494,
1309548,
},
["Taschenuhrbeschleunigung"] = {
381609,
},
["[DND] Summon Quaking Spike"] = {
381611,
},
["Plünderobjekte verschwinden lassen"] = {
381612,
},
["Kriegsgleve der Illidari"] = {
381616,
},
["Vielseitigkeit des Diebes"] = {
381619,
},
["Verbesserter Hinterhalt"] = {
381620,
},
["Sparfuchs"] = {
381621,
},
["Wurfpräzision"] = {
381629,
},
["Verbessertes Erdrosseln"] = {
381632,
392401,
392403,
},
["[DNT] In Training Area"] = {
381633,
},
["Heimtückische Gifte"] = {
381634,
},
["Irdenes Ritual"] = {
381635,
386923,
},
["[DNT] Backup Renewed Proto-Drake"] = {
381636,
},
["Tödliche Dosis"] = {
381640,
},
["Mage Portal"] = {
381642,
},
["Dragon Orb Tracker (DNT)"] = {
381643,
},
["Inneres Strahlen"] = {
381644,
386405,
450720,
},
["Chaotischer Zustand"] = {
381645,
},
["[DND] Elemental Artifact"] = {
381646,
381762,
},
["Ebenenreisender"] = {
381647,
},
["[DND] Elemental Artifact Turn In"] = {
381648,
381717,
},
["Himmelhochobservatorium"] = {
381651,
},
["Elementarrune"] = {
381656,
},
["Temporalentschleunigung"] = {
381660,
382801,
383726,
396211,
1230569,
},
["Cosmetic - Holding a Log"] = {
381661,
},
["Gleißender Sturm"] = {
381662,
381663,
381670,
},
["Verstärkendes Gift"] = {
381664,
383414,
394328,
},
["Cosmetic - Holding a Large Stick"] = {
381665,
},
["Fokussierte Einsicht"] = {
381666,
381668,
},
["[DND] Elemental Artifact Interact"] = {
381671,
381763,
396926,
396931,
},
["Mit dem Strom"] = {
381678,
},
["Instabile Energie tragen"] = {
381680,
},
["Beute erlegen"] = {
381681,
},
["Umdrehen"] = {
381682,
},
["Überquellende Lebenskraft"] = {
381684,
381689,
},
["Lebendiger Wirbel"] = {
381685,
381701,
384327,
384331,
396075,
},
["Instabile Windstöße"] = {
381688,
381980,
388557,
388562,
398331,
398335,
},
["Orkanverteidigung"] = {
381690,
},
["Die Kraft ist überwältigend!"] = {
381691,
},
["Stabilisierte Arkanenergie"] = {
381695,
383491,
},
["Event Timer [DNT]"] = {
381696,
},
["10.0 Explorers - Ch1Q4 - Ping Naleidea to Leave"] = {
381697,
},
["Schmiedesturm entfacht"] = {
381699,
381700,
},
["Erde-zu-Feuer-Sprungplattformstrahl"] = {
381702,
},
["10.0 Explorers - Ch1Q5 - Ping Naleidea to Leave"] = {
381703,
},
["Mutierte Magmammutschuppe"] = {
381705,
381727,
},
["Cosmetic - Sleep Zzz - Very Small Zs"] = {
381710,
},
["Flunkerchen erschrecken"] = {
381711,
},
["Dragon Orb Tracker 2H (DNT)"] = {
381712,
},
["Flunkerchen rauswerfen"] = {
381713,
},
["Traurige Regenwolke"] = {
381714,
},
["Toller Hut"] = {
381716,
381719,
},
["Temporary Elemental Vessel Quest Credit"] = {
381718,
},
["[DNT] Vision of the Past"] = {
381722,
389172,
403792,
403960,
408613,
},
["Loot Supplies - No Spawn (DNT)"] = {
381723,
},
["[DNT] Summon Rift - 1a - Timelings"] = {
381728,
},
["[DNT] Summon Rift - 1b - Timeling + Quillboar"] = {
381730,
},
["[DNT] Summon Rift - 3a - Corgi"] = {
381733,
},
["Schutzstein der Ahnen"] = {
381734,
},
["[DNT] Summon Rift - Exit"] = {
381735,
},
["Welpen an der Leine"] = {
381736,
},
["[DNT] Summon Rift - 2a - Raptor"] = {
381739,
},
["[DNT] Summon Rift - 4a - Murloc"] = {
381744,
},
["Urzeitliche Bindung"] = {
381755,
1279819,
},
["Mutierter Tentakelschlag"] = {
381760,
},
["Fluch des Permafrosts"] = {
381765,
},
["Schätze von Neltharus"] = {
381766,
381768,
381954,
381955,
381956,
381957,
},
["Seelenstärke der Kalu'ak"] = {
381769,
},
["[DND] Summon Eruption"] = {
381771,
},
["Fluxschmelze"] = {
381776,
381777,
},
["Flammen des Feuerlords"] = {
381784,
},
["Weiter hinaus"] = {
381787,
},
["Erdgeschoss"] = {
381791,
},
["Feuer-zu-Erde-Sprungangriff"] = {
381792,
},
["Immunitäten der Titanensprungplattform"] = {
381793,
},
["Immunitäten der Titanensprungplattform entfernen"] = {
381794,
},
["Visualisierung der Titanensprungplattform"] = {
381795,
},
["Erde-zu-Feuer-Sprungangriff"] = {
381796,
},
["Rezept der Zoldycks"] = {
381798,
},
["Drachengehärtete Klingen"] = {
381801,
},
["Willkürliches Gemetzel"] = {
381802,
385747,
385754,
},
["[DNT] Dragon Glyph"] = {
381814,
},
["Totem des Verfalls"] = {
381821,
382066,
},
["Raszageth Debug - Kill Elementals"] = {
381829,
},
["[DNT] Summon Rift - 2b - Raptor + Timeling"] = {
381831,
},
["[DNT] Summon Rift - 3b - Timelings + Corgi"] = {
381832,
},
["[DNT] Summon Rift - 4b - Timelings + Murloc"] = {
381833,
},
["Plötzliche Stärke"] = {
381836,
},
["Erddetonation"] = {
381837,
394730,
394731,
},
["[DND] Quest Tracking Data Storage"] = {
381841,
},
["Ice Burrow [DNT]"] = {
381842,
},
["Naleideas Flucht anpingen"] = {
381844,
},
["Unverfroren"] = {
381845,
386270,
},
["Aus der Hüfte"] = {
381846,
},
["Fertiger Prototyp eines majestätischen Geschirrs"] = {
381848,
},
["Fertiger Prototyp eines Geschirrs des Forschers"] = {
381849,
},
["[DNT] Wiggly Plant Pully Thing Pull Complete"] = {
381851,
},
["Unterwegs..."] = {
381853,
381854,
381855,
385795,
385796,
385797,
385798,
385799,
385800,
},
["Murbrille"] = {
381856,
},
["Energiesammler"] = {
381858,
},
["Ehrendryade"] = {
381859,
},
["[DNT]Summon Whelpling"] = {
381861,
381904,
381905,
381906,
381907,
},
["Gefräßige Windhose"] = {
381863,
},
["Flammende Glut"] = {
381866,
381868,
384773,
1312669,
},
["[DNT] Pulling Wiggly Plant Pully Thing - Beam"] = {
381869,
},
["Kultivierung des Himmelsreiters"] = {
381870,
},
["Jagd des Himmelsreiters"] = {
381871,
},
["Zweiter Sitz"] = {
381873,
},
["[DND] Stolen Supplies Target"] = {
381875,
},
["[DNT] Talk to Thomas - Wonders of the World"] = {
381876,
},
["Kampfausdauer"] = {
381877,
},
["Geschickte Manöver"] = {
381878,
},
["Verlust der Hemmung"] = {
381879,
},
["[DND] Reclaimed Supplies"] = {
381880,
},
["[DNT] NPC Beam - 2 - UI Override Button"] = {
381886,
},
["[DNT] NPC Beam - 1 - Area Trigger"] = {
381889,
},
["[DNT] Photography Mode - Anim 1"] = {
381890,
},
["[DNT] Photography Mode"] = {
381891,
},
["Fäulnisbeutel"] = {
381893,
},
["Ruined Wagon [DNT]"] = {
381896,
},
["Blaster Ping (DNT)"] = {
381897,
},
["Glücklich!"] = {
381899,
},
["Keksspender"] = {
381902,
},
["In einer gefräßigen Windhose gefangen"] = {
381909,
},
["[DNT] Rira Energy Controller"] = {
381910,
},
["TDY Test Spell (DNT)"] = {
381912,
},
["Prevent Kick (DNT)"] = {
381917,
},
["Holding Umbrella [DNT]"] = {
381919,
},
["Mote Disappears [DNT]"] = {
381920,
381963,
},
["Ouroboros"] = {
381921,
387350,
},
["Temporalkonstrukteur"] = {
381922,
},
["Schockdrosselnder Seeleninhalierer"] = {
381924,
387246,
403879,
},
["Create Air Soul (DNT)"] = {
381925,
},
["Create Earth Soul (DNT)"] = {
381926,
},
["Create Fire Soul (DNT)"] = {
381927,
},
["Create Frost Soul (DNT)"] = {
381928,
},
["Magmakammer"] = {
381932,
381933,
},
["Blitzender Einschlag"] = {
381936,
},
["[DNT] Ping Celormu 1"] = {
381942,
},
["[DNT] Ping Celormu 2"] = {
381943,
},
["[DNT] Ping Celormu 3"] = {
381944,
},
["Leykrank"] = {
381947,
385973,
},
["[DNT] NPC Beam - 3 - Cancel Auras"] = {
381948,
},
["[DNT] TEST Pose Anim Kits"] = {
381961,
},
["[DNT] Teleport to Titan Door"] = {
381970,
},
["Defeated [DNT]"] = {
381972,
},
["Channel: Sandstorm [DNT]"] = {
381975,
},
["Perched Sideways on Tree (DNT)"] = {
381976,
},
["Manifest Evil Presence"] = {
381977,
},
["[DNT] Dragonspawn Casting - Crate Hold"] = {
381979,
384599,
},
["[DNT] Path Marker"] = {
381981,
383148,
388096,
398923,
},
["In Range of Dragonspawn Yelling [DNT]"] = {
381983,
},
["10.0 Explorers - Ch1 - Naleidea Offers Next Steps and then Leaves"] = {
381984,
},
["Präzise Stiche"] = {
381985,
},
["Alchemical Breakthrough Bonus Potions (DNT)"] = {
381986,
},
["Alchemical Breakthrough Bonus Phials (DNT)"] = {
381987,
},
["Pfeilschneller Schlitzer"] = {
381988,
},
["Großer Wurf"] = {
381989,
},
["Talentierte Tötung"] = {
381990,
},
["10.0 Explorers - Ch1Q3 - Naleidea Offers Next Steps and then Leaves"] = {
381992,
},
["10.0 Explorers - Ch1Q4 - Naleidea Offers Next Steps and then Leaves"] = {
381994,
},
["10.0 Explorers - Ch1Q5 - Naleidea Offers Next Steps and then Leaves"] = {
381995,
},
["Reunion Scene (DNT)"] = {
381997,
},
["Otter Water Jump (DNT)"] = {
381999,
},
["Versengendes Schnappen"] = {
382002,
382005,
},
["Quaking Cavern [DNT]"] = {
382004,
},
["Cave In [DNT]"] = {
382006,
},
["Haephestas Hacke werfen"] = {
382013,
},
["Abandon Q66729 (DNT)"] = {
382014,
},
["Streicheln..."] = {
382016,
},
["Schleierberührt"] = {
382017,
},
["Gezeitenüberschuss"] = {
382018,
},
["Waffe der Lebensgeister"] = {
382021,
382022,
382023,
382024,
},
["Verbesserte Waffe der Flammenzunge"] = {
382027,
382028,
},
["Wassertotemmeisterschaft"] = {
382030,
},
["Rannan verbessert die I.R.R.E."] = {
382031,
},
["Echokammer"] = {
382032,
},
["Wogende Schilde"] = {
382033,
},
["S.P.A.M."] = {
382034,
},
["Summon Tinnak [DND]"] = {
382037,
},
["Wogende Elemente"] = {
382042,
382043,
},
["Anhaltende Wellen"] = {
382046,
},
["[DNT] Spectral Camera"] = {
382047,
},
["Umbrelskuls rissiges Herz"] = {
382052,
},
["Quest Controls [DNT]"] = {
382057,
},
["Vorfall in Uldaman"] = {
382059,
},
["Luftverteidigung"] = {
382060,
},
["Befehl: Suchen"] = {
382061,
382070,
382077,
382121,
384982,
},
["Summon: Survey Disc [DNT]"] = {
382063,
},
["Croaker Name Override [DNT]"] = {
382064,
},
["Flunkfass rauswerfen"] = {
382065,
},
["Raufendes Flunkerchen"] = {
382068,
},
["Läutende Energien"] = {
382074,
},
["Summende Energien"] = {
382075,
},
["Singende Energien"] = {
382076,
},
["Erdzeichen der Inkarnation"] = {
382078,
},
["Frostzeichen der Inkarnation"] = {
382079,
},
["Feuerzeichen der Inkarnation"] = {
382080,
},
["Von Erde inspiriert"] = {
382081,
},
["Von Frost inspiriert"] = {
382082,
},
["Von Flamme inspiriert"] = {
382083,
},
["Ungeziefervernebler"] = {
382084,
383079,
389146,
392624,
392625,
},
["Eidschwörer der Primalisten"] = {
382085,
},
["Elektrifizierte Schocks"] = {
382086,
382089,
},
["Improve Harpoon Rope [DND]"] = {
382088,
},
["Alchemistisch inspiriert"] = {
382093,
},
["Erschütternde Kraft"] = {
382094,
},
["Zorn des Sturms"] = {
382098,
396006,
},
["Weeding [DNT, UNUSED]"] = {
382099,
},
["Blitz leiten"] = {
382100,
1296068,
},
["Uralter schwarzer Foliant"] = {
382104,
384144,
385183,
385207,
},
["Prall gefüllte Lebensschote"] = {
382108,
384646,
385999,
},
["Wächterblitz"] = {
382111,
},
["Eitriger Splitter"] = {
382112,
385830,
385838,
},
["Geysirschleuder"] = {
382115,
},
["Götze des reinen Verfalls"] = {
382116,
388603,
388606,
388608,
388611,
},
["[DNT] The Duck's Hat"] = {
382117,
},
["Aufwiegelndes Signollfeuer"] = {
382119,
395874,
395875,
},
["Urdetonation"] = {
382120,
},
["Kristallnetz"] = {
382130,
394618,
},
["Diamanttodesfessel"] = {
382132,
397405,
397407,
397510,
397511,
397746,
},
["Elementarhaltung: Eis"] = {
382133,
},
["Köder für scheue Kreaturen"] = {
382134,
383132,
442652,
442680,
},
["Rückstoß abbrechen"] = {
382138,
},
["Schlachthorn des Heimatlandes"] = {
382139,
387777,
},
["Resonierende Matrix"] = {
382141,
383888,
384037,
384792,
},
["Infernokartenset"] = {
382147,
},
["Egg Sparkles [DNT]"] = {
382158,
},
["Dankbares Kleintier herbeirufen"] = {
382159,
},
["Obhut des Pflegers"] = {
382161,
},
["Jagdtrupp beschwören"] = {
382163,
382164,
},
["[DNT] Pose"] = {
382165,
},
["[DND] Reclaimed Supplies Credit"] = {
382166,
},
["Partyflunk"] = {
382170,
},
["Schafe treiben"] = {
382176,
},
["Arkanes Zermalmen"] = {
382179,
388332,
423688,
1230093,
},
["Kleintierfestmahl erschaffen"] = {
382180,
},
["Teleport to Embassy [DNT]"] = {
382181,
},
["Drohende Düsternis"] = {
382182,
},
["Behandelt"] = {
382183,
1261058,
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
["Macht suchen"] = {
382188,
},
["Gefräßigen Wind beschwören"] = {
382189,
},
["Verbündete suchen"] = {
382190,
},
["Verbesserte urzeitliche Welle"] = {
382191,
},
["Gefahr suchen"] = {
382192,
},
["Untersuchungsscheibe"] = {
382193,
},
["Wolfsaffinität der Ahnen"] = {
382197,
},
["Jump: Dragonriders (JDA)"] = {
382199,
},
["Start RTC: Dragonriders [DNT]"] = {
382200,
},
["Totemische Konzentration"] = {
382201,
1249675,
},
["Jump Down (JDA)"] = {
382203,
},
["Jump: Djaradin (JDA)"] = {
382204,
},
["Jump: Primalists (JDA)"] = {
382205,
},
["Start RTC: Djaradin [DNT]"] = {
382206,
},
["Start RTC: Primalists [DNT]"] = {
382207,
},
["Clear CDs [DNT]"] = {
382210,
382211,
},
["~Summon Plague Ejector - Aura - Cancel"] = {
382213,
},
["Winde von Al'Akir"] = {
382215,
382216,
},
["Breites Stampfen"] = {
382233,
},
["Tödlichkeit"] = {
382238,
1259922,
},
["Kaltblütiger Killer"] = {
382245,
},
["Brennendes Buch"] = {
382248,
},
["[DNT] Crystal Beam - East - 2 - UI Override Button"] = {
382254,
},
["[DND] Winter Veil Tree Area Trigger"] = {
382255,
},
["Arkanes Entstauben"] = {
382259,
},
["Behände Beinarbeit"] = {
382260,
},
["Kugel der Verheerung"] = {
382261,
382262,
418112,
},
["Dummy aura - argali clone applies aura that is despawn timer, 10 sec [DNT]"] = {
382263,
},
["Temporaler Diebstahl"] = {
382264,
382279,
},
["Vehementer Ansturm"] = {
382265,
382267,
382274,
382276,
382277,
382278,
},
["Protodrachen bändigen, Regeneration"] = {
382271,
},
["[DNT] Console Activate"] = {
382273,
},
["[DNT] Spark Waiting"] = {
382283,
},
["[DNT] Flag Achievement Tracking Quest"] = {
382284,
},
["[DNT] Summon Trilvarus"] = {
382285,
},
["Flagge platzieren"] = {
382287,
388269,
1275626,
},
["Kartografenflagge"] = {
382288,
},
["Geistesgegenwärtig"] = {
382297,
},
["[DNT] Ritual Olias Rivershaw"] = {
382304,
},
["Arkanokristallisiert"] = {
382307,
382963,
},
["Ermächtigtes Stampfen"] = {
382308,
},
["Erwachen der Ahnen"] = {
382309,
382311,
},
["Fisher Photo Eligibility [DNT]"] = {
382313,
382314,
},
["Verbesserte Waffe der Lebensgeister"] = {
382315,
},
["Überentwickelte Ärmelverlängerer"] = {
382317,
},
["Unnötig komplexe Handgelenksschützer"] = {
382318,
},
["Komplizierte Manschetten"] = {
382319,
},
["Komplexe Handgelenksschützer"] = {
382320,
},
["Alter Qualmer"] = {
382321,
},
["Urzeitliche Dekonstruktionsladung"] = {
382322,
384382,
384434,
386507,
},
["Schmiergranate"] = {
382323,
384141,
392612,
392613,
},
["Tüftelei: Neltharions Odem"] = {
382324,
},
["Geschossschleudertrieb"] = {
382325,
385775,
385939,
385942,
386127,
386136,
},
["Hochleistungsthermoscanner"] = {
382326,
386152,
386153,
386154,
386156,
386157,
386158,
386159,
},
["Feuerwerksbündel"] = {
382327,
},
["R.E.T.T.E.R."] = {
382328,
385817,
385819,
385820,
394109,
394114,
},
["Khaz'goritanglerfreund"] = {
382329,
},
["Kreatureinäscherungskanister"] = {
382330,
386690,
386691,
386768,
386771,
386776,
386790,
386792,
386835,
386836,
386837,
386838,
},
["L.O.C.K.V.O.G.E.L."] = {
382331,
386273,
386279,
386313,
386315,
},
["Raumkrümmende Haftgranate"] = {
382333,
384534,
384535,
384536,
384537,
384607,
384608,
386551,
},
["Tüftelei: Alarmgeschütz 2000"] = {
382334,
},
["Grüner Feuerflieger"] = {
382335,
383731,
},
["H.I.L.F.E."] = {
382336,
},
["Tragbare Werkbank des Tüftlers"] = {
382337,
384908,
},
["Tragbarer Labortisch des Alchemisten"] = {
382338,
384907,
},
["Endloses Morastschlickerzsäckchen"] = {
382339,
},
["Federgetriebene Khaz'goritstoffschere"] = {
382340,
},
["Helm des Khaz'goritgräbers"] = {
382341,
},
["Khaz'goritklemme des Edelsteinschleifers"] = {
382342,
},
["Gravitationsverschieber"] = {
382343,
384495,
384496,
384501,
384515,
384516,
384518,
384519,
},
["Tüftelei: Geerdete Schaltkreise"] = {
382344,
},
["Diverse Sicherungen"] = {
382345,
},
["Wirr verbundene Drähte"] = {
382346,
},
["Welkblitz"] = {
382347,
382410,
382412,
},
["Überladener Übertakter"] = {
382348,
},
["Präventionseinheit gegen kritisches Versagen"] = {
382349,
384341,
},
["Kalibrierter Sicherheitsschalter"] = {
382350,
},
["Magazin mit heilenden Pfeilgeschossen"] = {
382351,
385347,
415446,
},
["S.I.E.G.-Knopf Mk. 10"] = {
382353,
384068,
384071,
},
["Verdächtig tickende Kiste"] = {
382354,
},
["Kreatureinäscherungskanister mit Zielhilfe"] = {
382355,
386839,
386840,
386841,
386842,
386843,
386844,
},
["Gravitationsverschieber mit Zielhilfe"] = {
382356,
386582,
386584,
386585,
386587,
386588,
386589,
},
["Urzeitliche Dekonstruktionsladung mit Zielhilfe"] = {
382357,
386521,
386523,
},
["Viel zu stille Kiste"] = {
382358,
},
["Tüftelei: Teilchenbeschleuniger 2000"] = {
382359,
},
["Rasiermesserscharfes Zahnrad"] = {
382361,
},
["Schnell tickendes Zahnrad"] = {
382362,
},
["Sorgfältig kalibriertes Zahnrad"] = {
382363,
},
["Zahnrad in Einheitsgröße"] = {
382364,
},
["Vollkommen sichere Raketen"] = {
382365,
386243,
386245,
386246,
},
["Endloser Nadelhaufen"] = {
382366,
386252,
386254,
386255,
386322,
386324,
386364,
386365,
386366,
386367,
},
["Wyrmlochgenerator: Dracheninseln"] = {
382367,
},
["Zentraler Niederschlagsauslöser"] = {
382368,
},
["Umweltemulator"] = {
382369,
},
["Kicherbrille"] = {
382370,
384585,
},
["Schrott durchwühlen"] = {
382374,
},
["Handvoll Serevitbolzen"] = {
382375,
},
["Schockfederspule"] = {
382376,
},
["Dauerbrennersprengpulver"] = {
382377,
},
["Eingefettete Zahnräder"] = {
382378,
},
["Bogenlichtkondensator"] = {
382379,
},
["Verstärktes Maschinenchassis"] = {
382380,
},
["Qualitätsgesichertes Optikmodul"] = {
382383,
},
["Vielmeilenvergrößerungsglas"] = {
382384,
},
["Zerstörerisches Zielfernrohr"] = {
382385,
},
["Stabilisierte Sehhilfe des sensiblen Wächters"] = {
382386,
},
["P.E.N.G. x2"] = {
382387,
},
["Leichte Okularlinsen"] = {
382388,
},
["Augenwinkelprojektoren"] = {
382389,
},
["Oszillierendes Wildnisoptikmodul"] = {
382390,
},
["Kampffertiges Fernglas"] = {
382391,
},
["Helm des Drakoniumgräbers"] = {
382392,
},
["Endloses Steinkrustenerzsäckchen"] = {
382393,
},
["Drakoniumanglerfreund"] = {
382394,
},
["Drakoniumklemme des Edelsteinschleifers"] = {
382395,
},
["Federgetriebene Drakoniumstoffschere"] = {
382396,
},
["Drakoniumummanteltes Samophlang"] = {
382397,
},
["Drakoniumgehirnwellenverstärker"] = {
382398,
},
["Khaz'goritummanteltes Samophlang"] = {
382399,
},
["Khaz'goritgehirnwellenverstärker"] = {
382400,
},
["Tüftelei: Ebenenvertauscher"] = {
382401,
},
["Gyroskopisches Kaleidoskop"] = {
382402,
385765,
385860,
385885,
385886,
385891,
385892,
},
["Blauer Feuerflieger"] = {
382403,
383728,
},
["Roter Feuerflieger"] = {
382404,
383730,
},
["Drakonische Schießschuhe"] = {
382405,
},
["Neuraler Stummschalter Mk. 3"] = {
382407,
384129,
},
["Atomarer Rekalibrierer"] = {
382408,
384911,
},
["Conversation Aura: Talk/Point/Roarr [DNT]"] = {
382409,
},
["Aufkommendes Frösteln"] = {
382414,
384694,
385811,
},
["Erfrischender Tanz"] = {
382415,
384613,
384615,
384624,
384682,
384684,
},
["Behüter"] = {
382416,
},
["Black Dragon Ghost Cosmetic [DNT]"] = {
382420,
},
["Boshafter Sturmblitz"] = {
382426,
},
["Großbankett der Kalu'ak"] = {
382427,
},
["Rubinharpune"] = {
382429,
},
["Heiligung"] = {
382430,
382492,
424616,
424622,
432977,
433671,
},
["[DND] Tool Visual"] = {
382432,
},
["Fäulnisrufendes Totem"] = {
382435,
},
["Porcupine Hide Emote [DNT]"] = {
382438,
},
["[DNT] Fire Prof Gear Conversation"] = {
382439,
},
["Fäulnisruf"] = {
382444,
382448,
},
["[DNT] Launch Boulder"] = {
382451,
},
["Krug mit überschüssigem Schleim"] = {
382452,
383129,
},
["[DNT] Warn Flyer"] = {
382453,
},
["Schwelendes Inferno"] = {
382455,
},
["[DNT] Tuskarr Kite Master"] = {
382456,
},
["[DNT] Olias Finish Ritual"] = {
382457,
},
["Resonierende Nachwirkung"] = {
382458,
},
["[DNT] Hit by Rock"] = {
382464,
},
["Werkzeug mit Energie versorgen"] = {
382465,
},
["Eins mit den Inseln"] = {
382466,
},
["[DNT] Summon Spark"] = {
382467,
},
["[DNT] Spark Maintain"] = {
382468,
},
["[DNT] Investigate Spark"] = {
382469,
},
["Schaf läuft weg"] = {
382470,
383566,
},
["Axebeak Holding Fruit [DNT]"] = {
382472,
},
["[DNT] Luna Periodic Test"] = {
382473,
},
["Fäulniswoge"] = {
382474,
},
["10.0 Quest - Plains - Toy - Rock of Appreciation - Summon - Feast of Appreciation - Feast"] = {
382475,
},
["Starres Eis"] = {
382481,
},
["Lebender Fluss"] = {
382482,
},
["[DNT] Cancel Follow"] = {
382485,
382491,
},
["[DNT] Pandaren Kite Master"] = {
382486,
},
["Cosmetic: Wind Vortex [DNT]"] = {
382487,
385937,
},
["Foliant von Antonidas"] = {
382490,
},
["Foliant von Rhonin"] = {
382493,
},
["Channel: Earth to Multiple Targets [DNT]"] = {
382494,
},
["Cosmetic: Earth State [DNT]"] = {
382495,
},
["Anomalieerkennung, Version I"] = {
382498,
382499,
},
["Target Objects [DNT]"] = {
382500,
},
["Mechanismusumgehung"] = {
382501,
382502,
},
["Finstere Mischung"] = {
382504,
},
["Toddy's Torch [DNT]"] = {
382510,
},
["Schattenhaftes Ende"] = {
382511,
},
["Verbessertes Schwäche finden"] = {
382512,
},
["Spurlos"] = {
382513,
},
["Furiose Schläge"] = {
382529,
390354,
},
["[DNT] Scaps Pot Stuck on Head"] = {
382531,
},
["Vehicle Defense (DNT)"] = {
382534,
382535,
382635,
382637,
},
["[DNT] Ooze Explosion"] = {
382540,
},
["Yes to Picking Up Kit [DNT]"] = {
382543,
},
["Primalist Death [DNT]"] = {
382544,
421410,
},
["Tharohn kanalisiert auf Konsole"] = {
382546,
},
["Mit Energie versorgtes Werkzeug"] = {
382547,
},
["[DNT] Charged Focus"] = {
382548,
},
["Heilender Schmerz"] = {
382549,
382551,
},
["Verstreichende Jahreszeiten"] = {
382550,
},
["Verbesserte Eisenborke"] = {
382552,
},
["Wutsturm"] = {
382555,
382556,
},
["Vorübergehend befriedet"] = {
382557,
},
["Egg Wagon Post Summon Ping [DNT]"] = {
382560,
},
["Masseneisbarriere"] = {
382561,
},
["Sad Kits [DNT]"] = {
382562,
},
["[DNT] Thomas New Bottle Cleanup"] = {
382568,
},
["Erneute Duplikation"] = {
382569,
},
["Käfersturm"] = {
382570,
382572,
},
["Segen von Tyr"] = {
382573,
382578,
},
["Ächtung von Tyr"] = {
382576,
},
["Photo Spot Visual 1 [DNT]"] = {
382594,
},
["Wimpernschlagschuss"] = {
382598,
382617,
384287,
},
["Photo Spot Visual 2 [DNT]"] = {
382599,
},
["Photo Spot Visual 3 [DNT]"] = {
382600,
},
["Kürschnern"] = {
382602,
1224824,
1252077,
1252078,
1257708,
1257712,
1258233,
1258234,
1282286,
},
["Summons Wind Eagles (DNT)"] = {
382603,
},
["Geistberührt"] = {
382605,
},
["Arcane Explosion - Rannan"] = {
382606,
},
["Camera Use Silence [DNT]"] = {
382608,
},
["[DNT] Conversation Ping"] = {
382610,
393409,
422472,
427571,
448289,
465441,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 2, Up 1)"] = {
382619,
},
["[DNT] Ping Boat 1"] = {
382626,
},
["[DNT] Dropping Bronze Crystal"] = {
382629,
},
["Start Flowers Conversation [DNT]"] = {
382631,
},
["Start Seeds Conversation [DNT]"] = {
382633,
},
["Start Fruit Conversation [DNT]"] = {
382636,
},
["[DNT] Chance to Start Conversation"] = {
382641,
},
["Kill Credit: Deaddrop Dropped [DNT]"] = {
382643,
},
["Summon Spheres (DNT)"] = {
382651,
},
["Wirbelnder Gewittersturm"] = {
382656,
382658,
1250024,
},
["Cosmetic - Bear Swipe (DNT)"] = {
382659,
},
["Channel: Hold Dragon Tablet (+Broom) [DNT]"] = {
382660,
},
["Channel: Control Magical Tools (Arcane) [DNT]"] = {
382661,
},
["[DNT] Spark Transition"] = {
382664,
},
["Lightning Beam (DNT)"] = {
382665,
},
["Arcane Beam (DNT)"] = {
382666,
},
["Raszageths Geschoss"] = {
382668,
},
["Raszageth Ping (DNT)"] = {
382669,
},
["Windstoßpfeil"] = {
382670,
386016,
386017,
386020,
386023,
386035,
386037,
392151,
},
["Storm Sphere (DNT)"] = {
382672,
382675,
},
["Sturmexplosion"] = {
382673,
},
["Storm Target Ping (DNT)"] = {
382674,
},
["Rubinwelpen beschwören"] = {
382680,
382681,
},
["[DNT] Tuskarr kid wearing gnoll backpack"] = {
382689,
},
["[DNT] Trainee Spawn RP"] = {
382690,
},
["Set Health 33%, Stop Regen - Self [DNT]"] = {
382691,
1224455,
},
["[DNT] Gnoll Kid Wear Glasses"] = {
382693,
},
["Bollwerkschmettern"] = {
382696,
},
["World RP Complete"] = {
382697,
382698,
383099,
393794,
394086,
394089,
},
["End of RTC: Raszageth [DNT]"] = {
382699,
},
["World RP Restriction Aura"] = {
382703,
},
["Schuppen heilen"] = {
382704,
},
["World RP Cancel Aura"] = {
382706,
},
["Vulkanische Wache"] = {
382708,
397010,
425030,
430029,
430031,
},
["Kartenset: Abklingzeit aktiv"] = {
382716,
},
["10.0 Summon Invisible Waypoint on Self"] = {
382718,
},
["Schwelender Schaden"] = {
382719,
},
["[DNT] Call for help"] = {
382722,
},
["[DNT] Kill Credit Artisan's Flyer 1"] = {
382724,
},
["[DNT] Kill Credit Artisan's Flyer 2"] = {
382725,
},
["[DNT] Kill Credit Artisan's Flyer 3"] = {
382726,
},
["Drachenfruchtenergie"] = {
382733,
392721,
},
["Luftwache"] = {
382734,
},
["Verstärkung durch Zorig"] = {
382736,
},
["Defensivreflexe"] = {
382741,
},
["Überrumpeln"] = {
382742,
385907,
430035,
},
["[DNT] Start Conversation 2"] = {
382743,
},
["[DNT] Chance to Start Conversation 2"] = {
382744,
},
["DNT Sanity Check Voracious Hunger"] = {
382745,
},
["Verbesserte Main Gauche"] = {
382746,
},
["Schmieriges Peitschen"] = {
382749,
},
["Manasüchtig"] = {
382750,
},
["[DNT] Anti-Air in Range"] = {
382751,
401267,
},
["Dunkelmondkartenset: Allgemeine Abklingzeit aktiv"] = {
382752,
},
["Temporal Attunement [DNT]"] = {
382754,
382770,
},
["Zorig beschwören"] = {
382757,
},
["Conversation Aura: Talk Only [DNT]"] = {
382759,
},
["Conversation Amongst Everyone!"] = {
382760,
},
["Netz auswerfen"] = {
382762,
},
["Zerschmetternde Kraft"] = {
382764,
},
["Töten und reden!"] = {
382769,
},
["Tot, aber verliebt!"] = {
382771,
},
["[DNT] Door Beam - 1 - Area Trigger"] = {
382772,
},
["[DNT] Door Beam - 2 - UI Override Button"] = {
382773,
},
["[DNT] Anti-Air Marker"] = {
382774,
},
["Create Fabric Scrap Conversation 1 [DNT]"] = {
382775,
},
["Schützender Nebel"] = {
382777,
412972,
},
["Brennende Rinde"] = {
382778,
383060,
},
["Create Conversation [DNT]"] = {
382779,
383968,
409806,
410062,
410064,
410187,
467309,
467310,
1270647,
1306926,
},
["[DNT] Cancel Zorig Summons"] = {
382781,
},
["Transform: Visage -> Dragon (Red) [DNT]"] = {
382784,
382785,
},
["Verfallklauen"] = {
382787,
},
["Erwachte Steuerung"] = {
382788,
},
["Tötet sie mit Liebe!"] = {
382789,
},
["Arkane Kanalisierung des Arkanpflegers"] = {
382793,
},
["Ruhlose Bande"] = {
382794,
394801,
},
["Scene: Dragons Arrival [DNT]"] = {
382797,
},
["Welkende Ansteckung"] = {
382798,
382802,
382808,
383087,
},
["Akkumulierte Abschirmung"] = {
382800,
},
["Signal Flare (Red Dragon) [DNT]"] = {
382804,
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
["Schaudernetzbrutling"] = {
382811,
},
["Wrathion & Ebyssian 01"] = {
382815,
},
["Wrathion & Ebyssian 02"] = {
382816,
},
["Summon Lillistrazsa [DNT]"] = {
382818,
382819,
},
["Windgesegnet"] = {
382821,
},
["Temporale Hast"] = {
382824,
382826,
384360,
},
["Tyrholdleitung"] = {
382825,
},
["Glücksente eskortieren"] = {
382828,
},
["Arkanes Ausmerzen"] = {
382829,
},
["Summon Lunker (BIGGER Lava)"] = {
382831,
},
["Cosmetic - Breath Bubbles (Bigger)"] = {
382834,
},
["Feuer-Ass"] = {
382835,
},
["Metzeln"] = {
382836,
1300243,
1300244,
},
["Feuer-Zwei"] = {
382837,
},
["Feuer-Drei"] = {
382838,
},
["Feuer-Vier"] = {
382839,
},
["Feuer-Fünf"] = {
382840,
},
["Feuer-Sechs"] = {
382841,
},
["Feuer-Sieben"] = {
382842,
},
["Feuer-Acht"] = {
382843,
},
["Frost-Ass"] = {
382844,
},
["Frost-Zwei"] = {
382845,
},
["Frost-Drei"] = {
382846,
},
["Frost-Vier"] = {
382847,
},
["Frost-Fünf"] = {
382848,
},
["Frost-Sechs"] = {
382849,
},
["Frost-Sieben"] = {
382850,
},
["Frost-Acht"] = {
382851,
},
["Erd-Ass"] = {
382852,
},
["Erd-Zwei"] = {
382853,
},
["Erd-Drei"] = {
382854,
},
["Erd-Vier"] = {
382855,
},
["Erd-Fünf"] = {
382856,
},
["Erd-Sechs"] = {
382857,
},
["Erd-Sieben"] = {
382858,
},
["Erd-Acht"] = {
382859,
},
["Luft-Ass"] = {
382860,
},
["Luft-Zwei"] = {
382861,
},
["Luft-Drei"] = {
382862,
},
["Luft-Vier"] = {
382863,
},
["Luft-Fünf"] = {
382864,
},
["Luft-Sechs"] = {
382865,
},
["Luft-Sieben"] = {
382866,
},
["Luft-Acht"] = {
382867,
},
["Erdspalter"] = {
382868,
382870,
384960,
385193,
385339,
388095,
392115,
395904,
1217562,
1217563,
1217584,
1217603,
1299145,
},
["Cannon Sphere (DNT)"] = {
382869,
},
["Arkankanone"] = {
382871,
},
["Unlock Chest Object [DNT]"] = {
382873,
398607,
405385,
},
["[DNT] Generic Pick a Spell by Random Luck"] = {
382874,
},
["Set Health 5%, Stop Regen - Self [DNT]"] = {
382875,
},
["Temporalversetzt"] = {
382879,
},
["Stück Kuchen"] = {
382882,
},
["Verfall entziehen"] = {
382883,
382887,
},
["Erfreut!"] = {
382885,
},
["Entzogener Verfall"] = {
382891,
},
["Transform: Dragon -> Visage (Red) [DNT]"] = {
382892,
382893,
},
["Einhandwaffenspezialisierung"] = {
382895,
},
["Zweihandwaffenspezialisierung"] = {
382896,
},
["Transform: Visage -> Dragon (Blue) [DNT]"] = {
382898,
382901,
},
["Steria Knock Down [DNT]"] = {
382899,
},
["Beidhändigkeitsspezialisierung"] = {
382900,
},
["[DNT] Start Conversation 3"] = {
382902,
},
["[DNT] Chance to Start Conversation 3"] = {
382903,
},
["Transform: Visage -> Dragon (Black) [DNT]"] = {
382905,
382917,
},
["Water Elemental Visual [DNT]"] = {
382906,
},
["[DNT] Kill Credit - Sundered Flame Clue Found"] = {
382907,
},
["Gebäude erbauen"] = {
382911,
},
["Bronzeschuppenkartenschachtel"] = {
382913,
},
["Defense Cleanup (DNT)"] = {
382914,
},
["Q70041 Abandoned (DNT)"] = {
382915,
},
["Transform: Visage -> Dragon (Green) [DNT]"] = {
382918,
382919,
},
["Transform: Visage -> Dragon (Bronze) [DNT]"] = {
382920,
382921,
},
["Einschränkungsaura"] = {
382922,
385758,
},
["Transform: Visage -> Dragon (Generic) [DNT]"] = {
382923,
382924,
},
["Transform: Dragon -> Visage (Blue) [DNT]"] = {
382926,
382927,
},
["Transform: Dragon -> Visage (Black) [DNT]"] = {
382928,
382929,
406061,
406062,
},
["Transform: Dragon -> Visage (Green) [DNT]"] = {
382930,
382931,
},
["Transform: Dragon -> Visage (Bronze) [DNT]"] = {
382933,
382934,
},
["Set Health 50%, Stop Regen - Self [DNT]"] = {
382935,
},
["Transform: Dragon -> Visage (Generic) [DNT]"] = {
382936,
382937,
},
["Lehren der Anpassung"] = {
382938,
},
["[DNT] Follow Me"] = {
382942,
},
["Gewandt und erfahren"] = {
382944,
383295,
389308,
},
["Abwehr der Ahnen"] = {
382947,
},
["Durchschlagende Herausforderung"] = {
382948,
},
["[DNT] Sound - Force Anim Fidget Test"] = {
382951,
},
["Kill Credit: Majordomo [DNT]"] = {
382952,
},
["Conversation Aura: Talk/Point [DNT]"] = {
382955,
},
["Dunkelmondkartenset: Inferno"] = {
382957,
},
["Dragonflight Darkmoon Deck Shuffler (DNT)"] = {
382958,
},
["Fishing KID"] = {
382962,
},
["Test Spell - Trigger"] = {
382964,
},
["Sondieren von Kul Tiras und Zandalar"] = {
382973,
},
["Sondieren von Legion"] = {
382975,
},
["Sondieren von Pandaria"] = {
382977,
},
["Sondieren des Kataklysmus"] = {
382978,
},
["Sondieren von Nordend"] = {
382979,
},
["Sondieren der Scherbenwelt"] = {
382980,
},
["Mahlen der Dracheninseln"] = {
382981,
},
["Mahlen der Schattenlande"] = {
382982,
},
["Channel: Earth Pool + Throw Gems [DNT]"] = {
382983,
},
["Mahlen von Kul Tiras und Zandalar"] = {
382984,
},
["Mahlen von Legion"] = {
382986,
},
["Mahlen von Draenor"] = {
382987,
},
["Mahlen von Pandaria"] = {
382988,
},
["Mahlen des Kataklysmus"] = {
382989,
},
["Mahlen von Nordend"] = {
382990,
},
["Mahlen der Scherbenwelt"] = {
382991,
},
["Channel: Earth Pool + Throw Gems - Missile [DNT]"] = {
382992,
},
["Klassisches Mahlen"] = {
382994,
},
["Klassisches Sondieren"] = {
382995,
},
["Exclusion Aura [dnt]"] = {
382999,
383000,
383001,
},
["Exclusion Aura Cancel [dnt]"] = {
383002,
383003,
383004,
},
["Chronoschleife"] = {
383005,
},
["Kill Credit: Infirmary Firmed [DNT]"] = {
383006,
},
["Elementare Umkreisung"] = {
383010,
},
["Schöpfungskern"] = {
383012,
},
["Giftreinigung"] = {
383014,
383015,
403922,
},
["Totem der beruhigenden Winde"] = {
383019,
},
["Beruhigende Winde"] = {
383020,
395129,
},
["Channel: Bronze Beam to Target (From Base to Base) [DNT]"] = {
383021,
},
["Zeitsturz"] = {
383022,
},
["Spin! [DNT]"] = {
383023,
},
["time trouble [DNT]"] = {
383024,
},
["Glanzlose Stachelmuschel"] = {
383026,
},
["Warning: Sendrax Despawned [DNT]"] = {
383028,
},
["Schaden zurückspulen"] = {
383033,
},
["Lethanak's Sword [DNT]"] = {
383035,
},
["Ping: Convo 2 [DNT]"] = {
383036,
},
["Ping: Convo 3 [DNT]"] = {
383037,
},
["Strange Whispers [DNT]"] = {
383038,
383042,
},
["Seltsames Flüstern"] = {
383039,
},
["Whispers [DNT]"] = {
383040,
383041,
394996,
394997,
394998,
394999,
},
["Dunkelmond-Booster-Pack"] = {
383058,
},
["Wachsenden Vorrat an drakonischen Delikatessen herrichten"] = {
383063,
},
["Konstruktionsfenster: Wachsender Vorrat an drakonischen Delikatessen"] = {
383064,
},
["Schläfchen mit Quaki"] = {
383065,
},
["Aura: Jeb's Climbing Gear [DNT]"] = {
383066,
},
["Tobendes Geschwister"] = {
383067,
},
["Geschwisterliche Solidarität"] = {
383068,
},
["Zerschmetternder Einschlag"] = {
383070,
383073,
},
["Play RTC: Alexstrasza Meet [DNT]"] = {
383074,
},
["Fähigkeiten der Zeile gewähren"] = {
383077,
},
["[DND] Summon Area Trigger Bunny 01"] = {
383080,
},
["Kochtopf der Maruuk"] = {
383081,
},
["Barbarentraining"] = {
383082,
},
["Gefängnis zerstören"] = {
383083,
},
["Wasserwoge"] = {
383084,
},
["[DND] Quest Complete"] = {
383085,
},
["Köder für Querflossen-Flügelrossfische"] = {
383090,
383093,
},
["[DND] Summon Mover"] = {
383091,
},
["Arkaner Schutz"] = {
383092,
},
["Köder für Inselfinnenschwertfische"] = {
383094,
383095,
},
["Schlickschlag"] = {
383097,
},
["[DNT] Decay Beam"] = {
383100,
387882,
1315973,
1315999,
},
["Strangulierender Seetang"] = {
383102,
383105,
448162,
448166,
448167,
448173,
},
["[DNT] Decay Channeler"] = {
383109,
},
["Contribute Ingredients - Hoard of Draconic Delicacies (DNT)"] = {
383110,
383111,
383114,
383117,
383118,
383119,
383120,
383122,
383123,
383125,
383126,
383127,
},
["[DNT] RP Ping"] = {
383112,
383134,
383140,
433484,
},
["Schröpfendes Ritual"] = {
383113,
},
["Erschütternde Stöße"] = {
383115,
383116,
383124,
},
["[DNT] Honorary Dryad"] = {
383131,
},
["Geschwinder Flug"] = {
383137,
383437,
383438,
397214,
421983,
},
["Channel: Hold Molten Ore in Tongs [DNT]"] = {
383142,
},
["Fluch der Entkräftung"] = {
383143,
},
["[DNT] Kill Credit Jimothy"] = {
383144,
},
["[DNT] Kill Credit Jimothy Main"] = {
383145,
},
["Vorrat an drakonischen Delikatessen fertiggestellt"] = {
383146,
},
["Verfallsinfusion"] = {
383147,
383156,
383161,
},
["Göttlicher Funke"] = {
383153,
},
["Verbesserte weitreichende Stöße"] = {
383155,
},
["[DNT] Despawn Clones - 2"] = {
383157,
},
["Gesponnenes Gefängnis"] = {
383158,
383752,
},
["Hereinbrechender Tsunami"] = {
383159,
383204,
383218,
387357,
387598,
387599,
387634,
388712,
427888,
427893,
},
["Azurarkanverstärker"] = {
383166,
},
["[DND] Area Trigger Triggered Spell"] = {
383167,
},
["Azurverstärkung"] = {
383168,
},
["Glückshufeisen"] = {
383169,
},
["Attack1H>Death [DNT]"] = {
383170,
383176,
},
["Salute>SitGround Cycle [DNT]"] = {
383175,
},
["Shout>CustomSpell01 [DNT]"] = {
383179,
},
["ReadyUnarmed>ReadyUnarmed [DNT]"] = {
383180,
},
["Bow>Sleep Cycle [DNT]"] = {
383181,
},
["In Richtung Freiheit graben"] = {
383183,
},
["Conversation Aura: Centaur with Dog [DNT]"] = {
383184,
},
["Mystische Erleuchtung"] = {
383186,
383189,
383190,
384258,
384293,
387721,
387722,
387725,
387727,
},
["Yeti Sitting [DNT]"] = {
383187,
},
["Persönlicher Panzer"] = {
383188,
},
["Aufgeladene Sohlen"] = {
383201,
},
["Conversation Aura: Talk/Exclamation [DNT]"] = {
383207,
},
["Dummy Aura - For Sound - Apply Aura [DNT]"] = {
383209,
1222416,
},
["Channel: Read Floating Book (Dragon) (RedFX) [DNT]"] = {
383210,
},
["Dummy Aura - For Sound - Cancel Aura [DNT]"] = {
383211,
},
["Bedauerlich satt"] = {
383212,
},
["\"Erfrischung\""] = {
383213,
},
["Khadgar Beam (DNT)"] = {
383214,
},
["Channel: Hold Planter [DNT]"] = {
383215,
},
["Berauschende Hiebe"] = {
383219,
383226,
391960,
391962,
},
["Churnbelly Tea Vomit Effect (DNT)"] = {
383220,
383221,
},
["Schnelle Gerechtigkeit"] = {
383228,
},
["Schneckenexplosion"] = {
383229,
},
["[DND] Mover Periodic and Visual"] = {
383230,
},
["[DNT] AIcast Throw Rock"] = {
383234,
383239,
383246,
},
["Speichelsalve"] = {
383236,
383238,
383240,
395860,
395861,
395862,
},
["Geschmolzene Scharte"] = {
383237,
},
["See Time Capsule [DNT]"] = {
383244,
},
["Temporalenergie kanalisieren"] = {
383245,
},
["Conversation Aura: Talk/Roar/Laugh [DNT]"] = {
383247,
},
["[DNT] Summon Bronze Crystal Chunks - 4a"] = {
383248,
},
["Roar>Laugh [DNT]"] = {
383250,
},
["[DNT] Summon Bronze Crystal Chunks - 2a"] = {
383251,
},
["[DNT] Summon Bronze Crystal Chunks - 1"] = {
383252,
},
["[DNT] Weapon Rack Selector"] = {
383253,
},
["[DNT] In Gauntlet"] = {
383255,
},
["Gut bewaffnet"] = {
383257,
},
["[DNT] Summon Bronze Crystal Chunks - 2b"] = {
383258,
},
["Schneller Kreuzfahrer"] = {
383259,
},
["[DNT] Summon Bronze Crystal Chunks - 2c"] = {
383260,
},
["Klinge der Verurteilung"] = {
383263,
},
["Bakar beschwören"] = {
383265,
383266,
396382,
396385,
},
["Dragon Riding: AdvFlyRoll [DNT]"] = {
383267,
},
["Tuskarrdingi"] = {
383268,
383279,
},
["[DNT] Gauntlet Controller Aura"] = {
383273,
},
["Ohuna beschwören"] = {
383277,
383278,
388720,
388763,
395193,
395198,
},
["Unerkannte Gelegenheit"] = {
383281,
},
["Roten Drachen beschwören"] = {
383285,
},
["Brut des Blutes"] = {
383287,
385703,
385704,
1265406,
},
["[DNT] Summon Sled"] = {
383288,
383289,
392313,
404692,
404702,
466136,
},
["Sensenschwünge"] = {
383293,
},
["Schlitten beschwören, zurücksetzen"] = {
383294,
},
["Kritisches Denken"] = {
383297,
389306,
392776,
},
["Geschmolzenes Brandmal"] = {
383298,
383301,
421597,
421606,
421608,
},
["Floßwellen"] = {
383299,
},
["Verbesserte Waffe des Mahlstroms"] = {
383303,
},
["Create Time Capsule [DNT]"] = {
383306,
},
["Verstärkte Bewaffnung"] = {
383308,
},
["Obsidiantruhe"] = {
383309,
},
["[DNT] Kid Ride Sled (with you)"] = {
383318,
},
["Kecker Drachenreiter: Reiter"] = {
383319,
},
["Kind beschwören"] = {
383320,
},
["[DND] Summon Visual"] = {
383321,
},
["Dunkelmondkartensetschachtel: Inferno"] = {
383325,
},
["Tollkühner Drachenreiter: Reiter"] = {
383326,
},
["Auf Transportmittel"] = {
383330,
},
["Glutschuppenkartenschachtel"] = {
383333,
},
["Innere Anmut"] = {
383334,
383335,
},
["Azurschuppenkartenschachtel"] = {
383336,
},
["Kohleschuppenkartenschachtel"] = {
383337,
},
["Triumphale Tapferkeit"] = {
383338,
},
["Grünschuppenkartenschachtel"] = {
383339,
},
["Verwegener Drachenreiter: Reiter"] = {
383348,
},
["Dragon Riding: AdvFlyDown (+AdvFlyDownEnd) [DNT]"] = {
383349,
},
["Unerschöpfliche Energie"] = {
383352,
},
["[DNT] Kill Credit - Wounded Soldier Healed"] = {
383355,
},
["[DNT] Giant Despawn"] = {
383357,
},
["Aufladungen für Himmelsreiten"] = {
383359,
},
["Smaragdwelpen beschwören"] = {
383364,
383370,
},
["Azurwelpen beschwören"] = {
383365,
383372,
},
["Ausstiegsüberschreibung"] = {
383368,
},
["Schneeball werfen!"] = {
383369,
},
["Gyrokoptersteuerung"] = {
383371,
386969,
},
["Time Portal [DNT]"] = {
383373,
383393,
383400,
383413,
},
["Gulasch der Qalashi"] = {
383374,
383376,
383403,
},
["Klon"] = {
383375,
1243495,
},
["Böses Selbst"] = {
383377,
383398,
383408,
383589,
},
["Remove ALL Gear Auras [DNT]"] = {
383380,
},
["Küste des Erwachens"] = {
383382,
455269,
},
["Verrottende Woge"] = {
383385,
383387,
383390,
383392,
383399,
},
["Azurblaues Gebirge"] = {
383386,
455268,
},
["Spürt das Brennen"] = {
383391,
383395,
},
["[DNT] Centaur Hyped"] = {
383402,
},
["Celebration [DNT]"] = {
383411,
469971,
},
["Sumpfdrossels Schrumpffusel"] = {
383416,
},
["Exposition - Area Trigger [DNT]"] = {
383417,
},
["Ureiselementar"] = {
383422,
},
["Dracthyr Wings Close [DNT]"] = {
383425,
},
["Magisches Schnappen"] = {
383426,
383428,
},
["Kristallsammlerverbindung"] = {
383431,
},
["Versiegelnde Flammen"] = {
383432,
383433,
383435,
},
["[DNT] Get Pulled"] = {
383434,
392328,
},
["R.A.D. Kill bunny"] = {
383436,
},
["Stumpfe Gewalt"] = {
383442,
},
["Welpentraining"] = {
383450,
383453,
383475,
383483,
},
["Arachnophobia Accessibility Test (DNT)"] = {
383463,
},
["Dragonriding: AdvFlyFlapBig [DNT]"] = {
383464,
},
["R.A.D.D.E.R. Kill bunny"] = {
383467,
},
["Belebender Furor"] = {
383468,
385174,
},
["Strahlender Erlass"] = {
383469,
384052,
},
["Statische Fesseln"] = {
383477,
},
["Wildtrüffel"] = {
383480,
383487,
392749,
},
["Böses zerschmettern"] = {
383488,
},
["[DNT] Ping Dragon"] = {
383494,
},
["[DNT] Dragon Crystal Reverse Missile - West"] = {
383495,
},
["Ermächtigter Sturm"] = {
383496,
387191,
391713,
},
["Böses zerschmettert"] = {
383497,
},
["Reaction Minigame (DNT)"] = {
383498,
383500,
383505,
383557,
398934,
},
["[DNT] Set Health 50%, Stop Regen - Self"] = {
383506,
},
["Taste 01"] = {
383507,
},
["Taste 02"] = {
383508,
},
["Taste 03"] = {
383509,
},
["Kartenbündel: Dracheninseln"] = {
383512,
},
["[DNT] Time Pull Complete - West"] = {
383514,
},
["Drakonische Kräuterkundeabhandlung"] = {
383515,
},
["Drakonische Bergbauabhandlung"] = {
383516,
},
["Drakonische Schmiedekunstabhandlung"] = {
383517,
},
["[DNT] Crystal Beam - West - 2 - UI Override Button"] = {
383518,
},
["Drakonische Lederverarbeitungsabhandlung"] = {
383519,
},
["Drakonische Schneidereiabhandlung"] = {
383520,
},
["Drakonische Alchemieabhandlung"] = {
383522,
},
["Drakonische Verzauberkunstabhandlung"] = {
383523,
},
["Drakonische Juwelierskunstabhandlung"] = {
383524,
},
["Zwitscherrune"] = {
383525,
385330,
385581,
385582,
385583,
396142,
396143,
396144,
396147,
396148,
},
["Summrune"] = {
383527,
385325,
385326,
385327,
},
["Heulrune"] = {
383529,
385575,
385576,
385577,
},
["Runenverzierte Krümmrinde"] = {
383530,
},
["Frostige Rune"] = {
383531,
},
["Azurschuppensiegel"] = {
383533,
},
["Grünschuppensiegel"] = {
383534,
},
["Glutschuppensiegel"] = {
383535,
},
["Bronzeschuppensiegel"] = {
383536,
},
["Antler Strike Tree (DNT)"] = {
383537,
},
["Kohleschuppensiegel"] = {
383538,
},
["Kompendium des Kernforschers"] = {
383539,
},
["Knisternder Kodex der Inseln"] = {
383540,
},
["Erhellende Säule der Inseln"] = {
383541,
},
["Kinetische Säule der Inseln"] = {
383542,
},
["Krümmrindenstab des Aufsehers"] = {
383543,
},
["Krümmrindenstab des Pioniers"] = {
383544,
},
["Stab des verwitterten Forschers"] = {
383545,
},
["Vantusrune: Das Gewölbe der Inkarnationen"] = {
383546,
384154,
384248,
384306,
},
["Befestigter Federkiel des Schreibers"] = {
383547,
},
["Prächtiger Federkiel des Schreibers"] = {
383548,
},
["Robuste Mischrute des Alchemisten"] = {
383549,
},
["Brillante Mischrute des Alchemisten"] = {
383550,
},
["Glattes Nudelholz des Kochs"] = {
383551,
},
["Hervorragendes Nudelholz des Kochs"] = {
383552,
},
["Dracthyr Wings Close R ONLY [DNT]"] = {
383553,
},
["Drakonisches Schreiben der Aurora"] = {
383554,
},
["Drakonisches Schreiben des Hitzeschocks"] = {
383555,
},
["Drakonisches Schreiben der Feuerpeitsche"] = {
383556,
},
["Dracthyr Wings Close L ONLY [DNT]"] = {
383559,
},
["Drakonisches Schreiben der Harmonischen"] = {
383560,
},
["Drakonisches Schreiben der Unvergleichlichkeit"] = {
383561,
},
["Drakonisches Schreiben der Schnellklinge"] = {
383562,
},
["Lodernde Wahrsagung"] = {
383563,
},
["Illusionspergament: Magmageschoss"] = {
383565,
},
["Illusionspergament: Wasserstrom"] = {
383567,
},
["[DNT] Push Loot"] = {
383568,
463299,
464882,
469280,
473302,
473498,
473499,
473501,
473717,
1242700,
},
["Illusionspergament: Wirbelnde Brise"] = {
383569,
},
["Illusionspergament: Arkaner Impuls"] = {
383570,
},
["Illusionspergament: Frostiger Wind"] = {
383571,
},
["Illusionspergament: Zauberschild"] = {
383572,
},
["Illusionspergament: Schattenkugel"] = {
383573,
},
["Klippenwilddrache: Kegelförmiger Kopf"] = {
383574,
},
["Klippenwilddrache: Rotes Haar"] = {
383575,
},
["Klippenwilddrache: Dreifache Kopfhörner"] = {
383576,
},
["Hochlanddrache: Schwarzes Haar"] = {
383577,
},
["Hochlanddrache: Dornenkopf"] = {
383578,
},
["Hochlanddrache: Dornennacken"] = {
383579,
},
["Erneuerter Protodrache: Raubtiermuster"] = {
383580,
},
["Erneuerter Protodrache: Rinderhörner"] = {
383581,
},
["Erneuerter Protodrache: Dornenkamm"] = {
383582,
},
["Windgeborener Velocidrache: Schwarzer Pelz"] = {
383583,
},
["Windgeborener Velocidrache: Dornenkopf"] = {
383584,
},
["Windgeborener Velocidrache: Windgepeitschtes Muster"] = {
383585,
},
["Erneuerter Protodrache: Silberne und blaue Rüstung"] = {
383586,
},
["Erneuerter Protodrache: Stählerne und gelbe Rüstung"] = {
383587,
},
["Vertrag: Tuskarr von Iskaara"] = {
383588,
},
["Vertrag: Valdrakkenabkommen"] = {
383590,
384462,
384463,
384464,
},
["Vertrag: Zentauren der Maruuk"] = {
383591,
},
["Vertrag: Handwerkerkonsortium"] = {
383592,
384317,
384320,
384321,
454928,
454929,
454930,
},
["Vertrag: Drachenschuppenexpedition"] = {
383593,
384468,
384469,
384470,
},
["Fishing Pool - VFX [DNT]"] = {
383594,
},
["Federlos"] = {
383598,
},
["Umgebender Sturm"] = {
383600,
383601,
},
["Verbessertes Versengen"] = {
383604,
383608,
},
["Hastige Hiebe"] = {
383605,
},
["Scheues altes Panzerdon beschwören"] = {
383607,
},
["[DNT]Titan Ward Orb Reactivation Impact"] = {
383609,
},
["WIRBEL REISSEN"] = {
383611,
383612,
},
["Scheuen Reifklauenbären beschwören"] = {
383615,
},
["Scheuen alten Slyvern beschwören"] = {
383617,
},
["[DNT] Override Security"] = {
383619,
},
["Scheuen alten Felszahn beschwören"] = {
383620,
},
["Scheue Sturmechse beschwören"] = {
383621,
},
["Scheuen Alphasalamanther beschwören"] = {
383622,
},
["Shiverweb Queen Cosmetic [DNT]"] = {
383623,
},
["Scheuen Magmammutbullen beschwören"] = {
383624,
},
["Duck Alarm [DNT]"] = {
383625,
},
["Scheuen Slyvern beschwören"] = {
383626,
},
["Scheuen Ottuk beschwören"] = {
383627,
},
["Scheuen Steinstarrer beschwören"] = {
383628,
},
["Scheuen Bullen beschwören"] = {
383629,
},
["Scheuen Kristallrücken beschwören"] = {
383630,
},
["Scheuen Hornschreiter beschwören"] = {
383631,
},
["Scheuen Ohuna beschwören"] = {
383632,
},
["Scheuen wilden Bakar beschwören"] = {
383633,
},
["Scheuen Felszahn beschwören"] = {
383635,
},
["Duck Feathers [DNT]"] = {
383636,
},
["Channel: Water Spout [DNT]"] = {
383638,
},
["Scheuen Schnappdrachen beschwören"] = {
383639,
},
["Scheuen Feuerschreckenswind beschwören"] = {
383640,
},
["Scheues Magmammut beschwören"] = {
383641,
},
["Scheuen Lavaphönix beschwören"] = {
383642,
},
["Scheue Donnerechse beschwören"] = {
383643,
},
["Scheuen Protodrachen beschwören"] = {
383644,
},
["Scheuen Vorquin beschwören"] = {
383645,
},
["Scheuen Salamanther beschwören"] = {
383646,
},
["Scheuen Alphaprotodrachen beschwören"] = {
383647,
},
["Serevit aufbereiten - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383649,
},
["Geschmolzene Armee"] = {
383651,
383656,
385831,
},
["Gezügelte Flammen"] = {
383659,
},
["Verbesserte arkane Geschosse"] = {
383661,
},
["Spiel abgeschlossen!"] = {
383662,
},
["Cosmetic - Reading Book, Dragon Tome, No frills, Sitting"] = {
383664,
},
["Explosive Brandstiftung"] = {
383665,
},
["Holding Bottles [DNT]"] = {
383667,
},
["[DND] Area Trigger Tripped Impact"] = {
383672,
},
["[DND] Area Trigger Low Display"] = {
383674,
},
["Cosmetic - Cancel -  Reading Book, Dragon Tome, No frills, Sitting"] = {
383678,
},
["Granitatem"] = {
383683,
383688,
383689,
},
["Kriegsohuna beschwören"] = {
383690,
},
["Verbesserter Blackout-Tritt"] = {
383695,
},
["Cosmetic - Reading Book, Dragon Tome, No frills, Sitting, 20 seconds [DNT]"] = {
383699,
},
["Fatalität"] = {
383703,
},
["Fatales Mal"] = {
383704,
383706,
},
["[DNT] Set Health 75-85%, Stop Regen - Self"] = {
383708,
},
["[DNT]Titan Ward Ball Kill Credit 2"] = {
383713,
},
["[DNT]Titan Ward Ball Kill Credit 3"] = {
383715,
},
["Eingepfercht"] = {
383717,
403256,
},
["Gefallen"] = {
383718,
},
["[DNT] Kill Credit - Night Elf Healed"] = {
383723,
},
["[DNT] Temporal Deceleration - NPC - 1"] = {
383727,
},
["[DNT] Archmage Cleary Area Trigger"] = {
383732,
},
["Ein Weilchen bleiben"] = {
383734,
383737,
383740,
384091,
400902,
400903,
404337,
404338,
410989,
417802,
436178,
441114,
453613,
1258030,
1258037,
1258063,
1277479,
1277521,
1287332,
1287334,
1287635,
1323978,
},
["Artillerie bereit"] = {
383738,
386095,
},
["Schildkrötenexplosion"] = {
383742,
},
["[DNT] Temporal Deceleration - Crystal - 1"] = {
383744,
},
["Staffelei des Künstlers"] = {
383746,
384125,
384131,
384544,
385178,
},
["Kurier des Handwerkerkonsortiums beschwören"] = {
383747,
},
["Flasche der Wirbelwinde"] = {
383751,
},
["[DNT]Investigate Wards Kill Credit"] = {
383755,
},
["Wirbelwinde"] = {
383756,
},
["Stapelverringerung für 'Wirbelwinde'"] = {
383758,
},
["Drakonische Inschriftenkundeabhandlung"] = {
383759,
},
["Entfesselte Lebensflamme"] = {
383761,
},
["Bittere Immunität"] = {
383762,
},
["Stay a While - Player (Reverse Cast) [DNT]"] = {
383763,
},
["Dunkelmondkartensetschachtel: Raureif"] = {
383767,
},
["Bear Eat Corpse - Blood Spatter (DNT)"] = {
383769,
},
["Dunkelmondkartensetschachtel: Tanz"] = {
383770,
},
["S.E.L.F.I.E."] = {
383771,
},
["Dunkelmondkartensetschachtel: Behüter"] = {
383772,
},
["Algeth'ar Puzzle Box Trigger"] = {
383777,
},
["[DNT] Dispel Rowdy in small radius"] = {
383778,
},
["Slyvernjungtier streicheln"] = {
383779,
},
["Rätsel von Algeth'ar"] = {
383781,
},
["[DNT] Focusing"] = {
383784,
},
["Lodernde Tinte"] = {
383786,
},
["Blühende Tinte"] = {
383787,
},
["Ruhige Tinte"] = {
383788,
},
["Windschuppengleiter"] = {
383789,
},
["Kosmische Tinte"] = {
383790,
},
["Brünierte Tinte"] = {
383791,
},
["Serevit aufbereiten - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383792,
},
["Drakonium aufbereiten - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383793,
},
["Taivan befehligen"] = {
383794,
},
["Drakonium aufbereiten - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383795,
},
["Khaz'goriterz aufbereiten - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383796,
},
["Khaz'goriterz aufbereiten - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383797,
},
["Pfeife des Smaragdtrainers"] = {
383798,
398396,
},
["Zeit zu glänzen!"] = {
383799,
},
["Spitzentrainer!"] = {
383803,
},
["Lohengebundene Barriere"] = {
383804,
1308636,
},
["Lohengebunden"] = {
383805,
},
["[DNT] Kill Credit - Crowd Healed"] = {
383806,
},
["Channel: Tinker Titan Orb Seated [DNT]"] = {
383807,
},
["[DNT] Rift Channel"] = {
383808,
},
["Create Conversation - Peppers [DNT]"] = {
383809,
},
["Rubinwelpenpanzer"] = {
383812,
389843,
},
["Schläfrige Rubinwärme"] = {
383813,
},
["Lupfende Feuernova"] = {
383814,
390234,
},
["Traumlandschaftprisma"] = {
383815,
},
["Traumwandeln"] = {
383816,
414271,
428077,
428102,
428641,
431820,
},
["Kompass des Buschräubers"] = {
383817,
},
["Der Weg zum Überleben?"] = {
383818,
},
["[DNT] Sentry Visuals"] = {
383822,
},
["Den Klan zusammenrufen"] = {
383823,
383824,
},
["In Fishing Hole: River [DNT]"] = {
383826,
},
["Tier 1 Lootable [DNT]"] = {
383827,
386900,
387087,
387100,
},
["Tier 2 Lootable [DNT]"] = {
383828,
386899,
387088,
387099,
},
["Net Cooldown Aura [DNT]"] = {
383829,
386898,
387089,
387098,
},
["Possess Yanikkutte [DND]"] = {
383830,
},
["Transform: Yanikkutte [DND]"] = {
383831,
},
["Possess Korave [DND]"] = {
383834,
},
["Transform: Korave [DND]"] = {
383835,
},
["Beschleunigte Wiederherstellung"] = {
383836,
408416,
},
["Ablative Barriere"] = {
383840,
384020,
389726,
},
["Drakonische Ingenieurskunstabhandlung"] = {
383844,
},
["Taivans Abkühlung"] = {
383847,
},
["Rasender Wutanfall"] = {
383848,
},
["Verderbter Quasar"] = {
383850,
383851,
383983,
},
["Verbessertes Toben"] = {
383856,
},
["Kräftigendes Niederstrecken"] = {
383857,
383859,
385472,
},
["Hyperthermie"] = {
383860,
383874,
1242220,
},
["Ursprüngliche Gesundheit"] = {
383861,
},
["Tröpfchen beschwören"] = {
383864,
},
["Lavapfeil"] = {
383866,
},
["Halb verdaut"] = {
383875,
},
["Allumfassendes Urteil"] = {
383876,
383970,
403064,
405278,
1246488,
},
["Erbrochenes beschwören"] = {
383878,
},
["Taivan das Hüten befehlen"] = {
383879,
},
["Taivan das Stellen befehlen"] = {
383881,
386972,
},
["Furor des Sonnenkönigs"] = {
383883,
},
["Wütende Waffen"] = {
383889,
388049,
},
["[DNT] Dragonspawn Holding Paper"] = {
383914,
},
["Wilde Rachfeder"] = {
383920,
387800,
389407,
},
["Create Nightborne Wine [DNT]"] = {
383924,
383933,
383938,
383943,
383946,
},
["An Feuer und Flamme gebunden"] = {
383926,
},
["Eiserne Fackel des Wanderers"] = {
383929,
},
["Merithras Wacht zur Schattenzuflucht - Taxi nach unten"] = {
383930,
},
["Kugel aus gezacktem Eis"] = {
383931,
388931,
433824,
},
["Schmiede des Erdwächters"] = {
383932,
},
["Schlagendes Herz des Wassers"] = {
383934,
432692,
},
["Schattenzuflucht nach Merithras Wacht, nach oben"] = {
383937,
},
["Heilende Fackel"] = {
383939,
},
["Bröckelnde Macht"] = {
383941,
},
["[DNT] Activate All Buildings"] = {
383942,
},
["[DNT] Dragonspawn Painting"] = {
383945,
383973,
},
["Quest End Scene (DNT)"] = {
383947,
},
["Lunedane zur Schattenzuflucht - Taxi nach oben"] = {
383948,
},
["Schattenzuflucht nach Lunedane - Taxi nach unten"] = {
383949,
},
["Ausrüstung der Drachenspiele"] = {
383950,
386692,
386708,
386709,
386711,
386712,
386713,
},
["Reaktiver Funke"] = {
383952,
383955,
},
["Erschütterndes Heulen"] = {
383953,
385479,
385636,
},
["Privates Gespräch"] = {
383961,
383962,
383963,
},
["[DNT] Conversation: Brawl"] = {
383964,
},
["Kriechender Brand"] = {
383967,
393036,
393037,
},
["Hagelbomben"] = {
383972,
383982,
384022,
384024,
396042,
},
["Anschwellenden Orkan beschwören"] = {
383975,
1264338,
},
["Hufhieb"] = {
383976,
},
["Verhängnisvoller Blitzschlag"] = {
383981,
},
["Scheuen alten Drachen beschwören"] = {
383987,
},
["Scheuen alten Kaltpelz beschwören"] = {
383988,
},
["Quest starten: Einschränkungsaura"] = {
383990,
},
["Projektion von Tyr beschwören"] = {
383998,
},
["[DNT] Sandy Death"] = {
383999,
384000,
},
["Zwergenbeschuss"] = {
384003,
384004,
},
["Summon Peppers [DNT]"] = {
384008,
},
["Rohe Zandalichilis"] = {
384009,
390482,
},
["Dracthyr Wings Close R ONLY Seated [DNT]"] = {
384010,
},
["Create Charred Peppers [DNT]"] = {
384011,
},
["Fisch aufstocken"] = {
384012,
386887,
},
["Szene: Rennen gegen Gegner"] = {
384013,
},
["Statische Woge"] = {
384014,
384015,
384016,
384021,
},
["Channel: Tinker Titan Orb [DNT]"] = {
384023,
},
["Wildfeders Wasserspritzer"] = {
384025,
},
["Splitter ausstoßen"] = {
384026,
384031,
384032,
},
["Feuersturz"] = {
384033,
384035,
384038,
406689,
},
["Fischrakete"] = {
384034,
},
["Wirken erzwingen: Fischrakete"] = {
384040,
},
["Stratege"] = {
384041,
},
["Teilchenbeschleuniger 2000"] = {
384044,
384061,
384735,
385021,
454749,
},
["Kernfragmentierung"] = {
384048,
384054,
384096,
384251,
},
["Unverschämt"] = {
384049,
},
["Preis der Macht"] = {
384050,
},
["[DNT] Kill Credit: Get Raw Peppers"] = {
384055,
},
["Zandalari Male Hold Peppers [DNT]"] = {
384059,
},
["Erleuchtete Gedanken"] = {
384060,
},
["Schnelligkeit des Raptors"] = {
384062,
384084,
385469,
},
["Beständige Inbrunst"] = {
384063,
},
["Zermalmender Quarz"] = {
384065,
},
["Fokussierte Lebenskraft"] = {
384067,
},
["Undurchdringlicher Wall"] = {
384072,
},
["Windadlerbegleiter beschwören - Stallmeister"] = {
384075,
},
["[DNT] Firestorm"] = {
384078,
},
["Kristallschmettern"] = {
384079,
391302,
450037,
1251532,
},
["Ebenenvertauscher"] = {
384081,
454748,
},
["Titanischer Wurf"] = {
384090,
},
["Ansturmzielkreatur"] = {
384093,
},
["Translocation Book Cosmetic"] = {
384094,
},
["Alarmgeschütz 2000"] = {
384098,
384119,
384122,
454747,
},
["Berserkerschrei"] = {
384100,
384102,
},
["Arkanbarriere unterbrochen"] = {
384101,
},
["[DNT] Reset Counter"] = {
384103,
},
["[DNT] Cosmetic Transform: CDI 0 (Accepts Override Points)"] = {
384105,
},
["Schildenergie"] = {
384108,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
